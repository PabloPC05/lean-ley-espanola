"""Tests unitarios deterministas del pipeline de deducciones autonómicas (sin llamadas a LLM)."""
from __future__ import annotations

import copy
import sys
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "pipeline"))

import aeat  # noqa: E402
import boe_2025  # noqa: E402
import comun  # noqa: E402
import modelo  # noqa: E402
import test_diferencial  # noqa: E402
import validar  # noqa: E402


class TestEmparejamientoAEAT(unittest.TestCase):
    def test_extraer_multiples_articulos_y_disposiciones(self):
        texto = (
            "Manual práctico de Renta 2025\n"
            "Normativa: Arts. 4.Uno.a) y 4.Dos y Disposición transitoria tercera "
            "de la Ley 13/1997, de 23 de diciembre\n"
        )
        refs, lineas = aeat.extraer_referencias_normativa(texto)
        self.assertEqual(len(lineas), 1)
        self.assertIn("4.Uno", refs)
        self.assertIn("4.Dos", refs)
        self.assertIn("DT3", refs)

    def test_extraer_articulo_con_guion_y_sufijo_latino(self):
        texto = "Normativa: Art. 612-1 y Art. 14 novodecies del Código Tributario\n"
        refs, _ = aeat.extraer_referencias_normativa(texto)
        self.assertIn("612-1", refs)
        self.assertIn("14novodecies", refs)

    def test_emparejar_n_a_m_galicia_y_balears_sin_perdidas(self):
        for clave in ("galicia", "balears"):
            c = aeat.cruce_aeat(clave)
            self.assertIsNotNone(c.ruta)
            self.assertEqual(c.paginas_sin_emparejar, [], f"{clave}: páginas AEAT perdidas")
            self.assertGreater(c.total_paginas, 20)
            self.assertIsNotNone(c.sha256)
            self.assertIsNotNone(c.fecha_archivo)
        # Galicia 5.Tres recibe 2 páginas AEAT (N-a-1)
        cg = aeat.cruce_aeat("galicia")
        self.assertEqual(len(cg.por_unidad["5.Tres"]), 2)


class TestDiferencialPythonLean(unittest.TestCase):
    def test_modulo_diferencial_al_dia_con_python(self):
        contenido, n_checks = test_diferencial.generar_texto()
        self.assertGreaterEqual(n_checks, 100)
        self.assertTrue(test_diferencial.DESTINO.exists())
        self.assertEqual(
            test_diferencial.DESTINO.read_text(encoding="utf-8"),
            contenido,
            "LeyEspanola/Pruebas/DiferencialFichaDeduccion.lean está desactualizado; "
            "ejecuta `python3 pipeline/test_diferencial.py --generar`",
        )

    def test_reparto_cotitulares_y_fija_con_base(self):
        f = modelo.Ficha(tipo="fija", importeBase=250_00, porUnidad=250_00, prorratea=True)
        self.assertEqual(f.importe(modelo.Situacion(unidades=3)), 1000_00)
        self.assertEqual(f.importe(modelo.Situacion(unidades=3, compartida=True)), 500_00)
        self.assertEqual(f.importe(modelo.Situacion(unidades=3, cotitulares=3)), 333_33)


class TestBlindajeVigencia2025(unittest.TestCase):
    def test_detecta_mencion_2026_en_texto(self):
        als = comun.alertas_vigencia_2025("1. Para el ejercicio fiscal de 2026 se deduce 400 €.")
        self.assertTrue(als)
        als2 = comun.alertas_vigencia_2025("Con efectos desde el 1 de enero de 2026 se aplica.")
        self.assertTrue(als2)

    def test_distingue_ley_2025_publicada_en_boe_2026_de_reforma_2026(self):
        # Ley 5/2025 con Ref. BOE-A-2026-3385 en nota al pie: NO es una reforma de 2026
        nota_2025 = "> <small>Se añade por el art. 2 de la Ley 5/2025, de 23 de diciembre. Ref. BOE-A-2026-3385</small>"
        self.assertEqual(comun.alertas_vigencia_2025("Deducción de 100 euros.\n" + nota_2025), [])
        # Ley 4/2026 en nota al pie: SÍ es una reforma de 2026
        nota_2026 = "> <small>Se modifica por la disposición final 67.1 de la Ley 4/2026, de 11 de junio. Ref. BOE-A-2026-15579</small>"
        self.assertTrue(comun.alertas_vigencia_2025("Deducción de 100 euros.\n" + nota_2026))

    def test_seleccionar_version_corte_boe(self):
        xml = ET.fromstring(
            "<bloque>"
            '<version fecha_vigencia="20230101"><p>v2023</p></version>'
            '<version fecha_vigencia="20250101"><p>v2025</p></version>'
            '<version fecha_vigencia="20260101"><p>v2026</p></version>'
            "</bloque>"
        )
        v = boe_2025.seleccionar_version_en_fecha(xml, "20251231")
        self.assertIsNotNone(v)
        self.assertEqual(v.attrib["fecha_vigencia"], "20250101")
        # Bloque creado en 2026 no existe al corte 2025-12-31
        xml26 = ET.fromstring('<bloque><version fecha_vigencia="20260401"><p>v2026</p></version></bloque>')
        self.assertIsNone(boe_2025.seleccionar_version_en_fecha(xml26, "20251231"))


