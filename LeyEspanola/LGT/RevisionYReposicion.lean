import LeyEspanola.LGT.Tipos

/-!
# Título V. Revisión en vía administrativa (arts. 213 a 225 LGT)

Formaliza los capítulos I, II y III del título V de la Ley 58/2003, de 17 de diciembre, General
Tributaria, sobre el texto consolidado de `fuentes/es/BOE-A-2003-23186.md` (última actualización
25/11/2026): las normas comunes ([LGT 213], [LGT 214], [LGT 215]), las cinco clases de procedimientos
especiales de revisión ([LGT 216] a [LGT 221]) y el recurso de reposición ([LGT 222] a [LGT 225]).

Se formaliza:
* los medios de revisión y sus límites: los tres del apartado 1 del art. 213, las tres excepciones a
  la prohibición de revisar lo resuelto en vía económico-administrativa ([LGT 213.2]) y la
  irrevisibilidad de lo confirmado por sentencia judicial firme ([LGT 213.3]);
* las normas comunes de capacidad, representación, prueba y notificaciones ([LGT 214.1]) con las
  especialidades del capítulo IV ([LGT 214.2]) y el cómputo de los plazos de resolución por remisión
  al art. 104.2 ([LGT 214.3]);
* la motivación de las resoluciones ([LGT 215.1]) y de los actos del apartado 2 ([LGT 215.2]);
* las cinco clases de procedimientos especiales de revisión ([LGT 216]);
* la nulidad de pleno derecho: las siete causas tasadas ([LGT 217.1]), la iniciación de oficio o a
  instancia del interesado ([LGT 217.2]), la inadmisión a trámite ([LGT 217.3]), la audiencia y el
  dictamen favorable preceptivo del Consejo de Estado u órgano equivalente ([LGT 217.4]), la
  competencia del Ministro de Hacienda ([LGT 217.5]), el plazo máximo de un año con caducidad de
  oficio y desestimación por silencio a instancia ([LGT 217.6]) y el fin de la vía administrativa
  ([LGT 217.7]);
* la declaración de lesividad de actos anulables: la prohibición de anular en perjuicio de los
  interesados fuera de los arts. 217 y 220 ([LGT 218.1]), el plazo de cuatro años desde la
  notificación con audiencia previa ([LGT 218.2]), el plazo de tres meses con caducidad ([LGT 218.3])
  y la competencia del Ministro de Hacienda ([LGT 218.4]);
* la revocación: las tres causas del apartado 1 y sus límites materiales ([LGT 219.1]), el límite del
  plazo de prescripción ([LGT 219.2]), la iniciación siempre de oficio ante un órgano distinto con
  informe jurídico y audiencia ([LGT 219.3]), el plazo de seis meses con caducidad ([LGT 219.4]) y el
  fin de la vía administrativa ([LGT 219.5]);
* la rectificación de errores materiales, de hecho o aritméticos: el plazo de prescripción y la
  regla especial del error de hecho en las resoluciones económico-administrativas ([LGT 220.1]), el
  plazo de seis meses con caducidad de oficio y desestimación a instancia ([LGT 220.2]) y su
  recurribilidad ([LGT 220.3]);
* la devolución de ingresos indebidos: los cuatro supuestos tasados y la prohibición de devolver lo
  ingresado en la regularización voluntaria del art. 252 ([LGT 221.1]), la ejecución de la devolución
  ([LGT 221.2]), las vías subsistentes si el acto es firme ([LGT 221.3]), la rectificación de la
  autoliquidación ([LGT 221.4]), los intereses de demora ([LGT 221.5]) y su recurribilidad
  ([LGT 221.6]);
* el recurso de reposición: su carácter potestativo y previo ([LGT 222.1]) y el reparto entre
  reposición y reclamación cuando se presentan las dos dentro del plazo para recurrir ([LGT 222.2]);
* el plazo de interposición de un mes y su cómputo en las deudas de vencimiento periódico y
  notificación colectiva ([LGT 223.1]), la comparecencia para el expediente ([LGT 223.2]), la
  legitimación ([LGT 223.3]) y el efecto devolutivo sin reforma peyorativa ([LGT 223.4]);
* la suspensión de la ejecución: la garantía del importe del acto, intereses y recargos
  ([LGT 224.1]), las tres letras de garantías admitidas ([LGT 224.2]), la suspensión potestativa sin
  garantía por error aritmético, material o de hecho apreciado por la Administración ([LGT 224.3]), la
  suspensión de la parte recurrida ([LGT 224.4]), la cobertura de las cantidades a reintegrar
  ([LGT 224.5]) y los intereses de demora durante la suspensión ([LGT 224.6]);
* la resolución del recurso: el órgano competente ([LGT 225.1]), la prohibición de abstenerse
  ([LGT 225.2]), la regularización de la obligación conexa ([LGT 225.3]), el plazo máximo de un mes
  con exclusiones de hasta dos meses y la interrupción del interés de demora ([LGT 225.4]), la
  desestimación por silencio ([LGT 225.5]) y la prohibición de una segunda reposición ([LGT 225.6]).

Simplificaciones:
* Los plazos en meses se cuentan con meses de calendario, de fecha a fecha, sin ajustar el desbordamiento
  de día: el 31 de enero de 2026 más un mes da el 31 de febrero, que no es una fecha de calendario y que
  la comparación de `Fecha` mantiene por detrás del 28 de febrero. Como entre el último día de febrero y
  ese 31 de febrero no hay ninguna fecha real, la comparación con fechas reales coincide con la del
  cómputo civil y la simplificación no altera el resultado de ningún plazo.
  Caso: acto notificado el 31 de enero de 2026 y recurso presentado el 2 de marzo de 2026. Con el cómputo
  de fecha a fecha el plazo de un mes del art. 223.1 venció el 28 de febrero —último día de febrero, porque
  el día 31 no existe— y el recurso es extemporáneo; contando el mes como treinta días desde el día
  siguiente a la notificación habría vencido el 2 de marzo y estaría en plazo.
  Fuente: Código Civil, art. 5.1: los plazos fijados en meses o años se computan de fecha a fecha y
  terminan el día del mismo número del mes en que empezó el cómputo y, si en el mes de vencimiento no
  hubiera día equivalente al inicial, expiran el último día de ese mes. El art. 214.3 LGT no lo desplaza,
  porque remite solo al art. 104.2.
* Los plazos de resolución se cuentan en meses enteros, sin días hábiles ni calendario administrativo,
  y se comparan con el número de meses transcurridos.
  Caso: una resolución de nulidad notificada al duodécimo mes está en plazo y una notificada al
  decimotercero no lo está.
  Fuente: art. 214.3 LGT, que remite al art. 104.2 LGT, y art. 104.1 LGT, que cuenta el plazo desde
  la notificación del acuerdo de inicio o desde la entrada de la solicitud en el registro.
* El plazo de prescripción se toma en años enteros —cuatro— porque el art. 219.2 y el art. 220.1 lo
  reciben como un límite ya fijado fuera del título y el art. 66 LGT lo fija en cuatro años.
  Caso: un acto notificado el 10 de mayo de 2021 no se puede revocar por el art. 219 si el acuerdo se
  dicta el 11 de mayo de 2025; sí el 9 de mayo de 2025.
  Fuente: art. 66.a) y b) LGT (BOE-A-2003-23186): «prescribirán a los cuatro años».

Interpretaciones:
* El art. 217.3 permite inadmitir cuando «el acto no sea firme en vía administrativa»; se interpreta
  que es firme en esa vía el acto que puso fin a ella, que es el que el art. 217.7 identifica con la
  resolución expresa o presunta y con el acuerdo de inadmisión.
  Caso: una liquidación que agotó la vía administrativa no se inadmite por este motivo; una
  providencia de apremio todavía recurrible, sí.
  Fuente: art. 217.3 LGT, en relación con el art. 217.7 LGT y con el art. 213.2 LGT, que usan «poner
  fin a la vía administrativa» como sinónimo de firmeza en esa vía.
* El art. 224.3 dice que «podrá suspenderse» la ejecución sin garantía cuando se aprecie error
  aritmético, material o de hecho: la apreciación y la concesión se atribuyen a la Administración, de modo
  que el modelo recibe la decisión como dato del expediente (`apreciadoPorAdministracion`) y no la presume
  por el solo hecho de que el error concurra.
  Caso: una liquidación con una suma equivocada permite suspender sin aval si la Administración aprecia el
  error; si no lo aprecia, el interesado ha de garantizar el importe del acto, los intereses y los recargos
  para obtener la suspensión del apartado 1.
  Fuente: art. 224.3 LGT (BOE-A-2003-23186), que usa el potencial «podrá suspenderse» frente al
  «quedará suspendida automáticamente» del apartado 1.
* El art. 225.4 excluye del cómputo el período de alegaciones de los titulares de derechos afectados
  y el de remisión de datos por otros órganos; se interpreta como una ampliación del plazo máximo y
  no como un plazo distinto, de modo que el plazo efectivo es de un mes más lo excluido, con el tope
  de dos meses.
  Caso: un recurso con dos meses de alegaciones de terceros tiene tres meses de plazo; con tres meses
  de alegaciones el exceso no se computa y el plazo sigue siendo de tres meses.
  Fuente: art. 225.4 LGT, párrafo 2.º, y art. 104.2 LGT, párrafo 3.º, al que remite el art. 214.3.

Criterios:
* Dos bifurcaciones del texto quedan parametrizadas en `Criterios`, cada una con su caso y su fuente
  en el docstring del campo: el desempate del art. 222.2 cuando reposición y reclamación constan el
  mismo día y el alcance de la prohibición de devolver lo ingresado en la regularización voluntaria
  del art. 252.

Fricción:
* [LGT 213.2] y [LGT 216.b] [LGT 218] llaman «revisión» a cosas distintas. El párrafo 1.º del art. 213.2
  enumera las excepciones a la prohibición de revisar en vía administrativa lo resuelto en vía
  económico-administrativa —nulidad de pleno derecho del art. 217, rectificación de errores del art. 220 y
  recurso extraordinario de revisión del art. 244— y no menciona la declaración de lesividad, que el
  art. 216.b incluye entre los procedimientos especiales de revisión y que el art. 218.1 configura como
  paso previo de la impugnación contencioso-administrativa y no como anulación del acto. El párrafo 2.º del
  propio art. 213.2 la admite, sin embargo, expresamente para las resoluciones de los órganos
  económico-administrativos. El modelo separa las dos cosas: `CabeTrasResolucionEconomica` responde a la
  pregunta del párrafo 1.º —revisión en vía administrativa, donde la lesividad no está— y `DeclarableLesiva`
  recoge la declaración del párrafo 2.º, que no revisa la resolución sino que abre la vía jurisdiccional.
  Caso: una resolución del tribunal económico-administrativo que reconoce una devolución de 6.000 euros e
  infringe el ordenamiento: la Administración no puede anularla en vía administrativa —no cabe la
  revocación del art. 219 ni, sin causa del art. 217, la nulidad de pleno derecho—, pero sí declararla
  lesiva y llevarla ante la jurisdicción contencioso-administrativa; si deja pasar los cuatro años del
  art. 218.2, la resolución deviene inatacable.
  Fuente: arts. 213.2, párrafos 1.º y 2.º, 216.b) y 218.1 LGT (BOE-A-2003-23186).

No formalizado:
* [LGT 214.1] no formalizado en parte: las secciones 4.ª del capítulo II del título II y 2.ª y 3.ª del
  capítulo II del título III se formalizan en los módulos de esos títulos; aquí solo se registra la
  remisión y su alcance ([LGT 214.2]).
* [LGT 221.2] no formalizado en parte: la ejecución de la devolución se remite a «los términos que
  reglamentariamente se establezcan»; se registra el presupuesto (derecho reconocido) y no el
  contenido del reglamento.
* [LGT 217.5] no formalizado en parte: se registra que en el ámbito del Estado resuelve el Ministro
  de Hacienda, sin modelar la organización departamental.
-/

namespace LeyEspanola.LGT.RevisionYReposicion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 222.2, párrafo 3.º: cuando en el plazo para recurrir se interponen recurso de reposición y
  reclamación económico-administrativa sobre el mismo acto y los dos constan el mismo día, ¿cuál es
  «el presentado en primer lugar»? `true` = se tiene por primero el de reposición (lectura adoptada,
  por ser el recurso previo); `false` = el de reclamación.
  Caso: el 10 de enero de 2026 se presentan los dos escritos; con `true` se tramita la reposición y se
  declara inadmisible la reclamación, con `false` al revés.
  Fuente: art. 222.2, párrafo 3.º, LGT (BOE-A-2003-23186): «se tramitará el presentado en primer lugar
  y se declarará inadmisible el segundo», sin criterio de desempate para el mismo día. -/
  desempateMismoDiaFavoreceReposicion : Bool := true
  /-- Art. 221.1.c): la prohibición de devolver lo satisfecho en la regularización voluntaria del
  art. 252, ¿se limita al supuesto de la letra c) —pago después de prescrita la deuda— o alcanza a
  todos los supuestos del apartado 1? `false` = solo la letra c) (lectura adoptada, la del lugar en
  que la frase está escrita); `true` = todos, por la fórmula «en ningún caso».
  Caso: se ingresan dos veces 3.000 euros por duplicidad en una regularización del art. 252; con
  `false` se devuelve el exceso, con `true` no se devuelve nada.
  Fuente: art. 221.1.c) LGT (BOE-A-2003-23186): «En ningún caso se devolverán las cantidades
  satisfechas en la regularización voluntaria establecida en el artículo 252 de esta Ley». -/
  regularizacionVoluntariaExcluyeTodosLosSupuestos : Bool := false
  deriving Repr, DecidableEq

/-! ## Medios de revisión y sus límites (art. 213) -/

/-- [LGT 213.1] Clases de medios de revisión de los actos y actuaciones de aplicación de los tributos
y de los actos de imposición de sanciones tributarias. -/
inductive ClaseMedio where
  /-- [LGT 213.1.a] Los procedimientos especiales de revisión del capítulo II. -/
  | procedimientoEspecial
  /-- [LGT 213.1.b] El recurso de reposición del capítulo III. -/
  | recursoReposicion
  /-- [LGT 213.1.c] Las reclamaciones económico-administrativas del capítulo IV. -/
  | reclamacionEconomicoAdministrativa
  deriving Repr, DecidableEq

/-- [LGT 213.1] Los tres medios de revisión del apartado 1. -/
def mediosDelApartado1 : List ClaseMedio :=
  [.procedimientoEspecial, .recursoReposicion, .reclamacionEconomicoAdministrativa]

theorem son_tres_medios_de_revision : mediosDelApartado1.length = 3 := rfl

/-- [LGT 213.1] No hay medio de revisión fuera de los tres enumerados. -/
theorem todo_medio_esta_en_el_213_1 (c : ClaseMedio) : c ∈ mediosDelApartado1 := by
  cases c <;> decide

/-- Medios concretos del título V, más el recurso extraordinario de revisión del art. 244, que el
art. 213.2 exceptúa junto a la nulidad y la rectificación. La declaración de lesividad figura aquí porque
el art. 216.b la enumera entre los procedimientos especiales de revisión, no porque el art. 213.2 la
exceptúe de la prohibición de revisar en vía administrativa: su párrafo 1.º no la menciona y su párrafo
2.º la admite como apertura de la vía jurisdiccional (ver la nota de `Fricción` del módulo). -/
inductive Medio where
  /-- [LGT 217] Nulidad de pleno derecho. -/
  | nulidadPlenoDerecho
  /-- [LGT 216.b] [LGT 218] Declaración de lesividad: procedimiento especial de revisión que no anula el
  acto ni lo revisa, sino que lo declara lesivo para impugnarlo ante la jurisdicción
  contencioso-administrativa ([LGT 218.1]). -/
  | declaracionLesividad
  /-- [LGT 219] Revocación. -/
  | revocacion
  /-- [LGT 220] Rectificación de errores. -/
  | rectificacionErrores
  /-- [LGT 221] Devolución de ingresos indebidos. -/
  | devolucionIngresosIndebidos
  /-- [LGT 222] Recurso de reposición. -/
  | recursoReposicion
  /-- [LGT 226] Reclamación económico-administrativa. -/
  | reclamacionEconomica
  /-- [LGT 244] Recurso extraordinario de revisión. -/
  | recursoExtraordinarioRevision
  deriving Repr, DecidableEq

/-- [LGT 213.1] Clase de cada medio. El recurso extraordinario de revisión del art. 244 no es ninguno
de los tres medios del apartado 1: el apartado 2 lo añade como excepción a la prohibición de revisar.
-/
def Medio.clase : Medio → Option ClaseMedio
  | .recursoReposicion => some .recursoReposicion
  | .reclamacionEconomica => some .reclamacionEconomicoAdministrativa
  | .recursoExtraordinarioRevision => none
  | .nulidadPlenoDerecho => some .procedimientoEspecial
  | .declaracionLesividad => some .procedimientoEspecial
  | .revocacion => some .procedimientoEspecial
  | .rectificacionErrores => some .procedimientoEspecial
  | .devolucionIngresosIndebidos => some .procedimientoEspecial

/-- [LGT 213.1] Solo el recurso extraordinario de revisión queda fuera de las tres clases. -/
theorem solo_el_extraordinario_no_tiene_clase (m : Medio) :
    m.clase = none ↔ m = .recursoExtraordinarioRevision := by
  cases m <;> decide

/-- Actuación susceptible de revisión en vía administrativa. -/
structure Acto where
  /-- [LGT 213.1] Acto de aplicación de los tributos o de imposición de sanciones. -/
  esActoTributario : Bool := true
  /-- [LGT 213.2] Resolución de un órgano económico-administrativo. -/
  esResolucionEconomica : Bool := false
  /-- [LGT 213.2] Sobre el acto ha recaído resolución económico-administrativa. -/
  resueltoEnViaEconomica : Bool := false
  /-- [LGT 213.3] Ha sido confirmado por sentencia judicial firme. -/
  sentenciaJudicialFirme : Bool := false
  /-- [LGT 217.1] Puso fin a la vía administrativa. -/
  pusoFinALaViaAdministrativa : Bool := false
  /-- [LGT 217.1] Fue recurrido en plazo. -/
  recurridoEnPlazo : Bool := false
  /-- [LGT 218.1] Es favorable a los interesados. -/
  favorableAlInteresado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 213.3] Los actos de aplicación de los tributos y de imposición de sanciones y las
resoluciones de las reclamaciones económico-administrativas confirmados por sentencia judicial firme
no son revisables en ningún caso. -/
def Revisable (a : Acto) : Prop := a.sentenciaJudicialFirme = false

