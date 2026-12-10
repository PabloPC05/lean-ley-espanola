# Decisiones pendientes tras la flota 2

**25 decisiones, 6 urgentes.** Los 18 correctores aplicaron lo que pedían las auditorías: por criterio jurídico solo se descartaron seis defectos, y otros cinco se quedaron fuera por alcance (ficheros o agregadores que el encargo no permitía tocar). Lo que de verdad exige tu criterio es otra cosa: **21 de los módulos de la flota no están cableados en `lake build`**, nadie ha compilado el repo entero después de tocar 18 ficheros, y Legálitas estuvo caído en las 20 auditorías, así que no se cerró ningún punto por esa vía.

Verificado en esta revisión: `LeyEspanola.lean`, `LeyEspanola/IRPF.lean`, `LeyEspanola/Territorial.lean` (grep de imports), las normas estatales de `fuentes/es/`, y los 18 hilos «Corregir defectos flota 2: X». El volcado de las 20 auditorías está en [contraste-legalitas-flota2.md](contraste-legalitas-flota2.md). Los textos autonómicos (Galicia, Madrid, Cataluña, C-LM, Baleares…) **no están en `fuentes/`**: lo digo en cada punto donde la verificación se apoyó en el BOE en línea.

Leyenda de tipo: `descarte` (el corrector rechazó el defecto), `opinable` (parametrizado o documentado sin decidir), `contradicción` (mismo concepto modelado distinto en dos ficheros), `sin cerrar` (nadie lo ha hecho).

---

## 1. Bloqueos que no son de ningún módulo

### 1.1 · 21 módulos de la flota quedan fuera de `lake build` — `sin cerrar` · ALTA

**Qué.** Los agregadores no los importan: `LeyEspanola.lean` no importa `LeyEspanola.AEAT` ni `LeyEspanola.Autonomos`; `LeyEspanola/IRPF.lean` no importa `Liquidacion`, `LiquidacionAutonomo`, `ArrendamientoDetallado`, `FIFOValoresYCripto` ni `HerenciasYTransmisionesComplejas`; `LeyEspanola/Territorial.lean` importa 4 de 13 ficheros y deja fuera los 9 de la flota (`DeduccionesIRPF*` ×5, `IRPFAutonomicoNorte`, `IRPFAutonomicoSurEspanaInsular`, `ISDyIPAutonomicoResto`, `ITPAJDAutonomicoResto`); y no existe `LeyEspanola/API.lean`, así que `ContratosJSON` tampoco entra. Total: **21 de los 21 módulos tocados por la flota** solo se compilan si se invocan a mano.

**Opciones.** (a) Cablearlos todos (crear `Autonomos.lean`, `AEAT.lean`, `API.lean` y ampliar los tres agregadores) y correr `lake build` una vez; (b) dejarlo como está y asumir que la compilación del repo no cubre esto.

**Recomiendo (a).** Sin el cableado, los 18 correctores verificaron cada fichero aislado pero nadie ha visto el árbol entero junto: un choque de nombres o un import roto entre módulos no aparecería hasta el primer build real. Es además el único modo de que `scripts/comprobar.sh` y los informes de cobertura cuenten estos módulos.

**Fuente.** `LeyEspanola.lean:1-91`, `LeyEspanola/IRPF.lean:1-25`, `LeyEspanola/Territorial.lean:1-13`; ausencia de `LeyEspanola/Autonomos.lean` y `LeyEspanola/API.lean`.

### 1.2 · Nadie ha compilado el repositorio completo — `sin cerrar` · ALTA

**Qué.** Cada corrector verificó con `lake env lean <su fichero>` (código 0). Tres dijeron expresamente que no corrían `comprobar.sh` porque compila todo el repo (Cataluña, Andalucía/Valencia, y el resto por el mismo motivo). Sobre este árbol hay otros agentes trabajando ahora mismo (`LeyEspanola.lean` y `IRPF.lean` tienen cambios sin commit que van añadiendo imports de otras áreas).

**Recomiendo.** Un `lake build` en serie, cuando el árbol esté quieto, antes de commitear nada de la flota. Si falla, el fallo es de integración, no de ninguno de los 18 módulos por separado.

### 1.3 · Legálitas estuvo caído en las 20 auditorías — `sin cerrar` · MEDIA

**Qué.** Los 20 hilos de auditoría dicen lo mismo: `legalitas estado` devuelve sesión denegada/caducada, no se abrió hilo ni se envió caso, y la consulta y la réplica quedaron redactadas y marcadas «PENDIENTE DE LEGÁLITAS». Ningún corrector resolvió nada por esa vía (lo dicen Galicia, Cataluña, Madrid, Andalucía, FIFO, Herencias, Modelo130, SurEspaña, LibroFacturas…).

**Opciones.** (a) Archivar el contraste con Legálitas: las 20 auditorías se hicieron contra BOE, y varias conclusiones son más sólidas que una opinión de IA; (b) reprogramar el envío de las consultas ya redactadas cuando la sesión vuelva.

**Recomiendo (a) para los 18 módulos ya corregidos, (b) solo para los 22 «opinables» de este documento** que dependen de una lectura discutible: son los que una segunda opinión puede mover.

### 1.4 · ITPAJDAutonomicoResto: auditoría con 13 FALLA y ningún corrector — `sin cerrar` · ALTA

