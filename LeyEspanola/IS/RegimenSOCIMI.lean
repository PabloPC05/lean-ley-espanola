import LeyEspanola.IS.Tipos

/-!
# SOCIMI: el régimen fiscal especial de las sociedades anónimas cotizadas de inversión inmobiliaria

Formaliza la **Ley 11/2009, de 26 de octubre, por la que se regulan las Sociedades Anónimas Cotizadas
de Inversión en el Mercado Inmobiliario** (BOE-A-2009-17000, texto consolidado a 8/10/2026, que
incorpora la redacción del art. 9 dada por el Real Decreto-ley 29/2026, de 6 de octubre) sobre el
texto de `fuentes/es/BOE-A-2009-17000.md`.

Se formaliza:
* el objeto social de las SOCIMI y las clases de activo que lo integran, con las dos exclusiones del
  concepto de bien inmueble —inmuebles de características especiales y cedidos en arrendamiento
  financiero— ([SOCIMI 2.1], [SOCIMI 2.2], [SOCIMI 2.3]), el título de tenencia admisible
  ([SOCIMI 2.4]), la contabilización separada ([SOCIMI 2.5]) y el límite de las actividades
  accesorias, menos del 20 por ciento de las rentas ([SOCIMI 2.6]), que forma parte de los requisitos del
  régimen;
* los requisitos de inversión: el **80 por ciento** del valor del activo en inmuebles urbanos
  arrendados, terrenos para promoción y participaciones del art. 2.1 ([SOCIMI 3.1]) y el **80 por
  ciento** de las rentas del período ([SOCIMI 3.2]); y el plazo de permanencia de **tres años**, con
  la suma del tiempo ofrecido en arrendamiento hasta un año ([SOCIMI 3.3]);
* la negociación ininterrumpida en mercado regulado o sistema multilateral y el carácter nominativo
  de las acciones ([SOCIMI 4]);
* el capital social mínimo de **5.000.000 de euros**, la tasación de las aportaciones no dinerarias,
  la clase única de acciones y la denominación ([SOCIMI 5.1] a [SOCIMI 5.4]);
* la obligación de distribuir, letra por letra y con su propio importe: el **100 por 100** de los
  beneficios procedentes de dividendos ([SOCIMI 6.1.a]); al menos el **50 por ciento** de los derivados
  de la transmisión, con la reinversión de tres años de lo no distribuido y la exclusión de la parte
  imputable a ejercicios sin el régimen ([SOCIMI 6.1.b]); y al menos el **80 por ciento** del resto
  ([SOCIMI 6.1.c]); con los plazos de seis meses para el acuerdo y de un mes para el pago
  ([SOCIMI 6.1, párrafo final]); la distribución con cargo a reservas ([SOCIMI 6.2]) y el tope del
  **20 por ciento** de la reserva legal ([SOCIMI 6.3]);
* la opción y la renuncia, con el plazo de comunicación de tres meses ([SOCIMI 8.1]), la vigencia del
  régimen hasta la renuncia ([SOCIMI 8.2]) y la incompatibilidad con los regímenes del Título VII
  ([SOCIMI 8.3]);
* el **tipo de gravamen del cero por ciento** en el Impuesto sobre Sociedades, la no aplicación del
  art. 25 ni de las deducciones y bonificaciones de los capítulos II a IV del Título VI, y la
  regularización por incumplimiento del plazo de permanencia ([SOCIMI 9.1]);
* el **gravamen especial del 19 por ciento** sobre el importe íntegro de los dividendos de los socios
  con participación igual o superior al **5 por ciento** cuyos dividendos estén exentos o tributen por
  debajo del **10 por ciento**, con su devengo y plazo de ingreso, la exclusión de la entidad acogida
  y la de la entidad no residente del art. 2.1.b) ([SOCIMI 9.2], [SOCIMI 9.3]), y la sujeción a retención
  de los dividendos con la excepción de las entidades que reúnen los requisitos de la Ley
  ([SOCIMI 9.6]);
* el **gravamen especial del 15 por ciento** sobre los beneficios no distribuidos que procedan de
  rentas no gravadas al tipo general y no acogidas al período de reinversión, elevado al **25 por
  ciento** cuando derivan del arrendamiento de vivienda, con las reducciones del 50 y del 100 por
  ciento del parque de vivienda asequible, que solo alcanzan a ese tramo del 25 por ciento ([SOCIMI 9.4],
  [SOCIMI 9.5]) y los umbrales transitorios del
  60 por ciento de los períodos iniciados en 2026 no concluidos a la entrada en vigor del Real
  Decreto-ley 29/2026 y del 70 por ciento de los iniciados en 2027 ([SOCIMI DT4.1], [SOCIMI DT4.2]);
* el régimen de los socios: la exclusión de la exención del art. 21 de la Ley 27/2014 para los
  perceptores del Impuesto sobre Sociedades y del Impuesto sobre la Renta de no Residentes con
  establecimiento permanente, la remisión a la Ley 35/2006 y al texto refundido de la Ley del
  Impuesto sobre la Renta de no Residentes ([SOCIMI 10.1], [SOCIMI 10.2]), y la notificación del
  art. 10.3 con su presunción ([SOCIMI 10.3]);
* las obligaciones de información: las ocho letras del apartado de la memoria ([SOCIMI 11.1]), su
  mantenimiento mientras existan reservas ([SOCIMI 11.2]), la información detallada a requerimiento
  ([SOCIMI 11.3]) y el régimen sancionador del incumplimiento: **1.500 euros** por dato y **15.000
  euros** por conjunto de datos de las letras a) a d), **3.000 euros** por dato o conjunto de las letras
  e) a h) y **30.000 euros** por no aportar la información detallada del apartado 3 ([SOCIMI 11.4]);
* el régimen de entrada y salida: los ajustes, las bases negativas y las deducciones pendientes al tipo
  general ([SOCIMI 12.1.a], [SOCIMI 12.1.b], [SOCIMI 12.1.d]), la imputación lineal de la renta de la
  transmisión ([SOCIMI 12.1.c], [SOCIMI 12.2]) y la presunción de motivo económico válido
  ([SOCIMI 12.3]);
* las causas de pérdida del régimen, sus dos subsanaciones, la excepción del plazo de permanencia y
  la espera de tres años para volver a optar ([SOCIMI 13]);
* la opción sin requisitos de la disposición transitoria primera, el período de arrendamiento
  reducido de la disposición transitoria segunda y los umbrales de la disposición transitoria cuarta.

No formalizado:
- [SOCIMI 1.2] no formalizado: se remite al Texto Refundido de la Ley de Sociedades Anónimas y a la
  Ley 24/1988, del Mercado de Valores, sin fijar ninguna regla propia.
- [SOCIMI 8.4] no formalizado: se remite a las normas tributarias generales —texto refundido del Impuesto
  sobre Sociedades, del Impuesto sobre la Renta de no Residentes y Ley 35/2006— para lo no previsto en la
  Ley; es una cláusula de supletoriedad, no una regla de conducta propia.
- [SOCIMI DT3] no formalizado: fija la aplicación temporal de la modificación del art. 108 de la Ley
  24/1988, del Mercado de Valores, a las adquisiciones y transmisiones cuyo devengo se produzca desde el 29
  de marzo de 2009; es derecho transitorio del Impuesto sobre Transmisiones Patrimoniales, ajeno al régimen
  de las SOCIMI.
- [SOCIMI DA1] no formalizado: habilita la transformación entre SOCIMI e instituciones de inversión
  colectiva inmobiliaria remitiéndose a la normativa societaria y al art. 25.3 de la Ley 35/2003, sin
  requisito propio que comprobar.
- [SOCIMI DA2] no formalizado: manda al Gobierno aprobar un reglamento sobre el término «obras
  análogas» del Impuesto sobre el Valor Añadido; es un mandato de desarrollo, no una regla.
- [SOCIMI DA3] no formalizado: encomienda al Gobierno analizar la adecuación del art. 108 de la Ley
  24/1988 a la normativa europea; no impone un resultado comprobable.
- [SOCIMI DA4] no formalizado: amplía a 9.000 millones de euros la cobertura por cuenta del Estado a
  través de CESCE en el ejercicio 2009; es un límite presupuestario ajeno al régimen de las SOCIMI.
- [SOCIMI 7] no formalizado: está derogado por la disposición final 8.6 de la Ley 16/2012.
- [SOCIMI DD] no formalizado: deroga la disposición adicional sexta bis de la Ley 54/1997 y las
  normas de igual o inferior rango que se opongan a esta Ley; no contiene regla de conducta.
- [SOCIMI DF1] no formalizado: modifica el texto refundido de la Ley del Impuesto sobre Sociedades de 2004
  (Real Decreto Legislativo 4/2004); la modificación se agota en esa norma y no fija ninguna regla que el
  régimen de las SOCIMI necesite comprobar.
- [SOCIMI DF2] no formalizado: modifica el texto refundido de la Ley del Impuesto sobre Transmisiones
  Patrimoniales y Actos Jurídicos Documentados (Real Decreto Legislativo 1/1993); su contenido vive en esa
  norma, ajena al régimen de las SOCIMI.
- [SOCIMI DF3] no formalizado: modifica la Ley 37/1992, del Impuesto sobre el Valor Añadido; su contenido vive
  en esa norma, ajena al régimen de las SOCIMI.
- [SOCIMI DF4] no formalizado: modifica la Ley 20/1991, de aspectos fiscales del Régimen Económico Fiscal de
  Canarias; su contenido vive en esa norma, ajena al régimen de las SOCIMI.
- [SOCIMI DF5] no formalizado: modifica la Ley 35/2003, de Instituciones de Inversión Colectiva; su contenido
  vive en esa norma, ajena al régimen de las SOCIMI.
- [SOCIMI DF6] no formalizado: modifica la Ley 24/1988, del Mercado de Valores; su contenido vive en esa norma,
  ajena al régimen de las SOCIMI.
- [SOCIMI DF7] no formalizado: modifica la Ley 35/2006, del Impuesto sobre la Renta de las Personas Físicas, y
  las Leyes de los Impuestos sobre Sociedades y sobre la Renta de no Residentes; su contenido vive en esas
  normas, ajenas al régimen de las SOCIMI.
- [SOCIMI DF8] no formalizado: modifica la Ley 38/1992, de Impuestos Especiales; su contenido vive en esa norma,
  ajena al régimen de las SOCIMI.
- [SOCIMI DF9] no formalizado: modifica la Ley 25/1964, sobre Energía Nuclear, y la Ley 54/1997, del Sector
  Eléctrico; su contenido vive en esas normas, ajenas al régimen de las SOCIMI.
- [SOCIMI DF10] no formalizado: título competencial (art. 149.1.6.ª, 8.ª, 11.ª, 13.ª, 14.ª y 25.ª de
  la Constitución); enuncia el título sin regla de conducta.
- [SOCIMI DF11] no formalizado: habilita al Gobierno para desarrollar reglamentariamente la Ley; es
  una habilitación, no una regla.
- [SOCIMI DF12] no formalizado: fija la entrada en vigor el día siguiente al de su publicación, el 28 de octubre
  de 2009; el módulo no modela ese tránsito porque todos los períodos de sus comprobaciones están ya sujetos a
  la Ley y el precepto no condiciona ninguna de sus reglas.

Simplificaciones:
* Los importes se llevan en céntimos de euro y los tipos en puntos básicos, como en el resto del
  módulo del Impuesto sobre Sociedades; los porcentajes del texto se aplican truncando al céntimo
  inferior con `aplicarPuntosBasicos`.
  Caso: un dividendo de 1.000.000 de euros sometido al gravamen del 19 por ciento da 190.000 euros
  exactos, y uno de un céntimo de euro da cero, porque los 0,19 céntimos que le corresponden se truncan.
  Fuente: art. 9.2 de la Ley 11/2009 (BOE-A-2009-17000), «gravamen especial del 19 por ciento sobre
  el importe íntegro»; el truncado es la convención de `IS/Tipos.lean`, no del texto.
* Los plazos se cuentan en meses enteros, no en días: el texto habla de «seis meses», «un mes» y
  «tres años», y el modelo no convierte meses en días.
  Caso: un acuerdo de distribución adoptado cinco meses después de la conclusión del ejercicio está en
  plazo y uno adoptado siete meses después no lo está.
  Fuente: art. 6.1, párrafo final, de la Ley 11/2009: «debiéndose acordar su distribución dentro de
  los seis meses posteriores a la conclusión de cada ejercicio».
* Las remisiones del texto a otras leyes se modelan como remisión, no como cálculo: el módulo importa solo
  `IS/Tipos`, así que `NormaAplicable` dice qué norma rige el dividendo y la renta del socio —el art. 21 de la
  Ley 27/2014, los arts. 25.1.a) y 37.1.a) de la Ley 35/2006 o los arts. 14.1.i), 24.1 y 31 del texto refundido
  de la Ley del Impuesto sobre la Renta de no Residentes— sin reproducir el cálculo de esa norma, y la
  regularización del art. 9.1 se queda en las rentas afectadas y el tipo general, sin los términos del art.
  137.3 del texto refundido de 2004, que no está en `fuentes/`. Cada una de esas remisiones lleva su marca
  `-- ENLACE`.
  Caso: el dividendo de un socio persona física se declara por el art. 25.1.a) de la Ley 35/2006 y no por la
  exención del art. 21 de la Ley 27/2014; el módulo responde con la norma aplicable, no con la cuota que esa
  norma produzca.
  Fuente: arts. 10.1 y 10.2 de la Ley 11/2009 (BOE-A-2009-17000) y art. 9.1, párrafo 6.º, de la misma Ley; el
  art. 21 de la Ley 27/2014 en `IS/ValoracionYExencionParticipaciones.lean`, el 25.1.a) en
  `IRPF/CapitalMobiliario.lean`, el 37.1.a) en `IRPF/GananciasPatrimoniales.lean` y los arts. 14.1.i), 24 y 31
  del texto refundido en `IRNR/NoResidentes.lean`.
Interpretaciones:
* Los arts. 3.1 y 3.2 miden el porcentaje sobre un valor y unas rentas que han de existir: el modelo exige que
  el activo computable y las rentas computables sean positivos. El texto no dice qué ocurre con una sociedad
  sin activo o sin rentas en el período, y sin esa condición el porcentaje se cumpliría por vacuidad (cero sobre
  cero), de modo que la sociedad incumpliría o cumpliría el requisito por no tener nada que medir. Se adopta la
  lectura de que el porcentaje presupone la magnitud sobre la que se calcula, que es la misma que el módulo de
  la Constitución aplica al quórum y a las mayorías.
  Caso: una SOCIMI que en el período no tiene ninguna renta incumple el art. 3.2 y, declarada la causa del
  art. 13.e) sin reponerla, pierde el régimen; una que ingresa un euro de arrendamiento a un no vinculado y nada
  más lo cumple.
  Fuente: art. 3.1 («deberán tener invertido, al menos, el 80 por ciento del valor del activo») y art. 3.2 («al
  menos el 80 por ciento de las rentas del período impositivo ... deberá provenir»), que presuponen un activo y
  unas rentas; el mismo criterio de existencia de la magnitud en `Nucleo/Votacion.lean` (una Cámara sin miembros
  no alcanza ninguna mayoría).
* El art. 3.2.a) se formaliza con la distinción entre arrendatarios vinculados y no vinculados; el art. 42 del
  Código de Comercio se recibe como un dato (el campo `deInmueblesAfectosVinculados`) y no se reproduce su
  casuística.
  Caso: una sociedad que ingresa 1.000 euros de un arrendatario vinculado y otros 1.000 de uno no vinculado
  no alcanza el 80 por ciento de rentas del objeto social principal, porque solo computa el segundo millar.
  Fuente: art. 3.2.a) de la Ley 11/2009, que exige que las rentas provengan de «personas o entidades respecto
  de las cuales no se produzca alguna de las circunstancias establecidas en el artículo 42 del Código de
  Comercio».
* El intercambio efectivo de información tributaria se lleva en un solo dato, aunque el texto lo exige dos
  veces: como residencia de la entidad no residente (art. 2.2) y como condición del país en que están situados
  los inmuebles que se computan (art. 3.1, párrafo 4.º). El modelo no distingue ambos países porque el precepto
  no hace depender nada de que coincidan.
  Caso: una entidad no residente en un país con intercambio efectivo de información y con inmuebles de
  naturaleza análoga en otro país con intercambio efectivo de información es admisible con el único dato, sin
  que el modelo compruebe la coincidencia de los dos territorios.
  Fuente: art. 2.2 y art. 3.1, párrafo 4.º, de la Ley 11/2009.
* La fecha de constitución, los balances trimestrales y el valor de mercado del art. 3.1 no se
  modelan: el activo se recibe ya valorado, porque el precepto admite dos criterios de valoración
  —contable o de mercado— y ninguno cambia el cociente que se comprueba.
  Caso: un activo de 1.000.000 de euros con 800.000 invertidos cumple el 80 por ciento con los dos
  criterios de valoración, porque el cociente es el mismo.
  Fuente: art. 3.1, párrafo 3.º, de la Ley 11/2009: «pudiendo optar la sociedad para calcular dicho
  valor por sustituir el valor contable por el de mercado».
-/

namespace LeyEspanola.IS.RegimenSOCIMI

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 3.1, párrafo 4.º: «A estos efectos no se computarán, en su caso, el dinero o derechos de
  crédito procedente de la transmisión de dichos inmuebles o participaciones que se haya realizado en
  el mismo ejercicio o anteriores». `true` = ese dinero sale también del denominador, es decir, del
  «valor del activo» sobre el que se mide el 80 por ciento (lectura adoptada, porque el párrafo
  describe cómo se determina el valor del activo y no qué partidas son inversión); `false` = el
  precepto solo aclara que ese dinero no es activo invertido y el denominador sigue siendo el activo
  íntegro, que es lo que favorece al sujeto pasivo.
  Caso: una SOCIMI con un inmueble de 700.000 euros y 300.000 euros en efectivo procedentes de la
  venta de otro inmueble del ejercicio cumple el 80 por ciento con `true` (700.000 sobre 700.000) y no
  lo cumple con `false` (700.000 sobre 1.000.000).
  Fuente: art. 3.1, párrafos 3.º y 4.º, de la Ley 11/2009 (BOE-A-2009-17000), y el art. 6.1.b), que es
  el que acota el «plazo de reinversión» al que el párrafo se remite. -/
  elDineroDeLasTransmisionesSaleDelActivo : Bool := true
  /-- Art. 6.1, letra c): la obligación es distribuir «al menos el 80 por ciento del resto de los
  beneficios obtenidos», después de que la letra b) imponga distribuir «al menos el 50 por ciento» de
  los beneficios de transmisión. `true` = el «resto» es el beneficio que no procede ni de dividendos
  ni de transmisiones, clasificado por su origen (lectura adoptada); `false` = el «resto» es lo que
  aritméticamente queda después de descontar lo que las letras a) y b) mandan distribuir.
  Caso: con 1.000 euros de beneficios de transmisión y 1.000 del resto, y ningún dividendo, la
  distribución mínima es de 1.300 euros con `true` (500 y 800) y de 1.700 euros con `false` (500 y el
  80 por ciento de los 1.500 que quedan).
  Fuente: art. 6.1, letras a) a c), de la Ley 11/2009, y el art. 11.1.g), que identifica el activo del
  80 por ciento por su pertenencia al objeto social y no por un saldo. -/
  elRestoSeClasificaPorSuOrigen : Bool := true
  /-- Art. 8.1: la opción «deberá comunicarse ... antes de los tres últimos meses previos a la
  conclusión del período impositivo». `false` = la comunicación debe ser anterior en sentido estricto,
  de modo que presentarla justo tres meses antes llega tarde (lectura adoptada: «antes de los tres
  últimos meses» delimita un intervalo que empieza en el tercer mes); `true` = basta con que se
  presente tres meses antes, porque «antes de» se lee como «no después de».
  Caso: una comunicación presentada exactamente tres meses antes de la conclusión impide aplicar el
  régimen con `false` y lo permite con `true`.
  Fuente: art. 8.1, párrafo 2.º, de la Ley 11/2009: «antes de los tres últimos meses previos a la
  conclusión del período impositivo. La comunicación realizada fuera de este plazo impedirá aplicar
  este régimen fiscal en dicho período impositivo». -/
  laComunicacionTresMesesAntesEstaEnPlazo : Bool := false
  /-- Art. 9.4, párrafo 2.º: «El gravamen especial previsto en el párrafo anterior será del 25 % cuando el
  importe de los beneficios obtenidos en el ejercicio que no sea objeto de distribución derive del
  ejercicio de la actividad de arrendamiento de viviendas». `false` = el 25 por ciento alcanza solo a la
  parte del beneficio no distribuido que deriva de ese arrendamiento, y el resto sigue al 15 (lectura
  adoptada, porque el párrafo 1.º grava «en la parte que proceda» y la reducción del apartado 5 se mide
  sobre el parque de viviendas); `true` = alcanza a todo el importe no distribuido en cuanto derive en
  parte de vivienda.
  Caso: con 100.000 euros no distribuidos de los que 40.000 derivan del arrendamiento de vivienda, la
  cuota es de 19.000 euros con `false` (9.000 al 15 por ciento sobre los 60.000 restantes y 10.000 al 25
  sobre los 40.000) y de 25.000 con `true`.
  Fuente: art. 9.4, párrafos 1.º y 2.º, y art. 9.5 de la Ley 11/2009 (BOE-A-2009-17000), este último en
  la redacción del Real Decreto-ley 29/2026, de 6 de octubre. -/
  elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido : Bool := false
  deriving Repr, DecidableEq

/-! ## Constantes del régimen -/

/-- [SOCIMI 5.1] Capital social mínimo: 5 millones de euros. -/
def capitalSocialMinimo : Centimos := euros 5000000

/-- [SOCIMI 3.1] Porcentaje mínimo del valor del activo que debe estar invertido: 80 por ciento. -/
def porcentajeMinimoDeInversion : PuntosBasicos := 8000

/-- [SOCIMI 3.2] Porcentaje mínimo de rentas del objeto social principal: 80 por ciento. -/
def porcentajeMinimoDeRentas : PuntosBasicos := 8000

/-- [SOCIMI 2.6] Tope de las rentas de las actividades accesorias: menos del 20 por ciento. -/
def topeDeLasRentasAccesorias : PuntosBasicos := 2000

/-- [SOCIMI 3.3] Plazo de permanencia de los inmuebles y de las participaciones: tres años. -/
def mesesDePermanenciaMinima : Nat := 36

/-- [SOCIMI 3.3, párrafo 2.º] Tope del tiempo ofrecido en arrendamiento que se suma al arrendado: un
año. -/
def mesesMaximosOfrecidoEnArrendamiento : Nat := 12

