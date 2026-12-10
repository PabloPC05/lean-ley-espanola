import LeyEspanola.IVA.Tipos

/-!
# Títulos V, VI y VII de la Ley del IVA: base imponible, sujetos pasivos y tipos (arts. 78 a 91)

Formaliza los títulos V («Base imponible», arts. 78 a 83), VI («Sujetos pasivos», arts. 84 a 89) y
VII («El tipo impositivo», arts. 90 y 91) de la Ley 37/1992, de 28 de diciembre, del Impuesto sobre
el Valor Añadido, sobre el texto consolidado de `fuentes/es/BOE-A-1992-28740.md` (última
actualización 25/11/2026).

Reformas que el modelo incorpora tal como figuran en ese texto consolidado:
* art. 91.Dos.1.1.º.g): el aceite de oliva está en la lista del 4 por ciento, tras las modificaciones
  del apartado Dos.1.1.º por el art. 2 del Real Decreto-ley 4/2024, de 26 de junio (con efectos desde
  el 1 de enero de 2025) y por la disposición final primera.2 de la Ley 7/2024, de 20 de diciembre
  ([LIVA 91.Dos.1.1.g)]);
* art. 91.Dos.1.1.º.c): la leche fermentada figura entre los tipos de leche del 4 por ciento
  ([LIVA 91.Dos.1.1.c)]);
* art. 91.Dos.1.6.º: el 4 por ciento alcanza también a las viviendas protegidas sujetas a calificación
  permanente o indefinida ([LIVA 91.Dos.1.6]), en la redacción que el art. 7.4 del Real Decreto-ley
  26/2026, de 29 de septiembre, hace con efectos de 1 de diciembre de 2026;
* art. 91.Uno.2.2.º y Uno.2.10.º: el arrendamiento de apartamentos o viviendas amueblados del
  art. 20.Uno.23.º.e') se incluye en la hostelería y la obra de renovación se extiende a las viviendas
  destinadas a arrendamiento como vivienda habitual ([LIVA 91.Uno.2.2], [LIVA 91.Uno.2.10]), con la
  redacción que el art. 7.2 y 3 del Real Decreto-ley 26/2026 hace con efectos de 1 de diciembre de
  2026;
* art. 80.Cuatro: se formalizan el plazo de espera de un año o de seis meses con el umbral de
  6.010.121,04 euros, el umbral de 50 euros de la condición 3.ª y el plazo de seis meses para
  rectificar ([LIVA 80.Cuatro]), en la redacción de las condiciones 3.ª y 4.ª de la letra A) y de la
  letra B) por el art. 77 de la Ley 31/2022, de 23 de diciembre.

Se formaliza:
* la base imponible como importe total de la contraprestación, venga del destinatario o de terceras
  personas ([LIVA 78.Uno]), con las partidas que se incluyen —comisiones, portes, transporte,
  seguros y demás créditos accesorios, con la salvedad de los intereses de aplazamiento posteriores
  ([LIVA 78.Dos.1]), las subvenciones vinculadas al precio y sus dos exclusiones públicas
  ([LIVA 78.Dos.3]), los tributos y gravámenes salvo el propio IVA y el impuesto especial sobre
  medios de transporte ([LIVA 78.Dos.4]), las percepciones retenidas por resolución
  ([LIVA 78.Dos.5]), los envases y embalajes ([LIVA 78.Dos.6]) y las deudas asumidas por el
  destinatario ([LIVA 78.Dos.7])— y las que no —indemnizaciones ([LIVA 78.Tres.1]), descuentos
  previos o simultáneos con su excepción ([LIVA 78.Tres.2]) y sumas pagadas en nombre y por cuenta
  del cliente ([LIVA 78.Tres.3])—, más el entendimiento de la cuota no repercutida expresamente y
  sus dos excepciones ([LIVA 78.Cuatro]);
* las reglas especiales del art. 79: contraprestación no dineraria y mixta ([LIVA 79.Uno]),
  operaciones de precio único ([LIVA 79.Dos]), autoconsumo y transferencia de bienes con sus tres
  reglas ([LIVA 79.Tres]), autoconsumo de servicios ([LIVA 79.Cuatro]), vinculación y valor normal
  de mercado con sus cinco supuestos y sus tres requisitos ([LIVA 79.Cinco]), comisión de venta
  ([LIVA 79.Seis]), comisión de compra ([LIVA 79.Siete]), servicios por cuenta de tercero
  ([LIVA 79.Ocho]), adquisición de servicios por cuenta de tercero ([LIVA 79.Nueve]), oro aportado
  por el destinatario ([LIVA 79.Diez]), contraprestación en divisa ([LIVA 79.Once]) y remisión a las
  partidas del art. 78 ([LIVA 79.Doce]);
* la modificación de la base imponible: devolución de envases y descuentos posteriores
  ([LIVA 80.Uno]), resolución o alteración del precio ([LIVA 80.Dos]), concurso con su plazo de dos
  meses y la rectificación al alza por conclusión ([LIVA 80.Tres]), créditos incobrables con el
  plazo de un año o de seis meses, el umbral de volumen de 6.010.121,04 euros, el umbral de 50 euros,
  el plazo de seis meses para rectificar y la regla del cobro posterior ([LIVA 80.Cuatro]), las
  exclusiones de los apartados tres y cuatro, el IVA incluido en los pagos parciales anteriores a la
  modificación y el crédito en favor de la Hacienda Pública con la deuda del destinatario sin
  deducción total ([LIVA 80.Cinco]), la fijación provisional ([LIVA 80.Seis]) y la condición
  reglamentaria ([LIVA 80.Siete]);
* la determinación de la base ([LIVA 81.Uno], [LIVA 81.Dos], [LIVA 81.Tres]), la base de las
  adquisiciones intracomunitarias ([LIVA 82.Uno], [LIVA 82.Dos]) y la de las importaciones
  ([LIVA 83.Uno], [LIVA 83.Dos]);
* los sujetos pasivos: la regla general ([LIVA 84.Uno.1]), los once supuestos de inversión del
  sujeto pasivo con las cinco excepciones del destinatario no establecido, el objeto de las
  ejecuciones de obra y cesiones de personal, los metales preciosos fuera del régimen especial de
  bienes usados, el umbral de 10.000 euros y la condición de revendedor ([LIVA 84.Uno.2]), las
  personas jurídicas que no actúan como empresarios ([LIVA 84.Uno.3]), el gas, la electricidad, el
  calor y el frío ([LIVA 84.Uno.4]), el concepto de establecimiento ([LIVA 84.Dos]) y las entidades
  sin personalidad jurídica ([LIVA 84.Tres]); los sujetos pasivos de las adquisiciones
  intracomunitarias ([LIVA 85]) y de las importaciones, con sus cuatro clases de importador y el
  representante fiscal ([LIVA 86.Uno], [LIVA 86.Dos], [LIVA 86.Tres]);
* los responsables: los solidarios por elusión de la repercusión con alcance a la sanción
  ([LIVA 87.Uno]), los solidarios en las importaciones ([LIVA 87.Dos]), los subsidiarios que actúan
  en nombre y por cuenta del importador ([LIVA 87.Tres]), el límite de los recintos aduaneros
  ([LIVA 87.Cuatro]) y los subsidiarios por precio notoriamente anómalo ([LIVA 87.Cinco]);
* la repercusión: la repercusión íntegra y la obligación de soportarla con la regla de los entes
  públicos ([LIVA 88.Uno]), la factura con cuota separada ([LIVA 88.Dos]), el momento de la
  repercusión ([LIVA 88.Tres]), la pérdida del derecho al año ([LIVA 88.Cuatro]), la prohibición de
  repercutir antes del devengo ([LIVA 88.Cinco]) y la naturaleza tributaria de las controversias
  ([LIVA 88.Seis]);
* la rectificación de cuotas repercutidas ([LIVA 89.Uno]) también sin cuota repercutida
  ([LIVA 89.Dos]), sus dos prohibiciones ([LIVA 89.Tres]), la documentación ([LIVA 89.Cuatro]) y las
  cuatro vías de regularización con el plazo de un año y la reintegración concursal ([LIVA 89.Cinco]);
* los tipos impositivos: el general del 21 por ciento ([LIVA 90.Uno]), el vigente al devengo
  ([LIVA 90.Dos]) y el de las reimportaciones y operaciones asimiladas ([LIVA 90.Tres]); el reducido
  del 10 por ciento con las agrupaciones de bienes ([LIVA 91.Uno.1]), de servicios
  ([LIVA 91.Uno.2]) y de operaciones ([LIVA 91.Uno.3]); el superreducido del 4 por ciento con sus
  bienes ([LIVA 91.Dos.1]) y sus servicios ([LIVA 91.Dos.2]); las ejecuciones de obra con resultado
  de bienes reducidos ([LIVA 91.Tres]) y el cero por ciento de los donativos ([LIVA 91.Cuatro]).

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, con la aritmética entera
  y decidible de `LeyEspanola.IVA.Tipos`; la cuota se calcula con división truncada.
  Caso: una base de 3,33 euros al 21 por ciento da 69 céntimos en el modelo y 70 con redondeo al
  céntimo más próximo; un céntimo no altera ningún umbral ni requisito de los arts. 78 a 91.
  Fuente: Ley 46/1998, de 17 de diciembre, art. 11 (redondeo al céntimo más próximo), que no
  condiciona las reglas de estos artículos.
* Los plazos en meses se cuentan de fecha a fecha por meses de calendario (`anio * 12 + mes`), sin
  ajustar el día del mes en que vence el plazo.
  Caso: un auto de concurso cuyo plazo máximo del art. 21.1.5.º de la Ley 22/2003 termina el
  30 de noviembre de 2020 permite modificar la base hasta el 15 de enero de 2021 (dos meses de
  calendario) y no hasta el 28 de febrero de 2021.
  Fuente: Ley 39/2015, de 1 de octubre, art. 30.2 («los plazos ... se computarán ... de fecha a
  fecha»), que es la regla general de cómputo de los plazos administrativos.
* El plazo máximo del art. 21.1.5.º de la Ley 22/2003, a cuyo fin remite el art. 80.Tres, no se
  calcula: se recibe como fecha en `DatosDelConcurso.finDelPlazoMaximoArt21`, porque su cómputo
  depende de la Ley Concursal y no del título V de la LIVA.
  Caso: un concurso con auto de 1 de marzo de 2019 y fin de plazo máximo el 30 de junio de 2019
  admite la modificación hasta el 30 de agosto de 2019.
  Fuente: LIVA art. 80.Tres, párrafo primero, que remite al «número 5.º del apartado 1 del artículo
  21 de la Ley 22/2003, de 9 de julio, Concursal».
* El «valor normal de mercado», el precio «usualmente aplicado en el mercado», el tipo de cambio
  vendedor del Banco de España y el «precio notoriamente anómalo» se reciben como importes o
  porcentajes ya determinados: la LIVA los define por remisión o por comparación y no fija cifras,
  salvo la rebaja mínima del precio notoriamente anómalo del art. 87.Cinco.2, que se parametriza en
  `Criterios.margenPrecioNotoriamenteAnomalo`.
  Caso: una entrega vinculada con contraprestación de 1.000 euros y valor normal de mercado de
  1.500 euros se valora por 1.500 si se cumplen los requisitos, y por 1.000 si no.
  Fuente: LIVA arts. 79.Cinco (definición de valor normal de mercado) y 87.Cinco.2 (precio
  notoriamente anómalo).

Interpretaciones:
* El art. 79.Cinco afirma en su primer párrafo que, «cuando exista vinculación ... su base imponible
  será su valor normal de mercado», y añade que «esta regla de valoración únicamente será aplicable
  cuando se cumplan los siguientes requisitos»; la bifurcación queda en
  `Criterios.vinculacionRequiereLosRequisitos`.
  Caso: venta de un socio a su sociedad por 100 euros con valor de mercado de 150 y destinatario que
  deduce íntegramente: con la lectura adoptada (`true`) la base es 100; con la literal (`false`),
  150.
  Fuente: LIVA art. 79.Cinco, párrafos primero, sexto (los requisitos) y séptimo («Esta regla de
  valoración únicamente será aplicable cuando se cumplan los siguientes requisitos»).
* El art. 91.Uno.2.10.º.c) exige que el coste de los materiales aportados «no exceda del 40 por
  ciento de la base imponible de la operación», y la base imponible de la operación incluye esos
  mismos materiales: la bifurcación queda en `Criterios.materialesSeComputanEnLaBaseDelCuarenta`.
  Caso: obra de renovación de 10.000 euros con 3.500 euros de materiales; con la lectura adoptada
  (`true`) el límite es el 40 por ciento de 10.000 = 4.000 y la obra va al 10 por ciento; con la otra
  lectura el límite es el 40 por ciento de 6.500 = 2.600 y la obra va al 21 por ciento.
  Fuente: LIVA art. 91.Uno.2.10.º.c) y art. 78.Uno (la base imponible es el importe total de la
  contraprestación).
* El art. 87.Cinco.2 califica de «notoriamente anómalo» el precio «sensiblemente inferior» sin dar
  cifra; el margen queda como parámetro en `Criterios.margenPrecioNotoriamenteAnomalo`, como rebaja
  mínima respecto del valor de mercado.
  Caso: compra por 900 euros de bienes cuyo valor de mercado es 1.000; con el margen del 20 por
  ciento adoptado (`2000`) el precio no llega a anómalo y no hay responsabilidad subsidiaria; con un
  margen del 10 por ciento sí lo sería.
  Fuente: LIVA art. 87.Cinco.2, letras a) y b), que remiten al «valor normal de mercado» del
  art. 79.Cinco sin fijar porcentaje.
* El art. 78.Tres.2.º excluye los descuentos previos o simultáneos «y en función de ella» y precisa
  que la exclusión «no será de aplicación cuando las minoraciones de precio constituyan
  remuneraciones de otras operaciones»: se modela que el descuento que remunera otra operación sí
  integra la contraprestación de esta.
  Caso: un descuento de 100 euros en la factura que en realidad retribuye un servicio de publicidad
  del cliente: se incluye en la base de la entrega y se declara además la operación de publicidad.
  Fuente: LIVA art. 78.Tres.2.º, párrafo segundo.
* El art. 87.Cinco.1 exige que el destinatario «debiera razonablemente presumir» que el impuesto no se
  declararía ni ingresaría, y el número 2 presume esa convicción cuando se ha satisfecho un precio
  notoriamente anómalo; se modela la presunción del número 2 como la única prueba, de modo que sin precio
  anómalo no hay responsabilidad.
  Caso: una compra a precio de mercado de 1.000 euros en una trama de fraude, sin precio anómalo: el
  modelo no aprecia la responsabilidad subsidiaria del destinatario, que la Administración podría fundar
  en otras pruebas.
  Fuente: LIVA art. 87.Cinco.1 y 2 (el número 1 enuncia el criterio general y el número 2 «se considerará
  que ... debían razonablemente presumir» cuando el precio es anómalo).
* El art. 80.Cuatro.A.1.ª, párrafos cuarto y quinto, y la letra B), párrafo segundo, remiten al régimen
  especial del criterio de caja del art. 163 terdecies: el plazo de espera y el de rectificación se
  cuentan aquí desde el devengo o el vencimiento, sin el desplazamiento al 31 de diciembre.
  Caso: una operación de un sujeto pasivo en el régimen especial del criterio de caja devengada el
  15 de junio de 2020: el modelo cuenta el año desde esa fecha y no desde el 31 de diciembre de 2020.
  Fuente: LIVA art. 80.Cuatro.A.1.ª, párrafos cuarto y quinto, y B), párrafo segundo, que remiten a la
  «fecha límite del 31 de diciembre a que se refiere el artículo 163 terdecies de esta Ley».
* El art. 80.Tres fija el plazo para modificar la base en el concurso en «dos meses contados a partir
  del fin del plazo máximo fijado en el número 5.º del apartado 1 del artículo 21» de la Ley
  Concursal, no en tres meses.
  Caso: un concurso cuyo plazo máximo del art. 21.1.5.º termina el 30 de junio de 2019: la
  modificación es válida el 30 de agosto de 2019 y ya no lo es el 2 de septiembre de 2019.
  Fuente: LIVA art. 80.Tres, párrafo primero (texto consolidado de 25/11/2026 de
  BOE-A-1992-28740).

No formalizado:
- [LIVA 78.Dos.2] no formalizado: el número 2.º del apartado dos está derogado por el art. único.8 de la
  Ley 23/1994, de 6 de julio, de modo que no queda regla que formalizar.
- [LIVA 91.Uno.1.6.b)] no formalizado: la letra b) del número 6.º está suprimida por el art. 78 de la
  Ley 31/2022, de 23 de diciembre, y no queda regla que formalizar.
- [LIVA 83.Dos.3.ª] formalizado en parte: la letra ii) de la regla elige entre el valor del apartado uno y
  la contraprestación de la última entrega «o, en su caso», sin criterio de elección; se modela como el
  mayor de los dos importes, y el resto de la regla (la adición a la contraprestación) sí se formaliza.
-/

namespace LeyEspanola.IVA.BaseSujetosYTipos

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 79.Cinco: el primer párrafo valora la operación vinculada por su valor normal de mercado,
  pero el párrafo séptimo dice que «esta regla de valoración únicamente será aplicable cuando se
  cumplan los siguientes requisitos». `true` = se exigen los requisitos de las letras a) a c) del
  párrafo sexto (lectura adoptada, porque el párrafo séptimo los impone expresamente); `false` = la
  vinculación basta y la base es siempre el valor normal de mercado.
  Caso: venta de un socio a su sociedad por 100 euros con valor de mercado de 150 y destinatario que
  deduce íntegramente: con `true` la base es 100; con `false`, 150.
  Fuente: LIVA art. 79.Cinco, párrafos primero, sexto y séptimo (BOE-A-1992-28740, texto
  consolidado de 25/11/2026). -/
  vinculacionRequiereLosRequisitos : Bool := true
  /-- Art. 91.Uno.2.10.º.c): el coste de los materiales aportados por quien ejecuta la obra de
  renovación no puede exceder del 40 por ciento «de la base imponible de la operación», que a su vez
  incluye esos materiales. `true` = el porcentaje se calcula sobre la base íntegra con materiales
  (lectura adoptada, porque la ley dice «base imponible de la operación» y no «contraprestación de la
  mano de obra»); `false` = se calcula sobre la contraprestación sin materiales.
  Caso: obra de 10.000 euros con 3.500 euros de materiales: con `true` el límite es 4.000 y la obra
  va al 10 por ciento; con `false` el límite es 2.600 y la obra va al 21 por ciento.
  Fuente: LIVA art. 91.Uno.2.10.º.c) y art. 78.Uno (BOE-A-1992-28740, texto consolidado de
  25/11/2026). -/
  materialesSeComputanEnLaBaseDelCuarenta : Bool := true
  /-- Art. 87.Cinco.2: la responsabilidad subsidiaria del destinatario exige que haya satisfecho un
  precio «notoriamente anómalo», descrito como «sensiblemente inferior» al de mercado o al de
  adquisición, sin cifra legal. El margen es la rebaja mínima, en puntos básicos, a partir de la cual
  el precio se tiene por anómalo: el adoptado es el 20 por ciento (`2000`), de modo que un precio de
  hasta el 80 por ciento del valor de mercado es anómalo.
  Caso: compra por 900 euros de bienes cuyo valor de mercado es 1.000 (un 10 por ciento menos): con
  `2000` el precio no es anómalo y no hay responsabilidad; con `1000` sí lo sería. Una compra por
  750 euros lo es con cualquiera de los dos márgenes.
  Fuente: LIVA art. 87.Cinco.2, letras a) y b), que remiten al valor normal de mercado del
  art. 79.Cinco sin fijar porcentaje (BOE-A-1992-28740). -/
  margenPrecioNotoriamenteAnomalo : PuntosBasicos := 2000

/-! ## Título V. Base imponible

### Capítulo I. Entregas de bienes y prestaciones de servicios

#### Art. 78. Base imponible. Regla general -/

/-- [LIVA 78.Uno] Origen de la contraprestación: cuenta la que procede del destinatario y también la
de terceras personas; la ajena a la operación no integra la base. -/
inductive OrigenDeLaContraprestacion where
  /-- La paga el destinatario de la operación. -/
  | destinatario
  /-- La paga un tercero ([LIVA 78.Uno]: «o de terceras personas»). -/
  | tercero
  /-- No guarda relación con la operación gravada. -/
  | ajenoALaOperacion
  deriving Repr, DecidableEq

/-- [LIVA 78.Uno] ¿Cuenta el origen de la contraprestación en la base imponible? -/
def OrigenDeLaContraprestacion.cuentaEnLaBase : OrigenDeLaContraprestacion → Bool
  | .ajenoALaOperacion => false
  | _ => true

/-- [LIVA 78.Uno] La contraprestación de un tercero integra la base igual que la del destinatario. -/
theorem el_tercero_cuenta_como_el_destinatario :
    OrigenDeLaContraprestacion.tercero.cuentaEnLaBase =
      OrigenDeLaContraprestacion.destinatario.cuentaEnLaBase := rfl

/-- [LIVA 78.Uno] Lo que no procede del destinatario ni de un tercero no integra la base. -/
theorem lo_ajeno_a_la_operacion_no_integra_la_base :
    OrigenDeLaContraprestacion.ajenoALaOperacion.cuentaEnLaBase = false := rfl

/-- [LIVA 78.Dos] [LIVA 78.Tres] Partidas que el art. 78 manda incluir en la contraprestación o
excluir de ella. El número 2.º del apartado dos está derogado y no figura ([LIVA 78.Dos.2]). -/
inductive Partida where
  /-- [LIVA 78.Dos.1.º] Comisiones, portes, transporte, seguros, primas por prestaciones
  anticipadas y cualquier otro crédito efectivo accesorio de la prestación principal. -/
  | comisionesPortesYTransporte
  /-- [LIVA 78.Dos.1.º] Intereses por aplazamiento del precio en la parte posterior a la entrega o
  prestación, cuando son retribución de una operación financiera exenta del art. 20.Uno.18.º.c) y
  constan separadamente en factura: no se incluyen. -/
  | interesesDeAplazamientoPosterior
  /-- [LIVA 78.Dos.3.º] Subvención vinculada directamente al precio de las operaciones sujetas. -/
  | subvencionVinculadaAlPrecio
  /-- [LIVA 78.Dos.3.º.a)] Aportación pública para financiar la gestión de servicios públicos o el
  fomento de la cultura sin distorsión significativa de la competencia. -/
  | aportacionPublicaDeServicioPublico
  /-- [LIVA 78.Dos.3.º.b)] Aportación pública para actividades de interés general cuyos
  destinatarios no son identificables y no satisfacen contraprestación. -/
  | aportacionPublicaDeInteresGeneral
  /-- [LIVA 78.Dos.4.º] Tributos y gravámenes que recaen sobre la operación gravada, salvo el IVA. -/
  | tributosYGravamenes
  /-- [LIVA 78.Dos.4.º] Impuesto especial sobre determinados medios de transporte: no se incluye. -/
  | impuestoEspecialSobreMediosDeTransporte
  /-- [LIVA 78.Dos.5.º] Percepciones retenidas con arreglo a derecho por quien presta, en caso de
  resolución de la operación. -/
  | percepcionesRetenidasPorResolucion
  /-- [LIVA 78.Dos.6.º] Envases y embalajes cargados al destinatario, incluso los susceptibles de
  devolución. -/
  | envasesYEmbalajes
  /-- [LIVA 78.Dos.7.º] Deudas del destinatario asumidas como contraprestación. -/
  | deudasAsumidasPorElDestinatario
  /-- [LIVA 78.Tres.1.º] Indemnización que, por su naturaleza y función, no constituye
  contraprestación: no se incluye. -/
  | indemnizacionQueNoEsContraprestacion
  /-- [LIVA 78.Tres.2.º] Descuento o bonificación justificado y concedido previa o simultáneamente
  a la operación y en función de ella: no se incluye. -/
  | descuentoPrevioOSimultaneo
  /-- [LIVA 78.Tres.2.º] Minoración de precio que en realidad remunera otras operaciones: la
  exclusión no se aplica. -/
  | descuentoQueRemuneraOtraOperacion
  /-- [LIVA 78.Tres.3.º] Sumas pagadas en nombre y por cuenta del cliente en virtud de mandato
  expreso: no se incluyen. -/
  | sumasPagadasEnNombreYPorCuentaDelCliente
  deriving Repr, DecidableEq

/-- [LIVA 78.Dos] [LIVA 78.Tres] ¿Se integra la partida en la contraprestación? Las ocho partidas
excluidas son las de los números 1.º y 3.º del apartado tres y las salvedades de los números 1.º, 3.º
y 4.º del apartado dos. -/
def Partida.seIncluye : Partida → Bool
  | .interesesDeAplazamientoPosterior => false
  | .aportacionPublicaDeServicioPublico => false
  | .aportacionPublicaDeInteresGeneral => false
  | .impuestoEspecialSobreMediosDeTransporte => false
  | .indemnizacionQueNoEsContraprestacion => false
  | .descuentoPrevioOSimultaneo => false
  | .sumasPagadasEnNombreYPorCuentaDelCliente => false
  | _ => true

/-- [LIVA 78.Dos] [LIVA 78.Tres] Predicado de inclusión de una partida, decidible por ser finito el
conjunto de partidas. -/
def SeIncluye (p : Partida) : Prop := p.seIncluye = true

instance : DecidablePred SeIncluye := fun p =>
  inferInstanceAs (Decidable (p.seIncluye = true))

/-- Una línea de contraprestación: el concepto del art. 78 y su importe en céntimos. -/
structure Linea where
  /-- Concepto de la partida. -/
  concepto : Partida
  /-- Importe cobrado por ese concepto. -/
  importe : Centimos
  deriving Repr, DecidableEq

/-- [LIVA 78.Uno] [LIVA 78.Dos] [LIVA 78.Tres] Base imponible: suma de las partidas que el art. 78
manda incluir en la contraprestación. -/
def baseImponible (lineas : List Linea) : Centimos :=
  (lineas.filter (fun l => l.concepto.seIncluye)).map (fun l => l.importe) |>.sum

/-- [LIVA 78.Uno] Sin partidas la base es cero. -/
theorem baseImponible_nil : baseImponible [] = 0 := rfl

/-- [LIVA 78.Dos] [LIVA 78.Tres] La base de una línea más el resto es su importe si se incluye y
nada si no. -/
theorem baseImponible_cons (l : Linea) (ls : List Linea) :
    baseImponible (l :: ls) =
      (if l.concepto.seIncluye then l.importe else 0) + baseImponible ls := by
  unfold baseImponible
  by_cases h : l.concepto.seIncluye
  · simp [List.filter, h]
  · simp [List.filter, h]

/-- [LIVA 78.Dos] [LIVA 78.Tres] La base nunca excede de la suma de todos los importes cobrados: el
art. 78 excluye partidas, no las añade. -/
theorem baseImponible_le_sumaDeImportes (ls : List Linea) :
    baseImponible ls ≤ (ls.map (fun l => l.importe)).sum := by
  induction ls with
  | nil => simp [baseImponible]
  | cons l ls ih =>
    rw [baseImponible_cons]
    simp only [List.map_cons, List.sum_cons]
    by_cases h : l.concepto.seIncluye
    · rw [ite_eq_left h]
      have : l.importe + baseImponible ls ≤ l.importe + (ls.map (fun x => x.importe)).sum :=
        Nat.add_le_add_left ih _
      exact this
    · rw [ite_eq_right h, Nat.zero_add]
      exact Nat.le_trans ih (Nat.le_add_left _ l.importe)

/-- [LIVA 78.Dos.6.º] Los envases y embalajes cargados al destinatario integran la base, aunque sean
susceptibles de devolución. -/
theorem los_envases_integran_la_base (i : Centimos) :
    baseImponible [{ concepto := .envasesYEmbalajes, importe := i }] = i := by
  simp [baseImponible, Partida.seIncluye]

/-- [LIVA 78.Tres.3.º] Las sumas pagadas en nombre y por cuenta del cliente (suplidos) no integran la
base. -/
theorem los_suplidos_no_integran_la_base (i : Centimos) :
    baseImponible [{ concepto := .sumasPagadasEnNombreYPorCuentaDelCliente, importe := i }] = 0 := by
  simp [baseImponible, Partida.seIncluye]

/-- [LIVA 78.Tres.1.º] Una indemnización que no es contraprestación no integra la base. -/
theorem la_indemnizacion_ajena_a_la_contraprestacion_no_integra_la_base (i : Centimos) :
    baseImponible [{ concepto := .indemnizacionQueNoEsContraprestacion, importe := i }] = 0 := by
  simp [baseImponible, Partida.seIncluye]

/-- [LIVA 78.Tres.1.º] La indemnización del apartado dos, número 5.º —la percepción retenida por
resolución— sí integra la base: es la excepción que el propio precepto hace. -/
theorem la_percepcion_retenida_por_resolucion_si_integra_la_base (i : Centimos) :
    baseImponible [{ concepto := .percepcionesRetenidasPorResolucion, importe := i }] = i := by
  simp [baseImponible, Partida.seIncluye]

/-- [LIVA 78.Dos.1.º] Los intereses de aplazamiento posteriores a la entrega, exentos y consignados
separadamente en factura, quedan fuera de la contraprestación. -/
def interesesDeAplazamientoSeIncluyen (posteriorALaEntrega : Bool) (exentaArt20Uno18c : Bool)
    (constaSeparadamenteEnFactura : Bool) (excedeDelUsualDeMercado : Bool) : Bool :=
  if excedeDelUsualDeMercado then true
  else !(posteriorALaEntrega && exentaArt20Uno18c && constaSeparadamenteEnFactura)

