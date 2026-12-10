# Contraste con Legálitas IA — Ley del IVA (Ley 37/1992, `BOE-A-1992-28740`)

Registro de auditorías atómicas en solo lectura de los módulos `LeyEspanola/IVA/*.lean`, contrastadas con la IA de Legálitas (casos prácticos concretos con importes, fechas y plazos + réplica adversarial) y verificadas contra el texto consolidado oficial del BOE (`fuentes/es/BOE-A-1992-28740.md`, última actualización 25/11/2026).

## Auditoría 08 — `VentanillaUnicaYFranquicia.lean` (Caps. XI–XII LIVA)
- **Hilo Legálitas:** `f28c8267-0e6b-440e-b0b0-f2b7a584ddd0` (2 rondas con casos concretos OSS/IOSS + réplica adversarial; Cap. XII RDL 43/2026 verificado directo contra el BOE)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** tres regímenes y periodicidad ✓; registro 10 años ✓; IOSS 150,00 € dentro / 150,01 € fuera y exclusión IIEE ✓; devengo al pago y exención 66.4.º ✓; Cap. XII 85.000 € y tres pagos a cuenta ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 1201, 1210, 1229, 1234): art. 163 unvicies.Dos.b) `laOpcionVincula` permitía que la revocación liberase antes de los 3 años naturales mínimos; corregir para mantener la vinculación durante `anioOpcion..anioOpcion+2` incluso con revocación, y liberar a partir de `anioOpcion+3`.
  2. Cita faltante `[LIVA 163 septvicies.Dos]` (presentación exclusiva en España en importación).
  3. Cita faltante `[LIVA 163 tervicies.Tres]` (deducción en declaraciones ordinarias en régimen de la Unión).
  4. Art. 163 septiesdecies.Tres.a) (línea 695): inactividad del intermediario por empresario representado (no «ningún»), o exponer en `Criterios`.
  5. Art. 163 unvicies.Tres.c) (línea 1257): distinguir expedición iniciada en varios Estados miembros frente a solo otro Estado miembro.
  6. Teoremas definicionales (líneas 1648, 2133): enlazar con `laOpcionVincula` / `quedaExcluidoPorVolumen` o suprimir.

## Auditoría 07 — `RegimenesEspecialesOtros.lean` (arts. 135–147, 163 quinquies–163 nonies LIVA)
- **Hilo Legálitas:** `ce8fc17d-9f9a-4b40-bc0f-bf86f051525d` (2 rondas con casos concretos REBU 10k→12.420 €, agencias 1.210 €/1.000 €, moneda oro 1878 + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** REBU margen 2.000 € + 420 € y no deducción ✓; oro 995/900/>1800/≤180 % ✓; agencias base 173,55 € ✓; grupo entidades >50 % y 3 años ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 1678–1681, 1706–1714): art. 140 bis.Dos aplicaba la preferencia del 140 bis incluso cuando `exentaPorEl140BisUno = false`; condicionar la preferencia a `o.exentaPorEl140BisUno` y actualizar teoremas.
  2. Umbral (líneas 3443–3445, 3453–3456): art. 163 nonies.Cuatro.2.ª («no hubiesen transcurrido cuatro años») debe usar `aniosTranscurridos < 4` (no `≤ 4`).
  3. Documental (líneas 2400, 2413–2418, 2452–2458): aclarar en el docstring del art. 145.Uno que el campo recibe el precio total con IVA incluido (art. 142) y la minoración produce la magnitud excluido el IVA.
  4. Interpretación (líneas 2300–2307): art. 143 párr. 2º prorrata de exención en viajes mixtos — añadir nota `Interpretación:` con `Caso:`/`Fuente:` y proteger división por cero.

## Auditoría 03 — `ExencionesExteriores.lean` (arts. 21–67 LIVA)
- **Hilo Legálitas:** `08728b8d-1722-4a34-9bdc-d34fdf0d6efc` (2 rondas con casos concretos: venta 40.000 € a Múnich sin modelo 349, tax free 75 €, paquete 60 € EE. UU.)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 21.2.º.A tax free sin importe mínimo ✓; 25.Uno entrega intracomunitaria ✓; 26.Tres 4 requisitos triangular ✓; 34 suprimido ✓; 35 viajeros hasta el límite (430/300 €) ✓; 36 pequeños envíos 45 € exclusión total ✓.
- **Defectos a corregir:**
  1. Docstring línea 2848: «Veinticinco cigarros puros» (no cincuenta).
  2. Docstring línea 2901: «ocho litros de cerveza» (no dos).
  3. Teorema vacuo líneas 2906–2909: `el_valor_del_tabaco_y_del_alcohol_no_se_computa` — añadir `valorDeTabacoYAlcohol` en `ImportacionDeViajero`, restarlo en `valorComputable` y probar invarianza real de `importeExentoDelViajero`.
  4. Líneas 2950–2957: añadir extractos/esencias de café (≤ 200 g) y de té (≤ 40 g) del art. 36.Tres.d–e.
  5. Líneas 2954–2964: exponer en `Criterios` o «Interpretación:» la lectura acumulativa vs. disyuntiva («o») del art. 36.Tres.a–b.
  6. Líneas 1711, 1815: añadir nota «Interpretación:» (y/o `Criterios`) en art. 25.Uno sobre la subsanación/prueba material del modelo 349 (STJUE C-587/10).

