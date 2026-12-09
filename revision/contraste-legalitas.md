# Contraste jurídico con la IA de Legálitas (Constitución Española)

Registro artículo a artículo de las auditorías atómicas realizadas con subagentes DeepSeek V4.1 Flash
en debate adversarial con el asistente de IA de Legálitas (solo asistente IA, sin intervención de
abogados humanos), contrastando cada respuesta y cada cita contra el BOE (`fuentes/es/`), las
Sinopsis del Congreso y la jurisprudencia verificada del Tribunal Constitucional.

> **Criterio de fuentes:** Las respuestas de la IA de Legálitas sirven como contraste externo y
> generador de objeciones, no como fuente jurídica primaria (`AGENTS.md`, regla 3). Cada conclusión
> incorporada a Lean o mantenida en el modelo se respalda en el texto oficial y doctrina verificada.

---

## Artículos auditados

### Arts. 1 y 2 — Soberanía nacional y unidad vs. autonomía (`LeyEspanola/CE/TituloPreliminar.lean`)
- **Hilo Legálitas:** `9c776731-9923-47e8-9f6d-365f8e14b5f5`
- **Veredicto:** `CORREGIR` → aplicado en commit `a1e787b`.
- **Justificación:** Legálitas confirmó que la doctrina está zanjada (SSTC 4/1981 FJ 3, 42/2014 FJ 3 y 114/2017) y que la prohibición alcanza también a la atribución de soberanía al «pueblo de» una Comunidad Autónoma. Se eliminó `Criterios.laAutonomiaNoComprendeLaSoberania` (no es bifurcación abierta según la regla 3) y se añadió `Titular.puebloDeComunidad`.

### Art. 21.2 — Manifestaciones, comunicación previa y prohibición (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `0b13d4cb-750a-4143-a287-22fb6a8332ab`
- **Veredicto:** `MANTENER` lógica (`comunicacionPreviaEsPresupuestoDeLaProhibicion := false`) / docstrings pulidos en `7180b97`.
- **Justificación:** Confirmado que (a) la falta de comunicación previa por sí sola no permite prohibir ni disolver una manifestación pacífica (LO 9/1983 arts. 5 y 10) y (b) si existen razones fundadas de alteración del orden público con peligro para personas o bienes, la ausencia de comunicación no impide a la autoridad prohibirla («sólo podrá prohibirlas…», art. 21.2 CE). Durante el debate se descartaron citas inexactas de la IA al art. 10 LO 9/1983 y art. 36.10 LO 4/2015.

### Art. 39 — Familia y eficacia de los principios rectores (`LeyEspanola/CE/TituloI/Capitulo3.lean`)
- **Hilo Legálitas:** `9c849867-0373-4eb1-a937-9477d4146b1d`
- **Veredicto:** `MANTENER` lógica (`losPrincipiosImponenObligaciones := true`) / docstring acotado en `a1e787b`.
- **Justificación:** Respaldado por las SSTC 138/2005 FJ 4 y 273/2005 y la Sinopsis del art. 39: el art. 53.3 limita la alegación directa ante la jurisdicción ordinaria, pero el art. 39.2 sí impone un mandato constitucional al legislador (p. ej. posibilitar la investigación de la paternidad). Se corrigió el docstring del criterio para aclarar que solo afecta al art. 39.2 (no a los arts. 41, 49 y 51).

### Art. 60 — Tutela del Rey menor (`LeyEspanola/CE/TituloII.lean`)
- **Hilo Legálitas:** `a58569b2-4c62-42d8-a7a2-c1d91bca51bf`
- **Veredicto:** `MANTENER` (`testamentarioInvalidoCuentaComoNoNombrado := true`).
- **Justificación:** Legálitas coincidió con el modelo: si el tutor testamentario designado por el Rey difunto no reúne los requisitos del art. 60.1 (mayor de edad y español de nacimiento), el nombramiento se tiene por no realizado y el llamamiento pasa al padre o la madre mientras permanezcan viudos, antes de acudir a las Cortes Generales.

### Art. 86.2 — Plazo de treinta días para convalidar decretos-leyes (`LeyEspanola/CE/TituloIII/Leyes.lean`)
- **Hilos Legálitas:** `c4517537-095d-4fd3-ad27-4389c557ded5` y `2aa0e651-cb7f-4b54-982a-7e8161737824`
- **Veredicto:** `CORREGIR` → días naturales por defecto en `6420482`, docstrings pulidos en `7180b97`.
- **Justificación:** Legálitas mantuvo (incluso tras réplica con RC arts. 90.1 y 151.1) que el plazo de 30 días del art. 86.2 CE se computa en **días naturales** por su naturaleza constitucional de caducidad, ya que la regla de días hábiles del art. 90.1 RC rige para plazos reglamentarios y un reglamento no puede ampliar un plazo constitucional. El modelo fija `Calendario.naturales` por defecto y conserva `Calendario.conFinesDeSemana` como parámetro explícito. (Se descartó la cita errónea de Legálitas a la STC 6/1983).

