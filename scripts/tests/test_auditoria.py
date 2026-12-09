"""Tests de `scripts/auditoria.py` con docstrings de mentira en directorios temporales."""
import contextlib
import io
import sys
import tempfile
import textwrap
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import auditoria  # noqa: E402


def notas_de(fuente: str) -> list[auditoria.Nota]:
    """Las notas que extrae el analizador de un `.lean` de mentira."""
    with tempfile.TemporaryDirectory() as tmp:
        raiz = Path(tmp)
        f = raiz / "LeyEspanola" / "Falso.lean"
        f.parent.mkdir(parents=True)
        f.write_text(textwrap.dedent(fuente).lstrip("\n"), encoding="utf-8")
        with mock.patch.object(auditoria, "RAIZ", raiz):
            return auditoria.analizar(f)


class Notas(unittest.TestCase):
    def test_interpretacion_con_su_caso_y_su_fuente(self):
        notas = notas_de("""
            namespace Falso

            /-- Interpretación: el [CE 87.1] se lee como mayoría absoluta del Congreso.
            Caso: una investidura con 176 votos de 350 cumple el apartado y con 175 no.
            Fuente: Sinopsis del art. 99, que lo glosa. -/
            def Investidura : Nat := 1

            end Falso
            """)
        self.assertEqual(len(notas), 1)
        n = notas[0]
        self.assertEqual(n.tipo, "Interpretación")
        self.assertEqual(n.declaracion, "def Investidura")
        self.assertEqual(n.citas, ["87.1"])
        self.assertTrue(n.caso.startswith("una investidura"))
        self.assertIn("Sinopsis", n.fuente)

    def test_una_nota_sin_cita_propia_hereda_las_del_docstring(self):
        # Solo los docstrings de módulo dejan de heredar: en una declaración, la cabecera del
        # docstring y su nota comparten párrafo de citas.
        notas = notas_de("""
            namespace Falso

            /-- Regla del [CE 87.1].
            Interpretación: la iniciativa de un grupo parlamentario cuenta como iniciativa.
            Caso: un grupo de diez diputados la presenta y el modelo la da por buena.
            Fuente: Sinopsis del art. 87. -/
            def Iniciativa : Nat := 1

            end Falso
            """)
        self.assertEqual(len(notas), 1)
        self.assertEqual(notas[0].tipo, "Interpretación")
        self.assertEqual(notas[0].citas, ["87.1"])


class Criterios(unittest.TestCase):
    def test_los_campos_de_una_estructura_criterios_son_notas(self):
        notas = notas_de("""
            namespace Falso

            /-- Bifurcaciones interpretativas de este módulo. -/
            structure CriteriosNormas where
              /-- Art. 87.1: ¿hace falta que el trámite dure dos meses?
              Caso: un trámite de un mes: con `true` no cumple el apartado y con `false` sí.
              Fuente: Sinopsis del art. 87, que no fija plazo. -/
              plazoDeDosMeses : Bool := true

            end Falso
            """)
        self.assertEqual(len(notas), 1)
        n = notas[0]
        self.assertEqual(n.tipo, "Criterio")
        self.assertEqual(n.declaracion, "CriteriosNormas.plazoDeDosMeses")
        self.assertEqual(n.defecto, "true")
        self.assertEqual(n.citas[0], "87.1")
        self.assertTrue(n.caso.startswith("un trámite de un mes"))
        self.assertIn("Sinopsis", n.fuente)


