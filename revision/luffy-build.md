# Primer build completo en luffy (2026-12-09)

> **Informe histórico.** `luffy` se descartó el 10-12-2026: todo el trabajo pendiente se hace en
> dev-machine.

Base: commit «espejo de dev-machine 2026-12-09 23:33» (rama `irpf`, `3a42c13`, más su trabajo sin
commitear). Lean 4.36.0, arm64, MacBook Air M5 (10 núcleos, 24 GB).

## Resultado

- `lake build` sobre el espejo tal cual: **verde** en 50 s (456 trabajos, 227 módulos).
- Pero 21 módulos no los importaba nadie desde `LeyEspanola.lean`, así que ese build no los
  compilaba. Se crearon entre las 20:51 y las 23:19, después del último cableado (19:02).

## Arreglo de cableado (commit aparte)

20 de los 21 compilan sin tocarlos y quedan importados:

- `LeyEspanola/IRPF.lean`: `ArrendamientoDetallado`, `FIFOValoresYCripto`,
  `HerenciasYTransmisionesComplejas`, `Liquidacion`, `LiquidacionAutonomo`.
- `LeyEspanola/Territorial.lean`: `DeduccionesIRPFAndaluciaYValencia`, `DeduccionesIRPFCataluna`,
  `DeduccionesIRPFGalicia`, `DeduccionesIRPFMadrid`, `DeduccionesIRPFRestoCCAA`,
  `IRPFAutonomicoSurEspanaInsular`, `ISDyIPAutonomicoResto`, `ITPAJDAutonomicoResto`.
- `LeyEspanola.lean`: `AEAT.CasillasModelo100`, `AEAT.CasillasModelo303Y130`,
  `AEAT.VerificacionBorradorRenta`, `API.ContratosJSON`, `Autonomos.CotizacionRETA`,
  `Autonomos.LibroFacturasYModelo303`, `Autonomos.Modelo130Trimestral`.

Con ellos: **verde** (496 trabajos).

Al fusionar desde dev-machine: si allí ya se han cableado, quedarse con su versión de esas líneas.

## Pendiente: `Territorial/IRPFAutonomicoNorte.lean` NO está cableado

Falla `theorem minimoPorEdadEnAsturias` (línea 626): `decide` demuestra que es falso.

No es un error de imports, es una discrepancia de regla, y no se ha tocado:

- `ParametrosIRPFAutonomico.minimoDelContribuyenteDeEdad` (`Territorial/IRPFAutonomico.lean:303`)
  usa `Minimos.Criterios.incrementoDesdeEdadCumplida`, por defecto `true`: el incremento entra a
  los **65** y a los 75.
- El teorema y su docstring afirman la lectura literal del art. 2 bis.2 asturiano («edad superior
  a»): entra a los **66** y a los 76, y dicen que esta parametrización no usa el criterio.
- La auditoría «IRPF Norte» (`revision/contraste-legalitas-flota2.md`) añadió esos casos límite
  cuando la función todavía comparaba con `65 < edad`.

Hay que decidir una de dos: que el teorema use `{ incrementoDesdeEdadCumplida := false }` (y se
ajuste el docstring), o que Asturias siga la misma lectura que el art. 57.2 LIRPF (y cambien las
cifras esperadas a 65 y 75).
