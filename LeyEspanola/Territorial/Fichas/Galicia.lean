import LeyEspanola.Territorial.FichaDeduccion

/-!
# Deducciones autonómicas del IRPF de Galicia, generadas por el pipeline de fichas

Texto: Decreto Legislativo 1/2011, de 28 de julio, texto refundido de las disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el Estado (`BOE-A-2011-18161`), en la redacción de `fuentes/es/BOE-A-2011-18161.md`
(corte de vigencia `2025-12-31`, SHA-256 `6271fa5f0821fba7…`; contraste AEAT: `fuentes/contraste/aeat-irpf-2025-galicia.md` (SHA-256 `b4f6aba573b8bcbb…`, descargado 2026-12-10);
esquema `v1.1.0`). Citas: `[Galicia 4bis.1]` = art. 4 bis, apartado 1.

Este módulo lo escribe `pipeline/generar.py` a partir de las fichas versionadas de
`pipeline/fichas/galicia/`, que han pasado las comprobaciones deterministas de `pipeline/validar.py`
(cada cifra tiene evidencia literal contigua en su unidad del BOE y cada apartado está en una ficha o
en «No formalizado»). No se edita a mano: se corrige la ficha y se regenera con `pipeline/regenerar.py`
sin volver a llamar a ningún modelo.

