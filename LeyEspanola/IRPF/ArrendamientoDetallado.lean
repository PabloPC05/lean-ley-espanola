import LeyEspanola.IRPF.CapitalInmobiliario
import LeyEspanola.IRPF.ReglamentoIRPF

/-!
# Arrendamiento de inmuebles: amortización, gastos, límite del número 1.º, reducción por vivienda y
días vacíos

Formaliza el cálculo del rendimiento neto del capital inmobiliario de un inmueble en un caso real
completo, con el detalle de los arts. 13 y 14 del RD 439/2007 y de los arts. 22.2, 23.1, 23.2 y 85 de
la Ley 35/2006, sobre el texto consolidado de `fuentes/es/BOE-A-2007-6820.md` y
`fuentes/es/BOE-A-2006-20764.md`.

Se formaliza:
* los días del período impositivo según que el año sea bisiesto (`esBisiesto`, `diasDelPeriodo`) y el
  prorrateo por días sobre 365 o 366, que es el que el art. 85.1 impone para el valor catastral
  ([LIRPF 85.1]);
* la amortización del inmueble: el porcentaje que el contribuyente aplica, que no puede pasar del 3
  por ciento, sobre el mayor entre el coste de adquisición satisfecho y el valor catastral, excluido
  el suelo de cada una de las dos magnitudes, con el suelo del coste conocido o prorrateado entre los
  valores catastrales del suelo y de la construcción, y sin rebasar lo que queda por amortizar
  ([LIRPF 23.1.b], [RIRPF 14.2.a]), con su prorrateo por los días arrendados;
* la amortización del mobiliario y enseres cedidos con el inmueble: el coeficiente del 10 por ciento
  del grupo 2.º de la tabla de amortización simplificada, que es su máximo, y el reparto del coste
  entre los años de vida útil elegidos ([RIRPF 14.2.b], [RIRPF 30.1.ª]);
* los gastos deducibles del art. 23.1 y de las letras b) a g) del art. 13 del Reglamento —IBI y
  demás tributos, comunidad y suministros, seguros, formalización y defensa jurídica, servicios
  personales de terceros y saldos de dudoso cobro—, con su prorrateo por los días arrendados
  ([LIRPF 23.1.a.2.º], [LIRPF 23.1.a.3.º], [LIRPF 23.1.a.4.º], [RIRPF 13.b)], [RIRPF 13.c)],
  [RIRPF 13.d)], [RIRPF 13.e)], [RIRPF 13.f)], [RIRPF 13.g)]);
* el límite conjunto de intereses, financiación, reparación y conservación del número 1.º del
  apartado 1.a) ([LIRPF 23.1.a.1.º]): lo deducible en el ejercicio, el exceso que pasa a los cuatro
  ejercicios siguientes, lo que caduca al cerrar el cuarto y la cadena de ejercicios que los
  arrastra;
* la combinación, en el mismo período impositivo, del rendimiento del capital inmobiliario de los
  días arrendados y de la renta imputada de los días en que el inmueble queda a disposición del
  titular: el tipo único del 1,1 o 2 por ciento hasta 2026, con la DA 55.ª, y la escala del texto
  consolidado desde 2027 ([LIRPF 85.1], [LIRPF DA55]);
* la reducción del rendimiento neto positivo cuando el inmueble se arrienda como vivienda ([LIRPF
  23.2]): las letras a) a d), la prórroga tácita del art. 10 de la Ley 29/1994, la regla de la
  reducción de mayor cuantía y las redacciones a las que remite la DT 38.ª se reutilizan de
  `LeyEspanola.IRPF.CapitalInmobiliario`, que las formaliza.

Se reutilizan, sin duplicarlas, la amortización del art. 14.2.a) de `LeyEspanola.IRPF.ReglamentoIRPF`
(`InmuebleCedido`), los excesos pendientes del art. 23.1.a.1.º de
`LeyEspanola.IRPF.CapitalInmobiliario` (`ExcesosPendientes`, `deducibleDelPrimerNumero`,
`excesosQuePasan`, `excesoQueCaduca`), las piezas de la imputación del art. 85.1 del mismo módulo
(`tipoUnicoDeImputacion`, `imputacionPorEscala`, `redaccionArt85`, `rentaImputadaConjunta`) y las de
la reducción del art. 23.2 (`ArrendamientoDeVivienda`, `reduccionPorArrendamientoDeVivienda`, con las
redacciones de la DT 38.ª).

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera
  truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: los 3.600 euros de intereses y reparación del caso completo, prorrateados a 300 días de 366,
  dan 295.081 céntimos (2.950,81 euros) y no 295.082 (2.950,82 euros).
  Fuente: `LeyEspanola/IRPF/Tipos.lean`, que documenta la convención con el art. 11 de la Ley
  46/1998, de 17 de diciembre, sobre introducción del euro (redondeo al céntimo más próximo).
* El año del período impositivo se recibe como dato y los días de posesión se fijan en el campo
  `diasDePosesionEnElPeriodo`, que por defecto son todos los del período. Los días en que el inmueble
  no pertenece al contribuyente no generan rendimiento del capital ni renta imputada.
  Caso: un piso comprado el 1 de julio de 2025 y alquilado desde el 1 de agosto tiene 184 días de
  posesión, 153 arrendados y 31 vacíos: imputa 31 días (152,87 euros) y no los 212 que saldrían de
  descontar los días arrendados de los 365 del período (1.045,47 euros).
  Fuente: art. 85.1 LIRPF, que prorratea «el valor catastral correspondiente a cada inmueble ... de
  forma proporcional al número de días que corresponda en cada período impositivo».
* La cuota anual de amortización del inmueble se prorratea por los días arrendados, en lugar de
  aplicar el porcentaje a la base ya prorrateada. Las dos lecturas dan el mismo importe salvo el
  céntimo de truncamiento.
  Caso: una base de 147.000 euros alquilada 300 días de 2024 da 361.475 céntimos por las dos vías
  (4.410 euros al 3 por ciento del techo, prorrateados a 300/366, y 3 por ciento de 120.491,80 euros).
  Fuente: art. 14.2.a) del RD 439/2007, que fija el 3 por ciento «en cada año», y art. 23.1.b)
  LIRPF.
* El tipo de imputación se despacha por la redacción del art. 85.1 que corresponde al año: el tipo
  único del 1,1 o 2 por ciento, con la DA 55.ª, hasta 2026 y la escala por tramos desde 2027. La base
  sustitutiva del párrafo tercero —el 50 por ciento del mayor entre el valor comprobado y el de
  adquisición, para inmuebles sin valor catastral— se formaliza en
  `LeyEspanola.IRPF.CapitalInmobiliario` y no se duplica aquí.
  Caso: un inmueble de 90.000 euros de valor catastral con 66 días vacíos de 2024 imputa 32.459
  céntimos al 2 por ciento, y los mismos 90.000 euros al 1,1 por ciento dan 17.852; en 2027, con la
  escala, el año entero imputa 99.000 céntimos y no los 180.000 del tipo único.
  Fuente: art. 85.1 LIRPF en la redacción del art. 1.57 de la Ley 26/2014, de 27 de noviembre, que
  rige hasta el 31 de diciembre de 2026 —así lo dicen las notas de modificación del texto consolidado
  de `fuentes/es/BOE-A-2006-20764.md`, que citan esa reforma y anuncian la nueva redacción con efectos
  desde el 1 de enero de 2027— y la DA 55.ª; `LeyEspanola.IRPF.CapitalInmobiliario.tipoUnicoDeImputacion`
  e `imputacionPorEscala` formalizan las dos redacciones.
* La escala del art. 85.1 se aplica aquí al valor catastral de un solo inmueble, que es lo que el caso
  declara. El texto consolidado la aplica «a la suma de los valores catastrales de los inmuebles a los
  que se refiere este apartado», de modo que con varios inmuebles imputables la escala se aplica una
  sola vez sobre la suma y no inmueble a inmueble: la pieza conjunta es
  `CapitalInmobiliario.rentaImputadaConjunta`.
  Caso: dos pisos de 60.000 euros de valor catastral imputan en 2027 1.400 euros con la escala
  agregada (1.100 euros del primer tramo y el 1,5 por ciento de los 20.000 restantes) y 1.320 con la
  escala aplicada a cada uno por separado (660 cada uno): la lectura del módulo solo coincide con el
  texto cuando el contribuyente no tiene otros inmuebles imputables.
  Fuente: art. 85.1 LIRPF, párrafo primero, en la redacción con efectos desde el 1 de enero de 2027
  (art. 6.3.2 del Real Decreto-ley 29/2026, de 6 de octubre, BOE-A-2026-20823).
* La reducción del art. 23.2 se aplica al rendimiento neto positivo del art. 23.1 y deja fuera la
  renta imputada del art. 85, que no es rendimiento del capital inmobiliario. La parte del rendimiento
  regularizada en un procedimiento de verificación, comprobación limitada o inspección se recibe como
  cero, porque el caso describe una autoliquidación sin regularizar.
  Caso: un neto de 1.139,37 euros con la reducción general del 50 por ciento deja 569,69 euros, y los
  324,59 de renta imputada se suman íntegros: el inmueble renta 894,28 euros y no los 731,98 que
  saldrían de reducir también la imputación.
  Fuente: art. 23.2 LIRPF («el rendimiento neto positivo calculado con arreglo a lo dispuesto en el
  apartado anterior»), párrafos noveno y décimo, y `CapitalInmobiliario.reduccionPorArrendamientoDeVivienda`,
  que recibe la parte regularizada como parámetro.
* El caso supone un arrendatario que no es el cónyuge ni un pariente, incluidos los afines, hasta el
  tercer grado, de modo que no se aplica el mínimo del art. 24. La regla se formaliza en
  `CapitalInmobiliario.rendimientoNetoConParentescoSaldo` y no se duplica aquí.
  Caso: un piso de 90.000 euros de valor catastral y sin revisión catastral, alquilado al hermano,
  da 700 euros de rendimiento neto en el art. 23.1, pero el porcentaje medio efectivo del art. 24 —el
  2 por ciento, que es la renta imputada del art. 85 sobre esos 90.000 euros— lo eleva a 1.800 euros.
  Fuente: art. 24 LIRPF.
* Los días arrendados no pueden exceder de los días de posesión del período: `diasVacios` es la resta
  truncada en cero de los dos, de modo que un caso con más días arrendados que de posesión deja la
  imputación en cero en lugar de fallar. Los teoremas `losDiasArrendadosYLosVaciosCubrenLosDiasDePosesion`
  y `losDiasArrendadosDeMasNoDejanRentaImputada` fijan la lectura.
  Caso: 400 días arrendados de un período de 365 dejan 0 días vacíos y ninguna renta imputada, en vez
  de los 45 días que faltan para cubrir el período.
  Fuente: art. 85.1 LIRPF, que prorratea el valor catastral «de forma proporcional al número de días
  que corresponda en cada período impositivo», y art. 23.1.a.1.º LIRPF, que limita los gastos a los
  del bien en el período.

Interpretaciones:
* El art. 23.1.a) deduce «todos los gastos necesarios para la obtención de los rendimientos» y el
  art. 13 del Reglamento los enumera sin prorratearlos, pero la Administración solo admite la parte
  de cada gasto que corresponde a los días en que el inmueble estuvo arrendado: el gasto del tiempo
  en que el inmueble está a disposición del titular no es necesario para obtener el rendimiento. La
  lectura se extiende a las amortizaciones, que el art. 14.1 del Reglamento llama también gasto
  deducible. Se modela con el criterio `prorratearLosGastosPorLosDiasArrendados`, que por defecto
  prorratea por los días arrendados; con `false` se prorratea por los días de posesión, que es el
  máximo que admite cualquier lectura: el gasto de los días en que el inmueble no era del
  contribuyente no es gasto suyo.
  Caso: un IBI de 600 euros y una amortización de 4.410 euros de un piso alquilado 182 días de 2025
  se deducen por 299,17 y 2.198,95 euros con el criterio adoptado, y por 600 y 4.410 con el
  contrario.
  Fuente: arts. 23.1.a) y 23.1.b) LIRPF, arts. 13.a) a h) y 14.1 del RD 439/2007, y Manual práctico
  de Renta 2025 de la AEAT, capítulo «Rendimientos del capital inmobiliario», que prorratea los
  gastos y la amortización por los días de arrendamiento cuando el inmueble ha estado a disposición
  del titular parte del año.
