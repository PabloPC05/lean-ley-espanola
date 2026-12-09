import LeyEspanola.LGT.Tipos

/-!
# Título III, Capítulo III: actuaciones y procedimiento de gestión tributaria (arts. 117-140 LGT)

Formaliza la gestión tributaria de la Ley 58/2003, de 17 de diciembre, General Tributaria, sobre el
texto consolidado oficial de `fuentes/es/BOE-A-2003-23186.md` (última actualización 25/11/2026),
líneas 2308-2655, es decir los arts. 117 a 140 (capítulo III del título III).

Se formaliza:
* las funciones de la gestión tributaria ([LGT 117.1]), su carácter tasado y el régimen de la ley y
  su normativa de desarrollo ([LGT 117.2]);
* las formas de iniciación de la gestión ([LGT 118]) y los cinco procedimientos de gestión
  ([LGT 123.1]), con la forma de inicio de cada uno y la sujeción de los que se añadan
  reglamentariamente a las normas del capítulo II ([LGT 123.2]);
* la declaración tributaria: concepto y ausencia de reconocimiento de la obligación
  ([LGT 119.1]), declaración verbal o por otro acto de manifestación de conocimiento ([LGT 119.2]),
  irrevocabilidad de las opciones tributarias salvo rectificación en el período reglamentario
  ([LGT 119.3]) y cantidades pendientes de compensación o deducción en el procedimiento
  ([LGT 119.4]);
* la autoliquidación ([LGT 120.1]), su verificación y comprobación ([LGT 120.2]), la rectificación y
  la autoliquidación rectificativa con el régimen de la Ley 13/2023 ([LGT 120.3], [LGT 120.4]);
* la comunicación de datos y la devolución que se entiende solicitada con ella ([LGT 121]);
* las declaraciones, autoliquidaciones y comunicaciones complementarias y sustitutivas
  ([LGT 122.1], [LGT 122.2], [LGT 122.3]);
* el procedimiento de devolución iniciado mediante autoliquidación, solicitud o comunicación de
  datos: iniciación ([LGT 124]), devolución derivada de autoliquidación con el cómputo del plazo
  ([LGT 125.1], [LGT 125.2]), devolución por solicitud o comunicación de datos
  ([LGT 126.1], [LGT 126.2], [LGT 126.3]) y terminación con el interés de demora ([LGT 127]);
* el procedimiento iniciado mediante declaración: iniciación ([LGT 128.1]), nueva iniciación tras la
  caducidad ([LGT 128.2]), plazo de seis meses y su cómputo ([LGT 129.1]), datos y requerimientos
  admisibles ([LGT 129.2]), propuesta de liquidación y ausencia de intereses de demora
  ([LGT 129.3]) y terminación ([LGT 130]);
* el procedimiento de verificación de datos: los cuatro supuestos tasados ([LGT 131]), la iniciación
  y la propuesta previa motivada ([LGT 132.1], [LGT 132.2], [LGT 132.3], [LGT 132.4]), la
  terminación ([LGT 133.1]) y la ausencia de efecto preclusivo ([LGT 133.2]);
* la comprobación de valores: medios del art. 57 y salvedad de los valores publicados
  ([LGT 134.1]), notificación de las actuaciones que precisen colaboración ([LGT 134.2]), propuesta
  de valoración motivada ([LGT 134.3]), vinculación respecto de otros obligados
  ([LGT 134.4], [LGT 134.5]), y la tasación pericial contradictoria: promoción y suspensión
  ([LGT 135.1]), perito de la Administración y regla del tercer perito con los umbrales de 120.000
  euros y del 10 por ciento ([LGT 135.2]), designación del tercero, honorarios con el umbral del
  20 por ciento y depósito de 10 días ([LGT 135.3]) y límites del valor del tercero ([LGT 135.4]);
* la comprobación limitada: objeto ([LGT 136.1]), actuaciones permitidas y límite del examen de la
  contabilidad ([LGT 136.2]), prohibición de requerir movimientos financieros a terceros y
  justificación de operaciones financieras por el obligado ([LGT 136.3]), lugar de las actuaciones
  con las tres excepciones y las facultades de los apartados 2 y 4 del art. 142 ([LGT 136.4]),
  iniciación de oficio con comunicación ([LGT 137.1], [LGT 137.2]), tramitación y lugar del examen
  de la contabilidad ([LGT 138.1], [LGT 138.2]), propuesta de liquidación previa ([LGT 138.3]),
  terminación ([LGT 139.1]), contenido de la resolución ([LGT 139.2]) y efecto preclusivo de la
  regularización ([LGT 140.1], [LGT 140.2]).

Verificación del régimen vigente a 25/11/2026: el art. 120.3 y el art. 120.4 están en la redacción
del art. único.3 de la Ley 13/2023, de 24 de mayo (`[Ref. BOE-A-2023-12204#au]`, anotación del texto
consolidado): el art. 120.3 conserva el procedimiento reglamentario de rectificación «No obstante»
y añade la autoliquidación rectificativa obligatoria cuando lo establezca la normativa propia del
tributo, y el art. 120.4 la define con el modelo normalizado del art. 98.3. El art. 122.2 está en la
redacción del art. único.4 de la misma ley. El art. 136 lleva dos modificaciones anotadas. El
apartado 2 se modificó por el art. único.26 de la Ley 34/2015 (`[Ref. BOE-A-2015-10143#aunico]`) y
de esa redacción proceden los párrafos del examen de la contabilidad mercantil (el límite de
constatar la coincidencia y la compatibilidad con la inspección ulterior); el art. único.5 de la
Ley 13/2023 (`[Ref. BOE-A-2023-12204#au]`) modificó después el apartado 2 (letras c y d) y el
apartado 4. El art. 138.2 está en la redacción del art. único.6 de la Ley 13/2023 y regula el lugar
y la forma del examen de la contabilidad, mientras que el art. 136.4 fija el lugar de las
actuaciones en general.

Simplificaciones:
* Los plazos se cuentan en meses completos transcurridos (`PlazoTranscurrido`, `NotificadoEnPlazo`)
  y no en días: el texto fija meses («seis meses», «10 días», «15 días») y el cómputo de fecha a
  fecha no cambia ninguna de las reglas de este capítulo.
  Caso: una liquidación notificada a los seis meses exactos está en plazo y a los siete no, sin que
  importe el número de días de cada mes.
  Fuente: arts. 129.1, 133.1.d y 139.1.b LGT, que remiten al plazo del art. 104.1 LGT («seis
  meses»), y art. 104.1 LGT (texto consolidado BOE-A-2003-23186).
* La contabilidad y los registros se tratan como un dato booleano (coincide o no coincide con la
  información en poder de la Administración), porque el art. 136.2.c limita el examen a constatar
  esa coincidencia y no a calificar los asientos.
  Caso: un asiento que coincide con los datos del tercero se puede constatar en comprobación
  limitada; el mismo asiento, para decidir si la operación es simulada, exige inspección.
  Fuente: art. 136.2.c, párrafos 1.º y 3.º, LGT.
* Las opciones, los hechos y los requerimientos se modelan con estructuras de datos finitos, de modo
  que cada regla del capítulo se comprueba con `decide`; los importes van en céntimos de euro y los
  porcentajes en puntos básicos, como en `LeyEspanola/LGT/Tipos.lean`.
  Caso: la opción ejercitada con la declaración y rectificada fuera del período reglamentario se
  resuelve con `decide` sobre el momento de la rectificación, sin fechas ni cómputo de días.
  Fuente: art. 119.3 LGT (texto consolidado BOE-A-2003-23186) para la regla, y la convención de
  importes en céntimos y porcentajes en puntos básicos de `LeyEspanola/LGT/Tipos.lean` (Ley 46/1998,
  de 17 de diciembre, art. 11).

Interpretaciones:
* El art. 117.1 describe catorce funciones y solo la letra c) añade «mediante la tramitación del
  correspondiente procedimiento de gestión tributaria». Se lee que únicamente el reconocimiento y
  comprobación de beneficios, incentivos y regímenes especiales exige tramitar un procedimiento
  propio (`exigeProcedimientoDeGestion`).
  Caso: emitir un certificado tributario (letra j) no requiere tramitar un procedimiento de gestión,
  y reconocer una exención (letra c) sí.
  Fuente: art. 117.1.c y 117.1.j LGT (texto consolidado BOE-A-2003-23186).
* El art. 130 enumera tres causas de terminación y su letra c) se limita a «los tributos que se
  liquiden por las importaciones de bienes en la forma prevista por la legislación aduanera». Se lee
  como lista cerrada: en los demás tributos el inicio de una comprobación limitada no termina el
  procedimiento iniciado mediante declaración.
  Caso: en el IVA de una importación, el inicio de una comprobación limitada termina el
  procedimiento; en el IRPF, no.
  Fuente: art. 130 LGT y la anotación del texto consolidado que añade la letra c) por el art. 13.11
  de la Ley 11/2021, de 9 de julio (`[Ref. BOE-A-2021-11473#ad-3]`).
* El art. 131.d) excluye la aclaración de datos «que se refiera al desarrollo de actividades
  económicas». Se lee que el supuesto no concurre cuando el dato cuya aclaración se requiere se
  refiere a actividades económicas, aunque se requiera además la aclaración de otros datos.
  Caso: requerir la aclaración del volumen de ingresos de una actividad económica no permite
  verificar datos; requerir la del número de inmuebles no afectos, sí.
  Fuente: art. 131.d LGT (texto consolidado BOE-A-2003-23186).
* El art. 136.2.c permite examinar «cualquier otro libro, registro o documento de carácter oficial»
  y limita el examen de la contabilidad a constatar la coincidencia con la información en poder de
  la Administración. Se lee que la contabilidad mercantil se puede examinar en comprobación limitada
  (no está excluida) pero solo con esa finalidad.
  Caso: cotejar el libro de facturas emitidas con los datos del 347 del cliente cabe en comprobación
  limitada; comprobar si el ingreso declarado es correcto, no.
  Fuente: art. 136.2.c LGT: los párrafos del límite de constatación y de la compatibilidad con la
  inspección ulterior están en la redacción del art. único.26 de la Ley 34/2015; la letra c se
  modificó de nuevo por el art. único.5 de la Ley 13/2023.
* El art. 140.1 impide una nueva regularización «en relación con el objeto comprobado» salvo nuevos
  hechos o circunstancias. Se lee que la preclusión alcanza al objeto y al ámbito temporal
  especificados en la resolución del art. 139.2.a), y no a la obligación tributaria entera.
  Caso: regularizado el IVA de 2023 por el régimen de deducciones, cabe después comprobar el IVA de
  2024 y también el de 2023 por un hecho distinto no especificado.
  Fuente: arts. 139.2.a y 140.1 LGT (texto consolidado BOE-A-2003-23186).

Lagunas:
* Caducado el procedimiento iniciado mediante declaración, el art. 130.b) permite iniciarlo de nuevo
  «dentro del plazo de prescripción», pero no dice si el nuevo plazo de seis meses se cuenta desde
  la nueva comunicación ni si consume el plazo de prescripción. El modelo deja el nuevo plazo como
  el mismo `plazoNotificacionLiquidacionMeses` y no fija el efecto sobre la prescripción.
  Caso: caducado a los seis meses, la Administración vuelve a iniciar el procedimiento en el mes
  séptimo: el modelo admite la nueva iniciación si no ha prescrito.
  Fuente: art. 130.b LGT, en relación con el art. 104.5 LGT (la caducidad no produce por sí sola la
  prescripción).
* El art. 127 dice que el procedimiento de devolución termina por caducidad y que «en todo caso» se
  mantiene el interés de demora sobre «la devolución que finalmente se pueda practicar», pero no
  resuelve si, caducado el procedimiento, la devolución sigue siendo exigible por otra vía. El
  modelo formaliza solo la subsistencia del interés, que es lo que el texto fija.
  Caso: caducado el procedimiento de devolución, el interés de demora se sigue debiendo sobre la
  devolución que se practique.
  Fuente: art. 127 LGT (texto consolidado BOE-A-2003-23186).

Fricción:
* Los arts. 133.2 y 140.1 usan fórmulas parecidas con alcance distinto: la verificación de datos «no
  impedirá la posterior comprobación del objeto de la misma», mientras que la resolución de una
  comprobación limitada impide una nueva regularización sobre el objeto comprobado salvo nuevos
  hechos. El modelo tiene por eso dos predicados distintos (`procedeComprobarTrasVerificacion` y
  `NuevaRegularizacion.Procede`) y un teorema que los contrapone.
  Caso: tras una verificación de datos sobre el alquiler declarado cabe una comprobación limitada
  sobre el mismo alquiler; tras una comprobación limitada sobre ese alquiler, no.
  Fuente: arts. 133.2 y 140.1 LGT.
-/

namespace LeyEspanola.LGT.GestionTributaria

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 135.2: la tasación del perito del obligado sirve de base si la diferencia con el perito
  de la Administración «es igual o inferior a 120.000 euros y al 10 por ciento de dicha tasación».
  `false` = lectura literal conjuntiva, adoptada: basta superar uno de los dos umbrales para que
  haya tercer perito; `true` = hay tercer perito solo si se superan los dos.
  Caso: valor del obligado 400.000 € y del perito de la Administración 500.000 €: la diferencia es
  de 100.000 € (no supera los 120.000 €) y del 25 por ciento de la tasación (supera el 10 por
  ciento); con `false` se designa tercer perito y con `true` prevalece el perito del obligado.
  Fuente: art. 135.2 LGT (texto consolidado BOE-A-2003-23186): «es igual o inferior a 120.000 euros
  y al 10 por ciento de dicha tasación ... Si la diferencia es superior, deberá designarse un perito
  tercero». -/
  tercerPeritoSiSuperaAmbosUmbrales : Bool := false
  /-- Art. 122.2: la autoliquidación complementaria cabe cuando de ella resulta un importe a
  ingresar «superior» o una cantidad a devolver o a compensar «inferior». `false` = la igualdad no
  es complementaria y va por los apartados 3 y 4 del art. 120 (lectura literal, adoptada); `true` =
  la igualdad también admite la complementaria.
  Caso: se presenta una autoliquidación de 1.000 € a ingresar y otra igual de 1.000 €: con `false`
  no es complementaria y solo cabe la vía del art. 120; con `true`, la segunda se admite como
  complementaria.
  Fuente: art. 122.2 LGT: «un importe a ingresar superior al de la autoliquidación anterior o una
  cantidad a devolver o a compensar inferior a la anteriormente autoliquidada. En los demás casos,
  se estará a lo dispuesto en los apartados 3 y 4 del artículo 120 de esta Ley». -/
  cantidadIgualAdmiteComplementaria : Bool := false

/-! ## Plazos y cómputos comunes -/

/-- [LGT 104.1] Plazo máximo general de resolución de los procedimientos tributarios: seis meses. -/
def plazoMaximoGeneralMeses : Nat := 6

/-- [LGT 31.2] [LGT 125.1] [LGT 126.2] Plazo para ordenar el pago de una devolución: el de seis
meses del art. 31.2 LGT, que es el plazo máximo general cuando la norma del tributo no fija otro. -/
def plazoMaximoDevolucionMeses : Nat := plazoMaximoGeneralMeses

/-- [LGT 129.1] [LGT 133.1.d] [LGT 139.1.b] El plazo se ha transcurrido cuando han pasado más meses
que el máximo: es el presupuesto de la caducidad. -/
def PlazoTranscurrido (plazo meses : Nat) : Prop := plazo < meses

instance (plazo meses : Nat) : Decidable (PlazoTranscurrido plazo meses) :=
  inferInstanceAs (Decidable (_ < _))

/-- [LGT 129.1] [LGT 133.1.d] [LGT 139.1.b] La liquidación o la resolución se notifica en plazo
mientras no hayan pasado más meses que el máximo. -/
def NotificadoEnPlazo (plazo meses : Nat) : Prop := meses ≤ plazo

instance (plazo meses : Nat) : Decidable (NotificadoEnPlazo plazo meses) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 130.b] [LGT 133.1.d] [LGT 139.1.b] Transcurrido el plazo sin notificación, el procedimiento
no puede terminar por resolución: la única salida es la caducidad. -/
theorem transcurrido_el_plazo_no_hay_notificacion (plazo meses : Nat)
    (h : PlazoTranscurrido plazo meses) : ¬ NotificadoEnPlazo plazo meses := by
  unfold PlazoTranscurrido NotificadoEnPlazo at *
  omega

/-- [LGT 104.5] La caducidad no interrumpe por sí sola la prescripción, de modo que el procedimiento
puede volver a iniciarse mientras el derecho no haya prescrito. -/
def ProcedeNuevaIniciacionTrasCaducidad (prescritoElDerecho : Bool) : Prop :=
  prescritoElDerecho = false

instance (prescritoElDerecho : Bool) : Decidable (ProcedeNuevaIniciacionTrasCaducidad prescritoElDerecho) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeNuevaIniciacionTrasCaducidad false := by decide
example : ¬ ProcedeNuevaIniciacionTrasCaducidad true := by decide

/-- Diferencia en valores absolutos entre dos cuantificaciones, en céntimos. -/
def diferenciaEnValorAbsoluto (a b : Centimos) : Centimos :=
  if a ≤ b then b - a else a - b

example : diferenciaEnValorAbsoluto 1000 900 = 100 := by decide
example : diferenciaEnValorAbsoluto 900 1000 = 100 := by decide
example : diferenciaEnValorAbsoluto 1000 1000 = 0 := by decide

/-- La diferencia en valores absolutos es simétrica. -/
theorem diferenciaEnValorAbsoluto_conmutativa (a b : Centimos) :
    diferenciaEnValorAbsoluto a b = diferenciaEnValorAbsoluto b a := by
  unfold diferenciaEnValorAbsoluto
  by_cases h : a ≤ b
  · by_cases h2 : b ≤ a
    · have hab : a = b := Nat.le_antisymm h h2
      subst hab
      rfl
    · rw [ite_eq_left h, ite_eq_right h2]
  · by_cases h2 : b ≤ a
    · rw [ite_eq_right h, ite_eq_left h2]
    · exact absurd (Nat.le_total a b) (fun hc => hc.elim h h2)

/-- La diferencia en valores absolutos se anula solo con cuantificaciones iguales. -/
theorem diferenciaEnValorAbsoluto_eq_cero (a b : Centimos) :
    diferenciaEnValorAbsoluto a b = 0 ↔ a = b := by
  constructor
  · intro h
    by_cases hb : a ≤ b
    · rw [diferenciaEnValorAbsoluto, ite_eq_left hb, Nat.sub_eq_zero_iff_le] at h
      exact Nat.le_antisymm hb h
    · rw [diferenciaEnValorAbsoluto, ite_eq_right hb, Nat.sub_eq_zero_iff_le] at h
      exact absurd h hb
  · intro h
    rw [h, diferenciaEnValorAbsoluto, ite_eq_left (Nat.le_refl _), Nat.sub_self]

/-! ## Artículo 117. La gestión tributaria -/

/-- [LGT 117.1] Las catorce funciones administrativas que integran la gestión tributaria, en el
orden de las letras a) a n) del apartado 1. -/
inductive FuncionGestion where
  /-- [LGT 117.1.a] Recepción y tramitación de declaraciones, autoliquidaciones, comunicaciones de
  datos y demás documentos con trascendencia tributaria. -/
  | recepcionDeDeclaraciones
  /-- [LGT 117.1.b] Comprobación y realización de las devoluciones previstas en la normativa
  tributaria. -/
  | comprobacionYDevoluciones
  /-- [LGT 117.1.c] Reconocimiento y comprobación de beneficios, incentivos fiscales y regímenes
  tributarios especiales. -/
  | beneficiosYRegimenesEspeciales
  /-- [LGT 117.1.d] Control y acuerdos de simplificación relativos a la obligación de facturar. -/
  | controlDeLaObligacionDeFacturar
  /-- [LGT 117.1.e] Control del cumplimiento de la obligación de presentar declaraciones y de otras
  obligaciones formales. -/
  | controlDeObligacionesFormales
  /-- [LGT 117.1.f] Actuaciones de verificación de datos. -/
  | verificacionDeDatos
  /-- [LGT 117.1.g] Actuaciones de comprobación de valores. -/
  | comprobacionDeValores
  /-- [LGT 117.1.h] Actuaciones de comprobación limitada. -/
  | comprobacionLimitada
  /-- [LGT 117.1.i] Práctica de liquidaciones derivadas de las actuaciones de verificación y
  comprobación. -/
  | practicaDeLiquidaciones
  /-- [LGT 117.1.j] Emisión de certificados tributarios. -/
  | certificadosTributarios
  /-- [LGT 117.1.k] Expedición y revocación del número de identificación fiscal. -/
  | numeroDeIdentificacionFiscal
  /-- [LGT 117.1.l] Elaboración y mantenimiento de los censos tributarios. -/
  | censosTributarios
  /-- [LGT 117.1.m] Información y asistencia tributaria. -/
  | informacionYAsistencia
  /-- [LGT 117.1.n] Las demás actuaciones de aplicación de los tributos no integradas en las
  funciones de inspección y recaudación. -/
  | actuacionesResiduales
  deriving Repr, DecidableEq

/-- [LGT 117.1] Catálogo de las funciones de la gestión tributaria, en el orden legal. -/
def catalogoDeFunciones : List FuncionGestion :=
  [.recepcionDeDeclaraciones, .comprobacionYDevoluciones, .beneficiosYRegimenesEspeciales,
   .controlDeLaObligacionDeFacturar, .controlDeObligacionesFormales, .verificacionDeDatos,
   .comprobacionDeValores, .comprobacionLimitada, .practicaDeLiquidaciones,
   .certificadosTributarios, .numeroDeIdentificacionFiscal, .censosTributarios,
   .informacionYAsistencia, .actuacionesResiduales]

/-- [LGT 117.1] El apartado 1 enumera catorce funciones, de la letra a) a la letra n). -/
theorem el_catalogo_tiene_catorce_funciones : catalogoDeFunciones.length = 14 := by decide

