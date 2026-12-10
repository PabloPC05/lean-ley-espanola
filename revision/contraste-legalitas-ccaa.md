# Contraste con Legálitas IA — Financiación Autonómica y Cesión de Tributos (Ley 22/2009, LOFCA, Forales)

Registro de auditorías atómicas en solo lectura de `LeyEspanola/FinanciacionCCAA/*.lean`, contrastadas con la IA de Legálitas (casos prácticos concretos con importes, CCAA y fechas + réplica adversarial) y verificadas contra los textos consolidados oficiales del BOE.

## Auditoría 01 — `CesionTributos.lean` (Ley 22/2009 arts. 25–60)
- **Hilo Legálitas:** `6a42371d-30e8-4df7-baf1-bb186cd57104` (2 rondas con casos concretos: donación mixta piso Valencia + efectivo Madrid, ITP local Alicante/coche Madrid, OS 99 %, cambio residencia Cataluña→Madrid, IEDMT 15 % + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 28.1.1.º días/5 años/1 año ✓; 32.2 puntos conexión ISD ✓; 33.2 puntos conexión ITP/AJD ✓; 49.1 no cabe OS ✓; 51 IEDMT 15 % relativo ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 852–855, 886–889 — art. 28.4 ¶1): separar `noProduceEfecto` (regla general del ¶1, incluye ISD) de `sePresumeQueNoHuboCambio` (presunción del ¶2, solo IRPF/IP).
  2. Sustantivo (líneas 822, 838–841 — art. 28.4.c): sustituir `Bool` por ventana exacta de años (`anioA < anioVuelta ∧ anioVuelta ≤ anioA + 2`).
  3. Art. 28.4.a párr. 2º (líneas 831–833): añadir nota/simplificación de tributación conjunta.
  4. Art. 28.3 párr. 3º (líneas 910–946): modelar el plazo de la complementaria o declararlo en «No formalizado».
  5. Línea 1266: eliminar o reforzar teorema vacuo `causante_y_donatario_se_localizan_por_cinco_anios`.
  6. Líneas 1919–1923 (art. 46.1.c): añadir condición de no minoración efectiva de categorías de renta y exclusiones.
  7. Línea 2626 (art. 53): extender suplencia estatal a arts. 47–52 bis o declarar la parcialidad.


## Auditoría 03 — `ConciertoVasco.lean` (Ley 12/2002 del Concierto Económico con el País Vasco)
- **Hilo Legálitas:** `190b1c81-32d2-43e1-bbf2-3624b95c2815` (3 rondas con casos concretos: umbral 12 M€ Ley 3/2025, 11 M€ 60/40, 15 M€ 80/20, denominador del 75 % con extranjero, orden de reglas del IVA 27.Uno + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 12 M€ (Ley 3/2025) ✓; arts. 14–15 normativa y exacción IS ✓; art. 26–27 IVA normativa estatal y prevalencia regla Tercera ✓; art. 43 residencia 183 días ✓; arts. 48–60 cupo quinquenal con índice como parámetro ✓.
- **Defectos a corregir:**
  1. D1 (líneas 937, 954–957): doble magnitud `volumenEjercicioAnterior` vs `volumenDeOperaciones` y caso 0/0 en `realizaEnComunEl75`/`realizaEnVascoEl75` (exigir `0 < v`).
  2. D2 (líneas 1076–1080 — art. 15.Uno): documentar en `## Interpretaciones` la atribución residual al Estado para domiciliados en común ≤ 12 M€.
  3. D3 (líneas 2103–2119 — art. 40.Dos): diferenciar las tres ramas a)/b)/c) del art. 40.Dos y retirar/sustituir el teorema vacuo de l. 2119.
  4. D4 (líneas 2257–2272 — art. 43.Cuatro.b): añadir `domicilioSocialEnElPaisVasco` y devolver `Option Territorio` para distinguir no domiciliada de indeterminada (inmovilizado).


