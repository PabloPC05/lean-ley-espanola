# Contraste con Legálitas IA — Impuesto sobre Sociedades (Ley 27/2014, `BOE-A-2014-12328`)

Registro de auditorías atómicas en solo lectura de los módulos `LeyEspanola/IS/*.lean`, contrastadas con la IA de Legálitas (casos prácticos concretos con importes, fechas y ejercicios + réplica adversarial) y verificadas contra el texto consolidado oficial del BOE (`fuentes/es/BOE-A-2014-12328.md`, última actualización 21/11/2026).

## Auditoría 01 — `ReduccionesYCompensacionBIN.lean` (arts. 23–28, DA 15ª y DT 36ª LIS)
- **Hilo Legálitas:** `7332fd73-8c1c-46e4-afc8-1c1ee445bb24` (3 rondas con casos concretos: SL 800k reserva capitalización Ley 7/2024; SA 35 M€ BINs DA 15ª + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 23.1 coeficiente 60 % × nexo ✓; 25.1 reforma Ley 7/2024 (20/23/26,5/30 %, tope 20 %/25 %, 3 años) ✓; 26.1 + DA 15ª (70/50/25 % y 1 M€ suelo mínimo) ✓; 27–28 ✓.
- **Defectos a corregir:**
  1. Grave (línea 1583): `compensacionSujetaAlLimite` evaluaba `laLimitacionNoSeAplica` antes que `circunstanciasDelApartado4.impidenLaCompensacion`; invertir el orden para que la prohibición autónoma del art. 26.4 prevalezca siempre (también en extinción y nueva creación).
  2. Líneas 374–379 (art. 23.1): `cumpleElOrigen` exigía I+D **y** IT sin declararlo; exponer en `Criterios` (con lectura disyuntiva por defecto o `Caso:`/`Fuente:` explícitos).
  3. Línea 1213: dar datos reales no nulos al `example` de pérdidas contables del art. 25.1.a) para demostrar que conserva el derecho (20.000 € de reducción).
  4. Menores: citar `[LIS 26.1 y LIS DA15]` en líneas 1388/1398 y precisar el truncamiento en línea 100.

## Auditoría 03 — `HechoImponibleYContribuyentes.lean` (arts. 1–9 LIS)
- **Hilo Legálitas:** `e966eeab-6bbe-4f04-b635-d9b828afd126` (4 rondas con casos concretos: filial 10 pisos con empleados en matriz, tesorería 600k de venta reciente, holding 5.2.d, sociedades civiles y art. 8.1 + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 5.1 empleado a jornada completa y grupo en `Criterios` ✓; 5.2 exclusión doble de transmisión reciente ✓; 7.1.a sociedades civiles con objeto mercantil ✓; 8.1 doble acreditación presunción ✓; 9 exenciones totales y parciales ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 825–829): `participacionDelDiezPorCiento` dejaba `afecto := false`, por lo que `computaEnElNumerador` la computaba como no afecta en el 5.2; añadir `afecto := true` y ejemplos 900k (10 % vs 4 %) + 200k tesorería.
  2. Líneas 708–731 / 944–945: añadir puente `arrendamientoAfecto` conectando `esActividadEconomicaEnElGrupo` (5.1) con la afección del 5.2.
  3. Menores: renombrar `fueraDeLosTerritoriosDelParrafo4_noHayPresuncion` → `Parrafo3` (línea 1480) y precisar docstring de `laLetraD_excluyeElValor` (líneas 849–850).

