/-
  GENERADO por `scripts/remisiones.py lean` a partir de `fuentes/remisiones/CE.tsv` (registro
  revisado). No editar a mano: se corrige el TSV y se regenera.
-/
import LeyEspanola.CE.Estructura

/-!
# Remisiones de la Constitución a normas externas

Mapa tipado de las normas de desarrollo que cuelgan de cada apartado: ley orgánica, ley,
Reglamentos de las Cámaras, Estatutos de Autonomía, tratados... Cada entrada lleva el apartado
citado, el tipo de norma, el fragmento del texto que remite y, si está en `fuentes/es/`, la
norma que hoy la desarrolla (identificador BOE).

Las listas son datos comprobables con `decide`: qué apartados remiten a ley orgánica, qué normas
vigentes desarrollan cada artículo, etc.
-/

namespace LeyEspanola.CE.Remisiones

open LeyEspanola.CE

-- La lista del registro es larga: el `decide` de los teoremas del mapa necesita más recursión.
set_option maxRecDepth 100000

/-- Tipo de norma a la que remite un precepto. -/
inductive Tipo where
  | leyOrganica
  | ley
  | leyDeBases
  | leyMarco
  | leyArmonizacion
  | leyPresupuestos
  | reglamentoCamaras
  | estatutoAutonomia
  | tratado
  | reglamentoEjecutivo
  | normaConcreta
  deriving Repr, DecidableEq

/-- Lugar citable: un artículo o una disposición (DA1, DT4, DD, DF). -/
inductive Lugar where
  | articulo (n : Articulo)
  | disposicion (clave : String)
  deriving Repr, DecidableEq

/-- Apartado citable. -/
structure Cita where
  lugar : Lugar
  apartado : Option Nat
  deriving Repr, DecidableEq

/-- Una remisión del texto constitucional a una norma externa. -/
structure Remision where
  precepto : Cita
  tipo : Tipo
  /-- Palabras del texto que contienen la remisión. -/
  fragmento : String
  /-- Identificador BOE de la norma que hoy la desarrolla, si está en `fuentes/es/`. -/
  vigente : Option String
  deriving Repr