/-- [LGT 117.1.c] Solo el reconocimiento y comprobación de beneficios, incentivos y regímenes
especiales se describe «mediante la tramitación del correspondiente procedimiento de gestión
tributaria».

Interpretación: se lee que esa exigencia procedimental singulariza la letra c) y no alcanza a las
demás funciones enumeradas.
Caso: reconocer una exención exige tramitar un procedimiento de gestión; emitir un certificado
tributario, no.
Fuente: art. 117.1.c y 117.1.j LGT (texto consolidado BOE-A-2003-23186). -/
def exigeProcedimientoDeGestion : FuncionGestion → Bool
  | .beneficiosYRegimenesEspeciales => true
  | _ => false

/-- [LGT 117.1] De las catorce funciones, únicamente la letra c) exige tramitar un procedimiento de
gestión tributaria. -/
theorem solo_los_beneficios_exigen_procedimiento :
    catalogoDeFunciones.filter exigeProcedimientoDeGestion = [.beneficiosYRegimenesEspeciales] := by
  decide

/-- [LGT 117.1.n] La función residual solo comprende actuaciones no integradas en las funciones de
inspección y recaudación. -/
def ProcedeActuacionResidual (integradaEnInspeccionORecaudacion : Bool) : Prop :=
  integradaEnInspeccionORecaudacion = false

instance (integradaEnInspeccionORecaudacion : Bool) :
    Decidable (ProcedeActuacionResidual integradaEnInspeccionORecaudacion) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeActuacionResidual false := by decide
example : ¬ ProcedeActuacionResidual true := by decide

/-- [LGT 117.1.n] Una actuación integrada en la inspección o en la recaudación no cabe como función
residual de la gestión. -/
theorem la_actuacion_residual_excluye_inspeccion_y_recaudacion
    (integradaEnInspeccionORecaudacion : Bool)
    (h : ProcedeActuacionResidual integradaEnInspeccionORecaudacion) :
    integradaEnInspeccionORecaudacion = false := h

/-- [LGT 117.2] Régimen de las actuaciones y del ejercicio de las funciones de gestión. -/
inductive RegimenDeLaActuacion where
  /-- La ley y su normativa de desarrollo. -/
  | leyYNormativaDeDesarrollo
  deriving Repr, DecidableEq

/-- [LGT 117.2] Toda actuación de gestión se realiza de acuerdo con la ley y su normativa de
desarrollo. -/
def regimenDeLaActuacion (_ : FuncionGestion) : RegimenDeLaActuacion := .leyYNormativaDeDesarrollo

/-- [LGT 117.2] Ninguna función de gestión queda fuera del régimen de la ley y su desarrollo. -/
theorem toda_funcion_se_rige_por_la_ley_y_su_desarrollo (f : FuncionGestion) :
    regimenDeLaActuacion f = .leyYNormativaDeDesarrollo := rfl

/-! ## Los cinco procedimientos de gestión (arts. 123 y 118) -/

/-- [LGT 123.1] [LGT 123.2] Procedimientos de gestión tributaria: los cinco tasados en el apartado 1
y los que se añadan reglamentariamente. -/
inductive ProcedimientoGestion where
  /-- [LGT 123.1.a] Procedimiento de devolución iniciado mediante autoliquidación, solicitud o
  comunicación de datos. -/
  | devolucion
  /-- [LGT 123.1.b] Procedimiento iniciado mediante declaración. -/
  | medianteDeclaracion
  /-- [LGT 123.1.c] Procedimiento de verificación de datos. -/
  | verificacionDeDatos
  /-- [LGT 123.1.d] Procedimiento de comprobación de valores. -/
  | comprobacionDeValores
  /-- [LGT 123.1.e] Procedimiento de comprobación limitada. -/
  | comprobacionLimitada
  /-- [LGT 123.2] Cualquier otro procedimiento que se regule reglamentariamente. -/
  | otroReglamentario
  deriving Repr, DecidableEq

/-- [LGT 123.1] Los cinco procedimientos de gestión tasados en el apartado 1. -/
def procedimientosTasados : List ProcedimientoGestion :=
  [.devolucion, .medianteDeclaracion, .verificacionDeDatos, .comprobacionDeValores,
   .comprobacionLimitada]

/-- [LGT 123.1] El apartado 1 enumera cinco procedimientos de gestión tributaria. -/
theorem los_procedimientos_tasados_son_cinco : procedimientosTasados.length = 5 := by decide

/-- [LGT 123.2] Los procedimientos que se añadan reglamentariamente quedan sujetos, en todo caso, a
las normas del capítulo II del título III. -/
def SujetoAlCapituloII (_ : ProcedimientoGestion) : Bool := true

/-- [LGT 123.2] La sujeción al capítulo II no admite excepción, tampoco para el procedimiento que se
añada reglamentariamente. -/
theorem los_procedimientos_quedan_sujetos_al_capitulo_II (p : ProcedimientoGestion) :
    SujetoAlCapituloII p = true := rfl

/-- [LGT 118] Formas de iniciación de la gestión tributaria. -/
inductive FormaIniciacion where
  /-- [LGT 118.a] Una autoliquidación. -/
  | autoliquidacion
  /-- [LGT 118.a] Una comunicación de datos. -/
  | comunicacionDeDatos
  /-- [LGT 118.a] Cualquier otra clase de declaración. -/
  | otraDeclaracion
  /-- [LGT 118.b] Una solicitud del obligado tributario, de acuerdo con el art. 98. -/
  | solicitudDelObligado
  /-- [LGT 118.c] De oficio por la Administración tributaria. -/
  | deOficio
  deriving Repr, DecidableEq

/-- [LGT 118] Formas de iniciación que el texto admite para cada procedimiento de gestión. -/
def formasDeInicio : ProcedimientoGestion → List FormaIniciacion
  | .devolucion => [.autoliquidacion, .comunicacionDeDatos, .solicitudDelObligado]
  | .medianteDeclaracion => [.otraDeclaracion]
  | .verificacionDeDatos => [.deOficio]
  | .comprobacionDeValores => [.deOficio]
  | .comprobacionLimitada => [.deOficio]
  | .otroReglamentario =>
      [.autoliquidacion, .comunicacionDeDatos, .otraDeclaracion, .solicitudDelObligado, .deOficio]

/-- [LGT 118.a] [LGT 124] [LGT 126.1] El procedimiento de devolución solo se inicia por
autoliquidación, solicitud del obligado o comunicación de datos. -/
theorem la_devolucion_se_inicia_por_autoliquidacion_solicitud_o_comunicacion
    (p : ProcedimientoGestion) (h : p = .devolucion) :
    formasDeInicio p = [.autoliquidacion, .comunicacionDeDatos, .solicitudDelObligado] := by
  rcases h with rfl
  rfl

/-- [LGT 118.c] [LGT 137.1] Los procedimientos de verificación de datos, comprobación de valores y
comprobación limitada se inician siempre de oficio. -/
theorem los_procedimientos_de_comprobacion_se_inician_de_oficio (p : ProcedimientoGestion)
    (h : p = .verificacionDeDatos ∨ p = .comprobacionDeValores ∨ p = .comprobacionLimitada) :
    formasDeInicio p = [.deOficio] := by
  rcases h with rfl | rfl | rfl <;> rfl

/-- [LGT 118.a] [LGT 131] [LGT 134.1] [LGT 137.1] Ningún procedimiento de comprobación se inicia por
autoliquidación del obligado. -/
theorem ningun_procedimiento_de_comprobacion_admite_autoliquidacion (p : ProcedimientoGestion)
    (h : p = .verificacionDeDatos ∨ p = .comprobacionDeValores ∨ p = .comprobacionLimitada) :
    FormaIniciacion.autoliquidacion ∉ formasDeInicio p := by
  rcases h with rfl | rfl | rfl <;> decide

/-- [LGT 118.a] [LGT 120.1] [LGT 128.1] [LGT 121] Solo en la autoliquidación cuantifica el obligado
la obligación tributaria; en las demás formas de iniciación la cuantifica la Administración. -/
def cuantificaElObligado : FormaIniciacion → Bool
  | .autoliquidacion => true
  | .comunicacionDeDatos => false
  | .otraDeclaracion => false
  | .solicitudDelObligado => false
  | .deOficio => false

/-- [LGT 118.a] [LGT 120.1] La autoliquidación es la única forma de iniciación en la que el obligado
realiza por sí mismo la calificación y la cuantificación. -/
theorem solo_la_autoliquidacion_la_cuantifica_el_obligado (f : FormaIniciacion) :
    (cuantificaElObligado f = true ↔ f = .autoliquidacion) := by
  cases f <;> decide

/-! ## Artículo 119. La declaración tributaria -/

/-- [LGT 119.1] Presentación de un documento ante la Administración tributaria. -/
structure Declaracion where
  /-- El documento reconoce o manifiesta la realización de un hecho relevante para la aplicación de
  los tributos. -/
  hechoRelevante : Bool
  /-- El obligado, al presentarla, acepta o reconoce la procedencia de la obligación tributaria. -/
  aceptaLaObligacion : Bool
  deriving Repr, DecidableEq

/-- [LGT 119.1] Es declaración tributaria todo documento presentado donde se reconozca o manifieste
la realización de cualquier hecho relevante para la aplicación de los tributos. -/
def Declaracion.EsDeclaracionTributaria (d : Declaracion) : Prop := d.hechoRelevante = true

instance (d : Declaracion) : Decidable d.EsDeclaracionTributaria :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 119.1] La presentación de una declaración no implica aceptación o reconocimiento por el
obligado tributario de la procedencia de la obligación tributaria. -/
def Declaracion.ImplicaAceptacion (_ : Declaracion) : Bool := false

example : Declaracion.EsDeclaracionTributaria ⟨true, false⟩ := by decide
example : ¬ Declaracion.EsDeclaracionTributaria ⟨false, true⟩ := by decide

/-- [LGT 119.1] La declaración produce su efecto aunque el obligado no acepte la obligación: son dos
cosas distintas. -/
theorem declarar_sin_aceptar_es_declarar (d : Declaracion) (h : d.hechoRelevante = true)
    (hno : d.aceptaLaObligacion = false) :
    d.EsDeclaracionTributaria ∧ d.ImplicaAceptacion = false ∧ d.aceptaLaObligacion = false :=
  ⟨h, rfl, hno⟩

/-- [LGT 119.1] El reconocimiento de la obligación no se presume por el hecho de presentar la
declaración, sea cual sea el contenido del documento. -/
theorem la_aceptacion_no_se_presume (d : Declaracion) : d.ImplicaAceptacion = false := rfl

/-- [LGT 119.2] Formas de declaración admitidas. -/
inductive FormaDeDeclaracion where
  /-- Declaración escrita, la regla general del art. 119.1. -/
  | escrita
  /-- Declaración verbal. -/
  | verbal
  /-- Cualquier otro acto de manifestación de conocimiento. -/
  | otroActoDeManifestacion
  deriving Repr, DecidableEq

/-- [LGT 119.2] La declaración verbal o realizada mediante cualquier otro acto de manifestación de
conocimiento solo es admisible en los supuestos que se determinen reglamentariamente. -/
def AdmisibleComoDeclaracion (previstoReglamentariamente : Bool) : FormaDeDeclaracion → Prop
  | .escrita => True
  | .verbal => previstoReglamentariamente = true
  | .otroActoDeManifestacion => previstoReglamentariamente = true

instance (previstoReglamentariamente : Bool) :
    DecidablePred (AdmisibleComoDeclaracion previstoReglamentariamente) := fun f => by
  cases f <;> unfold AdmisibleComoDeclaracion <;> infer_instance

example : AdmisibleComoDeclaracion false .escrita := by decide
example : ¬ AdmisibleComoDeclaracion false .verbal := by decide
example : AdmisibleComoDeclaracion true .verbal := by decide
example : ¬ AdmisibleComoDeclaracion false .otroActoDeManifestacion := by decide

/-- [LGT 119.2] La declaración escrita no necesita habilitación reglamentaria; la verbal y la que se
hace por otro acto de manifestación de conocimiento, sí. -/
theorem la_declaracion_verbal_necesita_habilitacion (previstoReglamentariamente : Bool) :
    AdmisibleComoDeclaracion previstoReglamentariamente .escrita ∧
      (AdmisibleComoDeclaracion previstoReglamentariamente .verbal ↔
        previstoReglamentariamente = true) :=
  ⟨trivial, Iff.rfl⟩

/-- [LGT 119.3] Momento en que se pretende rectificar una opción ejercitada con la declaración. -/
inductive MomentoDeLaRectificacion where
  /-- Dentro del período reglamentario de declaración. -/
  | dentroDelPeriodoReglamentario
  /-- Después de ese período. -/
  | fueraDelPeriodoReglamentario
  deriving Repr, DecidableEq

/-- [LGT 119.3] Opción tributaria que, según la normativa, se debe ejercitar, solicitar o renunciar
con la presentación de una declaración. -/
structure OpcionTributaria where
  /-- La opción ya se ejercitó con la presentación de la declaración. -/
  ejercitadaConLaDeclaracion : Bool
  /-- Momento de la rectificación que se pretende. -/
  rectificacion : MomentoDeLaRectificacion
  deriving Repr, DecidableEq

/-- [LGT 119.3] Las opciones no se pueden rectificar después de ejercitarlas, salvo que la
rectificación se presente en el período reglamentario de declaración. -/
def OpcionTributaria.Rectificable (o : OpcionTributaria) : Prop :=
  o.rectificacion = .dentroDelPeriodoReglamentario

instance (o : OpcionTributaria) : Decidable o.Rectificable :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 119.3] La opción ejercitada con la declaración es, como regla, irrevocable. -/
def OpcionTributaria.Irrevocable (o : OpcionTributaria) : Prop :=
  o.ejercitadaConLaDeclaracion = true

instance (o : OpcionTributaria) : Decidable o.Irrevocable :=
  inferInstanceAs (Decidable (_ = _))

example : OpcionTributaria.Rectificable ⟨true, .dentroDelPeriodoReglamentario⟩ := by decide
example : ¬ OpcionTributaria.Rectificable ⟨true, .fueraDelPeriodoReglamentario⟩ := by decide
example : OpcionTributaria.Irrevocable ⟨true, .fueraDelPeriodoReglamentario⟩ := by decide

/-- [LGT 119.3] El «salvo» del precepto permite rectificar la opción ya ejercitada, pero solo si la
rectificación se presenta en el período reglamentario de declaración. -/
theorem la_rectificacion_en_plazo_salva_la_irrevocabilidad (o : OpcionTributaria)
    (hirr : o.Irrevocable) (h : o.rectificacion = .dentroDelPeriodoReglamentario) :
    o.Rectificable ∧ o.Irrevocable := ⟨h, hirr⟩

/-- [LGT 119.3] Presentada la rectificación fuera del período reglamentario de declaración, la opción
ejercitada no se puede rectificar. -/
theorem fuera_del_periodo_no_hay_rectificacion (o : OpcionTributaria)
    (h : o.rectificacion = .fueraDelPeriodoReglamentario) : ¬ o.Rectificable := by
  intro hr
  unfold OpcionTributaria.Rectificable at hr
  rw [h] at hr
  exact absurd hr (by decide)

/-- [LGT 119.3] La admisibilidad de la rectificación depende solo del momento en que se presenta, no
de que la opción se hubiera ejercitado antes: por eso la opción ejercitada en una declaración
extemporánea es ya irrevisable. -/
theorem la_rectificabilidad_solo_depende_del_momento (o1 o2 : OpcionTributaria)
    (h : o1.rectificacion = o2.rectificacion) : (o1.Rectificable ↔ o2.Rectificable) := by
  unfold OpcionTributaria.Rectificable
  rw [h]

/-- [LGT 119.4] Cantidades que el obligado tiene pendientes de compensación o deducción al iniciarse
un procedimiento de aplicación de los tributos. -/
structure CantidadesPendientes where
  /-- Importe pendiente de compensación o deducción. -/
  importe : Centimos
  /-- Ya se ha iniciado el procedimiento de aplicación de los tributos. -/
  procedimientoIniciado : Bool
  deriving Repr, DecidableEq

/-- [LGT 119.4] En la liquidación del procedimiento se aplican las cantidades pendientes tal como
estén en ese momento. -/
def CantidadesPendientes.Aplicables (c : CantidadesPendientes) : Centimos := c.importe

/-- [LGT 119.4] No es posible modificar las cantidades pendientes mediante declaraciones
complementarias o solicitudes de rectificación después del inicio del procedimiento. -/
def ProcedeModificarCantidadesPendientes (procedimientoIniciado : Bool) : Prop :=
  procedimientoIniciado = false

instance (procedimientoIniciado : Bool) :
    Decidable (ProcedeModificarCantidadesPendientes procedimientoIniciado) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeModificarCantidadesPendientes false := by decide
example : ¬ ProcedeModificarCantidadesPendientes true := by decide

/-- [LGT 119.4] Iniciado el procedimiento, las cantidades pendientes quedan congeladas: se aplican
pero ya no se pueden rectificar mediante complementarias ni solicitudes de rectificación. -/
theorem iniciado_el_procedimiento_no_se_rectifican_las_cantidades (c : CantidadesPendientes)
    (h : c.procedimientoIniciado = true) :
    c.Aplicables = c.importe ∧ ¬ ProcedeModificarCantidadesPendientes c.procedimientoIniciado := by
  refine ⟨rfl, ?_⟩
  unfold ProcedeModificarCantidadesPendientes
  rw [h]
  exact fun hc => absurd hc (by decide)

/-! ## Artículo 120. Autoliquidaciones -/

/-- [LGT 120.1] Resultado de la autoliquidación: importe de la deuda a ingresar o cantidad a
devolver o a compensar. -/
inductive ResultadoAutoliquidacion where
  /-- Importe de la deuda tributaria a ingresar. -/
  | aIngresar
  /-- Cantidad que resulta a devolver. -/
  | aDevolver
  /-- Cantidad que resulta a compensar. -/
  | aCompensar
  deriving Repr, DecidableEq

/-- [LGT 120.1] El obligado realiza por sí mismo la calificación y la cuantificación: la
autoliquidación es la única forma de iniciación en que lo hace (art. 128.1 para la declaración). -/
theorem la_autoliquidacion_la_cuantifica_el_obligado :
    cuantificaElObligado .autoliquidacion = true ∧ cuantificaElObligado .otraDeclaracion = false := by
  decide

/-- [LGT 120.2] Efecto de la verificación y comprobación de una autoliquidación. -/
inductive EfectoDeLaComprobacion where
  /-- La Administración practica, en su caso, la liquidación que proceda. -/
  | practicaLaLiquidacionQueProceda
  deriving Repr, DecidableEq

/-- [LGT 120.2] Las autoliquidaciones presentadas pueden ser objeto de verificación y comprobación,
y la Administración practica la liquidación que proceda. -/
def efectoDeComprobarUnaAutoliquidacion (_ : ResultadoAutoliquidacion) : EfectoDeLaComprobacion :=
  .practicaLaLiquidacionQueProceda

/-- [LGT 119.1] [LGT 120.2] Presentar no es aceptar y no cierra la comprobación: la declaración no
vincula a la Administración. -/
theorem la_declaracion_no_vincula (d : Declaracion) (r : ResultadoAutoliquidacion) :
    d.ImplicaAceptacion = false ∧
      efectoDeComprobarUnaAutoliquidacion r = .practicaLaLiquidacionQueProceda :=
  ⟨rfl, rfl⟩

/-- [LGT 120.3] [LGT 120.4] Vía de rectificación de una autoliquidación. -/
inductive ViaDeRectificacion where
  /-- Procedimiento de rectificación que se regule reglamentariamente ([LGT 120.3], párrafo 1.º). -/
  | procedimientoReglamentario
  /-- Autoliquidación rectificativa en el modelo normalizado del art. 98.3 ([LGT 120.4]). -/
  | autoliquidacionRectificativa
  deriving Repr, DecidableEq

/-- [LGT 120.3] Cuando lo establezca la normativa propia del tributo, la rectificación debe hacerse
mediante la presentación de una autoliquidación rectificativa; en otro caso rige el procedimiento
reglamentario de rectificación. -/
def viaDeRectificacion (laNormaDelTributoLoEstablece : Bool) : ViaDeRectificacion :=
  if laNormaDelTributoLoEstablece then .autoliquidacionRectificativa else .procedimientoReglamentario

example : viaDeRectificacion true = .autoliquidacionRectificativa := by decide
example : viaDeRectificacion false = .procedimientoReglamentario := by decide

/-- [LGT 120.3] Establecido por la norma del tributo, la rectificación se hace por autoliquidación
rectificativa: el procedimiento reglamentario cede ante el «no obstante» del precepto. -/
theorem con_prevision_del_tributo_la_rectificativa_es_obligatoria
    (h : laNormaDelTributoLoEstablece = true) :
    viaDeRectificacion laNormaDelTributoLoEstablece = .autoliquidacionRectificativa := by
  unfold viaDeRectificacion
  rw [ite_eq_left h]

/-- [LGT 120.3] Sin previsión en la norma del tributo, la rectificación se insta por el procedimiento
que se regule reglamentariamente. -/
theorem sin_prevision_del_tributo_rige_el_procedimiento
    (h : laNormaDelTributoLoEstablece = false) :
    viaDeRectificacion laNormaDelTributoLoEstablece = .procedimientoReglamentario := by
  unfold viaDeRectificacion
  rw [ite_eq_right (by rw [h]; decide)]

/-- [LGT 120.3] [LGT 120.4] La autoliquidación rectificativa es la vía de rectificación exactamente
cuando la normativa propia del tributo lo establece. -/
theorem la_rectificativa_exige_prevision_en_la_norma (b : Bool) :
    (viaDeRectificacion b = .autoliquidacionRectificativa ↔ b = true) := by
  cases b <;> decide

/-- [LGT 120.4] La autoliquidación rectificativa se presenta en el modelo normalizado aprobado
conforme al art. 98.3. -/
def exigeModeloNormalizado : ViaDeRectificacion → Bool
  | .autoliquidacionRectificativa => true
  | .procedimientoReglamentario => false