### Art. 94.1.c — Tratados internacionales y derechos del Título I (`LeyEspanola/CE/TituloIII/Tratados.lean`)
- **Hilos Legálitas:** `2aa0e651-cb7f-4b54-982a-7e8161737824` y `980208bc-6ef1-4c76-8170-2cc76de50348`
- **Veredicto:** `MANTENER` lógica (`tituloIEnteroEnLaAutorizacionPrevia := false`) / docstring reforzado.
- **Justificación:** La fórmula «derechos y deberes fundamentales establecidos en el Título I» reproduce la rúbrica del Título I: cubre los Capítulos I y II (arts. 11–38), porque reducirla a la Sección 1.ª (arts. 15–29) vaciaría de contenido la palabra «deberes» y cuando la CE se ciñe a una sección la nombra (arts. 53.2 y 168.1). La lectura amplia (Título I entero) permanece parametrizada.

### Art. 97 — Potestad reglamentaria e ilegalidad (`LeyEspanola/CE/TituloIV.lean`)
- **Hilo Legálitas:** `583db353-fc1e-44bf-80ba-e773fd6994ba`
- **Veredicto:** `CORREGIR` → aplicado en `f136a93`.
- **Justificación:** Legálitas confirmó que una disposición reglamentaria ilegal es nula de pleno derecho `ab initio` (art. 47.2 Ley 39/2015), pero que esa regla **no** alcanza a los actos singulares de la función ejecutiva: sin causa tasada del art. 47.1, el acto singular ilegal es anulable (art. 48.1) y se presume válido hasta su anulación (art. 39.1). El modelo pasa a distinguir `esDisposicion` en `Actuacion`.

### Art. 102 — Responsabilidad penal del Gobierno (`LeyEspanola/CE/TituloIV.lean`)
- **Hilo Legálitas:** `5a591579-9908-4eea-ac76-9e33fecfe1e1`
- **Veredicto:** `MANTENER` lógica (`elIncisoAlcanzaTambienALaTraicion := true`) / `Fuente:` corregida en `a1e787b`.
- **Justificación:** Tanto Legálitas como la Sinopsis del art. 102 coinciden en que el inciso «en el ejercicio de sus funciones» califica a ambos supuestos (traición y delitos contra la seguridad del Estado) y que el fuero del 102.1 cesa al dejar el cargo. Se corrigió la `Fuente:` que afirmaba erróneamente que la Sinopsis no trataba el inciso.

### Art. 103.3 — Estatuto de los funcionarios públicos y decreto-ley (`LeyEspanola/CE/TituloIV.lean`)
- **Hilo Legálitas:** `f30b89dc-779b-4aba-942f-c51e113292c7`
- **Veredicto:** `MANTENER` lógica (`decretoLeySatisfaceLaReservaDelArt103_3 := true`) / docstrings corregidos en `a1e787b`.
- **Justificación:** La reserva del 103.3 se satisface con rango de ley (incluido decreto legislativo, como el EBEP RDLeg 5/2015, y decreto-ley con los límites materiales del art. 86.1 comprobados en `Leyes.lean`). Se corrigieron los docstrings que atribuían erróneamente reserva de ley orgánica al art. 103.3 en lugar de remitir el límite de sindicación al art. 86.1/28.1 en `Leyes.lean`.

### Art. 111.1 — Interpelaciones y tiempo mínimo semanal (`LeyEspanola/CE/TituloV.lean`)
- **Hilo Legálitas:** `9f6c7255-0745-4b26-97d6-e18f72a6d4e9`
- **Veredicto:** `MANTENER` lógica (`tiempoPorSesionSatisfaceElMinimoSemanal := true`) / docstrings ampliados.
- **Justificación:** Aunque Legálitas objetó que un mínimo por sesión no equivale a mínimo semanal, la Sinopsis oficial del art. 111 da expresamente por cumplido el mandato constitucional con las fórmulas del art. 191 RC y art. 165 RS. Sí se incorporó el hallazgo real de la réplica: el art. 165 RS reserva los 60 minutos solo «al desarrollo de preguntas» y no a las interpelaciones (arts. 170–174 RS), registrado ahora como `Simplificación:`.

### Art. 116.2 — Prórroga del estado de alarma (`LeyEspanola/CE/TituloV.lean`)
- **Hilos Legálitas:** `2aa0e651-cb7f-4b54-982a-7e8161737824` y `69e9e9c3-952f-4088-b95f-c74590e9d406`
- **Veredicto:** `CORREGIR` → aplicado en `7180b97`; requisito de la terminación anticipada revertido en la auditoría de cierre (T19).
- **Justificación:** Contrastado con el texto oficial de la STC 183/2021 (FJ 8) y la LO 4/1981 art. 6.2: no hay tope constitucional de 15 días por prórroga (Legálitas rectificó al ser confrontada), pero el Congreso **sí** debe fijar el alcance y las condiciones de la prórroga (`alcanceYCondicionesDelCongreso = true` añadido a `ProrrogaAlarma.Conforme`). Se corrigió además el error de hecho del ejemplo (la prórroga de 6 meses fue el RD 956/2020, de 3 de noviembre, no el RD 926/2020).
  **Revertido en parte (T19):** se elimina de `ProrrogaAlarma.Conforme` el requisito `terminacionAlArbitrioDelGobierno = false`, que no se sostiene. La STC 183/2021, FJ 8.C.b y 8.D.b, no hace de la terminación anticipada un requisito de la autorización —su reproche a la prórroga del RD 956/2020 fue no haber fijado el alcance y las condiciones—, y la LO 4/1981 admite expresamente que el Gobierno ponga fin al estado antes de su plazo (art. 15.2, dando cuenta inmediatamente al Congreso), con el límite material de que las medidas y la duración sean «las estrictamente indispensables» y proporcionadas (art. 1.2). Se mantiene `alcanceYCondicionesDelCongreso = true`, que es lo que la STC exige; el teorema `prorroga_al_arbitrio_del_gobierno_no_procede` se sustituye por un ejemplo de prórroga conforme.

