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

Formalizado: 41 deducciones, cada una como `Ficha` de
`LeyEspanola.Territorial.FichaDeduccion`, con 371 casos comprobados por el kernel
(23 de ellos ejemplos numéricos oficiales del Manual práctico de la AEAT).

Simplificaciones: las de `LeyEspanola.Territorial.FichaDeduccion` (los requisitos que no son cifras se
dan por acreditados con `Situacion.requisitos`; cada ficha los enumera).
Caso: con `requisitos := false` cualquier deducción de este módulo vale 0 €.
Fuente: [Ley22/2009 46.1.c)].

Pendientes de formalización a mano (no caben en la plantilla; ver
`pipeline/informes/galicia-manual.md`):
* [Galicia 5.Nueve] `inversionEntidadesInnovadorasArt5Nueve`: La cuantía de esta variante es la del apartado 1 más un incremento del 15 % adicional del apartado 2, es decir un 45 % que el texto no formula en ningún momento como cifra única: la regla 1 no permite sumar dos porcentajes con topes distintos ni usar `incrementos`, porque la circunstancia que lo activa (pyme innovadora, iniciativa de empleo de base tecnológica o sociedad participada por universidades u organismos de investigación) no es ninguno de los datos comprobables (edad, grado de discapacidad, hijos, habitantes del municipio, familia numerosa o monoparental) y el incremento es en puntos porcentuales, no un aumento relativo. Se recoge el 30 % y el límite de 9.000 euros, sin formalizar el 15 % adicional.

No formalizado:
- [Galicia 5.Tres.4] no formalizado: es una cláusula de incompatibilidad entre las deducciones del apartado, sin cuantía ni límite propios; se refleja en grupo_exclusion, en incompatible_con y en los requisitos de cada ficha.
- [Galicia 5.Nueve.3] no formalizado: el texto de esta unidad no contiene un apartado 3.
- [Galicia 5.Nueve.4] no formalizado: el texto de esta unidad no contiene un apartado 4.
- [Galicia 5.Once.3] no formalizado: Solo establece la pérdida del beneficio fiscal por incumplimiento de los requisitos, sin contener una regla de cuantía, base o límite comprobable.
- [Galicia 5.Diecisiete] no formalizado: El apartado está suprimido: el texto oficial solo dice «Diecisiete. (Suprimido)», sin hecho imponible, cuantía, límite de renta ni condiciones, por lo que no hay regla comprobable que formalizar.
- [Galicia 5.Veinte.2] no formalizado: Solo define qué obras tienen la consideración de rehabilitación (permisos y autorizaciones administrativas y coste global superior al 25 % del precio de adquisición o del valor de mercado, descontando el suelo) y declara la incompatibilidad con los números trece y dieciocho; no fija cuantía ni límite de renta, por lo que sus exigencias se recogen como requisitos de las dos fichas, sin regla de cálculo propia.
-/

namespace LeyEspanola.Territorial.Fichas.Galicia