instance (a : Acto) : Decidable (Revisable a) := by unfold Revisable; infer_instance

example : Revisable {} := by decide

example : ¬ Revisable { sentenciaJudicialFirme := true } := by decide

/-- [LGT 213.3] La firmeza judicial cierra toda revisión, cualquiera que sea el medio y la causa
alegada; es lo que la distingue de la firmeza administrativa del art. 213.2. -/
theorem sentencia_firme_cierra_toda_revision (a : Acto) (h : a.sentenciaJudicialFirme = true) :
    ¬ Revisable a := by
  unfold Revisable
  simp [h]

/-- [LGT 213.2] Medios que subsisten, como revisión en vía administrativa, cuando ha recaído resolución
económico-administrativa sobre el acto: la nulidad de pleno derecho del art. 217, la rectificación de
errores del art. 220 y el recurso extraordinario de revisión del art. 244, «cualquiera que sea la causa
alegada». La declaración de lesividad no está en la lista porque no es revisión del acto: el párrafo 2.º
del mismo apartado la admite como paso previo de la impugnación contencioso-administrativa, y se modela
con `DeclarableLesiva`. -/
def mediosTrasResolucionEconomica : List Medio :=
  [.nulidadPlenoDerecho, .rectificacionErrores, .recursoExtraordinarioRevision]

/-- [LGT 213.2] ¿Subsiste este medio como revisión en vía administrativa tras una resolución
económico-administrativa? Es la pregunta del párrafo 1.º del apartado; la lesividad del párrafo 2.º no es
revisión y se comprueba con `DeclarableLesiva`. -/
def CabeTrasResolucionEconomica (m : Medio) : Bool := decide (m ∈ mediosTrasResolucionEconomica)

theorem tras_resolucion_economica_no_cabe_reposicion :
    CabeTrasResolucionEconomica .recursoReposicion = false := by decide

theorem tras_resolucion_economica_no_cabe_reclamacion :
    CabeTrasResolucionEconomica .reclamacionEconomica = false := by decide

theorem tras_resolucion_economica_no_cabe_revocacion :
    CabeTrasResolucionEconomica .revocacion = false := by decide

/-- [LGT 213.2] La lesividad no es una de las tres excepciones del párrafo 1.º: no revisa en vía
administrativa la resolución, sino que la declara lesiva para impugnarla ante la jurisdicción (párrafo 2.º
del apartado y [LGT 218.1]). -/
theorem tras_resolucion_economica_la_lesividad_no_es_revision :
    CabeTrasResolucionEconomica .declaracionLesividad = false := by decide

theorem tras_resolucion_economica_no_cabe_devolucion :
    CabeTrasResolucionEconomica .devolucionIngresosIndebidos = false := by decide

/-- [LGT 213.2] Las tres excepciones a la prohibición son exactamente las del texto. -/
theorem tras_resolucion_economica_caben_las_tres_excepciones :
    CabeTrasResolucionEconomica .nulidadPlenoDerecho = true ∧
      CabeTrasResolucionEconomica .rectificacionErrores = true ∧
        CabeTrasResolucionEconomica .recursoExtraordinarioRevision = true := by decide

/-- [LGT 218.1] Acto o resolución propio declarable lesivo: favorable a los interesados. -/
def DeclarableLesiva (a : Acto) : Prop := a.favorableAlInteresado = true

instance (a : Acto) : Decidable (DeclarableLesiva a) := by
  unfold DeclarableLesiva; infer_instance

/-- [LGT 213.2] Las resoluciones de los órganos económico-administrativos pueden declararse lesivas
conforme al art. 218 aunque no quepa revisarlas en vía administrativa por los demás medios: la vía de la
lesividad no es un medio de revisión en vía administrativa, sino el presupuesto de la impugnación
jurisdiccional. Las dos cosas son compatibles y el modelo las comprueba por separado. -/
theorem resolucion_economica_favorable_es_lesiva_aunque_no_revocable :
    DeclarableLesiva
        { esResolucionEconomica := true, resueltoEnViaEconomica := true,
          favorableAlInteresado := true } ∧
      CabeTrasResolucionEconomica .revocacion = false := by decide

/-- [LGT 213.2, párrafo 2.º] [LGT 218] La lesividad no cuenta como medio revisor de la resolución —por eso
el párrafo 1.º no la exceptúa— y, a la vez, la resolución sí es declarable lesiva: una misma resolución
queda fuera de la revisión en vía administrativa del párrafo 1.º y dentro de la declaración del párrafo
2.º del art. 213.2. -/
theorem la_resolucion_economica_no_se_revisa_pero_si_se_declara_lesiva :
    CabeTrasResolucionEconomica .declaracionLesividad = false ∧
      DeclarableLesiva
        { esResolucionEconomica := true, resueltoEnViaEconomica := true,
          favorableAlInteresado := true } := by decide

/-! ## Normas comunes (arts. 214 y 215) -/

/-- [LGT 214.1] Normas de otros títulos que se aplican a los procedimientos especiales de revisión,
recursos y reclamaciones de este título. -/
inductive NormaAplicable where
  /-- Sección 4.ª del capítulo II del título II: capacidad y representación. -/
  | capacidadYRepresentacion
  /-- Sección 2.ª del capítulo II del título III: prueba. -/
  | prueba
  /-- Sección 3.ª del capítulo II del título III: notificaciones. -/
  | notificaciones
  deriving Repr, DecidableEq

/-- [LGT 214.1] Las tres materias que se aplican. -/
def normasAplicables : List NormaAplicable :=
  [.capacidadYRepresentacion, .prueba, .notificaciones]

theorem son_tres_normas_aplicables : normasAplicables.length = 3 := rfl

/-- [LGT 214.1] No hay materia supletoria fuera de las tres remitidas. -/
theorem toda_norma_del_214_1_se_aplica (n : NormaAplicable) : n ∈ normasAplicables := by
  cases n <;> decide

/-- [LGT 214.2] Alcance de la aplicación de las normas del apartado 1. -/
structure AplicacionDeNormas where
  /-- El procedimiento es una reclamación económico-administrativa del capítulo IV. -/
  esReclamacionEconomica : Bool := false
  /-- El capítulo IV regula una especialidad sobre la materia. -/
  hayEspecialidadEnElCapituloIV : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 214.2] Las normas del apartado 1 se aplican teniendo en cuenta las especialidades del
capítulo IV: donde hay especialidad, prevalece. -/
def AplicacionDeNormas.PrevaleceLaEspecialidad (a : AplicacionDeNormas) : Prop :=
  a.esReclamacionEconomica = true ∧ a.hayEspecialidadEnElCapituloIV = true

instance (a : AplicacionDeNormas) : Decidable a.PrevaleceLaEspecialidad := by
  unfold AplicacionDeNormas.PrevaleceLaEspecialidad; infer_instance

example : AplicacionDeNormas.PrevaleceLaEspecialidad { esReclamacionEconomica := true } := by decide

example : ¬ AplicacionDeNormas.PrevaleceLaEspecialidad {} := by decide

/-- [LGT 104.2] Períodos que no se incluyen en el cómputo de un plazo de resolución. -/
inductive PeriodoNoComputable where
  /-- Interrupción justificada que se especifique reglamentariamente. -/
  | interrupcionJustificadaReglamentaria
  /-- Dilación en el procedimiento por causa no imputable a la Administración tributaria. -/
  | dilacionNoImputableALaAdministracion
  /-- Período de suspensión del plazo producido conforme a la ley. -/
  | suspensionDelPlazo
  deriving Repr, DecidableEq

/-- [LGT 214.3] A efectos del cómputo de los plazos de resolución de este título se aplica el
art. 104.2: los tres períodos del apartado se excluyen del cómputo. -/
def SeExcluyeDelComputo (p : PeriodoNoComputable) : Bool :=
  match p with
  | .interrupcionJustificadaReglamentaria => true
  | .dilacionNoImputableALaAdministracion => true
  | .suspensionDelPlazo => true

theorem todo_periodo_del_104_2_se_excluye (p : PeriodoNoComputable) :
    SeExcluyeDelComputo p = true := by cases p <;> rfl

/-- [LGT 214.3] Plazo efectivo de resolución: el nominal más los períodos excluidos del cómputo
Interpretación: la exclusión amplía el plazo máximo en lugar de crear un plazo distinto, porque el
art. 104.2 la formula como regla de cómputo del mismo plazo.
Caso: un procedimiento de seis meses con un mes de suspensión del plazo tiene siete meses efectivos.
Fuente: art. 104.2 LGT, párrafo 3.º (BOE-A-2003-23186): «no se incluirán en el cómputo del plazo de
resolución». -/
def plazoEfectivo (nominal mesesExcluidos : Nat) : Nat := nominal + mesesExcluidos

theorem el_plazo_efectivo_supera_el_nominal (nominal mesesExcluidos : Nat)
    (h : 0 < mesesExcluidos) : nominal < plazoEfectivo nominal mesesExcluidos := by
  unfold plazoEfectivo; omega

/-- [LGT 215] Actos de los procedimientos de este título que deben ser motivados. -/
inductive ActoMotivable where
  /-- [LGT 215.1] La resolución del procedimiento especial, del recurso o de la reclamación. -/
  | resolucionDelProcedimiento
  /-- [LGT 215.2.a] La inadmisión de escritos de cualquier clase de los interesados. -/
  | inadmisionDeEscritos
  /-- [LGT 215.2.b] La suspensión de la ejecución de los actos impugnados. -/
  | suspensionDeLaEjecucion
  /-- [LGT 215.2.b] La denegación de la suspensión. -/
  | denegacionDeLaSuspension
  /-- [LGT 215.2.b] La inadmisión a trámite de la solicitud de suspensión. -/
  | inadmisionATramiteDeLaSolicitudDeSuspension
  /-- [LGT 215.2.c] La abstención de oficio por razón de la materia. -/
  | abstencionDeOficioPorRazonDeLaMateria
  /-- [LGT 215.2.d] La procedencia o improcedencia de la recusación. -/
  | recusacion
  /-- [LGT 215.2.d] La denegación del recibimiento a prueba. -/
  | denegacionDelRecibimientoAPrueba
  /-- [LGT 215.2.d] La denegación de cualquier diligencia de prueba. -/
  | denegacionDeDiligenciaDePrueba
  /-- [LGT 215.2.d] La caducidad de la instancia. -/
  | caducidadDeLaInstancia
  /-- [LGT 215.2.e] Los actos que limiten derechos subjetivos de los interesados. -/
  | limitacionDeDerechosSubjetivos
  /-- [LGT 215.2.f] La suspensión del procedimiento. -/
  | suspensionDelProcedimiento
  /-- [LGT 215.2.f] Las causas que impidan la continuación del procedimiento. -/
  | causaQueImpideLaContinuacion
  deriving Repr, DecidableEq

/-- [LGT 215.1] [LGT 215.2] Los trece actos que deben motivarse. -/
def actosQueSeMotivan : List ActoMotivable :=
  [.resolucionDelProcedimiento, .inadmisionDeEscritos, .suspensionDeLaEjecucion,
   .denegacionDeLaSuspension, .inadmisionATramiteDeLaSolicitudDeSuspension,
   .abstencionDeOficioPorRazonDeLaMateria, .recusacion, .denegacionDelRecibimientoAPrueba,
   .denegacionDeDiligenciaDePrueba, .caducidadDeLaInstancia, .limitacionDeDerechosSubjetivos,
   .suspensionDelProcedimiento, .causaQueImpideLaContinuacion]

theorem son_trece_actos_motivables : actosQueSeMotivan.length = 13 := rfl

/-- [LGT 215] Todo acto de los enumerados en el artículo debe motivarse. -/
theorem todo_acto_del_215_se_motiva (a : ActoMotivable) : a ∈ actosQueSeMotivan := by
  cases a <;> decide

/-- [LGT 215.2.b] También se motiva la denegación de la suspensión, no solo su concesión: es lo que
permite controlar la negativa. -/
theorem la_denegacion_de_la_suspension_tambien_se_motiva :
    ActoMotivable.denegacionDeLaSuspension ∈ actosQueSeMotivan ∧
      ActoMotivable.inadmisionATramiteDeLaSolicitudDeSuspension ∈ actosQueSeMotivan := by decide

/-- Resolución de un procedimiento de este título. -/
structure Resolucion where
  /-- Contiene una sucinta referencia a los hechos. -/
  exponeLosHechos : Bool := false
  /-- Contiene los fundamentos de derecho. -/
  exponeLosFundamentosDeDerecho : Bool := false
  /-- Está motivada. -/
  motivada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 215.1] La resolución debe ser motivada, con sucinta referencia a hechos y fundamentos de
derecho. -/
def Resolucion.EsMotivada (r : Resolucion) : Prop :=
  r.motivada = true ∧ r.exponeLosHechos = true ∧ r.exponeLosFundamentosDeDerecho = true

instance (r : Resolucion) : Decidable r.EsMotivada := by
  unfold Resolucion.EsMotivada; infer_instance

example : Resolucion.EsMotivada
    { motivada := true, exponeLosHechos := true, exponeLosFundamentosDeDerecho := true } := by
  decide

example : ¬ Resolucion.EsMotivada { motivada := true, exponeLosHechos := true } := by decide

/-- [LGT 215.1] Sin fundamentos de derecho no hay motivación, aunque la resolución se declare motivada
y relate los hechos. -/
theorem sin_fundamentos_no_hay_motivacion (r : Resolucion)
    (h : r.exponeLosFundamentosDeDerecho = false) : ¬ r.EsMotivada := by
  unfold Resolucion.EsMotivada
  simp [h]

/-! ## Clases de procedimientos especiales de revisión (art. 216) -/

/-- [LGT 216] Las cinco clases de procedimientos especiales de revisión. -/
inductive ProcedimientoEspecial where
  /-- [LGT 216.a] Revisión de actos nulos de pleno derecho. -/
  | nulidadPlenoDerecho
  /-- [LGT 216.b] Declaración de lesividad de actos anulables. -/
  | declaracionLesividad
  /-- [LGT 216.c] Revocación. -/
  | revocacion
  /-- [LGT 216.d] Rectificación de errores. -/
  | rectificacionErrores
  /-- [LGT 216.e] Devolución de ingresos indebidos. -/
  | devolucionIngresosIndebidos
  deriving Repr, DecidableEq

/-- [LGT 216] Los cinco procedimientos especiales. -/
def procedimientosEspeciales : List ProcedimientoEspecial :=
  [.nulidadPlenoDerecho, .declaracionLesividad, .revocacion, .rectificacionErrores,
   .devolucionIngresosIndebidos]

theorem son_cinco_procedimientos_especiales : procedimientosEspeciales.length = 5 := rfl

/-- [LGT 216] No hay procedimiento especial fuera de los cinco enumerados. -/
theorem todo_procedimiento_especial_esta_en_el_216 (p : ProcedimientoEspecial) :
    p ∈ procedimientosEspeciales := by cases p <;> decide

/-- [LGT 213.1.a] Medio por el que se sustancia cada procedimiento especial. La declaración de lesividad
entra en la clase a) por el art. 216.b, no porque sea revisión en vía administrativa: el art. 213.2 no la
exceptúa y su párrafo 2.º la configura como apertura de la vía jurisdiccional (ver `Fricción` en el
docstring del módulo). -/
def ProcedimientoEspecial.aMedio : ProcedimientoEspecial → Medio
  | .nulidadPlenoDerecho => .nulidadPlenoDerecho
  | .declaracionLesividad => .declaracionLesividad
  | .revocacion => .revocacion
  | .rectificacionErrores => .rectificacionErrores
  | .devolucionIngresosIndebidos => .devolucionIngresosIndebidos

/-- [LGT 213.1.a] Los cinco procedimientos especiales son medios de la clase a) del art. 213.1. -/
theorem los_cinco_son_medios_del_213_1_a (p : ProcedimientoEspecial) :
    p.aMedio.clase = some .procedimientoEspecial := by cases p <;> rfl

/-- Quién inicia el procedimiento de revisión. -/
inductive Iniciacion where
  /-- De oficio, por acuerdo del órgano competente. -/
  | deOficio
  /-- A instancia del interesado. -/
  | aInstancia
  deriving Repr, DecidableEq

/-- Efectos del transcurso del plazo máximo sin notificar resolución expresa. -/
inductive EfectoTranscurso where
  /-- Caducidad del procedimiento. -/
  | caducidad
  /-- Desestimación por silencio administrativo. -/
  | silencioDesestimatorio
  /-- Estimación por silencio administrativo. -/
  | silencioEstimatorio
  deriving Repr, DecidableEq

/-- [LGT 217.6] [LGT 220.2] Efecto común en los procedimientos de este título que distinguen según
quién inicia: caducidad de oficio y desestimación por silencio a instancia. -/
def efectoDelTranscurso : Iniciacion → EfectoTranscurso
  | .deOficio => .caducidad
  | .aInstancia => .silencioDesestimatorio

/-- [LGT 217.6] [LGT 220.2] El efecto no es el mismo según quién inicia. -/
theorem el_efecto_depende_de_quien_inicia :
    efectoDelTranscurso .deOficio ≠ efectoDelTranscurso .aInstancia := by decide

/-- [LGT 217.6] [LGT 220.2] En ningún caso se estima la solicitud por silencio. -/
theorem nunca_se_estima_por_silencio (i : Iniciacion) :
    efectoDelTranscurso i ≠ .silencioEstimatorio := by cases i <;> decide

/-! ## Nulidad de pleno derecho (art. 217) -/

/-- [LGT 217.1] Las siete causas tasadas de nulidad de pleno derecho. -/
inductive CausaNulidad where
  /-- [LGT 217.1.a] Actos que lesionen derechos y libertades susceptibles de amparo constitucional. -/
  | lesionaDerechosYLibertadesAmparables
  /-- [LGT 217.1.b] Actos dictados por órgano manifiestamente incompetente por razón de la materia o
  del territorio. -/
  | dictadoPorOrganoManifiestamenteIncompetente
  /-- [LGT 217.1.c] Actos con un contenido imposible. -/
  | contenidoImposible
  /-- [LGT 217.1.d] Actos constitutivos de infracción penal o dictados como consecuencia de esta. -/
  | constitutivoDeInfraccionPenal
  /-- [LGT 217.1.e] Actos dictados prescindiendo total y absolutamente del procedimiento legalmente
  establecido o de las normas que contienen las reglas esenciales para la formación de la voluntad en
  los órganos colegiados. -/
  | prescindeTotalmenteDelProcedimiento
  /-- [LGT 217.1.f] Actos expresos o presuntos contrarios al ordenamiento jurídico por los que se
  adquieren facultades o derechos cuando se carezca de los requisitos esenciales para su adquisición.
  -/
  | adquiereFacultadesSinRequisitosEsenciales
  /-- [LGT 217.1.g] Cualquier otra causa que se establezca expresamente en una disposición de rango
  legal. -/
  | otraEstablecidaEnUnaDisposicionDeRangoLegal
  deriving Repr, DecidableEq

