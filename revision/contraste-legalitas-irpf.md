# Contraste jurídico con la IA de Legálitas (Ley del IRPF — Ley 35/2006)

Registro artículo a artículo de las auditorías atómicas realizadas con subagentes DeepSeek V4.1 Flash
en debate adversarial con el asistente de IA de Legálitas (solo asistente IA, sin intervención de
abogados humanos), contrastando cada respuesta y cada cita contra el texto consolidado oficial del
BOE (`fuentes/es/BOE-A-2006-20764.md`, última actualización 25/11/2026) y el RIRPF
(`fuentes/es/BOE-A-2007-6820.md`).

> **Criterio de fuentes:** Las respuestas de la IA de Legálitas sirven como contraste externo y
> generador de objeciones, no como fuente jurídica primaria (`AGENTS.md`, regla 3). Cada conclusión
> incorporada a Lean o mantenida en el modelo se respalda exclusivamente en el texto oficial del BOE
> y doctrina verificada, descartando citas no verificables o inventadas por la IA.

---

## Lote 1 — Bloques auditados

### 01. Arts. 8, 9 y 11 — Residencia fiscal, cuarentena e individualización (`LeyEspanola/IRPF/HechoImponible.lean`)
- **Hilo Legálitas:** `1fa76346-9a44-4e4b-a0b2-58de74ab8e72`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados los umbrales de 183 días (>183 en España, ≥183 de permanencia probada en paraíso fiscal), la exigencia de condición previa de contribuyente en la cuarentena del art. 8.2 y la regla de atribución por mitad del art. 11.3 (descartando texto inventado de la IA con «proindiviso»). Defectos reales detectados: (1) `esContribuyenteEnElPeriodo` permitía que la cuarentena del art. 8.2 alcanzara a entidades del art. 8.3 (`esPersonaFisica := false`); (2) `residenciaEnEspana_basta` exigía `nacionalidadEspanola = true` en lugar de `excluidoPorReciprocidad = false`; (3) campo muerto `titularJuridico` sin función de atribución del art. 11.3 párrafo 1.º; (4) `regimenEconomico_noAlteraElBienPropio` y `cuotasDeLosConyuges_sumanElTotal` sin contenido comparativo real.

### 02. Arts. 7.e y 7.p — Exenciones por despido y trabajos en el extranjero (`LeyEspanola/IRPF/Exenciones.lean`)
- **Hilo Legálitas:** `7c1325ef-b711-4215-90c9-f5085831ec91`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados el tope de 180.000 €, la presunción *iuris tantum* de desvinculación en 3 años (art. 1 RIRPF) y los requisitos del art. 7.p (tope 60.100 €, entidad no residente/EP, tributación análoga o CDI con intercambio, incompatibilidad con excesos). Descartada cita inexacta de la IA al art. 6.3 RIRPF. Defectos reales: (1) en `limiteDespidoEstatuto`, la exclusión por convenio/pacto anulaba erróneamente la exención del párrafo 2.º del art. 7.e en despidos colectivos/art. 52.c ET con acuerdo; (2) en art. 7.p faltaba precisar que la exención se ciñe a las retribuciones devengadas durante los días de estancia en el extranjero.

### 03. Arts. 7.n, 7.y y DA 65.ª — Pago único, IMV y transmisión de vivienda (`LeyEspanola/IRPF/Exenciones.lean`)
- **Hilo Legálitas:** `663d9bdf-583e-4844-975a-655f1527b96b`
- **Veredicto:** `MANTENER` (con retoques menores de docstring)
- **Justificación:** Confirmados el límite conjunto de 1,5× IPREM del art. 7.y incluyendo el IMV (con exclusión de víctimas en párrafo 2.º), el pago único del art. 7.n y la fórmula de la DA 65.ª (100 % hasta 200.000 €, lineal hasta <800.000 €, cotitularidad). Se pulen 3 detalles documentales menores (lista «Interpretaciones» y precisión del período de regularización del 7.n).

### 04. Arts. 18, 19 y 20 + DA 53.ª — Rendimientos del trabajo (`LeyEspanola/IRPF/RendimientosTrabajo.lean`)
- **Hilo Legálitas:** `43bf3b68-10ae-409d-87f9-0c0f833a6bd1`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados el tope del art. 19.2.f (incluyendo movilidad geográfica y discapacidad), las cifras y mecánica del art. 20 tras RDL 4/2024 (descartando la tesis errónea de la IA de que sustituye los 2.000 € de la letra f) y la DA 53.ª. Defectos reales: (1) `reduccion18_2` aplicaba el 30 % sobre `r.importe` bruto en lugar de `r.importe - r.parteExenta` (reduciendo incluso la parte exenta del art. 7.e); (2) `parteExentaComputaEnLaCuantia` debía adoptar `true` por defecto; (3) aritmética del `Caso:` del art. 20 en docstring.

