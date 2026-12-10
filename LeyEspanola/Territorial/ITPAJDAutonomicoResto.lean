import LeyEspanola.Territorial.ITPAJDAutonomico

/-!
# Capa paramétrica autonómica del ITP y el AJD: las diez comunidades de régimen común restantes

`ITPAJDAutonomico` modela el vocabulario de la capa autonómica —el tipo como **tipo único, escala
progresiva o tipo por escalón de valor** (`FormaDelTipo`), los tipos reducidos por colectivo
(`TipoReducido`), el hecho gravado (`HechoGravado`) y el registro `ParametrosITPAJDAutonomico`— y lo
parametriza para la Comunidad de Madrid, Galicia, Cataluña, Andalucía y la Comunitat Valenciana,
dejando en el supletorio del Estado a las demás. Este módulo cierra esa capa con las diez comunidades
autónomas de régimen común que faltaban: **Aragón, Asturias, Illes Balears, Canarias, Cantabria,
Castilla-La Mancha, Castilla y León, Extremadura, Región de Murcia y La Rioja**.

Formalizado:

* la parametrización de las diez comunidades, con la norma autonómica citada en el docstring de cada
  registro: el tipo general de TPO de inmuebles —único, escala progresiva o tarifa por escalón de
  valor—, los tipos reducidos de vivienda habitual por colectivo con su tope de valor, el tipo general
  de AJD notarial y la lista de tipos reducidos de AJD;
* en particular, las cuatro escalas progresivas —Aragón (8 a 10 por 100), Illes Balears (8 a 13),
  Castilla y León (8 y 10) y Extremadura (8, 10 y 11)— y la tarifa por escalón de valor de Asturias
  (8, 9 y 10 por 100 sobre el valor íntegro), que es también la forma de sus tipos reducidos del 4 y
  el 6 por 100: el modelo separa las dos con `FormaDelTipo.escala` y `FormaDelTipo.tipoPorTramo`;
* la escala de dos tramos «reducido hasta el tope y general en el exceso» que usa Cantabria en su tipo
  reducido y en su cuota gradual —los primeros 300.000 euros del valor—, que describe el tipo general
  castellano-leonés y que la disposición adicional quinta balear impone a los tipos reducidos del 4, el
  2, el 1 y el 0,5 por 100 sobre los primeros 270.151,20 euros, como `escalaHastaYGeneral`, con su
  aritmética y sus teoremas;
* la selección por comunidad (`parametrosDeResto`), que devuelve el registro propio de las diez y
  delega en `ITPAJDAutonomico.parametrosDe` las cinco ya modeladas, de modo que la función es total
  sobre las diecisiete comunidades sin duplicar parámetros;
* los teoremas de la capa: que Aragón no tiene tipos reducidos por colectivo y que por eso liquida
  siempre la escala del art. 121-1, que el escalón asturiano grava el valor íntegro y no porciones,
  que Illes Balears coincide con la tarifa del 8 por 100 hasta 400.000 euros, que sin declarar la
  edad no se accede al tipo reducido de los jóvenes en Cantabria, y el recuento de las comunidades
  que reducen el TPO, el AJD y las que son de régimen común.

Simplificaciones:

* De cada norma se modelan los tipos de gravamen y los topes de valor del inmueble, no los demás
  requisitos del tipo reducido: renta y patrimonio de la unidad familiar, plazo de venta de la
  vivienda anterior, superficie, empadronamiento, financiación hipotecaria, número de viviendas en
  propiedad o destino efectivo de la vivienda. El hecho gravado los recibe ya calificados en el campo
  `colectivo`, y el modelo solo comprueba el colectivo, el valor, la edad y el destino de vivienda
  habitual.
  Caso: dos compradores de 30 años, uno con renta de 60.000 € y otro con 20.000 €, se modelan igual si
  los dos llegan con `colectivo := some .joven` y la misma base, aunque el art. 45.3 riojano exige la
  primera vivienda y el 19.9 castellano-manchego una financiación hipotecaria superior al 50 por 100.
  Fuente: las normas citadas en cada registro, que añaden esos requisitos a los tipos.
* El modelo no recoge las bonificaciones y deducciones autonómicas sobre la cuota (art. 58 LITPAJD):
  operan después de la cuota íntegra y no sobre el tipo, que es lo único que esta capa fija.
  Caso: la bonificación aragonesa del 12,5 por 100 de la cuota por adquisición de vivienda habitual
  de un menor de 35 años (art. 121-4) no se aplica en `cuotaTPO`; se resta después, sobre el
  resultado, y por eso Aragón figura sin tipos reducidos.
  Fuente: LITPAJD art. 58 (BOE-A-1993-25359) y Decreto Legislativo 1/2005 de Aragón
  (BOA-d-2005-90006), arts. 121-4, 121-5, 122-3 y 122-10.
* El tope de valor de Illes Balears **lo mueve la orden de la disposición adicional quinta**, y esa
  habilitación no se limita a la letra de las familias. La disposición adicional quinta 1 permite al
  consejero incrementar «la cuantía de 270.151,20 euros a que se refieren los artículos 10, 14 quater,
  17, 19 quater, 23, 48 y 50» —todos los topes y escalones de esos preceptos— hasta el 140 por 100, y
  le pone un suelo: «los importes que se establezcan en la orden … no podrán ser inferiores» al valor
  de una vivienda de precio limitado de 90 metros cuadrados a 1 de enero de 2026, 331.859,70 €. El
  apartado 2 fija además, «en todo caso», la forma del tipo: el 4 y el 2 por 100 gravan los primeros
  270.151,20 € y el resto de la base va al 8 por 100, y el 1 y el 0,5 por 100 los primeros 270.151,20 €
  y el resto al tipo general del art. 15, 1,5 por 100. La Orden 5/2026 fijó 307.089 € en Mallorca y
  270.151,20 € en Menorca —los dos por debajo del suelo— y 378.212 € en Eivissa y Formentera; la Orden
  13/2026, con efectos desde el 14 de junio de 2026, escribe 331.859,70 € en las dos primeras y
  378.211,68 € —el 140 por 100 exacto— en las dos últimas. El modelo toma el importe de Mallorca y
  Menorca en `importeDeLaOrdenBalear` y el 115 por 100 de ese importe, que es lo que enuncian las
  letras de las familias, en `topeBalearDeLasFamilias`.
  Caso: una vivienda habitual de 331.859,70 € en Mallorca accede al 4 por 100 del art. 10.c) y tributa
  15.742,72 € —el 4 por 100 de 270.151,20 más el 8 por 100 de 61.708,50—, y un céntimo más, 331.859,71 €,
  ya no accede y tributa los 26.548,77 € de la tarifa del art. 10.a).
  Fuente: Decreto Legislativo 1/2014 de Illes Balears (BOE-A-2014-6925), art. 10.c) y d), art. 15, art.
  17 y disposición adicional quinta 1 y 2, en la redacción de las disposiciones finales 67.4, 67.6 y
  67.9 de la Ley 4/2026, de 11 de junio (BOE-A-2026-15579, en vigor desde el 14 de junio de 2026); Orden
  5/2026, de 16 de marzo (BOIB núm. 34, de 17 de marzo de 2026, con efectos desde el 1 de marzo de
  2026), art. 3, y Orden 13/2026, de 22 de junio (BOIB núm. 80, de 25 de junio de 2026, con efectos
  desde el 14 de junio de 2026), arts. 2 y 3.
* La familia monoparental de categoría general y el importe de Eivissa y Formentera **no se separan**
  en el modelo. El art. 10.d).3.ª y el art. 17.2.c) reservan a la monoparental de categoría general un
  límite fijo de 270.151,20 €, más estrecho que el 115 por 100 de las demás familias, y `Colectivo` no
  la distingue de la ordinaria: la entrada `.familiaMonoparental` usa el tope de las familias, que es
  el más favorable de los dos. Y el hecho gravado tampoco lleva la isla: el modelo toma el importe de
  Mallorca y Menorca, que es el más bajo de los cuatro y el suelo que la ley garantiza, de modo que en
  Eivissa y Formentera —donde la orden fija 378.211,68 €— sobrestima la cuota de las compras que pasan
  del tope de Mallorca y no llegan al de Eivissa.
  Caso: una familia monoparental de categoría general que compra su vivienda habitual por 380.000 € en
  Mallorca no cumple el límite de 270.151,20 € que le fija el art. 10.d).3.ª y tributa los 30.400 € de
  la tarifa del art. 10.a), pero el modelo le aplica el tope de las familias y le liquida 14.190,92 €.
  Una compra de 400.000 € en Eivissa sí accede al tipo reducido —el tope insular es el 115 por 100 de
  378.211,68 €, 434.943,43 €— y liquida 15.790,92 €, mientras que el modelo, con el tope de Mallorca,
  le aplica la tarifa del art. 10.a), 32.000 €.
  Fuente: Decreto Legislativo 1/2014 (BOE-A-2014-6925), art. 10.d).3.ª y art. 17.2.c), y Orden 13/2026,
  de 22 de junio (BOIB núm. 80, de 25 de junio de 2026), art. 3.
* La tarifa balear es un **tipo medio**: el art. 10 manda calcular la cuota de la tarifa sobre el
  valor total del inmueble, dividirla por ese valor y aplicar el cociente a la base del sujeto pasivo.
  Con la base igual al valor total, el resultado coincide con la escala progresiva que el modelo usa,
  y difiere en las transmisiones de una cuota indivisa.
  Caso: un 50 por 100 de un inmueble de 800.000 €: la norma liquida 35.000 € —la mitad de los 70.000 €
  que da la tarifa sobre el valor total— y la escala del modelo, aplicada a una base de 400.000 €,
  liquida 32.000 €.
  Fuente: Decreto Legislativo 1/2014 (BOE-A-2014-6925), art. 10.a) y último párrafo.
* La tarifa asturiana del art. 26 se aplica al «valor íntegro del bien, con independencia de que la
  transmisión no se realice sobre la totalidad», y el modelo la aplica a la base liquidable.
  Caso: el 50 por 100 de un inmueble de 600.000 €: la norma toma el escalón del valor íntegro —el 10
  por 100— y el modelo, con una base de 300.000 €, toma el del 8 por 100.
  Fuente: Decreto Legislativo 2/2014 del Principado de Asturias (BOE-A-2015-945), art. 26.
* La condición de **segunda o ulterior** transmisión, que los arts. 27 y 32 bis asturianos exigen
  —también el tramo de zonas rurales del 32 bis, que solo alcanza a las segundas o ulteriores—, no se
  modela: `HechoGravado` no lleva el orden de la transmisión en la cadena de propietarios. Las entradas
  `.viviendaDeProteccionOficial` y `.municipioConDespoblacion` del registro aplican su tipo a cualquier
  adquisición del colectivo, de modo que sobrestiman el beneficio en la primera transmisión. El destino
  a vivienda habitual sí se comprueba en las dos, porque los dos preceptos lo exigen.
  Caso: la primera transmisión de una vivienda de 200.000 € que va a ser la vivienda habitual del
  adquirente en un concejo en riesgo de despoblación no accede al 6 por 100 del art. 32 bis —que reserva
  ese tramo a las segundas o ulteriores transmisiones— y tributa el 8 por 100 del art. 26, 16.000 €,
  pero el modelo le aplica el 6 por 100, 12.000 €. El destino a vivienda habitual, en cambio, sí se
  comprueba: una segunda residencia de 200.000 € no accede al 6 por 100 ni en la norma ni en el modelo,
  que liquidan los dos 16.000 €.
  Fuente: Decreto Legislativo 2/2014 (BOE-A-2015-945), arts. 27.1 y 32 bis.1, en la redacción de este
  último por el art. 39.18 a 20 de la Ley 5/2025, de 31 de diciembre (BOE-A-2026-2888).