/-- [SOCIMI 3.3] Plazo para iniciar la promoción de los terrenos adquiridos: tres años. -/
def mesesParaIniciarLaPromocion : Nat := 36

/-- [SOCIMI 6.1, párrafo final] Plazo para acordar la distribución: seis meses desde la conclusión del
ejercicio. -/
def mesesParaAcordarLaDistribucion : Nat := 6

/-- [SOCIMI 6.1, párrafo final] Plazo para pagar el dividendo: un mes desde el acuerdo. -/
def mesesParaPagarElDividendo : Nat := 1

/-- [SOCIMI 6.1.b)] Plazo para reinvertir los beneficios de transmisión no distribuidos: tres años. -/
def mesesDeReinversion : Nat := 36

/-- [SOCIMI 6.1.a)] Porcentaje de los beneficios procedentes de dividendos que se distribuye: el 100
por 100. -/
def porcentajeDeLosBeneficiosDeDividendos : PuntosBasicos := 10000

/-- [SOCIMI 6.1.b)] Porcentaje mínimo de los beneficios de transmisión que se distribuye: el 50 por
ciento. -/
def porcentajeDeLosBeneficiosDeTransmision : PuntosBasicos := 5000

/-- [SOCIMI 6.1.c)] Porcentaje mínimo del resto de los beneficios que se distribuye: el 80 por
ciento. -/
def porcentajeDelRestoDeLosBeneficios : PuntosBasicos := 8000

/-- [SOCIMI 6.3] Tope de la reserva legal: 20 por ciento del capital social. -/
def topeDeLaReservaLegal : PuntosBasicos := 2000

/-- [SOCIMI 9.1] Tipo de gravamen del Impuesto sobre Sociedades de las entidades acogidas: cero. -/
def tipoDeGravamenSocimi : PuntosBasicos := 0

/-- [SOCIMI 9.2] Tipo del gravamen especial sobre los dividendos: 19 por ciento. -/
def tipoDelGravamenEspecialSobreDividendos : PuntosBasicos := 1900

/-- [SOCIMI 9.2] Participación del socio que activa el gravamen especial: 5 por ciento. -/
def umbralDeParticipacionDelGravamen : PuntosBasicos := 500

/-- [SOCIMI 9.2] Tipo de gravamen del socio por debajo del cual se activa el gravamen especial: 10
por ciento. -/
def tipoMinimoDelSocioEnElGravamen : PuntosBasicos := 1000

/-- [SOCIMI 9.4] Tipo del gravamen especial sobre los beneficios no distribuidos: 15 por ciento. -/
def tipoDelGravamenSobreBeneficiosNoDistribuidos : PuntosBasicos := 1500

/-- [SOCIMI 9.4, párrafo 2.º] Tipo del gravamen sobre los beneficios no distribuidos que derivan del
arrendamiento de vivienda: 25 por ciento. -/
def tipoDelGravamenSobreBeneficiosDeVivienda : PuntosBasicos := 2500

/-- [SOCIMI 9.5] Reducción del gravamen cuando el parque asequible supera el umbral: 50 por ciento. -/
def reduccionDelGravamenPorParqueAsequible : PuntosBasicos := 5000

/-- [SOCIMI 9.5] Reducción del gravamen cuando además se reinvierte en vivienda asequible: 100 por
ciento. -/
def reduccionTotalDelGravamenPorParqueAsequible : PuntosBasicos := 10000

/-- [SOCIMI DT4.1] Umbral del parque asequible en los períodos iniciados en 2026: más del 60 por
ciento. -/
def umbralDelParqueAsequibleEn2026 : PuntosBasicos := 6000

/-- [SOCIMI DT4.2] Umbral del parque asequible en los períodos iniciados en 2027: más del 70 por
ciento. -/
def umbralDelParqueAsequibleEn2027 : PuntosBasicos := 7000

/-- [SOCIMI 9.5] Umbral general del parque asequible: más del 80 por ciento. -/
def umbralDelParqueAsequibleGeneral : PuntosBasicos := 8000

/-- [SOCIMI 9.5] Plazo para reinvertir en vivienda asequible: tres años. -/
def mesesParaReinvertirEnViviendaAsequible : Nat := 36

/-- [SOCIMI 11.4.a)] Sanción por cada dato de las letras a) a d): 1.500 euros. -/
def sancionPorDatoDeLasLetrasADeD : Centimos := euros 1500

/-- [SOCIMI 11.4.a)] Sanción por cada conjunto de datos de las letras a) a d): 15.000 euros. -/
def sancionPorConjuntoDeLasLetrasADeD : Centimos := euros 15000

/-- [SOCIMI 11.4.b)] Sanción por cada dato o conjunto de datos de las letras e) a h): 3.000 euros. -/
def sancionPorDatoDeLasLetrasEaH : Centimos := euros 3000

/-- [SOCIMI 11.4.c)] Sanción por el incumplimiento de la obligación del art. 11.3: 30.000 euros. -/
def sancionPorNoAportarLaInformacionDetallada : Centimos := euros 30000

/-- [SOCIMI 13, párrafo final] Espera para volver a optar por el régimen: tres años desde la
conclusión del último período en que se aplicó. -/
def aniosDeEsperaParaVolverAOptar : Nat := 3

/-- [LIS 29.1] Tipo general del Impuesto sobre Sociedades, al que vuelve la entidad que pierde el
régimen ([SOCIMI 13]). -/
def tipoGeneralDelImpuestoSobreSociedades : PuntosBasicos := 2500

/-! ## Aritmética de los porcentajes

`omega` no reconoce los átomos cuyo tipo es el abreviatura `Centimos`, así que las relaciones entre
porcentajes se demuestran una vez sobre `Nat` y las declaraciones del régimen las aplican. -/

/-- El 100 por ciento de un importe es el importe: es lo que permite comparar la cuota sin reducción del
apartado 5 con la del 9.4. -/
theorem aplicarPuntosBasicos_cienPorCiento (x : Centimos) : aplicarPuntosBasicos x 10000 = x := by
  unfold aplicarPuntosBasicos
  rw [Nat.mul_comm x 10000]
  exact Nat.mul_div_right x (by decide : 0 < 10000)

/-- De `4 * v ≤ 5 * i` se sigue `8000 * v ≤ 10000 * i`: cuatro quintos son el 80 por ciento. -/
theorem ochoMil_de_cuatroQuintos (v i : Nat) (h : 4 * v ≤ 5 * i) : 8000 * v ≤ 10000 * i := by
  omega

/-- De `8000 * v ≤ 10000 * i` se sigue `4 * v ≤ 5 * i`. -/
theorem cuatroQuintos_de_ochoMil (v i : Nat) (h : 8000 * v ≤ 10000 * i) : 4 * v ≤ 5 * i := by
  omega

/-- Un múltiplo por una constante no nula que no supera cero deja el otro factor en cero. -/
theorem eq_zero_of_mul_le_zero (k x : Nat) (hk : k ≠ 0) (h : k * x ≤ 0) : x = 0 := by
  have h0 : k * x = 0 := Nat.le_zero.mp h
  rcases Nat.mul_eq_zero.mp h0 with h1 | h2
  · exact absurd h1 hk
  · exact h2

/-- La base de rentas del art. 3.2 es el total menos las rentas de transmisión. -/
theorem resta_de_laTransmision (a v b c t : Nat) : a + v + b + c = (a + v + b + t + c) - t := by omega

/-- Rentas accesorias que superan el 20 por ciento del total no dejan alcanzar el 80 por ciento. -/
theorem noSeAlcanzaElOchenta_siLasAccesoriasSuperanElVeinte (a v b c t : Nat)
    (h : a + v + b + t + c < 5 * c) : ¬ 8000 * (a + v + b + c) ≤ 10000 * (a + b) := by
  omega

/-- El 80 por ciento de las rentas computables deja las accesorias en el 20 por ciento del total. -/
theorem lasAccesoriasEnElVeinte_deOchoMil (a v b c t : Nat)
    (h : 8000 * (a + v + b + c) ≤ 10000 * (a + b)) : 5 * c ≤ a + v + b + t + c := by
  omega

/-! ## Objeto social y concepto de bien inmueble (arts. 1 y 2) -/

/-- [SOCIMI 2.1] Clases de activo del objeto social principal, con las partidas excluidas del concepto
de bien inmueble por el art. 2.3 y el resto del activo. -/
inductive ClaseDeActivo where
  /-- [SOCIMI 2.1.a)] Inmueble urbano adquirido o promovido para su arrendamiento. -/
  | inmuebleUrbanoParaArrendamiento
  /-- [SOCIMI 3.1] Terreno cuya promoción se inicia dentro de los tres años siguientes a su
  adquisición. -/
  | terrenoConPromocionIniciadaEnPlazo
  /-- Terreno adquirido cuya promoción no se ha iniciado dentro de los tres años. -/
  | terrenoConPromocionFueraDePlazo
  /-- [SOCIMI 2.1.b)] Participación en el capital de otra SOCIMI. -/
  | participacionEnSocimi
  /-- [SOCIMI 2.1.b)] Participación en una entidad no residente con el mismo objeto social y sometida
  a un régimen similar de distribución de beneficios. -/
  | participacionEnEntidadNoResidenteEquivalente
  /-- [SOCIMI 2.1.c)] Participación en una entidad residente o no con el mismo objeto social, el mismo
  régimen de distribución y los requisitos de inversión del art. 3. -/
  | participacionEnEntidadDelObjetoSocial
  /-- [SOCIMI 2.1.d)] Acciones o participaciones de una institución de inversión colectiva
  inmobiliaria. -/
  | participacionEnInstitucionDeInversionColectivaInmobiliaria
  /-- [SOCIMI 2.3.a)] Inmueble de características especiales a efectos catastrales. -/
  | inmuebleDeCaracteristicasEspeciales
  /-- [SOCIMI 2.3.b)] Inmueble cedido mediante un contrato de arrendamiento financiero. -/
  | inmuebleCedidoEnArrendamientoFinanciero
  /-- Dinero, derechos de crédito y demás activo no afecto al objeto social principal. -/
  | otroActivo
  deriving Repr, DecidableEq

/-- [SOCIMI 2.3] Quedan excluidos de la consideración de bienes inmuebles a efectos de esta Ley los
inmuebles de características especiales a efectos catastrales y los cedidos mediante contratos que
cumplan los requisitos del arrendamiento financiero. -/
def ClaseDeActivo.estaExcluidaDelConceptoDeInmueble : ClaseDeActivo → Bool
  | .inmuebleDeCaracteristicasEspeciales => true
  | .inmuebleCedidoEnArrendamientoFinanciero => true
  | _ => false

/-- [SOCIMI 3.1] Partidas que el precepto computa como invertidas en el objeto social principal: los
inmuebles urbanos destinados al arrendamiento, los terrenos cuya promoción se inicia en plazo y las
participaciones del art. 2.1. -/
def ClaseDeActivo.computaComoInversion : ClaseDeActivo → Bool
  | .inmuebleUrbanoParaArrendamiento => true
  | .terrenoConPromocionIniciadaEnPlazo => true
  | .participacionEnSocimi => true
  | .participacionEnEntidadNoResidenteEquivalente => true
  | .participacionEnEntidadDelObjetoSocial => true
  | .participacionEnInstitucionDeInversionColectivaInmobiliaria => true
  | .terrenoConPromocionFueraDePlazo => false
  | .inmuebleDeCaracteristicasEspeciales => false
  | .inmuebleCedidoEnArrendamientoFinanciero => false
  | .otroActivo => false

/-- [SOCIMI 2.3] Lo que el precepto excluye del concepto de inmueble nunca computa como inversión del
art. 3.1. -/
theorem loExcluidoDelConceptoDeInmuebleNoComputa (a : ClaseDeActivo)
    (h : a.estaExcluidaDelConceptoDeInmueble = true) : a.computaComoInversion = false := by
  cases a <;> simp_all [ClaseDeActivo.estaExcluidaDelConceptoDeInmueble,
    ClaseDeActivo.computaComoInversion]

/-- [SOCIMI 2.1] Objeto social de la sociedad: el principal de las letras a) a d) o cualquier otro. -/
inductive ObjetoSocial where
  /-- [SOCIMI 2.1.a)] Adquisición y promoción de bienes inmuebles de naturaleza urbana para su
  arrendamiento. -/
  | adquisicionYPromocionDeInmueblesUrbanos
  /-- [SOCIMI 2.1.b)] Tenencia de participaciones en el capital de otras SOCIMI o de entidades no
  residentes equivalentes. -/
  | tenenciaDeParticipacionesEnSocimisYEquivalentes
  /-- [SOCIMI 2.1.c)] Tenencia de participaciones en entidades con el mismo objeto social y régimen de
  distribución. -/
  | tenenciaDeParticipacionesEnEntidadesDelObjetoSocial
  /-- [SOCIMI 2.1.d)] Tenencia de acciones o participaciones de instituciones de inversión colectiva
  inmobiliaria. -/
  | tenenciaDeParticipacionesEnInstitucionesDeInversionColectivaInmobiliaria
  /-- Cualquier otro objeto social. -/
  | otro
  deriving Repr, DecidableEq

/-- [SOCIMI 2.1] Es objeto social principal el de las letras a) a d) del apartado 1; el de la letra
«otro» no lo es. -/
def ObjetoSocial.esPrincipal : ObjetoSocial → Prop
  | .otro => False
  | _ => True

instance : DecidablePred ObjetoSocial.esPrincipal := fun o => by
  cases o <;> simp only [ObjetoSocial.esPrincipal] <;> infer_instance

example : ObjetoSocial.adquisicionYPromocionDeInmueblesUrbanos.esPrincipal := by decide
example : ¬ ObjetoSocial.otro.esPrincipal := by decide

/-- [SOCIMI 2.1.c), párrafo 2.º] Requisitos de las entidades participadas de la letra c): sus
participaciones son nominativas, no tienen participaciones en el capital de otras entidades y la
totalidad de su capital pertenece a SOCIMI o a entidades del art. 2.1.b). -/
structure EntidadDelObjetoSocial where
  participacionesNominativas : Bool := false
  tieneParticipacionesEnOtrasEntidades : Bool := false
  capitalIntegroDeSocimisOEquivalentes : Bool := false
  deriving Repr

/-- [SOCIMI 2.1.c), párrafo 2.º] Cumple la entidad participada que reúna los tres requisitos. -/
def EntidadDelObjetoSocial.cumple (e : EntidadDelObjetoSocial) : Prop :=
  e.participacionesNominativas = true ∧
    e.tieneParticipacionesEnOtrasEntidades = false ∧
    e.capitalIntegroDeSocimisOEquivalentes = true

instance (e : EntidadDelObjetoSocial) : Decidable e.cumple :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : EntidadDelObjetoSocial.cumple
    { participacionesNominativas := true, capitalIntegroDeSocimisOEquivalentes := true } := by decide
example : ¬ EntidadDelObjetoSocial.cumple
    { participacionesNominativas := true, tieneParticipacionesEnOtrasEntidades := true
      capitalIntegroDeSocimisOEquivalentes := true } := by decide

/-- [SOCIMI 2.2] Requisitos de las entidades no residentes: residencia en un país o territorio con efectivo
intercambio de información tributaria y, para los bienes inmuebles que tengan situados en el extranjero,
naturaleza análoga a la de los situados en territorio español. El art. 3.1, párrafo 4.º, repite la exigencia de
analogía y la de intercambio de información para los inmuebles del extranjero que se computan en el 80 por ciento,
incluidos los tenidos por las entidades de la letra c) del art. 2.1. -/
structure EntidadNoResidente where
  /-- [SOCIMI 2.2] Reside en un país o territorio con efectivo intercambio de información tributaria. -/
  intercambioEfectivoDeInformacion : Bool := false
  /-- [SOCIMI 2.2] [SOCIMI 3.1, párrafo 4.º] Tiene bienes inmuebles situados en el extranjero. -/
  tieneInmueblesEnElExtranjero : Bool := false
  /-- [SOCIMI 2.2] [SOCIMI 3.1, párrafo 4.º] Esos inmuebles son de naturaleza análoga a los situados en
  territorio español. -/
  inmueblesDeNaturalezaAnaloga : Bool := false
  deriving Repr

/-- [SOCIMI 2.2] La entidad no residente es admisible si hay efectivo intercambio de información tributaria y, sólo
cuando tiene inmuebles situados en el extranjero, éstos son de naturaleza análoga a los españoles: el precepto
condiciona la analogía a la existencia de esos inmuebles, no a la de la entidad. -/
def EntidadNoResidente.esAdmisible (e : EntidadNoResidente) : Prop :=
  e.intercambioEfectivoDeInformacion = true ∧
    (e.tieneInmueblesEnElExtranjero = false ∨ e.inmueblesDeNaturalezaAnaloga = true)

instance (e : EntidadNoResidente) : Decidable e.esAdmisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EntidadNoResidente.esAdmisible { intercambioEfectivoDeInformacion := true } := by decide

example : EntidadNoResidente.esAdmisible
    { intercambioEfectivoDeInformacion := true, tieneInmueblesEnElExtranjero := true,
      inmueblesDeNaturalezaAnaloga := true } := by decide

/-- [SOCIMI 2.2] Una entidad no residente con inmuebles en el extranjero que no son de naturaleza análoga no es
admisible, aunque haya intercambio efectivo de información. -/
example : ¬ EntidadNoResidente.esAdmisible
    { intercambioEfectivoDeInformacion := true, tieneInmueblesEnElExtranjero := true } := by decide

/-- [SOCIMI 2.2] La analogía no suple el intercambio de información: sin él, la entidad no es admisible. -/
example : ¬ EntidadNoResidente.esAdmisible
    { tieneInmueblesEnElExtranjero := true, inmueblesDeNaturalezaAnaloga := true } := by decide

/-- [SOCIMI 2.2] Sin inmuebles situados en el extranjero el único requisito del apartado es el intercambio efectivo
de información. -/
theorem laEntidadSinInmueblesEnElExtranjeroSoloNecesitaElIntercambio (e : EntidadNoResidente)
    (h : e.tieneInmueblesEnElExtranjero = false) :
    e.esAdmisible ↔ e.intercambioEfectivoDeInformacion = true := by
  constructor
  · intro ha
    exact ha.1
  · intro hi
    exact ⟨hi, Or.inl h⟩

/-- [SOCIMI 2.2] Con inmuebles situados en el extranjero, la admisibilidad exige además que sean de naturaleza
análoga. -/
theorem laAnalogiaEsExigibleEnLosInmueblesDelExtranjero (e : EntidadNoResidente)
    (h : e.tieneInmueblesEnElExtranjero = true) (ha : e.esAdmisible) :
    e.inmueblesDeNaturalezaAnaloga = true := by
  rcases ha with ⟨_, han | han⟩
  · rw [h] at han
    exact absurd han (by decide)
  · exact han

/-- [SOCIMI 2.4] Títulos de tenencia de los inmuebles adquiridos. -/
inductive TituloDeTenencia where
  | propiedadPlena
  | derechoDeSuperficie
  | derechoDeVuelo
  | derechoDeSubedificacion
  | arrendamientoFinanciero
  | arrendamientoSimple
  deriving Repr, DecidableEq

/-- [SOCIMI 2.4] Los inmuebles se adquieren en propiedad; se entiende incluida la resultante de
derechos de superficie, vuelo o subedificación inscritos en el Registro de la Propiedad y durante su
vigencia, y la posesión en virtud de contratos de arrendamiento financiero. -/
def TituloDeTenencia.esPropiedadAdmisible : TituloDeTenencia → Bool
  | .propiedadPlena => true
  | .derechoDeSuperficie => true
  | .derechoDeVuelo => true
  | .derechoDeSubedificacion => true
  | .arrendamientoFinanciero => true
  | .arrendamientoSimple => false

/-- Tenencia de un inmueble: su título y, para los derechos limitados, la inscripción registral. -/
structure Tenencia where
  titulo : TituloDeTenencia := .arrendamientoSimple
  inscritoEnElRegistroDeLaPropiedad : Bool := false
  deriving Repr

/-- [SOCIMI 2.4] La tenencia es admisible si el título es de propiedad y, cuando es un derecho de
superficie, vuelo o subedificación, está inscrito en el Registro de la Propiedad. -/
def Tenencia.esAdmisible (t : Tenencia) : Prop :=
  t.titulo.esPropiedadAdmisible = true ∧
    (t.titulo = TituloDeTenencia.propiedadPlena ∨
      t.inscritoEnElRegistroDeLaPropiedad = true)

instance (t : Tenencia) : Decidable t.esAdmisible :=
  inferInstanceAs (Decidable (_ ∧ (_ ∨ _)))

example : Tenencia.esAdmisible { titulo := .propiedadPlena } := by decide
example : Tenencia.esAdmisible
    { titulo := .derechoDeVuelo, inscritoEnElRegistroDeLaPropiedad := true } := by decide
/-- Un derecho de vuelo sin inscripción registral no cumple el art. 2.4, y un arrendamiento simple
tampoco. -/
example : ¬ Tenencia.esAdmisible { titulo := .derechoDeVuelo } := by decide
example : ¬ Tenencia.esAdmisible
    { titulo := .arrendamientoSimple, inscritoEnElRegistroDeLaPropiedad := true } := by decide

/-- [SOCIMI 2.5] La actividad de promoción y la de arrendamiento se contabilizan por separado para cada
inmueble, y las operaciones de otras actividades también. -/
structure ContabilidadSeparada where
  /-- Inmuebles promovidos o adquiridos que tienen contabilidad separada. -/
  inmueblesConContabilidadSeparada : Nat := 0
  /-- Inmuebles promovidos o adquiridos en total. -/
  inmuebles : Nat := 0
  /-- Las operaciones de otras actividades están contabilizadas aparte. -/
  otrasActividadesContabilizadasAparte : Bool := false
  deriving Repr

/-- [SOCIMI 2.5] Se cumple la contabilización separada si todos los inmuebles la tienen y las demás
actividades figuran aparte. -/
def ContabilidadSeparada.cumple (c : ContabilidadSeparada) : Prop :=
  c.inmueblesConContabilidadSeparada = c.inmuebles ∧
    c.otrasActividadesContabilizadasAparte = true

instance (c : ContabilidadSeparada) : Decidable c.cumple :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ContabilidadSeparada.cumple
    { inmueblesConContabilidadSeparada := 3, inmuebles := 3
      otrasActividadesContabilizadasAparte := true } := by decide
example : ¬ ContabilidadSeparada.cumple
    { inmueblesConContabilidadSeparada := 2, inmuebles := 3
      otrasActividadesContabilizadasAparte := true } := by decide

/-! ## Requisitos de inversión (art. 3) -/

/-- Partida del activo: su clase y su valor. -/
structure Partida where
  clase : ClaseDeActivo
  importe : Centimos
  deriving Repr