## Auditoría 02 — `LOFCA.lean` (Ley Orgánica 8/1980 de Financiación de las Comunidades Autónomas)
- **Hilo Legálitas:** `2c3be2d0-d35e-4b48-984f-8195b321c925` (4 rondas con casos concretos: impuesto sobre viviendas vacías art. 6.2/6.3, territorialidad art. 9.b, endeudamiento 10.000 M€ art. 14.2/14.3, órganos de revisión art. 20 + réplica adversarial de 5 objeciones)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** art. 6.2 identidad de hecho imponible ✓; art. 6.3 criterio compensación local confirmado ✓; art. 14.3 autorización por emisión de deuda ✓; art. 20 revisión `organoQueConoceLaReclamacion` ✓ (pero cabecera contradecía el código); art. 11 límites de cesión ✓.
- **Defectos a corregir:**
  1. D1 (líneas 1552–1560, 1576–1577, 1595–1600 — art. 14.2.b): añadir a `Criterios` o modelar la carga financiera agregada (toda la deuda viva vs por operación) con `anualidadesDeudaViva` y `Caso:`/`Fuente:`.
  2. D2 (líneas 1016–1021 — art. 9.b): corregir el docstring y el teorema sobre la cláusula «o cuyo adquirente no resida en el mismo» (subordinada a transmisión o ejercicio, o registrar bifurcación en `Criterios` / `Interpretación:`).
  3. D3 (líneas 62–63 — cabecera art. 20): corregir la cabecera para que coincida con `organoQueConoceLaReclamacion` (en tributos cedidos, la Comunidad si la ley del Estado lo establece y el Estado en otro caso, art. 20.2 y 20.3).
  4. D4 (línea 1210 vs 1231–1243 — art. 11.j hidrocarburos): declarar en `Simplificaciones` que `limiteDeCesion .hidrocarburos = 58` se refiere al tipo estatal general y que la cesión total del tipo especial y autonómico se comprueba con `limiteDeCesionDeHidrocarburos`.