Formalizado: 42 deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con 362 casos comprobados por el kernel
(30 de ellos ejemplos numéricos oficiales del Manual práctico de la AEAT).

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/galicia-manual.md`):
* ninguna.

No formalizado:
- [Galicia 5.Tres.4] no formalizado: es una cláusula de incompatibilidad entre las deducciones del apartado, sin cuantía ni límite propios; se refleja en grupo_exclusion, en incompatible_con y en los requisitos de cada ficha.
- [Galicia 5.Nueve.3] no formalizado: El texto facilitado de la unidad termina en el apartado 2; el apartado 3 no aparece, por lo que no hay regla comprobable que formalizar.
- [Galicia 5.Nueve.4] no formalizado: El texto facilitado de la unidad termina en el apartado 2; el apartado 4 no aparece, por lo que no hay regla comprobable que formalizar.
- [Galicia 5.Once.3] no formalizado: Solo establece la pérdida del beneficio fiscal por incumplimiento de los requisitos, sin contener una regla de cuantía, base o límite comprobable.
- [Galicia 5.Doce.2] no formalizado: Solo impone la justificación documental de los presupuestos de hecho y requisitos y una obligación de información de las entidades beneficiarias a la Agencia Tributaria de Galicia; no contiene ninguna regla de cuantía ni de límite comprobable.
- [Galicia 5.Diecisiete] no formalizado: El apartado está suprimido: el texto oficial solo dice «Diecisiete. (Suprimido)», sin hecho imponible, cuantía, límite de renta ni condiciones, por lo que no hay regla comprobable que formalizar.
- [Galicia 5.Veinte.2] no formalizado: Solo define qué obras tienen la consideración de rehabilitación (permisos y autorizaciones administrativas y coste global superior al 25 % del precio de adquisición o del valor de mercado, descontando el suelo) y declara la incompatibilidad con los números trece y dieciocho; no fija cuantía ni límite de renta, por lo que sus exigencias se recogen como requisitos de las dos fichas, sin regla de cálculo propia.
-/

namespace LeyEspanola.Territorial.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. Las propone el contraste con el Manual de la AEAT o el árbitro del pipeline a partir de las dudas de cada ficha, y se aceptan solo si la lectura alternativa usa cifras del texto y cambia el importe. -/
structure Criterios where
  /-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `nacimientoOAdopcionHijosRentaBaja`: El texto no dice si el orden del hijo (segundo, tercero o siguientes) se cuenta solo entre los hijos del contribuyente o entre todos los hijos que conviven con él, ni cómo se ordenan varios nacidos en el mismo período. `true` = 360 euros: el orden se cuenta solo entre los hijos del propio contribuyente, de modo que el nacido ahora es su primer hijo y segundo y tercero se remiten a fichas específicas. (adoptada por defecto); `false` = 1.200 euros: el orden se cuenta entre todos los hijos que conviven con el contribuyente en la fecha de devengo, incluidos los que no son suyos, de modo que el nacido ahora es el segundo hijo.
  Caso: Nace el primer hijo de la contribuyente y en el hogar ya convive un hijo de su pareja: si el orden cuenta solo los hijos de la contribuyente, deduce 360 euros; si cuenta los hijos que conviven con ella, la misma situación da 1.200 euros.
  Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
  computoDelOrdenDelHijo : Bool := true
  /-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia`: El apartado 2.a) exige que la base imponible menos mínimos «esté comprendida entre 22.000,01 y 31.000 euros», pero no dice qué ocurre por encima de 31.000 euros. `true` = Por encima de 31.000 euros la deducción es de 0 euros, fila que la segunda tabla recoge expresamente. (la de la AEAT) (adoptada por defecto); `false` = No hay tope superior: quien supera 31.000 euros sigue deduciendo 300 euros, porque ese apartado no fija límite máximo.
  Caso: Hijo nacido en 2023 y base imponible menos mínimos de 32.000 euros en 2025: 0 euros con la guía, 300 euros si se prescinde del tope.
  Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]; AEAT, Manual práctico de Renta 2025, «Más de 31.000 euros | 0 euros» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10). -/
  topeRentaEjerciciosSiguientes : Bool := true
  /-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia`: El apartado 4 no precisa si la duplicación por discapacidad del hijo nacido o adoptado alcanza a las cuantías del apartado 2. `true` = Sí alcanza: la guía duplica «las cuantías fijadas para esta deducción en los puntos anteriores», en plural, y lo dice después de exponer las dos tablas. (la de la AEAT) (adoptada por defecto); `false` = Solo alcanza al período del nacimiento o adopción, por simetría con el incremento del 20 % del apartado 1, que se agota en ese período.
  Caso: Hijo nacido en 2024 con grado de discapacidad del 33 % y base imponible menos mínimos de 25.000 euros en 2025: 600 euros con la guía, 300 euros si la duplicación no pasa al apartado 2.
  Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]; AEAT, Manual práctico de Renta 2025, «Las cuantías fijadas para esta deducción en los puntos anteriores se duplicarán en caso de que el nacido o adoptado tenga reconocido un grado de discapacidad ig» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10). -/
  duplicacionDiscapacidadEnEjerciciosSiguientes : Bool := true
  /-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] `familiaNumerosaRestoCasos`: El «incremento adicional» de 250 euros por hijo del resto de casos, ¿se suma a una cuantía inicial de 250 o de 400 euros o es la única cuantía del supuesto, calculada por cada hijo? `true` = Es la única cuantía del supuesto: 250 euros por cada hijo, o 500 con discapacidad, sin cuantía base previa. (la de la AEAT) (adoptada por defecto); `false` = Hay una cuantía base de 250 euros a la que se añade el incremento de 250 por cada hijo.
  Caso: Familia numerosa con tres hijos y sin discapacidad: la guía da 750 euros (250 por 3); la otra lectura da 1.000 euros (250 de base más 250 por 3).
  Fuente: [Galicia 5.Tres.2] [Galicia 5.Tres.3]; AEAT, Manual práctico de Renta 2025, «Incremento adicional de 500 euros por cada hijo/a en el resto de los casos.» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html, consultado el 2026-12-10). -/
  incrementoPorHijoSinCuantiaBase : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoHijosMenores`: No se aclara si el límite de 600 euros por «dos o más hijos» cuenta solo los hijos de tres o menos años o todos los hijos del contribuyente. `true` = El 600 solo procede cuando hay dos o más hijos de tres o menos años, de modo que con un solo hijo en esa edad el tope es de 400 euros. (adoptada por defecto); `false` = El 600 procede siempre que el contribuyente tenga dos o más hijos, sea cual sea la edad de estos, aunque solo uno esté en el tramo de 0-3 años.
  Caso: Con un hijo de 2 años y otro de 7 años y 2.000 euros de gasto, el 30 % son 600 euros: con la lectura de la ficha la deducción queda en 400 euros y con la alternativa en 600 euros.
  Fuente: [Galicia 5.Cinco]. -/
  computoDeTodosLosHijosParaElLimiteDe600 : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoHijosMenoresDosOMasHijos`: La ley eleva el límite a 600 euros «si tienen dos o más hijos» sin precisar si esos hijos han de tener tres o menos años, así que queda abierto si basta con dos hijos de cualquier edad o solo computan los de tres o menos. `true` = Solo computan los hijos de tres o menos años a la fecha de devengo, porque esa edad se exige tanto para generar el derecho como para el cómputo del límite incrementado. (la de la AEAT) (adoptada por defecto); `false` = El límite de 600 euros se alcanza con dos o más hijos de cualquier edad, ya que el requisito de edad del apartado a) solo se refiere al hijo cuyo cuidado genera el gasto.
  Caso: Matrimonio con dos hijos de 2 y 5 años que paga 1.500 euros de guardería por el pequeño: con la guía el tope es de 400 euros, porque solo el hijo de 2 años computa (30 % de 1.500 = 450, limitado a 400 euros); contando los dos hijos el tope sería de 600 euros y la deducción 450 euros.
  Fuente: [Galicia 5.Cinco]; AEAT, Manual práctico de Renta 2025, «Que los hijos tengan tres o menos años de edad (tanto para generar el derecho a la deducción como para hacer cómputo para la deducción incrementada), a la fecha» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html, consultado el 2026-12-10). -/
  computoHijosParaLimiteIncrementado : Bool := true
  /-- [Galicia 5.Seis] `discapacidadMayores65AyudaTercerasPersonas`: El texto no dice si la deducción se prorratea cuando la edad de sesenta y cinco años o el grado del 65 % se alcanzan durante el periodo impositivo. `true` = La ficha no prorratea: cumplido el requisito en algún momento del año, se deduce el 10 % de las cantidades satisfechas con el tope de 600 euros. (adoptada por defecto); `false` = La deducción se prorratea por el tiempo del año en que concurren la edad y el grado exigidos, reduciendo proporcionalmente el 10 % y el tope de 600 euros.
  Caso: Quien cumple 65 años en diciembre y pagó 6.000 euros de ayuda: la ficha deduce 600 euros (10 %, con el tope), y con prorrateo solo del mes de diciembre deduciría 50 euros (600 × 1/12).
  Fuente: [Galicia 5.Seis]. -/
  prorrateoPorCumplimientoParcial : Bool := true
  /-- [Galicia 5.Siete] `alquilerViviendaHabitual`: En régimen de gananciales con el contrato a nombre de un solo cónyuge, ¿tiene derecho el otro cónyuge a la mitad de la deducción o todo el importe va al arrendatario firmante? `true` = Los dos cónyuges tienen derecho por partes iguales, aunque el contrato esté solo a nombre de uno de ellos. (la de la AEAT) (adoptada por defecto); `false` = Solo es titular del derecho quien figura como arrendatario, de modo que el límite íntegro de 300 euros se aplica en su declaración.
  Caso: Matrimonio en gananciales, contrato a nombre del marido, 3.000 euros de alquiler: con la guía 150 euros en cada declaración; con la otra lectura 300 euros en la del marido y 0 en la de la mujer.
  Fuente: [Galicia 5.Siete]; AEAT, Manual práctico de Renta 2025, «Tratándose de matrimonios en régimen de gananciales, la deducción corresponderá a los cónyuges por partes iguales, aunque el contrato esté solo a nombre de uno » (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html, consultado el 2026-12-10). -/
  prorrateoEnGananciales : Bool := true
  /-- [Galicia 5.Siete] `alquilerViviendaHabitualDosOMasHijosMenores`: ¿La modalidad del 20 % con límite de 600 euros exige también que la edad del contribuyente sea igual o inferior a 35 años, o el tener dos o más hijos menores sustituye a ese requisito? `true` = Sí: la guía incluye la edad entre los requisitos generales de la deducción, sin excepción para la modalidad de dos o más hijos. (la de la AEAT) (adoptada por defecto); `false` = No: el supuesto «si tiene dos o más hijos menores de edad» configura una modalidad autónoma en la que no se exige límite de edad.
  Caso: Contribuyente de 40 años con dos hijos menores que paga 4.000 euros de alquiler: con la guía deduce 0 euros; con la otra lectura deduce 600 euros (20 % de 4.000, tope 600).
  Fuente: [Galicia 5.Siete]; AEAT, Manual práctico de Renta 2025, «Que la edad del contribuyente sea igual o inferior a 35 años en la fecha de devengo del impuesto (normalmente, el 31 de diciembre).» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html, consultado el 2026-12-10). -/
  edadExigibleEnModalidadAgravada : Bool := true
  /-- [Galicia 5.Once.1] [Galicia 5.Once.2] [Galicia 5.Once.4] `inversionEmpresasEnExpansionMab`: La ley fija un límite de 4.000 euros y prorratea la deducción en el ejercicio de la inversión y los tres siguientes, pero no aclara si ese límite recae sobre la deducción total calculada o sobre el importe deducible en cada uno de los cuatro ejercicios. `true` = El límite de 4.000 euros recae sobre la deducción total calculada (el 15 % de lo invertido) y solo después esa deducción total así calculada se prorratea por partes iguales, de modo que el máximo deducible queda en 1.000 euros por ejercicio. (la de la AEAT) (adoptada por defecto); `false` = El límite de 4.000 euros se aplica al importe deducible de cada ejercicio, de modo que la deducción total calculada puede llegar a 16.000 euros repartidos en los cuatro ejercicios.
  Caso: Con una inversión de 40.000 euros la deducción calculada al 15 % es de 6.000 euros: siguiendo la guía el tope de 4.000 euros se aplica al total y se deducen 1.000 euros cada año (4.000 euros en los cuatro ejercicios); con la otra lectura se deducen 1.500 euros cada año (6.000 euros en total), porque 1.500 euros no alcanza el tope anual de 4.000 euros.
  Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2] [Galicia 5.Once.4]; AEAT, Manual práctico de Renta 2025, «El límite máximo de la deducción es de 4.000 euros. La deducción total así calculada se prorrateará por partes iguales en el ejercicio en el que se realice la i» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/inversion-acciones-entidades-que-cotizan-segmento.html, consultado el 2026-12-10). -/
  topeSobreTotalAntesDelProrrateo : Bool := true
  /-- [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4] `instalacionesClimatizacionRenovables`: El texto fija el límite de 280 euros «por sujeto pasivo» sin aclarar si en tributación conjunta ese sujeto pasivo es la unidad familiar o cada contribuyente que cumple los requisitos. `true` = En tributación conjunta el límite de 280 euros se aplica a cada contribuyente que cumpla los requisitos, de modo que el matrimonio titular y pagador acumula dos límites. (adoptada por defecto); `false` = El sujeto pasivo es el declarante y en tributación conjunta hay un único límite de 280 euros para toda la declaración.
  Caso: Matrimonio que declara conjuntamente y paga 12.000 euros de instalación: el 5 % son 600 euros. Con el criterio de la ficha el tope es 280 por cada uno y deducen 560 euros; si el límite se entiende por declaración, deducen 280 euros.
  Fuente: [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4]. -/
  limitePorDeclaracionEnTributacionConjunta : Bool := true
  /-- [Galicia 5.Catorce] `rehabilitacionCentrosHistoricos`: La ley no dice cómo se reparte la deducción entre cónyuges o cotitulares: si basta con que uno de ellos pague las obras para deducir todo lo pagado o si su derecho se limita a su cuota de titularidad. `true` = Se atribuye a quien paga las obras, con independencia del régimen económico matrimonial, pero la base de deducción no puede superar el porcentaje de titularidad del contribuyente sobre el inmueble. (la de la AEAT) (adoptada por defecto); `false` = Cada contribuyente deduce el 15 % de las cantidades que efectivamente paga, sin más tope que los 9.000 euros, aunque su cuota de titularidad sea menor.
  Caso: Inmueble ganancial al 50 %; obras por 60.000 euros pagadas íntegramente por el marido: la guía deduce 4.500 euros (15 % de 30.000) y la otra lectura 9.000 euros (15 % de 60.000, que coincide con el tope).
  Fuente: [Galicia 5.Catorce]; AEAT, Manual práctico de Renta 2025, «Las cantidades satisfechas se atribuirán a quien las pague con independencia del régimen económico matrimonial, sin que en ningún caso se pueda aplicar la deduc» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/rehabilitacion-bienes-inmuebles-situados-centros-historicos.html, consultado el 2026-12-10). -/
  atribucionTitularidadCotitulares : Bool := true
  /-- [Galicia 5.Catorce] `rehabilitacionCentrosHistoricos`: El texto no dice si los 9.000 euros topan las cantidades invertidas o el importe que se deduce de la cuota. `true` = Los 9.000 euros son un tope del importe de la deducción, aplicado al 15 % de lo invertido en el ejercicio. (adoptada por defecto); `false` = Los 9.000 euros topan la base de cantidades invertidas, con lo que la deducción máxima sería el 15 % de 9.000, es decir 1.350 euros.
  Caso: Con 100.000 euros invertidos, la ficha deduce el 15 % (15.000) limitado a 9.000 euros; con la otra lectura la base se topa en 9.000 euros y la deducción queda en 1.350 euros.
  Fuente: [Galicia 5.Catorce]. -/
  limiteRecaeSobreLaDeduccion : Bool := true
  /-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] `inversionEmpresasActividadesAgrarias`: La ley dice «límite conjunto de 20.000 euros» sin aclarar si ese límite se comparte por toda la unidad familiar o si cada contribuyente que invierte dispone de sus propios 20.000 euros. `true` = Hay un único límite de 20.000 euros por unidad familiar, con independencia de cuántos miembros satisfagan las cantidades invertidas. (la de la AEAT) (adoptada por defecto); `false` = El límite conjunto es el de cada contribuyente que realiza la inversión, de modo que dos cónyuges que invierten pueden deducir hasta 20.000 euros cada uno.
  Caso: Matrimonio en declaración conjunta: el marido invierte 150.000 euros y la mujer 100.000 euros en una cooperativa agraria (20 % = 30.000 y 20.000 euros). Según la guía la deducción conjunta se corta en 20.000 euros; según la otra lectura serían 20.000 + 20.000 = 40.000 euros.
  Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]; AEAT, Manual práctico de Renta 2025, «El límite máximo conjunto de la deducción es de 20.000 euros, con independencia del número de miembros de la unidad familiar que satisfagan los importes que dan» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/inversion-empresas-que-desarrollen-actividades-agrarias.html, consultado el 2026-12-10). -/
  alcanceLimiteConjuntoUnidadFamiliar : Bool := true
  /-- [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5] `obrasMejoraEficienciaEnergetica`: ¿La base del 15 % es todo lo efectivamente satisfecho por el contribuyente o solo la parte proporcional a su porcentaje de titularidad en el inmueble? `true` = La base no puede exceder del resultado de aplicar el porcentaje de titularidad en el inmueble al importe total invertido, además del límite de 9.000 €. (la de la AEAT) (adoptada por defecto); `false` = La base es la totalidad de las cantidades efectivamente satisfechas por el contribuyente, con el único límite de 9.000 € por sujeto pasivo, porque la ley solo prorratea expresamente en la letra b).
  Caso: Dos cotitulares al 50 % de una vivienda invierten 12.000 € en las obras: con la guía cada uno deduce el 15 % de 6.000 € = 900 €; con la otra lectura cada uno deduce el 15 % de 9.000 € = 1.350 €.
  Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5]; AEAT, Manual práctico de Renta 2025, «La base de la deducción será el importe de las cantidades efectivamente satisfechas por el contribuyente (con el límite de 9.000 euros por contribuyente), sin q» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/obras-mejora-eficiencia-energetica-edificios-viviendas.html, consultado el 2026-12-10). -/
  prorrateoBasePorTitularidad : Bool := true
  /-- [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5] `obrasMejoraEficienciaEnergeticaCertificadoHonorarios`: ¿El límite único de 150 € es uno por contribuyente y ejercicio o uno por cada certificado con su inscripción independiente? `true` = Hay un límite de 150 € por cada certificado con su inscripción independiente: dos viviendas con dos certificados generan dos límites de 150 €. (la de la AEAT) (adoptada por defecto); `false` = El límite es único de 150 € por contribuyente y ejercicio, con independencia del número de certificados e inscripciones.
  Caso: Dos viviendas con dos certificados e inscripciones independientes y 300 € de honorarios: según la guía se deducen 300 € (150 € + 150 €); según la otra lectura solo se deducen 150 €.
  Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5]; AEAT, Manual práctico de Renta 2025, «si las obras se hacen en dos viviendas separadas para lo cual se requieren dos certificados con sus correspondientes inscripciones independientes en el correspo» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/obras-mejora-eficiencia-energetica-edificios-viviendas.html, consultado el 2026-12-10). -/
  limitePorCertificadoIndependiente : Bool := true
  /-- [Galicia 5.Veinte.1] `aldeasModeloViviendaHabitual`: El texto no dice si los 9.000 euros anuales de base máxima se aplican una sola vez a la construcción o a cada contribuyente que la adquiere. `true` = El límite de 9.000 euros se ancla a la construcción («construcciones destinadas a constituir la vivienda habitual»), por lo que se agota una vez, sea cual sea el número de adquirentes o que tributen conjuntamente. (adoptada por defecto); `false` = Al ser el IRPF un impuesto individual y no decir el precepto «por contribuyente» ni «por vivienda», cada contribuyente aplica su propio tope de 9.000 euros anuales sobre las cantidades que él haya satisfecho.
  Caso: Dos cónyuges que adquieren y rehabilitan al 50 % la vivienda habitual en una aldea modelo y satisfacen 15.000 euros en el año: con la ficha la base se corta en 9.000 euros una sola vez y la deducción es 1.350 euros; con la lectura alternativa cada uno tiene su tope de 9.000 euros y la deducción total es 2.250 euros.
  Fuente: [Galicia 5.Veinte.1]. -/
  limiteBasePorViviendaOPorContribuyente : Bool := true
  /-- [Galicia 5.Veinte.1] `aldeasModeloOtrasViviendas`: El texto no dice qué límite, 9.000 o 4.500 euros, ni en qué proporción se aplica cuando la misma vivienda es residencia habitual una parte del año y esporádica el resto. `true` = Si la vivienda no está destinada a constituir la vivienda habitual del contribuyente, la base máxima es 4.500 euros anuales para todo el ejercicio, sin prorrateo por meses de cada uso. (adoptada por defecto); `false` = Si la vivienda llegó a estar destinada a constituir la vivienda habitual durante el año, se aplica la base máxima de 9.000 euros prevista para ese supuesto.
  Caso: Una vivienda en aldea modelo se usa como residencia habitual seis meses y de forma esporádica los otros seis, con 8.000 euros satisfechos en el año. Con la lectura de la ficha la base queda en 4.500 euros y la deducción es 675 euros; con la otra lectura la base es 8.000 euros y la deducción 1.200 euros.
  Fuente: [Galicia 5.Veinte.1]. -/
  limiteViviendaHabitualParteDelPeriodo : Bool := true
  /-- [Galicia 5.Veinticuatro] `ayudasEsclerosisLateralAmiotrofica`: La ley no aclara si la deducción se aplica de una vez por el importe total de la ayuda o solo por la parte que cada año se integra en la base imponible general. `true` = La deducción se aplica en cada periodo por el importe de la ayuda que en ese mismo periodo se integra en la base imponible general, de modo que una ayuda imputada en varios ejercicios se deduce año a año. (la de la AEAT) (adoptada por defecto); `false` = La deducción se aplica íntegra en el ejercicio en que se recibe la ayuda, aplicando los tipos medios al importe total aunque la integración se reparta en ejercicios posteriores.
  Caso: Subvención de 30.000 € imputada por mitad en dos ejercicios con un tipo medio del 20 %: la guía deduce 3.000 € en cada ejercicio (20 % de los 15.000 € integrados ese año); la otra lectura deduce 6.000 € en el primer ejercicio (20 % de los 30.000 €) y nada en el segundo.
  Fuente: [Galicia 5.Veinticuatro]; AEAT, Manual práctico de Renta 2025, «La deducción se podrá aplicar por los contribuyentes que integren en la base imponible general del periodo el importe correspondiente a una subvención o cualqui» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/ayudas-subvenciones-recibidas-personas-diagnostico-ela.html, consultado el 2026-12-10). -/
  ejercicioDeLaDeduccion : Bool := true
  /-- [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6] `librosDeTextoYMaterialEscolar`: El apartado 3 remite a las reglas de prorrateo estatales sin decir si el reparto entre contribuyentes con derecho es por partes iguales o si la ficha puede no repartir. `true` = La remisión al prorrateo estatal no ordena expresamente el reparto por partes iguales, por lo que la ficha no reparte y cada contribuyente con derecho aplica el 15 % con el tope de 105 euros por descendiente. (adoptada por defecto); `false` = La remisión del apartado 3 obliga a aplicar el prorrateo estatal por partes iguales entre los contribuyentes con derecho, de modo que cada uno deduce sobre su mitad del gasto.
  Caso: Dos progenitores con derecho por el mismo hijo y 140 euros de gasto: con prorrateo cada uno deduce 10,5 euros (15 % de 70), 21 euros en total; sin prorrateo cada uno deduce 21 euros y la unidad acaba restando 42 euros por el mismo gasto.
  Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6]. -/
  prorrateoPorPartesIguales : Bool := true
  /-- [Galicia 5.Veintiséis] `talidomida`: La ley no dice qué ocurre con la ayuda integrada en la base general de un ejercicio ya autoliquidado sin aplicar la deducción, ni si puede recuperarse en la declaración de un ejercicio posterior. `true` = La deducción se aplica a las ayudas integradas en las bases imponibles generales de 2023 y sucesivos y, para 2023 y 2024, solo se recupera instando la rectificación de la autoliquidación, con la deducción en la casilla [1038] del Anexo B.5. (la de la AEAT) (adoptada por defecto); `false` = La ayuda no deducida en 2023 o 2024 se deduce en la declaración del ejercicio en que el contribuyente la advierte, acumulándose a la del ejercicio corriente.
  Caso: Ayuda de 12.000 € integrada en la base general de 2023 sin deducir y ayuda de 4.000 € integrada en 2025: la guía exige rectificar 2023 (12.000 €, casilla [1038]) y deducir solo los 4.000 € de 2025; la otra lectura permite deducir en 2025 los 16.000 € acumulados.
  Fuente: [Galicia 5.Veintiséis]; AEAT, Manual práctico de Renta 2025, «La deducción será aplicable a las ayudas públicas percibidas e integradas por el contribuyente en las bases imponibles generales de los ejercicios 2023 y sucesi» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/ayudas-recibidas-personas-afectadas-talidomida-1985.html, consultado el 2026-12-10). -/
  ayudasDeEjerciciosAnterioresNoDeducidas : Bool := true

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijos con renta superior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImportePeriodoNacimientoRentaAlta`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado, no el del contribuyente.
* El incremento del 20 % alcanza también a los municipios resultantes de procedimientos de fusión o incorporación, supuesto que no se puede expresar con el número de habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) 300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea mayor o igual de 22.000,01 euros.»
* `limite_renta.desde`: «sea mayor o igual de 22.000,01 euros»
* `incrementos[0].si[0].valor`: «en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 %»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (3).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El apartado 3 ordena el reparto por partes iguales solo «cuando los hijos convivan con ambos progenitores» y los apartados 1 y 2 exigen convivencia en la fecha de devengo; el texto no dice qué ocurre cuando la convivencia con ambos existió durante el período pero no en la fecha de devengo.
Caso: Progenitores separados con un hijo nacido en el período: convivió con ambos parte del año pero en la fecha de devengo solo convive con la madre; repartir al 50 % daría 150 euros a cada uno, cuando la lectura correcta es 300 euros para la madre y 0 para el padre.
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosRentaAlta : Ficha :=
  { cuantia := .fija (euros 300) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosRentaAlta.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «300 euros por hijo»
example : nacimientoOAdopcionHijosRentaAlta.importe { hijos := 1, habitantesMunicipio := 20000, baseImponible := euros 25000 } = euros 300 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «Incremento de la deducción: Las cuantías anteriores se incrementarán en un 20 por 100 para los contribuyentes residentes en municipios de menos de 5.000 habitan»
example : nacimientoOAdopcionHijosRentaAlta.importe { hijos := 1, habitantesMunicipio := 3000, baseImponible := euros 25000 } = euros 360 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «Las cuantías fijadas para esta deducción en los puntos anteriores se duplicarán en caso de que el nacido o adoptado tenga reconocido un grado de discapacidad ig»
example : nacimientoOAdopcionHijosRentaAlta.importe { gradoDiscapacidad := 33, hijos := 1, baseImponible := euros 25000 } = euros 600 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijos con renta superior a 22.000 euros y parto múltiple.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImportePeriodoNacimientoRentaAlta`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El parto debe ser múltiple, o el hijo debe haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El incremento del 20 % alcanza también a los municipios resultantes de procedimientos de fusión o incorporación, supuesto que no se puede expresar con el número de habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «En caso de parto múltiple, esta deducción ascenderá a 360 euros por cada hijo.»
* `limite_renta.desde`: «sea mayor o igual de 22.000,01 euros»
* `incrementos[0].si[0].valor`: «en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 %»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Duda: El texto menciona el parto múltiple solo en la letra a) del apartado 1 y no aclara si el importe de 360 euros sustituye o se suma al de 300 euros por cada hijo.
Caso: Nacimiento de gemelos con base imponible total menos mínimos de 25.000 euros: deducir 720 euros si los 360 sustituyen a los 300, frente a 1.320 euros si se suman.
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosRentaAltaPartoMultiple : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosRentaAltaPartoMultiple.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijos con renta igual o inferior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImportePeriodoNacimientoRentaBaja`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* La cuantía de 360 euros es la del primer hijo; si se trata del segundo o del tercer hijo o siguientes se aplican las fichas específicas.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El incremento del 20 % alcanza también a los municipios resultantes de procedimientos de fusión o incorporación, supuesto que no se puede expresar con el número de habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) 360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 %»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10). -/
def nacimientoOAdopcionHijosRentaBaja (c : Criterios := {}) : Ficha :=
  match c.computoDelOrdenDelHijo with
  | true =>
    { cuantia := .fija (euros 360) none
      limite := { individual := some (euros 22000) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .fija (euros 1200) none
      limite := { individual := some (euros 22000) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (nacimientoOAdopcionHijosRentaBaja { computoDelOrdenDelHijo := false }).importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1440 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «360 euros el 1er hijo»
example : nacimientoOAdopcionHijosRentaBaja.importe { hijos := 1, baseImponible := euros 18000 } = euros 360 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción del segundo hijo con renta igual o inferior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImportePeriodoNacimientoRentaBaja`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo nacido o adoptado debe ser el segundo hijo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El incremento del 20 % alcanza también a los municipios resultantes de procedimientos de fusión o incorporación, supuesto que no se puede expresar con el número de habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «será de 1.200 euros si se trata del segundo hijo»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 %»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El texto no aclara si la cuantía de 1.200 euros se aplica solo al hijo nacido en el período o a todos los hijos del mismo orden.
Caso: Contribuyente con dos hijos, el segundo nacido en el período: 1.200 euros si se aplica al hijo nacido y 360 euros más 1.200 si se aplica a cada hijo según su orden.
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionSegundoHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1440 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «1.200 euros el 2do hijo»
example : nacimientoOAdopcionSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := euros 18000 } = euros 1200 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción del tercer hijo o siguientes con renta igual o inferior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImportePeriodoNacimientoRentaBaja`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo debe haber nacido o haber sido adoptado en el período impositivo.
* El hijo nacido o adoptado debe ser el tercer hijo o un hijo posterior.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El incremento del 20 % alcanza también a los municipios resultantes de procedimientos de fusión o incorporación, supuesto que no se puede expresar con el número de habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «de 2.400 si se trata del tercer hijo o siguientes»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «en municipios de menos de 5.000 habitantes»
* `incrementos[0].aumento_porcentaje`: «La cuantía se incrementará en un 20 %»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[1].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El texto no aclara si la expresión «tercer hijo o siguientes» da 2.400 euros por cada hijo desde el tercero o solo por el hijo nacido en el período.
Caso: Nacimiento del tercer hijo con dos hermanos previos: 2.400 euros si solo se aplica al nacido y 7.200 si la cuantía se aplica a los tres hijos.
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionTercerHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionTercerHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2880 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «2.400 euros el 3er hijo y ss.»
example : nacimientoOAdopcionTercerHijoRentaBaja.importe { hijos := 3, baseImponible := euros 18000 } = euros 2400 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijos en los dos períodos siguientes con renta entre 22.000,01 y 31.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImporteDosEjerciciosSiguientesRentaMedia`.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se extiende a cada uno de los dos períodos impositivos siguientes al del nacimiento o adopción, con las cuantías y límites de renta de cada período; los importes de esta ficha son los de un ejercicio.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos períodos.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El texto del apartado 2 no reitera el incremento del 20 % para residentes en municipios de menos de 5.000 habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) 300 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF esté comprendida entre 22.000,01 y 31.000 euros.»
* `limite_renta.individual`: «esté comprendida entre 22.000,01 y 31.000 euros»
* `limite_renta.desde`: «esté comprendida entre 22.000,01 y 31.000 euros»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El texto no aclara si el incremento del 20 % para residentes en municipios de menos de 5.000 habitantes, fijado en el apartado 1, se extiende a las cuantías del apartado 2.
Caso: Segundo período tras el nacimiento, residente en municipio de 3.000 habitantes: 300 euros si el incremento no se extiende y 360 si se extiende.
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia (c : Criterios := {}) : Ficha :=
  match c.topeRentaEjerciciosSiguientes, c.duplicacionDiscapacidadEnEjerciciosSiguientes with
  | true, true =>
    { cuantia := .fija (euros 300) none
      limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | true, false =>
    { cuantia := .fija (euros 300) none
      limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
      seProrratea := true }
  | false, true =>
    { cuantia := .fija (euros 300) none
      limite := { desde := some (eurosConCentimos 22000 1) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false, false =>
    { cuantia := .fija (euros 300) none
      limite := { desde := some (eurosConCentimos 22000 1) }
      seProrratea := true }

example : (nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia { topeRentaEjerciciosSiguientes := false }).importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : (nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia { duplicacionDiscapacidadEnEjerciciosSiguientes := false }).importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «Entre 22.000,01 y 31.000 euros | 300 euros por hijo»
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { hijos := 1, baseImponible := euros 28000 } = euros 300 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «Más de 31.000 euros | 0 euros»
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaMedia.importe { hijos := 1, baseImponible := euros 32000 } = euros 0 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción de hijos en los dos períodos siguientes con renta igual o inferior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImporteDosEjerciciosSiguientesRentaBaja`.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se extiende a cada uno de los dos períodos impositivos siguientes al del nacimiento o adopción, con las cuantías y límites de renta de cada período; los importes de esta ficha son los de un ejercicio.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos períodos.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* La cuantía de 360 euros es la del primer hijo; si se trata del segundo o del tercer hijo o siguientes se aplican las fichas específicas.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El texto del apartado 2 no reitera el incremento del 20 % para residentes en municipios de menos de 5.000 habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) 360 euros, siempre que la base imponible total menos los mínimos personal y familiar para los efectos del IRPF sea menor o igual a 22.000 euros.»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El texto no aclara si las cuantías del apartado 2 se aplican a cada uno de los dos períodos con el límite de renta de cada período o si el límite se fija una sola vez en el período del nacimiento.
Caso: Base imponible total menos mínimos de 25.000 euros en el período del nacimiento y de 20.000 en el siguiente: 300 euros en el primero y 360 en el segundo si cada período tiene su límite; nada en el segundo si el límite se congela en el período inicial.
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «360 euros el 1er hijo»
example : nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja.importe { hijos := 1, baseImponible := euros 18000 } = euros 360 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción del segundo hijo en los dos períodos siguientes con renta igual o inferior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImporteDosEjerciciosSiguientesRentaBaja`.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se extiende a cada uno de los dos períodos impositivos siguientes al del nacimiento o adopción, con las cuantías y límites de renta de cada período; los importes de esta ficha son los de un ejercicio.
* El hijo nacido o adoptado debe ser el segundo hijo.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos períodos.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El texto del apartado 2 no reitera el incremento del 20 % para residentes en municipios de menos de 5.000 habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «será de 1.200 euros si se trata del segundo hijo»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El texto no aclara si el orden del hijo que determina la cuantía se fija en el período del nacimiento y se mantiene en los dos períodos siguientes o se recalcula en cada período.
Caso: Nace el segundo hijo y en el período siguiente nace un tercero: 1.200 euros por el segundo si el orden se congela y 2.400 si se recalcula en cada período.
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «1.200 euros el 2do hijo»
example : nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo.importe { hijos := 2, baseImponible := euros 18000 } = euros 1200 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Nacimiento o adopción del tercer hijo o siguientes en los dos períodos siguientes con renta igual o inferior a 22.000 euros.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoAdopcionImporteDosEjerciciosSiguientesRentaBaja`.

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se extiende a cada uno de los dos períodos impositivos siguientes al del nacimiento o adopción, con las cuantías y límites de renta de cada período; los importes de esta ficha son los de un ejercicio.
* El hijo nacido o adoptado debe ser el tercer hijo o un hijo posterior.
* El hijo debe convivir con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos períodos.
* El reparto por partes iguales entre progenitores solo procede cuando el hijo convive con ambos progenitores en la fecha de devengo del impuesto; si en esa fecha solo convive con uno de ellos, ese progenitor deduce la cuantía íntegra y el otro no deduce nada.
* El grado de discapacidad del 33 % o superior es el del hijo nacido o adoptado.
* El texto del apartado 2 no reitera el incremento del 20 % para residentes en municipios de menos de 5.000 habitantes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «de 2.400 si se trata del tercer hijo o siguientes»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: El texto no aclara si la expresión «tercer hijo o siguientes» da 2.400 euros por cada hijo desde el tercero o solo por el hijo nacido en el período de referencia.
Caso: Tercer hijo nacido en 2023: en 2025, con tres hijos, 2.400 euros si solo se computa el hijo nacido y 7.200 si se computan los tres.
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «2.400 euros el 3er hijo y ss.»
example : nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo.importe { hijos := 3, baseImponible := euros 18000 } = euros 2400 := by decide

/-- [Galicia 5.Tres.1] [Galicia 5.Tres.3] Familias con dos descendientes.

Integración en la cuota autonómica: incompatible con `5.Tres.2`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* hijos al menos 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los descendientes deben generar a favor del contribuyente el derecho a la aplicación del mínimo por descendientes en la fecha de devengo del impuesto.
* El grado de discapacidad puede ser del contribuyente o de cualquiera de los descendientes que dan derecho a la deducción.
* La deducción del apartado 5.Tres.1 es incompatible con las deducciones del apartado 5.Tres.2.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrá deducir de la cuota íntegra autonómica la cantidad de 250 euros»
* `condiciones[0][0].valor`: «tenga dos descendientes»
* `incrementos[0].si[0].valor`: «tenga un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «la deducción anterior se duplicará»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familias-dos-hijos-hijas.html (consultado el 2026-12-10).

Duda: el texto exige tener dos descendientes y fija una cantidad única de 250 euros, sin decir si la cifra crece cuando son más de dos
Caso: contribuyente con tres descendientes que generan el mínimo por descendientes: la ficha da 250 euros; el texto no aclara si deberían ser 250 o un importe por cada descendiente
Fuente: [Galicia 5.Tres.1] [Galicia 5.Tres.3]. -/
def familiaConDosDescendientes : Ficha :=
  { cuantia := .fija (euros 250) none
    seProrratea := true
    condiciones := [[{ dato := .hijos, comparacion := .desde, valor := 2 }]]
    incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

example : familiaConDosDescendientes.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaConDosDescendientes.importe { hijos := 1, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaConDosDescendientes.importe { gradoDiscapacidad := 65, hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaConDosDescendientes.importe { gradoDiscapacidad := 64, hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaConDosDescendientes.importe { hijos := 2, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaConDosDescendientes.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaConDosDescendientes.importe { hijos := 2, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : familiaConDosDescendientes.importe { hijos := 2, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familias-dos-hijos-hijas.html, consultado el 2026-12-10): «250 euros, para los contribuyentes que, a la fecha de devengo del IRPF, tengan dos hijos que generen a su favor el derecho a la aplicación del correspondiente m»
example : familiaConDosDescendientes.importe { hijos := 2 } = euros 250 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familias-dos-hijos-hijas.html, consultado el 2026-12-10): «500 euros, cuando el contribuyente o alguno de los hijos que den derecho a aplicar esta deducción tenga un grado de discapacidad igual o superior al 65 por 100.»
example : familiaConDosDescendientes.importe { gradoDiscapacidad := 65, hijos := 2 } = euros 500 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Familia numerosa de hasta dos hijos/as.

Integración en la cuota autonómica: grupo de exclusión mutua `familiasNumerosas`; incompatible con `5.Tres.1`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* familia numerosa
* hijos como mucho 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe poseer el título de familia numerosa en la fecha de devengo del impuesto.
* Cuando el título es de categoría especial el importe es de 400 euros, supuesto que tiene ficha propia como variante excluyente de esta; la categoría especial no excluye la deducción.
* El grado de discapacidad puede ser del contribuyente o de cualquiera de los descendientes que dan derecho a la deducción.
* La deducción del apartado 5.Tres.2 es incompatible con la del apartado 5.Tres.1, y las letras a) y b) del apartado 5.Tres.2 se aplican una u otra según el número de hijos/as.

Cifras y su texto literal:
* `cuantia.por_unidad`: «en caso de que se trate de familias de hasta dos hijos/as, 250 euros»
* `condiciones[0][0]`: «posea el título de familia numerosa»
* `condiciones[1][0].valor`: «familias de hasta dos hijos/as»
* `incrementos[0].si[0].valor`: «tenga un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «las deducciones anteriores se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html (consultado el 2026-12-10). -/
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
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html, consultado el 2026-12-10): «250 euros, en caso de que se trate de familias de hasta dos hijos/as.»
example : familiaNumerosaHastaDosHijos.importe { hijos := 2, familiaNumerosa := true } = euros 250 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html, consultado el 2026-12-10): «500 euros, en caso de que se trate de familias de hasta dos hijos/as.»
example : familiaNumerosaHastaDosHijos.importe { gradoDiscapacidad := 65, hijos := 2, familiaNumerosa := true } = euros 500 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Familia numerosa de categoría especial de hasta dos hijos/as.

Integración en la cuota autonómica: grupo de exclusión mutua `familiasNumerosas`; incompatible con `5.Tres.1`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* familia numerosa especial
* hijos como mucho 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe poseer el título de familia numerosa de categoría especial en la fecha de devengo del impuesto.
* Sustituye el importe de 250 euros de las familias numerosas de hasta dos hijos/as sin categoría especial; no es una deducción adicional.
* El grado de discapacidad puede ser del contribuyente o de cualquiera de los descendientes que dan derecho a la deducción.
* La deducción del apartado 5.Tres.2 es incompatible con la del apartado 5.Tres.1.

Cifras y su texto literal:
* `cuantia.por_unidad`: «salvo que disfruten del título de categoría especial, en cuyo caso será de 400 euros»
* `condiciones[0][0]`: «disfruten del título de categoría especial»
* `condiciones[1][0].valor`: «familias de hasta dos hijos/as»
* `incrementos[0].si[0].valor`: «tenga un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «las deducciones anteriores se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html (consultado el 2026-12-10). -/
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
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html, consultado el 2026-12-10): «400 euros, en caso de que se trate de familias de hasta dos hijos/as que disfruten del título de categoría especial.»
example : familiaNumerosaEspecialHastaDosHijos.importe { hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true } = euros 400 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html, consultado el 2026-12-10): «800 euros, en caso de que se trate de familias de hasta dos hijos/as que disfruten del título de categoría especial.»
example : familiaNumerosaEspecialHastaDosHijos.importe { gradoDiscapacidad := 65, hijos := 2, familiaNumerosa := true, familiaNumerosaEspecial := true } = euros 800 := by decide

/-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] Familia numerosa con más de dos hijos/as.

