# Resuelto: los cuatro puntos autonómicos de la flota 2 (Galicia y Baleares)

Cierra los puntos **3.1, 3.2, 4.1 y 4.6** de [decisiones-pendientes-flota2.md](decisiones-pendientes-flota2.md),
que quedaban abiertos por falta de texto oficial: las auditorías y los correctores de Galicia y de IRPF
Sur se apoyaban en el resumen de ATRIGA y en dos capítulos del manual de la AEAT, no en la norma. Aquí
se decide contra el **texto consolidado vigente para el ejercicio 2025**, descargado de la API de
legislación consolidada del BOE el 9 de diciembre de 2026 y guardado en `fuentes/es/` para que la
decisión sea verificable sin salir del repositorio.

Ningún punto queda para Pablo: las cuatro decisiones son las que el texto sostiene, y donde el texto
deja margen se sigue el criterio publicado por la AEAT, citado con su URL.

## Cuadro de decisiones

| Punto | Decisión | Fuente (norma, artículo, fecha de redacción, URL) | Ficheros:líneas | Compilación |
|---|---|---|---|---|
| **3.1** Galicia, umbral 22.001 € frente a 22.000,01 € | **22.000,01 €**, en las dos letras. La cifra 22.001 € no existe en la norma: el informe de auditoría la leyó mal y el descarte del corrector era correcto. No cambia ningún importe; se refuerza la cita y se añade la frontera | D.Leg. 1/2011 de Galicia, art. 5.Dos.1.a) («sea mayor o igual de 22.000,01 euros») y 5.Dos.2.a) («esté comprendida entre 22.000,01 y 31.000 euros»), redacción vigente desde el 1-1-2025 (`BOE-A-2025-2145`), idéntica, para este apartado, a la que introdujo la Ley 12/2014, de 22 de diciembre (`BOE-A-2015-2606`); sin cambios en la consolidación de 4-5-2026. https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto/bloque/a5 · contraste: manual AEAT de Renta 2025, «Por nacimiento o adopción de hijos», tabla «mayor o igual a 22.000,01 / menor o igual a 22.000» | `DeduccionesIRPFGalicia.lean:255-266` (cita del umbral), `:891-898` (frontera en céntimos, 22.001 € y 31.000 €), `:917-922` (`fronteraDeLosVeintidosMil`) | `lake env lean` → código 0, sin salida |
| **3.2** Galicia, apartado Dieciséis y letras del 5.Ocho | **Dieciséis vigente y aplicable a 2025**: lo suprimió la Ley 5/2024 con efectos 1-1-2025 y lo reañadió el art. 2.Uno de la Ley 5/2025 con efectos **retroactivos desde el 1-1-2025** (su DF tercera.2.a), no desde 2026. Se queda en «no formalizado» porque se cuantifica con los tipos medios de gravamen, sin porcentaje ni tope. **5.Ocho con cuatro letras**: a) contrato en el ejercicio, b) uso exclusivo del hogar, c) las dos prohibiciones (cambio de compañía y otras líneas), d) límite único de 100 €; no hay letra e) ni remapeo | D.Leg. 1/2011, art. 5.Dieciséis y 5.Ocho.a)-d); art. 2 de la Ley 5/2024 (`BOE-A-2025-2145`) y art. 2 de la Ley 5/2025 (`BOE-A-2026-3385`) y su DF tercera.2.a): «lo dispuesto en los apartados dieciséis y veintidós del artículo 5 ... surtirá efectos desde 1 de enero de 2025». El texto consolidado lo repite en nota al pie del artículo. https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2011-18161/texto/bloque/a5 · manual AEAT, página del art. 5.Dieciséis para Renta 2025 | `DeduccionesIRPFGalicia.lean:183-195` (Dieciséis y Diecisiete), `:654-686` (las cuatro letras del Ocho), `:1075-1097` (`nuevasTecnologias_topeUnico`) | ídem |
| **4.1** Galicia, 20 % en dos períodos y tope de 600 € | **Las dos lecturas restrictivas, con el mismo criterio**: el 20 % **no** alcanza a los dos períodos siguientes (`incrementoMunicipioPequenoEnPeriodosPosteriores := false`) y el tope de 600 € **solo** computa los hijos de tres años o menos (`topeCuidadoCuentaTodosLosHijos := false`). Es el criterio que publica la AEAT, y deja de ser una mezcla de lecturas | D.Leg. 1/2011, art. 5.Dos.1 párrafo final y 5.Dos.2 (la prórroga fija sus propias cuantías) y art. 5.Cinco, párrafo primero y letra a). Criterio: manual AEAT de Renta 2025 —«600 euros si se tienen dos o más hijos de 3 o menos años de edad», edad exigida «tanto para generar el derecho a la deducción como para hacer cómputo para la deducción incrementada»—; su tabla de los dos períodos siguientes no recoge el incremento. https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html y `.../nacimiento-adopcion-hijos.html` | `DeduccionesIRPFGalicia.lean:83-98` y `:121-133` (docstrings), `:207-247` (los dos `Criterios`), `:940-952` (dos lecturas), `:961-987` (`criterioDeLaAEATPorDefecto` y `criterioDeLaAEAT_frenteALasLecturasExtensivas`) | ídem |
| **4.6** Baleares, mínimo personal 5.550 € frente a 6.105 € | **5.550 €**. El art. 2 no incrementa el mínimo general: incrementa una lista cerrada (65/75 años, segundo a cuarto descendiente, ascendientes y discapacidad). Los 6.105 € del capítulo 14 del manual son una **errata** —son el 110 % de 5.550 €— y contradicen el apartado 8.3.2 y el ejemplo 5 del propio capítulo. La `Duda:` pasa a decisión | D.Leg. 1/2014 de Illes Balears, art. 2, en la redacción del art. 1 de la Ley 11/2023, de 23 de noviembre (`BOE-A-2023-24913`), sin reforma posterior; art. 57.1 de la LIRPF para los importes de partida. https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2014-6925/texto/bloque/a2 · AEAT 8.3.2 y ejemplo 5 del capítulo 14 | `IRPFAutonomicoSurEspanaInsular.lean:20-26` (cita), `:103-126` (decisión), `:545-556` (`fronteraDeLosSesentaYCincoEnBalears`), `:558-562` (`seisMilCientoCincoEsElDiezPorCientoDelGeneral`) | ídem |