* Las comunidades cuya norma no se modela aquí —las cinco de `ITPAJDAutonomico`, que ya lo están, y
  las forales— no se reparametrizan: `parametrosDeResto` delega en la capa anterior y, para las
  forales, en el supletorio del Estado.
  Caso: `(parametrosDeResto .madrid).tipoGeneralTPO` es el `.fijo 600` de la capa anterior y
  `(parametrosDeResto .paisVasco).normaPropia` es `false`.
  Fuente: LITPAJD arts. 11.1 y 31.2 (BOE-A-1993-25359), Ley 22/2009, art. 49 (BOE-A-2009-20375), que es
  el que fija el alcance de las competencias normativas en el ITP y el AJD, y Ley 12/2002, de 23 de
  mayo, del Concierto Económico con la Comunidad Autónoma del País Vasco (BOE-A-2002-9969) y Ley 28/1990,
  de 26 de diciembre, del Convenio Económico entre el Estado y la Comunidad Foral de Navarra
  (BOE-A-1990-31117), que atribuyen el impuesto a las haciendas forales.

Interpretaciones:

* Varias de las diez normas conceden su ventaja en la vivienda habitual —toda ella, en Aragón— como
  bonificación sobre la cuota y, las que además reducen el tipo, en una parte como tipo reducido. Solo
  lo segundo es un tipo: el modelo separa las dos cosas y no convierte una bonificación en un tipo,
  porque la bonificación se calcula sobre la cuota de otro tipo y no sobre la base.
  Caso: un menor de 40 años que compra su primera vivienda por 150.000 € en Canarias: la norma liquida
  el 5 por 100 del art. 31.1.a —7.500 €— y bonifica el 20 por 100 de esa cuota —1.500 €—, de modo que
  paga 6.000 €; `cuotaTPO` devuelve 7.500 € y la bonificación se resta después.
  Fuente: Decreto Legislativo 1/2009 de Canarias (BOC-j-2009-90008), arts. 31.1.a y 35.1.
* El tope de valor de los tipos reducidos se comprueba sobre la base liquidable, que es el mayor entre
  el valor de referencia y el precio escriturado (art. 10.2 LITPAJD), con el criterio que fija la capa
  anterior.
  Caso: vivienda escriturada por 255.000 € con valor de referencia de 245.000 € y tope de 240.000 €:
  la base son 255.000 €, el tope no se cumple y no hay tipo reducido.
  Fuente: LITPAJD art. 10.2 (BOE-A-1993-25359).

Duda:

* Cuando el adquirente pertenece a más de un colectivo, ninguna de las diez normas ordena los tipos
  reducidos: el modelo aplica el primero de la lista que cumple sus requisitos y ordena de más
  específico a más general. El orden, sin embargo, **no cambia la cuota**: `TipoReducido.aplica` exige
  que el hecho gravado declare el colectivo de la entrada —el hecho lo lleva en un solo campo—, y
  ninguna de las veinte listas repite un colectivo, de modo que a cada hecho le corresponde una sola
  entrada aplicable y el recorrido se detiene siempre en ella. El orden es, por eso, una decisión de
  presentación de quien parametriza y no un criterio interpretativo que haya que fijar aparte.
  Caso: en Castilla-La Mancha un menor de 36 años que además es miembro de una familia numerosa declara
  `.joven` y tributa el 3 por 100 del art. 19.9, 6.000 € sobre 200.000 €; el 6 por 100 del art. 19.2,
  que también le cuadra por ser su primera vivienda habitual, no llega a aplicarse porque el hecho no
  declara `.viviendaHabitual`.
  Fuente: Ley 8/2013 de Castilla-La Mancha (BOE-A-2014-1368), art. 19.2, 19.6 y 19.9, que no fijan
  preferencia.
* La misma duda alcanza a la lista de tipos reducidos de AJD, donde conviven el tipo reservado a un
  colectivo y el que la norma concede a cualquier adquirente de vivienda habitual: en Cantabria el 0,1
  por 100 del art. 13.4.a) para las familias numerosas y el 1 por 100 del art. 13.3 para toda
  adquisición de vivienda habitual pueden concurrir sobre la misma compra, y la norma no dice cuál
  prevalece. Tampoco aquí la elección mueve la cuota por el motivo del párrafo anterior. La Rioja tiene
  el problema inverso, entre dos colectivos —familias numerosas y personas con discapacidad— a los que
  reserva el mismo 0,1 por 100 del art. 49.1, de modo que allí la duda no cambia la cuota.
  Caso: una familia numerosa que adquiere su vivienda habitual por 200.000 € en Cantabria declara
  `.familiaNumerosa`, tributa el 0,1 por 100 del art. 13.4.a) —200 €— y no los 2.000 € del 1 por 100.
  Fuente: Decreto Legislativo 62/2008 de Cantabria (BOCT-c-2008-90028), arts. 13.3 y 13.4, y
  Ley 10/2017 de La Rioja (BOE-A-2017-13750), art. 49.1.
* Cantabria limita «los tipos reducidos establecidos en el presente artículo» a los primeros 300.000
  euros del valor del inmueble (art. 13.9, en la redacción de la Ley 5/2026), y no aclara si el 1 por
  100 del art. 13.3 para los documentos que protocolicen la adquisición de vivienda habitual queda
  dentro de ese límite. El modelo lo deja fuera —tipo único, sin tope— porque el art. 13.3 lo enuncia
  como el tipo general de esos documentos y no como un tipo reducido entre los de los apartados 4 a 8.
  Caso: vivienda habitual adquirida por 400.000 €: con la lectura adoptada la cuota gradual es el 1
  por 100 de la base —4.000 €— y con la otra sería el 1 por 100 de los primeros 300.000 € más el 1,5
  por 100 del exceso —4.500 €.
  Fuente: Decreto Legislativo 62/2008 de Cantabria (BOCT-c-2008-90028), art. 13.3 y 13.9.

No formalizado:

- Las bonificaciones autonómicas sobre la cuota no formalizadas: se aplican después de la cuota
  íntegra y no cambian el tipo. Son las de Aragón (arts. 121-4, 121-5, 121-8, 122-3 y 122-10),
  Canarias (arts. 35 y 35-bis), Castilla y León (arts. 27, 27 bis y 27 ter) y La Rioja (arts. 47 bis,
  50 y 53 bis), entre otras.
- Los tipos de TPO que no se reservan a un colectivo del hecho gravado ni a la calificación del
  inmueble no formalizados: el 3 por 100 aragonés del art. 121-3 y el 4 por 100 cántabro del art. 9.5
  y castellano-manchego del art. 19.4 —que exigen que la operación esté exenta de IVA y que el
  adquirente sea empresario con derecho a deducir—, el 2 por 100 murciano del art. 6.3, los tipos de
  sede social o centro de trabajo (Cantabria art. 9.8, Castilla-La Mancha art. 19.5, Castilla y León
  arts. 25.5 y 25.6, Extremadura arts. 42 y 43, Murcia art. 6.7, La Rioja art. 46) —el art. 19.7
  manchego grava a las empresas inmobiliarias y el 19.8 la transmisión de un patrimonio empresarial,
  que no son tipos de sede social— y los de las sociedades de garantía recíproca (Aragón art. 122-4,
  Canarias art. 37.2, Castilla y León art. 26.4, Extremadura art. 48, Murcia art. 7.2, La Rioja
  art. 51).
- El 0,05 por 100 de la cuota gradual cántabra para la vivienda habitual de quien tiene un grado de
  discapacidad igual o superior al 65 por 100 (art. 13.6), no formalizado: el hecho gravado declara el
  colectivo pero no el grado, y la entrada `.discapacidad` del registro se reserva al 0,1 por 100 del
  art. 13.4.b), que es el tipo del grado del 33 al 65 por 100.
  Caso: un comprador con discapacidad del 70 por 100 que documenta su vivienda habitual de 200.000 €
  liquida 100 € con el 0,05 por 100 del art. 13.6 y el modelo le aplica los 200 € del 0,1 por 100.
  Fuente: Decreto Legislativo 62/2008 de Cantabria (BOCT-c-2008-90028), arts. 13.4.b y 13.6.
- Los tipos de la modalidad de AJD que no dependen de un colectivo ni de la calificación del inmueble
  no formalizados: los de la renuncia a la exención del IVA —2 por 100 en Aragón (art. 122-2),
  Castilla y León (art. 26.1) y Cantabria (art. 13.7), 1,5 por 100 en Asturias (art. 36) y La Rioja
  (art. 52), 2,5 por 100 en Illes Balears (art. 19), Castilla-La Mancha (art. 21.4) y Murcia (art. 7.9)
  y 3 por 100 en Extremadura (art. 51)—; los de los préstamos con garantía hipotecaria (Asturias
  art. 34 bis, Cantabria art. 13.3 y Extremadura, 2 por 100); el 1,5 por 100 murciano de las
  transmisiones sujetas y no exentas al IVA (art. 7.8); los de sede social y centro de trabajo en
  municipios de las zonas despobladas de Castilla-La Mancha (art. 21.5); el 0,5 por 100 murciano de
  esos mismos documentos (art. 7.7); y los tipos incrementados por el valor del inmueble de Illes
  Balears (art. 17 bis, 2 por 100 desde 1.000.000 €).
- El 1 por 100 de la cuota gradual canaria para los documentos relativos a operaciones sujetas al IGIC
  o al IVA (art. 36, segundo inciso), no formalizado: el hecho gravado no declara el régimen del IVA
  de la operación previa. El modelo solo fija el 0,75 por 100 general.
  Caso: la escritura de una vivienda nueva de 200.000 € entregada con IVA soporta 2.000 € de cuota
  gradual —el 1 por 100 del art. 36— y el modelo devuelve 1.500 € con el 0,75 por 100.
  Fuente: Decreto Legislativo 1/2009 de Canarias (BOC-j-2009-90008), art. 36.
- Los tipos de TPO distintos del de inmuebles no formalizados: bienes muebles, vehículos, concesiones
  administrativas, arrendamientos y opciones de compra. El motor estatal ya los calcula con el
  supletorio del art. 11.1 y esta capa solo añade inmuebles y documentos notariales.
- La distinción por zonas de despoblación no formalizada: Castilla-La Mancha gradúa el tipo del 5 al 3
  por 100 en TPO (art. 19.2) y del 0,5 al 0,15 por 100 en AJD (art. 21.2) según la zona —riesgo,
  intensa o extrema despoblación— de la Ley 2/2021, y La Rioja remite al anexo I para el 3 por 100
  (art. 45.3). El hecho gravado solo declara la circunstancia «municipio con despoblación», sin su
  grado, de modo que esos tipos quedan fuera del registro; sí se modelan los que la norma reserva a la
  mera circunstancia (Asturias art. 32 bis, Cantabria arts. 9.3.e y 13.4.d, Castilla y León arts. 25.4
  y 26.3, La Rioja art. 45.3).
- Las comunidades autónomas de régimen foral no formalizadas: el ITP y el AJD no son tributos cedidos
  en el País Vasco y Navarra, que los regulan por concierto y convenio, de modo que `parametrosDeResto`
  les devuelve el supletorio del Estado y no una parametrización propia.
-/

