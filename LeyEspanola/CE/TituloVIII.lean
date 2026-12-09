import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Listas
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura

/-!
# Título VIII. De la Organización Territorial del Estado (arts. 137-158)

Se formaliza:
* la planta territorial (municipio, provincia, Comunidad), la autonomía de las tres ([CE 137]) y la
  prohibición de privilegios entre Estatutos ([CE 138.2]);
* la igualdad de derechos y obligaciones en todo el territorio y la prohibición de obstaculizar la
  libre circulación ([CE 139.1], [CE 139.2]);
* el gobierno municipal y la elección de Concejales y Alcaldes ([CE 140]);
* la provincia, la alteración de sus límites por ley orgánica y la administración insular
  ([CE 141.1], [CE 141.2], [CE 141.3], [CE 141.4]);
* la composición de las Haciendas locales ([CE 142]);
* las condiciones de acceso a la autonomía ([CE 143.1]), la iniciativa de las Diputaciones y de los
  municipios con sus umbrales, su plazo y su espera de cinco años ([CE 143.2], [CE 143.3]);
* los tres supuestos de intervención de las Cortes por ley orgánica ([CE 144]);
* la prohibición de federaciones y el régimen de convenios y acuerdos de cooperación ([CE 145.1],
  [CE 145.2]);
* la asamblea que elabora el proyecto de Estatuto y su elevación a las Cortes ([CE 146]);
* el Estatuto como norma institucional básica, su contenido mínimo y su reforma ([CE 147.1],
  [CE 147.2], [CE 147.3]);
* las materias de los arts. 148.1 y 149.1 como tipos enumerados, el alcance con que el art. 149.1
  atribuye cada una al Estado y el reparto por funciones entre el Estado y la Comunidad, la
  ampliación de competencias a los cinco años ([CE 148.1], [CE 148.2]) y la regla del art. 149.3
  con la cláusula residual, la prevalencia y la supletoriedad del Derecho estatal ([CE 149.1],
  [CE 149.3]);
* las leyes marco, de transferencia y de armonización ([CE 150.1], [CE 150.2], [CE 150.3]);
* la vía reforzada de acceso ([CE 151.1], [CE 151.2], [CE 151.3]);
* la organización institucional de las Comunidades y la reforma de sus Estatutos ([CE 152.1],
  [CE 152.2], [CE 152.3]);
* el control de las Comunidades ([CE 153]), el Delegado del Gobierno ([CE 154]) y la coacción
  estatal ([CE 155.1], [CE 155.2]);
* la Hacienda autonómica: principios, colaboración tributaria, recursos, límites, asignación
  presupuestaria y Fondo de Compensación ([CE 156.1], [CE 156.2], [CE 157.1], [CE 157.2],
  [CE 157.3], [CE 158.1], [CE 158.2]).

No formalizado:
- [CE 138.1] no formalizado en parte: se formaliza que la garantía de la solidaridad y del equilibrio
  económico entre las partes del territorio corresponde al Estado; quedan fuera el criterio de lo
  «adecuado y justo», la medida de la atención al hecho insular y el procedimiento, que fija la ley de
  desarrollo (LOFCA art. 16.4.e), con el hecho insular entre los criterios de reparto, y Ley 22/2001,
  arts. 4 y 5).
- [CE 140] no formalizado en parte: quedan fuera la garantía de la autonomía municipal, la
  personalidad jurídica plena del municipio, el carácter «universal, igual, libre, directo y
  secreto» del sufragio y el régimen de concejo abierto, que el precepto remite a la ley.
- [CE 141.1] no formalizado en parte: la personalidad jurídica propia de la provincia y su
  determinación por agrupación de municipios limítrofes, que remite a una ley orgánica.
- [CE 142] no formalizado en parte: «los medios suficientes» para el desempeño de las funciones que
  la ley atribuye a las Corporaciones es un mandato sin cifra ni órgano de control que lo haga
  comprobable; solo se formaliza la composición de los ingresos.
- [CE 149.2] no formalizado: declara el servicio de la cultura deber y atribución esencial del
  Estado y manda facilitar la comunicación cultural «de acuerdo con» las Comunidades, sin competencia, órgano ni procedimiento que comprobar; modelarlo exigiría decidir si la cultura es competencia concurrente (Fricción del art. 148.1.17.ª) y esa decisión sin fuente verificable no se toma aquí.
- [CE 152.1] no formalizado en parte: quedan fuera la participación de la Comunidad en la
  organización de las demarcaciones judiciales, la remisión a la ley orgánica del poder judicial,
  el «sin perjuicio» de la jurisdicción del Tribunal Supremo y el del art. 123.

