# Contraste con Legálitas IA — Haciendas Locales (TRLRHL, RDLeg 2/2004, `BOE-A-2004-4214`)

Registro de auditorías atómicas en solo lectura de `LeyEspanola/HaciendasLocales/*.lean`, contrastadas con la IA de Legálitas (casos prácticos concretos con importes y valores catastrales + réplica adversarial) y verificadas contra el texto consolidado oficial del BOE (`fuentes/es/BOE-A-2004-4214.md`, última actualización 07/10/2026).

## Auditoría 01 — `TributosLocales.lean` (TRLRHL arts. 59–110: IBI, IAE, IVTM, ICIO, IIVTNU)
- **Hilo Legálitas:** `a6dd938a-d0c0-487f-ab44-84bcf60d7c36` (3 rondas con 4 casos concretos: plusvalía 200k→195k y 200k→210k real vs objetivo, autónomo IAE 1,8 M€, ICIO 60k + réplica adversarial)
- **Veredicto:** `CORREGIR` (2 defectos acotados + 6 entradas de cobertura; todo el núcleo de los cinco impuestos locales es fiel al BOE)
- **Contraste verificado:** 61.1 prelación IBI ✓; 72 tipos y recargos RDL 29/2026 ✓; 82.1.c persona física exenta IAE ✓; 95–96 IVTM ✓; 102 ICIO 4 % ✓; 104.5/107.4/107.5/108.1 IIVTNU ✓.
- **Defectos a corregir:**
  1. Sustantivo (línea 1898 — art. 82.2 IAE): mover `.mutualidadDePrevisionSocial` a `=> false` en `ObligadoADeclaracionDeAlta` (incluida en letra d del 82.1).
  2. Cita (línea 2552): corregir `[TRLRHL 96.3]` → `[TRLRHL 95.6.c)]` en `EsVehiculoHistorico`.
  3. Cobertura: añadir 63.2, 64.1, 89.3, 95.2, 95.3 y 95.5 en «No formalizado» con su motivo.