/-- [LIVA 78.Dos.1.º] Los intereses de un aplazamiento posterior, exentos y consignados aparte, no
integran la base. -/
theorem los_intereses_posteriores_exentos_y_separados_no_integran_la_base :
    interesesDeAplazamientoSeIncluyen true true true false = false := by decide

/-- [LIVA 78.Dos.1.º] El exceso sobre el interés usual de mercado nunca se considera interés y se
incluye siempre, aunque el resto no se incluya. -/
theorem el_exceso_sobre_el_interes_usual_siempre_se_incluye :
    interesesDeAplazamientoSeIncluyen true true true true = true := by decide

/-- [LIVA 78.Dos.1.º] Si los intereses no constan separadamente en factura no hay salvedad y se
incluyen en la base. -/
theorem los_intereses_no_separados_en_factura_se_incluyen :
    interesesDeAplazamientoSeIncluyen true true false false = true := by decide

/-- [LIVA 78.Dos.3.º] Una subvención está vinculada al precio cuando se establece en función de las
unidades entregadas o del volumen prestado y se determina antes de la operación. -/
def subvencionVinculadaAlPrecio (enFuncionDeUnidadesOVolumen : Bool)
    (determinadaAntesDeLaOperacion : Bool) : Bool :=
  enFuncionDeUnidadesOVolumen && determinadaAntesDeLaOperacion

/-- [LIVA 78.Dos.3.º] Una subvención determinada después de la operación no se considera vinculada al
precio y no integra la base. -/
theorem la_subvencion_posterior_no_esta_vinculada_al_precio :
    subvencionVinculadaAlPrecio true false = false := by decide

/-- [LIVA 78.Dos.3.º] La subvención por unidad entregada fijada antes de la operación sí está
vinculada al precio. -/
theorem la_subvencion_por_unidad_previa_esta_vinculada_al_precio :
    subvencionVinculadaAlPrecio true true = true := by decide

/-- [LIVA 78.Dos.3.º] Las aportaciones públicas para la gestión de servicios públicos o para
actividades de interés general con destinatarios no identificables no son subvención vinculada al
precio. -/
def aportacionPublicaIntegraLaBase (gestionDeServicioPublico : Bool) (interesGeneralNoIdentificable :
    Bool) : Bool :=
  !(gestionDeServicioPublico || interesGeneralNoIdentificable)

/-- [LIVA 78.Dos.3.º.a)] La aportación para gestionar un servicio público no integra la base. -/
theorem la_aportacion_para_servicio_publico_no_integra_la_base :
    aportacionPublicaIntegraLaBase true false = false := by decide

/-- [LIVA 78.Cuatro] ¿Se entiende que la contraprestación incluyó la cuota del impuesto? La regla
general es que no, si la cuota no se repercutió expresamente en factura; se exceptúan los casos en
que la repercusión expresa no era obligatoria y las percepciones retenidas del art. 78.Dos.5.º. -/
def cuotaComprendidaEnLaContraprestacion (repercusionExpresa : Bool) (repercusionNoObligatoria : Bool)
    (percepcionRetenidaPorResolucion : Bool) : Bool :=
  repercusionExpresa || repercusionNoObligatoria || percepcionRetenidaPorResolucion

/-- [LIVA 78.Cuatro] Sin repercusión expresa, y fuera de las excepciones, se entiende que la
contraprestación no incluyó la cuota: el impuesto se gira sobre el importe íntegro. -/
theorem sin_repercusion_expresa_la_contraprestacion_no_incluye_la_cuota :
    cuotaComprendidaEnLaContraprestacion false false false = false := by decide

/-- [LIVA 78.Cuatro] Con repercusión expresa en factura la cuota ya está comprendida en la
contraprestación. -/
theorem con_repercusion_expresa_la_cuota_esta_comprendida :
    cuotaComprendidaEnLaContraprestacion true false false = true := by decide

/-- [LIVA 78.Cuatro.1.º] Si la repercusión expresa no era obligatoria, la cuota se entiende
comprendida en la contraprestación aunque no conste en factura. -/
theorem sin_obligacion_de_repercutir_la_cuota_se_entiende_comprendida :
    cuotaComprendidaEnLaContraprestacion false true false = true := by decide

/-- [LIVA 78.Cuatro.2.º] La percepción retenida por resolución del art. 78.Dos.5.º es la segunda
excepción: la cuota se entiende comprendida. -/
theorem la_percepcion_retenida_es_la_segunda_excepcion :
    cuotaComprendidaEnLaContraprestacion false false true = true := by decide

/-- [LIVA 78.Uno] Contraprestación total de una operación: el importe pactado más las partidas que el
art. 78 manda incluir. -/
def contraprestacionTotal (importePactado : Centimos) (lineas : List Linea) : Centimos :=
  importePactado + baseImponible lineas

/-- [LIVA 78.Uno] Sin partidas, la base es el importe pactado. -/
theorem contraprestacionTotal_sin_partidas (importePactado : Centimos) :
    contraprestacionTotal importePactado [] = importePactado := by
  simp [contraprestacionTotal, baseImponible]

/-! #### Art. 79. Base imponible. Reglas especiales -/

/-- [LIVA 79.Uno] Contraprestación que no consiste en dinero, total o parcialmente. -/
structure ContraprestacionNoDineraria where
  /-- Importe en dinero que las partes acordaron para la parte no dineraria. -/
  valorAcordado : Centimos
  /-- Importe que resulta de aplicar las reglas de los apartados tres y cuatro. -/
  valorSegunReglasTresYCuatro : Centimos
  /-- Parte dineraria de la contraprestación. -/
  parteDineraria : Centimos := 0
  /-- ¿Se ha acreditado el importe acordado? Si no, rige la presunción del párrafo segundo. -/
  acreditadoElValorAcordado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 79.Uno] Base de la parte no dineraria: el importe acordado si se acredita y, si no, el que
resulte de las reglas de los apartados tres y cuatro. -/
def baseNoDineraria (c : ContraprestacionNoDineraria) : Centimos :=
  if c.acreditadoElValorAcordado then c.valorAcordado else c.valorSegunReglasTresYCuatro

/-- [LIVA 79.Uno] Base de la contraprestación: el importe acordado más la parte dineraria cuando ese
resultado supera el de las reglas de los apartados tres y cuatro. -/
def baseDeLaContraprestacion (c : ContraprestacionNoDineraria) : Centimos :=
  if baseNoDineraria c < c.valorAcordado + c.parteDineraria then c.valorAcordado + c.parteDineraria
  else baseNoDineraria c

/-- [LIVA 79.Uno] La base de una contraprestación parcialmente dineraria nunca queda por debajo del
importe acordado más la parte dineraria. -/
theorem la_base_mixta_respeta_lo_acordado (c : ContraprestacionNoDineraria) :
    c.valorAcordado + c.parteDineraria ≤ baseDeLaContraprestacion c := by
  unfold baseDeLaContraprestacion
  by_cases h : baseNoDineraria c < c.valorAcordado + c.parteDineraria
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    exact Nat.le_of_not_lt h

/-- [LIVA 79.Uno] La base nunca queda por debajo de la que resulta de las reglas de los apartados
tres y cuatro. -/
theorem la_base_mixta_respeta_la_presuncion (c : ContraprestacionNoDineraria) :
    baseNoDineraria c ≤ baseDeLaContraprestacion c := by
  unfold baseDeLaContraprestacion
  by_cases h : baseNoDineraria c < c.valorAcordado + c.parteDineraria
  · rw [ite_eq_left h]
    exact Nat.le_of_lt h
  · rw [ite_eq_right h]
    exact Nat.le_refl _

/-- [LIVA 79.Uno] Permuta sin parte dineraria en la que el valor acordado supera el de las reglas de
los apartados tres y cuatro: la base es el importe acordado. -/
example : baseDeLaContraprestacion { valorAcordado := 12000, valorSegunReglasTresYCuatro := 9000 } =
    12000 := by decide

/-- [LIVA 79.Uno] Si el resultado de las reglas de los apartados tres y cuatro supera lo acordado, la
base es ese resultado. -/
example : baseDeLaContraprestacion { valorAcordado := 12000, valorSegunReglasTresYCuatro := 15000 } =
    15000 := by decide

/-- [LIVA 79.Uno] Contraprestación mixta de 1.000 euros en especie y 500 en dinero: la base es 1.500
cuando supera el resultado de las reglas especiales. -/
example : baseDeLaContraprestacion
    { valorAcordado := 100000, valorSegunReglasTresYCuatro := 90000, parteDineraria := 50000 } =
    150000 := by decide

/-- [LIVA 79.Uno] Acreditado el importe acordado, la presunción cede: la base de la parte no dineraria
es el importe acordado. -/
example : baseNoDineraria
    { valorAcordado := 7000, valorSegunReglasTresYCuatro := 9000, acreditadoElValorAcordado := true } =
    7000 := by decide

/-- [LIVA 79.Dos] Base que corresponde a cada bien o servicio de una operación de precio único, en
proporción a su valor de mercado. -/
def baseProporcionalAlValor (precioUnico valorDelBien valorTotal : Centimos) : Centimos :=
  if valorTotal = 0 then 0 else precioUnico * valorDelBien / valorTotal

/-- [LIVA 79.Dos] La parte imputada a un bien nunca excede del precio único de la operación. -/
theorem la_parte_no_excede_del_precio (precioUnico valorDelBien valorTotal : Centimos)
    (h : valorDelBien ≤ valorTotal) :
    baseProporcionalAlValor precioUnico valorDelBien valorTotal ≤ precioUnico := by
  unfold baseProporcionalAlValor
  by_cases hz : valorTotal = 0
  · rw [ite_eq_left hz]
    exact Nat.zero_le _
  · rw [ite_eq_right hz]
    calc precioUnico * valorDelBien / valorTotal ≤ precioUnico * valorTotal / valorTotal :=
          Nat.div_le_div_right (Nat.mul_le_mul_left precioUnico h)
      _ = precioUnico := Nat.mul_div_left precioUnico (Nat.pos_of_ne_zero hz)

/-- [LIVA 79.Dos] Un precio único de 1.000 euros por bienes de valor de mercado 300 y 700 se reparte
en 300 y 700 euros. -/
example : baseProporcionalAlValor 100000 30000 100000 = 30000 := by decide
example : baseProporcionalAlValor 100000 70000 100000 = 70000 := by decide

/-- [LIVA 79.Dos] El reparto no se aplica cuando el bien o servicio es prestación accesoria de otra
principal sujeta al impuesto. -/
def seRepartePorValorDeMercado (esAccesoriaDeOtraPrincipal : Bool) : Bool :=
  !esAccesoriaDeOtraPrincipal

/-- [LIVA 79.Dos] Una prestación accesoria no se reparte: sigue la suerte de la principal. -/
theorem la_accesoria_no_se_reparte : seRepartePorValorDeMercado true = false := by decide

/-- [LIVA 79.Tres] Reglas de determinación de la base en el autoconsumo y en la transferencia de
bienes del art. 9, números 1.º y 3.º. -/
inductive ReglaDeAutoconsumo where
  /-- Regla 1.ª: bienes entregados en el mismo estado en que se adquirieron. -/
  | precioDeAdquisicion
  /-- Regla 2.ª: bienes sometidos a procesos de elaboración o transformación. -/
  | costeDeLosBienesYServicios
  /-- Regla 3.ª: bienes cuyo valor se ha alterado por uso, deterioro, obsolescencia o revalorización. -/
  | valorEnElMomentoDeLaEntrega
  deriving Repr, DecidableEq

/-- [LIVA 79.Tres] Regla aplicable: la 3.ª prevalece sobre las anteriores cuando el valor de los
bienes se ha alterado; si no, la 2.ª para bienes transformados y la 1.ª para los demás. -/
def reglaDeAutoconsumo (transformadoPorElSujetoPasivo alteradoElValor : Bool) : ReglaDeAutoconsumo :=
  if alteradoElValor then .valorEnElMomentoDeLaEntrega
  else if transformadoPorElSujetoPasivo then .costeDeLosBienesYServicios
  else .precioDeAdquisicion

/-- [LIVA 79.Tres] Base del autoconsumo según la regla aplicable. -/
def baseDelAutoconsumo (regla : ReglaDeAutoconsumo) (precioDeAdquisicion coste valorEnLaEntrega :
    Centimos) : Centimos :=
  match regla with
  | .precioDeAdquisicion => precioDeAdquisicion
  | .costeDeLosBienesYServicios => coste
  | .valorEnElMomentoDeLaEntrega => valorEnLaEntrega

/-- [LIVA 79.Tres] Bienes adquiridos y entregados en el mismo estado: la base es el precio de
adquisición. -/
theorem los_bienes_sin_transformar_ni_alterar_van_al_precio_de_adquisicion :
    reglaDeAutoconsumo false false = .precioDeAdquisicion := rfl

/-- [LIVA 79.Tres] La alteración del valor desplaza la regla 1.ª y la 2.ª: manda el valor en el
momento de la entrega. -/
theorem la_alteracion_del_valor_prevalece_sobre_el_coste :
    reglaDeAutoconsumo true true = .valorEnElMomentoDeLaEntrega := rfl

/-- [LIVA 79.Tres] Bienes transformados por el sujeto pasivo y sin alteración de valor: la base es el
coste de los bienes y servicios empleados, incluidos los gastos de personal. -/
theorem los_bienes_transformados_van_al_coste :
    reglaDeAutoconsumo true false = .costeDeLosBienesYServicios := rfl

/-- [LIVA 79.Tres] La base del autoconsumo de bienes adquiridos y no transformados es el precio de
adquisición, aunque el coste sea mayor. -/
example : baseDelAutoconsumo (reglaDeAutoconsumo false false) 10000 14000 16000 = 10000 := by decide

/-- [LIVA 79.Tres] Un bien deteriorado se valora por su valor en el momento de la entrega. -/
example : baseDelAutoconsumo (reglaDeAutoconsumo true true) 10000 14000 3000 = 3000 := by decide

/-- [LIVA 79.Tres] Se presume deterioro total en las entregas de entidades sin fines lucrativos
destinadas a sus fines de interés general. -/
def sePresumeDeterioroTotal (entidadSinFinesLucrativos destinadoAFinesDeInteresGeneral : Bool) :
    Bool :=
  entidadSinFinesLucrativos && destinadoAFinesDeInteresGeneral

/-- [LIVA 79.Tres] Una entidad sin fines lucrativos que destina los bienes a sus fines de interés
general ve presumido el deterioro total. -/
theorem la_entidad_sin_fines_lucrativos_tiene_deterioro_total_presunto :
    sePresumeDeterioroTotal true true = true := by decide

/-- [LIVA 79.Tres] La presunción no alcanza a una entrega que no se destina a fines de interés
general. -/
theorem la_presuncion_no_alcanza_a_la_entrega_ajena_a_los_fines :
    sePresumeDeterioroTotal true false = false := by decide

/-- [LIVA 79.Cuatro] Base del autoconsumo de servicios: el coste de prestación, incluida la
amortización de los bienes cedidos. -/
def baseDelAutoconsumoDeServicios (costeDePrestacion amortizacionDeLosBienesCedidos : Centimos) :
    Centimos :=
  costeDePrestacion + amortizacionDeLosBienesCedidos

/-- [LIVA 79.Cuatro] La base del autoconsumo de servicios nunca es inferior al coste de prestación. -/
theorem el_autoconsumo_de_servicios_no_baja_del_coste (coste amortizacion : Centimos) :
    coste ≤ baseDelAutoconsumoDeServicios coste amortizacion :=
  Nat.le_add_right coste amortizacion

/-- [LIVA 79.Cinco] Supuestos de vinculación entre las partes de la operación. -/
inductive Vinculo where
  /-- Letra a): una parte es sujeto pasivo del Impuesto sobre Sociedades o contribuyente del IRPF o
  del IRNR y la vinculación se deduce de las normas de esos tributos. -/
  | sociedadesYContribuyentes
  /-- Letra b): relación laboral o administrativa con el sujeto pasivo. -/
  | relacionLaboralOAdministrativa
  /-- Letra c): cónyuge o parientes consanguíneos hasta el tercer grado inclusive. -/
  | conyugeOParientesHastaTercerGrado
  /-- Letra d): entidad sin fines lucrativos con sus fundadores, asociados, patronos, representantes,
  gobernantes y sus cónyuges o parientes hasta el tercer grado. -/
  | entidadSinFinesLucrativosYSuEntorno
  /-- Letra e): empresario o profesional con sus socios, asociados, miembros o partícipes. -/
  | socioAsociadoMiembroOParticipe
  /-- No hay vinculación. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIVA 79.Cinco] ¿Hay vinculación entre las partes? -/
def Vinculo.hay : Vinculo → Bool
  | .ninguno => false
  | _ => true

/-- [LIVA 79.Cinco] Todos los supuestos de las letras a) a e) son vinculación. -/
theorem los_cinco_supuestos_son_vinculacion :
    [Vinculo.sociedadesYContribuyentes, Vinculo.relacionLaboralOAdministrativa,
      Vinculo.conyugeOParientesHastaTercerGrado, Vinculo.entidadSinFinesLucrativosYSuEntorno,
      Vinculo.socioAsociadoMiembroOParticipe].all (fun v => v.hay) = true := by decide

/-- [LIVA 79.Cinco] Operación entre partes que pueden estar vinculadas y los datos de valoración. -/
structure OperacionVinculada where
  /-- Vínculo entre las partes. -/
  vinculo : Vinculo := .ninguno
  /-- ¿Deduce el destinatario totalmente el impuesto de la operación? -/
  destinatarioDeduceTotalmente : Bool := true
  /-- Contraprestación pactada. -/
  contraprestacionPactada : Centimos := 0
  /-- Valor normal de mercado de la operación. -/
  valorNormalDeMercado : Centimos := 0
  /-- ¿Determina el sujeto pasivo sus deducciones por la regla de prorrata? -/
  aplicaProrrata : Bool := false
  /-- ¿Genera la operación derecho a la deducción? -/
  generaDerechoADeduccion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 79.Cinco] ¿Se cumple alguno de los tres requisitos del párrafo sexto? a) destinatario que
no deduce totalmente y contraprestación pactada inferior a la de libre competencia; b) prorrata con
operación que no genera derecho a deducir y contraprestación inferior al valor normal de mercado;
c) prorrata con operación que genera derecho a deducir y contraprestación superior al valor normal de
mercado. -/
def cumpleAlgunRequisitoDeValoracion (o : OperacionVinculada) : Bool :=
  (!o.destinatarioDeduceTotalmente && o.contraprestacionPactada < o.valorNormalDeMercado) ||
    (o.aplicaProrrata && !o.generaDerechoADeduccion &&
      o.contraprestacionPactada < o.valorNormalDeMercado) ||
    (o.aplicaProrrata && o.generaDerechoADeduccion &&
      o.valorNormalDeMercado < o.contraprestacionPactada)

/-- [LIVA 79.Cinco] Predicado de cumplimiento de los requisitos, decidible sobre datos finitos. -/
def RequisitoDeValoracion (o : OperacionVinculada) : Prop := cumpleAlgunRequisitoDeValoracion o = true

instance : DecidablePred RequisitoDeValoracion := fun o =>
  inferInstanceAs (Decidable (cumpleAlgunRequisitoDeValoracion o = true))

/-- [LIVA 79.Cinco] Base de la operación vinculada: el valor normal de mercado cuando hay vínculo y
se cumple algún requisito; en otro caso, la contraprestación pactada. El criterio
`vinculacionRequiereLosRequisitos` decide si los requisitos son exigibles. -/
def baseDeLaOperacionVinculada (o : OperacionVinculada) (c : Criterios := {}) : Centimos :=
  if o.vinculo.hay && (!c.vinculacionRequiereLosRequisitos || cumpleAlgunRequisitoDeValoracion o)
  then o.valorNormalDeMercado
  else o.contraprestacionPactada

/-- [LIVA 79.Cinco] Sin vinculación no se corrige la contraprestación pactada. -/
theorem sin_vinculo_rige_la_contraprestacion_pactada (o : OperacionVinculada) (c : Criterios)
    (h : o.vinculo = .ninguno) : baseDeLaOperacionVinculada o c = o.contraprestacionPactada := by
  unfold baseDeLaOperacionVinculada
  have hb : o.vinculo.hay = false := by rw [h]; rfl
  rw [hb]
  simp

/-- [LIVA 79.Cinco] Con vinculación y cumplido algún requisito, la base es el valor normal de
mercado. -/
theorem con_vinculo_y_requisito_rige_el_valor_de_mercado (o : OperacionVinculada) (c : Criterios)
    (hv : o.vinculo.hay = true) (hr : cumpleAlgunRequisitoDeValoracion o = true) :
    baseDeLaOperacionVinculada o c = o.valorNormalDeMercado := by
  unfold baseDeLaOperacionVinculada
  rw [hv]
  simp [hr]

/-- [LIVA 79.Cinco] Con la lectura literal (sin exigir los requisitos), cualquier operación vinculada
se valora por el valor normal de mercado. -/
theorem la_lectura_literal_valora_siempre_por_el_valor_de_mercado (o : OperacionVinculada)
    (hv : o.vinculo.hay = true) :
    baseDeLaOperacionVinculada o { vinculacionRequiereLosRequisitos := false } =
      o.valorNormalDeMercado := by
  unfold baseDeLaOperacionVinculada
  rw [hv]
  simp

/-- [LIVA 79.Cinco] Venta de un socio a su sociedad por 100 euros con valor de mercado de 150: cumplido
el requisito de la letra a), la base es 150. -/
example :
    baseDeLaOperacionVinculada
        { vinculo := .socioAsociadoMiembroOParticipe, destinatarioDeduceTotalmente := false,
          contraprestacionPactada := 10000, valorNormalDeMercado := 15000 } =
      15000 := by decide

/-- [LIVA 79.Cinco] La misma venta con un destinatario que deduce íntegramente no cumple el requisito
de la letra a): con la lectura adoptada la base sigue siendo la pactada. -/
example :
    baseDeLaOperacionVinculada
        { vinculo := .socioAsociadoMiembroOParticipe, destinatarioDeduceTotalmente := true,
          contraprestacionPactada := 10000, valorNormalDeMercado := 15000 } =
      10000 := by decide

/-- [LIVA 79.Cinco] La lectura literal del primer párrafo valora esa misma venta por 150. -/
example :
    baseDeLaOperacionVinculada
        { vinculo := .socioAsociadoMiembroOParticipe, destinatarioDeduceTotalmente := true,
          contraprestacionPactada := 10000, valorNormalDeMercado := 15000 }
        { vinculacionRequiereLosRequisitos := false } = 15000 := by decide

/-- [LIVA 79.Cinco] La doble lectura de la vinculación depende de `Criterios`: la misma operación se
valora por el valor de mercado o por la contraprestación pactada. -/
theorem la_valoracion_vinculada_depende_del_criterio (o : OperacionVinculada)
    (hv : o.vinculo.hay = true) (hnr : cumpleAlgunRequisitoDeValoracion o = false) :
    baseDeLaOperacionVinculada o { vinculacionRequiereLosRequisitos := false } = o.valorNormalDeMercado
      ∧ baseDeLaOperacionVinculada o { vinculacionRequiereLosRequisitos := true } =
        o.contraprestacionPactada := by
  constructor
  · exact la_lectura_literal_valora_siempre_por_el_valor_de_mercado o hv
  · unfold baseDeLaOperacionVinculada
    rw [hv]
    simp [hnr]

/-- [LIVA 79.Cinco] En las entregas de bienes sin operación comparable, el valor de mercado no baja
del precio de adquisición ni del de coste. -/
def valorDeMercadoSinComparableEnEntrega (precioDeAdquisicion precioDeCoste : Centimos) : Centimos :=
  maxCentimos precioDeAdquisicion precioDeCoste

/-- [LIVA 79.Cinco] El valor de mercado de una entrega sin comparable no baja de su precio de
adquisición. -/
theorem el_valor_de_mercado_no_baja_del_precio_de_adquisicion (precioDeAdquisicion precioDeCoste :
    Centimos) : precioDeAdquisicion ≤ valorDeMercadoSinComparableEnEntrega precioDeAdquisicion
      precioDeCoste := by
  unfold valorDeMercadoSinComparableEnEntrega maxCentimos
  by_cases h : precioDeAdquisicion ≤ precioDeCoste
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    exact Nat.le_refl _

/-- [LIVA 79.Cinco] En las prestaciones de servicios sin operación comparable, el valor de mercado es
la totalidad de los costes de la prestación. -/
def valorDeMercadoSinComparableEnServicio (costesDeLaPrestacion : Centimos) : Centimos :=
  costesDeLaPrestacion

/-- [LIVA 79.Seis] Base en la transmisión del comitente al comisionista en la comisión de venta en
nombre propio: la contraprestación convenida menos la comisión. -/
def baseDeLaComisionDeVenta (contraprestacionConvenida comision : Centimos) : Centimos :=
  contraprestacionConvenida - comision

/-- [LIVA 79.Siete] Base en la transmisión del comisionista al comitente en la comisión de compra en
nombre propio: la contraprestación convenida más la comisión. -/
def baseDeLaComisionDeCompra (contraprestacionConvenida comision : Centimos) : Centimos :=
  contraprestacionConvenida + comision

/-- [LIVA 79.Ocho] Base en las prestaciones de servicios por cuenta de tercero cuando quien presta
actúa en nombre propio: la contraprestación convenida menos la comisión. -/
def baseDeLosServiciosPorCuentaDeTercero (contraprestacionConvenida comision : Centimos) : Centimos :=
  contraprestacionConvenida - comision

/-- [LIVA 79.Nueve] Base en las adquisiciones de servicios por cuenta de tercero cuando quien los
adquiere actúa en nombre propio: la contraprestación convenida más la comisión. -/
def baseDeLaAdquisicionDeServiciosPorCuentaDeTercero (contraprestacionConvenida comision : Centimos) :
    Centimos :=
  contraprestacionConvenida + comision

/-- [LIVA 79.Seis] La comisión de venta reduce la base del comitente. -/
theorem la_comision_de_venta_minora_la_base (c k : Centimos) : baseDeLaComisionDeVenta c k ≤ c :=
  Nat.sub_le c k

/-- [LIVA 79.Siete] La comisión de compra aumenta la base del comitente. -/
theorem la_comision_de_compra_aumenta_la_base (c k : Centimos) : c ≤ baseDeLaComisionDeCompra c k :=
  Nat.le_add_right c k

/-- [LIVA 79.Seis] [LIVA 79.Siete] Las dos comisiones se calculan en sentidos opuestos sobre la misma
contraprestación. -/
example : baseDeLaComisionDeVenta 100000 10000 = 90000 := by decide
example : baseDeLaComisionDeCompra 100000 10000 = 110000 := by decide

/-- [LIVA 79.Diez] La base de las operaciones que emplean oro aportado por el destinatario y no tienen
por objeto ni resultado oro de inversión añade el valor de mercado de ese oro. -/
def baseConOroAportadoPorElDestinatario (esOroDeInversion : Bool) (contraprestacion
    valorDeMercadoDelOro : Centimos) : Centimos :=
  if esOroDeInversion then contraprestacion else contraprestacion + valorDeMercadoDelOro

/-- [LIVA 79.Diez] Con oro no exento aportado por el destinatario, la base supera la contraprestación
en el valor de mercado del oro. -/
theorem el_oro_aportado_se_anade_a_la_base (c v : Centimos) (h : 0 < v) :
    c < baseConOroAportadoPorElDestinatario false c v := by
  unfold baseConOroAportadoPorElDestinatario
  simp only [Bool.false_eq_true, ite_false]
  exact Nat.lt_add_of_pos_right h

/-- [LIVA 79.Diez] Si la operación tiene por objeto oro de inversión, no se añade el oro aportado. -/
theorem el_oro_de_inversion_no_se_anade (c v : Centimos) :
    baseConOroAportadoPorElDestinatario true c v = c := by
  unfold baseConOroAportadoPorElDestinatario
  simp

/-- [LIVA 79.Once] Base de una contraprestación fijada en divisa: se aplica el tipo de cambio
vendedor del Banco de España vigente al devengo, expresado en céntimos de euro por unidad de divisa.
-/
def baseEnDivisa (importeEnDivisa tipoDeCambioVendedor : Centimos) : Centimos :=
  importeEnDivisa * tipoDeCambioVendedor / 100

/-- [LIVA 79.Once] Un tipo de cambio vendedor mayor no reduce la base. -/
theorem un_tipo_de_cambio_mayor_no_baja_la_base (importe tipo1 tipo2 : Centimos) (h : tipo1 ≤ tipo2) :
    baseEnDivisa importe tipo1 ≤ baseEnDivisa importe tipo2 := by
  unfold baseEnDivisa
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-- [LIVA 79.Once] 100 unidades de divisa a 1,10 euros por unidad dan una base de 110 euros; a 1,20,
de 120. -/
example : baseEnDivisa 10000 110 = 11000 := by decide
example : baseEnDivisa 10000 120 = 12000 := by decide

/-- [LIVA 79.Doce] Aplicación de las partidas de los apartados dos y tres del art. 78 a las bases
especiales de este artículo. -/
def baseEspecial (base : Centimos) (lineas : List Linea) : Centimos :=
  base + baseImponible lineas

/-- [LIVA 79.Doce] Sin partidas del art. 78, la base especial no se altera. -/
theorem la_base_especial_sin_partidas (base : Centimos) : baseEspecial base [] = base := by
  simp [baseEspecial, baseImponible]

