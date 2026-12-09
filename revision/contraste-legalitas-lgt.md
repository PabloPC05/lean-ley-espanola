# Contraste jurídico con la IA de Legálitas (Ley General Tributaria — Ley 58/2003)

Registro artículo a artículo de las auditorías atómicas realizadas con subagentes DeepSeek V4.1 Flash
en debate adversarial con el asistente de IA de Legálitas (solo asistente IA, sin intervención de
abogados humanos), contrastando cada respuesta y cada cita contra el texto consolidado oficial del
BOE (`fuentes/es/BOE-A-2003-23186.md`, última actualización 25/11/2026).

> **Criterio de fuentes:** Las respuestas de la IA de Legálitas sirven como contraste externo y
> generador de objeciones, no como fuente jurídica primaria (`AGENTS.md`, regla 3). Cada conclusión
> incorporada a Lean o mantenida en el modelo se respalda exclusivamente en el texto oficial del BOE
> y doctrina verificada, descartando citas no verificables o inventadas por la IA.

---

## Bloques auditados

### 01. Arts. 66–70 — Prescripción y comprobación de bases/deducciones (`LeyEspanola/LGT/Prescripcion.lean`)
- **Hilo Legálitas:** `8a7bd832-0180-4a0b-9eda-6fee71661ac2`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados los 4 años del art. 66, el plazo especial de 10 años del art. 66 bis.2 desde la generación (sin desplazar los 4 años de liquidación), las obligaciones conexas del art. 68.9 (solo letras a y c, requisitos acumulativos y unidireccionalidad) y la parametrización del art. 70.3 en `Criterios`. Defectos reales corregidos: (1) ejemplo del `Caso:` del art. 70.3 tomaba el año de aplicación en vez del de generación; (2) `inicioDelComputo` no implementaba la excepción del mismo día de devengo en tributos de cobro periódico por recibo (art. 67.1 párr. 2); (3) citas `[LGT 68.3.b] [LGT 68.4.c]` en `recursoContenciosoAdministrativo`; (4) `momentoDeReinicio` no aplicaba la firmeza de conclusión del concurso del art. 68.7 párr. 2.

### 02. Arts. 141–159 — Procedimiento de inspección (`LeyEspanola/LGT/Inspeccion.lean`)
- **Hilo Legálitas:** `aee16c00-5a61-47f6-bf36-9998ed66a9d5`
- **Veredicto:** `CORREGIR`
- **Justificación:** Confirmados los plazos de 18/27 meses del art. 150, criterio del grupo en el 150.1.b.2.º, *dies a quo* del 150.6.c, retroacción de 6 meses mínimos del 150.7 (sin dispensa de intereses) y régimen de actas con acuerdo (65 %/30 %, impugnación limitada). Descartada cita errónea de la IA al «art. 5 LGT». Defectos reales corregidos: (1) estructura del art. 150.6 (no caducidad en encabezado + 3 efectos a, b y c) y alcance limitado a «obligaciones tributarias pendientes de liquidar»; (2) desfase de un día en el `Caso:` de los 10 días del art. 155.5; (3) acumulación real de los 60 días de cortesía para todo el procedimiento (art. 150.4); (4) nombre invertido en teorema de `partesEstimables`; (5) eliminación de `!notificadoAcuerdo` en `ActaDeConformidad.HechosPresuntos` (art. 156.5); (6) supuesto de «incorrecciones reiteradas» en muestreo (art. 158.3.b).