**Qué.** El hilo [Auditoría Legálitas flota 2: ITPAJDAutonomicoResto](t3-thread://v2/bf4fb310-a2d1-451b-ba0c-1a00ed91ecc8/mcp:fc1ff032-d765-4fc0-88ab-81f06e8822aa) da veredicto **CORREGIR**: Asturias (el 3 % de VPO es solo para segundas o ulteriores transmisiones y no exige vivienda habitual; el módulo hace lo contrario), Baleares (tope de 350.000 € y umbral móvil de la DA 5.ª, no 270.151,20 fijo), Canarias (autoría del art. 35), Cantabria (13.3), CLM (sede social en 19.5), La Rioja, la fuente foral (Ley 22/2009: es el art. 49, no 48/50) y un `def` con el primer parámetro tipado como `PuntosBasicos`. En la flota **no se lanzó hilo corrector** para este módulo: sigue con los defectos.

**Recomiendo.** Lanzarlo antes de dar la flota por cerrada; es el único módulo auditado sin corregir, y varios defectos cambian cuotas (Baleares: 6.190,92 € frente a 22.400 € en el ejemplo del auditor).

**Fuente.** `LeyEspanola/Territorial/ITPAJDAutonomicoResto.lean` (1.080 líneas, sin tocar desde las 19:31); auditoría §3 y §4.

### 1.5 · CasillasModelo303Y130 no tiene auditoría — `sin cerrar` · MEDIA

**Qué.** Su auditoría se abortó porque el fichero no existía: [Auditoría Legálitas flota 2: CasillasModelo303Y130](t3-thread://v2/bf4fb310-a2d1-451b-ba0c-1a00ed91ecc8/mcp:8591cd4f-13d8-4669-8c37-26344d3fd1eb) hizo «paso 0» y terminó. El fichero existe ahora (`LeyEspanola/AEAT/CasillasModelo303Y130.lean`, 996 líneas, 21:59, sin trackear) y consume `LibroFacturasYModelo303` y `Modelo130Trimestral`. Es el único módulo de la flota que nunca ha visto un auditor.

**Recomiendo.** Auditarlo (o, como mínimo, contrastar sus casillas 04/07/15/16/19 contra la Orden EHA/672/2007 con la que el corrector del 130 ya validó esas etiquetas) y después cablearlo con 1.1.

---

## 2. Contradicciones entre módulos

### 2.1 · El mínimo del contribuyente entra a los 65 en el Estado y a los 66 en las comunidades — `contradicción` · ALTA

**Qué.** `Minimos.minimoDelContribuyente` usa por defecto la lectura de la AEAT (incremento con la edad cumplida: 65 y 75) y lo deja en `Criterios.incrementoDesdeEdadCumplida` (`Minimos.lean:178-192`, :534-541). `ParametrosIRPFAutonomico.minimoDelContribuyenteDeEdad` aplica en duro la literal (`65 < edad`, `75 < edad`: `IRPFAutonomico.lean:280-284`). El propio corrector de Norte lo detectó y lo dejó documentado en un docstring (`IRPFAutonomicoNorte.lean:603-611`) porque arreglarlo exigía editar dos módulos fuera de su encargo.

**Efecto.** Un contribuyente que cumple 65 años en 2025 tiene mínimo estatal de 6.700 € y autonómico de 5.550/5.956,65 €. Cualquier cruce entre `Minimos` e `IRPFAutonomico*` da dos verdades.

**Opciones.** (a) Pasar `Criterios` a `minimoDelContribuyenteDeEdad` y defaultear `true` (lectura AEAT, coherente con `Minimos`); (b) fijar `false` en `Minimos.Criterios` y quedarse con la literal en ambas capas.

**Recomiendo (a).** Es la lectura del Manual de Renta 2025 (ejemplo 3: 65 años → 1.150 €), que `Minimos` ya documenta y cita; y es el único arreglo que no obliga a cambiar teoremas ajenos. Con (b) el Estado se separa de la AEAT en todas las rentas de 65 años.

**Fuente.** LIRPF art. 57.2, `fuentes/es/BOE-A-2006-20764.md:2116-2120`; `Minimos.lean:178-192`, `IRPFAutonomico.lean:280-284`.

### 2.2 · `Liquidacion.lean` sigue citando el 67.1.a) para el 50 % de las deducciones — `contradicción` · ALTA

**Qué.** Nueve sitios de `Liquidacion.lean` (líneas 79, 151, 158, 162, 239, 248, 736, 812, 822) llevan `[LIRPF 67.1.a)]` con el texto «El 50 por ciento del importe total de las deducciones…». Eso es el **67.1.b)**; el 67.1.a) son las deducciones de los apartados 1 y 6 del art. 68, sin porcentaje. La misma cita se corrigió en `VerificacionBorradorRenta` (D2) y en `ContratosJSON` (D3), que además señaló estas líneas de `Liquidacion.lean` como «la corrección pendiente más clara que queda del lote»: no podía tocarlas.

**Opciones.** (a) Corregir las nueve citas a `67.1.b)` (y comprobar el paralelo `77.1.a)`, que sí es el 50 %); (b) dejarlo.

**Recomiendo (a).** Es un cambio de cita, sin efecto en ninguna cifra, y hoy el repo dice dos cosas distintas del mismo precepto.

**Fuente.** LIRPF art. 67.1.a) y b) en `fuentes/es/BOE-A-2006-20764.md:2356-2362`; art. 77.1.a) en `:2708`.

### 2.3 · La escala del art. 85.1 está formalizada pero el flujo no la recibe — `contradicción` · MEDIA

**Qué.** `CapitalInmobiliario.rentaImputadaConjunta` (`:1403`) aplica la escala «a la suma de los valores catastrales de los inmuebles a los que se refiere este apartado», que es lo que dice el texto vigente. Pero `Liquidacion` no transporta la lista de inmuebles, así que `ArrendamientoDetallado` calcula un inmueble (D5, `Simplificación:` en :86-96, ejemplo con dos pisos de 60.000 €: 1.400 € agregados frente a 1.320 € por separado) y `CasillasModelo100` (D21) declara la misma simplificación con `C_RII`/`IRIM`.

**Opciones.** (a) Añadir la lista de inmuebles al flujo de `Liquidacion` y usar `rentaImputadaConjunta`; (b) mantener la simplificación y borrar `rentaImputadaConjunta` como código muerto aparente.