/-- [LGT 120.4] Solo la autoliquidación rectificativa exige el modelo normalizado del art. 98.3. -/
theorem el_modelo_normalizado_solo_rige_para_la_rectificativa (v : ViaDeRectificacion) :
    (exigeModeloNormalizado v = true ↔ v = .autoliquidacionRectificativa) := by
  cases v <;> decide

/-- [LGT 120.4] Finalidades de la autoliquidación rectificativa. -/
inductive FinalidadDeLaRectificativa where
  /-- Rectificar la autoliquidación presentada antes. -/
  | rectificar
  /-- Completarla. -/
  | completar
  /-- Modificarla. -/
  | modificar
  deriving Repr, DecidableEq

/-- [LGT 120.4] Finalidades que el precepto asigna a la autoliquidación rectificativa. -/
def finalidadesDeLaRectificativa : List FinalidadDeLaRectificativa :=
  [.rectificar, .completar, .modificar]

/-- [LGT 120.4] La rectificativa sirve también para completar y modificar, no solo para rectificar.
El art. 122.2 subsiste para la autoliquidación complementaria: procede cuando de ella resulte un
importe a ingresar superior al de la autoliquidación anterior o una cantidad a devolver o a
compensar inferior a la anteriormente autoliquidada, y en los demás casos el propio art. 122.2
remite a los apartados 3 y 4 del art. 120, es decir, a la autoliquidación rectificativa del
art. 120.4.
Fuente: arts. 120.4 y 122.2, párrafo 1.º, LGT (texto consolidado BOE-A-2003-23186). -/
theorem la_rectificativa_cubre_completar_y_modificar :
    FinalidadDeLaRectificativa.completar ∈ finalidadesDeLaRectificativa ∧
      FinalidadDeLaRectificativa.modificar ∈ finalidadesDeLaRectificativa := by decide

/-- [LGT 120.3] Rectificación de una autoliquidación que origina una devolución derivada de la
normativa del tributo. -/
structure RectificacionConDevolucion where
  /-- El plazo para presentar la autoliquidación ya había concluido. -/
  plazoDePresentacionConcluido : Bool
  /-- Meses transcurridos desde la finalización del plazo para presentar la autoliquidación. -/
  mesesDesdeElFinDelPlazo : Nat
  /-- Meses transcurridos desde la presentación de la solicitud o de la autoliquidación
  rectificativa. -/
  mesesDesdeLaPresentacion : Nat
  deriving Repr, DecidableEq

/-- [LGT 120.3] El plazo de seis meses se cuenta desde la finalización del plazo para presentar la
autoliquidación o, si este hubiese concluido, desde la presentación de la solicitud de rectificación
o de la autoliquidación rectificativa. -/
def RectificacionConDevolucion.mesesComputables (r : RectificacionConDevolucion) : Nat :=
  if r.plazoDePresentacionConcluido then r.mesesDesdeLaPresentacion else r.mesesDesdeElFinDelPlazo

/-- [LGT 120.3] Transcurridos seis meses sin ordenarse el pago por causa imputable a la
Administración, se devenga el interés de demora del art. 26 sin necesidad de que el obligado lo
solicite. -/
def RectificacionConDevolucion.devengaInteresDeDemora (r : RectificacionConDevolucion) : Prop :=
  plazoMaximoDevolucionMeses < r.mesesComputables

instance (r : RectificacionConDevolucion) : Decidable r.devengaInteresDeDemora :=
  inferInstanceAs (Decidable (_ < _))

/-- [LGT 120.3] Con el plazo de presentación concluido, los meses se cuentan desde la solicitud de
rectificación o desde la autoliquidación rectificativa. -/
theorem rectificacion_cuenta_desde_la_presentacion (r : RectificacionConDevolucion)
    (h : r.plazoDePresentacionConcluido = true) :
    r.mesesComputables = r.mesesDesdeLaPresentacion := by
  unfold RectificacionConDevolucion.mesesComputables
  rw [ite_eq_left h]

/-- [LGT 120.3] Con el plazo de presentación aún abierto, los meses se cuentan desde su finalización. -/
theorem rectificacion_cuenta_desde_el_fin_del_plazo (r : RectificacionConDevolucion)
    (h : r.plazoDePresentacionConcluido = false) :
    r.mesesComputables = r.mesesDesdeElFinDelPlazo := by
  unfold RectificacionConDevolucion.mesesComputables
  rw [ite_eq_right (by rw [h]; decide)]

/-- [LGT 120.3] El interés de demora por la devolución de una rectificación no requiere solicitud del
obligado: se devenga por el mero transcurso de los seis meses. -/
theorem el_interes_por_rectificacion_no_se_solicita (r : RectificacionConDevolucion)
    (h : r.devengaInteresDeDemora) : plazoMaximoDevolucionMeses < r.mesesComputables := h

/-- [LGT 120.3, párrafo 4.º] Si la rectificación implica una minoración del importe a ingresar y no
origina cantidad a devolver, la obligación de pago se mantiene hasta el límite del importe resultante
de la rectificación. -/
def limiteDeLaObligacionDePago (previa rectificada : Centimos) : Centimos :=
  minCentimos previa rectificada

example : limiteDeLaObligacionDePago (euros 1000) (euros 800) = euros 800 := by decide
example : limiteDeLaObligacionDePago (euros 1000) (euros 1000) = euros 1000 := by decide

/-- [LGT 120.3, párrafo 4.º] La minoración no libera totalmente del pago: se debe el importe
rectificado, no el de la autoliquidación previa. -/
theorem la_minoracion_limita_la_obligacion (previa rectificada : Centimos)
    (h : rectificada ≤ previa) :
    limiteDeLaObligacionDePago previa rectificada = rectificada := by
  unfold limiteDeLaObligacionDePago
  by_cases hh : previa ≤ rectificada
  · rw [minCentimos, ite_eq_left hh]
    exact Nat.le_antisymm hh h
  · rw [minCentimos, ite_eq_right hh]

/-- [LGT 120.3, párrafo 4.º] La obligación de pago nunca alcanza a la autoliquidación previa cuando la
rectificación la minora. -/
theorem la_minoracion_no_deja_deuda_por_la_previa (previa rectificada : Centimos)
    (h : rectificada < previa) : limiteDeLaObligacionDePago previa rectificada < previa := by
  rw [la_minoracion_limita_la_obligacion previa rectificada (Nat.le_of_lt h)]
  exact h

/-- [LGT 120.3, párrafo 4.º] Se mantiene la obligación de pago cuando la rectificación minora el
importe a ingresar y no origina una cantidad a devolver. -/
def SeMantieneLaObligacionDePago (originaCantidadADevolver : Bool) (hayMinoracion : Bool) : Prop :=
  hayMinoracion = true ∧ originaCantidadADevolver = false

instance (originaCantidadADevolver hayMinoracion : Bool) :
    Decidable (SeMantieneLaObligacionDePago originaCantidadADevolver hayMinoracion) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : SeMantieneLaObligacionDePago false true := by decide
example : ¬ SeMantieneLaObligacionDePago true true := by decide
example : ¬ SeMantieneLaObligacionDePago false false := by decide

/-- [LGT 120.3, párrafo 4.º] Si la rectificación origina una cantidad a devolver, no hay obligación de
pago que mantener: la devolución sustituye al ingreso. -/
theorem con_devolucion_no_se_mantiene_la_obligacion (hayMinoracion : Bool) :
    ¬ SeMantieneLaObligacionDePago true hayMinoracion := by
  unfold SeMantieneLaObligacionDePago
  intro h
  exact absurd h.2 (by decide)

/-! ## Artículo 121. Comunicación de datos -/

/-- [LGT 121] Comunicación de datos: declaración presentada por el obligado para que la Administración
determine la cantidad que, en su caso, resulte a devolver. -/
structure ComunicacionDeDatos where
  /-- La cantidad a devolver la determina la Administración. -/
  determinaLaCantidadLaAdministracion : Bool
  /-- El obligado presenta además una solicitud de devolución separada. -/
  solicitudAdicional : Bool
  deriving Repr, DecidableEq

/-- [LGT 121] Se entenderá solicitada la devolución mediante la presentación de la comunicación de
datos. -/
def ComunicacionDeDatos.solicitaLaDevolucion (_ : ComunicacionDeDatos) : Bool := true

example : (ComunicacionDeDatos.solicitaLaDevolucion ⟨true, false⟩) = true := by decide

/-- [LGT 121] La comunicación de datos no necesita solicitud adicional: con ella se entiende
solicitada la devolución. -/
theorem la_comunicacion_de_datos_no_necesita_solicitud (c : ComunicacionDeDatos) :
    c.solicitaLaDevolucion = true := rfl

/-- [LGT 121] [LGT 124] La comunicación de datos inicia el procedimiento de devolución igual que la
solicitud. -/
theorem la_comunicacion_de_datos_es_via_de_devolucion :
    ComunicacionDeDatos.solicitaLaDevolucion ⟨true, false⟩ = true ∧
      (FormaIniciacion.comunicacionDeDatos ∈ formasDeInicio .devolucion) := by decide

/-! ## Artículo 122. Declaraciones, autoliquidaciones y comunicaciones complementarias o sustitutivas -/

/-- [LGT 122.1] Presentación de una autoliquidación, declaración o comunicación complementaria o
sustitutiva. -/
structure PresentacionPosterior where
  /-- Se presenta dentro del plazo establecido para su presentación. -/
  dentroDelPlazo : Bool
  /-- Ha prescrito el derecho de la Administración a determinar la deuda tributaria. -/
  prescritoElDerecho : Bool
  deriving Repr, DecidableEq

/-- [LGT 122.1] Cabe presentarla dentro del plazo o después, siempre que no haya prescrito el derecho
de la Administración para determinar la deuda tributaria. -/
def PresentacionPosterior.Admisible (p : PresentacionPosterior) : Prop :=
  p.prescritoElDerecho = false

instance (p : PresentacionPosterior) : Decidable p.Admisible :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 122.1] Presentada después del plazo y sin que haya prescrito el derecho, tiene carácter de
extemporánea. -/
def PresentacionPosterior.Extemporanea (p : PresentacionPosterior) : Prop :=
  p.dentroDelPlazo = false ∧ p.prescritoElDerecho = false

instance (p : PresentacionPosterior) : Decidable p.Extemporanea :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PresentacionPosterior.Admisible ⟨true, false⟩ := by decide
example : PresentacionPosterior.Extemporanea ⟨false, false⟩ := by decide
example : ¬ PresentacionPosterior.Admisible ⟨false, true⟩ := by decide
example : ¬ PresentacionPosterior.Extemporanea ⟨false, true⟩ := by decide

/-- [LGT 122.1] La presentación extemporánea es admisible: lo único que la impide es la prescripción
del derecho. -/
theorem la_presentacion_extemporanea_es_admisible (p : PresentacionPosterior)
    (h : p.Extemporanea) : p.Admisible := h.2

/-- [LGT 122.1] Prescrito el derecho de la Administración, no cabe presentar complementaria ni
sustitutiva. -/
theorem prescrito_no_cabe_presentacion (p : PresentacionPosterior)
    (h : p.prescritoElDerecho = true) : ¬ p.Admisible := by
  intro hp
  unfold PresentacionPosterior.Admisible at hp
  rw [h] at hp
  exact absurd hp (by decide)

/-- [LGT 122.2] La autoliquidación complementaria solo cabe cuando de ella resulta un importe a
ingresar superior o una cantidad a devolver o a compensar inferior a la anteriormente autoliquidada,
esto es, cuando el saldo de la nueva es mayor que el de la previa (positivo a ingresar, negativo a
devolver o a compensar). -/
def AdmiteComplementaria (previa nueva : Saldo) (c : Criterios := {}) : Prop :=
  previa < nueva ∨ (c.cantidadIgualAdmiteComplementaria = true ∧ nueva = previa)

instance (previa nueva : Saldo) (c : Criterios) : Decidable (AdmiteComplementaria previa nueva c) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : AdmiteComplementaria (eurosInt 1000) (eurosInt 1200) := by decide
example : AdmiteComplementaria (eurosInt (-1000)) (eurosInt (-800)) := by decide
example : ¬ AdmiteComplementaria (eurosInt 1000) (eurosInt 800) := by decide
example : ¬ AdmiteComplementaria (eurosInt (-800)) (eurosInt (-1000)) := by decide
example : ¬ AdmiteComplementaria (eurosInt 1000) (eurosInt 1000) := by decide

/-- [LGT 122.2] Con la lectura literal, igualar el saldo no es presentar una complementaria: «en los
demás casos» rige el art. 120.3 y 120.4. -/
theorem la_igualdad_no_es_complementaria (previa : Saldo) :
    ¬ AdmiteComplementaria previa previa := by
  unfold AdmiteComplementaria
  intro h
  rcases h with hlt | ⟨hc, _⟩
  · exact absurd hlt (Int.lt_irrefl previa)
  · exact absurd hc (by decide)

/-- [LGT 122.2] Con el criterio alternativo, la autoliquidación de igual saldo se admite como
complementaria. -/
theorem la_igualdad_es_complementaria_si_se_admite (previa : Saldo) :
    AdmiteComplementaria previa previa { cantidadIgualAdmiteComplementaria := true } := by
  unfold AdmiteComplementaria
  exact Or.inr ⟨rfl, rfl⟩

/-- [LGT 122.2] Una complementaria que no aumente el saldo no es admisible con la lectura literal: el
cauce es la rectificación del art. 120. -/
theorem sin_mas_saldo_no_hay_complementaria (previa nueva : Saldo) (h : ¬ previa < nueva) :
    ¬ AdmiteComplementaria previa nueva := by
  unfold AdmiteComplementaria
  intro hc
  rcases hc with hlt | ⟨hc, _⟩
  · exact h hlt
  · exact absurd hc (by decide)

/-- [LGT 122.2] La autoliquidación complementaria y la que minora el saldo son vías distintas: la
primera se admite y la segunda exige rectificación. -/
theorem complementaria_y_rectificativa_son_vias_distintas (previa : Saldo) (mas : Saldo)
    (h : previa < mas) :
    AdmiteComplementaria previa mas ∧ ¬ AdmiteComplementaria mas previa := by
  refine ⟨Or.inl h, ?_⟩
  apply sin_mas_saldo_no_hay_complementaria
  exact fun hlt => absurd (Int.lt_trans hlt h) (Int.lt_irrefl mas)

/-- [LGT 122.2, párrafo 2.º] Pérdida sobrevenida del derecho a una exención, deducción o incentivo
fiscal por incumplimiento de los requisitos a que estaba condicionado. -/
structure PerdidaDeBeneficioFiscal where
  /-- Se ha producido el incumplimiento de los requisitos. -/
  incumplimiento : Bool
  /-- Cuota o cantidad derivada del beneficio aplicado indebidamente en períodos anteriores. -/
  cuotaAplicadaIndebidamente : Centimos
  /-- Período impositivo en que se produjo el incumplimiento. -/
  periodoDelIncumplimiento : Nat
  deriving Repr, DecidableEq

/-- [LGT 122.2, párrafo 2.º] La cuota se incluye en la autoliquidación del período impositivo en que
se produjo el incumplimiento, junto con los intereses de demora, y no en una complementaria de los
períodos anteriores. -/
def PerdidaDeBeneficioFiscal.cuotaAIncluir (p : PerdidaDeBeneficioFiscal) : Centimos :=
  if p.incumplimiento then p.cuotaAplicadaIndebidamente else 0

example : PerdidaDeBeneficioFiscal.cuotaAIncluir
    { incumplimiento := true, cuotaAplicadaIndebidamente := euros 4000,
      periodoDelIncumplimiento := 2026 } = euros 4000 := by decide
example : PerdidaDeBeneficioFiscal.cuotaAIncluir
    { incumplimiento := false, cuotaAplicadaIndebidamente := euros 4000,
      periodoDelIncumplimiento := 2026 } = 0 := by decide

/-- [LGT 122.2, párrafo 2.º] Producido el incumplimiento, la cuota del beneficio aplicado
indebidamente se reintegra íntegra en la autoliquidación del período. -/
theorem la_cuota_se_reintegra_en_el_periodo_del_incumplimiento (p : PerdidaDeBeneficioFiscal)
    (h : p.incumplimiento = true) : p.cuotaAIncluir = p.cuotaAplicadaIndebidamente := by
  unfold PerdidaDeBeneficioFiscal.cuotaAIncluir
  rw [ite_eq_left h]

/-- [LGT 122.2, párrafo 2.º] Sin incumplimiento no hay cuota que incluir. -/
theorem sin_incumplimiento_no_hay_cuota (p : PerdidaDeBeneficioFiscal)
    (h : p.incumplimiento = false) : p.cuotaAIncluir = 0 := by
  unfold PerdidaDeBeneficioFiscal.cuotaAIncluir
  rw [ite_eq_right (by rw [h]; decide)]

/-- [LGT 122.2, párrafo 2.º] El período en que se declara la pérdida del beneficio no altera la cuota:
el importe depende solo del beneficio aplicado y de que haya incumplimiento. -/
theorem la_cuota_no_depende_del_periodo (p q : PerdidaDeBeneficioFiscal)
    (hi : p.incumplimiento = q.incumplimiento)
    (hc : p.cuotaAplicadaIndebidamente = q.cuotaAplicadaIndebidamente) :
    p.cuotaAIncluir = q.cuotaAIncluir := by
  unfold PerdidaDeBeneficioFiscal.cuotaAIncluir
  rw [hi, hc]

/-- [LGT 122.3] Modalidad de la declaración, autoliquidación o comunicación de datos posterior. -/
inductive ModalidadDeDeclaracion where
  /-- Complementaria: completa lo presentado antes. -/
  | complementaria
  /-- Sustitutiva: reemplaza lo presentado antes. -/
  | sustitutiva
  deriving Repr, DecidableEq

/-- [LGT 122.3] Efecto de la modalidad sobre lo presentado con anterioridad. -/
inductive EfectoSobreLoPresentado where
  /-- Lo completa. -/
  | completa
  /-- Lo reemplaza. -/
  | reemplaza
  deriving Repr, DecidableEq

/-- [LGT 122.3] El obligado debe hacer constar si se trata de una modalidad u otra. -/
def efectoDeLaModalidad : ModalidadDeDeclaracion → EfectoSobreLoPresentado
  | .complementaria => .completa
  | .sustitutiva => .reemplaza

/-- [LGT 122.3] Complementaria y sustitutiva no son lo mismo: completar no es reemplazar. -/
theorem las_dos_modalidades_son_distintas :
    efectoDeLaModalidad .complementaria ≠ efectoDeLaModalidad .sustitutiva := by decide

/-- [LGT 122.3] La declaración o comunicación sustitutiva reemplaza a la presentada antes, y la
complementaria la completa: el efecto de cada modalidad es exclusivo. -/
theorem la_modalidad_fija_el_efecto (m : ModalidadDeDeclaracion) :
    (efectoDeLaModalidad m = .reemplaza ↔ m = .sustitutiva) := by
  cases m <;> decide

/-! ## Artículo 124. Iniciación del procedimiento de devolución -/

/-- [LGT 124] Vías de iniciación del procedimiento de devolución, según lo que establezca la
normativa reguladora de cada tributo. -/
inductive InicioDevolucion where
  /-- Autoliquidación de la que resulta cantidad a devolver. -/
  | autoliquidacion
  /-- Solicitud de devolución. -/
  | solicitud
  /-- Comunicación de datos. -/
  | comunicacionDeDatos
  deriving Repr, DecidableEq

/-- [LGT 124] Catálogo de las tres vías de iniciación. -/
def viasDeDevolucion : List InicioDevolucion :=
  [.autoliquidacion, .solicitud, .comunicacionDeDatos]

/-- [LGT 124] El procedimiento de devolución se inicia por una de tres vías. -/
theorem las_vias_de_devolucion_son_tres : viasDeDevolucion.length = 3 := by decide

/-- [LGT 124] La cantidad a devolver resulta de la propia autoliquidación; en la solicitud y en la
comunicación de datos la determina la Administración. -/
def laCantidadResultaDelDocumento : InicioDevolucion → Bool
  | .autoliquidacion => true
  | .solicitud => false
  | .comunicacionDeDatos => false

/-- [LGT 124] [LGT 121] Solo en la autoliquidación resulta del documento presentado la cantidad a
devolver. -/
theorem solo_la_autoliquidacion_arroja_cantidad_a_devolver (v : InicioDevolucion) :
    (laCantidadResultaDelDocumento v = true ↔ v = .autoliquidacion) := by
  cases v <;> decide

/-- [LGT 126.1] La comunicación de datos solo inicia el procedimiento de devolución en el caso de
obligados tributarios que no tengan obligación de presentar autoliquidación. -/
def ProcedeComunicacionDeDatos (tieneObligacionDePresentarAutoliquidacion : Bool) : Prop :=
  tieneObligacionDePresentarAutoliquidacion = false

instance (tieneObligacionDePresentarAutoliquidacion : Bool) :
    Decidable (ProcedeComunicacionDeDatos tieneObligacionDePresentarAutoliquidacion) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeComunicacionDeDatos false := by decide
example : ¬ ProcedeComunicacionDeDatos true := by decide

/-- [LGT 126.1] El obligado que tiene que autoliquidar no puede iniciar la devolución por comunicación
de datos. -/
theorem el_obligado_a_autoliquidar_no_usa_la_comunicacion_de_datos
    (h : tieneObligacionDePresentarAutoliquidacion = true) :
    ¬ ProcedeComunicacionDeDatos tieneObligacionDePresentarAutoliquidacion := by
  unfold ProcedeComunicacionDeDatos
  rw [h]
  exact fun hc => absurd hc (by decide)

/-! ## Artículos 125 y 126. Devoluciones derivadas de autoliquidaciones, solicitudes y comunicaciones
de datos -/

