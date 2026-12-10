import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de Illes Balears, generadas por el pipeline de fichas

Texto: Decreto Legislativo 1/2014, de 6 de junio, texto refundido de las disposiciones legales de la Comunidad Autónoma de las Illes Balears en materia de tributos cedidos por el Estado (`BOE-A-2014-6925`), en la redacción de `fuentes/es/BOE-A-2014-6925.md`. Citas:
`[Illes Balears 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas de `pipeline/fichas/balears/`, que
ha extraído un modelo y han pasado las comprobaciones deterministas de `pipeline/validar.py` (cada
cifra está literalmente en el texto y cada apartado está en una ficha o en «No formalizado»). No se
edita a mano: se corrige la ficha y se regenera.

Formalizado: 42 deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con 569 casos comprobados por el kernel.

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/balears-manual.md`):
* [Illes Balears 3quater] `interesesHipotecaTipoVariableViviendaHabitual`: La cuantía no es un porcentaje, un importe fijo, una escala ni un tipo medio: es la diferencia entre los intereses abonados en 2026 y los abonados en 2025, es decir, una diferencia entre dos importes, con el solo tope de 400 euros por contribuyente. Solo se formaliza el tope y el límite de renta.

No formalizado:
- [Illes Balears 5.2] no formalizado: Solo regula la acreditación documental de la donación y la resolución de la consejería competente; no contiene cuantía ni límite comprobable, sus exigencias quedan recogidas como requisitos de la ficha del apartado 5.1.
- [Illes Balears 5quinquies.2] no formalizado: Solo impone la forma de acreditar la donación (certificado de la entidad beneficiaria); no contiene cuantía, base, tope ni límite de renta que se pueda formalizar como regla de cálculo.
- [Illes Balears 6.2] no formalizado: Solo regula la atribución entre cónyuges en tributación individual con derecho al mínimo por descendientes (cada uno se aplica íntegramente la deducción); no fija ni cuantía ni límite de renta, por lo que no hay regla de cuantía comprobable que formalizar.
- [Illes Balears 6ter.5] no formalizado: La regla exige sumar la mitad de la deducción que correspondería a cada progenitor según el número de hijos preexistente de cada uno; no es expresable con un importe único ni con un tope por unidad, porque el resultado es una suma de dos mitades calculadas con números de orden distintos.
- [Illes Balears 6ter.6] no formalizado: Regula la solicitud de abono anticipado de la deducción y su regularización, sin fijar cuantía ni límite comprobable.
- [Illes Balears 6ter.7] no formalizado: Establece la prioridad de aplicación frente a otras deducciones autonómicas y el abono del importe no deducido por insuficiencia de cuota; es una regla de aplicación que se integra con el resto de deducciones.
- [Illes Balears 6ter.9] no formalizado: Califica como prestación pública por nacimiento la renta imputable derivada de los apartados 6 y 7, a efectos del artículo 7.h) de la Ley 35/2006; no contiene regla de cuantía ni de límite.
- [Illes Balears 6quater.4] no formalizado: Regula cómo se reparte la deducción cuando el número de hijos de cada contribuyente da lugar a importes distintos (mitad de la deducción que corresponda a cada uno), y cómo se calcula en declaración conjunta sumando lo que correspondería a cada uno en individual; es una regla de reparto que depende de dos números de orden distintos a la vez y no una cuantía o un límite comprobable, por lo que queda fuera de las fichas y se recoge en dudas.
- [Illes Balears 6quater.6] no formalizado: Regula el orden de aplicación frente a otras deducciones autonómicas y la solicitud de abono de la parte no deducida por insuficiencia de cuota, con remisión a una orden de la consejería; no contiene cuantía ni límite de renta.
- [Illes Balears 6quater.9] no formalizado: Califica la renta imputable por el abono del apartado 6 como prestación pública por adopción a efectos del artículo 7.h) de la Ley 35/2006; es una calificación jurídica sin cuantía ni límite.
- [Illes Balears 6quinquies.6] no formalizado: Solo establece una incompatibilidad con otra deducción (la del artículo 6 bis de este texto refundido), sin cuantía ni condición de renta comprobable en la ficha.
- [Illes Balears 7.3] no formalizado: Regula la pérdida del beneficio fiscal por incumplimiento de los requisitos de las letras a), c), e) y f) del apartado 2 y la regularización mediante ingreso de la parte del impuesto no pagada más intereses de demora; no contiene cuantía, base ni límite de renta que se pueda expresar como regla comprobable.
- [Illes Balears 7ter.5] no formalizado: la reducción del 30 % (Mallorca) y el incremento del 30 % (Formentera) de los límites máximos dependen de la isla de destino efectivo, que no es uno de los datos que el catálogo de condiciones permite comprobar, y el texto no fija los importes resultantes; además el segundo párrafo ordena prorratear esos límites en función de los días de destino en cada isla, prorrateo que no cabe en la ficha (se recoge en requisitos y dudas).
-/

namespace LeyEspanola.Territorial.Fichas.IllesBalears

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. Las propone el árbitro del pipeline a partir de las dudas de cada ficha, y se aceptan solo si la lectura alternativa usa cifras del texto y cambia el importe. -/
structure Criterios where
  /-- [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4] `inversionesMejoraCalidadSostenibilidadVivienda`: El apartado 2 fija el máximo de 10.000 euros «por periodo impositivo» sin decir si ese tope se agota una sola vez por vivienda o inmueble cuando hay varios cotitulares, ni si debe prorratearse entre ellos. `true` = Los 10.000 euros son un tope único sobre la base de la deducción correspondiente a la vivienda, sin prorrateo, de modo que la inversión conjunta de todos los cotitulares se computa contra un solo límite de 10.000 euros. (adoptada por defecto); `false` = Los 10.000 euros son un tope por contribuyente y periodo impositivo, aplicable al importe que cada cotitular haya satisfecho realmente, sin que el límite se consuma por los demás titulares.
  Caso: Dos cotitulares de su vivienda habitual en Palma invierten 18.000 euros y paga 9.000 cada uno. Con la lectura de la ficha la base deducible total es 10.000 euros y la deducción conjunta 5.000 euros; con la lectura alternativa cada uno deduce el 50% de sus 9.000 euros, 4.500 cada uno, y la deducción total son 9.000 euros.
  Fuente: [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4]. -/
  limitePorContribuyenteYNoPorVivienda : Bool := true
  /-- [Illes Balears 4bis.1] [Illes Balears 4bis.2] [Illes Balears 4bis.3] `aprendizajeExtraescolarIdiomasExtranjeros`: El texto no dice si el prorrateo por partes iguales reduce también el tope de 110 euros por hijo o solo la base de gastos. `true` = El prorrateo alcanza a la deducción ya limitada, de modo que los 110 euros por hijo se reparten entre los padres y cada uno aplica como máximo 55 euros por hijo. (adoptada por defecto); `false` = El prorrateo solo reparte los importes destinados al aprendizaje, mientras que el tope de 110 euros por hijo se aplica íntegro en cada declaración.
  Caso: Matrimonio con dos hijos que tributa individualmente y gasta 2.000 euros por hijo: prorrateando el tope, cada cónyuge deduce 110 euros (55 por hijo); con el tope íntegro en cada declaración, cada cónyuge deduce 220 euros (110 por hijo).
  Fuente: [Illes Balears 4bis.1] [Illes Balears 4bis.2] [Illes Balears 4bis.3]. -/
  prorrateoDelTopePorHijoEntreLosPadres : Bool := true
  /-- [Illes Balears 4quater.2] [Illes Balears 4quater.4] `gastosPrimerArrendamientoVivienda`: El texto no aclara si el arrendamiento al Instituto Balear de la Vivienda para subarrendamiento en Alquiler Seguro queda dentro del tope de 1.800 euros. `true` = Se aplica el tope general de 1.500 euros porque la ficha no puede expresar el colectivo del tope elevado. (adoptada por defecto); `false` = Se aplica el tope de 1.800 euros cuando la vivienda se arrienda al Instituto Balear de la Vivienda para subarrendamiento en Alquiler Seguro.
  Caso: Con 4.000 euros de gastos, el 50 % son 2.000 euros: la ficha limita la deducción a 1.500 euros y la lectura alternativa a 1.800 euros.
  Fuente: [Illes Balears 4quater.2] [Illes Balears 4quater.4]. -/
  topeElevadoAlquilerAdministracion : Bool := true
  /-- [Illes Balears 4quater.3] [Illes Balears 4quater.4] `renovacionArrendamientoSinIncrementoRenta`: El texto manda aplicar «la parte proporcional correspondiente al periodo impositivo» pero no dice si esa parte se mide en días o en meses del ejercicio. `true` = La ficha no reduce el tope en ningún caso: mantiene el máximo anual íntegro de 800 € por vivienda (se_prorratea: false). (adoptada por defecto); `false` = El tope de 800 € por vivienda se reduce a la parte proporcional del periodo impositivo, calculada por días transcurridos desde la renovación (por meses daría una cifra distinta).
  Caso: Renovación firmada el 1 de octubre con 3.000 € de rendimiento neto: sin prorrateo la deducción es 800 € (el 50 % son 1.500 €, topados); prorrateando por días son 201,64 € (92/365 de 800 €) y prorrateando por meses 200 € (3/12 de 800 €).
  Fuente: [Illes Balears 4quater.3] [Illes Balears 4quater.4]. -/
  prorrateoDeLaParteProporcionalAlPeriodoImpositivo : Bool := true
  /-- [Illes Balears 4quinquies.1] [Illes Balears 4quinquies.2] `alquilerPorTrasladoTemporalOtraIsla`: El texto fija el máximo de 440 euros anuales sin decir si ese tope es por cada contribuyente que traslada su residencia o por el conjunto de la declaración conjunta. `true` = El apartado 2 extiende la deducción, con su tope de 440 euros, a cada cónyuge que traslada su residencia, de modo que en conjunta el límite se multiplica por el número de contribuyentes que cumplen los requisitos. (adoptada por defecto); `false` = El apartado 2 solo aclara que cada cónyuge puede acceder a la deducción, pero el máximo de 440 euros anuales opera una sola vez sobre el conjunto de la tributación conjunta.
  Caso: Matrimonio en tributación conjunta en el que ambos cónyuges trasladan su residencia y pagan 4.000 euros de alquiler en total: el 15 % son 600 euros. Con la lectura adoptada el tope se aplica a cada uno y la deducción es de 880 euros (440 + 440); con la alternativa el tope se aplica una sola vez y la deducción queda en 440 euros.
  Fuente: [Illes Balears 4quinquies.1] [Illes Balears 4quinquies.2]. -/
  topeAnualPorContribuyenteOTopeUnicoEnTributacionConjunta : Bool := true
  /-- [Illes Balears 4sexties.1] [Illes Balears 4sexties.2] [Illes Balears 4sexties.3] `propietarioInmuebleOcupadoIlegalmente`: El texto no dice si el 40 % y el tope de 500 euros se aplican una sola vez al contribuyente o a cada inmueble ocupado ilegalmente. `true` = El 40 % y el límite de 500 euros operan una sola vez sobre el conjunto de gastos del contribuyente en el ejercicio. (adoptada por defecto); `false` = El 40 % y el límite de 500 euros operan separadamente sobre los gastos de cada inmueble ocupado ilegalmente.
  Caso: Dos inmuebles ocupados con 3.000 euros de gastos deducibles en cada uno: la ficha aplica el 40 % al total (2.400 euros) y topa en 500 euros; la lectura por inmueble daría 500 euros por cada uno, es decir, 1.000 euros.
  Fuente: [Illes Balears 4sexties.1] [Illes Balears 4sexties.2] [Illes Balears 4sexties.3]. -/
  limiteUnicoPorContribuyente : Bool := true
  /-- [Illes Balears 5bis.1] [Illes Balears 5bis.2] [Illes Balears 5bis.3] `donacionesMecenazgoCultural`: El apartado 2 ordena prorratear «esta deducción» cuando la cesión de uso o el comodato dura menos de un año, pero no dice si el prorrateo se aplica a la base de la donación o a la deducción ya calculada con su tope de 660 euros. `true` = No se prorratea: la deducción es el 15 % de la cuantía valorada de la donación o cesión, con el límite de 660 euros por ejercicio. (adoptada por defecto); `false` = Se prorratea la deducción en función de los días del periodo anual, de modo que con 100 días de comodato solo resulta deducible la parte proporcional de los 660 euros de límite.
  Caso: Comodato de 100 días valorado en 4.400 euros: el 15 % son 660 euros, justo el tope. Sin prorratear se deducen 660 euros; prorrateando el tope por los días del periodo anual (660 × 100/365) solo se deducen 180,82 euros.
  Fuente: [Illes Balears 5bis.1] [Illes Balears 5bis.2] [Illes Balears 5bis.3]. -/
  prorrateoDeduccionPorDias : Bool := true
  /-- [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3] `mecenazgoDeportivo`: El texto no dice si el prorrateo por días de la cesión de uso o comodato inferior a un año alcanza también al límite de 660 euros o solo a la cuantía deducible. `true` = El límite de 660 euros por ejercicio queda intacto y el prorrateo por días se aplica únicamente a la cuantía deducible, que después se topa a 660 euros. (adoptada por defecto); `false` = El límite de 660 euros se entiende referido a un período anual completo y se prorratea también en función del número de días, de modo que el tope efectivo se reduce proporcionalmente.
  Caso: Comodato de seis meses valorado en 20.000 euros: el 15% son 3.000 euros, prorrateados por 183 días quedan 1.504 euros; con el tope intacto se deducen 660 euros y con el tope prorrateado unos 330 euros.
  Fuente: [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3]. -/
  topeProrrateadoPorDias : Bool := true
  /-- [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3] `mecenazgoDeportivo`: El texto no precisa si los 660 euros por ejercicio son un límite único para el conjunto de donaciones, cesiones y convenios o un límite aplicable a cada una de esas operaciones. `true` = Los 660 euros por ejercicio constituyen un límite único y conjunto para el total de donaciones, cesiones de uso, comodatos y convenios de colaboración. (adoptada por defecto); `false` = Los 660 euros por ejercicio operan de forma separada para cada tipo de operación, de modo que donación, cesión o comodato y convenio de colaboración tienen cada uno su propio límite.
  Caso: Donación de 5.000 euros y convenio de colaboración de 5.000 euros en el mismo ejercicio: con el tope único se deducen 660 euros; con un tope por operación se deducen 1.320 euros (15% de cada 5.000 son 750 euros, topados a 660 en cada caso).
  Fuente: [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3]. -/
  topePorOperacion : Bool := true
  /-- [Illes Balears 5sexties.1] [Illes Balears 5sexties.2] `donacionesUcrania`: El texto fija «el límite de 150 euros» sin decir si es un tope único por declaración o un tope por contribuyente cuando la tributación es conjunta. `true` = El límite de 150 euros es único para la declaración, también en tributación conjunta, porque el precepto lo enuncia en singular sobre la deducción y no por contribuyente. (adoptada por defecto); `false` = El límite de 150 euros se aplica a cada contribuyente que dona, de modo que en tributación conjunta cada cónyuge tiene su propio tope de 150 euros.
  Caso: Matrimonio en tributación conjunta en el que cada cónyuge dona 300 euros a una entidad de la Ley 49/2002: el 50 % de los 600 euros donados son 300 euros, pero con el límite único por declaración la deducción se queda en 150 euros; con un tope por contribuyente serían 300 euros (150 por cada cónyuge).
  Fuente: [Illes Balears 5sexties.1] [Illes Balears 5sexties.2]. -/
  limiteUnicoPorDeclaracion : Bool := true
  /-- [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5] `gastosAscendientesMayores65ODiscapacidad`: El apartado 1 fija «un límite de 660 euros» sin decir si ese tope es uno solo por declarante o se aplica a la deducción de cada persona (el contribuyente o cada ascendiente) por la que se satisfacen los gastos. `true` = El tope de 660 euros es por cada persona por la que se satisfacen los gastos, de modo que se suma un tope por el contribuyente y otro por cada ascendiente a cargo. (adoptada por defecto); `false` = El tope de 660 euros es único para toda la deducción del contribuyente, cualquiera que sea el número de personas por las que satisface gastos.
  Caso: Dos ascendientes a cargo con 2.000 euros de gastos cada uno: el 40 % son 800 euros por cada uno. Con tope por persona la deducción es 660 + 660 = 1.320 euros; con tope único por contribuyente son 660 euros.
  Fuente: [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5]. -/
  limite660UnicoOporPersona : Bool := true
  /-- [Illes Balears 7.1] [Illes Balears 7.2] `inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades`: El texto exige que la sociedad esté «participada por centros de investigación o universidades», pero no fija qué porcentaje mínimo de participación de esos centros o universidades en el capital da acceso al tipo incrementado del 50 %. `true` = Basta con que exista cualquier participación de un centro de investigación o de una universidad en la sociedad, sin mínimo cuantificado, para aplicar el 50 % con tope de 12.000 euros por ejercicio y contribuyente. (adoptada por defecto); `false` = Se exige una participación significativa del centro o universidad (no cuantificada en el texto), de modo que una participación meramente simbólica como el 5 % no abre el tipo incrementado y se aplica el régimen general del 30 % con tope de 6.000 euros por ejercicio.
  Caso: Inversión de 20.000 euros en una sociedad cuyo 5 % del capital pertenece a una universidad pública: con la lectura adoptada la deducción es el 50 % de 20.000 = 10.000 euros (cabe en el tope de 12.000); con la alternativa es el 30 % de 20.000 = 6.000 euros, que además agota el tope de 6.000.
  Fuente: [Illes Balears 7.1] [Illes Balears 7.2]. -/
  sinMinimoDeParticipacionDelCentroOUniversidad : Bool := true

