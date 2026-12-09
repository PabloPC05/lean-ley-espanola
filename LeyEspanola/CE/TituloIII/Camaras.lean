import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Quorum
import LeyEspanola.Nucleo.Sufragio
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloII
import LeyEspanola.CE.TituloIII.Leyes
import LeyEspanola.CE.TituloIII.Tratados
import LeyEspanola.CE.TituloV
import LeyEspanola.CE.TituloVIII

/-!
# Título III. Capítulo primero. De las Cámaras (arts. 66-80)

Se formaliza:
* la composición de las Cortes Generales y sus competencias ([CE 66.1], [CE 66.2]) y su
  inviolabilidad ([CE 66.3]);
* el estatuto de los Diputados y Senadores: incompatibilidades ([CE 67.1]), ausencia de mandato
  imperativo ([CE 67.2]), reuniones sin convocatoria ([CE 67.3]), causas de inelegibilidad
  ([CE 70.1]), control judicial de las actas ([CE 70.2]), inviolabilidad por opiniones
  ([CE 71.1]), inmunidad ([CE 71.2]), tribunal competente y alcance temporal del fuero
  ([CE 71.3]) y asignación ([CE 71.4]);
* la composición del Congreso ([CE 68.1], [CE 68.2], [CE 68.3]), el cuerpo electoral
  ([CE 68.5]) y el calendario electoral ([CE 68.6]);
* la composición del Senado: provincias ([CE 69.2]), islas ([CE 69.3]), Ceuta y Melilla
  ([CE 69.4]) y senadores autonómicos ([CE 69.5]);
* el mandato de cuatro años de ambas Cámaras ([CE 68.4], [CE 69.6]);
* el funcionamiento: Reglamentos y autonomía ([CE 72.1]), Mesas y sesiones conjuntas
  ([CE 72.2]), poderes de los Presidentes ([CE 72.3]), períodos de sesiones ([CE 73.1]),
  sesiones extraordinarias ([CE 73.2]), sesiones conjuntas y Comisión Mixta ([CE 74.1],
  [CE 74.2]), Pleno y Comisiones ([CE 75.1], [CE 75.2], [CE 75.3]), comisiones de investigación
  ([CE 76.1], [CE 76.2]), peticiones ([CE 77.1], [CE 77.2]), Diputación Permanente ([CE 78.1],
  [CE 78.2], [CE 78.3], [CE 78.4]), quórum y mayorías ([CE 79.1], [CE 79.2], [CE 79.3]) y
  publicidad de las sesiones ([CE 80]).

No formalizado: ninguno de los apartados del rango carece de regla. Quedan fuera de las
declaraciones, y se explica en el docstring correspondiente, las partes que no son regla
comprobable: la representación del pueblo español ([CE 66.1]), la caracterización del Senado como
Cámara de representación territorial ([CE 69.1]), las causas de inelegibilidad que la ley
electoral pueda añadir a las seis del [CE 70.1], las sanciones del [CE 76.2] y las mayorías
especiales que establezcan las leyes orgánicas y los Reglamentos ([CE 79.2]).

Criterios interpretativos: `Criterios.abstencionesCuentanEnContra` recoge la bifurcación del
art. 79.2 (qué se entiende por «mayoría de los miembros presentes») y
`Criterios.fraccionDeMillonCuentaComoMillon` la del art. 69.5 (si la fracción de millón cuenta como
millón). Las definiciones afectadas reciben los criterios con valor por defecto y los teoremas que no
dependen de la lectura se enuncian `∀ c : Criterios`.

Los plazos del art. 90 y el mandato de cuatro años se cuentan con `Nucleo/Calendario.lean`: los
plazos por días, en días hábiles, y los de meses, de fecha a fecha (RC art. 90.1).

Simplificaciones:
* [CE 68.4] [CE 69.6] Los años y los meses no se convierten en días: se pasan como dato
  (`DiasPorAnio`), porque su duración depende del calendario (igual que `Plazo` en
  `Nucleo/Tiempo.lean`).
  Caso: con 365 días por año, un mandato de cuatro años que empieza un 29 de febrero acaba un día
  antes que contado de fecha a fecha; una disolución en ese día cae dentro o fuera del mandato
  según el dato.
  Fuente: RC art. 90.1: los plazos señalados por meses se computan «de fecha a fecha», de modo que
  el Reglamento no convierte el mes en un número fijo de días; para los años las fuentes no dan
  regla.
* [CE 69.2] Las provincias no se enumeran: la Constitución no las lista. El número de provincias
  peninsulares es un dato externo, del régimen provincial (art. 137 y Título VIII), y entra como
  parámetro (`provinciasPeninsulares`), no como constante. Las islas sí se enumeran, porque el
  art. 69.3 las nombra una a una.
  Caso: con 47 provincias peninsulares salen 208 senadores electos y con 46 salen 204; el texto no
  dice cuántas hay.
  Fuente: CE art. 69.2: la circunscripción electoral es la provincia y el texto no las enumera.
* [CE 68.1] [CE 68.2] [CE 68.3] El reparto de escaños de la ley electoral no forma parte de las
  condiciones que fija la Constitución: se comprueban las del texto —representación mínima inicial,
  proporción a la población y total dentro de los límites del art. 68.1— y la regla de la ley
  electoral (LOREG arts. 162.2-3 y 163.1) se modela aparte, en
  `RepartoCongreso.ConformeALaLeyElectoral` y en `Escrutinio.ConformeALaLeyElectoral`.
  Caso: un Congreso de 299 o de 401 Diputados no cumple el art. 68.1; uno de 350 sí, aunque el
  reparto entre provincias sea otro.
  Fuente: LOREG art. 162.1 («El Congreso está formado por trescientos cincuenta Diputados») y
  Sinopsis del art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): el texto fija
  la horquilla de 300 a 400 Diputados y el número concreto es de la ley electoral.