open LeyEspanola.IRPF
open LeyEspanola.Territorial.FichaDeduccion
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (eurosConCentimos)

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. Las propone el contraste con el Manual de la AEAT o el árbitro del pipeline a partir de las dudas de cada ficha, y se aceptan solo si la lectura alternativa usa cifras del texto y cambia el importe. -/
structure Criterios where
  /-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `nacimientoOAdopcionHijosRentaAlta`: La ley no dice si el 20 % por residir en municipio pequeño y la duplicación por discapacidad del apartado 4 se acumulan sobre la misma cuantía o si una absorbe a la otra. `true` = Se acumulan: la guía incrementa primero las cuantías un 20 % y después las duplica, de modo que 300 euros pasan a 720 euros. (la de la AEAT) (adoptada por defecto); `false` = La duplicación se aplica sobre la cuantía legal sin el incremento del 20 %, porque el apartado 4 duplica «las cuantías fijadas por esta deducción», de modo que el importe es de 600 euros.
  Caso: Hijo con discapacidad del 33 % en municipio de 3.000 habitantes, base imponible total menos mínimos de 25.000 euros: 720 euros con la guía (300 x 2 x 1,2) y 600 euros con la otra lectura.
  Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]; AEAT, Manual práctico de Renta 2025, «Las cuantías fijadas para esta deducción en los puntos anteriores se duplicarán en caso de que el nacido o adoptado tenga reconocido un grado de discapacidad ig» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10). -/
  acumulacionIncrementoYDuplicacion : Bool := true
  /-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `nacimientoOAdopcionHijosRentaAlta`: El texto ordena el reparto por partes iguales solo cuando los hijos conviven con ambos progenitores y no dice qué ocurre si la convivencia con ambos cesa antes del devengo. `true` = Basta que el hijo haya convivido con ambos progenitores para repartir la deducción al 50 % entre los dos. (adoptada por defecto); `false` = El reparto presupone la convivencia con ambos progenitores en la fecha de devengo, por lo que si solo convive con uno, ese progenitor deduce el importe íntegro.
  Caso: Un hijo que convive con ambos progenitores hasta septiembre y solo con la madre después: con la ficha la madre deduce 150 euros (la mitad de 300) y con la otra lectura 300.
  Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
  repartoEnConvivenciaParcial : Bool := true
  /-- [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] `nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta`: La ley sitúa el incremento del 20 % dentro del apartado 1 (periodo del nacimiento) y no dice si alcanza también a las cuantías del apartado 2 para los dos ejercicios siguientes. `true` = El 20 % se aplica también en los dos ejercicios siguientes, porque la guía lo enuncia sobre «las cuantías anteriores» después de las dos tablas de importes. (la de la AEAT) (adoptada por defecto); `false` = El 20 % solo se aplica en el periodo impositivo del nacimiento o adopción, porque la ley lo encierra en el apartado 1 y el apartado 2 fija sus propias cuantías y límites.
  Caso: Hijo nacido en 2024, municipio de 3.000 habitantes; en 2025 la base imponible total menos mínimos es de 25.000 euros: 360 euros con la guía (300 + 20 %) y 300 euros con la otra lectura.
  Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]; AEAT, Manual práctico de Renta 2025, «Las cuantías anteriores se incrementarán en un 20 por 100 para los contribuyentes residentes en municipios de menos de 5.000 habitantes y en los resultantes de » (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10). -/
  incrementoMunicipioEjerciciosSiguientes : Bool := true
  /-- [Galicia 5.Tres.2] [Galicia 5.Tres.3] `familiaNumerosaRestoCasos`: El «incremento adicional» de 250 euros por hijo del resto de casos, ¿se suma a una cuantía inicial de 250 o de 400 euros o es la única cuantía del supuesto, calculada por cada hijo? `true` = Es la única cuantía del supuesto: 250 euros por cada hijo, o 500 con discapacidad, sin cuantía base previa. (la de la AEAT) (adoptada por defecto); `false` = Hay una cuantía base de 250 euros a la que se añade el incremento de 250 por cada hijo.
  Caso: Familia numerosa con tres hijos y sin discapacidad: la guía da 750 euros (250 por 3); la otra lectura da 1.000 euros (250 de base más 250 por 3).
  Fuente: [Galicia 5.Tres.2] [Galicia 5.Tres.3]; AEAT, Manual práctico de Renta 2025, «Incremento adicional de 500 euros por cada hijo/a en el resto de los casos.» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/familia-numerosa.html, consultado el 2026-12-10). -/
  incrementoPorHijoSinCuantiaBase : Bool := true
  /-- [Galicia 5.Cinco] `cuidadoHijosMenoresDosOMasHijos`: La ley eleva el tope a 600 euros «si tienen dos o más hijos» sin decir si esos hijos son solo los de tres o menos años o todos los hijos, incluidos los mayores. `true` = Solo computan los hijos de tres o menos años a la fecha de devengo, tanto para generar el derecho como para el tope incrementado. (la de la AEAT) (adoptada por defecto); `false` = Computan todos los hijos, de cualquier edad, de modo que basta un hijo de 2 años y otro de 8 para elevar el tope a 600 euros.
  Caso: Gastos de escuela infantil de 1.500 euros; un hijo de 2 años y otro de 8: la guía da 400 euros (30 % de 1.500 = 450, topado en 400 porque solo un hijo tiene tres o menos años); la otra lectura da 450 euros (tope de 600, luego 450).
  Fuente: [Galicia 5.Cinco]; AEAT, Manual práctico de Renta 2025, «600 euros si se tienen dos o más hijos de 3 o menos años de edad.» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/cuidado-hijos-menores.html, consultado el 2026-12-10). -/
  hijosComputablesTopeSeiscientos : Bool := true
  /-- [Galicia 5.Siete] `alquilerViviendaHabitual`: El texto no aclara si los 300 euros por contrato de arrendamiento limitan la deducción de cada arrendatario por separado o la suma de las deducciones de todos los que tienen derecho sobre el mismo contrato. `true` = El límite de 300 euros es un tope individual de cada arrendatario con derecho a la deducción, y el prorrateo por partes iguales solo reparte entre los cotitulares el importe de la deducción. (adoptada por defecto); `false` = El importe total de la deducción de todos los arrendatarios con derecho sobre el mismo contrato no puede exceder de 300 euros, y esa cifra única se prorratea por partes iguales entre ellos.
  Caso: Dos arrendatarios del mismo piso, cada uno con su contrato y 3.000 euros de alquiler pagados en el año: con la ficha cada uno deduce 300 euros y la suma es 600 euros; con el tope único por contrato la deducción total es 300 euros y cada uno deduce 150 euros.
  Fuente: [Galicia 5.Siete]. -/
  limiteUnicoPorContratoProrrateado : Bool := true
  /-- [Galicia 5.Ocho] `nuevasTecnologiasHogares`: Cómo se reparte la deducción cuando la línea y las cuotas las satisfacen varios contribuyentes con derecho a ella en declaraciones individuales. `true` = No se prorratea: quien aplica la deducción toma el 30 % de las cantidades satisfechas, con el tope de 100 euros sobre el total. (adoptada por defecto); `false` = La deducción se prorratea entre los cotitulares en proporción a lo que cada uno satisface, aplicando cada uno el 30 % y su propio tope de 100 euros sobre su parte.
  Caso: Dos personas no casadas, declaración individual cada una, comparten la titularidad de la única línea y pagan 600 euros: con la ficha una sola deduce 100 euros (30 % de 600 = 180, topado en 100); prorrateando por mitades cada una deduce 90 euros y el total es 180 euros.
  Fuente: [Galicia 5.Ocho]. -/
  prorrateoEntreCotitulares : Bool := true
  /-- [Galicia 5.Diez.2] `inversionEntidadesInnovadoras`: el texto no dice si los 35.000 euros del número 2 son solo el tope de la deducción adicional del 15 % —que se añade a la del número 1 con su límite conjunto de 20.000— o si son el tope de la deducción total por los dos porcentajes, sustituyendo ese límite conjunto. `true` = los 35.000 euros limitan únicamente la deducción adicional del 15 %, que se suma a la del número 1 (30 % con límite conjunto de 20.000), de modo que el máximo conjuntamente alcanzable es 55.000 euros. (adoptada por defecto); `false` = los 35.000 euros son el límite de la deducción total resultante de aplicar el 30 % y el 15 % a la misma inversión, sin añadir además el límite conjunto de 20.000 euros del número 1.
  Caso: Con 300.000 euros invertidos en una pyme innovadora: según la ficha, el 30 % se queda en el límite conjunto de 20.000 euros y el 15 % adicional en su tope de 35.000, así que la deducción total es de 55.000 euros; si los 35.000 fueran el tope de la deducción total, serían solo 35.000 euros.
  Fuente: [Galicia 5.Diez.2]. -/
  topeDelIncrementoSumaOSustituyeLimiteConjunto : Bool := true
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
  /-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] `inversionEmpresasActividadesAgrarias`: La ley dice «límite conjunto de 20.000 euros» sin precisar si el tope se comparte entre los miembros de la unidad familiar o se aplica a cada contribuyente. `true` = El tope es único para toda la unidad familiar, con independencia de cuántos miembros hayan invertido. (la de la AEAT) (adoptada por defecto); `false` = El tope es de 20.000 euros por declarante, de modo que dos cónyuges que tributan separadamente pueden deducir hasta 40.000 euros entre ambos.
  Caso: Matrimonio en separación de bienes en el que cada cónyuge aporta 60.000 euros a una sociedad de fomento forestal: el 20 % son 12.000 euros por cabeza (24.000 en total); con la guía la unidad familiar deduce 20.000 euros, con la otra lectura 24.000 euros.
  Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]; AEAT, Manual práctico de Renta 2025, «con independencia del número de miembros de la unidad familiar que satisfagan los importes que dan derecho a ella.» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/inversion-empresas-que-desarrollen-actividades-agrarias.html, consultado el 2026-12-10). -/
  topeUnidadFamiliarVsPorDeclarante : Bool := true
  /-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] `inversionEmpresasActividadesAgrarias`: La ley no aclara si el límite conjunto de 20.000 euros acota la cuota que se deduce o la base de la inversión sobre la que se aplica el 20 %. `true` = Los 20.000 euros son el límite máximo de la deducción, de modo que la inversión puede llegar a 100.000 euros. (la de la AEAT) (adoptada por defecto); `false` = Los 20.000 euros acotan las cantidades invertidas con derecho a deducción, de modo que la cuota deducible máxima sería el 20 % de 20.000, es decir 4.000 euros.
  Caso: Aportación de 150.000 euros a una cooperativa agraria: el 20 % son 30.000 euros; con la guía la deducción queda en 20.000 euros, con la otra lectura la base se recorta a 20.000 euros y la deducible es 4.000 euros.
  Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]; AEAT, Manual práctico de Renta 2025, «El límite máximo conjunto de la deducción es de 20.000 euros, con independencia del número de miembros de la unidad familiar que satisfagan los importes que dan» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/inversion-empresas-que-desarrollen-actividades-agrarias.html, consultado el 2026-12-10). -/
  topeConjuntoLimitaLaDeduccion : Bool := true
  /-- [Galicia 5.Quince.1] [Galicia 5.Quince.2] `inversionEmpresasActividadesAgrarias`: El texto califica el límite de 20.000 euros de «conjunto» sin decir si se comparte entre todos los contribuyentes que invierten en la misma operación o si cada uno tiene el suyo. `true` = Los 20.000 euros son un tope único compartido por todos los contribuyentes que invierten, de modo que la unidad familiar en su conjunto no deduce más de 20.000 euros. (adoptada por defecto); `false` = «Conjunto» se refiere solo a la suma de las modalidades de inversión de las letras a), b) y c) de cada contribuyente, y cada contribuyente tiene su propio límite de 20.000 euros en su cuota íntegra autonómica.
  Caso: Dos hermanos no casados entre sí invierten 200.000 euros cada uno en la ampliación de capital de la misma cooperativa agraria y el 20 % son 40.000 euros por cabeza: con la ficha deducen 20.000 euros entre los dos; con la lectura alternativa cada uno deduce 20.000, es decir 40.000 euros en total.
  Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]. -/
  limiteConjuntoPorContribuyente : Bool := true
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
  /-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7] `adecuacionInmuebleVacioAlquiler`: La ley fija las bases de 9.000 y 3.000 euros por vivienda pero no dice si se reparten entre varios titulares o si cada uno aplica el tope completo. `true` = Los topes son únicos por vivienda y se prorratean entre los titulares en función del importe pagado por cada uno. (la de la AEAT) (adoptada por defecto); `false` = El tope se aplica íntegro a cada titular sobre su parte de gasto, sin prorrateo del límite.
  Caso: Dos titulares al 50 % que pagan 3.000 euros cada uno (6.000 euros de obras): la guía da 225 euros a cada uno (base de 1.500 euros), 450 euros en total, y la otra lectura 450 euros a cada uno, 900 euros en total.
  Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7]; AEAT, Manual práctico de Renta 2025, «Importante: la base máxima y la base máxima anual de la deducción se prorratearán en función del importe pagado por cada uno de los titulares de la vivienda.» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-derivados-adecuacion-inmueble-vacio-vivienda.html, consultado el 2026-12-10). -/
  prorrateoEntreTitulares : Bool := true
  /-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7] `adecuacionInmuebleVacioAlquiler`: El texto fija la base máxima «por vivienda», pero no dice si ese límite se reparte entre los cotitulares que pagan las obras o si cada uno aplica el límite entero a lo que él ha pagado. `true` = El límite de 3.000 euros anuales (y 9.000 en total) es de la vivienda y se prorratea entre los titulares según su participación, de modo que entre todos no se supera. (adoptada por defecto); `false` = El límite es «por vivienda» en el sentido de que cada contribuyente lo aplica íntegro a las cantidades que él ha satisfecho, sin dividirlo entre cotitulares.
  Caso: Dos hermanos titulares al 50 % que pagan 12.000 euros de obras: con prorrateo cada uno deduce 15 % de 1.500 = 225 euros (450 entre los dos); sin prorrateo cada uno deduce 15 % de 3.000 = 450 euros (900 entre los dos).
  Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7]. -/
  adecuacionInmuebleVacioAlquilerProrrateoEntreCotitulares : Bool := true
  /-- [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] [Galicia 5.Veintitrés.4] [Galicia 5.Veintitrés.5] `arrendamientoViviendasVacias`: El texto no dice si el prorrateo del apartado 2 se mide sobre la cuota de propiedad, que el usufructuario no tiene, o solo sirve para repartir la deducción entre varios titulares, de modo que un usufructuario único del inmueble no prorratea nada. `true` = El importe de 500 euros se pondera siempre por el porcentaje de participación en la propiedad del inmueble, también cuando el beneficiario es usufructuario. (adoptada por defecto); `false` = El prorrateo del apartado 2 solo opera cuando la titularidad está repartida entre varios contribuyentes, y quien es titular único del uso de la vivienda, aunque sea en usufructo, deduce los 500 euros íntegros.
  Caso: Usufructuario vitalicio del 100 % de una vivienda vacía en Galicia, con la nuda propiedad en manos de un tercero, que la arrienda por 650 euros al mes: como su participación en la propiedad es nula, con la ficha prorratea y deduce 0 euros, mientras que con la lectura alternativa deduce los 500 euros completos.
  Fuente: [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] [Galicia 5.Veintitrés.4] [Galicia 5.Veintitrés.5]. -/
  prorrateoSoloEntreCoproprietarios : Bool := true
  /-- [Galicia 5.Veinticuatro] `ayudasEsclerosisLateralAmiotrofica`: La ley no aclara si la deducción se aplica de una vez por el importe total de la ayuda o solo por la parte que cada año se integra en la base imponible general. `true` = La deducción se aplica en cada periodo por el importe de la ayuda que en ese mismo periodo se integra en la base imponible general, de modo que una ayuda imputada en varios ejercicios se deduce año a año. (la de la AEAT) (adoptada por defecto); `false` = La deducción se aplica íntegra en el ejercicio en que se recibe la ayuda, aplicando los tipos medios al importe total aunque la integración se reparta en ejercicios posteriores.
  Caso: Subvención de 30.000 € imputada por mitad en dos ejercicios con un tipo medio del 20 %: la guía deduce 3.000 € en cada ejercicio (20 % de los 15.000 € integrados ese año); la otra lectura deduce 6.000 € en el primer ejercicio (20 % de los 30.000 €) y nada en el segundo.
  Fuente: [Galicia 5.Veinticuatro]; AEAT, Manual práctico de Renta 2025, «La deducción se podrá aplicar por los contribuyentes que integren en la base imponible general del periodo el importe correspondiente a una subvención o cualqui» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/ayudas-subvenciones-recibidas-personas-diagnostico-ela.html, consultado el 2026-12-10). -/
  ejercicioDeLaDeduccion : Bool := true
  /-- [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6] `librosDeTextoYMaterialEscolar`: La ley remite al prorrateo estatal sin aclarar si lo que se reparte entre los contribuyentes con derecho es solo el límite de 105 euros por descendiente o la deducción entera. `true` = Solo se prorratea el límite de 105 euros por un mismo descendiente, de modo que cada contribuyente deduce el 15 % de los gastos que él mismo satisfizo aplicando su parte del tope. (la de la AEAT) (adoptada por defecto); `false` = No se prorratea el tope: cada progenitor deduce el 15 % de lo que pagó aplicando íntegro el límite de 105 euros por el mismo descendiente.
  Caso: Custodia compartida y un descendiente: el padre paga 700 euros de libros y la madre otros 700; con la guía cada uno topa en 52,50 euros (mitad de 105), frente a 105 euros cada uno en la otra lectura.
  Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6]; AEAT, Manual práctico de Renta 2025, «El prorrateo está referido únicamente al límite de 105 euros respecto a un mismo descendiente, toda vez que la deducción se aplicará sobre los gastos satisfecho» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-libros-texto-material-escolar.html, consultado el 2026-12-10). -/
  prorrateoDelTopePorDescendiente : Bool := true
  /-- [Galicia 5.Veintiséis] `talidomida`: La ley no dice qué ocurre con la ayuda integrada en la base general de un ejercicio ya autoliquidado sin aplicar la deducción, ni si puede recuperarse en la declaración de un ejercicio posterior. `true` = La deducción se aplica a las ayudas integradas en las bases imponibles generales de 2023 y sucesivos y, para 2023 y 2024, solo se recupera instando la rectificación de la autoliquidación, con la deducción en la casilla [1038] del Anexo B.5. (la de la AEAT) (adoptada por defecto); `false` = La ayuda no deducida en 2023 o 2024 se deduce en la declaración del ejercicio en que el contribuyente la advierte, acumulándose a la del ejercicio corriente.
  Caso: Ayuda de 12.000 € integrada en la base general de 2023 sin deducir y ayuda de 4.000 € integrada en 2025: la guía exige rectificar 2023 (12.000 €, casilla [1038]) y deducir solo los 4.000 € de 2025; la otra lectura permite deducir en 2025 los 16.000 € acumulados.
  Fuente: [Galicia 5.Veintiséis]; AEAT, Manual práctico de Renta 2025, «La deducción será aplicable a las ayudas públicas percibidas e integradas por el contribuyente en las bases imponibles generales de los ejercicios 2023 y sucesi» (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/ayudas-recibidas-personas-afectadas-talidomida-1985.html, consultado el 2026-12-10). -/
  ayudasDeEjerciciosAnterioresNoDeducidas : Bool := true

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción de hijos, renta alta.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoOAdopcionHijosRentaAlta`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en el periodo impositivo.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto.
* La base imponible total menos los mínimos personal y familiar es igual o superior a 22.000,01 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) 300 euros»
* `limite_renta.desde`: «sea mayor o igual de 22.000,01 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los residentes en municipios resultantes de procedimientos de fusión o incorporación, colectivo que no se puede comprobar con el dato habitantes_municipio
Caso: un contribuyente con base imponible total menos mínimos de 25.000 euros, un hijo nacido y residencia en un municipio fusionado de 40.000 habitantes tendría 360 euros según el texto y el kernel le aplicaría 300
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha a la que debe referirse el grado de discapacidad ni el modo de acreditarlo
Caso: un hijo con certificado de discapacidad del 35 % emitido en enero del año siguiente al devengo: el texto no aclara si la duplicación se aplica en ese ejercicio
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosRentaAlta (c : Criterios := {}) : Ficha :=
  match c.acumulacionIncrementoYDuplicacion, c.repartoEnConvivenciaParcial with
  | true, true =>
    { cuantia := .fija (euros 300) none
      limite := { desde := some (eurosConCentimos 22000 1) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | true, false =>
    { cuantia := .fija (euros 300) none
      limite := { desde := some (eurosConCentimos 22000 1) }
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false, true =>
    { cuantia := .fija (euros 300) none
      limite := { desde := some (eurosConCentimos 22000 1) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false, false =>
    { cuantia := .fija (euros 300) none
      limite := { desde := some (eurosConCentimos 22000 1) }
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (nacimientoOAdopcionHijosRentaAlta { acumulacionIncrementoYDuplicacion := false }).importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : (nacimientoOAdopcionHijosRentaAlta { repartoEnConvivenciaParcial := false }).importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide
example : nacimientoOAdopcionHijosRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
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
example : nacimientoOAdopcionHijosRentaAlta.importe { hijos := 1, baseImponible := euros 25000 } = euros 300 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción de hijos en parto múltiple, renta alta.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoOAdopcionHijosRentaAlta`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en un parto múltiple en el periodo impositivo.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto.
* La base imponible total menos los mínimos personal y familiar es igual o superior a 22.000,01 euros.
* La cuantía se aplica por cada hijo del parto múltiple.
* Si los hijos conviven con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «En caso de parto múltiple, esta deducción ascenderá a 360 euros por cada hijo»
* `limite_renta.desde`: «sea mayor o igual de 22.000,01 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: parto múltiple con base imponible total menos mínimos de 25.000 euros y residencia en un municipio fusionado de 30.000 habitantes: el texto da 360 x 1,20 por hijo y el kernel daría 360 por hijo
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: uno de los gemelos con grado reconocido del 33 % en el año siguiente al devengo: no se sabe si la duplicación opera en este ejercicio
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosPartoMultipleRentaAlta : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { desde := some (eurosConCentimos 22000 1) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «360 euros por hijo en caso de parto múltiple»
example : nacimientoOAdopcionHijosPartoMultipleRentaAlta.importe { hijos := 2, baseImponible := euros 25000 } = euros 360 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción del primer hijo, renta baja.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en el periodo impositivo.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto.
* Se trata del primer hijo, es decir, no es el segundo ni el tercero o siguientes.
* La base imponible total menos los mínimos personal y familiar es igual o inferior a 22.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) 360 euros»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: primer hijo con base imponible total menos mínimos de 18.000 euros y residencia en un municipio fusionado de 50.000 habitantes: 432 euros según el texto, 360 según el kernel
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: hijo con grado del 40 % reconocido con efectos desde el 1 de enero del año siguiente: no se sabe si este ejercicio se duplica
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosPrimerHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «360 euros el 1er hijo»
example : nacimientoOAdopcionHijosPrimerHijoRentaBaja.importe { hijos := 1, baseImponible := euros 20000 } = euros 360 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción del segundo hijo, renta baja.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en el periodo impositivo.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto.
* Se trata del segundo hijo por orden de nacimiento o adopción del contribuyente.
* La base imponible total menos los mínimos personal y familiar es igual o inferior a 22.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «1.200 euros si se trata del segundo hijo»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: segundo hijo con base imponible total menos mínimos de 20.000 euros y residencia en un municipio fusionado de 45.000 habitantes: 1.440 euros según el texto, 1.200 según el kernel
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el ordinal exacto del hijo no se puede expresar con los datos del kernel, que no admiten igualdad (solo menor, hasta, desde o mayor) y exigen que la cifra figure en cifras en la evidencia
Caso: contribuyente con tres hijos nacidos en ejercicios distintos que en 2025 nace el segundo: el dato hijos = 3 cumpliría la ficha del tercer hijo y no la del segundo
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: segundo hijo con grado del 33 % acreditado en el año posterior al devengo
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosSegundoHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1440 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «1.200 euros el 2do hijo»
example : nacimientoOAdopcionHijosSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := euros 20000 } = euros 1200 := by decide

