import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura

/-!
# Título IV. Del Gobierno y de la Administración (arts. 97-107)

Se formaliza:
* las funciones que el art. 97 atribuye al Gobierno y la sujeción de su actuación a la Constitución
  y a las leyes ([CE 97]);
* la composición del Gobierno ([CE 98.1]), la dirección y coordinación del Presidente ([CE 98.2]),
  las incompatibilidades de sus miembros ([CE 98.3]) y la reserva de ley sobre su estatuto
  ([CE 98.4]);
* el procedimiento de investidura: propuesta del Rey ([CE 99.1]), exposición del programa
  ([CE 99.2]), mayorías de la primera y de la segunda votación ([CE 99.3]), propuestas sucesivas
  ([CE 99.4]) y disolución por plazo agotado ([CE 99.5]);
* el nombramiento y la separación de los demás miembros del Gobierno ([CE 100]) y el cese del
  Gobierno ([CE 101.1]) con su continuidad en funciones ([CE 101.2]);
* la responsabilidad criminal de los miembros del Gobierno ([CE 102.1]), el requisito especial de
  acusación ([CE 102.2]) y la exclusión de la prerrogativa de gracia ([CE 102.3]);
* la Administración Pública: principios y sometimiento ([CE 103.1]), creación de sus órganos de
  acuerdo con la ley ([CE 103.2]), acceso a la función pública y reserva de ley ([CE 103.3]),
  Fuerzas y Cuerpos de seguridad ([CE 104.1], [CE 104.2]), reserva de ley del art. 105 y límites del
  acceso a archivos ([CE 105]), control judicial de la legalidad y de los fines ([CE 106.1]) e
  indemnización por lesión ([CE 106.2]);
* el Consejo de Estado ([CE 107]).

No formalizado:
* ninguno de los apartados del título: todos contienen, al menos, una regla de atribución, de
  mayoría o de plazo que se puede comprobar. Los enunciados sin supuesto de hecho (el servicio
  objetivo a los intereses generales del art. 103.1, la misión de las Fuerzas y Cuerpos de
  seguridad del art. 104.1) quedan explicados en el docstring de la declaración que los recoge.

Simplificaciones:
* El tiempo se cuenta en días (`Dia`): el modelo no distingue horas dentro del día, de modo que
  «cuarenta y ocho horas» (art. 99.3) son dos días. Los dos meses del art. 99.5 no se convierten en
  una constante: se cuentan de fecha a fecha con el `Calendario` que recibe el proceso (Reglamento
  del Congreso, art. 90.1).
  Caso: una segunda votación de investidura a las veinticuatro horas de la primera cuenta como un día
  después; y una investidura que llega el día sesenta y uno desde la primera votación está dentro de
  plazo si los dos meses se cuentan de fecha a fecha (sesenta y dos días), y fuera si se cuentan como
  sesenta.
  Fuente: Reglamento del Congreso, arts. 171.5 (cuarenta y ocho horas), 172.2 (dos meses a partir de
  la primera votación) y 90.1 (plazos por días, hábiles; por meses, de fecha a fecha).
* Candidatos y diputados se identifican con números.
  Caso: dos candidatos distintos con el mismo número serían el mismo para el modelo; no tiene
  consecuencia jurídica, porque ningún precepto del título compara candidatos por su identidad.
  Fuente: ninguna necesaria, porque es una mera simplificación de modelado que no altera ningún
  resultado jurídico: los arts. 97-107 no atribuyen consecuencia alguna a la identidad personal del
  candidato o del diputado, solo a su condición (proponer, votar, ser propuesto) y a los votos que
  reúnen; basta con que sean distinguibles entre sí.
* Las remisiones a leyes de desarrollo se dejan como parámetro (campos `Bool` o `TipoNorma`): la
  Constitución fija la reserva, no el contenido.
  Caso: la reserva de ley del art. 98.4 se comprueba por el rango de la norma que regula el estatuto
  de los miembros del Gobierno, no por lo que esa norma diga: el contenido está en la Ley 50/1997 y
  en la Ley 3/2015.
  Fuente: Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el
  contenido se desarrolla en la Ley 50/1997, del Gobierno, y en la Ley 3/2015, de altos cargos.
-/

namespace LeyEspanola.CE.TituloIV

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 97: «ejerce la función ejecutiva y la potestad reglamentaria de acuerdo con la Constitución
  y las leyes». `true` = la disposición contraria a Derecho no es ejercicio válido de la potestad
  reglamentaria (lectura adoptada); `false` = lo es mientras no se anule, porque la ilegalidad solo se
  aprecia por los tribunales (art. 106.1 CE y art. 71.1.a LJCA).
  Caso: un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado todavía:
  con la lectura adoptada no es actuación válida; con la otra, sí lo es mientras esté vigente.
  Fuente: Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el «de
  acuerdo con» significa subordinación a la ley (art. 9.3), con control judicial del art. 106.1 por la
  vía contencioso-administrativa; no precisa los efectos de la ilegalidad sobre la validez. Ley 39/2015,
  arts. 39.1 (los actos se presumen válidos y producen efectos desde que se dictan), 47.1 (los actos son
  nulos de pleno derecho en los casos tasados que enumera), 47.2 (también son nulas de pleno derecho las
  disposiciones administrativas que vulneren la Constitución, las leyes u otras disposiciones de rango
  superior) y 48.1 (los actos que incurran en cualquier infracción del ordenamiento jurídico, incluso la
  desviación de poder, son anulables); arts. 37.1 y 37.2 (inderogabilidad singular: la resolución
  particular no puede vulnerar la disposición general y es nula si lo hace); LJCA, art. 71.1.a (la
  sentencia estimatoria declara no ser conforme a Derecho y anula la disposición o el acto).
  Simplificación: el modelo separa la disposición del acto singular, pero no la causa de la ilegalidad:
  los actos singulares con causa tasada de nulidad de pleno derecho del art. 47.1 de la Ley 39/2015, y
  los que vulneran un reglamento (art. 37.2), no se distinguen de los simplemente anulables y quedan
  como actuación válida hasta la anulación.
  Caso: un acto singular del Gobierno que lesiona un derecho fundamental (art. 47.1.a) o que contradice
  un reglamento (art. 37.2): la ley lo hace nulo de pleno derecho, pero el modelo lo trata como anulable
  y lo tiene por válido; un reglamento que vulnera una ley, en cambio, sí resulta inválido.
  Fuente: Ley 39/2015, arts. 37.1, 37.2, 47.1 y 48.1. -/
  laIlegalidadInvalidaPorSiMisma : Bool := true
  /-- Art. 99.3: la segunda votación de investidura se celebra «cuarenta y ocho horas después de la
  anterior». `true` = cabe también más tarde, porque las cuarenta y ocho horas son un plazo mínimo de
  reflexión (lectura adoptada por defecto); `false` = ha de celebrarse exactamente dos días después,
  que es la lectura literal estricta y se conserva para poder comprobarla.
  Caso: primera votación el martes y segunda el viernes: con `true`, adoptada por defecto, es la del
  art. 99.3, porque las cuarenta y ocho horas ya habían pasado; con `false`, no.
  Fuente: Reglamento del Congreso, art. 171.5 («se procederá a nueva votación cuarenta y ocho horas
  después de la anterior»); Sinopsis del art. 99
  (https://constitucion.congreso.es/detalle-articulo?numero=99): es un plazo mínimo, de reflexión, que
  la Presidencia debe fijar lo más cerca posible de él. -/
  segundaVotacionPuedeSerPosterior : Bool := true
  /-- Art. 102.2: «por traición o por cualquier delito contra la seguridad del Estado en el ejercicio
  de sus funciones». `true` = el inciso «en el ejercicio de sus funciones» alcanza también a la
  traición (lectura adoptada); `false` = alcanza solo al delito contra la seguridad del Estado.
  Caso: un ministro que entrega secretos oficiales después de dejar el cargo: con la lectura adoptada,
  la traición fuera de funciones no queda sujeta al requisito especial de acusación; con la otra, sí.
  Fuente: Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): «se
  exige que la eventual comisión del hecho delictivo por el miembro del Gobierno lo haya sido en el
  ejercicio de sus funciones como tal», enunciando la restricción para «un delito de traición o
  cualquier otro delito contra la seguridad del Estado en el ejercicio de sus funciones» (el inciso
  califica el bloque entero). El Reglamento del Congreso, art. 169, no aborda el inciso. -/
  elIncisoAlcanzaTambienALaTraicion : Bool := true
  /-- Art. 102.3: «La prerrogativa real de gracia no será aplicable a ninguno de los supuestos del
  presente artículo». `true` = la exclusión alcanza todo el artículo, también los demás delitos
  cometidos en el ejercicio de las funciones (lectura adoptada); `false` = solo alcanza a los delitos
  del apartado 2 (traición y delitos contra la seguridad del Estado).
  Caso: un ministro condenado por malversación de caudales en el ejercicio de su cargo: con la lectura
  adoptada no cabe indultarlo; con la otra, sí, porque el apartado 2 no nombra ese delito.
  Fuente: Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): el
  precepto dice «a ninguno de los supuestos del presente artículo» y el comentario oficial deja
  planteada la duda entre «cualquier supuesto de responsabilidad criminal» y la condena «por los
  delitos que se citan en el artículo 102.2»; STC 137/2025, de 26 de junio (BOE-A-2025-15939), FJ
  10.2, que al enjuiciar la amnistía recuerda que el art. 102.3 CE excluye la gracia respecto del
  Presidente y de los demás miembros del Gobierno, como garantía frente al poder de influir de los
  propios responsables. -/
  laGraciaSeExcluyeEnTodoElArticulo : Bool := true
  /-- Art. 103.3: «la ley regulará» el estatuto de los funcionarios. `true` = el decreto-ley satisface
  la reserva, porque tiene rango de ley (art. 86.1) (lectura adoptada); `false` = no la satisface,
  porque la reserva se entiende de ley formal y el decreto-ley no puede regular los elementos
  estructurales de una institución básica.
  Caso: un decreto-ley que regula el sistema de incompatibilidades de los funcionarios: con la
  lectura adoptada la reserva del art. 103.3 queda satisfecha; con la otra, no, y hace falta ley
  formal. Las peculiaridades del ejercicio del derecho de sindicación no sirven de ejemplo: inciden en
  el art. 28.1 y el decreto-ley no puede regular su régimen general (art. 86.1), límite que el modelo
  comprueba en `Ambito.regimenGeneralDeUnDerechoDelTituloI` (`TituloIII/Leyes.lean`), no en esta
  reserva.
  Fuente: Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la
  reserva «tiene un alcance relativo» (el reglamento puede complementar, dentro de límites), cita
  varias leyes que regulan la materia y no dice si el decreto-ley la satisface; Sinopsis del art. 86
  (https://constitucion.congreso.es/detalle-articulo?numero=86) y STC 60/1986, FJ 2: el decreto-ley no
  puede «realizar una regulación general ni sentar las líneas esenciales» de un derecho del Título I. -/
  decretoLeySatisfaceLaReservaDelArt103_3 : Bool := true
  /-- Art. 105: «la ley regulará» la audiencia de los ciudadanos, el acceso a archivos y registros y
  el procedimiento de producción de los actos. `true` = el decreto-ley satisface la reserva, porque
  tiene rango de ley (lectura adoptada); `false` = no la satisface, por la misma razón que en el art.
  103.3.
  Caso: un decreto-ley que fija el trámite de audiencia de un procedimiento administrativo: con la
  lectura adoptada la reserva queda satisfecha; con la otra, no.
  Fuente: Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): la
  Ley 19/2013, ordinaria, desarrolla el apartado b, y el legislador ha extendido la audiencia a
  anteproyectos y decretos-leyes; la Sinopsis no dice si el decreto-ley satisface la reserva. -/
  decretoLeySatisfaceLaReservaDelArt105 : Bool := true

/-! ## Art. 97: lo que el Gobierno dirige y ejerce -/

/-- [CE 97] Lo que el Gobierno dirige y las funciones que ejerce. -/
inductive FuncionGobierno where
  /-- Dirección de la política interior. -/
  | direccionPoliticaInterior
  /-- Dirección de la política exterior. -/
  | direccionPoliticaExterior
  /-- Dirección de la Administración civil. -/
  | direccionAdministracionCivil
  /-- Dirección de la Administración militar. -/
  | direccionAdministracionMilitar
  /-- Dirección de la defensa del Estado. -/
  | defensaDelEstado
  /-- Función ejecutiva. -/
  | funcionEjecutiva
  /-- Potestad reglamentaria. -/
  | potestadReglamentaria
  deriving Repr, DecidableEq

/-- [CE 97] El titular de todas esas funciones es el Gobierno. -/
def FuncionGobierno.Titular (_ : FuncionGobierno) : Organo := .gobierno

theorem titular_es_el_gobierno (f : FuncionGobierno) : f.Titular = .gobierno := rfl

example : FuncionGobierno.funcionEjecutiva.Titular = .gobierno := by decide
example : FuncionGobierno.potestadReglamentaria.Titular ≠ .cortesGenerales := by decide

/-- Actuación del Gobierno en ejercicio de la función ejecutiva o de la potestad reglamentaria. -/
structure Actuacion where
  /-- ¿Es una disposición reglamentaria, y no un acto singular de la función ejecutiva? -/
  esDisposicion : Bool
  /-- ¿Se ajusta a la Constitución y a las leyes? -/
  conformeADerecho : Bool
  deriving Repr, DecidableEq

