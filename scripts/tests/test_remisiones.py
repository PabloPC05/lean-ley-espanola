"""Tests de `scripts/remisiones.py` con una norma y un registro de mentira."""
import contextlib
import dataclasses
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


def ley_falsa(raiz: Path, ley: str = "CE", texto: str = NORMA_FALSA) -> norma.Ley:
    """La ley de verdad del registro, con su texto apuntando a la norma de mentira."""
    (raiz / "fuentes/es").mkdir(parents=True, exist_ok=True)
    norma_falsa = raiz / "fuentes/es/FALSA.md"
    norma_falsa.write_text(texto, encoding="utf-8")
    return dataclasses.replace(norma.LEYES[ley], norma=norma_falsa)


class Registro(unittest.TestCase):
    """`generar_lean` valida el registro contra el texto de la norma: aquí, una norma de mentira."""

    def generar(self, filas: str, ley: str = "CE") -> tuple[object, str, str]:
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = ley_falsa(raiz, ley)
            (raiz / "fuentes/remisiones").mkdir(parents=True, exist_ok=True)
            (raiz / f"fuentes/remisiones/{ley}.tsv").write_text(
                "apartado\ttipo\tfragmento\tnorma_vigente\tnota\n" + filas, encoding="utf-8")
            salida, errores = io.StringIO(), io.StringIO()
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {ley: falsa}), \
                    contextlib.redirect_stdout(salida), contextlib.redirect_stderr(errores):
                generado = remisiones.generar_lean(falsa)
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

    def test_el_mapa_de_la_ce_cita_los_articulos_por_su_numero(self):
        generado, errores, _ = self.generar("1.1\tley\tLa ley regulará el procedimiento\t\t\n")
        self.assertEqual(errores, "")
        contenido, _, _ = generado
        self.assertIn("namespace LeyEspanola.CE.Remisiones", contenido)
        self.assertIn("import LeyEspanola.CE.Estructura", contenido)
        self.assertIn("  | articulo (n : Articulo)", contenido)
        self.assertIn("⟨.articulo 1, some 1⟩", contenido)


