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

    def test_con_la_ley_del_irpf_se_cuentan_sus_citas(self):
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "LeyEspanola").mkdir()
            (raiz / "LeyEspanola/Falso.lean").write_text("-- [LIRPF 87.1] [LIRPF 87.2]\n-- [LIRPF 88]\n",
                                                         encoding="utf-8")
            salida = io.StringIO()
            with mock.patch.object(norma, "RAIZ", raiz), contextlib.redirect_stdout(salida):
                codigo = norma.cobertura(self.PRECEPTOS, faltan=True, rango=None,
                                         ley=norma.LEYES["IRPF"])
        self.assertEqual(codigo, 0)
        self.assertIn("Apartados citados: 3/3", salida.getvalue())

    def test_el_rango_se_dice_en_la_linea_de_cobertura(self):
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "LeyEspanola").mkdir()
            (raiz / "LeyEspanola/Falso.lean").write_text("-- [CE 87.1] [CE 87.2]\n", encoding="utf-8")
            salida = io.StringIO()
            with mock.patch.object(norma, "RAIZ", raiz), contextlib.redirect_stdout(salida):
                norma.cobertura(self.PRECEPTOS, faltan=False, rango="87")
        self.assertIn("Apartados citados del rango 87: 2/2", salida.getvalue())


class CitasDeCadaLey(unittest.TestCase):
    """El intérprete de citas de `--ley`: la Constitución y la Ley del IRPF citan distinto."""

    def test_el_irpf_cita_articulos_con_bis_y_letras(self):
        ley = norma.LEYES["IRPF"]
        self.assertEqual(ley.citas_de("ver [LIRPF 93.1]"), ["93.1"])
        self.assertEqual(ley.citas_de("[LIRPF 61 bis.2]"), ["61bis.2"])
        self.assertEqual(ley.citas_de("ver [LIRPF 95ter.4]"), ["95ter.4"])
        self.assertEqual(ley.citas_de("[LIRPF 89.1.1.ª]"), ["89.1"])
        self.assertEqual(ley.citas_de("[LIRPF DT38, párrafo tercero]"), ["DT38"])
        self.assertEqual(ley.citas_de("[LIRPF DA33.7] y [LIRPF 96.2]"), ["DA33.7", "96.2"])

    def test_la_constitucion_ignora_los_corchetes_del_irpf(self):
        self.assertEqual(norma.LEYES["CE"].citas_de("[LIRPF 93.1]"), [])
        self.assertEqual(norma.LEYES["CE"].citas_de("[CE 87.1]"), ["87.1"])


class Encabezados(unittest.TestCase):
    """Los dos textos del BOE rotulan distinto: la Constitución, «Artículo 167»; la Ley del IRPF,
    «Artículo 17. Rendimientos íntegros del trabajo.»."""

    def test_la_clave_de_un_articulo_sin_titulo(self):
        self.assertEqual(norma.clave_de_articulo("167"), "167")

    def test_la_clave_de_un_articulo_con_titulo_y_con_bis(self):
        self.assertEqual(norma.clave_de_articulo("17. Rendimientos íntegros del trabajo."), "17")
        self.assertEqual(norma.clave_de_articulo("61 bis. Reducciones."), "61bis")

    def test_los_ordinales_de_las_disposiciones(self):
        self.assertEqual(norma.ordinal_de("cuarta"), "4")
        self.assertEqual(norma.ordinal_de(""), "")
        self.assertEqual(norma.ordinal_de("decimonovena"), "19")
        self.assertEqual(norma.ordinal_de("vigésima primera"), "21")
        self.assertEqual(norma.ordinal_de("trigésimo segunda"), "32")   # concordancia del BOE
        self.assertIsNone(norma.ordinal_de("enésima"))


class LeyDelIRPF(unittest.TestCase):
    """La ley del registro: su texto, su manifiesto y el rango que se comprueba."""

    def test_el_manifiesto_va_por_identificador_de_la_norma(self):
        ley = norma.LEYES["IRPF"]
        self.assertEqual(norma.ruta_manifiesto(ley.norma).name, "BOE-A-2006-20764.tsv")

    def test_las_dos_leyes_se_comprueban_enteras(self):
        # `comprobar.sh` no recorta el IRPF a los artículos: con rango None se mide la ley entera,
        # disposiciones adicionales, transitorias, derogatorias y finales incluidas.
        self.assertIsNone(norma.LEYES["IRPF"].rango)
        self.assertIsNone(norma.LEYES["CE"].rango)

    def test_el_irpf_tiene_apartados_en_las_disposiciones(self):
        apartados = [a for p in norma.leer(norma.LEYES["IRPF"].norma) for a in p.apartados()]
        disposiciones = [a for a in apartados if not a.split(".")[0].isdigit()]
        self.assertGreater(len(disposiciones), 300)
        self.assertIn("DA60.1", disposiciones)
        self.assertIn("DF8.2", disposiciones)

    def test_una_ley_desconocida_lo_dice(self):
        with self.assertRaises(SystemExit):
            norma.ley_de("LOTK")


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
