"""Tests deterministas del filtro de prioridad de la cola de revisión (`pipeline/informe.py`).

Criterio (decisión de Pablo, 10-12-2026): solo salen con prioridad alta los avisos y dudas que
pueden cambiar lo que calcula la ficha (`Ficha.importe`: una rama de `condiciones`, un importe, un
porcentaje, un tope, la base o la incompatibilidad). Los que solo dicen cómo se acredita o se
formaliza (factura, certificado, justificante, plazo, medios de pago, registro, escritura pública,
alta en la Seguridad Social) bajan a prioridad baja, y la falta de fuente AEAT de un `Criterio` es
procedencia documental. Nada se borra: los dos grupos salen listados en el informe.
"""
from __future__ import annotations

import json
import sys
import unittest
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(RAIZ / "pipeline"))

import informe  # noqa: E402

INFORME_GALICIA = RAIZ / "pipeline" / "informes" / "galicia-revision.md"


def fichas(clave: str) -> list[dict]:
    return [json.loads(p.read_text(encoding="utf-8"))
            for p in sorted((RAIZ / "pipeline" / "fichas" / clave).glob("5.*.json"))]


def avisos(clave: str) -> list[str]:
    return [m for a in fichas(clave) for m in (a.get("prioridad_alta") or [])]


def dudas(clave: str) -> list[str]:
    return [du["texto"] for a in fichas(clave) for d in a["deducciones"]
            if d.get("encaja") for du in d.get("dudas") or []]


class TestAfectaAlResultado(unittest.TestCase):
    """La función que decide: `afecta_al_resultado(texto) -> bool`."""

    def test_lo_documental_o_procedimental_baja_a_prioridad_baja(self):
        textos = [
            # Galicia 5.Dieciocho: medios de pago, registro, informe técnico, facturas y justificantes
            "condiciones vacío: la ley impone requisitos esenciales que la ficha no recoge — medios de "
            "pago trazables y exclusión del efectivo (núm. 2), presentación previa en el Registro de "
            "certificado inscrito, informe técnico, facturas y justificantes (núm. 3) y número de "
            "inscripción en la declaración (núm. 4).",
            # Galicia 5.Trece: lo dice el propio aviso
            "condiciones vacío: la norma exige registro en la OVI, facturas y justificantes de pago; "
            "no afecta a cifras ni topes, pero el cierre no puede ignorarlos.",
            # Galicia 5.Siete
            "En 'condiciones' faltan los requisitos b) (fecha del contrato posterior al 1-1-2003) y c) "
            "(depósito de la fianza en el IVVS o copia compulsada de la denuncia).",
            # Galicia 5.Seis
            "La ficha omite la acreditación de la necesidad de ayuda de terceras personas.",
            # Galicia 5.Cinco: alta en la Seguridad Social del empleado del hogar
            "La ficha no recoge el alta en Seguridad Social del empleado del hogar.",
            # Procedencia documental, no una cifra
            "Criterio(s) sin fuente AEAT verificable: "
            "alquilerViviendaHabitual.limiteUnicoPorContratoProrrateado",
            "Criterio(s) sin fuente AEAT verificable: aldeasModeloViviendaHabitual."
            "limiteBasePorViviendaOPorContribuyente",
        ]
        for texto in textos:
            with self.subTest(texto=texto[:60]):
                self.assertFalse(informe.afecta_al_resultado(texto))

    def test_lo_que_cambia_una_cifra_se_queda_en_prioridad_alta(self):
        textos = [
            # Galicia 5.Diez: límite conjunto de 20.000 € asignado a tope_individual
            "El art. 5.Diez.1 fija un 'límite conjunto de 20.000 euros' sobre la cuota íntegra "
            "autonómica; asignarlo a tope_individual permite duplicar el límite por contribuyente.",
            # Galicia 5.Catorce: tope de 9.000 € en conjunta
            "La guía AEAT fija que en tributación conjunta el límite máximo de la deducción es de "
            "9.000 euros, pero la ficha deja tope_conjunta en null.",
            # Galicia 5.Dieciocho: cuantía fija frente al coste real con límite único
            "La cuantía está modelada como fija de 150 € por unidad, pero la ley prevé el coste real "
            "de los honorarios y tasas con un límite único de 150 €.",
            # Galicia 5.Cinco: la rama del tope depende de la edad
            "La condición 'hijos ≥ 2' no está cualificada por la edad: con un hijo de 2 años y otro "
            "de 7 años la ficha aplicaría el tope de 600 euros.",
            # Galicia 5.Dos: prorrateo sin la condición de convivencia
            "se_prorratea=true se marca sin condición, pero el apartado 3 solo ordena el reparto por "
            "mitad cuando el hijo convive con ambos progenitores.",
            # Galicia 5.Nueve: incompatibilidad no declarada
            "incompatible_con está vacío, pero la guía AEAT declara expresamente la incompatibilidad "
            "con cuatro deducciones autonómicas.",
            # Galicia 5.Veintidós: arrastre de ejercicios
            "arrastre_ejercicios=2 solo recoge el exceso sobre la base anual; el apartado 7 prevé 4 "
            "ejercicios siguientes.",
        ]
        for texto in textos:
            with self.subTest(texto=texto[:60]):
                self.assertTrue(informe.afecta_al_resultado(texto))

    def test_el_identificador_de_la_ficha_no_cuenta_como_requisito_documental(self):
        """`obrasMejoraEficienciaEnergeticaCertificadoHonorarios` no es un certificado que acreditar."""
        texto = ("[2º modelo mistral-large-4] `obrasMejoraEficienciaEnergeticaCertificadoHonorarios` "
                 "(alta): La cuantía está modelada como fija de 150 € por unidad, pero la ley prevé "
                 "el coste real de los honorarios y tasas.")
        self.assertTrue(informe.afecta_al_resultado(texto))

    def test_sin_marcas_se_queda_en_prioridad_alta(self):
        """La cola no esconde lo que no sabe clasificar."""
        self.assertTrue(informe.afecta_al_resultado("Conviene revisar el redactado del docstring."))
        self.assertTrue(informe.afecta_al_resultado(""))  # sin texto no hay motivo para bajar nada