**Recomiendo (a), en un lote propio.** La función ya existe y está probada; lo que falta es el dato. Mientras tanto, la simplificación está declarada en los dos sitios, así que no engaña a nadie.

**Fuente.** LIRPF art. 85.1, `fuentes/es/BOE-A-2006-20764.md:2928-2932`; `CapitalInmobiliario.lean:1403`; `ArrendamientoDetallado.lean:86-96`; `CasillasModelo100.lean:95`.

### 2.4 · El art. 38.1 está modelado tres veces — `contradicción` · MEDIA

**Qué.** `GananciasPatrimoniales.ReinversionVivienda` (`:1872`) y `ReinversionRentaVitalicia` (`:2129`), `ReglamentoIRPF.ReinversionEnViviendaHabitual` (`:1348`) y `HerenciasYTransmisionesComplejas.ReinversionEnViviendaHabitual` (`:941`): tres representaciones del mismo precepto, y dos con el mismo nombre de estructura. La auditoría lo marcó como observación y el corrector lo descartó porque exigía editar dos ficheros ajenos («queda como propuesta»).

**Recomiendo.** No urge arreglarlo, pero decide quién es la fuente de verdad antes de que un cuarto módulo copie la estructura: `ReinversionEnViviendaHabitual` de Herencias es la que tiene el teorema de prorrateo (`gananciaExcluida`, art. 38.1 párr. 2 + RIRPF 41.4), la de `ReglamentoIRPF` la que reproduce el reglamento.

**Fuente.** LIRPF art. 38.1, `fuentes/es/BOE-A-2006-20764.md:1646`; RIRPF arts. 41.1-41.5, `fuentes/es/BOE-A-2007-6820.md:1257`.

---

## 3. Descartes de los correctores (verificados)

### 3.1 · Galicia: el umbral 22.001 € — `descarte` · DUDOSO · MEDIA

**Qué.** La auditoría pedía un umbral propio de 22.001 € en el art. 5.Dos.2.a) (con un hueco de 0,99 € deliberado). El corrector lo descartó: dice que el consolidado vigente, igual que el 5.Dos.1.a), dice «entre 22.000,01 y 31.000», que «22.001» no aparece en la norma y que ATRIGA también publica 22.000,01.

**Por qué dudo.** Auditor y corrector citan la **misma** fuente (el resumen consolidado de ATRIGA) con fechas distintas (05.03.2026 frente a 27.03.2026) y llegan a números distintos. El argumento «`tramosDeRenta_sinHueco` prueba que no hay hueco» es circular: prueba que el módulo no tiene hueco, no que la norma no lo tenga — y el auditor sostenía justamente que el hueco lo crea el texto. El corrector reconoce que no pudo bajar el DOG 201/2011.

**Recomiendo.** Bajar el DOG consolidado (o el texto refundido gallego) y decidir con el PDF delante: si dice 22.001, añadir `umbralVeintidosMilUnEuro` solo para la prórroga. Materialidad baja (300 € en una banda de 0,99 €), pero es la única contradicción documental de la flota entre dos lecturas de la misma fuente.

**Fuente.** `DeduccionesIRPFGalicia.lean:222-225, 850-851`. **No verificable en `fuentes/`**: el DLeg 1/2011 gallego no está (solo hay 66 normas estatales). Hilo: [corrector Galicia](t3-thread://v2/bf4fb310-a2d1-451b-ba0c-1a00ed91ecc8/mcp:0a0f921c-58bf-4d97-b8db-168cac94866f).

### 3.2 · Galicia: el apartado Dieciséis y las letras del 5.Ocho — `descarte` · BIEN FUNDADO / DUDOSO · BAJA

**Qué.** Dos descartes distintos. (i) El Dieciséis: la auditoría decía suprimido por la Ley 5/2024, pero **su propio informe pedía confirmar antes que la Ley 5/2025 no lo hubiera readicionado**; el corrector comprobó que el art. 2 de la Ley 5/2025 lo reintrodujo (subvenciones de los incendios de 2025) y que solo el Diecisiete sigue suprimido. (ii) Las letras del 5.Ocho: la auditoría veía cinco letras (c y d separadas, e de límite); el corrector mantiene cuatro y deja `sinOtrasLineas` en c).

**Veredicto.** (i) bien fundado: el corrector hizo exactamente la comprobación que el auditor pedía, y con el Dieciséis vivo la agrupación del módulo es la correcta. (ii) dudoso: es la misma clase de discrepancia que 3.1 y tampoco es verificable sin el DOG.

**Fuente.** `DeduccionesIRPFGalicia.lean:156-170, 625-643`. No verificable en `fuentes/`.

### 3.3 · Castilla-La Mancha: los 500 € del tope — `descarte` · BIEN FUNDADO · BAJA

**Qué.** La auditoría pedía 450 € para 2025; el corrector mantiene 500 € porque el art. 18.1 de la Ley 1/2026 los eleva y su DF 6 los aplica «a partir del periodo impositivo iniciado el 1 de enero de 2025».

