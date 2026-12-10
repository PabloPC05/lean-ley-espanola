import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de Illes Balears, generadas por el pipeline de fichas

Texto: Decreto Legislativo 1/2014, de 6 de junio, texto refundido de las disposiciones legales de la Comunidad Autónoma de las Illes Balears en materia de tributos cedidos por el Estado (`BOE-A-2014-6925`), en la redacción de `fuentes/es/BOE-A-2014-6925.md`. Citas:
`[Illes Balears 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas de `pipeline/fichas/balears/`, que
ha extraído un modelo y han pasado las comprobaciones deterministas de `pipeline/validar.py` (cada
cifra está literalmente en el texto y cada apartado está en una ficha o en «No formalizado»). No se
edita a mano: se corrige la ficha y se regenera.

Formalizado: 62 deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con 489 casos comprobados por el kernel.

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/balears-manual.md`):
* [Illes Balears 3quater] `incrementoInteresesHipotecariosTipoVariableViviendaHabitual`: La cuantía es la diferencia entre los intereses abonados en 2026 y los intereses abonados en 2025, es decir, una diferencia entre dos importes variables que no se puede expresar como porcentaje, importe fijo, escala ni tipo medio; sólo el tope de 400 euros por contribuyente es una cifra cerrada.

No formalizado:
- [Illes Balears 3quater.2] no formalizado: Establece una incompatibilidad con la deducción estatal por inversión en vivienda habitual de la disposición transitoria decimoctava de la Ley 35/2006, sin ninguna cifra ni umbral propio; no es una regla de cuantía ni de límite de renta comprobable con las reglas de esta ficha y su aplicación depende de otra norma.
- [Illes Balears 3quater.3] no formalizado: Sólo impone la justificación del incremento del coste mediante certificado bancario y su conservación a disposición de la administración tributaria, sin ninguna magnitud cifrada; queda recogido como requisito de la ficha, no como regla de cálculo.
- [Illes Balears 4sexties.2] no formalizado: Es una enumeración de las clases de gasto deducible (IBI, tasa de residuos, suministros, comunidad, conservación y mantenimiento, gastos judiciales de recuperación de la posesión) sin importes ni porcentajes; no contiene una regla de cuantía comprobable por sí misma y su contenido se recoge como requisito de destino del gasto en la ficha.
- [Illes Balears 5.2] no formalizado: Solo regula la acreditación documental de la donación (certificado de la entidad donataria y resolución de la consejería en el caso de entidades sin finalidad lucrativa), sin fijar ninguna cuantía ni límite comprobable; sus exigencias se recogen como requisitos de la ficha.
- [Illes Balears 5quater.3] no formalizado: Solo establece una regla de incompatibilidad con la deducción del artículo 5 bis, sin cuantía ni límite propio que formalizar; se resuelve al integrar las deducciones.
- [Illes Balears 5sexties.2] no formalizado: Solo regula la acreditación documental de la donación mediante certificado de la entidad receptora; no contiene cuantía ni límite comprobable y se recoge como requisito de la ficha del apartado 1.
- [Illes Balears 6ter.5] no formalizado: Fija una regla de cálculo que combina dos importes (la mitad de la deducción de cada progenitor según sus hijos preexistentes y, en conjunta, la suma de lo que correspondería a cada uno en individual); no es un importe fijo, un porcentaje, una escala ni un tipo medio aplicable a una magnitud.
- [Illes Balears 6ter.6] no formalizado: Regula la solicitud del abono anticipado de la deducción y su regularización al presentar la declaración; no contiene cuantía ni límite de renta.
- [Illes Balears 6ter.7] no formalizado: Regula la prioridad de esta deducción frente a otras autonómicas y el abono del importe no deducible por insuficiencia de cuota; no contiene cuantía ni límite de renta.
- [Illes Balears 6ter.9] no formalizado: Califica la renta imputable de los apartados 6 y 7 como prestación pública por nacimiento a efectos del artículo 7.h) de la Ley 35/2006; no establece cuantía ni límite.
- [Illes Balears 6quater.4] no formalizado: Cuando los dos contribuyentes con derecho tienen distinto número de hijos preexistentes, cada uno aplica la mitad de la deducción que le corresponda según ese número y, en declaración conjunta, la deducción es la suma de ambas; es una regla de reparto entre dos cálculos distintos, no un importe, porcentaje ni límite que la ficha pueda expresar.
- [Illes Balears 6quater.6] no formalizado: Regula la prelación de la deducción frente a otras deducciones autonómicas y la solicitud de abono del importe no deducido por insuficiencia de cuota; no fija cuantía ni límite de renta.
- [Illes Balears 6quater.9] no formalizado: Califica la renta imputable del abono como prestación pública por adopción a los efectos del artículo 7.h) de la Ley 35/2006; es una remisión al tratamiento fiscal, sin cuantía ni límite propio.
- [Illes Balears 7.3] no formalizado: Regula la pérdida del beneficio fiscal por incumplimiento de los requisitos de las letras a), c), e) y f) del apartado 2, con inclusión de la cuota dejada de ingresar e intereses de demora; es una regla de regularización sin cuantía ni límite propio expresable en la ficha.
- [Illes Balears 7ter.5] no formalizado: Modifica los límites máximos del apartado 3 según la isla de destino: los reduce un 30 % para Mallorca y los incrementa un 30 % para Formentera, y los prorratea por días si el destino es en varias islas en el mismo periodo impositivo. Es un ajuste porcentual del tope que depende de la isla y de los días, y el esquema de cuantía no tiene campo para un tope corregido de ese modo.
-/

namespace LeyEspanola.Territorial.Fichas.IllesBalears

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4] Mejora de la calidad y sostenibilidad de la vivienda.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble debe estar situado en las Illes Balears y constituir o ir a constituir la vivienda habitual del contribuyente o de un arrendatario con contrato de alquiler suscrito con el contribuyente sometido a la legislación de arrendamientos urbanos.
* La inversión debe consistir en la instalación de equipos de generación o que permitan utilizar energías renovables que reduzcan el consumo de energía convencional térmica o eléctrica del edificio.
* La inversión debe consistir en la mejora de las instalaciones de suministro e instalación de mecanismos que favorezcan el ahorro de agua, en redes de saneamiento separativas u otros sistemas de reutilización de aguas grises y pluviales en el edificio o en la parcela, o en sistemas que reduzcan el volumen de vertido al alcantarillado.
* La inversión debe mejorar como mínimo en un nivel la calificación de eficiencia energética de la vivienda habitual.
* Se requiere el registro de los certificados de eficiencia energética de la vivienda conforme al Real decreto 235/2013, antes y después de realizar las inversiones.
* Si el contribuyente es el arrendador, la duración del contrato de arrendamiento con un mismo arrendatario debe ser igual o superior a un año.
* Si el contribuyente es el arrendador, debe haberse constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994 a favor del Instituto Balear de la Vivienda.
* Si el contribuyente es el arrendador, debe declarar en el IRPF el rendimiento del arrendamiento como rendimientos del capital inmobiliario.
* Si el contribuyente es el arrendador, no debe repercutir en el arrendatario el coste de las inversiones.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 50% del importe de las inversiones»
* `cuantia.base_maxima`: «con un límite máximo de 10.000 euros por periodo impositivo»
* `limite_renta.individual`: «la base imponible total del contribuyente no podrá superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «ni el importe de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no aclara si el límite de 10.000 euros de base es por contribuyente o por vivienda cuando la inversión la satisfacen varios titulares.
Caso: Dos cotitulares de la misma vivienda que satisfacen 10.000 euros cada uno: si el límite es por vivienda, la base conjunta es 10.000 euros; si es por contribuyente, la base alcanza 20.000 euros.
Fuente: [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4].

Duda: El texto no precisa en qué periodo impositivo se entiende realizada la inversión cuando el pago se fracciona entre años, ni si cabe aplicar la parte proporcional.
Caso: Obra contratada en diciembre de 2024 y pagada en un 40 % en 2024 y un 60 % en 2025: el texto no dice si se deduce en 2024 el importe pagado ese año o el total.
Fuente: [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4].

Duda: El texto no indica qué certificado sirve de referencia para acreditar la mejora de un nivel cuando la vivienda no disponía de certificado de eficiencia energética antes de la inversión.
Caso: Vivienda sin certificado previo que tras la obra obtiene calificación B: el texto no resuelve si se cumple el requisito de mejora de nivel.
Fuente: [Illes Balears 3.1] [Illes Balears 3.2] [Illes Balears 3.3] [Illes Balears 3.4]. -/
def mejoraCalidadSostenibilidadVivienda : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, baseMaxima := some (euros 10000) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 5000 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : mejoraCalidadSostenibilidadVivienda.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 3bis.1] [Illes Balears 3bis.2] Arrendamiento de vivienda habitual en Illes Balears (menores de 36 y mayores de 65 años).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Ser arrendatario de una vivienda habitual situada en el territorio de las Illes Balears.
* Tener menos de treinta y seis años o, siendo mayor de sesenta y cinco años, no ejercer ninguna actividad laboral o profesional.
* Que se trate de la vivienda habitual del contribuyente, ocupada efectivamente por él, y que la duración del contrato de arrendamiento sea igual o superior a un año.
* Que, durante al menos la mitad del periodo impositivo, ni el contribuyente ni los miembros de su unidad familiar sean titulares del pleno dominio o de un derecho real de uso o disfrute de otra vivienda próxima a la arrendada, salvo que esté ubicada fuera de las Illes Balears o en otra isla, o que genere rendimientos del capital inmobiliario para ellos en el mismo periodo impositivo.
* Que el contribuyente no tenga derecho en el mismo periodo impositivo a ninguna deducción por inversión en vivienda habitual.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 530 euros anuales»
* `limite_renta.individual`: «de 33.000 euros en el de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»

Duda: En tributación conjunta el texto limita el beneficio a los miembros que cumplan las condiciones y por las cuantías efectivamente satisfechas por estos, pero no aclara si el máximo anual se aplica una sola vez por declaración o a cada miembro que cumpla los requisitos.
Caso: Matrimonio en tributación conjunta en el que ambos cónyuges son arrendatarios menores de 36 años y han pagado 4.000 euros cada uno: con un tope único la deducción sería de 530 euros; con tope por miembro, de 1.060 euros.
Fuente: [Illes Balears 3bis.1] [Illes Balears 3bis.2]. -/
def arrendamientoViviendaHabitual : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 530) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 530 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3bis.3] Arrendamiento de vivienda habitual para menores de 30, personas con discapacidad, familias numerosas o monoparentales y autónomos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que el contribuyente sea menor de treinta años.
* Alternativamente, que tenga reconocido un grado de discapacidad, tenga derecho al mínimo por discapacidad de ascendientes o descendientes en el impuesto sobre la renta de las personas físicas, integre una familia numerosa o una familia monoparental de las previstas en la Ley 8/2018, o sea trabajador autónomo dado de alta en el régimen especial de trabajadores autónomos o por cuenta propia de la Seguridad Social durante un mínimo de días del periodo impositivo.
* Que se cumplan los requisitos establecidos en el apartado 1 del artículo, relativos a la vivienda habitual arrendada, a la ausencia de otra vivienda próxima y a no tener derecho a deducción por inversión en vivienda habitual.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se podrá deducir el 20 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 650 euros anuales»
* `limite_renta.individual`: «de 33.000 euros en el de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta» -/
def arrendamientoViviendaHabitualColectivos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 650) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 650 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualColectivos.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 3bis.3] Arrendamiento de vivienda habitual con límites de renta incrementados para familias numerosas y monoparentales.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que el contribuyente sea arrendatario de su vivienda habitual en las Illes Balears en las condiciones del apartado 1 del artículo.
* Que el contribuyente integre una familia numerosa en los términos de la Ley 8/2018 o una familia monoparental de las previstas en el artículo 7.7 de esa ley.
* Que la base imponible total no supere los límites del apartado 2 incrementados en el porcentaje previsto para este colectivo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se podrá deducir el 20 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 650 euros anuales»
* `limite_renta.individual`: «de 33.000 euros en el de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que se refiere el apartado 2 de este artículo se incrementarán en un 20 %» -/
def arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 650) }
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) } }