Integración en la cuota autonómica: grupo de exclusión mutua `familiasNumerosas`; incompatible con `5.Tres.1`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* familia numerosa

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe poseer el título de familia numerosa en la fecha de devengo del impuesto.
* Se aplica en el resto de los casos, es decir, en las familias numerosas con más de dos hijos/as distintas de las de hasta dos hijos/as.
* La deducción se calcula por cada hijo/a.
* El grado de discapacidad puede ser del contribuyente o de cualquiera de los descendientes que dan derecho a la deducción.
* La deducción del apartado 5.Tres.2 es incompatible con la del apartado 5.Tres.1.

Cifras y su texto literal:
* `cuantia.por_unidad`: «la deducción se incrementará en 250 euros adicionales por cada hijo/a»
* `condiciones[0][0]`: «posea el título de familia numerosa»
* `incrementos[0].si[0].valor`: «tenga un grado de discapacidad igual o superior al 65 %»
* `incrementos[0].aumento_porcentaje`: «las deducciones anteriores se duplicarán»

Duda: el apartado 2.b dice que la deducción «se incrementará en 250 euros adicionales por cada hijo/a» sin precisar sobre qué importe base se incrementa ni si el número que cuenta son todos los hijos/as o solo los que exceden de dos
Caso: familia numerosa con tres hijos/as: se formaliza como 250 euros por cada uno de los tres hijos/as, 750 euros; si el incremento se sumara a los 250 euros de la letra a), el resultado sería 500 euros
Fuente: [Galicia 5.Tres.2] [Galicia 5.Tres.3]. -/
def familiaNumerosaRestoCasos (c : Criterios := {}) : Ficha :=
  match c.incrementoPorHijoSinCuantiaBase with
  | true =>
    { cuantia := .fija (euros 250) none
      seProrratea := true
      condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .fijaConBase (euros 250) (euros 250) none
      seProrratea := true
      condiciones := [[{ dato := .familiaNumerosa, comparacion := .desde, valor := 1 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }], porcentajePB := 20000 }] }

