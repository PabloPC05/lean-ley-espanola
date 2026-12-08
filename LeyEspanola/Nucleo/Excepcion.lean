/-!
# Estados excepcionales y coyuntura

Los estados del art. 116 y la situación de guerra aparecen en los arts. 55, 116 y 169.
-/

namespace LeyEspanola

/-- Estados del art. 116. -/
inductive EstadoExcepcional where
  | alarma
  | excepcion
  | sitio
  deriving Repr, DecidableEq

/-- Circunstancias del momento que condicionan lo que se puede hacer. -/
structure Coyuntura where
  /-- ¿Hay guerra? -/
  guerra : Bool := false
  /-- Estado del art. 116 en vigor, si lo hay. -/
  estado : Option EstadoExcepcional := none
  deriving Repr, DecidableEq

/-- Coyuntura ordinaria: sin guerra ni estados excepcionales. -/
def Coyuntura.normal : Coyuntura := {}

end LeyEspanola