/-- [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4] Inversiones en mejora de la calidad y sostenibilidad de la vivienda.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las inversiones deben realizarse en un inmueble situado en las Illes Balears.
* El inmueble debe constituir o vaya a constituir la vivienda habitual del contribuyente o de un arrendatario que tenga suscrito con el contribuyente un contrato de alquiler sometido a la legislación de arrendamientos urbanos.
* Las inversiones deben ser de instalación de equipos de generación o que permitan utilizar energías renovables que reduzcan el consumo de energía convencional térmica o eléctrica del edificio, o de mejora de las instalaciones de suministro e instalación de mecanismos que favorezcan el ahorro de agua, redes de saneamiento separativas y sistemas de reutilización de aguas grises y pluviales o de reducción del volumen de vertido al alcantarillado.
* La inversión debe mejorar como mínimo en un nivel la calificación de la eficiencia energética de la vivienda habitual.
* Deben registrarse los certificados de eficiencia energética de la vivienda conforme al Real decreto 235/2013, antes y después de realizar las inversiones.
* La base de la deducción es el importe realmente satisfecho por el contribuyente para realizar las inversiones.
* Si el contribuyente es el arrendador de la vivienda, la duración del contrato de arrendamiento con un mismo arrendatario debe ser igual o superior a un año.
* Si el contribuyente es el arrendador, debe haberse constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994 a favor del Instituto Balear de la Vivienda.
* Si el contribuyente es el arrendador, debe declarar el rendimiento de las rentas del arrendamiento como rendimientos del capital inmobiliario.
* Si el contribuyente es el arrendador, no debe repercutir en el arrendatario el coste de las inversiones.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 50% del importe de las inversiones que mejoren la calidad y la sostenibilidad de las viviendas»
* `cuantia.base_maxima`: «con un límite máximo de 10.000 euros por periodo impositivo»
* `limite_renta.individual`: «la base imponible total del contribuyente no podrá superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «ni el importe de 52.800 euros en el caso de tributación conjunta» -/
def inversionesMejoraCalidadSostenibilidadVivienda (c : Criterios := {}) : Ficha :=
  match c.limitePorContribuyenteYNoPorVivienda with
  | true =>
    { cuantia := .porcentual { porcentajePB := 5000, baseMaxima := some (euros 10000) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 10000) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : (inversionesMejoraCalidadSostenibilidadVivienda { limitePorContribuyenteYNoPorVivienda := false }).importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 10000 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 5000 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 5000 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : inversionesMejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 3bis.1] [Illes Balears 3bis.2] Alquiler de vivienda habitual en Illes Balears.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad menor que 36 o edad mayor que 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser arrendatario de una vivienda habitual situada en el territorio de las Illes Balears.
* La vivienda arrendada debe estar ocupada efectivamente por el contribuyente.
* La duración del contrato de arrendamiento debe ser igual o superior a un año.
* Durante al menos la mitad del periodo impositivo, ni el contribuyente ni ninguno de los miembros de su unidad familiar pueden ser titulares del pleno dominio o de un derecho real de uso o disfrute de otra vivienda distante a menos de 70 quilómetros de la vivienda arrendada, salvo que la otra vivienda esté ubicada fuera de las Illes Balears o en otra isla, o que genere rendimientos del capital inmobiliario para el contribuyente o su unidad familiar en el mismo periodo impositivo.
* El contribuyente no puede tener derecho en el mismo periodo impositivo a ninguna deducción por inversión en vivienda habitual.
* Si el contribuyente es mayor de sesenta y cinco años, no debe ejercer ninguna actividad laboral o profesional.
* En tributación conjunta solo pueden aplicar la deducción los contribuyentes integrados en la unidad familiar que cumplan las condiciones, y por el importe de las cuantías efectivamente satisfechas por ellos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de los importes satisfechos»
* `cuantia.tope_individual`: «con un máximo de 530 euros anuales»
* `condiciones[0][0].valor`: «menores de treinta y seis años»
* `condiciones[0][1].valor`: «mayores de sesenta y cinco años»
* `limite_renta.individual`: «33.000 euros en el de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»

Duda: El texto no aclara si el máximo de 530 euros anuales se aplica a cada contribuyente con derecho o al conjunto de la unidad familiar en tributación conjunta.
Caso: Matrimonio en tributación conjunta, ambos menores de 36 años y arrendatarios de la misma vivienda, que satisfacen 8.000 euros de alquiler: con tope por contribuyente la deducción sería 1.060 euros; con tope único de unidad, 530 euros.
Fuente: [Illes Balears 3bis.1] [Illes Balears 3bis.2]. -/
def arrendamientoViviendaHabitual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 530) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    condiciones := [[{ dato := .edad, comparacion := .menorQue, valor := 36 }, { dato := .edad, comparacion := .mayorQue, valor := 65 }]] }

example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 36, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 66, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 65, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 530 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3bis.2] [Illes Balears 3bis.3] Alquiler de vivienda habitual para jóvenes, personas con discapacidad, familias numerosas y monoparentales y autónomos.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad menor que 30 o grado discapacidad al menos 33 o familia numerosa o monoparental

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +30 % si familia numerosa especial
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben cumplirse los requisitos del apartado 1 de este artículo y respetarse los límites de renta del apartado 2.
* También queda incluido quien tenga derecho al mínimo por discapacidad de ascendientes o descendientes en el impuesto sobre la renta de las personas físicas.
* También queda incluido el trabajador autónomo dado de alta en el régimen especial de trabajadores autónomos o por cuenta propia de la Seguridad Social que proceda durante un mínimo de 183 días a lo largo del periodo impositivo.
* La familia numerosa y la familia monoparental son las definidas en los artículos 6 y 7.7 de la Ley 8/2018, de 31 de julio.
* En tributación conjunta solo pueden aplicar la deducción los contribuyentes integrados en la unidad familiar que cumplan las condiciones, y por el importe de las cuantías efectivamente satisfechas por ellos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 20 % de los importes satisfechos»
* `cuantia.tope_individual`: «con un máximo de 650 euros anuales»
* `condiciones[0][0].valor`: «Cuando el contribuyente sea menor de treinta años»
* `condiciones[0][1].valor`: «grado de discapacidad igual o superior al 33 %»
* `limite_renta.individual`: «33.000 euros en el de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, en un 30 %»
* `limite_renta.incrementos[1].aumento_porcentaje`: «los límites de renta a que se refiere el apartado 2 de este artículo se incrementarán en un 20 %»

Duda: El texto no precisa si el incremento del 30 % de las familias numerosas de categoría especial se suma al 20 % o lo sustituye.
Caso: Familia numerosa de categoría especial con base imponible de 38.000 euros en tributación individual: si el 30 % sustituye al 20 %, el límite es 42.900 euros y hay derecho; si se acumulan (50 %), el límite es 49.500 euros, también con derecho, pero el resultado difiere en el cálculo del margen.
Fuente: [Illes Balears 3bis.2] [Illes Balears 3bis.3].

Duda: El texto no fija el grado de discapacidad exigido para el supuesto de tener derecho al mínimo por discapacidad de ascendientes o descendientes, ni a quién debe referirse ese mínimo.
Caso: Contribuyente de 40 años sin grado de discapacidad reconocido propio pero con un descendiente con discapacidad del 20 %: no se puede determinar con el texto si entra en la deducción del 20 %.
Fuente: [Illes Balears 3bis.2] [Illes Balears 3bis.3]. -/
def arrendamientoViviendaHabitualColectivosEspecificos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 650) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }], porcentajePB := 13000 }, { si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    condiciones := [[{ dato := .edad, comparacion := .menorQue, valor := 30 }, { dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }, { dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }]] }