/-- [CE 97] «Ejerce la función ejecutiva y la potestad reglamentaria de acuerdo con la Constitución y
las leyes»: la disposición que no se ajusta a Derecho no es ejercicio válido de la potestad
reglamentaria, mientras que el acto singular ilegal se presume válido (Ley 39/2015, arts. 39.1 y 48.1)
y solo lo aparta del ordenamiento la anulación del tribunal (art. 71.1.a LJCA).
Interpretación: el «de acuerdo con» se modela como condición de validez de la disposición; si la
ilegalidad la invalida por sí misma o solo tras el control judicial es el criterio
`laIlegalidadInvalidaPorSiMisma`. Ese criterio no decide nada en los actos singulares: no son
disposiciones.
Caso: un reglamento del Gobierno que contradice una ley y que ningún tribunal ha anulado: con la
lectura adoptada no es actuación válida; con la otra, sí lo es mientras no se anule. Una orden
ministerial que infringe un reglamento no deja de ser actuación válida para el modelo hasta que se
anula.
Fuente: Sinopsis del art. 97 (https://constitucion.congreso.es/detalle-articulo?numero=97): el «de
acuerdo con» significa subordinación a la ley (art. 9.3), con control judicial del art. 106.1 por la
vía contencioso-administrativa; la Sinopsis no precisa los efectos de la ilegalidad sobre la validez.
Ley 39/2015, arts. 39.1 (los actos se presumen válidos), 47.2 (las disposiciones administrativas que
vulneren la Constitución o las leyes son nulas de pleno derecho) y 48.1 (los actos que incurran en
cualquier infracción del ordenamiento jurídico, incluso la desviación de poder, son anulables); LJCA,
art. 71.1.a (la sentencia estimatoria declara no ser conforme a Derecho y anula la disposición o el
acto).
-/
def Actuacion.Valida (c : Criterios) (a : Actuacion) : Prop :=
  a.esDisposicion = false ∨ c.laIlegalidadInvalidaPorSiMisma = false ∨ a.conformeADerecho = true

instance (c : Criterios) (a : Actuacion) : Decidable (a.Valida c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Una disposición conforme a la Constitución y a las leyes es actuación válida. -/
example : Actuacion.Valida {} ⟨true, true⟩ := by decide
/-- Una disposición que no se ajusta a Derecho no lo es, aunque no la haya anulado ningún tribunal. -/
example : ¬ Actuacion.Valida {} ⟨true, false⟩ := by decide
/-- Un acto singular ilegal no se tiene por inválido: la ley lo presume válido y lo hace anulable, no
nulo de pleno derecho (arts. 39.1 y 48.1 de la Ley 39/2015). -/
example : Actuacion.Valida {} ⟨false, false⟩ := by decide
/-- Con la otra lectura, la disposición ilegal que aún no ha sido anulada sí es actuación válida. -/
example : Actuacion.Valida { laIlegalidadInvalidaPorSiMisma := false } ⟨true, false⟩ := by decide

/-- [CE 97] Una disposición reglamentaria que se aparta de la Constitución y de las leyes no es
ejercicio válido de la potestad reglamentaria: es nula de pleno derecho (Ley 39/2015, art. 47.2) aunque
ningún tribunal la haya anulado todavía. La hipótesis `hc` fija la lectura en la que la ilegalidad
invalida por sí misma; con la otra, el modelo admite la disposición ilegal mientras no se anule. -/
theorem disposicion_ilegal_no_valida (c : Criterios) (a : Actuacion)
    (he : a.esDisposicion = true) (hc : c.laIlegalidadInvalidaPorSiMisma = true)
    (h : a.conformeADerecho = false) : ¬ a.Valida c := by
  simp [Actuacion.Valida, he, hc, h]

/-- [CE 97] El acto singular no es disposición: aunque sea ilegal, la ley lo presume válido y lo deja
anulable (arts. 39.1 y 48.1 de la Ley 39/2015), de modo que su ilegalidad no lo invalida por sí sola. -/
theorem acto_singular_no_se_invalida_por_su_ilegalidad (c : Criterios) (a : Actuacion)
    (he : a.esDisposicion = false) : a.Valida c :=
  Or.inl he

/-! ## Art. 98: composición y estatuto del Gobierno -/

/-- [CE 98.1] Miembros del Gobierno. -/
inductive MiembroGobierno where
  | presidente
  | vicepresidente
  | ministro
  /-- Los demás miembros que establezca la ley. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 98.1] Miembros cuya presencia exige el artículo: el Presidente y los Ministros; los
Vicepresidentes lo son «en su caso» y los demás miembros dependen de lo que establezca la ley. -/
def MiembroGobierno.Necesario : MiembroGobierno → Bool
  | .presidente | .ministro => true
  | .vicepresidente | .otro => false

example : MiembroGobierno.presidente.Necesario = true := by decide
example : MiembroGobierno.vicepresidente.Necesario = false := by decide

/-- Composición de un Gobierno. -/
structure Composicion where
  /-- ¿Hay Presidente? -/
  presidente : Bool
  /-- Número de Vicepresidentes. -/
  vicepresidentes : Nat
  /-- Número de Ministros. -/
  ministros : Nat
  /-- Número de los demás miembros del art. 98.1. -/
  otros : Nat
  deriving Repr, DecidableEq

/-- [CE 98.1] Composición válida: Presidente y Ministros; los Vicepresidentes son «en su caso» y los
demás miembros solo si los establece la ley.
Interpretación: los Ministros figuran en la enumeración sin condición, de modo que un Gobierno sin
ningún Ministro no es el del art. 98.1.
Caso: un Gobierno de Presidente y Vicepresidentes, sin ningún Ministro, no es válido; con un solo
Ministro, sí.
Fuente: Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98), que llama
miembros «necesarios» al Presidente y a los Ministros; Ley 50/1997, art. 1.2: el Gobierno «se compone
del Presidente, del Vicepresidente o Vicepresidentes, en su caso, y de los Ministros». -/
def Composicion.Valida (c : Composicion) (leyEstableceOtros : Bool) : Prop :=
  c.presidente = true ∧ 0 < c.ministros ∧ (c.otros = 0 ∨ leyEstableceOtros = true)

instance (c : Composicion) (l : Bool) : Decidable (c.Valida l) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : Composicion.Valida ⟨true, 0, 1, 0⟩ false := by decide
example : Composicion.Valida ⟨true, 4, 18, 2⟩ true := by decide
example : ¬ Composicion.Valida ⟨false, 0, 1, 0⟩ true := by decide
example : ¬ Composicion.Valida ⟨true, 0, 1, 2⟩ false := by decide

/-- [CE 98.2] El Presidente dirige la acción del Gobierno y coordina las funciones de los demás
miembros. -/
def DirigeYCoordina : MiembroGobierno → Prop
  | .presidente => True
  | _ => False

instance : DecidablePred DirigeYCoordina := fun m => by
  cases m <;> simp only [DirigeYCoordina] <;> infer_instance

example : DirigeYCoordina .presidente := by decide
example : ¬ DirigeYCoordina .ministro := by decide

/-- [CE 98.2] Decisiones del Presidente respecto de los demás miembros. -/
inductive DecisionPresidente where
  /-- Directriz de dirección o coordinación. -/
  | directriz
  /-- Sustitución del miembro en su gestión. -/
  | sustitucion
  deriving Repr, DecidableEq

/-- [CE 98.2] La dirección y la coordinación se ejercen «sin perjuicio de la competencia y
responsabilidad directa de éstos en su gestión»: el Presidente puede dar directrices, pero no
sustituir al miembro titular en su gestión.
Interpretación: «sin perjuicio» se modela como límite a la coordinación; el cese y la separación del
miembro tienen su cauce en los arts. 100 y 101.1 y no son «sustitución en la gestión».
Caso: el Presidente firma él mismo una orden ministerial de Hacienda en lugar del Ministro: el modelo
lo rechaza, porque la competencia sobre el departamento es del titular; si el Presidente lo separa
(art. 100), no lo sustituye y el modelo nada objeta.
Fuente: Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98): la
dirección se entiende «sin perjuicio de la competencia y responsabilidad directa de éstos en su
gestión», y los Ministros son superiores jerárquicos de sus departamentos; la Sinopsis no afirma que
la sustitución esté expresamente prohibida. -/
def DecisionPresidente.Admite : DecisionPresidente → Prop
  | .directriz => True
  | .sustitucion => False

instance : DecidablePred DecisionPresidente.Admite := fun d => by
  cases d <;> simp only [DecisionPresidente.Admite] <;> infer_instance

example : DecisionPresidente.Admite .directriz := by decide
example : ¬ DecisionPresidente.Admite .sustitucion := by decide

/-- [CE 98.3] Actividades que un miembro del Gobierno podría sumar a su cargo. -/
inductive ActividadAdicional where
  /-- Función representativa propia del mandato parlamentario. -/
  | mandatoParlamentario
  /-- Otra función representativa. -/
  | otraFuncionRepresentativa
  /-- Función pública que deriva de su cargo. -/
  | funcionDerivadaDelCargo
  /-- Cualquier otra función pública. -/
  | otraFuncionPublica
  | actividadProfesional
  | actividadMercantil
  deriving Repr, DecidableEq

/-- [CE 98.3] Solo son compatibles el mandato parlamentario y la función pública que deriva del
cargo; no lo son las demás funciones representativas, cualquier otra función pública, la actividad
profesional ni la mercantil. -/
def ActividadAdicional.Compatible : ActividadAdicional → Prop
  | .mandatoParlamentario | .funcionDerivadaDelCargo => True
  | _ => False

instance : DecidablePred ActividadAdicional.Compatible := fun a => by
  cases a <;> simp only [ActividadAdicional.Compatible] <;> infer_instance

example : ActividadAdicional.Compatible .mandatoParlamentario := by decide
example : ¬ ActividadAdicional.Compatible .actividadMercantil := by decide
example : ¬ ActividadAdicional.Compatible .otraFuncionPublica := by decide

/-- [CE 98.3] Ningún miembro del Gobierno puede ejercer una actividad mercantil, aunque sea
compatible con el mandato parlamentario. -/
theorem mercantil_incompatible :
    ¬ ActividadAdicional.Compatible .actividadMercantil ∧
      ActividadAdicional.Compatible .mandatoParlamentario := by
  decide