* [CE 71.3] «Sala de lo Penal del Tribunal Supremo» se modela como `Organo.tribunalSupremo`: las
  Salas no existen en `Nucleo/Organos.lean`.
  Caso: una causa contra un Senador seguida ante la Sala de lo Civil del Tribunal Supremo no se
  distingue de la de la Sala de lo Penal.
  Fuente: LOPJ art. 57.1.2.º (BOE-A-1985-12666): de «la instrucción y enjuiciamiento de las causas
  contra ... Diputados y Senadores» conoce la «Sala de lo Penal del Tribunal Supremo», mientras que
  el art. 56.2.º del mismo texto reserva a la Sala de lo Civil las demandas de responsabilidad civil
  por hechos realizados en el ejercicio del cargo; Sinopsis del art. 71
  (https://constitucion.congreso.es/detalle-articulo?numero=71), IV.1: el mandato del art. 71.3
  «se encuentra desarrollado por el art. 57 LOPJ en concordancia con el texto superior».
* [CE 76.1] Los asuntos que pueden someterse a una comisión de investigación o a un orden del día se
  representan por números (`Nat`), porque la Constitución no los limita materialmente.
  Caso: una Comisión de investigación sobre cualquier asunto de interés público es conforme; el
  modelo no distingue asuntos y no puede rechazar uno por su materia.
  Fuente: CE art. 76.1: las Comisiones de investigación pueden crearse «sobre cualquier asunto de
  interés público».
-/

namespace LeyEspanola.CE.TituloIII.Camaras

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [CE 79.2] Art. 79.2: «la mayoría de los miembros presentes». `false` = más votos a favor que en contra,
  con las abstenciones indiferentes (`Mayoria.simple`), que es la mayoría simple de los Reglamentos
  y la práctica parlamentaria (lectura adoptada por defecto); `true` = lectura literal, más de la
  mitad de los presentes, de modo que las abstenciones cuentan para el total y no como favorables.
  Solo difieren cuando hay abstenciones.
  Caso: en un Congreso de 350 miembros, 90 votos a favor, ninguno en contra y 100 abstenciones: con
  la lectura de los Reglamentos el acuerdo se aprueba y con la literal se rechaza.
  Fuente: RC art. 79.1 y RS art. 93.1: los acuerdos se aprueban «por la mayoría simple de los
  miembros presentes»; Sinopsis del art. 79
  (https://constitucion.congreso.es/detalle-articulo?numero=79): desde 1978 la práctica excluye las
  abstenciones. -/
  abstencionesCuentanEnContra : Bool := false
  /-- [CE 69.5] Art. 69.5: «uno por cada millón de habitantes». `false` = millones completos, de
  modo que una Comunidad con 6.700.000 habitantes designa siete senadores (lectura adoptada por
  defecto); `true` = la fracción de millón cuenta como millón, y designa ocho.
  Caso: una Comunidad con 6.700.000 habitantes designa siete senadores contando millones completos y
  ocho contando la fracción.
  Fuente: Sinopsis del art. 69 (https://constitucion.congreso.es/detalle-articulo?numero=69): no se
  establece regla alguna para las fracciones; LOREG art. 165.4: «Las Comunidades Autónomas designan
  además un Senador y otro más para cada millón de habitantes de su respectivo territorio» y, a
  efectos de la designación, «el número concreto de Senadores que corresponda a cada Comunidad
  Autónoma se determinará tomando como referencia el censo de población de derecho vigente en el
  momento de celebrarse las últimas elecciones generales al Senado»: esa cifra de habitantes es un
  dato oficial que publica el INE, de modo que lo único que queda abierto es qué se hace con la
  fracción de millón. -/
  fraccionDeMillonCuentaComoMillon : Bool := false

/-- [CE 79.2] Los acuerdos se aprueban por la mayoría de los miembros presentes. La bifurcación va
en el criterio: con `abstencionesCuentanEnContra` por defecto —la lectura de los Reglamentos y la de
`Mayoria.simple`— basta con más votos a favor que en contra y las abstenciones son indiferentes; con
la lectura literal hace falta más de la mitad de los presentes, de modo que las abstenciones suman
al total y no como favorables. Solo difieren cuando hay abstenciones.

Caso: 90 votos a favor, ninguno en contra y 100 abstenciones sobre 350 miembros: hay mayoría con la
lectura por defecto y no la hay con la literal.
Fuente: RC art. 79.1 y RS art. 93.1 («la mayoría simple de los miembros presentes»); Sinopsis del
art. 79 (https://constitucion.congreso.es/detalle-articulo?numero=79): la práctica excluye las
abstenciones. -/
def mayoriaDeLosPresentes (v : Votacion) (c : Criterios := {}) : Prop :=
  Mayoria.deLosPresentes v c.abstencionesCuentanEnContra

instance (v : Votacion) (c : Criterios) : Decidable (mayoriaDeLosPresentes v c) :=
  inferInstanceAs (Decidable (Mayoria.deLosPresentes v c.abstencionesCuentanEnContra))

/-! ## Las Cortes Generales (art. 66) -/

/-- [CE 66.1] Las Cortes Generales están formadas por el Congreso de los Diputados y el Senado.
Queda fuera la primera frase (representan al pueblo español), que es una caracterización y no
una regla. -/
def camarasDeLasCortes : List Camara := [.congreso, .senado]

/-- [CE 66.1] ¿Es `c` una de las dos Cámaras de las Cortes Generales? -/
def esCamaraDeLasCortes (c : Camara) : Prop := c ∈ camarasDeLasCortes

instance (c : Camara) : Decidable (esCamaraDeLasCortes c) :=
  inferInstanceAs (Decidable (c ∈ camarasDeLasCortes))

theorem las_cortes_tienen_dos_camaras : camarasDeLasCortes.length = 2 := by decide

/-- No hay ninguna otra Cámara: el Congreso y el Senado agotan las Cortes Generales. -/
theorem toda_camara_es_de_las_cortes (c : Camara) : esCamaraDeLasCortes c := by
  cases c <;> decide

/-- [CE 66.2] Competencias de las Cortes Generales: las tres que enumera el apartado y, en `otra`,
las demás que la Constitución les atribuya, que no son todas las que el texto reparte. -/
inductive Competencia where
  /-- [CE 66.2] Potestad legislativa del Estado. -/
  | potestadLegislativa
  /-- [CE 66.2] Aprobación de los Presupuestos. -/
  | presupuestos
  /-- [CE 66.2] Control de la acción del Gobierno. -/
  | controlDelGobierno
  /-- [CE 66.2] Una de las demás competencias que la Constitución atribuya a las Cortes Generales;
  solo cuenta como suya si su artículo está en `articulosQueAtribuyenCompetenciaALasCortes`. -/
  | otra (a : Articulo)
  deriving Repr, DecidableEq

/-- [CE 66.2] Artículos que atribuyen expresamente una competencia a las Cortes Generales, además
de las tres del apartado: los cinco del Título II que el art. 74.1 manda ejercer en sesión conjunta
(57, 59, 60, 61 y 63), los tres que el art. 74.2 llama «decisiones de las Cortes Generales» (94.1,
145.2 y 158.2) y los del art. 150 que se las atribuyen (150.1 y 150.3).
Simplificación: la lista es por artículo y no por apartado, porque `Articulo` es el número del
artículo, de modo que un artículo con apartados de destinatario distinto entra o sale entero.
Caso: el art. 57 entra por su apartado 3 —la provisión de la sucesión— y con él su apartado 5, que
manda resolver las abdicaciones por ley orgánica y por tanto es materia legislativa; el art. 97 no
entra, y por eso la dirección de la política interior y exterior no es competencia de las Cortes.
Fuente: CE art. 74.1 («competencias no legislativas que el Título II atribuye expresamente a las
Cortes Generales»), art. 74.2 («las decisiones de las Cortes Generales previstas en los artículos
94, 1, 145, 2 y 158, 2»), art. 150.1 («Las Cortes Generales ... podrán atribuir») y art. 150.3
(«corresponde a las Cortes Generales ... la apreciación de esta necesidad»); Sinopsis del art. 74
(https://constitucion.congreso.es/detalle-articulo?numero=74), que enumera las competencias de la
Corona que se deciden en sesión conjunta. -/
def articulosQueAtribuyenCompetenciaALasCortes : List Articulo :=
  [57, 59, 60, 61, 63, 94, 145, 150, 158]

/-- [CE 66.2] ¿Ejerce el órgano `o` la competencia `c`? Las tres competencias del apartado y las
«demás» que la Constitución atribuye a las Cortes Generales las ejercen ellas, no el Rey ni el
Gobierno. La lista de `otra` es cerrada: un artículo que atribuye la función a otro órgano no es
una competencia de las Cortes.
Interpretación: el art. 66.2 no hace a las Cortes titulares de cualquier competencia que el texto
reparte, sino de las que les atribuye expresamente; las demás son de otros órganos.
Caso: si las Cortes asumieran la dirección de la política exterior, no estarían ejerciendo una
competencia del art. 66.2, y el modelo lo dice con `¬ EjerceCompetencia .cortesGenerales
(.otra 97)`, porque el art. 97 atribuye esa dirección al Gobierno.
Fuente: CE arts. 66.2 y 97 («El Gobierno dirige la política interior y exterior, la Administración
civil y militar y la defensa del Estado»); STC 76/1983, de 5 de agosto: hay «límites
constitucionales de las funciones normativas de las Cortes Generales», que no alcanzan a las
funciones que el texto atribuye a otros órganos. -/
def EjerceCompetencia (o : Organo) : Competencia → Prop
  | .potestadLegislativa => o = .cortesGenerales
  | .presupuestos => o = .cortesGenerales
  | .controlDelGobierno => o = .cortesGenerales
  | .otra a => o = .cortesGenerales ∧ a ∈ articulosQueAtribuyenCompetenciaALasCortes

instance (o : Organo) (c : Competencia) : Decidable (EjerceCompetencia o c) := by
  cases c <;> simp only [EjerceCompetencia] <;> infer_instance

/-- [CE 66.2] Las tres competencias que enumera el art. 66.2 las ejercen las Cortes Generales. -/
theorem las_cortes_ejercen_las_competencias_del_apartado_2 :
    EjerceCompetencia .cortesGenerales .potestadLegislativa ∧
      EjerceCompetencia .cortesGenerales .presupuestos ∧
      EjerceCompetencia .cortesGenerales .controlDelGobierno :=
  ⟨rfl, rfl, rfl⟩

/-- [CE 66.2] De las «demás competencias» solo son de las Cortes las que la Constitución les
atribuye en esos artículos: el 94.1, por ejemplo, les encomienda autorizar los tratados. -/
theorem las_demas_competencias_exigen_atribucion_constitucional (a : Articulo)
    (h : a ∈ articulosQueAtribuyenCompetenciaALasCortes) :
    EjerceCompetencia .cortesGenerales (.otra a) := ⟨rfl, h⟩

example : EjerceCompetencia .cortesGenerales (.otra 94) := by decide
example : ¬ EjerceCompetencia .gobierno (.otra 94) := by decide

/-- [CE 66.2] [CE 97] El art. 97 atribuye al Gobierno la dirección de la política interior y
exterior: no es una de las demás competencias de las Cortes Generales. -/
theorem el_97_no_es_competencia_de_las_cortes :
    ¬ EjerceCompetencia .cortesGenerales (.otra 97) := by decide

/-- La potestad legislativa del Estado no la ejerce el Gobierno: el art. 66.2 se la atribuye a las
Cortes Generales, y el art. 82.1 solo le permite dictar normas con rango de ley por delegación. -/
theorem el_gobierno_no_ejerce_la_potestad_legislativa :
    ¬ EjerceCompetencia .gobierno .potestadLegislativa := by decide

/-- Aprobar los Presupuestos es competencia de las Cortes, no del Rey. -/
theorem el_rey_no_aprueba_los_presupuestos : ¬ EjerceCompetencia .rey .presupuestos := by decide

/-- Controlar la acción del Gobierno corresponde a las Cortes: el Gobierno no se controla a sí
mismo. -/
theorem el_gobierno_no_se_controla_a_si_mismo :
    ¬ EjerceCompetencia .gobierno .controlDelGobierno := by decide

/-- [CE 66.3] Inviolabilidad de las Cortes Generales como órgano: el apartado solo la afirma de
ellas. No es la única inviolabilidad que reconoce la Constitución ni la niega en nadie: la persona
del Rey es inviolable por el [CE 56.3] y los miembros de las Cámaras lo son por sus opiniones
([CE 71.1]), con un alcance distinto del de este apartado.
Caso: se pregunta si el Rey queda cubierto por el art. 66.3; no queda, porque su inviolabilidad es
la del art. 56.3, que es personal y alcanza también su actuación privada, mientras que el art. 66.3
protege a las Cámaras como órgano.
Fuente: CE arts. 66.3 y 56.3; SSTC 98/2019, de 17 de julio, FJ 3.c, y 111/2019, de 3 de octubre,
FJ 5.b: la inviolabilidad del Rey es absoluta, se extiende a su actuación privada o personal y
tiene efectos jurídicos permanentes, de modo que no se confunde con la de las Cámaras. -/
def InviolableArt66 : Organo → Prop
  | .cortesGenerales => True
  | _ => False

instance : DecidablePred InviolableArt66 := fun o => by
  cases o <;> simp only [InviolableArt66] <;> infer_instance

theorem las_cortes_son_inviolables : InviolableArt66 .cortesGenerales := by decide

/-- La inviolabilidad del art. 66.3 la tienen las Cortes Generales como órgano, no el Gobierno. -/
theorem el_gobierno_no_es_inviolable : ¬ InviolableArt66 .gobierno := by decide

/-- El predicado del art. 66.3 no alcanza al Rey: la suya es la inviolabilidad del art. 56.3, y
este teorema no la niega, porque el art. 66.3 solo habla de las Cortes Generales. -/
theorem el_rey_no_entra_en_el_66_3 : ¬ InviolableArt66 .rey := by decide

/-! ## Los miembros de las Cámaras: incompatibilidades (art. 67) -/

/-- Cargos representativos que una misma persona puede intentar acumular. -/
structure Cargos where
  diputado : Bool := false
  senador : Bool := false
  /-- Parlamentario de una Asamblea de Comunidad Autónoma. -/
  parlamentarioAutonomico : Bool := false
  deriving Repr, DecidableEq

/-- [CE 67.1] Nadie puede ser miembro de las dos Cámaras a la vez, ni acumular el acta de una
Asamblea de Comunidad Autónoma con la de Diputado al Congreso. -/
def Cargos.Compatible (c : Cargos) : Prop :=
  (c.diputado && c.senador) = false ∧ (c.parlamentarioAutonomico && c.diputado) = false

instance (c : Cargos) : Decidable c.Compatible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Cargos.Compatible { diputado := true } := by decide
example : ¬ Cargos.Compatible { diputado := true, senador := true } := by decide
example : ¬ Cargos.Compatible { diputado := true, parlamentarioAutonomico := true } := by decide

/-- [CE 67.1] Interpretación: lo prohibido es acumular el acta autonómica con la de Diputado al
Congreso; con la de Senador no hay prohibición constitucional, y la ley electoral no la añade.
Caso: un diputado autonómico designado senador por su Comunidad sigue siendo diputado autonómico; lo
tiene por lícito esta lectura y lo presupone la LOREG.
Fuente: CE 67.1; LOREG arts. 155.3 y 155.4 (BOE-A-1985-11672: «Los Senadores designados por las
Comunidades Autónomas, sean o no simultáneamente miembros de las Asambleas Legislativas de éstas»). -/
theorem senador_y_autonomico_compatible :
    Cargos.Compatible { senador := true, parlamentarioAutonomico := true } := by decide

/-- [CE 67.2] Situación de un miembro de las Cámaras ante las instrucciones de quienes lo
eligieron. -/
structure Mandato where
  /-- ¿Se han revocado las instrucciones o el programa con que fue elegido? -/
  instruccionesRevocadas : Bool := false
  /-- ¿Vota en el sentido que le marcan las instrucciones recibidas? -/
  sigueLasInstrucciones : Bool := true
  /-- ¿Ha emitido su voto? -/
  haVotado : Bool := true
  deriving Repr, DecidableEq

/-- [CE 67.2] Sin mandato imperativo: el voto vale por sí, emitido, y no depende de las
instrucciones recibidas ni de su revocación.
Simplificación: se modela solo la consecuencia negativa (la validez del voto emitido), porque la
Constitución no fija cauce para revocar el mandato; queda fuera la prohibición positiva de instruir
de forma vinculante o sancionar la disciplina de voto.
Caso: un senador vota contra el acuerdo de su grupo y el grupo le sanciona; el voto sigue siendo
válido, que es lo único que `VotoValido` afirma.
Fuente: CE 67.2. -/
def Mandato.VotoValido (m : Mandato) : Prop := m.haVotado = true

instance (m : Mandato) : Decidable m.VotoValido := inferInstanceAs (Decidable (_ = true))

/-- [CE 67.2] El voto emitido contra las instrucciones vale igual que el que las sigue: si el
mandato fuera imperativo no valdría. -/
theorem el_voto_contra_las_instrucciones_vale (m : Mandato) (h : m.haVotado = true) :
    ({ m with sigueLasInstrucciones := false } : Mandato).VotoValido := by
  simpa [Mandato.VotoValido] using h

/-- [CE 67.2] La revocación de las instrucciones no invalida el voto ya emitido. -/
theorem sin_mandato_imperativo (m : Mandato) (h : m.haVotado = true) :
    ({ m with instruccionesRevocadas := true } : Mandato).VotoValido := by
  simpa [Mandato.VotoValido] using h

/-- [CE 67.2] Ni las instrucciones ni su revocación cambian nada: lo único que decide es que el voto
se haya emitido. -/
theorem el_voto_no_depende_de_las_instrucciones (m : Mandato) (b : Bool) :
    ({ m with sigueLasInstrucciones := b } : Mandato).VotoValido ↔ m.VotoValido := by
  simp [Mandato.VotoValido]

example : Mandato.VotoValido { instruccionesRevocadas := true, sigueLasInstrucciones := false } := by
  decide
example : ¬ Mandato.VotoValido { haVotado := false } := by decide

/-- [CE 67.3] Reunión de parlamentarios al margen de la convocatoria reglamentaria. -/
structure Reunion where
  /-- ¿Ha sido convocada reglamentariamente? -/
  convocatoriaReglamentaria : Bool := false
  deriving Repr, DecidableEq

/-- [CE 67.3] La reunión celebrada sin convocatoria reglamentaria es irregular. Las tres
consecuencias del apartado —no vincular a la Cámara, no poder ejercer las funciones y no poder
ostentar los privilegios— penden todas del mismo hecho, así que se recogen en un solo predicado en
vez de repetirlo. -/
def Reunion.Irregular (r : Reunion) : Prop := r.convocatoriaReglamentaria = false

/-- [CE 67.3] Una reunión irregular no vincula a la Cámara ni habilita a sus asistentes: lo que en
ella se decida no tiene efectos parlamentarios. -/
def Reunion.VinculaALaCamara (r : Reunion) : Prop := ¬ r.Irregular

instance (r : Reunion) : Decidable r.Irregular := inferInstanceAs (Decidable (_ = false))
instance (r : Reunion) : Decidable r.VinculaALaCamara :=
  inferInstanceAs (Decidable (¬ r.Irregular))

example : Reunion.VinculaALaCamara { convocatoriaReglamentaria := true } := by decide
example : ¬ Reunion.VinculaALaCamara {} := by decide
example : Reunion.Irregular {} := by decide

/-- [CE 67.3] La reunión sin convocatoria reglamentaria no vincula a la Cámara: sus asistentes no
ejercen funciones ni ostentan privilegios por lo que allí se haga. -/
theorem reunion_irregular_no_vincula (r : Reunion) (h : r.Irregular) :
    ¬ r.VinculaALaCamara := fun hc => hc h

/-! ## El Congreso de los Diputados (art. 68) -/

/-- [CE 68.1] El Congreso se compone de un mínimo de 300 Diputados. -/
def diputadosMinimo : Nat := 300

/-- [CE 68.1] Máximo de 400 Diputados. -/
def diputadosMaximo : Nat := 400

/-- [CE 68.1] ¿Es válida una composición del Congreso? -/
def ComposicionCongreso (diputados : Nat) : Prop :=
  diputadosMinimo ≤ diputados ∧ diputados ≤ diputadosMaximo

instance (diputados : Nat) : Decidable (ComposicionCongreso diputados) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ComposicionCongreso 350 := by decide
example : ComposicionCongreso 300 := by decide
example : ¬ ComposicionCongreso 299 := by decide
example : ¬ ComposicionCongreso 401 := by decide

example : Sufragio.Valido {} := by decide
example : ¬ Sufragio.Valido { universal := false } := by decide
example : ¬ Sufragio.Valido { secreto := false } := by decide

/-- [CE 68.2] Circunscripciones del Congreso: la provincia y las poblaciones de Ceuta y Melilla. -/
inductive Circunscripcion where
  /-- [CE 68.2] La circunscripción electoral es la provincia. -/
  | provincia
  /-- [CE 68.2] Ceuta. -/
  | ceuta
  /-- [CE 68.2] Melilla. -/
  | melilla
  deriving Repr, DecidableEq

/-- [CE 68.2] Diputados que la Constitución fija directamente: uno para Ceuta y uno para Melilla.
Para las provincias no fija número (lo hace la ley): `none`. -/
def diputadosFijadosPorLaConstitucion : Circunscripcion → Option Nat
  | .ceuta => some 1
  | .melilla => some 1
  | .provincia => none

/-- [CE 68.2] Ceuta y Melilla eligen un Diputado cada una por mandato directo de la Constitución;
el de las provincias lo fija la ley. -/
theorem ceuta_y_melilla_un_diputado_cada_una :
    diputadosFijadosPorLaConstitucion .ceuta = some 1 ∧
      diputadosFijadosPorLaConstitucion .melilla = some 1 ∧
      diputadosFijadosPorLaConstitucion .provincia = none := by decide

/-- [CE 68.2] [CE 68.3] Reparto de Diputados entre las provincias: representación mínima inicial
para todas y los demás en proporción a la población. `provincias` es una lista de pares
(población, Diputados). -/
structure RepartoCongreso where
  /-- Representación mínima inicial que la ley electoral asigna a cada circunscripción. -/
  minimaInicial : Nat
  /-- (población de la provincia, Diputados que se le asignan). -/
  provincias : List (Nat × Nat) := []
  deriving Repr

/-- [CE 68.2] Todas las provincias reciben al menos la representación mínima inicial. -/
def RepartoCongreso.RespetaMinimo (r : RepartoCongreso) : Bool :=
  r.provincias.all fun p => r.minimaInicial ≤ p.2

/-- [CE 68.2] [CE 78.1] Proporcionalidad entre el apoyo y los puestos, en sus dos condiciones mínimas: quien tiene más
apoyo no puede quedarse con menos puestos que quien tiene menos —monotonía— y dos grupos con el mismo
apoyo no pueden diferir en más de un puesto.

Interpretación: la monotonía sola no discrimina entre grupos de igual importancia, de modo que dejaba
pasar un reparto de veinte puestos a un grupo y uno a otro igual. El método de cocientes que la ley
electoral aplica (LOREG art. 163.1.c-d) nunca separa tanto dos candidaturas con los mismos votos, y la
condición simétrica es la lectura más débil que sí lo impide. Sigue siendo solo un mínimo: la fórmula
concreta la fija la ley electoral.
Caso: dos grupos de importancia 100 reciben 20 y 1 puestos: pasa la monotonía y no la condición
simétrica, porque 20 es más de 1 + 1.
Fuente: CE 78.1 («en proporción a su importancia numérica») y LOREG art. 163.1.c y d (los escaños van
a los cocientes mayores y, si coinciden dos, a la candidatura con más votos): con los mismos votos dos
candidaturas difieren como máximo en un escaño. -/
def proporcional (reparto : List (Nat × Nat)) : Bool :=
  reparto.all fun p => reparto.all fun q =>
    (if p.1 < q.1 then decide (p.2 ≤ q.2) else true) &&
      (if p.1 = q.1 then decide (p.2 ≤ q.2 + 1) else true)

/-- [CE 68.2] Interpretación: el reparto de los Diputados entre las circunscripciones ha de ser
proporcional a la población. La monotonía entre población y Diputados es el mínimo que impone el
texto; la proporción con cuota de reparto y mayor fracción decimal la fija la ley electoral y se
comprueba aparte, en `RepartoCongreso.ConformeALaLeyElectoral`. La monotonía sola no basta: deja
pasar repartos que no son «en proporción a su población».

Caso: una provincia de 1.000.000 de habitantes y otra de 2.000.000 con 100 y 248 Diputados pasan la
monotonía y no el reparto de la ley, que da 117 a la primera y 231 a la segunda.
Fuente: LOREG arts. 162.2-3 (mínimo inicial de dos Diputados y los 248 restantes con cuota de
reparto y mayor fracción decimal) y Sinopsis del art. 68
(https://constitucion.congreso.es/detalle-articulo?numero=68): la Sinopsis confirma la cuota Hare y
recoge la STC 19/2011, que admite la sobre y la infrarrepresentación que produce el mínimo inicial. -/
def RepartoCongreso.ProporcionalALaPoblacion (r : RepartoCongreso) : Prop :=
  proporcional r.provincias = true

/-- [CE 68.2] Diputados del Congreso que fija la ley electoral, dentro de la horquilla del
art. 68.1. -/
def diputadosDeLaLeyElectoral : Nat := 350

/-- [CE 68.2] Representación mínima inicial que la ley electoral asigna a cada provincia. -/
def minimoInicialDeLaLeyElectoral : Nat := 2

/-- [CE 68.2] Cuota de reparto de los Diputados que no son mínimo inicial: para cada provincia, los
escaños enteros que resultan de dividir su población por la cuota y el resto que mide su fracción
decimal (LOREG art. 162.3). -/
def cuotaDeReparto (poblaciones : List Nat) (escanios : Nat) : List (Nat × Nat) :=
  poblaciones.map fun p => (escanios * p / poblaciones.sum, escanios * p % poblaciones.sum)

/-- [CE 68.2] Reparto con cuota de reparto y mayor fracción decimal: cada provincia recibe los
Diputados de su cuota entera o uno más, los que se adjudican de más son los de mayor fracción
decimal y el reparto agota los escaños (LOREG art. 162.3). -/
def conCuotaYMayorFraccion (poblaciones : List Nat) (escanios : Nat)
    (asignados : List Nat) : Bool :=
  let cuotas := cuotaDeReparto poblaciones escanios
  asignados.length == poblaciones.length &&
  asignados.sum == escanios &&
  (cuotas.zip asignados).all (fun q => q.1.1 == q.2 || q.1.1 + 1 == q.2) &&
  (cuotas.zip asignados).all (fun q =>
    (cuotas.zip asignados).all (fun r =>
      !(q.2 == q.1.1 + 1) || r.2 == r.1.1 + 1 || r.1.2 ≤ q.1.2))

/-- [CE 68.2] Diputados que la ley electoral reparte entre las provincias además del mínimo
inicial: los del Congreso menos dos por provincia y menos los de Ceuta y Melilla, que son 248 con
las cincuenta provincias (LOREG art. 162.3). -/
def RepartoCongreso.DiputadosARepartir (r : RepartoCongreso) : Nat :=
  diputadosDeLaLeyElectoral - minimoInicialDeLaLeyElectoral * r.provincias.length - 2

/-- [CE 68.2] Reparto conforme a la ley electoral: mínimo inicial de dos Diputados por provincia
(LOREG art. 162.2) y los demás con cuota de reparto y mayor fracción decimal (LOREG art. 162.3). Es
la proporción que exige el apartado, más estricta que la monotonía de
`RepartoCongreso.ProporcionalALaPoblacion`.

Caso: una provincia de 1.000.000 de habitantes con 2 Diputados y otra de 1.000.000 con 346 se
ajusta a la ley; las mismas provincias con 8 y 9 no.
Fuente: LOREG arts. 162.2-3. -/
def RepartoCongreso.ConformeALaLeyElectoral (r : RepartoCongreso) : Prop :=
  r.minimaInicial = minimoInicialDeLaLeyElectoral ∧
  r.provincias.all (fun p => decide (minimoInicialDeLaLeyElectoral ≤ p.2)) = true ∧
  conCuotaYMayorFraccion (r.provincias.map (·.1)) r.DiputadosARepartir
    (r.provincias.map fun p => p.2 - minimoInicialDeLaLeyElectoral) = true

instance (r : RepartoCongreso) : Decidable r.ConformeALaLeyElectoral := by
  unfold RepartoCongreso.ConformeALaLeyElectoral
  infer_instance

/-- [CE 68.2] La ley electoral da el mínimo inicial a la provincia poco poblada y el resto por
cuota de reparto: con 1 y 1.000.000 de habitantes, dos y 346 Diputados. -/
example : RepartoCongreso.ConformeALaLeyElectoral
    { minimaInicial := 2, provincias := [(1, 2), (1_000_000, 346)] } := by decide
/-- [CE 68.2] Las dos provincias anteriores con la cuota entera sin el escaño de la mayor fracción
decimal no agotan el reparto. -/
example : ¬ RepartoCongreso.ConformeALaLeyElectoral
    { minimaInicial := 2, provincias := [(1, 2), (1_000_000, 345)] } := by decide
/-- [CE 68.2] Un reparto que da a la provincia más poblada menos de la cuota de reparto pasa la
monotonía y no la ley electoral: 100 y 248 Diputados para 1 y 2 millones de habitantes, cuando la
ley da 117 y 231. -/
example : proporcional [(1_000_000, 100), (2_000_000, 248)] = true := by decide
example : ¬ RepartoCongreso.ConformeALaLeyElectoral
    { minimaInicial := 2, provincias := [(1_000_000, 100), (2_000_000, 248)] } := by decide
example : RepartoCongreso.ConformeALaLeyElectoral
    { minimaInicial := 2, provincias := [(1_000_000, 117), (2_000_000, 231)] } := by decide

/-- [CE 68.3] Interpretación: la elección en cada circunscripción ha de ser proporcional a los
votos. La monotonía entre votos y escaños es el mínimo que impone el texto, pero no basta: deja
pasar un reparto todo o nada, que es un sistema puramente mayoritario, excluido por el apartado. El
escrutinio de la ley electoral se comprueba aparte, en `Escrutinio.ConformeALaLeyElectoral`.

Caso: en una circunscripción de 8 escaños, la lista con el 60 % de los votos se lleva los ocho y la
del 40 % ninguno: pasa la monotonía y no la ley electoral, que da cinco a la primera y tres a la
segunda.
Fuente: LOREG art. 163.1 (umbral del 3 % de los votos válidos y cocientes sucesivos) y Sinopsis del
art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): el apartado excluye un
sistema puramente mayoritario (STC 75/1985) y deja a la ley electoral el margen de la fórmula. -/
def ProporcionalEnLaCircunscripcion (votosYEscanos : List (Nat × Nat)) : Prop :=
  proporcional votosYEscanos = true

instance (votosYEscanos : List (Nat × Nat)) :
    Decidable (ProporcionalEnLaCircunscripcion votosYEscanos) :=
  inferInstanceAs (Decidable (proporcional votosYEscanos = true))

/-- [CE 68.3] El predicado se comprueba con `decide`, como el resto de los de datos finitos. -/
example : ProporcionalEnLaCircunscripcion [(100, 5), (50, 3)] := by decide
example : ¬ ProporcionalEnLaCircunscripcion [(60, 0), (40, 8)] := by decide

/-- [CE 68.3] Escrutinio de una circunscripción: votos válidos emitidos, votos de cada candidatura y
escaños a repartir. -/
structure Escrutinio where
  /-- Votos válidos emitidos en la circunscripción. -/
  votosValidos : Nat
  /-- Votos de cada candidatura. -/
  votos : List Nat
  /-- Escaños de la circunscripción. -/
  escanos : Nat
  deriving Repr, DecidableEq

/-- [CE 68.3] Ley electoral: no se tienen en cuenta las candidaturas que no han obtenido al menos
el 3 % de los votos válidos emitidos en la circunscripción (LOREG art. 163.1.a). -/
def Escrutinio.SuperaElUmbral (e : Escrutinio) (votos : Nat) : Bool :=
  decide (3 * e.votosValidos ≤ 100 * votos)

/-- [CE 68.3] Reparto por cocientes sucesivos: cada escaño atribuido tiene un cociente «votos
dividido por escaños más uno» que no es menor que el de cualquier escaño no atribuido, y las
candidaturas excluidas por el umbral no reciben ninguno (LOREG arts. 163.1.a y 163.1.c-d).
`candidaturas` son ternas (votos, escaños asignados, si supera el umbral). -/
def repartoPorCocientes (candidaturas : List (Nat × Nat × Bool)) (escanos : Nat) : Bool :=
  (candidaturas.map (·.2.1)).sum == escanos &&
  candidaturas.all (fun p => p.2.2 || p.2.1 == 0) &&
  candidaturas.all (fun p => candidaturas.all (fun q =>
    (List.range p.2.1).all (fun a => (List.range (escanos + 1)).all (fun b =>
      b < q.2.1 || !q.2.2 || decide (p.1 / (a + 1) ≥ q.1 / (b + 1))))))

/-- [CE 68.3] ¿Es `asignados` el escrutinio de la ley electoral en esta circunscripción? Los escaños
se reparten por cocientes sucesivos entre las candidaturas que superan el 3 % de los votos válidos,
en el orden de `votos` (las excluidas, cero). -/
def Escrutinio.ConformeALaLeyElectoral (e : Escrutinio) (asignados : List Nat) : Prop :=
  asignados.length = e.votos.length ∧
    repartoPorCocientes
      ((e.votos.zip asignados).map fun p => (p.1, p.2, e.SuperaElUmbral p.1)) e.escanos = true

instance (e : Escrutinio) (asignados : List Nat) : Decidable (e.ConformeALaLeyElectoral asignados) :=
  inferInstanceAs (Decidable (_ ∧ _ = true))

/-- [CE 68.3] Con el 60 % y el 40 % de los votos y ocho escaños, la ley electoral da cinco escaños a
la primera candidatura y tres a la segunda. -/
example : Escrutinio.ConformeALaLeyElectoral ⟨1000, [600, 400], 8⟩ [5, 3] := by decide
/-- [CE 68.3] El reparto todo o nada —ocho y cero— pasa la monotonía del texto y no la ley
electoral: es el sistema puramente mayoritario que el apartado excluye. -/
example : proporcional [(600, 8), (400, 0)] = true := by decide
example : ¬ Escrutinio.ConformeALaLeyElectoral ⟨1000, [600, 400], 8⟩ [8, 0] := by decide
/-- [CE 68.3] Una candidatura con menos del 3 % de los votos válidos queda fuera del reparto: con
30 y 20 votos de 1.000, solo la primera entra y se lleva los dos escaños. -/
example : ¬ Escrutinio.ConformeALaLeyElectoral ⟨1000, [30, 20], 2⟩ [1, 1] := by decide
example : Escrutinio.ConformeALaLeyElectoral ⟨1000, [30, 20], 2⟩ [2, 0] := by decide

/-- Diputados que el reparto atribuye a las provincias, más los dos de Ceuta y Melilla, que la
Constitución fija directamente ([CE 68.2]). -/
def RepartoCongreso.TotalAsignado (r : RepartoCongreso) : Nat :=
  (r.provincias.map (·.2)).sum +
    ((diputadosFijadosPorLaConstitucion .ceuta).getD 0) +
    ((diputadosFijadosPorLaConstitucion .melilla).getD 0)

/-- [CE 68.2] [CE 68.3] [CE 68.1] ¿Es conforme el reparto? Mínimo inicial para todas las
provincias, proporción a la población en el resto y un total de Diputados dentro de los límites del
art. 68.1, contando los de Ceuta y Melilla. -/
def RepartoCongreso.Valido (r : RepartoCongreso) : Prop :=
  r.RespetaMinimo = true ∧ r.ProporcionalALaPoblacion ∧
    ComposicionCongreso r.TotalAsignado

instance (r : RepartoCongreso) : Decidable r.ProporcionalALaPoblacion :=
  inferInstanceAs (Decidable (_ = true))

instance (r : RepartoCongreso) : Decidable r.Valido := by
  unfold RepartoCongreso.Valido; infer_instance

example : RepartoCongreso.Valido { minimaInicial := 2, provincias := [(1_400_000, 300)] } := by
  decide
/-- Un reparto que da a una provincia menos de la representación mínima inicial no vale, aunque el
total esté dentro de los límites. -/
example : ¬ RepartoCongreso.Valido { minimaInicial := 2, provincias := [(1_400_000, 1)] } := by
  decide
/-- Ni uno que da menos Diputados a la provincia más poblada. -/
example : ¬ RepartoCongreso.Valido
    { minimaInicial := 2, provincias := [(200_000, 200), (1_000_000, 98)] } := by decide
/-- Ni uno que reparte más de 400 Diputados, contados los de Ceuta y Melilla. -/
example : ¬ RepartoCongreso.Valido { minimaInicial := 2, provincias := [(1_400_000, 399)] } := by
  decide

/-- [CE 68.1] [CE 68.2] Un reparto que junto con Ceuta y Melilla pasa de 400 Diputados no cabe en el
Congreso. -/
theorem un_reparto_de_mas_de_400_no_cabe (r : RepartoCongreso)
    (h : 400 < r.TotalAsignado) : ¬ r.Valido := by
  rintro ⟨-, -, hcomp⟩
  simp only [ComposicionCongreso, diputadosMaximo] at hcomp
  omega

/-- Un reparto que da a la provincia más poblada menos Diputados que a una menos poblada no es
proporcional ([CE 68.3]). -/
theorem proporcion_da_al_menos_tantos_escanos (reparto : List (Nat × Nat))
    (h : proporcional reparto = true) {p q : Nat × Nat} (hp : p ∈ reparto) (hq : q ∈ reparto)
    (hlt : p.1 < q.1) : p.2 ≤ q.2 := by
  have hall := List.all_eq_true.mp h
  have hpq := List.all_eq_true.mp (hall p hp) q hq
  rw [Bool.and_eq_true] at hpq
  exact of_decide_eq_true (by simpa [hlt, Nat.ne_of_lt hlt] using hpq.1)

/-- [CE 78.1] Dos grupos de la misma importancia numérica no se separan en más de un puesto: es la
segunda condición mínima de la proporcionalidad, la que la monotonía no imponía. -/
theorem igual_importancia_difiere_como_mucho_en_un_puesto (reparto : List (Nat × Nat))
    (h : proporcional reparto = true) {p q : Nat × Nat} (hp : p ∈ reparto) (hq : q ∈ reparto)
    (heq : p.1 = q.1) : p.2 ≤ q.2 + 1 := by
  have hall := List.all_eq_true.mp h
  have hpq := List.all_eq_true.mp (hall p hp) q hq
  rw [Bool.and_eq_true] at hpq
  exact of_decide_eq_true (by simpa [heq] using hpq.2)

/-- [CE 68.2] [CE 68.3] [CE 78.1] El reparto que da veinte puestos a un grupo y uno a otro de la
misma importancia no es proporcional, aunque pase la monotonía. Es el caso del informe adversarial. -/
example : proporcional [(100, 20), (100, 1)] = false := by decide
example : proporcional [(100, 5), (100, 0)] = false := by decide
example : proporcional [(100, 20), (100, 19)] = true := by decide

/-- [CE 68.4] [CE 69.6] Mandato de las Cámaras: cuatro años desde la elección o hasta el día de
la disolución. -/
structure MandatoCamara where
  /-- Día de la elección. -/
  eleccion : Dia
  /-- ¿Se ha disuelto la Cámara antes de agotar el mandato? -/
  disuelta : Bool := false
  /-- Día de la disolución, si la hay. -/
  disolucion : Dia := 0
  deriving Repr, DecidableEq

/-- [CE 68.4] [CE 69.6] Duración del mandato, en años. -/
def aniosDeMandato : Nat := 4

-- `DiasPorAnio` (los días que el calendario atribuye a un año) se declara en `Nucleo/Tiempo.lean`:
-- lo reciben también los arts. 99.5 y 115.3.

/-- [CE 68.4] [CE 69.6] Día en que termina el mandato: el de la disolución si lo hay y no pasa de
los cuatro años, y si no, cuatro años después de la elección. -/
def MandatoCamara.fin (diasPorAnio : DiasPorAnio) (m : MandatoCamara) : Dia :=
  if m.disuelta then min m.disolucion (m.eleccion + aniosDeMandato * diasPorAnio)
  else m.eleccion + aniosDeMandato * diasPorAnio

/-- [CE 68.4] [CE 69.6] El mandato nunca dura más de cuatro años: ni la disolución lo alarga. -/
theorem el_mandato_no_pasa_de_cuatro_anios (diasPorAnio : DiasPorAnio) (m : MandatoCamara) :
    m.fin diasPorAnio ≤ m.eleccion + aniosDeMandato * diasPorAnio := by
  unfold MandatoCamara.fin
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-- [CE 68.4] [CE 69.6] Disuelta la Cámara dentro de los cuatro años, el mandato termina el día de la
disolución. -/
theorem disolucion_dentro_del_mandato_lo_acorta (diasPorAnio : DiasPorAnio) (m : MandatoCamara)
    (hd : m.disuelta = true) (hl : m.disolucion ≤ m.eleccion + aniosDeMandato * diasPorAnio) :
    m.fin diasPorAnio = m.disolucion := by
  simp [MandatoCamara.fin, hd, Nat.min_eq_left hl]

example : (MandatoCamara.fin 365 { eleccion := 0 }) = 1460 := by decide
example : (MandatoCamara.fin 365 { eleccion := 0, disuelta := true, disolucion := 1200 }) = 1200 := by
  decide
/-- Una disolución posterior a los cuatro años no alarga el mandato: termina a los cuatro años. -/
example : (MandatoCamara.fin 365 { eleccion := 0, disuelta := true, disolucion := 1600 }) = 1460 := by
  decide

/-- La disolución anticipada acorta el mandato: termina antes de los cuatro años. -/
theorem disolucion_acorta_el_mandato (diasPorAnio : DiasPorAnio) (m : MandatoCamara)
    (h : m.disuelta = true) (hd : m.disolucion < m.eleccion + aniosDeMandato * diasPorAnio) :
    m.fin diasPorAnio < m.eleccion + aniosDeMandato * diasPorAnio := by
  simpa [MandatoCamara.fin, h, Nat.min_eq_left (Nat.le_of_lt hd)] using hd

/-- [CE 68.5] Persona a efectos del derecho de sufragio. -/
structure Persona where
  espanol : Bool := false
  /-- ¿Está en pleno uso de sus derechos políticos? -/
  plenoUsoDerechosPoliticos : Bool := true
  /-- ¿Reside fuera del territorio de España? -/
  resideEnElExtranjero : Bool := false
  deriving Repr, DecidableEq

/-- [CE 68.5] Son electores y elegibles los españoles que estén en pleno uso de sus derechos
políticos. -/
def Persona.PuedeVotar (p : Persona) : Prop :=
  p.espanol = true ∧ p.plenoUsoDerechosPoliticos = true

/-- [CE 68.5] Elegible quien puede votar: los mismos requisitos. Es la capacidad electoral positiva
del art. 68.5; las causas de inelegibilidad que la ley electoral establezca son otra cosa y se
modelan aparte, en `esInelegible` ([CE 70.1]), porque se acumulan a estos requisitos y no los
sustituyen: quien cumple el 68.5 puede ser inelegible por una causa del 70.1. -/
def Persona.PuedeSerElegida (p : Persona) : Prop := p.PuedeVotar

instance (p : Persona) : Decidable p.PuedeVotar := inferInstanceAs (Decidable (_ ∧ _))
instance (p : Persona) : Decidable p.PuedeSerElegida := inferInstanceAs (Decidable p.PuedeVotar)

example : Persona.PuedeVotar { espanol := true } := by decide
example : ¬ Persona.PuedeVotar { espanol := true, plenoUsoDerechosPoliticos := false } := by decide
example : ¬ Persona.PuedeVotar { espanol := false } := by decide

/-- [CE 68.5] La residencia fuera de España no quita el derecho de sufragio: la ley lo reconoce
y el Estado facilita su ejercicio. -/
theorem sufragio_de_los_espanoles_en_el_extranjero (p : Persona) :
    ({ p with resideEnElExtranjero := true } : Persona).PuedeVotar ↔ p.PuedeVotar := by
  simp [Persona.PuedeVotar]

/-- ¿Es elegible quien reside en el extranjero? Misma respuesta que sin residir fuera. -/
theorem elegibilidad_de_los_espanoles_en_el_extranjero (p : Persona) :
    ({ p with resideEnElExtranjero := true } : Persona).PuedeSerElegida ↔ p.PuedeSerElegida := by
  simp [Persona.PuedeSerElegida, Persona.PuedeVotar]

/-- [CE 68.6] Plazos electorales: terminación del mandato, celebración de las elecciones y
convocatoria del Congreso electo. -/
structure CalendarioElectoral where
  /-- Día en que termina el mandato de la Cámara saliente. -/
  finMandato : Dia
  /-- Día de las elecciones. -/
  elecciones : Dia
  /-- Día de convocatoria del Congreso electo. -/
  convocatoria : Dia
  deriving Repr, DecidableEq

/-- [CE 68.6] Las elecciones tienen lugar entre los treinta y los sesenta días desde la
terminación del mandato.

Interpretación: «entre los treinta días y sesenta días desde la terminación del mandato» se cuenta
con el día de la terminación como día 0, de modo que el trigésimo entra y el sexagésimo primero no.
El texto fija un marco, no un día: el día concreto lo pone la ley electoral —el quincuagésimo
cuarto posterior a la convocatoria— y se comprueba aparte, en
`CalendarioElectoral.ConformeALaLeyElectoral`.
Caso: con el mandato terminado el día 100, unas elecciones el 130 —el trigésimo— entran en el plazo
y las del 129 quedan fuera por un día; las del 160 —el sexagésimo— entran y las del 161 no.
Fuente: CE art. 68.6 («Las elecciones tendrán lugar entre los treinta días y sesenta días desde la
terminación del mandato»); LOREG arts. 42.1 y 42.2: los decretos de convocatoria «señalan la fecha
de las elecciones que habrán de celebrarse el día quincuagésimo cuarto posterior a la convocatoria»,
dentro del marco del 68.6; Sinopsis del art. 68
(https://constitucion.congreso.es/detalle-articulo?numero=68). -/
def CalendarioElectoral.EleccionesEnPlazo (c : CalendarioElectoral) : Prop :=
  c.finMandato + 30 ≤ c.elecciones ∧ c.elecciones ≤ c.finMandato + 60

/-- [CE 68.6] El Congreso electo se convoca dentro de los veinticinco días siguientes a las
elecciones.

Interpretación: «dentro de los veinticinco días siguientes a la celebración de las elecciones»
excluye el día de las elecciones, que es el día desde el que se cuenta: el plazo se abre el día
siguiente y su último día es el vigésimo quinto, `elecciones + 25`. Convocar el mismo día de las
elecciones queda fuera, porque no es «siguiente» al de la celebración, y solo cabría si la Cámara
se constituyera el mismo día en que se vota.
Caso: con las elecciones el día 130, la convocatoria el 130 queda fuera —el mismo día de los
comicios no es un día siguiente—, el 155 —veinticinco días después— es el último que entra y el 156
ya no.
Fuente: CE art. 68.6 («El Congreso electo deberá ser convocado dentro de los veinticinco días
siguientes a la celebración de las elecciones»); RC art. 1: «Celebradas elecciones generales al
Congreso, éste se reunirá, de acuerdo con lo preceptuado en el artículo 68.6 de la Constitución, en
sesión constitutiva el día y hora señalados en el Real Decreto de convocatoria», de modo que el
Reglamento remite al plazo del 68.6 y no lo amplía; Sinopsis del art. 68
(https://constitucion.congreso.es/detalle-articulo?numero=68). -/
def CalendarioElectoral.ConvocatoriaEnPlazo (c : CalendarioElectoral) : Prop :=
  c.elecciones < c.convocatoria ∧ c.convocatoria ≤ c.elecciones + 25

instance (c : CalendarioElectoral) : Decidable c.EleccionesEnPlazo :=
  inferInstanceAs (Decidable (_ ∧ _))
instance (c : CalendarioElectoral) : Decidable c.ConvocatoriaEnPlazo :=
  inferInstanceAs (Decidable (_ ∧ _))

example : CalendarioElectoral.EleccionesEnPlazo
    { finMandato := 100, elecciones := 130, convocatoria := 150 } := by decide
example : CalendarioElectoral.EleccionesEnPlazo
    { finMandato := 100, elecciones := 160, convocatoria := 150 } := by decide
example : ¬ CalendarioElectoral.EleccionesEnPlazo
    { finMandato := 100, elecciones := 129, convocatoria := 150 } := by decide
example : ¬ CalendarioElectoral.EleccionesEnPlazo
    { finMandato := 100, elecciones := 161, convocatoria := 150 } := by decide

example : CalendarioElectoral.ConvocatoriaEnPlazo
    { finMandato := 100, elecciones := 130, convocatoria := 155 } := by decide
example : ¬ CalendarioElectoral.ConvocatoriaEnPlazo
    { finMandato := 100, elecciones := 130, convocatoria := 130 } := by decide
example : ¬ CalendarioElectoral.ConvocatoriaEnPlazo
    { finMandato := 100, elecciones := 130, convocatoria := 156 } := by decide

/-- [CE 68.6] El calendario cumple la ley electoral cuando las elecciones caen el día quincuagésimo
cuarto posterior al de la convocatoria.

Simplificación: la Constitución da una horquilla —de treinta a sesenta días desde la terminación del
mandato— y no un día; el día concreto, el 54.º posterior a la convocatoria, es de la ley electoral.
El modelo constitucional comprueba el marco, en `CalendarioElectoral.EleccionesEnPlazo`, y el día de
la ley se comprueba aquí, igual que el reparto de escaños se comprueba aparte en
`RepartoCongreso.ConformeALaLeyElectoral`. `convocatoria` es el día del Real Decreto de convocatoria
—el de la disolución—, no el campo `c.convocatoria`, que es el día de la sesión constitutiva del
Congreso electo: son dos sentidos distintos de «convocatoria» y el modelo los separa.
Caso: un decreto de convocatoria del día 20 y unas elecciones el 74 cumplen las dos cosas —los 54
días de la ley y el marco del 68.6, contado desde la disolución, que es ese mismo día 20—; las
celebradas el 70 cumplen el marco constitucional y no la ley electoral.
Fuente: LOREG arts. 42.1 y 42.2: los decretos de convocatoria «señalan la fecha de las elecciones
que habrán de celebrarse el día quincuagésimo cuarto posterior a la convocatoria»; Sinopsis del
art. 68 (https://constitucion.congreso.es/detalle-articulo?numero=68): el texto deja el día exacto a
la ley y solo fija la horquilla. -/
def CalendarioElectoral.ConformeALaLeyElectoral (convocatoria : Dia)
    (c : CalendarioElectoral) : Prop :=
  c.elecciones = convocatoria + 54

instance (convocatoria : Dia) (c : CalendarioElectoral) :
    Decidable (CalendarioElectoral.ConformeALaLeyElectoral convocatoria c) :=
  inferInstanceAs (Decidable (_ = _))

example : CalendarioElectoral.ConformeALaLeyElectoral 20
    { finMandato := 20, elecciones := 74, convocatoria := 94 } := by decide
example : ¬ CalendarioElectoral.ConformeALaLeyElectoral 20
    { finMandato := 20, elecciones := 70, convocatoria := 94 } := by decide

/-- [CE 68.4] [CE 68.6] Calendario electoral que sigue a la disolución de la Cámara: el mandato termina
«el día de la disolución» —el del decreto, que el art. 99.5 o el art. 115 dictan desde el Título V— y
desde ahí corren los treinta a sesenta días de las elecciones.

Interpretación: el día de la disolución es el del decreto que la acuerda, y la terminación del mandato
coincide con él sin más demora.
Caso: decreto de disolución el día 60 y elecciones el 105: el mandato termina el 60 y los cuarenta y
cinco días están dentro del marco; con elecciones el 125 serían sesenta y cinco y no cabrían.
Fuente: CE art. 68.4 («El mandato de los Diputados y Senadores termina cuatro años después de su
elección o el día de la disolución de la Cámara») y art. 68.6. -/
def CalendarioElectoral.trasLaDisolucion (diaDisolucion elecciones convocatoria : Dia) :
    CalendarioElectoral :=
  { finMandato := diaDisolucion, elecciones := elecciones, convocatoria := convocatoria }

example : (CalendarioElectoral.trasLaDisolucion 60 105 125).EleccionesEnPlazo := by decide
example : ¬ (CalendarioElectoral.trasLaDisolucion 60 125 145).EleccionesEnPlazo := by decide

/-- [CE 68.4] [CE 68.6] El mandato del calendario que sigue a una disolución termina el día de esta, y
las elecciones están en plazo exactamente cuando caen entre treinta y sesenta días después de ella. -/
theorem el_mandato_termina_el_dia_de_la_disolucion (d e c : Dia) :
    (CalendarioElectoral.trasLaDisolucion d e c).finMandato = d ∧
      ((CalendarioElectoral.trasLaDisolucion d e c).EleccionesEnPlazo ↔ d + 30 ≤ e ∧ e ≤ d + 60) :=
  ⟨rfl, Iff.rfl⟩

/-- [CE 68.4] [CE 68.6] Convocadas las elecciones el día de la disolución con el plazo de la ley
electoral (el 54.º posterior), caen dentro del marco constitucional: 54 está entre 30 y 60. -/
theorem la_ley_electoral_cabe_en_el_marco_tras_la_disolucion (d c : Dia) :
    (CalendarioElectoral.trasLaDisolucion d (d + 54) c).EleccionesEnPlazo ∧
      CalendarioElectoral.ConformeALaLeyElectoral d (CalendarioElectoral.trasLaDisolucion d (d + 54) c) := by
  refine ⟨?_, rfl⟩
  simp only [CalendarioElectoral.EleccionesEnPlazo, CalendarioElectoral.trasLaDisolucion]
  constructor <;> simp only [Dia] <;> omega

/-! ## El Senado (art. 69) -/

/-- [CE 69.3] Islas mayores: eligen tres Senadores cada una. -/
inductive IslaMayor where
  | granCanaria
  | mallorca
  | tenerife
  deriving Repr, DecidableEq

/-- [CE 69.3] Islas que eligen un Senador cada una en la redacción vigente tras la reforma de
2026 (Ibiza y Formentera figuran como islas distintas, con la eficacia diferida que se explica en
`senadoresDeLasIslasMenores`). -/
inductive IslaMenor where
  | ibiza
  | formentera
  | menorca
  | fuerteventura
  | laGomera
  | elHierro
  | lanzarote
  | laPalma
  deriving Repr, DecidableEq

/-- [CE 69.3] Islas mayores que la Constitución nombra. -/
def IslaMayor.todas : List IslaMayor := [.granCanaria, .mallorca, .tenerife]

/-- [CE 69.3] Islas menores que la Constitución nombra. -/
def IslaMenor.todas : List IslaMenor :=
  [.ibiza, .formentera, .menorca, .fuerteventura, .laGomera, .elHierro, .lanzarote, .laPalma]

/-- [CE 69.2] [CE 69.3] [CE 69.4] Circunscripciones del Senado. En las provincias insulares,
cada isla con Cabildo o Consejo Insular constituye una circunscripción. -/
inductive CircunscripcionSenado where
  /-- [CE 69.2] La provincia. -/
  | provincia
  /-- [CE 69.3] Una isla mayor: Gran Canaria, Mallorca o Tenerife. -/
  | islaMayor (i : IslaMayor)
  /-- [CE 69.3] Una isla menor. -/
  | islaMenor (i : IslaMenor)
  /-- [CE 69.4] Ceuta. -/
  | ceuta
  /-- [CE 69.4] Melilla. -/
  | melilla
  deriving Repr, DecidableEq

/-- [CE 69.2] [CE 69.3] [CE 69.4] Senadores que elige cada circunscripción: cuatro por
provincia, tres por isla mayor, uno por isla menor y dos por Ceuta y por Melilla. -/
def senadoresQueElige : CircunscripcionSenado → Nat
  | .provincia => 4
  | .islaMayor _ => 3
  | .islaMenor _ => 1
  | .ceuta => 2
  | .melilla => 2

theorem senadores_por_provincia : senadoresQueElige .provincia = 4 := by decide

/-- [CE 69.3] Cada isla mayor elige tres Senadores. -/
theorem senadores_por_isla_mayor (i : IslaMayor) : senadoresQueElige (.islaMayor i) = 3 := by
  cases i <;> decide

/-- [CE 69.3] Cada isla menor elige un Senador, en la redacción de la reforma de 2026 y una vez
eficaz su disposición transitoria única. -/
theorem senadores_por_isla_menor (i : IslaMenor) : senadoresQueElige (.islaMenor i) = 1 := by
  cases i <;> decide

theorem senadores_por_ceuta_y_melilla :
    senadoresQueElige .ceuta = 2 ∧ senadoresQueElige .melilla = 2 := by decide

/-- [CE 69.1] Origen de todo Senador: una circunscripción (provincia, isla, Ceuta o Melilla) o
una Comunidad Autónoma. Es el contenido normativo de la Cámara de representación territorial: todo
Senador lo es por un territorio, y no hay ningún otro título de designación. Queda fuera la
caracterización «Cámara de representación territorial» como tal, que no añade una regla distinta de
las que fijan los apartados 2 a 5. -/
inductive OrigenSenador where
  /-- [CE 69.2] [CE 69.3] [CE 69.4] Senador elegido en una circunscripción. -/
  | circunscripcion (c : CircunscripcionSenado)
  /-- [CE 69.5] Senador designado por una Comunidad Autónoma. -/
  | comunidadAutonoma (id : Nat)
  deriving Repr, DecidableEq

/-- [CE 69.3] Islas de las que la Constitución dice que eligen Senadores, contadas una a una. -/
def islasConSenadores : Nat := IslaMayor.todas.length + IslaMenor.todas.length

theorem son_once_islas : islasConSenadores = 11 := by decide

/-- [CE 69.3] Senadores que eligen las islas menores: ocho si Ibiza y Formentera son
circunscripciones distintas (redacción de 2026 ya eficaz) y siete mientras subsista la agrupación
que la disposición transitoria única de la Reforma de 19 de mayo de 2026 mantiene hasta las
primeras elecciones posteriores a su entrada en vigor, porque entonces ambas islas eligen un solo
Senador entre las dos. `separadas` es un dato: el texto consolidado fija el criterio —las primeras
elecciones al Senado posteriores a la entrada en vigor de la Reforma—, pero no la fecha de esas
elecciones. -/
def senadoresDeLasIslasMenores (separadas : Bool) : Nat :=
  if separadas then IslaMenor.todas.length else IslaMenor.todas.length - 1

/-- [CE 69.3] Senadores de las islas mayores: tres por cada una de las tres islas. -/
def senadoresDeLasIslasMayores : Nat :=
  (IslaMayor.todas.map (fun i => senadoresQueElige (.islaMayor i))).sum

theorem senadores_islas_mayores : senadoresDeLasIslasMayores = 9 := by decide
theorem senadores_islas_menores_agrupadas : senadoresDeLasIslasMenores false = 7 := by decide
theorem senadores_islas_menores_separadas : senadoresDeLasIslasMenores true = 8 := by decide

/-- [CE 69.2] [CE 69.3] [CE 69.4] Senadores elegidos en las circunscripciones: cuatro por cada
provincia peninsular, los de las islas y los de Ceuta y Melilla. `provinciasPeninsulares` es un dato
externo a la Constitución —el texto no enumera las provincias— y por eso es parámetro y no
constante: con las cuarenta y siete provincias peninsulares del régimen provincial vigente (las
cincuenta menos las tres insulares) sale el número de senadores electos. -/
def senadoresElectos (provinciasPeninsulares : Nat) (islasSeparadas : Bool) : Nat :=
  4 * provinciasPeninsulares + senadoresDeLasIslasMayores +
    senadoresDeLasIslasMenores islasSeparadas + senadoresQueElige .ceuta +
    senadoresQueElige .melilla

/-- [CE 69.2] [CE 69.3] [CE 69.4] Con la agrupación Ibiza-Formentera y las 47 provincias
peninsulares, los senadores electos son 208 (cuatro por cada provincia peninsular, 9 de las islas
mayores, 7 de las menores y 4 de Ceuta y Melilla). Dato externo a la Constitución: el número de
provincias no está en el texto. -/
theorem senadores_electos_con_la_agrupacion : senadoresElectos 47 false = 208 := by decide

/-- [CE 69.3] Una vez eficaz la reforma de 2026, Ibiza y Formentera eligen un Senador cada una y los
senadores electos pasan a ser 209. -/
theorem senadores_electos_tras_la_reforma : senadoresElectos 47 true = 209 := by decide

/-- Cuatro Senadores por provincia ([CE 69.2]): una provincia más, cuatro Senadores más. -/
theorem cada_provincia_anade_cuatro_senadores (p : Nat) (b : Bool) :
    senadoresElectos (p + 1) b = senadoresElectos p b + 4 := by
  unfold senadoresElectos
  omega

/-- [CE 69.5] Senadores que designa cada Comunidad Autónoma: uno, más otro por cada millón de
habitantes de su territorio. El «millón» lo resuelve el criterio `fraccionDeMillonCuentaComoMillon`:
por millones completos (lectura adoptada por defecto) o contando la fracción de millón como millón.

Caso: una Comunidad con 6.700.000 habitantes designa siete senadores por millones completos y ocho
contando la fracción.
Fuente: Sinopsis del art. 69 (https://constitucion.congreso.es/detalle-articulo?numero=69): no se
establece regla alguna para las fracciones; LOREG art. 165.4: la referencia es el censo de población de
derecho vigente en las últimas elecciones generales al Senado, cifra oficial que publica el INE. -/
def senadoresAutonomicos (habitantes : Nat) (c : Criterios := {}) : Nat :=
  match c.fraccionDeMillonCuentaComoMillon with
  | false => 1 + habitantes / 1_000_000
  | true => 1 + (habitantes + 999_999) / 1_000_000

theorem toda_comunidad_designa_al_menos_un_senador (habitantes : Nat) (c : Criterios) :
    1 ≤ senadoresAutonomicos habitantes c := by
  cases c with
  | mk _ f => cases f <;> simp only [senadoresAutonomicos] <;> omega

theorem cada_millon_anade_un_senador (millones : Nat) (c : Criterios) :
    senadoresAutonomicos (millones * 1_000_000) c = 1 + millones := by
  cases c with
  | mk _ f =>
    cases f
    · simp only [senadoresAutonomicos]
      rw [Nat.mul_div_cancel millones (by decide)]
    · simp only [senadoresAutonomicos]
      rw [Nat.div_eq_of_lt_le (k := millones) (n := 1_000_000) (by omega) (by omega)]

example : senadoresAutonomicos 6_700_000 = 7 := by decide
/-- Contando la fracción de millón como millón, los mismos habitantes dan un senador más. -/
example : senadoresAutonomicos 6_700_000 { fraccionDeMillonCuentaComoMillon := true } = 8 := by decide
example : senadoresAutonomicos 999_999 = 1 := by decide
example : senadoresAutonomicos 999_999 { fraccionDeMillonCuentaComoMillon := true } = 2 := by decide
example : senadoresAutonomicos 1_000_000 = 2 := by decide

/-- Más habitantes nunca dan menos senadores autonómicos, con cualquiera de las dos lecturas. -/
theorem senadores_autonomicos_monotono {a b : Nat} (h : a ≤ b) (c : Criterios) :
    senadoresAutonomicos a c ≤ senadoresAutonomicos b c := by
  cases c with
  | mk _ f => cases f <;> simp only [senadoresAutonomicos] <;> omega

/-- [CE 69.5] Órgano que designa a los senadores autonómicos. -/
inductive OrganoDesignante where
  /-- [CE 69.5] La Asamblea legislativa de la Comunidad. -/
  | asambleaLegislativa
  /-- [CE 69.5] En su defecto, el órgano colegiado superior de la Comunidad. -/
  | organoColegiadoSuperior
  deriving Repr, DecidableEq

/-- [CE 69.5] La designación corresponde a la Asamblea legislativa o, en su defecto, al órgano
colegiado superior. -/
def organoQueDesigna (hayAsambleaLegislativa : Bool) : OrganoDesignante :=
  if hayAsambleaLegislativa then .asambleaLegislativa else .organoColegiadoSuperior

example : organoQueDesigna true = .asambleaLegislativa := by decide
example : organoQueDesigna false = .organoColegiadoSuperior := by decide

/-- [CE 69.5] Reparto de los senadores autonómicos entre los grupos de la Comunidad: los Estatutos
deben asegurar la adecuada representación proporcional. Interpretación: se toma como condición
mínima de proporcionalidad la monotonía entre el apoyo de cada grupo y los puestos que recibe, sin
imponer ninguna fórmula de reparto; la que fije el Estatuto no se modela.

Caso: un Estatuto que diera un senador al grupo con 45 diputados autonómicos y dos al de 30 no
asegura la «adecuada representación proporcional»: no pasa la monotonía.
Fuente: Sinopsis del art. 69 (https://constitucion.congreso.es/detalle-articulo?numero=69): según la
STC 56/2022 la proporcionalidad «no es estrictamente matemática» y ha de mantenerse dentro de una
flexibilidad razonable, y según la STC 116/2023 la fórmula no es obligatoriamente D'Hondt. -/
def RepartoProporcionalAutonomico (reparto : List (Nat × Nat)) : Prop :=
  proporcional reparto = true

instance (reparto : List (Nat × Nat)) : Decidable (RepartoProporcionalAutonomico reparto) :=
  inferInstanceAs (Decidable (_ = true))

example : RepartoProporcionalAutonomico [(100, 4), (50, 2)] := by decide
example : ¬ RepartoProporcionalAutonomico [(100, 1), (50, 5)] := by decide

/-! ## Inelegibilidades e incompatibilidades (art. 70) -/

/-- [CE 70.1] Causas de inelegibilidad e incompatibilidad que la ley electoral comprende en todo
caso. La ley puede añadir otras: no se modelan. -/
inductive CausaInelegibilidad where
  /-- [CE 70.1] Los componentes del Tribunal Constitucional. -/
  | tribunalConstitucional
  /-- [CE 70.1] Los altos cargos de la Administración del Estado. -/
  | altoCargoDeLaAdministracion
  /-- [CE 70.1] El Defensor del Pueblo. -/
  | defensorDelPueblo
  /-- [CE 70.1] Los Magistrados, Jueces y Fiscales en activo. -/
  | juezOFiscalEnActivo
  /-- [CE 70.1] Los militares profesionales y los miembros de las Fuerzas y Cuerpos de Seguridad
  y Policía en activo. -/
  | militarOPoliciaEnActivo
  /-- [CE 70.1] Los miembros de las Juntas Electorales. -/
  | miembroDeJuntaElectoral
  deriving Repr, DecidableEq

/-- [CE 70.1] Las seis causas que la ley electoral ha de comprender «en todo caso». -/
def causasNecesarias : List CausaInelegibilidad :=
  [.tribunalConstitucional, .altoCargoDeLaAdministracion, .defensorDelPueblo,
   .juezOFiscalEnActivo, .militarOPoliciaEnActivo, .miembroDeJuntaElectoral]

/-- [CE 70.1] ¿Es conforme al art. 70.1 una ley electoral que establezca exactamente estas causas de
inelegibilidad? La ley puede añadir otras, pero no puede omitir ninguna de las seis. -/
def LeyElectoralConforme (causas : List CausaInelegibilidad) : Prop :=
  causasNecesarias.all (fun c => decide (c ∈ causas)) = true

instance (causas : List CausaInelegibilidad) : Decidable (LeyElectoralConforme causas) :=
  inferInstanceAs (Decidable (_ = true))

example : LeyElectoralConforme causasNecesarias := by decide
example : ¬ LeyElectoralConforme [.defensorDelPueblo] := by decide
/-- Añadir causas que la ley electoral establezca es lícito: la lista es un mínimo. -/
example : LeyElectoralConforme (.defensorDelPueblo :: causasNecesarias) := by decide

/-- [CE 70.1] Una ley electoral que omita alguna de las seis causas del apartado no es conforme,
aunque establezca las demás. -/
theorem una_ley_electoral_no_puede_omitir_ninguna_causa (causas : List CausaInelegibilidad)
    (c : CausaInelegibilidad) (hc : c ∈ causasNecesarias) (ho : c ∉ causas) :
    ¬ LeyElectoralConforme causas := by
  intro h
  have hall := List.all_eq_true.mp h
  exact ho (of_decide_eq_true (hall c hc))

/-- [CE 70.1] ¿Es inelegible quien está en la causa `c`? En la causa de los altos cargos de la
Administración el propio apartado exceptúa a los miembros del Gobierno. -/
def esInelegible (c : CausaInelegibilidad) (esMiembroDelGobierno : Bool) : Prop :=
  match c with
  | .altoCargoDeLaAdministracion => esMiembroDelGobierno = false
  | _ => True

instance (c : CausaInelegibilidad) (b : Bool) : Decidable (esInelegible c b) := by
  cases c <;> simp only [esInelegible] <;> infer_instance

example : esInelegible .tribunalConstitucional false := by decide
example : esInelegible .altoCargoDeLaAdministracion false := by decide
example : ¬ esInelegible .altoCargoDeLaAdministracion true := by decide

/-- [CE 70.1] Un miembro del Gobierno no es inelegible por ser alto cargo de la Administración:
es la excepción que el propio apartado establece. -/
theorem los_miembros_del_gobierno_no_son_inelegibles :
    ¬ esInelegible .altoCargoDeLaAdministracion true := by decide

/-- Las demás causas del art. 70.1 no admiten excepción alguna: quien es Defensor del Pueblo es
inelegible aunque sea miembro del Gobierno. -/
theorem las_demas_causas_no_admiten_excepcion (b : Bool) :
    esInelegible .defensorDelPueblo b := by simp [esInelegible]

/-- [CE 70.2] Acta de un miembro de las Cámaras: su validez y sus credenciales están sometidas a
control judicial. -/
structure Acta where
  /-- ¿Se discute la validez del acta o de las credenciales? -/
  cuestionada : Bool := false
  /-- ¿La decisión definitiva sobre la validez la adopta un órgano judicial? -/
  decideUnJuez : Bool := true
  deriving Repr, DecidableEq

/-- [CE 70.2] Interpretación: el apartado remite los «términos» del control a la ley electoral, que
aquí no se modela; se formaliza solo lo que fija la Constitución, que la validez del acta y de las
credenciales no puede quedar en manos de la Cámara, sino que ha de poder resolverla un juez.

Caso: el Pleno de una Cámara anula el acta de un diputado por mayoría, sin que un juez pueda
revisarlo: no cumple el apartado.
Fuente: Sinopsis del art. 70 (https://constitucion.congreso.es/detalle-articulo?numero=70): España
eligió el control judicial en vez de la verificación de poderes por la propia Cámara; LOREG arts. 109
a 113 (recurso contencioso electoral, competente la Sala de lo Contencioso-Administrativo del
Tribunal Supremo en las elecciones generales); STC 27/1990. -/
def Acta.Conforme (a : Acta) : Prop := a.cuestionada = false ∨ a.decideUnJuez = true

instance (a : Acta) : Decidable a.Conforme := inferInstanceAs (Decidable (_ ∨ _))

example : Acta.Conforme {} := by decide
example : Acta.Conforme { cuestionada := true, decideUnJuez := true } := by decide
example : ¬ Acta.Conforme { cuestionada := true, decideUnJuez := false } := by decide

/-- La Cámara no puede ser la última palabra sobre la validez de un acta discutida: el art. 70.2 la
somete al control judicial. -/
theorem el_acta_discutida_exige_juez (a : Acta) (h : a.cuestionada = true)
    (hj : a.decideUnJuez = false) : ¬ a.Conforme := by
  simp [Acta.Conforme, h, hj]

/-- [CE 70.2] Un acta que nadie discute es conforme sin necesidad de que haya habido
pronunciamiento judicial. -/
theorem el_acta_no_discutida_es_conforme (a : Acta) (h : a.cuestionada = false) : a.Conforme := by
  simp [Acta.Conforme, h]

/-! ## Inviolabilidad, inmunidad y estatuto de los miembros (art. 71) -/

/-- [CE 71.1] Actuación de un Diputado o Senador: opinión o conducta, en ejercicio de sus
funciones o no. -/
structure Actuacion where
  /-- ¿Se trata de una opinión manifestada? -/
  esOpinion : Bool := false
  /-- ¿Se manifiesta en el ejercicio de sus funciones? -/
  enEjercicioDeSusFunciones : Bool := false
  deriving Repr, DecidableEq

/-- [CE 71.1] Inviolabilidad: no se puede perseguir a un miembro de las Cámaras por las opiniones
manifestadas en el ejercicio de sus funciones.
Interpretación: el texto constitucional no dice hasta cuándo dura la inviolabilidad, y el modelo
toma la lectura de los Reglamentos y de la doctrina del Congreso: es perpetua, de modo que cubre
también al ex Diputado o Senador y no necesita el mandato como dato. Queda fuera la inviolabilidad
de los parlamentarios autonómicos, que depende de su Estatuto.
Caso: ocho años después de dejar el escaño se querella contra un ex Diputado por unas palabras que
dijo desde la tribuna; el modelo las tiene por no perseguibles, igual que si siguiera en el cargo.
Fuente: RC art. 10 («gozarán de inviolabilidad, aun después de haber cesado en su mandato, por las
opiniones manifestadas en el ejercicio de sus funciones»); RS art. 21 («aun después de haber cesado
en su mandato, de inviolabilidad por las opiniones manifestadas en actos parlamentarios y por los
votos emitidos en el ejercicio de su cargo»); Sinopsis del art. 71
(https://constitucion.congreso.es/detalle-articulo?numero=71), II.2.4: «La imposibilidad de
perseguir a quienes están protegidos por la inviolabilidad es perpetua. Ni durante ni después de su
mandato cabe acción alguna que violente esta prerrogativa». -/
def Actuacion.Perseguible (a : Actuacion) : Prop :=
  (a.esOpinion && a.enEjercicioDeSusFunciones) = false

instance (a : Actuacion) : Decidable a.Perseguible := by
  unfold Actuacion.Perseguible; infer_instance

example : ¬ ({ esOpinion := true, enEjercicioDeSusFunciones := true } : Actuacion).Perseguible := by
  decide
example : ({ esOpinion := true } : Actuacion).Perseguible := by decide
example : ({ enEjercicioDeSusFunciones := true } : Actuacion).Perseguible := by decide

/-- La inviolabilidad del art. 71.1 cubre solo opiniones: una conducta ilícita no queda amparada
aunque se realice en el ejercicio de las funciones. -/
theorem la_inviolabilidad_solo_cubre_opiniones (a : Actuacion)
    (h : a.esOpinion = false) : a.Perseguible := by
  simp [Actuacion.Perseguible, h]

/-- [CE 71.2] Medida que se quiere adoptar contra un Diputado o Senador. -/
inductive Medida where
  /-- Detención. -/
  | detencion
  /-- Inculpación o procesamiento. -/
  | procesamiento
  deriving Repr, DecidableEq

/-- [CE 71.2] Situación en que se pretende detener o procesar a un miembro de las Cámaras. -/
structure Inmunidad where
  medida : Medida := .detencion
  /-- ¿Está en el período de su mandato? -/
  enPeriodoDeMandato : Bool := true
  /-- ¿Es un caso de flagrante delito? -/
  flagranteDelito : Bool := false
  /-- ¿Ha autorizado la Cámara respectiva? -/
  autorizadaPorLaCamara : Bool := false
  deriving Repr, DecidableEq

/-- [CE 71.2] Durante el mandato, dos reglas independientes: la detención solo cabe por flagrante
delito —el «sólo» del texto no lo levanta la Cámara— y la inculpación o el procesamiento exigen la
previa autorización de la Cámara respectiva.
Interpretación: la inmunidad es una garantía procesal penal y solo juega en el orden penal, de modo
que el modelo la hace operar únicamente sobre las medidas penales —detención e inculpación o
procesamiento—; una demanda civil contra un Diputado o Senador no pide suplicatorio ni la Cámara
puede impedirla.
Caso: una demanda civil por intromisión en el honor contra una Diputada se tramita ante el juez
civil sin autorización del Congreso; si lo que se pretende es procesarla penalmente, sin la
autorización de la Cámara no hay causa conforme.
Fuente: CE 71.2 («detenidos», «inculpados ni procesados»); RC art. 11 y RS art. 22.1, que ciñen la
prerrogativa a la detención y al «procesamiento o resolución judicial equivalente»; LOPJ art.
56.2.º (BOE-A-1985-12666), que residencia en la Sala de lo Civil las demandas de responsabilidad
civil por hechos del cargo sin exigir autorización de la Cámara; Sinopsis del art. 71
(https://constitucion.congreso.es/detalle-articulo?numero=71), III.3, que invoca la STC 9/1990:
«Queda así cerrada de manera definitiva cualquier posibilidad de extender la inmunidad más allá del
ámbito penal». -/
def Inmunidad.Conforme (i : Inmunidad) : Prop :=
  i.enPeriodoDeMandato = false ∨
    (i.medida = .detencion ∧ i.flagranteDelito = true) ∨
    (i.medida = .procesamiento ∧ i.autorizadaPorLaCamara = true)

instance (i : Inmunidad) : Decidable i.Conforme :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : Inmunidad.Conforme { medida := .detencion, flagranteDelito := true } := by decide
example : Inmunidad.Conforme { medida := .procesamiento, autorizadaPorLaCamara := true } := by decide
example : Inmunidad.Conforme { enPeriodoDeMandato := false } := by decide
example : ¬ Inmunidad.Conforme { medida := .detencion } := by decide
example : ¬ Inmunidad.Conforme { medida := .procesamiento } := by decide
/-- La autorización de la Cámara no habilita una detención sin flagrante delito. -/
example : ¬ Inmunidad.Conforme
    { medida := .detencion, autorizadaPorLaCamara := true } := by decide

/-- [CE 71.2] La autorización de la Cámara sirve para inculpar y procesar, no para detener: sin
flagrante delito no hay detención conforme, la autorice quien la autorice. -/
theorem detener_exige_flagrante_delito (i : Inmunidad) (hm : i.medida = .detencion)
    (hd : i.enPeriodoDeMandato = true) (hf : i.flagranteDelito = false) : ¬ i.Conforme := by
  simp [Inmunidad.Conforme, hm, hd, hf]

/-- Sin autorización de la Cámara no se puede procesar a un Diputado o Senador durante su
mandato. -/
theorem procesar_exige_autorizacion (i : Inmunidad) (hm : i.medida = .procesamiento)
    (hd : i.enPeriodoDeMandato = true) (ha : i.autorizadaPorLaCamara = false) : ¬ i.Conforme := by
  simp [Inmunidad.Conforme, hm, hd, ha]

/-- Fuera del período del mandato la inmunidad del art. 71.2 no juega: se puede detener y procesar
como a cualquier ciudadano. -/
theorem fuera_del_mandato_no_hay_inmunidad (i : Inmunidad) (h : i.enPeriodoDeMandato = false) :
    i.Conforme := by
  simp [Inmunidad.Conforme, h]

/-- [CE 71.3] En las causas contra Diputados y Senadores es competente la Sala de lo Penal del
Tribunal Supremo. La Sala no se modela: se usa `Organo.tribunalSupremo`.
Interpretación: el fuero dura mientras se mantiene la condición de Diputado o Senador, salvo que el
juicio oral se hubiera abierto antes del cese, porque entonces la competencia ya está fijada y no
decae. `tribunalCompetente` da la Sala que tiene el fuero en las causas contra los miembros de cada
Cámara y `Aforado` dice si la causa entra en ese fuero: un ex parlamentario cuya causa no llegó a
juicio oral responde ante el juez ordinario.
Caso: un Senador deja el escaño en julio y en octubre se dicta el auto de apertura del juicio oral;
la causa sigue en la Sala de lo Penal. Si la causa no hubiera llegado a juicio oral antes del cese,
seguiría en el juzgado de instrucción.
Fuente: CE 71.3 («En las causas contra Diputados y Senadores»); LOPJ art. 57.1.2.º
(BOE-A-1985-12666): la Sala de lo Penal del Tribunal Supremo conoce «de la instrucción y
enjuiciamiento de las causas contra ... Diputados y Senadores»; Sinopsis del art. 71
(https://constitucion.congreso.es/detalle-articulo?numero=71), IV.3: «el fuero sólo entra en juego
mientras se mantiene la condición de diputado o senador ... si éste está conociendo de una causa
contra diputado o senador que pierde el mandato, la causa será remitida al órgano jurisdiccional que
resulte competente en función de la nueva situación»; Acuerdo del Pleno no jurisdiccional de la Sala
Segunda del Tribunal Supremo de 2 de diciembre de 2014: «en las causas con aforados la resolución
judicial que acuerda la apertura del juicio oral constituye el momento en el que queda
definitivamente fijada la competencia del Tribunal de enjuiciamiento, aunque con posterioridad a
dicha fecha se haya perdido la condición de aforado»; ATS de 19 de febrero de 2020, que lo aplica. -/
def tribunalCompetente (_ : Camara) : Organo := .tribunalSupremo

theorem causas_de_los_miembros_van_al_supremo :
    tribunalCompetente .congreso = .tribunalSupremo ∧
      tribunalCompetente .senado = .tribunalSupremo := by decide

example : tribunalCompetente .senado ≠ .tribunalConstitucional := by decide

/-- [CE 71.3] Situación de quien puede estar aforado ante la Sala de lo Penal: si es hoy Diputado o
Senador y si el juicio oral se abrió antes de perder el escaño. -/
structure Fuero where
  /-- ¿Es Diputado o Senador cuando se resuelve la competencia? -/
  esParlamentario : Bool := true
  /-- ¿Se dictó el auto de apertura del juicio oral antes del cese? -/
  juicioOralAbierto : Bool := false
  deriving Repr, DecidableEq

/-- [CE 71.3] ¿Entra la causa en el fuero de la Sala de lo Penal? Sí mientras se mantiene la
condición de Diputado o Senador y también, aunque se haya perdido, si el juicio oral ya se había
abierto al perderla; no cuando ni se es parlamentario ni la causa había llegado a juicio oral.
Interpretación: la regla de la condición actual es la literal del precepto y la de la Sinopsis; la
del juicio oral es la que fijó el Tribunal Supremo para que la competencia no se pierda por el cese
posterior a la apertura del juicio oral.
Caso: un Diputado al que se abre juicio oral en febrero renuncia al acta en marzo: sigue aforado. Si
en febrero no hubiera más que diligencias previas, el cese de marzo deja la causa en el juzgado
ordinario.
Fuente: Sinopsis del art. 71 (https://constitucion.congreso.es/detalle-articulo?numero=71), IV.3:
si se sigue una causa «contra persona que accede a dicha condición, el Juzgado o Tribunal que está
conociendo de la misma, debe inhibirse a favor del Tribunal Supremo», y si el aforado «pierde el
mandato, la causa será remitida al órgano jurisdiccional que resulte competente en función de la
nueva situación»; Acuerdo del Pleno no jurisdiccional de la Sala Segunda del Tribunal Supremo de
2 de diciembre de 2014; ATS de 19 de febrero de 2020. -/
def Aforado (f : Fuero) : Prop :=
  f.esParlamentario = true ∨ f.juicioOralAbierto = true

instance (f : Fuero) : Decidable (Aforado f) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Aforado {} := by decide
example : Aforado { esParlamentario := false, juicioOralAbierto := true } := by decide
example : ¬ Aforado { esParlamentario := false } := by decide

/-- [CE 71.3] Sin juicio oral abierto, el cese deja fuera del fuero: por lo que se haga después de
perder el acta responde el juez ordinario, no la Sala de lo Penal. -/
theorem sin_juicio_oral_el_cese_quita_el_fuero (f : Fuero) (hc : f.esParlamentario = false)
    (hj : f.juicioOralAbierto = false) : ¬ Aforado f := by
  simp [Aforado, hc, hj]

/-- [CE 71.3] El auto de apertura del juicio oral fija la competencia: perder el escaño después no
devuelve la causa al juez ordinario. -/
theorem el_juicio_oral_fija_el_fuero (f : Fuero) (h : f.juicioOralAbierto = true) : Aforado f :=
  Or.inr h

/-- [CE 71.1] [CE 71.2] [CE 71.3] El cese en el mandato, si no había juicio oral abierto, deja sin
fuero y sin inmunidad al ex parlamentario, pero no levanta la inviolabilidad por lo que dijo en el
cargo. -/
theorem el_cese_no_levanta_la_inviolabilidad :
    ¬ Aforado { esParlamentario := false } ∧
      Inmunidad.Conforme { enPeriodoDeMandato := false } ∧
      ¬ ({ esOpinion := true, enEjercicioDeSusFunciones := true } : Actuacion).Perseguible := by
  decide

/-- [CE 71.4] La asignación de los Diputados y Senadores la fija la Cámara respectiva. -/
def organoQueFijaLaAsignacion (c : Camara) : Organo := .camara c

theorem cada_camara_fija_su_asignacion :
    organoQueFijaLaAsignacion .congreso = .camara .congreso := rfl

/-- El Gobierno no fija la asignación de los miembros de las Cámaras. -/
theorem el_gobierno_no_fija_la_asignacion :
    organoQueFijaLaAsignacion .senado ≠ .gobierno := by decide

/-! ## Reglamentos, Mesas y Presidentes (art. 72) -/

/-- [CE 72.1] Aprobación del Reglamento de una Cámara: votación final sobre la totalidad del
texto. -/
structure AprobacionReglamento where
  camara : Camara := .congreso
  /-- Votación final sobre el conjunto del Reglamento. -/
  votacion : Votacion
  /-- ¿Se ha votado el texto entero en un solo acto final? -/
  votacionFinalSobreLaTotalidad : Bool := true
  deriving Repr

/-- [CE 72.1] El Reglamento y su reforma requieren votación final sobre su totalidad, aprobada por
mayoría absoluta. -/
def AprobacionReglamento.Valida (a : AprobacionReglamento) : Prop :=
  a.votacionFinalSobreLaTotalidad = true ∧ Mayoria.absoluta.Alcanza a.votacion

instance (a : AprobacionReglamento) : Decidable a.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AprobacionReglamento.Valida
    { votacion := { miembros := 350, aFavor := 176, enContra := 100 } } := by decide
example : ¬ AprobacionReglamento.Valida
    { votacion := { miembros := 350, aFavor := 175, enContra := 100 } } := by decide

/-- Sin votación final sobre la totalidad no hay Reglamento válido, aunque haya mayoría absoluta
en votaciones parciales. -/
theorem el_reglamento_se_vota_entero (a : AprobacionReglamento)
    (h : a.votacionFinalSobreLaTotalidad = false) : ¬ a.Valida := by
  simp [AprobacionReglamento.Valida, h]

/-- [CE 72.1] Cada Cámara aprueba autónomamente su presupuesto. -/
def organoQueApruebaElPresupuesto (c : Camara) : Organo := .camara c

theorem el_gobierno_no_aprueba_los_presupuestos_de_las_camaras :
    organoQueApruebaElPresupuesto .congreso ≠ .gobierno := by decide

/-- [CE 72.1] El Estatuto del Personal de las Cortes Generales se regula de común acuerdo por las
dos Cámaras. -/
def AcuerdoDeLasDosCamaras (camaras : List Camara) : Prop :=
  camarasDeLasCortes.all (fun c => c ∈ camaras) = true

instance (camaras : List Camara) : Decidable (AcuerdoDeLasDosCamaras camaras) :=
  inferInstanceAs (Decidable (_ = true))

example : AcuerdoDeLasDosCamaras [.congreso, .senado] := by decide
example : ¬ AcuerdoDeLasDosCamaras [.congreso] := by decide

/-- El Estatuto del Personal no lo aprueba una Cámara sola ni el Gobierno: hacen falta las dos. -/
theorem el_estatuto_del_personal_exige_las_dos_camaras (c : Camara) :
    ¬ AcuerdoDeLasDosCamaras [c] := by
  cases c <;> decide

/-- [CE 72.2] Votación de un mismo texto en cada una de las Cámaras. -/
structure VotacionDeAmbasCamaras where
  congreso : Votacion
  senado : Votacion
  deriving Repr

/-- [CE 72.2] El Reglamento de las Cortes Generales, que rige las sesiones conjuntas, se aprueba
por mayoría absoluta de cada Cámara. -/
def ReglamentoDeLasCortesAprobado (v : VotacionDeAmbasCamaras) : Prop :=
  Mayoria.absoluta.Alcanza v.congreso ∧ Mayoria.absoluta.Alcanza v.senado

instance (v : VotacionDeAmbasCamaras) : Decidable (ReglamentoDeLasCortesAprobado v) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ReglamentoDeLasCortesAprobado
    { congreso := { miembros := 350, aFavor := 176, enContra := 170 }
      senado := { miembros := 265, aFavor := 133, enContra := 130 } } := by decide
example : ¬ ReglamentoDeLasCortesAprobado
    { congreso := { miembros := 350, aFavor := 350, enContra := 0 }
      senado := { miembros := 265, aFavor := 132, enContra := 130 } } := by decide

/-- [CE 72.2] Las sesiones conjuntas las preside el Presidente del Congreso. -/
def presideSesionConjunta : Camara := .congreso

theorem sesion_conjunta_la_preside_el_congreso :
    presideSesionConjunta = .congreso := rfl

/-- La sesión conjunta no la preside el Senado: el art. 72.2 se la atribuye al Congreso. -/
theorem el_senado_no_preside_la_sesion_conjunta : presideSesionConjunta ≠ .senado := by decide

/-- [CE 72.2] Cada Cámara elige a su Presidente y a los demás miembros de su Mesa. -/
def electorDeLaMesa (c : Camara) : Organo := .camara c

theorem cada_camara_elige_su_mesa (c : Camara) : electorDeLaMesa c = .camara c := rfl

/-- El Gobierno no elige la Mesa de ninguna Cámara. -/
theorem el_gobierno_no_elige_la_mesa : electorDeLaMesa .congreso ≠ .gobierno := by decide

/-- [CE 72.3] Titular de los poderes administrativos y de policía dentro de la sede de una Cámara:
su Presidente. -/
def titularDeLaSede (c : Camara) : Organo := .camara c

/-- [CE 72.3] En el interior de la sede manda el Presidente de la Cámara, no el Gobierno. -/
theorem el_gobierno_no_manda_en_la_sede (c : Camara) : titularDeLaSede c ≠ .gobierno := by
  cases c <;> decide

/-! ## Períodos de sesiones y sesiones extraordinarias (art. 73) -/

/-- Meses del año. Propuesta para el núcleo: debería vivir en `Nucleo/Tiempo.lean`. -/
inductive Mes where
  | enero | febrero | marzo | abril | mayo | junio
  | julio | agosto | septiembre | octubre | noviembre | diciembre
  deriving Repr, DecidableEq

/-- Los doce meses, con `Repr` para ilustrar los períodos de sesiones. -/
def Mes.todos : List Mes :=
  [.enero, .febrero, .marzo, .abril, .mayo, .junio, .julio, .agosto, .septiembre, .octubre,
   .noviembre, .diciembre]

/-- [CE 73.1] Períodos ordinarios de sesiones: de septiembre a diciembre y de febrero a junio. -/
def enPeriodoOrdinario : Mes → Bool
  | .septiembre | .octubre | .noviembre | .diciembre => true
  | .febrero | .marzo | .abril | .mayo | .junio => true
  | .enero | .julio | .agosto => false

/-- [CE 73.1] Los dos períodos ordinarios de sesiones de cada año. -/
def periodosOrdinarios : List (Mes × Mes) := [(.septiembre, .diciembre), (.febrero, .junio)]

theorem dos_periodos_ordinarios_al_anio : periodosOrdinarios.length = 2 := by decide

example : enPeriodoOrdinario .septiembre := by decide
example : enPeriodoOrdinario .junio := by decide
example : ¬ enPeriodoOrdinario .agosto := by decide

/-- Los meses en que las Cámaras no están en período ordinario de sesiones: enero, julio y
agosto. -/
theorem meses_sin_periodo_ordinario :
    Mes.todos.filter (fun m => !enPeriodoOrdinario m) = [.enero, .julio, .agosto] := by decide

/-- [CE 73.2] Quién puede pedir una sesión extraordinaria. -/
inductive SolicitanteSesion where
  /-- [CE 73.2] El Gobierno. -/
  | gobierno
  /-- [CE 73.2] La Diputación Permanente. -/
  | diputacionPermanente
  /-- [CE 73.2] La mayoría absoluta de los miembros de cualquiera de las Cámaras. -/
  | mayoriaAbsolutaDeUnaCamara (c : Camara)
  deriving Repr, DecidableEq

/-- [CE 73.2] Petición de sesión extraordinaria. -/
structure PeticionSesion where
  solicitante : SolicitanteSesion := .gobierno
  /-- Miembros de la Cámara que respaldan la petición. -/
  firmantes : Nat := 0
  /-- Miembros de derecho de esa Cámara. -/
  miembrosDeLaCamara : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 73.2] La petición es válida si la hacen el Gobierno o la Diputación Permanente, o si la
respalda la mayoría absoluta de los miembros de una Cámara. -/
def PeticionSesion.Valida (p : PeticionSesion) : Prop :=
  match p.solicitante with
  | .gobierno | .diputacionPermanente => True
  | .mayoriaAbsolutaDeUnaCamara _ => 2 * p.firmantes > p.miembrosDeLaCamara

instance (p : PeticionSesion) : Decidable p.Valida := by
  cases p with
  | mk solicitante firmantes miembrosDeLaCamara =>
    cases solicitante <;> simp only [PeticionSesion.Valida] <;> infer_instance

example : PeticionSesion.Valida { solicitante := .gobierno } := by decide
example : PeticionSesion.Valida
    { solicitante := .mayoriaAbsolutaDeUnaCamara .congreso, firmantes := 176,
      miembrosDeLaCamara := 350 } := by decide
example : ¬ PeticionSesion.Valida
    { solicitante := .mayoriaAbsolutaDeUnaCamara .congreso, firmantes := 175,
      miembrosDeLaCamara := 350 } := by decide

/-- Un Diputado solo, sin la mayoría absoluta de la Cámara, no puede pedir sesión extraordinaria:
el art. 73.2 exige la mayoría absoluta. -/
theorem un_diputado_no_basta_para_convocar_las_camaras :
    ¬ PeticionSesion.Valida
      { solicitante := .mayoriaAbsolutaDeUnaCamara .congreso, firmantes := 1,
        miembrosDeLaCamara := 350 } := by decide

/-- [CE 73.2] Sesión extraordinaria: orden del día determinado y clausura al agotarse. -/
structure SesionExtraordinaria where
  /-- Asuntos que integran el orden del día. -/
  ordenDelDia : List Nat := []
  /-- ¿Se ha agotado el orden del día? -/
  agotado : Bool := false
  /-- ¿Está clausurada? -/
  clausurada : Bool := false
  deriving Repr, DecidableEq

/-- [CE 73.2] La sesión extraordinaria se convoca sobre un orden del día determinado. -/
def SesionExtraordinaria.BienConvocada (s : SesionExtraordinaria) : Prop := s.ordenDelDia ≠ []

instance (s : SesionExtraordinaria) : Decidable s.BienConvocada :=
  inferInstanceAs (Decidable (_ ≠ _))

/-- [CE 73.2] Agotado el orden del día, la sesión extraordinaria se clausura. -/
def SesionExtraordinaria.DebeClausurarse (s : SesionExtraordinaria) : Prop :=
  s.agotado = true → s.clausurada = true

instance (s : SesionExtraordinaria) : Decidable s.DebeClausurarse :=
  inferInstanceAs (Decidable (_ → _))

example : SesionExtraordinaria.BienConvocada { ordenDelDia := [1, 2] } := by decide
example : ¬ SesionExtraordinaria.BienConvocada {} := by decide
example : SesionExtraordinaria.DebeClausurarse { agotado := true, clausurada := true } := by decide
example : ¬ SesionExtraordinaria.DebeClausurarse { agotado := true } := by decide

/-- Una sesión extraordinaria no puede seguir abierta con el orden del día agotado. -/
theorem no_hay_sesion_extraordinaria_con_el_orden_agotado :
    ¬ SesionExtraordinaria.DebeClausurarse { agotado := true, clausurada := false } := by decide

/-! ## Sesiones conjuntas y Comisión Mixta (art. 74) -/

/-- [CE 74.2] Materias en que las Cámaras deciden por separado y, si discrepan, actúa una Comisión
Mixta. Las dos últimas están en el Título VIII y se citan por remisión. -/
inductive MateriaDeAcuerdo where
  /-- [CE 94.1] Autorización previa de las Cortes para obligarse por determinados tratados. -/
  | tratados
  /-- [CE 145.2] Autorización de los acuerdos de cooperación entre Comunidades Autónomas. -/
  | acuerdosDeCooperacion
  /-- [CE 158.2] Distribución de los recursos del Fondo de Compensación. -/
  | fondoDeCompensacion
  deriving Repr, DecidableEq

/-- [CE 74.1] Competencias no legislativas del Título II que la Constitución atribuye
expresamente a las Cortes Generales: son las que se ejercen en sesión conjunta, y solo ellas. La
lista es cerrada: quedan fuera el art. 57.5 —las abdicaciones, renuncias y dudas de sucesión se
resuelven por ley orgánica, que es materia legislativa— y el art. 65, que no encomienda nada a las
Cortes.
Caso: la abdicación de 2014 se hizo por ley orgánica (LO 3/2014), no en sesión conjunta, mientras
que la proclamación del Rey y su juramento ante las Cortes sí se celebraron en sesión conjunta.
Fuente: Sinopsis del art. 74 (https://constitucion.congreso.es/detalle-articulo?numero=74), que
enumera los supuestos —arts. 57.3, 57.4, 59.2, 59.3, 60.1, 61.1, 61.2 (Príncipe heredero y
Regente) y 63.3— y añade que, al excluir el art. 74.1 las competencias legislativas, «queda fuera
de su ámbito la ley orgánica prevista en el art. 57.5 CE»; CE art. 57.5 («se resolverán por una ley
orgánica»). -/
inductive CompetenciaDeLaCorona where
  /-- [CE 57.3] Provisión de la sucesión en la Corona, extinguidas todas las líneas llamadas en
  Derecho. -/
  | sucesionEnLaCorona
  /-- [CE 57.4] Prohibición del matrimonio de quien tiene derecho a la sucesión en el trono. -/
  | prohibicionDeMatrimonio
  /-- [CE 59.2] Reconocimiento de la inhabilitación del Rey para ejercer su autoridad. -/
  | inhabilitacionDelRey
  /-- [CE 59.3] Nombramiento de la Regencia cuando no hay persona a quien corresponda. -/
  | nombramientoDeLaRegencia
  /-- [CE 60.1] Nombramiento del tutor del Rey menor. -/
  | nombramientoDeTutor
  /-- [CE 61.1] Proclamación del Rey y juramento ante las Cortes Generales. -/
  | juramentoDelRey
  /-- [CE 61.2] Juramento del Príncipe heredero al alcanzar la mayoría de edad. -/
  | juramentoDelPrincipeHeredero
  /-- [CE 61.2] Juramento del Regente o Regentes al hacerse cargo de sus funciones. -/
  | juramentoDelRegente
  /-- [CE 63.3] Autorización previa para que el Rey declare la guerra y haga la paz. -/
  | declaracionDeGuerraYPaz
  deriving Repr, DecidableEq

/-- [CE 74.1] Artículo del Título II en que está cada competencia que se decide en sesión
conjunta. -/
def articuloDeLaCompetencia : CompetenciaDeLaCorona → Articulo
  | .sucesionEnLaCorona => 57
  | .prohibicionDeMatrimonio => 57
  | .inhabilitacionDelRey => 59
  | .nombramientoDeLaRegencia => 59
  | .nombramientoDeTutor => 60
  | .juramentoDelRey => 61
  | .juramentoDelPrincipeHeredero => 61
  | .juramentoDelRegente => 61
  | .declaracionDeGuerraYPaz => 63

/-- [CE 74.1] Asuntos que pueden someterse a las Cortes Generales. `corona` recoge las competencias
no legislativas del Título II atribuidas a las Cortes Generales, que son las de
`CompetenciaDeLaCorona`. -/
inductive AsuntoCortes where
  /-- [CE 74.1] Competencia no legislativa del Título II: sucesión, Regencia, tutor del Rey,
  juramentos y declaración de guerra o paz. -/
  | corona (c : CompetenciaDeLaCorona)
  /-- [CE 74.1] Asunto legislativo: no va a sesión conjunta. -/
  | legislativo
  /-- [CE 74.2] Decisión de los arts. 94.1, 145.2 y 158.2: mayoría de cada Cámara, no sesión
  conjunta. -/
  | acuerdoEntreCamaras (m : MateriaDeAcuerdo)
  deriving Repr, DecidableEq

/-- [CE 74.1] Las Cámaras se reúnen en sesión conjunta para las competencias no legislativas que
el Título II atribuye expresamente a las Cortes Generales, que son las de la lista cerrada
`CompetenciaDeLaCorona`: ni el resto del Título II ni un artículo de otro título abren la sesión
conjunta. -/
def requiereSesionConjunta : AsuntoCortes → Bool
  | .corona _ => true
  | .legislativo => false
  | .acuerdoEntreCamaras _ => false

example : requiereSesionConjunta (.corona .juramentoDelPrincipeHeredero) := by decide
example : requiereSesionConjunta (.corona .declaracionDeGuerraYPaz) := by decide
example : ¬ requiereSesionConjunta .legislativo := by decide
/-- Las decisiones del apartado 2 van por separado, no en sesión conjunta. -/
example : ¬ requiereSesionConjunta (.acuerdoEntreCamaras .tratados) := by decide

/-- [CE 74.1] Toda competencia de la lista está en el Título II: la sesión conjunta no alcanza a
competencias de otros títulos. -/
theorem la_sesion_conjunta_solo_alcanza_al_titulo_ii (c : CompetenciaDeLaCorona) :
    (articuloDeLaCompetencia c).enTitulo .ii = true := by
  cases c <;> decide

/-- [CE 74.1] El art. 65 no está en la lista: nada de la Casa del Rey se decide en sesión
conjunta. -/
theorem la_casa_del_rey_no_va_a_sesion_conjunta (c : CompetenciaDeLaCorona) :
    articuloDeLaCompetencia c ≠ 65 := by
  cases c <;> decide

/-- Los asuntos legislativos no se deciden en sesión conjunta: cada Cámara los vota por
separado. -/
theorem lo_legislativo_no_va_a_sesion_conjunta :
    requiereSesionConjunta .legislativo = false := by decide

/-- Las decisiones de los arts. 94.1, 145.2 y 158.2 tampoco van a sesión conjunta: el art. 74.2
las reserva a la mayoría de cada Cámara, con Comisión Mixta si discrepan. -/
theorem las_materias_del_apartado_2_no_van_a_sesion_conjunta (m : MateriaDeAcuerdo) :
    requiereSesionConjunta (.acuerdoEntreCamaras m) = false := by
  cases m <;> decide

/-- En sesión conjunta las Cámaras ejercen solo competencias no legislativas del Título II: lo que
no es una competencia de la Corona no puede decidirse así. -/
theorem sesion_conjunta_es_no_legislativa (a : AsuntoCortes)
    (h : requiereSesionConjunta a = true) : ∃ c, a = .corona c := by
  cases a with
  | corona c => exact ⟨c, rfl⟩
  | legislativo => simp [requiereSesionConjunta] at h
  | acuerdoEntreCamaras m => cases m <;> simp [requiereSesionConjunta] at h

/-- [CE 74.2] En el caso del art. 94.1 el procedimiento se inicia en el Congreso; en los de los
arts. 145.2 y 158.2, en el Senado. -/
def camaraQueInicia : MateriaDeAcuerdo → Camara
  | .tratados => .congreso
  | .acuerdosDeCooperacion => .senado
  | .fondoDeCompensacion => .senado

theorem inicia_el_congreso_los_tratados : camaraQueInicia .tratados = .congreso := by decide

/-- Los acuerdos entre Comunidades Autónomas se tramitan iniciando por el Senado. -/
theorem inicia_el_senado_la_cooperacion :
    camaraQueInicia .acuerdosDeCooperacion = .senado := by decide

/-! ### Las decisiones del art. 74 frente a las definiciones de los otros títulos

Las competencias de `CompetenciaDeLaCorona` y las materias de `MateriaDeAcuerdo` se definen aquí por
el art. 74; las reglas de fondo de cada una viven en su título y se importan. Estos teoremas
comprueban que el modelo de este módulo y el del título correspondiente hablan de lo mismo. -/

/-- [CE 74.2] [CE 94.1] Un tratado político exige autorización previa de las Cortes
(`TituloIII.Tratados.Tratado.RequiereAutorizacionPrevia`), y esa autorización se decide con
iniciativa del Congreso y por separado en cada Cámara, no en sesión conjunta. -/
theorem el_tratado_que_exige_autorizacion_va_por_el_74_2 (t : TituloIII.Tratados.Tratado)
    (c : TituloIII.Tratados.Criterios) (h : t.politico = true) :
    t.RequiereAutorizacionPrevia c ∧ requiereSesionConjunta (.acuerdoEntreCamaras .tratados) = false ∧
      camaraQueInicia .tratados = .congreso :=
  ⟨Or.inl h, rfl, rfl⟩

/-- [CE 74.2] [CE 145.2] Los acuerdos de cooperación entre Comunidades necesitan siempre
autorización de las Cortes (`TituloVIII.Convenio.NecesitaAutorizacionDeLasCortes`), que se tramita
iniciando por el Senado y no en sesión conjunta. -/
theorem el_acuerdo_de_cooperacion_va_por_el_74_2 (previsto comunicado : Bool) :
    (TituloVIII.Convenio.mk .acuerdoDeCooperacion previsto comunicado).NecesitaAutorizacionDeLasCortes ∧
      requiereSesionConjunta (.acuerdoEntreCamaras .acuerdosDeCooperacion) = false ∧
        camaraQueInicia .acuerdosDeCooperacion = .senado :=
  ⟨TituloVIII.el_acuerdo_de_cooperacion_siempre_necesita_autorizacion previsto, rfl, rfl⟩

/-- [CE 74.2] [CE 158.2] El Fondo de Compensación conforme al art. 158.2 lo distribuyen las Cortes
Generales (`TituloVIII.FondoDeCompensacion.Conforme`); la distribución se decide por separado en cada
Cámara, iniciando por el Senado. -/
theorem el_fondo_de_compensacion_va_por_el_74_2 (f : TituloVIII.FondoDeCompensacion)
    (h : f.Conforme) :
    f.distribuidor = .cortesGenerales ∧
      requiereSesionConjunta (.acuerdoEntreCamaras .fondoDeCompensacion) = false ∧
        camaraQueInicia .fondoDeCompensacion = .senado :=
  ⟨TituloVIII.el_fondo_lo_distribuyen_las_cortes f h, rfl, rfl⟩

/-- [CE 74.1] [CE 57.3] [CE 57.4] [CE 59.2] [CE 59.3] Las competencias de las Cortes sobre la
sucesión y la Regencia son las que el Título II formaliza: proveer la sucesión extinguidas las líneas
(`TituloII.via`), prohibir con el Rey el matrimonio del llamado (`TituloII.ExcluidoPorMatrimonio`),
reconocer la inhabilitación del Rey (`TituloII.regentePorInhabilitacion`) y nombrar la Regencia
(`TituloII.RegenciaPorLasCortes.Conforme`); todas se ejercen en sesión conjunta. -/
theorem la_sucesion_y_la_regencia_de_las_cortes_van_en_sesion_conjunta :
    TituloII.via [] = .cortesGenerales ∧
      requiereSesionConjunta (.corona .sucesionEnLaCorona) = true ∧
      ¬ TituloII.ExcluidoPorMatrimonio ⟨true, false, true⟩ ∧
      TituloII.ExcluidoPorMatrimonio ⟨true, true, true⟩ ∧
      requiereSesionConjunta (.corona .prohibicionDeMatrimonio) = true ∧
      (∀ (h padre madre : Option TituloII.Persona) (l : List TituloII.Descendiente)
        (c : TituloII.Criterios),
        TituloII.regentePorInhabilitacion false h padre madre l c = none) ∧
      requiereSesionConjunta (.corona .inhabilitacionDelRey) = true ∧
      (∀ r : TituloII.RegenciaPorLasCortes, r.Conforme → r.nombradaPorLasCortes = true) ∧
      requiereSesionConjunta (.corona .nombramientoDeLaRegencia) = true :=
  ⟨by decide, rfl, by decide, by decide, rfl,
    fun h padre madre l c => TituloII.sin_las_cortes_no_hay_regencia h padre madre l c, rfl,
    fun _ h => h.2.1, rfl⟩

/-- [CE 74.1] [CE 61.1] [CE 61.2] [CE 63.3] El juramento ante las Cortes y la autorización de la
guerra y la paz son las del Título II: el Rey jura ante las Cortes (`TituloII.MomentoDelJuramento`) y
el art. 62 remite la guerra y la paz a la autorización previa de las Cortes (`TituloII.RequisitoDe`);
ambos van en sesión conjunta. -/
theorem el_juramento_y_la_guerra_van_en_sesion_conjunta :
    ¬ TituloII.MomentoDelJuramento .rey 40 false ∧ TituloII.MomentoDelJuramento .rey 40 true ∧
      requiereSesionConjunta (.corona .juramentoDelRey) = true ∧
      requiereSesionConjunta (.corona .juramentoDelPrincipeHeredero) = true ∧
      requiereSesionConjunta (.corona .juramentoDelRegente) = true ∧
      TituloII.RequisitoDe .declararLaGuerra = .previaAutorizacionDeLasCortes ∧
      TituloII.RequisitoDe .hacerLaPaz = .previaAutorizacionDeLasCortes ∧
      requiereSesionConjunta (.corona .declaracionDeGuerraYPaz) = true :=
  ⟨by decide, by decide, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- [CE 74.1] [CE 60.1] Nombrar tutor al Rey menor es de las Cortes Generales en defecto de tutor
testamentario y de progenitor viudo (`TituloII.tutor` con `porLasCortes`), y se decide en sesión
conjunta. -/
theorem el_tutor_de_las_cortes_va_en_sesion_conjunta :
    TituloII.tutor { porLasCortes := some TituloII.elAbuelo } = some TituloII.elAbuelo.persona ∧
      TituloII.tutor { testamentario := some TituloII.elAbuelo, porLasCortes := some TituloII.laMinistra } =
        some TituloII.elAbuelo.persona ∧
      requiereSesionConjunta (.corona .nombramientoDeTutor) = true := by
  decide

/-- [CE 74.2] Tramitación de una decisión de las del apartado 2 del art. 74. Hay dos votaciones
sucesivas de las Cámaras —el texto inicial y el que presenta la Comisión Mixta— y, si ninguna
prospera, una decisión final del Congreso. -/
structure TramiteAcuerdo where
  materia : MateriaDeAcuerdo := .tratados
  /-- Votación del texto en cada Cámara. -/
  votacion : VotacionDeAmbasCamaras :=
    ⟨{ miembros := 350, aFavor := 0, enContra := 0 },
     { miembros := 265, aFavor := 0, enContra := 0 }⟩
  /-- ¿Discreparon las Cámaras, de modo que hubo Comisión Mixta? -/
  huboComisionMixta : Bool := false
  /-- Diputados en la Comisión Mixta. -/
  diputadosEnLaComision : Nat := 0
  /-- Senadores en la Comisión Mixta. -/
  senadoresEnLaComision : Nat := 0
  /-- Votación, por ambas Cámaras, del texto que presenta la Comisión Mixta. -/
  votacionTextoComision : VotacionDeAmbasCamaras :=
    ⟨{ miembros := 350, aFavor := 0, enContra := 0 },
     { miembros := 265, aFavor := 0, enContra := 0 }⟩
  /-- Votación final del Congreso cuando el texto de la Comisión no se aprueba. -/
  decisionDelCongreso : Votacion := { miembros := 350, aFavor := 0, enContra := 0 }
  deriving Repr

/-- [CE 74.2] La Comisión Mixta se compone de igual número de Diputados y de Senadores. -/
def TramiteAcuerdo.ComisionParitaria (t : TramiteAcuerdo) : Prop :=
  t.diputadosEnLaComision = t.senadoresEnLaComision

instance (t : TramiteAcuerdo) : Decidable t.ComisionParitaria :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 74.2] Interpretación: la «mayoría de cada una de las Cámaras» es la mayoría simple de los
Reglamentos —más votos a favor que en contra, con las abstenciones indiferentes—, no la absoluta: los
Reglamentos solo fijan una mayoría especial para la decisión final del Congreso.

Caso: un tratado con 150 votos a favor, 140 en contra y 60 abstenciones en un Congreso de 350 sale
por mayoría simple; si se pidiera la mayoría absoluta (176) no pasaría.
Fuente: RC art. 79.1 y RS art. 93.1: los acuerdos se aprueban «por la mayoría simple de los miembros
presentes»; RC art. 158: solo la decisión final del Congreso es por mayoría absoluta; Sinopsis del
art. 74 (https://constitucion.congreso.es/detalle-articulo?numero=74) no fija otra mayoría. -/
def TramiteAcuerdo.Aprobado (t : TramiteAcuerdo) (c : Criterios := {}) : Prop :=
  mayoriaDeLosPresentes t.votacion.congreso c ∧ mayoriaDeLosPresentes t.votacion.senado c

/-- [CE 74.2] «La Comisión presentará un texto que será votado por ambas Cámaras»: ese segundo
texto tiene su propia votación en cada Cámara. -/
def TramiteAcuerdo.AprobadoPorLaComision (t : TramiteAcuerdo) (c : Criterios := {}) : Prop :=
  mayoriaDeLosPresentes t.votacionTextoComision.congreso c ∧
    mayoriaDeLosPresentes t.votacionTextoComision.senado c

/-- [CE 74.2] Si el texto no se aprueba «en la forma establecida» —ni el inicial ni el de la
Comisión Mixta—, decide el Congreso por mayoría absoluta. -/
def TramiteAcuerdo.DecideElCongreso (t : TramiteAcuerdo) (c : Criterios := {}) : Prop :=
  ¬ t.Aprobado c ∧ ¬ t.AprobadoPorLaComision c ∧ t.huboComisionMixta = true ∧
    t.ComisionParitaria ∧ Mayoria.absoluta.Alcanza t.decisionDelCongreso

instance (t : TramiteAcuerdo) (c : Criterios) : Decidable (t.Aprobado c) :=
  inferInstanceAs (Decidable (_ ∧ _))
instance (t : TramiteAcuerdo) (c : Criterios) : Decidable (t.AprobadoPorLaComision c) :=
  inferInstanceAs (Decidable (_ ∧ _))
instance (t : TramiteAcuerdo) (c : Criterios) : Decidable (t.DecideElCongreso c) := by
  unfold TramiteAcuerdo.DecideElCongreso; infer_instance

example : TramiteAcuerdo.Aprobado
    { votacion := ⟨{ miembros := 350, aFavor := 200, enContra := 150 },
                    { miembros := 265, aFavor := 140, enContra := 120 }⟩ } := by decide
example : ¬ TramiteAcuerdo.Aprobado
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 200 },
                    { miembros := 265, aFavor := 140, enContra := 120 }⟩ } := by decide

/-- Las dos Cámaras no se pusieron de acuerdo en el texto inicial, pero sí en el de la Comisión. -/
example : ¬ TramiteAcuerdo.Aprobado
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 200 },
                    { miembros := 265, aFavor := 120, enContra := 140 }⟩
      huboComisionMixta := true, diputadosEnLaComision := 7, senadoresEnLaComision := 7
      votacionTextoComision := ⟨{ miembros := 350, aFavor := 200, enContra := 150 },
                                { miembros := 265, aFavor := 140, enContra := 120 }⟩ } := by decide

example : TramiteAcuerdo.AprobadoPorLaComision
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 200 },
                    { miembros := 265, aFavor := 120, enContra := 140 }⟩
      huboComisionMixta := true, diputadosEnLaComision := 7, senadoresEnLaComision := 7
      votacionTextoComision := ⟨{ miembros := 350, aFavor := 200, enContra := 150 },
                                { miembros := 265, aFavor := 140, enContra := 120 }⟩ } := by decide

example : TramiteAcuerdo.DecideElCongreso
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 200 },
                    { miembros := 265, aFavor := 120, enContra := 140 }⟩,
      huboComisionMixta := true, diputadosEnLaComision := 7, senadoresEnLaComision := 7,
      votacionTextoComision := ⟨{ miembros := 350, aFavor := 150, enContra := 200 },
                                { miembros := 265, aFavor := 120, enContra := 140 }⟩,
      decisionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 } } := by decide
/-- Aprobado el texto inicial, no hay nada que decidir: el Congreso no puede imponerse. -/
example : ¬ TramiteAcuerdo.DecideElCongreso
    { votacion := ⟨{ miembros := 350, aFavor := 200, enContra := 150 },
                    { miembros := 265, aFavor := 140, enContra := 120 }⟩,
      huboComisionMixta := true, diputadosEnLaComision := 7, senadoresEnLaComision := 7,
      decisionDelCongreso := { miembros := 350, aFavor := 350, enContra := 0 } } := by decide
/-- Aprobado el texto de la Comisión Mixta, tampoco decide el Congreso. -/
example : ¬ TramiteAcuerdo.DecideElCongreso
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 200 },
                    { miembros := 265, aFavor := 120, enContra := 140 }⟩,
      huboComisionMixta := true, diputadosEnLaComision := 7, senadoresEnLaComision := 7,
      votacionTextoComision := ⟨{ miembros := 350, aFavor := 200, enContra := 150 },
                                { miembros := 265, aFavor := 140, enContra := 120 }⟩,
      decisionDelCongreso := { miembros := 350, aFavor := 350, enContra := 0 } } := by decide

/-- [CE 74.2] Con 150 votos a favor, 140 en contra y 60 abstenciones en un Congreso de 350, el
acuerdo sale por mayoría simple: las abstenciones no lo impiden. -/
example : TramiteAcuerdo.Aprobado
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 140, abstenciones := 60 },
                    { miembros := 265, aFavor := 140, enContra := 120 }⟩ } := by decide
/-- Con la lectura literal del art. 79.2, los mismos votos no alcanzan la mayoría de los presentes. -/
example : ¬ TramiteAcuerdo.Aprobado
    { votacion := ⟨{ miembros := 350, aFavor := 150, enContra := 140, abstenciones := 60 },
                    { miembros := 265, aFavor := 140, enContra := 120 }⟩ }
    { abstencionesCuentanEnContra := true } := by decide

/-- Sin mayoría absoluta del Congreso no hay decisión que resuelva la discrepancia, por amplia que
sea la mayoría simple. -/
theorem sin_absoluta_del_congreso_no_hay_decision (t : TramiteAcuerdo) (c : Criterios)
    (h : ¬ Mayoria.absoluta.Alcanza t.decisionDelCongreso) : ¬ t.DecideElCongreso c :=
  fun hd => h hd.2.2.2.2

/-- La Comisión Mixta no decide por sí sola: solo cuando ni su texto ni el inicial se aprueban
decide el Congreso por mayoría absoluta. -/
theorem la_comision_mixta_solo_propone (t : TramiteAcuerdo) (c : Criterios)
    (hd : t.DecideElCongreso c) : ¬ t.Aprobado c := hd.1

/-- [CE 74.2] Si el texto de la Comisión Mixta obtiene la mayoría de cada Cámara, está aprobado «en
la forma establecida» y el Congreso no decide, por mucho que la primera votación hubiera fallado. -/
theorem la_comision_aprobada_cierra_el_procedimiento (t : TramiteAcuerdo) (c : Criterios)
    (h : t.AprobadoPorLaComision c) : ¬ t.DecideElCongreso c := fun hd => hd.2.1 h

/-! ## Pleno y Comisiones (art. 75) -/

/-- [CE 75.1] Las Cámaras funcionan en Pleno y por Comisiones. -/
inductive Formacion where
  | pleno
  | comision
  deriving Repr, DecidableEq

/-- [CE 75.1] Las dos formas de funcionar de una Cámara. -/
def Formacion.todas : List Formacion := [.pleno, .comision]

/-- [CE 75.1] No hay una tercera forma de funcionar: Pleno o Comisión. -/
theorem solo_pleno_o_comision (f : Formacion) : f ∈ Formacion.todas := by
  cases f <;> decide

/-- [CE 75.2] [CE 75.3] Texto cuya aprobación se delega en una Comisión Legislativa Permanente.
Los Presupuestos y las leyes de bases no tienen constructor propio en `TipoNorma`; de ahí este
tipo local. -/
inductive TextoDelegable where
  /-- Proyecto o proposición de ley ordinaria. -/
  | leyOrdinaria
  /-- [CE 75.3] Reforma constitucional. -/
  | reformaConstitucional
  /-- [CE 75.3] Cuestión internacional. -/
  | cuestionInternacional
  /-- [CE 75.3] Ley orgánica. -/
  | leyOrganica
  /-- [CE 75.3] Ley de bases. -/
  | leyDeBases
  /-- [CE 75.3] Presupuestos Generales del Estado. -/
  | presupuestosGeneralesDelEstado
  deriving Repr, DecidableEq

/-- [CE 75.3] Quedan exceptuados de la delegación en comisión la reforma constitucional, las
cuestiones internacionales, las leyes orgánicas y de bases y los Presupuestos Generales del
Estado. -/
def exceptuadoDeDelegacion : TextoDelegable → Bool
  | .reformaConstitucional | .cuestionInternacional | .leyOrganica | .leyDeBases
  | .presupuestosGeneralesDelEstado => true
  | .leyOrdinaria => false

/-- [CE 75.2] Entre los textos que el art. 75.3 menciona, solo la ley ordinaria es delegable. -/
theorem solo_la_ley_ordinaria_es_delegable :
    exceptuadoDeDelegacion .leyOrdinaria = false := by decide

/-- [CE 75.2] [CE 75.3] Delegación de la aprobación de un texto en una Comisión Legislativa
Permanente, con la posibilidad de que el Pleno recabe el debate y la votación. -/
structure Delegacion where
  texto : TextoDelegable := .leyOrdinaria
  /-- ¿La comisión es legislativa y permanente? -/
  comisionLegislativaPermanente : Bool := true
  /-- ¿El Pleno ha recabado el debate y la votación? -/
  recabadoPorElPleno : Bool := false
  deriving Repr, DecidableEq

/-- [CE 75.2] [CE 75.3] La comisión puede aprobar el texto si es legislativa permanente, si el
Pleno no ha recabado el asunto y si la materia no está exceptuada. -/
def Delegacion.AprobablePorComision (d : Delegacion) : Prop :=
  d.comisionLegislativaPermanente = true ∧ d.recabadoPorElPleno = false ∧
    exceptuadoDeDelegacion d.texto = false

instance (d : Delegacion) : Decidable d.AprobablePorComision :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : Delegacion.AprobablePorComision { texto := .leyOrdinaria } := by decide
example : ¬ Delegacion.AprobablePorComision { texto := .leyOrganica } := by decide
example : ¬ Delegacion.AprobablePorComision
    { texto := .presupuestosGeneralesDelEstado } := by decide
example : ¬ Delegacion.AprobablePorComision
    { texto := .leyOrdinaria, recabadoPorElPleno := true } := by decide
example : ¬ Delegacion.AprobablePorComision
    { texto := .leyOrdinaria, comisionLegislativaPermanente := false } := by decide

/-- [CE 75.3] Los Presupuestos Generales del Estado no se aprueban en comisión. -/
theorem los_presupuestos_no_se_delegan :
    ¬ Delegacion.AprobablePorComision { texto := .presupuestosGeneralesDelEstado } := by decide

/-- [CE 75.3] Tampoco una reforma constitucional. -/
theorem la_reforma_constitucional_no_se_delega :
    ¬ Delegacion.AprobablePorComision { texto := .reformaConstitucional } := by decide

/-- [CE 75.2] El Pleno puede recabar en cualquier momento el debate y votación: recabar deja sin
efecto la delegación, sea cual sea la materia. -/
theorem el_pleno_puede_recabar (d : Delegacion) (h : d.recabadoPorElPleno = true) :
    ¬ d.AprobablePorComision := by
  simp [Delegacion.AprobablePorComision, h]

/-! ## Comisiones de investigación (art. 76) -/

/-- [CE 76.1] Órgano que nombra una comisión de investigación. -/
inductive Nombramiento where
  /-- [CE 76.1] El Congreso. -/
  | porElCongreso
  /-- [CE 76.1] El Senado. -/
  | porElSenado
  /-- [CE 76.1] Ambas Cámaras conjuntamente. -/
  | porAmbasCamaras
  deriving Repr, DecidableEq

/-- [CE 76.1] Comisión de investigación sobre un asunto de interés público. -/
structure ComisionInvestigacion where
  nombramiento : Nombramiento := .porElCongreso
  /-- Asunto objeto de la investigación (la Constitución no limita la materia). -/
  asunto : Nat := 0
  /-- ¿Es de interés público? -/
  interesPublico : Bool := true
  deriving Repr, DecidableEq

/-- [CE 76.1] Cualquiera de las Cámaras, o ambas conjuntamente, puede nombrar una comisión de
investigación sobre cualquier asunto de interés público. -/
def ComisionInvestigacion.Nombrable (c : ComisionInvestigacion) : Prop :=
  c.interesPublico = true

instance (c : ComisionInvestigacion) : Decidable c.Nombrable :=
  inferInstanceAs (Decidable (_ = true))

example : ComisionInvestigacion.Nombrable {} := by decide
example : ¬ ComisionInvestigacion.Nombrable { interesPublico := false } := by decide

/-- [CE 76.1] No hay límite material: cualquier asunto puede investigarse si es de interés
público, y cualquiera de las tres formas de nombramiento sirve. -/
theorem cualquier_asunto_puede_investigarse (n : Nombramiento) (asunto : Nat) :
    (⟨n, asunto, true⟩ : ComisionInvestigacion).Nombrable := by
  simp [ComisionInvestigacion.Nombrable]

/-- [CE 76.1] Efectos que pueden atribuirse a las conclusiones de una comisión de
investigación. -/
inductive Efecto where
  /-- Ser vinculantes para los Tribunales. -/
  | vincularATribunales
  /-- Afectar a las resoluciones judiciales. -/
  | afectarResolucionesJudiciales
  /-- Comunicar el resultado al Ministerio Fiscal. -/
  | comunicarAlMinisterioFiscal
  deriving Repr, DecidableEq

/-- [CE 76.1] Efectos que la Constitución prohíbe: las conclusiones no son vinculantes para los
Tribunales ni afectan a las resoluciones judiciales. Lo único que el apartado contempla como salida
es la comunicación al Ministerio Fiscal, que por eso no está entre los prohibidos; el texto no dice
que sea el único efecto posible (ni excluye los políticos o informativos, que no son jurídicos). -/
def efectoProhibido : Efecto → Prop
  | .vincularATribunales => True
  | .afectarResolucionesJudiciales => True
  | .comunicarAlMinisterioFiscal => False

instance : (e : Efecto) → Decidable (efectoProhibido e)
  | .vincularATribunales => isTrue trivial
  | .afectarResolucionesJudiciales => isTrue trivial
  | .comunicarAlMinisterioFiscal => isFalse (by simp [efectoProhibido])

theorem conclusiones_no_vinculan_a_los_tribunales : efectoProhibido .vincularATribunales := by decide

theorem conclusiones_no_afectan_a_las_resoluciones_judiciales :
    efectoProhibido .afectarResolucionesJudiciales := by decide

theorem el_resultado_puede_ir_al_fiscal : ¬ efectoProhibido .comunicarAlMinisterioFiscal := by decide

/-- [CE 76.1] ¿Puede la comisión atribuir el efecto `e` a sus conclusiones? No si es uno de los
que el apartado prohíbe. -/
def ComisionInvestigacion.PuedeAdoptar (_ : ComisionInvestigacion) (e : Efecto) : Prop :=
  ¬ efectoProhibido e

instance (c : ComisionInvestigacion) (e : Efecto) : Decidable (c.PuedeAdoptar e) :=
  inferInstanceAs (Decidable (¬ efectoProhibido e))

example : ComisionInvestigacion.PuedeAdoptar {} .comunicarAlMinisterioFiscal := by decide
example : ¬ ComisionInvestigacion.PuedeAdoptar {} .vincularATribunales := by decide
example : ¬ ComisionInvestigacion.PuedeAdoptar {} .afectarResolucionesJudiciales := by decide

/-- [CE 76.1] Ninguna conclusión de una comisión de investigación puede ser vinculante para los
Tribunales ni alterar lo resuelto por ellos: la prohibición no depende de cómo se haya nombrado la
comisión ni del asunto investigado. -/
theorem ninguna_conclusion_vincula_a_los_tribunales (c : ComisionInvestigacion) :
    ¬ c.PuedeAdoptar .vincularATribunales ∧
      ¬ c.PuedeAdoptar .afectarResolucionesJudiciales := by
  constructor <;> simp [ComisionInvestigacion.PuedeAdoptar, efectoProhibido]

/-- [CE 76.2] Citación a comparecer ante una Cámara. La ley regulará las sanciones por
incumplimiento: no se modelan, solo se deja constancia de que hay una ley que las prevé. -/
structure Citacion where
  /-- ¿La ha requerido una Cámara? -/
  requeridaPorUnaCamara : Bool := true
  /-- ¿La ley prevé sanción por no comparecer? (dato de la ley, no de la Constitución) -/
  sancionPrevistaPorLaLey : Bool := true
  deriving Repr, DecidableEq

/-- [CE 76.2] Es obligatorio comparecer a requerimiento de las Cámaras. -/
def Citacion.ObligatorioComparecer (c : Citacion) : Prop := c.requeridaPorUnaCamara = true

instance (c : Citacion) : Decidable c.ObligatorioComparecer :=
  inferInstanceAs (Decidable (_ = true))

example : Citacion.ObligatorioComparecer {} := by decide
example : ¬ Citacion.ObligatorioComparecer { requeridaPorUnaCamara := false } := by decide

/-- La obligación de comparecer no depende de que la ley haya tipificado una sanción: nace del
requerimiento de la Cámara. -/
theorem comparecer_no_depende_de_la_sancion (c : Citacion) (b : Bool) :
    ({ c with sancionPrevistaPorLaLey := b } : Citacion).ObligatorioComparecer ↔
      c.ObligatorioComparecer := by
  simp [Citacion.ObligatorioComparecer]

/-! ## Peticiones (art. 77) -/

/-- [CE 77.1] Petición dirigida a una Cámara. -/
structure Peticion where
  /-- ¿Es individual o colectiva? (ambas caben) -/
  individual : Bool := true
  /-- ¿Se presenta por escrito? -/
  porEscrito : Bool := false
  /-- ¿Se pretende presentar por manifestación ciudadana? -/
  porManifestacionCiudadana : Bool := false
  deriving Repr, DecidableEq

/-- [CE 77.1] Las peticiones se admiten siempre por escrito; queda prohibida la presentación
directa por manifestaciones ciudadanas. -/
def Peticion.Admisible (p : Peticion) : Prop :=
  p.porEscrito = true ∧ p.porManifestacionCiudadana = false

instance (p : Peticion) : Decidable p.Admisible := inferInstanceAs (Decidable (_ ∧ _))

example : Peticion.Admisible { porEscrito := true } := by decide
example : Peticion.Admisible { individual := false, porEscrito := true } := by decide
example : ¬ Peticion.Admisible { porEscrito := true, porManifestacionCiudadana := true } := by
  decide
example : ¬ Peticion.Admisible { porEscrito := false } := by decide

/-- [CE 77.1] Individuales y colectivas se admiten igual: lo que discrimina no es quién pide, sino
la forma. -/
theorem individuales_y_colectivas_igual_admitidas :
    Peticion.Admisible { individual := true, porEscrito := true } ∧
      Peticion.Admisible { individual := false, porEscrito := true } := by decide

/-- [CE 77.2] Tramitación de una petición recibida: remisión al Gobierno y explicación. -/
structure TramitacionPeticion where
  /-- ¿Se remite al Gobierno? -/
  remitidaAlGobierno : Bool := false
  /-- ¿La Cámara exige al Gobierno que se explique? -/
  seExigeExplicacion : Bool := false
  /-- ¿Se explica el Gobierno sobre el contenido? -/
  elGobiernoSeExplica : Bool := false
  deriving Repr, DecidableEq

/-- [CE 77.2] Interpretación: el texto hace nacer la obligación de explicarse «siempre que las
Cámaras lo exijan», sin decir sobre qué peticiones; se entiende que la exigencia recae sobre una
petición que la Cámara haya remitido al Gobierno, porque sin remisión no hay contenido sobre el que
explicarse. La remisión es además potestativa («pueden remitir»), no obligatoria.

Caso: el Congreso remite una petición al Gobierno y le exige que se explique, y el Gobierno calla:
no es conforme; si la Comisión archiva la petición sin remitirla, no hay obligación de explicarse.
Fuente: Sinopsis del art. 77 (https://constitucion.congreso.es/detalle-articulo?numero=77): las
Cámaras pueden remitir las peticiones al Gobierno y la obligación de explicarse surge cuando lo
exigen; RC art. 49.2.3.º y RS art. 193.1.3.º regulan esa remisión. -/
def TramitacionPeticion.Conforme (t : TramitacionPeticion) : Prop :=
  (t.remitidaAlGobierno = true ∧ t.seExigeExplicacion = true) → t.elGobiernoSeExplica = true

instance (t : TramitacionPeticion) : Decidable t.Conforme :=
  inferInstanceAs (Decidable (_ → _))

example : TramitacionPeticion.Conforme
    { remitidaAlGobierno := true, seExigeExplicacion := true, elGobiernoSeExplica := true } := by
  decide
example : ¬ TramitacionPeticion.Conforme
    { remitidaAlGobierno := true, seExigeExplicacion := true } := by decide
example : TramitacionPeticion.Conforme { remitidaAlGobierno := true } := by decide

/-- El Gobierno está obligado a explicarse (art. 77.2), no a hacer lo que la petición pida: negarse
a explicarse incumple la Constitución. -/
theorem el_gobierno_debe_explicarse (t : TramitacionPeticion) (hr : t.remitidaAlGobierno = true)
    (he : t.seExigeExplicacion = true) (hs : t.elGobiernoSeExplica = false) : ¬ t.Conforme := by
  simp [TramitacionPeticion.Conforme, hr, he, hs]

/-! ## La Diputación Permanente (art. 78) -/

/-- [CE 78.1] Diputación Permanente de cada Cámara: mínimo de veintiún miembros que representan a
los grupos parlamentarios en proporción a su importancia numérica. `repartoPorGrupos` es una lista
de pares (importancia numérica del grupo, puestos que se le asignan).

Interpretación: `miembros` cuenta exclusivamente a los representantes de los grupos parlamentarios y
deja fuera al Presidente de la Cámara, que preside por derecho propio.
Caso: una Diputación Permanente con 21 representantes de grupos más el Presidente aparte cumple el
mínimo; computar al Presidente dentro de los 21 dejaría solo 20 representantes de grupos y alteraría
la proporcionalidad.
Fuente: RC art. 56.1; RS art. 45.1; Sinopsis del art. 78
(https://constitucion.congreso.es/detalle-articulo?numero=78): en el Congreso y en el Senado el
número de miembros fijado no incluye al Presidente de la Cámara. -/
structure DiputacionPermanente where
  camara : Camara := .congreso
  miembros : Nat := 21
  repartoPorGrupos : List (Nat × Nat) := []
  deriving Repr

/-- [CE 78.2] Presidencia de una Diputación Permanente: corresponde al Presidente de la Cámara
respectiva, distinto del órgano Cámara en sí.

Interpretación: el modelo distingue al Presidente de la Cámara del órgano Cámara, tal como dice el
texto y confirman los Reglamentos.
Caso: la Diputación Permanente del Senado la preside el Presidente del Senado, no el Pleno ni el
Presidente del Congreso.
Fuente: CE 78.2; RC art. 56.1 («presidida por la Presidenta o el Presidente del Congreso»); RS art.
45.1 («presidida por el Presidente del Senado»); Sinopsis del art. 78 (los Presidentes «presiden
dicho órgano por derecho propio»). -/
inductive Presidencia where
  | presidenteDe (c : Camara)
  deriving Repr, DecidableEq

/-- [CE 78.2] La Diputación Permanente está presidida por el Presidente de la Cámara respectiva. -/
def presideLaDiputacion (c : Camara) : Presidencia := .presidenteDe c

/-- La Diputación Permanente del Senado no la preside el Presidente del Congreso ([CE 78.2]). -/
theorem el_presidente_del_congreso_no_preside_la_diputacion_del_senado :
    presideLaDiputacion .senado ≠ .presidenteDe .congreso := by decide

/-- [CE 78.1] La Diputación Permanente tiene al menos veintiún miembros y reparte sus puestos entre
los grupos en proporción a su importancia numérica: los puestos asignados han de ser exactamente los
de la Diputación, y su reparto ha de respetar la monotonía entre la importancia del grupo y los
puestos que recibe. Interpretación: la proporcionalidad se toma en ese sentido mínimo, sin imponer
la fórmula de reparto que fijen los Reglamentos.

Caso: con dos grupos de 100 y 50 Diputados y 21 puestos, un reparto de 14 y 7 es conforme y uno de 7
y 14 no.
Fuente: RC art. 56.1: «un mínimo de veintiún miembros, que representarán a los grupos parlamentarios
en proporción a su importancia numérica»; RC arts. 56.2 y 40.1: el número y el reparto entre grupos
los fija la Mesa, oída la Junta de Portavoces; Sinopsis del art. 78
(https://constitucion.congreso.es/detalle-articulo?numero=78). -/
def DiputacionPermanente.ComposicionValida (d : DiputacionPermanente) : Prop :=
  21 ≤ d.miembros ∧ (d.repartoPorGrupos.map (·.2)).sum = d.miembros ∧
    proporcional d.repartoPorGrupos = true

instance (d : DiputacionPermanente) : Decidable d.ComposicionValida := by
  unfold DiputacionPermanente.ComposicionValida; infer_instance

example : DiputacionPermanente.ComposicionValida
    { miembros := 21, repartoPorGrupos := [(100, 21)] } := by decide
example : ¬ DiputacionPermanente.ComposicionValida { miembros := 20 } := by decide
example : ¬ DiputacionPermanente.ComposicionValida
    { miembros := 30, repartoPorGrupos := [(100, 2), (50, 28)] } := by decide
example : DiputacionPermanente.ComposicionValida
    { miembros := 30, repartoPorGrupos := [(100, 20), (50, 10)] } := by decide
/-- Un reparto de puestos que no suma los miembros de la Diputación no es una composición: ni con
dos puestos para veintiún miembros ni con veinte. -/
example : ¬ DiputacionPermanente.ComposicionValida
    { miembros := 21, repartoPorGrupos := [(100, 1), (50, 1)] } := by decide
example : ¬ DiputacionPermanente.ComposicionValida
    { miembros := 21, repartoPorGrupos := [(100, 5), (50, 5)] } := by decide
/-- [CE 78.1] Dos grupos de la misma importancia no se separan en más de un puesto: veinte a uno y uno
a otro, con veintiún miembros, no es «en proporción a su importancia numérica». Es el caso del informe
adversarial, y pasa la monotonía que antes bastaba. -/
example : ¬ DiputacionPermanente.ComposicionValida
    { miembros := 21, repartoPorGrupos := [(100, 20), (100, 1)] } := by decide

/-- [CE 78.1] El mínimo de veintiún miembros es un suelo: por debajo no hay Diputación Permanente
válida, sea cual sea la composición de los grupos. -/
theorem la_diputacion_tiene_al_menos_veintiun_miembros (d : DiputacionPermanente)
    (h : d.miembros < 21) : ¬ d.ComposicionValida := by
  rintro ⟨h21, -⟩
  omega

/-- [CE 78.1] Los puestos que la Diputación reparte entre los grupos son todos los suyos: si el
reparto suma menos, hay puestos sin asignar y la composición no vale. -/
theorem el_reparto_agota_los_puestos (d : DiputacionPermanente) (h : d.ComposicionValida) :
    (d.repartoPorGrupos.map (·.2)).sum = d.miembros := h.2.1

/-- [CE 78.2] Motivos por los que la Diputación Permanente asume las facultades de la Cámara. -/
inductive MotivoSuplencia where
  /-- [CE 78.2] La Cámara ha sido disuelta. -/
  | camaraDisuelta
  /-- [CE 78.2] El mandato de la Cámara ha expirado. -/
  | mandatoExpirado
  deriving Repr, DecidableEq

/-- [CE 78.2] Funciones de la Diputación Permanente. -/
inductive FuncionDiputacion where
  /-- [CE 73.2] Pedir sesión extraordinaria fuera del período de sesiones. -/
  | pedirSesionExtraordinaria
  /-- [CE 78.2] Asumir las facultades de la Cámara disuelta o con mandato expirado, de acuerdo con
  los arts. 86 y 116 (corresponden a la Diputación Permanente del Congreso). Su regla se comprueba contra `TituloV.titularCompetencias` (art. 116.5) y
  `TituloIII.Leyes.DecretoLey` (art. 86.2) más abajo. -/
  | asumirFacultades (motivo : MotivoSuplencia)
  /-- [CE 78.2] Tramitar por la Diputación Permanente del Senado un decreto-ley ya convalidado como
  proyecto de ley por el procedimiento de urgencia, si el Congreso así lo acordó (art. 86.3; RS art.
  48.2.b). -/
  | tramitarDecretoLeyConvalidado (motivo : MotivoSuplencia)
  /-- [CE 78.2] Velar por los poderes de la Cámara cuando ésta no está reunida. -/
  | velarPorLosPoderes
  deriving Repr, DecidableEq

/-- [CE 78.2] Estado de la Cámara a efectos de la suplencia por la Diputación Permanente. -/
structure EstadoCamara where
  /-- Cámara a la que pertenece la Diputación Permanente. -/
  camara : Camara := .congreso
  disuelta : Bool := false
  mandatoExpirado : Bool := false
  /-- ¿Está reunida la Cámara? -/
  reunida : Bool := false
  /-- ¿Se encuentra fuera de período ordinario de sesiones? -/
  fueraDePeriodoDeSesiones : Bool := false
  deriving Repr, DecidableEq

/-- [CE 78.2] ¿Se da efectivamente en `e` el motivo de suplencia `m` invocado? -/
def MotivoSuplencia.CorrespondeA (m : MotivoSuplencia) (e : EstadoCamara) : Prop :=
  match m with
  | .camaraDisuelta => e.disuelta = true
  | .mandatoExpirado => e.mandatoExpirado = true

instance (m : MotivoSuplencia) (e : EstadoCamara) : Decidable (m.CorrespondeA e) := by
  cases m <;> simp only [MotivoSuplencia.CorrespondeA] <;> infer_instance

/-- [CE 78.2] La Diputación Permanente asume las facultades de la Cámara solo si ésta ha sido
disuelta o su mandato ha expirado. -/
def EstadoCamara.HabilitaSuplencia (e : EstadoCamara) : Prop :=
  e.disuelta = true ∨ e.mandatoExpirado = true

instance (e : EstadoCamara) : Decidable e.HabilitaSuplencia :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 78.2] ¿Puede la Diputación Permanente ejercer la función `f` en el estado `e`? Pedir
sesión extraordinaria solo fuera del período de sesiones; asumir las facultades de los arts. 86 y
116 solo la del Congreso cuando concurre el motivo invocado; tramitar un decreto-ley ya convalidado
solo la del Senado cuando concurre el motivo; velar por los poderes cuando la Cámara no está reunida.

Interpretación: la función del art. 73.2 no opera durante el período ordinario de sesiones, y las
facultades de convalidación de decretos-leyes (art. 86.2) y estados excepcionales (art. 116)
corresponden en exclusiva a la Diputación Permanente del Congreso; la del Senado solo puede tramitar
decretos-leyes ya convalidados si el Congreso acordó tramitarlos como proyectos de ley por el
procedimiento de urgencia.
Caso: en marzo, con la Cámara en período ordinario, la Diputación Permanente no puede pedir sesión
extraordinaria; en agosto, sí. La Diputación Permanente del Senado no puede convalidar un
decreto-ley ni autorizar el estado de excepción.
Fuente: RC arts. 57.1.º a) y b) y 57.2.º; RS art. 48.2.a) y b) (reforma de 12 de noviembre de 2025,
BOE-A-2025-23055); Sinopsis del art. 78. -/
def FuncionDiputacion.PuedeEjercerla (f : FuncionDiputacion) (e : EstadoCamara) : Prop :=
  match f with
  | .pedirSesionExtraordinaria => e.fueraDePeriodoDeSesiones = true
  | .asumirFacultades m => e.camara = .congreso ∧ m.CorrespondeA e
  | .tramitarDecretoLeyConvalidado m => e.camara = .senado ∧ m.CorrespondeA e
  | .velarPorLosPoderes => e.reunida = false

