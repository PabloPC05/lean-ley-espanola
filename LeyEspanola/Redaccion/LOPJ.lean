/-
  GENERADO por `scripts/redaccion.py lean` a partir de `redaccion/hallazgos.tsv`.
  No editar a mano: regenerar.
-/

import LeyEspanola.Redaccion.Vocabulario

/-!
Errores de redacción en la Ley Orgánica 6/1985, del Poder Judicial.

Los 3 errores que el triage de `redaccion/hallazgos.tsv` marca como `error` en esta norma, con
su certificado. Cada error apunta a un precepto —o a un apartado, o a una letra— del texto
vigente: aquí va como dato finito, leído de `fuentes/es/` al generar, y el teorema lo comprueba
con `decide`. El método y los veredictos están en `redaccion/INFORME.md`; el generador es
`scripts/redaccion.py lean`.
-/

namespace LeyEspanola.Redaccion.LOPJ

/-! ## 349.2 → LOPJ 118 -/

/--
Estado de los artículos 107 a 148 de la Ley Orgánica 6/1985, del Poder Judicial, un solo
encabezado en el texto. El texto vigente de `fuentes/es/BOE-A-1985-12666.md` dice
`**(Derogados)**`.
-/
def estadoArts107a148 : Estado :=
  .derogado

/--
El dato es el que dice el texto, no un valor por defecto: `decide` lo reconoce en el
constructivo `.derogado`.
-/
example : estadoArts107a148 = .derogado := by decide

/--
Ubicación: `LOPJ 349.2`.

Remisión: «artículo 118.2» → LOPJ 118.

Veredicto: `error`. Remite al «artículo 118.2 y 3», y el artículo 118 cae en los artículos 107 a
148 (título II del libro II), que el BOE da por **(Derogados)** desde el 4 de diciembre de 2013
por la disposición derogatoria de la LO 4/2013. Esa ley trasladó el Consejo General del Poder
Judicial a un libro VIII nuevo (arts. 558 a 642) y no trae ninguna regla que diga cómo leer las
remisiones a la numeración antigua (comprobado en el texto de BOE-A-2013-7061: solo hay reglas
de remisión para la Comisión de Calificación y los instructores disciplinarios, en sus DT 6.ª y
7.ª).
-/
theorem art_349_2_destino_derogado :
    ¬ Estado.aplicable estadoArts107a148 := by decide

/-! ## 424.2 → LOPJ 142 -/

/--
Ubicación: `LOPJ 424.2`.

Remisión: «artículos 142 y 143» → LOPJ 142.

Veredicto: `error`. Remite a «los artículos 142 y 143 de esta ley» para el recurso de alzada
ante el Pleno del CGPJ, y los dos caen en los artículos 107 a 148, **(Derogados)** desde el 4 de
diciembre de 2013 por la LO 4/2013, que no da regla de correspondencia con el libro VIII nuevo
(comprobado en BOE-A-2013-7061).
-/
theorem art_424_2_destino_derogado :
    ¬ Estado.aplicable estadoArts107a148 := by decide

/-! ## DA1.2 → LOPJ 110 -/

/--
Ubicación: `LOPJ DA1.2`.

Remisión: «artículo 110» → LOPJ 110.

Veredicto: `error`. Remite a la potestad reglamentaria del CGPJ «a tenor de lo que dispone el
artículo 110», que cae en los artículos 107 a 148, **(Derogados)** desde el 4 de diciembre de
2013 por la LO 4/2013, sin regla de correspondencia con el libro VIII nuevo (comprobado en
BOE-A-2013-7061).
-/
theorem DA1_2_destino_derogado :
    ¬ Estado.aplicable estadoArts107a148 := by decide

end LeyEspanola.Redaccion.LOPJ