/-- Suma de los importes de las partidas que cumplen un predicado booleano. -/
def sumaDePartidas (p : Partida → Bool) (xs : List Partida) : Centimos :=
  sumaCentimos (List.map (fun x => x.importe) (List.filter p xs))

/-- Activo del balance, con el dinero de las transmisiones del art. 3.1, párrafo 4.º, separado. -/
structure Activo where
  partidas : List Partida := []
  /-- [SOCIMI 3.1, párrafo 4.º] Dinero o derechos de crédito procedentes de la transmisión de
  inmuebles o participaciones del objeto social, del mismo ejercicio o de los anteriores dentro del
  plazo de reinversión del art. 6.1.b). -/
  dineroDeTransmisionesPendienteDeReinversion : Centimos := 0
  deriving Repr

/-- Valor del activo: la suma de las partidas más el dinero de las transmisiones, que forma parte del
activo aunque el art. 3.1 lo aparte del cómputo. -/
def Activo.valorDelActivo (a : Activo) : Centimos :=
  sumaCentimos (List.map (fun p => p.importe) a.partidas) +
    a.dineroDeTransmisionesPendienteDeReinversion

/-- [SOCIMI 3.1] Valor del activo invertido en el objeto social principal. -/
def Activo.valorInvertidoEnElObjeto (a : Activo) : Centimos :=
  sumaDePartidas (fun p => p.clase.computaComoInversion) a.partidas

/-- [SOCIMI 3.1, párrafo 4.º] Valor del activo sobre el que se calcula el porcentaje: el íntegro o,
según el criterio, sin el dinero procedente de las transmisiones. -/
def Activo.valorComputable (a : Activo) (c : Criterios := {}) : Centimos :=
  if c.elDineroDeLasTransmisionesSaleDelActivo = true then
    a.valorDelActivo - a.dineroDeTransmisionesPendienteDeReinversion
  else a.valorDelActivo

/-- [SOCIMI 3.1] La SOCIMI ha de tener invertido al menos el 80 por ciento del valor del activo en
inmuebles urbanos destinados al arrendamiento, terrenos para promoción en plazo y participaciones del
art. 2.1. Se exige un activo positivo: sin activo no hay porcentaje que cumplir. -/
def Activo.cumpleElOchentaPorCiento (a : Activo) (c : Criterios := {}) : Prop :=
  0 < a.valorComputable c ∧
    porcentajeMinimoDeInversion * a.valorComputable c ≤ 10000 * a.valorInvertidoEnElObjeto

instance (a : Activo) (c : Criterios) : Decidable (a.cumpleElOchentaPorCiento c) := by
  unfold Activo.cumpleElOchentaPorCiento
  infer_instance

/-- Un activo de 1.000.000 de euros con 800.000 invertidos cumple exactamente el mínimo. -/
example : (⟨[⟨.inmuebleUrbanoParaArrendamiento, euros 800000⟩,
    ⟨.otroActivo, euros 200000⟩], 0⟩ : Activo).cumpleElOchentaPorCiento := by decide

/-- Un céntimo menos del 80 por ciento no cumple. -/
example : ¬ (⟨[⟨.inmuebleUrbanoParaArrendamiento, eurosC 799999 99⟩,
    ⟨.otroActivo, eurosC 200000 1⟩], 0⟩ : Activo).cumpleElOchentaPorCiento := by decide

/-- [SOCIMI 3.1] Un activo sin ninguna partida no cumple el requisito: no hay inversión que medir. Es
el caso que la condición de activo positivo rechaza. -/
theorem elActivoVacioNoCumple (c : Criterios) : ¬ (⟨[], 0⟩ : Activo).cumpleElOchentaPorCiento c := by
  have hvalor : (⟨[], 0⟩ : Activo).valorComputable c = 0 := by
    unfold Activo.valorComputable Activo.valorDelActivo
    split <;> simp [sumaCentimos]
  have hinvertido : (⟨[], 0⟩ : Activo).valorInvertidoEnElObjeto = 0 := by
    simp [Activo.valorInvertidoEnElObjeto, sumaDePartidas, sumaCentimos]
  unfold Activo.cumpleElOchentaPorCiento
  rw [hvalor, hinvertido]
  simp

/-- [SOCIMI 3.1] Sin inversión en el objeto social no se alcanza el 80 por ciento por mucho activo que
haya. -/
theorem sinInversionNoSeCumple (a : Activo) (c : Criterios)
    (h : a.valorInvertidoEnElObjeto = 0) : ¬ a.cumpleElOchentaPorCiento c := by
  unfold Activo.cumpleElOchentaPorCiento porcentajeMinimoDeInversion
  rintro ⟨hpos, hle⟩
  rw [h, Nat.mul_zero] at hle
  rw [eq_zero_of_mul_le_zero 8000 _ (by decide) hle] at hpos
  exact absurd hpos (Nat.lt_irrefl 0)

/-- [SOCIMI 3.1] El 80 por ciento es un mínimo: con menos de cuatro quintos del activo invertido no se
cumple. -/
theorem conMenosDeCuatroQuintosNoSeCumple (a : Activo) (c : Criterios)
    (h : 5 * a.valorInvertidoEnElObjeto < 4 * a.valorComputable c) :
    ¬ a.cumpleElOchentaPorCiento c := by
  unfold Activo.cumpleElOchentaPorCiento porcentajeMinimoDeInversion
  rintro ⟨-, hle⟩
  exact absurd (cuatroQuintos_de_ochoMil _ _ hle) (Nat.not_le.mpr h)

/-- [SOCIMI 3.1] Con cuatro quintos del activo invertido se cumple, siempre que el activo exista. -/
theorem conCuatroQuintosSeCumple (a : Activo) (c : Criterios)
    (hactivo : 0 < a.valorComputable c)
    (h : 4 * a.valorComputable c ≤ 5 * a.valorInvertidoEnElObjeto) :
    a.cumpleElOchentaPorCiento c := by
  unfold Activo.cumpleElOchentaPorCiento porcentajeMinimoDeInversion
  exact ⟨hactivo, ochoMil_de_cuatroQuintos _ _ h⟩

/-- [SOCIMI 3.1, párrafo 4.º] El dinero de una transmisión pendiente de reinversión decide el
veredicto: con un inmueble de 700.000 euros y 300.000 en efectivo, la sociedad cumple si ese dinero no
computa y no cumple si computa. -/
theorem elDineroDeLaTransmisionDecideElVeredicto :
    (⟨[⟨.inmuebleUrbanoParaArrendamiento, euros 700000⟩], euros 300000⟩ : Activo).cumpleElOchentaPorCiento
        { elDineroDeLasTransmisionesSaleDelActivo := true } ∧
      ¬ (⟨[⟨.inmuebleUrbanoParaArrendamiento, euros 700000⟩], euros 300000⟩ : Activo).cumpleElOchentaPorCiento
        { elDineroDeLasTransmisionesSaleDelActivo := false } := by
  decide

/-- [SOCIMI 3.1] Un terreno adquirido es inversión computable si la promoción se inicia dentro de los tres
años siguientes a su adquisición. -/
def ClaseDeActivo.deTerrenoConPromocion (mesesHastaElInicioDeLaPromocion : Nat) : ClaseDeActivo :=
  if mesesHastaElInicioDeLaPromocion ≤ mesesParaIniciarLaPromocion then
    .terrenoConPromocionIniciadaEnPlazo
  else .terrenoConPromocionFueraDePlazo

/-- [SOCIMI 3.1] El terreno cuya promoción se inicia justo a los tres años computa; uno mes después, no. -/
theorem elTerrenoComputaHastaLosTresAnios :
    (ClaseDeActivo.deTerrenoConPromocion 36).computaComoInversion = true ∧
      (ClaseDeActivo.deTerrenoConPromocion 37).computaComoInversion = false := by
  decide

/-- [SOCIMI 3.1] Un terreno cuya promoción no se ha iniciado dentro de los tres años no computa como
inversión. -/
example : (ClaseDeActivo.terrenoConPromocionFueraDePlazo.computaComoInversion) = false := by decide
example : (ClaseDeActivo.terrenoConPromocionIniciadaEnPlazo.computaComoInversion) = true := by decide

/-- [SOCIMI 3.2] Rentas del período impositivo, clasificadas por su origen. Las de la transmisión de
inmuebles y participaciones afectos quedan fuera del cómputo por mandato del precepto, y las del arrendamiento
a personas o entidades con las que concurre alguna de las circunstancias del art. 42 del Código de Comercio
no sirven para el numerador de la letra a). -/
structure Rentas where
  /-- [SOCIMI 3.2.a)] Rentas del arrendamiento de inmuebles afectos al objeto social principal a personas o
  entidades respecto de las cuales no se produce alguna de las circunstancias del art. 42 del Código de
  Comercio. -/
  deInmueblesAfectosNoVinculados : Centimos := 0
  /-- [SOCIMI 3.2.a)] Rentas del arrendamiento de inmuebles afectos a personas o entidades vinculadas en el
  sentido del art. 42 del Código de Comercio: están en la base pero no en el numerador. -/
  deInmueblesAfectosVinculados : Centimos := 0
  /-- [SOCIMI 3.2.b)] Dividendos o participaciones en beneficios de participaciones afectas. -/
  deDividendosDeParticipacionesAfectas : Centimos := 0
  /-- [SOCIMI 3.2] Rentas de la transmisión de inmuebles y participaciones afectos, una vez transcurrido el
  plazo de permanencia: quedan excluidas del cómputo. -/
  deTransmisionDeAfectos : Centimos := 0
  /-- [SOCIMI 2.6] Rentas de las actividades accesorias. -/
  deActividadesAccesorias : Centimos := 0
  deriving Repr

/-- Rentas totales de la sociedad en el período. -/
def Rentas.total (r : Rentas) : Centimos :=
  r.deInmueblesAfectosNoVinculados + r.deInmueblesAfectosVinculados +
    r.deDividendosDeParticipacionesAfectas + r.deTransmisionDeAfectos + r.deActividadesAccesorias

/-- [SOCIMI 3.2] Rentas que proceden de las dos fuentes del precepto: el arrendamiento a no vinculados y los
dividendos de participaciones afectas. -/
def Rentas.delObjetoSocialPrincipal (r : Rentas) : Centimos :=
  r.deInmueblesAfectosNoVinculados + r.deDividendosDeParticipacionesAfectas

/-- [SOCIMI 3.2] Base del porcentaje: las rentas del período excluidas las derivadas de la transmisión de las
participaciones y de los inmuebles afectos. -/
def Rentas.computablesParaElOchentaPorCiento (r : Rentas) : Centimos :=
  r.deInmueblesAfectosNoVinculados + r.deInmueblesAfectosVinculados +
    r.deDividendosDeParticipacionesAfectas + r.deActividadesAccesorias

/-- La base del art. 3.2 es el total de rentas menos las de transmisión. -/
theorem computables_esElTotalMenosLaTransmision (r : Rentas) :
    r.computablesParaElOchentaPorCiento = r.total - r.deTransmisionDeAfectos := by
  unfold Rentas.computablesParaElOchentaPorCiento Rentas.total
  exact resta_de_laTransmision _ _ _ _ _

/-- [SOCIMI 3.2] Al menos el 80 por ciento de las rentas del período, excluidas las de transmisión, ha de
provenir del arrendamiento de inmuebles afectos a no vinculados o de dividendos de participaciones afectas. -/
def Rentas.cumpleElOchentaPorCientoDeRentas (r : Rentas) : Prop :=
  0 < r.computablesParaElOchentaPorCiento ∧
    porcentajeMinimoDeRentas * r.computablesParaElOchentaPorCiento ≤
      10000 * r.delObjetoSocialPrincipal

instance (r : Rentas) : Decidable r.cumpleElOchentaPorCientoDeRentas := by
  unfold Rentas.cumpleElOchentaPorCientoDeRentas
  infer_instance

/-- La renta de la transmisión no altera el porcentaje del art. 3.2: sale del numerador y del denominador,
así que añadirla no cambia el resultado. -/
theorem laRentaDeTransmisionNoAlteraElPorcentaje (r : Rentas) (x : Centimos) :
    ({ r with deTransmisionDeAfectos := r.deTransmisionDeAfectos + x }).cumpleElOchentaPorCientoDeRentas
      ↔ r.cumpleElOchentaPorCientoDeRentas :=
  Iff.rfl

/-- [SOCIMI 3.2] Rentas de un millón de euros: 800.000 de arrendamiento a no vinculados y 200.000 de dividendos
de participadas. -/
def rentasDelOchentaPorCiento : Rentas :=
  { deInmueblesAfectosNoVinculados := euros 800000,
    deDividendosDeParticipacionesAfectas := euros 200000 }

/-- [SOCIMI 3.2.a)] Rentas de un millón: 500.000 de arrendamiento a no vinculados y 500.000 a entidades del
grupo. -/
def rentasMitadVinculadas : Rentas :=
  { deInmueblesAfectosNoVinculados := euros 500000, deInmueblesAfectosVinculados := euros 500000 }

/-- [SOCIMI 3.2] Rentas de un millón con 799.999 de arrendamiento a no vinculados y 200.001 de actividades
accesorias. -/
def rentasConAccesoriasDeDoscientosMil : Rentas :=
  { deInmueblesAfectosNoVinculados := euros 799999, deActividadesAccesorias := euros 200001 }

/-- [SOCIMI 3.2] Rentas de un millón: 800.000 de arrendamiento a no vinculados y 200.000 de rentas accesorias,
el 20 por ciento exacto. -/
def rentasConElVeintePorCientoAccesorio : Rentas :=
  { deInmueblesAfectosNoVinculados := euros 800000, deActividadesAccesorias := euros 200000 }

/-- [SOCIMI 2.6] Rentas con 199.999,99 euros de actividades accesorias sobre algo más de un millón. -/
def rentasConAccesoriasBajoElVeinte : Rentas :=
  { deInmueblesAfectosNoVinculados := euros 800000, deTransmisionDeAfectos := euros 1,
    deActividadesAccesorias := eurosC 199999 99 }

/-- [SOCIMI 3.2] Con 800.000 euros de arrendamiento a no vinculados y 200.000 de dividendos de participadas se
cumple el 80 por ciento. -/
example : rentasDelOchentaPorCiento.cumpleElOchentaPorCientoDeRentas := by decide

/-- [SOCIMI 3.2.a)] Las rentas del arrendamiento a sociedades del grupo no cuentan para el 80 por ciento: con
500.000 euros a no vinculados y 500.000 a vinculadas, el numerador es la mitad y no se llega al mínimo. -/
example : ¬ rentasMitadVinculadas.cumpleElOchentaPorCientoDeRentas := by decide

/-- [SOCIMI 3.2] Con 799.999 euros de arrendamiento y 200.001 de rentas accesorias no se cumple: la base es un
millón y el numerador no llega a los 800.000. -/
example : ¬ rentasConAccesoriasDeDoscientosMil.cumpleElOchentaPorCientoDeRentas := by decide

/-- [SOCIMI 3.2] Las rentas accesorias no están en el numerador, pero sí en la base del porcentaje: unas rentas
accesorias que por sí solas superan el 20 por ciento dejan el requisito del 80 por ciento fuera de alcance. -/
theorem lasRentasAccesoriasSuperioresAlVeintePorCientoNoCumplenElOchenta (r : Rentas)
    (h : r.total < 5 * r.deActividadesAccesorias) :
    ¬ r.cumpleElOchentaPorCientoDeRentas := by
  unfold Rentas.total at h
  unfold Rentas.cumpleElOchentaPorCientoDeRentas
  rintro ⟨-, hle⟩
  unfold Rentas.computablesParaElOchentaPorCiento Rentas.delObjetoSocialPrincipal at hle
  exact noSeAlcanzaElOchenta_siLasAccesoriasSuperanElVeinte _ _ _ _ _ h hle

/-- El 20 por ciento exacto de rentas accesorias es el límite que separa los dos preceptos: cumple el 80 por
ciento de rentas del art. 3.2 (la proporción es exactamente 80 sobre 100) y, en cambio, no es una actividad
accesoria del art. 2.6, que exige «menos del 20 por ciento». -/
example : rentasConElVeintePorCientoAccesorio.cumpleElOchentaPorCientoDeRentas := by decide

/-- [SOCIMI 2.6] Son accesorias las actividades cuyas rentas representan menos del 20 por ciento de las rentas
de la sociedad en el período: el 20 por ciento exacto ya no lo es. -/
def Rentas.sonAccesoriasAdmisibles (r : Rentas) : Prop :=
  r.deActividadesAccesorias * 10000 < topeDeLasRentasAccesorias * r.total

instance (r : Rentas) : Decidable r.sonAccesoriasAdmisibles :=
  inferInstanceAs (Decidable (_ < _))

/-- [SOCIMI 2.6] El 20 por ciento exacto de rentas accesorias no es una actividad accesoria, aunque la
proporción del art. 3.2 se cumpla. -/
example : ¬ rentasConElVeintePorCientoAccesorio.sonAccesoriasAdmisibles := by decide

/-- [SOCIMI 2.6] Con 199.999,99 euros de rentas accesorias sobre un millón sí son accesorias. -/
example : rentasConAccesoriasBajoElVeinte.sonAccesoriasAdmisibles := by decide

/-- [SOCIMI 3.2] Cumplir el 80 por ciento de rentas deja las rentas accesorias en el 20 por ciento o por debajo
del total: el requisito de rentas, por sí solo, no rechaza las actividades que el art. 2.6 sí rechaza. -/
theorem elOchentaDeRentasDejaLasAccesoriasEnElVeinte (r : Rentas)
    (h : r.cumpleElOchentaPorCientoDeRentas) : 5 * r.deActividadesAccesorias ≤ r.total := by
  unfold Rentas.cumpleElOchentaPorCientoDeRentas at h
  obtain ⟨-, hle⟩ := h
  unfold Rentas.computablesParaElOchentaPorCiento Rentas.delObjetoSocialPrincipal at hle
  unfold Rentas.total
  exact lasAccesoriasEnElVeinte_deOchoMil _ _ _ _ _ hle

/-- [SOCIMI 3.3] Tiempo de permanencia de un inmueble o de una participación, en meses. -/
structure Permanencia where
  /-- Meses en que el inmueble ha estado arrendado o, si es una participación, en el activo de la sociedad. -/
  mesesArrendado : Nat := 0
  /-- Meses en que el inmueble ha estado ofrecido en arrendamiento sin llegar a arrendarse. -/
  mesesOfrecidoEnArrendamiento : Nat := 0
  /-- El bien es una participación del art. 2.1: la suma del tiempo ofrecido en arrendamiento es una regla de
  los inmuebles y no le alcanza. -/
  esParticipacion : Bool := false
  deriving Repr

/-- Mínimo de dos números de meses. -/
def minMeses (a b : Nat) : Nat := if a ≤ b then a else b

/-- El mínimo de dos plazos no supera el segundo. -/
theorem minMeses_le_derecha (a b : Nat) : minMeses a b ≤ b := by
  unfold minMeses
  split <;> omega

/-- [SOCIMI 3.3] Meses que computan: en los inmuebles, el tiempo arrendado más el ofrecido en arrendamiento con
un máximo de un año para este último; en las participaciones, solo el tiempo que han estado en el activo. -/
def Permanencia.mesesComputables (p : Permanencia) : Nat :=
  if p.esParticipacion = true then p.mesesArrendado
  else p.mesesArrendado + minMeses p.mesesOfrecidoEnArrendamiento mesesMaximosOfrecidoEnArrendamiento

/-- [SOCIMI 3.3] Los bienes inmuebles deben permanecer arrendados al menos tres años; también las
participaciones del art. 2.1, que deben mantenerse en el activo el mismo plazo. -/
def Permanencia.cumpleElPlazo (p : Permanencia) : Prop :=
  mesesDePermanenciaMinima ≤ p.mesesComputables

instance (p : Permanencia) : Decidable p.cumpleElPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Tres años arrendado cumplen el plazo. -/
example : Permanencia.cumpleElPlazo { mesesArrendado := 36 } := by decide

/-- Dos años arrendado y uno ofrecido en arrendamiento también: el tiempo ofrecido se suma. -/
example : Permanencia.cumpleElPlazo
    { mesesArrendado := 24, mesesOfrecidoEnArrendamiento := 12 } := by decide

/-- Treinta y cinco meses arrendado no cumplen los tres años. -/
example : ¬ Permanencia.cumpleElPlazo { mesesArrendado := 35 } := by decide

/-- [SOCIMI 3.3] El tiempo ofrecido en arrendamiento no basta por sí solo: el tope de un año deja el cómputo en
doce meses, muy por debajo de los tres años. -/
theorem elTiempoOfrecidoNoCompletaElPlazoPorSiSolo (o : Nat) :
    ¬ ({ mesesArrendado := 0, mesesOfrecidoEnArrendamiento := o } : Permanencia).cumpleElPlazo := by
  have hmin : minMeses o 12 ≤ 12 := minMeses_le_derecha _ _
  unfold Permanencia.cumpleElPlazo Permanencia.mesesComputables mesesDePermanenciaMinima
    mesesMaximosOfrecidoEnArrendamiento at *
  simp only [Nat.zero_add, Bool.false_eq_true, ite_false] at *
  omega

/-- [SOCIMI 3.3] La suma del tiempo ofrecido en arrendamiento es una regla de los inmuebles: dos años en el
activo y doce meses ofrecido en arrendamiento cumplen el plazo si el bien es un inmueble y no si es una
participación. -/
theorem elTiempoOfrecidoSoloComputaEnLosInmuebles :
    ({ mesesArrendado := 24, mesesOfrecidoEnArrendamiento := 12 } : Permanencia).cumpleElPlazo ∧
      ¬ ({ mesesArrendado := 24, mesesOfrecidoEnArrendamiento := 12, esParticipacion := true } :
        Permanencia).cumpleElPlazo := by
  decide

/-- [SOCIMI 3.3] Un año ofrecido en arrendamiento se suma entero a dos años arrendado, pero dos años
ofrecidos solo suman uno: el tope recorta el tiempo ofrecido, no el arrendado. -/
theorem elTopeRecortaSoloElTiempoOfrecido :
    ({ mesesArrendado := 24, mesesOfrecidoEnArrendamiento := 24 } : Permanencia).mesesComputables =
        36 ∧
      ({ mesesArrendado := 0, mesesOfrecidoEnArrendamiento := 24 } : Permanencia).mesesComputables =
        12 := by
  decide

/-- [SOCIMI 3.3] Inmueble que ya estaba en el patrimonio al acogerse al régimen, con los dos puntos de partida
del cómputo. -/
structure InmueblePrevio where
  /-- [SOCIMI 3.3.a)] A la fecha de inicio del primer período del régimen el bien estaba arrendado u ofrecido
  en arrendamiento. -/
  arrendadoUOfrecidoAlInicioDelRegimen : Bool := false
  /-- [SOCIMI 3.3.a)] Meses transcurridos desde el inicio de ese primer período. -/
  mesesDesdeElInicioDelRegimen : Nat := 0
  /-- [SOCIMI 3.3.b)] Meses transcurridos desde que se arrendó u ofreció en arrendamiento por primera vez. -/
  mesesDesdeElPrimerArrendamiento : Nat := 0
  deriving Repr

