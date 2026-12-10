"""Tests del átomo E4/E5: citas de la guía de la AEAT sin cortar a mitad de palabra y divergencias
guía/artículo que nacen como criterio documentado «solo en la guía» (sin modelo: respuestas
simuladas sobre la guía y las fichas reales del repositorio).
"""
from __future__ import annotations

import copy
import json
import sys
import unittest
from pathlib import Path
from unittest import mock

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "pipeline"))

import contraste  # noqa: E402
import extraer  # noqa: E402
import validar  # noqa: E402

# Párrafo literal del Manual práctico de Renta 2025 (AEAT, Galicia, art. 5.Ocho), copiado sin los
# guiones blandos de la maquetación: 437 caracteres, más del ancho de cita del docstring.
CITA_GANANCIALES = (
    "Tratándose de matrimonios en régimen de sociedad legal de gananciales, el importe máximo que "
    "puede deducir cada uno de los cónyuges es de 50 euros, con independencia de que el contrato "
    "esté a nombre de uno solo de ellos. En estos casos, el prorrateo tiene carácter obligatorio, "
    "de forma que uno solo de los cónyuges no puede aplicar la totalidad de la deducción a la que "
    "tienen derecho ambos cónyuges de forma conjunta."
)

# «El límite máximo de la deducción es de 100 euros, tanto en tributación individual como en
# conjunta.» (mismo apartado del Manual); el artículo 5.Ocho sí fija los 100 euros.
CITA_LIMITE = ("El límite máximo de la deducción es de 100 euros, tanto en tributación individual "
               "como en conjunta.")


def _plano(texto: str) -> str:
    """Texto comparable: sin guiones blandos y con los espacios unificados."""
    return " ".join((texto or "").replace("\u00ad", "").split())


def _es_recorte_en_palabras(recorte: str, original: str) -> bool:
    """True si `recorte` es el original entero o un prefijo suyo que acaba en borde de palabra (con
    «…» cuando se ha recortado)."""
    original = _plano(original)
    if not recorte.endswith("…"):
        return recorte == original
    cuerpo = recorte[:-1]
    if not original.startswith(cuerpo):
        return False
    return original[len(cuerpo):len(cuerpo) + 1] in ("", " ")


def _art_galicia_5_ocho() -> dict:
    return json.loads((RAIZ / "pipeline" / "fichas" / "galicia" / "5.Ocho.json")
                      .read_text(encoding="utf-8"))


def _secciones_5_ocho():
    return contraste.secciones_aeat_detalladas("galicia")["5.Ocho"]


def _contrastar(art: dict, criterios: list[dict], discrepancias: list[dict] | None = None) -> dict:
    """Ejecuta `contrastar` con una respuesta de modelo simulada (sin red)."""
    resp = {"discrepancias": discrepancias or [], "criterios": criterios, "ejemplos": []}
    with mock.patch.object(contraste, "preguntar",
                           return_value=json.dumps(resp, ensure_ascii=False)):
        return contraste.contrastar("galicia", art)


def _criterio_gananciales(**extra) -> dict:
    """Divergencia guía/artículo: el 5.Ocho no dice nada del prorrateo entre cónyuges en gananciales
    y el Manual lo impone; la ficha nace sin prorrateo (silencio del artículo)."""
    base = {
        "ficha": "nuevasTecnologiasHogares",
        "criterio": "prorrateoGananciales",
        "pregunta": "el artículo no dice si el límite se reparte entre los cónyuges en gananciales",
        "lectura_guia": "el tope se reparte por partes iguales: 50 euros cada cónyuge",
        "lectura_otra": ("el artículo no ordena el prorrateo, así que cada cónyuge con derecho "
                         "aplica su propio límite de 100 euros"),
        "solo_en_guia": True,
        "cambios_para_guia": {"se_prorratea": True},
        "cambios_para_otra": {},
        "caso": ("matrimonio en gananciales con 400 euros de gasto: 100 euros con el prorrateo "
                 "(50 cada cónyuge) frente a 120 euros sin él (30 % de 400, sin llegar al tope)"),
        "cita_guia": CITA_GANANCIALES,
    }
    base.update(extra)
    return base