/-- [LGT 217.1] Las siete causas de nulidad. -/
def causasDeNulidad : List CausaNulidad :=
  [.lesionaDerechosYLibertadesAmparables, .dictadoPorOrganoManifiestamenteIncompetente,
   .contenidoImposible, .constitutivoDeInfraccionPenal, .prescindeTotalmenteDelProcedimiento,
   .adquiereFacultadesSinRequisitosEsenciales, .otraEstablecidaEnUnaDisposicionDeRangoLegal]

theorem son_siete_causas_de_nulidad : causasDeNulidad.length = 7 := rfl

/-- [LGT 217.1] Las causas están tasadas: no hay nulidad de pleno derecho por causa distinta. -/
theorem toda_causa_de_nulidad_esta_tasada (c : CausaNulidad) : c ∈ causasDeNulidad := by
  cases c <;> decide

/-- [LGT 217.1.g] La letra g) es una cláusula abierta: solo opera si una disposición de rango legal
tipifica la causa. -/
def CausaNulidad.EsClausulaAbierta : CausaNulidad → Bool
  | .otraEstablecidaEnUnaDisposicionDeRangoLegal => true
  | .lesionaDerechosYLibertadesAmparables => false
  | .dictadoPorOrganoManifiestamenteIncompetente => false
  | .contenidoImposible => false
  | .constitutivoDeInfraccionPenal => false
  | .prescindeTotalmenteDelProcedimiento => false
  | .adquiereFacultadesSinRequisitosEsenciales => false

/-- [LGT 217.1.g] Solo la letra g) es cláusula abierta; las demás están cerradas por el texto. -/
theorem solo_la_letra_g_es_abierta (c : CausaNulidad) :
    c.EsClausulaAbierta = true ↔ c = .otraEstablecidaEnUnaDisposicionDeRangoLegal := by
  cases c <;> decide

/-- [LGT 217.2] Quién puede iniciar el procedimiento de nulidad. -/
inductive QuienInsta where
  /-- [LGT 217.2.a] El órgano que dictó el acto. -/
  | organoQueDictoElActo
  /-- [LGT 217.2.a] Su superior jerárquico. -/
  | superiorJerarquico
  /-- [LGT 217.2.b] El interesado. -/
  | interesado
  deriving Repr, DecidableEq

/-- [LGT 217.2] Iniciación que corresponde a cada legitimado: de oficio en las letras a) y a
instancia del interesado en la b). -/
def QuienInsta.iniciacion : QuienInsta → Iniciacion
  | .interesado => .aInstancia
  | .organoQueDictoElActo => .deOficio
  | .superiorJerarquico => .deOficio

/-- [LGT 217.2] [LGT 217.6] Quien insta de oficio no obtiene silencio estimatorio: su procedimiento
caduca, y el del interesado se tiene por desestimado. -/
theorem de_oficio_caduca_y_a_instancia_se_desestima (q : QuienInsta) :
    efectoDelTranscurso q.iniciacion =
      (if q = .interesado then .silencioDesestimatorio else .caducidad) := by
  cases q <;> rfl

/-- [LGT 217.1] La nulidad solo alcanza a los actos que hayan puesto fin a la vía administrativa o que
no hayan sido recurridos en plazo. -/
def ActoDel217 (a : Acto) : Prop :=
  a.pusoFinALaViaAdministrativa = true ∨ a.recurridoEnPlazo = false

instance (a : Acto) : Decidable (ActoDel217 a) := by unfold ActoDel217; infer_instance

example : ActoDel217 { pusoFinALaViaAdministrativa := true } := by decide

example : ActoDel217 { recurridoEnPlazo := false } := by decide

example : ¬ ActoDel217 { pusoFinALaViaAdministrativa := false, recurridoEnPlazo := true } := by decide

/-- Expediente de declaración de nulidad de pleno derecho. -/
structure ExpedienteNulidad where
  /-- Acto cuya nulidad se pretende. -/
  acto : Acto := {}
  /-- [LGT 217.1] Causas alegadas. -/
  causas : List CausaNulidad := []
  /-- [LGT 217.1.g] Disposición de rango legal que tipifica la causa de la letra g). -/
  disposicionDeRangoLegalTipificaLaCausa : Bool := false
  /-- [LGT 217.4] Dictamen favorable previo del órgano consultivo. -/
  dictamenFavorable : Bool := false
  /-- [LGT 217.4] Existe Consejo de Estado u órgano equivalente de la comunidad autónoma. -/
  existeOrganoConsultivo : Bool := true
  /-- [LGT 217.6] Meses transcurridos hasta la notificación de la resolución. -/
  mesesHastaLaResolucion : Nat := 0
  deriving Repr

/-- [LGT 217] Presupuestos para declarar la nulidad de pleno derecho: acto revisable ([LGT 213.3]) y
del art. 217.1, con alguna causa tasada, con la letra g) cubierta por una disposición de rango legal y
con dictamen favorable del órgano consultivo cuando exista ([LGT 217.4]). -/
def ExpedienteNulidad.Procede (e : ExpedienteNulidad) : Prop :=
  Revisable e.acto ∧ ActoDel217 e.acto ∧ e.causas ≠ [] ∧
    (e.causas.any CausaNulidad.EsClausulaAbierta = false ∨
      e.disposicionDeRangoLegalTipificaLaCausa = true) ∧
    (e.dictamenFavorable = true ∨ e.existeOrganoConsultivo = false)

instance (e : ExpedienteNulidad) : Decidable e.Procede := by
  unfold ExpedienteNulidad.Procede; infer_instance

example : ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true }, causas := [.contenidoImposible],
      dictamenFavorable := true } := by decide

example : ¬ ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true }, causas := [],
      dictamenFavorable := true } := by decide

example : ¬ ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true }, causas := [.contenidoImposible] } := by decide

example : ¬ ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true, sentenciaJudicialFirme := true },
      causas := [.contenidoImposible], dictamenFavorable := true } := by decide

example : ¬ ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true },
      causas := [.otraEstablecidaEnUnaDisposicionDeRangoLegal], dictamenFavorable := true } := by
  decide

example : ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true },
      causas := [.otraEstablecidaEnUnaDisposicionDeRangoLegal],
      disposicionDeRangoLegalTipificaLaCausa := true, dictamenFavorable := true } := by decide

example : ExpedienteNulidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true }, causas := [.contenidoImposible],
      existeOrganoConsultivo := false } := by decide

/-- Acuerdo motivado de inadmisión a trámite de la solicitud del interesado. -/
structure Inadmitibilidad where
  /-- Acto al que se refiere la solicitud. -/
  acto : Acto := {}
  /-- [LGT 217.3] La solicitud se basa en alguna causa del apartado 1. -/
  seBasaEnUnaCausaDelApartado1 : Bool := true
  /-- [LGT 217.3] La solicitud carece manifiestamente de fundamento. -/
  careceManifiestamenteDeFundamento : Bool := false
  /-- [LGT 217.3] Se desestimaron en cuanto al fondo otras solicitudes sustancialmente iguales. -/
  otrasSolicitudesIgualesDesestimadasEnCuantoAlFondo : Bool := false
  /-- [LGT 217.3] Se ha recabado el dictamen del órgano consultivo. -/
  dictamenRecabado : Bool := false
  deriving Repr

/-- [LGT 217.3] La inadmisión a trámite procede cuando el acto no es firme en vía administrativa
—esto es, cuando no puso fin a ella ([LGT 217.7])—, cuando la solicitud no se basa en una causa del
apartado 1, cuando carece manifiestamente de fundamento y cuando se desestimaron en cuanto al fondo
otras solicitudes sustancialmente iguales; el acuerdo debe ser motivado ([LGT 215.2.a]). -/
def Inadmitibilidad.Procede (i : Inadmitibilidad) : Prop :=
  i.acto.pusoFinALaViaAdministrativa = false ∨ i.seBasaEnUnaCausaDelApartado1 = false ∨
    i.careceManifiestamenteDeFundamento = true ∨
      i.otrasSolicitudesIgualesDesestimadasEnCuantoAlFondo = true

instance (i : Inadmitibilidad) : Decidable i.Procede := by
  unfold Inadmitibilidad.Procede; infer_instance

example : ¬ Inadmitibilidad.Procede
    { acto := { pusoFinALaViaAdministrativa := true } } := by decide

example : Inadmitibilidad.Procede
    { acto := { pusoFinALaViaAdministrativa := false } } := by decide

example : Inadmitibilidad.Procede { seBasaEnUnaCausaDelApartado1 := false } := by decide

example : Inadmitibilidad.Procede { careceManifiestamenteDeFundamento := true } := by decide

example : Inadmitibilidad.Procede
    { otrasSolicitudesIgualesDesestimadasEnCuantoAlFondo := true } := by decide

/-- [LGT 217.3] La inadmisión no necesita dictamen: el acuerdo procede igual con dictamen recabado o
sin él. -/
theorem la_inadmision_no_exige_dictamen :
    Inadmitibilidad.Procede { careceManifiestamenteDeFundamento := true, dictamenRecabado := false } ∧
      Inadmitibilidad.Procede
        { careceManifiestamenteDeFundamento := true, dictamenRecabado := true } := by decide

/-- [LGT 217.4] Trámites de audiencia del procedimiento de nulidad. -/
structure Audiencia217 where
  /-- Se da audiencia al interesado. -/
  audienciaAlInteresado : Bool := false
  /-- Se oye a quienes el acto reconoció derechos. -/
  oidosLosTitularesDeDerechosReconocidos : Bool := false
  /-- Se oye a quienes el acto afectó en sus intereses. -/
  oidosLosAfectadosPorElActo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 217.4] La audiencia del apartado exige oír a los tres: al interesado, a los titulares de
derechos reconocidos por el acto y a los afectados por él. -/
def Audiencia217.Cumplida (a : Audiencia217) : Prop :=
  a.audienciaAlInteresado = true ∧ a.oidosLosTitularesDeDerechosReconocidos = true ∧
    a.oidosLosAfectadosPorElActo = true

instance (a : Audiencia217) : Decidable a.Cumplida := by
  unfold Audiencia217.Cumplida; infer_instance

example : Audiencia217.Cumplida
    { audienciaAlInteresado := true, oidosLosTitularesDeDerechosReconocidos := true,
      oidosLosAfectadosPorElActo := true } := by decide

/-- [LGT 217.4] Oír solo al interesado no basta cuando el acto reconoció derechos a un tercero. -/
example : ¬ Audiencia217.Cumplida { audienciaAlInteresado := true } := by decide

/-- [LGT 217.4] La declaración de nulidad requiere dictamen favorable previo del Consejo de Estado u
órgano equivalente de la respectiva comunidad autónoma, si lo hubiere. -/
def ExigeDictamen (existeOrganoConsultivo : Bool) : Prop := existeOrganoConsultivo = true

instance (existeOrganoConsultivo : Bool) : Decidable (ExigeDictamen existeOrganoConsultivo) := by
  unfold ExigeDictamen; infer_instance

example : ExigeDictamen true := by decide

example : ¬ ExigeDictamen false := by decide

/-- Órgano que resuelve en el ámbito del Estado. -/
inductive OrganoEstatal where
  /-- [LGT 217.5] [LGT 218.4] El Ministro de Hacienda. -/
  | ministroDeHacienda
  /-- El órgano de la comunidad autónoma. -/
  | organoDeLaComunidadAutonoma
  deriving Repr, DecidableEq

/-- [LGT 217.5] [LGT 218.4] En el ámbito de competencias del Estado resuelven el Ministro de Hacienda;
fuera de él, el órgano autonómico. -/
def organoEnAmbito (ambitoEstatal : Bool) : OrganoEstatal :=
  if ambitoEstatal then .ministroDeHacienda else .organoDeLaComunidadAutonoma

/-- [LGT 217.5] [LGT 218.4] La nulidad y la lesividad las resuelve el Ministro de Hacienda en el
ámbito del Estado. -/
theorem en_el_ambito_del_estado_resuelve_el_ministro :
    organoEnAmbito true = .ministroDeHacienda ∧
      organoEnAmbito false = .organoDeLaComunidadAutonoma := by decide

/-- [LGT 217.6] Plazo máximo para notificar resolución expresa en la nulidad: un año, doce meses. -/
def plazoMaximoNulidadMeses : Nat := 12

/-- [LGT 217.6] ¿Se notificó la resolución dentro del año? -/
def ExpedienteNulidad.NotificadoEnPlazo (e : ExpedienteNulidad) : Prop :=
  e.mesesHastaLaResolucion ≤ plazoMaximoNulidadMeses

instance (e : ExpedienteNulidad) : Decidable e.NotificadoEnPlazo := by
  unfold ExpedienteNulidad.NotificadoEnPlazo; infer_instance

example : ExpedienteNulidad.NotificadoEnPlazo { mesesHastaLaResolucion := 12 } := by decide

example : ¬ ExpedienteNulidad.NotificadoEnPlazo { mesesHastaLaResolucion := 13 } := by decide

/-- [LGT 217.6] Efectos del transcurso del año: caducidad del procedimiento iniciado de oficio y
desestimación por silencio de la solicitud del interesado. -/
def EfectoNulidad (q : QuienInsta) : EfectoTranscurso := efectoDelTranscurso q.iniciacion

theorem la_nulidad_de_oficio_caduca_y_a_instancia_se_desestima :
    EfectoNulidad .organoQueDictoElActo = .caducidad ∧
      EfectoNulidad .superiorJerarquico = .caducidad ∧
        EfectoNulidad .interesado = .silencioDesestimatorio := by decide

/-- [LGT 217.6.a] La caducidad no impide iniciar de nuevo otro procedimiento con posterioridad. -/
def LaCaducidadImpideReiniciar : Bool := false

theorem la_caducidad_no_impide_reiniciar : LaCaducidadImpideReiniciar = false := rfl

/-- [LGT 217.7] Formas de terminación del procedimiento de nulidad. -/
inductive TerminacionNulidad where
  /-- Resolución expresa. -/
  | resolucionExpresa
  /-- Resolución presunta. -/
  | resolucionPresunta
  /-- Acuerdo de inadmisión a trámite de la solicitud del interesado. -/
  | acuerdoDeInadmisionATramite
  deriving Repr, DecidableEq

/-- [LGT 217.7] Las tres formas de terminación ponen fin a la vía administrativa. -/
def TerminacionNulidad.PoneFinALaViaAdministrativa : TerminacionNulidad → Bool
  | .resolucionExpresa => true
  | .resolucionPresunta => true
  | .acuerdoDeInadmisionATramite => true

/-- [LGT 217.7] Incluso el acuerdo de inadmisión pone fin a la vía administrativa. -/
theorem la_inadmision_agota_la_via (t : TerminacionNulidad) :
    t.PoneFinALaViaAdministrativa = true := by cases t <;> rfl

/-- [LGT 217.4] Una nulidad sin dictamen favorable no se declara, aunque concurra una causa del
apartado 1 y exista órgano consultivo. -/
theorem sin_dictamen_no_hay_declaracion_de_nulidad (c : CausaNulidad) :
    ¬ ExpedienteNulidad.Procede
        { acto := { pusoFinALaViaAdministrativa := true }, causas := [c],
          dictamenFavorable := false, existeOrganoConsultivo := true } := by
  cases c <;> decide

/-! ## Declaración de lesividad de actos anulables (art. 218) -/

/-- [LGT 218.1] Cauces por los que la Administración tributaria puede anular en perjuicio de los
interesados sus propios actos y resoluciones: la nulidad de pleno derecho del art. 217 y la
rectificación de errores del art. 220. -/
def caucesParaAnularEnPerjuicio : List Medio := [.nulidadPlenoDerecho, .rectificacionErrores]

/-- [LGT 218.1] ¿Puede anularse en perjuicio de los interesados por este medio? -/
def PuedeAnularEnPerjuicio (m : Medio) : Bool := decide (m ∈ caucesParaAnularEnPerjuicio)

/-- [LGT 218.1] Fuera de los arts. 217 y 220 la Administración tributaria no puede anular en perjuicio
de los interesados sus propios actos: solo declararlos lesivos e impugnarlos ante la jurisdicción
contencioso-administrativa. -/
theorem fuera_de_217_y_220_no_se_anula_en_perjuicio :
    PuedeAnularEnPerjuicio .revocacion = false ∧
      PuedeAnularEnPerjuicio .devolucionIngresosIndebidos = false ∧
        PuedeAnularEnPerjuicio .declaracionLesividad = false := by decide

/-- [LGT 218.1] Los dos cauces que sí lo permiten son la nulidad y la rectificación. -/
theorem por_nulidad_y_rectificacion_si :
    PuedeAnularEnPerjuicio .nulidadPlenoDerecho = true ∧
      PuedeAnularEnPerjuicio .rectificacionErrores = true := by decide

/-- Acto o resolución propio que la Administración tributaria declara lesivo para el interés público. -/
structure Lesividad where
  /-- Acto o resolución favorable a los interesados. -/
  acto : Acto := {}
  /-- [LGT 218.1] El acto incurre en cualquier infracción del ordenamiento jurídico. -/
  incurreEnInfraccionDelOrdenamientoJuridico : Bool := false
  /-- [LGT 218.2] Años transcurridos desde que se notificó el acto administrativo. -/
  aniosDesdeLaNotificacion : Nat := 0
  /-- [LGT 218.2] Se ha dado audiencia previa a cuantos aparezcan como interesados. -/
  audienciaPreviaALosInteresados : Bool := true
  /-- [LGT 218.3] Meses transcurridos desde la iniciación sin declarar la lesividad. -/
  mesesDesdeLaIniciacion : Nat := 0
  deriving Repr

/-- [LGT 218.2] La declaración de lesividad no puede adoptarse una vez transcurridos cuatro años desde
que se notificó el acto administrativo. -/
def plazoMaximoLesividadAnios : Nat := 4

/-- [LGT 218.3] Transcurridos tres meses desde la iniciación del procedimiento sin que se hubiera
declarado la lesividad, se produce la caducidad. -/
def plazoMaximoDeclaracionLesividadMeses : Nat := 3

/-- [LGT 218.1] [LGT 218.2] Presupuestos de la declaración de lesividad: acto favorable a los
interesados, infractor del ordenamiento jurídico, dentro de los cuatro años desde la notificación y
con audiencia previa de cuantos aparezcan como interesados. -/
def Lesividad.Procede (l : Lesividad) : Prop :=
  l.acto.favorableAlInteresado = true ∧ l.incurreEnInfraccionDelOrdenamientoJuridico = true ∧
    l.aniosDesdeLaNotificacion < plazoMaximoLesividadAnios ∧ l.audienciaPreviaALosInteresados = true

