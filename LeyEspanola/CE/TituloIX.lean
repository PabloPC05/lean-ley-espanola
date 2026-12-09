import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.TribunalConstitucional
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.CE.Estructura

/-!
# Título IX. Del Tribunal Constitucional (arts. 159-165)

Se formaliza:
* la composición del Tribunal Constitucional y las mayorías que exige cada propuesta ([CE 159.1]),
  con el reparto de los doce miembros ligado a las propuestas tramitadas;
* los requisitos de sus miembros ([CE 159.2]);
* el mandato de nueve años y la renovación por terceras partes cada tres ([CE 159.3]);
* las incompatibilidades ([CE 159.4]) y las garantías de independencia e inamovilidad ([CE 159.5]);
* el nombramiento y el mandato del Presidente ([CE 160]);
* las competencias del Tribunal: el recurso de inconstitucionalidad y el alcance de la declaración
  ([CE 161.1.a]), el amparo por los derechos del art. 53.2 ([CE 161.1.b]), los conflictos de
  competencia ([CE 161.1.c]) y las demás materias ([CE 161.1.d]);
* la impugnación por el Gobierno de disposiciones y resoluciones autonómicas, con su suspensión y el
  plazo de cinco meses ([CE 161.2]);
* quién está legitimado para el recurso de inconstitucionalidad ([CE 162.1.a]) y para el amparo
  ([CE 162.1.b]), y la reserva de ley orgánica sobre los demás casos ([CE 162.2]);
* la cuestión de inconstitucionalidad y la prohibición de que suspenda la vigencia de la norma
  cuestionada ([CE 163]);
* los efectos de las sentencias: publicación con los votos particulares, cosa juzgada,
  irrecurribilidad, efectos frente a todos y subsistencia de la parte no afectada ([CE 164.1],
  [CE 164.2]);
* la reserva de ley orgánica sobre el funcionamiento, el estatuto, el procedimiento y las acciones
  ([CE 165]).

Interpretaciones:
* «Más de quince años de ejercicio profesional» (art. 159.2) se modela como `anios > 15`: quince
  años justos no bastan. `aniosDeEjercicio` son años cumplidos, de modo que quince años y medio
  cuentan como quince.
  Caso: un abogado con quince años justos de ejercicio no puede ser nombrado; con dieciséis, sí.
  Fuente: CE 159.2 y LOTC 18 («más de quince años de ejercicio profesional o en activo en la
  respectiva función»); Sinopsis del art. 159
  (https://constitucion.congreso.es/detalle-articulo?numero=159), que recuerda que la «reconocida
  competencia» es un elemento «no ausente de control» (STS de 30 de noviembre de 2023).
* El art. 159.1 fija la mayoría de tres quintos para las propuestas del Congreso y del Senado y no
  fija ninguna para la del Gobierno. La de las dos plazas del Consejo General del Poder Judicial la
  fija su ley: su Pleno las aprueba por mayoría de tres quintos.
  Caso: el Pleno del Consejo General del Poder Judicial (21 miembros, art. 122.3) propone a un
  magistrado con 11 votos: no vale; con 13, sí. La propuesta del Gobierno no necesita mayoría
  cualificada.
  Fuente: LOPJ 599.1.1.ª (BOE-A-1985-12666): «la propuesta de nombramiento, por mayoría de tres
  quintos, de los dos Magistrados del Tribunal Constitucional cuya designación corresponde al Consejo
  General del Poder Judicial»; Sinopsis del art. 159, que lo atribuye al Pleno del Consejo; LOTC 16.1
  remite a la LOPJ.
* El art. 161.2 da al Tribunal «un plazo no superior a cinco meses» para ratificar o levantar la
  suspensión; la equivalencia de esos cinco meses en días es el parámetro `diasDeCincoMeses`, porque
  la Constitución no la fija y la LOTC 80 remite el cómputo de plazos a la LOPJ y a la LEC.
  Caso: una impugnación el 31 de agosto: cinco meses de fecha a fecha vencen el 31 de enero (153
  días); contados como 150 días vencen el 28 de enero.
  Fuente: CE 161.2; LOTC 65.2, 77 y 80 (BOE-A-1979-23709). La Sinopsis del art. 161 no da regla de
  cómputo ni cita el art. 30 de la LOTC.
* El art. 159.4 remite, en su segundo párrafo, a las incompatibilidades propias del poder judicial
  (art. 127.2). La enumeración del primer párrafo es la de las incompatibilidades mínimas de la
  Constitución, no una lista cerrada: la ley de desarrollo añade el cargo de Defensor del Pueblo, los
  empleos en los Tribunales y Juzgados y las funciones directivas en asociaciones, fundaciones y
  colegios profesionales, y las incompatibilidades judiciales entran como dato.
  Caso: un magistrado del Tribunal que preside una fundación es incompatible, aunque el primer
  párrafo de la Constitución no nombre esa función.
  Fuente: LOTC 19.1 (BOE-A-1979-23709), que añade esas tres incompatibilidades y remite «en lo
  demás» a las de los miembros del Poder Judicial; Sinopsis del art. 159: la militancia «mera» en un
  partido es compatible.
* Las «demás materias» del art. 161.1.d se modelan como las que atribuya la Constitución o una ley
  orgánica, que son las fuentes que el propio precepto menciona.
  Caso: una ley ordinaria que pretenda dar al Tribunal una competencia nueva no la crea; una ley
  orgánica, sí.
  Fuente: Sinopsis del art. 161 (https://constitucion.congreso.es/detalle-articulo?numero=161): el
  apartado d) es «una cláusula genérica residual que remite a las demás materias que le atribuyan la
  Constitución o las leyes orgánicas»; LOTC 2.1.h) lo repite.
* El art. 164.1 ordena publicar las sentencias «con los votos particulares, si los hubiere».
  Caso: una sentencia con un voto particular se publica sin él: incumple el 164.1; si el magistrado
  no defendió su discrepancia en la deliberación, no hay voto particular.
  Fuente: CE 164.1; LOTC 90.2 (los votos particulares se publican con la resolución, siempre que la
  opinión discrepante «haya sido defendida en la deliberación») y LOTC 86.2 (publicación dentro de
  los treinta días siguientes al fallo).
