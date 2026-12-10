# Propuesta de cierre de la flota 2

**12 de las 25 decisiones están cerradas o verificadas; 13 siguen abiertas.** De las trece, cuatro tienen
una parte que se puede cerrar con el texto delante —1.4 (el 3 % asturiano de la VPO), 4.2 (Madrid), 4.9 (IP
en obligación real) y 4.11 (el apartado 12 de la LETA)— y nueve son de alcance, de build o de auditoría:
1.1, 1.2, 1.3, 1.5, 2.4, 4.3, 4.5, 4.7 y 4.10. Además aparece un defecto nuevo, que no está en la lista de
las 25 y bloquea el cableado: el teorema asturiano del mínimo (§3.1).

Dos hallazgos que cambian la foto del informe anterior:

1. **El cierre del mínimo de edad dejó un módulo incoherente.** `IRPFAutonomicoNorte.minimoPorEdadEnAsturias`
   afirma 6.105 € a los 65 y se apoya en la lectura literal, pero `minimoDelContribuyenteDeEdad` ya usa la
   regla única con `incrementoDesdeEdadCumplida := true` por defecto: el teorema es falso y el módulo **no
   compilaría** en cuanto alguien lo importe. Hoy no se nota porque es uno de los 21 módulos que no están
   cableados. Es, por tanto, el primer bloqueo del punto 1.1.
2. **`ITPAJDAutonomicoResto.lean` ya no es el fichero que describe el informe.** Tiene 1.198 líneas y mtime
   de las 23:19 (el informe lo describe con 1.080 y «sin tocar desde las 19:31»). En la versión actual ya no
   aparecen al menos cuatro de los catorce defectos auditados —Baleares con la DA 5.ª y los 270.151,20 €,
   Canarias citando arts. 31 a 34, 36 y 37, la fuente foral como art. 49 de la Ley 22/2009 y la firma de
   `escalaHastaYGeneral` con el tope en céntimos—, y el defecto más gordo del informe (el tope balear de
   350.000 €) **no existe en la norma**. No hay hilo corrector ni informe de esa corrección: hay que
   decidir si se re-audita la versión actual o se da por buena.

**Método.** Lectura de [decisiones-pendientes-flota2.md](decisiones-pendientes-flota2.md),
[resuelto-ccaa-flota2.md](resuelto-ccaa-flota2.md) y [contraste-legalitas-flota2.md](contraste-legalitas-flota2.md);
recorrido estático de imports sobre el árbol; textos de `fuentes/es/`; y consulta en línea al BOE y a los
portales autonómicos solo para lo que no está en `fuentes/` (se indica en cada punto). **No se ha editado
ningún `.lean`, no se ha ejecutado `lake` ni `lean` y no hay commit.** Las citas de línea son las de este
árbol, a 10 de diciembre de 2026, 00:45.

---

## 1. Estado verificado del árbol

**Cableado.** Recorrido de imports desde `LeyEspanola`: **248 módulos, 227 alcanzables, 21 no alcanzables**,
y son exactamente los 21 de la flota (los cinco de `IRPF/`, los nueve de `Territorial/`, los tres de
`AEAT/`, los tres de `Autonomos/` y `API/ContratosJSON`). `LeyEspanola.lean` no importa `AEAT`,
`Autonomos` ni `API`; `LeyEspanola/IRPF.lean` no importa `Liquidacion`, `LiquidacionAutonomo`,
`ArrendamientoDetallado`, `FIFOValoresYCripto` ni `HerenciasYTransmisionesComplejas`; `Territorial.lean`
importa 4 de 13.

**El árbol no está quieto.** `git status` da 155 entradas: 5 ficheros trackeados modificados —
`LeyEspanola.lean` (+50 líneas de import), `LeyEspanola/IRPF.lean` (+4), `LeyEspanola/IRPF/Minimos.lean`
(+141/−22), `LeyEspanola/LGT.lean` (+7) y `fuentes/FUENTES.md` (+49)— y 150 sin trackear. Hay ficheros de
`revision/cobertura/` escritos hasta las 23:58. Cualquier `lake build` que se lance ahora mide un árbol en
movimiento.