class LeyDelIRPF(unittest.TestCase):
    """La Ley del IRPF tiene su propio extractor y su propio registro, validado igual que el de la CE."""

    NORMA_IRPF = """---
title: "Ley de mentira del IRPF"
---

## TÍTULO PRELIMINAR

###### Artículo 1. Naturaleza del Impuesto.

El Impuesto se rige por esta Ley y, en su defecto, por la Ley 58/2003, de 17 de diciembre, General
Tributaria.

###### Artículo 2. Remisiones.

El desarrollo reglamentario se hará en los términos que reglamentariamente se establezcan.

###### Artículo 3. Menciones.

Se cita el texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones como ejemplo
de lo que es un texto refundido.
"""

    def candidatos(self) -> str:
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "fuentes/es").mkdir(parents=True)
            (raiz / "fuentes/es/IRPF.md").write_text(self.NORMA_IRPF, encoding="utf-8")
            (raiz / "fuentes/remisiones").mkdir()
            falsa = dataclasses.replace(norma.LEYES["IRPF"],
                                        norma=raiz / "fuentes/es/IRPF.md")
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(io.StringIO()):
                self.assertEqual(remisiones.candidatos(falsa), 0)
            return (raiz / "fuentes/remisiones/candidatos-IRPF.tsv").read_text(encoding="utf-8")

    def registrar(self, raiz: Path, filas: str, texto: str | None = None) -> norma.Ley:
        """La ley del IRPF de mentira con un registro revisado en `raiz`."""
        falsa = ley_falsa(raiz, "IRPF", texto or self.NORMA_IRPF)
        (raiz / "fuentes/remisiones").mkdir(parents=True, exist_ok=True)
        (raiz / "fuentes/remisiones/IRPF.tsv").write_text(
            "apartado\ttipo\tfragmento\tnorma_vigente\tnota\n" + filas, encoding="utf-8")
        return falsa

    def generar(self, filas: str, texto: str | None = None) -> tuple[object, str]:
        """`generar_lean` de la Ley del IRPF, con su norma y su registro de mentira."""
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = self.registrar(raiz, filas, texto)
            errores = io.StringIO()
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(errores):
                generado = remisiones.generar_lean(falsa)
        return generado, errores.getvalue()

    TRES_REMISIONES = (
        "1\tleyTributaria\tpor la Ley 58/2003, de 17 de diciembre, General Tributaria\t\t\n"
        "2\treglamentoEjecutivo\ten los términos que reglamentariamente se establezcan\t\t\n"
        "3\ttextoRefundido\ttexto refundido de la Ley de Regulación de los Planes y Fondos de "
        "Pensiones\t\t\n")

    NORMA_IRPF_CON_BIS = """---
title: "Ley de mentira del IRPF"
---

## TÍTULO I

###### Artículo 81 bis. Deducción por maternidad.

1\\. Reglamentariamente se regularán las condiciones para tener derecho a la práctica de esta
deducción.
"""

    def test_el_mapa_del_irpf_cita_los_preceptos_por_su_clave(self):
        generado, errores = self.generar(self.TRES_REMISIONES)
        self.assertEqual(errores, "")
        contenido, n_filas, _ = generado
        self.assertEqual(n_filas, 3)
        self.assertIn("namespace LeyEspanola.IRPF.Remisiones", contenido)
        self.assertNotIn("import LeyEspanola.CE.Estructura", contenido)
        self.assertIn("  | articulo (clave : String)", contenido)
        self.assertIn('⟨.articulo "1", none⟩', contenido)
        self.assertIn("-- [LIRPF 1]", contenido)

    def test_el_mapa_del_irpf_usa_las_claves_con_letras_del_texto(self):
        generado, errores = self.generar(
            "81bis.1\treglamentoEjecutivo\tReglamentariamente se regularán las condiciones\t\t\n",
            self.NORMA_IRPF_CON_BIS)
        self.assertEqual(errores, "")
        contenido, n_filas, _ = generado
        self.assertEqual(n_filas, 1)
        self.assertIn('⟨.articulo "81bis", some 1⟩', contenido)
        self.assertIn('preceptosQueRemitenA .reglamentoEjecutivo = ["81bis.1"]', contenido)

    def test_el_mapa_del_irpf_fija_por_teorema_los_preceptos_de_cada_tipo(self):
        generado, _ = self.generar(self.TRES_REMISIONES)
        contenido, _, _ = generado
        self.assertIn("def preceptosQueRemitenA (t : Tipo) : List String", contenido)
        self.assertIn("theorem total_remisiones : todas.length = 3 := by decide", contenido)
        self.assertIn('theorem preceptos_leyTributaria : preceptosQueRemitenA .leyTributaria '
                      '= ["1"] := by decide', contenido)
        self.assertIn('theorem preceptos_reglamentoEjecutivo : '
                      'preceptosQueRemitenA .reglamentoEjecutivo = ["2"] := by decide', contenido)
        self.assertIn('theorem preceptos_textoRefundido : preceptosQueRemitenA .textoRefundido '
                      '= ["3"] := by decide', contenido)

    def test_los_tipos_del_mapa_del_irpf_son_los_de_su_registro(self):
        generado, _ = self.generar(self.TRES_REMISIONES)
        contenido, _, _ = generado
        for tipo in remisiones.TIPOS_IRPF:
            self.assertIn(f"  | {tipo}\n", contenido)
        self.assertNotIn("  | reglamentoCamaras", contenido)

    def test_lean_escribe_el_modulo_de_cada_ley_y_el_check_lo_aprueba(self):
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = self.registrar(raiz, self.TRES_REMISIONES)
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(io.StringIO()), \
                    contextlib.redirect_stderr(io.StringIO()):
                # Sin generar: el destino no existe y `--check` no lo da por bueno.
                self.assertEqual(remisiones.lean(comprobar=True, ley=falsa), 1)
                self.assertEqual(remisiones.lean(ley=falsa), 0)
                self.assertEqual(remisiones.lean(comprobar=True, ley=falsa), 0)
            self.assertTrue((raiz / "LeyEspanola/IRPF/Remisiones.lean").exists())
            self.assertFalse((raiz / "LeyEspanola/CE/Remisiones.lean").exists())

    def test_los_candidatos_del_irpf_van_a_su_fichero(self):
        # El fichero de candidatos de la CE no se toca al extraer los del IRPF.
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            (raiz / "fuentes/es").mkdir(parents=True)
            (raiz / "fuentes/es/IRPF.md").write_text(self.NORMA_IRPF, encoding="utf-8")
            (raiz / "fuentes/remisiones").mkdir()
            falsa = dataclasses.replace(norma.LEYES["IRPF"], norma=raiz / "fuentes/es/IRPF.md")
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(io.StringIO()):
                remisiones.candidatos(falsa)
            self.assertTrue((raiz / "fuentes/remisiones/candidatos-IRPF.tsv").exists())
            self.assertFalse((raiz / "fuentes/remisiones/candidatos.tsv").exists())

    def test_el_extractor_ve_la_ley_tributaria_y_el_reglamento(self):
        tabla = self.candidatos()
        self.assertIn("\tleyTributaria\t", tabla)
        self.assertIn("\treglamentoEjecutivo\t", tabla)

    def test_una_mencion_de_paso_de_un_texto_refundido_no_es_candidata(self):
        # El art. 3 nombra un texto refundido sin remitirse a él: sin fórmula de remisión delante,
        # la mención no entra en los candidatos.
        tabla = self.candidatos()
        self.assertNotIn("\ttextoRefundido\t", tabla)
        self.assertNotIn("3\t", tabla)

    def test_el_registro_del_irpf_se_valida_igual_que_el_de_la_ce(self):
        filas = "1\tleyTributaria\tpor la Ley 58/2003, de 17 de diciembre, General Tributaria\t\t\n"
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = ley_falsa(raiz, "IRPF", self.NORMA_IRPF)
            (raiz / "fuentes/remisiones").mkdir(parents=True, exist_ok=True)
            (raiz / "fuentes/remisiones/IRPF.tsv").write_text(
                "apartado\ttipo\tfragmento\tnorma_vigente\tnota\n" + filas, encoding="utf-8")
            salida = io.StringIO()
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(salida):
                codigo = remisiones.validar(falsa)
        self.assertEqual(codigo, 0)
        self.assertIn("1 remisiones", salida.getvalue())

    def test_un_tipo_que_no_es_de_la_ley_del_irpf_se_rechaza(self):
        # «reglamentoCamaras» es un tipo de la Constitución, no de la Ley del IRPF.
        filas = "1\treglamentoCamaras\tpor la Ley 58/2003, de 17 de diciembre, General Tributaria\t\t\n"
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = ley_falsa(raiz, "IRPF", self.NORMA_IRPF)
            (raiz / "fuentes/remisiones").mkdir(parents=True, exist_ok=True)
            (raiz / "fuentes/remisiones/IRPF.tsv").write_text(
                "apartado\ttipo\tfragmento\tnorma_vigente\tnota\n" + filas, encoding="utf-8")
            errores = io.StringIO()
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stderr(errores), contextlib.redirect_stdout(io.StringIO()):
                codigo = remisiones.validar(falsa)
        self.assertEqual(codigo, 1)
        self.assertIn("tipo desconocido reglamentoCamaras", errores.getvalue())


class Citas(unittest.TestCase):
    def test_apartado_a_cita_de_lean(self):
        self.assertEqual(remisiones.precepto_lean("81.1"), "⟨.articulo 81, some 1⟩")
        self.assertEqual(remisiones.precepto_lean("166"), "⟨.articulo 166, none⟩")
        self.assertEqual(remisiones.precepto_lean("DT4.1"), '⟨.disposicion "DT4", some 1⟩')

    def test_apartado_a_cita_de_lean_por_clave_del_texto(self):
        # En la Ley del IRPF el artículo se cita por su clave: hay artículos «81bis» y «95ter».
        self.assertEqual(remisiones.precepto_lean("3.1", por_clave=True),
                         '⟨.articulo "3", some 1⟩')
        self.assertEqual(remisiones.precepto_lean("81bis", por_clave=True),
                         '⟨.articulo "81bis", none⟩')
        self.assertEqual(remisiones.precepto_lean("DA47.2", por_clave=True),
                         '⟨.disposicion "DA47", some 2⟩')


if __name__ == "__main__":
    unittest.main()
