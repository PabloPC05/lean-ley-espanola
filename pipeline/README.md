# Pipeline de fichas: formalizar deducciones con un modelo barato y comprobaciones que no se fían de él

Probado el 10-12-2026 con DeepSeek V4.1 Flash (vía `vibe`) sobre las deducciones autonómicas del
IRPF de **Illes Balears** (27 artículos) y **Galicia** (25 bloques del art. 5).

## Idea

El modelo no escribe Lean. Rellena una **ficha JSON** por deducción. Todo lo demás lo hacen
comprobaciones deterministas, otros encargos independientes al modelo y el kernel de Lean:

| Paso | Script | Quién | Qué garantiza |
|---|---|---|---|
| 1 Extraer | `extraer.py` | modelo | ficha JSON por deducción, con la evidencia literal de cada cifra |
| 2 Validar | `validar.py` | determinista | cada cifra está literalmente en el texto; cada apartado está en una ficha o en «no formalizado»; coherencia (umbrales, %). Si falla, el modelo repara (hasta 2 veces) |
| 3 Tests ciegos | `ciegos.py` | modelo, sin ver la ficha | casos calculados a mano a partir del texto, comparados con la ficha |
| 4 Árbitro | `ciclo.py` | modelo, con texto + ficha + caso | cada discrepancia: «ficha» (se re-extrae con la observación), «caso» (se descarta) o «ambiguo» (a revisión) |
| 5 Generar | `generar.py` | determinista | módulo Lean con una `def … : Ficha` por deducción + casos de borde `by decide`; los casos ciegos acordados van a `LeyEspanola/Pruebas/Fichas/` |
| 6 Mutación | `mutar.py` | determinista | cada cifra y cada regla de la ficha cambia algún caso; una cifra que no cambia nada está en el campo equivocado |
| 7 Compilar | `lake` | kernel | la ficha y todos los casos, en ~2 s por comunidad |
| 8 Revisión | `informe.py` | persona | solo lo que no se ha cerrado solo, por prioridad |

Todo de una vez: `pipeline/ejecutar.sh balears` (o `galicia`). Las respuestas del modelo se cachean
por prompt en `pipeline/cache/` (fuera de git): repetir una ejecución no llama al modelo.

La plantilla Lean es `LeyEspanola/Territorial/FichaDeduccion.lean`: un único evaluador
(`Ficha.importe`) con sus teoremas; los módulos generados solo contienen datos y casos.

## Resultados del piloto

Segunda versión de la plantilla (condiciones con cifra, incrementos, límite de renta incrementado por
colectivo dentro de la misma ficha, dudas → `Criterios`):

| | Illes Balears | Galicia |
|---|---|---|
| Unidades de texto | 27 | 25 |
| Deducciones generadas / a mano | 43 / 1 | 42 / 1 |
| Casos de borde en Lean | 569 | 305 |
| Casos ciegos coincidentes (DeepSeek) | 184/184 | 175/183 |
| `Criterios` generados (aceptados por las comprobaciones) | 12 | 11 |
| Mutantes detectados | 531/535 (99,3 %) | 349/352 (99,1 %) |
| Tiempo de una vuelta completa (8 en paralelo, sin caché) | ~14 min | ~15 min |
| Coste de modelo | 0 $ (DeepSeek alojado en Mistral) | 0 $ |

Primera versión (sin condiciones): Baleares 62 fichas, 248/248 ciegos, 664/664 mutantes; Galicia
42 fichas con 8 a mano. Con Mistral Large como segundo modelo de tests ciegos, Baleares dio 243/248.

En aquella versión, las 8 discrepancias que quedaban en Galicia estaban en los tres puntos difíciles
conocidos y llegaban a la cola de revisión en vez de quedarse en silencio: la familia numerosa «en el resto de los casos» (la
referencia a mano lo resuelve con un `Criterio`; el pipeline adopta la otra lectura y el árbitro lo
señala), la deducción que se reparte entre cuatro ejercicios (5.Once) y la base máxima anual por
vivienda (5.Veintidós).

**Contra la referencia hecha a mano y auditada** (`DeduccionesIRPFGalicia.lean`): en las
deducciones que cubren las dos, todas las cifras, umbrales, tramos y prorrateos coinciden. Lo que la
referencia resolvió con un `Criterio` (familia numerosa «en el resto de casos») el pipeline lo mandó a
revisión como ambiguo.

**Errores que cazó cada capa** (todos con todas las cifras presentes en el texto, así que el
validador solo no basta):

- tests ciegos + árbitro: el +20 % de familias numerosas aplicado también al límite general
  (nacimiento y adopción), un «superior a» leído al revés, el tope «por contribuyente» en conjunta, una
  base máxima tomada por tope;
- mutación: la «base máxima anual de 3.000 € por vivienda» puesta como tope de la deducción (Galicia
  5.Veintidós), que ni los tests ciegos ni el árbitro vieron;
- revisión manual de muestra: una deducción solo para 2022 sin marca de vigencia (de ahí el campo
  `ejercicios`).

**Primera vuelta frente a la final** en Baleares: 171/222 casos ciegos coincidentes (77 %) con los
prompts iniciales → 248/248 tras incorporar lo aprendido. Las mejoras están en los prompts y la
plantilla, no en las fichas a mano.

## Estado actual y criterio de adopción (10-12-2026)