### 05. Arts. 42 y 43 + RIRPF — Rentas en especie (`LeyEspanola/IRPF/RentasEnEspecie.lean`)
- **Hilo Legálitas:** `77323b30-aa35-40b4-80ec-dccd7d7a7419`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados el límite sustitutivo de 1.500 € en seguro médico con discapacidad (42.3.c), el tope del 10 % en vivienda antes del ingreso a cuenta (43.1.1.º.a y 43.2), vales comida (11 €/día), transporte (136,36 €/mes y 1.500 €/año), acciones startups (50.000 €) y descuento del uso previo en vehículos. Defecto bloqueante: en el tramo del 20 % de vehículos eficientes (art. 48 bis párrafo 2.º RIRPF), ambas ramas de `reduccion20ExigeTambienLimitesEuro6Y120` contradecían el reglamento (la regla única exige híbrido/GLP/GN + Euro 6 + CO₂ ≤ 120 g/km + valor ≤ 35.000 €). También se corrigen las etiquetas `[RIRPF 48 bis]` y `rentaComputableViviendaNoPropiedad`.

### 06. Arts. 23, 24, 85, DA 55.ª y DT 38.ª — Capital inmobiliario e imputación (`LeyEspanola/IRPF/CapitalInmobiliario.lean`)
- **Hilo Legálitas:** `6be790d9-e52f-4103-9af9-5c467a05f844`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados los criterios del art. 23.1.a.1.º (exceso 4 años), art. 23.2 (exclusión parcial en regularización, conservación en extemporánea sin requerimiento), orden 23.2/23.3, art. 85 y DA 55.ª (descartando una DT 38.ª falsa que la IA retiró tras réplica). Defectos reales: (1) el suelo del art. 24 opera sobre `Saldo` (pudiendo elevar un neto negativo) y **después** de la reducción del art. 23.2; (2) DT 38.ª.3 (80 % en prórroga tácita) no era alcanzable para contratos anteriores a 1/12/2026; (3) art. 23.2.c usaba `&&` en lugar de `||` para vivienda acogida a programa público con limitación de renta.

### 07. Arts. 25, 26, DA 3.ª y DA 26.ª — Capital mobiliario, PIAS y PALP (`LeyEspanola/IRPF/CapitalMobiliario.lean`)
- **Hilos Legálitas:** `ac092c68-c3fb-45cb-932b-2bc753360f0a`, `e033df89-bf4b-41b6-872b-30b64ad395eb`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados todas las tablas de porcentajes (40/35/28/24/20/8 % y 12/16/20/25 %), la laguna literal de los 70 años en el art. 25.3.a).2.º resuelta al 8 % (Manual práctico AEAT de PIAS; descartadas citas V0567-08 y V0095-12 que la IA retiró), la matriz de gastos del art. 26.1 y los requisitos numéricos de PIAS y PALP. Defectos reales: (1) DA 26.ª.1.e exigía `garantiaDelCapitalPB = 10000` en lugar de `10000 ≤ garantiaDelCapitalPB` («inferior al 100 %»); (2) cita `[LIRPF DA26.3]` → `[LIRPF DA26.6]`; (3) citar `[LIRPF DA3.h]` (remisión a `porcentajeVitalicia`); (4) corregir fecha en `Caso:` de años enteros (`31/12/2019`); (5) documentar jerarquía en disposición parcial PIAS, asimetría SIALP/SIALPFE, fuente del Manual AEAT y simplificaciones de `cumpleLimite` y `Gasto`.

### 08. Arts. 27–32 y DT 32.ª — Actividades económicas (`LeyEspanola/IRPF/ActividadesEconomicas.lean`)
- **Hilo Legálitas:** `89a22707-726d-4014-87e7-1a6ba7fbee34`
- **Veredicto:** `MANTENER`
- **Justificación:** Verificados conformes al BOE y RIRPF el art. 27.2 (empleado a jornada completa por actividad), suministros del art. 30.2.5.ª.b (30 % de la proporción de m²), manutención (26,67/48,08/53,34/91,35 € con criterio de desplazamiento parametrizado), DT 32.ª (250.000/125.000/250.000 € para 2016–2027 por RDL 43/2026; descartada cita inventada de la IA a una inexistente «Ley 6/2025») y reducción de inicio de actividad del art. 32.3 (20 %, tope base 100.000 €, máximo 20.000 €).

