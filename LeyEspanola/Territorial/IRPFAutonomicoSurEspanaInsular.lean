import LeyEspanola.Territorial.IRPFAutonomico

/-!
# IRPF: escalas autonómicas de Illes Balears, Canarias, Castilla-La Mancha, Extremadura y la Región
de Murcia (ejercicio 2025)

`LeyEspanola.Territorial.IRPFAutonomico` deja el gravamen autonómico del IRPF como un registro de
parámetros por comunidad autónoma y formaliza cinco parametrizaciones: Madrid, Galicia, Cataluña,
Andalucía y la Comunidad Valenciana. Este módulo completa el mapa de las comunidades de régimen común
con las cinco de escalas cortas del sur peninsular y de los dos archipiélagos, y con los mínimos
personales y familiares propios de las dos que los sustituyen: Illes Balears —que eleva un 10 % una
parte de los mínimos estatales— y Canarias —que sustituye todos los importes—.

Citas que se abrevian en los docstrings ([LIRPF] es la del repositorio):

* [Balears 1] Decreto Legislativo 1/2014, de 6 de junio, por el que se aprueba el Texto Refundido de
  las Disposiciones Legales de la Comunidad Autónoma de las Illes Balears en Materia de Tributos
  Cedidos por el Estado (`BOE-A-2014-6925`), art. 1, en la redacción de la disposición final 2.1 de la
  Ley 12/2023, de 29 de diciembre (`BOE-A-2024-1569`), aplicable desde el 1 de enero de 2024.
* [Balears 2] Art. 2 del mismo texto refundido, «Incremento del mínimo personal y familiar», en la
  redacción del art. 1 de la Ley 11/2023, de 23 de noviembre (`BOE-A-2023-24913`), vigente en 2025 sin
  reforma posterior y transcrito en `fuentes/es/BOE-A-2014-6925.md`; consultado en la API de
  legislación consolidada del BOE el 9 de diciembre de 2026
  (https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2014-6925/texto/bloque/a2,
  consolidación de 24 de julio de 2026).
* [Canarias 18 bis] Decreto Legislativo 1/2009, de 21 de abril, por el que se aprueba el Texto
  Refundido de las disposiciones legales vigentes dictadas por la Comunidad Autónoma de Canarias en
  materia de tributos cedidos por el Estado (`BOC-j-2009-90008`), art. 18 bis, en la redacción de la
  disposición final undécima, apartado diecisiete, de la Ley 9/2025, de 23 de diciembre, de
  Presupuestos Generales de la Comunidad Autónoma de Canarias para 2026 (`BOE-A-2026-7560`), con
  efectos desde el 1 de enero de 2025.
* [Canarias 18 quater] Art. 18 quater del mismo texto refundido, añadido por la disposición final
  10.24 de la Ley 5/2024, de 26 de diciembre (`BOE-A-2025-4913`), con efectos desde el 1 de enero de
  2024, y redactado conforme a la corrección de errores publicada en el `BOC` núm. 38, de 24 de
  febrero de 2025 (`BOE-A-2025-5521`).
* [Castilla-La Mancha 13 bis] Ley 8/2013, de 21 de noviembre, de Medidas Tributarias de Castilla-La
  Mancha (`BOE-A-2014-1368`), art. 13 bis, añadido por el art. 1 de la Ley 9/2014, de 4 de diciembre
  (`BOE-A-2015-1628`), en vigor desde el 1 de enero de 2015 y sin reforma posterior.
* [Extremadura 1] Decreto Legislativo 1/2018, de 10 de abril, por el que se aprueba el texto refundido
  de las disposiciones legales de la Comunidad Autónoma de Extremadura en materia de tributos cedidos
  por el Estado (`BOE-A-2018-8159`), art. 1, en la redacción del art. 1.1 del Decreto-ley 4/2023, de
  12 de septiembre (`BOE-A-2023-21669`), con efectos desde el 1 de enero de 2023.
* [Murcia 2] Decreto Legislativo 1/2010, de 5 de noviembre, por el que se aprueba el Texto Refundido
  de las disposiciones legales vigentes en la Región de Murcia en materia de tributos cedidos por el
  Estado (`BOE-A-2011-10542`), art. 2, en la redacción del art. 56.2 de la Ley 14/2018, de 26 de
  diciembre (`BOE-A-2019-2039`), aplicable desde el 1 de enero de 2019.
* [AEAT] Agencia Tributaria, Manual práctico de Renta 2025: capítulo 15, «Gravamen autonómico», para la
  escala aplicable en el ejercicio 2025 a los contribuyentes residentes en cada comunidad autónoma, y
  apartado 8.3.2, «Mínimo del contribuyente», y capítulo 14, «Mínimo autonómico personal y familiar»,
  para los importes de los mínimos.

Formalizado:

* las cinco escalas autonómicas generales de 2025, con su tabla publicada en céntimos y puntos
  básicos: [Balears 1], [Canarias 18 bis], [Castilla-La Mancha 13 bis], [Extremadura 1] y
  [Murcia 2], cada una comprobada contra [AEAT];
* la regla balear del 10 % del art. 2 (`diezPorCientoMas`) y los mínimos que resultan: incrementos del
  mínimo del contribuyente de 1.820 € (más de 65 años) y 1.540 € (más de 75 años), mínimos por
  descendientes de 2.400 € —el primero, que la norma no eleva—, 2.970 €, 4.400 € y 4.950 €, y los
  2.800 € estatales por menor de tres años ([Balears 2]);
* los mínimos propios de Canarias del art. 18 quater: 5.606 € del contribuyente, 1.162 € y 1.414 €
  por edad, 2.424 €, 2.727 €, 4.040 € y 4.545 € por descendientes y 2.828 € por menor de tres años
  ([Canarias 18 quater]);
* las cinco parametrizaciones `ParametrosIRPFAutonomico` con su comunidad y el ejercicio 2025, la
  lista de las cinco, la lista de las diez comunidades parametrizadas del repositorio y los teoremas
  de importes de cada mínimo;
* la fidelidad de las cinco tablas publicadas (`desviacionMaximaDeLaTabla`): las cinco coinciden
  exactamente con la aritmética de sus tramos, sin el céntimo de redondeo de Madrid y Galicia;
* los tipos marginales de cada escala y su comparación: Canarias tiene el tipo máximo más alto de las
  cinco (26 %) y Extremadura el mínimo más bajo (8 %);
* los comparadores entre comunidades: se reutilizan `comparaCuotaGeneral`, `LaCuotaEsMenorQue` y
  `comunidadConLaCuotaMenor` del módulo base y se añaden el predicado `PorDebajoDe` con su instancia
  `Decidable`, la lista `comunidadesPorDebajoDe` con su pertenencia caracterizada, el comparador
  `comunidadConLaCuotaMayor` con sus teoremas y los resultados de la comunidad más barata y más cara
  de las cinco y de las diez para varias bases y unidades familiares.

Interpretación (Canarias, ejercicio 2025): la escala aplicable a 2025 es la que la Ley 9/2025 aprobó
con efectos desde el 1 de enero de 2025 —reforma retroactiva del art. 18 bis—, y no la tabla anterior
del primer tramo de 13.465 €, que solo rigió en 2024.
Caso: con 30.000 € de base liquidable general y un descendiente, Canarias tributa 2.648,05 €; con la
tabla anterior habría tributado 2.665,13 €, 17,08 € más.
Fuente: [Canarias 18 bis], que anota la modificación «con efectos de 1 de enero de 2025» por la
disposición final undécima de la Ley 9/2025, y [AEAT], cuya página de Canarias advierte de que esa
disposición «ha modificado, para el período impositivo 2025, la escala autonómica».

Interpretación (Balears, art. 2): el incremento del 10 % se aplica sobre cada uno de los importes
estatales que la norma enumera, y no sobre el mínimo personal y familiar en su conjunto, de modo que el
primer descendiente y el mínimo general del contribuyente quedan en la cifra estatal; y cuando el
importe enumerado es él mismo la suma de dos del art. 57 de la LIRPF —el mínimo del contribuyente mayor
de 65 años, que son los 5.550 € generales más los 1.150 € de edad— el 10 % se aplica sobre la suma y no
solo sobre el sumando de edad, de modo que el incremento sobre el mínimo general es de 1.820 € y no de
1.265 €.
Caso: una familia balear con un descendiente tiene un mínimo personal y familiar autonómico de
7.950 €, exactamente el estatal, mientras que con dos descendientes tiene 13.720 € frente a los
13.450 € estatales; si el 10 % se aplicara al conjunto, el primer caso daría 8.745 €. Y un contribuyente
balear de 70 años tiene un mínimo de 7.370 € —los 6.700 € del art. 57 incrementados en un 10 %— y uno de
80 años de 8.910 €; si el 10 % se aplicara solo al sumando de edad, tributarían con 6.815 € y 8.355 €.
Fuente: [Balears 2], que enumera los importes incrementados —edad del contribuyente, segundo, tercer
y cuarto y siguientes descendientes, ascendientes y discapacidad—, el art. 57 de la LIRPF
(`BOE-A-2006-20764`) para los importes de partida y, para el resultado, [AEAT] apartado 8.3.2, que da
7.370 € y 8.910 € para los contribuyentes de edad superior a 65 y a 75 años.