* El art. 164.1 afirma los efectos frente a todos de las sentencias que no se limiten a la
  estimación subjetiva de un derecho y no dice nada de las que sí se limitan. Se adopta la lectura de
  que estas últimas no tienen efectos frente a todos, que es la de la ley de desarrollo.
  Caso: una sentencia de amparo que reconoce el derecho de A a un trámite no obliga a terceros; la
  que declara nulo un artículo de una ley vincula a todos desde su publicación.
  Fuente: Sinopsis del art. 164 (https://constitucion.congreso.es/detalle-articulo?numero=164), que
  lo dice expresamente de las que «se limiten a la estimación subjetiva de un derecho»; LOTC 38.1 da
  efectos generales a las sentencias de los procedimientos de inconstitucionalidad. La LOTC 55.2 no
  dice eso: regula la elevación al Pleno cuando la ley aplicada lesiona derechos.

Simplificaciones:
* [CE 163] La parálisis procesal del art. 35.3 LOTC no se modela: el planteamiento de la cuestión
  suspende provisionalmente las actuaciones del proceso judicial, y ese efecto recae sobre el
  proceso y no sobre la norma, de modo que no entra en `EfectosCuestion`.
  Caso: un juez plantea la cuestión el 1 de junio y el Tribunal la inadmite el 1 de julio; durante ese
  mes el pleito queda parado, y la norma cuestionada sigue vigente y aplicable en los demás procesos.
  El modelo no registra esa suspensión de las actuaciones.
  Fuente: LOTC 35.3 (fuentes/es/BOE-A-1979-23709.md), añadido por la LO 6/2007: «El planteamiento de
  la cuestión de constitucionalidad originará la suspensión provisional de las actuaciones en el
  proceso judicial hasta que el Tribunal Constitucional se pronuncie sobre su admisión».
-/

namespace LeyEspanola.CE.TituloIX

open LeyEspanola

/-! ## Composición (art. 159.1)

`OrigenDeLaPropuesta` y `Reparto`, con el número de miembros de cada procedencia, viven en
`Nucleo/TribunalConstitucional.lean`: los usa también la DT9, que reparte por procedencias. -/

example : Reparto.Correcto ⟨4, 4, 2, 2⟩ := by decide
example : ¬ Reparto.Correcto ⟨4, 4, 2, 1⟩ := by decide
example : ¬ Reparto.Correcto ⟨6, 4, 2, 0⟩ := by decide

/-- Con el reparto del texto el Tribunal tiene doce miembros ([CE 159.1]). -/
theorem el_reparto_da_doce_miembros (r : Reparto) (h : r.Correcto) : r.Total = 12 := by
  rcases h with ⟨h1, h2, h3, h4⟩
  simp [Reparto.Total, OrigenDeLaPropuesta.Miembros, h1, h2, h3, h4]

/-- [CE 159.1] Doce propuestas repartidas cuatro del Congreso, cuatro del Senado, dos del Gobierno y
dos del Consejo General del Poder Judicial dan el reparto que el precepto ordena. -/
theorem doce_propuestas_dan_el_reparto_del_precepto :
    (Reparto.De
      [.congreso, .congreso, .congreso, .congreso,
       .senado, .senado, .senado, .senado,
       .gobierno, .gobierno,
       .consejoGeneralPoderJudicial, .consejoGeneralPoderJudicial]).Correcto := by
  decide

/-- [CE 159.1] Con menos de doce propuestas el reparto no es el del precepto. -/
example : ¬ (Reparto.De [.congreso, .congreso, .congreso, .congreso]).Correcto := by decide

/-- Una propuesta de miembro del Tribunal Constitucional. -/
structure Propuesta where
  origen : OrigenDeLaPropuesta := .congreso
  /-- Votación del órgano que propone: la Cámara, o el Pleno del Consejo General del Poder Judicial.
  Para el Gobierno no se evalúa. -/
  votacion : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- Órgano que nombra. -/
  nombra : Organo := .rey
  deriving Repr, DecidableEq

/-- [CE 159.1] Las propuestas del Congreso y del Senado exigen mayoría de tres quintos de sus
miembros: es la única mayoría que fija el precepto. -/
def Propuesta.ExigeTresQuintos (p : Propuesta) : Prop :=
  p.origen = .congreso ∨ p.origen = .senado

instance (p : Propuesta) : Decidable p.ExigeTresQuintos :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ({ origen := .senado } : Propuesta).ExigeTresQuintos := by decide
example : ¬ ({ origen := .gobierno } : Propuesta).ExigeTresQuintos := by decide
example : ¬ ({ origen := .consejoGeneralPoderJudicial } : Propuesta).ExigeTresQuintos := by decide

/-- [CE 159.1] La mayoría de tres quintos que ha de alcanzar cada propuesta: la que el precepto exige
a las Cámaras y, para las dos plazas del Consejo General del Poder Judicial, la que su ley exige a su
Pleno.

Caso: con 21 miembros en el Pleno del Consejo, 11 votos no llegan a los tres quintos (63 > 55) y 13
sí (65 ≥ 63).
Fuente: LOTC 16.1 remite a la LOPJ; LOPJ 599.1.1.ª (BOE-A-1985-12666): «la propuesta de nombramiento,
por mayoría de tres quintos, de los dos Magistrados del Tribunal Constitucional cuya designación
corresponde al Consejo General del Poder Judicial»; Sinopsis del art. 159
(https://constitucion.congreso.es/detalle-articulo?numero=159): es el Pleno del Consejo el que hace la
propuesta por mayoría de tres quintos. -/
def Propuesta.ExigeTresQuintosPorLey (p : Propuesta) : Prop :=
  p.ExigeTresQuintos ∨ p.origen = .consejoGeneralPoderJudicial

instance (p : Propuesta) : Decidable p.ExigeTresQuintosPorLey :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- La Constitución no exige tres quintos al Consejo General del Poder Judicial; su ley, sí
([CE 159.1]). -/
theorem el_consejo_no_los_exige_por_la_constitucion_pero_si_por_su_ley :
    ¬ ({ origen := .consejoGeneralPoderJudicial } : Propuesta).ExigeTresQuintos ∧
      ({ origen := .consejoGeneralPoderJudicial } : Propuesta).ExigeTresQuintosPorLey := by
  decide

/-- [CE 159.1] Los doce miembros del Tribunal Constitucional son nombrados por el Rey; la propuesta es
válida si, además, cuando hay mayoría exigida, hay votación real —miembros y votos coherentes— y
alcanza los tres quintos de sus miembros.

Interpretación: sin votación no hay mayoría que valga; por eso la propuesta de una Cámara con cero
miembros no es válida, aunque los tres quintos de cero se alcancen trivialmente. La mayoría que se
pide es la de `ExigeTresQuintosPorLey`: la de la Constitución para las Cámaras y la de la LOPJ para el
Pleno del Consejo.
Caso: el Pleno del Consejo (21 miembros) propone con 13 votos: válida; con 11, no.
Fuente: LOPJ 599.1.1.ª y LOTC 16.1; Sinopsis del art. 159. -/
def Propuesta.Valida (p : Propuesta) : Prop :=
  p.nombra = .rey ∧
    (p.ExigeTresQuintosPorLey →
      0 < p.votacion.miembros ∧ p.votacion.Coherente ∧ Mayoria.tresQuintos.Alcanza p.votacion)

instance (p : Propuesta) : Decidable p.Valida := inferInstanceAs (Decidable (_ ∧ _))

/-- Propuesta del Congreso con 210 votos de 350: los tres quintos exactos. -/
def propuestaDelCongreso : Propuesta :=
  { origen := .congreso, votacion := { miembros := 350, aFavor := 210, enContra := 140 } }

/-- La misma propuesta con un voto menos. -/
def propuestaDelCongresoSinTresQuintos : Propuesta :=
  { propuestaDelCongreso with votacion := { miembros := 350, aFavor := 209, enContra := 141 } }

/-- Propuesta del Senado sin los tres quintos. -/
def propuestaDelSenadoSinTresQuintos : Propuesta :=
  { origen := .senado, votacion := { miembros := 265, aFavor := 158, enContra := 107 } }

/-- Propuesta del Gobierno, para la que la Constitución no fija mayoría. -/
def propuestaDelGobierno : Propuesta := { origen := .gobierno }

/-- Propuesta del Pleno del Consejo General del Poder Judicial con los votos que se indiquen de sus
21 miembros. -/
def propuestaDelConsejo (aFavor : Nat) : Propuesta :=
  { origen := .consejoGeneralPoderJudicial
    votacion := { miembros := 21, aFavor := aFavor, enContra := 21 - aFavor } }

/-- Propuesta del Gobierno nombrada por el Gobierno y no por el Rey. -/
def propuestaDelGobiernoSinElRey : Propuesta := { propuestaDelGobierno with nombra := .gobierno }

example : propuestaDelCongreso.Valida := by decide
example : ¬ propuestaDelCongresoSinTresQuintos.Valida := by decide
example : propuestaDelGobierno.Valida := by decide
example : (propuestaDelConsejo 13).Valida := by decide
example : ¬ (propuestaDelConsejo 11).Valida := by decide

/-- [CE 159.1] Una propuesta del Congreso sin ninguna votación no es válida: los tres quintos no se
alcanzan sobre cero miembros. -/
example : ¬ ({ origen := .congreso } : Propuesta).Valida := by decide

/-- [CE 159.1] Una votación con más votos que miembros no es una votación: la propuesta no vale. -/
example :
    ¬ ({ origen := .senado,
         votacion := { miembros := 100, aFavor := 90, enContra := 30 } } : Propuesta).Valida := by
  decide

/-- Sin tres quintos del Congreso no hay propuesta válida ([CE 159.1]). -/
theorem sin_tres_quintos_del_congreso_no_hay_propuesta :
    ¬ propuestaDelCongresoSinTresQuintos.Valida := by decide

/-- Sin tres quintos del Senado tampoco ([CE 159.1]). -/
theorem sin_tres_quintos_del_senado_no_hay_propuesta :
    ¬ propuestaDelSenadoSinTresQuintos.Valida := by decide

/-- El Gobierno propone dos miembros sin mayoría cualificada: la Constitución no se la exige
([CE 159.1]). -/
theorem el_gobierno_no_necesita_tres_quintos : propuestaDelGobierno.Valida := by decide

/-- El Pleno del Consejo General del Poder Judicial propone por mayoría de tres quintos, como exige su
ley: con 11 votos de 21 no hay propuesta válida ([CE 159.1]). -/
theorem el_consejo_propone_por_tres_quintos :
    (propuestaDelConsejo 13).Valida ∧ ¬ (propuestaDelConsejo 11).Valida := by
  decide

example : ¬ propuestaDelGobiernoSinElRey.Valida := by decide

/-- Al Tribunal Constitucional lo nombra el Rey: la propuesta del Gobierno no basta por sí sola
([CE 159.1]). -/
theorem el_tribunal_lo_nombra_el_rey : ¬ propuestaDelGobiernoSinElRey.Valida := by decide

/-! ## Requisitos de los miembros (art. 159.2) -/

/-- Categorías profesionales de las que han de salir los miembros del Tribunal. -/
inductive Categoria where
  | magistrado
  | fiscal
  | profesorDeUniversidad
  | funcionarioPublico
  | abogado
  /-- Quien no pertenece a ninguna de las categorías del precepto. -/
  | ninguna
  deriving Repr, DecidableEq

/-- Requisitos de un candidato a miembro del Tribunal Constitucional. -/
structure Requisitos where
  categoria : Categoria := .ninguna
  /-- ¿Es jurista de reconocida competencia? -/
  reconocidaCompetencia : Bool := false
  /-- Años de ejercicio profesional. -/
  aniosDeEjercicio : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 159.2] Los miembros del Tribunal Constitucional deberán ser nombrados entre Magistrados y
Fiscales, Profesores de Universidad, funcionarios públicos y Abogados, todos ellos juristas de
reconocida competencia con más de quince años de ejercicio profesional. -/
def Requisitos.Cumple (r : Requisitos) : Prop :=
  r.categoria ≠ .ninguna ∧ r.reconocidaCompetencia = true ∧ r.aniosDeEjercicio > 15

instance (r : Requisitos) : Decidable r.Cumple := inferInstanceAs (Decidable (_ ∧ _))

example : Requisitos.Cumple ⟨.abogado, true, 16⟩ := by decide
example : ¬ Requisitos.Cumple ⟨.abogado, true, 15⟩ := by decide
example : ¬ Requisitos.Cumple ⟨.ninguna, true, 30⟩ := by decide
example : ¬ Requisitos.Cumple ⟨.magistrado, false, 30⟩ := by decide

/-- Quince años justos de ejercicio profesional no bastan para ser miembro del Tribunal
Constitucional ([CE 159.2]). -/
theorem quince_anios_no_bastan_para_el_constitucional :
    ¬ Requisitos.Cumple ⟨.magistrado, true, 15⟩ := by decide

/-- Y no basta ser jurista de reconocida competencia sin pertenecer a ninguna de las categorías del
precepto ([CE 159.2]). -/
theorem hay_que_ser_de_una_de_las_categorias_del_159_2 :
    ¬ Requisitos.Cumple ⟨.ninguna, true, 40⟩ := by decide

/-! ## Mandato y renovación (art. 159.3) -/

/-- Miembros del Tribunal Constitucional. -/
def miembros : Nat := 12

/-- Años de mandato de cada miembro ([CE 159.3]). -/
def aniosDeMandato : Nat := 9

/-- Años entre renovaciones parciales ([CE 159.3]). -/
def aniosEntreRenovaciones : Nat := 3

/-- Miembros que se renuevan en cada tanda ([CE 159.3]). -/
def miembrosPorRenovacion : Nat := miembros / 3

example : miembros = 12 := by decide
example : aniosDeMandato = 9 := by decide

/-- [CE 159.3] La renovación es por terceras partes: cada tres años se renuevan cuatro miembros
(doce entre tres). -/
theorem cada_renovacion_afecta_a_cuatro_miembros : miembrosPorRenovacion = 4 := by decide

/-- [CE 159.3] Comprobación de consistencia de las cifras del precepto: el mandato de nueve años
abarca tres tandas de tres años, y las tres tandas de cuatro miembros cubren los doce del Tribunal.
No es una regla del texto, sino la verificación de que los números que fija encajan entre sí. -/
theorem el_mandato_cubre_tres_renovaciones :
    aniosDeMandato = aniosEntreRenovaciones * 3 ∧ miembros = miembrosPorRenovacion * 3 := by
  decide

/-! ## Incompatibilidades y garantías (arts. 159.4 y 159.5) -/

/-- Actividades y cargos a efectos de las incompatibilidades del art. 159.4. -/
inductive Actividad where
  | mandatoRepresentativo
  | cargoPoliticoOAdministrativo
  | defensorDelPueblo
  | funcionDirectivaEnPartidoOSindicato
  | empleoAlServicioDeUnPartidoOSindicato
  | funcionDirectivaEnAsociacionFundacionOColegio
  | carreraJudicialOFiscal
  | empleoEnTribunales
  | actividadProfesionalOMercantil
  /-- Una actividad que el primer párrafo del art. 159.4 no enumera y cuya incompatibilidad solo puede
  venir de la remisión al régimen del Poder Judicial. -/
  | otraActividad
  /-- No desempeñar ninguna de las anteriores. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [CE 159.4] La condición de miembro del Tribunal Constitucional es incompatible con todo mandato
representativo, con los cargos políticos o administrativos, con el desempeño de funciones directivas
en un partido político o en un sindicato y con el empleo al servicio de los mismos, con el ejercicio
de las carreras judicial y fiscal y con cualquier actividad profesional o mercantil.

Interpretación: la enumeración del primer párrafo son las incompatibilidades mínimas de la
Constitución, no una lista cerrada: la ley de desarrollo añade el cargo de Defensor del Pueblo, los
empleos en los Tribunales y Juzgados y las funciones directivas en asociaciones, fundaciones y
colegios profesionales, y el segundo párrafo remite a las incompatibilidades propias de los miembros
del poder judicial.
Caso: un magistrado del Tribunal que preside una fundación es incompatible, aunque el primer párrafo
del precepto no nombre esa función.
Fuente: LOTC 19.1 (BOE-A-1979-23709), que declara el cargo incompatible «con el de Defensor del
Pueblo», con «empleos de todas clases en los Tribunales y Juzgados» y con «funciones directivas en los
partidos políticos, sindicatos, asociaciones, fundaciones y colegios profesionales», y remite «en lo
demás» a las incompatibilidades de los miembros del Poder Judicial; Sinopsis del art. 159
(https://constitucion.congreso.es/detalle-articulo?numero=159): la militancia «mera» en un partido es
compatible. -/
def Incompatible : Actividad → Prop
  | .ninguna => False
  | .otraActividad => False
  | _ => True

instance : DecidablePred Incompatible := fun a => by
  cases a <;> simp only [Incompatible] <;> infer_instance

/-- [CE 159.4] [CE 127.2] Incompatibilidades propias de los miembros del Poder Judicial, que el
segundo párrafo del art. 159.4 extiende a los del Tribunal. Se reciben como dato: su contenido lo fija
el Título VI.
Caso: una actividad que el primer párrafo no enumera es compatible si el régimen judicial no la
declara incompatible, e incompatible si sí.
Fuente: CE 159.4, segundo párrafo, y 127.2; LOTC 19.1: «en lo demás, los miembros del Tribunal
Constitucional tendrán las incompatibilidades propias de los miembros del Poder Judicial».
-- ENLACE: CE art. 127.2 (TituloVI). Se mantiene por un ciclo de importaciones: `TituloVI` importa
`TituloIX` (usa `ObjetoDelRecursoDeInconstitucionalidad` en su teorema sobre el control de normas),
así que `TituloIX` no puede importar `TituloVI`. Además `TituloVI.RegimenDeIncompatibilidades` solo
modela la norma que lo establece y si asegura la independencia, no una lista de actividades: esta
estructura es el parámetro que el art. 159.4 deja a la ley y no copia ninguna definición de ese
título.
-/
structure IncompatibilidadesJudiciales where
  /-- Actividades que el régimen del Poder Judicial declara incompatibles. -/
  actividades : List Actividad := []
  deriving Repr

/-- [CE 159.4] ¿Es incompatible con el cargo la actividad? Lo es si la enumera el primer párrafo del
precepto o si la declara incompatible el régimen del Poder Judicial al que remite el segundo. -/
def IncompatibleConElCargo (j : IncompatibilidadesJudiciales) (a : Actividad) : Prop :=
  Incompatible a ∨ j.actividades.elem a = true

instance (j : IncompatibilidadesJudiciales) (a : Actividad) : Decidable (IncompatibleConElCargo j a) :=
  inferInstanceAs (Decidable (Incompatible a ∨ j.actividades.elem a = true))

example : Incompatible .carreraJudicialOFiscal := by decide
example : ¬ Incompatible .ninguna := by decide
example : ¬ Incompatible .otraActividad := by decide
/-- Las incompatibilidades que añade la ley de desarrollo. -/
example : Incompatible .defensorDelPueblo ∧ Incompatible .empleoEnTribunales ∧
    Incompatible .funcionDirectivaEnAsociacionFundacionOColegio := by
  decide
/-- Una actividad que el primer párrafo no enumera lo es si el régimen judicial la declara
incompatible, y no lo es si no. -/
example : IncompatibleConElCargo { actividades := [.otraActividad] } .otraActividad := by decide
example : ¬ IncompatibleConElCargo {} .otraActividad := by decide

/-- Ninguna de las actividades enumeradas en el art. 159.4 es compatible con el cargo ([CE 159.4]).
-/
theorem las_actividades_del_159_4_son_todas_incompatibles :
    Incompatible .mandatoRepresentativo ∧ Incompatible .cargoPoliticoOAdministrativo ∧
      Incompatible .funcionDirectivaEnPartidoOSindicato ∧
      Incompatible .empleoAlServicioDeUnPartidoOSindicato ∧
      Incompatible .carreraJudicialOFiscal ∧ Incompatible .actividadProfesionalOMercantil := by
  decide

/-- La lista de incompatibilidades del art. 159.4 no es cerrada: la ley de desarrollo y la remisión al
régimen judicial añaden cargos ([CE 159.4], [CE 127.2]). -/
theorem la_lista_del_159_4_no_es_cerrada :
    Incompatible .defensorDelPueblo ∧ Incompatible .empleoEnTribunales ∧
      Incompatible .funcionDirectivaEnAsociacionFundacionOColegio ∧
        IncompatibleConElCargo { actividades := [.otraActividad] } .otraActividad := by
  decide

/-- Un magistrado del Tribunal que presida una fundación es incompatible: la remisión de la ley de
desarrollo lo alcanza aunque el primer párrafo no lo nombre ([CE 159.4]). -/
theorem presidir_una_fundacion_es_incompatible :
    IncompatibleConElCargo {} .funcionDirectivaEnAsociacionFundacionOColegio := by decide

/-- Un miembro del Tribunal Constitucional no puede ser, a la vez, juez en activo ([CE 159.4]). -/
theorem un_miembro_del_constitucional_no_puede_ser_juez :
    Incompatible .carreraJudicialOFiscal := by decide

/-- Garantías del ejercicio del mandato. -/
structure Garantias where
  independiente : Bool := false
  inamovible : Bool := false
  deriving Repr, DecidableEq

/-- [CE 159.5] Los miembros del Tribunal Constitucional serán independientes e inamovibles en el
ejercicio de su mandato. -/
def Garantias.Completas (g : Garantias) : Prop :=
  g.independiente = true ∧ g.inamovible = true

instance (g : Garantias) : Decidable g.Completas := inferInstanceAs (Decidable (_ ∧ _))

example : Garantias.Completas ⟨true, true⟩ := by decide
example : ¬ Garantias.Completas ⟨true, false⟩ := by decide

/-- Sin inamovilidad no hay garantía del mandato ([CE 159.5]). -/
theorem sin_inamovilidad_no_hay_garantia :
    ¬ Garantias.Completas ⟨true, false⟩ := by decide

/-! ## Presidente del Tribunal (art. 160) -/

/-- Nombramiento del Presidente del Tribunal Constitucional. -/
structure NombramientoDelPresidente where
  /-- ¿Se nombra entre los miembros del Tribunal? -/
  entreSusMiembros : Bool := false
  /-- Órgano que propone. -/
  propone : Organo := .tribunalConstitucional
  /-- Órgano que nombra. -/
  nombra : Organo := .rey
  /-- Duración del mandato en años. -/
  aniosDeMandato : Nat := 3
  deriving Repr, DecidableEq

/-- [CE 160] El Presidente del Tribunal Constitucional será nombrado entre sus miembros por el Rey,
a propuesta del mismo Tribunal en pleno y por un período de tres años. -/
def NombramientoDelPresidente.Valido (n : NombramientoDelPresidente) : Prop :=
  n.entreSusMiembros = true ∧ n.propone = .tribunalConstitucional ∧ n.nombra = .rey ∧
    n.aniosDeMandato = 3

instance (n : NombramientoDelPresidente) : Decidable n.Valido :=
  inferInstanceAs (Decidable (_ ∧ _))

example : NombramientoDelPresidente.Valido ⟨true, .tribunalConstitucional, .rey, 3⟩ := by decide
example : ¬ NombramientoDelPresidente.Valido ⟨true, .gobierno, .rey, 3⟩ := by decide
example : ¬ NombramientoDelPresidente.Valido ⟨true, .tribunalConstitucional, .rey, 9⟩ := by decide
example : ¬ NombramientoDelPresidente.Valido ⟨false, .tribunalConstitucional, .rey, 3⟩ := by decide

/-- El Gobierno no propone al Presidente del Tribunal Constitucional: lo propone el propio Tribunal
en pleno ([CE 160]). -/
theorem el_gobierno_no_propone_al_presidente_del_constitucional :
    ¬ NombramientoDelPresidente.Valido ⟨true, .gobierno, .rey, 3⟩ := by decide

/-- El Presidente del Tribunal Constitucional dura tres años, no los nueve de los vocales
([CE 160]). -/
theorem el_presidente_dura_tres_anios :
    ¬ NombramientoDelPresidente.Valido ⟨true, .tribunalConstitucional, .rey, 9⟩ := by decide

/-- Y ha de ser miembro del Tribunal: no se puede nombrar a un jurista ajeno ([CE 160]). -/
theorem el_presidente_sale_de_sus_miembros :
    ¬ NombramientoDelPresidente.Valido ⟨false, .tribunalConstitucional, .rey, 3⟩ := by decide

/-! ## Competencias (art. 161.1) -/

/-- [CE 161.1.a] [CE 161.1.d] El recurso de inconstitucionalidad alcanza a las leyes y disposiciones
normativas con fuerza de ley y, por la atribución que la Constitución o una ley orgánica hacen al
Tribunal, a los Tratados internacionales y a los Reglamentos de las Cámaras y de las Asambleas
legislativas de las Comunidades Autónomas.

Interpretación: el apartado a) es el título constitucional del recurso y el apartado d) permite que la
Constitución o una ley orgánica atribuyan al Tribunal otras materias; el modelo recoge la atribución
del art. 27.2 de la LOTC. Esa atribución no hace objeto del recurso a cualquier reglamento, solo a los
de las Cámaras y al de la Asamblea legislativa autonómica.
Caso: un recurso contra el Reglamento del Congreso y otro contra un Tratado internacional se admiten
aunque no sean leyes; uno contra un reglamento del Gobierno no, porque no tiene rango de ley; y el
recurso de cincuenta y dos diputados contra el Real Decreto 463/2020, de 14 de marzo, que declaró el
estado de alarma, se admite porque ese decreto tiene valor de ley, mientras que la Orden ministerial
que lo desarrollaba no era impugnable por esta vía.
Fuente: CE 161.1.d; LOTC 27.2 (fuentes/es/BOE-A-1979-23709.md), que declara susceptibles de
declaración de inconstitucionalidad «b) Las demás Leyes, disposiciones normativas y actos del Estado
con fuerza de Ley», «c) Los Tratados Internacionales», «d) Los Reglamentos de las Cámaras y de las
Cortes Generales» y «f) Los Reglamentos de las Asambleas legislativas de las Comunidades Autónomas»,
y LOTC 32.1, que legitima también contra «Tratados Internacionales y Reglamentos de las Cámaras»;
Sinopsis del art. 161 (https://constitucion.congreso.es/detalle-articulo?numero=161): «el Tribunal
Constitucional ha añadido los reglamentos parlamentarios (entre otras, STC 226/2004)»; Sinopsis del
art. 116 y STC 83/2016 para el valor de ley del decreto de alarma; STC 148/2021, que resolvió el
recurso contra el Real Decreto 463/2020. -/
def ObjetoDelRecursoDeInconstitucionalidad (t : TipoNorma) : Prop :=
  t.rangoDeLey = true ∨ t = .tratadoInternacional ∨ t = .reglamentoParlamentario ∨
    t = .reglamentoDeAsambleaAutonomica

instance (t : TipoNorma) : Decidable (ObjetoDelRecursoDeInconstitucionalidad t) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

example : ObjetoDelRecursoDeInconstitucionalidad .leyOrganica := by decide
example : ObjetoDelRecursoDeInconstitucionalidad .decretoLey := by decide
/-- [CE 161.1.a] LOTC 27.2.c: los Tratados internacionales son objeto del recurso aunque no sean
leyes. -/
example : ObjetoDelRecursoDeInconstitucionalidad .tratadoInternacional := by decide
/-- [CE 161.1.a] LOTC 27.2.d: el Reglamento del Congreso también (STC 226/2004). -/
example : ObjetoDelRecursoDeInconstitucionalidad .reglamentoParlamentario := by decide
/-- [CE 161.1.a] LOTC 27.2.f: y el de la Asamblea legislativa de una Comunidad. -/
example : ObjetoDelRecursoDeInconstitucionalidad .reglamentoDeAsambleaAutonomica := by decide
/-- [CE 161.1.a] STC 148/2021: el decreto que declara el estado de alarma tiene valor de ley y es
impugnable por la vía del recurso. -/
example : ObjetoDelRecursoDeInconstitucionalidad .decretoDeEstadoExcepcional := by decide
example : ¬ ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide

/-- Un reglamento del Gobierno no es objeto del recurso de inconstitucionalidad por la vía del art.
161.1.a): no tiene rango de ley ([CE 161.1]). -/
theorem un_reglamento_no_es_objeto_del_recurso :
    ¬ ObjetoDelRecursoDeInconstitucionalidad .reglamento := by decide

