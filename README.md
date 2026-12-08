<img src="assets/icon.svg" width="64" height="64" alt="">

# Lean - Ley española

Formalización de la legislación española en Lean 4, empezando por la Constitución.

- Textos: [legalize-es](https://github.com/legalize-dev/legalize-es), fijados a un commit (`fuentes/FUENTES.md`).
- Reglas y forma de trabajar: [`AGENTS.md`](AGENTS.md). Ejemplo de referencia: `LeyEspanola/CE/TituloX.lean`.
- Comprobar todo: `scripts/comprobar.sh` (compila, busca `sorry`/`axiom` y mide la cobertura por apartados).