/-- [CE 98.4] El estatuto y las incompatibilidades de los miembros del Gobierno se regulan por ley: la
materia está reservada a la ley, de modo que un reglamento no basta.
Interpretación: el precepto dice «la ley» sin calificarla de orgánica, de modo que la reserva se
satisface tanto con ley ordinaria como con ley orgánica, y el modelo no excluye ninguna de las dos.
La ley ha de ser estatal: ni una ley autonómica ni un Estatuto de Autonomía regulan el estatuto de
los miembros del Gobierno de la Nación (arts. 97, 98 y 149.1.1). `satisfaceReservaDeLey` admite
también el decreto-ley, con el límite del art. 86.1: no puede regular los elementos estructurales de
las instituciones básicas del Estado (STC 60/1986, que solo admite aspectos parciales); ese límite se
comprueba en `Ambito.Vedado` (`TituloIII/Leyes.lean`), no aquí.
Caso: un real decreto o una ley autonómica que fijen las incompatibilidades de los Ministros no
bastan; una ley ordinaria estatal sí.
Fuente: Sinopsis del art. 98 (https://constitucion.congreso.es/detalle-articulo?numero=98): el
Anteproyecto preveía ley orgánica y el texto definitivo dice solo «la ley»; el estatuto está en los
arts. 11 a 14 de la Ley 50/1997 y las incompatibilidades en la Ley 3/2015. STC 60/1986, FJ 2, citada
por la Sinopsis del art. 86; carácter estatal de la ley, arts. 97, 98 y 149.1.1 CE. -/
def ReservaEstatutoMiembros (t : TipoNorma) : Prop :=
  t.satisfaceReservaDeLey = true ∧ t ≠ .leyAutonomica ∧ t ≠ .estatutoAutonomia

instance (t : TipoNorma) : Decidable (ReservaEstatutoMiembros t) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : ReservaEstatutoMiembros .leyOrdinaria := by decide
example : ReservaEstatutoMiembros .leyOrganica := by decide
example : ¬ ReservaEstatutoMiembros .reglamento := by decide
example : ¬ ReservaEstatutoMiembros .leyAutonomica := by decide
example : ¬ ReservaEstatutoMiembros .estatutoAutonomia := by decide

/-! ## Art. 99: investidura del Presidente del Gobierno -/

/-- Candidato a la Presidencia del Gobierno. Se identifica con un número. -/
abbrev Candidato := Nat

/-- [CE 99.1] Ocasión de la propuesta del Rey. -/
inductive Ocasion where
  /-- Después de cada renovación del Congreso de los Diputados. -/
  | renovacionCongreso
  /-- Los demás supuestos constitucionales en que así proceda; la Constitución no los enumera
  (entre ellos, la dimisión tras negar la confianza, [CE 114.1]). -/
  | otrosSupuestos
  deriving Repr, DecidableEq

/-- Propuesta de candidato a la Presidencia del Gobierno ([CE 99.1]). -/
structure PropuestaReal where
  ocasion : Ocasion
  /-- ¿Hubo consulta previa con los representantes designados por los grupos políticos con
  representación parlamentaria? -/
  consultaGrupos : Bool
  /-- ¿Se cursó a través del Presidente del Congreso? -/
  aTravesPresidenteCongreso : Bool
  deriving Repr, DecidableEq

/-- [CE 99.1] La propuesta se hace previa consulta con los representantes designados por los grupos
políticos con representación parlamentaria y a través del Presidente del Congreso. -/
def PropuestaReal.Conforme (p : PropuestaReal) : Prop :=
  p.consultaGrupos = true ∧ p.aTravesPresidenteCongreso = true

instance (p : PropuestaReal) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PropuestaReal.Conforme ⟨.renovacionCongreso, true, true⟩ := by decide
example : ¬ PropuestaReal.Conforme ⟨.renovacionCongreso, false, true⟩ := by decide

/-- [CE 99.1] Solo el Rey propone el candidato a la Presidencia del Gobierno. -/
def PuedeProponerCandidato (o : Organo) : Prop := o = .rey

instance (o : Organo) : Decidable (PuedeProponerCandidato o) :=
  inferInstanceAs (Decidable (_ = _))

example : PuedeProponerCandidato .rey := by decide
example : ¬ PuedeProponerCandidato .presidenteGobierno := by decide

/-- [CE 99.2] El candidato expone ante el Congreso de los Diputados el programa político del Gobierno
que pretende formar y solicita la confianza de la Cámara. -/
structure Exposicion where
  camara : Camara
  /-- ¿Expuso el programa político? -/
  exponePrograma : Bool
  /-- ¿Solicitó la confianza de la Cámara? -/
  solicitaConfianza : Bool
  deriving Repr, DecidableEq

/-- [CE 99.2] La confianza se pide al Congreso tras exponer el programa. -/
def Exposicion.Conforme (e : Exposicion) : Prop :=
  e.camara = .congreso ∧ e.exponePrograma = true ∧ e.solicitaConfianza = true

instance (e : Exposicion) : Decidable e.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : Exposicion.Conforme ⟨.congreso, true, true⟩ := by decide
example : ¬ Exposicion.Conforme ⟨.senado, true, true⟩ := by decide
example : ¬ Exposicion.Conforme ⟨.congreso, true, false⟩ := by decide

/-- [CE 99.3] Orden de la votación sobre una misma propuesta. -/
inductive OrdenVotacion where
  /-- Primera votación. -/
  | primera
  /-- Segunda votación, cuarenta y ocho horas después de la anterior. -/
  | segunda
  deriving Repr, DecidableEq

/-- [CE 99.3] Mayoría que exige cada votación: absoluta de los miembros del Congreso en la primera,
simple en la segunda. -/
def OrdenVotacion.MayoriaRequerida : OrdenVotacion → Mayoria
  | .primera => Mayoria.absoluta
  | .segunda => Mayoria.simple

/-- Una votación de investidura. -/
structure VotacionInvestidura where
  candidato : Candidato
  orden : OrdenVotacion
  /-- Día de la votación. -/
  dia : Dia
  votos : Votacion
  deriving Repr, DecidableEq

/-- [CE 99.3] La votación otorga la confianza si alcanza la mayoría que corresponde a su orden. -/
def VotacionInvestidura.OtorgaConfianza (v : VotacionInvestidura) : Prop :=
  v.orden.MayoriaRequerida.Alcanza v.votos

instance (v : VotacionInvestidura) : Decidable v.OtorgaConfianza := by
  unfold VotacionInvestidura.OtorgaConfianza
  infer_instance

/-- Primera votación con 176 diputados a favor de 350: mayoría absoluta. -/
example :
    (⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ :
      VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Con 175 a favor y 175 en contra no hay mayoría absoluta en la primera votación. -/
example :
    ¬ (⟨0, .primera, 0, { miembros := 350, aFavor := 175, enContra := 175 }⟩ :
        VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Con 160 a favor y 100 en contra hay mayoría simple, pero no absoluta: en la primera votación no
basta. -/
example :
    ¬ (⟨0, .primera, 0, { miembros := 350, aFavor := 160, enContra := 100 }⟩ :
        VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Esa misma votación otorga la confianza en la segunda votación, donde basta la mayoría simple. -/
example :
    (⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 100 }⟩ :
      VotacionInvestidura).OtorgaConfianza := by
  decide

/-- Una propuesta de candidato y las votaciones que recaen sobre ella. -/
structure Propuesta where
  /-- [CE 99.1] Candidato propuesto por el Rey. -/
  candidato : Candidato
  /-- [CE 99.3] Primera votación, por mayoría absoluta. -/
  primera : VotacionInvestidura
  /-- [CE 99.3] Segunda votación, cuarenta y ocho horas después, si la primera no alcanzó la mayoría
  absoluta. -/
  segunda : List VotacionInvestidura := []
  deriving Repr

/-- [CE 99.3] La segunda votación versa sobre la misma propuesta y se somete cuarenta y ocho horas —
dos días— después de la anterior, y solo si esta no alcanzó la mayoría absoluta.
Interpretación: se cuenta en días, de modo que cuarenta y ocho horas son dos días, porque el modelo no
distingue horas dentro del día (el Reglamento del Congreso, art. 171.5, habla de horas, y su art. 90.1
solo rige para los plazos señalados por días). Si la segunda votación ha de ser exactamente dos días
después o cabe más tarde es el criterio `segundaVotacionPuedeSerPosterior`.
Caso: primera votación el martes y segunda el viernes: con la lectura adoptada (plazo mínimo) es la del
art. 99.3; con la literal estricta, no, porque no es exactamente dos días después.
Fuente: Reglamento del Congreso, art. 171.5; Sinopsis del art. 99
(https://constitucion.congreso.es/detalle-articulo?numero=99): es un plazo mínimo, de reflexión, que la
Presidencia debe fijar lo más cerca posible de él. -/
def Propuesta.SegundaConforme (c : Criterios) (p : Propuesta) : Prop :=
  ∀ s ∈ p.segunda,
    s.candidato = p.candidato ∧ s.orden = .segunda ∧
      (if c.segundaVotacionPuedeSerPosterior then p.primera.dia + 2 ≤ s.dia
        else s.dia = p.primera.dia + 2) ∧
      ¬ Mayoria.absoluta.Alcanza p.primera.votos

instance (c : Criterios) (p : Propuesta) : Decidable (p.SegundaConforme c) := by
  unfold Propuesta.SegundaConforme
  infer_instance

/-- [CE 99.3] Propuesta con una segunda votación conforme. -/
example :
    Propuesta.SegundaConforme {}
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- La segunda votación no puede celebrarse al día siguiente: las cuarenta y ocho horas son un plazo
mínimo de reflexión. -/
example :
    ¬ Propuesta.SegundaConforme {}
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 1, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- Con la lectura adoptada, las cuarenta y ocho horas son un plazo mínimo: la segunda votación tres
días después sigue siendo la del art. 99.3. -/
example :
    Propuesta.SegundaConforme {}
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 3, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- Con la lectura literal estricta, la segunda votación ha de celebrarse exactamente dos días después:
la decisión no es indiferente. -/
example :
    ¬ Propuesta.SegundaConforme { segundaVotacionPuedeSerPosterior := false }
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 3, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- [CE 99.3] Propuesta coherente: la primera votación es la primera de la propuesta y recae sobre el
candidato propuesto; hay como mucho una segunda votación, que ha de cumplir el art. 99.3.
Interpretación: la segunda votación versa sobre «la misma propuesta», de modo que ha de recaer sobre el
candidato propuesto y no sobre otro.
Caso: primera votación sobre el candidato A y segunda sobre el B: no es «la misma propuesta», y hay que
tramitar una propuesta sucesiva tras las dos votaciones.
Fuente: CE 99.3 y Reglamento del Congreso, arts. 171.5 y 172.1: agotadas las dos votaciones sin
confianza «se tramitarán sucesivas propuestas». -/
def Propuesta.Coherente (c : Criterios) (p : Propuesta) : Prop :=
  p.primera.orden = .primera ∧ p.primera.candidato = p.candidato ∧ p.segunda.length ≤ 1 ∧
    p.SegundaConforme c

instance (c : Criterios) (p : Propuesta) : Decidable (p.Coherente c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Una propuesta con una sola segunda votación, dos días después y tras fallar la primera: coherente.
-/
example :
    Propuesta.Coherente {}
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- Una primera votación que recae sobre otro candidato distinto del propuesto no es la del art. 99.3.
-/
example :
    ¬ Propuesta.Coherente {}
        { candidato := 0
          primera := ⟨5, .primera, 0, { miembros := 350, aFavor := 200, enContra := 100 }⟩ } := by
  decide

/-- Dos segundas votaciones sobre la misma propuesta: no es la del art. 99.3. -/
example :
    ¬ Propuesta.Coherente {}
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda :=
            [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩,
             ⟨0, .segunda, 4, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- [CE 99.3] En una propuesta coherente, si la confianza se obtuvo en la segunda votación, la primera
no había alcanzado la mayoría absoluta. -/
theorem segunda_solo_tras_fallar_la_primera (c : Criterios) (p : Propuesta) (hc : p.Coherente c)
    (h : ∃ s ∈ p.segunda, s.OtorgaConfianza) : ¬ Mayoria.absoluta.Alcanza p.primera.votos := by
  obtain ⟨s, hs, _⟩ := h
  exact (hc.2.2.2 s hs).2.2.2

/-- [CE 99.3] La confianza se otorga por mayoría absoluta en la primera votación o, fallida esta,
por mayoría simple en la segunda.
Interpretación: solo cuentan las votaciones del art. 99.3, de modo que una segunda votación celebrada
antes de las cuarenta y ocho horas o sobre otro candidato no otorga la confianza. La base de las
mayorías es la de los diputados de pleno derecho en el momento de la votación y no el número legal de
escaños: es lo que documenta el campo `miembros` de `Votacion`.
Caso: un Congreso de 350 escaños con tres diputados suspendidos que no votan: la mayoría absoluta se
mide sobre 347 (hacen falta 174 votos) y no sobre 350 (176).
Fuente: Sinopsis del art. 113 (https://constitucion.congreso.es/detalle-articulo?numero=113): la
mayoría absoluta «debe calcularse sobre el número efectivo, y no sobre el teórico, de diputados» y
«siempre sobre los Diputados de pleno derecho»; Reglamento del Congreso, arts. 171.5 y 172.1. -/
def Propuesta.ObtuvoConfianza (c : Criterios) (p : Propuesta) : Prop :=
  p.Coherente c ∧ (p.primera.OtorgaConfianza ∨ ∃ s ∈ p.segunda, s.OtorgaConfianza)

instance (c : Criterios) (p : Propuesta) : Decidable (p.ObtuvoConfianza c) := by
  unfold Propuesta.ObtuvoConfianza
  infer_instance

/-- Investidura por mayoría absoluta en la primera votación. -/
example :
    Propuesta.ObtuvoConfianza {}
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ } := by
  decide

/-- Investidura por mayoría simple en la segunda votación. -/
example :
    Propuesta.ObtuvoConfianza {}
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- Dos votaciones fallidas: no hay investidura y se tramitan sucesivas propuestas ([CE 99.4]). -/
example :
    ¬ Propuesta.ObtuvoConfianza {}
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] } := by
  decide

/-- Una segunda votación a las veinticuatro horas no es la del art. 99.3: no otorga la confianza. -/
example :
    ¬ Propuesta.ObtuvoConfianza {}
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 1, { miembros := 350, aFavor := 180, enContra := 160 }⟩] } := by
  decide

/-- La misma votación no basta en la primera vuelta y sí en la segunda: es el efecto del art. 99.3. -/
theorem misma_votacion_segun_orden (c : Candidato) (d : Dia) (votos : Votacion)
    (hs : Mayoria.simple.Alcanza votos) (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    (⟨c, .segunda, d, votos⟩ : VotacionInvestidura).OtorgaConfianza ∧
      ¬ (⟨c, .primera, d, votos⟩ : VotacionInvestidura).OtorgaConfianza := by
  refine ⟨?_, ?_⟩
  · simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using hs
  · simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using ha

/-- [CE 99.3] Sin mayoría absoluta en la primera votación, esta no otorga la confianza. -/
theorem primera_sin_absoluta_no_otorga (c : Candidato) (d : Dia) (votos : Votacion)
    (ha : ¬ Mayoria.absoluta.Alcanza votos) :
    ¬ (⟨c, .primera, d, votos⟩ : VotacionInvestidura).OtorgaConfianza := by
  simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using ha

/-- [CE 99.3] Investir en la primera votación exige la mayoría absoluta de los miembros del Congreso:
la mayoría simple solo basta cuarenta y ocho horas después. -/
theorem primera_vuelta_exige_absoluta (c : Candidato) (d : Dia) (votos : Votacion)
    (h : (⟨c, .primera, d, votos⟩ : VotacionInvestidura).OtorgaConfianza) :
    Mayoria.absoluta.Alcanza votos := by
  simpa [VotacionInvestidura.OtorgaConfianza, OrdenVotacion.MayoriaRequerida] using h

/-- [CE 99.3] [CE 99.4] Efecto de una propuesta sobre la investidura. -/
inductive EfectoConfianza where
  /-- El Rey nombra Presidente al candidato. -/
  | nombradoPresidente (c : Candidato)
  /-- Fallada la primera votación y pendiente la segunda: se somete la misma propuesta a nueva
  votación cuarenta y ocho horas después ([CE 99.3]). -/
  | nuevaVotacion
  /-- Agotadas las dos votaciones sin confianza: se tramitan sucesivas propuestas ([CE 99.4]). -/
  | sucesivasPropuestas
  deriving Repr, DecidableEq

/-- [CE 99.3] [CE 99.4] Otorgada la confianza, el Rey nombra Presidente al candidato; si la primera
votación falló y la segunda está pendiente, procede la nueva votación; y si se efectuaron las dos sin
confianza, se tramitan sucesivas propuestas. -/
def EfectoConfianza.De (c : Criterios) (p : Propuesta) : EfectoConfianza :=
  if p.ObtuvoConfianza c then .nombradoPresidente p.candidato
  else if p.segunda.length = 0 then .nuevaVotacion
  else .sucesivasPropuestas

/-- [CE 99.3] Una propuesta que obtiene la confianza hace Presidente a su candidato. -/
theorem confianza_hace_presidente (c : Criterios) (p : Propuesta) (h : p.ObtuvoConfianza c) :
    EfectoConfianza.De c p = .nombradoPresidente p.candidato := by
  simp [EfectoConfianza.De, h]

/-- [CE 99.3] Fallada la primera votación y pendiente la segunda, no se pasa a sucesivas propuestas: se
somete la misma propuesta a nueva votación. -/
theorem sin_segunda_votacion_hay_nueva_votacion (c : Criterios) (p : Propuesta)
    (hs : p.segunda = []) (h : ¬ p.ObtuvoConfianza c) :
    EfectoConfianza.De c p = .nuevaVotacion := by
  have hl : p.segunda.length = 0 := by simp [hs]
  simp [EfectoConfianza.De, h, hl]

/-- [CE 99.3] [CE 99.4] `HechasLasDosVotaciones p`: la propuesta celebró las dos votaciones del
art. 99.3. -/
def Propuesta.HechasLasDosVotaciones (p : Propuesta) : Prop :=
  p.primera.orden = .primera ∧ p.segunda.length = 1

instance (p : Propuesta) : Decidable p.HechasLasDosVotaciones :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 99.4] Propuesta fallida: se efectuaron las dos votaciones del art. 99.3 y no otorgaron la
confianza. Es el supuesto que el art. 99.4 exige para tramitar sucesivas propuestas. -/
def Propuesta.Fallida (c : Criterios) (p : Propuesta) : Prop :=
  p.HechasLasDosVotaciones ∧ ¬ p.ObtuvoConfianza c

instance (c : Criterios) (p : Propuesta) : Decidable (p.Fallida c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 99.4] Efectuadas las dos votaciones sin confianza, se tramitan sucesivas propuestas. -/
theorem votaciones_agotadas_sucesivas (c : Criterios) (p : Propuesta) (h : p.Fallida c) :
    EfectoConfianza.De c p = .sucesivasPropuestas := by
  have hl : ¬ p.segunda.length = 0 := by have := h.1.2; omega
  simp [EfectoConfianza.De, h.2, hl]

/-- [CE 99.4] Sucesión de propuestas: cada propuesta posterior presupone que la anterior efectuó las
dos votaciones del art. 99.3 sin obtener la confianza. -/
def sucesionConforme (c : Criterios) : List Propuesta → Bool
  | [] => true
  | [_] => true
  | p :: q :: resto => decide (p.Fallida c) && sucesionConforme c (q :: resto)

/-- Proceso de investidura: la primera propuesta, las sucesivas y el desenlace del art. 99.5. -/
structure Proceso where
  /-- [CE 99.1] Primera propuesta: la que hace el Rey tras la consulta. -/
  primera : Propuesta
  /-- [CE 99.4] Propuestas sucesivas, en el orden en que se tramitan. -/
  sucesivas : List Propuesta := []
  /-- [CE 99.5] ¿Disolvió el Rey ambas Cámaras? -/
  disolucion : Bool := false
  /-- [CE 99.5] ¿Se convocaron nuevas elecciones? -/
  convocatoria : Bool := false
  /-- [CE 99.5] ¿Refrendó la convocatoria el Presidente del Congreso? -/
  refrendo : Bool := false
  deriving Repr

/-- Todas las propuestas del proceso, en orden. -/
def Proceso.propuestas (pr : Proceso) : List Propuesta := pr.primera :: pr.sucesivas

/-- [CE 99.4] La sucesión de propuestas es conforme si cada una se tramita «en la forma prevista en los
apartados anteriores» —es decir, es coherente con el art. 99.3— y ninguna de las sucesivas sigue a una
propuesta que no haya efectuado las dos votaciones sin obtener la confianza. -/
def Proceso.PropuestasSucesivas (c : Criterios) (pr : Proceso) : Prop :=
  sucesionConforme c pr.propuestas = true ∧ ∀ p ∈ pr.propuestas, p.Coherente c

instance (c : Criterios) (pr : Proceso) : Decidable (pr.PropuestasSucesivas c) := by
  unfold Proceso.PropuestasSucesivas
  infer_instance

/-- Dos propuestas fallidas —cada una con sus dos votaciones— se suceden conforme al art. 99.4. -/
example :
    Proceso.PropuestasSucesivas {}
      { primera :=
          { candidato := 0
            primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
            segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] }
        sucesivas :=
          [{ candidato := 1
             primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩
             segunda := [⟨1, .segunda, 32, { miembros := 350, aFavor := 130, enContra := 220 }⟩] }] } := by
  decide

/-- Si la primera propuesta obtuvo la confianza, no cabe tramitar una segunda: con 176 diputados a
favor ya hay investidura. -/
example :
    ¬ Proceso.PropuestasSucesivas {}
        { primera :=
            { candidato := 0
              primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 176, enContra := 174 }⟩ }
          sucesivas :=
            [{ candidato := 1
               primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }] } := by
  decide