* El art. 85.1 excluye de la imputación los inmuebles «generadores de rendimientos del capital». Se
  interpreta que esa exclusión opera día a día: los días arrendados generan rendimiento del capital
  inmobiliario y los restantes dejan el inmueble a disposición del titular y se imputan por el art.
  85, sin que la imputación alcance a los días arrendados ni se compute dos veces.
  Caso: un piso alquilado 300 días de 2024 y vacío los 66 restantes suma 113.937 céntimos de
  rendimiento neto y 32.459 de renta imputada; imputar el año entero daría 180.000 céntimos en lugar
  de 32.459, y no imputar los días vacíos perdería esos 32.459.
  Fuente: art. 85.1 LIRPF, párrafo segundo («de forma proporcional al número de días que corresponda
  en cada período impositivo»), y Manual práctico de Renta 2025 de la AEAT, mismo capítulo.
* El art. 14.2.a) habla del «coste de adquisición satisfecho» sin decir si comprende los gastos e
  impuestos de la adquisición. Se interpreta que sí los comprende, como el valor de adquisición del
  art. 35.1 de la Ley, porque el coste satisfecho por el contribuyente es el desembolso total.
  Caso: dos pisos de 200.000 euros de precio, uno adquirido con 16.000 euros de ITP y notaría: la
  base de amortización del primero es 200.000 euros (6.000 de amortización anual) y la del segundo
  216.000 (6.480).
  Fuente: art. 14.2.a) del RD 439/2007, art. 35.1 LIRPF («el importe real por el que dicha
  adquisición se hubiera efectuado» más «los gastos y tributos ... satisfechos por el adquirente») y
  Manual práctico de Renta 2025 de la AEAT.
* El 3 por ciento del art. 23.1.b) y del art. 14.2.a) es el techo de la presunción de efectividad, no
  la cuota única: el precepto presume cumplido el requisito «si no excede» de ese resultado, de modo
  que el contribuyente puede amortizar menos y la cuota es un dato del inmueble, acotado por arriba en
  el 3 por ciento. El texto no fija porcentaje mínimo.
  Caso: los 147.000 euros de base del caso al 1 por ciento dan 1.470 euros de amortización anual, no
  los 4.410 del techo; y un inmueble declarado al 10 por ciento se queda en esos 4.410.
  Fuente: art. 23.1.b) LIRPF («se entiende que la amortización cumple el requisito de efectividad si
  no excede del resultado de aplicar el 3 por ciento») y art. 14.2.a) del RD 439/2007 («se considerará
  que las amortizaciones cumplen el requisito de efectividad ... cuando, en cada año, no excedan del
  resultado de aplicar el 3 por ciento»).
* La amortización acumulada no puede rebasar el valor que se amortiza: el art. 23.1.b) solo admite las
  cantidades que «respondan a su depreciación efectiva», y un bien ya amortizado por entero no se
  deprecia más. El texto no enuncia el tope; se toma como límite la base de la amortización, que es la
  magnitud que se está recuperando.
  Caso: con 147.000 euros de base y 146.000 ya amortizados, la cuota del ejercicio es 1.000 euros y no
  los 4.410 de la anualidad; con la base entera amortizada es cero.
  Fuente: art. 23.1.b) LIRPF («siempre que respondan a su depreciación efectiva») y art. 14.1 del RD
  439/2007.
* El art. 14.2.b) presume la efectividad de la amortización del mobiliario «cuando, en cada año, no
  exceda del resultado de aplicar a los costes de adquisición satisfechos los coeficientes de
  amortización»; no menciona el período máximo de la tabla. Repartir el coste en más años que ese
  período no anula la cuota: solo la reduce, y sigue sin exceder del coeficiente.
  Caso: un mobiliario de 3.000 euros con coeficiente del 10 por ciento repartido en 21 años se
  amortiza a 142,85 euros anuales (el 4,76 por ciento, por debajo del 10) y no a cero.
  Fuente: art. 14.2.b) y art. 14.1 del RD 439/2007.

No formalizado:
- [RIRPF 14.2.b] no formalizado en parte: el coeficiente de amortización del mobiliario lo fija la
  tabla de amortizaciones simplificada del art. 30.1.ª, aprobada por la Orden de 27 de marzo de 1998
  (BOE-A-1998-7200), cuyo grupo 2.º —«Instalaciones, mobiliario, enseres y resto del inmovilizado
  material»— da un coeficiente lineal máximo del 10 por ciento; se recibe como constante con nombre
  (`porcentajeDelMobiliario`), sin reproducir la tabla.
- [RIRPF 30.1.ª] no formalizado en parte: la tabla de amortización simplificada de la Orden de 27 de
  marzo de 1998 (BOE-A-1998-7200) se recibe como dato, sin reproducirla, como ya hace
  `LeyEspanola.IRPF.ReglamentoIRPF`; el período máximo que la tabla fija para el grupo 2.º (20 años) se
  declara en `vidaUtilMaximaDelMobiliario` como referencia del grupo, sin condicionar la cuota.
- [LIRPF 24] no formalizado: el rendimiento neto mínimo del arrendamiento al cónyuge o a un pariente,
  incluidos los afines, hasta el tercer grado se formaliza en
  `LeyEspanola.IRPF.CapitalInmobiliario.rendimientoNetoConParentescoSaldo`; el caso de este módulo
  supone un arrendatario ajeno a ese parentesco.
- [LIRPF 23.1.a.3.º] y [RIRPF 13.e)] no formalizado en parte: el concurso del deudor y el plazo de
  seis meses desde la primera gestión de cobro se reciben como el dato booleano
  `elSaldoEstaJustificado`, porque su comprobación es del procedimiento y no del precepto; el saldo
  cobrado después de su deducción, que el precepto computa como ingreso del ejercicio del cobro, no
  se modela.
- [RIRPF 13.a)] no formalizado en parte: la exclusión de «las cantidades destinadas a ampliación o
  mejora» se recibe aplicada, de modo que `reparacionYConservacion` llega ya sin esas cantidades.
- [LIRPF 85.1] no formalizado en parte: las condiciones del párrafo primero —inmueble urbano o
  rústico con construcciones no indispensables, no afecto a actividad económica, no generador de
  rendimientos del capital, distinto de la vivienda habitual y del suelo no edificado, y no en
  construcción ni inutilizable por razones urbanísticas— se formalizan en
  `LeyEspanola.IRPF.CapitalInmobiliario.esImputable`, y el módulo calcula la renta imputada de los
  días vacíos suponiendo que concurren; la base sustitutiva del párrafo tercero se formaliza en
  `CapitalInmobiliario.baseDeLaImputacion`.
- [LIRPF DA55] no formalizado en parte: qué municipios tienen valores catastrales revisados y en qué
  fecha entraron en vigor los valores lo certifica la normativa catastral; el caso recibe el año de
  la revisión, y la regla de los períodos 2023 a 2026 la aplica
  `CapitalInmobiliario.tipoUnicoDeImputacion`.
-/

namespace LeyEspanola.IRPF.ArrendamientoDetallado

open LeyEspanola.IRPF

open LeyEspanola.IRPF.CapitalInmobiliario (ExcesosPendientes aplicarPB_mono deducibleDelPrimerNumero
  deducibleNoExcedeLosIntegros excesoQueCaduca excesoQuePasa excesosQuePasan minCentimos_le_derecha
  minCentimos_le_izquierda sumaImportes tipoUnicoDeImputacion)

/-! ## Días del período impositivo y prorrateo

[LIRPF 85.1] Prorratea el valor catastral por los días que correspondan en cada período impositivo.
El período tiene 365 días, salvo el año bisiesto, que tiene 366. -/

/-- Año bisiesto según la regla del calendario gregoriano: los múltiplos de cuatro lo son, salvo los
múltiplos de cien que no lo son de cuatrocientos. -/
def esBisiesto (anio : Nat) : Bool :=
  anio % 4 == 0 && (anio % 100 != 0 || anio % 400 == 0)

/-- Días del período impositivo: 366 en año bisiesto y 365 en los demás. -/
def diasDelPeriodo (anio : Nat) : Nat :=
  if esBisiesto anio then 366 else 365

/-- 2024 es bisiesto. -/
example : esBisiesto 2024 = true := by decide

/-- 2023 no lo es. -/
example : esBisiesto 2023 = false := by decide

/-- El año 2000 es bisiesto porque es múltiplo de 400. -/
example : esBisiesto 2000 = true := by decide

/-- El año 2100 no es bisiesto porque, siendo múltiplo de 100, no lo es de 400. -/
example : esBisiesto 2100 = false := by decide

/-- El período de 2024 tiene 366 días. -/
example : diasDelPeriodo 2024 = 366 := by decide

/-- El de 2023 tiene 365. -/
example : diasDelPeriodo 2023 = 365 := by decide

/-- El de 2100 tiene 365, pese a ser múltiplo de cuatro. -/
example : diasDelPeriodo 2100 = 365 := by decide

/-- El período impositivo siempre tiene días. -/
theorem diasDelPeriodo_positivo (anio : Nat) : 0 < diasDelPeriodo anio := by
  unfold diasDelPeriodo
  split <;> decide

/-- Prorrateo de un importe por los días que corresponden en el período impositivo: es el que el
art. 85.1 impone para el valor catastral ([LIRPF 85.1]) y el que este módulo aplica a los gastos
([LIRPF 23.1.a)]) y a las amortizaciones ([RIRPF 14.2.a)]) según la interpretación del docstring del
módulo. -/
def prorratearPorLosDias (importe dias anio : Nat) : Centimos :=
  importe * dias / diasDelPeriodo anio

/-- [LIRPF 23.1.a.2.º] [RIRPF 13.b)] Un IBI de 300 euros de un piso alquilado 182 días de 2025 se prorratea a 149,58
euros. -/
example : prorratearPorLosDias (euros 300) 182 2025 = 14958 := by decide

/-- [LIRPF 23.1.a.2.º] El mismo IBI en 2024, con 366 días, baja a 149,18 euros: el año bisiesto cambia el
prorrateo. -/
example : prorratearPorLosDias (euros 300) 182 2024 = 14918 := by decide

/-- [LIRPF 23.1.a.2.º] Cero días de arrendamiento no reparten importe alguno. -/
example : prorratearPorLosDias (euros 300) 0 2024 = 0 := by decide

/-- El prorrateo de todo el período devuelve el importe entero. -/
example : prorratearPorLosDias (euros 300) 366 2024 = euros 300 := by decide

/-- El prorrateo nunca supera el importe prorrateado cuando los días no exceden del
período. -/
theorem prorratearPorLosDias_noSuperaElImporte (importe dias anio : Nat)
    (h : dias ≤ diasDelPeriodo anio) : prorratearPorLosDias importe dias anio ≤ importe := by
  unfold prorratearPorLosDias
  apply Nat.div_le_of_le_mul
  calc importe * dias ≤ importe * diasDelPeriodo anio := Nat.mul_le_mul_left _ h
    _ = diasDelPeriodo anio * importe := Nat.mul_comm _ _

/-- Prorratear el período completo no minora el importe. -/
theorem prorratearPorElPeriodoCompleto (importe anio : Nat) :
    prorratearPorLosDias importe (diasDelPeriodo anio) anio = importe := by
  unfold prorratearPorLosDias
  exact Nat.mul_div_left importe (diasDelPeriodo_positivo anio)