**Atajos prohibidos.** Cero `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by` o `unsafe` en los
21 módulos (grep sobre las 21 rutas; 28.886 líneas en total).

---

## 2. (a) Puntos ya resueltos — 12

### 2.1 · Cierre del 2026-12-09 (4 puntos)

| Punto | Dónde está aplicado | Verificación |
|---|---|---|
| 2.1 mínimo por edad a los 65 | `Minimos.edadDelIncrementoCon` / `incrementoPorEdadCon`, `Minimos.Criterios.incrementoDesdeEdadCumplida := true` (`Minimos.lean:197`), `edadAlDevengo` (`:543`), `ParametrosIRPFAutonomico.minimoDelContribuyenteDeEdad` con `(c : Minimos.Criterios := {})` (`IRPFAutonomico.lean:303-309`) | Confirmado. **Residuo: `IRPFAutonomicoNorte` (§3.1).** |
| 2.2 citas del 67.1.b) | `Liquidacion.lean:82-83, 155-166, 438, 504, 774, 850-860` | Confirmado: las nueve citas y la de `cuotaLiquidaEstatal` dicen 67.1.b) o desdoblan 67.1.a)/b); las `77.1.a)` se mantienen |
| 2.3 inmuebles del art. 85.1 en el flujo | `Liquidacion.Datos.inmueblesImputados` (`:233`), `imputacionesArt85` (`:341-342`), integración en base general por 48.a) (`:378`) | Confirmado. Queda la simplificación declarada de una sola fila en `[0089]` |
| 4.12 casillas 0591/0606/0605 | `CasillasModelo100.lean:551-555` (c0591), `:594-603` (c0605/c0606), `:834, 849-851` (proyección), teoremas `c0591_sonLasRetencionesNoPracticadas`, `c0606_sonLasRetencionesDeLaDirectiva`, `c0605_sonLasDosPartidasDeLaLetraD` (`:1193-1210`) | Confirmado: cada casilla recibe su concepto y el `example` de 300/200/100+50 € fija el reparto |

### 2.2 · Cierre de Galicia y Baleares (4 puntos)

| Punto | Dónde está aplicado | Verificación |
|---|---|---|
| 3.1 Galicia 22.000,01 € | `DeduccionesIRPFGalicia.lean:253-268` (cita literal de 5.Dos.1.a y 2.a), `fronteraDeLosVeintidosMil` (`:917-922`) | Confirmado contra `fuentes/es/BOE-A-2011-18161.md`, art. 5.Dos |
| 3.2 Dieciséis vivo y 5.Ocho con cuatro letras | `DeduccionesIRPFGalicia.lean:183-195, 654-686, 1075-1097` | Confirmado: efectos desde 1-1-2025 por la Ley 5/2025, DF 3.ª.2.a; el tope de 100 € es único |
| 4.1 Galicia: 20 % y tope de 600 € | `DeduccionesIRPFGalicia.lean:207-247` (los dos criterios en `false`), `criterioDeLaAEATPorDefecto` (`:961-987`) | Confirmado: las dos lecturas restrictivas, con el criterio de la AEAT citado |
| 4.6 Baleares 5.550 € | `IRPFAutonomicoSurEspanaInsular.lean:103-126` (de `Duda:` a `Interpretación`), `fronteraDeLosSesentaYCincoEnBalears` (`:545-556`), `seisMilCientoCincoEsElDiezPorCientoDelGeneral` (`:558-562`) | Confirmado contra `fuentes/es/BOE-A-2014-6925.md`, art. 2 |

### 2.3 · Verificados como ya resueltos en esta revisión (4 puntos)

**3.3 · Castilla-La Mancha, 500 €.** El descarte del corrector es correcto. La Ley 1/2026, de 26 de marzo
(`BOE-A-2026-23387`), eleva el tope «de 450 a 500 euros» en su art. 18 y su disposición final sexta lo
aplica «a hechos imponibles producidos a partir del periodo impositivo iniciado el 1 de enero de 2025» —la DF 6.ª limita esa retroacción a las
deducciones de IRPF del art. 18—. Está corroborado por la consulta 87/2026 del portal tributario de la
Junta, que transcribe la DF 6.ª. **No hay cambio que hacer**; el punto se puede dar por cerrado.
`DeduccionesIRPFRestoCCAA.lean:1198-1204`.

