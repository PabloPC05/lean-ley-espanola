# Roadmap — Aplicaciones del IRPF formalizado (ciudadanos y gestorías)

Hoja de ruta para llevar la formalización en Lean 4 de la Ley 35/2006 del IRPF desde la especificación verificada hasta herramientas prácticas para ciudadanos y gestorías/asesorías fiscales.

## Punto de partida

- **LIRPF completa en Lean 4:** 28 módulos en [`LeyEspanola/IRPF/`](LeyEspanola/IRPF.lean), aritmética exacta en céntimos y puntos básicos (`Tipos.lean`). Las cifras globales del repositorio (272 módulos, teoremas y casos) están en [`PLAN.md`](PLAN.md).
- **Mapa de zonas grises:** 54 `Criterios` interpretativos parametrizados, 5 lagunas y 7 fricciones documentadas con caso concreto y fuente en [`auditoria/IRPF.md`](auditoria/IRPF.md).
- **Fuentes y seguimiento del BOE:** texto consolidado de la LIRPF (`fuentes/es/BOE-A-2006-20764.md`), del Reglamento del IRPF —RD 439/2007— (`fuentes/es/BOE-A-2007-6820.md`) y detección automática de reformas mediante `scripts/norma.py desfase`.

---

## Fase 1 — Motor de liquidación de extremo a extremo (cimientos)

Conectar los módulos temáticos del IRPF en un motor ejecutable único que sirva de base común para todas las herramientas posteriores.
Estado a 10-12-2026: el orquestador ya existe en Lean (`LeyEspanola/IRPF/Liquidacion.lean`, con `Liquidacion.liquidacion`, y `LiquidacionAutonomo.lean`), y hay un contrato JSON de la liquidación (`LeyEspanola/API/ContratosJSON.lean`, agregado por `LeyEspanola/API.lean`). Faltan el ejecutable `irpf-cli`, la API REST y los servidores MCP.

- [x] **Orquestador `Declaracion → Liquidacion` (`LeyEspanola/IRPF/Liquidacion.lean`):** encadenar en un único flujo computable rendimientos, exenciones, integración y compensación de bases, reducciones, mínimos personal y familiar, cuotas estatal y autonómica, deducciones, pagos a cuenta y cuota diferencial.
- [ ] **Trazabilidad de cálculo por precepto:** devolver junto con cada importe intermedio la lista de artículos aplicados (`[LIRPF …]`) y los `Criterios` interpretativos que han intervenido en esa liquidación.
- [ ] **CLI y API JSON en Lean 4 (`irpf-cli`):** ejecutable nativo que reciba una declaración y un conjunto de `Criterios` en JSON y devuelva la liquidación exacta, el árbol de explicación y los avisos aplicables.
- [ ] **API REST + Servidor MCP (diseño 0-PII):**
  - [ ] Servicio HTTP/JSON sin datos identificativos (sin nombre, DNI ni IBAN; solo cifras, año de nacimiento, CCAA y situación familiar) para simulaciones online, integraciones B2B2C y gestión de cuotas/API keys.
  - [ ] Servidor **MCP remoto** (Streamable HTTP + OAuth/API key) para conectar directamente desde ChatGPT, Claude, Gemini o agentes corporativos sin instalar nada, y **MCP local** (`stdio`) para trabajar con datos reales offline.
  - [ ] Herramientas expuestas: `simular_irpf`, `sensibilidad_criterios`, `comparar_escenarios`, `verificar_obligacion_declarar` y `leer_articulo`.
- [ ] **Tests de integración de extremo a extremo:** perfiles completos (asalariado, autónomo, pensionista, familia con descendientes, inversor, impatriado) comprobados por el kernel.
- [ ] **Integración del IRPF en el explorador web:** añadir los módulos, la auditoría y las trazas de la LIRPF a `scripts/web.py` y `web-src/`.

---

## Fase 2 — Cobertura normativa real (bloque estatal, Reglamento y capas territorial e internacional)

Cerrar el corpus normativo que en la práctica determina la cuota final y las retenciones reales: el resto del bloque estatal tributario y de Hacienda Pública (~99 % del sistema estatal), el Reglamento del IRPF y las capas territorial e internacional que se apoyan sobre los motores estatales.