/-- Sin días no hay importe prorrateado. -/
theorem prorratearPorLosDiasCero (importe anio : Nat) :
    prorratearPorLosDias importe 0 anio = 0 := by
  simp [prorratearPorLosDias]

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 23.1.a.1.º: las bifurcaciones del límite conjunto son las que documenta
  `LeyEspanola.IRPF.CapitalInmobiliario` (qué gastos consumen primero el margen de los rendimientos
  íntegros). Se reciben aquí para que la cadena de ejercicios aplique el mismo criterio.
  Caso: con 6.000 euros de intereses del ejercicio y 1.000 de exceso pendiente, el orden decide si
  pasa al año siguiente el exceso antiguo o el nuevo.
  Fuente: art. 23.1.a.1.º LIRPF y `LeyEspanola.IRPF.CapitalInmobiliario.Criterios`.
  -/
  delLimite : CapitalInmobiliario.Criterios := {}
  /-- Arts. 23.1.a) y 23.1.b): ¿se deduce el gasto y la amortización solo en la parte que corresponde
  a los días en que el inmueble estuvo arrendado o en la que corresponde a los días en que fue del
  contribuyente? `true` = por los días arrendados (lectura adoptada); `false` = por los días de
  posesión, porque ni el art. 23.1 ni los arts. 13 y 14 del Reglamento prorratean por el
  arrendamiento. En las dos lecturas quedan fuera los días en que el inmueble no era del
  contribuyente.
  Caso: un IBI de 600 euros de un piso alquilado 182 días de 2025, del que el contribuyente fue
  dueño todo el año, se deduce por 299,17 euros con `true` y por 600 con `false`; si solo fue suyo
  182 días, también con `false` se queda en 299,17.
  Fuente: art. 23.1.a) LIRPF, arts. 13.a) a h) del RD 439/2007 y Manual práctico de Renta 2025 de la
  AEAT, capítulo «Rendimientos del capital inmobiliario».
  -/
  prorratearLosGastosPorLosDiasArrendados : Bool := true

/-! ## Amortización del inmueble (art. 14.2.a RIRPF)

[LIRPF 23.1.b] y [RIRPF 14.2.a)] La amortización del inmueble responde a su depreciación efectiva si
no excede del 3 por ciento sobre el mayor entre el coste de adquisición satisfecho y el valor
catastral, sin incluir en el cómputo el del suelo. El porcentaje aplicado es un dato del inmueble, que
no puede superar ese 3 por ciento, y la cuota se limita además a lo que queda por amortizar. El
párrafo segundo del art. 14.2.a) calcula el suelo desconocido prorrateando el coste entre los valores
catastrales del suelo y de la construcción. -/

/-- Datos del inmueble que fijan la amortización del art. 14.2.a). -/
structure DatosDelInmueble where
  /-- Coste de adquisición satisfecho; la interpretación del docstring del módulo incluye en él los
  gastos e impuestos de la adquisición. -/
  costeDeAdquisicionSatisfecho : Centimos := 0
  /-- Valor catastral del inmueble. -/
  valorCatastral : Centimos := 0
  /-- Porcentaje del valor catastral que corresponde al suelo, en puntos básicos (el 30 por ciento
  del recibo del IBI es `3000`). -/
  porcentajeDelSueloCatastral : PuntosBasicos := 0
  /-- Valor del suelo incluido en el coste de adquisición, si consta en la escritura. -/
  sueloEnElCoste : Option Centimos := none
  /-- [LIRPF 23.1.b)] [RIRPF 14.2.a)] Porcentaje de la base que se amortiza en el año, en puntos
  básicos: el 3 por ciento es el techo de la presunción de efectividad y no la cuota, de modo que el
  dato admite un porcentaje menor. La interpretación del docstring del módulo explica por qué no se
  impone un mínimo. -/
  porcentajeDeAmortizacion : PuntosBasicos := 300
  /-- [LIRPF 23.1.b)] [RIRPF 14.2.a)] Amortización acumulada de los ejercicios anteriores: la
  depreciación efectiva no permite recuperar dos veces el mismo valor, así que el tope limita la cuota
  del ejercicio. -/
  amortizacionAcumulada : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 14.2.a)] Valor catastral del suelo que se excluye del cómputo. -/
def DatosDelInmueble.sueloCatastral (i : DatosDelInmueble) : Centimos :=
  aplicarPB i.valorCatastral i.porcentajeDelSueloCatastral

/-- [RIRPF 14.2.a)] El inmueble con los datos del art. 14 del Reglamento: el suelo del coste se
conoce o se prorratea entre los valores catastrales del suelo y de la construcción, que aquí resultan
del porcentaje del suelo sobre el valor catastral. -/
def DatosDelInmueble.comoInmuebleDelReglamento (i : DatosDelInmueble) : Reglamento.InmuebleCedido :=
  { costeDeAdquisicion := i.costeDeAdquisicionSatisfecho
    valorCatastral := i.valorCatastral
    seConoceElValorDelSuelo := i.sueloEnElCoste.isSome
    sueloEnElCoste := i.sueloEnElCoste.getD 0
    valorCatastralDelSuelo := i.sueloCatastral
    valorCatastralDeLaConstruccion := i.valorCatastral - i.sueloCatastral }

/-- [RIRPF 14.2.a)] Coste de adquisición satisfecho sin incluir en el cómputo el suelo. -/
def DatosDelInmueble.costeSinElSuelo (i : DatosDelInmueble) : Centimos :=
  i.comoInmuebleDelReglamento.costeSinElSuelo

/-- [RIRPF 14.2.a)] Valor catastral sin incluir en el cómputo el suelo. -/
def DatosDelInmueble.valorCatastralSinElSuelo (i : DatosDelInmueble) : Centimos :=
  i.comoInmuebleDelReglamento.valorCatastralSinElSuelo

/-- [RIRPF 14.2.a)] Base de la amortización: el mayor entre el coste de adquisición satisfecho y el
valor catastral, excluido de cada uno de ellos el suelo que le corresponde. -/
def DatosDelInmueble.baseDeAmortizacion (i : DatosDelInmueble) : Centimos :=
  i.comoInmuebleDelReglamento.baseDeAmortizacion

/-- [LIRPF 23.1.b)] [RIRPF 14.2.a)] Amortización anual del inmueble: el porcentaje declarado, sin pasar
del 3 por ciento, aplicado a la base, y sin rebasar lo que queda por amortizar. -/
def DatosDelInmueble.amortizacionAnual (i : DatosDelInmueble) : Centimos :=
  minCentimos (aplicarPB i.baseDeAmortizacion (Nat.min i.porcentajeDeAmortizacion
      Reglamento.porcentajeAmortizacionInmueble))
    (i.baseDeAmortizacion - minCentimos i.amortizacionAcumulada i.baseDeAmortizacion)

/-- [RIRPF 14.2.a)] Amortización que corresponde a los días arrendados del período. -/
def DatosDelInmueble.amortizacionDelPeriodo (i : DatosDelInmueble) (dias anio : Nat) : Centimos :=
  prorratearPorLosDias i.amortizacionAnual dias anio

/-- [RIRPF 14.2.a)] Piso de 210.000 euros con el 30 por ciento de suelo catastral: el suelo son
27.000 euros. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).sueloCatastral = euros 27000 := by decide

/-- [RIRPF 14.2.a)] Sin suelo conocido en la escritura, se prorratea el 30 por ciento del valor
catastral sobre el coste: 63.000 euros, de modo que el coste sin suelo es 147.000. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).costeSinElSuelo = euros 147000 := by decide

/-- [RIRPF 14.2.a)] El valor catastral sin suelo de ese piso es 63.000 euros. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).valorCatastralSinElSuelo = euros 63000 := by decide

/-- [RIRPF 14.2.a)] La base es el coste sin suelo, 147.000 euros, porque supera al catastral sin
suelo. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).baseDeAmortizacion = euros 147000 := by decide

/-- [LIRPF 23.1.b)] [RIRPF 14.2.a)] El 3 por ciento de 147.000 euros son 4.410 euros al año: es el
techo que el módulo aplica por defecto. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).amortizacionAnual = euros 4410 := by decide

/-- [LIRPF 23.1.b)] [RIRPF 14.2.a)] El 3 por ciento es el techo y no la cuota: los mismos 147.000 euros
amortizados al 1 por ciento dan 1.470 euros. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000, porcentajeDeAmortizacion := 100 } : DatosDelInmueble).amortizacionAnual = euros 1470 := by decide

/-- [LIRPF 23.1.b)] Un porcentaje por encima del techo no se admite: declarado el 10 por ciento, la
cuota se queda en el 3 por ciento de la base. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000, porcentajeDeAmortizacion := 1000 } : DatosDelInmueble).amortizacionAnual = euros 4410 := by decide

/-- [LIRPF 23.1.b)] La amortización acumulada limita la cuota del ejercicio: de 147.000 euros de base
con 146.000 ya amortizados queda 1.000 euros, no la anualidad de 4.410. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000, amortizacionAcumulada := euros 146000 } : DatosDelInmueble).amortizacionAnual = euros 1000 := by decide

/-- [LIRPF 23.1.b)] Con la base agotada no hay cuota: el 3 por ciento de la anualidad no revive la
amortización acumulada. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000, amortizacionAcumulada := euros 147000 } : DatosDelInmueble).amortizacionAnual = 0 := by decide

/-- [RIRPF 14.2.a)] Con el suelo del coste conocido en la escritura (63.000 euros) la base es la
misma: el prorrateo del párrafo segundo no altera el resultado cuando el porcentaje coincide. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000, sueloEnElCoste := some (euros 63000) } : DatosDelInmueble).amortizacionAnual = euros 4410 := by decide

/-- [RIRPF 14.2.a)] Un coste de 100.000 euros con el 50 por ciento de suelo deja 50.000 euros de
coste sin suelo. -/
example : ({ costeDeAdquisicionSatisfecho := euros 100000, valorCatastral := euros 200000, porcentajeDelSueloCatastral := 5000 } : DatosDelInmueble).costeSinElSuelo = euros 50000 := by decide

/-- [RIRPF 14.2.a)] Si el valor catastral sin suelo (160.000 euros) supera al coste sin el suyo
(80.000), manda el catastral: 4.800 euros de amortización. -/
example : ({ costeDeAdquisicionSatisfecho := euros 100000, valorCatastral := euros 200000, porcentajeDelSueloCatastral := 2000 } : DatosDelInmueble).baseDeAmortizacion = euros 160000 := by decide
example : ({ costeDeAdquisicionSatisfecho := euros 100000, valorCatastral := euros 200000, porcentajeDelSueloCatastral := 2000 } : DatosDelInmueble).amortizacionAnual = euros 4800 := by decide

/-- [RIRPF 14.2.a)] La amortización de los 300 días arrendados de 2024 sobre 4.410 euros anuales es de
3.614,75 euros. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).amortizacionDelPeriodo 300 2024 = 361475 := by decide

/-- [RIRPF 14.2.a)] Los mismos 300 días de 2023, con 365 días de período, dan 3.624,65 euros: el año
bisiesto minora la cuota. -/
example : ({ costeDeAdquisicionSatisfecho := euros 210000, valorCatastral := euros 90000, porcentajeDelSueloCatastral := 3000 } : DatosDelInmueble).amortizacionDelPeriodo 300 2023 = 362465 := by decide

/-- [RIRPF 14.2.a)] Si todo el valor es suelo no hay nada que amortizar: la base es cero. -/
theorem elSueloNoEsAmortizable (coste valorCatastral : Centimos) :
    ({ costeDeAdquisicionSatisfecho := coste
       valorCatastral := valorCatastral
       porcentajeDelSueloCatastral := 10000
       sueloEnElCoste := some coste } : DatosDelInmueble).amortizacionAnual = 0 := by
  simp [DatosDelInmueble.amortizacionAnual, DatosDelInmueble.baseDeAmortizacion,
    DatosDelInmueble.comoInmuebleDelReglamento, DatosDelInmueble.sueloCatastral,
    Reglamento.InmuebleCedido.baseDeAmortizacion, Reglamento.InmuebleCedido.costeSinElSuelo,
    Reglamento.InmuebleCedido.valorCatastralSinElSuelo, Reglamento.InmuebleCedido.sueloDelCoste,
    Reglamento.maxCentimos, minCentimos, aplicarPB_cien, aplicarPB_base_cero]