/-- Con solo la primera votación no se pasa a las sucesivas: el art. 99.4 exige que se hayan efectuado
las dos votaciones del art. 99.3. -/
example :
    ¬ Proceso.PropuestasSucesivas {}
        { primera :=
            { candidato := 0
              primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩ }
          sucesivas :=
            [{ candidato := 1
               primera := ⟨1, .primera, 30, { miembros := 350, aFavor := 120, enContra := 230 }⟩ }] } := by
  decide

/-- [CE 99.5] `ConfianzaHasta p fin`: la propuesta obtuvo la confianza en una votación celebrada no
después del día `fin`. Se mira el día de la votación que la otorga —la primera o la segunda—, no el de
la primera votación de la propuesta. La coherencia de la propuesta se aprecia con el criterio del
art. 99.3. -/
def Propuesta.ConfianzaHasta (c : Criterios) (p : Propuesta) (fin : Dia) : Prop :=
  p.Coherente c ∧
    ((p.primera.OtorgaConfianza ∧ p.primera.dia ≤ fin) ∨
      ∃ s ∈ p.segunda, s.OtorgaConfianza ∧ s.dia ≤ fin)

instance (c : Criterios) (p : Propuesta) (fin : Dia) : Decidable (p.ConfianzaHasta c fin) := by
  unfold Propuesta.ConfianzaHasta
  infer_instance

/-- [CE 99.5] Vencimiento de los dos meses contados «a partir de la primera votación de investidura»:
se cuentan de fecha a fecha con el `Calendario` que se pasa (Reglamento del Congreso, art. 90.1).
Interpretación: el plazo se cuenta desde la primera votación de investidura del proceso, no desde la
última propuesta tramitada; los dos meses se miden de fecha a fecha y no como un número fijo de días.
Caso: primera votación el 1 de enero de un año no bisiesto: el plazo acaba el 1 de marzo, cincuenta y
nueve días después; si la primera votación es el 1 de julio, acaba el 1 de septiembre, sesenta y dos
días después.
Fuente: Reglamento del Congreso, art. 172.2 (dos meses a partir de la primera votación de investidura)
y art. 90.1 (los plazos por meses se cuentan de fecha a fecha). -/
def Proceso.finDelPlazoDeInvestidura (pr : Proceso) (cal : Calendario) : Dia :=
  cal.masMeses pr.primera.primera.dia 2

/-- [CE 99.5] Transcurrido el plazo de dos meses contado «a partir de la primera votación de
investidura» sin que ningún candidato hubiera obtenido la confianza del Congreso, procede la disolución
de ambas Cámaras y la convocatoria de nuevas elecciones.
`cal` es el calendario con que se cuentan esos dos meses de fecha a fecha y `hoy` el día en que se
aprecia que el plazo ha transcurrido: sin él no puede decirse que haya vencido.
Interpretación: una investidura posterior al vencimiento no impide la disolución, porque al vencer el
plazo ningún candidato había obtenido la confianza.
Caso: primera votación el 1 de julio y confianza de otra candidatura el 1 de septiembre: de fecha a
fecha los dos meses acaban ese mismo día y no procede disolver; contados sesenta días, el plazo habría
vencido el 30 de agosto y procedería disolver antes de esa investidura.
Fuente: Reglamento del Congreso, arts. 90.1 y 172.2; Sinopsis del art. 99
(https://constitucion.congreso.es/detalle-articulo?numero=99), que no fija el método de cómputo. -/
def Proceso.ProcedeDisolucion (c : Criterios) (pr : Proceso) (cal : Calendario) (hoy : Dia) : Prop :=
  pr.finDelPlazoDeInvestidura cal < hoy ∧
    ∀ p ∈ pr.propuestas, ¬ p.ConfianzaHasta c (pr.finDelPlazoDeInvestidura cal)

instance (c : Criterios) (pr : Proceso) (cal : Calendario) (hoy : Dia) :
    Decidable (pr.ProcedeDisolucion c cal hoy) := by
  unfold Proceso.ProcedeDisolucion
  infer_instance

/-- [CE 99.5] Ejecución de la disolución: el Rey disuelve ambas Cámaras, convoca nuevas elecciones y la
convocatoria va refrendada por el Presidente del Congreso. -/
def Proceso.DisolucionConforme (pr : Proceso) : Prop :=
  pr.disolucion = true ∧ pr.convocatoria = true ∧ pr.refrendo = true

instance (pr : Proceso) : Decidable pr.DisolucionConforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Proceso con una primera propuesta fallida en sus dos votaciones —días 0 y 2— y una segunda cuya
primera votación falla el día 59 y cuya segunda obtiene la confianza el día 61. -/
def procesoConConfianzaFueraDePlazo : Proceso :=
  { primera :=
      { candidato := 0
        primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] }
    sucesivas :=
      [{ candidato := 1
         primera := ⟨1, .primera, 59, { miembros := 350, aFavor := 130, enContra := 220 }⟩
         segunda := [⟨1, .segunda, 61, { miembros := 350, aFavor := 180, enContra := 160 }⟩] }]
    disolucion := true
    convocatoria := true
    refrendo := true }

/-- Calendario de ejemplo de un año no bisiesto numerado desde el 1 de enero (día 0): los meses se
cuentan de fecha a fecha, de modo que dos meses desde el 1 de enero acaban el 1 de marzo (día 59) y
desde el 1 de julio, el 1 de septiembre (día 243). Sirve para comprobar el cómputo del art. 99.5. -/
def deFechaAFecha : Calendario where
  habil _ := true
  masMeses d m := if m = 2 ∧ d = 0 then 59 else if m = 2 ∧ d = 181 then 243 else d + 30 * m

/-- Los dos meses del art. 99.5, «de fecha a fecha»: cincuenta y nueve días desde el 1 de enero y
sesenta y dos desde el 1 de julio (del día 181 al 243). -/
example : deFechaAFecha.masMeses 0 2 = 59 ∧ deFechaAFecha.masMeses 181 2 = 181 + 62 := by decide

/-- Calendario de ejemplo con meses de cuarenta y cinco días: dos meses son noventa días. -/
def deMesesLargos : Calendario where
  habil _ := true
  masMeses d m := d + 45 * m

/-- De fecha a fecha, los dos meses desde la primera votación (día 0 = 1 de enero) acaban el día 59, de
modo que la confianza del día 61 llega fuera de plazo: procede la disolución. -/
example : procesoConConfianzaFueraDePlazo.ProcedeDisolucion {} deFechaAFecha 60 := by
  decide

/-- Si el cómputo de los dos meses diera noventa días, la confianza del día 61 estaría dentro de plazo y
no procedería la disolución: el calendario cambia el resultado. -/
example : ¬ procesoConConfianzaFueraDePlazo.ProcedeDisolucion {} deMesesLargos 92 := by
  decide

/-- Sin que el plazo haya transcurrido no procede la disolución, aunque no haya habido investidura. -/
example : ¬ procesoConConfianzaFueraDePlazo.ProcedeDisolucion {} deFechaAFecha 59 := by
  decide

/-- La procedencia de la disolución y su ejecución conforme son cuestiones distintas: aquí procede,
pero falta el refrendo. -/
example :
    procesoConConfianzaFueraDePlazo.ProcedeDisolucion {} deFechaAFecha 60 ∧
      ¬ { procesoConConfianzaFueraDePlazo with refrendo := false }.DisolucionConforme := by
  decide

/-- Proceso cuya primera votación de investidura es el 1 de julio (día 181) y en el que la confianza
llega el 1 de septiembre (día 243), con una segunda propuesta. -/
def procesoIniciadoEl1DeJulio : Proceso :=
  { primera :=
      { candidato := 0
        primera := ⟨0, .primera, 181, { miembros := 350, aFavor := 130, enContra := 220 }⟩
        segunda := [⟨0, .segunda, 183, { miembros := 350, aFavor := 160, enContra := 190 }⟩] }
    sucesivas :=
      [{ candidato := 1
         primera := ⟨1, .primera, 243, { miembros := 350, aFavor := 176, enContra := 174 }⟩ }] }

/-- De fecha a fecha, los dos meses desde el 1 de julio acaban el 1 de septiembre (día 243): la
investidura de ese mismo día está en plazo y no procede la disolución. -/
example : ¬ procesoIniciadoEl1DeJulio.ProcedeDisolucion {} deFechaAFecha 244 := by
  decide

/-- Contados sesenta días, el plazo habría vencido el día 241 y la investidura del 243 llegaría tarde:
procede la disolución. Es el caso en que la equivalencia en días cambia el resultado. -/
example : procesoIniciadoEl1DeJulio.ProcedeDisolucion {} Calendario.naturales 244 := by
  decide

/-- [CE 99.5] Si una propuesta obtuvo la confianza dentro de los dos meses, no procede la disolución. -/
theorem con_investidura_en_plazo_no_procede_disolucion (c : Criterios) (pr : Proceso)
    (cal : Calendario) (hoy : Dia) (p : Propuesta) (hp : p ∈ pr.propuestas)
    (h : p.ConfianzaHasta c (pr.finDelPlazoDeInvestidura cal)) :
    ¬ pr.ProcedeDisolucion c cal hoy :=
  fun hDis => hDis.2 p hp h

/-- [CE 99.5] La disolución por agotamiento del plazo exige que el plazo haya transcurrido y que
ninguna propuesta haya obtenido la confianza dentro de él. -/
theorem disolucion_exige_plazo_vencido_y_sin_investidura (c : Criterios) (pr : Proceso)
    (cal : Calendario) (hoy : Dia) (h : pr.ProcedeDisolucion c cal hoy) :
    pr.finDelPlazoDeInvestidura cal < hoy ∧
      ∀ p ∈ pr.propuestas, ¬ p.ConfianzaHasta c (pr.finDelPlazoDeInvestidura cal) := h

/-- [CE 99.5] Sin el refrendo del Presidente del Congreso la disolución no es conforme. -/
theorem sin_refrendo_no_hay_disolucion (pr : Proceso) (h : pr.refrendo = false) :
    ¬ pr.DisolucionConforme := by
  rintro ⟨_, _, hr⟩
  rw [h] at hr
  exact Bool.noConfusion hr

/-! ## Art. 100: nombramiento y separación de los demás miembros -/

/-- [CE 100] Acto del Rey sobre el cargo de un miembro del Gobierno. -/
inductive ActoSobreElCargo where
  /-- Nombramiento. -/
  | nombramiento
  /-- Separación. -/
  | separacion
  deriving Repr, DecidableEq

/-- [CE 100] [CE 99.3] Quién dispone del cargo de un miembro del Gobierno. El art. 100 alcanza solo a
«los demás miembros»: el Rey nombra y separa a los Vicepresidentes y a los Ministros, a propuesta de su
Presidente. `none` = el acto no existe para ese miembro.
Interpretación: al Presidente no lo separa el Rey —cesa por las causas del art. 101.1— y su
nombramiento es el del art. 99.3, tras la investidura; el art. 100 no se extiende a él.
Caso: un Rey que cesa por su sola voluntad a un Presidente del Gobierno: no hay acto que lo haga,
porque el Presidente solo cesa por dimisión, fallecimiento, elecciones generales o pérdida de la
confianza parlamentaria; a un Ministro, en cambio, sí lo separa el Rey a propuesta del Presidente.
Fuente: Sinopsis del art. 100 (https://constitucion.congreso.es/detalle-articulo?numero=100): el
precepto «completa la formación del ejecutivo» con el «mecanismo de nombramiento, y por ende también de
cese, de los demás integrantes del Gobierno», y «el nombramiento es acto debido del Monarca que se
refrenda por el Presidente del Gobierno»; Ley 50/1997, art. 12.1 («el nombramiento y cese del Presidente
del Gobierno se producirá en los términos previstos en la Constitución», es decir, arts. 99 y 101),
art. 12.2 («los Vicepresidentes y Ministros serán nombrados y separados por el Rey, a propuesta del
Presidente del Gobierno») y art. 2.2.k) (corresponde al Presidente «proponer al Rey el nombramiento y
separación de los Vicepresidentes y de los Ministros»). -/
def QuienNombraYSepara : MiembroGobierno → ActoSobreElCargo → Option Organo
  | .presidente, .nombramiento => some .rey
  | .presidente, .separacion => none
  | _, _ => some .rey