/-- [LIVA 79.Doce] Un suplido no altera la base especial: el art. 78.Tres.3.º lo excluye también
aquí. -/
theorem el_suplido_no_altera_la_base_especial (base i : Centimos) :
    baseEspecial base [{ concepto := .sumasPagadasEnNombreYPorCuentaDelCliente, importe := i }] =
      base := by
  simp [baseEspecial, baseImponible, Partida.seIncluye]

/-- [LIVA 79.Doce] Un envase cargado al destinatario se añade también a la base especial. -/
theorem el_envase_se_anade_a_la_base_especial (base i : Centimos) :
    baseEspecial base [{ concepto := .envasesYEmbalajes, importe := i }] = base + i := by
  simp [baseEspecial, baseImponible, Partida.seIncluye]

/-! #### Art. 80. Modificación de la base imponible -/

/-- Meses de calendario transcurridos entre dos fechas; `0` si la segunda es anterior a la primera.
Simplificación: el cómputo es de fecha a fecha por meses (`anio * 12 + mes`) y no ajusta el día. -/
def mesesDeFechaAFecha (desde hasta : Fecha) : Nat :=
  if hasta.anio * 12 + hasta.mes < desde.anio * 12 + desde.mes then 0
  else hasta.anio * 12 + hasta.mes - (desde.anio * 12 + desde.mes)

/-- Meses de calendario transcurridos entre dos fechas del mismo año: la diferencia de meses, sin
bajar de cero. -/
theorem mesesDeFechaAFecha_del_mismo_anio (anio mes1 mes2 dia : Nat) :
    mesesDeFechaAFecha ⟨anio, mes1, dia⟩ ⟨anio, mes2, dia⟩ = mes2 - mes1 := by
  unfold mesesDeFechaAFecha
  by_cases h : anio * 12 + mes2 < anio * 12 + mes1
  · rw [ite_eq_left h]
    have hlt : mes2 < mes1 := Nat.lt_of_add_lt_add_left h
    exact (Nat.sub_eq_zero_of_le (Nat.le_of_lt hlt)).symm
  · rw [ite_eq_right h]
    exact Nat.add_sub_add_left (anio * 12) mes2 mes1

/-- Meses de calendario transcurridos entre dos fechas del mismo mes: exactamente los meses sumados. -/
theorem mesesDeFechaAFecha_del_mismo_mes (a : Fecha) (n : Nat) :
    mesesDeFechaAFecha ⟨a.anio, a.mes, a.dia⟩ ⟨a.anio, a.mes + n, a.dia⟩ = n := by
  rw [mesesDeFechaAFecha_del_mismo_anio]
  exact Nat.add_sub_cancel_left a.mes n

/-- ¿Cabe todavía actuar dentro de los `meses` meses siguientes a una fecha? -/
def dentroDelPlazoDeMeses (meses : Nat) (desde hasta : Fecha) : Bool :=
  mesesDeFechaAFecha desde hasta ≤ meses

/-- [LIVA 80.Tres] Un mes antes del vencimiento del plazo sigue habiendo plazo; dos meses y un día
después ya no. -/
example : dentroDelPlazoDeMeses 2 ⟨2019, 6, 30⟩ ⟨2019, 8, 30⟩ = true := by decide
example : dentroDelPlazoDeMeses 2 ⟨2019, 6, 30⟩ ⟨2019, 9, 2⟩ = false := by decide

/-- [LIVA 80.Uno.1.º] Reducción de la base por devolución de envases y embalajes susceptibles de
reutilización. -/
def reduccionPorEnvasesDevueltos (envasesReutilizablesDevueltos : Centimos) : Centimos :=
  envasesReutilizablesDevueltos

/-- [LIVA 80.Uno.2.º] Reducción de la base por descuentos y bonificaciones posteriores, que solo
operan si están debidamente justificados. -/
def reduccionPorDescuentosPosteriores (descuentosPosteriores : Centimos) (justificados : Bool) :
    Centimos :=
  if justificados then descuentosPosteriores else 0

/-- [LIVA 80.Uno] Reducción total del apartado uno y base resultante. -/
def reduccionDelApartadoUno (envasesDevueltos descuentosPosteriores : Centimos)
    (descuentosJustificados : Bool) : Centimos :=
  reduccionPorEnvasesDevueltos envasesDevueltos +
    reduccionPorDescuentosPosteriores descuentosPosteriores descuentosJustificados

/-- [LIVA 80.Uno] Base imponible una vez practicadas las reducciones del apartado uno. -/
def baseTrasElApartadoUno (base envasesDevueltos descuentosPosteriores : Centimos)
    (descuentosJustificados : Bool) : Centimos :=
  base - reduccionDelApartadoUno envasesDevueltos descuentosPosteriores descuentosJustificados

/-- [LIVA 80.Uno] Las reducciones del apartado uno no pueden hacer negativa la base. -/
theorem las_reducciones_del_apartado_uno_no_superan_la_base (base e d : Centimos) (j : Bool) :
    baseTrasElApartadoUno base e d j ≤ base := Nat.sub_le base _

/-- [LIVA 80.Uno.2.º] Un descuento posterior no justificado no reduce la base. -/
theorem el_descuento_posterior_injustificado_no_reduce_la_base (base e d : Centimos) :
    baseTrasElApartadoUno base e d false = base - e := by
  simp [baseTrasElApartadoUno, reduccionDelApartadoUno, reduccionPorDescuentosPosteriores,
    reduccionPorEnvasesDevueltos]

/-- [LIVA 80.Uno.2.º] El descuento posterior justificado reduce la base en su importe. -/
theorem el_descuento_posterior_justificado_reduce_la_base (base e d : Centimos) :
    baseTrasElApartadoUno base e d true = base - (e + d) := by
  simp [baseTrasElApartadoUno, reduccionDelApartadoUno, reduccionPorDescuentosPosteriores,
    reduccionPorEnvasesDevueltos]

/-- [LIVA 80.Dos] Cuantía de la modificación de la base por resolución firme o alteración del precio:
positiva si el precio sube y negativa si baja. -/
def modificacionDelApartadoDos (baseInicial baseResultante : Centimos) : Saldo :=
  (baseResultante : Int) - (baseInicial : Int)

/-- [LIVA 80.Dos] La modificación devuelve la base resultante al sumarla a la base inicial. -/
theorem la_modificacion_del_apartado_dos_reconstruye_la_base (b r : Centimos) :
    modificacionDelApartadoDos b r + (b : Int) = (r : Int) := by
  unfold modificacionDelApartadoDos
  exact Int.sub_add_cancel (r : Int) (b : Int)

/-- [LIVA 80.Dos] Una resolución que deja la operación sin efecto reduce la base. -/
theorem la_resolucion_que_anula_la_operacion_reduce_la_base (b : Centimos) (h : 0 < b) :
    modificacionDelApartadoDos b 0 < 0 := by
  unfold modificacionDelApartadoDos
  have hpos : (0 : Int) < (b : Int) := Int.ofNat_lt.mpr h
  simpa using hpos

/-- [LIVA 80.Dos] Una alteración del precio al alza aumenta la base. -/
theorem la_alteracion_del_precio_al_alza_aumenta_la_base (b r : Centimos) (h : b < r) :
    0 < modificacionDelApartadoDos b r := by
  unfold modificacionDelApartadoDos
  have hpos : (b : Int) < (r : Int) := Int.ofNat_lt.mpr h
  simpa using hpos

/-- [LIVA 80.Dos] Resolución de una operación de 1.000 euros: la modificación es de menos 1.000. -/
example : modificacionDelApartadoDos 100000 0 = -100000 := by decide

/-- [LIVA 80.Tres] Datos del concurso a efectos de la reducción de la base. -/
structure DatosDelConcurso where
  /-- ¿Se dictó el auto de declaración de concurso después del devengo de la operación? -/
  autoPosteriorAlDevengo : Bool
  /-- ¿El destinatario ha dejado de hacer efectivo el pago de las cuotas repercutidas? -/
  cuotasImpagadas : Bool
  /-- Fin del plazo máximo del art. 21.1.5.º de la Ley 22/2003. -/
  finDelPlazoMaximoArt21 : Fecha
  /-- Fecha en que se pretende modificar la base. -/
  fechaDeLaModificacion : Fecha
  deriving Repr, DecidableEq

/-- [LIVA 80.Tres] La reducción por concurso exige cuotas impagadas, auto de declaración posterior al
devengo y que no hayan transcurrido los dos meses siguientes al fin del plazo máximo del art. 21.1.5.º
de la Ley 22/2003. -/
def procedeLaReduccionPorConcurso (d : DatosDelConcurso) : Bool :=
  d.cuotasImpagadas && d.autoPosteriorAlDevengo &&
    dentroDelPlazoDeMeses 2 d.finDelPlazoMaximoArt21 d.fechaDeLaModificacion

/-- [LIVA 80.Tres] Sin auto de declaración de concurso posterior al devengo no hay reducción. -/
theorem sin_auto_posterior_al_devengo_no_hay_reduccion_por_concurso
    (d : DatosDelConcurso) (h : d.autoPosteriorAlDevengo = false) :
    procedeLaReduccionPorConcurso d = false := by
  unfold procedeLaReduccionPorConcurso
  rw [h]
  simp

/-- [LIVA 80.Tres] Con el pago ya efectuado tampoco procede la reducción: el precepto exige que el
destinatario «no haya hecho efectivo el pago». -/
theorem con_las_cuotas_pagadas_no_hay_reduccion_por_concurso (d : DatosDelConcurso)
    (h : d.cuotasImpagadas = false) : procedeLaReduccionPorConcurso d = false := by
  unfold procedeLaReduccionPorConcurso
  rw [h]
  simp

/-- [LIVA 80.Tres] Un concurso cuyo plazo máximo del art. 21.1.5.º termina el 30 de junio de 2019 admite
la modificación el 30 de agosto y ya no el 2 de septiembre. -/
example :
    procedeLaReduccionPorConcurso
        { autoPosteriorAlDevengo := true, cuotasImpagadas := true,
          finDelPlazoMaximoArt21 := ⟨2019, 6, 30⟩, fechaDeLaModificacion := ⟨2019, 8, 30⟩ } =
      true := by decide

example :
    procedeLaReduccionPorConcurso
        { autoPosteriorAlDevengo := true, cuotasImpagadas := true,
          finDelPlazoMaximoArt21 := ⟨2019, 6, 30⟩, fechaDeLaModificacion := ⟨2019, 9, 2⟩ } =
      false := by decide

/-- [LIVA 80.Tres] Causas de conclusión del concurso del art. 176.1 de la Ley 22/2003 a las que el
precepto anuda la rectificación al alza. -/
inductive CausaDeConclusion where
  /-- Apartado 1.º del art. 176.1. -/
  | apartado1
  /-- Apartado 4.º del art. 176.1. -/
  | apartado4
  /-- Apartado 5.º del art. 176.1. -/
  | apartado5
  /-- Cualquier otra causa de conclusión. -/
  | otraCausa
  deriving Repr, DecidableEq

/-- [LIVA 80.Tres] Solo la conclusión por las causas de los apartados 1.º, 4.º y 5.º del art. 176.1 de
la Ley Concursal obliga a modificar de nuevo la base al alza. -/
def obligaRectificarAlAlza : CausaDeConclusion → Bool
  | .apartado1 => true
  | .apartado4 => true
  | .apartado5 => true
  | .otraCausa => false

/-- [LIVA 80.Tres] Tres de las cuatro causas de conclusión obligan a rectificar al alza. -/
theorem tres_causas_de_conclusion_obligan_a_rectificar :
    [CausaDeConclusion.apartado1, CausaDeConclusion.apartado4, CausaDeConclusion.apartado5].all
      obligaRectificarAlAlza = true := by decide

/-- [LIVA 80.Tres] La conclusión por otra causa no obliga a rectificar al alza. -/
theorem la_conclusion_por_otra_causa_no_obliga_a_rectificar :
    obligaRectificarAlAlza .otraCausa = false := rfl

/-- [LIVA 80.Cuatro] Plazo de espera de la condición 1.ª: un año o, para quien no superó el umbral de
volumen de operaciones, seis meses. -/
inductive PlazoDeIncobrable where
  /-- Seis meses, solo para volúmenes de operaciones que no superen el umbral. -/
  | seisMeses
  /-- Un año, plazo general. -/
  | unAnio
  deriving Repr, DecidableEq

/-- [LIVA 80.Cuatro] Meses de cada plazo de espera. -/
def PlazoDeIncobrable.meses : PlazoDeIncobrable → Nat
  | .seisMeses => 6
  | .unAnio => 12

/-- [LIVA 80.Cuatro.A.1.ª] Umbral de volumen de operaciones del año natural inmediato anterior:
6.010.121,04 euros. -/
def umbralVolumenDeOperaciones : Centimos := 601012104

/-- [LIVA 80.Cuatro.A.3.ª] Umbral de base imponible del destinatario que no actúa como empresario o
profesional: 50 euros. -/
def umbralBaseDelDestinatarioNoEmpresario : Centimos := euros 50

/-- [LIVA 80.Cuatro.A.1.ª] ¿Puede el titular del crédito acogerse al plazo de seis meses? Solo si su
volumen de operaciones no excedió del umbral. -/
def puedeElegirSeisMeses (volumenDeOperacionesAnioAnterior : Centimos) : Bool :=
  volumenDeOperacionesAnioAnterior ≤ umbralVolumenDeOperaciones

/-- [LIVA 80.Cuatro.A.1.ª] Plazo de espera aplicable: el elegido si cabe el de seis meses y, si no, el
año. -/
def plazoDeEsperaAplicable (volumenDeOperacionesAnioAnterior : Centimos)
    (eleccion : PlazoDeIncobrable) : PlazoDeIncobrable :=
  if puedeElegirSeisMeses volumenDeOperacionesAnioAnterior then eleccion else .unAnio

/-- [LIVA 80.Cuatro] Quien supera el umbral de 6.010.121,04 euros espera un año, elija lo que elija. -/
theorem quien_supera_el_umbral_espera_un_anio (v : Centimos) (e : PlazoDeIncobrable)
    (h : umbralVolumenDeOperaciones < v) : plazoDeEsperaAplicable v e = .unAnio := by
  unfold plazoDeEsperaAplicable puedeElegirSeisMeses
  have h' : ¬ (v ≤ umbralVolumenDeOperaciones) := Nat.not_le_of_lt h
  simp [h']

/-- [LIVA 80.Cuatro] Quien no supera el umbral puede acogerse a los seis meses. -/
theorem quien_no_supera_el_umbral_puede_elegir_seis_meses (v : Centimos)
    (h : v ≤ umbralVolumenDeOperaciones) : plazoDeEsperaAplicable v .seisMeses = .seisMeses := by
  unfold plazoDeEsperaAplicable puedeElegirSeisMeses
  simp [h]

/-- [LIVA 80.Cuatro] Dos millones de euros de volumen permiten el plazo de seis meses; siete millones,
no. -/
example : plazoDeEsperaAplicable (euros 2000000) .seisMeses = .seisMeses := by decide
example : plazoDeEsperaAplicable (euros 7000000) .seisMeses = .unAnio := by decide

/-- [LIVA 80.Cuatro] Crédito por cuotas repercutidas y datos de las condiciones del apartado cuatro. -/
structure CreditoIncobrable where
  /-- Meses transcurridos desde el devengo o, en operaciones a plazo, desde el vencimiento. -/
  mesesDesdeElDevengoOVencimiento : Nat
  /-- Meses transcurridos hasta el momento en que se pretende modificar la base. -/
  mesesHastaLaModificacion : Nat
  /-- El impago consta en los libros registro exigidos por el impuesto (condición 2.ª). -/
  constaEnLosLibrosRegistro : Bool
  /-- El destinatario actúa como empresario o profesional. -/
  destinatarioEmpresario : Bool
  /-- Base imponible de la operación, IVA excluido. -/
  baseImponibleDeLaOperacion : Centimos
  /-- Se ha instado el cobro por reclamación judicial, requerimiento notarial u otro medio fehaciente,
  o hay certificación del ente público deudor (condición 4.ª). -/
  reclamacionAcreditada : Bool
  /-- Plazo elegido dentro de los dos que permite la condición 1.ª. -/
  eleccionDePlazo : PlazoDeIncobrable := .unAnio
  /-- Volumen de operaciones del año natural anterior. -/
  volumenDeOperacionesAnioAnterior : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 80.Cuatro.A.1.ª] Plazo de espera que rige para el crédito. -/
def CreditoIncobrable.plazoDeEspera (c : CreditoIncobrable) : Nat :=
  (plazoDeEsperaAplicable c.volumenDeOperacionesAnioAnterior c.eleccionDePlazo).meses

/-- [LIVA 80.Cuatro.A.1.ª] ¿Ha transcurrido el plazo de espera desde el devengo o el vencimiento? -/
def cumpleLaCondicion1 (c : CreditoIncobrable) : Bool :=
  c.plazoDeEspera ≤ c.mesesDesdeElDevengoOVencimiento

/-- [LIVA 80.Cuatro.A.3.ª] El destinatario actúa como empresario o profesional, o la base imponible de
la operación supera 50 euros. -/
def cumpleLaCondicion3 (c : CreditoIncobrable) : Bool :=
  c.destinatarioEmpresario || umbralBaseDelDestinatarioNoEmpresario < c.baseImponibleDeLaOperacion

/-- [LIVA 80.Cuatro.A)] ¿Es el crédito total o parcialmente incobrable? -/
def esIncobrable (c : CreditoIncobrable) : Bool :=
  cumpleLaCondicion1 c && c.constaEnLosLibrosRegistro && cumpleLaCondicion3 c && c.reclamacionAcreditada

/-- [LIVA 80.Cuatro.B] Plazo para practicar la modificación: los seis meses siguientes a la
finalización del periodo de la condición 1.ª. -/
def plazoParaModificarLaBase : Nat := 6

/-- [LIVA 80.Cuatro.B] ¿Se modifica la base dentro de los seis meses siguientes al plazo de espera? -/
def modificaDentroDelPlazo (c : CreditoIncobrable) : Bool :=
  c.plazoDeEspera ≤ c.mesesHastaLaModificacion &&
    c.mesesHastaLaModificacion ≤ c.plazoDeEspera + plazoParaModificarLaBase

/-- [LIVA 80.Cuatro] Procedencia de la reducción de la base por crédito incobrable: crédito incobrable
y modificación practicada dentro de plazo. -/
def procedeLaReduccionPorIncobrable (c : CreditoIncobrable) : Bool :=
  esIncobrable c && modificaDentroDelPlazo c

/-- [LIVA 80.Cuatro] Un crédito impagado de un particular por importe de 40 euros no es reducible: la
condición 3.ª exige base superior a 50 euros cuando el destinatario no es empresario. -/
example :
    esIncobrable
        { mesesDesdeElDevengoOVencimiento := 12, mesesHastaLaModificacion := 15,
          constaEnLosLibrosRegistro := true, destinatarioEmpresario := false,
          baseImponibleDeLaOperacion := 4000, reclamacionAcreditada := true } =
      false := by decide

/-- [LIVA 80.Cuatro] El mismo crédito de 40 euros sí es reducible si el destinatario es empresario: la
condición 3.ª se cumple entonces sin umbral. -/
example :
    esIncobrable
        { mesesDesdeElDevengoOVencimiento := 12, mesesHastaLaModificacion := 15,
          constaEnLosLibrosRegistro := true, destinatarioEmpresario := true,
          baseImponibleDeLaOperacion := 4000, reclamacionAcreditada := true } =
      true := by decide

/-- [LIVA 80.Cuatro] Un crédito de 50 euros exactos tampoco se reduce para un particular: el umbral
exige que la base «sea superior a 50 euros». -/
example :
    esIncobrable
        { mesesDesdeElDevengoOVencimiento := 12, mesesHastaLaModificacion := 15,
          constaEnLosLibrosRegistro := true, destinatarioEmpresario := false,
          baseImponibleDeLaOperacion := 5000, reclamacionAcreditada := true } =
      false := by decide

/-- [LIVA 80.Cuatro] Con cincuenta euros y un céntimo ya se supera el umbral. -/
example :
    esIncobrable
        { mesesDesdeElDevengoOVencimiento := 12, mesesHastaLaModificacion := 15,
          constaEnLosLibrosRegistro := true, destinatarioEmpresario := false,
          baseImponibleDeLaOperacion := 5001, reclamacionAcreditada := true } =
      true := by decide

/-- [LIVA 80.Cuatro] La empresa con volumen anual de dos millones espera seis meses: puede modificar
entre los meses 6 y 12. -/
example :
    procedeLaReduccionPorIncobrable
        { mesesDesdeElDevengoOVencimiento := 6, mesesHastaLaModificacion := 12,
          constaEnLosLibrosRegistro := true, destinatarioEmpresario := true,
          baseImponibleDeLaOperacion := 100000, reclamacionAcreditada := true,
          eleccionDePlazo := .seisMeses, volumenDeOperacionesAnioAnterior := euros 2000000 } =
      true := by decide

/-- [LIVA 80.Cuatro] Esa misma empresa no puede modificar en el mes 13: el plazo de seis meses para
rectificar ya ha terminado. -/
example :
    procedeLaReduccionPorIncobrable
        { mesesDesdeElDevengoOVencimiento := 6, mesesHastaLaModificacion := 13,
          constaEnLosLibrosRegistro := true, destinatarioEmpresario := true,
          baseImponibleDeLaOperacion := 100000, reclamacionAcreditada := true,
          eleccionDePlazo := .seisMeses, volumenDeOperacionesAnioAnterior := euros 2000000 } =
      false := by decide

/-- [LIVA 80.Cuatro] Quien supera el umbral de volumen de operaciones no puede modificar antes del año
aunque elija seis meses. -/
theorem el_gran_empresario_no_modifica_antes_del_anio (c : CreditoIncobrable)
    (h : umbralVolumenDeOperaciones < c.volumenDeOperacionesAnioAnterior)
    (hm : c.mesesHastaLaModificacion < 12) : modificaDentroDelPlazo c = false := by
  have hp : c.plazoDeEspera = 12 := by
    unfold CreditoIncobrable.plazoDeEspera
    rw [quien_supera_el_umbral_espera_un_anio _ _ h]
    rfl
  unfold modificaDentroDelPlazo
  rw [hp]
  have h' : ¬ (12 ≤ c.mesesHastaLaModificacion) := Nat.not_le_of_gt hm
  simp [h']

/-- [LIVA 80.Cuatro.B] Pasado el plazo de espera, la modificación solo cabe en los seis meses
siguientes. -/
theorem pasado_el_plazo_de_espera_solo_caben_seis_meses (c : CreditoIncobrable)
    (h : c.plazoDeEspera + plazoParaModificarLaBase < c.mesesHastaLaModificacion) :
    modificaDentroDelPlazo c = false := by
  unfold modificaDentroDelPlazo
  have h' : ¬ (c.mesesHastaLaModificacion ≤ c.plazoDeEspera + plazoParaModificarLaBase) :=
    Nat.not_le_of_lt h
  simp [h']

/-- [LIVA 80.Cuatro.C] El cobro posterior de un crédito ya reducido no reabre la base, salvo que el
sujeto pasivo desista de la reclamación o llegue a un acuerdo de cobro. -/
def obligaRectificarAlAlzaPorElCobro (desistimientoOAcuerdoDeCobro : Bool) : Bool :=
  desistimientoOAcuerdoDeCobro

/-- [LIVA 80.Cuatro.C] Cuando el destinatario no actúa como empresario o profesional se entiende que el
IVA está incluido en las cantidades percibidas, en la misma proporción que la parte cobrada. -/
def elIvaEstaIncluidoEnLoCobrado (destinatarioEmpresario : Bool) : Bool :=
  !destinatarioEmpresario

/-- [LIVA 80.Cuatro.C] El simple cobro posterior no obliga a rectificar al alza. -/
theorem el_cobro_posterior_no_obliga_a_rectificar_al_alza :
    obligaRectificarAlAlzaPorElCobro false = false := rfl

/-- [LIVA 80.Cuatro.C] El desistimiento de la reclamación o el acuerdo de cobro obligan a rectificar al
alza en el plazo de un mes con factura rectificativa. -/
theorem el_desistimiento_obliga_a_rectificar_al_alza :
    obligaRectificarAlAlzaPorElCobro true = true := rfl

/-- [LIVA 80.Cuatro.C] Para un particular, el IVA se entiende incluido en lo cobrado. -/
theorem para_el_particular_el_iva_va_incluido_en_lo_cobrado :
    elIvaEstaIncluidoEnLoCobrado false = true := rfl

/-- [LIVA 80.Cinco] Datos del crédito que condicionan la procedencia de la modificación de la base por
los apartados tres y cuatro. -/
structure CircunstanciasDelCredito where
  /-- Apartado por el que se pretende modificar la base. -/
  porConcurso : Bool := false
  /-- El crédito goza de garantía real. -/
  garantiaReal : Bool := false
  /-- El crédito está afianzado por entidad de crédito o sociedad de garantía recíproca. -/
  afianzadoPorEntidadDeCredito : Bool := false
  /-- El crédito está cubierto por un contrato de seguro de crédito o de caución. -/
  cubiertoPorSeguro : Bool := false
  /-- El crédito es entre personas o entidades vinculadas del art. 79.Cinco. -/
  entreVinculadas : Bool := false
  /-- El crédito es adeudado o afianzado por entes públicos. -/
  entePublico : Bool := false
  /-- El destinatario no está establecido en el territorio de aplicación, ni en Canarias, Ceuta o
  Melilla. -/
  destinatarioNoEstablecido : Bool := false
  /-- Concurre un procedimiento de insolvencia del Reglamento (UE) 2015/848 declarado por órgano
  jurisdiccional de otro Estado miembro. -/
  insolvenciaReglamento2015_848 : Bool := false
  /-- El devengo de las cuotas es anterior al auto de declaración de concurso. -/
  devengoAnteriorAlAuto : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 80.Cinco.1.ª.a)] La garantía real excluye la modificación de la parte garantizada. -/
def excluidaPorGarantiaReal (c : CircunstanciasDelCredito) : Bool :=
  c.garantiaReal

/-- [LIVA 80.Cinco.1.ª.b)] El afianzamiento por entidad de crédito o sociedad de garantía recíproca y
la cobertura por seguro de crédito o caución excluyen la modificación de la parte afianzada o
asegurada. -/
def excluidaPorAfianzamientoOSeguro (c : CircunstanciasDelCredito) : Bool :=
  c.afianzadoPorEntidadDeCredito || c.cubiertoPorSeguro

/-- [LIVA 80.Cinco.1.ª.c)] Los créditos entre personas o entidades vinculadas del art. 79.Cinco no
modifican la base. -/
def excluidaPorVinculacion (c : CircunstanciasDelCredito) : Bool :=
  c.entreVinculadas

/-- [LIVA 80.Cinco.1.ª.d)] Los créditos adeudados o afianzados por entes públicos se excluyen por
concurso; la propia letra d) exceptúa la reducción por créditos incobrables del apartado cuatro. -/
def excluidaPorEntePublico (c : CircunstanciasDelCredito) : Bool :=
  c.entePublico && c.porConcurso

/-- [LIVA 80.Cinco.2.ª] Un destinatario no establecido excluye la modificación, salvo que el crédito sea
incobrable por un procedimiento de insolvencia del Reglamento (UE) 2015/848, que remite al apartado
tres. -/
def excluidaPorNoEstablecimiento (c : CircunstanciasDelCredito) : Bool :=
  c.destinatarioNoEstablecido && !(c.porConcurso && c.insolvenciaReglamento2015_848)

/-- [LIVA 80.Cinco.3.ª] No se modifica la base por el apartado cuatro después del auto de concurso para
créditos devengados antes de él. -/
def excluidaPorDevengoAnteriorAlAuto (c : CircunstanciasDelCredito) : Bool :=
  !c.porConcurso && c.devengoAnteriorAlAuto

/-- [LIVA 80.Cinco] ¿Procede la modificación de la base con estas circunstancias? -/
def procedeLaModificacionConLasExclusiones (c : CircunstanciasDelCredito) : Bool :=
  !(excluidaPorGarantiaReal c || excluidaPorAfianzamientoOSeguro c || excluidaPorVinculacion c ||
    excluidaPorEntePublico c || excluidaPorNoEstablecimiento c || excluidaPorDevengoAnteriorAlAuto c)

/-- [LIVA 80.Cinco.1.ª.c)] Un crédito entre vinculadas nunca modifica la base, ni por concurso ni por
incobrable. -/
theorem las_vinculadas_nunca_modifican_la_base (c : CircunstanciasDelCredito)
    (h : c.entreVinculadas = true) : procedeLaModificacionConLasExclusiones c = false := by
  simp [procedeLaModificacionConLasExclusiones, excluidaPorVinculacion, h]

/-- [LIVA 80.Cinco.1.ª.d)] Un crédito adeudado por un ente público no reduce la base por el procedimiento
concursal. -/
theorem el_credito_del_ente_publico_no_se_reduce_por_concurso (c : CircunstanciasDelCredito)
    (h : c.entePublico = true) (hp : c.porConcurso = true) :
    procedeLaModificacionConLasExclusiones c = false := by
  simp [procedeLaModificacionConLasExclusiones, excluidaPorEntePublico, h, hp]

/-- [LIVA 80.Cinco.1.ª.d)] La letra d) no se aplica a la reducción por créditos incobrables: el crédito
de un ente público sí puede reducir la base por el apartado cuatro. -/
theorem el_credito_del_ente_publico_puede_ser_incobrable :
    procedeLaModificacionConLasExclusiones { porConcurso := false, entePublico := true } = true := by
  decide