def _criterio_ley(**extra) -> dict:
    """Criterio normal: la ley admite dos lecturas del tope de 100 euros y la guía fija que es único."""
    base = {
        "ficha": "nuevasTecnologiasHogares",
        "criterio": "topePorLinea",
        "pregunta": "el artículo no aclara si los 100 euros son por contribuyente o por cada línea",
        "lectura_guia": "el tope es único por contribuyente, no se multiplica por línea",
        "lectura_otra": "el tope se aplica por cada línea contratada",
        "solo_en_guia": False,
        "cambios_para_guia": {},
        "cambios_para_otra": {"cuantia.tope_individual": None, "cuantia.tope_por_unidad": 100},
        "caso": "dos líneas de 200 euros: 100 euros de deducción con el tope único y 200 con el tope por línea",
        "cita_guia": CITA_LIMITE,
    }
    base.update(extra)
    return base


class TestRecorteDeCitas(unittest.TestCase):
    def test_no_parte_palabras_en_ningun_parrafo_de_la_guia(self):
        """Recorre los párrafos reales del Manual: el recorte siempre acaba en borde de palabra."""
        parrafos = [_plano(p) for s in _secciones_5_ocho() for p in s.texto.split("\n\n")]
        largos = [p for p in parrafos if len(p) > contraste.ANCHO_CITA]
        self.assertTrue(largos, "la guía de 5.Ocho debería tener párrafos más largos que el ancho de cita")
        for p in largos:
            recorte = contraste.recortar_cita(p)
            self.assertTrue(_es_recorte_en_palabras(recorte, p), f"recorte a mitad de palabra: {recorte!r}")
            self.assertLessEqual(len(recorte), contraste.ANCHO_CITA + 1)

    def test_el_recorte_es_una_palabra_completa_y_avisa_del_corte(self):
        self.assertEqual(contraste.recortar_cita("cien euros"), "cien euros")
        recorte = contraste.recortar_cita(CITA_GANANCIALES)
        self.assertTrue(recorte.endswith("…"))
        self.assertTrue(_es_recorte_en_palabras(recorte, CITA_GANANCIALES))
        ultima = recorte[:-1].split(" ")[-1]
        self.assertIn(" " + ultima + " ", " " + _plano(CITA_GANANCIALES) + " ")

    def test_la_fuente_del_criterio_cita_sin_media_palabra(self):
        art = _art_galicia_5_ocho()
        _contrastar(art, [_criterio_gananciales()])
        fuente = art["deducciones"][0]["criterios"][0]["fuente"]
        cita = fuente.split("«", 1)[1].split("»", 1)[0]
        self.assertTrue(cita.startswith(_plano(CITA_GANANCIALES)[:40]))
        self.assertTrue(_es_recorte_en_palabras(cita, CITA_GANANCIALES), cita)