/-- [CE 161.1.a] Los Tratados y los Reglamentos de las Cámaras sí son objeto del recurso aunque no
tengan rango de ley (LOTC 27.2.c y d). -/
theorem tratados_y_reglamentos_de_las_camaras_si_son_objeto :
    ObjetoDelRecursoDeInconstitucionalidad .tratadoInternacional ∧
      ObjetoDelRecursoDeInconstitucionalidad .reglamentoParlamentario := by decide

/-- [CE 161.1.a] El decreto de declaración del estado de alarma se enjuicia por el recurso de
inconstitucionalidad: tiene valor de ley (STC 148/2021, STC 183/2021). -/
theorem el_decreto_de_alarma_admite_recurso :
    ObjetoDelRecursoDeInconstitucionalidad .decretoDeEstadoExcepcional := by decide

/-- Declaración de inconstitucionalidad de una norma interpretada por la jurisprudencia. -/
structure DeclaracionDeInconstitucionalidad where
  norma : TipoNorma := .leyOrdinaria
  /-- ¿La norma había sido interpretada por la jurisprudencia? -/
  interpretadaPorLaJurisprudencia : Bool := false
  /-- Sentencias recaídas sobre la norma así interpretada. -/
  sentenciasRecaidas : Nat := 0
  /-- Sentencias que la declaración anula por haber perdido el valor de cosa juzgada. -/
  sentenciasAnuladas : Nat := 0
  /-- ¿La anulación es la revisión que el art. 40.1 de la LOTC permite —procesos penales o
  contencioso-administrativos sancionadores en que, como consecuencia de la nulidad de la norma,
  resulte una reducción de la pena o de la sanción o una exclusión, exención o limitación de la
  responsabilidad—? -/
  revisionDelArt40_1DeLaLOTC : Bool := false
  deriving Repr, DecidableEq