example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 650 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 3bis.3] Arrendamiento de vivienda habitual con límites de renta incrementados para familias numerosas de categoría especial.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que el contribuyente sea arrendatario de su vivienda habitual en las Illes Balears en las condiciones del apartado 1 del artículo.
* Que el contribuyente integre una familia numerosa de categoría especial en los términos de la Ley 8/2018.
* Que la base imponible total no supere los límites del apartado 2 incrementados en el porcentaje previsto para este colectivo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se podrá deducir el 20 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 650 euros anuales»
* `limite_renta.individual`: «de 33.000 euros en el de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, en un 30 %» -/
def arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 650) }
    limite := { individual := some (euros 42900), conjunta := some (euros 68640) } }

example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 650 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 200 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : arrendamientoViviendaHabitualFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 3ter] Subvenciones por daños de emergencias de protección civil.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general rendimientos correspondientes a subvenciones o ayudas públicas.
* Las subvenciones o ayudas deben haber sido otorgadas por la comunidad autónoma de las Illes Balears.
* Las subvenciones o ayudas deben compensar daños que lleven causa de emergencias declaradas por el Consejo de Ministros como zonas afectadas gravemente por una emergencia de protección civil, de acuerdo con el artículo 23 de la Ley 17/2015, de 9 de julio.

Cifras y su texto literal:
* `cuantia.tipo`: «El importe de esta deducción será el resultado de aplicar el tipo mediano de gravamen al importe de la subvención en la base liquidable.»

Duda: El texto no precisa si el tipo mediano de gravamen que debe aplicarse es el autonómico o el general, ni cómo se obtiene ese tipo mediano.
Caso: Un contribuyente con base liquidable general de 60.000 euros: el tipo mediano autonómico y el estatal difieren, y la deducción resulta de importe distinto según cuál se aplique.
Fuente: [Illes Balears 3ter].

Duda: No se aclara si el tipo mediano se aplica sobre la subvención íntegra o solo sobre la parte de ella integrada en la base liquidable general.
Caso: Subvención de 10.000 euros de la que 4.000 euros quedan en la base general y 6.000 euros en la base del ahorro: aplicar el tipo mediano sobre 10.000 o sobre 4.000 da cuantías diferentes.
Fuente: [Illes Balears 3ter]. -/
def subvencionesEmergenciasProteccionCivil : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesEmergenciasProteccionCivil.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3quinquies.1] Subvenciones por la guerra en Oriente Medio integradas en la base imponible general.

Solo para los ejercicios 2026: fuera de ellos no se aplica (la ficha no lo comprueba).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar el importe de la subvención o ayuda en la base imponible general del IRPF.
* La subvención o ayuda debe haber sido otorgada por la Comunidad Autónoma de las Illes Balears.
* La subvención o ayuda debe tener por objeto paliar el impacto provocado por la guerra en Oriente Medio.

Cifras y su texto literal:
* `ejercicios`: «durante el año 2026»

Duda: El texto no aclara si el tipo medio de gravamen autonómico que se aplica es el de la base liquidable general o el de la base liquidable total del contribuyente.
Caso: Un contribuyente con 30.000 euros de base liquidable general y 50.000 euros de base del ahorro obtiene distinto resultado según se tome el tipo medio de la general o el del conjunto.
Fuente: [Illes Balears 3quinquies.1].

Duda: El texto vincula la ayuda al año 2026 pero no precisa si la deducción se aplica en el ejercicio 2026 o en el ejercicio en que se integra efectivamente la subvención.
Caso: Una ayuda concedida en 2026 e integrada en la declaración de 2027: el texto no dice en cuál de los dos ejercicios se deduce.
Fuente: [Illes Balears 3quinquies.1]. -/
def subvencionesGuerraOrienteMedioBaseGeneral : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesGuerraOrienteMedioBaseGeneral.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3quinquies.2] Subvenciones por la guerra en Oriente Medio incluidas en rendimientos de actividades económicas.

Solo para los ejercicios 2026: fuera de ellos no se aplica (la ficha no lo comprueba).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La subvención o ayuda debe formar parte de los rendimientos de actividades económicas del contribuyente.
* La subvención o ayuda debe haber sido otorgada por la Comunidad Autónoma de las Illes Balears.
* La subvención o ayuda debe tener por objeto paliar el impacto provocado por la guerra en Oriente Medio.
* La base de la deducción es la parte proporcional del rendimiento neto reducido que corresponde a la ayuda respecto del total de ingresos íntegros.

Cifras y su texto literal:
* `ejercicios`: «durante el año 2026»

Duda: El texto no detalla cómo se calcula la parte proporcional del rendimiento neto reducido que corresponde a la ayuda.
Caso: Un contribuyente con 100.000 euros de ingresos íntegros y una ayuda de 20.000 euros: el texto no dice si la proporción se calcula sobre ingresos íntegros o sobre rendimiento neto previo ni si se aplica antes o después de la reducción.
Fuente: [Illes Balears 3quinquies.2].

Duda: El texto no aclara si el tipo medio de gravamen autonómico que se aplica es el de la base liquidable general o el de la base liquidable total del contribuyente.
Caso: Un contribuyente con rendimientos de actividades económicas y rentas del ahorro obtiene distinto resultado según se tome el tipo medio de la general o el del conjunto.
Fuente: [Illes Balears 3quinquies.2]. -/
def subvencionesGuerraOrienteMedioActividadesEconomicas : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesGuerraOrienteMedioActividadesEconomicas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 3sexties] Ayuda pública a personas afectadas por la talidomida.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general del IRPF el importe de la ayuda pública destinada a las personas afectadas por la talidomida en España.
* La ayuda debe ser la percibida por los afectados por la talidomida en España en el periodo que delimita la norma.

Duda: El texto fija el año de inicio pero no un año final de vigencia de la deducción.
Caso: Un contribuyente que integre la ayuda en la base imponible general del ejercicio 2027: el texto no permite saber si la deducción sigue vigente ese año.
Fuente: [Illes Balears 3sexties].

Duda: No se precisa qué tipo medio de gravamen debe aplicarse ni cómo se determina la base liquidable sobre la que se calcula.
Caso: Un contribuyente con base liquidable general y base liquidable del ahorro que integra la ayuda en la base general: el importe deducible cambia según se aplique el tipo medio de la base general o el tipo medio de la base del ahorro.
Fuente: [Illes Balears 3sexties].

Duda: El texto no dice cómo se aplica la deducción en tributación conjunta ni si se reparte entre los contribuyentes de la unidad familiar.
Caso: Matrimonio en tributación conjunta en el que solo uno de los cónyuges es afectado por la talidomida: el texto no aclara si la deducción se calcula una sola vez ni si se prorratea.
Fuente: [Illes Balears 3sexties]. -/
def ayudaTalidomida : Ficha :=
  { cuantia := .tipoMedio none }

example : ayudaTalidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : ayudaTalidomida.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : ayudaTalidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : ayudaTalidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 4.1] [Illes Balears 4.2] [Illes Balears 4.3] Gastos en libros de texto (régimen general).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe cursar el segundo ciclo de educación infantil, la educación primaria, la educación secundaria obligatoria, el bachillerato o ciclos formativos de formación profesional específica.
* Solo se tienen en cuenta los hijos que den derecho al mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El gasto debe estar justificado con facturas o documentos equivalentes, que se mantienen a disposición de la administración tributaria.
* Si los hijos conviven con ambos padres y estos optan por tributación individual, la deducción se prorratea por partes iguales entre ambos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 100% de los importes destinados a estos gastos»
* `cuantia.tope_por_unidad`: «hasta el límite máximo de 220 euros por hijo»
* `limite_renta.individual`: «de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta» -/
def gastosLibrosTexto : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topePorUnidad := some (euros 220) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 440 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 660 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 220 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 220 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosLibrosTexto.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 110 := by decide

/-- [Illes Balears 4.4] Gastos en libros de texto con límite reforzado (menores de 30 años, discapacidad o trabajador autónomo).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente es menor de 30 años, o tiene reconocido un grado de discapacidad igual o superior al 33 %, o tiene derecho al mínimo por discapacidad de ascendientes o descendientes en el IRPF, o es trabajador autónomo de alta en el régimen especial de trabajadores autónomos o por cuenta propia de la Seguridad Social que proceda un mínimo de 183 días a lo largo del periodo impositivo.
* Se cumplen los requisitos generales de estudios, mínimo por descendientes y justificación documental del gasto.
* Si los hijos conviven con ambos padres y estos optan por tributación individual, la deducción se prorratea por partes iguales entre ambos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 100% de los importes destinados a estos gastos»
* `cuantia.tope_por_unidad`: «el límite máximo a que hace referencia el apartado 1 de este artículo será de 350 euros por hijo»
* `limite_renta.individual`: «de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto exige que el trabajador autónomo «proceda un mínimo de 183 días a lo largo del periodo impositivo» sin precisar si cuentan los días de alta efectiva o de cotización
Caso: Autónomo de alta solo 100 días del periodo impositivo: según se computen días de alta o de cotización efectiva cambia el derecho al límite de 350 euros por hijo
Fuente: [Illes Balears 4.4]. -/
def gastosLibrosTextoLimiteReforzado : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topePorUnidad := some (euros 350) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 700 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1050 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosLibrosTextoLimiteReforzado.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 175 := by decide

/-- [Illes Balears 4.4] Gastos en libros de texto para familias numerosas o monoparentales.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente es el padre, la madre o los padres que conviven con los hijos sometidos a la patria potestad y que integran una familia numerosa en los términos del artículo 6 de la Ley 8/2018, o una familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018.
* Se cumplen los requisitos generales de estudios, mínimo por descendientes y justificación documental del gasto.
* Si los hijos conviven con ambos padres y estos optan por tributación individual, la deducción se prorratea por partes iguales entre ambos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 100% de los importes destinados a estos gastos»
* `cuantia.tope_por_unidad`: «el límite máximo a que hace referencia el apartado 1 de este artículo será de 350 euros por hijo»
* `limite_renta.individual`: «de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que se refiere el apartado 3 de este artículo se incrementarán en un 20%»

Duda: El texto no aclara si el 30 % previsto para las familias numerosas de categoría especial sustituye al 20 % o se acumula a él
Caso: Familia numerosa de categoría especial con base imponible total de 45.000 euros en tributación individual: con el 30 % el límite es 42.900 euros y no tiene derecho; con un 50 % acumulado el límite es 49.500 euros y sí lo tiene
Fuente: [Illes Balears 4.4]. -/
def gastosLibrosTextoFamiliasNumerosasMonoparentales : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topePorUnidad := some (euros 350) }
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 700 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1050 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosLibrosTextoFamiliasNumerosasMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 175 := by decide

/-- [Illes Balears 4.4] Gastos en libros de texto para familias numerosas de categoría especial.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente es el padre, la madre o los padres que conviven con los hijos sometidos a la patria potestad y que integran una familia numerosa de categoría especial en los términos del artículo 6 de la Ley 8/2018.
* Se cumplen los requisitos generales de estudios, mínimo por descendientes y justificación documental del gasto.
* Si los hijos conviven con ambos padres y estos optan por tributación individual, la deducción se prorratea por partes iguales entre ambos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 100% de los importes destinados a estos gastos»
* `cuantia.tope_por_unidad`: «el límite máximo a que hace referencia el apartado 1 de este artículo será de 350 euros por hijo»
* `limite_renta.individual`: «de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, en un 30%»