example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 30, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 30, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 30, gradoDiscapacidad := 32, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 30, gradoDiscapacidad := 32, monoparental := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 650 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivosEspecificos.importe { edad := 29, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 3ter] Subvenciones por emergencias de protección civil.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general rendimientos correspondientes a subvenciones o ayudas públicas.
* La subvención o ayuda debe haber sido otorgada por la comunidad autónoma de las Illes Balears.
* La subvención o ayuda debe otorgarse por razón de daños que tengan causa en emergencias declaradas por el Consejo de Ministros como zonas afectadas gravemente por una emergencia de protección civil, de acuerdo con el artículo 23 de la Ley 17/2015, de 9 de julio, del Sistema Nacional de Protección Civil.
* El importe de la subvención debe estar incorporado a la base liquidable.

Duda: El texto dice «tipo mediano de gravamen» y no aclara si se refiere al tipo medio de gravamen, a la mediana de los tipos de la escala o a otra magnitud, ni si ese tipo es solo el autonómico.
Caso: Un contribuyente con base liquidable general de 40.000 euros en el que el tipo medio efectivo y la mediana de los tipos de la escala autonómica dan resultados distintos: la deducción cambia según la lectura.
Fuente: [Illes Balears 3ter]. -/
def subvencionesEmergenciasProteccionCivil : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3quinquies.1] [Illes Balears 3quinquies.2] Subvenciones para paliar el impacto de la guerra en Oriente Medio.

Solo para los ejercicios 2026: fuera de ellos no se aplica (la ficha no lo comprueba).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La subvención o ayuda debe haber sido otorgada por la Comunidad Autónoma de las Illes Balears.
* La subvención o ayuda debe tener por objeto paliar el impacto provocado por la guerra en Oriente Medio.
* La subvención o ayuda debe corresponder al año 2026.
* El contribuyente debe integrar el importe de la subvención o ayuda en la base imponible general del IRPF.
* Si la subvención forma parte de los rendimientos de actividades económicas, la deducción se calcula sobre la parte proporcional del rendimiento neto reducido que corresponda a la ayuda o subvención respecto del total de ingresos íntegros.
* La deducción se aplica sobre el tipo medio de gravamen autonómico, no sobre el tipo medio estatal.

Cifras y su texto literal:
* `ejercicios`: «durante el año 2026»

Duda: El texto no aclara si la deducción se aplica en el ejercicio en que se concede la ayuda o en el ejercicio en que su importe se integra en la base imponible.
Caso: Ayuda concedida en diciembre de 2026 e integrada en la base imponible general de la declaración de 2027: el texto no permite decidir en cuál de los dos ejercicios se deduce.
Fuente: [Illes Balears 3quinquies.1] [Illes Balears 3quinquies.2]. -/
def subvencionesGuerraOrienteMedio : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesGuerraOrienteMedio.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesGuerraOrienteMedio.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3sexties] Deducción por ayudas públicas a afectados por la talidomida.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general del IRPF el importe correspondiente a la ayuda pública.
* La ayuda pública debe estar destinada a las personas afectadas por la talidomida en España durante el periodo 1950-1985.
* La deducción se aplica en la cuota íntegra autonómica.

Duda: El texto no aclara a qué importe se aplica el tipo medio: dice «al importe de la ayuda pública a la base liquidable», sin determinar si la base es el importe de la ayuda o la base liquidable del contribuyente.
Caso: Contribuyente con una ayuda de 6.000 euros y una base liquidable general de 40.000 euros: aplicar el tipo medio a 6.000 euros o a 40.000 euros da resultados muy distintos.
Fuente: [Illes Balears 3sexties].

Duda: El texto no precisa si el tipo medio de gravamen es el autonómico o el tipo medio resultante de la suma de la escala estatal y la autonómica.
Caso: Con el mismo importe de ayuda, el tipo medio autonómico y el tipo medio total difieren, y la deducción cambia según cuál se use.
Fuente: [Illes Balears 3sexties]. -/
def talidomida : Ficha :=
  { cuantia := .tipoMedio none }

example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : talidomida.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 4.1] [Illes Balears 4.2] [Illes Balears 4.3] Gastos en libros de texto.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +30 % si familia numerosa especial
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Solo se computan los hijos que den derecho al mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo debe cursar el segundo ciclo de educación infantil, la educación primaria, la educación secundaria obligatoria, el bachillerato o un ciclo formativo de formación profesional específica.
* El gasto debe justificarse con facturas o documentos equivalentes, que han de mantenerse a disposición de la administración tributaria.
* El prorrateo por partes iguales entre ambos padres solo se aplica si los hijos conviven con los dos y estos optan por la tributación individual.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 100% de los importes destinados a estos gastos por cada hijo que curse estos estudios»
* `cuantia.tope_por_unidad`: «hasta el límite máximo de 220 euros por hijo»
* `limite_renta.individual`: «la base imponible total no supere el importe de 52.800 euros en el caso de tributación conjunta y de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «la base imponible total no supere el importe de 52.800 euros en el caso de tributación conjunta y de 33.000 euros en el caso de tributación individual»
* `limite_renta.incrementos[0].aumento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, en un 30%»
* `limite_renta.incrementos[1].aumento_porcentaje`: «los límites de renta a que se refiere el apartado 3 de este artículo se incrementarán en un 20%» -/
def librosDeTexto : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topePorUnidad := some (euros 220) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }], porcentajePB := 13000 }, { si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : librosDeTexto.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : librosDeTexto.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 220 := by decide
example : librosDeTexto.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : librosDeTexto.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 220 := by decide
example : librosDeTexto.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : librosDeTexto.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 220 := by decide
example : librosDeTexto.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : librosDeTexto.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 440 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 660 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 220 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTexto.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 110 := by decide

/-- [Illes Balears 4.1] [Illes Balears 4.2] [Illes Balears 4.3] [Illes Balears 4.4] Gastos en libros de texto, límite incrementado.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad menor que 30 o grado discapacidad al menos 33 o familia numerosa o monoparental

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +30 % si familia numerosa especial
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La edad y la discapacidad son las del propio contribuyente.
* Alternativamente a las condiciones recogidas, también da derecho al límite de 350 euros tener derecho al mínimo por discapacidad de ascendientes o descendientes en el impuesto sobre la renta de las personas físicas.
* Alternativamente, ser trabajador autónomo de alta en el régimen especial de trabajadores autónomos o por cuenta propia de la Seguridad Social con un mínimo de 183 días a lo largo del periodo impositivo.
* La familia numerosa y la monoparental se entienden en los términos de los artículos 6 y 7.7 de la Ley 8/2018, de 31 de julio, y en el caso de familia numerosa el contribuyente ha de ser el padre, la madre o los padres que convivan con los hijos sometidos a la patria potestad.
* Solo se computan los hijos que den derecho al mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El gasto debe justificarse con facturas o documentos equivalentes, que han de mantenerse a disposición de la administración tributaria.
* El prorrateo por partes iguales entre ambos padres solo se aplica si los hijos conviven con los dos y estos optan por la tributación individual.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 100% de los importes destinados a estos gastos por cada hijo que curse estos estudios»
* `cuantia.tope_por_unidad`: «el límite máximo a que hace referencia el apartado 1 de este artículo será de 350 euros por hijo»
* `limite_renta.individual`: «la base imponible total no supere el importe de 52.800 euros en el caso de tributación conjunta y de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «la base imponible total no supere el importe de 52.800 euros en el caso de tributación conjunta y de 33.000 euros en el caso de tributación individual»
* `limite_renta.incrementos[0].aumento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, en un 30%»
* `limite_renta.incrementos[1].aumento_porcentaje`: «los límites de renta a que se refiere el apartado 3 de este artículo se incrementarán en un 20%»
* `condiciones[0][0].valor`: «Cuando el contribuyente sea menor de 30 años»
* `condiciones[0][1].valor`: «tenga reconocido un grado de discapacidad igual o superior al 33%»

Duda: El apartado 4 enumera en alternativa supuestos que no se pueden expresar con los datos disponibles (tener derecho al mínimo por discapacidad de ascendientes o descendientes y ser autónomo con 183 días de alta), de modo que quedan en requisitos y pueden leerse como acumulativos en lugar de alternativos.
Caso: Contribuyente de 40 años, sin discapacidad ni familia numerosa, autónomo de alta 200 días: el texto le da el límite de 350 euros, pero la ficha solo lo reconoce si se interpreta la lista de requisitos como alternativa.
Fuente: [Illes Balears 4.1] [Illes Balears 4.2] [Illes Balears 4.3] [Illes Balears 4.4]. -/
def librosDeTextoLimiteIncrementado : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topePorUnidad := some (euros 350) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }], porcentajePB := 13000 }, { si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true
    condiciones := [[{ dato := .edad, comparacion := .menorQue, valor := 30 }, { dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }, { dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }]] }

example : librosDeTextoLimiteIncrementado.importe { edad := 29, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 30, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 30, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 30, gradoDiscapacidad := 32, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 30, gradoDiscapacidad := 32, monoparental := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 700 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1050 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : librosDeTextoLimiteIncrementado.importe { edad := 29, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 175 := by decide

/-- [Illes Balears 4bis.1] [Illes Balears 4bis.2] [Illes Balears 4bis.3] Gastos en el aprendizaje extraescolar de idiomas extranjeros.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben destinarse al aprendizaje extraescolar de idiomas extranjeros.
* Solo se tienen en cuenta los hijos que cursen los estudios a que se refiere el artículo 4 de esta norma.
* Solo se tienen en cuenta los hijos que, a su vez, den derecho al mínimo por descendientes regulado en el artículo 58 de la Ley 35/2006.
* La aplicación de la deducción exige justificación documental mediante las facturas o los documentos equivalentes correspondientes, que deben mantenerse a disposición de la administración tributaria.
* El prorrateo por partes iguales entre los padres procede cuando los hijos conviven con ambos y estos optan por la tributación individual.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 15 % de los importes destinados a dicho aprendizaje»
* `cuantia.tope_por_unidad`: «con el límite de 110 euros por hijo»
* `limite_renta.individual`: «de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»

Duda: El texto no dice si el límite de 110 euros es por hijo en cada declaración cuando la unidad familiar tributa conjuntamente con varios hijos.
Caso: Tributación conjunta con tres hijos: ¿el tope es de 330 euros (110 por cada hijo) o de 110 euros en total?
Fuente: [Illes Balears 4bis.1] [Illes Balears 4bis.2] [Illes Balears 4bis.3]. -/
def aprendizajeExtraescolarIdiomasExtranjeros (c : Criterios := {}) : Ficha :=
  match c.prorrateoDelTopePorHijoEntreLosPadres with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 110) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
      seProrratea := true }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 110) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : (aprendizajeExtraescolarIdiomasExtranjeros { prorrateoDelTopePorHijoEntreLosPadres := false }).importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 55 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 220 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 330 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : aprendizajeExtraescolarIdiomasExtranjeros.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 55 := by decide

/-- [Illes Balears 4ter.1] [Illes Balears 4ter.2] [Illes Balears 4ter.3] Estudios superiores fuera de la isla de residencia.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El descendiente depende económicamente del contribuyente.
* El descendiente cursa los estudios fuera de la isla del archipiélago balear en que se encuentra la residencia habitual del contribuyente.
* Los estudios son universitarios, enseñanzas artísticas superiores, formación profesional de grado superior, enseñanzas profesionales de artes plásticas y diseño de grado superior, enseñanzas deportivas de grado superior o cualquier otro que la legislación orgánica estatal en materia de educación considere educación superior.
* La deducción se aplica en la declaración del ejercicio en el que se empieza el curso académico.
* Solo se tienen en cuenta los descendientes que a su vez dan derecho al mínimo por descendientes del artículo 58 de la Ley 35/2006.
* Los estudios deben completar un curso académico o un mínimo de treinta créditos.
* El descendiente que genera el derecho a la deducción no puede obtener durante el ejercicio rentas superiores a 8.000 euros.
* Si los descendientes conviven con dos o más ascendientes y estos tributan de manera individual, la deducción se prorratea por partes iguales en la declaración de cada uno.

