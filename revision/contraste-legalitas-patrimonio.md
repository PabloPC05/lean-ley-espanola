# Contraste con Legálitas IA — Patrimonio y Grandes Fortunas (Ley 19/1991 y Ley 38/2022 art. 3)

Registro de auditorías atómicas en solo lectura de `LeyEspanola/Patrimonio/*.lean`, contrastadas con la IA de Legálitas (casos prácticos concretos con importes y fechas + réplica adversarial) y verificadas contra los textos consolidados oficiales del BOE (`fuentes/es/BOE-A-1991-14392.md` y `fuentes/es/BOE-A-2022-22684.md`).

## Auditoría 01 — `GrandesFortunas.lean` (art. 3 Ley 38/2022 + RDL 8/2023)
- **Hilo Legálitas:** `65a673e8-aee4-4867-ac93-f1505eb8a43f` (2 rondas con casos concretos: Madrid 4,7 M€, no residente alemán 4,7 M€ y 3,5 M€, límite 60 % / suelo 20 %, Ceuta + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** mínimo exento 700.000 € también para no residentes (RDL 8/2023) ✓; umbral 3.000.000 € ✓; tarifa 0/1,7/2,1/3,5 % ✓; límite 60 % / reducción máx. 80 % / suelo 20 % ✓; deducción cuota IP satisfecha ✓; bonificación Ceuta/Melilla 75 % ✓; obligación de declarar solo si resulta cuota a ingresar ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 1097–1101): art. 3.Catorce remite al art. 33.Uno párr. 2º LIP, que excluye de la bonificación de Ceuta y Melilla a los no residentes salvo valores de sociedades domiciliadas con objeto social allí o establecimientos permanentes; añadir `alcanzaLaBonificacion` y ejemplo negativo (no residente con inmueble en Ceuta → 0).
  2. Documental (líneas 15–20): actualizar la referencia del encabezado a `fuentes/es/BOE-A-2022-22684.md` (ya incorporado al repo).


## Auditoría 02 — `ImpuestoPatrimonio.lean` (Ley 19/1991 completa)
- **Hilo Legálitas:** `a6e9fc73-0802-499b-85df-25fee01e8364` (6 rondas con 10 casos concretos con importes + 5 réplicas adversariales; la IA rectificó en art. 4.Ocho.Dos.a y art. 12)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 4.Nueve 300.000 € por cónyuge ✓; 4.Ocho.Dos.a/b/c (90 días, >50 %, 5 %/20 %, >50 %) ✓; 5.Uno.b 50 % inmuebles no residentes ✓; 10.Uno inmuebles ✓; 12 depósitos y préstamo 4T ✓; 16.Uno no cotizadas 20 % ✓; 28 mínimo 700.000 € ✓; 30 tarifa 8 tramos ✓; 31 escudo 60 %/80 % ✓; 33 Ceuta/Melilla 75 % ✓; 37 obligación declarar >2.000.000 € ✓.
- **Defectos a corregir:**
  1. 4.1 (l. 2697): errata en docstring `732,86 €` → `732,87 €`.
  2. 4.2 (l. 1115): cita duplicada `[LIP 4.Ocho.Dos] y [LIP 4.Ocho.Dos]` → dejar una sola.
  3. 4.3 (l. 856–869 — art. 4.Ocho.Uno): declarar en `Simplificaciones` (con `Caso:` y `Fuente:`) que la exclusión de remuneraciones de dirección del cálculo de «principal fuente de renta» entra ya evaluada en el parámetro `principalFuenteDeRenta`.
  4. 4.4 (l. 907, 1164, 3062, 3246): reformular o eliminar los cuatro teoremas sin contenido (`bienesComunes_mismosRequisitos`, `bastaUnoDelGrupoParaTodos`, `ganancialesRespondenSinMirarAlConyuge`, `ordenCompetente_siempreContencioso`).