/-- [LIVA 80.Cinco.3.ª] Un crédito devengado antes del auto no se reduce por el apartado cuatro. -/
example :
    procedeLaModificacionConLasExclusiones
        { porConcurso := false, devengoAnteriorAlAuto := true } = false := by decide

/-- [LIVA 80.Cinco.2.ª] El crédito de un destinatario no establecido no se reduce, salvo que concurra
un procedimiento de insolvencia del Reglamento (UE) 2015/848 declarado en otro Estado miembro. -/
example :
    procedeLaModificacionConLasExclusiones
        { porConcurso := false, destinatarioNoEstablecido := true } = false := by decide

example :
    procedeLaModificacionConLasExclusiones
        { porConcurso := true, destinatarioNoEstablecido := true,
          insolvenciaReglamento2015_848 := true } = true := by decide

/-- [LIVA 80.Cinco.4.ª] Importe del IVA que se entiende incluido en las cantidades percibidas en un pago
parcial anterior a la modificación de la base: se aplica el tipo al importe percibido entendido como
contraprestación con el impuesto ya incluido, de modo que el IVA quede incluido en la misma proporción
que la parte de contraprestación satisfecha. -/
def ivaIncluidoEnElPagoParcial (tipoEnPuntosBasicos : PuntosBasicos) (importePercibido : Centimos) :
    Centimos :=
  importePercibido * tipoEnPuntosBasicos / (10000 + tipoEnPuntosBasicos)

/-- [LIVA 80.Cinco.4.ª] La regla 4.ª solo alcanza a los pagos parciales anteriores a la modificación de
la base: en los posteriores no hay impuesto que entenderse incluido en lo percibido. -/
def ivaIncluidoEnElPago (pagoAnteriorALaModificacion : Bool) (tipoEnPuntosBasicos : PuntosBasicos)
    (importePercibido : Centimos) : Centimos :=
  if pagoAnteriorALaModificacion then
    ivaIncluidoEnElPagoParcial tipoEnPuntosBasicos importePercibido
  else 0

/-- [LIVA 80.Cinco.4.ª] El IVA incluido en el pago no supera lo percibido: la parte de contraprestación
satisfecha no puede ser negativa. -/
theorem el_iva_incluido_no_supera_lo_percibido (tipoEnPuntosBasicos importePercibido : Nat) :
    ivaIncluidoEnElPagoParcial tipoEnPuntosBasicos importePercibido ≤ importePercibido := by
  unfold ivaIncluidoEnElPagoParcial
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm (10000 + tipoEnPuntosBasicos) importePercibido]
  exact Nat.mul_le_mul_left importePercibido (Nat.le_add_left tipoEnPuntosBasicos 10000)

/-- [LIVA 80.Cinco.4.ª] La parte de contraprestación satisfecha más el IVA incluido en ella reconstruyen
la cantidad percibida. -/
theorem la_contraprestacion_satisfecha_mas_el_iva_reconstruye_lo_percibido
    (tipoEnPuntosBasicos importePercibido : Nat) :
    (importePercibido - ivaIncluidoEnElPagoParcial tipoEnPuntosBasicos importePercibido) +
        ivaIncluidoEnElPagoParcial tipoEnPuntosBasicos importePercibido = importePercibido := by
  rw [Nat.add_comm]
  exact Nat.add_sub_of_le
    (el_iva_incluido_no_supera_lo_percibido tipoEnPuntosBasicos importePercibido)

/-- [LIVA 80.Cinco.4.ª] En el pago parcial anterior a la modificación el IVA se entiende incluido en lo
percibido. -/
theorem en_el_pago_anterior_a_la_modificacion_el_iva_va_incluido (t : PuntosBasicos) (i : Centimos) :
    ivaIncluidoEnElPago true t i = ivaIncluidoEnElPagoParcial t i := by
  unfold ivaIncluidoEnElPago
  rw [ite_eq_left rfl]

/-- [LIVA 80.Cinco.4.ª] En el pago posterior a la modificación no hay IVA que entenderse incluido. -/
theorem en_el_pago_posterior_a_la_modificacion_no_hay_iva_incluido (t : PuntosBasicos)
    (i : Centimos) : ivaIncluidoEnElPago false t i = 0 := by
  unfold ivaIncluidoEnElPago
  rw [ite_eq_right (by simp)]

/-- [LIVA 80.Cinco.4.ª] El IVA incluido crece con el importe percibido. -/
theorem el_iva_incluido_crece_con_lo_percibido (t : PuntosBasicos) {a b : Centimos} (h : a ≤ b) :
    ivaIncluidoEnElPagoParcial t a ≤ ivaIncluidoEnElPagoParcial t b := by
  unfold ivaIncluidoEnElPagoParcial
  exact Nat.div_le_div_right (Nat.mul_le_mul_right t h)

/-- [LIVA 80.Cinco.4.ª] Un pago de 121 euros al 21 por ciento lleva 21 euros de IVA incluido: 100 euros
de contraprestación satisfecha y 21 de impuesto. -/
example : ivaIncluidoEnElPago true 2100 (euros 121) = euros 21 := by decide

example : euros 121 - ivaIncluidoEnElPagoParcial 2100 (euros 121) = euros 100 := by decide

/-- [LIVA 80.Cinco.4.ª] Un pago posterior a la modificación no lleva IVA incluido por esta regla. -/
example : ivaIncluidoEnElPago false 2100 (euros 121) = 0 := by decide

/-- [LIVA 80.Cinco.5.ª] Datos del destinatario que rectifica sus deducciones conforme al art. 114,
apartado dos, número 2.º, cuarto párrafo. -/
structure DestinatarioQueRectifica where
  /-- Ha rectificado sus deducciones como consecuencia de la modificación de la base. -/
  rectificaSusDeducciones : Bool := true
  /-- Ha tenido derecho a la deducción total del Impuesto. -/
  tieneDerechoALaDeduccionTotal : Bool := true
  /-- Importe de la cuota del Impuesto no deducible. -/
  cuotaNoDeducible : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 80.Cinco.5.ª] La rectificación de las deducciones del destinatario determina el nacimiento del
correspondiente crédito en favor de la Hacienda Pública por la cuota rectificada. -/
def creditoEnFavorDeLaHaciendaPublica (d : DestinatarioQueRectifica) (cuotaRectificada : Centimos) :
    Centimos :=
  if d.rectificaSusDeducciones then cuotaRectificada else 0

/-- [LIVA 80.Cinco.5.ª] Si el destinatario no ha tenido derecho a la deducción total del Impuesto, resulta
también deudor frente a la Hacienda Pública por el importe de la cuota no deducible. -/
def deudaDelDestinatarioPorLaCuotaNoDeducible (d : DestinatarioQueRectifica) : Centimos :=
  if d.tieneDerechoALaDeduccionTotal then 0 else d.cuotaNoDeducible

/-- [LIVA 80.Cinco.5.ª] Practicada la rectificación, nace el crédito en favor de la Hacienda Pública. -/
theorem la_rectificacion_hace_nacer_el_credito (d : DestinatarioQueRectifica) (c : Centimos)
    (h : d.rectificaSusDeducciones = true) : creditoEnFavorDeLaHaciendaPublica d c = c := by
  unfold creditoEnFavorDeLaHaciendaPublica
  rw [ite_eq_left h]

/-- [LIVA 80.Cinco.5.ª] Sin rectificación de las deducciones no nace crédito alguno. -/
theorem sin_rectificacion_no_nace_el_credito (d : DestinatarioQueRectifica) (c : Centimos)
    (h : d.rectificaSusDeducciones = false) : creditoEnFavorDeLaHaciendaPublica d c = 0 := by
  unfold creditoEnFavorDeLaHaciendaPublica
  rw [ite_eq_right (by simp [h])]

/-- [LIVA 80.Cinco.5.ª] Con derecho a la deducción total el destinatario no es deudor por cuota no
deducible. -/
theorem con_derecho_a_la_deduccion_total_no_hay_deuda (d : DestinatarioQueRectifica)
    (h : d.tieneDerechoALaDeduccionTotal = true) :
    deudaDelDestinatarioPorLaCuotaNoDeducible d = 0 := by
  unfold deudaDelDestinatarioPorLaCuotaNoDeducible
  rw [ite_eq_left h]

/-- [LIVA 80.Cinco.5.ª] Sin derecho a la deducción total el destinatario es deudor por la cuota no
deducible. -/
theorem sin_derecho_a_la_deduccion_total_el_destinatario_es_deudor (d : DestinatarioQueRectifica)
    (h : d.tieneDerechoALaDeduccionTotal = false) :
    deudaDelDestinatarioPorLaCuotaNoDeducible d = d.cuotaNoDeducible := by
  unfold deudaDelDestinatarioPorLaCuotaNoDeducible
  rw [ite_eq_right (by simp [h])]

/-- [LIVA 80.Cinco.5.ª] Rectificadas las deducciones por 21 euros, el crédito en favor de la Hacienda
Pública es de 21 euros. -/
example : creditoEnFavorDeLaHaciendaPublica { rectificaSusDeducciones := true } (euros 21) =
    euros 21 := by decide

/-- [LIVA 80.Cinco.5.ª] Sin rectificación no hay crédito en favor de la Hacienda Pública. -/
example : creditoEnFavorDeLaHaciendaPublica { rectificaSusDeducciones := false } (euros 21) = 0 := by
  decide

/-- [LIVA 80.Cinco.5.ª] Un destinatario sin derecho a la deducción total de una cuota no deducible de 4
euros resulta deudor por esos 4 euros. -/
example : deudaDelDestinatarioPorLaCuotaNoDeducible
    { tieneDerechoALaDeduccionTotal := false, cuotaNoDeducible := euros 4 } = euros 4 := by decide

/-- [LIVA 80.Cinco.5.ª] El destinatario con derecho a la deducción total no resulta deudor aunque quede
una cuota no deducible. -/
example : deudaDelDestinatarioPorLaCuotaNoDeducible { cuotaNoDeducible := euros 4 } = 0 := by decide

/-- [LIVA 80.Cinco.1.ª.a)] La garantía real solo excluye la parte garantizada: la base reducible es el
resto. -/
def baseReduciblePeseALaGarantia (base importeGarantizado : Centimos) : Centimos :=
  base - importeGarantizado

/-- [LIVA 80.Cinco.1.ª.a)] La parte no garantizada más la garantizada reconstruye la base. -/
theorem la_garantia_real_solo_excluye_la_parte_garantizada (b g : Centimos) (h : g ≤ b) :
    baseReduciblePeseALaGarantia b g + g = b := Nat.sub_add_cancel h

/-- [LIVA 80.Seis] Base provisional: el importe que el sujeto pasivo fije aplicando criterios fundados
mientras no conozca la contraprestación. -/
def baseProvisional (importeConocido : Option Centimos) (importeEstimado : Centimos) : Centimos :=
  importeConocido.getD importeEstimado

/-- [LIVA 80.Seis] Conocido el importe, la fijación provisional cede: no hay estimación que valga. -/
theorem la_base_provisional_cede_ante_el_importe_conocido (estimado real : Centimos) :
    baseProvisional (some real) estimado = real := rfl

/-- [LIVA 80.Seis] Sin importe conocido se aplica la estimación fundada. -/
theorem sin_importe_conocido_rige_la_estimacion (estimado : Centimos) :
    baseProvisional none estimado = estimado := rfl

/-- [LIVA 80.Siete] La modificación de la base está condicionada al cumplimiento de los requisitos
reglamentarios. -/
def modificaLaBase (procede : Bool) (requisitosReglamentarios : Bool) : Bool :=
  procede && requisitosReglamentarios

/-- [LIVA 80.Siete] Sin los requisitos reglamentarios no se modifica la base, aunque la causa concurra.
-/
theorem sin_requisitos_reglamentarios_no_se_modifica_la_base :
    modificaLaBase true false = false := by decide

/-! #### Art. 81. Determinación de la base imponible -/

/-- [LIVA 81.Uno] [LIVA 81.Dos] Métodos de determinación de la base imponible. -/
inductive MetodoDeDeterminacion where
  /-- Estimación directa, régimen general del apartado uno. -/
  | estimacionDirecta
  /-- Estimación indirecta, en los supuestos que la ley establece. -/
  | estimacionIndirecta
  /-- Estimación objetiva, que solo puede establecerse reglamentariamente. -/
  | estimacionObjetiva
  deriving Repr, DecidableEq

/-- [LIVA 81.Uno] Con carácter general la base se determina en régimen de estimación directa. -/
def metodoGeneral : MetodoDeDeterminacion := .estimacionDirecta

/-- [LIVA 81.Uno] [LIVA 81.Dos] Los tres métodos que la ley contempla. -/
def metodosDeDeterminacion : List MetodoDeDeterminacion :=
  [.estimacionDirecta, .estimacionIndirecta, .estimacionObjetiva]

/-- [LIVA 81.Uno] [LIVA 81.Dos] Los tres métodos están en la lista de métodos contemplados. -/
theorem los_tres_metodos_estan_contemplados (m : MetodoDeDeterminacion) :
    metodosDeDeterminacion.contains m = true := by
  cases m <;> decide

/-- [LIVA 81.Dos] Operaciones en las que el régimen de estimación objetiva no puede aplicarse. -/
inductive OperacionExcluidaDeLaEstimacionObjetiva where
  /-- Entregas de bienes inmuebles. -/
  | entregaDeBienesInmuebles
  /-- Operaciones del art. 9, número 1.º, letra c). -/
  | operacionesArt9Uno1c
  /-- Operaciones del art. 9, número 1.º, letra d). -/
  | operacionesArt9Uno1d
  /-- Operaciones del art. 13. -/
  | operacionesArt13
  /-- Operaciones del art. 17. -/
  | operacionesArt17
  /-- Operaciones del art. 84, apartado uno, número 2.º (inversión del sujeto pasivo). -/
  | operacionesArt84Uno2
  /-- Cualquier otra operación. -/
  | otrasOperaciones
  deriving Repr, DecidableEq

/-- [LIVA 81.Dos] ¿Admite la operación el régimen de estimación objetiva? Ninguna de las seis
excluidas lo admite. -/
def admiteEstimacionObjetiva : OperacionExcluidaDeLaEstimacionObjetiva → Bool
  | .otrasOperaciones => true
  | _ => false

/-- [LIVA 81.Dos] Las seis operaciones excluidas no admiten el régimen de estimación objetiva. -/
theorem las_seis_operaciones_excluidas_no_admiten_estimacion_objetiva :
    (!admiteEstimacionObjetiva .entregaDeBienesInmuebles &&
      !admiteEstimacionObjetiva .operacionesArt9Uno1c &&
      !admiteEstimacionObjetiva .operacionesArt9Uno1d &&
      !admiteEstimacionObjetiva .operacionesArt13 &&
      !admiteEstimacionObjetiva .operacionesArt17 &&
      !admiteEstimacionObjetiva .operacionesArt84Uno2) = true := by decide

/-- [LIVA 81.Tres] Sin declaración-liquidación presentada procede la liquidación provisional de oficio
del art. 168. -/
def faltaLaDeclaracionLiquidacion (presentada : Bool) : Bool :=
  !presentada

/-- [LIVA 81.Tres] La falta de declaración-liquidación abre la liquidación provisional de oficio. -/
theorem la_falta_de_declaracion_abre_la_liquidacion_de_oficio :
    faltaLaDeclaracionLiquidacion false = true := by decide

/-! #### Art. 82. Base imponible de las adquisiciones intracomunitarias de bienes -/

/-- [LIVA 82.Uno] [LIVA 82.Dos] Datos de la adquisición intracomunitaria a efectos de su base. -/
structure AdquisicionIntracomunitaria where
  /-- ¿Se le aplica el art. 71, apartado dos? -/
  aplicaElArt71Dos : Bool
  /-- Base determinada con las reglas del capítulo I (arts. 78 a 81). -/
  baseSegunElCapituloI : Centimos
  /-- Base de las adquisiciones no gravadas en el Estado miembro de llegada. -/
  baseNoGravadaEnElEstadoDeLlegada : Centimos
  deriving Repr, DecidableEq

/-- [LIVA 82.Uno] [LIVA 82.Dos] Base de la adquisición intracomunitaria: la del capítulo I y, cuando
se aplica el art. 71, apartado dos, la de las adquisiciones no gravadas en el Estado miembro de
llegada. -/
def baseDeLaAdquisicionIntracomunitaria (a : AdquisicionIntracomunitaria) : Centimos :=
  if a.aplicaElArt71Dos then a.baseNoGravadaEnElEstadoDeLlegada else a.baseSegunElCapituloI

/-- [LIVA 82.Uno] Sin el art. 71, apartado dos, la base es la del capítulo I. -/
theorem la_adquisicion_intracomunitaria_va_al_capitulo_i (a : AdquisicionIntracomunitaria)
    (h : a.aplicaElArt71Dos = false) : baseDeLaAdquisicionIntracomunitaria a = a.baseSegunElCapituloI := by
  unfold baseDeLaAdquisicionIntracomunitaria
  rw [h]
  simp

/-- [LIVA 82.Dos] Con el art. 71, apartado dos, la base es la de las adquisiciones no gravadas en el
Estado miembro de llegada. -/
theorem con_el_art71Dos_rige_la_base_no_gravada_en_la_llegada
    (a : AdquisicionIntracomunitaria) (h : a.aplicaElArt71Dos = true) :
    baseDeLaAdquisicionIntracomunitaria a = a.baseNoGravadaEnElEstadoDeLlegada := by
  unfold baseDeLaAdquisicionIntracomunitaria
  rw [h]
  simp

/-- [LIVA 82.Uno] Una adquisición intracomunitaria de 1.000 euros se somete a la base del capítulo I;
con el art. 71.Dos se somete a la parte no gravada en la llegada, aquí 600 euros. -/
example :
    baseDeLaAdquisicionIntracomunitaria
        { aplicaElArt71Dos := true, baseSegunElCapituloI := 100000,
          baseNoGravadaEnElEstadoDeLlegada := 60000 } = 60000 := by decide

/-- [LIVA 82.Uno] En las adquisiciones del art. 16, número 2.º, la base se determina con las reglas del
art. 79, apartado tres. -/
def baseDeLaAdquisicionArt16Dos (baseDelApartadoTresDelArt79 : Centimos) : Centimos :=
  baseDelApartadoTresDelArt79

/-- [LIVA 82.Uno] La base de la adquisición del art. 16.2.º es la del art. 79.Tres. -/
theorem la_adquisicion_del_art16Dos_va_al_art79Tres (b : Centimos) :
    baseDeLaAdquisicionArt16Dos b = b := rfl

/-! #### Art. 83. Base imponible de las importaciones -/

/-- [LIVA 83.Uno] Concepto que se adiciona al valor de aduana: su importe, salvo que ya esté comprendido
en él. -/
def adicionAlValorDeAduana (comprendidoEnElValorDeAduana : Bool) (importe : Centimos) : Centimos :=
  if comprendidoEnElValorDeAduana then 0 else importe

/-- [LIVA 83.Uno] Datos de la importación a efectos de su base imponible. -/
structure Importacion where
  /-- Valor de aduana de los bienes. -/
  valorDeAduana : Centimos
  /-- Impuestos, derechos, exacciones y demás gravámenes devengados fuera del territorio de aplicación
  o con motivo de la importación, excluido el IVA. -/
  impuestosYGravamenes : Centimos := 0
  /-- ¿Están ya comprendidos en el valor de aduana? -/
  impuestosComprendidosEnElValorDeAduana : Bool := true
  /-- Comisiones y gastos de embalaje, transporte y seguro hasta el primer lugar de destino. -/
  gastosAccesorios : Centimos := 0
  /-- ¿Están ya comprendidos en el valor de aduana? -/
  gastosComprendidosEnElValorDeAduana : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 83.Uno] Base de la importación: valor de aduana más los impuestos y gastos accesorios que no
estén comprendidos en él. -/
def baseDeLaImportacion (i : Importacion) : Centimos :=
  i.valorDeAduana +
    adicionAlValorDeAduana i.impuestosComprendidosEnElValorDeAduana i.impuestosYGravamenes +
    adicionAlValorDeAduana i.gastosComprendidosEnElValorDeAduana i.gastosAccesorios

/-- [LIVA 83.Uno] La base de la importación nunca baja del valor de aduana: los conceptos se adicionan
solo en cuanto no estén comprendidos en él. -/
theorem la_base_de_la_importacion_no_baja_del_valor_de_aduana (i : Importacion) :
    i.valorDeAduana ≤ baseDeLaImportacion i := by
  unfold baseDeLaImportacion
  calc i.valorDeAduana ≤
        i.valorDeAduana + adicionAlValorDeAduana i.impuestosComprendidosEnElValorDeAduana
          i.impuestosYGravamenes := Nat.le_add_right _ _
    _ ≤ i.valorDeAduana + adicionAlValorDeAduana i.impuestosComprendidosEnElValorDeAduana
          i.impuestosYGravamenes + adicionAlValorDeAduana i.gastosComprendidosEnElValorDeAduana
          i.gastosAccesorios := Nat.le_add_right _ _

/-- [LIVA 83.Uno] Con todo comprendido en el valor de aduana, la base es ese valor. -/
theorem con_todo_comprendido_la_base_es_el_valor_de_aduana :
    baseDeLaImportacion
      { valorDeAduana := 100000, impuestosYGravamenes := 20000, gastosAccesorios := 5000 } =
      100000 := by decide

/-- [LIVA 83.Uno] Los impuestos y gastos no comprendidos se adicionan al valor de aduana. -/
theorem los_conceptos_no_comprendidos_se_adicionan :
    baseDeLaImportacion
        { valorDeAduana := 100000, impuestosYGravamenes := 20000,
          impuestosComprendidosEnElValorDeAduana := false, gastosAccesorios := 5000,
          gastosComprendidosEnElValorDeAduana := false } = 125000 := by decide

/-- [LIVA 83.Uno] Primer lugar de destino de los bienes en el interior de la Comunidad. -/
inductive PrimerLugarDeDestino where
  /-- El que figura en la carta de porte o en otro documento que ampare la entrada. -/
  | elDeLaCartaDePorte
  /-- En su defecto, el de la primera desagregación de los bienes en el interior de la Comunidad. -/
  | elDeLaPrimeraDesagregacion
  deriving Repr, DecidableEq

/-- [LIVA 83.Uno] Determinación del primer lugar de destino. -/
def primerLugarDeDestino (constaEnLaCartaDePorte : Bool) : PrimerLugarDeDestino :=
  if constaEnLaCartaDePorte then .elDeLaCartaDePorte else .elDeLaPrimeraDesagregacion

/-- [LIVA 83.Uno] Sin indicación documental, el primer lugar de destino es el de la primera
desagregación. -/
theorem sin_documento_rige_la_primera_desagregacion :
    primerLugarDeDestino false = .elDeLaPrimeraDesagregacion := rfl

/-- [LIVA 83.Dos.1.ª] Base de la reimportación de bienes exportados temporalmente para reparación,
transformación, adaptación o trabajos por encargo: la contraprestación de los trabajos más los conceptos
de las letras a) y b) del apartado uno no incluidos. -/
def baseDeLaReimportacion (contraprestacionDeLosTrabajos conceptosNoIncluidos : Centimos) : Centimos :=
  contraprestacionDeLosTrabajos + conceptosNoIncluidos

/-- [LIVA 83.Dos.1.ª] La base de la reimportación no baja de la contraprestación de los trabajos. -/
theorem la_reimportacion_no_baja_de_la_contraprestacion_de_los_trabajos (c x : Centimos) :
    c ≤ baseDeLaReimportacion c x := Nat.le_add_right c x

/-- [LIVA 83.Dos.2.ª] Base de las importaciones del art. 19: la contraprestación de todas las
operaciones anteriores relativas a los medios de transporte que se beneficiaron de la exención. -/
def baseDeLaImportacionArt19 (contraprestacionesAnterioresExentas : Centimos) : Centimos :=
  contraprestacionesAnterioresExentas

/-- [LIVA 83.Dos.3.ª] Base de las importaciones de los apartados dos y tres del art. 18: a la
contraprestación se le adicionan los servicios exentos, por el valor del apartado uno o, en su caso, por
la contraprestación de la última entrega durante la vigencia del régimen. -/
def baseDeLaImportacionArt18 (contraprestacion valorDelApartadoUno
    contraprestacionDeLaUltimaEntrega : Centimos) : Centimos :=
  contraprestacion + maxCentimos valorDelApartadoUno contraprestacionDeLaUltimaEntrega

/-- [LIVA 83.Dos.3.ª] La base del art. 18 no baja de la contraprestación correspondiente. -/
theorem la_importacion_del_art18_no_baja_de_la_contraprestacion (c v u : Centimos) :
    c ≤ baseDeLaImportacionArt18 c v u := Nat.le_add_right c _

/-- [LIVA 83.Dos.3.ª] Con una última entrega superior al valor del apartado uno, manda aquella. -/
example : baseDeLaImportacionArt18 100000 20000 30000 = 130000 := by decide

/-- [LIVA 83.Dos.4.ª] Procedencia de los bienes que abandonan el régimen de depósito distinto del
aduanero. -/
inductive ProcedenciaDelDeposito where
  /-- Bienes procedentes de otro Estado miembro (base del art. 82). -/
  | otroEstadoMiembro
  /-- Bienes procedentes de terceros países (base del apartado uno del art. 83). -/
  | tercerosPaises
  /-- Bienes procedentes del interior del país (última entrega exenta). -/
  | interiorDelPais
  deriving Repr, DecidableEq

/-- [LIVA 83.Dos.4.ª] Datos del abandono del régimen de depósito distinto del aduanero. -/
structure AbandonoDeDeposito where
  /-- Procedencia de los bienes. -/
  procedencia : ProcedenciaDelDeposito
  /-- Base del art. 82, para los bienes de otro Estado miembro. -/
  baseDelArt82 : Centimos := 0
  /-- Base del apartado uno del art. 83, para los bienes de terceros países. -/
  baseDelApartadoUnoDelArt83 : Centimos := 0
  /-- Base de la última entrega exenta, para los bienes del interior del país. -/
  baseDeLaUltimaEntregaExenta : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 83.Dos.4.ª] Base de los bienes que abandonan el depósito distinto del aduanero según su
procedencia. -/
def baseDelAbandonoDeDeposito (a : AbandonoDeDeposito) : Centimos :=
  match a.procedencia with
  | .otroEstadoMiembro => a.baseDelArt82
  | .tercerosPaises => a.baseDelApartadoUnoDelArt83
  | .interiorDelPais => a.baseDeLaUltimaEntregaExenta

/-- [LIVA 83.Dos.4.ª.a)] Los bienes de otro Estado miembro se valoran con las normas del art. 82. -/
theorem el_abandono_desde_otro_estado_miembro_va_al_art82 : baseDelAbandonoDeDeposito
    { procedencia := .otroEstadoMiembro, baseDelArt82 := 50000 } = 50000 := rfl

/-- [LIVA 83.Dos.4.ª.a)] Los bienes de terceros países se valoran con el apartado uno del art. 83. -/
theorem el_abandono_desde_terceros_paises_va_al_art83 :
    baseDelAbandonoDeDeposito { procedencia := .tercerosPaises, baseDelApartadoUnoDelArt83 := 70000 } =
      70000 := rfl

/-- [LIVA 83.Dos.4.ª.b)] Los bienes del interior del país se valoran por la última entrega exenta de
ellos. -/
theorem el_abandono_desde_el_interior_del_pais_va_a_la_ultima_entrega_exenta :
    baseDelAbandonoDeDeposito { procedencia := .interiorDelPais, baseDeLaUltimaEntregaExenta := 30000 } =
      30000 := rfl

/-! ## Título VI. Sujetos pasivos

### Capítulo I. Entregas de bienes y prestaciones de servicios

#### Art. 84. Sujetos pasivos -/

/-- [LIVA 84.Uno] Quién es sujeto pasivo de la entrega de bienes o prestación de servicios. -/
inductive QuienEsSujetoPasivo where
  /-- El empresario o profesional que realiza la operación ([LIVA 84.Uno.1.º], regla general). -/
  | quienRealizaLaOperacion
  /-- El empresario o profesional destinatario, por inversión del sujeto pasivo
  ([LIVA 84.Uno.2.º]). -/
  | destinatarioEmpresario
  /-- La persona jurídica que no actúa como empresario o profesional ([LIVA 84.Uno.3.º]). -/
  | personaJuridicaNoEmpresaria
  /-- El destinatario de gas, electricidad, calor o frío ([LIVA 84.Uno.4.º]). -/
  | destinatarioDeEnergia
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno] Sujeto pasivo: el destinatario cuando hay inversión del sujeto pasivo, la persona
jurídica no empresaria o el destinatario de energía en sus supuestos y, en otro caso, quien realiza la
operación. -/
def sujetoPasivoDeLaOperacion (hayInversion hayPersonaJuridicaNoEmpresaria hayEntregaDeEnergia : Bool) :
    QuienEsSujetoPasivo :=
  if hayInversion then .destinatarioEmpresario
  else if hayPersonaJuridicaNoEmpresaria then .personaJuridicaNoEmpresaria
  else if hayEntregaDeEnergia then .destinatarioDeEnergia
  else .quienRealizaLaOperacion

/-- [LIVA 84.Uno.1.º] Sin inversión ni supuesto especial, es sujeto pasivo quien realiza la operación. -/
theorem sin_inversion_ni_supuesto_especial_paga_quien_realiza :
    sujetoPasivoDeLaOperacion false false false = .quienRealizaLaOperacion := rfl