Simplificaciones:
* El art. 149.1 se modela con el alcance que cada letra da al Estado (`Alcance149`) y el reparto se
  hace por funciones (legislación, bases, desarrollo, ejecución). Las letras que en el texto mezclan
  una competencia estatal plena con bases o con legislación completa (11.ª, 12.ª, 13.ª, 16.ª, 17.ª,
  18.ª, 28.ª y 30.ª) se parten en sub-materias, una por función, en vez de asignarles un alcance
  único; y las que solo reservan al Estado una función ejecutiva concreta (la determinación de la hora
  oficial en la 12.ª y la autorización de la convocatoria de consultas populares en la 32.ª) tienen un
  alcance propio, `soloFuncionEjecutivaEstatal`, que deja la legislación a la Comunidad que la asuma. Lo
  que el Estatuto asuma dentro de ese alcance no se decide aquí: los campos `asumida` son datos.
  Caso: la 11.ª no es toda de bases: el sistema monetario es del Estado entero y solo las bases de la
  ordenación de crédito, banca y seguros dejan desarrollo a la Comunidad; con una sola materia de
  bases, la Comunidad podría normar sobre la convertibilidad de divisas. Y la 32.ª no da al Estado la
  legislación sobre consultas populares, solo la autorización de cada convocatoria.
  Fuente: texto del art. 149.1; Sinopsis del art. 149
  (https://constitucion.congreso.es/detalle-articulo?numero=149): las materias que «únicamente
  mencionan la materia» son exclusivas totales, las que mezclan bases con una función ejecutiva
  específica son «divisiones funcionales de carácter parcial» y «en otros el Estado se reserva
  solamente funciones ejecutivas concretas: así ocurre en la autorización de consultas populares (p.
  ej., ap. 32) y en la determinación de la hora oficial (p. ej., ap. 12)».
* Las letras que dan al Estado la legislación completa y dejan a las Comunidades su ejecución o su
  gestión tienen el alcance `legislacionEstatalEjecucionAutonomica`: la 7.ª («sin perjuicio de su
  ejecución por los órganos de las Comunidades Autónomas»), la 9.ª y la 12.ª (doctrina del Tribunal
  sobre propiedad intelectual y metrología) y la segunda parte de la 28.ª («sin perjuicio de su gestión
  por parte de las Comunidades Autónomas»). El modelo reserva al Estado la legislación y da la
  ejecución a la Comunidad que la asuma: la competencia exclusiva del encabezamiento del art. 149.1 no
  borra esa salvedad.
  Caso: el Registro de la Propiedad Intelectual y la verificación metrológica los lleva la Comunidad
  que ha asumido la ejecución; la ley sobre propiedad intelectual y la que fija las unidades legales,
  solo el Estado.
  Fuente: STC 196/1997, que atribuye al Estado la potestad legislativa sobre propiedad intelectual,
  «potestad que ha de ser entendida en sentido material», y deja la ejecución a la Comunidad; SSTC
  100/1991, 236/1991 y 103/1999, FJ 6: en pesas y medidas se atribuyen al Estado «las facultades
  normativas en su integridad» y a la Comunidad «la ejecución de la legislación estatal»; STC 17/1991:
  el art. 149.1.28.ª reserva al Estado la defensa del patrimonio cultural «contra la exportación y la
  expoliación» y los museos, bibliotecas y archivos de titularidad estatal, «sin perjuicio de su
  gestión» por las Comunidades.
* Las mayorías sobre censos y municipios se cuentan con números naturales, como en `Nucleo`.
  Caso: 10 municipios interesados: 7 cumplen las dos terceras partes (21 ≥ 20) y 6 no (18 < 20); con
  división entera (2·10/3 = 6) se daría por bueno el 6.
  Fuente: CE 143.2 («las dos terceras partes de los municipios cuya población represente, al menos, la
  mayoría del censo electoral»); `Mayoria.Alcanza` usa multiplicación cruzada.
* Los plazos en meses (seis meses del art. 143.2, dos meses del art. 151.2.2.º) se comparan con
  `DentroDeDias` recibiendo la conversión a días como parámetro: su duración depende del calendario
  y el texto no la fija. Se adopta el cómputo de fecha a fecha del art. 30.4 de la Ley 39/2015, que
  rige los plazos de las Entidades locales —empieza el día siguiente al acuerdo y concluye el mismo
  día del mes de vencimiento—, con el art. 5.1 CC como regla común, y esa lectura es la que da la
  cifra en días de los casos.
  Caso: primer acuerdo el 15 de enero: el plazo de seis meses vence el 15 de julio (181 días) contado
  de fecha a fecha y a los 180 días contado como seis meses de treinta.
  Fuente: Sinopsis del art. 143 (https://constitucion.congreso.es/detalle-articulo?numero=143): el
  plazo corre «desde el primer acuerdo adoptado» y la Sinopsis no regula el cómputo de los meses;
  art. 30.4 de la Ley 39/2015, que se aplica a las Entidades locales (art. 2.1.c), y art. 5.1 CC.
* El art. 139.1 se modela sobre el contenido básico de los derechos, no sobre la extensión
  territorial del derecho: el propio texto admite diferencias territoriales (derechos forales del
  art. 149.1.8.ª, DA1 y DA2, competencias autonómicas).
  Caso: el derecho civil foral de Navarra, distinto del Código Civil, no vulnera el art. 139.1.
  Fuente: Sinopsis del art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la
  STC 37/1981, FJ 2, rechaza «una rigurosa y monolítica uniformidad del ordenamiento» y la STC
  247/2007, FJ 13, describe «un principio de igualdad sustancial susceptible de modulaciones
  diferenciadas».
-/

namespace LeyEspanola.CE.TituloVIII

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 149.3: «El derecho estatal será, en todo caso, supletorio del derecho de las Comunidades
  Autónomas». El criterio gobierna solo la rama *competencial* de la cláusula —si el Estado puede
  *dictar* normas supletorias, `estadoPuedeDictarDerechoSupletorio`—, no la rama aplicativa, que es
  la de `derechoEstatalSupletorio` y no depende de él. `false` = el Estado no puede dictar derecho
  supletorio donde carece de competencia, porque la cláusula no le atribuye ninguna (doctrina
  asentada del Tribunal Constitucional, adoptada por defecto); `true` = lectura literal, sin
  excepciones, que se conserva para poder comprobarla.
  Caso: materia de exclusiva competencia autonómica con una laguna en la ley de la Comunidad: con
  `false`, adoptada por defecto, el Estado no puede aprobar una ley supletoria sobre ella, porque
  carece de título competencial; con `true` sí puede. En las dos lecturas el derecho estatal que ya
  está vigente se aplica, porque esa es la rama aplicativa y no depende del criterio.
  Fuente: SSTC 118/1996 y 61/1997, que niegan a la cláusula el carácter de título competencial del
  Estado y la limitan a donde este tiene competencia; Sinopsis del art. 149
  (https://constitucion.congreso.es/detalle-articulo?numero=149): STC 147/1991, FJ 7, la supletoriedad
  «no es una norma competencial sino ordenadora de la aplicación de las normas» y es «una cláusula de
  cierre» del «principio de plenitud del ordenamiento». Las dos primeras no figuran en la Sinopsis
  consultada, pero son doctrina asentada y por eso la lectura se adopta (regla 3). -/
  supletoriedadSinExcepciones : Bool := false
  /-- Art. 142: «fundamentalmente» no da cifra, y el umbral de la fracción de ingresos que han de
  proceder de tributos propios y participaciones lo fija quien aplique el modelo (`umbral`). Queda
  abierto si basta con alcanzarlo. `false` = hay que superarlo (lectura adoptada por defecto, porque
  «fundamentalmente» es más que una parte igual); `true` = basta con alcanzarlo.
  Caso: un Ayuntamiento cuyos tributos propios y participaciones son justo el 50 % de sus ingresos:
  con el umbral de la mitad y `false` no se nutre «fundamentalmente» de ellos; con `true` sí.
  Fuente: Sinopsis del art. 142 (https://constitucion.congreso.es/detalle-articulo?numero=142) y la
  STC 126/2019 que cita: la autonomía financiera local se ejerce «fundamentalmente, mediante tributos
  propios», sin ningún porcentaje; el Texto Refundido de la Ley Reguladora de las Haciendas Locales
  (fuentes/es/BOE-A-2004-4214.md) no fija umbral alguno para el art. 142. Cuestión abierta: ni el `>`
  ni el `≥` tienen respaldo en las fuentes admitidas. -/
  bastaAlcanzarElUmbral : Bool := false

/-! ## La planta territorial (arts. 137-142) -/

/-- Entidades en que el Estado se organiza territorialmente. -/
inductive EntidadTerritorial where
  /-- Art. 140. -/
  | municipio
  /-- Art. 141. -/
  | provincia
  /-- Las que se constituyan al amparo del Capítulo III. -/
  | comunidadAutonoma
  deriving Repr, DecidableEq

/-- Gestión de los intereses de una entidad territorial. -/
structure GestionDeIntereses where
  entidad : EntidadTerritorial := .municipio
  /-- ¿Gestiona la entidad sus propios intereses? -/
  gestionaSusPropiosIntereses : Bool := false
  /-- ¿Los gestiona otra entidad en su lugar? -/
  gestionadosPorOtraEntidad : Bool := true
  deriving Repr, DecidableEq

/-- [CE 137] El Estado se organiza territorialmente en municipios, provincias y Comunidades
Autónomas, y todas ellas gozan de autonomía para la gestión de sus respectivos intereses: la
autonomía es gestión propia, incompatible con que otro ente los gestione en su lugar.

Interpretación: el precepto reconoce la autonomía a las tres entidades sin graduarla, y por eso el
modelo usa una sola definición y no distingue niveles: mide si la entidad gestiona o no, que es lo que
el texto exige. No es autonomía soberana ni un catálogo cerrado de intereses propios: el Tribunal
Constitucional la define como el derecho de la comunidad local «a participar, a través de sus órganos,
en el gobierno y administración de sus propios asuntos, si bien el ámbito [...] debe ser el que el
Estado fije mediante la legislación» (STC 4/1981) y niega que exista una lista de intereses «naturales»
(STC 32/1981). La diferencia de grado entre autonomía local y autonomía política se registra en
`Simplificaciones` y no cambia ningún resultado de este módulo.
Caso: un municipio cuyas competencias ejerce íntegramente la Diputación (`gestionadosPorOtraEntidad
:= true`) no goza de autonomía; uno sujeto al control de legalidad de la Comunidad o de la Diputación
(art. 65 LBRL) sí, porque sigue gestionando sus intereses y el control no los sustituye.
Fuente: Sinopsis del art. 137 (https://constitucion.congreso.es/detalle-articulo?numero=137), que cita
la STC 4/1981 y la STC 32/1981 y advierte de que la autonomía local «diverge» de la de las Comunidades;
art. 65 LBRL. -/
def gozaDeAutonomia (g : GestionDeIntereses) : Prop :=
  g.gestionaSusPropiosIntereses = true ∧ g.gestionadosPorOtraEntidad = false

instance (g : GestionDeIntereses) : Decidable (gozaDeAutonomia g) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : gozaDeAutonomia ⟨.municipio, true, false⟩ := by decide
example : gozaDeAutonomia ⟨.comunidadAutonoma, true, false⟩ := by decide
example : ¬ gozaDeAutonomia ⟨.provincia, false, false⟩ := by decide
/-- Una entidad cuyos intereses gestiona otra no tiene autonomía, sea cual sea su nivel. -/
example : ¬ gozaDeAutonomia ⟨.comunidadAutonoma, true, true⟩ := by decide

/-- [CE 137] La autonomía es gestión propia: si otra entidad gestiona los intereses en lugar de la
entidad, esta no goza de autonomía, sea cual sea su nivel. -/
theorem gestion_ajena_no_es_autonomia (g : GestionDeIntereses)
    (h : g.gestionadosPorOtraEntidad = true) : ¬ gozaDeAutonomia g := by
  simp [gozaDeAutonomia, h]

/-- [CE 137] La planta territorial del precepto es exhaustiva: municipio, provincia o Comunidad. -/
theorem la_planta_es_la_del_137 (e : EntidadTerritorial) :
    e = .municipio ∨ e = .provincia ∨ e = .comunidadAutonoma := by
  cases e <;> simp

/-! ### Solidaridad y equilibrio (art. 138.1) -/

/-- Quién garantiza la realización efectiva del principio de solidaridad del art. 2 y el equilibrio
económico entre las partes del territorio. -/
inductive GaranteDelEquilibrio where
  /-- «El Estado garantiza» (art. 138.1). -/
  | estado
  /-- Una Comunidad Autónoma, que responde de su propio equilibrio interno (LOFCA art. 2.2). -/
  | comunidadAutonoma
  /-- Cualquier otro sujeto. -/
  | otro
  deriving Repr, DecidableEq

/-- [CE 138.1] El Estado garantiza la realización efectiva de la solidaridad del art. 2 y vela por un
equilibrio económico adecuado y justo entre las partes del territorio español: la garantía general no
corresponde a ninguna Comunidad, que solo responde de su propio equilibrio interno.

Caso: una ley estatal que atribuyera a una Comunidad la garantía del equilibrio entre todas las partes
del territorio no cumple el art. 138.1 (`¬ garantizaElEquilibrioGeneral .comunidadAutonoma`); la que
obliga a cada Comunidad a velar por su equilibrio interno sí (LOFCA art. 2.2), porque es un deber
distinto del del precepto.
Fuente: texto del art. 138.1; LOFCA (BOE-A-1980-21166) art. 2.1.b), que atribuye al Estado «la garantía
del equilibrio económico [...] de acuerdo con lo establecido en los artículos 40.1, 131 y 138 de la
Constitución», y art. 2.2; Ley 22/2001 (BOE-A-2001-24963), exposición de motivos, que ve en el art.
138.1 el mandato al que sirve el Fondo del art. 158.2. -/
def garantizaElEquilibrioGeneral (g : GaranteDelEquilibrio) : Prop :=
  g = .estado

instance (g : GaranteDelEquilibrio) : Decidable (garantizaElEquilibrioGeneral g) :=
  inferInstanceAs (Decidable (g = GaranteDelEquilibrio.estado))

example : garantizaElEquilibrioGeneral .estado := by decide
example : ¬ garantizaElEquilibrioGeneral .comunidadAutonoma := by decide
example : ¬ garantizaElEquilibrioGeneral .otro := by decide

/-- El art. 138.1 no encomienda a una Comunidad la garantía del equilibrio entre las partes del
territorio: se la encomienda al Estado. -/
theorem la_garantia_del_equilibrio_no_es_autonomica :
    ¬ garantizaElEquilibrioGeneral .comunidadAutonoma := by decide

/-! ### Diferencias entre Estatutos (art. 138.2) -/

/-- Una diferencia de trato entre los Estatutos de dos Comunidades. -/
structure DiferenciaEntreEstatutos where
  /-- ¿La diferencia supone un privilegio económico? -/
  privilegioEconomico : Bool
  /-- ¿La diferencia supone un privilegio social? -/
  privilegioSocial : Bool
  deriving Repr

/-- [CE 138.2] Las diferencias entre Estatutos no pueden implicar, en ningún caso, privilegios
económicos o sociales.

Interpretación: la diferencia no es el privilegio. Que las Comunidades regulen de modo distinto es
inherente al sistema y no infringe el precepto; lo que se veda es la diferencia que favorece a los
residentes por el solo hecho de residir en la Comunidad. Por eso el modelo pide un juicio —«¿es
privilegio?»— y no lo deduce de que las normas difieran.
Caso: dos Comunidades fijan tipos distintos en un tributo propio y los aplican a todos (admisibles,
`Admisible ⟨false, false⟩`); una bonificación que solo alcanza a quienes residen en ella es privilegio
económico (`¬ Admisible ⟨true, false⟩`), aunque la establezca el Estatuto.
Fuente: Sinopsis del art. 138 (https://constitucion.congreso.es/detalle-articulo?numero=138): la STC
60/2015 declara que «las diferencias territoriales no vulneran, per se, el derecho a la igualdad» y la
STC 20/2022 fija el límite en que las Comunidades «no han de favorecer a sus residentes por el simple
hecho de su residencia»; LOFCA (BOE-A-1980-21166) art. 2.1.a), que prohíbe los privilegios y las
barreras fiscales «de conformidad con el apartado 2 del artículo 157 de la Constitución». -/
def DiferenciaEntreEstatutos.Admisible (d : DiferenciaEntreEstatutos) : Prop :=
  d.privilegioEconomico = false ∧ d.privilegioSocial = false

instance (d : DiferenciaEntreEstatutos) : Decidable d.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨false, false⟩ : DiferenciaEntreEstatutos).Admisible := by decide
example : ¬ (⟨true, false⟩ : DiferenciaEntreEstatutos).Admisible := by decide
example : ¬ (⟨false, true⟩ : DiferenciaEntreEstatutos).Admisible := by decide

/-- Una diferencia entre Estatutos que otorgue un privilegio, del tipo que sea, no es admisible:
el art. 138.2 no distingue entre privilegios económicos y sociales a la hora de prohibirlos. -/
theorem ningun_privilegio_es_admisible (d : DiferenciaEntreEstatutos)
    (h : d.privilegioEconomico = true ∨ d.privilegioSocial = true) : ¬ d.Admisible := by
  rcases h with h | h <;> simp [DiferenciaEntreEstatutos.Admisible, h]

/-! ### Igualdad de derechos y libre circulación (art. 139) -/

/-- Un régimen jurídico que trata de modo distinto a los españoles según el territorio. -/
structure RegimenDeDerecho where
  /-- ¿La diferencia alcanza las condiciones básicas de ejercicio de los derechos o las posiciones
  jurídicas fundamentales, que el art. 149.1.1.ª reserva al Estado? -/
  afectaAlContenidoBasicoDelDerecho : Bool := false
  /-- ¿La diferencia se mueve en una materia que la Constitución atribuye a la Comunidad (derecho
  civil foral del art. 149.1.8.ª, derechos históricos de la DA1, competencias de los arts. 148 y 149)
  y por eso no alcanza las condiciones básicas? Es un dato explicativo: no altera el resultado. -/
  amparadaPorLaConstitucion : Bool := false
  deriving Repr, DecidableEq

/-- [CE 139.1] Todos los españoles tienen los mismos derechos y obligaciones en cualquier parte del
territorio del Estado: es conforme la diferencia territorial que no alcance las condiciones básicas de
ejercicio de los derechos o las posiciones jurídicas fundamentales, y no lo es la que las alcance,
aunque tenga cobertura competencial.

Interpretación: el precepto no impone uniformidad, pero la cobertura competencial no es una válvula de
escape. La potestad legislativa de las Comunidades «no puede regular las condiciones básicas de
ejercicio de los derechos o posiciones jurídicas fundamentales que quedan reservadas a la legislación
del Estado (arts. 53 y 149.1.1)» (STC 37/1981, FJ 2): si la diferencia alcanza esas condiciones, el
título autonómico no la salva, porque lo alcanzado es precisamente lo reservado al Estado. Al derecho
foral lo salva no alcanzarlas (art. 149.1.8.ª), no que la Constitución lo «ampare».
Caso: el derecho civil foral de Navarra, distinto del Código Civil, es conforme porque no alcanza lo
básico (`Conforme ⟨false, true⟩`); que un derecho fundamental se reconozca en Madrid y se niegue en
Cádiz no lo es aunque se invoque un título autonómico sobre la materia (`¬ Conforme ⟨true, true⟩`), y
con la disyunción anterior pasaba por bueno.
Fuente: Sinopsis del art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la STC
37/1981, FJ 2 («la potestad legislativa de las Comunidades Autónomas no puede regular las condiciones
básicas de ejercicio de los derechos o posiciones jurídicas fundamentales que quedan reservadas a la
legislación del Estado (arts. 53 y 149.1.1)», sin «rigurosa y monolítica uniformidad») y la STC
247/2007, FJ 13 («principio de igualdad sustancial susceptible de modulaciones diferenciadas [...] según
el tipo de derecho de que se trate y el reparto competencial en la materia implicada»); CE 149.1.1.ª. -/
def RegimenDeDerecho.Conforme (r : RegimenDeDerecho) : Prop :=
  r.afectaAlContenidoBasicoDelDerecho = false

instance (r : RegimenDeDerecho) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (r.afectaAlContenidoBasicoDelDerecho = false))

example : RegimenDeDerecho.Conforme ⟨false, false⟩ := by decide
/-- El derecho civil foral, distinto por territorio, es conforme porque no alcanza las condiciones
básicas de ejercicio de los derechos (art. 149.1.8.ª). -/
example : RegimenDeDerecho.Conforme ⟨false, true⟩ := by decide
/-- Una diferencia que alcance las condiciones básicas no lo es aunque tenga cobertura competencial. -/
example : ¬ RegimenDeDerecho.Conforme ⟨true, true⟩ := by decide
/-- Y sin cobertura, tampoco. -/
example : ¬ RegimenDeDerecho.Conforme ⟨true, false⟩ := by decide

/-- La cobertura competencial no salva una diferencia que alcance las condiciones básicas de ejercicio
de los derechos: esas condiciones están reservadas a la legislación del Estado (STC 37/1981, FJ 2;
arts. 53.1 y 149.1.1.ª). -/
theorem la_cobertura_no_salva_lo_basico (r : RegimenDeDerecho)
    (h : r.afectaAlContenidoBasicoDelDerecho = true)
    (_cobertura : r.amparadaPorLaConstitucion = true) :
    ¬ r.Conforme := by
  simp [RegimenDeDerecho.Conforme, h]

/-- La diferencia territorial que la Constitución deja a la competencia de la Comunidad no vulnera el
art. 139.1: el precepto no impone uniformidad, y por eso el derecho foral puede seguir vigente solo en
parte del territorio. -/
theorem el_139_1_no_impone_uniformidad : RegimenDeDerecho.Conforme ⟨false, true⟩ := by decide

/-- Una medida de una autoridad que afecta a la circulación de personas o bienes. -/
structure MedidaDeCirculacion where
  /-- ¿Obstaculiza la libertad de circulación y establecimiento de las personas? -/
  obstaculizaPersonas : Bool
  /-- ¿Obstaculiza la libre circulación de bienes? -/
  obstaculizaBienes : Bool
  /-- ¿La medida obra de forma directa? Si no, obra indirectamente. -/
  directa : Bool := true
  deriving Repr

/-- [CE 139.2] Ninguna autoridad puede adoptar medidas que, directa o indirectamente, obstaculicen
la libertad de circulación y establecimiento de las personas ni la libre circulación de bienes.

Interpretación: la prohibición alcanza al obstáculo, no a la diferencia de regulación. El Tribunal
Constitucional admite «una pluralidad y diversidad de intervenciones de los poderes públicos en el
ámbito económico, siempre que [...] la regulación autonómica se lleve a cabo dentro del ámbito de la
competencia [...], resulte proporcionada al objeto legítimo que se persigue [...] y quede en todo caso a
salvo la igualdad básica de todos los españoles» (STC 88/1986). Quedan fuera del modelo los regímenes
excepcionales que la Sinopsis del art. 139 reconoce: los estados del art. 116 y la LO 4/1981, que
permiten limitar la circulación, y el art. 3 de la LO 3/1986, de medidas especiales en materia de salud
pública, aplicado durante la crisis del COVID-19. Un confinamiento acordado al amparo de ellos
obstaculiza la circulación y no es la medida que el precepto prohíbe.
Caso: cerrar una carretera comarcal para una prueba deportiva obstaculiza la circulación de personas y
no es la medida vedada, porque se acuerda dentro de la competencia y de forma proporcionada; exigir la
homologación autonómica de un producto ya legal en otra Comunidad obstaculiza la circulación de bienes y
sí lo es, porque no hay título que la ampare.
Fuente: Sinopsis del art. 139 (https://constitucion.congreso.es/detalle-articulo?numero=139): la STC
88/1986 («unidad de mercado [...] no significa uniformidad»), la STC 64/1990 y la lista de «excepciones
reconocidas» del precepto (art. 116 CE y LO 4/1981; art. 3 LO 3/1986, BOE-A-1986-10498). -/
def MedidaDeCirculacion.Prohibida (m : MedidaDeCirculacion) : Prop :=
  m.obstaculizaPersonas = true ∨ m.obstaculizaBienes = true

instance (m : MedidaDeCirculacion) : Decidable m.Prohibida :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ({ obstaculizaPersonas := true, obstaculizaBienes := false } :
    MedidaDeCirculacion).Prohibida := by decide
example : ¬ ({ obstaculizaPersonas := false, obstaculizaBienes := false } :
    MedidaDeCirculacion).Prohibida := by decide

/-- El obstáculo indirecto está prohibido igual que el directo: el art. 139.2 alcanza a las dos
formas. -/
example : ({ obstaculizaPersonas := false, obstaculizaBienes := true, directa := false } :
    MedidaDeCirculacion).Prohibida := by decide

/-- Que la medida sea directa o indirecta no cambia su calificación: la prohibición solo mira al
obstáculo. -/
theorem prohibicion_igual_para_directas_e_indirectas (m : MedidaDeCirculacion) :
    ({ m with directa := true } : MedidaDeCirculacion).Prohibida ↔
      ({ m with directa := false } : MedidaDeCirculacion).Prohibida := by
  simp [MedidaDeCirculacion.Prohibida]

/-! ### Municipio (art. 140) -/

/-- Quién elige a los miembros del Ayuntamiento. -/
inductive ElectorMunicipal where
  /-- Los vecinos del municipio, por sufragio universal, igual, libre, directo y secreto. -/
  | vecinos
  /-- Los Concejales ya elegidos. -/
  | concejales
  /-- Cualquier otra autoridad. -/
  | otraAutoridad
  deriving Repr, DecidableEq

/-- [CE 140] Los Concejales son elegidos por los vecinos del municipio. -/
def puedeElegirConcejales : ElectorMunicipal → Prop
  | .vecinos => True
  | _ => False

instance : DecidablePred puedeElegirConcejales := fun e => by
  cases e <;> simp only [puedeElegirConcejales] <;> infer_instance

/-- [CE 140] Los Alcaldes son elegidos por los Concejales o por los vecinos. -/
def puedeElegirAlcalde : ElectorMunicipal → Prop
  | .vecinos => True
  | .concejales => True
  | .otraAutoridad => False

instance : DecidablePred puedeElegirAlcalde := fun e => by
  cases e <;> simp only [puedeElegirAlcalde] <;> infer_instance

example : puedeElegirConcejales .vecinos := by decide
example : ¬ puedeElegirConcejales .concejales := by decide
example : puedeElegirAlcalde .concejales := by decide
example : ¬ puedeElegirAlcalde .otraAutoridad := by decide

/-- El Alcalde puede elegirse de dos maneras (por los Concejales o por los vecinos) pero el
Concejal solo de una: por los vecinos. -/
theorem el_alcalde_tiene_dos_vias_y_el_concejal_una (e : ElectorMunicipal)
    (h : puedeElegirConcejales e) : puedeElegirAlcalde e := by
  cases e <;> simp_all [puedeElegirConcejales, puedeElegirAlcalde]

/-- Un Alcalde designado por una autoridad distinta de los Concejales o los vecinos no es
conforme con el art. 140. -/
theorem el_alcalde_no_lo_designa_otra_autoridad :
    ¬ puedeElegirAlcalde .otraAutoridad := by decide

/-! ### Provincia (art. 141) -/

/-- [CE 141.1] Cualquier alteración de los límites provinciales requiere ley orgánica de las Cortes
Generales. -/
def PuedeAlterarLimitesProvinciales (norma : TipoNorma) (organo : Organo) : Prop :=
  norma = .leyOrganica ∧ organo = .cortesGenerales

instance (norma : TipoNorma) (organo : Organo) :
    Decidable (PuedeAlterarLimitesProvinciales norma organo) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PuedeAlterarLimitesProvinciales .leyOrganica .cortesGenerales := by decide
example : ¬ PuedeAlterarLimitesProvinciales .leyOrdinaria .cortesGenerales := by decide
example : ¬ PuedeAlterarLimitesProvinciales .leyOrganica .gobierno := by decide

/-- Ni una ley ordinaria ni un reglamento alteran los límites de una provincia, aunque los apruebe
el Gobierno. -/
theorem los_limites_provinciales_solo_por_ley_organica (norma : TipoNorma) (organo : Organo)
    (h : norma ≠ .leyOrganica) : ¬ PuedeAlterarLimitesProvinciales norma organo := by
  simp [PuedeAlterarLimitesProvinciales, h]

/-- Órgano que gobierna y administra una provincia. -/
structure GobiernoProvincial where
  /-- ¿Es una Diputación u otra Corporación de carácter representativo? -/
  esCorporacionRepresentativa : Bool
  deriving Repr

/-- [CE 141.2] El gobierno y la administración autónoma de las provincias están encomendados a
Diputaciones u otras Corporaciones de carácter representativo. -/
def GobiernoProvincial.Conforme (g : GobiernoProvincial) : Prop :=
  g.esCorporacionRepresentativa = true

instance (g : GobiernoProvincial) : Decidable g.Conforme :=
  inferInstanceAs (Decidable (_ = true))

example : (⟨true⟩ : GobiernoProvincial).Conforme := by decide
example : ¬ (⟨false⟩ : GobiernoProvincial).Conforme := by decide

/-- Un órgano que no sea Corporación representativa no puede gobernar la provincia. -/
theorem el_gobierno_provincial_es_representativo (g : GobiernoProvincial) (h : g.Conforme) :
    g.esCorporacionRepresentativa = true := h

/-- [CE 141.3] Una agrupación de municipios distinta de la provincia. -/
structure AgrupacionDeMunicipios where
  /-- ¿Coincide con el ámbito de una provincia? -/
  coincideConLaProvincia : Bool
  /-- ¿Saca municipios de la provincia en que están, para llevarlos a otra o a una provincia nueva? Es
  el dato que decide si hay alteración de los límites del art. 141.1. -/
  alteraLaDivisionProvincial : Bool := false
  /-- Norma con que se crea la agrupación. -/
  norma : TipoNorma := .leyOrdinaria
  deriving Repr

/-- [CE 141.3] Se pueden crear agrupaciones de municipios diferentes de la provincia: la provincia no
es la única agrupación posible. -/
def AgrupacionDeMunicipios.Admisible (a : AgrupacionDeMunicipios) : Prop :=
  a.coincideConLaProvincia = false

instance (a : AgrupacionDeMunicipios) : Decidable a.Admisible :=
  inferInstanceAs (Decidable (_ = false))

example : (⟨false, false, .leyOrdinaria⟩ : AgrupacionDeMunicipios).Admisible := by decide
example : ¬ (⟨true, true, .leyOrganica⟩ : AgrupacionDeMunicipios).Admisible := by decide

/-- [CE 141.1] ¿Altera la agrupación los límites de una provincia? Lo que el apartado 1 reserva a la ley
orgánica es el cambio de la división provincial —llevar municipios de la provincia en que están a otra,
o crear una provincia nueva—; la agrupación de municipios limítrofes de la propia provincia que admiten
el art. 141.3 y el art. 152.3 no lo es.
Fuente: CE 141.1 («Cualquier alteración de los límites provinciales habrá de ser aprobada por las
Cortes Generales mediante ley orgánica») y 152.3 («mediante la agrupación de municipios limítrofes, los
Estatutos podrán establecer circunscripciones territoriales propias»). -/
def AgrupacionDeMunicipios.AlteraLimites (a : AgrupacionDeMunicipios) : Prop :=
  a.alteraLaDivisionProvincial = true

instance (a : AgrupacionDeMunicipios) : Decidable a.AlteraLimites :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 141.1] [CE 141.3] Una agrupación de municipios es conforme con el art. 141 si puede crearse
(ap. 3) y, cuando lo que hace es alterar los límites de una provincia, la aprueba una ley orgánica de
las Cortes Generales (ap. 1).

Interpretación: la habilitación del apartado 3 para crear agrupaciones distintas de la provincia no
alcanza a la alteración de sus límites: si la agrupación se lleva municipios de una provincia a otra,
rige la reserva de ley orgánica del apartado 1. La agrupación que el propio texto permite sin más
—municipios limítrofes dentro de la misma provincia, art. 152.3— no necesita ley orgánica.
Caso: una mancomunidad de municipios de la misma provincia se crea por ley ordinaria; el traslado de
seis municipios de una provincia a otra exige ley orgánica y, aprobado por una ley ordinaria, no es
conforme.
Fuente: Sinopsis del art. 141 (https://constitucion.congreso.es/detalle-articulo?numero=141), que
explica la ley orgánica del apartado 1 por ser la provincia circunscripción electoral; CE 152.3, que
solo permite agrupar municipios limítrofes para crear circunscripciones propias. La Sinopsis no comenta
el régimen de creación del apartado 3: la lectura de que el apartado 3 no cubre la alteración es del
modelo, por la relación entre los dos apartados. -/
def AgrupacionDeMunicipios.Conforme (a : AgrupacionDeMunicipios) : Prop :=
  a.Admisible ∧ (a.AlteraLimites → a.norma = .leyOrganica)

instance (a : AgrupacionDeMunicipios) : Decidable a.Conforme := by
  unfold AgrupacionDeMunicipios.Conforme
  infer_instance

example : (⟨false, false, .leyOrdinaria⟩ : AgrupacionDeMunicipios).Conforme := by decide
example : (⟨false, true, .leyOrganica⟩ : AgrupacionDeMunicipios).Conforme := by decide
example : ¬ (⟨false, true, .leyOrdinaria⟩ : AgrupacionDeMunicipios).Conforme := by decide
example : ¬ (⟨true, false, .leyOrganica⟩ : AgrupacionDeMunicipios).Conforme := by decide
example : ¬ (⟨false, true, .reglamento⟩ : AgrupacionDeMunicipios).Conforme := by decide

/-- [CE 141.1] [CE 141.3] Una agrupación que altera los límites de una provincia no es conforme si no
la aprueba una ley orgánica: la habilitación del apartado 3 no sustituye la reserva del apartado 1. -/
theorem alterar_limites_sin_ley_organica_no_es_conforme (a : AgrupacionDeMunicipios)
    (h : a.AlteraLimites) (hn : a.norma ≠ .leyOrganica) : ¬ a.Conforme := by
  rintro ⟨-, hc⟩
  exact hn (hc h)

/-- [CE 152.3] La circunscripción territorial propia que el art. 152.3 permite crear con la agrupación
de municipios limítrofes no mueve los límites de la provincia: cabe por ley ordinaria y no es una
alteración del art. 141.1. -/
theorem la_circunscripcion_del_152_3_no_altera_los_limites (a : AgrupacionDeMunicipios)
    (ha : a.Admisible) (hl : a.alteraLaDivisionProvincial = false) :
    a.Conforme ∧ ¬ a.AlteraLimites := by
  have h : ¬ a.AlteraLimites := by
    simp [AgrupacionDeMunicipios.AlteraLimites, hl]
  exact ⟨⟨ha, fun hlim => absurd hlim h⟩, h⟩

/-- Un territorio a efectos de la administración insular del art. 141.4. -/
structure TerritorioInsular where
  /-- ¿Es una isla de un archipiélago? -/
  esIsla : Bool
  /-- ¿Tiene administración propia en forma de Cabildo o Consejo? -/
  tieneAdministracionPropia : Bool
  deriving Repr

/-- [CE 141.4] En los archipiélagos, las islas tienen además su administración propia en forma de
Cabildos o Consejos. -/
def TerritorioInsular.Conforme (t : TerritorioInsular) : Prop :=
  t.esIsla = false ∨ t.tieneAdministracionPropia = true

instance (t : TerritorioInsular) : Decidable t.Conforme :=
  inferInstanceAs (Decidable (_ ∨ _))

example : (⟨true, true⟩ : TerritorioInsular).Conforme := by decide
example : ¬ (⟨true, false⟩ : TerritorioInsular).Conforme := by decide
example : (⟨false, false⟩ : TerritorioInsular).Conforme := by decide

/-- Toda isla de un archipiélago ha de tener administración propia: sin ella no es conforme. -/
theorem toda_isla_necesita_administracion_propia (t : TerritorioInsular)
    (h : t.esIsla = true) (h2 : t.tieneAdministracionPropia = false) : ¬ t.Conforme := by
  simp [TerritorioInsular.Conforme, h, h2]

/-! ### Haciendas locales (art. 142) -/

/-- Fracción, como cociente de números naturales, con que se mide un umbral que el texto no cifra. -/
structure Fraccion where
  /-- Numerador. -/
  num : Nat
  /-- Denominador. -/
  den : Nat
  deriving Repr, DecidableEq

/-- Ingresos de una Hacienda local por su origen. -/
structure HaciendaLocal where
  /-- Ingresos por tributos propios. -/
  tributosPropios : Nat
  /-- Ingresos por participación en los tributos del Estado y de las Comunidades Autónomas. -/
  participacion : Nat
  /-- Ingresos totales, que comprenden los dos anteriores y los demás. -/
  total : Nat
  deriving Repr

/-- Los dos recursos no pueden sumar más que el total de ingresos. -/
def HaciendaLocal.Coherente (h : HaciendaLocal) : Prop :=
  h.tributosPropios + h.participacion ≤ h.total

instance (h : HaciendaLocal) : Decidable h.Coherente :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 142] Las Haciendas locales se nutren fundamentalmente de tributos propios y de participación
en los del Estado y de las Comunidades Autónomas. «Fundamentalmente» no da cifra: el umbral entra
como parámetro (`umbral`), expresado como la fracción num/den de los ingresos totales que ha de
proceder de esos dos recursos.

Criterio: `Criterios.bastaAlcanzarElUmbral` decide si hay que superar el umbral (`false`, por defecto)
o basta alcanzarlo (`true`). Los datos han de ser coherentes en las dos lecturas (los dos recursos no
pueden sumar más que el total).
Caso: un Ayuntamiento cuyos tributos propios y participaciones son justo el 50 % de sus ingresos no se
nutre «fundamentalmente» de ellos con el umbral de la mitad por defecto, y sí con `true`.
Fuente: Sinopsis del art. 142 (https://constitucion.congreso.es/detalle-articulo?numero=142), que no da
ningún umbral porcentual y cita «fundamentalmente, mediante tributos propios» (STC 126/2019); el
TRLRHL (fuentes/es/BOE-A-2004-4214.md) tampoco. -/
def HaciendaLocal.NutridaFundamentalmente (umbral : Fraccion) (h : HaciendaLocal)
    (c : Criterios := {}) : Prop :=
  h.Coherente ∧
    (if c.bastaAlcanzarElUmbral then umbral.den * (h.tributosPropios + h.participacion) ≥ umbral.num * h.total
     else umbral.den * (h.tributosPropios + h.participacion) > umbral.num * h.total)

instance (umbral : Fraccion) (h : HaciendaLocal) (c : Criterios) :
    Decidable (h.NutridaFundamentalmente umbral c) := by
  unfold HaciendaLocal.NutridaFundamentalmente
  infer_instance

/-- Con el umbral de la mitad: 600 de 1000 basta. -/
example : (⟨500, 100, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨1, 2⟩ := by decide
/-- Justo la mitad no llega a ser «fundamentalmente». -/
example : ¬ (⟨500, 0, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨1, 2⟩ := by decide
/-- Con un umbral de dos tercios, 600 de 1000 no basta. -/
example : ¬ (⟨500, 100, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨2, 3⟩ := by decide
/-- Los datos incoherentes no valen, aunque salgan por encima del umbral. -/
example : ¬ (⟨900, 900, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨1, 2⟩ := by decide

/-- Con la lectura que basta alcanzar el umbral, justo la mitad sí llega. -/
example : (⟨500, 0, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨1, 2⟩
    { bastaAlcanzarElUmbral := true } := by decide
/-- Y superándolo, las dos lecturas coinciden. -/
example : (⟨500, 100, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨1, 2⟩
    { bastaAlcanzarElUmbral := false } := by decide
/-- Con un umbral de dos tercios, 600 de 1000 no basta en ninguna lectura. -/
example : ¬ (⟨500, 100, 1000⟩ : HaciendaLocal).NutridaFundamentalmente ⟨2, 3⟩
    { bastaAlcanzarElUmbral := true } := by decide

/-- Una Hacienda local que se financie de otra cosa no cumple el art. 142, sea cual sea el umbral que
se adopte para «fundamentalmente» y cualquiera que sea el criterio, siempre que el umbral no sea nulo
(con umbral cero y la lectura «basta alcanzarlo» nada exigiría). -/
theorem sin_tributos_ni_participacion_no_cumple (umbral : Fraccion) (h : HaciendaLocal)
    (c : Criterios) (hu : 0 < umbral.num) (ht : 0 < h.total)
    (h1 : h.tributosPropios = 0) (h2 : h.participacion = 0) :
    ¬ h.NutridaFundamentalmente umbral c := by
  rintro ⟨_, hle⟩
  have : 0 < umbral.num * h.total := Nat.mul_pos hu ht
  cases hc : c.bastaAlcanzarElUmbral <;> simp [hc, h1, h2] at hle <;> omega

/-- Lo que se supera, se alcanza: la lectura que exige superar el umbral es más estricta. -/
theorem superar_implica_alcanzar (umbral : Fraccion) (h : HaciendaLocal) :
    h.NutridaFundamentalmente umbral { bastaAlcanzarElUmbral := false } →
      h.NutridaFundamentalmente umbral { bastaAlcanzarElUmbral := true } := by
  rintro ⟨hc, hg⟩
  exact ⟨hc, by simp at hg ⊢; omega⟩

/-! ## El acceso a la autonomía (arts. 143-146) -/

/-- Un territorio que pretende constituirse en Comunidad Autónoma. -/
structure TerritorioAutonomico where
  /-- ¿Son provincias limítrofes con características históricas, culturales y económicas comunes? -/
  provinciasLimitrofesConCaracteristicasComunes : Bool
  /-- ¿Es un territorio insular? -/
  insular : Bool
  /-- ¿Es una provincia con entidad regional histórica? -/
  entidadRegionalHistorica : Bool
  deriving Repr

/-- [CE 143.1] Pueden acceder al autogobierno las provincias limítrofes con características
históricas, culturales y económicas comunes, los territorios insulares y las provincias con entidad
regional histórica. -/
def TerritorioAutonomico.PuedeAcceder (t : TerritorioAutonomico) : Prop :=
  t.provinciasLimitrofesConCaracteristicasComunes = true ∨ t.insular = true ∨
    t.entidadRegionalHistorica = true

instance (t : TerritorioAutonomico) : Decidable t.PuedeAcceder :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : (⟨true, false, false⟩ : TerritorioAutonomico).PuedeAcceder := by decide
example : (⟨false, true, false⟩ : TerritorioAutonomico).PuedeAcceder := by decide
example : ¬ (⟨false, false, false⟩ : TerritorioAutonomico).PuedeAcceder := by decide

/-- Un territorio que no sea insular, no tenga entidad regional histórica y no agrupe provincias con
características comunes no puede acceder por la vía del art. 143.1. -/
theorem sin_caracteristicas_comunes_no_hay_acceso_143 (t : TerritorioAutonomico)
    (h1 : t.provinciasLimitrofesConCaracteristicasComunes = false) (h2 : t.insular = false)
    (h3 : t.entidadRegionalHistorica = false) : ¬ t.PuedeAcceder := by
  simp [TerritorioAutonomico.PuedeAcceder, h1, h2, h3]

/-- Datos de una provincia o isla a efectos de la iniciativa del art. 143.2. -/
structure Provincia143 where
  /-- Municipios de la provincia o isla. -/
  municipios : Nat
  /-- Municipios cuyos ayuntamientos han acordado la iniciativa. -/
  municipiosQueAcuerdan : Nat
  /-- Censo electoral de los municipios que han acordado la iniciativa. -/
  censoElectoralDeLosMunicipiosQueAcuerdan : Nat
  /-- Censo electoral de la provincia o isla. -/
  censoElectoral : Nat
  deriving Repr

/-- [CE 143.2] Se necesitan las dos terceras partes de los municipios. -/
def Provincia143.DosTercios (p : Provincia143) : Prop :=
  3 * p.municipiosQueAcuerdan ≥ 2 * p.municipios

instance (p : Provincia143) : Decidable p.DosTercios := inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 143.2] Esos municipios deben representar, al menos, la mayoría del censo electoral. -/
def Provincia143.MayoriaDelCenso (p : Provincia143) : Prop :=
  2 * p.censoElectoralDeLosMunicipiosQueAcuerdan > p.censoElectoral

instance (p : Provincia143) : Decidable p.MayoriaDelCenso := inferInstanceAs (Decidable (_ > _))

/-- [CE 143.2] Una provincia o isla cumple la iniciativa si tiene municipios, las dos terceras
partes de ellos acuerdan y representan la mayoría del censo electoral. La exigencia de que haya
municipios evita que una provincia vacía cumpla los umbrales por la puerta de atrás. -/
def Provincia143.Conforme (p : Provincia143) : Prop :=
  0 < p.municipios ∧ p.DosTercios ∧ p.MayoriaDelCenso

instance (p : Provincia143) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : (⟨100, 67, 501, 1000⟩ : Provincia143).Conforme := by decide
example : ¬ (⟨100, 66, 900, 1000⟩ : Provincia143).Conforme := by decide
example : ¬ (⟨100, 90, 500, 1000⟩ : Provincia143).Conforme := by decide
/-- Una provincia sin municipios no cumple el art. 143.2. -/
example : ¬ (⟨0, 0, 0, 0⟩ : Provincia143).Conforme := by decide

/-- [CE 143.2] Plazo de seis meses desde el primer acuerdo de una Corporación local. Su duración en
días depende del calendario: se recibe como parámetro. -/
def plazoSeisMeses : Plazo := .meses 6

/-- Iniciativa del proceso autonómico por la vía del art. 143.2. -/
structure Iniciativa143 where
  /-- Diputaciones (u órganos interinsulares) interesadas. -/
  diputacionesInteresadas : Nat
  /-- De ellas, las que han acordado la iniciativa: el art. 143.2 la atribuye a todas. -/
  diputacionesQueAcuerdan : Nat
  /-- Provincias o islas afectadas. -/
  provincias : List Provincia143
  /-- Día del primer acuerdo adoptado al respecto por alguna Corporación local interesada. -/
  diaPrimerAcuerdo : Dia := 0
  /-- Día en que queda cumplido el último de los requisitos. -/
  diaCumplimiento : Dia := 0
  deriving Repr

/-- [CE 143.2] La iniciativa ha de comprender alguna provincia o isla. -/
def Iniciativa143.HayProvincias (i : Iniciativa143) : Prop := 0 < i.provincias.length

instance (i : Iniciativa143) : Decidable i.HayProvincias :=
  inferInstanceAs (Decidable (_ > _))

/-- [CE 143.2] La iniciativa corresponde a todas las Diputaciones interesadas (o al órgano
interinsular correspondiente): no hay iniciativa de ninguna Diputación. -/
def Iniciativa143.TodasLasDiputaciones (i : Iniciativa143) : Prop :=
  0 < i.diputacionesInteresadas ∧ i.diputacionesQueAcuerdan = i.diputacionesInteresadas

instance (i : Iniciativa143) : Decidable i.TodasLasDiputaciones :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 143.2] En cada provincia o isla han de cumplirse los umbrales de municipios y de censo. -/
def Iniciativa143.ProvinciasConformes (i : Iniciativa143) : Bool :=
  i.provincias.all (fun p => decide p.Conforme)

/-- [CE 143.2] Los requisitos han de cumplirse en el plazo de seis meses desde el primer acuerdo
adoptado por alguna de las Corporaciones locales interesadas.

Interpretación: el plazo se cuenta de fecha a fecha, desde el día siguiente al acuerdo y hasta el
mismo día del mes de vencimiento, conforme al art. 30.4 de la Ley 39/2015 y, como regla común, al
art. 5.1 CC. Su duración en días depende del calendario, así que entra como parámetro
`diasPorSeisMeses`.
Caso: primer acuerdo el 15 de enero: el plazo vence el 15 de julio, 181 días después, y no a los 180
días que daría contar seis meses de treinta.
Fuente: CE 143.2; art. 30.4 de la Ley 39/2015; art. 5.1 CC. -/
def Iniciativa143.EnPlazo (diasPorSeisMeses : Nat) (i : Iniciativa143) : Prop :=
  DentroDeDias i.diaPrimerAcuerdo i.diaCumplimiento diasPorSeisMeses

instance (diasPorSeisMeses : Nat) (i : Iniciativa143) : Decidable (i.EnPlazo diasPorSeisMeses) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 143.2] La iniciativa es válida si la acuerdan todas las Diputaciones interesadas y, en cada
provincia o isla, las dos terceras partes de los municipios que representen al menos la mayoría del
censo electoral, todo ello dentro del plazo de seis meses. -/
def Iniciativa143.Valida (diasPorSeisMeses : Nat) (i : Iniciativa143) : Prop :=
  i.HayProvincias ∧ i.TodasLasDiputaciones ∧ i.ProvinciasConformes = true ∧
    i.EnPlazo diasPorSeisMeses

instance (diasPorSeisMeses : Nat) (i : Iniciativa143) : Decidable (i.Valida diasPorSeisMeses) := by
  unfold Iniciativa143.Valida
  infer_instance

/-- Una provincia en la que sobran los municipios y el censo. -/
def provinciaDePrueba (municipiosQueAcuerdan censoQueAcuerda : Nat) : Provincia143 :=
  { municipios := 100
    municipiosQueAcuerdan := municipiosQueAcuerdan
    censoElectoralDeLosMunicipiosQueAcuerdan := censoQueAcuerda
    censoElectoral := 1000 }

example : Iniciativa143.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 67 501]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 183 } := by
  decide

example : ¬ Iniciativa143.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 66 900]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 183 } := by
  decide

example : ¬ Iniciativa143.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 90 500]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 183 } := by
  decide

example : ¬ Iniciativa143.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaDePrueba 90 900]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 184 } := by
  decide

example : ¬ Iniciativa143.Valida 183
    { diputacionesInteresadas := 3
      diputacionesQueAcuerdan := 2
      provincias := [provinciaDePrueba 90 900]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 100 } := by
  decide

/-- Sin ninguna provincia no hay iniciativa: los umbrales del art. 143.2 se predican de cada
provincia o isla y la lista vacía no los cumple. -/
theorem sin_provincias_no_hay_iniciativa (diasPorSeisMeses : Nat)
    (i : Iniciativa143) (h : i.provincias = []) : ¬ i.Valida diasPorSeisMeses := by
  intro hv
  have := hv.1
  simp [Iniciativa143.HayProvincias, h] at this

/-- Sin el acuerdo de todas las Diputaciones interesadas no hay iniciativa válida, aunque los
municipios cumplan sobradamente. -/
theorem faltando_una_diputacion_no_hay_iniciativa (diasPorSeisMeses : Nat) (i : Iniciativa143)
    (h : i.diputacionesQueAcuerdan < i.diputacionesInteresadas) :
    ¬ i.Valida diasPorSeisMeses := by
  intro hv
  have heq : i.diputacionesQueAcuerdan = i.diputacionesInteresadas := hv.2.1.2
  omega

