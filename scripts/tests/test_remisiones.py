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


if __name__ == "__main__":
    unittest.main()