/-- [LIVA 84.Uno.2.º] Con inversión del sujeto pasivo, la condición pasa al destinatario. -/
theorem con_inversion_la_condicion_pasa_al_destinatario :
    sujetoPasivoDeLaOperacion true false false = .destinatarioEmpresario := rfl

/-- [LIVA 84.Uno.2.º] La inversión prevalece sobre los demás supuestos del apartado uno. -/
theorem la_inversion_prevalece_sobre_los_demas_supuestos :
    sujetoPasivoDeLaOperacion true true true = .destinatarioEmpresario := rfl

/-- [LIVA 84.Uno.2.º] Supuestos en que son sujetos pasivos los empresarios o profesionales
destinatarios de las operaciones. -/
inductive SupuestoDeInversion where
  /-- Letra a): operaciones efectuadas por personas o entidades no establecidas en el territorio de
  aplicación del impuesto, con las excepciones a') a e'). -/
  | noEstablecido
  /-- Letra b): entregas de oro sin elaborar o de productos semielaborados de oro de ley igual o
  superior a 325 milésimas. -/
  | oro
  /-- Letra c): desechos, desperdicios, residuos y materiales de recuperación, las operaciones de
  selección, corte, fragmentación y prensado y los productos semielaborados de metales no férricos. -/
  | desechos
  /-- Letra d): servicios sobre derechos de emisión, reducciones certificadas de emisiones y unidades de
  reducción de emisiones de gases de efecto invernadero. -/
  | derechosDeEmision
  /-- Letra e), primer guion: entregas de bienes inmuebles como consecuencia de un proceso concursal. -/
  | inmuebleConcursal
  /-- Letra e), segundo guion: entregas exentas de los apartados 20.º y 22.º del art. 20.Uno en las que
  el sujeto pasivo renuncia a la exención. -/
  | inmuebleConRenunciaALaExencion
  /-- Letra e), tercer guion: entregas en ejecución de la garantía constituida sobre el inmueble,
  incluida la transmisión a cambio de la extinción de la deuda garantizada. -/
  | inmuebleEnEjecucionDeGarantia
  /-- Letra f): ejecuciones de obra, con o sin aportación de materiales, y cesiones de personal
  consecuencia de contratos entre promotor y contratista para urbanizar terrenos o construir o
  rehabilitar edificaciones. -/
  | obraDeUrbanizacionOConstruccion
  /-- Letra g), primer guion: entregas de plata, platino y paladio en bruto, en polvo o semielaborados,
  fuera del régimen especial de bienes usados. -/
  | plataPlatinoOPaladio
  /-- Letra g), segundo guion: entregas de teléfonos móviles. -/
  | telefonosMoviles
  /-- Letra g), tercer guion: entregas de consolas de videojuegos, ordenadores portátiles y tabletas
  digitales. -/
  | consolasPortatilesOTabletas
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.2.º] Los once supuestos del número 2.º. -/
def supuestosDeInversion : List SupuestoDeInversion :=
  [.noEstablecido, .oro, .desechos, .derechosDeEmision, .inmuebleConcursal,
   .inmuebleConRenunciaALaExencion, .inmuebleEnEjecucionDeGarantia, .obraDeUrbanizacionOConstruccion,
   .plataPlatinoOPaladio, .telefonosMoviles, .consolasPortatilesOTabletas]

/-- [LIVA 84.Uno.2.º] La lista recoge los once supuestos del precepto. -/
theorem hay_once_supuestos_de_inversion : supuestosDeInversion.length = 11 := by decide

/-- [LIVA 84.Uno.2.º.a)] Operación realizada por quien no está establecido en el territorio de
aplicación del impuesto. -/
structure OperacionNoEstablecida where
  /-- La realiza una persona o entidad no establecida en el territorio de aplicación. -/
  realizadaPorNoEstablecido : Bool := true
  /-- El destinatario es empresario o profesional. -/
  destinatarioEmpresario : Bool := true
  /-- El destinatario tampoco está establecido en el territorio de aplicación. -/
  destinatarioTambienNoEstablecido : Bool := false
  /-- El servicio está comprendido en el art. 69.Uno.1.º (excepción de la letra a'). -/
  servicioDelArt69Uno1 : Bool := false
  /-- La entrega es de las del art. 68, apartados tres y cinco (letra b'). -/
  entregaDelArt68TresOCinco : Bool := false
  /-- La entrega está exenta por los arts. 20 bis, 21, números 1.º, 2.º y 7.º, o 25, o es de las
  referidas en ese último artículo sujetas y no exentas (letra c'). -/
  entregaExentaArt20bis21O25 : Bool := false
  /-- Es un arrendamiento de bien inmueble sujeto y no exento (letra d'). -/
  arrendamientoDeInmuebleSujetoYNoExento : Bool := false
  /-- Es una prestación de intermediación en el arrendamiento de bienes inmuebles (letra e'). -/
  intermediacionEnArrendamiento : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.2.º.a)] ¿Hay inversión del sujeto pasivo por no establecimiento del empresario que
realiza la operación? Se excluyen los casos de las letras a') a e'). -/
def hayInversionPorNoEstablecimiento (o : OperacionNoEstablecida) : Bool :=
  o.realizadaPorNoEstablecido && o.destinatarioEmpresario &&
    !(o.destinatarioTambienNoEstablecido && !o.servicioDelArt69Uno1) &&
    !o.entregaDelArt68TresOCinco && !o.entregaExentaArt20bis21O25 &&
    !o.arrendamientoDeInmuebleSujetoYNoExento && !o.intermediacionEnArrendamiento

/-- [LIVA 84.Uno.2.º.a)] Un servicio de un no establecido a un empresario español con inversión: el
sujeto pasivo es el destinatario. -/
theorem un_servicio_de_un_no_establecido_a_un_empresario_espanol_invierte_al_destinatario :
    hayInversionPorNoEstablecimiento {} = true := by decide

/-- [LIVA 84.Uno.2.º.a')] Si el destinatario tampoco está establecido, no hay inversión, salvo que el
servicio esté en el art. 69.Uno.1.º. -/
theorem si_el_destinatario_tampoco_esta_establecido_no_hay_inversion :
    hayInversionPorNoEstablecimiento { destinatarioTambienNoEstablecido := true } = false := by decide

/-- [LIVA 84.Uno.2.º.a')] La excepción a') cede ante los servicios del art. 69.Uno.1.º, que sí
invierten al destinatario. -/
theorem los_servicios_del_art69Uno1_invierten_aunque_el_destinatario_no_este_establecido :
    hayInversionPorNoEstablecimiento
      { destinatarioTambienNoEstablecido := true, servicioDelArt69Uno1 := true } = true := by decide

/-- [LIVA 84.Uno.2.º.a).c')] Las entregas exentas del art. 20 bis, 21.1.º, 2.º, 7.º o 25 no invierten
al destinatario. -/
theorem las_entregas_exentas_del_art21_no_invierten :
    hayInversionPorNoEstablecimiento { entregaExentaArt20bis21O25 := true } = false := by decide

/-- [LIVA 84.Uno.2.º.a).d')] Tampoco los arrendamientos de inmuebles sujetos y no exentos. -/
theorem los_arrendamientos_de_inmuebles_sujetos_y_no_exentos_no_invierten :
    hayInversionPorNoEstablecimiento { arrendamientoDeInmuebleSujetoYNoExento := true } = false := by
  decide

/-- [LIVA 84.Uno.2.º.b)] Ley mínima del oro sin elaborar o de los productos semielaborados de oro que
invierte el sujeto pasivo: 325 milésimas. -/
def leyMinimaDelOroQueInvierte : Nat := 325

/-- [LIVA 84.Uno.2.º.b)] ¿Invierte el sujeto pasivo la entrega de oro sin elaborar o de productos
semielaborados de oro? Solo si su ley es igual o superior a 325 milésimas. -/
def hayInversionPorOro (leyEnMilesimas : Nat) : Bool :=
  leyMinimaDelOroQueInvierte ≤ leyEnMilesimas

/-- [LIVA 84.Uno.2.º.b)] El oro de ley 325 milésimas invierte el sujeto pasivo. -/
theorem el_oro_de_325_milesimas_invierte : hayInversionPorOro 325 = true := by decide

/-- [LIVA 84.Uno.2.º.b)] El oro de ley 324 milésimas no llega al umbral del precepto. -/
theorem el_oro_de_324_milesimas_no_invierte : hayInversionPorOro 324 = false := by decide

/-- [LIVA 84.Uno.2.º.c)] ¿Invierte el sujeto pasivo la entrega de desechos, desperdicios, residuos y
demás materiales de recuperación, o las operaciones de selección, corte, fragmentación y prensado sobre
ellos? -/
def hayInversionPorDesechos (metalico plastico papelCartonOVidrio traposOCordeles
    semielaboradoDeMetalNoFerricoSalvoNiquel : Bool) : Bool :=
  metalico || plastico || papelCartonOVidrio || traposOCordeles || semielaboradoDeMetalNoFerricoSalvoNiquel

/-- [LIVA 84.Uno.2.º.c)] La entrega de chatarra férrica invierte el sujeto pasivo. -/
theorem la_chatarra_ferrica_invierte : hayInversionPorDesechos true false false false false = true := by
  decide

/-- [LIVA 84.Uno.2.º.c)] La entrega de un producto semielaborado de níquel queda fuera del supuesto. -/
theorem el_semielaborado_de_niquel_no_invierte :
    hayInversionPorDesechos false false false false false = false := by decide

/-- [LIVA 84.Uno.2.º.e)] Entregas de bienes inmuebles que invierten el sujeto pasivo. -/
inductive SupuestoInmobiliarioDeInversion where
  /-- Primera entrega: la efectuada como consecuencia de un proceso concursal. -/
  | procesoConcursal
  /-- Segunda entrega: la exenta de los apartados 20.º y 22.º del art. 20.Uno en la que se renuncia a la
  exención. -/
  | renunciaALaExencion
  /-- Tercera entrega: la efectuada en ejecución de la garantía constituida sobre el inmueble. -/
  | ejecucionDeGarantia
  /-- Entrega de un inmueble no comprendida en la letra e). -/
  | otraEntrega
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.2.º.e)] ¿Invierte el sujeto pasivo la entrega del inmueble? -/
def hayInversionPorInmueble : SupuestoInmobiliarioDeInversion → Bool
  | .otraEntrega => false
  | _ => true

/-- [LIVA 84.Uno.2.º.e)] Las tres entregas de la letra e) invierten el sujeto pasivo. -/
theorem las_tres_entregas_de_inmuebles_invierten :
    [SupuestoInmobiliarioDeInversion.procesoConcursal,
      SupuestoInmobiliarioDeInversion.renunciaALaExencion,
      SupuestoInmobiliarioDeInversion.ejecucionDeGarantia].all hayInversionPorInmueble = true := by
  decide

/-- [LIVA 84.Uno.2.º.e)] Una entrega de inmueble ajena a la letra e) no invierte el sujeto pasivo. -/
theorem la_entrega_de_inmueble_ajena_no_invierte :
    hayInversionPorInmueble .otraEntrega = false := rfl

/-- [LIVA 84.Uno.2.º.f)] Ejecución de obra, con o sin aportación de materiales, o cesión de personal
para su realización, consecuencia de un contrato directamente formalizado entre el promotor y el
contratista que tenga por objeto la urbanización de terrenos o la construcción o rehabilitación de
edificaciones. -/
structure OperacionDeEjecucionDeObra where
  /-- El contrato está directamente formalizado entre el promotor y el contratista; también cuando el
  destinatario de la operación es a su vez el contratista principal u otro subcontratista en las
  mismas condiciones. -/
  contratoDirectoEntrePromotorYContratista : Bool := true
  /-- El contrato tiene por objeto la urbanización de terrenos o la construcción o rehabilitación de
  edificaciones. -/
  objetoDeUrbanizacionConstruccionORehabilitacion : Bool := false
  /-- La operación es una cesión de personal para la realización de esas obras. -/
  cesionDePersonalParaSuRealizacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.2.º.f)] ¿Invierte el sujeto pasivo la ejecución de obra o la cesión de personal? Exige
las dos condiciones del precepto: contrato directamente formalizado entre promotor y contratista y que
su objeto sea la urbanización de terrenos o la construcción o rehabilitación de edificaciones —o, en
su caso, una cesión de personal para realizarlas—. -/
def hayInversionPorEjecucionDeObra (o : OperacionDeEjecucionDeObra) : Bool :=
  o.contratoDirectoEntrePromotorYContratista &&
    (o.objetoDeUrbanizacionConstruccionORehabilitacion || o.cesionDePersonalParaSuRealizacion)

/-- [LIVA 84.Uno.2.º.f)] La ejecución de obra de urbanización contratada directamente por el promotor
invierte el sujeto pasivo del contratista. -/
theorem la_obra_contratada_por_el_promotor_invierte :
    hayInversionPorEjecucionDeObra { objetoDeUrbanizacionConstruccionORehabilitacion := true } =
      true := by
  decide

/-- [LIVA 84.Uno.2.º.f)] La cesión de personal para esas obras invierte el sujeto pasivo igual que la
ejecución de obra. -/
example : hayInversionPorEjecucionDeObra { cesionDePersonalParaSuRealizacion := true } = true := by
  decide

/-- [LIVA 84.Uno.2.º.f)] Un contrato que no se formaliza directamente entre promotor y contratista queda
fuera del supuesto. -/
theorem la_obra_sin_contrato_directo_no_invierte :
    hayInversionPorEjecucionDeObra
        { contratoDirectoEntrePromotorYContratista := false,
          cesionDePersonalParaSuRealizacion := true } = false := by
  decide

/-- [LIVA 84.Uno.2.º.f)] El contrato directamente formalizado cuyo objeto es ajeno a la urbanización,
construcción o rehabilitación —el montaje de maquinaria— no invierte el sujeto pasivo. -/
example : hayInversionPorEjecucionDeObra
    { contratoDirectoEntrePromotorYContratista := true,
      objetoDeUrbanizacionConstruccionORehabilitacion := false,
      cesionDePersonalParaSuRealizacion := false } = false := by
  decide

/-- [LIVA 84.Uno.2.º.g)] ¿Invierte el sujeto pasivo la entrega de plata, platino y paladio en bruto, en
polvo o semielaborados —y la de los que resulten de actividades de transformación por el adquirente—?
Solo si los productos no están incluidos en el ámbito del régimen especial aplicable a los bienes
usados, objetos de arte, antigüedades y objetos de colección. -/
def hayInversionPorMetalesPreciosos (plataPlatinoOPaladio : Bool)
    (fueraDelRegimenDeBienesUsados : Bool) : Bool :=
  plataPlatinoOPaladio && fueraDelRegimenDeBienesUsados

/-- [LIVA 84.Uno.2.º.g)] La entrega de plata en bruto fuera del régimen especial de bienes usados
invierte el sujeto pasivo. -/
example : hayInversionPorMetalesPreciosos true true = true := by decide

/-- [LIVA 84.Uno.2.º.g)] La entrega de platino en polvo incluida en el régimen especial de bienes usados
queda fuera del supuesto: el guion excluye esos productos. -/
example : hayInversionPorMetalesPreciosos true false = false := by decide

/-- [LIVA 84.Uno.2.º.g)] Sea cual sea el metal precioso, la sujeción al régimen especial de bienes
usados excluye la inversión del sujeto pasivo. -/
theorem el_metal_precioso_del_rebu_no_invierte (plataPlatinoOPaladio : Bool) :
    hayInversionPorMetalesPreciosos plataPlatinoOPaladio false = false := by
  cases plataPlatinoOPaladio <;> rfl

/-- [LIVA 84.Uno.2.º.g)] Importe de la entrega de teléfonos móviles, consolas, portátiles o tabletas a
partir del cual hay inversión aunque el destinatario no sea revendedor: 10.000 euros, IVA excluido. -/
def umbralDeReventaDeBienes : Centimos := euros 10000

/-- [LIVA 84.Uno.2.º.g)] ¿Hay inversión en las entregas de teléfonos móviles, consolas de videojuegos,
ordenadores portátiles y tabletas digitales? Siempre para el revendedor; para los demás, cuando el
importe total documentado en la misma factura excede de 10.000 euros, IVA excluido. -/
def hayInversionPorReventa (destinatarioRevendedor : Bool) (importeTotalSinIVA : Centimos) : Bool :=
  destinatarioRevendedor || umbralDeReventaDeBienes < importeTotalSinIVA

/-- [LIVA 84.Uno.2.º.g).a')] Al revendedor se le invierte el sujeto pasivo cualquiera que sea el importe
de la entrega. -/
theorem al_revendedor_se_le_invierte_el_sujeto_pasivo_por_cualquier_importe :
    hayInversionPorReventa true 100 = true := by decide

/-- [LIVA 84.Uno.2.º.g).b')] Una factura de 10.000 euros exactos no invierte: el precepto exige que el
importe «exceda» de 10.000 euros. -/
theorem una_factura_de_diez_mil_euros_exactos_no_invierte :
    hayInversionPorReventa false (euros 10000) = false := by decide

/-- [LIVA 84.Uno.2.º.g).b')] Un céntimo más de 10.000 euros ya invierte el sujeto pasivo. -/
theorem un_centimo_mas_de_diez_mil_euros_invierte :
    hayInversionPorReventa false (euros 10000 + 1) = true := by decide

/-- [LIVA 84.Uno.2.º.g)] Importe total de la operación documentada en varias facturas: el precepto manda
atender al conjunto cuando el desglose es artificial. -/
def importeTotalDeLaOperacion (facturas : List Centimos) : Centimos :=
  facturas.sum

/-- [LIVA 84.Uno.2.º.g)] Dos facturas de 6.000 euros que documentan una única operación superan el umbral
y la entrega invierte el sujeto pasivo. -/
theorem el_desglose_artificial_no_evita_la_inversion :
    hayInversionPorReventa false (importeTotalDeLaOperacion [600000, 600000]) = true := by decide

/-- [LIVA 84.Dos] ¿Está establecido en el territorio de aplicación del impuesto? Por la sede de su
actividad económica, por su domicilio fiscal o por un establecimiento permanente que intervenga en la
operación. -/
def estaEstablecidoEnElTerritorio (sedeDeLaActividadEconomica domicilioFiscal
    establecimientoPermanenteQueInterviene : Bool) : Bool :=
  sedeDeLaActividadEconomica || domicilioFiscal || establecimientoPermanenteQueInterviene

/-- [LIVA 84.Dos] Un establecimiento permanente que no interviene en la operación no hace establecido al
sujeto pasivo. -/
theorem el_establecimiento_que_no_interviene_no_hace_establecido :
    estaEstablecidoEnElTerritorio false false false = false := by decide

/-- [LIVA 84.Dos] El domicilio fiscal basta para tener por establecido al sujeto pasivo. -/
theorem el_domicilio_fiscal_basta_para_estar_establecido :
    estaEstablecidoEnElTerritorio false true false = true := by decide

/-- [LIVA 84.Tres] ¿Tienen la consideración de sujetos pasivos las entidades sin personalidad jurídica?
Solo si constituyen una unidad económica o un patrimonio separado susceptible de imposición y realizan
operaciones sujetas. -/
def esSujetoPasivoSinPersonalidad (herenciaYacente comunidadDeBienes otraEntidad unidadEconomica
    patrimonioSeparado realizaOperacionesSujetas : Bool) : Bool :=
  (herenciaYacente || comunidadDeBienes || otraEntidad) && (unidadEconomica || patrimonioSeparado) &&
    realizaOperacionesSujetas

/-- [LIVA 84.Tres] Una comunidad de bienes que realiza operaciones sujetas y constituye una unidad
económica es sujeto pasivo. -/
theorem la_comunidad_de_bienes_con_unidad_economica_es_sujeto_pasivo :
    esSujetoPasivoSinPersonalidad false true false true false true = true := by decide

/-- [LIVA 84.Tres] Sin unidad económica ni patrimonio separado no hay sujeto pasivo, aunque haya
entidad y operaciones. -/
theorem sin_unidad_economica_ni_patrimonio_separado_no_hay_sujeto_pasivo :
    esSujetoPasivoSinPersonalidad false true false false false true = false := by decide

/-- [LIVA 84.Uno.3.º] Persona jurídica que no actúa como empresario o profesional y es destinataria de
las operaciones de los números a) y b). -/
structure PersonaJuridicaDestinataria where
  /-- La operación la realiza un empresario o profesional no establecido. -/
  realizadaPorNoEstablecido : Bool := true
  /-- Entrega subsiguiente a la adquisición intracomunitaria del art. 26, apartado tres. -/
  entregaSubsiguienteArt26Tres : Bool := false
  /-- Ha comunicado el número de identificación a efectos del IVA asignado por la Administración
  española. -/
  nifComunicado : Bool := false
  /-- Prestación de servicios de los arts. 69 y 70. -/
  prestacionArt69O70 : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.3.º] ¿Es sujeto pasivo la persona jurídica que no actúa como empresario o profesional?
En las entregas subsiguientes del art. 26.Tres, si ha comunicado el NIF-IVA; en los servicios de los
arts. 69 y 70, sin más. -/
def esSujetoPasivoLaPersonaJuridica (p : PersonaJuridicaDestinataria) : Bool :=
  p.realizadaPorNoEstablecido &&
    ((p.entregaSubsiguienteArt26Tres && p.nifComunicado) || p.prestacionArt69O70)

/-- [LIVA 84.Uno.3.º.a)] Sin comunicación del NIF-IVA español no hay sujeto pasivo en la entrega
subsiguiente del art. 26.Tres. -/
theorem sin_nif_espanol_no_hay_sujeto_pasivo_en_la_entrega_subsiguiente :
    esSujetoPasivoLaPersonaJuridica { entregaSubsiguienteArt26Tres := true } = false := by decide

/-- [LIVA 84.Uno.3.º.a)] Con el NIF-IVA comunicado, la persona jurídica no empresaria es sujeto pasivo
de la entrega subsiguiente. -/
theorem con_nif_espanol_la_persona_juridica_es_sujeto_pasivo :
    esSujetoPasivoLaPersonaJuridica
      { entregaSubsiguienteArt26Tres := true, nifComunicado := true } = true := by decide

/-- [LIVA 84.Uno.3.º.b)] Las prestaciones de los arts. 69 y 70 convierten en sujeto pasivo a la persona
jurídica no empresaria sin exigir comunicación del NIF. -/
theorem las_prestaciones_de_los_arts69Y70_no_exigen_nif :
    esSujetoPasivoLaPersonaJuridica { prestacionArt69O70 := true } = true := by decide

/-- [LIVA 84.Uno.4.º] Destinatario de las entregas de gas, electricidad, calor o frío del art. 68.Seis
realizadas por un no establecido al que se ha comunicado el NIF-IVA español. -/
structure DestinatarioDeEnergia where
  /-- La entrega se entiende realizada en el territorio de aplicación conforme al art. 68.Seis. -/
  entregaDelArt68Seis : Bool := true
  /-- La efectúa un empresario o profesional no establecido. -/
  realizadaPorNoEstablecido : Bool := true
  /-- Se le ha comunicado el NIF-IVA asignado por la Administración española. -/
  nifComunicado : Bool := true
  /-- El destinatario es empresario, profesional o persona jurídica que no actúa como empresario. -/
  destinatarioEmpresarioOPersonaJuridica : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 84.Uno.4.º] ¿Es sujeto pasivo el destinatario de gas, electricidad, calor o frío? -/
def esSujetoPasivoElDestinatarioDeEnergia (d : DestinatarioDeEnergia) : Bool :=
  d.entregaDelArt68Seis && d.realizadaPorNoEstablecido && d.nifComunicado &&
    d.destinatarioEmpresarioOPersonaJuridica

/-- [LIVA 84.Uno.4.º] Sin comunicación del NIF-IVA español, el destinatario de energía no es sujeto
pasivo. -/
theorem sin_nif_el_destinatario_de_energia_no_es_sujeto_pasivo :
    esSujetoPasivoElDestinatarioDeEnergia { nifComunicado := false } = false := by decide

/-- [LIVA 84.Uno.4.º] Con todos los requisitos, el destinatario de energía es sujeto pasivo. -/
theorem el_destinatario_de_energia_con_todos_los_requisitos_es_sujeto_pasivo :
    esSujetoPasivoElDestinatarioDeEnergia {} = true := by decide

/-- [LIVA 84.Uno.4.º] Si la entrega la realiza un establecido, no hay inversión por energía. -/
theorem si_la_entrega_de_energia_la_realiza_un_establecido_no_hay_inversion :
    esSujetoPasivoElDestinatarioDeEnergia { realizadaPorNoEstablecido := false } = false := by decide

/-! ### Capítulo II. Adquisiciones intracomunitarias de bienes

#### Art. 85. Sujetos pasivos -/

/-- [LIVA 85] ¿Es sujeto pasivo de la adquisición intracomunitaria quien la realiza o el proveedor? -/
inductive SujetoPasivoDeLaAdquisicion where
  /-- El adquirente, conforme al art. 71. -/
  | adquirente
  /-- El proveedor establecido en otro Estado miembro. -/
  | proveedor
  deriving Repr, DecidableEq

/-- [LIVA 85] En las adquisiciones intracomunitarias el sujeto pasivo es quien las realiza, de
conformidad con el art. 71. -/
def sujetoPasivoDeLaAdquisicionIntracomunitaria : SujetoPasivoDeLaAdquisicion :=
  .adquirente

/-- [LIVA 85] El proveedor no es sujeto pasivo de la adquisición intracomunitaria: lo es el
adquirente. -/
theorem el_proveedor_no_es_sujeto_pasivo_de_la_adquisicion :
    sujetoPasivoDeLaAdquisicionIntracomunitaria ≠ .proveedor := by decide

/-! ### Capítulo III. Importaciones

#### Art. 86. Sujetos pasivos -/

/-- [LIVA 86.Dos] Clases de importador. -/
inductive ClaseDeImportador where
  /-- Número 1.º: los destinatarios de los bienes importados, sean adquirentes, cesionarios o
  propietarios, o los consignatarios que actúen en nombre propio. -/
  | destinatarioConsignatarioOPropietario
  /-- Número 2.º: los viajeros, por los bienes que conducen al entrar en el territorio de aplicación. -/
  | viajero
  /-- Número 3.º: los propietarios de los bienes en los casos no contemplados en los números
  anteriores. -/
  | propietarioDeLosBienes
  /-- Número 4.º: los adquirentes, propietarios, arrendatarios o fletadores de los bienes del
  art. 19. -/
  | adquirentePropietarioArrendatarioOFletadorArt19
  deriving Repr, DecidableEq

/-- [LIVA 86.Dos] ¿Se considera importador? Solo si se cumplen los requisitos de la legislación
aduanera. -/
def seConsideraImportador (cumpleLaLegislacionAduanera : Bool) (_clase : ClaseDeImportador) : Bool :=
  cumpleLaLegislacionAduanera

/-- [LIVA 86.Dos] Sin los requisitos de la legislación aduanera no hay importador, sea cual sea su
clase. -/
theorem sin_requisitos_aduaneros_no_hay_importador (c : ClaseDeImportador) :
    seConsideraImportador false c = false := rfl

/-- [LIVA 86.Dos] Cumplidos los requisitos aduaneros, las cuatro clases del precepto son importador. -/
theorem las_cuatro_clases_son_importador (c : ClaseDeImportador) :
    seConsideraImportador true c = true := rfl

/-- [LIVA 86.Uno] [LIVA 86.Tres] Quién queda obligado por la importación: el importador o, si actúa
mediante representante fiscal en las importaciones del art. 27, número 12.º, este último. -/
inductive ObligadoPorLaImportacion where
  /-- El importador ([LIVA 86.Uno]). -/
  | importador
  /-- El representante fiscal ([LIVA 86.Tres]). -/
  | representanteFiscal
  deriving Repr, DecidableEq

/-- [LIVA 86.Uno] [LIVA 86.Tres] Obligado por la importación cuando el importador actúa mediante
representante fiscal en las importaciones del art. 27, número 12.º. -/
def obligadoPorLaImportacion (actuaMedianteRepresentanteFiscal importacionArt27Doce : Bool) :
    ObligadoPorLaImportacion :=
  if actuaMedianteRepresentanteFiscal && importacionArt27Doce then .representanteFiscal else .importador

/-- [LIVA 86.Uno] Sin representante fiscal, el obligado es el importador. -/
theorem sin_representante_fiscal_el_obligado_es_el_importador :
    obligadoPorLaImportacion false false = .importador := rfl

/-- [LIVA 86.Tres] Con representante fiscal en las importaciones del art. 27.12.º, este queda obligado
al cumplimiento de las obligaciones materiales y formales. -/
theorem con_representante_fiscal_el_obligado_es_el_representante :
    obligadoPorLaImportacion true true = .representanteFiscal := rfl

/-- [LIVA 86.Tres] El representante fiscal solo queda obligado en las importaciones del art. 27, número
12.º. -/
theorem el_representante_solo_responde_en_las_importaciones_del_art27Doce :
    obligadoPorLaImportacion true false = .importador := rfl

/-! ### Capítulo IV. Responsables del impuesto

#### Art. 87. Responsables del impuesto -/

/-- [LIVA 87.Uno] Conducta del destinatario respecto de la repercusión del impuesto. -/
inductive ConductaDelDestinatario where
  /-- Acción culposa que elude la correcta repercusión. -/
  | accionCulposa
  /-- Acción dolosa que elude la correcta repercusión. -/
  | accionDolosa
  /-- Omisión culposa que elude la correcta repercusión. -/
  | omisionCulposa
  /-- Omisión dolosa que elude la correcta repercusión. -/
  | omisionDolosa
  /-- Conducta correcta. -/
  | correcta
  deriving Repr, DecidableEq