Duda: El texto no aclara si el 30 % de las familias numerosas de categoría especial sustituye al 20 % o se acumula a él
Caso: Familia numerosa de categoría especial con base imponible total de 45.000 euros en tributación individual: con el 30 % el límite es 42.900 euros y no tiene derecho; con un 50 % acumulado el límite es 49.500 euros y sí lo tiene
Fuente: [Illes Balears 4.4]. -/
def gastosLibrosTextoFamiliasNumerosasCategoriaEspecial : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topePorUnidad := some (euros 350) }
    limite := { individual := some (euros 42900), conjunta := some (euros 68640) }
    seProrratea := true }

example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 700 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1050 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 350 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 350 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosLibrosTextoFamiliasNumerosasCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 175 := by decide

/-- [Illes Balears 4bis.1] [Illes Balears 4bis.2] [Illes Balears 4bis.3] Aprendizaje extraescolar de idiomas extranjeros.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben destinarse al aprendizaje extraescolar de idiomas extranjeros de los hijos.
* Los hijos deben cursar los estudios a que se refiere el artículo 4.
* Solo se tienen en cuenta los hijos que, a su vez, den derecho al mínimo por descendientes regulado en el artículo 58 de la Ley 35/2006.
* La aplicación de la deducción exige justificación documental mediante las facturas o los documentos equivalentes correspondientes.
* Esas facturas o documentos equivalentes deben mantenerse a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se deducirá el 15 %»
* `cuantia.tope_por_unidad`: «con el límite de 110 euros por hijo»
* `limite_renta.individual`: «33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «52.800 euros en el caso de tributación conjunta»

Duda: El texto ordena prorratear la deducción por partes iguales entre los padres en tributación individual, pero no dice si el límite de 110 euros por hijo se reparte también o se aplica íntegro a cada uno.
Caso: Un hijo con 1.500 euros de gasto y ambos padres en tributación individual: si el límite se reparte, cada uno deduce 82,50 euros (la mitad de 1.500 por el 15 % = 112,50, topado en 55); si no se reparte, cada uno deduce 112,50 o 110 euros.
Fuente: [Illes Balears 4bis.1] [Illes Balears 4bis.2] [Illes Balears 4bis.3]. -/
def aprendizajeExtraescolarIdiomas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 110) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 220 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 330 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 110 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : aprendizajeExtraescolarIdiomas.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 55 := by decide

/-- [Illes Balears 4ter.1] [Illes Balears 4ter.2] [Illes Balears 4ter.3] Deducción por descendientes que cursan estudios superiores fuera de la isla de residencia.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El descendiente debe depender económicamente del contribuyente.
* El descendiente debe cursar estudios universitarios, enseñanzas artísticas superiores, formación profesional de grado superior, enseñanzas profesionales de artes plásticas y diseño de grado superior, enseñanzas deportivas de grado superior o cualquier otro estudio considerado educación superior por la legislación orgánica estatal en materia de educación.
* Los estudios deben cursarse fuera de la isla del archipiélago balear en la que se encuentra la residencia habitual del contribuyente.
* Solo se tienen en cuenta los descendientes que a su vez dan derecho al mínimo por descendientes del artículo 58 de la Ley 35/2006.
* Los estudios deben completar un curso académico o un mínimo de treinta créditos.
* El descendiente que genera el derecho no debe obtener durante el ejercicio rentas superiores a 8.000 euros.

Cifras y su texto literal:
* `cuantia.por_unidad`: «una deducción de 1.800 euros por cada descendente»
* `cuantia.tope_cuota_porcentaje`: «con el límite del 50 % de la cuota íntegra autonómica»
* `limite_renta.individual`: «sea superior a 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «o a 52.800 en el caso de tributación conjunta»

Duda: El texto no dice si los 8.000 euros de rentas del descendiente se refieren a rentas brutas o netas, ni si incluyen rendimientos exentos.
Caso: Descendiente con 7.500 euros de rendimientos netos y 9.000 brutos: según el criterio, se pierde o se mantiene la deducción.
Fuente: [Illes Balears 4ter.1] [Illes Balears 4ter.2] [Illes Balears 4ter.3].

Duda: El texto no aclara cómo se reparte la deducción cuando los ascendientes tributan de forma conjunta, ya que el prorrateo solo se prevé para tributación individual.
Caso: Dos ascendientes que conviven con el descendiente y tributan conjuntamente: no se sabe si la deducción es única o duplicada.
Fuente: [Illes Balears 4ter.1] [Illes Balears 4ter.2] [Illes Balears 4ter.3]. -/
def descendientesEstudiosSuperioresFueraDeLaIsla : Ficha :=
  { cuantia := .fija (euros 1800) none
    topeCuota := some 5000
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2500 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2500 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide
example : descendientesEstudiosSuperioresFueraDeLaIsla.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 500 := by decide

/-- [Illes Balears 4quater.1] [Illes Balears 4quater.4] Seguro de impago de rentas de viviendas arrendadas.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que las primas aseguren total o parcialmente el impago de las rentas del arrendamiento a terceros de inmuebles destinados a vivienda situados en las Illes Balears.
* Que la duración inicial del contrato de arrendamiento con un mismo arrendatario sea igual o superior a un año, sin perjuicio de las prórrogas obligatorias para el arrendador.
* Que se haya constituido el depósito de la fianza a favor del Instituto Balear de la Vivienda.
* Que el contribuyente declare el rendimiento de las rentas del arrendamiento como rendimientos del capital inmobiliario.
* Que se arriende la totalidad de la vivienda en un único contrato.
* Que se justifique documentalmente mediante los contratos, facturas o documentos equivalentes, que se deben mantener a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «correspondiente al 75 % de los gastos satisfechos por el contribuyente»
* `cuantia.tope_individual`: «con un máximo de 440 euros anuales»
* `limite_renta.individual`: «de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el caso de tributación conjunta»

Duda: El texto no aclara si el máximo de 440 euros es por cada inmueble arrendado o el límite conjunto del contribuyente, pese a referirse a uno o varios inmuebles.
Caso: Contribuyente con tres viviendas arrendadas y 400 euros de primas por cada una: 440 euros si el tope es conjunto y 1.320 euros si es por inmueble.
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

/-- [Illes Balears 4quater.2] [Illes Balears 4quater.4] Seguros de daños, conservación y gastos de la vivienda arrendada.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que los gastos sean primas de seguros de daños, gastos de conservación y reparación, resto de gastos inherentes a la comunidad de propietarios, gastos tributarios, gastos de formalización de los contratos de arrendamiento o gastos para obtener certificados de eficiencia energética, relacionados con las viviendas arrendadas.
* Que se trate de viviendas situadas en las Illes Balears.
* Que la vivienda no se haya arrendado durante, como mínimo, los dos ejercicios fiscales inmediatamente anteriores al ejercicio fiscal en que se aplique la deducción.
* Que el importe de la renta del arrendamiento para cada arrendatario no sea superior a 15 euros mensuales por metro cuadrado de superficie útil de la vivienda arrendada.
* Que los gastos se satisfagan en el mismo periodo impositivo.
* Que la duración inicial del contrato de arrendamiento con un mismo arrendatario sea igual o superior a un año, sin perjuicio de las prórrogas obligatorias para el arrendador.
* Que se haya constituido el depósito de la fianza a favor del Instituto Balear de la Vivienda.
* Que el contribuyente declare el rendimiento de las rentas del arrendamiento como rendimientos del capital inmobiliario.
* Que la deducción se aplique por una sola vez en el primer ejercicio fiscal en que se verifiquen todos los requisitos.
* Que se arriende la totalidad de la vivienda en un único contrato.
* Que se justifique documentalmente mediante los contratos, facturas o documentos equivalentes, que se deben mantener a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «correspondiente al 50 % de los gastos satisfechos por el contribuyente durante el ejercicio en concepto de primas de seguros de daños»
* `cuantia.tope_individual`: «con un máximo de 1.500 euros»
* `limite_renta.individual`: «de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el caso de tributación conjunta»

Duda: El texto no dice si el máximo de 1.500 euros es por vivienda arrendada o el límite conjunto del contribuyente.
Caso: Contribuyente con dos viviendas y 2.000 euros de gastos en cada una: 1.500 euros si el tope es conjunto y 3.000 euros si es por vivienda.
Fuente: [Illes Balears 4quater.2] [Illes Balears 4quater.4]. -/
def seguroDanosConservacionViviendaArrendada : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 1500) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1500 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : seguroDanosConservacionViviendaArrendada.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 4quater.2] [Illes Balears 4quater.4] Seguros de daños y gastos de la vivienda arrendada a la Administración autonómica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que la vivienda se arriende a la Administración de la comunidad autónoma de las Illes Balears o a un ente integrante del sector público instrumental de esta administración para su subarrendamiento a los beneficiarios correspondientes en el marco de los programas de Alquiler Seguro u otros específicos aprobados al efecto por la comunidad autónoma.
* Que se cumplan todos los requisitos aplicables a la deducción del apartado 2, incluidos los de las letras a), b) y c) del apartado 1.
* Que la vivienda no se haya arrendado durante, como mínimo, los dos ejercicios fiscales inmediatamente anteriores al ejercicio fiscal en que se aplique la deducción.
* Que el importe de la renta del arrendamiento para cada arrendatario no sea superior a 15 euros mensuales por metro cuadrado de superficie útil de la vivienda arrendada.
* Que los gastos se satisfagan en el mismo periodo impositivo.
* Que la deducción se aplique por una sola vez en el primer ejercicio fiscal en que se verifiquen todos los requisitos.
* Que se arriende la totalidad de la vivienda en un único contrato.
* Que se justifique documentalmente mediante los contratos, facturas o documentos equivalentes, que se deben mantener a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «correspondiente al 50 % de los gastos satisfechos por el contribuyente durante el ejercicio en concepto de primas de seguros de daños»
* `cuantia.tope_individual`: «se tiene que incrementar hasta los 1.800 euros»
* `limite_renta.individual`: «de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el caso de tributación conjunta»

Duda: El texto no aclara si el tope de 1.800 euros sustituye al de 1.500 euros solo respecto de la vivienda arrendada a la Administración o si eleva el límite de toda la deducción del contribuyente.
Caso: Contribuyente con una vivienda arrendada a la Administración y otra a un particular, con 2.000 euros de gastos en cada una: 1.500 + 1.800 si el incremento es por vivienda, frente a un único tope de 1.800 para el conjunto.
Fuente: [Illes Balears 4quater.2] [Illes Balears 4quater.4]. -/
def seguroDanosConservacionArrendamientoAdministracion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 1800) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : seguroDanosConservacionArrendamientoAdministracion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 4quater.3] [Illes Balears 4quater.4] Renovación o nuevo arrendamiento de vivienda sin incremento de renta.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Que se trate de renovación temporal de arrendamientos de viviendas o de nuevos arrendamientos producidos antes del transcurso de seis meses desde la finalización del anterior.
* Que la renta exigible al arrendatario no se incremente, o se incremente como máximo de acuerdo con el índice de referencia para la actualización anual de los contratos de arrendamiento.
* Que se trate de viviendas situadas en las Illes Balears.
* Que la duración inicial del contrato de arrendamiento con un mismo arrendatario sea igual o superior a un año, sin perjuicio de las prórrogas obligatorias para el arrendador.
* Que se haya constituido el depósito de la fianza a favor del Instituto Balear de la Vivienda.
* Que el contribuyente declare el rendimiento de las rentas del arrendamiento como rendimientos del capital inmobiliario.
* Que la deducción se aplique por una sola vez.
* Que la cuantía se ajuste a la parte proporcional correspondiente al periodo impositivo cuando este no comprenda el año completo.
* Que se arriende la totalidad de la vivienda en un único contrato.
* Que se justifique documentalmente mediante los contratos, facturas o documentos equivalentes, que se deben mantener a disposición de la administración tributaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «equivalente al 50 % del rendimiento neto»
* `cuantia.tope_por_unidad`: «con un máximo anual de 800 euros o la parte proporcional correspondiente al periodo impositivo por vivienda»
* `cuantia.tope_individual`: «de 2.000 euros por contribuyente»
* `limite_renta.individual`: «de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el caso de tributación conjunta»