### 09. Arts. 33–39 — Ganancias y pérdidas patrimoniales (`LeyEspanola/IRPF/GananciasPatrimoniales.lean`)
- **Hilo Legálitas:** `66843e7d-3503-497e-bee5-02bc9ba11123`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados el art. 33.5 (ventana simétrica 2 meses/1 año y asimetría letra e, proporcionalidad parametrizada) y los requisitos del art. 38.3 (6 meses, límite acumulado 240.000 €, art. 42 RIRPF). Defectos bloqueantes: (1) el fichero quedó cortado tras el art. 33 y faltaban por completo las declaraciones de los arts. 34 a 39 (incluidas las reinversiones del art. 38.1, 38.2 y 38.3); (2) art. 33.4.b no distinguía pleno dominio / nuda propiedad con reserva de usufructo vitalicio (exenta) frente a nuda propiedad ya desmembrada con usufructuario distinto (no exenta); (3) etiquetado de interpretación `65 ≤ edad` y redacción literal del art. 33.5.f.

### 10. Arts. 48–55 — Integración, compensación, base liquidable y previsión social (`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean`)
- **Hilo Legálitas:** `546fe2da-78b8-423e-b99b-45ecc79d89a5`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados la compensación del 25 % en BIG (art. 48) y BIA (art. 49), el orden del art. 50.1 (51, 53, 54, 55, DA 11.ª), el remanente del art. 55 en la BLA (art. 50.2), el corte estricto <8.000 € del art. 51.7 y el cuadro de coeficientes del art. 52.1. Defectos reales: (1) `totalAportacionesPrevisionSocial` truncaba el exceso de aportación del trabajador impidiéndole competir por el límite general de 1.500 € (500 € empresa + 3.000 € trabajador daba 1.750 € en lugar de 3.250 €); (2) regla omitida del art. 52.1.1.º sobre aportaciones empresariales derivadas de decisión del trabajador; (3) cita errónea `[LIRPF 49.2]` → `[LIRPF 49.1]`.

### 11. Arts. 56–61 — Mínimo personal y familiar (`LeyEspanola/IRPF/Minimos.lean`)
- **Hilo Legálitas:** `f1166a97-b948-40c1-83e1-d139bead2b93`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados todos los importes y umbrales (5.550/1.150/1.400, 2.400/2.700/4.000/4.500/+2.800, 3.000/9.000/+3.000, 8.000/1.800, >65/>75 estrictos; corregido después: el contraste con los ejemplos del Manual de Renta 2025 mostró que la AEAT aplica el incremento con 65 y 75 años cumplidos, y `Minimos.lean` lo adopta por defecto con la lectura literal en `Criterios`) y la laguna del 56.2. Defectos reales: (1) `exigeTodasLasRentasAlGradoMasCercano := true` invertía la regla del art. 61.1.ª (debe ser `false`: basta que uno de los progenitores supere 8.000 € para que el mínimo se quede en el grado 1 y se prorratee 50/50); (2) ordenación de descendientes supervivientes tras fallecimiento del art. 61.4.ª debe ir en `Criterios`; (3) documentar `Interpretación:` de discapacidad en dependiente fallecido; (4) distinguir curatela representativa vs. asistencial (Ley 8/2021, INFORMA AEAT 134574) en art. 60.3; (5) alinear docstring de `gradoQueAplica`.

### 12. Arts. 62–66, 71–77 y 79–80 — Cuotas, escalas, anualidades y doble imposición (`LeyEspanola/IRPF/CuotaYEscalas.lean`)
- **Hilo Legálitas:** `60a3b37c-e178-49a6-92fa-b9019e81fe41`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmadas todas las escalas vigentes 2025/2026 (incluido el 15 % + 15 % = 30 % en ahorro >300.000 € por Ley 7/2024), la incompatibilidad entre anualidades por alimentos (arts. 64/75) y mínimo por descendientes (art. 58), y el tipo medio separado por clase de renta del art. 80.2. Defectos reales: (1) el art. 65 exige aplicar **ambas** escalas (art. 63.1 + tabla del art. 65, hasta 47 %) a residentes en el extranjero de arts. 8.2/10.1, faltando la función compuesta; (2) `cuotaGeneralConAnualidades_noNegativa` era un teorema vacío (`Nat.zero_le _`); (3) enunciado de `tipoTotalAhorro_ultimoTramo`.

