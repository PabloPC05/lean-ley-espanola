"""Tests deterministas del modelo árbitro del pipeline (átomo E3), sin llamadas reales al modelo.

Hoy los desacuerdos entre el extractor (DeepSeek) y el revisor (`MODELO_SECUNDARIO`, Mistral) los
arbitraba el mismo DeepSeek: sesgo de autopreferencia. Estos tests fijan las dos ramas:

  a) hay un árbitro de familia distinta disponible → arbitra él (modelo simulado, sin red);
  b) no lo hay → la discrepancia se marca para revisión rápida humana y no se llama a ningún modelo.
"""
from __future__ import annotations

import json
import os
import sys
import unittest
from contextlib import contextmanager
from pathlib import Path
from unittest import mock

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "pipeline"))

import ciclo  # noqa: E402


def _art() -> dict:
    return {
        "articulo": "5.Tres",
        "deducciones": [
            {"id": "g1", "nombre": "Deducción A", "encaja": True,
             "cuantia": {"tipo": "porcentual", "porcentaje": 15, "base_maxima": 1000}},
        ],
    }


def _caso(estado: str = "DISCREPA", deduccion: str = "g1") -> dict:
    return {
        "estado": estado,
        "deduccion": deduccion,
        "datos": {"gasto": 1000, "baseImponible": 20000},
        "importe_esperado": 150,
        "obtenido": 100,
        "razonamiento": "15 % de 1.000 €",
        "lean": 'example : ficha.importe (situacionGasto1000) = 150 := by decide',
    }


@contextmanager
def _entorno(**vals: str):
    """`os.environ` con solo las variables que no son del pipeline más las de la rama que se prueba."""
    base = {k: v for k, v in os.environ.items() if not k.startswith("PIPELINE_MODELO")}
    with mock.patch.dict(os.environ, {**base, **vals}, clear=True):
        yield


class TestFamiliaYSeleccionDelArbitro(unittest.TestCase):
    def test_familia_por_el_prefijo_del_modelo(self):
        self.assertEqual(ciclo.familia_de("deepseek-v4-1-flash-1017"), "deepseek")
        self.assertEqual(ciclo.familia_de("mistral-large-4"), "mistral")
        self.assertEqual(ciclo.familia_de("zai-glm-5-3"), "zai")
        self.assertEqual(ciclo.familia_de(""), "")

    def test_familias_en_juego_son_la_del_extractor_y_la_del_revisor(self):
        self.assertEqual(ciclo.FAMILIA_EXTRACTOR, ciclo.familia_de(ciclo.MODELO))
        self.assertEqual(ciclo.FAMILIA_REVISOR, ciclo.familia_de(ciclo.MODELO_SECUNDARIO))
        self.assertIn(ciclo.FAMILIA_EXTRACTOR, ciclo.FAMILIAS_YA_EN_JUEGO)
        self.assertIn(ciclo.FAMILIA_REVISOR, ciclo.FAMILIAS_YA_EN_JUEGO)

    def test_por_defecto_arbitra_una_tercera_familia(self):
        with _entorno():
            arbitro = ciclo.modelo_arbitro()
        self.assertIsNotNone(arbitro)
        self.assertIn(arbitro, ciclo.ARBITROS_DISPONIBLES)
        self.assertNotIn(ciclo.familia_de(arbitro), ciclo.FAMILIAS_YA_EN_JUEGO)
        self.assertNotEqual(ciclo.familia_de(arbitro), "deepseek")
        self.assertNotEqual(ciclo.familia_de(arbitro), "mistral")

    def test_variable_de_entorno_elige_el_arbitro(self):
        with _entorno(PIPELINE_MODELO_ARBITRO="zai-glm-5-3-flash"):
            self.assertEqual(ciclo.modelo_arbitro(), "zai-glm-5-3-flash")

    def test_variable_de_entorno_puede_desactivarlo(self):
        for valor in ("none", "off", "false", "ninguno"):
            with _entorno(PIPELINE_MODELO_ARBITRO=valor):
                self.assertIsNone(ciclo.modelo_arbitro(), valor)

    def test_lista_de_disponibles_sin_tercera_familia_no_da_arbitro(self):
        # Solo DeepSeek y Mistral disponibles en el entorno: nadie arbitra y las discrepancias van a
        # revisión rápida humana.
        with _entorno(PIPELINE_MODELOS_DISPONIBLES="deepseek-v4-1-flash-1017,mistral-large-4"):
            self.assertIsNone(ciclo.modelo_arbitro())

    def test_lista_de_disponibles_elige_la_primera_tercera_familia(self):
        with _entorno(PIPELINE_MODELOS_DISPONIBLES="mistral-large-4,zai-glm-5-3-flash,otro-modelo"):
            self.assertEqual(ciclo.modelo_arbitro(), "zai-glm-5-3-flash")

    def test_no_arbitra_la_familia_del_extractor_ni_configurada_a_mano(self):
        with _entorno(PIPELINE_MODELO_ARBITRO=f"{ciclo.FAMILIA_EXTRACTOR}-otro-modelo"):
            self.assertIsNone(ciclo.modelo_arbitro())

    def test_la_familia_del_revisor_si_se_acepta_si_se_elige_a_mano(self):
        # El veto duro es al extractor (autopreferencia); el revisor solo se evita por defecto.
        with _entorno(PIPELINE_MODELO_ARBITRO=f"{ciclo.FAMILIA_REVISOR}-otro-modelo"):
            self.assertEqual(ciclo.modelo_arbitro(), f"{ciclo.FAMILIA_REVISOR}-otro-modelo")


