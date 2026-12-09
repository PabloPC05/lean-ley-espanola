import LeyEspanola.IRPF.ImputacionTemporal
import LeyEspanola.Territorial.IRPFAutonomico

/-!
# IRPF: escalas autonómicas generales de Aragón, Asturias, Cantabria, Castilla y León y La Rioja

`LeyEspanola.Territorial.IRPFAutonomico` formaliza la capa paramétrica del gravamen autonómico del
IRPF —la escala del art. 74.1.1.º de la LIRPF, la minoración del mínimo del art. 74.1.2.º y la escala
del ahorro del art. 76— y verifica cinco comunidades. Este módulo añade las cinco del norte
peninsular con la escala general vigente en el ejercicio 2025 y, donde la norma autonómica sustituye
los importes estatales, los mínimos del contribuyente y por descendientes con los que se minora esa
escala.

Citas que se abrevian en los docstrings ([LIRPF] y [Ley22/2009] son las del repositorio):

* [Aragón 110-1] Decreto Legislativo 1/2005, de 26 de septiembre, del Gobierno de Aragón, por el que
  se aprueba el texto refundido de las disposiciones dictadas por la Comunidad Autónoma de Aragón en
  materia de tributos cedidos (`BOA-d-2005-90006`), art. 110-1, en la redacción del art. 64.1 de la
  Ley 17/2023, de 22 de diciembre, de presupuestos de la Comunidad Autónoma de Aragón para 2024
  (`BOE-A-2024-903`), con efectos desde el 1 de enero de 2023.
* [Aragón 110-1 a 110-22] El bloque de preceptos del texto refundido aragonés que regula el gravamen
  autonómico del IRPF —la escala del art. 110-1 y las deducciones de los arts. 110-2 a 110-22—, ninguno
  de los cuales fija mínimos del contribuyente ni por descendientes.
* [Asturias 2] Decreto Legislativo 2/2014, de 22 de octubre, por el que se aprueba el texto refundido
  de las disposiciones legales del Principado de Asturias en materia de tributos cedidos por el
  Estado (`BOE-A-2015-945`), art. 2, en la redacción del art. único.1 de la Ley del Principado de
  Asturias 3/2025, de 19 de noviembre (`BOE-A-2025-25707`).
* [Asturias 2 bis] Los arts. 2 bis —mínimo del contribuyente—, 2 ter —por descendientes—, 2 quater
  —por ascendientes— y 2 quinquies —por discapacidad— del mismo texto refundido, añadidos por el art.
  único.2 de la Ley 3/2025.
* [Ley 3/2025, DF única] La disposición final única de la Ley del Principado de Asturias 3/2025, de 19
  de noviembre (`BOE-A-2025-25707`), que fija su entrada en vigor el día siguiente al de la publicación
  en el BOPA, acaecida el 2 de diciembre de 2025.
* [Cantabria 1] Decreto Legislativo 62/2008, de 19 de junio, por el que se aprueba el texto refundido
  de la Ley de Medidas Fiscales en materia de Tributos cedidos por el Estado (`BOCT-c-2008-90028`),
  art. 1, en la redacción del art. 3.1 de la Ley de Cantabria 3/2023, de 26 de diciembre
  (`BOE-A-2024-1373`), en vigor desde el 1 de enero de 2024.
* [Castilla y León 1] Decreto Legislativo 1/2013, de 12 de septiembre, por el que se aprueba el texto
  refundido de las disposiciones legales de la Comunidad de Castilla y León en materia de tributos
  propios y cedidos (`BOCL-h-2013-90254`), art. 1, en la redacción del art. 1.1 de la Ley 2/2022, de
  1 de diciembre (`BOE-A-2022-21578`), con efectos desde el 1 de enero de 2022.
* [Castilla y León 1 bis] El art. 1 bis del mismo texto refundido —mínimo personal y familiar—,
  añadido por el art. 1.2 de la Ley 10/2014, de 22 de diciembre (`BOE-A-2015-1117`), en vigor desde el
  1 de enero de 2015.
* [La Rioja 31] Ley 10/2017, de 27 de octubre, por la que se consolidan las disposiciones legales de
  la Comunidad Autónoma de La Rioja en materia de impuestos propios y tributos cedidos
  (`BOE-A-2017-13750`), art. 31, en la redacción del art. 1.1 de la Ley 13/2023, de 28 de diciembre
  (`BOE-A-2024-1778`), en vigor desde el 1 de enero de 2024.
* [La Rioja 31 bis] El art. 31 bis del mismo texto, que eleva en un 10 % el mínimo por discapacidad
  de descendientes, añadido por el art. 1.2 de la Ley 2/2018, de 30 de enero (`BOE-A-2018-1917`).

Formalizado:

* las cinco escalas autonómicas generales de 2025 con la cuota íntegra acumulada que publica cada
  norma: `escalaAutonomicaAragon` ([Aragón 110-1], nueve tramos del 9,50 % al 25,50 %),
  `escalaAutonomicaAsturias` ([Asturias 2], ocho tramos del 9 % al 26 %), `escalaAutonomicaCantabria`
  ([Cantabria 1], seis tramos del 8,50 % al 24,50 %), `escalaAutonomicaCastillaYLeon`
  ([Castilla y León 1], cinco tramos del 9 % al 21,50 %) y `escalaAutonomicaLaRioja` ([La Rioja 31],
  ocho tramos del 8 % al 27 %);
* las cinco parametrizaciones del ejercicio 2025 —`parametrosAragon`, `parametrosAsturias`,
  `parametrosCantabria`, `parametrosCastillaYLeon` y `parametrosLaRioja`— y su lista
  `lasCincoDelNorte`;
* los mínimos del contribuyente y por descendientes propios donde la norma autonómica los fija:
  Asturias ([Asturias 2 bis]) y Castilla y León ([Castilla y León 1 bis]); y la comprobación de que
  Aragón, Cantabria y La Rioja no se apartan de los del art. 57 y 58 de la LIRPF;
* el contraste entre la cuota publicada por cada norma y la que resulta de sus propios tipos
  (`desviacionesDeLaTabla`, `desviacionMaximaDeLaTabla`), los tipos marginales de cada escala y la
  comparación entre las cinco comunidades para una misma base y unidad familiar
  (`comparaCuotaGeneral`, `comunidadConLaCuotaMenor`, `EsLaMasBarataDelNorte`).

Ejercicio de referencia: 2025, el mismo de las cinco comunidades de
`LeyEspanola.Territorial.IRPFAutonomico`, para que las diez parametrizaciones se puedan comparar entre
sí. Las cinco escalas son además las vigentes a 9 de diciembre de 2026, fecha de la última consulta a
los textos consolidados del BOE, que no registran ninguna modificación de esos artículos posterior a la
que se cita en cada uno.
Caso: un contribuyente con 30.000 € de base liquidable general y un descendiente compara Aragón con
Madrid; si las diez no hablaran del mismo período impositivo, la comparación mezclaría normas de años
distintos.
Fuente: los textos consolidados citados arriba, con última actualización del BOE de 7 de julio de 2025
(Aragón), 31 de diciembre de 2025 (Asturias), 30 de abril de 2026 (Cantabria), 14 de mayo de 2024
(Castilla y León) y 29 de octubre de 2026 (La Rioja).

