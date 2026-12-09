"""Tests de `scripts/redaccion.py` con normas de mentira en directorios temporales.

Cubren las piezas de las que depende el triage: la lectura de números en letras, la estructura que
sale del Markdown, la resolución de una remisión contra esa estructura, las comprobaciones de
forma y el certificado que se genera para Lean. Al final, una regresión con las normas de verdad:
el lector propio tiene que sacar las mismas claves que `norma.leer`, o las ubicaciones del
extractor no casarían con las citas (`[CE 87.1]`) de la formalización.
"""
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import redaccion  # noqa: E402

# Una norma de mentira con lo justo: un artículo con dos apartados (el segundo, con dos letras), un
# artículo derogado y una disposición adicional que remite a otra que no existe.
LEY = """\
###### Artículo primero

1\\. El primer apartado cita el artículo 2.
2\\. El segundo cita el apartado 4 del artículo 1 y la letra c) del apartado 2.

a) La letra a).

b) La letra b).

###### Artículo segundo

**(Derogado)**

###### Disposición adicional primera. Algo.

El apartado remite a la disposición adicional segunda.
"""

# Los directorios temporales se guardan aquí: si se sueltan, el recolector borra el fichero.
TEMPORALES: list[tempfile.TemporaryDirectory[str]] = []


def escribir(texto: str) -> Path:
    """Un fichero temporal con ese texto."""
    directorio = tempfile.TemporaryDirectory()
    TEMPORALES.append(directorio)
    ruta = Path(directorio.name) / "ley.md"
    ruta.write_text(texto, encoding="utf-8")
    return ruta


class Numeros(unittest.TestCase):
    def test_las_decenas_se_suman_a_las_unidades(self):
        self.assertEqual(redaccion.numero_de("cincuenta y tres"), "53")

    def test_la_conjuncion_tambien_separa_dos_numeros(self):
        self.assertEqual(redaccion._numeros("diez y once"), ["10", "11"])

    def test_un_rango_se_expande(self):
        self.assertEqual(redaccion._numeros("23 a 26"), ["23", "24", "25", "26"])

    def test_los_adjetivos_del_boe_no_se_separan_del_numero(self):
        self.assertEqual(redaccion.numero_de("87 ter"), "87ter")

    def test_los_ordinales_con_elision(self):
        self.assertEqual(redaccion.ordinal_de("vigesimoctava"), "28")


class Lectura(unittest.TestCase):
    def setUp(self):
        self.ruta = escribir(LEY)
        self.preceptos = redaccion.leer(self.ruta)

    def test_saca_articulos_y_disposiciones(self):
        self.assertEqual([p.clave for p in self.preceptos], ["1", "2", "DA1"])

    def test_parte_los_apartados_y_las_letras(self):
        primero = self.preceptos[0]
        self.assertEqual(list(primero.apartados), ["", "1", "2"])
        self.assertEqual(list(primero.apartados["2"].letras), ["a", "b"])

    def test_marca_el_articulo_derogado(self):
        self.assertTrue(self.preceptos[1].sin_contenido)
        self.assertFalse(self.preceptos[0].sin_contenido)

    def test_la_disposicion_se_llama_por_su_ordinal(self):
        self.assertEqual(self.preceptos[2].tipo, "DA")
        self.assertEqual(self.preceptos[2].rotulo, "Disposición adicional primera. Algo.")


class Remisiones(unittest.TestCase):
    def setUp(self):
        self.ruta = escribir(LEY)
        self.preceptos = redaccion.leer(self.ruta)
        self.norma = redaccion.Norma("mentira", "LM", "la Ley de mentira", self.ruta,
                                     ("la Ley de mentira",))
        self.remisiones = redaccion.remisiones_de(
            self.norma, self.preceptos, {"mentira": redaccion.indice(self.preceptos)})

    def busca(self, ubicacion: str, mencion: str) -> redaccion.Remision:
        for remision in self.remisiones:
            if remision.ubicacion == ubicacion and remision.mencion == mencion:
                return remision
        raise AssertionError(f"no está {ubicacion} «{mencion}»: "
                             f"{[(r.ubicacion, r.mencion) for r in self.remisiones]}")

    def test_una_remision_a_un_articulo_derogado_no_resuelve(self):
        remision = self.busca("1.1", "artículo 2")
        self.assertEqual((remision.tipo, remision.destino), ("derogado", "LM 2"))

    def test_un_apartado_que_no_existe_se_detecta(self):
        remision = self.busca("1.2", "apartado 4 del artículo 1")
        self.assertEqual((remision.tipo, remision.destino), ("apartado_inexistente", "LM 1.4"))

    def test_una_letra_que_no_existe_se_detecta(self):
        remision = self.busca("1.2", "letra c) del apartado 2")
        self.assertEqual((remision.tipo, remision.destino), ("letra_inexistente", "LM 1.2.c"))

    def test_una_disposicion_que_no_existe_se_detecta(self):
        remision = self.busca("DA1", "disposición adicional segunda")
        self.assertEqual(remision.tipo, "precepto_inexistente")

    def test_lo_que_existe_resuelve(self):
        remisiones = [r for r in self.remisiones if r.ubicacion == "1.2"]
        self.assertNotIn("resuelve", [r.tipo for r in remisiones])