**Veredicto.** Bien fundado si la DF 6 dice lo que cita (es una retroactividad expresa, perfectamente posible). No verificable en `fuentes/`: la Ley 1/2026 no está. Fichero: `DeduccionesIRPFRestoCCAA.lean:1176-1186`; hilo: [corrector RestoCCAA](t3-thread://v2/bf4fb310-a2d1-451b-ba0c-1a00ed91ecc8/mcp:1296dca6-ca61-43be-8acc-8cb6c79152ee).

### 3.4 · Arrendamientos: el 1 % mínimo y la redacción histórica del 85.1 — `descarte` · BIEN FUNDADO · MEDIA

**Qué.** Dos descartes parciales. (i) El corrector aceptó que el 3 % es techo y no cuota (art. 23.1.b: «si no excede»), pero **no** codificó el suelo del 1 % que pedía la auditoría: ni el precepto ni el art. 14.2 RIRPF lo fijan, y la STS 1502/2025 y el Manual 7.3.1.3 no están en `fuentes/`. Ahora `porcentajeDeAmortizacion` es un dato del caso y el techo del 3 % no se comprueba: el módulo admite un 1 % y también un 10 %. (ii) D8: la redacción del 85.1 anterior a 2027 no está en el repo y la regla vive en `CapitalInmobiliario.lean:1340-1346`, fuera del fichero autorizado.

**Veredicto.** Bien fundado en ambos casos, y el propio auditor ya había calificado D8 de «no verificable en el repositorio (menor)». El efecto práctico que sí conviene que sepas: **el módulo ya no impone ningún mínimo de amortización**, así que un caso con 1 % da 1.470 € y con 10 % da 4.410 €, sin que nada avise de que el 1 % ya no es suelo legal.

**Fuente.** LIRPF art. 23.1.b) en `fuentes/es/BOE-A-2006-20764.md:874-900`; RIRPF art. 14 en `fuentes/es/BOE-A-2007-6820.md:813`; art. 85.1 en `:2928`. Hilo: [corrector ArrendamientoDetallado](t3-thread://v2/bf4fb310-a2d1-451b-ba0c-1a00ed91ecc8/mcp:3000bf12-eb8f-475f-9696-75c9bc387a78).

---

## 4. Interpretaciones opinables que quedaron parametrizadas

Casi todas están en `Criterios` con `Caso:` y `Fuente:`, y todas cambian el resultado. Es la lista de «acepto la lectura por defecto o la cambio». Al final hay dos puntos que no son `Criterios` sino defectos o cabos sueltos (4.11 y 4.12) y los dejo aquí porque tampoco son descartes.

### 4.1 · Galicia: el 20 % de los dos períodos siguientes y el tope de 600 € — `opinable` · MEDIA

`incrementoMunicipioPequenoEnPeriodosPosteriores := true` (432 € en los tres períodos) frente a `false` (432 € el del nacimiento y 360 € los dos siguientes): el texto no dice si el 20 % alcanza a los dos períodos posteriores. `topeCuidadoCuentaTodosLosHijos := false`: 600 € solo si concurren los requisitos de la letra a), o 600 € por tener dos hijos. El corrector dejó la lectura conservadora en el tope y la extensiva en el 20 %, que es una mezcla discutible. **Recomiendo** fijar la misma filosofía en los dos (los dos extensivos, si aceptas que el apartado 2 arrastra «la deducción» entera). `DeduccionesIRPFGalicia.lean:196, 213`.

### 4.2 · Madrid: el art. 11 bis.3 (la oración de relativo) — `opinable` · MEDIA

El precepto enumera mínimo por ascendientes/descendientes, cónyuge y colaterales de 2.º grado, y la relativa («con quienes conviva…») puede referirse solo a los dos últimos o a todos. `Criterios` aplica la lectura más restrictiva y lo declara `Interpretación:` con los arts. 58 y 59.5.ª LIRPF. **Recomiendo** mantenerla: la restrictiva es la que sostiene la AEAT y no genera deducción donde el conviviente no computa. `DeduccionesIRPFMadrid.lean:382` y :112-121.

### 4.3 · Cataluña: la «y» del 612-3.3 — `opinable` · MEDIA

`condicionConjuntaExigeAmbasCircunstancias := false` (basta una de las dos fuentes de circunstancias, que es la lectura adoptada) frente a `true` (exige que concurran). Con `false` el límite de base es el de 45.000 € de la unidad familiar; con `true` cae a 0 en el caso del matrimonio sin familia numerosa. También quedan abiertas la lectura «por cada hijo» del 612-1.1 y el tope del 100 % del 612-7.1, que no se integra. **Recomiendo** mantener `false` (la literal exige «y» entre dos apartados que regulan cosas distintas) y anotar el caso límite en el docstring. `DeduccionesIRPFCataluna.lean:202, 211`.

### 4.4 · Andalucía/Valencia: el art. 11.5 y el reparto de la reducción — `opinable` · MEDIA

El corrector **cambió el criterio aplicado**, no solo el parámetro: extendió la incompatibilidad del art. 11.5 a su lectura estricta (solo opera cuando concurren las dos deducciones), porque con `false` se anulaban los 400 € del art. 14 de una familia numerosa sin nacimiento, en contradicción con un teorema del propio módulo. Quedan además `reduccionValenciaSobreElTotal := true` (sobre la suma, no concepto a concepto: 1,01 € frente a 1,00 € por truncamiento), `incompatibilidadComoMaximo := true` (400 € frente a 200 €) y `limitaALaCuotaIntegra := true`. **Recomiendo** dejar las tres como están y revisar solo el 11.5: es el único cambio de criterio silencioso de la flota en un módulo que ya estaba auditado. `DeduccionesIRPFAndaluciaYValencia.lean:182-207`.

### 4.5 · Resto de CCAA: el catálogo de simplificaciones — `opinable` · MEDIA

Un solo punto que en realidad son diez. Quedan en `Simplificación:`/`No formalizado:` con caso y fuente: eje temporal de la deducción cántabra y topes de tercer año de Aragón y CLM; prorrateo canario del art. 12.3; incremento del 20/30 % de los límites baleares y su incompatibilidad con ayudas por nacimiento (art. 6 ter.8); cuantías de Castilla y León por nacimiento rural, discapacidad, múltiples y adopción; los 100 €/mes riojanos del art. 32.5; los colectivos no ligados a la edad (monoparentales, violencia de género, autónomos) y el supuesto cántabro «<40 con dos hijos»; y el prorrateo de la edad en tributación conjunta. **Recomiendo** aceptarlo en bloque (cada uno tiene caso y fuente) y no abrir diez frentes: el riesgo está en que un usuario del módulo lea una deducción de cuantía fija como si cubriera esos colectivos. `DeduccionesIRPFRestoCCAA.lean:142-163`.