/-- [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción del tercer hijo o siguientes, renta baja.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nace o es adoptado en el periodo impositivo.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto.
* Se trata del tercer hijo o de un hijo posterior por orden de nacimiento o adopción.
* La base imponible total menos los mínimos personal y familiar es igual o inferior a 22.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «2.400 si se trata del tercer hijo o siguientes»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: tercer hijo con base imponible total menos mínimos de 15.000 euros y residencia en un municipio fusionado de 60.000 habitantes: 2.880 euros según el texto, 2.400 según el kernel
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: tercer hijo con grado del 33 % reconocido con efectos económicos desde el ejercicio siguiente
Fuente: [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosTercerHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2880 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «2.400 euros el 3er hijo y ss.»
example : nacimientoOAdopcionHijosTercerHijoRentaBaja.importe { hijos := 3, baseImponible := euros 20000 } = euros 2400 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción de hijos en los dos ejercicios siguientes, renta alta.

Integración en la cuota autonómica: grupo de exclusión mutua `nacimientoOAdopcionHijosEjerciciosSiguientes`.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nació o fue adoptado en uno de los dos periodos impositivos anteriores.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos periodos.
* La base imponible total menos los mínimos personal y familiar está entre 22.000,01 y 31.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «a) 300 euros»
* `limite_renta.individual`: «esté comprendida entre 22.000,01 y 31.000 euros»
* `limite_renta.desde`: «comprendida entre 22.000,01 y 31.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (2).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: segundo ejercicio siguiente con base imponible total menos mínimos de 31.000 euros, un hijo y residencia en un municipio fusionado de 30.000 habitantes: 360 euros según el texto, 300 según el kernel
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el apartado 2 no repite el incremento por parto múltiple del apartado 1, por lo que no se sabe si los 360 euros por hijo del parto múltiple se mantienen en los dos ejercicios siguientes
Caso: gemelos nacidos en 2024: en 2025 y 2026 el texto fija 300 euros por hijo en renta alta y la ficha no aplica los 360
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: hijo con grado del 33 % reconocido en el segundo ejercicio siguiente
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta (c : Criterios := {}) : Ficha :=
  match c.incrementoMunicipioEjerciciosSiguientes with
  | true =>
    { cuantia := .fija (euros 300) none
      limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
        { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .fija (euros 300) none
      limite := { individual := some (euros 31000), desde := some (eurosConCentimos 22000 1) }
      seProrratea := true
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta { incrementoMunicipioEjerciciosSiguientes := false }).importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 2, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «Entre 22.000,01 y 31.000 euros | 300 euros por hijo»
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { hijos := 1, baseImponible := euros 25000 } = euros 300 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «Más de 31.000 euros | 0 euros»
example : nacimientoOAdopcionHijosEjerciciosSiguientesRentaAlta.importe { hijos := 1, baseImponible := euros 35000 } = euros 0 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción del primer hijo en los dos ejercicios siguientes, renta baja.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nació o fue adoptado en uno de los dos periodos impositivos anteriores.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos periodos.
* Se trata del primer hijo, es decir, no es el segundo ni el tercero o siguientes.
* La base imponible total menos los mínimos personal y familiar es igual o inferior a 22.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «b) 360 euros»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: primer ejercicio siguiente con base imponible total menos mínimos de 19.000 euros y residencia en un municipio fusionado de 25.000 habitantes: 432 euros según el texto, 360 según el kernel
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: hijo con grado del 45 % reconocido en el año posterior al devengo
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 360) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 432 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 720 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1080 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 360 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesPrimerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 180 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción del segundo hijo en los dos ejercicios siguientes, renta baja.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nació o fue adoptado en uno de los dos periodos impositivos anteriores.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos periodos.
* Se trata del segundo hijo por orden de nacimiento o adopción del contribuyente.
* La base imponible total menos los mínimos personal y familiar es igual o inferior a 22.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «1.200 euros si se trata del segundo hijo»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html (consultado el 2026-12-10).

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: segundo hijo en el primer ejercicio siguiente con base imponible total menos mínimos de 21.000 euros y residencia en un municipio fusionado de 35.000 habitantes: 1.440 euros según el texto, 1.200 según el kernel
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el ordinal exacto del hijo no se puede expresar con los datos del kernel, que no admiten igualdad ni una cifra que no figure en cifras en la evidencia
Caso: familias con tres hijos donde el nacido en el ejercicio es el segundo: el dato hijos = 3 haría cumplir la ficha del tercer hijo
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: segundo hijo con grado del 33 % acreditado en el segundo ejercicio siguiente
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 1200) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1440 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 3600 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 1200 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 600 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/nacimiento-adopcion-hijos.html, consultado el 2026-12-10): «1.200 euros el 2do hijo»
example : nacimientoOAdopcionHijosEjerciciosSiguientesSegundoHijoRentaBaja.importe { hijos := 2, baseImponible := euros 20000 } = euros 1200 := by decide

