"""Tests de `scripts/huerfanos.py`: árboles de módulos de mentira en directorios temporales y el
árbol real del repositorio."""
import sys
import tempfile
import textwrap
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import huerfanos  # noqa: E402


class Cabecera(unittest.TestCase):
    def test_lee_los_imports_de_la_cabecera(self):
        texto = textwrap.dedent("""\
            -- comentario
            /- bloque
               import LeyEspanola.Falso -/
            import LeyEspanola.A
            public import LeyEspanola.B LeyEspanola.C

            /-! # Módulo
            Este docstring habla de import LeyEspanola.D. -/
            import LeyEspanola.E
            """)
        self.assertEqual(huerfanos.imports_de(texto),
                         ["LeyEspanola.A", "LeyEspanola.B", "LeyEspanola.C", "LeyEspanola.E"])

    def test_un_import_tras_la_primera_declaracion_no_cuenta(self):
        texto = "import LeyEspanola.A\n\ndef x := 1\nimport LeyEspanola.B\n"
        self.assertEqual(huerfanos.imports_de(texto), ["LeyEspanola.A"])


class Arbol(unittest.TestCase):
    """`LeyEspanola.lean` → `LeyEspanola/A.lean` → `LeyEspanola/Sub/B.lean`; `LeyEspanola/Suelto.lean`
    no lo importa nadie."""

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.raiz = Path(self.tmp.name)
        (self.raiz / "LeyEspanola/Sub").mkdir(parents=True)
        (self.raiz / "LeyEspanola.lean").write_text("import LeyEspanola.A\n", encoding="utf-8")
        (self.raiz / "LeyEspanola/A.lean").write_text(
            "import LeyEspanola.Sub.B\nimport Std\n\ndef a := 1\n", encoding="utf-8")
        (self.raiz / "LeyEspanola/Sub/B.lean").write_text("def b := 2\n", encoding="utf-8")
        (self.raiz / "LeyEspanola/Suelto.lean").write_text(
            "import LeyEspanola.A\n-- importa A, pero nadie lo importa a él\n", encoding="utf-8")

    def tearDown(self):
        self.tmp.cleanup()

    def comprobar(self, excepciones: tuple[str, ...] = ()) -> tuple[int, str]:
        codigo, lineas = huerfanos.comprobar(self.raiz, excepciones)
        return codigo, "\n".join(lineas)

    def test_el_cierre_sigue_los_imports_transitivos(self):
        self.assertEqual(huerfanos.cierre(self.raiz),
                         {"LeyEspanola", "LeyEspanola.A", "LeyEspanola.Sub.B"})

    def test_un_modulo_que_nadie_importa_falla(self):
        codigo, salida = self.comprobar()
        self.assertEqual(codigo, 1)
        self.assertIn("LeyEspanola/Suelto.lean", salida)

    def test_con_excepcion_pasa(self):
        codigo, salida = self.comprobar(("LeyEspanola.Suelto",))
        self.assertEqual(codigo, 0, salida)
        self.assertIn("(permitido)", salida)

    def test_la_excepcion_acepta_la_ruta_del_fichero(self):
        codigo, _ = self.comprobar(("LeyEspanola/Suelto.lean",))
        self.assertEqual(codigo, 0)

    def test_una_excepcion_que_sobra_falla(self):
        (self.raiz / "LeyEspanola.lean").write_text(
            "import LeyEspanola.A\nimport LeyEspanola.Suelto\n", encoding="utf-8")
        codigo, salida = self.comprobar(("LeyEspanola.Suelto",))
        self.assertEqual(codigo, 1)
        self.assertIn("ya no hacen falta", salida)

    def test_sin_huerfanos_y_sin_excepciones_pasa(self):
        (self.raiz / "LeyEspanola/Suelto.lean").unlink()
        codigo, _ = self.comprobar()
        self.assertEqual(codigo, 0)


class Repositorio(unittest.TestCase):
    """El árbol de verdad: ni excepciones cargadas de más ni huérfanos sin enterarse."""

    # Huérfanos de hoy, y no una excepción: nadie los importa todavía. Se cablean desde
    # `LeyEspanola.lean` en el átomo siguiente; cuando eso llegue, esta lista se queda vacía y el
    # script pasa a verde. Si aparece otro módulo suelto, el test falla y dice cuál.
    HUERFANOS_DE_HOY = {
        "LeyEspanola.CE.Conceptos.Ciudadano",
        "LeyEspanola.Pruebas.ValidacionExternaIRPF",
    }

    def test_los_huerfanos_del_arbol_real_son_los_esperados(self):
        self.assertEqual(sorted(huerfanos.todos(huerfanos.RAIZ) - huerfanos.cierre(huerfanos.RAIZ)),
                         sorted(self.HUERFANOS_DE_HOY))

    def test_el_arbol_real_falla_solo_por_ellos(self):
        codigo, lineas = huerfanos.comprobar()
        salida = "\n".join(lineas)
        self.assertEqual(codigo, 1, salida)
        for modulo in self.HUERFANOS_DE_HOY:
            self.assertIn(modulo.replace(".", "/") + ".lean", salida)

    def test_los_huerfanos_de_hoy_no_estan_declarados_excepcion(self):
        # Son deuda, no una excepción: si alguno se cuela en `EXCEPCIONES`, `comprobar.sh` deja de
        # avisar de él y el módulo se queda sin compilar en silencio.
        self.assertEqual(huerfanos.normalizar(huerfanos.EXCEPCIONES) & self.HUERFANOS_DE_HOY, set())


if __name__ == "__main__":
    unittest.main()