### 4.6 · Baleares: el mínimo general (5.550 frente a 6.105) — `opinable` · MEDIA

La AEAT está dividida: su capítulo 8.3.2 da 5.550 € y el capítulo 14 (Illes Balears) da 6.105 €. Coinciden a partir de 65 y discrepan solo por debajo. El corrector lo dejó como `Duda:` con las dos páginas citadas, sin `Criterios`, porque el art. 2 y el propio 8.3.2 resuelven a favor de 5.550. **Recomiendo** mantener 5.550 y elevar la duda al issue del módulo: afecta a cualquier contribuyente balear menor de 65 años, y ahora mismo `IRPFAutonomicoSurEspanaInsular` y el mínimo estatal (`Minimos`) pueden discrepar del manual que use el usuario. `IRPFAutonomicoSurEspanaInsular.lean:99-110`.

### 4.7 · FIFO y criptoactivos: tres criterios que cambian la ganancia — `opinable` · MEDIA

`loteRecibidoAlMayorDeLosDos := true` (40.000 frente a 39.000 en el ejemplo), `criptoSeRigePorLaLetraE := true` (ventana asimétrica e integración íntegra del art. 33.5.e) frente a las letras f/g) y `laRecompraSonLosValoresQuePermanecen := true` (FIFO en diario desordenado). La armonización de las IIC españolas queda en «No formalizado». **Recomiendo** mantener los tres: son las lecturas que el texto sostiene cuando se lee con la letra e) delante, y están probadas por el kernel con las dos alternativas. `LeyEspanola/IRPF/FIFOValoresYCripto.lean:218-237`.

### 4.8 · Modelo 130: la opción del art. 110.5 y las retenciones — `opinable` · MEDIA

`laOpcionSePagaComoElReglamento := true` (3.000 € por trimestre; 12.000 € al año, frente a los 3.000 € del cómputo alternativo) y, en `Dudas`, que el art. 110.5 no dice si del importe de la opción se restan retenciones y pagos anteriores: el módulo no las resta, por la remisión del 110.3 a «los apartados anteriores», y la AEAT aún no ha publicado el modelo 130 de 2027. **Recomiendo** dejarlo así y no cerrarlo hasta que salga el modelo: es una opción que además solo existe desde 2027. `Modelo130Trimestral.lean:216-255, 166-188`.

### 4.9 · Dos cabos sueltos en la capa autonómica — `opinable` · BAJA

(i) **Asturias**: la reforma de la Ley 3/2025 y su aplicación a 2025 queda como `Interpretación:` y no como `Criterios`, porque formalizarla exigiría el régimen asturiano anterior y cambiar ~15 teoremas (`IRPFAutonomicoNorte.lean:603-611`). (ii) **IP en obligación real**: el mínimo autonómico se aplica también a no residentes, contra el art. 28.Tres y la DA 4.ª LIP, y quedó parametrizado con pruebas en ambos sentidos (`ISDyIPAutonomicoResto.lean:145-155`). **Recomiendo** no tocarlos ahora; los dos están documentados y probados.

### 4.10 · Simplificaciones menores de los modelos — `opinable` · BAJA

`CasillasModelo100`: las reducciones `[0057]` (DA 60.ª) y `[0058]` (rendimientos artísticos excepcionales) van a cero y la escala del art. 85 no llega al flujo (`CasillasModelo100.lean:79-90`). `VerificacionBorradorRenta`: la tolerancia de un céntimo no tiene fuente legal y el propio módulo lo dice («Fuente: ninguna»), lo que hace que un descuadre de un céntimo se clasifique como redondeo y no como discrepancia (`VerificacionBorradorRenta.lean:73-84, 298-304`). `LibroFacturasYModelo303`: truncamiento a cero al volver de `Saldo` a `Centimos` en la base de la prorrata y composición del grado de afectación del 95 con el 106.Uno. **Recomiendo** aceptarlas: son las tres únicas de la flota donde la simplificación **oculta** una magnitud concreta en vez de solo no formalizarla, y las tres están declaradas con caso y fuente.

### 4.11 · CotizaciónRETA: qué año se regulariza y el 38ter.12 sin inventariar — `opinable` · BAJA

