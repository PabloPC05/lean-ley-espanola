# Reglas para formalizar la ley española en Lean

Este repositorio formaliza normas españolas en Lean 4 (sin Mathlib). Empezó por la
Constitución (CE) y hoy abarca también el IRPF y buena parte del bloque tributario y de Hacienda.
Estas reglas valen para personas y agentes. El estado, lo que queda y cómo se reparte el trabajo
están en [`PLAN.md`](PLAN.md).

## Qué significa «formalizar» aquí

No se traduce el texto palabra por palabra. Se convierte en Lean **lo que tiene una regla
comprobable**: quién puede hacer qué, con qué mayoría, en qué plazo, qué norma o procedimiento
corresponde, qué órganos existen y cómo se componen, qué remite a qué. Lo que es una
proclamación de valores o un mandato sin regla concreta se **registra como no formalizado**, con
el motivo.

Cada regla formalizada viene con **comprobaciones**: casos concretos (`example ... := by decide`),
al menos uno que cumple y otro que no, y teoremas con consecuencias que un jurista reconocería
(p. ej. «el art. 14 no exige reforma agravada»). Son lo que demuestra que la formalización dice
lo que dice el texto: si un caso razonable da el resultado equivocado, el modelo está mal.

## El modelo a seguir

`LeyEspanola/CE/TituloX.lean` es el ejemplo de referencia. Léelo entero antes de empezar y copia
su estilo: docstring de módulo con lo formalizado y las simplificaciones, una sección por bloque,
`def` + instancia `Decidable` + `example`s + teoremas.

## Herramientas

- `scripts/norma.py articulo 87 88 DT4` — texto oficial de esos preceptos y las citas que les
  corresponden. **Trabaja siempre sobre este texto**, no de memoria: está consolidado a 2026 (el
  art. 69.3 se reformó en 2026, el 49 en 2024, el 135 en 2011, el 13.2 en 1992).
  Las normas formalizadas se eligen con `--ley` (`CE`, por defecto, o `IRPF`): cambia el texto, el
  manifiesto y el formato de las citas (`[CE 87.1]`, `[LIRPF 93.1]`).
- `scripts/comprobar.sh LeyEspanola.CE.TituloIII.Camaras --rango 66-80` — compila tu módulo,
  busca atajos prohibidos y dice qué apartados de tu rango faltan por citar. Con el módulo de otra
  ley comprueba esa ley (`--ley IRPF` la fuerza); sin argumentos, todas las registradas en
  `scripts/norma.py` (la lista sale de `scripts/norma.py leyes`, no de una lista escrita a mano).
- `lake build` compila todo el repositorio.
- `scripts/norma.py desfase` — compara el texto actual de `fuentes/` con el manifiesto de huellas
  (`fuentes/manifiesto/<BOE-id>.tsv`, uno por ley) y lista los apartados reformados y las
  declaraciones que los citan. Tras revisarlas: `scripts/norma.py manifiesto --aceptar 69.3`
  (`--ley IRPF` para la otra ley). `comprobar.sh` lo ejecuta para todas.
- `scripts/auditoria.py --ley IRPF` — informe de interpretaciones y criterios de esa ley
  (`auditoria/IRPF.md`); con `--check`, si está al día.

Las reglas se escriben siempre como `def` + instancia `Decidable` + `theorem`/`example`
comprobados por el kernel; no se sustituyen por etiquetas de texto ni por normas genéricas sin
contenido ejecutable.

## Reglas obligatorias

1. **Toca solo tus ficheros.** No edites `LeyEspanola/Nucleo/`, `CE/Estructura.lean` (es
   generado), `LeyEspanola.lean` ni los ficheros de otros títulos.
2. **Citas.** Cada apartado de tu rango tiene que aparecer como `[CE 87.1]` (o `[CE 166]` si el
   artículo no tiene apartados numerados; `[CE DT4.1]`, `[CE DA1]`, `[CE DD.3]`, `[CE DF]` en las
   disposiciones):
   - en el docstring de la declaración que lo formaliza, o
   - en la lista «No formalizado» del docstring del módulo, con este formato exacto y el motivo:
     `- [CE 1.1] no formalizado: proclama valores superiores sin regla comprobable.`
   El objetivo es formalizar todo lo que tenga regla; marca como no formalizado solo lo que de
   verdad no la tiene. Un apartado puede estar en parte formalizado y en parte no: cítalo en la
   declaración y explica en el docstring qué queda fuera.