namespace LeyEspanola.Territorial.ITPAJDAutonomicoResto

open LeyEspanola.ITPAJD
open LeyEspanola.Territorial.ITPAJDAutonomico

/-! ## Piezas comunes de las diez normas -/

/-- Escala de dos tramos que usan las normas que reducen el tipo hasta un tope de base y aplican el
tipo general al exceso: el tipo reducido grava la porción de base que no pasa del tope y el general, la
que lo excede. Cantabria la enuncia así en los apartados 2, 3 y 7 del art. 9 y en el 9 del art. 13; la
disposición adicional quinta balear, en sus apartados 2.a y 2.c, la impone a los tipos reducidos de sus
arts. 10 y 17 sobre los primeros 270.151,20 euros, con el tope de valor que fije la orden; y es también
la forma del tipo general castellano-leonés. -/
def escalaHastaYGeneral (tope : Centimos) (pb : PuntosBasicos) (pbGeneral : PuntosBasicos) :
    FormaDelTipo :=
  .escala [{ hasta := some tope, tipo := pb }, { hasta := none, tipo := pbGeneral }]

/-- Cuota de la escala de dos tramos: el tipo reducido sobre la base hasta el tope y el general sobre el
exceso. Es la comprobación de que la escala hace lo que la norma dice y no aplica el tipo reducido a
toda la base. -/
theorem escalaHastaYGeneral_cuota (tope : Centimos) (pb pbGeneral : PuntosBasicos)
    (base : Centimos) :
    (escalaHastaYGeneral tope pb pbGeneral).cuota base =
      aplicarPuntosBasicos (minCentimos base tope) pb +
        aplicarPuntosBasicos (base - minCentimos base tope) pbGeneral := by
  simp [escalaHastaYGeneral, FormaDelTipo.cuota, cuotaEscala, cuotaEscalaDesde, Tramo.porcion,
    Tramo.techo, minCentimos_cero]

/-- La cuota de la escala de dos tramos no baja al subir el tipo reducido ni el general. -/
theorem escalaHastaYGeneral_cuota_mono (tope p q r s : PuntosBasicos) (hpr : p ≤ r) (hqs : q ≤ s)
    (base : Centimos) :
    (escalaHastaYGeneral tope p q).cuota base ≤ (escalaHastaYGeneral tope r s).cuota base := by
  rw [escalaHastaYGeneral_cuota, escalaHastaYGeneral_cuota]
  exact Nat.add_le_add (aplicarPuntosBasicos_mono_tipo hpr _) (aplicarPuntosBasicos_mono_tipo hqs _)

/-- Si el primer corte de una escala no se alcanza, el mínimo de la base con el corte es la base: el
tramo no recorta nada. -/
theorem minCentimos_de_la_base (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  simp [h]

/-- Un tipo reducido solo se aplica al hecho gravado que declara **su** colectivo: es la razón de que,
cuando una lista no repite colectivos, su orden no pueda cambiar la cuota. -/
theorem colectivoDeLaEntradaQueAplica (t : TipoReducido) (cr : Criterios) (h : HechoGravado)
    (ha : t.aplica cr h = true) : h.colectivo = some t.colectivo := by
  unfold TipoReducido.aplica at ha
  simp only [Bool.and_eq_true, and_assoc] at ha
  exact decide_eq_true_eq.mp ha.2.1

/-- La lista de tipos reducidos no repite ningún colectivo. -/
def colectivosSinRepetir (ts : List TipoReducido) : Bool :=
  ts.all (fun t => decide ((ts.filter (fun u => decide (u.colectivo = t.colectivo))).length = 1))

/-- La comunidad tiene una lista de tipos reducidos de TPO de vivienda habitual, como valor de
decisión. -/
def tieneReducidosDeTPO (p : ParametrosITPAJDAutonomico) : Bool :=
  !p.tiposReducidosViviendaHabitual.isEmpty

/-- La comunidad tiene una lista de tipos reducidos de la cuota gradual de AJD, como valor de
decisión. -/
def tieneReducidosDeAJD (p : ParametrosITPAJDAutonomico) : Bool :=
  !p.tiposReducidosAJD.isEmpty

/-- La comunidad reduce el tipo de TPO de la vivienda habitual para algún colectivo. -/
def ReduceElTPO (p : ParametrosITPAJDAutonomico) : Prop :=
  tieneReducidosDeTPO p = true

instance (p : ParametrosITPAJDAutonomico) : Decidable (ReduceElTPO p) :=
  inferInstanceAs (Decidable (_ = true))

/-- La comunidad reduce la cuota gradual de AJD para algún colectivo. -/
def ReduceElAJD (p : ParametrosITPAJDAutonomico) : Prop :=
  tieneReducidosDeAJD p = true

instance (p : ParametrosITPAJDAutonomico) : Decidable (ReduceElAJD p) :=
  inferInstanceAs (Decidable (_ = true))

/-! ## Parametrizaciones autonómicas -/

/-- Aragón: escala progresiva del 8, el 8,5, el 9, el 9,5 y el 10 por 100 en TPO de inmuebles, sin
tipos reducidos por colectivo, y 1,5 por 100 en la cuota gradual de AJD notarial, también sin tipos
reducidos.

Norma: Decreto Legislativo 1/2005, de 26 de septiembre, del Gobierno de Aragón, por el que se aprueba
el texto refundido de las disposiciones dictadas por la Comunidad Autónoma de Aragón en materia de
tributos cedidos (BOA-d-2005-90006), art. 121-1 (escala de las operaciones inmobiliarias, en la
redacción del art. 2.1 de la Ley 10/2015, de 28 de diciembre, con efectos desde el 1 de enero de 2016),
art. 122-1 (tipo general del 1,5 por 100 de los documentos notariales) y art. 122-2 (2 por 100 de la
renuncia a la exención del IVA).

Interpretación: la escala aragonesa es **progresiva**, no un tipo por escalón de valor: el tipo de cada
tramo grava solo la porción de base comprendida en él. La propia norma lo confirma con su columna de
«cuota íntegra» —32.000 € al llegar a 400.000, 36.250 € a 450.000, 40.750 € a 500.000 y 64.500 € a
750.000—, que son exactamente los acumulados de la escala por tramos y no los del tipo del escalón
aplicado a la base entera.
Caso: un inmueble de 800.000 € tributa 69.500 € (400.000 al 8 por 100, 50.000 al 8,5 por 100, 50.000
al 9 por 100, 250.000 al 9,5 por 100 y los últimos 50.000 al 10 por 100) y no los 80.000 € del 10 por
100 sobre la base entera.
Fuente: Decreto Legislativo 1/2005 (BOA-d-2005-90006), art. 121-1.

Interpretación: Aragón no reserva ningún tipo reducido de TPO ni de AJD a los colectivos protegidos; su
ventaja para la vivienda habitual es una **bonificación sobre la cuota** —el 12,5 por 100 para los
menores de 35 años, las personas con discapacidad del 65 por 100 y las mujeres víctimas de violencia
hasta 100.000 € de valor, el 50 por 100 para las familias numerosas y el 30 por 100 del concepto de AJD
para los mismos colectivos—, que esta capa no recoge porque no es un tipo. Por eso las dos listas del
registro quedan vacías.
Caso: un menor de 35 años que compra su vivienda habitual por 100.000 € en Aragón liquida 8.000 € de
TPO —el 8 por 100 de la escala— y después resta la bonificación de 1.000 € del art. 121-4; el modelo
devuelve 8.000 €.
Fuente: Decreto Legislativo 1/2005 (BOA-d-2005-90006), arts. 121-3, 121-4, 121-5, 121-8, 122-3 y
122-10. -/
def aragon : ParametrosITPAJDAutonomico where
  comunidad := .aragon
  norma := "Decreto Legislativo 1/2005 (BOA-d-2005-90006), arts. 121-1, 122-1 y 122-2"
  tipoGeneralTPO :=
    .escala [{ hasta := some (euros 400000), tipo := 800 },
             { hasta := some (euros 450000), tipo := 850 },
             { hasta := some (euros 500000), tipo := 900 },
             { hasta := some (euros 750000), tipo := 950 },
             { hasta := none, tipo := 1000 }]
  tiposReducidosViviendaHabitual := []
  tipoGeneralAJD := 150
  tiposReducidosAJD := []

/-- Asturias: 8, 9 y 10 por 100 en TPO de inmuebles según el valor del bien, 3 por 100 para las
segundas o ulteriores transmisiones de vivienda de protección pública que vayan a constituir la vivienda
habitual del adquirente, 4 o 6 por 100 para la vivienda habitual de los colectivos protegidos; 1,2 por
100 en AJD notarial y 0,3 por 100 para la vivienda de protección pública adquirida con ayudas.

Norma: Decreto Legislativo 2/2014, de 22 de octubre, por el que se aprueba el texto refundido de las
disposiciones legales del Principado de Asturias en materia de tributos cedidos por el Estado
(BOE-A-2015-945), art. 26 (tarifa de inmuebles), art. 27 (3 por 100 de las viviendas de protección
pública), art. 32 bis (4 y 6 por 100 de la vivienda habitual de los jóvenes de hasta 35 años, las
familias numerosas y monoparentales, las mujeres víctimas de violencia de género y las zonas rurales en
riesgo de despoblamiento, en la redacción de la Ley 5/2025, de 31 de diciembre), art. 34 (1,2 por 100
general de AJD) y art. 35 (0,3 por 100 de las viviendas de protección pública con ayudas).

Interpretación: la tarifa asturiana es un **tipo por escalón de valor**, no una escala progresiva: el
art. 26 manda aplicar «el tipo de gravamen que resulte de la siguiente tarifa atendiendo al valor
íntegro del bien», de modo que el 9 por 100 grava toda la base cuando el inmueble pasa de 300.000 € y
no solo el exceso.
Caso: un inmueble de 400.000 € tributa 36.000 € —el 9 por 100 de la base entera— y no 33.000 € (el 8
por 100 de 300.000 más el 9 por 100 de 100.000, que es lo que daría una escala).
Fuente: Decreto Legislativo 2/2014 (BOE-A-2015-945), art. 26.

Interpretación: los tipos reducidos del art. 32 bis vuelven a ser un tipo por escalón de valor —4 por
100 hasta 150.000 € y 6 por 100 por encima, sobre el valor del inmueble—, de modo que el modelo los
parametriza con `tipoPorTramo` y no con `escala`.
Caso: un menor de 35 años que compra su vivienda habitual por 200.000 € tributa 12.000 € —el 6 por 100
de la base entera— y no los 9.000 € que daría el 4 por 100 de 150.000 más el 6 por 100 de 50.000.
Fuente: Decreto Legislativo 2/2014 (BOE-A-2015-945), art. 32 bis, y Ley 5/2025 (BOE-A-2026-2888), que
modificó su rúbrica y su apartado 1. -/
def asturias : ParametrosITPAJDAutonomico where
  comunidad := .asturias
  norma := "Decreto Legislativo 2/2014 (BOE-A-2015-945), arts. 26, 27, 32 bis, 34 y 35"
  tipoGeneralTPO :=
    .tipoPorTramo [{ hasta := some (euros 300000), tipo := 800 },
                   { hasta := some (euros 500000), tipo := 900 },
                   { hasta := none, tipo := 1000 }]
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 300 },
     { colectivo := .joven,
       tipo := .tipoPorTramo [{ hasta := some (euros 150000), tipo := 400 },
                              { hasta := none, tipo := 600 }],
       edadMaximaDelAdquirente := some 35 },
     { colectivo := .familiaNumerosa,
       tipo := .tipoPorTramo [{ hasta := some (euros 150000), tipo := 400 },
                              { hasta := none, tipo := 600 }] },
     { colectivo := .familiaMonoparental,
       tipo := .tipoPorTramo [{ hasta := some (euros 150000), tipo := 400 },
                              { hasta := none, tipo := 600 }] },
     { colectivo := .victimaDeViolencia,
       tipo := .tipoPorTramo [{ hasta := some (euros 150000), tipo := 400 },
                              { hasta := none, tipo := 600 }] },
     { colectivo := .municipioConDespoblacion,
       tipo := .tipoPorTramo [{ hasta := some (euros 150000), tipo := 400 },
                              { hasta := none, tipo := 600 }] }]
  tipoGeneralAJD := 120
  tiposReducidosAJD := [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 30 }]