## Auditoría 05 — `RegimenesEspecialesEmpresas.lean` (arts. 42–54, 101–117 LIS)
- **Hilo Legálitas:** `10de30f7-c0f7-46e0-9ef1-b3d23b1f4b75` (3 rondas con 7 casos concretos: ERD 101.4, reserva nivelación 105, arrendamiento viviendas 40 %, capital-riesgo año 15, leasing 106.6, navieras 113–117 + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 48–49 40 % ✓; 50.1 año 15 en `Criterios` ✓; 101.4 prórroga 3 años ✓; 105.2 reversión 5 años ✓; 106.6 triple coeficiente ERD ✓; 114.1 escala progresiva ✓.
- **Defectos a corregir:**
  1. Docstring línea 2010 (art. 102.1): suprimir «inmovilizado intangible» (el 102.1 solo cubre inmovilizado material e inversiones inmobiliarias).
  2. Sustantivo (líneas 2307, 2317 — art. 105.1): exigir `esEntidadDeReducidaDimension && aplicaElTipoDelArt29_1` en `minoracionEfectiva` (una nueva creación al 15 % o patrimonial no puede aplicar reserva de nivelación).
  3. Sustantivo (línea 3352 — art. 113.2.c): exigir `registradoEnEspanaOEnUnEstadoMiembro` en `Buque.cumpleLosRequisitos` para buques de remolque/dragado.
  4. Sustantivo (líneas 1418, 1426 — art. 50.5): separar la exclusión de paraísos fiscales del 50.5 (que alcanza a todo el art. 50, incluidos dividendos 50.2) de las del 50.6 (solo 50.1).
  5. Formalizar o declarar en «No formalizado» los arts. 117.2, 117.3, 114.1 párr. 3º y 113.2.c párr. 2º, y ajustar la frontera de 3 meses del art. 117.1.c (línea 3742).

## Auditoría 02 — `ValoracionYExencionParticipaciones.lean` (arts. 17–22, DT 40ª LIS)
- **Hilo Legálitas:** `a06d0125-6da7-4958-b11b-9eaa31276bc1` (4 rondas con 4 casos concretos: holding 15 M€ 10 %/200k, filial 2023 al 100 %, socio 20 % local 300k, exit tax Portugal + réplica adversarial donde Legálitas rectificó 3 errores)
- **Veredicto:** `CORREGIR` (un único defecto acotado; todo el bloque arts. 17–22 y DT 40ª es fiel al BOE)
- **Contraste verificado:** 18.2 ≥25 % ✓; 18.3 250k y simplificado 45 M€ ✓; 18.6 socio profesional ✓; 19.1 5 quintas partes ✓; 21.1/21.10/21.11 exención 95 % y 100 % ✓; DT 40ª 2021–2025 ✓.
- **Defecto a corregir:**
  1. Líneas 3408, 3468, 3540 (art. 22.6): restringir `noConcurrenLasCircunstanciasDelApartado9DelArticulo21` a la letra c) (rentas de fuente extranjera con opción por deducción arts. 31/32), excluyendo las letras a) y b) del 21.9 que no se refieren a rentas obtenidas en el extranjero.

## Auditoría 06 — `GestionYRetenciones.lean` (arts. 118–132, DA 13ª LIS)
- **Hilo Legálitas:** `5a2ed306-4b12-47a2-bcba-1c624bc6f4c9` (9 rondas con 6 casos concretos: asociación 50k+1.8k/+300, cierre 31/12/2025, cuenta oculta 2018, 119, 130+DA13 + réplica adversarial donde Legálitas rectificó los 3 reparos)
- **Veredicto:** `CORREGIR` (sin errores de fondo; 4 ajustes locales de cobertura/estilo)
- **Contraste verificado:** 119.1.b ≥3 períodos consecutivos ✓; 121.5 prueba período prescrito ✓; 124.1 25 días tras 6 meses ✓; 124.3 75k/2k ✓; 127.1 6 meses ✓; 128.6 19/9,5/24/20 % ✓; 130 + DA 13ª 1,5 % ✓.
- **Defectos a corregir:**
  1. Líneas 147–148: añadir `[LIS DA13.4]`–`[LIS DA13.8]` en «No formalizado» con su motivo.
  2. Línea 2562: sustituir `elPlazoDeIngresoEsElDeLaAutoliquidacion : Bool := true` por `plazoDeIngresoDeLaPrestacion := plazoDeDeclaracion` con teorema de igualdad real.
  3. Líneas 79–83: documentar como `Simplificación:` que el cómputo de 25 días naturales no traslada días inhábiles.
  4. Línea 1815: derivar `.arrendamientoEnCeutaOMelilla` como `porcentajeDeRetencion .general / 2` (o sobre el tipo general modificado).

## Auditoría 07 — `TiposCuotaYDeducciones.lean` (arts. 29–41, DT 44ª, DA 14ª LIS)
- **Hilo Legálitas:** `42d51617-a977-4f1a-baf9-2ceb1deb18ac` (6 rondas con casos concretos: microempresa 2025/2027, límite I+D 39.1, tributación mínima 30 bis, Ceuta 60 %, pagos fraccionados DA 14ª + 2 réplicas adversariales)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 29.1 + DT 44ª 2025/2026 ✓; 30 bis.2.a/b ✓; 33.1 60 % (RDL 22/2026) ✓; 35/39.1/39.2 ✓; DA 14ª.1.a 23 % ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 1171, 1197–1198 — art. 30 bis.1): añadir `reservaPorInversiones : Centimos := 0` (RIC Ley 19/1994) y restarla en `baseDeLaCuotaLiquidaMinima`.
  2. Sustantivo (líneas 3015, 3092, 3114, 3149 — DA 14ª.1.b): usar `porcentajeDel40_3ConMinimo` (19/20 → 24 % para tipo 25 %) en `importeDel40_3` cuando `sujetoAlPagoFraccionadoMinimo` es verdadero.
  3. Sustantivo (líneas 2886, 2909 — art. 39.7): corregir condición invertida `!estaVinculadoConElProductor && !laAplicaElProductor`.
  4. Líneas 278, 671–678 (art. 29.1 + DT 44ª): hacer que la escala transitoria de microempresas prevalezca siempre en 2025 y 2026, acotando la bifurcación de `Criterios` a los años sin escala transitoria propia (2027–2028).
  5. Art. 40.3 párrs. 3º–5º: formalizar la opción/renuncia en febrero o declararla en «No formalizado».

