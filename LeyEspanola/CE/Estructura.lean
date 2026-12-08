/-
  GENERADO por `scripts/norma.py estructura` a partir de `fuentes/es/BOE-A-1978-31229.md`.
  No editar a mano: regenerar.
-/

/-!
# Estructura de la Constitución

Dónde está cada artículo (título, capítulo, sección) y cuántos apartados numerados tiene.
Sirve para las normas que remiten a partes enteras de la Constitución (arts. 53, 55, 81, 86,
168...) sin tener que importar los módulos de esos títulos.
-/

namespace LeyEspanola.CE

/-- Títulos de la Constitución. -/
inductive Titulo where
  | preliminar | i | ii | iii | iv | v | vi | vii | viii | ix | x
  deriving Repr, DecidableEq, Inhabited

/-- Lugar de un artículo en la Constitución. `capitulo` y `seccion` son `none` si el artículo
no está dentro de ninguno (p. ej. el art. 10 o el art. 14). -/
structure Ubicacion where
  titulo : Titulo
  capitulo : Option Nat
  seccion : Option Nat
  deriving Repr, DecidableEq

/-- Número de artículo de la Constitución (1 a 169). -/
abbrev Articulo := Nat

/-- Un precepto citable: artículo y, si lo tiene, apartado numerado. -/
structure Precepto where
  articulo : Articulo
  apartado : Option Nat := none
  deriving Repr, DecidableEq