example : (familiaNumerosaRestoCasos { incrementoPorHijoSinCuantiaBase := false }).importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaRestoCasos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaRestoCasos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaRestoCasos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : familiaNumerosaRestoCasos.importe { gradoDiscapacidad := 65, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaRestoCasos.importe { gradoDiscapacidad := 64, familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : familiaNumerosaRestoCasos.importe { familiaNumerosa := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : familiaNumerosaRestoCasos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : familiaNumerosaRestoCasos.importe { familiaNumerosa := true, gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 750 := by decide
example : familiaNumerosaRestoCasos.importe { familiaNumerosa := true, gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 125 := by decide

/-- [Galicia 5.Cuatro] Deducción por acogimiento.

Integración en la cuota autonómica: incompatible con `deduccionPorAdopcion`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El menor debe estar en régimen de acogimiento familiar simple, permanente, provisional o preadoptivo, administrativo o judicial.
* El acogimiento debe estar formalizado por el órgano competente en materia de menores de la Xunta de Galicia.
* No da derecho a esta deducción el acogimiento familiar preadoptivo cuando se produzca la adopción del menor durante el período impositivo, sin perjuicio de la deducción por adopción.
* En el acogimiento de menores por matrimonios o por parejas de hecho de la disposición adicional tercera de la Ley 2/2006, de 14 de junio, de derecho civil de Galicia, si optan por la declaración individual, el importe de la deducción se prorratea por partes iguales en la declaración de cada uno de ellos.

Cifras y su texto literal:
* `cuantia.por_unidad`: «la cantidad de 300 euros por cada menor en régimen de acogimiento familiar simple, permanente, provisional o preadoptivo, administrativo o judicial»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/acogimiento-menores.html (consultado el 2026-12-10).

Duda: El texto no identifica el apartado ni el identificador de la deducción por adopción con la que es incompatible
Caso: Acogimiento preadoptivo que se convierte en adopción durante el período: la ficha excluye la deducción por acogimiento, pero la referencia a la deducción por adopción queda sin número de apartado y no se puede casar automáticamente con su ficha.
Fuente: [Galicia 5.Cuatro].

Duda: El texto no fija la parte proporcional cuando el acogimiento no abarca todo el período impositivo
Caso: Acogimiento formalizado en noviembre: no se sabe si los 300 euros se reducen por meses o se aplican íntegros.
Fuente: [Galicia 5.Cuatro].

Duda: El texto no aclara cómo se prorratea en tributación conjunta cuando solo uno de los cónyuges es el acogedor formalizante
Caso: Matrimonio que declara conjuntamente y solo uno figura en la formalización del acogimiento: el prorrateo previsto se refiere a la declaración individual.
Fuente: [Galicia 5.Cuatro]. -/
def acogimiento : Ficha :=
  { cuantia := .fija (euros 300) none
    seProrratea := true }

example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : acogimiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : acogimiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/acogimiento-menores.html, consultado el 2026-12-10): «300 euros por cada menor en régimen de acogimiento familiar simple, permanente, provisional o preadoptivo, administrativo o judicial.»
example : acogimiento.importe {} = euros 300 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/acogimiento-menores.html, consultado el 2026-12-10): «Si el acogimiento se realiza por parejas de hecho, de acuerdo con la disposición adicional tercera de la Ley 2/2006, de 14 de junio, de derecho civil de Galicia»
example : acogimiento.importe { compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Cuidado de hijos menores (con un hijo).

Integración en la cuota autonómica: grupo de exclusión mutua `cuidadoHijosMenores`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 3

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los hijos menores deben quedar al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años.
* El cuidado debe venir motivado por trabajo del contribuyente, por cuenta propia o ajena.
* Ambos padres deben realizar una actividad por cuenta propia o ajena y estar dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social.
* La edad de tres años o menos es la del hijo y se refiere a la fecha de devengo del impuesto.
* Los requisitos se refieren a los hijos del contribuyente y, en su caso, a los padres de esos hijos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «con el límite máximo de 400 euros»
* `limite_renta.individual`: «no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «los hijos tengan tres o menos años de edad»

Duda: El texto no dice si el gasto se limita a la parte proporcional del periodo en que concurren los requisitos ni cómo se prorratea entre los contribuyentes con derecho.
Caso: Dos progenitores con derecho sobre los mismos descendientes y 1.000 euros de gasto: el prorrateo por partes iguales daría 150 euros a cada uno.
Fuente: [Galicia 5.Cinco]. -/
def cuidadoHijosMenores (c : Criterios := {}) : Ficha :=
  match c.computoDeTodosLosHijosParaElLimiteDe600 with
  | true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 400) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }]] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }]] }

example : (cuidadoHijosMenores { computoDeTodosLosHijosParaElLimiteDe600 := false }).importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 400 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenores.importe { edad := 4, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 400 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Cuidado de hijos menores (dos o más hijos).

Integración en la cuota autonómica: grupo de exclusión mutua `cuidadoHijosMenores`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 3
* hijos al menos 2

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los hijos menores deben quedar al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años.
* El cuidado debe venir motivado por trabajo del contribuyente, por cuenta propia o ajena.
* Ambos padres deben realizar una actividad por cuenta propia o ajena y estar dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social.
* El número de hijos que cuenta es el de hijos con derecho a la deducción (de tres o menos años a la fecha de devengo), y deben ser dos o más.
* Los requisitos se refieren a los hijos del contribuyente y, en su caso, a los padres de esos hijos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «y 600 euros si tienen dos o más hijos»
* `limite_renta.individual`: «no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «los hijos tengan tres o menos años de edad»
* `condiciones[1][0].valor`: «y 600 euros si tienen dos o más hijos»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html (consultado el 2026-12-10).

Duda: El texto no aclara si los «dos o más hijos» son los de tres o menos años o todos los hijos del contribuyente.
Caso: Un hijo de 2 años y otro de 7: si solo cuentan los de 0-3 años, el tope es 400 euros; si cuentan todos, 600 euros.
Fuente: [Galicia 5.Cinco].

Duda: El texto no dice cómo se prorratea el importe entre los contribuyentes con derecho sobre los mismos descendientes.
Caso: Dos progenitores con derecho y 2.000 euros de gasto: 300 euros cada uno si se reparte por partes iguales.
Fuente: [Galicia 5.Cinco]. -/
def cuidadoHijosMenoresDosOMasHijos (c : Criterios := {}) : Ficha :=
  match c.computoHijosParaLimiteIncrementado with
  | true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }]] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .hijos, comparacion := .desde, valor := 2 }]] }

example : (cuidadoHijosMenoresDosOMasHijos { computoHijosParaLimiteIncrementado := false }).importe { edad := 4, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 4, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 4, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html, consultado el 2026-12-10): «600 euros si se tienen dos o más hijos de 3 o menos años de edad.»
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 2, hijos := 2, gasto := euros 2000, baseImponible := euros 20000 } = euros 600 := by decide

/-- [Galicia 5.Seis] Discapacidad de mayores de 65 años con ayuda de terceras personas.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad al menos 65
* grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente precisa ayuda de terceras personas.
* Se acredita la necesidad de la ayuda de terceras personas.
* El contribuyente no es usuario de residencias públicas o concertadas de la Comunidad Autónoma de Galicia.
* Las cantidades se han satisfecho a terceros, no a entidades residenciales públicas o concertadas.
* La edad y el grado de discapacidad son los del propio contribuyente que deduce.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 10 % de las cantidades satisfechas a los terceros»
* `cuantia.tope_individual`: «con un límite máximo de 600 euros»
* `limite_renta.individual`: «no exceda de 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o de 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «de edad igual o superior a sesenta y cinco años»
* `condiciones[1][0].valor`: «un grado de discapacidad igual o superior al 65 %»

Duda: El texto exige «precisar ayuda de terceras personas» pero no fija cómo se acredita ni qué grado de dependencia equivale.
Caso: Contribuyente con gran invalidez reconocida que no aporta certificado de dependencia: el texto no permite decidir si cumple el requisito.
Fuente: [Galicia 5.Seis]. -/
def discapacidadMayores65AyudaTercerasPersonas (c : Criterios := {}) : Ficha :=
  match c.prorrateoPorCumplimientoParcial with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      condiciones := [[{ dato := .edad, comparacion := .desde, valor := 65 }],
        [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }]] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .desde, valor := 65 }],
        [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }]] }

example : (discapacidadMayores65AyudaTercerasPersonas { prorrateoPorCumplimientoParcial := false }).importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 64, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 64, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 100 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : discapacidadMayores65AyudaTercerasPersonas.importe { edad := 65, gradoDiscapacidad := 65, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Siete] Alquiler de vivienda habitual.

Integración en la cuota autonómica: grupo de exclusión mutua `alquilerViviendaHabitual`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 35

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda arrendada es la vivienda habitual del contribuyente.
* La fecha del contrato de arrendamiento es posterior al 1 de enero de 2003.
* El contribuyente constituyó el depósito de la fianza del artículo 36.1 de la Ley 29/1994 en el Instituto Gallego de la Vivienda y Suelo, o posee copia compulsada de la denuncia presentada ante dicho organismo por no entregarle el justificante la persona arrendadora.
* La edad se mide en la fecha de devengo del impuesto.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.
* La discapacidad del incremento es la del arrendatario (contribuyente), no la de otro miembro de la unidad familiar.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá deducir de la cuota íntegra autonómica el 10 %»
* `cuantia.tope_por_unidad`: «con un límite de 300 euros por contrato de arrendamiento»
* `limite_renta.individual`: «no sea superior a 22.000 euros»
* `condiciones[0][0].valor`: «Que su edad, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (3).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html (consultado el 2026-12-10).

Duda: El texto dice que se prorratea el importe total «sin exceder el límite establecido por contrato de arrendamiento», lo que sugiere que el límite se aplica antes del prorrateo, pero no aclara si el 10 % se calcula sobre el total de la renta pagada o sobre la parte de cada cotitular.
Caso: Renta anual de 6.000 euros pagada por dos arrendatarios con derecho: ¿el 10 % se calcula sobre 6.000 (600, limitado a 300, y 150 para cada uno) o sobre los 3.000 imputables a cada uno (300 y 150 para cada uno)?
Fuente: [Galicia 5.Siete].

Duda: No se precisa si la duplicación por discapacidad alcanza también al límite por contrato o solo al porcentaje.
Caso: Arrendatario con discapacidad del 33 % y 5.000 euros de alquiler: ¿el tope por contrato pasa a 600 euros o se mantiene en 300 euros aplicando el 20 % sobre la base?
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitual (c : Criterios := {}) : Ficha :=
  match c.prorrateoEnGananciales with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1000, topePorUnidad := some (euros 300) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1000, topePorUnidad := some (euros 300) }
      limite := { individual := some (euros 22000) }
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (alquilerViviendaHabitual { prorrateoEnGananciales := false }).importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 36, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html, consultado el 2026-12-10): «Límite máximo de la deducción: 300 euros por contrato y año, tanto en tributación individual como en conjunta.»
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 4000, baseImponible := euros 18000 } = euros 300 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html, consultado el 2026-12-10): «El 10 por 100 de las cantidades satisfechas durante el período impositivo en concepto de alquiler de la vivienda habitual.»
example : alquilerViviendaHabitual.importe { edad := 30, gasto := euros 2000, baseImponible := euros 15000 } = euros 200 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html, consultado el 2026-12-10): «Las cuantías fijadas para esta deducción se duplicarán en caso de que el arrendatario tenga reconocido un grado de discapacidad igual o superior al 33 por 100.»
example : alquilerViviendaHabitual.importe { edad := 30, gradoDiscapacidad := 40, gasto := euros 1000, baseImponible := euros 15000 } = euros 200 := by decide

/-- [Galicia 5.Siete] Alquiler de vivienda habitual con dos o más hijos menores de edad.

Integración en la cuota autonómica: grupo de exclusión mutua `alquilerViviendaHabitual`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 35
* hijos al menos 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente tiene dos o más hijos menores de edad.
* La vivienda arrendada es la vivienda habitual del contribuyente.
* La fecha del contrato de arrendamiento es posterior al 1 de enero de 2003.
* El contribuyente constituyó el depósito de la fianza del artículo 36.1 de la Ley 29/1994 en el Instituto Gallego de la Vivienda y Suelo, o posee copia compulsada de la denuncia presentada ante dicho organismo por no entregarle el justificante la persona arrendadora.
* La edad se mide en la fecha de devengo del impuesto.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.
* La discapacidad del incremento es la del arrendatario (contribuyente), no la de otro miembro de la unidad familiar.

Cifras y su texto literal:
* `cuantia.porcentaje`: «que será del 20 % con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `cuantia.tope_por_unidad`: «un límite de 600 euros si tiene dos o más hijos menores de edad»
* `limite_renta.individual`: «no sea superior a 22.000 euros»
* `condiciones[0][0].valor`: «Que su edad, en la fecha de devengo del impuesto, sea igual o inferior a 35 años.»
* `condiciones[1][0].valor`: «si tiene dos o más hijos menores de edad»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html (consultado el 2026-12-10).

Duda: El texto no aclara si el límite por contrato de 600 euros se aplica antes o después del prorrateo entre cotitulares.
Caso: Renta anual de 5.000 euros con dos hijos menores y dos arrendatarios con derecho: ¿750 euros a cada uno (20 % de 5.000 = 1.000, limitado a 600, prorrateado) o 300 euros a cada uno (20 % de 2.500, prorrateado del total ya limitado)?
Fuente: [Galicia 5.Siete].

Duda: No se precisa si la duplicación por discapacidad se aplica simultáneamente a la variante con dos o más hijos menores de edad.
Caso: Arrendatario con dos hijos menores y discapacidad del 33 %, con 4.000 euros de alquiler: ¿el 40 % con tope de 1.200 euros o el 20 % con tope de 600 euros duplicado solo en el porcentaje?
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitualDosOMasHijosMenores (c : Criterios := {}) : Ficha :=
  match c.edadExigibleEnModalidadAgravada with
  | true =>
    { cuantia := .porcentual { porcentajePB := 2000, topePorUnidad := some (euros 600) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 2000, topePorUnidad := some (euros 600) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .hijos, comparacion := .desde, valor := 2 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (alquilerViviendaHabitualDosOMasHijosMenores { edadExigibleEnModalidadAgravada := false }).importe { edad := 36, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 36, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 36, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, gradoDiscapacidad := 33, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 400 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, gradoDiscapacidad := 32, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1800 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 35, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/alquiler-vivienda-habitual.html, consultado el 2026-12-10): «Si se tienen dos o más hijos menores de edad, el porcentaje anterior de deducción se eleva al 20 por 100, con un límite máximo de la deducción de 600 euros por »
example : alquilerViviendaHabitualDosOMasHijosMenores.importe { edad := 32, hijos := 2, gasto := euros 5000, baseImponible := euros 20000 } = euros 600 := by decide

/-- [Galicia 5.Ocho] Nuevas tecnologías en los hogares gallegos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe acceder a internet durante el ejercicio mediante la contratación de líneas de alta velocidad.
* La deducción solo se aplica en el ejercicio en que se suscribe el contrato de conexión a líneas de alta velocidad.
* La línea de alta velocidad contratada debe estar destinada al uso exclusivo del hogar.
* La línea contratada no debe estar vinculada al ejercicio de cualquier actividad empresarial o profesional.
* No se aplica si el contrato de conexión supone simplemente un cambio de compañía prestadora del servicio y el contrato con la compañía anterior se realizó en otro ejercicio.
* No se aplica cuando se contrata la conexión a una línea de alta velocidad y el contribuyente mantiene, al mismo tiempo, otras líneas contratadas en ejercicios anteriores.
* El límite máximo de la deducción se aplica respecto a todas las cantidades satisfechas durante el ejercicio, ya correspondan a un solo contrato de conexión o a varios que se mantengan simultáneamente.
* La base de la deducción son las cantidades satisfechas en concepto de cuota de alta y cuotas mensuales.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30% de las cantidades satisfechas en concepto de cuota de alta y cuotas mensuales»
* `cuantia.tope_individual`: «con un límite máximo de 100 euros»

Duda: El texto no dice cómo se aplica la deducción cuando varias personas satisfacen las cantidades de un mismo contrato, ni si el límite de 100 euros es único por contrato o por contribuyente: la deducción recae sobre las cantidades satisfechas por cada contribuyente y no autoriza a uno solo a aplicarla sobre el total pagado por todos.
Caso: Dos contribuyentes que satisfacen a medias 400 euros de cuota de alta y cuotas mensuales: uno de ellos no puede deducir el 30 % de los 400 euros con el tope de 100 euros, porque eso duplicaría la deducción agregada por encima del 30 % realmente satisfecho.
Fuente: [Galicia 5.Ocho].

Duda: El texto no aclara el tratamiento de la parte del año posterior a la firma del contrato cuando la conexión se suscribe a lo largo del ejercicio.
Caso: Contrato firmado en noviembre: el texto no indica si la deducción se limita a las cuotas mensuales satisfechas desde la firma o si alcanza a todo el ejercicio.
Fuente: [Galicia 5.Ocho]. -/
def nuevasTecnologiasHogares : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 100) } }