### Art. 124.3 — Estatuto Orgánico del Ministerio Fiscal (`LeyEspanola/CE/TituloVI.lean`)
- **Hilos Legálitas:** `17d739c4-96ee-4871-a4b9-457e4fc875c1` y `a5834d27-c6c7-4828-9822-e49d3e554569`
- **Veredicto:** `CORREGIR` → aplicado en `7180b97`.
- **Justificación:** La Ley 50/1981 (EOMF) es ley ordinaria, no orgánica, y el art. 82.1 CE solo excluye de delegación legislativa las materias del art. 81; por tanto, el **decreto legislativo** sí puede regular el EOMF (añadido a `RegulaEstatutoFiscal`). Para el decreto-ley se mantiene el criterio en `false` por defecto (sin precedentes de reforma del EOMF por RDL; STC 60/1986 FJ 2).

### Art. 131.2 — Proyectos de planificación y previsiones autonómicas (`LeyEspanola/CE/TituloVII.lean`)
- **Hilos Legálitas:** `17d739c4-96ee-4871-a4b9-457e4fc875c1` y `3ed5a753-f93d-4e97-b192-64e4ec3ad9ae`
- **Veredicto:** `MANTENER` lógica (`previsionesAutonomicasVinculan := false`) / docstring pulido en `7180b97`.
- **Justificación:** Las previsiones autonómicas no vinculan el contenido del proyecto de ley del Gobierno, y tras debatir con Legálitas quedó confirmado que no existe deber judicializable de motivación para proyectos de ley (se descartaron las citas inexactas de la IA a SSTC 6/1982 FJ 4 y 11/1981 FJ 10). Se precisó el docstring para aclarar que el grado intermedio de ponderación política no se formaliza como predicado.

### Art. 135.4 — Superación de límites de déficit y deuda (`LeyEspanola/CE/TituloVII.lean`)
- **Hilos Legálitas:** `03abfd0a-f7a5-4f1e-9eb4-c0d8ec5648d7`, `17d739c4-96ee-4871-a4b9-457e4fc875c1` y `e45a09d3-c060-4ab2-9f57-ead894c6122f`
- **Veredicto:** `MANTENER` bifurcación con `false` por defecto (`6420482`) + tests de `perjuicioConsiderable` añadidos en `7180b97`.
- **Justificación:** La redacción literal del art. 135.4 CE (reforma de 2011) y la Sinopsis del art. 135 vinculan «que escapen al control del Estado y perjudiquen considerablemente…» a las «situaciones de emergencia extraordinaria», y el art. 11.3 LO 2/2012 reproduce prácticamente la misma fórmula sin zanjar el debate entre lectura literal (`false`) y finalista (`true`). Ambas lecturas permanecen comprobables en `Criterios`, con cobertura completa en ambos ejes (`escapaAlControlDelEstado` y `perjuicioConsiderable`).

### Art. 149.3 — Cláusula de supletoriedad del derecho estatal (`LeyEspanola/CE/TituloVIII.lean`)
- **Hilo Legálitas:** `60919d46-3a9b-4efd-b275-e622ce453a8b`
- **Veredicto:** `CORREGIR` → aplicado en `a1e787b`.
- **Justificación:** El contraste permitió separar dos nociones que estaban fundidas en un solo booleano: (1) **rama competencial** (`estadoPuedeDictarDerechoSupletorio`, con `false` por defecto): el Estado no puede dictar nuevas normas supletorias en materias exclusivas autonómicas sin título propio (SSTC 118/1996 y 61/1997); (2) **rama aplicativa** (`derechoEstatalSupletorio := true`): el derecho estatal preexistente y válido (CC, LEC, LRJSP) sí se aplica supletoriamente como cláusula de cierre (STC 147/1991 FJ 7).

### Art. 161.2 — Suspensión por impugnación del Gobierno (`LeyEspanola/CE/TituloIX.lean`)
- **Hilo Legálitas:** `0597933e-b00f-47d8-8459-97a32ef69f7c`
- **Veredicto:** `CORREGIR` → aplicado en `a1e787b`.
- **Justificación:** Detectado error real en `ImpugnacionDelGobierno.SuspensionVigente`: exigía `ratificadaPorElTribunal = true`, lo que dejaba sin suspensión el periodo de 5 meses previo al auto del TC. Corregido conforme al art. 161.2 CE y arts. 64.2 y 77 LOTC: la suspensión nace con la comunicación de la impugnación y sigue vigente mientras no la levante un auto (`levantadaPorElTribunal = false`).