## Auditoría 01 — `DeduccionesYProrrata.lean` (arts. 92–119 bis LIVA)
- **Hilo Legálitas:** `88e0bc63-c3cc-4fe7-a133-21f9fca90df0` (4 rondas, 8 casos concretos + réplica adversarial donde Legálitas rectificó 4/5 puntos)
- **Veredicto:** `CORREGIR` (menor; todas las cifras, umbrales y condiciones del BOE son fieles)
- **Contraste verificado:** 95.Tres 50 %/100 % y restricción mixtos ✓; 99.Tres 4 años ✓; 101 CNAE + >50 pp ✓; 103.Dos.2.º ≥10 % ✓; 104.Dos redondeo al alza ✓; 107–110 4/9 años y >10 pp ✓; 119/119 bis ✓.
- **Defectos a corregir:**
  1. Línea 703 (art. 95.Tres): comprobar `a.esBienDeInversion` también en la rama `match a.vehiculo` (si no es bien de inversión, exige afectación exclusiva → 0).
  2. Línea 63 / 87–135: añadir la segunda regla del art. 107.Cuatro en «No formalizado» (o formalizar el arrastre por años transcurridos).
  3. Línea 882: añadir constructor `.otra` que devuelva `false` en `PiedraPreciosa` (o eliminar `esPiedraPreciosaDel96` constante).
  4. Línea 2985: renombrar `el_del_116_no_espera_a_diciembre` a `el_del_116_no_usa_la_devolucion_general`.

## Auditoría 10 — `LugarYDevengo.lean` (arts. 68–77 LIVA)
- **Hilo Legálitas:** `7594a311-608c-4369-8fcd-7bfa22e00473` (3 rondas con casos concretos: asesoría 20k € a Delaware, anticipo 15k € entrega intracomunitaria a Francia, velero 400 días a Miami usado en Baleares + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 70.Dos uso efectivo tras Ley 31/2022 (solo 69.Dos B2C + arrendamiento medios transporte B2B/B2C) ✓; 73 umbral estricto 10.000 € ✓; 75.Dos exclusión anticipos art. 25 y AIB ✓.
- **Defectos a corregir:**
  1. Alta (líneas 1035, 1038, 1042): `lugarEntrega` devolvía `enElTAI = true` al caer en `else en e.llegadaExpedicion` cuando art. 68.Tres.a) (o instalación sin inmovilización o gas/electricidad) daba `false`; devolver `fueraDelTerritorio` o el territorio de origen real e integrar también `art68CuatroExcluyeDelTAI`.
  2. Media (líneas 2547, 2666): `devengoPorPagoAnticipado` no excluía `.importacion` ni `.operacionAsimiladaAImportacion` (regidas por art. 77 Cap. III); excluirlas y restringir `devengo_pagoAnticipado`.
  3. Baja (línea 2574): evaluar art. 75.Tres (`.entregaDelArt8bis`, «No obstante lo dispuesto en los apartados anteriores») ANTES de `devengoPorPagoAnticipado`.
  4. Media (líneas 2767–2772): art. 76 devengo AIB — exponer en `Criterios` la lectura 75.Uno.8.º (día 15 del mes siguiente / fecha factura) vs. puesta a disposición, con `Caso:` y `Fuente:`.

## Auditoría 09 — `GestionYObligaciones.lean` (arts. 164–171 LIVA)
- **Hilo Legálitas:** `791cab08-120f-4d3d-95c3-209bf84fe994` (3 rondas con casos concretos: nave 2025 conservación hasta 2037/2038, ISP no consignada 10 % = 693 €, 3 adquisiciones × 30 € = 90 € + réplica adversarial)
- **Veredicto:** `CORREGIR` (menor; sin errores de Derecho en arts. 164–171)
- **Contraste verificado:** 164.Uno.7 representante ✓; 165.Uno conservación regularización + 4 años ✓; 166 quater CESOP >25 pagos y 3 años ✓; 167 bis 150 € ✓; 170–171 8 infracciones y 7 normas con mínimos/máximos ✓.
- **Defectos a corregir:**
  1. Línea 206 / 2035: conectar `Criterios.reduccionDelArt188SeAplicaALasSancionesDelIva` en `admiteReduccionDelArt188Uno` (con caso `false` y teoremas actualizados).
  2. Líneas 568, 589–593: añadir `lugarDeConservacion : Nat := 0` a `ConservacionElectronica` y reformular `elLugarDeConservacionEsIrrelevante` para probar invarianza real sobre ese campo.