## Lo que se ha movido en el código

### DeduccionesIRPFGalicia.lean

- **3.1.** El valor de `umbralVeintidosMilUnCentimo` no cambia —ya era 22.000,01 €—, pero su docstring
  cita ahora las dos letras literales, la versión de 2025 y la tabla del manual, y dice por qué no hay
  hueco: al ir los importes en céntimos, 22.000 € y 22.000,01 € son contiguos. Se añade
  `fronteraDeLosVeintidosMil`: con 22.000 € la deducción es de 360 €, con 22.000,01 € de 300 € y con
  22.001 € sigue siendo de 300 €, de modo que la cifra que el informe atribuía al apartado 2.a) no
  desplaza la frontera.
- **3.2.** El apartado Dieciséis deja de leerse como suprimido y readicionado «sin más»: se documenta que
  la readición de la Ley 5/2025 tiene efectos desde el 1 de enero de **2025**, que es lo que hace que la
  declaración de 2025 lo incluya y lo que explica que el manual de la AEAT de Renta 2025 le dedique
  página. Del 5.Ocho no cambia nada en el código —el modelo ya tenía las cuatro letras y `sinOtrasLineas`
  en la c)—; se añade la comprobación de la letra d), que es la que el módulo podía estar leyendo mal: el
  límite de 100 € es único para todas las cantidades del ejercicio, no por contrato
  (`nuevasTecnologias_topeUnico`).
- **4.1.** Cambia un valor por defecto, el del incremento del 20 % (`true` → `false`), y cambian los dos
  docstrings y el teorema que exhibía las dos lecturas. El tope de 600 € se queda como estaba (`false`)
  pero con el criterio de la AEAT detrás, no con una preferencia. Los dos teoremas nuevos fijan la
  coherencia: `criterioDeLaAEATPorDefecto` (los dos parámetros valen `false`) y
  `criterioDeLaAEAT_frenteALasLecturasExtensivas`, que mide lo que cuesta la otra lectura: 760 € frente a
  1.032 € en el mismo ejercicio, 272 € de diferencia entre un contribuyente de municipio pequeño con un
  hijo nacido el año anterior y dos hijos de 5 y 2 años.

### IRPFAutonomicoSurEspanaInsular.lean

- **4.6.** La `Duda:` del mínimo general balear se convierte en `Interpretación`, con el argumento del
  art. 2 y la refutación de los 6.105 € del manual (errata: 110 % de 5.550 €, y su propio ejemplo 5 del
  capítulo 14 da 5.550 €). Ninguna cifra del módulo cambia: `parametrosBalears.minimoContribuyente`
  sigue siendo el estatal y los incrementos por edad siguen siendo 1.820 € y 1.540 €, que llevan el
  mínimo a 7.370 € y 8.910 €. Se añaden dos comprobaciones: la frontera de edad —5.550 € a los 64, 5.550 €
  a los 65 con la lectura literal del art. 57.2 y 7.370 € desde la edad cumplida, que es la que el módulo
  comparte con `Minimos`— y la aritmética de la errata.

## Por qué estas decisiones y no las contrarias

**3.1.** El auditor sostenía que el tramo de la prórroga empezaba en 22.001 € y que el hueco de 0,99 € era
deliberado. El texto de 2025 dice «22.000,01» en las dos letras, y el de 2026 también: la auditoría leyó
el decimal como un punto de miles. El argumento del corrector —`tramosDeRenta_sinHueco`— era circular,
pero la conclusión era la correcta, y ahora tiene la cita literal y la comprobación de frontera.

