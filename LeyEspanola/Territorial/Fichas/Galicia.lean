import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de Galicia, generadas por el pipeline de fichas

Texto: Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el Estado (`BOE-A-2011-18161`), en la redacción de `fuentes/es/BOE-A-2011-18161.md`. Citas:
`[Galicia 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas de `pipeline/fichas/galicia/`, que
ha extraído un modelo y han pasado las comprobaciones deterministas de `pipeline/validar.py` (cada
cifra está literalmente en el texto y cada apartado está en una ficha o en «No formalizado»). No se
edita a mano: se corrige la ficha y se regenera.

Formalizado: 41 deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con 305 casos comprobados por el kernel.

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/galicia-manual.md`):
* [Galicia 5.Dieciocho] `honorariosYTasasCertificadoEficienciaEnergetica`: La cuantía es el coste efectivo de los honorarios del certificado y de las tasas de inscripción, no un porcentaje de un gasto, ni un importe fijo por unidad, ni un tipo medio: el texto solo fija un límite único de 150 €, sin porcentaje ni importe de partida expresable con las reglas de cuantía.

No formalizado:
- [Galicia 5.Tres.4] no formalizado: Solo establece la incompatibilidad entre las deducciones de este apartado, sin cuantía ni límite de renta propio: es una regla de aplicación conjunta, no una regla de cálculo comprobable.
- [Galicia 5.Nueve.3] no formalizado: El texto facilitado no reproduce el contenido de este apartado, por lo que no hay ninguna regla de cuantía o de límite que formalizar.
- [Galicia 5.Nueve.4] no formalizado: El texto facilitado no reproduce el contenido de este apartado, por lo que no hay ninguna regla de cuantía o de límite que formalizar.
- [Galicia 5.Once.3] no formalizado: Solo establece la pérdida del beneficio fiscal por incumplimiento de los requisitos; no contiene regla de cuantía ni de límite de renta comprobable.
- [Galicia 5.Once.4] no formalizado: Solo establece la incompatibilidad, para las mismas inversiones, con las deducciones de los apartados 9 y 10; no fija cuantía ni límite de esta deducción y remite a otras deducciones.
- [Galicia 5.Doce.2] no formalizado: Solo impone el deber de justificación documental al contribuyente y una obligación de información a las entidades beneficiarias ante la Agencia Tributaria de Galicia; no contiene cifras ni una regla de cuantía o de límite comprobable.
- [Galicia 5.Diecisiete] no formalizado: El apartado está suprimido: el texto oficial no contiene ninguna regla de deducción, ni cuantía, ni límite de renta, por lo que no hay nada comprobable que formalizar.
- [Galicia 5.Dieciocho.5] no formalizado: solo establece una incompatibilidad con otra deducción, sin cuantía, base ni límite que formalizar.
- [Galicia 5.Veinte.2] no formalizado: Solo define qué obras tienen la consideración de rehabilitación (permisos y autorizaciones, objeto principal y superación del 25 % del precio de adquisición o del valor de mercado descontado el suelo, con regla de cálculo del valor del suelo), sin fijar ninguna cuantía ni límite de la deducción que pueda expresarse como porcentaje, importe o tramo.
- [Galicia 5.Veintidós.7] no formalizado: regula el límite de la cuota autonómica negativa y el arrastre de la cantidad no deducida por esa causa, reglas que se aplican al integrar todas las deducciones y que no definen por sí solas la cuantía ni el límite de renta de esta ficha.
- [Galicia 5.Veintitrés.4] no formalizado: Regula solo la conservación del derecho cuando el contrato dura menos de tres años y se reanuda en seis meses con una suma de duraciones de al menos tres años; es un requisito de permanencia sin cifra de cuantía ni umbral de renta formalizable.
- [Galicia 5.Veintitrés.5] no formalizado: Establece que la deducción no puede generar cuota autonómica negativa y la compensación de la cantidad no deducida en los cuatro ejercicios siguientes, reglas de integración que se aplican al conjunto de deducciones y no definen cuantía ni límite de renta.
-/

namespace LeyEspanola.Territorial.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. Las propone el árbitro del pipeline a partir de las dudas de cada ficha, y se aceptan solo si la lectura alternativa usa cifras del texto y cambia el importe. -/
structure Criterios where
  /-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `segundoHijoBaseHasta22000`: El texto no dice si el ordinal del hijo se cuenta solo entre los hijos del contribuyente o entre todos los hijos que conviven en la unidad familiar. `true` = El ordinal se cuenta solo entre los hijos del contribuyente, de modo que el hijo propio más el nacido hacen que este sea el segundo hijo (1.200 euros). (adoptada por defecto); `false` = El ordinal se cuenta entre todos los hijos que conviven en la unidad familiar, incluido el que adoptó el cónyuge de una relación anterior, de modo que el nacido es el tercer hijo (2.400 euros).
  Caso: Contribuyente con un hijo propio y otro que adoptó su cónyuge de una relación anterior: el hijo nacido da 1.200 euros, 600 en cada declaración si convive con ambos progenitores, contando solo los hijos del contribuyente; y 2.400 euros, 1.200 en cada una, si se cuenta también el hijo del cónyuge.
  Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
  ordenDelHijoEntreLosDelContribuyente : Bool := true
  /-- [Galicia 5.Cuatro] `acogimientoFamiliar`: El precepto no dice qué importe deduce cada uno cuando el mismo menor es acogido por dos contribuyentes que no son matrimonio ni pareja de hecho de la disposición adicional tercera de la Ley 2/2006. `true` = El importe se prorratea por partes iguales entre los contribuyentes que tienen al menor en acogimiento, de modo que dos acogedores deducen 150 euros cada uno. (adoptada por defecto); `false` = El prorrateo se aplica únicamente al acogimiento por matrimonios o parejas de hecho, por lo que dos acogedores no casados ni pareja de hecho deducen cada uno los 300 euros íntegros.
  Caso: Dos personas no casadas ni pareja de hecho acogen al mismo menor: con la ficha cada declaración resta 150 euros (300 repartidos); con la lectura alternativa cada una resta 300 euros, mientras que un matrimonio en declaración individual sigue restando 150 euros cada cónyuge.
  Fuente: [Galicia 5.Cuatro]. -/
  prorrateoSoloParaMatrimoniosYParejasDeHecho : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoDeHijosMenoresUnHijo`: El texto fija el límite de 400 euros pero no dice si ese tope es por contribuyente o por el conjunto de descendientes compartidos, que es lo que luego se prorratea. `true` = El tope de 400 euros se aplica a cada contribuyente sobre los gastos que satisface, y el resultado se prorratea después, de modo que la suma puede superar 400 euros. (adoptada por defecto); `false` = El tope de 400 euros limita el importe único de la deducción por los mismos descendientes y solo ese importe ya topado se reparte entre los contribuyentes.
  Caso: Matrimonio con un hijo de 2 años en escuela infantil y 1.500 euros de gastos (30 % = 450). Con el tope por contribuyente cada uno deduce 225 euros, 450 en total; con el tope único de 400 prorrateado, cada uno deduce 200 euros, 400 en total.
  Fuente: [Galicia 5.Cinco]. -/
  topePorUnidadAntesDelProrrateo : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoDeHijosMenoresUnHijo`: El texto eleva el límite a 600 euros «si tienen dos o más hijos» sin decir si en esa cuenta entran solo los hijos de tres años o menos o todos los hijos del contribuyente. `true` = Solo cuentan como hijos a estos efectos los que tienen tres años o menos, porque el requisito a) se refiere a «los hijos», así que con un hijo de 2 años y otro de 6 el tope es el de 400 euros. (adoptada por defecto); `false` = Cuentan todos los hijos, sea cual sea su edad, porque la elevación a 600 euros no lleva ninguna calificación de edad, así que con un hijo de 2 años y otro de 6 el tope es el de 600 euros.
  Caso: Contribuyente con un hijo de 2 años en escuela infantil y otro de 6, y 1.500 euros de gastos (30 % = 450). Si solo cuentan los hijos de tres años o menos, el tope es 400 y deduce 400; si cuentan todos los hijos, el tope es 600 y deduce los 450 íntegros porque no llega al límite.
  Fuente: [Galicia 5.Cinco]. -/
  computoDeTodosLosHijosParaElTope : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoDeHijosMenoresDosOMasHijos`: El texto pone un tope de 600 euros pero no aclara si ese tope es de cada contribuyente o del importe único que luego se prorratea entre los dos. `true` = El tope de 600 euros es por contribuyente: cada cónyuge limita su propia deducción y después se prorratea el gasto. (adoptada por defecto); `false` = El tope de 600 euros es único por unidad familiar: lo que suman las deducciones de ambos cónyuges no puede pasar de 600 euros.
  Caso: Matrimonio con dos hijos y 3.000 euros de gastos: si el tope es de cada uno, cada cónyuge deduce 450 euros (900 en total); si el tope es único de la familia, entre los dos deducen 600 euros (300 cada uno).
  Fuente: [Galicia 5.Cinco]. -/
  ambitoDelTopeMaximoAlProrratear : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoDeHijosMenoresDosOMasHijos`: El texto no dice si los «dos o más hijos» que elevan el tope a 600 euros son todos los hijos o solo los que están en la situación protegida, los menores de tres años. `true` = Cuentan todos los hijos: con un hijo de 2 años y otro de 10 se alcanzan los dos hijos y el tope es de 600 euros. (adoptada por defecto); `false` = Solo cuentan los hijos menores de tres años: con un único hijo de 2 años hay un solo hijo computable y el tope es de 400 euros.
  Caso: Contribuyente con un hijo de 2 años y otro de 10 y 2.500 euros de gastos: si cuentan los dos hijos, el 30 % son 750 euros y se deducen 600; si solo cuenta el de 2 años, el 30 % sigue siendo 750 pero se deducen 400.
  Fuente: [Galicia 5.Cinco]. -/
  hijosQueCuentanParaElTopeDeSeiscientos : Bool := true
  /-- [Galicia 5.Seis] `discapacitadosMayores65AyudaTercerasPersonas`: El texto no dice si el límite máximo de 600 euros se aplica a cada contribuyente que cumpla los requisitos o una sola vez para la unidad familiar cuando se tributa conjuntamente. `true` = El límite de 600 euros es individual, de modo que cada cónyuge que cumpla los requisitos (65 años, 65 % de discapacidad) puede deducir hasta 600 euros y la unidad familiar conjunta hasta 1.200 euros. (adoptada por defecto); `false` = El límite de 600 euros opera una sola vez para la unidad familiar, también en tributación conjunta, sin multiplicarse por el número de contribuyentes que cumplan los requisitos.
  Caso: Matrimonio en tributación conjunta: cada cónyuge tiene 67 años, un 65 % de discapacidad y satisface 8.000 euros a una tercera persona. El 10 % de cada uno son 800 euros, así que con el tope por contribuyente la deducción es de 1.200 euros (600 + 600) y con el tope único por unidad familiar, de 600 euros. En el caso de los 5.000 euros por cónyuge del enunciado ambas lecturas coinciden (500 + 500 = 1.000 euros), porque el tope ni siquiera llega a operar.
  Fuente: [Galicia 5.Seis]. -/
  topeIndividualPorContribuyenteFrenteATopeUnicoFamiliar : Bool := true
  /-- [Galicia 5.Siete] `alquilerViviendaHabitual`: Si la duplicación por discapacidad del 33 % se acumula a la variante de dos o más hijos menores de edad y si también duplica el límite por contrato, o si solo eleva la cuantía básica. `true` = La duplicación se aplica sobre la cuantía básica del 10 % con tope de 300 euros, de modo que el arrendatario con dos hijos y discapacidad queda en el 20 % con tope de 600 euros. (adoptada por defecto); `false` = La duplicación se aplica sobre la cuantía ya elevada por tener dos o más hijos menores, de modo que el mismo arrendatario queda en el 40 % con tope de 1.200 euros.
  Caso: Alquiler de 6.000 euros con dos hijos menores y un 33 % de discapacidad reconocida: con la ficha se deducen 600 euros (el 20 % son 1.200, pero topa en 600); con la otra lectura se deducen 1.200 euros (el 40 % son 2.400, pero topa en 1.200).
  Fuente: [Galicia 5.Siete]. -/
  duplicacionPorDiscapacidadSeAcumulaALaVarianteDeDosOMasHijosYAlLimite : Bool := true
  /-- [Galicia 5.Ocho] `gastosNuevasTecnologiasHogar`: Si el límite máximo de 100 euros es por contribuyente o por hogar/declaración, y cómo se reparte cuando varios contribuyentes del mismo hogar soportan el gasto. `true` = El límite de 100 euros es individual: cada cónyuge que soporte el gasto puede deducir hasta 100 euros por su parte. (adoptada por defecto); `false` = El límite de 100 euros es único por hogar/declaración: entre todos los contribuyentes del mismo hogar no se superan 100 euros, repartiéndose el tope.
  Caso: Matrimonio en tributación individual con una sola línea del hogar de 400 euros, soportada a partes iguales (200 cada uno): al 30% cada cónyuge tendría 60 euros, de modo que con el tope individual deducen 60 + 60 = 120 euros, mientras que con el tope único por hogar el total se queda en 100 euros.
  Fuente: [Galicia 5.Ocho]. -/
  topeDelLimitePorContribuyenteOHogar : Bool := true
  /-- [Galicia 5.Once.1] [Galicia 5.Once.2] `inversionAccionesEmpresasEnExpansionMab`: Si el límite de 4.000 euros grava la deducción total calculada antes de prorratear o la cuota que se deduce en cada uno de los cuatro ejercicios. `true` = El límite de 4.000 euros se aplica a la deducción total (15 % de lo invertido) y el resultado, ya topeado, se prorratea al 25 % en cuatro años. (adoptada por defecto); `false` = El límite de 4.000 euros se aplica a la cuota de cada ejercicio, de modo que el 15 % se prorratea sin tope previo y solo se recorta lo que exceda de 4.000 euros en un año.
  Caso: Con 40.000 euros invertidos la deducción total es 6.000 euros: con el tope sobre el total se deducen 1.000 euros al año (4.000 entre 4); con el tope por ejercicio se deducen 1.500 euros al año (6.000 entre 4), porque no se llega a los 4.000.
  Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2]. -/
  topeDeMilAplicadoAlTotalAntesDeProrratearOACadaEjercicio : Bool := true
  /-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] `inversionEmpresasActividadesAgrarias`: El texto fija un «límite conjunto de 20.000 euros» sin decir si es conjunto por contribuyente, por declaración o por unidad familiar. `true` = El tope de 20.000 euros es individual de cada contribuyente, con tope_conjunta nulo (ficha actual). (adoptada por defecto); `false` = El tope de 20.000 euros es conjunto de la declaración o unidad familiar, de modo que se agota con la suma de las deducciones de todos los contribuyentes que invierten.
  Caso: Dos personas aportan 200.000 euros cada una en la misma escritura: con la ficha cada una deduce 20.000 euros (40.000 en total); con la lectura alternativa solo caben 20.000 euros entre las dos.
  Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]. -/
  titularidadDelLimiteConjunto : Bool := true
  /-- [Galicia 5.Veinte.1] `adquisicionRehabilitacionViviendaNoHabitualAldeaModelo`: El texto fija la base máxima en 4.500 euros anuales sin decir si ese límite se agota por vivienda o se aplica a cada contribuyente que la adquiere o rehabilita. `true` = Los 4.500 euros son un tope único de la vivienda, con independencia de cuántos contribuyentes la adquieran, de modo que la base conjunta no pasa de 4.500 euros. (adoptada por defecto); `false` = Los 4.500 euros son un tope por contribuyente, de modo que cada uno de los que adquiere la vivienda aplica su propio límite de 4.500 euros.
  Caso: Dos hermanos adquieren conjuntamente una vivienda de uso esporádico en una aldea modelo y satisfacen 6.000 euros cada uno: con la lectura adoptada la base es 4.500 euros y la deducción 675 euros en total; con la alternativa cada hermano deduce el 15 % de 4.500 euros, 675 euros cada uno, 1.350 euros entre los dos.
  Fuente: [Galicia 5.Veinte.1]. -/
  baseMaximaPorContribuyente : Bool := true
  /-- [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] `arrendamientoViviendasVacias`: El texto no dice si el copropietario que no formaliza el contrato conserva su parte, ni si esa parte se traslada al que sí lo formaliza. `true` = La ficha no prorratea: cada contribuyente propietario o usufructuario que pone la vivienda en arrendamiento deduce los 500 euros enteros por vivienda. (adoptada por defecto); `false` = El apartado 2 obliga a prorratear el importe según el porcentaje de participación en la propiedad, de modo que cada copropietario deduce solo la parte proporcional de los 500 euros y la parte del que no tiene derecho no se traslada al otro.
  Caso: Dos hermanos copropietarios al 50 % ponen en alquiler la misma vivienda vacía por 650 euros al mes: con la ficha cada uno resta 500 euros de su cuota (1.000 euros en total entre los dos); con el prorrateo del apartado 2 cada uno resta 250 euros (500 euros en total).
  Fuente: [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3]. -/
  prorrateoSegunParticipacionEnLaPropiedad : Bool := true

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijo con base a partir de 22.000,01 euros: 300 euros.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en el período impositivo y convive con el contribuyente en la fecha de devengo del impuesto.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.
* La residencia que incrementa la cuantía es la del contribuyente, en municipios de menos de 5.000 habitantes y en los resultantes de procedimientos de fusión o incorporación.