**3.4 · Arrendamiento: el 3 % sí está topado.** El informe dice que el módulo «admite un 1 % y también un
10 %». No es así: `DatosDelInmueble.amortizacionAnual` aplica `Nat.min i.porcentajeDeAmortizacion
Reglamento.porcentajeAmortizacionInmueble` (`ArrendamientoDetallado.lean:397-398`), con
`porcentajeAmortizacionInmueble := 300` (`ReglamentoIRPF.lean:991`), y el `example` de `:430` lo fija: un 10 %
declarado da 4.410 €, el 3 % de 147.000 €. Es lo que dice el art. 23.1.b) LIRPF («si no excede del resultado
de aplicar el 3 por ciento…») y el art. 14.2.a) RIRPF. El suelo del 1 % que pedía la auditoría **no está en
el texto** y no debe codificarse. El fichero no se ha tocado desde las 21:47, así que el error es del
informe, no un cambio posterior. **Punto cerrado.**

**4.4 · Andalucía, art. 11.5.** El texto consolidado (Ley 5/2021, con las modificaciones de la Ley 8/2025
con efectos 1-1-2025) dice en el apartado 5: «Esta deducción es incompatible con la aplicación de la
deducción autonómica por adopción de hijos en el ámbito internacional regulada en el artículo 12 y con la
aplicación de la deducción para familia numerosa del artículo 14». La lectura estricta que adoptó el
corrector —solo opera cuando concurren las dos deducciones— es la literal. **Se mantiene, sin cambio.**
Quedan como criterios las tres bifurcaciones de reparto (`reduccionValenciaSobreElTotal`,
`incompatibilidadComoMaximo`, `limitaALaCuotaIntegra`), que el texto no resuelve.

**4.8 · Modelo 130 y la opción del art. 110.5 RIRPF.** El art. 110.5 es una regla cerrada: exige cifra de
negocios inferior a 250.000 €, cuota diferencial negativa con pagos fraccionados, opción en la declaración
censal de diciembre, y fija el pago en «el 25 por ciento del resultado de aplicar … el tipo medio de
gravamen general estatal y autonómico». No autoriza restar retenciones, y el art. 110.3 solo remite a «los
apartados anteriores» —1 y 2—, que no incluyen el 5. El módulo hace lo correcto y lo declara en `Dudas`; la
justificación del informe («por la remisión del 110.3 a los apartados anteriores») describe bien el
resultado pero no el motivo: el motivo es que el 110.5 es autónomo. **Nada que cambiar hasta el modelo 130
de 2027.**

---

## 3. (b) Resolubles objetivamente contra el BOE

### 3.1 · El teorema asturiano del mínimo (residuo del 2.1) — **bloquea el 1.1**

**Qué.** `IRPFAutonomicoNorte.lean:596-626` sigue afirmando «los incrementos entran a los 66 y a los 76 años
cumplidos —a los 65 y a los 75 no hay incremento—» y `minimoPorEdadEnAsturias` exige que
`minimoDelContribuyenteDeEdad 65 = 6.105 €`. Con la regla única desplegada, esa aplicación devuelve
6.105 + 1.265 = **7.370 €**, de modo que el teorema es falso y el módulo no elabora.

**Texto.** LIRPF art. 57.2: «Cuando el contribuyente tenga una edad superior a 65 años, el mínimo se
aumentará en 1.150 euros anuales. Si la edad es superior a 75 años, el mínimo se aumentará adicionalmente en
1.400 euros anuales»; art. 61.3.ª: las circunstancias «se realizará[n] atendiendo a la situación existente
en la fecha de devengo»; Ley 22/2009 art. 46.2.e): las comunidades no podrán regular «los conceptos ni las
situaciones personales y familiares comprendidos en cada uno de los mínimos … ni las normas para su
aplicación previstas en el artículo 61». `fuentes/es/BOE-A-2006-20764.md` (arts. 57 y 61) y
`fuentes/es/BOE-A-2009-20375.md` (art. 46).