/-- [LGT 125.2] Autoliquidación de la que resulta cantidad a devolver. -/
structure AutoliquidacionConDevolucion where
  /-- Se presentó fuera del plazo previsto para su presentación. -/
  extemporanea : Bool
  /-- Meses transcurridos desde la finalización del plazo para presentar la autoliquidación. -/
  mesesDesdeElFinDelPlazo : Nat
  /-- Meses transcurridos desde la presentación extemporánea. -/
  mesesDesdeLaPresentacion : Nat
  deriving Repr, DecidableEq

/-- [LGT 125.2] El plazo para efectuar la devolución se cuenta desde la finalización del plazo
previsto para presentar la autoliquidación y, si se presentó fuera de plazo, desde la presentación de
la autoliquidación extemporánea. -/
def AutoliquidacionConDevolucion.mesesComputables (a : AutoliquidacionConDevolucion) : Nat :=
  if a.extemporanea then a.mesesDesdeLaPresentacion else a.mesesDesdeElFinDelPlazo

/-- [LGT 125.1] [LGT 31.2] Devengo del interés de demora: transcurrido el plazo de seis meses sin que
se hubiera ordenado el pago por causa imputable a la Administración tributaria. -/
def AutoliquidacionConDevolucion.devengaInteresDeDemora
    (a : AutoliquidacionConDevolucion) : Prop :=
  plazoMaximoDevolucionMeses < a.mesesComputables

instance (a : AutoliquidacionConDevolucion) : Decidable a.devengaInteresDeDemora :=
  inferInstanceAs (Decidable (_ < _))

example : AutoliquidacionConDevolucion.devengaInteresDeDemora
    { extemporanea := false, mesesDesdeElFinDelPlazo := 7, mesesDesdeLaPresentacion := 0 } := by decide
example : ¬ AutoliquidacionConDevolucion.devengaInteresDeDemora
    { extemporanea := false, mesesDesdeElFinDelPlazo := 6, mesesDesdeLaPresentacion := 0 } := by decide
example : AutoliquidacionConDevolucion.devengaInteresDeDemora
    { extemporanea := true, mesesDesdeElFinDelPlazo := 0, mesesDesdeLaPresentacion := 7 } := by decide
example : ¬ AutoliquidacionConDevolucion.devengaInteresDeDemora
    { extemporanea := true, mesesDesdeElFinDelPlazo := 0, mesesDesdeLaPresentacion := 6 } := by decide

/-- [LGT 125.2] [LGT 31.2] El plazo de devolución de una autoliquidación es de seis meses. -/
theorem el_plazo_de_devolucion_es_de_seis_meses : plazoMaximoDevolucionMeses = 6 := rfl

/-- [LGT 125.2] Presentada la autoliquidación fuera de plazo, el cómputo se desplaza a la fecha de
presentación, sin que importen los meses contados desde el fin del plazo. -/
theorem la_presentacion_extemporanea_desplaza_el_computo (a : AutoliquidacionConDevolucion)
    (h : a.extemporanea = true) : a.mesesComputables = a.mesesDesdeLaPresentacion := by
  unfold AutoliquidacionConDevolucion.mesesComputables
  rw [ite_eq_left h]

/-- [LGT 125.2] Presentada en plazo, el cómputo arranca de la finalización del plazo para presentar la
autoliquidación. -/
theorem la_presentacion_en_plazo_cuenta_desde_el_fin_del_plazo (a : AutoliquidacionConDevolucion)
    (h : a.extemporanea = false) : a.mesesComputables = a.mesesDesdeElFinDelPlazo := by
  unfold AutoliquidacionConDevolucion.mesesComputables
  rw [ite_eq_right (by rw [h]; decide)]

/-- [LGT 125.2] La presentación extemporánea nunca adelanta el devengo del interés: el interesado no
puede beneficiarse de los meses anteriores a la presentación. -/
theorem la_extemporanea_no_adelanta_el_devengo (a : AutoliquidacionConDevolucion)
    (h : a.extemporanea = true) : a.devengaInteresDeDemora ↔ plazoMaximoDevolucionMeses < a.mesesDesdeLaPresentacion := by
  unfold AutoliquidacionConDevolucion.devengaInteresDeDemora
  rw [la_presentacion_extemporanea_desplaza_el_computo a h]

/-- [LGT 126.2] Devolución derivada de una solicitud o de una comunicación de datos. -/
structure SolicitudOComunicacion where
  /-- Se trata de una comunicación de datos y no de una solicitud. -/
  esComunicacionDeDatos : Bool
  /-- Meses transcurridos desde la presentación de la solicitud. -/
  mesesDesdeLaPresentacion : Nat
  /-- Meses transcurridos desde la finalización del plazo previsto para la comunicación de datos. -/
  mesesDesdeElFinDelPlazo : Nat
  deriving Repr, DecidableEq

/-- [LGT 126.2] El plazo para practicar la devolución se cuenta desde la presentación de la solicitud
o desde la finalización del plazo previsto para la presentación de la comunicación de datos. -/
def SolicitudOComunicacion.mesesComputables (s : SolicitudOComunicacion) : Nat :=
  if s.esComunicacionDeDatos then s.mesesDesdeElFinDelPlazo else s.mesesDesdeLaPresentacion

/-- [LGT 126.2] [LGT 31.2] Devengo del interés de demora en esta vía. -/
def SolicitudOComunicacion.devengaInteresDeDemora (s : SolicitudOComunicacion) : Prop :=
  plazoMaximoDevolucionMeses < s.mesesComputables

instance (s : SolicitudOComunicacion) : Decidable s.devengaInteresDeDemora :=
  inferInstanceAs (Decidable (_ < _))

example : SolicitudOComunicacion.devengaInteresDeDemora
    { esComunicacionDeDatos := false, mesesDesdeLaPresentacion := 8, mesesDesdeElFinDelPlazo := 0 } := by
  decide
example : ¬ SolicitudOComunicacion.devengaInteresDeDemora
    { esComunicacionDeDatos := false, mesesDesdeLaPresentacion := 6, mesesDesdeElFinDelPlazo := 9 } := by
  decide

/-- [LGT 126.2] En la comunicación de datos el cómputo arranca de la finalización del plazo de
presentación; en la solicitud, de la presentación. -/
theorem el_computo_depende_de_la_via (s : SolicitudOComunicacion) :
    s.mesesComputables =
      (if s.esComunicacionDeDatos then s.mesesDesdeElFinDelPlazo else s.mesesDesdeLaPresentacion) :=
  rfl

/-- [LGT 126.3] El procedimiento se regula por las normas propias de cada tributo. -/
def SolicitudOComunicacion.SeRigePorLasNormasDelTributo (_ : SolicitudOComunicacion) : Bool :=
  true

/-- [LGT 126.3] La regulación por la norma del tributo no admite excepción en esta vía. -/
theorem la_devolucion_por_solicitud_se_rige_por_la_norma_del_tributo (s : SolicitudOComunicacion) :
    s.SeRigePorLasNormasDelTributo = true := rfl

/-! ## Artículo 127. Terminación del procedimiento de devolución -/

/-- [LGT 127] Causas de terminación del procedimiento de devolución. -/
inductive TerminacionDevolucion where
  /-- Acuerdo en el que se reconoce la devolución solicitada. -/
  | acuerdoDeReconocimiento
  /-- Caducidad en los términos del art. 104.3. -/
  | caducidad
  /-- Inicio de un procedimiento de verificación de datos. -/
  | inicioDeVerificacionDeDatos
  /-- Inicio de un procedimiento de comprobación limitada. -/
  | inicioDeComprobacionLimitada
  /-- Inicio de un procedimiento de inspección. -/
  | inicioDeInspeccion
  deriving Repr, DecidableEq

/-- [LGT 127] Solo el acuerdo de reconocimiento estima la devolución solicitada. -/
def TerminacionDevolucion.reconoceLaDevolucion : TerminacionDevolucion → Bool
  | .acuerdoDeReconocimiento => true
  | _ => false

/-- [LGT 127] En todo caso se mantiene la obligación de satisfacer el interés de demora sobre la
devolución que finalmente se pueda practicar. -/
def TerminacionDevolucion.conservaElInteresDeDemora (_ : TerminacionDevolucion) : Bool := true

example : TerminacionDevolucion.reconoceLaDevolucion .acuerdoDeReconocimiento = true := by decide
example : TerminacionDevolucion.reconoceLaDevolucion .caducidad = false := by decide

/-- [LGT 127] El interés de demora subsiste cualquiera que sea la causa de terminación: también con
la caducidad y con el inicio de un procedimiento de comprobación. -/
theorem el_interes_subsiste_con_cualquier_causa (t : TerminacionDevolucion) :
    t.conservaElInteresDeDemora = true := rfl

/-- [LGT 127] La terminación por caducidad o por el inicio de otro procedimiento no reconoce la
devolución: la Administración no queda obligada por ese acuerdo. -/
theorem sin_acuerdo_no_hay_reconocimiento (t : TerminacionDevolucion)
    (h : t ≠ .acuerdoDeReconocimiento) : t.reconoceLaDevolucion = false := by
  cases t <;> first | rfl | (exact absurd rfl h)

/-- [LGT 127] El procedimiento tiene cinco salidas posibles, y solo una de ellas reconoce la
devolución solicitada. -/
theorem solo_una_de_las_cinco_salidas_reconoce_la_devolucion :
    ([TerminacionDevolucion.acuerdoDeReconocimiento, .caducidad, .inicioDeVerificacionDeDatos,
        .inicioDeComprobacionLimitada, .inicioDeInspeccion].filter
      TerminacionDevolucion.reconoceLaDevolucion) = [.acuerdoDeReconocimiento] := by
  decide

/-! ## Artículos 128 a 130. Procedimiento iniciado mediante declaración -/

/-- [LGT 128.1] Declaración con la que el obligado manifiesta la realización del hecho imponible y
comunica los datos necesarios para que la Administración cuantifique la obligación. -/
structure DeclaracionIniciadora where
  /-- Manifiesta la realización del hecho imponible. -/
  manifiestaElHechoImponible : Bool
  /-- Comunica los datos necesarios para cuantificar la obligación. -/
  comunicaLosDatos : Bool
  deriving Repr, DecidableEq

/-- [LGT 128.1] La declaración inicia el procedimiento cuando manifiesta el hecho imponible y comunica
los datos necesarios. -/
def DeclaracionIniciadora.IniciaElProcedimiento (d : DeclaracionIniciadora) : Prop :=
  d.manifiestaElHechoImponible = true ∧ d.comunicaLosDatos = true

instance (d : DeclaracionIniciadora) : Decidable d.IniciaElProcedimiento :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DeclaracionIniciadora.IniciaElProcedimiento ⟨true, true⟩ := by decide
example : ¬ DeclaracionIniciadora.IniciaElProcedimiento ⟨true, false⟩ := by decide
example : ¬ DeclaracionIniciadora.IniciaElProcedimiento ⟨false, true⟩ := by decide

/-- [LGT 128.1] La declaración solo inicia el procedimiento si comunica los datos: sin ellos la
Administración no puede practicar la liquidación provisional. -/
theorem sin_datos_no_hay_iniciacion (d : DeclaracionIniciadora)
    (h : d.comunicaLosDatos = false) : ¬ d.IniciaElProcedimiento := by
  intro hi
  unfold DeclaracionIniciadora.IniciaElProcedimiento at hi
  rw [h] at hi
  exact absurd hi.2 (by decide)

/-- [LGT 128.2] [LGT 130.b] Situación del procedimiento iniciado mediante declaración que terminó por
caducidad. -/
structure SituacionTrasCaducidad where
  /-- Terminó por caducidad. -/
  terminoPorCaducidad : Bool
  /-- Ha prescrito el derecho de la Administración a determinar la deuda tributaria. -/
  prescritoElDerecho : Bool
  deriving Repr, DecidableEq

/-- [LGT 128.2] Cabe iniciar de nuevo el procedimiento si terminó por caducidad y no ha prescrito el
derecho. -/
def SituacionTrasCaducidad.procedeReiniciar (s : SituacionTrasCaducidad) : Prop :=
  s.terminoPorCaducidad = true ∧ s.prescritoElDerecho = false

instance (s : SituacionTrasCaducidad) : Decidable s.procedeReiniciar :=
  inferInstanceAs (Decidable (_ ∧ _))

example : SituacionTrasCaducidad.procedeReiniciar
    { terminoPorCaducidad := true, prescritoElDerecho := false } := by decide
example : ¬ SituacionTrasCaducidad.procedeReiniciar
    { terminoPorCaducidad := true, prescritoElDerecho := true } := by decide
example : ¬ SituacionTrasCaducidad.procedeReiniciar
    { terminoPorCaducidad := false, prescritoElDerecho := false } := by decide

/-- [LGT 128.2] Caducado el procedimiento y no prescrito el derecho, la Administración puede iniciarlo
de nuevo para liquidar el tributo. -/
theorem la_caducidad_no_impide_reiniciar (s : SituacionTrasCaducidad)
    (h : s.terminoPorCaducidad = true) (hns : s.prescritoElDerecho = false) :
    s.procedeReiniciar := ⟨h, hns⟩

/-- [LGT 128.2] La prescripción del derecho impide la nueva iniciación aunque el procedimiento haya
caducado. -/
theorem la_prescripcion_impide_reiniciar (s : SituacionTrasCaducidad)
    (h : s.prescritoElDerecho = true) : ¬ s.procedeReiniciar := by
  intro hr
  unfold SituacionTrasCaducidad.procedeReiniciar at hr
  rw [h] at hr
  exact absurd hr.2 (by decide)

/-- [LGT 129.1] Tipo de declaración a efectos del cómputo del plazo de seis meses. -/
inductive TipoDeDeclaracion where
  /-- Presentada dentro del plazo. -/
  | enPlazo
  /-- Presentada fuera del plazo. -/
  | extemporanea
  deriving Repr, DecidableEq

/-- [LGT 129.1] [LGT 128.2] Inicio del procedimiento. -/
inductive InicioDelProcedimiento where
  /-- Por la declaración del obligado. -/
  | declaracionDelObligado
  /-- Por la comunicación de la Administración del art. 128.2. -/
  | comunicacionDeLaAdministracion
  deriving Repr, DecidableEq

/-- [LGT 129.1] Desde cuándo se cuenta el plazo de seis meses para notificar la liquidación. -/
inductive InicioDelComputo where
  /-- Desde el día siguiente a la finalización del plazo para presentar la declaración. -/
  | finDelPlazoParaDeclarar
  /-- Desde el día siguiente a la comunicación de la Administración del art. 128.2. -/
  | comunicacionDeLaAdministracion
  /-- Desde el día siguiente a la presentación de la declaración extemporánea. -/
  | presentacionDeLaDeclaracion
  deriving Repr, DecidableEq

/-- [LGT 129.1] El plazo se cuenta desde la finalización del plazo para presentar la declaración,
desde la comunicación de la Administración del art. 128.2 o, si la declaración es extemporánea, desde
su presentación. -/
def inicioDelComputo (t : TipoDeDeclaracion) (i : InicioDelProcedimiento) : InicioDelComputo :=
  match t with
  | .extemporanea => .presentacionDeLaDeclaracion
  | .enPlazo =>
      match i with
      | .declaracionDelObligado => .finDelPlazoParaDeclarar
      | .comunicacionDeLaAdministracion => .comunicacionDeLaAdministracion

example : inicioDelComputo .enPlazo .declaracionDelObligado = .finDelPlazoParaDeclarar := by decide
example : inicioDelComputo .enPlazo .comunicacionDeLaAdministracion = .comunicacionDeLaAdministracion :=
  by decide
example : inicioDelComputo .extemporanea .declaracionDelObligado = .presentacionDeLaDeclaracion :=
  by decide

/-- [LGT 129.1] La declaración extemporánea desplaza el inicio del cómputo a su presentación, sea cual
sea la forma de inicio del procedimiento. -/
theorem la_declaracion_extemporanea_desplaza_el_inicio (i : InicioDelProcedimiento) :
    inicioDelComputo .extemporanea i = .presentacionDeLaDeclaracion := by
  cases i <;> rfl

/-- [LGT 129.1] La declaración en plazo presentada por el obligado cuenta el plazo desde la
finalización del plazo para declarar, no desde la comunicación de la Administración. -/
theorem la_declaracion_en_plazo_cuenta_desde_el_fin_del_plazo :
    inicioDelComputo .enPlazo .declaracionDelObligado = .finDelPlazoParaDeclarar := rfl

/-- [LGT 129.1] La normativa de cada tributo puede señalar plazos diferentes para notificar la
liquidación; en su defecto rige el plazo máximo general de seis meses. -/
def plazoNotificacionLiquidacionMeses (plazoPropioDeLaNormaDelTributo : Option Nat) : Nat :=
  plazoPropioDeLaNormaDelTributo.getD plazoMaximoGeneralMeses

example : plazoNotificacionLiquidacionMeses none = 6 := by decide
example : plazoNotificacionLiquidacionMeses (some 4) = 4 := by decide

/-- [LGT 129.1] Sin plazo propio del tributo, el plazo para notificar la liquidación es de seis meses. -/
theorem sin_plazo_propio_rige_el_de_seis_meses : plazoNotificacionLiquidacionMeses none = 6 := rfl

/-- [LGT 129.1] El plazo propio del tributo desplaza al general. -/
theorem el_plazo_propio_desplaza_al_general (p : Nat) :
    plazoNotificacionLiquidacionMeses (some p) = p := rfl

/-- [LGT 129.1] Con el plazo propio del tributo, la liquidación notificada dentro de él está en plazo
aunque supere los seis meses. -/
example : NotificadoEnPlazo (plazoNotificacionLiquidacionMeses (some 12)) 9 := by decide
example : ¬ NotificadoEnPlazo (plazoNotificacionLiquidacionMeses none) 9 := by decide

/-- [LGT 129.2] Actuaciones de que puede servirse la Administración en este procedimiento. -/
inductive ActuacionDelProcedimiento where
  /-- Utilizar los datos consignados por el obligado en su declaración. -/
  | usarDatosDeLaDeclaracion
  /-- Utilizar cualquier otro dato que obre en su poder. -/
  | usarOtrosDatosEnSuPoder
  /-- Requerir al obligado para que aclare los datos consignados en su declaración. -/
  | requerirAclaracionDeLosDatosDeclarados
  /-- Requerir al obligado el justificante de los datos consignados en su declaración. -/
  | requerirJustificanteDeLosDatosDeclarados
  /-- Realizar actuaciones de comprobación de valores. -/
  | realizarComprobacionDeValores
  deriving Repr, DecidableEq

/-- [LGT 129.2] El requerimiento al obligado solo puede recaer sobre los datos consignados en su
propia declaración. -/
def procedeRequerirAlObligado : ActuacionDelProcedimiento → Bool
  | .requerirAclaracionDeLosDatosDeclarados => true
  | .requerirJustificanteDeLosDatosDeclarados => true
  | _ => false

/-- [LGT 129.2] De las cinco actuaciones, solo las dos de aclaración y justificación de lo declarado
son requerimientos al obligado. -/
theorem solo_se_requiere_sobre_lo_declarado :
    ([ActuacionDelProcedimiento.usarDatosDeLaDeclaracion, .usarOtrosDatosEnSuPoder,
        .requerirAclaracionDeLosDatosDeclarados, .requerirJustificanteDeLosDatosDeclarados,
        .realizarComprobacionDeValores].filter procedeRequerirAlObligado) =
      [.requerirAclaracionDeLosDatosDeclarados, .requerirJustificanteDeLosDatosDeclarados] := by
  decide

/-- [LGT 129.3] [LGT 132.4] [LGT 139.2.c] La liquidación provisional de estos procedimientos exige
motivación con referencia sucinta a los hechos y fundamentos de derecho. -/
def exigeMotivacionSucinta : ProcedimientoGestion → Bool
  | .medianteDeclaracion => true
  | .verificacionDeDatos => true
  | .comprobacionLimitada => true
  | _ => false

/-- [LGT 129.3] [LGT 132.4] [LGT 139.2.c] Los tres procedimientos que terminan con liquidación
provisional exigen motivación sucinta; los demás, no. -/
theorem las_liquidaciones_provisionales_exigen_motivacion :
    ([ProcedimientoGestion.medianteDeclaracion, .verificacionDeDatos, .comprobacionLimitada].all
        exigeMotivacionSucinta) ∧ exigeMotivacionSucinta .devolucion = false := by
  decide

/-- [LGT 129.3] Si los datos o valores tenidos en cuenta por la Administración no se corresponden con
los consignados por el obligado, debe hacerse mención expresa en la propuesta de liquidación, que se
notifica para que alegue lo que convenga a su derecho. -/
def ExigePropuestaDeLiquidacion (losDatosCoincidenConLosDeclarados : Bool) : Prop :=
  losDatosCoincidenConLosDeclarados = false

/-- [LGT 129.3] En otro caso la liquidación se notifica sin más trámite. -/
def SeNotificaSinMasTramite (losDatosCoincidenConLosDeclarados : Bool) : Prop :=
  losDatosCoincidenConLosDeclarados = true

instance (losDatosCoincidenConLosDeclarados : Bool) :
    Decidable (ExigePropuestaDeLiquidacion losDatosCoincidenConLosDeclarados) :=
  inferInstanceAs (Decidable (_ = _))

instance (losDatosCoincidenConLosDeclarados : Bool) :
    Decidable (SeNotificaSinMasTramite losDatosCoincidenConLosDeclarados) :=
  inferInstanceAs (Decidable (_ = _))

example : ExigePropuestaDeLiquidacion false := by decide
example : SeNotificaSinMasTramite true := by decide
example : ¬ ExigePropuestaDeLiquidacion true := by decide

/-- [LGT 129.3] Las dos salidas son excluyentes: o hay propuesta con alegaciones, o se notifica sin
más trámite. -/
theorem las_dos_salidas_son_excluyentes (b : Bool) :
    (ExigePropuestaDeLiquidacion b ↔ ¬ SeNotificaSinMasTramite b) := by
  unfold ExigePropuestaDeLiquidacion SeNotificaSinMasTramite
  cases b <;> decide