/-- [LIRPF 23.1.b)] La amortización anual del inmueble nunca supera el 3 por ciento del mayor entre el
coste y el valor catastral íntegros: el suelo se excluye de la base, no del límite, y el techo acota
cualquier porcentaje declarado. -/
theorem laAmortizacionDelInmuebleNoSuperaElTresPorCientoDelMayorValor (i : DatosDelInmueble) :
    i.amortizacionAnual ≤
      aplicarPB (Reglamento.maxCentimos i.costeDeAdquisicionSatisfecho i.valorCatastral) 300 := by
  refine Nat.le_trans (minCentimos_le_izquierda _ _) ?_
  refine Nat.le_trans (aplicarPB_mono _ (Nat.min_le_right _ _)) ?_
  simpa [DatosDelInmueble.baseDeAmortizacion, DatosDelInmueble.comoInmuebleDelReglamento,
    Reglamento.InmuebleCedido.amortizacion, Reglamento.porcentajeAmortizacionInmueble] using
    Reglamento.la_amortizacion_no_supera_el_tres_por_ciento_del_mayor_valor
      i.comoInmuebleDelReglamento

/-- [RIRPF 14.2.a)] La cuota de los días arrendados nunca supera la anual. -/
theorem laAmortizacionDelPeriodoNoSuperaLaAnual (i : DatosDelInmueble) (dias anio : Nat)
    (h : dias ≤ diasDelPeriodo anio) :
    i.amortizacionDelPeriodo dias anio ≤ i.amortizacionAnual :=
  prorratearPorLosDias_noSuperaElImporte i.amortizacionAnual dias anio h

/-- [LIRPF 23.1.b)] La cuota del ejercicio no supera lo que queda por amortizar después de la
amortización acumulada: la depreciación efectiva no recupera dos veces el mismo valor. -/
theorem laAmortizacionNoSuperaLoQueQuedaPorAmortizar (i : DatosDelInmueble) :
    i.amortizacionAnual ≤
      i.baseDeAmortizacion - minCentimos i.amortizacionAcumulada i.baseDeAmortizacion :=
  minCentimos_le_derecha _ _

/-! ## Amortización del mobiliario y enseres (art. 14.2.b RIRPF)

[LIRPF 23.1.b] y [RIRPF 14.2.b)] Los bienes de naturaleza mobiliaria cedidos con el inmueble se
amortizan aplicando a su coste de adquisición los coeficientes de la tabla de amortizaciones
simplificada del art. 30.1.ª, sin exceder del resultado de aplicar esos coeficientes. La cuota anual es
la menor entre el coeficiente y el reparto del coste entre los años elegidos: el coeficiente pone el
máximo y el reparto, el ritmo de recuperación del coste. -/

/-- [RIRPF 14.2.b)] [RIRPF 30.1.ª] Coeficiente de la tabla de amortización simplificada para el
mobiliario y los enseres: 10 por ciento, el del grupo 2.º de la tabla.
Fuente: art. 14.2.b) del RD 439/2007, que remite a los coeficientes de la tabla del art. 30.1.ª, y
grupo 2.º —«Instalaciones, mobiliario, enseres y resto del inmovilizado material»— de la tabla de
amortización simplificada aprobada por la Orden de 27 de marzo de 1998 (BOE-A-1998-7200), que fija un
coeficiente lineal máximo del 10 por ciento; el valor se declara como constante con nombre para
sustituirlo cuando cambie la tabla. -/
def porcentajeDelMobiliario : PuntosBasicos := 1000

/-- [RIRPF 14.2.b)] [RIRPF 30.1.ª] Período máximo del grupo 2.º de la tabla de amortización
simplificada: 20 años. Es la referencia del grupo y no condiciona la cuota, porque el art. 14.2.b)
solo exige no exceder del resultado de aplicar los coeficientes.
Fuente: grupo 2.º de la tabla de amortización simplificada aprobada por la Orden de 27 de marzo de 1998
(BOE-A-1998-7200); el valor se declara como constante con nombre para sustituirlo cuando cambie la
tabla. -/
def vidaUtilMaximaDelMobiliario : Nat := 20

/-- [RIRPF 14.2.b)] Un bien mobiliario cedido con el inmueble. -/
structure BienMobiliario where
  /-- Coste de adquisición satisfecho. -/
  costeDeAdquisicion : Centimos := 0
  /-- Coeficiente de la tabla del art. 30.1.ª, en puntos básicos. -/
  coeficiente : PuntosBasicos := porcentajeDelMobiliario
  /-- Años en que se reparte el coste. Repartirlo en más años que el período máximo de la tabla no
  anula la cuota: solo la reduce, y sigue sin exceder del coeficiente. -/
  vidaUtilEnAnios : Nat := 10
  deriving Repr, DecidableEq

/-- [RIRPF 14.2.b)] Cuota anual de amortización del bien mobiliario: la menor entre el coeficiente de
la tabla aplicado al coste y el reparto del coste entre los años de vida útil elegidos. No procede si
la vida útil es nula. -/
def BienMobiliario.amortizacionAnual (b : BienMobiliario) : Centimos :=
  if b.vidaUtilEnAnios = 0 then 0
  else
    minCentimos (aplicarPB b.costeDeAdquisicion b.coeficiente)
      (b.costeDeAdquisicion / b.vidaUtilEnAnios)

/-- [RIRPF 14.2.b)] Amortización del bien mobiliario que corresponde a los días arrendados. -/
def BienMobiliario.amortizacionDelPeriodo (b : BienMobiliario) (dias anio : Nat) : Centimos :=
  prorratearPorLosDias b.amortizacionAnual dias anio

/-- [RIRPF 14.2.b)] Un mobiliario de 3.000 euros al 10 por ciento en diez años se amortiza a 300
euros anuales. -/
example : ({ costeDeAdquisicion := euros 3000, coeficiente := 1000, vidaUtilEnAnios := 10 } : BienMobiliario).amortizacionAnual = euros 300 := by decide

/-- [RIRPF 14.2.b)] El mismo mobiliario repartido en los 20 años del período máximo solo admite 150
euros anuales: manda el reparto del coste sobre la vida útil elegida. -/
example : ({ costeDeAdquisicion := euros 3000, coeficiente := 1000, vidaUtilEnAnios := 20 } : BienMobiliario).amortizacionAnual = euros 150 := by decide

/-- [RIRPF 14.2.b)] Un mobiliario de 2.000 euros al 10 por ciento en cinco años se limita a 200 euros:
el coeficiente de la tabla es un máximo. -/
example : ({ costeDeAdquisicion := euros 2000, coeficiente := 1000, vidaUtilEnAnios := 5 } : BienMobiliario).amortizacionAnual = euros 200 := by decide

/-- [RIRPF 14.2.b)] Un reparto en 21 años, uno más que el período máximo de la tabla, sigue siendo
deducible: son 142,85 euros anuales, el 4,76 por ciento del coste, que no excede del coeficiente del
10 por ciento. -/
example : ({ costeDeAdquisicion := euros 3000, coeficiente := 1000, vidaUtilEnAnios := 21 } : BienMobiliario).amortizacionAnual = 14285 := by decide

/-- [RIRPF 30.1.ª] El período máximo del grupo 2.º de la tabla es de 20 años. -/
example : vidaUtilMaximaDelMobiliario = 20 := by decide

/-- [RIRPF 14.2.b)] Sin vida útil no hay cuota de amortización. -/
example : ({ costeDeAdquisicion := euros 3000, coeficiente := 1000, vidaUtilEnAnios := 0 } : BienMobiliario).amortizacionAnual = 0 := by decide

/-- [RIRPF 14.2.b)] La amortización del mobiliario de 300 días de 2024 es de 245,90 euros. -/
example : ({ costeDeAdquisicion := euros 3000, coeficiente := 1000, vidaUtilEnAnios := 10 } : BienMobiliario).amortizacionDelPeriodo 300 2024 = 24590 := by decide

/-- [RIRPF 14.2.b)] [RIRPF 30.1.ª] El coeficiente del 10 por ciento es un décimo del coste. -/
theorem aplicarPB_diez (coste : Centimos) : aplicarPB coste 1000 = coste / 10 := by
  unfold aplicarPB
  rw [show (10000 : Nat) = 1000 * 10 from by decide]
  rw [← Nat.div_div_eq_div_mul, Nat.mul_div_left coste (by decide : 0 < 1000)]

/-- [RIRPF 14.2.b)] Con los diez años que corresponden al coeficiente del 10 por ciento la cuota anual
es exactamente el coeficiente aplicado al coste: el reparto del coste no la minora. -/
theorem conDiezAniosElMobiliarioSeAmortizaAlCoeficienteDeLaTabla (coste : Centimos) :
    ({ costeDeAdquisicion := coste, coeficiente := porcentajeDelMobiliario, vidaUtilEnAnios := 10 } :
        BienMobiliario).amortizacionAnual = aplicarPB coste porcentajeDelMobiliario := by
  have h : porcentajeDelMobiliario = 1000 := rfl
  simp only [BienMobiliario.amortizacionAnual, h, aplicarPB_diez]
  show min (coste / 10) (coste / 10) = coste / 10
  exact Nat.min_self _

/-- [RIRPF 14.2.b)] Estirar la amortización hasta el período máximo de 20 años reduce la cuota a la
veinteava parte del coste: el reparto manda sobre el coeficiente de la tabla. -/
theorem conVeinteAniosLaCuotaEsLaVeinteavaParteDelCoste (coste : Centimos) :
    ({ costeDeAdquisicion := coste, coeficiente := porcentajeDelMobiliario, vidaUtilEnAnios := 20 } :
        BienMobiliario).amortizacionAnual = coste / 20 := by
  have h : porcentajeDelMobiliario = 1000 := rfl
  simp only [BienMobiliario.amortizacionAnual, h, aplicarPB_diez]
  show min (coste / 10) (coste / 20) = coste / 20
  exact Nat.min_eq_right (Nat.div_le_div_left (by decide : 10 ≤ 20) (by decide : 0 < 10))

/-- [RIRPF 14.2.b)] Repartir el coste en más años que el período máximo de la tabla no anula la cuota:
la de un reparto en 21 años es la veintiunava parte del coste, que no excede del coeficiente del 10 por
ciento. -/
theorem conVeintiunAniosLaCuotaEsLaVeintiunavaParteDelCoste (coste : Centimos) :
    ({ costeDeAdquisicion := coste, coeficiente := porcentajeDelMobiliario, vidaUtilEnAnios := 21 } :
        BienMobiliario).amortizacionAnual = coste / 21 := by
  have h : porcentajeDelMobiliario = 1000 := rfl
  simp only [BienMobiliario.amortizacionAnual, h, aplicarPB_diez]
  show min (coste / 10) (coste / 21) = coste / 21
  exact Nat.min_eq_right (Nat.div_le_div_left (by decide : 10 ≤ 21) (by decide : 0 < 10))

/-- [RIRPF 14.2.b)] Sin vida útil no se amortiza nada. -/
theorem elMobiliarioNoSeAmortizaSinVidaUtil (b : BienMobiliario) (h : b.vidaUtilEnAnios = 0) :
    b.amortizacionAnual = 0 := by
  unfold BienMobiliario.amortizacionAnual
  simp [h]

/-! ## Gastos deducibles del inmueble (art. 23.1 LIRPF y art. 13 RIRPF)

[LIRPF 23.1.a.2.º] y [RIRPF 13.b)] Los tributos y recargos no estatales, las tasas y recargos
estatales, el IBI entre ellos, se deducen si inciden sobre los rendimientos o sobre el bien y no
tienen carácter sancionador. [LIRPF 23.1.a.3.º] y [RIRPF 13.e)] Los saldos de dudoso cobro, con la
circunstancia justificada. [LIRPF 23.1.a.4.º] y [RIRPF 13.c)] Las cantidades devengadas por terceros
por servicios personales. [RIRPF 13.d)] Los gastos de formalización del arrendamiento y de defensa
jurídica. [RIRPF 13.f)] Las primas de seguros sobre el bien. [RIRPF 13.g)] Las cantidades destinadas a
servicios o suministros, con la cuota de comunidad. -/

