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

    CABECERA = "apartado\ttipo\tclase\tfragmento\tnorma_vigente\tnota\n"

    def validar(self, filas: str) -> tuple[int, str, str]:
        """Valida un registro del IRPF de mentira; devuelve código, salida y errores."""
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = ley_falsa(raiz, "IRPF", self.NORMA_IRPF)
            (raiz / "fuentes/remisiones").mkdir(parents=True, exist_ok=True)
            (raiz / "fuentes/remisiones/IRPF.tsv").write_text(self.CABECERA + filas, encoding="utf-8")
            salida, errores = io.StringIO(), io.StringIO()
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(salida), contextlib.redirect_stderr(errores):
                codigo = remisiones.validar(falsa)
        return codigo, salida.getvalue(), errores.getvalue()

    def test_una_remision_del_irpf_se_acepta_y_se_cuenta(self):
        codigo, salida, errores = self.validar(
            "1\tleyTributaria\tremision\tpor la Ley 58/2003, de 17 de diciembre, General Tributaria\t\t\n")
        self.assertEqual(errores, "")
        self.assertEqual(codigo, 0)
        self.assertIn("1 citas externas (remision 1, mencion 0", salida)

    def test_una_mencion_con_su_motivo_se_acepta_y_se_cuenta(self):
        codigo, salida, errores = self.validar(
            "2\treglamentoEjecutivo\tmencion\ten los términos que reglamentariamente se establezcan\t\t"
            "Mención: condición de hecho.\n")
        self.assertEqual(errores, "")
        self.assertEqual(codigo, 0)
        self.assertIn("mencion 1", salida)

    def test_una_mencion_sin_motivo_se_rechaza(self):
        codigo, _, errores = self.validar(
            "2\treglamentoEjecutivo\tmencion\ten los términos que reglamentariamente se establezcan\t\t\n")
        self.assertEqual(codigo, 1)
        self.assertIn("no dice su motivo", errores)

    def test_una_mencion_con_un_motivo_inventado_se_rechaza(self):
        codigo, _, errores = self.validar(
            "2\treglamentoEjecutivo\tmencion\ten los términos que reglamentariamente se establezcan\t\t"
            "Mención: porque sí.\n")
        self.assertEqual(codigo, 1)
        self.assertIn("no dice su motivo", errores)

    def test_una_clase_que_no_existe_se_rechaza(self):
        codigo, _, errores = self.validar(
            "1\tleyTributaria\tduda\tpor la Ley 58/2003, de 17 de diciembre, General Tributaria\t\t\n")
        self.assertEqual(codigo, 1)
        self.assertIn("clase desconocida", errores)

    def test_un_tipo_que_no_es_de_la_ley_del_irpf_se_rechaza(self):
        # «reglamentoCamaras» es un tipo de la Constitución, no de la Ley del IRPF.
        codigo, _, errores = self.validar(
            "1\treglamentoCamaras\tremision\tpor la Ley 58/2003, de 17 de diciembre, General Tributaria\t\t\n")
        self.assertEqual(codigo, 1)
        self.assertIn("tipo desconocido reglamentoCamaras", errores)

    def test_el_registro_del_irpf_se_proyecta_en_su_modulo(self):
        with tempfile.TemporaryDirectory() as tmp:
            raiz = Path(tmp)
            falsa = ley_falsa(raiz, "IRPF", self.NORMA_IRPF)
            (raiz / "fuentes/remisiones").mkdir(parents=True, exist_ok=True)
            (raiz / "fuentes/remisiones/IRPF.tsv").write_text(
                self.CABECERA
                + "2\treglamentoEjecutivo\tmencion\ten los términos que reglamentariamente se establezcan\t\t"
                  "Mención: condición de hecho.\n", encoding="utf-8")
            with mock.patch.object(remisiones, "RAIZ", raiz), \
                    mock.patch.dict(norma.LEYES, {"IRPF": falsa}), \
                    contextlib.redirect_stdout(io.StringIO()):
                self.assertEqual(remisiones.lean(ley=falsa), 0)
            leido = (raiz / "LeyEspanola/IRPF/Remisiones.lean").read_text(encoding="utf-8")
        self.assertIn('clase := .mencion, motivo := some .condicionDeHecho', leido)
        self.assertIn("namespace LeyEspanola.IRPF.Remisiones", leido)
        self.assertIn("theorem total_citas : todas.length = 1", leido)


class Motivos(unittest.TestCase):
    def test_la_nota_de_una_mencion_da_su_constructor(self):
        self.assertEqual(remisiones.motivo_de("Mención: condición de hecho."), "condicionDeHecho")
        self.assertEqual(remisiones.motivo_de("Mención: modifica o deroga otra ley. Añade una DA."),
                         "modificaOtraLey")
        self.assertIsNone(remisiones.motivo_de(""))
        self.assertIsNone(remisiones.motivo_de("Mención: porque sí."))
        self.assertIsNone(remisiones.motivo_de("una nota cualquiera"))

    def test_toda_formula_de_motivo_cabe_en_la_nota(self):
        # El texto que escribe la nota y el constructor de Lean no pueden separarse.
        for texto, constructor in remisiones.MOTIVOS.items():
            self.assertEqual(remisiones.motivo_de(f"Mención: {texto}."), constructor)


class Citas(unittest.TestCase):
    def test_apartado_a_cita_de_lean(self):
        self.assertEqual(remisiones.precepto_lean("81.1"), "⟨.articulo 81, some 1⟩")
        self.assertEqual(remisiones.precepto_lean("166"), "⟨.articulo 166, none⟩")
        self.assertEqual(remisiones.precepto_lean("DT4.1"), '⟨.disposicion "DT4", some 1⟩')

    def test_la_cita_del_irpf_lleva_el_tipo_de_disposicion(self):
        self.assertEqual(remisiones.cita_irpf_lean("5"), '⟨.articulo "5", none⟩')
        self.assertEqual(remisiones.cita_irpf_lean("81bis.1"), '⟨.articulo "81bis", some 1⟩')
        self.assertEqual(remisiones.cita_irpf_lean("DA1.2"), "⟨.disposicion .adicional 1, some 2⟩")
        self.assertEqual(remisiones.cita_irpf_lean("DD2"), "⟨.disposicion .derogatoria 2, none⟩")
        self.assertEqual(remisiones.lugar_lean("DF5"), ".disposicion .final 5")
        self.assertEqual(remisiones.lugar_lean("95ter"), '.articulo "95ter"')


if __name__ == "__main__":
    unittest.main()