Duda: El texto no indica cómo se calcula la parte proporcional al periodo impositivo ni si el tope de 800 euros se refiere a cada vivienda y a cada ejercicio.
Caso: Renovación que solo genera rentas durante seis meses del periodo: 400 euros si se prorratea el tope de 800 y 800 euros si el tope es íntegro por vivienda.
Fuente: [Illes Balears 4quater.3] [Illes Balears 4quater.4]. -/
def renovacionArrendamientoVivienda : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 2000), topePorUnidad := some (euros 800) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1600 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2000 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : renovacionArrendamientoVivienda.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 4quinquies.1] [Illes Balears 4quinquies.2] Alquiler de vivienda por traslado temporal de isla de residencia.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El traslado debe producirse de la isla de residencia del contribuyente a otra isla del archipiélago balear en el ámbito de una misma relación laboral por cuenta ajena.
* El arrendamiento debe recaer sobre un inmueble destinado a vivienda del contribuyente y ocupado efectivamente por este.
* Debe haberse constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos, a favor del Instituto Balear de la Vivienda.
* El contribuyente debe identificar al arrendador en la autoliquidación del impuesto.
* El contribuyente debe poder justificar documentalmente ante la administración tributaria el gasto constitutivo de la base de la deducción y el resto de requisitos exigibles.
* El traslado temporal no puede superar los tres años de duración.
* En tributación conjunta la deducción se aplica a cada uno de los contribuyentes que trasladen su residencia en los términos del apartado 1.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 15 % de los gastos satisfechos por el contribuyente durante el ejercicio»
* `cuantia.tope_por_unidad`: «con un máximo de 440 euros anuales»
* `limite_renta.individual`: «no supere la cuantía de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 en el caso de tributación conjunta»

Duda: El texto no aclara si el máximo de 440 euros se aplica íntegro cuando el traslado y el alquiler solo cubren parte del ejercicio, ni si la deducción debe proporcionalizarse por días o meses.
Caso: Contribuyente que traslada su residencia el 1 de noviembre y paga 1.000 euros de renta en noviembre y diciembre: con el máximo íntegro deduce 150 euros; prorrateada por meses deduciría 25 euros.
Fuente: [Illes Balears 4quinquies.1] [Illes Balears 4quinquies.2].

Duda: El texto no precisa si el arrendamiento debe ser la vivienda habitual ni si cabe cuando el contribuyente mantiene otra vivienda en la isla de origen.
Caso: Contribuyente que conserva su vivienda familiar en la isla de origen y alquila un inmueble en la isla de destino: el texto solo exige que el inmueble esté destinado a vivienda y ocupado efectivamente, sin aclarar la coexistencia de ambas.
Fuente: [Illes Balears 4quinquies.1] [Illes Balears 4quinquies.2]. -/
def alquilerPorTrasladoTemporalDeIslaDeResidencia : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 440) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 880 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1320 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : alquilerPorTrasladoTemporalDeIslaDeResidencia.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 4sexties.1] [Illes Balears 4sexties.3] Gastos de inmueble ocupado ilegalmente o con lanzamiento suspendido.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser propietario del inmueble ocupado ilegalmente.
* Alternativamente, el inmueble debe tener suspendido el lanzamiento por encontrarse el arrendatario en situación de vulnerabilidad económica que le impida encontrar una alternativa para sí mismo y para las personas con quienes convive.
* En el caso de suspensión del lanzamiento, el arrendador debe tener derecho a deducir en la determinación de los rendimientos del capital inmobiliario del mismo ejercicio fiscal la deuda del arrendatario en concepto de saldo de dudoso cobro, conforme a la legislación estatal del impuesto sobre la renta de las personas físicas.
* Los gastos deben haber sido satisfechos por el contribuyente y ser de los relacionados en el apartado 2.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 40%»
* `cuantia.tope_individual`: «con el límite de 500 euros»
* `limite_renta.individual`: «la base imponible total del contribuyente no puede superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «el importe de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no aclara si el límite de 500 euros opera por inmueble o por contribuyente y ejercicio.
Caso: Un contribuyente con dos inmuebles ocupados ilegalmente y 3.000 euros de gastos en cada uno: si el tope es por inmueble deduce 1.000 euros; si es por contribuyente, 500 euros.
Fuente: [Illes Balears 4sexties.1] [Illes Balears 4sexties.3].

Duda: El texto no dice si la base del 40 % es la suma de todos los gastos del apartado 2 satisfechos en el ejercicio ni si se prorratea por el tiempo en que el inmueble estuvo ocupado o el lanzamiento suspendido.
Caso: Inmueble ocupado solo tres meses del año con 1.200 euros de gastos anuales: según se prorratee o no, la deducción pasa de 480 euros a 120 euros (antes de aplicar el tope de 500).
Fuente: [Illes Balears 4sexties.1] [Illes Balears 4sexties.3]. -/
def gastosInmuebleOcupadoIlegalmente : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 500) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosInmuebleOcupadoIlegalmente.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 400 := by decide

/-- [Illes Balears 5.1] Donaciones para investigación, desarrollo científico o tecnológico e innovación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación debe ser dineraria y realizarse durante el periodo impositivo.
* La donación debe destinarse a financiar la investigación, el desarrollo científico o tecnológico, o la innovación.
* La donación debe hacerse a favor de la Administración de la comunidad autónoma de las Illes Balears o de las entidades instrumentales que dependen de ella cuya finalidad esencial sea la investigación, el desarrollo científico o tecnológico, o la innovación.
* La donación también puede hacerse a favor de la Universidad de las Illes Balears.
* También se admite la donación a entidades sin finalidad lucrativa de los artículos 2 y 3 de la Ley 49/2002, de 23 de diciembre, siempre que su fin exclusivo o principal sea la investigación, el desarrollo científico o tecnológico, o la innovación en el territorio de las Illes Balears y estén inscritas en el Registro Único de Fundaciones de las Illes Balears.
* También se admite la donación a entidades parcialmente exentas del impuesto sobre sociedades del artículo 9.3 de la Ley 27/2014, de 27 de noviembre.
* La efectividad de la donación en cada periodo impositivo debe acreditarse mediante un certificado de la entidad donataria.
* En el caso de entidades sin finalidad lucrativa, se exige además que la consejería competente en materia de investigación, desarrollo científico o tecnológico, o innovación declare mediante resolución que la entidad donataria verifica los requisitos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 25% de las donaciones dinerarias que se realicen durante el periodo impositivo»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 15% de la cuota íntegra autonómica»

Duda: El texto no aclara si el límite del 15 % de la cuota íntegra autonómica se aplica al conjunto de todas las donaciones del periodo o donación a donación.
Caso: Donaciones de 4.000 euros a la Universidad de las Illes Balears y de 4.000 euros a una fundación inscrita: con el 25 % salen 1.000 euros de deducción; si la cuota íntegra autonómica es 5.000 euros, el límite conjunto es 750 euros y la deducción se recorta, mientras que aplicado por separado cada donación no llegaría al límite.
Fuente: [Illes Balears 5.1]. -/
def donacionesInvestigacionDesarrolloCientificoInnovacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500 }
    topeCuota := some 1500 }

example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 750 := by decide
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloCientificoInnovacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 150 := by decide

/-- [Illes Balears 5bis.1] [Illes Balears 5bis.2] [Illes Balears 5bis.3] Deducción por donaciones y mecenazgo cultural, científico y de desarrollo tecnológico.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las donaciones, cesiones de uso o comodatos y los convenios de colaboración empresarial deben efectuarse de acuerdo con lo que dispone la Ley 3/2015, de 23 de marzo.
* Cuando la cesión de uso o el contrato de comodato tenga una duración inferior a un año, la deducción debe prorratearse en función del número de días del periodo anual.
* Cuando la duración de la cesión de uso o del comodato sea superior a un año, la deducción no puede aplicarse a más de tres ejercicios.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 15 % de las cuantías en que se valoren las donaciones»
* `cuantia.tope_individual`: «El límite de la deducción aplicable es de 660 euros por ejercicio.»
* `limite_renta.individual`: «no exceda de la cuantía de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no aclara si el límite de 660 euros por ejercicio se aplica al importe ya prorrateado por días o al importe íntegro de la donación o cesión.
Caso: Comodato de seis meses por el que se valora una cesión de 8.000 euros: el 15 % son 1.200 euros; si primero se prorratea por 182 días la base baja a 3.989,04 euros y la deducción a 598,36 euros, sin alcanzar el tope; si se prorratea después, la deducción de 1.200 euros queda limitada a 660 euros y el prorrateo daría 329,05 euros.
Fuente: [Illes Balears 5bis.1] [Illes Balears 5bis.2] [Illes Balears 5bis.3].

Duda: El texto no precisa si los tres ejercicios a los que puede aplicarse una cesión de más de un año han de ser consecutivos ni si el límite de 660 euros es por cada uno de ellos.
Caso: Comodato de cinco años sobre un inmueble: no se resuelve si el contribuyente puede elegir tres ejercicios no consecutivos y si en cada uno deduce hasta 660 euros o si ese tope se reparte entre los tres.
Fuente: [Illes Balears 5bis.1] [Illes Balears 5bis.2] [Illes Balears 5bis.3]. -/
def donacionesMecenazgoCultural : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 660) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : donacionesMecenazgoCultural.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 5bis.4] Deducción por mecenazgo a favor de la Administración de la comunidad autónoma y sus entidades instrumentales.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El beneficiario del mecenazgo debe ser la Administración de la comunidad autónoma de las Illes Balears o cualquiera de las entidades instrumentales a que hace referencia la letra b) del artículo 4.1 de la Ley 3/2015.
* El proyecto o la actividad cultural objeto del mecenazgo debe constituir un proyecto propio de la Administración de la comunidad autónoma o de sus entidades instrumentales.
* No resultan aplicables los límites relativos a la base imponible del apartado 3 del artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se establece una deducción del 25% de las cuantías de las donaciones dinerarias»
* `cuantia.tope_individual`: «el límite máximo de la deducción aplicable será de 1.200 euros por ejercicio»

Duda: El texto remite al «resto de las condiciones del apartado 2» sin concretar si entre ellas está el prorrateo por días y la limitación a tres ejercicios, y esa remisión condiciona la cuantía cuando la cesión no es anual.
Caso: Donación dineraria a un ente instrumental de la comunidad autónoma de 6.000 euros: si solo se aplica el 25 % con el tope de 1.200 euros, la deducción es 1.200 euros; si además se prorratea por días del periodo, la cifra cambia.
Fuente: [Illes Balears 5bis.4].

Duda: El texto no indica si la deducción del 25 % es acumulable con la del 15 % del apartado 1 sobre las mismas cuantías o si las sustituye.
Caso: Donación de 5.000 euros a la Administración autonómica: no se resuelve si el contribuyente deduce 1.200 euros (25 %, con su tope) o puede sumar además el 15 % del apartado 1 hasta 660 euros.
Fuente: [Illes Balears 5bis.4]. -/
def donacionesMecenazgoAdministracionAutonomica : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500, topeIndividual := some (euros 1200) } }

example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1200 := by decide
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesMecenazgoAdministracionAutonomica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3] Donaciones, cesiones de uso o comodato y convenios de colaboración en mecenazgo deportivo.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación, la cesión de uso o el contrato de comodato, o el convenio de colaboración deben efectuarse de acuerdo con la Ley 6/2015, de 30 de marzo, de mecenazgo deportivo.
* Solo se deduce el 15 % de las cuantías en que se valoren las donaciones, las cesiones de uso o los comodatos y de las cuantías satisfechas en virtud de convenios de colaboración.
* Si la cesión de uso o el comodato dura menos de un año, la deducción se prorratea en función del número de días del período anual.
* Si la duración del comodato o cesión de uso supera un año, la deducción no puede aplicarse a más de tres ejercicios.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 15% de las cuantías en que se valoren las donaciones»
* `cuantia.tope_individual`: «El límite de la deducción aplicable es de 660 euros por ejercicio.»
* `limite_renta.individual`: «la base imponible total del contribuyente no exceda de la cuantía de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no concreta cómo se calcula la parte proporcional cuando la cesión de uso o el comodato dura menos de un año, ni si la base de la deducción se minora antes o después de aplicar el 15 %.
Caso: Comodato de 100 días valorado en 10.000 euros: no queda claro si el tope de 660 euros también se prorratea (660 × 100/365) o si el prorrateo solo afecta a la base.
Fuente: [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3].