/-- Ubicación de cada artículo; `none` si el número no es un artículo de la Constitución. -/
def ubicacion : Articulo → Option Ubicacion
  | 1 => some ⟨.preliminar, none, none⟩
  | 2 => some ⟨.preliminar, none, none⟩
  | 3 => some ⟨.preliminar, none, none⟩
  | 4 => some ⟨.preliminar, none, none⟩
  | 5 => some ⟨.preliminar, none, none⟩
  | 6 => some ⟨.preliminar, none, none⟩
  | 7 => some ⟨.preliminar, none, none⟩
  | 8 => some ⟨.preliminar, none, none⟩
  | 9 => some ⟨.preliminar, none, none⟩
  | 10 => some ⟨.i, none, none⟩
  | 11 => some ⟨.i, some 1, none⟩
  | 12 => some ⟨.i, some 1, none⟩
  | 13 => some ⟨.i, some 1, none⟩
  | 14 => some ⟨.i, some 2, none⟩
  | 15 => some ⟨.i, some 2, some 1⟩
  | 16 => some ⟨.i, some 2, some 1⟩
  | 17 => some ⟨.i, some 2, some 1⟩
  | 18 => some ⟨.i, some 2, some 1⟩
  | 19 => some ⟨.i, some 2, some 1⟩
  | 20 => some ⟨.i, some 2, some 1⟩
  | 21 => some ⟨.i, some 2, some 1⟩
  | 22 => some ⟨.i, some 2, some 1⟩
  | 23 => some ⟨.i, some 2, some 1⟩
  | 24 => some ⟨.i, some 2, some 1⟩
  | 25 => some ⟨.i, some 2, some 1⟩
  | 26 => some ⟨.i, some 2, some 1⟩
  | 27 => some ⟨.i, some 2, some 1⟩
  | 28 => some ⟨.i, some 2, some 1⟩
  | 29 => some ⟨.i, some 2, some 1⟩
  | 30 => some ⟨.i, some 2, some 2⟩
  | 31 => some ⟨.i, some 2, some 2⟩
  | 32 => some ⟨.i, some 2, some 2⟩
  | 33 => some ⟨.i, some 2, some 2⟩
  | 34 => some ⟨.i, some 2, some 2⟩
  | 35 => some ⟨.i, some 2, some 2⟩
  | 36 => some ⟨.i, some 2, some 2⟩
  | 37 => some ⟨.i, some 2, some 2⟩
  | 38 => some ⟨.i, some 2, some 2⟩
  | 39 => some ⟨.i, some 3, none⟩
  | 40 => some ⟨.i, some 3, none⟩
  | 41 => some ⟨.i, some 3, none⟩
  | 42 => some ⟨.i, some 3, none⟩
  | 43 => some ⟨.i, some 3, none⟩
  | 44 => some ⟨.i, some 3, none⟩
  | 45 => some ⟨.i, some 3, none⟩
  | 46 => some ⟨.i, some 3, none⟩
  | 47 => some ⟨.i, some 3, none⟩
  | 48 => some ⟨.i, some 3, none⟩
  | 49 => some ⟨.i, some 3, none⟩
  | 50 => some ⟨.i, some 3, none⟩
  | 51 => some ⟨.i, some 3, none⟩
  | 52 => some ⟨.i, some 3, none⟩
  | 53 => some ⟨.i, some 4, none⟩
  | 54 => some ⟨.i, some 4, none⟩
  | 55 => some ⟨.i, some 5, none⟩
  | 56 => some ⟨.ii, none, none⟩
  | 57 => some ⟨.ii, none, none⟩
  | 58 => some ⟨.ii, none, none⟩
  | 59 => some ⟨.ii, none, none⟩
  | 60 => some ⟨.ii, none, none⟩
  | 61 => some ⟨.ii, none, none⟩
  | 62 => some ⟨.ii, none, none⟩
  | 63 => some ⟨.ii, none, none⟩
  | 64 => some ⟨.ii, none, none⟩
  | 65 => some ⟨.ii, none, none⟩
  | 66 => some ⟨.iii, some 1, none⟩
  | 67 => some ⟨.iii, some 1, none⟩
  | 68 => some ⟨.iii, some 1, none⟩
  | 69 => some ⟨.iii, some 1, none⟩
  | 70 => some ⟨.iii, some 1, none⟩
  | 71 => some ⟨.iii, some 1, none⟩
  | 72 => some ⟨.iii, some 1, none⟩
  | 73 => some ⟨.iii, some 1, none⟩
  | 74 => some ⟨.iii, some 1, none⟩
  | 75 => some ⟨.iii, some 1, none⟩
  | 76 => some ⟨.iii, some 1, none⟩
  | 77 => some ⟨.iii, some 1, none⟩
  | 78 => some ⟨.iii, some 1, none⟩
  | 79 => some ⟨.iii, some 1, none⟩
  | 80 => some ⟨.iii, some 1, none⟩
  | 81 => some ⟨.iii, some 2, none⟩
  | 82 => some ⟨.iii, some 2, none⟩
  | 83 => some ⟨.iii, some 2, none⟩
  | 84 => some ⟨.iii, some 2, none⟩
  | 85 => some ⟨.iii, some 2, none⟩
  | 86 => some ⟨.iii, some 2, none⟩
  | 87 => some ⟨.iii, some 2, none⟩
  | 88 => some ⟨.iii, some 2, none⟩
  | 89 => some ⟨.iii, some 2, none⟩
  | 90 => some ⟨.iii, some 2, none⟩
  | 91 => some ⟨.iii, some 2, none⟩
  | 92 => some ⟨.iii, some 2, none⟩
  | 93 => some ⟨.iii, some 3, none⟩
  | 94 => some ⟨.iii, some 3, none⟩
  | 95 => some ⟨.iii, some 3, none⟩
  | 96 => some ⟨.iii, some 3, none⟩
  | 97 => some ⟨.iv, none, none⟩
  | 98 => some ⟨.iv, none, none⟩
  | 99 => some ⟨.iv, none, none⟩
  | 100 => some ⟨.iv, none, none⟩
  | 101 => some ⟨.iv, none, none⟩
  | 102 => some ⟨.iv, none, none⟩
  | 103 => some ⟨.iv, none, none⟩
  | 104 => some ⟨.iv, none, none⟩
  | 105 => some ⟨.iv, none, none⟩
  | 106 => some ⟨.iv, none, none⟩
  | 107 => some ⟨.iv, none, none⟩
  | 108 => some ⟨.v, none, none⟩
  | 109 => some ⟨.v, none, none⟩
  | 110 => some ⟨.v, none, none⟩
  | 111 => some ⟨.v, none, none⟩
  | 112 => some ⟨.v, none, none⟩
  | 113 => some ⟨.v, none, none⟩
  | 114 => some ⟨.v, none, none⟩
  | 115 => some ⟨.v, none, none⟩
  | 116 => some ⟨.v, none, none⟩
  | 117 => some ⟨.vi, none, none⟩
  | 118 => some ⟨.vi, none, none⟩
  | 119 => some ⟨.vi, none, none⟩
  | 120 => some ⟨.vi, none, none⟩
  | 121 => some ⟨.vi, none, none⟩
  | 122 => some ⟨.vi, none, none⟩
  | 123 => some ⟨.vi, none, none⟩
  | 124 => some ⟨.vi, none, none⟩
  | 125 => some ⟨.vi, none, none⟩
  | 126 => some ⟨.vi, none, none⟩
  | 127 => some ⟨.vi, none, none⟩
  | 128 => some ⟨.vii, none, none⟩
  | 129 => some ⟨.vii, none, none⟩
  | 130 => some ⟨.vii, none, none⟩
  | 131 => some ⟨.vii, none, none⟩
  | 132 => some ⟨.vii, none, none⟩
  | 133 => some ⟨.vii, none, none⟩
  | 134 => some ⟨.vii, none, none⟩
  | 135 => some ⟨.vii, none, none⟩
  | 136 => some ⟨.vii, none, none⟩
  | 137 => some ⟨.viii, some 1, none⟩
  | 138 => some ⟨.viii, some 1, none⟩
  | 139 => some ⟨.viii, some 1, none⟩
  | 140 => some ⟨.viii, some 2, none⟩
  | 141 => some ⟨.viii, some 2, none⟩
  | 142 => some ⟨.viii, some 2, none⟩
  | 143 => some ⟨.viii, some 3, none⟩
  | 144 => some ⟨.viii, some 3, none⟩
  | 145 => some ⟨.viii, some 3, none⟩
  | 146 => some ⟨.viii, some 3, none⟩
  | 147 => some ⟨.viii, some 3, none⟩
  | 148 => some ⟨.viii, some 3, none⟩
  | 149 => some ⟨.viii, some 3, none⟩
  | 150 => some ⟨.viii, some 3, none⟩
  | 151 => some ⟨.viii, some 3, none⟩
  | 152 => some ⟨.viii, some 3, none⟩
  | 153 => some ⟨.viii, some 3, none⟩
  | 154 => some ⟨.viii, some 3, none⟩
  | 155 => some ⟨.viii, some 3, none⟩
  | 156 => some ⟨.viii, some 3, none⟩
  | 157 => some ⟨.viii, some 3, none⟩
  | 158 => some ⟨.viii, some 3, none⟩
  | 159 => some ⟨.ix, none, none⟩
  | 160 => some ⟨.ix, none, none⟩
  | 161 => some ⟨.ix, none, none⟩
  | 162 => some ⟨.ix, none, none⟩
  | 163 => some ⟨.ix, none, none⟩
  | 164 => some ⟨.ix, none, none⟩
  | 165 => some ⟨.ix, none, none⟩
  | 166 => some ⟨.x, none, none⟩
  | 167 => some ⟨.x, none, none⟩
  | 168 => some ⟨.x, none, none⟩
  | 169 => some ⟨.x, none, none⟩
  | _ => none