/-- Fuera del plazo de seis meses la iniciativa no vale aunque se hayan alcanzado los umbrales. -/
theorem fuera_de_plazo_no_hay_iniciativa (diasPorSeisMeses : Nat) (i : Iniciativa143)
    (h : i.diaPrimerAcuerdo + diasPorSeisMeses < i.diaCumplimiento) :
    ¬ i.Valida diasPorSeisMeses := by
  intro hv
  exact absurd hv.2.2.2.2 (Nat.not_le.mpr h)

/-- [CE 143.3] La iniciativa que no prospera solamente puede reiterarse pasados cinco años.

Interpretación: el plazo se cuenta en días desde el fracaso de la iniciativa, que es el *dies a quo*
—el día del fracaso o, si fracasa por caducidad, el día siguiente al vencimiento de los seis meses—.
«Pasados cinco años» exige que el quinto aniversario haya quedado atrás: el mismo día en que se
cumplen los cinco años el plazo aún no ha pasado y solo desde el día siguiente cabe reiterarla. Los
cinco años se pasan a días con el parámetro `diasPorCincoAnios`, porque el calendario no da una
cifra única (1826 días si en el periodo cae un año bisiesto y 1827 si caen dos).
Caso: con 1826 días por cinco años, reiterar el día 1826 —el del quinto aniversario— no está
permitido y el 1827 sí.
Fuente: CE 143.3; art. 30.4 de la Ley 39/2015; art. 5.1 CC. -/
def PuedeReiterarse (diasPorCincoAnios diasDesdeElFracaso : Nat) : Prop :=
  diasPorCincoAnios < diasDesdeElFracaso

instance (diasPorCincoAnios dias : Nat) : Decidable (PuedeReiterarse diasPorCincoAnios dias) :=
  inferInstanceAs (Decidable (_ < _))

example : PuedeReiterarse 1826 1827 := by decide
example : PuedeReiterarse 1826 2000 := by decide
example : ¬ PuedeReiterarse 1826 1826 := by decide
example : ¬ PuedeReiterarse 1826 1000 := by decide

/-- La iniciativa fallida no se puede reiterar mientras no hayan pasado los cinco años: el mismo día
del quinto aniversario queda dentro de la espera ([CE 143.3]). -/
theorem no_se_reitera_antes_de_cinco_anios (diasPorCincoAnios dias : Nat)
    (h : dias ≤ diasPorCincoAnios) : ¬ PuedeReiterarse diasPorCincoAnios dias := by
  unfold PuedeReiterarse
  omega

/-- [CE 144] Supuestos en que las Cortes Generales pueden intervenir por motivos de interés
nacional. -/
inductive Supuesto144 where
  /-- Letra a). -/
  | comunidadUniprovincialSinCondicionesDel1431
  /-- Letra b). -/
  | territorioFueraDeLaOrganizacionProvincial
  /-- Letra c). -/
  | sustituirLaIniciativaLocal
  deriving Repr, DecidableEq

/-- [CE 144] En los tres supuestos la intervención es de las Cortes Generales y mediante ley
orgánica. -/
def NormaDel144 : Supuesto144 → TipoNorma := fun _ => .leyOrganica

/-- [CE 144] En los tres supuestos la intervención corresponde a las Cortes Generales. -/
def OrganoDel144 : Supuesto144 → Organo := fun _ => .cortesGenerales

example : NormaDel144 .sustituirLaIniciativaLocal = .leyOrganica := by decide
example : OrganoDel144 .territorioFueraDeLaOrganizacionProvincial = .cortesGenerales := by decide

/-- [CE 144] Intervención de las Cortes Generales en uno de los supuestos del precepto. -/
structure LeyDel144 where
  supuesto : Supuesto144 := .sustituirLaIniciativaLocal
  /-- ¿La intervención responde a motivos de interés nacional? -/
  interesNacional : Bool := false
  /-- Norma con que se interviene. -/
  norma : TipoNorma := .leyOrganica
  /-- Órgano que interviene. -/
  organo : Organo := .cortesGenerales
  deriving Repr

/-- [CE 144] Las Cortes Generales, mediante ley orgánica, podrán intervenir por motivos de interés
nacional en los tres supuestos del precepto: el motivo de interés nacional es el presupuesto
habilitante, no un dato accesorio. -/
def LeyDel144.Conforme (l : LeyDel144) : Prop :=
  l.interesNacional = true ∧ l.norma = .leyOrganica ∧ l.organo = .cortesGenerales

instance (l : LeyDel144) : Decidable l.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : (⟨.sustituirLaIniciativaLocal, true, .leyOrganica, .cortesGenerales⟩ :
    LeyDel144).Conforme := by decide
example : ¬ (⟨.sustituirLaIniciativaLocal, false, .leyOrganica, .cortesGenerales⟩ :
    LeyDel144).Conforme := by decide
example : ¬ (⟨.sustituirLaIniciativaLocal, true, .leyOrdinaria, .cortesGenerales⟩ :
    LeyDel144).Conforme := by decide

/-- Sin motivo de interés nacional no hay intervención del art. 144, aunque la ley sea orgánica y la
aprueben las Cortes ([CE 144]). -/
theorem sin_interes_nacional_no_hay_intervencion_del_144 (l : LeyDel144)
    (h : l.interesNacional = false) : ¬ l.Conforme := by
  simp [LeyDel144.Conforme, h]

/-- Comunidad cuyo ámbito no supera el de una provincia y que no reúne las condiciones del
art. 143.1. -/
structure ComunidadUniprovincial where
  /-- ¿Su ámbito territorial supera el de una provincia? -/
  superaUnaProvincia : Bool
  /-- ¿Reúne las condiciones del art. 143.1? -/
  reuneLasCondicionesDel1431 : Bool
  deriving Repr

/-- [CE 144.a] El supuesto a) es el de una comunidad cuyo ámbito no supera el de una provincia y que
no reúne las condiciones del art. 143.1. -/
def ComunidadUniprovincial.EsSupuestoA (c : ComunidadUniprovincial) : Prop :=
  c.superaUnaProvincia = false ∧ c.reuneLasCondicionesDel1431 = false

instance (c : ComunidadUniprovincial) : Decidable c.EsSupuestoA :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨false, false⟩ : ComunidadUniprovincial).EsSupuestoA := by decide
example : ¬ (⟨true, false⟩ : ComunidadUniprovincial).EsSupuestoA := by decide
example : ¬ (⟨false, true⟩ : ComunidadUniprovincial).EsSupuestoA := by decide

/-- Una Comunidad que reúne las condiciones del art. 143.1 no necesita el acuerdo del art. 144.a. -/
theorem quien_cumple_el_143_1_no_necesita_el_144_a (c : ComunidadUniprovincial)
    (h : c.reuneLasCondicionesDel1431 = true) : ¬ c.EsSupuestoA := by
  simp [ComunidadUniprovincial.EsSupuestoA, h]

/-- [CE 144.b] Territorio a efectos del supuesto b) del precepto. -/
structure TerritorioSinOrganizacionProvincial where
  /-- ¿Está el territorio integrado en la organización provincial? -/
  integradoEnLaOrganizacionProvincial : Bool
  /-- ¿Se le autoriza o acuerda un Estatuto de autonomía? -/
  estatutoDeAutonomia : Bool
  deriving Repr

/-- [CE 144.b] El supuesto b) es el de un territorio que no está integrado en la organización
provincial: las Cortes autorizan o acuerdan, en su caso, un Estatuto de autonomía. -/
def TerritorioSinOrganizacionProvincial.EsSupuestoB (t : TerritorioSinOrganizacionProvincial) : Prop :=
  t.integradoEnLaOrganizacionProvincial = false ∧ t.estatutoDeAutonomia = true

instance (t : TerritorioSinOrganizacionProvincial) : Decidable t.EsSupuestoB :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨false, true⟩ : TerritorioSinOrganizacionProvincial).EsSupuestoB := by decide
example : ¬ (⟨true, true⟩ : TerritorioSinOrganizacionProvincial).EsSupuestoB := by decide
example : ¬ (⟨false, false⟩ : TerritorioSinOrganizacionProvincial).EsSupuestoB := by decide

/-- Un territorio ya integrado en la organización provincial no es el supuesto b) del art. 144. -/
theorem un_territorio_provincializado_no_es_el_144_b (t : TerritorioSinOrganizacionProvincial)
    (h : t.integradoEnLaOrganizacionProvincial = true) : ¬ t.EsSupuestoB := by
  simp [TerritorioSinOrganizacionProvincial.EsSupuestoB, h]

/-- [CE 144.c] Con la sustitución de la iniciativa local por ley orgánica de las Cortes no hace falta
la iniciativa de las Corporaciones locales del art. 143.2: la sustituye la ley. -/
def SustituyeLaIniciativaLocal : TipoNorma → Prop
  | .leyOrganica => True
  | _ => False

instance : DecidablePred SustituyeLaIniciativaLocal := fun t => by
  cases t <;> simp only [SustituyeLaIniciativaLocal] <;> infer_instance

example : SustituyeLaIniciativaLocal .leyOrganica := by decide
example : ¬ SustituyeLaIniciativaLocal .leyOrdinaria := by decide
example : ¬ SustituyeLaIniciativaLocal .leyAutonomica := by decide

/-- Solo la ley orgánica de las Cortes sustituye la iniciativa local del art. 143.2 ([CE 144.c]). -/
theorem la_iniciativa_local_solo_la_sustituye_una_ley_organica (t : TipoNorma)
    (h : t ≠ .leyOrganica) : ¬ SustituyeLaIniciativaLocal t := by
  cases t <;> simp_all [SustituyeLaIniciativaLocal]

/-- Acuerdo entre Comunidades Autónomas. -/
inductive AcuerdoInterautonomico where
  /-- Convenio para la gestión y prestación de servicios propios. -/
  | convenio
  /-- Acuerdo de cooperación. -/
  | acuerdoDeCooperacion
  deriving Repr, DecidableEq

/-- Un convenio o acuerdo de cooperación entre Comunidades. -/
structure Convenio where
  tipo : AcuerdoInterautonomico
  /-- ¿Los Estatutos han previsto los supuestos, requisitos y términos del convenio? -/
  previstoEnEstatuto : Bool
  /-- ¿Se ha comunicado a las Cortes Generales, en el carácter y con los efectos que el Estatuto
  establece? -/
  comunicadoALasCortes : Bool := false
  deriving Repr

/-- [CE 145.2] Los convenios previstos en los Estatutos exigen la comunicación a las Cortes
Generales en el carácter y con los efectos que el Estatuto determine; en los demás supuestos, los
acuerdos de cooperación necesitan la autorización de las Cortes Generales.