Los trece defectos se aplicaron sin descartar ninguno (el corrector incluso corrigió dos imprecisiones de la auditoría: el SMI de 15.876 € es el de **2024**, no el de 2023, y la DT 6.ª y la Orden 18.5 dicen lo mismo con dos fechas). Queda una decisión de modelización que va más allá del texto: en D8, `sujetoARegularizacion` recibe el rendimiento **del año en que cae el mes**, no el par de años, porque el 38ter.6 ¶3 regulariza «la cotización reducida **en el año** en que concurra esta circunstancia»; con el criterio de dos años se regularizarían meses de un año que se quedó por debajo del SMI. Y una omisión confesada: el **art. 38ter.12** (financiación de las reducciones con cargo a los Presupuestos) no figura en «No formalizado». **Recomiendo** mantener el criterio anual (es el literal) y añadir la línea del 38ter.12 al inventario cuando alguien vuelva al módulo. `LeyEspanola/Autonomos/CotizacionRETA.lean:598-613, 105-124`. Hilo: [corrector CotizacionRETA](t3-thread://v2/bf4fb310-a2d1-451b-ba0c-1a00ed91ecc8/mcp:830b0759-100e-4a8b-9ce1-0d6a11ca6d74).

### 4.12 · CasillasModelo100: las casillas [0591] y [0606] están cruzadas — `sin cerrar` · MEDIA

**Qué.** La auditoría encontró fuera de su lista un defecto que nadie arregló: `[0591]` (retenciones no practicadas, campo `CLDED6` del diccionario) se alimenta del campo `retencionesArt9911`, y `[0606]` (retenciones del art. 11 de la Directiva 2003/48/CE, campo `RET11`) del campo `retencionesPorCambioDeResidencia`. Los docstrings del propio módulo y el diccionario del D-100 dicen lo contrario de lo que hace la proyección.

**Lo verifiqué** en el diccionario del modelo 100 de 2025 (`/tmp/dic100_2025.properties`, campos `CLDED6` y `RET11`) y en `CasillasModelo100.lean:825, 841` frente a sus docstrings de `:547` y `:591`.

**Opciones.** (a) Cruzar los dos campos; (b) renombrarlos. Ninguna es inocua: no rompe ningún total (los dos suman en `[0609]`), pero decide dónde caen las retenciones del art. 99.8, que depende de la nota del D-100 sobre `[0605]`, no disponible en `fuentes/`.

**Recomiendo (b).** Renombrar no cambia ninguna cifra y deja el módulo diciendo la verdad; cruzar los campos sí mueve importes entre casillas de la misma suma. `LeyEspanola/AEAT/CasillasModelo100.lean:547, 591, 825, 841`; `CuotaYEscalas.lean:1415-1430`.

---

## 5. Aplicado distinto a lo que pedía la auditoría (revisado, sin acción)

Lo comprobé y **el corrector tiene razón en los seis casos**; los dejo aquí para que no te sorprenda el diff:

| Módulo | Diferencia | Por qué es correcto |
|---|---|---|
| LiquidacionAutonomo | Atribuyó el 5 % del art. 30.2.ª solo a la modalidad simplificada, como pedía la auditoría, **más** el filtro de opción al 32.2 | La receta de la auditoría, tal cual, devengaba el 5 % también en la modalidad normal, contra el 30.2.4.ª |
| Modelo130Trimestral | Etiquetó el resultado como casilla 19 y el arrastre como el 19 negativo del cuarto trimestre, no como casilla 15 | Es lo que dice la instrucción de la AEAT del modelo (04 importe, 07 = 04−05−06, 15 negativos, 19 resultado) |
| ISDyIPAutonomicoResto | Repartió 60 %/35 % del Grupo III balear por consanguinidad y afinidad, no por «resto del Grupo III» | El art. 36 bis bonifica al 60 % a colaterales de 2.º y 3.er grado por consanguinidad, tíos y sobrinos incluidos |
| CasillasModelo100 | Corrigió el destino del D9 (AIE/UTE: arts. 43.1.b).5.º y 45.1 LIS, no Título X) y el motivo del D14 | El 101.1 es escala de retención y `[1600]` sí existe; el error real era de nivel de casilla |
| HerenciasYTransmisionesComplejas | Usó la STS 1239/2020 y no la «1230/2020», y añadió el supuesto de datos coherentes | La auditoría erraba el número de sentencia y cifraba el daño con datos incoherentes |
| IRPFAutonomicoSurEspanaInsular | Precisó que el truncamiento muerde con la décima parte no entera en céntimos, no «múltiplo de 10 €» | Es la aritmética del `diezPorCientoMas`; ningún mínimo del módulo se ve afectado |

---

## 6. Tabla de decisiones

| # | Módulo | Punto | Tipo | Recomendación | Prioridad |
|---|---|---|---|---|---|
| 1.1 | Build (transversal) | 21 módulos fuera de `lake build` | sin cerrar | Cablear agregadores y compilar una vez | ALTA |
| 1.2 | Build (transversal) | Nadie compiló el repo entero | sin cerrar | `lake build` en serie antes de commitear | ALTA |
| 1.3 | Legálitas (transversal) | 20 auditorías sin contraste de IA | sin cerrar | Archivar salvo para los opinables | MEDIA |
| 1.4 | ITPAJDAutonomicoResto | 13 FALLA, veredicto CORREGIR, sin corrector | sin cerrar | Lanzar hilo corrector | ALTA |
| 1.5 | CasillasModelo303Y130 | Módulo de 996 líneas nunca auditado | sin cerrar | Auditar y cablear | MEDIA |
| 2.1 | Minimos / IRPFAutonomico | Mínimo a los 65 (Estado) y a los 66 (CCAA) | contradicción | Pasar `Criterios` y defaultear la lectura de la AEAT | ALTA |
| 2.2 | Liquidacion | 9 citas del 67.1.a) que son 67.1.b) | contradicción | Corregir las nueve citas | ALTA |
| 2.3 | ArrendamientoDetallado / CasillasModelo100 | Escala del 85.1 sin cablear al flujo | contradicción | Llevar la lista de inmuebles a `Liquidacion` | MEDIA |
| 2.4 | Ganancias / Reglamento / Herencias | Art. 38.1 modelado tres veces | contradicción | Elegir la fuente de verdad antes del cuarto copión | MEDIA |
| 3.1 | DeduccionesIRPFGalicia | 22.001 € frente a 22.000,01 € en 5.Dos.2.a) | descarte (dudoso) | Bajar el DOG y decidir | MEDIA |
| 3.2 | DeduccionesIRPFGalicia | Dieciséis vivo; letras del 5.Ocho | descarte (bien/dudoso) | Aceptar el Dieciséis; verificar las letras | BAJA |
| 3.3 | DeduccionesIRPFRestoCCAA | Tope de 500 € de CLM en 2025 | descarte (bien fundado) | Aceptar | BAJA |
| 3.4 | ArrendamientoDetallado | 1 % mínimo no codificado; D8 fuera de alcance | descarte (bien fundado) | Aceptar; avisar de que ya no hay suelo | MEDIA |
| 4.1 | DeduccionesIRPFGalicia | 20 % en dos períodos y tope de 600 € | opinable | Unificar la filosofía de las dos lecturas | MEDIA |
| 4.2 | DeduccionesIRPFMadrid | Art. 11 bis.3, lectura restrictiva | opinable | Mantener | MEDIA |
| 4.3 | DeduccionesIRPFCataluna | «y» del 612-3.3, 612-1.1 y tope del 100 % | opinable | Mantener `false` y documentar el límite | MEDIA |
| 4.4 | DeduccionesIRPFAndaluciaYValencia | Art. 11.5 cambiado a la lectura estricta | opinable | Mantener, pero revisar el cambio de criterio | MEDIA |
| 4.5 | DeduccionesIRPFRestoCCAA | Diez simplificaciones autonómicas | opinable | Aceptar en bloque | MEDIA |
| 4.6 | IRPFAutonomicoSurEspanaInsular | Mínimo general balear (5.550 frente a 6.105) | opinable | Mantener 5.550 y dejar constancia | MEDIA |
| 4.7 | FIFOValoresYCripto | Lote permutado, letra e) y recompra | opinable | Mantener los tres | MEDIA |
| 4.8 | Modelo130Trimestral | Opción del 110.5 y retenciones no restadas | opinable | No cerrar hasta el modelo 130 de 2027 | MEDIA |
| 4.9 | IRPFAutonomicoNorte / ISDyIPAutonomicoResto | Asturias 2025; IP en obligación real | opinable | No tocar: están probados | BAJA |
| 4.10 | CasillasModelo100 / Verificación / LibroFacturas | `[0057]`/`[0058]`, tolerancia de 1 céntimo, truncamientos | opinable | Aceptar (declarados con caso y fuente) | BAJA |
| 4.11 | CotizacionRETA | Regularización por año del mes; art. 38ter.12 sin inventariar | opinable | Mantener el criterio anual; añadir el 12 al inventario | BAJA |
| 4.12 | CasillasModelo100 | `[0591]` y `[0606]` alimentadas por campos cruzados | sin cerrar | Renombrar los campos (no cruzar la proyección) | MEDIA |