/-- [LIVA 87.Uno] ¿Es responsable solidario el destinatario que elude la repercusión mediante acción u
omisión culposa o dolosa? -/
def esResponsableSolidarioPorElusion : ConductaDelDestinatario → Bool
  | .correcta => false
  | _ => true

/-- [LIVA 87.Uno] Las cuatro conductas culposas o dolosas hacen responsable solidario al destinatario. -/
theorem las_cuatro_conductas_hacen_responsable_solidario :
    [ConductaDelDestinatario.accionCulposa, ConductaDelDestinatario.accionDolosa,
      ConductaDelDestinatario.omisionCulposa, ConductaDelDestinatario.omisionDolosa].all
      esResponsableSolidarioPorElusion = true := by decide

/-- [LIVA 87.Uno] El destinatario que se limita a soportar la repercusión no responde. -/
theorem el_destinatario_con_conducta_correcta_no_responde :
    esResponsableSolidarioPorElusion .correcta = false := rfl

/-- [LIVA 87.Uno] La responsabilidad solidaria del apartado uno alcanza a la sanción que pueda
proceder. -/
def laResponsabilidadAlcanzaLaSancion (esSolidarioDelApartadoUno : Bool) : Bool :=
  esSolidarioDelApartadoUno

/-- [LIVA 87.Uno] La responsabilidad del destinatario que elude la repercusión se extiende a la
sanción. -/
theorem la_elusion_de_la_repercusion_alcanza_la_sancion :
    laResponsabilidadAlcanzaLaSancion true = true := rfl

/-- [LIVA 87.Dos] Responsables solidarios del pago del impuesto en las importaciones. -/
def hayResponsableSolidarioEnLaImportacion (asociacionGarante renfeEnNombreDeTerceros
    actuaEnNombrePropioYPorCuentaDelImportador : Bool) : Bool :=
  asociacionGarante || renfeEnNombreDeTerceros || actuaEnNombrePropioYPorCuentaDelImportador

/-- [LIVA 87.Dos.1.º] Las asociaciones garantes son responsables solidarias en los casos de los
convenios internacionales. -/
theorem las_asociaciones_garantes_son_responsables_solidarias :
    hayResponsableSolidarioEnLaImportacion true false false = true := by decide

/-- [LIVA 87.Dos] Sin ninguna de las tres clases del apartado dos no hay responsable solidario en la
importación. -/
theorem sin_las_tres_clases_no_hay_responsable_solidario_en_la_importacion :
    hayResponsableSolidarioEnLaImportacion false false false = false := by decide

/-- [LIVA 87.Tres] [LIVA 87.Dos.3.º] Forma de actuación de quien interviene en la importación. -/
inductive FormaDeActuacion where
  /-- Actúa en nombre propio y por cuenta del importador. -/
  | enNombrePropioYPorCuentaDelImportador
  /-- Actúa en nombre y por cuenta del importador. -/
  | enNombreYPorCuentaDelImportador
  /-- Actúa en nombre propio y por cuenta propia. -/
  | enNombrePropioYPorCuentaPropia
  deriving Repr, DecidableEq

/-- [LIVA 87] Tipo de responsabilidad que genera cada forma de actuación. -/
inductive TipoDeResponsabilidad where
  /-- Responsabilidad solidaria. -/
  | solidaria
  /-- Responsabilidad subsidiaria. -/
  | subsidiaria
  /-- Ninguna responsabilidad. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIVA 87.Dos.3.º] [LIVA 87.Tres] Quien actúa en nombre propio y por cuenta del importador responde
solidariamente; quien actúa en nombre y por cuenta del importador, subsidiariamente. -/
def responsabilidadPorLaActuacion : FormaDeActuacion → TipoDeResponsabilidad
  | .enNombrePropioYPorCuentaDelImportador => .solidaria
  | .enNombreYPorCuentaDelImportador => .subsidiaria
  | .enNombrePropioYPorCuentaPropia => .ninguna

/-- [LIVA 87.Tres] El que actúa en nombre y por cuenta del importador responde subsidiariamente y no
solidariamente. -/
theorem el_que_actua_en_nombre_y_por_cuenta_responde_subsidiariamente :
    responsabilidadPorLaActuacion .enNombreYPorCuentaDelImportador = .subsidiaria ∧
      responsabilidadPorLaActuacion .enNombreYPorCuentaDelImportador ≠ .solidaria := by decide

/-- [LIVA 87.Dos.3.º] El que actúa en nombre propio y por cuenta del importador responde
solidariamente. -/
theorem el_que_actua_en_nombre_propio_responde_solidariamente :
    responsabilidadPorLaActuacion .enNombrePropioYPorCuentaDelImportador = .solidaria := rfl

/-- [LIVA 87.Cuatro] Las responsabilidades de los apartados dos y tres no alcanzan a las deudas puestas
de manifiesto fuera de los recintos aduaneros. -/
def alcanzaLaResponsabilidadAduanera (puestaDeManifiestoFueraDeLosRecintosAduaneros : Bool) : Bool :=
  !puestaDeManifiestoFueraDeLosRecintosAduaneros

/-- [LIVA 87.Cuatro] Una deuda puesta de manifiesto fuera del recinto aduanero queda fuera de la
responsabilidad. -/
theorem la_deuda_fuera_del_recinto_aduanero_no_genera_responsabilidad :
    alcanzaLaResponsabilidadAduanera true = false := rfl

/-- [LIVA 87.Cuatro] Dentro de los recintos aduaneros la responsabilidad alcanza. -/
theorem la_deuda_dentro_del_recinto_aduanero_genera_responsabilidad :
    alcanzaLaResponsabilidadAduanera false = true := rfl

/-- [LIVA 87.Cinco.2] ¿Es «sensiblemente inferior» el precio al de referencia? La rebaja mínima es la
del criterio `margenPrecioNotoriamenteAnomalo`, en puntos básicos. -/
def esSensiblementeInferior (precio referencia : Centimos) (c : Criterios := {}) : Bool :=
  precio * 10000 ≤ referencia * (10000 - c.margenPrecioNotoriamenteAnomalo)

/-- [LIVA 87.Cinco.2.a)] Un precio de 900 euros frente a un valor de mercado de 1.000 no es notoriamente
anómalo con el margen del 20 por ciento adoptado. -/
example : esSensiblementeInferior 90000 100000 = false := by decide

/-- [LIVA 87.Cinco.2.a)] El mismo precio sí lo sería con un margen del 10 por ciento. -/
example : esSensiblementeInferior 90000 100000 { margenPrecioNotoriamenteAnomalo := 1000 } = true := by
  decide

/-- [LIVA 87.Cinco.2.a)] Un precio de 750 euros frente a 1.000 es anómalo con el margen adoptado. -/
example : esSensiblementeInferior 75000 100000 = true := by decide

/-- [LIVA 87.Cinco] Datos del destinatario a efectos de la responsabilidad subsidiaria del apartado
cinco. -/
structure SupuestoDeResponsabilidadSubsidiaria where
  /-- El destinatario es empresario o profesional. -/
  destinatarioEmpresario : Bool := true
  /-- La Administración ha acreditado un impuesto repercutido o que debió repercutirse y no se declaró
  ni ingresó. -/
  impuestoNoDeclaradoNiIngresadoAcreditado : Bool := true
  /-- Precio satisfecho por el destinatario. -/
  precioSatisfecho : Centimos := 0
  /-- Valor normal de mercado de los bienes. -/
  valorNormalDeMercado : Centimos := 0
  /-- Precio de adquisición de los bienes por quien los entregó. -/
  precioDeAdquisicionDelTransmitente : Centimos := 0
  /-- El precio se justifica por factores económicos distintos de la aplicación del impuesto. -/
  justificadoPorFactoresEconomicosDistintos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 87.Cinco.2] ¿Es el precio notoriamente anómalo? Lo es si es sensiblemente inferior al de
mercado o al de adquisición del transmitente y no se justifica por otros factores económicos. -/
def esPrecioNotoriamenteAnomalo (s : SupuestoDeResponsabilidadSubsidiaria) (c : Criterios := {}) :
    Bool :=
  !s.justificadoPorFactoresEconomicosDistintos &&
    (esSensiblementeInferior s.precioSatisfecho s.valorNormalDeMercado c ||
      esSensiblementeInferior s.precioSatisfecho s.precioDeAdquisicionDelTransmitente c)

/-- [LIVA 87.Cinco.2] Con un precio notoriamente anómalo se presume que el destinatario debía prever el
impago del impuesto. -/
def debieraRazonablementePresumir (s : SupuestoDeResponsabilidadSubsidiaria) (c : Criterios := {}) :
    Bool :=
  esPrecioNotoriamenteAnomalo s c

/-- [LIVA 87.Cinco.1] ¿Es responsable subsidiario el destinatario? Solo si es empresario o profesional,
debía razonablemente presumir el impago y la Administración ha acreditado el impuesto no declarado ni
ingresado. -/
def esResponsableSubsidiarioPorElPrecio (s : SupuestoDeResponsabilidadSubsidiaria)
    (c : Criterios := {}) : Bool :=
  s.destinatarioEmpresario && s.impuestoNoDeclaradoNiIngresadoAcreditado &&
    debieraRazonablementePresumir s c

/-- [LIVA 87.Cinco.2] Un precio de 750 euros frente a un valor de mercado de 1.000 hace responsable
subsidiario al destinatario empresario. -/
example :
    esResponsableSubsidiarioPorElPrecio
      { precioSatisfecho := 75000, valorNormalDeMercado := 100000 } = true := by decide

/-- [LIVA 87.Cinco.2] Un precio de 900 euros frente a 1.000 no basta con el margen adoptado: no hay
responsabilidad. -/
example :
    esResponsableSubsidiarioPorElPrecio
      { precioSatisfecho := 90000, valorNormalDeMercado := 100000 } = false := by decide

/-- [LIVA 87.Cinco.2] El precio justificado por factores económicos distintos del impuesto no es
anómalo: no hay responsabilidad. -/
example :
    esResponsableSubsidiarioPorElPrecio
      { precioSatisfecho := 75000, valorNormalDeMercado := 100000,
        justificadoPorFactoresEconomicosDistintos := true } = false := by decide

/-- [LIVA 87.Cinco.1] Un destinatario que no es empresario o profesional no es responsable subsidiario
del apartado cinco. -/
theorem el_particular_no_es_responsable_subsidiario_del_apartado_cinco
    (s : SupuestoDeResponsabilidadSubsidiaria) (h : s.destinatarioEmpresario = false) (c : Criterios) :
    esResponsableSubsidiarioPorElPrecio s c = false := by
  simp [esResponsableSubsidiarioPorElPrecio, h]

/-- [LIVA 87.Cinco.3] Sin acreditación del impuesto no declarado ni ingresado no hay responsabilidad. -/
theorem sin_acreditacion_del_impuesto_no_hay_responsabilidad_subsidiaria
    (s : SupuestoDeResponsabilidadSubsidiaria) (h : s.impuestoNoDeclaradoNiIngresadoAcreditado = false)
    (c : Criterios) : esResponsableSubsidiarioPorElPrecio s c = false := by
  simp [esResponsableSubsidiarioPorElPrecio, h]

/-- [LIVA 87.Cinco.4] La responsabilidad se declara conforme al art. 41.5 de la Ley 58/2003, General
Tributaria. -/
def seDeclaraConformeAlArt41_5DeLaLGT (concurrenLosRequisitos : Bool) : Bool :=
  concurrenLosRequisitos

/-- [LIVA 87.Cinco.4] Sin los requisitos de los apartados anteriores no hay declaración de
responsabilidad. -/
theorem sin_requisitos_no_hay_declaracion_de_responsabilidad :
    seDeclaraConformeAlArt41_5DeLaLGT false = false := rfl

/-! ### Capítulo V. Repercusión del impuesto

#### Art. 88. Repercusión del impuesto -/

/-- [LIVA 88.Uno] ¿Está el destinatario obligado a soportar la repercusión? Siempre que se ajuste a la
ley, cualesquiera que sean las estipulaciones entre las partes. -/
def obligadoASoportarLaRepercusion (laRepercusionSeAjustaALaLey : Bool) : Bool :=
  laRepercusionSeAjustaALaLey

/-- [LIVA 88.Uno] Una repercusión que no se ajusta a la ley no obliga a soportarla. -/
theorem la_repercusion_que_no_se_ajusta_a_la_ley_no_se_soporta :
    obligadoASoportarLaRepercusion false = false := rfl

/-- [LIVA 88.Uno] Interpretación: con entes públicos el importe global contratado ya comprende el
impuesto, de modo que la base es el importe dividido por uno más el tipo y la cuota, la diferencia.
Caso: un contrato de 1.210 euros al 21 por ciento da una base de 1.000 euros y una cuota de 210, sin
que el importe global contratado se incremente.
Fuente: LIVA art. 88.Uno, párrafo segundo («se entenderá siempre que los sujetos pasivos ... han
incluido dentro de las mismas el Impuesto ... sin que el importe global contratado experimente
incremento»).
-/
def baseDelContratoConEntePublico (importeGlobalContratado : Centimos) (tipo : PuntosBasicos) :
    Centimos :=
  if 10000 + tipo = 0 then 0 else importeGlobalContratado * 10000 / (10000 + tipo)

/-- [LIVA 88.Uno] La cuota repercutida al ente público es la diferencia entre el importe global y la
base. -/
def cuotaDelContratoConEntePublico (importeGlobalContratado : Centimos) (tipo : PuntosBasicos) :
    Centimos :=
  importeGlobalContratado - baseDelContratoConEntePublico importeGlobalContratado tipo

/-- [LIVA 88.Uno] Un contrato de 1.210 euros al 21 por ciento se descompone en 1.000 de base y 210 de
cuota, sin incrementar el importe global. -/
example : baseDelContratoConEntePublico 121000 2100 = 100000 := by decide
example : cuotaDelContratoConEntePublico 121000 2100 = 21000 := by decide

/-- [LIVA 88.Uno] La base del contrato con un ente público nunca excede del importe global
contratado: el impuesto ya está dentro de él. -/
theorem la_base_del_ente_publico_no_excede_del_importe (importe tipo : Centimos) :
    baseDelContratoConEntePublico importe tipo ≤ importe := by
  unfold baseDelContratoConEntePublico
  by_cases h : 10000 + tipo = 0
  · rw [ite_eq_left h]
    exact Nat.zero_le _
  · rw [ite_eq_right h]
    calc importe * 10000 / (10000 + tipo) ≤ importe * (10000 + tipo) / (10000 + tipo) :=
          Nat.div_le_div_right (Nat.mul_le_mul_left importe (Nat.le_add_right 10000 tipo))
      _ = importe := Nat.mul_div_left importe (Nat.pos_of_ne_zero h)

/-- [LIVA 88.Uno] La base más la cuota reconstruyen el importe global contratado con el ente público. -/
theorem la_base_y_la_cuota_reconstruyen_el_importe_global (importe tipo : Centimos) :
    baseDelContratoConEntePublico importe tipo + cuotaDelContratoConEntePublico importe tipo =
      importe := by
  unfold cuotaDelContratoConEntePublico
  exact Nat.add_sub_cancel' (la_base_del_ente_publico_no_excede_del_importe importe tipo)

/-- [LIVA 88.Dos] La cuota repercutida se consigna separadamente de la base imponible, indicando el tipo
aplicado, salvo las operaciones que reglamentariamente se exceptúen. -/
def laCuotaSeConsignaSeparadamente (excepcionReglamentaria : Bool) : Bool :=
  !excepcionReglamentaria

/-- [LIVA 88.Dos] La regla general es la consignación separada de la cuota y del tipo. -/
theorem la_regla_general_es_la_consignacion_separada :
    laCuotaSeConsignaSeparadamente false = true := rfl

/-- [LIVA 88.Dos] Las operaciones exceptuadas reglamentariamente no consignan la cuota separada. -/
theorem las_operaciones_exceptuadas_no_consignan_cuota_separada :
    laCuotaSeConsignaSeparadamente true = false := rfl

/-- [LIVA 88.Dos] Cuota que se consigna en la factura: la repercutida, salvo que la operación esté
exceptuada reglamentariamente de la consignación separada. -/
def cuotaQueSeConsigna (cuota : Centimos) (excepcionReglamentaria : Prop)
    [Decidable excepcionReglamentaria] : Centimos :=
  if excepcionReglamentaria then 0 else cuota

/-- [LIVA 88.Dos] Fuera de las operaciones exceptuadas, la cuota consignada es la repercutida. -/
theorem la_cuota_consignada_es_la_repercutida (cuota : Centimos) :
    cuotaQueSeConsigna cuota False = cuota := ite_false 0 cuota

/-- [LIVA 88.Dos] En las operaciones exceptuadas reglamentariamente no se consigna cuota separada. -/
theorem en_las_operaciones_exceptuadas_no_se_consigna_cuota (cuota : Centimos) :
    cuotaQueSeConsigna cuota True = 0 := ite_true 0 cuota

/-- [LIVA 88.Tres] La repercusión debe efectuarse al tiempo de expedir y entregar la factura. -/
def seRepercuteAlExpedirYEntregarLaFactura (seRepercuteEnEseMomento : Bool) : Bool :=
  seRepercuteEnEseMomento

/-- [LIVA 88.Tres] Una repercusión posterior al momento de expedir y entregar la factura no cumple el
apartado tres. -/
theorem la_repercusion_posterior_no_cumple_el_apartado_tres :
    seRepercuteAlExpedirYEntregarLaFactura false = false := rfl

/-- [LIVA 88.Cuatro] ¿Ha transcurrido un año desde el devengo? Se compara con el mismo día del año
siguiente, sin ajustar el día del mes. -/
def haTranscurridoUnAnio (devengo hasta : Fecha) : Bool :=
  Fecha.le { devengo with anio := devengo.anio + 1 } hasta

/-- [LIVA 88.Cuatro] Se conserva el derecho a la repercusión mientras no haya transcurrido un año desde
el devengo. -/
def seConservaElDerechoARepercutir (devengo hasta : Fecha) : Bool :=
  !haTranscurridoUnAnio devengo hasta

/-- [LIVA 88.Cuatro] Una repercusión del 15 de marzo de 2021 de una operación devengada el 15 de marzo de
2020 ya ha perdido el derecho. -/
example : seConservaElDerechoARepercutir ⟨2020, 3, 15⟩ ⟨2021, 3, 15⟩ = false := by decide

/-- [LIVA 88.Cuatro] El 14 de marzo de 2021, un día antes del año, el derecho se conserva. -/
example : seConservaElDerechoARepercutir ⟨2020, 3, 15⟩ ⟨2021, 3, 14⟩ = true := by decide

/-- [LIVA 88.Cuatro] El derecho a repercutir se pierde al año del devengo. -/
theorem el_derecho_a_repercutir_se_pierde_al_anio (devengo hasta : Fecha)
    (h : haTranscurridoUnAnio devengo hasta = true) : seConservaElDerechoARepercutir devengo hasta = false := by
  unfold seConservaElDerechoARepercutir
  rw [h]
  rfl

/-- [LIVA 88.Cinco] El destinatario no está obligado a soportar la repercusión antes del devengo. -/
def obligadoASoportarEnLaFecha (devengo repercusion : Fecha) (seAjustaALaLey : Bool) : Bool :=
  seAjustaALaLey && Fecha.le devengo repercusion

/-- [LIVA 88.Cinco] Una repercusión anterior al devengo no obliga a soportarla aunque se ajuste a la
ley. -/
theorem la_repercusion_anterior_al_devengo_no_se_soporta :
    obligadoASoportarEnLaFecha ⟨2020, 6, 1⟩ ⟨2020, 5, 1⟩ true = false := by decide

/-- [LIVA 88.Cinco] A partir del devengo, la repercusión ajustada se soporta. -/
theorem desde_el_devengo_la_repercusion_ajustada_se_soporta :
    obligadoASoportarEnLaFecha ⟨2020, 6, 1⟩ ⟨2020, 6, 1⟩ true = true := by decide

/-- [LIVA 88.Seis] Naturaleza de las controversias sobre la repercusión. -/
inductive NaturalezaDeLaControversia where
  /-- Naturaleza tributaria, con reclamación en vía económico-administrativa. -/
  | tributaria
  /-- Naturaleza civil. -/
  | civil
  deriving Repr, DecidableEq

/-- [LIVA 88.Seis] Las controversias sobre la procedencia y la cuantía de la repercusión son de
naturaleza tributaria y se reclaman en vía económico-administrativa. -/
def naturalezaDeLaControversiaSobreLaRepercusion : NaturalezaDeLaControversia :=
  .tributaria

/-- [LIVA 88.Seis] La controversia sobre la repercusión no es civil. -/
theorem la_controversia_sobre_la_repercusion_no_es_civil :
    naturalezaDeLaControversiaSobreLaRepercusion ≠ .civil := by decide

/-! #### Art. 89. Rectificación de las cuotas impositivas repercutidas -/

/-- [LIVA 89.Uno] Causas de rectificación de las cuotas impositivas repercutidas. -/
inductive CausaDeRectificacion where
  /-- El importe de las cuotas se determinó incorrectamente. -/
  | cuotaDeterminadaIncorrectamente
  /-- Se producen las circunstancias del art. 80 que dan lugar a la modificación de la base. -/
  | circunstanciasDelArt80
  deriving Repr, DecidableEq

/-- Años de calendario transcurridos entre dos fechas (`0` si la segunda es anterior). -/
def aniosDeFechaAFecha (desde hasta : Fecha) : Nat :=
  if hasta.anio < desde.anio then 0 else hasta.anio - desde.anio

/-- [LIVA 89.Uno] Plazo de rectificación: cuatro años. -/
def aniosParaRectificar : Nat := 4

/-- [LIVA 89.Uno] ¿Se rectifica dentro de los cuatro años siguientes al devengo o a las circunstancias del
art. 80? -/
def dentroDelPlazoDeRectificacion (inicio hasta : Fecha) : Bool :=
  aniosDeFechaAFecha inicio hasta < aniosParaRectificar

/-- [LIVA 89.Uno] Tres años después del devengo todavía se puede rectificar. -/
example : dentroDelPlazoDeRectificacion ⟨2020, 5, 1⟩ ⟨2023, 5, 1⟩ = true := by decide

/-- [LIVA 89.Uno] Cuatro años después del devengo ya no se puede rectificar. -/
example : dentroDelPlazoDeRectificacion ⟨2020, 5, 1⟩ ⟨2024, 5, 1⟩ = false := by decide

/-- [LIVA 89.Uno] Pasados los cuatro años no cabe rectificación de las cuotas repercutidas. -/
theorem pasados_los_cuatro_anios_no_cabe_rectificacion (inicio hasta : Fecha)
    (h : aniosParaRectificar ≤ aniosDeFechaAFecha inicio hasta) :
    dentroDelPlazoDeRectificacion inicio hasta = false := by
  unfold dentroDelPlazoDeRectificacion
  have h' : ¬ (aniosDeFechaAFecha inicio hasta < aniosParaRectificar) := Nat.not_lt_of_ge h
  simp [h']

/-- [LIVA 89.Dos] La rectificación procede también cuando, sin haber repercutido cuota alguna, se
expidió la factura de la operación. -/
def cabeRectificarSinCuotaRepercutida (facturaExpedida cuotaRepercutida : Bool) : Bool :=
  facturaExpedida && !cuotaRepercutida

/-- [LIVA 89.Dos] Una factura expedida sin cuota repercutida se rectifica igualmente. -/
theorem la_factura_sin_cuota_repercutida_se_rectifica :
    cabeRectificarSinCuotaRepercutida true false = true := by decide

/-- [LIVA 89.Dos] Si no hay factura, el apartado dos no añade nada. -/
theorem sin_factura_no_hay_rectificacion_del_apartado_dos :
    cabeRectificarSinCuotaRepercutida false false = false := by decide

/-- [LIVA 89.Tres] Datos del supuesto de rectificación a efectos de sus prohibiciones. -/
structure SupuestoDeRectificacion where
  /-- La rectificación está motivada por las causas del art. 80. -/
  causaDelArt80 : Bool := false
  /-- La rectificación implica un aumento de las cuotas repercutidas. -/
  aumentaLasCuotas : Bool := false
  /-- Los destinatarios actúan como empresarios o profesionales. -/
  destinatarioEmpresario : Bool := true
  /-- Media una elevación legal de los tipos impositivos. -/
  elevacionLegalDeTipos : Bool := false
  /-- La rectificación se hace en el mes de entrada en vigor de los nuevos tipos o en el siguiente. -/
  mesDeEntradaEnVigorOSiguiente : Bool := false
  /-- La Administración pone de manifiesto cuotas devengadas y no repercutidas mayores que las
  declaradas. -/
  puestaDeManifiestoPorLaAdministracion : Bool := false
  /-- Está acreditado, mediante datos objetivos, que el sujeto pasivo participaba en un fraude o sabía o
  debía saber que realizaba una operación que formaba parte de un fraude. -/
  fraudeAcreditado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 89.Tres] No procede la rectificación en los dos supuestos del apartado tres: el aumento de
cuotas a destinatarios que no son empresarios por causas distintas del art. 80, salvo la elevación legal
de tipos dentro de los dos meses, y las cuotas puestas de manifiesto por la Administración en caso de
fraude acreditado. -/
def noProcedeLaRectificacion (s : SupuestoDeRectificacion) : Bool :=
  (!s.causaDelArt80 && s.aumentaLasCuotas && !s.destinatarioEmpresario &&
      (!s.elevacionLegalDeTipos || !s.mesDeEntradaEnVigorOSiguiente)) ||
    (s.puestaDeManifiestoPorLaAdministracion && s.fraudeAcreditado)

/-- [LIVA 89.Tres] ¿Procede la rectificación? -/
def procedeLaRectificacion (s : SupuestoDeRectificacion) : Bool :=
  !noProcedeLaRectificacion s

/-- [LIVA 89.Tres.1.º] Un aumento de cuotas a particulares por causas ajenas al art. 80 no se rectifica.
-/
theorem el_aumento_de_cuotas_a_particulares_no_se_rectifica :
    procedeLaRectificacion { aumentaLasCuotas := true, destinatarioEmpresario := false } = false := by
  decide

/-- [LIVA 89.Tres.1.º] La elevación legal de los tipos permite rectificar en el mes de entrada en vigor y
el siguiente. -/
theorem la_elevacion_legal_de_tipos_permite_rectificar_en_los_dos_meses :
    procedeLaRectificacion
      { aumentaLasCuotas := true, destinatarioEmpresario := false, elevacionLegalDeTipos := true,
        mesDeEntradaEnVigorOSiguiente := true } = true := by decide

/-- [LIVA 89.Tres.1.º] Fuera de esos dos meses, la elevación legal de tipos ya no permite rectificar al
alza frente a un particular. -/
theorem fuera_de_los_dos_meses_la_elevacion_de_tipos_ya_no_sirve :
    procedeLaRectificacion
      { aumentaLasCuotas := true, destinatarioEmpresario := false, elevacionLegalDeTipos := true,
        mesDeEntradaEnVigorOSiguiente := false } = false := by decide

/-- [LIVA 89.Tres.1.º] El aumento de cuotas a empresarios sí se rectifica. -/
theorem el_aumento_de_cuotas_a_empresarios_se_rectifica :
    procedeLaRectificacion { aumentaLasCuotas := true, destinatarioEmpresario := true } = true := by
  decide

/-- [LIVA 89.Tres.2.º] Las cuotas no repercutidas puestas de manifiesto por la Administración en un
supuesto de fraude acreditado no se rectifican. -/
theorem el_fraude_acreditado_impide_la_rectificacion :
    procedeLaRectificacion
      { puestaDeManifiestoPorLaAdministracion := true, fraudeAcreditado := true } = false := by decide

/-- [LIVA 89.Cuatro] La rectificación se documenta en la forma que reglamentariamente se establezca. -/
def seDocumentaLaRectificacion (formaReglamentaria : Bool) : Bool :=
  formaReglamentaria

/-- [LIVA 89.Cuatro] Una rectificación sin la documentación reglamentaria no cumple el apartado
cuatro. -/
theorem la_rectificacion_sin_documentacion_reglamentaria_no_cumple :
    seDocumentaLaRectificacion false = false := rfl

/-- [LIVA 89.Cinco] Vías de regularización de la rectificación de las cuotas repercutidas. -/
inductive ViaDeRegularizacion where
  /-- Declaración-liquidación rectificativa con el recargo y los intereses de demora de los arts. 26 y 27
  de la Ley General Tributaria. -/
  | autoliquidacionRectificativaConRecargoEIntereses
  /-- Incluir la diferencia en la declaración-liquidación del periodo en que se deba efectuar la
  rectificación. -/
  | incluirLaDiferenciaEnElPeriodo
  /-- Procedimiento de rectificación de autoliquidaciones del art. 120.3 de la Ley 58/2003. -/
  | procedimientoDeRectificacionDeAutoliquidaciones
  /-- Regularizar en la declaración del periodo o en las posteriores hasta el plazo de un año. -/
  | regularizarEnElPeriodoOPosterioresHastaUnAnio
  deriving Repr, DecidableEq

/-- [LIVA 89.Cinco] En el aumento de cuotas, la vía ordinaria es la autoliquidación rectificativa con
recargo e intereses, salvo que la rectificación se funde en las causas del art. 80 o en un error fundado
de derecho, en cuyo caso cabe incluir la diferencia en el periodo. -/
def cabeIncluirLaDiferenciaEnElPeriodo (causaDelArt80 oErrorFundadoDeDerecho : Bool) : Bool :=
  causaDelArt80 || oErrorFundadoDeDerecho