Interpretación: «en los demás supuestos» se lee como los no previstos en los Estatutos, de modo que
también un convenio no previsto necesita autorización.
Caso: dos Comunidades firman un convenio de gestión de servicios que ningún Estatuto prevé: necesita
autorización de las Cortes, aunque sea un convenio y no un acuerdo de cooperación.
Fuente: Sinopsis del art. 145 (https://constitucion.congreso.es/detalle-articulo?numero=145): los
convenios previstos en los Estatutos tienen un régimen «de mera comunicación», y los acuerdos, que el
texto define «de manera puramente residual («en los demás supuestos»)», requieren «autorización previa
de las Cortes Generales»; si un convenio es en realidad un acuerdo, «puede exigirse la correspondiente
autorización parlamentaria estatal». -/
def Convenio.NecesitaAutorizacionDeLasCortes (c : Convenio) : Prop :=
  ¬ (c.tipo = .convenio ∧ c.previstoEnEstatuto = true)

instance (c : Convenio) : Decidable c.NecesitaAutorizacionDeLasCortes :=
  inferInstanceAs (Decidable (¬ (_ ∧ _)))

/-- [CE 145.2] El convenio previsto en el Estatuto exige comunicación a las Cortes Generales, aunque
no necesite autorización. -/
def Convenio.ComunicadoALasCortes (c : Convenio) : Prop :=
  c.tipo = .convenio ∧ c.previstoEnEstatuto = true ∧ c.comunicadoALasCortes = true

instance (c : Convenio) : Decidable c.ComunicadoALasCortes :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : ¬ (⟨.convenio, true, false⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by decide
example : (⟨.convenio, false, false⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by decide
example : (⟨.acuerdoDeCooperacion, true, false⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by
  decide
example : (⟨.convenio, true, true⟩ : Convenio).ComunicadoALasCortes := by decide
/-- Un convenio previsto en el Estatuto pero no comunicado no cumple el art. 145.2. -/
example : ¬ (⟨.convenio, true, false⟩ : Convenio).ComunicadoALasCortes := by decide

/-- Todo acuerdo de cooperación necesita autorización de las Cortes, aunque los Estatutos lo hayan
previsto: la previsión estatutaria solo exonera a los convenios. -/
theorem el_acuerdo_de_cooperacion_siempre_necesita_autorizacion (previsto : Bool) :
    (⟨.acuerdoDeCooperacion, previsto, true⟩ : Convenio).NecesitaAutorizacionDeLasCortes := by
  simp [Convenio.NecesitaAutorizacionDeLasCortes]

/-- El convenio previsto en el Estatuto se comunica a las Cortes: la comunicación no es potestativa
([CE 145.2]). -/
theorem el_convenio_se_comunica_a_las_cortes (c : Convenio)
    (ht : c.tipo = .convenio) (he : c.previstoEnEstatuto = true)
    (hc : c.comunicadoALasCortes = false) : ¬ c.ComunicadoALasCortes := by
  simp [Convenio.ComunicadoALasCortes, ht, he, hc]

/-- Organización territorial que podría admitir o no una federación de Comunidades. -/
structure OrganizacionTerritorial where
  /-- ¿Las Comunidades se agrupan en una federación? -/
  federacionDeComunidades : Bool
  deriving Repr

/-- [CE 145.1] En ningún caso se admitirá la federación de Comunidades Autónomas. -/
def OrganizacionTerritorial.Admisible (o : OrganizacionTerritorial) : Prop :=
  o.federacionDeComunidades = false

instance (o : OrganizacionTerritorial) : Decidable o.Admisible :=
  inferInstanceAs (Decidable (_ = false))

example : (⟨false⟩ : OrganizacionTerritorial).Admisible := by decide
example : ¬ (⟨true⟩ : OrganizacionTerritorial).Admisible := by decide

/-- La federación de Comunidades no se admite en ningún caso: ni por unanimidad de las Comunidades
ni por ley orgánica. -/
theorem la_federacion_no_se_admite_nunca : ¬ (⟨true⟩ : OrganizacionTerritorial).Admisible := by
  decide

/-! ### La asamblea del art. 146 -/

/-- Composición de la asamblea que elabora el proyecto de Estatuto. -/
structure AsambleaDelEstatuto where
  /-- Miembros de la Diputación u órgano interinsular de las provincias afectadas. -/
  miembrosDeLasDiputaciones : Nat
  /-- Diputados y Senadores elegidos en esas provincias. -/
  diputadosYSenadores : Nat
  /-- Miembros que no proceden de ninguna de esas dos representaciones. -/
  ajenos : Nat
  deriving Repr

/-- [CE 146] La asamblea se compone de los miembros de la Diputación u órgano interinsular de las
provincias afectadas y de los Diputados y Senadores elegidos en ellas; no admite otros miembros.

Interpretación: se exige que las dos representaciones tengan algún miembro, porque la asamblea las
compone y una de ellas vacía no compondría nada: es la lectura literal del texto, no una exigencia
añadida.
Caso: una asamblea con 10 miembros de Diputaciones y ningún diputado ni senador no elabora el
proyecto; con una lectura menos exigente, sí.
Fuente: CE 146: la asamblea está «compuesta por los miembros de la Diputación u órgano interinsular
de las provincias afectadas y por los Diputados y Senadores elegidos en ellas», con una «y» conjuntiva
que hace de las dos representaciones componentes de la asamblea; Sinopsis del art. 146
(https://constitucion.congreso.es/detalle-articulo?numero=146), que la reproduce como «una asamblea
integrada por los miembros de las Diputaciones provinciales u órganos interinsulares [...] y por los
diputados y senadores elegidos en ellas», y cita la STC 89/1984, que la califica de «órgano nuevo y
autónomo» respecto de las entidades impulsoras. Ni la Sinopsis ni la STC la formulan expresamente
como regla de composición mínima: es el sentido literal del «y». -/
def AsambleaDelEstatuto.BienCompuesta (a : AsambleaDelEstatuto) : Prop :=
  a.ajenos = 0 ∧ 0 < a.miembrosDeLasDiputaciones ∧ 0 < a.diputadosYSenadores

instance (a : AsambleaDelEstatuto) : Decidable a.BienCompuesta :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : (⟨10, 20, 0⟩ : AsambleaDelEstatuto).BienCompuesta := by decide
example : ¬ (⟨10, 20, 3⟩ : AsambleaDelEstatuto).BienCompuesta := by decide
example : ¬ (⟨10, 0, 0⟩ : AsambleaDelEstatuto).BienCompuesta := by decide

/-- Una asamblea con miembros ajenos a las Diputaciones y a los Diputados y Senadores electos no
sirve para elaborar el proyecto de Estatuto. -/
theorem la_asamblea_no_admite_ajenos (a : AsambleaDelEstatuto) (h : a.ajenos ≠ 0) :
    ¬ a.BienCompuesta := by
  simp [AsambleaDelEstatuto.BienCompuesta, h]

/-- [CE 146] El proyecto de Estatuto elaborado por la asamblea se eleva a las Cortes Generales para
su tramitación como ley. El precepto no fija la clase de ley: la aprobación del Estatuto figura entre
las materias que el art. 81.1 reserva a ley orgánica, que se declara en `Nucleo/Fuentes.lean`. -/
structure ElevacionALasCortes where
  /-- Órgano que recibe el proyecto. -/
  organoQueRecibe : Organo := .cortesGenerales
  /-- ¿Se tramita como ley? -/
  seTramitaComoLey : Bool := false
  deriving Repr

/-- [CE 146] El proyecto se eleva a las Cortes Generales para su tramitación como ley: no lo aprueba
la asamblea ni el Gobierno. -/
def ElevacionALasCortes.Conforme (e : ElevacionALasCortes) : Prop :=
  e.organoQueRecibe = .cortesGenerales ∧ e.seTramitaComoLey = true

instance (e : ElevacionALasCortes) : Decidable e.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨.cortesGenerales, true⟩ : ElevacionALasCortes).Conforme := by decide
example : ¬ (⟨.gobierno, true⟩ : ElevacionALasCortes).Conforme := by decide
example : ¬ (⟨.cortesGenerales, false⟩ : ElevacionALasCortes).Conforme := by decide

/-- El proyecto de Estatuto lo tramita como ley el poder legislativo, no el Gobierno ([CE 146]). -/
theorem el_proyecto_de_estatuto_va_a_las_cortes (e : ElevacionALasCortes)
    (h : e.organoQueRecibe = .gobierno) : ¬ e.Conforme := by
  simp [ElevacionALasCortes.Conforme, h]

/-- [CE 146] [CE 81.1] El proyecto de Estatuto que el art. 146 manda tramitar como ley desemboca en
una ley orgánica: la aprobación de los Estatutos es una de las materias reservadas por el art. 81.1. -/
theorem el_estatuto_se_aprueba_por_ley_organica :
    (Materia.organica .estatutosDeAutonomia).ReservadaALeyOrganica ∧
      ReservaOrganica .leyOrganica := by
  decide

/-! ## Los Estatutos (art. 147) -/

/-- [CE 147.1] Dentro de los términos de la Constitución, el Estatuto es la norma institucional
básica de cada Comunidad y parte integrante del ordenamiento jurídico del Estado. -/
def EsNormaInstitucionalBasica (t : TipoNorma) : Prop := t = .estatutoAutonomia

instance : DecidablePred EsNormaInstitucionalBasica :=
  fun t => inferInstanceAs (Decidable (t = .estatutoAutonomia))

example : EsNormaInstitucionalBasica .estatutoAutonomia := by decide
example : ¬ EsNormaInstitucionalBasica .leyAutonomica := by decide

/-- El Estatuto no es la norma suprema: se dicta «dentro de los términos de la presente
Constitución». -/
theorem el_estatuto_no_es_la_constitucion (t : TipoNorma) (h : EsNormaInstitucionalBasica t) :
    t ≠ .constitucion := by
  rintro rfl
  simp [EsNormaInstitucionalBasica] at h

/-- Una ley autonómica no puede ser la norma institucional básica de la Comunidad. -/
theorem la_ley_autonomica_no_es_norma_basica : ¬ EsNormaInstitucionalBasica .leyAutonomica := by
  decide

/-- Extremos que el Estatuto debe contener. -/
inductive ContenidoEstatuto where
  /-- [CE 147.2.a] Denominación de la Comunidad que mejor corresponda a su identidad histórica. -/
  | denominacion
  /-- [CE 147.2.b] Delimitación de su territorio. -/
  | delimitacionDelTerritorio
  /-- [CE 147.2.c] Denominación, organización y sede de las instituciones autónomas propias. -/
  | institucionesPropias
  /-- [CE 147.2.d] Competencias asumidas y bases para el traspaso de los servicios. -/
  | competenciasYTraspaso
  deriving Repr, DecidableEq

/-- Contenido mínimo del art. 147.2. -/
def contenidoMinimo : List ContenidoEstatuto :=
  [.denominacion, .delimitacionDelTerritorio, .institucionesPropias, .competenciasYTraspaso]

/-- [CE 147.2] Un Estatuto cumple el contenido mínimo si recoge los cuatro extremos: denominación,
territorio, instituciones propias y competencias con las bases del traspaso. -/
def ContieneElMinimo (contenido : List ContenidoEstatuto) : Prop :=
  contieneATodos contenido contenidoMinimo = true

instance (contenido : List ContenidoEstatuto) : Decidable (ContieneElMinimo contenido) :=
  inferInstanceAs (Decidable (_ = true))

example : ContieneElMinimo contenidoMinimo := by decide
example : ¬ ContieneElMinimo [.denominacion, .delimitacionDelTerritorio, .institucionesPropias] := by
  decide
example : ¬ ContieneElMinimo [.denominacion, .institucionesPropias, .competenciasYTraspaso] := by
  decide

/-- Un Estatuto que no delimite el territorio no cumple el art. 147.2, aunque tenga los otros tres
extremos. -/
theorem estatuto_sin_territorio :
    ¬ ContieneElMinimo [.denominacion, .institucionesPropias, .competenciasYTraspaso] := by
  decide

/-- [CE 147.2] Contenido mínimo exigido: cuatro extremos. -/
theorem el_contenido_minimo_tiene_cuatro_extremos : contenidoMinimo.length = 4 := rfl

/-- Una reforma de Estatuto. -/
structure ReformaEstatuto where
  /-- ¿Se sigue el procedimiento establecido en el propio Estatuto? -/
  porElProcedimientoDelEstatuto : Bool
  /-- ¿La aprueban las Cortes Generales? -/
  aprobadaPorLasCortes : Bool
  /-- Norma con que se aprueba. -/
  norma : TipoNorma
  deriving Repr

/-- [CE 147.3] La reforma se ajusta al procedimiento del propio Estatuto y requiere, en todo caso,
la aprobación de las Cortes Generales mediante ley orgánica. -/
def ReformaEstatuto.Valida (r : ReformaEstatuto) : Prop :=
  r.porElProcedimientoDelEstatuto = true ∧ r.aprobadaPorLasCortes = true ∧
    r.norma = .leyOrganica

instance (r : ReformaEstatuto) : Decidable r.Valida := by
  unfold ReformaEstatuto.Valida
  infer_instance

example : (⟨true, true, .leyOrganica⟩ : ReformaEstatuto).Valida := by decide
example : ¬ (⟨false, true, .leyOrganica⟩ : ReformaEstatuto).Valida := by decide
example : ¬ (⟨true, false, .leyOrganica⟩ : ReformaEstatuto).Valida := by decide
example : ¬ (⟨true, true, .leyOrdinaria⟩ : ReformaEstatuto).Valida := by decide

/-- Sin acuerdo de las Cortes Generales no hay reforma de Estatuto, aunque la Comunidad siga su
propio procedimiento. -/
theorem sin_las_cortes_no_hay_reforma (r : ReformaEstatuto)
    (h : r.aprobadaPorLasCortes = false) : ¬ r.Valida := by
  simp [ReformaEstatuto.Valida, h]

/-- La Comunidad no puede reformar su Estatuto por sí sola: hace falta la ley orgánica de las
Cortes. -/
theorem la_comunidad_no_reforma_su_estatuto_sola (r : ReformaEstatuto)
    (h : r.norma = .leyAutonomica) : ¬ r.Valida := by
  simp [ReformaEstatuto.Valida, h]

/-! ## Las materias de los arts. 148.1 y 149.1 -/

/-- Materias en las que las Comunidades Autónomas pueden asumir competencias ([CE 148.1]). -/
inductive Materia148 where
  /-- [CE 148.1] 1.ª Organización de sus instituciones de autogobierno. -/
  | institucionesDeAutogobierno
  /-- 2.ª Alteraciones de los términos municipales y funciones del Estado sobre las Corporaciones
  locales cuya transferencia autorice la legislación de Régimen Local. -/
  | terminosMunicipales
  /-- 3.ª Ordenación del territorio, urbanismo y vivienda. -/
  | ordenacionDelTerritorio
  /-- 4.ª Obras públicas de interés de la Comunidad en su propio territorio. -/
  | obrasPublicas
  /-- 5.ª Ferrocarriles, carreteras y transportes cuyo itinerario se desarrolle íntegramente en el
  territorio de la Comunidad. -/
  | ferrocarrilesYCable
  /-- 6.ª Puertos de refugio, deportivos y los que no desarrollen actividades comerciales. -/
  | puertosDeportivos
  /-- 7.ª Agricultura y ganadería, de acuerdo con la ordenación general de la economía. -/
  | agriculturaYGanaderia
  /-- 8.ª Montes y aprovechamientos forestales. -/
  | montes
  /-- 9.ª Gestión en materia de protección del medio ambiente. -/
  | medioAmbiente
  /-- 10.ª Aprovechamientos hidráulicos, canales y regadíos de interés de la Comunidad; aguas
  minerales y termales. -/
  | aprovechamientosHidraulicos
  /-- 11.ª Pesca en aguas interiores, marisqueo, acuicultura, caza y pesca fluvial. -/
  | pescaYCaza
  /-- 12.ª Ferias interiores. -/
  | feriasInteriores
  /-- 13.ª Fomento del desarrollo económico dentro de la política económica nacional. -/
  | fomentoDelDesarrollo
  /-- 14.ª Artesanía. -/
  | artesania
  /-- 15.ª Museos, bibliotecas y conservatorios de música de interés para la Comunidad. -/
  | museosYBibliotecas
  /-- 16.ª Patrimonio monumental de interés de la Comunidad. -/
  | patrimonioMonumental
  /-- 17.ª Fomento de la cultura, de la investigación y de la enseñanza de la lengua propia. -/
  | fomentoDeLaCultura
  /-- 18.ª Promoción y ordenación del turismo en su ámbito territorial. -/
  | turismo
  /-- 19.ª Promoción del deporte y del ocio. -/
  | deporteYOcio
  /-- 20.ª Asistencia social. -/
  | asistenciaSocial
  /-- 21.ª Sanidad e higiene. -/
  | sanidadEHigiene
  /-- 22.ª Vigilancia y protección de sus edificios e instalaciones y coordinación de las policías
  locales en los términos de una ley orgánica. -/
  | vigilanciaDeEdificios
  deriving Repr, DecidableEq

/-- Las veintidós materias del art. 148.1, en el orden del precepto. -/
def materias148 : List Materia148 :=
  [.institucionesDeAutogobierno, .terminosMunicipales, .ordenacionDelTerritorio, .obrasPublicas,
    .ferrocarrilesYCable, .puertosDeportivos, .agriculturaYGanaderia, .montes, .medioAmbiente,
    .aprovechamientosHidraulicos, .pescaYCaza, .feriasInteriores, .fomentoDelDesarrollo, .artesania,
    .museosYBibliotecas, .patrimonioMonumental, .fomentoDeLaCultura, .turismo, .deporteYOcio,
    .asistenciaSocial, .sanidadEHigiene, .vigilanciaDeEdificios]

/-- [CE 148.1] La lista de materias asumibles tiene veintidós apartados. -/
theorem el_148_1_enumera_veintidos_materias : materias148.length = 22 := rfl

/-- [CE 148.1] El tipo no se deja ninguna materia del precepto. -/
theorem todas_las_materias_del_148_1_estan (m : Materia148) : estaEn m materias148 = true := by
  cases m <;> decide

/-- Materias sobre las que el Estado tiene competencia exclusiva ([CE 149.1]). Las letras que el texto
divide en funciones —11.ª, 13.ª, 16.ª, 17.ª, 18.ª y 30.ª— se modelan como una sub-materia por función,
para no darles un alcance único. -/
inductive Materia149 where
  /-- 1.ª Condiciones básicas de igualdad en el ejercicio de los derechos y deberes. -/
  | condicionesBasicasIgualdad
  /-- 2.ª Nacionalidad, inmigración, emigración, extranjería y asilo. -/
  | nacionalidadEInmigracion
  /-- 3.ª Relaciones internacionales. -/
  | relacionesInternacionales
  /-- 4.ª Defensa y Fuerzas Armadas. -/
  | defensa
  /-- 5.ª Administración de Justicia. -/
  | administracionDeJusticia
  /-- 6.ª Legislación mercantil, penal y penitenciaria; legislación procesal. -/
  | legislacionMercantilPenal
  /-- 7.ª Legislación laboral, sin perjuicio de su ejecución por las Comunidades. -/
  | legislacionLaboral
  /-- 8.ª Legislación civil, sin perjuicio de los derechos civiles forales o especiales. -/
  | legislacionCivil
  /-- 9.ª Propiedad intelectual e industrial. -/
  | propiedadIntelectualEIndustrial
  /-- 10.ª Régimen aduanero y arancelario; comercio exterior. -/
  | regimenAduanero
  /-- 11.ª, primera parte: sistema monetario, divisas, cambio y convertibilidad. -/
  | sistemaMonetario
  /-- 11.ª, segunda parte: bases de la ordenación de crédito, banca y seguros. -/
  | basesDeCreditoBancaYSeguros
  /-- 12.ª, primera parte: legislación sobre pesas y medidas. -/
  | pesasYMedidas
  /-- 12.ª, segunda parte: determinación de la hora oficial. -/
  | horaOficial
  /-- 13.ª, primera parte: bases de la planificación general de la actividad económica. -/
  | basesDeLaPlanificacionEconomica
  /-- 13.ª, segunda parte: coordinación general de esa planificación. -/
  | coordinacionDeLaPlanificacionEconomica
  /-- 14.ª Hacienda general y Deuda del Estado. -/
  | haciendaGeneralYDeuda
  /-- 15.ª Fomento y coordinación general de la investigación científica y técnica. -/
  | investigacionCientifica
  /-- 16.ª, primera parte: sanidad exterior. -/
  | sanidadExterior
  /-- 16.ª, segunda parte: bases y coordinación general de la sanidad. -/
  | basesYCoordinacionDeLaSanidad
  /-- 16.ª, tercera parte: legislación sobre productos farmacéuticos. -/
  | productosFarmaceuticos
  /-- 17.ª, primera parte: legislación básica de la Seguridad Social. -/
  | legislacionBasicaDeLaSeguridadSocial
  /-- 17.ª, segunda parte: régimen económico de la Seguridad Social. -/
  | regimenEconomicoDeLaSeguridadSocial
  /-- 18.ª, primera parte: bases del régimen jurídico de las Administraciones públicas y del régimen
  estatutario de sus funcionarios. -/
  | basesDelRegimenJuridicoDeLasAdministraciones
  /-- 18.ª, segunda parte: procedimiento administrativo común, sin perjuicio de las especialidades
  derivadas de la organización propia de las Comunidades. -/
  | procedimientoAdministrativoComun
  /-- 18.ª, tercera parte: legislación sobre expropiación forzosa. -/
  | expropiacionForzosa
  /-- 18.ª, cuarta parte: legislación básica sobre contratos y concesiones administrativas y sobre el
  sistema de responsabilidad de todas las Administraciones públicas. -/
  | legislacionBasicaSobreContratosYResponsabilidad
  /-- 19.ª Pesca marítima, sin perjuicio de las competencias autonómicas en la ordenación del
  sector. -/
  | pescaMaritima
  /-- 20.ª Marina mercante, puertos y aeropuertos de interés general, espacio aéreo, meteorología y
  matrícula de aeronaves. -/
  | marinaMercante
  /-- 21.ª Ferrocarriles y transportes que transcurran por más de una Comunidad; régimen general de
  comunicaciones; tráfico; correos y telecomunicaciones. -/
  | ferrocarrilesYTransportes
  /-- 22.ª Recursos hidráulicos que discurran por más de una Comunidad; instalaciones eléctricas que
  afecten a otra Comunidad. -/
  | recursosHidraulicos
  /-- 23.ª Legislación básica sobre protección del medio ambiente y sobre montes y vías pecuarias. -/
  | medioAmbiente
  /-- 24.ª Obras públicas de interés general o que afecten a más de una Comunidad. -/
  | obrasPublicas
  /-- 25.ª Bases del régimen minero y energético. -/
  | regimenMineroYEnergia
  /-- 26.ª Régimen de producción, comercio, tenencia y uso de armas y explosivos. -/
  | armasYExplosivos
  /-- 27.ª Normas básicas del régimen de prensa, radio y televisión y de los medios de comunicación
  social. -/
  | mediosDeComunicacion
  /-- 28.ª, primera parte: defensa del patrimonio cultural, artístico y monumental español contra la
  exportación y la expoliación. -/
  | defensaDelPatrimonioCultural
  /-- 28.ª, segunda parte: museos, bibliotecas y archivos de titularidad estatal, sin perjuicio de su
  gestión por las Comunidades. -/
  | museosBibliotecasYArchivosEstatales
  /-- 29.ª Seguridad pública, sin perjuicio de las policías autonómicas. -/
  | seguridadPublica
  /-- 30.ª, primera parte: regulación de las condiciones de obtención, expedición y homologación de
  títulos académicos y profesionales. -/
  | titulosAcademicos
  /-- 30.ª, segunda parte: normas básicas para el desarrollo del art. 27. -/
  | normasBasicasParaElDesarrolloDel27
  /-- 31.ª Estadística para fines estatales. -/
  | estadistica
  /-- 32.ª Autorización de consultas populares por vía de referéndum. -/
  | consultasPopulares
  deriving Repr, DecidableEq

/-- Las cuarenta y dos sub-materias del art. 149.1, en el orden del precepto. -/
def materias149 : List Materia149 :=
  [.condicionesBasicasIgualdad, .nacionalidadEInmigracion, .relacionesInternacionales, .defensa,
    .administracionDeJusticia, .legislacionMercantilPenal, .legislacionLaboral, .legislacionCivil,
    .propiedadIntelectualEIndustrial, .regimenAduanero, .sistemaMonetario,
    .basesDeCreditoBancaYSeguros, .pesasYMedidas, .horaOficial, .basesDeLaPlanificacionEconomica,
    .coordinacionDeLaPlanificacionEconomica, .haciendaGeneralYDeuda, .investigacionCientifica,
    .sanidadExterior, .basesYCoordinacionDeLaSanidad, .productosFarmaceuticos,
    .legislacionBasicaDeLaSeguridadSocial, .regimenEconomicoDeLaSeguridadSocial,
    .basesDelRegimenJuridicoDeLasAdministraciones, .procedimientoAdministrativoComun,
    .expropiacionForzosa, .legislacionBasicaSobreContratosYResponsabilidad, .pescaMaritima,
    .marinaMercante, .ferrocarrilesYTransportes, .recursosHidraulicos, .medioAmbiente, .obrasPublicas,
    .regimenMineroYEnergia, .armasYExplosivos, .mediosDeComunicacion, .defensaDelPatrimonioCultural,
    .museosBibliotecasYArchivosEstatales, .seguridadPublica, .titulosAcademicos,
    .normasBasicasParaElDesarrolloDel27, .estadistica, .consultasPopulares]

/-- Letra del art. 149.1 de la que procede cada sub-materia. -/
def letra149 : Materia149 → Nat
  | .condicionesBasicasIgualdad => 1
  | .nacionalidadEInmigracion => 2
  | .relacionesInternacionales => 3
  | .defensa => 4
  | .administracionDeJusticia => 5
  | .legislacionMercantilPenal => 6
  | .legislacionLaboral => 7
  | .legislacionCivil => 8
  | .propiedadIntelectualEIndustrial => 9
  | .regimenAduanero => 10
  | .sistemaMonetario => 11
  | .basesDeCreditoBancaYSeguros => 11
  | .pesasYMedidas => 12
  | .horaOficial => 12
  | .basesDeLaPlanificacionEconomica => 13
  | .coordinacionDeLaPlanificacionEconomica => 13
  | .haciendaGeneralYDeuda => 14
  | .investigacionCientifica => 15
  | .sanidadExterior => 16
  | .basesYCoordinacionDeLaSanidad => 16
  | .productosFarmaceuticos => 16
  | .legislacionBasicaDeLaSeguridadSocial => 17
  | .regimenEconomicoDeLaSeguridadSocial => 17
  | .basesDelRegimenJuridicoDeLasAdministraciones => 18
  | .procedimientoAdministrativoComun => 18
  | .expropiacionForzosa => 18
  | .legislacionBasicaSobreContratosYResponsabilidad => 18
  | .pescaMaritima => 19
  | .marinaMercante => 20
  | .ferrocarrilesYTransportes => 21
  | .recursosHidraulicos => 22
  | .medioAmbiente => 23
  | .obrasPublicas => 24
  | .regimenMineroYEnergia => 25
  | .armasYExplosivos => 26
  | .mediosDeComunicacion => 27
  | .defensaDelPatrimonioCultural => 28
  | .museosBibliotecasYArchivosEstatales => 28
  | .seguridadPublica => 29
  | .titulosAcademicos => 30
  | .normasBasicasParaElDesarrolloDel27 => 30
  | .estadistica => 31
  | .consultasPopulares => 32

/-- [CE 149.1] El precepto enumera treinta y dos letras: las cuarenta y dos sub-materias del modelo se
reparten en esas treinta y dos. -/
theorem el_149_1_tiene_treinta_y_dos_letras :
    (materias149.map letra149).eraseDups.length = 32 := by
  decide

/-- [CE 149.1] Las letras que el texto divide en funciones dan cuarenta y tres sub-materias: once más
que las treinta y dos letras. -/
theorem el_149_1_da_cuarenta_y_tres_submaterias : materias149.length = 43 := rfl

/-- [CE 149.1] El tipo no se deja ninguna materia del precepto. -/
theorem todas_las_materias_del_149_1_estan (m : Materia149) : estaEn m materias149 = true := by
  cases m <;> decide

/-- [CE 149.1] Alcance con que cada letra del art. 149.1 atribuye la materia al Estado. -/
inductive Alcance149 where
  /-- Competencia exclusiva entera: la letra no llama a la Comunidad (2.ª a 5.ª, 10.ª, 14.ª, 20.ª a
  22.ª, 24.ª, 26.ª y 31.ª) ni las sub-materias que el texto nombra sin más —la sanidad exterior, la
  coordinación general de la 13.ª y la defensa del patrimonio de la primera parte de la 28.ª—, con los
  límites territoriales o de interés general que alguna de ellas lleva dentro (20.ª a 22.ª y 24.ª). -/
  | exclusivaPlena
  /-- Legislación estatal plena, «sin perjuicio de su ejecución» o de su gestión por las Comunidades
  (7.ª, 9.ª, la primera parte de la 12.ª y la segunda de la 28.ª). -/
  | legislacionEstatalEjecucionAutonomica
  /-- Bases o legislación básica del Estado, con desarrollo legislativo y ejecución autonómicos
  posibles (1.ª, 11.ª, 13.ª, 15.ª, 16.ª, 17.ª, 18.ª, 23.ª, 25.ª, 27.ª y 30.ª). -/
  | basesEstatalesDesarrolloYEjecucionAutonomicos
  /-- Competencia estatal con salvedad expresa a favor de la Comunidad (6.ª, 8.ª, 19.ª y 29.ª). -/
  | exclusivaConSalvedadAutonomica
  /-- El Estado no conserva la legislación sobre la materia: solo una función ejecutiva concreta, la que
  la letra nombra (la determinación de la hora oficial en la 12.ª y la autorización de la convocatoria
  de consultas populares en la 32.ª). -/
  | soloFuncionEjecutivaEstatal
  deriving Repr, DecidableEq

/-- [CE 149.1] Alcance de cada una de las cuarenta y tres sub-materias, letra por letra.

Interpretación: las letras que el texto divide en funciones no reciben un alcance único. La 11.ª es
sistema monetario (competencia entera) y bases de la ordenación de crédito, banca y seguros; la 12.ª es
legislación sobre pesas y medidas, con ejecución autonómica, y determinación de la hora oficial, que es
una función ejecutiva concreta del Estado; la 16.ª es sanidad exterior (entera), bases y coordinación
general de la sanidad y legislación sobre productos farmacéuticos (legislación estatal con ejecución
autonómica); la 17.ª es legislación básica de la Seguridad Social y régimen económico de la misma; la
18.ª mezcla bases (régimen jurídico de las Administraciones, contratos y responsabilidad) con
legislación completa (procedimiento administrativo común y expropiación forzosa); la 28.ª mezcla la
defensa del patrimonio contra la exportación y la expoliación, que es competencia entera, con los
museos, bibliotecas y archivos de titularidad estatal, que se llevan «sin perjuicio de su gestión» por
las Comunidades; la 30.ª mezcla la regulación completa de los títulos académicos con las normas básicas
del art. 27; y la 13.ª, las bases con la coordinación general, que es función estatal propia. La 32.ª
solo reserva al Estado la autorización de la convocatoria, que es una función ejecutiva y no una
potestad legislativa.
Caso: una Comunidad que pretendiera normar sobre la convertibilidad de divisas (11.ª) no tiene título:
el sistema monetario es del Estado entero, y lo mismo la sanidad exterior y la legislación sobre
productos farmacéuticos; en cambio, en las bases de crédito, banca y seguros y en las bases de la
sanidad desarrolla y ejecuta si su Estatuto lo asume. Y si su Estatuto asume la materia, la Comunidad
puede legislar sobre consultas populares por vía de referéndum y sobre la hora oficial, pero la
autorización de la convocatoria y la determinación de la hora siguen siendo del Estado.
Fuente: texto del art. 149.1; Sinopsis del art. 149
(https://constitucion.congreso.es/detalle-articulo?numero=149): las materias que «únicamente mencionan
la materia» son exclusivas totales, las letras 16.ª, 17.ª y 25.ª aparecen como mezcla de bases y una
función ejecutiva específica dentro de las «divisiones funcionales de carácter parcial», y «en otros el
Estado se reserva solamente funciones ejecutivas concretas: así ocurre en la autorización de consultas
populares (p. ej., ap. 32) y en la determinación de la hora oficial (p. ej., ap. 12)». Para el régimen
económico de la Seguridad Social la Sinopsis no precisa el alcance: como el texto no lo califica de
básico y la letra dice «sin perjuicio de la ejecución de sus servicios por las Comunidades Autónomas»,
se lee como legislación estatal con ejecución autonómica. La lectura alternativa de la 32.ª —que el
Estado pueda además regular el régimen general del referéndum— no se modela aquí, porque el precepto
solo le reserva la autorización.

Interpretación: la 1.ª no es una letra de «bases» en el sentido de legislación básica: su ámbito es el
de los derechos y deberes constitucionales en sus aspectos básicos o esenciales, no el de la materia en
que se insertan, de modo que el Estado no puede atraer hacia sí una materia entera so pretexto de la
igualdad. El modelo la asigna a `basesEstatalesDesarrolloYEjecucionAutonomicos` porque la tipología no
tiene una quinta categoría, pero el alcance que describe no es el de una ley de bases.
Caso: una ley estatal que regulara las facultades y obligaciones de la propiedad del suelo a efectos
urbanísticos invocando el art. 149.1.1.ª no está amparada por la letra, porque la ordenación del
urbanismo es de la Comunidad; sí lo está la que fijara las condiciones básicas del ejercicio de los
derechos de los propietarios.
Fuente: STC 61/1997, FJ 7 (BOE-T-1997-8872): las condiciones básicas «no son sinónimo de “legislación
básica”, “bases” o “normas básicas”», y «no es la materia la que exige la igualdad de regulación, sino
tan sólo los derechos y deberes constitucionales en sus aspectos básicos o esenciales».

Interpretación: la 15.ª no reserva al Estado legislación alguna, ni siquiera básica: le atribuye
únicamente el fomento y la coordinación general de la investigación científica y técnica, que son
funciones concurrentes con las de la Comunidad y no absorben la materia. El modelo la asigna a
`basesEstatalesDesarrolloYEjecucionAutonomicos` por la misma falta de categoría propia; lo que describe
no es una potestad legislativa estatal.
Caso: una ley autonómica de fomento de la investigación no espera bases estatales, y una subvención
estatal de fomento no desplaza la competencia de la Comunidad, que puede cofinanciar e investigar en su
territorio; en cambio, la coordinación general del Estado sí alcanza a fijar programas y registros
comunes, sin vaciar la competencia autonómica.
Fuente: STC 90/1992, FJ 2 (BOE núm. 169, de 15 de julio de 1992): «en el art. 149.1.15.ª C.E. no se ha
reservado al Estado ninguna competencia legislativa, ni siquiera básica, por cuanto se le ha atribuido
únicamente el “fomento y coordinación general de la investigación científica y técnica”».

Interpretación: la 9.ª y la primera parte de la 12.ª reservan al Estado la legislación sobre la materia
—«las facultades normativas en su integridad» en metrología—, pero no excluyen la ejecución autonómica,
y por eso no son `exclusivaPlena`; la segunda parte de la 28.ª deja expresamente la gestión de los
museos, bibliotecas y archivos de titularidad estatal a las Comunidades, que es ejecución y no potestad
legislativa.
Caso: el Registro de la Propiedad Intelectual y la inspección metrológica los lleva la Comunidad que los
ha asumido, mientras la ley sobre propiedad intelectual y la que fija las unidades legales son del
Estado; el museo de titularidad estatal lo gestiona la Comunidad, pero la ley de museos no se comparte.
Fuente: STC 196/1997, que atribuye al Estado la potestad legislativa sobre propiedad intelectual,
«potestad que ha de ser entendida en sentido material», y deja la ejecución a la Comunidad; SSTC
100/1991, 236/1991 y 103/1999, FJ 6: en pesas y medidas se atribuyen al Estado «las facultades
normativas en su integridad» y a la Comunidad «la ejecución de la legislación estatal»; STC 17/1991:
los museos, archivos y bibliotecas de titularidad estatal, «sin perjuicio de su gestión» por las
Comunidades. -/
def alcance149 : Materia149 → Alcance149
  | .condicionesBasicasIgualdad => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .nacionalidadEInmigracion => .exclusivaPlena
  | .relacionesInternacionales => .exclusivaPlena
  | .defensa => .exclusivaPlena
  | .administracionDeJusticia => .exclusivaPlena
  | .legislacionMercantilPenal => .exclusivaConSalvedadAutonomica
  | .legislacionLaboral => .legislacionEstatalEjecucionAutonomica
  | .legislacionCivil => .exclusivaConSalvedadAutonomica
  | .propiedadIntelectualEIndustrial => .legislacionEstatalEjecucionAutonomica
  | .regimenAduanero => .exclusivaPlena
  | .sistemaMonetario => .exclusivaPlena
  | .basesDeCreditoBancaYSeguros => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .pesasYMedidas => .legislacionEstatalEjecucionAutonomica
  | .horaOficial => .soloFuncionEjecutivaEstatal

  | .basesDeLaPlanificacionEconomica => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .coordinacionDeLaPlanificacionEconomica => .exclusivaPlena
  | .haciendaGeneralYDeuda => .exclusivaPlena
  | .investigacionCientifica => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .sanidadExterior => .exclusivaPlena
  | .basesYCoordinacionDeLaSanidad => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .productosFarmaceuticos => .legislacionEstatalEjecucionAutonomica
  | .legislacionBasicaDeLaSeguridadSocial => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .regimenEconomicoDeLaSeguridadSocial => .legislacionEstatalEjecucionAutonomica
  | .basesDelRegimenJuridicoDeLasAdministraciones => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .procedimientoAdministrativoComun => .legislacionEstatalEjecucionAutonomica
  | .expropiacionForzosa => .legislacionEstatalEjecucionAutonomica
  | .legislacionBasicaSobreContratosYResponsabilidad =>
    .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .pescaMaritima => .exclusivaConSalvedadAutonomica
  | .marinaMercante => .exclusivaPlena
  | .ferrocarrilesYTransportes => .exclusivaPlena
  | .recursosHidraulicos => .exclusivaPlena
  | .medioAmbiente => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .obrasPublicas => .exclusivaPlena
  | .regimenMineroYEnergia => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .armasYExplosivos => .exclusivaPlena
  | .mediosDeComunicacion => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .defensaDelPatrimonioCultural => .exclusivaPlena
  | .museosBibliotecasYArchivosEstatales => .legislacionEstatalEjecucionAutonomica
  | .seguridadPublica => .exclusivaConSalvedadAutonomica
  | .titulosAcademicos => .legislacionEstatalEjecucionAutonomica
  | .normasBasicasParaElDesarrolloDel27 => .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .estadistica => .exclusivaPlena
  | .consultasPopulares => .soloFuncionEjecutivaEstatal

/-- [CE 149.1] Las sub-materias de competencia exclusiva entera del Estado. -/
def materias149Exclusivas : List Materia149 :=
  [.nacionalidadEInmigracion, .relacionesInternacionales, .defensa, .administracionDeJusticia,
    .regimenAduanero, .sistemaMonetario, .coordinacionDeLaPlanificacionEconomica, .haciendaGeneralYDeuda,
    .sanidadExterior, .marinaMercante, .ferrocarrilesYTransportes, .recursosHidraulicos, .obrasPublicas,
    .armasYExplosivos, .defensaDelPatrimonioCultural, .estadistica]

/-- [CE 149.1] Las sub-materias en que el Estado solo fija bases o legislación básica. -/
def materias149DeBases : List Materia149 :=
  [.condicionesBasicasIgualdad, .basesDeCreditoBancaYSeguros, .basesDeLaPlanificacionEconomica,
    .investigacionCientifica, .basesYCoordinacionDeLaSanidad, .legislacionBasicaDeLaSeguridadSocial,
    .basesDelRegimenJuridicoDeLasAdministraciones, .legislacionBasicaSobreContratosYResponsabilidad,
    .medioAmbiente, .regimenMineroYEnergia, .mediosDeComunicacion, .normasBasicasParaElDesarrolloDel27]

/-- [CE 149.1] Las sub-materias en que el Estado conserva la legislación entera y la Comunidad ejecuta
o gestiona: la 7.ª («sin perjuicio de su ejecución por los órganos de las Comunidades Autónomas»), la
9.ª, la primera parte de la 12.ª y la segunda de la 28.ª («sin perjuicio de su gestión por parte de las
Comunidades Autónomas»). -/
def materias149ConLegislacionYEjecucionAutonomica : List Materia149 :=
  [.legislacionLaboral, .propiedadIntelectualEIndustrial, .regimenEconomicoDeLaSeguridadSocial,
    .productosFarmaceuticos, .procedimientoAdministrativoComun, .expropiacionForzosa, .pesasYMedidas,
    .museosBibliotecasYArchivosEstatales]

/-- [CE 149.1] Las sub-materias en que el Estado solo conserva una función ejecutiva concreta y no la
legislación. -/
def materias149SoloFuncionEjecutiva : List Materia149 := [.horaOficial, .consultasPopulares]

example : materias149Exclusivas.length = 16 := by decide
example : materias149DeBases.length = 12 := by decide
example : materias149ConLegislacionYEjecucionAutonomica.length = 8 := by decide
example : materias149SoloFuncionEjecutiva.length = 2 := by decide

/-- [CE 149.1] Cada lista tiene el alcance que anuncia: las dieciséis exclusivas son todas de
competencia entera y las ocho de la 7.ª, 9.ª, 12.ª y 28.ª son todas de legislación estatal con
ejecución autonómica. -/
example : (materias149Exclusivas.map alcance149).eraseDups = [.exclusivaPlena] := by decide
example : (materias149ConLegislacionYEjecucionAutonomica.map alcance149).eraseDups =
    [.legislacionEstatalEjecucionAutonomica] := by decide

/-- [CE 149.1] 9.ª y 12.ª: ni la propiedad intelectual e industrial ni las pesas y medidas son
competencia entera; en las dos el Estado conserva la legislación y la Comunidad ejecuta (STC 196/1997;
SSTC 100/1991, 236/1991 y 103/1999, FJ 6). -/
example : alcance149 .propiedadIntelectualEIndustrial = .legislacionEstatalEjecucionAutonomica ∧
    alcance149 .pesasYMedidas = .legislacionEstatalEjecucionAutonomica := by decide
/-- [CE 149.1] 28.ª: la defensa del patrimonio contra la exportación y la expoliación es del Estado
entero; los museos, bibliotecas y archivos de titularidad estatal, no (STC 17/1991). -/
example : alcance149 .defensaDelPatrimonioCultural = .exclusivaPlena ∧
    alcance149 .museosBibliotecasYArchivosEstatales = .legislacionEstatalEjecucionAutonomica := by
  decide

example : alcance149 .sanidadExterior = .exclusivaPlena := by decide
example : alcance149 .defensa = .exclusivaPlena := by decide
example : alcance149 .legislacionCivil = .exclusivaConSalvedadAutonomica := by decide
example : alcance149 .legislacionLaboral = .legislacionEstatalEjecucionAutonomica := by decide

/-- [CE 149.1] 11.ª: el sistema monetario no es de bases; solo las bases de la ordenación de crédito,
banca y seguros dejan desarrollo a la Comunidad. -/
example : alcance149 .sistemaMonetario = .exclusivaPlena ∧
    alcance149 .basesDeCreditoBancaYSeguros = .basesEstatalesDesarrolloYEjecucionAutonomicos := by
  decide
/-- [CE 149.1] 16.ª: la sanidad exterior es del Estado entero; la sanidad interior, de bases. -/
example : alcance149 .productosFarmaceuticos = .legislacionEstatalEjecucionAutonomica ∧
    alcance149 .basesYCoordinacionDeLaSanidad = .basesEstatalesDesarrolloYEjecucionAutonomicos := by
  decide
/-- [CE 149.1] 18.ª: el procedimiento administrativo común y la expropiación forzosa son legislación
estatal completa; el régimen jurídico de las Administraciones, solo bases. -/
example : alcance149 .procedimientoAdministrativoComun = .legislacionEstatalEjecucionAutonomica ∧
    alcance149 .basesDelRegimenJuridicoDeLasAdministraciones =
      .basesEstatalesDesarrolloYEjecucionAutonomicos := by
  decide

/-- [CE 149.1] El alcance no es el mismo para todas las sub-materias: la competencia exclusiva entera
solo alcanza a dieciséis de ellas. -/
theorem el_149_1_no_atribuye_lo_mismo_a_todas_las_materias :
    alcance149 .defensa = .exclusivaPlena ∧
      alcance149 .medioAmbiente = .basesEstatalesDesarrolloYEjecucionAutonomicos := by
  decide

/-- Materias de los arts. 148.1 (22) y 149.1 (32), y las que no están en ninguna de las dos
listas. -/
inductive Materia where
  /-- Materia enumerada en el art. 148.1. -/
  | del148 (m : Materia148)
  /-- Materia enumerada en el art. 149.1. -/
  | del149 (m : Materia149)
  /-- Materia no enumerada en ninguna de las dos listas. -/
  | noEnumerada
  deriving Repr, DecidableEq

/-- Situación de una materia en el reparto: qué asume el Estatuto de la Comunidad y si concurre el
supuesto que la letra del art. 149.1 exige para que el Estado tenga título. -/
structure Reparto where
  materia : Materia
  /-- ¿La ha asumido el Estatuto de la Comunidad? -/
  asumida : Bool
  /-- ¿Concurre el supuesto que la letra del art. 149.1 añade a la materia del art. 148.1 (interés
  general, afección a más de una Comunidad, titularidad estatal, pesca marítima, seguridad pública)?
  Sin él, el Estado no tiene título sobre la materia. -/
  alcanzaLoEstatal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 148.1] [CE 149.1] Título que el Estado conserva sobre la materia que el art. 148.1 permite
asumir. Donde el art. 149.1 vuelve sobre la materia, la Comunidad no la tiene en exclusiva: el
Estado conserva el alcance de esa letra y su norma prevalece ([CE 149.3]). Donde no lo hay, la
materia asumida es de la exclusiva competencia de la Comunidad.

Interpretación: las letras del art. 149.1 que vuelven sobre una materia del art. 148.1 lo hacen solo
cuando concurre el supuesto que ellas mismas añaden —interés general o afección a más de una
Comunidad, en las obras públicas (24.ª), los ferrocarriles y transportes (21.ª), las aguas (22.ª) y
los puertos (20.ª); pesca marítima y no fluvial (19.ª); la titularidad estatal de los museos,
bibliotecas y archivos y la defensa del patrimonio contra la exportación y la expoliación (28.ª);
seguridad pública del 29.ª—. Ese
supuesto entra como dato en `Reparto.alcanzaLoEstatal`: sin él, el Estado no tiene título sobre la
materia y el art. 148.1 se queda entero.
Caso: una autovía cuyo itinerario va entero por Galicia (art. 148.1.5.ª) no tiene prevalencia
estatal: sin el dato, el Estado no tiene título sobre ella y es de la exclusiva competencia de la
Comunidad; una carretera que pasa por Galicia y Asturias sí lo tiene (art. 149.1.21.ª).
Fuente: CE 148.1.4.ª («obras públicas de interés de la Comunidad Autónoma en su propio territorio»)
frente a 149.1.24.ª («de interés general o cuya realización afecte a más de una Comunidad»);
148.1.5.ª frente a 149.1.21.ª («que transcurran por el territorio de más de una Comunidad»);
148.1.10.ª frente a 149.1.22.ª («cuando las aguas discurran por más de una Comunidad»); 148.1.11.ª
frente a 149.1.19.ª («pesca marítima»); 148.1.15.ª y 16.ª frente a 149.1.28.ª. Sinopsis del art. 148
(https://constitucion.congreso.es/detalle-articulo?numero=148): es necesaria «una lectura
sistemática» de los arts. 148 y 149, con el ejemplo de las obras públicas del 149.1.24.ª.

Interpretación: el art. 148.1.9.ª solo permite asumir la «gestión» en protección del medio ambiente,
no el desarrollo legislativo; la potestad de dictar «normas adicionales de protección» viene del
art. 149.1.23.ª y se modela en `Materia149.medioAmbiente`, no aquí.
Caso: una Comunidad cuyo Estatuto solo asume el art. 148.1.9.ª ejecuta la ley estatal y no puede
dictar una ley propia de desarrollo; con `basesEstatalesDesarrolloYEjecucionAutonomicos` el modelo
le daba `desarrollo = .comunidad`.
Fuente: CE 148.1.9.ª («La gestión en materia de protección del medio ambiente») y 149.1.23.ª.

Fricción: el art. 148.1.17.ª agrupa el fomento de la cultura, el de la investigación y la enseñanza
de la lengua propia, mientras que el art. 149.1.15.ª reserva al Estado el «fomento y coordinación
general de la investigación científica y técnica». Con una sola entrada para las tres, el modelo no
da título estatal sobre la 17.ª y la declara exclusiva de la Comunidad; la coordinación estatal se
modela aparte, en `Materia149.investigacionCientifica`.
Caso: una ley autonómica de fomento de la investigación y otra de fomento del turismo dan el mismo
resultado, aunque en la primera el Estado conserva la coordinación general.
Fuente: CE 148.1.17.ª y 149.1.15.ª. -/
def alcanceDelEstadoSobre148 (alcanzaLoEstatal : Bool) : Materia148 → Option Alcance149
  | .institucionesDeAutogobierno => none
  | .terminosMunicipales => some .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .ordenacionDelTerritorio => none
  | .obrasPublicas => if alcanzaLoEstatal then some .exclusivaPlena else none
  | .ferrocarrilesYCable => if alcanzaLoEstatal then some .exclusivaPlena else none
  | .puertosDeportivos => if alcanzaLoEstatal then some .exclusivaPlena else none
  | .agriculturaYGanaderia => some .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .montes => some .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .medioAmbiente => some .legislacionEstatalEjecucionAutonomica
  | .aprovechamientosHidraulicos => if alcanzaLoEstatal then some .exclusivaPlena else none
  | .pescaYCaza => if alcanzaLoEstatal then some .exclusivaConSalvedadAutonomica else none
  | .feriasInteriores => none
  | .fomentoDelDesarrollo => some .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .artesania => none
  | .museosYBibliotecas =>
    if alcanzaLoEstatal then some .legislacionEstatalEjecucionAutonomica else none
  | .patrimonioMonumental =>
    if alcanzaLoEstatal then some .legislacionEstatalEjecucionAutonomica else none
  | .fomentoDeLaCultura => none
  | .turismo => none
  | .deporteYOcio => none
  | .asistenciaSocial => none
  | .sanidadEHigiene => some .basesEstatalesDesarrolloYEjecucionAutonomicos
  | .vigilanciaDeEdificios => if alcanzaLoEstatal then some .exclusivaConSalvedadAutonomica else none

/-- [CE 149.1] Título que la Constitución atribuye al Estado sobre el reparto, si lo hay. En las
materias del art. 149.1 la letra ya lleva dentro sus propios límites; en las del art. 148.1 decide el
dato `alcanzaLoEstatal`. -/
def alcanceDelEstado (r : Reparto) : Option Alcance149 :=
  match r.materia with
  | .del149 m => some (alcance149 m)
  | .del148 m => alcanceDelEstadoSobre148 r.alcanzaLoEstatal m
  | .noEnumerada => none

example : alcanceDelEstado { materia := .del148 .sanidadEHigiene, asumida := true } =
    some .basesEstatalesDesarrolloYEjecucionAutonomicos := by decide
example : alcanceDelEstado { materia := .del148 .turismo, asumida := true } = none := by decide
example : alcanceDelEstado { materia := .noEnumerada, asumida := true } = none := by decide
/-- Una carretera cuyo itinerario va entero por la Comunidad, que el Estatuto asume. -/
def carreteraDeLaComunidad : Reparto :=
  { materia := .del148 .ferrocarrilesYCable, asumida := true }

/-- La misma materia, cuando el itinerario transcurre por más de una Comunidad. -/
def carreteraInterautonomica : Reparto :=
  { materia := .del148 .ferrocarrilesYCable, asumida := true, alcanzaLoEstatal := true }


/-- Función pública sobre una materia, tal como la reparten los arts. 148 y 149. -/
inductive Funcion where
  /-- Legislación plena sobre la materia. -/
  | legislacion
  /-- Legislación básica o de bases. -/
  | bases
  /-- Desarrollo legislativo de la legislación básica estatal. -/
  | desarrollo
  /-- Ejecución y gestión. -/
  | ejecucion
  deriving Repr, DecidableEq

/-- Titular de una función. -/
inductive Titularidad where
  | estado
  | comunidad
  /-- La función no se atribuye a ninguno de los dos: no hay legislación plena en una materia de
  bases ni bases en una de competencia exclusiva entera. -/
  | noAtribuida
  deriving Repr, DecidableEq

/-- [CE 149.1] [CE 149.3] Titular de cada función sobre la materia. En las materias del art. 149.1
el reparto es el de la letra: la legislación (plena o de bases) es del Estado, y la Comunidad solo
puede tener desarrollo o ejecución en el ámbito que la letra le deje y que su Estatuto haya asumido;
lo que el Estatuto no asuma lo cubre el Estado por la cláusula residual del art. 149.3. En las
materias sin título estatal, todas las funciones son de la Comunidad si el Estatuto las asume y del
Estado si no. Y en las que el Estado solo se reserva una función ejecutiva concreta, la legislación y su
desarrollo son de la Comunidad que los asuma, y esa función ejecutiva, del Estado. -/
def titular (r : Reparto) (f : Funcion) : Titularidad :=
  match alcanceDelEstado r, f with
  | none, _ => if r.asumida then .comunidad else .estado
  | some .exclusivaPlena, .bases => .noAtribuida
  | some .exclusivaPlena, _ => .estado
  | some .legislacionEstatalEjecucionAutonomica, .bases => .noAtribuida
  | some .legislacionEstatalEjecucionAutonomica, .ejecucion =>
    if r.asumida then .comunidad else .estado
  | some .legislacionEstatalEjecucionAutonomica, _ => .estado
  | some .basesEstatalesDesarrolloYEjecucionAutonomicos, .bases => .estado
  | some .basesEstatalesDesarrolloYEjecucionAutonomicos, .legislacion => .noAtribuida
  | some .basesEstatalesDesarrolloYEjecucionAutonomicos, _ =>
    if r.asumida then .comunidad else .estado
  | some .exclusivaConSalvedadAutonomica, .bases => .noAtribuida
  | some .exclusivaConSalvedadAutonomica, .legislacion => .estado
  | some .exclusivaConSalvedadAutonomica, _ =>
    if r.asumida then .comunidad else .estado
  | some .soloFuncionEjecutivaEstatal, .bases => .noAtribuida
  | some .soloFuncionEjecutivaEstatal, .ejecucion => .estado
  | some .soloFuncionEjecutivaEstatal, _ => if r.asumida then .comunidad else .estado

/-- [CE 149.3] La competencia es exclusiva de la Comunidad solo cuando no hay título estatal alguno
sobre la materia y el Estatuto la ha asumido. Las materias del art. 149.1 nunca lo son, ni siquiera
las de bases: el Estado conserva la suya y su norma prevalece en ese ámbito. -/
def exclusivaDeLaComunidad (r : Reparto) : Bool :=
  (alcanceDelEstado r).isNone && r.asumida

/-- [CE 149.3] En caso de conflicto prevalecen las normas del Estado, salvo en lo atribuido a la
exclusiva competencia de la Comunidad. -/
def prevaleceLaNormaEstatal (r : Reparto) : Bool :=
  !exclusivaDeLaComunidad r

/-- [CE 149.3] Rama competencial de la cláusula: si el Estado puede *dictar* normas supletorias en una
materia de exclusiva competencia de la Comunidad. El criterio `supletoriedadSinExcepciones` decide si
esa habilitación se queda en donde el Estado tiene competencia (lectura adoptada por defecto) o
alcanza a todo, «en todo caso», como dice el texto. La cláusula no atribuye ninguna competencia: solo
ordena la aplicación de normas ya válidas (SSTC 118/1996 y 61/1997). -/
def estadoPuedeDictarDerechoSupletorio (c : Criterios) (r : Reparto) : Bool :=
  if c.supletoriedadSinExcepciones then true else !exclusivaDeLaComunidad r

/-- [CE 149.3] Rama aplicativa de la cláusula: el derecho estatal preexistente y válido —Código Civil,
LEC, LRJSP— se aplica como supletorio del derecho de las Comunidades por ser cláusula de cierre del
ordenamiento, también en las materias de exclusiva competencia autonómica y sin necesidad de un título
competencial nuevo. Por eso no depende del reparto ni del criterio: es siempre `true`.
Fuente: Sinopsis del art. 149 (https://constitucion.congreso.es/detalle-articulo?numero=149): STC
147/1991, FJ 7, la supletoriedad «no es una norma competencial sino ordenadora de la aplicación de las
normas» y es «una cláusula de cierre» del «principio de plenitud del ordenamiento». -/
def derechoEstatalSupletorio (_r : Reparto) : Bool := true

example : titular { materia := .noEnumerada, asumida := true } .legislacion = .comunidad := by decide
example : titular { materia := .noEnumerada, asumida := false } .legislacion = .estado := by decide
example : titular { materia := .del149 .defensa, asumida := true } .legislacion = .estado := by decide

/-- [CE 149.1] 16.ª: el Estado fija las bases y la coordinación general de la sanidad, y la Comunidad
puede desarrollar y ejecutar si su Estatuto lo asume. -/
example : titular { materia := .del149 .basesYCoordinacionDeLaSanidad, asumida := true } .bases =
    .estado := by decide
example : titular { materia := .del149 .basesYCoordinacionDeLaSanidad, asumida := true } .desarrollo =
    .comunidad := by decide
example : titular { materia := .del149 .basesYCoordinacionDeLaSanidad, asumida := true } .ejecucion =
    .comunidad := by decide
/-- [CE 149.1] 16.ª: la sanidad exterior es del Estado entero: la Comunidad no legisla, ni desarrolla,
ni ejecuta. -/
example : titular { materia := .del149 .sanidadExterior, asumida := true } .ejecucion = .estado := by
  decide
/-- [CE 149.1] 18.ª: las bases del régimen jurídico de las Administraciones públicas son del Estado. -/
example :
    titular { materia := .del149 .basesDelRegimenJuridicoDeLasAdministraciones, asumida := true }
        .bases = .estado := by
  decide
/-- [CE 149.1] 23.ª: la legislación básica del medio ambiente es del Estado y la Comunidad desarrolla
y puede añadir normas adicionales de protección. -/
example : titular { materia := .del149 .medioAmbiente, asumida := true } .bases = .estado := by decide
example : titular { materia := .del149 .medioAmbiente, asumida := true } .desarrollo = .comunidad := by
  decide
/-- [CE 149.1] 17.ª: la ejecución de los servicios de la Seguridad Social es de la Comunidad. -/
example : titular { materia := .del149 .legislacionBasicaDeLaSeguridadSocial, asumida := true }
    .ejecucion = .comunidad := by decide
example : titular { materia := .del149 .regimenEconomicoDeLaSeguridadSocial, asumida := true }
    .ejecucion = .comunidad := by decide
/-- [CE 149.1] 7.ª: la Comunidad ejecuta la legislación laboral, pero no la dicta. -/
example : titular { materia := .del149 .legislacionLaboral, asumida := true } .ejecucion = .comunidad :=
  by decide
example : titular { materia := .del149 .legislacionLaboral, asumida := true } .legislacion = .estado :=
  by decide

/-- [CE 148.1] [CE 149.1] Una materia del art. 148.1 sobre la que el art. 149.1 conserva bases
estatales (sanidad e higiene, medio ambiente, agricultura, montes) no es de la exclusiva competencia
de la Comunidad, y la norma estatal prevalece en su ámbito. -/
example : exclusivaDeLaComunidad { materia := .del148 .sanidadEHigiene, asumida := true } = false := by
  decide
example : prevaleceLaNormaEstatal { materia := .del148 .sanidadEHigiene, asumida := true } = true := by
  decide
example : titular { materia := .del148 .sanidadEHigiene, asumida := true } .bases = .estado := by
  decide
example : exclusivaDeLaComunidad { materia := .del148 .medioAmbiente, asumida := true } = false := by
  decide
example : exclusivaDeLaComunidad { materia := .del148 .agriculturaYGanaderia, asumida := true } =
    false := by decide
/-- Una materia del art. 148.1 sobre la que el art. 149.1 no conserva título alguno (turismo) sí es de
la exclusiva competencia de la Comunidad, y sin asumirla la ejerce el Estado por la cláusula
residual. -/
example : titular { materia := .del148 .turismo, asumida := true } .legislacion = .comunidad := by
  decide
example : titular { materia := .del148 .turismo, asumida := false } .legislacion = .estado := by decide
example : prevaleceLaNormaEstatal { materia := .del148 .agriculturaYGanaderia, asumida := true } =
    true := by decide
/-- Una materia que ninguna de las dos listas enumera y que el Estatuto asume sí es de su exclusiva
competencia, y ahí no prevalece la norma estatal. -/
example : exclusivaDeLaComunidad { materia := .noEnumerada, asumida := true } = true := by decide
example : prevaleceLaNormaEstatal { materia := .noEnumerada, asumida := true } = false := by decide

/-- [CE 148.1] [CE 149.1] Una carretera cuyo itinerario va entero por la Comunidad no tiene título
estatal: falta el supuesto del 149.1.21.ª y el art. 148.1.5.ª se queda entero, de modo que es de la
exclusiva competencia de la Comunidad y no hay prevalencia estatal. -/
theorem la_carretera_de_la_comunidad_no_tiene_titulo_estatal :
    alcanceDelEstado carreteraDeLaComunidad = none ∧
      exclusivaDeLaComunidad carreteraDeLaComunidad = true ∧
        prevaleceLaNormaEstatal carreteraDeLaComunidad = false := by
  decide

/-- La misma carretera, si transcurre por más de una Comunidad, sí tiene título estatal y la norma
del Estado prevalece ([CE 149.1.21.ª], [CE 149.3]). -/
theorem la_carretera_interautonomica_es_del_estado :
    alcanceDelEstado carreteraInterautonomica = some .exclusivaPlena ∧
      prevaleceLaNormaEstatal carreteraInterautonomica = true := by
  decide

/-- [CE 149.3] La cláusula residual atribuye al Estado una materia que ningún Estatuto ha asumido. -/
theorem la_clausula_residual_atribuye_al_estado (r : Reparto) (f : Funcion)
    (he : alcanceDelEstado r = none) (ha : r.asumida = false) :
    titular r f = .estado := by
  unfold titular
  rw [he]
  simp [ha]

/-- [CE 149.1] Las materias de competencia exclusiva entera del art. 149.1 son del Estado aunque el
Estatuto pretenda asumirlas: en ellas la Comunidad no tiene legislación, ni desarrollo, ni ejecución.
Las demás letras no dicen eso, y por eso el enunciado se limita a las de alcance
`exclusivaPlena`. -/
theorem las_materias_del_149_1_exclusivas_son_del_estado (m : Materia149) (asumida : Bool)
    (hm : alcance149 m = .exclusivaPlena) (f : Funcion) (hf : f ≠ .bases) :
    titular { materia := .del149 m, asumida := asumida } f = .estado := by
  cases f <;> simp_all [titular, alcanceDelEstado]

/-- [CE 149.1] 32.ª: el Estado solo se reserva la autorización de la convocatoria, que es una función
ejecutiva; si el Estatuto asume la materia, la legislación sobre consultas populares es de la Comunidad. -/
example : titular { materia := .del149 .consultasPopulares, asumida := true } .legislacion =
    .comunidad := by decide
/-- [CE 149.1] 12.ª: lo mismo con la determinación de la hora oficial, que es la función ejecutiva que la
letra reserva al Estado. -/
example : titular { materia := .del149 .horaOficial, asumida := true } .legislacion =
    .comunidad := by decide
/-- [CE 149.1] 12.ª: la «legislación sobre pesas y medidas» es del Estado —no la asume la Comunidad—,
pero la ejecución sí, que es lo que la letra deja y sostienen las SSTC 100/1991 y 236/1991. -/
example : titular { materia := .del149 .pesasYMedidas, asumida := true } .legislacion =
    .estado := by decide
example : titular { materia := .del149 .pesasYMedidas, asumida := true } .ejecucion =
    .comunidad := by decide
/-- [CE 149.1] Sin asumir la materia, la cláusula residual del art. 149.3 deja también la legislación en
el Estado. -/
example : titular { materia := .del149 .consultasPopulares, asumida := false } .legislacion =
    .estado := by decide
/-- [CE 149.1] Y la determinación de la hora oficial es del Estado aunque la Comunidad legisle sobre la
materia. -/
example : titular { materia := .del149 .horaOficial, asumida := true } .ejecucion = .estado := by
  decide
/-- [CE 149.1] Las bases no caben donde el Estado no legisla: son `noAtribuida`. -/
example : titular { materia := .del149 .consultasPopulares, asumida := true } .bases =
    .noAtribuida := by decide

/-- [CE 149.1] 12.ª y 32.ª: el Estado solo se reserva la determinación de la hora oficial y la
autorización de la convocatoria de consultas populares, de modo que la legislación sobre ambas materias
es de la Comunidad que las asuma. -/
theorem las_funciones_ejecutivas_del_149_1_no_son_legislacion :
    (∀ m ∈ materias149SoloFuncionEjecutiva, alcance149 m = .soloFuncionEjecutivaEstatal) ∧
      titular { materia := .del149 .horaOficial, asumida := true } .legislacion = .comunidad ∧
        titular { materia := .del149 .consultasPopulares, asumida := true } .legislacion =
          .comunidad := by
  refine ⟨?_, ?_, ?_⟩
  · intro m hm
    simp only [materias149SoloFuncionEjecutiva, List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl <;> decide
  · decide
  · decide

/-- [CE 149.1] Pero la función ejecutiva que la letra nombra sigue siendo del Estado: la hora oficial y
la autorización de la convocatoria no pasan a la Comunidad aunque su Estatuto asuma la materia. -/
theorem la_hora_y_la_autorizacion_siguen_siendo_del_estado :
    titular { materia := .del149 .horaOficial, asumida := true } .ejecucion = .estado ∧
      titular { materia := .del149 .consultasPopulares, asumida := true } .ejecucion =
        .estado := by
  decide

/-- [CE 149.1] En las materias en que el Estado solo fija bases o legislación básica, el desarrollo
legislativo y la ejecución son de la Comunidad si su Estatuto los asume: la competencia exclusiva del
encabezamiento del art. 149.1 no borra la llamada que la propia letra hace a la Comunidad. -/
theorem el_estatuto_puede_asumir_el_desarrollo_y_la_ejecucion (m : Materia149) (f : Funcion)
    (hm : alcance149 m = .basesEstatalesDesarrolloYEjecucionAutonomicos)
    (hf : f = .desarrollo ∨ f = .ejecucion) :
    titular { materia := .del149 m, asumida := true } f = .comunidad := by
  rcases hf with rfl | rfl <;> simp [titular, alcanceDelEstado, hm]

/-- [CE 149.1] 16.ª, 18.ª y 23.ª: el Estado no puede quedarse con el desarrollo ni con la ejecución
de las materias de bases si el Estatuto las asume. -/
theorem en_las_materias_de_bases_el_estado_solo_tiene_las_bases :
    titular { materia := .del149 .basesYCoordinacionDeLaSanidad, asumida := true } .bases = .estado ∧
      titular { materia := .del149 .basesYCoordinacionDeLaSanidad, asumida := true } .desarrollo =
        .comunidad ∧
        titular { materia := .del149 .medioAmbiente, asumida := true } .desarrollo = .comunidad ∧
          titular { materia := .del149 .basesDelRegimenJuridicoDeLasAdministraciones, asumida := true }
              .bases = .estado := by
  decide

/-- [CE 149.1] Lo que el Estatuto no asume lo cubre el Estado: en una materia de bases, si la
Comunidad no ha asumido el desarrollo, lo ejerce el Estado por la cláusula residual del art. 149.3. -/
theorem lo_no_asumido_lo_cubre_el_estado (m : Materia149)
    (hm : alcance149 m = .basesEstatalesDesarrolloYEjecucionAutonomicos) (f : Funcion) :
    titular { materia := .del149 m, asumida := false } f ≠ .comunidad := by
  cases f <;> simp [titular, alcanceDelEstado, hm]

/-- [CE 149.3] Una materia sin título estatal que el Estatuto asume es de la exclusiva competencia de
la Comunidad. -/
theorem la_materia_asumida_sin_titulo_estatal_es_de_la_comunidad (r : Reparto)
    (ha : r.asumida = true) (he : alcanceDelEstado r = none) :
    exclusivaDeLaComunidad r = true := by
  simp [exclusivaDeLaComunidad, he, ha]

/-- [CE 149.3] Las materias del art. 149.1 nunca son de la exclusiva competencia de la Comunidad: el
Estado conserva el título que la letra le da, aunque solo sea de bases, y su norma prevalece. -/
theorem las_materias_del_149_1_no_son_exclusivas_de_la_comunidad (m : Materia149) (asumida : Bool) :
    exclusivaDeLaComunidad { materia := .del149 m, asumida := asumida } = false := by
  simp [exclusivaDeLaComunidad, alcanceDelEstado]

/-- [CE 149.3] En las materias del art. 149.1 prevalece la norma estatal en caso de conflicto, se
haya asumido o no la materia. -/
theorem en_las_materias_del_149_1_prevalece_la_norma_estatal (m : Materia149) (asumida : Bool) :
    prevaleceLaNormaEstatal { materia := .del149 m, asumida := asumida } = true := by
  simp [prevaleceLaNormaEstatal, exclusivaDeLaComunidad, alcanceDelEstado]

/-- [CE 149.3] En las materias de exclusiva competencia autonómica no prevalece la norma estatal. -/
theorem en_materia_exclusiva_autonomica_no_prevalece (r : Reparto)
    (h : exclusivaDeLaComunidad r = true) : prevaleceLaNormaEstatal r = false := by
  simp [prevaleceLaNormaEstatal, h]

/-- [CE 149.3] Rama aplicativa: el derecho estatal preexistente y válido lo es «en todo caso», también
en las materias de exclusiva competencia de la Comunidad, sin que haga falta título competencial y
sin que el criterio lo permita (STC 147/1991, FJ 7). -/
theorem el_derecho_estatal_es_supletorio (r : Reparto) : derechoEstatalSupletorio r = true := by
  rfl

/-- [CE 149.3] Las dos ramas de la cláusula no se confunden: donde el Estado no puede *dictar* normas
supletorias por carecer de título, el derecho estatal preexistente —Código Civil, LEC, LRJSP— se sigue
aplicando como cláusula de cierre del ordenamiento. -/
theorem se_aplica_el_derecho_estatal_sin_poder_dictarlo (r : Reparto)
    (h : exclusivaDeLaComunidad r = true) :
    derechoEstatalSupletorio r = true ∧ estadoPuedeDictarDerechoSupletorio {} r = false := by
  exact ⟨by simp [derechoEstatalSupletorio],
    by simp [estadoPuedeDictarDerechoSupletorio, h]⟩

/-- [CE 149.3] Rama competencial con la lectura literal: el Estado puede dictar derecho supletorio en
todo caso, sin excepciones. -/
theorem el_estado_puede_dictar_derecho_supletorio (r : Reparto) :
    estadoPuedeDictarDerechoSupletorio { supletoriedadSinExcepciones := true } r = true := by
  simp [estadoPuedeDictarDerechoSupletorio]

/-- [CE 149.3] Con la lectura adoptada por defecto, el Estado no puede *dictar* derecho supletorio en
las materias de exclusiva competencia de la Comunidad: el criterio cambia el resultado. -/
theorem la_supletoriedad_depende_del_criterio (r : Reparto)
    (h : exclusivaDeLaComunidad r = true) :
    estadoPuedeDictarDerechoSupletorio {} r = false := by
  simp [estadoPuedeDictarDerechoSupletorio, h]

/-- [CE 149.3] La supletoriedad no es un título competencial: sirve para integrar, no para desplazar la
competencia de la Comunidad, que por eso mantiene la suya en las materias sin título estatal. -/
theorem la_supletoriedad_no_atribuye_competencia (r : Reparto)
    (he : alcanceDelEstado r = none) (ha : r.asumida = true) :
    estadoPuedeDictarDerechoSupletorio {} r = false ∧
      exclusivaDeLaComunidad r = true := by
  exact ⟨by simp [estadoPuedeDictarDerechoSupletorio, exclusivaDeLaComunidad, he, ha],
    la_materia_asumida_sin_titulo_estatal_es_de_la_comunidad r ha he⟩

/-- [CE 148.2] Una ampliación de competencias al amparo del art. 148.2.

Interpretación: el plazo corre desde la entrada en vigor del Estatuto y queda cumplido en el quinto
aniversario, no antes; la reforma que amplía ha de aprobarse una vez transcurrido el quinquenio, no
basta con iniciarla antes.
Caso: Estatuto en vigor el 1 de marzo de 1983: el 1 de marzo de 1988 procede (`5`) y el 28 de
febrero de 1988 no (`4`); una reforma iniciada en 1987 y aprobada en 1988 cuenta por la aprobación.
Fuente: Sinopsis del art. 148 (https://constitucion.congreso.es/detalle-articulo?numero=148):
«cinco años, desde la entrada en vigor de sus Estatutos, para ampliar mediante la reforma de
aquellos sus competencias dentro del marco establecido en el art. 149 CE».

Simplificación: `dentroDelMarcoDel149` es un dato de quien aplica la norma; el modelo no comprueba
que la materia ampliada no esté reservada en bloque al Estado por el art. 149.1, ni liga la
ampliación a las materias de `Reparto`, de modo que no puede decir que una Comunidad del art. 143 no
pudo asumir antes de los cinco años lo no enumerado en el art. 148.1.
Caso: con `dentroDelMarcoDel149 := true` el modelo admite la ampliación de la defensa (149.1.4.ª).
Fuente: CE 149.1.4.ª; Sinopsis del art. 148, que limita los Estatutos iniciales a lo no reservado en
exclusiva al Estado y a lo enumerado en el art. 148. -/
structure Ampliacion where
  /-- Años transcurridos desde la entrada en vigor del Estatuto. -/
  aniosDesdeElEstatuto : Nat
  /-- ¿Se hace mediante la reforma del Estatuto? -/
  porReformaDelEstatuto : Bool
  /-- ¿Se mantiene dentro del marco del art. 149? -/
  dentroDelMarcoDel149 : Bool
  /-- ¿Se sigue la vía del art. 151.1, que no obliga a dejar transcurrir los cinco años? -/
  viaDel151 : Bool := false
  deriving Repr

/-- [CE 148.2] [CE 151.1] Transcurridos cinco años, y mediante la reforma de sus Estatutos, las
Comunidades pueden ampliar sucesivamente sus competencias dentro del marco del art. 149; la vía del
art. 151.1 no espera los cinco años.

Interpretación: la dispensa del art. 151.1 alcanza solo al plazo —«no será preciso dejar transcurrir el
plazo de cinco años, a que se refiere el apartado 2 del artículo 148»—, no a los demás requisitos: la
ampliación sigue exigiendo la reforma del Estatuto y el marco del art. 149. El supuesto entra como dato
(`viaDel151`) y no como una regla aparte, para poder comparar los dos accesos con la misma definición.
Caso: una Comunidad que accede por el art. 151 asume de entrada, con cero años, competencias que una del
art. 143 solo podría ampliar a los cinco; la que no reforma su Estatuto no amplía por ninguna de las dos
vías.
Fuente: CE 151.1 y 148.2; Sinopsis del art. 148
(https://constitucion.congreso.es/detalle-articulo?numero=148): «cinco años, desde la entrada en vigor
de sus Estatutos, para ampliar mediante la reforma de aquellos sus competencias dentro del marco
establecido en el art. 149 CE»; Sinopsis del art. 151
(https://constitucion.congreso.es/detalle-articulo?numero=151), que describe la iniciativa del 151.1
como la que «no exige el transcurso del plazo de cinco años» del art. 148.2. -/
def Ampliacion.Procede (a : Ampliacion) : Prop :=
  (CincoAniosCumplidos a.aniosDesdeElEstatuto ∨ a.viaDel151 = true) ∧
    a.porReformaDelEstatuto = true ∧ a.dentroDelMarcoDel149 = true

instance (a : Ampliacion) : Decidable a.Procede := by
  unfold Ampliacion.Procede
  infer_instance

example : (⟨5, true, true, false⟩ : Ampliacion).Procede := by decide
example : (⟨0, true, true, true⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨4, true, true, false⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨0, true, true, false⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨6, false, true, false⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨6, true, false, false⟩ : Ampliacion).Procede := by decide
example : ¬ (⟨0, true, false, true⟩ : Ampliacion).Procede := by decide
example : titular { materia := .del148 .medioAmbiente, asumida := true } .desarrollo = .estado := by
  decide
example : titular { materia := .del148 .medioAmbiente, asumida := true } .ejecucion = .comunidad := by
  decide

/-- [CE 151.1] [CE 148.2] La vía del art. 151 no espera los cinco años: cuando la iniciativa se acoge
al art. 151.1, la ampliación procede con cero años transcurridos. Lo que la vía excusa es el plazo, no
la reforma del Estatuto ni el marco del art. 149. -/
theorem el_151_1_no_espera_los_cinco_anios (a : Ampliacion) (h : a.viaDel151 = true)
    (hr : a.porReformaDelEstatuto = true) (hm : a.dentroDelMarcoDel149 = true) : a.Procede := by
  simp [Ampliacion.Procede, h, hr, hm]

/-- La ampliación del art. 148.2 no cabe antes de los cinco años, aunque se reforme el Estatuto y la
materia esté dentro del marco del art. 149, salvo por la vía del art. 151.1. -/
theorem la_ampliacion_no_es_inmediata (a : Ampliacion) (h : a.viaDel151 = false)
    (h2 : a.aniosDesdeElEstatuto < aniosDelPlazo) : ¬ a.Procede := by
  simp [Ampliacion.Procede, CincoAniosCumplidos, aniosDelPlazo, h] at *
  omega

/-- La ampliación del art. 148.2 exige reformar el Estatuto: una ley autonómica no basta. El
requisito no alcanza a la transferencia o delegación del art. 150.2, que no reforma el Estatuto.

Caso: la LO 9/1992 (Pactos Autonómicos) extendió competencias a las Comunidades del art. 143 sin
reformar sus Estatutos; no es una `Ampliacion` y por eso el teorema no la alcanza.
Fuente: CE 148.2 («mediante la reforma de sus Estatutos») y CE 150.2; LO 9/1992, de 23 de diciembre. -/
theorem sin_reforma_del_estatuto_no_hay_ampliacion (a : Ampliacion)
    (h : a.porReformaDelEstatuto = false) : ¬ a.Procede := by
  simp [Ampliacion.Procede, h]

/-! ### Leyes del art. 150 -/

/-- [CE 150.1] Ley marco: atribuye a las Comunidades la facultad de dictar normas legislativas para
sí mismas en materias de competencia estatal. -/
structure LeyMarco where
  /-- ¿La materia es de competencia estatal? -/
  materiaDeCompetenciaEstatal : Bool
  /-- ¿Fija los principios, bases y directrices? -/
  fijaPrincipiosBasesYDirectrices : Bool
  /-- ¿Establece la modalidad de control de las Cortes? -/
  estableceElControl : Bool
  deriving Repr

/-- [CE 150.1] La ley marco solo cabe en materias de competencia estatal y debe fijar principios,
bases y directrices y la modalidad del control de las Cortes. -/
def LeyMarco.Valida (l : LeyMarco) : Prop :=
  l.materiaDeCompetenciaEstatal = true ∧ l.fijaPrincipiosBasesYDirectrices = true ∧
    l.estableceElControl = true

instance (l : LeyMarco) : Decidable l.Valida := by
  unfold LeyMarco.Valida
  infer_instance

example : (⟨true, true, true⟩ : LeyMarco).Valida := by decide
example : ¬ (⟨false, true, true⟩ : LeyMarco).Valida := by decide
example : ¬ (⟨true, true, false⟩ : LeyMarco).Valida := by decide

/-- [CE 150.2] transferencia o delegación de facultades correspondientes a materia de titularidad
estatal, mediante ley orgánica, con previsión de medios financieros y de las formas de control que
se reserve el Estado.

Simplificación: «que por su propia naturaleza sean susceptibles de transferencia o delegación» es un
juicio que ni el texto ni la Sinopsis cierran; `susceptible` es un dato de quien aplica la norma y el
modelo solo comprueba que se afirme.
Caso: la transferencia a Galicia de competencias sobre aeropuertos de interés general —materia
exclusiva del Estado por el art. 149.1.20.ª— se presentó como proposición de ley orgánica del art.
150.2; con `susceptible := true` la ley vale y con `false` no, y el modelo no puede decidir cuál de
las dos lecturas es la buena.
Fuente: Sinopsis del art. 150 (https://constitucion.congreso.es/detalle-articulo?numero=150):
califica la expresión de «un tanto equívoca», separa las facultades transferibles de las materias
transferibles y concluye que «se trata de una cuestión sobre la que no hay una única respuesta, y
sobre la que tampoco ha tenido oportunidad de pronunciarse el Tribunal Constitucional». -/
structure Transferencia where
  /-- ¿La materia es de titularidad estatal? -/
  materiaDeTitularidadEstatal : Bool
  /-- ¿Es susceptible de transferencia o delegación por su propia naturaleza? -/
  susceptible : Bool
  /-- Norma con que se hace. -/
  norma : TipoNorma
  /-- ¿Prevé la transferencia de medios financieros? -/
  preveMediosFinancieros : Bool
  /-- ¿Prevé las formas de control que se reserve el Estado? -/
  preveFormasDeControl : Bool
  deriving Repr

/-- [CE 150.2] La transferencia o delegación exige ley orgánica, materia estatal susceptible y la
previsión de medios financieros y de controles. -/
def Transferencia.Valida (t : Transferencia) : Prop :=
  t.materiaDeTitularidadEstatal = true ∧ t.susceptible = true ∧ t.norma = .leyOrganica ∧
    t.preveMediosFinancieros = true ∧ t.preveFormasDeControl = true

instance (t : Transferencia) : Decidable t.Valida := by
  unfold Transferencia.Valida
  infer_instance

example : (⟨true, true, .leyOrganica, true, true⟩ : Transferencia).Valida := by decide
example : ¬ (⟨true, true, .leyOrdinaria, true, true⟩ : Transferencia).Valida := by decide
example : ¬ (⟨true, false, .leyOrganica, true, true⟩ : Transferencia).Valida := by decide

/-- La transferencia del art. 150.2 no cabe por decreto-ley ni por ley ordinaria: hace falta ley
orgánica. -/
theorem la_transferencia_exige_ley_organica (t : Transferencia) (h : t.norma ≠ .leyOrganica) :
    ¬ t.Valida := by
  simp [Transferencia.Valida, h]

/-- [CE 150.3] Ley de armonización: el Estado dicta los principios para armonizar disposiciones
normativas de las Comunidades, incluso en materias suyas, cuando lo exija el interés general.

Interpretación: el art. 150.3 no es un título competencial más, sino una norma de cierre del
sistema: solo cabe cuando el Estado no dispone de otro título constitucional para dictar esas normas
o el que tiene no basta para garantizar la armonía que el interés general exige.
`elEstadoCareceDeTitulo` recoge la primera rama —que el texto no menciona y la doctrina del TC sí—;
la segunda, la insuficiencia del título existente, queda fuera del modelo.
Caso: el título VI de la LOAPA regulaba la función pública autonómica, materia que ya cubría el art.
149.1.18.ª; por muchas mayorías que la respaldaran no era ley de armonización, y el modelo lo
reproduce: con `elEstadoCareceDeTitulo := false` es falsa `NecesidadApreciada` aunque las dos Cámaras
voten a favor.
Fuente: STC 76/1983, de 5 de agosto, FJ 3 (BOE-T-1983-22276, «BOE» núm. 197, de 18 de agosto de 1983,
https://www.boe.es/buscar/doc.php?id=BOE-T-1983-22276): el art. 150.3 «constituye una norma de cierre
del sistema, aplicable sólo a aquellos supuestos en que el legislador estatal no disponga de otros
cauces constitucionales»; su FJ 50 niega el carácter armonizador al título VI porque «la competencia
asignada al Estado en el artículo 149.1.18 de la Constitución es suficiente»; Sinopsis del art. 150
(https://constitucion.congreso.es/detalle-articulo?numero=150). -/
structure Armonizacion where
  /-- ¿Carece el Estado de título competencial sobre las disposiciones que se armonizan? -/
  elEstadoCareceDeTitulo : Bool
  /-- ¿Lo exige el interés general? -/
  interesGeneral : Bool
  /-- Votación del Congreso sobre la apreciación de la necesidad. -/
  congreso : Votacion
  /-- Votación del Senado sobre la misma apreciación. -/
  senado : Votacion
  deriving Repr

/-- [CE 150.3] La apreciación de la necesidad corresponde a las Cortes Generales por mayoría
absoluta de cada Cámara, y solo procede si el Estado carece de título sobre la materia. Las
votaciones han de ser coherentes: no se aprecia con más votos que miembros tiene la Cámara. -/
def Armonizacion.NecesidadApreciada (a : Armonizacion) : Prop :=
  a.interesGeneral = true ∧ a.elEstadoCareceDeTitulo = true ∧ Mayoria.absoluta.Alcanza a.congreso ∧
    a.congreso.Coherente ∧ Mayoria.absoluta.Alcanza a.senado ∧ a.senado.Coherente

instance (a : Armonizacion) : Decidable a.NecesidadApreciada := by
  unfold Armonizacion.NecesidadApreciada
  infer_instance

def armonizacionDePrueba (interesGeneral elEstadoCareceDeTitulo : Bool)
    (congreso senado : Votacion) : Armonizacion :=
  { interesGeneral := interesGeneral, elEstadoCareceDeTitulo := elEstadoCareceDeTitulo,
    congreso := congreso, senado := senado }

example : (armonizacionDePrueba true true { miembros := 350, aFavor := 200, enContra := 100 }
    { miembros := 265, aFavor := 140, enContra := 120 }).NecesidadApreciada := by
  decide
example : ¬ (armonizacionDePrueba true true { miembros := 350, aFavor := 200, enContra := 100 }
    { miembros := 265, aFavor := 132, enContra := 130 }).NecesidadApreciada := by
  decide
example : ¬ (armonizacionDePrueba false true { miembros := 350, aFavor := 300, enContra := 1 }
    { miembros := 265, aFavor := 200, enContra := 1 }).NecesidadApreciada := by
  decide
example : (armonizacionDePrueba true true { miembros := 350, aFavor := 300, enContra := 1 }
    { miembros := 265, aFavor := 200, enContra := 1 }).NecesidadApreciada := by
  decide
example : ¬ (armonizacionDePrueba true false { miembros := 350, aFavor := 300, enContra := 1 }
    { miembros := 265, aFavor := 200, enContra := 1 }).NecesidadApreciada := by
  decide

/-- La armonización exige mayoría absoluta en cada Cámara: no basta con la mayoría del Congreso ni
con la mayoría simple del Senado. -/
theorem la_armonizacion_exige_las_dos_camaras (a : Armonizacion)
    (h : ¬ Mayoria.absoluta.Alcanza a.senado) : ¬ a.NecesidadApreciada := by
  simp [Armonizacion.NecesidadApreciada, h]

/-- La armonización es norma de cierre del sistema: si el Estado tiene título competencial sobre la
materia, no hay armonización por muchas mayorías que la respalden (caso LOAPA, art. 149.1.18.ª). -/
theorem sin_titulo_estatal_no_hay_armonizacion (a : Armonizacion)
    (h : a.elEstadoCareceDeTitulo = false) : ¬ a.NecesidadApreciada := by
  simp [Armonizacion.NecesidadApreciada, h]

/-! ## La vía reforzada de acceso (art. 151) -/

/-- Datos de una provincia afectada por la iniciativa del art. 151.1. -/
structure Provincia151 where
  /-- Municipios de la provincia. -/
  municipios : Nat
  /-- Municipios que han acordado la iniciativa. -/
  municipiosQueAcuerdan : Nat
  /-- Censo electoral de los municipios que han acordado la iniciativa. -/
  censoElectoralDeLosMunicipiosQueAcuerdan : Nat
  /-- Censo electoral de la provincia. -/
  censoElectoral : Nat
  /-- Votos afirmativos en el referéndum de ratificación. -/
  votosAfirmativos : Nat
  deriving Repr

/-- [CE 151.1] Hacen falta las tres cuartas partes de los municipios de cada provincia. -/
def Provincia151.TresCuartos (p : Provincia151) : Prop :=
  4 * p.municipiosQueAcuerdan ≥ 3 * p.municipios

instance (p : Provincia151) : Decidable p.TresCuartos := inferInstanceAs (Decidable (_ ≥ _))

/-- [CE 151.1] Esos municipios deben representar al menos la mayoría del censo electoral. -/
def Provincia151.MayoriaDelCenso (p : Provincia151) : Prop :=
  2 * p.censoElectoralDeLosMunicipiosQueAcuerdan > p.censoElectoral

instance (p : Provincia151) : Decidable p.MayoriaDelCenso := inferInstanceAs (Decidable (_ > _))

/-- [CE 151.1] La iniciativa debe ratificarse en referéndum por el voto afirmativo de la mayoría
absoluta de los electores de cada provincia. -/
def Provincia151.Ratificada (p : Provincia151) : Prop :=
  2 * p.votosAfirmativos > p.censoElectoral

instance (p : Provincia151) : Decidable p.Ratificada := inferInstanceAs (Decidable (_ > _))

/-- La ratificación del art. 151.1 se mide sobre los electores, no sobre los votos emitidos: con
1000 electores hacen falta 501 votos afirmativos aunque solo voten 600. -/
example : (⟨0, 0, 0, 1000, 501⟩ : Provincia151).Ratificada := by decide
example : ¬ (⟨0, 0, 0, 1000, 500⟩ : Provincia151).Ratificada := by decide

/-- [CE 151.1] Una provincia cumple la iniciativa si tiene municipios, las tres cuartas partes de
ellos acuerdan, representan la mayoría del censo y la ratifican en referéndum. -/
def Provincia151.Conforme (p : Provincia151) : Prop :=
  0 < p.municipios ∧ p.TresCuartos ∧ p.MayoriaDelCenso ∧ p.Ratificada

instance (p : Provincia151) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Una provincia sin municipios no cumple el art. 151.1. -/
example : ¬ (⟨0, 0, 0, 0, 0⟩ : Provincia151).Conforme := by decide

/-- Iniciativa del proceso autonómico por la vía del art. 151.1. -/
structure Iniciativa151 where
  /-- Diputaciones (u órganos interinsulares) interesadas. -/
  diputacionesInteresadas : Nat
  /-- De ellas, las que han acordado la iniciativa. -/
  diputacionesQueAcuerdan : Nat
  /-- Provincias afectadas. -/
  provincias : List Provincia151
  /-- Día del primer acuerdo de alguna Corporación local interesada (el plazo es el del art. 143.2). -/
  diaPrimerAcuerdo : Dia := 0
  /-- Día en que queda cumplida la iniciativa por el último acuerdo de las Corporaciones locales
  interesadas (no la fecha del referéndum de ratificación posterior). -/
  diaCumplimiento : Dia := 0
  deriving Repr

/-- [CE 151.1] La iniciativa ha de comprender alguna provincia. -/
def Iniciativa151.HayProvincias (i : Iniciativa151) : Prop := 0 < i.provincias.length

instance (i : Iniciativa151) : Decidable i.HayProvincias :=
  inferInstanceAs (Decidable (_ > _))

/-- [CE 151.1] La iniciativa exige el acuerdo de las Diputaciones y de las tres cuartas partes de los
municipios de cada provincia que representen la mayoría del censo dentro del plazo de seis meses del
art. 143.2, más la ratificación posterior por referéndum con mayoría absoluta de los electores de
cada provincia.

Interpretación: el plazo de seis meses del art. 143.2 («dentro del plazo del artículo 143, 2») rige
para los acuerdos de las Diputaciones y los municipios (`diaCumplimiento` es el día del último
acuerdo corporativo), no para la celebración del referéndum de ratificación, que tiene lugar una vez
cumplida la iniciativa corporativa conforme a la LO 2/1980.
Caso: si las Diputaciones y tres cuartas partes de los municipios acuerdan la iniciativa en cinco
meses y el referéndum se celebra en el octavo mes con mayoría absoluta del censo, la iniciativa es
válida; si el último acuerdo municipal se adopta a los siete meses, no.
Fuente: CE 151.1 y 143.2; LO 2/1980, de modalidades de referéndum, art. 8; Sinopsis del art. 151
(https://constitucion.congreso.es/detalle-articulo?numero=151). -/
def Iniciativa151.Valida (diasPorSeisMeses : Nat) (i : Iniciativa151) : Prop :=
  i.HayProvincias ∧ 0 < i.diputacionesInteresadas ∧
    i.diputacionesQueAcuerdan = i.diputacionesInteresadas ∧
      i.provincias.all (fun p => decide p.Conforme) = true ∧
        DentroDeDias i.diaPrimerAcuerdo i.diaCumplimiento diasPorSeisMeses

instance (diasPorSeisMeses : Nat) (i : Iniciativa151) : Decidable (i.Valida diasPorSeisMeses) := by
  unfold Iniciativa151.Valida
  infer_instance

/-- Provincia del art. 151.1 con 100 municipios y 1000 electores. -/
def provincia151DePrueba (municipiosQueAcuerdan censoQueAcuerda votosAfirmativos : Nat) :
    Provincia151 :=
  { municipios := 100
    municipiosQueAcuerdan := municipiosQueAcuerdan
    censoElectoralDeLosMunicipiosQueAcuerdan := censoQueAcuerda
    censoElectoral := 1000
    votosAfirmativos := votosAfirmativos }

example : Iniciativa151.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provincia151DePrueba 75 501 501]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 183 } := by
  decide

example : ¬ Iniciativa151.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provincia151DePrueba 74 501 501]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 183 } := by
  decide

example : ¬ Iniciativa151.Valida 183
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provincia151DePrueba 90 501 500]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 183 } := by
  decide

/-- Sin ninguna provincia no hay iniciativa del art. 151.1. -/
theorem sin_provincias_no_hay_iniciativa_151 (diasPorSeisMeses : Nat) (i : Iniciativa151)
    (h : i.provincias = []) : ¬ i.Valida diasPorSeisMeses := by
  intro hv
  have := hv.1
  simp [Iniciativa151.HayProvincias, h] at this

/-- Las tres cuartas partes del art. 151.1 son más exigentes que las dos terceras partes del
art. 143.2: quien cumple el umbral municipal de la vía reforzada cumple el de la ordinaria. -/
theorem tresCuartos_implica_dosTercios (a b : Nat) (h : 4 * a ≥ 3 * b) : 3 * a ≥ 2 * b := by
  omega

/-- Una provincia que cumple el art. 151.1 cumple también el umbral de municipios del art. 143.2. -/
theorem provincia151_cumple_el_umbral_del_143_2 (p : Provincia151) (h : p.TresCuartos) :
    Provincia143.DosTercios ⟨p.municipios, p.municipiosQueAcuerdan,
      p.censoElectoralDeLosMunicipiosQueAcuerdan, p.censoElectoral⟩ := by
  simp only [Provincia151.TresCuartos, Provincia143.DosTercios] at *
  omega

/-- Resultado del referéndum en una provincia (arts. 151.2.4.º y 151.2.5.º). -/
structure ReferendumProvincial where
  votosValidos : Nat
  votosAfirmativos : Nat
  deriving Repr

/-- [CE 151.2] En el referéndum del procedimiento del art. 151 el proyecto se aprueba por la mayoría
de los votos válidamente emitidos. -/
def ReferendumProvincial.Aprobado (r : ReferendumProvincial) : Prop :=
  2 * r.votosAfirmativos > r.votosValidos

instance (r : ReferendumProvincial) : Decidable r.Aprobado := inferInstanceAs (Decidable (_ > _))

example : (⟨600, 301⟩ : ReferendumProvincial).Aprobado := by decide
example : ¬ (⟨600, 300⟩ : ReferendumProvincial).Aprobado := by decide

/-- El umbral del referéndum del art. 151.2 (mayoría de los votos emitidos) es distinto del de la
ratificación del art. 151.1 (mayoría absoluta de los electores). -/
theorem umbrales_distintos : (⟨600, 301⟩ : ReferendumProvincial).Aprobado ∧
    ¬ (⟨0, 0, 0, 1000, 301⟩ : Provincia151).Ratificada := by decide

/-- Trámite de elaboración del Estatuto por la vía del art. 151.2. -/
structure Tramite151 where
  /-- Votación de la Asamblea de Parlamentarios (paso 1.º): mayoría absoluta de sus miembros. -/
  asamblea : Votacion
  /-- Día en que el proyecto se remite a la Comisión Constitucional (paso 2.º). -/
  diaDeRemision : Dia := 0
  /-- Día en que la Comisión examina el proyecto (paso 2.º). -/
  diaDeExamen : Dia := 0
  /-- ¿Hubo acuerdo sobre la formulación definitiva (paso 2.º)? -/
  acuerdo : Bool
  /-- ¿Ratificaron el texto los plenos de ambas Cámaras (paso 4.º)? -/
  ratificacionPorLosPlenos : Bool
  /-- ¿Lo aprobaron las Cortes por el procedimiento legislativo (paso 5.º, sin acuerdo)? -/
  aprobacionLegislativa : Bool
  /-- Provincias del ámbito territorial y resultado de su referéndum. -/
  provincias : List ReferendumProvincial
  /-- ¿Lo sancionó y promulgó el Rey como ley? -/
  sancionYPromulgacion : Bool
  deriving Repr

/-- [CE 151.2.2.º] Plazo de dos meses para que la Comisión Constitucional examine el proyecto. Su
duración en días depende del calendario: se recibe como parámetro. -/
def plazoDosMeses : Plazo := .meses 2

/-- [CE 151.2.4.º] [CE 151.2.5.º] Referéndum del art. 151.2 superado: el proyecto se aprueba por
mayoría de los votos válidamente emitidos en cada una de las provincias del ámbito territorial y el
ámbito comprende alguna provincia, o no hay referéndum que superar.

Interpretación: el predicado es el requisito del apartado 2 para aprobar *el proyecto tal como se
sometió a referéndum*, y por eso exige todas las provincias; no dice que el rechazo de una provincia
impida constituir la Comunidad entre las demás, que es la regla aparte del art. 151.3 (`Resultado151_3`
y `Tramite151.resultado`). Un mismo trámite puede, así, no superar este predicado y sí permitir la
constitución por el apartado 3.
Caso: cuatro provincias, una de ellas rechaza el proyecto en referéndum: el trámite no supera el
art. 151.2 y el Estatuto no se aprueba como tal, pero la Comunidad puede constituirse con las tres
restantes si son limítrofes y lo acuerda la Asamblea de sus Parlamentarios.
Fuente: CE 151.2.4.º y 5.º («aprobado en cada provincia por la mayoría de los votos válidamente
emitidos»), frente a 151.3 («la no aprobación del proyecto de Estatuto por una o varias provincias no
impedirá la constitución entre las restantes de la Comunidad Autónoma proyectada»); LO 2/1980, art. 9,
que desarrolla ese apartado. -/
def Tramite151.ReferendumSuperado (t : Tramite151) : Prop :=
  0 < t.provincias.length ∧ t.provincias.all (fun r => decide r.Aprobado) = true

instance (t : Tramite151) : Decidable t.ReferendumSuperado := by
  unfold Tramite151.ReferendumSuperado
  infer_instance

/-- [CE 151.2] Con acuerdo, el texto va a los plenos de ambas Cámaras para un voto de ratificación;
sin acuerdo, se tramita como proyecto de ley ante las Cortes Generales. -/
def Tramite151.CortesAprobaron (t : Tramite151) : Prop :=
  (t.acuerdo = true → t.ratificacionPorLosPlenos = true) ∧
    (t.acuerdo = false → t.aprobacionLegislativa = true)

instance (t : Tramite151) : Decidable t.CortesAprobaron := by
  unfold Tramite151.CortesAprobaron
  infer_instance

/-- [CE 151.2] Aprobación del Estatuto por la vía del art. 151: mayoría absoluta de la Asamblea de
Parlamentarios en una votación coherente, examen del proyecto por la Comisión Constitucional dentro
del plazo de dos meses, referéndum superado en cada provincia, aprobación por las Cortes por la vía
que corresponda y sanción y promulgación.

Se modelan los requisitos, no la sucesión de los pasos: el referéndum del paso 5.º es posterior a la
aprobación por las Cortes y aquí solo cuenta como condición. Tampoco se modela el concurso y
asistencia de la delegación de la Asamblea proponente en la Comisión (paso 2.º). -/
def Tramite151.Aprobado (diasPorDosMeses : Nat) (t : Tramite151) : Prop :=
  Mayoria.absoluta.Alcanza t.asamblea ∧ t.asamblea.Coherente ∧
    DentroDeDias t.diaDeRemision t.diaDeExamen diasPorDosMeses ∧ t.ReferendumSuperado ∧
      t.CortesAprobaron ∧ t.sancionYPromulgacion = true

instance (diasPorDosMeses : Nat) (t : Tramite151) : Decidable (t.Aprobado diasPorDosMeses) := by
  unfold Tramite151.Aprobado
  infer_instance

/-- Un trámite del art. 151.2 completo y conforme. -/
def tramiteCompleto (acuerdo : Bool) : Tramite151 :=
  { asamblea := { miembros := 50, aFavor := 30, enContra := 20 }
    diaDeRemision := 0
    diaDeExamen := 60
    acuerdo := acuerdo
    ratificacionPorLosPlenos := true
    aprobacionLegislativa := true
    provincias := [⟨600, 400⟩]
    sancionYPromulgacion := true }

example : (tramiteCompleto true).Aprobado 61 := by decide
example : (tramiteCompleto false).Aprobado 61 := by decide
/-- Con una conversión de dos meses en 61 días, el examen el día 60 está en plazo. -/
example : (tramiteCompleto true).Aprobado 60 := by decide

/-- Sin la mayoría absoluta de la Asamblea de Parlamentarios no hay Estatuto del art. 151.2. -/
theorem la_asamblea_necesita_mayoria_absoluta (diasPorDosMeses : Nat) :
    ¬ ({ tramiteCompleto true with asamblea := { miembros := 50, aFavor := 25, enContra := 25 } } :
        Tramite151).Aprobado diasPorDosMeses := by
  have h : ¬ Mayoria.absoluta.Alcanza
      ({ miembros := 50, aFavor := 25, enContra := 25 } : Votacion) := by decide
  intro hc
  exact h hc.1

/-- Fuera del plazo de dos meses para el examen por la Comisión Constitucional no hay Estatuto del
art. 151.2 ([CE 151.2.2.º]). -/
theorem fuera_del_plazo_de_dos_meses_no_hay_estatuto (diasPorDosMeses : Nat)
    (h : diasPorDosMeses < 60) :
    ¬ (tramiteCompleto true).Aprobado diasPorDosMeses := by
  intro hc
  have h2 : (60 : Nat) ≤ 0 + diasPorDosMeses := hc.2.2.1.2
  omega

/-- Si una provincia rechaza el proyecto en referéndum no hay aprobación, aunque las Cámaras lo
ratifiquen y el Rey lo sancione. -/
theorem sin_referendum_no_hay_estatuto (diasPorDosMeses : Nat) (t : Tramite151)
    (h : t.provincias.all (fun r => decide r.Aprobado) = false) : ¬ t.Aprobado diasPorDosMeses := by
  intro hc
  have := hc.2.2.2.1.2
  simp [h] at this

/-- Sin ninguna provincia no hay referéndum que superar y, por tanto, no hay Estatuto del
art. 151.2: el silencio de la lista no aprueba nada ([CE 151.2.4.º]). -/
theorem sin_provincias_no_hay_referendum (diasPorDosMeses : Nat) (t : Tramite151)
    (h : t.provincias = []) : ¬ t.Aprobado diasPorDosMeses := by
  intro hc
  have := hc.2.2.2.1.1
  simp [h] at this

/-- [CE 151.3] Resultado del referéndum del art. 151.2 contado por provincias, con lo que el apartado 3
y su ley orgánica exigen para seguir sin las que rechazaron el proyecto. -/
structure Resultado151_3 where
  /-- Provincias que aprueban el proyecto. -/
  provinciasAprobadas : Nat
  /-- Provincias que lo rechazan. -/
  provinciasQueRechazan : Nat
  /-- ¿Son limítrofes entre sí las provincias que aprobaron, entre las que se constituiría la
  Comunidad? -/
  lasRestantesSonLimitrofes : Bool := false
  /-- ¿La mayoría absoluta de la Asamblea de los Parlamentarios de esas provincias acordó continuar el
  proceso estatutario? -/
  acuerdoDeLaAsamblea : Bool := false
  deriving Repr

/-- [CE 151.3] La no aprobación del proyecto por una o varias provincias no impide la constitución
entre las restantes de la Comunidad proyectada, «en la forma que establezca la ley orgánica prevista en
el apartado 1»: la LO 2/1980 exige que las restantes sean limítrofes y que lo acuerde la mayoría
absoluta de la Asamblea de sus Parlamentarios.

Interpretación: la habilitación del apartado 3 no es automática —«no impedirá» no quiere decir «basta
con que alguna provincia apruebe»—: la forma la fija la ley orgánica del apartado 1 y en ella los dos
requisitos son copulativos. Se modelan como datos del resultado y no como umbrales numéricos, porque el
texto no da cifras: la Asamblea que decide se compone de los Diputados y Senadores elegidos en esas
provincias (art. 151.2.1.º) y la continuidad territorial de las provincias es un juicio, no un número.
Caso: aprueban dos provincias que no son limítrofes entre sí y la Asamblea no se pronuncia: no hay
Comunidad, aunque el apartado 3 no la impida por el número de provincias; si son limítrofes y la
Asamblea de sus Parlamentarios lo acuerda, sí se constituye.
Fuente: CE 151.3 y 151.1 («en la forma que establezca la ley orgánica prevista en el apartado 1»); LO
2/1980, de 18 de enero, art. 9: para continuar el proceso exige «a) Que dichas restantes provincias sean
limítrofes» y «b) Que se decida continuar el proceso estatutario en virtud de acuerdo adoptado por la
mayoría absoluta de la Asamblea de los Parlamentarios correspondientes a las provincias que hubieran
votado afirmativamente el proyecto» (BOE-A-1980-1564). -/
def Resultado151_3.PuedeConstituirse (r : Resultado151_3) : Prop :=
  0 < r.provinciasAprobadas ∧ r.lasRestantesSonLimitrofes = true ∧ r.acuerdoDeLaAsamblea = true

instance (r : Resultado151_3) : Decidable r.PuedeConstituirse :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : (⟨2, 1, true, true⟩ : Resultado151_3).PuedeConstituirse := by decide
example : ¬ (⟨0, 3, true, true⟩ : Resultado151_3).PuedeConstituirse := by decide
example : ¬ (⟨2, 1, false, true⟩ : Resultado151_3).PuedeConstituirse := by decide
example : ¬ (⟨2, 1, true, false⟩ : Resultado151_3).PuedeConstituirse := by decide

/-- El rechazo de una provincia no arrastra a las demás: la Comunidad se constituye entre las que
aprobaron, si son limítrofes y la Asamblea lo acuerda ([CE 151.3]). -/
theorem el_rechazo_parcial_no_impide_la_comunidad :
    (⟨2, 1, true, true⟩ : Resultado151_3).PuedeConstituirse := by decide

/-- [CE 151.3] Sin provincias que aprueben no hay Comunidad que constituir, aunque las restantes sean
limítrofes y la Asamblea lo acuerde. -/
theorem sin_provincias_que_aprueben_no_hay_comunidad (r : Resultado151_3)
    (h : r.provinciasAprobadas = 0) : ¬ r.PuedeConstituirse := by
  simp [Resultado151_3.PuedeConstituirse, h]

/-- [CE 151.3] La habilitación del apartado 3 no se presume: unas provincias que aprueban pero no son
limítrofes no constituyen la Comunidad, por muchas que sean. -/
theorem las_restantes_han_de_ser_limitrofes (r : Resultado151_3)
    (h : r.lasRestantesSonLimitrofes = false) (ha : 0 < r.provinciasAprobadas) :
    ¬ r.PuedeConstituirse := by
  simp [Resultado151_3.PuedeConstituirse, h, ha]

/-- [CE 151.3] Resultado del referéndum de un trámite del art. 151.2, contado por provincias. Los dos
requisitos del apartado 3 no se leen del trámite —los decide la Asamblea de los Parlamentarios y la
continuidad territorial de las provincias— y por eso quedan en `false`. -/
def Tramite151.resultado (t : Tramite151) : Resultado151_3 :=
  { provinciasAprobadas := (t.provincias.filter (fun r => decide r.Aprobado)).length
    provinciasQueRechazan := (t.provincias.filter (fun r => !decide r.Aprobado)).length }

example : (tramiteCompleto true).resultado.provinciasAprobadas = 1 := by decide
example : (tramiteCompleto true).resultado.provinciasQueRechazan = 0 := by decide

/-- [CE 151.2] [CE 151.3] Los dos modelos del referéndum encajan: si el trámite supera el referéndum,
ninguna provincia lo rechazó, de modo que no concurre el supuesto del apartado 3 —su regla no sustituye
la aprobación del apartado 2, solo la completa cuando alguna provincia rechaza. -/
theorem el_referendum_superado_no_deja_provincias_que_rechacen (t : Tramite151)
    (hs : t.ReferendumSuperado) : t.resultado.provinciasQueRechazan = 0 := by
  have h : t.provincias.filter (fun r => !decide r.Aprobado) = [] := by
    rw [List.filter_eq_nil_iff]
    intro r hr
    have h2 : decide r.Aprobado = true := (List.all_eq_true.1 hs.2) r hr
    simp [h2]
  simp [Tramite151.resultado, h]

/-! ## La organización institucional (art. 152) -/

/-- Organización institucional de una Comunidad de las del art. 151. -/
structure OrganizacionInstitucional where
  /-- ¿Se elige la Asamblea Legislativa por sufragio universal? -/
  asambleaPorSufragioUniversal : Bool
  /-- ¿Con representación proporcional que asegure además la de las diversas zonas del territorio? -/
  representacionProporcionalYZonas : Bool
  /-- ¿El Presidente es elegido por la Asamblea de entre sus miembros? -/
  presidenteElegidoPorLaAsamblea : Bool
  /-- ¿El Presidente es nombrado por el Rey? -/
  presidenteNombradoPorElRey : Bool
  /-- ¿Hay un Consejo de Gobierno con funciones ejecutivas y administrativas? -/
  consejoDeGobiernoConFuncionesEjecutivas : Bool
  /-- ¿El Presidente dirige el Consejo de Gobierno y ostenta la suprema representación de la
  Comunidad y la ordinaria del Estado en ella? -/
  presidenteDirigeYRepresenta : Bool
  /-- ¿El Presidente y el Consejo de Gobierno responden políticamente ante la Asamblea? -/
  responsabilidadAnteLaAsamblea : Bool
  /-- ¿Un Tribunal Superior de Justicia culmina la organización judicial en la Comunidad? -/
  tribunalSuperiorDeJusticia : Bool
  /-- ¿Se agotan las sucesivas instancias ante órganos radicados en la Comunidad? -/
  instanciasAgotadasEnElTerritorio : Bool
  deriving Repr

/-- [CE 152.1] Organización institucional conforme: Asamblea Legislativa elegida por sufragio
universal con representación proporcional que asegure las diversas zonas; Consejo de Gobierno con
funciones ejecutivas y administrativas; Presidente elegido por la Asamblea de entre sus miembros y
nombrado por el Rey, que dirige el Consejo de Gobierno y ostenta la suprema representación de la
Comunidad y la ordinaria del Estado en ella; responsabilidad política ante la Asamblea; Tribunal
Superior de Justicia que culmina la organización judicial; instancias agotadas en el territorio. -/
def OrganizacionInstitucional.Conforme (o : OrganizacionInstitucional) : Prop :=
  o.asambleaPorSufragioUniversal = true ∧ o.representacionProporcionalYZonas = true ∧
    o.consejoDeGobiernoConFuncionesEjecutivas = true ∧ o.presidenteElegidoPorLaAsamblea = true ∧
      o.presidenteNombradoPorElRey = true ∧ o.presidenteDirigeYRepresenta = true ∧
        o.responsabilidadAnteLaAsamblea = true ∧ o.tribunalSuperiorDeJusticia = true ∧
          o.instanciasAgotadasEnElTerritorio = true

instance (o : OrganizacionInstitucional) : Decidable o.Conforme := by
  unfold OrganizacionInstitucional.Conforme
  infer_instance

/-- Organización institucional de prueba; los campos a `false` son los que se dejan incumplidos. -/
def organizacionDePrueba : OrganizacionInstitucional :=
  { asambleaPorSufragioUniversal := true
    representacionProporcionalYZonas := true
    consejoDeGobiernoConFuncionesEjecutivas := true
    presidenteElegidoPorLaAsamblea := true
    presidenteNombradoPorElRey := true
    presidenteDirigeYRepresenta := true
    responsabilidadAnteLaAsamblea := true
    tribunalSuperiorDeJusticia := true
    instanciasAgotadasEnElTerritorio := true }

example : organizacionDePrueba.Conforme := by decide
example : ¬ ({ organizacionDePrueba with presidenteNombradoPorElRey := false } :
    OrganizacionInstitucional).Conforme := by decide
example : ¬ ({ organizacionDePrueba with responsabilidadAnteLaAsamblea := false } :
    OrganizacionInstitucional).Conforme := by decide
/-- Sin Consejo de Gobierno con funciones ejecutivas y administrativas no se cumple el art. 152.1. -/
example : ¬ ({ organizacionDePrueba with consejoDeGobiernoConFuncionesEjecutivas := false } :
    OrganizacionInstitucional).Conforme := by decide
/-- Un Presidente que no dirija el Consejo de Gobierno ni represente a la Comunidad tampoco. -/
example : ¬ ({ organizacionDePrueba with presidenteDirigeYRepresenta := false } :
    OrganizacionInstitucional).Conforme := by decide

/-- El Presidente de la Comunidad lo nombra el Rey, pero lo elige la Asamblea: el nombramiento real
no es elección. -/
theorem el_presidente_lo_elige_la_asamblea (o : OrganizacionInstitucional) (h : o.Conforme) :
    o.presidenteElegidoPorLaAsamblea = true := h.2.2.2.1

/-- El Consejo de Gobierno del art. 152.1 tiene funciones ejecutivas y administrativas: una
organización que no lo prevea no es conforme. -/
theorem sin_consejo_de_gobierno_no_es_conforme (o : OrganizacionInstitucional)
    (h : o.consejoDeGobiernoConFuncionesEjecutivas = false) : ¬ o.Conforme := by
  simp [OrganizacionInstitucional.Conforme, h]

/-- Sin Tribunal Superior de Justicia la organización del art. 152.1 no está completa. -/
theorem sin_tribunal_superior_no_es_conforme (o : OrganizacionInstitucional)
    (h : o.tribunalSuperiorDeJusticia = false) : ¬ o.Conforme := by
  simp [OrganizacionInstitucional.Conforme, h]

/-- Modificación de un Estatuto ya sancionado y promulgado. -/
structure ModificacionEstatuto where
  /-- ¿Se sigue el procedimiento establecido en el propio Estatuto? -/
  porElProcedimientoDelEstatuto : Bool
  /-- ¿Hay referéndum entre los electores inscritos en los censos correspondientes? -/
  conReferendum : Bool
  /-- ¿La aprueban las Cortes Generales por ley orgánica (art. 147.3)? -/
  aprobadaPorLasCortesPorLeyOrganica : Bool := true
  deriving Repr

/-- [CE 152.2] Los Estatutos aprobados por la vía del art. 151 solo pueden modificarse mediante los
procedimientos en ellos establecidos y con referéndum entre los electores inscritos en los censos
correspondientes. La reforma sigue siendo la del art. 147.3: las Cortes la aprueban por ley orgánica,
además de cumplirse estas dos exigencias.

Interpretación: la aprobación por las Cortes Generales mediante ley orgánica del art. 147.3 («en
todo caso») se acumula a los requisitos del art. 152.2 (procedimiento estatutario y referéndum): el
referéndum no sustituye a la ley orgánica de las Cortes, ni viceversa.
Caso: una reforma de un Estatuto del art. 151 aprobada por el Parlamento autonómico y ratificada en
referéndum, pero sin ley orgánica de las Cortes Generales, no es válida; tampoco lo es con ley
orgánica de las Cortes pero sin referéndum.
Fuente: CE 152.2 y 147.3; Sinopsis del art. 152
(https://constitucion.congreso.es/detalle-articulo?numero=152). -/
def ModificacionEstatuto.Valida (m : ModificacionEstatuto) : Prop :=
  m.porElProcedimientoDelEstatuto = true ∧ m.conReferendum = true ∧
    m.aprobadaPorLasCortesPorLeyOrganica = true

instance (m : ModificacionEstatuto) : Decidable m.Valida := by
  unfold ModificacionEstatuto.Valida
  infer_instance

example : (⟨true, true, true⟩ : ModificacionEstatuto).Valida := by decide
example : ¬ (⟨true, false, true⟩ : ModificacionEstatuto).Valida := by decide
example : ¬ (⟨false, true, true⟩ : ModificacionEstatuto).Valida := by decide
example : ¬ (⟨true, true, false⟩ : ModificacionEstatuto).Valida := by decide

/-- El art. 152.2 añade el referéndum al procedimiento del art. 147.3: una reforma que cumple el
147.3 (procedimiento del Estatuto y ley orgánica de las Cortes) no basta para modificar un Estatuto
del art. 151. -/
theorem el_151_exige_un_referendum_que_el_147_3_no_exige :
    (⟨true, true, .leyOrganica⟩ : ReformaEstatuto).Valida ∧
      ¬ (ModificacionEstatuto.mk true false true).Valida := by
  decide

/-- La modificación de un Estatuto del art. 151 exige además la ley orgánica de las Cortes: el
referéndum no la sustituye ([CE 152.2] con el art. 147.3). -/
theorem la_modificacion_exige_las_cortes (m : ModificacionEstatuto)
    (h : m.aprobadaPorLasCortesPorLeyOrganica = false) : ¬ m.Valida := by
  simp [ModificacionEstatuto.Valida, h]

/-- [CE 152.3] Circunscripción territorial propia creada por agrupación de municipios limítrofes. -/
structure Circunscripcion where
  /-- ¿Se crea por agrupación de municipios limítrofes? -/
  porAgrupacionDeMunicipiosLimitrofes : Bool
  /-- ¿Se le reconoce plena personalidad jurídica? -/
  personalidadJuridicaPlena : Bool
  deriving Repr

/-- [CE 152.3] Los Estatutos pueden establecer circunscripciones propias mediante la agrupación de
municipios limítrofes; gozan de plena personalidad jurídica. -/
def Circunscripcion.Conforme (c : Circunscripcion) : Prop :=
  c.porAgrupacionDeMunicipiosLimitrofes = true ∧ c.personalidadJuridicaPlena = true

instance (c : Circunscripcion) : Decidable c.Conforme := by
  unfold Circunscripcion.Conforme
  infer_instance

example : (⟨true, true⟩ : Circunscripcion).Conforme := by decide
example : ¬ (⟨false, true⟩ : Circunscripcion).Conforme := by decide
example : ¬ (⟨true, false⟩ : Circunscripcion).Conforme := by decide

/-- Una circunscripción que no agrupe municipios limítrofes no es conforme con el art. 152.3. -/
theorem sin_municipios_limitrofes_no_hay_circunscripcion (c : Circunscripcion)
    (h : c.porAgrupacionDeMunicipiosLimitrofes = false) : ¬ c.Conforme := by
  simp [Circunscripcion.Conforme, h]


/-! ## El control de las Comunidades (art. 153) -/

/-- Objeto del control sobre las Comunidades Autónomas. -/
inductive ObjetoDeControl where
  /-- [CE 153.a] Disposiciones normativas con fuerza de ley. -/
  | disposicionesConFuerzaDeLey
  /-- [CE 153.b] Ejercicio de funciones delegadas del art. 150.2. -/
  | funcionesDelegadas
  /-- [CE 153.c] La administración autónoma y sus normas reglamentarias. -/
  | administracionYReglamentos
  /-- [CE 153.d] La actividad económica y presupuestaria. -/
  | actividadEconomicaYPresupuestaria
  deriving Repr, DecidableEq

/-- Quién ejerce el control. -/
inductive Controlador where
  /-- [CE 153.a] -/
  | tribunalConstitucional
  /-- [CE 153.b] -/
  | gobierno
  /-- [CE 153.c] -/
  | jurisdiccionContenciosoAdministrativa
  /-- [CE 153.d] -/
  | tribunalDeCuentas
  deriving Repr, DecidableEq

/-- [CE 153] El control de las Comunidades se ejerce por el Tribunal Constitucional (disposiciones
con fuerza de ley), por el Gobierno (funciones delegadas), por la jurisdicción
contencioso-administrativa (administración autónoma y reglamentos) y por el Tribunal de Cuentas
(actividad económica y presupuestaria).

El apartado c) reparte el control de la administración autónoma y de sus reglamentos, pero no cierra las
vías por las que el Tribunal Constitucional puede enjuiciar un reglamento autonómico: sin perjuicio de
los arts. 161.2 (LOTC 76-77) y 161.1.c (LOTC 62-67). -/
def controla : ObjetoDeControl → Controlador → Prop
  | .disposicionesConFuerzaDeLey, .tribunalConstitucional => True
  | .funcionesDelegadas, .gobierno => True
  | .administracionYReglamentos, .jurisdiccionContenciosoAdministrativa => True
  | .actividadEconomicaYPresupuestaria, .tribunalDeCuentas => True
  | _, _ => False

instance : (o : ObjetoDeControl) → (c : Controlador) → Decidable (controla o c) :=
  fun o c => by cases o <;> cases c <;> simp only [controla] <;> infer_instance

example : controla .disposicionesConFuerzaDeLey .tribunalConstitucional := by decide
example : controla .funcionesDelegadas .gobierno := by decide
example : controla .administracionYReglamentos .jurisdiccionContenciosoAdministrativa := by decide
example : controla .actividadEconomicaYPresupuestaria .tribunalDeCuentas := by decide
example : ¬ controla .administracionYReglamentos .tribunalConstitucional := by decide
example : ¬ controla .disposicionesConFuerzaDeLey .tribunalDeCuentas := by decide

/-- [CE 153.b] El Gobierno solo controla el ejercicio de las funciones delegadas del art. 150.2: no
juzga las leyes ni los reglamentos autonómicos. -/
theorem el_gobierno_solo_controla_lo_delegado (o : ObjetoDeControl) (h : controla o .gobierno) :
    o = .funcionesDelegadas := by
  cases o <;> simp_all [controla]

/-- [CE 153.c] [CE 153.a] Por el apartado c) el control de la administración autónoma y de sus normas
reglamentarias está en la jurisdicción contencioso-administrativa, no en el Tribunal Constitucional. El
enunciado no niega que el Tribunal pueda enjuiciar un reglamento autonómico: eso va por otro título,
sin perjuicio de los arts. 161.2 (LOTC 76-77: impugnación por el Gobierno de «las disposiciones
normativas sin fuerza de Ley y resoluciones emanadas de cualquier órgano de las Comunidades Autónomas»,
con la suspensión y el procedimiento de los arts. 62 a 67) y 161.1.c (LOTC 62-67: conflictos de
competencia), que son los que abren esa puerta.
Caso: un reglamento autonómico anulado por la Sala de lo contencioso-administrativo es control del
153.c; el mismo reglamento impugnado por el Gobierno ante el Tribunal Constitucional lo es del 161.2 y de
la LOTC 76, no de este apartado.
Fuente: CE 153.c y 161; LOTC 76 y 77 (fuentes/es/BOE-A-1979-23709.md), que atribuyen al Gobierno la
impugnación de las disposiciones y resoluciones autonómicas sin fuerza de ley y remiten el procedimiento
a los arts. 62 a 67; Sinopsis del art. 153
(https://constitucion.congreso.es/detalle-articulo?numero=153). -/
theorem el_control_del_153_c_no_lleva_los_reglamentos_al_constitucional :
    ¬ controla .administracionYReglamentos .tribunalConstitucional := by decide

/-- [CE 153.b] El control del Gobierno sobre las funciones delegadas exige previo dictamen del Consejo
de Estado. -/
structure ControlDelGobierno where
  objeto : ObjetoDeControl
  /-- ¿Hay dictamen previo del Consejo de Estado? -/
  conDictamenDelConsejoDeEstado : Bool
  deriving Repr

/-- [CE 153.b] El control del Gobierno solo alcanza a las funciones delegadas y requiere dictamen
previo del Consejo de Estado. -/
def ControlDelGobierno.Valido (c : ControlDelGobierno) : Prop :=
  c.objeto = .funcionesDelegadas ∧ c.conDictamenDelConsejoDeEstado = true

instance (c : ControlDelGobierno) : Decidable c.Valido := by
  unfold ControlDelGobierno.Valido
  infer_instance

example : (⟨.funcionesDelegadas, true⟩ : ControlDelGobierno).Valido := by decide
example : ¬ (⟨.funcionesDelegadas, false⟩ : ControlDelGobierno).Valido := by decide
example : ¬ (⟨.administracionYReglamentos, true⟩ : ControlDelGobierno).Valido := by decide

/-- Sin dictamen del Consejo de Estado el Gobierno no puede controlar las funciones delegadas. -/
theorem sin_dictamen_no_hay_control_del_gobierno (c : ControlDelGobierno)
    (h : c.conDictamenDelConsejoDeEstado = false) : ¬ c.Valido := by
  simp [ControlDelGobierno.Valido, h]

/-! ## El Delegado del Gobierno (art. 154) -/

/-- [CE 154] Delegado del Gobierno en el territorio de una Comunidad. -/
structure DelegadoDelGobierno where
  /-- Quién lo nombra. -/
  nombradoPor : Organo
  /-- ¿Dirige la Administración del Estado en el territorio de la Comunidad? -/
  dirigeLaAdministracionDelEstado : Bool
  /-- ¿La coordina, cuando proceda, con la administración propia de la Comunidad? -/
  coordinaConLaComunidad : Bool
  deriving Repr

/-- [CE 154] Un Delegado conforme es nombrado por el Gobierno y dirige la Administración del Estado
en el territorio de la Comunidad, coordinándola cuando proceda. -/
def DelegadoDelGobierno.Conforme (d : DelegadoDelGobierno) : Prop :=
  d.nombradoPor = .gobierno ∧ d.dirigeLaAdministracionDelEstado = true

instance (d : DelegadoDelGobierno) : Decidable d.Conforme := by
  unfold DelegadoDelGobierno.Conforme
  infer_instance

example : (⟨.gobierno, true, true⟩ : DelegadoDelGobierno).Conforme := by decide
example : ¬ (⟨.cortesGenerales, true, true⟩ : DelegadoDelGobierno).Conforme := by decide
example : ¬ (⟨.gobierno, false, true⟩ : DelegadoDelGobierno).Conforme := by decide

/-- El Delegado del Gobierno lo nombra el Gobierno, no la Comunidad ni las Cámaras. -/
theorem el_delegado_lo_nombra_el_gobierno (d : DelegadoDelGobierno) (h : d.Conforme) :
    d.nombradoPor = .gobierno := h.1

/-- La coordinación con la administración autonómica procede «cuando proceda»: no es condición de
validez del nombramiento. -/
theorem la_coordinacion_no_condiciona_el_nombramiento :
    (⟨.gobierno, true, false⟩ : DelegadoDelGobierno).Conforme := by decide

/-! ## La coacción estatal (art. 155) -/

/-- Presupuestos y trámite de las medidas del art. 155.1. -/
structure Coaccion where
  /-- ¿La Comunidad incumple obligaciones que la Constitución u otras leyes le imponen? -/
  incumplimiento : Bool
  /-- ¿Actúa de forma que atenta gravemente al interés general de España? -/
  atentaAlInteresGeneral : Bool
  /-- ¿Hay requerimiento previo al Presidente de la Comunidad? -/
  requerimientoAlPresidente : Bool
  /-- ¿Fue atendido el requerimiento? -/
  atendidoElRequerimiento : Bool
  /-- Votación del Senado sobre la adopción de las medidas. -/
  senado : Votacion
  deriving Repr

/-- [CE 155.1] El Gobierno puede adoptar las medidas necesarias si la Comunidad incumple sus
obligaciones o atenta gravemente al interés general, previo requerimiento al Presidente de la
Comunidad y, de no ser atendido, con la aprobación por mayoría absoluta del Senado. La votación ha
de ser coherente: no se aprueba con más votos que senadores.

Interpretación: el art. 155 no es un título ordinario de intervención, sino un remedio subsidiario
—solo para los supuestos del precepto—, extraordinario y temporal, sujeto al fin de restablecer el
orden constitucional: no caben las medidas que supriman la autonomía ni las que la limiten
indefinidamente en el tiempo, ni las que priven de vigencia a las normas autonómicas. `Habilitada`
comprueba los presupuestos y el trámite, no el contenido de las medidas, porque `Coaccion` no lo
recoge: ese límite queda fuera del modelo.
Caso: el acuerdo del Senado de 27 de octubre de 2017 hacía depender de autorización estatal la
validez de las normas y actos publicados en el diario oficial de la Generalitat; los campos de
`Coaccion` de ese caso —incumplimiento, requerimiento desatendido y mayoría absoluta del Senado— dan
`Habilitada` con independencia del contenido de las medidas, y la STC 89/2019 anuló esa previsión por
dejar sin vigencia normas autonómicas.
Fuente: STC 89/2019, de 2 de julio (BOE-A-2019-11901,
https://www.boe.es/buscar/doc.php?id=BOE-A-2019-11901), que califica la coerción de subsidiaria,
extraordinaria y temporal y anula la previsión de falta de vigencia de las normas de la Generalitat;
Sinopsis del art. 155 (https://constitucion.congreso.es/detalle-articulo?numero=155); RS art. 189
(fuentes/es/BOE-A-1994-10830.md), que obliga al Gobierno a justificar ante el Senado el
requerimiento y su incumplimiento. -/
def Coaccion.Habilitada (c : Coaccion) : Prop :=
  (c.incumplimiento = true ∨ c.atentaAlInteresGeneral = true) ∧
    c.requerimientoAlPresidente = true ∧ c.atendidoElRequerimiento = false ∧
    Mayoria.absoluta.Alcanza c.senado ∧ c.senado.Coherente

instance (c : Coaccion) : Decidable c.Habilitada := by
  unfold Coaccion.Habilitada
  infer_instance

/-- Caso de prueba: incumplimiento, requerimiento no atendido y mayoría absoluta del Senado. -/
def coaccionDePrueba : Coaccion :=
  { incumplimiento := true
    atentaAlInteresGeneral := false
    requerimientoAlPresidente := true
    atendidoElRequerimiento := false
    senado := { miembros := 265, aFavor := 140, enContra := 120 } }

example : coaccionDePrueba.Habilitada := by decide
example : ¬ ({ coaccionDePrueba with senado := { miembros := 265, aFavor := 132, enContra := 130 } } :
    Coaccion).Habilitada := by decide
example : ¬ ({ coaccionDePrueba with requerimientoAlPresidente := false } : Coaccion).Habilitada := by
  decide
example : ¬ ({ coaccionDePrueba with atendidoElRequerimiento := true } : Coaccion).Habilitada := by
  decide
example : ¬ ({ coaccionDePrueba with incumplimiento := false } : Coaccion).Habilitada := by decide

/-- Sin requerimiento previo al Presidente de la Comunidad no hay coacción, aunque el Senado la
apruebe por unanimidad. -/
theorem sin_requerimiento_no_hay_coaccion (c : Coaccion)
    (h : c.requerimientoAlPresidente = false) : ¬ c.Habilitada := by
  simp [Coaccion.Habilitada, h]

/-- Atendido el requerimiento, el Gobierno no puede adoptar las medidas del art. 155.1. -/
theorem atendido_el_requerimiento_no_hay_coaccion (c : Coaccion)
    (h : c.atendidoElRequerimiento = true) : ¬ c.Habilitada := by
  simp [Coaccion.Habilitada, h]

/-- Sin mayoría absoluta del Senado no hay coacción, aunque la Comunidad incumpla y no haya atendido
el requerimiento. -/
theorem sin_absoluta_del_senado_no_hay_coaccion (c : Coaccion)
    (h : ¬ Mayoria.absoluta.Alcanza c.senado) : ¬ c.Habilitada := by
  simp [Coaccion.Habilitada, h]

/-- La coacción del art. 155.1 no depende del Congreso: la Constitución solo exige la aprobación del
Senado. -/
theorem la_coaccion_solo_exige_el_senado (c : Coaccion) (h : c.Habilitada) :
    Mayoria.absoluta.Alcanza c.senado := h.2.2.2.1

/-- Una votación del Senado con más votos que senadores no habilita la coacción del art. 155.1,
aunque la mayoría aritmética salga: no se aprueba con votos que no existen. -/
theorem una_votacion_incoherente_no_habilita_la_coaccion (c : Coaccion)
    (h : ¬ c.senado.Coherente) : ¬ c.Habilitada := by
  intro hc
  exact h hc.2.2.2.2

/-- Instrucciones del Gobierno a las autoridades de las Comunidades para ejecutar las medidas del
art. 155.1. -/
structure Instrucciones where
  /-- ¿Se dan para ejecutar las medidas ya adoptadas? -/
  paraEjecutarLasMedidas : Bool
  /-- ¿Se dirigen a autoridades de la Comunidad? -/
  aAutoridadesDeLaComunidad : Bool
  deriving Repr

/-- [CE 155.2] Para la ejecución de las medidas del apartado anterior el Gobierno puede dar
instrucciones a todas las autoridades de las Comunidades Autónomas. -/
def Instrucciones.Admisibles (i : Instrucciones) : Prop :=
  i.paraEjecutarLasMedidas = true ∧ i.aAutoridadesDeLaComunidad = true

instance (i : Instrucciones) : Decidable i.Admisibles := by
  unfold Instrucciones.Admisibles
  infer_instance

example : (⟨true, true⟩ : Instrucciones).Admisibles := by decide
example : ¬ (⟨false, true⟩ : Instrucciones).Admisibles := by decide
example : ¬ (⟨true, false⟩ : Instrucciones).Admisibles := by decide

/-- Las instrucciones del art. 155.2 no son un título autónomo: solo caben para ejecutar las medidas
del art. 155.1. -/
theorem las_instrucciones_dependen_de_las_medidas (i : Instrucciones)
    (h : i.paraEjecutarLasMedidas = false) : ¬ i.Admisibles := by
  simp [Instrucciones.Admisibles, h]

/-! ## La Hacienda autonómica (arts. 156-158) -/

/-- Principios a los que se sujeta la autonomía financiera. -/
inductive PrincipioFinanciero where
  /-- [CE 156.1] Coordinación con la Hacienda estatal. -/
  | coordinacionConLaHaciendaEstatal
  /-- [CE 156.1] Solidaridad entre todos los españoles. -/
  | solidaridadEntreTodosLosEspanoles
  deriving Repr, DecidableEq

/-- Principios del art. 156.1. -/
def principiosFinancieros : List PrincipioFinanciero :=
  [.coordinacionConLaHaciendaEstatal, .solidaridadEntreTodosLosEspanoles]

/-- [CE 156.1] La autonomía financiera de las Comunidades se ejerce con arreglo a los principios de
coordinación con la Hacienda estatal y de solidaridad entre todos los españoles.

Interpretación: los dos principios son acumulativos. El precepto dice «con arreglo a los principios de
coordinación con la Hacienda estatal y de solidaridad entre todos los españoles»: la conjunción no
ofrece elegir, de modo que un sistema que coordine y no sea solidario no cumple el art. 156.1.
`aplicados` es la lista de principios que el sistema aplica de hecho; se exige que contenga los dos,
no que sean los únicos.
Caso: una Comunidad que rinde sus cuentas al Ministerio y ajusta su política presupuestaria a la del
Estado, sin mecanismo alguno de solidaridad —ni aportación al Fondo de Compensación ni a los fondos de
nivelación—, coordina pero no cumple el art. 156.1 (`¬ RespetaLosPrincipios
[.coordinacionConLaHaciendaEstatal]`); con la lectura disyuntiva pasaría por buena.
Fuente: CE 156.1; LOFCA (BOE-A-1980-21166) art. 2.1, que lo desarrolla: «la actividad financiera de
las Comunidades Autónomas se ejercerá en coordinación con la Hacienda del Estado, con arreglo a los
siguientes principios», entre ellos la «solidaridad entre las diversas nacionalidades y regiones»
(letra e), en `fuentes/es/BOE-A-1980-21166.md`. -/
def RespetaLosPrincipios (aplicados : List PrincipioFinanciero) : Prop :=
  contieneATodos aplicados principiosFinancieros = true

instance (aplicados : List PrincipioFinanciero) : Decidable (RespetaLosPrincipios aplicados) :=
  inferInstanceAs (Decidable (_ = true))

example : RespetaLosPrincipios principiosFinancieros := by decide
example : ¬ RespetaLosPrincipios [.coordinacionConLaHaciendaEstatal] := by decide
example : ¬ RespetaLosPrincipios [] := by decide

/-- La autonomía financiera no es incondicionada: sin el principio de solidaridad no se cumple el
art. 156.1, aunque haya coordinación con la Hacienda estatal. -/
theorem sin_solidaridad_no_hay_autonomia_financiera :
    ¬ RespetaLosPrincipios [.coordinacionConLaHaciendaEstatal] := by decide

/-- Colaboración de una Comunidad en la recaudación, gestión y liquidación de los recursos
tributarios del Estado. -/
structure ColaboracionTributaria where
  /-- ¿Lo prevén las leyes y el Estatuto? -/
  previstaEnLasLeyesYElEstatuto : Bool
  deriving Repr

/-- [CE 156.2] Las Comunidades pueden actuar como delegados o colaboradores del Estado en la
recaudación, gestión y liquidación de los recursos tributarios de éste, de acuerdo con las leyes y
los Estatutos. -/
def ColaboracionTributaria.Admisible (c : ColaboracionTributaria) : Prop :=
  c.previstaEnLasLeyesYElEstatuto = true

instance (c : ColaboracionTributaria) : Decidable c.Admisible :=
  inferInstanceAs (Decidable (_ = true))

example : (⟨true⟩ : ColaboracionTributaria).Admisible := by decide
example : ¬ (⟨false⟩ : ColaboracionTributaria).Admisible := by decide

/-- Clases de recursos de las Comunidades: las cinco del elenco del art. 157.1, que no cierra la
lista (ver `Recurso.EsDel157_1`). -/
inductive RecursoAutonomico where
  /-- [CE 157.1.a] Impuestos cedidos, recargos sobre impuestos estatales y participaciones en los
  ingresos del Estado. -/
  | impuestosCedidosYRecargos
  /-- [CE 157.1.b] Sus propios impuestos, tasas y contribuciones especiales. -/
  | impuestosTasasYContribucionesPropias
  /-- [CE 157.1.c] Transferencias del Fondo de Compensación interterritorial y otras asignaciones con
  cargo a los Presupuestos Generales del Estado. -/
  | fondoDeCompensacionYAsignaciones
  /-- [CE 157.1.d] Rendimientos de su patrimonio e ingresos de derecho privado. -/
  | rendimientosDelPatrimonio
  /-- [CE 157.1.e] El producto de las operaciones de crédito. -/
  | productoDeOperacionesDeCredito
  deriving Repr, DecidableEq

/-- Recursos enumerados por el art. 157.1. -/
def recursosPrevistos : List RecursoAutonomico :=
  [.impuestosCedidosYRecargos, .impuestosTasasYContribucionesPropias,
    .fondoDeCompensacionYAsignaciones, .rendimientosDelPatrimonio, .productoDeOperacionesDeCredito]

/-- Un recurso de una Comunidad: la clase del art. 157.1 a que pertenece. `none` es un recurso que no
encaja en ninguna de las cinco clases —no necesariamente un ingreso improcedente: el producto de las
multas y sanciones y los precios públicos propios están en ese caso. -/
structure Recurso where
  /-- Clase del art. 157.1 a que pertenece el recurso, si pertenece a alguna. -/
  clase : Option RecursoAutonomico := none
  deriving Repr

/-- [CE 157.1] Un recurso de una Comunidad encaja en una de las cinco clases del art. 157.1.

Interpretación: las cinco clases son el elenco del precepto, no un *numerus clausus*. El art. 157.1
enumera de dónde proceden los recursos de las Comunidades, pero no cierra la lista: la propia LOFCA,
dictada «de conformidad con el apartado 1 del artículo 157 de la Constitución», añade en su art. 4.1
dos clases que no encajan literalmente en ninguna de las cinco —el producto de las multas y sanciones
y los precios públicos propios—. Este predicado dice «encaja en el elenco del 157.1», no «es un
recurso de la Comunidad».
Caso: los precios públicos propios que una Comunidad cobra por la expedición de títulos y la venta de
pliegos son ingresos suyos conformes al art. 157.1, pero en este modelo quedan con `clase := none` y
`¬ r.EsDel157_1`: no encajan en las cinco clases. Con la lectura de lista cerrada habría que forzarlos
en una clase que no les corresponde o tenerlos por contrarios al precepto.
Fuente: CE 157.1; LOFCA (LO 8/1980, BOE-A-1980-21166) art. 4.1, letra h) —«El producto de las multas
y sanciones en el ámbito de su competencia»— e i) —«Sus propios precios públicos»—, en
`fuentes/es/BOE-A-1980-21166.md`. -/
def Recurso.EsDel157_1 (r : Recurso) : Prop := r.clase.isSome = true

instance (r : Recurso) : Decidable r.EsDel157_1 := inferInstanceAs (Decidable (_ = true))

example : (⟨some .productoDeOperacionesDeCredito⟩ : Recurso).EsDel157_1 := by decide
example : (⟨some .impuestosCedidosYRecargos⟩ : Recurso).EsDel157_1 := by decide
example : ¬ (⟨none⟩ : Recurso).EsDel157_1 := by decide

/-- [CE 157.1] Un recurso que no encaja en ninguna de las cinco clases no encaja en el elenco del art.
157.1.

El teorema no afirma que la enumeración sea cerrada: `EsDel157_1` mide la pertenencia al elenco, y un
recurso fuera de él —el producto de las multas y sanciones, los precios públicos propios (LOFCA
art. 4.1.h y i)— no deja por eso de ser recurso de la Comunidad. -/
theorem un_recurso_sin_clase_no_encaja (r : Recurso) (h : r.clase = none) :
    ¬ r.EsDel157_1 := by
  simp [Recurso.EsDel157_1, h]

/-- [CE 157.1] La lista del art. 157.1 tiene cinco clases. -/
theorem la_lista_de_recursos_tiene_cinco_clases : recursosPrevistos.length = 5 := rfl

/-- Medida tributaria de una Comunidad. -/
structure MedidaTributaria where
  /-- ¿Grava bienes situados fuera de su territorio? -/
  gravaBienesFueraDeSuTerritorio : Bool
  /-- ¿Obstaculiza la libre circulación de mercancías o servicios? -/
  obstaculizaLaLibreCirculacion : Bool
  deriving Repr

/-- [CE 157.2] Las Comunidades no pueden adoptar medidas tributarias sobre bienes situados fuera de
su territorio ni que obstaculicen la libre circulación de mercancías o servicios.

Interpretación: el art. 157.2 tiene dos límites y solo dos: el territorio y la unidad de mercado. La
prohibición de que un tributo autonómico recaiga sobre hechos imponibles gravados por el Estado —la
doble imposición— no está en el 157.2; la establece la LOFCA, y por eso no se modela aquí como límite
constitucional.
Caso: un recargo autonómico sobre un tributo estatal grava un hecho imponible ya gravado por el Estado
y no es por eso una medida «prohibida» en el sentido del art. 157.2: se enjuicia bajo el art. 6.2 de la
LOFCA. En cambio, un impuesto autonómico que grave el patrimonio de quien reside en otra Comunidad sí
está prohibido por el 157.2, aunque recaude poco.
Fuente: CE 157.2; LOFCA (BOE-A-1980-21166) art. 6.2 —«Los tributos que establezcan las Comunidades
Autónomas no podrán recaer sobre hechos imponibles gravados por el Estado»—, en
`fuentes/es/BOE-A-1980-21166.md`. -/
def MedidaTributaria.Prohibida (m : MedidaTributaria) : Prop :=
  m.gravaBienesFueraDeSuTerritorio = true ∨ m.obstaculizaLaLibreCirculacion = true

instance (m : MedidaTributaria) : Decidable m.Prohibida :=
  inferInstanceAs (Decidable (_ ∨ _))

example : (⟨true, false⟩ : MedidaTributaria).Prohibida := by decide
example : (⟨false, true⟩ : MedidaTributaria).Prohibida := by decide
example : ¬ (⟨false, false⟩ : MedidaTributaria).Prohibida := by decide

/-- Una medida tributaria que grave bienes de fuera de la Comunidad está prohibida aunque no
obstaculice la circulación. -/
theorem gravar_fuera_del_territorio_esta_prohibido :
    (⟨true, false⟩ : MedidaTributaria).Prohibida := by decide

/-- [CE 157.3] El ejercicio de las competencias financieras, las normas para resolver los conflictos y
las formas de colaboración financiera se regulan mediante ley orgánica.

Interpretación: el precepto reserva a ley orgánica tres materias distintas —competencias financieras,
resolución de conflictos y colaboración financiera— y el modelo exige ley orgánica para las tres por
igual, sin graduarlas, porque el texto no distingue. La LOFCA es esa ley orgánica.
Caso: la reforma del régimen de recursos de las Comunidades o del procedimiento de la Junta Arbitral no
puede hacerse por ley ordinaria ni por reglamento; una ley ordinaria que reordenara las competencias
financieras de las Comunidades no cumple el art. 157.3.
Fuente: CE 157.3; LOFCA (LO 8/1980, BOE-A-1980-21166), ley orgánica que desarrolla esos bloques —los
recursos y las competencias financieras en los arts. 4-21 y la resolución de conflictos por la Junta
Arbitral en los arts. 23-24—, en `fuentes/es/BOE-A-1980-21166.md`. -/
def regulacionDeLasCompetenciasFinancieras (norma : TipoNorma) : Prop := norma = .leyOrganica

instance (norma : TipoNorma) : Decidable (regulacionDeLasCompetenciasFinancieras norma) :=
  inferInstanceAs (Decidable (norma = .leyOrganica))

example : regulacionDeLasCompetenciasFinancieras .leyOrganica := by decide
example : ¬ regulacionDeLasCompetenciasFinancieras .leyOrdinaria := by decide

/-- Asignación a las Comunidades en los Presupuestos Generales del Estado. -/
structure AsignacionPresupuestaria where
  /-- ¿Se calcula en función del volumen de servicios y actividades estatales asumidos? -/
  enFuncionDeLosServiciosAsumidos : Bool
  /-- ¿Garantiza un nivel mínimo en la prestación de los servicios públicos fundamentales? -/
  garantizaNivelMinimo : Bool
  deriving Repr

/-- [CE 158.1] La asignación en los Presupuestos Generales del Estado se establece en función del
volumen de los servicios y actividades estatales asumidos y de la garantía de un nivel mínimo en la
prestación de los servicios públicos fundamentales.

Interpretación: los dos criterios son acumulativos —«en función del volumen ... y de la garantía»—, de
modo que una asignación que atienda al coste de los servicios asumidos sin asegurar el nivel mínimo no
cumple el precepto, ni al revés. El nivel mínimo se mide por referencia al nivel medio del territorio.
Caso: repartir la asignación por población y competencias asumidas, sin suelo que garantice sanidad,
educación y servicios sociales esenciales, deja el art. 158.1 sin cumplir, que es lo que comprueba el
caso `¬ (⟨true, false⟩ : AsignacionPresupuestaria).Conforme`.
Fuente: CE 158.1; LOFCA (BOE-A-1980-21166) art. 15.1 —el «nivel mínimo de los servicios públicos
fundamentales», que son educación, sanidad y servicios sociales esenciales, y que no se cubre «cuando
su cobertura se desvíe del nivel medio de los mismos en el territorio nacional»— y art. 15.2, dictado
«en cumplimiento del artículo 158.1 de la Constitución»; también el art. 2.1.c, sobre la garantía de
un «nivel base equivalente»; en `fuentes/es/BOE-A-1980-21166.md`. -/
def AsignacionPresupuestaria.Conforme (a : AsignacionPresupuestaria) : Prop :=
  a.enFuncionDeLosServiciosAsumidos = true ∧ a.garantizaNivelMinimo = true

instance (a : AsignacionPresupuestaria) : Decidable a.Conforme := by
  unfold AsignacionPresupuestaria.Conforme
  infer_instance

example : (⟨true, true⟩ : AsignacionPresupuestaria).Conforme := by decide
example : ¬ (⟨true, false⟩ : AsignacionPresupuestaria).Conforme := by decide
example : ¬ (⟨false, true⟩ : AsignacionPresupuestaria).Conforme := by decide

/-- Destino de los recursos del Fondo de Compensación. -/
inductive DestinoDelFondo where
  /-- [CE 158.2] Gastos de inversión. -/
  | gastosDeInversion
  /-- Cualquier otro gasto. -/
  | otrosGastos
  deriving Repr, DecidableEq

/-- [CE 158.2] Fondo de Compensación destinado a corregir desequilibrios interterritoriales. -/
structure FondoDeCompensacion where
  /-- Qué financia: gastos de inversión u otros. -/
  destino : DestinoDelFondo
  /-- Quién distribuye sus recursos. -/
  distribuidor : Organo
  /-- ¿Se distribuye entre las Comunidades Autónomas? -/
  entreComunidades : Bool
  /-- ¿Se distribuye además entre las provincias? («y provincias, en su caso»). -/
  tambienEntreProvincias : Bool
  deriving Repr

/-- [CE 158.2] El Fondo de Compensación se destina a gastos de inversión y sus recursos los
distribuyen las Cortes Generales entre las Comunidades Autónomas y, en su caso, las provincias.

Interpretación: «y las provincias, en su caso» hace eventual el reparto a las provincias, no el
reparto a las Comunidades. Por eso `Conforme` exige `entreComunidades = true` y no mira
`tambienEntreProvincias`: el reparto que la LOFCA regula, entre Comunidades y Ciudades con Estatuto de
Autonomía, sin provincia alguna, es conforme al art. 158.2; uno que fuera solo a las provincias y
dejara fuera a las Comunidades, no lo es.
Caso: el Fondo de Compensación dotado en los Presupuestos Generales del Estado y distribuido por las
Cortes entre las Comunidades y Ciudades con Estatuto de Autonomía, sin provincias, es conforme
(`⟨.gastosDeInversion, .cortesGenerales, true, false⟩`); el mismo reparto dirigido solo a las
Diputaciones provinciales no lo es.
Fuente: CE 158.2; LOFCA (LO 8/1980, BOE-A-1980-21166) art. 16.1 —el Fondo «se distribuirá por las
Cortes Generales ... entre Comunidades Autónomas y Ciudades con Estatuto de Autonomía»—, art. 16.3
—las cuantías «se destinarán a gastos de inversión»— y art. 16.4, que reparte «entre Comunidades
Autónomas perceptoras»; en `fuentes/es/BOE-A-1980-21166.md`. -/
def FondoDeCompensacion.Conforme (f : FondoDeCompensacion) : Prop :=
  f.destino = .gastosDeInversion ∧ f.distribuidor = .cortesGenerales ∧
    f.entreComunidades = true

instance (f : FondoDeCompensacion) : Decidable f.Conforme := by
  unfold FondoDeCompensacion.Conforme
  infer_instance

example : (⟨.gastosDeInversion, .cortesGenerales, true, true⟩ : FondoDeCompensacion).Conforme := by decide
example : (⟨.gastosDeInversion, .cortesGenerales, true, false⟩ : FondoDeCompensacion).Conforme := by decide
example : ¬ (⟨.otrosGastos, .cortesGenerales, true, true⟩ : FondoDeCompensacion).Conforme := by decide
example : ¬ (⟨.gastosDeInversion, .gobierno, true, true⟩ : FondoDeCompensacion).Conforme := by decide
example :
    ¬ (⟨.gastosDeInversion, .cortesGenerales, false, true⟩ : FondoDeCompensacion).Conforme := by
  decide

/-- Los recursos del Fondo de Compensación los distribuyen las Cortes Generales, no el Gobierno. -/
theorem el_fondo_lo_distribuyen_las_cortes (f : FondoDeCompensacion) (h : f.Conforme) :
    f.distribuidor = .cortesGenerales := h.2.1

/-- [CE 158.2] El Fondo se reparte entre las Comunidades. Las provincias pueden recibir parte «en su
caso», pero no sustituirlas. -/
theorem el_fondo_llega_a_las_comunidades (f : FondoDeCompensacion) (h : f.Conforme) :
    f.entreComunidades = true := h.2.2

/-- El Fondo de Compensación no puede destinarse a gastos corrientes. -/
theorem el_fondo_es_para_inversion :
    ¬ (⟨.otrosGastos, .cortesGenerales, true, true⟩ : FondoDeCompensacion).Conforme := by decide

/-- [CE 158.2] Un reparto que deja fuera a las Comunidades y va solo a las provincias no es el del
art. 158.2, por muchos gastos de inversión que financie. -/
theorem un_fondo_solo_para_provincias_no_es_el_del_158_2 :
    ¬ (⟨.gastosDeInversion, .cortesGenerales, false, true⟩ : FondoDeCompensacion).Conforme := by
  decide

/-! ## Propuestas para el núcleo

* `CincoAniosCumplidos`, que sirve al plazo de cinco años de los arts. 143.3, 148.2 y DT4.2, es
  inclusivo en la frontera: da por cumplidos los cinco años el mismo día del quinto aniversario,
  cuando el plazo todavía no ha pasado. Por eso `PuedeReiterarse` no lo usa y compara en días con
  `<`. Si se sube al núcleo un cómputo común de plazos en años, conviene que distinga «cumplidos»
  (≥) de «pasados» (>).
-/
end LeyEspanola.CE.TituloVIII