/-- [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4] Deducción por nacimiento o adopción del tercer hijo o siguientes en los dos ejercicios siguientes, renta baja.

Incrementos de la cuantía:
* +20 % si habitantes municipio menor que 5000
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El hijo nació o fue adoptado en uno de los dos periodos impositivos anteriores.
* El hijo convive con el contribuyente en la fecha de devengo del impuesto de cada uno de esos dos periodos.
* Se trata del tercer hijo o de un hijo posterior por orden de nacimiento o adopción.
* La base imponible total menos los mínimos personal y familiar es igual o inferior a 22.000 euros.
* Si el hijo convive con ambos progenitores, la deducción se practica por partes iguales en la declaración de cada uno de ellos.
* El grado de discapacidad que duplica la cuantía es el del hijo nacido o adoptado.

Cifras y su texto literal:
* `cuantia.por_unidad`: «2.400 si se trata del tercer hijo o siguientes»
* `limite_renta.individual`: «sea menor o igual a 22.000 euros»
* `incrementos[0].aumento_porcentaje`: «se incrementará en un 20 %»
* `incrementos[0].si[0].valor`: «residentes en municipios de menos de 5.000 habitantes»
* `incrementos[1].aumento_porcentaje`: «se duplicarán»
* `incrementos[1].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»

Duda: el texto extiende el incremento del 20 % a los municipios resultantes de procedimientos de fusión o incorporación y ese colectivo no se puede comprobar con el dato habitantes_municipio
Caso: tercer hijo en el segundo ejercicio siguiente con base imponible total menos mínimos de 12.000 euros y residencia en un municipio fusionado de 70.000 habitantes: 2.880 euros según el texto, 2.400 según el kernel
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4].

Duda: el texto no fija la fecha de referencia ni la acreditación del grado de discapacidad
Caso: tercer hijo con grado del 60 % reconocido durante el segundo ejercicio siguiente
Fuente: [Galicia 5.Dos.2] [Galicia 5.Dos.1] [Galicia 5.Dos.3] [Galicia 5.Dos.4]. -/
def nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja : Ficha :=
  { cuantia := .fija (euros 2400) none
    limite := { individual := some (euros 22000) }
    seProrratea := true
    incrementos := [{ si := [{ dato := .habitantesMunicipio, comparacion := .menorQue, valor := 5000 }], porcentajePB := 12000 },
      { si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { habitantesMunicipio := 4999, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2880 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { habitantesMunicipio := 5000, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4800 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 7200 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 2400 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : nacimientoOAdopcionHijosEjerciciosSiguientesTercerHijoRentaBaja.importe { gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 1200 := by decide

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

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El menor debe estar en régimen de acogimiento familiar formalizado por el órgano competente en materia de menores de la Xunta de Galicia.
* El acogimiento debe ser de alguna de las modalidades que el texto cita: simple, permanente, provisional o preadoptivo, administrativo o judicial.
* No da lugar a esta deducción el acogimiento familiar preadoptivo cuando se produzca la adopción del menor durante el período impositivo, sin perjuicio de la deducción por adopción.
* El acogimiento debe ser de un menor; el dato del menor acogido es el que cuenta, no la edad del contribuyente.
* En el acogimiento por matrimonios o por las parejas de hecho de la disposición adicional tercera de la Ley 2/2006, de 14 de junio, de derecho civil de Galicia, el importe se prorratea por partes iguales en la declaración de cada uno de ellos solo si optan por la declaración individual.

Cifras y su texto literal:
* `cuantia.por_unidad`: «la cantidad de 300 euros por cada menor en régimen de acogimiento familiar simple, permanente, provisional o preadoptivo»

Duda: El texto cierra la lista de modalidades con los nombres de 2011 (simple, permanente, provisional, preadoptivo, administrativo o judicial) y no dice si quedan incluidas otras modalidades de acogimiento familiar no citadas, como el acogimiento de urgencia.
Caso: Menor en acogimiento familiar de urgencia: atendiendo solo a la lista literal del texto no habría deducción, mientras que si se entiende que la norma se remite a las modalidades de acogimiento familiar vigentes la deducción sería de 300 euros.
Fuente: [Galicia 5.Cuatro].

Duda: El texto solo regula el prorrateo cuando los cónyuges o miembros de la pareja de hecho optan por la declaración individual y no fija qué importe se aplica si tributan conjuntamente.
Caso: Matrimonio con un menor acogido que presenta declaración conjunta: el texto no aclara si la deducción es de 300 euros una sola vez en la conjunta o si se mantiene el reparto.
Fuente: [Galicia 5.Cuatro]. -/
def acogimiento : Ficha :=
  { cuantia := .fija (euros 300) none
    seProrratea := true }

example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : acogimiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : acogimiento.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 900 := by decide
example : acogimiento.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores.

Integración en la cuota autonómica: grupo de exclusión mutua `cuidadoHijosMenores`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 3

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los contribuyentes deben tener que dejar a sus hijos menores al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años por motivos de trabajo, por cuenta propia o ajena.
* La edad de tres o menos años es la de los hijos y se mide en la fecha de devengo del impuesto.
* Ambos padres deben realizar una actividad por cuenta propia o ajena por la que estén dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social (el Sistema Especial para Empleados del Hogar del Régimen General).

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «con el límite máximo de 400 euros»
* `limite_renta.individual`: «no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «los hijos tengan tres o menos años de edad»

Duda: el texto no precisa si el prorrateo entre varios contribuyentes con derecho se hace antes o después de aplicar el límite máximo de 400 euros
Caso: dos progenitores con derecho y 2.000 euros de gasto: ¿200 euros cada uno (se reparte el tope) o 400 euros cada uno (tope aplicado a cada uno)?
Fuente: [Galicia 5.Cinco]. -/
def cuidadoHijosMenores : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 400) }
    limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
    seProrratea := true
    condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }]] }

example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenores.importe { edad := 4, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 400 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoHijosMenores.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Cinco] Deducción por cuidado de hijos menores con dos o más hijos.

Integración en la cuota autonómica: grupo de exclusión mutua `cuidadoHijosMenores`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 3
* hijos al menos 2 o edad como mucho 3

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los contribuyentes deben tener que dejar a sus hijos menores al cuidado de una persona empleada del hogar o en escuelas infantiles de 0-3 años por motivos de trabajo, por cuenta propia o ajena.
* La edad de tres o menos años es la de los hijos y se mide en la fecha de devengo del impuesto.
* El tope de 600 euros exige que los dos o más hijos computados tengan tres o menos años de edad en la fecha de devengo del impuesto.
* Ambos padres deben realizar una actividad por cuenta propia o ajena por la que estén dados de alta en el régimen correspondiente de la Seguridad Social o mutualidad.
* Si la deducción se aplica por gastos de una persona empleada del hogar, esta debe estar dada de alta en el régimen correspondiente de la Seguridad Social (el Sistema Especial para Empleados del Hogar del Régimen General).

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30 % de las cantidades satisfechas en el período»
* `cuantia.tope_individual`: «y 600 euros si tienen dos o más hijos»
* `limite_renta.individual`: «no exceda 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «los hijos tengan tres o menos años de edad»
* `condiciones[1][0].valor`: «600 euros si tienen dos o más hijos»
* `condiciones[1][1].valor`: «empleada del hogar o en escuelas infantiles de 0-3 años podrán deducir de la cuota íntegra autonómica el 30 % de las»

Duda: el texto no aclara si el tope de 600 euros se aplica al conjunto de la deducción o por cada hijo de tres o menos años
Caso: dos hijos de 2 años y 2.000 euros de gasto: ¿600 euros o 1.200 euros de deducción?
Fuente: [Galicia 5.Cinco]. -/
def cuidadoHijosMenoresDosOMasHijos (c : Criterios := {}) : Ficha :=
  match c.hijosComputablesTopeSeiscientos with
  | true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }, { dato := .edad, comparacion := .hasta, valor := 3 }]] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 600) }
      limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 3 }],
        [{ dato := .hijos, comparacion := .desde, valor := 2 }]] }

example : (cuidadoHijosMenoresDosOMasHijos { hijosComputablesTopeSeiscientos := false }).importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 4, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 4, hijos := 2, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 4, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, hijos := 1, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := euros 31000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 300 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := eurosConCentimos 31000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 0 := by decide
example : cuidadoHijosMenoresDosOMasHijos.importe { edad := 3, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide

/-- [Galicia 5.Seis] Discapacitados de 65 años o más que precisan ayuda de terceras personas.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad al menos 65
* grado discapacidad al menos 65

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe precisar ayuda de terceras personas.
* Debe acreditarse la necesidad de la ayuda de terceras personas.
* El contribuyente no puede ser usuario de residencias públicas o concertadas de la Comunidad Autónoma de Galicia.
* Las cantidades deducidas son las satisfechas a los terceros que prestan la ayuda.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 10 % de las cantidades satisfechas a los terceros»
* `cuantia.tope_individual`: «con un límite máximo de 600 euros»
* `limite_renta.individual`: «La base imponible total menos los mínimos personal y familiar a efectos del IRPF no exceda de 22.000 euros en tributación individual»
* `limite_renta.conjunta`: «o de 31.000 euros en tributación conjunta»
* `condiciones[0][0].valor`: «Los contribuyentes de edad igual o superior a sesenta y cinco años»
* `condiciones[1][0].valor`: «afectados por un grado de discapacidad igual o superior al 65 %»

Duda: El texto no precisa qué gastos o servicios cuentan como ayuda de terceras personas ni exige que sea continuada.
Caso: Quien paga 3.000 euros a una asistencia puntual y 4.000 a servicio doméstico: el texto no aclara si ambos importes suman para el 10 %.
Fuente: [Galicia 5.Seis].

Duda: El texto no dice cómo se acredita el grado de discapacidad ni la necesidad de la ayuda.
Caso: Un contribuyente con certificado de discapacidad del 65 % pero sin informe sobre la ayuda: el texto no resuelve si basta el certificado.
Fuente: [Galicia 5.Seis]. -/
def discapacidadMayores65AyudaTercerasPersonas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 600) }
    limite := { individual := some (euros 22000), conjunta := some (euros 31000) }
    condiciones := [[{ dato := .edad, comparacion := .desde, valor := 65 }],
      [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 65 }]] }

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

/-- [Galicia 5.Siete] Deducción por alquiler de vivienda habitual.

Integración en la cuota autonómica: grupo de exclusión mutua `alquilerViviendaHabitual`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 35

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser arrendatario de la vivienda en la que tenga su vivienda habitual.
* La edad se refiere al contribuyente y se mide en la fecha de devengo del impuesto.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.
* La fecha del contrato de arrendamiento debe ser posterior al 1 de enero de 2003.
* Debe haberse constituido el depósito de la fianza del artículo 36.1 de la Ley 29/1994 en el Instituto Gallego de la Vivienda y Suelo, o poseerse copia compulsada de la denuncia presentada ante dicho organismo por no entregarle el justificante la persona arrendadora.
* El grado de discapacidad que duplica las cuantías es el del arrendatario.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrá deducir de la cuota íntegra autonómica el 10 %»
* `cuantia.tope_individual`: «con un límite de 300 euros por contrato de arrendamiento»
* `limite_renta.individual`: «no sea superior a 22.000 euros»
* `condiciones[0][0].valor`: «sea igual o inferior a 35 años»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `reparto_ejercicios`: «se prorrateará por partes iguales en la declaración de cada uno de ellos»

Duda: El texto fija el límite «por contrato de arrendamiento» sin aclarar si un contrato que abarca varios períodos impositivos permite aplicar 300 euros en cada uno o solo una vez por contrato.
Caso: Arrendatario con un contrato de 2023 con prórroga en 2024: ¿aplica 300 euros en cada declaración anual o 300 euros por todo el contrato?
Fuente: [Galicia 5.Siete]. -/
def alquilerViviendaHabitual (c : Criterios := {}) : Ficha :=
  match c.limiteUnicoPorContratoProrrateado with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1000, topeIndividual := some (euros 300) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1000, topePorUnidad := some (euros 300) }
      limite := { individual := some (euros 22000) }
      seProrratea := true
      condiciones := [[{ dato := .edad, comparacion := .hasta, valor := 35 }]]
      incrementos := [{ si := [{ dato := .gradoDiscapacidad, comparacion := .desde, valor := 33 }], porcentajePB := 20000 }] }

example : (alquilerViviendaHabitual { limiteUnicoPorContratoProrrateado := false }).importe { edad := 35, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 600 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 300 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 36, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gradoDiscapacidad := 33, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 200 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gradoDiscapacidad := 32, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 300 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 22000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := eurosConCentimos 22000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : alquilerViviendaHabitual.importe { edad := 35, gasto := euros 1000, baseImponible := euros 11000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide

/-- [Galicia 5.Siete] Deducción por alquiler de vivienda habitual con dos o más hijos menores de edad.

Integración en la cuota autonómica: grupo de exclusión mutua `alquilerViviendaHabitual`.

Condiciones del colectivo que comprueba el kernel (todas las líneas; en cada línea basta una):
* edad como mucho 35
* hijos al menos 2

Incrementos de la cuantía:
* +100 % si grado discapacidad al menos 33

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Se mantienen todos los requisitos de la deducción general: ser arrendatario de la vivienda habitual, contrato posterior al 1 de enero de 2003 y constitución del depósito de la fianza o copia compulsada de la denuncia ante el Instituto Gallego de la Vivienda y Suelo.
* El contribuyente debe tener dos o más hijos y todos los hijos contados deben ser menores de edad; el dato «hijos» cuenta únicamente los hijos menores de edad del contribuyente.
* La edad se refiere al contribuyente y se mide en la fecha de devengo del impuesto.
* En caso de tributación conjunta, el requisito de edad debe cumplirlo al menos uno de los cónyuges o, en su caso, el padre o la madre.
* El grado de discapacidad que duplica las cuantías es el del arrendatario.

Cifras y su texto literal:
* `cuantia.porcentaje`: «que será del 20 % con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `cuantia.tope_individual`: «con un límite de 600 euros si tiene dos o más hijos menores de edad»
* `limite_renta.individual`: «no sea superior a 22.000 euros»
* `condiciones[0][0].valor`: «sea igual o inferior a 35 años»
* `condiciones[1][0].valor`: «si tiene dos o más hijos menores de edad»
* `incrementos[0].aumento_porcentaje`: «Las cuantías fijadas por esta deducción se duplicarán»
* `incrementos[0].si[0].valor`: «un grado de discapacidad igual o superior al 33 %»
* `reparto_ejercicios`: «se prorrateará por partes iguales en la declaración de cada uno de ellos»

Duda: El texto eleva la cuantía con «dos o más hijos menores de edad», pero el dato estructurado «hijos» no distingue la edad de los hijos, por lo que la comprobación de que sean menores de edad queda como requisito no comprobable por el kernel.
Caso: Arrendatario de 30 años con dos hijos de 25 y 27 años: la condición hijos ≥ 2 se cumple en la ficha, pero no debería dar derecho al 20 %.
Fuente: [Galicia 5.Siete].

Duda: El texto no aclara si los hijos deben convivir con el arrendatario ni si deben depender de él, ni si se computan los hijos de ambos cónyuges en tributación conjunta.
Caso: Contribuyente de 33 años con dos hijos menores que no conviven con él: el texto no permite decidir si eleva el porcentaje al 20 %.
Fuente: [Galicia 5.Siete].

Duda: El límite «por contrato de arrendamiento» no se aclara respecto de contratos que abarcan varios períodos impositivos.
Caso: Contrato plurianual con prórroga: ¿600 euros por cada declaración anual o 600 euros por todo el contrato?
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

/-- [Galicia 5.Ocho] Deducción por gastos dirigidos al uso de nuevas tecnologías en los hogares gallegos.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe acceder a internet mediante la contratación de líneas de alta velocidad.
* La deducción solo puede aplicarse en el ejercicio en que se suscribe el contrato de conexión a líneas de alta velocidad.
* La línea de alta velocidad contratada debe estar destinada al uso exclusivo del hogar.
* La línea no puede estar vinculada al ejercicio de cualquier actividad empresarial o profesional.
* No se aplica si el contrato de conexión supone simplemente un cambio de compañía prestadora del servicio y el contrato con la compañía anterior se realizó en otro ejercicio.
* No se aplica cuando el contribuyente mantenga al mismo tiempo otras líneas contratadas en ejercicios anteriores.
* El límite máximo se aplica al conjunto de todas las cantidades satisfechas durante el ejercicio, ya correspondan a un solo contrato de conexión, ya a varios que se mantengan simultáneamente; por tanto, el tope es global y no se multiplica por cada línea contratada.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 30% de las cantidades satisfechas en concepto de cuota de alta y cuotas mensuales»
* `cuantia.tope_individual`: «con un límite máximo de 100 euros y según los requisitos siguientes»
* `cuantia.tope_conjunta`: «con un límite máximo de 100 euros y según los requisitos siguientes»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-dirigidos-uso-nuevas-tecnologias-gallegos.html (consultado el 2026-12-10).

Duda: El texto fija un único límite de 100 euros sobre las cantidades satisfechas en el ejercicio y no aclara si en tributación conjunta cada cónyuge titular de su propia línea puede aplicar el límite completo.
Caso: Matrimonio en tributación conjunta, cada cónyuge titular de una línea contratada en el mismo ejercicio, 800 euros de gasto: la deducción sería 100 euros en total si el tope es único por unidad familiar y 200 euros si cada titular aplica su propio límite.
Fuente: [Galicia 5.Ocho]. -/
def nuevasTecnologiasHogares (c : Criterios := {}) : Ficha :=
  match c.prorrateoEntreCotitulares with
  | true =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 100), topeConjunto := some (euros 100) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 100), topeConjunto := some (euros 100) }
      seProrratea := true }

example : (nuevasTecnologiasHogares { prorrateoEntreCotitulares := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 50 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 100 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 100 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, conjunta := true } = euros 100 := by decide
example : nuevasTecnologiasHogares.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 100 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/gastos-dirigidos-uso-nuevas-tecnologias-gallegos.html, consultado el 2026-12-10): «si cada uno de los cónyuges es titular de una línea, cada uno de ellos podrá aplicar la totalidad de la deducción»
example : nuevasTecnologiasHogares.importe { gasto := euros 400, conjunta := true, compartida := true } = euros 100 := by decide

/-- [Galicia 5.Nueve.1] Inversión en acciones o participaciones de entidades nuevas o de reciente creación.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La inversión se realiza como consecuencia de acuerdos de constitución de sociedades o de ampliación de capital en sociedades anónimas, limitadas, sociedades laborales y cooperativas.
* La participación del contribuyente, computada junto con las del cónyuge o personas unidas por razón de parentesco en línea directa o colateral, por consanguinidad o afinidad hasta el tercer grado incluido, no puede ser superior al 40 % ni inferior al 1 % del capital social de la sociedad objeto de la inversión o de sus derechos de voto en ningún momento y durante los tres años siguientes a la constitución o ampliación.
* El límite máximo de participación en el capital social no se aplica en el caso de sociedades laborales o cooperativas compuestas únicamente por dos personas socias, mientras se mantenga esta circunstancia.
* La entidad en la que se materializa la inversión debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación y no ha de tener por actividad principal la gestión de un patrimonio mobiliario o inmobiliario, de acuerdo con el artículo 4.8.º Dos.a) de la Ley 19/1991.
* La entidad debe contar, como mínimo, con una persona ocupada con contrato laboral y a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, durante los tres años siguientes a la constitución o ampliación.
* En caso de ampliación de capital, la sociedad mercantil debe haber sido constituida en los tres años anteriores a la fecha de la ampliación y su plantilla media con residencia habitual en Galicia debe incrementarse al menos en una persona en los veinticuatro meses siguientes a la fecha del inicio del periodo impositivo del impuesto sobre sociedades en que se realizó la ampliación, manteniéndose el incremento durante otros veinticuatro meses.
* Para el cálculo de la plantilla media total de la empresa y de su incremento se toman las personas empleadas en los términos que disponga la legislación laboral, teniendo en cuenta la jornada contratada en relación con la jornada completa.
* Las operaciones deben formalizarse en escritura pública, en la que se especifique la identidad de los inversores y el importe de la inversión respectiva.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de tres años siguientes a la constitución o ampliación.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 30 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «podrán deducir en la cuota íntegra autonómica, y con límite de 6.000 euros»

Duda: El texto no aclara si el límite de 6.000 euros opera sobre el importe de la deducción o sobre la base invertida; se ha entendido que limita la deducción, porque se intercala entre la cuota íntegra y el porcentaje.
Caso: Inversión de 30.000 euros: como límite de la deducción da 6.000 euros; si limitara la base, daría 9.000 euros (30 % de 30.000).
Fuente: [Galicia 5.Nueve.1]. -/
def inversionEntidadesNuevas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 6000) } }

example : inversionEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEntidadesNuevas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 6000 := by decide
example : inversionEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.1] Inversión en entidades nuevas o de reciente creación y préstamo o garantía a las mismas.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`; incompatible con `5.Nueve`, `5.Once`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* La participación del contribuyente, computada junto con la del cónyuge o parientes en línea directa o colateral hasta el tercer grado, no puede ser superior al 40 % ni inferior al 1 % del capital social o de los derechos de voto, en ningún momento y durante los tres años siguientes a la constitución o ampliación.
* En caso de préstamo o garantía no se exige participación en el capital, pero si existe no puede ser superior al 40 %, con los mismos límites temporales.
* El importe prestado o garantizado por el contribuyente debe ser superior al 1 % del patrimonio neto de la sociedad.
* El límite máximo de participación no se aplica a sociedades laborales o cooperativas compuestas únicamente por dos personas socias mientras se mantenga esa circunstancia.
* El préstamo debe otorgarse o la garantía constituirse en el ejercicio en que se constituye la sociedad o se amplía el capital.
* La entidad debe tener el domicilio social y fiscal en Galicia y mantenerlo durante los tres años siguientes a la constitución o ampliación.
* La entidad debe desempeñar una actividad económica durante los tres años siguientes a la constitución o ampliación y no tener como actividad principal la gestión de un patrimonio mobiliario o inmobiliario.
* La entidad debe contar como mínimo con una persona ocupada con contrato laboral a jornada completa, dada de alta en el régimen general de la Seguridad Social y con residencia habitual en Galicia, con duración mínima de un año y formalizado dentro de los dos años siguientes a la constitución o ampliación, salvo sociedades laborales y cooperativas.
* Si la inversión se realiza mediante ampliación de capital o el préstamo o garantía se realiza en el ejercicio de una ampliación, la sociedad debe haberse constituido en los tres años anteriores a la ampliación y, durante los veinticuatro meses siguientes a la fecha de inicio del periodo impositivo del Impuesto sobre Sociedades en que se realizó la ampliación, su plantilla media con residencia habitual en Galicia debe haberse incrementado al menos en una persona respecto a la plantilla media de los doce meses anteriores, manteniéndose dicho incremento durante otros doce meses, salvo sociedades laborales y cooperativas.
* El contribuyente puede formar parte del consejo de administración de la sociedad, pero no puede desempeñar funciones ejecutivas ni de dirección ni mantener una relación laboral con la entidad durante diez años, salvo sociedades laborales y cooperativas.
* Las operaciones deben formalizarse en escritura pública en la que se especifique la identidad de los contribuyentes que aplican la deducción y el importe de la operación.
* Las participaciones adquiridas deben mantenerse en el patrimonio del contribuyente durante un mínimo de tres años siguientes a la constitución o ampliación; los préstamos deben tener plazo superior a cinco años sin amortizar más del 20 % anual del principal prestado; las garantías deben extenderse a toda la vigencia de la operación garantizada, no inferior a cinco años.
* El límite de 20.000 euros es único y conjunto para la inversión y para el préstamo o garantía, no un límite separado para cada modalidad.
* La deducción es incompatible, para las mismas inversiones, con las deducciones de los números 9 y 11 de este artículo.

