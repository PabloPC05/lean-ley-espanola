import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Gestion

/-!
# Sujeción al Impuesto: Título Preliminar y Capítulos I y II del Título I (arts. 1 a 11 LIRPF)

Formaliza el Título Preliminar (arts. 1 a 5) y los Capítulos I y II del Título I (art. 6 y arts. 8 a
11) de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas,
sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md` (última actualización de 25/11/2026).
El art. 7 (rentas exentas) queda fuera de este módulo y se formaliza en
`LeyEspanola/IRPF/Exenciones.lean`.

Se formaliza:
* la naturaleza del Impuesto como tributo personal y directo que grava la renta de las personas
  físicas según los principios de igualdad, generalidad y progresividad, de acuerdo con la
  naturaleza de la renta y con las circunstancias personales y familiares ([LIRPF 1]);
* el objeto del Impuesto: la totalidad de los rendimientos, ganancias y pérdidas patrimoniales y las
  imputaciones de renta, con independencia del lugar donde se hubiesen producido y cualquiera que
  sea la residencia del pagador ([LIRPF 2]);
* la configuración como impuesto cedido parcialmente: alcance de las competencias normativas de las
  Comunidades Autónomas y norma que rige la cuota líquida cuando no se han asumido o ejercido
  ([LIRPF 3.1], [LIRPF 3.2], [LIRPF 3.3]);
* el ámbito de aplicación en todo el territorio español, con los regímenes tributarios forales de
  concierto y convenio y las especialidades de Canarias, Ceuta y Melilla ([LIRPF 4.1], [LIRPF 4.2],
  [LIRPF 4.3]);
* la prevalencia de los tratados y convenios internacionales incorporados al ordenamiento interno
  conforme al art. 96 de la Constitución ([LIRPF 5]);
* el hecho imponible, entendido como la obtención de renta por el contribuyente ([LIRPF 6.1]); los
  cinco componentes de la renta ([LIRPF 6.2]); la clasificación de la renta en general y del ahorro
  ([LIRPF 6.3]); la no sujeción de la renta sujeta al Impuesto sobre Sucesiones y Donaciones
  ([LIRPF 6.4]) y la presunción de retribución de las prestaciones de bienes, derechos o servicios
  susceptibles de generar rendimientos del trabajo o del capital ([LIRPF 6.5]);
* los contribuyentes: personas físicas con residencia habitual en territorio español o con
  residencia habitual en el extranjero por las circunstancias del art. 10 ([LIRPF 8.1]); la
  cuarentena fiscal por el cambio de residencia a un paraíso fiscal, que solo alcanza a las personas
  físicas y cubre el período impositivo del cambio y los cuatro siguientes ([LIRPF 8.2]); la exclusión
  de las sociedades civiles no sujetas al Impuesto sobre Sociedades, herencias yacentes, comunidades
  de bienes y demás entidades del art. 35.4 de la Ley 58/2003, con atribución de sus rentas a socios,
  herederos, comuneros o partícipes ([LIRPF 8.3]);
* la residencia habitual en territorio español: permanencia de más de 183 días durante el año
  natural con el cómputo de las ausencias esporádicas, la salvaguarda de la residencia fiscal
  acreditada en otro país y la prueba de permanencia en el paraíso fiscal ([LIRPF 9.1.a]); el núcleo
  principal o la base de las actividades o intereses económicos ([LIRPF 9.1.b]); la presunción, salvo
  prueba en contrario, por la residencia del cónyuge no separado legalmente y de los hijos menores
  dependientes ([LIRPF 9.1.b, párrafo 2.º]) y la reciprocidad con los nacionales extranjeros
  ([LIRPF 9.2]);
* la residencia habitual en el extranjero de los miembros de misiones diplomáticas, de oficinas
  consulares, de delegaciones y representaciones permanentes y de los funcionarios en activo con
  cargo o empleo oficial no diplomático ni consular, con las exclusiones de los que ya residían
  fuera antes de adquirir la condición ([LIRPF 10.1], [LIRPF 10.2]);
* la individualización de rentas: por el origen o fuente con independencia del régimen económico del
  matrimonio ([LIRPF 11.1]), de los rendimientos del trabajo ([LIRPF 11.2]), del capital con la
  titularidad jurídica y la regla de los bienes comunes ([LIRPF 11.3]), de las actividades
  económicas ([LIRPF 11.4]) y de las ganancias y pérdidas patrimoniales ([LIRPF 11.5]).

El orden de las secciones sigue el del texto con dos excepciones: los arts. 9 y 10 preceden al art. 8
porque la condición de contribuyente del art. 8.1 se define por la residencia que fijan esos dos
artículos, y el hecho imponible del art. 6.1 se define junto al art. 8.1 porque su supuesto exige esa
condición de contribuyente.

Simplificaciones:
* Los importes se expresan en céntimos de euro y los porcentajes en puntos básicos, como el resto de
  `LeyEspanola/IRPF/`. La cuota de participación de los bienes comunes del art. 11.3 se expresa en
  puntos básicos sobre el total (`5000` = la mitad, `10000` = la totalidad).
  Caso: dos cónyuges casados en gananciales, titulares por igual de un inmueble arrendado, computan
  cada uno la mitad del rendimiento (`5000` pb); con separación de bienes y el inmueble solo a nombre
  de uno, este computa el rendimiento entero (`10000` pb).
  Fuente: art. 11.3, párrafo 3.º, LIRPF (BOE-A-2006-20764): «La titularidad de los bienes y derechos
  que conforme a las disposiciones o pactos reguladores del correspondiente régimen económico
  matrimonial, sean comunes a ambos cónyuges, se atribuirá por mitad a cada uno de ellos, salvo que
  se justifique otra cuota de participación».
* Los días del año natural se reciben como datos: el módulo no cuenta días entre fechas, porque el
  art. 9.1.a habla de «días» de permanencia y su cómputo material se hace sobre la estancia efectiva,
  no con meses de fecha a fecha ni con días hábiles.
  Caso: 184 días de presencia en España en un año natural bastan para la residencia del art. 9.1.a;
  183 días exactos, no. La suma de presencia y ausencias no se limita a 365, porque el texto no fija
  ese tope y el umbral de 183 no depende de él.
  Fuente: art. 9.1.a LIRPF: «permanezca más de 183 días, durante el año natural, en territorio
  español».
* [LIRPF 4.2] [LIRPF 8.2] [LIRPF 9.1] Las calificaciones que el texto presupone pero no enumera se reciben
  como datos: qué territorios están considerados como paraíso fiscal (arts. 8.2 y 9.1.a) y qué regímenes
  forales se encuentran en vigor (art. 4.2). La Ley no dice qué territorios son ni quién y con qué
  instrumento los califica, y el Reglamento del Impuesto confirma que la calificación es reglamentaria («un
  país o territorio calificado reglamentariamente como paraíso fiscal»), de modo que el módulo la modela como
  dato (`ClaseJurisdiccion`) y no como definición.
  Caso: dos personas trasladan su residencia al extranjero en el mismo año; si el territorio de una
  no está considerado como paraíso fiscal, el art. 8.2 no la retiene como contribuyente y deja de
  tributar en España, mientras que la otra queda sujeta cinco períodos impositivos.
  Fuente: arts. 4.2, 8.2 y 9.1.a LIRPF: «regímenes tributarios forales de concierto y convenio
  económico en vigor» y «un país o territorio considerado como paraíso fiscal», sin enumeración de
  territorios ni de regímenes en el texto, y art. 6, requisito 2.º, del Reglamento del Impuesto,
  aprobado por el Real Decreto 439/2007, de 30 de marzo (BOE-A-2007-6820), que habla del «país o
  territorio calificado reglamentariamente como paraíso fiscal».
* El art. 9.1.b habla de que el núcleo o la base radiquen en España «de forma directa o indirecta».
  El dato `arraigoDeFormaIndirecta` recoge esa forma, pero no interviene en el cálculo: como la letra
  b) equipara las dos, el resultado es el mismo y solo el núcleo o la base —uno u otro— deciden.
  Caso: un contribuyente que solo tiene en España el interés indirecto de una sociedad a la que
  pertenecen sus inmuebles es residente igual que si los tuviera a su nombre; y quien no tiene
  ninguno de los dos no lo es por más que su arraigo sea indirecto.
  Fuente: art. 9.1.b LIRPF (BOE-A-2006-20764): «Que radique en España el núcleo principal o la base de
  sus actividades o intereses económicos, de forma directa o indirecta».
* El art. 10.1 se modela con un vínculo por sujeto (`VinculoConElTitular`): el cónyuge no separado
  legalmente y los hijos menores de edad se tratan como contribuyentes propios por el art. 10 si no
  incurren en la exclusión de la letra b) del apartado 2, sin comprobar la convivencia efectiva con el
  titular en el extranjero ni exigir que el propio titular sea contribuyente.
  Caso: el cónyuge de un miembro de una oficina consular española computa como contribuyente por el
  art. 10 aunque el modelo no verifique que vive con él en el extranjero; si ya residía fuera antes de
  la adscripción, la letra b) del apartado 2 lo excluye.
  Fuente: art. 10.1 y 10.2.b LIRPF (BOE-A-2006-20764): «las personas de nacionalidad española, su
  cónyuge no separado legalmente e hijos menores de edad que tuviesen su residencia habitual en el
  extranjero» y «En el caso de los cónyuges no separados legalmente o hijos menores de edad, cuando
  tuvieran su residencia habitual en el extranjero con anterioridad a la adquisición por el cónyuge,
  el padre o la madre, de las condiciones enumeradas en el apartado 1 de este artículo».

Interpretaciones:
* El art. 9.1.b, párrafo 2.º, se lee como criterio autónomo de residencia y no como mera regla de
  prueba de las letras anteriores: cuando el cónyuge no separado legalmente y los hijos menores
  dependientes residen habitualmente en España conforme a los criterios del apartado 1, se presume la
  residencia habitual del contribuyente aunque él no alcance los 183 días ni tenga aquí su núcleo de
  intereses, y la presunción solo cede ante prueba en contrario.
  Caso: un contribuyente pasa 150 días en España y mantiene su actividad profesional en el
  extranjero, pero su cónyuge no separado legalmente y sus dos hijos menores viven en Madrid: la
  presunción del párrafo 2.º le hace residente, salvo que pruebe su residencia efectiva fuera.
  Fuente: art. 9.1.b, párrafo 2.º, LIRPF: «Se presumirá, salvo prueba en contrario, que el
  contribuyente tiene su residencia habitual en territorio español cuando, de acuerdo con los
  criterios anteriores, resida habitualmente en España el cónyuge no separado legalmente y los hijos
  menores de edad que dependan de aquél».
* El art. 11.3 no contiene remisión a la Ley 19/1991: el texto consolidado vigente atribuye los
  rendimientos del capital «según las normas sobre titularidad jurídica aplicables en cada caso», sin
  mención del art. 7 de la Ley del Impuesto sobre el Patrimonio, por lo que esas normas se reciben
  como dato y no como remisión que este módulo deba desarrollar.
  Caso: un inmueble adquirido constante matrimonio en gananciales y escriturado a nombre de ambos se
  atribuye por mitad por el párrafo 3.º del propio art. 11.3, sin acudir a ninguna otra ley.
  Fuente: art. 11.3 LIRPF (BOE-A-2006-20764), con la nota de la propia consolidación «Se modifican
  los apartados 3 y 5 por el art. 1.7 de la Ley 26/2014, de 27 de noviembre»: la redacción vigente
  no remite a la Ley 19/1991.
* El art. 6.4 se aplica como regla de no sujeción material y no como exclusión del objeto del
  Impuesto: la renta sujeta al Impuesto sobre Sucesiones y Donaciones sigue siendo renta en el
  sentido del art. 2, pero no se somete a este Impuesto.
  Caso: una donación de 10.000 euros recibida por un contribuyente tributa por el Impuesto sobre
  Sucesiones y Donaciones y no se integra en la base del IRPF, aunque sea un incremento de
  patrimonio.
  Fuente: art. 6.4 LIRPF: «No estará sujeta a este impuesto la renta que se encuentre sujeta al
  Impuesto sobre Sucesiones y Donaciones».
* El art. 10.1 se lee distribuyendo la exigencia de nacionalidad española solo sobre «las personas»,
  y no sobre el cónyuge y los hijos que el precepto enumera a continuación: el cónyuge no separado
  legalmente y los hijos menores de edad siguen al titular sin que el texto les pida nacionalidad.
  Caso: el cónyuge francés de un funcionario español destinado en el extranjero es contribuyente por
  el art. 10; si la nacionalidad se exigiera también a él, no lo sería y sus rentas quedarían fuera
  del Impuesto.
  Fuente: art. 10.1 LIRPF (BOE-A-2006-20764): «se considerarán contribuyentes las personas de
  nacionalidad española, su cónyuge no separado legalmente e hijos menores de edad que tuviesen su
  residencia habitual en el extranjero», que solo califica de españolas a las primeras.
* El art. 11.5, párrafo 3.º, se lee como alternativa ordenada y no como concurrencia: la ganancia de
  una adquisición que no deriva de una transmisión previa se atribuye a la persona a quien corresponda
  el derecho a su obtención y, solo si no hay tal persona, a quien la haya ganado directamente; el
  precepto no reparte la ganancia entre ambas ni permite elegir.
  Caso: un premio de juego ganado materialmente por un hijo con el décimo comprado por su padre se
  atribuye a quien sea titular del derecho al premio, sin dividirlo entre los dos ni dejarlo a su
  elección.
  Fuente: art. 11.5, párrafo 3.º, LIRPF (BOE-A-2006-20764): «se considerarán ganancias patrimoniales
  de la persona a quien corresponda el derecho a su obtención o que las haya ganado directamente».

Criterios:
* Cuatro bifurcaciones del texto se parametrizan en `Criterios` (cómputo de las ausencias no
  esporádicas del art. 9.1.a, exigencia de la condición previa de contribuyente en la cuarentena del
  art. 8.2, exigencia de hijos menores en la presunción familiar del art. 9.1.b y aplicación de
  oficio del tratado del art. 5), cada una con su caso y su fuente.

No formalizado:
* [LIRPF 3.1] no formalizado en parte: se formaliza que la cesión es parcial y que la competencia
  autonómica alcanza a la cuota líquida autonómica; el régimen de la cesión y su alcance económico se
  remiten a la Ley Orgánica 8/1980 y a las normas reguladoras de la cesión, que no se formalizan aquí.
* [LIRPF 3.2] no formalizado en parte: el alcance de las competencias normativas se remite al art. 46
  de la Ley 22/2009, que no se formaliza; se recibe como dato (`respetaElAlcanceDelArt46`).
* [LIRPF 4.2] no formalizado en parte: se formaliza la declaración de prevalencia de los regímenes
  forales de concierto y convenio; su contenido y su ámbito se rigen por su normativa propia
  (el Concierto y el Convenio económicos), que esta Ley no desarrolla.
* [LIRPF 5] no formalizado en parte: se formaliza la regla de prevalencia; la identificación de cada
  tratado y el contenido de sus reglas se reciben como datos.
* [LIRPF 8.3] no formalizado en parte: se formaliza la exclusión y el destinatario de la atribución;
  las reglas de cálculo de la atribución se remiten a la Sección 2.ª del Título X de la Ley
  (arts. 86 a 90), formalizadas en `LeyEspanola/IRPF/Gestion.lean`.
* [LIRPF 9.1.a] no formalizado en parte: la facultad de la Administración de exigir la prueba de
  permanencia en el paraíso fiscal se modela como dato ejercitable
  (`exigePruebaDePermanenciaEnElParaiso`); la práctica y la valoración de la prueba se rigen por la
  Ley 58/2003, General Tributaria, y no se formalizan.
* [LIRPF 9.2] no formalizado en parte: la reciprocidad se modela como exclusión condicionada a la
  ausencia de normas específicas de un tratado; la determinación de esas normas se recibe como dato.
* [LIRPF 10.1] no formalizado en parte: se formalizan las cuatro condiciones y las exclusiones; el
  régimen de acreditación de la condición (acreditaciones del Ministerio de Asuntos Exteriores) no se
  formaliza.
* [LIRPF 11.2] no formalizado en parte: la calificación de una prestación como del art. 17.2.a) se
  recibe como dato de ese precepto, formalizado en `LeyEspanola/IRPF/RendimientosTrabajo.lean`.
* [LIRPF 11.3] no formalizado en parte: se formalizan la atribución por titularidad jurídica, la
  regla de los bienes comunes y el recurso al registro; las normas civiles y matrimoniales sobre
  titularidad se reciben como dato.
-/

namespace LeyEspanola.IRPF.HechoImponible

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 9.1.a: el precepto computa «las ausencias esporádicas». Con `false` solo las ausencias
  esporádicas suman días de permanencia, de modo que un traslado duradero, que no es esporádico, no
  suma (lectura literal, adoptada); con `true`, toda ausencia suma salvo que se acredite la
  residencia fiscal en otro país.
  Caso: un trabajador desplazado 275 días al año a Alemania y presente 90 días en España. Con `false`
  computa 90 días y no es residente por la letra a); con `true` computa los 365 días del año y es
  residente.
  Fuente: art. 9.1.a LIRPF (BOE-A-2006-20764): «se computarán las ausencias esporádicas, salvo que el
  contribuyente acredite su residencia fiscal en otro país», que cualifica de esporádicas las
  ausencias computables. -/
  computaTodasLasAusencias : Bool := false
  /-- Art. 8.2: el precepto dice que los nacionales españoles «no perderán la condición de
  contribuyentes», lo que presupone tenerla. Con `true` la cuarentena exige esa condición previa
  (lectura adoptada); con `false` alcanza también a quien nunca fue contribuyente.
  Caso: un español nacido y residente siempre en el extranjero traslada su residencia fiscal a un
  paraíso fiscal. Con `true` no es contribuyente por este impuesto; con `false` lo sería durante el
  período del cambio y los cuatro siguientes.
  Fuente: art. 8.2 LIRPF (BOE-A-2006-20764): «No perderán la condición de contribuyentes por este
  impuesto las personas físicas de nacionalidad española que acrediten su nueva residencia fiscal en
  un país o territorio considerado como paraíso fiscal». -/
  cuarentenaRequiereCondicionPrevia : Bool := true
  /-- Art. 9.1.b, párrafo 2.º: la presunción se anuda a que «resida habitualmente en España el
  cónyuge no separado legalmente y los hijos menores de edad que dependan de aquél». Con `false` la
  presunción opera con el cónyuge solo cuando no hay hijos menores dependientes (lectura adoptada,
  porque el segundo término del sujeto compuesto se cumple entonces de modo vacío); con `true` se
  exige al menos un hijo menor dependiente.
  Caso: matrimonio sin hijos, no separado, con el cónyuge residente en España y el contribuyente
  trabajando en el extranjero. Con `false` la presunción le hace residente; con `true` no hay
  presunción y habrá que acudir a las letras a) y b).
  Fuente: art. 9.1.b, párrafo 2.º, LIRPF (BOE-A-2006-20764). -/
  presuncionExigeHijosMenores : Bool := false
  /-- Art. 5: el texto dice que la Ley «se entenderá sin perjuicio» de los tratados incorporados.
  Con `true` el tratado se aplica de oficio, sin necesidad de que el contribuyente lo invoque
  (lectura adoptada: el tratado forma parte del ordenamiento interno y vincula a la Administración);
  con `false` solo se aplica si el contribuyente lo invoca.
  Caso: una pensión pagada por otro Estado cuya potestad tributaria exclusiva atribuye el convenio al
  Estado de residencia. Con `true` no se somete a este Impuesto aunque el contribuyente no lo
  invoque; con `false` se sometería si no lo invoca.
  Fuente: art. 5 LIRPF (BOE-A-2006-20764) y art. 96.1 de la Constitución, formalizado en
  `LeyEspanola/CE/TituloIII/Tratados.lean`. -/
  prevalenciaDelTratadoDeOficio : Bool := true

/-! ## Datos de los que parte la formalización

Los tipos que necesitan varios artículos se definen aquí una sola vez, con la cita del precepto que
los origina: la jurisdicción (arts. 4, 5, 8.2 y 9.1.a), los componentes de la renta y la propia renta
(arts. 2 y 6.2) y los datos de residencia y de arraigo (arts. 9 y 10). -/

/-- Clasificación de un territorio o jurisdicción a efectos de este Impuesto: España, un territorio
extranjero ordinario o un territorio extranjero considerado como paraíso fiscal (arts. 8.2 y 9.1.a).
La calificación concreta se recibe como dato, porque la Ley no la determina. -/
inductive ClaseJurisdiccion where
  /-- Territorio español. -/
  | espana
  /-- Territorio extranjero no considerado como paraíso fiscal. -/
  | extranjeraOrdinaria
  /-- País o territorio considerado como paraíso fiscal (arts. 8.2 y 9.1.a). -/
  | extranjeraParaisoFiscal
  deriving Repr, DecidableEq

/-- [LIRPF 8.2 y 9.1.a] ¿Está el territorio considerado como paraíso fiscal? -/
def ClaseJurisdiccion.esParaisoFiscal : ClaseJurisdiccion → Bool
  | .extranjeraParaisoFiscal => true
  | .espana => false
  | .extranjeraOrdinaria => false

example : ClaseJurisdiccion.extranjeraParaisoFiscal.esParaisoFiscal = true := by decide
example : ClaseJurisdiccion.extranjeraOrdinaria.esParaisoFiscal = false := by decide
example : ClaseJurisdiccion.espana.esParaisoFiscal = false := by decide

/-- Identificador numérico de una persona física a efectos de la individualización de rentas
(art. 11). -/
abbrev SujetoId := Nat

/-- [LIRPF 6.2] Componentes que forman la renta del contribuyente. -/
inductive ComponenteRenta where
  /-- [LIRPF 6.2.a)] Rendimientos del trabajo. -/
  | rendimientosDelTrabajo
  /-- [LIRPF 6.2.b)] Rendimientos del capital. -/
  | rendimientosDelCapital
  /-- [LIRPF 6.2.c)] Rendimientos de las actividades económicas. -/
  | rendimientosDeLasActividadesEconomicas
  /-- [LIRPF 6.2.d)] Ganancias y pérdidas patrimoniales. -/
  | gananciasYPerdidasPatrimoniales
  /-- [LIRPF 6.2.e)] Imputaciones de renta que se establezcan por ley. -/
  | imputacionesDeRenta
  deriving Repr, DecidableEq

/-- [LIRPF 6.2] Los cinco componentes que el apartado enumera, en su orden. -/
def componentesDeLaRenta : List ComponenteRenta :=
  [.rendimientosDelTrabajo, .rendimientosDelCapital, .rendimientosDeLasActividadesEconomicas,
   .gananciasYPerdidasPatrimoniales, .imputacionesDeRenta]

/-- [LIRPF 6.2] ¿Forma `c` parte de la renta del contribuyente? El catálogo de las letras a) a e) es
exhaustivo: ningún otro concepto la compone. -/
def ComponenteRenta.enElCatalogo (c : ComponenteRenta) : Bool :=
  decide (c ∈ componentesDeLaRenta)

example : ComponenteRenta.rendimientosDelTrabajo.enElCatalogo = true := by decide
example : ComponenteRenta.imputacionesDeRenta.enElCatalogo = true := by decide

/-- [LIRPF 2 y 6.2] Renta del contribuyente: su componente, su cuantía en céntimos y si está sujeta
al Impuesto sobre Sucesiones y Donaciones. -/
structure Renta where
  /-- Componente de la renta del art. 6.2. -/
  componente : ComponenteRenta := .rendimientosDelTrabajo
  /-- [LIRPF 6.4] La renta está sujeta al Impuesto sobre Sucesiones y Donaciones. -/
  sujetaAlISD : Bool := false
  /-- Cuantía en céntimos de euro; negativa en las pérdidas patrimoniales. -/
  importe : Saldo := 0
  deriving Repr, DecidableEq

/-- [LIRPF 2] Localización de una renta: lugar donde se ha producido y residencia fiscal del
pagador. -/
structure LocalizacionRenta where
  /-- Lugar donde se hubiese producido la renta. -/
  lugarDeProduccion : ClaseJurisdiccion := .espana
  /-- Residencia del pagador. -/
  residenciaDelPagador : ClaseJurisdiccion := .espana
  deriving Repr, DecidableEq

/-- [LIRPF 10.1] Situación en el extranjero a efectos del artículo: las cuatro condiciones del
apartado 1 o la ausencia de cualquiera de ellas. -/
inductive CondicionArt10 where
  /-- No concurre ninguna de las condiciones del apartado 1. -/
  | ninguna
  /-- [LIRPF 10.1.a)] Miembro de una misión diplomática española. -/
  | misionDiplomatica
  /-- [LIRPF 10.1.b)] Miembro de una oficina consular española. -/
  | oficinaConsular
  /-- [LIRPF 10.1.c)] Titular de cargo o empleo oficial del Estado como miembro de delegaciones y
  representaciones permanentes ante organismos internacionales o de misiones de observadores. -/
  | cargoOEmpleoOficialEnDelegacionesYRepresentaciones
  /-- [LIRPF 10.1.d)] Funcionario en activo que ejerza en el extranjero un cargo o empleo oficial que
  no tenga carácter diplomático ni consular. -/
  | funcionarioEnActivoConCargoNoDiplomaticoNiConsular
  deriving Repr, DecidableEq

/-- [LIRPF 10.1.a)] Clase dentro de la misión diplomática española. -/
inductive ClaseEnLaMision where
  /-- Jefe de la misión. -/
  | jefeDeLaMision
  /-- Miembro del personal diplomático. -/
  | personalDiplomatico
  /-- Miembro del personal administrativo. -/
  | personalAdministrativo
  /-- Miembro del personal técnico. -/
  | personalTecnico
  /-- Miembro del personal de servicios. -/
  | personalDeServicios
  deriving Repr, DecidableEq

/-- [LIRPF 10.1.b)] Condición dentro de la oficina consular española. -/
inductive ClaseEnLaOficinaConsular where
  /-- Jefe de la oficina. -/
  | jefeDeLaOficina
  /-- Funcionario o personal de servicios adscrito a ella. -/
  | funcionarioOPersonalDeServiciosAdscrito
  /-- Vicecónsul honorario. -/
  | viceconsulHonorario
  /-- Agente consular honorario. -/
  | agenteConsularHonorario
  /-- Personal dependiente de los vicecónsules o agentes consulares honorarios. -/
  | personalDependienteDeLosHonorarios
  deriving Repr, DecidableEq

/-- [LIRPF 10.1] Vínculo con el titular de la condición del apartado 1: el artículo alcanza a las
personas de nacionalidad española y a su cónyuge no separado legalmente y a sus hijos menores de
edad. Cada vínculo se modela como sujeto propio y la convivencia con el titular no se comprueba: la
lectura de la nacionalidad y la simplificación están explicadas en la cabecera del módulo. -/
inductive VinculoConElTitular where
  /-- El propio titular de la condición del art. 10.1. -/
  | titular
  /-- Cónyuge no separado legalmente del titular. -/
  | conyugeNoSeparadoLegalmente
  /-- Hijo menor de edad del titular. -/
  | hijoMenorDeEdad
  deriving Repr, DecidableEq

/-- [LIRPF 9.1] Datos de permanencia, arraigo y familia que determinan la residencia habitual en
territorio español. -/
structure DatosDeResidencia where
  /-- [LIRPF 9.1.a)] Días de presencia en territorio español durante el año natural. -/
  diasDePresencia : Nat := 0
  /-- [LIRPF 9.1.a)] Días de ausencia esporádica del territorio español. -/
  diasDeAusenciaEsporadica : Nat := 0
  /-- Días de ausencia que no es esporádica, por responder a un traslado duradero al extranjero. -/
  diasDeAusenciaNoEsporadica : Nat := 0
  /-- [LIRPF 9.1.a)] Días de estancia temporal en España consecuencia de obligaciones contraídas en
  acuerdos de colaboración cultural o humanitaria a título gratuito con Administraciones públicas
  españolas. -/
  diasDeColaboracionCulturalOHumanitaria : Nat := 0
  /-- [LIRPF 9.1.a)] Acredita su residencia fiscal en otro país. -/
  acreditaResidenciaFiscalEnOtroPais : Bool := false
  /-- [LIRPF 9.1.a)] El país o territorio de destino está considerado como paraíso fiscal. -/
  destinoEsParaisoFiscal : Bool := false
  /-- [LIRPF 9.1.a)] La Administración tributaria exige que se pruebe la permanencia de 183 días en
  el paraíso fiscal. -/
  exigePruebaDePermanenciaEnElParaiso : Bool := false
  /-- [LIRPF 9.1.a)] Días de permanencia probados en el paraíso fiscal durante el año natural. -/
  diasProbadosDePermanenciaEnElParaiso : Nat := 0
  /-- [LIRPF 9.1.b)] Radica en España el núcleo principal de sus actividades. -/
  nucleoPrincipalDeActividadesEnEspana : Bool := false
  /-- [LIRPF 9.1.b)] Radica en España la base de sus intereses económicos. -/
  baseDeInteresesEconomicosEnEspana : Bool := false
  /-- [LIRPF 9.1.b)] El arraigo se manifiesta de forma indirecta y no solo directa. Se recoge como dato
  pero no interviene en `residePorArraigo`, porque la letra b) equipara las dos formas y el resultado no
  cambia (lo comprueba `arraigo_indiferenteALaForma`); la simplificación está explicada en la cabecera
  del módulo. -/
  arraigoDeFormaIndirecta : Bool := false
  /-- [LIRPF 9.1.b, párrafo 2.º] El cónyuge no separado legalmente reside habitualmente en España
  conforme a los criterios del apartado 1. -/
  conyugeNoSeparadoQueResideEnEspana : Bool := false
  /-- [LIRPF 9.1.b, párrafo 2.º] Número de hijos menores de edad que dependen del contribuyente. -/
  hijosMenoresDependientes : Nat := 0
  /-- [LIRPF 9.1.b, párrafo 2.º] De ellos, los que residen habitualmente en España. -/
  hijosMenoresQueResidenEnEspana : Nat := 0
  /-- [LIRPF 9.1.b, párrafo 2.º] Prueba en contrario que destruye la presunción. -/
  pruebaEnContrarioDeLaPresuncionFamiliar : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 10.1 y 10.2] Datos de la residencia habitual en el extranjero por las condiciones del
art. 10. -/
structure DatosDeResidenciaEnElExtranjero where
  /-- [LIRPF 10.1] Condición que determina la residencia habitual en el extranjero. -/
  condicion : CondicionArt10 := .ninguna
  /-- [LIRPF 10.1.a)] Clase dentro de la misión diplomática. -/
  claseEnLaMision : ClaseEnLaMision := .jefeDeLaMision
  /-- [LIRPF 10.1.b)] Condición dentro de la oficina consular. -/
  claseEnLaOficinaConsular : ClaseEnLaOficinaConsular := .jefeDeLaOficina
  /-- [LIRPF 10.1.d)] El cargo o empleo oficial ejercido en el extranjero no tiene carácter
  diplomático ni consular. -/
  cargoNoDiplomaticoNiConsular : Bool := true
  /-- [LIRPF 10.2.a)] Es funcionario público en activo. -/
  esFuncionarioPublicoEnActivo : Bool := true
  /-- [LIRPF 10.2.a)] Es titular de un cargo o empleo oficial. -/
  esTitularDeCargoOEmpleoOficial : Bool := true
  /-- [LIRPF 10.2.a)] Tenía su residencia habitual en el extranjero antes de adquirir la condición
  del apartado 1. -/
  residiaEnElExtranjeroAntesDeAdquirirLaCondicion : Bool := false
  deriving Repr, DecidableEq

/-- Sujeto de los arts. 6 a 11: persona física o entidad, con los datos que determinan su sujeción y
la atribución de sus rentas. Con `esPersonaFisica := false` representa una entidad de las del art. 8.3,
a la que se aplican las reglas de `Entidad`. -/
structure Persona where
  /-- Identificador de la persona a efectos de individualización (art. 11). -/
  id : SujetoId := 0
  /-- Es persona física; las entidades del art. 8.3 no lo son. -/
  esPersonaFisica : Bool := true
  /-- [LIRPF 8.2 y 9.2] Tiene nacionalidad española. -/
  nacionalidadEspanola : Bool := true
  /-- [LIRPF 9.1] Datos de permanencia, arraigo y familia. -/
  residencia : DatosDeResidencia := {}
  /-- [LIRPF 10.1] Vínculo con el titular de la condición del apartado 1. -/
  vinculoConElTitular : VinculoConElTitular := .titular
  /-- [LIRPF 10.2.b)] Residía habitualmente en el extranjero antes de que el titular adquiriera la
  condición del apartado 1. -/
  residiaEnElExtranjeroAntesDeLaCondicionDelTitular : Bool := false
  /-- [LIRPF 10.1] Datos de la condición que determina la residencia habitual en el extranjero. -/
  enElExtranjero : DatosDeResidenciaEnElExtranjero := {}
  /-- [LIRPF 9.2] La residencia habitual en España es consecuencia de alguno de los supuestos del
  art. 10.1. -/
  residenciaConsecuenciaDelArt101 : Bool := false
  /-- [LIRPF 9.2] Procede la aplicación de normas específicas de un tratado en el que España sea
  parte. -/
  normasEspecificasDeTratado : Bool := false
  deriving Repr, DecidableEq

/-! ## Naturaleza, objeto y cesión (arts. 1 a 3) -/

/-- [LIRPF 1] Principios que el artículo enuncia como rectores de la imposición sobre la renta de las
personas físicas. -/
inductive Principio where
  /-- Principio de igualdad. -/
  | igualdad
  /-- Principio de generalidad. -/
  | generalidad
  /-- Principio de progresividad. -/
  | progresividad
  deriving Repr, DecidableEq

/-- [LIRPF 1] Notas que definen la naturaleza del Impuesto: tributo de carácter personal y directo
que grava la renta de las personas físicas de acuerdo con su naturaleza y con sus circunstancias
personales y familiares, según los principios de igualdad, generalidad y progresividad. -/
structure NaturalezaImpuesto where
  /-- Grava la renta de las personas físicas y no la de las personas jurídicas. -/
  gravaPersonasFisicas : Bool := true
  /-- Atiende a la naturaleza de la renta (trabajo, capital, actividad económica, ganancia). -/
  atiendeALaNaturalezaDeLaRenta : Bool := true
  /-- Atiende a las circunstancias personales y familiares del contribuyente. -/
  atiendeALasCircunstanciasPersonalesYFamiliares : Bool := true
  /-- Principios que presiden la imposición. -/
  principios : List Principio := [.igualdad, .generalidad, .progresividad]
  deriving Repr, DecidableEq

/-- [LIRPF 1] ¿Responde la configuración a la naturaleza que el artículo describe: un tributo que grava
la renta de las personas físicas atendiendo a su naturaleza y a sus circunstancias personales y
familiares? Las tres notas se exigen conjuntamente, porque el artículo las enuncia en una sola
definición. -/
def NaturalezaImpuesto.esPersonalYDirecto (n : NaturalezaImpuesto) : Bool :=
  n.gravaPersonasFisicas && n.atiendeALaNaturalezaDeLaRenta &&
    n.atiendeALasCircunstanciasPersonalesYFamiliares

/-- [LIRPF 1] ¿Se aplican los tres principios que el artículo enuncia? -/
def NaturalezaImpuesto.aplicaLosTresPrincipios (n : NaturalezaImpuesto) : Bool :=
  decide (Principio.igualdad ∈ n.principios) && decide (Principio.generalidad ∈ n.principios) &&
    decide (Principio.progresividad ∈ n.principios)

example : ({} : NaturalezaImpuesto).esPersonalYDirecto = true := by decide
example : ({} : NaturalezaImpuesto).aplicaLosTresPrincipios = true := by decide
example : (NaturalezaImpuesto.esPersonalYDirecto { gravaPersonasFisicas := false }) = false := by decide
example :
    (NaturalezaImpuesto.aplicaLosTresPrincipios { principios := [.igualdad, .generalidad] }) =
      false := by decide

/-- [LIRPF 1] Un tributo que no grave la renta de las personas físicas no es el Impuesto del
artículo: la nota «personas físicas» es condición necesaria de la naturaleza que el precepto
describe. -/
theorem no_es_personal_si_no_grava_personas_fisicas (n : NaturalezaImpuesto)
    (h : n.gravaPersonasFisicas = false) : n.esPersonalYDirecto = false := by
  simp [NaturalezaImpuesto.esPersonalYDirecto, h]

/-- [LIRPF 1] Si falta uno de los tres principios, la configuración no se ajusta al artículo. -/
theorem sin_progresividad_no_aplica_los_principios (n : NaturalezaImpuesto)
    (h : ¬ Principio.progresividad ∈ n.principios) :
    n.aplicaLosTresPrincipios = false := by
  have hd : decide (Principio.progresividad ∈ n.principios) = false := by
    simpa using h
  simp [NaturalezaImpuesto.aplicaLosTresPrincipios, hd]

/-- [LIRPF 1] Un Impuesto que atienda a la naturaleza de la renta y a las circunstancias personales y
familiares, pero no grave a las personas físicas, no es personal y directo: las tres notas se exigen
conjuntamente. -/
theorem lasTresNotas_sonNecesarias (n : NaturalezaImpuesto)
    (h : n.atiendeALasCircunstanciasPersonalesYFamiliares = false) :
    n.esPersonalYDirecto = false := by
  simp [NaturalezaImpuesto.esPersonalYDirecto, h]

/-- [LIRPF 2] ¿Entra la renta en el objeto del Impuesto? El objeto alcanza la totalidad de los
rendimientos, ganancias y pérdidas patrimoniales y las imputaciones de renta con independencia del
lugar de producción y de la residencia del pagador, de modo que la localización no excluye ninguna
renta. -/
def entraEnElObjeto (r : Renta) (_l : LocalizacionRenta) : Bool :=
  r.componente.enElCatalogo

example : entraEnElObjeto ⟨.rendimientosDelCapital, false, euros 5000⟩
    ⟨.extranjeraOrdinaria, .extranjeraParaisoFiscal⟩ = true := by decide
example : entraEnElObjeto ⟨.gananciasYPerdidasPatrimoniales, false, -euros 300⟩
    ⟨.espana, .extranjeraOrdinaria⟩ = true := by decide

/-- [LIRPF 2] La localización de la renta no altera su entrada en el objeto del Impuesto: dos rentas
del mismo componente producidas en lugares distintos, y pagadas por residentes distintos, entran
ambas en el objeto. -/
theorem elObjeto_noDependeDeLaLocalizacion (r : Renta) (a b : LocalizacionRenta) :
    entraEnElObjeto r a = entraEnElObjeto r b := rfl

/-- [LIRPF 2] Una renta de fuente extranjera pagada por un no residente entra en el objeto del
Impuesto siempre que su componente esté en el catálogo del art. 6.2: el objeto no se limita a la
renta de fuente española. -/
theorem rentaDeFuenteExtranjera_entraEnElObjeto (r : Renta) (l : LocalizacionRenta)
    (hcomponente : r.componente.enElCatalogo = true) : entraEnElObjeto r l = true := by
  simp [entraEnElObjeto, hcomponente]

/-- [LIRPF 3.1] El Impuesto es un impuesto cedido parcialmente a las Comunidades Autónomas; la
parcialidad significa que la cesión no agota el tributo: el Estado conserva competencias sobre él. -/
structure Cesion where
  /-- La cesión es parcial. -/
  cedidoParcialmente : Bool := true
  /-- [LIRPF 3.2] La Comunidad Autónoma ha asumido competencias normativas sobre el Impuesto. -/
  competenciasAsumidas : Bool := false
  /-- [LIRPF 3.2] Las ha ejercido efectivamente. -/
  competenciasEjercidas : Bool := false
  /-- [LIRPF 3.2] La norma autonómica se ajusta al alcance del art. 46 de la Ley 22/2009. Dato: el
  alcance lo fija esa ley, que este módulo no formaliza. -/
  respetaElAlcanceDelArt46 : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 3.3] Norma que rige el cálculo de la cuota líquida autonómica. -/
inductive NormaDeLaCuotaLiquida where
  /-- La normativa dictada por la Comunidad Autónoma. -/
  | normativaAutonomica
  /-- El mínimo personal y familiar y las deducciones establecidos por el Estado. -/
  | minimoYDeduccionesDelEstado
  deriving Repr, DecidableEq

/-- [LIRPF 3.3] Si la Comunidad Autónoma no ha asumido o no ha ejercido las competencias normativas,
la cuota líquida se exige de acuerdo con el mínimo personal y familiar y las deducciones establecidos
por el Estado. -/
def normaDeLaCuotaLiquidaAutonomica (c : Cesion) : NormaDeLaCuotaLiquida :=
  if c.competenciasAsumidas && c.competenciasEjercidas && c.respetaElAlcanceDelArt46 then
    .normativaAutonomica
  else .minimoYDeduccionesDelEstado

/-- [LIRPF 3.3] Cuota líquida del Impuesto: la estatal y la autonómica se calculan por separado. -/
structure CuotaLiquida where
  /-- Cuota líquida estatal. -/
  estatal : Centimos := 0
  /-- Cuota líquida autonómica. -/
  autonomica : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 3.3] Cuota líquida completa: la autonómica se calcula con la norma que resulte del
apartado y la estatal no depende de ella. -/
def cuotaLiquida (c : Cesion) (estatal autonomicaDelEstado autonomicaDeLaComunidad : Centimos) :
    CuotaLiquida :=
  { estatal := estatal,
    autonomica :=
      match normaDeLaCuotaLiquidaAutonomica c with
      | .normativaAutonomica => autonomicaDeLaComunidad
      | .minimoYDeduccionesDelEstado => autonomicaDelEstado }

example : normaDeLaCuotaLiquidaAutonomica {} = .minimoYDeduccionesDelEstado := by decide
example :
    normaDeLaCuotaLiquidaAutonomica { competenciasAsumidas := true, competenciasEjercidas := true } =
      .normativaAutonomica := by decide
example :
    normaDeLaCuotaLiquidaAutonomica { competenciasAsumidas := true, competenciasEjercidas := false } =
      .minimoYDeduccionesDelEstado := by decide

/-- [LIRPF 3.3] Sin competencias asumidas o sin ejercerlas, la cuota líquida autonómica es la que
resulta del mínimo personal y familiar y de las deducciones del Estado, no la de la Comunidad. -/
theorem sinCompetencias_rigeElEstado (c : Cesion) (h : c.competenciasEjercidas = false) :
    normaDeLaCuotaLiquidaAutonomica c = .minimoYDeduccionesDelEstado := by
  simp [normaDeLaCuotaLiquidaAutonomica, h]

/-- [LIRPF 3.2 y 3.3] Si la norma autonómica no respeta el alcance del art. 46 de la Ley 22/2009, la
cuota líquida se exige con el mínimo personal y familiar y las deducciones del Estado: una competencia
ejercida fuera de su alcance no desplaza la norma estatal. -/
theorem fueraDelAlcanceDelArt46_rigeElEstado (c : Cesion) (h : c.respetaElAlcanceDelArt46 = false) :
    normaDeLaCuotaLiquidaAutonomica c = .minimoYDeduccionesDelEstado := by
  simp [normaDeLaCuotaLiquidaAutonomica, h]

/-- [LIRPF 3.3] Sin competencias asumidas, la cuota líquida se exige con el mínimo personal y familiar
y las deducciones establecidos por el Estado. -/
theorem sinAsumir_rigeElEstado (c : Cesion) (h : c.competenciasAsumidas = false) :
    normaDeLaCuotaLiquidaAutonomica c = .minimoYDeduccionesDelEstado := by
  simp [normaDeLaCuotaLiquidaAutonomica, h]

/-- [LIRPF 3.1 y 3.3] La cesión es parcial: el cálculo de la cuota líquida autonómica no altera la
cuota líquida estatal, que es la que resulta de las normas del Estado cualquiera que sea la normativa
autonómica aplicable. -/
theorem cesionParcial_laCuotaEstatalNoCambia (c : Cesion) (e a b : Centimos) :
    (cuotaLiquida c e a b).estatal = e := rfl

/-! ## Ámbito de aplicación y tratados (arts. 4 y 5) -/

/-- [LIRPF 4.1] El Impuesto se aplica en todo el territorio español: la regla de ámbito no excluye
ningún territorio del Estado, tampoco los forales, cuyo régimen se salva por el apartado 2. -/
def enElAmbitoDelImpuesto (_t : RegimenTerritorial) : Bool := true

/-- [LIRPF 4.2] ¿Rige en el territorio un régimen tributario foral de concierto o convenio económico
en vigor? -/
def tieneRegimenForal : RegimenTerritorial → Bool
  | .paisVasco => true
  | .navarra => true
  | .territorioComun => false
  | .canarias => false
  | .ceutaYMelilla => false

/-- [LIRPF 4.2] La aplicación del apartado 1 se entiende sin perjuicio de los regímenes forales: donde
rige uno, esta Ley no despliega su aplicación. -/
def aplicacionDirecta (t : RegimenTerritorial) : Bool :=
  !tieneRegimenForal t

/-- [LIRPF 4.3] ¿Tiene el territorio especialidades propias? Canarias, Ceuta y Melilla las tienen por
su normativa específica y por esta Ley. -/
def tieneEspecialidadesTerritoriales : RegimenTerritorial → Bool
  | .canarias => true
  | .ceutaYMelilla => true
  | .territorioComun => false
  | .paisVasco => false
  | .navarra => false

example : enElAmbitoDelImpuesto .paisVasco = true := by decide
example : aplicacionDirecta .territorioComun = true := by decide
example : aplicacionDirecta .canarias = true := by decide
example : aplicacionDirecta .ceutaYMelilla = true := by decide
example : aplicacionDirecta .paisVasco = false := by decide
example : aplicacionDirecta .navarra = false := by decide
example : tieneEspecialidadesTerritoriales .canarias = true := by decide
example : tieneEspecialidadesTerritoriales .ceutaYMelilla = true := by decide
example : tieneEspecialidadesTerritoriales .territorioComun = false := by decide
example : tieneEspecialidadesTerritoriales .paisVasco = false := by decide

/-- [LIRPF 4.2] Donde rige un régimen foral de concierto o convenio, esta Ley no se aplica
directamente: es la consecuencia del «sin perjuicio» del apartado 2. -/
theorem regimenForal_sinAplicacionDirecta (t : RegimenTerritorial) (h : tieneRegimenForal t = true) :
    aplicacionDirecta t = false := by
  simp [aplicacionDirecta, h]

/-- [LIRPF 4.1 y 4.2] El territorio foral no sale del ámbito del Impuesto: la falta de aplicación
directa de esta Ley y la pertenencia al ámbito son planos distintos, y el apartado 2 solo salva la
normativa aplicable. -/
theorem elTerritorioForal_sigueEnElAmbito (t : RegimenTerritorial) :
    aplicacionDirecta t = false → enElAmbitoDelImpuesto t = true := by
  intro _; rfl

/-- [LIRPF 4.3] Las especialidades territoriales alcanzan solo a Canarias, Ceuta y Melilla. -/
theorem especialidades_soloCanariasCeutaMelilla (t : RegimenTerritorial) :
    tieneEspecialidadesTerritoriales t = true ↔ t = .canarias ∨ t = .ceutaYMelilla := by
  cases t <;> simp [tieneEspecialidadesTerritoriales]

/-- [LIRPF 5] Tratado o convenio internacional en materia de renta. -/
structure TratadoInternacional where
  /-- Ha pasado a formar parte del ordenamiento interno conforme al art. 96 de la Constitución
  (publicación íntegra en el «Boletín Oficial del Estado»). -/
  incorporadoAlOrdenamientoInterno : Bool := true
  /-- Contiene una regla que resuelve la cuestión planteada (atribución de la potestad tributaria). -/
  regulaLaCuestionPlanteada : Bool := true
  /-- La regla del tratado excluye la imposición en España. -/
  excluyeLaImposicionEnEspana : Bool := true
  /-- El contribuyente invoca la aplicación del tratado. -/
  invocadoPorElContribuyente : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 5] La Ley se entiende sin perjuicio de lo dispuesto en los tratados y convenios que hayan
pasado a formar parte del ordenamiento interno: donde el tratado regula la cuestión y excluye la
imposición en España, prevalece. -/
def prevaleceElTratado (t : TratadoInternacional) (c : Criterios := {}) : Bool :=
  t.incorporadoAlOrdenamientoInterno && t.regulaLaCuestionPlanteada &&
    t.excluyeLaImposicionEnEspana &&
    (if c.prevalenciaDelTratadoDeOficio then true else t.invocadoPorElContribuyente)

/-- [LIRPF 5] ¿Se aplica finalmente el texto de esta Ley a la renta? -/
def seAplicaLeyEspanola (t : TratadoInternacional) (c : Criterios := {}) : Bool :=
  !prevaleceElTratado t c

example : prevaleceElTratado {} = true := by decide
example : prevaleceElTratado { incorporadoAlOrdenamientoInterno := false } = false := by decide
example : prevaleceElTratado { excluyeLaImposicionEnEspana := false } = false := by decide
example : seAplicaLeyEspanola {} = false := by decide
example : seAplicaLeyEspanola { incorporadoAlOrdenamientoInterno := false } = true := by decide
example :
    prevaleceElTratado { invocadoPorElContribuyente := false }
      { prevalenciaDelTratadoDeOficio := false } = false := by decide

/-- [LIRPF 5] Un tratado que no ha pasado a formar parte del ordenamiento interno no desplaza la Ley:
la prevalencia del artículo se anuda a esa incorporación. -/
theorem tratadoNoIncorporado_noPrevalece (t : TratadoInternacional) (c : Criterios)
    (h : t.incorporadoAlOrdenamientoInterno = false) : prevaleceElTratado t c = false := by
  simp [prevaleceElTratado, h]

/-- [LIRPF 5] Si el tratado prevalece, no se aplica el texto de esta Ley. -/
theorem tratadoPrevalente_excluyeLaLey (t : TratadoInternacional) (c : Criterios)
    (h : prevaleceElTratado t c = true) : seAplicaLeyEspanola t c = false := by
  simp [seAplicaLeyEspanola, h]

/-- [LIRPF 5] Un tratado que regula la cuestión pero no excluye la imposición en España no desplaza
la Ley: el «sin perjuicio» solo opera en cuanto el tratado limita o excluye la potestad. -/
theorem tratadoQueNoExcluye_noDesplazaLaLey (t : TratadoInternacional) (c : Criterios)
    (h : t.excluyeLaImposicionEnEspana = false) : seAplicaLeyEspanola t c = true := by
  simp [seAplicaLeyEspanola, prevaleceElTratado, h]

/-! ## Componentes de la renta, no sujeción y presunción de retribución (art. 6) -/

/-- [LIRPF 6.2] El catálogo de las letras a) a e) agota los componentes de la renta: no hay renta del
contribuyente que no sea de uno de los cinco tipos enumerados. -/
theorem catalogoDeComponentes_exhaustivo (c : ComponenteRenta) : c.enElCatalogo = true := by
  cases c <;> rfl

/-- [LIRPF 6.2] Los componentes de la renta son cinco y ninguno se repite en el catálogo. -/
theorem catalogoDeComponentes_cincoYSinRepeticiones :
    componentesDeLaRenta.length = 5 ∧ componentesDeLaRenta.Nodup := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [LIRPF 6.3] Clases en que se divide la renta a efectos de la determinación de la base imponible y
del cálculo del Impuesto. -/
def clasesDeRenta : List ClaseRenta := [.general, .ahorro]

/-- [LIRPF 6.3] ¿Es `c` una de las dos clases en que se clasifica la renta? -/
def clasificacionEnDosClases (c : ClaseRenta) : Bool := decide (c ∈ clasesDeRenta)

example : clasificacionEnDosClases .general = true := by decide
example : clasificacionEnDosClases .ahorro = true := by decide

/-- [LIRPF 6.3] La clasificación es exhaustiva: toda renta es general o del ahorro. -/
theorem clasificacion_exhaustiva (c : ClaseRenta) : clasificacionEnDosClases c = true := by
  cases c <;> rfl

/-- [LIRPF 6.3] Las dos clases son excluyentes: ninguna renta puede ser a la vez general y del
ahorro. -/
theorem clasificacion_excluyente : ClaseRenta.general ≠ ClaseRenta.ahorro := by decide

/-- [LIRPF 6.4] ¿Está la renta sujeta al Impuesto sobre Sucesiones y Donaciones y, por tanto, fuera
de este Impuesto? -/
def noSujetaPorISD (r : Renta) : Bool := r.sujetaAlISD

/-- [LIRPF 2, 6.2 y 6.4] Sujeción material: la renta entra en el objeto del Impuesto y no está sujeta
al Impuesto sobre Sucesiones y Donaciones. La sujeción personal —ser contribuyente— la añade el
art. 8.1. -/
def sujetaMaterialmente (r : Renta) : Bool := entraEnElObjeto r {} && !noSujetaPorISD r

example : sujetaMaterialmente ⟨.rendimientosDelTrabajo, false, euros 3000⟩ = true := by decide
example : sujetaMaterialmente ⟨.gananciasYPerdidasPatrimoniales, true, euros 10000⟩ = false := by decide

/-- [LIRPF 6.4] Una renta sujeta al Impuesto sobre Sucesiones y Donaciones no queda materialmente
sujeta a este Impuesto, sea cual sea el componente de que se trate. -/
theorem rentaSujetaAlISD_noSujeta (r : Renta) (h : r.sujetaAlISD = true) :
    sujetaMaterialmente r = false := by
  simp [sujetaMaterialmente, noSujetaPorISD, h]

/-- [LIRPF 6.4] Correlativamente, si la renta queda materialmente sujeta a este Impuesto es porque no
estaba sujeta al Impuesto sobre Sucesiones y Donaciones. -/
theorem sujetoMaterialmente_noSujetaAlISD (r : Renta) (h : sujetaMaterialmente r = true) :
    r.sujetaAlISD = false := by
  cases hb : r.sujetaAlISD with
  | false => rfl
  | true =>
    rw [rentaSujetaAlISD_noSujeta r hb] at h
    exact Bool.noConfusion h

/-- [LIRPF 6.5] Prestación de bienes, derechos o servicios susceptible de generar rendimientos del
trabajo o del capital. -/
structure PrestacionSusceptibleDeRenta where
  /-- La prestación es de bienes, derechos o servicios y es susceptible de generar rendimientos del
  trabajo o del capital. -/
  susceptibleDeGenerarRendimientos : Bool := true
  /-- Prueba en contrario de la retribución: la prestación es gratuita. -/
  pruebaDeGratuidad : Bool := false
  /-- Contraprestación pactada, en céntimos de euro. -/
  contraprestacionPactada : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 6.5] Se presumen retribuidas, salvo prueba en contrario, las prestaciones de bienes,
derechos o servicios susceptibles de generar rendimientos del trabajo o del capital. -/
def sePresumeRetribuida (p : PrestacionSusceptibleDeRenta) : Bool :=
  p.susceptibleDeGenerarRendimientos && !p.pruebaDeGratuidad

/-- [LIRPF 6.5] Contraprestación que se computa al perceptor: la pactada; si se presume retribuida y
no se pactó ninguna, el valor de mercado, que es la medida de la retribución que la presunción
impone. -/
def contraprestacionComputable (p : PrestacionSusceptibleDeRenta) (valorDeMercado : Centimos) :
    Centimos :=
  if p.contraprestacionPactada == 0 && sePresumeRetribuida p then valorDeMercado
  else p.contraprestacionPactada

example : sePresumeRetribuida {} = true := by decide
example : sePresumeRetribuida { pruebaDeGratuidad := true } = false := by decide
example : sePresumeRetribuida { susceptibleDeGenerarRendimientos := false } = false := by decide
example : contraprestacionComputable {} (euros 1000) = euros 1000 := by decide
example : contraprestacionComputable { pruebaDeGratuidad := true } (euros 1000) = 0 := by decide
example : contraprestacionComputable { contraprestacionPactada := euros 800 } (euros 1000) =
    euros 800 := by decide

/-- [LIRPF 6.5] La prueba en contrario destruye la presunción de retribución. -/
theorem presuncion_cedeAnteLaPrueba (p : PrestacionSusceptibleDeRenta)
    (h : p.pruebaDeGratuidad = true) : sePresumeRetribuida p = false := by
  simp [sePresumeRetribuida, h]

/-- [LIRPF 6.5] La presunción no alcanza a las prestaciones que no son susceptibles de generar
rendimientos del trabajo o del capital. -/
theorem presuncion_noAlcanzaLoNoSusceptible (p : PrestacionSusceptibleDeRenta)
    (h : p.susceptibleDeGenerarRendimientos = false) : sePresumeRetribuida p = false := by
  simp [sePresumeRetribuida, h]

/-- [LIRPF 6.5] Probada la gratuidad y no habiendo contraprestación pactada, no se computa retribución
alguna al perceptor: la presunción ha quedado destruida. -/
theorem pruebaDeGratuidad_excluyeLaRetribucionPresunta (p : PrestacionSusceptibleDeRenta)
    (hgr : p.pruebaDeGratuidad = true) (hpactada : p.contraprestacionPactada = 0) :
    contraprestacionComputable p (euros 1000) = 0 := by
  simp [contraprestacionComputable, sePresumeRetribuida, hgr, hpactada]

/-! ## Residencia habitual en territorio español (art. 9) -/

/-- [LIRPF 9.1.a)] Días de presencia computables: los de estancia en España, descontadas las
estancias temporales que sean consecuencia de obligaciones contraídas en acuerdos de colaboración
cultural o humanitaria a título gratuito con Administraciones públicas españolas, que no se computan.
-/
def diasDePresenciaComputables (r : DatosDeResidencia) : Nat :=
  r.diasDePresencia - r.diasDeColaboracionCulturalOHumanitaria

/-- [LIRPF 9.1.a)] ¿Se prueba la permanencia de 183 días en el paraíso fiscal? -/
def sePruebaLaPermanenciaEnElParaiso (r : DatosDeResidencia) : Bool :=
  decide (183 ≤ r.diasProbadosDePermanenciaEnElParaiso)

/-- [LIRPF 9.1.a)] ¿Se computan como permanencia las ausencias del territorio español? La regla es
que se computan las esporádicas, «salvo que el contribuyente acredite su residencia fiscal en otro
país»; en los países o territorios considerados como paraíso fiscal la Administración puede exigir
que se pruebe la permanencia allí durante 183 días, y sin esa prueba la ausencia vuelve a computarse.
-/
def computaAusencias (r : DatosDeResidencia) : Bool :=
  if !r.acreditaResidenciaFiscalEnOtroPais then true
  else if r.destinoEsParaisoFiscal && r.exigePruebaDePermanenciaEnElParaiso then
    !sePruebaLaPermanenciaEnElParaiso r
  else false

/-- [LIRPF 9.1.a)] Días que se computan como permanencia en territorio español durante el año
natural: la presencia computable más las ausencias, cuando procede computarlas. -/
def diasDePermanenciaComputables (r : DatosDeResidencia) (c : Criterios := {}) : Nat :=
  let ausencias :=
    if c.computaTodasLasAusencias then r.diasDeAusenciaEsporadica + r.diasDeAusenciaNoEsporadica
    else r.diasDeAusenciaEsporadica
  diasDePresenciaComputables r + (if computaAusencias r then ausencias else 0)

/-- [LIRPF 9.1.a)] Residencia por el criterio de permanencia: más de 183 días, durante el año
natural, en territorio español. -/
def residePorPermanencia (r : DatosDeResidencia) (c : Criterios := {}) : Bool :=
  decide (183 < diasDePermanenciaComputables r c)

/-- [LIRPF 9.1.b)] Residencia por el criterio de arraigo: que radique en España el núcleo principal o
la base de sus actividades o intereses económicos, de forma directa o indirecta. -/
def residePorArraigo (r : DatosDeResidencia) : Bool :=
  r.nucleoPrincipalDeActividadesEnEspana || r.baseDeInteresesEconomicosEnEspana

/-- [LIRPF 9.1.b, párrafo 2.º] Presunción, salvo prueba en contrario, por la residencia en España del
cónyuge no separado legalmente y de los hijos menores de edad que dependan del contribuyente. -/
def sePresumeResidenciaPorLaFamilia (r : DatosDeResidencia) (c : Criterios := {}) : Bool :=
  !r.pruebaEnContrarioDeLaPresuncionFamiliar && r.conyugeNoSeparadoQueResideEnEspana &&
    (if c.presuncionExigeHijosMenores then decide (0 < r.hijosMenoresDependientes) else true) &&
    decide (r.hijosMenoresQueResidenEnEspana = r.hijosMenoresDependientes)

/-- [LIRPF 9.1] Residencia habitual en territorio español: por permanencia, por arraigo o por la
presunción familiar mientras no se destruya. -/
def resideHabitualmenteEnEspana (r : DatosDeResidencia) (c : Criterios := {}) : Bool :=
  residePorPermanencia r c || residePorArraigo r || sePresumeResidenciaPorLaFamilia r c

example : residePorPermanencia { diasDePresencia := 184 } = true := by decide
example : residePorPermanencia { diasDePresencia := 183 } = false := by decide
example : residePorPermanencia { diasDePresencia := 100, diasDeAusenciaEsporadica := 84 } = true := by decide
example : residePorPermanencia { diasDePresencia := 30, diasDeAusenciaEsporadica := 350 } = true := by decide
example :
    residePorPermanencia { diasDePresencia := 100, diasDeAusenciaEsporadica := 200, acreditaResidenciaFiscalEnOtroPais := true } = false := by decide
example :
    residePorPermanencia { diasDePresencia := 100, diasDeAusenciaEsporadica := 200, acreditaResidenciaFiscalEnOtroPais := true, destinoEsParaisoFiscal := true, exigePruebaDePermanenciaEnElParaiso := true } = true := by decide
example :
    residePorPermanencia { diasDePresencia := 100, diasDeAusenciaEsporadica := 200, acreditaResidenciaFiscalEnOtroPais := true, destinoEsParaisoFiscal := true, exigePruebaDePermanenciaEnElParaiso := true, diasProbadosDePermanenciaEnElParaiso := 183 } = false := by decide
example : residePorPermanencia { diasDePresencia := 200, diasDeColaboracionCulturalOHumanitaria := 30 } =
    false := by decide
example : residePorPermanencia { diasDePresencia := 200, diasDeColaboracionCulturalOHumanitaria := 5 } =
    true := by decide
example : residePorPermanencia { diasDePresencia := 90, diasDeAusenciaNoEsporadica := 275 } = false := by decide
example :
    residePorPermanencia { diasDePresencia := 90, diasDeAusenciaNoEsporadica := 279 }
      { computaTodasLasAusencias := true } = true := by decide

example : residePorArraigo { nucleoPrincipalDeActividadesEnEspana := true } = true := by decide
example : residePorArraigo { baseDeInteresesEconomicosEnEspana := true } = true := by decide
example : residePorArraigo { arraigoDeFormaIndirecta := true } = false := by decide
example : residePorArraigo { baseDeInteresesEconomicosEnEspana := true, arraigoDeFormaIndirecta := true } =
    true := by decide

example : sePresumeResidenciaPorLaFamilia { conyugeNoSeparadoQueResideEnEspana := true } = true := by decide
example :
    sePresumeResidenciaPorLaFamilia { conyugeNoSeparadoQueResideEnEspana := true, pruebaEnContrarioDeLaPresuncionFamiliar := true } = false := by decide
example :
    sePresumeResidenciaPorLaFamilia { conyugeNoSeparadoQueResideEnEspana := true, hijosMenoresDependientes := 2, hijosMenoresQueResidenEnEspana := 1 } = false := by decide
example :
    sePresumeResidenciaPorLaFamilia { conyugeNoSeparadoQueResideEnEspana := false, hijosMenoresDependientes := 2, hijosMenoresQueResidenEnEspana := 2 } = false := by decide
example :
    sePresumeResidenciaPorLaFamilia { conyugeNoSeparadoQueResideEnEspana := true, hijosMenoresDependientes := 2, hijosMenoresQueResidenEnEspana := 2 } = true := by decide
example :
    sePresumeResidenciaPorLaFamilia { conyugeNoSeparadoQueResideEnEspana := true }
      { presuncionExigeHijosMenores := true } = false := by decide

example :
    resideHabitualmenteEnEspana { conyugeNoSeparadoQueResideEnEspana := true, diasDePresencia := 100 } = true := by decide
example :
    resideHabitualmenteEnEspana { conyugeNoSeparadoQueResideEnEspana := true, pruebaEnContrarioDeLaPresuncionFamiliar := true, diasDePresencia := 100 } = false := by decide

/-- [LIRPF 9.1.a)] Sin acreditación de residencia fiscal en otro país, las ausencias se computan como
permanencia en territorio español. -/
theorem sinAcreditacion_seComputanLasAusencias (r : DatosDeResidencia)
    (h : r.acreditaResidenciaFiscalEnOtroPais = false) : computaAusencias r = true := by
  simp [computaAusencias, h]

/-- [LIRPF 9.1.a)] Acreditada la residencia fiscal en un país que no es paraíso fiscal, las ausencias
no se computan: solo queda la presencia efectiva. -/
theorem acreditacionEnPaisOrdinario_noComputaAusencias (r : DatosDeResidencia)
    (h : r.acreditaResidenciaFiscalEnOtroPais = true) (hp : r.destinoEsParaisoFiscal = false) :
    computaAusencias r = false := by
  simp [computaAusencias, h, hp]

/-- [LIRPF 9.1.a)] Acreditada la residencia en un paraíso fiscal y exigida la prueba de permanencia,
si no se prueba la permanencia de 183 días allí, las ausencias vuelven a computarse: la excepción no
opera. -/
theorem paraisoSinPrueba_seComputanLasAusencias (r : DatosDeResidencia)
    (h : r.acreditaResidenciaFiscalEnOtroPais = true)
    (hp : r.destinoEsParaisoFiscal = true)
    (he : r.exigePruebaDePermanenciaEnElParaiso = true)
    (hn : ¬ 183 ≤ r.diasProbadosDePermanenciaEnElParaiso) : computaAusencias r = true := by
  have hnp : sePruebaLaPermanenciaEnElParaiso r = false := by
    simp [sePruebaLaPermanenciaEnElParaiso, hn]
  simp [computaAusencias, h, hp, he, hnp]

/-- [LIRPF 9.1.a)] Acreditada la residencia en un paraíso fiscal y probada la permanencia de 183 días
en él, las ausencias no se computan. -/
theorem paraisoConPrueba_noComputaAusencias (r : DatosDeResidencia)
    (h : r.acreditaResidenciaFiscalEnOtroPais = true)
    (hp : r.destinoEsParaisoFiscal = true)
    (he : r.exigePruebaDePermanenciaEnElParaiso = true)
    (hs : 183 ≤ r.diasProbadosDePermanenciaEnElParaiso) : computaAusencias r = false := by
  have hpru : sePruebaLaPermanenciaEnElParaiso r = true := by
    simp [sePruebaLaPermanenciaEnElParaiso, hs]
  simp [computaAusencias, h, hp, he, hpru]

/-- [LIRPF 9.1.a)] Con la residencia fiscal acreditada fuera y sin cómputo de ausencias, los días de
permanencia computables son los de presencia efectiva en España, descontadas las estancias por
colaboración cultural o humanitaria gratuita. -/
theorem diasComputables_conAcreditacion (r : DatosDeResidencia) (c : Criterios)
    (h : computaAusencias r = false) :
    diasDePermanenciaComputables r c = diasDePresenciaComputables r := by
  simp [diasDePermanenciaComputables, h]

/-- [LIRPF 9.1.a)] Más de 183 días de presencia efectiva en España hacen residente al contribuyente
aunque acredite su residencia fiscal en otro país: la acreditación solo excluye el cómputo de las
ausencias, no la presencia. -/
theorem presenciaEfectiva_masDe183Dias_esResidente (r : DatosDeResidencia) (c : Criterios)
    (h : 183 < diasDePresenciaComputables r) : residePorPermanencia r c = true := by
  unfold residePorPermanencia
  have hle : diasDePresenciaComputables r ≤ diasDePermanenciaComputables r c :=
    Nat.le_add_right _ _
  have hlt : 183 < diasDePermanenciaComputables r c := Nat.lt_of_lt_of_le h hle
  simp [hlt]

/-- [LIRPF 9.1.b)] El arraigo opera por el núcleo de las actividades o por la base de los intereses
económicos: basta uno de los dos. -/
theorem baseDeIntereses_basta (r : DatosDeResidencia)
    (h : r.baseDeInteresesEconomicosEnEspana = true) : residePorArraigo r = true := by
  simp [residePorArraigo, h]

/-- [LIRPF 9.1.b)] El arraigo opera por el núcleo principal de las actividades. -/
theorem nucleoPrincipal_basta (r : DatosDeResidencia)
    (h : r.nucleoPrincipalDeActividadesEnEspana = true) : residePorArraigo r = true := by
  simp [residePorArraigo, h]

/-- [LIRPF 9.1.b)] El arraigo es indiferente a que se manifieste de forma directa o indirecta: la
letra b) alcanza las dos. -/
theorem arraigo_indiferenteALaForma (a b c d : Bool) :
    residePorArraigo { nucleoPrincipalDeActividadesEnEspana := a, baseDeInteresesEconomicosEnEspana := b, arraigoDeFormaIndirecta := c }
      = residePorArraigo { nucleoPrincipalDeActividadesEnEspana := a, baseDeInteresesEconomicosEnEspana := b, arraigoDeFormaIndirecta := d } := rfl

/-- [LIRPF 9.1.b, párrafo 2.º] La presunción familiar cede ante la prueba en contrario: es una
presunción «iuris tantum». -/
theorem presuncionFamiliar_cedeAnteLaPrueba (r : DatosDeResidencia) (c : Criterios)
    (h : r.pruebaEnContrarioDeLaPresuncionFamiliar = true) :
    sePresumeResidenciaPorLaFamilia r c = false := by
  simp [sePresumeResidenciaPorLaFamilia, h]

/-- [LIRPF 9.1.b, párrafo 2.º] La presunción familiar exige que el cónyuge no separado legalmente
resida habitualmente en España: no basta con que exista el vínculo. -/
theorem presuncionFamiliar_exigeConyugeResidente (r : DatosDeResidencia) (c : Criterios)
    (h : r.conyugeNoSeparadoQueResideEnEspana = false) :
    sePresumeResidenciaPorLaFamilia r c = false := by
  simp [sePresumeResidenciaPorLaFamilia, h]

/-- [LIRPF 9.1.b, párrafo 2.º] Si hay hijos menores dependientes que no residen habitualmente en
España, la presunción no opera: el precepto exige que residan aquí los que dependan del
contribuyente. -/
theorem presuncionFamiliar_hijosFuera (r : DatosDeResidencia) (c : Criterios)
    (h : r.hijosMenoresQueResidenEnEspana < r.hijosMenoresDependientes) :
    sePresumeResidenciaPorLaFamilia r c = false := by
  have hne : (r.hijosMenoresQueResidenEnEspana = r.hijosMenoresDependientes) = false := by
    have : ¬ r.hijosMenoresQueResidenEnEspana = r.hijosMenoresDependientes := by omega
    simpa using this
  simp [sePresumeResidenciaPorLaFamilia, hne]

/-- [LIRPF 9.2] No se consideran contribuyentes, a título de reciprocidad, los nacionales extranjeros
que tengan su residencia habitual en España cuando esta circunstancia sea consecuencia de alguno de
los supuestos del art. 10.1 y no proceda la aplicación de normas específicas derivadas de los
tratados internacionales en los que España sea parte. -/
def excluidoPorReciprocidad (p : Persona) : Bool :=
  !p.nacionalidadEspanola && p.residenciaConsecuenciaDelArt101 && !p.normasEspecificasDeTratado

example : excluidoPorReciprocidad { nacionalidadEspanola := false, residenciaConsecuenciaDelArt101 := true } = true := by decide
example : excluidoPorReciprocidad { nacionalidadEspanola := true, residenciaConsecuenciaDelArt101 := true } = false := by decide
example : excluidoPorReciprocidad { nacionalidadEspanola := false, residenciaConsecuenciaDelArt101 := false } = false := by decide
example : excluidoPorReciprocidad { nacionalidadEspanola := false, residenciaConsecuenciaDelArt101 := true, normasEspecificasDeTratado := true } = false := by decide

/-- [LIRPF 9.2] La reciprocidad no alcanza a los nacionales españoles: el precepto se refiere a «los
nacionales extranjeros». -/
theorem reciprocidad_noAlcanzaAlEspanol (p : Persona) (h : p.nacionalidadEspanola = true) :
    excluidoPorReciprocidad p = false := by
  simp [excluidoPorReciprocidad, h]

/-- [LIRPF 9.2] Si procede aplicar normas específicas de un tratado en el que España sea parte, la
reciprocidad no excluye la condición de contribuyente. -/
theorem tratadoEspecifico_excluyeLaReciprocidad (p : Persona)
    (h : p.normasEspecificasDeTratado = true) : excluidoPorReciprocidad p = false := by
  simp [excluidoPorReciprocidad, h]

/-! ## Residencia habitual en el extranjero (art. 10) -/

/-- [LIRPF 10.1.a)] Dentro de la misión diplomática española se comprenden el jefe de la misión y los
miembros del personal diplomático, administrativo, técnico o de servicios: todas las clases están
incluidas. -/
def ClaseEnLaMision.incluidaEnElArt10a : ClaseEnLaMision → Bool
  | .jefeDeLaMision => true
  | .personalDiplomatico => true
  | .personalAdministrativo => true
  | .personalTecnico => true
  | .personalDeServicios => true

/-- [LIRPF 10.1.b)] Se comprenden el jefe de la oficina consular y el funcionario o personal de
servicios a ella adscrito, con excepción de los vicecónsules honorarios o agentes consulares
honorarios y del personal dependiente de ellos. -/
def ClaseEnLaOficinaConsular.incluidaEnElArt10b : ClaseEnLaOficinaConsular → Bool
  | .jefeDeLaOficina => true
  | .funcionarioOPersonalDeServiciosAdscrito => true
  | .viceconsulHonorario => false
  | .agenteConsularHonorario => false
  | .personalDependienteDeLosHonorarios => false

/-- [LIRPF 10.1] ¿Concurre alguna de las condiciones que determinan la residencia habitual en el
extranjero? -/
def concurreCondicionDelArt101 (d : DatosDeResidenciaEnElExtranjero) : Bool :=
  match d.condicion with
  | .ninguna => false
  | .misionDiplomatica => d.claseEnLaMision.incluidaEnElArt10a
  | .oficinaConsular => d.claseEnLaOficinaConsular.incluidaEnElArt10b
  | .cargoOEmpleoOficialEnDelegacionesYRepresentaciones => true
  | .funcionarioEnActivoConCargoNoDiplomaticoNiConsular =>
      d.cargoNoDiplomaticoNiConsular && d.esFuncionarioPublicoEnActivo

/-- [LIRPF 10.2.a)] No se aplica el artículo cuando el sujeto no es funcionario público en activo ni
titular de un cargo o empleo oficial y ya tenía su residencia habitual en el extranjero antes de
adquirir la condición del apartado 1. -/
def excluidoPorElApartado2a (d : DatosDeResidenciaEnElExtranjero) : Bool :=
  !d.esFuncionarioPublicoEnActivo && !d.esTitularDeCargoOEmpleoOficial &&
    d.residiaEnElExtranjeroAntesDeAdquirirLaCondicion

/-- [LIRPF 10.1] ¿Es contribuyente por tener su residencia habitual en el extranjero? El titular ha de
tener nacionalidad española, concurrir una condición del apartado 1 y no incurrir en la exclusión de
la letra a) del apartado 2; el cónyuge no separado legalmente y los hijos menores de edad acompañan al
titular, sin exigencia de nacionalidad española, y quedan excluidos si ya residían fuera antes de que
él adquiriera la condición (letra b) del apartado 2). -/
def esContribuyentePorResidenciaEnElExtranjero (p : Persona) : Bool :=
  match p.vinculoConElTitular with
  | .titular =>
    p.nacionalidadEspanola && concurreCondicionDelArt101 p.enElExtranjero &&
      !excluidoPorElApartado2a p.enElExtranjero
  | .conyugeNoSeparadoLegalmente => !p.residiaEnElExtranjeroAntesDeLaCondicionDelTitular
  | .hijoMenorDeEdad => !p.residiaEnElExtranjeroAntesDeLaCondicionDelTitular

example : concurreCondicionDelArt101 {} = false := by decide
example :
    concurreCondicionDelArt101 { condicion := .misionDiplomatica, claseEnLaMision := .personalDeServicios } = true := by decide
example :
    concurreCondicionDelArt101 { condicion := .oficinaConsular, claseEnLaOficinaConsular := .viceconsulHonorario } = false := by decide
example :
    concurreCondicionDelArt101 { condicion := .oficinaConsular, claseEnLaOficinaConsular := .personalDependienteDeLosHonorarios } = false := by decide
example :
    concurreCondicionDelArt101 { condicion := .oficinaConsular, claseEnLaOficinaConsular := .funcionarioOPersonalDeServiciosAdscrito } = true := by decide
example :
    concurreCondicionDelArt101 { condicion := .funcionarioEnActivoConCargoNoDiplomaticoNiConsular, cargoNoDiplomaticoNiConsular := true } = true := by decide
example :
    concurreCondicionDelArt101 { condicion := .funcionarioEnActivoConCargoNoDiplomaticoNiConsular, cargoNoDiplomaticoNiConsular := false } = false := by decide

example : esContribuyentePorResidenciaEnElExtranjero {} = false := by decide
example : esContribuyentePorResidenciaEnElExtranjero { enElExtranjero := { condicion := .misionDiplomatica } } = true := by decide
example :
    esContribuyentePorResidenciaEnElExtranjero
      { enElExtranjero := { condicion := .misionDiplomatica }, nacionalidadEspanola := false } = false := by decide
example :
    esContribuyentePorResidenciaEnElExtranjero { vinculoConElTitular := .conyugeNoSeparadoLegalmente, nacionalidadEspanola := false } = true := by decide
example :
    esContribuyentePorResidenciaEnElExtranjero { vinculoConElTitular := .conyugeNoSeparadoLegalmente, residiaEnElExtranjeroAntesDeLaCondicionDelTitular := true } = false := by decide
example :
    esContribuyentePorResidenciaEnElExtranjero
      { enElExtranjero := { condicion := .misionDiplomatica, esFuncionarioPublicoEnActivo := false, esTitularDeCargoOEmpleoOficial := false, residiaEnElExtranjeroAntesDeAdquirirLaCondicion := true } } = false := by decide
example :
    esContribuyentePorResidenciaEnElExtranjero
      { enElExtranjero := { condicion := .misionDiplomatica, esFuncionarioPublicoEnActivo := false, esTitularDeCargoOEmpleoOficial := false, residiaEnElExtranjeroAntesDeAdquirirLaCondicion := false } } = true := by decide

/-- [LIRPF 10.1.b)] Los vicecónsules honorarios, los agentes consulares honorarios y el personal
dependiente de ellos no están comprendidos en la letra b): no determinan la residencia en el
extranjero. -/
theorem honorarios_noEstanComprendidos (c : ClaseEnLaOficinaConsular)
    (h : c = .viceconsulHonorario ∨ c = .agenteConsularHonorario ∨
      c = .personalDependienteDeLosHonorarios) :
    c.incluidaEnElArt10b = false := by
  rcases h with h | h | h <;> rw [h] <;> rfl

/-- [LIRPF 10.2.a)] Quien no es funcionario público en activo ni titular de cargo o empleo oficial y
ya residía en el extranjero antes de adquirir la condición no queda sujeto por el art. 10. -/
theorem exclusionPorResidenciaPrevia (d : DatosDeResidenciaEnElExtranjero)
    (h : d.residiaEnElExtranjeroAntesDeAdquirirLaCondicion = true)
    (hf : d.esFuncionarioPublicoEnActivo = false)
    (ht : d.esTitularDeCargoOEmpleoOficial = false) : excluidoPorElApartado2a d = true := by
  simp [excluidoPorElApartado2a, h, hf, ht]

/-- [LIRPF 10.1] El cónyuge no separado legalmente del titular es contribuyente por el art. 10 aunque
no tenga nacionalidad española. -/
theorem conyugeDelTitular_esContribuyente (p : Persona)
    (hv : p.vinculoConElTitular = .conyugeNoSeparadoLegalmente)
    (hr : p.residiaEnElExtranjeroAntesDeLaCondicionDelTitular = false) :
    esContribuyentePorResidenciaEnElExtranjero p = true := by
  simp [esContribuyentePorResidenciaEnElExtranjero, hv, hr]

/-! ## Contribuyentes (art. 8) -/

/-- [LIRPF 8.3] Entidades a las que se refiere el apartado, junto con las sociedades civiles. Es la lista del
art. 87.1, que formaliza `LeyEspanola/IRPF/Gestion.lean` (`EntidadAtribucion`), sin la entidad constituida en
el extranjero de naturaleza idéntica o análoga que el art. 87.1 añade: el art. 8.3 no la enumera. La
correspondencia entre las dos listas se comprueba con `EntidadDelArt83.enElArt871`. -/
inductive EntidadDelArt83 where
  /-- Sociedad civil, sujeta o no al Impuesto sobre Sociedades según su objeto. -/
  | sociedadCivil
  /-- Herencia yacente. -/
  | herenciaYacente
  /-- Comunidad de bienes. -/
  | comunidadDeBienes
  /-- Demás entidades a que se refiere el art. 35.4 de la Ley 58/2003, General Tributaria. -/
  | otraDelArt354LGT
  deriving Repr, DecidableEq

/-- [LIRPF 8.3] [LIRPF 87.1] La entidad del art. 8.3 vista en la lista del art. 87.1, que formaliza
`LeyEspanola/IRPF/Gestion.lean` (`EntidadAtribucion`). -/
def EntidadDelArt83.enElArt871 : EntidadDelArt83 → Gestion.EntidadAtribucion
  | .sociedadCivil => .sociedadCivilNoSujetaIS
  | .herenciaYacente => .herenciaYacente
  | .comunidadDeBienes => .comunidadDeBienes
  | .otraDelArt354LGT => .otraDelArt354LGT

/-- [LIRPF 8.3] [LIRPF 87.1] Ninguna entidad del art. 8.3 es la extranjera análoga: la lista del art. 8.3 se
queda en las cuatro clases que el art. 87.1 comparte con ella. -/
theorem laEntidadDelArt83NoEsLaExtranjera (e : EntidadDelArt83) :
    e.enElArt871 ≠ .extranjeraAnaloga := by
  cases e <;> decide

/-- [LIRPF 8.3] Entidad concreta: su tipo y si está sujeta al Impuesto sobre Sociedades, dato que el
apartado presupone y que fija la ley de ese Impuesto. -/
structure Entidad where
  /-- Tipo de entidad del art. 8.3. -/
  tipo : EntidadDelArt83 := .sociedadCivil
  /-- Está sujeta al Impuesto sobre Sociedades. -/
  sujetaAlImpuestoSobreSociedades : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 8.3] ¿Se atribuyen las rentas de la entidad a sus socios, herederos, comuneros o partícipes?
Interpretación: la exclusión del apartado se refiere a las sociedades civiles NO sujetas al Impuesto
sobre Sociedades, de modo que la sociedad civil con objeto mercantil, sujeta a ese Impuesto, queda
fuera de la atribución; la sujeción se recibe como dato, porque la fija la ley de ese Impuesto y no
esta Ley.
Caso: dos sociedades civiles con el mismo patrimonio arrendado; la que tiene objeto mercantil y está
sujeta al Impuesto sobre Sociedades no atribuye nada a sus socios, mientras que la que no está sujeta
atribuye la renta a los suyos.
Fuente: art. 8.3 LIRPF (BOE-A-2006-20764): «No tendrán la consideración de contribuyente las
sociedades civiles no sujetas al Impuesto sobre Sociedades...», con la nota de la propia consolidación
que sitúa la redacción vigente en el art. 1.6 de la Ley 26/2014 y su entrada en vigor el 1 de enero de
2016. -/
def Entidad.atribuyeSusRentas (e : Entidad) : Bool :=
  match e.tipo with
  | .sociedadCivil => !e.sujetaAlImpuestoSobreSociedades
  | .herenciaYacente => true
  | .comunidadDeBienes => true
  | .otraDelArt354LGT => true

/-- [LIRPF 8.3] Destinatario de la atribución de la renta de una entidad. -/
inductive MiembroDeAtribucion where
  /-- Socio de la sociedad civil. -/
  | socio
  /-- Heredero de la herencia yacente. -/
  | heredero
  /-- Comunero de la comunidad de bienes. -/
  | comunero
  /-- Partícipe de las demás entidades del art. 35.4 de la Ley 58/2003. -/
  | participe
  deriving Repr, DecidableEq

/-- [LIRPF 8.3] Destinatario que corresponde a cada tipo de entidad. -/
def EntidadDelArt83.destinatario : EntidadDelArt83 → MiembroDeAtribucion
  | .sociedadCivil => .socio
  | .herenciaYacente => .heredero
  | .comunidadDeBienes => .comunero
  | .otraDelArt354LGT => .participe

/-- [LIRPF 8.3] Destinatario de la atribución, si la hay. -/
def Entidad.destinatarioDeLaAtribucion (e : Entidad) : Option MiembroDeAtribucion :=
  if e.atribuyeSusRentas then some e.tipo.destinatario else none

example : (Entidad.atribuyeSusRentas { tipo := .sociedadCivil }) = true := by decide
example :
    (Entidad.atribuyeSusRentas { tipo := .sociedadCivil, sujetaAlImpuestoSobreSociedades := true }) =
      false := by decide
example : (Entidad.atribuyeSusRentas { tipo := .herenciaYacente }) = true := by decide
example : (Entidad.atribuyeSusRentas { tipo := .comunidadDeBienes }) = true := by decide
example : (Entidad.atribuyeSusRentas { tipo := .otraDelArt354LGT }) = true := by decide
example : (Entidad.destinatarioDeLaAtribucion { tipo := .comunidadDeBienes }) = some .comunero := by decide
example :
    (Entidad.destinatarioDeLaAtribucion { tipo := .sociedadCivil, sujetaAlImpuestoSobreSociedades := true }) = none := by decide

/-- [LIRPF 8.3] Una sociedad civil sujeta al Impuesto sobre Sociedades no atribuye sus rentas a los
socios: la atribución del apartado se anuda a la falta de sujeción a ese Impuesto. -/
theorem sociedadCivilSujetaAlIS_noAtribuye (e : Entidad)
    (ht : e.tipo = .sociedadCivil) (hs : e.sujetaAlImpuestoSobreSociedades = true) :
    e.atribuyeSusRentas = false := by
  simp [Entidad.atribuyeSusRentas, ht, hs]

/-- [LIRPF 8.1] Personas físicas contribuyentes: las que tienen su residencia habitual en territorio
español (letra a) y las que la tienen en el extranjero por alguna de las circunstancias del art. 10
(letra b), sin perjuicio de la reciprocidad del art. 9.2. -/
def esContribuyenteArt81 (p : Persona) (c : Criterios := {}) : Bool :=
  p.esPersonaFisica && !excluidoPorReciprocidad p &&
    (resideHabitualmenteEnEspana p.residencia c || esContribuyentePorResidenciaEnElExtranjero p)

example : esContribuyenteArt81 {} = false := by decide
example : esContribuyenteArt81 { residencia := { diasDePresencia := 200 } } = true := by decide
example : esContribuyenteArt81 { residencia := { diasDePresencia := 10 }, esPersonaFisica := false } = false := by decide
example : esContribuyenteArt81 { residencia := { diasDePresencia := 10 }, enElExtranjero := { condicion := .misionDiplomatica } } = true := by decide
example : esContribuyenteArt81 { residencia := { diasDePresencia := 200 }, nacionalidadEspanola := false, residenciaConsecuenciaDelArt101 := true } = false := by decide

/-- [LIRPF 8.1.a) y 9.2] El criterio de la letra a) basta por sí solo: la residencia habitual en
territorio español hace contribuyente a la persona física que no quede excluida por la reciprocidad del
art. 9.2, sin necesidad de acudir a la letra b) y sin que la nacionalidad española sea una condición,
porque el art. 8.1.a) no la exige y el art. 9.2 solo excluye a los nacionales extranjeros. -/
theorem residenciaEnEspana_basta (p : Persona) (c : Criterios)
    (h : resideHabitualmenteEnEspana p.residencia c = true) (hf : p.esPersonaFisica = true)
    (he : excluidoPorReciprocidad p = false) : esContribuyenteArt81 p c = true := by
  simp [esContribuyenteArt81, h, hf, he]

/-- [LIRPF 8.1.a) y 9.2] El nacional español con residencia habitual en España es contribuyente: la
reciprocidad del art. 9.2 no le alcanza porque se refiere a «los nacionales extranjeros», de modo que la
nacionalidad española no es una hipótesis del art. 8.1.a) sino un caso particular en que la exclusión no
opera. -/
theorem espanolResidente_esContribuyente (p : Persona) (c : Criterios)
    (h : resideHabitualmenteEnEspana p.residencia c = true) (hf : p.esPersonaFisica = true)
    (hn : p.nacionalidadEspanola = true) : esContribuyenteArt81 p c = true := by
  simp [esContribuyenteArt81, excluidoPorReciprocidad, h, hf, hn]

/-- [LIRPF 8.1] Las entidades no son contribuyentes: la condición se reserva a las personas físicas. -/
theorem entidad_noEsContribuyente (p : Persona) (c : Criterios) (h : p.esPersonaFisica = false) :
    esContribuyenteArt81 p c = false := by
  simp [esContribuyenteArt81, h]

/-- [LIRPF 8.2] Cambio de residencia fiscal a un país o territorio considerado como paraíso fiscal. -/
structure CambioDeResidencia where
  /-- Período impositivo (año natural) en que se efectúa el cambio de residencia. -/
  anioDelCambio : Nat := 0
  /-- Acredita su nueva residencia fiscal en el paraíso fiscal. -/
  acreditaLaNuevaResidenciaFiscal : Bool := true
  /-- Tiene nacionalidad española. -/
  nacionalidadEspanola : Bool := true
  /-- Tenía la condición de contribuyente antes del cambio: el apartado dice que «no perderán» la
  condición. -/
  eraContribuyenteAntesDelCambio : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 8.2] ¿Cae el período impositivo `anio` en la ventana de la cuarentena, es decir, es el del
cambio o uno de los cuatro siguientes? -/
def dentroDeLaCuarentenaFiscal (anioDelCambio anio : Nat) : Bool :=
  decide (anioDelCambio ≤ anio) && decide (anio - anioDelCambio ≤ 4)

/-- [LIRPF 8.2] Cuarentena fiscal: quien acredita su nueva residencia fiscal en un paraíso fiscal no
pierde la condición de contribuyente en el período impositivo en que se efectúa el cambio ni en los
cuatro siguientes. La regla habla de «personas físicas», de modo que la condición de persona física no
se comprueba aquí sino al aplicarla, en `esContribuyenteEnElPeriodo` (arts. 8.2 y 8.3). -/
def enCuarentenaFiscal (k : CambioDeResidencia) (anio : Nat) (c : Criterios := {}) : Bool :=
  k.nacionalidadEspanola && k.acreditaLaNuevaResidenciaFiscal &&
    (if c.cuarentenaRequiereCondicionPrevia then k.eraContribuyenteAntesDelCambio else true) &&
    dentroDeLaCuarentenaFiscal k.anioDelCambio anio

example : dentroDeLaCuarentenaFiscal 2020 2020 = true := by decide
example : dentroDeLaCuarentenaFiscal 2020 2024 = true := by decide
example : dentroDeLaCuarentenaFiscal 2020 2025 = false := by decide
example : dentroDeLaCuarentenaFiscal 2020 2019 = false := by decide
example : enCuarentenaFiscal {} 0 = true := by decide
example : enCuarentenaFiscal { anioDelCambio := 2020 } 2021 = true := by decide
example : enCuarentenaFiscal { anioDelCambio := 2020 } 2026 = false := by decide
example : enCuarentenaFiscal { anioDelCambio := 2020, acreditaLaNuevaResidenciaFiscal := false } 2021 = false := by decide
example : enCuarentenaFiscal { anioDelCambio := 2020, nacionalidadEspanola := false } 2021 = false := by decide

/-- [LIRPF 8.2] La cuarentena alcanza el período impositivo del cambio y los cuatro siguientes: el
quinto período posterior al cambio sigue sujeto. -/
theorem cuarentena_alcanzaElQuintoPeriodo (k : CambioDeResidencia) (c : Criterios)
    (hn : k.nacionalidadEspanola = true) (ha : k.acreditaLaNuevaResidenciaFiscal = true)
    (hp : k.eraContribuyenteAntesDelCambio = true)
    (hc : c.cuarentenaRequiereCondicionPrevia = true) :
    enCuarentenaFiscal k (k.anioDelCambio + 4) c = true := by
  simp [enCuarentenaFiscal, dentroDeLaCuarentenaFiscal, hn, ha, hp, hc]

/-- [LIRPF 8.2] La cuarentena no alcanza el sexto período impositivo: la regla dura cinco. -/
theorem cuarentena_terminaEnElSextoPeriodo (k : CambioDeResidencia) (c : Criterios)
    (hn : k.nacionalidadEspanola = true) (ha : k.acreditaLaNuevaResidenciaFiscal = true)
    (hp : k.eraContribuyenteAntesDelCambio = true)
    (hc : c.cuarentenaRequiereCondicionPrevia = true) :
    enCuarentenaFiscal k (k.anioDelCambio + 5) c = false := by
  simp [enCuarentenaFiscal, dentroDeLaCuarentenaFiscal, hn, ha, hp, hc]

/-- [LIRPF 8.2] Sin acreditación de la nueva residencia fiscal en el paraíso fiscal no hay cuarentena:
la regla se anuda a esa acreditación. -/
theorem cuarentena_sinAcreditacion (k : CambioDeResidencia) (anio : Nat) (c : Criterios)
    (h : k.acreditaLaNuevaResidenciaFiscal = false) : enCuarentenaFiscal k anio c = false := by
  simp [enCuarentenaFiscal, h]

/-- [LIRPF 8.2] La cuarentena es una regla de nacionalidad: no alcanza a los contribuyentes que no son
españoles. -/
theorem cuarentena_noAlcanzaAExtranjeros (k : CambioDeResidencia) (anio : Nat) (c : Criterios)
    (h : k.nacionalidadEspanola = false) : enCuarentenaFiscal k anio c = false := by
  simp [enCuarentenaFiscal, h]

/-- [LIRPF 8.2] Con la lectura que exige la condición previa, quien no era contribuyente antes del
cambio no queda retenido por la cuarentena: el precepto dice que «no perderán» la condición. -/
theorem cuarentena_sinCondicionPrevia (k : CambioDeResidencia) (anio : Nat) (c : Criterios)
    (hc : c.cuarentenaRequiereCondicionPrevia = true)
    (h : k.eraContribuyenteAntesDelCambio = false) : enCuarentenaFiscal k anio c = false := by
  simp [enCuarentenaFiscal, hc, h]

/-- [LIRPF 8.1, 8.2 y 8.3] ¿Es contribuyente en el período impositivo `anio`? A la condición general
del art. 8.1 se añade la cuarentena fiscal del apartado 2, que la mantiene durante cinco períodos.
La cuarentena solo puede retener a una persona física: el art. 8.2 se refiere a «las personas físicas
de nacionalidad española» y el art. 8.3 excluye de la condición de contribuyente a las sociedades
civiles no sujetas al Impuesto sobre Sociedades, herencias yacentes, comunidades de bienes y demás
entidades del art. 35.4 de la Ley 58/2003, de modo que una entidad no realiza el hecho imponible por
esta vía aunque quien figure tras ella haya trasladado su residencia a un paraíso fiscal. -/
def esContribuyenteEnElPeriodo (p : Persona) (k : CambioDeResidencia) (anio : Nat)
    (c : Criterios := {}) : Bool :=
  esContribuyenteArt81 p c || (p.esPersonaFisica && enCuarentenaFiscal k anio c)

example : esContribuyenteEnElPeriodo { residencia := { diasDePresencia := 200 } } {} 2024 = true := by decide
example : esContribuyenteEnElPeriodo {} { anioDelCambio := 2020 } 2021 = true := by decide
example : esContribuyenteEnElPeriodo { esPersonaFisica := false } { anioDelCambio := 2020 } 2021 =
    false := by decide
example :
    esContribuyenteEnElPeriodo { residencia := { diasDePresencia := 10 }, esPersonaFisica := false }
      { anioDelCambio := 2020 } 2021 = false := by decide

/-- [LIRPF 8.1, 8.2 y 8.3] La cuarentena solo alcanza a las personas físicas: una entidad del art. 8.3 no
queda retenida como contribuyente en ningún período impositivo, ni siquiera el del cambio de residencia
de quien figure tras ella, porque el apartado 2 habla de «personas físicas» y el apartado 3 excluye a
esas entidades. -/
theorem entidad_noEsContribuyenteEnElPeriodo (p : Persona) (k : CambioDeResidencia) (anio : Nat)
    (c : Criterios) (h : p.esPersonaFisica = false) : esContribuyenteEnElPeriodo p k anio c = false := by
  simp [esContribuyenteEnElPeriodo, esContribuyenteArt81, h]

/-- [LIRPF 8.1 y 8.2] La cuarentena solo añade sujeción: quien ya era contribuyente por el art. 8.1
sigue siéndolo en el período de que se trate. -/
theorem contribuyenteArt81_sigueSiendolo (p : Persona) (k : CambioDeResidencia) (anio : Nat)
    (c : Criterios) (h : esContribuyenteArt81 p c = true) :
    esContribuyenteEnElPeriodo p k anio c = true := by
  simp [esContribuyenteEnElPeriodo, h]

/-- [LIRPF 6.1, 8.1 y 8.2] Hecho imponible: la obtención de renta por el contribuyente. Exige la
condición de contribuyente en el período impositivo y que la renta esté materialmente sujeta, es
decir, que no lo esté al Impuesto sobre Sucesiones y Donaciones (art. 6.4). -/
def hechoImponible (p : Persona) (r : Renta) (k : CambioDeResidencia) (anio : Nat)
    (c : Criterios := {}) : Bool :=
  esContribuyenteEnElPeriodo p k anio c && sujetaMaterialmente r

example : hechoImponible { residencia := { diasDePresencia := 200 } } { componente := .rendimientosDelTrabajo } {} 2024 = true := by decide
example : hechoImponible { residencia := { diasDePresencia := 200 } } { componente := .rendimientosDelTrabajo, sujetaAlISD := true } {} 2024 = false := by decide
example : hechoImponible { residencia := { diasDePresencia := 10 } } { componente := .rendimientosDelTrabajo } {} 2024 = false := by decide
example : hechoImponible {} { componente := .gananciasYPerdidasPatrimoniales } { anioDelCambio := 2020 } 2023 = true := by decide
example :
    hechoImponible { esPersonaFisica := false } { componente := .gananciasYPerdidasPatrimoniales }
      { anioDelCambio := 2020 } 2023 = false := by decide
example :
    hechoImponible { esPersonaFisica := false, residencia := { diasDePresencia := 200 } }
      { componente := .gananciasYPerdidasPatrimoniales } { anioDelCambio := 2020 } 2023 = false := by
  decide

/-- [LIRPF 6.1, 8.1, 8.2 y 8.3] El hecho imponible se realiza cuando la renta está materialmente sujeta
y su perceptor es contribuyente por el art. 8.1 o, siendo persona física, queda retenido por la
cuarentena del art. 8.2: la sujeción personal y la material concurren, en cualquier orden. -/
theorem hechoImponible_equivale (p : Persona) (r : Renta) (k : CambioDeResidencia) (anio : Nat)
    (c : Criterios) :
    hechoImponible p r k anio c =
      (sujetaMaterialmente r &&
        (esContribuyenteArt81 p c || (p.esPersonaFisica && enCuarentenaFiscal k anio c))) := by
  simp [hechoImponible, esContribuyenteEnElPeriodo, Bool.and_comm]

/-- [LIRPF 6.1] No hay hecho imponible sin contribuyente: la obtención de renta por quien no lo es no
queda sujeta a este Impuesto. -/
theorem sinContribuyente_noHayHechoImponible (p : Persona) (r : Renta) (k : CambioDeResidencia)
    (anio : Nat) (c : Criterios) (h : esContribuyenteEnElPeriodo p k anio c = false) :
    hechoImponible p r k anio c = false := by
  simp [hechoImponible, h]

/-- [LIRPF 6.4] La renta sujeta al Impuesto sobre Sucesiones y Donaciones no realiza el hecho imponible
aunque su perceptor sea contribuyente. -/
theorem rentaSujetaAlISD_noRealizaElHechoImponible (p : Persona) (r : Renta)
    (k : CambioDeResidencia) (anio : Nat) (c : Criterios) (h : r.sujetaAlISD = true) :
    hechoImponible p r k anio c = false := by
  simp [hechoImponible, sujetaMaterialmente, noSujetaPorISD, h]

/-- [LIRPF 6.1, 8.2 y 8.3] La cuarentena fiscal mantiene el hecho imponible: la renta de la persona
física que ha trasladado su residencia a un paraíso fiscal sigue sujeta durante los cinco períodos. La
condición de persona física es una de las hipótesis porque la cuarentena no alcanza a las entidades del
art. 8.3. -/
theorem cuarentena_mantieneElHechoImponible (p : Persona) (r : Renta) (k : CambioDeResidencia)
    (c : Criterios) (hk : enCuarentenaFiscal k k.anioDelCambio c = true)
    (hr : sujetaMaterialmente r = true) (hf : p.esPersonaFisica = true) :
    hechoImponible p r k k.anioDelCambio c = true := by
  simp [hechoImponible, esContribuyenteEnElPeriodo, hk, hr, hf]

/-- [LIRPF 6.1, 8.2 y 8.3] Una entidad del art. 8.3 no realiza el hecho imponible por la cuarentena del
art. 8.2, ni en el período del cambio de residencia de su titular ni en los cuatro siguientes: la
cuarentena retiene a «personas físicas» y la entidad no es contribuyente. -/
theorem entidad_noRealizaElHechoImponiblePorCuarentena (p : Persona) (r : Renta)
    (k : CambioDeResidencia) (anio : Nat) (c : Criterios) (h : p.esPersonaFisica = false) :
    hechoImponible p r k anio c = false := by
  simp [hechoImponible, esContribuyenteEnElPeriodo, esContribuyenteArt81, h]

/-! ## Individualización de rentas (art. 11) -/

/-- [LIRPF 11.1] Regímenes económicos del matrimonio a los que el apartado se refiere. -/
inductive RegimenEconomicoMatrimonial where
  /-- Sociedad de gananciales. -/
  | gananciales
  /-- Separación de bienes. -/
  | separacionDeBienes
  /-- Régimen de participación en las ganancias. -/
  | participacionEnGanancias
  deriving Repr, DecidableEq

/-- [LIRPF 11.1] La renta se entiende obtenida por los contribuyentes en función del origen o fuente
de aquélla, cualquiera que sea el régimen económico del matrimonio: el régimen no interviene en la
atribución. -/
def titularPorElOrigen (origen : SujetoId) (_regimen : RegimenEconomicoMatrimonial) : SujetoId :=
  origen

example : titularPorElOrigen 3 .gananciales = 3 := by decide
example : titularPorElOrigen 3 .separacionDeBienes = 3 := by decide
example : titularPorElOrigen 3 .participacionEnGanancias = 3 := by decide

/-- [LIRPF 11.1] Con gananciales, con separación de bienes o con participación en ganancias, el titular
de la renta por su origen es el mismo: el régimen económico del matrimonio no la desplaza. -/
theorem elRegimenEconomico_noAlteraElTitular (origen : SujetoId)
    (a b : RegimenEconomicoMatrimonial) :
    titularPorElOrigen origen a = titularPorElOrigen origen b := rfl

/-- [LIRPF 11.1] El origen de la renta tampoco se altera por el régimen: dos rentas del mismo origen
tienen el mismo titular en cualquiera de los regímenes. -/
theorem mismoOrigen_mismoTitular (origen : SujetoId) (r : RegimenEconomicoMatrimonial) :
    titularPorElOrigen origen r = origen := rfl

/-- [LIRPF 11.2] Rendimiento del trabajo a efectos de individualización. -/
structure RendimientoDelTrabajoIndividualizable where
  /-- Quien generó el derecho a su percepción. -/
  quienGeneroElDerecho : SujetoId := 0
  /-- Persona en cuyo favor está reconocida la prestación cuando es de las del art. 17.2.a). -/
  personaEnCuyoFavorEstaReconocida : SujetoId := 0
  /-- La prestación es de las comprendidas en el art. 17.2.a). -/
  esPrestacionDelArt172a : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 11.2] Los rendimientos del trabajo se atribuyen exclusivamente a quien haya generado el
derecho a su percepción; las prestaciones del art. 17.2.a) se atribuyen a las personas físicas en cuyo
favor estén reconocidas. -/
def titularDelRendimientoDelTrabajo (r : RendimientoDelTrabajoIndividualizable) : SujetoId :=
  if r.esPrestacionDelArt172a then r.personaEnCuyoFavorEstaReconocida else r.quienGeneroElDerecho

example : titularDelRendimientoDelTrabajo { quienGeneroElDerecho := 1, personaEnCuyoFavorEstaReconocida := 2 } = 1 := by decide
example : titularDelRendimientoDelTrabajo { quienGeneroElDerecho := 1, personaEnCuyoFavorEstaReconocida := 2, esPrestacionDelArt172a := true } = 2 := by decide

/-- [LIRPF 11.2] La prestación del art. 17.2.a) se atribuye a la persona en cuyo favor está reconocida,
aunque el derecho lo generara otra: la excepción del párrafo 2.º desplaza la regla general. -/
theorem prestacionDelArt172a_seAtribuyeAlBeneficiario (r : RendimientoDelTrabajoIndividualizable)
    (h : r.esPrestacionDelArt172a = true) :
    titularDelRendimientoDelTrabajo r = r.personaEnCuyoFavorEstaReconocida := by
  simp [titularDelRendimientoDelTrabajo, h]

/-- [LIRPF 11.2] Los rendimientos del trabajo que no son prestaciones del art. 17.2.a) se atribuyen a
quien generó el derecho a su percepción. -/
theorem rendimientoDelTrabajo_seAtribuyeAlGenerador (r : RendimientoDelTrabajoIndividualizable)
    (h : r.esPrestacionDelArt172a = false) :
    titularDelRendimientoDelTrabajo r = r.quienGeneroElDerecho := by
  simp [titularDelRendimientoDelTrabajo, h]

/-- [LIRPF 11.1 y 11.2] En gananciales, el rendimiento del trabajo no se reparte entre los cónyuges: se
atribuye exclusivamente a quien generó el derecho a su percepción, porque la individualización mira al
origen de la renta y no al régimen económico del matrimonio. -/
theorem trabajoEnGananciales_noSeReparte (r : RendimientoDelTrabajoIndividualizable)
    (hr : r.esPrestacionDelArt172a = false) :
    titularDelRendimientoDelTrabajo r = r.quienGeneroElDerecho ∧
      titularPorElOrigen (titularDelRendimientoDelTrabajo r) .gananciales = r.quienGeneroElDerecho := by
  have h := rendimientoDelTrabajo_seAtribuyeAlGenerador r hr
  exact ⟨h, by simp [titularPorElOrigen, h]⟩

/-- [LIRPF 11.3] Elemento patrimonial productor de rendimientos del capital. -/
structure ElementoDelCapital where
  /-- Titular conforme a las normas sobre titularidad jurídica aplicables en cada caso; lo consume
  `titularDelCapitalPorTitularidadJuridica`, que atribuye el rendimiento al titular jurídico del
  elemento (párrafo 1.º del art. 11.3). -/
  titularJuridico : SujetoId := 0
  /-- El bien o derecho es común a ambos cónyuges conforme al régimen económico matrimonial. -/
  comunAAmbosConyuges : Bool := false
  /-- Cuota de participación justificada distinta de la mitad, en puntos básicos. -/
  cuotaJustificada : Option PuntosBasicos := none
  /-- La titularidad no ha quedado debidamente acreditada. -/
  titularidadNoAcreditada : Bool := false
  /-- Titular que figura en un registro fiscal u otro de carácter público. -/
  titularSegunElRegistro : SujetoId := 0
  deriving Repr, DecidableEq

/-- [LIRPF 11.3] Cuota del rendimiento que corresponde al titular por su derecho sobre el elemento, en
puntos básicos: la totalidad si el bien no es común; la mitad si es común y no se justifica otra cuota;
la cuota justificada en otro caso. -/
def cuotaDelTitular (e : ElementoDelCapital) : PuntosBasicos :=
  if e.comunAAmbosConyuges then
    match e.cuotaJustificada with
    | some q => q
    | none => 5000
  else 10000

example : cuotaDelTitular {} = 10000 := by decide
example : cuotaDelTitular { comunAAmbosConyuges := true } = 5000 := by decide
example : cuotaDelTitular { comunAAmbosConyuges := true, cuotaJustificada := some 7000 } = 7000 := by decide

/-- [LIRPF 11.3, párrafo 1.º] Titular del rendimiento del capital por la titularidad jurídica del
elemento: el rendimiento se atribuye a los contribuyentes que sean titulares de los elementos
patrimoniales, bienes o derechos, de que provenga, según las normas sobre titularidad jurídica aplicables
en cada caso, que es lo que recoge el campo `titularJuridico`; si la titularidad no resulte debidamente
acreditada y la Administración acuda al registro fiscal o público, la atribución recae sobre quien figure
en él (párrafo 4.º). La cuota que a ese titular corresponde la fija `cuotaDelTitular`. -/
def titularDelCapitalPorTitularidadJuridica (e : ElementoDelCapital)
    (laAdministracionAcudeAlRegistro : Bool) : SujetoId :=
  if e.titularidadNoAcreditada && laAdministracionAcudeAlRegistro then e.titularSegunElRegistro
  else e.titularJuridico

example : titularDelCapitalPorTitularidadJuridica { titularJuridico := 7 } true = 7 := by decide
example : titularDelCapitalPorTitularidadJuridica { titularJuridico := 7, titularSegunElRegistro := 5 }
    false = 7 := by decide
example :
    titularDelCapitalPorTitularidadJuridica
      { titularJuridico := 7, titularidadNoAcreditada := true, titularSegunElRegistro := 5 } true =
        5 := by decide
example :
    titularDelCapitalPorTitularidadJuridica
      { titularJuridico := 7, titularidadNoAcreditada := true, titularSegunElRegistro := 5 } false =
        7 := by decide

/-- [LIRPF 11.3, párrafo 1.º] Acreditada la titularidad, el rendimiento del capital se atribuye al
titular jurídico del elemento —el que resulta de las normas sobre titularidad jurídica y de las pruebas—
y no a quien figure en el registro: el registro solo decide cuando la titularidad no está acreditada. -/
theorem titularidadJuridica_atribuyeAlTitular (e : ElementoDelCapital)
    (ha : e.titularidadNoAcreditada = false) (t : Bool) :
    titularDelCapitalPorTitularidadJuridica e t = e.titularJuridico := by
  simp [titularDelCapitalPorTitularidadJuridica, ha]

/-- [LIRPF 11.3, párrafo 1.º] La titularidad jurídica decide la atribución: dos elementos iguales en todo
salvo en su titular jurídico reciben el rendimiento cada uno el suyo. -/
theorem titularidadJuridica_distingueTitulares (a b : ElementoDelCapital) (t : Bool)
    (ha : a.titularidadNoAcreditada = false) (hb : b.titularidadNoAcreditada = false)
    (h : a.titularJuridico ≠ b.titularJuridico) :
    titularDelCapitalPorTitularidadJuridica a t ≠ titularDelCapitalPorTitularidadJuridica b t := by
  simp [titularDelCapitalPorTitularidadJuridica, ha, hb, h]

/-- [LIRPF 11.3, párrafo 3.º] Cuotas del rendimiento del capital que corresponden a los dos cónyuges, en
puntos básicos: la primera al titular jurídico del elemento y la segunda al otro cónyuge. En un bien
propio el titular computa la totalidad y el otro cónyuge nada; en un bien común, el titular computa su
cuota justificada —o la mitad si no se justifica otra— y el otro cónyuge el resto. -/
def cuotasDeLosConyuges (e : ElementoDelCapital) : PuntosBasicos × PuntosBasicos :=
  if e.comunAAmbosConyuges then (cuotaDelTitular e, 10000 - cuotaDelTitular e)
  else (cuotaDelTitular e, 0)

example : cuotasDeLosConyuges {} = (10000, 0) := by decide
example : cuotasDeLosConyuges { comunAAmbosConyuges := true } = (5000, 5000) := by decide
example : cuotasDeLosConyuges { comunAAmbosConyuges := true, cuotaJustificada := some 7000 } =
    (7000, 3000) := by decide

/-- [LIRPF 11.3, párrafo 4.º] Cuando no resulte debidamente acreditada la titularidad, la Administración
tributaria tiene derecho a considerar titular a quien figure como tal en un registro fiscal u otros de
carácter público. -/
def titularCuandoNoSeAcredita (e : ElementoDelCapital) (laAdministracionAcudeAlRegistro : Bool)
    (titularSegunLasPruebas : SujetoId) : SujetoId :=
  if e.titularidadNoAcreditada && laAdministracionAcudeAlRegistro then e.titularSegunElRegistro
  else titularSegunLasPruebas

example : titularCuandoNoSeAcredita { titularidadNoAcreditada := true, titularSegunElRegistro := 5 } true 9 = 5 := by decide
example : titularCuandoNoSeAcredita { titularidadNoAcreditada := true, titularSegunElRegistro := 5 } false 9 = 9 := by decide
example : titularCuandoNoSeAcredita { titularidadNoAcreditada := false, titularSegunElRegistro := 5 } true 9 = 9 := by decide

/-- [LIRPF 11.3] En un bien común sin cuota justificada, el rendimiento se atribuye por mitad a cada
cónyuge. -/
theorem bienComun_seAtribuyePorMitad : cuotaDelTitular { comunAAmbosConyuges := true } = 5000 := by
  simp [cuotaDelTitular]

/-- [LIRPF 11.3] En un bien propio, el rendimiento se atribuye entero a su titular. -/
theorem bienPropio_seAtribuyeEntero (e : ElementoDelCapital) (h : e.comunAAmbosConyuges = false) :
    cuotaDelTitular e = 10000 := by
  simp [cuotaDelTitular, h]

/-- [LIRPF 11.3] La cuota justificada distinta de la mitad prevalece sobre la regla del reparto por
mitad. -/
theorem cuotaJustificada_prevalece (e : ElementoDelCapital) (q : PuntosBasicos)
    (hc : e.comunAAmbosConyuges = true) (hq : e.cuotaJustificada = some q) :
    cuotaDelTitular e = q := by
  simp [cuotaDelTitular, hc, hq]

/-- [LIRPF 11.3, párrafo 3.º] En un bien común sin cuota justificada, las cuotas de los dos cónyuges
suman el rendimiento entero: el reparto por mitad no deja parte sin atribuir ni atribuye al titular más
de lo que le corresponde, porque el otro cónyuge computa la mitad restante. -/
theorem cuotasDeLosConyuges_sumanElTotal (e : ElementoDelCapital)
    (hc : e.comunAAmbosConyuges = true) (hq : e.cuotaJustificada = none) :
    (cuotasDeLosConyuges e).1 + (cuotasDeLosConyuges e).2 = 10000 ∧
      (cuotasDeLosConyuges e).1 = 5000 ∧ (cuotasDeLosConyuges e).2 = 5000 := by
  simp [cuotasDeLosConyuges, cuotaDelTitular, hc, hq]

/-- [LIRPF 11.3, párrafo 3.º] La cuota justificada distinta de la mitad se reparte entre los dos cónyuges
sin merma: lo que no computa el titular lo computa el otro cónyuge, siempre que la cuota no exceda del
total, como corresponde a una «cuota de participación». -/
theorem cuotasDeLosConyuges_cuotaJustificada (e : ElementoDelCapital) (q : PuntosBasicos)
    (hc : e.comunAAmbosConyuges = true) (hq : e.cuotaJustificada = some q) (hq10000 : q ≤ 10000) :
    (cuotasDeLosConyuges e).1 = q ∧ (cuotasDeLosConyuges e).2 = 10000 - q ∧
      (cuotasDeLosConyuges e).1 + (cuotasDeLosConyuges e).2 = 10000 := by
  have h1 : (cuotasDeLosConyuges e).1 = q := by
    simp [cuotasDeLosConyuges, cuotaDelTitular, hc, hq]
  have h2 : (cuotasDeLosConyuges e).2 = 10000 - q := by
    simp [cuotasDeLosConyuges, cuotaDelTitular, hc, hq]
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2]
  exact Nat.add_sub_of_le hq10000

/-- [LIRPF 11.1 y 11.3, párrafos 2.º y 3.º] El régimen económico del matrimonio no altera la atribución de
un bien propio: en gananciales y en separación de bienes, el cónyuge titular del elemento computa su
rendimiento entero y el otro cónyuge ninguno, mientras que el mismo régimen aplicado a un bien que sea
común a ambos reparte el rendimiento por mitad. La diferencia la marca la comunidad del bien, no el
régimen económico. -/
theorem regimenEconomico_noAlteraElBienPropio (origen : SujetoId)
    (a b : RegimenEconomicoMatrimonial) :
    cuotasDeLosConyuges { titularJuridico := titularPorElOrigen origen a, comunAAmbosConyuges := false } =
        (10000, 0) ∧
      cuotasDeLosConyuges
          { titularJuridico := titularPorElOrigen origen b, comunAAmbosConyuges := false } =
        (10000, 0) ∧
      cuotasDeLosConyuges
          { titularJuridico := titularPorElOrigen origen a, comunAAmbosConyuges := true } =
        (5000, 5000) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [cuotasDeLosConyuges, cuotaDelTitular]

/-- [LIRPF 11.3, párrafo 4.º] Sin titularidad acreditada, la Administración puede considerar titular a
quien figure en el registro fiscal o público. -/
theorem registro_cuandoNoSeAcredita (e : ElementoDelCapital)
    (ha : e.titularidadNoAcreditada = true) :
    titularCuandoNoSeAcredita e true 3 = e.titularSegunElRegistro := by
  simp [titularCuandoNoSeAcredita, ha]

/-- [LIRPF 11.3, párrafo 4.º] Acreditada la titularidad, rige la que resulte de las pruebas y no la que
figure en el registro. -/
theorem pruebaAcreditada_rigeLaPrueba (e : ElementoDelCapital)
    (ha : e.titularidadNoAcreditada = false) (s : SujetoId) :
    titularCuandoNoSeAcredita e true s = s := by
  simp [titularCuandoNoSeAcredita, ha]

/-- [LIRPF 11.4] Actividad económica a efectos de individualización. -/
structure ActividadEconomicaIndividualizable where
  /-- Quien figura como titular de la actividad económica. -/
  titularQueFigura : SujetoId := 0
  /-- Quien realiza de forma habitual, personal y directa la ordenación por cuenta propia de los medios
  de producción y de los recursos humanos afectos a la actividad. -/
  quienOrdena : SujetoId := 0
  /-- Prueba en contrario de que los requisitos concurran en quien figura como titular. -/
  pruebaEnContrario : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 11.4] Se presume, salvo prueba en contrario, que los requisitos de la ordenación por cuenta
propia concurren en quien figura como titular de la actividad económica. -/
def sePresumeTitularDeLaActividad (a : ActividadEconomicaIndividualizable) : Bool :=
  !a.pruebaEnContrario

/-- [LIRPF 11.4] El rendimiento se considera obtenido por quien realiza de forma habitual, personal y
directa la ordenación por cuenta propia; la presunción desplaza esa atribución al titular que figura
mientras no se pruebe lo contrario. -/
def titularDelRendimientoDeActividad (a : ActividadEconomicaIndividualizable) : SujetoId :=
  if sePresumeTitularDeLaActividad a then a.titularQueFigura else a.quienOrdena

example : titularDelRendimientoDeActividad { titularQueFigura := 1, quienOrdena := 2 } = 1 := by decide
example : titularDelRendimientoDeActividad { titularQueFigura := 1, quienOrdena := 2, pruebaEnContrario := true } = 2 := by decide
example : sePresumeTitularDeLaActividad {} = true := by decide
example : sePresumeTitularDeLaActividad { pruebaEnContrario := true } = false := by decide

/-- [LIRPF 11.4] Sin prueba en contrario, el rendimiento de la actividad se atribuye a quien figura
como titular. -/
theorem actividad_seAtribuyeAlTitularQueFigura (a : ActividadEconomicaIndividualizable)
    (h : a.pruebaEnContrario = false) :
    titularDelRendimientoDeActividad a = a.titularQueFigura := by
  simp [titularDelRendimientoDeActividad, sePresumeTitularDeLaActividad, h]

/-- [LIRPF 11.4] Probado que los requisitos no concurren en quien figura como titular, el rendimiento se
atribuye a quien realiza la ordenación por cuenta propia de forma habitual, personal y directa. -/
theorem actividad_conPruebaEnContrario_seAtribuyeAQuienOrdena
    (a : ActividadEconomicaIndividualizable) (h : a.pruebaEnContrario = true) :
    titularDelRendimientoDeActividad a = a.quienOrdena := by
  simp [titularDelRendimientoDeActividad, sePresumeTitularDeLaActividad, h]

/-- [LIRPF 11.5] Origen de una ganancia o pérdida patrimonial a efectos de su atribución. -/
inductive OrigenDeLaGanancia where
  /-- Alteración patrimonial: la ganancia proviene de un bien, derecho o elemento patrimonial. -/
  | alteracionPatrimonial
  /-- Ganancia patrimonial no justificada. -/
  | gananciaNoJustificada
  /-- Adquisición de bienes y derechos que no se deriva de una transmisión previa. -/
  | adquisicionSinTransmisionPrevia
  deriving Repr, DecidableEq

/-- [LIRPF 11.5] Ganancia o pérdida patrimonial a efectos de individualización. -/
structure GananciaPatrimonialIndividualizable where
  /-- Origen de la ganancia o pérdida. -/
  origen : OrigenDeLaGanancia := .alteracionPatrimonial
  /-- Titular del bien, derecho o elemento patrimonial del que proviene. -/
  titularDelElemento : SujetoId := 0
  /-- Titular del bien o derecho en que se manifiesta la ganancia no justificada. -/
  titularDelBienEnQueSeManifiesta : SujetoId := 0
  /-- Persona a quien corresponde el derecho a la obtención de la ganancia. -/
  personaConDerechoASuObtencion : SujetoId := 0
  /-- Persona que la ha ganado directamente. -/
  personaQueLaGanoDirectamente : SujetoId := 0
  /-- Existe una persona a quien corresponde el derecho a su obtención. -/
  hayDerechoASuObtencion : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 11.5] Las ganancias y pérdidas patrimoniales se atribuyen al titular de los bienes,
derechos y demás elementos patrimoniales de que provengan, según las normas sobre titularidad jurídica
del apartado 3; las ganancias no justificadas, a quien sea titular de los bienes o derechos en que se
manifiesten, y las adquisiciones que no derivan de una transmisión previa, a quien corresponda el
derecho a su obtención o que las haya ganado directamente. La disyuntiva del párrafo 3.º se lee como
alternativa ordenada —primero el derechohabiente, después quien la ganó—, según la interpretación
explicada en la cabecera del módulo. -/
def titularDeLaGanancia (g : GananciaPatrimonialIndividualizable) : SujetoId :=
  match g.origen with
  | .alteracionPatrimonial => g.titularDelElemento
  | .gananciaNoJustificada => g.titularDelBienEnQueSeManifiesta
  | .adquisicionSinTransmisionPrevia =>
      if g.hayDerechoASuObtencion then g.personaConDerechoASuObtencion
      else g.personaQueLaGanoDirectamente

example : titularDeLaGanancia { titularDelElemento := 4, titularDelBienEnQueSeManifiesta := 5 } = 4 := by decide
example : titularDeLaGanancia { origen := .gananciaNoJustificada, titularDelElemento := 4, titularDelBienEnQueSeManifiesta := 5 } = 5 := by decide
example : titularDeLaGanancia { origen := .adquisicionSinTransmisionPrevia, personaConDerechoASuObtencion := 6, personaQueLaGanoDirectamente := 7 } = 6 := by decide
example : titularDeLaGanancia { origen := .adquisicionSinTransmisionPrevia, personaConDerechoASuObtencion := 6, personaQueLaGanoDirectamente := 7, hayDerechoASuObtencion := false } = 7 := by decide

/-- [LIRPF 11.5, párrafo 1.º] La ganancia o pérdida patrimonial sigue la titularidad jurídica del
elemento del que proviene, con las reglas del apartado 3. -/
theorem gananciaPorAlteracion_seAtribuyeAlTitularDelElemento
    (g : GananciaPatrimonialIndividualizable) (h : g.origen = .alteracionPatrimonial) :
    titularDeLaGanancia g = g.titularDelElemento := by
  simp [titularDeLaGanancia, h]

/-- [LIRPF 11.5, párrafo 2.º] La ganancia patrimonial no justificada se atribuye en función de la
titularidad de los bienes o derechos en que se manifiesta, no de quien la descubra. -/
theorem gananciaNoJustificada_seAtribuyeAlTitularDelBien
    (g : GananciaPatrimonialIndividualizable) (h : g.origen = .gananciaNoJustificada) :
    titularDeLaGanancia g = g.titularDelBienEnQueSeManifiesta := by
  simp [titularDeLaGanancia, h]

/-- [LIRPF 11.5, párrafo 3.º] La adquisición que no deriva de una transmisión previa —la ganancia en
el juego, por ejemplo— se atribuye a quien tenga derecho a su obtención. -/
theorem adquisicionSinTransmision_seAtribuyeAlDerechohabiente
    (g : GananciaPatrimonialIndividualizable) (h : g.origen = .adquisicionSinTransmisionPrevia)
    (hd : g.hayDerechoASuObtencion = true) :
    titularDeLaGanancia g = g.personaConDerechoASuObtencion := by
  simp [titularDeLaGanancia, h, hd]

/-- [LIRPF 11.5, párrafo 3.º] Si no hay persona a quien corresponda el derecho a la obtención, la
ganancia se atribuye a quien la haya ganado directamente. -/
theorem adquisicionSinTransmision_seAtribuyeAQuienLaGano
    (g : GananciaPatrimonialIndividualizable) (h : g.origen = .adquisicionSinTransmisionPrevia)
    (hd : g.hayDerechoASuObtencion = false) :
    titularDeLaGanancia g = g.personaQueLaGanoDirectamente := by
  simp [titularDeLaGanancia, h, hd]

/-! ## Predicados en forma de proposición

Las definiciones anteriores devuelven `Bool` para poder calcularse con `decide`. Los predicados que el
texto enuncia como condiciones se ofrecen también como proposiciones, con instancia `Decidable`, para
usarlos en hipótesis y en comprobaciones sin perder el cálculo. -/

/-- [LIRPF 6.2] ¿Forma `c` parte de la renta del contribuyente? -/
def EsComponenteDeLaRenta (c : ComponenteRenta) : Prop := c.enElCatalogo = true

instance : DecidablePred EsComponenteDeLaRenta := fun c =>
  if h : c.enElCatalogo = true then isTrue h else isFalse h

/-- [LIRPF 9.1.a)] ¿Reside el contribuyente por el criterio de permanencia de más de 183 días? -/
def ResidePorPermanencia (r : DatosDeResidencia) : Prop := residePorPermanencia r = true

instance : DecidablePred ResidePorPermanencia := fun r =>
  if h : residePorPermanencia r = true then isTrue h else isFalse h

/-- [LIRPF 9.1] ¿Tiene el contribuyente su residencia habitual en territorio español? -/
def ResideHabitualmenteEnEspana (r : DatosDeResidencia) : Prop :=
  resideHabitualmenteEnEspana r = true

instance : DecidablePred ResideHabitualmenteEnEspana := fun r =>
  if h : resideHabitualmenteEnEspana r = true then isTrue h else isFalse h

/-- [LIRPF 6.4] ¿Queda la renta materialmente sujeta a este Impuesto? -/
def SujetaMaterialmente (r : Renta) : Prop := sujetaMaterialmente r = true

instance : DecidablePred SujetaMaterialmente := fun r =>
  if h : sujetaMaterialmente r = true then isTrue h else isFalse h

/-- [LIRPF 8.2] ¿Cae el período impositivo en la cuarentena fiscal? -/
def EnCuarentenaFiscal (k : CambioDeResidencia) (anio : Nat) : Prop :=
  enCuarentenaFiscal k anio = true

instance (k : CambioDeResidencia) : DecidablePred (EnCuarentenaFiscal k) := fun anio =>
  if h : enCuarentenaFiscal k anio = true then isTrue h else isFalse h

/-- [LIRPF 8.1 y 8.2] ¿Es contribuyente en el período impositivo? -/
def EsContribuyenteEnElPeriodo (p : Persona) (k : CambioDeResidencia) (anio : Nat) : Prop :=
  esContribuyenteEnElPeriodo p k anio = true

instance (p : Persona) (k : CambioDeResidencia) :
    DecidablePred (EsContribuyenteEnElPeriodo p k) := fun anio =>
  if h : esContribuyenteEnElPeriodo p k anio = true then isTrue h else isFalse h

example : EsComponenteDeLaRenta .imputacionesDeRenta := by decide
example : ResidePorPermanencia { diasDePresencia := 200 } := by decide
example : ¬ ResidePorPermanencia { diasDePresencia := 100 } := by decide
example : ResideHabitualmenteEnEspana { baseDeInteresesEconomicosEnEspana := true } := by decide
example : ¬ ResideHabitualmenteEnEspana { diasDePresencia := 100 } := by decide
example : EnCuarentenaFiscal { anioDelCambio := 2020 } 2023 := by decide
example : ¬ EnCuarentenaFiscal { anioDelCambio := 2020 } 2025 := by decide
example : EsContribuyenteEnElPeriodo { residencia := { diasDePresencia := 200 } } {} 2024 := by decide
example : ¬ EsContribuyenteEnElPeriodo {} {} 2024 := by decide
example : EsContribuyenteEnElPeriodo {} { anioDelCambio := 2020 } 2021 := by decide
example : ¬ EsContribuyenteEnElPeriodo { esPersonaFisica := false } { anioDelCambio := 2020 } 2021 := by
  decide
example : ¬ EsContribuyenteEnElPeriodo { esPersonaFisica := true } { anioDelCambio := 2020 } 2026 := by
  decide
example : SujetaMaterialmente { componente := .rendimientosDelTrabajo } := by decide
example : ¬ SujetaMaterialmente { componente := .rendimientosDelTrabajo, sujetaAlISD := true } := by decide

/-- [LIRPF 6.4] En forma de proposición: la renta sujeta al Impuesto sobre Sucesiones y Donaciones no
está materialmente sujeta a este Impuesto. -/
theorem noSujetaMaterialmente_rentaSujetaAlISD (r : Renta) (h : r.sujetaAlISD = true) :
    ¬ SujetaMaterialmente r := by
  simp [SujetaMaterialmente, rentaSujetaAlISD_noSujeta r h]

/-- [LIRPF 8.2] En forma de proposición: la cuarentena fiscal cubre el período del cambio y los cuatro
siguientes. -/
theorem enCuarentenaFiscal_delCambioAlCuarto (k : CambioDeResidencia)
    (hn : k.nacionalidadEspanola = true) (ha : k.acreditaLaNuevaResidenciaFiscal = true)
    (hp : k.eraContribuyenteAntesDelCambio = true) :
    EnCuarentenaFiscal k k.anioDelCambio ∧ EnCuarentenaFiscal k (k.anioDelCambio + 4) := by
  refine ⟨?_, ?_⟩ <;>
    simp [EnCuarentenaFiscal, enCuarentenaFiscal, dentroDeLaCuarentenaFiscal, hn, ha, hp]

end LeyEspanola.IRPF.HechoImponible