## Auditoría HHLL 02 — `TasasYContribuciones.lean` (TRLRHL arts. 1–58: tasas, contribuciones especiales, precios públicos y gestión local)
- **Hilo T3 auditoría:** `thread:delegated-task:command%3Amcp%3Aec709dbe-6336-4cd6-aa83-a2542f82b419%3Adelegate-task%3Ahhll-audit-02-tasas-contribuciones`
- **Hilo Legálitas:** `61a23789-c3eb-45ed-a889-c6e67ab58275` (2 rondas: seis casos con importes y fechas —IBI de 1.240 € con reposición, ordenanza de tasa de residuos, tasa de telefonía con 4,8 M € de facturación y tope de coste, contribución de 500.000 € con subvención y desviación, precios públicos de piscina y endeudamiento de 9 M €— + réplica adversarial con el texto literal, que le hizo rectificar tres respuestas: los 200.000 habitantes exactos, el suelo de coste del organismo autónomo y el órgano económico-administrativo del art. 137.2 LRBRL)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 1.1 bases con la excepción de los apartados 2 y 3 del art. 186 ✓; 14.2 vía única, desestimación presunta y prohibición de un segundo recurso ✓; 14.2.c plazo de un mes desde el día siguiente ✓; 14.2.a) y órgano del art. 137.2 LRBRL ✓; 17.1–17.4 ordenanzas, con la publicación íntegra como condición de vigor ✓; 17.2 y 17.5 umbrales de 10.000 y 20.000 ✓; 24.1.c) 1,5 % «en todo caso y sin excepción alguna» (53.204,13 €) ✓; 24.2 tope del coste ✓; 31.1 y 31.5 base máxima del 90 % del coste soportado (500.000 → 400.000 → 360.000 €) ✓; 31.3 coste real prevaleciente (414.000 €) ✓; 31.6 compensación primero al que subvenciona y exceso a prorrata ✓; 32.1.b) 5 % de primas con traslado a ejercicios sucesivos ✓; 37 mayoría absoluta y dos tercios de cuotas ✓; 44.1–44.2 suelo de coste con dotación presupuestaria ✓; 47.2 precios que no cubren su coste ✓; 51 y 52.2 30 %, 10 % y 15 % del presidente ✓; 53.1, 53.2 y 53.4 con «más de 200.000» sin incluir los 200.000 ✓; 55 central de riesgos ✓.
- **Defectos detectados:**
  1. Sustantivo (líneas 736–741 — art. 8.2.d): `esExigible .prepararPlanesConjuntos => true` sobre un «**Podrán** elaborar y preparar planes de inspección conjunta»: facultad, no deber.
  2. Sustantivo (líneas 2134–2143 — art. 21.2): `estaExento` omite la condición «que **exploten directamente**», de modo que una Administración que se beneficia de un servicio explotado por un tercero queda exenta.
  3. Sustantivo (líneas 3686–3701 — art. 49.8): `admiteAvalPorEncimaDeLaFinanciacionDirecta` devuelve `true` justo en el caso que el precepto prohíbe, y `el_aval_no_supera_la_financiacion_directa` afirma, leído por su nombre, lo contrario de lo que prueba.
  4. Sustantivo (líneas 1565–1590 — art. 16.1): `esValido` exige `contieneLaNuevaRedaccion` también en la aprobación inicial, cuando el texto la impone sólo a los acuerdos de modificación.
  5. Sustantivo (líneas 3271–3280 — art. 38.2): `admiteRecargo false false = true` admite recargar sin ley autonómica que lo prevea.
  6. Sustantivo (líneas 3650–3653 — art. 49.4): `instrumentoAdmisibleEnLosCasosExcepcionales : Bool := true` reduce a bandera una regla comprobable (sólo préstamos o créditos con entidades financieras, no emisión de deuda).
  7. Contenido (línea 3156 — art. 35.1): `gestionaLaEntidadQueEjecuta : Bool := true` no distingue la entidad «que tome a su cargo la realización».
  8. Cobertura (líneas 2228–2245 — art. 24.1.a, párrafo 2): falta el valor de referencia del aparcamiento en ZBE añadido por la Ley 9/2025, y no se declara aunque el 20.3.v) sí esté recogido.
  9. Interpretación (líneas 1015–1041 y 30–33 — art. 14.2): no se modela si la reposición es preceptiva para acudir al contencioso, que es la pregunta práctica del caso; la IA sostiene lo contrario de la doctrina dominante y el módulo no toma partido con `Criterios`.
  10. Cómputo (líneas 266–299 — `Plazo.meses`): el mes se traduce a 30 días (12/10 → 11/11) donde la regla de fecha a fecha da 12/11, y el «Caso» del docstring («30 días está en plazo y 31 no») es falso para meses de 31 días.
  11. Trazabilidad (líneas 156, 170 y 174 — «No formalizado»): 1.1, 20.6 y 24.4 figuran como no formalizados y a la vez tienen declaraciones que los citan (360–395, 2070–2095 y 2330).
  12. Interpretación (líneas 1027 y 1036 — art. 14.2): la rama `else [.alzada]`, «rige el recurso ordinario», es lectura de la LBRL art. 52 sin marca `Interpretación:` ni `Fuente:`.
  13. Cobertura (línea 3503 — art. 47.2): no se contempla la salvedad estatutaria de los consorcios.
  14. Simetría (línea 2165 — art. 23.1): `esContribuyenteDeLaTasa` omite el requisito subjetivo que sí exige `esSujetoPasivoDeLaContribucion` (2755).
- **Corrección:** hilo T3 `mcp:a5cb75e0-a103-45ab-9e2a-f4141e7776a9` — corrige los defectos 1 a 6: `esExigible .prepararPlanesConjuntos = false` con el contraste de verbos en el docstring, `estaExento` con `laExplotaDirectamente` y el teorema `quien_no_explota_directamente_no_esta_exento`, `respetaElLimiteDelAval g d := g ≤ d` con el caso del euro de más, `esModificacion` en el art. 16.1, `admiteRecargo` en conjunción con la previsión autonómica como condición necesaria y `inductive InstrumentoDeCredito` (`prestamoConEntidadFinanciera` / `emisionDeDeudaPublica`) para el art. 49.4. Comprobado con `lake env lean LeyEspanola/HaciendasLocales/TasasYContribuciones.lean`, sin salida: sin errores ni avisos; `scripts/comprobar.sh` no consta. Pendientes: los defectos 7 a 14.