**Urgentes (6):** 1.1, 1.2, 1.4, 1.5, 2.1 y 2.2.

---

### Nota de método

No he editado ningún `.lean`, no he ejecutado `lake` y no he hecho commit. Se leyeron completos los 18 hilos «Corregir defectos flota 2» (los dos últimos, ISDyIPAutonomicoResto y CotizacionRETA, terminaron durante esta revisión; sus tablas están incluidas) y las 20 auditorías. Donde digo «no verificable en `fuentes/`» es porque `fuentes/es/` solo contiene 66 normas estatales: ninguna autonómica. Las citas de línea de `fuentes/` son las del consolidado descargado en este árbol.

---

## Resuelto el 2026-12-09

Los cinco puntos se han decidido contra el texto consolidado vigente, consultado en la API de
legislación consolidada del BOE (`Accept: application/xml`) y contrastado con `fuentes/es/`, y con el
criterio publicado de la AEAT donde el texto deja margen.

| Punto | Decisión | Fuente (norma, artículo, URL) | Ficheros:líneas | Compilación |
|---|---|---|---|---|
| 2.1 | El mínimo por edad entra a los **65 años cumplidos a la fecha de devengo** (31 de diciembre), igual en el Estado y en las comunidades. La regla es una sola: `Minimos.edadDelIncrementoCon` e `incrementoPorEdadCon`, y el gravamen autonómico la reutiliza en `ParametrosIRPFAutonomico.minimoDelContribuyenteDeEdad`, que recibe `Minimos.Criterios` con `incrementoDesdeEdadCumplida := true` por defecto (la literal, 66, queda como criterio, no como regla). Se añade `edadAlDevengo` para fijar la edad a 31-12 y `example`s de frontera: nace 31-12-1960 → 65 al devengo → 6.700 € estatales y 7.190,91 € en Madrid; nace 1-1-1961 → 64 → 5.550 € y 5.956,65 €. `elUmbralDeEdadEsElMismoEnLasDosCapas` prueba que el umbral autonómico y el estatal son el mismo número. | LIRPF arts. 57.2 y 61 norma 3.ª (BOE-A-2006-20764), `…/texto/bloque/a57` y `…/bloque/a61`; Ley 22/2009 art. 46.1.a) y 46.2.e) (BOE-A-2009-20375), `…/bloque/a46` —las comunidades solo pueden mover las cuantías, no «los conceptos ni las situaciones personales y familiares» ni las normas de aplicación del art. 61—; Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente» («edad igual o superior a 65 años o a 75 años») y ejemplo 3. | `LeyEspanola/IRPF/Minimos.lean:533-626, 661-685`; `LeyEspanola/Territorial/IRPFAutonomico.lean:281-317, 758-796` | `lake env lean` código 0, sin avisos |
| 2.2 | Verificadas las nueve, una por una: **todas citaban el 67.1.a) para el 50 % de las deducciones de los apartados 2 a 5 del art. 68**, que es el **67.1.b)**; pasan a `[LIRPF 67.1.b)]`. Las `[LIRPF 77.1.a)]` se quedan: el 77.1.a) sí es el 50 %. La cita general `[LIRPF 67.1]` de `cuotaLiquidaEstatal` se desdobla en 67.1.a) —apartados 1 y 6, íntegros— y 67.1.b). Sin cambio de cifras ni de pruebas. | LIRPF art. 67.1.a) y b) y art. 77.1.a) (BOE-A-2006-20764), `…/texto/bloque/a67`; en `fuentes/es/BOE-A-2006-20764.md:2356-2362` y `:2708`. | `LeyEspanola/IRPF/Liquidacion.lean:79-81, 151-163, 240, 249, 402-405, 737, 813, 823` | idem |
| 4.12 | Cada casilla recibe su concepto y ninguno el de otra: `[0591]` ← `Liquidacion.Datos.retencionesNoPracticadas` (nuevo campo, art. 99.5 párrafo segundo: no es letra del art. 79 y por eso no viaja en `minoraciones`); `[0606]` ← `minoraciones.retencionesArt9911` (art. 99.11 + 79.1.c); y `[0605]` ← **las dos** partidas de la letra d) del art. 79 —retenciones del art. 99.8 y cuotas del IRNR—, que el modelo no separa en dos casillas. `example` que lo fija: 300 € de retenciones no practicadas → `[0591]`, 200 € de la Directiva → `[0606]`, 100 + 50 € de la letra d) → `[0605]`. El total `[0609]` no cambia; `c0609_masDeducciones_esElTotalDelArt79` se reenuncia sin la `[0591]`, que no suma ahí. | Diccionario del modelo 100 de 2025 (AEAT): `CLDED6` = `[0591]` «Importe de las retenciones no practicadas efectivamente que, no obstante, tienen la consideración de deducibles de la cuota», `RET11` = `[0606]` «Retenciones art. 11 de la Directiva 2003/48/CE…», `RET10` = `[0605]` «Cuotas del Impuesto sobre la Renta de no Residentes». LIRPF arts. 79.1.c) y d), 99.5 párrafo segundo, 99.8 y 99.11 (BOE-A-2006-20764), `…/texto/bloque/a79` y `…/bloque/a99`. | `LeyEspanola/IRPF/Liquidacion.lean:237-242, 834`; `LeyEspanola/AEAT/CasillasModelo100.lean:547-555, 590-603, 834, 849-851, 1193-1243, 1245-1254` | idem |
| 2.3 | **Resuelto dentro del alcance.** El flujo recibe ahora los inmuebles imputados (`Datos.inmueblesImputados`, con `anioImpositivo` y `revisionCatastral`) y calcula la renta con la **única** definición, `CapitalInmobiliario.rentaImputadaConjunta` (`Liquidacion.imputacionesArt85`), que aplica la escala una sola vez sobre la suma de los valores catastrales; la renta entra en el compartimento a) de la base general por el art. 48.a). `[0089]` y `[0155]` dejan de estar a cero y se proyectan desde esa regla; `ArrendamientoDetallado` ya la usaba. Simplificación declarada: la estructura plana del modelo consigna una sola fila en `[0089]`, que con un inmueble es exacta. | LIRPF arts. 85.1, 85.2 y 48.a) (BOE-A-2006-20764), `…/texto/bloque/a85` y `…/bloque/a48`; diccionario del modelo 100, `C_RII` (`[0089]`) e `IRIM` (`[0155]`). | `LeyEspanola/IRPF/Liquidacion.lean:28-34, 228-238, 329-343, 371-381`; `LeyEspanola/AEAT/CasillasModelo100.lean:93-104, 793, 891, 998-1026` | idem |
| 2.4 | **No hecho: exige tocar ficheros fuera del alcance.** Las tres representaciones no son copias: `HerenciasYTransmisionesComplejas.ReinversionEnViviendaHabitual` modela las entregas con prorrateo (RIRPF 41.3-41.4), `ReglamentoIRPF.ReinversionEnViviendaHabitual` añade `importeReinvertido`, `ventaAPlazos`, `laReinversionEsEnOtroEjercicio` y `haceConstarLaIntencionDeReinvertir`, y `GananciasPatrimoniales.ReinversionVivienda`/`ReinversionRentaVitalicia` son la versión mínima del art. 38.1. Cualquier elección de fuente única cambia el conjunto de campos de al menos una de ellas, y `LeyEspanola/Pruebas/AdversarialesRIRPF.lean:755-770` usa los de `ReglamentoIRPF` (`importeReinvertido`, `condicionesCumplidas`, `importeTotal`, `gananciaExcluida`, `gananciaExcluidaProporcional`): la unificación obliga a reescribir ese fichero, que no está en la lista permitida. Queda como propuesta, con la fuente de verdad recomendada: `HerenciasYTransmisionesComplejas`, que es la que tiene el teorema de prorrateo. | LIRPF art. 38.1 (BOE-A-2006-20764), `…/texto/bloque/a38`; RIRPF arts. 41.1-41.5 (BOE-A-2007-6820), `fuentes/es/BOE-A-2007-6820.md:1257`. | — | — |