### Art. 164.1 — Efectos frente a todos y publicación en el BOE (`LeyEspanola/CE/TituloIX.lean`)
- **Hilos Legálitas:** `17d739c4-96ee-4871-a4b9-457e4fc875c1` y `f0b63026-d326-49c9-8a34-eca16d8bdf09`
- **Veredicto:** `CORREGIR` → aplicado en `7180b97`.
- **Justificación:** Detectado error real en `Sentencia.EfectosFrenteATodos`: no exigía publicación en el BOE. Corregido exigiendo `publicadaEnElBoletinOficial = true` (LOTC arts. 38.1 y 86.2), manteniendo la separación respecto a `CosaJuzgada` (día siguiente de la publicación, art. 164.1 CE). (Se descartó la tesis errónea de Legálitas de que la LOTC «prevalece» jerárquicamente sobre la CE).

### Art. 11 — Nacionalidad y doble nacionalidad (`LeyEspanola/CE/TituloI/Capitulo1.lean`)
- **Hilo Legálitas:** `edb1af31-ef34-49a8-a18f-d2731c7d4828`
- **Veredicto:** `MANTENER`.
- **Justificación:** Confirmado tras réplica que la reserva del 11.1 es de ley ordinaria (Sinopsis art. 11), la pérdida del 11.2 alcanza solo a no originarios (CC art. 25.1) y la conservación del 11.3 no requiere tratado bilateral para países iberoamericanos o de particular vinculación (CC art. 24.1 p. 2.º).

### Art. 13 — Extranjeros, sufragio municipal y extradición (`LeyEspanola/CE/TituloI/Capitulo1.lean`)
- **Hilo Legálitas:** `c3710a85-72e5-4950-9a3c-bae55ddabffd`
- **Veredicto:** `MANTENER` lógica (13.1, 13.3, 13.4) / ejemplo de 13.2 corregido.
- **Justificación:** Confirmadas las reglas de 13.1 (criterio parametrizado), 13.3 (reciprocidad acumulativa y exclusión categórica del terrorismo, Ley 4/1985 arts. 1 y 4.1.º) y 13.4. En 13.2 se corrigió el escenario de ejemplo porque la LOREG art. 177.1.a ata el sufragio pasivo del no comunitario a un tratado, no a una ley sola.

### Art. 14 — Igualdad ante la ley y no discriminación (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `776c4c91-d994-4575-85c5-88b77470162b`
- **Veredicto:** `CORREGIR` titularidad / `MANTENER` criterio de justificación objetiva.
- **Justificación:** Confirmado el test de justificación objetiva y razonable en motivos enumerados (`motivoEnumeradoAdmiteJustificacion := true`). Se corrigió `igualdad.titular` de `.espanoles` a `.todos` conforme a la STC 107/1984 FJ 2 (leída con el art. 13.1 CE), actualizando `derechos_reservados_a_espanoles` y `AdversarialesA.lean`.

### Art. 20 — Libertad de expresión, censura previa y secuestro (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `76d17b6b-427c-49ca-a7ca-b61939daeed8`
- **Veredicto:** `CORREGIR`.
- **Justificación:** La censura previa del 20.2 es el examen previo del contenido, no toda medida anterior a la difusión: bajo estado de excepción, la suspensión gubernativa sin examen previo del contenido no es censura previa (LO 4/1981 art. 21.2). Asimismo, el secuestro del 20.5 admite intervención gubernativa cuando el Congreso ha suspendido el 20.5 conforme al art. 55.1 y LO 4/1981 art. 21.1 (`Secuestro.suspensionDel205Acordada`), eliminando la contradicción con `Capitulo5.lean`.

### Art. 24 — Tutela judicial efectiva y garantías procesales (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `470771dc-db3a-4c8b-9f47-f95455125779`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Exigir presunción de inocencia, no declarar contra sí mismo, no confesarse culpable e información de la acusación en procesos civiles contradecía las SSTC 110/1984, 197/1995 y 225/1988. Se introdujo `TipoProceso` (`.sancionador` / `.noSancionador`) separando `garantiasComunes` (STC 13/1981) de `garantiasSancionadoras`, y se precisó que el deber de colaborar con los jueces nace del art. 118 CE (dispensa en LECrim art. 416).

### Art. 25 — Legalidad sancionadora y prohibición de privación de libertad administrativa (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `0b833a1d-4452-4cd0-9d2a-10017d134a9d`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Añadido `tipificadaPorLey` en `HechoSancionable` (art. 25.1) conforme a las SSTC 133/1987 FJ 4 y 101/1988 FJ 3 (un reglamento no puede tipificar infracciones). Corregida la frase inexacta sobre la exclusión militar del 25.3 (se sigue *a sensu contrario* de «Administración civil») y precisada la distinción frente al arresto penal (STC 19/1988).

### Art. 41 — Seguridad Social como garantía institucional (`LeyEspanola/CE/TituloI/Capitulo3.lean`)
- **Hilo Legálitas:** `6b503be7-6b29-4b6c-83c0-f436e958cb63`
- **Veredicto:** `CORREGIR` (teorema y citas) / `MANTENER` valor por defecto.
- **Justificación:** Respaldado por STC 91/2019 FJ 5, STC 32/1981 FJ 3 («núcleo o reducto indisponible») y SSTC 26/1987 FJ 4 y 76/1988 FJ 4 («en términos recognoscibles»). Se explicitó el criterio en `el_regimen_publico_es_indisponible` (reglas 9 y 10) y se añadió la `Simplificación:` de que el predicado comprueba subsistencia formal del régimen público.