instance (l : Lesividad) : Decidable l.Procede := by
  unfold Lesividad.Procede; infer_instance

example : Lesividad.Procede
    { acto := { favorableAlInteresado := true }, incurreEnInfraccionDelOrdenamientoJuridico := true,
      aniosDesdeLaNotificacion := 3 } := by decide

/-- [LGT 218.2] Al cuarto año ya han transcurrido los cuatro años: la lesividad no puede declararse. -/
example : ¬ Lesividad.Procede
    { acto := { favorableAlInteresado := true }, incurreEnInfraccionDelOrdenamientoJuridico := true,
      aniosDesdeLaNotificacion := 4 } := by decide

/-- [LGT 218.1] Un acto desfavorable al interesado no es declarable lesivo: la lesividad protege el
interés público frente a un acto favorable. -/
example : ¬ Lesividad.Procede
    { acto := { favorableAlInteresado := false }, incurreEnInfraccionDelOrdenamientoJuridico := true } := by
  decide

/-- [LGT 218.2] Sin audiencia previa no hay declaración de lesividad. -/
example : ¬ Lesividad.Procede
    { acto := { favorableAlInteresado := true }, incurreEnInfraccionDelOrdenamientoJuridico := true,
      audienciaPreviaALosInteresados := false } := by decide

/-- [LGT 218.3] La lesividad solo queda declarada si se declara dentro de los tres meses. -/
def Lesividad.DeclaradaEnPlazo (l : Lesividad) : Prop :=
  l.mesesDesdeLaIniciacion ≤ plazoMaximoDeclaracionLesividadMeses

instance (l : Lesividad) : Decidable l.DeclaradaEnPlazo := by
  unfold Lesividad.DeclaradaEnPlazo; infer_instance

example : Lesividad.DeclaradaEnPlazo { mesesDesdeLaIniciacion := 3 } := by decide

example : ¬ Lesividad.DeclaradaEnPlazo { mesesDesdeLaIniciacion := 4 } := by decide

/-- [LGT 218.3] Efecto del transcurso de los tres meses: caducidad del procedimiento. -/
def EfectoLesividad : EfectoTranscurso := .caducidad

/-- [LGT 218.3] La lesividad caduca y nunca se estima ni se desestima por silencio: no hay solicitud
del interesado que desestimar. -/
theorem la_lesividad_caduca_sin_silencio : EfectoLesividad = .caducidad := rfl

/-- [LGT 218.4] En el ámbito de la Administración General del Estado la declaración de lesividad
corresponde al Ministro de Hacienda. -/
theorem la_lesividad_la_declara_el_ministro_en_la_age :
    organoEnAmbito true = .ministroDeHacienda := by decide

/-! ## Revocación (art. 219) -/

/-- [LGT 66] Plazo de prescripción de los derechos de la Administración y de los obligados: cuatro
años. El art. 219.2 y el art. 220.1 lo toman como límite temporal de la revocación y de la
rectificación.
Caso: un acto notificado el 10 de mayo de 2021 no puede revocarse el 11 de mayo de 2025 y sí el 9 de
mayo de 2025.
Fuente: art. 66.a) y b) LGT (BOE-A-2003-23186): «prescribirán a los cuatro años». -/
def plazoDePrescripcionAnios : Nat := 4

/-- [LGT 219.1] Causas de revocación en beneficio de los interesados. -/
inductive CausaRevocacion where
  /-- [LGT 219.1] El acto infringe manifiestamente la ley. -/
  | infringeManifiestamenteLaLey
  /-- [LGT 219.1] Circunstancias sobrevenidas que afecten a una situación jurídica particular ponen de
  manifiesto la improcedencia del acto dictado. -/
  | circunstanciasSobrevenidas
  /-- [LGT 219.1] En la tramitación del procedimiento se ha producido indefensión a los interesados. -/
  | indefensionEnLaTramitacion
  deriving Repr, DecidableEq

/-- [LGT 219.1] Las tres causas de revocación. -/
def causasDeRevocacion : List CausaRevocacion :=
  [.infringeManifiestamenteLaLey, .circunstanciasSobrevenidas, .indefensionEnLaTramitacion]

theorem son_tres_causas_de_revocacion : causasDeRevocacion.length = 3 := rfl

/-- [LGT 219.1] Las causas están tasadas. -/
theorem toda_causa_de_revocacion_esta_tasada (c : CausaRevocacion) : c ∈ causasDeRevocacion := by
  cases c <;> decide

/-- Expediente de revocación de un acto de aplicación de los tributos o de imposición de sanciones. -/
structure Revocacion where
  /-- Acto cuya revocación se pretende. -/
  acto : Acto := {}
  /-- [LGT 219.1] Causa concurrente, si alguna. -/
  causa : Option CausaRevocacion := none
  /-- [LGT 219.1] La revocación se acuerda en beneficio de los interesados. -/
  enBeneficioDeLosInteresados : Bool := true
  /-- [LGT 219.1, párrafo 2.º] Constituiría dispensa o exención no permitida por las normas
  tributarias. -/
  constituyeDispensaOExencionNoPermitida : Bool := false
  /-- [LGT 219.1, párrafo 2.º] Es contraria al principio de igualdad. -/
  contrariaAlPrincipioDeIgualdad : Bool := false
  /-- [LGT 219.1, párrafo 2.º] Es contraria al interés público. -/
  contrariaAlInteresPublico : Bool := false
  /-- [LGT 219.1, párrafo 2.º] Es contraria al ordenamiento jurídico. -/
  contrariaAlOrdenamientoJuridico : Bool := false
  /-- [LGT 219.2] Años transcurridos (límite del plazo de prescripción). -/
  aniosTranscurridos : Nat := 0
  /-- [LGT 219.3] Resuelve un órgano distinto del que dictó el acto. -/
  organoDistintoDelQueDictoElActo : Bool := true
  /-- [LGT 219.3] El expediente incluye informe del órgano con funciones de asesoramiento jurídico. -/
  informeDeAsesoramientoJuridico : Bool := true
  /-- [LGT 219.3] Se dio audiencia a los interesados. -/
  audienciaALosInteresados : Bool := true
  /-- [LGT 219.4] Meses transcurridos hasta la notificación de la resolución. -/
  mesesHastaLaResolucion : Nat := 0
  deriving Repr

/-- [LGT 219] Presupuestos de la revocación: que no haya recaído resolución económico-administrativa
sobre el acto ([LGT 213.2]), una causa del apartado 1, que se acuerde en beneficio de los interesados,
que no incurra en ninguno de los cuatro límites del párrafo 2.º, que no haya transcurrido el plazo de
prescripción ([LGT 219.2]) y que concurran las garantías procedimentales del apartado 3. -/
def Revocacion.Procede (r : Revocacion) : Prop :=
  r.acto.resueltoEnViaEconomica = false ∧ r.causa.isSome = true ∧
    r.enBeneficioDeLosInteresados = true ∧ r.constituyeDispensaOExencionNoPermitida = false ∧
      r.contrariaAlPrincipioDeIgualdad = false ∧ r.contrariaAlInteresPublico = false ∧
        r.contrariaAlOrdenamientoJuridico = false ∧ r.aniosTranscurridos < plazoDePrescripcionAnios ∧
          r.organoDistintoDelQueDictoElActo = true ∧ r.informeDeAsesoramientoJuridico = true ∧
            r.audienciaALosInteresados = true

instance (r : Revocacion) : Decidable r.Procede := by
  unfold Revocacion.Procede; infer_instance

example : Revocacion.Procede { causa := some .indefensionEnLaTramitacion } := by decide

/-- [LGT 219.1] Sin causa del apartado 1 no hay revocación: la revocación no es un recurso libre. -/
example : ¬ Revocacion.Procede {} := by decide

/-- [LGT 219.1] La revocación no puede constituir dispensa o exención no permitida. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, constituyeDispensaOExencionNoPermitida := true } := by
  decide

/-- [LGT 219.1] Ni ser contraria al principio de igualdad. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, contrariaAlPrincipioDeIgualdad := true } := by decide

/-- [LGT 219.1] Ni al interés público. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, contrariaAlInteresPublico := true } := by decide

/-- [LGT 219.1] Ni al ordenamiento jurídico. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, contrariaAlOrdenamientoJuridico := true } := by decide

/-- [LGT 219.1] La revocación ha de beneficiar al interesado. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, enBeneficioDeLosInteresados := false } := by decide

/-- [LGT 219.2] Transcurrido el plazo de prescripción no cabe revocar. -/
example : ¬ Revocacion.Procede
    { causa := some .circunstanciasSobrevenidas, aniosTranscurridos := 4 } := by decide

example : Revocacion.Procede
    { causa := some .circunstanciasSobrevenidas, aniosTranscurridos := 3 } := by decide

/-- [LGT 219.3] No puede revocar el mismo órgano que dictó el acto. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, organoDistintoDelQueDictoElActo := false } := by decide

/-- [LGT 219.3] Sin informe del órgano con funciones de asesoramiento jurídico no hay revocación. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, informeDeAsesoramientoJuridico := false } := by decide

/-- [LGT 219.3] Sin audiencia a los interesados no hay revocación. -/
example : ¬ Revocacion.Procede
    { causa := some .infringeManifiestamenteLaLey, audienciaALosInteresados := false } := by decide

/-- [LGT 213.2] Sobre un acto con resolución económico-administrativa no cabe revocación, que es la
consecuencia práctica de que el art. 213.2 no exceptúe el art. 219. -/
example : ¬ Revocacion.Procede
    { acto := { resueltoEnViaEconomica := true }, causa := some .infringeManifiestamenteLaLey } := by
  decide

/-- [LGT 219.4] Plazo máximo para notificar resolución expresa en la revocación: seis meses. -/
def plazoMaximoRevocacionMeses : Nat := 6

/-- [LGT 219.4] ¿Se notificó la resolución dentro de los seis meses? -/
def Revocacion.NotificadaEnPlazo (r : Revocacion) : Prop :=
  r.mesesHastaLaResolucion ≤ plazoMaximoRevocacionMeses

instance (r : Revocacion) : Decidable r.NotificadaEnPlazo := by
  unfold Revocacion.NotificadaEnPlazo; infer_instance

example : Revocacion.NotificadaEnPlazo { mesesHastaLaResolucion := 6 } := by decide

example : ¬ Revocacion.NotificadaEnPlazo { mesesHastaLaResolucion := 7 } := by decide

/-- [LGT 219.3] El procedimiento de revocación se inicia siempre de oficio. -/
def iniciacionRevocacion : Iniciacion := .deOficio

theorem la_revocacion_se_inicia_siempre_de_oficio :
    iniciacionRevocacion = .deOficio := rfl

/-- [LGT 219.4] Transcurrido el plazo sin resolución expresa se produce la caducidad del
procedimiento. -/
def EfectoRevocacion : EfectoTranscurso := efectoDelTranscurso iniciacionRevocacion

theorem la_revocacion_caduca_y_no_hay_silencio : EfectoRevocacion = .caducidad := rfl

/-! ## Rectificación de errores (art. 220) -/

/-- [LGT 220.1] Clases de error rectificables. -/
inductive ClaseError where
  /-- Error material. -/
  | material
  /-- Error de hecho. -/
  | deHecho
  /-- Error aritmético. -/
  | aritmetico
  deriving Repr, DecidableEq

/-- [LGT 220.1] Las tres clases de error del artículo. -/
def clasesDeError : List ClaseError := [.material, .deHecho, .aritmetico]

theorem son_tres_clases_de_error : clasesDeError.length = 3 := rfl

/-- [LGT 220.1] Fuera de las tres clases no hay rectificación por este procedimiento. -/
theorem toda_clase_de_error_es_rectificable (c : ClaseError) : c ∈ clasesDeError := by
  cases c <;> decide

/-- Expediente de rectificación de errores. -/
structure Rectificacion where
  /-- Acto o resolución que se rectifica. -/
  acto : Acto := {}
  /-- [LGT 220.1] Clase de error apreciado. -/
  clase : ClaseError := .material
  /-- [LGT 220.1] El error de hecho resulta de los propios documentos incorporados al expediente. -/
  resultaDeLosDocumentosIncorporados : Bool := true
  /-- [LGT 220.1] Años transcurridos desde el acto. -/
  aniosTranscurridos : Nat := 0
  /-- [LGT 220.1] La resolución corrige el error en la cuantía o en cualquier otro elemento. -/
  corrigeElError : Bool := true
  /-- [LGT 220.2] Iniciación del procedimiento. -/
  iniciacion : Iniciacion := .deOficio
  /-- [LGT 220.2] Meses transcurridos hasta la notificación de la resolución. -/
  mesesHastaLaResolucion : Nat := 0
  deriving Repr

/-- [LGT 220.1] La rectificación cabe «en cualquier momento», siempre que no haya transcurrido el plazo
de prescripción. -/
def Rectificacion.DentroDelPlazoDePrescripcion (r : Rectificacion) : Prop :=
  r.aniosTranscurridos < plazoDePrescripcionAnios

instance (r : Rectificacion) : Decidable r.DentroDelPlazoDePrescripcion := by
  unfold Rectificacion.DentroDelPlazoDePrescripcion; infer_instance

/-- [LGT 220.1] Rectificación de los actos propios por cualquier error material, de hecho o aritmético
mientras no haya transcurrido el plazo de prescripción, corrigiendo la cuantía o el elemento erróneo. -/
def Rectificacion.Procede (r : Rectificacion) : Prop :=
  r.DentroDelPlazoDePrescripcion ∧ r.corrigeElError = true

instance (r : Rectificacion) : Decidable r.Procede := by
  unfold Rectificacion.Procede Rectificacion.DentroDelPlazoDePrescripcion; infer_instance

/-- [LGT 220.1, párrafo 2.º] Rectificación de las resoluciones de reclamaciones
económico-administrativas.
Interpretación: el párrafo 2.º se lee como regla especial —solo el error de hecho que resulte de los
propios documentos incorporados al expediente— y no como un ejemplo del párrafo 1.º, porque de otro
modo el «en particular» no añadiría nada.
Caso: una resolución de reclamación con una suma equivocada (error aritmético) no se rectifica por
esta vía, aunque el mismo error en una liquidación propia sí; y el error de hecho sin respaldo
documental tampoco.
Fuente: art. 220.1 LGT, párrafo 2.º (BOE-A-2003-23186): «En particular, se rectificarán por este
procedimiento los actos y las resoluciones de las reclamaciones económico-administrativas en los que
se hubiera incurrido en error de hecho que resulte de los propios documentos incorporados al
expediente». -/
def Rectificacion.ProcedeEnResolucionEconomica (r : Rectificacion) : Prop :=
  r.acto.esResolucionEconomica = true ∧ r.clase = .deHecho ∧
    r.resultaDeLosDocumentosIncorporados = true ∧ r.DentroDelPlazoDePrescripcion

instance (r : Rectificacion) : Decidable r.ProcedeEnResolucionEconomica := by
  unfold Rectificacion.ProcedeEnResolucionEconomica Rectificacion.DentroDelPlazoDePrescripcion
  infer_instance

example : Rectificacion.Procede { clase := .aritmetico } := by decide

/-- [LGT 220.1] La resolución de una reclamación solo se rectifica por error de hecho documentado. -/
example : ¬ Rectificacion.ProcedeEnResolucionEconomica
    { acto := { esResolucionEconomica := true }, clase := .aritmetico } := by decide

example : ¬ Rectificacion.ProcedeEnResolucionEconomica
    { acto := { esResolucionEconomica := true }, clase := .deHecho,
      resultaDeLosDocumentosIncorporados := false } := by decide

example : Rectificacion.ProcedeEnResolucionEconomica
    { acto := { esResolucionEconomica := true }, clase := .deHecho } := by decide

/-- [LGT 220.1] Transcurrido el plazo de prescripción no se rectifica nada, ni por el procedimiento
general ni por la regla especial de las resoluciones económico-administrativas. -/
theorem sin_plazo_de_prescripcion_no_hay_rectificacion (r : Rectificacion)
    (h : r.aniosTranscurridos = plazoDePrescripcionAnios) :
    ¬ r.Procede ∧ ¬ r.ProcedeEnResolucionEconomica := by
  constructor
  · unfold Rectificacion.Procede Rectificacion.DentroDelPlazoDePrescripcion
    simp [h]
  · unfold Rectificacion.ProcedeEnResolucionEconomica Rectificacion.DentroDelPlazoDePrescripcion
    simp [h]

/-- [LGT 220.2] Plazo máximo para notificar resolución expresa: seis meses. -/
def plazoMaximoRectificacionMeses : Nat := 6

/-- [LGT 220.2] ¿Se notificó la resolución dentro de los seis meses? -/
def Rectificacion.NotificadaEnPlazo (r : Rectificacion) : Prop :=
  r.mesesHastaLaResolucion ≤ plazoMaximoRectificacionMeses

instance (r : Rectificacion) : Decidable r.NotificadaEnPlazo := by
  unfold Rectificacion.NotificadaEnPlazo; infer_instance

example : Rectificacion.NotificadaEnPlazo { mesesHastaLaResolucion := 6 } := by decide

example : ¬ Rectificacion.NotificadaEnPlazo { mesesHastaLaResolucion := 7 } := by decide

/-- [LGT 220.2] Efectos del transcurso: caducidad de oficio y desestimación por silencio a instancia. -/
def EfectoRectificacion (i : Iniciacion) : EfectoTranscurso := efectoDelTranscurso i

/-- [LGT 220.2] Los dos efectos del apartado. -/
theorem el_transcurso_en_la_rectificacion_caduca_o_desestima :
    EfectoRectificacion .deOficio = .caducidad ∧
      EfectoRectificacion .aInstancia = .silencioDesestimatorio := by decide

/-- [LGT 220.3] Recursos contra la resolución de rectificación. -/
def recursosContraLaRectificacion : List Medio := [.recursoReposicion, .reclamacionEconomica]

/-- [LGT 220.3] Las resoluciones de rectificación son susceptibles de reposición y de reclamación
económico-administrativa. -/
theorem la_rectificacion_se_recurre :
    CabeTrasResolucionEconomica .rectificacionErrores = true ∧
      recursosContraLaRectificacion = [.recursoReposicion, .reclamacionEconomica] := by decide

/-! ## Devolución de ingresos indebidos (art. 221) -/