/-- Importe que la orden de la disposición adicional quinta fija para el inmueble en Mallorca y Menorca:
331.859,70 €. La Ley 4/2026 lo escribe como **suelo** —los importes de la orden «no podrán ser
inferiores al valor de una vivienda de precio limitado de 90 metros cuadrados útiles tipo 2 en un
municipio A y calificación energética A, a 1 de enero de 2026»— y la Orden 13/2026 lo escribe además
como el importe de la tabla de su art. 3 para las dos islas, porque los de la Orden 5/2026 —307.089 €
en Mallorca y 270.151,20 € en Menorca— quedaban por debajo y no pueden prevalecer frente a la ley. En
Eivissa y Formentera la orden fija 378.211,68 €, el 140 por 100 exacto de 270.151,20 € que la Orden
13/2026 corrige del redondeo anterior; el modelo parametriza el importe de Mallorca y Menorca, que es
el más bajo de los dos, y por eso no lo necesita.
Caso: una vivienda habitual de 331.859,70 € en Mallorca accede al 4 por 100 del art. 10.c) y tributa
15.742,72 € —el 4 por 100 de 270.151,20 más el 8 por 100 de 61.708,50—, y un céntimo más, 331.859,71 €,
no accede y tributa los 26.548,77 € de la tarifa del art. 10.a).
Fuente: Decreto Legislativo 1/2014 de Illes Balears (BOE-A-2014-6925), disposición adicional quinta 1,
párrafo segundo, en la redacción de la disposición final 67.9 de la Ley 4/2026, de 11 de junio
(BOE-A-2026-15579, en vigor desde el 14 de junio de 2026); Orden 5/2026, de 16 de marzo (BOIB núm. 34,
de 17 de marzo de 2026, con efectos desde el 1 de marzo de 2026), art. 3, y Orden 13/2026, de 22 de
junio (BOIB núm. 80, de 25 de junio de 2026, con efectos desde el 14 de junio de 2026), arts. 2 y 3. -/
def importeDeLaOrdenBalear : Centimos := eurosC 331859 70

/-- Tope de valor del tipo reducido de las familias numerosas y monoparentales de Illes Balears: el 115
por 100 del importe que la orden de la disposición adicional quinta fija para el inmueble —así lo
enuncian el art. 10.d).3.ª y el art. 17.2.c)—, que en Mallorca y Menorca es `importeDeLaOrdenBalear`,
331.859,70 €, de modo que el tope es 381.638,655 € y el modelo lo recorta al céntimo entero: 381.638,65 €
lo cumple y 381.638,66 € ya no, porque supera el 115 por 100. Es un parámetro y no una constante del
texto porque la orden lo fija por islas y lo revisa cada año: en Eivissa y Formentera el mismo cálculo
sobre los 378.211,68 € de la orden da 434.943,43 €. La familia monoparental de categoría general tiene,
en cambio, un límite fijo de 270.151,20 € que el registro no puede separar del de la ordinaria.
Caso: una familia numerosa que compra su vivienda habitual por 280.000 € en Mallorca cumple el tope y
tributa 6.190,92 € —el 2 por 100 de 270.151,20 más el 8 por 100 de 9.848,80—; la misma compra por
400.000 € no lo cumple y tributa la tarifa del art. 10.a), 32.000 €.
Fuente: Decreto Legislativo 1/2014 de Illes Balears (BOE-A-2014-6925), art. 10.d).3.ª, art. 17.2.c) y
disposición adicional quinta 1, párrafo segundo, en la redacción de las disposiciones finales 67.4, 67.6
y 67.9 de la Ley 4/2026, de 11 de junio (BOE-A-2026-15579, en vigor desde el 14 de junio de 2026);
Orden 5/2026, de 16 de marzo (BOIB núm. 34, de 17 de marzo de 2026, con efectos desde el 1 de marzo de
2026), y Orden 13/2026, de 22 de junio (BOIB núm. 80, de 25 de junio de 2026, con efectos desde el 14
de junio de 2026). -/
def topeBalearDeLasFamilias : Centimos := eurosC 381638 65

/-- El tope de las familias es el mayor importe en céntimos que no supera el 115 por 100 del importe de
la orden: 381.638,65 € lo cumple y 381.638,66 € ya lo supera. El medio céntimo que sobra no es un
redondeo del modelo sino el resultado de truncar, porque la ley habla de un valor en euros y la cuota se
liquida en céntimos enteros. -/
theorem topeBalearDeLasFamilias_es_el_mayor_del_115_por_100 :
    topeBalearDeLasFamilias * 100 ≤ importeDeLaOrdenBalear * 115 ∧
      importeDeLaOrdenBalear * 115 < (topeBalearDeLasFamilias + 1) * 100 := by
  decide

/-- Illes Balears: escala progresiva del 8, el 9, el 10, el 12 y el 13 por 100 en TPO de inmuebles; 4
por 100 —sobre los primeros 270.151,20 € y al 8 por 100 en el exceso— para la vivienda habitual de
hasta el importe de la orden, 2 por 100 con el mismo escalón para la de los menores de 36 años, las
personas con discapacidad y las familias numerosas y monoparentales; 1,5 por 100 en AJD notarial, 1 por
100 —sobre los primeros 270.151,20 € y al 1,5 por 100 del art. 15 en el exceso— para la primera
vivienda habitual y 0,5 por 100 con el mismo escalón para la de esos mismos colectivos.

Norma: Decreto Legislativo 1/2014, de 6 de junio, por el que se aprueba el texto refundido de las
disposiciones legales de la Comunidad Autónoma de las Illes Balears en materia de tributos cedidos por
el Estado (BOE-A-2014-6925), art. 10 (tarifa de inmuebles y tipos reducidos de la vivienda habitual, en
la redacción de la Ley 4/2026, de 11 de junio, para la letra d.3.ª), art. 15 (1,5 por 100 general de
AJD), art. 17 (1 por 100 de la primera vivienda habitual y 0,5 por 100 de los colectivos, en la
redacción de la Ley 4/2026, que sustituyó el 1,2 por 100 anterior) y disposición adicional quinta 1 y 2
(habilitación de la orden, su suelo de 331.859,70 € y el escalón del 8 y del 1,5 por 100).

Interpretación: la tarifa balear se publica como **tipo medio** —cuota de la tarifa sobre el valor
total, dividida por ese valor y aplicada a la base—, y el modelo la parametriza como la escala
progresiva que da el mismo resultado cuando la base es el valor total; los dos coinciden en los puntos
de la propia tarifa.
Caso: un inmueble de 1.000.000 € tributa 90.000 € —32.000 € de los primeros 400.000 al 8 por 100,
18.000 € de los 200.000 siguientes al 9 por 100 y 40.000 € de los 400.000 siguientes al 10 por 100—,
que es la cuota íntegra que la norma escribe en su tarifa para ese valor.
Fuente: Decreto Legislativo 1/2014 (BOE-A-2014-6925), art. 10.a).

Interpretación: el escalón de valor de la disposición adicional quinta 2.a) y 2.c) es **el mismo en las
cinco entradas** —los primeros 270.151,20 € al tipo reducido y el exceso al tipo general, el 8 por 100
en la modalidad de TPO y el 1,5 por 100 del art. 15 en la cuota gradual— y lo que cambia de una letra a
otra es el **techo**: el importe de la orden, 331.859,70 €, en la letra c) del art. 10 y en el art. 17.1,
en las letras d).1.ª y 2.ª y en el art. 17.2.a) y b), que se remiten a la letra c) anterior, y el 115
por 100 de ese importe, 381.638,65 €, en la letra d).3.ª y en el art. 17.2.c), que lo enuncian. Ninguna
de las cinco grava, por tanto, la base entera con un tipo único.
Caso: un menor de 36 años que compra su primera vivienda por 300.000 € en Mallorca tributa 7.790,92 €
—el 2 por 100 de 270.151,20 más el 8 por 100 de 29.848,80— y no los 24.000 € del 2 por 100 sobre la
base entera; por 400.000 € no accede al tipo reducido y tributa los 32.000 € de la tarifa.
Fuente: Decreto Legislativo 1/2014 (BOE-A-2014-6925), art. 10.c) y d), art. 17.1 y 2 y disposición
adicional quinta 1 y 2.a) y 2.c), y Orden 13/2026, de 22 de junio (BOIB núm. 80, de 25 de junio de
2026), art. 2.3 y 4. -/
def illesBalears : ParametrosITPAJDAutonomico where
  comunidad := .illesBalears
  norma := "Decreto Legislativo 1/2014 (BOE-A-2014-6925), arts. 10, 15 y 17"
  tipoGeneralTPO :=
    .escala [{ hasta := some (euros 400000), tipo := 800 },
             { hasta := some (euros 600000), tipo := 900 },
             { hasta := some (euros 1000000), tipo := 1000 },
             { hasta := some (euros 2000000), tipo := 1200 },
             { hasta := none, tipo := 1300 }]
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear, edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear },
     { colectivo := .familiaNumerosa,
       tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .familiaMonoparental,
       tipo := escalaHastaYGeneral (eurosC 270151 20) 200 800,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .viviendaHabitual, tipo := escalaHastaYGeneral (eurosC 270151 20) 400 800,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .joven, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear, edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear },
     { colectivo := .familiaNumerosa, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .familiaMonoparental, tipo := escalaHastaYGeneral (eurosC 270151 20) 50 150,
       valorMaximoDelInmueble := some topeBalearDeLasFamilias },
     { colectivo := .viviendaHabitual, tipo := escalaHastaYGeneral (eurosC 270151 20) 100 150,
       valorMaximoDelInmueble := some importeDeLaOrdenBalear }]

/-- Canarias: 6,5 por 100 general en TPO de inmuebles, 5 por 100 para la vivienda habitual de hasta
200.000 € de base, 1 por 100 para las familias numerosas, las personas con discapacidad del 65 por 100
y las familias monoparentales y 0 por 100 para la primera vivienda protegida; 0,75 por 100 en AJD
notarial y 0,4 por 100 para la vivienda habitual de esos colectivos.

Norma: Decreto Legislativo 1/2009, de 21 de abril, por el que se aprueba el texto refundido de las
disposiciones legales vigentes dictadas por la Comunidad Autónoma de Canarias en materia de tributos
cedidos (BOC-j-2009-90008), art. 31.1.a (6,5 por 100 general y 5 por 100 de la vivienda habitual),
art. 32 (1 por 100 de las familias numerosas), art. 33 (1 por 100 de las personas con discapacidad del
65 por 100), art. 33-bis (1 por 100 de las familias monoparentales), art. 34 (0 por 100 de la primera
vivienda protegida), art. 36 (0,75 por 100 general de AJD) y art. 37.1 (0,4 por 100 de la vivienda
habitual de esos colectivos).

