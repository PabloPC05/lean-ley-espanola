"""Tests de `scripts/norma.py`: con normas de mentira en directorios temporales y con las
dieciocho de `fuentes/es/`, que no rotulan el Markdown igual."""
import contextlib
import io
import re
import sys
import tempfile
import textwrap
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

    def test_la_cobertura_separa_lo_ejecutable_de_lo_no_formalizado(self):
        # Sin esta separación, tres apartados citados y dos de ellos «no formalizado» darían un
        # «100 %» que no dice nada de lo que hay formalizado con reglas comprobables.
        codigo, salida = self.cobertura(
            "-- [CE 87.1] [CE 87.2]\n-- [CE 88] no formalizado: proclama un valor sin regla.\n",
            self.PRECEPTOS, True)
        self.assertEqual(codigo, 0)
        self.assertIn("Apartados citados: 3/3", salida)
        self.assertIn("formalizados ejecutables: 2/3 (67 %)", salida)
        self.assertIn("citados como no formalizado: 1/3 (33 %)", salida)


class RegistroDeLeyes(unittest.TestCase):
    """El registro de `LEYES` es la única lista de leyes formalizadas: de ahí la sacan
    `comprobar.sh` y la integración continua."""

    def claves(self, modulo: str) -> list[str]:
        return [ley.clave for ley in norma.leyes_de_modulo(modulo)]

    def test_sin_modulo_salen_todas_en_orden(self):
        self.assertEqual(self.claves(""), ["CE", "IRPF"])
        self.assertEqual(self.claves("LeyEspanola"), ["CE", "IRPF"])

    def test_cada_modulo_solo_cuenta_para_su_ley(self):
        self.assertEqual(self.claves("LeyEspanola.CE.TituloIII.Leyes"), ["CE"])
        self.assertEqual(self.claves("LeyEspanola.IRPF.Gestion"), ["IRPF"])
        self.assertEqual(self.claves("LeyEspanola.Pruebas.AdversarialesIRPF"), ["IRPF"])

    def test_el_vocabulario_compartido_cuenta_para_todas(self):
        self.assertEqual(self.claves("LeyEspanola.Nucleo.Votacion"), ["CE", "IRPF"])

    def test_cada_ley_dice_como_se_comprueban_sus_remisiones(self):
        self.assertEqual(norma.LEYES["CE"].remisiones, "lean")
        self.assertEqual(norma.LEYES["IRPF"].remisiones, "lean")

    def ejecutar(self, *args: str) -> list[str]:
        salida = io.StringIO()
        with mock.patch.object(sys, "argv", ["norma.py", *args]), \
                contextlib.redirect_stdout(salida):
            self.assertEqual(norma.main(), 0)
        return salida.getvalue().splitlines()

    def test_el_subcomando_leyes_da_una_clave_por_linea(self):
        self.assertEqual(self.ejecutar("leyes"), ["CE", "IRPF"])
        self.assertEqual(self.ejecutar("leyes", "--ley", "IRPF"), ["IRPF"])
        self.assertEqual(self.ejecutar("leyes", "--modulo", "LeyEspanola.IRPF.Gestion"), ["IRPF"])

    def test_el_subcomando_leyes_con_detalle_da_clave_modulos_y_remisiones(self):
        campos = [linea.split("\t") for linea in self.ejecutar("leyes", "--detalle")]
        self.assertEqual(campos, [["CE", "LeyEspanola/CE", "lean"],
                                  ["IRPF", "LeyEspanola/IRPF", "lean"]])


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

    def test_los_numeros_en_palabras_de_las_normas_largas(self):
        self.assertEqual(norma.numero_de("cuarenta y uno"), "41")
        self.assertEqual(norma.numero_de("doscientos veintisiete"), "227")   # LOPJ, LOREG
        self.assertEqual(norma.numero_de("22 quáter"), "22quater")
        self.assertEqual(norma.numero_de("75 bis"), "75bis")
        # «diez y once» son los artículos 10 y 11 de una lista, no el 21.
        self.assertNotEqual(norma.numero_de("diez y once"), "21")

    def test_los_ordinales_de_las_disposiciones(self):
        self.assertEqual(norma.ordinal_de("cuarta"), "4")
        self.assertEqual(norma.ordinal_de(""), "")
        self.assertEqual(norma.ordinal_de("decimonovena"), "19")
        self.assertEqual(norma.ordinal_de("vigésima primera"), "21")
        self.assertEqual(norma.ordinal_de("vigesimoprimera"), "21")     # de una sola palabra
        self.assertEqual(norma.ordinal_de("trigésimo segunda"), "32")   # concordancia del BOE
        self.assertEqual(norma.ordinal_de("única"), "")                 # «Disposición final única»
        self.assertIsNone(norma.ordinal_de("enésima"))

    def test_el_rango_de_un_encabezado_en_plural(self):
        self.assertEqual(norma._clave_y_rango("279 a 291."), ("279", "291"))
        self.assertEqual(norma._clave_y_rango("61 bis. Reducciones."), ("61bis", None))


