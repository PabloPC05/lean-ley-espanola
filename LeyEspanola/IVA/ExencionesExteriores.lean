import LeyEspanola.IVA.Tipos

/-!
# LIVA: exenciones en las operaciones exteriores (arts. 21 a 67)

Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido (LIVA), texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (BOE-A-1992-28740, última actualización 25/11/2026). Se cubren el
Título II, Capítulo I (arts. 21 a 25) y los Capítulos II y III del mismo Título (arts. 26 a 67).

Se formaliza:
* las exportaciones de bienes: la expedición fuera de la Comunidad por el transmitente ([LIVA 21.1]),
  por el adquirente no establecido con la exclusión del equipamiento y avituallamiento de medios de
  uso privado ([LIVA 21.2]), el régimen de viajeros con reembolso del impuesto soportado, residencia
  fuera de la Comunidad, salida efectiva y ausencia de expedición comercial ([LIVA 21.2.A]) y las
  tiendas libres de impuestos ([LIVA 21.2.B]), los trabajos sobre bienes muebles exportados y su
  exclusión ([LIVA 21.3]), las entregas a Organismos reconocidos con la devolución del impuesto
  soportado en el plazo de tres meses ([LIVA 21.4]), los servicios directamente relacionados con la
  exportación con sus dos condiciones y las excepciones de la letra b) ([LIVA 21.5]), los
  intermediarios ([LIVA 21.6]) y la expedición por el exportador aduanero ([LIVA 21.7]);
* las operaciones asimiladas a las exportaciones de los arts. 22, 23 y 24: buques y su afectación a la
  navegación marítima internacional con el doble cómputo de singladuras y de períodos ([LIVA 22.Uno.Primero], [LIVA 22.Uno.Segundo]), objetos y avituallamiento a bordo ([LIVA 22.Dos], [LIVA 22.Tres]), aeronaves y su dedicación esencial ([LIVA 22.Cuatro.Primero], [LIVA 22.Cuatro.Segundo]),
  objetos y avituallamiento de aeronaves ([LIVA 22.Cinco], [LIVA 22.Sexto]), servicios para las
  necesidades directas y la excepción de los estibadores ([LIVA 22.Siete]), relaciones diplomáticas y
  consulares ([LIVA 22.Ocho]), organismos internacionales ([LIVA 22.Nueve]), fuerzas armadas ([LIVA 22.Diez], [LIVA 22.Once]), oro al Banco de España ([LIVA 22.Doce]), transportes de viajeros y
  equipajes ([LIVA 22.Trece]), transporte intracomunitario de Azores y Madeira ([LIVA 22.Catorce]),
  intermediarios ([LIVA 22.Quince]) y la regla de no acumulación con los arts. 20, 20 bis, 21 y 25
  ([LIVA 22.Dieciseis]); el depósito temporal y las plataformas ([LIVA 23.Uno] a [LIVA 23.Cuatro]) y
  los regímenes aduaneros y fiscales ([LIVA 24.Uno] a [LIVA 24.Cinco]);
* las entregas intracomunitarias: requisitos materiales y formales del art. 25.Uno tras las Quick
  Fixes —transporte a otro Estado miembro, adquirente empresario o persona jurídica, NIF-IVA de otro
  Estado miembro comunicado al vendedor, inclusión en la declaración recapitulativa del art. 164.Uno.
  5.º (modelo 349) y exclusiones de los arts. 14.Uno y Dos y del régimen especial de bienes usados
  ([LIVA 25.Uno]),
  medios de transporte nuevos ([LIVA 25.Dos]), transferencias de bienes del art. 9.3.º ([LIVA 25.Tres]) y ventas en consigna del art. 9 bis.Dos ([LIVA 25.Cuatro]);
* las exenciones en adquisiciones intracomunitarias: entregas interiores no sujetas o exentas ([LIVA 26.Uno]), importaciones exentas del Capítulo III ([LIVA 26.Dos]), operaciones triangulares con sus
  cuatro requisitos ([LIVA 26.Tres]) y derecho a la devolución total ([LIVA 26.Cuatro]);
* las exenciones en importaciones de los arts. 27 a 67, con sus umbrales y plazos: el catálogo del
  art. 27 ([LIVA 27.1] a [LIVA 27.12]), el traslado de residencia con doce meses fuera, seis meses de
  posesión y doce meses sin transmitir ([LIVA 28.Uno] a [LIVA 28.Tres]), el concepto de bienes
  personales ([LIVA 29]), la vivienda secundaria ([LIVA 30.Uno], [LIVA 30.Dos]), el matrimonio con su
  ventana de dos meses antes y cuatro después ([LIVA 31.Uno] a [LIVA 31.Seis]), la herencia con dos
  años ([LIVA 32.Uno] a [LIVA 32.Cuatro]), los estudiantes con una concesión por año escolar ([LIVA 33.Uno], [LIVA 33.Dos]), el art. 34 suprimido, el régimen de viajeros con 430, 300 y 150 euros, las
  franquicias de tabaco y alcohol, la exclusión de su valor en el cómputo de los límites de valor
  global y la décima parte ([LIVA 35.Uno] a [LIVA 35.Cinco]), los pequeños envíos de 45 euros con sus
  cantidades de tabaco, alcohol, perfumes, café y té y sus extractos y esencias ([LIVA 36.Uno] a
  [LIVA 36.Tres]), el traslado de sede ([LIVA 37.Uno], [LIVA 37.Dos]), los productos agrícolas y ganaderos ([LIVA 38.Uno], [LIVA 38.Dos]), las semillas y abonos
  ([LIVA 39.Uno], [LIVA 39.Dos]), los animales de laboratorio ([LIVA 40]), las sustancias terapéuticas
  ([LIVA 41.Uno] a [LIVA 41.Tres]), las sustancias de referencia de la OMS ([LIVA 42]), los productos
  farmacéuticos deportivos ([LIVA 43]), los organismos caritativos ([LIVA 44.Uno] a [LIVA 44.Tres]),
  las personas con minusvalía ([LIVA 45.Uno] a [LIVA 45.Tres]), las víctimas de catástrofes ([LIVA 46.Uno] a [LIVA 46.Cinco]), las relaciones internacionales ([LIVA 47.1] a [LIVA 47.7]), la promoción
  comercial y las exposiciones ([LIVA 48.Uno] a [LIVA 48.Tres]), los exámenes y ensayos ([LIVA 49.Uno], [LIVA 49.Dos]), la propiedad intelectual ([LIVA 50]), los documentos turísticos ([LIVA 51.1] a [LIVA 51.3]), los documentos diversos ([LIVA 52.1] a [LIVA 52.17]), el material audiovisual
  de la ONU ([LIVA 53]), los objetos de arte ([LIVA 54]), los materiales de acondicionamiento ([LIVA 55]), la alimentación en ruta de animales ([LIVA 56]), los carburantes y lubricantes ([LIVA 57.Uno]
  a [LIVA 57.Tres]), los ataúdes y cementerios ([LIVA 58.Uno], [LIVA 58.Dos]), los productos de la
  pesca ([LIVA 59.1] a [LIVA 59.3]), el régimen diplomático y consular ([LIVA 60]), los organismos
  internacionales ([LIVA 61]), la OTAN y las fuerzas armadas ([LIVA 62]), las reimportaciones ([LIVA 63]), los servicios incluidos en la base imponible ([LIVA 64]), el depósito distinto del aduanero
  ([LIVA 65]), la doble imposición ([LIVA 66.1] a [LIVA 66.4]) y la carga de la prueba del importador
  ([LIVA 67]).

No formalizado:
- [LIVA 22.Uno.Primero] no formalizado en el trazado concreto de las escalas: el modelo comprueba el
  supuesto de las letras a) a c) (inicio y fin dentro o fuera del ámbito espacial, escalas no técnicas
  y permanencia fuera del mar territorial) y no reconstruye puertos ni aguas, que son datos del caso.
- [LIVA 23.Dos] no formalizado en la remisión: la definición, normas y requisitos del depósito temporal
  son los de la legislación aduanera, que el modelo recibe como dato.
- [LIVA 24.Dos] no formalizado en la remisión: los regímenes aduaneros y fiscales «son los definidos en
  la legislación aduanera»; el modelo tipifica la vinculación como dato.
- [LIVA 41.Dos] no formalizado en la enumeración: las definiciones de «sustancias terapéuticas de
  origen humano» y de los reactivos se recogen como dato del caso y no como lista de productos.
- [LIVA 53] no formalizado en la tabla: los códigos NC del precepto se modelan por el carácter
  educativo, científico o cultural del material y su producción por la ONU o sus organismos.
- [LIVA 65.c] no formalizado en la lista de códigos NC: las mercancías se modelan por categorías
  (patatas, aceitunas, café sin tostar, cereales, hidrocarburos, metales…) con su código NC en la
  documentación, sin validar el código.

Simplificaciones:
* Los importes van en céntimos de euro con la aritmética entera de `LeyEspanola.IVA.Tipos`.
  Caso: el umbral de 430 euros del art. 35.Uno.2.º es `euros 430 = 43000` céntimos y su décima parte
  (4300) son 43 euros.
  Fuente: LIVA art. 35.Uno.2.º y art. 35.Cinco (BOE-A-1992-28740); Ley 46/1998, art. 11 (céntimo).
* Los plazos en meses se cuentan como meses completos transcurridos, sin calendario: el modelo compara
  números de meses y no fechas.
  Caso: una importación hecha el mes 13 desde el traslado de residencia incumple el plazo máximo de
  doce meses del art. 28.Dos.5.º.
  Fuente: LIVA art. 28.Dos.5.º (BOE-A-1992-28740), que fija «el plazo máximo de doce meses».
* Las franquicias de tabaco y alcohol del art. 35.Tres y del art. 36.Tres se comprueban en milésimas
  exactas de la franquicia autorizada, de modo que la suma de porcentajes utilizados se compara con el
  100 por ciento sin redondeos.
  Caso: 100 cigarrillos y 50 puritos consumen 50 % y 50 % y caben justo en la franquicia; 101
  cigarrillos y 50 puritos piden el 100,5 % y no caben.
  Fuente: LIVA art. 35.Tres.a) y b) (BOE-A-1992-28740): «el total de los porcentajes utilizados de
  cada franquicia autorizada no supere el 100 por ciento».
* Las condiciones y requisitos que la ley remite al reglamento («en las condiciones y con los
  requisitos que se establezcan reglamentariamente», [LIVA 21], [LIVA 22], [LIVA 23], [LIVA 24], [LIVA 35]) llegan como parámetros de la estructura `Reglamento` o como datos del caso, no como texto.
  Caso: el plazo de salida del viajero es de tres meses por remisión reglamentaria; con otro parámetro
  el mismo viajero sale o no sale en plazo.
  Fuente: LIVA arts. 21 y 22 (BOE-A-1992-28740) y Reglamento del IVA, aprobado por Real Decreto
  1624/1992, art. 9 (BOE-A-1992-28739).
* La «afectación» a la navegación internacional se decide por el porcentaje de singladuras o de
  distancia del art. 22.Uno.Segundo y del art. 22.Cuatro.Segundo, que el modelo recibe ya calculado
  para el período que corresponda.
  Caso: un buque con el 51 % de sus singladuras en navegación internacional está afecto y uno con el
  50 % no lo está.
  Fuente: LIVA art. 22.Uno.Segundo («más del 50 por ciento») y art. 22.Cuatro.Segundo
  (BOE-A-1992-28740).

Interpretaciones:
* [LIVA 21.2.A] El texto vigente no fija mínimo cuantitativo para el régimen de viajeros: la letra a)
  del art. 21.2.A), en la redacción de la Ley 6/2018, solo exige que la exención «se hará efectiva
  mediante el reembolso del impuesto soportado en las adquisiciones». El modelo no introduce importe
  mínimo y lo demuestra (`viajero_sin_minimo_cuantitativo`).
  Caso: una compra de 20 euros en una tienda de Barcelona por un viajero residente en Brasil, con
  salida efectiva de los bienes, está exenta; con un mínimo reglamentario de 90,15 euros no lo estaría.
  Fuente: LIVA art. 21.2.A) y su nota de consolidación («Se modifica el apartado 2º.A).a) por el art.
  76 de la Ley 6/2018, de 3 de julio») en BOE-A-1992-28740.
* [LIVA 21.2.A.c] La letra c) exige que los bienes «salgan efectivamente del territorio de la
  Comunidad» pero no fija plazo; el modelo recibe los meses transcurridos hasta la salida y los compara
  con el plazo reglamentario, que llega como parámetro `Reglamento.plazoSalidaViajeroMeses`.
  Caso: un viajero que sale a los dos meses cumple y uno que sale a los cuatro no cumple con el plazo
  de tres meses del Reglamento del IVA.
  Fuente: LIVA art. 21.2.A.c) (BOE-A-1992-28740); Reglamento del IVA, art. 9 (BOE-A-1992-28739).
* [LIVA 21.2] La exclusión del equipamiento y avituallamiento de embarcaciones deportivas o de recreo,
  aviones de turismo y medios de transporte de uso privado se aplica solo al número 2.º, porque el
  texto la refiere a «el párrafo anterior», y no a los números 1.º ni 7.º. Se comprueba en
  `uso_privado_no_excluye_al_transmitente` y `exportador_aduanero_sin_exclusion_de_uso_privado`.
  Caso: un particular extranjero no establecido en España encarga el envío de su velero de recreo a
  Brasil (número 2.º): no hay exención; si el mismo velero lo envía el astillero vendedor (número 1.º),
  sí la hay.
  Fuente: LIVA art. 21, números 1.º, 2.º y 7.º (BOE-A-1992-28740): «Se excluyen de lo dispuesto en el
  párrafo anterior…».
* [LIVA 25.Uno] El párrafo segundo del apartado uno exige, para aplicar la exención, que el vendedor
  haya incluido la operación en la declaración recapitulativa de operaciones intracomunitarias del
  art. 164.Uno.5.º —el modelo 349—. El modelo lo toma tal como lo escribe el texto
  (`EntregaIntracomunitaria.incluidaEnLaDeclaracionRecapitulativa` y el teorema
  `sin_declaracion_recapitulativa_no_se_aplica`), pero la jurisprudencia del Tribunal de Justicia de la
  Unión Europea matiza su alcance: el número de identificación a efectos del IVA y las declaraciones
  recapitulativas son requisitos formales que ayudan a probar los requisitos materiales —transporte a
  otro Estado miembro, adquirente empresario o profesional y NIF-IVA de otro Estado miembro— y no
  condiciones de las que dependa la exención cuando esos requisitos quedan acreditados, el vendedor
  actuó de buena fe y adoptó todas las medidas razonables a su alcance y no hay indicios de fraude, sin
  perjuicio de las sanciones que procedan por el incumplimiento formal.
  Caso: una venta de 40.000 euros a un empresario de Múnich con NIF-IVA alemán comunicado y transporte a
  Alemania, no incluida en el modelo 349, queda fuera de la exención en el modelo por el párrafo
  segundo; probados los requisitos materiales y sin fraude, la jurisprudencia citada sostiene que la
  exención procede y que el defecto formal se sanciona por la vía del régimen sancionador.
  Fuente: LIVA art. 25.Uno, párrafo segundo, y art. 164.Uno.5.º (BOE-A-1992-28740); STJUE de 27 de
  septiembre de 2012, asunto C-587/10 (VSTR), y STJUE de 27 de septiembre de 2007, asunto C-146/05
  (Collée).
* [LIVA 25.Dos] El art. 25.Dos exime «en las condiciones indicadas en el apartado uno» las entregas de
  medios de transporte nuevos a quienes no son empresarios ni profesionales, que por definición no
  pueden disponer de un NIF-IVA de otro Estado miembro; la bifurcación sobre si ese NIF se exige queda
  en `Criterios.medioNuevoExigeNifDelAdquirente`.
  Caso: un concesionario de Valencia vende un turismo nuevo a un particular francés que se lo lleva: con
  la lectura adoptada la venta está exenta sin NIF-IVA del comprador; con la contraria no estaría exenta
  y habría autoliquidación en destino.
  Fuente: LIVA art. 25.Uno (requisito del NIF-IVA) y art. 25.Dos (BOE-A-1992-28740), que remite a «las
  condiciones indicadas en el apartado uno» para adquirentes que no son empresarios.
* [LIVA 26.Tres] El texto vigente del apartado 3 enumera **cuatro** requisitos (1.º a 4.º) para las
  adquisiciones triangulares, no tres: el cuarto exige que el destinatario de la entrega posterior sea
  empresario o profesional o persona jurídica no afectada por el art. 14 y con NIF-IVA español. Se
  formalizan los cuatro.
  Caso: un empresario alemán vende a un empresario italiano identificado solo en Italia y este entrega
  a un cliente español: falta el NIF-IVA español del destinatario del número 4.º y la adquisición no
  está exenta.
  Fuente: LIVA art. 26.Tres, números 1.º a 4.º (BOE-A-1992-28740).
* [LIVA 33.Dos] «La exención se concederá solamente una vez por año escolar» no dice si la unidad es el
  estudiante o la importación; la bifurcación queda en `Criterios.estudianteUnaVezPorEstudiante`.
  Caso: dos hijos estudiantes que importan cada uno su equipamiento el mismo año escolar: con la
  lectura adoptada hay dos exenciones; con la contraria, solo una.
  Fuente: LIVA art. 33.Dos (BOE-A-1992-28740).
* [LIVA 34] El art. 34 (importaciones de bienes de escaso valor) está **suprimido** con efectos de 1 de
  julio de 2021, de modo que no hay exención por escaso valor en la ley y el modelo lo declara
  (`importacionDeEscasoValorExenta`).
  Caso: un envío de 20 euros procedente de un país tercero no está exento por el art. 34; solo puede
  ampararse en el art. 36 si cumple sus requisitos.
  Fuente: LIVA art. 34 (BOE-A-1992-28740): «**(Suprimido)**», «Se suprime, con efectos de 1 de julio de
  2021, por el art. 10.7 del Real Decreto-ley 7/2021, de 27 de abril».
-/

namespace LeyEspanola.IVA.ExencionesExteriores

open LeyEspanola.IVA

/-! ## Criterios interpretativos y parámetros reglamentarios -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 25.Dos: ¿la exención de la entrega de un medio de transporte nuevo a un adquirente que no es
  empresario ni profesional exige el NIF-IVA de otro Estado miembro del art. 25.Uno? `false` = no,
  porque ese adquirente no puede disponer de él y el apartado 2 lo contempla expresamente (lectura
  adoptada); `true` = sí, porque el apartado 2 remite a «las condiciones indicadas en el apartado uno».
  Caso: un concesionario de Valencia vende un turismo nuevo a un particular francés que se lo lleva:
  con `false` la venta está exenta; con `true` no lo está.
  Fuente: LIVA art. 25.Uno y art. 25.Dos (BOE-A-1992-28740). -/
  medioNuevoExigeNifDelAdquirente : Bool := false
  /-- Art. 33.Dos: «solamente una vez por año escolar», ¿por estudiante o por importación? `true` = por
  estudiante (lectura adoptada); `false` = una sola vez aunque sean varios estudiantes.
  Caso: dos hijos que importan su equipamiento el mismo año escolar: con `true` hay dos exenciones; con
  `false`, solo una.
  Fuente: LIVA art. 33.Uno y art. 33.Dos (BOE-A-1992-28740). -/
  estudianteUnaVezPorEstudiante : Bool := true
  /-- Art. 21.5, párrafo final: los servicios de arrendamiento de medios de transporte, embalaje y
  acondicionamiento de la carga, reconocimiento de mercancías «y otros análogos» quedan dispensados de
  la condición de la letra b). `true` = basta con que sean previos e imprescindibles para el envío
  (lectura adoptada); `false` = la dispensa se limita a los servicios enumerados y un servicio análogo
  necesita además haberse prestado después de la expedición.
  Caso: un servicio de pesaje previo al envío contratado por el exportador: con `true` está exento; con
  `false` no, porque se prestó antes de la expedición y no figura en la lista.
  Fuente: LIVA art. 21.5, letra b) y párrafo final (BOE-A-1992-28740). -/
  servicioPrevioImprescindibleBasta : Bool := true
  /-- Art. 36.Tres: el precepto enumera las cantidades de labores de tabaco, alcoholes, perfumes, café y
  té unidas por «o» y añade que «si los bienes comprendidos en este apartado excedieran de las
  cantidades señaladas, se excluirán en su totalidad». `true` = lectura acumulativa (adoptada): cada
  cantidad es un máximo propio y el envío puede comprender bienes de todas las letras a la vez, porque
  el «o» enumera las mercancías amparadas y la exclusión final habla de «las cantidades» en plural;
  `false` = lectura disyuntiva: el envío solo puede comprender bienes de una de las cinco letras del
  apartado —a) tabaco, b) alcoholes, c) perfumes y aguas de tocador, d) café y e) té—.
  Caso: un envío con 50 cigarrillos y dos litros de vino, cada cantidad dentro de su máximo, está exento
  con `true` y no lo está con `false`, porque mezcla dos de las alternativas del apartado.
  Fuente: LIVA art. 36.Tres, letras a) a e) y párrafo final (BOE-A-1992-28740). -/
  cantidadesDelArt36SeAcumulan : Bool := true

/-- Parámetros que la ley remite al reglamento ([LIVA 21], [LIVA 22], [LIVA 23], [LIVA 24]). -/
structure Reglamento where
  /-- Plazo máximo, en meses, para que el viajero saque los bienes de la Comunidad tras la compra.
  Interpretación: la LIVA no lo fija; el Reglamento del IVA lo sitúa en tres meses.
  Caso: el viajero que sale a los dos meses cumple; el que sale a los cuatro, no.
  Fuente: LIVA art. 21.2.A.c) (BOE-A-1992-28740); Reglamento del IVA, Real Decreto 1624/1992, art. 9
  (BOE-A-1992-28739). -/
  plazoSalidaViajeroMeses : Nat := 3

/-! ## Exportaciones de bienes (art. 21) -/

/-- [LIVA 21.1] [LIVA 21.2] [LIVA 21.7] Quién expide o transporta los bienes fuera de la Comunidad:
es el criterio con que el artículo reparte sus números. -/
inductive QuienExpide where
  /-- Número 1.º: el transmitente. -/
  | transmitente
  /-- Número 1.º: un tercero que actúe en nombre y por cuenta del transmitente. -/
  | terceroPorCuentaDelTransmitente
  /-- Número 2.º: el adquirente no establecido en el territorio de aplicación del impuesto. -/
  | adquirenteNoEstablecido
  /-- Número 2.º: un tercero que actúe en nombre y por cuenta de ese adquirente. -/
  | terceroPorCuentaDelAdquirente
  /-- Número 7.º: quien ostenta la condición de exportador conforme a la normativa aduanera, distinto
  del transmitente y del adquirente no establecido. -/
  | exportadorAduanero
  /-- Número 7.º: un tercero que actúe en nombre y por cuenta de ese exportador. -/
  | terceroPorCuentaDelExportador
  deriving Repr, DecidableEq

/-- Datos de una entrega de bienes que puede ser exportación exenta. -/
structure EntregaExportacion where
  /-- Los bienes se expiden o transportan fuera de la Comunidad ([LIVA 21.1], [LIVA 21.2]). -/
  saleDeLaComunidad : Bool := false
  /-- Quién realiza la expedición o el transporte. -/
  quienExpide : QuienExpide := .transmitente
  /-- El adquirente está establecido en el territorio de aplicación del impuesto. -/
  adquirenteEstablecidoEnTAI : Bool := true
  /-- Los bienes se destinan al equipamiento o avituallamiento de embarcaciones deportivas o de
  recreo, aviones de turismo o cualquier medio de transporte de uso privado ([LIVA 21.2]). -/
  equipamientoDeUsoPrivado : Bool := false
  /-- El exportador aduanero del número 7.º es distinto del transmitente y del adquirente no
  establecido ([LIVA 21.7]). -/
  exportadorDistintoDelTransmitenteYDelAdquirente : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 21.1] [LIVA 21.2] [LIVA 21.7] La entrega está exenta si los bienes salen de la Comunidad y
la expedición la hace alguno de los sujetos del artículo: el transmitente o su tercero (número 1.º),
el adquirente no establecido o su tercero (número 2.º), o el exportador aduanero o su tercero (número
7.º). La exclusión del equipamiento de uso privado solo alcanza al número 2.º. -/
def EntregaExportacion.exentaB (o : EntregaExportacion) : Bool :=
  o.saleDeLaComunidad &&
    (match o.quienExpide with
      | .transmitente => true
      | .terceroPorCuentaDelTransmitente => true
      | .adquirenteNoEstablecido => !o.adquirenteEstablecidoEnTAI && !o.equipamientoDeUsoPrivado
      | .terceroPorCuentaDelAdquirente => !o.adquirenteEstablecidoEnTAI && !o.equipamientoDeUsoPrivado
      | .exportadorAduanero => o.exportadorDistintoDelTransmitenteYDelAdquirente
      | .terceroPorCuentaDelExportador => o.exportadorDistintoDelTransmitenteYDelAdquirente)

/-- [LIVA 21.1] [LIVA 21.2] [LIVA 21.7] Predicado de exención de la entrega exportada. -/
def EntregaExportacion.Exenta (o : EntregaExportacion) : Prop := o.exentaB = true

instance (o : EntregaExportacion) : Decidable o.Exenta :=
  inferInstanceAs (Decidable (o.exentaB = true))

/-- El astillero que expide el buque fuera de la Comunidad está exento por el número 1.º ([LIVA 21.1]). -/
example : (EntregaExportacion.exentaB {
    saleDeLaComunidad := true,
    quienExpide := .transmitente,
    adquirenteEstablecidoEnTAI := false }) = true := by decide

/-- El adquirente no establecido que expide fuera de la Comunidad está exento por el número 2.º
([LIVA 21.2]). -/
example : (EntregaExportacion.exentaB {
    saleDeLaComunidad := true,
    quienExpide := .adquirenteNoEstablecido,
    adquirenteEstablecidoEnTAI := false }) = true := by decide

/-- El adquirente establecido en el territorio de aplicación del impuesto no ampara la exención del
número 2.º ([LIVA 21.2]). -/
example : ¬ (EntregaExportacion.Exenta {
    saleDeLaComunidad := true,
    quienExpide := .adquirenteNoEstablecido,
    adquirenteEstablecidoEnTAI := true }) := by decide

/-- El velero de recreo que expide el adquirente no establecido queda excluido ([LIVA 21.2]). -/
example : ¬ (EntregaExportacion.Exenta {
    saleDeLaComunidad := true,
    quienExpide := .adquirenteNoEstablecido,
    adquirenteEstablecidoEnTAI := false,
    equipamientoDeUsoPrivado := true }) := by decide

/-- [LIVA 21.1] La exclusión del equipamiento de uso privado no alcanza al número 1.º: el mismo velero
expedido por el transmitente está exento. -/
theorem uso_privado_no_excluye_al_transmitente (o : EntregaExportacion)
    (h : o.quienExpide = .transmitente) (hs : o.saleDeLaComunidad = true) : o.Exenta := by
  simp [EntregaExportacion.Exenta, EntregaExportacion.exentaB, h, hs]

/-- [LIVA 21.2] La exclusión del uso privado sí alcanza al número 2.º: con equipamiento de uso privado
la entrega no está exenta aunque los bienes salgan. -/
theorem uso_privado_excluye_al_adquirente_no_establecido (o : EntregaExportacion)
    (h : o.quienExpide = .adquirenteNoEstablecido) (hpriv : o.equipamientoDeUsoPrivado = true) :
    ¬ o.Exenta := by
  simp [EntregaExportacion.Exenta, EntregaExportacion.exentaB, h, hpriv]

/-- [LIVA 21] Sin salida de los bienes de la Comunidad no hay exportación exenta, expida quien expida. -/
theorem sin_salida_no_hay_exportacion (o : EntregaExportacion) (h : o.saleDeLaComunidad = false) :
    ¬ o.Exenta := by
  simp [EntregaExportacion.Exenta, EntregaExportacion.exentaB, h]

/-- [LIVA 21.7] El exportador aduanero solo ampara la exención si es distinto del transmitente y del
adquirente no establecido. -/
theorem exportador_no_distinto_no_exime (o : EntregaExportacion)
    (h : o.quienExpide = .exportadorAduanero)
    (hd : o.exportadorDistintoDelTransmitenteYDelAdquirente = false) : ¬ o.Exenta := by
  simp [EntregaExportacion.Exenta, EntregaExportacion.exentaB, h, hd]

/-- [LIVA 21.7] La entrega expedida por el exportador aduanero distinto está exenta y su párrafo no
contiene la exclusión de uso privado del número 2.º. -/
theorem exportador_aduanero_sin_exclusion_de_uso_privado (o : EntregaExportacion)
    (h : o.quienExpide = .exportadorAduanero) (hs : o.saleDeLaComunidad = true)
    (hd : o.exportadorDistintoDelTransmitenteYDelAdquirente = true) : o.Exenta := by
  simp [EntregaExportacion.Exenta, EntregaExportacion.exentaB, h, hs, hd]

/-- Datos del viajero que compra bienes para sacarlos de la Comunidad (régimen de viajeros). -/
structure EntregaViajero where
  /-- El viajero tiene su residencia habitual fuera del territorio de la Comunidad ([LIVA 21.2.A.b]). -/
  residenciaFueraDeLaComunidad : Bool := false
  /-- Los bienes salen efectivamente del territorio de la Comunidad ([LIVA 21.2.A.c]). -/
  salidaEfectivaDeLosBienes : Bool := false
  /-- El conjunto de los bienes adquiridos constituye una expedición comercial ([LIVA 21.2.A.d]). -/
  constituyeExpedicionComercial : Bool := false
  /-- Meses transcurridos entre la adquisición y la salida efectiva de los bienes. -/
  mesesHastaLaSalida : Nat := 0
  /-- Importe total de la compra, que la ley vigente no toma en cuenta ([LIVA 21.2.A.a]). -/
  importeTotal : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 21.2.A] La entrega al viajero está exenta si tiene su residencia habitual fuera de la
Comunidad, los bienes salen efectivamente de ella, no constituyen expedición comercial y salen dentro
del plazo reglamentario. -/
def EntregaViajero.exentaB (v : EntregaViajero) (r : Reglamento) : Bool :=
  v.residenciaFueraDeLaComunidad && v.salidaEfectivaDeLosBienes && !v.constituyeExpedicionComercial &&
    decide (v.mesesHastaLaSalida ≤ r.plazoSalidaViajeroMeses)

/-- [LIVA 21.2.A] Predicado de exención de la entrega al viajero. -/
def EntregaViajero.Exenta (v : EntregaViajero) (r : Reglamento := {}) : Prop := v.exentaB r = true

instance (v : EntregaViajero) (r : Reglamento) : Decidable (v.Exenta r) :=
  inferInstanceAs (Decidable (v.exentaB r = true))

/-- [LIVA 21.2.A] La venta de 1.500 euros a un viajero residente en Brasil que sale a los dos meses
está exenta. -/
example : (EntregaViajero.Exenta {
    residenciaFueraDeLaComunidad := true,
    salidaEfectivaDeLosBienes := true,
    mesesHastaLaSalida := 2,
    importeTotal := euros 1500 }) := by decide

/-- [LIVA 21.2.A.d] Una expedición comercial no se ampara en el régimen de viajeros. -/
example : ¬ (EntregaViajero.Exenta {
    residenciaFueraDeLaComunidad := true,
    salidaEfectivaDeLosBienes := true,
    constituyeExpedicionComercial := true,
    mesesHastaLaSalida := 1 }) := by decide

/-- [LIVA 21.2.A.c] Sin salida efectiva de los bienes no hay exención. -/
example : ¬ (EntregaViajero.Exenta {
    residenciaFueraDeLaComunidad := true,
    salidaEfectivaDeLosBienes := false,
    mesesHastaLaSalida := 1 }) := by decide

/-- [LIVA 21.2.A] La exención del régimen de viajeros no depende del importe: la ley vigente no fija
mínimo cuantitativo y la letra a) solo ordena que se haga efectiva mediante reembolso del impuesto
soportado. -/
theorem viajero_sin_minimo_cuantitativo (v : EntregaViajero) (r : Reglamento) (a b : Centimos) :
    EntregaViajero.exentaB { v with importeTotal := a } r =
      EntregaViajero.exentaB { v with importeTotal := b } r := by
  rfl

/-- [LIVA 21.2.A.c] Fuera del plazo reglamentario de salida no hay exención. -/
theorem viajero_fuera_de_plazo_no_exento (v : EntregaViajero) (r : Reglamento)
    (h : r.plazoSalidaViajeroMeses < v.mesesHastaLaSalida) : ¬ v.Exenta r := by
  intro hx
  have hb : v.exentaB r = true := hx
  unfold EntregaViajero.exentaB at hb
  have hd : decide (v.mesesHastaLaSalida ≤ r.plazoSalidaViajeroMeses) = true :=
    ((Bool.and_eq_true _ _).mp hb).2
  exact absurd (of_decide_eq_true hd) (Nat.not_le_of_lt h)

/-- [LIVA 21.2.A] El reembolso del impuesto soportado es la forma de hacer efectiva la exención: se
devuelve la cuota íntegra soportada en la adquisición. -/
def reembolsoAlViajero (cuotaSoportada : Centimos) : Centimos := cuotaSoportada

/-- [LIVA 21.2.A.a] El reembolso alcanza toda la cuota soportada. -/
theorem reembolso_integro (cuota : Centimos) : reembolsoAlViajero cuota = cuota := rfl

/-- Datos de una entrega en tienda libre de impuestos o a bordo ([LIVA 21.2.B]). -/
structure EntregaTiendaLibreDeImpuestos where
  /-- La tienda existe bajo control aduanero en un puerto o aeropuerto. -/
  tiendaBajoControlAduaneroEnPuertoOAeropuerto : Bool := false
  /-- El adquirente sale inmediatamente con destino a territorios terceros. -/
  saleInmediatamenteATerritoriosTerceros : Bool := false
  /-- La entrega se efectúa a bordo de un buque o aeronave con destino a puertos o aeropuertos de
  territorios terceros. -/
  aBordoConDestinoATerritoriosTerceros : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 21.2.B] Están exentas las entregas en tiendas libres de impuestos a quien sale
inmediatamente a territorios terceros y las efectuadas a bordo de buques o aeronaves con ese destino. -/
def EntregaTiendaLibreDeImpuestos.exentaB (t : EntregaTiendaLibreDeImpuestos) : Bool :=
  (t.tiendaBajoControlAduaneroEnPuertoOAeropuerto && t.saleInmediatamenteATerritoriosTerceros) ||
    t.aBordoConDestinoATerritoriosTerceros

/-- [LIVA 21.2.B] Predicado de exención de la entrega en tienda libre de impuestos. -/
def EntregaTiendaLibreDeImpuestos.Exenta (t : EntregaTiendaLibreDeImpuestos) : Prop :=
  t.exentaB = true

instance (t : EntregaTiendaLibreDeImpuestos) : Decidable t.Exenta :=
  inferInstanceAs (Decidable (t.exentaB = true))

/-- [LIVA 21.2.B] La tienda del aeropuerto a quien vuela a un territorio tercero está exenta. -/
example : (EntregaTiendaLibreDeImpuestos.Exenta {
    tiendaBajoControlAduaneroEnPuertoOAeropuerto := true,
    saleInmediatamenteATerritoriosTerceros := true }) := by decide

/-- [LIVA 21.2.B] La tienda del aeropuerto a quien vuela a otro Estado miembro no está exenta. -/
example : ¬ (EntregaTiendaLibreDeImpuestos.Exenta {
    tiendaBajoControlAduaneroEnPuertoOAeropuerto := true,
    saleInmediatamenteATerritoriosTerceros := false }) := by decide

/-- [LIVA 21.2.B] Las dos modalidades son alternativas: basta la entrega a bordo con destino a
territorios terceros. -/
theorem ventaABordo_basta (t : EntregaTiendaLibreDeImpuestos)
    (h : t.aBordoConDestinoATerritoriosTerceros = true) : t.Exenta := by
  simp [EntregaTiendaLibreDeImpuestos.Exenta, EntregaTiendaLibreDeImpuestos.exentaB, h]

/-- [LIVA 21.2.A.d] No hay expedición comercial cuando los bienes se adquieren ocasionalmente, se
destinan al uso personal, familiar o a regalos y por su naturaleza y cantidad no puede presumirse que
sean objeto de una actividad comercial. -/
def esExpedicionComercial (adquisicionOcasional : Bool) (usoPersonalFamiliarORegalos : Bool)
    (presumibleActividadComercial : Bool) : Bool :=
  !adquisicionOcasional || !usoPersonalFamiliarORegalos || presumibleActividadComercial

example : esExpedicionComercial true true false = false := by decide
example : esExpedicionComercial false true false = true := by decide
example : esExpedicionComercial true true true = true := by decide

/-- [LIVA 21.2.A.d] Los bienes adquiridos ocasionalmente para uso personal y sin presunción de
actividad comercial no constituyen expedición comercial. -/
theorem uso_personal_no_es_expedicion_comercial (a u : Bool)
    (ha : a = true) (hu : u = true) : esExpedicionComercial a u false = false := by
  simp [esExpedicionComercial, ha, hu]

/-- [LIVA 21.3] Quién expide los bienes una vez transformados en el territorio de aplicación del
impuesto. -/
inductive QuienExpideTrasLosTrabajos where
  /-- Quien ha efectuado los trabajos. -/
  | quienRealizoLosTrabajos
  /-- El destinatario de los trabajos no establecido en el territorio de aplicación del impuesto. -/
  | destinatarioNoEstablecido
  /-- Persona distinta que ostenta la condición de exportador conforme a la normativa aduanera. -/
  | exportadorAduanero
  /-- Otra persona que actúe en nombre y por cuenta de cualquiera de los anteriores. -/
  | terceroPorCuentaDeLosAnteriores
  deriving Repr, DecidableEq

/-- Datos de los trabajos sobre bienes muebles exportados ([LIVA 21.3]). -/
structure TrabajosParaExportacion where
  /-- Los bienes se adquirieron o importaron para ser objeto de los trabajos en el territorio de
  aplicación del impuesto. -/
  bienesAdquiridosOImportadosParaLosTrabajosEnTAI : Bool := false
  /-- Los bienes se expiden o transportan fuera de la Comunidad seguidamente a los trabajos. -/
  salenDeLaComunidadTrasLosTrabajos : Bool := false
  /-- Quién realiza esa expedición. -/
  quienExpide : QuienExpideTrasLosTrabajos := .quienRealizoLosTrabajos
  /-- Los trabajos son de reparación o mantenimiento de embarcaciones deportivas o de recreo, aviones
  de turismo o cualquier medio de transporte de uso privado. -/
  reparacionOMantenimientoDeMedioDeUsoPrivado : Bool := false
  /-- Esos medios se introdujeron en régimen de tránsito o de importación temporal. -/
  introducidoEnTransitoOImportacionTemporal : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 21.3] Los trabajos están exentos si los bienes se trajeron al territorio para ellos, salen
después fuera de la Comunidad y la expedición la hace alguno de los sujetos del precepto; no lo están
si son reparaciones o mantenimientos de medios de uso privado introducidos en tránsito o importación
temporal. -/
def TrabajosParaExportacion.exentaB (t : TrabajosParaExportacion) : Bool :=
  t.bienesAdquiridosOImportadosParaLosTrabajosEnTAI && t.salenDeLaComunidadTrasLosTrabajos &&
    !(t.reparacionOMantenimientoDeMedioDeUsoPrivado && t.introducidoEnTransitoOImportacionTemporal)

/-- [LIVA 21.3] Predicado de exención de los trabajos. -/
def TrabajosParaExportacion.Exenta (t : TrabajosParaExportacion) : Prop := t.exentaB = true

instance (t : TrabajosParaExportacion) : Decidable t.Exenta :=
  inferInstanceAs (Decidable (t.exentaB = true))

/-- [LIVA 21.3] El taller que repara un reloj traído para ello y lo envía a Suiza está exento. -/
example : (TrabajosParaExportacion.Exenta {
    bienesAdquiridosOImportadosParaLosTrabajosEnTAI := true,
    salenDeLaComunidadTrasLosTrabajos := true }) := by decide

/-- [LIVA 21.3] La reparación de un yate de recreo introducido en importación temporal no está exenta. -/
example : ¬ (TrabajosParaExportacion.Exenta {
    bienesAdquiridosOImportadosParaLosTrabajosEnTAI := true,
    salenDeLaComunidadTrasLosTrabajos := true,
    reparacionOMantenimientoDeMedioDeUsoPrivado := true,
    introducidoEnTransitoOImportacionTemporal := true }) := by decide

/-- [LIVA 21.3] La exclusión exige las dos circunstancias: la reparación de un medio de uso privado que
no entró en tránsito ni en importación temporal no queda excluida. -/
theorem reparacion_de_uso_privado_no_excluida_sin_transito (t : TrabajosParaExportacion)
    (h : t.introducidoEnTransitoOImportacionTemporal = false) :
    t.exentaB = (t.bienesAdquiridosOImportadosParaLosTrabajosEnTAI &&
      t.salenDeLaComunidadTrasLosTrabajos) := by
  simp [TrabajosParaExportacion.exentaB, h]

/-- [LIVA 21.4] Entrega de bienes a Organismos reconocidos que los exportan en actividades
humanitarias, caritativas o educativas y con reconocimiento previo del derecho a la exención. -/
structure EntregaAOrganismoReconocido where
  organismoReconocido : Bool := false
  organizaActividadHumanitariaCaritativaOEducativa : Bool := false
  exportaFueraDeLaComunidad : Bool := false
  previoReconocimientoDelDerechoALaExencion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 21.4] La entrega está exenta si concurren el reconocimiento del organismo, la finalidad, la
exportación y el previo reconocimiento del derecho. -/
def EntregaAOrganismoReconocido.exentaB (e : EntregaAOrganismoReconocido) : Bool :=
  e.organismoReconocido && e.organizaActividadHumanitariaCaritativaOEducativa &&
    e.exportaFueraDeLaComunidad && e.previoReconocimientoDelDerechoALaExencion

/-- [LIVA 21.4] Predicado de exención de la entrega al Organismo reconocido. -/
def EntregaAOrganismoReconocido.Exenta (e : EntregaAOrganismoReconocido) : Prop := e.exentaB = true

instance (e : EntregaAOrganismoReconocido) : Decidable e.Exenta :=
  inferInstanceAs (Decidable (e.exentaB = true))

/-- [LIVA 21.4] La entrega a una ONG reconocida que exporta material sanitario está exenta. -/
example : (EntregaAOrganismoReconocido.Exenta {
    organismoReconocido := true,
    organizaActividadHumanitariaCaritativaOEducativa := true,
    exportaFueraDeLaComunidad := true,
    previoReconocimientoDelDerechoALaExencion := true }) := by decide

/-- [LIVA 21.4] Sin el previo reconocimiento del derecho no hay exención. -/
example : ¬ (EntregaAOrganismoReconocido.Exenta {
    organismoReconocido := true,
    organizaActividadHumanitariaCaritativaOEducativa := true,
    exportaFueraDeLaComunidad := true,
    previoReconocimientoDelDerechoALaExencion := false }) := by decide

/-- [LIVA 21.4] El previo reconocimiento del derecho a la exención es requisito, no formalidad
posterior: sin él la entrega no está exenta. -/
theorem organismo_sin_reconocimiento_previo_no_exento (e : EntregaAOrganismoReconocido)
    (h : e.previoReconocimientoDelDerechoALaExencion = false) : ¬ e.Exenta := by
  simp [EntregaAOrganismoReconocido.Exenta, EntregaAOrganismoReconocido.exentaB, h]

/-- [LIVA 21.4] Devolución al ente público o establecimiento social de las cuotas soportadas no
deducidas, solicitada en el plazo de tres meses desde la entrega. -/
def devolucionAEntePublico (solicitadaDentroDeTresMeses : Bool)
    (cuotasSoportadasNoDeducidas : Centimos) : Centimos :=
  if solicitadaDentroDeTresMeses then cuotasSoportadasNoDeducidas else 0

/-- [LIVA 21.4] La devolución se concede si la solicitud se presenta en plazo y alcanza las cuotas
soportadas no deducidas. -/
theorem devolucion_en_plazo_integra (cuotas : Centimos) :
    devolucionAEntePublico true cuotas = cuotas := by
  unfold devolucionAEntePublico
  rw [ite_eq_left rfl]

/-- [LIVA 21.4] Fuera del plazo de tres meses no hay devolución. -/
theorem devolucion_fuera_de_plazo_no_procede (cuotas : Centimos) :
    devolucionAEntePublico false cuotas = 0 := by
  unfold devolucionAEntePublico
  rw [ite_eq_right (by decide : ¬ ((false : Bool) = true))]

/-- [LIVA 21.5.a] Destinatarios de los servicios directamente relacionados con la exportación. -/
inductive DestinatarioServicioExportacion where
  /-- Quien realiza la exportación. -/
  | exportador
  /-- El destinatario de los bienes exportados. -/
  | destinatarioDeLosBienes
  /-- Su representante aduanero. -/
  | representanteAduanero
  /-- Los transitarios y consignatarios que actúen por cuenta de unos u otros. -/
  | transitarioOConsignatario
  /-- Cualquier otro destinatario. -/
  | otro
  deriving Repr, DecidableEq

/-- Datos de un servicio que puede estar directamente relacionado con una exportación ([LIVA 21.5]). -/
structure ServicioVinculadoAExportacion where
  /-- El servicio goza de exención por el art. 20 de la ley (queda fuera del art. 21.5.º). -/
  exentoPorElArticulo20 : Bool := false
  /-- Destinatario del servicio ([LIVA 21.5.a]). -/
  destinatario : DestinatarioServicioExportacion := .otro
  /-- El servicio se realiza a partir de la expedición de los bienes con destino a un punto fuera de
  la Comunidad o en zona portuaria, aeroportuaria o fronteriza para su inmediata expedición ([LIVA 21.5.b]). -/
  realizadoDesdeLaExpedicion : Bool := false
  /-- El servicio es de arrendamiento de medios de transporte, embalaje, acondicionamiento de la carga,
  reconocimiento de mercancías por cuenta de los adquirentes u otro análogo imprescindible antes del
  envío ([LIVA 21.5], párrafo final). -/
  esDeLosDispensadosDeLaLetraB : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 21.5] El servicio está exento si no goza de la exención del art. 20, se presta a los
destinatarios de la letra a) y cumple la condición temporal de la letra b) o es uno de los servicios
que el párrafo final dispensa de ella. -/
def ServicioVinculadoAExportacion.exentaB (c : Criterios)
    (s : ServicioVinculadoAExportacion) : Bool :=
  !s.exentoPorElArticulo20 &&
    (match s.destinatario with
      | .exportador => true
      | .destinatarioDeLosBienes => true
      | .representanteAduanero => true
      | .transitarioOConsignatario => true
      | .otro => false) &&
    (s.realizadoDesdeLaExpedicion ||
      (s.esDeLosDispensadosDeLaLetraB && c.servicioPrevioImprescindibleBasta))

/-- [LIVA 21.5] Predicado de exención del servicio vinculado a la exportación. -/
def ServicioVinculadoAExportacion.Exenta (s : ServicioVinculadoAExportacion)
    (c : Criterios := {}) : Prop := s.exentaB c = true

instance (s : ServicioVinculadoAExportacion) (c : Criterios) : Decidable (s.Exenta c) :=
  inferInstanceAs (Decidable (s.exentaB c = true))

/-- [LIVA 21.5] El transporte del contenedor hasta el puerto, contratado por el exportador, está
exento. -/
example : (ServicioVinculadoAExportacion.Exenta {
    destinatario := .exportador,
    realizadoDesdeLaExpedicion := true }) := by decide

/-- [LIVA 21.5.a] El servicio prestado a un destinatario ajeno a la exportación no está exento. -/
example : ¬ (ServicioVinculadoAExportacion.Exenta {
    destinatario := .otro,
    realizadoDesdeLaExpedicion := true }) := by decide

/-- [LIVA 21.5] Un servicio exento por el art. 20 no se ampara además en el art. 21.5.º. -/
theorem servicio_exento_por_el_20_no_se_acoge_al_21_5 (s : ServicioVinculadoAExportacion)
    (h : s.exentoPorElArticulo20 = true) : ¬ s.Exenta := by
  simp [ServicioVinculadoAExportacion.Exenta, ServicioVinculadoAExportacion.exentaB, h]

/-- [LIVA 21.5] El embalaje previo contratado por el exportador está exento por la dispensa del
párrafo final, aunque no se realice a partir de la expedición. -/
theorem embalaje_previo_dispensado (s : ServicioVinculadoAExportacion) (c : Criterios)
    (hd : s.esDeLosDispensadosDeLaLetraB = true) (hc : c.servicioPrevioImprescindibleBasta = true)
    (h20 : s.exentoPorElArticulo20 = false) (hdes : s.destinatario = .exportador) : s.Exenta c := by
  simp [ServicioVinculadoAExportacion.Exenta, ServicioVinculadoAExportacion.exentaB, h20, hdes, hd, hc]

/-- [LIVA 21.6] [LIVA 22.Quince] El intermediario que actúa en nombre y por cuenta de terceros en una
operación exenta del artículo está exento. -/
def servicioDeIntermediarioExento (actuaEnNombreYPorCuentaDeTerceros : Bool)
    (intervieneEnOperacionExentaDelArticulo : Bool) : Bool :=
  actuaEnNombreYPorCuentaDeTerceros && intervieneEnOperacionExentaDelArticulo

example : servicioDeIntermediarioExento true true = true := by decide
example : servicioDeIntermediarioExento false true = false := by decide

/-- [LIVA 21.6] Sin intervención en una operación exenta del artículo no hay exención para el
intermediario. -/
theorem intermediario_sin_operacion_exenta_no_exento (a : Bool) :
    servicioDeIntermediarioExento a false = false := by
  simp [servicioDeIntermediarioExento]

/-! ## Operaciones asimiladas a las exportaciones (art. 22) -/

/-- [LIVA 22.Uno.1] [LIVA 22.Uno.2] [LIVA 22.Uno.3] Clases de buques del apartado uno. -/
inductive ClaseBuque where
  /-- Número 1.º: buques aptos para navegar por alta mar afectos a la navegación marítima
  internacional en actividades comerciales de transporte remunerado, industriales o de pesca. -/
  | altaMarComercialIndustrialOPesca
  /-- Número 2.º: buques afectos exclusivamente al salvamento, a la asistencia marítima o a la pesca
  costera. -/
  | salvamentoAsistenciaMaritimaOPescaCostera
  /-- Número 3.º: buques de guerra. -/
  | guerra
  /-- Buques destinados a actividades deportivas, de recreo o, en general, de uso privado, a los que la
  exención no se aplica en ningún caso ([LIVA 22.Uno.1]). -/
  | deportivoRecreoOUsoPrivado
  /-- Cualquier otro buque. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 22.Uno.Primero] Datos de una travesía por aguas marítimas. -/
structure TravesiaMaritima where
  /-- La travesía se inicia en un puerto situado en el ámbito espacial de aplicación del impuesto. -/
  seIniciaEnPuertoDelTAI : Bool := false
  /-- La travesía termina o hace escala en un puerto situado fuera de ese ámbito. -/
  terminaOHaceEscalaFueraDelTAI : Bool := false
  /-- Escalas que no son técnicas (repostar, reparar o servicios análogos no se comprenden, [LIVA 22.Uno.Primero], párrafo final). -/
  escalasNoTecnicas : Nat := 0
  /-- Horas de permanencia en aguas situadas fuera del mar territorial del ámbito espacial. -/
  horasFueraDelMarTerritorial : Nat := 0
  /-- La travesía es una actividad comercial de transporte remunerado de personas o mercancías. -/
  actividadComercialDeTransporteRemunerado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Uno.Primero] Navegación marítima internacional: la que se inicia en un puerto del ámbito
espacial y termina o hace escala fuera (letra a), la que se inicia fuera (letra b) y la que se inicia
y finaliza en cualquier puerto sin escalas cuando la permanencia fuera del mar territorial excede de
cuarenta y ocho horas, salvo para los buques de transporte remunerado (letra c). -/
def navegacionMaritimaInternacional (t : TravesiaMaritima) : Bool :=
  (t.seIniciaEnPuertoDelTAI && t.terminaOHaceEscalaFueraDelTAI) ||
    !t.seIniciaEnPuertoDelTAI ||
    (!t.actividadComercialDeTransporteRemunerado && decide (t.escalasNoTecnicas = 0) &&
      decide (48 < t.horasFueraDelMarTerritorial))

/-- [LIVA 22.Uno.Primero.a] La travesía que empieza en el ámbito espacial y termina o hace escala
fuera es navegación marítima internacional. -/
example : navegacionMaritimaInternacional {
    seIniciaEnPuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := true } = true := by decide

/-- [LIVA 22.Uno.Primero.b] La travesía que empieza fuera del ámbito espacial lo es aunque termine
dentro. -/
example : navegacionMaritimaInternacional {
    seIniciaEnPuertoDelTAI := false,
    terminaOHaceEscalaFueraDelTAI := false } = true := by decide

/-- [LIVA 22.Uno.Primero.c] El circuito que empieza y acaba dentro, sin escalas y con cuarenta y
nueve horas fuera del mar territorial, es navegación marítima internacional. -/
example : navegacionMaritimaInternacional {
    seIniciaEnPuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := false,
    escalasNoTecnicas := 0,
    horasFueraDelMarTerritorial := 49 } = true := by decide

/-- [LIVA 22.Uno.Primero.c] Con cuarenta y ocho horas exactas no se supera el umbral. -/
example : navegacionMaritimaInternacional {
    seIniciaEnPuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := false,
    escalasNoTecnicas := 0,
    horasFueraDelMarTerritorial := 48 } = false := by decide

/-- [LIVA 22.Uno.Primero.c] La regla de las cuarenta y ocho horas no se aplica a los buques que
realizan actividades comerciales de transporte remunerado. -/
example : navegacionMaritimaInternacional {
    seIniciaEnPuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := false,
    escalasNoTecnicas := 0,
    horasFueraDelMarTerritorial := 72,
    actividadComercialDeTransporteRemunerado := true } = false := by decide

/-- [LIVA 22.Uno.Primero.c] El circuito con una escala no técnica no es navegación marítima
internacional por la letra c). -/
example : navegacionMaritimaInternacional {
    seIniciaEnPuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := false,
    escalasNoTecnicas := 1,
    horasFueraDelMarTerritorial := 72 } = false := by decide

/-- [LIVA 22.Uno.Primero] Fuera del ámbito espacial siempre hay navegación internacional: la letra b)
no exige horas ni ausencia de escalas. -/
theorem inicio_fuera_siempre_es_internacional (t : TravesiaMaritima)
    (h : t.seIniciaEnPuertoDelTAI = false) : navegacionMaritimaInternacional t = true := by
  simp [navegacionMaritimaInternacional, h]

/-- [LIVA 22.Uno.Primero.c] La regla de las cuarenta y ocho horas exige superar el umbral: con menos
horas el circuito interior no es navegación internacional. -/
theorem circuito_corto_no_es_internacional (t : TravesiaMaritima)
    (hin : t.seIniciaEnPuertoDelTAI = true) (hfin : t.terminaOHaceEscalaFueraDelTAI = false)
    (hh : t.horasFueraDelMarTerritorial ≤ 48) : navegacionMaritimaInternacional t = false := by
  have hdec : decide (48 < t.horasFueraDelMarTerritorial) = false := by
    rw [decide_eq_false_iff_not]
    exact Nat.not_lt_of_le hh
  simp [navegacionMaritimaInternacional, hin, hfin, hdec]

/-- [LIVA 22.Uno.Segundo.a] [LIVA 22.Uno.Segundo.b] Períodos de tiempo con que se mide la afectación a
la navegación marítima internacional. -/
inductive PeriodoDeComputo where
  /-- Letra a): el año natural anterior a la operación de reparación o mantenimiento. -/
  | anioNaturalAnterior
  /-- Letra b): el año natural en que se efectúa la operación. -/
  | anioNaturalDeLaOperacion
  /-- Letra b): el año natural de la operación y el siguiente, si se efectuó después del primer
  semestre. -/
  | anioNaturalDeLaOperacionYSiguiente
  deriving Repr, DecidableEq

/-- [LIVA 22.Uno.Segundo.a] [LIVA 22.Uno.Segundo.b] Período que se computa: el año anterior para las
reparaciones o mantenimientos y, en los demás supuestos, el año de la operación o el año y el siguiente
si tuvo lugar después del primer semestre. -/
def periodoDeComputo (esReparacionOMantenimiento : Bool)
    (operacionDespuesDelPrimerSemestre : Bool) : PeriodoDeComputo :=
  if esReparacionOMantenimiento then .anioNaturalAnterior
  else if operacionDespuesDelPrimerSemestre then .anioNaturalDeLaOperacionYSiguiente
  else .anioNaturalDeLaOperacion

/-- [LIVA 22.Uno.Segundo.a] La reparación o mantenimiento hechos en el segundo semestre siguen
computando el año natural anterior. -/
theorem reparacion_computa_el_anio_anterior (d : Bool) :
    periodoDeComputo true d = .anioNaturalAnterior := by
  simp [periodoDeComputo]

/-- [LIVA 22.Uno.Segundo.b] La entrega hecha en el segundo semestre computa el año de la operación y el
siguiente. -/
theorem entrega_en_el_segundo_semestre_computa_dos_anios :
    periodoDeComputo false true = .anioNaturalDeLaOperacionYSiguiente := by
  simp [periodoDeComputo]

/-- [LIVA 22.Uno.Segundo.b] La entrega hecha en el primer semestre computa solo el año de la
operación. -/
theorem entrega_en_el_primer_semestre_computa_un_anio :
    periodoDeComputo false false = .anioNaturalDeLaOperacion := by
  simp [periodoDeComputo]

/-- Datos de un buque para las exenciones del apartado uno ([LIVA 22.Uno]). -/
structure Buque where
  /-- Clase del buque. -/
  clase : ClaseBuque := .otro
  /-- Porcentaje de singladuras de navegación marítima internacional sobre el total recorrido en el
  período de cómputo ([LIVA 22.Uno.Segundo]). -/
  porcentajeSingladurasInternacionales : Nat := 0
  /-- El adquirente es la propia compañía que realiza las actividades o la entidad pública que utiliza
  el buque en sus fines de defensa ([LIVA 22.Uno]). -/
  adquirenteEsLaCompaniaOEntidadPublica : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Uno.Segundo] Un buque está afecto a la navegación marítima internacional cuando sus
recorridos en singladuras de dicha navegación representan más del 50 por ciento del total. -/
def Buque.afectoANavegacionInternacional (b : Buque) : Bool :=
  decide (50 < b.porcentajeSingladurasInternacionales)

/-- [LIVA 22.Uno] La entrega, construcción, transformación, reparación, mantenimiento, fletamento o
arrendamiento del buque está exento si el adquirente es la compañía o entidad pública y el buque es de
los comprendidos: de alta mar afecto a la navegación internacional (número 1.º), de salvamento,
asistencia marítima o pesca costera (número 2.º) o de guerra (número 3.º). Nunca lo está el destinado a
actividades deportivas, de recreo o de uso privado. -/
def entregaDeBuqueExenta (b : Buque) : Bool :=
  b.adquirenteEsLaCompaniaOEntidadPublica &&
    (match b.clase with
      | .altaMarComercialIndustrialOPesca => b.afectoANavegacionInternacional
      | .salvamentoAsistenciaMaritimaOPescaCostera => true
      | .guerra => true
      | .deportivoRecreoOUsoPrivado => false
      | .otro => false)

/-- [LIVA 22.Uno.1] El buque de alta mar con el 51 por ciento de singladuras internacionales
entregado a la naviera está exento. -/
example : entregaDeBuqueExenta {
    clase := .altaMarComercialIndustrialOPesca,
    porcentajeSingladurasInternacionales := 51,
    adquirenteEsLaCompaniaOEntidadPublica := true } = true := by decide

/-- [LIVA 22.Uno.1] Con el 50 por ciento no hay afectación y no hay exención. -/
example : entregaDeBuqueExenta {
    clase := .altaMarComercialIndustrialOPesca,
    porcentajeSingladurasInternacionales := 50,
    adquirenteEsLaCompaniaOEntidadPublica := true } = false := by decide

/-- [LIVA 22.Uno.1] La exención no se aplica en ningún caso a los buques de recreo. -/
example : entregaDeBuqueExenta {
    clase := .deportivoRecreoOUsoPrivado,
    porcentajeSingladurasInternacionales := 100,
    adquirenteEsLaCompaniaOEntidadPublica := true } = false := by decide

/-- [LIVA 22.Uno.3] El buque de guerra entregado a la Armada está exento. -/
example : entregaDeBuqueExenta {
    clase := .guerra,
    adquirenteEsLaCompaniaOEntidadPublica := true } = true := by decide

/-- [LIVA 22.Uno] El buque de recreo no está exento aunque el adquirente sea la compañía y sus
singladuras sean todas internacionales: la exclusión es absoluta. -/
theorem buque_de_recreo_nunca_exento (b : Buque) (h : b.clase = .deportivoRecreoOUsoPrivado)
    (hcomp : b.adquirenteEsLaCompaniaOEntidadPublica = true) : entregaDeBuqueExenta b = false := by
  simp [entregaDeBuqueExenta, h, hcomp]

/-- [LIVA 22.Uno.1] Sin la condición subjetiva del apartado uno no hay exención, sea cual sea la clase
del buque. -/
theorem sin_la_compania_no_hay_exencion (b : Buque)
    (h : b.adquirenteEsLaCompaniaOEntidadPublica = false) : entregaDeBuqueExenta b = false := by
  simp [entregaDeBuqueExenta, h]

/-- [LIVA 22.Uno.Segundo] La afectación exige más de la mitad de las singladuras. -/
theorem afectacion_exige_mas_de_la_mitad (b : Buque) (h : b.porcentajeSingladurasInternacionales ≤ 50) :
    b.afectoANavegacionInternacional = false := by
  unfold Buque.afectoANavegacionInternacional
  rw [decide_eq_false_iff_not]
  exact Nat.not_lt_of_le h

/-- [LIVA 22.Uno.2] Efectos de la desafectación de un buque del salvamento, la asistencia marítima o la
pesca costera: durante un plazo mínimo de un año, salvo entrega posterior del mismo. -/
def efectosDeLaDesafectacion (mesesDeEfectos : Nat) (hayEntregaPosterior : Bool) : Bool :=
  hayEntregaPosterior || decide (12 ≤ mesesDeEfectos)

example : efectosDeLaDesafectacion 12 false = true := by decide
example : efectosDeLaDesafectacion 11 false = false := by decide
example : efectosDeLaDesafectacion 11 true = true := by decide

/-- [LIVA 22.Uno.2] La entrega posterior del buque levanta el plazo mínimo de un año de la
desafectación. -/
theorem entrega_posterior_levanta_el_plazo (m : Nat) :
    efectosDeLaDesafectacion m true = true := by
  simp [efectosDeLaDesafectacion]

/-- [LIVA 22.Cuatro.1] [LIVA 22.Cuatro.2] Clases de aeronaves del apartado cuatro. -/
inductive ClaseAeronave where
  /-- Número 1.º: aeronaves utilizadas exclusivamente por compañías dedicadas esencialmente a la
  navegación aérea internacional en actividades comerciales de transporte remunerado. -/
  | companiaDeNavegacionAereaInternacional
  /-- Número 2.º: aeronaves utilizadas por entidades públicas en el cumplimiento de sus funciones
  públicas. -/
  | entidadPublicaEnFuncionesPublicas
  /-- Cualquier otra aeronave. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 22.Cuatro.Primero] Datos de una travesía por vía aérea. -/
structure TravesiaAerea where
  /-- El vuelo se inicia en un aeropuerto situado en el ámbito espacial de aplicación del impuesto. -/
  seIniciaEnAeropuertoDelTAI : Bool := false
  /-- El vuelo termina o hace escala en un aeropuerto situado fuera de ese ámbito. -/
  terminaOHaceEscalaFueraDelTAI : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Cuatro.Primero] Navegación aérea internacional: la que se inicia en un aeropuerto del
ámbito espacial y termina o hace escala fuera ([LIVA 22.Cuatro.Primero.a]) y la que se inicia fuera y
termina o hace escala dentro o fuera ([LIVA 22.Cuatro.Primero.b]). Las escalas técnicas para repostar,
reparar o servicios análogos no se comprenden. -/
def navegacionAereaInternacional (t : TravesiaAerea) : Bool :=
  (t.seIniciaEnAeropuertoDelTAI && t.terminaOHaceEscalaFueraDelTAI) || !t.seIniciaEnAeropuertoDelTAI

/-- [LIVA 22.Cuatro.Primero.a] El vuelo que sale del ámbito espacial es navegación aérea
internacional. -/
example : navegacionAereaInternacional {
    seIniciaEnAeropuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := true } = true := by decide

/-- [LIVA 22.Cuatro.Primero] El vuelo interior no es navegación aérea internacional: el apartado cuatro
no tiene la regla de las cuarenta y ocho horas del apartado uno. -/
example : navegacionAereaInternacional {
    seIniciaEnAeropuertoDelTAI := true,
    terminaOHaceEscalaFueraDelTAI := false } = false := by decide

/-- [LIVA 22.Cuatro.Primero] El vuelo interior nunca es navegación aérea internacional, a diferencia
del circuito marítimo que supera las cuarenta y ocho horas fuera del mar territorial. -/
theorem vuelo_interior_no_es_internacional (t : TravesiaAerea)
    (hin : t.seIniciaEnAeropuertoDelTAI = true) (h : t.terminaOHaceEscalaFueraDelTAI = false) :
    navegacionAereaInternacional t = false := by
  simp [navegacionAereaInternacional, hin, h]

/-- Datos de una aeronave para las exenciones del apartado cuatro ([LIVA 22.Cuatro]). -/
structure Aeronave where
  /-- Clase de la aeronave. -/
  clase : ClaseAeronave := .otra
  /-- Porcentaje de la distancia total recorrida en navegación aérea internacional sobre la recorrida
  en los vuelos del período de cómputo ([LIVA 22.Cuatro.Segundo]). -/
  porcentajeDistanciaInternacional : Nat := 0
  /-- El adquirente o destinatario es la propia compañía que realiza las actividades o la entidad
  pública que utiliza las aeronaves en funciones públicas ([LIVA 22.Cuatro]). -/
  adquirenteEsLaCompaniaOEntidadPublica : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Cuatro.Segundo] Una compañía está dedicada esencialmente a la navegación aérea
internacional cuando esa navegación representa más del 50 por ciento de la distancia total recorrida en
los vuelos del período de cómputo: el año anterior para las reparaciones y mantenimientos ([LIVA
22.Cuatro.Segundo.a]) y el año de la operación o el año y el siguiente, si la operación se efectuó
después del primer semestre, en los demás supuestos ([LIVA 22.Cuatro.Segundo.b]). -/
def Aeronave.companiaDedicadaEsencialmente (a : Aeronave) : Bool :=
  decide (50 < a.porcentajeDistanciaInternacional)

/-- [LIVA 22.Cuatro] La entrega, transformación, reparación, mantenimiento, fletamento total o
arrendamiento de la aeronave está exento si el adquirente es la compañía o entidad pública y la
aeronave es de las comprendidas en el apartado. -/
def entregaDeAeronaveExenta (a : Aeronave) : Bool :=
  a.adquirenteEsLaCompaniaOEntidadPublica &&
    (match a.clase with
      | .companiaDeNavegacionAereaInternacional => a.companiaDedicadaEsencialmente
      | .entidadPublicaEnFuncionesPublicas => true
      | .otra => false)

/-- [LIVA 22.Cuatro.1] La aeronave de la compañía con el 60 por ciento de la distancia en navegación
internacional está exenta. -/
example : entregaDeAeronaveExenta {
    clase := .companiaDeNavegacionAereaInternacional,
    porcentajeDistanciaInternacional := 60,
    adquirenteEsLaCompaniaOEntidadPublica := true } = true := by decide

/-- [LIVA 22.Cuatro.1] Con el 50 por ciento la compañía no está dedicada esencialmente a la navegación
aérea internacional. -/
example : entregaDeAeronaveExenta {
    clase := .companiaDeNavegacionAereaInternacional,
    porcentajeDistanciaInternacional := 50,
    adquirenteEsLaCompaniaOEntidadPublica := true } = false := by decide

/-- [LIVA 22.Cuatro.2] La aeronave de una entidad pública en funciones públicas está exenta sin
porcentaje. -/
example : entregaDeAeronaveExenta {
    clase := .entidadPublicaEnFuncionesPublicas,
    adquirenteEsLaCompaniaOEntidadPublica := true } = true := by decide

/-- [LIVA 22.Cuatro.2] La aeronave de una entidad pública no está exenta si el adquirente no es la
propia entidad. -/
theorem entidad_publica_exige_que_el_adquirente_sea_ella (a : Aeronave)
    (h : a.adquirenteEsLaCompaniaOEntidadPublica = false) : entregaDeAeronaveExenta a = false := by
  simp [entregaDeAeronaveExenta, h]

/-- [LIVA 22.Dos] [LIVA 22.Cinco] Medio al que se incorporan los objetos. -/
inductive MedioDeTransporte where
  /-- Buque ([LIVA 22.Uno]). -/
  | buque
  /-- Aeronave ([LIVA 22.Cuatro]). -/
  | aeronave
  deriving Repr, DecidableEq

/-- [LIVA 22.Dos] [LIVA 22.Cinco] Datos de la entrega, arrendamiento, reparación o mantenimiento de
objetos que se incorporan o se encuentran a bordo. -/
structure ObjetosABordo where
  /-- Medio al que se incorporan o en el que se encuentran (buque en el apartado dos, aeronave en el
  cinco). -/
  medio : MedioDeTransporte := .buque
  /-- El destinatario directo es el titular de la explotación del buque o, en su caso, su propietario
  ([LIVA 22.Dos.1]) o el titular de la explotación de la aeronave ([LIVA 22.Cinco.1]). -/
  destinatarioEsTitularDeLaExplotacionOPropietario : Bool := false
  /-- Los objetos se utilizan o se destinan a ser utilizados exclusivamente en la explotación de los
  buques ([LIVA 22.Dos.2]) o en la explotación de las aeronaves y a bordo de las mismas ([LIVA 22.Cinco.2]). -/
  usoExclusivoEnLaExplotacion : Bool := false
  /-- Las operaciones se efectúan después de la matriculación definitiva en el Registro Marítimo
  ([LIVA 22.Dos.3]) o de la matriculación en el Registro de Matrícula ([LIVA 22.Cinco.3]). -/
  despuesDeLaMatriculacion : Bool := false
  /-- La operación se realiza durante los períodos en que el beneficio fiscal resulta de aplicación
  ([LIVA 22.Dos]). -/
  dentroDelPeriodoDeAplicacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Dos] [LIVA 22.Cinco] Los objetos incorporados o que se encuentran a bordo están exentos si
el destinatario es el titular de la explotación o propietario, se usan exclusivamente en la explotación,
la operación es posterior a la matriculación y, en los buques, dentro del período de aplicación. -/
def ObjetosABordo.exentaB (o : ObjetosABordo) : Bool :=
  o.destinatarioEsTitularDeLaExplotacionOPropietario && o.usoExclusivoEnLaExplotacion &&
    o.despuesDeLaMatriculacion &&
    (match o.medio with
      | .buque => o.dentroDelPeriodoDeAplicacion
      | .aeronave => true)

/-- [LIVA 22.Dos] [LIVA 22.Cinco] Predicado de exención de los objetos a bordo. -/
def ObjetosABordo.Exenta (o : ObjetosABordo) : Prop := o.exentaB = true

instance (o : ObjetosABordo) : Decidable o.Exenta :=
  inferInstanceAs (Decidable (o.exentaB = true))

/-- [LIVA 22.Dos] Los equipos de pesca de un buque entregados a su armador tras la matriculación, en el
período de aplicación, están exentos. -/
example : (ObjetosABordo.Exenta {
    medio := .buque,
    destinatarioEsTitularDeLaExplotacionOPropietario := true,
    usoExclusivoEnLaExplotacion := true,
    despuesDeLaMatriculacion := true,
    dentroDelPeriodoDeAplicacion := true }) := by decide

/-- [LIVA 22.Dos.3] Sin matriculación definitiva no hay exención de los objetos del buque. -/
example : ¬ (ObjetosABordo.Exenta {
    medio := .buque,
    destinatarioEsTitularDeLaExplotacionOPropietario := true,
    usoExclusivoEnLaExplotacion := true,
    despuesDeLaMatriculacion := false,
    dentroDelPeriodoDeAplicacion := true }) := by decide

/-- [LIVA 22.Cinco] La aeronave no exige el requisito del período de aplicación que el apartado dos
impone a los buques. -/
theorem objetos_de_aeronave_sin_periodo_de_aplicacion (o : ObjetosABordo)
    (hm : o.medio = .aeronave) (hd : o.destinatarioEsTitularDeLaExplotacionOPropietario = true)
    (hu : o.usoExclusivoEnLaExplotacion = true) (hm2 : o.despuesDeLaMatriculacion = true) : o.Exenta := by
  simp [ObjetosABordo.Exenta, ObjetosABordo.exentaB, hm, hd, hu, hm2]

/-- [LIVA 22.Tres] [LIVA 22.Sexto] Datos de la entrega de productos de avituallamiento. -/
structure Avituallamiento where
  /-- Medio al que se destina el avituallamiento. -/
  medio : MedioDeTransporte := .buque
  /-- Clase del buque cuando el medio es un buque. -/
  claseBuque : ClaseBuque := .altaMarComercialIndustrialOPesca
  /-- El buque de guerra realiza navegación marítima internacional ([LIVA 22.Tres.2]). -/
  buqueDeGuerraEnNavegacionInternacional : Bool := false
  /-- Se trata de provisiones de a bordo de un buque afecto a la pesca costera ([LIVA 22.Tres.1]). -/
  provisionesDeABordoDeBuqueDePescaCostera : Bool := false
  /-- El avituallamiento se adquiere por el titular de la explotación del buque ([LIVA 22.Tres]) o por
  las compañías o entidades públicas titulares de la explotación de las aeronaves ([LIVA 22.Sexto]). -/
  adquiridoPorElTitularDeLaExplotacion : Bool := false
  /-- La entrega se realiza durante los períodos en que el beneficio fiscal resulta de aplicación. -/
  dentroDelPeriodoDeAplicacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Tres] [LIVA 22.Sexto] El avituallamiento está exento si lo adquiere el titular de la
explotación dentro del período de aplicación y se destina a los buques de los números 1.º y 2.º —sin
provisiones de a bordo en los de pesca costera—, a los buques de guerra en navegación internacional o a
las aeronaves del apartado cuatro. -/
def Avituallamiento.exentaB (a : Avituallamiento) : Bool :=
  a.adquiridoPorElTitularDeLaExplotacion && a.dentroDelPeriodoDeAplicacion &&
    (match a.medio with
      | .buque =>
        (match a.claseBuque with
          | .altaMarComercialIndustrialOPesca => true
          | .salvamentoAsistenciaMaritimaOPescaCostera =>
            !a.provisionesDeABordoDeBuqueDePescaCostera
          | .guerra => a.buqueDeGuerraEnNavegacionInternacional
          | .deportivoRecreoOUsoPrivado => false
          | .otro => false)
      | .aeronave => true)

/-- [LIVA 22.Tres] [LIVA 22.Sexto] Predicado de exención del avituallamiento. -/
def Avituallamiento.Exenta (a : Avituallamiento) : Prop := a.exentaB = true

instance (a : Avituallamiento) : Decidable a.Exenta :=
  inferInstanceAs (Decidable (a.exentaB = true))

/-- [LIVA 22.Tres.1] El avituallamiento de un buque de pesca costera está exento. -/
example : (Avituallamiento.Exenta {
    medio := .buque,
    claseBuque := .salvamentoAsistenciaMaritimaOPescaCostera,
    adquiridoPorElTitularDeLaExplotacion := true,
    dentroDelPeriodoDeAplicacion := true }) := by decide

/-- [LIVA 22.Tres.1] Pero no se extiende a las provisiones de a bordo de ese buque de pesca costera. -/
example : ¬ (Avituallamiento.Exenta {
    medio := .buque,
    claseBuque := .salvamentoAsistenciaMaritimaOPescaCostera,
    provisionesDeABordoDeBuqueDePescaCostera := true,
    adquiridoPorElTitularDeLaExplotacion := true,
    dentroDelPeriodoDeAplicacion := true }) := by decide

/-- [LIVA 22.Tres.2] El avituallamiento de un buque de guerra exige que realice navegación marítima
internacional. -/
example : ¬ (Avituallamiento.Exenta {
    medio := .buque,
    claseBuque := .guerra,
    buqueDeGuerraEnNavegacionInternacional := false,
    adquiridoPorElTitularDeLaExplotacion := true,
    dentroDelPeriodoDeAplicacion := true }) := by decide

/-- [LIVA 22.Tres.1] La excepción de las provisiones de a bordo es propia del buque de pesca costera:
el mismo avituallamiento destinado a un buque de alta mar está exento. -/
theorem provisiones_de_abordo_irrelevantes_en_alta_mar (a : Avituallamiento)
    (h : a.claseBuque = .altaMarComercialIndustrialOPesca) (hm : a.medio = .buque)
    (hadq : a.adquiridoPorElTitularDeLaExplotacion = true)
    (hper : a.dentroDelPeriodoDeAplicacion = true) : a.Exenta := by
  simp [Avituallamiento.Exenta, Avituallamiento.exentaB, hm, h, hadq, hper]

/-- [LIVA 22.Siete] Datos de los servicios realizados para atender las necesidades directas de buques y
aeronaves o de su cargamento. -/
structure ServiciosNecesidadesDirectas where
  /-- El servicio atiende necesidades directas de los buques o aeronaves de los apartados uno y
  cuatro. -/
  paraBuqueOAeronaveDeLosApartadosUnoOCuatro : Bool := false
  /-- El servicio atiende necesidades del cargamento de esos buques y aeronaves. -/
  paraElCargamento : Bool := false
  /-- El destinatario es el titular de la explotación del buque o la compañía o entidad pública que
  utiliza la aeronave. -/
  destinatarioEsTitularOCompaniaOEntidadPublica : Bool := false
  /-- El servicio es distinto de los relacionados en los apartados anteriores del artículo ([LIVA
  22.Siete]). -/
  distintoDeLosApartadosAnteriores : Bool := true
  /-- El servicio es de carga, estiba, descarga, desestiba o transbordo prestado por profesionales
  estibadores en nombre propio ([LIVA 22.Siete], párrafo final). -/
  esServicioDeEstibaDeProfesionalEstibadorEnNombrePropio : Bool := false
  /-- Ese servicio de estiba se presta a favor de empresas estibadoras y estas lo utilizan en los
  servicios que, a su vez, prestan a los titulares de la explotación. -/
  laEmpresaEstibadoraLoSirveAlTitular : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Siete] El servicio está exento si atiende necesidades directas del buque o aeronave o de su
cargamento y su destinatario es el titular de la explotación, o si es un servicio de estiba prestado por
profesionales estibadores en nombre propio a una empresa estibadora que lo sirve al titular. -/
def ServiciosNecesidadesDirectas.exentaB (s : ServiciosNecesidadesDirectas) : Bool :=
  s.distintoDeLosApartadosAnteriores &&
    (s.paraBuqueOAeronaveDeLosApartadosUnoOCuatro || s.paraElCargamento) &&
    (s.destinatarioEsTitularOCompaniaOEntidadPublica ||
      (s.esServicioDeEstibaDeProfesionalEstibadorEnNombrePropio && s.laEmpresaEstibadoraLoSirveAlTitular))

/-- [LIVA 22.Siete] Predicado de exención del servicio de necesidades directas. -/
def ServiciosNecesidadesDirectas.Exenta (s : ServiciosNecesidadesDirectas) : Prop :=
  s.exentaB = true

instance (s : ServiciosNecesidadesDirectas) : Decidable s.Exenta :=
  inferInstanceAs (Decidable (s.exentaB = true))

/-- [LIVA 22.Siete] El practicaje de un buque de la naviera está exento. -/
example : (ServiciosNecesidadesDirectas.Exenta {
    paraBuqueOAeronaveDeLosApartadosUnoOCuatro := true,
    destinatarioEsTitularOCompaniaOEntidadPublica := true }) := by decide

/-- [LIVA 22.Siete] La estiba prestada por el estibador en nombre propio a la empresa estibadora está
exenta aunque el destinatario no sea el titular. -/
example : (ServiciosNecesidadesDirectas.Exenta {
    paraElCargamento := true,
    esServicioDeEstibaDeProfesionalEstibadorEnNombrePropio := true,
    laEmpresaEstibadoraLoSirveAlTitular := true }) := by decide

/-- [LIVA 22.Siete] El servicio ya cubierto por un apartado anterior del artículo no se ampara en el
siete, que solo alcanza a las prestaciones distintas de aquéllas. -/
theorem servicio_de_apartado_anterior_no_se_ampara (s : ServiciosNecesidadesDirectas)
    (h : s.distintoDeLosApartadosAnteriores = false) : ¬ s.Exenta := by
  simp [ServiciosNecesidadesDirectas.Exenta, ServiciosNecesidadesDirectas.exentaB, h]

/-- [LIVA 22.Siete] Sin relación con el buque, la aeronave o su cargamento no hay exención. -/
theorem servicio_ajeno_al_buque_no_exento (s : ServiciosNecesidadesDirectas)
    (h : s.paraBuqueOAeronaveDeLosApartadosUnoOCuatro = false) (h2 : s.paraElCargamento = false) :
    ¬ s.Exenta := by
  simp [ServiciosNecesidadesDirectas.Exenta, ServiciosNecesidadesDirectas.exentaB, h, h2]

/-- [LIVA 22.Ocho] Datos de la entrega o prestación en el marco de las relaciones diplomáticas y
consulares. -/
structure RelacionesDiplomaticas where
  /-- Se realiza en el marco de las relaciones diplomáticas o consulares. -/
  enElMarcoDeRelacionesDiplomaticasOConsulares : Bool := false
  /-- Se cumplen los requisitos que se determinen reglamentariamente. -/
  cumpleLosRequisitosReglamentarios : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Ocho] La entrega o prestación está exenta en los casos y con los requisitos que se
determinen reglamentariamente. -/
def RelacionesDiplomaticas.exentaB (d : RelacionesDiplomaticas) : Bool :=
  d.enElMarcoDeRelacionesDiplomaticasOConsulares && d.cumpleLosRequisitosReglamentarios

/-- [LIVA 22.Ocho] La entrega a una embajada acreditada está exenta si cumple los requisitos
reglamentarios. -/
example : RelacionesDiplomaticas.exentaB {
    enElMarcoDeRelacionesDiplomaticasOConsulares := true,
    cumpleLosRequisitosReglamentarios := true } = true := by decide

/-- [LIVA 22.Ocho] Fuera del marco diplomático o consular la entrega no está exenta. -/
theorem fuera_del_marco_diplomatico_no_exenta (d : RelacionesDiplomaticas)
    (h : d.enElMarcoDeRelacionesDiplomaticasOConsulares = false) : d.exentaB = false := by
  simp [RelacionesDiplomaticas.exentaB, h]

/-- [LIVA 22.Nueve] Beneficiarios de las entregas y prestaciones destinadas a organismos
internacionales. -/
inductive BeneficiarioOrganismoInternacional where
  /-- Organismos internacionales reconocidos por España o su personal con estatuto diplomático. -/
  | organismoInternacionalReconocidoPorEspana
  /-- Personal de esos organismos con estatuto diplomático. -/
  | personalDeOrganismoConEstatutoDiplomatico
  /-- La Comunidad Europea, la Comunidad Europea de la Energía Atómica, el Banco Central Europeo o el
  Banco Europeo de Inversiones y los organismos del Protocolo de 8 de abril de 1965. -/
  | comunidadEuropeaOEuratomOBCEOBEI
  /-- La Comisión o un órgano u organismo de la Unión en respuesta a la pandemia de COVID-19. -/
  | comisionUOrganoDeLaUnionPorCovid
  /-- Cualquier otro destinatario. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 22.Nueve] Datos de la entrega a organismos internacionales. -/
structure EntregaAOrganismoInternacional where
  /-- Beneficiario de la entrega. -/
  beneficiario : BeneficiarioOrganismoInternacional := .otro
  /-- La entrega se hace dentro de los límites y condiciones de los convenios internacionales o de los
  acuerdos de sede aplicables. -/
  dentroDeLosLimitesDelConvenioOAcuerdoDeSede : Bool := false
  /-- La exención no provoca distorsiones en la competencia (requisito del párrafo segundo). -/
  noProvocaDistorsionesALaCompetencia : Bool := true
  /-- Los bienes o servicios adquiridos se utilizan para entregas ulteriores a título oneroso por la
  Comisión o el órgano u organismo. -/
  seUtilizaParaEntregasUlterioresATituloOneroso : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Nueve] La entrega está exenta si el beneficiario es de los del apartado y se respetan los
límites del convenio o acuerdo de sede; para las Comunidades y el BCE se exige además que no haya
distorsión de la competencia y para la Comisión en respuesta a la COVID-19, que los bienes no se
reutilicen en entregas ulteriores a título oneroso. -/
def EntregaAOrganismoInternacional.exentaB (e : EntregaAOrganismoInternacional) : Bool :=
  e.dentroDeLosLimitesDelConvenioOAcuerdoDeSede &&
    (match e.beneficiario with
      | .organismoInternacionalReconocidoPorEspana => true
      | .personalDeOrganismoConEstatutoDiplomatico => true
      | .comunidadEuropeaOEuratomOBCEOBEI => e.noProvocaDistorsionesALaCompetencia
      | .comisionUOrganoDeLaUnionPorCovid => !e.seUtilizaParaEntregasUlterioresATituloOneroso
      | .otro => false)

/-- [LIVA 22.Nueve] Predicado de exención de la entrega a organismo internacional. -/
def EntregaAOrganismoInternacional.Exenta (e : EntregaAOrganismoInternacional) : Prop :=
  e.exentaB = true

instance (e : EntregaAOrganismoInternacional) : Decidable e.Exenta :=
  inferInstanceAs (Decidable (e.exentaB = true))

/-- [LIVA 22.Nueve] La entrega a la Comisión para hacer frente a la COVID-19 está exenta. -/
example : (EntregaAOrganismoInternacional.Exenta {
    beneficiario := .comisionUOrganoDeLaUnionPorCovid,
    dentroDeLosLimitesDelConvenioOAcuerdoDeSede := true }) := by decide

/-- [LIVA 22.Nueve] Si los bienes adquiridos por la Comisión se revenden después a título oneroso, la
entrega no está exenta. -/
example : ¬ (EntregaAOrganismoInternacional.Exenta {
    beneficiario := .comisionUOrganoDeLaUnionPorCovid,
    dentroDeLosLimitesDelConvenioOAcuerdoDeSede := true,
    seUtilizaParaEntregasUlterioresATituloOneroso := true }) := by decide

/-- [LIVA 22.Nueve] La entrega al Banco Central Europeo exige además que no se distorsione la
competencia. -/
example : ¬ (EntregaAOrganismoInternacional.Exenta {
    beneficiario := .comunidadEuropeaOEuratomOBCEOBEI,
    dentroDeLosLimitesDelConvenioOAcuerdoDeSede := true,
    noProvocaDistorsionesALaCompetencia := false }) := by decide

/-- [LIVA 22.Nueve] La revenda a título oneroso solo excluye la exención en el supuesto de la Comisión
en respuesta a la COVID-19; para un organismo internacional clásico la reventa no la excluye. -/
theorem la_reventa_solo_excluye_en_el_supuesto_covid (e : EntregaAOrganismoInternacional)
    (hb : e.beneficiario = .organismoInternacionalReconocidoPorEspana)
    (hl : e.dentroDeLosLimitesDelConvenioOAcuerdoDeSede = true) : e.Exenta := by
  simp [EntregaAOrganismoInternacional.Exenta, EntregaAOrganismoInternacional.exentaB, hb, hl]

/-- [LIVA 22.Diez] [LIVA 22.Once] Destino de las entregas a fuerzas armadas. -/
inductive DestinoFuerzasArmadas where
  /-- Apartado diez: entregas efectuadas en el territorio de aplicación del impuesto. -/
  | enElTerritorioDeAplicacion
  /-- Apartado once: entregas con destino a otro Estado miembro. -/
  | conDestinoAOtroEstadoMiembro
  deriving Repr, DecidableEq

/-- [LIVA 22.Diez] [LIVA 22.Once] Datos de la entrega a fuerzas armadas. -/
structure EntregaAFuerzasArmadas where
  /-- Destino de la entrega. -/
  destino : DestinoFuerzasArmadas := .enElTerritorioDeAplicacion
  /-- Las fuerzas son de un Estado parte del Tratado del Atlántico Norte (letra a de ambos
  apartados). -/
  esFuerzaDeEstadoParteDelTratadoDelAtlanticoNorte : Bool := false
  /-- Las fuerzas son fuerzas armadas de un Estado miembro distinto de España (letra b). -/
  esFuerzaArmadaDeOtroEstadoMiembro : Bool := false
  /-- Las fuerzas están afectadas a un esfuerzo de defensa para una actividad de la Unión en el ámbito
  de la política común de seguridad y defensa (letra b). -/
  afectadaAEsfuerzoDeDefensaDeLaUnion : Bool := false
  /-- El Estado miembro de la fuerza coincide con el Estado miembro de destino (apartado once). -/
  estadoMiembroDeLaFuerzaEsElDeDestino : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Diez] [LIVA 22.Once] La entrega está exenta si se hace a las fuerzas del Tratado del
Atlántico Norte (letra a) o a fuerzas armadas de otro Estado miembro afectadas a un esfuerzo de defensa
de la Unión (letra b); con destino a otro Estado miembro, la fuerza ha de ser de un Estado distinto del
de destino. -/
def EntregaAFuerzasArmadas.exentaB (f : EntregaAFuerzasArmadas) : Bool :=
  (match f.destino with
    | .enElTerritorioDeAplicacion =>
      f.esFuerzaDeEstadoParteDelTratadoDelAtlanticoNorte ||
        (f.esFuerzaArmadaDeOtroEstadoMiembro && f.afectadaAEsfuerzoDeDefensaDeLaUnion)
    | .conDestinoAOtroEstadoMiembro =>
      !f.estadoMiembroDeLaFuerzaEsElDeDestino &&
        (f.esFuerzaDeEstadoParteDelTratadoDelAtlanticoNorte ||
          (f.esFuerzaArmadaDeOtroEstadoMiembro && f.afectadaAEsfuerzoDeDefensaDeLaUnion)))

/-- [LIVA 22.Diez] [LIVA 22.Once] Predicado de exención de la entrega a fuerzas armadas. -/
def EntregaAFuerzasArmadas.Exenta (f : EntregaAFuerzasArmadas) : Prop := f.exentaB = true

instance (f : EntregaAFuerzasArmadas) : Decidable f.Exenta :=
  inferInstanceAs (Decidable (f.exentaB = true))

/-- [LIVA 22.Diez.a] La entrega a las fuerzas de otro Estado parte del Tratado del Atlántico Norte
está exenta. -/
example : (EntregaAFuerzasArmadas.Exenta {
    esFuerzaDeEstadoParteDelTratadoDelAtlanticoNorte := true }) := by decide

/-- [LIVA 22.Diez.b] Las fuerzas armadas de otro Estado miembro solo se amparan si están afectadas a
un esfuerzo de defensa de la Unión. -/
example : ¬ (EntregaAFuerzasArmadas.Exenta {
    esFuerzaArmadaDeOtroEstadoMiembro := true,
    afectadaAEsfuerzoDeDefensaDeLaUnion := false }) := by decide

/-- [LIVA 22.Once] Con destino a otro Estado miembro, la fuerza no puede ser del propio Estado miembro
de destino. -/
example : ¬ (EntregaAFuerzasArmadas.Exenta {
    destino := .conDestinoAOtroEstadoMiembro,
    esFuerzaDeEstadoParteDelTratadoDelAtlanticoNorte := true,
    estadoMiembroDeLaFuerzaEsElDeDestino := true }) := by decide

/-- [LIVA 22.Diez.b] El esfuerzo de defensa de la Unión es requisito de la letra b) y no de la letra a):
las fuerzas del Tratado del Atlántico Norte no lo necesitan. -/
theorem fuerzas_del_tratado_sin_esfuerzo_de_defensa (f : EntregaAFuerzasArmadas)
    (ha : f.esFuerzaDeEstadoParteDelTratadoDelAtlanticoNorte = true)
    (hd : f.destino = .enElTerritorioDeAplicacion) : f.Exenta := by
  simp [EntregaAFuerzasArmadas.Exenta, EntregaAFuerzasArmadas.exentaB, ha, hd]

/-- [LIVA 22.Doce] La entrega de oro al Banco de España está exenta. -/
def entregaDeOroAlBancoDeEspanaExenta (esOro : Bool) (adquirenteEsBancoDeEspana : Bool) : Bool :=
  esOro && adquirenteEsBancoDeEspana

example : entregaDeOroAlBancoDeEspanaExenta true true = true := by decide
example : entregaDeOroAlBancoDeEspanaExenta true false = false := by decide

/-- [LIVA 22.Doce] El oro entregado a un particular no está exento: la exención se refiere al Banco de
España. -/
theorem oro_solo_al_banco_de_espana (o : Bool) :
    entregaDeOroAlBancoDeEspanaExenta o false = false := by
  simp [entregaDeOroAlBancoDeEspanaExenta]

/-- [LIVA 22.Trece] Datos del transporte de viajeros y sus equipajes. -/
structure TransporteDeViajeros where
  /-- El transporte se realiza por vía marítima o aérea. -/
  porViaMaritimaOAerea : Bool := false
  /-- Procede de o se dirige a un puerto o aeropuerto situado fuera del ámbito espacial. -/
  origenODestinoFueraDelAmbito : Bool := false
  /-- El transporte aéreo está amparado por un único título que incluye vuelos de conexión. -/
  unicoTituloConVuelosDeConexion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 22.Trece] El transporte de viajeros y equipajes por vía marítima o aérea desde o hacia un
puerto o aeropuerto fuera del ámbito espacial está exento, y se entienden incluidos los transportes
aéreos amparados por un único título con vuelos de conexión. -/
def TransporteDeViajeros.exentaB (t : TransporteDeViajeros) : Bool :=
  t.origenODestinoFueraDelAmbito && (t.porViaMaritimaOAerea || t.unicoTituloConVuelosDeConexion)

/-- [LIVA 22.Trece] Predicado de exención del transporte de viajeros. -/
def TransporteDeViajeros.Exenta (t : TransporteDeViajeros) : Prop := t.exentaB = true

instance (t : TransporteDeViajeros) : Decidable t.Exenta :=
  inferInstanceAs (Decidable (t.exentaB = true))

/-- [LIVA 22.Trece] El vuelo Madrid–Buenos Aires está exento. -/
example : (TransporteDeViajeros.Exenta {
    porViaMaritimaOAerea := true,
    origenODestinoFueraDelAmbito := true }) := by decide

/-- [LIVA 22.Trece] El transporte terrestre a Portugal no se ampara en este apartado. -/
example : ¬ (TransporteDeViajeros.Exenta {
    porViaMaritimaOAerea := false,
    origenODestinoFueraDelAmbito := true }) := by decide

/-- [LIVA 22.Trece] Los vuelos de conexión amparados por un único título se entienden incluidos aunque
el trayecto aislado no salga del ámbito espacial. -/
theorem vuelos_de_conexion_incluidos (t : TransporteDeViajeros)
    (h : t.unicoTituloConVuelosDeConexion = true)
    (ho : t.origenODestinoFueraDelAmbito = true) : t.Exenta := by
  simp [TransporteDeViajeros.Exenta, TransporteDeViajeros.exentaB, h, ho]

/-- [LIVA 22.Catorce] El transporte intracomunitario de bienes con destino a las islas Azores o Madeira
o procedente de ellas está exento. -/
def transporteIntracomunitarioAzoresOMadeiraExento (esIntracomunitarioDeBienes : Bool)
    (destinoOProcedenciaAzoresOMadeira : Bool) : Bool :=
  esIntracomunitarioDeBienes && destinoOProcedenciaAzoresOMadeira

example : transporteIntracomunitarioAzoresOMadeiraExento true true = true := by decide
example : transporteIntracomunitarioAzoresOMadeiraExento true false = false := by decide

/-- [LIVA 22.Catorce] El transporte intracomunitario no dirigido a las Azores o Madeira ni procedente de
ellas no está exento por este apartado. -/
theorem azores_y_madeira_son_el_presupuesto (b : Bool) :
    transporteIntracomunitarioAzoresOMadeiraExento b false = false := by
  simp [transporteIntracomunitarioAzoresOMadeiraExento]

/-- [LIVA 22] Apartados del artículo, del uno al quince (el dieciséis es la regla de no acumulación). -/
inductive ApartadoArt22 where
  | uno | dos | tres | cuatro | cinco | seis | siete | ocho | nueve | diez | once
  | doce | trece | catorce | quince
  deriving Repr, DecidableEq

/-- [LIVA 22] Los apartados del artículo 22 con exenciones propias son quince. -/
def apartadosDelArt22 : List ApartadoArt22 :=
  [.uno, .dos, .tres, .cuatro, .cinco, .seis, .siete, .ocho, .nueve, .diez, .once, .doce, .trece,
   .catorce, .quince]

theorem los_apartados_son_quince (a : ApartadoArt22) : a ∈ apartadosDelArt22 := by
  cases a <;> decide

theorem la_lista_tiene_quince : apartadosDelArt22.length = 15 := by decide

/-- [LIVA 22.Dieciseis] Las operaciones exentas por los apartados anteriores no comprenden las que gocen
de exención en virtud de los artículos 20, 20 bis, 21 y 25: la exención del art. 22 es residual. -/
def cubiertaPorElArt22 (exentaPorEl20O20bis : Bool) (exentaPorEl21OEl25 : Bool) : Bool :=
  !(exentaPorEl20O20bis || exentaPorEl21OEl25)

/-- [LIVA 22.Dieciseis] Una entrega ya exenta por el art. 21 no se ampara además en el art. 22. -/
theorem el_articulo_22_cede_ante_el_21 (e : Bool) : cubiertaPorElArt22 e true = false := by
  simp [cubiertaPorElArt22]

/-- [LIVA 22.Dieciseis] Una operación exenta por el art. 20 tampoco se ampara en el art. 22. -/
theorem el_articulo_22_cede_ante_el_20 : cubiertaPorElArt22 true false = false := by
  simp [cubiertaPorElArt22]

/-- [LIVA 22.Dieciseis] Sin otra exención concurrente, el art. 22 se aplica. -/
theorem el_articulo_22_se_aplica_sin_otra_exencion : cubiertaPorElArt22 false false = true := by
  decide

/-! ## Depósito temporal, plataformas y regímenes aduaneros (arts. 23 y 24) -/

/-- [LIVA 23.Uno] Situaciones de los bienes a que se refiere el artículo. -/
inductive SituacionArt23 where
  /-- Situación de depósito temporal ([LIVA 23.Uno.1]). -/
  | depositoTemporal
  /-- Bienes conducidos al mar territorial para incorporarlos a plataformas de perforación o de
  explotación ([LIVA 23.Uno.2]). -/
  | incorporacionAPlataformas
  deriving Repr, DecidableEq

/-- [LIVA 23.Uno] Datos de una entrega o prestación relacionada con las situaciones del artículo. -/
structure OperacionArt23 where
  /-- Situación en que se encuentran los bienes; `none` si no están en ninguna. -/
  situacion : Option SituacionArt23 := none
  /-- Es una entrega de bienes. -/
  esEntregaDeBienes : Bool := false
  /-- Es una prestación de servicios. -/
  esPrestacionDeServicios : Bool := false
  /-- El servicio está relacionado directamente con las entregas de bienes en la situación ([LIVA 23.Uno.1], [LIVA 23.Uno.3]). -/
  servicioRelacionadoConLaEntrega : Bool := false
  /-- El servicio se realiza mientras los bienes se mantienen en la situación ([LIVA 23.Uno.1], [LIVA 23.Uno.4]). -/
  servicioMientrasLosBienesEstanEnLaSituacion : Bool := false
  /-- El servicio está relacionado directamente con las importaciones de bienes destinados a la
  situación del número 2.º ([LIVA 23.Uno.3]). -/
  servicioRelacionadoConImportaciones: Bool := false
  /-- La entrega es de bienes destinados al avituallamiento de las plataformas ([LIVA 23.Uno.2],
  párrafo segundo). -/
  avituallamientoDePlataformas : Bool := false
  /-- El servicio goza de exención por los arts. 20, 21 o 22 ([LIVA 23.Cuatro]). -/
  exentaPorEl20El21OEl22 : Bool := false
  /-- Los bienes se utilizan o se destinan a su consumo final en la situación ([LIVA 23.Tres]). -/
  utilizadaODestinadaAConsumoFinal : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 23.Uno] [LIVA 23.Tres] [LIVA 23.Cuatro] La operación está exenta si los bienes están en
alguna de las situaciones del apartado uno, no se consumen en ella y, tratándose de servicios, están
relacionados con las entregas o importaciones del precepto o se realizan mientras los bienes permanecen
en la situación, sin gozar además de la exención de los arts. 20, 21 o 22. -/
def OperacionArt23.exentaB (o : OperacionArt23) : Bool :=
  !o.utilizadaODestinadaAConsumoFinal &&
    (match o.situacion with
      | none => false
      | some .depositoTemporal =>
        o.esEntregaDeBienes ||
          (o.esPrestacionDeServicios && !o.exentaPorEl20El21OEl22 &&
            (o.servicioRelacionadoConLaEntrega || o.servicioMientrasLosBienesEstanEnLaSituacion))
      | some .incorporacionAPlataformas =>
        (o.esEntregaDeBienes || o.avituallamientoDePlataformas) ||
          (o.esPrestacionDeServicios && !o.exentaPorEl20El21OEl22 &&
            (o.servicioRelacionadoConLaEntrega || o.servicioMientrasLosBienesEstanEnLaSituacion ||
              o.servicioRelacionadoConImportaciones)))

/-- [LIVA 23.Uno] Predicado de exención de la operación del artículo 23. -/
def OperacionArt23.Exenta (o : OperacionArt23) : Prop := o.exentaB = true

instance (o : OperacionArt23) : Decidable o.Exenta :=
  inferInstanceAs (Decidable (o.exentaB = true))

/-- [LIVA 23.Uno.1] La entrega de bienes en depósito temporal está exenta. -/
example : (OperacionArt23.Exenta {
    situacion := some .depositoTemporal,
    esEntregaDeBienes := true }) := by decide

/-- [LIVA 23.Uno.2] La entrega de bienes destinados al avituallamiento de una plataforma está exenta. -/
example : (OperacionArt23.Exenta {
    situacion := some .incorporacionAPlataformas,
    avituallamientoDePlataformas := true }) := by decide

/-- [LIVA 23.Tres] Los bienes destinados a su consumo final en la situación no están exentos. -/
example : ¬ (OperacionArt23.Exenta {
    situacion := some .depositoTemporal,
    esEntregaDeBienes := true,
    utilizadaODestinadaAConsumoFinal := true }) := by decide

/-- [LIVA 23.Tres] La condición de no consumo final alcanza a toda la exención, también a los
servicios. -/
theorem consumo_final_cierra_la_exencion (o : OperacionArt23)
    (h : o.utilizadaODestinadaAConsumoFinal = true) : ¬ o.Exenta := by
  simp [OperacionArt23.Exenta, OperacionArt23.exentaB, h]

/-- [LIVA 23.Uno] Fuera de las situaciones del artículo no hay exención, aunque se trate de una entrega
de bienes. -/
theorem sin_situacion_no_hay_exencion (o : OperacionArt23) (h : o.situacion = none) : ¬ o.Exenta := by
  simp [OperacionArt23.Exenta, OperacionArt23.exentaB, h]

/-- [LIVA 23.Cuatro] El servicio ya exento por los arts. 20, 21 o 22 no se ampara en el art. 23. -/
theorem el_articulo_23_cede_ante_el_20_el_21_y_el_22 (o : OperacionArt23)
    (hs : o.situacion = some .depositoTemporal) (hserv : o.esPrestacionDeServicios = true)
    (hent : o.esEntregaDeBienes = false) (h20 : o.exentaPorEl20El21OEl22 = true) : ¬ o.Exenta := by
  simp [OperacionArt23.Exenta, OperacionArt23.exentaB, hs, hserv, hent, h20]

/-- [LIVA 24.Uno.1] Regímenes aduaneros y fiscales a que se refiere el artículo. -/
inductive RegimenAduaneroOFiscal where
  /-- Régimen de zona franca ([LIVA 24.Uno.1.a]). -/
  | zonaFranca
  /-- Regímenes aduanero y fiscal de perfeccionamiento activo ([LIVA 24.Uno.1.b]). -/
  | perfeccionamientoActivo
  /-- Modalidad de exportación anticipada del perfeccionamiento activo, expresamente exceptuada
  ([LIVA 24.Uno.1.b]). -/
  | exportacionAnticipadaDelPerfeccionamientoActivo
  /-- Régimen de importación temporal con exención total de derechos de importación ([LIVA 24.Uno.1.c]). -/
  | importacionTemporalConExencionTotal
  /-- Régimen de tránsito externo ([LIVA 24.Uno.1.c]). -/
  | transitoExterno
  /-- Régimen de tránsito interno ([LIVA 24.Uno.1.d]). -/
  | transitoInterno
  /-- Régimen de depósito aduanero ([LIVA 24.Uno.1.e]). -/
  | depositoAduanero
  /-- Régimen de depósito distinto del aduanero ([LIVA 24.Uno.1.f]). -/
  | depositoDistintoDelAduanero
  deriving Repr, DecidableEq

/-- [LIVA 24.Uno.1.b] La vinculación al régimen da derecho a la exención salvo en la modalidad de
exportación anticipada del perfeccionamiento activo, que el precepto exceptúa. -/
def vinculacionExenta : RegimenAduaneroOFiscal → Bool
  | .exportacionAnticipadaDelPerfeccionamientoActivo => false
  | _ => true

/-- [LIVA 24.Uno] Datos de una entrega, servicio o importación vinculada a los regímenes del
artículo. -/
structure OperacionArt24 where
  /-- Régimen al que se vinculan los bienes; `none` si no están vinculados. -/
  regimen : Option RegimenAduaneroOFiscal := none
  /-- Es una entrega de bienes ([LIVA 24.Uno.1]). -/
  esEntregaDeBienes : Bool := false
  /-- Es una prestación de servicios ([LIVA 24.Uno.2], [LIVA 24.Uno.3]). -/
  esPrestacionDeServicios : Bool := false
  /-- El servicio está relacionado directamente con las entregas del número 1.º ([LIVA 24.Uno.2]). -/
  servicioRelacionadoConLaEntrega : Bool := false
  /-- El servicio está relacionado directamente con las importaciones del número 3.º ([LIVA 24.Uno.3]). -/
  servicioRelacionadoConLaImportacion : Bool := false
  /-- Los bienes permanecen vinculados al régimen ([LIVA 24.Tres]). -/
  permaneceVinculadoAlRegimen : Bool := false
  /-- Los bienes se utilizan o se destinan a su consumo final durante la vigencia del régimen ([LIVA 24.Cuatro]). -/
  utilizadaODestinadaAConsumoFinalDuranteLaVigencia : Bool := false
  /-- Los bienes se incorporan a procesos de transformación al amparo del perfeccionamiento activo
  ([LIVA 24.Cuatro]). -/
  incorporadaAProcesosDeTransformacionDelPerfeccionamientoActivo : Bool := false
  /-- El servicio goza de exención por el art. 20 ([LIVA 24.Cinco]). -/
  exentaPorElArticulo20 : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 24.Uno] [LIVA 24.Tres] [LIVA 24.Cuatro] [LIVA 24.Cinco] La operación está exenta si los
bienes están vinculados a uno de los regímenes del apartado uno, permanecen en él y no se destinan a su
consumo final durante su vigencia —salvo que se incorporen a procesos de transformación del
perfeccionamiento activo—; los servicios, además, han de estar relacionados con las entregas o
importaciones del precepto y no gozar de la exención del art. 20. -/
def OperacionArt24.exentaB (o : OperacionArt24) : Bool :=
  o.permaneceVinculadoAlRegimen &&
    (!o.utilizadaODestinadaAConsumoFinalDuranteLaVigencia ||
      o.incorporadaAProcesosDeTransformacionDelPerfeccionamientoActivo) &&
    (match o.regimen with
      | none => false
      | some r =>
        (o.esEntregaDeBienes && vinculacionExenta r) ||
          (o.esPrestacionDeServicios && !o.exentaPorElArticulo20 &&
            (o.servicioRelacionadoConLaEntrega || o.servicioRelacionadoConLaImportacion) &&
            vinculacionExenta r))

/-- [LIVA 24.Uno] Predicado de exención de la operación del artículo 24. -/
def OperacionArt24.Exenta (o : OperacionArt24) : Prop := o.exentaB = true

instance (o : OperacionArt24) : Decidable o.Exenta :=
  inferInstanceAs (Decidable (o.exentaB = true))

/-- [LIVA 24.Uno.1.a] La entrega de bienes destinados a ser vinculados a la zona franca está exenta. -/
example : (OperacionArt24.Exenta {
    regimen := some .zonaFranca,
    esEntregaDeBienes := true,
    permaneceVinculadoAlRegimen := true }) := by decide

/-- [LIVA 24.Uno.1.b] La modalidad de exportación anticipada del perfeccionamiento activo está
exceptuada. -/
example : ¬ (OperacionArt24.Exenta {
    regimen := some .exportacionAnticipadaDelPerfeccionamientoActivo,
    esEntregaDeBienes := true,
    permaneceVinculadoAlRegimen := true }) := by decide

/-- [LIVA 24.Uno.1.f] Los bienes vinculados a un depósito distinto del aduanero están exentos. -/
example : (OperacionArt24.Exenta {
    regimen := some .depositoDistintoDelAduanero,
    esEntregaDeBienes := true,
    permaneceVinculadoAlRegimen := true }) := by decide

/-- [LIVA 24.Uno.1.b] La exportación anticipada del perfeccionamiento activo es la única modalidad
exceptuada: cualquier otro régimen de los del apartado uno exime. -/
theorem solo_la_exportacion_anticipada_queda_fuera (r : RegimenAduaneroOFiscal)
    (h : r ≠ .exportacionAnticipadaDelPerfeccionamientoActivo) : vinculacionExenta r = true := by
  cases r <;> simp_all [vinculacionExenta]

/-- [LIVA 24.Cuatro] El consumo final durante la vigencia del régimen cierra la exención, salvo que los
bienes se incorporen a procesos de transformación del perfeccionamiento activo. -/
theorem consumo_final_salvo_transformacion (o : OperacionArt24)
    (h : o.utilizadaODestinadaAConsumoFinalDuranteLaVigencia = true)
    (ht : o.incorporadaAProcesosDeTransformacionDelPerfeccionamientoActivo = false) : ¬ o.Exenta := by
  simp [OperacionArt24.Exenta, OperacionArt24.exentaB, h, ht]

/-- [LIVA 24.Tres] La exención solo se aplica mientras los bienes permanecen vinculados al régimen. -/
theorem sin_permanencia_no_hay_exencion (o : OperacionArt24)
    (h : o.permaneceVinculadoAlRegimen = false) : ¬ o.Exenta := by
  simp [OperacionArt24.Exenta, OperacionArt24.exentaB, h]

/-- [LIVA 24.Cinco] El servicio exento por el art. 20 no se ampara además en el art. 24. -/
theorem el_articulo_24_cede_ante_el_20 (o : OperacionArt24) (hr : o.regimen = some .depositoAduanero)
    (hserv : o.esPrestacionDeServicios = true) (hent : o.esEntregaDeBienes = false)
    (h20 : o.exentaPorElArticulo20 = true) : ¬ o.Exenta := by
  simp [OperacionArt24.Exenta, OperacionArt24.exentaB, hr, hserv, hent, h20]

/-! ## Entregas intracomunitarias (art. 25) -/

/-- [LIVA 25.Uno] NIF-IVA de que dispone el adquirente. -/
inductive NifIvaDelAdquirente where
  /-- Número asignado por un Estado miembro distinto de España ([LIVA 25.Uno]). -/
  | deOtroEstadoMiembro
  /-- Número asignado por España, que no ampara la exención ([LIVA 25.Uno]). -/
  | deEspana
  /-- El adquirente no dispone de número de identificación. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIVA 25] Supuesto del artículo a que responde la entrega. -/
inductive SupuestoArt25 where
  /-- Apartado uno: entrega intracomunitaria ordinaria. -/
  | entregaIntracomunitaria
  /-- Apartado dos: medio de transporte nuevo a quien no es empresario o profesional. -/
  | medioDeTransporteNuevo
  /-- Apartado tres: transferencia de bienes del art. 9, número 3.º. -/
  | transferenciaDeBienes
  /-- Apartado cuatro: entrega en el marco de un acuerdo de ventas en consigna del art. 9 bis.Dos. -/
  | ventaEnConsigna
  deriving Repr, DecidableEq

/-- [LIVA 25.Uno] Datos de la entrega intracomunitaria y de sus requisitos materiales y formales. -/
structure EntregaIntracomunitaria where
  /-- Supuesto del artículo. -/
  supuesto : SupuestoArt25 := .entregaIntracomunitaria
  /-- Los bienes se expiden o transportan al territorio de otro Estado miembro por el vendedor, por el
  adquirente o por un tercero en nombre y por cuenta de cualquiera de ellos. -/
  transporteAOtroEstadoMiembro : Bool := false
  /-- El adquirente es empresario o profesional, o persona jurídica que no actúe como tal. -/
  adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal : Bool := false
  /-- NIF-IVA de que dispone el adquirente. -/
  nifIvaDelAdquirente : NifIvaDelAdquirente := .ninguno
  /-- El adquirente ha comunicado ese número al vendedor. -/
  nifComunicadoAlVendedor : Bool := false
  /-- El vendedor ha incluido la operación en la declaración recapitulativa de operaciones
  intracomunitarias del art. 164.Uno.5.º, que se presenta en el modelo 349 ([LIVA 25.Uno], párrafo
  segundo). -/
  incluidaEnLaDeclaracionRecapitulativa : Bool := false
  /-- Las adquisiciones del adquirente no están sujetas al impuesto en destino por los criterios del
  art. 14.Uno y Dos. -/
  adquisicionesDelAdquirenteNoSujetasPorElArticulo14 : Bool := false
  /-- La entrega se acoge al régimen especial de bienes usados, objetos de arte, antigüedades y objetos
  de colección. -/
  acogidaAlRegimenEspecialDeBienesUsados : Bool := false
  /-- El adquirente de un medio de transporte nuevo no tiene la condición de empresario o profesional. -/
  adquirenteSinCondicionDeEmpresario : Bool := false
  /-- La transferencia cumpliría las condiciones del apartado uno si el destinatario fuese otro
  empresario o profesional. -/
  cumpliriaElApartadoUnoConDestinatarioEmpresario : Bool := false
  /-- El acuerdo de ventas en consigna cumple las condiciones del art. 9 bis.Dos. -/
  acuerdoDeConsignaDelArt9bisDos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 25.Uno] [LIVA 25.Dos] [LIVA 25.Tres] [LIVA 25.Cuatro] La entrega está exenta si se cumple el
supuesto que le corresponde: la entrega intracomunitaria con transporte a otro Estado miembro,
adquirente empresario o persona jurídica, NIF-IVA de otro Estado miembro comunicado al vendedor e
inclusión en la declaración recapitulativa, sin las exclusiones del art. 14 y del régimen especial de
bienes usados (apartado uno); el medio de transporte nuevo a quien no es empresario (apartado dos); la
transferencia de bienes que cumpliría el apartado uno con un destinatario empresario (apartado tres); y
la venta en consigna del art. 9 bis.Dos (apartado cuatro). -/
def EntregaIntracomunitaria.exentaB (c : Criterios) (e : EntregaIntracomunitaria) : Bool :=
  e.transporteAOtroEstadoMiembro && e.incluidaEnLaDeclaracionRecapitulativa &&
    (match e.supuesto with
      | .entregaIntracomunitaria =>
        e.adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal &&
          e.nifIvaDelAdquirente == .deOtroEstadoMiembro && e.nifComunicadoAlVendedor &&
          !e.adquisicionesDelAdquirenteNoSujetasPorElArticulo14 &&
          !e.acogidaAlRegimenEspecialDeBienesUsados
      | .medioDeTransporteNuevo =>
        (e.adquirenteSinCondicionDeEmpresario ||
          e.adquisicionesDelAdquirenteNoSujetasPorElArticulo14) &&
          (!c.medioNuevoExigeNifDelAdquirente ||
            (e.nifIvaDelAdquirente == .deOtroEstadoMiembro && e.nifComunicadoAlVendedor))
      | .transferenciaDeBienes => e.cumpliriaElApartadoUnoConDestinatarioEmpresario
      | .ventaEnConsigna => e.acuerdoDeConsignaDelArt9bisDos)

/-- [LIVA 25] Predicado de exención de la entrega intracomunitaria. -/
def EntregaIntracomunitaria.Exenta (e : EntregaIntracomunitaria) (c : Criterios := {}) : Prop :=
  e.exentaB c = true

instance (e : EntregaIntracomunitaria) (c : Criterios) : Decidable (e.Exenta c) :=
  inferInstanceAs (Decidable (e.exentaB c = true))

/-- [LIVA 25.Uno] La entrega a un empresario alemán con NIF-IVA alemán comunicado, incluida en la
declaración recapitulativa, está exenta. -/
example : (EntregaIntracomunitaria.Exenta {
    transporteAOtroEstadoMiembro := true,
    adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal := true,
    nifIvaDelAdquirente := .deOtroEstadoMiembro,
    nifComunicadoAlVendedor := true,
    incluidaEnLaDeclaracionRecapitulativa := true }) := by decide

/-- [LIVA 25.Uno] El NIF-IVA español del adquirente no ampara la exención. -/
example : ¬ (EntregaIntracomunitaria.Exenta {
    transporteAOtroEstadoMiembro := true,
    adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal := true,
    nifIvaDelAdquirente := .deEspana,
    nifComunicadoAlVendedor := true,
    incluidaEnLaDeclaracionRecapitulativa := true }) := by decide

/-- [LIVA 25.Uno] Sin inclusión en la declaración recapitulativa no se aplica la exención. -/
example : ¬ (EntregaIntracomunitaria.Exenta {
    transporteAOtroEstadoMiembro := true,
    adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal := true,
    nifIvaDelAdquirente := .deOtroEstadoMiembro,
    nifComunicadoAlVendedor := true,
    incluidaEnLaDeclaracionRecapitulativa := false }) := by decide

/-- [LIVA 25.Uno] El régimen especial de bienes usados excluye la exención. -/
example : ¬ (EntregaIntracomunitaria.Exenta {
    transporteAOtroEstadoMiembro := true,
    adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal := true,
    nifIvaDelAdquirente := .deOtroEstadoMiembro,
    nifComunicadoAlVendedor := true,
    incluidaEnLaDeclaracionRecapitulativa := true,
    acogidaAlRegimenEspecialDeBienesUsados := true }) := by decide

/-- [LIVA 25.Uno] Las adquisiciones no sujetas por el art. 14 excluyen la exención de la entrega del
apartado uno. -/
theorem adquisiciones_no_sujetas_no_eximen (e : EntregaIntracomunitaria) (c : Criterios)
    (hs : e.supuesto = .entregaIntracomunitaria)
    (h : e.adquisicionesDelAdquirenteNoSujetasPorElArticulo14 = true) : ¬ e.Exenta c := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, h]

/-- [LIVA 25.Dos] En cambio, el apartado dos exime precisamente a las personas cuyas adquisiciones no
están sujetas por el art. 14: la exclusión del apartado uno no se traslada al medio de transporte
nuevo, que las menciona de forma expresa. -/
theorem medio_nuevo_para_personas_del_articulo_14_exento (e : EntregaIntracomunitaria)
    (hs : e.supuesto = .medioDeTransporteNuevo) (ht : e.transporteAOtroEstadoMiembro = true)
    (hd : e.incluidaEnLaDeclaracionRecapitulativa = true)
    (h : e.adquisicionesDelAdquirenteNoSujetasPorElArticulo14 = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, ht, hd, h]

/-- [LIVA 25.Uno] El NIF-IVA ha de ser de otro Estado miembro: el español no sirve. -/
theorem nif_espanol_no_exime (e : EntregaIntracomunitaria) (c : Criterios)
    (hs : e.supuesto = .entregaIntracomunitaria) (h : e.nifIvaDelAdquirente = .deEspana) :
    ¬ e.Exenta c := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, h]

/-- [LIVA 25.Uno] La inclusión en la declaración recapitulativa es condición de aplicación de la
exención: sin ella no se aplica. -/
theorem sin_declaracion_recapitulativa_no_se_aplica (e : EntregaIntracomunitaria) (c : Criterios)
    (h : e.incluidaEnLaDeclaracionRecapitulativa = false) : ¬ e.Exenta c := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, h]

/-- [LIVA 25.Uno] Sin transporte a otro Estado miembro no hay entrega intracomunitaria. -/
theorem sin_transporte_no_hay_entrega_intracomunitaria (e : EntregaIntracomunitaria) (c : Criterios)
    (h : e.transporteAOtroEstadoMiembro = false) : ¬ e.Exenta c := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, h]

/-- [LIVA 25.Dos] El medio de transporte nuevo entregado a un particular de otro Estado miembro está
exento sin NIF-IVA del adquirente con la lectura adoptada en `Criterios`. -/
theorem medio_nuevo_a_particular_exento (e : EntregaIntracomunitaria)
    (hs : e.supuesto = .medioDeTransporteNuevo) (ht : e.transporteAOtroEstadoMiembro = true)
    (hd : e.incluidaEnLaDeclaracionRecapitulativa = true)
    (hp : e.adquirenteSinCondicionDeEmpresario = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, ht, hd, hp]

/-- [LIVA 25.Dos] Con la lectura contraria, el mismo medio de transporte nuevo exige el NIF-IVA de otro
Estado miembro. -/
theorem medio_nuevo_con_la_otra_lectura (e : EntregaIntracomunitaria)
    (hs : e.supuesto = .medioDeTransporteNuevo) (ht : e.transporteAOtroEstadoMiembro = true)
    (hd : e.incluidaEnLaDeclaracionRecapitulativa = true)
    (hp : e.adquirenteSinCondicionDeEmpresario = true) (hn : e.nifComunicadoAlVendedor = false) :
    ¬ e.Exenta { medioNuevoExigeNifDelAdquirente := true } := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, ht, hd, hp, hn]

/-- [LIVA 25.Tres] La transferencia de bienes está exenta si cumpliría el apartado uno con un
destinatario empresario. -/
theorem transferencia_exenta (e : EntregaIntracomunitaria)
    (hs : e.supuesto = .transferenciaDeBienes) (ht : e.transporteAOtroEstadoMiembro = true)
    (hd : e.incluidaEnLaDeclaracionRecapitulativa = true)
    (hc : e.cumpliriaElApartadoUnoConDestinatarioEmpresario = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, ht, hd, hc]

/-- [LIVA 25.Cuatro] La venta en consigna del art. 9 bis.Dos está exenta con las condiciones del
acuerdo. -/
theorem venta_en_consigna_exenta (e : EntregaIntracomunitaria)
    (hs : e.supuesto = .ventaEnConsigna) (ht : e.transporteAOtroEstadoMiembro = true)
    (hd : e.incluidaEnLaDeclaracionRecapitulativa = true)
    (ha : e.acuerdoDeConsignaDelArt9bisDos = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hs, ht, hd, ha]

/-! ## Exenciones en adquisiciones intracomunitarias (art. 26) -/

/-- [LIVA 26.Uno] Clase de la entrega interior a la que se asimila la adquisición. -/
inductive ClaseEntregaInterior where
  /-- Entrega no sujeta por el art. 7 ([LIVA 26.Uno]). -/
  | noSujetaPorElArticulo7
  /-- Entrega exenta por el art. 20 ([LIVA 26.Uno]). -/
  | exentaPorElArticulo20
  /-- Entrega exenta por el art. 22 ([LIVA 26.Uno]). -/
  | exentaPorElArticulo22
  /-- Entrega exenta por el art. 23 ([LIVA 26.Uno]). -/
  | exentaPorElArticulo23
  /-- Entrega exenta por el art. 24 ([LIVA 26.Uno]). -/
  | exentaPorElArticulo24
  /-- Entrega exenta por el art. 21, que el apartado uno **no** enumera. -/
  | exentaPorElArticulo21
  /-- Entrega sujeta y no exenta. -/
  | sujetaYNoExenta
  /-- Operación no sujeta por una causa distinta del art. 7. -/
  | noSujetaPorOtraCausa
  deriving Repr, DecidableEq

/-- [LIVA 26.Uno] La entrega interior está no sujeta o exenta por los artículos que el apartado uno
enumera: 7, 20, 22, 23 y 24. -/
def ClaseEntregaInterior.exentaLaAdquisicion : ClaseEntregaInterior → Bool
  | .noSujetaPorElArticulo7 => true
  | .exentaPorElArticulo20 => true
  | .exentaPorElArticulo22 => true
  | .exentaPorElArticulo23 => true
  | .exentaPorElArticulo24 => true
  | .exentaPorElArticulo21 => false
  | .sujetaYNoExenta => false
  | .noSujetaPorOtraCausa => false

/-- [LIVA 26.Uno] Artículos cuya exención o no sujeción de la entrega interior se traslada a la
adquisición intracomunitaria. -/
def articulosDelApartadoUno : List ClaseEntregaInterior :=
  [.noSujetaPorElArticulo7, .exentaPorElArticulo20, .exentaPorElArticulo22, .exentaPorElArticulo23,
   .exentaPorElArticulo24]

/-- [LIVA 26.Uno] Las cinco clases de entrega interior que el apartado uno enumera eximen la
adquisición. -/
theorem las_cinco_clases_eximen (c : ClaseEntregaInterior) (h : c ∈ articulosDelApartadoUno) :
    c.exentaLaAdquisicion = true := by
  cases c <;> simp_all [articulosDelApartadoUno, ClaseEntregaInterior.exentaLaAdquisicion]

/-- [LIVA 26.Uno] Datos de la adquisición intracomunitaria. -/
structure AdquisicionIntracomunitaria where
  /-- Clase de la entrega interior equivalente, si la hay ([LIVA 26.Uno]). -/
  claseDeLaEntregaInterior : Option ClaseEntregaInterior := none
  /-- La importación de los bienes habría estado exenta por el Capítulo III ([LIVA 26.Dos]). -/
  importacionHabriaEstadoExentaPorElCapituloIII : Bool := false
  /-- Se atribuye al adquirente el derecho a la devolución total por los arts. 119 o 119 bis ([LIVA 26.Cuatro]). -/
  derechoALaDevolucionTotal : Bool := false
  /-- La adquisición es triangular ([LIVA 26.Tres]). -/
  esTriangular : Bool := false
  /-- El adquirente no está establecido ni identificado a efectos del impuesto en el territorio de
  aplicación ([LIVA 26.Tres.1.a]). -/
  noEstablecidoNiIdentificadoEnTAI : Bool := false
  /-- El adquirente está identificado a efectos del impuesto en otro Estado miembro ([LIVA 26.Tres.1.b]). -/
  identificadoEnOtroEstadoMiembro : Bool := false
  /-- Se efectúa para la ejecución de una entrega subsiguiente en el interior del territorio de
  aplicación ([LIVA 26.Tres.2]). -/
  paraUnaEntregaSubsiguienteEnElTAI : Bool := false
  /-- Los bienes se expiden desde un Estado miembro distinto de aquel en que está identificado el
  adquirente ([LIVA 26.Tres.3]). -/
  expedidosDesdeEstadoMiembroDistintoDelDeIdentificacion : Bool := false
  /-- El destinatario de la entrega posterior es empresario o profesional o persona jurídica no afectada
  por el art. 14 ([LIVA 26.Tres.4]). -/
  destinatarioEmpresarioOPersonaJuridicaNoAfectadaPorElArticulo14 : Bool := false
  /-- Ese destinatario tiene un NIF-IVA suministrado por la Administración española ([LIVA 26.Tres.4]). -/
  destinatarioConNifIvaEspanol : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 26.Uno] [LIVA 26.Dos] [LIVA 26.Tres] [LIVA 26.Cuatro] La adquisición intracomunitaria está
exenta si la entrega interior equivalente estaría no sujeta o exenta por los arts. 7, 20, 22, 23 o 24
(apartado uno), si su importación habría estado exenta por el Capítulo III (apartado dos), si se
atribuye al adquirente el derecho a la devolución total (apartado cuatro) o si concurren los cuatro
requisitos de la operación triangular (apartado tres). -/
def AdquisicionIntracomunitaria.exentaB (a : AdquisicionIntracomunitaria) : Bool :=
  (match a.claseDeLaEntregaInterior with
    | none => false
    | some c => c.exentaLaAdquisicion) ||
  a.importacionHabriaEstadoExentaPorElCapituloIII ||
  a.derechoALaDevolucionTotal ||
  (a.esTriangular && a.noEstablecidoNiIdentificadoEnTAI && a.identificadoEnOtroEstadoMiembro &&
    a.paraUnaEntregaSubsiguienteEnElTAI &&
    a.expedidosDesdeEstadoMiembroDistintoDelDeIdentificacion &&
    a.destinatarioEmpresarioOPersonaJuridicaNoAfectadaPorElArticulo14 &&
    a.destinatarioConNifIvaEspanol)

/-- [LIVA 26] Predicado de exención de la adquisición intracomunitaria. -/
def AdquisicionIntracomunitaria.Exenta (a : AdquisicionIntracomunitaria) : Prop := a.exentaB = true

instance (a : AdquisicionIntracomunitaria) : Decidable a.Exenta :=
  inferInstanceAs (Decidable (a.exentaB = true))

/-- [LIVA 26.Uno] La adquisición de bienes cuya entrega interior estaría exenta por el art. 20 está
exenta. -/
example : (AdquisicionIntracomunitaria.Exenta {
    claseDeLaEntregaInterior := some .exentaPorElArticulo20 }) := by decide

/-- [LIVA 26.Tres] La adquisición triangular con los cuatro requisitos está exenta. -/
example : (AdquisicionIntracomunitaria.Exenta {
    esTriangular := true,
    noEstablecidoNiIdentificadoEnTAI := true,
    identificadoEnOtroEstadoMiembro := true,
    paraUnaEntregaSubsiguienteEnElTAI := true,
    expedidosDesdeEstadoMiembroDistintoDelDeIdentificacion := true,
    destinatarioEmpresarioOPersonaJuridicaNoAfectadaPorElArticulo14 := true,
    destinatarioConNifIvaEspanol := true }) := by decide

/-- [LIVA 26.Tres.4] Sin el NIF-IVA español del destinatario la triangular no está exenta. -/
example : ¬ (AdquisicionIntracomunitaria.Exenta {
    esTriangular := true,
    noEstablecidoNiIdentificadoEnTAI := true,
    identificadoEnOtroEstadoMiembro := true,
    paraUnaEntregaSubsiguienteEnElTAI := true,
    expedidosDesdeEstadoMiembroDistintoDelDeIdentificacion := true,
    destinatarioEmpresarioOPersonaJuridicaNoAfectadaPorElArticulo14 := true,
    destinatarioConNifIvaEspanol := false }) := by decide

/-- [LIVA 26.Cuatro] El derecho a la devolución total exime la adquisición. -/
example : (AdquisicionIntracomunitaria.Exenta { derechoALaDevolucionTotal := true }) := by decide

/-- [LIVA 26.Uno] La lista del apartado uno no incluye el art. 21 ni el art. 25: la adquisición de
bienes cuya entrega interior estaría exenta por el art. 21 no está exenta por esta vía. -/
theorem la_exencion_del_21_no_exime_la_adquisicion (a : AdquisicionIntracomunitaria)
    (h : a.claseDeLaEntregaInterior = some .exentaPorElArticulo21)
    (hi : a.importacionHabriaEstadoExentaPorElCapituloIII = false)
    (hd : a.derechoALaDevolucionTotal = false) (ht : a.esTriangular = false) : ¬ a.Exenta := by
  simp [AdquisicionIntracomunitaria.Exenta, AdquisicionIntracomunitaria.exentaB, h, hi, hd, ht,
    ClaseEntregaInterior.exentaLaAdquisicion]

/-- [LIVA 26.Tres] Los cuatro requisitos de la triangular son acumulativos: falta uno y no hay
exención. -/
theorem triangular_exige_los_cuatro_requisitos (a : AdquisicionIntracomunitaria)
    (hc : a.claseDeLaEntregaInterior = none)
    (hi : a.importacionHabriaEstadoExentaPorElCapituloIII = false)
    (hd : a.derechoALaDevolucionTotal = false) (ht : a.esTriangular = true)
    (h1 : a.expedidosDesdeEstadoMiembroDistintoDelDeIdentificacion = false) : ¬ a.Exenta := by
  simp [AdquisicionIntracomunitaria.Exenta, AdquisicionIntracomunitaria.exentaB, hc, hi, hd, ht, h1]

/-! ## Importaciones cuya entrega interior está exenta (art. 27) -/

/-- [LIVA 27.1] a [LIVA 27.12] Categorías de bienes cuyas importaciones están exentas por remisión a la
exención de su entrega interior. -/
inductive CategoriaArt27 where
  /-- Número 1.º ([LIVA 27.1]): sangre, plasma, fluidos, tejidos y elementos del cuerpo humano para
  fines médicos, de investigación o de procesamiento. -/
  | sangrePlasmaTejidosYElementosDelCuerpoHumano
  /-- Número 2.º ([LIVA 27.2]): buques y objetos a que se refieren los apartados uno y dos del art.
  22. -/
  | buquesYObjetosDeLosApartadosUnoYDosDelArt22
  /-- Número 3.º ([LIVA 27.3]): aeronaves y objetos a que se refieren los apartados cuatro y cinco del
  art. 22. -/
  | aeronavesYObjetosDeLosApartadosCuatroYCincoDelArt22
  /-- Número 4.º ([LIVA 27.4]): productos de avituallamiento de los buques del apartado tres del art.
  22, consumidos o a bordo durante la permanencia en puerto. -/
  | avituallamientoDeBuques
  /-- Número 5.º ([LIVA 27.5]): productos de avituallamiento de las aeronaves del apartado seis del
  art. 22. -/
  | avituallamientoDeAeronaves
  /-- Número 6.º ([LIVA 27.6]): avituallamiento importado por las empresas titulares de la explotación
  de buques y aeronaves para destinarlo exclusivamente a ellos. -/
  | avituallamientoImportadoPorEmpresasTitulares
  /-- Número 7.º ([LIVA 27.7]): divisas, billetes de banco y monedas que sean medios legales de
  pago. -/
  | divisasBilletesYMonedas
  /-- Número 8.º ([LIVA 27.8]): títulos-valores. -/
  | titulosValores
  /-- Número 9.º ([LIVA 27.9]): **suprimido** por el art. 17.4 de la Ley 42/1994. -/
  | numeroNueveSuprimido
  /-- Número 10.º ([LIVA 27.10]): oro importado directamente por el Banco de España. -/
  | oroImportadoPorElBancoDeEspana
  /-- Número 11.º ([LIVA 27.11]): bienes destinados a las plataformas del art. 23.Uno.2.º. -/
  | bienesDestinadosAPlataformas
  /-- Número 12.º ([LIVA 27.12]): bienes cuya expedición tenga como punto de llegada otro Estado
  miembro, cuando la entrega ulterior del importador estaría exenta por el art. 25. -/
  | bienesConEntregaIntracomunitariaPosteriorExenta
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 27] La importación está exenta en los números 1.º a 8.º, 10.º y 11.º; el 9.º está suprimido y
el 12.º exige que la entrega intracomunitaria posterior esté exenta por el art. 25, con los requisitos
que se establezcan reglamentariamente. -/
def exentaLaImportacionDelArt27 (c : CategoriaArt27)
    (entregaPosteriorExentaPorElArt25 : Bool) : Bool :=
  match c with
    | .sangrePlasmaTejidosYElementosDelCuerpoHumano => true
    | .buquesYObjetosDeLosApartadosUnoYDosDelArt22 => true
    | .aeronavesYObjetosDeLosApartadosCuatroYCincoDelArt22 => true
    | .avituallamientoDeBuques => true
    | .avituallamientoDeAeronaves => true
    | .avituallamientoImportadoPorEmpresasTitulares => true
    | .divisasBilletesYMonedas => true
    | .titulosValores => true
    | .numeroNueveSuprimido => false
    | .oroImportadoPorElBancoDeEspana => true
    | .bienesDestinadosAPlataformas => true
    | .bienesConEntregaIntracomunitariaPosteriorExenta => entregaPosteriorExentaPorElArt25
    | .otro => false

/-- [LIVA 27] Predicado de exención de la importación del artículo 27. -/
def importacionDelArt27Exenta (c : CategoriaArt27) (entregaPosteriorExentaPorElArt25 : Bool) : Prop :=
  exentaLaImportacionDelArt27 c entregaPosteriorExentaPorElArt25 = true

instance (c : CategoriaArt27) (e : Bool) : Decidable (importacionDelArt27Exenta c e) :=
  inferInstanceAs (Decidable (exentaLaImportacionDelArt27 c e = true))

/-- [LIVA 27.1] La importación de plasma sanguíneo para fines médicos está exenta. -/
example : importacionDelArt27Exenta .sangrePlasmaTejidosYElementosDelCuerpoHumano false := by decide

/-- [LIVA 27.9] El número 9.º está suprimido y no exime nada. -/
example : ¬ importacionDelArt27Exenta .numeroNueveSuprimido false := by decide

/-- [LIVA 27.12] La importación de bienes con entrega intracomunitaria posterior exenta está exenta. -/
example : importacionDelArt27Exenta .bienesConEntregaIntracomunitariaPosteriorExenta true := by decide

/-- [LIVA 27.12] Si la entrega intracomunitaria posterior no está exenta, la importación tampoco. -/
example : ¬ importacionDelArt27Exenta .bienesConEntregaIntracomunitariaPosteriorExenta false := by
  decide

/-- [LIVA 27.9] El número 9.º quedó suprimido por el art. 17.4 de la Ley 42/1994: la supresión no
conserva ninguna exención residual. -/
theorem el_numero_nueve_no_exime (e : Bool) :
    exentaLaImportacionDelArt27 .numeroNueveSuprimido e = false := by
  simp [exentaLaImportacionDelArt27]

/-- [LIVA 27.12] La exención del número 12.º es condicionada: depende de que la entrega posterior esté
exenta por el art. 25. -/
theorem el_numero_doce_depende_de_la_entrega_posterior :
    exentaLaImportacionDelArt27 .bienesConEntregaIntracomunitariaPosteriorExenta false = false ∧
      exentaLaImportacionDelArt27 .bienesConEntregaIntracomunitariaPosteriorExenta true = true := by
  decide

/-- [LIVA 27.7] La exención comprende las divisas, billetes de banco y monedas que sean medios legales de
pago, con excepción de las monedas y billetes de colección y de las piezas de oro, plata y platino. -/
def divisaOBilleteExento (esMedioLegalDePago : Bool) (esDeColeccionOPiezaDeMetalPrecioso : Bool) : Bool :=
  esMedioLegalDePago && !esDeColeccionOPiezaDeMetalPrecioso

example : divisaOBilleteExento true false = true := by decide
example : divisaOBilleteExento true true = false := by decide

/-- [LIVA 27.7] Una moneda de colección no está exenta aunque sea medio legal de pago. -/
theorem la_moneda_de_coleccion_no_esta_exenta (m : Bool) :
    divisaOBilleteExento m true = false := by
  simp [divisaOBilleteExento]

/-! ## Bienes personales por traslado de residencia habitual (arts. 28 a 33) -/

/-- [LIVA 28.Dos] Categorías de bienes a efectos de las exclusiones del art. 28.Tres y del art. 32. -/
inductive CategoriaBienPersonal where
  /-- Bienes personales ([LIVA 29]). -/
  | bienesPersonales
  /-- Productos alcohólicos de los códigos NC 22.03 a 22.08 ([LIVA 28.Tres.1]). -/
  | productosAlcoholicos
  /-- Tabaco en rama o manufacturado ([LIVA 28.Tres.2]). -/
  | tabaco
  /-- Medios de transporte de carácter industrial ([LIVA 28.Tres.3]). -/
  | mediosDeTransporteDeCaracterIndustrial
  /-- Materiales de uso profesional distintos de instrumentos portátiles ([LIVA 28.Tres.4]). -/
  | materialesDeUsoProfesional
  /-- Vehículos de uso mixto utilizados para fines comerciales o profesionales ([LIVA 28.Tres.5]). -/
  | vehiculosDeUsoMixto
  deriving Repr, DecidableEq

/-- [LIVA 28] Supuestos de importación de bienes personales regulados en los arts. 28, 30 y 31. -/
inductive SupuestoBienesPersonales where
  /-- Traslado de residencia habitual ([LIVA 28]). -/
  | trasladoDeResidencia
  /-- Amueblamiento de vivienda secundaria ([LIVA 30]). -/
  | viviendaSecundaria
  /-- Matrimonio ([LIVA 31]). -/
  | matrimonio
  deriving Repr, DecidableEq

/-- [LIVA 30.Dos.1] [LIVA 31.Dos.1] Números del apartado dos del art. 28 que cada supuesto exige: los
seis en el traslado de residencia, los números 2.º, 3.º, 4.º y 6.º en la vivienda secundaria y los
números 1.º, 3.º y 6.º en el matrimonio. -/
def numerosDelArt28Exigidos : SupuestoBienesPersonales → List Nat
  | .trasladoDeResidencia => [1, 2, 3, 4, 5, 6]
  | .viviendaSecundaria => [2, 3, 4, 6]
  | .matrimonio => [1, 3, 6]

/-- [LIVA 30.Dos.1] La vivienda secundaria no exige haber residido doce meses fuera de la Comunidad
(número 1.º) ni el plazo de importación del número 5.º. -/
theorem la_vivienda_secundaria_no_exige_los_doce_meses_fuera :
    1 ∉ numerosDelArt28Exigidos .viviendaSecundaria ∧
      5 ∉ numerosDelArt28Exigidos .viviendaSecundaria := by
  decide

/-- [LIVA 31.Dos.1] El matrimonio no exige los seis meses de posesión del número 4.º ni el plazo de
importación del número 5.º. -/
theorem el_matrimonio_no_exige_seis_meses_de_posesion :
    4 ∉ numerosDelArt28Exigidos .matrimonio ∧ 5 ∉ numerosDelArt28Exigidos .matrimonio := by
  decide

/-- [LIVA 28.Dos] El traslado de residencia exige los seis requisitos del apartado dos. -/
theorem el_traslado_exige_los_seis (n : Nat) (h : n ∈ ([1, 2, 3, 4, 5, 6] : List Nat)) :
    n ∈ numerosDelArt28Exigidos .trasladoDeResidencia := by
  simpa [numerosDelArt28Exigidos] using h

/-- [LIVA 28.Uno] [LIVA 28.Dos] [LIVA 28.Tres] Datos de la importación de bienes personales por
traslado de residencia habitual. -/
structure TrasladoDeResidencia where
  /-- Los bienes pertenecen a personas físicas ([LIVA 28.Uno]). -/
  personaFisica : Bool := false
  /-- Se traslada la residencia habitual desde un territorio tercero al Reino de España ([LIVA 28.Uno]). -/
  trasladoDesdeTercerPaisAlReinoDeEspana : Bool := false
  /-- Meses de residencia habitual fuera de la Comunidad consecutivos anteriores al traslado ([LIVA 28.Dos.1]). -/
  mesesDeResidenciaFueraDeLaComunidad : Nat := 0
  /-- Los bienes se destinan en la nueva residencia a los mismos usos o finalidades ([LIVA 28.Dos.2]). -/
  mismosUsosEnLaNuevaResidencia : Bool := false
  /-- Los bienes se adquirieron o importaron en condiciones normales de tributación sin exención ni
  devolución ([LIVA 28.Dos.3]). -/
  tributacionNormalSinExencionNiDevolucion : Bool := false
  /-- Los bienes se adquirieron al amparo de las exenciones de los regímenes diplomático o consular en
  favor de miembros de organismos internacionales ([LIVA 28.Dos.3], párrafo segundo). -/
  adquiridosAlAmparoDeExencionDiplomaticaOConsular : Bool := false
  /-- Meses de posesión o de utilización en la antigua residencia antes de abandonarla ([LIVA 28.Dos.4]). -/
  mesesDePosesionODeUtilizacion : Nat := 0
  /-- El bien es uno de los vehículos, remolques, caravanas, viviendas transportables, embarcaciones de
  recreo y aviones de turismo del párrafo segundo del número 4.º ([LIVA 28.Dos.4]). -/
  esVehiculoOEmbarcacionDelParrafoSegundo : Bool := false
  /-- La legislación aduanera admite el caso excepcional en que no se exigen los plazos ([LIVA 28.Dos.4], párrafo final). -/
  plazosNoExigidosPorLaLegislacionAduanera : Bool := false
  /-- Meses transcurridos desde el traslado de residencia hasta la importación ([LIVA 28.Dos.5]). -/
  mesesDesdeElTrasladoHastaLaImportacion : Nat := 0
  /-- La importación se hace antes del traslado con compromiso de establecer la nueva residencia antes
  de seis meses ([LIVA 28.Dos.5], párrafo segundo). -/
  importacionAntesDelTrasladoConCompromisoDeSeisMeses : Bool := false
  /-- Los bienes se transmiten, ceden o arriendan en los doce meses posteriores a la importación
  ([LIVA 28.Dos.6]). -/
  transmitidoCedidoOArrendadoEnLosDoceMesesSiguientes : Bool := false
  /-- Categoría del bien a efectos de las exclusiones ([LIVA 28.Tres]). -/
  categoriaDelBien : CategoriaBienPersonal := .bienesPersonales
  /-- Tratándose de alcohol o tabaco, los bienes están dentro de las cantidades autorizadas con
  franquicia en el régimen de viajeros ([LIVA 28.Tres.2], párrafo segundo). -/
  dentroDeLasCantidadesDelArt35 : Bool := false
  /-- Tratándose de materiales de uso profesional, son instrumentos portátiles para el ejercicio de la
  profesión ([LIVA 28.Tres.4] y [LIVA 29]). -/
  sonInstrumentosPortatiles : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 28.Dos.4] Meses de posesión exigidos: seis como regla general y más de doce para los
vehículos, remolques, caravanas, viviendas transportables, embarcaciones de recreo y aviones de turismo
adquiridos al amparo de las exenciones diplomáticas o consulares del párrafo segundo del número 3.º. -/
def mesesDePosesionExigidos (v : TrasladoDeResidencia) : Nat :=
  if v.adquiridosAlAmparoDeExencionDiplomaticaOConsular && v.esVehiculoOEmbarcacionDelParrafoSegundo
  then 13 else 6

/-- [LIVA 28.Uno] [LIVA 28.Dos] [LIVA 28.Tres] La importación está exenta si los bienes son personales,
pertenecen a una persona física que traslada su residencia desde un tercer país y concurren los seis
requisitos del apartado dos —doce meses fuera, mismos usos, tributación normal o exención diplomática,
seis o más de doce meses de posesión, plazo de doce meses para importar y no transmitir en los doce
meses siguientes—, sin que el bien esté en las exclusiones del apartado tres salvo en los límites y con
las precisiones que este permite. -/
def TrasladoDeResidencia.exentaB (v : TrasladoDeResidencia) : Bool :=
  v.personaFisica && v.trasladoDesdeTercerPaisAlReinoDeEspana &&
    decide (12 ≤ v.mesesDeResidenciaFueraDeLaComunidad) && v.mismosUsosEnLaNuevaResidencia &&
    (v.tributacionNormalSinExencionNiDevolucion || v.adquiridosAlAmparoDeExencionDiplomaticaOConsular) &&
    (v.plazosNoExigidosPorLaLegislacionAduanera ||
      decide (mesesDePosesionExigidos v ≤ v.mesesDePosesionODeUtilizacion)) &&
    (decide (v.mesesDesdeElTrasladoHastaLaImportacion ≤ 12) ||
      v.importacionAntesDelTrasladoConCompromisoDeSeisMeses) &&
    !v.transmitidoCedidoOArrendadoEnLosDoceMesesSiguientes &&
    (match v.categoriaDelBien with
      | .bienesPersonales => true
      | .productosAlcoholicos => v.dentroDeLasCantidadesDelArt35
      | .tabaco => v.dentroDeLasCantidadesDelArt35
      | .mediosDeTransporteDeCaracterIndustrial => false
      | .materialesDeUsoProfesional => v.sonInstrumentosPortatiles
      | .vehiculosDeUsoMixto => false)

/-- [LIVA 28] Predicado de exención del traslado de residencia. -/
def TrasladoDeResidencia.Exenta (v : TrasladoDeResidencia) : Prop := v.exentaB = true

instance (v : TrasladoDeResidencia) : Decidable v.Exenta :=
  inferInstanceAs (Decidable (v.exentaB = true))

/-- Un traslado de residencia que cumple los seis requisitos del apartado dos. -/
def trasladoCompleto : TrasladoDeResidencia where
  personaFisica := true
  trasladoDesdeTercerPaisAlReinoDeEspana := true
  mesesDeResidenciaFueraDeLaComunidad := 14
  mismosUsosEnLaNuevaResidencia := true
  tributacionNormalSinExencionNiDevolucion := true
  mesesDePosesionODeUtilizacion := 8
  mesesDesdeElTrasladoHastaLaImportacion := 4

/-- [LIVA 28.Uno] [LIVA 28.Dos] El traslado que cumple los seis requisitos está exento. -/
example : trasladoCompleto.Exenta := by decide

/-- [LIVA 28.Dos.1] Con once meses de residencia fuera de la Comunidad no hay exención. -/
example : ¬ (TrasladoDeResidencia.Exenta {
    trasladoCompleto with mesesDeResidenciaFueraDeLaComunidad := 11 }) := by decide

/-- [LIVA 28.Dos.4] Con cinco meses de posesión no hay exención. -/
example : ¬ (TrasladoDeResidencia.Exenta { trasladoCompleto with mesesDePosesionODeUtilizacion := 5 }) :=
  by decide

/-- [LIVA 28.Dos.5] La importación hecha el mes 13 desde el traslado incumple el plazo. -/
example : ¬ (TrasladoDeResidencia.Exenta {
    trasladoCompleto with mesesDesdeElTrasladoHastaLaImportacion := 13 }) := by decide

/-- [LIVA 28.Dos.6] La transmisión en los doce meses siguientes hace perder la exención. -/
example : ¬ (TrasladoDeResidencia.Exenta {
    trasladoCompleto with transmitidoCedidoOArrendadoEnLosDoceMesesSiguientes := true }) := by decide

/-- [LIVA 28.Tres.3] Los medios de transporte de carácter industrial están excluidos. -/
example : ¬ (TrasladoDeResidencia.Exenta {
    trasladoCompleto with categoriaDelBien := .mediosDeTransporteDeCaracterIndustrial }) := by decide

/-- [LIVA 28.Dos.1] Los doce meses de residencia fuera de la Comunidad son requisito: con menos meses
no hay exención. -/
theorem los_doce_meses_fuera_son_requisito (v : TrasladoDeResidencia)
    (h : v.mesesDeResidenciaFueraDeLaComunidad < 12) : ¬ v.Exenta := by
  intro hx
  have hb : v.exentaB = true := hx
  simp [TrasladoDeResidencia.exentaB, Nat.not_le_of_lt h] at hb

/-- [LIVA 28.Dos.4] El período de posesión es de seis meses como regla general. -/
theorem seis_meses_de_posesion_como_regla (v : TrasladoDeResidencia)
    (h : v.adquiridosAlAmparoDeExencionDiplomaticaOConsular = false) :
    mesesDePosesionExigidos v = 6 := by
  simp [mesesDePosesionExigidos, h]

/-- [LIVA 28.Dos.4] El vehículo adquirido al amparo de la exención diplomática exige más de doce meses:
trece o más. -/
theorem el_vehiculo_diplomatico_exige_mas_de_doce_meses (v : TrasladoDeResidencia)
    (h : v.adquiridosAlAmparoDeExencionDiplomaticaOConsular = true)
    (hv : v.esVehiculoOEmbarcacionDelParrafoSegundo = true) : mesesDePosesionExigidos v = 13 := by
  simp [mesesDePosesionExigidos, h, hv]

/-- [LIVA 28.Dos.4] Con doce meses de posesión el vehículo adquirido con exención diplomática no alcanza
el período exigido, que ha de ser superior a doce meses. -/
theorem doce_meses_no_bastan_para_el_vehiculo_diplomatico (v : TrasladoDeResidencia)
    (h : v.adquiridosAlAmparoDeExencionDiplomaticaOConsular = true)
    (hv : v.esVehiculoOEmbarcacionDelParrafoSegundo = true)
    (hm : v.mesesDePosesionODeUtilizacion = 12)
    (hp : v.plazosNoExigidosPorLaLegislacionAduanera = false) : ¬ v.Exenta := by
  intro hx
  have hb : v.exentaB = true := hx
  simp [TrasladoDeResidencia.exentaB, mesesDePosesionExigidos, h, hv, hm, hp] at hb

/-- [LIVA 29] Son bienes personales los destinados normalmente al uso personal del interesado o de
quienes convivan con él o a las necesidades de su hogar, siempre que por su naturaleza y cantidad no
pueda presumirse su afectación a una actividad empresarial o profesional; también lo son los
instrumentos portátiles necesarios para el ejercicio de la profesión u oficio. -/
def esBienPersonal (destinadoAlUsoPersonalOFamiliar : Bool) (presumibleAfectacionEmpresarial : Bool)
    (instrumentoPortatilDeLaProfesion : Bool) : Bool :=
  (destinadoAlUsoPersonalOFamiliar && !presumibleAfectacionEmpresarial) || instrumentoPortatilDeLaProfesion

example : esBienPersonal true false false = true := by decide
example : esBienPersonal true true false = false := by decide
example : esBienPersonal false true true = true := by decide

/-- [LIVA 29] El instrumento portátil de la profesión es bien personal aunque esté afecto a la
actividad: el párrafo segundo del precepto lo incluye sin la condición de no afectación. -/
theorem el_instrumento_portatil_es_bien_personal (u a : Bool) :
    esBienPersonal u a true = true := by
  simp [esBienPersonal]

/-- [LIVA 30.Uno] [LIVA 30.Dos] Datos de la importación de bienes personales para amueblar una vivienda
secundaria. -/
structure ViviendaSecundaria where
  /-- Los bienes personales los importa un particular ([LIVA 30.Uno]). -/
  particular : Bool := false
  /-- Se cumplen los números 2.º, 3.º, 4.º y 6.º del art. 28.Dos en cuanto sean aplicables ([LIVA 30.Dos.1]). -/
  requisitosDelArt28QueSeExigen : Bool := false
  /-- El importador es propietario o arrendatario de la vivienda secundaria por un plazo mínimo de doce
  meses ([LIVA 30.Dos.2]). -/
  propietarioOArrendatarioPorDoceMeses : Bool := false
  /-- Los bienes corresponden al mobiliario o ajuar normal de la vivienda ([LIVA 30.Dos.3]). -/
  mobiliarioOAjuarNormal : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 30.Uno] [LIVA 30.Dos] La importación está exenta si la hace un particular con los requisitos
del art. 28.Dos que el precepto impone, es propietario o arrendatario de la vivienda por doce meses y
los bienes son el mobiliario o ajuar normal. -/
def ViviendaSecundaria.exentaB (v : ViviendaSecundaria) : Bool :=
  v.particular && v.requisitosDelArt28QueSeExigen && v.propietarioOArrendatarioPorDoceMeses &&
    v.mobiliarioOAjuarNormal

/-- [LIVA 30] Predicado de exención de la vivienda secundaria. -/
def ViviendaSecundaria.Exenta (v : ViviendaSecundaria) : Prop := v.exentaB = true

instance (v : ViviendaSecundaria) : Decidable v.Exenta :=
  inferInstanceAs (Decidable (v.exentaB = true))

/-- [LIVA 30.Dos.2] El arrendamiento de la vivienda por doce meses permite la exención. -/
example : (ViviendaSecundaria.Exenta {
    particular := true,
    requisitosDelArt28QueSeExigen := true,
    propietarioOArrendatarioPorDoceMeses := true,
    mobiliarioOAjuarNormal := true }) := by decide

/-- [LIVA 30.Dos.2] Sin el plazo de doce meses como propietario o arrendatario no hay exención. -/
example : ¬ (ViviendaSecundaria.Exenta {
    particular := true,
    requisitosDelArt28QueSeExigen := true,
    propietarioOArrendatarioPorDoceMeses := false,
    mobiliarioOAjuarNormal := true }) := by decide

/-- [LIVA 30.Dos.2] La titularidad de la vivienda por doce meses es requisito propio de este supuesto. -/
theorem la_vivienda_exige_titularidad_por_doce_meses (v : ViviendaSecundaria)
    (h : v.propietarioOArrendatarioPorDoceMeses = false) : ¬ v.Exenta := by
  simp [ViviendaSecundaria.Exenta, ViviendaSecundaria.exentaB, h]

/-- [LIVA 31.Uno] [LIVA 31.Dos] Datos de la importación de bienes personales por razón de matrimonio. -/
structure MatrimonioCaso where
  /-- Los bienes son el ajuar y objetos de mobiliario, incluso nuevos, de quienes trasladan su
  residencia con ocasión del matrimonio ([LIVA 31.Uno]). -/
  ajuarYObjetosDeMobiliario : Bool := false
  /-- Traslado de la residencia habitual desde terceros países al territorio de aplicación ([LIVA 31.Uno]). -/
  trasladoDesdeTercerosPaises : Bool := false
  /-- Se cumplen los números 1.º, 3.º y 6.º del art. 28.Dos ([LIVA 31.Dos.1]). -/
  requisitosDelArt28QueSeExigen : Bool := false
  /-- Se aporta la prueba del matrimonio o de la iniciación de las gestiones oficiales ([LIVA 31.Dos.2]). -/
  pruebaDelMatrimonioODeLaIniciacionDeGestiones : Bool := false
  /-- Meses transcurridos desde la celebración del matrimonio, con signo: negativo antes de la boda. -/
  mesesDesdeLaCelebracion : Int := 0
  /-- Los bienes son regalos ofrecidos normalmente por razón de matrimonio ([LIVA 31.Tres]). -/
  esRegaloDeBoda : Bool := false
  /-- Valor unitario de los objetos ofrecidos como regalo ([LIVA 31.Tres]). -/
  valorUnitarioDelRegalo : Centimos := 0
  /-- El bien es un vehículo, remolque, caravana, vivienda transportable, embarcación de recreo o avión
  de turismo ([LIVA 31.Cuatro]). -/
  esVehiculoOEmbarcacionDelArt28 : Bool := false
  /-- Categoría del bien a efectos de las exclusiones ([LIVA 31.Cinco]). -/
  categoriaDelBien : CategoriaBienPersonal := .bienesPersonales
  /-- Se justifica el matrimonio en el plazo de cuatro meses desde la fecha indicada para su celebración
  ([LIVA 31.Seis]). -/
  justificacionDelMatrimonioEnCuatroMeses : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 31.Dos.3] La importación ha de hacerse entre los dos meses anteriores y los cuatro meses
posteriores a la celebración del matrimonio. -/
def dentroDeLaVentanaDelMatrimonio (mesesDesdeLaCelebracion : Int) : Bool :=
  decide (-2 ≤ mesesDesdeLaCelebracion ∧ mesesDesdeLaCelebracion ≤ 4)

example : dentroDeLaVentanaDelMatrimonio (-2) = true := by decide
example : dentroDeLaVentanaDelMatrimonio 4 = true := by decide
example : dentroDeLaVentanaDelMatrimonio (-3) = false := by decide
example : dentroDeLaVentanaDelMatrimonio 5 = false := by decide

/-- [LIVA 31.Uno] [LIVA 31.Dos] [LIVA 31.Tres] [LIVA 31.Cuatro] [LIVA 31.Cinco] [LIVA 31.Seis] La
importación está exenta si los bienes son el ajuar y mobiliario de quien se casa y traslada su residencia,
con los números 1.º, 3.º y 6.º del art. 28.Dos, prueba del matrimonio, importación en la ventana de dos
meses antes y cuatro después, límite de 200 euros por regalo, sin vehículos y con justificación en
cuatro meses. -/
def MatrimonioCaso.exentaB (m : MatrimonioCaso) : Bool :=
  m.ajuarYObjetosDeMobiliario && m.trasladoDesdeTercerosPaises && m.requisitosDelArt28QueSeExigen &&
    m.pruebaDelMatrimonioODeLaIniciacionDeGestiones &&
    dentroDeLaVentanaDelMatrimonio m.mesesDesdeLaCelebracion &&
    (!m.esRegaloDeBoda || decide (m.valorUnitarioDelRegalo ≤ euros 200)) &&
    !m.esVehiculoOEmbarcacionDelArt28 && m.justificacionDelMatrimonioEnCuatroMeses &&
    (match m.categoriaDelBien with
      | .bienesPersonales => true
      | .productosAlcoholicos => false
      | .tabaco => false
      | .mediosDeTransporteDeCaracterIndustrial => false
      | .materialesDeUsoProfesional => true
      | .vehiculosDeUsoMixto => false)

/-- [LIVA 31] Predicado de exención del supuesto de matrimonio. -/
def MatrimonioCaso.Exenta (m : MatrimonioCaso) : Prop := m.exentaB = true

instance (m : MatrimonioCaso) : Decidable m.Exenta :=
  inferInstanceAs <| Decidable (m.exentaB = true)

/-- Un matrimonio con todos los requisitos: importación dos meses antes de la boda. -/
def matrimonioCompleto : MatrimonioCaso where
  ajuarYObjetosDeMobiliario := true
  trasladoDesdeTercerosPaises := true
  requisitosDelArt28QueSeExigen := true
  pruebaDelMatrimonioODeLaIniciacionDeGestiones := true
  mesesDesdeLaCelebracion := -2
  justificacionDelMatrimonioEnCuatroMeses := true

/-- [LIVA 31.Dos.3] La importación dos meses antes de la boda está exenta. -/
example : matrimonioCompleto.Exenta := by decide

/-- [LIVA 31.Dos.3] La importación cinco meses después de la boda no está exenta. -/
example : ¬ (MatrimonioCaso.Exenta { matrimonioCompleto with mesesDesdeLaCelebracion := 5 }) := by
  decide

/-- [LIVA 31.Tres] El regalo de 250 euros no está exento. -/
example : ¬ (MatrimonioCaso.Exenta {
    matrimonioCompleto with esRegaloDeBoda := true, valorUnitarioDelRegalo := euros 250 }) := by decide

/-- [LIVA 31.Tres] El regalo de 200 euros justos sí está exento. -/
example : (MatrimonioCaso.Exenta {
    matrimonioCompleto with esRegaloDeBoda := true, valorUnitarioDelRegalo := euros 200 }) := by decide

/-- [LIVA 31.Cuatro] Los vehículos quedan fuera de este supuesto, sin perjuicio del art. 28. -/
example : ¬ (MatrimonioCaso.Exenta {
    matrimonioCompleto with esVehiculoOEmbarcacionDelArt28 := true }) := by decide

/-- [LIVA 31.Cuatro] El vehículo no se ampara en el art. 31 ni aunque se cumplan todos los demás
requisitos. -/
theorem el_vehiculo_no_se_ampara_en_el_articulo_31 (m : MatrimonioCaso)
    (h : m.esVehiculoOEmbarcacionDelArt28 = true) : ¬ m.Exenta := by
  simp [MatrimonioCaso.Exenta, MatrimonioCaso.exentaB, h]

/-- [LIVA 31.Tres] El límite de 200 euros se aplica por objeto regalado, no al conjunto. -/
theorem el_limite_de_los_regalos_es_unitario (m : MatrimonioCaso)
    (h : m.esRegaloDeBoda = true) (hv : euros 200 < m.valorUnitarioDelRegalo) : ¬ m.Exenta := by
  intro hx
  have hb : m.exentaB = true := hx
  simp [MatrimonioCaso.exentaB, h, Nat.not_le_of_lt hv] at hb

/-- [LIVA 31.Seis] La falta de justificación del matrimonio en los cuatro meses siguientes determina la
exacción del impuesto. -/
theorem sin_justificacion_del_matrimonio_no_hay_exencion (m : MatrimonioCaso)
    (h : m.justificacionDelMatrimonioEnCuatroMeses = false) : ¬ m.Exenta := by
  simp [MatrimonioCaso.Exenta, MatrimonioCaso.exentaB, h]

/-- [LIVA 32.Cuatro] Categorías excluidas en la importación por causa de herencia, además de las
alcoholes y el tabaco ([LIVA 32.Cuatro.1] a [LIVA 32.Cuatro.6]). -/
inductive CategoriaHerencia where
  /-- Bienes personales adquiridos mortis causa. -/
  | bienesPersonales
  /-- Productos alcohólicos de los códigos NC 22.03 a 22.08 ([LIVA 32.Cuatro.1]). -/
  | productosAlcoholicos
  /-- Tabaco en rama o manufacturado ([LIVA 32.Cuatro.2]). -/
  | tabaco
  /-- Medios de transporte de carácter industrial ([LIVA 32.Cuatro.3]). -/
  | mediosDeTransporteDeCaracterIndustrial
  /-- Materiales de uso profesional distintos de instrumentos portátiles ([LIVA 32.Cuatro.4]). -/
  | materialesDeUsoProfesional
  /-- Existencias de materias primas y de productos terminados o semiterminados ([LIVA 32.Cuatro.5]). -/
  | existenciasDeMateriasPrimasYProductos
  /-- Ganado vivo y existencias de productos agrícolas que excedan de un aprovisionamiento familiar
  normal ([LIVA 32.Cuatro.6]). -/
  | ganadoYProductosAgricolasExcesivos
  deriving Repr, DecidableEq

/-- [LIVA 32.Cuatro] La categoría no está excluida de la exención. -/
def CategoriaHerencia.noExcluida : CategoriaHerencia → Bool
  | .bienesPersonales => true
  | .materialesDeUsoProfesional => false
  | _ => false

/-- [LIVA 32.Uno] [LIVA 32.Dos] [LIVA 32.Tres] Datos de la importación de bienes personales por causa
de herencia. -/
structure HerenciaCaso where
  /-- Los bienes los importa una persona física con residencia habitual en el territorio de aplicación
  ([LIVA 32.Uno]). -/
  personaFisicaConResidenciaEnElTAI : Bool := false
  /-- Los bienes los importa una entidad sin fines de lucro establecida en el territorio de aplicación
  ([LIVA 32.Tres]). -/
  entidadSinFinesDeLucroEstablecidaEnElTAI : Bool := false
  /-- Los bienes se adquirieron mortis causa ([LIVA 32.Uno]). -/
  adquiridosMortisCausa : Bool := false
  /-- Meses transcurridos desde que el interesado entró en posesión de los bienes ([LIVA 32.Dos]). -/
  mesesDesdeLaPosesion : Nat := 0
  /-- Concurren causas excepcionales apreciadas por la Administración ([LIVA 32.Dos]). -/
  causasExcepcionalesApreciadasPorLaAdministracion : Bool := false
  /-- Categoría del bien ([LIVA 32.Cuatro]). -/
  categoria : CategoriaHerencia := .bienesPersonales
  deriving Repr, DecidableEq

/-- [LIVA 32.Uno] [LIVA 32.Dos] [LIVA 32.Tres] [LIVA 32.Cuatro] La importación está exenta si los
bienes personales se adquirieron mortis causa y los importa una persona física residente en el
territorio de aplicación o una entidad sin fines de lucro establecida en él, dentro de los dos años
siguientes a la posesión salvo causas excepcionales, y el bien no está en las exclusiones. -/
def HerenciaCaso.exentaB (h : HerenciaCaso) : Bool :=
  (h.personaFisicaConResidenciaEnElTAI || h.entidadSinFinesDeLucroEstablecidaEnElTAI) &&
    h.adquiridosMortisCausa &&
    (decide (h.mesesDesdeLaPosesion ≤ 24) || h.causasExcepcionalesApreciadasPorLaAdministracion) &&
    h.categoria.noExcluida

/-- [LIVA 32] Predicado de exención de la importación por causa de herencia. -/
def HerenciaCaso.Exenta (h : HerenciaCaso) : Prop := h.exentaB = true

instance (h : HerenciaCaso) : Decidable h.Exenta :=
  inferInstanceAs (Decidable (h.exentaB = true))

/-- [LIVA 32.Uno] La herencia importada por una persona física residente en el territorio de aplicación
está exenta. -/
example : (HerenciaCaso.Exenta {
    personaFisicaConResidenciaEnElTAI := true,
    adquiridosMortisCausa := true,
    mesesDesdeLaPosesion := 24 }) := by decide

/-- [LIVA 32.Dos] La importación hecha el mes 25 no está exenta sin causa excepcional. -/
example : ¬ (HerenciaCaso.Exenta {
    personaFisicaConResidenciaEnElTAI := true,
    adquiridosMortisCausa := true,
    mesesDesdeLaPosesion := 25 }) := by decide

/-- [LIVA 32.Tres] La entidad sin fines de lucro también se ampara en la exención. -/
example : (HerenciaCaso.Exenta {
    entidadSinFinesDeLucroEstablecidaEnElTAI := true,
    adquiridosMortisCausa := true,
    mesesDesdeLaPosesion := 3 }) := by decide

/-- [LIVA 32.Cuatro.1] Los productos alcohólicos están excluidos de la exención por causa de herencia. -/
example : ¬ (HerenciaCaso.Exenta {
    personaFisicaConResidenciaEnElTAI := true,
    adquiridosMortisCausa := true,
    mesesDesdeLaPosesion := 3,
    categoria := .productosAlcoholicos }) := by decide

/-- [LIVA 32.Dos] El plazo de dos años se cuenta desde la posesión y solo cede ante causas
excepcionales apreciadas por la Administración. -/
theorem el_plazo_de_la_herencia_es_de_dos_anios (h : HerenciaCaso)
    (hp : h.mesesDesdeLaPosesion > 24)
    (he : h.causasExcepcionalesApreciadasPorLaAdministracion = false) : ¬ h.Exenta := by
  intro hx
  have hb : h.exentaB = true := hx
  simp [HerenciaCaso.exentaB, he, Nat.not_le_of_lt hp] at hb

/-- [LIVA 33.Uno] [LIVA 33.Uno.a] [LIVA 33.Uno.b] [LIVA 33.Uno.c] [LIVA 33.Dos] Datos de la
importación de bienes muebles por estudiantes. -/
structure EstudianteCaso where
  /-- Los bienes son el ajuar, material de estudio y otros bienes muebles usados que constituyen el
  equipamiento normal de una habitación de estudiante ([LIVA 33.Uno]). -/
  equipamientoNormalDeHabitacionDeEstudiante : Bool := false
  /-- El estudiante va a residir temporalmente en el territorio de aplicación para realizar en él sus
  estudios ([LIVA 33.Uno]). -/
  residenciaTemporalParaEstudios : Bool := false
  /-- Los bienes se destinan a su uso personal mientras duren los estudios ([LIVA 33.Uno]). -/
  destinadosAlUsoPersonalMientrasDurenLosEstudios : Bool := false
  /-- El estudiante está regularmente inscrito en un centro de enseñanza establecido en el territorio de
  aplicación para seguir con plena dedicación sus cursos ([LIVA 33.Uno.a]). -/
  inscritoRegularmenteEnCentroDelTAI : Bool := false
  /-- Concesiones de la exención ya obtenidas por ese mismo estudiante en el año escolar ([LIVA 33.Dos]). -/
  concesionesPreviasDelMismoEstudiante : Nat := 0
  /-- Concesiones de la exención ya obtenidas en ese año escolar por cualquier estudiante ([LIVA 33.Dos]). -/
  concesionesPreviasEnElAnioEscolar : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 33.Dos] La exención se concede una sola vez por año escolar: `Criterios` decide si la unidad
es el estudiante o el año escolar. -/
def EstudianteCaso.exentaB (c : Criterios) (e : EstudianteCaso) : Bool :=
  e.equipamientoNormalDeHabitacionDeEstudiante && e.residenciaTemporalParaEstudios &&
    e.destinadosAlUsoPersonalMientrasDurenLosEstudios && e.inscritoRegularmenteEnCentroDelTAI &&
    (if c.estudianteUnaVezPorEstudiante then
      decide (e.concesionesPreviasDelMismoEstudiante = 0)
     else decide (e.concesionesPreviasEnElAnioEscolar = 0))

/-- [LIVA 33] Predicado de exención de la importación del estudiante. -/
def EstudianteCaso.Exenta (e : EstudianteCaso) (c : Criterios := {}) : Prop := e.exentaB c = true

instance (e : EstudianteCaso) (c : Criterios) : Decidable (e.Exenta c) :=
  inferInstanceAs (Decidable (e.exentaB c = true))

/-- [LIVA 33.Uno] La primera importación del equipamiento por un estudiante inscrito está exenta. -/
example : (EstudianteCaso.Exenta {
    equipamientoNormalDeHabitacionDeEstudiante := true,
    residenciaTemporalParaEstudios := true,
    destinadosAlUsoPersonalMientrasDurenLosEstudios := true,
    inscritoRegularmenteEnCentroDelTAI := true }) := by decide

/-- [LIVA 33.Dos] La segunda concesión al mismo estudiante en el año escolar no está exenta. -/
example : ¬ (EstudianteCaso.Exenta {
    equipamientoNormalDeHabitacionDeEstudiante := true,
    residenciaTemporalParaEstudios := true,
    destinadosAlUsoPersonalMientrasDurenLosEstudios := true,
    inscritoRegularmenteEnCentroDelTAI := true,
    concesionesPreviasDelMismoEstudiante := 1 }) := by decide

/-- [LIVA 33.Dos] Con la lectura contraria, la concesión a otro estudiante en el mismo año escolar
cierra la exención al segundo. -/
example : ¬ (EstudianteCaso.Exenta {
    equipamientoNormalDeHabitacionDeEstudiante := true,
    residenciaTemporalParaEstudios := true,
    destinadosAlUsoPersonalMientrasDurenLosEstudios := true,
    inscritoRegularmenteEnCentroDelTAI := true,
    concesionesPreviasEnElAnioEscolar := 1 } { estudianteUnaVezPorEstudiante := false }) := by decide

/-- [LIVA 33.Dos] La unidad de la «vez por año escolar» cambia el resultado: el mismo estudiante está
exento cuando ya se concedió a otro con la lectura por estudiante, y no lo está con la lectura por año
escolar. -/
theorem la_unidad_del_anio_escolar_depende_del_criterio (e : EstudianteCaso) (c : Criterios)
    (hd : e.equipamientoNormalDeHabitacionDeEstudiante = true)
    (hr : e.residenciaTemporalParaEstudios = true)
    (hu : e.destinadosAlUsoPersonalMientrasDurenLosEstudios = true)
    (hi : e.inscritoRegularmenteEnCentroDelTAI = true)
    (h1 : e.concesionesPreviasDelMismoEstudiante = 0)
    (h2 : e.concesionesPreviasEnElAnioEscolar = 0) : e.Exenta c := by
  cases c with
  | mk est _ =>
    cases est <;> simp [EstudianteCaso.Exenta, EstudianteCaso.exentaB, hd, hr, hu, hi, h1, h2]

/-- [LIVA 34] El art. 34 está suprimido con efectos de 1 de julio de 2021 (art. 10.7 del Real
Decreto-ley 7/2021): no hay exención por importación de bienes de escaso valor. -/
def importacionDeEscasoValorExenta : Bool := false

/-- [LIVA 34] La supresión no dejó ninguna exención por escaso valor. -/
theorem el_articulo_34_no_exime : importacionDeEscasoValorExenta = false := rfl

/-! ## Régimen de viajeros (art. 35) -/

/-- [LIVA 35.Uno.2] Vía por la que el viajero llega al territorio de aplicación del impuesto. -/
inductive ViaDeLlegada where
  /-- Vía marítima o aérea, con el límite de 430 euros ([LIVA 35.Uno.2], párrafo primero). -/
  | maritimaOAerea
  /-- Cualquier otra vía, con el límite de 300 euros ([LIVA 35.Uno.2], párrafo primero). -/
  | terrestreUOtra
  deriving Repr, DecidableEq

/-- [LIVA 35.Uno] Datos de la importación de bienes contenidos en el equipaje personal del viajero. -/
structure ImportacionDeViajero where
  /-- La importación no tiene carácter comercial ([LIVA 35.Uno.1]). -/
  sinCaracterComercial : Bool := false
  /-- Vía de llegada ([LIVA 35.Uno.2]). -/
  via : ViaDeLlegada := .terrestreUOtra
  /-- Edad del viajero en años ([LIVA 35.Uno.2], párrafo segundo). -/
  edad : Nat := 30
  /-- Valor global de los bienes importados, comprendidos los que no se computan y las labores de
  tabaco y bebidas alcohólicas ([LIVA 35.Uno.2]). -/
  valorGlobal : Centimos := 0
  /-- Valor de los bienes que no se computan: importación temporal, reimportación derivada de una
  exportación temporal previa y medicamentos de uso normal del viajero ([LIVA 35.Uno.2], párrafo
  cuarto). -/
  valorNoComputable : Centimos := 0
  /-- Valor de las labores de tabaco y de las bebidas alcohólicas del apartado tres comprendidas en el
  equipaje, que se eximen por dicho apartado y cuyo valor tampoco se computa para los límites de valor
  global ([LIVA 35.Tres], párrafo tercero: «El valor de estos bienes no se computará para la
  determinación de los límites de valor global señalados en el apartado uno precedente»). -/
  valorDeTabacoYAlcohol : Centimos := 0
  /-- El viajero es personal de los medios de transporte utilizados en el tráfico internacional ([LIVA 35.Cinco]). -/
  personalDeMediosDeTransporteEnTraficoInternacional : Bool := false
  /-- El viajero procede de un país tercero en régimen de tránsito y acredita que los bienes se
  adquirieron en condiciones normales de tributación de otro Estado miembro ([LIVA 35.Cuatro]). -/
  procedeDeOtroEstadoMiembroEnTransitoAcreditado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 35.Uno.2] Límite de valor global por persona: 430 euros si llega por vía marítima o aérea, 300
en los demás casos y 150 si es menor de quince años. -/
def limiteDeValorGlobal (v : ImportacionDeViajero) : Centimos :=
  if v.edad < 15 then euros 150
  else if v.via == .maritimaOAerea then euros 430
  else euros 300

/-- [LIVA 35.Cinco] Límite aplicable: el general o su décima parte para el personal de los medios de
transporte en tráfico internacional. -/
def limiteAplicable (v : ImportacionDeViajero) : Centimos :=
  if v.personalDeMediosDeTransporteEnTraficoInternacional then limiteDeValorGlobal v / 10
  else limiteDeValorGlobal v

/-- [LIVA 35.Uno.2] [LIVA 35.Tres] Valor global computable, descontados los bienes que el párrafo
cuarto del apartado uno excluye del cómputo y el valor de las labores de tabaco y de las bebidas
alcohólicas, que el párrafo tercero del apartado tres excluye también: el límite de valor global se
aplica al resto del equipaje. -/
def valorComputable (v : ImportacionDeViajero) : Centimos :=
  v.valorGlobal - v.valorNoComputable - v.valorDeTabacoYAlcohol

/-- [LIVA 35.Uno.2] [LIVA 35.Tres] Importe exento de la importación del viajero: la exención del
apartado uno —todo el valor computable si no excede del límite y, si lo excede, hasta el límite— más el
valor de las labores de tabaco y de las bebidas alcohólicas, que el apartado tres declara exentas «sin
perjuicio de lo establecido en el apartado uno», sin sujeción a los límites de valor global. -/
def importeExentoDelViajero (v : ImportacionDeViajero) : Centimos :=
  (if v.procedeDeOtroEstadoMiembroEnTransitoAcreditado then valorComputable v
    else minCentimos (valorComputable v) (limiteAplicable v)) +
    v.valorDeTabacoYAlcohol

/-- [LIVA 35.Uno] La importación goza de la exención si no tiene carácter comercial y su valor
computable no excede del límite; si lo excede, la exención se concede solo hasta el límite (lo mide
`importeExentoDelViajero`) y el viajero en tránsito acreditado no está sujeto a límite alguno ([LIVA
35.Cuatro]). -/
def ImportacionDeViajero.Exenta (v : ImportacionDeViajero) : Prop :=
  v.sinCaracterComercial = true ∧
    (v.procedeDeOtroEstadoMiembroEnTransitoAcreditado = true ∨
      valorComputable v ≤ limiteAplicable v)

instance (v : ImportacionDeViajero) : Decidable v.Exenta :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIVA 35.Uno.2] El umbral del viajero que llega por vía aérea es de 430 euros. -/
example : limiteDeValorGlobal { via := .maritimaOAerea, edad := 30 } = euros 430 := by decide

/-- [LIVA 35.Uno.2] El umbral del viajero que llega por carretera es de 300 euros. -/
example : limiteDeValorGlobal { via := .terrestreUOtra, edad := 30 } = euros 300 := by decide

/-- [LIVA 35.Uno.2] El umbral del viajero menor de quince años es de 150 euros, llegue por donde
llegue. -/
example : limiteDeValorGlobal { via := .maritimaOAerea, edad := 14 } = euros 150 := by decide

/-- [LIVA 35.Uno.2] A los quince años ya rige el umbral general. -/
example : limiteDeValorGlobal { via := .maritimaOAerea, edad := 15 } = euros 430 := by decide

/-- [LIVA 35.Uno.2] El viajero menor de quince años tiene el umbral reducido sea cual sea la vía: la
regla de la edad prevalece sobre la de la vía. -/
theorem el_menor_de_quince_tiene_umbral_de_150 (v : ImportacionDeViajero) (h : v.edad < 15) :
    limiteDeValorGlobal v = euros 150 := by
  simp [limiteDeValorGlobal, h]

/-- [LIVA 35.Uno.2] El umbral de la vía marítima o aérea es mayor que el de las demás vías. -/
theorem el_umbral_aereo_supera_el_terrestre (v : ImportacionDeViajero) (h : ¬ v.edad < 15) :
    limiteDeValorGlobal { v with via := .terrestreUOtra } ≤
      limiteDeValorGlobal { v with via := .maritimaOAerea } := by
  simp [limiteDeValorGlobal, h]
  decide

/-- [LIVA 35.Cinco] El personal de los medios de transporte en tráfico internacional tiene la décima
parte del límite. -/
theorem la_decima_parte_para_la_tripulacion (v : ImportacionDeViajero)
    (h : v.personalDeMediosDeTransporteEnTraficoInternacional = true) :
    limiteAplicable v = limiteDeValorGlobal v / 10 := by
  simp [limiteAplicable, h]

/-- [LIVA 35.Cinco] El límite del personal de los medios de transporte es la décima parte del de los
viajeros: 43 euros para quien llega por vía aérea. -/
theorem el_limite_de_la_tripulacion_es_de_43_euros :
    limiteAplicable {
      via := .maritimaOAerea,
      edad := 30,
      personalDeMediosDeTransporteEnTraficoInternacional := true } = euros 43 := by decide

/-- [LIVA 35.Uno.2] [LIVA 35.Tres] Si el valor global computable no excede del límite, se exime todo el
valor computable, al que se añade el de las labores de tabaco y bebidas alcohólicas que el párrafo
tercero del apartado tres excluye del cómputo. -/
theorem dentro_del_limite_se_exime_todo (v : ImportacionDeViajero)
    (h : v.procedeDeOtroEstadoMiembroEnTransitoAcreditado = false)
    (hv : valorComputable v ≤ limiteAplicable v) :
    importeExentoDelViajero v = valorComputable v + v.valorDeTabacoYAlcohol := by
  have hmin : minCentimos (valorComputable v) (limiteAplicable v) = valorComputable v := by
    unfold minCentimos
    rw [ite_eq_left hv]
  simp [importeExentoDelViajero, h, hmin]

/-- [LIVA 35.Uno.2] [LIVA 35.Tres] Si el valor global computable excede del límite, la exención del
apartado uno se concede hasta el límite y a ella se añade el valor de las labores de tabaco y bebidas
alcohólicas, que se eximen por el apartado tres. -/
theorem el_exceso_no_se_exime (v : ImportacionDeViajero)
    (h : v.procedeDeOtroEstadoMiembroEnTransitoAcreditado = false)
    (hv : limiteAplicable v ≤ valorComputable v) :
    importeExentoDelViajero v = limiteAplicable v + v.valorDeTabacoYAlcohol := by
  have hmin : minCentimos (valorComputable v) (limiteAplicable v) = limiteAplicable v := by
    unfold minCentimos
    by_cases hc : valorComputable v ≤ limiteAplicable v
    · rw [ite_eq_left hc]; exact Nat.le_antisymm hc hv
    · rw [ite_eq_right hc]
  simp [importeExentoDelViajero, h, hmin]

/-- [LIVA 35.Cuatro] El viajero en tránsito acreditado está exento sin sujeción a los límites de valor
global: se exime todo el valor computable y, además, el de las labores de tabaco y bebidas
alcohólicas. -/
theorem el_viajero_en_transito_no_tiene_limites (v : ImportacionDeViajero)
    (h : v.procedeDeOtroEstadoMiembroEnTransitoAcreditado = true) :
    importeExentoDelViajero v = valorComputable v + v.valorDeTabacoYAlcohol := by
  simp [importeExentoDelViajero, h]

/-- [LIVA 35.Dos.a] El combustible contenido en los depósitos normales de los medios de transporte
motorizados es equipaje personal sin límite de cantidad. -/
def combustibleEnDepositoNormalEsEquipajePersonal : Bool := true

/-- [LIVA 35.Dos.a] El depósito normal del vehículo se considera equipaje personal en todo su
contenido. -/
theorem el_deposito_normal_es_equipaje_personal :
    combustibleEnDepositoNormalEsEquipajePersonal = true := rfl

/-- [LIVA 35.Dos.b] Combustible en depósitos portátiles: hasta diez litros se considera equipaje
personal; el que excede no lo es. -/
def combustibleEnDepositoPortatilEsEquipajePersonal (litros : Nat) : Bool :=
  decide (litros ≤ 10)

example : combustibleEnDepositoPortatilEsEquipajePersonal 10 = true := by decide
example : combustibleEnDepositoPortatilEsEquipajePersonal 11 = false := by decide

/-- [LIVA 35.Dos.b] El límite de diez litros de los depósitos portátiles es el del equipaje personal. -/
theorem el_combustible_portatil_se_limita_a_diez_litros (l : Nat) (h : 10 < l) :
    combustibleEnDepositoPortatilEsEquipajePersonal l = false := by
  unfold combustibleEnDepositoPortatilEsEquipajePersonal
  rw [decide_eq_false_iff_not]
  exact Nat.not_le_of_lt h

/-- [LIVA 35.Tres.a] Franquicias de labores de tabaco: 200 cigarrillos, 100 puritos de hasta tres gramos,
50 cigarros puros y 250 gramos de tabaco para fumar. -/
structure ConsumoDeTabaco where
  /-- Cigarrillos (200 unidades). -/
  cigarrillos : Nat := 0
  /-- Puritos de peso máximo de tres gramos por unidad (100 unidades). -/
  puritos : Nat := 0
  /-- Cigarros puros (50 unidades). -/
  cigarrosPuros : Nat := 0
  /-- Tabaco para fumar en gramos (250 gramos). -/
  tabacoParaFumarGramos : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 35.Tres.a] Milésimas de la franquicia de tabaco consumidas: cada cigarrillo consume 5
milésimas (1/200), cada purito 10 (1/100), cada cigarro puro 20 (1/50) y cada gramo de tabaco para
fumar 4 (1/250). -/
def milesimasDeTabaco (c : ConsumoDeTabaco) : Nat :=
  c.cigarrillos * 5 + c.puritos * 10 + c.cigarrosPuros * 20 + c.tabacoParaFumarGramos * 4

/-- [LIVA 35.Tres.a] La franquicia de tabaco admite cualquier combinación cuyos porcentajes utilizados no
superen el 100 por ciento. -/
def dentroDeLaFranquiciaDeTabaco (esPersonalDeMediosDeTransporte : Bool) (c : ConsumoDeTabaco) : Bool :=
  decide (milesimasDeTabaco c ≤ (if esPersonalDeMediosDeTransporte then 100 else 1000))

/-- [LIVA 35.Tres.a] Doscientos cigarrillos consumen exactamente la franquicia. -/
example : dentroDeLaFranquiciaDeTabaco false { cigarrillos := 200 } = true := by decide

/-- [LIVA 35.Tres.a] Doscientos un cigarrillos exceden la franquicia. -/
example : dentroDeLaFranquiciaDeTabaco false { cigarrillos := 201 } = false := by decide

/-- [LIVA 35.Tres.a] Cien cigarrillos y cincuenta puritos consumen el 100 por ciento justo. -/
example : dentroDeLaFranquiciaDeTabaco false { cigarrillos := 100, puritos := 50 } = true := by decide

/-- [LIVA 35.Tres.a] Cien cigarrillos y cincuenta y un puritos ya exceden. -/
example : dentroDeLaFranquiciaDeTabaco false { cigarrillos := 100, puritos := 51 } = false := by decide

/-- [LIVA 35.Tres.a] Veinticinco cigarros puros y 125 gramos de tabaco para fumar consumen el 100 por
ciento. -/
example : dentroDeLaFranquiciaDeTabaco false {
    cigarrosPuros := 25, tabacoParaFumarGramos := 125 } = true := by decide

/-- [LIVA 35.Tres.a] La combinación de labores es libre mientras la suma de porcentajes no supere el
100 por ciento: 150 cigarrillos y 25 puritos consumen el 100 por ciento. -/
theorem la_combinacion_de_tabaco_es_libre (c : ConsumoDeTabaco)
    (h : milesimasDeTabaco c ≤ 1000) : dentroDeLaFranquiciaDeTabaco false c = true := by
  unfold dentroDeLaFranquiciaDeTabaco
  simp [h]

/-- [LIVA 35.Tres.a] Superado el 100 por ciento de la franquicia, la combinación no cabe. -/
theorem el_tabaco_que_supera_el_cien_por_ciento_no_cabe (c : ConsumoDeTabaco)
    (h : 1000 < milesimasDeTabaco c) : dentroDeLaFranquiciaDeTabaco false c = false := by
  unfold dentroDeLaFranquiciaDeTabaco
  rw [decide_eq_false_iff_not]
  exact Nat.not_le_of_lt h

/-- [LIVA 35.Tres.b] Franquicias de alcohol: un litro de destiladas de más de 22 grados o alcohol de 80
grados o más, dos litros de destiladas de hasta 22 grados, aperitivos, vinos espumosos y generosos,
cuatro litros de otros vinos y dieciséis litros de cerveza. -/
structure ConsumoDeAlcohol where
  /-- Mililitros de bebidas destiladas de graduación superior a 22 por 100 vol. y alcohol etílico de 80
  por 100 vol. o más (1 litro). -/
  destiladasMasDe22Grados : Nat := 0
  /-- Mililitros de destiladas, aperitivos, vinos espumosos y generosos de hasta 22 grados (2 litros). -/
  destiladasHasta22GradosOVinosGenerosos : Nat := 0
  /-- Mililitros de otros vinos (4 litros). -/
  otrosVinos : Nat := 0
  /-- Mililitros de cerveza (16 litros). -/
  cerveza : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 35.Tres.b] Milésimas de la franquicia de alcohol consumidas, en dieciseisavos de litro: cada
mililitro de destiladas de más de 22 grados consume 16 (1/1000), el de hasta 22 grados 8 (1/2000), el de
otros vinos 4 (1/4000) y el de cerveza 1 (1/16000). -/
def milesimasDeAlcohol (a : ConsumoDeAlcohol) : Nat :=
  a.destiladasMasDe22Grados * 16 + a.destiladasHasta22GradosOVinosGenerosos * 8 + a.otrosVinos * 4 +
    a.cerveza

/-- [LIVA 35.Tres.b] La franquicia de alcohol admite cualquier combinación cuyos porcentajes utilizados
no superen el 100 por ciento. -/
def dentroDeLaFranquiciaDeAlcohol (esPersonalDeMediosDeTransporte : Bool) (a : ConsumoDeAlcohol) : Bool :=
  decide (milesimasDeAlcohol a ≤ (if esPersonalDeMediosDeTransporte then 1600 else 16000))

/-- [LIVA 35.Tres.b] Un litro de destiladas de más de 22 grados consume toda la franquicia de ese
grupo. -/
example : dentroDeLaFranquiciaDeAlcohol false { destiladasMasDe22Grados := 1000 } = true := by decide

/-- [LIVA 35.Tres.b] Un litro y un mililitro de destiladas de más de 22 grados exceden la franquicia. -/
example : dentroDeLaFranquiciaDeAlcohol false { destiladasMasDe22Grados := 1001 } = false := by decide

/-- [LIVA 35.Tres.b] Medio litro de destiladas de más de 22 grados y ocho litros de cerveza consumen el
100 por ciento. -/
example : dentroDeLaFranquiciaDeAlcohol false {
    destiladasMasDe22Grados := 500, cerveza := 8000 } = true := by decide

/-- [LIVA 35.Tres] El valor de las labores de tabaco y de las bebidas alcohólicas no se computa para los
límites de valor global del apartado uno: mientras los demás bienes quepan en el límite, trasladar
valor a esas labores no altera el importe exento, porque se eximen por el apartado tres y dejan de
contar para el apartado uno. -/
theorem el_valor_del_tabaco_y_del_alcohol_no_se_computa (v : ImportacionDeViajero) (k : Centimos)
    (hk : v.valorDeTabacoYAlcohol + k ≤ v.valorGlobal - v.valorNoComputable)
    (hl : valorComputable v ≤ limiteAplicable v) :
    importeExentoDelViajero { v with valorDeTabacoYAlcohol := v.valorDeTabacoYAlcohol + k } =
      importeExentoDelViajero v := by
  have hT : v.valorDeTabacoYAlcohol ≤ v.valorGlobal - v.valorNoComputable :=
    Nat.le_trans (Nat.le_add_right _ _) hk
  have hcomp : valorComputable { v with valorDeTabacoYAlcohol := v.valorDeTabacoYAlcohol + k } =
      (v.valorGlobal - v.valorNoComputable) - (v.valorDeTabacoYAlcohol + k) := rfl
  have hle : valorComputable { v with valorDeTabacoYAlcohol := v.valorDeTabacoYAlcohol + k } ≤
      limiteAplicable v := by
    rw [hcomp, ← Nat.sub_sub]
    exact Nat.le_trans (Nat.sub_le _ _) hl
  by_cases ht : v.procedeDeOtroEstadoMiembroEnTransitoAcreditado = true
  · rw [el_viajero_en_transito_no_tiene_limites
        { v with valorDeTabacoYAlcohol := v.valorDeTabacoYAlcohol + k } ht,
      el_viajero_en_transito_no_tiene_limites v ht]
    simp only [valorComputable]
    rw [Nat.sub_add_cancel hk, Nat.sub_add_cancel hT]
  · have hf : v.procedeDeOtroEstadoMiembroEnTransitoAcreditado = false := by
      cases hb : v.procedeDeOtroEstadoMiembroEnTransitoAcreditado with
      | false => rfl
      | true => exact absurd hb ht
    rw [dentro_del_limite_se_exime_todo
        { v with valorDeTabacoYAlcohol := v.valorDeTabacoYAlcohol + k } hf hle,
      dentro_del_limite_se_exime_todo v hf hl]
    simp only [valorComputable]
    rw [Nat.sub_add_cancel hk, Nat.sub_add_cancel hT]

/-- [LIVA 35.Tres] Caso concreto: quien llega por vía aérea declara 500 euros en total y el importe
exento es el mismo —500 euros— si 100 de ellos son labores de tabaco que si son 200, porque el tabaco
no se computa para el límite de 430 euros y los demás bienes quedan por debajo en ambos casos. -/
example : importeExentoDelViajero {
      via := .maritimaOAerea, edad := 30, valorGlobal := euros 500,
      valorDeTabacoYAlcohol := euros 100 } =
    importeExentoDelViajero {
      via := .maritimaOAerea, edad := 30, valorGlobal := euros 500,
      valorDeTabacoYAlcohol := euros 200 } := by decide

/-- [LIVA 35.Tres] El valor del tabaco se añade al importe que resulta del límite y no se computa dentro
de él: 600 euros de bienes con 100 de tabaco eximen los 430 euros del apartado uno más los 100 del
apartado tres. -/
example : importeExentoDelViajero {
      via := .maritimaOAerea, edad := 30, valorGlobal := euros 600,
      valorDeTabacoYAlcohol := euros 100 } = euros 530 := by decide

/-- [LIVA 35.Tres] Los viajeros menores de diecisiete años no se benefician de las franquicias de
tabaco y alcohol. -/
def tieneFranquiciaDeTabacoYAlcohol (edad : Nat) : Bool :=
  decide (17 ≤ edad)

example : tieneFranquiciaDeTabacoYAlcohol 17 = true := by decide
example : tieneFranquiciaDeTabacoYAlcohol 16 = false := by decide

/-- [LIVA 35.Tres] El umbral de edad de las franquicias de tabaco y alcohol es distinto del de valor
global: a los quince años se tiene el umbral de 430 euros pero no las franquicias. -/
theorem los_dos_umbrales_de_edad_son_distintos :
    limiteDeValorGlobal { via := .maritimaOAerea, edad := 16 } = euros 430 ∧
      tieneFranquiciaDeTabacoYAlcohol 16 = false := by
  decide

/-! ## Pequeños envíos (art. 36) -/

/-- [LIVA 36.Tres] Cantidades de labores de tabaco, alcohol, perfumes, café y té del apartado tres. -/
structure CantidadesDelPequenoEnvio where
  /-- Cigarrillos: 50 unidades ([LIVA 36.Tres.a]). -/
  cigarrillos : Nat := 0
  /-- Puritos de peso máximo de tres gramos: 25 unidades ([LIVA 36.Tres.a]). -/
  puritos : Nat := 0
  /-- Cigarros puros: 10 unidades ([LIVA 36.Tres.a]). -/
  cigarrosPuros : Nat := 0
  /-- Tabaco para fumar: 50 gramos ([LIVA 36.Tres.a]). -/
  tabacoParaFumarGramos : Nat := 0
  /-- Botellas estándar (hasta un litro) de destiladas de más de 22 grados: una ([LIVA 36.Tres.b]). -/
  destiladasMasDe22GradosBotellas : Nat := 0
  /-- Botellas estándar de destiladas de hasta 22 grados, aperitivos, vinos espumosos y generosos: una
  ([LIVA 36.Tres.b]). -/
  destiladasHasta22GradosBotellas : Nat := 0
  /-- Otros vinos: dos litros en total ([LIVA 36.Tres.b]). -/
  otrosVinosLitros : Nat := 0
  /-- Perfumes: 50 gramos ([LIVA 36.Tres.c]). -/
  perfumesGramos : Nat := 0
  /-- Aguas de tocador: un cuarto de litro u ocho onzas ([LIVA 36.Tres.c]). -/
  aguasDeTocadorCuartosDeLitro : Nat := 0
  /-- Café: 500 gramos ([LIVA 36.Tres.d]). -/
  cafeGramos : Nat := 0
  /-- Extractos y esencias de café: 200 gramos ([LIVA 36.Tres.d]). -/
  extractosDeCafeGramos : Nat := 0
  /-- Té: 100 gramos ([LIVA 36.Tres.e]). -/
  teGramos : Nat := 0
  /-- Extractos y esencias de té: 40 gramos ([LIVA 36.Tres.e]). -/
  extractosDeTeGramos : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 36.Tres] Grupos de mercancías del apartado tres —letra a) labores del tabaco, b) alcoholes y
bebidas alcohólicas, c) perfumes y aguas de tocador, d) café y extractos de café y e) té y extractos de
té— con alguna cantidad en el envío. Son las alternativas que el precepto enumera con «o»: sirve para
la lectura disyuntiva de `Criterios.cantidadesDelArt36SeAcumulan`. -/
def CantidadesDelPequenoEnvio.gruposConCantidad (c : CantidadesDelPequenoEnvio) : Nat :=
  (if 0 < c.cigarrillos + c.puritos + c.cigarrosPuros + c.tabacoParaFumarGramos then 1 else 0) +
    (if 0 < c.destiladasMasDe22GradosBotellas + c.destiladasHasta22GradosBotellas + c.otrosVinosLitros
      then 1 else 0) +
    (if 0 < c.perfumesGramos + c.aguasDeTocadorCuartosDeLitro then 1 else 0) +
    (if 0 < c.cafeGramos + c.extractosDeCafeGramos then 1 else 0) +
    (if 0 < c.teGramos + c.extractosDeTeGramos then 1 else 0)

/-- [LIVA 36.Tres.a] [LIVA 36.Tres.b] [LIVA 36.Tres.c] [LIVA 36.Tres.d] [LIVA 36.Tres.e] Cada cantidad
del apartado tres es un máximo propio: la exención de esas mercancías exige no superar ninguno. Con la
lectura disyuntiva de los «o» del precepto (`Criterios.cantidadesDelArt36SeAcumulan := false`) el envío
no puede acogerse además a más de una de las alternativas enumeradas. -/
def CantidadesDelPequenoEnvio.dentroDeLosLimites (c : CantidadesDelPequenoEnvio)
    (cr : Criterios := {}) : Bool :=
  decide (c.cigarrillos ≤ 50) && decide (c.puritos ≤ 25) && decide (c.cigarrosPuros ≤ 10) &&
    decide (c.tabacoParaFumarGramos ≤ 50) && decide (c.destiladasMasDe22GradosBotellas ≤ 1) &&
    decide (c.destiladasHasta22GradosBotellas ≤ 1) && decide (c.otrosVinosLitros ≤ 2) &&
    decide (c.perfumesGramos ≤ 50) && decide (c.aguasDeTocadorCuartosDeLitro ≤ 1) &&
    decide (c.cafeGramos ≤ 500) && decide (c.extractosDeCafeGramos ≤ 200) &&
    decide (c.teGramos ≤ 100) && decide (c.extractosDeTeGramos ≤ 40) &&
    (cr.cantidadesDelArt36SeAcumulan || decide (c.gruposConCantidad ≤ 1))

/-- [LIVA 36.Tres.a] Cincuenta cigarrillos caben en la franquicia. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites { cigarrillos := 50 } = true := by decide

/-- [LIVA 36.Tres.a] Cincuenta y un cigarrillos no caben. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites { cigarrillos := 51 } = false := by decide

/-- [LIVA 36.Tres.d] Quinientos gramos de café y 100 de té caben a la vez. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    cafeGramos := 500, teGramos := 100 } = true := by decide

/-- [LIVA 36.Tres.d] Doscientos gramos de extractos y esencias de café caben en la franquicia. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    extractosDeCafeGramos := 200 } = true := by decide

/-- [LIVA 36.Tres.d] Doscientos un gramos de extractos y esencias de café ya no caben. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    extractosDeCafeGramos := 201 } = false := by decide

/-- [LIVA 36.Tres.e] Cuarenta gramos de extractos y esencias de té caben en la franquicia. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    extractosDeTeGramos := 40 } = true := by decide

/-- [LIVA 36.Tres.e] Cuarenta y un gramos de extractos y esencias de té ya no caben. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    extractosDeTeGramos := 41 } = false := by decide

/-- [LIVA 36.Tres.d] [LIVA 36.Tres.e] Café, extractos de café, té y extractos de té caben a la vez, cada
uno hasta su propia cantidad. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    cafeGramos := 500, extractosDeCafeGramos := 200, teGramos := 100,
    extractosDeTeGramos := 40 } = true := by decide

/-- [LIVA 36.Tres.c] Un cuarto de litro de agua de tocador cabe y dos no. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites { aguasDeTocadorCuartosDeLitro := 1 } = true :=
  by decide
example : CantidadesDelPequenoEnvio.dentroDeLosLimites { aguasDeTocadorCuartosDeLitro := 2 } = false :=
  by decide

/-- [LIVA 36.Tres] Con la lectura acumulativa de los «o» (la adoptada), cincuenta cigarrillos y dos
litros de vino caben a la vez, cada uno dentro de su cantidad. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    cigarrillos := 50, otrosVinosLitros := 2 } = true := by decide

/-- [LIVA 36.Tres] Con la lectura disyuntiva, el mismo envío mezcla dos de las alternativas del precepto
y no se ampara, aunque cada cantidad esté dentro de su máximo. -/
example : CantidadesDelPequenoEnvio.dentroDeLosLimites {
    cigarrillos := 50, otrosVinosLitros := 2 } { cantidadesDelArt36SeAcumulan := false } = false :=
  by decide

/-- [LIVA 36.Dos] Datos de un pequeño envío sin carácter comercial. -/
structure PequenoEnvio where
  /-- Se remite por un particular a otro particular que se encuentra en el territorio de aplicación
  ([LIVA 36.Uno]). -/
  entreParticulares : Bool := false
  /-- Se importa ocasionalmente ([LIVA 36.Dos.1]). -/
  ocasional : Bool := false
  /-- Comprende exclusivamente bienes de uso personal del destinatario o de su familia sin presunción de
  afectación empresarial ([LIVA 36.Dos.2]). -/
  bienesDeUsoPersonalDelDestinatarioOSuFamilia : Bool := false
  /-- Se envía por el remitente a título gratuito ([LIVA 36.Dos.3]). -/
  remitidoATituloGratuito : Bool := false
  /-- Valor global de los bienes importados ([LIVA 36.Dos.4]). -/
  valorGlobal : Centimos := 0
  /-- Labores de tabaco, alcohol, perfumes, café y té —con sus extractos y esencias— comprendidos en el
  envío ([LIVA 36.Tres]). -/
  consumo : CantidadesDelPequenoEnvio := {}
  deriving Repr, DecidableEq

/-- [LIVA 36.Dos.4] El valor global de los bienes del pequeño envío no puede exceder de 45 euros. -/
def limiteDelPequenoEnvio : Centimos := euros 45

/-- [LIVA 36.Uno] [LIVA 36.Dos] El pequeño envío está exento si va de particular a particular, se
importa ocasionalmente, son bienes de uso personal, se remite gratuitamente y no excede de 45 euros. -/
def PequenoEnvio.exentaB (p : PequenoEnvio) (cr : Criterios := {}) : Bool :=
  p.entreParticulares && p.ocasional && p.bienesDeUsoPersonalDelDestinatarioOSuFamilia &&
    p.remitidoATituloGratuito && decide (p.valorGlobal ≤ limiteDelPequenoEnvio) &&
    p.consumo.dentroDeLosLimites cr

/-- [LIVA 36] Predicado de exención del pequeño envío. -/
def PequenoEnvio.Exenta (p : PequenoEnvio) (cr : Criterios := {}) : Prop := p.exentaB cr = true

instance (p : PequenoEnvio) (cr : Criterios) : Decidable (p.Exenta cr) :=
  inferInstanceAs (Decidable (p.exentaB cr = true))

/-- [LIVA 36.Dos.4] El envío de 45 euros justos está exento. -/
example : (PequenoEnvio.Exenta {
    entreParticulares := true,
    ocasional := true,
    bienesDeUsoPersonalDelDestinatarioOSuFamilia := true,
    remitidoATituloGratuito := true,
    valorGlobal := euros 45 }) := by decide

/-- [LIVA 36.Dos.4] El envío de 45,01 euros no está exento. -/
example : ¬ (PequenoEnvio.Exenta {
    entreParticulares := true,
    ocasional := true,
    bienesDeUsoPersonalDelDestinatarioOSuFamilia := true,
    remitidoATituloGratuito := true,
    valorGlobal := euros 45 + 1 }) := by decide

/-- [LIVA 36.Dos.3] El envío oneroso no es pequeño envío exento. -/
example : ¬ (PequenoEnvio.Exenta {
    entreParticulares := true,
    ocasional := true,
    bienesDeUsoPersonalDelDestinatarioOSuFamilia := true,
    remitidoATituloGratuito := false,
    valorGlobal := euros 20 }) := by decide

/-- [LIVA 36.Dos.4] El umbral de 45 euros es requisito: por encima no hay exención. -/
theorem el_pequeno_envio_no_puede_exceder_de_45_euros (p : PequenoEnvio) (cr : Criterios)
    (h : limiteDelPequenoEnvio < p.valorGlobal) : ¬ p.Exenta cr := by
  intro hx
  have hb : p.exentaB cr = true := hx
  simp [PequenoEnvio.exentaB, Nat.not_le_of_lt h] at hb


/-- [LIVA 36.Tres] Si los bienes exceden de las cantidades señaladas, se excluyen en su totalidad del
beneficio de la exención: no hay exención parcial como la del art. 35.Uno.2.º. -/
theorem el_exceso_excluye_los_bienes_en_su_totalidad (p : PequenoEnvio) (cr : Criterios)
    (h : p.consumo.dentroDeLosLimites cr = false) : ¬ p.Exenta cr := by
  simp [PequenoEnvio.Exenta, PequenoEnvio.exentaB, h]

/-! ## Traslado de la sede de actividad y bienes de producción (arts. 37 a 43) -/

/-- [LIVA 37.Uno] Categorías de bienes del traslado de sede de actividad. -/
inductive CategoriaArt37 where
  /-- Bienes de inversión afectos a la actividad empresarial o profesional ([LIVA 37.Uno]). -/
  | bienesDeInversionAfectosALaActividad
  /-- Medios de transporte que no tienen el carácter de instrumentos de producción o de servicios
  ([LIVA 37.Uno.a]). -/
  | mediosDeTransporteQueNoSonInstrumentosDeProduccion
  /-- Provisiones de toda clase destinadas al consumo humano o a la alimentación de los animales
  ([LIVA 37.Uno.b]). -/
  | provisionesParaConsumoHumanoOAnimal
  /-- Combustibles ([LIVA 37.Uno.c]). -/
  | combustibles
  /-- Existencias de materias primas, productos terminados o semiterminados ([LIVA 37.Uno.d]). -/
  | existenciasDeMateriasPrimasOProductos
  /-- Ganado que esté en posesión de los tratantes de ganado ([LIVA 37.Uno.e]). -/
  | ganadoEnPosesionDeTratantes
  /-- Ganado vivo utilizado en la explotación ganadera que la empresa traslada ([LIVA 37.Uno], párrafo
  tercero). -/
  | ganadoVivoDeLaExplotacionGanadera
  deriving Repr, DecidableEq

/-- [LIVA 37.Uno] La categoría queda amparada por la exención salvo las cinco exclusiones del apartado
uno. -/
def CategoriaArt37.amparada : CategoriaArt37 → Bool
  | .bienesDeInversionAfectosALaActividad => true
  | .ganadoVivoDeLaExplotacionGanadera => true
  | _ => false

/-- [LIVA 37.Uno] Datos de la importación de bienes de inversión por traslado de la sede de actividad.
-/
structure TrasladoDeSede where
  /-- Una empresa de producción o de servicios cesa definitivamente en su actividad en un país tercero
  ([LIVA 37.Uno]). -/
  empresaDeProduccionOServiciosQueCesaDefinitivamente : Bool := false
  /-- Y pasa a desarrollar una actividad similar en el territorio de aplicación del impuesto ([LIVA 37.Uno]). -/
  desarrollaUnaActividadSimilarEnElTAI : Bool := false
  /-- La transferencia se produce con ocasión de una fusión o absorción sin iniciar actividad nueva
  ([LIVA 37.Uno], párrafo segundo). -/
  esFusionOAbsorcionSinActividadNueva : Bool := false
  /-- La actividad en el lugar de procedencia era ganadera ([LIVA 37.Uno], párrafo tercero). -/
  actividadGanaderaEnElLugarDeProcedencia : Bool := false
  /-- Categoría del bien. -/
  categoria : CategoriaArt37 := .bienesDeInversionAfectosALaActividad
  /-- Meses de utilización por la empresa antes del cese en el lugar de procedencia ([LIVA 37.Dos.a]). -/
  mesesDeUtilizacionAntesDelCese : Nat := 0
  /-- Los bienes se destinan a los mismos usos en el territorio de aplicación ([LIVA 37.Dos.b]). -/
  mismosUsosEnElTAI : Bool := false
  /-- Meses transcurridos desde el cese hasta la importación ([LIVA 37.Dos.c]). -/
  mesesDesdeElCeseHastaLaImportacion : Nat := 0
  /-- Los bienes se destinan a una actividad que consiste fundamentalmente en operaciones exentas por
  el art. 20 ([LIVA 37.Dos.d]). -/
  destinadosFundamentalmenteAOperacionesExentasDelArt20 : Bool := false
  /-- Los bienes son adecuados a la naturaleza e importancia de la empresa ([LIVA 37.Dos.e]). -/
  adecuadosALaNaturalezaEImportanciaDeLaEmpresa : Bool := false
  /-- La empresa presenta declaración de alta antes de la importación ([LIVA 37.Dos.f]). -/
  declaracionDeAltaPresentadaAntesDeLaImportacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 37.Uno] [LIVA 37.Dos] La importación está exenta si una empresa de producción o servicios
cesa definitivamente en un tercer país y desarrolla una actividad similar en el territorio de
aplicación —sin que la exención alcance a las fusiones y absorciones sin actividad nueva—, el bien es de
inversión afecto o ganado de la explotación ganadera, y se cumplen los seis requisitos del apartado dos.
-/
def TrasladoDeSede.exentaB (t : TrasladoDeSede) : Bool :=
  t.empresaDeProduccionOServiciosQueCesaDefinitivamente && t.desarrollaUnaActividadSimilarEnElTAI &&
    !t.esFusionOAbsorcionSinActividadNueva &&
    (match t.categoria with
      | .bienesDeInversionAfectosALaActividad => true
      | .ganadoVivoDeLaExplotacionGanadera => t.actividadGanaderaEnElLugarDeProcedencia
      | _ => false) &&
    decide (12 ≤ t.mesesDeUtilizacionAntesDelCese) && t.mismosUsosEnElTAI &&
    decide (t.mesesDesdeElCeseHastaLaImportacion ≤ 12) &&
    !t.destinadosFundamentalmenteAOperacionesExentasDelArt20 &&
    t.adecuadosALaNaturalezaEImportanciaDeLaEmpresa && t.declaracionDeAltaPresentadaAntesDeLaImportacion

/-- [LIVA 37] Predicado de exención del traslado de sede. -/
def TrasladoDeSede.Exenta (t : TrasladoDeSede) : Prop := t.exentaB = true

instance (t : TrasladoDeSede) : Decidable t.Exenta :=
  inferInstanceAs (Decidable (t.exentaB = true))

/-- Un traslado de sede con todos los requisitos del apartado dos. -/
def trasladoDeSedeCompleto : TrasladoDeSede where
  empresaDeProduccionOServiciosQueCesaDefinitivamente := true
  desarrollaUnaActividadSimilarEnElTAI := true
  mesesDeUtilizacionAntesDelCese := 18
  mismosUsosEnElTAI := true
  mesesDesdeElCeseHastaLaImportacion := 6
  adecuadosALaNaturalezaEImportanciaDeLaEmpresa := true
  declaracionDeAltaPresentadaAntesDeLaImportacion := true

/-- [LIVA 37.Uno] [LIVA 37.Dos] El traslado con los seis requisitos está exento. -/
example : trasladoDeSedeCompleto.Exenta := by decide

/-- [LIVA 37.Dos.c] La importación hecha el mes 13 desde el cese no está exenta. -/
example : ¬ (TrasladoDeSede.Exenta {
    trasladoDeSedeCompleto with mesesDesdeElCeseHastaLaImportacion := 13 }) := by decide

/-- [LIVA 37.Uno.c] Los combustibles quedan excluidos de la exención. -/
example : ¬ (TrasladoDeSede.Exenta {
    trasladoDeSedeCompleto with categoria := .combustibles }) := by decide

/-- [LIVA 37.Dos.a] Los bienes han de haberse utilizado doce meses antes del cese. -/
theorem el_traslado_de_sede_exige_doce_meses_de_uso (t : TrasladoDeSede)
    (h : t.mesesDeUtilizacionAntesDelCese < 12) : ¬ t.Exenta := by
  intro hx
  have hb : t.exentaB = true := hx
  have hd : decide (12 ≤ t.mesesDeUtilizacionAntesDelCese) = false := by
    rw [decide_eq_false_iff_not]
    exact Nat.not_le_of_lt h
  simp [TrasladoDeSede.exentaB, hd] at hb

/-- [LIVA 37.Uno] La fusión o absorción sin actividad nueva no se ampara en la exención. -/
theorem la_fusion_sin_actividad_nueva_no_exime (t : TrasladoDeSede)
    (h : t.esFusionOAbsorcionSinActividadNueva = true) : ¬ t.Exenta := by
  simp [TrasladoDeSede.Exenta, TrasladoDeSede.exentaB, h]

/-- [LIVA 38.Dos.1] [LIVA 38.Dos.2] [LIVA 38.Dos.3] Datos de la importación de productos obtenidos en
tierras de un país tercero contiguo. -/
structure ProductosAgricolasContiguos where
  /-- El producto es agrícola, ganadero, hortícola o silvícola de tierras de un país tercero contiguo
  ([LIVA 38.Uno]). -/
  productoAgricolaGanaderoHorticolaoSilvicola : Bool := false
  /-- La sede de la explotación está en el territorio de aplicación, en la proximidad inmediata de ese
  país ([LIVA 38.Uno]). -/
  sedeDeExplotacionEnElTAIEnProximidadInmediata : Bool := false
  /-- Los productos ganaderos proceden de animales criados, adquiridos o importados en las condiciones
  generales de tributación de la Comunidad ([LIVA 38.Dos.1]). -/
  ganaderosDeAnimalesEnCondicionesGeneralesDeTributacion : Bool := false
  /-- El bien es un caballo de raza pura ([LIVA 38.Dos.2]). -/
  esCaballoDeRazaPura : Bool := false
  /-- El caballo tiene seis meses o menos y nació en el país tercero de un animal fecundado en el
  territorio de aplicación y exportado temporalmente para parir ([LIVA 38.Dos.2]). -/
  caballoDeMenosDeSeisMesesNacidoDeAnimalFecundadoEnElTAI : Bool := false
  /-- Se importa por el productor o por persona que actúe en su nombre ([LIVA 38.Dos.3]). -/
  importadoPorElProductorOEnSuNombre : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 38.Uno] [LIVA 38.Dos] La importación está exenta si el producto es de tierras de un país
tercero contiguo, la sede de la explotación está en el territorio de aplicación y se cumplen los
requisitos de los productos ganaderos, de los caballos de raza pura y de la importación por el
productor. -/
def ProductosAgricolasContiguos.exentaB (p : ProductosAgricolasContiguos) : Bool :=
  p.productoAgricolaGanaderoHorticolaoSilvicola && p.sedeDeExplotacionEnElTAIEnProximidadInmediata &&
    p.ganaderosDeAnimalesEnCondicionesGeneralesDeTributacion &&
    (!p.esCaballoDeRazaPura || p.caballoDeMenosDeSeisMesesNacidoDeAnimalFecundadoEnElTAI) &&
    p.importadoPorElProductorOEnSuNombre

/-- [LIVA 38] Predicado de exención de los productos de tierras contiguas. -/
def ProductosAgricolasContiguos.Exenta (p : ProductosAgricolasContiguos) : Prop := p.exentaB = true

instance (p : ProductosAgricolasContiguos) : Decidable p.Exenta :=
  inferInstanceAs (Decidable (p.exentaB = true))

/-- [LIVA 38.Uno] La importación de hortalizas cultivadas en tierras francesas por una explotación de
Girona está exenta. -/
example : (ProductosAgricolasContiguos.Exenta {
    productoAgricolaGanaderoHorticolaoSilvicola := true,
    sedeDeExplotacionEnElTAIEnProximidadInmediata := true,
    ganaderosDeAnimalesEnCondicionesGeneralesDeTributacion := true,
    importadoPorElProductorOEnSuNombre := true }) := by decide

/-- [LIVA 38.Dos.2] El caballo de raza pura de más de seis meses no está exento. -/
example : ¬ (ProductosAgricolasContiguos.Exenta {
    productoAgricolaGanaderoHorticolaoSilvicola := true,
    sedeDeExplotacionEnElTAIEnProximidadInmediata := true,
    ganaderosDeAnimalesEnCondicionesGeneralesDeTributacion := true,
    esCaballoDeRazaPura := true,
    caballoDeMenosDeSeisMesesNacidoDeAnimalFecundadoEnElTAI := false,
    importadoPorElProductorOEnSuNombre := true }) := by decide

/-- [LIVA 38.Dos.3] Sin la importación por el productor o en su nombre no hay exención. -/
theorem sin_el_productor_no_hay_exencion (p : ProductosAgricolasContiguos)
    (h : p.importadoPorElProductorOEnSuNombre = false) : ¬ p.Exenta := by
  simp [ProductosAgricolasContiguos.Exenta, ProductosAgricolasContiguos.exentaB, h]

/-- [LIVA 39.Uno] [LIVA 39.Dos] Datos de la importación de semillas, abonos y productos para el
tratamiento del suelo y de los vegetales. -/
structure SemillasYAbonos where
  /-- Concurre la condición de reciprocidad ([LIVA 39.Uno]). -/
  condicionDeReciprocidad : Bool := false
  /-- Se destinan a la explotación de tierras de la proximidad inmediata de un país tercero, explotadas
  por productores cuya sede está en ese país ([LIVA 39.Uno]). -/
  tierrasDeLaProximidadInmediataDeUnPaisTercero : Bool := false
  /-- Las cantidades no superan las necesarias para la explotación ([LIVA 39.Dos.1]). -/
  cantidadesNoSuperioresALasNecesarias : Bool := false
  /-- Se importan por el productor o por persona que actúe en su nombre ([LIVA 39.Dos.2]). -/
  importadoPorElProductorOEnSuNombre : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 39.Uno] [LIVA 39.Dos] La importación está exenta a condición de reciprocidad, si los productos
se destinan a tierras de la proximidad inmediata de un país tercero explotadas por productores con sede
allí y no se superan las cantidades necesarias. -/
def SemillasYAbonos.exentaB (s : SemillasYAbonos) : Bool :=
  s.condicionDeReciprocidad && s.tierrasDeLaProximidadInmediataDeUnPaisTercero &&
    s.cantidadesNoSuperioresALasNecesarias && s.importadoPorElProductorOEnSuNombre

/-- [LIVA 39] Predicado de exención de las semillas y abonos. -/
def SemillasYAbonos.Exenta (s : SemillasYAbonos) : Prop := s.exentaB = true

instance (s : SemillasYAbonos) : Decidable s.Exenta :=
  inferInstanceAs (Decidable (s.exentaB = true))

/-- [LIVA 39.Uno] La importación de abonos por un agricultor de Girona está exenta con reciprocidad. -/
example : (SemillasYAbonos.Exenta {
    condicionDeReciprocidad := true,
    tierrasDeLaProximidadInmediataDeUnPaisTercero := true,
    cantidadesNoSuperioresALasNecesarias := true,
    importadoPorElProductorOEnSuNombre := true }) := by decide

/-- [LIVA 39.Uno] Sin reciprocidad no hay exención. -/
example : ¬ (SemillasYAbonos.Exenta {
    condicionDeReciprocidad := false,
    tierrasDeLaProximidadInmediataDeUnPaisTercero := true,
    cantidadesNoSuperioresALasNecesarias := true,
    importadoPorElProductorOEnSuNombre := true }) := by decide

/-- [LIVA 39.Uno] La reciprocidad es condición propia de este precepto. -/
theorem sin_reciprocidad_no_hay_exencion (s : SemillasYAbonos)
    (h : s.condicionDeReciprocidad = false) : ¬ s.Exenta := by
  simp [SemillasYAbonos.Exenta, SemillasYAbonos.exentaB, h]

/-- [LIVA 40] Datos de la importación a título gratuito de animales de laboratorio y sustancias
biológicas y químicas destinadas a la investigación. -/
structure AnimalesDeLaboratorio where
  /-- La importación es a título gratuito. -/
  aTituloGratuito : Bool := false
  /-- Los animales están especialmente preparados para ser utilizados en laboratorios o las sustancias
  son biológicas o químicas procedentes de países terceros. -/
  animalesPreparadosOSustanciasBiologicasOQuimicas : Bool := false
  /-- Se importan por establecimientos públicos o servicios dependientes de ellos que tienen por objeto
  esencial la enseñanza o la investigación científica. -/
  establecimientoPublicoDeEnsenanzaOInvestigacion : Bool := false
  /-- Se importan por establecimientos privados dedicados esencialmente a las mismas actividades, previa
  autorización. -/
  establecimientoPrivadoAutorizado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 40] La importación está exenta si es gratuita y la hace un establecimiento público de
enseñanza o investigación o un establecimiento privado autorizado con el mismo objeto, con los límites y
condiciones de la legislación aduanera. -/
def AnimalesDeLaboratorio.exentaB (a : AnimalesDeLaboratorio) : Bool :=
  a.aTituloGratuito && a.animalesPreparadosOSustanciasBiologicasOQuimicas &&
    (a.establecimientoPublicoDeEnsenanzaOInvestigacion || a.establecimientoPrivadoAutorizado)

/-- [LIVA 40] Predicado de exención de los animales de laboratorio. -/
def AnimalesDeLaboratorio.Exenta (a : AnimalesDeLaboratorio) : Prop := a.exentaB = true

instance (a : AnimalesDeLaboratorio) : Decidable a.Exenta :=
  inferInstanceAs (Decidable (a.exentaB = true))

/-- [LIVA 40] La importación gratuita por una universidad pública está exenta. -/
example : (AnimalesDeLaboratorio.Exenta {
    aTituloGratuito := true,
    animalesPreparadosOSustanciasBiologicasOQuimicas := true,
    establecimientoPublicoDeEnsenanzaOInvestigacion := true }) := by decide

/-- [LIVA 40] La importación onerosa no está exenta. -/
example : ¬ (AnimalesDeLaboratorio.Exenta {
    aTituloGratuito := false,
    animalesPreparadosOSustanciasBiologicasOQuimicas := true,
    establecimientoPublicoDeEnsenanzaOInvestigacion := true }) := by decide

/-- [LIVA 40] La gratuidad es requisito del precepto. -/
theorem la_importacion_ha_de_ser_gratuita (a : AnimalesDeLaboratorio)
    (h : a.aTituloGratuito = false) : ¬ a.Exenta := by
  simp [AnimalesDeLaboratorio.Exenta, AnimalesDeLaboratorio.exentaB, h]

/-- [LIVA 41.Tres] Datos de la importación de sustancias terapéuticas de origen humano y de reactivos. -/
structure SustanciasTerapeuticas where
  /-- Se destinan a organismos o laboratorios autorizados por la Administración ([LIVA 41.Tres.1]). -/
  destinadasAOrganismosOLaboratoriosAutorizados : Bool := false
  /-- Se destinan a su utilización exclusiva en fines médicos o científicos, con exclusión de toda
  operación comercial ([LIVA 41.Tres.1]). -/
  usoExclusivoMedicoOCientifico : Bool := false
  /-- Se presentan en recipientes provistos de una etiqueta especial de identificación ([LIVA 41.Tres.2]). -/
  etiquetaEspecialDeIdentificacion : Bool := false
  /-- La naturaleza y destino se acreditan con un certificado de organismo habilitado del país de origen
  ([LIVA 41.Tres.3]). -/
  certificadoDelPaisDeOrigen : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 41.Uno] [LIVA 41.Tres] La importación está exenta si se destina a organismos o laboratorios
autorizados para uso exclusivo médico o científico sin operación comercial, con etiqueta y certificado,
extendiéndose a los embalajes especiales, disolventes y accesorios necesarios. -/
def SustanciasTerapeuticas.exentaB (s : SustanciasTerapeuticas) : Bool :=
  s.destinadasAOrganismosOLaboratoriosAutorizados && s.usoExclusivoMedicoOCientifico &&
    s.etiquetaEspecialDeIdentificacion && s.certificadoDelPaisDeOrigen

/-- [LIVA 41] Predicado de exención de las sustancias terapéuticas. -/
def SustanciasTerapeuticas.Exenta (s : SustanciasTerapeuticas) : Prop := s.exentaB = true

instance (s : SustanciasTerapeuticas) : Decidable s.Exenta :=
  inferInstanceAs (Decidable (s.exentaB = true))

/-- [LIVA 41.Tres] La importación de reactivos por un laboratorio autorizado está exenta con los tres
requisitos. -/
example : (SustanciasTerapeuticas.Exenta {
    destinadasAOrganismosOLaboratoriosAutorizados := true,
    usoExclusivoMedicoOCientifico := true,
    etiquetaEspecialDeIdentificacion := true,
    certificadoDelPaisDeOrigen := true }) := by decide

/-- [LIVA 41.Tres.3] Sin el certificado del país de origen no hay exención. -/
example : ¬ (SustanciasTerapeuticas.Exenta {
    destinadasAOrganismosOLaboratoriosAutorizados := true,
    usoExclusivoMedicoOCientifico := true,
    etiquetaEspecialDeIdentificacion := true,
    certificadoDelPaisDeOrigen := false }) := by decide

/-- [LIVA 41.Tres.1] La exclusión de toda operación comercial es requisito: el uso parcialmente
comercial cierra la exención. -/
theorem el_uso_comercial_excluye_la_exencion (s : SustanciasTerapeuticas)
    (h : s.usoExclusivoMedicoOCientifico = false) : ¬ s.Exenta := by
  simp [SustanciasTerapeuticas.Exenta, SustanciasTerapeuticas.exentaB, h]

/-- [LIVA 42] Datos de la importación de muestras de sustancias referenciadas para el control de calidad
de los medicamentos. -/
structure SustanciasDeReferencia where
  /-- Las muestras están autorizadas por la Organización Mundial de la Salud. -/
  autorizadasPorLaOrganizacionMundialDeLaSalud : Bool := false
  /-- Se destinan al control de calidad de las materias utilizadas para la fabricación de
  medicamentos. -/
  controlDeCalidadDeMateriasParaMedicamentos : Bool := false
  /-- Se importan por entidades autorizadas para recibir dichos envíos con exención. -/
  entidadAutorizadaParaRecibirEnviosConExencion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 42] La importación está exenta si las muestras están autorizadas por la OMS, se destinan al
control de calidad de materias para medicamentos y las importa una entidad autorizada. -/
def SustanciasDeReferencia.exentaB (s : SustanciasDeReferencia) : Bool :=
  s.autorizadasPorLaOrganizacionMundialDeLaSalud && s.controlDeCalidadDeMateriasParaMedicamentos &&
    s.entidadAutorizadaParaRecibirEnviosConExencion

/-- [LIVA 42] Predicado de exención de las sustancias de referencia. -/
def SustanciasDeReferencia.Exenta (s : SustanciasDeReferencia) : Prop := s.exentaB = true

instance (s : SustanciasDeReferencia) : Decidable s.Exenta :=
  inferInstanceAs (Decidable (s.exentaB = true))

/-- [LIVA 42] La importación por una entidad autorizada de muestras de la OMS está exenta. -/
example : (SustanciasDeReferencia.Exenta {
    autorizadasPorLaOrganizacionMundialDeLaSalud := true,
    controlDeCalidadDeMateriasParaMedicamentos := true,
    entidadAutorizadaParaRecibirEnviosConExencion := true }) := by decide

/-- [LIVA 42] Sin autorización de la OMS no hay exención. -/
example : ¬ (SustanciasDeReferencia.Exenta {
    autorizadasPorLaOrganizacionMundialDeLaSalud := false,
    controlDeCalidadDeMateriasParaMedicamentos := true,
    entidadAutorizadaParaRecibirEnviosConExencion := true }) := by decide

/-- [LIVA 42] La autorización de la OMS es un requisito que no puede sustituirse por la del importador.
-/
theorem la_autorizacion_de_la_oms_es_requisito (s : SustanciasDeReferencia)
    (h : s.autorizadasPorLaOrganizacionMundialDeLaSalud = false) : ¬ s.Exenta := by
  simp [SustanciasDeReferencia.Exenta, SustanciasDeReferencia.exentaB, h]

/-- [LIVA 43] Datos de la importación de productos farmacéuticos para competiciones deportivas
internacionales. -/
structure ProductosFarmaceuticosDeportivos where
  /-- Los productos se destinan al uso de las personas o de los animales que participan en competiciones
  deportivas internacionales. -/
  destinadosAParticipantesEnCompeticionesInternacionales : Bool := false
  /-- Las cantidades son apropiadas a sus necesidades durante el tiempo de permanencia en el territorio
  de aplicación. -/
  cantidadesApropiadasALaPermanencia : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 43] La importación está exenta si se destina a quienes participan en competiciones deportivas
internacionales y en cantidades apropiadas a su permanencia. -/
def ProductosFarmaceuticosDeportivos.exentaB (p : ProductosFarmaceuticosDeportivos) : Bool :=
  p.destinadosAParticipantesEnCompeticionesInternacionales && p.cantidadesApropiadasALaPermanencia

/-- [LIVA 43] Predicado de exención de los productos farmacéuticos deportivos. -/
def ProductosFarmaceuticosDeportivos.Exenta (p : ProductosFarmaceuticosDeportivos) : Prop :=
  p.exentaB = true

instance (p : ProductosFarmaceuticosDeportivos) : Decidable p.Exenta :=
  inferInstanceAs (Decidable (p.exentaB = true))

/-- [LIVA 43] Los productos para los participantes en un campeonato internacional están exentos. -/
example : (ProductosFarmaceuticosDeportivos.Exenta {
    destinadosAParticipantesEnCompeticionesInternacionales := true,
    cantidadesApropiadasALaPermanencia := true }) := by decide

/-- [LIVA 43] Las cantidades desproporcionadas no están exentas. -/
example : ¬ (ProductosFarmaceuticosDeportivos.Exenta {
    destinadosAParticipantesEnCompeticionesInternacionales := true,
    cantidadesApropiadasALaPermanencia := false }) := by decide

/-- [LIVA 43] La proporción de la cantidad es requisito del precepto y no una simple cautela. -/
theorem la_cantidad_ha_de_ser_apropiada (p : ProductosFarmaceuticosDeportivos)
    (h : p.cantidadesApropiadasALaPermanencia = false) : ¬ p.Exenta := by
  simp [ProductosFarmaceuticosDeportivos.Exenta, ProductosFarmaceuticosDeportivos.exentaB, h]

/-! ## Organismos caritativos, minusvalía y catástrofes (arts. 44 a 46) -/

/-- [LIVA 44.Uno] Categorías de bienes del artículo 44. -/
inductive CategoriaArt44 where
  /-- Número 1.º: bienes de primera necesidad adquiridos a título gratuito para distribuirlos
  gratuitamente a personas necesitadas. -/
  | bienesDePrimeraNecesidadParaDistribucionGratuita
  /-- Número 2.º: bienes remitidos gratuitamente desde fuera de la Comunidad para colectas de fondos en
  manifestaciones ocasionales de beneficencia. -/
  | bienesParaColectasDeFondosBeneficas
  /-- Número 3.º: materiales de equipamiento y de oficina remitidos gratuitamente para los fines
  caritativos y filantrópicos del organismo. -/
  | materialesDeEquipamientoYOficina
  /-- Letra a) del apartado dos ([LIVA 44.Dos.a]): productos alcohólicos de los códigos NC 22.03 a
  22.08. -/
  | productosAlcoholicos
  /-- Letra b) del apartado dos ([LIVA 44.Dos.b]): tabaco en rama o manufacturado. -/
  | tabaco
  /-- Letra c) del apartado dos ([LIVA 44.Dos.c]): café y té. -/
  | cafeYTe
  /-- Letra d) del apartado dos ([LIVA 44.Dos.d]): vehículos de motor distintos de las ambulancias. -/
  | vehiculosDeMotorDistintosDeAmbulancias
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 44.Uno] [LIVA 44.Dos] Las tres categorías del apartado uno quedan amparadas; las cuatro del
apartado dos, no. -/
def CategoriaArt44.amparada : CategoriaArt44 → Bool
  | .bienesDePrimeraNecesidadParaDistribucionGratuita => true
  | .bienesParaColectasDeFondosBeneficas => true
  | .materialesDeEquipamientoYOficina => true
  | _ => false

/-- [LIVA 44.Uno] Datos de la importación por entidades caritativas o filantrópicas. -/
structure OrganismoCaritativo where
  /-- La importación la realiza una entidad pública u organismo privado autorizado de carácter
  caritativo o filantrópico ([LIVA 44.Uno]). -/
  entidadPublicaUOrganismoPrivadoAutorizado : Bool := false
  /-- Categoría del bien. -/
  categoria : CategoriaArt44 := .otro
  /-- La adquisición o remisión es a título gratuito ([LIVA 44.Uno.1], [LIVA 44.Uno.2], [LIVA 44.Uno.3]). -/
  aTituloGratuito : Bool := false
  /-- Los bienes no constituyen el objeto de una actividad comercial ([LIVA 44.Uno.2], [LIVA 44.Uno.3]). -/
  noObjetoDeActividadComercial : Bool := false
  /-- Los bienes se destinan a distribuirse gratuitamente a personas necesitadas ([LIVA 44.Uno.1]). -/
  distribucionGratuitaAPersonasNecesitadas : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 44.Uno] [LIVA 44.Dos] La importación está exenta si la hace una entidad pública u organismo
privado autorizado de carácter caritativo o filantrópico con una de las tres categorías del apartado uno
a título gratuito, y no alcanza a los alcoholes, el tabaco, el café y el té ni a los vehículos de motor
distintos de las ambulancias. -/
def OrganismoCaritativo.exentaB (o : OrganismoCaritativo) : Bool :=
  o.entidadPublicaUOrganismoPrivadoAutorizado && o.categoria.amparada && o.aTituloGratuito &&
    o.noObjetoDeActividadComercial && o.distribucionGratuitaAPersonasNecesitadas

/-- [LIVA 44] Predicado de exención de la importación caritativa. -/
def OrganismoCaritativo.Exenta (o : OrganismoCaritativo) : Prop := o.exentaB = true

instance (o : OrganismoCaritativo) : Decidable o.Exenta :=
  inferInstanceAs (Decidable (o.exentaB = true))

/-- [LIVA 44.Uno.1] La importación gratuita de alimentos para repartirlos entre personas necesitadas
está exenta. -/
example : (OrganismoCaritativo.Exenta {
    entidadPublicaUOrganismoPrivadoAutorizado := true,
    categoria := .bienesDePrimeraNecesidadParaDistribucionGratuita,
    aTituloGratuito := true,
    noObjetoDeActividadComercial := true,
    distribucionGratuitaAPersonasNecesitadas := true }) := by decide

/-- [LIVA 44.Dos.c] El café y el té no están exentos. -/
example : ¬ (OrganismoCaritativo.Exenta {
    entidadPublicaUOrganismoPrivadoAutorizado := true,
    categoria := .cafeYTe,
    aTituloGratuito := true,
    noObjetoDeActividadComercial := true,
    distribucionGratuitaAPersonasNecesitadas := true }) := by decide

/-- [LIVA 44.Dos.d] Las ambulancias sí están exentas: la exclusión del apartado dos alcanza solo a los
vehículos de motor distintos de ellas. -/
theorem la_ambulancia_no_esta_en_la_exclusion : CategoriaArt44.amparada .otro = false := by decide

/-- [LIVA 44.Dos] Ninguna categoría del apartado dos está amparada. -/
theorem las_categorias_del_apartado_dos_no_estan_amparadas (c : CategoriaArt44)
    (h : c = .productosAlcoholicos ∨ c = .tabaco ∨ c = .cafeYTe ∨
      c = .vehiculosDeMotorDistintosDeAmbulancias) : c.amparada = false := by
  rcases h with h | h | h | h <;> simp [h, CategoriaArt44.amparada]

/-- [LIVA 44.Tres] Los bienes no pueden destinarse a fines distintos sin comunicarlo previamente a la
Administración, salvo el préstamo, arrendamiento o cesión a otros organismos que cumplan los requisitos.
-/
def OrganismoCaritativo.conservaLaExencion (o : OrganismoCaritativo) (hayDestinoDistinto : Bool)
    (cesionAOrganismoQueCumpleLosRequisitos : Bool) : Bool :=
  o.exentaB && (!hayDestinoDistinto || cesionAOrganismoQueCumpleLosRequisitos)

/-- [LIVA 44.Tres] El destino distinto sin comunicación previa ni cesión a otro organismo que cumpla los
requisitos hace exigible el impuesto. -/
theorem el_destino_distinto_no_comunicado_hace_exigible_el_impuesto (o : OrganismoCaritativo) :
    o.conservaLaExencion true false = false := by
  simp [OrganismoCaritativo.conservaLaExencion]

/-- [LIVA 44.Tres] El préstamo o cesión a otro organismo que cumpla los requisitos no hace perder la
exención. -/
theorem la_cesion_a_otro_organismo_conserva_la_exencion (o : OrganismoCaritativo) :
    o.conservaLaExencion true true = o.exentaB := by
  simp [OrganismoCaritativo.conservaLaExencion]

/-- [LIVA 45.Uno] Datos de la importación de bienes en beneficio de personas con minusvalía. -/
structure PersonasConMinusvalia where
  /-- Los bienes están especialmente concebidos para la educación, el empleo o la promoción social de
  las personas con minusvalía. -/
  especialmenteConcebidosParaEducacionEmpleoOPromocionSocial : Bool := false
  /-- Los importa una institución u organismo debidamente autorizado cuya actividad principal es la
  educación o asistencia a esas personas. -/
  institucionAutorizadaDeEducacionOAsistencia : Bool := false
  /-- Se remiten gratuitamente y sin fines comerciales a esas instituciones u organismos. -/
  remitidosGratuitamenteYSinFinesComerciales : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 45.Uno] [LIVA 45.Dos] La importación está exenta si los bienes están especialmente concebidos
para las personas con minusvalía y los remiten gratuitamente y sin fines comerciales a instituciones
autorizadas de educación o asistencia; el préstamo, alquiler o cesión sin ánimo lucrativo a los
beneficiarios no hace perder la exención. -/
def PersonasConMinusvalia.exentaB (p : PersonasConMinusvalia) : Bool :=
  p.especialmenteConcebidosParaEducacionEmpleoOPromocionSocial && p.institucionAutorizadaDeEducacionOAsistencia &&
    p.remitidosGratuitamenteYSinFinesComerciales

/-- [LIVA 45] Predicado de exención de los bienes para personas con minusvalía. -/
def PersonasConMinusvalia.Exenta (p : PersonasConMinusvalia) : Prop := p.exentaB = true

instance (p : PersonasConMinusvalia) : Decidable p.Exenta :=
  inferInstanceAs (Decidable (p.exentaB = true))

/-- [LIVA 45.Uno] La importación gratuita de sillas de ruedas para una asociación autorizada está exenta.
-/
example : (PersonasConMinusvalia.Exenta {
    especialmenteConcebidosParaEducacionEmpleoOPromocionSocial := true,
    institucionAutorizadaDeEducacionOAsistencia := true,
    remitidosGratuitamenteYSinFinesComerciales := true }) := by decide

/-- [LIVA 45.Uno] La importación onerosa con fines comerciales no está exenta. -/
example : ¬ (PersonasConMinusvalia.Exenta {
    especialmenteConcebidosParaEducacionEmpleoOPromocionSocial := true,
    institucionAutorizadaDeEducacionOAsistencia := true,
    remitidosGratuitamenteYSinFinesComerciales := false }) := by decide

/-- [LIVA 45.Uno] La institución ha de estar debidamente autorizada: la caridad del importador no
sustituye la autorización. -/
theorem la_institucion_ha_de_estar_autorizada (p : PersonasConMinusvalia)
    (h : p.institucionAutorizadaDeEducacionOAsistencia = false) : ¬ p.Exenta := by
  simp [PersonasConMinusvalia.Exenta, PersonasConMinusvalia.exentaB, h]

/-- [LIVA 46.Uno.1] [LIVA 46.Uno.2] Fines de los bienes importados en beneficio de las víctimas de
catástrofes. -/
inductive FinDeLosBienesArt46 where
  /-- Número 1.º: distribución gratuita a las víctimas de catástrofes que afecten al territorio de
  aplicación. -/
  | distribucionGratuitaALasVictimas
  /-- Número 2.º: cesión de uso gratuita a las víctimas, manteniendo el organismo la propiedad. -/
  | cesionDeUsoGratuitaManteniendoLaPropiedad
  /-- Bienes destinados a la reconstrucción de las zonas siniestradas, excluidos por el apartado tres. -/
  | reconstruccionDeZonasSiniestradas
  deriving Repr, DecidableEq

/-- [LIMA 46.Tres] Categoría no excluida por el apartado tres. -/
def FinDeLosBienesArt46.amparado : FinDeLosBienesArt46 → Bool
  | .reconstruccionDeZonasSiniestradas => false
  | _ => true

/-- [LIVA 46.Uno] Datos de la importación en beneficio de las víctimas de catástrofes. -/
structure VictimasDeCatastrofes where
  /-- La importación la realiza una entidad pública u organismo privado autorizado de carácter
  caritativo o filantrópico ([LIVA 46.Uno]). -/
  entidadPublicaUOrganismoPrivadoAutorizadoCaritativoOFilantropico : Bool := false
  /-- Fin al que se destinan los bienes ([LIVA 46.Uno]). -/
  fin : FinDeLosBienesArt46 := .distribucionGratuitaALasVictimas
  /-- La importación la realiza una unidad de socorro para atender sus necesidades durante su
  intervención ([LIVA 46.Dos]). -/
  unidadDeSocorroDuranteSuIntervencion : Bool := false
  /-- Se ha concedido la previa autorización de la Comisión ([LIVA 46.Cuatro]). -/
  autorizacionPreviaDeLaComision : Bool := false
  /-- El importador presta garantía suficiente para la suspensión provisional del pago ([LIVA 46.Cuatro]). -/
  garantiaSuficienteParaLaSuspensionProvisional : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 46.Uno] [LIVA 46.Dos] [LIVA 46.Tres] [LIVA 46.Cuatro] La importación está exenta si la hacen
una entidad pública u organismo autorizado de carácter caritativo o una unidad de socorro, se destina a
la distribución o cesión gratuita a las víctimas —no a la reconstrucción de las zonas siniestradas— y
media autorización previa de la Comisión o garantía suficiente para la suspensión provisional. -/
def VictimasDeCatastrofes.exentaB (v : VictimasDeCatastrofes) : Bool :=
  (v.entidadPublicaUOrganismoPrivadoAutorizadoCaritativoOFilantropico ||
      v.unidadDeSocorroDuranteSuIntervencion) &&
    v.fin.amparado &&
    (v.autorizacionPreviaDeLaComision || v.garantiaSuficienteParaLaSuspensionProvisional)

/-- [LIVA 46] Predicado de exención de las importaciones para víctimas de catástrofes. -/
def VictimasDeCatastrofes.Exenta (v : VictimasDeCatastrofes) : Prop := v.exentaB = true

instance (v : VictimasDeCatastrofes) : Decidable v.Exenta :=
  inferInstanceAs (Decidable (v.exentaB = true))

/-- [LIVA 46.Uno.1] La importación autorizada para distribuir gratuitamente entre las víctimas está
exenta. -/
example : (VictimasDeCatastrofes.Exenta {
    entidadPublicaUOrganismoPrivadoAutorizadoCaritativoOFilantropico := true,
    autorizacionPreviaDeLaComision := true }) := by decide

/-- [LIVA 46.Tres] Los materiales para reconstruir las zonas siniestradas están excluidos. -/
example : ¬ (VictimasDeCatastrofes.Exenta {
    entidadPublicaUOrganismoPrivadoAutorizadoCaritativoOFilantropico := true,
    fin := .reconstruccionDeZonasSiniestradas,
    autorizacionPreviaDeLaComision := true }) := by decide

/-- [LIVA 46.Cuatro] Sin autorización de la Comisión hace falta garantía suficiente para la suspensión
provisional: sin ninguna de las dos no hay exención. -/
theorem sin_autorizacion_ni_garantia_no_hay_exencion (v : VictimasDeCatastrofes)
    (ha : v.autorizacionPreviaDeLaComision = false)
    (hg : v.garantiaSuficienteParaLaSuspensionProvisional = false) : ¬ v.Exenta := by
  simp [VictimasDeCatastrofes.Exenta, VictimasDeCatastrofes.exentaB, ha, hg]

/-! ## Relaciones internacionales y promoción comercial (arts. 47 a 49) -/

/-- [LIVA 47.1] a [LIVA 47.7] Categorías de bienes importados en el marco de ciertas relaciones
internacionales. -/
inductive CategoriaArt47 where
  /-- Número 1.º: condecoraciones concedidas por las autoridades de un país tercero a residentes en el
  territorio de aplicación. -/
  | condecoraciones
  /-- Número 2.º: copas, medallas y objetos similares de carácter esencialmente simbólico concedidos en
  un país tercero en homenaje o en reconocimiento de méritos, importados por los propios interesados. -/
  | copasMedallasYObjetosSimilares
  /-- Número 3.º ([LIVA 47.3]): bienes del número anterior ofrecidos gratuitamente por autoridades o
  personas de un país tercero para entregarlos en el territorio de aplicación. -/
  | bienesOfrecidosGratuitamentePorAutoridadesExtranjeras
  /-- Número 4.º ([LIVA 47.4]): recompensas, trofeos, recuerdos de carácter simbólico y escaso valor
  para distribuir gratuitamente con ocasión de congresos o reuniones internacionales. -/
  | recompensasYTrofeosParaCongresos
  /-- Número 5.º: obsequios ocasionales a autoridades o recibidos de ellas en visitas oficiales. -/
  | obsequiosOcasionales
  /-- Número 6.º ([LIVA 47.6]): bienes donados a los Reyes de España. -/
  | bienesDonadosALosReyesDeEspana
  /-- Número 7.º: bienes destinados a ser utilizados o consumidos por los Jefes de Estado extranjeros
  durante su permanencia oficial, a condición de reciprocidad. -/
  | bienesDeLosJefesDeEstadoExtranjeros
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 47] Datos de la importación desprovista de carácter comercial del artículo 47. -/
structure RelacionesInternacionales where
  /-- La importación está desprovista de carácter comercial ([LIVA 47]). -/
  desprovistaDeCaracterComercial : Bool := false
  /-- Categoría del bien. -/
  categoria : CategoriaArt47 := .otro
  /-- La importan los propios interesados ([LIVA 47.2]). -/
  importadaPorLosPropiosInteresados : Bool := false
  /-- Concurre la condición de reciprocidad ([LIVA 47.7]). -/
  condicionDeReciprocidad : Bool := false
  /-- Tratándose del número 5.º, el bien es alcohol o tabaco, excluidos por el propio número. -/
  esAlcoholOTabaco : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 47] La importación está exenta si no tiene carácter comercial y el bien corresponde a una de
las siete categorías del precepto, con la exigencia de importación por los propios interesados en el
número 2.º, la reciprocidad del número 7.º y la exclusión de alcoholes y tabaco del número 5.º. -/
def RelacionesInternacionales.exentaB (r : RelacionesInternacionales) : Bool :=
  r.desprovistaDeCaracterComercial &&
    (match r.categoria with
      | .condecoraciones => true
      | .copasMedallasYObjetosSimilares => r.importadaPorLosPropiosInteresados
      | .bienesOfrecidosGratuitamentePorAutoridadesExtranjeras => true
      | .recompensasYTrofeosParaCongresos => true
      | .obsequiosOcasionales => !r.esAlcoholOTabaco
      | .bienesDonadosALosReyesDeEspana => true
      | .bienesDeLosJefesDeEstadoExtranjeros => r.condicionDeReciprocidad
      | .otro => false)

/-- [LIVA 47] Predicado de exención de la importación del artículo 47. -/
def RelacionesInternacionales.Exenta (r : RelacionesInternacionales) : Prop := r.exentaB = true

instance (r : RelacionesInternacionales) : Decidable r.Exenta :=
  inferInstanceAs (Decidable (r.exentaB = true))

/-- [LIVA 47.1] La importación de una condecoración extranjera está exenta. -/
example : (RelacionesInternacionales.Exenta {
    desprovistaDeCaracterComercial := true,
    categoria := .condecoraciones }) := by decide

/-- [LIVA 47.5] Los obsequios consistentes en alcohol o tabaco están excluidos. -/
example : ¬ (RelacionesInternacionales.Exenta {
    desprovistaDeCaracterComercial := true,
    categoria := .obsequiosOcasionales,
    esAlcoholOTabaco := true }) := by decide

/-- [LIVA 47.7] Los bienes de los Jefes de Estado extranjeros exigen reciprocidad. -/
example : ¬ (RelacionesInternacionales.Exenta {
    desprovistaDeCaracterComercial := true,
    categoria := .bienesDeLosJefesDeEstadoExtranjeros,
    condicionDeReciprocidad := false }) := by decide

/-- [LIVA 47] Sin el requisito de que la importación esté desprovista de carácter comercial no hay
exención en ninguna de las siete categorías. -/
theorem la_importacion_ha_de_carecer_de_caracter_comercial (r : RelacionesInternacionales)
    (h : r.desprovistaDeCaracterComercial = false) : ¬ r.Exenta := by
  simp [RelacionesInternacionales.Exenta, RelacionesInternacionales.exentaB, h]

/-- [LIVA 47.2] Las copas y medallas han de importarse por los propios interesados. -/
theorem las_copas_han_de_importarlas_los_interesados (r : RelacionesInternacionales)
    (hc : r.categoria = .copasMedallasYObjetosSimilares)
    (h : r.importadaPorLosPropiosInteresados = false) : ¬ r.Exenta := by
  simp [RelacionesInternacionales.Exenta, RelacionesInternacionales.exentaB, hc, h]

/-- [LIVA 48.Uno] Categorías de bienes importados con fines de promoción comercial o para exposiciones.
-/
inductive CategoriaArt48 where
  /-- Número 1.º: muestras de mercancías sin valor comercial estimable. -/
  | muestrasSinValorComercialEstimable
  /-- Número 2.º: impresos de carácter publicitario. -/
  | impresosPublicitarios
  /-- Número 3.º: objetos de carácter publicitario sin valor comercial intrínseco. -/
  | objetosPublicitariosSinValorIntrinseco
  /-- Número 4.º, letra a) ([LIVA 48.Uno.4.a]): pequeñas muestras representativas distribuidas en la
  exposición, con los requisitos de las letras a') a f') ([LIVA 48.Uno.4.a.a'] a [LIVA 48.Uno.4.a.f']). -/
  | pequenasMuestrasDeLaExposicion
  /-- Número 4.º, letra b) ([LIVA 48.Uno.4.b]): bienes para demostraciones o para el funcionamiento de
  máquinas, con los requisitos de las letras a') y b') ([LIVA 48.Uno.4.b.a'], [LIVA 48.Uno.4.b.b']). -/
  | bienesParaDemostraciones
  /-- Número 4.º, letra c) ([LIVA 48.Uno.4.c]): materiales de escaso valor para los pabellones. -/
  | materialesDeEscasoValorParaPabellones
  /-- Número 4.º, letra d) ([LIVA 48.Uno.4.d]): impresos, catálogos y carteles de la exposición, con los
  requisitos de las letras a') y b') ([LIVA 48.Uno.4.d.a'], [LIVA 48.Uno.4.d.b']). -/
  | impresosDeLaExposicion
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 48.Uno] [LIVA 48.Tres] Datos de la importación de bienes con fines de promoción comercial. -/
structure PromocionComercial where
  /-- Categoría del bien. -/
  categoria : CategoriaArt48 := .otro
  /-- Los bienes se destinan a una exposición o manifestación similar de las del apartado tres. -/
  esExposicionOManifestacionSimilar : Bool := false
  /-- La manifestación se organiza con carácter privado en almacenes o locales comerciales utilizados
  para la venta de mercancías ([LIVA 48.Tres], párrafo segundo). -/
  organizadaConCaracterPrivadoEnLocalComercial : Bool := false
  /-- El impreso lleva de forma visible el nombre del empresario o profesional ([LIVA 48.Uno.2.a]). -/
  nombreDelEmpresarioVisible : Bool := false
  /-- Peso bruto total del envío de impresos, en gramos ([LIVA 48.Uno.2.b]). -/
  pesoBrutoDelEnvioEnGramos : Nat := 0
  /-- El envío agrupa impresos de un mismo remitente a un mismo destinatario ([LIVA 48.Uno.2.c]). -/
  envioAgrupadoDelMismoRemitenteAlMismoDestinatario : Bool := false
  /-- Los objetos publicitarios se remiten gratuitamente por el proveedor al cliente sin otra finalidad
  económica ([LIVA 48.Uno.3]). -/
  remitidoGratuitamentePorElProveedorSinOtraFinalidad : Bool := false
  /-- Los bienes se distribuyen gratuitamente al público durante la manifestación ([LIVA 48.Uno.4.a.b']). -/
  distribuidoGratuitamenteDuranteLaManifestacion : Bool := false
  /-- Los bienes se consumen o destruyen en el curso de la manifestación ([LIVA 48.Uno.4.b.a']). -/
  consumidoODestruidoEnLaManifestacion : Bool := false
  /-- El valor global y la cantidad son proporcionados a la manifestación ([LIVA 48.Uno.4]). -/
  valorYcantidadProporcionadosALaManifestacion : Bool := false
  /-- Los bienes se destinan exclusivamente a distribuirse gratuitamente en el lugar de la
  manifestación ([LIVA 48.Uno.4.d.a']). -/
  destinadoExclusivamenteADistribucionGratuitaEnElLugar : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 48.Uno] [LIVA 48.Dos] [LIVA 48.Tres] La importación está exenta en las siete modalidades del
apartado uno con sus requisitos propios —nombre visible y un kilogramo como máximo en los impresos
publicitarios, gratuidad en los objetos publicitarios, distribución, consumo o proporción en los bienes
de exposición—, siempre que la manifestación no se organice con carácter privado en un local comercial y
sin que la exención alcance a las bebidas alcohólicas, el tabaco, los combustibles ni los carburantes.
-/
def PromocionComercial.exentaB (p : PromocionComercial) : Bool :=
  match p.categoria with
    | .muestrasSinValorComercialEstimable => true
    | .impresosPublicitarios =>
      p.nombreDelEmpresarioVisible && decide (p.pesoBrutoDelEnvioEnGramos ≤ 1000) &&
        !p.envioAgrupadoDelMismoRemitenteAlMismoDestinatario
    | .objetosPublicitariosSinValorIntrinseco => p.remitidoGratuitamentePorElProveedorSinOtraFinalidad
    | .pequenasMuestrasDeLaExposicion =>
      p.esExposicionOManifestacionSimilar && !p.organizadaConCaracterPrivadoEnLocalComercial &&
        p.distribuidoGratuitamenteDuranteLaManifestacion &&
        p.valorYcantidadProporcionadosALaManifestacion
    | .bienesParaDemostraciones =>
      p.esExposicionOManifestacionSimilar && !p.organizadaConCaracterPrivadoEnLocalComercial &&
        p.consumidoODestruidoEnLaManifestacion &&
        p.valorYcantidadProporcionadosALaManifestacion
    | .materialesDeEscasoValorParaPabellones =>
      p.esExposicionOManifestacionSimilar && !p.organizadaConCaracterPrivadoEnLocalComercial
    | .impresosDeLaExposicion =>
      p.esExposicionOManifestacionSimilar && !p.organizadaConCaracterPrivadoEnLocalComercial &&
        p.destinadoExclusivamenteADistribucionGratuitaEnElLugar &&
        p.valorYcantidadProporcionadosALaManifestacion
    | .otro => false

/-- [LIVA 48] Predicado de exención de la importación con fines de promoción comercial. -/
def PromocionComercial.Exenta (p : PromocionComercial) : Prop := p.exentaB = true

instance (p : PromocionComercial) : Decidable p.Exenta :=
  inferInstanceAs (Decidable (p.exentaB = true))

/-- [LIVA 48.Uno.1] Las muestras sin valor comercial estimable están exentas. -/
example : (PromocionComercial.Exenta { categoria := .muestrasSinValorComercialEstimable }) := by decide

/-- [LIVA 48.Uno.2.b] El envío de impresos de un kilogramo justo está exento. -/
example : (PromocionComercial.Exenta {
    categoria := .impresosPublicitarios,
    nombreDelEmpresarioVisible := true,
    pesoBrutoDelEnvioEnGramos := 1000 }) := by decide

/-- [LIVA 48.Uno.2.b] El envío de 1.001 gramos no lo está. -/
example : ¬ (PromocionComercial.Exenta {
    categoria := .impresosPublicitarios,
    nombreDelEmpresarioVisible := true,
    pesoBrutoDelEnvioEnGramos := 1001 }) := by decide

/-- [LIVA 48.Uno.2.c] El envío agrupado del mismo remitente al mismo destinatario queda fuera. -/
example : ¬ (PromocionComercial.Exenta {
    categoria := .impresosPublicitarios,
    nombreDelEmpresarioVisible := true,
    pesoBrutoDelEnvioEnGramos := 500,
    envioAgrupadoDelMismoRemitenteAlMismoDestinatario := true }) := by decide

/-- [LIVA 48.Tres] Las exposiciones organizadas con carácter privado en locales comerciales de venta no
se amparan: la pequeña muestra deja de estar exenta. -/
theorem la_exposicion_privada_en_local_comercial_no_se_ampara (p : PromocionComercial)
    (hc : p.categoria = .pequenasMuestrasDeLaExposicion)
    (h : p.organizadaConCaracterPrivadoEnLocalComercial = true) : ¬ p.Exenta := by
  simp [PromocionComercial.Exenta, PromocionComercial.exentaB, hc, h]

/-- [LIVA 48.Dos] Las bebidas alcohólicas, el tabaco, los combustibles y los carburantes no se amparan en
el artículo: se modelan como una categoría no exenta. -/
theorem los_combustibles_no_se_amparan : PromocionComercial.exentaB { categoria := .otro } = false := by
  decide

/-- [LIVA 49.Uno] [LIVA 49.Dos] Datos de la importación de bienes para exámenes, análisis o ensayos. -/
structure ExamenAnalisisEnsayo where
  /-- Los bienes se destinan a exámenes, análisis o ensayos para determinar su composición, calidad u
  otras características técnicas con fines de información o de investigación industrial o comercial
  ([LIVA 49.Uno]). -/
  destinadosAExamenAnalisisOEnsayo : Bool := false
  /-- Los exámenes constituyen en sí mismos operaciones de promoción comercial ([LIVA 49.Uno], párrafo
  segundo). -/
  elExamenEsPromocionComercial : Bool := false
  /-- La cantidad es la estrictamente necesaria para los objetivos indicados ([LIVA 49.Dos]). -/
  cantidadEstrictamenteNecesaria : Bool := false
  /-- Los bienes se consumen o destruyen totalmente en el curso de las operaciones ([LIVA 49.Dos]). -/
  consumidosODestruidosTotalmente : Bool := false
  /-- Los productos restantes se destruyen, se convierten en bienes sin valor comercial, se abandonan en
  favor del Estado o se reexportan con autorización de la Administración ([LIVA 49.Dos]). -/
  productosRestantesConAutorizacionDestruidosOReexportados : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 49.Uno] [LIVA 49.Dos] La importación está exenta si los bienes se destinan a exámenes que no
sean promoción comercial, en la cantidad estrictamente necesaria, y se consumen o destruyen en su
totalidad, salvo que los restantes se destruyan, conviertan, abandonen o reexporten con autorización. -/
def ExamenAnalisisEnsayo.exentaB (e : ExamenAnalisisEnsayo) : Bool :=
  e.destinadosAExamenAnalisisOEnsayo && !e.elExamenEsPromocionComercial && e.cantidadEstrictamenteNecesaria &&
    (e.consumidosODestruidosTotalmente || e.productosRestantesConAutorizacionDestruidosOReexportados)

/-- [LIVA 49] Predicado de exención de los bienes para exámenes, análisis o ensayos. -/
def ExamenAnalisisEnsayo.Exenta (e : ExamenAnalisisEnsayo) : Prop := e.exentaB = true

instance (e : ExamenAnalisisEnsayo) : Decidable e.Exenta :=
  inferInstanceAs (Decidable (e.exentaB = true))

/-- [LIVA 49.Dos] El ensayo con consumo total de la muestra está exento. -/
example : (ExamenAnalisisEnsayo.Exenta {
    destinadosAExamenAnalisisOEnsayo := true,
    cantidadEstrictamenteNecesaria := true,
    consumidosODestruidosTotalmente := true }) := by decide

/-- [LIVA 49.Uno] El ensayo que en realidad es promoción comercial no está exento. -/
example : ¬ (ExamenAnalisisEnsayo.Exenta {
    destinadosAExamenAnalisisOEnsayo := true,
    elExamenEsPromocionComercial := true,
    cantidadEstrictamenteNecesaria := true,
    consumidosODestruidosTotalmente := true }) := by decide

/-- [LIVA 49.Dos] Los productos restantes sin autorización para destruirlos, convertirlos o
reexportarlos quedan sujetos al impuesto. -/
theorem los_restos_sin_autorizacion_quedan_sujetos (e : ExamenAnalisisEnsayo)
    (hc : e.consumidosODestruidosTotalmente = false)
    (hr : e.productosRestantesConAutorizacionDestruidosOReexportados = false) : ¬ e.Exenta := by
  simp [ExamenAnalisisEnsayo.Exenta, ExamenAnalisisEnsayo.exentaB, hc, hr]

/-- [LIVA 50] La importación de marcas, modelos o diseños y de los expedientes de solicitud de derechos
de propiedad intelectual o industrial destinados a los organismos competentes para tramitarlos está
exenta. -/
def marcasYExpedientesExentos (esMarcaModeloODisenoOExpediente : Bool)
    (destinadoAlOrganismoCompetenteParaTramitarlo : Bool) : Bool :=
  esMarcaModeloODisenoOExpediente && destinadoAlOrganismoCompetenteParaTramitarlo

example : marcasYExpedientesExentos true true = true := by decide
example : marcasYExpedientesExentos true false = false := by decide

/-- [LIVA 50] El expediente dirigido a otro destinatario no está exento. -/
theorem el_expediente_ha_de_ir_al_organismo_competente (b : Bool) :
    marcasYExpedientesExentos b false = false := by
  simp [marcasYExpedientesExentos]

/-! ## Documentos turísticos y documentos diversos (arts. 51 y 52) -/

/-- [LIVA 51.1] [LIVA 51.2] [LIVA 51.3] Categorías de documentos de carácter turístico. -/
inductive CategoriaArt51 where
  /-- Número 1.º: documentos para distribuirse gratuitamente con fines de propaganda sobre viajes a
  lugares situados fuera de la Comunidad. -/
  | propagandaDeViajesFueraDeLaComunidad
  /-- Número 2.º: listas o anuarios de hoteles extranjeros y guías de servicios de transporte explotados
  fuera de la Comunidad, publicados o patrocinados por organismos oficiales de turismo. -/
  | listasDeHotelesYGuiasDeTransporte
  /-- Número 3.º: material técnico enviado a los representantes acreditados o corresponsales de
  organismos oficiales nacionales de turismo. -/
  | materialTecnicoALosRepresentantesDeTurismo
  deriving Repr, DecidableEq

/-- [LIVA 51.1] [LIVA 51.2] Datos de los documentos de carácter turístico. -/
structure DocumentosTuristicos where
  /-- Categoría del documento. -/
  categoria : CategoriaArt51 := .propagandaDeViajesFueraDeLaComunidad
  /-- Porcentaje de publicidad comercial privada que contienen ([LIVA 51.1], [LIVA 51.2]). -/
  porcentajeDePublicidadComercialPrivada : Nat := 0
  /-- Se destinan a su distribución gratuita ([LIVA 51.1], [LIVA 51.2]). -/
  destinadosADistribucionGratuita : Bool := false
  /-- Su finalidad de propaganda de carácter general es evidente ([LIVA 51.1]). -/
  finalidadDePropagandaGeneralEvidente : Bool := false
  /-- Están publicados por organismos oficiales de turismo o bajo su patrocinio ([LIVA 51.2]). -/
  publicadosOPatrocinadosPorOrganismosOficialesDeTurismo : Bool := false
  /-- El material técnico no se destina a su distribución ([LIVA 51.3]). -/
  noDestinadoADistribucion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 51.1] [LIVA 51.2] [LIVA 51.3] La importación está exenta si el documento es de una de las tres
categorías del precepto, no contiene más del 25 por 100 de publicidad comercial privada en los números
1.º y 2.º y cumple el requisito de distribución o de no distribución que cada número impone. -/
def DocumentosTuristicos.exentaB (d : DocumentosTuristicos) : Bool :=
  match d.categoria with
    | .propagandaDeViajesFueraDeLaComunidad =>
      decide (d.porcentajeDePublicidadComercialPrivada ≤ 25) && d.destinadosADistribucionGratuita &&
        d.finalidadDePropagandaGeneralEvidente
    | .listasDeHotelesYGuiasDeTransporte =>
      decide (d.porcentajeDePublicidadComercialPrivada ≤ 25) && d.destinadosADistribucionGratuita &&
        d.publicadosOPatrocinadosPorOrganismosOficialesDeTurismo
    | .materialTecnicoALosRepresentantesDeTurismo => d.noDestinadoADistribucion

/-- [LIVA 51] Predicado de exención de los documentos turísticos. -/
def DocumentosTuristicos.Exenta (d : DocumentosTuristicos) : Prop := d.exentaB = true

instance (d : DocumentosTuristicos) : Decidable d.Exenta :=
  inferInstanceAs (Decidable (d.exentaB = true))

/-- [LIVA 51.1] El folleto con un 25 por 100 de publicidad privada está exento. -/
example : (DocumentosTuristicos.Exenta {
    porcentajeDePublicidadComercialPrivada := 25,
    destinadosADistribucionGratuita := true,
    finalidadDePropagandaGeneralEvidente := true }) := by decide

/-- [LIVA 51.1] El folleto con un 26 por 100 de publicidad privada no está exento. -/
example : ¬ (DocumentosTuristicos.Exenta {
    porcentajeDePublicidadComercialPrivada := 26,
    destinadosADistribucionGratuita := true,
    finalidadDePropagandaGeneralEvidente := true }) := by decide

/-- [LIVA 51.3] El material técnico para los corresponsales de turismo está exento y no se le exige
distribución gratuita, sino todo lo contrario. -/
theorem el_material_tecnico_no_se_distribuye :
    DocumentosTuristicos.exentaB {
      categoria := .materialTecnicoALosRepresentantesDeTurismo, noDestinadoADistribucion := true } = true :=
  by decide

/-- [LIVA 51.1] El límite del 25 por 100 de publicidad es requisito de los dos primeros números. -/
theorem el_limite_de_publicidad_es_del_25_por_100 (d : DocumentosTuristicos)
    (hc : d.categoria = .propagandaDeViajesFueraDeLaComunidad)
    (h : 25 < d.porcentajeDePublicidadComercialPrivada) : ¬ d.Exenta := by
  intro hx
  have hb : d.exentaB = true := hx
  simp [DocumentosTuristicos.exentaB, hc, Nat.not_le_of_lt h] at hb

/-- [LIVA 52.1] a [LIVA 52.17] Categorías de documentos del artículo 52. -/
inductive CategoriaArt52 where
  /-- Número 1.º ([LIVA 52.1]): documentos enviados gratuitamente a las entidades públicas. -/
  | documentosAEntidadesPublicas
  /-- Número 2.º ([LIVA 52.2]): publicaciones de gobiernos de terceros países y de organismos oficiales
  internacionales para su distribución gratuita. -/
  | publicacionesDeGobiernosYOrganismosInternacionales
  /-- Número 3.º ([LIVA 52.3]): papeletas de voto para elecciones convocadas fuera del territorio de
  aplicación. -/
  | papeletasDeVoto
  /-- Número 4.º ([LIVA 52.4]): objetos destinados a servir de prueba ante juzgados, tribunales u otras
  instancias oficiales. -/
  | objetosDePruebaAnteOrganosOficiales
  /-- Número 5.º ([LIVA 52.5]): reconocimientos de firmas y circulares de los intercambios usuales de
  información entre servicios públicos o establecimientos bancarios. -/
  | reconocimientosDeFirmasYCirculares
  /-- Número 6.º ([LIVA 52.6]): impresos de carácter oficial dirigidos al Banco de España. -/
  | impresosAlBancoDeEspana
  /-- Número 7.º ([LIVA 52.7]): informes y documentos dirigidos a los tenedores o suscriptores de
  títulos de sociedades extranjeras. -/
  | documentosATenedoresDeTitulos
  /-- Número 8.º ([LIVA 52.8]): soportes grabados para la transmisión de información remitidos
  gratuitamente. -/
  | soportesGrabadosRemitidosGratuitamente
  /-- Número 9.º ([LIVA 52.9]): expedientes y documentos para reuniones, conferencias o congresos
  internacionales. -/
  | documentosDeCongresosInternacionales
  /-- Número 10.º ([LIVA 52.10]): planos, dibujos técnicos y documentos análogos para obtener pedidos o
  participar en un concurso. -/
  | planosYDibujosTecnicos
  /-- Número 11.º ([LIVA 52.11]): documentos para exámenes organizados por instituciones establecidas
  fuera de la Comunidad. -/
  | documentosDeExamenes
  /-- Número 12.º ([LIVA 52.12]): formularios de documentos oficiales en el tráfico internacional de
  vehículos o mercancías. -/
  | formulariosDeTraficoInternacional
  /-- Número 13.º ([LIVA 52.13]): formularios, etiquetas y títulos de transporte de empresas de
  transporte u hoteleras extranjeras dirigidos a agencias de viaje establecidas en el territorio de
  aplicación. -/
  | formulariosDeAgenciasDeViaje
  /-- Número 14.º ([LIVA 52.14]): formularios y documentos comerciales o de oficina ya utilizados. -/
  | documentosComercialesYaUtilizados
  /-- Número 15.º ([LIVA 52.15]): impresos oficiales de autoridades nacionales o internacionales y
  ajustados a modelos internacionales para su distribución. -/
  | impresosOficialesParaDistribucion
  /-- Número 16.º ([LIVA 52.16]): fotografías, diapositivas y clichés dirigidos a agencias de prensa o
  editores. -/
  | fotografiasYClichesParaPrensa
  /-- Número 17.º ([LIVA 52.17]): publicaciones oficiales que constituyan el medio de expresión de la
  autoridad pública y de entidades de derecho público del país de exportación, gravadas en origen. -/
  | publicacionesOficialesDelPaisDeExportacion
  /-- Cualquier otro documento. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 52.1] a [LIVA 52.17] Los documentos de las diecisiete categorías del precepto están exentos
por su propia naturaleza: el artículo no añade condiciones distintas de la descripción de cada número,
salvo la exigencia de gratuidad o de gravamen en origen que el propio número incorpora en su
descripción. -/
def CategoriaArt52.exenta : CategoriaArt52 → Bool
  | .otro => false
  | _ => true

/-- [LIVA 52] La importación de los documentos del artículo 52 está exenta. -/
def DocumentoDiversoExento (c : CategoriaArt52) : Prop := c.exenta = true

instance (c : CategoriaArt52) : Decidable (DocumentoDiversoExento c) :=
  inferInstanceAs (Decidable (c.exenta = true))

/-- [LIVA 52.1] Los documentos enviados gratuitamente a las entidades públicas están exentos. -/
example : DocumentoDiversoExento .documentosAEntidadesPublicas := by decide

/-- [LIVA 52.17] Las publicaciones oficiales del país de exportación gravadas en origen están exentas. -/
example : DocumentoDiversoExento .publicacionesOficialesDelPaisDeExportacion := by decide

/-- [LIVA 52] Las diecisiete categorías del artículo están exentas: solo queda fuera el cajón «otro». -/
theorem los_documentos_del_articulo_52_estan_exentos (c : CategoriaArt52) (h : c ≠ .otro) :
    DocumentoDiversoExento c := by
  cases c <;> simp_all [DocumentoDiversoExento, CategoriaArt52.exenta]

/-! ## Material audiovisual, obras de arte y materiales de acondicionamiento (arts. 53 a 56) -/

/-- [LIVA 53] Datos de la importación de material audiovisual de la Organización de las Naciones
Unidas. -/
structure MaterialAudiovisualONU where
  /-- El material es de carácter educativo, científico o cultural. -/
  caracterEducativoCientificoOCultural : Bool := false
  /-- El material lo produce la Organización de las Naciones Unidas o alguno de sus organismos
  especializados. -/
  producidoPorLaOrganizacionDeLasNacionesUnidas : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 53] La importación está exenta si el material es educativo, científico o cultural y lo produce
la ONU o uno de sus organismos especializados, en los códigos NC de la tabla del precepto. -/
def MaterialAudiovisualONU.exentaB (m : MaterialAudiovisualONU) : Bool :=
  m.caracterEducativoCientificoOCultural && m.producidoPorLaOrganizacionDeLasNacionesUnidas

/-- [LIVA 53] Predicado de exención del material audiovisual. -/
def MaterialAudiovisualONU.Exenta (m : MaterialAudiovisualONU) : Prop := m.exentaB = true

instance (m : MaterialAudiovisualONU) : Decidable m.Exenta :=
  inferInstanceAs (Decidable (m.exentaB = true))

/-- [LIVA 53] El documental educativo producido por la UNESCO está exento. -/
example : (MaterialAudiovisualONU.Exenta {
    caracterEducativoCientificoOCultural := true,
    producidoPorLaOrganizacionDeLasNacionesUnidas := true }) := by decide

/-- [LIVA 53] El material de una productora privada no está exento por este artículo. -/
example : ¬ (MaterialAudiovisualONU.Exenta {
    caracterEducativoCientificoOCultural := true,
    producidoPorLaOrganizacionDeLasNacionesUnidas := false }) := by decide

/-- [LIVA 53] La exención exige las dos condiciones: carácter educativo, científico o cultural y
producción por la ONU o sus organismos. -/
theorem el_material_ha_de_ser_de_la_onu (m : MaterialAudiovisualONU)
    (h : m.producidoPorLaOrganizacionDeLasNacionesUnidas = false) : ¬ m.Exenta := by
  simp [MaterialAudiovisualONU.Exenta, MaterialAudiovisualONU.exentaB, h]

/-- [LIVA 54] Datos de la importación de objetos de colección o de arte. -/
structure ObjetosDeArte where
  /-- Los objetos son de carácter educativo, científico o cultural. -/
  caracterEducativoCientificoOCultural : Bool := false
  /-- No se destinan a la venta. -/
  noDestinadosALaVenta : Bool := false
  /-- Se importan por museos, galerías y otros establecimientos autorizados para recibirlos con
  exención. -/
  importadosPorMuseoGaleriaOEstablecimientoAutorizado : Bool := false
  /-- Se importan a título gratuito. -/
  aTituloGratuito : Bool := false
  /-- Si se importan a título oneroso, los entrega una persona o entidad que no actúa como empresario o
  profesional. -/
  entregadosPorQuienNoActuaComoEmpresarioOProfesional : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 54] La importación está exenta si el objeto es educativo, científico o cultural, no se destina
a la venta, lo importa un museo, galería o establecimiento autorizado y se importa gratuitamente o, si
es oneroso, lo entrega quien no actúa como empresario o profesional. -/
def ObjetosDeArte.exentaB (o : ObjetosDeArte) : Bool :=
  o.caracterEducativoCientificoOCultural && o.noDestinadosALaVenta &&
    o.importadosPorMuseoGaleriaOEstablecimientoAutorizado &&
    (o.aTituloGratuito || o.entregadosPorQuienNoActuaComoEmpresarioOProfesional)

/-- [LIVA 54] Predicado de exención de los objetos de arte. -/
def ObjetosDeArte.Exenta (o : ObjetosDeArte) : Prop := o.exentaB = true

instance (o : ObjetosDeArte) : Decidable o.Exenta :=
  inferInstanceAs (Decidable (o.exentaB = true))

/-- [LIVA 54] El cuadro donado a un museo autorizado está exento. -/
example : (ObjetosDeArte.Exenta {
    caracterEducativoCientificoOCultural := true,
    noDestinadosALaVenta := true,
    importadosPorMuseoGaleriaOEstablecimientoAutorizado := true,
    aTituloGratuito := true }) := by decide

/-- [LIVA 54] El objeto comprado a un empresario y destinado a la venta no está exento. -/
example : ¬ (ObjetosDeArte.Exenta {
    caracterEducativoCientificoOCultural := true,
    noDestinadosALaVenta := true,
    importadosPorMuseoGaleriaOEstablecimientoAutorizado := true,
    aTituloGratuito := false,
    entregadosPorQuienNoActuaComoEmpresarioOProfesional := false }) := by decide

/-- [LIVA 54] La importación onerosa solo se ampara si la entrega la hace quien no actúa como
empresario o profesional. -/
theorem la_compra_a_empresario_no_se_ampara (o : ObjetosDeArte)
    (hg : o.aTituloGratuito = false)
    (he : o.entregadosPorQuienNoActuaComoEmpresarioOProfesional = false) : ¬ o.Exenta := by
  simp [ObjetosDeArte.Exenta, ObjetosDeArte.exentaB, hg, he]

/-- [LIVA 55] Datos de la importación de materiales para el acondicionamiento o protección de mercancías.
-/
structure MaterialDeAcondicionamiento where
  /-- El material no es normalmente susceptible de reutilización ([LIVA 55.a]). -/
  noSusceptibleDeReutilizacion : Bool := false
  /-- Su contraprestación está incluida en la base imponible de la importación de las mercancías ([LIVA 55.b]). -/
  contraprestacionIncluidaEnLaBaseImponible : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 55] La importación está exenta si el material no es normalmente reutilizable y su
contraprestación está incluida en la base imponible de la importación de las mercancías. -/
def MaterialDeAcondicionamiento.exentaB (m : MaterialDeAcondicionamiento) : Bool :=
  m.noSusceptibleDeReutilizacion && m.contraprestacionIncluidaEnLaBaseImponible

/-- [LIVA 55] Predicado de exención del material de acondicionamiento. -/
def MaterialDeAcondicionamiento.Exenta (m : MaterialDeAcondicionamiento) : Prop := m.exentaB = true

instance (m : MaterialDeAcondicionamiento) : Decidable m.Exenta :=
  inferInstanceAs (Decidable (m.exentaB = true))

/-- [LIVA 55] El embalaje perdido incluido en la base imponible está exento. -/
example : (MaterialDeAcondicionamiento.Exenta {
    noSusceptibleDeReutilizacion := true,
    contraprestacionIncluidaEnLaBaseImponible := true }) := by decide

/-- [LIVA 55.a] El palé reutilizable no está exento. -/
example : ¬ (MaterialDeAcondicionamiento.Exenta {
    noSusceptibleDeReutilizacion := false,
    contraprestacionIncluidaEnLaBaseImponible := true }) := by decide

/-- [LIVA 55.b] Si la contraprestación no está en la base imponible de la importación, no hay exención. -/
theorem sin_contraprestacion_en_la_base_no_hay_exencion (m : MaterialDeAcondicionamiento)
    (h : m.contraprestacionIncluidaEnLaBaseImponible = false) : ¬ m.Exenta := by
  simp [MaterialDeAcondicionamiento.Exenta, MaterialDeAcondicionamiento.exentaB, h]

/-- [LIVA 56] Datos de la importación de bienes destinados al acondicionamiento o a la alimentación en
ruta de animales. -/
structure AlimentacionEnRuta where
  /-- Los bienes se destinan al acondicionamiento o a la alimentación en ruta de animales importados. -/
  destinadosAAnimalesImportados : Bool := false
  /-- Los bienes se utilizan o distribuyen a los animales durante el transporte. -/
  utilizadosODistribuidosDuranteElTransporte : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 56] La importación está exenta si los bienes se destinan al acondicionamiento o a la
alimentación en ruta de animales importados y se utilizan o distribuyen durante el transporte. -/
def AlimentacionEnRuta.exentaB (a : AlimentacionEnRuta) : Bool :=
  a.destinadosAAnimalesImportados && a.utilizadosODistribuidosDuranteElTransporte

/-- [LIVA 56] Predicado de exención de los bienes de alimentación en ruta. -/
def AlimentacionEnRuta.Exenta (a : AlimentacionEnRuta) : Prop := a.exentaB = true

instance (a : AlimentacionEnRuta) : Decidable a.Exenta :=
  inferInstanceAs (Decidable (a.exentaB = true))

/-- [LIVA 56] El pienso consumido durante el transporte está exento. -/
example : (AlimentacionEnRuta.Exenta {
    destinadosAAnimalesImportados := true,
    utilizadosODistribuidosDuranteElTransporte := true }) := by decide

/-- [LIVA 56] El pienso almacenado tras el transporte no está exento. -/
example : ¬ (AlimentacionEnRuta.Exenta {
    destinadosAAnimalesImportados := true,
    utilizadosODistribuidosDuranteElTransporte := false }) := by decide

/-- [LIVA 56] El uso durante el transporte es el presupuesto de la exención. -/
theorem el_pienso_ha_de_consumirse_en_ruta (a : AlimentacionEnRuta)
    (h : a.utilizadosODistribuidosDuranteElTransporte = false) : ¬ a.Exenta := by
  simp [AlimentacionEnRuta.Exenta, AlimentacionEnRuta.exentaB, h]

/-! ## Carburantes, ataúdes y pesca (arts. 57 a 59) -/

/-- [LIVA 57.Dos.1] [LIVA 57.Dos.2] [LIVA 57.Dos.3] Clases de vehículos y contenedores del artículo. -/
inductive ClaseVehiculoArt57 where
  /-- Vehículo automóvil industrial ([LIVA 57.Dos.1]). -/
  | automovilIndustrial
  /-- Vehículo automóvil de turismo: el que no es industrial ([LIVA 57.Dos.2]). -/
  | automovilDeTurismo
  /-- Contenedor de usos especiales, equipado para refrigeración, oxigenación o aislamiento térmico
  ([LIVA 57.Dos.3]). -/
  | contenedorDeUsosEspeciales
  deriving Repr, DecidableEq

/-- [LIVA 57.Uno] Datos de la importación de carburantes y lubricantes contenidos en los depósitos. -/
structure CarburantesYLubricantes where
  /-- Clase de vehículo o contenedor. -/
  clase : ClaseVehiculoArt57 := .automovilDeTurismo
  /-- Litros contenidos en los depósitos normales ([LIVA 57.Dos.4]). -/
  litrosEnDepositosNormales : Nat := 0
  /-- Litros contenidos en los depósitos portátiles. -/
  litrosEnDepositosPortatiles : Nat := 0
  /-- Los lubricantes a bordo corresponden a las necesidades normales de funcionamiento del trayecto
  ([LIVA 57.Uno.3]). -/
  lubricantesALasNecesidadesNormalesDelTrayecto : Bool := true
  /-- Los carburantes se emplean en vehículos distintos, se extraen, se almacenan o se ceden ([LIVA 57.Tres]). -/
  destinoIrregular : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 57.Uno] La importación está exenta si el carburante de los depósitos normales no excede de 200
litros en los vehículos industriales y contenedores de usos especiales —sin límite en los demás
vehículos—, el de los depósitos portátiles de turismo no excede de 10 litros, los lubricantes
corresponden al trayecto y no hay destino irregular. -/
def CarburantesYLubricantes.exentaB (c : CarburantesYLubricantes) : Bool :=
  (match c.clase with
    | .automovilIndustrial => decide (c.litrosEnDepositosNormales ≤ 200)
    | .contenedorDeUsosEspeciales => decide (c.litrosEnDepositosNormales ≤ 200)
    | .automovilDeTurismo => decide (c.litrosEnDepositosPortatiles ≤ 10)) &&
    c.lubricantesALasNecesidadesNormalesDelTrayecto && !c.destinoIrregular

/-- [LIVA 57] Predicado de exención de los carburantes y lubricantes. -/
def CarburantesYLubricantes.Exenta (c : CarburantesYLubricantes) : Prop := c.exentaB = true

instance (c : CarburantesYLubricantes) : Decidable c.Exenta :=
  inferInstanceAs (Decidable (c.exentaB = true))

/-- [LIVA 57.Uno.1] El camión con 200 litros en su depósito normal está exento. -/
example : (CarburantesYLubricantes.Exenta {
    clase := .automovilIndustrial,
    litrosEnDepositosNormales := 200 }) := by decide

/-- [LIVA 57.Uno.1] El camión con 201 litros en su depósito normal no está exento. -/
example : ¬ (CarburantesYLubricantes.Exenta {
    clase := .automovilIndustrial,
    litrosEnDepositosNormales := 201 }) := by decide

/-- [LIVA 57.Uno.1] El turismo no tiene límite en su depósito normal. -/
example : (CarburantesYLubricantes.Exenta {
    clase := .automovilDeTurismo,
    litrosEnDepositosNormales := 5000 }) := by decide

/-- [LIVA 57.Uno.2] El turismo con 11 litros en depósitos portátiles no está exento. -/
example : ¬ (CarburantesYLubricantes.Exenta {
    clase := .automovilDeTurismo,
    litrosEnDepositosPortatiles := 11 }) := by decide

/-- [LIVA 57.Uno.1] El límite de 200 litros se aplica a los depósitos normales del vehículo industrial.
-/
theorem el_limite_de_200_litros_es_del_vehiculo_industrial (c : CarburantesYLubricantes)
    (hc : c.clase = .automovilIndustrial) (h : 200 < c.litrosEnDepositosNormales) : ¬ c.Exenta := by
  intro hx
  have hb : c.exentaB = true := hx
  have hd : decide (c.litrosEnDepositosNormales ≤ 200) = false := by
    rw [decide_eq_false_iff_not]
    exact Nat.not_le_of_lt h
  simp [CarburantesYLubricantes.exentaB, hc, hd] at hb

/-- [LIVA 57.Tres] El destino irregular del carburante determina la sujeción de las cantidades
afectadas. -/
theorem el_destino_irregular_sujeta_el_carburante (c : CarburantesYLubricantes)
    (h : c.destinoIrregular = true) : ¬ c.Exenta := by
  simp [CarburantesYLubricantes.Exenta, CarburantesYLubricantes.exentaB, h]

/-- [LIVA 57.Dos.1] La definición de vehículo automóvil industrial: apto para circular por carretera y
destinado al transporte de más de nueve personas con el conductor, al de mercancías o a otros usos
industriales distintos del transporte. -/
def esVehiculoAutomovilIndustrial (masDeNuevePersonasIncluidoElConductor : Bool)
    (destinadoAlTransporteDeMercancias : Bool) (destinadoAOtrosUsosIndustriales : Bool) : Bool :=
  masDeNuevePersonasIncluidoElConductor || destinadoAlTransporteDeMercancias || destinadoAOtrosUsosIndustriales

example : esVehiculoAutomovilIndustrial false true false = true := by decide
example : esVehiculoAutomovilIndustrial false false false = false := by decide

/-- [LIVA 57.Dos.2] Todo vehículo a motor apto para circular por carretera que no es industrial es
vehículo automóvil de turismo. -/
theorem el_no_industrial_es_de_turismo (d : Bool) :
    esVehiculoAutomovilIndustrial false false d = d := by
  simp [esVehiculoAutomovilIndustrial]

/-- [LIVA 58.Uno] Datos de la importación de ataúdes, urnas, flores y objetos de adorno. -/
structure AtaudesYFunerales where
  /-- Se importan ataúdes y urnas que contienen cadáveres o restos de su incineración. -/
  ataudesOUrnasConCadaveresORestos : Bool := false
  /-- Se importan flores, coronas y objetos de adorno conducidos por personas residentes en un país
  tercero que asisten a funerales o decoran tumbas ([LIVA 58.Uno]). -/
  floresCoronasYAdornosDeResidentesEnPaisTercero : Bool := false
  /-- Las cantidades son propias de una actividad de carácter comercial ([LIVA 58.Uno]). -/
  cantidadesPropiasDeActividadComercial : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 58.Uno] La importación está exenta si se trata de ataúdes y urnas con cadáveres o restos o de
flores, coronas y adornos de quienes asisten a funerales o decoran tumbas, en cantidades que no sean
propias de una actividad comercial. -/
def AtaudesYFunerales.exentaB (a : AtaudesYFunerales) : Bool :=
  (a.ataudesOUrnasConCadaveresORestos || a.floresCoronasYAdornosDeResidentesEnPaisTercero) &&
    !a.cantidadesPropiasDeActividadComercial

/-- [LIVA 58] Predicado de exención de los ataúdes y objetos de funeral. -/
def AtaudesYFunerales.Exenta (a : AtaudesYFunerales) : Prop := a.exentaB = true

instance (a : AtaudesYFunerales) : Decidable a.Exenta :=
  inferInstanceAs (Decidable (a.exentaB = true))

/-- [LIVA 58.Uno] El ataúd con un cadáver está exento. -/
example : (AtaudesYFunerales.Exenta { ataudesOUrnasConCadaveresORestos := true }) := by decide

/-- [LIVA 58.Uno] La corona fúnebre en cantidad propia de una floristería no está exenta. -/
example : ¬ (AtaudesYFunerales.Exenta {
    floresCoronasYAdornosDeResidentesEnPaisTercero := true,
    cantidadesPropiasDeActividadComercial := true }) := by decide

/-- [LIVA 58.Dos] Datos de la importación de bienes para cementerios y monumentos de víctimas de guerra.
-/
structure CementerioDeVictimasDeGuerra where
  /-- Los bienes se destinan a la construcción, conservación o decoración de cementerios, sepulturas y
  monumentos conmemorativos de las víctimas de guerra de un país tercero inhumadas en el territorio de
  aplicación. -/
  destinadosACementeriosOSepulturasDeVictimasDeGuerra : Bool := false
  /-- La importación la realizan organizaciones debidamente autorizadas. -/
  organizacionDebidamenteAutorizada : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 58.Dos] La importación está exenta si los bienes se destinan a cementerios, sepulturas o
monumentos de víctimas de guerra de un país tercero inhumadas en el territorio de aplicación y los
importa una organización debidamente autorizada. -/
def CementerioDeVictimasDeGuerra.exentaB (c : CementerioDeVictimasDeGuerra) : Bool :=
  c.destinadosACementeriosOSepulturasDeVictimasDeGuerra && c.organizacionDebidamenteAutorizada

/-- [LIVA 58.Dos] Predicado de exención de los bienes para cementerios de víctimas de guerra. -/
def CementerioDeVictimasDeGuerra.Exenta (c : CementerioDeVictimasDeGuerra) : Prop := c.exentaB = true

instance (c : CementerioDeVictimasDeGuerra) : Decidable c.Exenta :=
  inferInstanceAs (Decidable (c.exentaB = true))

/-- [LIVA 58.Dos] La lápida traída por una asociación autorizada está exenta. -/
example : (CementerioDeVictimasDeGuerra.Exenta {
    destinadosACementeriosOSepulturasDeVictimasDeGuerra := true,
    organizacionDebidamenteAutorizada := true }) := by decide

/-- [LIVA 58.Dos] Sin autorización de la organización no hay exención. -/
example : ¬ (CementerioDeVictimasDeGuerra.Exenta {
    destinadosACementeriosOSepulturasDeVictimasDeGuerra := true,
    organizacionDebidamenteAutorizada := false }) := by decide

/-- [LIVA 58.Dos] La autorización de la organización es requisito del apartado dos. -/
theorem la_organizacion_ha_de_estar_autorizada (c : CementerioDeVictimasDeGuerra)
    (h : c.organizacionDebidamenteAutorizada = false) : ¬ c.Exenta := by
  simp [CementerioDeVictimasDeGuerra.Exenta, CementerioDeVictimasDeGuerra.exentaB, h]

/-- [LIVA 59.1] [LIVA 59.2] [LIVA 59.3] Datos de la importación de productos de la pesca por las
Aduanas marítimas. -/
structure ProductosDeLaPesca where
  /-- La importación se efectúa por los propios armadores de los buques pesqueros o en nombre y por
  cuenta de ellos ([LIVA 59.1]). -/
  porLosArmadoresOEnSuNombre : Bool := false
  /-- Los productos proceden directamente de sus capturas ([LIVA 59.1]). -/
  procedenDirectamenteDeSusCapturas : Bool := false
  /-- Se importan en el mismo estado en que se capturaron o solo sometidos a operaciones de preservación
  ([LIVA 59.2]). -/
  mismoEstadoOSoloPreservacionParaComercializacion : Bool := false
  /-- Los productos no han sido objeto de una entrega previa a la importación ([LIVA 59.3]). -/
  sinEntregaPreviaALaImportacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 59] La importación está exenta si la hacen los armadores de los buques pesqueros o alguien en
su nombre, los productos proceden de sus capturas, se importan en el mismo estado o solo preservados y
no han sido objeto de una entrega previa. -/
def ProductosDeLaPesca.exentaB (p : ProductosDeLaPesca) : Bool :=
  p.porLosArmadoresOEnSuNombre && p.procedenDirectamenteDeSusCapturas &&
    p.mismoEstadoOSoloPreservacionParaComercializacion && p.sinEntregaPreviaALaImportacion

/-- [LIVA 59] Predicado de exención de los productos de la pesca. -/
def ProductosDeLaPesca.Exenta (p : ProductosDeLaPesca) : Prop := p.exentaB = true

instance (p : ProductosDeLaPesca) : Decidable p.Exenta :=
  inferInstanceAs (Decidable (p.exentaB = true))

/-- [LIVA 59.2] El pescado congelado por el propio armador está exento. -/
example : (ProductosDeLaPesca.Exenta {
    porLosArmadoresOEnSuNombre := true,
    procedenDirectamenteDeSusCapturas := true,
    mismoEstadoOSoloPreservacionParaComercializacion := true,
    sinEntregaPreviaALaImportacion := true }) := by decide

/-- [LIVA 59.3] El pescado ya vendido antes de la importación no está exento. -/
example : ¬ (ProductosDeLaPesca.Exenta {
    porLosArmadoresOEnSuNombre := true,
    procedenDirectamenteDeSusCapturas := true,
    mismoEstadoOSoloPreservacionParaComercializacion := true,
    sinEntregaPreviaALaImportacion := false }) := by decide

/-- [LIVA 59.3] La entrega previa a la importación cierra la exención. -/
theorem la_entrega_previa_cierra_la_exencion (p : ProductosDeLaPesca)
    (h : p.sinEntregaPreviaALaImportacion = false) : ¬ p.Exenta := by
  simp [ProductosDeLaPesca.Exenta, ProductosDeLaPesca.exentaB, h]

/-! ## Régimen diplomático, organismos internacionales y fuerzas armadas (arts. 60 a 62) -/

/-- [LIVA 60] La importación en régimen diplomático o consular está exenta cuando goza de exención de los
derechos de importación: la exención del IVA sigue a la aduanera. -/
def importacionDiplomaticaOConsularExenta (gozaDeExencionDeDerechosDeImportacion : Bool) : Bool :=
  gozaDeExencionDeDerechosDeImportacion

example : importacionDiplomaticaOConsularExenta true = true := by decide
example : importacionDiplomaticaOConsularExenta false = false := by decide

/-- [LIVA 60] Sin la exención aduanera no hay exención del impuesto: el precepto remite a aquélla. -/
theorem sin_exencion_aduanera_no_hay_exencion (d : Bool) :
    importacionDiplomaticaOConsularExenta d = d := by
  rfl

/-- [LIVA 61] Datos de la importación por organismos internacionales. -/
structure OrganismoInternacionalImportador where
  /-- Importa un organismo internacional reconocido por España o uno de sus miembros con estatuto
  diplomático. -/
  organismoReconocidoOSuPersonalDiplomatico : Bool := false
  /-- Importa la Comunidad Europea, la Comunidad Europea de la Energía Atómica, el Banco Central Europeo,
  el Banco Europeo de Inversiones o los organismos del Protocolo de 8 de abril de 1965. -/
  comunidadEuropeaOEuratomOBCEOBEI : Bool := false
  /-- Importa la Comisión o un órgano u organismo de la Unión en respuesta a la pandemia de COVID-19. -/
  comisionUOrganoDeLaUnionPorCovid : Bool := false
  /-- La importación se hace dentro de los límites y condiciones de los convenios o acuerdos de sede. -/
  dentroDeLosLimitesDelConvenioOAcuerdoDeSede : Bool := false
  /-- La exención no provoca distorsiones en la competencia. -/
  noProvocaDistorsionesALaCompetencia : Bool := true
  /-- Los bienes importados se utilizan para entregas ulteriores a título oneroso. -/
  seUtilizaParaEntregasUlterioresATituloOneroso : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 61] La importación está exenta si la hace uno de los organismos o personas del precepto dentro
de los límites del convenio o acuerdo de sede, sin distorsión de la competencia en el supuesto de las
Comunidades y el BCE y sin reventa posterior en el supuesto de la Comisión por la COVID-19. -/
def OrganismoInternacionalImportador.exentaB (o : OrganismoInternacionalImportador) : Bool :=
  o.dentroDeLosLimitesDelConvenioOAcuerdoDeSede &&
    (o.organismoReconocidoOSuPersonalDiplomatico ||
      (o.comunidadEuropeaOEuratomOBCEOBEI && o.noProvocaDistorsionesALaCompetencia) ||
      (o.comisionUOrganoDeLaUnionPorCovid && !o.seUtilizaParaEntregasUlterioresATituloOneroso))

/-- [LIVA 61] Predicado de exención de la importación por organismo internacional. -/
def OrganismoInternacionalImportador.Exenta (o : OrganismoInternacionalImportador) : Prop :=
  o.exentaB = true

instance (o : OrganismoInternacionalImportador) : Decidable o.Exenta :=
  inferInstanceAs <| Decidable (o.exentaB = true)

/-- [LIVA 61] La importación por una embajada de un organismo reconocido está exenta. -/
example : (OrganismoInternacionalImportador.Exenta {
    organismoReconocidoOSuPersonalDiplomatico := true,
    dentroDeLosLimitesDelConvenioOAcuerdoDeSede := true }) := by decide

/-- [LIVA 61] La importación por el Banco Central Europeo con distorsión de la competencia no está
exenta. -/
example : ¬ (OrganismoInternacionalImportador.Exenta {
    comunidadEuropeaOEuratomOBCEOBEI := true,
    dentroDeLosLimitesDelConvenioOAcuerdoDeSede := true,
    noProvocaDistorsionesALaCompetencia := false }) := by decide

/-- [LIVA 61] La reventa posterior solo excluye la exención en el supuesto de la Comisión por la
COVID-19. -/
theorem la_reventa_no_excluye_a_los_demas_organismos (o : OrganismoInternacionalImportador)
    (h : o.organismoReconocidoOSuPersonalDiplomatico = true)
    (hl : o.dentroDeLosLimitesDelConvenioOAcuerdoDeSede = true) : o.Exenta := by
  simp [OrganismoInternacionalImportador.Exenta, OrganismoInternacionalImportador.exentaB, h, hl]

/-- [LIVA 62] Datos de la importación por fuerzas armadas. -/
structure ImportacionFuerzasArmadas where
  /-- Importan las fuerzas de los demás Estados partes del Tratado del Atlántico Norte ([LIVA 62.a]). -/
  fuerzasDeEstadoParteDelTratadoDelAtlanticoNorte : Bool := false
  /-- Importan las fuerzas armadas de otro Estado miembro para su uso, el de su personal civil o el
  abastecimiento de sus comedores o cantinas ([LIVA 62.b]). -/
  fuerzasArmadasDeOtroEstadoMiembro : Bool := false
  /-- Esas fuerzas están afectadas a un esfuerzo de defensa de la Unión en el ámbito de la política común
  de seguridad y defensa ([LIVA 62.b]). -/
  afectadasAEsfuerzoDeDefensaDeLaUnion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 62] La importación está exenta si la hacen las fuerzas del Tratado del Atlántico Norte (letra
a) o las fuerzas armadas de otro Estado miembro afectadas a un esfuerzo de defensa de la Unión (letra b).
-/
def ImportacionFuerzasArmadas.exentaB (f : ImportacionFuerzasArmadas) : Bool :=
  f.fuerzasDeEstadoParteDelTratadoDelAtlanticoNorte ||
    (f.fuerzasArmadasDeOtroEstadoMiembro && f.afectadasAEsfuerzoDeDefensaDeLaUnion)

/-- [LIVA 62] Predicado de exención de la importación por fuerzas armadas. -/
def ImportacionFuerzasArmadas.Exenta (f : ImportacionFuerzasArmadas) : Prop := f.exentaB = true

instance (f : ImportacionFuerzasArmadas) : Decidable f.Exenta :=
  inferInstanceAs (Decidable (f.exentaB = true))

/-- [LIVA 62.a] La importación de material por las fuerzas de otro Estado parte del Tratado está exenta.
-/
example : (ImportacionFuerzasArmadas.Exenta {
    fuerzasDeEstadoParteDelTratadoDelAtlanticoNorte := true }) := by decide

/-- [LIVA 62.b] Las fuerzas armadas de otro Estado miembro sin esfuerzo de defensa de la Unión no están
exentas. -/
example : ¬ (ImportacionFuerzasArmadas.Exenta {
    fuerzasArmadasDeOtroEstadoMiembro := true,
    afectadasAEsfuerzoDeDefensaDeLaUnion := false }) := by decide

/-- [LIVA 62.b] El esfuerzo de defensa de la Unión es requisito solo de la letra b). -/
theorem el_esfuerzo_de_defensa_es_requisito_de_la_letra_b (f : ImportacionFuerzasArmadas)
    (h : f.fuerzasArmadasDeOtroEstadoMiembro = true)
    (hn : f.fuerzasDeEstadoParteDelTratadoDelAtlanticoNorte = false)
    (hd : f.afectadasAEsfuerzoDeDefensaDeLaUnion = false) : ¬ f.Exenta := by
  simp [ImportacionFuerzasArmadas.Exenta, ImportacionFuerzasArmadas.exentaB, h, hn, hd]

/-! ## Reimportaciones, servicios y doble imposición (arts. 63 a 66) -/

/-- [LIVA 63] Datos de la reimportación de bienes. -/
structure Reimportacion where
  /-- Los bienes se reimportan en el mismo estado en que fueron exportados previamente. -/
  mismoEstadoEnQueFueronExportados : Bool := false
  /-- La reimportación la efectúa quien los exportó. -/
  porQuienLosExporto : Bool := false
  /-- Se benefician asimismo de la exención de los derechos de importación. -/
  gozaDeExencionDeDerechosDeImportacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 63] La reimportación está exenta si los bienes se reimportan en el mismo estado, la hace quien
los exportó y se benefician de la exención de los derechos de importación. -/
def Reimportacion.exentaB (r : Reimportacion) : Bool :=
  r.mismoEstadoEnQueFueronExportados && r.porQuienLosExporto &&
    r.gozaDeExencionDeDerechosDeImportacion

/-- [LIVA 63] Predicado de exención de la reimportación. -/
def Reimportacion.Exenta (r : Reimportacion) : Prop := r.exentaB = true

instance (r : Reimportacion) : Decidable r.Exenta :=
  inferInstanceAs (Decidable (r.exentaB = true))

/-- [LIVA 63] La máquina reimportada en el mismo estado por su exportador está exenta. -/
example : (Reimportacion.Exenta {
    mismoEstadoEnQueFueronExportados := true,
    porQuienLosExporto := true,
    gozaDeExencionDeDerechosDeImportacion := true }) := by decide

/-- [LIVA 63] La reimportación de bienes transformados en el extranjero no está exenta. -/
example : ¬ (Reimportacion.Exenta {
    mismoEstadoEnQueFueronExportados := false,
    porQuienLosExporto := true,
    gozaDeExencionDeDerechosDeImportacion := true }) := by decide

/-- [LIVA 63] El «mismo estado» es requisito: la reimportación de bienes transformados no se ampara. -/
theorem la_reimportacion_ha_de_ser_en_el_mismo_estado (r : Reimportacion)
    (h : r.mismoEstadoEnQueFueronExportados = false) : ¬ r.Exenta := by
  simp [Reimportacion.Exenta, Reimportacion.exentaB, h]

/-- [LIVA 64] La prestación de servicios cuya contraprestación esté incluida en la base imponible de la
importación está exenta, salvo que goce de la exención del art. 20. -/
def serviciosEnLaBaseImponibleDeLaImportacionExenta (contraprestacionEnLaBaseImponible : Bool)
    (exentaPorElArticulo20 : Bool) : Bool :=
  contraprestacionEnLaBaseImponible && !exentaPorElArticulo20

example : serviciosEnLaBaseImponibleDeLaImportacionExenta true false = true := by decide
example : serviciosEnLaBaseImponibleDeLaImportacionExenta true true = false := by decide

/-- [LIVA 64] El servicio exento por el art. 20 no se ampara en el art. 64, y el que no está en la base
imponible de la importación tampoco. -/
theorem el_servicio_ha_de_estar_en_la_base (e : Bool) :
    serviciosEnLaBaseImponibleDeLaImportacionExenta false e = false := by
  simp [serviciosEnLaBaseImponibleDeLaImportacionExenta]

/-- [LIVA 65] Categorías de bienes que pueden vincularse al régimen de depósito distinto del aduanero.
-/
inductive CategoriaArt65 where
  /-- Letra a) ([LIVA 65.a]): los bienes a que se refiere la letra a) del apartado quinto del anexo de
  la ley. -/
  | bienesDeLaLetraADelAnexo
  /-- Letra b) ([LIVA 65.b]): los bienes procedentes de los territorios del art. 3.Dos.1.º.b). -/
  | bienesProcedentesDeCanariasCeutaYMelilla
  /-- Letra c) ([LIVA 65.c]): las mercancías agrícolas y minerales del listado (patatas, aceitunas, café
  sin tostar, cereales, hidrocarburos, metales…). -/
  | mercanciasAgricolasYMineralesDelListado
  /-- Letra d) ([LIVA 65.d]): los bienes destinados a tiendas libres de impuestos en puertos y
  aeropuertos. -/
  | bienesDestinadosATiendasLibresDeImpuestos
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 65] Solo las cuatro letras del precepto permiten la vinculación exenta. -/
def CategoriaArt65.amparada : CategoriaArt65 → Bool
  | .otro => false
  | _ => true

/-- [LIVA 65] La importación de bienes que se vinculen al régimen de depósito distinto del aduanero está
exenta, así como las prestaciones de servicios relacionadas directamente con ella, mientras permanezcan
en esa situación y siempre que el bien sea de los de las letras a) a d). -/
def importacionEnDepositoDistintoDelAduaneroExenta (c : CategoriaArt65)
    (permaneceEnLaSituacion : Bool) (esPrestacionDeServiciosRelacionada : Bool) : Bool :=
  c.amparada && permaneceEnLaSituacion && (c.amparada || esPrestacionDeServiciosRelacionada)

/-- [LIVA 65.a] La importación de los bienes del anexo vinculados al depósito distinto del aduanero está
exenta. -/
example : importacionEnDepositoDistintoDelAduaneroExenta .bienesDeLaLetraADelAnexo true false := by decide

/-- [LIVA 65.d] Los bienes destinados a tiendas libres de impuestos están exentos. -/
example : importacionEnDepositoDistintoDelAduaneroExenta .bienesDestinadosATiendasLibresDeImpuestos true
    false := by decide

/-- [LIVA 65] Un bien fuera de las cuatro letras no se ampara en la exención. -/
theorem los_bienes_fuera_de_las_letras_no_se_amparan (p : Bool) (s : Bool) :
    importacionEnDepositoDistintoDelAduaneroExenta .otro p s = false := by
  simp [importacionEnDepositoDistintoDelAduaneroExenta, CategoriaArt65.amparada]

/-- [LIVA 65] La permanencia en la situación es requisito de la exención. -/
theorem sin_permanencia_en_el_deposito_no_hay_exencion (c : CategoriaArt65)
    (h : c ≠ .otro) : importacionEnDepositoDistintoDelAduaneroExenta c false true = false := by
  cases c <;> simp_all [importacionEnDepositoDistintoDelAduaneroExenta, CategoriaArt65.amparada]

/-- [LIVA 66.1] a [LIVA 66.4] Categorías de importaciones exentas para evitar la doble imposición. -/
inductive CategoriaArt66 where
  /-- Número 1.º ([LIVA 66.1]): bienes cuya entrega se entiende realizada en el territorio de aplicación
  por el art. 68.Dos.2.º. -/
  | entregaEntendidaRealizadaEnElTAI
  /-- Número 2.º ([LIVA 66.2]): importaciones temporales con exención parcial cedidas para prestaciones
  de servicios del art. 69.Dos.j) sujetas y no exentas. -/
  | importacionTemporalCedidaParaServiciosSujetosYNoExentos
  /-- Número 3.º ([LIVA 66.3]): gas por red, electricidad, calor o frío a través de las redes. -/
  | gasElectricidadCalorOFrioPorRedes
  /-- Número 4.º ([LIVA 66.4]): bienes sujetos al régimen especial del Título IX, Capítulo XI, Sección
  4.ª, con el número de identificación aportado a la Aduana. -/
  | regimenEspecialDeVentasADistanciaConNumeroAportado
  /-- Cualquier otra importación. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 66] La importación está exenta en las cuatro categorías del precepto. -/
def CategoriaArt66.exenta : CategoriaArt66 → Bool
  | .otra => false
  | _ => true

/-- [LIVA 66] Predicado de exención de la importación del artículo 66. -/
def importacionParaEvitarLaDobleImposicionExenta (c : CategoriaArt66) : Prop := c.exenta = true

instance (c : CategoriaArt66) : Decidable (importacionParaEvitarLaDobleImposicionExenta c) :=
  inferInstanceAs (Decidable (c.exenta = true))

/-- [LIVA 66.3] La importación de electricidad a través de las redes está exenta, con independencia del
lugar donde se entiendan efectuadas las entregas. -/
example : importacionParaEvitarLaDobleImposicionExenta .gasElectricidadCalorOFrioPorRedes := by decide

/-- [LIVA 66.4] La importación acogida al régimen especial con el número aportado a la Aduana está
exenta. -/
example : importacionParaEvitarLaDobleImposicionExenta
    .regimenEspecialDeVentasADistanciaConNumeroAportado := by decide

/-- [LIVA 66] Las cuatro categorías del precepto están exentas y solo ellas. -/
theorem las_cuatro_categorias_del_articulo_66_estan_exentas (c : CategoriaArt66) (h : c ≠ .otra) :
    importacionParaEvitarLaDobleImposicionExenta c := by
  cases c <;> simp_all [importacionParaEvitarLaDobleImposicionExenta, CategoriaArt66.exenta]

/-! ## Carga de la prueba y comprobaciones de conjunto (art. 67) -/

/-- [LIVA 67] El importador debe aportar las pruebas suficientes para acreditar el cumplimiento de los
requisitos de los artículos precedentes. -/
def pruebasDelImportadorSonSuficientes (pruebasAportadasPorElImportador : Bool) : Bool :=
  pruebasAportadasPorElImportador

/-- [LIVA 67] La carga de la prueba recae en el importador: sin pruebas suficientes no se acredita el
requisito y la exención no se aplica. -/
theorem sin_pruebas_no_se_acredita_el_requisito (exencionReconocida : Bool) :
    (exencionReconocida && pruebasDelImportadorSonSuficientes false) = false := by
  simp [pruebasDelImportadorSonSuficientes]

/-- [LIVA 67] Con pruebas suficientes y reconocida la exención, el resultado es el reconocimiento. -/
theorem con_pruebas_se_conserva_la_exencion (b : Bool) :
    (b && pruebasDelImportadorSonSuficientes true) = b := by
  simp [pruebasDelImportadorSonSuficientes]

/-- [LIVA 21.2] [LIVA 25.Uno] Una entrega con destino a otro Estado miembro no es exportación —los
bienes no salen de la Comunidad— y se ampara, en su caso, en la exención de las entregas
intracomunitarias: los dos regímenes son alternativos. -/
theorem el_destino_intracomunitario_no_es_exportacion :
    ¬ (EntregaExportacion.Exenta {
        saleDeLaComunidad := false,
        quienExpide := .adquirenteNoEstablecido,
        adquirenteEstablecidoEnTAI := false }) ∧
      (EntregaIntracomunitaria.Exenta {
        transporteAOtroEstadoMiembro := true,
        adquirenteEmpresarioProfesionalOPersonaJuridicaQueNoActuaComoTal := true,
        nifIvaDelAdquirente := .deOtroEstadoMiembro,
        nifComunicadoAlVendedor := true,
        incluidaEnLaDeclaracionRecapitulativa := true }) := by
  decide

/-- [LIVA 26.Dos] [LIVA 27.2] La adquisición intracomunitaria de un buque cuya importación estaría exenta
por remisión al art. 22.Uno está exenta, y la misma mercancía importada de un país tercero se ampara en
el art. 27.2.º. -/
theorem el_buque_exento_por_los_articulos_26_y_27 :
    (AdquisicionIntracomunitaria.Exenta { importacionHabriaEstadoExentaPorElCapituloIII := true }) ∧
      importacionDelArt27Exenta .buquesYObjetosDeLosApartadosUnoYDosDelArt22 false := by
  decide

/-- [LIVA 22.Dieciseis] [LIVA 23.Cuatro] [LIVA 24.Cinco] [LIVA 44.Dos] La regla de no acumulación y las
exclusiones de los arts. 23, 24 y 44 dejan sin efecto la exención del artículo que las contiene cuando otra
exención ya cubre la operación: se comprueba en los cuatro preceptos a la vez. -/
theorem las_reglas_de_no_acumulacion_coinciden :
    cubiertaPorElArt22 true false = false ∧
      cubiertaPorElArt22 false true = false ∧
        (OperacionArt23.exentaB {
            situacion := some .depositoTemporal,
            esPrestacionDeServicios := true,
            servicioRelacionadoConLaEntrega := true,
            exentaPorEl20El21OEl22 := true } = false) ∧
          (OperacionArt24.exentaB {
            regimen := some .zonaFranca,
            esPrestacionDeServicios := true,
            servicioRelacionadoConLaEntrega := true,
            permaneceVinculadoAlRegimen := true,
            exentaPorElArticulo20 := true } = false) := by
  decide

end LeyEspanola.IVA.ExencionesExteriores