Interpretación: el 0 por 100 del art. 34 es un tipo reducido y no una exención: la norma lo enuncia
como «el tipo de gravamen aplicable ... será del 0%», de modo que la cuota es cero pero el hecho sigue
sujeto y declarado.
Caso: una vivienda protegida de 150.000 € adquirida como primera vivienda habitual liquida 0 €; la
misma vivienda como segunda residencia no accede al art. 34 —exige ese destino— y tributa el 6,5 por
100, 9.750 €.
Fuente: Decreto Legislativo 1/2009 (BOC-j-2009-90008), art. 34.

Interpretación: la bonificación del 20 por 100 del art. 35 opera sobre la cuota del 5 por 100 y no es
un tipo; el modelo no la incorpora al tipo del 4 por 100 aunque el resultado coincida, porque la norma
la configura como minoración de una cuota ya calculada.
Caso: un menor de 40 años que compra su primera vivienda por 150.000 € liquida 7.500 € por el 5 por
100 y 1.500 € de bonificación —6.000 €—, y el modelo devuelve los 7.500 € del tipo.
Fuente: Decreto Legislativo 1/2009 (BOC-j-2009-90008), arts. 31.1.a y 35, en la redacción de la
Ley 9/2025, de 23 de diciembre (BOE-A-2026-7560). -/
def canarias : ParametrosITPAJDAutonomico where
  comunidad := .canarias
  norma := "Decreto Legislativo 1/2009 (BOC-j-2009-90008), arts. 31 a 34, 36 y 37"
  tipoGeneralTPO := .fijo 650
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 0 },
     { colectivo := .familiaNumerosa, tipo := .fijo 100 },
     { colectivo := .discapacidad, tipo := .fijo 100 },
     { colectivo := .familiaMonoparental, tipo := .fijo 100 },
     { colectivo := .viviendaHabitual, tipo := .fijo 500,
       valorMaximoDelInmueble := some (euros 200000) }]
  tipoGeneralAJD := 75
  tiposReducidosAJD :=
    [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 40 },
     { colectivo := .familiaNumerosa, tipo := .fijo 40 },
     { colectivo := .discapacidad, tipo := .fijo 40 },
     { colectivo := .familiaMonoparental, tipo := .fijo 40 },
     { colectivo := .joven, tipo := .fijo 40,
       valorMaximoDelInmueble := some (euros 200000), edadMaximaDelAdquirente := some 40 },
     { colectivo := .victimaDeViolencia, tipo := .fijo 40,
       valorMaximoDelInmueble := some (euros 200000) }]

/-- Cantabria: 9 por 100 general en TPO de inmuebles, 7 por 100 para la vivienda habitual hasta
300.000 € —con el 9 por 100 en el exceso—, 4 por 100 para la de las familias numerosas y
monoparentales, las personas con discapacidad del 33 al 65 por 100, los menores de 40 años, las
viviendas de protección pública y los municipios en riesgo de despoblamiento, y 3 por 100 para la de
las personas con discapacidad del 65 por 100; 1,5 por 100 en AJD notarial, 1 por 100 para la vivienda
habitual y 0,1 por 100 para la de esos colectivos.

Norma: Decreto Legislativo 62/2008, de 19 de junio, por el que se aprueba el texto refundido de la Ley
de Medidas Fiscales en materia de Tributos cedidos por el Estado (BOCT-c-2008-90028), art. 9 (tipos de
TPO de inmuebles, en la redacción de la Ley 5/2026, de 28 de abril) y art. 13 (tipos de AJD).

Interpretación: el apartado 7 del art. 9 limita los tipos reducidos a los primeros 300.000 € del valor
del inmueble y manda aplicar el tipo general al exceso, de modo que el 4 por 100 cántabro no es un tipo
único con tope sino una escala de dos tramos: 4 por 100 hasta 300.000 € y 9 por 100 en adelante. El
modelo la expresa con `escalaHastaYGeneral`.
Caso: un menor de 40 años que compra por 400.000 € tributa 21.000 € —12.000 € de los primeros
300.000 al 4 por 100 y 9.000 € de los 100.000 restantes al 9 por 100— y no 16.000 € —el 4 por 100 de
toda la base— ni 36.000 € —el 9 por 100 de toda la base—.
Fuente: Decreto Legislativo 62/2008 (BOCT-c-2008-90028), arts. 9.3 y 9.7.

Interpretación: el 1 por 100 del art. 13.3 para los documentos que protocolicen la adquisición de
vivienda habitual se modela como tipo único y sin tope, porque la norma lo enuncia como el tipo de esos
documentos y no entre los tipos reducidos de los apartados 4 a 8 a los que el apartado 9 limita a
300.000 €.
Caso: una vivienda habitual de 200.000 € soporta 2.000 € de cuota gradual y no los 3.000 € del 1,5 por
100 general; la duda sobre el exceso de 300.000 € está en el apartado «Duda» del módulo.
Fuente: Decreto Legislativo 62/2008 (BOCT-c-2008-90028), arts. 13.3, 13.4 y 13.9.

Interpretación: el 3 por 100 del art. 9.6 para las personas con discapacidad del 65 por 100 o más
convive con el 4 por 100 del art. 9.3.b para las del 33 al 65 por 100, y el hecho gravado no declara el
grado; el modelo reserva la entrada `.discapacidad` al 4 por 100, que es el tipo del grado mínimo que
la norma exige, y deja el 3 por 100 fuera del registro.
Caso: un comprador con discapacidad del 70 por 100 de una vivienda de 200.000 € liquida 6.000 € con el
3 por 100 del art. 9.6 y el modelo le aplica 8.000 € con el 4 por 100 del art. 9.3.b.
Fuente: Decreto Legislativo 62/2008 (BOCT-c-2008-90028), arts. 9.3.b y 9.6. -/
def cantabria : ParametrosITPAJDAutonomico where
  comunidad := .cantabria
  norma := "Decreto Legislativo 62/2008 (BOCT-c-2008-90028), arts. 9 y 13"
  tipoGeneralTPO := .fijo 900
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := escalaHastaYGeneral (euros 300000) 400 900,
       edadMaximaDelAdquirente := some 39 },
     { colectivo := .familiaNumerosa, tipo := escalaHastaYGeneral (euros 300000) 400 900 },
     { colectivo := .familiaMonoparental, tipo := escalaHastaYGeneral (euros 300000) 400 900 },
     { colectivo := .discapacidad, tipo := escalaHastaYGeneral (euros 300000) 400 900 },
     { colectivo := .municipioConDespoblacion, tipo := escalaHastaYGeneral (euros 300000) 400 900 },
     { colectivo := .viviendaDeProteccionOficial, tipo := escalaHastaYGeneral (euros 300000) 400 900 },
     { colectivo := .viviendaHabitual, tipo := escalaHastaYGeneral (euros 300000) 700 900 }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .familiaNumerosa, tipo := escalaHastaYGeneral (euros 300000) 10 150 },
     { colectivo := .familiaMonoparental, tipo := escalaHastaYGeneral (euros 300000) 10 150 },
     { colectivo := .discapacidad, tipo := escalaHastaYGeneral (euros 300000) 10 150 },
     { colectivo := .joven, tipo := escalaHastaYGeneral (euros 300000) 10 150,
       edadMaximaDelAdquirente := some 39 },
     { colectivo := .municipioConDespoblacion, tipo := escalaHastaYGeneral (euros 300000) 10 150 },
     { colectivo := .viviendaDeProteccionOficial, tipo := .fijo 10,
       exigeViviendaHabitual := false },
     { colectivo := .viviendaHabitual, tipo := .fijo 100 }]

/-- Castilla-La Mancha: 9 por 100 general en TPO de inmuebles, 6 por 100 para la primera vivienda
habitual de hasta 240.000 €, 5 por 100 para la de las personas con discapacidad del 65 por 100 y las
familias numerosas y monoparentales y 3 por 100 para la de los menores de 36 años; 1,5 por 100 en AJD
notarial y 0,75, 0,5 y 0,25 por 100 para esos mismos colectivos.

Norma: Ley 8/2013, de 21 de noviembre, de Medidas Tributarias de Castilla-La Mancha (BOE-A-2014-1368),
art. 19 (tipos de TPO, con los apartados 6 y 9 añadidos por la Ley 1/2022, de 14 de enero, y por la
Ley 1/2026, de 26 de marzo) y art. 21 (tipos de AJD), con el concepto de vivienda habitual del art. 22.

Interpretación: los cuatro tipos reducidos manchegos comparten el tope de 240.000 € del valor de la
vivienda pero el modelo los ordena del más favorable al más general —3, 5, 5, 5 y 6 por 100— para que
el 6 por 100 de cualquier adquirente no absorba a los colectivos que la norma quiere favorecer; el
texto no fija ese orden.
Caso: una familia numerosa que compra su primera vivienda habitual por 200.000 € declara
`.familiaNumerosa` y tributa 10.000 € —el 5 por 100 del art. 19.6— y no los 12.000 € del 6 por 100.
Fuente: Ley 8/2013 (BOE-A-2014-1368), art. 19.2, 19.6 y 19.9.

Interpretación: la gradación por zonas de despoblación del art. 19.2 —5, 4 y 3 por 100— y la del
art. 21.2 —0,5, 0,25 y 0,15 por 100— no se modelan porque el hecho gravado declara la circunstancia
«municipio con despoblación» pero no su grado; queda en el apartado «No formalizado».
Caso: una primera vivienda habitual de 150.000 € en un municipio de extrema despoblación tributa el 3
por 100 —4.500 €— y el modelo le aplica el 6 por 100 —9.000 €—.
Fuente: Ley 8/2013 (BOE-A-2014-1368), arts. 19.2 y 21.2, y Ley 2/2021, de 7 de mayo
(BOE-A-2021-11513), arts. 12 y 13. -/
def castillaLaMancha : ParametrosITPAJDAutonomico where
  comunidad := .castillaLaMancha
  norma := "Ley 8/2013 (BOE-A-2014-1368), arts. 19, 21 y 22"
  tipoGeneralTPO := .fijo 900
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := .fijo 300,
       valorMaximoDelInmueble := some (euros 240000), edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := .fijo 500,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .familiaNumerosa, tipo := .fijo 500,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .familiaMonoparental, tipo := .fijo 500,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 600,
       valorMaximoDelInmueble := some (euros 240000) }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .joven, tipo := .fijo 25,
       valorMaximoDelInmueble := some (euros 240000), edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .familiaNumerosa, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .familiaMonoparental, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 75,
       valorMaximoDelInmueble := some (euros 240000) }]

/-- Castilla y León: 8 por 100 en TPO de inmuebles hasta 250.000 € de base y 10 por 100 en el exceso,
4 por 100 para la vivienda habitual de las familias numerosas, las personas con discapacidad del 65 por
100, los menores de 36 años y las viviendas protegidas, y 0,01 por 100 para la de los menores de 36 años
en los municipios en riesgo de despoblación; 1,5 por 100 en AJD notarial, 0,5 por 100 para los mismos
colectivos y 0,01 por 100 para los jóvenes de esos municipios.

Norma: Decreto Legislativo 1/2013, de 12 de septiembre, por el que se aprueba el texto refundido de las
disposiciones legales de la Comunidad de Castilla y León en materia de tributos propios y cedidos
(BOCL-h-2013-90254), art. 24 (tipos generales), art. 25 (tipos incrementados y reducidos de TPO) y
art. 26 (tipos de AJD), con los municipios del art. 7.1.c).