/-- Todas las remisiones del registro revisado, en el orden del texto. -/
def todas : List Remision := [
  -- [CE 3.2]
  { precepto := ⟨.articulo 3, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "serán también oficiales en las respectivas Comunidades Autónomas de acuerdo con sus Estatutos",
    vigente := none },
  -- [CE 4.2]
  { precepto := ⟨.articulo 4, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "Los Estatutos podrán reconocer banderas y enseñas propias de las Comunidades Autónomas",
    vigente := none },
  -- [CE 8.2]
  { precepto := ⟨.articulo 8, some 2⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará las bases de la organización militar",
    vigente := some "BOE-A-2005-18933" },
  -- [CE 11.1]
  { precepto := ⟨.articulo 11, some 1⟩, tipo := .ley,
    fragmento := "se adquiere, se conserva y se pierde de acuerdo con lo establecido por la ley",
    vigente := none },
  -- [CE 11.3]
  { precepto := ⟨.articulo 11, some 3⟩, tipo := .tratado,
    fragmento := "podrá concertar tratados de doble nacionalidad con los países iberoamericanos",
    vigente := none },
  -- [CE 13.1]
  { precepto := ⟨.articulo 13, some 1⟩, tipo := .tratado,
    fragmento := "en los términos que establezcan los tratados y la ley",
    vigente := none },
  -- [CE 13.1]
  { precepto := ⟨.articulo 13, some 1⟩, tipo := .ley,
    fragmento := "en los términos que establezcan los tratados y la ley",
    vigente := none },
  -- [CE 13.2]
  { precepto := ⟨.articulo 13, some 2⟩, tipo := .tratado,
    fragmento := "pueda establecerse por tratado o ley para el derecho de sufragio activo y pasivo",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 13.2]
  { precepto := ⟨.articulo 13, some 2⟩, tipo := .ley,
    fragmento := "pueda establecerse por tratado o ley para el derecho de sufragio activo y pasivo",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 13.3]
  { precepto := ⟨.articulo 13, some 3⟩, tipo := .tratado,
    fragmento := "La extradición sólo se concederá en cumplimiento de un tratado o de la ley",
    vigente := none },
  -- [CE 13.3]
  { precepto := ⟨.articulo 13, some 3⟩, tipo := .ley,
    fragmento := "La extradición sólo se concederá en cumplimiento de un tratado o de la ley",
    vigente := none },
  -- [CE 13.4]
  { precepto := ⟨.articulo 13, some 4⟩, tipo := .ley,
    fragmento := "La ley establecerá los términos en que los ciudadanos de otros países y los apátridas",
    vigente := none },
  -- [CE 15]
  { precepto := ⟨.articulo 15, none⟩, tipo := .ley,
    fragmento := "salvo lo que puedan disponer las leyes penales militares para tiempos de guerra",
    vigente := none },
  -- [CE 17.1]
  { precepto := ⟨.articulo 17, some 1⟩, tipo := .ley,
    fragmento := "en los casos y en la forma previstos en la ley",
    vigente := none },
  -- [CE 17.3]
  { precepto := ⟨.articulo 17, some 3⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := none },
  -- [CE 17.4]
  { precepto := ⟨.articulo 17, some 4⟩, tipo := .ley,
    fragmento := "La ley regulará un procedimiento de «habeas corpus»",
    vigente := none },
  -- [CE 17.4]
  { precepto := ⟨.articulo 17, some 4⟩, tipo := .ley,
    fragmento := "por ley se determinará el plazo máximo de duración de la prisión provisional",
    vigente := none },
  -- [CE 18.4]
  { precepto := ⟨.articulo 18, some 4⟩, tipo := .ley,
    fragmento := "La ley limitará el uso de la informática",
    vigente := none },
  -- [CE 19]
  { precepto := ⟨.articulo 19, none⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := none },
  -- [CE 20.1]
  { precepto := ⟨.articulo 20, some 1⟩, tipo := .ley,
    fragmento := "La ley regulará el derecho a la cláusula de conciencia y al secreto profesional",
    vigente := none },
  -- [CE 20.3]
  { precepto := ⟨.articulo 20, some 3⟩, tipo := .ley,
    fragmento := "La ley regulará la organización y el control parlamentario de los medios de comunicación social",
    vigente := none },
  -- [CE 20.4]
  { precepto := ⟨.articulo 20, some 4⟩, tipo := .ley,
    fragmento := "en los preceptos de las leyes que lo desarrollen",
    vigente := none },
  -- [CE 23.2]
  { precepto := ⟨.articulo 23, some 2⟩, tipo := .ley,
    fragmento := "con los requisitos que señalen las leyes",
    vigente := none },
  -- [CE 24.2]
  { precepto := ⟨.articulo 24, some 2⟩, tipo := .ley,
    fragmento := "Juez ordinario predeterminado por la ley",
    vigente := none },
  -- [CE 24.2]
  { precepto := ⟨.articulo 24, some 2⟩, tipo := .ley,
    fragmento := "La ley regulará los casos en que, por razón de parentesco o de secreto profesional",
    vigente := none },
  -- [CE 25.2]
  { precepto := ⟨.articulo 25, some 2⟩, tipo := .ley,
    fragmento := "la ley penitenciaria",
    vigente := none },
  -- [CE 27.7]
  { precepto := ⟨.articulo 27, some 7⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := none },
  -- [CE 27.9]
  { precepto := ⟨.articulo 27, some 9⟩, tipo := .ley,
    fragmento := "que reúnan los requisitos que la ley establezca",
    vigente := none },
  -- [CE 27.10]
  { precepto := ⟨.articulo 27, some 10⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := none },
  -- [CE 28.1]
  { precepto := ⟨.articulo 28, some 1⟩, tipo := .ley,
    fragmento := "La ley podrá limitar o exceptuar el ejercicio de este derecho",
    vigente := none },
  -- [CE 28.1]
  { precepto := ⟨.articulo 28, some 1⟩, tipo := .ley,
    fragmento := "regulará las peculiaridades de su ejercicio para los funcionarios públicos",
    vigente := none },
  -- [CE 28.2]
  { precepto := ⟨.articulo 28, some 2⟩, tipo := .ley,
    fragmento := "La ley que regule el ejercicio de este derecho establecerá las garantías precisas",
    vigente := none },
  -- [CE 29.1]
  { precepto := ⟨.articulo 29, some 1⟩, tipo := .ley,
    fragmento := "en la forma y con los efectos que determine la ley",
    vigente := none },
  -- [CE 29.2]
  { precepto := ⟨.articulo 29, some 2⟩, tipo := .ley,
    fragmento := "con arreglo a lo dispuesto en su legislación específica",
    vigente := none },
  -- [CE 30.2]
  { precepto := ⟨.articulo 30, some 2⟩, tipo := .ley,
    fragmento := "La ley fijará las obligaciones militares de los españoles",
    vigente := none },
  -- [CE 30.4]
  { precepto := ⟨.articulo 30, some 4⟩, tipo := .ley,
    fragmento := "Mediante ley podrán regularse los deberes de los ciudadanos",
    vigente := none },
  -- [CE 31.3]
  { precepto := ⟨.articulo 31, some 3⟩, tipo := .ley,
    fragmento := "con arreglo a la ley",
    vigente := none },
  -- [CE 32.2]
  { precepto := ⟨.articulo 32, some 2⟩, tipo := .ley,
    fragmento := "La ley regulará las formas de matrimonio, la edad y capacidad para contraerlo",
    vigente := none },
  -- [CE 33.2]
  { precepto := ⟨.articulo 33, some 2⟩, tipo := .ley,
    fragmento := "delimitará su contenido, de acuerdo con las leyes",
    vigente := none },
  -- [CE 33.3]
  { precepto := ⟨.articulo 33, some 3⟩, tipo := .ley,
    fragmento := "de conformidad con lo dispuesto por las leyes",
    vigente := none },
  -- [CE 34.1]
  { precepto := ⟨.articulo 34, some 1⟩, tipo := .ley,
    fragmento := "con arreglo a la ley",
    vigente := none },
  -- [CE 35.2]
  { precepto := ⟨.articulo 35, some 2⟩, tipo := .ley,
    fragmento := "La ley regulará un estatuto de los trabajadores",
    vigente := none },
  -- [CE 36]
  { precepto := ⟨.articulo 36, none⟩, tipo := .ley,
    fragmento := "La ley regulará las peculiaridades propias del régimen jurídico de los Colegios Profesionales",
    vigente := none },
  -- [CE 37.1]
  { precepto := ⟨.articulo 37, some 1⟩, tipo := .ley,
    fragmento := "La ley garantizará el derecho a la negociación colectiva laboral",
    vigente := none },
  -- [CE 37.2]
  { precepto := ⟨.articulo 37, some 2⟩, tipo := .ley,
    fragmento := "La ley que regule el ejercicio de este derecho",
    vigente := none },
  -- [CE 39.2]
  { precepto := ⟨.articulo 39, some 2⟩, tipo := .ley,
    fragmento := "La ley posibilitará la investigación de la paternidad",
    vigente := none },
  -- [CE 39.4]
  { precepto := ⟨.articulo 39, some 4⟩, tipo := .tratado,
    fragmento := "la protección prevista en los acuerdos internacionales que velan por sus derechos",
    vigente := none },
  -- [CE 43.2]
  { precepto := ⟨.articulo 43, some 2⟩, tipo := .ley,
    fragmento := "La ley establecerá los derechos y deberes de todos al respecto",
    vigente := none },
  -- [CE 45.3]
  { precepto := ⟨.articulo 45, some 3⟩, tipo := .ley,
    fragmento := "en los términos que la ley fije se establecerán sanciones penales o, en su caso, administrativas",
    vigente := none },
  -- [CE 46]
  { precepto := ⟨.articulo 46, none⟩, tipo := .ley,
    fragmento := "La ley penal sancionará los atentados contra este patrimonio",
    vigente := none },
  -- [CE 47]
  { precepto := ⟨.articulo 47, none⟩, tipo := .ley,
    fragmento := "establecerán las normas pertinentes para hacer efectivo este derecho",
    vigente := none },
  -- [CE 49.1]
  { precepto := ⟨.articulo 49, some 1⟩, tipo := .ley,
    fragmento := "Se regulará por ley la protección especial que sea necesaria",
    vigente := none },
  -- [CE 49.2]
  { precepto := ⟨.articulo 49, some 2⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := none },
  -- [CE 51.2]
  { precepto := ⟨.articulo 51, some 2⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := none },
  -- [CE 51.3]
  { precepto := ⟨.articulo 51, some 3⟩, tipo := .ley,
    fragmento := "la ley regulará el comercio interior y el régimen de autorización de productos comerciales",
    vigente := none },
  -- [CE 52]
  { precepto := ⟨.articulo 52, none⟩, tipo := .ley,
    fragmento := "La ley regulará las organizaciones profesionales",
    vigente := none },
  -- [CE 53.1]
  { precepto := ⟨.articulo 53, some 1⟩, tipo := .ley,
    fragmento := "Sólo por ley, que en todo caso deberá respetar su contenido esencial, podrá regularse el ejercicio",
    vigente := none },
  -- [CE 53.3]
  { precepto := ⟨.articulo 53, some 3⟩, tipo := .ley,
    fragmento := "de acuerdo con lo que dispongan las leyes que los desarrollen",
    vigente := none },
  -- [CE 54]
  { precepto := ⟨.articulo 54, none⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará la institución del Defensor del Pueblo",
    vigente := some "BOE-A-1981-10325" },
  -- [CE 55.2]
  { precepto := ⟨.articulo 55, some 2⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica podrá determinar la forma y los casos",
    vigente := none },
  -- [CE 56.1]
  { precepto := ⟨.articulo 56, some 1⟩, tipo := .ley,
    fragmento := "ejerce las funciones que le atribuyen expresamente la Constitución y las leyes",
    vigente := none },
  -- [CE 57.5]
  { precepto := ⟨.articulo 57, some 5⟩, tipo := .leyOrganica,
    fragmento := "se resolverán por una ley orgánica",
    vigente := none },
  -- [CE 62]
  { precepto := ⟨.articulo 62, none⟩, tipo := .ley,
    fragmento := "conceder honores y distinciones con arreglo a las leyes",
    vigente := none },
  -- [CE 62]
  { precepto := ⟨.articulo 62, none⟩, tipo := .ley,
    fragmento := "Ejercer el derecho de gracia con arreglo a la ley",
    vigente := none },
  -- [CE 63.2]
  { precepto := ⟨.articulo 63, some 2⟩, tipo := .ley,
    fragmento := "de conformidad con la Constitución y las leyes",
    vigente := none },
  -- [CE 65.1]
  { precepto := ⟨.articulo 65, some 1⟩, tipo := .leyPresupuestos,
    fragmento := "El Rey recibe de los Presupuestos del Estado una cantidad global",
    vigente := none },
  -- [CE 68.1]
  { precepto := ⟨.articulo 68, some 1⟩, tipo := .ley,
    fragmento := "en los términos que establezca la ley",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 68.2]
  { precepto := ⟨.articulo 68, some 2⟩, tipo := .ley,
    fragmento := "La ley distribuirá el número total de Diputados",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 68.5]
  { precepto := ⟨.articulo 68, some 5⟩, tipo := .ley,
    fragmento := "La ley reconocerá y el Estado facilitará el ejercicio del derecho de sufragio",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 69.2]
  { precepto := ⟨.articulo 69, some 2⟩, tipo := .leyOrganica,
    fragmento := "en los términos que señale una ley orgánica",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 69.5]
  { precepto := ⟨.articulo 69, some 5⟩, tipo := .estatutoAutonomia,
    fragmento := "de acuerdo con lo que establezcan los Estatutos",
    vigente := none },
  -- [CE 70.1]
  { precepto := ⟨.articulo 70, some 1⟩, tipo := .ley,
    fragmento := "La ley electoral determinará las causas de inelegibilidad e incompatibilidad",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 70.1]
  { precepto := ⟨.articulo 70, some 1⟩, tipo := .ley,
    fragmento := "altos cargos de la Administración del Estado que determine la ley",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 70.2]
  { precepto := ⟨.articulo 70, some 2⟩, tipo := .ley,
    fragmento := "en los términos que establezca la ley electoral",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 72.1]
  { precepto := ⟨.articulo 72, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "Las Cámaras establecen sus propios Reglamentos",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 72.1]
  { precepto := ⟨.articulo 72, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "Las Cámaras establecen sus propios Reglamentos",
    vigente := some "BOE-A-1994-10830" },
  -- [CE 72.2]
  { precepto := ⟨.articulo 72, some 2⟩, tipo := .reglamentoCamaras,
    fragmento := "se regirán por un Reglamento de las Cortes Generales",
    vigente := none },
  -- [CE 76.2]
  { precepto := ⟨.articulo 76, some 2⟩, tipo := .ley,
    fragmento := "La ley regulará las sanciones que puedan imponerse por incumplimiento",
    vigente := none },
  -- [CE 79.1]
  { precepto := ⟨.articulo 79, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "reunidas reglamentariamente",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 79.1]
  { precepto := ⟨.articulo 79, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "reunidas reglamentariamente",
    vigente := some "BOE-A-1994-10830" },
  -- [CE 79.2]
  { precepto := ⟨.articulo 79, some 2⟩, tipo := .leyOrganica,
    fragmento := "mayorías especiales que establezcan la Constitución o las leyes orgánicas",
    vigente := none },
  -- [CE 79.2]
  { precepto := ⟨.articulo 79, some 2⟩, tipo := .reglamentoCamaras,
    fragmento := "las que para elección de personas establezcan los Reglamentos de las Cámaras",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 79.2]
  { precepto := ⟨.articulo 79, some 2⟩, tipo := .reglamentoCamaras,
    fragmento := "las que para elección de personas establezcan los Reglamentos de las Cámaras",
    vigente := some "BOE-A-1994-10830" },
  -- [CE 80]
  { precepto := ⟨.articulo 80, none⟩, tipo := .reglamentoCamaras,
    fragmento := "adoptado por mayoría absoluta o con arreglo al Reglamento",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 80]
  { precepto := ⟨.articulo 80, none⟩, tipo := .reglamentoCamaras,
    fragmento := "adoptado por mayoría absoluta o con arreglo al Reglamento",
    vigente := some "BOE-A-1994-10830" },
  -- [CE 81.1]
  { precepto := ⟨.articulo 81, some 1⟩, tipo := .leyOrganica,
    fragmento := "Son leyes orgánicas las relativas al desarrollo de los derechos fundamentales",
    vigente := none },
  -- [CE 82.2]
  { precepto := ⟨.articulo 82, some 2⟩, tipo := .leyDeBases,
    fragmento := "deberá otorgarse mediante una ley de bases cuando su objeto sea la formación de textos articulados",
    vigente := none },
  -- [CE 82.2]
  { precepto := ⟨.articulo 82, some 2⟩, tipo := .ley,
    fragmento := "por una ley ordinaria cuando se trate de refundir varios textos legales en uno solo",
    vigente := none },
  -- [CE 82.4]
  { precepto := ⟨.articulo 82, some 4⟩, tipo := .leyDeBases,
    fragmento := "Las leyes de bases delimitarán con precisión el objeto y alcance de la delegación legislativa",
    vigente := none },
  -- [CE 82.5]
  { precepto := ⟨.articulo 82, some 5⟩, tipo := .ley,
    fragmento := "La autorización para refundir textos legales determinará el ámbito normativo",
    vigente := none },
  -- [CE 82.6]
  { precepto := ⟨.articulo 82, some 6⟩, tipo := .ley,
    fragmento := "las leyes de delegación podrán establecer en cada caso fórmulas adicionales de control",
    vigente := none },
  -- [CE 86.2]
  { precepto := ⟨.articulo 86, some 2⟩, tipo := .reglamentoCamaras,
    fragmento := "el Reglamento establecerá un procedimiento especial y sumario",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 87.1]
  { precepto := ⟨.articulo 87, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "de acuerdo con la Constitución y los Reglamentos de las Cámaras",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 87.1]
  { precepto := ⟨.articulo 87, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "de acuerdo con la Constitución y los Reglamentos de las Cámaras",
    vigente := some "BOE-A-1994-10830" },
  -- [CE 87.3]
  { precepto := ⟨.articulo 87, some 3⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará las formas de ejercicio y requisitos de la iniciativa popular",
    vigente := none },
  -- [CE 89.1]
  { precepto := ⟨.articulo 89, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "se regulará por los Reglamentos de las Cámaras",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 89.1]
  { precepto := ⟨.articulo 89, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "se regulará por los Reglamentos de las Cámaras",
    vigente := some "BOE-A-1994-10830" },
  -- [CE 92.3]
  { precepto := ⟨.articulo 92, some 3⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará las condiciones y el procedimiento de las distintas modalidades de referéndum",
    vigente := none },
  -- [CE 93]
  { precepto := ⟨.articulo 93, none⟩, tipo := .leyOrganica,
    fragmento := "Mediante ley orgánica se podrá autorizar la celebración de tratados",
    vigente := none },
  -- [CE 96.1]
  { precepto := ⟨.articulo 96, some 1⟩, tipo := .tratado,
    fragmento := "en la forma prevista en los propios tratados",
    vigente := none },
  -- [CE 97]
  { precepto := ⟨.articulo 97, none⟩, tipo := .ley,
    fragmento := "de acuerdo con la Constitución y las leyes",
    vigente := some "BOE-A-1997-25336" },
  -- [CE 97]
  { precepto := ⟨.articulo 97, none⟩, tipo := .reglamentoEjecutivo,
    fragmento := "Ejerce la función ejecutiva y la potestad reglamentaria",
    vigente := some "BOE-A-1997-25336" },
  -- [CE 98.1]
  { precepto := ⟨.articulo 98, some 1⟩, tipo := .ley,
    fragmento := "y de los demás miembros que establezca la ley",
    vigente := some "BOE-A-1997-25336" },
  -- [CE 98.4]
  { precepto := ⟨.articulo 98, some 4⟩, tipo := .ley,
    fragmento := "La ley regulará el estatuto e incompatibilidades de los miembros del Gobierno",
    vigente := some "BOE-A-1997-25336" },
  -- [CE 103.2]
  { precepto := ⟨.articulo 103, some 2⟩, tipo := .ley,
    fragmento := "son creados, regidos y coordinados de acuerdo con la ley",
    vigente := none },
  -- [CE 103.3]
  { precepto := ⟨.articulo 103, some 3⟩, tipo := .ley,
    fragmento := "La ley regulará el estatuto de los funcionarios públicos",
    vigente := none },
  -- [CE 104.2]
  { precepto := ⟨.articulo 104, some 2⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica determinará las funciones, principios básicos de actuación y estatutos",
    vigente := none },
  -- [CE 105]
  { precepto := ⟨.articulo 105, none⟩, tipo := .ley,
    fragmento := "La ley regulará: a) La audiencia de los ciudadanos",
    vigente := none },
  -- [CE 106.2]
  { precepto := ⟨.articulo 106, some 2⟩, tipo := .ley,
    fragmento := "en los términos establecidos por la ley, tendrán derecho a ser indemnizados",
    vigente := none },
  -- [CE 107]
  { precepto := ⟨.articulo 107, none⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará su composición y competencia",
    vigente := none },
  -- [CE 111.1]
  { precepto := ⟨.articulo 111, some 1⟩, tipo := .reglamentoCamaras,
    fragmento := "los Reglamentos establecerán un tiempo mínimo semanal",
    vigente := some "BOE-A-1982-5196" },
  -- [CE 116.1]
  { precepto := ⟨.articulo 116, some 1⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará los estados de alarma, de excepción y de sitio",
    vigente := some "BOE-A-1981-12774" },
  -- [CE 117.2]
  { precepto := ⟨.articulo 117, some 2⟩, tipo := .ley,
    fragmento := "por alguna de las causas y con las garantías previstas en la ley",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 117.3]
  { precepto := ⟨.articulo 117, some 3⟩, tipo := .ley,
    fragmento := "determinados por las leyes, según las normas de competencia y procedimiento",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 117.4]
  { precepto := ⟨.articulo 117, some 4⟩, tipo := .ley,
    fragmento := "las que expresamente les sean atribuidas por ley en garantía de cualquier derecho",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 117.5]
  { precepto := ⟨.articulo 117, some 5⟩, tipo := .ley,
    fragmento := "La ley regulará el ejercicio de la jurisdicción militar",
    vigente := none },
  -- [CE 119]
  { precepto := ⟨.articulo 119, none⟩, tipo := .ley,
    fragmento := "La justicia será gratuita cuando así lo disponga la ley",
    vigente := none },
  -- [CE 120.1]
  { precepto := ⟨.articulo 120, some 1⟩, tipo := .ley,
    fragmento := "con las excepciones que prevean las leyes de procedimiento",
    vigente := none },
  -- [CE 121]
  { precepto := ⟨.articulo 121, none⟩, tipo := .ley,
    fragmento := "darán derecho a una indemnización a cargo del Estado, conforme a la ley",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 122.1]
  { precepto := ⟨.articulo 122, some 1⟩, tipo := .leyOrganica,
    fragmento := "La ley orgánica del poder judicial determinará la constitución, funcionamiento y gobierno",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 122.2]
  { precepto := ⟨.articulo 122, some 2⟩, tipo := .leyOrganica,
    fragmento := "La ley orgánica establecerá su estatuto y el régimen de incompatibilidades",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 122.3]
  { precepto := ⟨.articulo 122, some 3⟩, tipo := .leyOrganica,
    fragmento := "en los términos que establezca la ley orgánica",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 123.2]
  { precepto := ⟨.articulo 123, some 2⟩, tipo := .ley,
    fragmento := "en la forma que determine la ley",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 124.3]
  { precepto := ⟨.articulo 124, some 3⟩, tipo := .ley,
    fragmento := "La ley regulará el estatuto orgánico del Ministerio Fiscal",
    vigente := some "BOE-A-1982-837" },
  -- [CE 125]
  { precepto := ⟨.articulo 125, none⟩, tipo := .ley,
    fragmento := "en la forma y con respecto a aquellos procesos penales que la ley determine",
    vigente := none },
  -- [CE 126]
  { precepto := ⟨.articulo 126, none⟩, tipo := .ley,
    fragmento := "en los términos que la ley establezca",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 127.1]
  { precepto := ⟨.articulo 127, some 1⟩, tipo := .ley,
    fragmento := "La ley establecerá el sistema y modalidades de asociación profesional",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 127.2]
  { precepto := ⟨.articulo 127, some 2⟩, tipo := .ley,
    fragmento := "La ley establecerá el régimen de incompatibilidades de los miembros del poder judicial",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 128.2]
  { precepto := ⟨.articulo 128, some 2⟩, tipo := .ley,
    fragmento := "Mediante ley se podrá reservar al sector público recursos o servicios esenciales",
    vigente := none },
  -- [CE 129.1]
  { precepto := ⟨.articulo 129, some 1⟩, tipo := .ley,
    fragmento := "La ley establecerá las formas de participación de los interesados",
    vigente := none },
  -- [CE 129.2]
  { precepto := ⟨.articulo 129, some 2⟩, tipo := .ley,
    fragmento := "mediante una legislación adecuada, las sociedades cooperativas",
    vigente := none },
  -- [CE 131.1]
  { precepto := ⟨.articulo 131, some 1⟩, tipo := .ley,
    fragmento := "El Estado, mediante ley, podrá planificar la actividad económica general",
    vigente := none },
  -- [CE 131.2]
  { precepto := ⟨.articulo 131, some 2⟩, tipo := .ley,
    fragmento := "cuya composición y funciones se desarrollarán por ley",
    vigente := none },
  -- [CE 132.1]
  { precepto := ⟨.articulo 132, some 1⟩, tipo := .ley,
    fragmento := "La ley regulará el régimen jurídico de los bienes de dominio público",
    vigente := none },
  -- [CE 132.2]
  { precepto := ⟨.articulo 132, some 2⟩, tipo := .ley,
    fragmento := "Son bienes de dominio público estatal los que determine la ley",
    vigente := none },
  -- [CE 132.3]
  { precepto := ⟨.articulo 132, some 3⟩, tipo := .ley,
    fragmento := "Por ley se regularán el Patrimonio del Estado y el Patrimonio Nacional",
    vigente := none },
  -- [CE 133.1]
  { precepto := ⟨.articulo 133, some 1⟩, tipo := .ley,
    fragmento := "para establecer los tributos corresponde exclusivamente al Estado, mediante ley",
    vigente := none },
  -- [CE 133.2]
  { precepto := ⟨.articulo 133, some 2⟩, tipo := .ley,
    fragmento := "podrán establecer y exigir tributos, de acuerdo con la Constitución y las leyes",
    vigente := none },
  -- [CE 133.3]
  { precepto := ⟨.articulo 133, some 3⟩, tipo := .ley,
    fragmento := "deberá establecerse en virtud de ley",
    vigente := none },
  -- [CE 133.4]
  { precepto := ⟨.articulo 133, some 4⟩, tipo := .ley,
    fragmento := "sólo podrán contraer obligaciones financieras y realizar gastos de acuerdo con las leyes",
    vigente := none },
  -- [CE 134.7]
  { precepto := ⟨.articulo 134, some 7⟩, tipo := .ley,
    fragmento := "Podrá modificarlos cuando una ley tributaria sustantiva así lo prevea",
    vigente := none },
  -- [CE 135.2]
  { precepto := ⟨.articulo 135, some 2⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica fijará el déficit estructural máximo permitido",
    vigente := none },
  -- [CE 135.3]
  { precepto := ⟨.articulo 135, some 3⟩, tipo := .ley,
    fragmento := "habrán de estar autorizados por ley para emitir deuda pública o contraer crédito",
    vigente := none },
  -- [CE 135.3]
  { precepto := ⟨.articulo 135, some 3⟩, tipo := .tratado,
    fragmento := "valor de referencia establecido en el Tratado de Funcionamiento de la Unión Europea",
    vigente := none },
  -- [CE 135.5]
  { precepto := ⟨.articulo 135, some 5⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica desarrollará los principios a que se refiere este artículo",
    vigente := none },
  -- [CE 135.6]
  { precepto := ⟨.articulo 135, some 6⟩, tipo := .estatutoAutonomia,
    fragmento := "de acuerdo con sus respectivos Estatutos",
    vigente := none },
  -- [CE 136.4]
  { precepto := ⟨.articulo 136, some 4⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará la composición, organización y funciones del Tribunal de Cuentas",
    vigente := none },
  -- [CE 140]
  { precepto := ⟨.articulo 140, none⟩, tipo := .ley,
    fragmento := "en la forma establecida por la ley",
    vigente := some "BOE-A-1985-11672" },
  -- [CE 140]
  { precepto := ⟨.articulo 140, none⟩, tipo := .ley,
    fragmento := "La ley regulará las condiciones en las que proceda el régimen del concejo abierto",
    vigente := none },
  -- [CE 141.1]
  { precepto := ⟨.articulo 141, some 1⟩, tipo := .leyOrganica,
    fragmento := "habrá de ser aprobada por las Cortes Generales mediante ley orgánica",
    vigente := none },
  -- [CE 142]
  { precepto := ⟨.articulo 142, none⟩, tipo := .ley,
    fragmento := "las funciones que la ley atribuye a las Corporaciones respectivas",
    vigente := none },
  -- [CE 143.1]
  { precepto := ⟨.articulo 143, some 1⟩, tipo := .estatutoAutonomia,
    fragmento := "con arreglo a lo previsto en este Título y en los respectivos Estatutos",
    vigente := none },
  -- [CE 144]
  { precepto := ⟨.articulo 144, none⟩, tipo := .leyOrganica,
    fragmento := "Las Cortes Generales, mediante ley orgánica, podrán, por motivos de interés nacional",
    vigente := none },
  -- [CE 145.2]
  { precepto := ⟨.articulo 145, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "Los Estatutos podrán prever los supuestos, requisitos y términos",
    vigente := none },
  -- [CE 147.2]
  { precepto := ⟨.articulo 147, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "Los Estatutos de autonomía deberán contener",
    vigente := none },
  -- [CE 147.3]
  { precepto := ⟨.articulo 147, some 3⟩, tipo := .estatutoAutonomia,
    fragmento := "La reforma de los Estatutos se ajustará al procedimiento establecido en los mismos",
    vigente := none },
  -- [CE 147.3]
  { precepto := ⟨.articulo 147, some 3⟩, tipo := .leyOrganica,
    fragmento := "la aprobación por las Cortes Generales, mediante ley orgánica",
    vigente := none },
  -- [CE 148.1]
  { precepto := ⟨.articulo 148, some 1⟩, tipo := .ley,
    fragmento := "cuya transferencia autorice la legislación sobre Régimen Local",
    vigente := none },
  -- [CE 148.1]
  { precepto := ⟨.articulo 148, some 1⟩, tipo := .leyOrganica,
    fragmento := "en los términos que establezca una ley orgánica",
    vigente := none },
  -- [CE 148.2]
  { precepto := ⟨.articulo 148, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "mediante la reforma de sus Estatutos",
    vigente := none },
  -- [CE 149.1]
  { precepto := ⟨.articulo 149, some 1⟩, tipo := .estatutoAutonomia,
    fragmento := "en la forma que se establezca en los respectivos Estatutos",
    vigente := none },
  -- [CE 149.1]
  { precepto := ⟨.articulo 149, some 1⟩, tipo := .leyOrganica,
    fragmento := "en el marco de lo que disponga una ley orgánica",
    vigente := none },
  -- [CE 150.1]
  { precepto := ⟨.articulo 150, some 1⟩, tipo := .leyMarco,
    fragmento := "en cada ley marco se establecerá la modalidad del control de las Cortes Generales",
    vigente := none },
  -- [CE 150.2]
  { precepto := ⟨.articulo 150, some 2⟩, tipo := .leyOrganica,
    fragmento := "mediante ley orgánica, facultades correspondientes a materia de titularidad estatal",
    vigente := none },
  -- [CE 150.2]
  { precepto := ⟨.articulo 150, some 2⟩, tipo := .ley,
    fragmento := "La ley preverá en cada caso la correspondiente transferencia de medios financieros",
    vigente := none },
  -- [CE 150.3]
  { precepto := ⟨.articulo 150, some 3⟩, tipo := .leyArmonizacion,
    fragmento := "El Estado podrá dictar leyes que establezcan los principios necesarios para armonizar",
    vigente := none },
  -- [CE 151.1]
  { precepto := ⟨.articulo 151, some 1⟩, tipo := .leyOrganica,
    fragmento := "en los términos que establezca una ley orgánica",
    vigente := none },
  -- [CE 151.3]
  { precepto := ⟨.articulo 151, some 3⟩, tipo := .leyOrganica,
    fragmento := "en la forma que establezca la ley orgánica prevista en el apartado 1 de este artículo",
    vigente := none },
  -- [CE 152.1]
  { precepto := ⟨.articulo 152, some 1⟩, tipo := .estatutoAutonomia,
    fragmento := "En los Estatutos de las Comunidades Autónomas podrán establecerse los supuestos y las formas de participación",
    vigente := none },
  -- [CE 152.1]
  { precepto := ⟨.articulo 152, some 1⟩, tipo := .leyOrganica,
    fragmento := "de conformidad con lo previsto en la ley orgánica del poder judicial",
    vigente := some "BOE-A-1985-12666" },
  -- [CE 152.2]
  { precepto := ⟨.articulo 152, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "solamente podrán ser modificados mediante los procedimientos en ellos establecidos",
    vigente := none },
  -- [CE 152.3]
  { precepto := ⟨.articulo 152, some 3⟩, tipo := .estatutoAutonomia,
    fragmento := "los Estatutos podrán establecer circunscripciones territoriales propias",
    vigente := none },
  -- [CE 156.2]
  { precepto := ⟨.articulo 156, some 2⟩, tipo := .ley,
    fragmento := "de acuerdo con las leyes y los Estatutos",
    vigente := none },
  -- [CE 156.2]
  { precepto := ⟨.articulo 156, some 2⟩, tipo := .estatutoAutonomia,
    fragmento := "de acuerdo con las leyes y los Estatutos",
    vigente := none },
  -- [CE 157.1]
  { precepto := ⟨.articulo 157, some 1⟩, tipo := .leyPresupuestos,
    fragmento := "otras asignaciones con cargo a los Presupuestos Generales del Estado",
    vigente := none },
  -- [CE 157.3]
  { precepto := ⟨.articulo 157, some 3⟩, tipo := .leyOrganica,
    fragmento := "Mediante ley orgánica podrá regularse el ejercicio de las competencias financieras",
    vigente := some "BOE-A-1980-21166" },
  -- [CE 158.1]
  { precepto := ⟨.articulo 158, some 1⟩, tipo := .leyPresupuestos,
    fragmento := "En los Presupuestos Generales del Estado podrá establecerse una asignación",
    vigente := none },
  -- [CE 161.1]
  { precepto := ⟨.articulo 161, some 1⟩, tipo := .ley,
    fragmento := "en los casos y formas que la ley establezca",
    vigente := some "BOE-A-1979-23709" },
  -- [CE 161.1]
  { precepto := ⟨.articulo 161, some 1⟩, tipo := .leyOrganica,
    fragmento := "las demás materias que le atribuyan la Constitución o las leyes orgánicas",
    vigente := some "BOE-A-1979-23709" },
  -- [CE 162.2]
  { precepto := ⟨.articulo 162, some 2⟩, tipo := .leyOrganica,
    fragmento := "la ley orgánica determinará las personas y órganos legitimados",
    vigente := some "BOE-A-1979-23709" },
  -- [CE 163]
  { precepto := ⟨.articulo 163, none⟩, tipo := .ley,
    fragmento := "en los supuestos, en la forma y con los efectos que establezca la ley",
    vigente := some "BOE-A-1979-23709" },
  -- [CE 165]
  { precepto := ⟨.articulo 165, none⟩, tipo := .leyOrganica,
    fragmento := "Una ley orgánica regulará el funcionamiento del Tribunal Constitucional",
    vigente := some "BOE-A-1979-23709" },
  -- [CE DA1]
  { precepto := ⟨.disposicion "DA1", none⟩, tipo := .estatutoAutonomia,
    fragmento := "en el marco de la Constitución y de los Estatutos de Autonomía",
    vigente := none },
  -- [CE DA4]
  { precepto := ⟨.disposicion "DA4", none⟩, tipo := .estatutoAutonomia,
    fragmento := "los Estatutos de Autonomía respectivos podrán mantener las existentes",
    vigente := none },
  -- [CE DA4]
  { precepto := ⟨.disposicion "DA4", none⟩, tipo := .leyOrganica,
    fragmento := "de conformidad con lo previsto en la ley orgánica del poder judicial",
    vigente := some "BOE-A-1985-12666" },
  -- [CE DT5]
  { precepto := ⟨.disposicion "DT5", none⟩, tipo := .leyOrganica,
    fragmento := "así lo autorizan las Cortes Generales, mediante una ley orgánica",
    vigente := none },
  -- [CE DT7]
  { precepto := ⟨.disposicion "DT7", none⟩, tipo := .estatutoAutonomia,
    fragmento := "los órganos que establezcan los Estatutos de Autonomía",
    vigente := none },
  -- [CE DT8.3]
  { precepto := ⟨.disposicion "DT8", some 3⟩, tipo := .ley,
    fragmento := "si no se hubiera desarrollado legalmente lo previsto en los artículos 68 y 69",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "Queda derogada la Ley 1/1977, de 4 de enero, para la Reforma Política",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "la de Principios del Movimiento Nacional, de 17 de mayo de 1958",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "el Fuero de los Españoles, de 17 de julio de 1945",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "el del Trabajo, de 9 de marzo de 1938",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "la Ley Constitutiva de las Cortes, de 17 de julio de 1942",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "la Ley de Sucesión en la Jefatura del Estado, de 26 de julio de 1947",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "la Ley Orgánica del Estado, de 10 de enero de 1967",
    vigente := none },
  -- [CE DD.1]
  { precepto := ⟨.disposicion "DD", some 1⟩, tipo := .normaConcreta,
    fragmento := "la de Referéndum Nacional de 22 de octubre de 1945",
    vigente := none },
  -- [CE DD.2]
  { precepto := ⟨.disposicion "DD", some 2⟩, tipo := .normaConcreta,
    fragmento := "se considera definitivamente derogada la Ley de 25 de octubre de 1839",
    vigente := none },
  -- [CE DD.2]
  { precepto := ⟨.disposicion "DD", some 2⟩, tipo := .normaConcreta,
    fragmento := "definitivamente derogada la Ley de 21 de julio de 1876",
    vigente := none }
]