**Cambio recomendado.** Dos alternativas, y solo una es coherente:

- (a) **Adoptada:** actualizar el teorema y el docstring a la lectura de la AEAT —65 → 7.370 €, 75 → 8.910 €,
  66/70/80 sin cambio— y borrar la frase «los incrementos entran a los 66 y a los 76». Es lo que exige el
  art. 46.2.e): la comunidad no puede fijar una regla de edad distinta, y un módulo autonómico tampoco
  puede cambiar el criterio por su cuenta.
- (b) Mantener el teorema literal pero pasando `{ incrementoDesdeEdadCumplida := false }` en cada llamada,
  con un `Interpretación:` que diga que es la lectura literal y que el modelo no la adopta. Es más ruido
  para el mismo resultado.

**Materialidad.** Con (a) cambian dos cifras —65 → 7.370 € y 75 → 8.910 €—, y las demás no; sin el arreglo,
el primer `import LeyEspanola.Territorial.IRPFAutonomicoNorte` rompe el build.

### 3.2 · Asturias, ITPAJD: el 3 % de la VPO no exige vivienda habitual

**Qué.** El registro `asturias` (`ITPAJDAutonomicoResto.lean:371-398`) aplica el 3 % a
`.viviendaDeProteccionOficial` sin apagar `exigeViviendaHabitual` —que por defecto es `true`
(`ITPAJDAutonomico.lean:370`)— y el docstring (`:343-348`) añade «que vayan a constituir la vivienda habitual
del adquirente».

**Texto.** Decreto Legislativo 2/2014 de Asturias (`BOE-A-2015-945`), art. 27, según la información de los
Servicios Tributarios del Principado: «Se aplica un tipo reducido del 3% en **segundas o ulteriores**
transmisiones de viviendas calificadas de protección pública por el Principado de Asturias … siempre que
concurran las circunstancias que establece el artículo 27». No menciona vivienda habitual.

**Cambio recomendado.** Añadir `exigeViviendaHabitual := false` a la entrada
`.viviendaDeProteccionOficial` y quitar «que vayan a constituir la vivienda habitual» del docstring. La
condición de «segunda o ulterior» no tiene campo en `HechoGravado`: declararla como `Simplificación:` con
caso y fuente, o añadir el campo si se quiere comprobar. De los catorce defectos del informe, este es el
único que he podido confirmar en la versión actual del fichero; los demás no los he re-auditado uno a uno.

### 3.3 · LETA art. 38 ter.12: la línea que falta en el inventario

**Qué.** `CotizacionRETA.lean` inventaría `[LETA 38ter.3, .4, .7, .8, .9, .10, .11]` y **no** el apartado 12.

**Texto.** Ley 20/2007, art. 38 ter.12: «Las reducciones de cuotas previstas en este artículo se financiarán
con cargo a las aportaciones del Estado a los presupuestos de la Seguridad Social destinadas a financiar
reducciones en la cotización».

**Cambio recomendado.** Añadir a la lista «No formalizado»:
`- [LETA 38ter.12] no formalizado: la financiación de las reducciones con cargo a las aportaciones del Estado a los presupuestos de la Seguridad Social no contiene regla de cómputo para el contribuyente.`
Es un cambio de inventario, sin tocar teoremas.

### 3.4 · IP en obligación real: el criterio por defecto debe ser `false`

**Qué.** `ISDyIPAutonomico.Criterios.minimoAutonomicoParaNoResidentes : Bool := true` (`:126`), aplicado en
`:483` y en `ISDyIPAutonomicoResto.lean:714`.

**Texto.** LIP art. 28.Tres: «El mínimo exento señalado en el apartado anterior [los 700.000 €] será
aplicable en el caso de sujetos pasivos no residentes que tributen por obligación personal de contribuir y a
los sujetos pasivos sometidos a obligación real de contribuir». Disposición adicional cuarta: «Los
contribuyentes no residentes tendrán derecho a la aplicación de la normativa propia aprobada por la
Comunidad Autónoma donde radique el mayor valor de los bienes». `fuentes/es/BOE-A-1991-14392.md`.