/-- [LGT 129.3] Usados datos distintos de los declarados, la liquidación exige propuesta previa: el
derecho de alegaciones no depende de la cuantía de la diferencia. -/
theorem con_datos_distintos_siempre_hay_propuesta (b : Bool) (h : b = false) :
    ExigePropuestaDeLiquidacion b := h

/-- [LGT 129.3] En las liquidaciones de este procedimiento no se exigen intereses de demora desde la
presentación de la declaración hasta la finalización del plazo para el pago en período voluntario. -/
def interesDeDemoraHastaElPagoVoluntario : Centimos := 0

/-- [LGT 129.3] [LGT 192] La ausencia de intereses no excluye la sanción que pueda proceder. -/
def ProcedeSancionDel192 (hayPresentacionExtemporanea : Bool) : Prop :=
  hayPresentacionExtemporanea = true

instance (hayPresentacionExtemporanea : Bool) :
    Decidable (ProcedeSancionDel192 hayPresentacionExtemporanea) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeSancionDel192 true := by decide
example : ¬ ProcedeSancionDel192 false := by decide

/-- [LGT 129.3] Sin intereses de demora hasta el fin del plazo voluntario, pero con sanción si la
presentación fue extemporánea: los dos efectos son independientes. -/
theorem sin_intereses_pero_con_sancion (hayPresentacionExtemporanea : Bool) :
    interesDeDemoraHastaElPagoVoluntario = 0 ∧
      (ProcedeSancionDel192 hayPresentacionExtemporanea ↔
        hayPresentacionExtemporanea = true) :=
  ⟨rfl, Iff.rfl⟩

/-- [LGT 130] Causas de terminación del procedimiento iniciado mediante declaración. -/
inductive TerminacionDeclaracion where
  /-- [LGT 130.a] Liquidación provisional practicada por la Administración tributaria. -/
  | liquidacionProvisional
  /-- Caducidad, transcurrido el plazo del art. 129.1 sin notificar la liquidación. -/
  | caducidad
  /-- Inicio de una comprobación limitada o de una inspección que incluya el objeto del procedimiento,
  en los tributos que se liquiden por las importaciones de bienes en la forma prevista por la
  legislación aduanera. -/
  | inicioDeComprobacionLimitadaOInspeccion
  deriving Repr, DecidableEq

/-- [LGT 130] Catálogo de las causas de terminación. -/
def causasDeTerminacionDelProcedimiento : List TerminacionDeclaracion :=
  [.liquidacionProvisional, .caducidad, .inicioDeComprobacionLimitadaOInspeccion]

/-- [LGT 130] El procedimiento tiene tres causas de terminación. -/
theorem las_causas_de_terminacion_son_tres : causasDeTerminacionDelProcedimiento.length = 3 := by
  decide

/-- [LGT 130.c] La terminación por el inicio de una comprobación limitada o de una inspección solo
está prevista para los tributos que se liquiden por las importaciones de bienes en la forma prevista
por la legislación aduanera.

Interpretación: la letra c) es una lista cerrada y no se extiende a los demás tributos.
Caso: en el IVA de una importación el inicio de una comprobación limitada termina el procedimiento;
en el IRPF, no.
Fuente: art. 130 LGT y la anotación del texto consolidado que añade la letra c) por el art. 13.11 de
la Ley 11/2021, de 9 de julio (`[Ref. BOE-A-2021-11473#ad-3]`). -/
def terminaPorInicioDeOtroProcedimiento (tributoLiquidadoPorImportaciones : Bool) : Prop :=
  tributoLiquidadoPorImportaciones = true

instance (tributoLiquidadoPorImportaciones : Bool) :
    Decidable (terminaPorInicioDeOtroProcedimiento tributoLiquidadoPorImportaciones) :=
  inferInstanceAs (Decidable (_ = _))

example : terminaPorInicioDeOtroProcedimiento true := by decide
example : ¬ terminaPorInicioDeOtroProcedimiento false := by decide

/-- [LGT 130.c] En los tributos que no se liquidan por importaciones, el inicio de una comprobación
limitada no es causa de terminación del procedimiento iniciado mediante declaración. -/
theorem en_los_demas_tributos_no_termina_por_otro_procedimiento
    (h : tributoLiquidadoPorImportaciones = false) :
    ¬ terminaPorInicioDeOtroProcedimiento tributoLiquidadoPorImportaciones := by
  unfold terminaPorInicioDeOtroProcedimiento
  rw [h]
  exact fun hc => absurd hc (by decide)

/-- [LGT 130.b] Transcurrido el plazo del art. 129.1 sin notificar la liquidación, el procedimiento
caduca y no puede terminar por liquidación provisional. -/
theorem la_caducidad_cierra_sin_liquidacion (plazo meses : Nat)
    (h : PlazoTranscurrido plazo meses) : ¬ NotificadoEnPlazo plazo meses :=
  transcurrido_el_plazo_no_hay_notificacion plazo meses h

/-! ## Artículo 131. Procedimiento de verificación de datos -/

/-- [LGT 131] Supuestos en que procede la verificación de datos. -/
structure SupuestosDeVerificacion where
  /-- [LGT 131.a] La declaración o autoliquidación adolece de defectos formales o incurre en errores
  aritméticos. -/
  defectosFormalesOErroresAritmeticos : Bool
  /-- [LGT 131.b] Los datos declarados no coinciden con los de otras declaraciones del mismo obligado
  o con los que obran en poder de la Administración tributaria. -/
  discrepanciaConOtrasDeclaraciones : Bool
  /-- [LGT 131.c] Se aprecia una aplicación indebida de la normativa que resulte patente de la propia
  declaración o de los justificantes aportados con ella. -/
  aplicacionIndebidaPatente : Bool
  /-- [LGT 131.d] Se requiere la aclaración o justificación de algún dato relativo a la declaración o
  autoliquidación presentada. -/
  aclaracionDeDatos : Bool
  /-- El dato cuya aclaración o justificación se requiere se refiere al desarrollo de actividades
  económicas. -/
  seRefiereAActividadesEconomicas : Bool
  deriving Repr, DecidableEq

/-- [LGT 131] La verificación de datos solo procede en uno de los cuatro supuestos tasados, y el de
la letra d) no alcanza a los datos que se refieran al desarrollo de actividades económicas. -/
def SupuestosDeVerificacion.procede (s : SupuestosDeVerificacion) : Prop :=
  s.defectosFormalesOErroresAritmeticos = true ∨
    s.discrepanciaConOtrasDeclaraciones = true ∨
      s.aplicacionIndebidaPatente = true ∨
        (s.aclaracionDeDatos = true ∧ s.seRefiereAActividadesEconomicas = false)

instance (s : SupuestosDeVerificacion) : Decidable s.procede :=
  inferInstanceAs (Decidable (_ ∨ _))

example : SupuestosDeVerificacion.procede
    { defectosFormalesOErroresAritmeticos := true, discrepanciaConOtrasDeclaraciones := false,
      aplicacionIndebidaPatente := false, aclaracionDeDatos := false,
      seRefiereAActividadesEconomicas := false } := by decide
example : SupuestosDeVerificacion.procede
    { defectosFormalesOErroresAritmeticos := false, discrepanciaConOtrasDeclaraciones := true,
      aplicacionIndebidaPatente := false, aclaracionDeDatos := false,
      seRefiereAActividadesEconomicas := false } := by decide
example : SupuestosDeVerificacion.procede
    { defectosFormalesOErroresAritmeticos := false, discrepanciaConOtrasDeclaraciones := false,
      aplicacionIndebidaPatente := true, aclaracionDeDatos := false,
      seRefiereAActividadesEconomicas := false } := by decide
example : SupuestosDeVerificacion.procede
    { defectosFormalesOErroresAritmeticos := false, discrepanciaConOtrasDeclaraciones := false,
      aplicacionIndebidaPatente := false, aclaracionDeDatos := true,
      seRefiereAActividadesEconomicas := false } := by decide
example : ¬ SupuestosDeVerificacion.procede
    { defectosFormalesOErroresAritmeticos := false, discrepanciaConOtrasDeclaraciones := false,
      aplicacionIndebidaPatente := false, aclaracionDeDatos := true,
      seRefiereAActividadesEconomicas := true } := by decide
example : ¬ SupuestosDeVerificacion.procede
    { defectosFormalesOErroresAritmeticos := false, discrepanciaConOtrasDeclaraciones := false,
      aplicacionIndebidaPatente := false, aclaracionDeDatos := false,
      seRefiereAActividadesEconomicas := true } := by decide

/-- [LGT 131] Sin ninguno de los cuatro supuestos no hay verificación de datos: el elenco es tasado. -/
theorem sin_supuesto_no_hay_verificacion (s : SupuestosDeVerificacion)
    (ha : s.defectosFormalesOErroresAritmeticos = false)
    (hb : s.discrepanciaConOtrasDeclaraciones = false)
    (hc : s.aplicacionIndebidaPatente = false) (hd : s.aclaracionDeDatos = false) :
    ¬ s.procede := by
  simp [SupuestosDeVerificacion.procede, ha, hb, hc, hd]

/-- [LGT 131.a] Los defectos formales o los errores aritméticos bastan por sí solos para verificar. -/
theorem los_defectos_formales_bastan (s : SupuestosDeVerificacion)
    (h : s.defectosFormalesOErroresAritmeticos = true) : s.procede := Or.inl h

/-- [LGT 131.d] Requerir la aclaración de un dato relativo al desarrollo de actividades económicas no
permite acudir a la verificación de datos si no concurre ningún otro supuesto. -/
theorem la_aclaracion_de_actividades_economicas_no_basta (s : SupuestosDeVerificacion)
    (ha : s.defectosFormalesOErroresAritmeticos = false)
    (hb : s.discrepanciaConOtrasDeclaraciones = false)
    (hc : s.aplicacionIndebidaPatente = false) (hd : s.aclaracionDeDatos = true)
    (he : s.seRefiereAActividadesEconomicas = true) : ¬ s.procede := by
  simp [SupuestosDeVerificacion.procede, ha, hb, hc, hd, he]

/-- [LGT 131.a] [LGT 131.d] Un defecto formal permite verificar aunque el dato se refiera a
actividades económicas: la exclusión de la letra d) no se contagia a los demás supuestos. -/
theorem el_defecto_formal_no_se_contagia_de_la_exclusion (s : SupuestosDeVerificacion)
    (h : s.defectosFormalesOErroresAritmeticos = true)
    (he : s.seRefiereAActividadesEconomicas = true) :
    s.procede ∧ s.seRefiereAActividadesEconomicas = true := ⟨Or.inl h, he⟩

/-- [LGT 132.1] Formas de iniciación del procedimiento de verificación de datos. -/
inductive InicioVerificacion where
  /-- Requerimiento para que el obligado aclare o justifique la discrepancia observada o los datos de
  su declaración o autoliquidación. -/
  | requerimiento
  /-- Notificación de la propuesta de liquidación, cuando la Administración cuenta con datos
  suficientes para formularla. -/
  | notificacionDeLaPropuesta
  deriving Repr, DecidableEq

/-- [LGT 132.3] En las dos formas de iniciación hay propuesta de liquidación antes de practicarla: o
se notifica como acto de iniciación o se comunica tras el requerimiento. -/
def hayPropuestaAntesDeLaLiquidacion (_ : InicioVerificacion) : Bool := true

instance (i : InicioVerificacion) : Decidable (hayPropuestaAntesDeLaLiquidacion i = true) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 132.3] Ninguna de las dos formas de iniciación permite liquidar sin propuesta previa. -/
theorem siempre_hay_propuesta_previa (i : InicioVerificacion) :
    hayPropuestaAntesDeLaLiquidacion i = true := rfl

/-- [LGT 132.1] La propuesta de liquidación es el acto de iniciación solo cuando la Administración
cuenta con datos suficientes para formularla. -/
def laPropuestaIniciaElProcedimiento : InicioVerificacion → Bool
  | .requerimiento => false
  | .notificacionDeLaPropuesta => true

/-- [LGT 132.1] La propuesta inicia el procedimiento exactamente en la vía de la notificación. -/
theorem la_propuesta_solo_inicia_en_la_via_de_la_notificacion (i : InicioVerificacion) :
    (laPropuestaIniciaElProcedimiento i = true ↔ i = .notificacionDeLaPropuesta) := by
  cases i <;> decide

/-- [LGT 132.2] Si el obligado manifiesta su disconformidad con los datos que obran en poder de la
Administración, se aplica el art. 108.4 (valoración de los documentos y datos). -/
def SeAplicaEl1084 (manifiestaDisconformidad : Bool) : Prop := manifiestaDisconformidad = true

instance (manifiestaDisconformidad : Bool) : Decidable (SeAplicaEl1084 manifiestaDisconformidad) :=
  inferInstanceAs (Decidable (_ = _))

example : SeAplicaEl1084 true := by decide
example : ¬ SeAplicaEl1084 false := by decide

/-- [LGT 132.2] La disconformidad del obligado traslada la valoración de los datos al art. 108.4. -/
theorem la_disconformidad_lleva_al_1084 (manifiestaDisconformidad : Bool)
    (h : SeAplicaEl1084 manifiestaDisconformidad) : manifiestaDisconformidad = true := h

/-- [LGT 133.1] Causas de terminación del procedimiento de verificación de datos. -/
inductive TerminacionVerificacion where
  /-- [LGT 133.1.a] Resolución en la que se indica que no procede practicar liquidación provisional o
  en la que se corrigen los defectos advertidos. -/
  | resolucionSinLiquidacion
  /-- Liquidación provisional motivada. -/
  | liquidacionProvisional
  /-- Subsanación, aclaración o justificación de la discrepancia o del dato requerido por el obligado.
  -/
  | subsanacion
  /-- Caducidad, transcurrido el plazo del art. 104 sin notificar liquidación provisional. -/
  | caducidad
  /-- [LGT 133.1.e] Inicio de un procedimiento de comprobación limitada o de inspección que incluya el
  objeto del procedimiento de verificación de datos. -/
  | inicioDeComprobacionLimitadaOInspeccion
  deriving Repr, DecidableEq

/-- [LGT 133.1] Catálogo de las causas de terminación. -/
def causasDeTerminacionDeLaVerificacion : List TerminacionVerificacion :=
  [.resolucionSinLiquidacion, .liquidacionProvisional, .subsanacion, .caducidad,
   .inicioDeComprobacionLimitadaOInspeccion]

/-- [LGT 133.1] El procedimiento de verificación de datos tiene cinco causas de terminación. -/
theorem las_causas_de_terminacion_de_la_verificacion_son_cinco :
    causasDeTerminacionDeLaVerificacion.length = 5 := by decide

/-- [LGT 133.1.b] Solo la terminación por liquidación provisional cuantifica la deuda. -/
def TerminacionVerificacion.hayLiquidacion : TerminacionVerificacion → Bool
  | .liquidacionProvisional => true
  | _ => false

/-- [LGT 133.1.c] La subsanación, aclaración o justificación del obligado cierra el procedimiento sin
liquidación provisional. -/
theorem la_subsanacion_cierra_sin_liquidacion :
    TerminacionVerificacion.subsanacion.hayLiquidacion = false := by decide

/-- [LGT 133.1.d] La caducidad también cierra sin liquidación provisional. -/
theorem la_caducidad_de_la_verificacion_cierra_sin_liquidacion :
    TerminacionVerificacion.caducidad.hayLiquidacion = false := by decide

/-- [LGT 133.2] La verificación de datos no impedirá la posterior comprobación del objeto de la misma. -/
def procedeComprobarTrasVerificacion (_ : TerminacionVerificacion) : Bool := true

instance (t : TerminacionVerificacion) : Decidable (procedeComprobarTrasVerificacion t = true) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 133.2] La verificación de datos no tiene efecto preclusivo, cualquiera que sea la causa por
la que terminó. -/
theorem la_verificacion_no_tiene_efecto_preclusivo (t : TerminacionVerificacion) :
    procedeComprobarTrasVerificacion t = true := rfl

/-! ## Artículo 134. Práctica de la comprobación de valores -/

/-- [LGT 134.1] [LGT 57.1] Medios de comprobación de valores. -/
inductive MedioDeComprobacionDeValores where
  /-- [LGT 57.1.a] Capitalización o imputación de rendimientos al porcentaje que la ley de cada
  tributo señale. -/
  | capitalizacion
  /-- [LGT 57.1.b] Estimación por referencia a los valores que figuren en los registros oficiales de
  carácter fiscal. -/
  | estimacionPorReferencia
  /-- [LGT 57.1.c] Precios medios en el mercado. -/
  | preciosMediosEnElMercado
  /-- [LGT 57.1.d] Cotizaciones en mercados nacionales y extranjeros. -/
  | cotizacionesEnMercados
  /-- [LGT 57.1.e] Dictamen de peritos de la Administración. -/
  | dictamenDePeritosDeLaAdministracion
  /-- [LGT 57.1.f] Valor asignado a los bienes en las pólizas de contratos de seguros. -/
  | valorDePolizasDeSeguros
  /-- [LGT 57.1.g] Valor asignado para la tasación de las fincas hipotecadas. -/
  | valorDeFincasHipotecadas
  /-- [LGT 57.1.h] Precio o valor declarado en otras transmisiones del mismo bien. -/
  | precioDeOtrasTransmisiones
  /-- [LGT 57.1.i] Cualquier otro medio que se determine en la ley propia de cada tributo. -/
  | otroMedioDeLaLeyDelTributo
  deriving Repr, DecidableEq

/-- [LGT 134.1] [LGT 57.1] Catálogo de los medios de comprobación de valores. -/
def mediosDeComprobacionDeValores : List MedioDeComprobacionDeValores :=
  [.capitalizacion, .estimacionPorReferencia, .preciosMediosEnElMercado, .cotizacionesEnMercados,
   .dictamenDePeritosDeLaAdministracion, .valorDePolizasDeSeguros, .valorDeFincasHipotecadas,
   .precioDeOtrasTransmisiones, .otroMedioDeLaLeyDelTributo]

/-- [LGT 57.1] Los medios de comprobación de valores son nueve, de la letra a) a la i). -/
theorem los_medios_de_comprobacion_son_nueve : mediosDeComprobacionDeValores.length = 9 := by decide

/-- [LGT 57.1.e] [LGT 135.2] Solo el dictamen de peritos de la Administración es una valoración hecha
por peritos suyos. -/
def esDictamenDePeritosDeLaAdministracion : MedioDeComprobacionDeValores → Bool
  | .dictamenDePeritosDeLaAdministracion => true
  | _ => false

/-- [LGT 57.1.e] [LGT 135.2] De los nueve medios, solo uno exime de la valoración por perito de la
Administración en la tasación pericial contradictoria. -/
theorem solo_el_dictamen_de_peritos_es_valoracion_pericial :
    (mediosDeComprobacionDeValores.filter esDictamenDePeritosDeLaAdministracion) =
      [.dictamenDePeritosDeLaAdministracion] := by decide

/-- [LGT 134.1] No procede la comprobación de valores cuando el obligado declaró utilizando los
valores publicados por la propia Administración actuante en aplicación de alguno de los medios del
art. 57. -/
def ProcedeComprobarElValor (declaroConValoresPublicados : Bool) : Prop :=
  declaroConValoresPublicados = false

instance (declaroConValoresPublicados : Bool) :
    Decidable (ProcedeComprobarElValor declaroConValoresPublicados) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeComprobarElValor false := by decide
example : ¬ ProcedeComprobarElValor true := by decide

/-- [LGT 134.1] Declarado el valor con los publicados por la Administración, no hay comprobación de
valores. -/
theorem declarar_con_valores_publicados_impide_la_comprobacion
    (h : declaroConValoresPublicados = true) :
    ¬ ProcedeComprobarElValor declaroConValoresPublicados := by
  unfold ProcedeComprobarElValor
  rw [h]
  exact fun hc => absurd hc (by decide)

/-- [LGT 134.1] Formas de iniciación del procedimiento de comprobación de valores. -/
inductive InicioComprobacionDeValores where
  /-- Comunicación de la Administración actuante. -/
  | comunicacionDeLaAdministracion
  /-- Notificación conjunta de las propuestas de liquidación y valoración, cuando se cuenta con datos
  suficientes. -/
  | notificacionConjuntaDeLasPropuestas
  deriving Repr, DecidableEq

/-- [LGT 134.1] [LGT 134.2] Las dos formas de iniciación son actos de la Administración: no hay
iniciación a instancia del obligado. -/
theorem la_comprobacion_de_valores_no_se_inicia_a_instancia_del_obligado :
    FormaIniciacion.autoliquidacion ∉ formasDeInicio .comprobacionDeValores ∧
      FormaIniciacion.solicitudDelObligado ∉ formasDeInicio .comprobacionDeValores := by decide

/-- [LGT 134.1] El plazo máximo para notificar la valoración y, en su caso, la liquidación es el del
art. 104. -/
def plazoDeLaComprobacionDeValoresMeses : Nat := plazoMaximoGeneralMeses

/-- [LGT 134.1] La comprobación de valores se notifica en el plazo máximo general de seis meses. -/
theorem la_comprobacion_de_valores_tiene_seis_meses : plazoDeLaComprobacionDeValoresMeses = 6 := rfl

/-- [LGT 134.3] Si el valor determinado por la Administración es distinto del declarado, debe
comunicarse la propuesta de valoración debidamente motivada, con expresión de los medios y criterios
empleados. -/
def ExigePropuestaDeValoracion (elValorComprobadoEsDistintoDelDeclarado : Bool) : Prop :=
  elValorComprobadoEsDistintoDelDeclarado = true

instance (elValorComprobadoEsDistintoDelDeclarado : Bool) :
    Decidable (ExigePropuestaDeValoracion elValorComprobadoEsDistintoDelDeclarado) :=
  inferInstanceAs (Decidable (_ = _))

example : ExigePropuestaDeValoracion true := by decide
example : ¬ ExigePropuestaDeValoracion false := by decide