### 13. Arts. 68–70, 81 y 81 bis — Deducciones estatales, maternidad y familia numerosa (`LeyEspanola/IRPF/Deducciones.lean`)
- **Hilo Legálitas:** `515ecc29-634d-4e09-9926-542c4f65077e`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados arts. 68.1 (50 %, base 100.000 €, fondos propios 400.000 €, 40 % con excepción fundador emergente), 68.3 (donativos 80 %/40 %/45 %, partidos 20 % base 600 €), 69.1 (10 % separado por deducción) y 70. Defectos reales: (1) art. 81.1 bifurcación de los 30 días cotizados debe ir en `Criterios`; (2) art. 81.3 exclusión por complemento de ayuda a la infancia es mensual, no anulación anual; (3) art. 81.1 párrafo 3.º (padre/tutor por fallecimiento o custodia exclusiva); (4) art. 81 bis.2 exime del límite de cotizaciones a los perceptores de prestaciones por desempleo o pensiones públicas (párrafo 2.º del 81 bis.1); (5) art. 81 bis.1.c faltaba la rama de ascendiente separado/sin vínculo con dos hijos sin anualidades.

### 14. DA 50.ª, DA 58.ª, DA 61.ª–62.ª, DT 15.ª y DT 18.ª — Eficiencia energética, vehículos y transitorias (`LeyEspanola/IRPF/Deducciones.lean`)
- **Hilos Legálitas:** `52b22478-ae64-4c78-9394-913ede61df2c`, `9db80a41-b458-498c-bdc6-03c44d7979ee`, `d5f0050b-c3a1-4d13-98b7-663c5f5a2c41`, `603189fb-43f3-48cf-9a8f-ef622c3ff3ed`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmadas todas las cifras y vigencias 2026/2027 (incluidos art. 68.6, DA 61.ª y DA 62.ª 10 %/20 %). Defectos reales: (1) faltaba prohibición de pago en efectivo, titularidad del inmueble y autorizaciones/CIE en DA 58.3 y DA 62.3; (2) DA 50.3 confundía el tope anual de 5.000 € (incluido arrastre) con el tope acumulado de 15.000 €; (3) incompatibilidades entre modalidades de DA 50.4 y validez de 2 años del certificado previo (DA 50.5); (4) DA 58.1.b exigía matriculación antes de 2027 en pagos a cuenta cuando la ley da hasta el fin del segundo período posterior; (5) DT 18.1 omitía la excepción del art. 68.1.2.ª.

### 15. Arts. 82–84 — Tributación conjunta (`LeyEspanola/IRPF/TributacionConjunta.lean`)
- **Hilo Legálitas:** `23f74ab9-e19d-41a7-8be1-766b3b80d8c2`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmadas las reducciones de 3.400 € y 2.150 €, la anulación de la monoparental por convivencia con el otro progenitor y la exclusividad en custodia compartida (descartando todas las citas de STS/TEAC/DGT que la IA retiró tras la réplica). Defectos reales: (1) `PuedeOptar` aceptaba una unidad familiar incompleta excluyendo a un hijo menor conviviente; (2) faltaba documentar/modelar la prioridad previa a arts. 51/53/54 y DA 11.ª en art. 84.2.3.º/4.º; (3) documentar bifurcación del art. 83.2 sobre modificación tras plazo; (4) actualizar `-- ENLACE` obsoletos.

### 16. Arts. 93, 95 bis, 96 y DT 2.ª/9.ª/12.ª — Ley Beckham, exit tax, obligación de declarar y transitorios (`LeyEspanola/IRPF/Gestion.lean`, `LeyEspanola/IRPF/RegimenesTransitorios.lean`)
- **Hilo Legálitas:** `20d6dc95-b173-4f42-aa12-a0634222cbd1`
- **Veredicto:** `CORREGIR` (`Gestion.lean`) / `MANTENER` (`RegimenesTransitorios.lean`)
- **Justificación:** Confirmados el art. 93 (escala marginal 24 %/47 %: 700.000 € → 191.000 €), los umbrales vigentes del art. 96 (22.000 €, 15.876 € y 1.500 € tras la derogación del RDL 9/2024; criterio `imvObligaDeclarar := false`), y las DT 2.ª, DT 9.ª (400.000 €) y DT 12.ª. Defectos reales en `Gestion.lean`: (1) `seMantieneElLimiteDeLosVeintidosMil` sacaba `prestacionesPasivasProcedimientoEspecial` fuera del guarda `1 < numeroPagadores`, neutralizando indebidamente los supuestos 96.3.b/c/d; (2) `valorCapitalizacion` del art. 95 bis.3.b calculaba el 20 % (`aplicarPB 2000`, 100.000 → 20.000 €) en lugar de capitalizar al 20 % (`× 5`, 100.000 → 500.000 €).