### Art. 53 — Garantías de derechos y amparo (`LeyEspanola/CE/TituloI/Capitulo4.lean`)
- **Hilo Legálitas:** `8b6c21d4-edaf-48ae-9446-01aa575fd546`
- **Veredicto:** `CORREGIR` (53.1) / `MANTENER` (53.2 y 53.3).
- **Justificación:** El límite de «aspecto parcial» (STC 111/1983) rige solo para el decreto-ley (art. 86.1), no para el decreto legislativo (p. ej. RDLeg 7/2015 Ley del Suelo sobre propiedad del art. 33) ni para la ley autonómica en la Sección 2.ª. Corregido `Regulacion.Valida` para limitar `aspectoParcial` exclusivamente a `.decretoLey`. Confirmados 53.2 (amparo = 14–29 + 30.2, LOTC 41.1) y 53.3.

### Art. 59 — Regencia (`LeyEspanola/CE/TituloII.lean`)
- **Hilo Legálitas:** `5d71935a-4b03-4a08-87e1-e971e9fb88a8`
- **Veredicto:** `CORREGIR`.
- **Justificación:** `RegenciaPorLasCortes.Conforme` (art. 59.3) no comprobaba los requisitos del art. 59.4 (español y mayor de edad). Se sustituyó `numeroDeRegentes : Nat` por `regentes : List Persona` verificando `∀ p ∈ r.regentes, PuedeEjercerLaRegencia p`, y se aclaró que `madreAntesQueElPadre := false` es convención del modelo y no preferencia del texto.

### Art. 68 — Congreso de los Diputados (`LeyEspanola/CE/TituloIII/Camaras.lean`)
- **Hilo Legálitas:** `0a2f03c7-230e-40af-b71c-6b71dbe13213`
- **Veredicto:** `CORREGIR` (68.6) / `MANTENER` (68.1–68.5).
- **Justificación:** Confirmados 300–400 Diputados, circunscripción provincial, Ceuta/Melilla, proporcionalidad y mandato de 4 años. En el 68.6 se cambió `c.elecciones ≤ c.convocatoria` a `<` («días siguientes»), se añadieron docstrings con RC art. 1 y LOREG arts. 42.1–42.2 y se añadió `CalendarioElectoral.ConformeALaLeyElectoral` (día 54.º).

### Art. 79 — Quórum, mayorías y voto telemático (`LeyEspanola/Nucleo/Quorum.lean`, `LeyEspanola/CE/TituloIII/Camaras.lean`)
- **Hilo Legálitas:** `92164ecc-64c0-4e04-89c7-9260a972f04e`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Confirmado `abstencionesCuentanEnContra := false` (RC 79.1, RS 93.1). Corregido `ConQuorumConAutorizados` para exigir `v.presentes + autorizadosPorLaMesa ≤ v.miembros` (antes admitía 351 en 350 escaños) y conectado a `Acuerdo.Valido` (RC 79.3 / RS 93.3); documentada la doctrina de SSTC 19/2019, 65/2022 y 86/2024 en `VotoEmitido`.

### Art. 86.1 — Límites materiales del decreto-ley (`LeyEspanola/CE/TituloIII/Leyes.lean`)
- **Hilo Legálitas:** `c88926ca-b3fa-4723-8a10-81d67b9d71fa`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Confirmado `tituloIEnteroEnElDecretoLey := true` + exigencia de regulación general (STC 111/1983 FJ 8). Se eliminó el veto automático por mera mención de un artículo del Título VIII (como arts. 140 o 142) en `AfectaAlRegimenAutonomico`, dejándolo en `a.regimenAutonomico = true` (delimitación directa y positiva de competencias) y sustituyendo citas erróneas por SSTC 18/2016 FJ 6 b) y 81/2015 FJ 6 b).

### Art. 98 — Composición y estatuto del Gobierno (`LeyEspanola/CE/TituloIV.lean`)
- **Hilo Legálitas:** `3d3debca-72c8-4a1a-94a1-9d943083ba5f`
- **Veredicto:** `CORREGIR` (98.4) / `MANTENER` (98.1–98.3).
- **Justificación:** Confirmados Vicepresidentes potestativos (98.1, Ley 50/1997 art. 1.2) e incompatibilidades categóricas (98.3, Ley 50/1997 art. 14.1). En el 98.4, `ReservaEstatutoMiembros` admitía ley autonómica y Estatuto de Autonomía para regular el estatuto de los miembros del Gobierno de la Nación; corregido excluyendo `.leyAutonomica` y `.estatutoAutonomia`.

### Art. 99 — Investidura y disolución (`LeyEspanola/CE/TituloIV.lean`)
- **Hilo Legálitas:** `d45edd10-6e8b-488a-8bfc-2c03988433de`
- **Veredicto:** `MANTENER`.
- **Justificación:** Confirmado plazo mínimo de 48 horas en la segunda votación (Sinopsis art. 99, legislaturas I–XIV), imposibilidad de disolver sin primera votación y cómputo de 2 meses de fecha a fecha + disolución al día siguiente (`fin < hoy`, confirmado por RD 184/2016 de 3 de mayo tras primera votación de 2 de marzo de 2016).

