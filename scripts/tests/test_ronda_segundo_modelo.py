"""Tests deterministas de la ronda de corrección con el segundo modelo (sin red ni LLM)."""
from __future__ import annotations

import copy
import sys
import unittest
from pathlib import Path
from unittest import mock

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "pipeline"))

import ciclo  # noqa: E402


def _art() -> dict:
    return {
        "articulo": "5.Tres",
        "deducciones": [
            {"id": "g1", "nombre": "Deducción A", "encaja": True, "cuantia": 100},
            {"id": "g2", "nombre": "Deducción B", "encaja": False, "cuantia": 200},
        ],
    }


def _ctrl(objeciones: list[dict] | None) -> dict:
    return {
        "modelo": "modelo-secundario",
        "motivos_disparo": ["disparador de prueba"],
        "estado": "revisado",
        "conforme": not objeciones,
        "objeciones": objeciones or [],
        "criterios_revisados": [],
    }


ALTA_A = {"ficha": "g1", "severidad": "alta", "motivo": "la cuantía no coincide con el BOE"}
ALTA_B = {"ficha": "g2", "severidad": "alta", "motivo": "falta el límite de renta"}


class TestObjecionesGraves(unittest.TestCase):
    def test_ignora_severidad_media_y_none(self):
        ctrl = _ctrl([
            ALTA_A,
            {"ficha": "g2", "severidad": "media", "motivo": "redacción mejorable"},
            {"ficha": "g3", "severidad": None, "motivo": "sin severidad"},
        ])
        self.assertEqual(
            ciclo.objeciones_graves(ctrl),
            ["- Ficha `g1`: la cuantía no coincide con el BOE"],
        )

    def test_sin_objeciones_devuelve_lista_vacia(self):
        self.assertEqual(ciclo.objeciones_graves(_ctrl([])), [])
        self.assertEqual(ciclo.objeciones_graves(None), [])

    def test_solo_medias_no_son_graves(self):
        ctrl = _ctrl([{"ficha": "g1", "severidad": "media", "motivo": "detalle"}])
        self.assertEqual(ciclo.objeciones_graves(ctrl), [])