Interpretación: la reforma asturiana de 2025 se aplica al período impositivo 2025 aunque su entrada en
vigor sea del 3 de diciembre de 2025 y la ley no lleve cláusula de efectos retroactivos, porque el
impuesto se devenga el último día del período —el 31 de diciembre de 2025, ya con la ley en vigor— y
porque la propia ley anuncia que se aplicará «al presente ejercicio fiscal» para que los contribuyentes
la disfruten en la autoliquidación de 2025. La lectura contraria, que dejaría 2025 con la escala y los
mínimos anteriores, exigiría que la ley solo alcanzara los períodos iniciados después de su entrada en
vigor, cosa que ni el texto ni la exposición de motivos dicen.
Caso: con 30.000 € de base liquidable general y un descendiente, la cuota asturiana es 2.685,30 € con
la escala nueva y los mínimos propios y 2.756,85 € con los mínimos estatales.
Fuente: Ley del Principado de Asturias 3/2025, de 19 de noviembre (`BOE-A-2025-25707`), preámbulo
(«se plantea la entrada en vigor de la norma al día siguiente de su publicación en el «Boletín Oficial
del Principado de Asturias» con el fin de que resulte de aplicación al presente ejercicio fiscal, lo
que garantizará que los contribuyentes puedan beneficiarse de la rebaja de la tarifa y del incremento
de los mínimos personales y familiares en su autoliquidación del ejercicio 2025») y disposición final
única; LIRPF art. 12.2 (`BOE-A-2006-20764`), que devenga el impuesto el 31 de diciembre de cada año
—el último día del período anual— «sin perjuicio de lo establecido en el artículo siguiente», y que
formaliza `PeriodoImpositivo.devengo` en `LeyEspanola.IRPF.ImputacionTemporal` junto con el devengo en
la fecha del fallecimiento del art. 13.2.

Interpretación: la comunidad que no regula mínimos propios aplica los del art. 57 y 58 de la LIRPF en
sus cuantías estatales, porque el art. 46.1.a) de la Ley 22/2009 solo la habilita a establecer
«incrementos o disminuciones» y el silencio de su norma deja el importe estatal intacto.
Caso: Aragón no tiene artículo de mínimos —su texto refundido solo regula la escala (art. 110-1) y
deducciones (arts. 110-2 a 110-22)—, de modo que un contribuyente aragonés con un descendiente tiene
un mínimo personal y familiar de 5.550 € más 2.400 €, los estatales.
Fuente: Ley 22/2009, art. 46.1.a) (`BOE-A-2009-20375`), y el texto refundido aragonés
(`BOA-d-2005-90006`), arts. 110-1 a 110-22.

Simplificaciones:

* El mínimo personal y familiar autonómico que se parametriza es el del contribuyente más el de
  descendientes. Los mínimos por ascendientes y por discapacidad —que Asturias regula en los arts. 2
  quater y 2 quinquies, Castilla y León en el art. 1 bis, apartados 3 y 4, y La Rioja en el art. 31
  bis— quedan fuera, como en las cinco comunidades de `LeyEspanola.Territorial.IRPFAutonomico`.
  Caso: un contribuyente asturiano de 70 años con un ascendiente de 80 años a su cargo se modela con
  el mínimo del contribuyente más 1.265 € por la edad, sin sumar los 1.265 € del mínimo por
  ascendientes ni sus 1.540 € de incremento.
  Fuente: [Asturias 2 bis], arts. 2 quater y 2 quinquies; [Castilla y León 1 bis], apartados 3 y 4;
  [La Rioja 31 bis].
* Las tablas autonómicas publican la cuota íntegra acumulada redondeada al céntimo, mientras que el
  modelo trunca las operaciones porcentuales como `LeyEspanola.IRPF.Tipos`; el modelo transcribe la
  cuota publicada y comprueba que no se aparta más de un céntimo de la que resulta de los tipos de
  los tramos anteriores, que es lo que ocurre en Aragón y en Asturias.
  Caso: en Aragón, 13.072,50 € al 9,50 % son 1.241,8875 €, que la tabla publica como 1.241,89 € y el
  truncamiento daría 1.241,88 €; en Asturias, 16.592,80 € al 21,50 % son 3.567,452 €, que la tabla
  acumula sobre 7.810,16 € como 11.377,62 € y el truncamiento daría 11.377,61 €.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo), y las tablas de [Aragón 110-1] y [Asturias 2].
* Las deducciones autonómicas de las cinco normas —[Aragón 110-2] a [Aragón 110-22],
  [Asturias 3] y siguientes, [Cantabria 2], [Castilla y León 2] y siguientes y [La Rioja 32]— no se
  parametrizan: el campo `deducciones` queda vacío y el módulo no rebaja la cuota por ellas.
  Caso: la deducción aragonesa del art. 110-2 por el tercer hijo —500 € con carácter general y 600 €
  solo si la base imponible general más la del ahorro, menos el mínimo del contribuyente y el de
  descendientes, no supera 35.000 € en declaración conjunta ni 21.000 € en individual— no se resta de
  la cuota íntegra autonómica que aquí se calcula.
  Fuente: los artículos citados de cada texto refundido y el campo `DeduccionAutonomica.importe` de
  `LeyEspanola.Territorial.IRPFAutonomico`.
* La escala del ahorro del gravamen autonómico no es un parámetro: el art. 76 de la LIRPF la fija
  igual a la estatal y el módulo usa `escalaAhorroAutonomica` de `LeyEspanola.IRPF.CuotaYEscalas`.
  Caso: una base liquidable del ahorro de 20.000 € tributa igual en las cinco comunidades del norte;
  solo cambia la parte general.
  Fuente: LIRPF art. 76 (`BOE-A-2006-20764`).

No formalizado:

* La deflactación de La Rioja no formalizada: el art. 31 ter de la Ley 10/2017, añadido por el art. 1.1
  de la Ley 9/2025, de 29 de diciembre (`BOE-A-2026-991`), manda deflactar la escala y actualizar los
  mínimos cuando la variación interanual del IPC de La Rioja del mes de diciembre —el que publica el
  INE— supere el 3 %: los tramos de la base liquidable general se actualizan con la totalidad de ese
  porcentaje (ap. 1 y 2.b) y los mínimos del contribuyente y por descendientes, ascendientes y
  discapacidad, con el límite del 10 % por cada concepto del art. 46 de la Ley 22/2009 (ap. 3). No se
  formaliza porque los importes resultantes no están en la ley: dependen del dato del INE y de un
  proyecto de ley que el Gobierno riojano ha de presentar al Parlamento con la nueva escala antes de que
  acabe el tercer trimestre del ejercicio siguiente al de la publicación del dato (ap. 2.c), de modo que
  la actualización no es automática. Solo desde el 1 de enero de 2026: la escala de 2025 es la del
  art. 31.
* Los requisitos personales de los mínimos —convivencia, edad del descendiente, límite de rentas de
  8.000 €— no formalizados: el modelo recibe ya contados los descendientes y sus edades, como en
  `LeyEspanola.IRPF.Minimos`.
* Las deducciones autonómicas de las cinco comunidades no formalizadas, por la simplificación
  anterior: cada norma las regula con sus propios requisitos de renta, edad o empadronamiento.
* Las restantes comunidades autónomas de régimen común y las forales no formalizadas aquí: las
  primeras se admiten como dato nuevo en `ParametrosIRPFAutonomico` y las segundas ya están en
  `LeyEspanola.FinanciacionCCAA`, sin escala autonómica sobre la base estatal.
-/

namespace LeyEspanola.Territorial.IRPFAutonomicoNorte

open LeyEspanola.IRPF
open LeyEspanola.IRPF.CuotaYEscalas (tiposMarginales)
open LeyEspanola.IRPF.Minimos
  (importeGeneralArt57 importePorOrdenDescendiente incrementoMayorDe65 incrementoMayorDe75
    incrementoMenorDeTres)