Interpretación (Balears, mínimo general del contribuyente): el mínimo general del contribuyente balear
del ejercicio 2025 es el estatal de 5.550 €, sin incremento. El art. 2 del texto refundido no eleva «el
mínimo del contribuyente» en bloque: incrementa un 10 % una lista cerrada de importes —letra a), «el
mínimo del contribuyente mayor de sesenta y cinco años y mayor de setenta y cinco años»; letra b), el
segundo, tercer y cuarto y siguientes descendientes; letra c), ascendientes; letra d), discapacidad—, y
el mínimo general no está en ella. De ahí que el mínimo del contribuyente balear sea de 5.550 € por
debajo de los 65 años —la cifra estatal, sin el 10 %— y de 7.370 € y 8.910 € a los 65 y a los 76, porque
el mínimo por edad del art. 57.1 de la LIRPF es un importe único de 6.700 € y 8.100 € que el 10 % eleva a
esas dos cifras. El capítulo 14 del manual de la AEAT publica en su tabla «6.105 euros anuales por
importe del mínimo por contribuyente general. Más 1.265 euros anuales por contribuyente mayor de 65
años», que es una errata: 6.105 € son el 110 % de 5.550 €, el mismo total de 7.370 € repartido entre los
dos sumandos, y esa cifra contradice su propio ejemplo 5 del mismo capítulo («El mínimo autonómico por
contribuyente al no ser doña R.R.T. mayor de 65 años es de 5.550 euros») y el apartado 8.3.2 («Con
carácter general: 5.550 euros anuales»).
Caso: un contribuyente balear de 45 años con un descendiente tributa 2.794,50 € con el mínimo general de
5.550 € y 2.744,55 € con el de 6.105 €; a los 64 años el mínimo sigue siendo 5.550 € y a los 65 ya son
7.370 € en las dos lecturas, porque el 10 % del manual recae sobre un mínimo general que el texto no
incrementa.
Fuente: `fuentes/es/BOE-A-2014-6925.md`, art. 2, en la redacción del art. 1 de la Ley 11/2023, de 23 de
noviembre (`BOE-A-2023-24913`), consultado en
https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2014-6925/texto/bloque/a2 el 9 de
diciembre de 2026; [AEAT] apartado 8.3.2, capítulo 14, página de Illes Balears
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-autonomico-personal-familiar/comunidad-autonoma-illes-balears.html)
y ejemplo 5 del mismo capítulo
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/ejemplos-practicos/ejemplo-5.html).

Simplificaciones:

* Las deducciones autonómicas de las cinco comunidades no se parametrizan: el campo `deducciones` de
  las cinco parametrizaciones queda vacío y el módulo solo calcula escalas, mínimos y cuotas íntegras.
  Caso: la deducción extremeña de 75 € por rendimientos del trabajo no superiores a 12.000 € no se
  resta de la cuota que calcula `cuotaGeneralDeLaUnidadFamiliar`.
  Fuente: arts. 3 y siguientes del texto refundido balear ([Balears 1]), arts. 2 a 18 del canario,
  arts. 1 a 13 de la Ley 8/2013 castellano-manchega ([Castilla-La Mancha 13 bis]), arts. 2 y siguientes
  del texto refundido extremeño ([Extremadura 1]) y art. 1 del murciano ([Murcia 2]).
* Los mínimos por ascendientes y por discapacidad de Canarias no se modelan: el mínimo personal y
  familiar que aquí se calcula es el del contribuyente más el de descendientes, porque los campos de
  ascendientes y de discapacidad de la parametrización canaria se dejan en cero, aunque el módulo base
  ya los parametrice para las cinco comunidades que cubre.
  Caso: un contribuyente canario con un ascendiente de 80 años a su cargo no suma los 1.162 € más
  1.414 € que el apartado tres del art. 18 quater fija para ese ascendiente.
  Fuente: [Canarias 18 quater], apartados 3 y 4.
* Las reformas posteriores al ejercicio 2025 no se transcriben, aunque el texto consolidado ya las
  recoja: el módulo fija la escala con la redacción aplicable a 2025.
  Caso: Extremadura pasa al 7,75 % en el primer tramo y a 964,88 € de cuota íntegra con efectos desde
  el 1 de enero de 2026, y este módulo mantiene el 8 % y los 996 € de 2025.
  Fuente: [Extremadura 1] y la disposición final 2.1 de la Ley 2/2026, de 3 de agosto
  (`BOE-A-2026-17839`), con efectos desde el 1 de enero de 2026 según su disposición final 7.
* La escala del ahorro del gravamen autonómico no es un parámetro: el art. 76 de la LIRPF la fija igual
  a la estatal y el módulo usa `escalaAhorroAutonomica` de `LeyEspanola.IRPF.CuotaYEscalas`.
  Caso: una base liquidable del ahorro de 20.000 € tributa igual en las diez comunidades; solo cambia
  la parte general.
  Fuente: LIRPF art. 76 (`BOE-A-2006-20764`).
* `diezPorCientoMas` trunca en céntimos: la décima parte se calcula con la división entera, de modo que
  un importe cuya décima parte no sea un número entero de céntimos se incrementa a la baja.
  Caso: el 10 % de 1.234,57 € son 123,457 €, que no son céntimos enteros; la función toma 123,45 € y
  deja el importe en 1.358,02 € en vez de los 1.358,027 € exactos.
  Fuente: [Balears 2] y [Canarias 18 quater], cuyos importes de partida son todos importes enteros de
  euros —múltiplos de 100 céntimos y, por tanto, de 10—, así que ninguno de los mínimos que el módulo
  calcula se ve afectado.

No formalizado:

- [Canarias 18 quater] apartados 3 y 4 no formalizados: los mínimos por ascendientes y por discapacidad
  se citan en la simplificación anterior y quedan fuera del mínimo personal y familiar que aquí se
  calcula.
- Las deducciones autonómicas de las cinco comunidades, no formalizadas: cada norma las regula en sus
  propios artículos y el modelo recibiría la deducción ya parametrizada, como hace el módulo base con
  las suyas.
- La disposición adicional quinta del texto refundido murciano ([Murcia 2]) no formalizada: fijó una
  escala propia para los ejercicios 2019 a 2022 y la vigente en 2025 es la del art. 2.
- La determinación de la comunidad autónoma por residencia habitual no formalizada aquí: la regulan el
  art. 72 de la LIRPF y el art. 28 de la Ley 22/2009 (`BOE-A-2009-20375`) y el módulo recibe ya
  determinada la comunidad.
- Las cinco comunidades de régimen común no parametrizadas en el repositorio (Aragón, Asturias,
  Cantabria, Castilla y León y La Rioja) y las dos ciudades con Estatuto de Autonomía no
  formalizadas: `ParametrosIRPFAutonomico` las admite como datos nuevos y este módulo no afirma nada
  sobre ellas.
- Las comunidades forales no formalizadas: el IRPF del País Vasco y de Navarra no es un tributo cedido
  con escala autonómica sobre la base estatal, sino un impuesto propio del Concierto Económico
  (Ley 12/2002, de 23 de mayo) y del Convenio Económico (Ley 28/1990, de 26 de diciembre), ya
  formalizados en `LeyEspanola.FinanciacionCCAA`.
-/

namespace LeyEspanola.Territorial.IRPFAutonomicoSurEspanaInsular

open LeyEspanola.IRPF
open LeyEspanola.IRPF.CuotaYEscalas
  (cuotaEscala escalaAhorroAutonomica minimoEnGeneral minimoEnAhorro tiposMarginales)
open LeyEspanola.FinanciacionCCAA (ComunidadAutonoma)
open LeyEspanola.Territorial.IRPFAutonomico

/-! ## Escalas autonómicas generales de 2025 (art. 74.1.1.º LIRPF)

Cada tabla se transcribe tal como la publica la norma autonómica, con la base de arranque, la cuota
íntegra acumulada y el tipo del resto de base, y se comprueba después que la cuota acumulada coincide
con la que resulta de aplicar el tipo del tramo anterior (`desviacionMaximaDeLaTabla`). -/