**Lectura.** El art. 28.Tres es la regla específica del mínimo y remite al apartado *Dos* (700.000 €), no al
*Uno* (el que aprueba la comunidad): para el no residente, el mínimo es el estatal. La DA 4.ª le abre la
normativa autonómica, pero las normas autonómicas que este módulo instancia condicionan su mínimo a la
obligación personal —el propio docstring de `ISDyIPAutonomicoResto.lean:145-155` transcribe el art. 8 balear
(«que residen habitualmente en las Illes Balears») y el art. 14.1 extremeño («en el supuesto de obligación
personal»)—. Con `true` el modelo aplica un mínimo que esas normas no conceden.

**Cambio recomendado.** `minimoAutonomicoParaNoResidentes := false` por defecto, manteniendo el criterio y
los `example` de las dos ramas. Antes de extenderlo a las cinco comunidades del módulo base hay que leer la
rúbrica del mínimo de cada una (Madrid, Galicia, Cataluña, Andalucía, Valencia): si alguna no lo condiciona
a la residencia, el criterio debe seguir siendo por comunidad.

### 3.5 · Madrid, art. 11 bis.3: la oración de relativo (solo precisión)

**Qué.** El módulo aplica las dos condiciones —183 días y 8.000 € de rentas— a *todas* las personas del
apartado 2 y lo declara `Interpretación:` «que es la lectura que más restringe la deducción»
(`DeduccionesIRPFMadrid.lean:112-121`).

**Texto.** Decreto Legislativo 1/2010 de Madrid (`BOCM-m-2010-90068`), art. 11 bis.3: «solo se tendrán en
consideración los ascendientes y descendientes por los que el contribuyente tenga derecho a la aplicación
del mínimo por ascendientes y descendientes, así como el cónyuge y los colaterales hasta el segundo grado de
parentesco por consanguinidad **que convivan** con el contribuyente durante más de 183 días del periodo
impositivo…». La relativa se cuelga del cónyuge y los colaterales; los ascendientes y descendientes tienen su
propia puerta —el mínimo—, que ya exige en la LIRPF rentas ≤ 8.000 € (art. 58.1) y convivencia de al menos
la mitad del período (arts. 58.1 y 59.1).

**Cambio recomendado.** Ninguno en las cifras: para ascendientes y descendientes las dos lecturas coinciden
salvo en la frontera exacta (183 días vs «al menos la mitad»). Basta reescribir el `Interpretación:` para
decir que la lectura adoptada no añade requisitos que el mínimo no exija ya. Si prefieres, se puede pasar a
`Criterios` con `true` = relativa ceñida al cónyuge y colaterales.

---

## 4. (c) Lo que necesita tu decisión

### C.1 · Cablear los 21 módulos y compilar una vez (1.1 y 1.2)

Sin cambio desde el informe: siguen 21 de 248 fuera del build. La propuesta concreta es crear
`LeyEspanola/AEAT.lean`, `LeyEspanola/Autonomos.lean` y `LeyEspanola/API.lean`, añadir cinco imports a
`LeyEspanola/IRPF.lean` y nueve a `LeyEspanola/Territorial.lean`, e importar los tres agregadores nuevos
desde `LeyEspanola.lean`. **Requisito previo: §3.1**, o el build fallará por Asturias y parecerá un problema
de integración.

**Decisión:** (a) cablear y compilar, con el árbol congelado; (b) dejarlo y asumir que 21 módulos no se
comprueban. Recomiendo (a), en un solo turno y sin otros agentes escribiendo. Hoy hay cinco ficheros
trackeados con cambios sin commit y 150 sin trackear: sin congelar, `lake build` no dice nada útil.

### C.2 · Legálitas (1.3)

Las 20 auditorías se cerraron contra el BOE y varias conclusiones refutan al auditor (los descartes de
Galicia, Castilla-La Mancha y el tope balear de ITPAJD). **Decisión:** (a) archivar el contraste para los 18
módulos corregidos; (b) reprogramar solo las consultas de los puntos que sigan opinables —4.3, 4.5, 4.7,
4.9—. Recomiendo (a) y, si se reprograma algo, que sea la duda catalana del 612-3.3, que es la única con dos
cifras públicas en circulación.