/-- Gastos del inmueble devengados en el período impositivo. -/
structure GastosDelInmueble where
  /-- [LIRPF 23.1.a.1.º] [RIRPF 13.a)] Intereses de los capitales ajenos invertidos en la adquisición
  o mejora y demás gastos de financiación. -/
  interesesYFinanciacion : Centimos := 0
  /-- [LIRPF 23.1.a.1.º] [RIRPF 13.a)] Gastos de reparación y conservación: los de mantener el uso
  normal y los de sustitución de elementos, no los de ampliación o mejora. -/
  reparacionYConservacion : Centimos := 0
  /-- [LIRPF 23.1.a.2.º] [RIRPF 13.b)] Tributos y recargos no estatales, tasas y recargos estatales:
  el IBI y la tasa de basuras. -/
  tributosTasasYRecargos : Centimos := 0
  /-- [RIRPF 13.g)] Cantidades destinadas a servicios o suministros: la cuota de comunidad. -/
  comunidadYServicios : Centimos := 0
  /-- [RIRPF 13.f)] Primas de contratos de seguro sobre el bien. -/
  seguros : Centimos := 0
  /-- [RIRPF 13.d)] Gastos de formalización del arrendamiento y de defensa jurídica. -/
  formalizacionYDefensaJuridica : Centimos := 0
  /-- [LIRPF 23.1.a.4.º] [RIRPF 13.c)] Cantidades devengadas por terceros por servicios personales:
  administración, vigilancia, portería. -/
  serviciosPersonalesDeTerceros : Centimos := 0
  /-- [LIRPF 23.1.a.3.º] [RIRPF 13.e)] Saldos de dudoso cobro. -/
  saldosDeDudosoCobro : Centimos := 0
  /-- Los tributos inciden sobre los rendimientos computados o sobre el bien. -/
  losTributosIncidenSobreElBien : Bool := true
  /-- Los tributos tienen carácter sancionador. -/
  losTributosSonSancionadores : Bool := false
  /-- El saldo de dudoso cobro está suficientemente justificado. -/
  elSaldoEstaJustificado : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 23.1.a.2.º] [RIRPF 13.b)] Tributos deducibles: los que inciden sobre los rendimientos o
sobre el bien y no son sancionadores. -/
def GastosDelInmueble.tributosDeducibles (g : GastosDelInmueble) : Centimos :=
  if g.losTributosIncidenSobreElBien && !g.losTributosSonSancionadores then g.tributosTasasYRecargos
  else 0

/-- [LIRPF 23.1.a.3.º] [RIRPF 13.e)] Saldos de dudoso cobro deducibles: los que están justificados. -/
def GastosDelInmueble.saldosDeducibles (g : GastosDelInmueble) : Centimos :=
  if g.elSaldoEstaJustificado then g.saldosDeDudosoCobro else 0

/-- [LIRPF 23.1.a.1.º] Gastos sujetos al límite conjunto del número 1.º del apartado 1.a): intereses,
financiación, reparación y conservación. -/
def GastosDelInmueble.delPrimerNumero (g : GastosDelInmueble) : Centimos :=
  g.interesesYFinanciacion + g.reparacionYConservacion

/-- Gastos del art. 23.1 y del art. 13 del Reglamento que no soportan el límite conjunto. -/
def GastosDelInmueble.restantes (g : GastosDelInmueble) : Centimos :=
  g.tributosDeducibles + g.comunidadYServicios + g.seguros + g.formalizacionYDefensaJuridica +
    g.serviciosPersonalesDeTerceros + g.saldosDeducibles

/-- [LIRPF 23.1.a.2.º] El IBI de 420 euros que incide sobre el bien y no es sancionador se deduce
íntegro. -/
example : ({ tributosTasasYRecargos := euros 420 } : GastosDelInmueble).tributosDeducibles =
    euros 420 := by decide

/-- [LIRPF 23.1.a.2.º] La tasa girada con carácter sancionador no se deduce. -/
example : ({ tributosTasasYRecargos := euros 420, losTributosSonSancionadores := true } : GastosDelInmueble).tributosDeducibles = 0 := by decide

/-- [LIRPF 23.1.a.2.º] El tributo que no incide sobre los rendimientos ni sobre el bien no se
deduce. -/
example : ({ tributosTasasYRecargos := euros 420, losTributosIncidenSobreElBien := false } : GastosDelInmueble).tributosDeducibles = 0 := by decide

/-- [LIRPF 23.1.a.3.º] El saldo de dudoso cobro sin justificar no se deduce. -/
example : ({ saldosDeDudosoCobro := euros 900, elSaldoEstaJustificado := false } : GastosDelInmueble).saldosDeducibles = 0 := by decide

/-- [LIRPF 23.1.a.1.º] Los intereses y las reparaciones de un piso son 3.600 euros de gastos del
número 1.º. -/
example : ({ interesesYFinanciacion := euros 2400, reparacionYConservacion := euros 1200 } : GastosDelInmueble).delPrimerNumero = euros 3600 := by decide

/-- [RIRPF 13.b)] [RIRPF 13.d)] [RIRPF 13.f)] [RIRPF 13.g)] El IBI, la comunidad, el seguro y la
formalización suman 1.590 euros de gastos restantes. -/
example : ({ tributosTasasYRecargos := euros 420, comunidadYServicios := euros 900, seguros := euros 180, formalizacionYDefensaJuridica := euros 90 } : GastosDelInmueble).restantes = euros 1590 := by decide

/-! ## El caso: un inmueble arrendado parte del período impositivo -/

/-- El inmueble arrendado, su mobiliario, los días arrendados, las rentas y los gastos del período. -/
structure CasoDeArrendamiento where
  /-- Datos del inmueble para la amortización del art. 14.2.a). -/
  inmueble : DatosDelInmueble := {}
  /-- Bienes mobiliarios y enseres cedidos con el inmueble. -/
  mobiliario : List BienMobiliario := []
  /-- Año del período impositivo. -/
  anio : Nat := 2025
  /-- Días del período en que el inmueble está arrendado. -/
  diasArrendados : Nat := 365
  /-- Días del período en que el inmueble pertenece al contribuyente; `none` si le pertenece todo el
  período. -/
  diasDePosesionEnElPeriodo : Option Nat := none
  /-- Importe íntegro satisfecho por los arrendatarios en el período, excluido el Impuesto sobre el
  Valor Añadido o, en su caso, el Impuesto General Indirecto Canario ([LIRPF 22.2]). -/
  rentasCobradas : Centimos := 0
  /-- Gastos del inmueble devengados en el período. -/
  gastos : GastosDelInmueble := {}
  /-- Excesos del número 1.º de ejercicios anteriores pendientes de deducir. -/
  excesosPendientes : ExcesosPendientes := {}
  /-- [LIRPF 23.2] Circunstancias del contrato cuando el inmueble se arrienda como vivienda del art.
  2.1 de la Ley 29/1994: el art. 23.2 reduce el rendimiento neto positivo según la letra que proceda.
  `none` deja el caso fuera del arrendamiento de vivienda y sin reducción. -/
  arrendamientoDeVivienda : Option CapitalInmobiliario.ArrendamientoDeVivienda := none
  /-- Año de la última revisión catastral del municipio, para el tipo de imputación del art. 85.1. -/
  revisionCatastral : Option Nat := none
  deriving Repr, DecidableEq

/-- [LIRPF 85.1] Días del período en que el inmueble pertenece al contribuyente: los que fija el caso
o, si no los fija, todos los del período. -/
def CasoDeArrendamiento.diasDePosesion (k : CasoDeArrendamiento) : Nat :=
  k.diasDePosesionEnElPeriodo.getD (diasDelPeriodo k.anio)

/-- [LIRPF 85.1] Días del período en que el inmueble queda a disposición del titular y no genera
rendimientos del capital: los de posesión que no están arrendados. -/
def CasoDeArrendamiento.diasVacios (k : CasoDeArrendamiento) : Nat :=
  k.diasDePosesion - k.diasArrendados

/-- [LIRPF 85.1] El inmueble está arrendado todos los días en que pertenece al contribuyente: no queda
día a disposición del titular ni, por tanto, renta imputada. -/
def EstaArrendadoTodoElPeriodo (k : CasoDeArrendamiento) : Prop :=
  k.diasArrendados = k.diasDePosesion

/-- La comprobación de que el inmueble está arrendado todos los días en que es del contribuyente es
decidible: los días son un dato finito. -/
instance (k : CasoDeArrendamiento) : Decidable (EstaArrendadoTodoElPeriodo k) := by
  unfold EstaArrendadoTodoElPeriodo
  infer_instance

/-- [LIRPF 23.1.a)] [RIRPF 14.2.a)] [RIRPF 14.2.b)] La parte del importe anual que corresponde al
período arrendado, según el criterio sobre el prorrateo de los gastos y de las amortizaciones; con el
criterio contrario se prorratea por los días de posesión, porque los días en que el inmueble no es del
contribuyente no son gasto suyo en ninguna lectura. -/
def CasoDeArrendamiento.parteDelPeriodo (k : CasoDeArrendamiento) (importeAnual : Centimos)
    (c : Criterios := {}) : Centimos :=
  if c.prorratearLosGastosPorLosDiasArrendados then
    prorratearPorLosDias importeAnual k.diasArrendados k.anio
  else prorratearPorLosDias importeAnual k.diasDePosesion k.anio

/-- [LIRPF 23.1.a.1.º] Intereses, financiación, reparación y conservación que corresponden al período,
según el criterio. -/
def CasoDeArrendamiento.gastosDelPrimerNumero (k : CasoDeArrendamiento) (c : Criterios := {}) :
    Centimos :=
  k.parteDelPeriodo k.gastos.delPrimerNumero c

/-- [LIRPF 23.1.a.2.º] [LIRPF 23.1.a.4.º] [RIRPF 13.b)] [RIRPF 13.c)] [RIRPF 13.d)] [RIRPF 13.f)]
[RIRPF 13.g)] Gastos restantes que corresponden al período, según el criterio. -/
def CasoDeArrendamiento.gastosRestantes (k : CasoDeArrendamiento) (c : Criterios := {}) : Centimos :=
  k.parteDelPeriodo k.gastos.restantes c

/-- [LIRPF 23.1.b] Amortización del inmueble que corresponde al período, según el criterio. -/
def CasoDeArrendamiento.amortizacionDelInmueble (k : CasoDeArrendamiento) (c : Criterios := {}) :
    Centimos :=
  k.parteDelPeriodo k.inmueble.amortizacionAnual c

/-- [LIRPF 23.1.b] [RIRPF 14.2.b)] Amortización del mobiliario y enseres que corresponde al período,
según el criterio. -/
def CasoDeArrendamiento.amortizacionDelMobiliario (k : CasoDeArrendamiento) (c : Criterios := {}) :
    Centimos :=
  k.parteDelPeriodo
    (sumaImportes (k.mobiliario.map (fun b => b.amortizacionAnual))) c

/-- [LIRPF 23.2] Reducción del art. 23.2 sobre el rendimiento neto del art. 23.1: procede solo con neto
positivo y con un contrato de arrendamiento de vivienda, y toma la reducción de mayor cuantía de las
letras a) a d) y de la prórroga tácita, con la redacción a la que remite la DT 38.ª. La parte del
rendimiento regularizada en un procedimiento se recibe como cero, según la simplificación del docstring
del módulo. -/
def CasoDeArrendamiento.reduccionDelArticulo23punto2 (k : CasoDeArrendamiento) (neto : Saldo)
    (c : Criterios := {}) : Centimos :=
  match k.arrendamientoDeVivienda with
  | none => 0
  | some d =>
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda d (partePositiva neto) 0 c.delLimite

/-- [LIRPF 85.1] [LIRPF DA55] Tipo único de imputación del inmueble, aplicable a los períodos
impositivos hasta 2026: el 1,1 por ciento si los valores catastrales se revisaron en el período o en
los diez anteriores —y, por la DA 55.ª, si la revisión entró en vigor a partir del 1 de enero de 2012
en los períodos 2023 a 2026— y el 2 por ciento en los demás casos. Desde 2027 la renta imputada se
calcula con la escala de `LeyEspanola.IRPF.CapitalInmobiliario.imputacionPorEscala`. -/
def CasoDeArrendamiento.tipoDeImputacion (k : CasoDeArrendamiento) : PuntosBasicos :=
  tipoUnicoDeImputacion k.revisionCatastral k.anio

