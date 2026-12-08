import LeyEspanola.Nucleo.Organos

/-!
# Tribunal Constitucional: composición y legitimación

Los datos del Tribunal Constitucional que usa más de un lugar de la Constitución: de dónde procede
cada propuesta de miembro y cuántos miembros corresponden a cada procedencia ([CE 159.1]), y quién
está legitimado para interponer el recurso de inconstitucionalidad ([CE 162.1.a]).

Lo usan el Título IX (arts. 159 y 162), el Título III (art. 95.2, que remite a la legitimación del
art. 162.1) y la DT9 (que reparte por procedencias).
-/

namespace LeyEspanola

/-- [CE 159.1] Órganos que proponen miembros del Tribunal Constitucional: el Congreso, el Senado, el
Gobierno y el Consejo General del Poder Judicial. -/
inductive OrigenDeLaPropuesta where
  | congreso
  | senado
  | gobierno
  | consejoGeneralPoderJudicial
  deriving Repr, DecidableEq, BEq

/-- [CE 159.1] Miembros que corresponden a cada origen de la propuesta: cuatro del Congreso, cuatro
del Senado, dos del Gobierno y dos del Consejo General del Poder Judicial. -/
def OrigenDeLaPropuesta.Miembros : OrigenDeLaPropuesta → Nat
  | .congreso => 4
  | .senado => 4
  | .gobierno => 2
  | .consejoGeneralPoderJudicial => 2

namespace OrigenDeLaPropuesta

example : Miembros .congreso = 4 := by decide
example : Miembros .consejoGeneralPoderJudicial = 2 := by decide

end OrigenDeLaPropuesta

/-- Reparto de los doce miembros del Tribunal Constitucional. -/
structure Reparto where
  congreso : Nat
  senado : Nat
  gobierno : Nat
  consejoGeneralPoderJudicial : Nat
  deriving Repr, DecidableEq

/-- [CE 159.1] El Tribunal Constitucional se compone de 12 miembros: cuatro a propuesta del
Congreso, cuatro a propuesta del Senado, dos a propuesta del Gobierno y dos a propuesta del Consejo
General del Poder Judicial. -/
def Reparto.Correcto (r : Reparto) : Prop :=
  r.congreso = OrigenDeLaPropuesta.congreso.Miembros ∧
  r.senado = OrigenDeLaPropuesta.senado.Miembros ∧
  r.gobierno = OrigenDeLaPropuesta.gobierno.Miembros ∧
  r.consejoGeneralPoderJudicial = OrigenDeLaPropuesta.consejoGeneralPoderJudicial.Miembros

instance (r : Reparto) : Decidable r.Correcto := inferInstanceAs (Decidable (_ ∧ _))

/-- Número de miembros que suman las propuestas. -/
def Reparto.Total (r : Reparto) : Nat :=
  r.congreso + r.senado + r.gobierno + r.consejoGeneralPoderJudicial

/-- [CE 159.1] Reparto que resulta de las propuestas efectivamente tramitadas: cuántas hace cada
órgano. -/
def Reparto.De (propuestas : List OrigenDeLaPropuesta) : Reparto :=
  { congreso := propuestas.count .congreso
    senado := propuestas.count .senado
    gobierno := propuestas.count .gobierno
    consejoGeneralPoderJudicial := propuestas.count .consejoGeneralPoderJudicial }

/-- Sujetos que pueden acudir al Tribunal Constitucional. -/
inductive SujetoLegitimado where
  | presidenteDelGobierno
  | defensorDelPueblo
  /-- Un número de Diputados. -/
  | diputados (n : Nat)
  /-- Un número de Senadores. -/
  | senadores (n : Nat)
  /-- Los órganos colegiados ejecutivos de las Comunidades Autónomas, con los datos de si han
  adoptado acuerdo expreso al efecto y de si la norma impugnada puede afectar a su propio ámbito de
  autonomía. -/
  | organoColegiadoEjecutivoDeUnaComunidad (acuerdoPrevio afectaASuAutonomia : Bool)
  /-- Las Asambleas de las Comunidades Autónomas, con los mismos datos: el precepto dice «y, en su
  caso». -/
  | asambleaDeUnaComunidad (acuerdoPrevio afectaASuAutonomia : Bool)
  /-- El Gobierno como órgano colegiado. -/
  | gobierno
  /-- Cualquier otro. -/
  | particular
  deriving Repr, DecidableEq

/-- [CE 162.1.a] Están legitimados para interponer el recurso de inconstitucionalidad el Presidente
del Gobierno, el Defensor del Pueblo, 50 Diputados, 50 Senadores, los órganos colegiados ejecutivos
de las Comunidades Autónomas y, en su caso, las Asambleas de las mismas.

Interpretación: el «en su caso» del art. 162.1.a se refiere solo a las Asambleas; no se modela como
una habilitación del Estatuto, sino con las dos condiciones que la ley de desarrollo pone a la
legitimación de Asambleas y órganos ejecutivos: acuerdo previo adoptado al efecto y que la norma
impugnada pueda afectar al propio ámbito de autonomía. Que la norma haya de ser del Estado (LOTC 32.2)
es una condición distinta que el art. 162.1.a no contiene y que el predicado no codifica.
Caso: la Asamblea de Aragón, cuyo Estatuto ya atribuye la legitimación (LO 5/2007, art. 57), recurre
tras acuerdo expreso una ley estatal que afecta a sus competencias: está legitimada; con
`acuerdoPrevio = false` o con `afectaASuAutonomia = false`, no.
Fuente: LOTC 32.2 (BOE-A-1979-23709): «para el ejercicio del recurso ... contra las Leyes,
disposiciones o actos con fuerza de Ley del Estado que puedan afectar a su propio ámbito de autonomía,
están también legitimados los órganos colegiados ejecutivos y las Asambleas de las Comunidades
Autónomas, previo acuerdo adoptado al efecto». Sinopsis del art. 162
(https://constitucion.congreso.es/detalle-articulo?numero=162): STC 176/2019, el Consejo de Gobierno
no tiene legitimación contra leyes de su propio Parlamento. -/
def PuedeInterponerRecurso : SujetoLegitimado → Prop
  | .diputados n => n ≥ 50
  | .senadores n => n ≥ 50
  | .asambleaDeUnaComunidad acuerdoPrevio afecta =>
    acuerdoPrevio = true ∧ afecta = true
  | .organoColegiadoEjecutivoDeUnaComunidad acuerdoPrevio afecta =>
    acuerdoPrevio = true ∧ afecta = true
  | .gobierno => False
  | .particular => False
  | _ => True

instance : DecidablePred PuedeInterponerRecurso := fun s => by
  cases s <;> simp only [PuedeInterponerRecurso] <;> infer_instance

end LeyEspanola