Cifras y su texto literal:
* `cuantia.porcentaje`: «El 30 % de las cantidades invertidas durante el ejercicio»
* `cuantia.tope_individual`: «con límite conjunto de 20.000 euros»

Duda: el texto no aclara si el límite de 35.000 euros del número 2 se acumula al límite conjunto de 20.000 euros del número 1 o si lo sustituye
Caso: con 200.000 euros invertidos en una pyme innovadora, la deducción sería 55.000 euros si los límites se acumulan y 35.000 euros si el de 35.000 sustituye al de 20.000
Fuente: [Galicia 5.Diez.1]. -/
def inversionEntidadesNuevasRecienteCreacion : Ficha :=
  { cuantia := .porcentual { porcentajePB := 3000, topeIndividual := some (euros 20000) } }

example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 300 := by decide
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : inversionEntidadesNuevasRecienteCreacion.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 300 := by decide

/-- [Galicia 5.Diez.2] Incremento adicional del 15 % por inversión en entidades innovadoras, de base tecnológica o participadas por universidades.

Integración en la cuota autonómica: grupo de exclusión mutua `inversionEntidadesNuevas`; incompatible con `5.Nueve`, `5.Once`.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben cumplirse todos los requisitos del número 1 de este artículo.
* El porcentaje de esta ficha es adicional al del número 1, de modo que la deducción total por la misma inversión es la suma de ambos porcentajes, sin que el texto permita aplicar uno solo de ellos.
* La sociedad anónima, limitada, laboral o cooperativa debe acreditar ser pequeña y mediana empresa innovadora conforme a la Orden ECC/1087/2015, de 5 de junio, con inscripción en el Registro de la Pequeña y Mediana Empresa Innovadora.
* O bien la sociedad debe acreditar ser promotora de un proyecto empresarial calificado como iniciativa de empleo de base tecnológica conforme al Decreto 56/2007, de 15 de marzo, inscrito en el Registro administrativo de Iniciativas Empresariales de Base Tecnológica.
* O bien la sociedad debe estar participada por universidades u organismos de investigación.
* Basta con que concurra una de las tres circunstancias anteriores y se trate de adquisición de acciones o participaciones por constitución o ampliación de capital.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán incrementarse en un 15 % adicional»
* `cuantia.tope_individual`: «con límite de 35.000 euros»