example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 100 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Nueve.1] Inversión en acciones o participaciones de entidades nuevas o de reciente creación.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión debe realizarse en sociedades anónimas, limitadas, sociedades laborales o cooperativas, como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital.
* La participación del contribuyente, computada junto con la del cónyuge o personas unidas por razón de parentesco en línea directa o colateral hasta el tercer grado, debe situarse dentro de los límites mínimo y máximo de participación en el capital social o en los derechos de voto y mantenerse así durante los tres años siguientes a la constitución o ampliación; el límite máximo no se aplica a sociedades laborales o cooperativas compuestas únicamente por dos personas socias mientras se mantenga esa circunstancia.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación y no tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad debe contar como mínimo con una persona ocupada con contrato laboral y a jornada completa, alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, durante los tres años siguientes a la constitución o ampliación.
* Si la inversión se realiza mediante ampliación de capital, la sociedad debe haberse constituido en los tres años anteriores a la ampliación y su plantilla media con residencia habitual en Galicia debe incrementarse y mantenerse conforme al apartado 1.b).4.
* Las operaciones deben formalizarse en escritura pública, con especificación de la identidad de los inversores y del importe de la inversión respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de tres años siguientes a la constitución o ampliación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «con límite de 6.000 euros»

Duda: El texto no aclara si el límite de 6.000 euros es por ejercicio, por sociedad o por conjunto de inversiones del ejercicio.
Caso: Contribuyente que invierte 30.000 euros en dos sociedades nuevas distintas: con tope por ejercicio deduce 6.000; con tope por sociedad, 12.000.
Fuente: [Galicia 5.Nueve.1].

Duda: El texto no dice si la deducción se prorratea cuando la participación se adquiere en varios ejercicios o se mantiene solo parte del año.
Caso: Inversión formalizada en diciembre: no se indica si procede la parte proporcional por días.
Fuente: [Galicia 5.Nueve.1]. -/
def inversionEntidadesNuevas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 6000) } }

example : inversionEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEntidadesNuevas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 6000 := by decide
example : inversionEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Nueve.1] [Galicia 5.Nueve.2] Inversión en entidades nuevas o de reciente creación: incremento adicional para PYME innovadora, IEBT o participada por universidades.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben cumplirse todos los requisitos del apartado 1 de la deducción.
* La sociedad debe acreditar ser pequeña y mediana empresa innovadora de acuerdo con la Orden ECC/1087/2015, de 5 de junio, o
* La sociedad debe acreditar ser sociedad promotora de un proyecto empresarial con calificación como iniciativa de empleo de base tecnológica (IEBT) conforme al Decreto 56/2007, de 15 de marzo, e inscrita en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica, o
* La sociedad debe estar participada por universidades u organismos de investigación.
* Basta que concurra una de las circunstancias anteriores; esta ficha recoge únicamente el incremento adicional del 15 % con su límite propio, que se suma al 30 % de la ficha general, y el contribuyente no aplica dos veces la deducción.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá incrementarse en un 15 % adicional, con límite de 9.000 euros»
* `cuantia.tope_individual`: «podrá incrementarse en un 15 % adicional, con límite de 9.000 euros»

Duda: El texto no aclara si el límite de 9.000 euros es el tope del incremento adicional o el tope conjunto de la deducción incrementada; por eso aquí se formaliza como límite propio del incremento.
Caso: Inversión de 30.000 euros en una PYME innovadora: si el tope de 9.000 es el del incremento, el total puede llegar a 15.000 (6.000 + 9.000); si es el tope único de la deducción incrementada, el total es 9.000.
Fuente: [Galicia 5.Nueve.1] [Galicia 5.Nueve.2].

Duda: El texto no aclara si las tres circunstancias del apartado 2 son alternativas entre sí y si su concurrencia multiplica el incremento.
Caso: Sociedad PYME innovadora participada además por una universidad: no se dice si el incremento sigue siendo un 15 % adicional o se duplica.
Fuente: [Galicia 5.Nueve.1] [Galicia 5.Nueve.2]. -/
def inversionEntidadesNuevasIncrementada : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }

example : inversionEntidadesNuevasIncrementada.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : inversionEntidadesNuevasIncrementada.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : inversionEntidadesNuevasIncrementada.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevasIncrementada.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Diez.1] Inversión en acciones o participaciones de entidades nuevas o de reciente creación y su financiación.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`; incompatible con `5.Nueve`, `5.Once`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La base de la deducción son las cantidades invertidas, prestadas o garantizadas personalmente por el contribuyente durante el ejercicio, y en préstamos o garantías la operación debe otorgarse en el ejercicio en que se constituye la sociedad o se amplía su capital.
* La participación del contribuyente, computada junto con la del cónyuge o de las personas unidas por parentesco en línea directa o colateral por consanguinidad o afinidad hasta el tercer grado incluido, no puede ser superior al 40 % ni inferior al 1 % del capital social o de los derechos de voto, en ningún momento y durante los tres años siguientes a la constitución o ampliación.
* En caso de préstamo o garantía no se exige participación en el capital, pero si existe no puede superar el 40 % con los mismos límites temporales, y el importe prestado o garantizado por el contribuyente tiene que ser superior al 1 % del patrimonio neto de la sociedad.
* El límite máximo de participación en el capital no se aplica en sociedades laborales o cooperativas compuestas únicamente por dos personas socias mientras se mantenga esta circunstancia.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación y no tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario conforme al artículo 4.8.ºDos.a) de la Ley 19/1991.
* La entidad debe contar como mínimo con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, con duración mínima de un año y formalizado dentro de los dos años siguientes a la constitución o ampliación, salvo sociedades laborales o cooperativas.
* En ampliaciones de capital, o en préstamos o garantías realizados en el ejercicio de una ampliación, la sociedad debe haberse constituido en los tres años anteriores a la ampliación y, durante los veinticuatro meses siguientes al inicio del periodo impositivo del impuesto sobre sociedades en que se realizó la ampliación, incrementar su plantilla media con residencia habitual en Galicia en al menos una persona respecto a los doce meses anteriores, manteniendo el incremento otros doce meses, salvo sociedades laborales o cooperativas.
* Para calcular la plantilla media y su incremento se toman las personas empleadas según la legislación laboral, ponderando la jornada contratada respecto de la jornada completa.
* El contribuyente puede formar parte del consejo de administración de la sociedad, pero no puede desempeñar funciones ejecutivas ni de dirección, ni mantener relación laboral con la entidad, durante diez años, salvo en sociedades laborales o cooperativas.
* Las operaciones deben formalizarse en escritura pública en la que se especifique la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de tres años siguientes a la constitución o ampliación.
* Los préstamos deben referirse a operaciones de financiación con plazo superior a cinco años y no pueden amortizar una cantidad superior al 20 % anual del importe del principal prestado.
* Las garantías deben extenderse a todo el tiempo de vigencia de la operación garantizada, con un mínimo de cinco años.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 30 % de las cantidades invertidas durante el ejercicio en la adquisición de capital social»
* `cuantia.tope_individual`: «podrán deducir en la cuota íntegra autonómica, y con límite conjunto de 20.000 euros»

Duda: El texto no aclara si el límite conjunto de 20.000 euros es por ejercicio y por contribuyente o por declaración, ni cómo se reparte entre cónyuges que invierten.
Caso: Matrimonio en tributación individual en el que ambos cónyuges invierten 50.000 euros cada uno: si el límite es por contribuyente el máximo es 15.000 euros para cada uno (30 % de 50.000, con tope de 20.000); si es por declaración, 20.000 en total.
Fuente: [Galicia 5.Diez.1].

Duda: El texto no precisa sobre qué importe se aplica el 30 % en las garantías, si sobre el importe garantizado o sobre el importe del préstamo dispuesto.
Caso: Contribuyente que garantiza personalmente un préstamo de 100.000 euros del que solo se dispone 40.000: la base es 100.000 o 40.000, con 30.000 o 12.000 euros de deducción antes del tope.
Fuente: [Galicia 5.Diez.1]. -/
def inversionEntidadesNuevasRecienteCreacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 20000) } }

example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.2] Inversión en entidades nuevas o de reciente creación innovadoras, IEBT o participadas por universidades u organismos de investigación.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`; incompatible con `5.Nueve`, `5.Once`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben cumplirse todos los requisitos del número 1 del artículo 5.Diez para las mismas inversiones.
* La inversión debe ser adquisición de acciones o participaciones sociales por acuerdos de constitución o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales o cooperativas.
* La entidad debe acreditar ser pequeña y mediana empresa innovadora de acuerdo con la Orden ECC/1087/2015, de 5 de junio, o bien acreditar ser sociedad promotora de un proyecto empresarial con calificación de iniciativa de empleo de base tecnológica inscrita en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica conforme al Decreto 56/2007, de 15 de marzo, o bien estar participada por universidades u organismos de investigación.
* El 15 % de este número es un incremento adicional del 30 % del número 1 sobre la misma inversión, de modo que el porcentaje total aplicable es el 45 %, y el límite de 35.000 euros es el máximo de la deducción resultante de la suma, no un tope que se acumule al de 20.000 euros del número 1.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán incrementarse en un 15 % adicional»
* `cuantia.tope_individual`: «con límite de 35.000 euros»

Duda: El número 2 no escribe el porcentaje total ni aclara si el límite de 35.000 euros sustituye o se suma al límite conjunto de 20.000 euros del número 1; aquí se lee como límite único de la deducción incrementada, conforme al criterio de la guía de la AEAT.
Caso: Inversión de 150.000 euros en una PYME innovadora: con el 45 % y tope único de 35.000 euros la deducción es 35.000 euros; si el 15 % con tope de 35.000 se acumulara al 30 % con tope de 20.000, saldrían 55.000 euros.
Fuente: [Galicia 5.Diez.2]. -/
def inversionEntidadesInnovadoras : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 35000) } }

example : inversionEntidadesInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : inversionEntidadesInnovadoras.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 35000 := by decide
example : inversionEntidadesInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesInnovadoras.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Once.1] [Galicia 5.Once.2] [Galicia 5.Once.4] Inversión en acciones de entidades del segmento de empresas en expansión del mercado alternativo bolsista.

Integración en la cuota autonómica: incompatible con `5.Nueve`, `5.Diez`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión consiste en la adquisición de acciones como consecuencia de acuerdos de ampliación de capital suscritos por medio del segmento de empresas en expansión del mercado alternativo bolsista, aprobado por acuerdo del Consejo de Ministros de 30 de diciembre de 2005.
* La participación conseguida por el contribuyente en la sociedad objeto de la inversión no puede ser superior al 10 % de su capital social.
* Las acciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo de tres años, como mínimo.
* La sociedad objeto de la inversión debe tener el domicilio social y fiscal en Galicia.
* La sociedad objeto de la inversión no debe tener como actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* Los requisitos de participación máxima y de domicilio y actividad de la sociedad deben cumplirse durante todo el plazo de mantenimiento de tres años, contado desde la fecha de adquisición de la participación.
* Las operaciones deben formalizarse en escritura pública, en la que se especifique la identidad de los inversores y el importe de la inversión respectiva.
* El incumplimiento de los requisitos comporta la pérdida del beneficio fiscal.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «y con un límite de 4.000 euros»
* `reparto_ejercicios`: «se prorrateará por partes iguales en el ejercicio en que se realice la inversión y en los tres ejercicios siguientes»

Duda: El texto fija el límite de 4.000 euros sobre la deducción total calculada y a la vez ordena prorratearla en cuatro ejercicios, sin decir si el límite se aplica al total o a cada ejercicio.
Caso: Inversión de 40.000 euros: si el límite se aplica al total, la deducción es 4.000 y se deduce 1.000 al año; si se aplica a cada ejercicio, no opera, porque el 15 % prorrateado es 1.500 al año.
Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2] [Galicia 5.Once.4].

Duda: El texto no dice qué ocurre con las partes ya deducidas si se incumple el requisito de mantenimiento de tres años o si la deducción resulta incompatible con las de los apartados 9 y 10.
Caso: Contribuyente que deduce la primera anualidad y vende las acciones al segundo año: el texto solo dice que el incumplimiento comporta la pérdida del beneficio, sin regular la regularización.
Fuente: [Galicia 5.Once.1] [Galicia 5.Once.2] [Galicia 5.Once.4]. -/
def inversionEmpresasEnExpansionMab (c : Criterios := {}) : Ficha :=
  match c.topeSobreTotalAntesDelProrrateo with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 4000) }
      seProrratea := true
      repartoEnEjercicios := 4 }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 4000) }
      seProrratea := true
      repartoEnEjercicios := 4 }

example : (inversionEmpresasEnExpansionMab { topeSobreTotalAntesDelProrrateo := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2000 := by decide
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = eurosConCentimos 37 50 := by decide
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEmpresasEnExpansionMab.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 18 75 := by decide

/-- [Galicia 5.Doce.1] Donaciones para investigación y desarrollo científico e innovación tecnológica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El donativo debe ser monetario; los donativos en especie no dan derecho a la deducción.
* El donativo debe hacerse a favor de centros de investigación adscritos a universidades gallegas.
* También son beneficiarios los centros de investigación promovidos o participados por la Comunidad Autónoma de Galicia.
* En ambos casos, el centro beneficiario debe tener por objeto el fomento de la investigación científica y el desarrollo y la innovación tecnológicos.
* También son beneficiarias las entidades sin ánimo de lucro acogidas a la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los incentivos fiscales al mecenazgo.
* En el caso de entidades acogidas a la Ley 49/2002, deben tener la consideración de organismo de investigación y difusión de conocimientos con arreglo al artículo 2.83 del Reglamento (UE) n.º 651/2014 de la Comisión, de 17 de junio de 2014.
* La deducción queda condicionada a la justificación documental adecuada y suficiente de los presupuestos de hecho y de los requisitos que determinan su aplicabilidad.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica del impuesto el 25 %»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 10 % de dicha cuota»

Duda: El texto no aclara si el límite del 10 % de la cuota íntegra autonómica se aplica al conjunto de todos los donativos del ejercicio o a cada donativo por separado.
Caso: Contribuyente que dona 1.000 euros a un centro de una universidad gallega y 1.000 euros a una entidad acogida a la Ley 49/2002: cambia el resultado según se aplique un único límite del 10 % al total o uno por cada donativo.
Fuente: [Galicia 5.Doce.1]. -/
def donacionesInvestigacionDesarrollo : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2500 }
    topeCuota := some 1000 }

example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 250 := by decide
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 500 := by decide
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : donacionesInvestigacionDesarrollo.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 1000, tipoMedioPB := 1500 } = euros 100 := by decide

/-- [Galicia 5.Trece.1] [Galicia 5.Trece.2] [Galicia 5.Trece.3] [Galicia 5.Trece.4] Inversión en instalaciones de climatización y/o agua caliente sanitaria con energías renovables en la vivienda habitual.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La instalación se realiza en la vivienda habitual del contribuyente.
* Los sistemas de climatización y/o agua caliente sanitaria emplean fuentes de energía renovables en el sentido del artículo 2 de la Directiva 2009/28/CE.
* La instalación está destinada exclusivamente al autoconsumo.
* La base son las cantidades efectivamente satisfechas por la totalidad de la instalación (sistema de generación, sistema de emisión térmica y sistema de captación).
* El pago se realiza mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito, a instaladores habilitados; no da derecho la deducción si se paga mediante entregas de dinero de curso legal.
* La instalación está registrada por el instalador habilitado en la Oficina Virtual de Industria (OVI) según el Reglamento de instalaciones térmicas aprobado por Real decreto 1027/2007, con remisión de un código de verificación al titular o empresa que la registró.
* Antes de que expire el plazo de presentación de la autoliquidación del período impositivo en que se sufragó la instalación se aporta a través de la OVI el presupuesto analizado, la factura o facturas del instalador habilitado, los justificantes de pago de la totalidad del coste y, si la inversión la realiza una comunidad de propietarios, un certificado de su representante legal con las aportaciones de cada comunero.
* En edificios en régimen de propiedad horizontal, la documentación la aporta el representante legal de la comunidad o persona autorizada; en vivienda unifamiliar, el propio sujeto pasivo.
* Debe constar en la declaración tributaria del sujeto pasivo la referencia al código de la instalación proporcionado por la OVI en el certificado de registro.
* En edificios de viviendas en propiedad horizontal de nueva construcción o con sustitución de equipos de generación térmica por otros renovables, cada propietario aplica la deducción individualmente en el porcentaje que le corresponda en la comunidad de propietarios.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir en la cuota íntegra autonómica el 5 % de las cantidades satisfechas en el ejercicio»
* `cuantia.tope_por_unidad`: «con un límite de 280 euros por sujeto pasivo» -/
def instalacionesClimatizacionRenovables (c : Criterios := {}) : Ficha :=
  match c.limitePorDeclaracionEnTributacionConjunta with
  | true =>
    { cuantia := .porcentual { porcentajePB := 500, topePorUnidad := some (euros 280) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 500, topeIndividual := some (euros 280), topeConjunto := some (euros 280) } }

