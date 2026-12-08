/-!
# Órganos y sujetos

Órganos constitucionales y otros sujetos que aparecen en más de un título de la Constitución.
Lo que solo usa un título se define en el módulo de ese título.
-/

namespace LeyEspanola

/-- Las dos Cámaras de las Cortes Generales. -/
inductive Camara where
  | congreso
  | senado
  deriving Repr, DecidableEq, Inhabited

/-- Órganos del Estado que aparecen en varios títulos. -/
inductive Organo where
  | rey
  | cortesGenerales
  | camara (c : Camara)
  | gobierno
  | presidenteGobierno
  | consejoGeneralPoderJudicial
  | tribunalSupremo
  | tribunalConstitucional
  | ministerioFiscal
  | defensorPueblo
  | tribunalCuentas
  | consejoEstado
  deriving Repr, DecidableEq

/-- Quién puede ejercer la iniciativa legislativa (art. 87). La remisión del art. 166 a los
apartados 1 y 2 del art. 87 usa este tipo. -/
inductive SujetoIniciativa where
  /-- Art. 87.1. -/
  | gobierno
  /-- Art. 87.1. -/
  | congreso
  /-- Art. 87.1. -/
  | senado
  /-- Art. 87.2: las Asambleas de las Comunidades Autónomas. -/
  | asambleaAutonomica
  /-- Art. 87.3: iniciativa popular (500.000 firmas). -/
  | popular
  deriving Repr, DecidableEq

end LeyEspanola