class TestCriterioSoloEnGuia(unittest.TestCase):
    def test_divergencia_guia_articulo_produce_el_criterio_marcado(self):
        art = _art_galicia_5_ocho()
        self.assertFalse(art["deducciones"][0]["se_prorratea"], "la ficha de partida sigue el artículo")
        c = _contrastar(art, [_criterio_gananciales()])
        self.assertEqual(c["rechazados"], [])
        d = art["deducciones"][0]
        self.assertEqual(len(d["criterios"]), 1)
        r = d["criterios"][0]
        self.assertIs(r["solo_en_guia"], True)
        self.assertEqual(r["criterio"], "prorrateoGananciales")
        self.assertIn("solo en la guía", r["fuente"])
        self.assertIn("5.Ocho", r["fuente"])
        # La lectura de la guía pasa a la ficha y la alternativa queda como cambio del criterio
        self.assertTrue(d["se_prorratea"])
        self.assertEqual(r["cambios"], {"se_prorratea": False})
        # Queda constancia en el contraste y la ficha sigue pasando las comprobaciones deterministas
        self.assertEqual([x["criterio"] for x in c["solo_en_guia"]], ["prorrateoGananciales"])
        self.assertEqual(validar.validar_articulo("galicia", art, set()), [])

    def test_criterio_de_la_ley_no_se_marca(self):
        art = _art_galicia_5_ocho()
        _contrastar(art, [_criterio_ley()])
        r = art["deducciones"][0]["criterios"][0]
        self.assertIs(r["solo_en_guia"], False)
        self.assertNotIn("solo en la guía", r["fuente"])

    def test_la_discrepancia_documentada_no_vuelve_como_aviso_sin_dueno(self):
        """La guía frente al silencio del artículo deja de ser un aviso suelto: tiene dueño."""
        art = _art_galicia_5_ocho()
        discrepancia = {"ficha": "nuevasTecnologiasHogares",
                        "que": "la ficha no prorratea entre cónyuges y la guía sí",
                        "cita_guia": CITA_GANANCIALES, "la_ley_apoya": "guia"}
        otra = {"ficha": "nuevasTecnologiasHogares",
                "que": "la ficha no dice que el tope sea único en conjunta",
                "cita_guia": CITA_LIMITE, "la_ley_apoya": "guia"}
        c = _contrastar(art, [_criterio_gananciales()], [discrepancia, otra])
        obs = contraste.observaciones(c)
        self.assertEqual(len(obs), 1, obs)
        self.assertIn("100 euros, tanto en tributación individual", obs[0])
        self.assertNotIn("gananciales", " ".join(obs))

    def test_sin_marca_la_discrepancia_sigue_llegando_a_la_ficha(self):
        art = _art_galicia_5_ocho()
        discrepancia = {"ficha": "nuevasTecnologiasHogares",
                        "que": "la ficha no prorratea entre cónyuges y la guía sí",
                        "cita_guia": CITA_GANANCIALES, "la_ley_apoya": "guia"}
        c = _contrastar(art, [_criterio_gananciales(solo_en_guia=False)], [discrepancia])
        self.assertIs(art["deducciones"][0]["criterios"][0]["solo_en_guia"], False)
        self.assertEqual(len(contraste.observaciones(c)), 1)

    def test_criterio_solo_en_guia_con_cifra_que_la_ley_no_dice_no_se_adopta(self):
        art = _art_galicia_5_ocho()
        c = _contrastar(art, [_criterio_gananciales(
            cambios_para_guia={"cuantia.tope_individual": 50})])
        motivos = [x["motivo"] for x in c["rechazados"]]
        self.assertEqual(motivos, ["criterio solo en la guía: la cifra no está en la ley y no se adopta"])
        self.assertEqual(art["deducciones"][0]["criterios"], [])
        self.assertEqual(art["deducciones"][0]["cuantia"]["tope_individual"], 100)


class TestDeclaracionDelExtractor(unittest.TestCase):
    def test_el_esquema_del_extractor_declara_solo_en_guia(self):
        self.assertIn('"solo_en_guia": false', extraer.PROMPT)
        self.assertIn("11 bis. `solo_en_guia`", extraer.PROMPT)
        self.assertIn("Solo en la guía de la AEAT", extraer.OBSERVAR)
        self.assertIn("solo_en_guia", contraste.PROMPT)

    def test_una_duda_que_solo_esta_en_la_guia_se_marca(self):
        ficha = {"dudas": [
            {"texto": "Solo en la guía de la AEAT: el prorrateo entre cónyuges es obligatorio.",
             "caso": "matrimonio en gananciales con 400 euros de gasto"},
            {"texto": "El texto no aclara el reparto por días del año.", "caso": "contrato de junio"},
            {"texto": "Ya marcada por el modelo.", "caso": "x", "solo_en_guia": True},
        ]}
        extraer.declarar_solo_en_guia(ficha)
        self.assertEqual([du["solo_en_guia"] for du in ficha["dudas"]], [True, False, True])

    def test_sin_dudas_no_rompe(self):
        self.assertEqual(extraer.declarar_solo_en_guia({"deducciones": []}), {"deducciones": []})


if __name__ == "__main__":
    unittest.main()
