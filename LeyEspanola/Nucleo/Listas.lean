/-!
# Utilidades de listas

Comprobaciones sobre listas que necesitan varios títulos y que conviene no reescribir en cada uno:
si un elemento aparece en una lista y si una lista contiene todos los de otra. Se escriben con
`DecidableEq` para que las comprobaciones con `decide` no dependan de instancias de `BEq`.

Las usan el Título VIII (arts. 143.3, 148.2 y DT4.2) y las disposiciones adicionales y transitorias.
-/

namespace LeyEspanola

/-- ¿Aparece `x` en la lista `l`? -/
def estaEn [DecidableEq α] (x : α) (l : List α) : Bool :=
  l.any (fun y => decide (x = y))

/-- ¿Aparecen todos los elementos de `todos` en `hay`? -/
def contieneATodos [DecidableEq α] (hay todos : List α) : Bool :=
  todos.all (fun x => estaEn x hay)

end LeyEspanola