Cifras y su texto literal:
* `cuantia.por_unidad`: «una deducción de 1.800 euros por cada descendente»
* `cuantia.tope_cuota_porcentaje`: «con el límite del 50 % de la cuota íntegra autonómica»
* `limite_renta.individual`: «la base imponible total del contribuyente sea superior a 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «o a 52.800 en el caso de tributación conjunta»
* `apartados`: «Esta deducción no será aplicable en los siguientes casos»

Duda: El texto no aclara si basta con completar un curso académico o si además hacen falta treinta créditos, al negar la deducción cuando los estudios «no completen un curso académico o un mínimo de treinta créditos».
Caso: Descendiente que cursa un curso completo de 24 créditos: si basta el curso, deduce 1.800 euros; si se exigen treinta créditos, no deduce nada.
Fuente: [Illes Balears 4ter.1] [Illes Balears 4ter.2] [Illes Balears 4ter.3].

Duda: El texto no aclara si la deducción se aplica en todos los ejercicios en que se curse el estudio o solo en el del inicio del curso académico.
Caso: Grado empezado en 2021: si solo cuenta el ejercicio de inicio, en la declaración de 2022 (segundo curso) no hay deducción.
Fuente: [Illes Balears 4ter.1] [Illes Balears 4ter.2] [Illes Balears 4ter.3]. -/
def deduccionEstudiosSuperioresFueraDeLaIsla : Ficha :=
  { cuantia := .fija (euros 1800) none
    topeCuota := some 5000
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2500 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2500 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide
example : deduccionEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 500 := by decide

/-- [Illes Balears 4quater.1] [Illes Balears 4quater.4] Seguro de impago de rentas de vivienda arrendada.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble arrendado está situado en las Illes Balears y destinado a vivienda.
* La duración inicial del contrato de arrendamiento con un mismo arrendatario es igual o superior a un año, sin perjuicio de las prórrogas obligatorias para el arrendador.
* Se ha constituido el depósito de la fianza a favor del Instituto Balear de la Vivienda.
* El contribuyente declara el rendimiento del arrendamiento como rendimiento del capital inmobiliario en el IRPF.
* Se arrienda la totalidad de la vivienda en un único contrato.
* Se justifica documentalmente mediante los contratos, las facturas o los documentos equivalentes, que se mantienen a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «la cuantía correspondiente al 75 % de los gastos satisfechos»
* `cuantia.tope_individual`: «con un máximo de 440 euros anuales»
* `limite_renta.individual`: «no supere el importe de 84.480 euros en el caso de tributación conjunta y de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «no supere el importe de 84.480 euros en el caso de tributación conjunta y de 52.800 euros en el caso de tributación individual»

Duda: El texto no dice si el máximo de 440 euros es por vivienda arrendada, por contrato o por contribuyente.
Caso: Contribuyente con tres viviendas arrendadas y 800 euros de primas por cada una: el tope de la deducción es 440 euros en total o 1.320 euros sumando cada vivienda.
Fuente: [Illes Balears 4quater.1] [Illes Balears 4quater.4]. -/
def seguroImpagoRentasArrendamiento : Ficha :=
  { cuantia := .porcentual { porcentajePB := 7500, topeIndividual := some (euros 440) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 440 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 440 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 440 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 440 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : seguroImpagoRentasArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 440 := by decide

/-- [Illes Balears 4quater.2] [Illes Balears 4quater.4] Gastos de puesta en alquiler de una vivienda que llevaba dos ejercicios sin arrendarse.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica por una sola vez, en el primer ejercicio fiscal en que se verifiquen todos sus requisitos.
* El contribuyente satisface durante el ejercicio primas de seguros de daños, gastos de conservación y reparación y, si procede, el resto de gastos inherentes a la comunidad de propietarios, gastos tributarios, gastos vinculados a la formalización de los contratos de arrendamiento y gastos para obtener certificados de eficiencia energética relacionados con las viviendas arrendadas.
* La vivienda está situada en las Illes Balears.
* La vivienda no se ha arrendado durante, como mínimo, los dos ejercicios fiscales inmediatamente anteriores al ejercicio fiscal en que se aplique la deducción.
* El importe de la renta del arrendamiento para cada arrendatario no es superior a 15 euros mensuales por metro cuadrado de superficie útil de la vivienda arrendada.
* Los gastos se satisfacen en el mismo periodo impositivo.
* Se cumplen los requisitos de las letras a), b) y c) del apartado 1: duración inicial igual o superior a un año, fianza depositada a favor del Instituto Balear de la Vivienda y declaración de las rentas como rendimientos del capital inmobiliario.
* Se arrienda la totalidad de la vivienda en un único contrato.
* Se justifica documentalmente mediante los contratos, las facturas o los documentos equivalentes, que se mantienen a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «por la cuantía correspondiente al 50 % de los gastos satisfechos»
* `cuantia.tope_individual`: «con un máximo de 1.500 euros»
* `limite_renta.individual`: «no supere el importe de 84.480 euros en el caso de tributación conjunta y de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «no supere el importe de 84.480 euros en el caso de tributación conjunta y de 52.800 euros en el caso de tributación individual»

Duda: El texto no concreta cómo se acredita el requisito de que la vivienda no se arrendó en los dos ejercicios anteriores.
Caso: Vivienda arrendada dieciocho meses antes: el texto no aclara si basta la declaración del contribuyente o hace falta prueba de la desocupación.
Fuente: [Illes Balears 4quater.2] [Illes Balears 4quater.4]. -/
def gastosPrimerArrendamientoVivienda (c : Criterios := {}) : Ficha :=
  match c.topeElevadoAlquilerAdministracion with
  | true =>
    { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 1500) }
      limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 1800) }
      limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : (gastosPrimerArrendamientoVivienda { topeElevadoAlquilerAdministracion := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1500 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1500 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosPrimerArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 4quater.3] [Illes Balears 4quater.4] Renovación o nuevo arrendamiento de vivienda sin incremento de la renta.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica por una sola vez.
* Se trata de la renovación temporal de arrendamientos de viviendas o de nuevos arrendamientos que se produzcan antes del transcurso de seis meses desde la finalización del anterior.
* La renta exigible al arrendatario no se incrementa, o se incrementa como máximo de acuerdo con el índice de referencia para la actualización anual de los contratos de arrendamiento.
* La vivienda está situada en las Illes Balears.
* Se cumplen los requisitos de las letras a), b) y c) del apartado 1: duración inicial igual o superior a un año, fianza depositada a favor del Instituto Balear de la Vivienda y declaración de las rentas como rendimientos del capital inmobiliario.
* La deducción es incompatible con la del apartado 2 y compatible con la del apartado 1.
* Se arrienda la totalidad de la vivienda en un único contrato.
* Se justifica documentalmente mediante los contratos, las facturas o los documentos equivalentes, que se mantienen a disposición de la administración tributaria.
* La base de la deducción es el rendimiento neto y la cuantía se reduce a la parte proporcional correspondiente al periodo impositivo cuando este es inferior al año.

Cifras y su texto literal:
* `cuantia.porcentaje`: «equivalente al 50 % del rendimiento neto»
* `cuantia.tope_individual`: «y de 2.000 euros por contribuyente»
* `cuantia.tope_por_unidad`: «con un máximo anual de 800 euros o la parte proporcional correspondiente al periodo impositivo por vivienda»
* `limite_renta.individual`: «no supere el importe de 84.480 euros en el caso de tributación conjunta y de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «no supere el importe de 84.480 euros en el caso de tributación conjunta y de 52.800 euros en el caso de tributación individual»

Duda: El texto no aclara si el máximo de 800 euros por vivienda se acumula por cada vivienda renovada hasta el límite de 2.000 euros por contribuyente, ni cómo se combinan ambos topes.
Caso: Contribuyente que renueva tres viviendas con rendimiento neto de 3.000 euros cada una: el resultado puede ser 800 euros por vivienda (2.000 con el tope por contribuyente) o un único tope global de 2.000 euros.
Fuente: [Illes Balears 4quater.3] [Illes Balears 4quater.4]. -/
def renovacionArrendamientoSinIncrementoRenta (c : Criterios := {}) : Ficha :=
  match c.prorrateoDeLaParteProporcionalAlPeriodoImpositivo with
  | true =>
    { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 2000), topePorUnidad := some (euros 800) }
      limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 2000), topePorUnidad := some (euros 800) }
      limite := { individual := some (euros 52800), conjunta := some (euros 84480) }
      seProrratea := true }

example : (renovacionArrendamientoSinIncrementoRenta { prorrateoDeLaParteProporcionalAlPeriodoImpositivo := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1600 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2000 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : renovacionArrendamientoSinIncrementoRenta.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 4quinquies.1] [Illes Balears 4quinquies.2] Alquiler de vivienda por traslado temporal a otra isla.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El traslado se produce de la isla de residencia del contribuyente a otra isla del archipiélago balear en el ámbito de una misma relación laboral por cuenta ajena.
* El arrendamiento recae sobre un inmueble destinado a vivienda del contribuyente y ocupado efectivamente por este.
* Se ha constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994, de 24 de noviembre, a favor del Instituto Balear de la Vivienda.
* El contribuyente identifica al arrendador en la autoliquidación del impuesto.
* El contribuyente puede justificar documentalmente ante la administración tributaria el gasto constitutivo de la base de la deducción y el resto de requisitos exigibles.
* El traslado temporal no supera los tres años de duración.

Cifras y su texto literal:
* `cuantia.porcentaje`: «una deducción del 15 % de los gastos satisfechos»
* `cuantia.tope_por_unidad`: «con un máximo de 440 euros anuales»
* `limite_renta.individual`: «la base imponible total del contribuyente no supere la cuantía de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 en el caso de tributación conjunta» -/
def alquilerPorTrasladoTemporalOtraIsla (c : Criterios := {}) : Ficha :=
  match c.topeAnualPorContribuyenteOTopeUnicoEnTributacionConjunta with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 440) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topeConjunto := some (euros 440) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : (alquilerPorTrasladoTemporalOtraIsla { topeAnualPorContribuyenteOTopeUnicoEnTributacionConjunta := false }).importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 880 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 880 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1320 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : alquilerPorTrasladoTemporalOtraIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 4sexties.1] [Illes Balears 4sexties.2] [Illes Balears 4sexties.3] Propietario de inmueble ocupado ilegalmente o con lanzamiento suspendido.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser propietario del inmueble ocupado ilegalmente o sobre el que se haya suspendido el lanzamiento.
* En el caso de lanzamiento suspendido, el arrendatario debe encontrarse en situación de vulnerabilidad económica que le impida encontrar una alternativa para sí mismo y para las personas con quienes convive.
* En el caso de lanzamiento suspendido, el arrendador debe tener derecho a deducir en la determinación de los rendimientos del capital inmobiliario del mismo ejercicio fiscal la deuda del arrendatario en concepto de saldo de dudoso cobro, de acuerdo con la legislación estatal reguladora del impuesto sobre la renta de las personas físicas.
* Solo son deducibles los gastos del apartado 2: impuesto sobre bienes inmuebles; tasa de residuos sólidos urbanos; gastos de suministro de los servicios de la vivienda (electricidad, agua, gas y telecomunicaciones); gastos ordinarios de comunidad; gastos de conservación y mantenimiento de la vivienda; y gastos asociados a procedimientos judiciales cuya finalidad sea la recuperación de la posesión del inmueble.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 40%, con el límite de 500 euros»
* `cuantia.tope_individual`: «Se establece una deducción del 40%, con el límite de 500 euros»
* `limite_renta.individual`: «la base imponible total del contribuyente no puede superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «ni el importe de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no precisa si la deducción se prorratea cuando la situación de ocupación o de suspensión del lanzamiento solo existe durante una parte del periodo impositivo.
Caso: Inmueble ocupado ilegalmente del 1 de octubre al 31 de diciembre, con 1.000 euros de gastos en ese periodo: el texto no dice si deducen 400 euros o la parte proporcional (unos 100 euros).
Fuente: [Illes Balears 4sexties.1] [Illes Balears 4sexties.2] [Illes Balears 4sexties.3]. -/
def propietarioInmuebleOcupadoIlegalmente (c : Criterios := {}) : Ficha :=
  match c.limiteUnicoPorContribuyente with
  | true =>
    { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 500) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 4000, topePorUnidad := some (euros 500) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : (propietarioInmuebleOcupadoIlegalmente { limiteUnicoPorContribuyente := false }).importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : propietarioInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 400 := by decide