example : QuienNombraYSepara .ministro .nombramiento = some .rey := by decide
example : QuienNombraYSepara .vicepresidente .separacion = some .rey := by decide
example : QuienNombraYSepara .presidente .nombramiento = some .rey := by decide
/-- Al Presidente no lo separa el Rey: cesa por las causas del art. 101.1. -/
example : QuienNombraYSepara .presidente .separacion = none := by decide
example : QuienNombraYSepara .presidente .separacion ≠ some .rey := by decide

/-- [CE 100] A los miembros del Gobierno distintos del Presidente los nombra y separa el Rey, a
propuesta de su Presidente. -/
theorem el_rey_nombra_y_separa_a_los_demas_miembros (m : MiembroGobierno) (a : ActoSobreElCargo)
    (h : m ≠ .presidente) : QuienNombraYSepara m a = some .rey := by
  cases m <;> cases a <;> simp_all [QuienNombraYSepara]

/-- [CE 100] El nombramiento y la separación de los miembros distintos del Presidente se hacen «a
propuesta de su Presidente». Al Presidente no lo nombra ni lo separa así el Rey: lo nombra tras la
investidura ([CE 99.3]) y cesa por las causas del art. 101.1. -/
def RequierePropuestaDelPresidente : MiembroGobierno → ActoSobreElCargo → Prop
  | .presidente, _ => False
  | _, _ => True

instance (m : MiembroGobierno) (a : ActoSobreElCargo) :
    Decidable (RequierePropuestaDelPresidente m a) := by
  cases m <;> cases a <;> simp only [RequierePropuestaDelPresidente] <;> infer_instance

example : RequierePropuestaDelPresidente .ministro .nombramiento := by decide
example : RequierePropuestaDelPresidente .ministro .separacion := by decide
example : ¬ RequierePropuestaDelPresidente .presidente .separacion := by decide

/-! ## Art. 101: cese del Gobierno -/

/-- [CE 101.1] Sucesos que pueden afectar al Gobierno. -/
inductive Suceso where
  /-- Celebración de elecciones generales. -/
  | eleccionesGenerales
  /-- Pérdida de la confianza parlamentaria: cuestión de confianza negada o moción de censura
  adoptada ([CE 112], [CE 113], [CE 114]).
  -- ENLACE: CE arts. 112-114 (TituloV). Se mantiene por un ciclo de importaciones: `TituloV`
  importa `TituloIV` (usa su investidura y su Gobierno), así que `TituloIV` no puede importar
  `TituloV` para tomar de allí la cuestión de confianza y la moción de censura. El suceso es un
  único caso: lo que lo causa (votación negada o censura adoptada, con sus mayorías y plazos) lo
  decide `TituloV`, que ya enlaza en sentido contrario: `TituloV` (art. 114.2) usa este suceso en
  `situacionDelGobierno .perdidaDeConfianza`. -/
  | perdidaDeConfianza
  | dimisionDelPresidente
  | fallecimientoDelPresidente
  /-- Disolución de las Cámaras ([CE 115]). -/
  | disolucionDeLasCamaras
  /-- Separación de un miembro distinto del Presidente ([CE 100]). -/
  | separacionDeUnMiembro
  deriving Repr, DecidableEq

/-- [CE 101.1] ¿Hace cesar al Gobierno este suceso? El Gobierno cesa tras la celebración de elecciones
generales, en los casos de pérdida de la confianza parlamentaria previstos en la Constitución, o por
dimisión o fallecimiento de su Presidente.
Interpretación: la enumeración es taxativa, de modo que ni la disolución de las Cámaras ([CE 115]) ni el
cese de un miembro distinto del Presidente hacen cesar al Gobierno entero. El estado «en funciones»
([CE 101.2]) empieza con el cese, no con la disolución: disueltas las Cámaras y antes de las
elecciones, el Gobierno conserva sus facultades plenas.
Caso: el Presidente propone la disolución el 1 de mayo y las elecciones se celebran el 30 de junio: el
15 de mayo el Gobierno no está en funciones; lo está desde el 30 de junio hasta que toma posesión el
nuevo Gobierno.
Fuente: Sinopsis del art. 101 (https://constitucion.congreso.es/detalle-articulo?numero=101): el cese
afecta al Gobierno «en su conjunto» y la remodelación de sus miembros «puede acordarse en cualquier
momento por el Presidente»; el Gobierno cesante sigue en funciones hasta la toma de posesión del nuevo
(art. 21.2 de la Ley 50/1997, citado por la Sinopsis), y la pérdida de una votación parlamentaria que no
sea de confianza —el rechazo del proyecto de Presupuestos, por ejemplo— no hace cesar al Gobierno.
Las limitaciones de la Ley 50/1997 se aplican al Gobierno «en funciones» (art. 21.3) y no al que
conserva la confianza con las Cámaras disueltas, que el modelo tiene por Gobierno en pleno; la Sinopsis
no se pronuncia sobre ese intervalo. -/
def Suceso.ProvocaCese : Suceso → Bool
  | .eleccionesGenerales | .perdidaDeConfianza | .dimisionDelPresidente
  | .fallecimientoDelPresidente => true
  | _ => false

/-- [CE 101.1] El suceso hace cesar al Gobierno. -/
def Suceso.Cesa (s : Suceso) : Prop := s.ProvocaCese = true

instance (s : Suceso) : Decidable s.Cesa := inferInstanceAs (Decidable (_ = true))

example : Suceso.Cesa .fallecimientoDelPresidente := by decide
example : Suceso.Cesa .eleccionesGenerales := by decide
example : ¬ Suceso.Cesa .disolucionDeLasCamaras := by decide
example : ¬ Suceso.Cesa .separacionDeUnMiembro := by decide

/-- Situación del Gobierno. -/
inductive SituacionGobierno where
  /-- Gobierno con la confianza vigente. -/
  | enPleno
  /-- Gobierno cesante, que continúa en funciones. -/
  | enFunciones
  deriving Repr, DecidableEq

/-- [CE 101.2] El Gobierno cesante continúa en funciones hasta la toma de posesión del nuevo Gobierno:
el modelo no tiene ninguna situación sin Gobierno, de modo que el cese se cuenta desde el suceso que lo
provoca ([CE 101.1]) y solo dura hasta la toma de posesión.
Interpretación: el art. 101.2 fija la continuidad, no el alcance de las facultades; el modelo no
distingue las del Gobierno en funciones de las del Gobierno en pleno, porque los límites no están en la
Constitución sino en la ley que la desarrolla. Quedan fuera, como contenido de la Ley 50/1997, el
despacho ordinario de los asuntos públicos (art. 21.3), la prohibición de proponer la disolución de las
Cámaras, plantear la cuestión de confianza y proponer la convocatoria de un referéndum consultivo
(art. 21.4), la de aprobar el proyecto de Ley de Presupuestos y presentar proyectos de ley (art. 21.5) y
la suspensión de las delegaciones legislativas (art. 21.6). Tampoco se formaliza el control parlamentario
del Gobierno en funciones, que la doctrina del Tribunal Constitucional mantiene.
Caso: un Gobierno en funciones que aprueba el proyecto de Ley de Presupuestos Generales del Estado y lo
remite al Congreso: el art. 21.5 de la Ley 50/1997 lo prohíbe, pero el modelo lo trata igual que si el
Gobierno tuviera la confianza vigente.
Fuente: Sinopsis del art. 101 (https://constitucion.congreso.es/detalle-articulo?numero=101): el art.
21.2 de la Ley 50/1997 añade «algo de gran importancia» —la continuidad se produce «con las limitaciones
establecidas en esta Ley»— y la Sinopsis describe los apartados 3 a 6; Ley 50/1997, arts. 21.1 a 21.6
(texto consolidado del BOE, última actualización de 3 de enero de 2025, en vigor desde el 3 de abril de
2025); STC 124/2018, de 14 de noviembre, FJ 9 (arts. 66.2 y 110 CE): el Gobierno en funciones está
sujeto a las iniciativas de control del Congreso. -/
def situacionDelGobierno (s : Suceso) (nuevoEnPosesion : Bool) : SituacionGobierno :=
  if s.ProvocaCese && !nuevoEnPosesion then .enFunciones else .enPleno

/-- Cesa el Gobierno y el nuevo no ha tomado posesión: sigue en funciones. -/
example : situacionDelGobierno .dimisionDelPresidente false = .enFunciones := by decide
/-- Toma de posesión del nuevo Gobierno: el cesante deja de estar en funciones. -/
example : situacionDelGobierno .dimisionDelPresidente true = .enPleno := by decide
/-- La disolución de las Cámaras no es un suceso del art. 101.1: el Gobierno no queda en funciones. -/
example : situacionDelGobierno .disolucionDeLasCamaras false = .enPleno := by decide

/-- Celebradas las elecciones y antes de la toma de posesión del nuevo Gobierno, el cesante continúa en
funciones: es el estado que empieza con el cese. -/
example : situacionDelGobierno .eleccionesGenerales false = .enFunciones := by decide

/-- [CE 101.2] Entre el cese y la toma de posesión del nuevo Gobierno, el cesante está en funciones. -/
theorem cesante_sigue_en_funciones (s : Suceso) (h : s.ProvocaCese = true)
    (hn : nuevoEnPosesion = false) : situacionDelGobierno s nuevoEnPosesion = .enFunciones := by
  simp [situacionDelGobierno, h, hn]

/-! ## Art. 102: responsabilidad criminal de los miembros del Gobierno -/

/-- [CE 102.1] Sala del Tribunal Supremo competente para el enjuiciamiento. -/
inductive Sala where
  | penal
  | otra
  deriving Repr, DecidableEq

/-- [CE 102.1] La responsabilidad criminal del Presidente y de los demás miembros del Gobierno se exige
ante la Sala de lo Penal del Tribunal Supremo.
Interpretación: la función devuelve el mismo tribunal para todos los miembros; es una comprobación de
consistencia de que el precepto no distingue entre el Presidente y los demás, no una regla que decida
un caso. Solo alcanza al Gobierno central: los miembros de los gobiernos autonómicos no están cubiertos
por el apartado, porque su fuero lo fijan los Estatutos. Según la STC 22/1997, el fuero no se mantiene
automáticamente cuando el miembro ha dejado el cargo: lo decide la ley procesal, y el modelo no tiene
dimensión temporal.
Caso: un ministro querellado por malversación en el ejercicio de su cargo se juzga en la Sala de lo
Penal del Supremo y no en la Audiencia Provincial; un consejero de una Comunidad Autónoma, no.
Fuente: Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102): la
prerrogativa «únicamente comprende al Presidente y a los demás miembros del Gobierno central», alcanza
a todos los ministros con o sin cartera (Ley 50/1997, art. 4.2) y no es un privilegio sustantivo
(STC 22/1997). -/
def TribunalCompetente (_ : MiembroGobierno) : Organo × Sala := (.tribunalSupremo, .penal)

/-- [CE 102.1] Para todos los miembros del Gobierno es competente la Sala de lo Penal. -/
theorem sala_de_lo_penal (m : MiembroGobierno) : (TribunalCompetente m).2 = .penal := rfl

example : (TribunalCompetente .presidente).1 = .tribunalSupremo := by decide
example : (TribunalCompetente .ministro).2 ≠ .otra := by decide

/-- [CE 102.2] Delitos mencionados en el apartado 2. -/
inductive Delito where
  /-- Traición. -/
  | traicion
  /-- Cualquier delito contra la seguridad del Estado. -/
  | contraLaSeguridadDelEstado
  /-- Cualquier otro delito. -/
  | otro
  deriving Repr, DecidableEq

/-- Acusación contra un miembro del Gobierno. -/
structure Acusacion where
  delito : Delito
  /-- ¿El delito se cometió en el ejercicio de sus funciones? -/
  enEjercicioDeFunciones : Bool
  /-- Diputados que plantean la iniciativa. -/
  iniciativa : Nat
  /-- Votación de aprobación por el Congreso; sus `miembros` son los del Congreso. -/
  votacion : Votacion
  deriving Repr

/-- [CE 102.2] ¿Es la acusación por uno de los delitos del apartado: traición o cualquier delito
contra la seguridad del Estado? -/
def Delito.EsDeLosDelApartado2 : Delito → Prop
  | .traicion | .contraLaSeguridadDelEstado => True
  | .otro => False

instance : DecidablePred Delito.EsDeLosDelApartado2 := fun d => by
  cases d <;> simp only [Delito.EsDeLosDelApartado2] <;> infer_instance

/-- [CE 102.2] ¿Exige el apartado que el delito se haya cometido «en el ejercicio de sus funciones»?
El inciso puede leerse como referido a los dos delitos o solo al delito contra la seguridad del Estado:
es el criterio `elIncisoAlcanzaTambienALaTraicion`. -/
def Delito.ExigeEjercicioDeFunciones (c : Criterios) : Delito → Bool
  | .traicion => c.elIncisoAlcanzaTambienALaTraicion
  | .contraLaSeguridadDelEstado => true
  | .otro => false

/-- [CE 102.2] La acusación por traición o por cualquier delito contra la seguridad del Estado exige el
requisito especial del apartado cuando concurre el supuesto que fija el criterio sobre el alcance de
«en el ejercicio de sus funciones». -/
def Acusacion.RequiereRequisitoEspecial (c : Criterios) (a : Acusacion) : Prop :=
  a.delito.EsDeLosDelApartado2 ∧
    (a.delito.ExigeEjercicioDeFunciones c = false ∨ a.enEjercicioDeFunciones = true)

instance (c : Criterios) (a : Acusacion) : Decidable (a.RequiereRequisitoEspecial c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 102.2] Cuando concurre el requisito especial, la acusación solo puede plantearse por iniciativa
de la cuarta parte de los miembros del Congreso y con la aprobación de la mayoría absoluta del mismo. La
cuarta parte se cuenta sobre los miembros de derecho del Congreso, que son los de la votación.
Interpretación: el precepto regula solo ese supuesto y no dice cómo se plantea la acusación en los
demás; el modelo no impone ahí ningún requisito y no afirma que baste la iniciativa de un diputado. La
base de la cuarta parte son los miembros del Congreso, como precisa el Reglamento. La mayoría absoluta
se cuenta sobre votos reales: si los votos emitidos no caben en el Congreso, no hay votación que
contar y la acusación no procede.
Caso: con 350 diputados, 88 firmantes y 176 votos favorables procede; con 87 firmantes no, aunque la
Cámara vote por unanimidad; por un delito distinto de los del apartado 2 puede acusarse por las vías
ordinarias, sin pasar por el Congreso; y una Cámara de 350 diputados que da 300 votos a favor y 300 en
contra no ha aprobado nada.
Fuente: Sinopsis del art. 102 (https://constitucion.congreso.es/detalle-articulo?numero=102) y
Reglamento del Congreso, art. 169: la iniciativa ha de firmarla «un número no inferior a la cuarta parte
de los miembros del Congreso» y la aprueba la mayoría absoluta de la Cámara (art. 169.1 y 3);
`Nucleo/Votacion.lean` para la coherencia de la votación. -/
def Acusacion.Procedente (c : Criterios) (a : Acusacion) : Prop :=
  a.RequiereRequisitoEspecial c →
    4 * a.iniciativa ≥ a.votacion.miembros ∧ Mayoria.absoluta.Alcanza a.votacion ∧
      a.votacion.Coherente

instance (c : Criterios) (a : Acusacion) : Decidable (a.Procedente c) :=
  inferInstanceAs (Decidable (_ → _))

/-- Con 350 diputados, 88 firmantes —más de la cuarta parte— y mayoría absoluta: procede. -/
example :
    Acusacion.Procedente {}
      { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 88
        votacion := { miembros := 350, aFavor := 176, enContra := 174 } } := by
  decide

/-- Con 87 firmantes no se alcanza la cuarta parte de 350: no procede la acusación por traición. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 87
          votacion := { miembros := 350, aFavor := 300, enContra := 50 } } := by
  decide

/-- Con la cuarta parte de los diputados pero sin mayoría absoluta del Congreso: no procede. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .contraLaSeguridadDelEstado, enEjercicioDeFunciones := true, iniciativa := 200
          votacion := { miembros := 350, aFavor := 175, enContra := 175 } } := by
  decide