## Auditoría 04 — `GestionTributaria.lean` (arts. 117–140 LGT)
- **Hilo Legálitas:** `965ed2ff-2879-4249-8f86-3961d30aebb7` (2 turnos + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 135.2 umbrales 120.000 € y 10 % conjuntivos ✓; 135.3 honorarios >20 % ✓; 136.2 examen contabilidad mercantil con límite de coincidencia ✓; 138.2 lugar del examen ✓; 140.1 preclusión ✓; 120.3–4 rectificativa (def) ✓.
- **Defectos a corregir:**
  1. Falta formalizar y citar `[LGT 136.4]` (lugar de las actuaciones, tres excepciones —aduanera, examen de contabilidad, comprobaciones censales/métodos objetivos— y facultades del art. 142.2 y 142.4).
  2. Atribución exclusiva del art. 136.2 a la Ley 34/2015 (líneas 57–60, 113, 2263–2267): matizar que la Ley 13/2023 (art. único.5) también modificó 136.2 y 136.4.
  3. Glosa del art. 120.4 (líneas 723–724): corregir para indicar que el art. 122.2 subsiste para mayor ingreso o menor devolución, remitiendo al 120.3–4 en los demás casos.

## Auditoría 03 — `SancionesTipificacionYProcedimiento.lean` (arts. 191–212 LGT)
- **Hilo Legálitas:** `713c3af8-f46a-497c-a549-fb0b54d7d275` (consulta inicial + réplica adversarial de 6 objeciones)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 191.2/191.3 frontera 3.000 € ✓; 191.3.c/191.4 frontera 50 % ✓; 209.2 plazo preclusivo 6 meses ✓; 211.4 caducidad impide nuevo sancionador ✓; 212.3 suspensión automática sin garantías ni intereses ✓.
- **Defectos a corregir:**
  1. Cita errónea/mal atribuida al art. 27.4 en líneas 132–133: atribuir «sin requerimiento previo de la Administración tributaria» al art. 27.1 y el requisito de identificación del período al art. 27.4, sin comillas sobre texto inexistente.
  2. Docstring de `multa2035` (líneas 1510–1511) contradice el código (`multa2035TerceroBase` sin tramos; los tramos los aplica `multa2035Tercero`).
  3. Documentar en «No formalizado» (o formalizar) las 5 cláusulas menores no cubiertas (199.7 párr. 3º, 198.2 párr. 2º, 203.6.a.3º/b.2º.c segundo guion, 212.2 último inciso, 191.1 párr. 2º).

## Auditoría 06 — `RevisionYReposicion.lean` (arts. 213–225 LGT)
- **Hilo Legálitas:** `b37abdf3-4ab6-45a5-8f18-58d14c119c41` (1 consulta con 4 casos + 2 réplicas adversariales)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** revocación art. 219 sobre acto firme no económico-administrativo ✓; desempate art. 222.2 mismo día en `Criterios` ✓; prohibición art. 221.1.c) ✓; plazo art. 225.4 con exclusiones (1+2=3 meses) ✓; intereses 225.4.3 vs 224.6 ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 1781–1802): art. 224.3 («podrá suspenderse» por error aritmético, material o de hecho) estaba modelado dentro de `Suspension.EsAutomatica`; separarlo en `Suspension.PotestativaPorError` (requiriendo apreciación/concesión administrativa, susceptible de denegación) y ajustar el teorema.
  2. Cita no verificable (líneas 58–65): sustituir la paráfrasis entrecomillada atribuida al art. 5.1 CC por referencia exacta sin comillas falsas («de fecha a fecha», expirando el último día del mes si no hay día equivalente) y ajustar el `Caso:` para que discrimine.
  3. Art. 222.2 párr. 3º (líneas 1442–1475): exigir que ambas presentaciones se produzcan dentro del plazo establecido para recurrir (usando `InterpuestoEnPlazo`), para no declarar inadmisible una reclamación económico-administrativa posterior a la resolución de reposición.
  4. Declarar explícitamente `Fricción:` sobre la tensión entre art. 213.2 (omite 218 pero su párr. 2º permite lesividad de resoluciones económico-administrativas) y arts. 216.b/218.

## Auditoría 08 — `ObligacionesYRecargos.lean` (arts. 17–34 LGT)
- **Hilo Legálitas:** `f242c481-0cda-4a76-9b0f-1cb4415589a2` (3 rondas con caso concreto 10.000 € IVA 4T 30/01/2026 vs 31/01/2026 + réplica adversarial)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 27.2 escala creciente 1 % + 1 %/mes (13 % a los 12 meses) ✓; 27.5 pérdida del 25 % con dispensa de garantía ✓; 28 recargos 5/10/20 incompatibles y solo ordinario con intereses ✓; 26.6 aval solidario/SGR/seguro caución = interés legal puro ✓; 32.2/32.3 devoluciones ✓.
- **Defectos a corregir:**
  1. Sustantivo (línea 1185): art. 27.2 párr. 2º saltaba al 15 % solo al alcanzar 13 meses completos, dejando 12 meses + 1..29 días al 13 % en vez del 15 %; modelar días adicionales tras los 12 meses para que el salto al 15 % ocurra desde el día siguiente al cumplimiento de los 12 meses (y `Criterios` solo distinga el día exacto del aniversario `>` vs `≥`).
  2. Sustantivo (líneas 1262, 1270–1271): art. 27.2 párr. 3º devengaba intereses solo a partir de 13 meses completos; corregir para devengar desde el día siguiente al término de los 12 meses hasta la presentación.
  3. O1 (línea 1965): exponer en `Criterios` el plazo de 6 meses del art. 31.2 (`max` vs `min` con el plazo del tributo).
  4. O2 (líneas 1530–1553): añadir ejemplo y campo de solicitud en plazo / dispensa de garantía en el art. 27.5.
  5. O3 (línea 1437): corregir cita `[LGT 27.2, párrafo 6.º]` → párrafo 7.º.

