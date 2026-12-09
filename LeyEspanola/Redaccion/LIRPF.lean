/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.Vocabulario

/-!
Errores de redacción en la Ley 35/2006, del IRPF.

El único error que el triage de `redaccion/hallazgos.tsv` marca como `error` en esta norma, con
su certificado. Cada error apunta a un precepto —o a un apartado, o a una letra— del texto
vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, y el teorema lo comprueba
con `decide`. El método y los veredictos están en `redaccion/INFORME.md`; el generador es
`scripts/redaccion.py lean`.
-/

namespace LeyEspanola.Redaccion.LIRPF

/-! ## DA29.2 → LIRPF 68.7 -/

/--
Apartados numerados que tiene el artículo 68 de la Ley 35/2006, del IRPF en
`fuentes/es/BOE-A-2006-20764.md`: ni uno más. Los lee `scripts/redaccion.py` del encabezado de
cada apartado (`1\.`, `2\.`…), no de una lista escrita a mano.
-/
def apartadosArt68 : List Nat :=
  [1, 2, 3, 4, 5, 6]

/--
El primer elemento de la lista está: no es una lista vacía.
-/
example : (1 : Nat) ∈ apartadosArt68 := by decide

/--
Ubicación: `LIRPF DA29.2`.

Remisión: «apartados 2, 3, 4, 5, 6 y 7 del artículo 68» → LIRPF 68.7.

Veredicto: `error`. Remite a «los apartados 2, 3, 4, 5, 6 y 7 del artículo 68» y el artículo 68
tiene hoy seis apartados: el 68.7 era la deducción por alquiler, suprimida con efectos de 2015
por la Ley 26/2014. La remisión al 68.7 ya no puede cumplirse.
-/
theorem DA29_2_apartado_inexistente :
    (7 : Nat) ∉ apartadosArt68 := by decide

end LeyEspanola.Redaccion.LIRPF