/-- [Balears 1] Escala autonómica de las Illes Balears aplicable a la base liquidable general
(art. 1 del texto refundido de 2014, en la redacción de la disposición final 2.1 de la Ley 12/2023,
aplicable desde el 1 de enero de 2024): nueve tramos del 9 % al 24,75 %.

| Base liquidable desde (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 10.000,00 | 9,00 |
| 10.000,00 | 900,00 | 8.000,00 | 11,25 |
| 18.000,00 | 1.800,00 | 12.000,00 | 14,25 |
| 30.000,00 | 3.510,00 | 18.000,00 | 17,50 |
| 48.000,00 | 6.660,00 | 22.000,00 | 19,00 |
| 70.000,00 | 10.840,00 | 20.000,00 | 21,75 |
| 90.000,00 | 15.190,00 | 30.000,00 | 22,75 |
| 120.000,00 | 22.015,00 | 55.000,00 | 23,75 |
| 175.000,00 | 35.077,50 | En adelante | 24,75 | -/
def escalaAutonomicaBalears : List TramoEscala :=
  [ ⟨euros 0, euros 0, 900⟩
  , ⟨euros 10000, euros 900, 1125⟩
  , ⟨euros 18000, euros 1800, 1425⟩
  , ⟨euros 30000, euros 3510, 1750⟩
  , ⟨euros 48000, euros 6660, 1900⟩
  , ⟨euros 70000, euros 10840, 2175⟩
  , ⟨euros 90000, euros 15190, 2275⟩
  , ⟨euros 120000, euros 22015, 2375⟩
  , ⟨euros 175000, eurosConCentimos 35077 50, 2475⟩
  ]

/-- [Canarias 18 bis] Escala autonómica de Canarias aplicable a la base liquidable general (art. 18 bis
del texto refundido de 2009, en la redacción de la disposición final undécima, apartado diecisiete, de
la Ley 9/2025, con efectos desde el 1 de enero de 2025): siete tramos del 9 % al 26 %.

| Base liquidable desde (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 13.748,00 | 9,00 |
| 13.748,00 | 1.237,32 | 5.674,00 | 11,50 |
| 19.422,00 | 1.889,83 | 16.502,00 | 14,00 |
| 35.924,00 | 4.200,11 | 21.642,00 | 18,50 |
| 57.566,00 | 8.203,88 | 35.702,00 | 23,50 |
| 93.268,00 | 16.593,85 | 30.477,00 | 25,00 |
| 123.745,00 | 24.213,10 | En adelante | 26,00 | -/
def escalaAutonomicaCanarias : List TramoEscala :=
  [ ⟨euros 0, euros 0, 900⟩
  , ⟨eurosConCentimos 13748 00, eurosConCentimos 1237 32, 1150⟩
  , ⟨eurosConCentimos 19422 00, eurosConCentimos 1889 83, 1400⟩
  , ⟨eurosConCentimos 35924 00, eurosConCentimos 4200 11, 1850⟩
  , ⟨eurosConCentimos 57566 00, eurosConCentimos 8203 88, 2350⟩
  , ⟨eurosConCentimos 93268 00, eurosConCentimos 16593 85, 2500⟩
  , ⟨eurosConCentimos 123745 00, eurosConCentimos 24213 10, 2600⟩
  ]

/-- [Castilla-La Mancha 13 bis] Escala autonómica de Castilla-La Mancha aplicable a la base liquidable
general (art. 13 bis de la Ley 8/2013, añadido por la Ley 9/2014 y vigente desde el 1 de enero de
2015): cinco tramos del 9,50 % al 22,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 9,50 |
| 12.450,00 | 1.182,75 | 7.750,00 | 12,00 |
| 20.200,00 | 2.112,75 | 15.000,00 | 15,00 |
| 35.200,00 | 4.362,75 | 24.800,00 | 18,50 |
| 60.000,00 | 8.950,75 | En adelante | 22,50 | -/
def escalaAutonomicaCastillaLaMancha : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 12450, eurosConCentimos 1182 75, 1200⟩
  , ⟨euros 20200, eurosConCentimos 2112 75, 1500⟩
  , ⟨euros 35200, eurosConCentimos 4362 75, 1850⟩
  , ⟨euros 60000, eurosConCentimos 8950 75, 2250⟩
  ]

/-- [Extremadura 1] Escala autonómica de Extremadura aplicable a la base liquidable general (art. 1 del
texto refundido de 2018, en la redacción del art. 1.1 del Decreto-ley 4/2023, con efectos desde el
1 de enero de 2023): nueve tramos del 8 % al 25 %, que es la escala con el primer tipo más bajo de las
cinco de este módulo.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 8,00 |
| 12.450,00 | 996,00 | 7.750,00 | 10,00 |
| 20.200,00 | 1.771,00 | 4.000,00 | 16,00 |
| 24.200,00 | 2.411,00 | 11.000,00 | 17,50 |
| 35.200,00 | 4.336,00 | 24.800,00 | 21,00 |
| 60.000,00 | 9.544,00 | 20.200,00 | 23,50 |
| 80.200,00 | 14.291,00 | 19.000,00 | 24,00 |
| 99.200,00 | 18.851,00 | 21.000,00 | 24,50 |
| 120.200,00 | 23.996,00 | En adelante | 25,00 | -/
def escalaAutonomicaExtremadura : List TramoEscala :=
  [ ⟨euros 0, euros 0, 800⟩
  , ⟨euros 12450, euros 996, 1000⟩
  , ⟨euros 20200, euros 1771, 1600⟩
  , ⟨euros 24200, euros 2411, 1750⟩
  , ⟨euros 35200, euros 4336, 2100⟩
  , ⟨euros 60000, euros 9544, 2350⟩
  , ⟨euros 80200, euros 14291, 2400⟩
  , ⟨euros 99200, euros 18851, 2450⟩
  , ⟨euros 120200, euros 23996, 2500⟩
  ]

/-- [Murcia 2] Escala autonómica de la Región de Murcia aplicable a la base liquidable general (art. 2
del texto refundido de 2010, en la redacción del art. 56.2 de la Ley 14/2018, aplicable desde el 1 de
enero de 2019): cinco tramos del 9,50 % al 22,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 9,50 |
| 12.450,00 | 1.182,75 | 7.750,00 | 11,20 |
| 20.200,00 | 2.050,75 | 13.800,00 | 13,30 |
| 34.000,00 | 3.886,15 | 26.000,00 | 17,90 |
| 60.000,00 | 8.540,15 | En adelante | 22,50 | -/
def escalaAutonomicaMurcia : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 12450, eurosConCentimos 1182 75, 1120⟩
  , ⟨euros 20200, eurosConCentimos 2050 75, 1330⟩
  , ⟨euros 34000, eurosConCentimos 3886 15, 1790⟩
  , ⟨euros 60000, eurosConCentimos 8540 15, 2250⟩
  ]

/-! ## Mínimos propios: la regla balear del 10 % y los mínimos canarios

Illes Balears no sustituye los importes del mínimo personal y familiar: incrementa un 10 % los que
enumera el art. 2. Canarias, en cambio, sí los sustituye todos con los del art. 18 quater. Castilla-La
Mancha, Extremadura y Murcia no regulan mínimos propios y usan los del Estado. -/

/-- [Balears 2] Incremento del 10 % que el art. 2 del texto refundido balear aplica a cada importe del
mínimo personal y familiar que enumera: el importe más su décima parte, en céntimos. -/
def diezPorCientoMas (importe : Centimos) : Centimos :=
  importe + importe / 10

example : diezPorCientoMas (euros 1150) = euros 1265 := by decide
example : diezPorCientoMas (euros 1400) = euros 1540 := by decide
example : diezPorCientoMas (euros 2400) = euros 2640 := by decide
example : diezPorCientoMas (euros 2700) = euros 2970 := by decide
example : diezPorCientoMas (euros 4000) = euros 4400 := by decide
example : diezPorCientoMas (euros 4500) = euros 4950 := by decide
example : diezPorCientoMas 0 = 0 := by decide

/-- [Balears 2] Todo importe de al menos diez céntimos crece con el incremento del 10 %: la regla es un
aumento y no una sustitución por un importe menor. -/
theorem diezPorCientoMas_estrictamenteMayor (importe : Centimos) (h : 10 ≤ importe) :
    importe < diezPorCientoMas importe := by
  have hdiv : 0 < importe / 10 := Nat.div_pos h (by decide)
  show importe < importe + importe / 10
  exact Nat.lt_add_of_pos_right hdiv

/-! ## Parametrizaciones verificadas (ejercicio 2025) -/