Duda: el texto no especifica si el incremento del 15 % adicional se aplica a las cantidades prestadas o garantizadas o solo a las invertidas en capital, pues las tres circunstancias del número 2 se refieren a la adquisición de acciones o participaciones
Caso: un préstamo de 100.000 euros a una pyme innovadora: la deducción sería 45.000 euros si el incremento alcanza al préstamo y 30.000 euros si solo alcanza a la adquisición de capital
Fuente: [Galicia 5.Diez.2]. -/
def inversionEntidadesInnovadoras (c : Criterios := {}) : Ficha :=
  match c.topeDelIncrementoSumaOSustituyeLimiteConjunto with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topeIndividual := some (euros 35000) } }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topeConjunto := some (euros 35000) } }

example : (inversionEntidadesInnovadoras { topeDelIncrementoSumaOSustituyeLimiteConjunto := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 150000 := by decide
example : inversionEntidadesInnovadoras.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 35000 := by decide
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

/-- [Galicia 5.Doce.1] [Galicia 5.Doce.2] Donaciones para investigación, desarrollo científico e innovación tecnológica.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El donativo debe ser monetario, no en especie.
* El donativo debe hacerse a centros de investigación adscritos a universidades gallegas.
* También puede hacerse a centros de investigación promovidos o participados por la Comunidad Autónoma de Galicia que tengan por objeto el fomento de la investigación científica y el desarrollo y la innovación tecnológicos.
* También puede hacerse a entidades sin ánimo de lucro acogidas a la Ley 49/2002, de 23 de diciembre, siempre que tengan la consideración de organismo de investigación y difusión de conocimientos conforme al artículo 2.83 del Reglamento (UE) n.º 651/2014 de la Comisión, de 17 de junio de 2014.
* La deducción queda condicionada a la justificación documental adecuada y suficiente de los presupuestos de hecho y de los requisitos que determinan su aplicabilidad.
* Las entidades beneficiarias deben enviar a la Agencia Tributaria de Galicia, dentro de los primeros veinte días de cada año, una relación de las personas físicas que efectuaron donativos durante el año anterior, con indicación de las cantidades donadas por cada una de estas personas.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica del impuesto el 25 %»
* `cuantia.tope_cuota_porcentaje`: «hasta el límite del 10 % de dicha cuota»

Duda: El texto no dice si el 25 % se aplica sobre el total de donativos del ejercicio sumando varias entidades beneficiarias o donativo a donativo.
Caso: Un contribuyente dona 1.000 euros a un centro de una universidad gallega y 1.000 euros a una entidad acogida a la Ley 49/2002: no se aclara si la base es 2.000 euros o si cada donativo se computa por separado a efectos del límite del 10 % de la cuota.
Fuente: [Galicia 5.Doce.1] [Galicia 5.Doce.2].

Duda: El texto no fija dónde se computa el límite del 10 % de la cuota íntegra autonómica cuando concurren otras deducciones autonómicas con tope de cuota.
Caso: Un contribuyente con cuota íntegra autonómica de 3.000 euros y varias deducciones con límite porcentual de cuota: el resultado del tope del 10 % depende de la cuota sobre la que se calcule.
Fuente: [Galicia 5.Doce.1] [Galicia 5.Doce.2]. -/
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
* La inversión debe consistir en la adquisición de capital social por constitución de sociedades o ampliación de capital, o cualquier aportación a reservas, en sociedades de fomento forestal reguladas en la Ley 7/2012 de montes de Galicia u otro tipo de sociedades de gestión conjunta.
* La inversión puede consistir también en la adquisición de capital social o aportación a reservas en entidades agrarias, cooperativas agrarias o de explotación comunitaria de la tierra que tengan por objeto exclusivo actividades agrarias.
* La inversión puede consistir en la adquisición de capital social o aportación a reservas en entidades que tengan por objeto la movilización o recuperación de las tierras agrarias de Galicia al amparo de los instrumentos de la Ley 11/2021 de recuperación de la tierra agraria de Galicia.
* También dan derecho a la deducción los préstamos realizados a favor de las entidades citadas y las garantías que el contribuyente constituya personalmente a favor de estas entidades.
* También dan derecho a la deducción las aportaciones que los socios capitalistas realicen a cuentas en participación constituidas para el desarrollo de actividades agrarias en las que el partícipe gestor sea alguna de las entidades citadas.
* Las operaciones deben formalizarse en escritura pública, en la que se especifique la identidad de los contribuyentes que pretendan aplicar la deducción y el importe de la operación.
* Las inversiones deben mantenerse en el patrimonio del contribuyente durante un periodo mínimo de cinco años, computado desde el día siguiente a la fecha de formalización en escritura pública.
* En las operaciones de financiación el plazo de vencimiento debe ser igual o superior a cinco años, sin que se pueda amortizar más del 20 % anual del importe del principal.
* Durante ese mismo plazo de cinco años deben mantenerse las garantías constituidas.
* El contribuyente puede formar parte del consejo de administración de la sociedad en que materializó la inversión, pero no puede llevar a cabo funciones ejecutivas ni de dirección durante diez años, ni mantener una relación laboral con la entidad objeto de la inversión durante ese mismo plazo, excepto en sociedades laborales o sociedades cooperativas.
* El límite de 20.000 euros es un límite conjunto de la deducción, con independencia del número de miembros de la unidad familiar que hayan realizado las inversiones.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 20 % de las cantidades o, en caso de aportaciones no dinerarias, del valor de los bienes que destinen en el ejercicio»
* `cuantia.tope_conjunta`: «con un límite conjunto de 20.000 euros»

Duda: El texto no indica el efecto de incumplir el plazo de mantenimiento de cinco años ni de amortizar más del 20 % anual en las operaciones de financiación.
Caso: Un contribuyente que amortiza el 30 % del principal en el segundo año: el texto no dice si debe regularizar la deducción practicada ni en qué ejercicio.
Fuente: [Galicia 5.Quince.1] [Galicia 5.Quince.2]. -/
def inversionEmpresasActividadesAgrarias (c : Criterios := {}) : Ficha :=
  match c.topeUnidadFamiliarVsPorDeclarante, c.topeConjuntoLimitaLaDeduccion, c.limiteConjuntoPorContribuyente with
  | true, true, true =>
    { cuantia := .porcentual { porcentajePB := 2000, topeConjunto := some (euros 20000) } }
  | true, true, false =>
    { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 20000) } }
  | true, false, true =>
    { cuantia := .porcentual { porcentajePB := 2000, baseMaxima := some (euros 20000) } }
  | true, false, false =>
    { cuantia := .porcentual { porcentajePB := 2000, baseMaxima := some (euros 20000), topeIndividual := some (euros 20000) } }
  | false, true, true =>
    { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 20000) } }
  | false, true, false =>
    { cuantia := .porcentual { porcentajePB := 2000, topeIndividual := some (euros 20000) } }
  | false, false, true =>
    { cuantia := .porcentual { porcentajePB := 2000, baseMaxima := some (euros 20000), topeIndividual := some (euros 20000) } }
  | false, false, false =>
    { cuantia := .porcentual { porcentajePB := 2000, baseMaxima := some (euros 20000), topeIndividual := some (euros 20000) } }