/-- [LGT 221.1] Los cuatro supuestos de devolución de ingresos indebidos. -/
inductive SupuestoDevolucion where
  /-- [LGT 221.1.a] Duplicidad en el pago de deudas tributarias o sanciones. -/
  | duplicidadEnElPago
  /-- [LGT 221.1.b] Cantidad pagada superior al importe a ingresar resultante de un acto
  administrativo o de una autoliquidación. -/
  | excesoSobreElImporteAIngresar
  /-- [LGT 221.1.c] Cantidades ingresadas por deudas o sanciones después de transcurridos los plazos de
  prescripción. -/
  | ingresoDeDeudaPrescrita
  /-- [LGT 221.1.d] Cualquier otro supuesto que establezca la normativa tributaria. -/
  | otroPrevistoEnLaNormativaTributaria
  deriving Repr, DecidableEq

/-- [LGT 221.1] Los cuatro supuestos. -/
def supuestosDeDevolucion : List SupuestoDevolucion :=
  [.duplicidadEnElPago, .excesoSobreElImporteAIngresar, .ingresoDeDeudaPrescrita,
   .otroPrevistoEnLaNormativaTributaria]

theorem son_cuatro_supuestos_de_devolucion : supuestosDeDevolucion.length = 4 := rfl

/-- [LGT 221.1] Los supuestos están tasados. -/
theorem todo_supuesto_de_devolucion_esta_tasado (s : SupuestoDevolucion) :
    s ∈ supuestosDeDevolucion := by cases s <;> decide

/-- Ingreso cuya devolución se pretende. -/
structure IngresoIndebido where
  /-- [LGT 221.1] Supuesto alegado. -/
  supuesto : SupuestoDevolucion := .duplicidadEnElPago
  /-- [LGT 221.1] El supuesto está acreditado por los hechos. -/
  supuestoAcreditado : Bool := true
  /-- [LGT 221.1.c] Las cantidades se satisfacieron en la regularización voluntaria del art. 252. -/
  regularizacionVoluntariaDelArt252 : Bool := false
  /-- [LGT 221.3] El acto en virtud del cual se ingresó ha adquirido firmeza. -/
  actoFirme : Bool := false
  /-- [LGT 221.4] El ingreso deriva de una autoliquidación. -/
  deAutoliquidacion : Bool := false
  /-- [LGT 221.1] El procedimiento se inicia a instancia del interesado. -/
  aInstanciaDelInteresado : Bool := false
  /-- [LGT 221.1, párrafo 2.º] Meses transcurridos hasta la notificación de la resolución. -/
  mesesHastaLaResolucion : Nat := 0
  deriving Repr

/-- [LGT 221.1.c] Prohibición de devolver lo ingresado en la regularización voluntaria del art. 252.
Interpretación: la prohibición se limita al supuesto de la letra c), donde el texto la escribe, salvo
que se adopte la lectura amplia del criterio
`Criterios.regularizacionVoluntariaExcluyeTodosLosSupuestos`.
Caso: duplicidad de pago de 3.000 euros en una regularización del art. 252: se devuelve el exceso;
deuda prescrita ingresada en la misma regularización: no se devuelve.
Fuente: art. 221.1.c) LGT (BOE-A-2003-23186) y art. 252 LGT, que regula la regularización voluntaria.
-/
def IngresoIndebido.Bloqueado (i : IngresoIndebido) (c : Criterios := {}) : Prop :=
  i.regularizacionVoluntariaDelArt252 = true ∧
    (c.regularizacionVoluntariaExcluyeTodosLosSupuestos = true ∨
      i.supuesto = .ingresoDeDeudaPrescrita)

instance (i : IngresoIndebido) (c : Criterios) : Decidable (i.Bloqueado c) := by
  unfold IngresoIndebido.Bloqueado; infer_instance

/-- [LGT 221.1] Procede la devolución si el supuesto tasado está acreditado y no concurre la
prohibición del art. 252. -/
def IngresoIndebido.Procede (i : IngresoIndebido) (c : Criterios := {}) : Prop :=
  i.supuestoAcreditado = true ∧ ¬ i.Bloqueado c

instance (i : IngresoIndebido) (c : Criterios) : Decidable (i.Procede c) := by
  unfold IngresoIndebido.Procede; infer_instance

example : IngresoIndebido.Procede {} := by decide

/-- [LGT 221.1] Sin acreditar el supuesto no hay devolución: la simple alegación no basta. -/
example : ¬ IngresoIndebido.Procede { supuestoAcreditado := false } := by decide

/-- [LGT 221.1.c] Lo ingresado tras prescribir la deuda no se devuelve si se pagó en la
regularización voluntaria del art. 252. -/
example : ¬ IngresoIndebido.Procede
    { supuesto := .ingresoDeDeudaPrescrita, regularizacionVoluntariaDelArt252 := true } := by decide

/-- [LGT 221.1] Con la lectura literal de la letra c), una duplicidad de pago en la regularización
voluntaria sí se devuelve. -/
theorem la_duplicidad_en_la_regularizacion_voluntaria_se_devuelve :
    IngresoIndebido.Procede
      { supuesto := .duplicidadEnElPago, regularizacionVoluntariaDelArt252 := true } := by decide

/-- [LGT 221.1.c] Con la lectura amplia del criterio, la misma duplicidad no se devuelve: la
bifurcación cambia el resultado. -/
theorem con_la_lectura_amplia_no_se_devuelve (c : Criterios)
    (h : c.regularizacionVoluntariaExcluyeTodosLosSupuestos = true) :
    ¬ IngresoIndebido.Procede
        { supuesto := .duplicidadEnElPago, regularizacionVoluntariaDelArt252 := true } c := by
  unfold IngresoIndebido.Procede IngresoIndebido.Bloqueado
  simp [h]

/-- [LGT 221.1, párrafo 2.º] Plazo máximo de resolución: el del art. 220.2, seis meses. -/
def plazoMaximoDevolucionMeses : Nat := plazoMaximoRectificacionMeses

/-- [LGT 221.1, párrafo 2.º] ¿Se notificó la resolución dentro del plazo? -/
def IngresoIndebido.NotificadaEnPlazo (i : IngresoIndebido) : Prop :=
  i.mesesHastaLaResolucion ≤ plazoMaximoDevolucionMeses

instance (i : IngresoIndebido) : Decidable i.NotificadaEnPlazo := by
  unfold IngresoIndebido.NotificadaEnPlazo; infer_instance

example : IngresoIndebido.NotificadaEnPlazo { mesesHastaLaResolucion := 6 } := by decide

example : ¬ IngresoIndebido.NotificadaEnPlazo { mesesHastaLaResolucion := 7 } := by decide

/-- [LGT 221.1, párrafo 2.º] Efectos del transcurso: los del art. 220.2. -/
def EfectoDevolucion (i : Iniciacion) : EfectoTranscurso := efectoDelTranscurso i

/-- [LGT 221.1, párrafo 2.º] El procedimiento de devolución se rige por el art. 220.2: mismo plazo y
mismos efectos del transcurso. -/
theorem la_devolucion_sigue_el_regimen_del_220_2 :
    plazoMaximoDevolucionMeses = plazoMaximoRectificacionMeses ∧
      EfectoDevolucion .deOficio = EfectoRectificacion .deOficio ∧
        EfectoDevolucion .aInstancia = EfectoRectificacion .aInstancia := by decide

/-- [LGT 221.2] Reconocido el derecho a la devolución, se ejecuta en los términos que
reglamentariamente se establezcan. -/
def SeEjecutaLaDevolucion (derechoReconocido : Bool) : Prop := derechoReconocido = true

instance (derechoReconocido : Bool) : Decidable (SeEjecutaLaDevolucion derechoReconocido) := by
  unfold SeEjecutaLaDevolucion; infer_instance

example : SeEjecutaLaDevolucion true := by decide

example : ¬ SeEjecutaLaDevolucion false := by decide

/-- [LGT 221.3] Si el acto es firme, la devolución solo puede pedirse por los procedimientos de las
letras a), c) y d) del art. 216: nulidad de pleno derecho, revocación y rectificación de errores; y por
el recurso extraordinario de revisión del art. 244. -/
def viasTrasLaFirmezaDelActo : List ProcedimientoEspecial :=
  [.nulidadPlenoDerecho, .revocacion, .rectificacionErrores]

/-- [LGT 221.3] Tras la firmeza del acto no caben ni la lesividad ni la devolución como
procedimientos especiales autónomos: hay que revisar el acto. -/
theorem tras_la_firmeza_no_caben_lesividad_ni_devolucion :
    ProcedimientoEspecial.declaracionLesividad ∉ viasTrasLaFirmezaDelActo ∧
      ProcedimientoEspecial.devolucionIngresosIndebidos ∉ viasTrasLaFirmezaDelActo := by decide

/-- [LGT 213.2] frente a [LGT 221.3]: las dos firmezas abren vías distintas — tras la resolución
económico-administrativa, el recurso extraordinario de revisión y no la revocación; tras la firmeza
administrativa del acto que provocó el ingreso indebido, la revocación y no la devolución autónoma. -/
theorem las_dos_firmezas_abren_vias_distintas :
    mediosTrasResolucionEconomica ≠ viasTrasLaFirmezaDelActo.map ProcedimientoEspecial.aMedio := by
  decide

/-- [LGT 221.4] Cuando el ingreso indebido deriva de una autoliquidación, se insta su rectificación
conforme al art. 120.3. -/
def IngresoIndebido.ViaRectificacionDeLaAutoliquidacion (i : IngresoIndebido) : Prop :=
  i.deAutoliquidacion = true

instance (i : IngresoIndebido) : Decidable i.ViaRectificacionDeLaAutoliquidacion := by
  unfold IngresoIndebido.ViaRectificacionDeLaAutoliquidacion; infer_instance

example : IngresoIndebido.ViaRectificacionDeLaAutoliquidacion { deAutoliquidacion := true } := by
  decide

example : ¬ IngresoIndebido.ViaRectificacionDeLaAutoliquidacion
    { deAutoliquidacion := false } := by decide

/-- [LGT 221.5] En la devolución de ingresos indebidos se liquidan intereses de demora conforme al
art. 32.2. -/
def devengaInteresesDeDemoraEnLaDevolucion : Bool := true

theorem la_devolucion_devenga_intereses_de_demora :
    devengaInteresesDeDemoraEnLaDevolucion = true := rfl

/-- [LGT 221.6] Recursos contra la resolución de devolución. -/
def recursosContraLaDevolucion : List Medio := [.recursoReposicion, .reclamacionEconomica]

/-- [LGT 221.6] [LGT 220.3] Las resoluciones de rectificación y de devolución se impugnan por los
mismos dos medios. -/
theorem rectificacion_y_devolucion_se_impugnan_igual :
    recursosContraLaDevolucion = recursosContraLaRectificacion := rfl

/-! ## Recurso de reposición: objeto y naturaleza (art. 222) -/

/-- [LGT 222.1] Acto susceptible de recurso potestativo de reposición. -/
structure ActoRecurrible where
  /-- [LGT 222.1] Es susceptible de reclamación económico-administrativa. -/
  susceptibleDeReclamacionEconomicoAdministrativa : Bool := true
  /-- [LGT 223.1] Fecha de notificación del acto recurrible. -/
  notificacion : Fecha := ⟨2026, 1, 1⟩
  /-- [LGT 223.1, párrafo 2.º] Deuda de vencimiento periódico y notificación colectiva. -/
  vencimientoPeriodicoYNotificacionColectiva : Bool := false
  /-- Fin del período voluntario de pago de esas deudas. -/
  finDelPeriodoVoluntario : Fecha := ⟨2026, 1, 1⟩
  deriving Repr, DecidableEq

/-- [LGT 222.1] Solo son objeto de reposición los actos susceptibles de reclamación
económico-administrativa. -/
def ActoRecurrible.EsObjetoDeReposicion (a : ActoRecurrible) : Prop :=
  a.susceptibleDeReclamacionEconomicoAdministrativa = true

instance (a : ActoRecurrible) : Decidable a.EsObjetoDeReposicion := by
  unfold ActoRecurrible.EsObjetoDeReposicion; infer_instance

example : ActoRecurrible.EsObjetoDeReposicion {} := by decide

example : ¬ ActoRecurrible.EsObjetoDeReposicion
    { susceptibleDeReclamacionEconomicoAdministrativa := false } := by decide

/-- [LGT 222.1] [LGT 222.2] Situación del interesado ante la reposición y la reclamación
económico-administrativa. -/
structure ViasDisponibles where
  /-- Se ha interpuesto recurso de reposición. -/
  reposicionInterpuesta : Bool := false
  /-- [LGT 222.2] El recurso se ha resuelto de forma expresa. -/
  reposicionResueltaExpresamente : Bool := false
  /-- [LGT 225.5] El recurso puede considerarse desestimado por silencio administrativo. -/
  silencioDesestimatorio : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 222.1] [LGT 222.2] La reclamación económico-administrativa se promueve sin reposición previa
—el recurso es potestativo— o, si se interpuso, solo después de resuelto expresamente o de poder
tenerse por desestimado por silencio. -/
def ViasDisponibles.PuedePromoverseReclamacion (v : ViasDisponibles) : Prop :=
  v.reposicionInterpuesta = false ∨ v.reposicionResueltaExpresamente = true ∨
    v.silencioDesestimatorio = true

instance (v : ViasDisponibles) : Decidable v.PuedePromoverseReclamacion := by
  unfold ViasDisponibles.PuedePromoverseReclamacion; infer_instance

/-- [LGT 222.1] El recurso es potestativo: quien no lo interpone acude directamente a la vía
económico-administrativa. -/
example : ViasDisponibles.PuedePromoverseReclamacion {} := by decide

/-- [LGT 222.2] Interpuesta la reposición, la reclamación espera a que el recurso se resuelva. -/
example : ¬ ViasDisponibles.PuedePromoverseReclamacion { reposicionInterpuesta := true } := by decide

example : ViasDisponibles.PuedePromoverseReclamacion
    { reposicionInterpuesta := true, reposicionResueltaExpresamente := true } := by decide

example : ViasDisponibles.PuedePromoverseReclamacion
    { reposicionInterpuesta := true, silencioDesestimatorio := true } := by decide

/-- [LGT 222.2, párrafo 3.º] Presentaciones del mismo acto. Los dos datos de plazo forman parte del
supuesto de hecho del párrafo 3.º, que lo exige expresamente: el reparto solo opera si las dos se
interpusieron dentro del plazo establecido para recurrir.
Interpretación: ese plazo es el de un mes para recurrir el acto ([LGT 223.1]) y no el que después corra
para una reclamación promovida una vez resuelta la reposición ([LGT 222.2, párrafo 2.º]), porque lo que el
precepto evita es la duplicidad de escritos simultáneos y no el ejercicio sucesivo de las dos vías. Por eso
el dato se recibe como campo del caso y no se presume por el orden de las fechas.
Caso: acto notificado el 15 de enero de 2026, reposición presentada el 20 de enero y reclamación el 20 de
marzo, ya resuelta la reposición: la reclamación no queda inadmitida por el párrafo 3.º; presentada el 10
de febrero, dentro del mes, sí queda inadmitida.
Fuente: art. 222.2, párrafos 2.º y 3.º, y arts. 223.1 y 235.1 LGT (BOE-A-2003-23186). -/
structure Presentaciones where
  /-- Fecha de presentación del recurso de reposición, si se presentó. -/
  reposicion : Option Fecha := none
  /-- Fecha de presentación de la reclamación económico-administrativa, si se presentó. -/
  reclamacion : Option Fecha := none
  /-- [LGT 222.2, párrafo 3.º] La reposición se interpuso dentro del plazo para recurrir el acto. -/
  reposicionEnPlazo : Bool := true
  /-- [LGT 222.2, párrafo 3.º] La reclamación se interpuso dentro del plazo para recurrir el acto. -/
  reclamacionEnPlazo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 222.2, párrafo 3.º] Concurrencia que activa el reparto: las dos presentaciones y las dos dentro
del plazo establecido para recurrir. -/
def Presentaciones.ConcurrenciaEnPlazo (p : Presentaciones) : Bool :=
  p.reposicion.isSome && p.reclamacion.isSome && p.reposicionEnPlazo && p.reclamacionEnPlazo

/-- [LGT 222.2, párrafo 3.º] Orden de las presentaciones: el recurso presentado en primer lugar. No
decide por sí quién resulta inadmisible —eso lo hace `DeclaradoInadmisible`, y solo cuando las dos
presentaciones están dentro del plazo para recurrir—, pero es el dato del que depende el reparto. Cuando
las dos constan el mismo día, el texto no dice cuál es primero y lo decide el criterio
`Criterios.desempateMismoDiaFavoreceReposicion`. -/
def Tramitado (p : Presentaciones) (c : Criterios := {}) : Option Medio :=
  match p.reposicion, p.reclamacion with
  | none, none => none
  | some _, none => some .recursoReposicion
  | none, some _ => some .reclamacionEconomica
  | some fr, some fc =>
      if Fecha.lt fr fc then some .recursoReposicion
      else if Fecha.lt fc fr then some .reclamacionEconomica
      else if c.desempateMismoDiaFavoreceReposicion then some .recursoReposicion
      else some .reclamacionEconomica

/-- [LGT 222.2, párrafo 3.º] Recurso que el párrafo 3.º declara inadmisible: el otro de los dos, y solo si
concurren las dos presentaciones dentro del plazo para recurrir. Fuera de ese supuesto no hay segundo
escrito que inadmitir: el párrafo 3.º no alcanza a la reclamación que se promueve después de resuelta la
reposición ([LGT 222.2, párrafo 2.º]). -/
def DeclaradoInadmisible (p : Presentaciones) (c : Criterios := {}) : Option Medio :=
  if p.ConcurrenciaEnPlazo then
    (match Tramitado p c with
     | some .recursoReposicion =>
         if p.reclamacion.isSome then some .reclamacionEconomica else none
     | some .reclamacionEconomica =>
         if p.reposicion.isSome then some .recursoReposicion else none
     | _ => none)
  else none

/-- [LGT 222.2, párrafo 3.º] Reparto: el recurso que se tramita y el que el párrafo 3.º declara
inadmisible, si concurren las dos presentaciones dentro del plazo para recurrir. -/
def Reparto222 (p : Presentaciones) (c : Criterios := {}) : Option Medio × Option Medio :=
  (Tramitado p c, DeclaradoInadmisible p c)

/-- [LGT 222.2, párrafo 3.º] Con una sola presentación no hay nada que repartir: se tramita la
presentada y no hay inadmisible. -/
theorem con_una_sola_presentacion_se_tramita_la_reposicion (f : Fecha) :
    Reparto222 { reposicion := some f } = (some .recursoReposicion, none) := rfl