/-- [SOCIMI 3.3.a)] [SOCIMI 3.3.b)] El cómputo empieza en el primer período del régimen si a esa fecha el bien
estaba arrendado u ofrecido; de lo contrario se está a la letra b), que cuenta desde el primer arrendamiento u
oferta. -/
def InmueblePrevio.mesesComputables (i : InmueblePrevio) : Nat :=
  if i.arrendadoUOfrecidoAlInicioDelRegimen = true then i.mesesDesdeElInicioDelRegimen
  else i.mesesDesdeElPrimerArrendamiento

/-- [SOCIMI 3.3.a)] [SOCIMI 3.3.b)] Cumple el plazo el inmueble previo que lleva tres años desde el punto de
partida que le corresponde. -/
def InmueblePrevio.cumpleElPlazo (i : InmueblePrevio) : Prop :=
  mesesDePermanenciaMinima ≤ i.mesesComputables

instance (i : InmueblePrevio) : Decidable i.cumpleElPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

example : InmueblePrevio.cumpleElPlazo
    { arrendadoUOfrecidoAlInicioDelRegimen := true, mesesDesdeElInicioDelRegimen := 36 } := by decide

/-- [SOCIMI 3.3.b)] Un inmueble previo que no estaba arrendado ni ofrecido al acogerse al régimen cuenta desde
su primer arrendamiento: cuarenta meses después cumple el plazo, aunque el régimen acabe de empezar. -/
theorem elInmuebleNoArrendadoAlInicioCuentaDesdeSuPrimerArrendamiento :
    InmueblePrevio.cumpleElPlazo
        { arrendadoUOfrecidoAlInicioDelRegimen := false, mesesDesdeElPrimerArrendamiento := 40 } ∧
      ¬ InmueblePrevio.cumpleElPlazo
        { arrendadoUOfrecidoAlInicioDelRegimen := false, mesesDesdeElInicioDelRegimen := 60,
          mesesDesdeElPrimerArrendamiento := 12 } := by
  decide

/-! ## Negociación y carácter nominativo (art. 4) -/

/-- [SOCIMI 4] Admisión a negociación y carácter de las acciones. -/
structure Negociacion where
  /-- La negociación tiene lugar en un mercado regulado o sistema multilateral español, de otro Estado
  miembro de la Unión Europea o del Espacio Económico Europeo, o de un país con intercambio efectivo de
  información tributaria. -/
  mercadoAdmitido : Bool := false
  /-- La negociación es ininterrumpida durante todo el período impositivo. -/
  ininterrumpidaDuranteTodoElPeriodo : Bool := false
  /-- Las acciones son nominativas. -/
  accionesNominativas : Bool := false
  deriving Repr

/-- [SOCIMI 4] Las tres obligaciones del artículo, que se exigen también a las participaciones de las
entidades no residentes del art. 2.1.b). -/
def Negociacion.cumple (n : Negociacion) : Prop :=
  n.mercadoAdmitido = true ∧ n.ininterrumpidaDuranteTodoElPeriodo = true ∧
    n.accionesNominativas = true

instance (n : Negociacion) : Decidable n.cumple :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : Negociacion.cumple
    { mercadoAdmitido := true, ininterrumpidaDuranteTodoElPeriodo := true
      accionesNominativas := true } := by decide

/-- Una interrupción de la negociación durante el período incumple el art. 4. -/
example : ¬ Negociacion.cumple
    { mercadoAdmitido := true, accionesNominativas := true } := by decide

/-- [SOCIMI 4] La negociación ininterrumpida y el carácter nominativo son requisitos acumulativos: no
basta con cotizar. -/
theorem noBastaConCotizar (n : Negociacion) (h : n.accionesNominativas = false) : ¬ n.cumple := by
  unfold Negociacion.cumple
  simp [h]

/-! ## Capital social y denominación (art. 5) -/

/-- [SOCIMI 5.1] Las SOCIMI han de tener un capital social mínimo de 5 millones de euros. -/
def capitalSocialSuficiente (capital : Centimos) : Prop :=
  capitalSocialMinimo ≤ capital

instance (capital : Centimos) : Decidable (capitalSocialSuficiente capital) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : capitalSocialSuficiente (euros 5000000) := by decide
example : ¬ capitalSocialSuficiente (eurosC 4999999 99) := by decide

/-- [SOCIMI 5.2] Aportación no dineraria en bienes inmuebles para la constitución o ampliación del
capital. -/
structure AportacionNoDineraria where
  enBienesInmuebles : Bool := true
  /-- La tasación la hace una de las sociedades de tasación previstas en la legislación del mercado
  hipotecario, designada por el Registrador Mercantil. -/
  tasadaPorSociedadDeTasacionDelMercadoHipotecario : Bool := false
  deriving Repr

/-- [SOCIMI 5.2] Las aportaciones no dinerarias en inmuebles se tasan por una sociedad de tasación del
mercado hipotecario. -/
def AportacionNoDineraria.cumple (a : AportacionNoDineraria) : Prop :=
  a.enBienesInmuebles = false ∨ a.tasadaPorSociedadDeTasacionDelMercadoHipotecario = true

instance (a : AportacionNoDineraria) : Decidable a.cumple :=
  inferInstanceAs (Decidable (_ ∨ _))

example : AportacionNoDineraria.cumple
    { tasadaPorSociedadDeTasacionDelMercadoHipotecario := true } := by decide
example : ¬ AportacionNoDineraria.cumple {} := by decide
example : AportacionNoDineraria.cumple { enBienesInmuebles := false } := by decide

/-- [SOCIMI 5.3] Sólo podrá haber una clase de acciones. -/
def unaSolaClaseDeAcciones (clases : Nat) : Prop := clases = 1

instance (clases : Nat) : Decidable (unaSolaClaseDeAcciones clases) :=
  inferInstanceAs (Decidable (_ = _))

example : unaSolaClaseDeAcciones 1 := by decide
example : ¬ unaSolaClaseDeAcciones 2 := by decide
example : ¬ unaSolaClaseDeAcciones 0 := by decide

/-- [SOCIMI 5.4] Denominación que ha de incluir la sociedad que opta por el régimen. -/
inductive Denominacion where
  /-- «Sociedad Cotizada de Inversión en el Mercado Inmobiliario, Sociedad Anónima» o «SOCIMI, S.A.». -/
  | conLaIndicacion
  /-- Cualquier otra denominación. -/
  | sinLaIndicacion
  deriving Repr, DecidableEq

/-- [SOCIMI 5.4] La sociedad que ha optado por el régimen debe incluir la indicación en su
denominación. -/
def Denominacion.cumple (d : Denominacion) : Prop := d = .conLaIndicacion

instance (d : Denominacion) : Decidable d.cumple :=
  inferInstanceAs (Decidable (_ = _))

example : Denominacion.cumple .conLaIndicacion := by decide
example : ¬ Denominacion.cumple .sinLaIndicacion := by decide

/-! ## Obligación de distribuir (art. 6) -/

/-- [SOCIMI 6.1] Beneficios del ejercicio clasificados por su origen, que es lo que distribuyen las letras
a) a c). -/
structure Beneficios where
  /-- [SOCIMI 6.1.a)] Beneficios procedentes de dividendos o participaciones en beneficios distribuidos
  por las entidades del art. 2.1. -/
  deDividendos : Centimos := 0
  /-- [SOCIMI 6.1.b)] Beneficios derivados de la transmisión de inmuebles y participaciones afectos,
  realizada una vez transcurrido el plazo de permanencia del art. 3.3. -/
  deTransmisionDeAfectos : Centimos := 0
  /-- [SOCIMI 6.1.c)] Resto de los beneficios obtenidos. -/
  delResto : Centimos := 0
  deriving Repr

/-- Beneficio total del ejercicio. -/
def Beneficios.total (b : Beneficios) : Centimos :=
  b.deDividendos + b.deTransmisionDeAfectos + b.delResto

/-- [SOCIMI 6.1.c)] Base del «resto de los beneficios obtenidos»: el beneficio que no procede ni de
dividendos ni de transmisiones (lectura adoptada) o, con la otra lectura, lo que queda después de
descontar lo que las letras a) y b) mandan distribuir. -/
def Beneficios.baseDelResto (b : Beneficios) (c : Criterios := {}) : Centimos :=
  if c.elRestoSeClasificaPorSuOrigen = true then b.delResto
  else
    b.total -
      (aplicarPuntosBasicos b.deDividendos porcentajeDeLosBeneficiosDeDividendos +
        aplicarPuntosBasicos b.deTransmisionDeAfectos porcentajeDeLosBeneficiosDeTransmision)

/-- [SOCIMI 6.1] Distribución mínima del ejercicio: el 100 por 100 de los beneficios procedentes de
dividendos, al menos el 50 por ciento de los derivados de la transmisión y al menos el 80 por ciento del
resto. -/
def Beneficios.distribucionMinima (b : Beneficios) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos b.deDividendos porcentajeDeLosBeneficiosDeDividendos +
    aplicarPuntosBasicos b.deTransmisionDeAfectos porcentajeDeLosBeneficiosDeTransmision +
      aplicarPuntosBasicos (b.baseDelResto c) porcentajeDelRestoDeLosBeneficios

/-- [SOCIMI 6.1.a)] El 100 por 100 de los beneficios de dividendos es su importe íntegro. -/
theorem elCienPorCientoEsElImporteIntegro (x : Centimos) :
    aplicarPuntosBasicos x porcentajeDeLosBeneficiosDeDividendos = x := by
  unfold aplicarPuntosBasicos porcentajeDeLosBeneficiosDeDividendos
  exact Nat.mul_div_cancel x (by decide)

/-- [SOCIMI 6.1] Con la lectura del «resto» por su origen, la distribución mínima nunca supera el
beneficio del ejercicio: el precepto no obliga a repartir más de lo ganado. -/
theorem laDistribucionPorOrigenNoSuperaElBeneficio (b : Beneficios) :
    b.distribucionMinima { elRestoSeClasificaPorSuOrigen := true } ≤ b.total := by
  have hbase : b.baseDelResto { elRestoSeClasificaPorSuOrigen := true } = b.delResto := by
    unfold Beneficios.baseDelResto
    rfl
  unfold Beneficios.distribucionMinima Beneficios.total
  rw [hbase]
  have h1 : aplicarPuntosBasicos b.deDividendos porcentajeDeLosBeneficiosDeDividendos ≤
      b.deDividendos := by
    rw [elCienPorCientoEsElImporteIntegro]
    exact Nat.le_refl _
  have h2 := aplicarPuntosBasicos_le_importe b.deTransmisionDeAfectos
    porcentajeDeLosBeneficiosDeTransmision (by decide)
  have h3 := aplicarPuntosBasicos_le_importe b.delResto porcentajeDelRestoDeLosBeneficios (by decide)
  exact Nat.add_le_add (Nat.add_le_add h1 h2) h3

/-- [SOCIMI 6.1.b)] [SOCIMI 6.1.c)] Sólo los beneficios de transmisión se distribuyen al 50 por ciento: con
1.000 euros de transmisión y 1.000 del resto y ningún dividendo, la distribución mínima es de 1.300 euros
con la lectura por origen (500 y 800). -/
example : (⟨0, euros 1000, euros 1000⟩ : Beneficios).distribucionMinima = euros 1300 := by decide

/-- Con la lectura del resto como saldo, los mismos beneficios exigen 1.700 euros: 500 de la transmisión y
el 80 por ciento de los 1.500 que quedan. -/
example : (⟨0, euros 1000, euros 1000⟩ : Beneficios).distribucionMinima
    { elRestoSeClasificaPorSuOrigen := false } = euros 1700 := by decide

/-- [SOCIMI 6.1.a)] Los beneficios de dividendos se distribuyen íntegros: un ejemplo con 1.000 euros. -/
example : (⟨euros 1000, 0, 0⟩ : Beneficios).distribucionMinima = euros 1000 := by decide

/-- [SOCIMI 6.1.b), párrafo 3.º] La obligación de distribución no alcanza a la parte de los beneficios de
transmisión imputable a ejercicios en que la sociedad no tributaba por el régimen. -/
def beneficiosSujetosALaObligacion (deTransmision imputableAEjerciciosSinElRegimen : Centimos) : Centimos :=
  deTransmision - imputableAEjerciciosSinElRegimen

/-- [SOCIMI 6.1.b), párrafo 3.º] De 1.000 euros de beneficios de transmisión, 400 imputables a ejercicios
anteriores al régimen, la obligación alcanza solo a 600. -/
example : beneficiosSujetosALaObligacion (euros 1000) (euros 400) = euros 600 := by decide

/-- [SOCIMI 6.1.b)] Distribución del ejercicio: lo que se distribuye con cargo a cada clase de beneficio y lo
que se reinvierte de los de transmisión, con los plazos del precepto. -/
structure Distribucion where
  beneficios : Beneficios := {}
  /-- [SOCIMI 6.1.a)] Importe distribuido con cargo a los beneficios procedentes de dividendos. -/
  distribuidoDeDividendos : Centimos := 0
  /-- [SOCIMI 6.1.b)] Importe distribuido con cargo a los beneficios de transmisión. -/
  distribuidoDeTransmision : Centimos := 0
  /-- [SOCIMI 6.1.c)] Importe distribuido con cargo al resto de los beneficios. -/
  distribuidoDelResto : Centimos := 0
  /-- [SOCIMI 6.1.b)] Importe de los beneficios de transmisión reinvertido en inmuebles o participaciones
  afectos al objeto social. -/
  reinvertidoDeTransmision : Centimos := 0
  /-- Meses transcurridos desde la conclusión del ejercicio hasta el acuerdo de distribución. -/
  mesesHastaElAcuerdo : Nat := 0
  /-- Meses transcurridos desde el acuerdo hasta el pago del dividendo. -/
  mesesHastaElPago : Nat := 0
  /-- [SOCIMI 6.1.b)] Meses transcurridos desde la transmisión hasta la reinversión. -/
  mesesHastaLaReinversion : Nat := 0
  /-- [SOCIMI 6.1.b), párrafo 3.º] Parte de los beneficios de transmisión imputable a ejercicios en que la
  sociedad no tributaba por el régimen, que queda fuera de la obligación de distribuir. -/
  imputableAEjerciciosSinElRegimen : Centimos := 0
  deriving Repr

/-- Importe total distribuido. -/
def Distribucion.importeDistribuido (d : Distribucion) : Centimos :=
  d.distribuidoDeDividendos + d.distribuidoDeTransmision + d.distribuidoDelResto

/-- [SOCIMI 6.1, párrafo final] El acuerdo de distribución se adopta dentro de los seis meses posteriores a la
conclusión del ejercicio y el dividendo se paga dentro del mes siguiente al acuerdo. -/
def Distribucion.enPlazo (d : Distribucion) : Prop :=
  d.mesesHastaElAcuerdo ≤ mesesParaAcordarLaDistribucion ∧
    d.mesesHastaElPago ≤ mesesParaPagarElDividendo

instance (d : Distribucion) : Decidable d.enPlazo := inferInstanceAs (Decidable (_ ∧ _))

/-- [SOCIMI 6.1.b)] La reinversión de los beneficios de transmisión no distribuidos ha de hacerse en los tres
años posteriores a la transmisión; si no hay nada que reinvertir, el plazo no juega. -/
def Distribucion.reinversionEnPlazo (d : Distribucion) : Prop :=
  d.reinvertidoDeTransmision = 0 ∨ d.mesesHastaLaReinversion ≤ mesesDeReinversion

instance (d : Distribucion) : Decidable d.reinversionEnPlazo :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [SOCIMI 6.1] Se cumple la obligación si el acuerdo y el pago están en plazo; si se distribuye el 100 por 100
de los beneficios de dividendos y al menos el 50 por ciento de los de transmisión; si los beneficios de
transmisión quedan cubiertos entre lo distribuido y lo reinvertido en plazo; y si se distribuye al menos el 80
por ciento del resto. La reinversión solo se computa frente a los beneficios de transmisión, porque es la única
letra que la admite, y tanto el 50 por ciento como la cobertura se miden sobre los beneficios de transmisión que
quedan sujetos a la obligación, sin la parte imputable a ejercicios en que la sociedad no tributaba por el
régimen ([SOCIMI 6.1.b], párrafo 3.º). -/
def Distribucion.cumple (d : Distribucion) (c : Criterios := {}) : Prop :=
  d.enPlazo ∧
    aplicarPuntosBasicos d.beneficios.deDividendos porcentajeDeLosBeneficiosDeDividendos ≤
        d.distribuidoDeDividendos ∧
      aplicarPuntosBasicos
          (beneficiosSujetosALaObligacion d.beneficios.deTransmisionDeAfectos
            d.imputableAEjerciciosSinElRegimen)
          porcentajeDeLosBeneficiosDeTransmision ≤ d.distribuidoDeTransmision ∧
        beneficiosSujetosALaObligacion d.beneficios.deTransmisionDeAfectos
            d.imputableAEjerciciosSinElRegimen ≤
          d.distribuidoDeTransmision + d.reinvertidoDeTransmision ∧
          aplicarPuntosBasicos (d.beneficios.baseDelResto c) porcentajeDelRestoDeLosBeneficios ≤
              d.distribuidoDelResto ∧
            d.reinversionEnPlazo

instance (d : Distribucion) (c : Criterios) : Decidable (d.cumple c) := by
  unfold Distribucion.cumple
  infer_instance

/-- [SOCIMI 6.1] Distribución que cumple: 1.000 euros de transmisión y 1.000 del resto, sin dividendos. Se
distribuyen los 500 exigibles de la transmisión, se reinvierten los otros 500, se distribuyen los 800 del resto
y el acuerdo y el pago van en plazo. -/
def distribucionQueCumple : Distribucion :=
  { beneficios := { deTransmisionDeAfectos := euros 1000, delResto := euros 1000 },
    distribuidoDeTransmision := euros 500, distribuidoDelResto := euros 800,
    reinvertidoDeTransmision := euros 500, mesesHastaElAcuerdo := 5, mesesHastaElPago := 1,
    mesesHastaLaReinversion := 36 }

/-- [SOCIMI 6.1] Esa distribución cumple el artículo. -/
example : distribucionQueCumple.cumple := by decide

/-- [SOCIMI 6.1.b), párrafo 3.º] Distribución de 1.000 euros de beneficios de transmisión de los que 400 son
imputables a ejercicios en que la sociedad no tributaba por el régimen: se distribuyen 300, se reinvierten 300 y
se distribuyen los 800 del resto. -/
def distribucionConParteImputableAlPeriodoAnterior : Distribucion :=
  { beneficios := { deTransmisionDeAfectos := euros 1000, delResto := euros 1000 },
    imputableAEjerciciosSinElRegimen := euros 400, distribuidoDeTransmision := euros 300,
    distribuidoDelResto := euros 800, reinvertidoDeTransmision := euros 300, mesesHastaElAcuerdo := 5,
    mesesHastaElPago := 1, mesesHastaLaReinversion := 36 }

/-- [SOCIMI 6.1.b), párrafo 3.º] La distribución cumple: sobre los 600 euros sujetos a la obligación, el 50 por
ciento son 300, que es lo distribuido, y los 600 quedan cubiertos con otros 300 reinvertidos. -/
example : distribucionConParteImputableAlPeriodoAnterior.cumple := by decide

/-- [SOCIMI 6.1.b), párrafo 3.º] Los mismos 300 euros distribuidos y 300 reinvertidos no bastarían si la obligación
se midiera sobre los 1.000 íntegros, como muestra la misma distribución sin la parte imputable al período
anterior. -/
example : ¬ ({ distribucionConParteImputableAlPeriodoAnterior with
    imputableAEjerciciosSinElRegimen := 0 } : Distribucion).cumple := by decide

/-- [SOCIMI 6.1.a)] Distribución que pretende cubrir los dividendos con reinversión: 1.000 euros de dividendos,
800 distribuidos y 800 reinvertidos. -/
def distribucionQueReinvierteEnLugarDeDistribuir : Distribucion :=
  { beneficios := { deDividendos := euros 1000 }, distribuidoDeDividendos := euros 800,
    reinvertidoDeTransmision := euros 800, mesesHastaElAcuerdo := 5, mesesHastaElPago := 1 }

/-- [SOCIMI 6.1.a)] La reinversión no cubre lo que la letra a) exige distribuir en metálico. -/
example : ¬ distribucionQueReinvierteEnLugarDeDistribuir.cumple := by decide

/-- Distribución acordada a los siete meses de la conclusión del ejercicio. -/
def distribucionConAcuerdoTardio : Distribucion :=
  { beneficios := { deDividendos := euros 1000 }, distribuidoDeDividendos := euros 2000,
    mesesHastaElAcuerdo := 7, mesesHastaElPago := 1 }

/-- Un acuerdo a los siete meses incumple el plazo de seis, aunque se distribuya todo el beneficio. -/
example : ¬ distribucionConAcuerdoTardio.cumple := by decide

/-- Distribución pagada a los dos meses del acuerdo. -/
def distribucionConPagoTardio : Distribucion :=
  { beneficios := { deDividendos := euros 1000 }, distribuidoDeDividendos := euros 2000,
    mesesHastaElAcuerdo := 6, mesesHastaElPago := 2 }

/-- Pagar a los dos meses del acuerdo incumple el plazo de un mes del párrafo final del art. 6.1. -/
example : ¬ distribucionConPagoTardio.cumple := by decide

/-- Distribución con 1.000 euros de beneficios de transmisión de los que se distribuyen 500 y se reinvierten
300. -/
def distribucionConTransmisionSinCubrir : Distribucion :=
  { beneficios := { deTransmisionDeAfectos := euros 1000 }, distribuidoDeTransmision := euros 500,
    reinvertidoDeTransmision := euros 300, mesesHastaElAcuerdo := 6, mesesHastaElPago := 1,
    mesesHastaLaReinversion := 36 }

/-- [SOCIMI 6.1.b)] Los beneficios de transmisión no cubiertos por la distribución ni por la reinversión dejan la
obligación incumplida. -/
example : ¬ distribucionConTransmisionSinCubrir.cumple := by decide

/-- La misma distribución, pero con la reinversión hecha a los treinta y siete meses. -/
def distribucionConReinversionTardia : Distribucion :=
  { beneficios := { deTransmisionDeAfectos := euros 1000 }, distribuidoDeTransmision := euros 500,
    reinvertidoDeTransmision := euros 500, mesesHastaElAcuerdo := 6, mesesHastaElPago := 1,
    mesesHastaLaReinversion := 37 }