/-- [Balears 1], [Balears 2] Parámetros de las Illes Balears para 2025: escala del 9 % al 24,75 %,
mínimo del contribuyente estatal de 5.550 € —el art. 2 no lo eleva—, incremento por edad de 1.820 € a
partir de 65 años —el 10 % de los 6.700 € del art. 57, que deja el mínimo en 7.370 €— y de 1.540 € más a
partir de 75 (8.910 €), mínimos por descendientes de 2.400 €, 2.970 €, 4.400 € y 4.950 € —solo el
primero queda en la cifra estatal— y 2.800 € por menor de tres años, que el art. 2 tampoco eleva. -/
def parametrosBalears : ParametrosIRPFAutonomico :=
  { comunidad := .illesBalears
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaBalears
    minimoContribuyente := LeyEspanola.IRPF.Minimos.importeGeneralArt57
    incrementoMayorDe65 :=
      diezPorCientoMas (LeyEspanola.IRPF.Minimos.importeGeneralArt57
          + LeyEspanola.IRPF.Minimos.incrementoMayorDe65)
        - LeyEspanola.IRPF.Minimos.importeGeneralArt57
    incrementoMayorDe75 := diezPorCientoMas LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden :=
      [ LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1
      , diezPorCientoMas (LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 2)
      , diezPorCientoMas (LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 3)
      , diezPorCientoMas (LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 4) ]
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- [Canarias 18 bis], [Canarias 18 quater] Parámetros de Canarias para 2025: escala del 9 % al 26 %,
mínimo del contribuyente de 5.606 € (1.162 € más a partir de 65 años y otros 1.414 € a partir de 75),
mínimos por descendientes de 2.424 €, 2.727 €, 4.040 € y 4.545 € y 2.828 € más por menor de tres
años. -/
def parametrosCanarias : ParametrosIRPFAutonomico :=
  { comunidad := .canarias
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaCanarias
    minimoContribuyente := euros 5606
    incrementoMayorDe65 := euros 1162
    incrementoMayorDe75 := euros 1414
    minimoPorDescendientesPorOrden := [euros 2424, euros 2727, euros 4040, euros 4545]
    incrementoMenorDeTres := euros 2828 }

/-- [Castilla-La Mancha 13 bis] Parámetros de Castilla-La Mancha para 2025: escala del 9,50 % al
22,50 % y mínimos del Estado, porque la Ley 8/2013 no regula mínimos propios. -/
def parametrosCastillaLaMancha : ParametrosIRPFAutonomico :=
  { comunidad := .castillaLaMancha
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaCastillaLaMancha
    minimoContribuyente := LeyEspanola.IRPF.Minimos.importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden :=
      [ LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 2
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 3
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 4 ]
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- [Extremadura 1] Parámetros de Extremadura para 2025: escala del 8 % al 25 % y mínimos del Estado,
porque el texto refundido extremeño no regula mínimos propios en su capítulo del IRPF. -/
def parametrosExtremadura : ParametrosIRPFAutonomico :=
  { comunidad := .extremadura
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaExtremadura
    minimoContribuyente := LeyEspanola.IRPF.Minimos.importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden :=
      [ LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 2
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 3
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 4 ]
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- [Murcia 2] Parámetros de la Región de Murcia para 2025: escala del 9,50 % al 22,50 % y mínimos del
Estado, porque el texto refundido murciano no regula mínimos propios. -/
def parametrosMurcia : ParametrosIRPFAutonomico :=
  { comunidad := .murcia
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaMurcia
    minimoContribuyente := LeyEspanola.IRPF.Minimos.importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden :=
      [ LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 2
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 3
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 4 ]
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- Las cinco comunidades de este módulo, en el orden en que las compara: Illes Balears, Canarias,
Castilla-La Mancha, Extremadura y la Región de Murcia. -/
def lasCincoDelSurYLasIslas : List ParametrosIRPFAutonomico :=
  [parametrosBalears, parametrosCanarias, parametrosCastillaLaMancha, parametrosExtremadura,
    parametrosMurcia]

/-- Las diez comunidades de régimen común parametrizadas en el repositorio: las cinco del módulo base
—Madrid, Galicia, Cataluña, Andalucía y la Comunidad Valenciana— más las cinco de este módulo. -/
def lasDiezComunidades : List ParametrosIRPFAutonomico :=
  lasCincoComunidades ++ lasCincoDelSurYLasIslas

example : parametrosBalears.comunidad = ComunidadAutonoma.illesBalears := by decide
example : parametrosCanarias.comunidad = ComunidadAutonoma.canarias := by decide
example : parametrosCastillaLaMancha.comunidad = ComunidadAutonoma.castillaLaMancha := by decide
example : parametrosExtremadura.comunidad = ComunidadAutonoma.extremadura := by decide
example : parametrosMurcia.comunidad = ComunidadAutonoma.murcia := by decide
example : (lasDiezComunidades.map (·.ejercicio)).all (· = 2025) = true := by decide
example : lasDiezComunidades.length = 10 := by decide
example : (parametrosCanarias.deducciones).length = 0 := by decide

/-! ## Fidelidad de las tablas publicadas

Las cinco normas de este módulo publican la cuota íntegra acumulada de cada tramo y ninguna la
redondea: la cuota publicada coincide exactamente con la que resulta de aplicar el tipo del tramo
anterior sobre su resto de base. Es la diferencia con Madrid y Galicia, que se apartan un céntimo. -/

/-- [Balears 1] La tabla balear coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaBalears :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaBalears) = 0 := by decide

/-- [Canarias 18 bis] La tabla canaria coincide exactamente con la aritmética de sus tramos: los
1.889,83 € del tercer tramo son 1.237,32 € más el 11,50 % de 5.674 €. -/
theorem desviacionDeLaEscalaCanarias :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaCanarias) = 0 := by decide

/-- [Castilla-La Mancha 13 bis] La tabla castellano-manchega coincide exactamente con la aritmética de
sus tramos. -/
theorem desviacionDeLaEscalaCastillaLaMancha :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaCastillaLaMancha) = 0 := by decide

/-- [Extremadura 1] La tabla extremeña coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaExtremadura :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaExtremadura) = 0 := by decide

/-- [Murcia 2] La tabla murciana coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaMurcia :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaMurcia) = 0 := by decide

/-- Las cinco tablas de este módulo son exactas: no necesitan el margen de un céntimo que el módulo
base reserva a Madrid y Galicia. -/
theorem lasCincoTablasDeEsteModulo_sonExactas :
    lasCincoDelSurYLasIslas.all (fun p => desviacionMaximaDeLaTabla p = 0) = true := by decide

/-- En las cinco comunidades de este módulo la escala está ordenada de menor a mayor base de arranque:
sin ese orden `aplicarEscala` no describe el art. 74.1.1.º de la LIRPF. -/
theorem lasCincoEscalasDeEsteModulo_ordenadas :
    lasCincoDelSurYLasIslas.all
      (fun p => (p.escalaGeneral.map (·.hasta)).zip (p.escalaGeneral.map (·.hasta)).tail |>.all
        (fun (a, b) => a < b)) = true := by decide

/-- Las diez tablas parametrizadas del repositorio coinciden con la aritmética de sus tramos salvo,
como mucho, un céntimo. -/
theorem lasDiezTablas_coherentesConRedondeo :
    lasDiezComunidades.all (fun p => desviacionMaximaDeLaTabla p ≤ 1) = true := by decide

/-- De las diez tablas, solo Madrid y Galicia se apartan del céntimo: las ocho restantes —entre ellas
las cinco de este módulo— publican la cuota íntegra acumulada sin redondeo. -/
theorem soloMadridYGaliciaSeApartanDelCentimo :
    ((lasDiezComunidades.filter (fun p => desviacionMaximaDeLaTabla p ≠ 0)).map (·.comunidad)) =
      [ComunidadAutonoma.madrid, ComunidadAutonoma.galicia] := by decide

/-! ## Tipos marginales de cada escala -/

/-- [Balears 1] Los tipos marginales de la escala balear son el 9 %, el 11,25 %, el 14,25 %, el 17,50 %,
el 19 %, el 21,75 %, el 22,75 %, el 23,75 % y el 24,75 %. -/
theorem tiposDeLaEscalaBalears :
    tiposMarginales escalaAutonomicaBalears = [900, 1125, 1425, 1750, 1900, 2175, 2275, 2375, 2475] := by
  decide

/-- [Canarias 18 bis] Los tipos marginales de la escala canaria son el 9 %, el 11,50 %, el 14 %, el
18,50 %, el 23,50 %, el 25 % y el 26 %. -/
theorem tiposDeLaEscalaCanarias :
    tiposMarginales escalaAutonomicaCanarias = [900, 1150, 1400, 1850, 2350, 2500, 2600] := by decide

/-- [Castilla-La Mancha 13 bis] Los tipos marginales de la escala castellano-manchega son el 9,50 %, el
12 %, el 15 %, el 18,50 % y el 22,50 %. -/
theorem tiposDeLaEscalaCastillaLaMancha :
    tiposMarginales escalaAutonomicaCastillaLaMancha = [950, 1200, 1500, 1850, 2250] := by decide