/-- [Illes Balears 5.1] Donaciones para investigación, desarrollo científico o tecnológico e innovación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación debe ser dineraria.
* La donación debe realizarse durante el periodo impositivo.
* La donación debe destinarse a financiar la investigación, el desarrollo científico o tecnológico, o la innovación.
* La donataria debe ser la Administración de la comunidad autónoma de las Illes Balears o una entidad instrumental que dependa de ella cuya finalidad esencial sea la investigación, el desarrollo científico o tecnológico, o la innovación.
* También encajan como donatarias la Universidad de las Illes Balears, las entidades sin finalidad lucrativa de los artículos 2 y 3 de la Ley 49/2002 cuyo fin exclusivo o principal sea la investigación, el desarrollo científico o tecnológico, o la innovación en el territorio de las Illes Balears y que estén inscritas en el Registro Único de Fundaciones de las Illes Balears, y las entidades parcialmente exentas del impuesto sobre sociedades del artículo 9.3 de la Ley 27/2014.
* La efectividad de la donación en cada periodo impositivo debe acreditarse mediante un certificado de la entidad donataria.
* En el caso de las entidades sin finalidad lucrativa, la consejería competente en materia de investigación, desarrollo científico o tecnológico, o innovación debe declarar mediante resolución que la entidad donataria verifica los requisitos exigidos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 25% de las donaciones dinerarias que se realicen durante el periodo impositivo»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 15% de la cuota íntegra autonómica» -/
def donacionesInvestigacionDesarrolloCientificoOtecnologico : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500 }
    topeCuota := some 1500 }

example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 750 := by decide
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloCientificoOtecnologico.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 150 := by decide

/-- [Illes Balears 5bis.1] [Illes Balears 5bis.2] [Illes Balears 5bis.3] Deducción por donaciones, cesiones de uso y comodatos de mecenazgo cultural.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las donaciones, las cesiones de uso o los contratos de comodato y las cuantías satisfechas en virtud de convenios de colaboración empresarial deben efectuarse de acuerdo con la Ley 3/2015, de 23 de marzo, de consumo cultural y mecenazgo cultural, científico y de desarrollo tecnológico.
* Si la cesión de uso o el contrato de comodato tiene una duración inferior a un año, la deducción se debe prorratear en función del número de días del periodo anual.
* Si la duración de la cesión de uso o del contrato de comodato es superior a un año, la deducción no se puede aplicar a más de tres ejercicios.
* El límite de 660 euros se entiende por ejercicio.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 15 % de las cuantías en que se valoren las donaciones»
* `cuantia.tope_individual`: «El límite de la deducción aplicable es de 660 euros por ejercicio»
* `limite_renta.individual`: «no exceda de la cuantía de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta» -/
def donacionesMecenazgoCultural (c : Criterios := {}) : Ficha :=
  match c.prorrateoDeduccionPorDias with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
      seProrratea := true }

example : (donacionesMecenazgoCultural { prorrateoDeduccionPorDias := false }).importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 5bis.4] [Illes Balears 5bis.2] Deducción por donaciones cuyo beneficiario es la Administración autonómica o sus entidades instrumentales.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El beneficiario del mecenazgo debe ser la Administración de la comunidad autónoma de las Illes Balears o cualquiera de las entidades instrumentales a que hace referencia la letra b) del artículo 4.1 de la Ley 3/2015.
* El proyecto o la actividad cultural objeto del mecenazgo debe constituir un proyecto propio de la Administración de la comunidad autónoma o de sus entidades instrumentales.
* Se aplica a las donaciones dinerarias y al valor del resto de donaciones y modalidades a que se refieren el apartado 1 de este artículo y el artículo 3 de la Ley 3/2015.
* No son aplicables los límites relativos a la base imponible del apartado 3.
* Se mantienen las condiciones del apartado 2: prorrateo por días si la cesión de uso o el comodato dura menos de un año y, si dura más, no más de tres ejercicios.
* El límite de 1.200 euros se entiende por ejercicio.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se establece una deducción del 25% de las cuantías de las donaciones dinerarias»
* `cuantia.tope_individual`: «el límite máximo de la deducción aplicable será de 1.200 euros por ejercicio» -/
def donacionesAdministracionMecenazgoCultural : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500, topeIndividual := some (euros 1200) } }

example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1200 := by decide
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesAdministracionMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3] Donaciones y cesiones de uso para mecenazgo deportivo.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación, la cesión de uso o el contrato de comodato debe efectuarse de acuerdo con lo dispuesto en la Ley 6/2015, de 30 de marzo, de mecenazgo deportivo.
* Las cuantías satisfechas en virtud de convenios de colaboración deben formalizarse de acuerdo con lo dispuesto en la Ley 6/2015, de 30 de marzo.
* Si la cesión de uso o el contrato de comodato tiene una duración inferior a un año, la deducción se prorratea en función del número de días del período anual.
* Si la duración de la cesión de uso o del comodato es superior a un año, la deducción no se puede aplicar a más de tres ejercicios.

Cifras y su texto literal:
* `cuantia.porcentaje`: «una deducción del 15% de las cuantías en que se valoren»
* `cuantia.tope_individual`: «El límite de la deducción aplicable es de 660 euros por ejercicio.»
* `limite_renta.individual`: «no exceda de la cuantía de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»

Duda: No se precisa si los tres ejercicios en que puede aplicarse la deducción, cuando la duración supera un año, deben ser consecutivos
Caso: comodato de cuatro años: ¿cabe aplicar la deducción en 2024, 2026 y 2028, o solo en tres ejercicios seguidos?
Fuente: [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3]. -/
def mecenazgoDeportivo (c : Criterios := {}) : Ficha :=
  match c.topeProrrateadoPorDias, c.topePorOperacion with
  | true, true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }
  | true, false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }
  | false, true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
      seProrratea := true }
  | false, false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
      seProrratea := true }

example : (mecenazgoDeportivo { topeProrrateadoPorDias := false }).importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : (mecenazgoDeportivo { topePorOperacion := false }).importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1320 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 5quater.1] [Illes Balears 5quater.2] [Illes Balears 5quater.3] Donaciones para el fomento de la lengua catalana.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las donaciones deben ser dinerarias y realizarse durante el periodo impositivo.
* La entidad donataria debe tener por objeto el fomento de la lengua catalana y ser una de las entidades relacionadas en el apartado 1.
* La efectividad de la donación en cada periodo impositivo debe acreditarse mediante un certificado de la entidad donataria.
* Si la entidad donataria es de las previstas en la letra c), la consejería competente en materia de política lingüística debe declarar, mediante resolución, que la entidad verifica los requisitos de esa letra.
* La deducción es incompatible con la deducción regulada en el artículo 5 bis del mismo texto refundido.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 15 % de las donaciones dinerarias que se realicen durante el periodo impositivo»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 10 % de la cuota íntegra autonómica»

Duda: El texto no aclara si el límite del 10 % de la cuota íntegra autonómica se aplica al conjunto de todas las donaciones del periodo impositivo o a cada donación o entidad donataria por separado.
Caso: Contribuyente que dona a dos entidades distintas del apartado 1 cantidades que suponen, cada una, un 8 % de su cuota íntegra autonómica: según se aplique el límite al conjunto, la deducción se recorta al 10 %; si se aplica a cada donación, se deduce el 15 % de ambas.
Fuente: [Illes Balears 5quater.1] [Illes Balears 5quater.2] [Illes Balears 5quater.3]. -/
def donacionesFomentoLenguaCatalana : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500 }
    topeCuota := some 1000 }

example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 100 := by decide

/-- [Illes Balears 5quinquies.1] Donaciones a entidades sin ánimo de lucro del tercer sector.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación ha de ser dineraria y realizarse durante el periodo impositivo.
* La entidad beneficiaria ha de ser una entidad sin ánimo de lucro de las previstas en la Ley 3/2018, de 29 de mayo, del tercer sector de acción social.
* La entidad beneficiaria ha de estar inscrita en el registro correspondiente de la Consejería de Asuntos Sociales y Deportes.
* La entidad beneficiaria ha de cumplir además los requisitos de los artículos 2 y 3 de la Ley 49/2002, de 23 de diciembre, o estar parcialmente exenta del impuesto sobre sociedades de acuerdo con el artículo 9.3 de la Ley 27/2014, de 27 de noviembre.
* La efectividad de la donación se ha de acreditar mediante certificado expedido por la entidad beneficiaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 25 %»
* `cuantia.base_maxima`: «aplicable sobre una base máxima de 165 euros»

Duda: El texto no aclara si la base máxima de 165 euros opera por cada entidad donataria o como límite global de todas las donaciones del periodo impositivo.
Caso: Donaciones dinerarias de 165 euros a cada una de dos entidades que cumplen los requisitos: si la base máxima es global la deducción es de 41,25 euros; si es por entidad, de 82,50 euros.
Fuente: [Illes Balears 5quinquies.1]. -/
def donacionesEntidadesSinAnimoDeLucroTercerSector : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500, baseMaxima := some (euros 165) } }

example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = eurosConCentimos 41 25 := by decide
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = eurosConCentimos 41 25 := by decide
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 41 25 := by decide

/-- [Illes Balears 5sexties.1] [Illes Balears 5sexties.2] Donaciones para paliar los efectos de la invasión de Ucrania.

Solo para los ejercicios 2022: fuera de ellos no se aplica (la ficha no lo comprueba).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación debe efectuarse a entidades de las previstas en la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin finalidades lucrativas y de los incentivos fiscales al mecenazgo.
* Los bienes o cuantías dinerarias donados deben destinarse a actividades y programas para paliar los efectos sobre las personas generados por la invasión de Ucrania por parte del ejército ruso.
* La efectividad de la donación se acredita mediante el certificado correspondiente expedido por la entidad receptora de la donación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se establece una deducción del 50% del valor de los bienes o cuantías dinerarias»
* `cuantia.tope_individual`: «con el límite de 150 euros»
* `ejercicios`: «Durante el ejercicio fiscal de 2022» -/
def donacionesUcrania (c : Criterios := {}) : Ficha :=
  match c.limiteUnicoPorDeclaracion with
  | true =>
    { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 150) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 5000, topePorUnidad := some (euros 150) } }

