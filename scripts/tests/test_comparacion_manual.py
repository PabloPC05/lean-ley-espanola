"""El comparador del módulo generado de Galicia con la versión hecha a mano (átomo E1 del pipeline).

Ejecuta `pipeline/comparar_manual.py` de verdad: genera el módulo Lean de comparación, lo compila,
evalúa las dos formalizaciones con las mismas entradas de contribuyente y escribe el informe. Las
comprobaciones que fijan el resultado son las de las deducciones que hoy coinciden (el art. 5.Dos al
completo): si el pipeline deja de reproducir la versión a mano ahí, este test falla.
"""
from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "pipeline"))

import comparar_manual  # noqa: E402
from modelo import Situacion  # noqa: E402


class TestModuloDeComparacion(unittest.TestCase):
    """El fichero Lean generado y su contenido, sin compilar."""

    def test_modulo_lean_al_dia(self):
        contenido, n = comparar_manual.generar_texto()
        self.assertGreater(n, 500, "la comparación tiene que cubrir muchos casos")
        self.assertTrue(comparar_manual.DESTINO.exists(),
                        "falta el módulo Lean de comparación; ejecuta pipeline/comparar_manual.py")
        self.assertEqual(
            comparar_manual.DESTINO.read_text(encoding="utf-8"), contenido,
            "LeyEspanola/Pruebas/ComparacionGaliciaManual.lean está desactualizado; "
            "ejecuta `python3 pipeline/comparar_manual.py`",
        )

    def test_generacion_determinista(self):
        a, n1 = comparar_manual.generar_texto()
        b, n2 = comparar_manual.generar_texto()
        self.assertEqual((a, n1), (b, n2))

    def test_el_impresor_solo_depende_del_modulo_generado(self):
        # El impresor vive fuera de LeyEspanola/ para que `lake build` no ejecute nada.
        self.assertFalse(str(comparar_manual.IMPRESOR).startswith(str(RAIZ / "LeyEspanola")))
        self.assertIn("filasComparacion", comparar_manual.IMPRESOR.read_text(encoding="utf-8"))


class TestEntradasDeContribuyente(unittest.TestCase):
    """Las entradas: los casos existentes y los bordes de cada cifra, ±1 céntimo."""

    @classmethod
    def setUpClass(cls):
        cls.fichas = comparar_manual.fichas_json()

    def _entrada(self, generado: str) -> dict:
        return next(e for e in comparar_manual.MAPA if e["generado"] == generado)

    def test_borde_del_umbral_de_renta_por_los_dos_tramos(self):
        # 22.000 € y 22.000,01 € son cantidades contiguas: cada tramo compara el suyo y el céntimo de
        # fuera es el primero del tramo vecino.
        alta = comparar_manual.entradas(
            self._entrada("nacimientoOAdopcionHijosRentaAlta"), self.fichas)
        baja = comparar_manual.entradas(
            self._entrada("nacimientoOAdopcionHijosRentaBaja"), self.fichas)
        bases_alta = {s.baseImponible for s in alta}
        bases_baja = {s.baseImponible for s in baja}
        self.assertIn(22000_01, bases_alta)   # primer céntimo del tramo alto
        self.assertNotIn(22000_00, bases_alta)
        self.assertIn(22000_00, bases_baja)   # último céntimo del tramo bajo
        self.assertNotIn(22000_01, bases_baja)
        self.assertIn(21999_99, bases_baja)   # umbral −1 céntimo

    def test_borde_del_tope_y_de_la_base_maxima(self):
        # El 30 % con tope de 400 € cambia de rama en 1.333,34 €; la base máxima de 9.000 €, en sus
        # dos céntimos.
        cuidado = {s.gasto for s in comparar_manual.entradas(
            self._entrada("cuidadoHijosMenoresVariantes"), self.fichas)}
        for g in (1333_33, 1333_34, 1333_35):
            self.assertIn(g, cuidado)
        eficiencia = {s.gasto for s in comparar_manual.entradas(
            self._entrada("obrasMejoraEficienciaEnergetica"), self.fichas)}
        for g in (8999_99, 9000_00, 9000_01):
            self.assertIn(g, eficiencia)

    def test_bordes_de_los_datos_del_colectivo(self):
        alquiler = comparar_manual.entradas(
            self._entrada("alquilerViviendaHabitualVariantes"), self.fichas)
        edades = {s.edad for s in alquiler}
        self.assertTrue({34, 35} <= edades, edades)  # el límite son 35 años cumplidos
        self.assertNotIn(36, edades)                 # por encima no hay derecho en esta ficha
        grados = {s.gradoDiscapacidad for s in alquiler}
        self.assertTrue({32, 33} <= grados, grados)
        self.assertTrue(any(s.compartida for s in alquiler), "falta el reparto entre titulares")
        self.assertTrue(any(s.conjunta for s in alquiler), "falta la tributación conjunta")

    def test_una_unidad_y_dos_cotitulares_como_mucho(self):
        # La versión a mano solo modela el reparto entre dos y una cuantía por declaración.
        for e in comparar_manual.MAPA:
            for s in comparar_manual.entradas(e, self.fichas):
                self.assertEqual(s.unidades, 1, e["generado"])
                self.assertLessEqual(s.cotitulares, 2, e["generado"])
                self.assertGreaterEqual(s.hijos, e.get("min_hijos", 0), e["generado"])