/-- [CE 161.1] La declaración de inconstitucionalidad de una norma jurídica con rango de ley,
interpretada por la jurisprudencia, afecta a ésta. -/
def DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    (d : DeclaracionDeInconstitucionalidad) : Prop :=
  d.norma.rangoDeLey = true ∧ d.interpretadaPorLaJurisprudencia = true

instance (d : DeclaracionDeInconstitucionalidad) : Decidable d.AfectaALaJurisprudencia :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 161.1] «Si bien la sentencia o sentencias recaídas no perderán el valor de cosa juzgada»: la
declaración no anula las sentencias recaídas sobre la norma así interpretada, salvo la revisión que la
ley orgánica permite a favor del condenado.

Interpretación: el precepto niega el efecto revisor de la declaración, pero no lo prohíbe en todo caso:
la LOTC 40.1 exceptúa los procesos penales o contencioso-administrativos referentes a un procedimiento
sancionador en que, como consecuencia de la nulidad de la norma aplicada, resulte una reducción de la
pena o de la sanción o una exclusión, exención o limitación de la responsabilidad. El modelo recoge esa
excepción como dato (`revisionDelArt40_1DeLaLOTC`) y no como umbral, porque exige comparar la pena o la
sanción impuesta con la que la norma anulada permitía.
Caso: la sentencia firme que condenó por un tipo penal declarado después inconstitucional puede
revisarse por la LOTC 40.1 y el art. 161.1 no lo impide; anular una sentencia civil firme por la misma
declaración, en cambio, infringe el precepto.
Fuente: CE 161.1; LOTC 40.1 (fuentes/es/BOE-A-1979-23709.md); Sinopsis del art. 164
(https://constitucion.congreso.es/detalle-articulo?numero=164) y del art. 161
(https://constitucion.congreso.es/detalle-articulo?numero=161), que remiten a la ley orgánica los
efectos de la declaración sobre los procesos fenecidos. -/
def DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada
    (d : DeclaracionDeInconstitucionalidad) : Prop :=
  d.sentenciasAnuladas = 0 ∨ d.revisionDelArt40_1DeLaLOTC = true

instance (d : DeclaracionDeInconstitucionalidad) : Decidable d.RespetaLaCosaJuzgada :=
  inferInstanceAs (Decidable (_ ∨ _))

example : DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    ⟨.leyOrdinaria, true, 3, 0, false⟩ := by decide
example : ¬ DeclaracionDeInconstitucionalidad.AfectaALaJurisprudencia
    ⟨.leyOrdinaria, false, 3, 0, false⟩ := by decide
example : DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada
    ⟨.leyOrdinaria, true, 3, 0, false⟩ := by decide
/-- [CE 161.1] LOTC 40.1: anular una sentencia recaída sí es conforme cuando es la revisión que la ley
orgánica permite a favor del condenado. -/
example : DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada
    ⟨.leyOrdinaria, true, 3, 1, true⟩ := by decide
example : ¬ DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada
    ⟨.leyOrdinaria, true, 3, 1, false⟩ := by decide

/-- [CE 161.1] La declaración afecta a la jurisprudencia, pero no anula las sentencias recaídas: la
que las anula infringe el precepto, salvo que sea la revisión a favor del condenado del art. 40.1 de la
LOTC. -/
theorem anular_sentencias_recaidas_infringe_el_precepto (d : DeclaracionDeInconstitucionalidad)
    (h : d.sentenciasAnuladas > 0) (h40 : d.revisionDelArt40_1DeLaLOTC = false) :
    ¬ d.RespetaLaCosaJuzgada := by
  rintro (h0 | hr)
  · omega
  · rw [h40] at hr
    exact Bool.noConfusion hr

/-- [CE 161.1] Y al revés: la revisión que la LOTC 40.1 permite —la que reduce la pena o la sanción o
excluye, exime o limita la responsabilidad— no es una infracción del precepto, aunque anule sentencias
recaídas. -/
theorem la_revision_del_40_1_no_infringe_el_precepto (d : DeclaracionDeInconstitucionalidad)
    (h40 : d.revisionDelArt40_1DeLaLOTC = true) : d.RespetaLaCosaJuzgada := by
  simp [DeclaracionDeInconstitucionalidad.RespetaLaCosaJuzgada, h40]

/-- [CE 161.1.b] Los preceptos cuyos derechos y libertades protege el recurso de amparo: el art.
161.1.b remite a «los derechos y libertades referidos en el artículo 53, 2», así que es exactamente
`amparo` del núcleo (art. 14, Sección 1.ª del Capítulo 2.º del Título I y la objeción de conciencia
del art. 30.2), con la misma granularidad de apartado.
Caso: un recurso por el servicio militar del art. 30.1 no es de la competencia del Tribunal por esta
vía; uno por la objeción de conciencia del art. 30.2 sí.
Fuente: texto de los arts. 53.2 y 161.1.b; LOTC, art. 41.1 (fuentes/es/BOE-A-1979-23709.md), que
nombra «la objeción de conciencia reconocida en el artículo treinta». -/
def AmparoProtege (p : Precepto) : Bool := amparo p

example : AmparoProtege { articulo := 14 } := by decide
example : AmparoProtege { articulo := 24, apartado := some 2 } := by decide
example : AmparoProtege { articulo := 30, apartado := some 2 } := by decide
example : ¬ AmparoProtege { articulo := 30, apartado := some 1 } := by decide
/-- Un derecho de la Sección 2.ª del Capítulo 2.º (el art. 35) no está entre los del art. 53.2. -/
example : ¬ AmparoProtege { articulo := 35, apartado := some 1 } := by decide

/-- Recurso de amparo por violación de los derechos del art. 53.2 ([CE 53.2]). -/
structure RecursoDeAmparo where
  /-- Precepto que reconoce el derecho o libertad cuya violación se invoca. -/
  derechoInvocado : Precepto := { articulo := 14 }
  /-- ¿Se cumplen los casos y formas que la ley establece para la admisión? -/
  cumpleLosCasosYFormasDeLaLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 161.1.b] El Tribunal conoce del recurso de amparo por violación de los derechos y libertades
referidos en el art. 53.2: la competencia se determina por el derecho invocado. -/
def RecursoDeAmparo.EsDeLaCompetenciaDelTribunal (r : RecursoDeAmparo) : Prop :=
  AmparoProtege r.derechoInvocado = true

instance (r : RecursoDeAmparo) : Decidable r.EsDeLaCompetenciaDelTribunal :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 161.1.b] La admisión del recurso queda a «los casos y formas que la ley establezca»: la
Constitución no la decide y el modelo la recoge como dato, separada de la competencia. -/
def RecursoDeAmparo.Admisible (r : RecursoDeAmparo) : Prop :=
  r.cumpleLosCasosYFormasDeLaLey = true

instance (r : RecursoDeAmparo) : Decidable r.Admisible :=
  inferInstanceAs (Decidable (_ = true))