theorem con_una_sola_presentacion_se_tramita_la_reclamacion (f : Fecha) :
    Reparto222 { reclamacion := some f } = (some .reclamacionEconomica, none) := rfl

example : Reparto222 {} = (none, none) := by decide

/-- [LGT 222.2, párrafo 3.º] Si la reposición se presenta antes, se tramita ella y se declara
inadmisible la reclamación, siempre que las dos estén dentro del plazo para recurrir. -/
theorem el_primero_se_tramita_y_el_segundo_es_inadmisible (fr fc : Fecha)
    (h : Fecha.lt fr fc = true) :
    Reparto222 { reposicion := some fr, reclamacion := some fc } =
      (some .recursoReposicion, some .reclamacionEconomica) := by
  simp [Reparto222, DeclaradoInadmisible, Presentaciones.ConcurrenciaEnPlazo, Tramitado, h]

/-- [LGT 222.2, párrafo 3.º] Si la reclamación se presenta antes, se tramita ella y se declara
inadmisible la reposición —siempre que las dos estén dentro del plazo para recurrir—: el criterio no es la
clase de recurso, sino el orden de presentación. -/
theorem el_orden_de_presentacion_decide_el_reparto (fr fc : Fecha)
    (h1 : Fecha.lt fr fc = false) (h2 : Fecha.lt fc fr = true) :
    Reparto222 { reposicion := some fr, reclamacion := some fc } =
      (some .reclamacionEconomica, some .recursoReposicion) := by
  simp [Reparto222, DeclaradoInadmisible, Presentaciones.ConcurrenciaEnPlazo, Tramitado, h1, h2]

/-- [LGT 222.2, párrafo 3.º] El mismo día, el reparto lo decide el criterio: con la lectura adoptada se
tramita la reposición. -/
theorem el_mismo_dia_lo_decide_el_criterio (f : Fecha) (c : Criterios) :
    (Reparto222 { reposicion := some f, reclamacion := some f } c).1 =
      (if c.desempateMismoDiaFavoreceReposicion then some .recursoReposicion
        else some .reclamacionEconomica) := by
  cases h : c.desempateMismoDiaFavoreceReposicion <;>
    simp [Reparto222, Tramitado, Fecha.lt, Nat.lt_irrefl, h]

/-- [LGT 222.2, párrafo 3.º] Con las dos presentaciones el mismo día, un recurso se tramita y el otro
queda inadmisible: nunca se tramitan los dos. -/
theorem el_mismo_dia_hay_una_tramitacion_y_una_inadmision :
    Reparto222 { reposicion := some ⟨2026, 1, 10⟩, reclamacion := some ⟨2026, 1, 10⟩ } =
        (some .recursoReposicion, some .reclamacionEconomica) ∧
      Reparto222 { reposicion := some ⟨2026, 1, 10⟩, reclamacion := some ⟨2026, 1, 10⟩ }
          { desempateMismoDiaFavoreceReposicion := false } =
        (some .reclamacionEconomica, some .recursoReposicion) := by decide

/-- [LGT 222.2, párrafo 3.º] Sin las dos presentaciones dentro del plazo para recurrir no hay inadmisión
del párrafo 3.º, sea cual sea el orden en que consten. -/
theorem sin_concurrencia_en_plazo_no_hay_inadmision (p : Presentaciones) (c : Criterios)
    (h : p.ConcurrenciaEnPlazo = false) : (Reparto222 p c).2 = none := by
  show DeclaradoInadmisible p c = none
  unfold DeclaradoInadmisible
  rw [ite_eq_right (by simp [h])]

/-- [LGT 222.2, párrafo 3.º] Concurriendo las dos presentaciones dentro del plazo, la inadmisión del
párrafo 3.º recae sobre el otro escrito. -/
theorem con_concurrencia_en_plazo_se_declara_inadmisible_el_segundo (p : Presentaciones) (c : Criterios)
    (h : p.ConcurrenciaEnPlazo = true) (hr : Tramitado p c = some .recursoReposicion)
    (hc : p.reclamacion.isSome = true) : (Reparto222 p c).2 = some .reclamacionEconomica := by
  show DeclaradoInadmisible p c = some .reclamacionEconomica
  unfold DeclaradoInadmisible
  rw [ite_eq_left h]
  rw [hr]
  simp [hc]

/-- [LGT 222.2, párrafo 2.º] [LGT 222.2, párrafo 3.º] La reclamación interpuesta una vez resuelta la
reposición no queda inadmitida por el reparto del párrafo 3.º —su presentación es posterior al plazo para
recurrir el acto—, mientras que la presentada dentro de ese plazo y antes de resolverse sí lo queda. -/
theorem la_reclamacion_posterior_a_la_reposicion_no_es_inadmisible :
    Reparto222
        { reposicion := some ⟨2026, 1, 10⟩, reclamacion := some ⟨2026, 3, 20⟩,
          reclamacionEnPlazo := false } = (some .recursoReposicion, none) ∧
      Reparto222 { reposicion := some ⟨2026, 1, 10⟩, reclamacion := some ⟨2026, 1, 20⟩ } =
        (some .recursoReposicion, some .reclamacionEconomica) := by decide

/-! ## Cómputo de los plazos en meses y plazo de interposición (art. 223) -/

/-- Fecha resultante de avanzar `n` meses de calendario, con el cambio de año.
Simplificación: no se ajusta el desbordamiento de día; ver la del módulo.
Caso: el 31 de enero de 2026 más un mes da el 31 de febrero, que la comparación mantiene por detrás del
28 de febrero.
Fuente: Código Civil, art. 5.1, para el vencimiento de los plazos fijados en meses. -/
def avanzarMeses : Nat → Fecha → Fecha
  | 0, f => f
  | n + 1, f =>
      avanzarMeses n (if f.mes = 12 then ⟨f.anio + 1, 1, f.dia⟩ else ⟨f.anio, f.mes + 1, f.dia⟩)

/-- `true` si `hasta` no es posterior a `desde` más `n` meses de calendario. -/
def DentroDeMeses (n : Nat) (desde hasta : Fecha) : Bool :=
  Fecha.le hasta (avanzarMeses n desde)

example : avanzarMeses 1 ⟨2026, 12, 10⟩ = ⟨2027, 1, 10⟩ := by decide

example : avanzarMeses 12 ⟨2026, 3, 15⟩ = ⟨2027, 3, 15⟩ := by decide

example : DentroDeMeses 1 ⟨2026, 1, 15⟩ ⟨2026, 2, 15⟩ = true := by decide

example : DentroDeMeses 1 ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩ = false := by decide

/-- El desbordamiento no cambia el resultado con fechas reales: para un acto notificado el 31 de enero de
2028, el 29 de febrero —último día de febrero en año bisiesto— está en plazo y el 1 de marzo no. -/
example : DentroDeMeses 1 ⟨2028, 1, 31⟩ ⟨2028, 2, 29⟩ = true ∧
    DentroDeMeses 1 ⟨2028, 1, 31⟩ ⟨2028, 3, 1⟩ = false := by decide

/-- [LGT 223.1] Plazo para la interposición del recurso de reposición: un mes. -/
def plazoInterposicionMeses : Nat := 1

/-- [LGT 223.1] Día de partida del cómputo: la notificación del acto recurrible o, en las deudas de
vencimiento periódico y notificación colectiva, el fin del período voluntario de pago. -/
def ActoRecurrible.diaDePartida (a : ActoRecurrible) : Fecha :=
  if a.vencimientoPeriodicoYNotificacionColectiva then a.finDelPeriodoVoluntario else a.notificacion

/-- [LGT 223.1] En las deudas de vencimiento periódico y notificación colectiva el cómputo arranca del
fin del período voluntario de pago. -/
theorem dia_de_partida_de_la_deuda_colectiva (a : ActoRecurrible)
    (h : a.vencimientoPeriodicoYNotificacionColectiva = true) :
    a.diaDePartida = a.finDelPeriodoVoluntario := by
  unfold ActoRecurrible.diaDePartida
  rw [ite_eq_left h]

/-- [LGT 223.1] En los demás actos el cómputo arranca de la notificación. -/
theorem dia_de_partida_del_acto_notificado (a : ActoRecurrible)
    (h : a.vencimientoPeriodicoYNotificacionColectiva = false) :
    a.diaDePartida = a.notificacion := by
  unfold ActoRecurrible.diaDePartida
  rw [ite_eq_right (by simp [h])]

/-- [LGT 223.1] El recurso está interpuesto en plazo si la presentación no es posterior al mes siguiente
al día de partida. -/
def ActoRecurrible.InterpuestoEnPlazo (a : ActoRecurrible) (presentacion : Fecha) : Prop :=
  DentroDeMeses plazoInterposicionMeses a.diaDePartida presentacion = true

instance (a : ActoRecurrible) (presentacion : Fecha) : Decidable (a.InterpuestoEnPlazo presentacion) := by
  unfold ActoRecurrible.InterpuestoEnPlazo; infer_instance

/-- Acto notificado el 15 de enero de 2026. -/
def actoNotificadoEl15DeEnero : ActoRecurrible := { notificacion := ⟨2026, 1, 15⟩ }

/-- Deuda de vencimiento periódico y notificación colectiva, notificada el 5 de enero de 2026, con el
período voluntario de pago terminado el 20 de marzo de 2026. -/
def deudaColectivaDel20DeMarzo : ActoRecurrible :=
  { notificacion := ⟨2026, 1, 5⟩, vencimientoPeriodicoYNotificacionColectiva := true,
    finDelPeriodoVoluntario := ⟨2026, 3, 20⟩ }

example : actoNotificadoEl15DeEnero.InterpuestoEnPlazo ⟨2026, 1, 16⟩ := by decide

/-- [LGT 223.1] El último día del mes es el último día del plazo. -/
example : actoNotificadoEl15DeEnero.InterpuestoEnPlazo ⟨2026, 2, 15⟩ := by decide

/-- [LGT 223.1] Un día más y el recurso es extemporáneo. -/
example : ¬ actoNotificadoEl15DeEnero.InterpuestoEnPlazo ⟨2026, 2, 16⟩ := by decide

example : ¬ actoNotificadoEl15DeEnero.InterpuestoEnPlazo ⟨2026, 3, 20⟩ := by decide

example : deudaColectivaDel20DeMarzo.InterpuestoEnPlazo ⟨2026, 3, 20⟩ := by decide

example : deudaColectivaDel20DeMarzo.InterpuestoEnPlazo ⟨2026, 4, 20⟩ := by decide

example : ¬ deudaColectivaDel20DeMarzo.InterpuestoEnPlazo ⟨2026, 4, 21⟩ := by decide

/-- [LGT 223.1] En las deudas de vencimiento periódico y notificación colectiva el plazo se cuenta desde
el fin del período voluntario de pago, no desde la notificación: el escrito del 20 de marzo es
extemporáneo para el acto notificado individualmente y está en plazo para la deuda colectiva. -/
theorem el_fin_del_periodo_voluntario_desplaza_el_plazo :
    ¬ actoNotificadoEl15DeEnero.InterpuestoEnPlazo ⟨2026, 3, 20⟩ ∧
      deudaColectivaDel20DeMarzo.InterpuestoEnPlazo ⟨2026, 3, 20⟩ := by decide

/-- [LGT 223.1] El plazo es de un mes para toda clase de deuda: lo único que cambia es el día de
partida. -/
theorem el_plazo_es_de_un_mes_para_todo_acto (a : ActoRecurrible) (p : Fecha) :
    a.InterpuestoEnPlazo p ↔ DentroDeMeses plazoInterposicionMeses a.diaDePartida p = true :=
  Iff.rfl

/-- [LGT 223.1] `true` si la fecha está dentro del plazo de interposición del acto; sin fecha, `true`,
porque no hay presentación que comprobar. -/
def ActoRecurrible.EnPlazo (a : ActoRecurrible) : Option Fecha → Bool
  | none => true
  | some f => decide (a.InterpuestoEnPlazo f)

/-- [LGT 222.2, párrafo 3.º] [LGT 223.1] Presentaciones del mismo acto con el dato de plazo deducido del
art. 223.1: cada fecha se comprueba con `InterpuestoEnPlazo` frente al mes siguiente a la notificación, de
modo que el reparto del párrafo 3.º no puede operar sobre un escrito presentado fuera del plazo para
recurrir. -/
def Presentaciones.deActoNotificado (a : ActoRecurrible) (reposicion reclamacion : Option Fecha) :
    Presentaciones :=
  { reposicion := reposicion, reclamacion := reclamacion,
    reposicionEnPlazo := a.EnPlazo reposicion, reclamacionEnPlazo := a.EnPlazo reclamacion }

/-- [LGT 222.2, párrafo 2.º] [LGT 222.2, párrafo 3.º] [LGT 223.1] Con la notificación del 15 de enero de
2026, la reclamación presentada el 20 de marzo —resuelta ya la reposición— está fuera del plazo de un mes
y no queda inadmitida por el reparto del párrafo 3.º; la presentada el 10 de febrero, dentro del plazo, sí
queda inadmitida. -/
theorem la_reclamacion_posterior_no_cae_en_el_reparto_del_222_2 :
    Reparto222
        (Presentaciones.deActoNotificado actoNotificadoEl15DeEnero (some ⟨2026, 1, 20⟩)
          (some ⟨2026, 3, 20⟩)) =
        (some .recursoReposicion, none) ∧
      Reparto222
          (Presentaciones.deActoNotificado actoNotificadoEl15DeEnero (some ⟨2026, 1, 20⟩)
            (some ⟨2026, 2, 10⟩)) =
        (some .recursoReposicion, some .reclamacionEconomica) ∧
        ¬ actoNotificadoEl15DeEnero.InterpuestoEnPlazo ⟨2026, 3, 20⟩ := by decide

/-- [LGT 223.2] Si el recurrente precisa del expediente para formular alegaciones, debe comparecer
durante el plazo de interposición. -/
def ActoRecurrible.PuedeComparecerParaElExpediente (a : ActoRecurrible) (comparecencia : Fecha) : Prop :=
  DentroDeMeses plazoInterposicionMeses a.diaDePartida comparecencia = true

instance (a : ActoRecurrible) (comparecencia : Fecha) :
    Decidable (a.PuedeComparecerParaElExpediente comparecencia) := by
  unfold ActoRecurrible.PuedeComparecerParaElExpediente; infer_instance

example : actoNotificadoEl15DeEnero.PuedeComparecerParaElExpediente ⟨2026, 2, 15⟩ := by decide

/-- [LGT 223.2] Fuera del plazo de interposición ya no cabe la comparecencia para el expediente. -/
example : ¬ actoNotificadoEl15DeEnero.PuedeComparecerParaElExpediente ⟨2026, 2, 16⟩ := by decide

/-- [LGT 223.3] Materias del recurso de reposición que se rigen por las normas de las reclamaciones
económico-administrativas. -/
inductive MateriaDeLaReclamacion where
  /-- La legitimación y los interesados en el recurso. -/
  | legitimadosEInteresados
  deriving Repr, DecidableEq

/-- [LGT 223.3] La legitimación en la reposición se toma de la regulación de las reclamaciones. -/
def materiasDeLaReclamacionAplicables : List MateriaDeLaReclamacion := [.legitimadosEInteresados]

theorem la_legitimacion_se_toma_de_las_reclamaciones :
    MateriaDeLaReclamacion.legitimadosEInteresados ∈ materiasDeLaReclamacionAplicables := by decide

/-- Resolución del recurso de reposición. -/
structure ResolucionDeReposicion where
  /-- Cuestiones de hecho o de derecho que ofrece el expediente. -/
  cuestionesDelExpediente : Nat := 0
  /-- Cuestiones examinadas por el órgano que resuelve. -/
  cuestionesExaminadas : Nat := 0
  /-- Importe a ingresar antes de resolver. -/
  importeInicial : Centimos := 0
  /-- Importe a ingresar después de resolver. -/
  importeResuelto : Centimos := 0
  /-- Se examinan cuestiones no planteadas por los interesados. -/
  examinaCuestionesNoPlanteadas : Bool := false
  /-- Se exponen esas cuestiones a los interesados para que aleguen. -/
  exponeLasCuestionesALosInteresados : Bool := false
  deriving Repr

/-- [LGT 223.4] La resolución no puede empeorar la situación inicial del recurrente: no hay reforma
peyorativa. -/
def ResolucionDeReposicion.NoEmpeora (r : ResolucionDeReposicion) : Prop :=
  r.importeResuelto ≤ r.importeInicial

instance (r : ResolucionDeReposicion) : Decidable r.NoEmpeora := by
  unfold ResolucionDeReposicion.NoEmpeora; infer_instance

/-- [LGT 223.4] Si el órgano examina cuestiones no planteadas, las expone a los interesados para que
puedan formular alegaciones. -/
def ResolucionDeReposicion.ExponeLasNoPlanteadas (r : ResolucionDeReposicion) : Prop :=
  r.examinaCuestionesNoPlanteadas = false ∨ r.exponeLasCuestionesALosInteresados = true

instance (r : ResolucionDeReposicion) : Decidable r.ExponeLasNoPlanteadas := by
  unfold ResolucionDeReposicion.ExponeLasNoPlanteadas; infer_instance

/-- [LGT 223.4] Requisitos conjuntos del apartado 4. -/
def ResolucionDeReposicion.CumpleElApartado4 (r : ResolucionDeReposicion) : Prop :=
  r.NoEmpeora ∧ r.ExponeLasNoPlanteadas

instance (r : ResolucionDeReposicion) : Decidable r.CumpleElApartado4 := by
  unfold ResolucionDeReposicion.CumpleElApartado4; infer_instance

/-- [LGT 223.4] Examinar todas las cuestiones del expediente sin empeorar la situación del recurrente
es lo que el apartado 4 permite: el efecto devolutivo es pleno. -/
theorem examinar_todas_las_cuestiones_sin_empeorar_es_valido :
    ResolucionDeReposicion.CumpleElApartado4
      { cuestionesDelExpediente := 5, cuestionesExaminadas := 5, importeInicial := euros 2000,
        importeResuelto := euros 1500 } := by decide

/-- [LGT 223.4] No hay reforma peyorativa: una resolución que aumenta el importe a ingresar incumple el
apartado 4 aunque examine todas las cuestiones del expediente. -/
theorem no_hay_reforma_peyorativa :
    ¬ ResolucionDeReposicion.CumpleElApartado4
        { cuestionesDelExpediente := 5, cuestionesExaminadas := 5, importeInicial := euros 1000,
          importeResuelto := euros 1200 } := by decide