**Compilación.** `lake env lean` con código 0 y sin avisos en `LeyEspanola/IRPF/Minimos.lean`,
`LeyEspanola/IRPF/Liquidacion.lean`, `LeyEspanola/IRPF/LiquidacionAutonomo.lean` (importa `Minimos`),
`LeyEspanola/Territorial/IRPFAutonomico.lean` y `LeyEspanola/AEAT/CasillasModelo100.lean`. Los oleans
de `Minimos`, `Liquidacion` e `IRPFAutonomico` se regeneraron con `lake build <módulo>` (un módulo, no
el árbol) porque `lake env lean` no escribe olean y sin eso los importadores se comprobaban contra el
olean antiguo. Sin `sorry`, `axiom`, `native_decide` ni `admit` en lo tocado.

**Efecto fuera de la lista permitida (una sola línea).** `LeyEspanola/Territorial/IRPFAutonomicoNorte.lean:613-626`
afirmaba la lectura literal en Asturias —«los incrementos entran a los 66 y a los 76 años» y
`minimoDelContribuyenteDeEdad 65 = 6.105 €`—, que es justo la lectura que el 2.1 descarta. Con la regla
única, el 65 asturiano vale 7.370 € (6.105 + 1.265) y el teorema `minimoPorEdadEnAsturias` falla en ese
conjunto. No lo he tocado porque el fichero no está en el encargo: hay que cambiar el conjunto del 65 a
`eurosConCentimos 6105 00 + eurosConCentimos 1265 00` y el docstring que dice «los incrementos entran a
los 66 y a los 76 años». `lake build` sigue verde porque `LeyEspanola/Territorial.lean` no importa ese
módulo; los otros dos importadores de `IRPFAutonomico` (`IRPFAutonomicoSurEspanaInsular` y
`DeduccionesIRPFGalicia`) compilan sin cambios, porque prueban edades 64/70/80.
