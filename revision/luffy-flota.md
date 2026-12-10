# Estado de la flota en `luffy` (MacBook Air M5)

Rama de trabajo: `luffy` (repo `~/Developer/lean-ley-espanola`).
Agentes ejecutados: Mistral Vibe (`vibe` 3.2.1) con modelo `deepseek-v4-1-flash-1017`, máximo 3 en paralelo (`4` núcleos de rendimiento `hw.perflevel0.physicalcpu` − 1), con cerrojo compartido `/usr/bin/lockf -k /tmp/lake.lock` (compatible con `compilar-en-luffy`).
Auditoría en dos fases: cada tarea terminada ha pasado por un segundo agente DeepSeek independiente que la ha contrastado contra el texto oficial de 2025 (API del BOE / `fuentes/es/`) y la ha corregido antes de pasar a commit.

## Reserva

- [RESERVADAS-luffy.md](cobertura/RESERVADAS-luffy.md): **1.157 tareas** reservadas (bloques `a1-a8`, `f1-f4`, `s3`, `s5` + `s5_reta_*`), sincronizada en `dev-machine`.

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
- `revision/cobertura/RESERVADAS-luffy.md`: lista de tareas reservadas por `luffy`.
- `revision/luffy-flota.md`: este informe de entrega para fusión en `dev-machine`.

### Ficheros modificados

- `fuentes/FUENTES.md` (`a5-000`): incorporadas Cataluña (`BOE-A-2024-6951`) y Extremadura (`BOE-A-2018-8159`) con sus notas de redacción aplicable a 2025 y cabecera de tabla tributaria.
- `LeyEspanola/Territorial/IRPFAutonomico.lean` (`a6-001` + `a8-001`):
  - Ampliada `ParametrosIRPFAutonomico` con mínimos por ascendientes, discapacidad del contribuyente/familiar y gastos de asistencia familiar (`minimoPorAscendientesAutonomico`, `minimoPorDiscapacidadAutonomico`, `DatosFamiliaresAutonomicos`, límite del 10 % del art. 46.1.a Ley 22/2009) para Madrid, Galicia, Valencia, Andalucía y Cataluña.
  - Corregida `escalaAutonomicaValencia` a la redacción vigente en 2025 (DF 1.1 de la Ley 9/2022, 9,00 %–29,50 %) frente a la tabla de 2026.
- `LeyEspanola/Territorial/IRPFAutonomicoSurEspanaInsular.lean` (`a8-001`): actualizadas las cifras valencianas dependientes (32.662,95 € con 150.000 € + 1 descendiente; 292,95 € con 12.000 € + 1 descendiente) y la nota de simplificación de Canarias.
- `LeyEspanola/Territorial/DeduccionesIRPFRestoCCAA.lean` (`a5-001`): corregidos los límites de base de Extremadura en 2025 (28.000 € individual / 45.000 € conjunta), añadido `topePorUnidadFamiliar` (400 € en guardería) y corregida `Variante.cumple` (el límite individual solo rige en tributación individual).
- `LeyEspanola/Territorial.lean`: cableados los 7 nuevos módulos de la Tanda 1.

## Tanda 2 (en curso en este momento)

- `a7-005` (`LeyEspanola/Territorial/DeduccionesIRPFMurciaDonaciones.lean`): en ejecución.
- `a5-004` (`LeyEspanola/Territorial/DeduccionesIRPFCatalunaViviendaHabitual.lean`): en ejecución.
- `f4-002` (`LeyEspanola/Territorial/Alava/Tipos.lean`): en ejecución.