## Auditoría CCAA 04 — `RegimenCanarias.lean` (Ley 20/1991 del IGIC y del AIEM, arts. 2–85; Ley 19/1994 del REF, arts. 26–47)
- **Hilo T3 auditoría:** `mcp:faa9d14a-b0ff-4950-8c86-e7c3847c5c12`
- **Hilo Legálitas:** `33f05cc2-ceba-460a-9b42-b31a876e3c1c` (2 rondas: cinco casos con importes —franquicia de viajeros y AIEM, base imponible del art. 22 y cigarrillos, RIC y ZEC, puntos de conexión y bonificación— + réplica adversarial con el texto literal; en la primera ronda la IA remitió todo al IVA de la Ley 37/1992 y cometió nueve errores, y la entrega de la segunda registró un 504 y el cerrojo del servicio, que desbloqueó un recordatorio breve)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 14.3.27.A franquicia de 430 € y 150 €, con los 15 y 17 años ✓; base imponible del art. 22 con las seis inclusiones y las cuatro exclusiones (10.000 + 300 + 200 + 150 − 100 − 400 − 500 = 9.650 €) ✓ (tras corrección); 16.Uno y 16.Dos lugar de las entregas ✓; 19.1.2.º nueve letras de la inversión del sujeto pasivo ✓; 27 tipos del IGIC por remisión a la Ley 4/2012 ✓; 36.1–36.2 y 37.1–37.2 prorrata con el 10 % relativo y redondeo al alza ✓; 40.1–40.3 y 41.3 regularización de 4 y 9 años, más de 10 puntos y divisores 5 y 10 ✓; 66–67 hecho imponible del AIEM en fase única ✓; 68 las cinco no sujeciones ✓; 70.1 agrios frescos exentos ✓ (tras corrección); 83.1–83.3 tipo de 6 € por 1.000 cigarrillos ✓; 26.1–26.3 bonificación del 50 % ✓; 27.2, 27.4 y 27.8 RIC del 90 %, 3 años, 5/10 años y 6 meses ✓; 27.4.B bis, 27.11 y 27.16 ✓; 31.2.d)–e) ZEC con 100.000/50.000 € y 5/3 empleos ✓; 43, 44.4, 44.6 y 44.7 ZEC al 4 %, 1.800.000 + 500.000 € y 30 % sobre la minoración ✓; 46 y 47 ZEC en ITP/AJD e IGIC ✓.
- **Defectos detectados:**
  1. Cita inexistente `[L20/1991 14.27]` en la cabecera (línea 41) y en 32 líneas más: el número 27.º vive en el apartado 3 del art. 14, luego es `14.3.27` (y `14.3.27.A` a `.D`).
  2. Línea 486: `def fasesDelIGIC : Nat := 2` es una cifra que el art. 2 no fija y que sostiene el teorema de la línea 490.
  3. Líneas 49 y 1328: «las seis inclusiones» cuando `Contraprestacion` tiene cinco campos; falta el art. 22.2.d) (percepciones retenidas por resolución).
  4. Líneas 1316–1336: sólo se excluyen el 22.3.a) y el 22.3.b); faltan el 22.3.c) (sumas pagadas por cuenta del cliente) y el 22.3.d) (gastos de traslado interinsular).
  5. Línea 872: `hortalizaFrescaExentaDelAIEM` omite «los agrios frescos» del art. 70.1 y no se declaran el 70.4 (anexo V) ni el 70.5 (celíacos).
  6. Línea 58: el art. 35 se anuncia como formalizado y ninguna declaración lo cita (los supuestos de aplicación de la prorrata).
  7. Línea 56: el art. 83.4, igual —sin declaración y sin entrada en «No formalizado».
  8. Línea 38: el art. 73 citado como formalizado y sin declaración (los 25 números del art. 14.3 que se trasladan al AIEM).
  9. Líneas 64 y 234: el art. 84 aparece a la vez como formalizado y como no formalizado.
  10. Art. 16.Tres (energía entregada a revendedor): sin formalizar y sin declarar.
  11. Art. 85.2 a 85.4: sólo se modela el 85.1; el 85.2 excluye la devolución de cuotas de importación del anexo II.
  12. Línea 45: «las diez letras del art. 19.1.2.º» cuando son nueve, como dice el propio código en la línea 1141.
  13. Líneas 1941 y 2150: `bonificacionEnElIRPF` y `deduccionEnElIRPF` no exigen la estimación directa que imponen los arts. 26.2 y 27.15.
  14. Líneas 2424–2441: falta el art. 46.c) de la Ley 19/1994, actos jurídicos documentados, con la excepción de letras de cambio y escrituras del art. 31.1 del TRITP.
- **Corrección:** hilo T3 `mcp:fbc54cfb-774e-4b4b-94c8-8256bd359536` — corrige los defectos 1 a 11: 32 sustituciones de `14.27` por `14.3.27`, `fasesDelIGIC : Option Nat := none` con `elIGICGravaEnTodasLasFases`, los tres campos que faltaban del art. 22 con el caso de 9.650 € verificado por `decide`, `procedeLaReglaDeProrrata` (art. 35), las listas de 25 y 15 números del art. 73, `ParteDelAnexo` para el 83.4, `seRepercuteElAIEMPeseALaExencion` para el 84, `entregaDeEnergiaLocalizadaEnCanarias` (16.Tres), `productoExentoDelAIEM` con agrios y celíacos (70), `esDevolubleLaCuotaDeImportacion` (85.2) y la ausencia de intereses (85.3). `lake env lean` → `EXIT=0`, sin diagnósticos. Quedan los defectos 12, 13 y 14. Nota: el corrector rectificó un dato del informe —sólo el art. 73.1 remite al número 3 del art. 14; el art. 70 no lo menciona—.