instance (f : FuncionDiputacion) (e : EstadoCamara) : Decidable (f.PuedeEjercerla e) := by
  cases f <;> simp only [FuncionDiputacion.PuedeEjercerla] <;> infer_instance

example : FuncionDiputacion.PuedeEjercerla (.asumirFacultades .camaraDisuelta) { disuelta := true } :=
  by decide
example : ¬ FuncionDiputacion.PuedeEjercerla (.asumirFacultades .camaraDisuelta)
    { camara := .senado, disuelta := true } := by decide
example : ¬ FuncionDiputacion.PuedeEjercerla (.asumirFacultades .camaraDisuelta)
    { mandatoExpirado := true } := by decide
example : FuncionDiputacion.PuedeEjercerla (.tramitarDecretoLeyConvalidado .camaraDisuelta)
    { camara := .senado, disuelta := true } := by decide
example : ¬ FuncionDiputacion.PuedeEjercerla (.asumirFacultades .mandatoExpirado) {} := by decide
example : FuncionDiputacion.PuedeEjercerla .velarPorLosPoderes {} := by decide
example : ¬ FuncionDiputacion.PuedeEjercerla .velarPorLosPoderes { reunida := true } := by decide
example : FuncionDiputacion.PuedeEjercerla .pedirSesionExtraordinaria
    { fueraDePeriodoDeSesiones := true } := by decide