/-- Con la cuarta parte de los diputados y mayoría simple, pero no absoluta, la acusación tampoco
procede. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 100
          votacion := { miembros := 350, aFavor := 160, enContra := 100 } } := by
  decide

/-- [CE 102.2] Una votación incoherente no aprueba nada: 300 votos a favor y 300 en contra no caben en
un Congreso de 350 diputados, así que la acusación no procede aunque parezca haber mayoría absoluta. -/
example :
    ¬ Acusacion.Procedente {}
        { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := 88
          votacion := { miembros := 350, aFavor := 300, enContra := 300 } } := by
  decide

/-- [CE 102.2] La acusación aprobada por mayoría absoluta de votos reales sí procede: 176 de 350 con
los demás en contra. -/
example :
    Acusacion.Procedente {}
      { delito := .contraLaSeguridadDelEstado, enEjercicioDeFunciones := true, iniciativa := 88
        votacion := { miembros := 350, aFavor := 176, enContra := 174 } } := by
  decide

/-- Con la lectura adoptada, una acusación por traición cometida fuera del ejercicio de las funciones no
queda sujeta al requisito especial del art. 102.2. -/
example :
    ¬ Acusacion.RequiereRequisitoEspecial {}
        { delito := .traicion, enEjercicioDeFunciones := false, iniciativa := 1
          votacion := { miembros := 350, aFavor := 200, enContra := 150 } } := by
  decide

/-- Con la otra lectura del inciso, esa misma acusación sí queda sujeta al requisito especial: la
elección no es indiferente. -/
example :
    Acusacion.RequiereRequisitoEspecial { elIncisoAlcanzaTambienALaTraicion := false }
      { delito := .traicion, enEjercicioDeFunciones := false, iniciativa := 1
        votacion := { miembros := 350, aFavor := 200, enContra := 150 } } := by
  decide

/-- [CE 102.2] Sin la cuarta parte de los diputados, la acusación por traición no procede aunque el
Congreso la aprobase por unanimidad. -/
theorem sin_cuarta_parte_no_procede (c : Criterios) (a : Acusacion)
    (he : a.RequiereRequisitoEspecial c) (hi : 4 * a.iniciativa < a.votacion.miembros) :
    ¬ a.Procedente c := by
  intro hProc
  have h := (hProc he).1
  omega

/-- [CE 102.2] Sin mayoría absoluta del Congreso no procede la acusación por traición, aunque la pidan
todos los diputados. -/
theorem sin_absoluta_no_procede (c : Criterios) (a : Acusacion)
    (he : a.RequiereRequisitoEspecial c) (hv : ¬ Mayoria.absoluta.Alcanza a.votacion) :
    ¬ a.Procedente c := by
  intro hProc
  exact hv (hProc he).2.1

/-- [CE 102.2] Una votación incoherente no aprueba la acusación: los votos emitidos no caben en el
Congreso, de modo que no hay mayoría que contar por mucha que parezca. -/
theorem votacion_incoherente_no_aprueba_la_acusacion (c : Criterios) (a : Acusacion)
    (he : a.RequiereRequisitoEspecial c) (hc : ¬ a.votacion.Coherente) : ¬ a.Procedente c := by
  intro hProc
  exact hc (hProc he).2.2

/-- [CE 102.3] Supuestos del artículo a efectos de la exclusión de la prerrogativa de gracia. -/
inductive SujetoGracia where
  /-- Miembro del Gobierno enjuiciado por traición o por cualquier delito contra la seguridad del
  Estado en el ejercicio de sus funciones: es el supuesto del apartado 2. -/
  | traicionOSeguridadDelEstado
  /-- Miembro del Gobierno enjuiciado por cualquier otro delito en el ejercicio de sus funciones. -/
  | otroDelitoEnElEjercicioDeFunciones
  deriving Repr, DecidableEq

/-- [CE 102.3] «La prerrogativa real de gracia no será aplicable a ninguno de los supuestos del
presente artículo»: la exclusión alcanza siempre al supuesto del apartado 2 y, con la lectura
adoptada, también a los demás delitos cometidos en el ejercicio de las funciones, de modo que el
precepto cierra la gracia para todo miembro del Gobierno enjuiciado por su gestión.
Interpretación: el precepto dice «del presente artículo» y no «del apartado anterior», y el artículo
cubre toda la responsabilidad criminal de los miembros del Gobierno (apartado 1); la lectura estricta
—la de los solos delitos del apartado 2— es el criterio `laGraciaSeExcluyeEnTodoElArticulo`.
Simplificación: el modelo no tiene dimensión temporal y no distingue los hechos anteriores a la toma
de posesión ni la condena posterior al cese, que la Sinopsis discute.
Caso: un ministro condenado por un delito de cohecho en el ejercicio de su cargo: con la lectura
adoptada no puede ser indultado; con la estricta, sí, porque el cohecho no es traición ni delito
contra la seguridad del Estado.
Fuente: CE 102.3; Sinopsis del art. 102
(https://constitucion.congreso.es/detalle-articulo?numero=102), que afirma que el precepto «excluye la
posibilidad de hacer uso de dicha prerrogativa en los supuestos previstos en el artículo 102» y deja
abierta la duda entre «cualquier supuesto de responsabilidad criminal» y los delitos del apartado 2;
STC 137/2025, de 26 de junio (BOE-A-2025-15939), FJ 10.2. -/
def AdmiteGracia (c : Criterios) : SujetoGracia → Prop
  | .traicionOSeguridadDelEstado => False
  | .otroDelitoEnElEjercicioDeFunciones => c.laGraciaSeExcluyeEnTodoElArticulo = false

instance (c : Criterios) : DecidablePred (AdmiteGracia c) := fun s => by
  cases s <;> simp only [AdmiteGracia] <;> infer_instance

/-- El supuesto del apartado 2 no admite la gracia en ninguna de las dos lecturas. -/
example : ¬ AdmiteGracia {} .traicionOSeguridadDelEstado := by decide
/-- Con la lectura adoptada, tampoco los demás delitos en el ejercicio de las funciones. -/
example : ¬ AdmiteGracia {} .otroDelitoEnElEjercicioDeFunciones := by decide
/-- Con la lectura estricta, la gracia sí alcanza a los demás delitos del artículo. -/
example :
    AdmiteGracia { laGraciaSeExcluyeEnTodoElArticulo := false }
      .otroDelitoEnElEjercicioDeFunciones := by
  decide

/-- [CE 102.3] Con la lectura adoptada, ningún supuesto del artículo admite la prerrogativa de gracia:
la exclusión no depende del delito que se haya cometido. -/
theorem la_gracia_no_alcanza_ningun_supuesto (s : SujetoGracia) : ¬ AdmiteGracia {} s := by
  cases s <;> decide

/-! ## Art. 103: la Administración Pública -/

/-- [CE 103.1] Principios a los que se ajusta la actuación de la Administración Pública. -/
inductive PrincipioAdministracion where
  | eficacia
  | jerarquia
  | descentralizacion
  | desconcentracion
  | coordinacion
  deriving Repr, DecidableEq

/-- Actuación de la Administración Pública. -/
structure ActoAdministrativo where
  /-- ¿Se ajusta plenamente a la ley y al Derecho? -/
  sometidoALaLey : Bool
  /-- [CE 106.1] ¿Persigue los fines que justifican la potestad que ejerce? -/
  conformeALosFines : Bool := true
  deriving Repr, DecidableEq

/-- [CE 103.1] La Administración actúa «con sometimiento pleno a la ley y al Derecho»: no puede
actuar al margen de la ley.
Interpretación: el servicio objetivo a los intereses generales y el catálogo de principios
(`PrincipioAdministracion`) son mandatos de actuación sin supuesto de hecho; la regla comprobable del
apartado es el sometimiento pleno, que se modela como condición de validez del acto. La eficacia es el
objetivo de la actuación y no un supuesto de hecho: no hay manera de comprobar si un acto es eficaz.
Caso: un acto administrativo ilegal pero muy eficaz no es conforme; uno legal pero poco eficaz sí lo
es, porque la eficacia no tiene supuesto de hecho comprobable.
Fuente: Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la
eficacia es «el objetivo a alcanzar» y los demás principios son instrumentos; la Sinopsis no da un
criterio de comprobación de la eficacia. -/
def ActoAdministrativo.Conforme (a : ActoAdministrativo) : Prop := a.sometidoALaLey = true

instance (a : ActoAdministrativo) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ = true))

example : ActoAdministrativo.Conforme ⟨true, true⟩ := by decide
example : ¬ ActoAdministrativo.Conforme ⟨false, true⟩ := by decide

/-- [CE 103.2] Creación, régimen y coordinación de un órgano de la Administración del Estado. -/
structure CreacionOrgano where
  /-- Norma que crea, rige o coordina el órgano. -/
  norma : TipoNorma
  /-- ¿Se ajusta a la ley? -/
  conformeALaLey : Bool
  deriving Repr, DecidableEq

/-- [CE 103.2] Los órganos de la Administración del Estado son creados, regidos y coordinados «de
acuerdo con la ley».
Interpretación: el precepto no reserva esa creación a una norma con rango de ley ni prohíbe el
reglamento; lo que exige es que la norma que crea, rige o coordina el órgano se ajuste a la ley.
Caso: un ministerio crea una subdirección general por real decreto que respeta la ley: el modelo lo da
por conforme; si la Constitución exigiera ley formal para crear órganos, no lo sería.
Fuente: CE 103.2; Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103):
«los órganos de la Administración del Estado son creados, regidos y coordinados de acuerdo con la
ley»; su reserva de ley se discute a propósito del apartado 3 (estatuto de los funcionarios), no del 2.
Ley 40/2015, art. 5.2 y 5.3 (fuentes/es/BOE-A-2015-10566.md): «Corresponde a cada Administración
Pública delimitar, en su respectivo ámbito competencial, las unidades administrativas que configuran
los órganos administrativos» y la creación de cualquier órgano «exigirá, al menos» determinar su
integración y dependencia, delimitar sus funciones y dotar los créditos, sin exigir norma con rango de
ley. -/
def CreacionOrgano.Conforme (c : CreacionOrgano) : Prop := c.conformeALaLey = true

instance (c : CreacionOrgano) : Decidable c.Conforme := inferInstanceAs (Decidable (_ = true))

example : CreacionOrgano.Conforme ⟨.leyOrganica, true⟩ := by decide
example : CreacionOrgano.Conforme ⟨.reglamento, true⟩ := by decide
example : ¬ CreacionOrgano.Conforme ⟨.leyOrganica, false⟩ := by decide

/-- [CE 103.2] Un órgano creado al margen de la ley no cumple el precepto, aunque lo cree una norma con
rango de ley. -/
theorem un_organo_al_margen_de_la_ley_no_es_conforme (c : CreacionOrgano)
    (h : c.conformeALaLey = false) : ¬ c.Conforme := by
  simp [CreacionOrgano.Conforme, h]

/-- [CE 103.3] Acceso a la función pública. -/
structure AccesoFuncionPublica where
  /-- ¿Se acredita el mérito? -/
  merito : Bool
  /-- ¿Se acredita la capacidad? -/
  capacidad : Bool
  deriving Repr, DecidableEq

/-- [CE 103.3] El acceso a la función pública se produce de acuerdo con los principios de mérito y
capacidad. -/
def AccesoFuncionPublica.Conforme (a : AccesoFuncionPublica) : Prop :=
  a.merito = true ∧ a.capacidad = true

instance (a : AccesoFuncionPublica) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AccesoFuncionPublica.Conforme ⟨true, true⟩ := by decide
example : ¬ AccesoFuncionPublica.Conforme ⟨true, false⟩ := by decide