open LeyEspanola.IRPF.ImputacionTemporal (periodoAnioNatural)
open LeyEspanola.FinanciacionCCAA (ComunidadAutonoma)
open LeyEspanola.Territorial.IRPFAutonomico

/-! ## Escalas autonómicas generales (art. 74.1.1.º LIRPF) -/

/-- [Aragón 110-1] Escala autonómica de Aragón aplicable a la base liquidable general (art. 110-1 del
texto refundido de 2005, en la redacción del art. 64.1 de la Ley 17/2023, con efectos desde el 1 de
enero de 2023): nueve tramos del 9,50 % al 25,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 13.072,50 | 9,50 |
| 13.072,50 | 1.241,89 | 8.137,50 | 12,00 |
| 21.210,00 | 2.218,39 | 15.750,00 | 15,00 |
| 36.960,00 | 4.580,89 | 15.540,00 | 18,50 |
| 52.500,00 | 7.455,79 | 7.500,00 | 20,50 |
| 60.000,00 | 8.993,29 | 20.000,00 | 23,00 |
| 80.000,00 | 13.593,29 | 10.000,00 | 24,00 |
| 90.000,00 | 15.993,29 | 40.000,00 | 25,00 |
| 130.000,00 | 25.993,29 | En adelante | 25,50 | -/
def escalaAutonomicaAragon : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨eurosConCentimos 13072 50, eurosConCentimos 1241 89, 1200⟩
  , ⟨eurosConCentimos 21210 00, eurosConCentimos 2218 39, 1500⟩
  , ⟨eurosConCentimos 36960 00, eurosConCentimos 4580 89, 1850⟩
  , ⟨eurosConCentimos 52500 00, eurosConCentimos 7455 79, 2050⟩
  , ⟨eurosConCentimos 60000 00, eurosConCentimos 8993 29, 2300⟩
  , ⟨eurosConCentimos 80000 00, eurosConCentimos 13593 29, 2400⟩
  , ⟨eurosConCentimos 90000 00, eurosConCentimos 15993 29, 2500⟩
  , ⟨eurosConCentimos 130000 00, eurosConCentimos 25993 29, 2550⟩
  ]

/-- [Asturias 2] Escala autonómica del Principado de Asturias aplicable a la base liquidable general
(art. 2 del texto refundido de 2014, en la redacción del art. único.1 de la Ley 3/2025): ocho tramos
del 9 % al 26 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 9,00 |
| 12.450,00 | 1.120,50 | 5.257,20 | 12,00 |
| 17.707,20 | 1.751,36 | 15.300,00 | 14,00 |
| 33.007,20 | 3.893,36 | 20.400,00 | 19,20 |
| 53.407,20 | 7.810,16 | 16.592,80 | 21,50 |
| 70.000,00 | 11.377,62 | 20.000,00 | 22,50 |
| 90.000,00 | 15.877,62 | 85.000,00 | 25,00 |
| 175.000,00 | 37.127,62 | En adelante | 26,00 | -/
def escalaAutonomicaAsturias : List TramoEscala :=
  [ ⟨euros 0, euros 0, 900⟩
  , ⟨eurosConCentimos 12450 00, eurosConCentimos 1120 50, 1200⟩
  , ⟨eurosConCentimos 17707 20, eurosConCentimos 1751 36, 1400⟩
  , ⟨eurosConCentimos 33007 20, eurosConCentimos 3893 36, 1920⟩
  , ⟨eurosConCentimos 53407 20, eurosConCentimos 7810 16, 2150⟩
  , ⟨eurosConCentimos 70000 00, eurosConCentimos 11377 62, 2250⟩
  , ⟨eurosConCentimos 90000 00, eurosConCentimos 15877 62, 2500⟩
  , ⟨eurosConCentimos 175000 00, eurosConCentimos 37127 62, 2600⟩
  ]

/-- [Cantabria 1] Escala autonómica de Cantabria aplicable a la base liquidable general (art. 1 del
texto refundido de 2008, en la redacción del art. 3.1 de la Ley 3/2023, en vigor desde el 1 de enero
de 2024): seis tramos del 8,50 % al 24,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 13.000,00 | 8,50 |
| 13.000,00 | 1.105,00 | 8.000,00 | 11,00 |
| 21.000,00 | 1.985,00 | 14.200,00 | 14,50 |
| 35.200,00 | 4.044,00 | 24.800,00 | 18,00 |
| 60.000,00 | 8.508,00 | 30.000,00 | 22,50 |
| 90.000,00 | 15.258,00 | En adelante | 24,50 | -/
def escalaAutonomicaCantabria : List TramoEscala :=
  [ ⟨euros 0, euros 0, 850⟩
  , ⟨eurosConCentimos 13000 00, eurosConCentimos 1105 00, 1100⟩
  , ⟨eurosConCentimos 21000 00, eurosConCentimos 1985 00, 1450⟩
  , ⟨eurosConCentimos 35200 00, eurosConCentimos 4044 00, 1800⟩
  , ⟨eurosConCentimos 60000 00, eurosConCentimos 8508 00, 2250⟩
  , ⟨eurosConCentimos 90000 00, eurosConCentimos 15258 00, 2450⟩
  ]

/-- [Castilla y León 1] Escala autonómica de Castilla y León aplicable a la base liquidable general
(art. 1 del texto refundido de 2013, en la redacción del art. 1.1 de la Ley 2/2022, con efectos desde
el 1 de enero de 2022): cinco tramos del 9 % al 21,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 9,00 |
| 12.450,00 | 1.120,50 | 7.750,00 | 12,00 |
| 20.200,00 | 2.050,50 | 15.000,00 | 14,00 |
| 35.200,00 | 4.150,50 | 18.207,20 | 18,50 |
| 53.407,20 | 7.518,83 | En adelante | 21,50 | -/
def escalaAutonomicaCastillaYLeon : List TramoEscala :=
  [ ⟨euros 0, euros 0, 900⟩
  , ⟨eurosConCentimos 12450 00, eurosConCentimos 1120 50, 1200⟩
  , ⟨eurosConCentimos 20200 00, eurosConCentimos 2050 50, 1400⟩
  , ⟨eurosConCentimos 35200 00, eurosConCentimos 4150 50, 1850⟩
  , ⟨eurosConCentimos 53407 20, eurosConCentimos 7518 83, 2150⟩
  ]

/-- [La Rioja 31] Escala autonómica de La Rioja aplicable a la base liquidable general (art. 31 de la
Ley 10/2017, en la redacción del art. 1.1 de la Ley 13/2023, en vigor desde el 1 de enero de 2024):
ocho tramos del 8 % al 27 %, que es el tipo marginal máximo más alto de las cinco.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 8,00 |
| 12.450,00 | 996,00 | 7.750,00 | 10,60 |
| 20.200,00 | 1.817,50 | 15.000,00 | 13,60 |
| 35.200,00 | 3.857,50 | 4.800,00 | 17,80 |
| 40.000,00 | 4.711,90 | 10.000,00 | 18,30 |
| 50.000,00 | 6.541,90 | 10.000,00 | 19,00 |
| 60.000,00 | 8.441,90 | 60.000,00 | 24,50 |
| 120.000,00 | 23.141,90 | En adelante | 27,00 | -/
def escalaAutonomicaLaRioja : List TramoEscala :=
  [ ⟨euros 0, euros 0, 800⟩
  , ⟨eurosConCentimos 12450 00, eurosConCentimos 996 00, 1060⟩
  , ⟨eurosConCentimos 20200 00, eurosConCentimos 1817 50, 1360⟩
  , ⟨eurosConCentimos 35200 00, eurosConCentimos 3857 50, 1780⟩
  , ⟨eurosConCentimos 40000 00, eurosConCentimos 4711 90, 1830⟩
  , ⟨eurosConCentimos 50000 00, eurosConCentimos 6541 90, 1900⟩
  , ⟨eurosConCentimos 60000 00, eurosConCentimos 8441 90, 2450⟩
  , ⟨eurosConCentimos 120000 00, eurosConCentimos 23141 90, 2700⟩
  ]

