# Estado de la flota en `luffy` (MacBook Air M5)

> **Informe histórico.** `luffy` se descartó el 10-12-2026: todo el trabajo pendiente se hace en
> dev-machine y la lista de tareas que tenía reservadas se eliminó. Se conserva como registro de las
> tandas 1 y 2 del 10-12-2026.

Rama de trabajo: `luffy` (repo `~/Developer/lean-ley-espanola`).
Agentes ejecutados: Mistral Vibe (`vibe` 3.2.1) con modelo `deepseek-v4-1-flash-1017`, máximo 3 en paralelo (`4` núcleos de rendimiento `hw.perflevel0.physicalcpu` − 1), con cerrojo compartido `/usr/bin/lockf -k /tmp/lake.lock` (compatible con `compilar-en-luffy`).
Auditoría en dos fases: cada tarea terminada ha pasado por un segundo agente DeepSeek independiente que la ha contrastado contra el texto oficial de 2025 (API del BOE / `fuentes/es/`) y la ha corregido antes de pasar a commit.

## Reserva

- **1.157 tareas** reservadas entonces para esta máquina (bloques `a1-a8`, `f1-f4`, `s3`, `s5` + `s5_reta_*`). Esa reserva ya no existe: las tareas pendientes están en el backlog maestro (`revision/cobertura/backlog-maestro.json`) y se hacen en dev-machine.

## Tanda 1 (completada, auditada y en verde)

Build completo tras cablear los nuevos módulos en `LeyEspanola/Territorial.lean`:
`lake build` → **verde (510 trabajos, 3,16 s)**, sin `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by` ni `unsafe`, y `scripts/norma.py desfase` sin desfase (425 apartados).

### Ficheros nuevos

- `fuentes/es/BOE-A-2024-6951.md` (`a5-000`): texto consolidado del DL 1/2024 de Cataluña.
- `fuentes/es/BOE-A-2018-8159.md` (`a5-000`): texto consolidado del DL 1/2018 de Extremadura.
- `fuentes/manifiesto/BOE-A-2024-6951.tsv` (`a5-000`): huella de 390 apartados.
- `fuentes/manifiesto/BOE-A-2018-8159.tsv` (`a5-000`): huella de 299 apartados.
- `LeyEspanola/Territorial/DeduccionesAutonomicasVocabulario.lean` (`a7-001`): vocabulario común (`GastoAcreditable`, `DeduccionPorcentual`, `TramoPorBaseImponible`, `repartoPorMitad`, `limitadaALaCuota`).
- `LeyEspanola/Territorial/DeduccionesIRPFMurciaVivienda.lean` (`a7-002`): Murcia art. 1.Uno y DT 1.ª (vivienda habitual de jóvenes 5 % y régimen transitorio 2 %/3 %).
- `LeyEspanola/Territorial/DeduccionesIRPFCatalunaViolenciaMachista.lean` (`a5-002`): Cataluña art. 612-11 (alquiler de víctimas de violencia machista, DLeg 5/2025).
- `LeyEspanola/Territorial/DeduccionesIRPFCatalunaCooperativas.lean` (`a5-003`): Cataluña art. 612-12 (inversión en cooperativas agrarias y de vivienda, DLeg 5/2025).
- `LeyEspanola/Territorial/MinimosIRPFGalicia.lean` (`a6-002`): Galicia art. 3.Tres y art. 4 bis.3 y .4 (mínimos propios por ascendientes y discapacidad).
- `LeyEspanola/Territorial/MinimosIRPFMadrid.lean` (`a6-003`): Madrid arts. 2 ter y 2 quáter (mínimos propios por ascendientes y discapacidad).
- `LeyEspanola/Territorial/IRPFAndaluciaConceptos.lean` (`a1-001`): Andalucía art. 2 y DA 1.ª (concepto autonómico de vivienda habitual y base máxima de 9.040 €).
- `revision/luffy-flota.md`: este informe de entrega para fusión en `dev-machine`.

### Ficheros modificados

- `fuentes/FUENTES.md` (`a5-000`): incorporadas Cataluña (`BOE-A-2024-6951`) y Extremadura (`BOE-A-2018-8159`) con sus notas de redacción aplicable a 2025 y cabecera de tabla tributaria.
- `LeyEspanola/Territorial/IRPFAutonomico.lean` (`a6-001` + `a8-001`):
  - Ampliada `ParametrosIRPFAutonomico` con mínimos por ascendientes, discapacidad del contribuyente/familiar y gastos de asistencia familiar (`minimoPorAscendientesAutonomico`, `minimoPorDiscapacidadAutonomico`, `DatosFamiliaresAutonomicos`, límite del 10 % del art. 46.1.a Ley 22/2009) para Madrid, Galicia, Valencia, Andalucía y Cataluña.
  - Corregida `escalaAutonomicaValencia` a la redacción vigente en 2025 (DF 1.1 de la Ley 9/2022, 9,00 %–29,50 %) frente a la tabla de 2026.
- `LeyEspanola/Territorial/IRPFAutonomicoSurEspanaInsular.lean` (`a8-001`): actualizadas las cifras valencianas dependientes (32.662,95 € con 150.000 € + 1 descendiente; 292,95 € con 12.000 € + 1 descendiente) y la nota de simplificación de Canarias.
- `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` (`a5-001`): corregidos los límites de base de Extremadura en 2025 (28.000 € individual / 45.000 € conjunta), añadido `topePorUnidadFamiliar` (400 € en guardería) y corregida `Variante.cumple` (el límite individual solo rige en tributación individual).
- `LeyEspanola/Territorial.lean`: cableados los 7 nuevos módulos de la Tanda 1 (y los 3 de la Tanda 2).

## Tanda 2 (completada, auditada y en verde)

Build completo tras cablear los 3 nuevos módulos en `LeyEspanola/Territorial.lean` (verificado con `lake build`, cero atajos prohibidos y `desfase` limpio):

### Ficheros nuevos

- `LeyEspanola/Territorial/DeduccionesIRPFMurciaDonaciones.lean` (`a7-005`): Murcia art. 1.Dos (mecenazgo cultural 50 %, investigación biosanitaria 50 %, bienes del patrimonio cultural 15 %, minoración estatal solo en 1.Dos.1-2 e incompatibilidad con crédito fiscal del 1.Dos.4).
- `LeyEspanola/Territorial/DeduccionesIRPFCatalunaViviendaHabitual.lean` (`a5-004`): Cataluña art. 613-1 (tramo autonómico del régimen transitorio de vivienda habitual: 7,5 %, 9 % y 15 % para obras de adecuación con base máxima propia de 12.080 € según art. 68.1.4.º LIRPF a 31-12-2012).
- `LeyEspanola/Territorial/Alava/Tipos.lean` (`f4-002`): Álava NF 33/2013 arts. 73, 75.1, 76.1, 77.1 y 77.2 (escala general de 8 tramos, escala del ahorro de 5 tramos de 2025 con 6.625,00 € a 30.000 €, minoraciones de 1.583 € y 200 € y reducción conjunta de 4.800 €; añade `escalaContinua` porque `CuotaYEscalas.escalaCoherente` es vacua).

## Pendiente (de la reserva de entonces)

- Quedaban 1.143 tareas reservadas en `a1-a8`, `f1-f4`, `s3`, `s5` para las siguientes tandas; hoy están en el backlog maestro y se hacen en dev-machine.
- Sigue sin cablear `LeyEspanola/Territorial/IRPFAutonomicoNorte.lean` por el fallo preexistente documentado en `revision/luffy-build.md` (`minimoPorEdadEnAsturias`, línea 626).