Duda: El tope de 660 euros se fija «por ejercicio» sin decir si en tributación conjunta es único para la unidad familiar o se aplica a cada contribuyente.
Caso: Matrimonio en tributación conjunta que realiza dos donaciones de 6.000 euros cada uno: el texto no resuelve si deducen 660 euros en total o 1.320 euros.
Fuente: [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3].

Duda: No se aclara si los 660 euros son el límite conjunto de todas las modalidades del apartado 1 o un límite por cada una de ellas.
Caso: Contribuyente que hace una donación y además firma un convenio de colaboración: el texto no dice si el máximo es 660 euros entre ambos o 660 euros por cada uno.
Fuente: [Illes Balears 5ter.1] [Illes Balears 5ter.2] [Illes Balears 5ter.3]. -/
def mecenazgoDeportivo : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 660) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 150 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : mecenazgoDeportivo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 5quater.1] [Illes Balears 5quater.2] Donaciones para el fomento de la lengua catalana.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las donaciones deben ser dinerarias y realizarse durante el periodo impositivo.
* La entidad donataria debe tener por objeto el fomento de la lengua catalana y estar incluida en alguno de los tipos de entidad enumerados en el apartado 1.
* La efectividad de cada donación en el periodo impositivo debe acreditarse con un certificado de la entidad donataria.
* En el caso de las entidades sin finalidad lucrativa de la letra c) del apartado 1, se exige además una resolución de la consejería competente en materia de política lingüística que declare que la entidad donataria verifica los requisitos de esa letra.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 15 %»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 10 % de la cuota íntegra autonómica»

Duda: El texto exige, para las entidades sin finalidad lucrativa de la letra c), que el fin exclusivo o principal que persigan «sea en el territorio» el fomento de la lengua catalana, sin aclarar si «en el territorio» califica la actividad de fomento o la sede de la entidad.
Caso: Una fundación con domicilio en Madrid que destina íntegramente su actividad a promover el catalán en Mallorca: según se lea la expresión, la donación da derecho a la deducción o no.
Fuente: [Illes Balears 5quater.1] [Illes Balears 5quater.2]. -/
def donacionesFomentoLenguaCatalana : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500 }
    topeCuota := some 1000 }

example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : donacionesFomentoLenguaCatalana.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 100 := by decide

/-- [Illes Balears 5quinquies.1] [Illes Balears 5quinquies.2] Donaciones a entidades sin ánimo de lucro del tercer sector de acción social.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las donaciones han de ser dinerarias y realizarse durante el periodo impositivo.
* El donatario ha de ser una entidad sin ánimo de lucro a la que se refiere la Ley 3/2018, de 29 de mayo, del tercer sector de acción social.
* La entidad beneficiaria ha de estar inscrita en el registro correspondiente de la Consejería de Asuntos Sociales y Deportes.
* La entidad ha de cumplir además los requisitos de los artículos 2 y 3 de la Ley 49/2002, de 23 de diciembre, o estar parcialmente exenta del impuesto sobre sociedades de acuerdo con el artículo 9.3 de la Ley 27/2014, de 27 de noviembre.
* La efectividad de la donación se ha de acreditar mediante el certificado expedido por la entidad beneficiaria.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 25 %»
* `cuantia.base_maxima`: «aplicable sobre una base máxima de 165 euros»

Duda: El texto no dice si la base máxima de 165 euros opera por contribuyente, por donación o por declaración, ni si se reparte en tributación conjunta.
Caso: Matrimonio en tributación conjunta en el que ambos cónyuges donan 200 euros cada uno: el resultado difiere según si la base máxima es de 165 euros para la unidad familiar o de 165 euros por cónyuge.
Fuente: [Illes Balears 5quinquies.1] [Illes Balears 5quinquies.2]. -/
def donacionesEntidadesSinAnimoDeLucroTercerSector : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500, baseMaxima := some (euros 165) } }

example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = eurosConCentimos 41 25 := by decide
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = eurosConCentimos 41 25 := by decide
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesEntidadesSinAnimoDeLucroTercerSector.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 41 25 := by decide

/-- [Illes Balears 5sexties.1] Donaciones para paliar los efectos de la invasión de Ucrania.

Solo para los ejercicios 2022: fuera de ellos no se aplica (la ficha no lo comprueba).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La donación debe efectuarse a entidades de las previstas en la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin finalidades lucrativas y de los incentivos fiscales al mecenazgo.
* Los bienes o cuantías dinerarias donados deben destinarse a actividades y programas para paliar los efectos sobre las personas generados por la invasión de Ucrania por parte del ejército ruso.
* La efectividad de la donación se acredita mediante el certificado correspondiente expedido por la entidad receptora de la donación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se establece una deducción del 50% del valor de los bienes o cuantías dinerarias de las donaciones»
* `cuantia.tope_individual`: «con el límite de 150 euros»
* `ejercicios`: «Durante el ejercicio fiscal de 2022»

Duda: El texto no dice si el límite de 150 euros opera por declaración, por donación o por entidad receptora.
Caso: Un contribuyente que dona 200 euros a una entidad y 200 euros a otra: no se sabe si deduce 150 euros en total o hasta 150 euros por cada donación.
Fuente: [Illes Balears 5sexties.1].

Duda: El texto no ordena repartir la deducción entre los contribuyentes con derecho ni aclara el tratamiento en tributación conjunta.
Caso: Dos cónyuges que donan conjuntamente 400 euros y tributan de forma conjunta: no se resuelve si el tope es de 150 euros para la unidad o de 150 euros por contribuyente.
Fuente: [Illes Balears 5sexties.1]. -/
def donacionesUcrania : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 150) } }

example : donacionesUcrania.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesUcrania.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150 := by decide
example : donacionesUcrania.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesUcrania.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Illes Balears 6.1] [Illes Balears 6.2] [Illes Balears 6.3] Minusvalía física o sensorial del 33 % al 65 %.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente o el miembro de la unidad familiar debe residir en las Illes Balears.
* Debe tener la consideración legal de persona con discapacidad física o sensorial.
* El grado de minusvalía debe ser igual o superior al 33 % e inferior al 65 %.
* En tributación individual de los cónyuges con derecho al mínimo por descendientes, cada uno puede aplicarse íntegramente la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) Minusvalía física o sensorial de grado igual o superior al 33 % e inferior al 65 %: 88 euros.»
* `limite_renta.individual`: «su base imponible total no supere el importe de 33.000 euros en caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en caso de tributación conjunta» -/
def minusvaliaFisicaSensorial33a65 : Ficha :=
  { cuantia := .fija (euros 88) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 88 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 176 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 264 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 88 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 88 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : minusvaliaFisicaSensorial33a65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 88 := by decide

/-- [Illes Balears 6.1] [Illes Balears 6.2] [Illes Balears 6.3] Minusvalía física o sensorial del 65 % o superior.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente o el miembro de la unidad familiar debe residir en las Illes Balears.
* Debe tener la consideración legal de persona con discapacidad física o sensorial.
* El grado de minusvalía debe ser igual o superior al 65 %.
* En tributación individual de los cónyuges con derecho al mínimo por descendientes, cada uno puede aplicarse íntegramente la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) Minusvalía física o sensorial de grado igual o superior al 65 %: 165 euros.»
* `limite_renta.individual`: «su base imponible total no supere el importe de 33.000 euros en caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en caso de tributación conjunta»

Duda: El texto no aclara si una misma persona con varias discapacidades de distinta naturaleza genera varias deducciones acumulables o solo una.
Caso: Persona con minusvalía física del 70 % y minusvalía psíquica del 40 %: ¿165 euros por el apartado 1.b), o 330 euros sumando 1.b) y 1.c)?
Fuente: [Illes Balears 6.1] [Illes Balears 6.2] [Illes Balears 6.3]. -/
def minusvaliaFisicaSensorial65 : Ficha :=
  { cuantia := .fija (euros 165) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 330 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 495 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 165 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : minusvaliaFisicaSensorial65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 165 := by decide

/-- [Illes Balears 6.1] [Illes Balears 6.2] [Illes Balears 6.3] Minusvalía psíquica del 33 % o superior.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente o el miembro de la unidad familiar debe residir en las Illes Balears.
* Debe tener la consideración legal de persona con discapacidad psíquica.
* El grado de minusvalía psíquica debe ser igual o superior al 33 %.
* En tributación individual de los cónyuges con derecho al mínimo por descendientes, cada uno puede aplicarse íntegramente la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «c) Minusvalía psíquica de grado igual o superior al 33 %: 165 euros.»
* `limite_renta.individual`: «su base imponible total no supere el importe de 33.000 euros en caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en caso de tributación conjunta»

Duda: El texto no aclara si una misma persona con varias discapacidades de distinta naturaleza genera varias deducciones acumulables o solo una.
Caso: Persona con minusvalía psíquica del 40 % y minusvalía física del 70 %: ¿165 euros por el apartado 1.c), o 330 euros sumando 1.b) y 1.c)?
Fuente: [Illes Balears 6.1] [Illes Balears 6.2] [Illes Balears 6.3]. -/
def minusvaliaPsiquica33 : Ficha :=
  { cuantia := .fija (euros 165) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 330 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 495 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 165 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 165 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : minusvaliaPsiquica33.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 165 := by decide

/-- [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5] Gastos de custodia de descendientes menores de seis años.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben derivar de estancias en escuelas infantiles o guarderías de cero a tres años, de servicio de custodia, comedor o actividades extraescolares de tres a seis años en centros educativos, o de la contratación laboral de una persona para cuidar del menor.
* Los servicios deben prestarse a descendientes o acogidos menores de seis años.
* Los contribuyentes deben desarrollar actividades por cuenta ajena o por cuenta propia generadoras de rendimientos del trabajo o de rendimientos de actividades económicas.
* El pago de los gastos debe hacerse mediante tarjeta de crédito o de débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito.
* Si el gasto es la contratación de una persona empleada, esta debe estar dada de alta en el régimen especial para empleados del hogar de la Seguridad Social.
* El límite máximo se prorratea por la suma del número de días del año natural en que los descendientes o acogidos han sido menores de seis años, y también si han nacido, han sido adoptados o han sido acogidos a lo largo del año.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 40 %, con un límite de 660 euros»
* `cuantia.tope_individual`: «Se establece una deducción del 40 %, con un límite de 660 euros»
* `limite_renta.individual`: «Que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «y de 52.800 euros en el de tributación conjunta»

Duda: no se aclara si el límite de 660 euros es un máximo único por contribuyente o un máximo por cada descendiente
Caso: dos hijos en guardería con 2.000 euros de gasto anual: con máximo único la deducción es 660 euros; con máximo por hijo, 1.320 euros
Fuente: [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5].

Duda: el prorrateo del apartado 5 se ordena «si todos los descendientes o acogidos dejan de ser menores de seis años», sin decir qué ocurre si solo uno de ellos alcanza esa edad
Caso: un hijo de siete años y otro de tres: no se sabe si el límite se prorratea por los días del hijo que ya superó los seis años
Fuente: [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5].

Duda: no se concreta cómo se computan los días en los supuestos de custodia compartida o de periodos parciales de convivencia
Caso: menor acogido solo durante cuatro meses del año: el texto no fija si el límite se prorratea por 120 días
Fuente: [Illes Balears 6bis.1] [Illes Balears 6bis.2] [Illes Balears 6bis.3] [Illes Balears 6bis.4] [Illes Balears 6bis.5]. -/
def gastosCustodiaDescendientesMenoresSeisAnios : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 660) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosCustodiaDescendientesMenoresSeisAnios.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 6bis.6] Gastos de custodia para menores de 36 años, con discapacidad o autónomos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser menor de 36 años, tener reconocido un grado de discapacidad igual o superior al 33 %, tener derecho al mínimo por discapacidad de ascendientes o descendientes, o ser trabajador autónomo de alta en el régimen especial de trabajadores autónomos o por cuenta propia un mínimo de 183 días del periodo impositivo.
* Deben cumplirse los requisitos de gasto, actividad, forma de pago y alta en el régimen especial para empleados del hogar de los apartados 1 a 3.
* Se aplica el prorrateo entre contribuyentes del apartado 4 y el prorrateo por días del límite del apartado 5.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se puede deducir el 50 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 900 euros anuales»
* `limite_renta.individual`: «Que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «y de 52.800 euros en el de tributación conjunta»

