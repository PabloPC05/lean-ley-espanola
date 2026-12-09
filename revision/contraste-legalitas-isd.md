# Contraste con Legálitas IA — Impuesto sobre Sucesiones y Donaciones (Ley 29/1987, `BOE-A-1987-28141`)

Registro de la auditoría en solo lectura de `LeyEspanola/ISD/SucesionesYDonaciones.lean`, contrastada con la IA de Legálitas (casos prácticos concretos con importes, edades y fechas + réplica adversarial) y verificada contra el texto consolidado oficial del BOE (`fuentes/es/BOE-A-1987-28141.md`, última actualización 28/12/2022).

## Auditoría 01 — `SucesionesYDonaciones.lean` (Ley 29/1987 arts. 1–40 y DA 2ª)
- **Hilo Legálitas:** `9ad55e4f-b330-4e4e-b8ac-19add1ed6536` (3 rondas con casos concretos: hijo 25 años Grupo II 200k vivienda + 100k cuentas + 405k patrimonio preexistente, usufructo 20 años, donación 3a3m y 3a2m, DA 2ª + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** art. 9.3 valor de referencia ✓; art. 20.2.a/b/6 reducciones ✓; art. 21.2 16 tramos y cuotas ✓; art. 22.2 coeficientes y error de salto ✓; art. 23 bis 99 %/50 % ✓; art. 26 usufructo `89 − edad` ✓; DA 2ª no residentes sin distinguir UE/EEE ✓.
- **Defectos a corregir:**
  1. Sustantivo (línea 1299 — art. 20.2.c empresa familiar mortis causa): exigir `causahabienteCualificado`, `seConsolidaElPlenoDominio` y `permanencia` (10 años) en vez de devolver siempre el 95 %.
  2. Sustantivo (línea 1320 — art. 20.2.c vivienda habitual): comprobar `r.permanencia.Cumplida` (actualmente declarado y no usado).
  3. Sustantivo (líneas 2569, 2573 — art. 30): comparar fechas «de fecha a fecha» (3 años / 4 años exactos) para que 3 años y 2 meses NO se acumulen entre donaciones.
  4. Art. 15 (líneas 986–1001): exponer en `Criterios` (`ajuarSobreTodoElCaudalRelicto`) la base del 3 % sobre todo el caudal relicto frente a solo bienes susceptibles de ajuar.
