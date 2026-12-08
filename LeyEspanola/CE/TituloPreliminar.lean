import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloX

/-!
# Título preliminar (arts. 1-9)

Se formaliza:
* quién es titular de la soberanía y qué forma política tiene el Estado ([CE 1.2], [CE 1.3]);
* a qué entes territoriales se reconoce el derecho a la autonomía ([CE 2]);
* el régimen del castellano ([CE 3.1]) y la oficialidad de las demás lenguas españolas según los
  Estatutos ([CE 3.2]);
* la composición de la bandera de España ([CE 4.1]) y el uso de las banderas propias de las
  Comunidades junto a ella, en sus edificios públicos y actos oficiales ([CE 4.2]);
* la capital del Estado ([CE 5]) y el hecho de que el Título preliminar exija la reforma agravada del
  art. 168.1, que se comprueba con el procedimiento del Título X (`TituloX.procedimiento`);
* las condiciones de libertad y de democracia interna de partidos, sindicatos y asociaciones
  empresariales ([CE 6], [CE 7]);
* la composición y las misiones de las Fuerzas Armadas y la reserva de ley orgánica sobre su
  organización ([CE 8.1], [CE 8.2]);
* la sujeción al ordenamiento ([CE 9.1]) y el contenido comprobable de las garantías del
  [CE 9.3] (irretroactividad cualificada y principio de legalidad).

No formalizado:
- [CE 1.1] no formalizado: proclama unos valores superiores del ordenamiento y una forma de
  Estado «social y democrática de Derecho», sin regla, órgano ni procedimiento comprobable.
- [CE 3.3] no formalizado: declara que la riqueza de las modalidades lingüísticas «será objeto de
  especial respeto y protección», sin fijar obligación, órgano ni procedimiento.
- [CE 9.2] no formalizado: encomienda a los poderes públicos promover condiciones y remover
  obstáculos para que la libertad y la igualdad sean reales y efectivas; es un mandato sin regla
  comprobable.

Simplificaciones:
* Del [CE 2] queda fuera la «indisoluble unidad de la Nación española» como proclamación: no fija
  conducta, órgano ni procedimiento. Su consecuencia comprobable —que la autonomía no comprende la
  soberanía— sí se modela, y como doctrina asentada del Tribunal Constitucional se modela tal cual,
  sin dejarla a elección: la comprueba el predicado `AutonomiaConforme`.
  Caso: un Parlamento autonómico aprueba una resolución que declara a su pueblo sujeto político y
  jurídico soberano; la resolución no es conforme con los arts. 1.2 y 2.
  Fuente: Sinopsis del art. 2 (https://constitucion.congreso.es/detalle-articulo?numero=2), que cita
  la STC 4/1981, FJ 3 («autonomía no es soberanía -y aún este poder tiene sus límites-» y «en ningún
  caso el principio de autonomía puede oponerse al de unidad») y la STC 114/2017 (nulidad de la ley
  del «referéndum de autodeterminación»); Sinopsis del art. 1
  (https://constitucion.congreso.es/detalle-articulo?numero=1), que cita la STC 42/2014, FJ 3
  (nulidad de la atribución del carácter de sujeto político y jurídico soberano al «pueblo de» una
  Comunidad Autónoma).
* Del [CE 9.1] se registra la sujeción de ciudadanos y poderes públicos, pero sin un predicado que la
  enumere —sería trivial—: lo que tiene consecuencia jurídica es el principio de legalidad del
  [CE 9.3], que se modela en `ActoConforme`.
  Caso: un alcalde dicta una orden sin ninguna norma que lo habilite y un vecino hace algo que
  ninguna norma le autoriza expresamente pero tampoco prohíbe: el acto del alcalde no es conforme y
  el del vecino sí.
  Fuente: Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita
  la STC 101/1983 (deber general negativo del ciudadano y positivo del poder público) y la
  STC 16/1982.
* Las garantías del [CE 9.3] que no tienen regla propia (jerarquía normativa, publicidad, seguridad
  jurídica, responsabilidad e interdicción de la arbitrariedad) se registran en `garantias` como la
  enumeración del precepto, sin predicado que las compruebe.
  Caso: una orden ministerial que contradice una ley y se publica sin plazo: la jerarquía normativa y
  la publicidad dicen cuál prevalece y desde cuándo obliga, pero no hay dato finito que comprobar
  mientras no se defina qué es contradecir una ley.
  Fuente: Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita
  la STC 27/1981 para la seguridad jurídica y la STC 108/1986 para la legalidad, y trata las demás
  como principios de contenido abierto.
* Las lenguas, las Comunidades Autónomas y las ciudades se identifican por su nombre; la
  Constitución no las enumera. Lo que cada Estatuto declara oficial queda como dato
  (`Estatutos.oficiales`), porque el art. 3.2 remite a los Estatutos.
  Caso: un Estatuto declara cooficial una lengua propia y otro no declara ninguna: la misma lengua es
  oficial en una Comunidad y no en la otra.
  Fuente: Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3), que
  remite la cooficialidad a la previsión estatutaria y cita las SSTC 82/1986 y 31/2010.
* El deber de conocer el castellano se formaliza como propiedad de la lengua, no del sujeto, y como
  deber no sancionable: la doctrina constitucional lo trata como presunción de conocimiento que cede
  cuando se acredita ignorancia, y solo el castellano tiene deber constitucional (la STC 31/2010 no
  descartó que un Estatuto lo imponga para su lengua cooficial; el modelo no lo recoge).
  Caso: un extranjero detenido que no sabe castellano no incumple el art. 3.1 —no es español— y
  tiene derecho a intérprete en sus declaraciones; el modelo no puede distinguirlo, porque el deber
  se predica de la lengua.
  Fuente: Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3): «sólo
  del castellano se establece constitucionalmente un deber individualizado de conocimiento, y con él
  la presunción de que todos los españoles lo conocen» (SSTC 82/86 y 84/86) y «el deber de conocer
  el castellano [...] no tiene la misma naturaleza que otros deberes jurídicos, a cuyo incumplimiento
  personal se impone una sanción».