Duda: no se precisa si el máximo de 900 euros anuales es por contribuyente o por unidad familiar en tributación conjunta
Caso: matrimonio en declaración conjunta en el que ambos cónyuges son menores de 36 años: el texto no aclara si el tope es 900 euros o 1.800 euros
Fuente: [Illes Balears 6bis.6].

Duda: no se indica si el límite de 900 euros y el del 50 % se acumulan con el del apartado 1 o lo sustituyen
Caso: contribuyente de 30 años con 2.500 euros de gasto: no se sabe si deduce 660 euros o 900 euros
Fuente: [Illes Balears 6bis.6]. -/
def gastosCustodiaColectivosEspecificos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 900) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosCustodiaColectivosEspecificos.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Illes Balears 6bis.6] Gastos de custodia para familias numerosas y monoparentales.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser padre o madre que conviva con los hijos sometidos a patria potestad y que integren una familia numerosa en los términos del artículo 6 de la Ley 8/2018, o una familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018.
* Deben cumplirse los requisitos de gasto, actividad, forma de pago y alta en el régimen especial para empleados del hogar de los apartados 1 a 3.
* Se aplica el prorrateo entre contribuyentes del apartado 4 y el prorrateo por días del límite del apartado 5.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se puede deducir el 50 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 900 euros anuales»
* `limite_renta.individual`: «Que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «y de 52.800 euros en el de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que se refiere la letra b) del apartado 2 de este artículo se incrementarán un 20 %»

Duda: no se aclara si el incremento del 20 % se aplica también al umbral de tributación conjunta o solo al individual
Caso: familia monoparental en conjunta con base imponible de 60.000 euros: no se sabe si está dentro del límite
Fuente: [Illes Balears 6bis.6]. -/
def gastosCustodiaFamiliasNumerosasYMonoparentales : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 900) }
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosCustodiaFamiliasNumerosasYMonoparentales.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Illes Balears 6bis.6] Gastos de custodia para familias numerosas de categoría especial.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser padre o madre que conviva con los hijos sometidos a patria potestad y que integren una familia numerosa de categoría especial en los términos del artículo 6 de la Ley 8/2018.
* Deben cumplirse los requisitos de gasto, actividad, forma de pago y alta en el régimen especial para empleados del hogar de los apartados 1 a 3.
* Se aplica el prorrateo entre contribuyentes del apartado 4 y el prorrateo por días del límite del apartado 5.

Cifras y su texto literal:
* `cuantia.porcentaje`: «se puede deducir el 50 % de los importes satisfechos en el periodo impositivo»
* `cuantia.tope_individual`: «con un máximo de 900 euros anuales»
* `limite_renta.individual`: «Que la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «y de 52.800 euros en el de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «en el caso particular de familias numerosas de categoría especial, un 30 %»

Duda: no se aclara si el 30 % de la categoría especial sustituye al 20 % o se suma a él
Caso: familia numerosa de categoría especial con base imponible individual de 45.000 euros: con incremento del 30 % el límite es 42.900 euros y no hay derecho; con 20 % + 30 % el límite es 49.500 euros y sí lo hay
Fuente: [Illes Balears 6bis.6]. -/
def gastosCustodiaFamiliaNumerosaCategoriaEspecial : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topeIndividual := some (euros 900) }
    limite := { individual := some (euros 42900), conjunta := some (euros 68640) }
    seProrratea := true }

example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 42900, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := eurosConCentimos 42900 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 68640, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 500 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := eurosConCentimos 68640 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosCustodiaFamiliaNumerosaCategoriaEspecial.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Nacimiento del primer hijo o hija.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el primer hijo o hija: 900 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»

Duda: El texto no aclara si el 50 % del último párrafo del apartado 3 se aplica sobre el importe ya reducido a la mitad del apartado 4 o si ambas reducciones son alternativas.
Caso: Dos progenitores con derecho a la deducción, declaración individual y base imponible total de 60.000 euros: ¿la deducción es de 450 euros (mitad de 900) o de 225 euros (mitad y luego el 50 %)?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8].

Duda: El texto no aclara si, para fijar el número de orden, se cuentan los hijos convivientes que no dan derecho al mínimo por descendientes.
Caso: Un hijo previo de la pareja que convive pero no genera mínimo por descendientes: el hijo nacido, ¿es el primero (900 euros) o el segundo (1.200 euros)?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def primerHijo : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : primerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Nacimiento del segundo hijo o hija.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el segundo hijo o hija: 1.200 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»

Duda: El texto no aclara si el 50 % del último párrafo del apartado 3 se aplica sobre el importe ya reducido a la mitad del apartado 4 o si ambas reducciones son alternativas.
Caso: Dos progenitores con derecho a la deducción, declaración individual y base imponible total de 60.000 euros: ¿la deducción es de 600 euros (mitad de 1.200) o de 300 euros (mitad y luego el 50 %)?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def segundoHijo : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : segundoHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Nacimiento del tercer hijo o hija.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el tercer hijo o hija: 1.500 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»

Duda: El texto no aclara si el 50 % del último párrafo del apartado 3 se aplica sobre el importe ya reducido a la mitad del apartado 4 o si ambas reducciones son alternativas.
Caso: Dos progenitores con derecho a la deducción, declaración individual y base imponible total de 60.000 euros: ¿la deducción es de 750 euros (mitad de 1.500) o de 375 euros (mitad y luego el 50 %)?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def tercerHijo : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : tercerHijo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Nacimiento del cuarto hijo o hija y siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el cuarto hijo o hija y siguientes: 1.800 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»

Duda: El texto no aclara si el 50 % del último párrafo del apartado 3 se aplica sobre el importe ya reducido a la mitad del apartado 4 o si ambas reducciones son alternativas.
Caso: Dos progenitores con derecho a la deducción, declaración individual y base imponible total de 60.000 euros: ¿la deducción es de 900 euros (mitad de 1.800) o de 450 euros (mitad y luego el 50 %)?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def cuartoHijoYSiguientes : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 52800), conjunta := some (euros 84480), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientes.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Primer hijo o hija en familia numerosa o monoparental.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser familia numerosa o familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio.
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el primer hijo o hija: 900 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente»

Duda: El texto no concreta desde qué momento del periodo impositivo debe acreditarse la condición de familia numerosa o monoparental.
Caso: Familia que obtiene el título de familia numerosa en diciembre del año del nacimiento: ¿se aplica el límite incrementado del 20 %?
Fuente: [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8]. -/
def primerHijoFamiliasNumerosasOMonoparentales : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 63360), conjunta := some (euros 101376), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 450 := by decide
example : primerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Segundo hijo o hija en familia numerosa o monoparental.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser familia numerosa o familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio.
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el segundo hijo o hija: 1.200 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente» -/
def segundoHijoFamiliasNumerosasOMonoparentales : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 63360), conjunta := some (euros 101376), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 600 := by decide
example : segundoHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Tercer hijo o hija en familia numerosa o monoparental.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser familia numerosa o familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio.
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el tercer hijo o hija: 1.500 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente» -/
def tercerHijoFamiliasNumerosasOMonoparentales : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 63360), conjunta := some (euros 101376), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 750 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 750 := by decide
example : tercerHijoFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6ter.1] [Illes Balears 6ter.2] [Illes Balears 6ter.3] [Illes Balears 6ter.4] [Illes Balears 6ter.8] Cuarto hijo o hija y siguientes en familia numerosa o monoparental.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser familia numerosa o familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio.
* El hijo o la hija debe haber nacido en el periodo impositivo y dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006.
* El hijo o la hija debe convivir con el contribuyente en la fecha de devengo del impuesto.
* Se computan tanto los hijos naturales como los adoptivos.
* El contribuyente debe haber sido residente fiscal en las Illes Balears el ejercicio anterior al del nacimiento.
* No puede percibirse ayudas ni prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el cuarto hijo o hija y siguientes: 1.800 euros.»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «84.480 euros en el de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a los que hace referencia la letra b) anterior se incrementarán un 20 %»
* `limite_renta.porcentaje_si_supera`: «tendrán derecho a aplicar el 50 % de la deducción correspondiente» -/
def cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 63360), conjunta := some (euros 101376), porcentajeSiSupera := some 5000 }
    seProrratea := true }

example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 101376, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := eurosConCentimos 101376 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : cuartoHijoYSiguientesFamiliasNumerosasOMonoparentales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del primer hijo o hija.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el primer hijo o hija: 900 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no fija a qué hijo corresponde cada número de orden cuando se adoptan dos o más hijos en el mismo periodo impositivo.
Caso: Dos adopciones inscritas en 2025 sin hijos previos: no se aclara si la deducción es 900 + 1.200 euros o 900 + 900 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: La incompatibilidad se formula con ayudas y prestaciones públicas «por causa de nacimiento», sin aclarar si alcanza a las ayudas por adopción.
Caso: Familia que cobra una ayuda autonómica por adopción: el texto no dice si pierde la deducción de 900 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionPrimerHijo : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del segundo hijo o hija.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el segundo hijo o hija: 1.200 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no fija a qué hijo corresponde cada número de orden cuando se adoptan dos o más hijos en el mismo periodo impositivo.
Caso: Dos adopciones inscritas en 2025 sin hijos previos: no se aclara si la deducción es 900 + 1.200 euros o 900 + 900 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: La incompatibilidad se formula con ayudas y prestaciones públicas «por causa de nacimiento», sin aclarar si alcanza a las ayudas por adopción.
Caso: Familia que cobra una ayuda autonómica por adopción: el texto no dice si pierde la deducción de 1.200 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionSegundoHijo : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del tercer hijo o hija.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el tercer hijo o hija: 1.500 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no fija a qué hijo corresponde cada número de orden cuando se adoptan dos o más hijos en el mismo periodo impositivo.
Caso: Dos adopciones inscritas en 2025 sin hijos previos: no se aclara si la deducción es 900 + 1.200 euros o 900 + 900 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: La incompatibilidad se formula con ayudas y prestaciones públicas «por causa de nacimiento», sin aclarar si alcanza a las ayudas por adopción.
Caso: Familia que cobra una ayuda autonómica por adopción: el texto no dice si pierde la deducción de 1.500 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionTercerHijo : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionTercerHijo.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del cuarto hijo o hija y siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el cuarto hijo o hija y siguientes: 1.800 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»

Duda: El texto no fija a qué hijo corresponde cada número de orden cuando se adoptan dos o más hijos en el mismo periodo impositivo.
Caso: Dos adopciones inscritas en 2025 con dos hijos previos: no se aclara si la deducción es 1.500 + 1.800 euros o 1.500 + 1.500 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8].