Después del piloto se añadieron el blindaje v1 (`47ad706`), la ronda de corrección con el segundo
modelo, que solo adopta una re-extracción si pasa la validación (`eecc579`), la re-ejecución de
Galicia con esa ronda (`292e21c`), la preparación de Asturias (`a92aec8`) y el candado `flock`
(`18621dd`).

**Galicia, última ejecución** (`pipeline/informes/galicia-revision.md`):

- Casos ciegos: **163/172** coinciden. De las 9 discrepancias, el árbitro atribuye **6 a la ficha** y
  **3 al caso**.
- Mutación: **346/348** mutantes detectados.
- Control del segundo modelo (mistral-large-4): **18 objeciones de severidad alta**.
- **64 avisos de prioridad alta** del control del segundo modelo y **72 dudas** anotadas.
- Discrepancias abiertas: familia numerosa, cuidado de hijos, eficiencia energética, el reparto de
  una deducción entre ejercicios y la base máxima por vivienda.

**Otras comunidades:** Illes Balears sigue con la versión anterior del pipeline. Asturias está
preparada (fuente del BOE, contraste del Manual de la AEAT y entrada en `normas.py`), pero no se ha
ejecutado.

**Criterio de adopción (decisión de Pablo, 10-12-2026):** las versiones hechas a mano de las
deducciones autonómicas (p. ej. `DeduccionesIRPFGalicia.lean`) son las oficiales. El pipeline solo se
adopta si funciona bien, es decir, si reproduce la versión a mano: Galicia con 172/172 casos ciegos
sin discrepancias. Mientras tanto esta rama no entra en `main`, y las dos versiones tienen que
funcionar.

**Candado `flock` (`18621dd`):** `pipeline/ejecutar.sh` toma un candado **global por worktree**
(no por comunidad), porque todas las normas comparten `pipeline/cache`, el test diferencial y los
artefactos de `lake build`. Si ya hay una ejecución en curso, la nueva aborta con código **75**; si
no se encuentra `flock`, aborta con código 69. El fichero del candado vive en el `.git` del
worktree, fuera de git.

## Reglas que deja el piloto

1. **Las cifras se demuestran con texto literal.** Ninguna cifra entra sin una evidencia que esté
   carácter a carácter en el texto oficial.
2. **La plantilla manda; lo que no cabe, a mano.** `encaja: false` con motivo; nunca se fuerza.
3. **Los tests ciegos no ven la ficha** y la interfaz de datos se explica sin ambigüedad (qué es una
   unidad, que el gasto es el total del contribuyente, que el límite de cuota líquida se aplica al
   integrar). Las falsas alarmas del piloto venían de ahí.
4. **Toda discrepancia pasa por el árbitro**, y la ficha solo se corrige re-extrayéndola con la
   observación: nadie edita fichas ni Lean generado a mano.
5. **Una cifra sin efecto es un error**, no un test que falta.
6. **Al menos un modelo de otra familia** hace una ronda de tests ciegos (aquí, Mistral Large), porque
   extractor y tests del mismo modelo pueden equivocarse igual.
7. **La persona solo lee `<norma>-revision.md`**: discrepancias, cifras sin efecto, lo que va a mano,
   vigencias y dudas.

## Límites conocidos y siguiente extensión de la plantilla

- Hecho en la segunda versión: condiciones con cifra, incrementos («se duplicará», «+20 %»), límite
  de renta incrementado por colectivo y `Criterios` generados (Galicia pasó de 8 fichas a mano a 1).
- Las variantes de una misma deducción (por ejemplo, la general y la de un colectivo con más
  cuantía) son fichas separadas: el módulo de integración tiene que elegir una, no sumarlas.
- Bases máximas por unidad y por ejercicio con arrastre a ejercicios siguientes, y prorrateos de una
  deducción entre varios ejercicios (Galicia 5.Once, 5.Veintidós): hoy van a revisión.
- Las dudas salen demasiadas (81 en Baleares): hay que pasarlas por el árbitro para separar las que
  cambian el resultado (→ `Criterios` generados) de las que son notas.
- La vigencia (`ejercicios`) se anota pero la ficha no la comprueba; los textos de `fuentes/` son los
  consolidados actuales, no los de un ejercicio concreto.
- Los módulos generados no están cableados en `LeyEspanola.lean` ni las siglas autonómicas en
  `scripts/norma.py` (cobertura y manifiesto).

## Cómo se aplica al resto

- **Otra comunidad:** bajar su texto a `fuentes/es/`, añadir una entrada en `normas.py` (fuente,
  sigla, módulo y artículos) y `pipeline/ejecutar.sh <clave>`. Los artículos con apartados «Uno.,
  Dos.» se procesan por bloques (`5.Dos`).
- **Otras materias** (tarifas y reducciones del ISD, tipos del ITPAJD, mínimos y escalas, tablas de
  los reglamentos): la misma cadena con otra plantilla Lean y otro esquema de ficha. Lo que cambia por
  materia es `FichaDeduccion.lean`, el prompt de extracción, el espejo de `modelo.py` y la lista de
  campos de `validar.py`/`mutar.py`; los pasos y las reglas son los mismos.
- **Lo que no tiene forma de tabla** (procedimientos de la LGT, plazos, órganos) no se beneficia de
  fichas: ahí siguen los agentes con las reglas del repo, pero con los pasos 3, 4, 6 y 8 (tests ciegos,
  árbitro, mutación de constantes y cola de revisión).