### C.3 · ITPAJD: re-auditar la versión actual (1.4)

El fichero cambió después del informe y ya no contiene cuatro de los catorce defectos; el más grave del
informe (tope balear de 350.000 €) es un error de la auditoría: el art. 10.c) y d) de `BOE-A-2014-6925`
escriben 270.151,20 €, y la DA 5.ª lo hace móvil **hacia arriba** (hasta el 40 %, con suelo de 331.859,70 €
para la vivienda tipo). Lo que el texto sí permite es que la orden autonómica haya elevado esos 270.151,20 €
también para las letras c) y d).1.ª y 2.ª: el módulo usa la cifra fija en tres entradas y el 115 % solo en
d).3.º. **Decisión:** ¿se re-audita el fichero actual contra la Orden 5/2026 (BOIB) antes de cablearlo, o se
acepta tal cual y se anota la duda? Recomiendo re-auditar solo las tres entradas afectadas y el art. 27
asturiano (§3.2), no lanzar otro corrector de 14 defectos.

### C.4 · Auditoría de `CasillasModelo303Y130` (1.5)

Sigue sin auditar. El informe recomendaba contrastar las casillas 04/07/15/16/19 «contra la Orden
EHA/672/2007»; la Orden EHA/672/2007 es, en efecto, la de los modelos 130 y 131, y el módulo ya la cita
junto con la Orden EHA/3786/2008 (modelo 303) y las instrucciones de la AEAT. **Decisión:** auditar el
módulo (996 líneas) o aceptar su propia trazabilidad documental. Recomiendo auditarlo: es el único de la
flota que nunca ha visto un auditor y consume dos módulos más.

### C.5 · El art. 38.1 modelado tres veces (2.4)

Sin cambio: `HerenciasYTransmisionesComplejas.ReinversionEnViviendaHabitual:941`,
`ReglamentoIRPF.ReinversionEnViviendaHabitual:1348`, `GananciasPatrimoniales.ReinversionVivienda:1872` y
`ReinversionRentaVitalicia:2129`. **Decisión:** cuál es la fuente de verdad y si se unifica. Elegir
`Herencias` obliga a reescribir `Pruebas/AdversarialesRIRPF.lean:755-770`, que usa los campos de
`ReglamentoIRPF`; elegir `ReglamentoIRPF` obliga a mover el teorema de prorrateo. Recomiendo no tocarlo ahora
y dejar escrito que la fuente de verdad es `Herencias`, para que el cuarto copión no invente otra.

### C.6 · Cataluña, art. 612-3.3 (4.3)

El módulo cita el apartado así: «si alguno de los declarantes se encuentra en alguna de las circunstancias
especificadas por la letra a del apartado 1 **y** por el apartado 2, el importe máximo de la deducción es de
1.000 euros, y el de la suma de las bases … de la unidad familiar es de 45.000 euros». El texto consolidado
que publica el Código tributario en la redacción que he podido consultar dice 600 € y 30.000 € para ese
mismo supuesto. **No he podido fijar la redacción vigente en 2025** (Decreto Legislativo 1/2024,
`BOE-A-2024-6951`, con las reformas de 2025 y 2026): hay dos versiones en circulación y no están en
`fuentes/`. **Decisión:** conseguir el consolidado de 612-3.3 y, con él delante, ratificar `false` (basta una
de las dos circunstancias) o pasar a `true` (exige ambas). Recomiendo bajar el texto antes de tocar el
criterio: el caso del matrimonio con 40.000 € de base y sin familia numerosa da 1.000 € con `false` y 0 € con
`true`, y esa es la única bifurcación de la flota con dos cifras oficiales discrepantes.

### C.7 · Resto de comunidades: las diez simplificaciones (4.5)