example : RecursoDeAmparo.EsDeLaCompetenciaDelTribunal ⟨{ articulo := 24 }, false⟩ := by decide
example : ¬ RecursoDeAmparo.EsDeLaCompetenciaDelTribunal ⟨{ articulo := 35 }, true⟩ := by decide
example : ¬ RecursoDeAmparo.EsDeLaCompetenciaDelTribunal ⟨{ articulo := 30, apartado := some 1 }, true⟩ := by decide
example : RecursoDeAmparo.Admisible ⟨{ articulo := 24 }, true⟩ := by decide
example : ¬ RecursoDeAmparo.Admisible ⟨{ articulo := 24 }, false⟩ := by decide

/-- [CE 161.1.b] La admisión no cambia la competencia: el Tribunal conoce del recurso por el derecho
invocado, cumpla o no los casos y formas que la ley establece para admitirlo. -/
theorem la_admision_no_cambia_la_competencia (r : RecursoDeAmparo) :
    (⟨r.derechoInvocado, true⟩ : RecursoDeAmparo).EsDeLaCompetenciaDelTribunal ↔
      (⟨r.derechoInvocado, false⟩ : RecursoDeAmparo).EsDeLaCompetenciaDelTribunal := by
  simp [RecursoDeAmparo.EsDeLaCompetenciaDelTribunal]

/-- Conflictos de competencia. -/
inductive Conflicto where
  | entreElEstadoYUnaComunidad
  | entreComunidades
  /-- Conflicto entre otros sujetos. -/
  | otrosSujetos
  deriving Repr, DecidableEq

/-- [CE 161.1.c] El Tribunal conoce de los conflictos de competencia entre el Estado y las Comunidades
Autónomas o de los de éstas entre sí. -/
def Conflicto.EsDeLosDelApartadoC : Conflicto → Prop
  | .entreElEstadoYUnaComunidad | .entreComunidades => True
  | .otrosSujetos => False

instance : DecidablePred Conflicto.EsDeLosDelApartadoC := fun c => by
  cases c <;> simp only [Conflicto.EsDeLosDelApartadoC] <;> infer_instance

example : Conflicto.EsDeLosDelApartadoC .entreComunidades := by decide
example : ¬ Conflicto.EsDeLosDelApartadoC .otrosSujetos := by decide

/-- [CE 161.1.d] Los conflictos entre otros sujetos no están en el apartado c): el apartado d) permite
que la Constitución o una ley orgánica atribuyan al Tribunal esas y otras materias (los conflictos
entre órganos constitucionales, por ejemplo), de modo que el modelo no afirma que el Tribunal carezca
de competencia sobre ellos. -/
def CompetenciaDelTribunal (t : TipoNorma) (c : Conflicto) : Prop :=
  c.EsDeLosDelApartadoC ∨ (t = .leyOrganica ∧ c = .otrosSujetos)

instance (t : TipoNorma) (c : Conflicto) : Decidable (CompetenciaDelTribunal t c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 161.1.d] Las demás materias que le atribuyan la Constitución o las leyes orgánicas. -/
def AtribucionDeCompetencias (t : TipoNorma) : Prop := t = .constitucion ∨ t = .leyOrganica

instance (t : TipoNorma) : Decidable (AtribucionDeCompetencias t) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : CompetenciaDelTribunal .leyOrganica .otrosSujetos := by decide
example : ¬ CompetenciaDelTribunal .leyOrdinaria .otrosSujetos := by decide
example : CompetenciaDelTribunal .leyOrdinaria .entreComunidades := by decide
example : AtribucionDeCompetencias .constitucion := by decide
example : AtribucionDeCompetencias .leyOrganica := by decide

/-- [CE 161.1.d] La Constitución, y no solo la ley orgánica, puede atribuir al Tribunal nuevas
materias. -/
theorem la_constitucion_tambien_atribuye_competencias :
    AtribucionDeCompetencias .constitucion := by decide

/-- [CE 161.1.d] Una ley ordinaria no puede ampliar las competencias del Tribunal: solo la
Constitución o una ley orgánica. -/
theorem solo_la_constitucion_o_la_ley_organica_amplian_las_competencias :
    ¬ AtribucionDeCompetencias .leyOrdinaria := by decide

/-! ## Impugnación por el Gobierno (art. 161.2) -/

/-- Impugnación por el Gobierno de disposiciones o resoluciones autonómicas. -/
structure ImpugnacionDelGobierno where
  /-- ¿Se impugna una disposición o resolución de un órgano de una Comunidad Autónoma? -/
  deOrganoDeUnaComunidad : Bool := false
  /-- ¿El Gobierno se ampara expresamente en el art. 161.2 e impugna por medio de su Presidente? -/
  invocaEl161_2 : Bool := false
  /-- ¿Ha formalizado el Tribunal la impugnación, con la comunicación que la hace efectiva? -/
  formalizadaPorElTribunal : Bool := false
  /-- Días transcurridos hasta que el Tribunal ratifica o levanta la suspensión, o hasta la
  sentencia, lo que ocurra antes. -/
  diasHastaLaDecisionDelTribunal : Nat := 0
  /-- ¿El Tribunal ratificó la suspensión? La ratificación no es lo que la mantiene: la mantiene el
  que no la haya levantado (`SuspensionVigente`). -/
  ratificadaPorElTribunal : Bool := false
  /-- ¿El Tribunal ha dictado el auto que levanta la suspensión? Es el auto que la extingue. -/
  levantadaPorElTribunal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 161.2] El Gobierno podrá impugnar ante el Tribunal Constitucional las disposiciones y
resoluciones adoptadas por los órganos de las Comunidades Autónomas; la impugnación produce la
suspensión de la disposición o resolución recurrida.

Interpretación: la suspensión del art. 161.2 no es el efecto de cualquier impugnación: exige que el
Gobierno se ampare expresamente en ese precepto, que lo haga por medio de su Presidente y que el
Tribunal formalice la impugnación con su comunicación.
Caso: una impugnación de una disposición autonómica sin invocar el art. 161.2 no suspende, y una
impugnación de una ley estatal tampoco.
Fuente: LOTC 30 (BOE-A-1979-23709): la admisión no suspende «excepto en el caso en que el Gobierno se
ampare en lo dispuesto por el artículo ciento sesenta y uno, dos, de la Constitución para impugnar, por
medio de su Presidente, Leyes, disposiciones normativas o actos con fuerza de Ley de las Comunidades
Autónomas»; LOTC 64.2 y 77: la formalización «comunicada por el Tribunal» suspende. -/
def ImpugnacionDelGobierno.Suspende (i : ImpugnacionDelGobierno) : Prop :=
  i.deOrganoDeUnaComunidad = true ∧ i.invocaEl161_2 = true ∧ i.formalizadaPorElTribunal = true

instance (i : ImpugnacionDelGobierno) : Decidable i.Suspende :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [CE 161.2] La suspensión se mantiene, desde la formalización que la produce, mientras el Tribunal
no dicte el auto que la levanta.

Interpretación: el «en su caso, deberá ratificarla o levantarla» del precepto no hace de la
ratificación la condición de la vigencia. La suspensión nace con la formalización comunicada y dura
hasta que el Tribunal resuelva levantarla; ratificar y levantar son las dos resoluciones posibles
sobre una suspensión que ya está en vigor, no un paso previo del que dependa que la haya. Por eso la
definición mira a `levantadaPorElTribunal` y no a `ratificadaPorElTribunal`: la ratificación no
alarga ni sostiene nada, y el auto que la levanta la extingue. El transcurso de los cinco meses sin
auto se modela aparte, con `ResueltaEnPlazo`: la ley no dice que el plazo, por sí solo, alce la
suspensión.
Caso: el Tribunal formaliza la impugnación el 1 de marzo y dicta auto levantando la suspensión el 20
de abril. Del 1 de marzo al 20 de abril la disposición autonómica está suspendida, aunque el Tribunal
no haya ratificado nada todavía; desde el auto deja de estarlo. Y si en mayo dicta auto ratificando
en vez de levantando, la suspensión sigue igual de vigente: lo que cuenta es que no la haya
levantado.
Fuente: CE 161.2, «la impugnación producirá la suspensión de la disposición o resolución recurrida,
pero el Tribunal, en su caso, deberá ratificarla o levantarla en un plazo no superior a cinco
meses»; LOTC 64.2 (fuentes/es/BOE-A-1979-23709.md): «su formalización comunicada por el Tribunal
suspenderá inmediatamente la vigencia de la disposición, resolución o acto que hubiesen dado origen
al conflicto»; LOTC 77: «La formulación de la impugnación comunicada por el Tribunal producirá la
suspensión de la disposición o resolución recurrida hasta que el Tribunal resuelva ratificarla o
levantarla en plazo no superior a cinco meses, salvo que, con anterioridad, hubiera dictado
sentencia». -/
def ImpugnacionDelGobierno.SuspensionVigente (i : ImpugnacionDelGobierno) : Prop :=
  i.Suspende ∧ i.levantadaPorElTribunal = false

instance (i : ImpugnacionDelGobierno) : Decidable i.SuspensionVigente :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 161.2] El Tribunal deberá ratificar o levantar la suspensión en un plazo no superior a cinco
meses. `diasDeCincoMeses` es un parámetro: la Constitución no fija la equivalencia en días.

Interpretación: `diasHastaLaDecisionDelTribunal` cuenta hasta el auto que ratifica o levanta la
suspensión o hasta la sentencia, lo que ocurra antes, y el plazo corre desde la iniciación del
conflicto o desde la formulación comunicada por el Tribunal.
Caso: el Tribunal dicta sentencia en el cuarto mes sin auto previo sobre la suspensión: el plazo se
cumple; si pasan cinco meses y un día sin sentencia ni auto, no.
Fuente: LOTC 65.2 (si la sentencia no se produce «dentro de los cinco meses desde la iniciación del
conflicto», el Tribunal resuelve por auto motivado sobre la suspensión) y LOTC 77 (la suspensión dura
«hasta que el Tribunal resuelva ratificarla o levantarla en plazo no superior a cinco meses, salvo que,
con anterioridad, hubiera dictado sentencia»); LOTC 64.2, sobre la formalización comunicada. Todo de
BOE-A-1979-23709. -/
def ImpugnacionDelGobierno.ResueltaEnPlazo (i : ImpugnacionDelGobierno) (diasDeCincoMeses : Nat) :
    Prop :=
  i.diasHastaLaDecisionDelTribunal ≤ diasDeCincoMeses