Interpretación: el tipo general castellano-leonés del 8 por 100 del art. 24.1.a) no es único: el
art. 25.1 manda aplicar «el tipo general a esta cantidad [250.000 €] y un tipo incrementado del 10 por
100 a la parte de la base que exceda», de modo que la regla general es una escala progresiva de dos
tramos y el modelo la parametriza como tal.
Caso: un inmueble de 500.000 € tributa 45.000 € —20.000 € de los primeros 250.000 al 8 por 100 y
25.000 € de los 250.000 restantes al 10 por 100— y no 40.000 € —el 8 por 100 de toda la base— ni
50.000 € —el 10 por 100 de toda la base—.
Fuente: Decreto Legislativo 1/2013 (BOCL-h-2013-90254), arts. 24.1.a y 25.1.

Interpretación: el 0,01 por 100 de los apartados 4 del art. 25 y 3 del art. 26 exige dos condiciones
—menos de 36 años y vivienda en un municipio del art. 7.1.c)— que el modelo expresa con una entrada
`.municipioConDespoblacion` a la que añade el límite de edad del adquirente, de modo que no basta con
declarar el municipio.
Caso: un comprador de 45 años de una vivienda de 200.000 € en un municipio en riesgo de despoblación no
accede al 0,01 por 100 y tributa el 8 por 100, 16.000 €; el de 30 años tributa 20 €.
Fuente: Decreto Legislativo 1/2013 (BOCL-h-2013-90254), arts. 25.3, 25.4, 26.2 y 26.3. -/
def castillaYLeon : ParametrosITPAJDAutonomico where
  comunidad := .castillaYLeon
  norma := "Decreto Legislativo 1/2013 (BOCL-h-2013-90254), arts. 24, 25 y 26"
  tipoGeneralTPO := escalaHastaYGeneral (euros 250000) 800 1000
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := .fijo 400, edadMaximaDelAdquirente := some 35 },
     { colectivo := .familiaNumerosa, tipo := .fijo 400 },
     { colectivo := .discapacidad, tipo := .fijo 400 },
     { colectivo := .viviendaDeProteccionOficial, tipo := .fijo 400 },
     { colectivo := .municipioConDespoblacion, tipo := .fijo 1, edadMaximaDelAdquirente := some 35 }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .joven, tipo := .fijo 50, edadMaximaDelAdquirente := some 35 },
     { colectivo := .familiaNumerosa, tipo := .fijo 50 },
     { colectivo := .discapacidad, tipo := .fijo 50 },
     { colectivo := .viviendaDeProteccionOficial, tipo := .fijo 50 },
     { colectivo := .municipioConDespoblacion, tipo := .fijo 1, edadMaximaDelAdquirente := some 35 }]

/-- Extremadura: escala progresiva del 8, el 10 y el 11 por 100 en TPO de inmuebles, 4 por 100 para la
vivienda habitual de hasta 200.000 € de las viviendas protegidas, los menores de 36 años, las familias
numerosas y las personas con discapacidad del 65 por 100; 1,5 por 100 en AJD notarial, 0,5 por 100 para
la vivienda habitual de hasta 200.000 € y 0,1 por 100 para la vivienda protegida.

Norma: Decreto Legislativo 1/2018, de 10 de abril, por el que se aprueba el texto refundido de las
disposiciones legales de la Comunidad Autónoma de Extremadura en materia de tributos cedidos por el
Estado (BOE-A-2018-8159), art. 36 (tarifa de TPO), art. 39 (4 por 100 de la vivienda protegida),
art. 41 (4 por 100 de la vivienda habitual de los colectivos protegidos, en la redacción de la
Ley 2/2026, de 3 de agosto), art. 46 (1,5 por 100 de AJD), art. 47 (0,5 por 100 de la vivienda
habitual) y art. 47 bis (0,1 por 100 de la vivienda protegida, añadido por la Ley 2/2026, de 3 de
agosto).

Interpretación: la tarifa extremeña es una escala progresiva explícita: el apartado 2 del art. 36
define la cuota íntegra como «la suma de las cuotas correspondientes a las cantidades situadas dentro
de cada escalón».
Caso: un inmueble de 700.000 € tributa 63.800 € —28.800 € de los primeros 360.000 al 8 por 100, 24.000
€ de los 240.000 siguientes al 10 por 100 y 11.000 € de los 100.000 restantes al 11 por 100— y no los
77.000 € del 11 por 100 sobre la base entera.
Fuente: Decreto Legislativo 1/2018 (BOE-A-2018-8159), art. 36.

Interpretación: el 4 por 100 extremeño del art. 41 exige, además de la vivienda habitual y del tope de
200.000 € del art. 39, que la renta de la unidad familiar no pase de 30.000 € individuales o 55.000 €
conjuntos; el modelo solo comprueba valor, colectivo y destino, como en el resto de comunidades.
Caso: un menor de 36 años con renta de 70.000 € y una vivienda de 150.000 € no cumple el requisito de
renta y tributa el 8 por 100 —12.000 €—, pero el modelo le aplica el 4 por 100 —6.000 €—.
Fuente: Decreto Legislativo 1/2018 (BOE-A-2018-8159), arts. 39.1.b y 41.1. -/
def extremadura : ParametrosITPAJDAutonomico where
  comunidad := .extremadura
  norma := "Decreto Legislativo 1/2018 (BOE-A-2018-8159), arts. 36, 39, 41, 46, 47 y 47 bis"
  tipoGeneralTPO :=
    .escala [{ hasta := some (euros 360000), tipo := 800 },
             { hasta := some (euros 600000), tipo := 1000 },
             { hasta := none, tipo := 1100 }]
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := .fijo 400,
       valorMaximoDelInmueble := some (euros 200000), edadMaximaDelAdquirente := some 35 },
     { colectivo := .familiaNumerosa, tipo := .fijo 400,
       valorMaximoDelInmueble := some (euros 200000) },
     { colectivo := .discapacidad, tipo := .fijo 400,
       valorMaximoDelInmueble := some (euros 200000) },
     { colectivo := .viviendaDeProteccionOficial, tipo := .fijo 400,
       valorMaximoDelInmueble := some (euros 200000) }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 10,
       valorMaximoDelInmueble := some (euros 200000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 200000) }]

/-- Región de Murcia: 7,75 por 100 general en TPO de inmuebles, 4 por 100 para las viviendas de
protección oficial de régimen especial y 3 por 100 para la vivienda habitual de las familias numerosas,
los menores de 40 años y las personas con discapacidad del 65 por 100; 1,5 por 100 en AJD notarial y 0,1
por 100 para la vivienda habitual de esos colectivos.

Norma: Decreto Legislativo 1/2010, de 5 de noviembre, por el que se aprueba el Texto Refundido de las
disposiciones legales vigentes en la Región de Murcia en materia de tributos cedidos (BOE-A-2011-10542),
art. 6 (tipos de TPO, con el apartado 1 en la redacción de la Ley 3/2025, de 23 de julio) y art. 7
(tipos de AJD, con los apartados 3 y 4 en la redacción de la Ley 4/2023, de 28 de diciembre).

Interpretación: el 4 por 100 del art. 6.2 se reserva a las viviendas de protección oficial de régimen
especial por la calificación del inmueble y no exige que sea la vivienda habitual del adquirente, de
modo que se modela con `exigeViviendaHabitual := false`.
Caso: una vivienda de protección oficial de régimen especial de 100.000 € adquirida como segunda
residencia tributa 4.000 € —el 4 por 100— y no los 7.750 € del tipo general.
Fuente: Decreto Legislativo 1/2010 (BOE-A-2011-10542), art. 6.1 y 6.2.

Interpretación: el 3 por 100 murciano de los jóvenes alcanza a los adquirentes de «edad inferior o
igual a 40 años», de modo que el límite del modelo es 40 y no 39 como en las normas que exigen «menos
de 40».
Caso: un comprador de 40 años que adquiere su vivienda habitual por 200.000 € tributa 6.000 € —el 3 por
100— y no los 15.500 € del tipo general; el de 41 años no accede al tipo y tributa 15.500 €.
Fuente: Decreto Legislativo 1/2010 (BOE-A-2011-10542), art. 6.6. -/
def murcia : ParametrosITPAJDAutonomico where
  comunidad := .murcia
  norma := "Decreto Legislativo 1/2010 (BOE-A-2011-10542), arts. 6 y 7"
  tipoGeneralTPO := .fijo 775
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 400,
       exigeViviendaHabitual := false },
     { colectivo := .familiaNumerosa, tipo := .fijo 300 },
     { colectivo := .joven, tipo := .fijo 300, edadMaximaDelAdquirente := some 40 },
     { colectivo := .discapacidad, tipo := .fijo 300 }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .joven, tipo := .fijo 10, edadMaximaDelAdquirente := some 40 },
     { colectivo := .familiaNumerosa, tipo := .fijo 10 },
     { colectivo := .discapacidad, tipo := .fijo 10 }]

/-- La Rioja: 7 por 100 general en TPO de inmuebles, 5 por 100 para la vivienda habitual de las
familias numerosas, las personas con discapacidad del 33 por 100 y la primera vivienda de protección
oficial, 4 por 100 para la primera vivienda de los menores de 40 años y 3 por 100 para esa misma
primera vivienda de los menores de 40 años en los municipios del anexo I; 1 por 100 en AJD notarial y
0,1 por 100 para la vivienda habitual de las familias numerosas y las personas con discapacidad.

Norma: Ley 10/2017, de 27 de octubre, por la que se consolidan las disposiciones legales de la Comunidad
Autónoma de La Rioja en materia de impuestos propios y tributos cedidos (BOE-A-2017-13750), art. 44
(tipo general de TPO), art. 45 (tipos reducidos de la vivienda habitual, con el apartado 3 en la
redacción de la Ley 1/2025, de 28 de febrero), art. 48 (1 por 100 general de AJD) y art. 49 (0,1 por
100 de AJD para las familias numerosas y las personas con discapacidad).

Interpretación: el art. 45.1 riojano fija el 5 por 100 para las familias numerosas y reserva el 3 por
100 a las que además cumplan cuatro requisitos —adquisición dentro de los cinco años siguientes a la
condición de numerosa, venta de la vivienda anterior, aumento de superficie y renta de 30.600 €—; el
modelo registra el 5 por 100 y deja el 3 por 100 fuera porque exige requisitos que el hecho gravado no
declara.
Caso: una familia numerosa que compra su vivienda habitual por 200.000 € dentro del plazo y con renta
de 25.000 € tributa el 3 por 100 —6.000 €— y el modelo le aplica el 5 por 100 —10.000 €—.
Fuente: Ley 10/2017 (BOE-A-2017-13750), art. 45.1.