example : ¬ FuncionDiputacion.PuedeEjercerla .pedirSesionExtraordinaria {} := by decide

/-- [CE 78.2] Con la Cámara en pleno funcionamiento (ni disuelta ni expirada), la Diputación
Permanente no puede asumir sus facultades. -/
theorem sin_disolver_o_expirar_no_hay_suplencia (e : EstadoCamara) (m : MotivoSuplencia)
    (hd : e.disuelta = false) (hm : e.mandatoExpirado = false) :
    ¬ FuncionDiputacion.PuedeEjercerla (.asumirFacultades m) e := by
  cases m <;> simp [FuncionDiputacion.PuedeEjercerla, MotivoSuplencia.CorrespondeA, hd, hm]

/-- [CE 78.2] La Diputación Permanente del Senado no puede asumir las facultades de los arts. 86.2
y 116, que corresponden en exclusiva al Congreso. -/
theorem el_senado_no_asume_facultades_del_86_y_116 (e : EstadoCamara) (m : MotivoSuplencia)
    (hs : e.camara = .senado) :
    ¬ FuncionDiputacion.PuedeEjercerla (.asumirFacultades m) e := by
  simp [FuncionDiputacion.PuedeEjercerla, hs]

/-- [CE 78.2] [CE 116.5] Cuando el art. 116.5 atribuye a la Diputación Permanente las competencias
del Congreso (`TituloV.titularCompetencias`), la Cámara está disuelta o con el mandato expirado: el
mismo requisito que este módulo exige a `asumirFacultades`. -/
theorem la_asuncion_del_116_5_habilita_la_suplencia (e : EstadoCamara) (s : Bool)
    (h : TituloV.titularCompetencias e.disuelta e.mandatoExpirado s = .diputacionPermanente) :
    e.HabilitaSuplencia := by
  unfold EstadoCamara.HabilitaSuplencia
  cases hd : e.disuelta <;> cases hm : e.mandatoExpirado <;> cases s <;>
    simp_all [TituloV.titularCompetencias]

