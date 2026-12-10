"""Tests de `scripts/landing.py` y comprobación de que `landing/` está sincronizada con el repo."""
from __future__ import annotations

import json
import sys
import tempfile
import unittest
from html.parser import HTMLParser
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import landing  # noqa: E402


VOID_TAGS = {"meta", "link", "br", "hr", "img", "input"}


class _HTMLBalanceado(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.pila: list[str] = []
        self.enlaces: list[str] = []
        self.en_script = False

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if self.en_script:
            return
        if tag == "script":
            self.en_script = True
        if tag not in VOID_TAGS:
            self.pila.append(tag)
        if tag == "a":
            for k, v in attrs:
                if k == "href" and v is not None:
                    self.enlaces.append(v)

    def handle_endtag(self, tag: str) -> None:
        if tag == "script":
            self.en_script = False
        elif self.en_script:
            return
        if not self.pila or self.pila[-1] != tag:
            raise AssertionError(f"Etiqueta de cierre inesperada </{tag}>; pila={self.pila[-5:]}")
        self.pila.pop()


class TestLanding(unittest.TestCase):
    def test_landing_al_dia(self) -> None:
        """En cada push/CI la landing generada debe coincidir con el estado actual del repositorio."""
        errores = landing.comprobar()
        self.assertEqual(
            errores,
            [],
            "La landing está desactualizada. Ejecuta `python3 scripts/landing.py`:\n"
            + "\n".join(f"  - {e}" for e in errores),
        )

    def test_detecta_desfase_en_html_y_json(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            destino = Path(tmp)
            landing.escribir(destino)
            self.assertEqual(landing.comprobar(destino), [])
            self.assertEqual(landing.main(["--check", "--salida", str(destino)]), 0)

            html_path = destino / "index.html"
            html_orig = html_path.read_text(encoding="utf-8")
            html_path.write_text(html_orig + "<!-- desfase -->", encoding="utf-8")
            self.assertTrue(landing.comprobar(destino))
            self.assertEqual(landing.main(["--check", "--salida", str(destino)]), 1)

            html_path.write_text(html_orig, encoding="utf-8")
            json_path = destino / "estado.json"
            datos = json.loads(json_path.read_text(encoding="utf-8"))
            datos["totales"]["teoremas"] += 1
            json_path.write_text(json.dumps(datos), encoding="utf-8")
            self.assertTrue(landing.comprobar(destino))
            self.assertEqual(landing.main(["--check", "--salida", str(destino)]), 1)

    def test_grafo_lean_y_html_valido(self) -> None:
        estado = landing.recopilar_estado()
        grafo = estado["grafo"]
        self.assertGreaterEqual(grafo["total_nodos"], 60)
        self.assertGreaterEqual(grafo["total_aristas"], 200)
        ids = {n["id"] for n in grafo["nodos"]}
        for a in grafo["aristas"]:
            self.assertIn(a["from"], ids)
            self.assertIn(a["to"], ids)

        html_doc = landing.render_html(estado)
        self.assertEqual(html_doc, landing.render_html(estado))

        parser = _HTMLBalanceado()
        parser.feed(html_doc)
        self.assertEqual(parser.pila, [])
        self.assertIn(landing.DOMINIO, html_doc)
        self.assertIn(landing.URL_POST_PORTFOLIO, parser.enlaces)
        self.assertIn(landing.URL_EXPLORADOR, parser.enlaces)
        self.assertIn("estado.json", parser.enlaces)
        self.assertEqual(estado["roadmap"]["total_fases"], 7)

    def test_parsear_roadmap(self) -> None:
        muestra = """# Roadmap

## Fase 1 — Cimientos

Descripción de la fase 1.

- [x] **Orquestador:** hecho.
- [x] **CLI:** con subítems:
  - [x] Subítem A.
  - [x] Subítem B.

---

## Fase 2 — Cobertura

Descripción de la fase 2.

- [x] **Bloque 1:** hecho.
- [ ] **Bloque 2:** pendiente:
  - [x] Subítem C.
  - [ ] Subítem D.

---

## Fase 3 — Futuro

- [ ] **Algo futuro.**
"""
        rm = landing.parsear_roadmap(muestra)
        self.assertEqual(rm["total_fases"], 3)
        self.assertEqual(rm["fases_completadas"], 1)
        self.assertEqual(rm["fase_actual"], 2)
        self.assertEqual(rm["total_hitos"], 7)
        self.assertEqual(rm["completados_hitos"], 5)
        self.assertEqual(rm["fases"][0]["estado"], "completada")
        self.assertEqual(rm["fases"][1]["estado"], "en_curso")
        self.assertEqual(rm["fases"][2]["estado"], "pendiente")


if __name__ == "__main__":
    unittest.main()