Duda: La incompatibilidad se formula con ayudas y prestaciones públicas «por causa de nacimiento», sin aclarar si alcanza a las ayudas por adopción.
Caso: Familia que cobra una ayuda autonómica por adopción: el texto no dice si pierde la deducción de 1.800 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionCuartoHijoSiguientes : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del primer hijo o hija en familia numerosa (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente pertenece a una familia numerosa.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el primer hijo o hija: 900 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto no aclara si el incremento del 20 % se aplica también cuando la condición de familia numerosa se alcanza precisamente con la adopción del hijo adoptado en ese periodo.
Caso: Matrimonio con dos hijos que adopta un tercero y pasa a ser familia numerosa en el mismo ejercicio: no se dice si el límite aplicable es 33.000 o 39.600 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaNumerosaPrimerHijo : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaNumerosaPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del segundo hijo o hija en familia numerosa (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente pertenece a una familia numerosa.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el segundo hijo o hija: 1.200 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto no aclara si el incremento del 20 % se aplica también cuando la condición de familia numerosa se alcanza precisamente con la adopción del hijo adoptado en ese periodo.
Caso: Matrimonio con dos hijos que adopta un tercero y pasa a ser familia numerosa en el mismo ejercicio: no se dice si el límite aplicable es 33.000 o 39.600 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaNumerosaSegundoHijo : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaNumerosaSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del tercer hijo o hija en familia numerosa (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente pertenece a una familia numerosa.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el tercer hijo o hija: 1.500 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto no aclara si el incremento del 20 % se aplica también cuando la condición de familia numerosa se alcanza precisamente con la adopción del hijo adoptado en ese periodo.
Caso: Matrimonio con dos hijos que adopta un tercero y pasa a ser familia numerosa en el mismo ejercicio: no se dice si el límite aplicable es 33.000 o 39.600 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaNumerosaTercerHijo : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaNumerosaTercerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del cuarto hijo o hija y siguientes en familia numerosa (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente pertenece a una familia numerosa.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el cuarto hijo o hija y siguientes: 1.800 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto no aclara si el incremento del 20 % se aplica también cuando la condición de familia numerosa se alcanza precisamente con la adopción del hijo adoptado en ese periodo.
Caso: Matrimonio con dos hijos que adopta un tercero y pasa a ser familia numerosa en el mismo ejercicio: no se dice si el límite aplicable es 33.000 o 39.600 euros.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaNumerosaCuartoHijoSiguientes : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaNumerosaCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del primer hijo o hija en familia monoparental (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente forma una familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio, de apoyo a las familias.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el primer hijo o hija: 900 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto remite a la definición de familia monoparental del artículo 7.7 de la Ley 8/2018 sin reproducir sus condiciones, de modo que no se puede comprobar con este solo texto quién tiene derecho.
Caso: Contribuyente con un hijo adoptado que convive con un ascendiente: no se sabe por este texto si cumple el requisito de familia monoparental.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaMonoparentalPrimerHijo : Ficha :=
  { cuantia := .fija (euros 900) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 2700 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 900 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaMonoparentalPrimerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 450 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del segundo hijo o hija en familia monoparental (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente forma una familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio, de apoyo a las familias.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el segundo hijo o hija: 1.200 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto remite a la definición de familia monoparental del artículo 7.7 de la Ley 8/2018 sin reproducir sus condiciones, de modo que no se puede comprobar con este solo texto quién tiene derecho.
Caso: Contribuyente con un hijo adoptado que convive con un ascendiente: no se sabe por este texto si cumple el requisito de familia monoparental.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaMonoparentalSegundoHijo : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1200 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaMonoparentalSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del tercer hijo o hija en familia monoparental (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente forma una familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio, de apoyo a las familias.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el tercer hijo o hija: 1.500 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto remite a la definición de familia monoparental del artículo 7.7 de la Ley 8/2018 sin reproducir sus condiciones, de modo que no se puede comprobar con este solo texto quién tiene derecho.
Caso: Contribuyente con un hijo adoptado que convive con un ascendiente: no se sabe por este texto si cumple el requisito de familia monoparental.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaMonoparentalTercerHijo : Ficha :=
  { cuantia := .fija (euros 1500) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3000 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 4500 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1500 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1500 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaMonoparentalTercerHijo.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 750 := by decide

/-- [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8] Adopción del cuarto hijo o hija y siguientes en familia monoparental (límite de renta incrementado).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente forma una familia monoparental de las previstas en el artículo 7.7 de la Ley 8/2018, de 31 de julio, de apoyo a las familias.
* La adopción debe dar derecho a la aplicación del mínimo por descendientes del artículo 58 de la Ley 35/2006 en la fecha de devengo del impuesto.
* Solo se computan los hijos, naturales o adoptivos, que convivan con el contribuyente y por los que se pueda aplicar el mínimo por descendientes.
* La deducción solo se aplica en el periodo impositivo en que se haya inscrito la adopción en el Registro Civil.
* No es aplicable en el caso de la adopción del hijo del cónyuge o de la pareja de hecho.
* Es incompatible con la percepción de ayudas y prestaciones públicas concedidas u otorgadas por la Comunidad Autónoma de las Illes Balears por causa de nacimiento.
* Con dos contribuyentes con derecho y sin optar por la tributación conjunta, el importe se prorratea entre ellos a partes iguales.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Por el cuarto hijo o hija y siguientes: 1.800 euros»
* `limite_renta.individual`: «la base imponible total no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el caso de tributación conjunta»
* `limite_renta.incremento_porcentaje`: «los límites de renta a que hace referencia el párrafo anterior tendrán que incrementarse en un 20 %»

Duda: El texto remite a la definición de familia monoparental del artículo 7.7 de la Ley 8/2018 sin reproducir sus condiciones, de modo que no se puede comprobar con este solo texto quién tiene derecho.
Caso: Contribuyente con un hijo adoptado que convive con un ascendiente: no se sabe por este texto si cumple el requisito de familia monoparental.
Fuente: [Illes Balears 6quater.1] [Illes Balears 6quater.2] [Illes Balears 6quater.3] [Illes Balears 6quater.5] [Illes Balears 6quater.7] [Illes Balears 6quater.8]. -/
def adopcionFamiliaMonoparentalCuartoHijoSiguientes : Ficha :=
  { cuantia := .fija (euros 1800) none
    limite := { individual := some (euros 39600), conjunta := some (euros 63360) }
    seProrratea := true }

example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3600 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 5400 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 39600, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1800 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 39600 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 63360, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1800 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := eurosConCentimos 63360 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : adopcionFamiliaMonoparentalCuartoHijoSiguientes.importe { gasto := euros 1000, baseImponible := euros 19800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 900 := by decide

/-- [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5] [Illes Balears 6quinquies.6] Gastos en servicios prestados al contribuyente o a ascendientes mayores de 65 años.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben corresponder a estancias en residencias o centros de día, a servicio de custodia, comedor y actividades en centros de día, o a la contratación laboral de una persona cuidadora.
* Los servicios deben prestarse al contribuyente o a ascendientes del contribuyente mayores de 65 años, o a personas con discapacidad cuando se trate de la contratación laboral de una persona cuidadora.
* Los ascendientes a cargo deben dar derecho a aplicar el mínimo por ascendientes del artículo 59 de la Ley 35/2006.
* El pago de los gastos debe realizarse mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito.
* En el caso de contratación laboral de una persona cuidadora, esta debe estar dada de alta en la Seguridad Social.
* También se aplica a contribuyentes con discapacidad reconocida o con personas a cargo con discapacidad reconocida, siempre que tengan derecho a aplicar algún componente del mínimo por discapacidad del artículo 60 de la Ley 35/2006.
* La deducción es incompatible con la deducción por gastos relativos a descendientes o acogidos menores de seis años por motivos de conciliación del artículo 6 bis del texto refundido.

Cifras y su texto literal:
* `cuantia.porcentaje`: «por la cuantía correspondiente al 40 %»
* `cuantia.tope_individual`: «con un límite de 660 euros»
* `limite_renta.individual`: «no puede superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»

Duda: El texto no aclara si el límite de 660 euros es un máximo único del contribuyente o un máximo por cada persona a la que se prestan los servicios, ya que la cuantía se refiere a los gastos satisfechos «al contribuyente o a cada uno de los ascendientes».
Caso: Contribuyente con dos ascendientes a cargo y 3.000 euros de gastos por cada uno: si el límite es por persona deduce 660 + 660; si es único, solo 660.
Fuente: [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5] [Illes Balears 6quinquies.6].

Duda: El apartado 5 ordena el prorrateo por partes iguales entre contribuyentes con derecho respecto de descendientes comunes, mientras que el apartado 3 permite que, respecto de ascendientes comunes, cada contribuyente aplique la deducción íntegramente.
Caso: Dos hermanos que sostienen los mismos gastos de su madre: aplicando el apartado 3 cada uno deduce 660; aplicando el apartado 5 se reparten y cada uno deduce 330.
Fuente: [Illes Balears 6quinquies.1] [Illes Balears 6quinquies.2] [Illes Balears 6quinquies.3] [Illes Balears 6quinquies.4] [Illes Balears 6quinquies.5] [Illes Balears 6quinquies.6]. -/
def gastosServiciosAscendientesMayores65 : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 660) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) }
    seProrratea := true }

example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 660 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosServiciosAscendientesMayores65.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Illes Balears 6sexties.1] [Illes Balears 6sexties.2] [Illes Balears 6sexties.3] [Illes Balears 6sexties.4] Gastos por esclerosis lateral amiotrófica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los gastos deben derivarse de la esclerosis lateral amiotrófica del propio contribuyente o de sus descendientes o ascendientes a cargo.
* Solo cuentan los descendientes y ascendientes que den derecho a aplicar el mínimo por descendientes o por ascendientes.
* Los gastos deben justificarse mediante facturas o documentos equivalentes que se mantengan a disposición de la administración tributaria.
* No se integran en la base de la deducción las primas de seguros de salud ni el resto de gastos que no lleven causa de la esclerosis lateral amiotrófica.
* La deducción es compatible con la deducción por determinados gastos relativos a personas mayores de 65 años o con discapacidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «cien por cien de los gastos satisfechos durante el ejercicio»
* `cuantia.tope_individual`: «con un límite máximo de 3.500 euros»
* `limite_renta.individual`: «de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «el importe de 84.480 euros en el caso de tributación conjunta»

Duda: El texto fija un límite máximo de 3.500 euros sin decir si es por unidad familiar, por contribuyente o por cada persona con esclerosis lateral amiotrófica.
Caso: Dos hijos a cargo con esclerosis lateral amiotrófica y 3.000 euros de gasto por cada uno: no se sabe si la deducción es de 3.500 euros en total o de 6.000 euros.
Fuente: [Illes Balears 6sexties.1] [Illes Balears 6sexties.2] [Illes Balears 6sexties.3] [Illes Balears 6sexties.4].

Duda: El texto exige que los gastos los satisfaga el contribuyente pero no ordena prorrateo ni aclara qué parte corresponde a cada uno cuando varios contribuyentes comparten el gasto.
Caso: Dos hermanos que conviven y pagan a medias los 4.000 euros de gastos de la madre con esclerosis lateral amiotrófica: no hay regla para repartir la deducción entre ambos.
Fuente: [Illes Balears 6sexties.1] [Illes Balears 6sexties.2] [Illes Balears 6sexties.3] [Illes Balears 6sexties.4]. -/
def esclerosisLateralAmiotrofica : Ficha :=
  { cuantia := .porcentual { porcentajePB := 10000, topeIndividual := some (euros 3500) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 3500 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1000 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : esclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1000 := by decide

/-- [Illes Balears 7.1] [Illes Balears 7.2] Deducción por inversión en la constitución o ampliación de capital de sociedades.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones, participaciones sociales o aportaciones obligatorias o voluntarias efectuadas por los socios como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital.
* La participación conseguida por el contribuyente, computada con la del cónyuge o las personas unidas por parentesco en línea directa o colateral hasta el tercer grado, no puede ser superior al 40 % del capital social ni de los derechos de voto de la sociedad.
* La entidad debe tener naturaleza de sociedad anónima, sociedad limitada, sociedad anónima laboral, sociedad limitada laboral o sociedad cooperativa.
* La entidad debe tener el domicilio social y fiscal en las Illes Balears.
* La entidad debe desarrollar una actividad económica, sin tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario ni dedicarse al arrendamiento de inmuebles.
* La entidad debe ocupar como mínimo a una persona domiciliada fiscalmente en las Illes Balears con contrato laboral a jornada completa, dada de alta en el régimen general de la Seguridad Social y que no sea socia ni partícipe.
* Si la inversión se realiza mediante ampliación de capital, la sociedad debe haberse constituido en los dos años anteriores, salvo que sea empresa innovadora en materia de investigación y desarrollo con el sello vigente e inscrita en el registro correspondiente.
* La entidad debe mantener los puestos de trabajo, conservando la plantilla media total en los términos de la normativa laboral.
* La cifra anual de negocio de la entidad no puede superar los 2.000.000 de euros.
* El contribuyente puede formar parte del consejo de administración, pero no puede llevar a cabo funciones ejecutivas ni de dirección ni mantener una relación laboral con la entidad objeto de la inversión.
* Las operaciones deben formalizarse en escritura pública, con especificación de la identidad de los inversores y del importe de la inversión respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un período mínimo de cuatro años.
* Los requisitos de los puntos 2.º, 3.º, 4.º, 6.º y 7.º de la letra b), el límite máximo de participación de la letra a) y la prohibición de la letra c) deben cumplirse durante un período mínimo de cuatro años desde la fecha de efectividad del acuerdo de ampliación de capital o de constitución de la entidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Se establece una deducción del 30 % de las cuantías invertidas»
* `cuantia.tope_por_unidad`: «En el caso de declaración conjunta, el importe máximo de deducción es de 6.000 euros por cada contribuyente de la unidad familiar que haya efectuado la inversión.»

Duda: El texto no aclara si el límite de 6.000 euros se aplica a cada uno de los tres ejercicios en que puede practicarse la deducción o al conjunto de la inversión.
Caso: Una inversión de 30.000 euros con deducción de 9.000 euros: si es anual, se deducen 6.000 en el ejercicio de la inversión y 3.000 en los dos siguientes; si es conjunto, el exceso se pierde.
Fuente: [Illes Balears 7.1] [Illes Balears 7.2]. -/
def inversionSociedadesNuevasIllesBalears : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 6000) } }

example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 12000 := by decide
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 18000 := by decide
example : inversionSociedadesNuevasIllesBalears.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Illes Balears 7.1] [Illes Balears 7.2] Deducción por inversión en sociedades participadas por centros de investigación o universidades.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión debe llevarse a cabo en sociedades participadas por centros de investigación o universidades.
* La inversión consiste en la adquisición de acciones, participaciones sociales o aportaciones obligatorias o voluntarias efectuadas por los socios como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital.
* La participación conseguida por el contribuyente, computada con la del cónyuge o las personas unidas por parentesco en línea directa o colateral hasta el tercer grado, no puede ser superior al 40 % del capital social ni de los derechos de voto de la sociedad.
* La entidad debe tener naturaleza de sociedad anónima, sociedad limitada, sociedad anónima laboral, sociedad limitada laboral o sociedad cooperativa.
* La entidad debe tener el domicilio social y fiscal en las Illes Balears.
* La entidad debe desarrollar una actividad económica, sin tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario ni dedicarse al arrendamiento de inmuebles.
* La entidad debe ocupar como mínimo a una persona domiciliada fiscalmente en las Illes Balears con contrato laboral a jornada completa, dada de alta en el régimen general de la Seguridad Social y que no sea socia ni partícipe.
* Si la inversión se realiza mediante ampliación de capital, la sociedad debe haberse constituido en los dos años anteriores, salvo que sea empresa innovadora en materia de investigación y desarrollo con el sello vigente e inscrita en el registro correspondiente.
* La entidad debe mantener los puestos de trabajo, conservando la plantilla media total en los términos de la normativa laboral.
* La cifra anual de negocio de la entidad no puede superar los 2.000.000 de euros.
* El contribuyente puede formar parte del consejo de administración, pero no puede llevar a cabo funciones ejecutivas ni de dirección ni mantener una relación laboral con la entidad objeto de la inversión.
* Las operaciones deben formalizarse en escritura pública, con especificación de la identidad de los inversores y del importe de la inversión respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un período mínimo de cuatro años.
* Los requisitos de los puntos 2.º, 3.º, 4.º, 6.º y 7.º de la letra b), el límite máximo de participación de la letra a) y la prohibición de la letra c) deben cumplirse durante un período mínimo de cuatro años desde la fecha de efectividad del acuerdo de ampliación de capital o de constitución de la entidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «la deducción será del 50 %»
* `cuantia.tope_por_unidad`: «un importe máximo de 12.000 euros por ejercicio y por contribuyente»