- [ ] **Cierre del bloque estatal tributario y de Hacienda Pública (~99 % estatal):** completar el mapa de figuras estatales que rodean a la LIRPF, con la misma disciplina de `Criterios`, casos y teoremas:
  - [ ] **Impuesto sobre Primas de Seguros (IPS, Ley 13/1996, art. 12) e IPSI de Ceuta y Melilla (Ley 8/1991):** base, tipos y devengo de los dos tributos, con las particularidades fiscales de Ceuta y Melilla.
  - [ ] **Impuesto sobre Depósitos en Entidades de Crédito (IDEC, Ley 16/2012, art. 19) y tributos de la Ley 7/2024:** IDEC y los gravámenes sobre el margen de intereses y comisiones de las entidades financieras y sobre los líquidos para cigarrillos electrónicos.
  - [ ] **Regímenes fiscales especiales estatales:** Cooperativas (Ley 20/1990) y SOCIMIs (Ley 11/2009), con los requisitos de acceso, los tipos reducidos y las consecuencias de salir del régimen.
  - [ ] **Frontera penal-tributaria y Aduanas:** delito contra la Hacienda Pública por encima de 120.000 €, regularización, fraude de subvenciones y delito contable (Código Penal, arts. 305–310 bis), y Código Aduanero de la Unión (Reglamento UE 952/2013).
  - [ ] **Hacienda Pública en sentido amplio:** régimen del Patrimonio de las Administraciones Públicas (Ley 33/2003) y fiscalización del Tribunal de Cuentas (LO 2/1982).
- [ ] **Reglamento del IRPF (RD 439/2007, `fuentes/es/BOE-A-2007-6820.md`):** formalizar los bloques operativos a los que remite la ley:
  - [ ] Dietas, asignaciones para gastos de locomoción y manutención (art. 9 RIRPF).
  - [ ] Límites y reglas reglamentarias de retribuciones en especie (vales-comida, transporte, guardería, acciones).
  - [ ] Algoritmo completo de cálculo del tipo de retención sobre rendimientos del trabajo (arts. 80–89 RIRPF).
  - [ ] Requisitos y plazos reglamentarios de reinversión en vivienda habitual, planes de pensiones y obligaciones formales.
- [ ] **Escalas y deducciones autonómicas (15 CCAA de régimen común):**
  - [ ] Catálogo versionado por ejercicio fiscal de escalas autonómicas generales (art. 74.1.1.º), mínimos autonómicos y deducciones autonómicas (art. 77.1.b), con cita a la norma autonómica vigente.
  - [ ] Tipos de gravamen del ITP y del AJD por comunidad: tabla de parámetros sobre el motor estatal, versionada por ejercicio fiscal.
  - [ ] Bonificaciones autonómicas del ISD y del Impuesto sobre el Patrimonio (con el mínimo exento propio de cada comunidad): misma tabla de parámetros por comunidad.
  - [ ] Delimitación explícita y avisos de ámbito para contribuyentes de regímenes forales (País Vasco y Navarra).
- [ ] **Haciendas Forales (Navarra, Álava, Bizkaia y Gipuzkoa):** formalizar las leyes forales sustantivas de IRPF, IS, IP e ISD sobre el marco del Concierto Económico (Ley 12/2002) y del Convenio (Ley 28/1990), dejando como parámetros la atribución de competencias y el cupo o aportación.
- [ ] **Ordenanzas fiscales municipales:** parametrizar, ejercicio a ejercicio y municipio a municipio, los tipos concretos que fija cada ordenanza dentro de las horquillas del TRLRHL (RDL 2/2004).
- [ ] **Capa internacional:** la retención efectiva y las obligaciones de información que salen de nuestras fronteras:
  - [ ] Convenios de doble imposición (CDI): estructura común del Modelo OCDE (ámbito, establecimientos permanentes, rentas, métodos para eliminar la doble imposición e intercambio de información) y tabla de retenciones máximas por país para los ~95 convenios vigentes.
  - [ ] Directivas fiscales de la UE: Matriz-Filial, Intereses y Cánones y las obligaciones de información DAC6, DAC7 y DAC8.

---

## Fase 3 — Puente con datos reales (AEAT y entrada guiada)

Eliminar la fricción de introducir decenas de campos manualmente.

- [ ] **Importador de Datos Fiscales y Modelo 100 (AEAT):** parsear ficheros estándar de la AEAT hacia el esquema `Declaracion` del motor, mapeando casillas a tipos de Lean y marcando los datos que requieran confirmación del contribuyente.
- [ ] **Entrada guiada por perfiles para ciudadanos:** cuestionario progresivo que solo pregunta lo relevante según situación (asalariado, autónomo, alquiler, inversiones, familia, extranjero) y construye el JSON de entrada.
- [ ] **Exportación de informes auditables:** salida estructurada en JSON y PDF/Markdown con el detalle de la liquidación, citas normativas y supuestos aplicados.

---

## Fase 4 — Aplicaciones para ciudadanos

Herramientas orientadas a la campaña de la Renta y a decisiones fiscales durante el año.