example : (donacionesUcrania { limiteUnicoPorDeclaracion := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 300 := by decide
example : donacionesUcrania.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesUcrania.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesUcrania.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesUcrania.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesUcrania.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 6.1] [Illes Balears 6.3] Discapacidad física o sensorial del 33 % al 64 %.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* grado discapacidad al menos 33
* grado discapacidad menor que 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La discapacidad ha de ser física o sensorial; el grado y la naturaleza se acreditan con la consideración legal de persona con discapacidad.
* El grado de discapacidad es el de la persona con discapacidad (el contribuyente o el miembro de la unidad familiar), no el del contribuyente que deduce.
* La persona con discapacidad debe residir en las Illes Balears.
* La deducción se aplica por cada contribuyente y, en su caso, por cada miembro de la unidad familiar que cumpla los requisitos.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Minusvalía física o sensorial de grado igual o superior al 33 % e inferior al 65 %: 88 euros.»
* `condiciones[0][0].valor`: «grado igual o superior al 33 %»
* `condiciones[1][0].valor`: «inferior al 65 %»
* `limite_renta.individual`: «no supere el importe de 33.000 euros en caso de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en caso de tributación conjunta»

Duda: El texto no dice si esta deducción es acumulable con la de minusvalía psíquica cuando la misma persona tiene reconocidas ambas.
Caso: Persona con grado de discapacidad física del 40 % y psíquica del 40 %: ¿suma 88 + 165 euros o solo una de ellas?
Fuente: [Illes Balears 6.1] [Illes Balears 6.3]. -/
def minusvaliaFisicaOSensorialDe33A64 : Ficha :=
  { cuantia := .fija (euros 88) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    condiciones := [[{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }],
      [{ dato := .gradoDiscapacidad, comparacion := .menorQue, valor := 65 }]] }

example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 88 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 64, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 88 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 176 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 264 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 88 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 88 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDe33A64.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 88 := by decide

/-- [Illes Balears 6.1] [Illes Balears 6.3] Discapacidad física o sensorial del 65 % o superior.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La discapacidad ha de ser física o sensorial; el grado y la naturaleza se acreditan con la consideración legal de persona con discapacidad.
* El grado de discapacidad es el de la persona con discapacidad (el contribuyente o el miembro de la unidad familiar), no el del contribuyente que deduce.
* La persona con discapacidad debe residir en las Illes Balears.
* La deducción se aplica por cada contribuyente y, en su caso, por cada miembro de la unidad familiar que cumpla los requisitos.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Minusvalía física o sensorial de grado igual o superior al 65 %: 165 euros.»
* `condiciones[0][0].valor`: «grado igual o superior al 65 %»
* `limite_renta.individual`: «no supere el importe de 33.000 euros en caso de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en caso de tributación conjunta»

Duda: El texto no dice si esta deducción es acumulable con la de minusvalía psíquica cuando la misma persona tiene reconocidas ambas.
Caso: Persona con grado de discapacidad física del 70 % y psíquica del 40 %: ¿suma 165 + 165 euros o solo una de ellas?
Fuente: [Illes Balears 6.1] [Illes Balears 6.3]. -/
def minusvaliaFisicaOSensorialDesde65 : Ficha :=
  { cuantia := .fija (euros 165) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    condiciones := [[{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }]] }

example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 64, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 330 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 495 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 165 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : minusvaliaFisicaOSensorialDesde65.importe { gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 165 := by decide

/-- [Illes Balears 6.1] [Illes Balears 6.3] Discapacidad psíquica del 33 % o superior.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La discapacidad ha de ser psíquica; el grado y la naturaleza se acreditan con la consideración legal de persona con discapacidad.
* El grado de discapacidad es el de la persona con discapacidad (el contribuyente o el miembro de la unidad familiar), no el del contribuyente que deduce.
* La persona con discapacidad debe residir en las Illes Balears.
* La deducción se aplica por cada contribuyente y, en su caso, por cada miembro de la unidad familiar que cumpla los requisitos.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Minusvalía psíquica de grado igual o superior al 33 %: 165 euros.»
* `condiciones[0][0].valor`: «Minusvalía psíquica de grado igual o superior al 33 %»
* `limite_renta.individual`: «no supere el importe de 33.000 euros en caso de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en caso de tributación conjunta»

Duda: El texto no dice si esta deducción es acumulable con las de minusvalía física o sensorial cuando la misma persona tiene reconocidas varias.
Caso: Persona con grado de discapacidad psíquica del 40 % y física del 40 %: ¿suma 165 + 88 euros o solo una de ellas?
Fuente: [Illes Balears 6.1] [Illes Balears 6.3]. -/
def minusvaliaPsiquicaDesde33 : Ficha :=
  { cuantia := .fija (euros 165) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    condiciones := [[{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }]] }

example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 330 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 495 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 165 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : minusvaliaPsiquicaDesde33.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 165 := by decide

/-- [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5] Gastos en servicios a descendientes menores de seis años.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +30 % si familia numerosa especial
* +20 % si familia numerosa
* +20 % si monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El descendiente o acogido debe ser menor de seis años; la edad no es un filtro aparte, va implícita en el tipo de gasto.
* El gasto debe consistir en estancias de niños y niñas de cero a tres años en escuelas infantiles o guarderías, en servicio de custodia, comedor o actividades extraescolares de niños y niñas de tres a seis años en centros educativos, o en la contratación laboral de una persona para cuidar del menor.
* El contribuyente debe desarrollar actividades por cuenta ajena o por cuenta propia generadoras de rendimientos del trabajo o de rendimientos de actividades económicas.
* El pago de los gastos debe hacerse mediante tarjeta de crédito o de débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito.
* En el supuesto de contratación de una persona empleada, esta debe estar dada de alta en el régimen especial para empleados del hogar de la Seguridad Social.
* El límite máximo de la deducción se prorratea por la suma del número de días en que los descendientes o acogidos hayan sido menores de seis años durante el año natural, y también si han nacido, han sido adoptados o acogidos a lo largo del año.
* La deducción se prorratea por partes iguales entre los contribuyentes con derecho que opten por la declaración individual.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 40 %»
* `cuantia.tope_individual`: «con un límite de 660 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, un 30 %»
* `limite_renta.incrementos[1].aumento_porcentaje`: «los límites de renta a que se refiere la letra b) del apartado 2 de este artículo se incrementarán un 20 %»

Duda: El apartado 5 solo ordena el prorrateo del límite por días cuando TODOS los descendientes o acogidos dejan de ser menores de seis años; no dice qué ocurre si solo alguno de ellos cruza esa edad dentro del año.
Caso: Dos descendientes: uno cumple seis años en marzo y otro sigue siendo menor de seis todo el año; con 2.000 euros de gasto, el texto no permite saber si el prorrateo por días opera sobre la parte del mayor.
Fuente: [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5].

Duda: No se aclara si el límite de 660 euros es único por contribuyente o por cada descendiente o acogido.
Caso: Un contribuyente con dos hijos menores de seis años y 2.000 euros de gasto por cada uno: la ficha aplica un solo tope de 660 euros, pero el texto no lo dice expresamente.
Fuente: [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5]. -/
def gastosDescendientesMenoresSeisAnios : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 660) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }], porcentajePB := 13000 }, { si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }, { si := [{ dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 6bis.6] [Illes Balears 6bis.1] [Illes Balears 6bis.2] Gastos en servicios a descendientes menores de seis años, cuantía incrementada para determinados colectivos.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad menor que 36 o grado discapacidad al menos 33 o familia numerosa o familia numerosa especial o monoparental

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +30 % si familia numerosa especial
* +20 % si familia numerosa
* +20 % si monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La edad menor de 36 años y el grado de discapacidad igual o superior al 33 % son los del contribuyente.
* Se debe tener derecho al mínimo por discapacidad de ascendientes o descendientes en el impuesto sobre la renta de las personas físicas, o ser el padre, la madre o los padres que convivan con el hijo o los hijos sometidos a la patria potestad.
* La familia numerosa se entiende en los términos del artículo 6 de la Ley 8/2018, de 13 de julio, y la familia monoparental en los del artículo 7.7 de la misma ley.
* En el caso de trabajador autónomo, debe estar de alta en el régimen especial de trabajadores autónomos o por cuenta propia de la Seguridad Social un mínimo de 183 días a lo largo del periodo impositivo.
* Se deben cumplir los requisitos establecidos en los apartados 1 y 2 del artículo, y tener en cuenta lo establecido en los apartados 3, 4 y 5.
* El descendiente o acogido debe ser menor de seis años; la edad no es un filtro aparte, va implícita en el tipo de gasto.
* El pago de los gastos debe hacerse mediante tarjeta de crédito o de débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se puede deducir el 50 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 900 euros anuales»
* `condiciones[0][0].valor`: «Cuando el contribuyente sea menor de 36 años»
* `condiciones[0][1].valor`: «tenga reconocido un grado de discapacidad igual o superior al 33 %»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, un 30 %»
* `limite_renta.incrementos[1].aumento_porcentaje`: «los límites de renta a que se refiere la letra b) del apartado 2 de este artículo se incrementarán un 20 %»

Duda: El apartado 6 dice que se aplica «sin perjuicio de tener en cuenta asimismo lo establecido en los apartados 3, 4 y 5», pero no aclara si el 50 % con máximo de 900 euros sustituye al 40 % con máximo de 660 euros o se acumula a él.
Caso: Contribuyente menor de 36 años con 2.000 euros de gasto: la ficha calcula 50 % x 2.000 = 1.000, limitado a 900, pero el texto no descarta que además proceda la deducción del 40 % con su tope de 660 euros.
Fuente: [Illes Balears 6bis.6] [Illes Balears 6bis.1] [Illes Balears 6bis.2].

Duda: El supuesto de familia numerosa de categoría especial se recoge en la misma lista de alternativas que la familia numerosa, porque la categoría especial lo es de familia numerosa; el texto no dice si esa asimilación opera también a efectos de la condición de acceso.
Caso: Familia numerosa de categoría especial con base imponible de 42.900 euros: la ficha la admite como colectivo y aplica el incremento del 30 % del límite, sin que el texto lo regule expresamente.
Fuente: [Illes Balears 6bis.6] [Illes Balears 6bis.1] [Illes Balears 6bis.2]. -/
def gastosDescendientesMenoresSeisAniosIncrementada : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 900) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }], porcentajePB := 13000 }, { si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }, { si := [{ dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true
    condiciones := [[{ dato := .edad, comparacion := .menorQue, valor := 36 }, { dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }, { dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }]] }

example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 36, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 36, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 36, gradoDiscapacidad := 32, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 36, gradoDiscapacidad := 32, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 36, gradoDiscapacidad := 32, monoparental := true, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosDescendientesMenoresSeisAniosIncrementada.importe { edad := 35, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Deducción por el nacimiento del primer hijo.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe nacer en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija nacido debe ser el primero por número de orden.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* El número de orden del hijo nacido se determina contando los hijos que convivan con el contribuyente y para los cuales se pueda aplicar el mínimo por descendientes en la fecha de devengo del impuesto.
* En el cómputo se incluyen tanto los hijos naturales como los adoptivos.
* Cuando concurran dos progenitores con derecho a la deducción y no opten por la tributación conjunta entre ellos, el importe que corresponde a cada uno de los que tienen derecho es del 50 % de la deducción.
* La deducción es incompatible con la percepción de ayudas y prestaciones públicas por causa de nacimiento concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) Por el primer hijo o hija: 900 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»

Duda: El apartado 4 incluye en el reparto al 50 % el supuesto de que solo uno de los progenitores tenga derecho, sin aclarar si ese progenitor deduce la mitad o la totalidad.
Caso: Un único progenitor con derecho a la deducción del primer hijo: ¿deduce 900 euros o 450 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8].

Duda: El texto no aclara cómo se asigna el número de orden cuando nacen varios hijos en el mismo periodo impositivo.
Caso: Nacen gemelos sin hijos previos: ¿se aplican 900 euros (orden 1) y 1.200 euros (orden 2), o dos veces 900 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def primerHijo : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000, incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : primerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : primerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Deducción por el nacimiento del segundo hijo.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe nacer en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija nacido debe ser el segundo por número de orden.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* El número de orden del hijo nacido se determina contando los hijos que convivan con el contribuyente y para los cuales se pueda aplicar el mínimo por descendientes en la fecha de devengo del impuesto.
* En el cómputo se incluyen tanto los hijos naturales como los adoptivos.
* Cuando concurran dos progenitores con derecho a la deducción y no opten por la tributación conjunta entre ellos, el importe que corresponde a cada uno de los que tienen derecho es del 50 % de la deducción.
* La deducción es incompatible con la percepción de ayudas y prestaciones públicas por causa de nacimiento concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) Por el segundo hijo o hija: 1.200 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»

Duda: El apartado 4 incluye en el reparto al 50 % el supuesto de que solo uno de los progenitores tenga derecho, sin aclarar si ese progenitor deduce la mitad o la totalidad.
Caso: Un único progenitor con derecho a la deducción del segundo hijo: ¿deduce 1.200 euros o 600 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8].

Duda: El texto no aclara cómo se asigna el número de orden cuando nacen varios hijos en el mismo periodo impositivo.
Caso: Nacen gemelos habiendo un hijo previo: ¿1.200 y 1.500 euros, o dos veces 1.200 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def segundoHijo : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000, incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : segundoHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : segundoHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Deducción por el nacimiento del tercer hijo.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe nacer en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija nacido debe ser el tercero por número de orden.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* El número de orden del hijo nacido se determina contando los hijos que convivan con el contribuyente y para los cuales se pueda aplicar el mínimo por descendientes en la fecha de devengo del impuesto.
* En el cómputo se incluyen tanto los hijos naturales como los adoptivos.
* Cuando concurran dos progenitores con derecho a la deducción y no opten por la tributación conjunta entre ellos, el importe que corresponde a cada uno de los que tienen derecho es del 50 % de la deducción.
* La deducción es incompatible con la percepción de ayudas y prestaciones públicas por causa de nacimiento concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears.

Cifras y su texto literal:
* `cuantia.por_unidad`: «c) Por el tercer hijo o hija: 1.500 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»

Duda: El apartado 4 incluye en el reparto al 50 % el supuesto de que solo uno de los progenitores tenga derecho, sin aclarar si ese progenitor deduce la mitad o la totalidad.
Caso: Un único progenitor con derecho a la deducción del tercer hijo: ¿deduce 1.500 euros o 750 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8].

Duda: El texto no aclara cómo se asigna el número de orden cuando nacen varios hijos en el mismo periodo impositivo.
Caso: Nacen gemelos habiendo dos hijos previos: ¿1.500 y 1.800 euros, o dos veces 1.500 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def tercerHijo : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000, incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : tercerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijo.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijo.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : tercerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Deducción por el nacimiento del cuarto hijo y siguientes.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe nacer en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija nacido debe ser el cuarto por número de orden o uno posterior.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* El número de orden del hijo nacido se determina contando los hijos que convivan con el contribuyente y para los cuales se pueda aplicar el mínimo por descendientes en la fecha de devengo del impuesto.
* En el cómputo se incluyen tanto los hijos naturales como los adoptivos.
* Cuando concurran dos progenitores con derecho a la deducción y no opten por la tributación conjunta entre ellos, el importe que corresponde a cada uno de los que tienen derecho es del 50 % de la deducción.
* La deducción es incompatible con la percepción de ayudas y prestaciones públicas por causa de nacimiento concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears.