/-- [LIVA 89.Cinco] Sin causa del art. 80 ni error fundado de derecho, el aumento exige la autoliquidación
rectificativa con recargo e intereses. -/
theorem sin_causa_del_art80_el_aumento_exige_rectificativa_con_recargo :
    cabeIncluirLaDiferenciaEnElPeriodo false false = false := by decide

/-- [LIVA 89.Cinco] Una rectificación fundada en el art. 80 puede incluirse en la autoliquidación del
periodo. -/
theorem la_rectificacion_del_art80_cabe_en_el_periodo :
    cabeIncluirLaDiferenciaEnElPeriodo true false = true := by decide

/-- [LIVA 89.Cinco] El error fundado de derecho también permite incluir la diferencia en el periodo. -/
theorem el_error_fundado_de_derecho_cabe_en_el_periodo :
    cabeIncluirLaDiferenciaEnElPeriodo false true = true := by decide

/-- [LIVA 89.Cinco] Vías de regularización de una minoración de cuotas. -/
def viasDeLaMinoracion : List ViaDeRegularizacion :=
  [.procedimientoDeRectificacionDeAutoliquidaciones, .regularizarEnElPeriodoOPosterioresHastaUnAnio]

/-- [LIVA 89.Cinco] La minoración admite dos vías y no la autoliquidación rectificativa con recargo. -/
theorem la_minoracion_admite_dos_vias :
    viasDeLaMinoracion.length = 2 ∧
      viasDeLaMinoracion.contains .autoliquidacionRectificativaConRecargoEIntereses = false := by
  decide

/-- [LIVA 89.Cinco.b)] La regularización de la minoración en el periodo o en los posteriores exige
reintegrar al destinatario las cuotas repercutidas en exceso. -/
def hayDeberDeReintegrarAlDestinatario (regularizaEnElPeriodoOPosteriores : Bool) : Bool :=
  regularizaEnElPeriodoOPosteriores

/-- [LIVA 89.Cinco.b)] Quien regulariza la minoración en el periodo debe reintegrar el exceso al
destinatario. -/
theorem la_regularizacion_en_el_periodo_obliga_a_reintegrar :
    hayDeberDeReintegrarAlDestinatario true = true := rfl

/-- [LIVA 89.Cinco] Cuando la operación queda sin efecto por una acción de reintegración concursal u otra
de impugnación, la rectificación se practica en la autoliquidación del periodo en que se declararon las
cuotas devengadas. -/
def periodoDeLaRectificacion (impugnacionConcursal : Bool) (periodoEnQueSeDeclararonLasCuotas
    periodoEnQueSeDebeRectificar : Nat) : Nat :=
  if impugnacionConcursal then periodoEnQueSeDeclararonLasCuotas else periodoEnQueSeDebeRectificar

/-- [LIVA 89.Cinco] Con acción de reintegración concursal se rectifica en el periodo original. -/
theorem la_reintegracion_concursal_rectifica_en_el_periodo_original :
    periodoDeLaRectificacion true 7 12 = 7 := by decide

/-- [LIVA 89.Cinco] Sin impugnación concursal, se rectifica en el periodo en que procede. -/
theorem sin_impugnacion_concursal_se_rectifica_en_el_periodo_corriente :
    periodoDeLaRectificacion false 7 12 = 12 := by decide

/-! ## Título VII. El tipo impositivo

#### Art. 90. Tipo impositivo general y arts. 91.Uno, 91.Dos y 91.Cuatro -/

/-- [LIVA 90.Uno] [LIVA 91.Uno] [LIVA 91.Dos] [LIVA 91.Cuatro] Tipos impositivos del impuesto. -/
inductive TipoImpositivo where
  /-- Tipo general del 21 por ciento. -/
  | general
  /-- Tipo reducido del 10 por ciento. -/
  | reducido
  /-- Tipo superreducido del 4 por ciento. -/
  | superreducido
  /-- Tipo del 0 por ciento de los donativos del art. 91.Cuatro. -/
  | cero
  deriving Repr, DecidableEq

/-- [LIVA 90.Uno] [LIVA 91.Uno] [LIVA 91.Dos] [LIVA 91.Cuatro] Porcentaje de cada tipo, en puntos
básicos (`21 % = 2100`). -/
def TipoImpositivo.pb : TipoImpositivo → PuntosBasicos
  | .general => 2100
  | .reducido => 1000
  | .superreducido => 400
  | .cero => 0

/-- [LIVA 90.Uno] El tipo general es el 21 por ciento. -/
theorem el_tipo_general_es_el_veintiuno_por_ciento : TipoImpositivo.general.pb = 2100 := rfl

/-- [LIVA 91.Uno] El tipo reducido es el 10 por ciento. -/
theorem el_tipo_reducido_es_el_diez_por_ciento : TipoImpositivo.reducido.pb = 1000 := rfl

/-- [LIVA 91.Dos] El tipo superreducido es el 4 por ciento. -/
theorem el_tipo_superreducido_es_el_cuatro_por_ciento : TipoImpositivo.superreducido.pb = 400 := rfl

/-- [LIVA 91.Cuatro] El tipo de los donativos es el 0 por ciento. -/
theorem el_tipo_cero_no_grava : TipoImpositivo.cero.pb = 0 := rfl

/-- [LIVA 90.Uno] [LIVA 91.Uno] [LIVA 91.Dos] Los cuatro tipos están ordenados de menor a mayor. -/
theorem los_tipos_estan_ordenados :
    TipoImpositivo.cero.pb < TipoImpositivo.superreducido.pb ∧
      TipoImpositivo.superreducido.pb < TipoImpositivo.reducido.pb ∧
      TipoImpositivo.reducido.pb < TipoImpositivo.general.pb := by decide

/-- Cuota del impuesto sobre una base, al tipo indicado. -/
def cuota (base : Centimos) (t : TipoImpositivo) : Centimos :=
  aplicarPB base t.pb

/-- [LIVA 90.Uno] Cien euros al tipo general son veintiún euros de cuota. -/
example : cuota (euros 100) .general = euros 21 := by decide

/-- [LIVA 91.Uno] Cien euros al tipo reducido son diez euros de cuota. -/
example : cuota (euros 100) .reducido = euros 10 := by decide

/-- [LIVA 91.Dos] Cien euros al tipo superreducido son cuatro euros de cuota. -/
example : cuota (euros 100) .superreducido = euros 4 := by decide

/-- [LIVA 91.Cuatro] Cien euros al tipo del cero no generan cuota. -/
example : cuota (euros 100) .cero = 0 := by decide

/-- La cuota del tipo superreducido no supera la del reducido, que no supera la del general. -/
theorem las_cuotas_crecen_con_el_tipo (base : Centimos) :
    cuota base .superreducido ≤ cuota base .reducido := by
  unfold cuota aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base (by decide))

/-- [LIVA 90.Uno] El tipo general es el que se exige salvo que se aplique uno de los reducidos. -/
def tipoGeneral : TipoImpositivo := .general

/-- [LIVA 90.Uno] El tipo general es el 21 por ciento: la cuota de una base de 200 euros es 42. -/
theorem el_tipo_general_se_aplica_por_defecto :
    cuota (euros 200) tipoGeneral = euros 42 := by decide

/-- [LIVA 90.Dos] El tipo aplicable a cada operación es el vigente en el momento del devengo, con
independencia del momento de pago y de la fecha de la factura. -/
def tipoAplicableAlDevengo (tipoEnElDevengo : TipoImpositivo) (_tipoEnElPago _tipoEnLaFactura :
    TipoImpositivo) : TipoImpositivo :=
  tipoEnElDevengo

/-- [LIVA 90.Dos] Manda siempre el tipo del devengo. -/
theorem manda_el_tipo_del_devengo (a b c : TipoImpositivo) : tipoAplicableAlDevengo a b c = a := rfl

/-- [LIVA 90.Dos] Una operación devengada al 4 por ciento y facturada al 21 sigue tributando al 4. -/
example : tipoAplicableAlDevengo .superreducido .superreducido .general = .superreducido := by decide

/-- [LIVA 90.Tres] En las reimportaciones de bienes exportados temporalmente y reparados o transformados
fuera, se aplica el tipo que habría correspondido a esas operaciones de haberse realizado en el
territorio de aplicación del impuesto. -/
def tipoEnLaReimportacion (tipoQueHabriaCorrespondidoALasOperaciones : TipoImpositivo) : TipoImpositivo :=
  tipoQueHabriaCorrespondidoALasOperaciones

/-- [LIVA 90.Tres] Una reparación que en el territorio de aplicación habría ido al 21 por ciento se
reimporta al 21 por ciento. -/
example : tipoEnLaReimportacion .general = .general := by decide

/-- [LIVA 90.Tres] Las operaciones asimiladas a las importaciones de bienes que solo recibieron servicios
exentos al amparo de los arts. 23 y 24 se gravan al tipo que habría correspondido a esos servicios si no
hubiesen estado exentos. -/
def tipoEnLaOperacionAsimiladaALaImportacion (tipoQueHabriaCorrespondidoAlServicioExento :
    TipoImpositivo) : TipoImpositivo :=
  tipoQueHabriaCorrespondidoAlServicioExento

/-- [LIVA 90.Tres] El servicio que habría ido al 10 por ciento grava la operación asimilada al 10. -/
example : tipoEnLaOperacionAsimiladaALaImportacion .reducido = .reducido := rfl

/-! #### Art. 91.Uno.1. Los bienes del tipo reducido -/

/-- [LIVA 91.Uno.1.1.º] Clases de producto a efectos del tipo de los alimentos: el apto para la nutrición
humana o animal va al 10 por ciento y las cuatro exclusiones del precepto, al general. -/
inductive ClaseDeAlimento where
  /-- Sustancia o producto susceptible de ser habitual e idóneamente utilizado para la nutrición humana o
  animal. -/
  | alimentoApto
  /-- Bebida alcohólica, esto es, todo líquido apto para el consumo humano por ingestión que contenga
  alcohol etílico (letra a). -/
  | bebidaAlcoholica
  /-- Bebida refrescante, zumo o gaseosa con azúcares o edulcorantes añadidos (letra b). -/
  | bebidaConAzucaresOOEduLcorantesAniadidos
  /-- Tabaco, que no tiene la consideración de alimento. -/
  | tabaco
  /-- Sustancia no apta para el consumo humano o animal en el mismo estado en que se entrega. -/
  | noAptaParaElConsumo
  deriving Repr, DecidableEq

/-- [LIVA 91.Uno.1.1.º] Tipo del alimento: el 10 por ciento para el apto y el general para las cuatro
exclusiones. -/
def tipoDelAlimento : ClaseDeAlimento → TipoImpositivo
  | .alimentoApto => .reducido
  | _ => .general

/-- [LIVA 91.Uno.1.1.º] El alimento apto para la nutrición va al 10 por ciento. -/
theorem el_alimento_apto_va_al_diez_por_ciento :
    tipoDelAlimento .alimentoApto = .reducido := rfl

/-- [LIVA 91.Uno.1.1.º.a)] La bebida alcohólica se excluye del tipo reducido de los alimentos. -/
theorem la_bebida_alcoholica_no_va_al_tipo_reducido :
    tipoDelAlimento .bebidaAlcoholica = .general := rfl

/-- [LIVA 91.Uno.1.1.º.b)] La bebida refrescante con azúcares añadidos va al tipo general. -/
theorem la_bebida_con_azucares_va_al_general :
    tipoDelAlimento .bebidaConAzucaresOOEduLcorantesAniadidos = .general := rfl

/-- [LIVA 91.Uno.1.1.º] El tabaco no tiene la consideración de alimento y va al tipo general. -/
theorem el_tabaco_no_es_alimento : tipoDelAlimento .tabaco = .general := rfl

/-- [LIVA 91.Uno.1.1.º] Una sustancia no apta para el consumo en el estado de la entrega va al tipo
general. -/
theorem lo_no_apto_para_el_consumo_va_al_general :
    tipoDelAlimento .noAptaParaElConsumo = .general := rfl

/-- [LIVA 91.Uno.1.2.º] Los animales, vegetales y demás productos susceptibles de ser utilizados para la
obtención de alimentos, incluidos los animales de engorde y los reproductores, van al 10 por ciento. -/
def tipoDeAnimalesYVegetales (susceptibleDeObtenerAlimentos : Bool) : TipoImpositivo :=
  if susceptibleDeObtenerAlimentos then .reducido else .general

/-- [LIVA 91.Uno.1.2.º] Un animal reproductor destinado a la obtención de alimentos va al 10 por
ciento. -/
example : tipoDeAnimalesYVegetales true = .reducido := by decide

/-- [LIVA 91.Uno.1.2.º] Un animal de compañía ajeno a la obtención de alimentos va al general. -/
example : tipoDeAnimalesYVegetales false = .general := by decide

/-- [LIVA 91.Uno.1.3.º] Los bienes susceptibles de uso directo, habitual e idóneo en actividades
agrícolas, forestales o ganaderas —semillas y materiales de reproducción, fertilizantes, residuos
orgánicos, correctores, enmiendas, herbicidas, plaguicidas, plásticos de cultivo y bolsas de papel para
proteger la fruta— van al 10 por ciento. -/
def tipoDeLosBienesAgrarios (susceptibleDeUsoAgricolaForestalOGanadero : Bool) : TipoImpositivo :=
  if susceptibleDeUsoAgricolaForestalOGanadero then .reducido else .general

/-- [LIVA 91.Uno.1.3.º] Un fertilizante va al 10 por ciento. -/
example : tipoDeLosBienesAgrarios true = .reducido := by decide

/-- [LIVA 91.Uno.1.4.º] Las aguas aptas para la alimentación humana o animal o para el riego, incluso en
estado sólido, van al 10 por ciento. -/
def tipoDelAgua (aptaParaLaAlimentacionOElRiego : Bool) (_enEstadoSolido : Bool) : TipoImpositivo :=
  if aptaParaLaAlimentacionOElRiego then .reducido else .general

/-- [LIVA 91.Uno.1.4.º] El agua apta para el riego va al 10 por ciento también en estado sólido. -/
theorem el_agua_apta_va_al_diez_en_cualquier_estado :
    tipoDelAgua true true = tipoDelAgua true false := rfl

/-- [LIVA 91.Uno.1.4.º] El agua no apta para la alimentación ni el riego va al tipo general. -/
theorem el_agua_no_apta_va_al_general : tipoDelAgua false false = .general := rfl

/-- [LIVA 91.Uno.1.5.º] [LIVA 91.Uno.1.6.º] [LIVA 91.Dos.1.3.º] Clases de producto sanitario. La letra b)
del número 6.º está suprimida y no se formaliza ([LIVA 91.Uno.1.6.b)]; la letra c) excluye los accesorios,
recambios y piezas de repuesto, que quedan en la clase `.otroProductoSanitario`. -/
inductive ClaseDeMedicamento where
  /-- Medicamento de uso veterinario. -/
  | veterinario
  /-- Producto farmacéutico del capítulo 30 de la Nomenclatura Combinada susceptible de uso directo por
  el consumidor final. -/
  | productoFarmaceuticoDeUsoDirecto
  /-- Medicamento de uso humano, forma galénica, fórmula magistral o preparado oficinal. -/
  | usoHumano
  /-- Equipo médico, aparato o instrumental del anexo diseñado para aliviar o tratar deficiencias. -/
  | equipoMedicoParaDeficiencias
  /-- Cualquier otro producto sanitario o de cuidado personal. -/
  | otroProductoSanitario
  deriving Repr, DecidableEq

/-- [LIVA 91.Uno.1.5.º] [LIVA 91.Uno.1.6.º] [LIVA 91.Dos.1.3.º] Tipo del producto sanitario. -/
def tipoDelProductoSanitario : ClaseDeMedicamento → TipoImpositivo
  | .usoHumano => .superreducido
  | .veterinario => .reducido
  | .productoFarmaceuticoDeUsoDirecto => .reducido
  | .equipoMedicoParaDeficiencias => .reducido
  | .otroProductoSanitario => .general

/-- [LIVA 91.Dos.1.3.º] El medicamento de uso humano va al 4 por ciento. -/
theorem el_medicamento_de_uso_humano_va_al_cuatro :
    tipoDelProductoSanitario .usoHumano = .superreducido := rfl

/-- [LIVA 91.Uno.1.5.º] El medicamento veterinario va al 10 por ciento y no al 4. -/
theorem el_medicamento_veterinario_va_al_diez :
    tipoDelProductoSanitario .veterinario = .reducido := rfl

/-- [LIVA 91.Uno.1.6.º.a)] El producto farmacéutico de uso directo va al 10 por ciento. -/
theorem el_producto_farmaceutico_va_al_diez :
    tipoDelProductoSanitario .productoFarmaceuticoDeUsoDirecto = .reducido := rfl

/-- [LIVA 91.Uno.1.7.º] Los edificios o partes aptos para su utilización como viviendas, incluidas hasta
dos plazas de garaje y anexos transmitidos conjuntamente, van al 10 por ciento; los locales de negocio,
las edificaciones destinadas a su demolición y los demás inmuebles, al general. -/
def tipoDelEdificio (aptoParaVivienda destinadoADemolicion incluyeLocalesDeNegocio : Bool) :
    TipoImpositivo :=
  if aptoParaVivienda && !destinadoADemolicion && !incluyeLocalesDeNegocio then .reducido else .general

/-- [LIVA 91.Uno.1.7.º] Una vivienda nueva va al 10 por ciento. -/
theorem la_vivienda_nueva_va_al_diez : tipoDelEdificio true false false = .reducido := by decide

/-- [LIVA 91.Uno.1.7.º] Un local de negocio transmitido con la vivienda no es anexo a efectos de este
número y va al tipo general. -/
theorem el_local_de_negocio_no_es_anexo : tipoDelEdificio true false true = .general := by decide

/-- [LIVA 91.Uno.1.7.º] Las edificaciones destinadas a su demolición no son edificios aptos para
vivienda. -/
theorem el_edificio_para_demoler_no_va_al_diez : tipoDelEdificio true true false = .general := by decide

/-- [LIVA 91.Uno.1.7.º] Las dos primeras plazas de garaje van al tipo de la vivienda; a partir de la
tercera, al tipo general. -/
def tipoDeLaPlazaDeGaraje (numeroDePlaza : Nat) : TipoImpositivo :=
  if numeroDePlaza ≤ 2 then .reducido else .general

/-- [LIVA 91.Uno.1.7.º] La segunda plaza de garaje acompaña a la vivienda al 10 por ciento. -/
example : tipoDeLaPlazaDeGaraje 2 = .reducido := by decide

/-- [LIVA 91.Uno.1.7.º] La tercera plaza de garaje ya no acompaña a la vivienda. -/
example : tipoDeLaPlazaDeGaraje 3 = .general := by decide

/-- [LIVA 91.Uno.1.8.º] Las flores, las plantas vivas de carácter ornamental y las semillas, bulbos y
esquejes para obtenerlas van al 10 por ciento. -/
def tipoDeLasFloresYPlantas (ornamental : Bool) : TipoImpositivo :=
  if ornamental then .reducido else .general

/-- [LIVA 91.Uno.1.8.º] Una planta ornamental va al 10 por ciento. -/
example : tipoDeLasFloresYPlantas true = .reducido := by decide

/-- [LIVA 91.Uno.1.8.º] Una planta no ornamental no se acoge a este número. -/
example : tipoDeLasFloresYPlantas false = .general := by decide

/-! #### Art. 91.Uno.2. Los servicios del tipo reducido -/

/-- [LIVA 91.Uno.2.1.º] Los transportes de viajeros y sus equipajes van al 10 por ciento. -/
def tipoDelTransporte (deViajerosYSusEquipajes : Bool) : TipoImpositivo :=
  if deViajerosYSusEquipajes then .reducido else .general

/-- [LIVA 91.Uno.2.1.º] El transporte de viajeros va al 10 por ciento; el de mercancías, al general. -/
theorem el_transporte_de_viajeros_va_al_diez_y_el_de_mercancias_al_general :
    tipoDelTransporte true = .reducido ∧ tipoDelTransporte false = .general := by decide

/-- [LIVA 91.Uno.2.2.º] Los servicios de hostelería, acampamento y balneario, los de restaurantes y el
suministro de comidas y bebidas para consumir en el acto —también los arrendamientos de apartamentos o
viviendas amueblados del art. 20.Uno.23.º.e')— van al 10 por ciento. -/
def tipoDeLaHosteleria (hosteleriaRestauracionOSuministroEnElActo
    arrendamientoDeApartamentoOViviendaAmueblada : Bool) : TipoImpositivo :=
  if hosteleriaRestauracionOSuministroEnElActo || arrendamientoDeApartamentoOViviendaAmueblada
  then .reducido
  else .general

/-- [LIVA 91.Uno.2.2.º] Un servicio de restaurante va al 10 por ciento. -/
theorem el_servicio_de_restaurante_va_al_diez :
    tipoDeLaHosteleria true false = .reducido := rfl

/-- [LIVA 91.Uno.2.2.º] El arrendamiento de un apartamento amueblado va al 10 por ciento desde la
redacción de 2026. -/
theorem el_apartamento_amueblado_va_al_diez :
    tipoDeLaHosteleria false true = .reducido := rfl

/-- [LIVA 91.Uno.2.3.º] Los servicios prestados a titulares de explotaciones agrícolas, forestales o
ganaderas y los de las cooperativas agrarias a sus socios van al 10 por ciento; las cesiones de uso,
disfrute o arrendamiento de bienes, en ningún caso. -/
def tipoDeLosServiciosAgrarios (aTitularDeExplotacion esCooperativaAgrariaASusSocios
    esCesionDeUsoOArrendamiento : Bool) : TipoImpositivo :=
  if esCesionDeUsoOArrendamiento then .general
  else if aTitularDeExplotacion || esCooperativaAgrariaASusSocios then .reducido
  else .general

/-- [LIVA 91.Uno.2.3.º] La recolección para un titular de explotación va al 10 por ciento. -/
example : tipoDeLosServiciosAgrarios true false false = .reducido := by decide

/-- [LIVA 91.Uno.2.3.º] El arrendamiento de la maquinaria agrícola no se acoge nunca al tipo reducido. -/
example : tipoDeLosServiciosAgrarios true true true = .general := by decide

/-- [LIVA 91.Uno.2.4.º] Los servicios de limpieza de vías públicas, parques y jardines públicos van al 10
por ciento. -/
def tipoDeLaLimpiezaPublica (viasParquesOJardinesPublicos : Bool) : TipoImpositivo :=
  if viasParquesOJardinesPublicos then .reducido else .general

/-- [LIVA 91.Uno.2.4.º] La limpieza de un jardín privado no se acoge a este número. -/
example : tipoDeLaLimpiezaPublica false = .general := by decide

/-- [LIVA 91.Uno.2.5.º] Los servicios de recogida, almacenamiento, transporte, valorización o eliminación
de residuos, limpieza de alcantarillados, desratización, tratamiento de aguas residuales y los de
recipientes normalizados y vertidos van al 10 por ciento. -/
def tipoDeLosServiciosDeResiduos (recogidaOTratamientoDeResiduosOvertidos : Bool) : TipoImpositivo :=
  if recogidaOTratamientoDeResiduosOvertidos then .reducido else .general

/-- [LIVA 91.Uno.2.5.º] La recogida de residuos va al 10 por ciento. -/
example : tipoDeLosServiciosDeResiduos true = .reducido := by decide

/-- [LIVA 91.Uno.2.6.º] La entrada a bibliotecas, archivos, centros de documentación, museos, galerías de
arte, pinacotecas, salas cinematográficas, teatros, circos, festejos taurinos, conciertos y demás
espectáculos culturales en vivo va al 10 por ciento. -/
def tipoDeLaEntradaCultural (espectaculoCulturalEnVivo : Bool) : TipoImpositivo :=
  if espectaculoCulturalEnVivo then .reducido else .general

/-- [LIVA 91.Uno.2.6.º] Una sala cinematográfica va al 10 por ciento. -/
example : tipoDeLaEntradaCultural true = .reducido := by decide

/-- [LIVA 91.Uno.2.7.º] Los servicios del art. 20.Uno.8.º que no estén exentos ni vayan al 4 por ciento
del art. 91.Dos.2.3.º se gravan al 10 por ciento. -/
def tipoDeLosServiciosDelArt20Uno8 (vaAlSuperreducidoDelArt91DosDosTres : Bool) : TipoImpositivo :=
  if vaAlSuperreducidoDelArt91DosDosTres then .superreducido else .reducido

/-- [LIVA 91.Uno.2.7.º] Un servicio del art. 20.Uno.8.º no exento va al 10 por ciento. -/
example : tipoDeLosServiciosDelArt20Uno8 false = .reducido := by decide

/-- [LIVA 91.Uno.2.7.º] Si le corresponde el 4 por ciento del art. 91.Dos.2.3.º, se aplica el
superreducido. -/
example : tipoDeLosServiciosDelArt20Uno8 true = .superreducido := by decide

/-- [LIVA 91.Uno.2.8.º] Los espectáculos deportivos de carácter aficionado van al 10 por ciento. -/
def tipoDelEspectaculoDeportivo (caracterAficionado : Bool) : TipoImpositivo :=
  if caracterAficionado then .reducido else .general

/-- [LIVA 91.Uno.2.8.º] El espectáculo deportivo profesional no se acoge a este número. -/
example : tipoDelEspectaculoDeportivo false = .general := by decide

/-- [LIVA 91.Uno.2.9.º] Las exposiciones y ferias de carácter comercial van al 10 por ciento. -/
def tipoDeLaExposicionOFeria (caracterComercial : Bool) : TipoImpositivo :=
  if caracterComercial then .reducido else .general

/-- [LIVA 91.Uno.2.9.º] Una feria comercial va al 10 por ciento. -/
example : tipoDeLaExposicionOFeria true = .reducido := by decide

/-- [LIVA 91.Uno.2.10.º] Datos de la ejecución de obra de renovación o reparación en vivienda. -/
structure ObraDeRenovacion where
  /-- El destinatario es persona física que no actúa como empresario o profesional y usa la vivienda para
  su uso particular, es una comunidad de propietarios o se destina al arrendamiento como vivienda
  habitual. -/
  destinatarioAdmitido : Bool := true
  /-- La contraprestación se ha satisfecho por tarjeta de crédito o débito, transferencia, cheque
  nominativo o ingreso en cuenta. -/
  pagoPorMedioAdmitido : Bool := true
  /-- Años transcurridos desde que concluyó la construcción o rehabilitación de la vivienda. -/
  aniosDesdeLaConclusionDeLaObra : Nat := 2
  /-- Coste de los materiales aportados por quien ejecuta la obra. -/
  costeDeLosMateriales : Centimos := 0
  /-- Base imponible de la operación. -/
  baseImponibleDeLaOperacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 91.Uno.2.10.º.c)] ¿El coste de los materiales respeta el límite del 40 por ciento de la base
imponible? La base sobre la que se calcula depende del criterio
`materialesSeComputanEnLaBaseDelCuarenta`. -/
def cumpleElLimiteDeMateriales (o : ObraDeRenovacion) (c : Criterios := {}) : Bool :=
  if c.materialesSeComputanEnLaBaseDelCuarenta then
    o.costeDeLosMateriales * 100 ≤ o.baseImponibleDeLaOperacion * 40
  else
    o.costeDeLosMateriales * 100 ≤
      (o.baseImponibleDeLaOperacion - o.costeDeLosMateriales) * 40

/-- [LIVA 91.Uno.2.10.º] Tipo de la obra de renovación o reparación en vivienda: el 10 por ciento si el
destinatario es el admitido, el pago es por medio admitido, han transcurrido al menos dos años desde la
conclusión de la construcción o rehabilitación y el coste de los materiales no excede del 40 por ciento de
la base imponible. -/
def tipoDeLaObraDeRenovacion (o : ObraDeRenovacion) (c : Criterios := {}) : TipoImpositivo :=
  if o.destinatarioAdmitido && o.pagoPorMedioAdmitido && 2 ≤ o.aniosDesdeLaConclusionDeLaObra &&
      cumpleElLimiteDeMateriales o c then .reducido
  else .general

/-- [LIVA 91.Uno.2.10.º] Una obra de 10.000 euros con 3.500 euros de materiales, dos años después de
construida la vivienda y pagada por transferencia, va al 10 por ciento. -/
example :
    tipoDeLaObraDeRenovacion
      { costeDeLosMateriales := 350000, baseImponibleDeLaOperacion := 1000000 } = .reducido := by decide

/-- [LIVA 91.Uno.2.10.º.c)] La misma obra iría al 21 por ciento si los materiales se computasen sobre la
contraprestación sin ellos: 3.500 sobre 6.500 exceden del 40 por ciento. -/
example :
    tipoDeLaObraDeRenovacion
      { costeDeLosMateriales := 350000, baseImponibleDeLaOperacion := 1000000 }
      { materialesSeComputanEnLaBaseDelCuarenta := false } = .general := by decide

/-- [LIVA 91.Uno.2.10.º.c)] Con materiales por encima del 40 por ciento de la base, la obra va al tipo
general. -/
example :
    tipoDeLaObraDeRenovacion
      { costeDeLosMateriales := 500000, baseImponibleDeLaOperacion := 1000000 } = .general := by decide

/-- [LIVA 91.Uno.2.10.º.b)] Una vivienda construida hace un año no admite el tipo reducido de la
renovación. -/
example :
    tipoDeLaObraDeRenovacion
      { aniosDesdeLaConclusionDeLaObra := 1, costeDeLosMateriales := 0,
        baseImponibleDeLaOperacion := 1000000 } = .general := by decide