/-- [CE 78.2] [CE 86.2] La convalidación de un decreto-ley por la Diputación Permanente del Congreso
no suple la convocatoria que el art. 86.2 exige al Congreso no reunido
(`TituloIII.Leyes.DecretoLey.SometidoAlCongreso`): sin Congreso reunido, el sometimiento depende de
que se le haya convocado al efecto. -/
theorem sin_congreso_reunido_el_sometimiento_es_la_convocatoria (d : TituloIII.Leyes.DecretoLey)
    (h : d.congresoReunido = false) :
    d.SometidoAlCongreso ↔ d.congresoConvocadoAlEfecto = true := by
  simp [TituloIII.Leyes.DecretoLey.SometidoAlCongreso, h]

/-- [CE 78.2] En período ordinario de sesiones la Diputación Permanente no puede pedir sesión
extraordinaria. -/
theorem en_periodo_ordinario_no_cabe_pedir_sesion_extraordinaria (e : EstadoCamara)
    (h : e.fueraDePeriodoDeSesiones = false) :
    ¬ FuncionDiputacion.PuedeEjercerla .pedirSesionExtraordinaria e := by
  simp [FuncionDiputacion.PuedeEjercerla, h]

/-- [CE 78.3] ¿Sigue la Diputación Permanente en funciones? Expirado el mandato o disuelta la
Cámara, sigue mientras no se hayan constituido las nuevas Cortes Generales.