- [ ] **Verificador de «¿estoy obligado a declarar y me conviene?»:** evaluar el art. 96 (dos pagadores, prestaciones, alquileres, ganancias patrimoniales), comprobar si compensa declarar para obtener devolución y comparar **tributación individual vs. conjunta** con el motivo exacto.
- [ ] **Explicador transparente del borrador:** desglosar paso a paso por qué sale a pagar o a devolver cada euro, en lenguaje llano y con enlace directo al artículo aplicable de la LIRPF/RIRPF.
- [ ] **Simulador «antes del 31 de diciembre» (planificación fiscal):**
  - [ ] Impacto exacto de aportaciones a planes de pensiones y amortización de hipoteca pre-2013 (DT 18.ª).
  - [ ] Simulación de compensación de pérdidas y ganancias patrimoniales con el límite del 25 % entre compartimentos.
  - [ ] Comparativa salario dinerario vs. retribución en especie exenta (guardería, comida, seguro médico, transporte, coche).
  - [ ] Alertas preventivas de «precipicios fiscales» (p. ej. límite de 8.000 €/1.800 € en descendientes o saltos en la reducción del art. 20).
- [ ] **Asistentes para casos vitales complejos:**
  - [ ] Expatriados e impatriados: régimen general vs. **Ley Beckham** (art. 93), regla de 183 días y deducción por doble imposición internacional (art. 80).
  - [ ] Divorcios y anualidades por alimentos a favor de los hijos (arts. 64 y 75).
  - [ ] Venta de vivienda habitual con reinversión o exención para mayores de 65 años.
  - [ ] Mutualistas y aplicación de la DT 2.ª.
- [ ] **Asistente conversacional neurosimbólico (LLM + Lean):** el modelo de lenguaje interpreta la consulta y redacta explicaciones, pero toda operación, umbral y verificación jurídica la ejecuta el kernel/motor Lean, avisando explícitamente cuando el caso toca uno de los `Criterios` interpretativos.

---

## Fase 5 — Aplicaciones para gestorías y asesorías fiscales

Herramientas diseñadas para integrarse junto a los programas de presentación existentes (A3, Sage, Wolters Kluwer, Renta WEB) atacando sus puntos de dolor reales: control de calidad, riesgo interpretativo y casos complejos.

- [ ] **Auditor en lote / segunda opinión pre-presentación:**
  - [ ] Procesar remesas de declaraciones antes de su presentación y comparar el resultado del ERP de la gestoría contra el motor formal.
  - [ ] Emitir alertas de discrepancia apuntando al módulo, casilla y artículo exacto (exenciones omitidas, límites mal aplicados, arrastres de bases negativas).
- [ ] **Semáforo de riesgo interpretativo (los 54 `Criterios`):**
  - [ ] Evaluar automáticamente qué criterios interpretativos de [`auditoria/IRPF.md`](auditoria/IRPF.md) afectan a cada expediente.
  - [ ] Cuantificar la diferencia exacta en euros entre el criterio conservador (criterio AEAT) y las lecturas alternativas, con citas de ley, reglamento y doctrina (DGT/TEAC).
  - [ ] Generar una ficha firmable para el cliente (*«riesgo cuantificado de optar por el criterio B»*) y base técnica para rectificaciones de autoliquidación o recursos ante TEAR/TEAC.
- [ ] **Simulador multi-escenario para clientes complejos:** comparación rápida de escenarios para autónomos (estimación directa vs. objetiva), socios con retribuciones en especie, desplazados internacionales, ventas de múltiples inmuebles y regímenes transitorios (DT 2.ª y DT 9.ª).
- [ ] **Verificador de retenciones y pagos fraccionados:** comprobación automatizada de retenciones en nómina y pagos trimestrales de autónomos (Modelo 130) frente a la normativa vigente.
- [ ] **Copiloto interno para técnicos junior:** herramienta interna de consulta respaldada por el motor formal para evitar errores por límites desactualizados o confusión entre reducciones, mínimos y deducciones durante los picos de campaña.

---

## Fase 6 — Verificación continua, actualización normativa automática y auditoría fiscal

Capacidades transversales que garantizan que el motor, la API y el MCP estén siempre al día con el BOE, las CCAA y la doctrina vigente.

- [ ] **Radar automático del BOE (LIRPF y RIRPF):**
  - [ ] Workflow programado (GitHub Action diario) contra la API oficial de Datos Abiertos del BOE (`BOE-A-2006-20764` y `BOE-A-2007-6820`) y `scripts/norma.py desfase`.
  - [ ] Apertura automática de Issue/PR ante cualquier reforma, incluyendo el *diff* del BOE, las declaraciones y teoremas Lean afectados y el «diff semántico» (impacto en euros sobre una batería fija de perfiles tipo).