/-! ## Mínimos estatales de referencia

Las comunidades que no sustituyen los mínimos del art. 57 y 58 de la LIRPF se parametrizan con estos
importes, que la LIRPF no ha movido desde la redacción de la Ley 26/2014, de 27 de noviembre, en vigor
desde el 1 de enero de 2015. -/

/-- [LIRPF 58.1] Mínimos por descendientes estatales por orden —2.400 €, 2.700 €, 4.000 € y 4.500 €—,
con los que se parametrizan las comunidades que no los modifican. -/
def minimoPorDescendientesEstatal : List Centimos :=
  [ importePorOrdenDescendiente 1
  , importePorOrdenDescendiente 2
  , importePorOrdenDescendiente 3
  , importePorOrdenDescendiente 4 ]

/-! ## Entrada en vigor de la reforma asturiana

La Ley 3/2025 se publicó en el BOPA el 2 de diciembre de 2025 y entró en vigor el día siguiente ([Ley
3/2025, DF única]); el período impositivo 2025 devenga el impuesto el 31 de diciembre de 2025, de modo
que la reforma ya estaba en vigor en la fecha del devengo y alcanza al ejercicio completo. -/

/-- [Ley 3/2025, DF única] Fecha de entrada en vigor de la Ley del Principado de Asturias 3/2025:
publicada en el BOPA el 2 de diciembre de 2025, en vigor el 3 de diciembre de 2025. -/
def entradaEnVigorLeyAsturiana3_2025 : Fecha := ⟨2025, 12, 3⟩

/-- [LIRPF 12.2], [Ley 3/2025, DF única] La reforma asturiana estaba en vigor cuando se devengó el
impuesto del período impositivo 2025: el 3 de diciembre de 2025 es anterior al 31 de diciembre de 2025,
fecha del devengo del período anual de 2025. -/
theorem laReformaAsturianaEstabaEnVigorAlDevengar2025 :
    entradaEnVigorLeyAsturiana3_2025.lt (periodoAnioNatural 2025).devengo = true := by decide

/-! ## Parametrizaciones del ejercicio 2025 -/

/-- [Aragón 110-1] Parámetros de Aragón para 2025: la escala de nueve tramos y los mínimos estatales
sin cambio, porque el texto refundido aragonés no regula mínimos propios —solo la escala del
art. 110-1 y las deducciones de los arts. 110-2 a 110-22—. -/
def parametrosAragon : ParametrosIRPFAutonomico :=
  { comunidad := .aragon
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaAragon
    minimoContribuyente := importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden := minimoPorDescendientesEstatal
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- [Asturias 2], [Asturias 2 bis] Parámetros del Principado de Asturias para 2025: escala del 9 % al
26 % y mínimo del contribuyente de 6.105 €, con 1.265 € más si la edad supera los 65 años y otros
1.540 € si supera los 75, mínimos por descendientes de 2.640 €, 2.970 €, 4.400 € y 4.950 € y 3.080 €
más por menor de tres años: cada cuantía es exactamente el 110 % de la estatal, el incremento máximo que
permite el art. 46.1.a) de la Ley 22/2009. -/
def parametrosAsturias : ParametrosIRPFAutonomico :=
  { comunidad := .asturias
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaAsturias
    minimoContribuyente := eurosConCentimos 6105 00
    incrementoMayorDe65 := eurosConCentimos 1265 00
    incrementoMayorDe75 := eurosConCentimos 1540 00
    minimoPorDescendientesPorOrden :=
      [ eurosConCentimos 2640 00, eurosConCentimos 2970 00, eurosConCentimos 4400 00,
        eurosConCentimos 4950 00 ]
    incrementoMenorDeTres := eurosConCentimos 3080 00 }

/-- [Asturias 2] Contraste que aísla el efecto de la reforma del mínimo: la escala asturiana de 2025
aplicada con los mínimos estatales del art. 57 y 58 de la LIRPF, que son los que regían antes de que la
Ley 3/2025 añadiera los propios ([Asturias 2 bis]). No reproduce el régimen anterior a la reforma, en el
que también cambiaba la escala. -/
def parametrosAsturiasConLosMinimosEstatales : ParametrosIRPFAutonomico :=
  { parametrosAsturias with
    minimoContribuyente := importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden := minimoPorDescendientesEstatal
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- [Cantabria 1] Parámetros de Cantabria para 2025: la escala de seis tramos y los mínimos estatales,
que el texto refundido cántabro no modifica —solo regula la escala en el art. 1 y las deducciones en
el art. 2—. -/
def parametrosCantabria : ParametrosIRPFAutonomico :=
  { comunidad := .cantabria
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaCantabria
    minimoContribuyente := importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden := minimoPorDescendientesEstatal
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- [Castilla y León 1], [Castilla y León 1 bis] Parámetros de Castilla y León para 2025: escala del
9 % al 21,50 % y los mínimos del art. 1 bis, que son los mismos importes que los estatales —5.550 €
por el contribuyente, 1.150 € más si la edad supera los 65 años y otros 1.400 € si supera los 75, 2.400 €,
2.700 €, 4.000 € y 4.500 € por los descendientes primero a cuarto y 2.800 € más por menor de tres años—. -/
def parametrosCastillaYLeon : ParametrosIRPFAutonomico :=
  { comunidad := .castillaYLeon
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaCastillaYLeon
    minimoContribuyente := eurosConCentimos 5550 00
    incrementoMayorDe65 := eurosConCentimos 1150 00
    incrementoMayorDe75 := eurosConCentimos 1400 00
    minimoPorDescendientesPorOrden :=
      [ eurosConCentimos 2400 00, eurosConCentimos 2700 00, eurosConCentimos 4000 00,
        eurosConCentimos 4500 00 ]
    incrementoMenorDeTres := eurosConCentimos 2800 00 }

/-- [La Rioja 31] Parámetros de La Rioja para 2025: la escala de ocho tramos y los mínimos estatales,
que la ley riojana no eleva —el art. 31 bis solo incrementa el mínimo por discapacidad de
descendientes—. -/
def parametrosLaRioja : ParametrosIRPFAutonomico :=
  { comunidad := .laRioja
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaLaRioja
    minimoContribuyente := importeGeneralArt57
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden := minimoPorDescendientesEstatal
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres }

/-- Las cinco comunidades del norte peninsular parametrizadas, en el orden en que las compara el
módulo: Aragón, Asturias, Cantabria, Castilla y León y La Rioja. -/
def lasCincoDelNorte : List ParametrosIRPFAutonomico :=
  [parametrosAragon, parametrosAsturias, parametrosCantabria, parametrosCastillaYLeon,
    parametrosLaRioja]

/-! ## Tipos marginales y fidelidad de las tablas publicadas

Las normas publican la cuota íntegra acumulada de cada tramo redondeada al céntimo. La comprobación
recalcula esa cuota a partir del tramo anterior: cero de desviación en Cantabria, Castilla y León y
La Rioja, y un céntimo en Aragón y Asturias por el redondeo. -/

/-- [Aragón 110-1] Los tipos marginales de la escala aragonesa son el 9,50 %, el 12 %, el 15 %, el
18,50 %, el 20,50 %, el 23 %, el 24 %, el 25 % y el 25,50 %. -/
theorem tiposDeLaEscalaAragon :
    tiposMarginales escalaAutonomicaAragon = [950, 1200, 1500, 1850, 2050, 2300, 2400, 2500, 2550] := by
  decide

/-- [Asturias 2] Los tipos marginales de la escala asturiana son el 9 %, el 12 %, el 14 %, el 19,20 %,
el 21,50 %, el 22,50 %, el 25 % y el 26 %. -/
theorem tiposDeLaEscalaAsturias :
    tiposMarginales escalaAutonomicaAsturias = [900, 1200, 1400, 1920, 2150, 2250, 2500, 2600] := by
  decide

/-- [Cantabria 1] Los tipos marginales de la escala cántabra son el 8,50 %, el 11 %, el 14,50 %, el
18 %, el 22,50 % y el 24,50 %. -/
theorem tiposDeLaEscalaCantabria :
    tiposMarginales escalaAutonomicaCantabria = [850, 1100, 1450, 1800, 2250, 2450] := by decide

/-- [Castilla y León 1] Los tipos marginales de la escala castellano-leonesa son el 9 %, el 12 %, el
14 %, el 18,50 % y el 21,50 %. -/
theorem tiposDeLaEscalaCastillaYLeon :
    tiposMarginales escalaAutonomicaCastillaYLeon = [900, 1200, 1400, 1850, 2150] := by decide

/-- [La Rioja 31] Los tipos marginales de la escala riojana son el 8 %, el 10,60 %, el 13,60 %, el
17,80 %, el 18,30 %, el 19 %, el 24,50 % y el 27 %. -/
theorem tiposDeLaEscalaLaRioja :
    tiposMarginales escalaAutonomicaLaRioja = [800, 1060, 1360, 1780, 1830, 1900, 2450, 2700] := by
  decide

/-- [Aragón 110-1] La tabla aragonesa se aparta un céntimo de la aritmética de sus tramos en el
segundo: la cuota publicada de 1.241,89 € sale de redondear 1.241,8875 € sobre 13.072,50 € al 9,50 %. -/
theorem desviacionDeLaEscalaAragon :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaAragon) = 1 := by decide

/-- [Asturias 2] La tabla asturiana se aparta un céntimo en el sexto tramo: 16.592,80 € al 21,50 %
son 3.567,452 €, que la tabla acumula sobre 7.810,16 € como 11.377,62 €. -/
theorem desviacionDeLaEscalaAsturias :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaAsturias) = 1 := by decide