## Auditoría 04 — `BaseImponibleYGastos.lean` (arts. 10–16 LIS)
- **Hilo Legálitas:** `d6fe6955-b5f4-437a-9353-484666622020` (3 rondas con casos cifrados: art. 16 BO 5 M€ / GFN 2,2 M€, art. 15.e 2 M€ / 30k atenciones / 10k cestas, art. 12.3.e, art. 13.1, art. 11.3 + réplica adversarial)
- **Veredicto:** `CORREGIR` (sin errores de cálculo ni umbrales; 6 mejoras de precisión/modelado)
- **Contraste verificado:** 11.3 desfase ✓; 12.1.a 33 filas tabla ✓; 12.2 veinteava parte ✓; 12.3.e 300/25.000 € ✓; 15.e 1 % atenciones y cestas íntegras ✓; 16.1 30 % EBITDA y 1 M€ suelo ✓.
- **Defectos a corregir:**
  1. Línea 1662 (art. 13.1.a): exponer en `Criterios` la frontera exacta de los 6 meses (`seisMesesSeCumplenElDiaDelAniversario`).
  2. Líneas 2300–2320, 2354 (art. 15.k/m/n): sacar `.k`, `.m`, `.n` de `noDeduciblePorSuLetra` incondicional y aplicar las condiciones legales de cada letra.
  3. Líneas 2499–2501 (art. 15.i): reformular `el_grupo_no_amplia_la_deduccion` para usar una hipótesis real.
  4. Líneas 3000–3012 (art. 16.1 párr. 3º): añadir la exclusión de dividendos de participaciones adquiridas con deudas cuyos gastos no sean deducibles por art. 15.h.
  5. Líneas 3136–3140 (art. 16.2): ajustar redacción del docstring («gastos financieros netos del período impositivo»).
  6. Líneas 525–546 (art. 11.3.2º): añadir guarda `contabilizadoDeNuevoAlDevengo` (o simplificación documentada).

## Auditoría 08 — `ConsolidacionYReestructuracion.lean` (arts. 55–100, DA 19ª LIS)
- **Hilo Legálitas:** `a545e0ab-080c-48aa-94fa-5a933d1c797d` (3 rondas con casos concretos: DA 19ª +1M/−600k en 2025, canje FEAC 89.2, 58.2 75 %/70 %, 67.e, 76.1, 87.1.b, minería/hidrocarburos, TFI + réplica adversarial)
- **Veredicto:** `CORREGIR` (sin errores de cifras ni umbrales; 6 ajustes de cobertura y conexión)
- **Contraste verificado:** 58.2 75 %/70 % y mayoría votos ✓; 67.e 70 % ✓; DA 19ª 50 % 2023–2025 y 10 anualidades ✓; 76.1 ≤10 % ✓; 87.1.b ≥5 % ✓; 89.2 eliminación exclusiva ventaja ✓; 91/95 minería/hidrocarburos ✓; 100 TFI 50 %/75 %/15 % ✓.
- **Defectos a corregir:**
  1. Líneas 20–21, 721 (art. 58.2.f): añadir requisito de la letra f) para EP de no residentes (o declararlo).
  2. Líneas 3584–3645 (art. 81.3): formalizar pérdida de residencia del socio con salvedad de EP (o declarar en «No formalizado»).
  3. Líneas 3962–4030 (arts. 86.2–86.3): formalizar menciones de socios personas jurídicas y mantenimiento en inventario (o declarar).
  4. Líneas 1439, 1480, 1765 (DA 19.1 → art. 63): conectar `baseIndividualIntegrable` con `baseImponibleIndividualDelArt63`.
  5. Líneas 106 y 288: corregir dos citas tipográficas (`[LIS 100.1.a)]`, `[LIS 87.1.c).1.º]`).
  6. Línea 1714: sustituir la tautología `entidadExcluidaDelGrupo || !entidadExcluidaDelGrupo` por regla con contenido real sobre la anualidad.
