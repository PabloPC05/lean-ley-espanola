"""Tests de `scripts/norma.py` con normas de mentira en directorios temporales."""
import contextlib
import io
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import norma  # noqa: E402


def clave_de(cita: str) -> str:
    """La clave citable de la primera cita de un texto: «[CE DT4.1]» → «DT4.1»."""
    m = norma.CITA.search(cita)
    assert m is not None, cita
    return m.group(1) + (f".{m.group(2)}" if m.group(2) else "")


class Apartados(unittest.TestCase):
    def test_un_articulo_numerado_se_parte_en_sus_apartados(self):
        p = norma.Precepto("16", "I", 1, 1, ["1\\. Se garantiza la libertad ideológica.",
                                            "2\\. Sólo por ley se podrá limitar."])
        self.assertEqual(p.apartados(), ["16.1", "16.2"])

    def test_un_articulo_sin_numerar_es_un_solo_apartado(self):
        p = norma.Precepto("14", "I", 1, 1, ["Los españoles son iguales ante la ley."])
        self.assertEqual(p.apartados(), ["14"])

    def test_una_disposicion_conserva_su_clave(self):
        p = norma.Precepto("DT4", None, None, None, ["1\\. En tanto no se constituyan."])
        self.assertEqual(p.apartados(), ["DT4.1"])


class Citas(unittest.TestCase):
    def test_articulo_apartado_y_disposiciones(self):
        self.assertEqual(clave_de("ver [CE 87.1]"), "87.1")
        self.assertEqual(clave_de("ver [CE 166]"), "166")
        self.assertEqual(clave_de("ver [CE DT4.1]"), "DT4.1")
        self.assertEqual(clave_de("ver [CE DD.3]"), "DD.3")
        self.assertEqual(clave_de("ver [CE DA1]"), "DA1")
        self.assertEqual(clave_de("ver [CE DF]"), "DF")


class Cobertura(unittest.TestCase):
    """La cobertura se cuenta sobre los .lean que haya bajo `RAIZ`: aquí, un módulo de mentira."""

    def cobertura(self, lean: str, preceptos: list[norma.Precepto], faltan: bool) -> tuple[int, str]:
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "LeyEspanola").mkdir()
            (raiz / "LeyEspanola/Falso.lean").write_text(lean, encoding="utf-8")
            salida = io.StringIO()
            with mock.patch.object(norma, "RAIZ", raiz), contextlib.redirect_stdout(salida):
                codigo = norma.cobertura(preceptos, faltan=faltan, rango=None)
        return codigo, salida.getvalue()

    PRECEPTOS = [norma.Precepto("87", "III", None, None, ["1\\. El Gobierno...", "2\\. ..."]),
                 norma.Precepto("88", "III", None, None, ["La ley regulará..."])]

    def test_todos_los_apartados_citados(self):
        codigo, salida = self.cobertura("-- [CE 87.1] [CE 87.2]\n-- [CE 88]\n", self.PRECEPTOS, True)
        self.assertEqual(codigo, 0)
        self.assertIn("Apartados citados: 3/3", salida)

    def test_falta_un_apartado_y_con_faltan_sale_1(self):
        codigo, salida = self.cobertura("-- [CE 87.1]\n-- [CE 88]\n", self.PRECEPTOS, True)
        self.assertEqual(codigo, 1)
        self.assertIn("Apartados citados: 2/3", salida)
        self.assertIn("Sin citar: 87.2", salida)

    def test_citar_el_articulo_entero_cubre_sus_apartados(self):
        codigo, salida = self.cobertura("-- [CE 87] [CE 88]\n", self.PRECEPTOS, True)
        self.assertEqual(codigo, 0)
        self.assertIn("Apartados citados: 3/3", salida)


class Huella(unittest.TestCase):
    def test_la_huella_ignora_los_espacios(self):
        self.assertEqual(norma.huella("La ley  regulará\n el  procedimiento."),
                         norma.huella("La ley regulará el procedimiento."))
        self.assertNotEqual(norma.huella("La ley regulará el procedimiento."),
                            norma.huella("La ley regulará otro procedimiento."))

    def test_el_texto_de_un_apartado_ignora_las_notas_del_boe(self):
        con_nota = norma.Precepto("1", "preliminar", None, None,
                                  ["1\\. La ley regulará.", "> Nota editorial del BOE."])
        sin_nota = norma.Precepto("1", "preliminar", None, None, ["1\\. La ley regulará."])
        t_con = norma.textos_por_apartado([con_nota])["1.1"]
        t_sin = norma.textos_por_apartado([sin_nota])["1.1"]
        self.assertNotIn("Nota editorial", t_con)
        self.assertEqual(norma.huella(t_con), norma.huella(t_sin))


if __name__ == "__main__":
    unittest.main()