class Forma(unittest.TestCase):
    def forma(self, texto: str) -> list[redaccion.Remision]:
        ruta = escribir(texto)
        preceptos = redaccion.leer(ruta)
        norma = redaccion.Norma("mentira", "LM", "la Ley de mentira", ruta, ("la Ley de mentira",))
        return redaccion.forma_de(norma, preceptos)

    def test_un_parentesis_sin_cerrar(self):
        problemas = self.forma("###### Artículo 1\n\nUna frase (con un paréntesis abierto.\n")
        self.assertIn("parentesis", [p.tipo for p in problemas])

    def test_un_salto_en_los_apartados(self):
        problemas = self.forma("###### Artículo 1\n\n1\\. Uno.\n3\\. Tres.\n")
        self.assertIn("numeracion", [p.tipo for p in problemas])

    def test_un_articulo_duplicado(self):
        problemas = self.forma("###### Artículo 1\n\nUno.\n\n###### Artículo 1\n\nOtra vez.\n")
        self.assertIn("duplicado", [p.tipo for p in problemas])

    def test_una_disposicion_que_reforma_no_se_mira(self):
        problemas = self.forma("###### Disposición final primera. Modificación de la Ley X\n\n"
                               "El artículo 1 queda redactado así: «(sin cerrar».\n")
        self.assertEqual(problemas, [])


class Certificado(unittest.TestCase):
    """El dato y la proposición que `redaccion.py lean` escribe en el módulo de Lean."""

    def setUp(self):
        self.ruta = escribir(LEY)
        self.preceptos = redaccion.leer(self.ruta)
        self.norma = redaccion.Norma("mentira", "LM", "la Ley de mentira", self.ruta,
                                     ("la Ley de mentira",))
        self.corpus = {"mentira": redaccion.indice(self.preceptos)}
        parche = mock.patch.object(redaccion, "NORMAS", (self.norma,))
        parche.start()
        self.addCleanup(parche.stop)

    def certifica(self, tipo: str, destino: str) -> tuple[redaccion._Dato, str, str]:
        fila = {"norma": "LM", "ubicacion": "1.2", "tipo": tipo, "mencion": "artículo 1.4",
                "destino": destino, "veredicto": "error", "justificacion": "porque sí"}
        return redaccion._certificado(fila, self.corpus, self.norma)

    def test_un_apartado_que_falta_deja_la_lista_de_los_que_hay(self):
        dato, proposicion, sufijo = self.certifica("apartado_inexistente", "LM 1.4")
        self.assertEqual(dato.valor, [1, 2])
        self.assertEqual(proposicion, "(4 : Nat) ∉ apartadosArt1")
        self.assertEqual(sufijo, "apartado_inexistente")

    def test_una_letra_que_falta_deja_la_lista_de_las_que_hay(self):
        dato, proposicion, _ = self.certifica("letra_inexistente", "LM 1.2.d")
        self.assertEqual(dato.valor, ["a", "b"])
        self.assertEqual(proposicion, '("d" : String) ∉ letrasArt1Apartado2')

    def test_un_destino_derogado_se_certifica_por_su_estado(self):
        dato, proposicion, sufijo = self.certifica("derogado", "LM 2")
        self.assertEqual(dato.valor, "derogado")
        self.assertEqual(proposicion, "¬ Estado.aplicable estadoArt2")
        self.assertEqual(sufijo, "destino_derogado")

    def test_un_tipo_que_no_se_sabe_certificar_se_para(self):
        with self.assertRaises(SystemExit):
            self.certifica("ambigua", "LM 2")

    def test_el_modulo_lleva_un_teorema_por_error(self):
        fila = {"norma": "LM", "ubicacion": "1.2", "tipo": "apartado_inexistente",
                "mencion": "apartado 4 del artículo 1", "destino": "LM 1.4", "veredicto": "error",
                "justificacion": "el artículo 1 solo tiene dos apartados."}
        modulo = redaccion._modulo_lean(self.norma, [fila], self.corpus)
        self.assertIn("theorem art_1_2_apartado_inexistente :", modulo)
        self.assertIn("    (4 : Nat) ∉ apartadosArt1 := by decide", modulo)
        self.assertIn("namespace LeyEspanola.Redaccion.LM", modulo)
        self.assertIn("Ubicación: `LM 1.2`.", modulo)
        self.assertIn("Remisión: «apartado 4 del artículo 1» → LM 1.4.", modulo)
        self.assertIn("Veredicto: `error`. El artículo 1 solo tiene dos apartados.", modulo)


class CoincideConNormaLeer(unittest.TestCase):
    """El lector propio tiene que sacar las mismas claves que `norma.leer`."""

    def test_las_claves_de_la_constitucion_y_del_irpf(self):
        for fichero in ("BOE-A-1978-31229.md", "BOE-A-2006-20764.md"):
            ruta = redaccion.FUENTES / fichero
            nuestras = [p.clave for p in redaccion.leer(ruta)]
            suyas = [p.clave for p in redaccion.norma.leer(ruta)]
            self.assertEqual(nuestras, suyas, fichero)


if __name__ == "__main__":
    unittest.main()