/-- [Extremadura 1] Los tipos marginales de la escala extremeña son el 8 %, el 10 %, el 16 %, el
17,50 %, el 21 %, el 23,50 %, el 24 %, el 24,50 % y el 25 %. -/
theorem tiposDeLaEscalaExtremadura :
    tiposMarginales escalaAutonomicaExtremadura = [800, 1000, 1600, 1750, 2100, 2350, 2400, 2450, 2500] := by
  decide

/-- [Murcia 2] Los tipos marginales de la escala murciana son el 9,50 %, el 11,20 %, el 13,30 %, el
17,90 % y el 22,50 %. -/
theorem tiposDeLaEscalaMurcia :
    tiposMarginales escalaAutonomicaMurcia = [950, 1120, 1330, 1790, 2250] := by decide

/-- Canarias tiene el tipo marginal máximo más alto de las cinco escalas de este módulo (26 %) y
Extremadura el más bajo (25 %), mientras que Extremadura tiene el primer tipo más bajo (8 %) frente al
9,50 % de Castilla-La Mancha y de Murcia. -/
theorem losExtremosDeLasCincoEscalas :
    (tiposMarginales escalaAutonomicaCanarias).getLast? = some 2600
      ∧ (tiposMarginales escalaAutonomicaExtremadura).getLast? = some 2500
      ∧ (tiposMarginales escalaAutonomicaExtremadura).head? = some 800
      ∧ (tiposMarginales escalaAutonomicaMurcia).head? = some 950 := by decide

/-! ## Mínimos personales y familiares de las cinco comunidades -/

/-- [Balears 2] El mínimo del contribuyente balear es el estatal de 5.550 €: el art. 2 incrementa los
importes de 65 y 75 años, no el mínimo general. -/
theorem minimoContribuyenteDeBalearsEsElEstatal :
    parametrosBalears.minimoContribuyente = LeyEspanola.IRPF.Minimos.importeGeneralArt57 := by decide

/-- [Balears 2] La frontera del mínimo del contribuyente balear está donde la pone la regla de edad que el
módulo comparte con `Minimos`: por debajo de los 65 años son los 5.550 € generales —el 10 % del art. 2 no
los alcanza—, a los 65 la edad cumplida ya suma el incremento y el mínimo son 7.370 €, y con la lectura
literal del art. 57.2 —«superior a 65 años»— el incremento espera a los 66. -/
theorem fronteraDeLosSesentaYCincoEnBalears :
    parametrosBalears.minimoDelContribuyenteDeEdad 64 = euros 5550
      ∧ parametrosBalears.minimoDelContribuyenteDeEdad 65
          { incrementoDesdeEdadCumplida := false } = euros 5550
      ∧ parametrosBalears.minimoDelContribuyenteDeEdad 65 = euros 7370
      ∧ parametrosBalears.minimoDelContribuyenteDeEdad 66
          { incrementoDesdeEdadCumplida := false } = euros 7370 := by
  decide

/-- [Balears 2] Los 6.105 € que el capítulo 14 del manual de la AEAT da como mínimo general balear son
exactamente el 10 % de los 5.550 € generales, es decir, el incremento que el art. 2 aplica al mínimo por
edad y no a ese importe: es una errata del manual y no un importe distinto del texto. -/
theorem seisMilCientoCincoEsElDiezPorCientoDelGeneral :
    diezPorCientoMas parametrosBalears.minimoContribuyente = euros 6105 := by decide

/-- [Balears 2] El incremento por edad del mínimo balear es el 10 % del mínimo del contribuyente mayor de
65 años del art. 57 —5.550 € más 1.150 €, incrementados en 1.820 € hasta 7.370 €— y el de 75 años es el
10 % del incremento de edad, 1.540 € hasta 8.910 €. -/
theorem incrementosPorEdadDeBalears :
    parametrosBalears.incrementoMayorDe65 = euros 1820
      ∧ parametrosBalears.incrementoMayorDe65 =
          diezPorCientoMas (LeyEspanola.IRPF.Minimos.importeGeneralArt57
              + LeyEspanola.IRPF.Minimos.incrementoMayorDe65)
            - LeyEspanola.IRPF.Minimos.importeGeneralArt57
      ∧ parametrosBalears.incrementoMayorDe75 = euros 1540
      ∧ parametrosBalears.incrementoMayorDe75 =
          diezPorCientoMas LeyEspanola.IRPF.Minimos.incrementoMayorDe75 := by decide

/-- [Balears 2] El mínimo del contribuyente balear es, a los 65 y a los 75 años, el 10 % del mínimo del
contribuyente del art. 57 de la LIRPF: 7.370 € y 8.910 €, y no la suma del mínimo general con el 10 % del
solo incremento de edad. -/
theorem minimoDelContribuyenteMayorDe65DeBalears :
    parametrosBalears.minimoDelContribuyenteDeEdad 70 =
        diezPorCientoMas (LeyEspanola.IRPF.Minimos.importeGeneralArt57
          + LeyEspanola.IRPF.Minimos.incrementoMayorDe65)
      ∧ parametrosBalears.minimoDelContribuyenteDeEdad 80 =
          diezPorCientoMas (LeyEspanola.IRPF.Minimos.importeGeneralArt57
            + LeyEspanola.IRPF.Minimos.incrementoMayorDe65
            + LeyEspanola.IRPF.Minimos.incrementoMayorDe75) := by decide

/-- [Balears 2] Los mínimos por descendientes de Balears son 2.400 €, 2.970 €, 4.400 € y 4.950 €: el
primero queda en la cifra estatal y los otros tres son el 10 % más que las estatales. -/
theorem descendientesDeBalears :
    parametrosBalears.minimoPorDescendientesPorOrden =
        [euros 2400, euros 2970, euros 4400, euros 4950]
      ∧ parametrosBalears.minimoPorDescendientesPorOrden.head? = some (euros 2400)
      ∧ parametrosBalears.incrementoMenorDeTres = euros 2800 := by decide

/-- [Balears 2] El art. 2 no aplica el 10 % al primer descendiente: la parametrización balear lo deja en
los 2.400 € estatales, mientras que el mismo incremento sobre esa cifra daría 2.640 €. -/
theorem balears_noAplicaElDiezPorCientoAlPrimerDescendiente :
    parametrosBalears.minimoDescendienteDeOrden 1 =
        LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1
      ∧ diezPorCientoMas (LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1) = euros 2640 := by
  decide

/-- [Canarias 18 quater] Los mínimos canarios son 5.606 € del contribuyente, 1.162 € más desde los 65
años, 1.414 € más desde los 75, 2.424 €, 2.727 €, 4.040 € y 4.545 € por descendientes y 2.828 € más
por cada menor de tres años. -/
theorem minimosDeCanarias :
    parametrosCanarias.minimoContribuyente = euros 5606
      ∧ parametrosCanarias.incrementoMayorDe65 = euros 1162
      ∧ parametrosCanarias.incrementoMayorDe75 = euros 1414
      ∧ parametrosCanarias.minimoPorDescendientesPorOrden =
          [euros 2424, euros 2727, euros 4040, euros 4545]
      ∧ parametrosCanarias.incrementoMenorDeTres = euros 2828 := by decide

/-- [Canarias 18 quater] Canarias es la única de las cinco comunidades de este módulo que sustituye el
mínimo del contribuyente: las otras cuatro usan el estatal de 5.550 €. -/
theorem canariasEsLaUnicaQueSustituyeElMinimoDelContribuyente :
    ((lasCincoDelSurYLasIslas.filter
        (fun p => p.minimoContribuyente ≠ LeyEspanola.IRPF.Minimos.importeGeneralArt57)).map
      (·.comunidad)) = [ComunidadAutonoma.canarias] := by decide

/-- [Castilla-La Mancha 13 bis], [Extremadura 1], [Murcia 2] Las tres comunidades que no regulan
mínimos propios usan exactamente los del Estado: 5.550 € del contribuyente, 1.150 € y 1.400 € por
edad, 2.400 €, 2.700 €, 4.000 € y 4.500 € por descendientes y 2.800 € por menor de tres años. -/
theorem castillaLaManchaExtremaduraYMurciaUsanLosMinimosEstatales :
    parametrosCastillaLaMancha.minimoPersonalYFamiliarAutonomico 2 1 =
        parametrosExtremadura.minimoPersonalYFamiliarAutonomico 2 1
      ∧ parametrosExtremadura.minimoPersonalYFamiliarAutonomico 2 1 =
          parametrosMurcia.minimoPersonalYFamiliarAutonomico 2 1
      ∧ parametrosMurcia.minimoPersonalYFamiliarAutonomico 2 1 = euros 13450
      ∧ parametrosMurcia.minimoContribuyente = euros 5550
      ∧ parametrosMurcia.incrementoMayorDe65 = euros 1150
      ∧ parametrosMurcia.incrementoMayorDe75 = euros 1400
      ∧ parametrosMurcia.minimoPorDescendientesPorOrden =
          [euros 2400, euros 2700, euros 4000, euros 4500]
      ∧ parametrosMurcia.incrementoMenorDeTres = euros 2800
      ∧ parametrosMurcia.minimoDelContribuyenteDeEdad 80 = euros 8100 := by decide