/-- [CE 103.3] Materias que la ley debe regular sobre la función pública. -/
inductive MateriaEstatutoFuncionarios where
  /-- El estatuto de los funcionarios públicos. -/
  | estatutoDeLosFuncionarios
  /-- El acceso a la función pública conforme a los principios de mérito y capacidad. -/
  | accesoALaFuncionPublica
  /-- Las peculiaridades del ejercicio de su derecho a sindicación. -/
  | peculiaridadesDelDerechoDeSindicacion
  /-- El sistema de incompatibilidades. -/
  | sistemaDeIncompatibilidades
  /-- Las garantías para la imparcialidad en el ejercicio de sus funciones. -/
  | garantiasDeImparcialidad
  deriving Repr, DecidableEq

/-- [CE 103.3] «La ley regulará»: las cinco materias del apartado están reservadas a la ley, de modo que
un reglamento no basta.
Interpretación: el precepto dice «la ley» sin calificarla de orgánica, de modo que la reserva la
satisface la ley ordinaria y también la orgánica; y, al ser una reserva «de alcance relativo», el
reglamento puede desarrollar la materia, pero no regularla por sí solo. El modelo no restringe la
reserva a la ley estatal: admite también la ley autonómica, porque el apartado no distingue. Si el
decreto-ley la satisface es el criterio `decretoLeySatisfaceLaReservaDelArt103_3`. El art. 103.3 no
exige ley orgánica por sí solo y esta función no distingue entre las cinco materias del apartado, de
modo que el argumento de materia no se usa. Las peculiaridades del ejercicio del derecho de sindicación
inciden en el art. 28.1, cuyo régimen general no puede regular el decreto-ley (art. 86.1): ese límite
se comprueba en `Ambito.regimenGeneralDeUnDerechoDelTituloI` (`TituloIII/Leyes.lean`), no en esta
reserva. La práctica ha regulado las peculiaridades de sindicación funcionarial por ley ordinaria y por
decreto legislativo (Ley 9/1987 y EBEP, RDLeg 5/2015), no por ley orgánica.
Caso: el sistema de incompatibilidades de los funcionarios regulado por decreto-ley: con la lectura
adoptada la reserva queda satisfecha, porque el decreto-ley tiene rango de ley; con la otra, no, y hace
falta ley formal.
Fuente: Sinopsis del art. 103 (https://constitucion.congreso.es/detalle-articulo?numero=103): la
reserva «tiene un alcance relativo» y el reglamento puede complementarla dentro de límites (STC
235/2000); la Sinopsis no clasifica la reserva como ordinaria u orgánica ni dice si admite decreto-ley.
Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86) y STC 60/1986, FJ 2:
el decreto-ley no puede regular el régimen general de un derecho del Título I. La Ley 9/1987 y el RDLeg
5/2015, que aprueba el EBEP, son ley ordinaria y decreto legislativo y regulan esas peculiaridades.
-/
def MateriaEstatutoFuncionarios.ReservadaALaLey (c : Criterios) (_ : MateriaEstatutoFuncionarios)
    (t : TipoNorma) : Prop :=
  t.satisfaceReservaDeLey = true ∧
    (t ≠ .decretoLey ∨ c.decretoLeySatisfaceLaReservaDelArt103_3 = true)

instance (c : Criterios) (m : MateriaEstatutoFuncionarios) (t : TipoNorma) :
    Decidable (m.ReservadaALaLey c t) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : MateriaEstatutoFuncionarios.estatutoDeLosFuncionarios.ReservadaALaLey {} .leyOrdinaria := by
  decide
example : MateriaEstatutoFuncionarios.peculiaridadesDelDerechoDeSindicacion.ReservadaALaLey {}
    .leyOrganica := by
  decide
/-- Con la lectura adoptada, el decreto-ley satisface la reserva del apartado: tiene rango de ley. -/
example : MateriaEstatutoFuncionarios.sistemaDeIncompatibilidades.ReservadaALaLey {} .decretoLey := by
  decide
/-- Con la otra lectura, el decreto-ley no basta: la reserva se entiende de ley formal. -/
example :
    ¬ MateriaEstatutoFuncionarios.sistemaDeIncompatibilidades.ReservadaALaLey
        { decretoLeySatisfaceLaReservaDelArt103_3 := false } .decretoLey := by
  decide
example : ¬ MateriaEstatutoFuncionarios.garantiasDeImparcialidad.ReservadaALaLey {} .reglamento := by
  decide

/-- [CE 103.3] Tampoco un reglamento puede regular las peculiaridades del ejercicio del derecho de
sindicación de los funcionarios: la materia está reservada a la ley. -/
theorem la_sindicacion_de_los_funcionarios_se_regula_por_ley (c : Criterios) :
    ¬ MateriaEstatutoFuncionarios.peculiaridadesDelDerechoDeSindicacion.ReservadaALaLey c
        .reglamento := by
  intro h
  exact absurd h.1 (by decide)

/-! ## Art. 104: Fuerzas y Cuerpos de seguridad -/

/-- [CE 104.1] Las Fuerzas y Cuerpos de seguridad están bajo la dependencia del Gobierno.
Interpretación: su misión —proteger el libre ejercicio de los derechos y libertades y garantizar la
seguridad ciudadana— es un mandato sin supuesto de hecho y no genera, por sí sola, una regla
comprobable; se recoge en este docstring y la regla del apartado es la dependencia. El modelo recoge
solo las Fuerzas y Cuerpos del Estado y se queda en el nivel del precepto: la ley reparte después esa
dependencia entre los Ministros —el Cuerpo Nacional de Policía depende del Ministro del Interior y la
Guardia Civil, del de Interior y del de Defensa en las misiones militares— y atribuye los demás cuerpos
a las Comunidades Autónomas y a las Corporaciones Locales, que el modelo no tiene como órganos.
Caso: una orden dirigida a la Guardia Civil por el Congreso de los Diputados no es de su cadena de
mando: la da el Gobierno. Un cuerpo policial autonómico, en cambio, no depende del Gobierno del Estado.
Fuente: Sinopsis del art. 104 (https://constitucion.congreso.es/detalle-articulo?numero=104): atribuye
a López Ramón (1991) la lectura de que el precepto instituye «las bases para una policía civil» bajo el
Gobierno y a Barcelona (2018) la separación orgánica entre lo militar y lo policial, y cita la STC
55/1990, de 28 de marzo, FJ 5: «de la Constitución se deduce que las Fuerzas de Policía están al servicio
de la comunidad para garantizar al ciudadano el libre y pacífico ejercicio de los derechos que la
Constitución y la Ley les reconocen» y «el art. 104.1 CE trata de asegurar la adaptación del sistema
policial, de sus funciones y de sus principios básicos al orden constitucional»; LO 2/1986, de Fuerzas y
Cuerpos de Seguridad (última actualización de 29 de julio de 2015), art. 1.1 («la Seguridad Pública es
competencia exclusiva del Estado. Su mantenimiento corresponde al Gobierno de la Nación»), art. 2 (las
del Estado dependientes del Gobierno de la Nación, los Cuerpos de Policía de las Comunidades Autónomas y
los de las Corporaciones Locales) y art. 9 (dependencia del Cuerpo Nacional de Policía y de la Guardia
Civil respecto de los Ministros del Interior y de Defensa). -/
def DependenciaFuerzasSeguridad : Organo := .gobierno

example : DependenciaFuerzasSeguridad = .gobierno := by decide
example : DependenciaFuerzasSeguridad ≠ .camara .congreso := by decide

/-- [CE 104.2] Una ley orgánica determina las funciones, los principios básicos de actuación y los
estatutos de las Fuerzas y Cuerpos de seguridad.
Interpretación: la reserva cubre las tres materias del apartado —funciones, principios básicos de
actuación y estatutos— y solo la satisface la ley orgánica; el modelo comprueba el rango de la norma y
no que regule esas materias, porque el contenido lo fija la ley.
Caso: un real decreto que fija los principios básicos de actuación de la Guardia Civil no satisface la
reserva, aunque desarrolle la ley orgánica; la LO 2/1986, que los fija en su art. 5, sí la satisface.
Fuente: Sinopsis del art. 104 (https://constitucion.congreso.es/detalle-articulo?numero=104): la ley
orgánica a la que la Constitución encomienda la regulación de ese marco competencial, así como la
regulación de «las funciones, principios básicos de actuación y estatutos de las Fuerzas y Cuerpos de
Seguridad», es la Ley Orgánica 2/1986; LO 2/1986, arts. 2 (los cuerpos), 5 (principios básicos de
actuación) y 11 (misión y funciones); SSTC 86/2014, de 29 de mayo, y 154/2017, de 21 de diciembre, que
la integran en el bloque de constitucionalidad para el reparto de competencias. -/
def ReservaFuerzasSeguridad (t : TipoNorma) : Prop := t.rangoDeLey = true ∧ t = .leyOrganica

instance (t : TipoNorma) : Decidable (ReservaFuerzasSeguridad t) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ReservaFuerzasSeguridad .leyOrganica := by decide
example : ¬ ReservaFuerzasSeguridad .leyOrdinaria := by decide
example : ¬ ReservaFuerzasSeguridad .reglamento := by decide

/-- [CE 104.2] La ley ordinaria no basta para determinar las funciones y los estatutos de las Fuerzas y
Cuerpos de seguridad: hace falta ley orgánica. -/
theorem las_fuerzas_de_seguridad_se_regulan_por_ley_organica :
    ¬ ReservaFuerzasSeguridad .leyOrdinaria := by
  decide

/-! ## Art. 105: audiencia, archivos y procedimiento administrativo -/

/-- [CE 105] Materias que la ley debe regular. -/
inductive MateriaProcedimiento where
  /-- Audiencia de los ciudadanos en la elaboración de las disposiciones administrativas. -/
  | audienciaDeLosCiudadanos
  /-- Acceso de los ciudadanos a los archivos y registros administrativos. -/
  | accesoAArchivosYRegistros
  /-- Procedimiento de producción de los actos administrativos. -/
  | procedimientoDeLosActos
  deriving Repr, DecidableEq

/-- [CE 105] «La ley regulará»: las tres materias están reservadas a la ley, de modo que un reglamento
no basta.
Interpretación: el precepto no distingue entre ley ordinaria y orgánica, y basta la ley ordinaria (la
Ley 19/2013, de transparencia, desarrolla el apartado b). Si el decreto-ley satisface la reserva es el
criterio `decretoLeySatisfaceLaReservaDelArt105`: la lectura adoptada lo admite porque tiene rango de
ley, y la reserva no impide al reglamento desarrollar la materia.
Caso: un decreto-ley que fija el trámite de audiencia en un procedimiento: con la lectura adoptada la
reserva queda satisfecha; con la otra, no, y hace falta ley formal.
Fuente: Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): la Ley
19/2013 es ley ordinaria y desarrolla el apartado b, y el legislador ha extendido la audiencia a
anteproyectos y decretos-leyes; la STC 110/2018, FJ 4 (con la STC 55/2018, FJ 6 c)), ampara la reserva
del apartado c en una garantía constitucional y precisa que no impide «con carácter absoluto o general»
la potestad reglamentaria (órganos, plazos, formas de iniciación y terminación, publicación e informes).
El límite de intimidad del apartado b (art. 18) opera en los límites materiales del decreto-ley
(`TituloIII/Leyes.lean`, art. 86.1). La Sinopsis no dice si el decreto-ley satisface la reserva. -/
def MateriaProcedimiento.ReservadaALaLey (c : Criterios) (_ : MateriaProcedimiento) (t : TipoNorma) :
    Prop :=
  t.satisfaceReservaDeLey = true ∧ (t ≠ .decretoLey ∨ c.decretoLeySatisfaceLaReservaDelArt105 = true)

instance (c : Criterios) (m : MateriaProcedimiento) (t : TipoNorma) :
    Decidable (m.ReservadaALaLey c t) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : MateriaProcedimiento.audienciaDeLosCiudadanos.ReservadaALaLey {} .leyOrdinaria := by decide
/-- Con la lectura adoptada, el decreto-ley satisface la reserva del art. 105. -/
example : MateriaProcedimiento.audienciaDeLosCiudadanos.ReservadaALaLey {} .decretoLey := by decide
/-- Con la otra, no: la reserva se entiende de ley formal. -/
example :
    ¬ MateriaProcedimiento.audienciaDeLosCiudadanos.ReservadaALaLey
        { decretoLeySatisfaceLaReservaDelArt105 := false } .decretoLey := by
  decide
example : ¬ MateriaProcedimiento.procedimientoDeLosActos.ReservadaALaLey {} .reglamento := by decide

/-- [CE 105.b] Motivos que excluyen el acceso a los archivos y registros administrativos. -/
inductive MotivoExclusion where
  /-- La seguridad y defensa del Estado. -/
  | seguridadYDefensaDelEstado
  /-- La averiguación de los delitos. -/
  | averiguacionDeLosDelitos
  /-- La intimidad de las personas. -/
  | intimidadDeLasPersonas
  deriving Repr, DecidableEq

/-- [CE 105.b] Solicitud de acceso a los archivos y registros administrativos. -/
structure SolicitudAcceso where
  motivos : List MotivoExclusion := []
  deriving Repr, DecidableEq

/-- [CE 105.b] El acceso procede salvo en lo que afecte a la seguridad y defensa del Estado, a la
averiguación de los delitos o a la intimidad de las personas. -/
def SolicitudAcceso.Procede (s : SolicitudAcceso) : Prop := s.motivos = []

instance (s : SolicitudAcceso) : Decidable s.Procede :=
  inferInstanceAs (Decidable (_ = _))

example : SolicitudAcceso.Procede ⟨[]⟩ := by decide
example : ¬ SolicitudAcceso.Procede ⟨[.intimidadDeLasPersonas]⟩ := by decide
example : ¬ SolicitudAcceso.Procede ⟨[.seguridadYDefensaDelEstado]⟩ := by decide

/-- [CE 105.b] Cualquier motivo de exclusión impide el acceso a los archivos y registros. -/
theorem motivo_excluye_el_acceso (s : SolicitudAcceso) (m : MotivoExclusion)
    (hm : m ∈ s.motivos) : ¬ s.Procede := by
  intro h
  simp only [SolicitudAcceso.Procede] at h
  rw [h] at hm
  simp at hm

/-- [CE 105.c] Trámite de audiencia del interesado en el procedimiento de producción de los actos
administrativos. -/
structure AudienciaInteresado where
  /-- ¿Concurre el supuesto en que el trámite procede, es decir, el acto afecta a sus derechos e
  intereses? -/
  procede : Bool
  /-- ¿La ley que regula el procedimiento prevé y regula el trámite de audiencia? -/
  laLeyLaPreve : Bool
  deriving Repr, DecidableEq