## Auditoría 09 — `SancionesPrincipiosYCuantificacion.lean` (arts. 178–190 LGT)
- **Hilo Legálitas:** `2e5e5fe1-3464-4bf7-b9ef-8fa1edc6d76f` (4 rondas con casos concretos: acta conformidad + recurso solo contra sanción, perjuicio exacto 50 %)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 188.1 65 %/30 % ✓; 188.3 40 % sobre lo ya reducido (100→70→42) ✓; 187.1.b fronteras exactas 10/25/50/75 % ✓; 187.1.a comisión repetida 5/15/25 ✓; 184.2 ocultación >10 % ✓; 179.2.d + 206 bis presunción iuris tantum ✓.
- **Defectos a corregir:**
  1. Sustantivo (línea 1830): `ViaReduccion188` solo permitía `actaConAcuerdo` o `conformidad`, impidiendo aplicar el 40 % del art. 188.3 a sanciones sin reducción del 188.1 (p. ej. art. 198: 100 € → 60 €); añadir constructor `sinReduccion1881`.
  2. Sustantivo (líneas 1902–1914, 2066): `Perdida1882` no tenía campo para recurso/reclamación contra la sanción (art. 188.3.b), por lo que recurrir solo la sanción ante el TEAR devolvía 4.200 € en vez de 7.000 €; añadir `recursoOReclamacionContraLaSancion` y usarlo en `ImporteFinal188` sin afectar `SeExigeLaReduccion1882`.
  3. Art. 189.2 (líneas 2178–2179): `Prescrita189` declaraba prescrita la sanción el mismo día del vencimiento de los 4 años en vez del día siguiente; corregir a desigualdad estricta.

## Auditoría 11 — `NormasComunesProcedimientos.lean` (arts. 83–116 LGT)
- **Hilo Legálitas:** `fd6ec523-8766-4dce-b7c9-4678e0a0ec84` (3 rondas con casos concretos: art. 95 bis 650k → 550k, caducidad 104.5, comparecencia BOE 15 días)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 95 bis >600.000 € y pago íntegro ✓; 88–89 vinculación tardía y sin recurso ✓; 104 plazo 6 meses / caducidad / validez probatoria ✓; 112 15 días naturales ✓; 113 domicilio constitucionalmente protegido ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 2881, 2907): art. 106.4 `PruebaSuficiente` ignoraba `laAdministracionCuestionaFundadamenteLaFactura`; corregir a `p.otrasPruebasSobreLaRealidad = true ∨ (p.facturaConRequisitos = true ∧ p.laAdministracionCuestionaFundadamenteLaFactura = false)` y actualizar el teorema de la línea 2907.
  2. Teorema vacuo (líneas 2780, 2795): `lo_caducado_no_interrumpe_aunque_pruebe` sobre `ConservanValorProbatorio` constante; dotar de parámetro real o suprimir si es redundante con `la_caducidad_ni_prescribe_ni_interrumpe_pero_prueba`.
  3. Hipótesis inerte (línea 609): `agotado_el_plazo_no_hay_aceptacion_presunta` tiene `_h` sin usar; usarla o reformular el enunciado.

## Auditoría 14 — `EconomicoAdministrativa.lean` (arts. 226–249 LGT)
- **Hilo Legálitas:** `9bf8f808-aef2-4a28-b040-eac3e6c69650` (3 rondas con casos concretos: 180k € aval bancario + 22 meses TEAR, abreviado 4k € + réplica adversarial donde Legálitas rectificó 4 preceptos)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 229.2 umbral reglamentario ✓; 229.6 interposición directa ✓; 233.1–233.11 suspensión y mantenimiento en contencioso ✓; 240.2 cese devengo intereses tras 1 año ✓; 245–248 abreviado 6 meses y alegaciones potestativas ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 4175, 4182–4183): art. 244.1.b/c `Revision.procede` ignoraba `sentenciaJudicialFirme`; exigirlo para las causas b) y c).
  2. Sustantivo (líneas 798, 869–873): art. 229.5 `domicilioFueraDeEspana` atrae al TEAC solo cuando `esActuacionDeParticular = true`.
  3. Art. 242.1 (líneas 3866, 3887–3891): exigir `u.instancia = .unica` junto a `u.origen = .organoDeComunidadOCiudad`.
  4. Línea 2243: renombrar `la_unificacion_de_criterio_duplica_el_plazo_de_la_alzada` → `triplica`.
  5. Línea 2705: art. 236.6 facultativo («podrá»): renombrar a `elIncidentePuedeResolverseDeFormaUnipersonal`.