example : (instalacionesClimatizacionRenovables { limitePorDeclaracionEnTributacionConjunta := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 280 := by decide
example : instalacionesClimatizacionRenovables.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 560 := by decide
example : instalacionesClimatizacionRenovables.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 50 := by decide
example : instalacionesClimatizacionRenovables.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 560 := by decide
example : instalacionesClimatizacionRenovables.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : instalacionesClimatizacionRenovables.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 840 := by decide
example : instalacionesClimatizacionRenovables.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide

/-- [Galicia 5.Catorce] Rehabilitación de bienes inmuebles en centros históricos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble debe estar situado en un centro histórico de los que se determinen mediante orden.
* Las obras deben disponer de los permisos y autorizaciones administrativas correspondientes.
* Las obras deben tener por objeto principal la reconstrucción del inmueble mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas.
* El coste global de las operaciones de rehabilitación debe exceder del 25 % ciento del precio de adquisición, si esta se efectuó durante los dos años inmediatamente anteriores al comienzo de las obras, o, en otro caso, del valor de mercado del inmueble en el momento de dicho inicio.
* Del precio de adquisición o del valor de mercado del inmueble se descuenta la parte proporcional correspondiente al suelo; si no se conoce su valor, se calcula prorrateando el coste de adquisición satisfecho o el valor de mercado entre los valores catastrales del suelo y de la construcción de cada año.
* Debe acreditarse documentalmente la pertenencia del bien al centro histórico, con la justificación que establezca la orden que delimite los centros históricos.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 15 % de las cantidades invertidas en el ejercicio en la rehabilitación de inmuebles situados en los centros históricos»
* `cuantia.tope_individual`: «que mediante orden se determinen, con un límite de 9.000 euros»

Duda: No queda claro si el exceso del 25 % del coste global se mide en cada ejercicio o sobre el conjunto de la obra, ni cómo se reparte la deducción cuando la obra dura varios ejercicios.
Caso: Una obra que en 2024 supone el 10 % del valor del inmueble y en 2025 el 30 % adicional: no se sabe si en 2024 ya hay derecho a deducir lo invertido ese ejercicio.
Fuente: [Galicia 5.Catorce]. -/
def rehabilitacionCentrosHistoricos (c : Criterios := {}) : Ficha :=
  match c.atribucionTitularidadCotitulares, c.limiteRecaeSobreLaDeduccion with
  | true, true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) }
      seProrratea := true }
  | true, false =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
      seProrratea := true }
  | false, true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }
  | false, false =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }

example : (rehabilitacionCentrosHistoricos { atribucionTitularidadCotitulares := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : (rehabilitacionCentrosHistoricos { limiteRecaeSobreLaDeduccion := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : rehabilitacionCentrosHistoricos.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide

/-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] Inversión en empresas que desarrollan actividades agrarias.

Integración en la cuota autonómica: incompatible con `5.Nueve`, `5.Diez`, `5.Once`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las cantidades deben destinarse en el ejercicio a alguna de las inversiones de las letras a), b) y c): capital social o aportaciones a reservas de sociedades de fomento forestal y de gestión conjunta, entidades agrarias, cooperativas agrarias o de explotación comunitaria de la tierra con objeto exclusivo agrario y entidades de movilización o recuperación de tierras agrarias; préstamos y garantías personales a favor de esas entidades; y aportaciones de socios capitalistas a cuentas en participación cuyo partícipe gestor sea una de esas entidades.
* Las operaciones deben formalizarse en escritura pública, en la que se especifique la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación.
* Las inversiones deben mantenerse en el patrimonio del contribuyente durante un período mínimo de cinco años, computado desde el día siguiente a la formalización en escritura pública.
* En las operaciones de financiación, el plazo de vencimiento debe ser igual o superior a cinco años y no se puede amortizar más del 20 % anual del importe del principal.
* Durante esos cinco años deben mantenerse las garantías constituidas.
* El contribuyente puede formar parte del consejo de administración de la sociedad, pero no puede desempeñar funciones ejecutivas ni de dirección, ni mantener relación laboral con la entidad, durante diez años, salvo en sociedades laborales o sociedades cooperativas.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 20 % de las cantidades o, en caso de aportaciones no dinerarias, del valor de los bienes»
* `cuantia.tope_individual`: «con un límite conjunto de 20.000 euros»
* `cuantia.tope_conjunta`: «íntegra autonómica, y con un límite conjunto de 20.000 euros, el 20 % de las cantidades o, en caso de aportaciones no dinerarias,»

Duda: El texto no aclara a qué se refiere el «límite conjunto» ni a quién se imputa: si es un tope único del ejercicio que se reparte entre todas las inversiones de las letras a), b) y c), o si se aplica a cada contribuyente o a cada unidad familiar con derecho.
Caso: Un contribuyente que aporta 60.000 euros en capital social y 60.000 euros en préstamos a la misma entidad: si el tope es conjunto para todas las inversiones, deduce 20.000 euros; si fuera por operación, la cifra cambiaría. Y dos hermanos de unidades familiares distintas que invierten en la misma ampliación de capital: con la lectura por unidad familiar cada uno deduce hasta 20.000 euros; con un tope único compartido entre todos los partícipes de la operación, solo 20.000 euros entre ambos.
Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2].

Duda: No se fija base máxima de deducción ni tope expresado en porcentaje de la cuota íntegra autonómica; el único límite cuantitativo es el importe conjunto.
Caso: Una aportación de 150.000 euros con cuota íntegra autonómica de 5.000 euros: la deducción resultante (20 % = 30.000 euros) queda en 20.000 euros por el tope, y la parte no aplicada depende de la cuota líquida, extremo que el texto no regula.
Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]. -/
def inversionEmpresasActividadesAgrarias (c : Criterios := {}) : Ficha :=
  match c.alcanceLimiteConjuntoUnidadFamiliar with
  | true =>
    { cuantia := .porcentual { porcentajePB := 2000, topeConjunto := some (euros 20000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 20000) } }

example : (inversionEmpresasActividadesAgrarias { alcanceLimiteConjuntoUnidadFamiliar := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 200000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 200000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 20000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide

/-- [Galicia 5.Dieciséis] Subvenciones y ayudas por incendios forestales.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe de la subvención o ayuda pública.
* La subvención o ayuda debe proceder de la Administración general de la Comunidad Autónoma de Galicia.
* La subvención o ayuda debe ser una de las incluidas en el Decreto 76/2025, de 29 de agosto, de medidas urgentes de ayuda para la reparación de los daños causados por los incendios forestales.
* Los daños deben derivar de los incendios forestales que provocaron la activación del Peifoga en situación 2 acaecidos en Galicia en 2025.

Duda: El texto no aclara si el importe sobre el que se aplican los tipos medios es el de la subvención integrada en la base liquidable general o su importe íntegro tal como figura en la base imponible.
Caso: Subvención de 10.000 euros integrada en la base imponible general, con reducciones que dejan la base liquidable general en 9.000 euros: la deducción difiere según se apliquen los tipos medios a 10.000 o a 9.000.
Fuente: [Galicia 5.Dieciséis].

Duda: El texto no fija los periodos impositivos en los que se aplica la deducción, pese a referirse a incendios acaecidos en 2025 y a ayudas del Decreto 76/2025.
Caso: Subvención notificada en 2025 pero cobrada e integrada en la base imponible de 2026: el texto no permite saber si la deducción corresponde a 2025 o a 2026.
Fuente: [Galicia 5.Dieciséis]. -/
def subvencionesIncendiosForestales : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesIncendiosForestales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesIncendiosForestales.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesIncendiosForestales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesIncendiosForestales.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5] Obras de mejora de eficiencia energética en viviendas (15 % de la inversión).

Integración en la cuota autonómica: incompatible con `inversionInstalacionesClimatizacionAguasCalientesRenovables`, `adquisicionRehabilitacionViviendasAldeasModelo`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las obras deben ejecutarse en inmuebles de uso residencial vivienda y finalizarse en el ejercicio en que se aplica la deducción.
* Las obras deben disponer de los permisos, autorizaciones o títulos habilitantes correspondientes.
* Las obras deben mejorar el comportamiento energético de la edificación reduciendo la demanda energética, mejorando el rendimiento de las instalaciones térmicas o incorporando equipos que utilicen fuentes de energía renovable.
* Las obras deben tener por objeto principal subir una letra en la escala de calificación energética de emisiones de CO2 y en la escala de consumo de energía primaria no renovable.
* La base son las cantidades efectivamente satisfechas en las obras, pagadas mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo o ingreso en cuentas en entidades de crédito; no dan derecho las cantidades satisfechas en dinero de curso legal.
* Antes de que expire el plazo de presentación de la autoliquidación del periodo impositivo en que finalice la obra debe presentarse, a través de la plataforma electrónica del Registro de Eficiencia Energética de Edificios de Galicia, el certificado de eficiencia energética del edificio una vez ejecutadas las obras, inscrito en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.
* Debe presentarse también un informe firmado por un técnico competente que justifique el salto de letra conseguido con las mejoras, según el modelo del Registro.
* Deben presentarse la totalidad de las facturas de las obras y las relativas a la obtención del certificado de eficiencia energética, así como los justificantes de pago de esas facturas.
* En vivienda unifamiliar la documentación la aporta el sujeto pasivo; en edificios en régimen de propiedad horizontal la aporta el representante legal de la comunidad de propietarios, que además adjunta certificado de las aportaciones económicas de cada comunero.
* Debe constar en la declaración tributaria del sujeto pasivo el número de inscripción del certificado de eficiencia energética tras la reforma en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.
* La deducción es incompatible con la prevista por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables en la vivienda habitual y destinada exclusivamente al autoconsumo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 15 % de las cantidades totales invertidas.»
* `cuantia.base_maxima`: «La base de la deducción tendrá como límite 9.000 € por sujeto pasivo.»

Duda: El texto anuda la deducción al ejercicio en que se finaliza la obra, pero no aclara si la base son solo las cantidades satisfechas en ese ejercicio o todas las invertidas en la obra con independencia de la anualidad en que se pagaron.
Caso: Obra de 20.000 euros pagados 10.000 en 2025 y 10.000 en 2026, finalizada en 2026: con base de todas las cantidades la deducción de 2026 es 1.350 euros (15 % de 9.000); si solo cuentan los pagos de 2026, la base es 10.000 y la deducción 1.500 euros.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5].

Duda: El artículo solo declara la incompatibilidad con la deducción por climatización y/o agua caliente sanitaria con renovables; la guía de la AEAT añade la incompatibilidad con la deducción por adquisición y rehabilitación de viviendas en proyectos de aldeas modelo, extremo que no figura en este texto.
Caso: Contribuyente que instala climatización renovable y además ejecuta obras de eficiencia energética en la misma vivienda: según el artículo solo hay incompatibilidad por las instalaciones de climatización; según la guía también la hay si el gasto se imputa al proyecto de aldea modelo.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5].

Duda: El texto no precisa cómo se reparte el 15 % entre los cotitulares de una vivienda o entre los comuneros de un edificio en propiedad horizontal, aunque exige certificado de aportaciones de cada comunero.
Caso: Vivienda al 50 % entre dos contribuyentes con obra de 12.000 euros: no se dice si cada uno deduce 900 euros (15 % de su 50 % de la base de 9.000) o si uno solo aplica el límite íntegro de 9.000 euros.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.2] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5]. -/
def obrasMejoraEficienciaEnergetica (c : Criterios := {}) : Ficha :=
  match c.prorrateoBasePorTitularidad with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
      seProrratea := true }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }

example : (obrasMejoraEficienciaEnergetica { prorrateoBasePorTitularidad := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : obrasMejoraEficienciaEnergetica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide

/-- [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5] Honorarios del certificado de eficiencia energética y tasas de inscripción.

Integración en la cuota autonómica: incompatible con `inversionInstalacionesClimatizacionAguasCalientesRenovables`, `adquisicionRehabilitacionViviendasAldeasModelo`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se deduce el coste de los honorarios para la obtención del certificado que justifique el salto de letra en la calificación energética del inmueble; el texto no expresa un porcentaje, solo el límite único de 150 euros.
* Se deducen también las tasas relacionadas con la inscripción de ese certificado en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.
* El certificado debe acreditar el salto de letra en la calificación energética del inmueble, estar inscrito en el Registro y acompañarse de informe de técnico competente, facturas y justificantes de pago presentados antes de que expire el plazo de autoliquidación del periodo impositivo en que finalice la obra.
* Debe constar en la declaración el número de inscripción del certificado de eficiencia energética tras la reforma en el Registro de Certificados de Eficiencia Energética de Edificios de Galicia.
* En edificios en régimen de propiedad horizontal la documentación la aporta el representante legal de la comunidad de propietarios, que además adjunta certificado de las aportaciones económicas de cada comunero.
* La deducción es incompatible con la prevista por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables en la vivienda habitual y destinada exclusivamente al autoconsumo.

Cifras y su texto literal:
* `cuantia.por_unidad`: «con un límite único de 150 € que será prorrateado en función del porcentaje de titularidad de la vivienda.»
* `se_prorratea`: «con un límite único de 150 € que será prorrateado en función del porcentaje de titularidad de la vivienda.»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/obras-mejora-eficiencia-energetica-edificios-viviendas.html (consultado el 2026-12-10).

Duda: El texto no fija un porcentaje del coste de los honorarios y tasas: describe la deducción como el propio coste con un límite único de 150 euros, de modo que la ficha se formaliza como importe fijo de 150 euros por certificado e inscripción y no admite expresar que, si el coste es menor, la deducción se reduce a ese coste.
Caso: Honorarios de 100 euros y tasas de 20 euros en una vivienda de titular único: el texto permite deducir 120 euros (el coste satisfecho), mientras que una ficha de importe fijo de 150 euros por certificado daría 150 euros.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5].

Duda: El texto ordena prorratear el límite en función del porcentaje de titularidad, no por partes iguales entre los contribuyentes con derecho.
Caso: Dos cotitulares al 50 % con honorarios de 200 euros: cada uno deduce 75 euros (mitad de los 150 de límite único); con un reparto por partes iguales entre titulares al 90/10 el resultado difiere si uno de ellos no presenta declaración.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5].

Duda: El texto no aclara si el límite de 150 euros se pierde en la parte que corresponde a un cotitular que no aplica la deducción o si el titular que sí deduce puede absorberla.
Caso: Tres comuneros al 33,33 % con honorarios de 300 euros y solo uno de ellos presenta declaración: no se sabe si deduce 50 euros (su tercio del límite) o los 150 euros íntegros.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5].

Duda: El artículo solo declara la incompatibilidad con la deducción por climatización y/o agua caliente sanitaria con renovables; la guía de la AEAT añade la incompatibilidad con la deducción por adquisición y rehabilitación de viviendas en proyectos de aldeas modelo, extremo que no figura en este texto.
Caso: Comunidad de propietarios que ejecuta las obras de eficiencia energética y también obra de rehabilitación acogida a aldeas modelo: según el artículo no hay incompatibilidad expresa entre ambas; según la guía no pueden aplicarse sobre las mismas cantidades invertidas.
Fuente: [Galicia 5.Dieciocho.1] [Galicia 5.Dieciocho.3] [Galicia 5.Dieciocho.4] [Galicia 5.Dieciocho.5]. -/
def obrasMejoraEficienciaEnergeticaCertificadoHonorarios (c : Criterios := {}) : Ficha :=
  match c.limitePorCertificadoIndependiente with
  | true =>
    { cuantia := .fija (euros 150) none
      seProrratea := true }
  | false =>
    { cuantia := .fija (euros 150) (some (euros 150))
      seProrratea := true }