/-- [LIRPF 57.1] El mínimo personal y familiar de una unidad familiar con un descendiente es de
7.950 € en Balears —el estatal, porque el art. 2 no eleva el primero— y de 8.030 € en Canarias, la
única de las cinco que lo eleva. -/
theorem minimoFamiliarDeUnDescendienteEnLasCinco :
    parametrosBalears.minimoPersonalYFamiliarAutonomico 1 0 = euros 7950
      ∧ parametrosCanarias.minimoPersonalYFamiliarAutonomico 1 0 = euros 8030
      ∧ parametrosCastillaLaMancha.minimoPersonalYFamiliarAutonomico 1 0 = euros 7950
      ∧ parametrosExtremadura.minimoPersonalYFamiliarAutonomico 1 0 = euros 7950
      ∧ parametrosMurcia.minimoPersonalYFamiliarAutonomico 1 0 = euros 7950 := by decide

/-- [LIRPF 58.1] [LIRPF 58.2] Con dos descendientes, uno de ellos menor de tres años, el mínimo
personal y familiar es de 13.720 € en Balears, 13.585 € en Canarias y 13.450 € en las otras tres: la
regla balear del 10 % la deja por encima de Canarias en cuanto hay un segundo descendiente. -/
theorem minimoFamiliarDeDosDescendientesConUnMenorDeTres :
    parametrosBalears.minimoPersonalYFamiliarAutonomico 2 1 = euros 13720
      ∧ parametrosCanarias.minimoPersonalYFamiliarAutonomico 2 1 = euros 13585
      ∧ parametrosCastillaLaMancha.minimoPersonalYFamiliarAutonomico 2 1 = euros 13450
      ∧ parametrosExtremadura.minimoPersonalYFamiliarAutonomico 2 1 = euros 13450
      ∧ parametrosMurcia.minimoPersonalYFamiliarAutonomico 2 1 = euros 13450 := by decide

/-- [LIRPF 57.2] Los incrementos por edad se acumulan y Balears supera a Canarias a partir de los 65
años (7.370 € frente a 6.768 €; a los 75, 8.910 € frente a 8.182 €), aunque Canarias tenga el mínimo
general más alto de las cinco. -/
theorem minimosPorEdadEnBalearsYCanarias :
    parametrosBalears.minimoDelContribuyenteDeEdad 64 = euros 5550
      ∧ parametrosBalears.minimoDelContribuyenteDeEdad 70 = euros 7370
      ∧ parametrosBalears.minimoDelContribuyenteDeEdad 80 = euros 8910
      ∧ parametrosCanarias.minimoDelContribuyenteDeEdad 64 = euros 5606
      ∧ parametrosCanarias.minimoDelContribuyenteDeEdad 70 = euros 6768
      ∧ parametrosCanarias.minimoDelContribuyenteDeEdad 80 = euros 8182 := by decide

/-- [Canarias 18 quater] El mínimo del contribuyente canario de 5.606 € es el más alto de las cinco
comunidades de este módulo: ninguna de las otras cuatro supera esa cifra, que en las cuatro es la
estatal de 5.550 €. -/
theorem canariasTieneElMinimoDelContribuyenteMasAltoDeLasCinco :
    lasCincoDelSurYLasIslas.all
      (fun p => p.minimoContribuyente ≤ parametrosCanarias.minimoContribuyente) = true := by decide

example : parametrosExtremadura.minimoContribuyente =
    LeyEspanola.IRPF.Minimos.importeGeneralArt57 := by decide
example : parametrosBalears.incrementoMayorDe65 = euros 1820 := by decide
example : parametrosCanarias.incrementoMenorDeTres = euros 2828 := by decide
example : escalaAutonomicaBalears.length = 9 := by decide
example : escalaAutonomicaCanarias.length = 7 := by decide
example : escalaAutonomicaExtremadura.length = 9 := by decide

/-! ## Cuota íntegra y comparador entre comunidades

Se reutiliza la cuota del módulo base —la doble operación del art. 74.1.2.º de la LIRPF— y se añade un
comparador con umbral: las comunidades de una lista cuya cuota íntegra general autonómica queda
estrictamente por debajo de un importe. -/

/-- [LIRPF 74.1.2.º] La cuota íntegra general autonómica de la comunidad, calculada con su propio mínimo
personal y familiar, queda estrictamente por debajo de `umbral` para esa base liquidable general y esa
unidad familiar. -/
def PorDebajoDe (p : ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat)
    (umbral : Centimos) : Prop :=
  cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres < umbral

instance (p : ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat)
    (umbral : Centimos) : Decidable (PorDebajoDe p blg descendientes menoresDeTres umbral) := by
  unfold PorDebajoDe
  infer_instance

/-- Comunidades de la lista que tributan por debajo del umbral, en el orden de la lista. -/
def comunidadesPorDebajoDe (ps : List ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) (umbral : Centimos) : List ParametrosIRPFAutonomico :=
  ps.filter (fun p => decide (PorDebajoDe p blg descendientes menoresDeTres umbral))

/-- Una comunidad está en la lista filtrada exactamente cuando está en la lista y tributa por debajo
del umbral. -/
theorem mem_comunidadesPorDebajoDe (ps : List ParametrosIRPFAutonomico)
    (p : ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat)
    (umbral : Centimos) :
    p ∈ comunidadesPorDebajoDe ps blg descendientes menoresDeTres umbral ↔
      p ∈ ps ∧ cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres < umbral := by
  unfold comunidadesPorDebajoDe PorDebajoDe
  rw [List.mem_filter]
  exact ⟨fun h => ⟨h.1, of_decide_eq_true h.2⟩, fun h => ⟨h.1, decide_eq_true h.2⟩⟩