Simplificación: se modela la continuidad del órgano hasta la constitución de las nuevas Cortes, pero
no la prórroga individual de la condición y prerrogativas de los parlamentarios que integran la
Diputación Permanente.
Caso: un Diputado miembro de la Diputación Permanente saliente conserva su condición y sus
prerrogativas parlamentarias tras la disolución hasta la constitución de las nuevas Cortes; el modelo
no representa ese estatuto individual.
Fuente: RC art. 22.3; RS art. 46; STC 76/1989. -/
def sigueEnFunciones (e : EstadoCamara) (nuevasCortesConstituidas : Bool) : Prop :=
  e.HabilitaSuplencia ∧ nuevasCortesConstituidas = false

instance (e : EstadoCamara) (b : Bool) : Decidable (sigueEnFunciones e b) := by
  unfold sigueEnFunciones; infer_instance

example : sigueEnFunciones { disuelta := true } false := by decide
example : sigueEnFunciones { mandatoExpirado := true } false := by decide
example : ¬ sigueEnFunciones { disuelta := true } true := by decide
example : ¬ sigueEnFunciones {} false := by decide

/-- [CE 78.3] Expirado el mandato o disuelta la Cámara, la Diputación Permanente sigue hasta la
constitución de las nuevas Cortes Generales: no hay vacío entre Cortes. -/
theorem no_hay_vacio_entre_cortes (e : EstadoCamara) (h : e.HabilitaSuplencia) :
    sigueEnFunciones e false := ⟨h, rfl⟩