/-- [Cantabria 1] La tabla cántabra coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaCantabria :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaCantabria) = 0 := by decide

/-- [Castilla y León 1] La tabla castellano-leonesa coincide exactamente con la aritmética de sus
tramos. -/
theorem desviacionDeLaEscalaCastillaYLeon :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaCastillaYLeon) = 0 := by decide

/-- [La Rioja 31] La tabla riojana coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaLaRioja :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaLaRioja) = 0 := by decide

/-- Las cinco tablas publicadas por las normas del norte coinciden con la aritmética de sus tramos
salvo, como mucho, un céntimo de redondeo. -/
theorem lasCincoTablasDelNorteCoherentesConRedondeo :
    lasCincoDelNorte.all (fun p => desviacionMaximaDeLaTabla p ≤ 1) = true := by decide

/-- Solo Cantabria, Castilla y León y La Rioja publican una tabla que coincide al céntimo con sus
tipos; Aragón y Asturias se apartan un céntimo por el redondeo de la cuota acumulada. -/
theorem tablasExactasDelNorte :
    (lasCincoDelNorte.filter (fun p => desviacionMaximaDeLaTabla p = 0)).map (·.comunidad) =
      [ComunidadAutonoma.cantabria, ComunidadAutonoma.castillaYLeon, ComunidadAutonoma.laRioja] := by
  decide

/-- En las cinco comunidades la escala está ordenada de menor a mayor base de arranque: sin ese orden
`aplicarEscala` no describe el art. 74.1.1.º de la LIRPF. -/
theorem lasCincoEscalasDelNorteOrdenadas :
    lasCincoDelNorte.all
      (fun p => (p.escalaGeneral.map (·.hasta)).zip (p.escalaGeneral.map (·.hasta)).tail |>.all
        (fun (a, b) => a < b)) = true := by decide

/-- La Rioja tiene el marginal máximo más alto de las cinco escalas (27 %), seguida de Asturias (26 %),
Aragón (25,50 %) y Castilla y León (21,50 %), y también el primer tramo más bajo (8 %); el de Cantabria
arranca en el 8,50 %. -/
theorem marginalesMaximosYMinimosDelNorte :
    (tiposMarginales escalaAutonomicaLaRioja).getLast? = some 2700
      ∧ (tiposMarginales escalaAutonomicaAsturias).getLast? = some 2600
      ∧ (tiposMarginales escalaAutonomicaAragon).getLast? = some 2550
      ∧ (tiposMarginales escalaAutonomicaCastillaYLeon).getLast? = some 2150
      ∧ (tiposMarginales escalaAutonomicaLaRioja).head? = some 800
      ∧ (tiposMarginales escalaAutonomicaCantabria).head? = some 850 := by decide

/-! ## Mínimos personales y familiares propios -/

/-- [Aragón 110-1 a 110-22] Aragón no sustituye los mínimos del art. 57 y 58 de la LIRPF: los parámetros
aragoneses llevan los importes estatales. -/
theorem minimosDeAragonSonLosEstatales :
    parametrosAragon.minimoContribuyente = importeGeneralArt57
      ∧ parametrosAragon.incrementoMayorDe65 = incrementoMayorDe65
      ∧ parametrosAragon.incrementoMayorDe75 = incrementoMayorDe75
      ∧ parametrosAragon.minimoPorDescendientesPorOrden = minimoPorDescendientesEstatal
      ∧ parametrosAragon.incrementoMenorDeTres = incrementoMenorDeTres := by decide

/-- [Asturias 2 bis] El mínimo del contribuyente asturiano es 6.105 €, con 1.265 € más si la edad supera
los 65 años y otros 1.540 € si supera los 75, y los mínimos por descendientes son 2.640 €, 2.970 €,
4.400 € y 4.950 €, con 3.080 € más por menor de tres años. -/
theorem minimosDeAsturias_art2bis :
    parametrosAsturias.minimoContribuyente = eurosConCentimos 6105 00
      ∧ parametrosAsturias.incrementoMayorDe65 = eurosConCentimos 1265 00
      ∧ parametrosAsturias.incrementoMayorDe75 = eurosConCentimos 1540 00
      ∧ parametrosAsturias.minimoPorDescendientesPorOrden =
          [eurosConCentimos 2640 00, eurosConCentimos 2970 00, eurosConCentimos 4400 00,
            eurosConCentimos 4950 00]
      ∧ parametrosAsturias.incrementoMenorDeTres = eurosConCentimos 3080 00 := by decide