/-- [LIRPF 74.1.2.º] Ninguna comunidad tributa por debajo de su propia cuota: el umbral estricto deja
fuera a la comunidad que lo marca. -/
theorem noPorDebajoDeSuPropiaCuota (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    ¬ PorDebajoDe p blg descendientes menoresDeTres
      (cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres) := by
  unfold PorDebajoDe
  exact Nat.lt_irrefl _

/-- [LIRPF 74.1.2.º] Si el comparador elige la comunidad `c` con cuota `q`, la lista de las que
tributan por debajo de `q` está vacía: es la comunidad de menor cuota de la lista. -/
theorem nadaEstaPorDebajoDeLaCuotaMenor (ps : List ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) (c : ComunidadAutonoma) (q : Centimos)
    (h : comunidadConLaCuotaMenor ps blg descendientes menoresDeTres = some (c, q)) :
    comunidadesPorDebajoDe ps blg descendientes menoresDeTres q = [] := by
  cases hf : comunidadesPorDebajoDe ps blg descendientes menoresDeTres q with
  | nil => rfl
  | cons p ps' =>
    exfalso
    have hp : p ∈ comunidadesPorDebajoDe ps blg descendientes menoresDeTres q := by
      simp [hf]
    obtain ⟨hmem, hlt⟩ :=
      (mem_comunidadesPorDebajoDe ps p blg descendientes menoresDeTres q).mp hp
    have hle := comunidadConLaCuotaMenor_esLaDeMenorCuota ps blg descendientes menoresDeTres c q h p hmem
    exact absurd hlt (Nat.not_lt.mpr hle)

/-! ### El comparador de la cuota mayor

El módulo base elige la comunidad que menos tributa. La que más tributa se elige aquí con el mismo
recorrido y la desigualdad al revés, para poder afirmar los dos extremos de cada base. -/

/-- [LIRPF 74.1.2.º] Comunidad de la lista con la mayor cuota íntegra general autonómica para esa base
liquidable general y esa unidad familiar, con su cuota, cada una con su propio mínimo personal y
familiar; `none` si la lista está vacía. En caso de empate se queda con la primera de la lista. -/
def comunidadConLaCuotaMayor : List ParametrosIRPFAutonomico → Centimos → Nat → Nat →
    Option (ComunidadAutonoma × Centimos)
  | [], _, _, _ => none
  | p :: ps, blg, descendientes, menoresDeTres =>
      let cuotaP := cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres
      match comunidadConLaCuotaMayor ps blg descendientes menoresDeTres with
      | none => some (p.comunidad, cuotaP)
      | some (c, q) => if q ≤ cuotaP then some (p.comunidad, cuotaP) else some (c, q)

/-- Si el comparador de la cuota mayor no devuelve ninguna comunidad es porque la lista está vacía. -/
theorem comunidadConLaCuotaMayor_none_deListaVacia :
    ∀ (ps : List ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat),
      comunidadConLaCuotaMayor ps blg descendientes menoresDeTres = none → ps = [] := by
  intro ps
  induction ps with
  | nil => intro blg descendientes menoresDeTres _; rfl
  | cons p ps ih =>
    intro blg descendientes menoresDeTres h
    cases hcola : comunidadConLaCuotaMayor ps blg descendientes menoresDeTres with
    | none => simp [comunidadConLaCuotaMayor, hcola] at h
    | some x =>
      obtain ⟨c', q'⟩ := x
      simp only [comunidadConLaCuotaMayor, hcola] at h
      split at h <;> simp at h

/-- [LIRPF 74.1.2.º] La comunidad que devuelve el comparador de la cuota mayor es la que más tributa de
la lista: ninguna otra de las comparadas tiene una cuota íntegra general autonómica mayor, cada una con
su propio mínimo personal y familiar. -/
theorem comunidadConLaCuotaMayor_esLaDeMayorCuota :
    ∀ (ps : List ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat)
      (c : ComunidadAutonoma) (q : Centimos),
      comunidadConLaCuotaMayor ps blg descendientes menoresDeTres = some (c, q) →
        ∀ p ∈ ps, cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres ≤ q := by
  intro ps
  induction ps with
  | nil =>
    intro blg descendientes menoresDeTres c q h
    simp [comunidadConLaCuotaMayor] at h
  | cons p ps ih =>
    intro blg descendientes menoresDeTres c q h p' hp'
    cases hcola : comunidadConLaCuotaMayor ps blg descendientes menoresDeTres with
    | none =>
      have hps : ps = [] :=
        comunidadConLaCuotaMayor_none_deListaVacia ps blg descendientes menoresDeTres hcola
      subst hps
      simp only [comunidadConLaCuotaMayor, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      simp only [List.mem_singleton] at hp'
      rw [hp']
      exact Nat.le_refl _
    | some x =>
      obtain ⟨c', q'⟩ := x
      simp only [comunidadConLaCuotaMayor, hcola] at h
      split at h
      next hle =>
        simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        rcases List.mem_cons.mp hp' with rfl | hmem
        · exact Nat.le_refl _
        · exact Nat.le_trans (ih blg descendientes menoresDeTres c' q' hcola p' hmem) hle
      next hle =>
        simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        rcases List.mem_cons.mp hp' with rfl | hmem
        · exact Nat.le_of_lt (Nat.lt_of_not_le hle)
        · exact ih blg descendientes menoresDeTres c' q' hcola p' hmem

/-- El comparador de la cuota mayor sobre la lista vacía no devuelve ninguna comunidad. -/
theorem comunidadConLaCuotaMayor_vacia (blg : Centimos) (descendientes menoresDeTres : Nat) :
    comunidadConLaCuotaMayor [] blg descendientes menoresDeTres = none := rfl

/-- El comparador de la cuota mayor sobre una sola comunidad devuelve esa comunidad con su cuota. -/
theorem comunidadConLaCuotaMayor_deUna (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    comunidadConLaCuotaMayor [p] blg descendientes menoresDeTres =
      some (p.comunidad, cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres) := by
  simp [comunidadConLaCuotaMayor]

/-- [LIRPF 74.1.2.º] La cuota de la comunidad que menos tributa nunca supera la de la que más tributa
de la misma lista: los dos comparadores son coherentes entre sí. -/
theorem laCuotaMenorNoSuperaLaMayor (ps : List ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) (c : ComunidadAutonoma) (q : Centimos)
    (c' : ComunidadAutonoma) (q' : Centimos)
    (hmen : comunidadConLaCuotaMenor ps blg descendientes menoresDeTres = some (c, q))
    (hmay : comunidadConLaCuotaMayor ps blg descendientes menoresDeTres = some (c', q')) :
    q ≤ q' := by
  obtain ⟨p, hp, _⟩ :=
    comunidadConLaCuotaMenor_esDeLaLista ps blg descendientes menoresDeTres c q hmen
  have h1 : q ≤ cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres :=
    comunidadConLaCuotaMenor_esLaDeMenorCuota ps blg descendientes menoresDeTres c q hmen p hp
  have h2 : cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres ≤ q' :=
    comunidadConLaCuotaMayor_esLaDeMayorCuota ps blg descendientes menoresDeTres c' q' hmay p hp
  exact Nat.le_trans h1 h2

/-- [LIRPF 74.1.2.º] Con 30.000 € de base liquidable general y un descendiente, la cuota íntegra
general autonómica de cada una de las cinco comunidades: Murcia 2.598,90 €, Canarias 2.648,05 €,
Extremadura 2.790,00 €, Balears 2.794,50 € y Castilla-La Mancha 2.827,50 €. -/
theorem cuotasDeLasCincoConTreintaMil :
    cuotaGeneralDeLaUnidadFamiliar parametrosMurcia (euros 30000) 1 0 =
        eurosConCentimos 2598 90
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCanarias (euros 30000) 1 0 =
          eurosConCentimos 2648 05
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosExtremadura (euros 30000) 1 0 = euros 2790
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosBalears (euros 30000) 1 0 =
          eurosConCentimos 2794 50
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCastillaLaMancha (euros 30000) 1 0 =
          eurosConCentimos 2827 50 := by decide

/-- [LIRPF 74.1.2.º] Con 30.000 € y un descendiente, la comunidad más barata de las cinco es Murcia
—2.598,90 €— y la más cara Castilla-La Mancha, con 2.827,50 €. -/
theorem murciaEsLaMasBarataConTreintaMilYCastillaLaManchaLaMasCara :
    comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 30000) 1 0 =
        some (ComunidadAutonoma.murcia, eurosConCentimos 2598 90)
      ∧ comunidadConLaCuotaMayor lasCincoDelSurYLasIslas (euros 30000) 1 0 =
          some (ComunidadAutonoma.castillaLaMancha, eurosConCentimos 2827 50) := by decide

/-- [LIRPF 74.1.2.º] Con 24.000 € y un descendiente la más barata de las cinco es Extremadura, con
1.743 €, y la más cara Balears, con 1.939,50 €: en las bases bajas manda el primer tramo, que en
Extremadura es del 8 % y en Balears del 9 %. -/
theorem extremaduraEsLaMasBarataConVeinticuatroMilYBalearsLaMasCara :
    comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 24000) 1 0 =
        some (ComunidadAutonoma.extremadura, euros 1743)
      ∧ comunidadConLaCuotaMayor lasCincoDelSurYLasIslas (euros 24000) 1 0 =
          some (ComunidadAutonoma.illesBalears, eurosConCentimos 1939 50) := by decide

/-- [LIRPF 74.1.2.º] La comunidad más barata de las cinco cambia con la base: Extremadura con 24.000 €
y Murcia con 30.000 €. -/
theorem elOrdenCambiaEntreVeinticuatroYTreintaMil :
    (comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 24000) 1 0).map (·.1) =
        some ComunidadAutonoma.extremadura
      ∧ (comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 30000) 1 0).map (·.1) =
          some ComunidadAutonoma.murcia := by decide

/-- [LIRPF 74.1.2.º] Con 12.000 € y un descendiente la más barata de las cinco es Extremadura (324 €) y
la más cara Balears (409,50 €): la escala balear arranca en el 9 % con un primer tramo más largo que el
de las otras cuatro. -/
theorem balearsEsLaMasCaraConDoceMil :
    comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 12000) 1 0 =
        some (ComunidadAutonoma.extremadura, euros 324)
      ∧ comunidadConLaCuotaMayor lasCincoDelSurYLasIslas (euros 12000) 1 0 =
          some (ComunidadAutonoma.illesBalears, eurosConCentimos 409 50) := by decide

/-- [LIRPF 74.1.2.º] Con 60.000 € y un descendiente Murcia vuelve a ser la más barata de las cinco
—7.784,90 €— y Extremadura la más cara, con 8.908 €. -/
theorem murciaEsLaMasBarataConSesentaMil :
    comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 60000) 1 0 =
        some (ComunidadAutonoma.murcia, eurosConCentimos 7784 90)
      ∧ comunidadConLaCuotaMayor lasCincoDelSurYLasIslas (euros 60000) 1 0 =
          some (ComunidadAutonoma.extremadura, euros 8908) := by
  decide