class EncabezadosEspeciales(unittest.TestCase):
    """El Markdown del BOE no es regular de una norma a otra. Cada rotulación rara de
    `fuentes/es/` tiene aquí su caso mínimo."""

    def leer(self, markdown: str) -> list[norma.Precepto]:
        with tempfile.TemporaryDirectory() as tmp:
            f = Path(tmp) / "falsa.md"
            f.write_text(textwrap.dedent(markdown).lstrip("\n"), encoding="utf-8")
            return norma.leer(f)

    def test_una_formula_en_mitad_del_articulo_se_queda_en_su_cuerpo(self):
        # Texto refundido de Haciendas Locales: «### PIVA<sub>t</sub> = …» dentro del art. 116.
        preceptos = self.leer("""
            ###### Artículo 116. Alcance de la cesión.

            2\\. La imputación se determinará en los siguientes términos:

            ### PIVA<sub>t</sub> = 0,017897 x RLIVA<sub>t</sub>

            Representando:

            El término RLIVA el rendimiento cedido.

            ###### Artículo 117. Otro.
            """)
        self.assertEqual([p.clave for p in preceptos], ["116", "117"])
        self.assertIn("0,017897", preceptos[0].texto)
        self.assertIn("Representando", preceptos[0].texto)

    def test_una_subseccion_cierra_el_precepto_sin_colarse_dentro(self):
        preceptos = self.leer("""
            ###### Artículo 19. Recurso contencioso.

            1\\. Las ordenanzas regirán durante el plazo previsto.

            ##### Subsección 1.ª Hecho imponible

            ###### Artículo 20. Hecho imponible.

            1\\. Las entidades locales podrán establecer tasas.
            """)
        self.assertEqual([p.clave for p in preceptos], ["19", "20"])
        self.assertNotIn("Subsección", preceptos[0].texto)
        self.assertIn("podrán establecer tasas", preceptos[1].texto)

    def test_un_libro_no_entra_en_el_cuerpo_del_articulo_anterior(self):
        preceptos = self.leer("""
            ###### Artículo 103.

            2\\. Los Jueces de Paz cesarán por el transcurso de su mandato.

            # LIBRO II. DEL GOBIERNO DEL PODER JUDICIAL

            ## TÍTULO I. De los órganos de Gobierno

            ###### Artículo 104.

            El Poder Judicial se organiza con arreglo a la unidad.
            """)
        self.assertNotIn("LIBRO", preceptos[0].texto)
        self.assertEqual(preceptos[1].titulo, "I")

    def test_el_titulo_entre_comillas_cuenta_como_titulo(self):
        # Ley 40/2015: «## «TÍTULO V. De la iniciativa legislativa…», del texto reformado.
        preceptos = self.leer("""
            ## TÍTULO III. Del Gobierno y la Administración

            ###### Artículo 98. El Gobierno.

            El Gobierno dirige la política interior y exterior.

            ## «TÍTULO V. De la iniciativa legislativa

            ###### Artículo 26. Del control.
            """)
        self.assertEqual(preceptos[0].titulo, "III")
        self.assertEqual(preceptos[-1].titulo, "V")

    def test_un_rotulo_entero_en_mayusculas_cierra_el_precepto(self):
        # RD 439/2007: el «### REGLAMENTO DEL IMPUESTO…» que sigue a las disposiciones del RD.
        preceptos = self.leer("""
            ###### Disposición final segunda. Entrada en vigor.

            El Reglamento entrará en vigor el día siguiente.

            ### REGLAMENTO DEL IMPUESTO SOBRE LA RENTA

            ###### Artículo 1. Objeto.
            """)
        self.assertEqual([p.clave for p in preceptos], ["DF2", "1"])
        self.assertNotIn("REGLAMENTO", preceptos[0].texto)

    def test_un_encabezado_en_plural_cubre_la_serie_de_articulos(self):
        # LOPJ: «###### Artículos 107 a 148.» bajo el que el BOE no repite cada artículo.
        preceptos = self.leer("""
            ###### Artículos 107 a 148.

            **(Derogados)**

            ## TÍTULO III. De otro.
            """)
        self.assertEqual(preceptos[0].clave, "107")
        self.assertEqual(preceptos[0].rango_hasta, "148")
        self.assertIn("Derogados", preceptos[0].texto)