/-- La Diputación Permanente cesa en el mismo momento en que se constituyen las nuevas Cortes
Generales. -/
theorem la_diputacion_cesa_con_las_nuevas_cortes (e : EstadoCamara) :
    ¬ sigueEnFunciones e true := by
  simp [sigueEnFunciones]

/-- Con la Cámara en pleno funcionamiento la Diputación Permanente existe en latencia, pero no está
en el régimen de continuidad en funciones del art. 78.3, aunque las nuevas Cortes no estén
constituidas. -/
theorem con_la_camara_en_funciones_la_diputacion_no_esta_en_funciones :
    ¬ sigueEnFunciones {} false := by decide

/-- [CE 78.4] Reunida la Cámara, la Diputación Permanente da cuenta de los asuntos tratados y de
sus decisiones. -/
structure InformeDiputacion where
  camaraReunida : Bool := true
  /-- ¿Hubo asuntos tratados o decisiones adoptadas por la Diputación Permanente? -/
  hayAsuntosTratados : Bool := true
  /-- ¿Ha dado cuenta de los asuntos y decisiones? -/
  daCuenta : Bool := false
  deriving Repr, DecidableEq

/-- [CE 78.4] Reunida la Cámara, la Diputación Permanente ha de dar cuenta si hubo asuntos tratados
o decisiones adoptadas.