Interpretación: el 3 por 100 del art. 45.3 para los municipios del anexo I se modela como una entrada
`.municipioConDespoblacion` limitada a los menores de 40 años. La norma enuncia la edad una sola vez
para los dos tipos —el 4 por 100 de la primera vivienda habitual de los jóvenes menores de 40 años y el
3 por 100 «no obstante, cuando la adquisición ... tenga lugar en alguno de los municipios relacionados
en el anexo I»—, de modo que la condición de edad rige también para el 3 por 100; la entrada va antes
del 4 por 100 en la lista porque el municipio del anexo I es la circunstancia más específica de las dos,
no porque el 3 por 100 carezca de edad.
Caso: un comprador de 30 años de una primera vivienda de 200.000 € en un municipio del anexo I tributa
6.000 € —el 3 por 100— y no los 8.000 € del 4 por 100; el de 45 años, en el mismo municipio, no accede a
ninguno de los dos y tributa los 14.000 € del 7 por 100 general.
Fuente: Ley 10/2017 (BOE-A-2017-13750), art. 45.3 y anexo I, en la redacción de la Ley 1/2025, de 28 de
febrero (BOE-A-2025-5052). -/
def laRioja : ParametrosITPAJDAutonomico where
  comunidad := .laRioja
  norma := "Ley 10/2017 (BOE-A-2017-13750), arts. 44, 45, 48 y 49"
  tipoGeneralTPO := .fijo 700
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .municipioConDespoblacion, tipo := .fijo 300,
       edadMaximaDelAdquirente := some 39 },
     { colectivo := .joven, tipo := .fijo 400, edadMaximaDelAdquirente := some 39 },
     { colectivo := .familiaNumerosa, tipo := .fijo 500 },
     { colectivo := .discapacidad, tipo := .fijo 500 },
     { colectivo := .viviendaDeProteccionOficial, tipo := .fijo 500 }]
  tipoGeneralAJD := 100
  tiposReducidosAJD :=
    [{ colectivo := .familiaNumerosa, tipo := .fijo 10 },
     { colectivo := .discapacidad, tipo := .fijo 10 }]

/-! ## Selección por comunidad autónoma -/

/-- Las diez comunidades autónomas de régimen común cuyos parámetros de TPO y AJD se modelan en este
módulo. -/
def comunidadesDelResto : List ComunidadAutonoma :=
  [.aragon, .asturias, .illesBalears, .canarias, .cantabria,
   .castillaLaMancha, .castillaYLeon, .extremadura, .murcia, .laRioja]

/-- Parámetros de la capa autonómica de una comunidad: los de este módulo para las diez que modela y
los de `ITPAJDAutonomico.parametrosDe` para el resto, de modo que la función es total sobre las
diecisiete comunidades sin duplicar las cinco ya parametrizadas ni inventar las forales, que siguen
recibiendo el supletorio del Estado. -/
def parametrosDeResto : ComunidadAutonoma → ParametrosITPAJDAutonomico
  | .aragon => aragon
  | .asturias => asturias
  | .illesBalears => illesBalears
  | .canarias => canarias
  | .cantabria => cantabria
  | .castillaLaMancha => castillaLaMancha
  | .castillaYLeon => castillaYLeon
  | .extremadura => extremadura
  | .murcia => murcia
  | .laRioja => laRioja
  | c => LeyEspanola.Territorial.ITPAJDAutonomico.parametrosDe c

/-! ## Comprobaciones de las diez parametrizaciones -/

/-! ### Aragón -/

-- La escala progresiva del art. 121-1 reproduce las cuotas íntegras que la propia norma tabula.
example : (parametrosDeResto .aragon).cuotaTPO { base := euros 400000 } = euros 32000 := by decide
example : (parametrosDeResto .aragon).cuotaTPO { base := euros 450000 } = euros 36250 := by decide
example : (parametrosDeResto .aragon).cuotaTPO { base := euros 500000 } = euros 40750 := by decide
example : (parametrosDeResto .aragon).cuotaTPO { base := euros 750000 } = euros 64500 := by decide
-- Por encima del último corte el tramo abierto grava solo el exceso y no la base entera.
example : (parametrosDeResto .aragon).cuotaTPO { base := euros 800000 } = euros 69500 := by decide
example : (parametrosDeResto .aragon).cuotaTPO { base := euros 200000 } = euros 16000 := by decide
example : (parametrosDeResto .aragon).cuotaAJD { base := euros 200000 } = euros 3000 := by decide
-- Aragón no tiene tipos reducidos: el menor de 35 años tributa el 8 por 100 de la escala.
example : (parametrosDeResto .aragon).cuotaTPO
    { base := euros 100000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 8000 := by decide
example : ¬ (parametrosDeResto .aragon).TieneReducidoPara .joven := by decide

/-! ### Asturias -/

-- La tarifa del art. 26 es un tipo por escalón de valor: a 400.000 € grava el 9 por 100 de toda la base.
example : (parametrosDeResto .asturias).cuotaTPO { base := euros 200000 } = euros 16000 := by decide
example : (parametrosDeResto .asturias).cuotaTPO { base := euros 300000 } = euros 24000 := by decide
example : (parametrosDeResto .asturias).cuotaTPO { base := euros 300001 } = eurosC 27000 9 := by decide
example : (parametrosDeResto .asturias).cuotaTPO { base := euros 400000 } = euros 36000 := by decide
example : (parametrosDeResto .asturias).cuotaTPO { base := euros 600000 } = euros 60000 := by decide
example : (parametrosDeResto .asturias).cuotaTPO
    { base := euros 120000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 4800 := by decide
example : (parametrosDeResto .asturias).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 12000 := by decide
example : (parametrosDeResto .asturias).cuotaTPO
    { base := euros 100000, viviendaHabitual := true, colectivo := some .viviendaDeProteccionOficial } =
      euros 3000 := by decide
-- El 3 por 100 del art. 27 exige el destino a vivienda habitual: sin él no aplica. La segunda o
-- ulterior transmisión, que el precepto también exige, no se modela (véase «Simplificaciones»).
example : (parametrosDeResto .asturias).cuotaTPO
    { base := euros 100000, colectivo := some .viviendaDeProteccionOficial } =
      euros 8000 := by decide
example : (parametrosDeResto .asturias).cuotaAJD { base := euros 200000 } = euros 2400 := by decide

/-! ### Illes Balears -/

-- La escala coincide con la cuota íntegra de la tarifa del art. 10.a) en sus puntos de corte.
example : (parametrosDeResto .illesBalears).cuotaTPO { base := euros 600000 } = euros 50000 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO { base := euros 1000000 } = euros 90000 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO { base := euros 2000000 } = euros 210000 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 8000 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 4000 := by decide
-- El 2 por 100 de los jóvenes se remite al tope de valor de la letra c) —el importe de la orden,
-- 331.859,70 €— y se escala sobre los primeros 270.151,20 €: por 300.000 € el exceso va al 8 por 100
-- y solo por encima del tope se vuelve a la tarifa del art. 10.a).
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 300000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      eurosC 7790 92 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 400000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 32000 := by decide
-- El umbral de la letra c) del art. 10 y del art. 17.1, céntimo a céntimo: 331.859,70 € dentro y
-- 331.859,71 € fuera, que devuelve la operación a la tarifa del art. 10.a) y al 1,5 por 100 del art. 15.
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 331859 70, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 15742 72 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 331859 71, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 26548 77 := by decide
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := eurosC 331859 70, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 3627 13 := by decide
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := eurosC 331859 71, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      eurosC 4977 89 := by decide
-- Las familias numerosas y monoparentales, en cambio, se remiten al 115 por 100 del importe de la
-- orden: por 280.000 € sí acceden, y liquidan el 2 por 100 de los primeros 270.151,20 € más el 8 por
-- 100 del exceso.
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 280000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      eurosC 6190 92 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 280000, viviendaHabitual := true, colectivo := some .familiaMonoparental } =
      eurosC 6190 92 := by decide
-- El umbral de la letra d).3.ª y del art. 17.2.c), también céntimo a céntimo: el 115 por 100 de
-- 331.859,70 € son 381.638,655 €, de modo que 381.638,65 € cabe y 381.638,66 € ya lo supera.
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 381638 65, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      eurosC 14322 1 := by decide
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := eurosC 381638 66, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      eurosC 30531 9 := by decide
-- El tope, aunque mayor, sigue siendo un tope: por 400.000 € la familia numerosa vuelve a la tarifa
-- del art. 10.a).
example : (parametrosDeResto .illesBalears).cuotaTPO
    { base := euros 400000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 32000 := by decide
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 2000 := by decide
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 1000 := by decide
-- Y también en la cuota gradual: el 0,5 por 100 del art. 17.2.c) se escala hasta el mismo tope, y el
-- 0,5 por 100 de los jóvenes y el 1 por 100 de la vivienda habitual, hasta el importe de la orden.
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := euros 300000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      eurosC 1798 48 := by decide
example : (parametrosDeResto .illesBalears).cuotaAJD
    { base := euros 300000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      eurosC 1798 48 := by decide

/-! ### Canarias -/

example : (parametrosDeResto .canarias).cuotaTPO { base := euros 200000 } = euros 13000 := by decide
example : (parametrosDeResto .canarias).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 10000 := by decide
example : (parametrosDeResto .canarias).cuotaTPO
    { base := euros 300000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 19500 := by decide
example : (parametrosDeResto .canarias).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 2000 := by decide
example : (parametrosDeResto .canarias).cuotaTPO
    { base := euros 150000, viviendaHabitual := true, colectivo := some .viviendaDeProteccionOficial } =
      0 := by decide
example : (parametrosDeResto .canarias).cuotaAJD { base := euros 200000 } = euros 1500 := by decide
example : (parametrosDeResto .canarias).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 800 := by decide

/-! ### Cantabria -/

example : (parametrosDeResto .cantabria).cuotaTPO { base := euros 200000 } = euros 18000 := by decide
example : (parametrosDeResto .cantabria).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 14000 := by decide
example : (parametrosDeResto .cantabria).cuotaTPO
    { base := euros 400000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 21000 := by decide
-- El art. 9.3.c) exige menos de cuarenta años: el de 45 no accede al 4 por 100.
example : (parametrosDeResto .cantabria).cuotaTPO
    { base := euros 400000, viviendaHabitual := true, colectivo := some .joven, edad := some 45 } =
      euros 36000 := by decide
-- Y sin declarar la edad el tipo reducido tampoco aplica.
example : (parametrosDeResto .cantabria).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven } = euros 18000 := by decide
example : (parametrosDeResto .cantabria).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 2000 := by decide
example : (parametrosDeResto .cantabria).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 200 := by decide
example : (parametrosDeResto .cantabria).cuotaAJD
    { base := euros 400000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 1800 := by decide

/-! ### Castilla-La Mancha -/

example : (parametrosDeResto .castillaLaMancha).cuotaTPO { base := euros 200000 } = euros 18000 := by decide
example : (parametrosDeResto .castillaLaMancha).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 12000 := by decide
example : (parametrosDeResto .castillaLaMancha).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 6000 := by decide
-- El tope de 240.000 € devuelve al 9 por 100 al joven que compra por 250.000 €.
example : (parametrosDeResto .castillaLaMancha).cuotaTPO
    { base := euros 250000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 22500 := by decide
example : (parametrosDeResto .castillaLaMancha).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 500 := by decide
example : (parametrosDeResto .castillaLaMancha).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 1000 := by decide

/-! ### Castilla y León -/

example : (parametrosDeResto .castillaYLeon).cuotaTPO { base := euros 200000 } = euros 16000 := by decide
example : (parametrosDeResto .castillaYLeon).cuotaTPO { base := euros 300000 } = euros 25000 := by decide
example : (parametrosDeResto .castillaYLeon).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 8000 := by decide
-- El 0,01 por 100 del art. 25.4 exige, además del municipio, ser menor de 36 años.
example : (parametrosDeResto .castillaYLeon).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .municipioConDespoblacion,
      edad := some 30 } = euros 20 := by decide
example : (parametrosDeResto .castillaYLeon).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .municipioConDespoblacion,
      edad := some 45 } = euros 16000 := by decide
example : (parametrosDeResto .castillaYLeon).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 1000 := by decide

/-! ### Extremadura -/

example : (parametrosDeResto .extremadura).cuotaTPO { base := euros 360000 } = euros 28800 := by decide
example : (parametrosDeResto .extremadura).cuotaTPO { base := euros 500000 } = euros 42800 := by decide
example : (parametrosDeResto .extremadura).cuotaTPO { base := euros 700000 } = euros 63800 := by decide
example : (parametrosDeResto .extremadura).cuotaTPO
    { base := euros 150000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 6000 := by decide
-- El tope de 200.000 € del art. 39 deja al joven de 250.000 € en el 8 por 100 del primer tramo.
example : (parametrosDeResto .extremadura).cuotaTPO
    { base := euros 250000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 20000 := by decide
example : (parametrosDeResto .extremadura).cuotaAJD
    { base := euros 150000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 750 := by decide
example : (parametrosDeResto .extremadura).cuotaAJD
    { base := euros 150000, viviendaHabitual := true, colectivo := some .viviendaDeProteccionOficial } =
      euros 150 := by decide

/-! ### Región de Murcia -/

example : (parametrosDeResto .murcia).cuotaTPO { base := euros 200000 } = euros 15500 := by decide
-- El art. 6.6 habla de edad «inferior o igual a 40 años»: el de 40 entra y el de 41 no.
example : (parametrosDeResto .murcia).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 40 } =
      euros 6000 := by decide
example : (parametrosDeResto .murcia).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 41 } =
      euros 15500 := by decide
example : (parametrosDeResto .murcia).cuotaTPO
    { base := euros 100000, colectivo := some .viviendaDeProteccionOficial } = euros 4000 := by decide
example : (parametrosDeResto .murcia).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 200 := by decide

/-! ### La Rioja -/

example : (parametrosDeResto .laRioja).cuotaTPO { base := euros 200000 } = euros 14000 := by decide
example : (parametrosDeResto .laRioja).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 8000 := by decide
example : (parametrosDeResto .laRioja).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .municipioConDespoblacion,
      edad := some 30 } = euros 6000 := by decide
example : (parametrosDeResto .laRioja).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 10000 := by decide
example : (parametrosDeResto .laRioja).cuotaAJD { base := euros 200000 } = euros 2000 := by decide
example : (parametrosDeResto .laRioja).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .discapacidad } =
      euros 200 := by decide

