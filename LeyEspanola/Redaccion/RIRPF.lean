/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.Vocabulario

/-!
Errores de redacción en el Reglamento del IRPF (RD 439/2007).

El único error que el triage de `redaccion/hallazgos.tsv` marca como `error` en esta norma, con
su certificado. Cada error apunta a un precepto —o a un apartado, o a una letra— del texto
vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, y el teorema lo comprueba
con `decide`. El método y los veredictos están en `redaccion/INFORME.md`; el generador es
`scripts/redaccion.py lean`.
-/

namespace LeyEspanola.Redaccion.RIRPF

/-! ## 72.2 → LIRPF 20.3 -/

/--
Apartados numerados que tiene el artículo 20 de la Ley 35/2006, del IRPF en
`fuentes/es/BOE-A-2006-20764.md`: ni uno más. Los lee `scripts/redaccion.py` del encabezado de
cada apartado (`1\.`, `2\.`…), no de una lista escrita a mano.
-/
def apartadosLIRPFArt20 : List Nat :=
  []

/--
La lista está vacía: el precepto no numera apartados (o letras), y por eso cualquier remisión a
un apartado suyo apunta a nada.
-/
example : apartadosLIRPFArt20 = [] := by decide

/--
Ubicación: `RIRPF 72.2`.

Remisión: «artículo 20.3» → LIRPF 20.3.

Veredicto: `error`. El art. 20.3 de la LIRPF existió y era la reducción por rendimientos del
trabajo de las personas con discapacidad (3.200 euros, 7.100 con ayuda de terceras personas o
movilidad reducida). El art. 1.12 de la Ley 26/2014, de 27 de noviembre, reescribió el art. 20
sin apartados numerados y llevó esa reducción al art. 19.2.f), párrafo segundo, con 3.500 y
7.750 euros; el Reglamento no se adaptó y su art. 72.2 sigue remitiendo a un 20.3 que ya no
existe. Verificado en el BOE consolidado de la LIRPF (BOE-A-2006-20764): texto original de 2006
y redacción vigente desde el 1 de enero de 2015.
-/
theorem art_72_2_apartado_inexistente :
    (3 : Nat) ∉ apartadosLIRPFArt20 := by decide

end LeyEspanola.Redaccion.RIRPF