### Art. 105 — Audiencia, archivos y procedimiento administrativo (`LeyEspanola/CE/TituloIV.lean`)
- **Hilo Legálitas:** `f4ee2a52-5a27-43e3-a2a9-4bcd2178d253`
- **Veredicto:** `MANTENER` lógica / `Fuente:` corregida.
- **Justificación:** Confirmado `decretoLeySatisfaceLaReservaDelArt105 := true` (reserva relativa de ley, con límite de intimidad del 105.b operado vía art. 86.1 en `Leyes.lean`). Corregida la cita de la STC 110/2018 FJ 4 (con STC 55/2018 FJ 6 c)).

### Art. 117 — Poder Judicial y jurisdicción militar (`LeyEspanola/CE/TituloVI.lean`)
- **Hilo Legálitas:** `f8a290f0-7bc8-4186-9678-66e1ae384089`
- **Veredicto:** `MANTENER` lógica / remisión del docstring corregida.
- **Justificación:** Confirmados ámbito estrictamente castrense (STC 60/1991, LOPJ 3.2, LO 5/2005 art. 14), delimitación por el Congreso en estado de sitio y prohibición de tribunales de excepción (117.6). Corregida la remisión errónea del docstring de `AdministraJusticia` (el art. 117.5 es unidad jurisdiccional, no independencia).

### Art. 122 — LOPJ y Consejo General del Poder Judicial (`LeyEspanola/CE/TituloVI.lean`)
- **Hilo Legálitas:** `77a05968-d763-4f1c-bd34-366f2309782f`
- **Veredicto:** `MANTENER` lógica / docstring precisado.
- **Justificación:** Confirmados el 3/5 constitucional solo para los 8 juristas (extendido a los 12 judiciales por LOPJ 567.2) y la naturaleza de órgano de gobierno (STC 108/1986). Precisado el docstring con el requisito de aval de 25 compañeros o una asociación judicial (LOPJ art. 574.1).

### Art. 132 — Dominio público y Patrimonio del Estado (`LeyEspanola/CE/TituloVII.lean`)
- **Hilo Legálitas:** `25e1413b-d1e1-4d58-b1e9-00b1c3efe351`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Confirmados 132.1 (SSTC 166/1998 y 201/1998) y bienes demaniales directos del 132.2 (STC 149/1991). Renombrado `determinadoPorLey` a `determinadoPorLeyEstatal` (una ley autonómica crea demanio autonómico, no estatal) y aclarada la convención de ley formal del 132.3.

### Art. 159 — Composición y renovación del Tribunal Constitucional (`LeyEspanola/CE/TituloIX.lean`)
- **Hilo Legálitas:** `ea04289f-6eaa-4174-80c0-197ab3b070aa`
- **Veredicto:** `MANTENER`.
- **Justificación:** Confirmados cupo del Senado (la propuesta autonómica es LOTC 16.1, no CE 159.1), renovación por tercios cada 3 años, incompatibilidades mínimas abiertas (LOTC 19.1) y cómputo de 3/5 del CGPJ sobre 21 miembros (LOPJ 599.1.1.ª, STC 191/2016).

### Art. 162 — Legitimación ante el Tribunal Constitucional (`LeyEspanola/Nucleo/TribunalConstitucional.lean`, `LeyEspanola/CE/TituloIX.lean`)
- **Hilo Legálitas:** `85ed03f0-301b-4521-afdc-fb8206c465dc`
- **Veredicto:** `MANTENER` lógica / docstrings corregidos.
- **Justificación:** Confirmados legitimación de 50 diputados/senadores, acuerdo previo de ejecutivo y Asamblea autonómicos (LOTC 32.2) y amparo del 162.1.b. Corregido el docstring precisando que «en su caso» califica solo a las Asambleas y que el Estatuto de Aragón (LO 5/2007 art. 57) sí regula la legitimación.

### Art. 168 — Reforma constitucional agravada (`LeyEspanola/CE/TituloX.lean`)
- **Hilo Legálitas:** `8050f1cd-acf1-4909-8993-f7f7db5e7070`
- **Veredicto:** `MANTENER`.
- **Justificación:** Confirmados el criterio parametrizado sobre la reforma del propio art. 168 (`reformaDel168PorEl168 := false` por lectura literal con laguna documentada), doble aprobación por 2/3, disolución, referéndum obligatorio y límites del art. 169.

### Art. 15 — Vida, integridad y abolición de la pena de muerte (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `925b5817-2aac-48a3-9322-3819e33e1487`
- **Veredicto:** `CORREGIR`.
- **Justificación:** `PenaDeMuerte.admisible` es fiel al tenor constitucional («salvo lo que puedan disponer las leyes penales militares para tiempos de guerra»), pero el registro omitía que la LO 11/1995 (y el Protocolo n.º 13 CEDH) la abolió también en tiempos de guerra. Se mantuvo `admisible` y se añadió la segunda capa `PenaDeMuerte.vigente` con `penaDeMuerteMilitarAbolidaPorLey` y teorema `no_hay_pena_de_muerte_vigente`.

### Art. 16 — Libertad ideológica, religiosa y de culto (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `0b766247-0bf4-4b28-a626-caf46702814d`
- **Veredicto:** `MANTENER`.
- **Justificación:** Confirmados la cláusula de orden público protegido por la ley (16.1), la prohibición de obligar a declarar sobre ideología, religión o creencias (16.2) y la aconfesionalidad con relaciones de cooperación con las confesiones (16.3, LO 7/1980).