/-- [Asturias 2 bis] Cada cuantía del mínimo asturiano es exactamente el 110 % de la estatal, que es
el incremento máximo que el art. 46.1.a) de la Ley 22/2009 permite a las comunidades sobre el importe
del mínimo personal y familiar. -/
theorem asturiasAplicaLosIncrementosMaximosDelDiezPorCiento :
    parametrosAsturias.minimoContribuyente = importeGeneralArt57 + importeGeneralArt57 / 10
      ∧ parametrosAsturias.incrementoMayorDe65 = incrementoMayorDe65 + incrementoMayorDe65 / 10
      ∧ parametrosAsturias.incrementoMayorDe75 = incrementoMayorDe75 + incrementoMayorDe75 / 10
      ∧ parametrosAsturias.incrementoMenorDeTres = incrementoMenorDeTres + incrementoMenorDeTres / 10
      ∧ parametrosAsturias.minimoPorDescendientesPorOrden =
          [importePorOrdenDescendiente 1 + importePorOrdenDescendiente 1 / 10,
            importePorOrdenDescendiente 2 + importePorOrdenDescendiente 2 / 10,
            importePorOrdenDescendiente 3 + importePorOrdenDescendiente 3 / 10,
            importePorOrdenDescendiente 4 + importePorOrdenDescendiente 4 / 10] := by decide

/-- [Cantabria 1] Cantabria no sustituye los mínimos estatales: el texto refundido regula la escala
(art. 1) y deducciones (art. 2), sin artículo de mínimos. -/
theorem minimosDeCantabriaSonLosEstatales :
    parametrosCantabria.minimoContribuyente = importeGeneralArt57
      ∧ parametrosCantabria.incrementoMayorDe65 = incrementoMayorDe65
      ∧ parametrosCantabria.incrementoMayorDe75 = incrementoMayorDe75
      ∧ parametrosCantabria.minimoPorDescendientesPorOrden = minimoPorDescendientesEstatal
      ∧ parametrosCantabria.incrementoMenorDeTres = incrementoMenorDeTres := by decide

/-- [Castilla y León 1 bis] El mínimo del contribuyente castellano-leonés es 5.550 €, con 1.150 € más si
la edad supera los 65 años y otros 1.400 € si supera los 75, y los mínimos por descendientes son 2.400 €,
2.700 €, 4.000 € y 4.500 €, con 2.800 € más por menor de tres años. -/
theorem minimosDeCastillaYLeon_art1bis :
    parametrosCastillaYLeon.minimoContribuyente = eurosConCentimos 5550 00
      ∧ parametrosCastillaYLeon.incrementoMayorDe65 = eurosConCentimos 1150 00
      ∧ parametrosCastillaYLeon.incrementoMayorDe75 = eurosConCentimos 1400 00
      ∧ parametrosCastillaYLeon.minimoPorDescendientesPorOrden =
          [eurosConCentimos 2400 00, eurosConCentimos 2700 00, eurosConCentimos 4000 00,
            eurosConCentimos 4500 00]
      ∧ parametrosCastillaYLeon.incrementoMenorDeTres = eurosConCentimos 2800 00 := by decide

/-- [Castilla y León 1 bis] Castilla y León regula sus propios mínimos, pero con las cuantías
estatales del art. 57 y 58 de la LIRPF: la comunidad los fija en su norma sin apartarse de ellos. -/
theorem castillaYLeonRegulaSusMinimosConLasCuantiasEstatales :
    parametrosCastillaYLeon.minimoContribuyente = importeGeneralArt57
      ∧ parametrosCastillaYLeon.incrementoMayorDe65 = incrementoMayorDe65
      ∧ parametrosCastillaYLeon.incrementoMayorDe75 = incrementoMayorDe75
      ∧ parametrosCastillaYLeon.minimoPorDescendientesPorOrden = minimoPorDescendientesEstatal
      ∧ parametrosCastillaYLeon.incrementoMenorDeTres = incrementoMenorDeTres := by decide

/-- [La Rioja 31] La Rioja no eleva el mínimo del contribuyente ni el de descendientes: su art. 31 bis
solo incrementa el mínimo por discapacidad de descendientes, que este módulo no parametriza. -/
theorem minimosDeLaRiojaSonLosEstatales :
    parametrosLaRioja.minimoContribuyente = importeGeneralArt57
      ∧ parametrosLaRioja.incrementoMayorDe65 = incrementoMayorDe65
      ∧ parametrosLaRioja.incrementoMayorDe75 = incrementoMayorDe75
      ∧ parametrosLaRioja.minimoPorDescendientesPorOrden = minimoPorDescendientesEstatal
      ∧ parametrosLaRioja.incrementoMenorDeTres = incrementoMenorDeTres := by decide

/-- De las cinco comunidades solo Asturias se aparta del importe estatal del mínimo del contribuyente;
Castilla y León lo regula en su norma con la misma cuantía y Aragón, Cantabria y La Rioja no lo
regulan. -/
theorem soloAsturiasSeApartaDelMinimoDelContribuyente :
    (lasCincoDelNorte.filter (fun p => p.minimoContribuyente ≠ importeGeneralArt57)).map
      (·.comunidad) = [ComunidadAutonoma.asturias] := by decide

/-- [Asturias 2 bis] El mínimo personal y familiar asturiano de un contribuyente con un descendiente es
8.745 €: los 6.105 € del mínimo del contribuyente más los 2.640 € del primer descendiente. -/
theorem minimoFamiliarDeUnDescendienteEnAsturias :
    parametrosAsturias.minimoPersonalYFamiliarAutonomico 1 0 = eurosConCentimos 8745 00 := by decide

/-- [Aragón 110-1] El mínimo personal y familiar aragonés de tres descendientes, dos de ellos menores
de tres años, es 5.550 € más 2.400 €, 2.700 € y 4.000 € de los tres primeros órdenes y 2.800 € por
cada menor de tres años: 20.250 €. -/
theorem minimoFamiliarDeTresDescendientesEnAragon :
    parametrosAragon.minimoPersonalYFamiliarAutonomico 3 2 = eurosConCentimos 20250 00 := by decide

/-- [Asturias 2 bis] El art. 2 bis.2 exige «una edad superior a 65 años» y «superior a 75», y
`minimoDelContribuyenteDeEdad` lo aplica literalmente: los incrementos entran a los 66 y a los 76 años
cumplidos —a los 65 y a los 75 no hay incremento— y se acumulan: 6.105 €, 7.370 € y 8.910 €.
Interpretación: el art. 57.2 de la LIRPF tiene el mismo enunciado y `LeyEspanola.IRPF.Minimos` lo lee,
con la AEAT, desde la edad cumplida (`Criterios.incrementoDesdeEdadCumplida`, por defecto `true`); esta
parametrización no usa ese criterio y sigue la literalidad del precepto autonómico.
Caso: un contribuyente asturiano que cumple 65 años en el período impositivo tiene aquí un mínimo del
contribuyente de 6.105 €, y 7.370 € si se aplicara a los importes asturianos la lectura de la AEAT.
Fuente: [Asturias 2 bis], art. 2 bis.2 (`BOE-A-2025-25707`), y el docstring de
`LeyEspanola.IRPF.Minimos.Criterios.incrementoDesdeEdadCumplida`, que documenta la lectura de la AEAT
con el Manual práctico de Renta 2025. -/
theorem minimoPorEdadEnAsturias :
    parametrosAsturias.minimoDelContribuyenteDeEdad 64 = eurosConCentimos 6105 00
      ∧ parametrosAsturias.minimoDelContribuyenteDeEdad 65 = eurosConCentimos 6105 00
      ∧ parametrosAsturias.minimoDelContribuyenteDeEdad 66 =
          eurosConCentimos 6105 00 + eurosConCentimos 1265 00
      ∧ parametrosAsturias.minimoDelContribuyenteDeEdad 70 =
          eurosConCentimos 6105 00 + eurosConCentimos 1265 00
      ∧ parametrosAsturias.minimoDelContribuyenteDeEdad 75 =
          eurosConCentimos 6105 00 + eurosConCentimos 1265 00
      ∧ parametrosAsturias.minimoDelContribuyenteDeEdad 76 =
          eurosConCentimos 6105 00 + eurosConCentimos 1265 00 + eurosConCentimos 1540 00
      ∧ parametrosAsturias.minimoDelContribuyenteDeEdad 80 =
          eurosConCentimos 6105 00 + eurosConCentimos 1265 00 + eurosConCentimos 1540 00 := by
  decide