class TestAdjudicarConArbitro(unittest.TestCase):
    """Rama a: hay árbitro de otra familia y responde (modelo simulado, sin llamadas reales)."""

    def _parches(self, respuesta: str):
        return (
            mock.patch.object(ciclo, "precepto",
                              return_value=mock.Mock(texto="Texto oficial del artículo 5.Tres.")),
            mock.patch.object(ciclo, "preguntar", return_value=respuesta),
        )

    def test_arbitra_el_modelo_configurado_y_no_el_extractor(self):
        respuesta = json.dumps({"veredicto": "ficha", "motivo": "el 15 % no es del texto",
                                "correccion": "cuantia.porcentaje = 10"})
        p_precepto, p_preguntar = self._parches(respuesta)
        with _entorno(PIPELINE_MODELO_ARBITRO="zai-glm-5-3"), p_precepto, p_preguntar as m_preguntar:
            v = ciclo.adjudicar("galicia", _art(), _caso())
        self.assertEqual(m_preguntar.call_count, 1)
        self.assertEqual(m_preguntar.call_args.kwargs["modelo"], "zai-glm-5-3")
        self.assertEqual(m_preguntar.call_args.kwargs["thinking"], "high")
        self.assertEqual(m_preguntar.call_args.args[0].count("Texto oficial del artículo 5.Tres"), 2)
        self.assertEqual(v["veredicto"], "ficha")
        self.assertEqual(v["correccion"], "cuantia.porcentaje = 10")
        self.assertEqual(v["modelo"], "zai-glm-5-3")

    def test_el_parametro_manda_sobre_la_variable_de_entorno(self):
        respuesta = json.dumps({"veredicto": "caso", "motivo": "el asesor leyó mal el gasto"})
        p_precepto, p_preguntar = self._parches(respuesta)
        with _entorno(PIPELINE_MODELO_ARBITRO="zai-glm-5-3"), p_precepto, p_preguntar as m_preguntar:
            v = ciclo.adjudicar("galicia", _art(), _caso(), modelo="zai-glm-5-3-flash")
        self.assertEqual(m_preguntar.call_args.kwargs["modelo"], "zai-glm-5-3-flash")
        self.assertEqual(v["veredicto"], "caso")
        self.assertEqual(v["modelo"], "zai-glm-5-3-flash")

    def test_respuesta_sin_json_queda_ambigua_pero_registra_el_arbitro(self):
        p_precepto, p_preguntar = self._parches("no pienso devolver JSON")
        with _entorno(PIPELINE_MODELO_ARBITRO="zai-glm-5-3"), p_precepto, p_preguntar:
            v = ciclo.adjudicar("galicia", _art(), _caso())
        self.assertEqual(v["veredicto"], "ambiguo")
        self.assertEqual(v["modelo"], "zai-glm-5-3")
        self.assertIn("JSON", v["motivo"])


class TestAdjudicarSinArbitro(unittest.TestCase):
    """Rama b: no hay modelo de otra familia; no se llama a nadie y se marca para revisión humana."""

    def test_sin_tercera_familia_disponible_no_se_llama_al_modelo(self):
        p_precepto = mock.patch.object(ciclo, "precepto")
        p_preguntar = mock.patch.object(ciclo, "preguntar")
        with _entorno(PIPELINE_MODELOS_DISPONIBLES="deepseek-v4-1-flash-1017,mistral-large-4"), \
                p_precepto, p_preguntar as m_preguntar:
            v = ciclo.adjudicar("galicia", _art(), _caso())
        m_preguntar.assert_not_called()
        self.assertEqual(v["veredicto"], "revision_humana")
        self.assertIsNone(v["modelo"])
        self.assertIn(ciclo.FAMILIA_EXTRACTOR, v["motivo"])
        self.assertEqual(v["correccion"], "")

    def test_configurado_a_mano_con_el_extractor_tampoco_se_llama(self):
        p_preguntar = mock.patch.object(ciclo, "preguntar")
        with _entorno(PIPELINE_MODELO_ARBITRO=f"{ciclo.FAMILIA_EXTRACTOR}-otro-modelo"), \
                p_preguntar as m_preguntar:
            v = ciclo.adjudicar("galicia", _art(), _caso())
        m_preguntar.assert_not_called()
        self.assertEqual(v["veredicto"], "revision_humana")