/-- [CE 105.c] El procedimiento a través del cual deben producirse los actos administrativos ha de
garantizar, «cuando proceda», la audiencia del interesado: no en todo caso, pero sí siempre que el
trámite proceda.
Interpretación: el «cuando proceda» remite a la ley, que es la que fija los supuestos; el modelo lo
representa con el campo `procede` y no con un catálogo de casos. Lo que la Constitución garantiza es
una sola cosa: que, cuando el trámite procede, la ley lo prevea.
Simplificación: no se modela el contenido del trámite —puesta de manifiesto del expediente y plazo de
diez días para alegar (Ley 39/2015, art. 82.1)—, solo su previsión legal.
Caso: un procedimiento en el que el trámite procede y la ley lo regula cumple, aunque el interesado no
haya alegado nada; uno en el que el trámite procede y la ley no lo prevé no cumple, y no lo salva que
el interesado pueda alegar por otra vía.
Fuente: Sinopsis del art. 105 (https://constitucion.congreso.es/detalle-articulo?numero=105): «el
artículo 105.c) no garantiza su audiencia en cualquier caso, sino que esta se otorgará "cuando
proceda"»; Ley 39/2015, art. 82.1 (instruidos los procedimientos, e inmediatamente antes de redactar
la propuesta de resolución, se pondrán de manifiesto a los interesados, que dispondrán de un plazo de
diez días para alegar) y art. 82.4 (supuestos en que se puede prescindir del trámite); STC 110/2018,
FJ 4, y STC 55/2018, FJ 6 c), que anudan la audiencia a la garantía del procedimiento administrativo. -/
def AudienciaGarantizada (a : AudienciaInteresado) : Prop :=
  a.procede = true → a.laLeyLaPreve = true

instance (a : AudienciaInteresado) : Decidable (AudienciaGarantizada a) :=
  inferInstanceAs (Decidable (_ → _))

example : AudienciaGarantizada ⟨true, true⟩ := by decide
/-- Cuando el trámite no procede, el apartado no exige que la ley lo prevea. -/
example : AudienciaGarantizada ⟨false, false⟩ := by decide
example : ¬ AudienciaGarantizada ⟨true, false⟩ := by decide

/-- [CE 105.c] Cuando el trámite procede, basta con que la ley lo prevea para que la garantía se
cumpla. -/
theorem con_prevision_legal_hay_garantia (a : AudienciaInteresado) (h : a.laLeyLaPreve = true) :
    AudienciaGarantizada a := fun _ => h

/-- [CE 105.c] Si el trámite procede y la ley no lo prevé, el procedimiento no cumple el apartado. -/
theorem sin_prevision_legal_no_hay_garantia (a : AudienciaInteresado) (hp : a.procede = true)
    (hl : a.laLeyLaPreve = false) : ¬ AudienciaGarantizada a := by
  intro h
  have h' : a.laLeyLaPreve = true := h hp
  rw [hl] at h'
  exact Bool.noConfusion h'

/-! ## Art. 106: control judicial e indemnización -/

/-- [CE 106.1] Los Tribunales controlan la potestad reglamentaria y la legalidad de la actuación
administrativa, así como el sometimiento de ésta a los fines que la justifican: es controlable la
actuación ilegal y la que persigue fines distintos de los que justifican la potestad (desviación de
poder).
Interpretación: el precepto atribuye el control, no fija la consecuencia —nulidad, anulabilidad— ni el
alcance de la sentencia, que quedan a la ley; y no condiciona el control a que el acto sea ilegal: la
LJCA (art. 1.1) somete a los Tribunales toda la actuación administrativa sujeta al Derecho
Administrativo y toda disposición general de rango inferior a la ley, de modo que el predicado describe
la causa de anulación y no la existencia del control.
Caso: un reglamento contrario a la ley: un juez puede inaplicarlo en el pleito concreto o un tribunal
anularlo con efectos generales; la Constitución no escoge, lo hace la ley.
Fuente: Sinopsis del art. 106 (https://constitucion.congreso.es/detalle-articulo?numero=106): el control
abarca reglamentos y actos, incluida la desviación de poder, y la consecuencia —anulación con efectos
generales (LJCA, art. 46) o solo para el caso (LOPJ, art. 6)— la fija la ley; la nulidad y la
anulabilidad están en los arts. 47 y 48 de la Ley 39/2015. -/
def ActoAdministrativo.Controlable (a : ActoAdministrativo) : Prop :=
  a.sometidoALaLey = false ∨ a.conformeALosFines = false

instance (a : ActoAdministrativo) : Decidable a.Controlable :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ActoAdministrativo.Controlable ⟨false, true⟩ := by decide
example : ActoAdministrativo.Controlable ⟨true, false⟩ := by decide
example : ¬ ActoAdministrativo.Controlable ⟨true, true⟩ := by decide

/-- [CE 106.1] La actuación ilegal está sometida al control de los Tribunales. -/
theorem la_ilegalidad_es_controlable (a : ActoAdministrativo) (h : a.sometidoALaLey = false) :
    a.Controlable := Or.inl h

/-- [CE 106.1] La actuación que se desvía de los fines que justifican la potestad también está
sometida al control de los Tribunales, aunque sea formalmente legal. -/
theorem la_desviacion_de_poder_es_controlable (a : ActoAdministrativo)
    (h : a.conformeALosFines = false) : a.Controlable := Or.inr h

/-- [CE 103.1] [CE 106.1] Una actuación sometida a la ley y a los fines no tiene causa de anulación
por ilegalidad ni por desviación de poder. El sometimiento a los Tribunales no depende de ello: lo que
falta es la causa de anulación (LJCA, arts. 1.1 y 71.1.a), no el control. -/
theorem actuacion_legal_y_conforme_a_los_fines_no_tiene_causa_de_anulacion
    (a : ActoAdministrativo) (h : a.Conforme) (hf : a.conformeALosFines = true) :
    ¬ a.Controlable := by
  rintro (h1 | h2)
  · rw [h] at h1
    exact Bool.noConfusion h1
  · rw [hf] at h2
    exact Bool.noConfusion h2

/-- [CE 106.1] La potestad reglamentaria está sometida al control de los Tribunales: la disposición
reglamentaria que se aparta de la Constitución y de las leyes es controlable, sea desarrollo de una ley
o independiente, y la sentencia la anula con efectos generales (LJCA, art. 71.1.a).
Interpretación: el predicado describe la causa de anulación, no la existencia del control, que alcanza a
toda disposición general (LJCA, art. 1.1); la actuación singular tiene el suyo en
`ActoAdministrativo.Controlable`.
Caso: una orden ministerial que fija una tasa sin habilitación legal se enjuicia y se anula con efectos
generales; una que se ajusta a la ley se enjuicia igual y la pretensión se desestima.
Fuente: LJCA, art. 1.1 («conocerán de las pretensiones … en relación con la actuación de las
Administraciones públicas sujeta al Derecho Administrativo, con las disposiciones generales de rango
inferior a la Ley»); Sinopsis del art. 106
(https://constitucion.congreso.es/detalle-articulo?numero=106): el control abarca reglamentos y actos,
incluida la desviación de poder. -/
def Actuacion.Controlable (a : Actuacion) : Prop := a.conformeADerecho = false

instance (a : Actuacion) : Decidable a.Controlable :=
  inferInstanceAs (Decidable (_ = false))

example : Actuacion.Controlable ⟨true, false⟩ := by decide
example : ¬ Actuacion.Controlable ⟨true, true⟩ := by decide
example : ¬ Actuacion.Controlable ⟨false, true⟩ := by decide

/-- [CE 106.1] La disposición reglamentaria contraria a Derecho es controlable. -/
theorem el_reglamento_ilegal_es_controlable (a : Actuacion) (h : a.conformeADerecho = false) :
    a.Controlable := h

/-- [CE 106.1] Una disposición reglamentaria conforme a Derecho no tiene causa de anulación. -/
theorem el_reglamento_legal_no_tiene_causa_de_anulacion (a : Actuacion)
    (h : a.conformeADerecho = true) : ¬ a.Controlable := by
  simp [Actuacion.Controlable, h]

/-- [CE 106.2] Lesión sufrida por un particular en sus bienes o derechos. -/
structure Lesion where
  /-- ¿Es consecuencia del funcionamiento de los servicios públicos? -/
  consecuenciaDeLosServiciosPublicos : Bool
  /-- ¿Media fuerza mayor? -/
  fuerzaMayor : Bool
  deriving Repr, DecidableEq

/-- [CE 106.2] Hay derecho a indemnización por toda lesión en cualesquiera bienes y derechos que sea
consecuencia del funcionamiento de los servicios públicos, salvo en los casos de fuerza mayor.
Interpretación: la ley fija «los términos» del derecho; aquí se formaliza el supuesto de hecho que
determina la Constitución y no esos términos. La lesión ha de ser además antijurídica, efectiva,
evaluable económicamente e individualizada, pero la Sinopsis sitúa esos requisitos en la ley de
desarrollo (Ley 40/2015, art. 34.1) y no en el texto constitucional, de modo que el modelo no los pide.
El «deber jurídico de soportar» no es una segunda excepción constitucional: el art. 34.1 de la Ley
40/2015 lo formula como reverso de la antijuridicidad («sólo serán indemnizables las lesiones …
provenientes de daños que éste no tenga el deber jurídico de soportar»), que es donde el modelo lo deja.
Simplificación: el modelo no distingue el funcionamiento normal del anormal; la ley hace responder por
los dos (art. 32.1) y el criterio no cambia el resultado.
Caso: una farola que cae por mantenimiento defectuoso —funcionamiento anormal— es indemnizable aunque
nadie fuera culpable; una riada imprevisible y extraordinaria es fuerza mayor y no lo es; una avería
interna e imprevisible del propio servicio —caso fortuito— sí lo es, porque la fuerza mayor ha de ser
exterior al servicio.
Fuente: Sinopsis del art. 106 (https://constitucion.congreso.es/detalle-articulo?numero=106): la
responsabilidad es objetiva, «sin culpa», y solo se excluye la fuerza mayor. Ley 40/2015, art. 32.1:
responde la Administración por el funcionamiento «normal o anormal de los servicios públicos salvo en los
casos de fuerza mayor o de daños que el particular tenga el deber jurídico de soportar de acuerdo con la
Ley»; art. 34.1, segunda frase: «No serán indemnizables los daños que se deriven de hechos o
circunstancias que no se hubiesen podido prever o evitar según el estado de los conocimientos de la
ciencia o de la técnica existentes en el momento de producción de aquéllos, todo ello sin perjuicio de
las prestaciones asistenciales o económicas que las leyes puedan establecer para estos casos» (exclusión
de los riesgos del desarrollo, que no es fuerza mayor). STC 15/2016, FJ 3: la responsabilidad es objetiva
«por cualquier funcionamiento normal o anormal del servicio público, según … el art. 32.1» de la Ley
40/2015. -/
def Lesion.Indemnizable (l : Lesion) : Prop :=
  l.consecuenciaDeLosServiciosPublicos = true ∧ l.fuerzaMayor = false

instance (l : Lesion) : Decidable l.Indemnizable :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Lesion.Indemnizable ⟨true, false⟩ := by decide
example : ¬ Lesion.Indemnizable ⟨true, true⟩ := by decide
example : ¬ Lesion.Indemnizable ⟨false, false⟩ := by decide

/-- [CE 106.2] La fuerza mayor excluye el derecho a la indemnización. -/
theorem fuerza_mayor_excluye (l : Lesion) (h : l.fuerzaMayor = true) : ¬ l.Indemnizable := by
  simp [Lesion.Indemnizable, h]

/-- [CE 106.2] Sin relación con el funcionamiento de los servicios públicos no hay derecho a la
indemnización. -/
theorem sin_servicio_publico_no_hay_derecho (l : Lesion)
    (h : l.consecuenciaDeLosServiciosPublicos = false) : ¬ l.Indemnizable := by
  simp [Lesion.Indemnizable, h]

/-! ## Art. 107: el Consejo de Estado -/

/-- [CE 107] El Consejo de Estado es el supremo órgano consultivo del Gobierno. -/
def SupremoOrganoConsultivo : Organo := .consejoEstado

theorem el_consejo_de_estado_es_el_consultivo : SupremoOrganoConsultivo = .consejoEstado := rfl

example : SupremoOrganoConsultivo = .consejoEstado := by decide
example : SupremoOrganoConsultivo ≠ .tribunalSupremo := by decide

/-- [CE 107] Una ley orgánica regula la composición y la competencia del Consejo de Estado. -/
def ReservaConsejoDeEstado (t : TipoNorma) : Prop := ReservaOrganica t

instance (t : TipoNorma) : Decidable (ReservaConsejoDeEstado t) :=
  inferInstanceAs (Decidable (ReservaOrganica t))

example : ReservaConsejoDeEstado .leyOrganica := by decide
example : ¬ ReservaConsejoDeEstado .leyOrdinaria := by decide

/-- [CE 107] La composición y la competencia del Consejo de Estado no pueden regularse por ley
ordinaria: el precepto exige ley orgánica. -/
theorem el_consejo_de_estado_se_regula_por_ley_organica :
    ¬ ReservaConsejoDeEstado .leyOrdinaria := by
  decide

/-! ## Propuestas para el núcleo

Atendidas:
* `ReservaOrganica` vive en `Nucleo/Fuentes.lean`, con `Materia`, `MateriaOrganica` y
  `EsLeyEstatal`.
* `AlMenosDias` (plazo mínimo de los arts. 99.3 y 102.2) está en `Nucleo/Tiempo.lean`.

Pendientes:
* `Candidato`, `VotacionInvestidura`, `Propuesta` y `Proceso`: el procedimiento de investidura del
  art. 99 lo reutilizan los arts. 114.1 y 114.2 (Título V) y el 115.3 (art. 99.5), y exige mover a la
  vez los tipos del Título V (`Mocion`, `Fase`, `Paso`), que no se han tocado.
* El cómputo de plazos en meses o años en días aparece aquí (art. 99.5) con el parámetro
  `diasDeDosMeses`: una estructura común cambiaría el enunciado de los teoremas que lo reciben.
-/
end LeyEspanola.CE.TituloIV