/-- [LGT 223.4] Examinar una cuestión no planteada sin exponerla a los interesados incumple el
apartado 4, aunque no se empeore la situación. -/
theorem las_cuestiones_no_planteadas_se_exponen :
    ¬ ResolucionDeReposicion.CumpleElApartado4
        { cuestionesDelExpediente := 3, cuestionesExaminadas := 3, importeInicial := euros 1000,
          importeResuelto := euros 1000, examinaCuestionesNoPlanteadas := true } := by decide

/-! ## Suspensión de la ejecución del acto recurrido (art. 224) -/

/-- [LGT 224.2] Garantías que permiten la suspensión automática, exclusivamente. -/
inductive Garantia where
  /-- [LGT 224.2.a] Depósito de dinero o valores públicos. -/
  | depositoDeDineroOValoresPublicos
  /-- [LGT 224.2.b] Aval o fianza de carácter solidario de entidad de crédito o sociedad de garantía
  recíproca. -/
  | avalOFianzaSolidariaDeEntidadDeCreditoOSociedadDeGarantiaReciproca
  /-- [LGT 224.2.b] Certificado de seguro de caución. -/
  | certificadoDeSeguroDeCaucion
  /-- [LGT 224.2.c] Fianza personal y solidaria de otros contribuyentes de reconocida solvencia. -/
  | fianzaPersonalYSolidariaDeOtrosContribuyentes
  deriving Repr, DecidableEq

/-- [LGT 224.2] Las garantías admitidas. -/
def garantiasTasadas : List Garantia :=
  [.depositoDeDineroOValoresPublicos, .avalOFianzaSolidariaDeEntidadDeCreditoOSociedadDeGarantiaReciproca,
   .certificadoDeSeguroDeCaucion, .fianzaPersonalYSolidariaDeOtrosContribuyentes]

theorem son_cuatro_garantias : garantiasTasadas.length = 4 := rfl

/-- [LGT 224.2] Las garantías están tasadas: no hay otra que produzca la suspensión automática. -/
theorem toda_garantia_es_tasada (g : Garantia) : g ∈ garantiasTasadas := by cases g <;> decide

/-- [LGT 224.2] Letra del apartado 2 en que se recoge cada garantía. -/
inductive Letra224 where
  /-- [LGT 224.2.a] -/
  | a
  /-- [LGT 224.2.b] -/
  | b
  /-- [LGT 224.2.c] -/
  | c
  deriving Repr, DecidableEq

/-- [LGT 224.2] Letra de cada garantía: el aval y el certificado de seguro de caución comparten la
letra b). -/
def Garantia.letra : Garantia → Letra224
  | .depositoDeDineroOValoresPublicos => .a
  | .avalOFianzaSolidariaDeEntidadDeCreditoOSociedadDeGarantiaReciproca => .b
  | .certificadoDeSeguroDeCaucion => .b
  | .fianzaPersonalYSolidariaDeOtrosContribuyentes => .c

/-- [LGT 224.2] La letra b) admite dos instrumentos y las otras dos, uno cada una. -/
theorem la_letra_b_admite_dos_instrumentos :
    (garantiasTasadas.filter (fun g => decide (g.letra = .a))).length = 1 ∧
      (garantiasTasadas.filter (fun g => decide (g.letra = .b))).length = 2 ∧
        (garantiasTasadas.filter (fun g => decide (g.letra = .c))).length = 1 := by decide

/-- Solicitud de suspensión de la ejecución del acto recurrido en reposición. -/
structure Suspension where
  /-- Se ha interpuesto el recurso de reposición. -/
  haInterpuestoRecurso : Bool := true
  /-- [LGT 224.2] Garantía aportada, si alguna. -/
  garantia : Option Garantia := none
  /-- [LGT 224.1] Importe del acto impugnado. -/
  importeDelActo : Centimos := 0
  /-- [LGT 224.1] Intereses de demora que genera la suspensión. -/
  interesesDeDemoraDeLaSuspension : Centimos := 0
  /-- [LGT 224.1] Recargos que procederían en caso de ejecución de la garantía. -/
  recargosDeEjecucionDeLaGarantia : Centimos := 0
  /-- [LGT 224.1] Importe efectivamente garantizado. -/
  importeGarantizado : Centimos := 0
  /-- [LGT 224.1, párrafo 2.º] La impugnación afecta a una sanción tributaria. -/
  esSancion : Bool := false
  /-- [LGT 224.3] Al dictar el acto se ha podido incurrir en error aritmético, material o de hecho. -/
  posibleErrorAritmeticoMaterialODeHecho : Bool := false
  /-- [LGT 224.3] La Administración ha apreciado ese error y ha concedido la suspensión sin garantía: el
  apartado dice «podrá suspenderse», no que la ejecución quede suspendida. -/
  apreciadoPorAdministracion : Bool := false
  deriving Repr

/-- [LGT 224.1] Importe que la garantía ha de cubrir: el del acto, los intereses de demora que genera la
suspensión y los recargos que procederían en caso de ejecución de la garantía. -/
def Suspension.importeAGarantizar (s : Suspension) : Centimos :=
  s.importeDelActo + s.interesesDeDemoraDeLaSuspension + s.recargosDeEjecucionDeLaGarantia

/-- [LGT 224.1] [LGT 224.2] La garantía es adecuada si es de las tasadas y cubre el importe del acto,
los intereses y los recargos. -/
def Suspension.GarantiaAdecuada (s : Suspension) : Prop :=
  s.garantia.isSome = true ∧ s.importeAGarantizar ≤ s.importeGarantizado

instance (s : Suspension) : Decidable s.GarantiaAdecuada := by
  unfold Suspension.GarantiaAdecuada; infer_instance

/-- [LGT 224.1] [LGT 224.2] La ejecución queda suspendida automáticamente si se ha interpuesto el recurso y
se garantiza el importe del acto con una garantía tasada, o si la impugnación afecta a una sanción
([LGT 224.1, párrafo 2.º]). El posible error del art. 224.3 no figura aquí: su suspensión es potestativa y
se comprueba con `Suspension.ProcedeSinGarantia`. -/
def Suspension.EsAutomatica (s : Suspension) : Prop :=
  s.haInterpuestoRecurso = true ∧ (s.GarantiaAdecuada ∨ s.esSancion = true)

instance (s : Suspension) : Decidable s.EsAutomatica := by
  unfold Suspension.EsAutomatica; infer_instance

/-- [LGT 224.3] Suspensión sin garantía por posible error aritmético, material o de hecho: procede si se ha
interpuesto el recurso, concurre el error y la Administración lo aprecia.
Interpretación: el apartado usa «podrá suspenderse» y sujeta la medida a que el error «se aprecie», de modo
que el error no la produce por sí solo: la apreciación y la concesión son de la Administración, y el modelo
las recibe como dato del expediente en lugar de presumirlas.
Caso: una liquidación con una suma equivocada de 1.000 euros permite suspender sin aval si la Administración
aprecia el error; si no lo aprecia, el interesado ha de garantizar el importe del acto, los intereses y los
recargos para obtener la suspensión automática del apartado 1.
Fuente: art. 224.3 LGT (BOE-A-2003-23186): «Podrá suspenderse la ejecución del acto recurrido sin necesidad
de aportar garantía cuando se aprecie que al dictarlo se ha podido incurrir en error aritmético, material o
de hecho», frente al art. 224.1: «quedará suspendida automáticamente». -/
def Suspension.ProcedeSinGarantia (s : Suspension) : Prop :=
  s.haInterpuestoRecurso = true ∧ s.posibleErrorAritmeticoMaterialODeHecho = true ∧
    s.apreciadoPorAdministracion = true

instance (s : Suspension) : Decidable s.ProcedeSinGarantia := by
  unfold Suspension.ProcedeSinGarantia; infer_instance

/-- [LGT 224.1, párrafo 2.º] Contra una sanción no hace falta garantía: interpuesto el recurso, la
ejecución se suspende automáticamente. -/
theorem la_sancion_suspende_sin_garantia (s : Suspension) (hr : s.haInterpuestoRecurso = true)
    (h : s.esSancion = true) : s.EsAutomatica := by
  unfold Suspension.EsAutomatica
  simp [hr, h]

/-- [LGT 224.3] El error apreciado por la Administración permite suspender sin garantía. -/
theorem con_error_apreciado_se_suspende_sin_garantia :
    Suspension.ProcedeSinGarantia
      { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := true } := by
  decide

/-- [LGT 224.3] La Administración puede denegarla: con el error concurrente pero sin apreciarlo, no hay
suspensión sin garantía. -/
theorem la_administracion_puede_denegar_la_suspension_sin_garantia :
    ¬ Suspension.ProcedeSinGarantia
      { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := false } := by
  decide

/-- [LGT 224.3] Sin la apreciación de la Administración no hay suspensión sin garantía, aunque el error
concurra. -/
theorem sin_apreciacion_no_se_suspende_sin_garantia (s : Suspension)
    (h : s.apreciadoPorAdministracion = false) : ¬ s.ProcedeSinGarantia := by
  unfold Suspension.ProcedeSinGarantia
  simp [h]

/-- [LGT 224.3] La suspensión por error no es automática ni se produce por el solo hecho de que el error
concurra: es potestativa y solo la concede la Administración cuando lo aprecia. -/
theorem el_error_no_suspende_por_si_solo :
    ¬ Suspension.ProcedeSinGarantia { posibleErrorAritmeticoMaterialODeHecho := true } ∧
      ¬ Suspension.EsAutomatica
        { posibleErrorAritmeticoMaterialODeHecho := true, apreciadoPorAdministracion := true } := by
  decide

/-- [LGT 224.3] Ni el error ni su apreciación por la Administración convierten la suspensión en automática:
`EsAutomatica` no los mira. Sin garantía y sin sanción sigue haciendo falta el acuerdo que la concede,
cualquiera que sea el valor de `posibleErrorAritmeticoMaterialODeHecho` y de `apreciadoPorAdministracion`. -/
theorem la_suspension_por_error_no_es_automatica (s : Suspension) (h : s.esSancion = false)
    (hg : s.garantia = none) : ¬ s.EsAutomatica := by
  unfold Suspension.EsAutomatica Suspension.GarantiaAdecuada
  simp [h, hg]

/-- [LGT 224.1] Sin garantía y sin sanción no hay suspensión automática. -/
theorem sin_garantia_ni_sancion_no_hay_suspension :
    ¬ Suspension.EsAutomatica {} := by decide

/-- [LGT 224.1] Garantizar solo el importe del acto no basta si hay intereses o recargos. -/
theorem la_garantia_del_solo_acto_no_suspende :
    ¬ Suspension.EsAutomatica
        { garantia := some .depositoDeDineroOValoresPublicos, importeDelActo := euros 1000,
          interesesDeDemoraDeLaSuspension := euros 100,
          recargosDeEjecucionDeLaGarantia := euros 50, importeGarantizado := euros 1000 } := by
  decide

/-- [LGT 224.1] El depósito que cubre acto, intereses y recargos suspende la ejecución. -/
theorem el_deposito_que_cubre_todo_suspende :
    Suspension.EsAutomatica
        { garantia := some .depositoDeDineroOValoresPublicos, importeDelActo := euros 1000,
          interesesDeDemoraDeLaSuspension := euros 100,
          recargosDeEjecucionDeLaGarantia := euros 50, importeGarantizado := euros 1150 } := by
  decide

/-- [LGT 224.1] La garantía ha de cubrir el importe del acto y, además, los intereses de la suspensión y
los recargos: por eso el importe a garantizar supera el del acto cuando hay intereses o recargos. -/
theorem el_importe_a_garantizar_supera_el_del_acto (s : Suspension)
    (h : 0 < s.interesesDeDemoraDeLaSuspension + s.recargosDeEjecucionDeLaGarantia) :
    s.importeDelActo < s.importeAGarantizar := by
  unfold Suspension.importeAGarantizar
  unfold Centimos at h ⊢
  omega

/-- [LGT 224.1] En todo caso, el importe a garantizar incluye el del acto. -/
theorem el_importe_del_acto_esta_en_lo_que_se_garantiza (s : Suspension) :
    s.importeDelActo ≤ s.importeAGarantizar := by
  delta Centimos
  unfold Suspension.importeAGarantizar
  omega

/-- [LGT 224.1, párrafo 3.º] Acto censal relativo a un tributo de gestión compartida. -/
structure ActoCensal where
  /-- Es acto censal de un tributo de gestión compartida. -/
  actoCensalDeTributoDeGestionCompartida : Bool := false
  /-- La resolución censal afecta al resultado de la liquidación abonada. -/
  laResolucionAfectaALaLiquidacionAbonada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 224.1, párrafo 3.º] La impugnación de un acto censal de tributo de gestión compartida no
suspende por ese hecho el procedimiento de cobro de la liquidación. -/
def SuspendeElCobroDeLaLiquidacion (a : ActoCensal) : Bool :=
  !a.actoCensalDeTributoDeGestionCompartida

/-- [LGT 224.1, párrafo 3.º] En los actos censales de tributos de gestión compartida no se suspende el
cobro de la liquidación. -/
theorem el_acto_censal_no_suspende_el_cobro :
    SuspendeElCobroDeLaLiquidacion { actoCensalDeTributoDeGestionCompartida := true } = false := by
  decide

/-- [LGT 224.1, párrafo 3.º] Si la resolución censal afecta al resultado de la liquidación abonada, se
devuelve el ingreso; si no, no hay nada que devolver. -/
def ActoCensal.ProcedeLaDevolucion (a : ActoCensal) : Prop :=
  a.actoCensalDeTributoDeGestionCompartida = true ∧ a.laResolucionAfectaALaLiquidacionAbonada = true

instance (a : ActoCensal) : Decidable a.ProcedeLaDevolucion := by
  unfold ActoCensal.ProcedeLaDevolucion; infer_instance

example : ActoCensal.ProcedeLaDevolucion
    { actoCensalDeTributoDeGestionCompartida := true, laResolucionAfectaALaLiquidacionAbonada := true } := by
  decide

example : ¬ ActoCensal.ProcedeLaDevolucion
    { actoCensalDeTributoDeGestionCompartida := true } := by decide

/-- [LGT 224.4] Suspensión parcial de la ejecución. -/
structure SuspensionParcial where
  /-- El recurso afecta a la totalidad de la deuda tributaria. -/
  afectaATodaLaDeuda : Bool := true
  /-- Importe total de la deuda tributaria. -/
  importeDeLaDeuda : Centimos := 0
  /-- Importe de la parte recurrida. -/
  importeRecurrido : Centimos := 0
  /-- Importe ingresado por el recurrente. -/
  importeIngresado : Centimos := 0
  deriving Repr

/-- [LGT 224.4] Cantidad que el recurrente ha de ingresar: cero si el recurso afecta a toda la deuda y,
si no, la parte no recurrida. -/
def SuspensionParcial.importeAIngresar (s : SuspensionParcial) : Centimos :=
  if s.afectaATodaLaDeuda then 0 else s.importeDeLaDeuda - s.importeRecurrido

/-- [LGT 224.4] Si el recurso afecta a toda la deuda no queda cantidad por ingresar. -/
theorem importe_a_ingresar_si_afecta_a_toda_la_deuda (s : SuspensionParcial)
    (h : s.afectaATodaLaDeuda = true) : s.importeAIngresar = 0 := by
  unfold SuspensionParcial.importeAIngresar
  rw [ite_eq_left h]

/-- [LGT 224.4] Si el recurso es parcial, queda por ingresar la parte no recurrida. -/
theorem importe_a_ingresar_si_el_recurso_es_parcial (s : SuspensionParcial)
    (h : s.afectaATodaLaDeuda = false) :
    s.importeAIngresar = s.importeDeLaDeuda - s.importeRecurrido := by
  unfold SuspensionParcial.importeAIngresar
  rw [ite_eq_right (by simp [h])]

/-- [LGT 224.4] La suspensión se refiere a la parte recurrida y el resto se ingresa. -/
def SuspensionParcial.CumpleElApartado4 (s : SuspensionParcial) : Prop :=
  s.importeAIngresar ≤ s.importeIngresado

instance (s : SuspensionParcial) : Decidable s.CumpleElApartado4 := by
  unfold SuspensionParcial.CumpleElApartado4; infer_instance

example : SuspensionParcial.CumpleElApartado4
    { afectaATodaLaDeuda := false, importeDeLaDeuda := euros 1000, importeRecurrido := euros 400,
      importeIngresado := euros 600 } := by decide

/-- [LGT 224.4] Quien solo recurre 400 de 1.000 euros ha de ingresar los 600 restantes. -/
example : ¬ SuspensionParcial.CumpleElApartado4
    { afectaATodaLaDeuda := false, importeDeLaDeuda := euros 1000, importeRecurrido := euros 400,
      importeIngresado := euros 500 } := by decide

/-- [LGT 224.4] Si el recurso afecta a toda la deuda no hay cantidad que ingresar. -/
example : SuspensionParcial.CumpleElApartado4
    { importeDeLaDeuda := euros 1000, importeRecurrido := euros 1000 } := by decide

/-- [LGT 224.4] Lo que queda por ingresar nunca supera el importe de la deuda. -/
theorem lo_que_se_ingresa_no_supera_la_deuda (s : SuspensionParcial) :
    s.importeAIngresar ≤ s.importeDeLaDeuda := by
  delta Centimos
  unfold SuspensionParcial.importeAIngresar
  split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

/-- [LGT 224.5] Alcance de la garantía cuando el recurso afecta a una deuda que determinó el
reconocimiento de una devolución (art. 68.9). -/
structure CoberturaDeLaGarantia where
  /-- El acto afecta a una deuda que determinó una devolución a favor del obligado. -/
  afectaADeudaQueDeterminoUnaDevolucion : Bool := false
  /-- Importe del acto impugnado. -/
  importeDelActo : Centimos := 0
  /-- Cantidad que, en su caso, debe reintegrarse. -/
  importeAReintegrar : Centimos := 0
  /-- Importe garantizado. -/
  importeGarantizado : Centimos := 0
  deriving Repr

/-- [LGT 224.5] Importe que la garantía debe cubrir: el del acto y, si afecta a una deuda que determinó
una devolución, también lo que deba reintegrarse. -/
def CoberturaDeLaGarantia.importeQueDebeCubrir (c : CoberturaDeLaGarantia) : Centimos :=
  if c.afectaADeudaQueDeterminoUnaDevolucion then c.importeDelActo + c.importeAReintegrar
  else c.importeDelActo

/-- [LGT 224.5] Si el acto afecta a una deuda que determinó una devolución, la garantía ha de cubrir
también la cantidad que deba reintegrarse. -/
theorem cobertura_con_devolucion_previa (c : CoberturaDeLaGarantia)
    (h : c.afectaADeudaQueDeterminoUnaDevolucion = true) :
    c.importeQueDebeCubrir = c.importeDelActo + c.importeAReintegrar := by
  unfold CoberturaDeLaGarantia.importeQueDebeCubrir
  rw [ite_eq_left h]