/-- [SOCIMI 6.1.b)] La reinversión fuera del plazo de tres años deja de computar y la obligación se incumple. -/
example : ¬ distribucionConReinversionTardia.cumple := by decide

/-- [SOCIMI 6.1] El reparto mínimo es un suelo: distribuir por encima del mínimo cumple. -/
theorem distribuirDeMasCumpleLoDistribuido (d : Distribucion) (c : Criterios) (extra : Centimos)
    (h : d.cumple c) :
    ({ d with distribuidoDelResto := d.distribuidoDelResto + extra }).cumple c := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  exact ⟨h1, h2, h3, h4, Nat.le_trans h5 (Nat.le_add_right _ _), h6⟩

/-- [SOCIMI 6.2] La distribución del dividendo con cargo a reservas procedentes de beneficios de un ejercicio
en que se aplicó el régimen se adopta obligatoriamente con el acuerdo de distribución del apartado 1. -/
def distribucionConCargoAReservas (conAcuerdoDelApartadoUno : Bool) : Prop :=
  conAcuerdoDelApartadoUno = true

instance (b : Bool) : Decidable (distribucionConCargoAReservas b) :=
  inferInstanceAs (Decidable (_ = true))

example : distribucionConCargoAReservas true := by decide
example : ¬ distribucionConCargoAReservas false := by decide

/-- [SOCIMI 6.3] La reserva legal no puede exceder del 20 por ciento del capital social y los estatutos no
pueden establecer ninguna otra reserva indisponible. -/
def reservaLegalAdmisible (capital reservaLegal : Centimos) (otraReservaIndisponible : Bool) : Prop :=
  reservaLegal * 10000 ≤ topeDeLaReservaLegal * capital ∧ otraReservaIndisponible = false

instance (capital reservaLegal : Centimos) (otra : Bool) :
    Decidable (reservaLegalAdmisible capital reservaLegal otra) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con 5.000.000 de capital social, una reserva legal de 1.000.000 de euros es exactamente el 20 por
ciento y cabe. -/
example : reservaLegalAdmisible (euros 5000000) (euros 1000000) false := by decide
/-- Un céntimo más no cabe. -/
example : ¬ reservaLegalAdmisible (euros 5000000) (eurosC 1000000 1) false := by decide
/-- Cualquier otra reserva indisponible incumple el art. 6.3. -/
example : ¬ reservaLegalAdmisible (euros 5000000) (euros 500000) true := by decide

/-! ## Opción, renuncia e incompatibilidad (art. 8) -/

/-- [SOCIMI 8.1] Opción por el régimen fiscal especial: acuerdo de la junta general de accionistas y
comunicación a la Delegación de la Agencia Estatal de Administración Tributaria. -/
structure Opcion where
  adoptadaPorLaJuntaGeneral : Bool := false
  /-- Meses entre la comunicación y la conclusión del período impositivo. -/
  mesesAntesDeLaConclusion : Nat := 0
  deriving Repr

/-- [SOCIMI 8.1] La comunicación ha de hacerse antes de los tres últimos meses previos a la conclusión del
período impositivo. -/
def Opcion.comunicacionEnPlazo (o : Opcion) (c : Criterios := {}) : Prop :=
  if c.laComunicacionTresMesesAntesEstaEnPlazo = true then 3 ≤ o.mesesAntesDeLaConclusion
  else 3 < o.mesesAntesDeLaConclusion

instance (o : Opcion) (c : Criterios) : Decidable (o.comunicacionEnPlazo c) := by
  unfold Opcion.comunicacionEnPlazo
  infer_instance

/-- [SOCIMI 8.1] La opción se aplica si la adopta la junta general y se comunica en plazo; la comunicación
tardía impide aplicar el régimen en el período. -/
def Opcion.aplicable (o : Opcion) (c : Criterios := {}) : Prop :=
  o.adoptadaPorLaJuntaGeneral = true ∧ o.comunicacionEnPlazo c

instance (o : Opcion) (c : Criterios) : Decidable (o.aplicable c) := by
  unfold Opcion.aplicable
  infer_instance

/-- Comunicada cuatro meses antes de la conclusión, la opción se aplica. -/
example : Opcion.aplicable { adoptadaPorLaJuntaGeneral := true, mesesAntesDeLaConclusion := 4 } := by
  decide

/-- Comunicada dos meses antes, llega tarde y el régimen no se aplica en el período. -/
example : ¬ Opcion.aplicable
    { adoptadaPorLaJuntaGeneral := true, mesesAntesDeLaConclusion := 2 } := by decide

/-- Sin acuerdo de la junta general no hay opción, por muy en plazo que esté la comunicación. -/
example : ¬ Opcion.aplicable { mesesAntesDeLaConclusion := 12 } := by decide

/-- [SOCIMI 8.1] La comunicación presentada exactamente tres meses antes está en plazo con una lectura y
fuera de plazo con la otra: la opción no se aplica con la lectura adoptada. -/
theorem losTresMesesExactosDependenDelCriterio (o : Opcion) (h : o.mesesAntesDeLaConclusion = 3) :
    o.comunicacionEnPlazo { laComunicacionTresMesesAntesEstaEnPlazo := true } ∧
      ¬ o.comunicacionEnPlazo { laComunicacionTresMesesAntesEstaEnPlazo := false } := by
  constructor
  · unfold Opcion.comunicacionEnPlazo
    simp [h]
  · unfold Opcion.comunicacionEnPlazo
    simp [h]

/-- [SOCIMI 8.3] Regímenes del Título VII de la Ley 27/2014 incompatibles con el de las SOCIMI, salvo las
tres excepciones del precepto. -/
inductive RegimenDelTituloSiete where
  /-- Régimen de las fusiones, escisiones, aportaciones de activos, canje de valores y cambio de domicilio
  de una sociedad europea. -/
  | reestructuracion
  /-- Régimen de transparencia fiscal internacional. -/
  | transparenciaFiscalInternacional
  /-- Régimen de determinados contratos de arrendamiento financiero. -/
  | arrendamientoFinanciero
  /-- Cualquier otro régimen especial del Título VII. -/
  | otroRegimenEspecial
  deriving Repr, DecidableEq

/-- [SOCIMI 8.3] La opción por el régimen de las SOCIMI es incompatible con los regímenes especiales del
Título VII, excepto los tres que el precepto exceptúa. -/
def RegimenDelTituloSiete.esCompatible : RegimenDelTituloSiete → Prop
  | .reestructuracion => True
  | .transparenciaFiscalInternacional => True
  | .arrendamientoFinanciero => True
  | .otroRegimenEspecial => False

instance : DecidablePred RegimenDelTituloSiete.esCompatible := fun r => by
  cases r <;> simp only [RegimenDelTituloSiete.esCompatible] <;> infer_instance

example : RegimenDelTituloSiete.reestructuracion.esCompatible := by decide
example : ¬ RegimenDelTituloSiete.otroRegimenEspecial.esCompatible := by decide

/-- [SOCIMI 8.3] La incompatibilidad alcanza a todo régimen del Título VII que no sea una de las tres
excepciones. -/
theorem soloLasTresExcepcionesSonCompatibles (r : RegimenDelTituloSiete)
    (h : r.esCompatible) :
    r = .reestructuracion ∨ r = .transparenciaFiscalInternacional ∨
      r = .arrendamientoFinanciero := by
  cases r <;> simp_all [RegimenDelTituloSiete.esCompatible]


/-- [SOCIMI 8.2] Vigencia del régimen: se aplica en el período impositivo que finaliza con posterioridad a
la comunicación de la opción y en los sucesivos que concluyan antes de que se comunique la renuncia. -/
structure VigenciaDelRegimen where
  /-- El período impositivo finaliza después de la comunicación de la opción. -/
  finalizaDespuesDeLaComunicacion : Bool := false
  /-- La renuncia se ha comunicado antes de la conclusión del período. -/
  renunciaComunicadaAntesDeLaConclusion : Bool := false
  deriving Repr

/-- [SOCIMI 8.2] El régimen se aplica en el período que finaliza tras la comunicación y en los sucesivos
mientras no se comunique la renuncia. -/
def VigenciaDelRegimen.seAplica (v : VigenciaDelRegimen) : Prop :=
  v.finalizaDespuesDeLaComunicacion = true ∧ v.renunciaComunicadaAntesDeLaConclusion = false

instance (v : VigenciaDelRegimen) : Decidable v.seAplica :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ finalizaDespuesDeLaComunicacion := true } : VigenciaDelRegimen).seAplica := by decide

/-- [SOCIMI 8.2] Período en el que la opción se comunicó a tiempo pero la renuncia se comunicó antes de su
conclusión. -/
def vigenciaConRenuncia : VigenciaDelRegimen :=
  { finalizaDespuesDeLaComunicacion := true, renunciaComunicadaAntesDeLaConclusion := true }

/-- [SOCIMI 8.2] Comunicada la renuncia antes de la conclusión, el régimen no se aplica en ese período. -/
example : ¬ vigenciaConRenuncia.seAplica := by decide

/-- [SOCIMI 8.2] La renuncia es lo único que interrumpe la aplicación del régimen: el mismo período deja de
estar cubierto en cuanto se comunica antes de su conclusión. -/
theorem laRenunciaInterrumpeLaAplicacion (v : VigenciaDelRegimen)
    (h : v.renunciaComunicadaAntesDeLaConclusion = true) : ¬ v.seAplica := by
  unfold VigenciaDelRegimen.seAplica
  simp [h]

/-! ## Régimen fiscal de la sociedad: el cero por ciento (art. 9.1) -/

/-- [SOCIMI 9.1] Liquidación de la entidad acogida al régimen. -/
structure Liquidacion where
  /-- Base imponible del período. -/
  baseImponible : Centimos := 0
  /-- Bases imponibles negativas de períodos anteriores pendientes de compensación. -/
  basesImponiblesNegativasPendientes : Centimos := 0
  /-- Deducciones y bonificaciones de los capítulos II, III y IV del Título VI pendientes de aplicar. -/
  deduccionesYBonificacionesPendientes : Centimos := 0
  deriving Repr

/-- [SOCIMI 9.1] Las entidades acogidas tributan al tipo de gravamen del cero por ciento en el Impuesto
sobre Sociedades. -/
def Liquidacion.cuotaIntegra (l : Liquidacion) : Centimos :=
  aplicarTipo l.baseImponible tipoDeGravamenSocimi

/-- [SOCIMI 9.1] Al tipo del cero por ciento no se compensan las bases imponibles negativas del art. 25 del
texto refundido ni se aplican las deducciones y bonificaciones de los capítulos II a IV del Título VI: la
cuota líquida es la cuota íntegra. -/
def Liquidacion.cuotaLiquida (l : Liquidacion) : Centimos := l.cuotaIntegra

/-- [SOCIMI 9.1] La cuota es cero cualquiera que sea la base imponible. -/
theorem laCuotaEsCeroCualquieraQueSeaLaBase (l : Liquidacion) : l.cuotaLiquida = 0 := by
  unfold Liquidacion.cuotaLiquida Liquidacion.cuotaIntegra aplicarTipo aplicarPuntosBasicos
    tipoDeGravamenSocimi
  simp

/-- [SOCIMI 9.1] Una SOCIMI con un millón de euros de base, 300.000 de bases negativas y 100.000 de
deducciones pendientes no ingresa nada: al cero por ciento no hay compensación ni deducción que aplicar. -/
example : (⟨euros 1000000, euros 300000, euros 100000⟩ : Liquidacion).cuotaLiquida = 0 := by decide

/-- [SOCIMI 9.1, párrafos 3.º y 4.º] Bien cuyo plazo de permanencia del art. 3.3 se ha incumplido. -/
inductive BienConPlazoIncumplido where
  /-- Inmueble que no permanece arrendado los tres años. -/
  | inmueble
  /-- Participación que no se mantiene en el activo los tres años. -/
  | participacion
  deriving Repr, DecidableEq

/-- [SOCIMI 9.1, párrafos 3.º y 4.º] Rentas que se regularizan: en los inmuebles, todas las generadas por
ellos en todos los períodos en que se aplicó el régimen; en las participaciones, la parte de la renta
generada con ocasión de la transmisión. -/
def rentasQueSeRegularizan : BienConPlazoIncumplido → Centimos → Centimos → Centimos
  | .inmueble, rentasDelInmueble, _ => rentasDelInmueble
  | .participacion, _, rentaDeLaTransmision => rentaDeLaTransmision

/-- [SOCIMI 9.1, párrafos 3.º a 5.º] Las rentas regularizadas tributan según el régimen general y el tipo general
de gravamen. -/
def cuotaDeLaRegularizacion (b : BienConPlazoIncumplido) (rentasDelInmueble
    rentaDeLaTransmision : Centimos) : Centimos :=
  aplicarPuntosBasicos (rentasQueSeRegularizan b rentasDelInmueble rentaDeLaTransmision)
    tipoGeneralDelImpuestoSobreSociedades

-- ENLACE: LIS art. 137.3 del texto refundido de 2004 (Real Decreto Legislativo 4/2004): el párrafo 6.º del
-- art. 9.1 de la Ley 11/2009 reenvía a sus términos la forma de practicar estas regularizaciones, pero ese texto
-- no está en `fuentes/` —la Ley 11/2009 se contrasta con su propio consolidado y el módulo del Impuesto sobre
-- Sociedades formaliza la Ley 27/2014—, de modo que solo se modela lo que fija la Ley de SOCIMI: qué rentas se
-- regularizan y que tributan al tipo general.

/-- [SOCIMI 9.1, párrafos 3.º y 4.º] El incumplimiento de un inmueble regulariza todas sus rentas y el de
una participación solo la renta de la transmisión: con 100.000 euros de rentas del inmueble y 30.000 de
transmisión, la base de la regularización es 100.000 y 30.000, respectivamente. -/
theorem laRegularizacionAlcanzaARentasDistintas :
    rentasQueSeRegularizan .inmueble (euros 100000) (euros 30000) = euros 100000 ∧
      rentasQueSeRegularizan .participacion (euros 100000) (euros 30000) = euros 30000 := by
  decide

/-- [SOCIMI 9.1] Regularizadas las rentas, la cuota se calcula al tipo general: 25.000 euros sobre 100.000
al 25 por ciento. -/
example : cuotaDeLaRegularizacion .inmueble (euros 100000) 0 = euros 25000 := by decide

/-! ## Gravamen especial sobre los dividendos (arts. 9.2, 9.3 y 10.3) -/

/-- [SOCIMI 9.2] [SOCIMI 10.3] Socio de la SOCIMI a efectos del gravamen especial sobre los dividendos. -/
structure Socio where
  /-- Participación en el capital social, en puntos básicos (500 = 5 por ciento). -/
  participacion : PuntosBasicos := 0
  /-- [SOCIMI 10.3] El socio ha notificado a la entidad, en los diez días siguientes al pago, que los
  dividendos tributan en su sede al menos al 10 por ciento. -/
  haNotificadoLaTributacionEnSuSede : Bool := false
  /-- Tipo de gravamen al que tributan los dividendos en sede del socio, en puntos básicos. -/
  tipoEnSuSede : PuntosBasicos := 0
  /-- [SOCIMI 9.2, párrafo 2.º] Es una entidad a la que resulta de aplicación esta Ley. -/
  esEntidadAcogidaALaLey : Bool := false
  /-- [SOCIMI 9.3] Es una entidad no residente del art. 2.1.b). -/
  esEntidadNoResidenteDelArticuloDosUnoB : Bool := false
  /-- [SOCIMI 9.3] Sus socios con participación igual o superior al 5 por ciento acreditan tributar por los
  dividendos al menos al 10 por ciento. -/
  acreditaElDiezPorCientoDeSusSocios : Bool := false
  deriving Repr

/-- [SOCIMI 10.3] De no existir la notificación, se entiende que los dividendos están exentos o tributan a
un tipo de gravamen inferior al 10 por ciento: sin notificación el socio se tiene por no gravado al 10 por
ciento aunque declare un tipo superior. -/
def Socio.tributaAlMenosAlDiezPorCiento (s : Socio) : Bool :=
  s.haNotificadoLaTributacionEnSuSede &&
    decide (tipoMinimoDelSocioEnElGravamen ≤ s.tipoEnSuSede)

/-- [SOCIMI 9.3] Queda fuera del gravamen la entidad no residente del art. 2.1.b) cuyos socios del 5 por
ciento acreditan tributación de, al menos, el 10 por ciento. -/
def Socio.exentoPorElApartadoTres (s : Socio) : Bool :=
  s.esEntidadNoResidenteDelArticuloDosUnoB && s.acreditaElDiezPorCientoDeSusSocios

/-- [SOCIMI 9.2] [SOCIMI 9.3] Sujeción al gravamen especial: participación igual o superior al 5 por
ciento, dividendo exento o gravado por debajo del 10 por ciento en sede del socio y ninguna de las dos
exclusiones. -/
def Socio.sujetoAlGravamenEspecial (s : Socio) : Prop :=
  umbralDeParticipacionDelGravamen ≤ s.participacion ∧
    s.tributaAlMenosAlDiezPorCiento = false ∧ s.esEntidadAcogidaALaLey = false ∧
      s.exentoPorElApartadoTres = false

instance (s : Socio) : Decidable s.sujetoAlGravamenEspecial := by
  unfold Socio.sujetoAlGravamenEspecial
  infer_instance

/-- [SOCIMI 9.2] Cuota del gravamen especial: el 19 por ciento del importe íntegro del dividendo, con la
consideración de cuota del Impuesto sobre Sociedades. -/
def Socio.gravamenEspecialSobreElDividendo (s : Socio) (dividendo : Centimos) : Centimos :=
  if s.sujetoAlGravamenEspecial then
    aplicarPuntosBasicos dividendo tipoDelGravamenEspecialSobreDividendos
  else 0

/-- [SOCIMI 9.2] Socio con el 5 por ciento que reparte dividendos sin notificar nada a la entidad. -/
def socioDelCincoPorCiento : Socio := { participacion := 500 }

/-- Socio con el 5 por ciento que ha notificado que tributa en su sede al menos al 10 por ciento. -/
def socioDelCincoPorCientoQueTributaAlDiez : Socio :=
  { participacion := 500, haNotificadoLaTributacionEnSuSede := true, tipoEnSuSede := 1000 }

/-- [SOCIMI 9.2, párrafo 2.º] Socio que es a su vez una entidad a la que se aplica la Ley. -/
def socioEntidadAcogida : Socio := { participacion := 800, esEntidadAcogidaALaLey := true }

/-- [SOCIMI 9.3] Socio que es una entidad no residente del art. 2.1.b) y que acredita el 10 por ciento de
sus propios socios. -/
def socioNoResidenteDelArticuloDosUnoB : Socio :=
  { participacion := 700, esEntidadNoResidenteDelArticuloDosUnoB := true,
    acreditaElDiezPorCientoDeSusSocios := true }

/-- [SOCIMI 9.2] Un socio con el 5 por ciento que no notifica y recibe un dividendo de 1.000.000 de euros
soporta un gravamen de 190.000 euros. -/
example : socioDelCincoPorCiento.gravamenEspecialSobreElDividendo (euros 1000000) = euros 190000 := by
  decide

/-- Un socio con el 5 por ciento que ha notificado que tributa al 10 por ciento no soporta el gravamen. -/
example : socioDelCincoPorCientoQueTributaAlDiez.gravamenEspecialSobreElDividendo (euros 1000000) = 0 := by
  decide

/-- [SOCIMI 9.2] Con el 4,99 por ciento de participación no hay gravamen, por mucho que el socio no tribute.
-/
example : ({ participacion := 499 } : Socio).gravamenEspecialSobreElDividendo (euros 1000000) = 0 := by
  decide

/-- [SOCIMI 9.2, párrafo 2.º] Si el socio es una entidad a la que se aplica la Ley, no hay gravamen. -/
example : socioEntidadAcogida.gravamenEspecialSobreElDividendo (euros 1000000) = 0 := by decide

/-- [SOCIMI 9.3] La entidad no residente del art. 2.1.b) que acredita el 10 por ciento en sus socios del 5
por ciento queda fuera del gravamen. -/
example : socioNoResidenteDelArticuloDosUnoB.gravamenEspecialSobreElDividendo (euros 1000000) = 0 := by
  decide

/-- El truncado al céntimo del caso de las simplificaciones: un dividendo de un céntimo no soporta
gravamen, porque los 0,19 céntimos que le corresponden al 19 por ciento se truncan a cero. -/
example : aplicarPuntosBasicos 1 tipoDelGravamenEspecialSobreDividendos = 0 := by decide

/-- [SOCIMI 9.2] El gravamen es el 19 por ciento del importe íntegro: con un socio sujeto, la cuota es el
producto del dividendo por 1.900 puntos básicos. -/
theorem elGravamenEsElDiecinuevePorCiento (s : Socio) (d : Centimos)
    (h : s.sujetoAlGravamenEspecial) :
    s.gravamenEspecialSobreElDividendo d = d * 1900 / 10000 := by
  unfold Socio.gravamenEspecialSobreElDividendo
  rw [ite_eq_left h]
  rfl

/-- [SOCIMI 9.2] Sin dividendo no hay cuota, aunque el socio esté sujeto. -/
theorem sinDividendoNoHayGravamen (s : Socio) : s.gravamenEspecialSobreElDividendo 0 = 0 := by
  unfold Socio.gravamenEspecialSobreElDividendo
  split <;> simp [aplicarPuntosBasicos]

/-- [SOCIMI 9.2] El gravamen no alcanza al socio que no llega al 5 por ciento. -/
theorem elSocioQueNoLlegaAlCincoPorCientoNoSoportaElGravamen (s : Socio)
    (h : s.participacion < umbralDeParticipacionDelGravamen) : ¬ s.sujetoAlGravamenEspecial := by
  unfold Socio.sujetoAlGravamenEspecial
  rintro ⟨h5, -⟩
  exact absurd h5 (Nat.not_le.mpr h)

/-- [SOCIMI 10.3] La falta de notificación hace nacer el gravamen: sin ella se entiende que el dividendo está
exento o tributa por debajo del 10 por ciento. -/
theorem laFaltaDeNotificacionHaceNacerElGravamen (s : Socio)
    (h5 : umbralDeParticipacionDelGravamen ≤ s.participacion)
    (hn : s.haNotificadoLaTributacionEnSuSede = false)
    (he : s.esEntidadAcogidaALaLey = false)
    (ha : s.acreditaElDiezPorCientoDeSusSocios = false) :
    s.sujetoAlGravamenEspecial := by
  unfold Socio.sujetoAlGravamenEspecial Socio.tributaAlMenosAlDiezPorCiento
    Socio.exentoPorElApartadoTres
  simp [h5, hn, he, ha]