/-- Remisiones de un artículo. -/
def deArticulo (a : Articulo) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .articulo a)

/-- Artículos que remiten a un tipo de norma (sin repetir). -/
def articulosQueRemitenA (t : Tipo) : List Articulo :=
  (todas.filterMap (fun r => match r.precepto.lugar with
    | .articulo a => if r.tipo == t then some a else none
    | _ => none)).eraseDups

/-- ¿Remite el artículo `a` a una norma del tipo `t`? -/
def Remite (a : Articulo) (t : Tipo) : Prop := (deArticulo a).any (·.tipo == t) = true

instance (a : Articulo) (t : Tipo) : Decidable (Remite a t) :=
  inferInstanceAs (Decidable (_ = true))

/-- Normas vigentes (identificador BOE) que desarrollan el artículo `a`. -/
def vigentesDe (a : Articulo) : List String :=
  ((deArticulo a).filterMap (·.vigente)).eraseDups

/-- Título de cada norma vigente del registro. -/
def tituloDeNorma : String → Option String
  | "BOE-A-1979-23709" => some "Ley Orgánica 2/1979, de 3 de octubre, del Tribunal Constitucional"
  | "BOE-A-1980-21166" => some "Ley Orgánica 8/1980, de 22 de septiembre, de Financiación de las Comunidades Autónomas"
  | "BOE-A-1981-10325" => some "Ley Orgánica 3/1981, de 6 de abril, del Defensor del Pueblo"
  | "BOE-A-1981-12774" => some "Ley Orgánica 4/1981, de 1 de junio, de los estados de alarma, excepción y sitio"
  | "BOE-A-1982-5196" => some "Resolución de 24 de febrero de 1982 por la que se ordena la publicación en el «Boletín Oficial del Estado» del nuevo Reglamento del Congreso de los Diputados"
  | "BOE-A-1982-837" => some "Ley 50/1981, de 30 de diciembre, por la que se regula el Estatuto Orgánico del Ministerio Fiscal"
  | "BOE-A-1985-11672" => some "Ley Orgánica 5/1985, de 19 de junio, del Régimen Electoral General"
  | "BOE-A-1985-12666" => some "Ley Orgánica 6/1985, de 1 de julio, del Poder Judicial"
  | "BOE-A-1994-10830" => some "Texto refundido del Reglamento del Senado aprobado por la Mesa del Senado, oída la Junta de Portavoces, en su reunión del día 3 de mayo de 1994"
  | "BOE-A-1997-25336" => some "Ley 50/1997, de 27 de noviembre, del Gobierno"
  | "BOE-A-2005-18933" => some "Ley Orgánica 5/2005, de 17 de noviembre, de la Defensa Nacional"
  | _ => none