Cifras y su texto literal:
* `cuantia.por_unidad`: «d) Por el cuarto hijo o hija y siguientes: 1.800 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»

Duda: El apartado 4 incluye en el reparto al 50 % el supuesto de que solo uno de los progenitores tenga derecho, sin aclarar si ese progenitor deduce la mitad o la totalidad.
Caso: Un único progenitor con derecho a la deducción del cuarto hijo: ¿deduce 1.800 euros o 900 euros?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8].

Duda: El texto no aclara cómo se asigna el número de orden cuando nacen varios hijos en el mismo periodo impositivo.
Caso: Nacen gemelos habiendo tres hijos previos: ¿1.800 euros por cada uno, o 1.800 y una cantidad distinta para el quinto?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def cuartoHijoYSiguientes : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000, incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : cuartoHijoYSiguientes.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Deducción por adopción del primer hijo.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe haberse inscrito en el Registro Civil en el periodo impositivo en que se aplica la deducción.
* El hijo o la hija adoptado debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* El hijo o la hija adoptado debe convivir con el contribuyente en la fecha de devengo.
* Se computan tanto los hijos naturales como los adoptivos para determinar el número de orden del hijo adoptado.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la comunidad autónoma de las Illes Balears por causa de nacimiento.
* Si concurren dos contribuyentes con derecho a la deducción y no optan por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) Por el primer hijo o hija: 900 euros.»
* `limite_renta.individual`: «que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El apartado 4 prevé que, si el número de hijos de cada contribuyente da lugar a importes distintos, cada uno se aplique la mitad de la deducción que le corresponda en función de su número de hijos preexistente, lo que puede no coincidir con el prorrateo a partes iguales del apartado 3.
Caso: Adopción de un hijo por dos contribuyentes que no tributan conjuntamente: uno no tenía hijos (le corresponderían 900 euros como primer hijo) y el otro tenía un hijo (le corresponderían 1.200 euros como segundo); el apartado 3 daría 450 euros a cada uno y el apartado 4, 450 y 600 euros respectivamente.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: No se aclara si el incremento del 20 % se aplica una sola vez cuando concurren familia numerosa y familia monoparental o si se acumula.
Caso: Familia numerosa que además es monoparental con base imponible de 38.000 euros: con un solo incremento el límite sería 39.600 euros (tiene derecho) y con dos acumulados, 46.200 euros (también tendría derecho, pero el resultado cambia en bases entre 39.600 y 46.200 euros).
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def primerHijoAdoptado : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : primerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : primerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : primerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : primerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : primerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Deducción por adopción del segundo hijo.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe haberse inscrito en el Registro Civil en el periodo impositivo en que se aplica la deducción.
* El hijo o la hija adoptado debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* El hijo o la hija adoptado debe convivir con el contribuyente en la fecha de devengo.
* Se computan tanto los hijos naturales como los adoptivos para determinar el número de orden del hijo adoptado.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la comunidad autónoma de las Illes Balears por causa de nacimiento.
* Si concurren dos contribuyentes con derecho a la deducción y no optan por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) Por el segundo hijo o hija: 1.200 euros.»
* `limite_renta.individual`: «que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El apartado 4 prevé que, si el número de hijos de cada contribuyente da lugar a importes distintos, cada uno se aplique la mitad de la deducción que le corresponda en función de su número de hijos preexistente, lo que puede no coincidir con el prorrateo a partes iguales del apartado 3.
Caso: Adopción de un hijo por dos contribuyentes que no tributan conjuntamente: uno no tenía hijos y el otro tenía uno, de modo que el hijo adoptado es segundo para este último (1.200 euros) y primero para el otro (900 euros).
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: No se aclara si el incremento del 20 % se aplica una sola vez cuando concurren familia numerosa y familia monoparental o si se acumula.
Caso: Familia numerosa que además es monoparental con base imponible de 60.000 euros en tributación conjunta: con un solo incremento el límite sería 63.360 euros y con dos acumulados, 73.920 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def segundoHijoAdoptado : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : segundoHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : segundoHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : segundoHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : segundoHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : segundoHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Deducción por adopción del tercer hijo.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe haberse inscrito en el Registro Civil en el periodo impositivo en que se aplica la deducción.
* El hijo o la hija adoptado debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* El hijo o la hija adoptado debe convivir con el contribuyente en la fecha de devengo.
* Se computan tanto los hijos naturales como los adoptivos para determinar el número de orden del hijo adoptado.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la comunidad autónoma de las Illes Balears por causa de nacimiento.
* Si concurren dos contribuyentes con derecho a la deducción y no optan por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «c) Por el tercer hijo o hija: 1.500 euros.»
* `limite_renta.individual`: «que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El apartado 4 prevé que, si el número de hijos de cada contribuyente da lugar a importes distintos, cada uno se aplique la mitad de la deducción que le corresponda en función de su número de hijos preexistente, lo que puede no coincidir con el prorrateo a partes iguales del apartado 3.
Caso: Dos contribuyentes que no tributan conjuntamente adoptan un hijo: para uno, con dos hijos previos, es el tercero (1.500 euros); para el otro, sin hijos previos, es el primero (900 euros).
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: No se aclara si el incremento del 20 % se aplica una sola vez cuando concurren familia numerosa y familia monoparental o si se acumula.
Caso: Familia numerosa que además es monoparental con base imponible de 38.000 euros en tributación individual: con un solo incremento el límite sería 39.600 euros y con dos acumulados, 46.200 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def tercerHijoAdoptado : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : tercerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : tercerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : tercerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : tercerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : tercerHijoAdoptado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Deducción por adopción del cuarto hijo y siguientes.

Límite de renta incrementado para colectivos (se aplica el primero que se cumple):
* +20 % si familia numerosa o monoparental

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe haberse inscrito en el Registro Civil en el periodo impositivo en que se aplica la deducción.
* El hijo o la hija adoptado debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* El hijo o la hija adoptado debe convivir con el contribuyente en la fecha de devengo.
* Se computan tanto los hijos naturales como los adoptivos para determinar el número de orden del hijo adoptado.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la comunidad autónoma de las Illes Balears por causa de nacimiento.
* Si concurren dos contribuyentes con derecho a la deducción y no optan por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «d) Por el cuarto hijo o hija y siguientes: 1.800 euros.»
* `limite_renta.individual`: «que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incrementos[0].aumento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El apartado 4 prevé que, si el número de hijos de cada contribuyente da lugar a importes distintos, cada uno se aplique la mitad de la deducción que le corresponda en función de su número de hijos preexistente, lo que puede no coincidir con el prorrateo a partes iguales del apartado 3.
Caso: Dos contribuyentes que no tributan conjuntamente adoptan un hijo: para uno, con tres hijos previos, es el cuarto (1.800 euros); para el otro, sin hijos previos, es el primero (900 euros).
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: No se aclara si el incremento del 20 % se aplica una sola vez cuando concurren familia numerosa y familia monoparental o si se acumula.
Caso: Familia numerosa que además es monoparental con base imponible de 60.000 euros en tributación conjunta: con un solo incremento el límite sería 63.360 euros y con dos acumulados, 73.920 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def cuartoYSiguientesHijosAdoptados : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800), incrementos := [{ si := [{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .monoparental, comparacion := .desde, valor := 1 }], porcentajePB := 12000 }] }
    seProrratea := true }

example : cuartoYSiguientesHijosAdoptados.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { monoparental := true, gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { monoparental := true, gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuartoYSiguientesHijosAdoptados.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5] Gastos de ascendientes mayores de 65 años o con discapacidad.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad mayor que 65 o grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La edad es la de la persona que recibe los servicios: el contribuyente o cada uno de los ascendientes a su cargo, mayores en ambos casos de 65 años.
* La discapacidad es la del contribuyente o la de las personas a su cargo, con grado reconocido del 33 % o superior, y el contribuyente debe tener derecho a aplicar alguno de los componentes del mínimo por discapacidad del artículo 60 de la Ley 35/2006.
* Los ascendientes a cargo deben dar derecho a aplicar el mínimo por ascendientes del artículo 59 de la Ley 35/2006.
* Los gastos deben corresponder a estancias en residencias o centros de día, a servicio de custodia, comedor y actividades en centros de día, o a la contratación laboral de una persona para cuidar.
* El pago de los gastos se hará mediante tarjeta de crédito o de débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito.
* En el caso de la contratación laboral de una persona cuidadora, esta debe estar dada de alta en la Seguridad Social.
* La deducción es incompatible con la deducción por gastos relativos a descendientes o acogidos menores de seis años por motivos de conciliación del artículo 6 bis.
* La deducción se aplica a los gastos satisfechos durante el ejercicio, sin prorrateo por días o meses.

Cifras y su texto literal:
* `cuantia.porcentaje`: «por la cuantía correspondiente al 40 %, con un límite de 660 euros»
* `cuantia.tope_por_unidad`: «con un límite de 660 euros»
* `limite_renta.individual`: «La base imponible total del contribuyente no puede superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «y de 52.800 euros en el de tributación conjunta»
* `condiciones[0][0].valor`: «mayores en ambos casos de 65 años»
* `condiciones[0][1].valor`: «con un grado de discapacidad reconocido del 33 % o superior»

Duda: El apartado 5 prorratea la deducción entre dos contribuyentes «respecto de descendientes comunes», mientras que el artículo regula gastos de ascendientes y el apartado 3 permite a cada contribuyente aplicar la deducción íntegra sobre ascendientes comunes.
Caso: Dos hermanos que declaran individualmente y soportan gastos de un mismo ascendiente: la deducción íntegra para cada uno según el apartado 3, o el 50 % para cada uno según el apartado 5.
Fuente: [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5]. -/
def gastosAscendientesMayores65ODiscapacidad (c : Criterios := {}) : Ficha :=
  match c.limite660UnicoOporPersona with
  | true =>
    { cuantia := .porcentual { porcentajePB := 4000, topePorUnidad := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .mayorQue, valor := 65 }, { dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }]] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 660) }
      limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .mayorQue, valor := 65 }, { dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }]] }