/-- [SOCIMI 9.2] Un socio del 10 por ciento que no notifica soporta el gravamen del 19 por ciento sobre un dividendo
íntegro de 1.000.000 de euros, que son 190.000 euros de cuota. -/
example : ({ participacion := 1000 } : Socio).gravamenEspecialSobreElDividendo (euros 1000000) =
    euros 190000 := by decide

/-- [SOCIMI 9.2] Socio que notifica tributar en su sede al 9,99 por ciento. -/
def socioDelCincoPorCientoQueNotificaElNueveNoventaYNueve : Socio :=
  { participacion := 500, haNotificadoLaTributacionEnSuSede := true, tipoEnSuSede := 999 }

/-- [SOCIMI 9.2] Un socio que notifica tributar al 9,99 por ciento sigue sujeto al gravamen: el umbral del
precepto es el 10 por ciento, no el que el socio declare. -/
example : socioDelCincoPorCientoQueNotificaElNueveNoventaYNueve.gravamenEspecialSobreElDividendo
    (euros 1000000) = euros 190000 := by decide

/-- [SOCIMI 10.2.c)] Transmisión de la participación en el capital de una SOCIMI. -/
structure TransmisionDeLaParticipacion where
  /-- El transmitente es un contribuyente del Impuesto sobre la Renta de no Residentes sin establecimiento
  permanente. -/
  esNoResidenteSinEstablecimientoPermanente : Bool := false
  participacion : PuntosBasicos := 0
  deriving Repr

/-- [SOCIMI 10.2.c)] No se aplica la exención del art. 14.1.i) del texto refundido de la Ley del Impuesto
sobre la Renta de no Residentes cuando el transmitente es un no residente sin establecimiento permanente
con participación igual o superior al 5 por ciento. -/
def TransmisionDeLaParticipacion.seAplicaLaExencion
    (t : TransmisionDeLaParticipacion) : Prop :=
  t.esNoResidenteSinEstablecimientoPermanente = false ∨
    t.participacion < umbralDeParticipacionDelGravamen

instance (t : TransmisionDeLaParticipacion) : Decidable t.seAplicaLaExencion :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [SOCIMI 10.2.c)] Un no residente sin establecimiento permanente con el 5 por ciento no aplica la
exención; con el 4,99 por ciento, sí. -/
theorem elNoResidenteDelCincoPorCientoNoTieneLaExencion :
    ¬ (⟨true, 500⟩ : TransmisionDeLaParticipacion).seAplicaLaExencion ∧
      (⟨true, 499⟩ : TransmisionDeLaParticipacion).seAplicaLaExencion := by
  decide

/-- [SOCIMI 10.1] Perceptor del dividendo distribuido con cargo a beneficios o reservas del régimen. -/
inductive Perceptor where
  /-- Contribuyente del Impuesto sobre Sociedades o del Impuesto sobre la Renta de no Residentes con
  establecimiento permanente. -/
  | sociedadYNoResidenteConEstablecimientoPermanente
  /-- Contribuyente del Impuesto sobre la Renta de las Personas Físicas. -/
  | personaFisica
  /-- Contribuyente del Impuesto sobre la Renta de no Residentes sin establecimiento permanente. -/
  | noResidenteSinEstablecimientoPermanente
  deriving Repr, DecidableEq

/-- [SOCIMI 10.1] [SOCIMI 10.2] Norma a la que el precepto remite el dividendo y la renta de la transmisión
de la participación. -/
inductive NormaAplicable where
  /-- Art. 21 de la Ley 27/2014: la exención no se aplica al dividendo ni a la renta positiva. -/
  | exencionDelArticulo21Excluida
  /-- Art. 25.1.a) de la Ley 35/2006, del Impuesto sobre la Renta de las Personas Físicas. -/
  | articulo25DeLaLey35_2006
  /-- Art. 24.1 del texto refundido de la Ley del Impuesto sobre la Renta de no Residentes. -/
  | articulo24DelTextoRefundidoDeNoResidentes
  /-- Art. 37.1.a) de la Ley 35/2006: la ganancia o pérdida patrimonial del socio persona física. -/
  | articulo37DeLaLey35_2006
  /-- Art. 14.1.i) del texto refundido de la Ley del Impuesto sobre la Renta de no Residentes, aplicable al no
  residente sin establecimiento permanente con participación inferior al 5 por ciento. -/
  | articulo14DelTextoRefundidoDeNoResidentes
  /-- Art. 14.1.i) del mismo texto refundido, cuya exención se excluye por alcanzar el 5 por ciento. -/
  | articulo14DelTextoRefundidoDeNoResidentesExcluido
  deriving Repr, DecidableEq

-- ENLACE: LIS art. 21 (ValoracionYExencionParticipaciones), LIRPF arts. 25.1.a) (CapitalMobiliario) y 37.1.a)
-- (GananciasPatrimoniales) y TRLIRNR arts. 14.1.i), 24.1 y 31 (NoResidentes): la Ley 11/2009 no fija el
-- contenido de esas normas, solo cuál de ellas rige el dividendo y la renta de la transmisión, de modo que aquí
-- se nombra la norma sin reproducir su cálculo y el módulo sigue importando solo `IS/Tipos`.

/-- [SOCIMI 10.1.a)] [SOCIMI 10.1.b)] [SOCIMI 10.1.c)] El dividendo no se beneficia de la exención del art.
21 de la Ley 27/2014 cuando el perceptor es del Impuesto sobre Sociedades o no residente con establecimiento
permanente; para los demás perceptores el precepto se remite a su propia norma. -/
def Perceptor.normaDelDividendo : Perceptor → NormaAplicable
  | .sociedadYNoResidenteConEstablecimientoPermanente => .exencionDelArticulo21Excluida
  | .personaFisica => .articulo25DeLaLey35_2006
  | .noResidenteSinEstablecimientoPermanente => .articulo24DelTextoRefundidoDeNoResidentes

/-- [SOCIMI 10.2.a)] [SOCIMI 10.2.b)] [SOCIMI 10.2.c)] La renta de la transmisión sigue el mismo criterio: no
hay exención del art. 21 para las sociedades y residentes con establecimiento permanente, la persona física
determina la ganancia por el art. 37.1.a) de la Ley 35/2006 y el no residente sin establecimiento permanente no
aplica la exención del art. 14.1.i) solo cuando su participación es igual o superior al 5 por ciento. -/
def Perceptor.normaDeLaTransmision (p : Perceptor) (participacion : PuntosBasicos) : NormaAplicable :=
  match p with
  | .sociedadYNoResidenteConEstablecimientoPermanente => .exencionDelArticulo21Excluida
  | .personaFisica => .articulo37DeLaLey35_2006
  | .noResidenteSinEstablecimientoPermanente =>
    if umbralDeParticipacionDelGravamen ≤ participacion then
      .articulo14DelTextoRefundidoDeNoResidentesExcluido
    else .articulo14DelTextoRefundidoDeNoResidentes

/-- [SOCIMI 10.1.a)] El socio que es contribuyente del Impuesto sobre Sociedades no aplica la exención del
art. 21 de la Ley 27/2014 al dividendo de la SOCIMI. -/
theorem laExencionDelArticulo21NoSeAplicaAlDividendo :
    Perceptor.sociedadYNoResidenteConEstablecimientoPermanente.normaDelDividendo =
      NormaAplicable.exencionDelArticulo21Excluida := rfl

/-- [SOCIMI 10.2.b)] El socio persona física determina la ganancia de la transmisión por la letra a) del
apartado 1 del art. 37 de la Ley 35/2006, no por la exención del art. 21 de la Ley 27/2014. -/
theorem laPersonaFisicaAplicaElArticuloTreintaYSiete :
    Perceptor.personaFisica.normaDeLaTransmision 500 = NormaAplicable.articulo37DeLaLey35_2006 := rfl

/-- [SOCIMI 10.2.c)] La exención del art. 14.1.i) solo se excluye a partir del 5 por ciento de participación: con
el 4,99 por ciento el no residente sin establecimiento permanente la conserva. -/
theorem elNoResidenteSinEstablecimientoPermanenteConservaLaExencionBajoElCincoPorCiento :
    Perceptor.noResidenteSinEstablecimientoPermanente.normaDeLaTransmision 500 =
        NormaAplicable.articulo14DelTextoRefundidoDeNoResidentesExcluido ∧
      Perceptor.noResidenteSinEstablecimientoPermanente.normaDeLaTransmision 499 =
        NormaAplicable.articulo14DelTextoRefundidoDeNoResidentes := by
  decide

/-- [SOCIMI 9.6] Sujeción a retención de los dividendos: los de las letras a) y b) del art. 10.1 lo están,
salvo que el perceptor sea una entidad que reúna los requisitos de la Ley; los de la letra c) se someten al
art. 31 del texto refundido de la Ley del Impuesto sobre la Renta de no Residentes, salvo los que queden
fuera del gravamen por el apartado 3. -/
def sujetoARetencion (perceptor : Perceptor) (perceptorEsEntidadDeLaLey : Bool)
    (excluidoPorElApartadoTres : Bool) : Prop :=
  match perceptor with
  | .noResidenteSinEstablecimientoPermanente => excluidoPorElApartadoTres = false
  | _ => perceptorEsEntidadDeLaLey = false

instance (p : Perceptor) (e : Bool) (x : Bool) : Decidable (sujetoARetencion p e x) := by
  cases p <;> simp only [sujetoARetencion] <;> infer_instance

/-- [SOCIMI 9.6] Los dividendos del socio que es una entidad que reúne los requisitos de la Ley no están
sujetos a retención. -/
example : ¬ sujetoARetencion .sociedadYNoResidenteConEstablecimientoPermanente true false := by decide

/-- [SOCIMI 9.6] Los dividendos del socio persona física sí están sujetos a retención. -/
example : sujetoARetencion .personaFisica false false := by decide

/-- [SOCIMI 9.6] El dividendo del no residente sin establecimiento permanente está sujeto a retención salvo
que lo excluya el apartado 3. -/
example : sujetoARetencion .noResidenteSinEstablecimientoPermanente false false := by decide
example : ¬ sujetoARetencion .noResidenteSinEstablecimientoPermanente false true := by decide

/-- [SOCIMI 9.6] La excepción de la retención es objetiva: alcanza a los perceptores de las letras a) y b)
que reúnan los requisitos de la Ley, no a la letra c). -/
theorem laExcepcionDeLaRetencionNoAlcanzaAlNoResidenteSinEstablecimientoPermanente
    (e x : Bool) : sujetoARetencion .noResidenteSinEstablecimientoPermanente e x = true → x = false := by
  simp only [sujetoARetencion]
  intro h
  simp at h
  exact h

/-! ## Gravamen especial sobre los beneficios no distribuidos (arts. 9.4 y 9.5) -/

/-- [SOCIMI 9.4] Beneficios del ejercicio no distribuidos y su composición. -/
structure BeneficioNoDistribuido where
  /-- Importe de los beneficios obtenidos en el ejercicio que no es objeto de distribución. -/
  importe : Centimos := 0
  /-- [SOCIMI 9.4, párrafo 1.º] Parte que procede de rentas que no han tributado al tipo general de
  gravamen. -/
  parteSinTributarAlTipoGeneral : Centimos := 0
  /-- [SOCIMI 9.4, párrafo 1.º] Parte acogida al período de reinversión de la letra b) del art. 6.1. -/
  parteAcogidaAlPeriodoDeReinversion : Centimos := 0
  /-- [SOCIMI 9.4, párrafo 2.º] Parte que deriva del arrendamiento de vivienda o de la cesión de uso de
  inmuebles residenciales. -/
  parteDeArrendamientoDeVivienda : Centimos := 0
  /-- [SOCIMI 9.5] Importe del beneficio no distribuido que se reinvierte en vivienda destinada al alquiler a
  precio asequible. -/
  importeReinvertidoEnViviendaAsequible : Centimos := 0
  /-- [SOCIMI 9.5] Meses transcurridos hasta esa reinversión. -/
  mesesHastaLaReinversionEnViviendaAsequible : Nat := 0
  deriving Repr

/-- [SOCIMI 9.4] Base del gravamen: los beneficios no distribuidos en la parte que procede de rentas que no
han tributado al tipo general, sin la parte acogida al período de reinversión. -/
def BeneficioNoDistribuido.base (b : BeneficioNoDistribuido) : Centimos :=
  b.parteSinTributarAlTipoGeneral - b.parteAcogidaAlPeriodoDeReinversion

/-- [SOCIMI 9.4, párrafo 1.º] Cuota del gravamen especial del 15 por ciento sobre la base. -/
def BeneficioNoDistribuido.cuotaAlQuincePorCiento (b : BeneficioNoDistribuido) : Centimos :=
  aplicarPuntosBasicos b.base tipoDelGravamenSobreBeneficiosNoDistribuidos

/-- [SOCIMI 9.4, párrafo 2.º] Cuota del gravamen cuando el beneficio no distribuido deriva del
arrendamiento de vivienda: al 25 por ciento sobre todo el importe o sólo sobre la parte de vivienda, según
el criterio. -/
def BeneficioNoDistribuido.cuotaDelVeinticincoPorCiento (b : BeneficioNoDistribuido)
    (c : Criterios := {}) : Centimos :=
  if c.elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido = true then
    aplicarPuntosBasicos b.base tipoDelGravamenSobreBeneficiosDeVivienda
  else
    let vivienda := minCentimos b.parteDeArrendamientoDeVivienda b.base
    aplicarPuntosBasicos (b.base - vivienda) tipoDelGravamenSobreBeneficiosNoDistribuidos +
      aplicarPuntosBasicos vivienda tipoDelGravamenSobreBeneficiosDeVivienda

/-- [SOCIMI 9.4] Cuota del gravamen especial sobre los beneficios no distribuidos: la del 25 por ciento
cuando hay parte de vivienda y la del 15 por ciento en otro caso. -/
def BeneficioNoDistribuido.cuota (b : BeneficioNoDistribuido) (c : Criterios := {}) : Centimos :=
  if 0 < b.parteDeArrendamientoDeVivienda then b.cuotaDelVeinticincoPorCiento c
  else b.cuotaAlQuincePorCiento

/-- [SOCIMI 9.4] Cien mil euros no distribuidos, procedentes de rentas no gravadas al tipo general: la cuota
del 15 por ciento es de 15.000 euros. -/
example : ({ importe := euros 100000, parteSinTributarAlTipoGeneral := euros 100000 } :
    BeneficioNoDistribuido).cuota = euros 15000 := by decide

/-- [SOCIMI 9.4, párrafo 1.º] Los beneficios acogidos al período de reinversión no se gravan: con 100.000
euros íntegramente acogidos, la base y la cuota son cero. -/
theorem loAcogidoAlPeriodoDeReinversionNoSeGrava (b : BeneficioNoDistribuido)
    (h : b.parteSinTributarAlTipoGeneral ≤ b.parteAcogidaAlPeriodoDeReinversion) :
    b.base = 0 := by
  unfold BeneficioNoDistribuido.base
  exact Nat.sub_eq_zero_of_le h

/-- [SOCIMI 9.4] Beneficios no distribuidos de 100.000 euros de los que 40.000 derivan del arrendamiento de
vivienda. -/
def beneficiosNoDistribuidosConVivienda : BeneficioNoDistribuido :=
  { importe := euros 100000, parteSinTributarAlTipoGeneral := euros 100000,
    parteDeArrendamientoDeVivienda := euros 40000 }

/-- [SOCIMI 9.4, párrafo 2.º] Cien mil euros no distribuidos de los que 40.000 derivan del arrendamiento de
vivienda: 19.000 euros con la lectura adoptada (9.000 al 15 por ciento y 10.000 al 25) y 25.000 si el 25 por
ciento alcanza a todo el importe. -/
theorem elVeinticincoPorCientoDependeDeSuAlcance :
    beneficiosNoDistribuidosConVivienda.cuota = euros 19000 ∧
      beneficiosNoDistribuidosConVivienda.cuota
        { elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido := true } = euros 25000 := by
  decide

/-- [SOCIMI 9.5] Parque de viviendas destinadas al arrendamiento que la entidad posee en territorio
español. -/
structure ParqueDeVivienda where
  /-- Viviendas destinadas al arrendamiento. -/
  viviendasEnArrendamiento : Nat := 0
  /-- De ellas, las destinadas al alquiler a precio asequible o protegidas. -/
  viviendasAAsequible : Nat := 0
  deriving Repr

/-- [SOCIMI 9.5] Porcentaje del parque que es vivienda asequible, en puntos básicos. -/
def ParqueDeVivienda.porcentajeAsequible (p : ParqueDeVivienda) : PuntosBasicos :=
  if p.viviendasEnArrendamiento = 0 then 0
  else p.viviendasAAsequible * 10000 / p.viviendasEnArrendamiento

/-- [SOCIMI 9.5] [SOCIMI DT4.1] [SOCIMI DT4.2] Umbral del parque asequible: más del 80 por ciento con carácter
general, más del 60 en los períodos iniciados en 2026 que no hubieran concluido a la entrada en vigor del Real
Decreto-ley 29/2026 y más del 70 en los iniciados en 2027. -/
def umbralDelParqueAsequible (anio : Nat) (concluidoAntesDeLaEntradaEnVigor : Bool := false) :
    PuntosBasicos :=
  if anio = 2026 then
    if concluidoAntesDeLaEntradaEnVigor = true then umbralDelParqueAsequibleGeneral
    else umbralDelParqueAsequibleEn2026
  else if anio = 2027 then umbralDelParqueAsequibleEn2027
  else umbralDelParqueAsequibleGeneral

/-- [SOCIMI 9.5] Reducción del gravamen del 25 por ciento: la mitad si el parque asequible supera el umbral
y el total si además el importe no distribuido se reinvierte en vivienda asequible en el plazo de tres
años. -/
def ParqueDeVivienda.reduccion (p : ParqueDeVivienda) (anio : Nat) (seReinvierte : Bool)
    (concluidoAntesDeLaEntradaEnVigor : Bool := false) : PuntosBasicos :=
  if umbralDelParqueAsequible anio concluidoAntesDeLaEntradaEnVigor < p.porcentajeAsequible then
    if seReinvierte = true then reduccionTotalDelGravamenPorParqueAsequible
    else reduccionDelGravamenPorParqueAsequible
  else 0

/-- [SOCIMI 9.5] La reducción total exige que el importe de los beneficios no distribuidos se reinvierta íntegro en
vivienda asequible dentro de los tres años. -/
def BeneficioNoDistribuido.reinvierteEnViviendaAsequibleEnPlazo
    (b : BeneficioNoDistribuido) : Bool :=
  decide (b.importe ≤ b.importeReinvertidoEnViviendaAsequible ∧
    b.mesesHastaLaReinversionEnViviendaAsequible ≤ mesesParaReinvertirEnViviendaAsequible)

/-- [SOCIMI 9.5] Beneficios no distribuidos cuyo importe se reinvierte en vivienda asequible dentro de los
tres años. -/
def beneficiosReinvertidosEnViviendaAsequibleEnPlazo : BeneficioNoDistribuido :=
  { importe := euros 100000, parteSinTributarAlTipoGeneral := euros 100000,
    parteDeArrendamientoDeVivienda := euros 100000, importeReinvertidoEnViviendaAsequible := euros 100000 }

/-- [SOCIMI 9.5] Los mismos beneficios, reinvertidos a los treinta y siete meses. -/
def beneficiosReinvertidosFueraDePlazo : BeneficioNoDistribuido :=
  { importe := euros 100000, parteSinTributarAlTipoGeneral := euros 100000,
    parteDeArrendamientoDeVivienda := euros 100000, importeReinvertidoEnViviendaAsequible := euros 100000,
    mesesHastaLaReinversionEnViviendaAsequible := 37 }

/-- [SOCIMI 9.5] Una reinversión parcial no da derecho a la reducción total: 50.000 de 100.000 euros no
bastan. -/
def beneficiosReinvertidosSoloEnParte : BeneficioNoDistribuido :=
  { importe := euros 100000, parteSinTributarAlTipoGeneral := euros 100000,
    parteDeArrendamientoDeVivienda := euros 100000, importeReinvertidoEnViviendaAsequible := euros 50000 }

/-- [SOCIMI 9.5] La reinversión en vivienda asequible no computa si es parcial ni si se hace fuera de los tres
años. -/
theorem laReinversionParcialOFueraDePlazoNoComputa :
    beneficiosReinvertidosEnViviendaAsequibleEnPlazo.reinvierteEnViviendaAsequibleEnPlazo = true ∧
      beneficiosReinvertidosFueraDePlazo.reinvierteEnViviendaAsequibleEnPlazo = false ∧
        beneficiosReinvertidosSoloEnParte.reinvierteEnViviendaAsequibleEnPlazo = false := by
  decide

/-- [SOCIMI 9.5] Cuota del gravamen una vez aplicada la reducción del apartado 5. La reducción alcanza solo al
tramo del 25 por ciento que grava los beneficios del arrendamiento de vivienda —el «gravamen especial del 25 por
ciento previsto en el apartado anterior»—, de modo que el tramo del 15 por ciento sobre el resto del beneficio no
distribuido se suma intacto. Con la otra lectura de `Criterios`, la que extiende el 25 por ciento a todo el
beneficio no distribuido, hay un solo tramo y la reducción recae sobre él; en ambos casos, sin reducción la cuota
coincide con la del art. 9.4. -/
def BeneficioNoDistribuido.cuotaConReduccion (b : BeneficioNoDistribuido) (p : ParqueDeVivienda)
    (anio : Nat) (concluidoAntesDeLaEntradaEnVigor : Bool := false) (c : Criterios := {}) : Centimos :=
  if 0 < b.parteDeArrendamientoDeVivienda then
    if c.elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido = true then
      aplicarPuntosBasicos (aplicarPuntosBasicos b.base tipoDelGravamenSobreBeneficiosDeVivienda)
        (10000 - p.reduccion anio b.reinvierteEnViviendaAsequibleEnPlazo concluidoAntesDeLaEntradaEnVigor)
    else
      let deVivienda := minCentimos b.parteDeArrendamientoDeVivienda b.base
      aplicarPuntosBasicos (aplicarPuntosBasicos deVivienda tipoDelGravamenSobreBeneficiosDeVivienda)
          (10000 - p.reduccion anio b.reinvierteEnViviendaAsequibleEnPlazo concluidoAntesDeLaEntradaEnVigor) +
        aplicarPuntosBasicos (b.base - deVivienda) tipoDelGravamenSobreBeneficiosNoDistribuidos
  else b.cuotaAlQuincePorCiento

/-- [SOCIMI 9.5] Parque de diez mil viviendas con el 90 por ciento destinado al alquiler asequible. -/
def parqueConElNoventaPorCiento : ParqueDeVivienda :=
  { viviendasEnArrendamiento := 10000, viviendasAAsequible := 9000 }