class TestRondaCorreccionSegundoModelo(unittest.TestCase):
    def _parches(self, fallos: list[str] | None = None):
        return (
            mock.patch.object(ciclo, "extraer"),
            mock.patch.object(ciclo, "triar"),
            mock.patch.object(ciclo, "contrastar"),
            mock.patch.object(ciclo, "depurar_casos_ciegos"),
            mock.patch.object(ciclo, "validar_articulo", return_value=fallos or []),
            mock.patch.object(ciclo, "revisar_segundo_modelo"),
        )

    def test_sin_objeciones_graves_no_llama_a_extraer(self):
        art, ctrl = _art(), _ctrl([{"ficha": "g1", "severidad": "media", "motivo": "detalle"}])
        p_extraer, p_triar, p_contrastar, p_depurar, p_validar, p_revisar = self._parches()
        with p_extraer as m_extraer, p_triar as m_triar, \
                p_contrastar as m_contrastar, p_revisar as m_revisar:
            art2, ctrl2 = ciclo.ronda_correccion_segundo_modelo("galicia", art, ctrl, ["motivo"])
        m_extraer.assert_not_called()
        m_triar.assert_not_called()
        m_contrastar.assert_not_called()
        m_revisar.assert_not_called()
        self.assertEqual(art2, art)
        self.assertEqual(ctrl2, ctrl)
        self.assertNotIn("ronda_segundo_modelo", art2)

    def test_una_objecion_alta_dispara_una_sola_extraccion(self):
        art, ctrl = _art(), _ctrl([ALTA_A, ALTA_B])
        art_nuevo = {"articulo": "5.Tres", "deducciones": [], "reparaciones": 0}
        ctrl2_esperado = _ctrl([])
        p_extraer, p_triar, p_contrastar, p_depurar, p_validar, p_revisar = self._parches()
        with p_extraer as m_extraer, p_triar as m_triar, \
                p_contrastar as m_contrastar, p_depurar as m_depurar, p_validar as m_validar, \
                p_revisar as m_revisar:
            m_extraer.return_value = art_nuevo
            m_contrastar.return_value = {"discrepancias": []}
            m_revisar.return_value = ctrl2_esperado
            art2, ctrl2 = ciclo.ronda_correccion_segundo_modelo("galicia", art, ctrl, ["motivo"])
        self.assertEqual(m_extraer.call_count, 1)
        self.assertEqual(
            m_extraer.call_args.kwargs.get("observaciones"),
            "- Ficha `g1`: la cuantía no coincide con el BOE\n"
            "- Ficha `g2`: falta el límite de renta",
        )
        self.assertEqual(m_extraer.call_args.args[:2], ("galicia", "5.Tres"))
        self.assertEqual(m_validar.call_count, 1)
        self.assertEqual(m_depurar.call_count, 1)
        self.assertEqual(m_revisar.call_count, 1)
        self.assertEqual(m_triar.call_count, 1)
        self.assertEqual(m_contrastar.call_count, 1)
        self.assertEqual(ctrl2, ctrl2_esperado)
        self.assertEqual(
            art2["ronda_segundo_modelo"]["objeciones_previas"],
            ["- Ficha `g1`: la cuantía no coincide con el BOE",
             "- Ficha `g2`: falta el límite de renta"],
        )
        self.assertEqual(art2["ronda_segundo_modelo"]["objeciones_tras"], [])

    def test_objeciones_tras_refleja_el_ctrl2(self):
        art, ctrl = _art(), _ctrl([ALTA_A])
        ctrl2_esperado = _ctrl([{"ficha": "g9", "severidad": "alta", "motivo": "sigue mal"}])
        p_extraer, p_triar, p_contrastar, p_depurar, p_validar, p_revisar = self._parches()
        with p_extraer as m_extraer, p_triar, p_contrastar as m_contrastar, p_depurar, p_validar, \
                p_revisar as m_revisar:
            m_extraer.return_value = _art()
            m_contrastar.return_value = {}
            m_revisar.return_value = ctrl2_esperado
            art2, _ = ciclo.ronda_correccion_segundo_modelo("galicia", art, ctrl, ["motivo"])
        self.assertEqual(
            art2["ronda_segundo_modelo"]["objeciones_tras"],
            ciclo.objeciones_graves(ctrl2_esperado),
        )
        self.assertEqual(art2["ronda_segundo_modelo"]["objeciones_tras"],
                         ["- Ficha `g9`: sigue mal"])

    def test_no_hay_segunda_ronda_aunque_ctrl2_siga_con_alta(self):
        art, ctrl = _art(), _ctrl([ALTA_A])
        ctrl2_esperado = _ctrl([ALTA_B])
        p_extraer, p_triar, p_contrastar, p_depurar, p_validar, p_revisar = self._parches()
        with p_extraer as m_extraer, p_triar, p_contrastar as m_contrastar, p_depurar, p_validar, \
                p_revisar as m_revisar:
            m_extraer.return_value = _art()
            m_contrastar.return_value = {}
            m_revisar.return_value = ctrl2_esperado
            art2, ctrl2 = ciclo.ronda_correccion_segundo_modelo("galicia", art, ctrl, ["motivo"])
        self.assertEqual(m_extraer.call_count, 1)
        self.assertEqual(m_revisar.call_count, 1)
        self.assertEqual(ctrl2, ctrl2_esperado)
        self.assertEqual(
            art2["ronda_segundo_modelo"]["objeciones_tras"],
            ["- Ficha `g2`: falta el límite de renta"],
        )

    def test_re_extraccion_que_no_pasa_la_validacion_se_descarta(self):
        art, ctrl = _art(), _ctrl([ALTA_A])
        art_antes = copy.deepcopy(art)
        art_nuevo = {"articulo": "5.Tres", "deducciones": [
            {"id": "g1", "encaja": True, "cuantia": {"tipo": "porcentual", "porcentaje": 100}}],
            "reparaciones": 2}
        fallos = ["G2 5.Tres/g1: `cuantia.porcentaje`=100 NO aparece en el texto de esta unidad"]
        p_extraer, p_triar, p_contrastar, p_depurar, p_validar, p_revisar = self._parches(fallos)
        with p_extraer as m_extraer, p_triar, p_contrastar as m_contrastar, p_depurar as m_depurar, \
                p_validar as m_validar, p_revisar as m_revisar:
            m_extraer.return_value = art_nuevo
            m_contrastar.return_value = {}
            art2, ctrl2 = ciclo.ronda_correccion_segundo_modelo("galicia", art, ctrl, ["motivo"])
        self.assertEqual(m_validar.call_count, 1)
        self.assertEqual(m_depurar.call_count, 0)
        self.assertEqual(m_revisar.call_count, 0)
        self.assertEqual(art2["deducciones"], art_antes["deducciones"])
        self.assertEqual(ctrl2, ctrl)
        self.assertEqual(art2["ronda_segundo_modelo"]["objeciones_tras"],
                         art2["ronda_segundo_modelo"]["objeciones_previas"])
        self.assertEqual(art2["ronda_segundo_modelo"]["descartada"], fallos)


if __name__ == "__main__":
    unittest.main()