/-- [LGT 134.3] Con valor distinto del declarado hay propuesta de valoración motivada; sin diferencia,
no hay nada que motivar. -/
theorem con_valor_distinto_hay_propuesta_de_valoracion
    (elValorComprobadoEsDistintoDelDeclarado : Bool)
    (h : elValorComprobadoEsDistintoDelDeclarado = true) :
    ExigePropuestaDeValoracion elValorComprobadoEsDistintoDelDeclarado := h

/-- [LGT 134.3] Frente a la valoración no cabe recurso ni reclamación independiente. -/
def CabeRecursoIndependienteContraLaValoracion (_ : Bool) : Bool := false

/-- [LGT 134.3] Vías del obligado frente a la valoración. -/
inductive ViaFrenteALaValoracion where
  /-- Promover la tasación pericial contradictoria. -/
  | tasacionPericialContradictoria
  /-- Plantear la cuestión con ocasión del recurso o reclamación contra el acto de regularización. -/
  | plantearlaConOcasionDelRecurso
  deriving Repr, DecidableEq

/-- [LGT 134.3] Vías admitidas frente a la valoración. -/
def viasFrenteALaValoracion : List ViaFrenteALaValoracion :=
  [.tasacionPericialContradictoria, .plantearlaConOcasionDelRecurso]

/-- [LGT 134.3] No cabe recurso independiente contra la valoración, pero sí las dos vías indicadas. -/
theorem no_cabe_recurso_independiente_pero_si_dos_vias :
    CabeRecursoIndependienteContraLaValoracion true = false ∧
      viasFrenteALaValoracion.length = 2 := by decide

/-- [LGT 134.4] [LGT 134.5] Valor aplicable a los demás obligados tributarios cuando la ley dispone
que el valor comprobado produzca efectos respecto de ellos: el comprobado y, si de la impugnación o de
la tasación promovida por un obligado resultó otro, ese otro. -/
def valorAplicableALosDemasObligados (comprobado : Centimos)
    (resultadoDeLaImpugnacionODeLaTasacion : Option Centimos) : Centimos :=
  resultadoDeLaImpugnacionODeLaTasacion.getD comprobado

/-- [LGT 134.5] El valor obtenido en la impugnación o en la tasación de un obligado se aplica a los
restantes obligados. -/
theorem el_valor_de_la_tasacion_se_aplica_a_los_demas (c v : Centimos) :
    valorAplicableALosDemasObligados c (some v) = v := rfl

/-- [LGT 134.4] Sin impugnación ni tasación, rige el valor comprobado inicialmente. -/
theorem sin_impugnacion_rige_el_valor_comprobado (c : Centimos) :
    valorAplicableALosDemasObligados c none = c := rfl

/-- [LGT 134.5] Si de la tasación resulta un valor distinto, la vinculación de los demás obligados se
desplaza a ese valor y no al comprobado. -/
theorem el_valor_distinto_desplaza_al_comprobado (c v w : Centimos) (h : v ≠ w) :
    valorAplicableALosDemasObligados c (some w) = w ∧
      valorAplicableALosDemasObligados c (some w) ≠ v := by
  refine ⟨rfl, ?_⟩
  rw [el_valor_de_la_tasacion_se_aplica_a_los_demas]
  exact Ne.symm h

/-! ## Artículo 135. Tasación pericial contradictoria -/

/-- [LGT 135.1] Solicitud de tasación pericial contradictoria. -/
structure SolicitudDeTasacion where
  /-- Se promueve dentro del plazo del primer recurso o reclamación que proceda contra la liquidación
  efectuada de acuerdo con los valores comprobados. -/
  dentroDelPlazoDelPrimerRecurso : Bool
  /-- La normativa del tributo prevé promoverla contra el acto de comprobación de valores notificado. -/
  contraElActoDeComprobacionNotificado : Bool
  /-- El interesado se reserva el derecho al denunciar la omisión de datos y motivos en un recurso de
  reposición o en una reclamación económico-administrativa. -/
  reservaDelDerecho : Bool
  /-- El acuerdo que resuelve el recurso o la reclamación es firme en vía administrativa. -/
  firmeEnViaAdministrativa : Bool
  deriving Repr, DecidableEq

/-- [LGT 135.1] La tasación se promueve dentro del plazo del primer recurso o reclamación que proceda
contra la liquidación o, cuando la normativa lo prevé, contra el acto de comprobación de valores
notificado. -/
def SolicitudDeTasacion.Procede (s : SolicitudDeTasacion) : Prop :=
  s.dentroDelPlazoDelPrimerRecurso = true

instance (s : SolicitudDeTasacion) : Decidable s.Procede :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 135.1] La solicitud de tasación o la reserva del derecho suspenden la ejecución de la
liquidación y el plazo para interponer recurso o reclamación. -/
def SolicitudDeTasacion.suspendeLaEjecucion (_ : SolicitudDeTasacion) : Bool := true

/-- [LGT 135.1] La solicitud suspende además el plazo para iniciar el procedimiento sancionador o su
terminación. -/
def SolicitudDeTasacion.suspendeElProcedimientoSancionador (_ : SolicitudDeTasacion) : Bool := true

example : SolicitudDeTasacion.Procede
    { dentroDelPlazoDelPrimerRecurso := true, contraElActoDeComprobacionNotificado := false,
      reservaDelDerecho := false, firmeEnViaAdministrativa := false } := by decide
example : ¬ SolicitudDeTasacion.Procede
    { dentroDelPlazoDelPrimerRecurso := false, contraElActoDeComprobacionNotificado := true,
      reservaDelDerecho := true, firmeEnViaAdministrativa := true } := by decide

/-- [LGT 135.1] Promovida fuera del plazo del primer recurso o reclamación, la tasación no procede. -/
theorem fuera_del_plazo_no_hay_tasacion (s : SolicitudDeTasacion)
    (h : s.dentroDelPlazoDelPrimerRecurso = false) : ¬ s.Procede := by
  intro hp
  unfold SolicitudDeTasacion.Procede at hp
  rw [h] at hp
  exact absurd hp (by decide)

/-- [LGT 135.1] La solicitud suspende la ejecución de la liquidación y el plazo del procedimiento
sancionador: los dos efectos son simultáneos. -/
theorem la_solicitud_suspende_ejecucion_y_sancion (s : SolicitudDeTasacion) :
    s.suspendeLaEjecucion = true ∧ s.suspendeElProcedimientoSancionador = true := ⟨rfl, rfl⟩

/-- [LGT 135.1] La suspensión no depende del motivo de la solicitud. -/
theorem la_suspension_no_depende_del_motivo (s1 s2 : SolicitudDeTasacion) :
    s1.suspendeLaEjecucion = s2.suspendeLaEjecucion := rfl

/-- [LGT 135.2] Umbral en euros de la diferencia entre el perito de la Administración y el del
obligado: 120.000 euros. -/
def umbralEnEurosDelPeritoDelObligado : Centimos := euros 120000

/-- [LGT 135.2] Umbral porcentual de esa diferencia sobre la tasación del perito del obligado: el 10
por ciento, en puntos básicos. -/
def umbralPorcentualDelPeritoDelObligado : PuntosBasicos := 1000

/-- [LGT 135.2] Será necesaria la valoración de un perito de la Administración cuando la cuantificación
del valor comprobado no se haya realizado mediante dictamen de peritos de aquélla. -/
def RequierePeritoDeLaAdministracion (seCuantificoPorDictamenDePeritos : Bool) : Prop :=
  seCuantificoPorDictamenDePeritos = false

instance (seCuantificoPorDictamenDePeritos : Bool) :
    Decidable (RequierePeritoDeLaAdministracion seCuantificoPorDictamenDePeritos) :=
  inferInstanceAs (Decidable (_ = _))

example : RequierePeritoDeLaAdministracion false := by decide
example : ¬ RequierePeritoDeLaAdministracion true := by decide

/-- [LGT 135.2] Valorado el bien por dictamen de peritos de la Administración, no hace falta otra
valoración pericial suya. -/
theorem con_dictamen_de_peritos_no_hace_falta_perito (h : seCuantificoPorDictamenDePeritos = true) :
    ¬ RequierePeritoDeLaAdministracion seCuantificoPorDictamenDePeritos := by
  unfold RequierePeritoDeLaAdministracion
  rw [h]
  exact fun hc => absurd hc (by decide)

/-- [LGT 135.2] La tasación del perito del obligado sirve de base para la liquidación cuando la
diferencia con el valor del perito de la Administración, considerada en valores absolutos, es igual o
inferior a 120.000 euros y al 10 por ciento de dicha tasación. -/
def PrevaleceElPeritoDelObligado (valorAdministracion valorObligado : Centimos) : Prop :=
  diferenciaEnValorAbsoluto valorAdministracion valorObligado ≤ umbralEnEurosDelPeritoDelObligado ∧
    diferenciaEnValorAbsoluto valorAdministracion valorObligado ≤
      aplicarPB valorObligado umbralPorcentualDelPeritoDelObligado

instance (valorAdministracion valorObligado : Centimos) :
    Decidable (PrevaleceElPeritoDelObligado valorAdministracion valorObligado) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 135.2] Si la diferencia es superior, deberá designarse un perito tercero. -/
def ProcedeTercerPerito (valorAdministracion valorObligado : Centimos)
    (c : Criterios := {}) : Prop :=
  if c.tercerPeritoSiSuperaAmbosUmbrales then
    (umbralEnEurosDelPeritoDelObligado < diferenciaEnValorAbsoluto valorAdministracion valorObligado ∧
      aplicarPB valorObligado umbralPorcentualDelPeritoDelObligado <
        diferenciaEnValorAbsoluto valorAdministracion valorObligado)
  else ¬ PrevaleceElPeritoDelObligado valorAdministracion valorObligado

instance (valorAdministracion valorObligado : Centimos) (c : Criterios) :
    Decidable (ProcedeTercerPerito valorAdministracion valorObligado c) := by
  unfold ProcedeTercerPerito
  split <;> infer_instance

example : PrevaleceElPeritoDelObligado (euros 1050000) (euros 1000000) := by decide
example : ¬ PrevaleceElPeritoDelObligado (euros 500000) (euros 400000) := by decide
example : ¬ PrevaleceElPeritoDelObligado (euros 400000) (euros 200000) := by decide

example : ¬ ProcedeTercerPerito (euros 1050000) (euros 1000000) := by decide
example : ProcedeTercerPerito (euros 500000) (euros 400000) := by decide
example : ProcedeTercerPerito (euros 400000) (euros 200000) := by decide
example : ¬ ProcedeTercerPerito (euros 500000) (euros 400000)
    { tercerPeritoSiSuperaAmbosUmbrales := true } := by decide
example : ProcedeTercerPerito (euros 2150000) (euros 2000000) := by decide
example : ¬ ProcedeTercerPerito (euros 2150000) (euros 2000000)
    { tercerPeritoSiSuperaAmbosUmbrales := true } := by decide

/-- [LGT 135.2] El umbral porcentual se mide sobre la tasación del perito del obligado: la misma
diferencia de 100.000 euros hace prevalecer al perito del obligado sobre una tasación de diez
millones y no sobre una de quinientos mil. -/
theorem el_umbral_porcentual_se_mide_sobre_la_tasacion_del_obligado :
    PrevaleceElPeritoDelObligado (euros 9900000) (euros 10000000) ∧
      ¬ PrevaleceElPeritoDelObligado (euros 600000) (euros 500000) := by decide

/-- [LGT 135.2] Superado uno de los dos umbrales y respetado el otro, la lectura literal designa
perito tercero y la alternativa hace prevalecer al perito del obligado. -/
theorem la_regla_del_tercer_perito_depende_del_criterio :
    ProcedeTercerPerito (euros 500000) (euros 400000) ∧
      ¬ ProcedeTercerPerito (euros 500000) (euros 400000)
        { tercerPeritoSiSuperaAmbosUmbrales := true } := by
  decide

/-- [LGT 135.2] Superados los dos umbrales, hay perito tercero con cualquiera de las dos lecturas. -/
theorem superados_los_dos_umbrales_siempre_hay_tercer_perito (a b : Centimos) (c : Criterios)
    (h1 : umbralEnEurosDelPeritoDelObligado < diferenciaEnValorAbsoluto a b)
    (h2 : aplicarPB b umbralPorcentualDelPeritoDelObligado < diferenciaEnValorAbsoluto a b) :
    ProcedeTercerPerito a b c := by
  unfold ProcedeTercerPerito
  by_cases hc : c.tercerPeritoSiSuperaAmbosUmbrales = true
  · rw [ite_eq_left hc]
    exact ⟨h1, h2⟩
  · rw [ite_eq_right hc]
    intro hp
    exact absurd hp.1 (Nat.not_le.mpr h1)

/-- [LGT 135.2] Respetados los dos umbrales, prevalece la tasación del perito del obligado y no hay
perito tercero. -/
theorem con_los_dos_umbrales_respetados_no_hay_tercer_perito (a b : Centimos)
    (h : PrevaleceElPeritoDelObligado a b) : ¬ ProcedeTercerPerito a b := by
  unfold ProcedeTercerPerito
  rw [ite_eq_right (by decide)]
  exact fun hp => hp h

/-- [LGT 135.2] Con la lectura literal basta superar el umbral en euros para designar perito tercero,
aunque la diferencia porcentual sea pequeña. -/
theorem superar_el_umbral_en_euros_obliga_al_tercer_perito (a b : Centimos)
    (h : umbralEnEurosDelPeritoDelObligado < diferenciaEnValorAbsoluto a b) :
    ProcedeTercerPerito a b := by
  unfold ProcedeTercerPerito
  rw [ite_eq_right (by decide)]
  intro hp
  exact absurd hp.1 (Nat.not_le.mpr h)

/-- [LGT 135.2] Con la lectura literal basta superar el umbral porcentual para designar perito
tercero, aunque la diferencia en euros sea pequeña. -/
theorem superar_el_umbral_porcentual_obliga_al_tercer_perito (a b : Centimos)
    (h : aplicarPB b umbralPorcentualDelPeritoDelObligado < diferenciaEnValorAbsoluto a b) :
    ProcedeTercerPerito a b := by
  unfold ProcedeTercerPerito
  rw [ite_eq_right (by decide)]
  intro hp
  exact absurd hp.2 (Nat.not_le.mpr h)

/-- [LGT 135.3] El perito tercero se designa por sorteo público entre las listas de colegiados que
cada Administración solicita en el mes de enero. -/
def mesDeSolicitudDeLasListasDePeritos : Nat := 1

/-- [LGT 135.3] Quién abona los gastos del tercer perito y los honorarios de los peritos. -/
inductive QuienAbonaLosGastos where
  /-- El obligado tributario. -/
  | elObligadoTributario
  /-- La Administración tributaria. -/
  | laAdministracion
  deriving Repr, DecidableEq

/-- [LGT 135.3] Umbral de la diferencia con el valor declarado que decide quién abona los gastos del
tercer perito: el 20 por ciento del valor declarado, en puntos básicos. -/
def umbralDeLosGastosDelTercerPerito : PuntosBasicos := 2000

/-- [LGT 135.3] Los honorarios del perito del obligado los satisface éste. -/
def abonaLosHonorariosDeSuPerito (_ : Centimos) : QuienAbonaLosGastos :=
  .elObligadoTributario

/-- [LGT 135.3] Los gastos del tercer perito los abona el obligado si la diferencia entre la tasación
del tercero y el valor declarado, en valores absolutos, supera el 20 por ciento del valor declarado;
en caso contrario corren a cargo de la Administración. -/
def abonaLosGastosDelTercerPerito (valorDeclarado tasacionDelTercero : Centimos) :
    QuienAbonaLosGastos :=
  if aplicarPB valorDeclarado umbralDeLosGastosDelTercerPerito <
      diferenciaEnValorAbsoluto valorDeclarado tasacionDelTercero then
    .elObligadoTributario
  else .laAdministracion

example : abonaLosGastosDelTercerPerito (euros 100000) (euros 130000) = .elObligadoTributario :=
  by decide
example : abonaLosGastosDelTercerPerito (euros 100000) (euros 115000) = .laAdministracion := by decide
example : abonaLosGastosDelTercerPerito (euros 100000) (euros 100000) = .laAdministracion := by decide

/-- [LGT 135.3] En el umbral exacto del 20 por ciento los gastos corren a cargo de la Administración:
el precepto exige que la diferencia lo «supere». -/
theorem en_el_umbral_exacto_paga_la_administracion :
    abonaLosGastosDelTercerPerito (euros 100000) (euros 120000) = .laAdministracion := by decide

/-- [LGT 135.3] Superado el 20 por ciento del valor declarado, los gastos del tercer perito son del
obligado. -/
theorem por_encima_del_veinte_por_ciento_paga_el_obligado (valorDeclarado tasacion : Centimos)
    (h : aplicarPB valorDeclarado umbralDeLosGastosDelTercerPerito <
      diferenciaEnValorAbsoluto valorDeclarado tasacion) :
    abonaLosGastosDelTercerPerito valorDeclarado tasacion = .elObligadoTributario := by
  unfold abonaLosGastosDelTercerPerito
  rw [ite_eq_left h]

/-- [LGT 135.3] La tasación del tercero no decide por sí sola quién paga: lo que decide es la
diferencia con el valor declarado. -/
theorem la_tasacion_igual_al_valor_declarado_no_cuesta_al_obligado (valorDeclarado : Centimos) :
    abonaLosGastosDelTercerPerito valorDeclarado valorDeclarado = .laAdministracion := by
  have hcero : diferenciaEnValorAbsoluto valorDeclarado valorDeclarado = 0 :=
    (diferenciaEnValorAbsoluto_eq_cero valorDeclarado valorDeclarado).mpr rfl
  unfold abonaLosGastosDelTercerPerito
  rw [hcero]
  exact ite_eq_right (fun hd => absurd hd (Nat.not_lt_zero _))

/-- [LGT 135.3] Plazo para hacer la provisión de honorarios del tercer perito mediante depósito: 10
días. -/
def diasParaElDeposito : Nat := 10

/-- [LGT 135.3] Plazo para justificar el pago de los honorarios a cargo del obligado una vez entregada
la valoración: 15 días. -/
def diasParaJustificarElPago : Nat := 15

/-- [LGT 135.3] La falta de depósito del obligado hace que se acepte la valoración del perito de la
Administración; la de la Administración, la del perito del obligado. «Cualquiera que fuera la
diferencia entre ambas valoraciones.» -/
def valorAceptadoPorFaltaDeDeposito (faltaElObligado faltaLaAdministracion : Bool)
    (valorObligado valorAdministracion : Centimos) : Option Centimos :=
  if faltaElObligado then some valorAdministracion
  else if faltaLaAdministracion then some valorObligado
  else none

example : valorAceptadoPorFaltaDeDeposito true false 400000 500000 = some 500000 := by decide
example : valorAceptadoPorFaltaDeDeposito false true 400000 500000 = some 400000 := by decide
example : valorAceptadoPorFaltaDeDeposito false false 400000 500000 = none := by decide

/-- [LGT 135.3] La falta de depósito del obligado da por buena la valoración de la Administración
cualquiera que sea la diferencia entre ambas valoraciones. -/
theorem la_falta_de_deposito_del_obligado_da_por_buena_la_del_perito_administrativo
    (faltaLaAdministracion : Bool) (valorObligado valorAdministracion : Centimos) :
    valorAceptadoPorFaltaDeDeposito true faltaLaAdministracion valorObligado valorAdministracion =
      some valorAdministracion := by
  simp [valorAceptadoPorFaltaDeDeposito]

/-- [LGT 135.3] La regla del depósito prescinde de los umbrales del art. 135.2: aunque la diferencia
supere los 120.000 euros, la falta de depósito decide la valoración. -/
theorem la_falta_de_deposito_prescinde_de_los_umbrales (vo va : Centimos)
    (h : umbralEnEurosDelPeritoDelObligado < diferenciaEnValorAbsoluto va vo) :
    ¬ PrevaleceElPeritoDelObligado va vo ∧
      valorAceptadoPorFaltaDeDeposito true false vo va = some va := by
  refine ⟨fun hp => absurd hp.1 (Nat.not_le.mpr h), ?_⟩
  rw [la_falta_de_deposito_del_obligado_da_por_buena_la_del_perito_administrativo]

/-- [LGT 135.3] Depositado por las dos partes, no hay valoración que se tenga por aceptada: decide el
perito tercero. -/
theorem con_deposito_de_ambas_partes_no_hay_aceptacion (vo va : Centimos) :
    valorAceptadoPorFaltaDeDeposito false false vo va = none := by
  simp [valorAceptadoPorFaltaDeDeposito]

/-- Máximo entre dos importes ya ordenados: auxiliar de `valorBaseDelTercerPerito`. -/
theorem maxCentimos_eq_derecha (a b : Centimos) (h : a ≤ b) : maxCentimos a b = b := by
  unfold maxCentimos
  rw [ite_eq_left h]

