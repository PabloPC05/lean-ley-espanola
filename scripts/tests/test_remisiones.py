"""Tests de `scripts/remisiones.py` con una norma y un registro de mentira."""
import contextlib
import io
import re
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import norma  # noqa: E402
import remisiones  # noqa: E402

NORMA_FALSA = """---
title: "Norma de mentira"
---

## TÍTULO I

###### Artículo 1

1\\. La ley regulará el procedimiento y las leyes de desarrollo lo completarán.

###### Artículo 2

Una ley orgánica lo desarrollará.
"""


class Candidatos(unittest.TestCase):
    def test_el_patron_de_ley_cubre_ley_y_leyes(self):
        patron = dict(remisiones.PATRONES)["ley"]
        self.assertIn("ley(?:es)?", patron)
        compilado = re.compile(patron, re.I)   # en `candidatos` se aplica sin distinguir mayúsculas
        for texto in ("una ley ordinaria", "las leyes penales", "una Ley de bases"):
            self.assertIsNotNone(compilado.search(texto), texto)
        self.assertIsNone(compilado.search("una leyenda"))

    def test_los_tipos_van_de_mas_a_menos_especifico(self):
        tipos = [t for t, _ in remisiones.PATRONES]
        self.assertLess(tipos.index("leyOrganica"), tipos.index("ley"),
                        "«ley» es el último recurso: si fuera antes, se comería «ley orgánica»")


class Registro(unittest.TestCase):
    """`generar_lean` valida el registro contra el texto de la norma: aquí, una norma de mentira."""

    def generar(self, filas: str) -> tuple[object, str, str]:
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "fuentes/es").mkdir(parents=True)
            norma_falsa = raiz / "fuentes/es/FALSA.md"
            norma_falsa.write_text(NORMA_FALSA, encoding="utf-8")
            (raiz / "fuentes/remisiones").mkdir()
            (raiz / "fuentes/remisiones/CE.tsv").write_text(
                "apartado\ttipo\tfragmento\tnorma_vigente\tnota\n" + filas, encoding="utf-8")
            salida, errores = io.StringIO(), io.StringIO()
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.object(norma, "NORMA_CE", norma_falsa), \
                    contextlib.redirect_stdout(salida), contextlib.redirect_stderr(errores):
                generado = remisiones.generar_lean()
        return generado, errores.getvalue(), salida.getvalue()

    def test_un_fragmento_que_esta_en_el_apartado_se_acepta(self):
        generado, errores, _ = self.generar("1.1\tley\tLa ley regulará el procedimiento\t\t\n")
        self.assertEqual(errores, "")
        self.assertIsNotNone(generado)
        contenido, n_filas, _ = generado
        self.assertEqual(n_filas, 1)
        self.assertIn('fragmento := "La ley regulará el procedimiento"', contenido)

    def test_un_fragmento_que_no_esta_en_el_apartado_se_rechaza(self):
        generado, errores, _ = self.generar("1.1\tley\tUna ley que no está en el texto\t\t\n")
        self.assertIsNone(generado)
        self.assertIn("el fragmento no está en el texto de 1.1", errores)

    def test_un_fragmento_de_otro_apartado_se_rechaza(self):
        # «Una ley orgánica lo desarrollará» está en el art. 2, no en el 1.1.
        generado, errores, _ = self.generar("1.1\tley\tUna ley orgánica lo desarrollará\t\t\n")
        self.assertIsNone(generado)
        self.assertIn("el fragmento no está en el texto de 1.1", errores)


class Citas(unittest.TestCase):
    def test_apartado_a_cita_de_lean(self):
        self.assertEqual(remisiones.precepto_lean("81.1"), "⟨.articulo 81, some 1⟩")
        self.assertEqual(remisiones.precepto_lean("166"), "⟨.articulo 166, none⟩")
        self.assertEqual(remisiones.precepto_lean("DT4.1"), '⟨.disposicion "DT4", some 1⟩')


if __name__ == "__main__":
    unittest.main()