instance (i : ImpugnacionDelGobierno) (d : Nat) : Decidable (i.ResueltaEnPlazo d) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ImpugnacionDelGobierno.Suspende ⟨true, true, true, 0, false, false⟩ := by decide
/-- Una impugnación de una disposición autonómica que no invoca el art. 161.2 no suspende. -/
example : ¬ ImpugnacionDelGobierno.Suspende ⟨true, false, true, 0, false, false⟩ := by decide
/-- Y una que no ha formalizado el Tribunal, tampoco. -/
example : ¬ ImpugnacionDelGobierno.Suspende ⟨true, true, false, 0, false, false⟩ := by decide
example : ¬ ImpugnacionDelGobierno.Suspende ⟨false, true, true, 0, false, false⟩ := by decide
/-- [CE 161.2] Formalizada la impugnación y sin auto que la levante, la suspensión está vigente aunque
el Tribunal no haya ratificado todavía: la produce la formalización y no la ratificación. -/
example : ImpugnacionDelGobierno.SuspensionVigente ⟨true, true, true, 0, false, false⟩ := by decide
/-- Y ratificada sigue vigente: la ratificación no la extingue ni la añade ([CE 161.2]). -/
example : ImpugnacionDelGobierno.SuspensionVigente ⟨true, true, true, 120, true, false⟩ := by decide
/-- El auto que la levanta la extingue ([CE 161.2]). -/
example : ¬ ImpugnacionDelGobierno.SuspensionVigente ⟨true, true, true, 40, true, true⟩ := by decide
/-- Sin la formalización que la produce no hay suspensión que mantener ([CE 161.2]). -/
example : ¬ ImpugnacionDelGobierno.SuspensionVigente ⟨true, true, false, 0, false, false⟩ := by decide
/-- Con cinco meses contados como 150 días, el Tribunal resuelve dentro de plazo el día 150 y fuera el
151. -/
example : ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, true, true, 150, true, false⟩ 150 := by
  decide
example : ¬ ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, true, true, 151, true, false⟩ 150 := by
  decide
/-- Si el plazo se cuenta de otra manera (153 días), el día 151 sí está en plazo. -/
example : ImpugnacionDelGobierno.ResueltaEnPlazo ⟨true, true, true, 151, true, false⟩ 153 := by
  decide

/-- [CE 161.2] La impugnación de una disposición o resolución autonómica suspende su vigencia en los
términos de la ley de desarrollo: con invocación del precepto, por medio del Presidente del Gobierno y
formalizada por el Tribunal. -/
theorem la_impugnacion_del_gobierno_suspende (i : ImpugnacionDelGobierno)
    (h : i.deOrganoDeUnaComunidad = true) (h2 : i.invocaEl161_2 = true)
    (h3 : i.formalizadaPorElTribunal = true) : i.Suspende := ⟨h, h2, h3⟩

/-- [CE 161.2] El auto del Tribunal que levanta la suspensión la extingue: la formalización la produce
y el Tribunal «en su caso, deberá ratificarla o levantarla», de modo que el auto que la levanta la
deja sin efecto. -/
theorem el_auto_que_la_levanta_extingue_la_suspension (i : ImpugnacionDelGobierno)
    (h : i.levantadaPorElTribunal = true) : ¬ i.SuspensionVigente := by
  intro hV
  have hfalsa : i.levantadaPorElTribunal = false := hV.2
  rw [h] at hfalsa
  exact Bool.noConfusion hfalsa

/-- [CE 161.2] La ratificación no decide la vigencia: formalizada la impugnación y sin el auto que la
levante, la suspensión está vigente tanto si el Tribunal la ha ratificado como si todavía no lo ha
hecho. -/
theorem la_ratificacion_no_decide_la_vigencia (i : ImpugnacionDelGobierno) (h : i.Suspende)
    (hl : i.levantadaPorElTribunal = false) :
    ({ i with ratificadaPorElTribunal := true }).SuspensionVigente ∧
      ({ i with ratificadaPorElTribunal := false }).SuspensionVigente := by
  refine ⟨?_, ?_⟩ <;> exact ⟨h, hl⟩

/-- [CE 161.2] Pasado el plazo de cinco meses, el Tribunal ha incumplido el mandato de ratificar o
levantar la suspensión. -/
theorem el_tribunal_resuelve_en_cinco_meses (i : ImpugnacionDelGobierno) (d : Nat)
    (h : d < i.diasHastaLaDecisionDelTribunal) : ¬ i.ResueltaEnPlazo d := by
  simp [ImpugnacionDelGobierno.ResueltaEnPlazo]
  omega

/-! ## Legitimación (art. 162.1) -/

example : PuedeInterponerRecurso (.diputados 50) := by decide
example : ¬ PuedeInterponerRecurso (.diputados 49) := by decide
example : PuedeInterponerRecurso (.senadores 50) := by decide
example : ¬ PuedeInterponerRecurso (.senadores 49) := by decide
example : PuedeInterponerRecurso .presidenteDelGobierno := by decide
example : ¬ PuedeInterponerRecurso .particular := by decide
/-- La Asamblea de una Comunidad está legitimada «en su caso», con acuerdo previo y contra una norma
que pueda afectar a su autonomía ([CE 162.1.a]). -/
example : PuedeInterponerRecurso (.asambleaDeUnaComunidad true true) := by decide
example : ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad false true) := by decide
example : ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad true false) := by decide
/-- El órgano colegiado ejecutivo de una Comunidad está sometido a las mismas dos condiciones. -/
example : PuedeInterponerRecurso (.organoColegiadoEjecutivoDeUnaComunidad true true) := by decide
example : ¬ PuedeInterponerRecurso (.organoColegiadoEjecutivoDeUnaComunidad true false) := by decide

/-- 49 diputados no pueden interponer el recurso de inconstitucionalidad: hacen falta 50
([CE 162.1]). -/
theorem cuarenta_y_nueve_diputados_no_pueden :
    ¬ PuedeInterponerRecurso (.diputados 49) := by decide

/-- 49 senadores tampoco ([CE 162.1]). -/
theorem cuarenta_y_nueve_senadores_no_pueden :
    ¬ PuedeInterponerRecurso (.senadores 49) := by decide

/-- Ni un solo diputado ([CE 162.1]). -/
theorem un_diputado_solo_no_puede :
    ¬ PuedeInterponerRecurso (.diputados 1) := by decide

/-- La legitimación del art. 162.1.a es del Presidente del Gobierno, no del Gobierno como órgano
colegiado ([CE 162.1]). -/
theorem el_gobierno_como_tal_no_esta_legitimado :
    PuedeInterponerRecurso .presidenteDelGobierno ∧ ¬ PuedeInterponerRecurso .gobierno := by
  decide

/-- El Defensor del Pueblo puede interponer el recurso sin necesidad de acompañamiento
([CE 162.1]). -/
theorem el_defensor_del_pueblo_puede : PuedeInterponerRecurso .defensorDelPueblo := by decide

/-- [CE 162.1.a] La Asamblea de una Comunidad sin acuerdo previo no está legitimada, aunque su
Estatuto no diga nada: la legitimación se la da la ley de desarrollo, no el Estatuto. -/
theorem sin_acuerdo_previo_no_hay_legitimacion :
    ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad false true) ∧
      ¬ PuedeInterponerRecurso (.organoColegiadoEjecutivoDeUnaComunidad false true) := by
  decide

/-- [CE 162.1.a] Tampoco está legitimada la Comunidad frente a una norma que no puede afectar a su
ámbito de autonomía. -/
theorem sin_afectacion_a_la_autonomia_no_hay_legitimacion :
    ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad true false) ∧
      ¬ PuedeInterponerRecurso (.organoColegiadoEjecutivoDeUnaComunidad true false) := by
  decide

/-- Clases de sujetos a efectos del recurso de amparo. -/
inductive ClaseDeSujeto where
  | personaNatural
  | personaJuridica
  | defensorDelPueblo
  | ministerioFiscal
  /-- Cualquier otro sujeto. -/
  | otro
  deriving Repr, DecidableEq

/-- Un sujeto del recurso de amparo. -/
structure SujetoDelAmparo where
  clase : ClaseDeSujeto := .personaNatural
  /-- ¿Invoca un interés legítimo? -/
  invocaInteresLegitimo : Bool := false
  deriving Repr, DecidableEq

/-- [CE 162.1.b] Están legitimados para interponer el recurso de amparo toda persona natural o
jurídica que invoque un interés legítimo, así como el Defensor del Pueblo y el Ministerio Fiscal.
-/
def SujetoDelAmparo.PuedeInterponer (s : SujetoDelAmparo) : Prop :=
  s.clase = .defensorDelPueblo ∨ s.clase = .ministerioFiscal ∨
    ((s.clase = .personaNatural ∨ s.clase = .personaJuridica) ∧ s.invocaInteresLegitimo = true)

instance (s : SujetoDelAmparo) : Decidable s.PuedeInterponer :=
  inferInstanceAs (Decidable (_ ∨ _))

example : SujetoDelAmparo.PuedeInterponer ⟨.personaNatural, true⟩ := by decide
example : ¬ SujetoDelAmparo.PuedeInterponer ⟨.personaNatural, false⟩ := by decide
example : SujetoDelAmparo.PuedeInterponer ⟨.defensorDelPueblo, false⟩ := by decide
example : ¬ SujetoDelAmparo.PuedeInterponer ⟨.otro, true⟩ := by decide

/-- Sin interés legítimo, una persona natural no puede interponer el amparo ([CE 162.1]). -/
theorem sin_interes_legitimo_no_hay_amparo :
    ¬ SujetoDelAmparo.PuedeInterponer ⟨.personaNatural, false⟩ := by decide

/-- El Defensor del Pueblo y el Ministerio Fiscal no necesitan invocar interés legítimo propio
([CE 162.1]). -/
theorem el_defensor_y_el_fiscal_no_invocan_interes_propio :
    SujetoDelAmparo.PuedeInterponer ⟨.defensorDelPueblo, false⟩ ∧
      SujetoDelAmparo.PuedeInterponer ⟨.ministerioFiscal, false⟩ := by
  decide

/-- [CE 162.2] En los demás casos, la ley orgánica determinará las personas y órganos legitimados.
-/
def RegulaLaLegitimacion (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaLaLegitimacion t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulaLaLegitimacion .leyOrganica := by decide
example : ¬ RegulaLaLegitimacion .leyOrdinaria := by decide

/-- [CE 162.2] La determinación de los demás legitimados no puede hacerla una ley ordinaria ni un
reglamento: el precepto la reserva a la ley orgánica. -/
theorem los_demas_legitimados_los_fija_la_ley_organica :
    ¬ RegulaLaLegitimacion .leyOrdinaria ∧ ¬ RegulaLaLegitimacion .reglamento := by
  decide

/-! ## Cuestión de inconstitucionalidad (art. 163) -/

/-- Cuestión de inconstitucionalidad planteada por un órgano judicial. -/
structure CuestionDeInconstitucionalidad where
  /-- ¿La plantea un órgano judicial? -/
  planteadaPorOrganoJudicial : Bool := false
  /-- Norma cuya validez se discute. -/
  norma : TipoNorma := .leyOrdinaria
  /-- ¿Es aplicable al caso? -/
  aplicableAlCaso : Bool := false
  /-- ¿Depende el fallo de su validez? -/
  deSuValidezDependeElFallo : Bool := false
  /-- ¿Considera el órgano judicial que la norma pueda ser contraria a la Constitución? -/
  consideraQuePuedeSerContraria : Bool := false
  deriving Repr, DecidableEq

/-- [CE 163] Cuando un órgano judicial considere, en algún proceso, que una norma con rango de ley,
aplicable al caso, de cuya validez dependa el fallo, pueda ser contraria a la Constitución,
planteará la cuestión ante el Tribunal Constitucional en los supuestos, en la forma y con los
efectos que establezca la ley. -/
def CuestionDeInconstitucionalidad.Procede (c : CuestionDeInconstitucionalidad) : Prop :=
  c.planteadaPorOrganoJudicial = true ∧ c.norma.rangoDeLey = true ∧ c.aplicableAlCaso = true ∧
    c.deSuValidezDependeElFallo = true ∧ c.consideraQuePuedeSerContraria = true

instance (c : CuestionDeInconstitucionalidad) : Decidable c.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 163] Efectos que la ley puede dar a la cuestión sobre la vigencia de la norma cuestionada.