example : (inversionEmpresasActividadesAgrarias { topeUnidadFamiliarVsPorDeclarante := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 200000 := by decide
example : (inversionEmpresasActividadesAgrarias { topeConjuntoLimitaLaDeduccion := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 4000 := by decide
example : inversionEmpresasActividadesAgrarias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 200000 := by decide
example : (inversionEmpresasActividadesAgrarias { limiteConjuntoPorContribuyente := false }).importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 20000 := by decide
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

/-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7] Adecuación de inmueble vacío para arrendarlo como vivienda.

Integración en la cuota autonómica: arrastre de exceso en los 4 ejercicios siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El inmueble debe estar radicado en Galicia.
* El arrendamiento debe ser el de vivienda previsto en el artículo 2 de la Ley 29/1994, de arrendamientos urbanos.
* El inmueble debe haber estado vacío durante al menos un año anterior al inicio de las obras, entendiéndose vacío cuando no esté habitado, arrendado, en uso ni afecto a actividades económicas.
* Las obras deben concluir en el plazo máximo de dos años, acreditándose la fecha de finalización con la factura expedida por las obras.
* El inmueble debe estar arrendado en un plazo máximo de seis meses desde la fecha de finalización de las obras.
* El valor del bien inmueble no puede superar los 250.000 euros, tomándose el valor de referencia catastral y, si no existe o no puede certificarse, el valor de mercado.
* La persona arrendataria no puede ser el cónyuge ni un pariente por consanguinidad o afinidad hasta el tercer grado inclusive del contribuyente.
* El contribuyente debe declarar el número de identificación fiscal de las personas prestadoras de los servicios y el importe total satisfecho a cada una.
* El contribuyente debe ser propietario de un máximo de tres viviendas destinables al arrendamiento, excluidos garajes y trasteros y sin contar su vivienda habitual.
* Las cantidades deben estar justificadas con factura conforme al Reglamento aprobado por el Real decreto 1619/2012 y la factura debe conservarse durante el plazo de prescripción.
* La deducción se aplica en el periodo impositivo en que se constituya el arrendamiento.
* La duración del arrendamiento debe alcanzar tres años; si es inferior no se pierde el derecho cuando la vivienda pase a situación de expectativa de alquiler y sea objeto de un nuevo contrato de arrendamiento de vivienda en el plazo máximo de seis meses desde la finalización del anterior, sumando ambos contratos tres años o más.
* Las cantidades satisfechas no deducidas por exceder la base máxima anual pueden deducirse con el mismo límite en los dos ejercicios siguientes.
* La cantidad no deducida por insuficiencia de cuota íntegra autonómica puede deducirse en los cuatro ejercicios siguientes hasta su agotamiento, siempre que la vivienda continúe arrendada durante ese periodo con los requisitos del apartado 4, excepto el del párrafo a).

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas por las obras de reparación y conservación»
* `cuantia.base_maxima`: «La base máxima de esta deducción ascenderá a 9.000 euros por vivienda»
* `base_maxima_por_unidad`: «La base máxima anual de esta deducción será de 3.000 euros por vivienda, tanto en tributación individual como en tributación conjunta.»
* `arrastre_ejercicios`: «podrá deducirse la cantidad no deducida en los cuatro ejercicios siguientes hasta su agotamiento»

Duda: El texto da dos plazos de arrastre distintos: dos ejercicios para el exceso de base y cuatro para el exceso por cuota íntegra autonómica insuficiente.
Caso: Contribuyente con 5.000 euros de gasto facturado y cuota suficiente: no se aclara si los 2.000 euros que exceden de 3.000 se arrastran a dos o a cuatro ejercicios.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7].

Duda: El texto no fija expresamente en el apartado 4 una duración mínima del contrato, que solo aparece de forma indirecta en el apartado 6.
Caso: Contrato de dos años que no se renueva ni vuelve a arrendarse en seis meses: el texto no dice si se pierde la deducción ya aplicada.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.4] [Galicia 5.Veintidós.6] [Galicia 5.Veintidós.7]. -/
def adecuacionInmuebleVacioAlquiler (c : Criterios := {}) : Ficha :=
  match c.prorrateoEntreTitulares, c.adecuacionInmuebleVacioAlquilerProrrateoEntreCotitulares with
  | true, true =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
      seProrratea := true
      baseMaximaPorUnidad := some (euros 3000) }
  | true, false =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
      baseMaximaPorUnidad := some (euros 3000) }
  | false, true =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
      baseMaximaPorUnidad := some (euros 3000) }
  | false, false =>
    { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
      baseMaximaPorUnidad := some (euros 3000) }