## Auditoría CCAA 05 — `ConvenioNavarra.lean` (Ley 28/1990 del Convenio Económico con Navarra, consolidado tras la Ley 4/2025)
- **Hilo T3 auditoría:** `mcp:1d8d600e-fe27-4af4-be50-ab401a9e475e`
- **Hilo Legálitas:** `f37d7d42-e881-40ba-b92a-c0ba8d734979` (4 rondas: la primera falló con «problema técnico al acceder a la información» y cero respuestas; la segunda confirmó los casos 1 a 3 y refutó con razón el lado del umbral; la tercera cubrió los casos 4 y 5 con las dos fórmulas del art. 65 y erró en el art. 66.2; la cuarta hizo rectificar las tres citas falsas de los arts. 64 y 66.2)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** umbral de 12.000.000 € en 19.1.a/b, 19.2, 19.3, 19.4, 33.1, 33.2, 33.4, 40.8 y 27 bis.1 ✓; lado del umbral («no hubiere excedido» en el 19.1.a frente a «hubiere excedido» en el 19.1.b y el 19.2: 12.000.000 exactos, exclusiva de Navarra) ✓; proporción al volumen de operaciones y no «cifra relativa de negocios», que es del Concierto vasco ✓; cierre a favor del Estado del domiciliado en común que sólo opera en Navarra sin exceder ✓; art. 55 aportación íntegra por índice y cargas no asumidas (10.000 M € × 1,60 % = 160 M €) ✓; art. 58 aportación líquida ✓; 59.1 quinquenio de cinco años ✓ (tras corrección); 63.1 cuatro plazos iguales en marzo, junio, septiembre y diciembre ✓; 65 las ocho figuras sujetas a ajuste ✓; 65.1 ajuste del IVA (`c (RR_AD + RR_RE) + (c − d) H`, 260 M €) ✓; 65.2.d ajuste del tabaco con término negativo (40 M €) ✓; 66.2 margen «acordado entre ambas Administraciones» ✓; coeficientes a, b, c y d como parámetros en puntos básicos, al estar publicados como imágenes ✓.
- **Defectos detectados:**
  1. D1 (línea 94): «el quinquenio 2020-2025» son seis años; el art. 59.1 fija tramos de cinco, luego con año base 2020 es 2020-2024.
  2. D2 (líneas 100–103, 177–211 y 4073–4084 — arts. 65.3 y 65.4): envases de plástico y gases fluorados tienen expresión de ajuste propia publicada como imagen (`8454_12997185_1.png`, `8454_12997187_1.png`) y se enumeran sin expresión asociada ni advertencia.
  3. D3 (líneas 468 y 474 — art. 5): «los cuatro deberes» y `el_art_5_enumera_cuatro_deberes` frente a tres apartados (el 5.3 impone dos), en contradicción además con la entrada del 5.2 en «No formalizado».
  4. D4 (líneas 2785–2786 — arts. 35 bis.2 y 36.2): un solo punto de conexión para envases y gases fluorados, frente a las tres reglas del 35 bis.2 y las cuatro del 36.2.
  5. D5 (líneas 3819–3821): `indiceDeImputacionDelQuinquenioVigente` se presenta como «el que consta en el acuerdo quinquenal vigente», dato no verificable en `fuentes/es/` y con vigencia que caduca.
  6. D6 (línea 1732 — art. 21.A.4.º y 5.º): el docstring funde los dos números y omite el segundo párrafo del 21.A.4.º (bienes que deben transportarse).
- **Corrección:** hilo T3 `mcp:9d0f2e74-ca82-4a51-a478-e80a3f2640db` — corrige los seis: quinquenio 2020-2024, entrada nueva en «No formalizado» para el 65.3 y 65.4 con sus imágenes y aviso en el bullet de coeficientes, `hechoQueLocaliza` con `Option` y los dos tipos por supuesto (`SupuestoDeExaccionDeEnvases` y `SupuestoDeExaccionDeGases`, con la salvedad del almacenista), docstring del art. 5 reescrito y teorema renombrado a `el_art_5_contiene_cuatro_obligaciones`, `indiceDeImputacionDelQuinquenio2020a2024` y el constructor del 21.A.4.º sin arrastrar el 5.º, con el segundo párrafo en «Simplificaciones». `lake env lean` termina con código 0 y sin diagnóstico (unos siete minutos). Pendiente: `scripts/comprobar.sh`, que no se pasó porque su cobertura está montada sobre el articulado de la CE y `--norma` no casa con el formato `[CEN …]`.