/-- [LIRPF 85.1] Valor catastral que corresponde a los días vacíos, prorrateado por esos días. Es la
base de la imputación del párrafo primero y segundo del art. 85.1; la base sustitutiva del párrafo
tercero (inmuebles sin valor catastral) se formaliza en
`CapitalInmobiliario.baseDeLaImputacion`. -/
def CasoDeArrendamiento.valorCatastralDeLosDiasVacios (k : CasoDeArrendamiento) : Centimos :=
  prorratearPorLosDias k.inmueble.valorCatastral k.diasVacios k.anio

/-- [LIRPF 85.1] Renta imputada por los días en que el inmueble queda a disposición del titular: el
tipo único del 1,1 o 2 por ciento hasta 2026 y la escala del texto consolidado desde 2027, sobre el
valor catastral prorrateado por esos días. -/
def CasoDeArrendamiento.rentaImputadaPorLosDiasVacios (k : CasoDeArrendamiento) : Centimos :=
  match CapitalInmobiliario.redaccionArt85 k.anio with
  | .tipoUnico => aplicarPB k.valorCatastralDeLosDiasVacios k.tipoDeImputacion
  | .escala => CapitalInmobiliario.imputacionPorEscala k.valorCatastralDeLosDiasVacios

/-- [LIRPF 23.1.a.1.º] Resultado del límite conjunto del número 1.º en un ejercicio. -/
structure ResultadoDelLimite where
  /-- Rendimientos íntegros del bien o derecho en el ejercicio. -/
  integros : Centimos
  /-- Intereses, financiación, reparación y conservación del propio ejercicio. -/
  gastosDelEjercicio : Centimos
  /-- Lo deducido por el número 1.º, excesos de ejercicios anteriores incluidos. -/
  deducido : Centimos
  /-- Exceso del propio ejercicio que pasa a los ejercicios siguientes. -/
  excesoNuevo : Centimos
  /-- Exceso del cuarto ejercicio anterior que caduca al cerrar este. -/
  caducado : Centimos
  /-- Excesos pendientes al cierre, ya desplazados al ejercicio siguiente. -/
  pendientes : ExcesosPendientes
  deriving Repr, DecidableEq

/-- [LIRPF 23.1.a.1.º] Liquidación del límite del número 1.º en un ejercicio: lo deducido, el exceso
que pasa, el que caduca y los pendientes al cierre. -/
def liquidarElLimiteDelPrimerNumero (integros gastosDelEjercicio : Centimos)
    (pendientes : ExcesosPendientes) (c : Criterios := {}) : ResultadoDelLimite :=
  { integros := integros
    gastosDelEjercicio := gastosDelEjercicio
    deducido := deducibleDelPrimerNumero integros gastosDelEjercicio pendientes c.delLimite
    excesoNuevo := excesoQuePasa integros gastosDelEjercicio pendientes c.delLimite
    caducado := excesoQueCaduca integros gastosDelEjercicio pendientes c.delLimite
    pendientes := excesosQuePasan integros gastosDelEjercicio pendientes c.delLimite }

/-- [LIRPF 23.1.a.1.º] Los gastos de intereses, financiación, reparación y conservación del ejercicio
caben íntegros en sus rendimientos íntegros: no queda exceso que arrastrar. -/
def CabeEnLosIntegros (integros gastosDelEjercicio : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : Prop :=
  (liquidarElLimiteDelPrimerNumero integros gastosDelEjercicio pendientes c).excesoNuevo = 0

/-- La comprobación del exceso es decidible: los importes son datos finitos. -/
instance (integros gastosDelEjercicio : Centimos) (pendientes : ExcesosPendientes) (c : Criterios) :
    Decidable (CabeEnLosIntegros integros gastosDelEjercicio pendientes c) := by
  unfold CabeEnLosIntegros
  infer_instance

/-- [LIRPF 23.1.a.1.º] Cadena de ejercicios del límite del número 1.º: cada ejercicio recibe los
excesos pendientes del anterior y entrega los que pasan al siguiente. -/
def cadenaDeEjercicios (pendientes : ExcesosPendientes) (ejercicios : List (Centimos × Centimos))
    (c : Criterios := {}) : List ResultadoDelLimite :=
  match ejercicios with
  | [] => []
  | (integros, gastos) :: resto =>
    let r := liquidarElLimiteDelPrimerNumero integros gastos pendientes c
    r :: cadenaDeEjercicios r.pendientes resto c

/-! ## Casos del límite del número 1.º

[LIRPF 23.1.a.1.º] El importe total de intereses, financiación, reparación y conservación no puede
exceder, para cada bien o derecho, de los rendimientos íntegros obtenidos; el exceso se deduce en los
cuatro ejercicios siguientes con el mismo límite conjunto. -/

/-- [LIRPF 23.1.a.1.º] Con 5.000 euros de rendimientos íntegros y 6.000 de intereses se deducen
5.000. -/
example : (liquidarElLimiteDelPrimerNumero (euros 5000) (euros 6000) {}).deducido = euros 5000 := by
  decide

/-- [LIRPF 23.1.a.1.º] El exceso de 1.000 euros pasa al ejercicio siguiente. -/
example : (liquidarElLimiteDelPrimerNumero (euros 5000) (euros 6000) {}).excesoNuevo = euros 1000 := by
  decide

/-- [LIRPF 23.1.a.1.º] El exceso entra como el más reciente de los pendientes. -/
example : (liquidarElLimiteDelPrimerNumero (euros 5000) (euros 6000) {}).pendientes =
    (⟨euros 1000, 0, 0, 0⟩ : ExcesosPendientes) := by decide

/-- [LIRPF 23.1.a.1.º] Al año siguiente el exceso se deduce con el mismo límite: 1.000 de gastos del
ejercicio y 1.000 de exceso caben en los 5.000 de rendimientos. -/
example : (liquidarElLimiteDelPrimerNumero (euros 5000) (euros 1000)
    (⟨euros 1000, 0, 0, 0⟩ : ExcesosPendientes)).deducido = euros 2000 := by decide

/-- [LIRPF 23.1.a.1.º] Sin rendimientos íntegros el exceso de hace cuatro años caduca. -/
example : (liquidarElLimiteDelPrimerNumero 0 0 (⟨0, 0, 0, euros 7000⟩ : ExcesosPendientes)).caducado =
    euros 7000 := by decide

/-- [LIRPF 23.1.a.1.º] Y no se traslada: los pendientes al cierre quedan a cero. -/
example : (liquidarElLimiteDelPrimerNumero 0 0 (⟨0, 0, 0, euros 7000⟩ : ExcesosPendientes)).pendientes =
    (⟨0, 0, 0, 0⟩ : ExcesosPendientes) := by decide

/-- [LIRPF 23.1.a.1.º] Sin rendimientos íntegros todo el gasto del ejercicio pasa como exceso. -/
example : (liquidarElLimiteDelPrimerNumero 0 (euros 2000) {}).deducido = 0 := by decide
example : (liquidarElLimiteDelPrimerNumero 0 (euros 2000) {}).excesoNuevo = euros 2000 := by decide

/-- [LIRPF 23.1.a.1.º] Un exceso de 1.000 euros que no se absorbe en los tres ejercicios siguientes
se deduce en el cuarto. -/
example : (cadenaDeEjercicios (⟨euros 1000, 0, 0, 0⟩ : ExcesosPendientes)
    [(0, 0), (0, 0), (0, 0), (euros 1000, 0)]).map (fun r => r.deducido) =
      [0, 0, 0, euros 1000] := by decide

/-- [LIRPF 23.1.a.1.º] Si tampoco se absorbe en el cuarto, caduca al cerrarlo y deja de estar
pendiente. -/
example : (cadenaDeEjercicios (⟨euros 1000, 0, 0, 0⟩ : ExcesosPendientes)
    [(0, 0), (0, 0), (0, 0), (0, 0)]).map (fun r => r.caducado) = [0, 0, 0, euros 1000] := by decide

/-- [LIRPF 23.1.a.1.º] Cerrado el cuarto ejercicio sin absorberlo, no queda nada pendiente. -/
example : (liquidarElLimiteDelPrimerNumero 0 0 (⟨0, 0, 0, euros 1000⟩ : ExcesosPendientes)).pendientes =
    (⟨0, 0, 0, 0⟩ : ExcesosPendientes) := by decide

/-- [LIRPF 23.1.a.1.º] Con 5.000 euros de rendimientos íntegros y 3.000 de intereses no queda exceso. -/
example : CabeEnLosIntegros (euros 5000) (euros 3000) {} := by decide

/-- [LIRPF 23.1.a.1.º] Con 5.000 euros de rendimientos y 6.000 de intereses sí queda. -/
example : ¬ CabeEnLosIntegros (euros 5000) (euros 6000) {} := by decide

/-- [LIRPF 23.1.a.1.º] En cada ejercicio de la cadena, lo deducido por el número 1.º —excesos de los
ejercicios anteriores incluidos— no supera los rendimientos íntegros de ese ejercicio. -/
theorem loDeducidoNoSuperaLosIntegros (pendientes : ExcesosPendientes)
    (ejercicios : List (Centimos × Centimos)) (c : Criterios) :
    ∀ r ∈ cadenaDeEjercicios pendientes ejercicios c, r.deducido ≤ r.integros := by
  induction ejercicios generalizing pendientes with
  | nil => intro r hr; simp [cadenaDeEjercicios] at hr
  | cons e resto ih =>
    obtain ⟨i, g⟩ := e
    intro r hr
    simp only [cadenaDeEjercicios, List.mem_cons] at hr
    rcases hr with rfl | hr
    · exact deducibleNoExcedeLosIntegros i g pendientes c.delLimite
    · exact ih (liquidarElLimiteDelPrimerNumero i g pendientes c).pendientes r hr

/-! ## El prorrateo de los días y la partición del período

[LIRPF 85.1] Los días arrendados y los que el inmueble queda a disposición del titular agotan el
período impositivo: los primeros generan rendimiento del capital inmobiliario y los segundos, renta
imputada. -/

/-- [LIRPF 85.1] Los días arrendados y los vacíos suman los días de posesión: ninguno de los días en
que el inmueble es del contribuyente queda sin asignar. -/
theorem losDiasArrendadosYLosVaciosCubrenLosDiasDePosesion (k : CasoDeArrendamiento)
    (h : k.diasArrendados ≤ k.diasDePosesion) :
    k.diasArrendados + k.diasVacios = k.diasDePosesion := by
  unfold CasoDeArrendamiento.diasVacios
  exact Nat.add_sub_of_le h

/-- [LIRPF 85.1] Si el caso declara más días arrendados que de posesión, la resta de días se trunca en
cero: no quedan días vacíos ni renta imputada, en lugar de imputarse los que faltan para cubrir el
período. -/
theorem losDiasArrendadosDeMasNoDejanRentaImputada (k : CasoDeArrendamiento)
    (h : k.diasDePosesion ≤ k.diasArrendados) : k.diasVacios = 0 := by
  unfold CasoDeArrendamiento.diasVacios
  exact Nat.sub_eq_zero_of_le h

/-- [LIRPF 85.1] Si el inmueble está arrendado todos los días de posesión no queda día imputable ni,
por tanto, renta imputada. -/
theorem elArrendamientoDeTodosLosDiasDePosesionNoDejaRentaImputada (k : CasoDeArrendamiento)
    (h : k.diasArrendados = k.diasDePosesion) : k.rentaImputadaPorLosDiasVacios = 0 := by
  have hb : k.valorCatastralDeLosDiasVacios = 0 := by
    unfold CasoDeArrendamiento.valorCatastralDeLosDiasVacios CasoDeArrendamiento.diasVacios
    rw [h, Nat.sub_self]
    simp [prorratearPorLosDias]
  unfold CasoDeArrendamiento.rentaImputadaPorLosDiasVacios
  rw [hb]
  split <;> simp [aplicarPB, CapitalInmobiliario.imputacionPorEscala]

/-- [LIRPF 85.1] Lo mismo con el predicado del módulo. -/
theorem elInmuebleArrendadoTodoElPeriodoNoImputaRenta (k : CasoDeArrendamiento)
    (h : EstaArrendadoTodoElPeriodo k) : k.rentaImputadaPorLosDiasVacios = 0 :=
  elArrendamientoDeTodosLosDiasDePosesionNoDejaRentaImputada k h

/-- [LIRPF 23.1.a)] [LIRPF 23.1.b)] El gasto del período nunca supera el gasto devengado en el
ejercicio, en ninguna de las dos lecturas del prorrateo, cuando los días arrendados no exceden de los
de posesión y estos, del período. -/
theorem elProrrateoNoAumentaElGasto (k : CasoDeArrendamiento) (importeAnual : Centimos)
    (c : Criterios) (ha : k.diasArrendados ≤ k.diasDePosesion)
    (hp : k.diasDePosesion ≤ diasDelPeriodo k.anio) :
    k.parteDelPeriodo importeAnual c ≤ importeAnual := by
  unfold CasoDeArrendamiento.parteDelPeriodo
  split
  · exact prorratearPorLosDias_noSuperaElImporte importeAnual k.diasArrendados k.anio
      (Nat.le_trans ha hp)
  · exact prorratearPorLosDias_noSuperaElImporte importeAnual k.diasDePosesion k.anio hp

