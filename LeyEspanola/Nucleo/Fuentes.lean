import LeyEspanola.Nucleo.Normas
import LeyEspanola.CE.Estructura

/-!
# Fuentes del Derecho: qué es ley y qué materia está reservada

El vocabulario de las reservas de ley que la Constitución reparte entre ley orgánica, ley ordinaria,
ley autonómica, decreto-ley y reglamento. Lo necesitan los títulos que preguntan qué clase de norma
puede regular una materia: el Título III (arts. 81, 82, 86, 87, 94), el Título IV (arts. 103, 104,
105, 107), el Título VI (arts. 122, 124, 127), el Título VII (arts. 129, 132, 133) y el Título VIII
(art. 146, entre otros).

Se formaliza:
* qué normas son «ley» en las reservas: la del Estado ([CE 81.1]) y la de la Comunidad ([CE 152.1]);
* qué normas tienen rango de ley ([CE 82], [CE 86]);
* la materia reservada a ley orgánica ([CE 81.1], [CE 87.3]) y la reserva de ley orgánica sin materia
  determinada ([CE 104.2], [CE 107]);
* si una norma afecta a un título entero de la Constitución ([CE 86.1], [CE 94.1.c]).

Los títulos que antes repetían estas nociones las importan de aquí; `TipoNorma` y su
`rangoDeLey` siguen en `Nucleo/Normas.lean`, que es el catálogo de clases de norma.
-/

namespace LeyEspanola

open LeyEspanola.CE

/-! ## Qué es «ley» -/

/-- «Ley» del Estado en las reservas que el texto atribuye a las Cortes: la ley orgánica o la
ordinaria ([CE 81.1]).

Interpretación: las reservas de ley se modelan como reserva de ley formal, que es la lectura literal
de «mediante ley» y de «en virtud de ley». Ni el decreto-ley ni el decreto legislativo entran aquí,
aunque el segundo tenga rango de ley ([CE 82]): su admisibilidad en la materia la decide la ley de
delegación. El Estatuto de Autonomía, que es ley orgánica estatal ([CE 81.1]), se modela con
constructor propio y tampoco se cuenta. Donde el texto deja la reserva abierta a las normas con rango
de ley —la reserva tributaria de los arts. 133.1 y 133.3, que es relativa— el módulo que la aplica
define su propia noción (`TituloVII.SatisfaceLaReservaTributaria`).

Caso: el Patrimonio del Estado ([CE 132.3]) no se regula por real decreto-ley, porque su reserva es
de ley formal; una bonificación sobre un tributo estatal ([CE 133.3]), sí, si el decreto-ley respeta
el art. 86.1.
Fuente: CE 81.1 y 82.2; Sinopsis del art. 133
(https://constitucion.congreso.es/detalle-articulo?numero=133): la reserva tributaria es «de carácter
relativo» y el decreto-ley no queda excluido sin más. -/
def EsLeyEstatal : TipoNorma → Prop
  | .leyOrganica => True
  | .leyOrdinaria => True
  | _ => False

instance : DecidablePred EsLeyEstatal := fun t => by
  cases t <;> simp only [EsLeyEstatal] <;> infer_instance

/-- «Ley» de la Comunidad: la que aprueba su Asamblea legislativa. -/
def EsLeyAutonomica : TipoNorma → Prop
  | .leyAutonomica => True
  | _ => False

instance : DecidablePred EsLeyAutonomica := fun t => by
  cases t <;> simp only [EsLeyAutonomica] <;> infer_instance

/-- Norma con rango de ley ([CE 82], [CE 86]): el decreto legislativo y el decreto-ley lo tienen
aunque no sean ley formal. -/
def TieneRangoDeLey (t : TipoNorma) : Prop := t.rangoDeLey = true

instance (t : TipoNorma) : Decidable (TieneRangoDeLey t) :=
  inferInstanceAs (Decidable (_ = true))

/-! ## Materias reservadas a ley orgánica -/

/-- [CE 81.1] Materias que la Constitución reserva a ley orgánica: el desarrollo de los derechos
fundamentales y de las libertades públicas, la aprobación de los Estatutos de Autonomía, el régimen
electoral general y las demás previstas en la Constitución. -/
inductive MateriaOrganica where
  /-- [CE 81.1] Desarrollo de los derechos fundamentales y de las libertades públicas. -/
  | desarrolloDerechosFundamentales
  /-- [CE 81.1] Aprobación de los Estatutos de Autonomía. -/
  | estatutosDeAutonomia
  /-- [CE 81.1] Régimen electoral general. -/
  | regimenElectoralGeneral
  /-- [CE 81.1] Las demás materias que la Constitución reserva expresamente a ley orgánica (arts.
  8.2, 54, 55.2, 57.5, 87.3, 92.3, 122, 148.1...). -/
  | otrasPrevistas
  deriving Repr, DecidableEq

/-- Materia sobre la que puede versar una norma con rango de ley. Las reservadas a ley orgánica se
agrupan en `.organica`; las demás son las que el art. 87.3 nombra además de las orgánicas. -/
inductive Materia where
  /-- Materia no reservada a ley orgánica. -/
  | ordinaria
  /-- [CE 81.1] Materia reservada a ley orgánica. -/
  | organica (m : MateriaOrganica)
  /-- [CE 87.3] Materia tributaria. -/
  | tributaria
  /-- [CE 87.3] Materia de carácter internacional. -/
  | deCaracterInternacional
  /-- [CE 87.3] Prerrogativa de gracia. -/
  | prerrogativaDeGracia
  deriving Repr, DecidableEq

/-- ¿Es de las materias del art. 81.1? -/
def Materia.esOrganica : Materia → Bool
  | .organica _ => true
  | _ => false

/-- [CE 81.1] La materia está reservada a ley orgánica. -/
def Materia.ReservadaALeyOrganica (m : Materia) : Prop := m.esOrganica = true

instance (m : Materia) : Decidable m.ReservadaALeyOrganica :=
  inferInstanceAs (Decidable (m.esOrganica = true))

/-- ¿Puede una norma de tipo `t` regular una materia reservada a ley orgánica? -/
def ReservaOrganica (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (ReservaOrganica t) :=
  inferInstanceAs (Decidable (_ = _))

/-! ## Remisiones a títulos enteros -/

/-- ¿Alguno de estos artículos está en el título `t` de la Constitución? -/
def AfectaTitulo (articulos : List Articulo) (t : Titulo) : Bool :=
  articulos.any (fun a => a.enTitulo t)

end LeyEspanola