Interpretación: el tipo recoge solo lo que el precepto prohíbe, que la cuestión suspenda la
«vigencia» de la norma. La suspensión provisional de las actuaciones judiciales del art. 35.3 LOTC
(añadido por la LO 6/2007) no pertenece a este tipo: paraliza el proceso, no la norma.
Caso: un juez plantea la cuestión sobre una ley que iba a aplicar; la ley sigue vigente y se aplica en
los demás procesos, mientras el suyo queda parado a la espera de la admisión.
Fuente: CE 163 y LOTC 35.3 (fuentes/es/BOE-A-1979-23709.md). -/
inductive EfectosCuestion where
  /-- [CE 163] La cuestión suspende la vigencia de la norma cuestionada. -/
  | suspendeLaVigencia
  /-- [CE 163] La cuestión no suspende la vigencia de la norma: sigue aplicándose. -/
  | noSuspendeLaVigencia
  deriving Repr, DecidableEq

/-- [CE 163] «En ningún caso serán suspensivos»: ninguno de los efectos que la ley establezca para la
cuestión puede suspender la vigencia de la norma cuestionada.

Interpretación: la prohibición constitucional recae sobre la vigencia de la norma, no sobre la
marcha del proceso. La norma cuestionada sigue vigente mientras el Tribunal Constitucional no
resuelva —el art. 163 no anticipa la declaración de inconstitucionalidad—, y lo que la ley de
desarrollo suspende es la tramitación del proceso que planteó la cuestión. Es lo contrario del
régimen del art. 161.2, donde la impugnación del Gobierno sí suspende la vigencia de la disposición o
resolución impugnada.
Caso: una cuestión planteada sobre el artículo de una ley no impide que ese artículo se aplique en
otro pleito ni que la ley siga publicada y en vigor; en cambio, la impugnación del Gobierno de una
disposición autonómica la deja sin vigencia mientras el Tribunal no la ratifique o la levante.
Fuente: CE 163, «en los supuestos, en la forma y con los efectos que establezca la ley, que en ningún
caso serán suspensivos»; LOTC 35.3 (fuentes/es/BOE-A-1979-23709.md), añadido por la LO 6/2007:
«originará la suspensión provisional de las actuaciones en el proceso judicial hasta que el Tribunal
Constitucional se pronuncie sobre su admisión». Frente a ello, el art. 161.2 CE y su desarrollo:
LOTC 64.2 («su formalización comunicada por el Tribunal suspenderá inmediatamente la vigencia de la
disposición, resolución o acto que hubiesen dado origen al conflicto») y LOTC 77 (la impugnación
«producirá la suspensión de la disposición o resolución recurrida»). -/
def EfectosCuestion.Admisibles : EfectosCuestion → Prop
  | .suspendeLaVigencia => False
  | .noSuspendeLaVigencia => True

instance : DecidablePred EfectosCuestion.Admisibles := fun e => by
  cases e <;> simp only [EfectosCuestion.Admisibles] <;> infer_instance

example : EfectosCuestion.Admisibles .noSuspendeLaVigencia := by decide
example : ¬ EfectosCuestion.Admisibles .suspendeLaVigencia := by decide

/-- [CE 163] Ningún efecto que suspenda la vigencia de la norma es admisible: la cuestión no la
suspende en ningún caso. -/
theorem la_cuestion_nunca_suspende : ¬ EfectosCuestion.Admisibles .suspendeLaVigencia := by decide

/-- Una cuestión con todos los presupuestos del art. 163. -/
def CuestionDelTexto : CuestionDeInconstitucionalidad :=
  { planteadaPorOrganoJudicial := true, aplicableAlCaso := true,
    deSuValidezDependeElFallo := true, consideraQuePuedeSerContraria := true }

/-- Un particular no plantea la cuestión de inconstitucionalidad: la plantea el órgano judicial
([CE 163]). -/
example :
    ¬ ({ CuestionDelTexto with planteadaPorOrganoJudicial := false }).Procede := by
  decide

/-- Una norma reglamentaria no da lugar a la cuestión: el art. 163 la reserva a las normas con rango
de ley ([CE 163]). -/
example : ¬ ({ CuestionDelTexto with norma := .reglamento }).Procede := by decide

/-- Sin la duda de constitucionalidad no hay cuestión: el art. 163 exige que el órgano judicial
«considere ... que pueda ser contraria a la Constitución» ([CE 163]). -/
example : ¬ ({ CuestionDelTexto with consideraQuePuedeSerContraria := false }).Procede := by decide

/-- [CE 163] El órgano judicial que no aprecia la posible contradicción con la Constitución no puede
plantear la cuestión. -/
theorem sin_duda_de_constitucionalidad_no_hay_cuestion
    (h : CuestionDelTexto.consideraQuePuedeSerContraria = false) : ¬ CuestionDelTexto.Procede := by
  simp [CuestionDeInconstitucionalidad.Procede, h]

/-- [CE 163] La cuestión exige órgano judicial, rango de ley, norma aplicable al caso y fallo que
dependa de su validez. -/
theorem la_cuestion_la_plantea_el_juez (c : CuestionDeInconstitucionalidad) (h : c.Procede) :
    c.planteadaPorOrganoJudicial = true := h.1

/-- [CE 163] Sin rango de ley no hay cuestión de inconstitucionalidad. -/
theorem un_reglamento_no_plantea_cuestion (c : CuestionDeInconstitucionalidad)
    (h : c.norma.rangoDeLey = false) : ¬ c.Procede := by
  intro hP
  have htrue : c.norma.rangoDeLey = true := hP.2.1
  rw [h] at htrue
  exact Bool.noConfusion htrue

/-- [CE 161.2] [CE 163] La impugnación del Gobierno suspende la vigencia de la disposición, y el
efecto que suspendiera la vigencia de la norma cuestionada no sería admisible: son dos regímenes
distintos. -/
theorem la_impugnacion_suspende_y_la_cuestion_no :
    ImpugnacionDelGobierno.Suspende ⟨true, true, true, 0, true, false⟩ ∧
      ¬ EfectosCuestion.Admisibles .suspendeLaVigencia := by
  decide

/-! ## Efectos de las sentencias (art. 164) -/

/-- Clase de sentencia del Tribunal Constitucional. -/
inductive ClaseDeSentencia where
  /-- Declara la inconstitucionalidad de una ley o de una norma con fuerza de ley. -/
  | declaraInconstitucionalidad
  /-- Se limita a la estimación subjetiva de un derecho. -/
  | estimacionSubjetivaDeUnDerecho
  /-- Cualquier otra. -/
  | otra
  deriving Repr, DecidableEq

/-- [CE 164.1] Las sentencias que declaren la inconstitucionalidad de una ley o de una norma con
fuerza de ley y todas las que no se limiten a la estimación subjetiva de un derecho tienen plenos
efectos frente a todos.
Interpretación: el precepto afirma los efectos de esas sentencias y no dice nada de las que se
limitan a la estimación subjetiva de un derecho; se adopta la lectura de que estas últimas no los
tienen, que es la de la Sinopsis del precepto y la de la ley de desarrollo.
Caso: la sentencia que desestima un recurso de inconstitucionalidad tiene efectos frente a todos en el
sentido de impedir un nuevo planteamiento por la misma infracción, y la que se limita a la estimación
subjetiva de un derecho, no.
Fuente: Sinopsis del art. 164 (https://constitucion.congreso.es/detalle-articulo?numero=164): las
sentencias que «se limiten a la estimación subjetiva de un derecho tienen efectos únicamente entre las
partes»; LOTC 38.1 (efectos generales de las sentencias de los procedimientos de
inconstitucionalidad) y 38.2 (las desestimatorias impiden «cualquier planteamiento ulterior» fundado
en la misma infracción). La LOTC 55.2 no dice eso: cuando el amparo deba estimarse porque la ley
aplicada lesiona derechos, eleva la cuestión al Pleno.
Interpretación: las clases son excluyentes en el modelo, aunque en la práctica una sentencia de
amparo pueda declarar además la inconstitucionalidad de una ley; el modelo toma una clase por
sentencia.
Caso: un amparo contra un acto que aplicó una ley inconstitucional produce dos resoluciones, la del
Pleno sobre la ley (efectos generales) y la de la Sala sobre el amparo (efectos entre las partes).
Fuente: LOTC 55.2: «se elevará la cuestión al Pleno con suspensión del plazo para dictar sentencia»,
de modo que son dos pronunciamientos y no uno mixto. -/
def TieneEfectosFrenteATodos : ClaseDeSentencia → Prop
  | .estimacionSubjetivaDeUnDerecho => False
  | _ => True

instance : DecidablePred TieneEfectosFrenteATodos := fun c => by
  cases c <;> simp only [TieneEfectosFrenteATodos] <;> infer_instance

example : TieneEfectosFrenteATodos .declaraInconstitucionalidad := by decide
example : ¬ TieneEfectosFrenteATodos .estimacionSubjetivaDeUnDerecho := by decide

/-- Sentencia del Tribunal Constitucional. -/
structure Sentencia where
  clase : ClaseDeSentencia := .otra
  publicadaEnElBoletinOficial : Bool := false
  /-- ¿Hay votos particulares? -/
  hayVotosParticulares : Bool := false
  /-- ¿Se publicaron con la sentencia? -/
  publicadosConLaSentencia : Bool := false
  /-- Días transcurridos desde la publicación. -/
  diasDesdeLaPublicacion : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 164.1] Las sentencias se publican en el boletín oficial del Estado «con los votos
particulares, si los hubiere». -/
def Sentencia.PublicacionConforme (s : Sentencia) : Prop :=
  s.publicadaEnElBoletinOficial = true ∧
    (s.hayVotosParticulares = false ∨ s.publicadosConLaSentencia = true)