/-- Mínimo entre dos importes ya ordenados: auxiliar de `valorBaseDelTercerPerito`. -/
theorem minCentimos_eq_izquierda (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  rw [ite_eq_left h]

/-- Un importe es cota inferior del mínimo cuando lo es de los dos: auxiliar de
`valorBaseDelTercerPerito`. -/
theorem le_minCentimos (a b c : Centimos) (h1 : a ≤ b) (h2 : a ≤ c) : a ≤ minCentimos b c := by
  unfold minCentimos
  split
  · exact h1
  · exact h2

/-- [LGT 135.4] La valoración del perito tercero sirve de base a la liquidación, con los límites del
valor declarado y del valor comprobado inicialmente por la Administración tributaria. -/
def valorBaseDelTercerPerito (declarado comprobado tercero : Centimos) : Centimos :=
  minCentimos (maxCentimos declarado tercero) comprobado

example : valorBaseDelTercerPerito (euros 400000) (euros 500000) (euros 450000) = euros 450000 :=
  by decide
example : valorBaseDelTercerPerito (euros 400000) (euros 500000) (euros 380000) = euros 400000 :=
  by decide
example : valorBaseDelTercerPerito (euros 400000) (euros 500000) (euros 600000) = euros 500000 :=
  by decide

/-- [LGT 135.4] La valoración del tercero nunca supera el valor comprobado inicialmente por la
Administración. -/
theorem el_tercer_perito_no_supera_el_valor_comprobado (d c t : Centimos) :
    valorBaseDelTercerPerito d c t ≤ c :=
  minCentimos_le_derecha _ _

/-- [LGT 135.4] La valoración del tercero tampoco baja del valor declarado por el obligado. -/
theorem el_tercer_perito_no_baja_del_valor_declarado (d c t : Centimos) (h : d ≤ c) :
    d ≤ valorBaseDelTercerPerito d c t := by
  unfold valorBaseDelTercerPerito
  exact le_minCentimos d (maxCentimos d t) c (maxCentimos_ge_izquierda d t) h

/-- [LGT 135.4] Si la valoración del tercero está entre los dos límites, sirve de base tal cual. -/
theorem el_valor_del_tercero_entre_los_limites (d c t : Centimos) (h1 : d ≤ t) (h2 : t ≤ c) :
    valorBaseDelTercerPerito d c t = t := by
  unfold valorBaseDelTercerPerito
  rw [maxCentimos_eq_derecha d t h1, minCentimos_eq_izquierda t c h2]

/-- [LGT 135.4] La base de la liquidación queda siempre entre el valor declarado y el valor comprobado
inicialmente. -/
theorem la_base_queda_entre_los_dos_limites (d c t : Centimos) (h : d ≤ c) :
    d ≤ valorBaseDelTercerPerito d c t ∧ valorBaseDelTercerPerito d c t ≤ c :=
  ⟨el_tercer_perito_no_baja_del_valor_declarado d c t h, el_tercer_perito_no_supera_el_valor_comprobado d c t⟩

/-! ## Artículo 136. La comprobación limitada -/

/-- [LGT 136.1] Objeto de la comprobación limitada: los hechos, actos, elementos, actividades,
explotaciones y demás circunstancias determinantes de la obligación tributaria. -/
inductive ObjetoDeLaComprobacion where
  /-- Hechos. -/
  | hechos
  /-- Actos. -/
  | actos
  /-- Elementos de la obligación tributaria. -/
  | elementos
  /-- Actividades. -/
  | actividades
  /-- Explotaciones. -/
  | explotaciones
  /-- Demás circunstancias determinantes de la obligación tributaria. -/
  | demasCircunstancias
  deriving Repr, DecidableEq

/-- [LGT 136.1] Catálogo del objeto de la comprobación limitada. -/
def objetosDeLaComprobacionLimitada : List ObjetoDeLaComprobacion :=
  [.hechos, .actos, .elementos, .actividades, .explotaciones, .demasCircunstancias]

/-- [LGT 136.1] El objeto alcanza a seis categorías de circunstancias determinantes. -/
theorem el_objeto_alcanza_seis_categorias :
    objetosDeLaComprobacionLimitada.length = 6 := by decide

/-- [LGT 136.2] Actuaciones que la Administración puede realizar en el procedimiento de comprobación
limitada. -/
inductive ActuacionDeComprobacionLimitada where
  /-- [LGT 136.2.a] Examen de los datos consignados por los obligados en sus declaraciones y de los
  justificantes presentados o que se requieran. -/
  | examenDeLosDatosDeclarados
  /-- [LGT 136.2.b] Examen de los datos y antecedentes en poder de la Administración que pongan de
  manifiesto el hecho imponible o los elementos no declarados o distintos. -/
  | examenDeLosDatosEnPoderDeLaAdministracion
  /-- [LGT 136.2.c] Examen de los registros y demás documentos exigidos por la normativa tributaria y
  de cualquier otro libro, registro o documento de carácter oficial, y de las facturas o justificantes.
  -/
  | examenDeRegistrosLibrosYFacturas
  /-- [LGT 136.2.d] Requerimientos a terceros para que aporten información y documentación
  justificativa. -/
  | requerimientosATerceros
  deriving Repr, DecidableEq

/-- [LGT 136.2] Catálogo de las actuaciones admitidas. -/
def actuacionesDeLaComprobacionLimitada : List ActuacionDeComprobacionLimitada :=
  [.examenDeLosDatosDeclarados, .examenDeLosDatosEnPoderDeLaAdministracion,
   .examenDeRegistrosLibrosYFacturas, .requerimientosATerceros]

/-- [LGT 136.2] La comprobación limitada admite únicamente cuatro actuaciones. -/
theorem las_actuaciones_admitidas_son_cuatro :
    actuacionesDeLaComprobacionLimitada.length = 4 := by decide

/-- [LGT 136.2.c] El examen de la contabilidad en la comprobación limitada. Las anotaciones del
texto consolidado a 25/11/2026 registran dos reformas: el art. único.26 de la Ley 34/2015, de 21 de
septiembre (`[Ref. BOE-A-2015-10143#aunico]`), modificó el apartado 2, y de esa redacción proceden
los párrafos del examen de la contabilidad mercantil (el límite de constatar la coincidencia y la
compatibilidad con la inspección ulterior); el art. único.5 de la Ley 13/2023, de 24 de mayo
(`[Ref. BOE-A-2023-12204#au]`), modificó después el apartado 2 (letras c y d) y el apartado 4. El
art. 138.2 (art. único.6 de la Ley 13/2023) regula el lugar y la forma del examen. -/
structure ExamenDeLaContabilidad where
  /-- Lo que figura en la contabilidad coincide con la información que obra en poder de la
  Administración, incluida la obtenida en el procedimiento. -/
  coincideConLaInformacionDisponible : Bool
  /-- La Administración pretende además calificar el asiento, por ejemplo decidir si la operación es
  simulada. -/
  pretendeCalificarElAsiento : Bool
  deriving Repr, DecidableEq

/-- [LGT 136.2.c] La contabilidad mercantil se puede examinar en la comprobación limitada: el precepto
la incluye entre los libros y documentos examinables y le pone el límite de la constatación.

Interpretación: «cualquier otro libro, registro o documento de carácter oficial» no excluye la
contabilidad mercantil, que es el libro por antonomasia del art. 136.2.c, pero el examen se limita a
constatar la coincidencia con la información disponible.
Caso: cotejar el libro de facturas emitidas con los datos del tercero cabe en comprobación limitada;
comprobar si el ingreso declarado es correcto en Derecho, no.
Fuente: art. 136.2.c LGT, párrafos 1.º a 3.º (texto consolidado BOE-A-2003-23186). -/
def sePuedeExaminarLaContabilidad : Bool := true

/-- [LGT 136.2.c] El examen de la contabilidad se limita a constatar la coincidencia entre lo que
figura en ella y la información que obra en poder de la Administración. -/
def ExamenDeLaContabilidad.SeAjustaAlLimite (e : ExamenDeLaContabilidad) : Prop :=
  e.pretendeCalificarElAsiento = false

instance (e : ExamenDeLaContabilidad) : Decidable e.SeAjustaAlLimite :=
  inferInstanceAs (Decidable (_ = _))

example : ExamenDeLaContabilidad.SeAjustaAlLimite
    { coincideConLaInformacionDisponible := true, pretendeCalificarElAsiento := false } := by decide
example : ¬ ExamenDeLaContabilidad.SeAjustaAlLimite
    { coincideConLaInformacionDisponible := true, pretendeCalificarElAsiento := true } := by decide

/-- [LGT 136.2.c] La contabilidad mercantil es examinable en la comprobación limitada, con el límite de
la constatación. -/
theorem la_contabilidad_es_examinable : sePuedeExaminarLaContabilidad = true := rfl

/-- [LGT 136.2.c] Constatar la coincidencia del asiento con la información disponible cabe en la
comprobación limitada; calificarlo excede del procedimiento y exige la inspección. -/
theorem calificar_el_asiento_excede_la_comprobacion_limitada (e : ExamenDeLaContabilidad)
    (h : e.pretendeCalificarElAsiento = true) : ¬ e.SeAjustaAlLimite := by
  unfold ExamenDeLaContabilidad.SeAjustaAlLimite
  rw [h]
  exact fun hc => absurd hc (by decide)

/-- [LGT 136.2.c] La constatación de la coincidencia no depende de que esta sea positiva o negativa:
el límite es la finalidad, no el resultado. -/
theorem la_constatacion_cabe_aunque_no_coincida (e : ExamenDeLaContabilidad)
    (h : e.pretendeCalificarElAsiento = false) : e.SeAjustaAlLimite := h

/-- [LGT 136.2.c] El examen de la contabilidad no impide ni limita la ulterior comprobación de las
operaciones en un procedimiento de inspección. -/
def impideLaUlteriorInspeccion (_ : ExamenDeLaContabilidad) : Bool := false

/-- [LGT 136.2.c] Examen de la contabilidad y comprobación inspectora posterior son compatibles. -/
theorem el_examen_no_impide_la_inspeccion (e : ExamenDeLaContabilidad) :
    impideLaUlteriorInspeccion e = false := rfl

/-- [LGT 136.3] Información que se puede requerir a terceros en la comprobación limitada. -/
inductive RequerimientoATerceros where
  /-- Información sobre movimientos financieros. -/
  | movimientosFinancieros
  /-- Cualquier otra información y documentación justificativa. -/
  | otraInformacionJustificativa
  deriving Repr, DecidableEq

/-- [LGT 136.3] En ningún caso se puede requerir a terceros información sobre movimientos financieros;
la restante, sí. -/
def ProcedeRequerirATercero : RequerimientoATerceros → Prop
  | .movimientosFinancieros => False
  | .otraInformacionJustificativa => True

instance (r : RequerimientoATerceros) : Decidable (ProcedeRequerirATercero r) := by
  cases r <;> unfold ProcedeRequerirATercero <;> infer_instance

example : ¬ ProcedeRequerirATercero .movimientosFinancieros := by decide
example : ProcedeRequerirATercero .otraInformacionJustificativa := by decide

/-- [LGT 136.3] La prohibición de requerir movimientos financieros a terceros es absoluta: no admite
excepción por razón de la cuantía ni de la gravedad. -/
theorem no_se_requieren_movimientos_financieros_a_terceros :
    ¬ ProcedeRequerirATercero .movimientosFinancieros := by decide

/-- [LGT 136.3] Sí puede solicitarse al obligado tributario la justificación documental de operaciones
financieras que tengan incidencia en la base o en la cuota. -/
def ProcedeJustificacionAlObligado (incideEnLaBaseOEnLaCuota : Bool) : Prop :=
  incideEnLaBaseOEnLaCuota = true

instance (incideEnLaBaseOEnLaCuota : Bool) :
    Decidable (ProcedeJustificacionAlObligado incideEnLaBaseOEnLaCuota) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcedeJustificacionAlObligado true := by decide
example : ¬ ProcedeJustificacionAlObligado false := by decide

/-- [LGT 136.3] La prohibición de acudir a terceros no impide pedir al obligado la justificación de sus
operaciones financieras con incidencia en la base o en la cuota. -/
theorem la_prohibicion_de_terceros_no_impide_pedir_al_obligado
    (incideEnLaBaseOEnLaCuota : Bool) (h : incideEnLaBaseOEnLaCuota = true) :
    ¬ ProcedeRequerirATercero .movimientosFinancieros ∧
      ProcedeJustificacionAlObligado incideEnLaBaseOEnLaCuota :=
  ⟨by decide, h⟩

/-- [LGT 136.4] Lugar en que se realizan las actuaciones de comprobación limitada. -/
inductive LugarDeLaActuacion where
  /-- Regla general: las oficinas de la Administración tributaria. -/
  | oficinasDeLaAdministracion
  /-- Excepción: fuera de las oficinas, que solo cabe en los supuestos que el precepto exceptúa. -/
  | fueraDeLasOficinas
  deriving Repr, DecidableEq

/-- [LGT 136.4] Excepciones que permiten realizar las actuaciones fuera de las oficinas de la
Administración tributaria. -/
inductive ExcepcionDeLugar where
  /-- Las actuaciones que procedan según la normativa aduanera. -/
  | normativaAduanera
  /-- Las actuaciones que procedan para el examen de la contabilidad. -/
  | examenDeLaContabilidad
  /-- Los supuestos previstos reglamentariamente al objeto de realizar comprobaciones censales o
  relativas a la aplicación de métodos objetivos de tributación. -/
  | comprobacionesCensalesOMetodosObjetivos
  deriving Repr, DecidableEq

/-- [LGT 136.4] Catálogo de las tres excepciones al lugar ordinario de las actuaciones. -/
def excepcionesDeLugar : List ExcepcionDeLugar :=
  [.normativaAduanera, .examenDeLaContabilidad, .comprobacionesCensalesOMetodosObjetivos]

/-- [LGT 136.4] Tres excepciones, ni dos ni cuatro: la cláusula es cerrada. -/
theorem las_excepciones_de_lugar_son_tres : excepcionesDeLugar.length = 3 := by decide

/-- [LGT 136.4] Hechos de los que depende el lugar de las actuaciones: un campo por excepción. La
tercera exige además el supuesto reglamentario, y cubre tanto las comprobaciones censales como las
relativas a la aplicación de métodos objetivos de tributación. -/
structure SupuestoDeLugar where
  /-- Las actuaciones proceden según la normativa aduanera. -/
  procedeSegunLaNormativaAduanera : Bool := false
  /-- Las actuaciones proceden para el examen de la contabilidad. -/
  procedeParaElExamenDeLaContabilidad : Bool := false
  /-- Reglamentariamente está previsto el supuesto de comprobación censal o relativo a la aplicación
  de métodos objetivos de tributación. -/
  previstoReglamentariamentePorCensalesOMetodosObjetivos : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 136.4] Las actuaciones se pueden realizar fuera de las oficinas de la Administración
tributaria solo si concurre alguna de las tres excepciones del precepto. -/
def SupuestoDeLugar.ProcedeFueraDeLasOficinas (s : SupuestoDeLugar) : Prop :=
  s.procedeSegunLaNormativaAduanera = true ∨ s.procedeParaElExamenDeLaContabilidad = true ∨
    s.previstoReglamentariamentePorCensalesOMetodosObjetivos = true

instance (s : SupuestoDeLugar) : Decidable s.ProcedeFueraDeLasOficinas := by
  unfold SupuestoDeLugar.ProcedeFueraDeLasOficinas
  infer_instance

/-- [LGT 136.4] Lugar de las actuaciones: las oficinas de la Administración tributaria, salvo que
concurra alguna de las excepciones. -/
def lugarDeLaActuacion (s : SupuestoDeLugar) : LugarDeLaActuacion :=
  if s.ProcedeFueraDeLasOficinas then .fueraDeLasOficinas else .oficinasDeLaAdministracion

example : (⟨true, false, false⟩ : SupuestoDeLugar).ProcedeFueraDeLasOficinas := by decide
example : ¬ (⟨false, false, false⟩ : SupuestoDeLugar).ProcedeFueraDeLasOficinas := by decide
example : lugarDeLaActuacion ⟨false, true, false⟩ = .fueraDeLasOficinas := by decide
example : lugarDeLaActuacion (⟨false, false, false⟩ : SupuestoDeLugar) =
    .oficinasDeLaAdministracion := by decide

/-- [LGT 136.4] Sin excepción, las actuaciones se realizan en las oficinas de la Administración
tributaria. -/
theorem las_actuaciones_se_hacen_en_las_oficinas (s : SupuestoDeLugar)
    (h : ¬ s.ProcedeFueraDeLasOficinas) :
    lugarDeLaActuacion s = .oficinasDeLaAdministracion := by
  unfold lugarDeLaActuacion
  rw [ite_eq_right h]

/-- [LGT 136.4] Con una excepción concurrente, las actuaciones se realizan fuera de las oficinas. -/
theorem la_excepcion_lleva_las_actuaciones_fuera_de_las_oficinas (s : SupuestoDeLugar)
    (h : s.ProcedeFueraDeLasOficinas) : lugarDeLaActuacion s = .fueraDeLasOficinas := by
  unfold lugarDeLaActuacion
  rw [ite_eq_left h]

/-- [LGT 136.4] La normativa aduanera habilita por sí sola a actuar fuera de las oficinas. -/
theorem la_normativa_aduanera_habilita_actuar_fuera (s : SupuestoDeLugar)
    (h : s.procedeSegunLaNormativaAduanera = true) : s.ProcedeFueraDeLasOficinas := Or.inl h

/-- [LGT 136.4] El examen de la contabilidad habilita por sí solo a actuar fuera de las oficinas. -/
theorem el_examen_de_la_contabilidad_habilita_actuar_fuera (s : SupuestoDeLugar)
    (h : s.procedeParaElExamenDeLaContabilidad = true) : s.ProcedeFueraDeLasOficinas :=
  Or.inr (Or.inl h)

/-- [LGT 136.4] Habilitan para actuar fuera de las oficinas las tres excepciones y solo ellas: sin
ninguna de las tres concurriendo, las actuaciones se quedan en las oficinas. -/
theorem solo_las_tres_excepciones_habilitan_actuar_fuera (s : SupuestoDeLugar) :
    ¬ s.ProcedeFueraDeLasOficinas ↔
      (s.procedeSegunLaNormativaAduanera = false ∧
        s.procedeParaElExamenDeLaContabilidad = false ∧
          s.previstoReglamentariamentePorCensalesOMetodosObjetivos = false) := by
  obtain ⟨a, b, c⟩ := s
  cases a <;> cases b <;> cases c <;> decide

/-- [LGT 136.4] Facultades que el precepto reconoce a los funcionarios que actúen fuera de las
oficinas: las de los apartados 2 y 4 del art. 142 de la ley. -/
inductive FacultadDelArt142 where
  /-- [LGT 142.2] Entrada, en las condiciones reglamentarias, en fincas, locales de negocio y demás
  establecimientos o lugares en que se desarrollen actividades o explotaciones sometidas a gravamen,
  con acuerdo de entrada o consentimiento del obligado y, en el domicilio constitucionalmente
  protegido, con autorización judicial. -/
  | entradaEnFincasLocalesYEstablecimientos
  /-- [LGT 142.4] Condición de agentes de la autoridad y deber de acreditar su condición, si son
  requeridos para ello, fuera de las oficinas públicas. -/
  | condicionDeAgenteDeLaAutoridad
  deriving Repr, DecidableEq

/-- [LGT 136.4] Facultades del art. 142 que el precepto reconoce en las actuaciones realizadas fuera
de las oficinas. -/
def facultadesFueraDeLasOficinas : List FacultadDelArt142 :=
  [.entradaEnFincasLocalesYEstablecimientos, .condicionDeAgenteDeLaAutoridad]

/-- [LGT 136.4] Las facultades reconocidas son las de los apartados 2 y 4 del art. 142, no las
restantes. -/
theorem se_reconocen_los_apartados_2_y_4_del_142 :
    facultadesFueraDeLasOficinas =
        [FacultadDelArt142.entradaEnFincasLocalesYEstablecimientos,
          FacultadDelArt142.condicionDeAgenteDeLaAutoridad] ∧
      facultadesFueraDeLasOficinas.length = 2 := by decide

/-- [LGT 136.4] Facultades aplicables según el lugar de la actuación: fuera de las oficinas, las de
los apartados 2 y 4 del art. 142; dentro, ninguna. -/
def SupuestoDeLugar.facultadesDel142 (s : SupuestoDeLugar) : List FacultadDelArt142 :=
  if s.ProcedeFueraDeLasOficinas then facultadesFueraDeLasOficinas else []

/-- [LGT 136.4] Fuera de las oficinas, con excepción concurrente, los funcionarios tienen las
facultades de los apartados 2 y 4 del art. 142. -/
theorem fuera_de_las_oficinas_rigen_los_apartados_2_y_4 (s : SupuestoDeLugar)
    (h : s.ProcedeFueraDeLasOficinas) :
    s.facultadesDel142 =
      [FacultadDelArt142.entradaEnFincasLocalesYEstablecimientos,
        FacultadDelArt142.condicionDeAgenteDeLaAutoridad] := by
  unfold SupuestoDeLugar.facultadesDel142
  rw [ite_eq_left h]
  rfl

/-- [LGT 136.4] Dentro de las oficinas, sin excepción concurrente, no se reconocen facultades del
art. 142 al funcionario que practica la comprobación limitada. -/
theorem dentro_de_las_oficinas_no_rigen_los_apartados_2_y_4 (s : SupuestoDeLugar)
    (h : ¬ s.ProcedeFueraDeLasOficinas) : s.facultadesDel142 = [] := by
  unfold SupuestoDeLugar.facultadesDel142
  rw [ite_eq_right h]

/-- [LGT 136.4] Sin excepción, la actuación se hace en las oficinas y el funcionario no tiene las
facultades del art. 142: las tres excepciones son las que llevan la actuación fuera y, con ella, las
facultades de entrada y de agente de la autoridad. -/
theorem sin_excepcion_no_hay_lugar_fuera_ni_facultades_del_142 (s : SupuestoDeLugar)
    (h : ¬ s.ProcedeFueraDeLasOficinas) :
    lugarDeLaActuacion s = .oficinasDeLaAdministracion ∧ s.facultadesDel142 = [] :=
  ⟨las_actuaciones_se_hacen_en_las_oficinas s h,
    dentro_de_las_oficinas_no_rigen_los_apartados_2_y_4 s h⟩

/-! ## Artículo 137. Iniciación del procedimiento de comprobación limitada -/

/-- [LGT 137.2] Formas de inicio del procedimiento de comprobación limitada, una vez acordado de oficio
por el órgano competente. -/
inductive InicioComprobacionLimitada where
  /-- Comunicación que expresa la naturaleza y el alcance de las actuaciones e informa sobre derechos y
  obligaciones. -/
  | comunicacionDeNaturalezaYAlcance
  /-- Notificación de la propuesta de liquidación, cuando los datos en poder de la Administración son
  suficientes para formularla. -/
  | notificacionDeLaPropuesta
  deriving Repr, DecidableEq

