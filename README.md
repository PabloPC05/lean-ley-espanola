<img src="assets/icon.svg" width="64" height="64" alt="">

# Lean - Ley española

Formalización de la legislación española en Lean 4, empezando por la Constitución.

## Estado de la Constitución

- Los 425 apartados citados: 389 formalizados y 36 marcados «no formalizado» con su motivo.
- 1.026 teoremas y 2.980 casos comprobados por el kernel, sin `sorry`, `axiom` ni `native_decide`.
- 26 criterios interpretativos parametrizados (las lecturas que el texto no zanja) y 425 notas
  interpretativas —todas con un caso concreto y una fuente verificable—, con 7 lagunas y 8
  fricciones, reunidas en [`auditoria/CE.md`](auditoria/CE.md).
- Las votaciones reales de los tests (mociones de censura, investiduras, art. 155) citan el Diario
  de Sesiones; las remisiones entre títulos son dependencias reales salvo 2 que crearían un ciclo
  de imports (`-- ENLACE`, con el motivo).
- Módulos de integración entre títulos (`CE/Integracion.lean`), procedimientos de extremo a extremo
  (`CE/Flujos.lean`), registro tipado de remisiones a normas externas (`CE/Remisiones.lean`) y
  tests adversariales independientes (`Pruebas/`).

## Estado del IRPF

- Los 641 apartados de la Ley 35/2006, del IRPF: 290 formalizados y 351 marcados «no formalizado» con
  su motivo, con las disposiciones adicionales, transitorias, derogatorias y finales dentro de la
  cuenta.
- 1.456 teoremas y 2.944 casos comprobados por el kernel, sin `sorry`, `axiom` ni `native_decide`.
- 224 notas interpretativas —54 criterios, 75 interpretaciones, 79 simplificaciones, 4 dudas, 5
  lagunas y 7 fricciones, todas con un caso concreto y una fuente—, reunidas en
  [`auditoria/IRPF.md`](auditoria/IRPF.md).
- Registro tipado de las 340 remisiones a normas externas en `IRPF/Remisiones.lean`, que separa las
  270 remisiones de las 70 menciones y da el motivo de cada mención.

## Estado del bloque tributario y de Hacienda

- Además de la Constitución y el IRPF, el repositorio cubre la LGT, el IS, el IVA, el IRNR, el ISD, el
  IP, el ITPAJD, los IIEE, las Haciendas Locales, la financiación autonómica, el Concierto y el
  Convenio, la presupuestaria, las subvenciones y otros tributos, y una capa territorial autonómica y
  foral. En total, 272 módulos.
- Por artículos citados, la cobertura del bloque tributario y de Hacienda es de 2.852/3.909 (73 %).
  El detalle por norma y lo que queda (backlog maestro de ~1.780 tareas pendientes) están en
  [`PLAN.md`](PLAN.md).
- Hay 2 módulos huérfanos, fuera de `lake build`: `Pruebas.ValidacionExternaIRPF` (la línea 546
  pone 5550 donde debería poner 6700) y `CE.Conceptos.Ciudadano`.

## Pipeline de fichas (en piloto)

En la rama `pipeline-piloto` hay una cadena que extrae con DeepSeek las deducciones autonómicas del
IRPF como fichas JSON y genera el Lean, con un segundo modelo revisor, tests ciegos y mutación
(`pipeline/README.md` en esa rama). Está probada con Illes Balears y Galicia, y Asturias está preparada. Las
versiones hechas a mano son las oficiales: el pipeline solo se adopta si las reproduce.

## Cómo se garantiza

1. **Kernel de Lean:** cada regla es `def` + `Decidable` + `theorem`/`example`.
2. **Scripts:** `scripts/comprobar.sh` compila, cuenta los avisos, rechaza atajos, mide la cobertura
   por apartado, valida el registro de remisiones contra el texto, comprueba que
   [`auditoria/CE.md`](auditoria/CE.md) está al día, pasa los tests de los scripts (`scripts/tests/`)
   y compara las huellas del texto con el manifiesto (`fuentes/manifiesto/`) para detectar reformas
   sin revisar.
3. **Revisión interpretativa:** revisiones de fidelidad (`revision/`), contraste de cada
   interpretación con las Sinopsis del Congreso y las leyes de desarrollo (`fuentes/contraste/`), y
   contraste jurídico artículo a artículo con la IA de Legálitas ([`revision/contraste-legalitas.md`](revision/contraste-legalitas.md)).
4. **Errores de redacción:** `scripts/redaccion.py` resuelve las 3.437 remisiones internas de las
   dieciocho normas de `fuentes/es/` contra su estructura real; los ocho errores que encuentra están
   triados y certificados con un teorema en `LeyEspanola/Redaccion/`
   ([`redaccion/INFORME.md`](redaccion/INFORME.md)).

## Fuentes

Textos de [legalize-es](https://github.com/legalize-dev/legalize-es) fijados a un commit
(`fuentes/FUENTES.md`): la Constitución y sus leyes de desarrollo (LOTC, LOREG, LOPJ, LO 4/1981,
Reglamentos del Congreso y del Senado…).

Reglas y forma de trabajar: [`AGENTS.md`](AGENTS.md). Ejemplo de referencia: `LeyEspanola/CE/TituloX.lean`.
Plan maestro (qué está hecho, qué queda y cómo se reparte en paralelo): [`PLAN.md`](PLAN.md).
Hoja de ruta de aplicaciones del IRPF: [`ROADMAP.md`](ROADMAP.md).

## Landing y explorador web

El proyecto genera dos salidas estáticas (ambas con URLs relativas y con los colores y tipografías
de ppardocotos.com, fuentes locales en `web-src/fonts/`, licencia OFL):

- **Landing del proyecto (`landing/`):** resumen del estado actual de la Constitución, la Ley del
  IRPF, los errores de redacción del BOE y el progreso en vivo de [`ROADMAP.md`](ROADMAP.md). Se
  regenera con `python3 scripts/landing.py` y se comprueba automáticamente en cada `push` con
  `python3 scripts/landing.py --check` (`scripts/comprobar.sh`, `scripts/tests/test_landing.py` y
  `.github/workflows/landing.yml`).
- **Explorador interactivo (`web/`, ignorado por git):** texto oficial, reglas que lo citan, notas
  interpretativas, lagunas, procedimientos y grafo de módulos:

```
python3 scripts/landing.py && python3 -m http.server -d landing
python3 scripts/web.py && python3 -m http.server -d web
```

Ambas salidas se publican en el portfolio como salidas del post con
`scripts/publicar_en_portfolio.sh <ruta-al-portfolio>`, que copia la landing a
`public/lean-ley-espanola/` y el explorador a `public/lean-ley-espanola/explorador/`.

## Licencia

El código, la formalización en Lean y los scripts se publican bajo licencia [Apache-2.0](LICENSE).
Los textos normativos en `fuentes/es/` proceden del BOE a través de legalize-es y se reutilizan
conforme a las condiciones de reutilización de la Agencia Estatal Boletín Oficial del Estado.