Siguen las 15 marcas `Simplificación:` del fichero (2.066 líneas). Cada una tiene `Caso:` y `Fuente:`, y la
balear del art. 6 ter.8 está confirmada en `fuentes/es/BOE-A-2014-6925.md`. **Decisión:** aceptarlas en
bloque o abrir las que cambian cuantía (topes de tercer año de Aragón y Castilla-La Mancha, prorrateo canario
del art. 12.3). Recomiendo aceptarlas en bloque: el riesgo es de lectura, no de cálculo.

### C.8 · FIFO y criptoactivos (4.7)

Los tres criterios siguen en `Criterios` (`FIFOValoresYCripto.lean:207-237`). El de la letra e) está bien
anclado en el texto: el art. 33.5.e) habla de «elementos patrimoniales», ventana solo posterior («dentro del
año siguiente») e integración íntegra; las letras f) y g) hablan de «valores o participaciones» con ventana
anterior o posterior. El de la permuta (art. 37.1.h) y 35.1.a) y el de la recompra son lecturas. **Decisión:**
ratificar los tres o cambiar el de la permuta. Recomiendo ratificarlos: el texto no da otra cosa y están
probados en ambos sentidos.

### C.9 · Asturias 2025 y el IP en obligación real (4.9)

(i) La reforma asturiana de la Ley 3/2025 y su aplicación a 2025 sigue como `Interpretación:`
(`IRPFAutonomicoNorte.lean:603-611` en la parte que sobrevive tras §3.1). Formalizarla exige el régimen
anterior y ~15 teoremas. **Decisión:** dejarlo o abrirlo. Recomiendo dejarlo.

(ii) El IP en obligación real: ver §3.4, que propone `false`. Si aceptas, es un cambio de una línea más los
`example`.

### C.10 · Las tres simplificaciones que ocultan magnitud (4.10)

`CasillasModelo100` deja `[0057]` (Copa América) y `[0058]` (rendimientos artísticos excepcionales, DA 60.ª)
a cero; `VerificacionBorradorRenta` usa una tolerancia de un céntimo que el propio módulo declara sin fuente
legal (`:73-84, 298-304`); `LibroFacturasYModelo303` trunca al volver de `Saldo` a `Centimos` (`:91`).
**Decisión:** aceptarlas (están declaradas con caso) o formalizar `[0058]`. Recomiendo aceptar las tres y,
si se toca una, `[0058]`: la DA 60.ª es una regla aritmética —30 % del exceso sobre el 130 % de la media
trienal— que el modelo ya sabe hacer.

### C.11 · CotizacionRETA: criterio anual y el 38ter.12 (4.11)

El criterio anual (regularizar «en el año» en que concurre la circunstancia, art. 38ter.6 ¶3) está
argumentado en el módulo y no contradice el texto. **Decisión:** mantenerlo. El apartado 12 se añade como
inventario (§3.3), no como regla.

### C.12 · Publicar o no los 21 módulos

Los 21 ficheros están sin trackear. **Decisión:** ¿se commitean tal cual (con §3.1 y §3.2 corregidos) o se
espera al build? Recomiendo corregir, cablear, compilar y commitear en ese orden, en un solo turno.

---

## 5. Correcciones al informe anterior

1. **3.4 está mal descrito.** El módulo sí topa el 3 % y el suelo del 1 % no existe en el texto. No hay nada
   que decidir.
2. **1.4 está desactualizado.** El fichero tiene 1.198 líneas y mtime 23:19; cuatro defectos auditados ya no
   están, y el tope balear de 350.000 € es un error de la auditoría. El «no se lanzó hilo corrector» es
   cierto para la flota, pero el fichero se tocó después del informe y nadie lo documentó.
3. **3.3, 3.4, 4.4 y 4.8 son cerrables sin cambio de código**, y el informe los dejaba como dudas abiertas.

---

## 6. Las 25 decisiones, una por una