/-- [LIVA 91.Uno.2.10.º] El pago en efectivo impide el tipo reducido de la renovación. -/
example :
    tipoDeLaObraDeRenovacion
      { pagoPorMedioAdmitido := false, costeDeLosMateriales := 0,
        baseImponibleDeLaOperacion := 1000000 } = .general := by decide

/-- [LIVA 91.Uno.2.11.º] [LIVA 91.Dos.2.2.º] Los arrendamientos con opción de compra de viviendas —y de
viviendas de protección oficial de régimen especial o promoción pública— van al tipo que corresponda a la
vivienda. -/
def tipoDelArrendamientoConOpcionDeCompra (vivienda viviendaDeProteccionOficialDeRegimenEspecial :
    Bool) : TipoImpositivo :=
  if viviendaDeProteccionOficialDeRegimenEspecial then .superreducido
  else if vivienda then .reducido
  else .general

/-- [LIVA 91.Dos.2.2.º] El arrendamiento con opción de compra de una vivienda de protección oficial de
régimen especial va al 4 por ciento. -/
theorem la_opcion_de_compra_sobre_vpo_va_al_cuatro :
    tipoDelArrendamientoConOpcionDeCompra true true = .superreducido := rfl

/-- [LIVA 91.Uno.2.11.º] El de una vivienda libre va al 10 por ciento. -/
theorem la_opcion_de_compra_sobre_vivienda_libre_va_al_diez :
    tipoDelArrendamientoConOpcionDeCompra true false = .reducido := rfl

/-- [LIVA 91.Uno.2.12.º] La cesión de derechos de aprovechamiento por turno de edificios con al menos diez
alojamientos va al 10 por ciento. -/
def tipoDelAprovechamientoPorTurno (alMenosDiezAlojamientos : Bool) : TipoImpositivo :=
  if alMenosDiezAlojamientos then .reducido else .general

/-- [LIVA 91.Uno.2.12.º] Un complejo de diez alojamientos va al 10 por ciento. -/
example : tipoDelAprovechamientoPorTurno true = .reducido := by decide

/-- [LIVA 91.Uno.2.13.º] Los servicios de intérpretes, artistas, directores y técnicos que sean personas
físicas a productores de películas cinematográficas exhibibles en salas y a organizadores de obras
teatrales y musicales van al 10 por ciento. -/
def tipoDeLosArtistas (personaFisica aProductorDePeliculasOAOrganizadorDeObras : Bool) :
    TipoImpositivo :=
  if personaFisica && aProductorDePeliculasOAOrganizadorDeObras then .reducido else .general

/-- [LIVA 91.Uno.2.13.º] Un actor persona física contratado por una productora va al 10 por ciento. -/
example : tipoDeLosArtistas true true = .reducido := by decide

/-- [LIVA 91.Uno.2.13.º] El servicio de una sociedad de actores no se acoge a este número. -/
example : tipoDeLosArtistas false true = .general := by decide

/-! #### Art. 91.Uno.3. Las operaciones del tipo reducido -/

/-- [LIVA 91.Uno.3.1.º] Se consideran destinadas principalmente a viviendas las edificaciones en las que
al menos el 50 por ciento de la superficie construida se destina a esa utilización. -/
def seDestinaPrincipalmenteAViviendas (superficieConstruidaDeViviendas superficieConstruidaTotal : Nat) :
    Bool :=
  2 * superficieConstruidaDeViviendas ≥ superficieConstruidaTotal

/-- [LIVA 91.Uno.3.1.º] Exactamente el 50 por ciento de superficie ya es destino principal a
viviendas. -/
example : seDestinaPrincipalmenteAViviendas 500 1000 = true := by decide

/-- [LIVA 91.Uno.3.1.º] El 49 por ciento no basta. -/
example : seDestinaPrincipalmenteAViviendas 490 1000 = false := by decide

/-- [LIVA 91.Uno.3.1.º] Las ejecuciones de obra entre promotor y contratista para construir o
rehabilitar edificaciones destinadas principalmente a viviendas, incluidos locales, anejos, garajes e
instalaciones complementarias, van al 10 por ciento. -/
def tipoDeLaObraDelPromotor (destinadaPrincipalmenteAViviendas : Bool) : TipoImpositivo :=
  if destinadaPrincipalmenteAViviendas then .reducido else .general

/-- [LIVA 91.Uno.3.1.º] La obra del promotor destinada a viviendas va al 10 por ciento. -/
example : tipoDeLaObraDelPromotor true = .reducido := by decide

/-- [LIVA 91.Uno.3.2.º] Las ventas con instalación de armarios de cocina y de baño y de armarios
empotrados para esas edificaciones, contratadas directamente con el promotor, van al 10 por ciento. -/
def tipoDeLosArmariosInstalados (contratadosConElPromotor : Bool) : TipoImpositivo :=
  if contratadosConElPromotor then .reducido else .general

/-- [LIVA 91.Uno.3.2.º] Los armarios empotrados contratados con el promotor van al 10 por ciento. -/
example : tipoDeLosArmariosInstalados true = .reducido := by decide

/-- [LIVA 91.Uno.3.3.º] Las ejecuciones de obra contratadas por comunidades de propietarios para
construir garajes complementarios en elementos comunes van al 10 por ciento si las plazas a adjudicar a
cada propietario no exceden de dos. -/
def tipoDeLosGarajesComplementarios (plazasAAdjudicarACadaPropietario : Nat) : TipoImpositivo :=
  if plazasAAdjudicarACadaPropietario ≤ 2 then .reducido else .general

/-- [LIVA 91.Uno.3.3.º] Dos plazas por propietario van al 10 por ciento. -/
example : tipoDeLosGarajesComplementarios 2 = .reducido := by decide

/-- [LIVA 91.Uno.3.3.º] Tres plazas por propietario ya no. -/
example : tipoDeLosGarajesComplementarios 3 = .general := by decide

/-- [LIVA 91.Uno.4.º] Entregas e importaciones de objetos de arte, antigüedades y objetos de colección. -/
inductive ClaseDeObjetoDeArte where
  /-- Importación de objetos de arte, antigüedades y objetos de colección, cualquiera que sea el
  importador. -/
  | importacion
  /-- Entrega por sus autores o derechohabientes. -/
  | porSuAutorODerechohabiente
  /-- Entrega por empresario distinto de los revendedores del art. 136 con derecho a deducir íntegramente
  el impuesto soportado. -/
  | porEmpresarioConDeduccionIntegra
  /-- Entrega por un revendedor de objetos de arte del art. 136. -/
  | porRevendedorDeObjetosDeArte
  /-- Cualquier otra entrega. -/
  | otraEntrega
  deriving Repr, DecidableEq

/-- [LIVA 91.Uno.4.º] Tipo de la entrega o importación del objeto de arte: el 10 por ciento en los tres
supuestos del precepto y el general en las demás. -/
def tipoDelObjetoDeArte : ClaseDeObjetoDeArte → TipoImpositivo
  | .importacion => .reducido
  | .porSuAutorODerechohabiente => .reducido
  | .porEmpresarioConDeduccionIntegra => .reducido
  | .porRevendedorDeObjetosDeArte => .general
  | .otraEntrega => .general

/-- [LIVA 91.Uno.4.º] La importación de un objeto de arte va al 10 por ciento. -/
theorem la_importacion_de_objetos_de_arte_va_al_diez :
    tipoDelObjetoDeArte .importacion = .reducido := rfl

/-- [LIVA 91.Uno.4.º] La entrega por el propio autor va al 10 por ciento. -/
theorem la_entrega_del_autor_va_al_diez :
    tipoDelObjetoDeArte .porSuAutorODerechohabiente = .reducido := rfl

/-- [LIVA 91.Uno.4.º] La entrega por el revendedor de objetos de arte no se acoge al 10 por ciento de este
número: tributa por el régimen especial del art. 136. -/
theorem la_entrega_del_revendedor_no_va_al_diez_de_este_numero :
    tipoDelObjetoDeArte .porRevendedorDeObjetosDeArte = .general := rfl

/-- [LIVA 91.Uno.5.º] Las adquisiciones intracomunitarias de objetos de arte cuyo proveedor sea el autor,
su derechohabiente o un empresario con derecho a la deducción íntegra van al 10 por ciento. -/
def tipoDeLaAdquisicionDeObjetosDeArte (proveedorDeLosNumeros1o2DelApartadoUnoCuatro : Bool) :
    TipoImpositivo :=
  if proveedorDeLosNumeros1o2DelApartadoUnoCuatro then .reducido else .general

/-- [LIVA 91.Uno.5.º] La adquisición intracomunitaria de un objeto de arte comprado a su autor va al 10
por ciento. -/
example : tipoDeLaAdquisicionDeObjetosDeArte true = .reducido := by decide

/-! #### Art. 91.Dos.1. Los bienes del tipo superreducido -/

/-- [LIVA 91.Dos.1.1.º.c)] Tipos de leche producida por cualquier especie animal a los que se aplica el 4
por ciento. -/
inductive ClaseDeLeche where
  /-- Leche natural. -/
  | natural
  /-- Leche certificada. -/
  | certificada
  /-- Leche pasterizada. -/
  | pasterizada
  /-- Leche concentrada. -/
  | concentrada
  /-- Leche desnatada. -/
  | desnatada
  /-- Leche esterilizada. -/
  | esterilizada
  /-- Leche UHT. -/
  | uht
  /-- Leche evaporada. -/
  | evaporada
  /-- Leche en polvo. -/
  | enPolvo
  /-- Leche fermentada. -/
  | fermentada
  /-- Cualquier otro producto lácteo no comprendido en la letra c). -/
  | otroProductoLacteo
  deriving Repr, DecidableEq

/-- [LIVA 91.Dos.1.1.º.c)] Los diez tipos de leche del precepto van al 4 por ciento; los demás productos
lácteos, al 10 por ciento como alimentos. -/
def tipoDeLaLeche : ClaseDeLeche → TipoImpositivo
  | .otroProductoLacteo => .reducido
  | _ => .superreducido

/-- [LIVA 91.Dos.1.1.º.c)] La leche fermentada está en la lista del 4 por ciento. -/
theorem la_leche_fermentada_va_al_cuatro : tipoDeLaLeche .fermentada = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.c)] La leche en polvo va al 4 por ciento. -/
theorem la_leche_en_polvo_va_al_cuatro : tipoDeLaLeche .enPolvo = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.c)] Un producto lácteo fuera de la lista va al 10 por ciento. -/
theorem el_producto_lacteo_fuera_de_la_lista_va_al_diez :
    tipoDeLaLeche .otroProductoLacteo = .reducido := rfl

/-- [LIVA 91.Dos.1.1.º] Productos del tipo superreducido del número 1.º del apartado dos.1. -/
inductive ProductoSuperreducido where
  /-- Letra a): el pan común. -/
  | panComun
  /-- Letra a): la masa de pan común congelada destinada a la elaboración del pan común. -/
  | masaDePanComunCongelada
  /-- Letra a): el pan común congelado destinado a la elaboración del pan común. -/
  | panComunCongelado
  /-- Letra b): las harinas panificables. -/
  | harinasPanificables
  /-- Letra c): la leche, en cualquiera de sus clases. -/
  | leche (clase : ClaseDeLeche)
  /-- Letra d): los quesos. -/
  | queso
  /-- Letra e): los huevos. -/
  | huevos
  /-- Letra f): las frutas, verduras, hortalizas, legumbres, tubérculos y cereales que sean productos
  naturales. -/
  | frutasVerdurasHortalizasLegumbresTuberculosYCereales
  /-- Letra g): los aceites de oliva. -/
  | aceiteDeOliva
  /-- Cualquier otro producto alimentario, que va al 10 por ciento. -/
  | otroProductoAlimentario
  deriving Repr, DecidableEq

/-- [LIVA 91.Dos.1.1.º] Tipo de los productos del número 1.º: el 4 por ciento para los de la lista y el 10
por ciento para los demás alimentos. -/
def tipoDelProductoSuperreducido : ProductoSuperreducido → TipoImpositivo
  | .otroProductoAlimentario => .reducido
  | .leche clase => tipoDeLaLeche clase
  | _ => .superreducido

/-- [LIVA 91.Dos.1.1.º.a)] El pan común va al 4 por ciento. -/
theorem el_pan_comun_va_al_cuatro : tipoDelProductoSuperreducido .panComun = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.b)] Las harinas panificables van al 4 por ciento. -/
theorem las_harinas_panificables_van_al_cuatro :
    tipoDelProductoSuperreducido .harinasPanificables = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.d)] El queso va al 4 por ciento. -/
theorem el_queso_va_al_cuatro : tipoDelProductoSuperreducido .queso = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.e)] Los huevos van al 4 por ciento. -/
theorem los_huevos_van_al_cuatro : tipoDelProductoSuperreducido .huevos = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.f)] Las frutas y verduras naturales van al 4 por ciento. -/
theorem las_frutas_y_verduras_van_al_cuatro :
    tipoDelProductoSuperreducido .frutasVerdurasHortalizasLegumbresTuberculosYCereales =
      .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.g)] El aceite de oliva va al 4 por ciento en el texto consolidado de 2026. -/
theorem el_aceite_de_oliva_va_al_cuatro :
    tipoDelProductoSuperreducido .aceiteDeOliva = .superreducido := rfl

/-- [LIVA 91.Dos.1.1.º.c)] Un queso y una leche fermentada comparten el 4 por ciento. -/
example : tipoDelProductoSuperreducido (.leche .fermentada) = .superreducido := by decide

/-- [LIVA 91.Uno.1.1.º] Un producto alimentario fuera de la lista del 4 por ciento va al 10. -/
theorem el_alimento_fuera_de_la_lista_va_al_diez :
    tipoDelProductoSuperreducido .otroProductoAlimentario = .reducido := rfl

/-- [LIVA 91.Dos.1.1.º.g)] Clases de aceite a efectos del tipo. -/
inductive ClaseDeAceite where
  /-- Aceite de oliva. -/
  | deOliva
  /-- Aceite de semillas. -/
  | deSemillas
  /-- Otros aceites y grasas comestibles. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 91.Dos.1.1.º.g)] El aceite de oliva va al 4 por ciento; los demás aceites comestibles, al 10
como alimentos del art. 91.Uno.1.1.º. -/
def tipoDelAceite : ClaseDeAceite → TipoImpositivo
  | .deOliva => .superreducido
  | _ => .reducido

/-- [LIVA 91.Dos.1.1.º.g)] El aceite de oliva va al 4 por ciento y el de semillas al 10: solo el de oliva
está en la lista del superreducido. -/
theorem el_aceite_de_oliva_va_al_cuatro_y_el_de_semillas_al_diez :
    tipoDelAceite .deOliva = .superreducido ∧ tipoDelAceite .deSemillas = .reducido := by decide

/-- [LIVA 91.Dos.1.2.º] Datos de la publicación a efectos del tipo de libros, periódicos y revistas. -/
structure DatosDeLaPublicacion where
  /-- Es libro, periódico o revista, o elemento complementario entregado con ellos a precio único. -/
  esLibroPeriodicoORevista : Bool := true
  /-- Contiene única o fundamentalmente publicidad. -/
  contieneUnicamenteOFundamentalmentePublicidad : Bool := false
  /-- Consiste íntegra o predominantemente en contenidos de vídeo o música audible. -/
  consisteEnVideoOMusica : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 91.Dos.1.2.º] Tipo de los libros, periódicos y revistas: el 4 por ciento salvo que contengan
única o fundamentalmente publicidad o consistan íntegra o predominantemente en vídeo o música audible. -/
def tipoDeLaPublicacion (d : DatosDeLaPublicacion) : TipoImpositivo :=
  if d.esLibroPeriodicoORevista && !d.contieneUnicamenteOFundamentalmentePublicidad &&
      !d.consisteEnVideoOMusica then .superreducido
  else .general

/-- [LIVA 91.Dos.1.2.º] Un libro sin publicidad relevante va al 4 por ciento. -/
theorem el_libro_va_al_cuatro : tipoDeLaPublicacion {} = .superreducido := rfl

/-- [LIVA 91.Dos.1.2.º] Un libro que contiene fundamentalmente publicidad va al tipo general. -/
theorem el_libro_con_publicidad_excesiva_va_al_general :
    tipoDeLaPublicacion { contieneUnicamenteOFundamentalmentePublicidad := true } = .general := rfl

/-- [LIVA 91.Dos.1.2.º] Una publicación que consiste predominantemente en vídeo o música audible va al
tipo general. -/
theorem la_publicacion_de_video_o_musica_va_al_general :
    tipoDeLaPublicacion { consisteEnVideoOMusica := true } = .general := rfl

/-- [LIVA 91.Dos.1.2.º] Se entiende que la publicación contiene fundamentalmente publicidad cuando más
del 90 por ciento de los ingresos que proporciona a su editor proceden de ella. -/
def contieneFundamentalmentePublicidad (ingresosPorPublicidad ingresosTotales : Centimos) : Bool :=
  100 * ingresosPorPublicidad > 90 * ingresosTotales

/-- [LIVA 91.Dos.1.2.º] Con el 95 por ciento de los ingresos por publicidad, la publicación contiene
fundamentalmente publicidad. -/
example : contieneFundamentalmentePublicidad 9500 10000 = true := by decide

/-- [LIVA 91.Dos.1.2.º] Con el 90 por ciento exacto no se supera el umbral. -/
example : contieneFundamentalmentePublicidad 9000 10000 = false := by decide

/-- [LIVA 91.Dos.1.3.º] El medicamento de uso humano, con sus formas galénicas, fórmulas magistrales y
preparados oficinales, va al 4 por ciento: es la clase `.usoHumano` de `tipoDelProductoSanitario`. -/
theorem el_medicamento_de_uso_humano_es_el_superreducido :
    tipoDelProductoSanitario .usoHumano = .superreducido := rfl

/-- [LIVA 91.Dos.1.4.º] Grado de discapacidad mínimo del 33 por ciento para el tipo superreducido de los
vehículos. -/
def gradoDeDiscapacidadMinimo : PuntosBasicos := 3300

/-- [LIVA 91.Dos.1.4.º] Los vehículos para personas con movilidad reducida del anexo del Reglamento
General de Vehículos y las sillas de ruedas para uso exclusivo de personas con discapacidad van al 4 por
ciento. -/
def tipoDelVehiculo (figuraEnElAnexoDelReglamentoDeVehiculos esSillaDeRuedas : Bool)
    (gradoDeDiscapacidad : PuntosBasicos) : TipoImpositivo :=
  if esSillaDeRuedas || (figuraEnElAnexoDelReglamentoDeVehiculos &&
      gradoDeDiscapacidadMinimo ≤ gradoDeDiscapacidad) then .superreducido
  else .general

/-- [LIVA 91.Dos.1.4.º] Un vehículo del anexo para una persona con el 33 por ciento de discapacidad va al
4 por ciento. -/
example : tipoDelVehiculo true false 3300 = .superreducido := by decide

/-- [LIVA 91.Dos.1.4.º] Con el 32 por ciento de discapacidad no se alcanza el grado legal. -/
example : tipoDelVehiculo true false 3200 = .general := by decide

/-- [LIVA 91.Dos.1.4.º] Las sillas de ruedas van al 4 por ciento sin necesidad de acreditar grado. -/
example : tipoDelVehiculo false true 0 = .superreducido := by decide

/-- [LIVA 91.Dos.1.4.º] La aplicación del tipo superreducido a los autotaxis, autoturismos y vehículos
que transportan habitualmente a personas con discapacidad requiere el previo reconocimiento del derecho
del adquirente, que debe justificar el destino del vehículo. -/
def requiereReconocimientoPrevioDelDerecho (vehiculoAdaptadoParaTransportarPersonasConDiscapacidad :
    Bool) : Bool :=
  vehiculoAdaptadoParaTransportarPersonasConDiscapacidad

/-- [LIVA 91.Dos.1.4.º] Un autotaxi adaptado exige el reconocimiento previo del derecho. -/
theorem el_autotaxi_adaptado_exige_reconocimiento_previo :
    requiereReconocimientoPrevioDelDerecho true = true := rfl

/-- [LIVA 91.Dos.1.5.º] Las prótesis, ortesis e implantes internos para personas con discapacidad van al 4
por ciento. -/
def tipoDeLaProtesis (paraPersonaConDiscapacidad : Bool) : TipoImpositivo :=
  if paraPersonaConDiscapacidad then .superreducido else .general

/-- [LIVA 91.Dos.1.5.º] Una prótesis para persona con discapacidad va al 4 por ciento. -/
example : tipoDeLaProtesis true = .superreducido := by decide

/-- [LIVA 91.Dos.1.6.º] Regímenes de vivienda protegida. -/
inductive RegimenDeViviendaProtegida where
  /-- Vivienda calificada administrativamente como de protección oficial de régimen especial. -/
  | proteccionOficialDeRegimenEspecial
  /-- Vivienda de promoción pública. -/
  | promocionPublica
  /-- Vivienda protegida sujeta a calificación permanente o indefinida. -/
  | protegidaConCalificacionPermanenteOIndefinida
  /-- Vivienda libre. -/
  | viviendaLibre
  deriving Repr, DecidableEq

/-- [LIVA 91.Dos.1.6.º] [LIVA 91.Uno.1.7.º] Tipo de la entrega de la vivienda por su promotor: el 4 por
ciento para la protección oficial de régimen especial, la promoción pública y la protegida con calificación
permanente o indefinida; el 10 por ciento para la vivienda libre y el general si no la entrega el
promotor. -/
def tipoDeLaViviendaProtegida (regimen : RegimenDeViviendaProtegida) (entregadaPorSuPromotor : Bool) :
    TipoImpositivo :=
  if !entregadaPorSuPromotor then .general
  else
    match regimen with
    | .proteccionOficialDeRegimenEspecial => .superreducido
    | .promocionPublica => .superreducido
    | .protegidaConCalificacionPermanenteOIndefinida => .superreducido
    | .viviendaLibre => .reducido

/-- [LIVA 91.Dos.1.6.º] La vivienda de protección oficial de régimen especial entregada por su promotor va
al 4 por ciento. -/
theorem la_vpo_de_regimen_especial_va_al_cuatro :
    tipoDeLaViviendaProtegida .proteccionOficialDeRegimenEspecial true = .superreducido := rfl

/-- [LIVA 91.Dos.1.6.º] La vivienda protegida sujeta a calificación permanente o indefinida va al 4 por
ciento en el texto consolidado de 2026. -/
theorem la_vivienda_protegida_con_calificacion_permanente_va_al_cuatro :
    tipoDeLaViviendaProtegida .protegidaConCalificacionPermanenteOIndefinida true = .superreducido := rfl

/-- [LIVA 91.Uno.1.7.º] La vivienda libre entregada por su promotor va al 10 por ciento. -/
theorem la_vivienda_libre_va_al_diez :
    tipoDeLaViviendaProtegida .viviendaLibre true = .reducido := rfl

/-- [LIVA 91.Dos.1.6.º] La entrega de una vivienda protegida por quien no es su promotor no se acoge al
4 por ciento de este número. -/
theorem la_vpo_entregada_por_quien_no_es_promotor_no_va_al_cuatro :
    tipoDeLaViviendaProtegida .promocionPublica false = .general := rfl

/-- [LIVA 91.Dos.1.7.º] Las compresas, tampones, protegeslips, preservativos y demás anticonceptivos no
medicinales van al 4 por ciento. -/
def tipoDeLaHigieneFemeninaYLosAnticonceptivos (anticonceptivoNoMedicinal : Bool) : TipoImpositivo :=
  if anticonceptivoNoMedicinal then .superreducido else .general

/-- [LIVA 91.Dos.1.7.º] Un preservativo va al 4 por ciento. -/
example : tipoDeLaHigieneFemeninaYLosAnticonceptivos true = .superreducido := by decide

/-- [LIVA 91.Dos.1.7.º] Un anticonceptivo medicinal no se acoge a este número: va al 4 por ciento como
medicamento de uso humano. -/
example : tipoDeLaHigieneFemeninaYLosAnticonceptivos false = .general := by decide

/-! #### Art. 91.Dos.2. Los servicios del tipo superreducido -/

/-- [LIVA 91.Dos.2.1.º] Los servicios de reparación de los vehículos y sillas de ruedas del número 4.º y
los de adaptación de autotaxis y vehículos para personas con movilidad reducida van al 4 por ciento. -/
def tipoDeLaReparacionDeVehiculos (vehiculoDelNumeroCuatro sillaDeRuedas : Bool) : TipoImpositivo :=
  if vehiculoDelNumeroCuatro || sillaDeRuedas then .superreducido else .general

/-- [LIVA 91.Dos.2.1.º] La reparación de una silla de ruedas va al 4 por ciento. -/
example : tipoDeLaReparacionDeVehiculos false true = .superreducido := by decide

/-- [LIVA 91.Dos.2.1.º] La reparación de un turismo corriente va al tipo general. -/
example : tipoDeLaReparacionDeVehiculos false false = .general := by decide

/-- [LIVA 91.Dos.2.2.º] El arrendamiento con opción de compra de viviendas de protección oficial de
régimen especial o promoción pública va al 4 por ciento. -/
theorem la_opcion_de_compra_de_vpo_va_al_cuatro :
    tipoDelArrendamientoConOpcionDeCompra true true = .superreducido := rfl

/-- [LIVA 91.Dos.2.3.º] Los servicios de teleasistencia, ayuda a domicilio, centro de día y de noche y
atención residencial del art. 15.1 de la Ley 39/2006 van al 4 por ciento cuando se prestan en plazas
concertadas, mediante precios derivados de un concurso administrativo o como consecuencia de una
prestación económica vinculada que cubra más del 10 por ciento de su precio. -/
def tipoDeLosServiciosDeDependencia (plazaConcertada precioDeConcursoAdministrativo
    prestacionEconomicaQueCubreMasDelDiezPorCiento : Bool) : TipoImpositivo :=
  if plazaConcertada || precioDeConcursoAdministrativo || prestacionEconomicaQueCubreMasDelDiezPorCiento
  then .superreducido
  else .general

/-- [LIVA 91.Dos.2.3.º] La ayuda a domicilio en plaza concertada va al 4 por ciento. -/
theorem la_ayuda_a_domicilio_concertada_va_al_cuatro :
    tipoDeLosServiciosDeDependencia true false false = .superreducido := rfl

/-- [LIVA 91.Dos.2.3.º] El mismo servicio contratado libremente por el usuario va al tipo general. -/
theorem la_ayuda_a_domicilio_privada_va_al_general :
    tipoDeLosServiciosDeDependencia false false false = .general := rfl

/-! #### Art. 91.Tres. Ejecuciones de obra con resultado de bienes reducidos -/

/-- [LIVA 91.Tres] Las ejecuciones de obra que tengan como resultado inmediato la obtención de un bien a
cuya entrega se aplique el 10 o el 4 por ciento se gravan al tipo del bien, salvo las que tengan por
objeto la construcción o rehabilitación de viviendas de protección oficial de régimen especial o de
promoción pública del apartado uno.3, que se gravan al 10 por ciento. -/
def tipoDeLaEjecucionDeObraConResultadoDeBien (tipoDelBienResultante : TipoImpositivo)
    (esViviendaDeProteccionOficialDeRegimenEspecial : Bool) : TipoImpositivo :=
  if esViviendaDeProteccionOficialDeRegimenEspecial then .reducido else tipoDelBienResultante

/-- [LIVA 91.Tres] La ejecución de obra que obtiene un libro va al 4 por ciento del libro. -/
theorem la_ejecucion_de_obra_de_un_libro_va_al_cuatro :
    tipoDeLaEjecucionDeObraConResultadoDeBien .superreducido false = .superreducido := rfl

/-- [LIVA 91.Tres] La construcción de viviendas de protección oficial de régimen especial no va al 4 por
ciento del bien resultante: se queda en el 10 por ciento del apartado uno.3. -/
theorem la_obra_de_vpo_de_regimen_especial_va_al_diez :
    tipoDeLaEjecucionDeObraConResultadoDeBien .superreducido true = .reducido := rfl

/-! #### Art. 91.Cuatro. Entregas en concepto de donativos -/

/-- [LIVA 91.Cuatro] Las entregas de bienes en concepto de donativos a las entidades sin fines lucrativos
de la Ley 49/2002 destinadas por ellas a sus fines de interés general se gravan al 0 por ciento. -/
def tipoDelDonativo (entidadSinFinesLucrativosDeLaLey49_2002
    destinadoPorLaEntidadASusFinesDeInteresGeneral : Bool) : TipoImpositivo :=
  if entidadSinFinesLucrativosDeLaLey49_2002 && destinadoPorLaEntidadASusFinesDeInteresGeneral
  then .cero
  else .general

/-- [LIVA 91.Cuatro] El donativo a una entidad sin fines lucrativos destinado a sus fines de interés
general no genera cuota. -/
theorem el_donativo_a_una_fundacion_no_genera_cuota :
    tipoDelDonativo true true = .cero := rfl

/-- [LIVA 91.Cuatro] La entrega a una entidad sin fines lucrativos que no la destina a sus fines de
interés general tributa al tipo general. -/
theorem la_entrega_no_destinada_a_los_fines_va_al_general :
    tipoDelDonativo true false = .general := rfl

/-- [LIVA 91.Cuatro] Una entrega gratuita a quien no es entidad sin fines lucrativos de la Ley 49/2002 no
es donativo con tipo cero. -/
theorem la_entrega_a_quien_no_es_entidad_de_la_ley49_2002_va_al_general :
    tipoDelDonativo false true = .general := rfl

end LeyEspanola.IVA.BaseSujetosYTipos