/-- [SOCIMI 9.5] Parque de diez mil viviendas con el 80 por ciento destinado al alquiler asequible. -/
def parqueConElOchentaPorCiento : ParqueDeVivienda :=
  { viviendasEnArrendamiento := 10000, viviendasAAsequible := 8000 }

/-- [SOCIMI 9.5] Parque de diez mil viviendas con el 65 por ciento destinado al alquiler asequible. -/
def parqueConElSesentaYCincoPorCiento : ParqueDeVivienda :=
  { viviendasEnArrendamiento := 10000, viviendasAAsequible := 6500 }

/-- [SOCIMI 9.5] Parque de diez mil viviendas con el 75 por ciento destinado al alquiler asequible. -/
def parqueConElSetentaYCincoPorCiento : ParqueDeVivienda :=
  { viviendasEnArrendamiento := 10000, viviendasAAsequible := 7500 }

/-- [SOCIMI 9.5] Beneficios no distribuidos de 100.000 euros procedentes íntegramente del arrendamiento de
vivienda. -/
def beneficiosDeViviendaNoDistribuidos : BeneficioNoDistribuido :=
  { importe := euros 100000, parteSinTributarAlTipoGeneral := euros 100000,
    parteDeArrendamientoDeVivienda := euros 100000 }

/-- [SOCIMI 9.5] Beneficios no distribuidos de 1.000.000 de euros de los que 600.000 derivan del arrendamiento
de vivienda y 400.000 de rentas no residenciales. -/
def beneficiosMixtosNoDistribuidos : BeneficioNoDistribuido :=
  { importe := euros 1000000, parteSinTributarAlTipoGeneral := euros 1000000,
    parteDeArrendamientoDeVivienda := euros 600000 }

/-- [SOCIMI 9.5] Los mismos beneficios mixtos, reinvertidos en vivienda asequible dentro de los tres años. -/
def beneficiosMixtosNoDistribuidosConReinversion : BeneficioNoDistribuido :=
  { importe := euros 1000000, parteSinTributarAlTipoGeneral := euros 1000000,
    parteDeArrendamientoDeVivienda := euros 600000,
    importeReinvertidoEnViviendaAsequible := euros 1000000 }

/-- [SOCIMI 9.5] Los tres escalones del apartado 5 sobre 100.000 euros no distribuidos de vivienda: sin
superar el umbral, 25.000 euros; con el 90 por ciento del parque asequible y sin reinvertir, la mitad,
12.500; y con la reinversión en plazo, cero. -/
theorem laReduccionDelApartadoCinco :
    beneficiosDeViviendaNoDistribuidos.cuotaConReduccion parqueConElOchentaPorCiento 2028 =
        euros 25000 ∧
      beneficiosDeViviendaNoDistribuidos.cuotaConReduccion parqueConElNoventaPorCiento 2028 =
        euros 12500 ∧
      beneficiosReinvertidosEnViviendaAsequibleEnPlazo.cuotaConReduccion
        parqueConElNoventaPorCiento 2028 = 0 := by
  decide

/-- [SOCIMI 9.5] Con la lectura por defecto de `Criterios`, la reducción no alcanza al tramo del 15 por ciento: un
beneficio no distribuido de 1.000.000 de euros del que 600.000 derivan del arrendamiento de vivienda y 400.000 de
rentas no residenciales tributa 135.000 euros con el 90 por ciento del parque en vivienda asequible y sin
reinversión —60.000 por el tramo del 15 por ciento sobre los 400.000 restantes y 75.000 por el del 25 por ciento
sobre los 600.000 de vivienda, reducido a la mitad—, y 60.000 con la reinversión en plazo, que anula solo el tramo
de vivienda y deja intacto el otro. -/
example :
    beneficiosMixtosNoDistribuidos.cuotaConReduccion parqueConElNoventaPorCiento 2028 = euros 135000 ∧
      beneficiosMixtosNoDistribuidosConReinversion.cuotaConReduccion parqueConElNoventaPorCiento 2028 =
        euros 60000 := by
  decide

/-- [SOCIMI 9.5] Con el 90 por ciento del parque en vivienda asequible y sin reinvertir, la reducción es la
mitad; con la reinversión, es total. -/
theorem laReduccionEsLaMitadSinReinversionYTotalConElla :
    parqueConElNoventaPorCiento.reduccion 2028 false = 5000 ∧
      parqueConElNoventaPorCiento.reduccion 2028 true = 10000 := by decide

/-- [SOCIMI 9.5] La reducción total anula el tramo del 25 por ciento sobre la vivienda y deja la cuota en el
tramo del 15 por ciento sobre el resto del beneficio no distribuido. -/
theorem conLaReduccionTotalSoloTributaElTramoDelQuince (b : BeneficioNoDistribuido)
    (p : ParqueDeVivienda) (anio : Nat) (concluidoAntesDeLaEntradaEnVigor : Bool := false)
    (c : Criterios := {}) (hc : c.elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido = false)
    (h : p.reduccion anio b.reinvierteEnViviendaAsequibleEnPlazo concluidoAntesDeLaEntradaEnVigor = 10000) :
    b.cuotaConReduccion p anio concluidoAntesDeLaEntradaEnVigor c =
      aplicarPuntosBasicos (b.base - minCentimos b.parteDeArrendamientoDeVivienda b.base)
        tipoDelGravamenSobreBeneficiosNoDistribuidos := by
  unfold BeneficioNoDistribuido.cuotaConReduccion
  rw [hc, h]
  by_cases hv : 0 < b.parteDeArrendamientoDeVivienda
  · simp [hv, aplicarPuntosBasicos]
  · have hz : b.parteDeArrendamientoDeVivienda = 0 := Nat.eq_zero_of_not_pos hv
    simp [hz, minCentimos, BeneficioNoDistribuido.cuotaAlQuincePorCiento, aplicarPuntosBasicos]

/-- [SOCIMI 9.4] [SOCIMI 9.5] Sin reducción —el parque asequible no supera el umbral— el apartado 5 no toca la
cuota: los 1.000.000 de euros de beneficios mixtos tributan lo mismo que por el apartado 4, 210.000 euros con la
lectura por defecto (60.000 del tramo del 15 por ciento y 150.000 del del 25) y 250.000 con la que extiende el 25
por ciento a todo el beneficio. -/
example :
    beneficiosMixtosNoDistribuidos.cuotaConReduccion parqueConElOchentaPorCiento 2028 = euros 210000 ∧
      beneficiosMixtosNoDistribuidos.cuota = euros 210000 ∧
        beneficiosMixtosNoDistribuidos.cuotaConReduccion parqueConElOchentaPorCiento 2028
            (c := { elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido := true }) = euros 250000 ∧
          beneficiosMixtosNoDistribuidos.cuota
            { elVeinticincoPorCientoAlcanzaATodoElBeneficioNoDistribuido := true } = euros 250000 := by
  decide

/-- [SOCIMI 9.5] El 80 por ciento exacto no supera el umbral: no hay reducción. -/
example : parqueConElOchentaPorCiento.reduccion 2028 true = 0 := by decide

/-- [SOCIMI 9.5] Sin viviendas no hay parque que supere el umbral y no hay reducción. -/
example : ({} : ParqueDeVivienda).reduccion 2028 true = 0 := by decide

/-- [SOCIMI DT4.1] Con el 65 por ciento del parque asequible, en un período iniciado en 2026 la reducción es
la mitad porque supera el umbral del 60, y en uno iniciado en 2028 no hay reducción porque no llega al 80. -/
theorem elUmbralTransitorioDe2026EsMasBajo :
    parqueConElSesentaYCincoPorCiento.reduccion 2026 false = 5000 ∧
      parqueConElSesentaYCincoPorCiento.reduccion 2028 false = 0 := by decide

/-- [SOCIMI DT4.2] En un período iniciado en 2027 el umbral es el 70 por ciento: el 65 no llega y el 75 sí. -/
theorem elUmbralDe2027EsElSetentaPorCiento :
    parqueConElSesentaYCincoPorCiento.reduccion 2027 false = 0 ∧
      parqueConElSetentaYCincoPorCiento.reduccion 2027 false = 5000 := by decide

/-- [SOCIMI DT4.1] El umbral del 60 por ciento no alcanza a los períodos iniciados en 2026 que ya habían concluido
a la entrada en vigor del Real Decreto-ley 29/2026: esos siguen con el 80 por ciento. -/
theorem elUmbralDelSesentaSoloAlcanzaALosPeriodosAbiertos :
    parqueConElSesentaYCincoPorCiento.reduccion 2026 false = 5000 ∧
      parqueConElSesentaYCincoPorCiento.reduccion 2026 false true = 0 := by decide

/-- [SOCIMI 9.5] [SOCIMI DT4.1] La cuota con reducción llega al umbral transitorio: con el 65 por ciento del parque
asequible, 100.000 euros no distribuidos de vivienda tributan 12.500 euros en un período de 2026 abierto a la
entrada en vigor del Real Decreto-ley 29/2026 y 25.000 en uno que ya había concluido. -/
theorem laCuotaDistingueElPeriodoDeDosMilVeintiseisYaConcluido :
    beneficiosDeViviendaNoDistribuidos.cuotaConReduccion parqueConElSesentaYCincoPorCiento 2026 =
        euros 12500 ∧
      beneficiosDeViviendaNoDistribuidos.cuotaConReduccion parqueConElSesentaYCincoPorCiento 2026
        true = euros 25000 := by
  decide

/-! ## Obligaciones de información y su sanción (art. 11) -/

/-- [SOCIMI 11.4] Datos y conjuntos de datos de la memoria omitidos, inexactos o falsos, y falta de aportación
de la información detallada del apartado 3. -/
structure IncumplimientoDeInformacion where
  /-- [SOCIMI 11.4.a)] Datos afectados de las letras a) a d). -/
  datosDeLasLetrasADeD : Nat := 0
  /-- [SOCIMI 11.4.a)] Conjuntos de datos afectados de las letras a) a d), uno por cada letra. -/
  conjuntosDeLasLetrasADeD : Nat := 0
  /-- [SOCIMI 11.4.b)] Datos afectados de las letras e) a h). -/
  datosDeLasLetrasEaH : Nat := 0
  /-- [SOCIMI 11.4.b)] Conjuntos de datos afectados de las letras e) a h), uno por cada letra. -/
  conjuntosDeLasLetrasEaH : Nat := 0
  /-- [SOCIMI 11.4.c)] No se aportó la información detallada del art. 11.3 a requerimiento de la Administración
  tributaria. -/
  noAportoLaInformacionDetallada : Bool := false
  deriving Repr

/-- [SOCIMI 11.4] Sanción: 1.500 euros por cada dato y 15.000 por cada conjunto de datos de las letras a) a d);
3.000 euros por cada dato o conjunto de datos de las letras e) a h); y 30.000 euros por no aportar la información
detallada del apartado 3. -/
def IncumplimientoDeInformacion.sancion (i : IncumplimientoDeInformacion) : Centimos :=
  sancionPorDatoDeLasLetrasADeD * i.datosDeLasLetrasADeD +
    sancionPorConjuntoDeLasLetrasADeD * i.conjuntosDeLasLetrasADeD +
      sancionPorDatoDeLasLetrasEaH * (i.datosDeLasLetrasEaH + i.conjuntosDeLasLetrasEaH) +
        (if i.noAportoLaInformacionDetallada = true then sancionPorNoAportarLaInformacionDetallada else 0)

/-- [SOCIMI 11.4.a)] [SOCIMI 11.4.b)] Dos datos y dos conjuntos de las letras a) a d) y tres datos de las letras
e) a h) se sancionan con 42.000 euros: 3.000, 30.000 y 9.000. -/
example : (⟨2, 2, 3, 0, false⟩ : IncumplimientoDeInformacion).sancion = euros 42000 := by decide

/-- [SOCIMI 11.4.b)] Las letras e) a h) se sancionan por dato o por conjunto: tres datos y dos conjuntos son
cinco veces 3.000 euros. -/
example : (⟨0, 0, 3, 2, false⟩ : IncumplimientoDeInformacion).sancion = euros 15000 := by decide

/-- [SOCIMI 11.4.c)] No aportar la información detallada del art. 11.3 se sanciona con 30.000 euros. -/
example : ({ noAportoLaInformacionDetallada := true } : IncumplimientoDeInformacion).sancion =
    euros 30000 := by decide

/-- [SOCIMI 11.4.b)] Sin datos ni conjuntos afectados no hay sanción. -/
example : ({} : IncumplimientoDeInformacion).sancion = 0 := by decide

/-- [SOCIMI 11.4.a)] [SOCIMI 11.4.b)] El conjunto de datos de las letras a) a d) se sanciona con 15.000 euros y el
de las letras e) a h) con los mismos 3.000 que el dato: el recargo por conjunto solo existe en las primeras. -/
theorem elConjuntoDeLasLetrasEaHSeSancionaComoUnDato :
    ({ conjuntosDeLasLetrasADeD := 1 } : IncumplimientoDeInformacion).sancion = euros 15000 ∧
      ({ conjuntosDeLasLetrasEaH := 1 } : IncumplimientoDeInformacion).sancion = euros 3000 := by
  decide

/-- [SOCIMI 11.4.c)] La sanción por no aportar la información detallada es independiente de las demás: se suma a
la que corresponda por los datos de la memoria. -/
theorem lasSancionesSeAcumulan (i : IncumplimientoDeInformacion) :
    i.sancion = sancionPorDatoDeLasLetrasADeD * i.datosDeLasLetrasADeD +
      sancionPorConjuntoDeLasLetrasADeD * i.conjuntosDeLasLetrasADeD +
        sancionPorDatoDeLasLetrasEaH * (i.datosDeLasLetrasEaH + i.conjuntosDeLasLetrasEaH) +
          (if i.noAportoLaInformacionDetallada = true then sancionPorNoAportarLaInformacionDetallada else 0) :=
  rfl

/-- [SOCIMI 11.1] Letras del apartado «Exigencias informativas derivadas de la condición de SOCIMI, Ley
11/2009» de la memoria de las cuentas anuales. -/
inductive LetraDeLaMemoria where
  /-- [SOCIMI 11.1.a)] Reservas procedentes de ejercicios anteriores a la aplicación del régimen. -/
  | reservasDeEjerciciosAnteriores
  /-- [SOCIMI 11.1.b)] Reservas de ejercicios del régimen, distinguiendo el 0, el 15 y el 19 por ciento del
  tipo general. -/
  | reservasDelRegimen
  /-- [SOCIMI 11.1.c)] Dividendos distribuidos con cargo a beneficios de cada ejercicio del régimen. -/
  | dividendosDistribuidos
  /-- [SOCIMI 11.1.d)] Dividendos con cargo a reservas, con designación del ejercicio de procedencia. -/
  | dividendosConCargoAReservas
  /-- [SOCIMI 11.1.e)] Fecha del acuerdo de distribución de los dividendos. -/
  | fechaDelAcuerdoDeDistribucion
  /-- [SOCIMI 11.1.f)] Fecha de adquisición de los inmuebles y de las participaciones del art. 2.1. -/
  | fechaDeAdquisicionDeLosBienes
  /-- [SOCIMI 11.1.g)] Identificación del activo que computa en el 80 por ciento del art. 3.1. -/
  | identificacionDelActivoDelOchentaPorCiento
  /-- [SOCIMI 11.1.h)] Reservas del régimen dispuestas en el período sin distribuir ni compensar pérdidas. -/
  | reservasDispuestasEnElPeriodo
  deriving Repr, DecidableEq

/-- [SOCIMI 11.1] Las ocho informaciones que la memoria ha de contener. -/
def letrasExigidas : List LetraDeLaMemoria :=
  [.reservasDeEjerciciosAnteriores, .reservasDelRegimen, .dividendosDistribuidos,
   .dividendosConCargoAReservas, .fechaDelAcuerdoDeDistribucion, .fechaDeAdquisicionDeLosBienes,
   .identificacionDelActivoDelOchentaPorCiento, .reservasDispuestasEnElPeriodo]

/-- [SOCIMI 11.1] La memoria cumple si recoge las ocho informaciones del apartado. -/
def memoriaCompleta (letras : List LetraDeLaMemoria) : Prop :=
  letrasExigidas.all (fun l => decide (l ∈ letras)) = true

instance (letras : List LetraDeLaMemoria) : Decidable (memoriaCompleta letras) :=
  inferInstanceAs (Decidable (_ = true))

example : memoriaCompleta letrasExigidas := by decide

/-- [SOCIMI 11.1] Una memoria a la que le falta la identificación del activo del 80 por ciento está
incompleta, aunque recoja las otras siete informaciones. -/
example : ¬ memoriaCompleta
    [.reservasDeEjerciciosAnteriores, .reservasDelRegimen, .dividendosDistribuidos,
     .dividendosConCargoAReservas, .fechaDelAcuerdoDeDistribucion, .fechaDeAdquisicionDeLosBienes,
     .reservasDispuestasEnElPeriodo] := by decide

/-- [SOCIMI 11.2] Las menciones de las letras a) y b) se mantienen mientras existan las reservas a que se
refieren. -/
def mencionesQueSeMantienen (quedanReservas : Bool) : Prop := quedanReservas = true

instance (b : Bool) : Decidable (mencionesQueSeMantienen b) := inferInstanceAs (Decidable (_ = true))

example : ¬ mencionesQueSeMantienen false := by decide
example : mencionesQueSeMantienen true := by decide

/-- [SOCIMI 11.3] La sociedad aporta, a requerimiento de la Administración tributaria, la información
detallada sobre los cálculos de la distribución de los gastos entre las fuentes de renta. -/
def aportaLaInformacionDetallada (laAportaARequerimiento : Bool) : Prop :=
  laAportaARequerimiento = true

instance (b : Bool) : Decidable (aportaLaInformacionDetallada b) :=
  inferInstanceAs (Decidable (_ = true))

example : ¬ aportaLaInformacionDetallada false := by decide

/-! ## Entrada y salida del régimen (art. 12) -/

/-- [SOCIMI 12.1.c)] [SOCIMI 12.2] Renta derivada de la transmisión de un inmueble o de una participación en
la entrada al régimen o en la salida de él. -/
structure RentaDeLaTransmision where
  importe : Centimos := 0
  /-- Años de tenencia del bien transmitido. -/
  aniosDeTenencia : Nat := 0
  /-- Años de tenencia en los períodos en que se aplicó el régimen. -/
  aniosBajoElRegimen : Nat := 0
  deriving Repr

/-- [SOCIMI 12.2] La renta se entiende generada de forma lineal, salvo prueba en contrario, durante todo el tiempo
de tenencia: la parte imputable a los períodos en que se aplicó el régimen se reparte por años. -/
def RentaDeLaTransmision.parteImputableAlRegimen (r : RentaDeLaTransmision) : Centimos :=
  if r.aniosDeTenencia = 0 then 0 else r.importe * r.aniosBajoElRegimen / r.aniosDeTenencia

/-- [SOCIMI 12.1.c)] En la entrada al régimen, la parte de la renta imputable a los períodos impositivos anteriores
se grava con el tipo y el régimen tributario anterior: es la parte de la tenencia que transcurrió fuera del
régimen. -/
def RentaDeLaTransmision.parteImputableALosPeriodosAnteriores (r : RentaDeLaTransmision) : Centimos :=
  if r.aniosDeTenencia = 0 then 0
  else r.importe * (r.aniosDeTenencia - r.aniosBajoElRegimen) / r.aniosDeTenencia

/-- [SOCIMI 12.1.c)] [SOCIMI 12.2] Las dos partes de la renta: con diez años de tenencia de los que cuatro
transcurren bajo el régimen, se imputan al régimen 400.000 euros de un millón y a los períodos anteriores
600.000. -/
theorem laRentaSeReparteEntreElRegimenYLosPeriodosAnteriores :
    (⟨euros 1000000, 10, 4⟩ : RentaDeLaTransmision).parteImputableAlRegimen = euros 400000 ∧
      (⟨euros 1000000, 10, 4⟩ : RentaDeLaTransmision).parteImputableALosPeriodosAnteriores =
        euros 600000 := by
  decide

/-- [SOCIMI 12.2] En la salida del régimen, con diez años de tenencia de los que cuatro transcurren bajo el
régimen, se imputa a éste el 40 por ciento de la renta: 400.000 euros de un millón. -/
example : (⟨euros 1000000, 10, 4⟩ : RentaDeLaTransmision).parteImputableAlRegimen = euros 400000 := by
  decide

/-- [SOCIMI 12.2] Si toda la tenencia transcurre bajo el régimen, la renta íntegra se imputa a él. -/
theorem siTodaLaTenenciaEsBajoElRegimenSeImputaTodo (r : RentaDeLaTransmision)
    (hpos : 0 < r.aniosDeTenencia) (h : r.aniosBajoElRegimen = r.aniosDeTenencia) :
    r.parteImputableAlRegimen = r.importe := by
  unfold RentaDeLaTransmision.parteImputableAlRegimen
  rw [h, ite_eq_right (Nat.ne_of_gt hpos)]
  exact Nat.mul_div_cancel r.importe hpos

/-- [SOCIMI 12.1.c)] Si toda la tenencia transcurre bajo el régimen, no hay renta que imputar a los períodos
impositivos anteriores: la parte del precepto es cero. -/
theorem sinTenenciaFueraDelRegimenNoHayRentaDeLosPeriodosAnteriores (r : RentaDeLaTransmision)
    (h : r.aniosBajoElRegimen = r.aniosDeTenencia) :
    r.parteImputableALosPeriodosAnteriores = 0 := by
  unfold RentaDeLaTransmision.parteImputableALosPeriodosAnteriores
  rw [h, Nat.sub_self]
  split <;> simp

/-- [SOCIMI 12.3] Finalidad de la operación de fusión, escisión, aportación de activos o canje de valores. -/
inductive FinalidadDeLaOperacion where
  /-- Crear una o varias sociedades susceptibles de acogerse al régimen de las SOCIMI. -/
  | crearSocimis
  /-- Adaptar con la misma finalidad sociedades previamente existentes. -/
  | adaptarSociedadesExistentes
  /-- Cualquier otra finalidad. -/
  | otra
  deriving Repr, DecidableEq

/-- [SOCIMI 12.3] Se presume que la operación se efectúa con un motivo económico válido cuando su finalidad
es la creación de sociedades susceptibles de acogerse al régimen o la adaptación de sociedades
preexistentes. -/
def FinalidadDeLaOperacion.presumeMotivoEconomicoValido : FinalidadDeLaOperacion → Prop
  | .crearSocimis => True
  | .adaptarSociedadesExistentes => True
  | .otra => False

instance : DecidablePred FinalidadDeLaOperacion.presumeMotivoEconomicoValido := fun f => by
  cases f <;> simp only [FinalidadDeLaOperacion.presumeMotivoEconomicoValido] <;> infer_instance