/-! ## Teoremas de la capa -/

/-- Aragón no reserva ningún tipo reducido ni a la vivienda habitual ni en la cuota gradual: sus
ventajas son bonificaciones sobre la cuota, que esta capa no modela. -/
theorem aragon_sin_tipos_reducidos :
    (parametrosDeResto .aragon).tiposReducidosViviendaHabitual = [] ∧
      (parametrosDeResto .aragon).tiposReducidosAJD = [] :=
  ⟨rfl, rfl⟩

/-- Sin tipos reducidos que elegir, el tipo de TPO de Aragón no depende del hecho gravado: cualquier
acto liquida la escala del art. 121-1. -/
theorem aragon_liquida_siempre_la_escala (h : HechoGravado) (cr : Criterios := {}) :
    (parametrosDeResto .aragon).tipoTPO h cr = (parametrosDeResto .aragon).tipoGeneralTPO := by
  simp [parametrosDeResto, ParametrosITPAJDAutonomico.tipoTPO, aragon, seleccionarReducido]

/-- Aragón es la única de las diez que no tiene tipos reducidos de TPO por colectivo. -/
theorem solo_aragon_carece_de_reducidos_de_TPO :
    (comunidadesDelResto.filter
      (fun c => (parametrosDeResto c).tiposReducidosViviendaHabitual.isEmpty)) = [.aragon] := by
  decide

/-- Las diez comunidades del módulo tienen norma propia de tipos: ninguna toma el supletorio del
Estado. -/
theorem las_diez_tienen_norma_propia :
    comunidadesDelResto.all (fun c => (parametrosDeResto c).normaPropia) = true := by
  decide

/-- Cada registro devuelve la comunidad a la que pertenece: no hay parámetros cruzados. -/
theorem la_comunidad_del_registro_es_la_suya :
    comunidadesDelResto.all (fun c => decide ((parametrosDeResto c).comunidad = c)) = true := by
  decide

/-- Las diez son comunidades de régimen común: la capa foral queda fuera del módulo. -/
theorem las_diez_son_de_regimen_comun :
    comunidadesDelResto.all (fun c => c.esRegimenComun) = true := by
  decide

/-- La capa del resto no reparametriza las cinco comunidades de `ITPAJDAutonomico`: delega en ella. -/
theorem delega_en_las_cinco_ya_modeladas :
    (parametrosDeResto .madrid).tipoGeneralAJD = 75 ∧
      (parametrosDeResto .comunitatValenciana).tipoGeneralTPO =
        .tipoPorTramo [{ hasta := some (euros 1000000), tipo := 900 },
                       { hasta := none, tipo := 1100 }] :=
  ⟨rfl, rfl⟩

/-- Y tampoco inventa parámetros forales: el País Vasco y Navarra siguen con el supletorio del
Estado. -/
theorem el_supletorio_rige_en_las_forales :
    (parametrosDeResto .paisVasco).normaPropia = false ∧
      (parametrosDeResto .navarra).normaPropia = false :=
  ⟨rfl, rfl⟩

/-- Ninguna de las veinte listas de tipos reducidos de las diez comunidades repite un colectivo, de modo
que el orden de la lista no puede cambiar qué tipo se aplica: cada colectivo del hecho gravado alcanza
a una sola entrada. -/
theorem las_veinte_listas_no_repten_colectivo :
    comunidadesDelResto.all (fun c =>
      colectivosSinRepetir (parametrosDeResto c).tiposReducidosViviendaHabitual &&
      colectivosSinRepetir (parametrosDeResto c).tiposReducidosAJD) = true := by
  decide

/-- Asturias grava con la tarifa del art. 26: hasta 300.000 € de valor, el 8 por 100. -/
theorem asturias_escalon_hasta_trescientos_mil (b : Centimos) (hb : b ≤ euros 300000) :
    (parametrosDeResto .asturias).cuotaTPO { base := b } = aplicarPuntosBasicos b 800 := by
  simp [parametrosDeResto, ParametrosITPAJDAutonomico.cuotaTPO, ParametrosITPAJDAutonomico.tipoTPO,
    asturias, seleccionarReducido, TipoReducido.aplica, FormaDelTipo.cuota,
    cuotaEscalaAlTipoDelTramo, tipoDelTramoQueAlcanza, hb]

/-- Y por encima de 300.000 € el escalón alcanzado aplica el 9 por 100 a toda la base, no solo al
exceso: es un tipo por escalón de valor. -/
theorem asturias_escalon_por_encima_de_trescientos_mil (b : Centimos) (h1 : euros 300000 < b)
    (h2 : b ≤ euros 500000) :
    (parametrosDeResto .asturias).cuotaTPO { base := b } = aplicarPuntosBasicos b 900 := by
  have h1' : ¬ b ≤ euros 300000 := Nat.not_le.mpr h1
  simp [parametrosDeResto, ParametrosITPAJDAutonomico.cuotaTPO, ParametrosITPAJDAutonomico.tipoTPO,
    asturias, seleccionarReducido, TipoReducido.aplica, FormaDelTipo.cuota,
    cuotaEscalaAlTipoDelTramo, tipoDelTramoQueAlcanza, h1', h2]

/-- Illes Balears coincide con la tarifa del 8 por 100 mientras la base no pasa de 400.000 €: el tipo
medio y la escala progresiva dan lo mismo en el primer tramo. -/
theorem balears_tarifa_del_ocho_hasta_cuatrocientos_mil (b : Centimos) (hb : b ≤ euros 400000) :
    (parametrosDeResto .illesBalears).cuotaTPO { base := b } = aplicarPuntosBasicos b 800 := by
  have h6 : minCentimos b (euros 600000) = b :=
    minCentimos_de_la_base b _ (Nat.le_trans hb (by decide))
  have h10 : minCentimos b (euros 1000000) = b :=
    minCentimos_de_la_base b _ (Nat.le_trans hb (by decide))
  have h20 : minCentimos b (euros 2000000) = b :=
    minCentimos_de_la_base b _ (Nat.le_trans hb (by decide))
  simp [parametrosDeResto, ParametrosITPAJDAutonomico.cuotaTPO, ParametrosITPAJDAutonomico.tipoTPO,
    illesBalears, seleccionarReducido, TipoReducido.aplica, FormaDelTipo.cuota, cuotaEscala,
    cuotaEscalaDesde, Tramo.porcion, Tramo.techo, minCentimos_cero,
    minCentimos_de_la_base b (euros 400000) hb, h6, h10, h20, Nat.sub_self,
    aplicarPuntosBasicos_cero]

/-- Castilla y León aplica el 8 por 100 del art. 24.1.a) hasta 250.000 € de base y el 10 por 100 al
exceso: el tipo general es una escala, y por debajo del corte solo grava el primer tramo. -/
theorem castillaYLeon_general_hasta_doscientos_cincuenta_mil (b : Centimos)
    (hb : b ≤ euros 250000) :
    (parametrosDeResto .castillaYLeon).cuotaTPO { base := b } = aplicarPuntosBasicos b 800 := by
  simp [parametrosDeResto, ParametrosITPAJDAutonomico.cuotaTPO, ParametrosITPAJDAutonomico.tipoTPO,
    castillaYLeon, escalaHastaYGeneral, seleccionarReducido, TipoReducido.aplica,
    FormaDelTipo.cuota, cuotaEscala, cuotaEscalaDesde, Tramo.porcion, Tramo.techo, minCentimos_cero,
    minCentimos_de_la_base b (euros 250000) hb, Nat.sub_self, aplicarPuntosBasicos_cero]

/-- En Cantabria el tipo reducido de los jóvenes exige declarar la edad: el hecho que no la declara
tributa el 9 por 100 general del art. 9.1.A). -/
theorem cantabria_el_joven_sin_edad_tributa_el_general (b : Centimos) :
    (parametrosDeResto .cantabria).cuotaTPO
        { base := b, viviendaHabitual := true, colectivo := some .joven } =
      aplicarPuntosBasicos b 900 := by
  simp [parametrosDeResto, ParametrosITPAJDAutonomico.cuotaTPO, ParametrosITPAJDAutonomico.tipoTPO,
    cantabria, seleccionarReducido, TipoReducido.aplica, FormaDelTipo.cuota]

/-- Nueve de las diez reducen la cuota gradual de AJD; la única que no lo hace es Aragón, que la
concede como bonificación. -/
theorem las_nueve_reducen_el_AJD_salvo_aragon :
    comunidadesDelResto.filter (fun c => !tieneReducidosDeAJD (parametrosDeResto c)) = [.aragon] := by
  decide

/-- Aragón no reduce el TPO de la vivienda habitual: sus dos listas de tipos reducidos están vacías y
su ventaja es una bonificación sobre la cuota. -/
theorem aragon_no_reduce_el_TPO : ¬ ReduceElTPO (parametrosDeResto .aragon) := by decide

example : ReduceElTPO (parametrosDeResto .canarias) := by decide
example : ¬ ReduceElAJD (parametrosDeResto .aragon) := by decide
example : ReduceElAJD (parametrosDeResto .laRioja) := by decide

end LeyEspanola.Territorial.ITPAJDAutonomicoResto