Cifras y su texto literal:
* `cuantia.por_unidad`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros»
* `limite_renta.desde`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros»
* `incrementos[0].si[0].valor`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El texto no aclara si el incremento del 20 % por residencia se calcula sobre la cuantía ya duplicada por discapacidad o solo sobre la cuantía base.
Caso: Residente en un municipio de 3.000 habitantes con un hijo con discapacidad reconocida del 33 %: ¿720 euros (300 × 1,2 × 2) o 660 euros (300 × 2 + 20 % de 300)?
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoHijoBaseDesde22000 : Ficha :=
  { cuantia := .fija (euros 300) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoHijoBaseDesde22000.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoHijoBaseDesde22000.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoHijoBaseDesde22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoHijoBaseDesde22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoHijoBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijo con base hasta 22.000 euros: 360 euros.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en el período impositivo y convive con el contribuyente en la fecha de devengo del impuesto.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.
* La residencia que incrementa la cuantía es la del contribuyente, en municipios de menos de 5.000 habitantes y en los resultantes de procedimientos de fusión o incorporación.

Cifras y su texto literal:
* `cuantia.por_unidad`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El texto no aclara si el incremento del 20 % por residencia se calcula sobre la cuantía ya duplicada por discapacidad o solo sobre la cuantía base.
Caso: Residente en un municipio de 3.000 habitantes con un hijo con discapacidad reconocida del 33 %: ¿864 euros (360 × 1,2 × 2) o 792 euros (360 × 2 + 20 % de 360)?
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoHijoBaseHasta22000 : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoHijoBaseHasta22000.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoHijoBaseHasta22000.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoHijoBaseHasta22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoHijoBaseHasta22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Parto múltiple con base a partir de 22.000,01 euros: 360 euros por cada hijo.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El nacimiento se produce en un parto múltiple.
* Los hijos nacen en el período impositivo y conviven con el contribuyente en la fecha de devengo del impuesto.
* Si los hijos conviven con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido y debe estar reconocido.
* La residencia que incrementa la cuantía es la del contribuyente, en municipios de menos de 5.000 habitantes y en los resultantes de procedimientos de fusión o incorporación.

Cifras y su texto literal:
* `cuantia.por_unidad`: «En caso de parto múltiple, esta deducción ascenderá a 360 euros por cada hijo.»
* `limite_renta.desde`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros»
* `incrementos[0].si[0].valor`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: La elevación a 360 euros por parto múltiple se regula solo en la letra a); el texto no dice cómo se combina el parto múltiple con las cuantías reforzadas de segundo y tercer hijo de la letra b).
Caso: Gemelos con base imponible total menos mínimos de 21.000 euros: ¿360 euros por cada uno o 360 por el primero y 1.200 por el segundo?
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def partoMultipleBaseDesde22000 : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : partoMultipleBaseDesde22000.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : partoMultipleBaseDesde22000.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : partoMultipleBaseDesde22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : partoMultipleBaseDesde22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : partoMultipleBaseDesde22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Segundo hijo con base hasta 22.000 euros: 1.200 euros.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se trata del segundo hijo.
* El hijo nace o es adoptado en el período impositivo y convive con el contribuyente en la fecha de devengo del impuesto.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.
* La residencia que incrementa la cuantía es la del contribuyente, en municipios de menos de 5.000 habitantes y en los resultantes de procedimientos de fusión o incorporación.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.» -/
def segundoHijoBaseHasta22000 (c : Criterios := {}) : Ficha :=
  match c.ordenDelHijoEntreLosDelContribuyente with
  | true =>
    { cuantia := .fija (euros 1200) none
      limite := { individual := some (euros 22000) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .fija (euros 2400) none
      limite := { individual := some (euros 22000) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (segundoHijoBaseHasta22000 { ordenDelHijoEntreLosDelContribuyente := false }).importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2880 := by decide
example : segundoHijoBaseHasta22000.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1440 := by decide
example : segundoHijoBaseHasta22000.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1440 := by decide
example : segundoHijoBaseHasta22000.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoBaseHasta22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : segundoHijoBaseHasta22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : segundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Tercer hijo o siguientes con base hasta 22.000 euros: 2.400 euros.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se trata del tercer hijo o de un hijo de orden posterior.
* El hijo nace o es adoptado en el período impositivo y convive con el contribuyente en la fecha de devengo del impuesto.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.
* La residencia que incrementa la cuantía es la del contribuyente, en municipios de menos de 5.000 habitantes y en los resultantes de procedimientos de fusión o incorporación.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 % para los contribuyentes residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El texto no precisa si el orden del hijo se cuenta dentro de la unidad familiar o entre los hijos del contribuyente.
Caso: Familia con dos hijos de un matrimonio anterior del cónyuge y un nacido nuevo: ¿se aplican 360 euros o 2.400 euros?
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def tercerHijoSiguientesBaseHasta22000 : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : tercerHijoSiguientesBaseHasta22000.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2880 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 4800 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : tercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Dos ejercicios siguientes al nacimiento con base entre 22.000,01 y 31.000 euros: 300 euros.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en los dos períodos impositivos siguientes al del nacimiento o adopción.
* El hijo convive con el contribuyente en la fecha de devengo de cada uno de esos períodos.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.

Cifras y su texto literal:
* `cuantia.por_unidad`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros»
* `limite_renta.individual`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros»
* `limite_renta.desde`: «300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros»
* `incrementos[0].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El incremento del 20 % por residir en municipios de menos de 5.000 habitantes está redactado en el apartado 1 y el texto no dice si alcanza también a las cuantías de los dos períodos impositivos siguientes.
Caso: Familia con base de 25.000 euros residente en un municipio de 3.000 habitantes en el primer ejercicio siguiente al nacimiento: ¿300 euros o 360 euros?
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def siguientesEjerciciosBaseEntre22000y31000 : Ficha :=
  { cuantia := .fija (euros 300) none
    limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : siguientesEjerciciosBaseEntre22000y31000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : siguientesEjerciciosBaseEntre22000y31000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Dos ejercicios siguientes al nacimiento con base hasta 22.000 euros: 360 euros.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en los dos períodos impositivos siguientes al del nacimiento o adopción.
* El hijo convive con el contribuyente en la fecha de devengo de cada uno de esos períodos.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.

Cifras y su texto literal:
* `cuantia.por_unidad`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El incremento del 20 % por residir en municipios de menos de 5.000 habitantes está redactado en el apartado 1 y el texto no dice si alcanza también a las cuantías de los dos períodos impositivos siguientes.
Caso: Familia con base de 20.000 euros residente en un municipio de 3.000 habitantes en el ejercicio siguiente al nacimiento: ¿360 euros o 432 euros?
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def siguientesEjerciciosBaseHasta22000 : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : siguientesEjerciciosBaseHasta22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : siguientesEjerciciosBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Dos ejercicios siguientes al nacimiento del segundo hijo con base hasta 22.000 euros: 1.200 euros.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en los dos períodos impositivos siguientes al del nacimiento o adopción.
* Se trata del segundo hijo.
* El hijo convive con el contribuyente en la fecha de devengo de cada uno de esos períodos.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El texto no aclara si el incremento del 20 % por residencia en municipios de menos de 5.000 habitantes alcanza a las cuantías de los dos períodos impositivos siguientes.
Caso: Segundo hijo, base de 20.000 euros, municipio de 3.000 habitantes, ejercicio siguiente al nacimiento: ¿1.200 euros o 1.440 euros?
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def siguientesEjerciciosSegundoHijoBaseHasta22000 : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : siguientesEjerciciosSegundoHijoBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Dos ejercicios siguientes al nacimiento del tercer hijo o siguientes con base hasta 22.000 euros: 2.400 euros.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica en los dos períodos impositivos siguientes al del nacimiento o adopción.
* Se trata del tercer hijo o de un hijo de orden posterior.
* El hijo convive con el contribuyente en la fecha de devengo de cada uno de esos períodos.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado y debe estar reconocido.

Cifras y su texto literal:
* `cuantia.por_unidad`: «Esta cuantía será de 1.200 euros si se trata del segundo hijo y de 2.400 si se trata del tercer hijo o siguientes.»
* `limite_renta.individual`: «360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán en el caso de que el nacido o adoptado tenga reconocido un grado de discapacidad igual o superior al 33 %.»

Duda: El texto no aclara si el incremento del 20 % por residencia en municipios de menos de 5.000 habitantes alcanza a las cuantías de los dos períodos impositivos siguientes.
Caso: Tercer hijo, base de 20.000 euros, municipio de 3.000 habitantes, ejercicio siguiente al nacimiento: ¿2.400 euros o 2.880 euros?
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def siguientesEjerciciosTercerHijoSiguientesBaseHasta22000 : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 4800 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : siguientesEjerciciosTercerHijoSiguientesBaseHasta22000.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide

/-- [Galicia 5.Tres.1] [Galicia 5.Tres.3] Familias con dos descendientes.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* hijos al menos 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los descendientes deben generar a favor del contribuyente el derecho a la aplicación del mínimo por descendientes establecido por la normativa reguladora del impuesto.
* El número de descendientes y su derecho al mínimo se miden en la fecha de devengo del impuesto.
* El grado de discapacidad igual o superior al 65 % puede ser del contribuyente o de alguno de los descendientes que den derecho a la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrá deducir de la cuota íntegra autonómica la cantidad de 250 euros»
* `condiciones[0][0].valor`: «tenga dos descendientes que generen a su favor el derecho a la aplicación del correspondiente mínimo por descendientes»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «la deducción anterior se duplicará»

Duda: El texto no aclara si el importe se repite por cada descendiente cuando hay más de dos, ni si cambia la cuantía con el número de descendientes.
Caso: Contribuyente con tres descendientes con derecho al mínimo por descendientes: 250 euros (una sola vez) o 750 euros (por descendiente).
Fuente: [Galicia 5.Tres.1] [Galicia 5.Tres.3]. -/
def familiasConDosDescendientes : Ficha :=
  { cuantia := .fija (euros 250) none
    seProrratea := true
    condiciones := [[{ dato := .hijos, comparacion := .desde, valor := 2 }]]
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

example : familiasConDosDescendientes.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiasConDosDescendientes.importe { hijos := 1, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiasConDosDescendientes.importe { gradoDiscapacidad := 65, hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiasConDosDescendientes.importe { gradoDiscapacidad := 64, hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiasConDosDescendientes.importe { hijos := 2, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiasConDosDescendientes.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiasConDosDescendientes.importe { hijos := 2, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : familiasConDosDescendientes.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Familia numerosa de hasta dos hijos.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* familia numerosa
* hijos como mucho 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe poseer el título de familia numerosa en la fecha de devengo del impuesto.
* No debe disfrutar del título de familia numerosa de categoría especial.
* El grado de discapacidad igual o superior al 65 % puede ser del contribuyente o de alguno de los descendientes que den derecho a la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «en caso de que se trate de familias de hasta dos hijos/as, 250 euros»
* `condiciones[1][0].valor`: «familias de hasta dos hijos/as»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «las deducciones anteriores se duplicarán» -/
def familiaNumerosaHastaDosHijos : Ficha :=
  { cuantia := .fija (euros 250) none
    seProrratea := true
    condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }],
      [{ dato := .hijos, comparacion := .hasta, valor := 2 }]]
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

example : familiaNumerosaHastaDosHijos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaHastaDosHijos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaHastaDosHijos.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaHastaDosHijos.importe { gradoDiscapacidad := 65, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaHastaDosHijos.importe { gradoDiscapacidad := 64, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaHastaDosHijos.importe { familiaNumerosa := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaHastaDosHijos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaNumerosaHastaDosHijos.importe { familiaNumerosa := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : familiaNumerosaHastaDosHijos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Familia numerosa de categoría especial con hasta dos hijos.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* familia numerosa especial
* hijos como mucho 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe poseer el título de familia numerosa de categoría especial en la fecha de devengo del impuesto.
* El grado de discapacidad igual o superior al 65 % puede ser del contribuyente o de alguno de los descendientes que den derecho a la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «salvo que disfruten del título de categoría especial, en cuyo caso será de 400 euros»
* `condiciones[1][0].valor`: «familias de hasta dos hijos/as»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «las deducciones anteriores se duplicarán» -/
def familiaNumerosaEspecialHastaDosHijos : Ficha :=
  { cuantia := .fija (euros 400) none
    seProrratea := true
    condiciones := [[{ dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }],
      [{ dato := .hijos, comparacion := .hasta, valor := 2 }]]
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

example : familiaNumerosaEspecialHastaDosHijos.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 3, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { gradoDiscapacidad := 65, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 800 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { gradoDiscapacidad := 64, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { familiaNumerosaEspecial := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 800 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { familiaNumerosaEspecial := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1200 := by decide
example : familiaNumerosaEspecialHastaDosHijos.importe { familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Familia numerosa en el resto de los casos.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* familia numerosa o familia numerosa especial
* hijos mayor que 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe poseer el título de familia numerosa, de cualquier categoría, en la fecha de devengo del impuesto.
* La deducción se aplica en el resto de los casos, es decir, cuando la familia numerosa no sea de hasta dos hijos/as y por tanto no proceda la letra a).
* Los 250 euros se añaden al importe base de la letra a) y se repiten por cada hijo/a de la familia numerosa.
* El grado de discapacidad igual o superior al 65 % puede ser del contribuyente o de alguno de los descendientes que den derecho a la deducción.

Cifras y su texto literal:
* `cuantia.por_unidad`: «la deducción se incrementará en 250 euros adicionales por cada hijo/a»
* `condiciones[1][0].valor`: «familias de hasta dos hijos/as»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «las deducciones anteriores se duplicarán»

Duda: El texto no aclara si el incremento de 250 euros por hijo/a se suma al importe de 250 euros de la letra a) ni si se computan todos los hijos/as o solo los que exceden de dos; el límite de más de dos hijos/as de la ficha se deduce de «el resto de los casos» frente a «familias de hasta dos hijos/as», sin que la cifra se escriba en el texto.
Caso: Familia numerosa con tres hijos/as: 750 euros (solo 250 por cada uno de los tres), 1.000 euros (250 de base más 250 por cada hijo/a) o 1.250 euros (250 de base más 250 por cada hijo/a que exceda de dos).
Fuente: [Galicia 5.Tres.2] [Galicia 5.Tres.3]. -/
def familiaNumerosaRestoDeCasos : Ficha :=
  { cuantia := .fija (euros 250) none
    seProrratea := true
    condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }, { dato := .familiaNumerosaEspecial, comparacion := .desde, valor := 1 }],
      [{ dato := .hijos, comparacion := .mayorQue, valor := 2 }]]
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

example : familiaNumerosaRestoDeCasos.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 3, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 3, familiaNumerosaEspecial := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 2, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaRestoDeCasos.importe { gradoDiscapacidad := 65, hijos := 3, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaRestoDeCasos.importe { gradoDiscapacidad := 64, hijos := 3, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : familiaNumerosaRestoDeCasos.importe { hijos := 3, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide

/-- [Galicia 5.Cuatro] Deducción por acogimiento familiar de menores.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El menor debe estar en régimen de acogimiento familiar simple, permanente, provisional o preadoptivo, administrativo o judicial.
* El acogimiento debe estar formalizado por el órgano competente en materia de menores de la Xunta de Galicia.
* No da lugar a la deducción el acogimiento familiar preadoptivo cuando se produzca la adopción del menor durante el período impositivo, sin perjuicio de la deducción por adopción.
* En el caso de acogimiento por matrimonios o por parejas de hecho de la disposición adicional tercera de la Ley 2/2006, de 14 de junio, de derecho civil de Galicia, el importe se prorratea por partes iguales en la declaración de cada uno de ellos si optan por la declaración individual.

Cifras y su texto literal:
* `cuantia.por_unidad`: «la cantidad de 300 euros por cada menor en régimen de acogimiento familiar simple»

Duda: El texto no dice si la deducción se prorratea por el tiempo en que el acogimiento ha estado vigente durante el período impositivo.
Caso: Menor en acogimiento familiar permanente solo tres meses del año: el texto no aclara si proceden los 300 euros íntegros o su parte proporcional.
Fuente: [Galicia 5.Cuatro]. -/
def acogimientoFamiliar (c : Criterios := {}) : Ficha :=
  match c.prorrateoSoloParaMatrimoniosYParejasDeHecho with
  | true =>
    { cuantia := .fija (euros 300) none
      seProrratea := true }
  | false =>
    { cuantia := .fija (euros 300) none }

example : (acogimientoFamiliar { prorrateoSoloParaMatrimoniosYParejasDeHecho := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide
example : acogimientoFamiliar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : acogimientoFamiliar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : acogimientoFamiliar.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : acogimientoFamiliar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : acogimientoFamiliar.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : acogimientoFamiliar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores (un hijo).

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 3
* hijos menor que 2

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los hijos deben quedar al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años.
* El cuidado debe venir impuesto por motivos de trabajo, por cuenta propia o ajena, de los contribuyentes.
* Ambos padres deben realizar una actividad por cuenta propia o ajena por la que estén dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social.
* La edad de tres años o menos es la del hijo, no la del contribuyente.
* Se deduce el 30 % de las cantidades satisfechas en el período, sin que la deducción pueda superar el límite máximo indicado.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «con el límite máximo de 400 euros»
* `limite_renta.individual`: «la base imponible total menos los mínimos personal y familiar para efectos del IRPF no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «los hijos tengan tres o menos años de edad»
* `condiciones[1][0].valor`: «600 euros si tienen dos o más hijos» -/
def cuidadoDeHijosMenoresUnHijo (c : Criterios := {}) : Ficha :=
  match c.topePorUnidadAntesDelProrrateo, c.computoDeTodosLosHijosParaElTope with
  | true, true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 400) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .menorQue, valor := 2 }]] }
  | true, false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }]] }
  | false, true =>
    { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 400) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .menorQue, valor := 2 }]] }
  | false, false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600), topePorUnidad := some (euros 400) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }]] }

example : (cuidadoDeHijosMenoresUnHijo { topePorUnidadAntesDelProrrateo := false }).importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 800 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 400 := by decide
example : (cuidadoDeHijosMenoresUnHijo { computoDeTodosLosHijosParaElTope := false }).importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 4, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 400 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoDeHijosMenoresUnHijo.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores (dos o más hijos).

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 3
* hijos al menos 2

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los hijos deben quedar al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años.
* El cuidado debe venir impuesto por motivos de trabajo, por cuenta propia o ajena, de los contribuyentes.
* Ambos padres deben realizar una actividad por cuenta propia o ajena por la que estén dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social.
* La edad de tres años o menos es la del hijo, no la del contribuyente.
* Se deduce el 30 % de las cantidades satisfechas en el período, sin que la deducción pueda superar el límite máximo indicado.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «y 600 euros si tienen dos o más hijos»
* `limite_renta.individual`: «la base imponible total menos los mínimos personal y familiar para efectos del IRPF no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «los hijos tengan tres o menos años de edad»
* `condiciones[1][0].valor`: «600 euros si tienen dos o más hijos» -/
def cuidadoDeHijosMenoresDosOMasHijos (c : Criterios := {}) : Ficha :=
  match c.ambitoDelTopeMaximoAlProrratear, c.hijosQueCuentanParaElTopeDeSeiscientos with
  | true, true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }]] }
  | true, false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }, { dato := .edad, comparacion := .hasta, valor := 3 }]] }
  | false, true =>
    { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }]] }
  | false, false =>
    { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }, { dato := .edad, comparacion := .hasta, valor := 3 }]] }

example : (cuidadoDeHijosMenoresDosOMasHijos { ambitoDelTopeMaximoAlProrratear := false }).importe { edad := 3, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1200 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : (cuidadoDeHijosMenoresDosOMasHijos { hijosQueCuentanParaElTopeDeSeiscientos := false }).importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 4, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoDeHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Seis] Deducción por discapacidad igual o superior al 65 % y edad igual o superior a 65 años con ayuda de terceras personas.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad al menos 65
* grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La edad y el grado de discapacidad son los del propio contribuyente que deduce.
* El contribuyente debe precisar ayuda de terceras personas.
* Se debe acreditar la necesidad de la ayuda de terceras personas.
* El contribuyente no puede ser usuario de residencias públicas o concertadas de la Comunidad Autónoma de Galicia.
* Las cantidades deducibles son las satisfechas a los terceros que prestan la ayuda.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 10 % de las cantidades satisfechas a los terceros»
* `cuantia.tope_individual`: «con un límite máximo de 600 euros»
* `limite_renta.individual`: «no exceda de 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o de 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «Los contribuyentes de edad igual o superior a sesenta y cinco años»
* `condiciones[1][0].valor`: «afectados por un grado de discapacidad igual o superior al 65 %» -/
def discapacitadosMayores65AyudaTercerasPersonas (c : Criterios := {}) : Ficha :=
  match c.topeIndividualPorContribuyenteFrenteATopeUnicoFamiliar with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      condiciones := [[{ dato := .edad, comparacion := .desde, valor := 65 }],
        [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }]] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1000, topeConjunto := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      condiciones := [[{ dato := .edad, comparacion := .desde, valor := 65 }],
        [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }]] }

example : (discapacitadosMayores65AyudaTercerasPersonas { topeIndividualPorContribuyenteFrenteATopeUnicoFamiliar := false }).importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 100000 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 64, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 64, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 100 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : discapacitadosMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Siete] Alquiler de vivienda habitual.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 35

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda arrendada debe ser la vivienda habitual del contribuyente.
* El alquiler debe haberse satisfecho durante el período impositivo.
* La fecha del contrato de arrendamiento debe ser posterior al 1 de enero de 2003.
* Debe haberse constituido el depósito de la fianza a que se refiere el artículo 36.1 de la Ley 29/1994, de arrendamientos urbanos, en el Instituto Gallego de la Vivienda y Suelo, o poseerse copia compulsada de la denuncia presentada ante dicho organismo por no entregar el justificante la persona arrendadora.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo, por lo menos, uno de los cónyuges o, en su caso, el padre o la madre.
* La edad se refiere a la del contribuyente en la fecha de devengo del impuesto.
* La discapacidad que duplica la cuantía es la del arrendatario y debe estar reconocida.

Cifras y su texto literal:
* `cuantia.porcentaje`: «deducir de la cuota íntegra autonómica el 10 %»
* `cuantia.tope_individual`: «un límite de 300 euros por contrato de arrendamiento»
* `limite_renta.individual`: «la base imponible del período, antes de la aplicación de las reducciones por mínimo personal o familiar, no sea superior a 22.000 euros»
* `condiciones[0][0].valor`: «Que su edad, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»
* `incrementos[0].si[0].valor`: «grado de discapacidad igual o superior al 33 %»

Duda: El texto no aclara si el límite por contrato de arrendamiento se comparte entre los contribuyentes que se prorratean la deducción o si cada uno puede aplicarlo íntegro.
Caso: Dos arrendatarios con derecho que pagan 2.500 euros al año: el texto dice que el importe total, sin exceder el límite, se prorratea, pero no precisa la cifra resultante por declaración si uno de ellos no consigna el alquiler.
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitual (c : Criterios := {}) : Ficha :=
  match c.duplicacionPorDiscapacidadSeAcumulaALaVarianteDeDosOMasHijosYAlLimite with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 300) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (alquilerViviendaHabitual { duplicacionPorDiscapacidadSeAcumulaALaVarianteDeDosOMasHijosYAlLimite := false }).importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 36, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 300 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide

/-- [Galicia 5.Siete] Alquiler de vivienda habitual con dos o más hijos menores de edad.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 35
* hijos al menos 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los hijos contados para el número mínimo deben ser menores de edad.
* La vivienda arrendada debe ser la vivienda habitual del contribuyente.
* El alquiler debe haberse satisfecho durante el período impositivo.
* La fecha del contrato de arrendamiento debe ser posterior al 1 de enero de 2003.
* Debe haberse constituido el depósito de la fianza a que se refiere el artículo 36.1 de la Ley 29/1994, de arrendamientos urbanos, en el Instituto Gallego de la Vivienda y Suelo, o poseerse copia compulsada de la denuncia presentada ante dicho organismo por no entregar el justificante la persona arrendadora.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo, por lo menos, uno de los cónyuges o, en su caso, el padre o la madre.
* La edad se refiere a la del contribuyente en la fecha de devengo del impuesto.
* La discapacidad que duplica la cuantía es la del arrendatario y debe estar reconocida.

Cifras y su texto literal:
* `cuantia.porcentaje`: «que será del 20 % con un límite de 600 euros»
* `cuantia.tope_individual`: «un límite de 600 euros si tiene dos o más hijos menores de edad»
* `limite_renta.individual`: «la base imponible del período, antes de la aplicación de las reducciones por mínimo personal o familiar, no sea superior a 22.000 euros»
* `condiciones[0][0].valor`: «Que su edad, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.»
* `condiciones[1][0].valor`: «dos o más hijos menores de edad»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»
* `incrementos[0].si[0].valor`: «grado de discapacidad igual o superior al 33 %»

Duda: El texto no aclara si la duplicación por discapacidad se acumula con esta variante agravada ni si afecta también al límite por contrato.
Caso: Arrendatario con dos hijos menores de edad y grado de discapacidad reconocido del 33 % que paga 6.000 euros de alquiler: no se sabe si aplica el 20 % con tope de 600 euros o el 40 % con tope de 1.200 euros.
Fuente: [Galicia 5.Siete].

Duda: El texto no aclara si los dos hijos menores de edad deben convivir con el arrendatario ni si deben depender de él a efectos del mínimo por descendientes.
Caso: Contribuyente que paga el alquiler de su vivienda habitual y tiene dos hijos menores de edad que residen con la madre en otra vivienda: no se sabe si puede aplicar el 20 % con tope de 600 euros.
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitualDosOMasHijosMenores : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 600) }
    limite := { individual := some (euros 22000) }
    seProrratea := true
    condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }],
      [{ dato := .hijos, comparacion := .desde, valor := 2 }]]
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 36, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, gradoDiscapacidad := 33, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, gradoDiscapacidad := 32, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Ocho] Gastos dirigidos al uso de nuevas tecnologías en los hogares gallegos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe acceder a internet durante el ejercicio mediante la contratación de líneas de alta velocidad.
* La deducción solo se aplica en el ejercicio en que se suscribe el contrato de conexión a líneas de alta velocidad.
* La línea de alta velocidad contratada debe estar destinada al uso exclusivo del hogar.
* La línea contratada no debe estar vinculada al ejercicio de cualquier actividad empresarial o profesional.
* No se aplica si el contrato de conexión supone simplemente un cambio de compañía prestadora del servicio y el contrato con la compañía anterior se realizó en otro ejercicio.
* No se aplica si, al contratar la conexión a una línea de alta velocidad, el contribuyente mantiene al mismo tiempo otras líneas contratadas en ejercicios anteriores.
* El límite máximo de la deducción se aplica respecto a todas las cantidades satisfechas durante el ejercicio, ya correspondan a un solo contrato de conexión, ya a varios que se mantengan simultáneamente.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30% de las cantidades satisfechas en concepto de cuota de alta y cuotas mensuales»
* `cuantia.tope_individual`: «con un límite máximo de 100 euros»

Duda: El texto no concreta qué se entiende por «líneas de alta velocidad».
Caso: Contrato de conexión con una velocidad que no figure como alta velocidad en ninguna definición de la norma: el texto no permite decidir si hay derecho a la deducción.
Fuente: [Galicia 5.Ocho]. -/
def gastosNuevasTecnologiasHogar (c : Criterios := {}) : Ficha :=
  match c.topeDelLimitePorContribuyenteOHogar with
  | true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 100) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 3000, topePorUnidad := some (euros 100) } }

example : (gastosNuevasTecnologiasHogar { topeDelLimitePorContribuyenteOHogar := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 200 := by decide
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 100 := by decide
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 100 := by decide
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : gastosNuevasTecnologiasHogar.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Nueve.1] Inversión en entidades nuevas o de reciente creación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión debe realizarse como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales y cooperativas.
* La participación del contribuyente, computada junto con la del cónyuge o personas unidas por razón de parentesco en línea directa o colateral, por consanguinidad o afinidad hasta el tercer grado incluido, no puede ser superior al 40 % ni inferior al 1 % del capital social de la sociedad objeto de la inversión o de sus derechos de voto en ningún momento y durante los tres años siguientes a la constitución o ampliación; el límite máximo no se aplica en sociedades laborales o cooperativas compuestas únicamente por dos personas socias mientras se mantenga esa circunstancia.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación, sin tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario conforme al artículo 4.8.º Dos.a) de la Ley 19/1991.
* La entidad debe contar, como mínimo, con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, durante los tres años siguientes a la constitución o ampliación.
* En caso de ampliación de capital, la sociedad debe haberse constituido en los tres años anteriores a la fecha de la ampliación y su plantilla media con residencia habitual en Galicia debe incrementarse al menos en una persona en los veinticuatro meses siguientes al inicio del periodo impositivo del impuesto sobre sociedades en que se realizó la ampliación respecto de los doce meses anteriores, manteniéndose el incremento durante otros veinticuatro meses.
* Las operaciones deben formalizarse en escritura pública, especificando la identidad de los inversores y el importe de la inversión respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de tres años siguientes a la constitución o ampliación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «con límite de 6.000 euros»

Duda: El texto no aclara si el límite de 6.000 euros de este apartado y el de 9.000 euros del apartado 2 son alternativos entre sí o se acumulan.
Caso: Inversión de 60.000 euros en una pyme innovadora: la suma de porcentajes daría 27.000 euros; el resultado difiere según si el tope aplicable es 6.000, 9.000 o 15.000 euros.
Fuente: [Galicia 5.Nueve.1]. -/
def inversionEntidadesNuevasORecienteCreacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 6000) } }

example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 6000 := by decide
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevasORecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Nueve.2] Incremento por inversión en entidades innovadoras o participadas por universidades.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben cumplirse todos los requisitos del apartado 1 de este artículo.
* Basta una de las tres circunstancias siguientes, además de cumplir los requisitos del apartado 1.
* La sociedad anónima, limitada, laboral o cooperativa debe acreditar ser pequeña y mediana empresa innovadora conforme a la Orden ECC/1087/2015, de 5 de junio.
* La sociedad anónima, limitada, laboral o cooperativa debe acreditar ser sociedad promotora de un proyecto empresarial que haya obtenido calificación como iniciativa de empleo de base tecnológica conforme al Decreto 56/2007, de 15 de marzo, con inscripción en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica.
* La sociedad anónima, limitada, laboral o cooperativa debe estar participada por universidades u organismos de investigación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá incrementarse en un 15 % adicional»
* `cuantia.tope_individual`: «con límite de 9.000 euros»

Duda: El texto no precisa si el límite de 9.000 euros se refiere solo al importe del incremento del 15 % o al total de la deducción ya incrementada.
Caso: Con 20.000 euros invertidos en una pyme innovadora, el 15 % adicional son 3.000 euros y la deducción total (30 % + 15 %) son 9.000 euros: según la lectura, el tope opera sobre 3.000 o sobre 9.000 euros; con 40.000 euros invertidos la diferencia es entre 3.000 y 9.000 euros.
Fuente: [Galicia 5.Nueve.2]. -/
def inversionEntidadesNuevasORecienteCreacionInnovadoras : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }

example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevasORecienteCreacionInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Diez.1] Inversión en capital de entidades nuevas o de reciente creación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se deducen las cantidades invertidas durante el ejercicio en la adquisición de capital social como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales y cooperativas.
* La participación del contribuyente, computada junto con la del cónyuge o de las personas unidas por razón de parentesco en línea directa o colateral por consanguinidad o afinidad hasta el tercer grado incluido, no puede ser superior al 40 % ni inferior al 1 % del capital social de la sociedad objeto de la inversión ni de sus derechos de voto, en ningún momento y durante los tres años siguientes a la constitución o ampliación.
* El límite máximo de participación en el capital social no se aplica en el caso de sociedades laborales o cooperativas compuestas únicamente por dos personas socias, mientras se mantenga esta circunstancia.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación y no puede tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad debe contar como mínimo con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, con contrato de duración mínima de un año formalizado dentro de los dos años siguientes a la constitución o ampliación, salvo en sociedades laborales o cooperativas.
* Si la inversión se realiza mediante una ampliación de capital, la sociedad mercantil debió de haberse constituido en los tres años anteriores a esa ampliación y su plantilla media con residencia habitual en Galicia debió incrementarse al menos en una persona durante los veinticuatro meses siguientes al inicio del periodo impositivo del impuesto sobre sociedades, manteniéndose el incremento otros doce meses, salvo en sociedades laborales o cooperativas.
* El contribuyente puede formar parte del consejo de administración de la sociedad, pero no puede llevar a cabo funciones ejecutivas ni de dirección ni mantener una relación laboral con la entidad durante diez años, salvo en sociedades laborales o cooperativas.
* Las operaciones deben formalizarse en escritura pública, especificando la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de tres años siguientes a la constitución o ampliación.
* La deducción es incompatible, para las mismas inversiones, con las deducciones previstas en los números 9 y 11 de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 30 % de las cantidades invertidas durante el ejercicio en la adquisición de capital social»
* `cuantia.tope_individual`: «con límite conjunto de 20.000 euros»

Duda: El texto fija un límite de 20.000 euros conjunto para las letras a) y b) del número 1, pero al formalizarse cada letra en una ficha con su propio tope el límite puede aplicarse dos veces.
Caso: Un contribuyente que invierta 60.000 euros en capital social y preste 60.000 euros a la misma entidad: con límite conjunto deduciría 20.000 euros; si los topes se aplican por separado, 18.000 + 18.000 euros.
Fuente: [Galicia 5.Diez.1]. -/
def inversionCapitalEntidadesNuevas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 20000) } }

example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionCapitalEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.1] Préstamos y garantías a entidades nuevas o de reciente creación.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se deducen las cantidades prestadas durante el ejercicio y las garantizadas personalmente por el contribuyente, siempre que el préstamo se otorgue o la garantía se constituya en el ejercicio en el que se procede a la constitución de la sociedad o a la ampliación de capital de la misma.
* En caso de préstamo o garantía no es necesaria una participación del contribuyente en el capital, pero si existe no puede ser superior al 40 %, con los mismos límites temporales de tres años.
* El importe prestado o garantizado por el contribuyente tiene que ser superior al 1 % del patrimonio neto de la sociedad.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación y no puede tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad debe contar como mínimo con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, con contrato de duración mínima de un año formalizado dentro de los dos años siguientes a la constitución o ampliación, salvo en sociedades laborales o cooperativas.
* Si el préstamo o la garantía se realiza en el ejercicio de una ampliación de capital, la sociedad mercantil debió de haberse constituido en los tres años anteriores a esa ampliación y su plantilla media con residencia habitual en Galicia debió incrementarse al menos en una persona durante los veinticuatro meses siguientes al inicio del periodo impositivo del impuesto sobre sociedades, manteniéndose el incremento otros doce meses, salvo en sociedades laborales o cooperativas.
* El contribuyente puede formar parte del consejo de administración de la sociedad, pero no puede llevar a cabo funciones ejecutivas ni de dirección ni mantener una relación laboral con la entidad durante diez años, salvo en sociedades laborales o cooperativas.
* Las operaciones deben formalizarse en escritura pública, especificando la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación.
* Los préstamos deben referirse a operaciones de financiación con plazo superior a cinco años y no pueden amortizar una cantidad superior al 20 % anual del importe del principal prestado.
* Las garantías se extienden a todo el tiempo de vigencia de la operación garantizada y no pueden ser inferiores a cinco años.
* La deducción es incompatible, para las mismas inversiones, con las deducciones previstas en los números 9 y 11 de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá deducirse el 30 % de las cantidades prestadas durante el ejercicio»
* `cuantia.tope_individual`: «con límite conjunto de 20.000 euros»

Duda: El límite de 20.000 euros es conjunto con la deducción por adquisición de capital social de la letra a), de modo que el tope se comparte entre ambas letras y no se aplica a cada una por separado.
Caso: Un contribuyente que preste 100.000 euros y no invierta en capital: deduce 20.000 euros, no 30.000 euros.
Fuente: [Galicia 5.Diez.1]. -/
def prestamosYGarantiasEntidadesNuevas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 20000) } }

example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : prestamosYGarantiasEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.2] Incremento para pymes innovadoras, iniciativas de base tecnológica y sociedades participadas por universidades.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Es un incremento adicional sobre las deducciones del número anterior, de modo que exige cumplir todos los requisitos de dicho número.
* La inversión debe consistir en la adquisición de acciones o participaciones sociales como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales y cooperativas.
* Debe darse una de estas circunstancias: que la entidad acredite ser pequeña y mediana empresa innovadora de acuerdo con la Orden ECC/1087/2015, de 5 de junio, con inscripción en el Registro de la Pequeña y Mediana Empresa Innovadora.
* O que la entidad acredite ser sociedad promotora de un proyecto empresarial con calificación como iniciativa de empleo de base tecnológica, con inscripción en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica conforme al Decreto 56/2007, de 15 de marzo.
* O que la sociedad esté participada por universidades u organismos de investigación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán incrementarse en un 15 % adicional»
* `cuantia.tope_individual`: «con límite de 35.000 euros»

Duda: El texto no concreta si el 15 % adicional se suma al porcentaje del número anterior o se aplica sobre la deducción ya calculada.
Caso: Inversión de 100.000 euros: 45.000 euros si se suma al 30 %, frente a 34.500 euros si se aplica sobre la deducción; el resultado final difiere aunque en ambos casos actúe el límite de 35.000 euros.
Fuente: [Galicia 5.Diez.2].

Duda: No se aclara si el límite de 35.000 euros sustituye al límite de 20.000 euros del número 1 o se acumula a él.
Caso: Una inversión cuya deducción del 30 % ya alcanza los 20.000 euros: el total sería 35.000 euros si el límite sustituye al anterior y 55.000 euros si se acumulan.
Fuente: [Galicia 5.Diez.2]. -/
def incrementoPymesInnovadoras : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 35000) } }

example : incrementoPymesInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : incrementoPymesInnovadoras.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 35000 := by decide
example : incrementoPymesInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : incrementoPymesInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Once.1] [Galicia 5.Once.2] Inversión en acciones del segmento de empresas en expansión del mercado alternativo bolsista.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones como consecuencia de acuerdos de ampliación de capital suscritos por medio del segmento de empresas en expansión del mercado alternativo bolsista, aprobado por acuerdo del Consejo de Ministros de 30 de diciembre de 2005.
* La participación conseguida por el contribuyente en la sociedad objeto de la inversión no puede ser superior al 10 % de su capital social.
* Las acciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo de tres años, como mínimo.
* La sociedad objeto de la inversión debe tener el domicilio social y fiscal en Galicia y no debe tener como actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* Los requisitos de participación máxima y de domicilio y actividad de la sociedad deben cumplirse durante todo el plazo de mantenimiento, contado desde la fecha de adquisición de la participación.
* Las operaciones deben formalizarse en escritura pública, en la que ha de especificarse la identidad de los inversores y el importe de la inversión respectiva.
* La deducción total calculada se prorratea por partes iguales entre el ejercicio en que se realiza la inversión y los tres ejercicios siguientes (25 % de la deducción total en cada uno).

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «con un límite de 4.000 euros»
* `prorrateo_ejercicios`: «se prorrateará por partes iguales en el ejercicio en que se realice la inversión y en los tres ejercicios siguientes»

Duda: El texto no regula cómo se regulariza la deducción ya aplicada si se incumplen los requisitos de mantenimiento en un ejercicio posterior, más allá de la pérdida del beneficio.
Caso: Se venden las acciones en el segundo año: el texto no dice si se devuelven solo las cuotas de ese año o también las de los ejercicios ya prorrateados.
Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2]. -/
def inversionAccionesEmpresasEnExpansionMab (c : Criterios := {}) : Ficha :=
  match c.topeDeMilAplicadoAlTotalAntesDeProrratearOACadaEjercicio with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 4000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 4000) }
      seProrratea := true }

example : (inversionAccionesEmpresasEnExpansionMab { topeDeMilAplicadoAlTotalAntesDeProrratearOACadaEjercicio := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 8000 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4000 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4000 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionAccionesEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Doce.1] Donaciones para investigación, desarrollo e innovación tecnológica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El donativo debe ser monetario, no en especie.
* El donativo debe hacerse a favor de centros de investigación adscritos a universidades gallegas.
* También cabe el donativo a centros de investigación promovidos o participados por la Comunidad Autónoma de Galicia cuyo objeto sea el fomento de la investigación científica y el desarrollo y la innovación tecnológicos.
* También cabe el donativo a entidades sin ánimo de lucro acogidas a la Ley 49/2002, de 23 de diciembre, siempre que tengan la consideración de organismo de investigación y difusión de conocimientos conforme al artículo 2.83 del Reglamento (UE) n.º 651/2014.
* La deducción se aplica sobre la cuota íntegra autonómica del impuesto.
* La aplicación de la deducción queda condicionada a la justificación documental adecuada y suficiente de los presupuestos de hecho y de los requisitos que determinan su aplicabilidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica del impuesto el 25 %»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 10 % de dicha cuota»

Duda: El texto no fija en qué momento debe concurrir la condición del centro o de la entidad beneficiaria (adscripción a universidad gallega, promoción o participación por la Comunidad Autónoma, o consideración de organismo de investigación y difusión de conocimientos), ni si basta con que se cumpla al hacer el donativo.
Caso: Donativo hecho en diciembre a un centro cuya adscripción a una universidad gallega se formaliza en enero del año siguiente: el texto no permite saber si la deducción procede en el ejercicio del donativo.
Fuente: [Galicia 5.Doce.1]. -/
def donacionesInvestigacionDesarrolloInnovacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500 }
    topeCuota := some 1000 }

example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : donacionesInvestigacionDesarrolloInnovacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 100 := by decide

/-- [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4] Instalación de climatización y agua caliente sanitaria con energías renovables.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La instalación debe realizarse en la vivienda habitual del contribuyente.
* Los sistemas de climatización y/o agua caliente sanitaria instalados deben emplear fuentes de energía renovables en el sentido del artículo 2 de la Directiva 2009/28/CE.
* La base son las cantidades efectivamente satisfechas en el ejercicio por la totalidad de la instalación: sistema de generación, sistema de emisión térmica y sistema de captación.
* El pago debe realizarse mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito, a los instaladores habilitados que realicen la instalación.
* No dan derecho a la deducción las cantidades satisfechas mediante entregas de dinero de curso legal.
* La instalación debe estar debidamente registrada por el instalador habilitado en la Oficina Virtual de Industria (OVI), según el Reglamento de instalaciones térmicas aprobado por Real decreto 1027/2007.
* Antes de que expire el plazo para presentar la autoliquidación del período impositivo en que se sufragó la instalación debe aportarse a través de la OVI el presupuesto analizado, la factura o facturas del instalador habilitado y los justificantes de pago por la totalidad del coste.
* Si la inversión la efectúa una comunidad de propietarios, debe aportarse un certificado de su representante legal con las aportaciones económicas de cada comunero; en propiedad horizontal la documentación la aporta el representante legal o persona autorizada y en vivienda unifamiliar el sujeto pasivo.
* Debe constar en la declaración tributaria la referencia al código de la instalación proporcionado por la OVI en el certificado de registro.
* En edificios de viviendas en propiedad horizontal de nueva construcción o en los que se sustituyan los equipos de generación térmica por otros que empleen energías renovables, cada propietario aplica la deducción individualmente en el porcentaje que le corresponda en la comunidad de propietarios.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir en la cuota íntegra autonómica el 5 % de las cantidades satisfechas en el ejercicio»
* `cuantia.tope_individual`: «y con un límite de 280 euros por sujeto pasivo»

Duda: El texto no aclara si el límite de 280 euros por sujeto pasivo se aplica una sola vez por declaración o por cada miembro de la unidad familiar en tributación conjunta.
Caso: Matrimonio que tributa conjuntamente, instala el sistema en su vivienda habitual y satisface 11.200 euros: si el tope es por declaración la deducción es 280 euros; si es por cada cónyuge, 560 euros.
Fuente: [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4].

Duda: El texto no aclara cómo se combina el límite de 280 euros por sujeto pasivo con la aplicación individual de cada propietario de un edificio en propiedad horizontal.
Caso: Tres propietarios de un edificio que sustituyen los equipos térmicos por 30.000 euros y a uno le corresponde el 50 % del coste: no se precisa si su base es 15.000 euros con su propio tope de 280 euros o si el tope se reparte entre los comuneros.
Fuente: [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4]. -/
def instalacionesClimatizacionAguaCalienteRenovables : Ficha :=
  { cuantia := .porcentual { porcentajePB := 500, topeIndividual := some (euros 280) } }

example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 50 := by decide
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 280 := by decide
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : instalacionesClimatizacionAguaCalienteRenovables.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide

/-- [Galicia 5.Catorce] Rehabilitación de bienes inmuebles en centros históricos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble rehabilitado debe estar situado en un centro histórico de los que se delimiten mediante orden.
* Las obras deben disponer de los permisos y autorizaciones administrativas correspondientes.
* Las obras deben tener por objeto principal la reconstrucción del inmueble mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas.
* El coste global de las operaciones de rehabilitación debe exceder del 25 % del precio de adquisición, si la adquisición se efectuó durante los dos años inmediatamente anteriores al comienzo de las obras, o del valor de mercado del inmueble en el momento de ese inicio en otro caso.
* Del precio de adquisición o del valor de mercado del inmueble se descuenta la parte proporcional correspondiente al suelo; si no se conoce el valor del suelo, se calcula prorrateando el coste de adquisición satisfecho o el valor de mercado entre los valores catastrales del suelo y de la construcción de cada año.
* Debe justificarse documentalmente la pertenencia del bien al centro histórico conforme a lo que establezca la orden que lo delimite.
* Las cantidades invertidas son las del ejercicio en que se realiza la inversión.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades invertidas en el ejercicio en la rehabilitación de inmuebles situados en los centros históricos»
* `cuantia.tope_individual`: «con un límite de 9.000 euros»

Duda: El texto no aclara si el límite de 9.000 euros opera sobre el conjunto de la deducción del ejercicio o por cada inmueble rehabilitado.
Caso: Si se rehabilitan dos inmuebles en centros históricos con 60.000 euros invertidos en cada uno, se deducen 9.000 euros (límite único del ejercicio) o 18.000 euros (9.000 por inmueble).
Fuente: [Galicia 5.Catorce]. -/
def rehabilitacionCentrosHistoricos : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }

example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] Inversión en empresas de actividades agrarias.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de capital social por constitución de sociedades o ampliación de capital, o cualquier aportación a reservas, en sociedades de fomento forestal reguladas en la Ley 7/2012 de montes de Galicia y otro tipo de sociedades de gestión conjunta.
* La inversión consiste en la adquisición de capital social o aportación a reservas en entidades agrarias, cooperativas agrarias o de explotación comunitaria de la tierra que tengan por objeto exclusivo actividades agrarias.
* La inversión consiste en la adquisición de capital social o aportación a reservas en entidades que tengan por objeto la movilización o recuperación de las tierras agrarias de Galicia al amparo de los instrumentos de la Ley 11/2021 de recuperación de la tierra agraria de Galicia.
* También son inversión los préstamos realizados a favor de las mismas entidades, así como las garantías que el contribuyente constituya personalmente a favor de esas entidades.
* También son inversión las aportaciones que los socios capitalistas realicen a cuentas en participación constituidas para el desarrollo de actividades agrarias en las que el partícipe gestor sea alguna de esas entidades.
* Las operaciones deben formalizarse en escritura pública, en la que se especifique la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación.
* Las inversiones deben mantenerse en el patrimonio del contribuyente durante un período mínimo de cinco años desde el día siguiente a la fecha de formalización en escritura pública.
* En las operaciones de financiación, el plazo de vencimiento debe ser igual o superior a cinco años, sin que se pueda amortizar más del 20 % anual del importe del principal.
* Durante ese mismo plazo de cinco años deben mantenerse las garantías constituidas.
* El contribuyente puede formar parte del consejo de administración de la sociedad en que materializó la inversión, pero no puede desempeñar funciones ejecutivas ni de dirección durante diez años, ni mantener relación laboral con la entidad objeto de la inversión durante ese mismo plazo, salvo en sociedades laborales o sociedades cooperativas.
* La deducción es incompatible con las deducciones de los números nueve, diez y once de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 20 % de las cantidades»
* `cuantia.tope_individual`: «con un límite conjunto de 20.000 euros»

Duda: El texto no ordena repartir la deducción entre varios contribuyentes que participan en la misma operación.
Caso: Tres socios que aportan conjuntamente en una ampliación de capital: si no se prorratea, cada uno podría calcular el 20 % sobre el total de la operación propia y no sobre su aportación.
Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]. -/
def inversionEmpresasActividadesAgrarias (c : Criterios := {}) : Ficha :=
  match c.titularidadDelLimiteConjunto with
  | true =>
    { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 20000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 2000, topeConjunto := some (euros 20000) } }

example : (inversionEmpresasActividadesAgrarias { titularidadDelLimiteConjunto := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 200000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Dieciséis] Subvenciones y ayudas por daños de incendios forestales (Peifoga 2025).

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe correspondiente a la subvención o ayuda pública.
* La subvención o ayuda debe haber sido obtenida de la Administración general de la Comunidad Autónoma de Galicia.
* La ayuda debe ser una de las incluidas en el Decreto 76/2025, de 29 de agosto, de medidas urgentes de ayuda para la reparación de los daños causados por los incendios forestales.
* Los daños deben derivar de los incendios forestales que provocaron la activación del Peifoga en situación 2 acaecidos en Galicia en 2025.
* La deducción se aplica en la cuota íntegra autonómica del impuesto sobre la renta de las personas físicas.
* El importe de la deducción se obtiene aplicando los tipos medios de gravamen al importe de la subvención en la base liquidable.

Duda: El texto dice «los tipos medios de gravamen» en plural sin precisar cuál se aplica cuando la subvención queda en la base liquidable del ahorro.
Caso: Contribuyente que integra la subvención en la base imponible general pero cuya base liquidable del ahorro absorbe parte del importe: el texto no aclara si se aplica el tipo medio general o el del ahorro, y el resultado cambia.
Fuente: [Galicia 5.Dieciséis].

Duda: El texto no fija en qué periodo impositivo se practica la deducción: solo identifica los incendios y el decreto de ayudas de 2025, no el ejercicio en que se aplica.
Caso: Ayuda de 2025 percibida e integrada en la base imponible general de la declaración presentada en 2026: el texto no resuelve si la deducción corresponde a 2025 o al ejercicio en que se integra la subvención.
Fuente: [Galicia 5.Dieciséis]. -/
def subvencionesIncendiosForestalesPeifoga2025 : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesIncendiosForestalesPeifoga2025.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] Obras de mejora de eficiencia energética: 15 % de la inversión.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se practica en el ejercicio en que se finalice la obra de mejora de eficiencia energética del inmueble de uso residencial vivienda.
* Las obras deben disponer de los permisos, autorizaciones o títulos habilitantes correspondientes.
* Las obras deben mejorar el comportamiento energético reduciendo la demanda energética, mejorando el rendimiento de las instalaciones térmicas o incorporando equipos que utilicen fuentes de energía renovable, con el objeto principal de subir una letra en la escala de calificación energética de emisiones de CO2 y en la escala de consumo de energía primaria no renovable.
* La base son las cantidades efectivamente satisfechas en las obras mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas en entidades de crédito; en ningún caso dan derecho las cantidades satisfechas mediante entregas de dinero de curso legal.
* Antes de que expire el plazo para presentar la autoliquidación del período en que se finalice la obra debe presentarse, a través de la plataforma electrónica del Registro de Eficiencia Energética de Edificios de la Comunidad Autónoma de Galicia, el certificado de eficiencia energética del edificio inscrito en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.
* Debe presentarse también un informe firmado por un técnico competente que justifique el salto de letra conseguido, la totalidad de las facturas de las obras y los justificantes de pago de esas facturas.
* En vivienda unifamiliar la documentación la aporta el sujeto pasivo; en edificios en régimen de propiedad horizontal la aporta el representante legal de la comunidad de propietarios, adjuntando certificado de las aportaciones económicas de cada comunero.
* Debe constar en la declaración tributaria del sujeto pasivo el número de inscripción del certificado de eficiencia energética tras la reforma, proporcionado por el Registro en la etiqueta de eficiencia energética del inmueble.
* La deducción es incompatible con la prevista por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables en la vivienda habitual y destinada exclusivamente al autoconsumo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 15 % de las cantidades totales invertidas»
* `cuantia.base_maxima`: «La base de la deducción tendrá como límite 9.000 € por sujeto pasivo.»

Duda: El texto limita la base a 9.000 € «por sujeto pasivo» pero no aclara cómo se aplica esa expresión en tributación conjunta.
Caso: Matrimonio en gananciales que tributa conjuntamente y paga la obra con cargo al patrimonio común: ¿la base máxima es 9.000 € en total o 9.000 € por cada cónyuge?
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4]. -/
def obrasMejoraEficienciaEnergetica : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }

example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2] Ayudas y subvenciones a deportistas de alto nivel.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente integra en la base imponible general el importe de la subvención o ayuda pública.
* La subvención o ayuda procede de la Administración general de la Comunidad Autónoma de Galicia o de las restantes entidades del sector público autonómico.
* La subvención o ayuda se concede para el desarrollo de la actividad deportiva.
* La actividad deportiva no genera rendimientos de actividades económicas.
* El contribuyente tiene reconocida la condición de deportista de alto nivel mediante resolución del órgano superior de la Administración general de la Comunidad Autónoma con competencias en materia de deporte.

Duda: El texto dice «los tipos medios de gravamen» en plural sin precisar si son el estatal, el autonómico o la suma de ambos.
Caso: Con una subvención de 10.000 euros y una base liquidable de 40.000, aplicar el tipo medio estatal, el autonómico o su suma da importes de deducción distintos.
Fuente: [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2].

Duda: No queda claro si el importe al que se aplican los tipos medios es el de la subvención bruta o el que finalmente queda en la base liquidable tras las reducciones.
Caso: Subvención de 10.000 euros integrada en la base imponible general, con reducciones que dejan la base liquidable general en 8.000 euros: aplicar el tipo medio sobre 10.000 o sobre 8.000 cambia la deducción.
Fuente: [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2]. -/
def subvencionesDeportistasAltoNivel : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinte.1] Adquisición o rehabilitación de vivienda habitual en aldea modelo.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda debe estar situada en terrenos integrados en proyectos de aldeas modelo conforme a la Ley 11/2021, de 14 de mayo, de recuperación de la tierra agraria de Galicia.
* La vivienda debe estar destinada a residencia habitual del contribuyente que la adquiere o rehabilita.
* La base está constituida por las cantidades satisfechas para la adquisición o rehabilitación, incluidos los gastos a cargo del adquirente y, si hay financiación ajena, la amortización, los intereses, el coste de los instrumentos de cobertura del riesgo de tipo de interés variable de los préstamos hipotecarios del artículo décimo noveno de la Ley 36/2003 y los demás gastos derivados.
* Si se aplican instrumentos de cobertura del riesgo de tipo de interés variable, los intereses satisfechos se aminoran en las cantidades obtenidas por su aplicación.
* En el caso de rehabilitación, las obras deben disponer de los permisos y autorizaciones administrativas correspondientes y tener por objeto principal la reconstrucción de la vivienda mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas.
* La deducción resulta incompatible, para las mismas inversiones, con las deducciones de los números trece y dieciocho.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas en el ejercicio»
* `cuantia.base_maxima`: «no podrá exceder de 9.000 euros anuales para el caso de construcciones destinadas a constituir la vivienda habitual»

Duda: El texto no aclara si la base máxima de 9.000 euros anuales se aplica por vivienda o por contribuyente cuando la vivienda se adquiere o rehabilita por varios contribuyentes.
Caso: Dos cónyuges que adquieren conjuntamente una vivienda habitual en una aldea modelo y satisfacen 12.000 euros: la base sería 9.000 euros en total o 9.000 euros para cada uno.
Fuente: [Galicia 5.Veinte.1].

Duda: El texto no dice si la base máxima se prorratea por días o meses cuando la adquisición o rehabilitación no abarca todo el año.
Caso: Adquisición de la vivienda habitual en aldea modelo en octubre, con 8.000 euros satisfechos: no se aclara si la base máxima anual se reduce o se aplica íntegra.
Fuente: [Galicia 5.Veinte.1]. -/
def adquisicionRehabilitacionViviendaHabitualAldeaModelo : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }

example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adquisicionRehabilitacionViviendaHabitualAldeaModelo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinte.1] Adquisición o rehabilitación de vivienda no habitual en aldea modelo.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda debe estar situada en terrenos integrados en proyectos de aldeas modelo conforme a la Ley 11/2021, de 14 de mayo, de recuperación de la tierra agraria de Galicia.
* La vivienda debe estar destinada a residencia del contribuyente que la adquiere o rehabilita con carácter esporádico, es decir, sin constituir su vivienda habitual.
* La base está constituida por las cantidades satisfechas para la adquisición o rehabilitación, incluidos los gastos a cargo del adquirente y, si hay financiación ajena, la amortización, los intereses, el coste de los instrumentos de cobertura del riesgo de tipo de interés variable de los préstamos hipotecarios del artículo décimo noveno de la Ley 36/2003 y los demás gastos derivados.
* Si se aplican instrumentos de cobertura del riesgo de tipo de interés variable, los intereses satisfechos se aminoran en las cantidades obtenidas por su aplicación.
* En el caso de rehabilitación, las obras deben disponer de los permisos y autorizaciones administrativas correspondientes y tener por objeto principal la reconstrucción de la vivienda mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas.
* La deducción resulta incompatible, para las mismas inversiones, con las deducciones de los números trece y dieciocho.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas en el ejercicio»
* `cuantia.base_maxima`: «En otro caso, la base de la deducción no podrá exceder de 4.500 euros anuales.»

Duda: El texto no precisa el criterio para determinar cuándo la residencia es esporádica y no habitual, ni exige un número mínimo de días de uso.
Caso: Contribuyente que usa la vivienda dos meses al año: no se aclara si su base máxima es la de 4.500 euros o la de 9.000 euros.
Fuente: [Galicia 5.Veinte.1]. -/
def adquisicionRehabilitacionViviendaNoHabitualAldeaModelo (c : Criterios := {}) : Ficha :=
  match c.baseMaximaPorContribuyente with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 4500) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 4500) } }

example : (adquisicionRehabilitacionViviendaNoHabitualAldeaModelo { baseMaximaPorContribuyente := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4500 := by decide
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 675 := by decide
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 675 := by decide
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adquisicionRehabilitacionViviendaNoHabitualAldeaModelo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veintiuno] Inversión en acciones o participaciones de entidades con proyectos de especial interés público, social o económico.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones o participaciones sociales a consecuencia de acuerdos de constitución de sociedades o de ampliación de capital.
* La entidad debe tener por objeto social exclusivo la realización de proyectos declarados de especial interés público, social o económico a los que se refieren los artículos 17 y 20 de la Ley 2/2024, de 7 de noviembre.
* La base máxima de 10.000 euros se aplica a cada entidad, con independencia de que la inversión se realice en uno o en varios periodos impositivos.
* La deducción es incompatible con cualquier otra prevista en este artículo que resulte de aplicación por la misma inversión en capital.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 20 % de las cantidades invertidas durante el ejercicio»
* `cuantia.base_maxima`: «base máxima de 10.000 euros para cada entidad»

Duda: El texto fija una base máxima de 10.000 euros «para cada entidad» y dice que se aplica «con independencia de que la inversión se realice en uno o en varios periodos impositivos», pero no aclara si el límite opera por entidad y por ejercicio o de forma acumulada entre ejercicios.
Caso: Un contribuyente invierte 6.000 euros en la entidad A en 2024 y 6.000 euros en la misma entidad A en 2025: si el límite es por ejercicio deduce 20 % sobre 6.000 cada año; si es acumulado, en 2025 solo podría deducir sobre 4.000.
Fuente: [Galicia 5.Veintiuno].

Duda: El texto no aclara si el límite de 10.000 euros se suma por cada entidad distinta o constituye un máximo conjunto para todas ellas.
Caso: Un contribuyente invierte 8.000 euros en la entidad A y 8.000 euros en la entidad B en el mismo ejercicio: si el límite es por entidad la base es 16.000; si es conjunto, 10.000.
Fuente: [Galicia 5.Veintiuno]. -/
def inversionEntidadesProyectosInteresPublico : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000, baseMaxima := some (euros 10000) } }

example : inversionEntidadesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : inversionEntidadesProyectosInteresPublico.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2000 := by decide
example : inversionEntidadesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.5] [Galicia 5.Veintidós.6] Adecuación de inmueble vacío para arrendamiento como vivienda.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las cantidades satisfechas deben corresponder a obras de reparación y conservación y a cualquier otro gasto necesario para que el inmueble quede en condiciones de ser arrendado como vivienda, incluidas la obtención del certificado de eficiencia energética y la formalización del contrato de arrendamiento.
* La base está constituida por cantidades justificadas con factura que cumpla el Reglamento por el que se regulan las obligaciones de facturación aprobado por el Real decreto 1619/2012, y la factura debe conservarse durante el plazo de prescripción.
* La deducción solo se aplica a inmuebles en que se constituya el arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de arrendamientos urbanos.
* El bien inmueble debe haber estado vacío durante al menos un año anterior al inicio de las obras, entendiéndose vacío el que no esté habitado, arrendado, en uso ni afecto a actividades económicas.
* Las obras deben concluir en el plazo máximo de dos años, acreditándose la fecha de finalización con la fecha de la factura expedida por las obras.
* El bien inmueble debe estar arrendado en un plazo máximo de seis meses desde la fecha de finalización de las obras.
* El valor del bien inmueble no puede superar los 250.000 euros, tomando el valor de referencia catastral en la fecha de devengo del periodo impositivo en que finalicen las obras o, si no existe o no puede certificarse, el valor de mercado.
* La persona arrendataria no puede ser el cónyuge ni un pariente por consanguinidad o afinidad hasta el tercer grado inclusive del contribuyente.
* El contribuyente debe declarar el número de identificación fiscal de cada prestador de los servicios y el importe total satisfecho a cada uno de ellos.
* El contribuyente debe ser propietario de un máximo de tres viviendas que puedan destinarse al arrendamiento, con independencia de donde estén radicadas, excluidos garajes y trasteros y sin tener en cuenta su vivienda habitual.
* Las cantidades satisfechas no deducidas por exceder la base máxima se deducen con el mismo límite en los dos ejercicios siguientes cuando la deducción es de una sola vivienda, y en los cuatro ejercicios siguientes cuando conviven en el tiempo las deducciones de dos o tres viviendas (base máxima total anual de 6.000 euros).
* No se pierde el derecho a la deducción si la duración del arrendamiento es inferior a tres años, siempre que la vivienda pase a situación de expectativa de alquiler y vuelva a ser arrendada dentro de los seis meses siguientes a la finalización del contrato anterior y que la suma de los periodos de ambos contratos sea igual o superior a tres años.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota autonómica el 15 % de las cantidades satisfechas»
* `cuantia.base_maxima`: «La base máxima anual de esta deducción será de 3.000 euros por vivienda»
* `cuantia.unidad`: «se elevará hasta 6.000 euros la base máxima total anual»

Duda: El texto fija en 6.000 euros la base máxima total anual cuando conviven en el tiempo las deducciones de dos o tres viviendas, pero no dice cómo se reparte ese tope conjunto entre las viviendas implicadas; no es la suma de los 3.000 euros por vivienda.
Caso: Tres viviendas con 3.000 euros de gasto cada una: la base aplicable es 6.000 euros y la deducción 900 euros, no 9.000 euros de base ni 1.350 euros de deducción.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.5] [Galicia 5.Veintidós.6].

Duda: El texto fija una base máxima de 9.000 euros por vivienda en el apartado 2 y una base máxima anual de 3.000 euros por vivienda en el apartado 3 sin aclarar si los 9.000 euros son el límite conjunto de todos los ejercicios o un límite adicional al anual.
Caso: Una vivienda con 12.000 euros de gasto: ¿la base total queda en 9.000 euros aplicando 3.000 al año, o el arrastre de los apartados 3 y 7 permite superar ese importe?
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.5] [Galicia 5.Veintidós.6]. -/
def adecuacionInmuebleVacioParaArrendamiento : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 3000) } }

example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 450 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioParaArrendamiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] Deducción por el arrendamiento de viviendas vacías.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser propietario o usufructuario de la vivienda vacía que se pone en arrendamiento.
* La deducción se aplica en el primer período impositivo en que la vivienda se pone en arrendamiento.
* El inmueble debe destinarse al arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos.
* El bien inmueble debe haber estado vacío durante al menos un año anterior a la formalización del contrato de arrendamiento.
* Se entiende que el inmueble está vacío cuando no está habitado, arrendado, en uso, ni afecto a actividades económicas.
* El precio mensual del alquiler de la vivienda, incluidos sus anexos, no puede superar los 700 euros.
* El arrendatario no puede ser el cónyuge ni un pariente por consanguinidad o afinidad hasta el tercer grado inclusive del contribuyente.
* El contribuyente debe ser propietario o usufructuario de un máximo de tres viviendas que puedan destinarse al arrendamiento, con independencia de donde estén radicadas, excluidos garajes y trasteros y sin tener en cuenta su vivienda habitual.
* La deducción se prorratea en función del porcentaje de participación en la propiedad del inmueble.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrán deducir 500 euros por vivienda de la cuota íntegra autonómica del primer período impositivo en que pongan en arrendamiento la vivienda»

Duda: El texto no aclara si un nuevo contrato celebrado tras la finalización del anterior dentro de seis meses (apartado 4) vuelve a generar el derecho a los 500 euros como primer período impositivo de un nuevo arrendamiento.
Caso: Arrendamiento de dos años que termina y se vuelve a formalizar a los cuatro meses: no se sabe si procede otra deducción de 500 euros.
Fuente: [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3]. -/
def arrendamientoViviendasVacias (c : Criterios := {}) : Ficha :=
  match c.prorrateoSegunParticipacionEnLaPropiedad with
  | true =>
    { cuantia := .fija (euros 500) none }
  | false =>
    { cuantia := .fija (euros 500) none
      seProrratea := true }

example : (arrendamientoViviendasVacias { prorrateoSegunParticipacionEnLaPropiedad := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide

/-- [Galicia 5.Veinticuatro] Deducción por ayudas y subvenciones a personas con diagnóstico de ELA o sus fenotipos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe tener diagnóstico de esclerosis lateral amiotrófica o de alguno de sus fenotipos.
* La ayuda o subvención debe ser pública y estar destinada a personas con diagnóstico de esclerosis lateral amiotrófica o con sus fenotipos.
* El importe de la subvención o ayuda debe integrarse en la base imponible general del contribuyente.
* La deducción se aplica sobre el importe de la subvención o ayuda pública en la base liquidable.

Duda: No concreta cuáles son «los tipos medios de gravamen» que deben aplicarse: el tipo medio estatal, el autonómico o el agregado de la escala general.
Caso: Una ayuda de 6.000 euros deducible al 18 % de tipo medio autonómico da 1.080 euros, y al 30 % de tipo medio agregado da 1.800 euros.
Fuente: [Galicia 5.Veinticuatro].

Duda: No aclara si el tipo medio se aplica sobre el importe íntegro de la subvención o sobre la parte de ese importe efectivamente integrada en la base liquidable.
Caso: Una subvención de 10.000 euros integrada en la base imponible general con una reducción del 30 % da 2.100 euros al 30 % sobre 7.000, o 3.000 euros al 30 % sobre 10.000.
Fuente: [Galicia 5.Veinticuatro]. -/
def ayudasSubvencionesElaFenotipos : Ficha :=
  { cuantia := .tipoMedio none }

example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : ayudasSubvencionesElaFenotipos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6] Adquisición de libros de texto y material escolar.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los libros de texto y el material escolar deben destinarse a educación primaria, educación secundaria obligatoria o educación especial.
* Los descendientes deben estar matriculados en centros docentes sostenidos con fondos públicos.
* Solo se tienen en cuenta los descendientes que den derecho al mínimo por descendientes, salvo que el pago de las facturas lo realice la persona progenitora que no tenga derecho a aplicar ese mínimo.
* El gasto debe acreditarse con factura detallada de los bienes adquiridos y justificante del pago efectuado por tarjeta de crédito o débito, transferencia, cheque nominativo, ingreso en cuenta o plataforma de pagos electrónicos instantáneos autorizada en España.
* No dan derecho a la deducción las cantidades satisfechas en efectivo.
* La deducción es incompatible con cualquier beca o ayuda pública percibida en el periodo impositivo que cubra los mismos libros de texto y material escolar y se refiera al mismo curso escolar.
* Quienes participen en el fondo solidario de libros de texto o perciban ayudas de la consejería competente en educación no pueden deducir los gastos del mismo curso escolar.
* El número de miembros computables a efectos de la renta per cápita cuenta por dos los miembros con discapacidad igual o superior al 33 % o con pensión de incapacidad permanente total, absoluta o gran invalidez, o su equivalente de clases pasivas; el dato de discapacidad es el del miembro de la unidad familiar, no necesariamente el contribuyente.
* En caso de que más de un contribuyente tenga derecho, se aplican las reglas de prorrateo, convivencia y demás límites de la normativa estatal del impuesto.
* Las categorías o elementos de material escolar incluibles y sus límites se concretarán por orden de la consejería competente en materia de hacienda.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas en el periodo impositivo»
* `cuantia.tope_por_unidad`: «La deducción tendrá como límite 105 euros por descendiente matriculado.»
* `limite_renta.individual`: «la renta per cápita de la unidad familiar sea igual o inferior a 30.000 euros»

Duda: El texto no fija la cifra de renta de la unidad familiar ni el número de miembros computables: los fija el contribuyente y el cómputo doble por discapacidad o pensión de incapacidad permanente no es expresable en la ficha.
Caso: Familia de cuatro miembros con un hijo con discapacidad del 33 %: dividir entre 4 o entre 5 cambia el resultado de 32.000 euros de renta (8.000 frente a 6.400 de renta per cápita) y, con el primero, se pierde la deducción.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El apartado 3 remite al prorrateo de la normativa estatal sin decir si el reparto es por partes iguales ni en qué proporción.
Caso: Dos progenitores separados que conviven con el descendiente en periodos distintos: el texto no permite saber qué parte de los 105 euros corresponde a cada uno.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El alcance del material escolar deducible y sus límites quedan remitidos a una orden de la consejería competente en materia de hacienda.
Caso: Si la orden fija un límite propio para ropa y calzado deportivo, la base de la deducción cambia respecto de lo que resulta del apartado 1.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6]. -/
def librosDeTextoYMaterialEscolar : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 105) }
    limite := { individual := some (euros 30000) }
    seProrratea := true }

example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 210 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 315 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := eurosConCentimos 30000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 52 50 := by decide

/-- [Galicia 5.Veintiséis] Deducción por las ayudas recibidas por las personas afectadas por la talidomida.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe correspondiente a la ayuda pública destinada a las personas afectadas por la talidomida en España durante el periodo 1950-1985.
* La ayuda pública debe ser la destinada a las personas afectadas por la talidomida en España durante el periodo 1950-1985.
* La deducción se aplica sobre el importe de la ayuda pública en la base liquidable, aplicando los tipos medios de gravamen.

Duda: El texto no identifica qué «tipos medios de gravamen» deben aplicarse (los de la escala autonómica o los de la escala general) ni el ejercicio cuyo tipo medio se toma.
Caso: Un contribuyente con la misma ayuda en un ejercicio en que el tipo medio autonómico y el tipo medio general difieren obtendría una deducción distinta según la escala que se utilice.
Fuente: [Galicia 5.Veintiséis].

Duda: El texto no fija si la deducción tiene algún límite ni si la ayuda debe estar efectivamente integrada en la base imponible general en su totalidad.
Caso: Un contribuyente que integre solo una parte de la ayuda en la base imponible general no sabría si el tipo medio se aplica al importe total de la ayuda o solo al importe integrado.
Fuente: [Galicia 5.Veintiséis]. -/
def ayudasTalidomida : Ficha :=
  { cuantia := .tipoMedio none }

example : ayudasTalidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : ayudasTalidomida.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : ayudasTalidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : ayudasTalidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

end LeyEspanola.Territorial.Fichas.Galicia