* Los partidos, sindicatos y asociaciones empresariales del art. 6 y del art. 7 comparten
  estructura de datos: sus dos apartados de régimen (libertad condicionada y democracia interna)
  están redactados en los mismos términos. El tipo de asociación interviene para dejar fuera del
  deber de democracia interna a la asociación común del art. 22, que no es ninguno de los tres. Esa
  exclusión no alcanza a los colegios profesionales (art. 36) ni a las organizaciones profesionales
  (art. 52), que tienen su exigencia de democracia interna en su propio precepto.
  Caso: una asociación de vecinos con presidente vitalicio y sin asamblea no incumple el art. 6 por
  ese motivo, mientras que un sindicato con la misma estructura incumple el art. 7.
  Fuente: Sinopsis del art. 22 (https://constitucion.congreso.es/detalle-articulo?numero=22), que
  atribuye la democracia interna solo a los arts. 6, 7, 36 y 52, y Sinopsis del art. 7
  (https://constitucion.congreso.es/detalle-articulo?numero=7), que describe el art. 7 como paralelo
  al 6.
* El mandato de democracia interna es también un derecho de los afiliados: «no sólo encierra una
  carga impuesta a los partidos, sino que al mismo tiempo se traduce en un derecho o un conjunto de
  derechos subjetivos y de facultades atribuidos a los afiliados» (participar, votar, ser informado,
  impugnar los acuerdos). El modelo solo registra si la estructura es democrática, no los derechos
  del afiliado frente a su organización.
  Caso: un partido que elige a su dirección sin convocar a los afiliados ni permitirles votar
  incumple el art. 6 frente a ellos; el modelo solo puede decir que su estructura no es democrática.
  Fuente: Sinopsis del art. 6 (https://constitucion.congreso.es/detalle-articulo?numero=6), que
  transcribe la STC 56/1995, FJ 3; LO 6/2002 (BOE-A-2002-12756), arts. 7.2 a 7.5, 8.2 y 10.2.b;
  LOLS (BOE-A-1985-16660), art. 4.2.c.
* De la primera frase del art. 6 (los partidos «expresan el pluralismo político, concurren a la
  formación y manifestación de la voluntad popular y son instrumento fundamental para la
  participación política») no se formaliza ninguna regla: describe la función del partido y no fija
  órgano, procedimiento ni consecuencia comprobable. El tipo `.partidoPolitico` se toma como dato.
  Caso: una asociación que no presenta candidatos ni concurre a formar voluntad popular no es un
  partido del art. 6, pero el modelo no puede clasificarla: recibe el tipo ya decidido.
  Fuente: Sinopsis del art. 6 (https://constitucion.congreso.es/detalle-articulo?numero=6), que cita
  la STC 48/2003, FJ 5 («No ejercen, pues, funciones públicas», sino que proveen al ejercicio de
  tales funciones por los órganos estatales).
* El art. 9.3 se formaliza en su parte comprobable: la irretroactividad cualificada y la exigencia
  de habilitación normativa.
  Caso: una norma sancionadora retroactiva más gravosa queda prohibida, mientras que de la publicidad
  de las normas no hay dato que decida si una publicación fue suficiente.
  Fuente: Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que
  destaca la irretroactividad de lo no favorable y la legalidad como las reglas con contenido propio.

Interpretación: art. 9.3. «Las disposiciones sancionadoras no favorables o restrictivas de derechos
individuales» admite leerse como una sola clase (sancionadoras [no favorables o restrictivas]) o
como dos (sancionadoras no favorables, de un lado, y restrictivas de derechos individuales, de
otro). El modelo toma la segunda lectura: una disposición restrictiva está prohibida aunque no sea
sancionadora. «Derechos individuales» se acota a los derechos fundamentales y libertades públicas de
la Sección 1.ª del Capítulo II del Título I, y no a cualquier derecho del Título.
Caso: una ley de 2026 que, aplicándose a manifestaciones ya celebradas en 2025, las declara
retroactivamente sujetas a una nueva restricción del derecho de reunión (art. 21, Sección 1.ª) no es
sancionadora y está prohibida; una ley de 2026 que sube un tributo (art. 31) con efectos de 2025 no
es sancionadora ni restringe derechos de esa Sección, y el legislador puede darle retroactividad.
Fuente: Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9),
«Contenido del precepto», apartado 3, que acota las disposiciones restrictivas al ámbito de los
derechos fundamentales y libertades públicas de la Sección 1.ª; la Sinopsis cita la STC 8/1981 para
la retroactividad de la ley penal favorable y solo menciona la STC 27/1981 para la seguridad
jurídica.
-/

namespace LeyEspanola.CE.TituloPreliminar

open LeyEspanola

/-! ## Artículo 1. Soberanía y forma política -/

/-- [CE 1.2] Titulares posibles de la soberanía nacional. -/
inductive Titular where
  | pueblo
  | rey
  | cortesGenerales
  | gobierno
  /-- Una Comunidad Autónoma, que el art. 2 somete a la unidad de la Nación. -/
  | comunidadAutonoma
  /-- El «pueblo de» una Comunidad Autónoma, es decir, una fracción del pueblo español, identificada
  por el nombre de la Comunidad. No es sujeto soberano: la STC 42/2014, FJ 3 declaró inconstitucional
  y nula la atribución del carácter de sujeto político y jurídico soberano al pueblo de una Comunidad
  Autónoma, porque la soberanía pertenece «exclusiva e indivisiblemente» al pueblo español (art. 1.2).
  Fuente: Sinopsis del art. 1
  (https://constitucion.congreso.es/detalle-articulo?numero=1), que cita la STC 42/2014, FJ 3. -/
  | puebloDeComunidad (nombre : String)
  deriving Repr, DecidableEq

/-- [CE 1.2] La soberanía nacional reside en el pueblo español, del que emanan los poderes del
Estado: el único titular de la soberanía es el pueblo. -/
def EsTitularDeLaSoberania : Titular → Prop
  | .pueblo => True
  | _ => False

instance : DecidablePred EsTitularDeLaSoberania := fun t => by
  cases t <;> simp only [EsTitularDeLaSoberania] <;> infer_instance

example : EsTitularDeLaSoberania .pueblo := by decide
example : ¬ EsTitularDeLaSoberania .rey := by decide
example : ¬ EsTitularDeLaSoberania .cortesGenerales := by decide
example : ¬ EsTitularDeLaSoberania .gobierno := by decide
/-- El «pueblo de» una Comunidad Autónoma es una fracción del pueblo español, no un soberano
(STC 42/2014, FJ 3). -/
example : ¬ EsTitularDeLaSoberania (.puebloDeComunidad "Cataluña") := by decide

/-- El Rey no es titular de la soberanía: la ejerce el pueblo y de él emanan los poderes. -/
theorem el_rey_no_es_soberano : ¬ EsTitularDeLaSoberania .rey := by decide

/-- Ningún sujeto distinto del pueblo es titular de la soberanía del art. 1.2. -/
theorem solo_el_pueblo_es_soberano (t : Titular) (h : t ≠ .pueblo) :
    ¬ EsTitularDeLaSoberania t := by
  cases t <;> simp_all [EsTitularDeLaSoberania]

/-- [CE 1.3] Formas políticas que el modelo distingue, para poder comparar la española con otras. -/
inductive FormaPolitica where
  | monarquiaParlamentaria
  | monarquiaAbsoluta
  | republica
  deriving Repr, DecidableEq

/-- [CE 1.3] La forma política del Estado español es la Monarquía parlamentaria. -/
def formaPolitica : FormaPolitica := .monarquiaParlamentaria

theorem no_es_republica : formaPolitica ≠ .republica := by decide
theorem no_es_monarquia_absoluta : formaPolitica ≠ .monarquiaAbsoluta := by decide

/-- La forma política es monárquica y, a la vez, la soberanía es del pueblo: la Corona no es un
poder soberano ([CE 1.2], [CE 1.3]). -/
theorem monarquia_parlamentaria_no_soberana :
    formaPolitica = .monarquiaParlamentaria ∧ ¬ EsTitularDeLaSoberania .rey := by decide

/-! ## Artículo 2. Unidad, autonomía y solidaridad -/

/-- [CE 2] Entes territoriales sobre los que el art. 2 se pronuncia: las nacionalidades y regiones
que integran la Nación. Los municipios y provincias se citan para comprobar que el art. 2 no es
su precepto de autonomía. -/
inductive EnteTerritorial where
  | nacionalidad
  | region
  | municipio
  | provincia
  deriving Repr, DecidableEq

/-- [CE 2] El art. 2 reconoce y garantiza el derecho a la autonomía de las nacionalidades y
regiones que integran la Nación. -/
def TieneDerechoALaAutonomia : EnteTerritorial → Prop
  | .nacionalidad => True
  | .region => True
  | _ => False

instance : DecidablePred TieneDerechoALaAutonomia := fun e => by
  cases e <;> simp only [TieneDerechoALaAutonomia] <;> infer_instance

example : TieneDerechoALaAutonomia .nacionalidad := by decide
example : TieneDerechoALaAutonomia .region := by decide
example : ¬ TieneDerechoALaAutonomia .municipio := by decide
example : ¬ TieneDerechoALaAutonomia .provincia := by decide

/-- [CE 1.2] [CE 2] Una declaración que atribuya la soberanía a un titular distinto del pueblo
español. El art. 2 reconoce y garantiza el derecho a la autonomía de las nacionalidades y regiones
dentro de la indisoluble unidad de la Nación, y el art. 1.2 reserva la soberanía al pueblo español:
el modelo comprueba que solo el pueblo puede figurar como soberano. Que la autonomía no comprende la
soberanía es doctrina asentada del Tribunal Constitucional, no una lectura opinable, y por eso se
modela tal cual y no como criterio del módulo.
Fuente: STC 4/1981, FJ 3 («autonomía no es soberanía -y aún este poder tiene sus límites-» y «en
ningún caso el principio de autonomía puede oponerse al de unidad»); STC 42/2014, FJ 3 (nulidad de la
atribución del carácter de sujeto político y jurídico soberano al pueblo de una Comunidad Autónoma,
porque la soberanía pertenece «exclusiva e indivisiblemente» al pueblo español); STC 114/2017
(nulidad de la ley del «referéndum de autodeterminación»). Todas según la Sinopsis del art. 2
(https://constitucion.congreso.es/detalle-articulo?numero=2) y la del art. 1
(https://constitucion.congreso.es/detalle-articulo?numero=1). -/
def AutonomiaConforme (t : Titular) : Prop :=
  EsTitularDeLaSoberania t

instance (t : Titular) : Decidable (AutonomiaConforme t) :=
  inferInstanceAs (Decidable (EsTitularDeLaSoberania t))

/-- Atribuir la soberanía al pueblo español es conforme con los arts. 1.2 y 2. -/
example : AutonomiaConforme .pueblo := by decide
/-- Una resolución de un Parlamento autonómico que se declara soberano no lo es. -/
example : ¬ AutonomiaConforme .comunidadAutonoma := by decide
/-- Tampoco atribuir la soberanía al «pueblo de» una Comunidad Autónoma, que es una fracción del
pueblo español (STC 42/2014, FJ 3). -/
example : ¬ AutonomiaConforme (.puebloDeComunidad "Cataluña") := by decide

/-- La autonomía no comprende la soberanía: ningún titular que no sea el pueblo español es conforme
con los arts. 1.2 y 2 ([CE 2]). -/
theorem la_autonomia_no_es_soberania (t : Titular) (h : t ≠ .pueblo) :
    ¬ AutonomiaConforme t := solo_el_pueblo_es_soberano t h

/-! [CE 2] Queda fuera del modelo la «indisoluble unidad de la Nación española» como proclamación: no
fija conducta, órgano ni procedimiento. Su consecuencia —que la autonomía no comprende la
soberanía— sí se comprueba, en `AutonomiaConforme`, porque es doctrina asentada del Tribunal
Constitucional y de ella extrae una regla de nulidad. -/

/-! ## Artículo 3. Las lenguas de España -/

/-- [CE 3.1] [CE 3.2] Lenguas a efectos del art. 3: el castellano y las demás lenguas españolas,
identificadas por su nombre. El art. 3 no las enumera, así que no se enumeran aquí. -/
inductive Lengua where
  | castellano
  | otra (nombre : String)
  deriving Repr, DecidableEq

/-- [CE 3.1] El castellano es la lengua española oficial del Estado. «Del Estado» se toma en el
sentido del art. 3.1 (lengua oficial en todo el territorio); las cooficiales lo son ante todos los
poderes públicos radicados en su Comunidad, también los estatales ([CE 3.2], SSTC 82/1986 y
123/1988). -/
def EsOficialDelEstado : Lengua → Prop
  | .castellano => True
  | .otra _ => False

/-- [CE 3.1] Todos los españoles tienen el deber de conocer el castellano. -/
def HayDeberDeConocer : Lengua → Prop
  | .castellano => True
  | .otra _ => False

/-- [CE 3.1] Todos los españoles tienen el derecho a usar el castellano. Es el derecho del art. 3.1:
el de las demás lenguas oficiales nace de su oficialidad ([CE 3.2], `HayDerechoAUsarEn`). -/
def DerechoAUsarElCastellano : Lengua → Prop
  | .castellano => True
  | .otra _ => False

instance : DecidablePred EsOficialDelEstado := fun l => by
  cases l <;> simp only [EsOficialDelEstado] <;> infer_instance

instance : DecidablePred HayDeberDeConocer := fun l => by
  cases l <;> simp only [HayDeberDeConocer] <;> infer_instance

instance : DecidablePred DerechoAUsarElCastellano := fun l => by
  cases l <;> simp only [DerechoAUsarElCastellano] <;> infer_instance

example : EsOficialDelEstado .castellano := by decide
example : HayDeberDeConocer .castellano := by decide
example : ¬ HayDeberDeConocer (.otra "catalan") := by decide
example : ¬ EsOficialDelEstado (.otra "catalan") := by decide

/-- El deber de conocer y el derecho a usar recaen sobre el castellano: no hay deber constitucional
de conocer las demás lenguas españolas ([CE 3.1]). -/
theorem solo_el_castellano_es_deber (l : Lengua) (h : HayDeberDeConocer l) : l = .castellano := by
  cases l with
  | castellano => rfl
  | otra _ => exact absurd h (by simp [HayDeberDeConocer])

/-- Lo que los Estatutos de las Comunidades Autónomas declaran en materia lingüística (art. 3.2
remite a ellos, así que su contenido se toma como dato). -/
structure Estatutos where
  /-- Lenguas que el Estatuto de cada Comunidad declara oficiales en su territorio. -/
  oficiales : String → List Lengua

/-- [CE 3.2] Las demás lenguas españolas son también oficiales en las respectivas Comunidades
Autónomas de acuerdo con sus Estatutos. El castellano lo es en todas por el art. 3.1. -/
def EsOficialEn (e : Estatutos) (comunidad : String) (l : Lengua) : Prop :=
  l = .castellano ∨ l ∈ e.oficiales comunidad

instance (e : Estatutos) (comunidad : String) (l : Lengua) : Decidable (EsOficialEn e comunidad l) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Estatutos de ejemplo: una Comunidad declara oficial una lengua, otra no declara ninguna. -/
def estatutosDeEjemplo : Estatutos :=
  { oficiales := fun c => if c = "comunidad A" then [.otra "lengua propia A"] else [] }

example : EsOficialEn estatutosDeEjemplo "comunidad A" (.otra "lengua propia A") := by decide
example : ¬ EsOficialEn estatutosDeEjemplo "comunidad B" (.otra "lengua propia A") := by decide
example : EsOficialEn estatutosDeEjemplo "comunidad B" .castellano := by decide

/-- El castellano es oficial en todas las Comunidades por el art. 3.1, sin que el Estatuto tenga
que declararlo: la oficialidad del castellano no depende de los Estatutos. -/
theorem el_castellano_es_oficial_en_todas (e : Estatutos) (c : String) :
    EsOficialEn e c .castellano :=
  Or.inl rfl

/-- Una lengua distinta del castellano solo es oficial donde su Estatuto lo dice ([CE 3.2]). -/
theorem otra_lengua_exige_estatuto (e : Estatutos) (c : String) (l : Lengua)
    (h : EsOficialEn e c l) (hc : l ≠ .castellano) : l ∈ e.oficiales c := by
  rcases h with h | h
  · exact absurd h hc
  · exact h

/-- [CE 3.2] La oficialidad de una lengua en una Comunidad implica el derecho a usarla: en ese
territorio, el uso por los particulares ante cualquier poder público radicado en él tiene plena
validez jurídica.
Interpretación: se identifica «ser oficial en» con «poder usarse con plena validez en», que es lo
que la doctrina constitucional extrae del art. 3.2; no se modela el uso de una lengua que el
Estatuto no declara oficial.
Caso: un escrito en catalán presentado ante la Administración General del Estado en Cataluña es
válido; el mismo escrito en una Comunidad cuyo Estatuto no declara oficial el catalán no lo es.
Fuente: Sinopsis del art. 3 (https://constitucion.congreso.es/detalle-articulo?numero=3), que cita
las SSTC 82/1986 y 123/1988: «la cooficialidad de las demás lenguas españolas lo es con respecto a
todos los poderes públicos radicados en el territorio autonómico, sin exclusión de los órganos
dependientes de la Administración Central» y «el uso de los particulares de cualquier lengua
oficial tiene efectivamente plena validez jurídica en las relaciones que mantengan con cualquier
poder público radicado en dicho territorio». -/
def HayDerechoAUsarEn (e : Estatutos) (comunidad : String) (l : Lengua) : Prop :=
  EsOficialEn e comunidad l

instance (e : Estatutos) (c : String) (l : Lengua) : Decidable (HayDerechoAUsarEn e c l) :=
  inferInstanceAs (Decidable (EsOficialEn e c l))

example : DerechoAUsarElCastellano .castellano := by decide
example : ¬ DerechoAUsarElCastellano (.otra "catalan") := by decide
example : HayDerechoAUsarEn estatutosDeEjemplo "comunidad A" (.otra "lengua propia A") := by decide
example : ¬ HayDerechoAUsarEn estatutosDeEjemplo "comunidad B" (.otra "lengua propia A") := by decide

/-- Fuera del castellano, el uso solo tiene validez donde el Estatuto declara oficial la lengua. -/
theorem uso_valido_solo_donde_es_oficial (e : Estatutos) (c : String) (l : Lengua)
    (hc : l ≠ .castellano) (h : HayDerechoAUsarEn e c l) : l ∈ e.oficiales c :=
  otra_lengua_exige_estatuto e c l h hc

/-! ## Artículo 4. La bandera -/

/-- [CE 4.1] Colores que el art. 4.1 nombra para la bandera de España. -/
inductive Color where
  | roja
  | amarilla
  deriving Repr, DecidableEq

/-- Una franja horizontal de la bandera: color y anchura relativa. -/
structure Franja where
  color : Color
  anchura : Nat
  deriving Repr, DecidableEq

/-- Una bandera, como lista de franjas horizontales de arriba abajo. -/
structure Bandera where
  franjas : List Franja
  deriving Repr, DecidableEq

/-- [CE 4.1] La bandera de España está formada por tres franjas horizontales, roja, amarilla y
roja, siendo la amarilla de doble anchura que cada una de las rojas. Las tres franjas han de tener
anchura: una franja de anchura cero no es una franja. -/
def banderaConforme (b : Bandera) : Bool :=
  match b.franjas with
  | [⟨.roja, r1⟩, ⟨.amarilla, a⟩, ⟨.roja, r2⟩] => 0 < r1 && 0 < r2 && a == 2 * r1 && a == 2 * r2
  | _ => false

/-- [CE 4.1] Predicado: la bandera cumple la descripción del precepto. -/
def EsBanderaDeEspana (b : Bandera) : Prop := banderaConforme b = true

instance (b : Bandera) : Decidable (EsBanderaDeEspana b) :=
  inferInstanceAs (Decidable (_ = true))

/-- La bandera de España, en la proporción mínima que describe el art. 4.1. -/
def banderaDeEspana : Bandera := ⟨[⟨.roja, 1⟩, ⟨.amarilla, 2⟩, ⟨.roja, 1⟩]⟩

example : EsBanderaDeEspana banderaDeEspana := by decide
example : EsBanderaDeEspana ⟨[⟨.roja, 3⟩, ⟨.amarilla, 6⟩, ⟨.roja, 3⟩]⟩ := by decide
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 1⟩, ⟨.amarilla, 1⟩, ⟨.roja, 1⟩]⟩ := by decide
example : ¬ EsBanderaDeEspana ⟨[⟨.amarilla, 2⟩, ⟨.roja, 1⟩, ⟨.roja, 1⟩]⟩ := by decide
/-- Una bandera de anchura nula no es la del art. 4.1: no hay franjas que comparar. -/
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 0⟩, ⟨.amarilla, 0⟩, ⟨.roja, 0⟩]⟩ := by decide
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 1⟩, ⟨.amarilla, 2⟩, ⟨.roja, 1⟩, ⟨.roja, 1⟩]⟩ := by decide

/-- La franja amarilla mide el doble que cada una de las rojas ([CE 4.1]). -/
theorem la_amarilla_dobla_a_cada_roja (r1 a r2 : Nat)
    (h : EsBanderaDeEspana ⟨[⟨.roja, r1⟩, ⟨.amarilla, a⟩, ⟨.roja, r2⟩]⟩) :
    a = 2 * r1 ∧ a = 2 * r2 := by
  simp [EsBanderaDeEspana, banderaConforme] at h
  constructor <;> omega

/-- Las dos franjas rojas de la bandera de España miden lo mismo, porque la amarilla es el doble de
cada una de ellas ([CE 4.1]). -/
theorem las_dos_rojas_miden_lo_mismo (r1 a r2 : Nat)
    (h : EsBanderaDeEspana ⟨[⟨.roja, r1⟩, ⟨.amarilla, a⟩, ⟨.roja, r2⟩]⟩) : r1 = r2 := by
  have h2 := la_amarilla_dobla_a_cada_roja r1 a r2 h
  omega

/-- [CE 4.2] La bandera propia de una Comunidad Autónoma: existe si su Estatuto se la reconoce. -/
structure BanderaPropia where
  /-- ¿La reconoce el Estatuto de la Comunidad? -/
  reconocidaEnElEstatuto : Bool
  deriving Repr, DecidableEq

/-- [CE 4.2] «Los Estatutos podrán reconocer banderas y enseñas propias de las Comunidades
Autónomas»: sin ese reconocimiento no hay bandera propia que utilizar. -/
def HayBanderaPropia (b : BanderaPropia) : Prop := b.reconocidaEnElEstatuto = true

instance (b : BanderaPropia) : Decidable (HayBanderaPropia b) :=
  inferInstanceAs (Decidable (_ = true))

example : HayBanderaPropia ⟨true⟩ := by decide
example : ¬ HayBanderaPropia ⟨false⟩ := by decide

/-- [CE 4.2] Lugares que el precepto nombra. -/
inductive Lugar where
  | edificioPublicoDeLaComunidad
  | actoOficialDeLaComunidad
  /-- Cualquier otro lugar: el domicilio, un acto privado o la calle. -/
  | otroLugar
  deriving Repr, DecidableEq

/-- [CE 4.2] Qué banderas se izan. -/
structure UsoDeBanderas where
  /-- ¿Se iza la bandera de España? -/
  deEspana : Bool
  /-- ¿Se iza la bandera propia de la Comunidad? -/
  propiaDeLaComunidad : Bool
  deriving Repr, DecidableEq

/-- [CE 4.2] La bandera propia sustituye a la de España cuando se iza sola: el precepto manda
utilizarla «junto a la bandera de España». -/
def SustituyeALaDeEspana (u : UsoDeBanderas) : Prop :=
  u.propiaDeLaComunidad = true ∧ u.deEspana = false

instance (u : UsoDeBanderas) : Decidable (SustituyeALaDeEspana u) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 4.2] En los edificios públicos y en los actos oficiales de la Comunidad se utiliza la bandera
de España —sola o junto a la bandera propia— y la propia no se iza nunca sola: se utiliza «junto a la
bandera de España» y no puede sustituirla. Fuera de esos lugares el precepto no impone nada, de modo
que allí no hay regla que incumplir.

Interpretación: el art. 4.2 no obliga a izar la bandera propia —los Estatutos podrán reconocerla y su
uso depende de esa previsión estatutaria—, pero sí exige que la de España ondee en esos edificios y
actos, de modo que tampoco basta con no izar ninguna de las dos.
Caso: en el salón de plenos de la Comunidad ondea solo la bandera autonómica: el uso no es conforme, y
tampoco lo es el salón sin ninguna bandera; con la de España sola sí lo es, y en una vivienda
particular no hay nada que cumplir.
Fuente: texto del art. 4.2 del texto consolidado («Estas se utilizarán junto a la bandera de España en
sus edificios públicos y en sus actos oficiales»); Sinopsis del art. 4
(https://constitucion.congreso.es/detalle-articulo?numero=4); Ley 39/1981, de 28 de octubre, sobre uso
de la bandera de España y el de otras banderas y enseñas, art. 4, que impone que la bandera de España
ondee en los edificios públicos. -/
def UsoConforme (l : Lugar) (u : UsoDeBanderas) : Prop :=
  l = .otroLugar ∨ (u.deEspana = true ∧ ¬ SustituyeALaDeEspana u)

instance (l : Lugar) (u : UsoDeBanderas) : Decidable (UsoConforme l u) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : UsoConforme .edificioPublicoDeLaComunidad ⟨true, true⟩ := by decide
/-- El art. 4.2 no obliga a izar la bandera propia: con la de España sola el uso es conforme. -/
example : UsoConforme .edificioPublicoDeLaComunidad ⟨true, false⟩ := by decide
/-- La bandera propia sola sustituye a la de España y no es conforme. -/
example : ¬ UsoConforme .edificioPublicoDeLaComunidad ⟨false, true⟩ := by decide
/-- Tampoco basta con no izar ninguna en el edificio público de la Comunidad. -/
example : ¬ UsoConforme .edificioPublicoDeLaComunidad ⟨false, false⟩ := by decide
example : UsoConforme .actoOficialDeLaComunidad ⟨true, true⟩ := by decide
example : ¬ UsoConforme .actoOficialDeLaComunidad ⟨false, true⟩ := by decide
/-- Fuera de los edificios y actos oficiales el precepto no impone nada: allí no hay regla que
incumplir, se ice la propia sola o no se ice ninguna. -/
example : UsoConforme .otroLugar ⟨false, true⟩ := by decide
example : UsoConforme .otroLugar ⟨false, false⟩ := by decide

/-- En un edificio público o en un acto oficial de la Comunidad la bandera propia no puede sustituir
a la de España ([CE 4.2]). -/
theorem la_bandera_propia_no_sustituye (l : Lugar) (u : UsoDeBanderas)
    (hl : l ≠ .otroLugar) (h : SustituyeALaDeEspana u) : ¬ UsoConforme l u := by
  cases l <;> simp_all [UsoConforme, SustituyeALaDeEspana]

/-- En esos mismos lugares, el uso no conforme es siempre el que omite la bandera de España: o se iza
la propia en su lugar, o no se iza ninguna ([CE 4.2]). -/
theorem sin_bandera_de_espana_no_hay_uso_conforme (u : UsoDeBanderas)
    (h : ¬ UsoConforme .edificioPublicoDeLaComunidad u) : u.deEspana = false := by
  cases hp : u.propiaDeLaComunidad <;> cases he : u.deEspana <;>
    simp_all [UsoConforme, SustituyeALaDeEspana]

/-- Con la bandera de España izada el uso es conforme en los dos lugares que el precepto nombra,
ondule o no la propia: el art. 4.2 no obliga a izar la bandera de la Comunidad ([CE 4.2]). -/
theorem con_la_de_espana_basta (l : Lugar) (u : UsoDeBanderas)
    (hl : l ≠ .otroLugar) (h : u.deEspana = true) : UsoConforme l u := by
  cases l <;> simp_all [UsoConforme, SustituyeALaDeEspana]

/-! ## Artículo 5. La capital -/

/-- [CE 5] La capital del Estado es la villa de Madrid. -/
def capitalDelEstado : String := "Madrid"

theorem la_capital_es_madrid : capitalDelEstado = "Madrid" := rfl

/-- [CE 5] Cambiar la capital exige la reforma agravada del art. 168.1, porque el art. 5 está en el
Título preliminar. Se comprueba con el predicado del Título X (`TituloX.procedimiento`): la reforma
agravada se formaliza una sola vez en el repositorio. -/
theorem cambiar_la_capital_no_es_reforma_ordinaria :
    TituloX.procedimiento { articulos := [5] } = .agravado := by decide

/-- Todo el Título preliminar, arts. 1 a 9, está protegido por el procedimiento agravado del
art. 168.1. -/
theorem titulo_preliminar_protegido :
    [1, 2, 3, 4, 5, 6, 7, 8, 9].all TituloX.Protegido = true := by decide

/-! ## Artículos 6 y 7. Partidos, sindicatos y asociaciones empresariales -/

/-- [CE 6] [CE 7] Tipos de asociación a los que se refieren los arts. 6 (partidos políticos) y 7
(sindicatos de trabajadores y asociaciones empresariales). -/
inductive Asociacion where
  /-- [CE 6] Partido político. -/
  | partidoPolitico
  /-- [CE 7] Sindicato de trabajadores. -/
  | sindicato
  /-- [CE 7] Asociación empresarial. -/
  | asociacionEmpresarial
  /-- Asociación común del art. 22, que no es partido, sindicato ni asociación empresarial. -/
  | asociacionComun
  deriving Repr, DecidableEq

/-- [CE 6] [CE 7] Las tres clases de asociación a las que los arts. 6 y 7 imponen estructura y
funcionamiento democráticos. La asociación común del art. 22 no está sujeta a esa exigencia.

Fricción: el art. 7 impone democracia interna a las asociaciones empresariales, pero el Tribunal
Constitucional sitúa su derecho en el art. 22 (SSTC 4/1983, 52/1992 y 75/1992) y no en la libertad
sindical del art. 28.1; los sindicatos tienen en el 28.1 un derecho fundamental con amparo que el
art. 7 no da, porque está en el Título preliminar.
Caso: un sindicato impugna en amparo una intromisión en su libertad sindical (arts. 28.1 y 53.2);
una asociación empresarial con la misma intromisión no tiene amparo por el art. 7 y acude al 22.
Fuente: Sinopsis del art. 7 (https://constitucion.congreso.es/detalle-articulo?numero=7), que cita
las SSTC 4/1983, 52/1992 y 75/1992 y dice que el art. 7 «no goza de una garantía constitucionalmente
establecida, salvo la que se refiere a la utilización del procedimiento agravado previsto para su
reforma». -/
def SujetaADemocraciaInterna : Asociacion → Prop
  | .partidoPolitico | .sindicato | .asociacionEmpresarial => True
  | .asociacionComun => False

instance : DecidablePred SujetaADemocraciaInterna := fun a => by
  cases a <;> simp only [SujetaADemocraciaInterna] <;> infer_instance

/-- Datos de una asociación del art. 6 o del art. 7, en lo que la Constitución le exige. -/
structure DatosAsociacion where
  tipo : Asociacion
  /-- ¿Respeta la Constitución? -/
  respetaConstitucion : Bool
  /-- ¿Respeta la ley? -/
  respetaLey : Bool
  /-- ¿Su estructura interna y su funcionamiento son democráticos? -/
  estructuraDemocratica : Bool
  deriving Repr, DecidableEq

/-- [CE 6] [CE 7] Su creación y el ejercicio de su actividad son libres dentro del respeto a la
Constitución y a la ley: fuera de ese respeto no hay libertad que amparar. -/
def ActividadAmparada (a : DatosAsociacion) : Prop :=
  a.respetaConstitucion = true ∧ a.respetaLey = true

/-- [CE 6] [CE 7] Cumple la exigencia de democracia interna quien está sujeto a ella y tiene una
estructura y un funcionamiento democráticos. La exigencia no alcanza a la asociación común del
art. 22 ([CE 22]), que por eso no puede incumplirla.
Interpretación: «exigible» y «cumplido» son cosas distintas; el incumplimiento solo se imputa a
quien está sujeto a la exigencia.
Caso: una asociación de vecinos sin asamblea no incumple el art. 6 —no le es exigible—, mientras que
un sindicato con la misma estructura sí incumple el art. 7.
Fuente: Sinopsis del art. 22 (https://constitucion.congreso.es/detalle-articulo?numero=22): «Sólo
los artículos 6, 7, 36 y 52 CE imponen» la democracia interna; LO 1/2002 (BOE-A-2002-5852),
art. 2.5, la impone a las asociaciones comunes por ley; LO 6/2002 (BOE-A-2002-12756), art. 10.2.b;
LOLS (BOE-A-1985-16660), art. 4.2.c. -/
def CumpleLaDemocraciaInterna (a : DatosAsociacion) : Prop :=
  SujetaADemocraciaInterna a.tipo → a.estructuraDemocratica = true

instance (a : DatosAsociacion) : Decidable (ActividadAmparada a) :=
  inferInstanceAs (Decidable (_ ∧ _))

instance (a : DatosAsociacion) : Decidable (CumpleLaDemocraciaInterna a) :=
  inferInstanceAs (Decidable (_ → _))

/-- Un partido en regla con las dos exigencias del art. 6. -/
def partidoEnRegla : DatosAsociacion := ⟨.partidoPolitico, true, true, true⟩

example : ActividadAmparada partidoEnRegla := by decide
example : CumpleLaDemocraciaInterna partidoEnRegla := by decide
example : ¬ ActividadAmparada (⟨.partidoPolitico, true, false, true⟩ : DatosAsociacion) := by decide
example : ¬ CumpleLaDemocraciaInterna (⟨.sindicato, true, true, false⟩ : DatosAsociacion) := by
  decide
/-- La asociación común del art. 22 no está sujeta a la exigencia del art. 6: no puede
incumplirla aunque su estructura no sea democrática. -/
example : CumpleLaDemocraciaInterna (⟨.asociacionComun, true, true, false⟩ : DatosAsociacion) := by
  decide

/-- Un partido no democrático por dentro está fuera del art. 6 aunque respete la ley; y uno
democrático por dentro pero que no respeta la ley incumple el otro mandato: las dos exigencias son
independientes. -/
theorem las_dos_exigencias_son_independientes :
    ¬ CumpleLaDemocraciaInterna (⟨.partidoPolitico, true, true, false⟩ : DatosAsociacion) ∧
      ¬ ActividadAmparada (⟨.partidoPolitico, false, true, true⟩ : DatosAsociacion) := by
  decide

/-- Los arts. 6 y 7 sujetan a la exigencia a los tres tipos y solo a ellos: la asociación común del
art. 22 queda fuera. -/
theorem los_tres_tipos_estan_sujetos (t : Asociacion) (h : t ≠ .asociacionComun) :
    SujetaADemocraciaInterna t := by
  cases t <;> first | decide | exact absurd rfl h

/-- Solo puede incumplir la exigencia quien está sujeto a ella. -/
theorem incumplir_exige_estar_sujeto (a : DatosAsociacion)
    (h : ¬ CumpleLaDemocraciaInterna a) : SujetaADemocraciaInterna a.tipo := by
  by_cases hs : SujetaADemocraciaInterna a.tipo
  · exact hs
  · exact absurd (by simp [CumpleLaDemocraciaInterna, hs]) h

/-- La asociación común del art. 22 no incumple la exigencia de los arts. 6 y 7, sea democrática o
no. -/
theorem la_asociacion_comun_no_incumple (democratica : Bool) :
    CumpleLaDemocraciaInterna ⟨.asociacionComun, true, true, democratica⟩ := by
  cases democratica <;> decide

/-! ## Artículo 8. Las Fuerzas Armadas -/

/-- [CE 8.1] Cuerpos a los que se refiere la enumeración de las Fuerzas Armadas. La Guardia Civil
se incluye para poder comprobar que la enumeración de la Constitución es cerrada. -/
inductive Cuerpo where
  | ejercitoDeTierra
  | armada
  | ejercitoDelAire
  | guardiaCivil
  deriving Repr, DecidableEq

/-- [CE 8.1] Las Fuerzas Armadas están constituidas por el Ejército de Tierra, la Armada y el
Ejército del Aire. -/
def EsFuerzaArmada : Cuerpo → Prop
  | .ejercitoDeTierra => True
  | .armada => True
  | .ejercitoDelAire => True
  | .guardiaCivil => False

instance : DecidablePred EsFuerzaArmada := fun c => by
  cases c <;> simp only [EsFuerzaArmada] <;> infer_instance

example : EsFuerzaArmada .ejercitoDeTierra := by decide
example : EsFuerzaArmada .armada := by decide
example : EsFuerzaArmada .ejercitoDelAire := by decide
example : ¬ EsFuerzaArmada .guardiaCivil := by decide

/-- Las Fuerzas Armadas son exactamente los tres Ejércitos que enumera el art. 8.1. -/
theorem las_fuerzas_armadas_son_tres (c : Cuerpo) : EsFuerzaArmada c ↔ c ≠ .guardiaCivil := by
  cases c <;> simp [EsFuerzaArmada]

/-- [CE 8.1] Tareas que el art. 8.1 asigna o no a las Fuerzas Armadas. -/
inductive Tarea where
  | garantizarLaSoberania
  | garantizarLaIndependencia
  | defenderLaIntegridadTerritorial
  | defenderElOrdenamientoConstitucional
  /-- Declarar la guerra no es misión de las Fuerzas Armadas: corresponde al Rey con autorización
  previa de las Cortes Generales (art. 63.3). -/
  | declararLaGuerra

/-- [CE 8.1] Misión de las Fuerzas Armadas: garantizar la soberanía e independencia de España,
defender su integridad territorial y el ordenamiento constitucional. -/
def EsMisionDeLasFuerzasArmadas : Tarea → Prop
  | .declararLaGuerra => False
  | _ => True

instance : DecidablePred EsMisionDeLasFuerzasArmadas := fun t => by
  cases t <;> simp only [EsMisionDeLasFuerzasArmadas] <;> infer_instance

example : EsMisionDeLasFuerzasArmadas .garantizarLaSoberania := by decide
example : EsMisionDeLasFuerzasArmadas .defenderElOrdenamientoConstitucional := by decide
example : ¬ EsMisionDeLasFuerzasArmadas .declararLaGuerra := by decide

/-- Declarar la guerra no entra en la misión del art. 8.1: es acto del Rey con autorización previa
de las Cortes Generales (art. 63.3). -/
theorem declarar_la_guerra_no_es_mision : ¬ EsMisionDeLasFuerzasArmadas .declararLaGuerra := by
  decide

/-- [CE 8.2] Una ley orgánica regulará las bases de la organización militar conforme a los
principios de la Constitución. -/
def normaDeLaOrganizacionMilitar : TipoNorma := .leyOrganica

theorem las_bases_militares_son_ley_organica :
    normaDeLaOrganizacionMilitar = .leyOrganica := rfl

theorem las_bases_militares_no_van_por_reglamento :
    normaDeLaOrganizacionMilitar ≠ .reglamento := by decide

theorem las_bases_militares_no_van_por_ley_ordinaria :
    normaDeLaOrganizacionMilitar ≠ .leyOrdinaria := by decide

/-! ## Artículo 9. Sujeción al ordenamiento y garantías -/

/-- [CE 9.1] Sujetos a los que vincula la Constitución y el resto del ordenamiento jurídico. -/
inductive Sujeto where
  | ciudadano
  | poderPublico
  deriving Repr, DecidableEq

/-! [CE 9.1] «Los ciudadanos y los poderes públicos están sujetos a la Constitución y al resto del
ordenamiento jurídico» no tiene, como predicado, nada que comprobar: los sujetos son los dos que el
precepto nombra y la respuesta sería trivial. Lo que sí tiene consecuencia jurídica es el principio
de legalidad del [CE 9.3], que se formaliza en `ActoConforme`. -/

/-- Un acto de un poder público, con la norma que lo habilita. -/
structure ActoPublico where
  sujeto : Sujeto
  /-- Norma que habilita el acto; `none` si se pretende actuar sin cobertura normativa. -/
  habilitacion : Option TipoNorma
  deriving Repr, DecidableEq

/-- [CE 9.1] [CE 9.3] Principio de legalidad: el acto de un poder público necesita una norma que lo
habilite; sin ella no hay acto conforme al ordenamiento, porque el poder público no puede actuar
donde la ley no le ha dado cobertura.
Interpretación: la sujeción del art. 9.1 alcanza también al ciudadano, pero no se traduce en una
habilitación previa para cada acto suyo —le vale lo no prohibido—, así que el modelo exige la
habilitación a los actos de los poderes públicos y no a los del ciudadano.
Caso: el Ayuntamiento cierra un local sin ninguna norma que le dé competencia (no conforme) y el
dueño del local abre un domingo sin que ninguna norma se lo autorice expresamente (conforme).
Fuente: Sinopsis del art. 9 (https://constitucion.congreso.es/detalle-articulo?numero=9), que cita
la STC 101/1983: el ciudadano tiene un deber general negativo de abstenerse de lo que la Constitución
prohíbe y los titulares de los poderes públicos, además, un deber general positivo de realizar sus
funciones. -/
def ActoConforme (a : ActoPublico) : Prop :=
  a.sujeto = .poderPublico → a.habilitacion.isSome = true

instance (a : ActoPublico) : Decidable (ActoConforme a) :=
  inferInstanceAs (Decidable (_ → _))

example : ActoConforme (⟨.poderPublico, some .leyOrganica⟩ : ActoPublico) := by decide
example : ActoConforme (⟨.poderPublico, some .reglamento⟩ : ActoPublico) := by decide
example : ¬ ActoConforme (⟨.poderPublico, none⟩ : ActoPublico) := by decide
/-- El ciudadano no necesita habilitación para cada acto: le vale lo no prohibido. -/
example : ActoConforme (⟨.ciudadano, none⟩ : ActoPublico) := by decide

/-- Ningún acto de un poder público está conforme con el ordenamiento si no hay norma que lo habilite
([CE 9.3]); al ciudadano no se le exige habilitación previa. -/
theorem ningun_acto_del_poder_publico_sin_norma :
    (∀ (a : ActoPublico), a.sujeto = .poderPublico → a.habilitacion = none → ¬ ActoConforme a) ∧
      ActoConforme (⟨.ciudadano, none⟩ : ActoPublico) := by
  refine ⟨?_, by decide⟩
  intro a h1 h2 h3
  unfold ActoConforme at h3
  rw [h1] at h3
  simp [h2] at h3

/-- [CE 9.3] Garantías que la Constitución asegura. -/
inductive Garantia where
  | legalidad
  | jerarquiaNormativa
  | publicidadDeLasNormas
  | irretroactividadDeSancionesNoFavorables
  | seguridadJuridica
  | responsabilidad
  | interdiccionDeLaArbitrariedad
  deriving Repr, DecidableEq

/-- [CE 9.3] Las garantías del apartado, en el orden en que las enumera el texto. -/
def garantias : List Garantia :=
  [.legalidad, .jerarquiaNormativa, .publicidadDeLasNormas,
   .irretroactividadDeSancionesNoFavorables, .seguridadJuridica, .responsabilidad,
   .interdiccionDeLaArbitrariedad]

/-- La enumeración del art. 9.3 tiene las siete garantías que el texto nombra: la lista no añade ni
omite ninguna. -/
theorem hay_siete_garantias : garantias.length = 7 := by decide

/-- Una disposición, para el juicio de retroactividad del art. 9.3. -/
structure Disposicion where
  /-- ¿Se aplica a hechos anteriores? -/
  retroactiva : Bool
  /-- ¿Es sancionadora? -/
  sancionadora : Bool
  /-- ¿Es favorable al sancionado? -/
  favorable : Bool
  /-- ¿Restringe derechos individuales? Se leen como los derechos fundamentales y libertades públicas
  de la Sección 1.ª del Capítulo II del Título I, que es el ámbito al que la Sinopsis del art. 9
  acota la expresión; un derecho del resto del Título no la activa. -/
  restrictivaDeDerechos : Bool
  deriving Repr, DecidableEq

/-- [CE 9.3] La Constitución garantiza la irretroactividad de las disposiciones sancionadoras no
favorables o restrictivas de derechos individuales; la prohibición no alcanza a las demás. -/
def RetroactividadProhibida (d : Disposicion) : Prop :=
  d.retroactiva = true ∧
    ((d.sancionadora = true ∧ d.favorable = false) ∨ d.restrictivaDeDerechos = true)

instance (d : Disposicion) : Decidable (RetroactividadProhibida d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : RetroactividadProhibida ⟨true, true, false, false⟩ := by decide
example : RetroactividadProhibida ⟨true, false, false, true⟩ := by decide
example : ¬ RetroactividadProhibida ⟨false, true, false, false⟩ := by decide
example : ¬ RetroactividadProhibida ⟨true, true, true, false⟩ := by decide
example : ¬ RetroactividadProhibida ⟨true, false, false, false⟩ := by decide

/-- Una sanción favorable no cae en la prohibición aunque sea retroactiva: el art. 9.3 solo veta
las sancionadoras *no favorables*. -/
theorem una_sancion_favorable_puede_ser_retroactiva :
    ¬ RetroactividadProhibida ⟨true, true, true, false⟩ := by decide

/-- Una disposición que no es sancionadora ni restringe derechos individuales no cae en la
prohibición, aunque sea retroactiva. -/
theorem la_irretroactividad_no_es_general :
    ¬ RetroactividadProhibida ⟨true, false, false, false⟩ := by decide

/-- Una disposición restrictiva de derechos individuales está prohibida si es retroactiva, aunque
sea favorable y no sancionadora. -/
theorem la_restriccion_retroactiva_esta_prohibida :
    RetroactividadProhibida ⟨true, false, true, true⟩ := by decide

/-- Lo que el art. 9.3 prohíbe es la retroactividad *cualificada*: toda disposición prohibida es
retroactiva, y no al revés. -/
theorem prohibida_implica_retroactiva (d : Disposicion) (h : RetroactividadProhibida d) :
    d.retroactiva = true := h.1

/-! ## Propuestas para el núcleo

Ninguna de las propuestas de este título se ha atendido todavía: lo que pide (`Titular`,
`FormaPolitica`, `Lengua`, `Asociacion`, `Cuerpo`, `Garantia`) no lo usa hoy ningún otro módulo, así
que subirlo al núcleo no eliminaría ninguna duplicación. Siguen pendientes para cuando el Título VIII
y la legislación de desarrollo necesiten ese vocabulario.

* `Titular`, `EsTitularDeLaSoberania` y `FormaPolitica` (art. 1.2 y 1.3) los usará el Título II
  (arts. 56 y 61) para decir que el Rey es Jefe del Estado pero no soberano y para situar el
  juramento.
* `Lengua`, `EsOficialEn` y `Estatutos` (art. 3) hacen falta en el Título VIII (arts. 148 y 150) y
  en los Estatutos de Autonomía: el vocabulario de oficialidad lingüística debería vivir en
  `Nucleo/`.
* `Asociacion` y `DatosAsociacion` (arts. 6 y 7) son el mismo régimen y los usará el Título I
  (arts. 22 y 28); conviene unificarlos en `Nucleo/` junto con la exigencia de democracia interna.
* `Cuerpo` y `EsFuerzaArmada` (art. 8.1) los necesitan los arts. 62.h, 63.3 y 116: la lista de
  los tres Ejércitos debería estar en `Nucleo/Organos.lean`.
* `Garantia`, `ActoPublico` y `RetroactividadProhibida` (art. 9) sirven a los arts. 25, 53, 81 y
  86: el principio de legalidad y la irretroactividad cualificada son vocabulario común.
-/
end LeyEspanola.CE.TituloPreliminar