### Art. 17 — Libertad personal, detención preventiva y habeas corpus (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `30da67bc-2c63-4540-a064-b701550f8daa`
- **Veredicto:** `CORREGIR`.
- **Justificación:** El modelo trataba las 72 horas del 17.2 como tope absoluto sin excepción, contradiciendo la prórroga de hasta 48 horas por investigación de bandas armadas o terrorismo (art. 55.2 CE y art. 520 bis LECrim, con solicitud en las primeras 48 h y autorización judicial en las 24 h siguientes; Sinopsis art. 17 y STC 182/2015 FJ 3). Se añadió `ProrrogaTerrorista` y `horasProrrogadas` manteniendo «tiempo estrictamente necesario» y habeas corpus (LO 6/1984).

### Art. 18 — Honor, intimidad, domicilio y secreto de comunicaciones (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `3c2af683-1863-48ca-b616-49499423d6db`
- **Veredicto:** `MANTENER` lógica / docstrings reforzados.
- **Justificación:** Confirmadas las reglas de inviolabilidad del domicilio (consentimiento, resolución judicial o flagrante delito, 18.2) y secreto de las comunicaciones (resolución judicial, 18.3), incorporando la doctrina verificada de la STC 49/1999 FJ 11 en los docstrings.

### Art. 28 — Libertad sindical y derecho de huelga (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `7c299dab-4b90-483f-8ee5-66e07089517f`
- **Veredicto:** `CORREGIR`.
- **Justificación:** `RegulacionDeLaHuelga` no exigía ley estatal orgánica y permitía que una ley autonómica regulara el derecho de huelga, contra el art. 81.1 CE y la STC 11/1981 FJ 18. Se añadió `EsLeyEstatal` al predicado y la documentación de soporte.

### Art. 31 — Sistema tributario y prestaciones patrimoniales públicas (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `021b6eb8-6da9-40cb-ab49-e1e2d5693892`
- **Veredicto:** `CORREGIR`.
- **Justificación:** La reserva relativa del art. 31.3 exige que la ley fije los elementos esenciales de la prestación patrimonial pública (no basta una habilitación reglamentaria en blanco; SSTC 221/1992 y 185/1995). Se añadió `leyFijaLosElementosEsenciales` y el teorema `prestacion_sin_elementos_esenciales`.

### Art. 33 — Propiedad privada, función social y expropiación (`LeyEspanola/CE/TituloI/Capitulo2.lean`)
- **Hilo Legálitas:** `55e555f6-550d-4736-8941-419e60de20db`
- **Veredicto:** `MANTENER` lógica / docstrings reforzados.
- **Justificación:** Confirmado que el art. 33.3 no impone constitucionalmente el pago *previo* de la indemnización (STC 166/1986 FJ 13, expropiaciones urgentes y legislativas) y que la exigencia de causa justificada de utilidad pública o interés social, correspondiente indemnización y conformidad con la ley está correctamente formalizada.

### Art. 55 — Suspensión de derechos (`LeyEspanola/CE/TituloI/Capitulo5.lean`, `LeyEspanola/CE/Integracion.lean`)
- **Hilo Legálitas:** `8093ff1a-93bd-4523-978e-14f2040ea970`
- **Veredicto:** `CORREGIR` (55.1) / `MANTENER` (55.2 y alarma).
- **Justificación:** Confirmada la lista del 55.1, que el estado de alarma no suspende derechos (SSTC 148/2021 y 183/2021) y la suspensión individual del 55.2. Corregido `incluye17_3` → `es17_3`: el código anterior impedía suspender `{ articulo := 17 }` (apartado `none`) en estado de excepción, cuando solo queda excluido el art. 17.3.

### Arts. 64 y 65 — Refrendo de los actos del Rey y Casa del Rey (`LeyEspanola/CE/TituloII.lean`)
- **Hilo Legálitas:** `70e5828f-f033-4603-bba8-b172a6923854`
- **Veredicto:** `CORREGIR` (64.1) / `MANTENER` (56.3 y 65).
- **Justificación:** Confirmados la lista cerrada del Presidente del Congreso (arts. 99.1, 99.3 y 99.5), la exención única del art. 65.2 y el refrendo de la distribución del 65.1. Corregido `refrendantesValidos`: antes permitía que un Ministro competente refrendara `.disolverCortes` (art. 115.1, «bajo su exclusiva responsabilidad») y `.convocarReferendum` (art. 92.2), restringidos ahora a `[.presidenteDelGobierno]`.

### Arts. 66 y 67 — Cortes Generales e inviolabilidad/incompatibilidades (`LeyEspanola/CE/TituloIII/Camaras.lean`)
- **Hilo Legálitas:** `beb3e4dc-d3c7-4788-88eb-7bf37c595d9c`
- **Veredicto:** `MANTENER` lógica / docstrings reforzados.
- **Justificación:** Confirmadas la prohibición de doble pertenencia y acumulación de actas autonómicas para Diputados (67.1) y la prohibición de mandato imperativo (67.2), precisando los docstrings con la Sinopsis y la LOREG.

### Art. 69 — Composición del Senado (`LeyEspanola/CE/TituloIII/Camaras.lean`)
- **Hilo Legálitas:** `79ca0691-456a-427d-87e4-34fd77f3ddd0`
- **Veredicto:** `MANTENER` lógica / docstrings precisados.
- **Justificación:** Confirmada la composición provincial, insular (incluyendo la reforma de 2026 de Ibiza y Formentera en el 69.3), Ceuta/Melilla y designación autonómica del 69.5, precisando las citas de LOREG art. 165.4 y `[CE 69.5]`.