/-- [LGT 224.5] Sin devolución previa, la garantía cubre solo el importe del acto. -/
theorem cobertura_sin_devolucion_previa (c : CoberturaDeLaGarantia)
    (h : c.afectaADeudaQueDeterminoUnaDevolucion = false) :
    c.importeQueDebeCubrir = c.importeDelActo := by
  unfold CoberturaDeLaGarantia.importeQueDebeCubrir
  rw [ite_eq_right (by simp [h])]

/-- [LGT 224.5] La garantía es suficiente si cubre el importe del apartado anterior. -/
def CoberturaDeLaGarantia.Suficiente (c : CoberturaDeLaGarantia) : Prop :=
  c.importeQueDebeCubrir ≤ c.importeGarantizado

instance (c : CoberturaDeLaGarantia) : Decidable c.Suficiente := by
  unfold CoberturaDeLaGarantia.Suficiente; infer_instance

/-- [LGT 224.5] Cuando hay devolución previa, la garantía del acto no basta: ha de cubrir también la
cantidad a reintegrar. -/
example : ¬ CoberturaDeLaGarantia.Suficiente
    { afectaADeudaQueDeterminoUnaDevolucion := true, importeDelActo := euros 1000,
      importeAReintegrar := euros 300, importeGarantizado := euros 1000 } := by decide

example : CoberturaDeLaGarantia.Suficiente
    { afectaADeudaQueDeterminoUnaDevolucion := true, importeDelActo := euros 1000,
      importeAReintegrar := euros 300, importeGarantizado := euros 1300 } := by decide

example : CoberturaDeLaGarantia.Suficiente
    { afectaADeudaQueDeterminoUnaDevolucion := false, importeDelActo := euros 1000,
      importeAReintegrar := euros 300, importeGarantizado := euros 1000 } := by decide

/-- [LGT 224.5] Lo que la garantía debe cubrir incluye siempre el importe del acto. -/
theorem el_acto_esta_en_lo_que_cubre_la_garantia (c : CoberturaDeLaGarantia) :
    c.importeDelActo ≤ c.importeQueDebeCubrir := by
  delta Centimos
  unfold CoberturaDeLaGarantia.importeQueDebeCubrir
  split
  · omega
  · exact Nat.le_refl _

/-- [LGT 224.6] Si tras la resolución hay que ingresar total o parcialmente el importe del acto, se
liquida interés de demora por todo el período de suspensión. -/
def seLiquidaInteresPorTodoElPeriodoDeSuspension (seIngresaTrasLaResolucion : Bool) : Prop :=
  seIngresaTrasLaResolucion = true

instance (seIngresaTrasLaResolucion : Bool) :
    Decidable (seLiquidaInteresPorTodoElPeriodoDeSuspension seIngresaTrasLaResolucion) := by
  unfold seLiquidaInteresPorTodoElPeriodoDeSuspension; infer_instance

example : seLiquidaInteresPorTodoElPeriodoDeSuspension true := by decide

example : ¬ seLiquidaInteresPorTodoElPeriodoDeSuspension false := by decide

/-! ## Resolución del recurso de reposición (art. 225) -/

/-- [LGT 225.1] Órgano que resuelve el recurso de reposición. -/
inductive OrganoResolutor where
  /-- El órgano que dictó el acto recurrido. -/
  | elQueDictoElActo
  /-- El órgano delegado, cuando el acto se dictó por delegación. -/
  | elDelegado
  /-- Otro órgano, cuando la delegación lo dice. -/
  | otroDistintoDelDelegado
  deriving Repr, DecidableEq

/-- [LGT 225.1] Resuelve el órgano que dictó el acto; si se dictó por delegación, el delegado, salvo que
en la delegación se diga otra cosa. -/
def organoResolutor (dictadoPorDelegacion otraCosaEnLaDelegacion : Bool) : OrganoResolutor :=
  if dictadoPorDelegacion then
    (if otraCosaEnLaDelegacion then .otroDistintoDelDelegado else .elDelegado)
  else .elQueDictoElActo

/-- [LGT 225.1] Sin delegación resuelve siempre el órgano que dictó el acto, diga lo que diga la
delegación que no existe. -/
theorem sin_delegacion_resuelve_el_que_dicto_el_acto (otraCosaEnLaDelegacion : Bool) :
    organoResolutor false otraCosaEnLaDelegacion = .elQueDictoElActo := by
  unfold organoResolutor
  simp only [Bool.false_eq_true, ite_false]

/-- [LGT 225.1] El acto dictado por delegación se recurre ante el delegado. -/
theorem con_delegacion_resuelve_el_delegado :
    organoResolutor true false = .elDelegado := by
  unfold organoResolutor
  simp only [ite_true, Bool.false_eq_true, ite_false]

/-- [LGT 225.1] Salvo que la delegación diga otra cosa. -/
theorem la_delegacion_puede_atribuirlo_a_otro_organo :
    organoResolutor true true = .otroDistintoDelDelegado := by
  unfold organoResolutor
  simp only [ite_true]

/-- [LGT 225.2] Motivos que el órgano podría alegar para no resolver. -/
inductive MotivoDeAbstencion where
  /-- Duda racional sobre los preceptos legales. -/
  | dudaRacionalSobreLosPreceptosLegales
  /-- Deficiencia de los preceptos legales. -/
  | deficienciaDeLosPreceptosLegales
  deriving Repr, DecidableEq

/-- [LGT 225.2] El órgano competente no puede abstenerse de resolver y no puede alegar duda racional ni
deficiencia de los preceptos legales: ninguno de los dos motivos permite abstenerse. -/
def MotivoDeAbstencion.PermiteAbstenerse : MotivoDeAbstencion → Bool
  | .dudaRacionalSobreLosPreceptosLegales => false
  | .deficienciaDeLosPreceptosLegales => false

/-- [LGT 225.2] No hay motivo que permita abstenerse. -/
theorem no_hay_motivo_para_abstenerse (m : MotivoDeAbstencion) :
    m.PermiteAbstenerse = false := by cases m <;> rfl

/-- [LGT 225.3] La estimación total o parcial del recurso contra una liquidación de una obligación
tributaria conexa a otra del mismo obligado (art. 68.9) obliga a regularizar la obligación conexa
distinta en la que la Administración hubiese aplicado los mismos criterios o elementos. -/
def regularizaLaObligacionConexa (estimacionTotalOParcial esObligacionConexaDelMismoObligado : Bool) :
    Bool :=
  estimacionTotalOParcial && esObligacionConexaDelMismoObligado

/-- [LGT 225.3] La regularización exige estimación y obligación conexa: con una sola de las dos no hay
nada que regularizar. -/
theorem la_estimacion_regulariza_la_conexa :
    regularizaLaObligacionConexa true true = true ∧
      regularizaLaObligacionConexa false true = false ∧
        regularizaLaObligacionConexa true false = false := by decide

/-- [LGT 225.4] Plazo máximo para notificar la resolución del recurso: un mes. -/
def plazoMaximoResolucionMeses : Nat := 1

/-- [LGT 225.4] Plazo máximo efectivo, con los períodos excluidos del cómputo —alegaciones de los
titulares de derechos afectados del art. 232.3 e informes de otros órganos—, que no pueden exceder de
dos meses en conjunto.
Interpretación: los períodos excluidos amplían el plazo máximo y no crean un plazo distinto, porque el
texto los excluye «del cómputo del plazo anterior».
Caso: un recurso con dos meses de alegaciones de terceros tiene tres meses de plazo; con tres meses de
alegaciones el exceso no se computa y el plazo sigue siendo de tres.
Fuente: art. 225.4 LGT, párrafo 2.º (BOE-A-2003-23186): «Los períodos no incluidos en el cómputo del
plazo por las circunstancias anteriores no podrán exceder de dos meses». -/
def plazoMaximoConExclusiones (periodosExcluidos : Nat) : Nat :=
  plazoMaximoResolucionMeses + periodosExcluidos

theorem sin_exclusiones_el_plazo_es_de_un_mes : plazoMaximoConExclusiones 0 = 1 := by decide

theorem con_dos_meses_de_exclusiones_el_plazo_es_de_tres_meses :
    plazoMaximoConExclusiones 2 = 3 := by decide

/-- [LGT 225.4] Con el tope de dos meses de exclusiones, el plazo nunca excede de tres meses. -/
theorem el_plazo_nunca_excede_de_tres_meses (periodosExcluidos : Nat)
    (h : periodosExcluidos ≤ 2) : plazoMaximoConExclusiones periodosExcluidos ≤ 3 := by
  unfold plazoMaximoConExclusiones plazoMaximoResolucionMeses
  omega

/-- [LGT 223.1] [LGT 225.4] El mes para interponer y el mes para resolver son el mismo plazo. -/
theorem el_mes_de_interposicion_es_el_de_resolucion :
    plazoInterposicionMeses = plazoMaximoResolucionMeses := rfl

/-- [LGT 225.4, párrafo 3.º] Deja de devengarse el interés de demora cuando, acordada la suspensión del
acto recurrido, transcurre el plazo máximo sin notificarse resolución expresa ([LGT 26.4]). -/
def DejaDeDevengarInteres (resueltoEnPlazo suspendido : Bool) : Prop :=
  resueltoEnPlazo = false ∧ suspendido = true

instance (resueltoEnPlazo suspendido : Bool) :
    Decidable (DejaDeDevengarInteres resueltoEnPlazo suspendido) := by
  unfold DejaDeDevengarInteres; infer_instance

/-- [LGT 225.4] Con suspensión y retraso, los intereses de demora dejan de devengarse. -/
theorem con_suspension_y_retraso_dejan_de_devengarse_los_intereses :
    DejaDeDevengarInteres false true := by decide

/-- [LGT 225.4] Sin suspensión el retraso en resolver no interrumpe el interés: no hay interés de la
suspensión que dejar de devengar. -/
theorem sin_suspension_el_retraso_no_interrumpe_el_interes :
    ¬ DejaDeDevengarInteres false false := by decide

/-- [LGT 225.4] Resolviendo en plazo tampoco se interrumpe el interés, aunque haya suspensión. -/
theorem resolviendo_en_plazo_no_se_interrumpe_el_interes :
    ¬ DejaDeDevengarInteres true true := by decide

/-- [LGT 225.4] Hace falta la suspensión: el retraso por sí solo no libera de intereses. -/
theorem la_interrupcion_del_interes_exige_suspension
    (resueltoEnPlazo suspendido : Bool) (h : DejaDeDevengarInteres resueltoEnPlazo suspendido) :
    suspendido = true ∧ resueltoEnPlazo = false := ⟨h.2, h.1⟩

/-- [LGT 225.5] Transcurrido un mes desde la interposición, el interesado puede considerar desestimado el
recurso para interponer la reclamación procedente. -/
def RecursoDesestimadoPorSilencio (mesesDesdeLaInterposicion : Nat) : Prop :=
  1 ≤ mesesDesdeLaInterposicion

instance (mesesDesdeLaInterposicion : Nat) :
    Decidable (RecursoDesestimadoPorSilencio mesesDesdeLaInterposicion) := by
  unfold RecursoDesestimadoPorSilencio; infer_instance

example : RecursoDesestimadoPorSilencio 1 := by decide

/-- [LGT 225.5] Antes de transcurrir el mes no hay desestimación presunta. -/
example : ¬ RecursoDesestimadoPorSilencio 0 := by decide

/-- [LGT 225.5] El plazo para tener el recurso por desestimado es el mismo que el plazo para resolverlo
([LGT 225.4]). -/
theorem el_silencio_llega_con_el_plazo_de_resolucion (meses : Nat) :
    RecursoDesestimadoPorSilencio meses ↔ plazoMaximoResolucionMeses ≤ meses := Iff.rfl

/-- [LGT 225.6] Contra la resolución de un recurso de reposición no puede interponerse de nuevo este
recurso. -/
def AdmiteNuevaReposicion (esResolucionDeReposicion : Bool) : Bool :=
  !esResolucionDeReposicion

/-- [LGT 225.6] La resolución cierra el recurso: solo cabe la reclamación económico-administrativa. -/
theorem no_cabe_una_segunda_reposicion :
    AdmiteNuevaReposicion true = false ∧ AdmiteNuevaReposicion false = true := by decide

/-! ## Comprobaciones de conjunto -/

/-- [LGT 217.6] [LGT 218.3] [LGT 219.4] [LGT 220.2] [LGT 221.1] Plazo máximo de resolución de cada
procedimiento especial, en meses. -/
def plazoMaximoMeses : ProcedimientoEspecial → Nat
  | .nulidadPlenoDerecho => plazoMaximoNulidadMeses
  | .declaracionLesividad => plazoMaximoDeclaracionLesividadMeses
  | .revocacion => plazoMaximoRevocacionMeses
  | .rectificacionErrores => plazoMaximoRectificacionMeses
  | .devolucionIngresosIndebidos => plazoMaximoDevolucionMeses

/-- [LGT 217.6] [LGT 218.3] [LGT 219.4] [LGT 220.2] [LGT 221.1] Los cinco plazos del texto: un año
para la nulidad, tres meses para la lesividad y seis meses para la revocación, la rectificación y la
devolución. -/
theorem los_plazos_son_los_del_texto :
    procedimientosEspeciales.map plazoMaximoMeses = [12, 3, 6, 6, 6] := by decide

/-- [LGT 217.6] [LGT 218.3] [LGT 219.4] [LGT 220.2] [LGT 221.1] Efecto del transcurso del plazo en cada
procedimiento especial. -/
def efectoDelProcedimiento : ProcedimientoEspecial → Iniciacion → EfectoTranscurso
  | .nulidadPlenoDerecho, i => efectoDelTranscurso i
  | .declaracionLesividad, _ => .caducidad
  | .revocacion, _ => .caducidad
  | .rectificacionErrores, i => efectoDelTranscurso i
  | .devolucionIngresosIndebidos, i => efectoDelTranscurso i

/-- [LGT 217.6] [LGT 218.3] [LGT 219.4] [LGT 220.2] [LGT 221.1] Ningún procedimiento especial de
revisión se estima por silencio: o caduca o se desestima. -/
theorem ningun_procedimiento_especial_estima_por_silencio (p : ProcedimientoEspecial) (i : Iniciacion) :
    efectoDelProcedimiento p i ≠ .silencioEstimatorio := by
  cases p <;> cases i <;> decide

/-- [LGT 217.6] [LGT 218.3] [LGT 219.4] [LGT 220.2] [LGT 221.1] Todo procedimiento especial termina en
caducidad o en desestimación por silencio. -/
theorem todo_procedimiento_especial_caduca_o_desestima (p : ProcedimientoEspecial) (i : Iniciacion) :
    efectoDelProcedimiento p i = .caducidad ∨
      efectoDelProcedimiento p i = .silencioDesestimatorio := by
  cases p <;> cases i <;> decide

/-- [LGT 218.3] [LGT 219.3] [LGT 219.4] La lesividad y la revocación caducan siempre: la revocación se
inicia siempre de oficio y en la lesividad no hay solicitud del interesado que desestimar. -/
theorem lesividad_y_revocacion_siempre_caducan (i : Iniciacion) :
    efectoDelProcedimiento .declaracionLesividad i = .caducidad ∧
      efectoDelProcedimiento .revocacion i = .caducidad := by
  cases i <;> decide

/-- [LGT 217.6] [LGT 220.2] [LGT 221.1] La nulidad, la rectificación y la devolución distinguen según
quién inicia: de oficio caducan y a instancia se desestiman. -/
theorem los_tres_procedimientos_con_doble_efecto (i : Iniciacion) :
    efectoDelProcedimiento .nulidadPlenoDerecho i = efectoDelTranscurso i ∧
      efectoDelProcedimiento .rectificacionErrores i = efectoDelTranscurso i ∧
        efectoDelProcedimiento .devolucionIngresosIndebidos i = efectoDelTranscurso i := by
  cases i <;> decide

/-- Acto que termina un procedimiento de revisión de este título, con los dos efectos que el texto le
atribuye. -/
structure Terminacion where
  /-- [LGT 217.7] [LGT 219.5] Pone fin a la vía administrativa. -/
  poneFinALaViaAdministrativa : Bool := false
  /-- [LGT 220.3] [LGT 221.6] Es susceptible de recurso de reposición y de reclamación
  económico-administrativa. -/
  recurrible : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 217.7] La resolución del procedimiento de nulidad pone fin a la vía administrativa. -/
def terminacionDeNulidad : Terminacion := { poneFinALaViaAdministrativa := true }

/-- [LGT 219.5] La resolución del procedimiento de revocación pone fin a la vía administrativa. -/
def terminacionDeRevocacion : Terminacion := { poneFinALaViaAdministrativa := true }

/-- [LGT 220.3] La resolución de rectificación es susceptible de reposición y de reclamación. -/
def terminacionDeRectificacion : Terminacion := { recurrible := true }

/-- [LGT 221.6] La resolución de devolución es susceptible de reposición y de reclamación. -/
def terminacionDeDevolucion : Terminacion := { recurrible := true }

/-- [LGT 217.7] [LGT 219.5] frente a [LGT 220.3] [LGT 221.6]: los actos de nulidad y revocación agotan
la vía administrativa, mientras que los de rectificación y devolución se impugnan por reposición y
reclamación. -/
theorem nulidad_y_revocacion_agotan_la_via_y_rectificacion_y_devolucion_se_recurren :
    terminacionDeNulidad.poneFinALaViaAdministrativa = true ∧
      terminacionDeRevocacion.poneFinALaViaAdministrativa = true ∧
        terminacionDeRectificacion.recurrible = true ∧
          terminacionDeDevolucion.recurrible = true := by decide

/-- [LGT 213.1] Recuento de los medios del título: cinco procedimientos especiales, un recurso de
reposición y una reclamación económico-administrativa. -/
theorem los_medios_del_titulo :
    procedimientosEspeciales.length = 5 ∧ plazoMaximoMeses .nulidadPlenoDerecho = 12 ∧
      plazoMaximoMeses .declaracionLesividad = 3 := by decide

/-! ## Propuestas para el núcleo

`avanzarMeses` y `DentroDeMeses` son utilidades sobre `Fecha` que sirven igual a los plazos de
interposición y de resolución de otros títulos (y a los de prescripción). Deberían vivir en
`LeyEspanola/Nucleo/Calendario.lean`, junto al cómputo de meses de fecha a fecha del Reglamento del
Congreso, y no duplicarse módulo a módulo: aquí se definen porque este módulo solo puede importar
`LeyEspanola.LGT.Tipos`.
-/

end LeyEspanola.LGT.RevisionYReposicion