| # | Punto | Estado | Qué falta |
|---|---|---|---|
| 1.1 | 21 módulos fuera del build | abierto (c) | Cablear y compilar (§C.1) |
| 1.2 | Nadie compiló el árbol | abierto (c) | Congelar y `lake build` (§C.1) |
| 1.3 | Legálitas caído | abierto (c) | Archivar o reprogramar (§C.2) |
| 1.4 | ITPAJD sin corregir | **medio** | Asturias §3.2; re-auditar el resto (§C.3) |
| 1.5 | CasillasModelo303Y130 sin auditar | abierto (c) | Auditar (§C.4) |
| 2.1 | Mínimo a los 65 | cerrado; residuo | §3.1 |
| 2.2 | Citas del 67.1.b) | cerrado | — |
| 2.3 | Escala del 85.1 en el flujo | cerrado | — |
| 2.4 | Art. 38.1 tres veces | abierto (c) | Elegir fuente de verdad (§C.5) |
| 3.1 | Galicia 22.000,01 € | cerrado | — |
| 3.2 | Galicia Dieciséis y 5.Ocho | cerrado | — |
| 3.3 | CLM 500 € | **cerrado y verificado** | — |
| 3.4 | Arrendamiento 1 % / 3 % | **cerrado y verificado** | — |
| 4.1 | Galicia 20 % y 600 € | cerrado | — |
| 4.2 | Madrid 11 bis.3 | abierto (b) | Precisar el docstring (§3.5) |
| 4.3 | Cataluña 612-3.3 | abierto (c) | Texto vigente + criterio (§C.6) |
| 4.4 | Andalucía 11.5 | **cerrado y verificado** | — |
| 4.5 | Diez simplificaciones autonómicas | abierto (c) | Aceptar en bloque (§C.7) |
| 4.6 | Baleares 5.550 € | cerrado | — |
| 4.7 | FIFO: tres criterios | abierto (c) | Ratificar (§C.8) |
| 4.8 | Modelo 130 / 110.5 | **cerrado y verificado** | — |
| 4.9 | Asturias 2025; IP obligación real | abierto (c) + (b) | §3.4 y §C.9 |
| 4.10 | Tres simplificaciones menores | abierto (c) | Aceptar o formalizar `[0058]` (§C.10) |
| 4.11 | CotizacionRETA: año y 38ter.12 | abierto (b) | Inventariar 38ter.12 (§3.3) |
| 4.12 | Casillas 0591/0606/0605 | cerrado | — |

**Recuento:** 12 cerrados (8 por los dos cierres y 4 verificados ahora); 13 abiertos, de los que 4 tienen
una parte con arreglo objetivo (§3) y 9 necesitan tu decisión (§4). Más el defecto nuevo de §3.1, que no
estaba en la lista.

---

## 7. Orden propuesto, si se aprueba

1. **§3.1** (Asturias, teorema del mínimo). Sin esto, el cableado falla y el fallo se confunde con un
   problema de integración.
2. **§3.2, §3.3, §3.4 y §3.5** (Asturias ITPAJD, inventario LETA, IP `false`, docstring de Madrid).
3. **Decidir §C.6** (Cataluña): bajar el consolidado de 612-3.3 antes de tocar nada.
4. **§C.1**: crear los tres agregadores, ampliar los dos existentes, congelar el árbol y `lake build` una vez.
5. Solo entonces, §C.3 (re-auditar ITPAJD) y §C.4 (auditar CasillasModelo303Y130).
6. Commit único de los 21 módulos, con el build en verde y las correcciones de 1 a 4 dentro.

---

### Lo que este documento no puede afirmar

- **Que el árbol compile.** No se ha ejecutado `lake` ni `lean`, por restricción expresa. La afirmación sobre
  `IRPFAutonomicoNorte` es lógica —el teorema contradice el valor por defecto—, no el resultado de una
  compilación.
- **La redacción vigente en 2025 de 612-3.3** (Cataluña). Hay dos versiones publicadas con cifras distintas y
  ninguna norma catalana está en `fuentes/`.
- **El importe de la Orden 5/2026 balear** para las letras c) y d).1.ª y 2.ª del art. 10. La DA 5.ª permite
  elevarlo; el módulo usa la cifra fija en esas tres entradas y el 115 % solo en d).3.º.
- **La condición de residencia de las normas de Madrid, Galicia, Cataluña, Andalucía y Valencia** para el
  mínimo exento del IP, que es lo que decidiría si el criterio de §3.4 se extiende a todo el módulo base.