/-! ## Cuota íntegra y comparación entre las cinco comunidades

Con `cuotaGeneralDeLaUnidadFamiliar` de `LeyEspanola.Territorial.IRPFAutonomico`, cada comunidad
aplica su escala minorada con su propio mínimo personal y familiar (art. 74.1.2.º LIRPF). -/

/-- [LIRPF 74.1.2.º] Con 30.000 € de base liquidable general y un descendiente, la cuota íntegra
general autonómica es 2.781,64 € en Aragón, 2.685,30 € en Asturias, 2.614,25 € en Cantabria,
2.707,00 € en Castilla y León y 2.514,30 € en La Rioja. -/
theorem cuotasDelNorteConUnDescendiente :
    cuotaGeneralDeLaUnidadFamiliar parametrosAragon (euros 30000) 1 0 = eurosConCentimos 2781 64
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosAsturias (euros 30000) 1 0 =
          eurosConCentimos 2685 30
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCantabria (euros 30000) 1 0 =
          eurosConCentimos 2614 25
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCastillaYLeon (euros 30000) 1 0 =
          eurosConCentimos 2707 00
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosLaRioja (euros 30000) 1 0 =
          eurosConCentimos 2514 30 := by decide

/-- [LIRPF 74.1.2.º] Con 30.000 € de base general y dos descendientes, uno de ellos menor de tres
años, las cuotas bajan a 2.249,70 € en Aragón, 2.070,45 € en Asturias, 2.135,50 € en Cantabria,
2.182,00 € en Castilla y León y 2.048,30 € en La Rioja. -/
theorem cuotasDelNorteConDosDescendientes :
    cuotaGeneralDeLaUnidadFamiliar parametrosAragon (euros 30000) 2 1 = eurosConCentimos 2249 70
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosAsturias (euros 30000) 2 1 =
          eurosConCentimos 2070 45
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCantabria (euros 30000) 2 1 =
          eurosConCentimos 2135 50
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCastillaYLeon (euros 30000) 2 1 =
          eurosConCentimos 2182 00
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosLaRioja (euros 30000) 2 1 =
          eurosConCentimos 2048 30 := by decide

/-- [LIRPF 74.1.2.º] Con 12.000 € de base general y un descendiente, Asturias es la comunidad más
barata de las cinco: su mínimo de 8.745 € absorbe buena parte de la base y la cuota queda en 292,95 €. -/
theorem asturiasEsLaMasBarataDelNorteConDoceMil :
    comunidadConLaCuotaMenor lasCincoDelNorte (euros 12000) 1 0 =
      some (ComunidadAutonoma.asturias, eurosConCentimos 292 95) := by decide

/-- [LIRPF 74.1.2.º] Con 30.000 € de base general y un descendiente, La Rioja es la comunidad más
barata de las cinco, con 2.514,30 €. -/
theorem laRiojaEsLaMasBarataDelNorteConTreintaMil :
    comunidadConLaCuotaMenor lasCincoDelNorte (euros 30000) 1 0 =
      some (ComunidadAutonoma.laRioja, eurosConCentimos 2514 30) := by decide

/-- [LIRPF 74.1.2.º] Con 60.000 € de base general y un descendiente, La Rioja sigue siendo la más
barata de las cinco, con 7.805,90 €. -/
theorem laRiojaEsLaMasBarataDelNorteConSesentaMil :
    comunidadConLaCuotaMenor lasCincoDelNorte (euros 60000) 1 0 =
      some (ComunidadAutonoma.laRioja, eurosConCentimos 7805 90) := by decide

/-- [LIRPF 74.1.2.º] Con 150.000 € de base general y un descendiente la comunidad más barata cambia:
Castilla y León, con 27.570,78 €, adelanta a La Rioja, cuyo 27 % desde 120.000 € la lleva a
30.605,90 €. -/
theorem castillaYLeonEsLaMasBarataDelNorteConCientoCincuentaMil :
    comunidadConLaCuotaMenor lasCincoDelNorte (euros 150000) 1 0 =
        some (ComunidadAutonoma.castillaYLeon, eurosConCentimos 27570 78)
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosLaRioja (euros 150000) 1 0 =
          eurosConCentimos 30605 90 := by decide

/-- [LIRPF 74.1.2.º] La comunidad más barata de las cinco depende del nivel de base: Asturias lo es con
12.000 €, La Rioja con 30.000 € y Castilla y León con 150.000 €. -/
theorem laMasBarataDelNorteCambiaConLaBase :
    (comunidadConLaCuotaMenor lasCincoDelNorte (euros 12000) 1 0).map (·.1) =
        some ComunidadAutonoma.asturias
      ∧ (comunidadConLaCuotaMenor lasCincoDelNorte (euros 30000) 1 0).map (·.1) =
          some ComunidadAutonoma.laRioja
      ∧ (comunidadConLaCuotaMenor lasCincoDelNorte (euros 150000) 1 0).map (·.1) =
          some ComunidadAutonoma.castillaYLeon := by decide

/-- [LIRPF 74.1.2.º], [La Rioja 31], [Aragón 110-1] Con 30.000 € de base general y un descendiente,
La Rioja tributa menos que Aragón: 2.514,30 € frente a 2.781,64 €. -/
theorem laRiojaTributaMenosQueAragon :
    LaCuotaEsMenorQue parametrosLaRioja parametrosAragon (euros 30000) 1 0 := by decide

/-- [LIRPF 74.1.2.º], [Castilla y León 1], [Asturias 2] Con 30.000 € Asturias tributa menos que
Castilla y León (2.685,30 € frente a 2.707,00 €) y con 150.000 € ocurre lo contrario (30.090,57 €
frente a 27.570,78 €): el cruce lo produce la escala castellano-leonesa, que se aplana en el 21,50 %. -/
theorem elOrdenEntreAsturiasYCastillaYLeonSeInvierte :
    LaCuotaEsMenorQue parametrosAsturias parametrosCastillaYLeon (euros 30000) 1 0
      ∧ LaCuotaEsMenorQue parametrosCastillaYLeon parametrosAsturias (euros 150000) 1 0
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosAsturias (euros 150000) 1 0 =
          eurosConCentimos 30090 57 := by decide

/-- [Asturias 2 bis] La reforma asturiana de 2025 rebaja la cuota de un contribuyente con 30.000 € de
base general y un descendiente, con la misma escala nueva: 2.685,30 € con los mínimos propios frente a
2.756,85 € con los estatales. -/
theorem laReformaAsturianaDe2025BajaLaCuota :
    cuotaGeneralDeLaUnidadFamiliar parametrosAsturias (euros 30000) 1 0
      < cuotaGeneralDeLaUnidadFamiliar parametrosAsturiasConLosMinimosEstatales (euros 30000) 1 0 := by
  decide

/-- [Asturias 2 bis] La rebaja asturiana con 30.000 € de base general y un descendiente es de 71,55 €:
la diferencia entre la cuota con los mínimos estatales y con los propios. -/
theorem laRebajaAsturianaConUnDescendienteEsDeSetentaYUnEuros :
    cuotaGeneralDeLaUnidadFamiliar parametrosAsturiasConLosMinimosEstatales (euros 30000) 1 0 -
        cuotaGeneralDeLaUnidadFamiliar parametrosAsturias (euros 30000) 1 0 =
      eurosConCentimos 71 55 := by decide