/-- Número de apartados numerados del artículo (0 si es un párrafo único). -/
def numApartados : Articulo → Nat
  | 1 => 3
  | 2 => 0
  | 3 => 3
  | 4 => 2
  | 5 => 0
  | 6 => 0
  | 7 => 0
  | 8 => 2
  | 9 => 3
  | 10 => 2
  | 11 => 3
  | 12 => 0
  | 13 => 4
  | 14 => 0
  | 15 => 0
  | 16 => 3
  | 17 => 4
  | 18 => 4
  | 19 => 0
  | 20 => 5
  | 21 => 2
  | 22 => 5
  | 23 => 2
  | 24 => 2
  | 25 => 3
  | 26 => 0
  | 27 => 10
  | 28 => 2
  | 29 => 2
  | 30 => 4
  | 31 => 3
  | 32 => 2
  | 33 => 3
  | 34 => 2
  | 35 => 2
  | 36 => 0
  | 37 => 2
  | 38 => 0
  | 39 => 4
  | 40 => 2
  | 41 => 0
  | 42 => 0
  | 43 => 3
  | 44 => 2
  | 45 => 3
  | 46 => 0
  | 47 => 0
  | 48 => 0
  | 49 => 2
  | 50 => 0
  | 51 => 3
  | 52 => 0
  | 53 => 3
  | 54 => 0
  | 55 => 2
  | 56 => 3
  | 57 => 5
  | 58 => 0
  | 59 => 5
  | 60 => 2
  | 61 => 2
  | 62 => 0
  | 63 => 3
  | 64 => 2
  | 65 => 2
  | 66 => 3
  | 67 => 3
  | 68 => 6
  | 69 => 6
  | 70 => 2
  | 71 => 4
  | 72 => 3
  | 73 => 2
  | 74 => 2
  | 75 => 3
  | 76 => 2
  | 77 => 2
  | 78 => 4
  | 79 => 3
  | 80 => 0
  | 81 => 2
  | 82 => 6
  | 83 => 0
  | 84 => 0
  | 85 => 0
  | 86 => 3
  | 87 => 3
  | 88 => 0
  | 89 => 2
  | 90 => 3
  | 91 => 0
  | 92 => 3
  | 93 => 0
  | 94 => 2
  | 95 => 2
  | 96 => 2
  | 97 => 0
  | 98 => 4
  | 99 => 5
  | 100 => 0
  | 101 => 2
  | 102 => 3
  | 103 => 3
  | 104 => 2
  | 105 => 0
  | 106 => 2
  | 107 => 0
  | 108 => 0
  | 109 => 0
  | 110 => 2
  | 111 => 2
  | 112 => 0
  | 113 => 4
  | 114 => 2
  | 115 => 3
  | 116 => 6
  | 117 => 6
  | 118 => 0
  | 119 => 0
  | 120 => 3
  | 121 => 0
  | 122 => 3
  | 123 => 2
  | 124 => 4
  | 125 => 0
  | 126 => 0
  | 127 => 2
  | 128 => 2
  | 129 => 2
  | 130 => 2
  | 131 => 2
  | 132 => 3
  | 133 => 4
  | 134 => 7
  | 135 => 6
  | 136 => 4
  | 137 => 0
  | 138 => 2
  | 139 => 2
  | 140 => 0
  | 141 => 4
  | 142 => 0
  | 143 => 3
  | 144 => 0
  | 145 => 2
  | 146 => 0
  | 147 => 3
  | 148 => 2
  | 149 => 3
  | 150 => 3
  | 151 => 3
  | 152 => 3
  | 153 => 0
  | 154 => 0
  | 155 => 2
  | 156 => 2
  | 157 => 3
  | 158 => 2
  | 159 => 5
  | 160 => 0
  | 161 => 2
  | 162 => 2
  | 163 => 0
  | 164 => 2
  | 165 => 0
  | 166 => 0
  | 167 => 3
  | 168 => 3
  | 169 => 0
  | _ => 0

/-- ¿Está el artículo en el título `t`? -/
def Articulo.enTitulo (a : Articulo) (t : Titulo) : Bool :=
  match ubicacion a with
  | some u => u.titulo == t
  | none => false

/-- ¿Está el artículo en el capítulo `c` del título `t`? -/
def Articulo.enCapitulo (a : Articulo) (t : Titulo) (c : Nat) : Bool :=
  match ubicacion a with
  | some u => u.titulo == t && u.capitulo == some c
  | none => false

/-- ¿Está el artículo en la sección `s` del capítulo `c` del título `t`? -/
def Articulo.enSeccion (a : Articulo) (t : Titulo) (c s : Nat) : Bool :=
  match ubicacion a with
  | some u => u.titulo == t && u.capitulo == some c && u.seccion == some s
  | none => false

end LeyEspanola.CE