/-! ## La liquidación del inmueble en el período impositivo -/

/-- Liquidación del rendimiento del capital inmobiliario de un inmueble y de la renta imputada por los
días en que queda a disposición del titular. -/
structure Liquidacion where
  /-- Rendimientos íntegros del período ([LIRPF 22.2]). -/
  rendimientosIntegros : Centimos
  /-- Lo deducido por el límite del número 1.º del apartado 1.a), excesos anteriores incluidos. -/
  deducidoPorElPrimerNumero : Centimos
  /-- Gastos deducibles que no soportan el límite conjunto. -/
  gastosRestantes : Centimos
  /-- Amortización del inmueble ([LIRPF 23.1.b]). -/
  amortizacionDelInmueble : Centimos
  /-- Amortización del mobiliario y enseres cedidos ([RIRPF 14.2.b]). -/
  amortizacionDelMobiliario : Centimos
  /-- Rendimiento neto del capital inmobiliario del art. 23.1, antes de la reducción del art. 23.2
  ([LIRPF 23.1]). -/
  rendimientoNeto : Saldo
  /-- Reducción del art. 23.2 aplicada al rendimiento neto positivo ([LIRPF 23.2]). -/
  reduccionPorArrendamientoDeVivienda : Centimos
  /-- Rendimiento neto después de la reducción del art. 23.2 ([LIRPF 23.2]). -/
  rendimientoNetoReducido : Saldo
  /-- Exceso del número 1.º del propio período, que pasa a los cuatro ejercicios siguientes
  ([LIRPF 23.1.a.1.º]). -/
  excesoQuePasaAlEjercicioSiguiente : Centimos
  /-- Excesos pendientes al cierre, para el ejercicio siguiente ([LIRPF 23.1.a.1.º]). -/
  excesosPendientesAlCierre : ExcesosPendientes
  /-- Renta imputada por los días en que el inmueble queda a disposición del titular ([LIRPF 85.1]). -/
  rentaImputadaPorLosDiasVacios : Centimos
  /-- Renta total que el inmueble produce en el período: el rendimiento neto reducido más la renta
  imputada, que no soporta la reducción del art. 23.2. -/
  rentaTotalDelInmueble : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 23.1] [LIRPF 23.2] [LIRPF 85.1] Liquidación del inmueble: los rendimientos íntegros menos
los gastos del número 1.º dentro de su límite, los gastos restantes y las amortizaciones dan el
rendimiento neto; la reducción del art. 23.2 se aplica a ese neto cuando es positivo y el arrendamiento
es de vivienda; los días vacíos añaden la renta imputada del art. 85, que queda fuera de la
reducción. -/
def CasoDeArrendamiento.liquidar (k : CasoDeArrendamiento) (c : Criterios := {}) : Liquidacion :=
  let limite :=
    liquidarElLimiteDelPrimerNumero k.rentasCobradas (k.gastosDelPrimerNumero c) k.excesosPendientes c
  let gastosTotales : Centimos :=
    limite.deducido + k.gastosRestantes c + k.amortizacionDelInmueble c +
      k.amortizacionDelMobiliario c
  let neto : Saldo := (k.rentasCobradas : Saldo) - (gastosTotales : Saldo)
  let reduccion : Centimos := k.reduccionDelArticulo23punto2 neto c
  let netoReducido : Saldo := neto - (reduccion : Saldo)
  { rendimientosIntegros := k.rentasCobradas
    deducidoPorElPrimerNumero := limite.deducido
    gastosRestantes := k.gastosRestantes c
    amortizacionDelInmueble := k.amortizacionDelInmueble c
    amortizacionDelMobiliario := k.amortizacionDelMobiliario c
    rendimientoNeto := neto
    reduccionPorArrendamientoDeVivienda := reduccion
    rendimientoNetoReducido := netoReducido
    excesoQuePasaAlEjercicioSiguiente := limite.excesoNuevo
    excesosPendientesAlCierre := limite.pendientes
    rentaImputadaPorLosDiasVacios := k.rentaImputadaPorLosDiasVacios
    rentaTotalDelInmueble := netoReducido + (k.rentaImputadaPorLosDiasVacios : Saldo) }

/-! ## Casos reales completos

Los casos usan un piso de 210.000 euros de coste de adquisición satisfecho, 90.000 de valor catastral
con el 30 por ciento de suelo, un mobiliario de 6.000 euros al 10 por ciento en diez años, IBI de 420
euros, comunidad de 900, seguro de 180, formalización de 90, intereses de 2.400 y una reparación de
1.200 euros. -/

/-- [LIRPF 23.1] Piso alquilado 300 días de 2024 (año bisiesto) por 9.500 euros. -/
def pisoAlquiladoParteDelAnio : CasoDeArrendamiento where
  inmueble :=
    { costeDeAdquisicionSatisfecho := euros 210000
      valorCatastral := euros 90000
      porcentajeDelSueloCatastral := 3000 }
  mobiliario := [{ costeDeAdquisicion := euros 6000, coeficiente := 1000, vidaUtilEnAnios := 10 }]
  anio := 2024
  diasArrendados := 300
  rentasCobradas := euros 9500
  gastos :=
    { interesesYFinanciacion := euros 2400
      reparacionYConservacion := euros 1200
      tributosTasasYRecargos := euros 420
      comunidadYServicios := euros 900
      seguros := euros 180
      formalizacionYDefensaJuridica := euros 90 }

/-- [LIRPF 85.1] Los 66 días restantes de 2024 quedan a disposición del titular. -/
example : pisoAlquiladoParteDelAnio.diasVacios = 66 := by decide

/-- [LIRPF 85.1] Los 300 días arrendados no agotan el período de 2024. -/
example : ¬ EstaArrendadoTodoElPeriodo pisoAlquiladoParteDelAnio := by decide

/-- [LIRPF 85.1] Los 366 días de 2024 sí lo agotan. -/
example : EstaArrendadoTodoElPeriodo { pisoAlquiladoParteDelAnio with diasArrendados := 366 } := by
  decide

/-- [LIRPF 23.1.a] Los intereses y la reparación del período arrendado son 2.950,81 euros. -/
example : pisoAlquiladoParteDelAnio.gastosDelPrimerNumero = 295081 := by decide

/-- [LIRPF 23.1.a.2.º] [RIRPF 13.b)] [RIRPF 13.d)] [RIRPF 13.f)] [RIRPF 13.g)] El IBI, la comunidad,
el seguro y la formalización del período arrendado son 1.303,27 euros. -/
example : pisoAlquiladoParteDelAnio.gastosRestantes = 130327 := by decide

/-- [LIRPF 23.1.b] La amortización del inmueble de los 300 días es 3.614,75 euros sobre 4.410
anuales. -/
example : pisoAlquiladoParteDelAnio.amortizacionDelInmueble = 361475 := by decide

/-- [LIRPF 23.1.b] [RIRPF 14.2.b)] La amortización del mobiliario de los 300 días es 491,80 euros
sobre 600 anuales. -/
example : pisoAlquiladoParteDelAnio.amortizacionDelMobiliario = 49180 := by decide

/-- [LIRPF 85.1] Sin revisión catastral el tipo de imputación es el 2 por ciento. -/
example : pisoAlquiladoParteDelAnio.tipoDeImputacion = 200 := by decide

/-- [LIRPF 85.1] Con revisión catastral en los diez años anteriores el tipo es el 1,1 por ciento. -/
example : ({ pisoAlquiladoParteDelAnio with revisionCatastral := some 2020 }).tipoDeImputacion = 110 := by
  decide

/-- [LIRPF 85.1] Los 66 días vacíos imputan 324,59 euros al 2 por ciento sobre los 16.229,50 euros de
valor catastral prorrateado. -/
example : pisoAlquiladoParteDelAnio.rentaImputadaPorLosDiasVacios = 32459 := by decide

/-- [LIRPF 85.1] Con revisión catastral, los mismos 66 días imputan 178,52 euros al 1,1 por
ciento. -/
example : ({ pisoAlquiladoParteDelAnio with revisionCatastral := some 2020 }).rentaImputadaPorLosDiasVacios =
    17852 := by decide

/-- [LIRPF 23.1] [LIRPF 85.1] La liquidación del caso: 9.500 euros de rentas menos 8.360,63 de gastos
y amortizaciones dejan 1.139,37 euros de rendimiento neto, y los días vacíos añaden 324,59 euros de
renta imputada. -/
example : (pisoAlquiladoParteDelAnio.liquidar).rendimientoNeto = 113937 := by decide
example : (pisoAlquiladoParteDelAnio.liquidar).rentaTotalDelInmueble = 146396 := by decide

/-- [LIRPF 23.1.a)] [LIRPF 23.1.b)] Con el criterio contrario, sin prorratear los gastos ni las
amortizaciones por los días arrendados, los 9.500 euros no cubren el año entero de gastos
(3.600 + 1.590 euros) y amortizaciones (4.410 + 600) y el rendimiento neto pasa a ser negativo. -/
example : (pisoAlquiladoParteDelAnio.liquidar { prorratearLosGastosPorLosDiasArrendados := false }).rendimientoNeto =
    -70000 := by decide

/-- [LIRPF 23.1.a)] [LIRPF 85.1] Con el criterio contrario la renta total del inmueble es -375,41
euros: la imputación de los días vacíos no se altera, porque el art. 85.1 la prorratea por días con
independencia de cómo se deduzcan los gastos. -/
example : (pisoAlquiladoParteDelAnio.liquidar { prorratearLosGastosPorLosDiasArrendados := false }).rentaTotalDelInmueble =
    -37541 := by decide

/-- [LIRPF 23.2] [LIRPF DT38.2] El mismo piso arrendado como vivienda con un contrato de 2024 en el
que no concurren los supuestos de las letras a) a c) del art. 23.2 ni la prórroga tácita: la reducción
del 50 por ciento de los restantes casos. -/
def pisoAlquiladoComoVivienda : CasoDeArrendamiento :=
  { pisoAlquiladoParteDelAnio with
    arrendamientoDeVivienda :=
      some { fechaDeCelebracion := ⟨2024, 3, 1⟩, rentaInicial := euros 9500 } }

/-- [LIRPF 23.2] Sobre un neto positivo de 1.139,37 euros, el 50 por ciento son 569,68 euros de
reducción. -/
example : (pisoAlquiladoComoVivienda.liquidar).reduccionPorArrendamientoDeVivienda = 56968 := by
  decide

/-- [LIRPF 23.2] El rendimiento neto después de la reducción queda en 569,69 euros. -/
example : (pisoAlquiladoComoVivienda.liquidar).rendimientoNetoReducido = 56969 := by decide

/-- [LIRPF 23.2] [LIRPF 85.1] La renta total del inmueble suma al neto reducido la renta imputada
íntegra: la reducción del art. 23.2 no alcanza a los 324,59 euros del art. 85, que no son rendimiento
del capital inmobiliario. -/
example : (pisoAlquiladoComoVivienda.liquidar).rentaTotalDelInmueble = 89428 := by decide

/-- [LIRPF 23.2] Sin contrato de arrendamiento de vivienda no hay reducción: el caso por defecto sigue
en el neto del art. 23.1. -/
example : (pisoAlquiladoParteDelAnio.liquidar).reduccionPorArrendamientoDeVivienda = 0 := by decide
example : (pisoAlquiladoParteDelAnio.liquidar).rendimientoNetoReducido =
    (pisoAlquiladoParteDelAnio.liquidar).rendimientoNeto := by decide