class NormasReales(unittest.TestCase):
    """`norma.leer` sobre las dieciocho normas de `fuentes/es/`, no solo sobre la CE y el IRPF."""

    def leer(self, fichero: str) -> dict[str, norma.Precepto]:
        return {p.clave: p for p in norma.leer(norma.RAIZ / "fuentes/es" / fichero)}

    def test_todas_las_normas_de_fuentes_se_leen_con_claves_citables(self):
        ficheros = sorted((norma.RAIZ / "fuentes/es").glob("BOE-*.md"))
        self.assertGreaterEqual(len(ficheros), 18)
        citable = re.compile(r"^(?:\d+(?:bis|ter|quater|quinquies|sexies|septies|octies|nonies|"
                             r"decies|undecies|duodecies|terdecies|quaterdecies|quindecies|sexdecies|septendecies|"
                             r"octodecies|novodecies|vicies)?\d*|unico|D[ATDF]\d*)$")
        for f in ficheros:
            preceptos = norma.leer(f)
            self.assertTrue(preceptos, f.name)
            for p in preceptos:
                self.assertRegex(p.clave, citable, f.name)
                self.assertNotIn("  ", p.clave, f.name)

    def test_la_formula_de_una_tasa_no_parte_el_articulo(self):
        # Texto refundido de Haciendas Locales (BOE-A-2004-4214): la fórmula de la PIVA está en
        # mitad del art. 116 y, leída como encabezado, partía el artículo y perdía su apartado 3.
        trlhl = self.leer("BOE-A-2004-4214.md")
        self.assertEqual(trlhl["116"].apartados(), ["116.1", "116.2"])
        self.assertIn("0,017897", trlhl["116"].texto)
        self.assertIn("PIVA<sub>t</sub> <sup>p</sup>", trlhl["138"].texto)

    def test_la_subseccion_no_cierra_el_articulo_que_la_sigue(self):
        for fichero, antes, despues in (("BOE-A-2004-4214.md", "19", "20"),
                                        ("BOE-A-2015-10566.md", "18", "19")):
            preceptos = self.leer(fichero)
            self.assertTrue(preceptos[antes].texto, fichero)
            self.assertTrue(preceptos[despues].texto, fichero)
            for p in preceptos.values():
                self.assertNotIn("Subsección", p.texto, f"{fichero} {p.clave}")

    def test_el_reglamento_del_congreso_conserva_las_rubricas_de_sus_articulos(self):
        # «#### Sección *1.ª*. …» y «##### II. Debates de totalidad en el Pleno.» (BOE-A-1982-5196).
        rc = self.leer("BOE-A-1982-5196.md")
        self.assertIn("II. Debates de totalidad en el Pleno", rc["111"].texto)
        self.assertEqual(rc["111"].seccion, 1)
        self.assertEqual(rc["111"].apartados(), ["111.1", "111.2", "111.3", "111.4"])

    def test_la_lopj_lee_sus_libros_y_sus_articulos_derogados_en_bloque(self):
        lopj = self.leer("BOE-A-1985-12666.md")
        self.assertIn("22quater", lopj)            # «Artículo 22 quáter.»
        self.assertIn("61quater", lopj)
        self.assertEqual(lopj["104"].titulo, "I")   # bajo «# LIBRO II», su título primero
        self.assertEqual(lopj["107"].rango_hasta, "148")
        self.assertIn("Derogados", lopj["107"].texto)
        for p in lopj.values():
            self.assertNotIn("LIBRO", p.texto, p.clave)

    def test_la_ley_40_2015_lee_sus_disposiciones_y_su_titulo_entre_comillas(self):
        lrjsp = self.leer("BOE-A-2015-10566.md")
        self.assertIn("DA21", lrjsp)               # «Disposición adicional vigesimoprimera.»
        self.assertEqual(lrjsp["DA21"].titulo, None)
        for p in lrjsp.values():
            self.assertFalse(any(l.startswith("## «TÍTULO") for l in p.lineas), p.clave)

    def test_las_claves_citables_de_la_ce_y_el_irpf_son_las_del_manifiesto(self):
        # El lector es el mismo para las dieciocho normas, pero las claves citables de las dos
        # formalizadas son las que fijan las citas `[CE …]` y `[LIRPF …]`: tienen que seguir siendo
        # exactamente las del manifiesto de huellas, sin claves nuevas ni perdidas.
        for clave in ("CE", "IRPF"):
            ley = norma.LEYES[clave]
            leidas = set(norma.textos_por_apartado(norma.leer(ley.norma)))
            manifiesto = set(norma.leer_manifiesto(norma.ruta_manifiesto(ley.norma)))
            self.assertEqual(leidas, manifiesto, clave)
        ce = norma.leer(norma.LEYES["CE"].norma)
        self.assertEqual([p.clave for p in ce[:2]], ["1", "2"])
        self.assertEqual(ce[0].titulo, "preliminar")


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