class TestInforme(unittest.TestCase):
    """El informe escrito por el harness: cobertura y divergencias."""

    @classmethod
    def setUpClass(cls):
        cls.rc = comparar_manual.main([])
        cls.texto = comparar_manual.INFORME.read_text(encoding="utf-8")
        cls.filas = comparar_manual.evaluar()

    def test_el_harness_termina_y_escribe_el_informe(self):
        self.assertEqual(self.rc, 0)
        self.assertTrue(comparar_manual.INFORME.exists())
        self.assertIn("# Galicia: el módulo generado frente a la versión hecha a mano", self.texto)

    def test_evalua_las_dos_formalizaciones_en_las_mismas_entradas(self):
        self.assertGreater(len(self.filas), 500)
        for f in self.filas:
            self.assertIsInstance(f["generado"], int)
            self.assertIsInstance(f["manual"], int)
            self.assertGreaterEqual(f["generado"], 0)
            self.assertGreaterEqual(f["manual"], 0)

    def test_cubre_las_deducciones_del_mapa(self):
        for e in comparar_manual.MAPA:
            self.assertIn(e["deduccion"], self.texto, e["deduccion"])
        self.assertIn(f"Deducciones comparadas: {len(comparar_manual.MAPA)}", self.texto)

    def test_el_art_5_dos_reproduce_la_version_a_mano(self):
        # Nacimiento o adopción: sus nueve fichas coinciden hoy en todas las entradas comparadas.
        nacimiento = [f for f in self.filas if f["deduccion"].startswith("5.Dos")]
        self.assertEqual(len({f["deduccion"] for f in nacimiento}), 9)
        self.assertTrue(nacimiento)
        div = [f for f in nacimiento if f["generado"] != f["manual"]]
        self.assertEqual(div, [], f"el art. 5.Dos diverge de la versión a mano: {div[:3]}")

    def test_toda_divergencia_aparece_en_el_informe(self):
        div = [f for f in self.filas if f["generado"] != f["manual"]]
        seccion = self.texto.split("## Divergencias", 1)[1].split("## Fichas generadas", 1)[0]
        for f in div:
            self.assertIn(f"**{f['entrada']}**", seccion)
        entradas = re.findall(r"^- \*\*(.+?)\*\*: a mano ", seccion, re.MULTILINE)
        self.assertEqual(len(entradas), len(div))


if __name__ == "__main__":
    unittest.main()