class NotasDeModulo(unittest.TestCase):
    """Regresión: una nota del docstring de un módulo lleva solo las citas de su párrafo, no las
    del módulo entero, que la agrupaban bajo el primer artículo citado arriba."""

    MODULO = """
        /-!
        # Módulo de mentira

        Se formaliza el catálogo de los arts. 14, 15 y 17 ([CE 14], [CE 15], [CE 17.1], [CE 30.1],
        [CE 30.2]).

        Duda: el [CE 30.3] habilita un servicio civil que el texto no define.
        Caso: un servicio civil voluntario solo se ampara en el art. 30.3.
        Fuente: Sinopsis del art. 30, que lo distingue de la prestación del apartado 2.

        Fricción: el [CE 29.1] y el [CE 77.1] nombran la misma petición con distinto régimen.
        Caso: una petición colectiva al Congreso cumple las dos a la vez.
        Fuente: Sinopsis del art. 29, que remite al art. 77.

        Simplificación: afecta al art. 18.1 y al art. 38, que se registran como datos.
        Caso: el honor del art. 18.1 no tiene regla propia sobre datos.
        Fuente: Sinopsis del art. 18, que lo glosa.
        -/

        namespace Falso

        end Falso
        """

    def setUp(self):
        self.lista = notas_de(self.MODULO)
        self.notas = {n.tipo: n for n in self.lista}

    def test_salen_las_tres_notas_del_modulo(self):
        self.assertEqual(sorted(self.notas), ["Duda", "Fricción", "Simplificación"])
        self.assertEqual(len(self.lista), 3)
        for n in self.lista:
            self.assertEqual(n.declaracion, "(módulo)")

    def test_cada_nota_lleva_solo_las_citas_de_su_parrafo(self):
        self.assertEqual(self.notas["Duda"].citas, ["30.3"])
        self.assertEqual(self.notas["Fricción"].citas, ["29.1", "77.1"])

    def test_cada_nota_cuelga_del_articulo_que_trata(self):
        self.assertEqual(self.notas["Duda"].orden[0], 30)
        self.assertEqual(self.notas["Fricción"].orden[0], 29)

    def test_sin_corchetes_se_usan_los_articulos_en_prosa(self):
        # El párrafo nombra «el art. 18.1 y el art. 38» y su Fuente la Sinopsis del art. 18: los dos
        # primeros son los que fijan el orden de la nota y su encabezado.
        self.assertEqual(self.notas["Simplificación"].citas[:2], ["18.1", "38"])

    def test_ninguna_nota_hereda_la_lista_del_modulo(self):
        for n in self.lista:
            self.assertNotIn("14", n.citas)
            self.assertNotIn("15", n.citas)


class Estados(unittest.TestCase):
    def test_la_comparacion_ignora_el_estado_de_la_compilacion(self):
        compila = "Estado de `lake build`: compila. Teoremas: 3. Casos (`example`): 4.\n"
        roto = "Estado de `lake build`: **NO COMPILA**. Teoremas: 3. Casos (`example`): 4.\n"
        self.assertEqual(auditoria.normalizar_estado(compila), auditoria.normalizar_estado(roto))
        self.assertNotEqual(auditoria.normalizar_estado(compila),
                            auditoria.normalizar_estado(compila.replace("Teoremas: 3", "Teoremas: 5")))


class Comprobacion(unittest.TestCase):
    """`--check`: 0 si el informe registrado es el que sale de los docstrings y 1 si no."""

    def comprobar(self, registrado: str, generado: str) -> int:
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "auditoria").mkdir()
            (raiz / "auditoria/CE.md").write_text(registrado, encoding="utf-8")
            with mock.patch.object(auditoria, "RAIZ", raiz), \
                    contextlib.redirect_stdout(io.StringIO()), \
                    contextlib.redirect_stderr(io.StringIO()):
                return auditoria.comprobar(generado)

    def test_el_informe_al_dia_no_falla(self):
        self.assertEqual(self.comprobar("uno\ndos\n", "uno\ndos\n"), 0)

    def test_el_informe_atrasado_falla(self):
        self.assertEqual(self.comprobar("uno\ndos\n", "uno\ntres\n"), 1)

    def test_sin_informe_el_estado_es_un_error(self):
        with tempfile.TemporaryDirectory() as tmp, \
                contextlib.redirect_stderr(io.StringIO()), \
                mock.patch.object(auditoria, "RAIZ", Path(tmp)):
            self.assertEqual(auditoria.comprobar("uno\n"), 1)


