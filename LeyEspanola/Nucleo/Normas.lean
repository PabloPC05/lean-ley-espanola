/-!
# Tipos de norma

Las clases de normas del ordenamiento que la Constitución menciona en varios sitios.
-/

namespace LeyEspanola

/-- Clase de norma jurídica. -/
inductive TipoNorma where
  | constitucion
  | leyOrganica
  | leyOrdinaria
  | decretoLey
  | decretoLegislativo
  | estatutoAutonomia
  | leyAutonomica
  | tratadoInternacional
  | reglamentoParlamentario
  | reglamento
  deriving Repr, DecidableEq

/-- Normas con rango de ley (las que puede enjuiciar el Tribunal Constitucional por la vía del
recurso y la cuestión de inconstitucionalidad, art. 161.1.a y 163). -/
def TipoNorma.rangoDeLey : TipoNorma → Bool
  | .leyOrganica | .leyOrdinaria | .decretoLey | .decretoLegislativo
  | .estatutoAutonomia | .leyAutonomica => true
  | _ => false

end LeyEspanola