## Auditoría 07 — `PrincipiosYFuentes.lean` (arts. 1–16 LGT)
- **Hilo Legálitas:** `dbd88a5b-a302-41ae-a1ab-82cfca59d036` (6 turnos con casos concretos: ALFA SERVICIOS SL 118.000 €, art. 2.2, art. 8 ordenanza IBI, art. 10.2, art. 14 + réplicas adversariales)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 13/15/16 calificación vs conflicto vs simulación y 206 bis ✓; 14 prohibición de analogía ✓; 8 catálogo de materias ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 453–458, 483): art. 2.2.a `SupuestoTasa.EsTasa` aplicaba voluntariedad/sector privado también al dominio público; restringir la condición solo a servicios/actividades.
  2. Falta art. 5.3 párr. 2º (competencias AEAT en asistencia mutua) tras línea 807.
  3. Art. 10.2 (líneas 1379–1397, 1417–1422): falta el inciso «Salvo que se disponga lo contrario»; añadir campo `laNormaDisponeLaRetroactividad` y ajustar el teorema.
  4. Art. 2.1 (líneas 294–297): `EsPrestacionPatrimonialNoTributaria := !EsTributo` califica lo que el docstring dice no calificar; exigir ingreso público coactivo o renombrar a `NoEsTributo`.
  5. Art. 8 (líneas 1232–1238, 2081–2090): marcar como `Interpretación:` o `Criterios` la relación con ordenanzas fiscales dentro del marco legal.
  6. Art. 7.1 (línea 982): declarar `Interpretación:` con `Caso:`/`Fuente:` (arts. 9.3, 93, 96 CE) sobre la prelación de fuentes.
  7. Teoremas vacuos (líneas 1943, 1954): eliminar o dotar de contenido real a `conflicto_siempre_tributo_e_intereses` y `la_sancion_no_depende_del_metodo`.

## Auditoría 12 — `Recaudacion.lean` (arts. 160–177 quaterdecies LGT)
- **Hilo Legálitas:** `012e006b-cccb-48ce-9f3e-01248623cf76` y `26ca8d58-12b4-4c86-ba3c-d7d8fde6825d` (casos concretos: providencia de apremio 12.000 €, cuenta bancaria con 3 nóminas de 1.134 € = 3.400 €, aplazamiento en voluntaria + réplicas adversariales)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 161.1.b día siguiente a presentación ✓; 161.2 impide período ejecutivo ✓; 167.3 motivos tasados ✓; 169.2 orden subsidiario ✓; 174–176 plazos reglamentarios ✓; 175.2 certificado 3 meses ✓.
- **Defectos a corregir:**
  1. Grave (líneas 528–555, 1100–1107): `cargasExigibles` anulaba también `interesesDeDemora` cuando no se inicia período ejecutivo; corregir para mantener `c.interesesDeDemora` siempre y condicionar solo recargos y costas.
  2. Medio (líneas 989, 1404): art. 170.3.a) no exige extinción «total» (sí el 167.3.a); distinguir extinción parcial frente a la diligencia de embargo.
  3. Medio (línea 1375): exponer en `Criterios` (`solicitudEnVoluntarioValeContraLaDiligencia`) la admisibilidad de solicitud en voluntaria frente a la diligencia.
  4. Medio (líneas 1731–1746): corregir cita `[LGT 174.3]` en `PlazosResponsables` → `[LGT 174]` con remisión reglamentaria, y formalizar o declarar el derecho a alegar antes de audiencia del 174.3.
  5. Bajo (líneas 1100–1107, 1421–1423, 1815–1820, 2039–2047, 2073–2079): eliminar o dotar de contenido real los teoremas vacuos.
  6. Medio (líneas 2472–2491): añadir `puedeAfectarAlCredito` y reserva normativa en `suspendePorProcedimientoAmistoso` (art. 177 terdecies.3).
  7. Bajo-medio (líneas 1533–1553): añadir `inembargableEnCuenta` conectando `importeDeReferencia` y `embargableDeSueldo` (art. 171.3) para calcular el caso de la nómina acumulada (3.400 € → 1.134 € inembargables, 2.266 € embargables).