## Auditoría 06 — `BaseSujetosYTipos.lean` (arts. 78–91 LIVA)
- **Hilo Legálitas:** `70dbab8e-afa2-464f-b1cc-e9181e39e271` (4 rondas con 4 casos concretos + réplica adversarial de 6 puntos donde Legálitas rectificó los 6)
- **Veredicto:** `CORREGIR` (menor; cifras, umbrales, 40 % materiales, 50 € B2C, 6 meses, 2 meses concurso y 10.000 € reventa todos fieles)
- **Contraste verificado:** 80.Tres 2 meses ✓; 80.Cuatro 6 meses / 50 € estricto / burofax ✓; 84.Uno.2.g 10.000 € estricto ✓; 91.Uno.2.10.c 40,00 % inclusivo ✓; aceite de oliva 4 % ✓.
- **Defectos a corregir:**
  1. Línea 1877 (art. 84.Uno.2.º.f): añadir exigencia de objeto (urbanización/construcción/rehabilitación o cesión de personal) en `hayInversionPorEjecucionDeObra`.
  2. Líneas 1334–1340 (art. 80.Cinco reglas 4ª y 5ª): formalizar (o declarar en «No formalizado») la proporción de IVA en pagos parciales (4ª) y el crédito a favor de Hacienda / deuda del destinatario sin deducción total (5ª).
  3. Líneas 1739–1741 (art. 84.Uno.2.º.g primer guion): añadir predicado `hayInversionPorMetalesPreciosos` (plata, platino, paladio salvo REBU).

## Auditoría 02 — `ExencionesInteriores.lean` (art. 20 LIVA)
- **Hilo Legálitas:** `84de0c46-3a6f-45ab-84de-f0fcd366994a` (3 rondas con 4 casos concretos: rehabilitación 400k/300k/80k/45k, oficina 250k a clínica prorrata 15 %, APA baloncesto, 28/20 noches + 2 réplicas adversariales)
- **Veredicto:** `CORREGIR` (2 defectos acotados; todas las demás operaciones del art. 20 son fieles)
- **Contraste verificado:** 20.Uno.22.B rehabilitación >50 % y >25 % sin suelo ✓; 23.e´ 30 noches RDL 26/2026 ✓; 20.Dos renuncia con deducción parcial ✓; sanitarias/educación/financieras ✓; leasing 10 años ✓.
- **Defectos a corregir:**
  1. Líneas 1072–1078 (art. 20.Uno.9.º.a APA): corregir la cita literal («en ningún caso, se entenderán comprendidos en esta letra»), exponer la lectura en `Criterios` (`deporteDeApaQuedaFueraDeLaExencion`) y condicionar el teorema.
  2. Líneas 2944, 2948, 2989–2990 (art. 20.Dos → 84.Uno.2.º.e): hacer depender `quedaSujetaYNoExenta` y `hayInversionDelSujetoPasivo` de `renunciaValida d cumpleLosRequisitosReglamentarios` (no solo `d.procede`) y reformular `renunciaEInversionDelSujetoPasivo`.

## Auditoría 05 — `RecargoEquivalenciaYCaja.lean` (arts. 148–163, 163 decies–163 sexiesdecies LIVA)
- **Hilo Legálitas:** `6fac2873-3bd8-40eb-82a2-2d20969ba736` (9 rondas con 4 casos concretos: ultramarinos 80,00 %, AIB italiana 15.000 €, tipos art. 161, RECC 10.000 € + réplica adversarial)
- **Veredicto:** `MANTENER`
- **Contraste verificado:** 149.Uno.2.º >80 % estricto ✓; 154.Uno/Dos/Tres AIB, no deducción y repercusión sin recargo ✓; 161 cuatro tipos 5,2/1,4/0,5/1,75 % ✓; 163 decies ≤2.000.000 € y umbral efectivo reglamentario ✓; 163 terdecies 31/12 año siguiente ✓; 163 quinquiesdecies y 163 sexiesdecies concurso ✓.
- **Defectos:** Ninguno bloqueante (4 notas menores de documentación).

## Auditoría 04 — `RegimenSimplificadoYAgricultura.lean` (arts. 120–134 bis, DT 13ª LIVA)
- **Hilo Legálitas:** `ad6232b8-6a23-41cd-9488-c03798576321` y `3d44920c-fbca-4d13-944e-6ac357f9b378` (casos concretos: transportista 190k/180k + venta camión 25k, ganadero REAGP 40k a matadero + réplicas adversariales)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** DT 13ª 2016–2027 (250.000 €) ✓; 123.Uno.A.e 1 % difícil justificación ✓; 123.Uno.B.3.º/C activos fijos ✓; 130.Cinco 12 %/10,5 % ✓; 134.Tres recibo emitido por comprador ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 1800–1810, 1858): art. 130.Tres.1.º exigir `adquirenteEsEmpresarioOProfesional` en entregas de productos naturales (no hay compensación en venta a consumidor final).
  2. Líneas 1075, 1109: cambiar `volumenDeOperacionesMaximo : Centimos := 0` a `Option Centimos` (o sin default).
  3. Líneas 1305–1310, 1585–1589: sustituir o eliminar las constantes `if False`/`if True` (`laParteNoAfectadaQuedaDentro`, `privacionDeLaDeduccion`).
  4. Línea 1199: eliminar conjuncto irrelevante en `laVueltaNoAlcanzaALaSociedadMercantil`.
  5. Líneas 1238–1241: exponer `losServiciosAccesoriosBastan` en `Criterios` o como `Interpretación:`.