/-- El registro tiene 198 remisiones. Si cambia, el TSV se ha tocado: revisa este mapa. -/
theorem total_remisiones : todas.length = 198 := by decide

/-- Artículos que remiten a ley orgánica, en el orden del texto. -/
theorem articulos_leyOrganica : articulosQueRemitenA .leyOrganica = [8, 54, 55, 57, 69, 79, 81, 87, 92, 93, 104, 107, 116, 122, 135, 136, 141, 144, 147, 148, 149, 150, 151, 152, 157, 161, 162, 165] := by decide

/-- Artículos que remiten a los Reglamentos de las Cámaras, en el orden del texto. -/
theorem articulos_reglamentoCamaras : articulosQueRemitenA .reglamentoCamaras = [72, 79, 80, 86, 87, 89, 111] := by decide

/-- Artículos que remiten a los Estatutos de Autonomía, en el orden del texto. -/
theorem articulos_estatutoAutonomia : articulosQueRemitenA .estatutoAutonomia = [3, 4, 69, 135, 143, 145, 147, 148, 149, 152, 156] := by decide

/-- Artículos que remiten a tratados, en el orden del texto. -/
theorem articulos_tratado : articulosQueRemitenA .tratado = [11, 13, 39, 96, 135] := by decide

/-- Toda norma vigente citada en el registro tiene título conocido (está en `fuentes/es/`). -/
theorem vigentes_conocidas : todas.all (fun r => match r.vigente with
    | some v => (tituloDeNorma v).isSome
    | none => true) = true := by decide

end LeyEspanola.CE.Remisiones