example : FinalidadDeLaOperacion.crearSocimis.presumeMotivoEconomicoValido := by decide
example : ¬ FinalidadDeLaOperacion.otra.presumeMotivoEconomicoValido := by decide

/-- [SOCIMI 12.1.a)] [SOCIMI 12.1.b)] [SOCIMI 12.1.d)] Elementos pendientes de la entidad que entra en el
régimen. -/
structure EntradaEnElRegimen where
  /-- [SOCIMI 12.1.a)] Ajustes fiscales pendientes de revertir en la base imponible. -/
  ajustesPendientesDeRevertir : Centimos := 0
  /-- [SOCIMI 12.1.b)] Bases imponibles negativas pendientes de compensación. -/
  basesImponiblesNegativasPendientes : Centimos := 0
  /-- [SOCIMI 12.1.d)] Deducciones en la cuota íntegra pendientes de aplicar. -/
  deduccionesPendientesDeAplicar : Centimos := 0
  deriving Repr

/-- [SOCIMI 12.1.a)] Los ajustes pendientes de revertir en la base imponible se integran con arreglo al
régimen general y al tipo general de gravamen, no al cero por ciento del régimen de las SOCIMI. -/
def EntradaEnElRegimen.cuotaDeLosAjustesPendientes (e : EntradaEnElRegimen) : Centimos :=
  aplicarPuntosBasicos e.ajustesPendientesDeRevertir tipoGeneralDelImpuestoSobreSociedades

/-- [SOCIMI 12.1.a)] Cien mil euros de ajustes pendientes de revertir tributan 25.000 euros al tipo general,
que es lo que el régimen de las SOCIMI no habría gravado al cero por ciento. -/
theorem losAjustesPendientesTributanAlTipoGeneral :
    ({ ajustesPendientesDeRevertir := euros 100000 } : EntradaEnElRegimen).cuotaDeLosAjustesPendientes =
      euros 25000 := by decide

/-! ## Pérdida del régimen (art. 13) -/

/-- [SOCIMI 13] Causas de pérdida del régimen fiscal especial. -/
inductive CausaDeLaPerdida where
  /-- [SOCIMI 13.a)] Exclusión de la negociación en mercados regulados o en un sistema multilateral. -/
  | exclusionDeLaNegociacion
  /-- [SOCIMI 13.b)] Incumplimiento sustancial de las obligaciones de información del art. 11. -/
  | incumplimientoSustancialDeInformacion
  /-- [SOCIMI 13.c)] Falta de acuerdo de distribución o de pago, total o parcial, de los dividendos en
  los términos y plazos del art. 6. La tributación por el régimen general se imputa al período del ejercicio
  de cuyos beneficios procedían esos dividendos, no al período en que se advierte la falta. -/
  | faltaDeDistribucionDeLosDividendos
  /-- [SOCIMI 13.d)] Renuncia a la aplicación del régimen. -/
  | renuncia
  /-- [SOCIMI 13.e)] Incumplimiento de cualquier otro requisito de la Ley. -/
  | incumplimientoDeOtroRequisito
  /-- [SOCIMI 13.e), párrafo 2.º] Incumplimiento del plazo de permanencia del art. 3.3. -/
  | incumplimientoDelPlazoDePermanencia
  deriving Repr, DecidableEq

/-- [SOCIMI 13] Circunstancias que acompañan a la causa de la pérdida. -/
structure PerdidaDelRegimen where
  causa : CausaDeLaPerdida := .exclusionDeLaNegociacion
  /-- [SOCIMI 13.b)] El incumplimiento se subsana en la memoria del ejercicio inmediato siguiente. -/
  subsanadoEnLaMemoriaDelEjercicioSiguiente : Bool := false
  /-- [SOCIMI 13.e)] La causa del incumplimiento se repone dentro del ejercicio inmediato siguiente. -/
  repuestaLaCausaEnElEjercicioSiguiente : Bool := false
  deriving Repr

/-- [SOCIMI 13] Hay pérdida del régimen en el propio período en que se manifiesta la causa. Las letras a),
c) y d) la producen sin remedio; la b) y la e) la evitan si el incumplimiento se subsana en la memoria del
ejercicio siguiente o se repone la causa; y el incumplimiento del plazo de permanencia del art. 3.3 no la
produce, aunque obligue a regularizar por el art. 9.1. -/
def PerdidaDelRegimen.hayPerdida (p : PerdidaDelRegimen) : Bool :=
  match p.causa with
  | .exclusionDeLaNegociacion => true
  | .faltaDeDistribucionDeLosDividendos => true
  | .renuncia => true
  | .incumplimientoSustancialDeInformacion => !p.subsanadoEnLaMemoriaDelEjercicioSiguiente
  | .incumplimientoDeOtroRequisito => !p.repuestaLaCausaEnElEjercicioSiguiente
  | .incumplimientoDelPlazoDePermanencia => false

/-- [SOCIMI 13.a)] Pérdida por exclusión de la negociación. -/
def exclusionDeLaNegociacion : PerdidaDelRegimen := { causa := .exclusionDeLaNegociacion }

/-- [SOCIMI 13.b)] Incumplimiento de información subsanado en la memoria del ejercicio siguiente. -/
def informacionSubsanadaAlAnioSiguiente : PerdidaDelRegimen :=
  { causa := .incumplimientoSustancialDeInformacion,
    subsanadoEnLaMemoriaDelEjercicioSiguiente := true }

/-- [SOCIMI 13.d)] Renuncia con las dos fórmulas de subsanación marcadas. -/
def renunciaConSubsanaciones : PerdidaDelRegimen :=
  { causa := .renuncia, subsanadoEnLaMemoriaDelEjercicioSiguiente := true,
    repuestaLaCausaEnElEjercicioSiguiente := true }

/-- [SOCIMI 13.e), párrafo 2.º] Incumplimiento del plazo de permanencia del art. 3.3. -/
def plazoDePermanenciaIncumplido : PerdidaDelRegimen :=
  { causa := .incumplimientoDelPlazoDePermanencia }

/-- [SOCIMI 13.e)] Causa con la que se declara el incumplimiento de cualquier otro requisito del período, entre
ellos los porcentajes de los arts. 3.1 y 3.2. El modelo no la deduce del incumplimiento: la recibe declarada,
porque la letra e) exige además comprobar si la causa se repuso en el ejercicio siguiente. -/
def incumplimientoDeOtroRequisito : PerdidaDelRegimen :=
  { causa := .incumplimientoDeOtroRequisito }

/-- [SOCIMI 13.e)] Declarada la causa sin reposición, el régimen se pierde. -/
theorem laCausaDeLaLetraENoRepuestaQuitaElRegimen :
    incumplimientoDeOtroRequisito.hayPerdida = true := by decide

/-- [SOCIMI 13.a)] La exclusión de la negociación hace perder el régimen. -/
example : exclusionDeLaNegociacion.hayPerdida = true := by decide

/-- [SOCIMI 13.b)] El incumplimiento de información se salva si se subsana en la memoria del ejercicio
siguiente. -/
example : informacionSubsanadaAlAnioSiguiente.hayPerdida = false := by decide

/-- [SOCIMI 13.d)] La renuncia no admite subsanación: no hay nada que reponer. -/
example : renunciaConSubsanaciones.hayPerdida = true := by decide

/-- [SOCIMI 13.e), párrafo 2.º] El incumplimiento del plazo de permanencia no supone la pérdida del régimen,
aunque obligue a regularizar las rentas por el art. 9.1. -/
theorem elIncumplimientoDeLaPermanenciaNoQuitaElRegimen (p : PerdidaDelRegimen)
    (h : p.causa = .incumplimientoDelPlazoDePermanencia) : p.hayPerdida = false := by
  unfold PerdidaDelRegimen.hayPerdida
  rw [h]

/-- [SOCIMI 13.b)] La subsanación en la memoria del ejercicio siguiente es la única que salva el
incumplimiento de información: reponer la causa no sirve para esa letra. -/
theorem laReposicionNoSalvaElIncumplimientoDeInformacion (p : PerdidaDelRegimen)
    (hc : p.causa = .incumplimientoSustancialDeInformacion)
    (hs : p.subsanadoEnLaMemoriaDelEjercicioSiguiente = false) : p.hayPerdida = true := by
  unfold PerdidaDelRegimen.hayPerdida
  rw [hc]
  simp [hs]

/-- [SOCIMI 13, párrafo final] Después de la pérdida no puede optarse de nuevo mientras no hayan
transcurrido al menos tres años desde la conclusión del último período en que se aplicó el régimen. -/
def puedeVolverAOptar (aniosDesdeLaConclusion : Nat) : Prop :=
  aniosDeEsperaParaVolverAOptar ≤ aniosDesdeLaConclusion

instance (anios : Nat) : Decidable (puedeVolverAOptar anios) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ¬ puedeVolverAOptar 2 := by decide
example : puedeVolverAOptar 3 := by decide

/-! ## Disposiciones transitorias -/

/-- [SOCIMI DT1] Opción por el régimen sin cumplir los requisitos de la Ley. -/
structure OpcionDeLaDisposicionTransitoriaPrimera where
  /-- Los requisitos se cumplieron dentro de los dos años siguientes a la opción. -/
  seCumplieronLosRequisitos : Bool := false
  /-- Años transcurridos desde la opción hasta que se cumplieron. -/
  aniosHastaCumplirLosRequisitos : Nat := 2
  deriving Repr

/-- [SOCIMI DT1] Puede optarse sin cumplir los requisitos a condición de cumplirlos dentro de los dos años
siguientes a la fecha de la opción. -/
def OpcionDeLaDisposicionTransitoriaPrimera.cumpleLaCondicion
    (o : OpcionDeLaDisposicionTransitoriaPrimera) : Prop :=
  o.seCumplieronLosRequisitos = true ∧ o.aniosHastaCumplirLosRequisitos ≤ 2

instance (o : OpcionDeLaDisposicionTransitoriaPrimera) : Decidable o.cumpleLaCondicion :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [SOCIMI DT1] Si no se cumple la condición, la sociedad pasa al régimen general desde el período en que se
manifiesta el incumplimiento y ha de ingresar la diferencia entre la cuota del régimen general y la cuota
ingresada del régimen especial, sin perjuicio de los intereses de demora, recargos y sanciones. -/
def diferenciaAIngresar (cuotaDelRegimenGeneral cuotaIngresadaDelRegimenEspecial : Centimos) :
    Centimos :=
  cuotaDelRegimenGeneral - cuotaIngresadaDelRegimenEspecial

example : OpcionDeLaDisposicionTransitoriaPrimera.cumpleLaCondicion
    { seCumplieronLosRequisitos := true, aniosHastaCumplirLosRequisitos := 2 } := by decide
example : ¬ OpcionDeLaDisposicionTransitoriaPrimera.cumpleLaCondicion
    { seCumplieronLosRequisitos := true, aniosHastaCumplirLosRequisitos := 3 } := by decide

/-- [SOCIMI DT1] La diferencia a ingresar es la que resulta de restar a la cuota del régimen general la
ingresada: 250.000 menos 0 euros, 250.000 euros. -/
example : diferenciaAIngresar (euros 250000) 0 = euros 250000 := by decide

/-- [SOCIMI DT2] Meses de permanencia exigidos hasta el 31 de diciembre de 2010 a los inmuebles que ya
llevaban en el activo y arrendados u ofrecidos cinco o diez años. -/
def mesesDePermanenciaExigidos (fechaDeLaOpcion : Fecha) (aniosEnElActivoYArrendado : Nat) : Nat :=
  if fechaDeLaOpcion.esAnteriorOIgual ⟨2010, 12, 31⟩ = true then
    if 10 ≤ aniosEnElActivoYArrendado then 12
    else if 5 ≤ aniosEnElActivoYArrendado then 24
    else mesesDePermanenciaMinima
  else mesesDePermanenciaMinima

/-- [SOCIMI DT2] Un inmueble que llevaba diez años en el activo y arrendado exige un año de permanencia si la
opción es anterior al 31 de diciembre de 2010, y los tres años generales después. -/
theorem elPeriodoReducidoSoloAlcanzaHasta2010 :
    mesesDePermanenciaExigidos ⟨2010, 6, 1⟩ 10 = 12 ∧ mesesDePermanenciaExigidos ⟨2011, 1, 1⟩ 10 = 36 := by
  decide

/-- [SOCIMI DT2] Con cinco años en el activo la exigencia es de dos años; con cuatro, la general de tres. -/
theorem losDosAniosDeLaDisposicionTransitoriaSegunda :
    mesesDePermanenciaExigidos ⟨2010, 6, 1⟩ 5 = 24 ∧ mesesDePermanenciaExigidos ⟨2010, 6, 1⟩ 4 = 36 := by
  decide

/-! ## El régimen de extremo a extremo -/

/-- Una SOCIMI en el período impositivo, con los datos que necesitan los requisitos y el régimen. -/
structure Socimi where
  objeto : ObjetoSocial := .otro
  activo : Activo := {}
  rentas : Rentas := {}
  capitalSocial : Centimos := 0
  /-- Clases de acciones en que está dividido el capital. -/
  numeroDeClasesDeAcciones : Nat := 1
  negociacion : Negociacion := {}
  /-- Permanencia de cada inmueble y de cada participación del objeto social. -/
  permanencias : List Permanencia := []
  distribucion : Distribucion := {}
  /-- Causas de pérdida del régimen concurrentes en el período ([SOCIMI 13]). -/
  perdidas : List PerdidaDelRegimen := []
  liquidacion : Liquidacion := {}
  deriving Repr

/-- [SOCIMI 3.1] La SOCIMI cumple el 80 por ciento del valor del activo. -/
def Socimi.cumpleElOchentaPorCientoDelActivo (s : Socimi) (c : Criterios := {}) : Prop :=
  s.activo.cumpleElOchentaPorCiento c

instance (s : Socimi) (c : Criterios) : Decidable (s.cumpleElOchentaPorCientoDelActivo c) := by
  unfold Socimi.cumpleElOchentaPorCientoDelActivo
  infer_instance

/-- [SOCIMI 3.2] La SOCIMI cumple el 80 por ciento de las rentas. -/
def Socimi.cumpleElOchentaPorCientoDeLasRentas (s : Socimi) : Prop :=
  s.rentas.cumpleElOchentaPorCientoDeRentas

instance (s : Socimi) : Decidable s.cumpleElOchentaPorCientoDeLasRentas := by
  unfold Socimi.cumpleElOchentaPorCientoDeLasRentas
  infer_instance

/-- [SOCIMI 3.3] Todos los inmuebles y participaciones del objeto social cumplen el plazo de permanencia. -/
def Socimi.mantieneTodosLosBienes (s : Socimi) : Prop :=
  ∀ p ∈ s.permanencias, p.cumpleElPlazo

instance (s : Socimi) : Decidable s.mantieneTodosLosBienes :=
  inferInstanceAs (Decidable (∀ p ∈ s.permanencias, p.cumpleElPlazo))

/-- [SOCIMI 1.1] [SOCIMI 2.1] [SOCIMI 2.6] [SOCIMI 3.1] [SOCIMI 3.2] [SOCIMI 3.3] [SOCIMI 4] [SOCIMI 5.1]
[SOCIMI 5.3] [SOCIMI 6.1] Requisitos para aplicar el régimen: objeto social principal de las letras a) a d)
del art. 2.1, con las actividades accesorias por debajo del 20 por ciento de las rentas, el 80 por ciento del
activo y de las rentas, el capital social mínimo, una sola clase de acciones, la negociación que exige el art. 4,
el plazo de permanencia y la distribución de resultados. -/
def Socimi.cumpleLosRequisitos (s : Socimi) (c : Criterios := {}) : Prop :=
  s.objeto.esPrincipal ∧ s.cumpleElOchentaPorCientoDelActivo c ∧
    s.cumpleElOchentaPorCientoDeLasRentas ∧ s.rentas.sonAccesoriasAdmisibles ∧
      capitalSocialSuficiente s.capitalSocial ∧
        unaSolaClaseDeAcciones s.numeroDeClasesDeAcciones ∧ s.negociacion.cumple ∧
          s.mantieneTodosLosBienes ∧ s.distribucion.cumple c

instance (s : Socimi) (c : Criterios) : Decidable (s.cumpleLosRequisitos c) := by
  unfold Socimi.cumpleLosRequisitos
  infer_instance

/-- [SOCIMI 13] La entidad pierde el régimen si alguna de las causas concurrentes lo produce. -/
def Socimi.pierdeElRegimen (s : Socimi) : Prop :=
  s.perdidas.any PerdidaDelRegimen.hayPerdida = true

instance (s : Socimi) : Decidable s.pierdeElRegimen :=
  inferInstanceAs (Decidable (_ = true))

/-- [SOCIMI 9.1] [SOCIMI 13] Tipo de gravamen del período: cero si el régimen se aplica y el general del
Impuesto sobre Sociedades si se ha perdido. -/
def Socimi.tipoAplicable (s : Socimi) : PuntosBasicos :=
  if s.pierdeElRegimen then tipoGeneralDelImpuestoSobreSociedades else tipoDeGravamenSocimi

/-- [SOCIMI 9.1] Mientras no haya pérdida, el tipo aplicable es el cero por ciento. -/
theorem sinPerdidaElTipoEsCero (s : Socimi) (h : ¬ s.pierdeElRegimen) :
    s.tipoAplicable = tipoDeGravamenSocimi := by
  unfold Socimi.tipoAplicable
  exact ite_eq_right h

/-- [SOCIMI 13] La pérdida del régimen devuelve la entidad al tipo general del Impuesto sobre Sociedades. -/
theorem laPerdidaDevuelveElTipoGeneral (s : Socimi) (h : s.pierdeElRegimen) :
    s.tipoAplicable = tipoGeneralDelImpuestoSobreSociedades := by
  unfold Socimi.tipoAplicable
  exact ite_eq_left h

/-- [SOCIMI 3.2] [SOCIMI 13.e)] La SOCIMI que no alcanza el 80 por ciento de las rentas no cumple los requisitos
del régimen, y declarada la causa de la letra e) sin reposición, pierde el régimen. -/
theorem laSocimiSinElOchentaPorCientoDeRentasIncumpleYSeDeclaraPorLaLetraE (s : Socimi)
    (hr : ¬ s.cumpleElOchentaPorCientoDeLasRentas)
    (hp : s.perdidas = [incumplimientoDeOtroRequisito]) :
    ¬ s.cumpleLosRequisitos ∧ s.pierdeElRegimen := by
  constructor
  · intro hc
    exact hr hc.2.2.1
  · unfold Socimi.pierdeElRegimen
    rw [hp]
    decide

/-- [SOCIMI 13.e), párrafo 2.º] Un incumplimiento del plazo de permanencia del art. 3.3 no devuelve la
entidad al tipo general: sólo obliga a regularizar las rentas del bien por el art. 9.1. -/
theorem elIncumplimientoDeLaPermanenciaNoDevuelveElTipoGeneral (s : Socimi)
    (h : s.perdidas = [plazoDePermanenciaIncumplido]) : ¬ s.pierdeElRegimen := by
  unfold Socimi.pierdeElRegimen
  rw [h]
  decide

/-- Una SOCIMI completa que cumple todos los requisitos del período: un activo de un millón de euros con
800.000 en un inmueble urbano arrendado, las rentas del 80 por ciento, el capital mínimo, una sola clase de
acciones, negociación ininterrumpida con acciones nominativas, el inmueble tres años arrendado y la distribución
íntegra de los beneficios de dividendos. -/
def socimiQueCumple : Socimi where
  objeto := .adquisicionYPromocionDeInmueblesUrbanos
  activo := ⟨[⟨.inmuebleUrbanoParaArrendamiento, euros 800000⟩, ⟨.otroActivo, euros 200000⟩], 0⟩
  rentas := rentasDelOchentaPorCiento
  capitalSocial := euros 5000000
  negociacion :=
    { mercadoAdmitido := true, ininterrumpidaDuranteTodoElPeriodo := true
      accionesNominativas := true }
  permanencias := [{ mesesArrendado := 36 }]
  distribucion :=
    { beneficios := { deDividendos := euros 1000000 }, distribuidoDeDividendos := euros 1000000,
      mesesHastaElAcuerdo := 6, mesesHastaElPago := 1 }
  liquidacion := ⟨euros 500000, 0, 0⟩

/-- La SOCIMI del ejemplo cumple todos los requisitos del período. -/
theorem laSocimiDelEjemploCumpleLosRequisitos : socimiQueCumple.cumpleLosRequisitos := by decide

/-- [SOCIMI 2.6] Las rentas accesorias forman parte de los requisitos: la misma SOCIMI con 199.999,99 euros de
actividades accesorias —menos del 20 por ciento de su millón de rentas— sigue cumpliéndolos. -/
theorem laSocimiConAccesoriasBajoElVeinteCumpleLosRequisitos :
    ({ socimiQueCumple with rentas := rentasConAccesoriasBajoElVeinte }).cumpleLosRequisitos := by
  decide

/-- [SOCIMI 2.6] La misma SOCIMI con el 20 por ciento exacto de rentas accesorias no cumple los requisitos: el
precepto solo admite actividades accesorias por debajo de ese umbral, aunque el 80 por ciento de rentas del
art. 3.2 se alcance justo. -/
theorem laSocimiConElVeintePorCientoDeAccesoriasIncumpleLosRequisitos :
    ¬ ({ socimiQueCumple with rentas := rentasConElVeintePorCientoAccesorio }).cumpleLosRequisitos := by
  decide

/-- [SOCIMI 9.1] Aplicando el régimen, la liquidación de esa SOCIMI no da cuota a ingresar. -/
theorem laSocimiDelEjemploTributaACero : socimiQueCumple.liquidacion.cuotaLiquida = 0 := by decide

/-! ## Propuestas para el núcleo

`sumaDePartidas` —la suma de los importes de las partidas de una lista que cumplen un predicado
booleano— y `minMeses` —el mínimo de dos plazos en meses— no son vocabulario de la Ley 11/2009: sirven
igual a los demás módulos del Impuesto sobre Sociedades y a los del Impuesto sobre la Renta de las
Personas Físicas que valoren patrimonios o cuenten plazos. Se dejan aquí, definidos y con sus usos, a la
espera de que un segundo módulo los necesite; entonces su sitio es `LeyEspanola/Nucleo/`.

La aritmética de los porcentajes (`ochoMil_de_cuatroQuintos`, `cuatroQuintos_de_ochoMil`,
`eq_zero_of_mul_le_zero`) responde a una limitación de `omega`, que no reconoce los átomos cuyo tipo es el
abreviatura `Centimos`: si el núcleo llegara a declarar los importes como una estructura en vez de como un
abreviatura de `Nat`, esas tres demostraciones podrían escribirse directamente. -/

end LeyEspanola.IS.RegimenSOCIMI