## Auditoría 05 — `CuantificacionYDeuda.lean` (arts. 49–65, 71–82 LGT)
- **Hilo Legálitas:** `a5227198-7b0c-4678-b951-79d939d1a072` (5 supuestos cerrados + 2 réplicas adversariales)
- **Veredicto:** `CORREGIR`
- **Contraste verificado:** 58.3 sanciones fuera de deuda tributaria ✓; 62.2/62.5 plazos quincenales y recepción ✓; 65.2 IVA anual ✓; 56.3 error de salto ✓.
- **Defectos a corregir:**
  1. Sustantivo (líneas 2362–2367): `efectosVigentes` ignoraba `mesesDeAmpliacion` (comparando siempre con 12); usar `duracionMaximaEnMeses`.
  2. `Criterios.ampliacionSoloAntesDelCese` (línea 199): invertir el valor por defecto a `true` (la prórroga tardía tras vencer los 6 meses es ineficaz).
  3. Art. 81.7 in fine: formalizar el deber de abonar los gastos de la garantía aportada cuando se paga en período voluntario sin suspensión.
  4. Art. 81.6.e (línea 2450): precisar que los 18 meses son duración total (o exponer en `Criterios` con `Caso:`/`Fuente:`).
  5. Art. 65.2.f (líneas 1565–1570): precisar/modelar que la excepción de impago justificado alcanza solo a la parte de cuotas repercutidas impagadas (no a la totalidad de la deuda).
  6. Art. 56.3 (líneas 645–650): añadir nota `Interpretación:` con `Caso:`/`Fuente:` para «y no más de lo necesario».

## Auditoría 13 — `DelitoFiscalYAyudasEstado.lean` (arts. 250–271 LGT)
- **Hilo Legálitas:** `dcd06740-2ab1-443e-a7e3-28768de46b21` (5 rondas con casos concretos: IVA 2022 180.000 € LVD + absolución sin dolo; ayudas de Estado Canarias 2011 + 2 réplicas adversariales)
- **Veredicto:** `CORREGIR` (sin errores de cifras; 5 ajustes puntuales)
- **Contraste verificado:** 254.1 irrecurribilidad LVD ✓; 255 no paralización salvo juez penal ✓; 250.2 párr. 4 sancionador tras absolución ✓; 262 10 años desde efectos ayuda ✓; 264 depósito Caja General ✓; 268/271 plazos 6/4/3/2 meses ✓.
- **Defectos a corregir:**
  1. Líneas 1623–1637 (art. 257.2.c): añadir `revisionTrasRetroaccion2572c := .tituloV` y teorema enlazado con la prohibición de impugnar hechos probados.
  2. Línea 1489 (art. 257.2.b): exigir `r.firmeza = true` antes de `.anulacionConDevolucion` (y `hfirmeza` en `la_inexistencia_anula_la_liquidacion`).
  3. Líneas 1468–1510 (art. 257.2.a): añadir liquidación de intereses/recargos y traslado del acuerdo de modificación al Tribunal/partes (o listar en «No formalizado»).
  4. Líneas 54–56, 1426 (art. 256): añadir `revisionDeLosActosDeRecaudacion256 := .tituloV`.
  5. Líneas 2717–2720: suprimir o reformular el teorema tautológico `el_2711_remite_a_la_no_caducidad`.

## Auditoría 10 — `ObligadosYResponsables.lean` (arts. 35–48 LGT)
- **Hilo Legálitas:** `4a2795ec-69bd-45e4-8da2-b3285c88a65d` (3 rondas con 6 casos concretos + réplica adversarial donde Legálitas rectificó 6 citas y 4 errores de fondo)
- **Veredicto:** `CORREGIR` (módulo sólido; superó a Legálitas en todos los puntos frente al BOE; 3 ajustes acotados)
- **Contraste verificado:** 39.1 sanciones nunca y responsable solo si notificado antes ✓; 40.1/40.5 sucesión sociedades ✓; 41.4 reducciones 30 %+40 % y exclusión 42.2 ✓; 42.1.c sucesión actividad/certificado/concurso ✓; 43.1.a/b y 43.2 25 % ✓; 35.7 división ✓.
- **Defectos a corregir:**
  1. Art. 41.3 párr. 2º (líneas 1479, 1490, 1501): modelar (o acotar y declarar) el inicio del período ejecutivo y exigencia de recargos e intereses si transcurre el plazo voluntario concedido al responsable sin ingresar.
  2. Docstring línea 2105: corregir «elementos aislados» por «explotación o actividad económica».
  3. Línea 218: valorar invertir `limiteArt40Unico := true` (tope único de 65.000 € por sucesor) reforzando la `Fuente:` y añadir ejemplo compuesto 43.1.a + 41.4 (10.000 € → 4.200 €).