### Art. 81 — Leyes orgánicas (`LeyEspanola/CE/TituloIII/Leyes.lean`)
- **Hilo Legálitas:** `974956d8-1de4-410f-b0a9-fb7d810e912d`
- **Veredicto:** `MANTENER`.
- **Justificación:** Confirmadas la reserva material estricta (derechos fundamentales de la Sección 1.ª del Capítulo II, Estatutos de Autonomía, régimen electoral general y demás previstos en la CE; STC 76/1983) y la exigencia de mayoría absoluta del Congreso en votación final sobre el conjunto del proyecto (81.2).

### Art. 90 — Trámite legislativo en el Senado (`LeyEspanola/CE/TituloIII/Leyes.lean`)
- **Hilo Legálitas:** `f41a678b-f64d-4490-bb13-70e7f9eb0d2d`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Confirmados el veto por mayoría absoluta, el levantamiento (absoluta inmediata o simple pasados dos meses) y el tratamiento del acuerdo tardío como laguna documentada. Corregido `IntervencionSenado.EnPlazoEntre` y el docstring de `diasDePlazo`: conforme al art. 134 RS, también los 20 días naturales del plazo urgente (art. 90.3) se refieren al período ordinario de sesiones y deben evaluarse sobre el parámetro `cal`, no sobre `Calendario.naturales` fijo.

### Arts. 112 y 114 — Cuestión de confianza y dimisión del Gobierno (`LeyEspanola/CE/TituloV.lean`)
- **Hilo Legálitas:** `0d174967-e7e1-4379-86a6-a18aed5c62fa`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Verificado frente a los arts. 173–174 RC (descartando cita errónea de la IA al art. 80 RC): `efectoDeLaNegativa` omitía exigir `c.BienPlanteada`, de modo que una cuestión sin deliberación previa del Consejo de Ministros (RC 174.1) parecía forzar la dimisión. Corregido `efectoDeLaNegativa`, conectado `situacionTrasPerdidaDeLaConfianza` con `TituloIV` y documentado con RC arts. 174.1 y 174.5.

### Art. 115 — Disolución de las Cámaras (`LeyEspanola/CE/TituloV.lean`)
- **Hilo Legálitas:** `54850432-de59-4882-8b99-59008257f484`
- **Veredicto:** `CORREGIR` (documentación) / `MANTENER` lógica.
- **Justificación:** Confirmados el objeto de la disolución (115.1), el cómputo del año desde la disolución anterior (115.3, Sinopsis art. 115) y el alcance del 115.2 (la prohibición en trámite de moción de censura alcanza también a la disolución del Senado solo). Añadida la justificación `Interpretación:`/`Caso:`/`Fuente:` en `Disolucion.PermitidaPorCensura`.

### Art. 134 — Presupuestos Generales del Estado (`LeyEspanola/CE/TituloVII.lean`)
- **Hilo Legálitas:** `18f0d613-e1bb-45e3-975b-f56a9348a7d4`
- **Veredicto:** `CORREGIR` (134.6 y docstrings 134.3/134.7) / `MANTENER` (134.1–134.5).
- **Justificación:** Conforme a la STC 34/2018 (conflicto 355-2017), la conformidad presupuestaria del Gobierno (134.6) exige vinculación estricta a los créditos e ingresos ya consignados en el presupuesto en vigor y disconformidad motivada; se añadieron `recaeEnCreditosPresupuestados` y `disconformidadMotivada` en `Iniciativa`. Se corrigió la redacción del plazo del 134.3 (tres meses de fecha a fecha, no «92 días») y se anotó el alcance del 134.7.

### Art. 150 — Leyes marco, transferencia y armonización (`LeyEspanola/CE/TituloVIII.lean`, `LeyEspanola/Pruebas/AdversarialesB.lean`)
- **Hilo Legálitas:** `0f803dea-4885-4658-bb46-070d9ae97137`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Verificado frente a la STC 76/1983 (FJ 3.b y FJ 50, BOE-T-1983-22276): las leyes de armonización del art. 150.3 son norma de cierre residual cuando el Estado carece de título competencial suficiente. Se añadió `elEstadoCareceDeTitulo` a `Armonizacion` y `NecesidadApreciada`, con teorema `sin_titulo_estatal_no_hay_armonizacion` y prueba adversarial; y se documentó la simplificación de «susceptibles por su propia naturaleza» en `Transferencia` (150.2).

### Art. 155 — Coacción estatal sobre Comunidades Autónomas (`LeyEspanola/CE/TituloVIII.lean`, `LeyEspanola/CE/Integracion.lean`)
- **Hilo Legálitas:** `3cae47b0-30b3-4e01-b04a-c9beada266e9`
- **Veredicto:** `CORREGIR`.
- **Justificación:** Detectado error real en `Integracion.lean`: `CoaccionEnPlazo` usaba `DentroDeDias` (exigiendo que el Senado aprobase las medidas *antes* de vencer el plazo del requerimiento previo), cuando la lógica del art. 155.1 y la STC 89/2019 exige que haya transcurrido el plazo concedido al Presidente autonómico (`AlMenosDias`). Corregido junto con el docstring de la STC 89/2019.