Interpretación: se sigue la lectura literal del art. 78.4 («reunida la Cámara») acotada a que haya
asuntos tratados; el RC art. 59 la circunscribe además a la constitución tras elecciones generales,
mientras que la práctica del Senado incluye la lectura del informe en la Junta Preparatoria.
Caso: una Cámara reunida en marzo tras un receso sin asuntos tratados por la Diputación Permanente no
exige informe; si la Diputación adoptó decisiones durante el receso o la disolución, sí ha de dar
cuenta.
Fuente: CE 78.4; RC art. 59; Sinopsis del art. 78
(https://constitucion.congreso.es/detalle-articulo?numero=78). -/
def InformeDiputacion.Conforme (i : InformeDiputacion) : Prop :=
  i.camaraReunida = true → i.hayAsuntosTratados = true → i.daCuenta = true

instance (i : InformeDiputacion) : Decidable i.Conforme :=
  inferInstanceAs (Decidable (_ → _ → _))

example : InformeDiputacion.Conforme { camaraReunida := true, daCuenta := true } := by decide
example : ¬ InformeDiputacion.Conforme { camaraReunida := true } := by decide
example : InformeDiputacion.Conforme { camaraReunida := true, hayAsuntosTratados := false } := by
  decide
example : InformeDiputacion.Conforme { camaraReunida := false } := by decide

/-- [CE 78.4] La Cámara reunida sin informe de la Diputación Permanente cuando hubo asuntos tratados
incumple el art. 78.4. -/
theorem la_camara_reunida_exige_informe (i : InformeDiputacion) (hr : i.camaraReunida = true)
    (ha : i.hayAsuntosTratados = true) (hd : i.daCuenta = false) : ¬ i.Conforme := by
  simp [InformeDiputacion.Conforme, hr, ha, hd]

/-! ## Quórum y mayorías (art. 79)

`mayoriaDeLosPresentes` está declarado arriba, junto a `Criterios`, porque el art. 74.2 lo usa para no tener dos definiciones de la mayoría de los presentes. -/

example : Votacion.ConQuorum { miembros := 350, aFavor := 176, enContra := 0 } := by decide
example : ¬ Votacion.ConQuorum { miembros := 350, aFavor := 175, enContra := 0 } := by decide
/-- Una votación en la que «están presentes» más miembros de los que tiene la Cámara no da
quórum, aunque los votos a favor sean muchos. -/
example : ¬ Votacion.ConQuorum { miembros := 350, aFavor := 351, enContra := 0 } := by decide
example : mayoriaDeLosPresentes { miembros := 350, aFavor := 176, enContra := 0 } := by decide
/-- Con la lectura por defecto, 90 síes y ninguna negativa son mayoría aunque haya 100
abstenciones: las abstenciones son indiferentes. -/
example : mayoriaDeLosPresentes
    { miembros := 350, aFavor := 90, enContra := 0, abstenciones := 100 } := by decide
/-- Con la lectura literal, los mismos 90 síes no alcanzan la mayoría de los presentes: las
abstenciones cuentan para el total. -/
example : ¬ mayoriaDeLosPresentes
    { miembros := 350, aFavor := 90, enContra := 0, abstenciones := 100 }
    { abstencionesCuentanEnContra := true } := by decide

/-- [CE 79.2] En una votación sin abstenciones las dos lecturas coinciden: más de la mitad de los
presentes es exactamente más votos a favor que en contra. La coherencia no hace falta suponerla, porque
las dos lecturas la exigen. -/
theorem las_lecturas_solo_difieren_con_abstenciones (v : Votacion) (c : Criterios)
    (h : v.abstenciones = 0) :
    mayoriaDeLosPresentes v c ↔ Mayoria.simple.Alcanza v := by
  cases c with
  | mk b _ =>
    cases b
    · simp [mayoriaDeLosPresentes, Mayoria.deLosPresentes]
    · simp only [mayoriaDeLosPresentes, Mayoria.deLosPresentes, Votacion.presentes,
        Mayoria.Alcanza, h, Nat.add_zero]
      constructor
      · intro h2; exact ⟨h2.1, by omega⟩
      · intro h2; exact ⟨h2.1, by omega⟩

/-- Más de la mitad de los miembros de la Cámara implica quórum: quien tiene mayoría absoluta en
una votación coherente siempre puede adoptar acuerdos. -/
theorem la_mayoria_absoluta_siempre_da_quorum (v : Votacion) (hc : v.Coherente)
    (h : Mayoria.absoluta.Alcanza v) : v.ConQuorum := by
  simp only [Mayoria.Alcanza, Votacion.ConQuorum, Votacion.presentes, Votacion.Coherente] at *
  omega

/-- [CE 79.1] Con 350 Diputados, el quórum exige al menos 176 presentes: 175 no bastan. -/
theorem quorum_de_350_exige_176 (v : Votacion) (hm : v.miembros = 350)
    (hp : Votacion.presentes v ≤ 175) : ¬ v.ConQuorum := by
  simp only [Votacion.ConQuorum, Votacion.Coherente, Votacion.presentes] at *
  omega

/-- [CE 79.1] [CE 79.2] Acuerdo de una Cámara. `mayoriaEspecial` recoge las mayorías especiales
que establezcan la Constitución o las leyes orgánicas y las que para la elección de personas
establezcan los Reglamentos. -/
structure Acuerdo where
  camara : Camara := .congreso
  /-- ¿Está la Cámara reunida reglamentariamente? -/
  reunidaReglamentariamente : Bool := true
  votacion : Votacion := { miembros := 350, aFavor := 0, enContra := 0 }
  /-- Ausentes con autorización expresa de la Mesa para participar en la votación: se computan como
  presentes para el quórum (RC art. 79.3 y RS art. 93.3). -/
  autorizadosPorLaMesa : Nat := 0
  /-- Mayoría especial aplicable; `none` si rige la regla general del art. 79.2. -/
  mayoriaEspecial : Option Mayoria := none
  deriving Repr

/-- [CE 79.2] Mayoría exigible: la especial si existe y, si no, la de los miembros presentes. -/
def alcanzaMayoria (m : Option Mayoria) (v : Votacion) (c : Criterios := {}) : Prop :=
  match m with
  | none => mayoriaDeLosPresentes v c
  | some mayoria => mayoria.Alcanza v

instance (m : Option Mayoria) (v : Votacion) (c : Criterios) : Decidable (alcanzaMayoria m v c) :=
  by
  cases m with
  | none => exact inferInstanceAs (Decidable (mayoriaDeLosPresentes v c))
  | some mayoria => exact inferInstanceAs (Decidable (mayoria.Alcanza v))

/-- [CE 79.1] [CE 79.2] Un acuerdo es válido si la Cámara está reunida reglamentariamente, hay
quórum y se alcanza la mayoría exigida.

El quórum cuenta a los presentes y, además, a los ausentes autorizados por la Mesa
(`autorizadosPorLaMesa`), pero nunca por más miembros de los que tiene la Cámara: una autorización
no crea escaños.
Caso: con 350 Diputados y 175 presentes, un autorizado por la Mesa da quórum y el acuerdo es válido,
y sin él no lo es; con 350 presentes y un autorizado no hay acuerdo, porque sumarían 351 sobre 350
escaños.
Fuente: RC art. 79.3 y RS art. 93.3: se computa como presente al miembro que, pese a estar ausente,
ha recibido autorización expresa de la Mesa; CE 79.1 exige «la asistencia de la mayoría de sus
miembros», que no puede superar a los miembros que la Cámara tiene. -/
def Acuerdo.Valido (a : Acuerdo) (c : Criterios := {}) : Prop :=
  a.reunidaReglamentariamente = true ∧
    Votacion.ConQuorumConAutorizados a.votacion a.autorizadosPorLaMesa ∧
      alcanzaMayoria a.mayoriaEspecial a.votacion c

instance (a : Acuerdo) (c : Criterios) : Decidable (a.Valido c) := by
  unfold Acuerdo.Valido; infer_instance

example : Acuerdo.Valido { votacion := { miembros := 350, aFavor := 176, enContra := 0 } } := by
  decide
example : ¬ Acuerdo.Valido { votacion := { miembros := 350, aFavor := 175, enContra := 0 } } := by
  decide
/-- [CE 79.3] Con 350 Diputados y 175 presentes, un ausente autorizado por la Mesa da el quórum que
los presentes solos no daban. -/
example : Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 175, enContra := 0 }, autorizadosPorLaMesa := 1 } := by
  decide
/-- Sin el autorizado, los mismos 175 presentes no bastan para el acuerdo. -/
example : ¬ Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 175, enContra := 0 }, autorizadosPorLaMesa := 0 } := by
  decide
/-- [CE 79.3] La autorización no crea escaños: 350 presentes y un autorizado serían 351 sobre 350 y
el acuerdo no vale. -/
example : ¬ Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 350, enContra := 0 }, autorizadosPorLaMesa := 1 } := by
  decide
example : ¬ Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 350, enContra := 0 },
      reunidaReglamentariamente := false } := by decide
example : Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 210, enContra := 140 },
      mayoriaEspecial := some Mayoria.tresQuintos } := by decide
example : ¬ Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 209, enContra := 141 },
      mayoriaEspecial := some Mayoria.tresQuintos } := by decide
/-- La lectura elegida cambia el resultado del acuerdo ordinario cuando hay abstenciones: 90 síes,
0 noes y 100 abstenciones valen con la lectura de los Reglamentos y no con la letra del texto. -/
example : Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 90, enContra := 0, abstenciones := 100 } } := by
  decide
example : ¬ Acuerdo.Valido
    { votacion := { miembros := 350, aFavor := 90, enContra := 0, abstenciones := 100 } }
    { abstencionesCuentanEnContra := true } := by decide

/-- [CE 79.1] Sin quórum no hay acuerdo posible, ni siquiera con todos los presentes a favor, y la
autorización de la Mesa no lo suple si tampoco basta con ella. -/
theorem sin_quorum_no_hay_acuerdo (a : Acuerdo) (c : Criterios)
    (h : ¬ Votacion.ConQuorumConAutorizados a.votacion a.autorizadosPorLaMesa) : ¬ a.Valido c := by
  rintro ⟨-, hq, -⟩
  exact h hq

/-- [CE 79.1] Sin convocatoria reglamentaria tampoco: la Cámara ha de estar reunida
reglamentariamente. -/
theorem sin_reunion_reglamentaria_no_hay_acuerdo (a : Acuerdo) (c : Criterios)
    (h : a.reunidaReglamentariamente = false) : ¬ a.Valido c := by
  rintro ⟨hr, -, -⟩
  rw [h] at hr
  exact Bool.noConfusion hr

/-- [CE 79.2] Una mayoría especial exigida por la Constitución o por una ley orgánica nunca se
sustituye por la mayoría de los presentes: el art. 79.2 se aplica «sin perjuicio» de aquéllas. -/
theorem la_mayoria_especial_no_se_sustituye (a : Acuerdo) (c : Criterios) (m : Mayoria)
    (he : a.mayoriaEspecial = some m) (h : ¬ m.Alcanza a.votacion) : ¬ a.Valido c := by
  rintro ⟨-, -, hmay⟩
  rw [he] at hmay
  exact h hmay

/-- [CE 79.2] La regla general no basta para las mayorías cualificadas: con 350 miembros y 176
presentes, 89 votos a favor y 87 en contra bastan para el acuerdo ordinario, pero no para la
mayoría absoluta ni para los tres quintos. -/
theorem mayoria_de_presentes_no_es_mayoria_absoluta (c : Criterios) :
    Votacion.ConQuorum { miembros := 350, aFavor := 89, enContra := 87 } ∧
      mayoriaDeLosPresentes { miembros := 350, aFavor := 89, enContra := 87 } c ∧
      ¬ Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 89, enContra := 87 } ∧
      ¬ Mayoria.tresQuintos.Alcanza { miembros := 350, aFavor := 89, enContra := 87 } := by
  cases c with
  | mk b f => cases b <;> cases f <;> decide

/-- [CE 79.3] Voto emitido: quién es el titular del voto y quién lo emite.

Interpretación: el precepto declara personal e indelegable el voto y no regula el modo de emitirlo,
de modo que el modelo separa al titular —el miembro a quien corresponde— del emisor —quien lo
expresa materialmente— y solo tiene por válido el voto que emite su titular. La presencialidad es
regla y el voto telemático, excepción de uso restrictivo que ha de configurarse lo más cerca posible
del voto presencial; junto a ella, la doctrina constitucional contempla supuestos excepcionales en
que el voto se emite sin presencia física, incluso expresando otro diputado el voto que el titular
había manifestado previamente de forma fehaciente. Esos cauces no se modelan aquí porque su
habilitación y sus requisitos los fija la Mesa caso por caso: el modelo recoge la regla general de
la que son excepción.
Caso: el diputado 7 emite su propio voto y el diputado 8 emite el del 7; el primero vale y el
segundo no, aunque los dos se cuenten en la misma sesión.
Fuente: CE 79.3 («El voto de los Diputados y Senadores es personal e indelegable»); SSTC 19/2019,
de 12 de febrero, FJ 4 (la presencialidad es un elemento esencial de los debates y votaciones y el
voto telemático es una excepción que ha de usarse de forma restrictiva, ajustándose lo más posible
al voto presencial), 65/2022, de 31 de mayo, y 86/2024, de 3 de junio, que enjuician la habilitación
del voto telemático en supuestos excepcionales. -/
structure VotoEmitido where
  /-- Miembro al que corresponde el voto. -/
  titular : Nat := 0
  /-- Miembro que lo emite materialmente. -/
  emisor : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 79.3] El voto es personal e indelegable: solo es válido el emitido por su titular. -/
def VotoEmitido.Valido (v : VotoEmitido) : Prop := v.emisor = v.titular

instance (v : VotoEmitido) : Decidable v.Valido := inferInstanceAs (Decidable (_ = _))

example : VotoEmitido.Valido { titular := 7, emisor := 7 } := by decide
example : ¬ VotoEmitido.Valido { titular := 7, emisor := 8 } := by decide

/-- [CE 79.3] No existe el voto por delegación: fuera de los cauces excepcionales que habilite la
Mesa, emitido por otra persona, el voto no vale. -/
theorem voto_delegado_no_vale (v : VotoEmitido) (h : v.emisor ≠ v.titular) : ¬ v.Valido := h

/-! ## Publicidad de las sesiones (art. 80) -/

/-- [CE 80] Sesión plenaria de una Cámara. -/
structure SesionPlenaria where
  /-- ¿Es pública? -/
  publica : Bool := true
  /-- Votación del acuerdo de que la sesión no sea pública. -/
  acuerdoDeSesionSecreta : Votacion := { miembros := 350, aFavor := 0, enContra := 0 }
  /-- ¿El Reglamento prevé que la sesión sea secreta? -/
  previstoEnElReglamento : Bool := false
  deriving Repr

/-- [CE 80] Las sesiones plenarias son públicas, salvo acuerdo en contrario de la Cámara adoptado
por mayoría absoluta o con arreglo al Reglamento. -/
def SesionPlenaria.Conforme (s : SesionPlenaria) : Prop :=
  s.publica = true ∨ Mayoria.absoluta.Alcanza s.acuerdoDeSesionSecreta ∨
    s.previstoEnElReglamento = true

instance (s : SesionPlenaria) : Decidable s.Conforme :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : SesionPlenaria.Conforme {} := by decide
example : SesionPlenaria.Conforme
    { publica := false,
      acuerdoDeSesionSecreta := { miembros := 350, aFavor := 176, enContra := 170 } } := by
  decide
example : SesionPlenaria.Conforme { publica := false, previstoEnElReglamento := true } := by decide
example : ¬ SesionPlenaria.Conforme
    { publica := false,
      acuerdoDeSesionSecreta := { miembros := 350, aFavor := 175, enContra := 170 } } := by
  decide

/-- [CE 80] La sesión secreta exige mayoría absoluta a favor del acuerdo de secreto (o previsión
del Reglamento): una mayoría simple no basta para cerrar la sesión al público. -/
theorem sesion_secreta_exige_absoluta (s : SesionPlenaria) (hp : s.publica = false)
    (hr : s.previstoEnElReglamento = false)
    (ha : ¬ Mayoria.absoluta.Alcanza s.acuerdoDeSesionSecreta) : ¬ s.Conforme := by
  simp [SesionPlenaria.Conforme, hp, hr, ha]

/-! ## Propuestas para el núcleo

Atendidas:
* `Votacion.presentes`, `Votacion.ConQuorum` y `Mayoria.deLosPresentes` (arts. 79.1 y 79.2) viven en
  `Nucleo/Quorum.lean`, con la bifurcación del art. 79.2 como parámetro.
* `Sufragio` (arts. 68.1 y 69.2) vive en `Nucleo/Sufragio.lean`.
* `DiasPorAnio` (arts. 68.4 y 69.6) vive en `Nucleo/Tiempo.lean`.

Pendientes:
* `proporcional` (arts. 68.2, 68.3, 69.5 y 78.1) es la condición mínima de representación
  proporcional sobre listas de pares (apoyo, puestos) y tiene cuatro versiones en este módulo; subirlo
  al núcleo no comparte nada mientras ningún otro título reparta escaños.
* `Mes` y `enPeriodoOrdinario` (art. 73.1) son el calendario de sesiones y ningún otro título lo usa.
* `MandatoCamara` y `aniosDeMandato` (arts. 68.4 y 69.6): el Título IV menciona el mandato solo al
  hablar de la disolución del art. 99.5 y no lo modela con este tipo.
-/
end LeyEspanola.CE.TituloIII.Camaras