class TestInformeGalicia(unittest.TestCase):
    """El informe de Galicia se compone sin modelo y reparte los avisos sin perder ninguno."""

    @classmethod
    def setUpClass(cls):
        cls.lineas, cls.resumen = informe.construir_informe("galicia")
        cls.texto = "\n".join(cls.lineas)

    def test_el_reparto_no_pierde_ni_duplica_avisos(self):
        todos = avisos("galicia")
        self.assertGreater(len(todos), 0)
        self.assertEqual(self.resumen["avisos_alta"] + self.resumen["avisos_baja"], len(todos))
        self.assertGreater(self.resumen["avisos_baja"], 0)
        self.assertLess(self.resumen["avisos_alta"], len(todos))
        for msg in todos:
            with self.subTest(msg=msg[:60]):
                self.assertEqual(self.texto.count(msg), 1)

    def test_el_reparto_no_pierde_ni_duplica_dudas(self):
        todas = dudas("galicia")
        self.assertGreater(len(todas), 0)
        self.assertEqual(self.resumen["dudas_alta"] + self.resumen["dudas_baja"], len(todas))
        for texto in todas:
            with self.subTest(duda=texto[:60]):
                # hay dos fichas con la misma duda repetida en el JSON: cuentan las dos
                self.assertGreaterEqual(self.texto.count(texto), todas.count(texto))

    def test_las_metricas_citan_el_reparto(self):
        self.assertIn(f"{self.resumen['avisos_alta']} avisos de prioridad alta", self.texto)
        self.assertIn(f"{self.resumen['avisos_baja']} de prioridad baja", self.texto)
        self.assertIn(f"{self.resumen['dudas_alta']} de prioridad alta", self.texto)

    def test_los_avisos_documentales_salen_en_su_seccion_y_no_desaparecen(self):
        baja = [m for m in avisos("galicia") if not informe.afecta_al_resultado(m)]
        self.assertEqual(len(baja), self.resumen["avisos_baja"])
        seccion = self.texto.split(
            "### Prioridad baja: solo acreditación, formalización o procedencia documental", 1)
        self.assertEqual(len(seccion), 2)
        for msg in baja:
            with self.subTest(msg=msg[:60]):
                self.assertIn(msg, seccion[1])

    def test_componer_el_informe_no_escribe_el_fichero(self):
        """Se regenera a mano y no se commitea: `construir_informe` no toca `pipeline/informes/`."""
        antes = INFORME_GALICIA.read_bytes() if INFORME_GALICIA.exists() else None
        informe.construir_informe("galicia")
        despues = INFORME_GALICIA.read_bytes() if INFORME_GALICIA.exists() else None
        self.assertEqual(antes, despues)


if __name__ == "__main__":
    unittest.main()