3. **Fidelidad.** No añadas contenido que no esté en el texto. Si interpretas algo (una mayoría
   que el texto no fija, una palabra ambigua), escríbelo en el docstring empezando por
   «Interpretación:». Si una regla depende de una ley de desarrollo (p. ej. «en los términos que
   establezca una ley orgánica»), modela lo que fija la Constitución y deja lo demás como
   parámetro o campo, explicándolo.
   Cada «Interpretación:», «Simplificación:» o «Duda:» (y cada campo de `Criterios`) lleva detrás
   `Caso: …` (un ejemplo concreto en español llano donde la decisión cambia el resultado) y
   `Fuente: …` cuando la respalde algo verificable: la Sinopsis del Congreso del artículo
   (https://constitucion.congreso.es/detalle-articulo?numero=N), la LOTC, la LO 4/1981, los
   Reglamentos del Congreso o del Senado, otra ley de desarrollo o una STC, con su cita. No se usa
   como fuente la memoria del modelo. Lo que zanje una ley de desarrollo o doctrina asentada del TC
   se modela así y se cita; lo que siga siendo opinable se deja en `Criterios`.
   `scripts/auditoria.py` reúne todo esto en `auditoria/CE.md` para revisarlo sin leer Lean.
   Si al formalizar encuentras un hueco del propio procedimiento constitucional (algo que el texto
   no resuelve, como qué pasa si el Senado actúa fuera de plazo en el art. 90), anótalo con
   `Laguna: …`; si dos preceptos usan términos parecidos que cubren conjuntos distintos de
   artículos (p. ej. arts. 53, 81 y 86), con `Fricción: …`. El informe los recoge aparte.
4. **Prohibido**: `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe`. Los
   conceptos que la Constitución no define se modelan como parámetros, campos de estructuras o
   tipos inductivos, nunca como axiomas.
5. **Nombres en español**, sin tildes ni eñes en los identificadores (`anios`, `Camara`).
   Proposiciones y estructuras en `UpperCamelCase` (`AprobadaOrdinaria`), funciones y datos en
   `lowerCamelCase` (`procedimiento`). Namespace: el que trae tu fichero.
6. **Decidibilidad.** Todo predicado sobre datos finitos lleva instancia `Decidable` para que los
   casos se comprueben con `decide`.
7. **Remisiones a otros títulos.** Para remitir a partes enteras de la Constitución usa
   `CE/Estructura.lean` (`ubicacion`, `Articulo.enTitulo`, `enCapitulo`, `enSeccion`). Si
   necesitas un concepto que se formaliza en otro título, la remisión es una dependencia real, por
   este orden: (a) si lo comparten varios títulos, vive en `Nucleo/` y los dos lo importan; (b) si
   es de un solo título y no hay ciclo de imports, importa ese módulo y usa su definición. Solo si
   ninguna de las dos cabe sin cambiar el significado se deja una versión mínima marcada con
   `-- ENLACE: CE art. 87 (TituloIII.Leyes)` y se explica por qué en el docstring.
8. **Propuestas para el núcleo.** Si algo debería ir en `Nucleo/` porque lo usan varios títulos,
   defínelo en tu fichero y añade al final una sección `/-! ## Propuestas para el núcleo -/` que lo
   explique.
9. **Criterios interpretativos.** Cuando el texto admite más de una lectura razonable y la
   diferencia cambia resultados, no la fijes en silencio: cada módulo que lo necesite define
   ```lean
   /-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
   structure Criterios where
     /-- Art. 113.3: ... `true` = lectura X (adoptada por defecto), `false` = lectura Y. -/
     nombreDelCriterio : Bool := true
   ```
   y las definiciones afectadas reciben `(c : Criterios := {})`. Los teoremas que salen del texto
   literal se enuncian `∀ c : Criterios`; los que dependen de una lectura lo dicen en su
   hipótesis o en su enunciado. Lo que el texto fija sin ambigüedad no es un criterio: se modela
   tal cual. Cifras que el texto no da (p. ej. «fundamentalmente», «tres meses» en días) son
   parámetros, no constantes inventadas.
10. **Teoremas con contenido.** Un teorema cuyo enunciado se cumple para cualquier dato
   (p. ej. «la moción aprobada hace Presidente al candidato» demostrado sin usar que fue aprobada)
   no comprueba nada: la hipótesis que da sentido al nombre debe aparecer y usarse.
11. **Terminar.** `scripts/comprobar.sh <tu módulo> --rango <tu rango>` debe acabar en `OK`, sin
   apartados de tu rango sin citar. Luego haz commit de tus ficheros.

## Estructura

```
fuentes/                 textos de legalize-es (Markdown del BOE), fijados a un commit
fuentes/manifiesto/      huella del texto de cada apartado, una por ley (BOE-A-1978-31229.tsv, BOE-A-2006-20764.tsv)
fuentes/remisiones/      registros revisados de remisiones externas: CE.tsv e IRPF.tsv
scripts/norma.py         texto por artículo, estructura generada, cobertura, manifiesto y desfase, por ley
scripts/comprobar.sh     compilar + avisos + atajos prohibidos + cobertura + remisiones + auditoría al día + tests de los scripts + desfase, para todas las leyes del registro
scripts/auditoria.py     informe de interpretaciones, criterios y dudas → auditoria/CE.md y auditoria/IRPF.md
scripts/remisiones.py    registro de remisiones externas; `lean --ley X` genera LeyEspanola/X/Remisiones.lean (CE e IRPF) y `validar` comprueba el TSV contra el texto
scripts/tests/           tests de los scripts (solo `unittest`, sin dependencias)
scripts/traer_norma.sh   baja una norma de legalize-es a fuentes/
LeyEspanola/Nucleo/      vocabulario común a varios títulos, un módulo por tema:
  Votacion.lean          `Votacion`, tipos de `Mayoria` y umbrales
  Quorum.lean            quórum de asistencia (art. 79.1) y mayoría de los presentes (art. 79.2)
  Organos.lean           cámaras, órganos del Estado y sujetos de la iniciativa legislativa
  TribunalConstitucional.lean  composición (art. 159.1) y legitimación (art. 162.1.a)
  Normas.lean            clases de norma y rango de ley
  Fuentes.lean           qué es «ley», materia reservada a ley orgánica y remisión a títulos
  Derechos.lean          referencia a un derecho (artículo, apartado, letra) y amparo (art. 53.2)
  Personas.lean          nacionalidad, sexo y mayoría de edad
  Sufragio.lean          caracteres del sufragio y titularidad del art. 13.2
  Excepcion.lean         estados del art. 116 y coyuntura
  Tiempo.lean            días, `Plazo`, cómputos y plazos con nombre
  Calendario.lean        días hábiles y meses de fecha a fecha (RC art. 90): `Calendario`, `DentroDeHabiles`, `TranscurridosHabiles`, `DentroDeMeses`
  Listas.lean            utilidades de listas
LeyEspanola/CE/          la Constitución, un módulo por título o capítulo
LeyEspanola/IRPF/        la Ley 35/2006, del IRPF, un módulo por bloque (28 módulos: los de la ley, la
  liquidación de extremo a extremo, el Reglamento, Remisiones.lean, registro de remisiones a normas
  externas, y Disposiciones.lean, adicionales, transitorias, derogatorias y finales); cita `[LIRPF …]`
LeyEspanola/<área>/      el resto del bloque tributario y de Hacienda, un directorio por área, con su
                         agregador LeyEspanola/<área>.lean: AEAT, Autonomos, FinanciacionCCAA,
                         HaciendasLocales, ImpuestosEspeciales, Internacional, IRNR, IS, ISD, ITPAJD,
                         IVA, LGT, OtrosTributos, Patrimonio, Presupuestaria, Subvenciones
LeyEspanola/Territorial/ la capa autonómica y foral (IRPF, ISD, IP e ITPAJD); Territorial/Alava/ el foral
LeyEspanola/API.lean     contratos de intercambio (LeyEspanola/API/ContratosJSON.lean: contrato JSON de la liquidación)
LeyEspanola/Redaccion/   errores de redacción del BOE certificados en Lean; redaccion/ el informe
auditoria/               informes generados: CE.md (Constitución) e IRPF.md (Ley del IRPF)
LeyEspanola/Pruebas/     tests adversariales independientes de la formalización
revision/                revisiones, decisiones pendientes y backlog de cobertura (revision/cobertura/)
landing/, web-src/       landing estática y explorador web del proyecto
PLAN.md                  memoria maestra: qué está hecho, qué queda, Gantt y reglas de paralelización
ROADMAP.md               hoja de ruta de aplicaciones del IRPF
```

## Dónde y cómo se trabaja

- **Una sola máquina:** todo el trabajo pendiente se hace en dev-machine (desde el 10-12-2026 ya no se
  usa `luffy`, y sus reservas de tareas se quitaron).
- **Agentes:** el trabajo se hace con agentes DeepSeek lanzados desde hilos de T3 Code. Las tareas se
  parten en piezas lo más pequeñas posible («atomizadas»), y cada agente toca solo sus ficheros.
- **Un solo dueño por fichero compartido:** ver [`PLAN.md`](PLAN.md), «Cómo se paraleliza».
- **Pipeline de fichas** (rama `pipeline-piloto`, en piloto): extrae las deducciones autonómicas del
  IRPF como fichas JSON y genera el Lean. `pipeline/ejecutar.sh` lleva un candado `flock`, global por
  worktree, para que dos agentes no lo ejecuten a la vez. Las versiones hechas a mano de las
  deducciones son las oficiales; el pipeline solo se adopta si las reproduce.