class OtraLey(unittest.TestCase):
    """La auditoría vale para cualquier ley registrada: la Ley del IRPF cita `[LIRPF …]` y su
    informe sale de sus módulos, no de los de la Constitución."""

    def test_las_citas_del_irpf_se_leen_con_su_sigla(self):
        ley = auditoria.norma.LEYES["IRPF"]
        self.assertEqual(auditoria.citas_de("ver [LIRPF 93.1] y [LIRPF 61 bis]", ley), ["93.1", "61bis"])
        self.assertEqual(auditoria.citas_de("[LIRPF DT38, párrafo tercero]", ley), ["DT38"])
        self.assertEqual(auditoria.citas_de("ver [LIRPF 89.1.1.ª]", ley), ["89.1"])

    def test_una_cita_del_irpf_no_cuenta_como_cita_constitucional(self):
        # Leídas con la ley por defecto, las citas de la Ley del IRPF no son citas de la Constitución.
        self.assertEqual(auditoria.citas_de("[LIRPF 93.1] y [LIRPF DA33]"), [])
        self.assertEqual(auditoria.citas_de("[CE 93.1]"), ["93.1"])

    def test_cada_ley_cuenta_solo_sus_modulos(self):
        ce = [str(f.relative_to(auditoria.RAIZ)) for f in auditoria.modulos_de(auditoria.LEYES["CE"])]
        irpf = [str(f.relative_to(auditoria.RAIZ)) for f in auditoria.modulos_de(auditoria.LEYES["IRPF"])]
        self.assertIn("LeyEspanola/CE/TituloIII/Leyes.lean", ce)
        self.assertNotIn("LeyEspanola/CE/TituloIII/Leyes.lean", irpf)
        self.assertIn("LeyEspanola/IRPF/Gestion.lean", irpf)
        self.assertNotIn("LeyEspanola/IRPF/Gestion.lean", ce)
        # La Constitución cuenta también el vocabulario común y sus pruebas adversariales.
        self.assertIn("LeyEspanola/Nucleo/Votacion.lean", ce)
        self.assertIn("LeyEspanola/Pruebas/AdversarialesB.lean", ce)
        self.assertIn("LeyEspanola/Pruebas/AdversarialesIRPF.lean", irpf)
        self.assertNotIn("LeyEspanola/Pruebas/AdversarialesB.lean", irpf)

    def test_el_informe_de_cada_ley_lleva_su_titulo_y_su_registro(self):
        for clave, titulo, sigla in (("CE", "de la Constitución", "CE"),
                                     ("IRPF", "de la Ley 35/2006", "LIRPF")):
            ley = auditoria.norma.LEYES[clave]
            texto = auditoria.informe([], ley, comprobar_build=False)
            self.assertIn(titulo, texto.splitlines()[0])
            self.assertIn(f"`fuentes/remisiones/{clave}.tsv`", texto)

    def test_el_check_compara_con_el_fichero_de_su_ley(self):
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "auditoria").mkdir()
            (raiz / "auditoria/IRPF.md").write_text("uno\ndos\n", encoding="utf-8")
            with mock.patch.object(auditoria, "RAIZ", raiz), \
                    contextlib.redirect_stdout(io.StringIO()), \
                    contextlib.redirect_stderr(io.StringIO()):
                self.assertEqual(auditoria.comprobar("uno\ndos\n", auditoria.norma.LEYES["IRPF"]), 0)
                self.assertEqual(auditoria.comprobar("uno\ntres\n", auditoria.norma.LEYES["IRPF"]), 1)
                # El informe de la Constitución no existe en esa raíz: es un error, no un «al día».
                self.assertEqual(auditoria.comprobar("uno\ndos\n"), 1)


if __name__ == "__main__":
    unittest.main()