Duda: El texto no precisa si el tope de 12.000 euros se repite en cada uno de los ejercicios en que la deducción puede aplicarse ni si el régimen agravado desplaza al general.
Caso: Una inversión de 40.000 euros en una sociedad universitaria: con el 50 % la deducción sería de 20.000 euros y el texto no aclara si el exceso sobre 12.000 se traslada al ejercicio siguiente.
Fuente: [Illes Balears 7.1] [Illes Balears 7.2]. -/
def inversionSociedadesInvestigacionUniversidades : Ficha :=
  { cuantia := .porcentual { porcentajePB := 5000, topePorUnidad := some (euros 12000) } }

example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 24000 := by decide
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 36000 := by decide
example : inversionSociedadesInvestigacionUniversidades.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Illes Balears 7bis] Deducción por alta inicial en el Censo de Empresarios, Profesionales y Retenedores.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Causar alta por primera vez en el Censo de Empresarios, Profesionales y Retenedores previsto en el Real decreto 1065/2007.
* Desarrollar la actividad principalmente en el territorio de la comunidad autónoma de las Illes Balears.
* Mantenerse en el citado censo durante al menos un año desde el alta.
* La deducción se practica en el periodo impositivo en que se produzca el alta en el censo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrán aplicar una deducción en la cuota íntegra del impuesto sobre la renta de las personas físicas de 1.000 euros»
* `limite_renta.individual`: «la base imponible total del contribuyente no puede superar el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»

Duda: El texto no concreta qué proporción de actividad en las Illes Balears convierte el desarrollo de la actividad en «principalmente» en ese territorio.
Caso: Un contribuyente que factura el 50 % en las Illes Balears y el 50 % en la península: el texto no permite decidir si cumple el requisito.
Fuente: [Illes Balears 7bis].

Duda: No se regula qué ocurre si el contribuyente causa baja en el censo antes de transcurrir un año desde el alta, ni si procede regularizar la deducción ya aplicada.
Caso: Alta en marzo de 2025 con deducción aplicada en ese ejercicio y baja en el censo en junio de 2025: el texto no dice si hay que devolver los 1.000 euros.
Fuente: [Illes Balears 7bis]. -/
def altaInicialCensoEmpresariosProfesionalesRetenedores : Ficha :=
  { cuantia := .fija (euros 1000) none
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2000 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3000 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1000 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 1000 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : altaInicialCensoEmpresariosProfesionalesRetenedores.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1000 := by decide

/-- [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4] Gastos de vivienda y transporte interinsular de personal de difícil cobertura (límite 2.000).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente percibe el complemento de difícil o de muy difícil cobertura, conforme a la legislación del sector público autonómico, durante todo el periodo impositivo o más de la mitad de este.
* También tiene derecho quien ocupe un puesto de la Policía Nacional o de la Guardia Civil con destino efectivo en las Illes Balears durante todo el periodo impositivo o más de la mitad de este.
* Los gastos deducibles son los de adquisición, construcción o alquiler de la vivienda en las Illes Balears o los de transporte aéreo o marítimo interinsular.
* En el supuesto de adquisición o construcción, el inmueble debe constituir la vivienda habitual del contribuyente.
* En el supuesto de adquisición o construcción, solo son deducibles los intereses inherentes a los préstamos con garantía hipotecaria de la vivienda adquirida o construida.
* Si hay destino en diferentes islas en un mismo periodo impositivo, los límites máximos de la deducción se prorratean en función de los días de destino en cada isla.

Cifras y su texto literal:
* `cuantia.porcentaje`: «correspondiente al 40 % de los gastos satisfechos durante el ejercicio»
* `cuantia.tope_individual`: «el límite máximo de la deducción es de 2.000 euros»
* `limite_renta.individual`: «no supere el importe de 33.000 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 52.800 euros en el de tributación conjunta»

Duda: El texto no dice cuál de los dos límites del apartado 3 se aplica a quien cumple a la vez el umbral de 33.000 euros individuales y el de 52.800 euros individuales.
Caso: Base imponible total individual de 30.000 euros: cumple el umbral del límite de 2.000 y también el del límite de 1.000, y el precepto no fija preferencia entre ambos.
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4]. -/
def gastosViviendaYTransporteTope2000 : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 2000) }
    limite := { individual := some (euros 33000), conjunta := some (euros 52800) } }

example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2000 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := euros 33000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 33000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosViviendaYTransporteTope2000.importe { gasto := euros 1000, baseImponible := euros 16500, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 400 := by decide

/-- [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4] Gastos de vivienda y transporte interinsular de personal de difícil cobertura (límite 1.000).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente percibe el complemento de difícil o de muy difícil cobertura, conforme a la legislación del sector público autonómico, durante todo el periodo impositivo o más de la mitad de este.
* También tiene derecho quien ocupe un puesto de la Policía Nacional o de la Guardia Civil con destino efectivo en las Illes Balears durante todo el periodo impositivo o más de la mitad de este.
* Los gastos deducibles son los de adquisición, construcción o alquiler de la vivienda en las Illes Balears o los de transporte aéreo o marítimo interinsular.
* En el supuesto de adquisición o construcción, el inmueble debe constituir la vivienda habitual del contribuyente.
* En el supuesto de adquisición o construcción, solo son deducibles los intereses inherentes a los préstamos con garantía hipotecaria de la vivienda adquirida o construida.
* Si hay destino en diferentes islas en un mismo periodo impositivo, los límites máximos de la deducción se prorratean en función de los días de destino en cada isla.

Cifras y su texto literal:
* `cuantia.porcentaje`: «correspondiente al 40 % de los gastos satisfechos durante el ejercicio»
* `cuantia.tope_individual`: «el límite máximo de la deducción es de 1.000 euros»
* `limite_renta.individual`: «no supere el importe de 52.800 euros en el caso de tributación individual»
* `limite_renta.conjunta`: «de 84.480 euros en el de tributación conjunta»

Duda: El texto no dice si este límite de 1.000 euros sustituye al de 2.000 euros cuando el contribuyente cumple los dos umbrales de renta.
Caso: Base imponible total individual de 30.000 euros con 6.000 euros de gastos: el 40 % son 2.400 euros y el texto no aclara si el tope aplicable es 2.000 o 1.000.
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4].

Duda: El apartado 5 corrige los límites máximos del apartado 3 en un 30 % para destino en Mallorca o en Formentera y los prorratea por días si el destino es en varias islas, ajuste que esta ficha no recoge.
Caso: Guardia Civil destinado en Mallorca con base imponible total de 50.000 euros: el límite sería 700 euros (1.000 reducido un 30 %) en lugar de 1.000.
Fuente: [Illes Balears 7ter.1] [Illes Balears 7ter.2] [Illes Balears 7ter.3] [Illes Balears 7ter.4]. -/
def gastosViviendaYTransporteTope1000 : Ficha :=
  { cuantia := .porcentual { porcentajePB := 4000, topeIndividual := some (euros 1000) }
    limite := { individual := some (euros 52800), conjunta := some (euros 84480) } }

example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := euros 52800, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 52800 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := euros 84480, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 400 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 84480 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : gastosViviendaYTransporteTope1000.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 400 := by decide

end LeyEspanola.Territorial.Fichas.IllesBalears
