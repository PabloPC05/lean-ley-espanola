/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.Vocabulario

/-!
Errores de redacción en la Ley Orgánica 2/1979, del Tribunal Constitucional.

Los 3 errores que el triage de `redaccion/hallazgos.tsv` marca como `error` en esta norma, con
su certificado. Cada error apunta a un precepto —o a un apartado, o a una letra— del texto
vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, y el teorema lo comprueba
con `decide`. El método y los veredictos están en `redaccion/INFORME.md`; el generador es
`scripts/redaccion.py lean`.
-/

namespace LeyEspanola.Redaccion.LOTC

/-! ## 46.1.a → LOTC 45 -/

/--
Estado del artículo 45 de la Ley Orgánica 2/1979, del Tribunal Constitucional. El texto vigente
de `fuentes/es/BOE-A-1979-23709.md` dice `**(Derogado)**`.
-/
def estadoArt45 : Estado :=
  .derogado

/--
El dato es el que dice el texto, no un valor por defecto: `decide` lo reconoce en el
constructivo `.derogado`.
-/
example : estadoArt45 = .derogado := by decide

/--
Ubicación: `LOTC 46.1.a`.

Remisión: «artículos cuarenta y dos y cuarenta y cinco» → LOTC 45.

Veredicto: `error`. Legitima para el amparo «en los casos de los artículos cuarenta y dos y
cuarenta y cinco», y el artículo 45 está **(Derogado)** por la disposición derogatoria de la Ley
Orgánica 8/1984 desde hace cuarenta años, sin disposición transitoria que lo mantenga: la letra
a) del 46.1 queda apuntando a un artículo vacío.
-/
theorem art_46_1_a_destino_derogado :
    ¬ Estado.aplicable estadoArt45 := by decide

/-! ## 50.1.a → LOTC 45 -/

/--
Ubicación: `LOTC 50.1.a`.

Remisión: «artículos 41 a 46 y 49» → LOTC 45.

Veredicto: `error`. Exige que la demanda cumpla «lo dispuesto en los artículos 41 a 46 y 49», y
el artículo 45 está **(Derogado)** por la Ley Orgánica 8/1984: el tramo 41-46 salta por un
precepto sin contenido.
-/
theorem art_50_1_a_destino_derogado :
    ¬ Estado.aplicable estadoArt45 := by decide

/-! ## 73.1 → LOTC 59.3 -/

/--
Apartados numerados que tiene el artículo 59 de la Ley Orgánica 2/1979, del Tribunal
Constitucional en `fuentes/es/BOE-A-1979-23709.md`: ni uno más. Los lee `scripts/redaccion.py`
del encabezado de cada apartado (`1\.`, `2\.`…), no de una lista escrita a mano.
-/
def apartadosArt59 : List Nat :=
  [1, 2]

/--
El primer elemento de la lista está: no es una lista vacía.
-/
example : (1 : Nat) ∈ apartadosArt59 := by decide

/--
Ubicación: `LOTC 73.1`.

Remisión: «artículo 59.3» → LOTC 59.3.

Veredicto: `error`. Remite a «el artículo 59.3 de esta Ley» y el artículo 59 solo tiene dos
apartados desde la reforma de la Ley Orgánica 7/1999; el propio BOE anota al pie del 73.1 «En la
actualidad, artículo 59.1.c)». El texto no se actualizó al renumerar.
-/
theorem art_73_1_apartado_inexistente :
    (3 : Nat) ∉ apartadosArt59 := by decide

end LeyEspanola.Redaccion.LOTC
