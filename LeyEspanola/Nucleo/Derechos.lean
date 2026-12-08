import LeyEspanola.CE.Estructura

/-!
# Derechos, preceptos y sus referencias

Vocabulario común para citar una parte de la Constitución como referencia a un derecho o a un
precepto: artículo, apartado y, cuando el texto distingue, letra.

Se formaliza:
* la referencia a un derecho del Título I con la precisión que usa el art. 55 ([CE 53.2], [CE 55.1]);
* los preceptos citables de un artículo ([CE 53.1], [CE 55.1]);
* qué preceptos tienen procedimiento preferente y sumario y cuáles recurso de amparo ([CE 53.2]) y,
  por tanto, sobre cuáles conoce el Tribunal Constitucional ([CE 161.1.b]).

Lo usan el Título I (arts. 53 y 55) y el Título IX (art. 161.1.b). Lo que suspende o limita derechos
fuera de esos títulos —los estados del art. 116 en el Título V— se expresa con este mismo vocabulario.
-/

namespace LeyEspanola

open LeyEspanola.CE

/-- Un derecho del Título I con la precisión que usa el art. 55. `apartado := none` es el artículo
entero; `letra` solo se usa donde el texto distingue letras (art. 20.1). -/
structure Derecho where
  articulo : Articulo
  apartado : Option Nat := none
  letra : Option Char := none
  deriving Repr, DecidableEq

/-- El derecho que corresponde a un precepto: mismo artículo y apartado, sin letra. -/
def dePrecepto (p : Precepto) : Derecho := ⟨p.articulo, p.apartado, none⟩

/-- Los preceptos citables de un artículo: sus apartados o, si no tiene, el artículo entero. -/
def preceptosDe (a : Articulo) : List Precepto :=
  match numApartados a with
  | 0 => [{ articulo := a }]
  | n => (List.range n).map (fun i => { articulo := a, apartado := some (i + 1) })

/-- La referencia `r` del texto comprende al derecho `d`: mismo artículo y, cuando la referencia
precisa apartado o letra, los mismos. -/
def Comprende (r d : Derecho) : Bool :=
  r.articulo == d.articulo &&
  (r.apartado == none || r.apartado == d.apartado) &&
  (r.letra == none || r.letra == d.letra)

/-- [CE 53.2] El precepto tiene el procedimiento preferente y sumario: el art. 14 y los de la
Sección 1.ª del Capítulo segundo del Título I. -/
def preferenteYSumario (p : Precepto) : Bool :=
  p.articulo == 14 || p.articulo.enSeccion .i 2 1

/-- [CE 53.2] [CE 161.1.b] Recurso de amparo ante el Tribunal Constitucional: el art. 14, la Sección
1.ª del Capítulo segundo y, «en su caso», la objeción de conciencia del art. 30.2. -/
def amparo (p : Precepto) : Bool :=
  preferenteYSumario p || (p == { articulo := 30, apartado := some 2 })

end LeyEspanola