instance (s : Sentencia) : Decidable s.PublicacionConforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 164.1] Las sentencias tienen el valor de cosa juzgada a partir del día siguiente de su
publicación.
Interpretación: el valor de cosa juzgada se liga a que la sentencia se publique y al día, no a la
forma de la publicación. Que se omita un voto particular es un defecto de la publicación —regla
aparte, `PublicacionConforme`— y no retrasa ni impide la firmeza de la sentencia.
Caso: sentencia publicada en el boletín oficial el 5 de marzo con un voto particular que no se publicó
con ella: el 6 de marzo ya es cosa juzgada, y el defecto se corrige publicando el voto, sin que la
sentencia deje de ser firme entretanto.
Fuente: texto del art. 164.1, que son dos mandatos distintos: «Las sentencias del Tribunal
Constitucional se publicarán en el boletín oficial del Estado con los votos particulares, si los
hubiere. Tienen el valor de cosa juzgada a partir del día siguiente de su publicación y no cabe
recurso alguno contra ellas»; LOTC 86.2 y 90.2, que regulan por separado la publicación de la
sentencia y la del voto particular y no ligan la firmeza a esta última. -/
def Sentencia.CosaJuzgada (s : Sentencia) : Prop :=
  s.publicadaEnElBoletinOficial = true ∧ 1 ≤ s.diasDesdeLaPublicacion

instance (s : Sentencia) : Decidable s.CosaJuzgada := inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 164.1] Los efectos frente a todos de la sentencia exigen que se haya publicado: los produce
la sentencia publicada en el boletín oficial y no la meramente dictada.
Interpretación: la publicación no es un adorno de la sentencia, sino el hecho del que la ley hace
depender los efectos generales; el modelo la pide para tenerlos.
Caso: una sentencia que declara inconstitucional una ley el 5 de marzo y se publica el 20 de marzo no
tiene efectos frente a todos entre esas dos fechas: la ley sigue vinculando hasta la publicación.
Fuente: [LOTC 38.1], art. 38.1 (fuentes/es/BOE-A-1979-23709.md): las sentencias de los procedimientos
de inconstitucionalidad «vincularán a todos los Poderes Públicos y producirán efectos generales desde
la fecha de su publicación en el Boletín Oficial del Estado»; LOTC art. 86.2: «las sentencias ... se
publicarán en el Boletín Oficial del Estado dentro de los 30 días siguientes a la fecha del fallo». -/
def Sentencia.EfectosFrenteATodos (s : Sentencia) : Prop :=
  s.publicadaEnElBoletinOficial = true ∧ TieneEfectosFrenteATodos s.clase

instance (s : Sentencia) : Decidable s.EfectosFrenteATodos :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 164.1] Recursos que podrían interponerse contra una sentencia del Tribunal Constitucional. -/
inductive RecursoContraSentencia where
  /-- Nuevo amparo ante el propio Tribunal. -/
  | amparoAnteElPropioTribunal
  /-- Casación. -/
  | casacion
  /-- Revisión. -/
  | revision
  /-- Cualquier otro. -/
  | otroRecurso
  deriving Repr, DecidableEq

/-- [CE 164.1] «No cabe recurso alguno contra ellas»: ninguno de los recursos posibles procede. -/
def AdmiteRecurso (_ : RecursoContraSentencia) : Prop := False

instance : DecidablePred AdmiteRecurso := fun r => by
  cases r <;> simp only [AdmiteRecurso] <;> infer_instance

example : ¬ AdmiteRecurso .casacion := by decide

example : Sentencia.CosaJuzgada ⟨.otra, true, false, false, 1⟩ := by decide
example : ¬ Sentencia.CosaJuzgada ⟨.otra, true, false, false, 0⟩ := by decide
example : ¬ Sentencia.CosaJuzgada ⟨.otra, false, false, false, 300⟩ := by decide

/-- El voto particular omitido no retrasa la cosa juzgada: la sentencia publicada en el boletín
oficial lo es al día siguiente, y el defecto de la publicación se corrige aparte ([CE 164.1]). -/
example :
    Sentencia.CosaJuzgada
      { publicadaEnElBoletinOficial := true, hayVotosParticulares := true,
        publicadosConLaSentencia := false, diasDesdeLaPublicacion := 5 } := by
  decide

/-- Y ese mismo defecto sí incumple el mandato de publicación del apartado ([CE 164.1]). -/
example :
    ¬ Sentencia.PublicacionConforme
        { publicadaEnElBoletinOficial := true, hayVotosParticulares := true,
          publicadosConLaSentencia := false, diasDesdeLaPublicacion := 5 } := by
  decide

/-- El mismo día de la publicación la sentencia aún no es cosa juzgada: lo es «a partir del día
siguiente» ([CE 164.1]). -/
theorem el_mismo_dia_no_hay_cosa_juzgada :
    ¬ Sentencia.CosaJuzgada ⟨.otra, true, false, false, 0⟩ := by decide

/-- Al día siguiente sí ([CE 164.1]). -/
theorem al_dia_siguiente_hay_cosa_juzgada :
    Sentencia.CosaJuzgada ⟨.otra, true, false, false, 1⟩ := by decide

/-- [CE 164.1] Una sentencia con votos particulares que no los publica incumple el deber de publicarlos,
pero la sentencia sigue siendo cosa juzgada: la publicación de los votos es un mandato aparte del de la
firmeza y su incumplimiento no la retrasa ni la deja sin efecto (LOTC 38.1: las sentencias de los
procedimientos de inconstitucionalidad «tendrán el valor de cosa juzgada ... desde la fecha de su
publicación en el Boletín Oficial del Estado»), de modo que lo que aquí se niega es la publicación
conforme, no la cosa juzgada. -/
theorem sin_los_votos_particulares_no_hay_publicacion_conforme
    (s : Sentencia) (hv : s.hayVotosParticulares = true)
    (hp : s.publicadosConLaSentencia = false) : ¬ s.PublicacionConforme := by
  intro h
  rcases h.2 with hno | hpub
  · rw [hv] at hno
    exact Bool.noConfusion hno
  · rw [hp] at hpub
    exact Bool.noConfusion hpub

/-- [CE 164.1] Contra una sentencia del Tribunal Constitucional no cabe ningún recurso. -/
theorem contra_las_sentencias_del_constitucional_no_cabe_recurso (r : RecursoContraSentencia) :
    ¬ AdmiteRecurso r := by
  cases r <;> decide

/-- La estimación subjetiva de un derecho no tiene efectos frente a todos ([CE 164.1]). -/
theorem la_estimacion_subjetiva_no_es_erga_omnes :
    ¬ Sentencia.EfectosFrenteATodos ⟨.estimacionSubjetivaDeUnDerecho, true, false, false, 5⟩ := by
  decide

/-- Una sentencia que declara la inconstitucionalidad de una ley sí los tiene ([CE 164.1]). -/
theorem la_inconstitucionalidad_de_una_ley_es_erga_omnes :
    Sentencia.EfectosFrenteATodos ⟨.declaraInconstitucionalidad, true, false, false, 5⟩ := by
  decide

/-- [CE 164.1] La sentencia que declara la inconstitucionalidad de una ley pero no se ha publicado en
el boletín oficial todavía no tiene efectos frente a todos: los generales corren «desde la fecha de su
publicación» ([LOTC 38.1]). -/
example :
    ¬ Sentencia.EfectosFrenteATodos ⟨.declaraInconstitucionalidad, false, false, false, 0⟩ := by
  decide

/-- Y la que se publica los tiene, aunque no haya votos particulares ([CE 164.1]). -/
example :
    Sentencia.EfectosFrenteATodos ⟨.declaraInconstitucionalidad, true, false, false, 0⟩ := by
  decide

/-- Efecto de la sentencia sobre la ley enjuiciada. -/
structure EfectoEnLaLey where
  /-- ¿Se refiere a la parte afectada por la inconstitucionalidad? -/
  parteAfectada : Bool := true
  /-- ¿El fallo dispone otra cosa? -/
  elFalloDisponeOtraCosa : Bool := false
  deriving Repr, DecidableEq

/-- [CE 164.2] Salvo que en el fallo se disponga otra cosa, subsistirá la vigencia de la ley en la
parte no afectada por la inconstitucionalidad. -/
def Subsiste (e : EfectoEnLaLey) : Prop :=
  e.parteAfectada = false ∧ e.elFalloDisponeOtraCosa = false

instance (e : EfectoEnLaLey) : Decidable (Subsiste e) := inferInstanceAs (Decidable (_ ∧ _))

example : Subsiste ⟨false, false⟩ := by decide
example : ¬ Subsiste ⟨true, false⟩ := by decide
example : ¬ Subsiste ⟨false, true⟩ := by decide

/-- La parte afectada por la inconstitucionalidad no subsiste ([CE 164.2]). -/
theorem la_parte_afectada_no_subsiste (e : EfectoEnLaLey) (h : e.parteAfectada = true) :
    ¬ Subsiste e := by
  simp [Subsiste, h]

/-- La parte no afectada subsiste salvo que el fallo disponga otra cosa ([CE 164.2]). -/
theorem la_parte_no_afectada_subsiste_salvo_que_el_fallo_diga_otra_cosa :
    Subsiste ⟨false, false⟩ ∧ ¬ Subsiste ⟨false, true⟩ := by
  decide

/-! ## Ley orgánica del Tribunal (art. 165) -/

/-- [CE 165] Una ley orgánica regulará el funcionamiento del Tribunal Constitucional, el estatuto
de sus miembros, el procedimiento ante el mismo y las condiciones para el ejercicio de las
acciones. -/
def RegulaElTribunalConstitucional (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulaElTribunalConstitucional t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulaElTribunalConstitucional .leyOrganica := by decide
example : ¬ RegulaElTribunalConstitucional .leyOrdinaria := by decide
example : ¬ RegulaElTribunalConstitucional .reglamento := by decide

/-- El estatuto y el procedimiento del Tribunal Constitucional están reservados a la ley orgánica:
ni una ley ordinaria ni un reglamento los pueden regular ([CE 165]). -/
theorem el_tribunal_constitucional_se_regula_por_ley_organica :
    ¬ RegulaElTribunalConstitucional .leyOrdinaria ∧
      ¬ RegulaElTribunalConstitucional .reglamento := by
  decide

/-! ## Propuestas para el núcleo

Atendidas:
* `SujetoLegitimado` y `PuedeInterponerRecurso` viven en `Nucleo/TribunalConstitucional.lean`, con
  `OrigenDeLaPropuesta`, `Reparto` y el número de miembros de cada procedencia (art. 159.1), que la
  DT9 reutiliza.
* `AmparoProtege` se apoya en `preferenteYSumario` y `amparo`, declarados en `Nucleo/Derechos.lean`
  junto a la referencia a un derecho del art. 55.

Pendientes:
* `ClaseDeSentencia` y `Sentencia`: los efectos de las resoluciones judiciales los usan también los
  arts. 118 y 120 del Título VI, que no modelan la cosa juzgada; subirlos sin ese modelo dejaría un
  tipo del núcleo usado por un solo título.
* La conversión de meses en días (art. 161.2, cinco meses; art. 134.3, tres meses) sigue siendo el
  parámetro `diasDeCincoMeses`: pasar a una estructura común cambiaría el enunciado de los teoremas
  que lo reciben.
-/
end LeyEspanola.CE.TituloIX