/-- [LIRPF 23.1.a.1.º] El mismo piso alquilado todo 2025 con 5.000 euros de intereses y 800 de
reparaciones: los 5.800 euros de gastos del número 1.º solo caben hasta los 2.000 euros de rentas. -/
def pisoConExcesoDeIntereses : CasoDeArrendamiento where
  inmueble :=
    { costeDeAdquisicionSatisfecho := euros 210000
      valorCatastral := euros 90000
      porcentajeDelSueloCatastral := 3000 }
  anio := 2025
  diasArrendados := 365
  rentasCobradas := euros 2000
  gastos := { interesesYFinanciacion := euros 5000, reparacionYConservacion := euros 800 }

/-- [LIRPF 23.1.a.1.º] Se deducen los 2.000 euros íntegros de rentas y el rendimiento neto queda en
-4.410 euros: la amortización del inmueble no soporta el límite y no tiene rentas que la cubran. -/
example : (pisoConExcesoDeIntereses.liquidar).deducidoPorElPrimerNumero = euros 2000 := by decide
example : (pisoConExcesoDeIntereses.liquidar).rendimientoNeto = -441000 := by decide

/-- [LIRPF 23.1.a.1.º] El exceso de 3.800 euros pasa a los cuatro ejercicios siguientes. -/
example : (pisoConExcesoDeIntereses.liquidar).excesoQuePasaAlEjercicioSiguiente = euros 3800 := by
  decide

/-- [LIRPF 23.1.a.1.º] Los gastos del número 1.º de ese caso no caben en sus rentas: hay exceso. -/
example : ¬ CabeEnLosIntegros pisoConExcesoDeIntereses.rentasCobradas
    (pisoConExcesoDeIntereses.gastos.delPrimerNumero) {} := by decide

/-- [LIRPF 85.1] Al estar arrendado todo el año, el inmueble no deja días imputables. -/
example : (pisoConExcesoDeIntereses.liquidar).rentaImputadaPorLosDiasVacios = 0 := by decide

/-- [LIRPF 23.2] La reducción solo alcanza al rendimiento neto positivo: con el neto del art. 23.1 en
-4.410 euros no hay nada que reducir. -/
def pisoConPerdidaYContratoDeVivienda : CasoDeArrendamiento :=
  { pisoConExcesoDeIntereses with
    arrendamientoDeVivienda :=
      some { fechaDeCelebracion := ⟨2024, 3, 1⟩, rentaInicial := euros 2000 } }

example : (pisoConPerdidaYContratoDeVivienda.liquidar).reduccionPorArrendamientoDeVivienda = 0 := by
  decide

/-- [LIRPF 23.1.a.1.º] El ejercicio siguiente absorbe el exceso: con 10.000 euros de rentas y sin
gastos del número 1.º se deducen los 3.800 euros pendientes. -/
def pisoConExcesoAbsorbido : CasoDeArrendamiento where
  inmueble := pisoConExcesoDeIntereses.inmueble
  anio := 2026
  diasArrendados := 365
  rentasCobradas := euros 10000
  excesosPendientes := (pisoConExcesoDeIntereses.liquidar).excesosPendientesAlCierre

/-- [LIRPF 23.1.a.1.º] Con 10.000 euros de rentas se deducen los 3.800 de exceso y 4.410 de
amortización, de modo que el rendimiento neto es 1.790 euros. -/
example : (pisoConExcesoAbsorbido.liquidar).deducidoPorElPrimerNumero = euros 3800 := by decide
example : (pisoConExcesoAbsorbido.liquidar).rendimientoNeto = 179000 := by decide

/-- [LIRPF 23.1.a.1.º] Y ya no queda exceso que arrastrar. -/
example : (pisoConExcesoAbsorbido.liquidar).excesoQuePasaAlEjercicioSiguiente = 0 := by decide

/-- [LIRPF 23.1.a.1.º] Los pendientes al cierre del primer caso entran como el más reciente en el
segundo: la cadena conserva el exceso de 3.800 euros. -/
example : (pisoConExcesoDeIntereses.liquidar).excesosPendientesAlCierre =
    (⟨euros 3800, 0, 0, 0⟩ : ExcesosPendientes) := by decide
example : (pisoConExcesoAbsorbido.liquidar).excesosPendientesAlCierre =
    (⟨0, 0, 0, 0⟩ : ExcesosPendientes) := by decide

/-- [LIRPF 23.1] [LIRPF 85.1] El mismo piso alquilado 320 días de 2025 deja 45 días imputables por
el art. 85, con el 1,1 por ciento por la revisión catastral de 2016. -/
def pisoConDiasVaciosYRevision : CasoDeArrendamiento :=
  { pisoAlquiladoParteDelAnio with
    anio := 2025
    diasArrendados := 320
    revisionCatastral := some 2016 }

/-- [LIRPF 85.1] El período de 2025 tiene 365 días y quedan 45 vacíos. -/
example : pisoConDiasVaciosYRevision.diasVacios = 45 := by decide

/-- [LIRPF 85.1] La revisión catastral de 2016 está dentro de los diez años anteriores a 2025: el tipo
es el 1,1 por ciento. -/
example : pisoConDiasVaciosYRevision.tipoDeImputacion = 110 := by decide

/-- [LIRPF 85.1] Los 45 días vacíos imputan 122,05 euros: 90.000 euros de valor catastral por 45 de
365 días, al 1,1 por ciento. -/
example : pisoConDiasVaciosYRevision.rentaImputadaPorLosDiasVacios = 12205 := by decide

/-- [LIRPF 85.1] [LIRPF DA55] La revisión de 2014, fuera de los diez años anteriores a 2025 pero dentro
de la DA 55.ª para los períodos 2023 a 2026, también da el 1,1 por ciento. -/
example : ({ pisoConDiasVaciosYRevision with revisionCatastral := some 2014 }).tipoDeImputacion =
    110 := by decide

/-- [LIRPF 85.1] Sin revisión catastral los mismos 45 días imputan 221,91 euros al 2 por ciento. -/
example : ({ pisoConDiasVaciosYRevision with revisionCatastral := none }).rentaImputadaPorLosDiasVacios =
    22191 := by decide

/-- [LIRPF 23.1] Un piso vacío todo el año no genera rendimiento del capital, pero sí renta imputada
por el art. 85. -/
def pisoVacioTodoElAnio : CasoDeArrendamiento :=
  { pisoAlquiladoParteDelAnio with anio := 2025, diasArrendados := 0, rentasCobradas := 0 }

/-- [LIRPF 23.1] Sin días arrendados no hay rendimiento del capital: nada que deducir. -/
example : (pisoVacioTodoElAnio.liquidar).rendimientoNeto = 0 := by decide

/-- [LIRPF 85.1] Los 365 días vacíos imputan 180.000 céntimos al 2 por ciento. -/
example : (pisoVacioTodoElAnio.liquidar).rentaImputadaPorLosDiasVacios = 180000 := by decide

/-- [LIRPF 23.1.a.1.º] [LIRPF 23.1.b] La renta total del inmueble vacío es exactamente la renta
imputada del art. 85: sin rendimiento del capital no hay gasto que reste. -/
example : (pisoVacioTodoElAnio.liquidar).rentaTotalDelInmueble = 180000 := by decide

/-- [LIRPF 85.1] El mismo inmueble vacío en 2027 imputa 99.000 céntimos: con la escala del texto
consolidado los 90.000 euros de valor catastral caen en el primer tramo, al 1,1 por ciento. -/
example : ({ pisoVacioTodoElAnio with anio := 2027 }).rentaImputadaPorLosDiasVacios = 99000 := by
  decide

/-- [LIRPF 85.1] La escala del texto consolidado se aplica «a la suma de los valores catastrales de los
inmuebles»: dos pisos de 60.000 euros imputan 1.400 euros en 2027 (1.100 del primer tramo y el 1,5 por
ciento de los 20.000 restantes), y no los 1.320 que da aplicarla a cada uno por separado. -/
example :
    CapitalInmobiliario.rentaImputadaConjunta
      [ { clase := .urbano, valorCatastral := some (euros 60000), diasDePosesionEnElPeriodo := 365 }
      , { clase := .urbano, valorCatastral := some (euros 60000), diasDePosesionEnElPeriodo := 365 } ]
      2027 none = euros 1400 := by decide

example : CapitalInmobiliario.imputacionPorEscala (euros 60000) +
    CapitalInmobiliario.imputacionPorEscala (euros 60000) = euros 1320 := by
  decide

/-- [LIRPF 85.1] [LIRPF 23.1] Piso comprado el 1 de julio de 2025 y alquilado desde el 1 de agosto:
184 días de posesión, 153 arrendados y 31 vacíos. -/
def pisoCompradoEnJulio : CasoDeArrendamiento :=
  { pisoAlquiladoParteDelAnio with
    anio := 2025
    diasDePosesionEnElPeriodo := some 184
    diasArrendados := 153 }

/-- [LIRPF 85.1] El inmueble pertenece al contribuyente 184 días de 2025. -/
example : pisoCompradoEnJulio.diasDePosesion = 184 := by decide

/-- [LIRPF 85.1] Los 31 días de julio, anteriores al alquiler, quedan a disposición del titular. -/
example : pisoCompradoEnJulio.diasVacios = 31 := by decide

/-- [LIRPF 85.1] La imputación alcanza solo a esos 31 días: 152,87 euros al 2 por ciento, y no a los
212 días que saldrían de descontar los arrendados de los 365 del período. -/
example : pisoCompradoEnJulio.rentaImputadaPorLosDiasVacios = 15287 := by decide

/-- [LIRPF 23.1.b)] Con el criterio contrario, la amortización del inmueble se prorratea por los días
de posesión y no por el año entero: 2.223,12 euros y no 4.410, porque el piso solo fue del
contribuyente 184 días. -/
example : (pisoCompradoEnJulio.liquidar { prorratearLosGastosPorLosDiasArrendados := false }).amortizacionDelInmueble =
    222312 := by decide

/-! ## Propuestas para el núcleo

`esBisiesto`, `diasDelPeriodo` y `prorratearPorLosDias` son utilidades de
`LeyEspanola/IRPF/Tipos.lean`, junto a `aplicarPB` y `minCentimos`: el prorrateo por días del art. 85
aparece ya en `LeyEspanola.IRPF.CapitalInmobiliario.prorratearPorDias`, que divide siempre entre 365 y
no distingue el año bisiesto, y este módulo necesita la versión con 365 o 366. Conviene una sola
definición en `Tipos` con el año del período como parámetro, y que `CapitalInmobiliario` la use.
`aplicarPB_diez` (`aplicarPB coste 1000 = coste / 10`), que hace falta para el coeficiente del
mobiliario, es una propiedad de `aplicarPB` y debería vivir también en `Tipos`.

`CapitalInmobiliario.Gasto` es el catálogo de gastos del art. 23.1, y este módulo necesita además las
letras d), f) y g) del art. 13 del Reglamento (formalización y defensa jurídica, seguros y comunidad o
suministros), que su enumeración no tiene. Conviene ampliarlo con esas tres ramas —y con el prorrateo
por días— para que `GastosDelInmueble` y sus funciones de deducibilidad (`tributosDeducibles`,
`saldosDeducibles`, `delPrimerNumero`, `restantes`) sean una sola definición compartida en lugar de
dos catálogos paralelos. Lo mismo vale para `liquidar`, que rehace la resta de
`CapitalInmobiliario.rendimientoNetoDel23punto1` porque aquel no prorratea por días ni recibe las
amortizaciones del caso, y para `BienMobiliario.amortizacionAnual`, que reimplementa la rama del
coeficiente de `Reglamento.amortizacionDeMobiliario`: conviene una sola función que reciba el
coeficiente y los años de vida útil. Lo mismo con `DatosDelInmueble.amortizacionAnual`, que combina la
base de `Reglamento.InmuebleCedido` con el porcentaje declarado y con la amortización acumulada, dos
datos que `InmuebleCedido` no tiene. -/

end LeyEspanola.IRPF.ArrendamientoDetallado