example : (obrasMejoraEficienciaEnergeticaCertificadoHonorarios { limitePorCertificadoIndependiente := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150 := by decide
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 300 := by decide
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 300 := by decide
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 450 := by decide
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/obras-mejora-eficiencia-energetica-edificios-viviendas.html, consultado el 2026-12-10): «si las obras se hacen en dos viviendas separadas para lo cual se requieren dos certificados con sus correspondientes inscripciones independientes en el correspo»
example : obrasMejoraEficienciaEnergeticaCertificadoHonorarios.importe { unidades := 2 } = euros 300 := by decide

/-- [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2] Deducción por ayudas y subvenciones recibidas por deportistas de alto nivel.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La subvención o ayuda pública debe proceder de la Administración general de la Comunidad Autónoma de Galicia o de las restantes entidades del sector público autonómico.
* La subvención o ayuda debe haberse obtenido para el desarrollo de la actividad deportiva.
* El contribuyente debe integrar el importe de la subvención o ayuda en la base imponible general.
* La actividad deportiva no puede generar rendimientos de actividades económicas.
* El contribuyente debe tener reconocida la condición de deportista de alto nivel según resolución del órgano superior de la Administración general de la Comunidad Autónoma con competencias en materia de deporte.

Duda: El texto no concreta qué tipos medios de gravamen deben aplicarse (estatal, autonómico o ambos) ni cómo se determina el importe de la subvención o ayuda en la base liquidable.
Caso: Una subvención de 10.000 euros integrada en la base imponible general con base liquidable distinta puede dar una deducción distinta según se aplique el tipo medio autonómico, el estatal o la media de ambos, y según se tome el importe íntegro de la subvención o su parte proporcional en la base liquidable.
Fuente: [Galicia 5.Diecinueve.1] [Galicia 5.Diecinueve.2]. -/
def subvencionesDeportistasAltoNivel : Ficha :=
  { cuantia := .tipoMedio none }

example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : subvencionesDeportistasAltoNivel.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Veinte.1] Adquisición o rehabilitación de vivienda habitual en aldeas modelo.

Integración en la cuota autonómica: grupo de exclusión mutua `aldeasModeloVivienda`; incompatible con `5.Trece`, `5.Dieciocho`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda debe situarse en terrenos integrados en proyectos de aldea modelo de conformidad con la Ley 11/2021, de 14 de mayo, de recuperación de la tierra agraria de Galicia.
* La vivienda debe estar destinada a residencia habitual del contribuyente que la adquiere o rehabilita.
* Solo se consideran obras de rehabilitación las que dispongan de los permisos y autorizaciones administrativas correspondientes.
* Solo se consideran obras de rehabilitación las que tengan por objeto principal la reconstrucción de la vivienda mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas, siempre que el coste global de las operaciones exceda del 25 % del precio de adquisición (si la adquisición se efectuó en los dos años inmediatamente anteriores al inicio de las obras) o, en otro caso, del 25 % del valor de mercado del inmueble en el momento de ese inicio, descontando del precio de adquisición o del valor de mercado la parte proporcional correspondiente al suelo (si no se conoce el valor del suelo, se prorratea el coste de adquisición o el valor de mercado entre los valores catastrales del suelo y de la construcción de cada año).
* La base de la deducción son las cantidades satisfechas para la adquisición o rehabilitación de la vivienda, incluidos los gastos originados a cargo del adquirente y, en el caso de financiación ajena, la amortización, los intereses, el coste de los instrumentos de cobertura del riesgo de tipo de interés variable de los préstamos hipotecarios regulados en el artículo décimo noveno de la Ley 36/2003, de 11 de noviembre, de medidas de reforma económica, y demás gastos derivados.
* El coste de los instrumentos de cobertura solo se incluye en la base cuando se trata de los regulados en el artículo décimo noveno de la Ley 36/2003, de 11 de noviembre, de medidas de reforma económica.
* Si se aplican instrumentos de cobertura del riesgo de tipo de interés variable de préstamos hipotecarios regulados en el artículo décimo noveno de la Ley 36/2003, los intereses satisfechos por el contribuyente se aminoran en las cantidades obtenidas por la aplicación del citado instrumento.
* La deducción es incompatible, para las mismas inversiones, con las deducciones por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables y por obras de mejora de eficiencia energética en edificios de viviendas o en viviendas unifamiliares.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Los contribuyentes podrán deducir en la cuota íntegra autonómica el 15 % de las cantidades satisfechas en el ejercicio para la adquisición o rehabilitación de viviendas»
* `cuantia.base_maxima`: «La base de esta deducción no podrá exceder de 9.000 euros anuales para el caso de construcciones destinadas a constituir la vivienda habitual de los contribuyentes.»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-rehabilitacion-viviendas-proyectos-aldeas-modelo.html (consultado el 2026-12-10).

Duda: El texto fija la base máxima en términos anuales pero no dice si debe prorratearse por días o meses cuando la adquisición o las obras no abarcan todo el año.
Caso: Vivienda adquirida el 1 de diciembre por 9.000 euros: el texto no aclara si la base es 9.000 euros o su parte proporcional a un mes.
Fuente: [Galicia 5.Veinte.1]. -/
def aldeasModeloViviendaHabitual (c : Criterios := {}) : Ficha :=
  match c.limiteBasePorViviendaOPorContribuyente with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 9000) } }

example : (aldeasModeloViviendaHabitual { limiteBasePorViviendaOPorContribuyente := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 9000 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : aldeasModeloViviendaHabitual.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-rehabilitacion-viviendas-proyectos-aldeas-modelo.html, consultado el 2026-12-10): «Para el caso de construcciones destinadas a constituir la vivienda habitual de los contribuyentes, la base de esta deducción no podrá exceder de 9.000 euros anu»
example : aldeasModeloViviendaHabitual.importe { gasto := euros 12000, baseImponible := euros 30000 } = euros 1350 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-rehabilitacion-viviendas-proyectos-aldeas-modelo.html, consultado el 2026-12-10): «El 15 por 100 de las cantidades satisfechas en el ejercicio para la adquisición o rehabilitación de viviendas.»
example : aldeasModeloViviendaHabitual.importe { gasto := euros 18000, baseImponible := euros 45000, cotitulares := 2, conjunta := true, compartida := true } = euros 1350 := by decide

/-- [Galicia 5.Veinte.1] Adquisición o rehabilitación de otras viviendas en aldeas modelo.

Integración en la cuota autonómica: grupo de exclusión mutua `aldeasModeloVivienda`; incompatible con `5.Trece`, `5.Dieciocho`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La vivienda debe situarse en terrenos integrados en proyectos de aldea modelo de conformidad con la Ley 11/2021, de 14 de mayo, de recuperación de la tierra agraria de Galicia.
* La vivienda debe estar destinada a residencia del contribuyente que la adquiere o rehabilita con carácter esporádico, es decir, no destinada a constituir su vivienda habitual.
* Solo se consideran obras de rehabilitación las que dispongan de los permisos y autorizaciones administrativas correspondientes.
* Solo se consideran obras de rehabilitación las que tengan por objeto principal la reconstrucción de la vivienda mediante la consolidación y el tratamiento de las estructuras, fachadas o cubiertas y otras obras análogas, siempre que el coste global de las operaciones exceda del 25 % del precio de adquisición (si la adquisición se efectuó en los dos años inmediatamente anteriores al inicio de las obras) o, en otro caso, del 25 % del valor de mercado del inmueble en el momento de ese inicio, descontando del precio de adquisición o del valor de mercado la parte proporcional correspondiente al suelo (si no se conoce el valor del suelo, se prorratea el coste de adquisición o el valor de mercado entre los valores catastrales del suelo y de la construcción de cada año).
* La base de la deducción son las cantidades satisfechas para la adquisición o rehabilitación de la vivienda, incluidos los gastos originados a cargo del adquirente y, en el caso de financiación ajena, la amortización, los intereses, el coste de los instrumentos de cobertura del riesgo de tipo de interés variable de los préstamos hipotecarios regulados en el artículo décimo noveno de la Ley 36/2003, de 11 de noviembre, de medidas de reforma económica, y demás gastos derivados.
* El coste de los instrumentos de cobertura solo se incluye en la base cuando se trata de los regulados en el artículo décimo noveno de la Ley 36/2003, de 11 de noviembre, de medidas de reforma económica.
* Si se aplican instrumentos de cobertura del riesgo de tipo de interés variable de préstamos hipotecarios regulados en el artículo décimo noveno de la Ley 36/2003, los intereses satisfechos por el contribuyente se aminoran en las cantidades obtenidas por la aplicación del citado instrumento.
* La deducción es incompatible, para las mismas inversiones, con las deducciones por inversión en instalaciones de climatización y/o agua caliente sanitaria que empleen energías renovables y por obras de mejora de eficiencia energética en edificios de viviendas o en viviendas unifamiliares.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Los contribuyentes podrán deducir en la cuota íntegra autonómica el 15 % de las cantidades satisfechas en el ejercicio para la adquisición o rehabilitación de viviendas»
* `cuantia.base_maxima`: «En otro caso, la base de la deducción no podrá exceder de 4.500 euros anuales.»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-rehabilitacion-viviendas-proyectos-aldeas-modelo.html (consultado el 2026-12-10).

Duda: El texto no aclara si el límite de base de 4.500 euros anuales es por vivienda o por contribuyente cuando la vivienda se adquiere por varios contribuyentes o en tributación conjunta.
Caso: Dos hermanos que adquieren una vivienda no habitual en una aldea modelo con 8.000 euros satisfechos en el ejercicio: no se sabe si la base máxima es 4.500 euros en total o 4.500 euros para cada uno.
Fuente: [Galicia 5.Veinte.1]. -/
def aldeasModeloOtrasViviendas (c : Criterios := {}) : Ficha :=
  match c.limiteViviendaHabitualParteDelPeriodo with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 4500) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) } }

example : (aldeasModeloOtrasViviendas { limiteViviendaHabitualParteDelPeriodo := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : aldeasModeloOtrasViviendas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 675 := by decide
example : aldeasModeloOtrasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : aldeasModeloOtrasViviendas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 675 := by decide
example : aldeasModeloOtrasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : aldeasModeloOtrasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-rehabilitacion-viviendas-proyectos-aldeas-modelo.html, consultado el 2026-12-10): «En otro caso, la base de la deducción no podrá exceder de 4.500 euros anuales, tanto en tributación individual como en conjunta.»
example : aldeasModeloOtrasViviendas.importe { gasto := euros 6000, baseImponible := euros 30000 } = euros 675 := by decide

/-- [Galicia 5.Veintiuno] Inversión en acciones o participaciones de entidades con proyectos de especial interés público, social o económico.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Las acciones o participaciones sociales deben adquirirse a consecuencia de acuerdos de constitución de sociedades o de ampliación de capital.
* La entidad debe tener por objeto social exclusivo la realización de proyectos declarados de especial interés público, social o económico a los que se refieren los artículos 17 y 20 de la Ley 2/2024, de 7 de noviembre.
* Las cantidades deben invertirse durante el ejercicio.
* La base máxima de 10.000 euros se aplica para cada entidad, con independencia de que la inversión se realice en uno o en varios periodos impositivos.
* La deducción es incompatible con cualquier otra prevista en este artículo que resulte de aplicación por la misma inversión en capital.

Cifras y su texto literal:
* `cuantia.porcentaje`: «Los contribuyentes podrán deducir en la cuota íntegra autonómica el 20 % de las cantidades invertidas durante el ejercicio»
* `base_maxima_por_unidad`: «se aplicará sobre una base máxima de 10.000 euros para cada entidad, con independencia de que la inversión se realice en uno o en varios periodos impositivos»

Duda: El texto declara la incompatibilidad con «cualquier otra prevista en este artículo» por la misma inversión en capital, pero no identifica qué deducciones son.
Caso: Un contribuyente que aplica esta deducción y otra deducción del mismo artículo por la misma inversión en capital no puede saber, solo con este texto, cuál debe descartar.
Fuente: [Galicia 5.Veintiuno].

Duda: El texto no aclara cómo se computa el límite de 10.000 euros por entidad cuando la inversión se reparte entre varios periodos impositivos, ni si el exceso de un ejercicio puede trasladarse a otro.
Caso: Inversión de 6.000 euros en la entidad A en 2024 y otros 6.000 en 2025: el texto solo permite deducir 10.000 en total, pero no dice si los 2.000 sobrantes se pierden en 2025 o quedan para 2026.
Fuente: [Galicia 5.Veintiuno].

Duda: No se precisa qué integra la «cantidad invertida» (por ejemplo, si incluye la prima de asunción de las participaciones).
Caso: Suscripción de participaciones por 8.000 euros de valor nominal más 3.000 de prima: según se compute una u otra cifra, la base puede o no superar el máximo por entidad.
Fuente: [Galicia 5.Veintiuno]. -/
def inversionAccionesProyectosInteresPublico : Ficha :=
  { cuantia := .porcentual { porcentajePB := 2000 }
    baseMaximaPorUnidad := some (euros 10000) }

example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4000 := by decide
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 200 := by decide
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 10100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2000 := by decide
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 20100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4000 := by decide
example : inversionAccionesProyectosInteresPublico.importe { gasto := euros 30100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 6000 := by decide

/-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7] Adecuación de inmueble vacío para arrendamiento como vivienda.

Integración en la cuota autonómica: arrastre de exceso en los 2 ejercicios siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble debe estar radicado en Galicia y destinarse al arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos.
* El bien inmueble debe haber estado vacío durante al menos un año anterior al inicio de las obras, entendiéndose vacío cuando no esté habitado, arrendado, en uso ni afecto a actividades económicas.
* Las obras deben concluir en el plazo máximo de dos años, acreditándose la fecha de finalización con la fecha de la factura expedida por las obras.
* El bien inmueble debe estar arrendado en un plazo máximo de seis meses desde la fecha de finalización de las obras.
* El valor del bien inmueble no puede superar 250.000 euros, tomándose el valor de referencia catastral y, si no existe o no puede certificarse, el valor de mercado.
* La persona arrendataria no puede ser el cónyuge ni un pariente por consanguinidad o afinidad hasta el tercer grado inclusive del contribuyente.
* El contribuyente debe declarar el número de identificación fiscal de las personas prestadoras de los servicios y el importe total satisfecho a cada una de ellas.
* El contribuyente puede ser propietario de un máximo de tres viviendas destinables al arrendamiento, excluidos garajes y trasteros y sin contar su vivienda habitual.
* Las cantidades deben estar justificadas con factura que cumpla el Reglamento de obligaciones de facturación aprobado por el Real decreto 1619/2012, y la factura debe conservarse durante el plazo de prescripción.
* No se pierde el derecho a la deducción si el arrendamiento dura menos de tres años, siempre que la vivienda pase a situación de expectativa de alquiler y se formalice un nuevo contrato en el plazo máximo de seis meses desde la finalización del anterior, sumando ambos periodos al menos tres años.
* Los gastos deben ser obras de reparación y conservación y demás gastos necesarios para que el inmueble esté en condiciones de ser arrendado, incluidos el certificado de eficiencia energética y la formalización del contrato, satisfechos en el periodo impositivo en que se constituya el arrendamiento.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas por las obras de reparación y conservación»
* `cuantia.base_maxima`: «La base máxima de esta deducción ascenderá a 9.000 euros por vivienda»
* `base_maxima_por_unidad`: «La base máxima anual de esta deducción será de 3.000 euros por vivienda»
* `arrastre_ejercicios`: «Las cantidades satisfechas no deducidas por exceder la base este máximo podrán deducirse con el mismo límite en los dos ejercicios siguientes»
* `reparto_ejercicios`: «en el periodo impositivo en que se constituya el arrendamiento»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-derivados-adecuacion-inmueble-vacio-vivienda.html (consultado el 2026-12-10).

Duda: El texto no dice cómo se reparte la base máxima por vivienda entre varios titulares que satisfacen las obras.
Caso: Dos copropietarios que pagan 9.000 euros de obras: la ficha no aclara si cada uno deduce sobre 4.500 euros o si uno solo aplica los 9.000 euros.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7].