/-- [LIRPF 74.1.2.º] Con 150.000 € y un descendiente Murcia sigue siendo la más barata de las cinco
—28.034,90 €— y Extremadura la más cara, con 30.810 €. -/
theorem murciaEsLaMasBarataConCientoCincuentaMil :
    comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 150000) 1 0 =
        some (ComunidadAutonoma.murcia, eurosConCentimos 28034 90)
      ∧ comunidadConLaCuotaMayor lasCincoDelSurYLasIslas (euros 150000) 1 0 =
          some (ComunidadAutonoma.extremadura, euros 30810) := by
  decide

/-- [LIRPF 74.1.2.º] Con dos descendientes, uno de ellos menor de tres años y 30.000 € de base, la más
barata de las cinco es Murcia con 2.059,40 € y la más cara Extremadura con 2.330 €: el orden cambia
respecto de la unidad familiar con un solo descendiente. -/
theorem conDosDescendientesMandaElMinimo :
    comunidadConLaCuotaMenor lasCincoDelSurYLasIslas (euros 30000) 2 1 =
        some (ComunidadAutonoma.murcia, eurosConCentimos 2059 40)
      ∧ comunidadConLaCuotaMayor lasCincoDelSurYLasIslas (euros 30000) 2 1 =
          some (ComunidadAutonoma.extremadura, euros 2330) := by
  decide

/-- [LIRPF 74.1.2.º] Con 12.000 € y un descendiente, Castilla-La Mancha y Murcia tributan lo mismo
—384,75 €— y el comparador devuelve «iguales»: comparten el primer tramo del 9,50 % con la misma base
de arranque. -/
theorem castillaLaManchaYMurciaEmpatanConDoceMil :
    comparaCuotaGeneral parametrosCastillaLaMancha parametrosMurcia (euros 12000) 1 0 =
        ComparacionCuota.iguales
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosMurcia (euros 12000) 1 0 =
          eurosConCentimos 384 75 := by decide

/-- [LIRPF 74.1.2.º] Con 30.000 € y un descendiente, Murcia tributa menos que Cataluña (2.598,90 €
frente a 2.899,75 €), aunque las dos escalas arranquen en el 9,50 %. -/
theorem murciaTributaMenosQueCataluna :
    LaCuotaEsMenorQue parametrosMurcia parametrosCataluna (euros 30000) 1 0 := by decide

/-- [LIRPF 74.1.2.º] Con 30.000 € y un descendiente, Madrid sigue siendo la comunidad más barata de
las diez parametrizadas, con 2.421,67 €, y Cataluña la más cara, con 2.899,75 €. -/
theorem madridEsLaMasBarataDeLasDiez :
    comunidadConLaCuotaMenor lasDiezComunidades (euros 30000) 1 0 =
        some (ComunidadAutonoma.madrid, eurosConCentimos 2421 67)
      ∧ comunidadConLaCuotaMayor lasDiezComunidades (euros 30000) 1 0 =
          some (ComunidadAutonoma.cataluna, eurosConCentimos 2899 75) := by
  decide

/-- [LIRPF 74.1.2.º] Con 150.000 € y un descendiente, Madrid es la más barata de las diez
—25.925,15 €— y la Comunidad Valenciana la más cara, con 32.662,95 €. -/
theorem madridYValenciaSonLosExtremosDeLasDiez :
    comunidadConLaCuotaMenor lasDiezComunidades (euros 150000) 1 0 =
        some (ComunidadAutonoma.madrid, eurosConCentimos 25925 15)
      ∧ comunidadConLaCuotaMayor lasDiezComunidades (euros 150000) 1 0 =
          some (ComunidadAutonoma.comunitatValenciana, eurosConCentimos 32662 95) := by
  decide

/-- [LIRPF 74.1.2.º] Con 12.000 € y un descendiente, la más barata de las diez es la Comunidad
Valenciana, con 292,95 €, y la más cara Balears, con 409,50 €: en las bases bajas manda el primer
tramo y no el tipo máximo, y con el 9,00 % de la escala de 2025 Valencia queda 1,79 € por debajo de
Madrid. -/
theorem valenciaEsLaMasBarataConDoceMilYBalearsLaMasCara :
    comunidadConLaCuotaMenor lasDiezComunidades (euros 12000) 1 0 =
        some (ComunidadAutonoma.comunitatValenciana, eurosConCentimos 292 95)
      ∧ comunidadConLaCuotaMayor lasDiezComunidades (euros 12000) 1 0 =
          some (ComunidadAutonoma.illesBalears, eurosConCentimos 409 50) := by
  decide

/-- [LIRPF 74.1.2.º] Con 30.000 € y un descendiente, ocho de las diez comunidades tributan por debajo
de 2.800 €: quedan fuera Castilla-La Mancha y Cataluña. -/
theorem ochoDeLasDiezTributanPorDebajoDeDosMilOchocientos :
    ((comunidadesPorDebajoDe lasDiezComunidades (euros 30000) 1 0 (euros 2800)).map (·.comunidad)) =
      [ ComunidadAutonoma.madrid, ComunidadAutonoma.galicia, ComunidadAutonoma.andalucia
      , ComunidadAutonoma.comunitatValenciana, ComunidadAutonoma.illesBalears
      , ComunidadAutonoma.canarias, ComunidadAutonoma.extremadura, ComunidadAutonoma.murcia ] := by
  decide

/-- [LIRPF 74.1.2.º] De las cinco comunidades de este módulo, solo Canarias y Murcia tributan por debajo
de 2.700 € con 30.000 € de base y un descendiente. -/
theorem canariasYMurciaPorDebajoDeDosMilSetecientos :
    ((comunidadesPorDebajoDe lasCincoDelSurYLasIslas (euros 30000) 1 0 (euros 2700)).map
        (·.comunidad)) =
      [ComunidadAutonoma.canarias, ComunidadAutonoma.murcia] := by decide

example : TablaExacta parametrosBalears := by decide
example : TablaExacta parametrosCanarias := by decide
example : TablaExacta parametrosMurcia := by decide
example : TablaCoherenteConRedondeo parametrosExtremadura := by decide
example : desviacionMaximaDeLaTabla parametrosCastillaLaMancha = 0 := by decide
example : ¬ TablaExacta parametrosMadrid := by decide
example : comparaCuotaGeneral parametrosMurcia parametrosCanarias (euros 30000) 1 0 =
    ComparacionCuota.primeraMenor := by decide
example : ¬ LaCuotaEsMenorQue parametrosCastillaLaMancha parametrosMurcia (euros 12000) 1 0 := by
  decide
example : ¬ PorDebajoDe parametrosMurcia (euros 30000) 1 0 (eurosConCentimos 2598 90) := by decide
example : comunidadesPorDebajoDe lasCincoDelSurYLasIslas (euros 30000) 1 0
    (eurosConCentimos 2598 90) = [] := by decide
example : comunidadesPorDebajoDe lasDiezComunidades (euros 150000) 1 0 (euros 28000) =
    [parametrosMadrid] := by decide
example : cuotaGeneralDeLaUnidadFamiliar parametrosCanarias 0 0 0 = 0 := by decide
example : (lasCincoDelSurYLasIslas.map (·.comunidad)) =
    [ ComunidadAutonoma.illesBalears, ComunidadAutonoma.canarias
    , ComunidadAutonoma.castillaLaMancha, ComunidadAutonoma.extremadura
    , ComunidadAutonoma.murcia ] := by decide

/-! ## Propuestas para el núcleo

Este módulo no duplica el vocabulario del gravamen autonómico: importa `ParametrosIRPFAutonomico`,
`cuotaGeneralDeLaUnidadFamiliar`, `comunidadConLaCuotaMenor`, `comparaCuotaGeneral`, `TablaExacta` y
`desviacionesDeLaTabla` de `LeyEspanola.Territorial.IRPFAutonomico` y añade solo lo propio de estas cinco
comunidades. Con dos módulos ya como consumidores, los ayudantes de fidelidad de las tablas
(`desviacionesDeLaTabla`, `desviacionMaxima`, `desviacionMaximaDeLaTabla`), los comparadores
`comunidadConLaCuotaMenor` y `comunidadConLaCuotaMayor` con sus teoremas, y `eurosConCentimos` son
candidatos a vivir en un módulo compartido —`LeyEspanola/IRPF/EscalasAutonomicas.lean` o `Nucleo/`— del
que importen los dos, en el sentido de la regla 7 de `AGENTS.md`. Se mantiene, como en el módulo base, la propuesta de mover
`ComunidadAutonoma` de `LeyEspanola/FinanciacionCCAA/Tipos.lean` a `Nucleo/`, porque ya la usan los dos
árboles.
-/

end LeyEspanola.Territorial.IRPFAutonomicoSurEspanaInsular
