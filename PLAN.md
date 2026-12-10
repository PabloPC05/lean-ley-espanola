# Plan maestro

Memoria maestra del proyecto: qué está hecho, qué queda y cómo se reparte entre agentes en
paralelo. Se actualiza al cerrar cada tanda (ver [Cómo se mantiene](#cómo-se-mantiene)).

Fecha del corte: **10 de diciembre de 2026**. Todo lo hecho está en `main`, y todo el trabajo
pendiente se hace en dev-machine.

## Qué está hecho

| Bloque | Estado |
|---|---|
| Constitución | 425/425 apartados citados: 389 formalizados y 36 marcados «no formalizado» con su motivo |
| IRPF (Ley 35/2006) | 641/641 apartados citados (artículos y disposiciones): 290 con regla ejecutable y 351 marcados «no formalizado» con su motivo. Liquidación de extremo a extremo y validación contra 26 supuestos publicados |
| Bloque tributario estatal | LGT, IS, IVA, IRNR, ISD, IP, ITPAJD, IIEE, Haciendas Locales, financiación autonómica, Concierto y Convenio, presupuestaria, subvenciones, mecenazgo, aduanas y otros tributos |
| Capa territorial | IRPF, ISD, IP e ITPAJD autonómicos en parte; IRPF foral de Álava empezado (la escala de 2025) |
| Modelos de la AEAT | Casillas del Modelo 100, 303 y 130; verificación del borrador; contratos JSON |
| Errores de redacción del BOE | 7 errores certificados en Lean (`LeyEspanola/Redaccion/`) |
| Inventario de lo que falta | Backlog de 1.795 tareas atómicas en `revision/cobertura/backlog-maestro.json` |
| Pipeline de fichas (rama `pipeline-piloto`) | Piloto de extracción automática de las deducciones autonómicas del IRPF con DeepSeek y un segundo modelo revisor, mistral-large-4: probado con Illes Balears y Galicia, Asturias preparada sin ejecutar. **No adoptado**: las versiones hechas a mano son las oficiales y el pipeline solo entra en `main` si las reproduce |

En cifras: 272 módulos, 16.287 teoremas y 33.111 casos comprobados por el kernel, sin `sorry`,
`axiom` ni `native_decide`. `lake build` y `scripts/comprobar.sh` en verde, pero hay 2 módulos
huérfanos que ningún agregador importa y que por eso no se compilan: `Pruebas.ValidacionExternaIRPF`
(en la línea 546 pone 5550 donde debería poner 6700, así que no compilaría) y
`CE.Conceptos.Ciudadano`. Hay un check de módulos huérfanos para `comprobar.sh` en una rama sin
fusionar (`efe6294`).

### Cobertura por artículos de las normas tributarias y de Hacienda

Medida con `python3 scripts/cobertura_leyes.py`: un artículo cuenta si al menos un `.lean` lo cita.
Una cita no dice que el artículo esté formalizado entero; el detalle lo dan los inventarios de
`revision/cobertura/`.

| Bloque | Artículos citados | % |
|---|---:|---:|
| Ley General Tributaria | 290/290 | 100 % |
| Leyes de los impuestos estatales | 724/757 | 96 % |
| Reglamentos | 885/1.243 | 71 % |
| Financiación territorial y local | 392/551 | 71 % |
| Hacienda Pública no tributaria | 214/581 | 37 % |
| Otros tributos y regímenes especiales | 347/487 | 71 % |
| **Total** | **2.852/3.909** | **73 %** |

Los huecos más grandes por norma:

- **Reglamentos:**
  - Reglamento del IRPF: 41/125.
  - Reglamento de los Impuestos Especiales: 83/175.
  - Reglamento del ITPAJD: 77/125.
  - Reglamento del IS: 42/70.
  - Reglamento del IVA: 76/116.
  - Reglamento de Recaudación: 90/135.
- **Haciendas Locales:** 112/225. Faltan los arts. 111–223 (presupuesto y gasto local).
- **Ley General Presupuestaria:** 90/186. Faltan los arts. 90–182.
- **Patrimonio de las Administraciones Públicas:** 21/201.
- **Funcionamiento del Tribunal de Cuentas:** 2/93.
- **REF de Canarias:** Ley 20/1991, 84/112; Ley 19/1994, 22/90.
- **Ley 7/2024:** 27/71.

## Qué queda

El backlog maestro tiene **1.781 tareas pendientes** (14 hechas en las tandas 1 y 2 del 10-12-2026,
listadas en `revision/cobertura/hechas.txt`).

Las horas suponen unos 0,4 h·agente por tarea S y 0,7 por tarea M, auditoría incluida. Sale de la
única medición que hay: 14 tareas en 2 h 12 min con 3 agentes. Cuenta con un margen de ±50 %.

| Bloques | Qué cubren | Tareas | S / M | h·agente |
|---|---|---:|---:|---:|
| l1–l6, r1–r2 | LIRPF por tramos de artículos y su Reglamento | 169 | 104 / 65 | 86 |
| c1–c5 | Casillas del Modelo 100 | 153 | 56 / 97 | 90 |
| a1–a8 | IRPF autonómico de las 15 comunidades de régimen común | 225 | 91 / 134 | 130 |
| f1–f4 | IRPF foral: Navarra, Bizkaia, Gipuzkoa y Álava | 187 | 45 / 142 | 117 |
| s1 | IVA, IGIC, AIEM, IPSI, aduanas, facturación, SII y Verifactu; modelos 303 y 390 | 146 | 70 / 76 | 81 |
| s3 | ISD, ITPAJD e IP, estatales, autonómicos y forales; modelos 600, 620, 630, 650, 651, 714 y 718 | 444 | 248 / 196 | 236 |
| s4 | IIEE, otros tributos estatales, Haciendas Locales, tasas, financiación, presupuestaria y subvenciones | 316 | 179 / 137 | 168 |
| s5 | Autónomos: RETA, Estatuto del Trabajo Autónomo, retenciones y modelos 036, 111, 115, 180, 190, 347 y 349 | 141 | 61 / 80 | 80 |
| **Total** | | **1.781** | **854 / 927** | **~990** |

Sin inventariar todavía:

- **`s2`**: la LGT y sus reglamentos (gestión e inspección, recaudación, revisión, sanciones), el IS
  y el IRNR. Están citados casi por completo, pero nadie ha medido cuánto de cada artículo tiene
  regla ejecutable.
- **`l6`** (arts. 96–108 y disposiciones del IRPF) se inventarió antes de que llegara
  `IRPF/Disposiciones.lean`, que cita las 641 disposiciones: hay que repasar qué tareas quedan
  cerradas.
- **Cosas sueltas abiertas** (`revision/propuesta-cierre-flota2.md`, §4): auditar
  `AEAT/CasillasModelo303Y130`, fijar una sola fuente de verdad para el art. 38.1 LIRPF (modelado
  tres veces) y resolver contra el BOE las lecturas de Cataluña (art. 612-3.3) y de Asturias
  (Ley 3/2025).

Fuera del bloque tributario:

- **Estatuto de los Trabajadores:** **aparcado** desde el 10-12-2026 (rama
  `estatuto-trabajadores`, sin cablear). Borrador sin compilar (7 módulos, 11.000 líneas).
- **Aplicaciones del IRPF:** fases de [`ROADMAP.md`](ROADMAP.md).

## Decisiones de Pablo (10-12-2026)

- **Versión oficial de las deducciones autonómicas:** la hecha a mano. El pipeline se adopta solo si
  funciona bien, es decir, si reproduce la versión a mano (Galicia 172/172 casos ciegos sin
  discrepancias). Mientras tanto no entra en `main`, y las dos versiones tienen que funcionar.
- **Refactor estructural aprobado:** una capa común `Comun/` para `Centimos`, `PuntosBasicos` y
  `Fecha` (hoy definidos muchas veces), corregir las dependencias invertidas y deduplicar los
  artículos modelados varias veces. Se hace cuando no haya agentes tocando el repositorio, porque
  cambia casi todos los ficheros.
- **`luffy` descartado:** sus reservas de tareas se quitaron (commit `d4714a8`) y `s3` y `s5` se
  hacen en dev-machine.
- **Estatuto de los Trabajadores aparcado:** la rama `estatuto-trabajadores` se conserva.
- **Candado `flock`** en `pipeline/ejecutar.sh` (commit `18621dd` de la rama `pipeline-piloto`),
  para que dos agentes no ejecuten el pipeline a la vez.
- **Legálitas: contraste archivado.** No se vuelven a pasar las auditorías por Legálitas; el
  contraste con el Manual de la AEAT y con el segundo modelo cumple esa función.

## Orden de lo pendiente

1. Subir `pipeline-piloto` a GitHub para ponerla a salvo (solo existe en dev-machine). No fusionarla
   en `main` hasta que reproduzca la versión a mano.
2. Decidir si se terminan o se descartan los 3 ficheros sin commit del worktree
   `agent-afb2a6014699346b5` (`IRPF/CuotaYEscalas`, `Patrimonio/GrandesFortunas`,
   `Territorial/Alava/Tipos`), arreglos de auditoría que se quedaron a medias.
3. Fusionar el check de módulos huérfanos (`efe6294`) y cablear o retirar los 2 huérfanos.
4. Corregir `Pruebas/ValidacionExternaIRPF.lean:546` (5550 → 6700) e importarlo para que se compile.
5. Limpiar los 3 stashes viejos y las ramas ya integradas, y subir `main` (lleva commits sin subir).
6. Cerrar Galicia en el pipeline: resolver las 6 discrepancias de ficha y los 2 mutantes sin detectar,
   y ampliar la plantilla `FichaDeduccion.lean` (deducciones repartidas en varios ejercicios, base
   máxima con arrastre, variantes que se eligen en vez de sumarse). Revisar en lote los avisos y las
   dudas, y repetir con Baleares, que usa la versión antigua.
7. Asturias con el pipeline, y después el resto de comunidades de régimen común.
8. Refactor estructural (`Comun/`), cuando el repositorio esté quieto.
9. La siguiente flota sobre el backlog maestro (~1.780 tareas), en el orden de la tabla de arriba.

## Gantt

Hecho y pendiente, con 13 agentes en paralelo, todos en dev-machine. Un día es una
jornada de unas 8 h de trabajo de los agentes. Los bloques en rojo son la ruta crítica.

```mermaid
gantt
    title Formalización del sistema tributario y de Hacienda
    dateFormat YYYY-MM-DD
    axisFormat %d/%m

    section Hecho
    Constitución (425 apartados)                       :done, h1, 2026-12-08, 2d
    IRPF, Ley 35/2006 (641 apartados)                  :done, h2, 2026-12-08, 2d
    Bloque tributario estatal (LGT, IS, IVA, IRNR…)    :done, h3, 2026-12-09, 1d
    Inventario de cobertura (1.795 tareas)             :done, h4, 2026-12-09, 2d
    Flota 2 y tandas 1-2 del 10-12-2026                :done, h5, 2026-12-09, 2d
    Limpieza e integración en main                     :done, h6, 2026-12-10, 1d

    section 0 · Cierre (1 agente, dev)
    s2: inventario LGT, IS e IRNR                      :c0a, 2026-12-11, 1d
    Auditorías y decisiones abiertas contra el BOE     :c0b, after c0a, 1d
    s2: tareas del inventario (estimado)               :c0c, after c0b, 9d

    section IRPF estatal (2 agentes, dev)
    l1-l6 y r1-r2: LIRPF y Reglamento (169)            :irpf, 2026-12-11, 6d
    c1-c5: casillas del Modelo 100 (153)               :crit, m100, after irpf, 6d

    section Territorial (3 agentes, dev)
    a1-a8: IRPF autonómico (225)                       :aut, 2026-12-11, 6d
    f1-f4: IRPF foral (187)                            :for, after aut, 5d
    Pipeline de fichas: Galicia 172/172, Asturias y resto de CCAA :pipe, 2026-12-11, 3d

    section Cedidos (3 agentes, dev)
    s3: ISD, ITPAJD e IP (444)                         :s3, 2026-12-11, 10d

    section IVA e imposición indirecta (1 agente, dev)
    s1: IVA, IGIC, IPSI, aduanas, facturación (146)    :s1, 2026-12-11, 10d

    section Otros tributos y autónomos (3 agentes, dev)
    s4: IIEE, HHLL, financiación, presupuestaria (316) :s4, 2026-12-11, 7d
    s5: autónomos, RETA y retenciones (141)            :s5, after s4, 4d

    section Cierre
    Integración, adversariales, auditoría y merge      :crit, fin, after m100, 2d
```

Con este reparto todo el backlog cabe en unas **14 jornadas**. La ruta crítica es
LIRPF → Modelo 100 → integración, porque las casillas del Modelo 100 tocan los mismos ficheros que
los tramos de la LIRPF (ver abajo) y no pueden ir a la vez que ellos.

## Cómo se paraleliza

1. **Un coordinador por carril, cada uno en su worktree.** Los agentes de un mismo carril trabajan
   en ese worktree, cada uno en sus propios ficheros. Solo el coordinador toca los agregadores
   (`LeyEspanola.lean`, `LeyEspanola/IRPF.lean`, `LeyEspanola/Territorial.lean`…), compila el
   árbol entero y hace commit al cerrar cada tanda.
2. **Por comunidad, no por impuesto.** El mismo agente hace el IRPF autonómico de una comunidad y
   después su ISD, ITPAJD e IP: ya conoce sus textos.
3. **Los forales van en cadena dentro de cada territorio** (parámetros → hecho imponible → bases →
   cuota → deducciones), pero los cuatro territorios van a la vez.
4. **Ficheros que tocan varios bloques: un solo dueño.** Lista completa en
   `revision/cobertura/backlog-maestro.json` (`ficheros_compartidos`). Los principales:

   | Fichero | Bloques que lo tocan | Dueño propuesto |
   |---|---|---|
   | `IRPF/BaseImponibleYLiquidable`, `IRPF/GananciasPatrimoniales`, `IRPF/Gestion`, `IRPF/Deducciones`, `IRPF/Exenciones` | l*, c*, r2, a8, s5 | IRPF estatal |
   | `AEAT/CasillasModelo100` | c1, c2, l6 | IRPF estatal |
   | `Territorial/DeduccionesIRPFAndaluciaYValencia`, `DeduccionesIRPFRestoCCAA`, `IRPFAutonomico` | a1–a8 | Territorial |
   | `Territorial/RegimenesForales` | f2–f4, s1, s5 | Territorial |
   | `FinanciacionCCAA/ConciertoVasco`, `ConvenioNavarra` | s1, s4 | Otros tributos |
   | `OtrosTributos/Contrabando` | s1, s4 | IVA |
   | `scripts/norma.py` | l2, r2, s1 | Cierre |

5. **Compilación.** Cada máquina admite unos 3 `lake build` a la vez (dev-machine: 6 núcleos y
   11 GB). Más agentes escribiendo no estorban; compilando, sí. Los agentes compilan su fichero con
   `lake env lean` y el coordinador hace el `lake build` completo.
6. **Dependencias entre carriles:**
   - Las casillas del Modelo 100 (c*) van después de sus tramos de la LIRPF (l*): c3 depende de l3,
     y c4 de l4 y l5.
   - Del carril s5, el modelo 130 y las retenciones dependen de l3 y de r1–r2.
   - Todo lo demás es independiente.

## Cómo se mantiene

- **Al cerrar una tanda:**
  1. Añade sus identificadores a `revision/cobertura/hechas.txt`.
  2. Regenera el resumen con `python3 revision/cobertura/consolidar.py`.
  3. Mide la cobertura con `python3 scripts/cobertura_leyes.py`.
  4. Actualiza las tablas y el Gantt de este fichero.
- **Al llegar un inventario nuevo** (como `s2`): sus tareas van a `revision/cobertura/<bloque>.tareas.json`
  y se vuelve a pasar `consolidar.py`.
- **Antes de subir:** `lake build` y `scripts/comprobar.sh` en verde.