class TestValidadorEstrictoYDisparadores(unittest.TestCase):
    def _ficha_base_galicia_5_ocho(self) -> dict:
        return {
            "articulo": "5.Ocho",
            "deducciones": [{
                "id": "nuevasTecnologiasTest",
                "nombre": "Nuevas tecnologías",
                "apartados": ["5.Ocho"],
                "encaja": True,
                "motivo_no_encaja": None,
                "cuantia": {
                    "tipo": "porcentual",
                    "porcentaje": 30,
                    "tope_individual": 100,
                },
                "limite_renta": None,
                "se_prorratea": False,
                "grupo_exclusion": None,
                "incompatible_con": [],
                "arrastre_ejercicios": None,
                "condiciones": [],
                "incrementos": [],
                "requisitos": ["Alta en líneas de alta velocidad."],
                "evidencias": [
                    {"campo": "cuantia.porcentaje", "literal": "30 % de las cantidades satisfechas"},
                    {"campo": "cuantia.tope_individual", "literal": "límite máximo de 100 euros"},
                ],
                "dudas": [],
            }],
            "apartados_no_formalizados": [],
        }

    def test_rechaza_campo_ajeno_al_tipo_y_evidencia_prestada(self):
        ficha = self._ficha_base_galicia_5_ocho()
        # Quitar evidencia propia de tope_individual aunque 100 esté en otra evidencia o en el texto
        ficha_sin_ev = copy.deepcopy(ficha)
        ficha_sin_ev["deducciones"][0]["evidencias"] = [
            {"campo": "cuantia.porcentaje", "literal": "30 % de las cantidades satisfechas"}
        ]
        fallos = validar.validar_articulo("galicia", ficha_sin_ev, set())
        self.assertTrue(any("cuantia.tope_individual" in x for x in fallos))

        # Campo porcentual dentro de fija
        ficha_fija = copy.deepcopy(ficha)
        ficha_fija["deducciones"][0]["cuantia"] = {
            "tipo": "fija", "por_unidad": 100, "tope_por_unidad": 100
        }
        fallos2 = validar.validar_articulo("galicia", ficha_fija, set())
        self.assertTrue(any("tope_por_unidad" in x and "no aplica" in x for x in fallos2))

    def test_disparadores_lexicos_detectan_omisiones_y_aceptan_justificacion(self):
        # 5.Once menciona «prorrateará» y «tres ejercicios siguientes» e «incompatible»
        ficha_vacia = {
            "articulo": "5.Once",
            "deducciones": [{
                "id": "invMabTest", "nombre": "MAB", "apartados": ["5.Once.1"],
                "encaja": True, "cuantia": {"tipo": "porcentual", "porcentaje": 15},
                "se_prorratea": False, "reparto_ejercicios": 1,
                "incompatible_con": [], "arrastre_ejercicios": None,
                "condiciones": [], "incrementos": [], "requisitos": [], "evidencias": [],
            }],
            "apartados_no_formalizados": [],
        }
        als = validar.detectar_disparadores_lexicos("galicia", ficha_vacia)
        nombres = {a["disparador"] for a in als}
        self.assertIn("prorrateo", nombres)
        self.assertIn("arrastre_plurianual", nombres)
        self.assertIn("incompatibilidad", nombres)

        # Al rellenar reparto_ejercicios=4 e incompatible_con=["5.Nueve", "5.Diez"], desaparecen
        ficha_llena = copy.deepcopy(ficha_vacia)
        ficha_llena["deducciones"][0]["reparto_ejercicios"] = 4
        ficha_llena["deducciones"][0]["incompatible_con"] = ["5.Nueve", "5.Diez"]
        als2 = validar.detectar_disparadores_lexicos("galicia", ficha_llena)
        self.assertEqual({a["disparador"] for a in als2}, set())


if __name__ == "__main__":
    unittest.main()