Duda: El apartado 3 permite arrastrar dos ejercicios el exceso de base anual y el apartado 7 permite arrastrar cuatro el exceso por insuficiencia de cuota autonómica, sin aclarar cómo conviven ambos plazos.
Caso: Exceso de 1.000 euros sobre la base anual y cuota autonómica insuficiente: la ficha solo recoge el arrastre de dos ejercicios.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7].

Duda: El texto no aclara si los 9.000 euros de base máxima se agotan con las obras de un año o se refieren al conjunto de obras de la vivienda.
Caso: Obras de 5.000 euros en un año y 6.000 euros en el siguiente: no se sabe si la base del segundo año queda limitada a 4.000 euros por la base máxima total.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7]. -/
def adecuacionInmuebleVacioAlquiler : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
    seProrratea := true
    baseMaximaPorUnidad := some (euros 3000) }

example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 3100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 6100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 9100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1350 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-derivados-adecuacion-inmueble-vacio-vivienda.html, consultado el 2026-12-10): «La base máxima anual de la deducción ascenderá a 3.000 euros por vivienda, tanto en tributación individual como en tributación conjunta.»
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 3000, baseImponible := euros 45000 } = euros 450 := by decide

/-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.5] Adecuación de varias viviendas vacías para arrendamiento (dos o tres viviendas).

Integración en la cuota autonómica: grupo de exclusión mutua `adecuacionInmuebleVacioAlquiler`; arrastre de exceso en los 4 ejercicios siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La deducción se aplica a cada vivienda con la base máxima de 9.000 euros por vivienda del apartado 2.
* Cuando convivan en el tiempo dos o tres viviendas acogidas a esta deducción, la base máxima total anual a la que se aplica el porcentaje se eleva a 6.000 euros.
* Se aplican los mismos requisitos del apartado 4 y la regla del apartado 6 sobre arrendamientos de duración inferior a tres años.
* Los gastos deben ser obras de reparación y conservación y demás gastos necesarios, incluidos el certificado de eficiencia energética y la formalización del contrato, satisfechos en el periodo impositivo en que se constituya cada arrendamiento.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas por las obras de reparación y conservación»
* `cuantia.base_maxima`: «La base máxima de esta deducción ascenderá a 9.000 euros por vivienda»
* `arrastre_ejercicios`: «las cantidades satisfechas no deducidas por exceder este importe se podrán deducir con el mismo límite en los cuatro ejercicios siguientes»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-derivados-adecuacion-inmueble-vacio-vivienda.html (consultado el 2026-12-10).

Duda: La base máxima total anual de 6.000 euros del apartado 5 no tiene campo propio en la ficha: convive con la base máxima de 9.000 euros por vivienda, que el texto no eleva.
Caso: Tres viviendas con 9.000 euros de obras cada una: la base anual aplicable es 6.000 euros, pero la ficha solo refleja 9.000 euros por vivienda.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.5].

Duda: El texto no aclara si el límite conjunto de 6.000 euros anuales sustituye la base máxima anual de 3.000 euros por vivienda del apartado 3 o si cada vivienda conserva además ese límite.
Caso: Dos viviendas con 2.000 euros de obras cada una: con el límite conjunto caben 4.000 euros, y con el límite de 3.000 por vivienda también, pero con tres viviendas de 2.500 euros el resultado difiere según el criterio.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.5].

Duda: El texto no precisa qué ocurre si en el mismo año conviven dos viviendas y en el siguiente tres, ni cómo se recalcula el límite anual.
Caso: Dos viviendas en 2024 y tres en 2025: la ficha no determina si el límite de 6.000 euros se aplica igual en ambos ejercicios.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.5]. -/
def adecuacionInmuebleVacioAlquilerVariasViviendas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
    seProrratea := true }

example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-derivados-adecuacion-inmueble-vacio-vivienda.html, consultado el 2026-12-10): «En el caso de que convivan en el tiempo la deducción prevista para 2 o para 3 viviendas, la base máxima total anual ascenderá a 6.000 euros»
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 6000, unidades := 3 } = euros 900 := by decide

/-- [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] [Galicia 5.Veintitrés.4] [Galicia 5.Veintitrés.5] Deducción por el arrendamiento de viviendas vacías.

Integración en la cuota autonómica: arrastre de exceso en los 4 ejercicios siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser propietario o usufructuario de la vivienda vacía que pone en arrendamiento.
* El inmueble debe estar radicado en Galicia y destinarse al arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos.
* El bien inmueble debe haber estado vacío durante al menos un año anterior a la formalización del contrato de arrendamiento de vivienda; se entiende vacío cuando no está habitado, arrendado, en uso ni afecto a actividades económicas.
* El precio mensual del alquiler de la vivienda, incluidos sus anexos, no puede superar los 700 euros.
* El arrendatario no puede ser el cónyuge ni un pariente, por consanguinidad o por afinidad, hasta el tercer grado inclusive, del contribuyente.
* El contribuyente debe ser propietario o usufructuario de un máximo de tres viviendas destinables al arrendamiento, con independencia de donde estén radicadas, excluidos garajes y trasteros y sin tener en cuenta su vivienda habitual.
* No se pierde el derecho a la deducción aunque el contrato dure menos de tres años si el inmueble pasa a situación de expectativa de alquiler y vuelve a ser objeto de un nuevo contrato de arrendamiento de vivienda dentro de los seis meses siguientes a la finalización del anterior y la suma de los períodos de duración de ambos contratos es igual o superior a tres años.
* Para aplicar en ejercicios siguientes la cantidad no deducida, la vivienda debe continuar arrendada durante ese período con los mismos requisitos del apartado 3, a excepción de haber estado vacía un año antes.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrán deducir 500 euros por vivienda de la cuota íntegra autonómica del primer período impositivo en que pongan en arrendamiento la vivienda»
* `arrastre_ejercicios`: «podrá deducirse la cantidad no deducida en los cuatro ejercicios siguientes hasta su agotamiento»

Duda: El apartado 2 ordena prorratear el importe «en función del porcentaje de participación en la propiedad del inmueble», pero el apartado 1 admite como beneficiarios tanto a propietarios como a usufructuarios y el texto no precisa cómo se calcula ese porcentaje cuando el derecho del contribuyente es un usufructo y no una cuota de propiedad.
Caso: Un contribuyente usufructuario de una vivienda vacía sin cuota de propiedad: si el prorrateo se hace solo sobre la propiedad el resultado es 0 euros y la deducción no se aplica a quien el apartado 1 declara beneficiario; si se hace sobre el porcentaje de usufructo, deduce los 500 euros.
Fuente: [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] [Galicia 5.Veintitrés.4] [Galicia 5.Veintitrés.5]. -/
def arrendamientoViviendasVacias : Ficha :=
  { cuantia := .fija (euros 500) none
    seProrratea := true }

example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide

/-- [Galicia 5.Veinticuatro] Ayudas y subvenciones a personas con diagnóstico de ELA o sus fenotipos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe correspondiente a la subvención o ayuda pública.
* La subvención o cualquier otra ayuda pública debe estar destinada a personas con diagnóstico de esclerosis lateral amiotrófica o con sus fenotipos.
* La ayuda debe ser pública.

Duda: El texto no aclara si el diagnóstico de esclerosis lateral amiotrófica debe ser el del contribuyente o basta con que sea el de la persona destinataria de la ayuda.
Caso: Un contribuyente sin diagnóstico que integra en su base imponible general una subvención percibida por un hijo con ELA: el texto no permite decidir si puede deducir.
Fuente: [Galicia 5.Veinticuatro].

Duda: El texto dice «los tipos medios de gravamen» en plural y no precisa si son los autonómicos, los estatales o ambos, ni fija tope alguno a la deducción.
Caso: Una subvención de 10.000 euros integrada en la base imponible general: según se aplique solo el tipo medio autonómico o también el estatal, el importe deducido difiere.
Fuente: [Galicia 5.Veinticuatro]. -/
def ayudasEsclerosisLateralAmiotrofica (c : Criterios := {}) : Ficha :=
  match c.ejercicioDeLaDeduccion with
  | true =>
    { cuantia := .tipoMedio none
      seProrratea := true }
  | false =>
    { cuantia := .tipoMedio none }

example : (ayudasEsclerosisLateralAmiotrofica { ejercicioDeLaDeduccion := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : ayudasEsclerosisLateralAmiotrofica.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide

/-- [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6] Adquisición de libros de texto y material escolar.

Integración en la cuota autonómica: incompatible con `5.Veinticinco.5`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los libros de texto han de estar editados para educación primaria, educación secundaria obligatoria o educación especial, y el material escolar ha de corresponder a dichos niveles educativos.
* Los descendientes deben estar matriculados en centros docentes sostenidos con fondos públicos.
* Solo se tienen en cuenta los descendientes que den derecho a la aplicación del mínimo por descendientes de la normativa estatal, salvo que el pago de las facturas justificativas lo realice la persona progenitora que no tenga derecho a aplicar ese mínimo.
* El gasto debe justificarse con factura detallada de los bienes adquiridos y con justificantes del pago efectuado mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo, ingreso en cuenta en entidades de crédito o plataformas de servicios de pago electrónicos instantáneos autorizadas en España.
* No dan derecho a la deducción las cantidades satisfechas mediante entregas de dinero de curso legal.
* No haber percibido en el periodo impositivo becas o ayudas públicas que cubran la adquisición de esos libros de texto y material escolar referidas al mismo curso escolar, en particular la participación en el fondo solidario de libros de texto y las ayudas para su adquisición de la consejería competente en materia de educación.
* Si más de un contribuyente tiene derecho a la deducción, se aplican las reglas de prorrateo, convivencia y demás límites de la normativa estatal del impuesto sobre la renta de las personas físicas.
* Los miembros de la unidad familiar que acrediten discapacidad igual o superior al 33 % o pensión de la Seguridad Social por incapacidad permanente en los grados de total, absoluta o gran invalidez, o la equivalente de clases pasivas, computan por dos a efectos del número de miembros computables de la renta per cápita.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 15 % de las cantidades satisfechas en el periodo impositivo»
* `cuantia.tope_por_unidad`: «La deducción tendrá como límite 105 euros por descendiente matriculado.»
* `limite_renta.individual`: «se exigirá que la renta per cápita de la unidad familiar sea igual o inferior a 30.000 euros»

Duda: El apartado 5 declara la deducción incompatible con cualquier beca o ayuda pública del mismo curso escolar, pero no con otra deducción de esta norma: la referencia en incompatible_con apunta al propio apartado 5 y el sistema debe cruzar la percepción de la beca o ayuda como dato externo.
Caso: Beneficiario del fondo solidario de libros de texto del mismo curso: sin ese cruce se practicaría una deducción indebida de hasta 105 euros por descendiente.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El texto no fija límite de renta distinto para tributación conjunta ni aclara si la renta per cápita se calcula igual en conjunta.
Caso: Unidad familiar de dos progenitores que tributan conjuntamente con dos hijos: el número de miembros computables y la renta de la unidad del ejercicio anterior determinan si se supera el umbral de 30.000 euros, y la ficha aplica el mismo umbral sin distinguir.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6]. -/
def librosDeTextoYMaterialEscolar (c : Criterios := {}) : Ficha :=
  match c.prorrateoPorPartesIguales with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 105) }
      limite := { individual := some (euros 30000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 105) }
      limite := { individual := some (euros 30000) }
      seProrratea := true }

example : (librosDeTextoYMaterialEscolar { prorrateoPorPartesIguales := false }).importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 52 50 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 210 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 315 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := eurosConCentimos 30000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 105 := by decide

/-- [Galicia 5.Veintiséis] Ayudas a personas afectadas por la talidomida.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe integrar en la base imponible general el importe correspondiente a la ayuda pública destinada a las personas afectadas por la talidomida en España durante el periodo 1950-1985.
* La ayuda debe ser la destinada a las personas afectadas por la talidomida en España durante el periodo 1950-1985.
* La deducción consiste en aplicar los tipos medios de gravamen al importe de la ayuda pública integrado en la base liquidable.

Duda: El texto no identifica qué «tipos medios de gravamen» deben aplicarse (autonómicos, estatal o el tipo medio general), ni si se refiere al tipo medio o al tipo mediano.
Caso: Un contribuyente con base liquidable general de 40.000 euros que integra una ayuda de 10.000 euros obtendría una deducción distinta según se aplique el tipo medio autonómico o el tipo medio estatal.
Fuente: [Galicia 5.Veintiséis].

Duda: La nota de vigencia indica que el apartado surte efectos desde el 1 de enero de 2023, pero el texto del artículo no delimita los periodos impositivos a los que se aplica la deducción.
Caso: Un contribuyente que integró la ayuda en la base imponible general en 2022 no sabría, con solo el texto del artículo, si puede aplicar la deducción.
Fuente: [Galicia 5.Veintiséis]. -/
def talidomida (c : Criterios := {}) : Ficha :=
  match c.ayudasDeEjerciciosAnterioresNoDeducidas with
  | true =>
    { cuantia := .tipoMedio none }
  | false =>
    { cuantia := .tipoMedio none
      repartoEnEjercicios := 2 }

example : (talidomida { ayudasDeEjerciciosAnterioresNoDeducidas := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 75 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : talidomida.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : talidomida.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- Variantes excluyentes del grupo `nacimientoAdopcionImportePeriodoNacimientoRentaAlta`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def nacimientoAdopcionImportePeriodoNacimientoRentaAltaVariantes : List Ficha := [nacimientoOAdopcionHijosRentaAlta, nacimientoOAdopcionHijosRentaAltaPartoMultiple]

/-- Variantes excluyentes del grupo `nacimientoAdopcionImportePeriodoNacimientoRentaBaja`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def nacimientoAdopcionImportePeriodoNacimientoRentaBajaVariantes : List Ficha := [nacimientoOAdopcionHijosRentaBaja, nacimientoOAdopcionSegundoHijoRentaBaja, nacimientoOAdopcionTercerHijoRentaBaja]

/-- Variantes excluyentes del grupo `nacimientoAdopcionImporteDosEjerciciosSiguientesRentaBaja`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def nacimientoAdopcionImporteDosEjerciciosSiguientesRentaBajaVariantes : List Ficha := [nacimientoOAdopcionDosEjerciciosSiguientesRentaBaja, nacimientoOAdopcionDosEjerciciosSiguientesSegundoHijo, nacimientoOAdopcionDosEjerciciosSiguientesTercerHijo]

/-- Variantes excluyentes del grupo `familiasNumerosas`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def familiasNumerosasVariantes : List Ficha := [familiaNumerosaHastaDosHijos, familiaNumerosaEspecialHastaDosHijos, familiaNumerosaRestoCasos]

/-- Variantes excluyentes del grupo `cuidadoHijosMenores`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def cuidadoHijosMenoresVariantes : List Ficha := [cuidadoHijosMenores, cuidadoHijosMenoresDosOMasHijos]

/-- Variantes excluyentes del grupo `alquilerViviendaHabitual`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def alquilerViviendaHabitualVariantes : List Ficha := [alquilerViviendaHabitual, alquilerViviendaHabitualDosOMasHijosMenores]

/-- Variantes excluyentes del grupo `inversionEntidadesNuevas`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def inversionEntidadesNuevasVariantes : List Ficha := [inversionEntidadesNuevas, inversionEntidadesNuevasIncrementada, inversionEntidadesNuevasRecienteCreacion, inversionEntidadesInnovadoras]

/-- Variantes excluyentes del grupo `aldeasModeloVivienda`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def aldeasModeloViviendaVariantes : List Ficha := [aldeasModeloViviendaHabitual, aldeasModeloOtrasViviendas]

/-- Variantes excluyentes del grupo `adecuacionInmuebleVacioAlquiler`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def adecuacionInmuebleVacioAlquilerVariantes : List Ficha := [adecuacionInmuebleVacioAlquiler, adecuacionInmuebleVacioAlquilerVariasViviendas]

end LeyEspanola.Territorial.Fichas.Galicia