**3.2.** Aquí las dos partes tenían media razón. El auditor acertó al decir que el Dieciséis no figuraba
en la redacción que entró en vigor el 1 de enero de 2025 —el texto consolidado de esa fecha lo publica
como «(Suprimido)», igual que el Diecisiete—, y el corrector acertó al decir que volvía a estar vivo,
pero no por lo que decía: no es que el consolidado lo publique vivo (eso solo pasa en la versión de
2026), es que la Ley 5/2025 le dio efectos desde el 1 de enero de 2025. La distinción importa para el
módulo: un lector que mire solo la versión consolidada de 2025 concluiría que no hay deducción, y la
declaración de 2025 sí la admite. La dejamos «no formalizada» porque su importe sale de aplicar los tipos
medios de gravamen a la subvención, y eso depende de la escala y de la base del contribuyente, no de una
cuantía del artículo.

**4.1.** El texto no dice si el 20 % alcanza a la prórroga ni a qué hijos cuenta el tope de 600 €. El
módulo tenía la lectura extensiva en el 20 % y la restrictiva en el tope, y esa mezcla no se sostenía con
ningún criterio publicado. La AEAT resuelve las dos en el mismo sentido restrictivo: su página del
nacimiento desarrolla el incremento dentro del bloque del período del nacimiento y su tabla de la
prórroga no lo repite; su página del cuidado de hijos dice expresamente «600 euros si se tienen dos o más
hijos de 3 o menos años de edad» y que la edad se exige «tanto para generar el derecho a la deducción
como para hacer cómputo para la deducción incrementada». Se aplican las dos tal cual, que es lo que
permite decir que el módulo sigue un criterio y no una preferencia.

**4.6.** El texto no deja margen: el art. 2 enumera lo que incrementa y el mínimo general no está en la
lista. Lo único que había era una contradicción interna del manual de la AEAT, y se resuelve con el
propio manual: su apartado 8.3.2 da 5.550 €, su ejemplo 5 del capítulo 14 da 5.550 € para una
contribuyente de menos de 65 años y la suma de su tabla —6.105 € más 1.265 €— da los mismos 7.370 € que
el texto, porque 6.105 es exactamente el 110 % de 5.550. La diferencia solo muerde por debajo de los 65
años y, en ese tramo, la cifra del texto es 5.550 €.

## Fuentes guardadas

| Norma | Fichero | Consolidación del BOE | Bloques usados |
|---|---|---|---|
| D.Leg. 1/2011, de 28 de julio, texto refundido de tributos cedidos de Galicia (`BOE-A-2011-18161`) | `fuentes/es/BOE-A-2011-18161.md` | 4 de mayo de 2026 | art. 5 (y art. 4 para la escala) |
| D.Leg. 1/2014, de 6 de junio, texto refundido de tributos cedidos de las Illes Balears (`BOE-A-2014-6925`) | `fuentes/es/BOE-A-2014-6925.md` | 24 de julio de 2026 | art. 2 (y art. 1 para la escala) |

Los dos ficheros llevan el mismo formato que los 66 que ya había —front matter con los metadatos del
BOE y el texto en Markdown con las notas de modificación al pie de cada artículo— y están dados de alta
en [fuentes/FUENTES.md](../fuentes/FUENTES.md), en una sección nueva que dice qué redacción rige en 2025
y con qué URL se consultó. La página de la API devuelve **todas** las versiones de cada bloque, cada una
con su `fecha_vigencia`: la última es la vigente y las anteriores permiten leer la redacción de 2025, que
es la que se ha usado aquí.

## Verificación

```
$ lake env lean LeyEspanola/Territorial/DeduccionesIRPFGalicia.lean
$ echo $?
0
$ lake env lean LeyEspanola/Territorial/IRPFAutonomicoSurEspanaInsular.lean
$ echo $?
0
```

Las dos órdenes terminan con código 0 y sin una sola línea de salida, ni avisos. Ninguno de los dos
ficheros contiene `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by` ni `unsafe`. No se ha
ejecutado `lake build` —hay otros agentes trabajando en el árbol—, no se ha tocado ningún fichero fuera
de la lista del encargo y no se ha hecho commit ni push.

## Lo que queda abierto, y no es una decisión

- **Cablear los módulos autonómicos.** Este trabajo no cambia el punto 1.1 de
  [decisiones-pendientes-flota2.md](decisiones-pendientes-flota2.md): los dos ficheros siguen sin estar en
  `LeyEspanola/Territorial.lean`, así que `lake build` no los compila. Es una decisión de alcance, no de
  derecho, y le corresponde al cierre de la flota.
- **El mínimo general balear en la ficha de la ATIB.** No se ha localizado una página de la ATIB con el
  importe del mínimo del contribuyente para 2025; el contraste se ha hecho con la norma y con el manual de
  la AEAT, que es lo que el texto permite. Si la ATIB publicara 6.105 €, sería la misma errata del manual y
  no desplazaría el art. 2.
- **Los otros dos apartados que la Ley 5/2025 readicionó con efectos de 2025.** El Veinticuatro (ELA) y el
  Veinticinco (libros de texto) siguen en la lista de «no formalizado» del módulo gallego por depender del
  importe de la ayuda; este trabajo confirma que también son aplicables a la declaración de 2025, y el
  docstring del Dieciséis lo dice, pero no los formaliza: quedan fuera del encargo.