class TestCicloArticuloMarcaRevisionHumana(unittest.TestCase):
    """El ciclo completo del artículo: la discrepancia sin árbitro acaba en la cola de prioridad alta
    con los dos importes, y con árbitro no se marca nada y su corrección re-extrae la ficha."""

    def _parches(self, casos_por_ronda: list[list[dict]]):
        p = [
            mock.patch.object(ciclo, "extraer", return_value=_art()),
            mock.patch.object(ciclo, "ciegos_articulo", side_effect=casos_por_ronda),
            mock.patch.object(ciclo, "triar"),
            mock.patch.object(ciclo, "contrastar", return_value={}),
            mock.patch.object(ciclo, "observaciones_guia", return_value=[]),
            mock.patch.object(ciclo, "depurar_casos_ciegos"),
            mock.patch.object(ciclo, "validar_articulo", return_value=[]),
            mock.patch.object(ciclo, "sellar_trazabilidad"),
        ]
        return p

    def test_sin_arbitro_la_discrepancia_va_a_prioridad_alta_sin_llamar_al_modelo(self):
        p = self._parches([[_caso()]])
        p_preguntar = mock.patch.object(ciclo, "preguntar")
        with _entorno(PIPELINE_MODELOS_DISPONIBLES="deepseek-v4-1-flash-1017,mistral-large-4"), \
                p[0], p[1] as m_ciegos, p[2], p[3], p[4], p[5], p[6], p[7], p_preguntar as m_preguntar:
            art = ciclo.ciclo_articulo("galicia", "5.Tres")
        m_preguntar.assert_not_called()
        self.assertEqual(m_ciegos.call_count, 1)
        veredictos = art["ciclo"][-1]["veredictos"]
        self.assertEqual(len(veredictos), 1)
        self.assertEqual(veredictos[0]["veredicto"], "revision_humana")
        self.assertEqual(veredictos[0]["deduccion"], "g1")
        self.assertEqual(veredictos[0]["esperado"], 150)
        self.assertEqual(veredictos[0]["obtenido"], 100)
        self.assertEqual(len(art["prioridad_alta"]), 1)
        aviso = art["prioridad_alta"][0]
        self.assertTrue(aviso.startswith("[revisión rápida] `g1`"), aviso)
        self.assertIn("100 €", aviso)
        self.assertIn("150 €", aviso)
        # Sin criterio del árbitro no se adoptan casos ciegos.
        self.assertEqual(art["casos_ciegos"], [])
        self.assertIsNone(art["control_segundo_modelo"])

    def test_con_arbitro_el_veredicto_caso_no_marca_nada(self):
        p = self._parches([[_caso()]])
        with _entorno(PIPELINE_MODELO_ARBITRO="zai-glm-5-3"), \
                p[0], p[1], p[2], p[3], p[4], p[5], p[6], p[7], \
                mock.patch.object(ciclo, "precepto",
                                  return_value=mock.Mock(texto="Texto oficial.")), \
                mock.patch.object(ciclo, "preguntar",
                                  return_value=json.dumps({"veredicto": "caso",
                                                           "motivo": "el asesor leyó mal"})) \
                as m_preguntar:
            art = ciclo.ciclo_articulo("galicia", "5.Tres")
        self.assertEqual(m_preguntar.call_count, 1)
        self.assertEqual(m_preguntar.call_args.kwargs["modelo"], "zai-glm-5-3")
        veredictos = art["ciclo"][-1]["veredictos"]
        self.assertEqual(veredictos[0]["veredicto"], "caso")
        self.assertEqual(art["prioridad_alta"], [])

    def test_con_arbitro_el_veredicto_ficha_re_extrae_con_la_correccion(self):
        p = self._parches([[_caso()], [_caso(estado="coincide")]])
        respuesta = json.dumps({"veredicto": "ficha", "motivo": "la cuantía no es del texto",
                                "correccion": "cuantia.porcentaje = 10"})
        with _entorno(PIPELINE_MODELO_ARBITRO="zai-glm-5-3"), \
                p[0] as m_extraer, p[1], p[2], p[3], p[4], p[5], p[6], p[7], \
                mock.patch.object(ciclo, "precepto",
                                  return_value=mock.Mock(texto="Texto oficial.")), \
                mock.patch.object(ciclo, "preguntar", return_value=respuesta):
            art = ciclo.ciclo_articulo("galicia", "5.Tres")
        self.assertEqual(m_extraer.call_count, 2)
        self.assertEqual(
            m_extraer.call_args.kwargs.get("observaciones"),
            "- Ficha `g1`: la cuantía no es del texto Corrección: cuantia.porcentaje = 10",
        )
        self.assertEqual(len(art["ciclo"]), 2)
        self.assertEqual(art["casos_ciegos"], [_caso(estado="coincide")["lean"]])
        self.assertEqual(art["prioridad_alta"], [])


if __name__ == "__main__":
    unittest.main()