---

## Lote 2 — Bloques restantes (cobertura del 100 % de los módulos sustantivos)

### 17. Arts. 12–14 — Período impositivo, devengo e imputación temporal (`LeyEspanola/IRPF/ImputacionTemporal.lean`)
- **Hilo Legálitas:** `977eb5c4-f47bd9076f81653b`
- **Veredicto:** `MANTENER`
- **Justificación:** Confirmadas todas las reglas de los arts. 12–14 frente al BOE: período anual y devengo 31/12, período inferior por fallecimiento, atrasos del art. 14.2.b (exención de sanción/intereses/recargo condicionada al plazo de presentación), operaciones a plazos > 1 año y prevalencia de la exclusión de rentas vitalicias del art. 14.2.d, créditos vencidos y no cobrados del art. 14.2.k, y cambio de residencia/fallecimiento (arts. 14.3 y 14.4). Descartada cita inexistente de la IA a un «art. 64.2 RIRPF».

### 18. Arts. 40–41 y DA 33.ª — Reglas de valoración y gravamen especial de loterías (`LeyEspanola/IRPF/ValoracionYLoterias.lean`)
- **Hilo Legálitas:** `9fee69c4-1ece-46c1-b2fc-a94f3da50283`
- **Veredicto:** `CORREGIR` (documentación y `Criterios`)
- **Justificación:** Confirmados los arts. 40.1, 40.2 (criterio literal sin prueba en contrario en interés legal), art. 41, exención de 40.000 € / 0,50 €, prorrateo de premios compartidos y gross-up 5/4 en especie (DA 33.ª). Se corrigen: (1) remisiones erróneas en «Propuestas para el núcleo» (arts. 61.1.ª, 81 bis.1, 84.6 y 85.3 en lugar de 51.7/95/DT 18.ª); (2) aclaración del docstring de `cuantiaExentaDelContribuyente`; (3) exposición en `Criterios.exentoIgualObligaAutoliquidar` de la fricción DA 33.ª.2 vs. DA 33.ª.7 para premios de exactamente 40.000 €.

### 19. Arts. 91–92, 94–95 ter y DA 66.ª — Regímenes internacionales y financieros (`LeyEspanola/IRPF/RegimenesInternacionales.lean`)
- **Hilo Legálitas:** `56350a82-c77c-44d9-91c7-3b147373dbda`
- **Veredicto:** `CORREGIR` (solo documentación e higiene)
- **Justificación:** Confirmadas todas las reglas, umbrales y teoremas contra el BOE: 50 % y <75 % en TFI (art. 91), 85 % exacto en derechos de imagen (art. 92), >500 socios en IIC (art. 94), presunción *iuris tantum* del 15 % en paraísos fiscales (art. 95), Cuenta Financia Europa (art. 95 ter y DA 66.ª). Corregidos 4 detalles documentales: glosa aritmética del 15 % sobre la suma total en art. 92.2, `Simplificación:` en `Participacion91`, `Duda:` en `diferenciaImputable95` y eliminación de un `example` duplicado.

### 20. Arts. 99–101 — Pagos a cuenta, retenciones e ingresos a cuenta (`LeyEspanola/IRPF/PagosACuenta.lean`)
- **Hilo Legálitas:** `2b23adae-2e65-4b61-845b-c39a80b899fa`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados la escala del art. 101.1, los tipos de 101.2/101.9/101.10/101.11 y los tres `Criterios` (reducción Ceuta y Melilla, elevación al íntegro en sector público y retención en exceso). Defectos reales corregidos: (1) separación en el art. 101.5.a / art. 95.1 RIRPF entre el 7 % incondicional de recaudadores municipales, mediadores de seguros y delegados comerciales de SELAE (letras a–c) frente al umbral de 15.000 €/75 % exclusivo de la letra d); (2) requisito de `comunicadaAlPagador` en inicio de actividad y letra d); (3) condiciones específicas de Ceuta y Melilla en 101.4 y 101.8; (4) errata de docstring 1 % → 2 % en forestales; (5) enunciado real del límite del 20 % en `elPagoACuentaDelTransmitenteSeQuedaEnElVeintePorCiento`.