/-- [LIRPF 56.2], [LIRPF 74.1.2.º], [Asturias 2 bis] Cuando la base liquidable general no llega al
mínimo personal y familiar, la cuota íntegra autonómica es cero: en Asturias, con una base de 8.000 €
y un descendiente, el mínimo de 8.745 € la absorbe por completo. -/
theorem asturiasNoDevengaCuotaSiLaBaseNoLlegaAlMinimo :
    cuotaGeneralDeLaUnidadFamiliar parametrosAsturias (euros 8000) 1 0 = 0 := by decide

/-- [LIRPF 74.1.2.º] Predicado decidible: la comunidad es la que menos tributa de las cinco del norte
para una base liquidable general y una unidad familiar. -/
def EsLaMasBarataDelNorte (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) : Prop :=
  comunidadConLaCuotaMenor lasCincoDelNorte blg descendientes menoresDeTres =
    some (p.comunidad, cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres)

instance (p : ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat) :
    Decidable (EsLaMasBarataDelNorte p blg descendientes menoresDeTres) := by
  unfold EsLaMasBarataDelNorte
  infer_instance

/-- [LIRPF 74.1.2.º] Si el comparador señala a una comunidad como la más barata de las cinco, ninguna
otra de las cinco tiene una cuota íntegra general autonómica menor, cada una con su propio mínimo
personal y familiar. -/
theorem laMasBarataDelNorteNoTributaMasQueNinguna (blg : Centimos)
    (descendientes menoresDeTres : Nat) (p : ParametrosIRPFAutonomico)
    (h : EsLaMasBarataDelNorte p blg descendientes menoresDeTres) :
    ∀ q ∈ lasCincoDelNorte,
      cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres ≤
        cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres := by
  unfold EsLaMasBarataDelNorte at h
  intro q hq
  exact comunidadConLaCuotaMenor_esLaDeMenorCuota lasCincoDelNorte blg descendientes menoresDeTres
    p.comunidad (cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres) h q hq

/-- [LIRPF 74.1.2.º] Con 30.000 € de base general y un descendiente, La Rioja es la más barata de las
cinco y su cuota no supera la de ninguna otra. -/
theorem laRiojaEsLaMasBarataYNoTributaMasQueNinguna :
    EsLaMasBarataDelNorte parametrosLaRioja (euros 30000) 1 0
      ∧ ∀ q ∈ lasCincoDelNorte,
          cuotaGeneralDeLaUnidadFamiliar parametrosLaRioja (euros 30000) 1 0 ≤
            cuotaGeneralDeLaUnidadFamiliar q (euros 30000) 1 0 := by
  refine ⟨?_, ?_⟩
  · decide
  · intro q hq
    exact laMasBarataDelNorteNoTributaMasQueNinguna (euros 30000) 1 0 parametrosLaRioja
      (by decide) q hq

/-- [LIRPF 74.1.2.º], [Madrid 1], [Madrid 2 bis] Con 30.000 € de base general y un descendiente, la
Comunidad de Madrid —ya parametrizada en `LeyEspanola.Territorial.IRPFAutonomico`— tributa menos que
cualquiera de las cinco del norte. -/
theorem madridTributaMenosQueLasCincoDelNorte :
    lasCincoDelNorte.all
      (fun p => cuotaGeneralDeLaUnidadFamiliar parametrosMadrid (euros 30000) 1 0 <
        cuotaGeneralDeLaUnidadFamiliar p (euros 30000) 1 0) = true := by decide

/-- Las cinco comunidades del norte son de régimen común: su IRPF es un tributo cedido con escala
autonómica, no un impuesto propio foral. -/
theorem lasCincoDelNorteSonDeRegimenComun :
    lasCincoDelNorte.all (fun p => p.comunidad.esRegimenComun) = true := by decide

example : escalaAutonomicaAragon.length = 9 := by decide
example : escalaAutonomicaAsturias.length = 8 := by decide
example : escalaAutonomicaCantabria.length = 6 := by decide
example : escalaAutonomicaCastillaYLeon.length = 5 := by decide
example : escalaAutonomicaLaRioja.length = 8 := by decide
example : (escalaAutonomicaCantabria.map (·.hasta)).getLast? = some (euros 90000) := by decide
example : (escalaAutonomicaLaRioja.map (·.tipoPB)).head? = some 800 := by decide
example : (escalaAutonomicaCastillaYLeon.map (·.hasta)).getLast? = some 5340720 := by decide
example : parametrosAragon.ejercicio = 2025 := by decide
example : parametrosAsturias.comunidad = ComunidadAutonoma.asturias := by decide
example : parametrosCantabria.comunidad = ComunidadAutonoma.cantabria := by decide
example : parametrosCastillaYLeon.comunidad = ComunidadAutonoma.castillaYLeon := by decide
example : parametrosLaRioja.comunidad = ComunidadAutonoma.laRioja := by decide
example : entradaEnVigorLeyAsturiana3_2025 = ⟨2025, 12, 3⟩ := by decide
example : (lasCincoDelNorte.map (·.ejercicio)).all (· = 2025) = true := by decide
example : parametrosLaRioja.minimoPersonalYFamiliarAutonomico 0 0 = euros 5550 := by decide
example : parametrosAsturias.minimoContribuyente = eurosConCentimos 6105 00 := by decide
example : parametrosAsturias.minimoPorDescendientesAutonomico 2 1 =
    eurosConCentimos 2640 00 + eurosConCentimos 2970 00 + eurosConCentimos 3080 00 := by decide
example : aplicarEscala escalaAutonomicaCantabria (euros 21000) = eurosConCentimos 1985 00 := by decide
example : aplicarEscala escalaAutonomicaLaRioja (euros 120000) = eurosConCentimos 23141 90 := by decide
example : aplicarEscala escalaAutonomicaAragon (euros 130000) = eurosConCentimos 25993 29 := by decide
example : TablaCoherenteConRedondeo parametrosAragon := by decide
example : TablaCoherenteConRedondeo parametrosAsturias := by decide
example : TablaExacta parametrosCantabria := by decide
example : TablaExacta parametrosLaRioja := by decide
example : ¬ TablaExacta parametrosAsturias := by decide
example : desviacionMaximaDeLaTabla parametrosCastillaYLeon = 0 := by decide
example : comparaCuotaGeneral parametrosLaRioja parametrosAragon (euros 30000) 1 0 =
    ComparacionCuota.primeraMenor := by decide
example : comparaCuotaGeneral parametrosAragon parametrosLaRioja (euros 30000) 1 0 =
    ComparacionCuota.segundaMenor := by decide
example : ¬ LaCuotaEsMenorQue parametrosAragon parametrosLaRioja (euros 30000) 1 0 := by decide
example : comunidadConLaCuotaMenor lasCincoDelNorte (euros 60000) 1 0 =
    some (ComunidadAutonoma.laRioja, eurosConCentimos 7805 90) := by decide
example : cuotaGeneralDeLaUnidadFamiliar parametrosCantabria (euros 30000) 1 0 =
    eurosConCentimos 2614 25 := by decide
example : EsLaMasBarataDelNorte parametrosCastillaYLeon (euros 150000) 1 0 := by decide
example : ¬ EsLaMasBarataDelNorte parametrosCastillaYLeon (euros 30000) 1 0 := by decide

end LeyEspanola.Territorial.IRPFAutonomicoNorte