/-- [LGT 137.1] El procedimiento se inicia siempre de oficio por acuerdo del órgano competente. -/
theorem la_comprobacion_limitada_se_inicia_de_oficio :
    formasDeInicio .comprobacionLimitada = [FormaIniciacion.deOficio] := rfl

/-- [LGT 137.2] Comunicación de inicio de las actuaciones de comprobación limitada. -/
structure ComunicacionDeInicio where
  /-- Expresa la naturaleza y el alcance de las actuaciones. -/
  expresaNaturalezaYAlcance : Bool
  /-- Informa sobre los derechos y obligaciones del obligado en el curso de las actuaciones. -/
  informaSobreDerechosYObligaciones : Bool
  deriving Repr, DecidableEq

/-- [LGT 137.2] La comunicación de inicio es suficiente cuando expresa la naturaleza y el alcance e
informa sobre derechos y obligaciones. -/
def ComunicacionDeInicio.EsSuficiente (c : ComunicacionDeInicio) : Prop :=
  c.expresaNaturalezaYAlcance = true ∧ c.informaSobreDerechosYObligaciones = true

instance (c : ComunicacionDeInicio) : Decidable c.EsSuficiente :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ComunicacionDeInicio.EsSuficiente
    { expresaNaturalezaYAlcance := true, informaSobreDerechosYObligaciones := true } := by decide
example : ¬ ComunicacionDeInicio.EsSuficiente
    { expresaNaturalezaYAlcance := true, informaSobreDerechosYObligaciones := false } := by decide
example : ¬ ComunicacionDeInicio.EsSuficiente
    { expresaNaturalezaYAlcance := false, informaSobreDerechosYObligaciones := true } := by decide

/-- [LGT 137.2] Una comunicación que no informa sobre derechos y obligaciones no es suficiente para
iniciar las actuaciones. -/
theorem sin_informacion_de_derechos_no_hay_inicio_valido (c : ComunicacionDeInicio)
    (h : c.informaSobreDerechosYObligaciones = false) : ¬ c.EsSuficiente := by
  intro hc
  unfold ComunicacionDeInicio.EsSuficiente at hc
  rw [h] at hc
  exact absurd hc.2 (by decide)

/-! ## Artículo 138. Tramitación del procedimiento de comprobación limitada -/

/-- [LGT 138.1] [LGT 99.7] Documentos en que se documentan las actuaciones del procedimiento. -/
inductive DocumentoDeLaActuacion where
  /-- Comunicación. -/
  | comunicacion
  /-- Diligencia. -/
  | diligencia
  deriving Repr, DecidableEq

/-- [LGT 138.1] Las actuaciones se documentan en comunicaciones y diligencias. -/
def documentosDeLasActuaciones : List DocumentoDeLaActuacion := [.comunicacion, .diligencia]

/-- [LGT 138.1] Solo hay dos formas de documentar las actuaciones. -/
theorem las_actuaciones_se_documentan_en_dos_soportes :
    documentosDeLasActuaciones.length = 2 := by decide

/-- [LGT 138.2] Obligaciones del obligado requerido en el curso de las actuaciones. -/
structure ObligacionesDelRequerido where
  /-- Se persona en el lugar, día y hora señalados. -/
  sePersoneEnLugarDiaYHora : Bool
  /-- Aporta la documentación y demás elementos solicitados. -/
  aportaLaDocumentacionSolicitada : Bool
  deriving Repr, DecidableEq

/-- [LGT 138.2] Atender a la Administración exige personarse y aportar lo solicitado. -/
def ObligacionesDelRequerido.Cumple (o : ObligacionesDelRequerido) : Prop :=
  o.sePersoneEnLugarDiaYHora = true ∧ o.aportaLaDocumentacionSolicitada = true

instance (o : ObligacionesDelRequerido) : Decidable o.Cumple :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ObligacionesDelRequerido.Cumple
    { sePersoneEnLugarDiaYHora := true, aportaLaDocumentacionSolicitada := true } := by decide
example : ¬ ObligacionesDelRequerido.Cumple
    { sePersoneEnLugarDiaYHora := true, aportaLaDocumentacionSolicitada := false } := by decide

/-- [LGT 138.2] Personarse sin aportar la documentación solicitada no cumple la obligación de
colaboración. -/
theorem personarse_sin_documentacion_no_cumple (o : ObligacionesDelRequerido)
    (h : o.aportaLaDocumentacionSolicitada = false) : ¬ o.Cumple := by
  intro hc
  unfold ObligacionesDelRequerido.Cumple at hc
  rw [h] at hc
  exact absurd hc.2 (by decide)

/-- [LGT 138.2] Examen de la contabilidad en el curso de las actuaciones. -/
structure ExamenEnElProcedimiento where
  /-- El obligado o la persona que designe está presente en el examen. -/
  presenteElObligadoOSuDesignado : Bool
  /-- El obligado consiente el examen en las oficinas públicas. -/
  consienteElExamenEnLaOficina : Bool
  /-- Se examinan copias de la contabilidad en cualquier soporte. -/
  sonCopiasDeLaContabilidad : Bool
  deriving Repr, DecidableEq

/-- [LGT 138.2] Lugar del examen de la contabilidad. -/
inductive LugarDelExamen where
  /-- En el domicilio, local, despacho u oficina del obligado y en presencia del mismo o de la persona
  que designe. -/
  | domicilioDelObligado
  /-- En las oficinas públicas, por consentimiento del obligado o tratándose de copias. -/
  | oficinasPublicas
  deriving Repr, DecidableEq

/-- [LGT 138.2] La contabilidad se examina en el domicilio del obligado y en su presencia, salvo que
consienta el examen en las oficinas públicas; las copias de la contabilidad en cualquier soporte puede
analizarlas la Administración en sus oficinas. -/
def ExamenEnElProcedimiento.lugar (e : ExamenEnElProcedimiento) : LugarDelExamen :=
  if e.sonCopiasDeLaContabilidad then .oficinasPublicas
  else if e.consienteElExamenEnLaOficina then .oficinasPublicas
  else .domicilioDelObligado

/-- [LGT 138.2] El examen es regular si se hace sobre copias, con consentimiento del obligado o en su
presencia o en la de la persona que designe. -/
def ExamenEnElProcedimiento.EsRegular (e : ExamenEnElProcedimiento) : Prop :=
  e.sonCopiasDeLaContabilidad = true ∨ e.consienteElExamenEnLaOficina = true ∨
    e.presenteElObligadoOSuDesignado = true

instance (e : ExamenEnElProcedimiento) : Decidable e.EsRegular :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ExamenEnElProcedimiento.EsRegular
    { presenteElObligadoOSuDesignado := true, consienteElExamenEnLaOficina := false,
      sonCopiasDeLaContabilidad := false } := by decide
example : ¬ ExamenEnElProcedimiento.EsRegular
    { presenteElObligadoOSuDesignado := false, consienteElExamenEnLaOficina := false,
      sonCopiasDeLaContabilidad := false } := by decide
example : ExamenEnElProcedimiento.lugar
    { presenteElObligadoOSuDesignado := false, consienteElExamenEnLaOficina := false,
      sonCopiasDeLaContabilidad := true } = .oficinasPublicas := by decide
example : ExamenEnElProcedimiento.lugar
    { presenteElObligadoOSuDesignado := true, consienteElExamenEnLaOficina := false,
      sonCopiasDeLaContabilidad := false } = .domicilioDelObligado := by decide

/-- [LGT 138.2] Las copias de la contabilidad se analizan en las oficinas de la Administración, sin que
importe la presencia del obligado ni su consentimiento. -/
theorem las_copias_se_examinan_en_la_oficina (e : ExamenEnElProcedimiento)
    (h : e.sonCopiasDeLaContabilidad = true) :
    e.lugar = .oficinasPublicas ∧ e.EsRegular := by
  refine ⟨?_, Or.inl h⟩
  unfold ExamenEnElProcedimiento.lugar
  rw [ite_eq_left h]

/-- [LGT 138.2] El examen de la contabilidad en el domicilio sin presencia del obligado o de su
designado y sin consentimiento no es regular. -/
theorem el_examen_sin_presencia_ni_consentimiento_no_es_regular (e : ExamenEnElProcedimiento)
    (hp : e.presenteElObligadoOSuDesignado = false)
    (hc : e.consienteElExamenEnLaOficina = false)
    (hx : e.sonCopiasDeLaContabilidad = false) : ¬ e.EsRegular := by
  simp [ExamenEnElProcedimiento.EsRegular, hp, hc, hx]

/-- [LGT 138.2] El consentimiento del obligado lleva el examen de la contabilidad a las oficinas
públicas. -/
theorem el_consentimiento_lleva_el_examen_a_la_oficina (e : ExamenEnElProcedimiento)
    (hc : e.consienteElExamenEnLaOficina = true) (hx : e.sonCopiasDeLaContabilidad = false) :
    e.lugar = .oficinasPublicas := by
  unfold ExamenEnElProcedimiento.lugar
  rw [ite_eq_right (by rw [hx]; decide), ite_eq_left hc]

/-! ## Artículo 139. Terminación del procedimiento de comprobación limitada -/

/-- [LGT 139.1] Causas de terminación del procedimiento de comprobación limitada. -/
inductive TerminacionComprobacionLimitada where
  /-- [LGT 139.1.a] Resolución expresa con el contenido del apartado 2. -/
  | resolucionExpresa
  /-- [LGT 139.1.b] Caducidad, transcurrido el plazo del art. 104 sin notificar resolución expresa. -/
  | caducidad
  /-- [LGT 139.1.c] Inicio de un procedimiento inspector que incluya el objeto de la comprobación
  limitada. -/
  | inicioDeInspeccion
  deriving Repr, DecidableEq

/-- [LGT 139.1] Catálogo de las causas de terminación. -/
def causasDeTerminacionDeLaComprobacionLimitada : List TerminacionComprobacionLimitada :=
  [.resolucionExpresa, .caducidad, .inicioDeInspeccion]

/-- [LGT 139.1] El procedimiento de comprobación limitada tiene tres causas de terminación. -/
theorem las_causas_de_la_comprobacion_limitada_son_tres :
    causasDeTerminacionDeLaComprobacionLimitada.length = 3 := by decide

/-- [LGT 139.1.a] [LGT 139.2] Solo la resolución expresa contiene el contenido del apartado 2. -/
def TerminacionComprobacionLimitada.hayResolucion : TerminacionComprobacionLimitada → Bool
  | .resolucionExpresa => true
  | _ => false

/-- [LGT 139.1.b] La caducidad no requiere resolución expresa: se produce por el transcurso del plazo. -/
theorem la_caducidad_no_necesita_resolucion :
    TerminacionComprobacionLimitada.caducidad.hayResolucion = false := by decide

/-- [LGT 139.1.b] Transcurrido el plazo del art. 104 sin notificar resolución, el procedimiento caduca
sin que ello impida iniciarlo de nuevo dentro del plazo de prescripción. -/
theorem la_caducidad_permite_reiniciar_la_comprobacion (plazo meses : Nat)
    (h : PlazoTranscurrido plazo meses) :
    ¬ NotificadoEnPlazo plazo meses ∧ ProcedeNuevaIniciacionTrasCaducidad false :=
  ⟨transcurrido_el_plazo_no_hay_notificacion plazo meses h, rfl⟩

/-- [LGT 139.2] Contenido mínimo de la resolución que pone fin al procedimiento. -/
structure ContenidoDeLaResolucion where
  /-- [LGT 139.2.a] Obligación tributaria o elementos de la misma y ámbito temporal objeto de la
  comprobación. -/
  obligacionYAmbitoTemporal : Bool
  /-- [LGT 139.2.b] Especificación de las actuaciones concretas realizadas. -/
  actuacionesRealizadas : Bool
  /-- [LGT 139.2.c] Relación de hechos y fundamentos de derecho que motivan la resolución. -/
  hechosYFundamentosDeDerecho : Bool
  /-- [LGT 139.2.d] Liquidación provisional o manifestación expresa de que no procede regularizar. -/
  liquidacionOManifestacion : Bool
  deriving Repr, DecidableEq

/-- [LGT 139.2] La resolución es completa cuando contiene los cuatro extremos. -/
def ContenidoDeLaResolucion.EsCompleta (r : ContenidoDeLaResolucion) : Prop :=
  r.obligacionYAmbitoTemporal = true ∧ r.actuacionesRealizadas = true ∧
    r.hechosYFundamentosDeDerecho = true ∧ r.liquidacionOManifestacion = true

instance (r : ContenidoDeLaResolucion) : Decidable r.EsCompleta :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ContenidoDeLaResolucion.EsCompleta
    { obligacionYAmbitoTemporal := true, actuacionesRealizadas := true,
      hechosYFundamentosDeDerecho := true, liquidacionOManifestacion := true } := by decide
example : ¬ ContenidoDeLaResolucion.EsCompleta
    { obligacionYAmbitoTemporal := true, actuacionesRealizadas := true,
      hechosYFundamentosDeDerecho := false, liquidacionOManifestacion := true } := by decide
example : ¬ ContenidoDeLaResolucion.EsCompleta
    { obligacionYAmbitoTemporal := false, actuacionesRealizadas := true,
      hechosYFundamentosDeDerecho := true, liquidacionOManifestacion := true } := by decide

/-- [LGT 139.2] Una resolución que no especifica el ámbito temporal no cumple el contenido mínimo: el
objeto comprobado es lo que después delimita el efecto preclusivo del art. 140.1. -/
theorem sin_ambito_temporal_no_hay_resolucion_completa (r : ContenidoDeLaResolucion)
    (h : r.obligacionYAmbitoTemporal = false) : ¬ r.EsCompleta := by
  intro hc
  unfold ContenidoDeLaResolucion.EsCompleta at hc
  rw [h] at hc
  exact absurd hc.1 (by decide)

/-- [LGT 139.2.c] La motivación es un requisito de la resolución: sin hechos ni fundamentos de derecho
no hay resolución completa. -/
theorem sin_motivacion_no_hay_resolucion_completa (r : ContenidoDeLaResolucion)
    (h : r.hechosYFundamentosDeDerecho = false) : ¬ r.EsCompleta := by
  intro hc
  unfold ContenidoDeLaResolucion.EsCompleta at hc
  rw [h] at hc
  exact absurd hc.2.2.1 (by decide)

/-! ## Artículo 140. Efectos de la regularización practicada en la comprobación limitada -/

/-- [LGT 140.1] Hechos o circunstancias descubiertos en un procedimiento posterior. -/
structure HechosNuevos where
  /-- Se descubren en un procedimiento de comprobación limitada o de inspección posterior. -/
  enProcedimientoPosterior : Bool
  /-- Resultan de actuaciones distintas de las realizadas y especificadas en la resolución. -/
  deActuacionesDistintas : Bool
  deriving Repr, DecidableEq

/-- [LGT 140.1] Los hechos nuevos permiten regularizar solo si se descubren en un procedimiento
posterior y resultan de actuaciones distintas de las ya especificadas. -/
def HechosNuevos.SirvenParaRegularizar (h : HechosNuevos) : Prop :=
  h.enProcedimientoPosterior = true ∧ h.deActuacionesDistintas = true

instance (h : HechosNuevos) : Decidable h.SirvenParaRegularizar :=
  inferInstanceAs (Decidable (_ ∧ _))

example : HechosNuevos.SirvenParaRegularizar
    { enProcedimientoPosterior := true, deActuacionesDistintas := true } := by decide
example : ¬ HechosNuevos.SirvenParaRegularizar
    { enProcedimientoPosterior := true, deActuacionesDistintas := false } := by decide
example : ¬ HechosNuevos.SirvenParaRegularizar
    { enProcedimientoPosterior := false, deActuacionesDistintas := true } := by decide

/-- [LGT 140.1] Los hechos que resultan de las mismas actuaciones ya realizadas no reabren el objeto
comprobado. -/
theorem los_hechos_de_las_mismas_actuaciones_no_reabren (h : HechosNuevos)
    (hd : h.deActuacionesDistintas = false) : ¬ h.SirvenParaRegularizar := by
  intro hs
  unfold HechosNuevos.SirvenParaRegularizar at hs
  rw [hd] at hs
  exact absurd hs.2 (by decide)

/-- [LGT 140.1] Nueva regularización de la Administración tras dictar resolución en una comprobación
limitada. -/
structure NuevaRegularizacion where
  /-- Se refiere al objeto comprobado y al ámbito temporal de la resolución del art. 139.2.a. -/
  mismoObjeto : Bool
  /-- Concurren hechos nuevos que sirven para regularizar. -/
  hayHechosNuevos : Bool
  deriving Repr, DecidableEq

/-- [LGT 140.1] Dictada resolución, la Administración no puede efectuar una nueva regularización sobre
el objeto comprobado salvo que se descubran nuevos hechos o circunstancias de actuaciones distintas. -/
def NuevaRegularizacion.Procede (n : NuevaRegularizacion) : Prop :=
  n.mismoObjeto = false ∨ n.hayHechosNuevos = true

instance (n : NuevaRegularizacion) : Decidable n.Procede :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ¬ NuevaRegularizacion.Procede { mismoObjeto := true, hayHechosNuevos := false } := by decide
example : NuevaRegularizacion.Procede { mismoObjeto := true, hayHechosNuevos := true } := by decide
example : NuevaRegularizacion.Procede { mismoObjeto := false, hayHechosNuevos := false } := by decide

/-- [LGT 140.1] Sobre el mismo objeto ya comprobado y sin hechos nuevos no cabe una segunda
regularización. -/
theorem el_mismo_objeto_no_se_regulariza_dos_veces (n : NuevaRegularizacion)
    (ho : n.mismoObjeto = true) (hn : n.hayHechosNuevos = false) : ¬ n.Procede := by
  simp [NuevaRegularizacion.Procede, ho, hn]

/-- [LGT 140.1] El efecto preclusivo alcanza al objeto y al ámbito temporal de la resolución, no a la
obligación tributaria entera: fuera de ese objeto cabe regularizar. -/
theorem fuera_del_objeto_cabe_regularizar :
    NuevaRegularizacion.Procede { mismoObjeto := false, hayHechosNuevos := false } := by decide

/-- [LGT 140.1] La preclusión es una prohibición de la Administración, no una caducidad de su derecho:
basta que concurran hechos nuevos para que la regularización vuelva a ser posible. -/
theorem con_hechos_nuevos_vuelve_la_regularizacion :
    NuevaRegularizacion.Procede { mismoObjeto := true, hayHechosNuevos := true } := by decide

/-- [LGT 140.2] Conformidad expresa del obligado o de su representante con hechos y elementos
determinantes de la deuda tributaria. -/
structure Conformidad where
  /-- Hechos y elementos respecto de los que se prestó conformidad expresa. -/
  hechosConformes : List Nat
  /-- El obligado acredita que incurrió en error de hecho. -/
  acreditaErrorDeHecho : Bool
  deriving Repr, DecidableEq

/-- [LGT 140.2] Los hechos y elementos a los que alcanzó la conformidad expresa no pueden impugnarse
salvo que se pruebe error de hecho; los demás, sí. -/
def Conformidad.PuedeImpugnarElHecho (c : Conformidad) (hecho : Nat) : Prop :=
  hecho ∉ c.hechosConformes ∨ c.acreditaErrorDeHecho = true

instance (c : Conformidad) (hecho : Nat) : Decidable (c.PuedeImpugnarElHecho hecho) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Conformidad.PuedeImpugnarElHecho ⟨[1, 2], false⟩ 3 := by decide
example : ¬ Conformidad.PuedeImpugnarElHecho ⟨[1, 2], false⟩ 1 := by decide
example : Conformidad.PuedeImpugnarElHecho ⟨[1, 2], true⟩ 1 := by decide
example : Conformidad.PuedeImpugnarElHecho ⟨[], false⟩ 1 := by decide

/-- [LGT 140.2] Un hecho al que no alcanzó la conformidad expresa se puede impugnar sin probar error de
hecho. -/
theorem fuera_de_la_conformidad_se_impugna_sin_error (c : Conformidad) (hecho : Nat)
    (h : hecho ∉ c.hechosConformes) : c.PuedeImpugnarElHecho hecho := Or.inl h

/-- [LGT 140.2] Un hecho al que alcanzó la conformidad expresa solo se impugna probando error de hecho. -/
theorem dentro_de_la_conformidad_exige_error_de_hecho (c : Conformidad) (hecho : Nat)
    (hm : hecho ∈ c.hechosConformes) (he : c.acreditaErrorDeHecho = false) :
    ¬ c.PuedeImpugnarElHecho hecho := by
  simp [Conformidad.PuedeImpugnarElHecho, hm, he]

/-- [LGT 140.2] La conformidad no es una renuncia general: se limita a los hechos expresamente
aceptados, de modo que los no comprendidos se impugnan libremente. -/
theorem la_conformidad_no_alcanza_a_los_demas_hechos (hechos : List Nat) (hecho : Nat)
    (h : hecho ∉ hechos) : (Conformidad.mk hechos false).PuedeImpugnarElHecho hecho := Or.inl h

/-- [LGT 133.2] [LGT 140.1] La verificación de datos no precluye la comprobación posterior del mismo
objeto y la comprobación limitada sí: son dos efectos distintos con fórmulas parecidas.

Fricción: el art. 133.2 dice «no impedirá la posterior comprobación del objeto de la misma» y el art.
140.1 impide «una nueva regularización en relación con el objeto comprobado»; el primero se refiere a
la verificación de datos y el segundo a la comprobación limitada.
Caso: tras una verificación de datos sobre el alquiler declarado cabe una comprobación limitada sobre
ese mismo alquiler; tras la comprobación limitada sobre ese alquiler y sin hechos nuevos, no.
Fuente: arts. 133.2 y 140.1 LGT (texto consolidado BOE-A-2003-23186). -/
theorem la_verificacion_no_precluye_y_la_comprobacion_limitada_si :
    procedeComprobarTrasVerificacion TerminacionVerificacion.liquidacionProvisional = true ∧
      ¬ (NuevaRegularizacion.mk true false).Procede := by
  decide

end LeyEspanola.LGT.GestionTributaria