example : (gastosAscendientesMayores65ODiscapacidad { limite660UnicoOporPersona := false }).importe { edad := 66, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1320 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 65, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 65, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1320 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1980 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosAscendientesMayores65ODiscapacidad.importe { edad := 66, gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 6sexties.1] [Illes Balears 6sexties.2] [Illes Balears 6sexties.3] [Illes Balears 6sexties.4] Gastos por esclerosis lateral amiotrófica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben haberse satisfecho durante el ejercicio y derivar de la esclerosis lateral amiotrófica del contribuyente, o de sus descendientes o ascendientes a cargo de este.
* Solo se tienen en cuenta los descendientes y ascendientes del contribuyente que den derecho a aplicar el mínimo por descendientes o por ascendientes de los artículos 58 y 59 de la Ley 35/2006.
* Los gastos se justifican mediante las facturas o los documentos equivalentes correspondientes, que se mantendrán a disposición de la administración tributaria.
* No se integran en la base de la deducción las primas de seguros de salud ni el resto de gastos que no lleven causa de la esclerosis lateral amiotrófica.
* La deducción es compatible con la deducción del artículo 6 quinquies de este texto refundido respecto de determinados gastos relativos a personas mayores de 65 años o a personas con discapacidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «cien por cien de los gastos satisfechos durante el ejercicio»
* `cuantia.tope_individual`: «con un límite máximo de 3.500 euros»
* `limite_renta.individual`: «de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «no supere el importe de 84.480 euros en el caso de tributación conjunta»

Duda: El texto fija un límite máximo de 3.500 euros sin decir si es por contribuyente, por ejercicio ni por cada persona afectada, ni si en tributación conjunta se multiplica por el número de personas con derecho.
Caso: Matrimonio en tributación conjunta con dos descendientes a cargo afectados por ELA y 5.000 euros de gastos: el texto no aclara si la deducción es de 3.500 euros o de 7.000 euros.
Fuente: [Illes Balears 6sexties.1] [Illes Balears 6sexties.2] [Illes Balears 6sexties.3] [Illes Balears 6sexties.4].

Duda: No se precisa si el límite de renta se compara con la base imponible total de cada contribuyente o con la de la unidad familiar en tributación individual, ni si los gastos de varios descendientes o ascendientes se acumulan en una sola base.
Caso: Contribuyente cuyos padres, ambos a cargo con ELA y con mínimos por ascendientes, generan 4.000 euros de gastos: el texto no dice si el tope de 3.500 euros se aplica una sola vez o por cada ascendiente.
Fuente: [Illes Balears 6sexties.1] [Illes Balears 6sexties.2] [Illes Balears 6sexties.3] [Illes Balears 6sexties.4]. -/
def gastosEsclerosisLateralAmiotrofica : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topeIndividual := some (euros 3500) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3500 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1000 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1000 := by decide

/-- [Illes Balears 7.1] [Illes Balears 7.2] Inversión en acciones o participaciones sociales de sociedades constituidas o ampliadas.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La participación conseguida por el contribuyente, computada con la del cónyuge o parientes hasta el tercer grado, no puede ser superior al 40 % del capital social ni de los derechos de voto de la sociedad.
* La entidad debe ser sociedad anónima, sociedad limitada, sociedad anónima laboral, sociedad limitada laboral o sociedad cooperativa.
* La entidad debe tener el domicilio social y fiscal en las Illes Balears.
* La entidad debe desarrollar una actividad económica y no tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario ni dedicarse al arrendamiento de inmuebles.
* La entidad debe ocupar como mínimo a una persona domiciliada fiscalmente en las Illes Balears, con contrato laboral a jornada completa, alta en el régimen general y que no sea socia ni partícipe.
* En caso de ampliación de capital, la sociedad debe haberse constituido en los dos años anteriores, salvo que sea empresa innovadora con el sello vigente e inscrita en el registro correspondiente.
* La entidad debe mantener los puestos de trabajo, conservando la plantilla media total.
* La cifra anual de negocio de la entidad no puede superar el límite de 2.000.000 de euros.
* El contribuyente puede formar parte del consejo de administración, pero no puede desempeñar funciones ejecutivas ni de dirección ni mantener relación laboral con la entidad.
* Las operaciones deben formalizarse en escritura pública, con la identidad de los inversores y el importe de la inversión.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente un mínimo de cuatro años.
* Los requisitos de los puntos 2.º, 3.º, 4.º, 6.º y 7.º de la letra b), el límite de participación de la letra a) y la prohibición de la letra c) deben cumplirse durante un mínimo de cuatro años desde la efectividad del acuerdo.
* La inversión debe proceder de acuerdos de constitución de sociedades o de ampliación de capital, mediante aportaciones obligatorias o voluntarias de los socios.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 30 % de las cuantías invertidas durante el ejercicio»
* `cuantia.tope_por_unidad`: «el importe máximo de deducción es de 6.000 euros por cada contribuyente de la unidad familiar que haya efectuado la inversión»

Duda: El texto no aclara si el límite de 6.000 euros anuales es un tope que se repite en cada uno de los tres ejercicios de aplicación o si la inversión se reparte entre ellos.
Caso: Inversión de 40.000 euros: ¿se deducen 6.000 euros en el ejercicio de la inversión y 6.000 en cada uno de los dos siguientes hasta agotar los 12.000 que resultan del 30 %, o solo cabe deducir una vez con el tope de 6.000?
Fuente: [Illes Balears 7.1] [Illes Balears 7.2]. -/
def inversionEnAccionesOParticipacionesDeSociedades : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 6000) } }

example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 12000 := by decide
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 18000 := by decide
example : inversionEnAccionesOParticipacionesDeSociedades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Illes Balears 7.1] [Illes Balears 7.2] Inversión en sociedades participadas por centros de investigación o universidades.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión debe llevarse a cabo en sociedades participadas por centros de investigación o universidades.
* La participación conseguida por el contribuyente, computada con la del cónyuge o parientes hasta el tercer grado, no puede ser superior al 40 % del capital social ni de los derechos de voto de la sociedad.
* La entidad debe ser sociedad anónima, sociedad limitada, sociedad anónima laboral, sociedad limitada laboral o sociedad cooperativa.
* La entidad debe tener el domicilio social y fiscal en las Illes Balears.
* La entidad debe desarrollar una actividad económica y no tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario ni dedicarse al arrendamiento de inmuebles.
* La entidad debe ocupar como mínimo a una persona domiciliada fiscalmente en las Illes Balears, con contrato laboral a jornada completa, alta en el régimen general y que no sea socia ni partícipe.
* En caso de ampliación de capital, la sociedad debe haberse constituido en los dos años anteriores, salvo que sea empresa innovadora con el sello vigente e inscrita en el registro correspondiente.
* La entidad debe mantener los puestos de trabajo, conservando la plantilla media total.
* La cifra anual de negocio de la entidad no puede superar el límite de 2.000.000 de euros.
* El contribuyente puede formar parte del consejo de administración, pero no puede desempeñar funciones ejecutivas ni de dirección ni mantener relación laboral con la entidad.
* Las operaciones deben formalizarse en escritura pública, con la identidad de los inversores y el importe de la inversión.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente un mínimo de cuatro años.
* Los requisitos de los puntos 2.º, 3.º, 4.º, 6.º y 7.º de la letra b), el límite de participación de la letra a) y la prohibición de la letra c) deben cumplirse durante un mínimo de cuatro años desde la efectividad del acuerdo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «la deducción será del 50 %»
* `cuantia.tope_por_unidad`: «un importe máximo de 12.000 euros por ejercicio y por contribuyente» -/
def inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades (c : Criterios := {}) : Ficha :=
  match c.sinMinimoDeParticipacionDelCentroOUniversidad with
  | true =>
    { cuantia := .porcentual { porcentajePB := 5000, topePorUnidad := some (euros 12000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 6000) } }

example : (inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades { sinMinimoDeParticipacionDelCentroOUniversidad := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 24000 := by decide
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 36000 := by decide
example : inversionEnSociedadesParticipadasPorCentrosDeInvestigacionOUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 7bis] Alta inicial en el Censo de Empresarios, Profesionales y Retenedores.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Causar alta por primera vez en el Censo de Empresarios, Profesionales y Retenedores previsto en el Real decreto 1065/2007, de 27 de julio.
* La actividad se debe desarrollar principalmente en el territorio de la comunidad autónoma de las Illes Balears.
* El contribuyente se debe mantener en el censo durante al menos un año desde el alta.
* La deducción se practica en el periodo impositivo en que se produzca el alta en el citado censo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrán aplicar una deducción en la cuota íntegra del impuesto sobre la renta de las personas físicas de 1.000 euros»
* `limite_renta.individual`: «la base imponible total del contribuyente no puede superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»

Duda: El texto no dice qué ocurre si el contribuyente causa baja en el censo antes de transcurrir un año desde el alta, ni si debe regularizarse la deducción ya aplicada.
Caso: Contribuyente que aplica la deducción de 1.000 euros en el periodo del alta y se da de baja en el censo a los seis meses: el texto no aclara si conserva la deducción.
Fuente: [Illes Balears 7bis]. -/
def altaCensoEmpresariosProfesionalesRetenedores : Ficha :=
  { cuantia := .fija (euros 1000) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2000 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3000 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1000 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : altaCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1000 := by decide

/-- [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4] Vivienda o transporte interinsular: base imponible hasta 33.000 € / 52.800 €.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe percibir el complemento de difícil o de muy difícil cobertura, conforme a la legislación aplicable en el sector público de la Administración de la comunidad autónoma de las Illes Balears, durante todo el periodo impositivo o más de la mitad de este periodo.
* También pueden aplicarla los contribuyentes que ocupen puestos de trabajo de la Policía Nacional o de la Guardia Civil con destino efectivo en las Illes Balears durante todo el periodo impositivo o más de la mitad de este periodo.
* Los gastos deducibles son los satisfechos en el ejercicio por adquisición, construcción o alquiler de la vivienda en las Illes Balears, o por transporte aéreo o marítimo interinsular.
* En el supuesto de adquisición o construcción, el inmueble debe constituir la vivienda habitual del contribuyente y solo son deducibles los intereses inherentes a los préstamos con garantía hipotecaria de la vivienda construida o adquirida.
* Si el destino efectivo es la isla de Mallorca, los límites máximos de la deducción se reducen un 30 %; si es la isla de Formentera, se incrementan un 30 %.
* Si en un mismo periodo impositivo hay destino en diferentes islas, los límites máximos de la deducción se prorratean en función de los días de destino en cada una de las islas.

Cifras y su texto literal:
* `cuantia.porcentaje`: «40 % de los gastos satisfechos durante el ejercicio»
* `cuantia.tope_individual`: «el límite máximo de la deducción es de 2.000 euros»
* `limite_renta.individual`: «no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»

Duda: la ficha no puede comprobar la condición de percibir el complemento de difícil o muy difícil cobertura ni el destino efectivo, porque no son datos del catálogo de condiciones
Caso: un contribuyente sin complemento de difícil cobertura y con 5.000 euros de gastos de alquiler: el kernel le aplicaría la deducción aunque el texto no se la reconoce
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4].

Duda: el apartado 5 rebaja un 30 % los límites máximos en Mallorca y los incrementa un 30 % en Formentera, pero no escribe los importes resultantes ni cómo se combina ese ajuste con el prorrateo por días de destino
Caso: guardia civil con destino 200 días en Mallorca y 165 días en Formentera y base imponible total de 30.000 euros: el texto no permite fijar si el tope aplicable es 2.000, 1.400 o una media prorrateada por días
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4]. -/
def gastosViviendaTransporteInterinsular : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 2000) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2000 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosViviendaTransporteInterinsular.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 400 := by decide

/-- [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4] Vivienda o transporte interinsular: base imponible hasta 52.800 € / 84.480 €.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe percibir el complemento de difícil o de muy difícil cobertura, conforme a la legislación aplicable en el sector público de la Administración de la comunidad autónoma de las Illes Balears, durante todo el periodo impositivo o más de la mitad de este periodo.
* También pueden aplicarla los contribuyentes que ocupen puestos de trabajo de la Policía Nacional o de la Guardia Civil con destino efectivo en las Illes Balears durante todo el periodo impositivo o más de la mitad de este periodo.
* Los gastos deducibles son los satisfechos en el ejercicio por adquisición, construcción o alquiler de la vivienda en las Illes Balears, o por transporte aéreo o marítimo interinsular.
* En el supuesto de adquisición o construcción, el inmueble debe constituir la vivienda habitual del contribuyente y solo son deducibles los intereses inherentes a los préstamos con garantía hipotecaria de la vivienda construida o adquirida.
* Este tramo exige que la base imponible total supere 33.000 euros en tributación individual y 52.800 euros en tributación conjunta.
* Si el destino efectivo es la isla de Mallorca, los límites máximos de la deducción se reducen un 30 %; si es la isla de Formentera, se incrementan un 30 %.
* Si en un mismo periodo impositivo hay destino en diferentes islas, los límites máximos de la deducción se prorratean en función de los días de destino en cada una de las islas.

Cifras y su texto literal:
* `cuantia.porcentaje`: «40 % de los gastos satisfechos durante el ejercicio»
* `cuantia.tope_individual`: «el límite máximo de la deducción es de 1.000 euros»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 84.480 euros en el de tributación conjunta»
* `limite_renta.desde`: «supere el importe de 33.000 euros»

Duda: la ficha no puede comprobar la condición de percibir el complemento de difícil o muy difícil cobertura ni el destino efectivo, porque no son datos del catálogo de condiciones
Caso: un contribuyente sin complemento de difícil cobertura y con 4.000 euros de gastos de alquiler: el kernel le aplicaría la deducción aunque el texto no se la reconoce
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4].

Duda: el tramo se abre con una base imponible total superior a 33.000 euros en individual y a 52.800 en conjunta, pero la ficha solo admite un umbral de entrada
Caso: matrimonio en tributación conjunta con base imponible total de 40.000 euros: supera el umbral de entrada individual tomado en la ficha (33.000) y quedaría en el tramo de 1.000 euros, aunque el texto lo sitúa en el tramo de 2.000 euros al no superar los 52.800 de la conjunta
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4]. -/
def gastosViviendaTransporteInterinsularTramoSuperior : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 1000) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), desde := some (euros 33000), desdeIncluido := false } }

example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := eurosConCentimos 32999 99, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosViviendaTransporteInterinsularTramoSuperior.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 400 := by decide

end LeyEspanola.Territorial.Fichas.IllesBalears