- [ ] **Actualización continua de las 15 CCAA de régimen común:**
  - [ ] Registro de los textos refundidos autonómicos en la API consolidada del BOE bajo el mismo esquema de manifiestos y alertas.
  - [ ] Hito anual automatizado (marzo–abril, antes de campaña) de cotejo contra el Manual Práctico de Renta de la AEAT.
- [ ] **Vigilancia de doctrina y jurisprudencia sobre los 54 `Criterios`:**
  - [ ] Monitorización periódica de sentencias del TC (BOE), TS (CENDOJ) y resoluciones DGT/TEAC filtrando por los artículos que afectan a los 54 `Criterios` de [`auditoria/IRPF.md`](auditoria/IRPF.md) para detectar criterios ya zanjados o nuevas bifurcaciones.
- [ ] **Versionado por ejercicio fiscal y sello de vigencia:**
  - [ ] Mantenimiento simultáneo de al menos 4 ejercicios fiscales anteriores (plazo de prescripción tributaria para rectificaciones e inspecciones).
  - [ ] Bloque `vigencia` obligatorio en cada respuesta de la API/MCP (`ejercicio`, fechas de consolidación de LIRPF/RIRPF/CCAA y campo `reformas_pendientes_en_articulos_usados` si el radar del BOE ha detectado un cambio todavía en revisión).
- [ ] **Testing diferencial contra Renta WEB y simuladores oficiales:** batería automatizada sobre miles de perfiles sintéticos y casos límite (ampliando [`AdversarialesIRPF.lean`](LeyEspanola/Pruebas/AdversarialesIRPF.lean)) para detectar bugs, criterios administrativos no publicados o matices reglamentarios.
- [ ] **Mapa de «trampas fiscales» y propiedades globales:** detección formal y visualización de tramos con tipo marginal efectivo superior al 100 % y comprobación de invariantes (incluyendo cruces con los principios del art. 31 de la Constitución en [`LeyEspanola/CE/`](LeyEspanola/CE/)).

---

## Fase 7 — Ejecución 100 % local y privada (motor embebible + SLM en dispositivo)

Permitir que ciudadanos y gestorías hagan, simulen y verifiquen declaraciones completamente offline en sus propios móviles y ordenadores, sin subir datos fiscales a servidores externos.

- [ ] **Motor Lean embebible multiplataforma:**
  - [ ] Empaquetado de `irpf-cli` / librería C nativa compilada desde Lean 4 para escritorio (macOS, Linux, Windows).
  - [ ] Bindings nativos para móvil (Swift/C FFI en iOS y JNI/NDK en Android) y evaluación de compilación del núcleo puro a WebAssembly para ejecución en navegador sin instalación.
  - [ ] Exportación directa del fichero oficial **`.100`** en local para subirlo a Renta WEB / Sede Electrónica de la AEAT.
- [ ] **Dataset sintético verificado por Lean para especialización del SLM:**
  - [ ] Generador de miles de perfiles `Declaracion` (incluyendo los casos de prueba, casos límite de `AdversarialesIRPF.lean` y combinaciones de los 54 `Criterios`) emparejados con diálogos realistas en español coloquial.
  - [ ] Verificador automático con Lean como juez: validación de que el JSON extraído produce exactamente la misma `Liquidacion` y de que las explicaciones solo citan importes y artículos presentes en la traza.
- [ ] **Modelo pequeño especializado (SLM de 1,5B–4B cuantizado a 4 bits, ~1–2,5 GB):**
  - [ ] Fine-tuning (LoRA/QLoRA + optimización con recompensa determinista de Lean) enfocado en tres tareas acotadas: extracción conversacional hacia `Declaracion`, detección de datos faltantes y explicación en lenguaje llano de `Liquidacion.traza`.
  - [ ] Decodificación restringida por gramática (JSON Schema / GBNF) para impedir campos inventados o JSON inválido.
  - [ ] Integración de inferencia 100 % offline (`llama.cpp` / Apple MLX / ExecuTorch / WebGPU) con modo ligero sin IA (~10 MB, solo cuestionario guiado + motor Lean) para dispositivos antiguos.
- [ ] **Lectura local de documentos:**
  - [ ] Parsers deterministas locales para Datos Fiscales y certificados en TXT/PDF.
  - [ ] OCR local ligero (o VLM pequeño en dispositivo) opcional para fotografías de facturas y certificados en papel.
- [ ] **Actualizaciones anuales desacopladas:** distribuir los cambios de cada campaña fiscal (nuevas tablas estatales/autonómicas y reformas del BOE) actualizando únicamente el motor Lean (pocos MB), sin necesidad de reentrenar ni volver a descargar el SLM salvo nuevos campos en `Declaracion`.