example : (adecuacionInmuebleVacioAlquiler { prorrateoEntreTitulares := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : (adecuacionInmuebleVacioAlquiler { adecuacionInmuebleVacioAlquilerProrrateoEntreCotitulares := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 150 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 3100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 450 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 6100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 900 := by decide
example : adecuacionInmuebleVacioAlquiler.importe { gasto := euros 9100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1350 := by decide

/-- [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.5] Adecuación de inmuebles vacíos para alquiler: dos o tres viviendas.

Integración en la cuota autonómica: grupo de exclusión mutua `adecuacionInmuebleVacioAlquiler`; arrastre de exceso en los 4 ejercicios siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Deben convivir en el tiempo las deducciones por adecuación de dos o de tres viviendas para arrendamiento.
* Cada vivienda debe cumplir los requisitos del apartado 4 y las cantidades deben estar justificadas con factura.
* La base máxima se mantiene en 9.000 euros por vivienda; solo se eleva a 6.000 euros la base máxima total anual del conjunto.
* Las cantidades satisfechas no deducidas por exceder la base máxima total anual de 6.000 euros pueden deducirse con el mismo límite en los cuatro ejercicios siguientes.
* La aplicación de la deducción se realiza con cuota íntegra autonómica suficiente, sin generar cuota autonómica negativa.

Cifras y su texto literal:
* `cuantia.porcentaje`: «el 15 % de las cantidades satisfechas por las obras de reparación y conservación»
* `cuantia.base_maxima`: «La base máxima de esta deducción ascenderá a 9.000 euros por vivienda»
* `base_maxima_por_unidad`: «se elevará hasta 6.000 euros la base máxima total anual»
* `arrastre_ejercicios`: «se podrán deducir con el mismo límite en los cuatro ejercicios siguientes»

Duda: El texto no dice si la base máxima total anual de 6.000 euros se reparte entre las viviendas ni cómo se prorratea entre varios titulares.
Caso: Tres viviendas alquiladas con 4.000 euros de gasto en cada una: no se aclara cómo se imputan los 6.000 euros de base máxima total entre las viviendas y sus titulares.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.5].

Duda: El texto no aclara si el límite anual de 3.000 euros por vivienda sigue operando junto al total de 6.000 euros.
Caso: Dos viviendas con 5.000 euros de gasto cada una en el mismo ejercicio: el texto no resuelve si caben 6.000 euros (3.000 por vivienda) o más.
Fuente: [Galicia 5.Veintidós.1] [Galicia 5.Veintidós.2] [Galicia 5.Veintidós.3] [Galicia 5.Veintidós.5]. -/
def adecuacionInmuebleVacioAlquilerVariasViviendas : Ficha :=
  { cuantia := .porcentual { porcentajePB := 1500, baseMaxima := some (euros 9000) }
    seProrratea := true
    baseMaximaPorUnidad := some (euros 6000) }

example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 150 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 75 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 6100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 900 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 12100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1350 := by decide
example : adecuacionInmuebleVacioAlquilerVariasViviendas.importe { gasto := euros 18100, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1350 := by decide

/-- [Galicia 5.Veintitrés.1] [Galicia 5.Veintitrés.2] [Galicia 5.Veintitrés.3] [Galicia 5.Veintitrés.4] [Galicia 5.Veintitrés.5] Deducción por el arrendamiento de viviendas vacías.

Integración en la cuota autonómica: arrastre de exceso en los 4 ejercicios siguientes.

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* El contribuyente debe ser propietario o usufructuario de la vivienda vacía.
* La vivienda debe estar radicada en Galicia y destinarse al arrendamiento de vivienda previsto en el artículo 2 de la Ley 29/1994, de 24 de noviembre, de arrendamientos urbanos.
* El bien inmueble debe llevar vacío durante, por lo menos, un año anterior a la formalización del contrato de arrendamiento; se entiende vacío el inmueble que no esté habitado, arrendado, en uso, ni afecto a actividades económicas.
* El precio mensual del alquiler de la vivienda, incluidos sus anexos, no puede superar los 700 euros.
* El arrendatario no puede ser el cónyuge ni un pariente, por consanguinidad o por afinidad, hasta el tercer grado inclusive, del contribuyente.
* El contribuyente solo puede ser propietario o usufructuario de un máximo de tres viviendas que puedan destinarse al arrendamiento, con independencia de dónde estén radicadas, excluidos garajes y trasteros y sin tener en cuenta su vivienda habitual.
* El contrato de arrendamiento debe tener una duración efectiva de al menos tres años.
* Si el contrato dura menos de tres años, no se pierde el derecho siempre que el inmueble pase a situación de expectativa de alquiler y vuelva a arrendarse dentro de los seis meses siguientes a la finalización del contrato anterior y la suma de los períodos de duración de ambos contratos sea igual o superior a tres años.
* El importe de la deducción se prorratea en función del porcentaje de participación en la propiedad del inmueble.
* El exceso no deducido por insuficiencia de cuota íntegra autonómica solo puede aplicarse en los cuatro ejercicios siguientes si la vivienda continúa arrendada durante ese período con los mismos requisitos del apartado 3, excepto el de haber estado vacía durante al menos un año antes de la formalización del contrato.

Cifras y su texto literal:
* `cuantia.por_unidad`: «podrán deducir 500 euros por vivienda de la cuota íntegra autonómica del primer período impositivo en que pongan en arrendamiento la vivienda»
* `arrastre_ejercicios`: «podrá deducirse la cantidad no deducida en los cuatro ejercicios siguientes hasta su agotamiento»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (3).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/arrendamiento-viviendas-vacias.html (consultado el 2026-12-10). -/
def arrendamientoViviendasVacias (c : Criterios := {}) : Ficha :=
  match c.prorrateoSoloEntreCoproprietarios with
  | true =>
    { cuantia := .fija (euros 500) none
      seProrratea := true }
  | false =>
    { cuantia := .fija (euros 500) none }

example : (arrendamientoViviendasVacias { prorrateoSoloEntreCoproprietarios := false }).importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 1000 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 1500 := by decide
example : arrendamientoViviendasVacias.importe { gasto := euros 1000, baseImponible := euros 20000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 250 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/arrendamiento-viviendas-vacias.html, consultado el 2026-12-10): «500 euros por cada uno de los bienes inmuebles destinados al arrendamiento de vivienda.»
example : arrendamientoViviendasVacias.importe {} = euros 500 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/arrendamiento-viviendas-vacias.html, consultado el 2026-12-10): «500 euros por cada uno de los bienes inmuebles destinados al arrendamiento de vivienda.»
example : arrendamientoViviendasVacias.importe { unidades := 2 } = euros 1000 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/arrendamiento-viviendas-vacias.html, consultado el 2026-12-10): «El importe de la deducción se prorrateará en función del porcentaje de participación en la plena propiedad o en el usufructo del inmueble.»
example : arrendamientoViviendasVacias.importe { cotitulares := 2, compartida := true } = euros 250 := by decide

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

Requisitos que se dan por acreditados en `Situacion.requisitos`:
* Los libros de texto deben ser editados para educación primaria, educación secundaria obligatoria o educación especial, y el material escolar debe destinarse a esos mismos niveles educativos.
* Los descendientes deben estar matriculados en centros docentes sostenidos con fondos públicos.
* Solo se tienen en cuenta los descendientes que den derecho a la aplicación del mínimo por descendientes, salvo que el pago de las facturas justificativas lo realice la persona progenitora que no tenga derecho a aplicar ese mínimo.
* Se entiende por material escolar el conjunto de medios y recursos fungibles que facilitan la enseñanza y el aprendizaje escolar, tales como cuadernos, lápices o bolígrafos, así como la ropa y el calzado deportivo para la materia de educación física.
* Las categorías o los elementos de material escolar y los límites aplicables se concretan mediante orden de la persona titular de la consejería competente en materia de hacienda.
* La renta per cápita de la unidad familiar se calcula dividiendo la renta de la unidad familiar del ejercicio fiscal inmediatamente anterior entre el número de miembros computables.
* Computan por dos los miembros de la unidad familiar que acrediten una discapacidad igual o superior al 33 %, la percepción de una pensión de la Seguridad Social por incapacidad permanente en los grados de total, absoluta o gran invalidez, o la equivalente de clases pasivas.
* La acreditación del gasto se realiza mediante factura detallada de los bienes adquiridos y justificantes del pago efectuado mediante tarjeta de crédito o débito, transferencia bancaria, cheque nominativo, ingreso en cuenta en entidades de crédito o plataformas de servicios de pagos electrónicos instantáneos autorizadas en España.
* En ningún caso dan derecho a la deducción las cantidades satisfechas mediante entregas de dinero de curso legal.
* La deducción es incompatible con cualquier beca o ayuda pública percibida en el periodo impositivo que cubra la adquisición de libros de texto y material escolar y se refiera al mismo curso escolar.
* Las personas beneficiarias de la participación en el fondo solidario de libros de texto y de la percepción de ayudas para libros de texto y material escolar de la consejería competente en materia de educación no pueden aplicar la deducción por los gastos del mismo curso escolar.
* En caso de que más de un contribuyente tenga derecho a la deducción, se aplican las reglas de prorrateo, convivencia y demás límites previstos en la normativa estatal del impuesto sobre la renta de las personas físicas.

Cifras y su texto literal:
* `cuantia.porcentaje`: «podrán deducir de la cuota íntegra autonómica el 15 % de las cantidades satisfechas en el periodo impositivo»
* `cuantia.tope_por_unidad`: «La deducción tendrá como límite 105 euros por descendiente matriculado.»
* `limite_renta.individual`: «se exigirá que la renta per cápita de la unidad familiar sea igual o inferior a 30.000 euros»
* `requisitos.grado_discapacidad`: «computarán por dos los miembros que acrediten una discapacidad igual o superior al 33 %»

Ejemplos numéricos oficiales del Manual práctico de Renta 2025 de la AEAT compilados a continuación (1).
Fuente: https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-libros-texto-material-escolar.html (consultado el 2026-12-10).

Duda: El apartado 1 remite a una orden de la consejería competente en materia de hacienda la concreción de las categorías o elementos de material escolar y de los límites aplicables, de modo que el texto legal no fija ningún tope al gasto en material escolar; la guía de la Comunidad establece un límite máximo del gasto total en material escolar de 300 euros por periodo impositivo y de 150 euros para la categoría de material escolar deportivo.
Caso: Un contribuyente con un descendiente que gasta 400 euros en material escolar: aplicando la guía solo deduce el 15 % de 300 euros (45 euros, por debajo del límite de 105 por descendiente); aplicando solo el texto legal no hay tope de gasto y la deducción sería el 15 % de 400 euros (60 euros).
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El texto define el material escolar por su función con un «tales como» abierto y no excluye partidas concretas; la guía excluye del concepto los dispositivos electrónicos de uso general, los uniformes no deportivos, los servicios complementarios y el material recreativo.
Caso: Una tableta o un ordenador portátil adquirido para el descendiente: conforme a la guía no es material escolar deducible; conforme al texto legal encaja en los «medios y recursos fungibles que facilitan la enseñanza y el aprendizaje escolar».
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6].

Duda: El apartado 3 remite el prorrateo y la convivencia a la normativa estatal sin ordenar aquí un reparto por partes iguales ni fijar el criterio de imputación.
Caso: Dos progenitores con derecho a la deducción por el mismo descendiente y un gasto de 700 euros: el texto no resuelve si cada uno deduce la mitad del tope (52,50 euros) o si uno puede aplicar los 105 euros íntegros.
Fuente: [Galicia 5.Veinticinco.1] [Galicia 5.Veinticinco.2] [Galicia 5.Veinticinco.3] [Galicia 5.Veinticinco.4] [Galicia 5.Veinticinco.5] [Galicia 5.Veinticinco.6]. -/
def librosDeTextoYMaterialEscolar (c : Criterios := {}) : Ficha :=
  match c.prorrateoDelTopePorDescendiente with
  | true =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 105) }
      limite := { individual := some (euros 30000) }
      seProrratea := true }
  | false =>
    { cuantia := .porcentual { porcentajePB := 1500, topePorUnidad := some (euros 105) }
      limite := { individual := some (euros 30000) } }

example : (librosDeTextoYMaterialEscolar { prorrateoDelTopePorDescendiente := false }).importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 52 50 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 2, tipoMedioPB := 1500 } = euros 210 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, requisitos := false } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, unidades := 3, tipoMedioPB := 1500 } = euros 315 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 30000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 105 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := eurosConCentimos 30000 1, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500 } = euros 0 := by decide
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000, baseImponible := euros 15000, cuotaIntegraAutonomica := euros 5000, tipoMedioPB := 1500, compartida := true } = eurosConCentimos 52 50 := by decide
-- Ejemplo oficial AEAT (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025-deducciones-autonomicas/comunidad-autonoma-galicia/adquisicion-libros-texto-material-escolar.html, consultado el 2026-12-10): «Se establece un límite máximo de la deducción de 105 euros por cada descendiente matriculado.»
example : librosDeTextoYMaterialEscolar.importe { gasto := euros 1000 } = euros 105 := by decide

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

/-- Variantes excluyentes del grupo `nacimientoOAdopcionHijosRentaAlta`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def nacimientoOAdopcionHijosRentaAltaVariantes : List Ficha := [nacimientoOAdopcionHijosRentaAlta, nacimientoOAdopcionHijosPartoMultipleRentaAlta]

/-- Variantes excluyentes del grupo `familiasNumerosas`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def familiasNumerosasVariantes : List Ficha := [familiaNumerosaHastaDosHijos, familiaNumerosaEspecialHastaDosHijos, familiaNumerosaRestoCasos]

/-- Variantes excluyentes del grupo `cuidadoHijosMenores`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def cuidadoHijosMenoresVariantes : List Ficha := [cuidadoHijosMenores, cuidadoHijosMenoresDosOMasHijos]

/-- Variantes excluyentes del grupo `alquilerViviendaHabitual`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def alquilerViviendaHabitualVariantes : List Ficha := [alquilerViviendaHabitual, alquilerViviendaHabitualDosOMasHijosMenores]

/-- Variantes excluyentes del grupo `inversionEntidadesNuevas`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def inversionEntidadesNuevasVariantes : List Ficha := [inversionEntidadesNuevas, inversionEntidadesNuevasRecienteCreacion, inversionEntidadesInnovadoras]

/-- Variantes excluyentes del grupo `aldeasModeloVivienda`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def aldeasModeloViviendaVariantes : List Ficha := [aldeasModeloViviendaHabitual, aldeasModeloOtrasViviendas]

/-- Variantes excluyentes del grupo `adecuacionInmuebleVacioAlquiler`: el contribuyente aplica una sola, la más favorable (`mejorDe`). -/
def adecuacionInmuebleVacioAlquilerVariantes : List Ficha := [adecuacionInmuebleVacioAlquiler, adecuacionInmuebleVacioAlquilerVariasViviendas]

end LeyEspanola.Territorial.Fichas.Galicia
