import LeyEspanola.LGT.Tipos

/-!
# Reglamento por el que se regulan las obligaciones de facturación (Real Decreto 1619/2012)

Formaliza las reglas comprobables del Reglamento por el que se regulan las obligaciones de
facturación (en adelante RRF), aprobado por el Real Decreto 1619/2012, de 30 de noviembre, sobre el
texto consolidado de `fuentes/es/BOE-A-2012-14696.md` (BOE-A-2012-14696, última actualización
31/03/2026, en vigor desde el 20/04/2026). El reglamento desarrolla el deber de facturar del
art. 164.Uno.3.º de la Ley 37/1992, del Impuesto sobre el Valor Añadido, y precisa las reglas
especiales de facturación del art. 165 y las obligaciones formales del art. 97 de la misma ley; la LGT
regula la infracción por incumplir ese deber en
`LeyEspanola.LGT.SancionesTipificacionYProcedimiento` y su graduación en
`LeyEspanola.LGT.ReglamentoSancionador`, que este módulo no repite.

Se formaliza:

* el deber de expedir, entregar y conservar justificantes, que alcanza a los empresarios o
  profesionales y, «en los términos establecidos en este Reglamento», a otras personas y entidades
  ([RRF 1]);
* la obligación de expedir factura y copia por las entregas de bienes y prestaciones de servicios,
  incluidas las no sujetas y las exentas, con la excepción de los pagos anticipados de las entregas
  exentas del art. 25 de la Ley del Impuesto ([RRF 2.1]); los seis supuestos en que la factura es
  obligatoria «en todo caso» ([RRF 2.2.a] a [RRF 2.2.f]), con la salvedad de la letra c): si a la
  entrega le resulta aplicable el régimen especial de la sección 3.ª del capítulo XI del título IX y
  el Estado miembro de identificación no es España, es ese Estado quien determina si existe obligación
  de expedir factura ([RRF 2.2.c]); el ámbito de las normas del reglamento ([RRF 2.3.a], [RRF 2.3.b])
  y el justificante contable de las operaciones de empresarios no establecidos ([RRF 2.4]);
* las excepciones a la obligación de expedir factura: las operaciones exentas del art. 20 de la Ley
  del Impuesto, con la excepción de las que obligan a facturar y de los servicios financieros y de
  seguros ([RRF 3.1.a]); el recargo de equivalencia, salvo las entregas de inmuebles ([RRF 3.1.b]);
  el régimen simplificado, salvo cuando las cuotas se determinan por el volumen de ingresos y salvo
  las transmisiones de activos fijos ([RRF 3.1.c]); la autorización del Departamento de Gestión
  Tributaria ([RRF 3.1.d]); los servicios financieros y de seguros del art. 20.uno.16.º y 18.º, con
  sus dos supuestos de obligación y la exclusión de las entidades aseguradoras, gestoras, de
  titulización y de crédito ([RRF 3.2]); y el régimen especial de la agricultura, ganadería y pesca,
  con la salvedad de las entregas de inmuebles del art. 129.uno de la Ley del Impuesto ([RRF 3.3]);
* la factura simplificada: los dos supuestos del apartado 1 —importe que no exceda de 400 euros, IVA
  incluido, o factura rectificativa— ([RRF 4.1]), las catorce operaciones del apartado 2 con el
  límite de 3.000 euros, IVA incluido ([RRF 4.2.a] a [RRF 4.2.n]), la autorización del apartado 3,
  limitada a los supuestos distintos de los de los apartados anteriores ([RRF 4.3]) y las cuatro
  operaciones en que no cabe ([RRF 4.4]);
* el cumplimiento material de la obligación por el destinatario o por un tercero, con los cuatro
  requisitos del apartado 2 y la comunicación previa del apartado 4 ([RRF 5.1] a [RRF 5.4]);
* el contenido obligatorio de la factura ([RRF 6.1.a] a [RRF 6.1.p]), con la descripción de las
  operaciones, el precio unitario sin Impuesto y cualquier descuento o rebaja no incluido en ese
  precio unitario ([RRF 6.1.f]), la base imponible por separado cuando se documentan varias
  operaciones ([RRF 6.2]), la omisión de los datos de base, tipo y cuota en las operaciones del
  art. 2.3.b).b').a'') ([RRF 6.3]), la consideración de factura a efectos del art. 97.Uno de la Ley
  del Impuesto ([RRF 6.4]) y el contenido añadido de las facturas de los sistemas informáticos de
  facturación, con el código «QR» y la leyenda «VERI*FACTU» ([RRF 6.5]);
* el contenido de las facturas simplificadas ([RRF 7.1.a] a [RRF 7.1.i]), la ampliación a instancia
  del destinatario empresario o del titular de un derecho tributario ([RRF 7.2], [RRF 7.3]), las
  autorizaciones para exigir menciones adicionales o para omitir las del apartado 1 y las del
  apartado 2 ([RRF 7.4]) y el contenido añadido de los sistemas informáticos ([RRF 7.5]);
* los medios de expedición y la autenticidad, integridad y legibilidad de la factura, con la
  presunción de los sistemas informáticos conformes ([RRF 8.1] a [RRF 8.4]); la factura electrónica
  obligatoria entre empresarios y profesionales, con su excepción de las facturas simplificadas
  salvo las del art. 7.2 ([RRF 8bis.1]), la exclusión por el Ministerio ([RRF 8bis.2]) y la
  acreditación de la autenticidad ([RRF 8bis.3]); el concepto de factura electrónica y el
  consentimiento del destinatario ([RRF 9.1], [RRF 9.2]); y los medios de garantía de la factura
  electrónica ([RRF 10.1.a] a [RRF 10.1.c], [RRF 10.2]);
* los plazos de expedición: en el momento de la operación y, cuando el destinatario es empresario o
  profesional, antes del día 16 del mes siguiente al devengo ([RRF 11.1]); desde el inicio de la
  expedición o transporte en las entregas del art. 75.Uno.8.º ([RRF 11.2]); y el régimen especial
  del criterio de caja ([RRF 11.3]);
* la moneda y la lengua de las facturas ([RRF 12.1], [RRF 12.2]);
* las facturas recapitulativas: operaciones de un mismo mes natural para un mismo destinatario, con
  el plazo del último día de ese mes o del día 16 del mes siguiente cuando el destinatario es
  empresario ([RRF 13.1] a [RRF 13.3]);
* los duplicados: un solo original, los dos supuestos en que cabe duplicado, la porción de base y
  cuota de cada destinatario, su eficacia y la expresión «duplicado» ([RRF 14.1] a [RRF 14.4]);
* las facturas rectificativas: las causas de los apartados 1 y 2, la excepción de la devolución de
  mercancías o envases con un suministro posterior al mismo destinatario, al mismo tipo impositivo y
  con factura por la operación en la que se entregaron ([RRF 15.1], [RRF 15.2]), el plazo de cuatro
  años ([RRF 15.3]), la identificación de las facturas rectificadas y su dispensa ([RRF 15.4]), el
  contenido de la rectificativa ([RRF 15.5]) y la sustitución o canje de facturas simplificadas
  ([RRF 15.6]);
* las particularidades de los regímenes especiales: el recibo del régimen de la agricultura,
  ganadería y pesca con sus siete datos ([RRF 16.1.a] a [RRF 16.1.g]), la prohibición de consignar
  por separado la cuota en el régimen de bienes usados y en el de agencias de viajes ([RRF 16.2.c],
  [RRF 16.3]) y las facturas separadas del recargo de equivalencia ([RRF 16.4]);
* la obligación de remisión y su plazo: en el momento de la expedición y, para el destinatario
  empresario, antes del día 16 del mes siguiente al devengo, a la operación o a la expedición según
  el caso ([RRF 17], [RRF 18]);
* la conservación: los cinco documentos del apartado 1, la extensión a los sujetos pasivos que no
  son empresarios limitada a las facturas recibidas y a los justificantes contables, el plazo de la
  LGT y el contenido original ([RRF 19.1] a [RRF 19.4]); las formas de conservación ([RRF 20.1],
  [RRF 20.2]); la conservación electrónica con acceso en línea, carga remota y transformación en
  lenguaje legible ([RRF 21.1], [RRF 21.2]); el lugar de conservación y la conservación fuera de
  España ([RRF 22.1], [RRF 22.2]); y el acceso de la Administración ([RRF 23]);
* las controversias en materia de facturación, que son de naturaleza tributaria a efectos de la
  reclamación económico-administrativa ([RRF 24]);
* la aplicación del título I a cualquier otro tributo, subvención o ayuda pública ([RRF 25]) y las
  particularidades del IRPF: obligación de los contribuyentes en estimación directa y en estimación
  objetiva por volumen de ingresos, y cumplimiento mediante el recibo del art. 16.1 ([RRF 26.1],
  [RRF 26.2]);
* las disposiciones adicionales con regla: el Impuesto General Indirecto Canario y el Impuesto sobre
  la Producción, los Servicios y la Importación ([RRF DA2]), la facturación de las entregas de
  energía eléctrica por el operador del sistema ([RRF DA3]), la facturación de las agencias de viajes
  mediadoras ([RRF DA4]) y la consideración de la SAREB como entidad de crédito a efectos del
  art. 3.2 ([RRF DA7]);
* las disposiciones del real decreto con regla: la justificación de las operaciones financieras con
  valores mobiliarios y con el extracto de la entidad de crédito ([RRF RD 2.1], [RRF RD 2.2]), el
  órgano que determina las condiciones de las entidades colaboradoras en la devolución en régimen de
  viajeros ([RRF RD 3]), la vigencia de las autorizaciones anteriores mientras no se revoquen
  expresamente ([RRF RD DT1]) y la entrada en vigor el 1 de enero de 2013 ([RRF RD DF4]).

Simplificaciones:

* Los importes van en céntimos de euro con división entera truncada, como en `LeyEspanola.LGT.Tipos`,
  de modo que «400 euros, IVA incluido» son exactamente 40000 céntimos y el umbral se comprueba sobre
  el importe con el Impuesto ya repercutido (`importeConIva`).
  Caso: una base de 330 euros al 21 % da 399,30 euros de factura y cabe en la simplificada; una base
  de 331 euros da 400,51 euros y ya no cabe.
  Fuente: art. 4.1.a) RRF (BOE-A-2012-14696): «Cuando su importe no exceda de 400 euros, Impuesto
  sobre el Valor Añadido incluido».
* Las fechas son `Fecha` (año, mes y día) de `LeyEspanola.LGT.Tipos`; el «día 16 del mes siguiente» se
  calcula con `dieciseisDelMesSiguiente` y el paso de diciembre a enero, y el «último día del mes» con
  `ultimoDiaDelMes`, que conoce los años bisiestos. El 29 de febrero desplazado a un año no bisiesto
  no se ajusta al 28 en los plazos de años, que se cuentan «de fecha a fecha».
  Caso: una factura por una operación devengada el 20 de diciembre de 2013 cumple si se expide el 15
  de enero de 2014; y la factura recapitulativa de las operaciones de febrero de 2028 a un consumidor
  final vence el 29 de febrero de 2028, último día de ese mes en año bisiesto, y no el 28.
  Fuente: art. 11.1 RRF («antes del día 16 del mes siguiente»); Ley 39/2015, de 1 de octubre, art.
  30.4 (los plazos por meses o años «se computarán de fecha a fecha»).
* El «momento de realizarse la operación» del art. 11.1 se modela como el mismo día de la operación,
  que es la granularidad de las fechas del módulo; el criterio `elMomentoDeLaOperacionExigeElMismoDia`
  recoge la lectura alternativa.
  Caso: operación el 3 de marzo y factura el 4 de marzo a un consumidor final: incumple con la
  lectura adoptada y cumple con la alternativa.
  Fuente: art. 11.1 RRF: «Las facturas deberán ser expedidas en el momento de realizarse la
  operación».
* El «territorio de aplicación del Impuesto» y el de Canarias, Ceuta y Melilla del art. 3.2 se
  modelan con campos distintos: la letra a) atiende a la localización de la operación
  (`enTerritorioDeAplicacion`, `enOtroEstadoMiembro`) y la letra b) exige además que la entidad actúe
  a través de la sede o del establecimiento permanente situado en «el citado territorio»
  (`localizadaEnElTerritorioDeAplicacionOCanariasCeutaOMelilla`,
  `sedeOEstablecimientoEnElTerritorio`).
  Caso: un seguro exento realizado por una entidad aseguradora desde su sede en Canarias no obliga a
  facturar; el mismo seguro realizado por otro empresario desde esa sede sí obliga.
  Fuente: art. 3.2.b) RRF: «se entiendan realizadas en el territorio de aplicación del Impuesto,
  Canarias, Ceuta o Melilla, estén sujetas y exentas al mismo y sean realizadas por empresarios o
  profesionales, distintos de ... a través de la sede de su actividad económica o establecimiento
  permanente situado en el citado territorio».
* El plazo de conservación del art. 19.1 es el de la LGT, que el reglamento no cifra: se recibe como
  parámetro (`aniosDelPlazoDeLaLeyGeneralTributaria`, con el valor 4 de los arts. 66 y 70.1 de la
  Ley 58/2003).
  Caso: con el valor 4, una factura devengada el 1 de febrero de 2018 debe conservarse hasta el 1 de
  febrero de 2022; con el valor 6 de la normativa mercantil, hasta 2024.
  Fuente: Ley 58/2003, de 17 de diciembre, General Tributaria, arts. 66 y 70.1.

Interpretaciones:

* El art. 2.1, párrafo segundo, obliga a facturar los pagos anticipados «a excepción de las entregas
  de bienes exentas ... artículo 25» y no dice si alcanzan a esos pagos las excepciones del art. 3.
  Interpretación: alcanzan, porque el párrafo primero del art. 2.1 impone la factura «sin más
  excepciones que las previstas en él».
  Caso: un consumidor anticipa el precio de una obra exenta del art. 20; con la lectura adoptada no
  hay factura; con la contraria, sí.
  Fuente: art. 2.1 RRF, párrafos primero y segundo, y art. 3.1 RRF, que abre sus excepciones «salvo
  en los supuestos contenidos en el apartado 2 del artículo 2».
* El art. 15.3 fija el plazo de rectificación en «cuatro años a partir del momento en que se devengó
  el Impuesto»; Interpretación: el día del cuarto aniversario todavía está en plazo, como en el
  cómputo «de fecha a fecha» de los arts. 5.1 del Código Civil y 30.4 de la Ley 39/2015, salvo que
  el criterio `elCuartoAniversarioEstaDentroDelPlazoDeRectificacion` diga lo contrario.
  Caso: devengo el 1 de febrero de 2018 y factura rectificativa el 1 de febrero de 2022: cabe con la
  lectura adoptada y no cabe con la alternativa.
  Fuente: art. 15.3 RRF; Código Civil, art. 5.1; Ley 39/2015, art. 30.4.
* El art. 6.3 permite al obligado omitir la descripción, el tipo y la cuota de las operaciones del
  art. 2.3.b).b').a'') e «indicar en su lugar ... el importe sujeto al Impuesto»; Interpretación: el
  modelo exige esa indicación alternativa en lugar de los tres datos, y no admite las dos formas a
  la vez.
  Caso: un servicio prestado a un empresario de otro Estado miembro con inversión del sujeto pasivo
  acredita su contenido con el importe sujeto por referencia a la cantidad y naturaleza; si no lo
  indica, el documento no es factura a efectos del art. 97.Uno.
  Fuente: art. 6.3 RRF y art. 6.4 RRF, que remite al art. 97.Uno de la Ley 37/1992.
* El art. 19.1, párrafo segundo, extiende el deber de conservación a quien, sin ser empresario o
  profesional, es sujeto pasivo del Impuesto, «aunque en este caso sólo alcanzará a los documentos
  que se citan en los párrafos a) y c)»; Interpretación: los párrafos a) y c) son las facturas
  recibidas y los justificantes contables, y no las copias de las facturas expedidas.
  Caso: un particular que es sujeto pasivo por inversión del sujeto pasivo conserva la factura
  recibida del proveedor, pero no tiene que conservar copia de facturas que no expide.
  Fuente: art. 19.1 RRF, párrafos a) y c).
* El art. 4.3 permite al Departamento de Gestión Tributaria autorizar la factura simplificada «en
  supuestos distintos de los señalados en los apartados anteriores»; Interpretación: el supuesto se
  identifica por la clase de operación y no por el importe, de modo que la autorización no levanta los
  umbrales de 400 y 3.000 euros de una operación que ya figura en los apartados 1 ó 2, y sólo alcanza
  a las operaciones que no son rectificativas ni ninguna de las catorce del apartado 2, cualquiera que
  sea su importe, salvo que el criterio `laAutorizacionDelArt4TresSeLimitaASupuestosDistintos` diga lo
  contrario.
  Caso: una venta al por menor de 10.000 euros con autorización del Departamento de Gestión
  Tributaria: con la lectura adoptada no cabe la simplificada, porque la venta al por menor ya es un
  supuesto del art. 4.2.a), y con la alternativa sí cabe. En cambio, un servicio no incluido en el
  apartado 2 por 10.000 euros cabe como simplificada con cualquiera de las dos lecturas.
  Fuente: art. 4.3 RRF (BOE-A-2012-14696): «podrá autorizar la expedición de facturas simplificadas,
  en supuestos distintos de los señalados en los apartados anteriores», frente a los apartados 1 y 2,
  que son los que cifran el importe en 400 y 3.000 euros, IVA incluido.

Laguna:

* El art. 11.1, párrafo segundo, cuenta el plazo desde «el devengo del Impuesto correspondiente a la
  citada operación», pero el art. 2.1 obliga a facturar también por las operaciones no sujetas, que no
  tienen devengo: el reglamento no dice desde cuándo se cuenta entonces. El modelo recibe la fecha del
  devengo como dato (`fechaDelDevengo`) y no la deduce.

No formalizado:

* [RRF preámbulo] no formalizado: expone los motivos de la Directiva 2010/45/UE y los objetivos de la
  norma, sin regla de conducta.
* [RRF RD 1] no formalizado: se limita a aprobar el reglamento cuyo texto se inserta.
* [RRF RD DF1] no formalizado: declara el título competencial del art. 149.1.14.ª de la Constitución,
  sin regla de decisión.
* [RRF RD DF2] no formalizado: declara la incorporación de la Directiva 2010/45/UE, sin regla.
* [RRF RD DF3] no formalizado: autoriza al Ministro para dictar normas de desarrollo, sin plazo ni
  condición comprobable.
* [RRF DA1] no formalizado: declara que el reglamento se entiende sin perjuicio de otros deberes de
  facturación del ámbito mercantil, financiero, asegurador y de consumo, que no regula.
* [RRF DA2] parcialmente formalizado: el párrafo tercero fija el cálculo del IGIC incluido en el
  precio de las agencias de viajes; los párrafos primero y segundo son remisiones a la normativa
  canaria y de Ceuta y Melilla, sin regla propia.
* [RRF DA3] parcialmente formalizado: los apartados 2 y 3 atribuyen al operador del sistema la
  expedición de las facturas en nombre y por cuenta de los suministradores; los apartados 1 y 4 a 7
  describen la declaración anual y la contraparte central, sin regla comprobable en este modelo.
* [RRF DA4] parcialmente formalizado: el apartado 2.c) exige serie separada y los datos de la agencia
  en lugar de los del prestador; el plazo de un mes del apartado 4 y el libro registro del apartado 6
  quedan fuera por depender de un libro cuya llevanza no se formaliza aquí.
* [RRF DA5] no formalizado: sustituye las referencias al reglamento derogado por las del reglamento
  vigente, sin regla de conducta.
* [RRF DA6] no formalizado: atribuye a la Comisión Nacional de Energía la expedición de facturas en
  nombre y por cuenta de los productores, con la misma estructura que la DA3, que ya se formaliza.
* [RRF DT1] no formalizado: dispensa de una nueva comunicación cuando la expedición o conservación
  por un tercero ya estaba autorizada; el modelo no lleva el registro de autorizaciones anteriores.
* [RRF RD DD] no formalizado: deroga el Reglamento de facturación de 2003 y dos preceptos del Real
  Decreto 1496/2003, sin regla de conducta.
* [RRF RD DT2] no formalizado: mantiene la vigencia de las tablas de devolución de las entidades
  colaboradoras hasta su nueva regulación, sin plazo ni condición comprobable.
-/

namespace LeyEspanola.LGT.ReglamentoFacturacion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 2.1: los pagos anticipados obligan a facturar «a excepción de las entregas de bienes
  exentas ... artículo 25» y el texto no dice si además alcanzan a esos pagos las excepciones del
  art. 3. `true` = alcanzan, porque el párrafo primero impone la factura «sin más excepciones que las
  previstas en él» (lectura adoptada); `false` = el párrafo segundo es la única excepción y cualquier
  pago anticipado obliga a facturar.
  Caso: un consumidor anticipa el precio de una obra exenta del art. 20; con `true` no hay factura y
  con `false`, sí.
  Fuente: art. 2.1 RRF, párrafos primero y segundo, y art. 3.1 RRF. -/
  lasExcepcionesDelArt3AlcanzanALosPagosAnticipados : Bool := true
  /-- Art. 11.1: las facturas se expiden «en el momento de realizarse la operación»; el texto no
  precisa si es el mismo día o si cabe cualquier día posterior. `true` = el mismo día (lectura
  adoptada); `false` = hasta el último día del mes de la operación.
  Caso: operación el 3 de marzo y factura el 4 de marzo a un consumidor final: con `true` incumple el
  plazo y con `false` lo cumple.
  Fuente: art. 11.1 RRF: «Las facturas deberán ser expedidas en el momento de realizarse la
  operación». -/
  elMomentoDeLaOperacionExigeElMismoDia : Bool := true
  /-- Art. 15.3: la rectificación cabe «siempre que no hubiesen transcurrido cuatro años a partir del
  momento en que se devengó el Impuesto». `true` = el día del cuarto aniversario aún está en plazo,
  como en el cómputo «de fecha a fecha» del art. 5.1 del Código Civil (lectura adoptada); `false` =
  ese día ya ha transcurrido el plazo.
  Caso: devengo el 1 de febrero de 2018 y factura rectificativa el 1 de febrero de 2022: con `true`
  cabe y con `false` no.
  Fuente: art. 15.3 RRF; Código Civil, art. 5.1; Ley 39/2015, art. 30.4. -/
  elCuartoAniversarioEstaDentroDelPlazoDeRectificacion : Bool := true
  /-- Art. 4.3: el Departamento de Gestión Tributaria puede autorizar la factura simplificada «en
  supuestos distintos de los señalados en los apartados anteriores». `true` = el supuesto se identifica
  por la clase de operación, de modo que la autorización no levanta los umbrales de 400 y 3.000 euros
  de una operación que ya figura en los apartados 1 ó 2 (lectura adoptada); `false` = la autorización
  alcanza también a esas operaciones cuando su importe excede del umbral.
  Caso: una venta al por menor de 10.000 euros con autorización del Departamento de Gestión
  Tributaria: con `true` no cabe la simplificada y con `false`, sí.
  Fuente: art. 4.3 RRF (BOE-A-2012-14696): «podrá autorizar la expedición de facturas simplificadas,
  en supuestos distintos de los señalados en los apartados anteriores». -/
  laAutorizacionDelArt4TresSeLimitaASupuestosDistintos : Bool := true

/-! ## Fechas: el día 16 del mes siguiente, el último día del mes y los años -/

/-- Año bisiesto del calendario gregoriano. -/
def esBisiesto (anio : Nat) : Bool :=
  (anio % 4 == 0 && anio % 100 != 0) || anio % 400 == 0

/-- Días del mes `mes` del año `anio`; cero si el mes no existe. -/
def diasDelMes (anio mes : Nat) : Nat :=
  match mes with
  | 1 => 31
  | 2 => if esBisiesto anio then 29 else 28
  | 3 => 31
  | 4 => 30
  | 5 => 31
  | 6 => 30
  | 7 => 31
  | 8 => 31
  | 9 => 30
  | 10 => 31
  | 11 => 30
  | 12 => 31
  | _ => 0

/-- Último día del mes `mes` del año `anio`. -/
def ultimoDiaDelMes (anio mes : Nat) : Fecha := ⟨anio, mes, diasDelMes anio mes⟩

/-- Primer día del mes siguiente, conservando el año. -/
def mesSiguiente (f : Fecha) : Fecha :=
  if f.mes = 12 then ⟨f.anio + 1, 1, f.dia⟩ else ⟨f.anio, f.mes + 1, f.dia⟩

/-- [RRF 11] [RRF 13] [RRF 18] Día 16 del mes siguiente a `f`: vencimiento del plazo. -/
def dieciseisDelMesSiguiente (f : Fecha) : Fecha :=
  { mesSiguiente f with dia := 16 }

/-- Fecha desplazada `n` años conservando el mes y el día (cómputo «de fecha a fecha»). -/
def aniosDespues (f : Fecha) (n : Nat) : Fecha :=
  { f with anio := f.anio + n }

/-- [RRF 11] [RRF 13] [RRF 18] `f` es anterior al día 16 del mes siguiente a `d`. -/
def AntesDelDiaDieciseisDelMesSiguiente (d f : Fecha) : Prop :=
  Fecha.lt f (dieciseisDelMesSiguiente d) = true

instance (d f : Fecha) : Decidable (AntesDelDiaDieciseisDelMesSiguiente d f) := by
  unfold AntesDelDiaDieciseisDelMesSiguiente
  infer_instance

/-- [RRF 13.2] `f` no pasa del último día del mes natural de `d`. -/
def HastaElUltimoDiaDelMesDe (d f : Fecha) : Prop :=
  Fecha.le f (ultimoDiaDelMes d.anio d.mes) = true

instance (d f : Fecha) : Decidable (HastaElUltimoDiaDelMesDe d f) := by
  unfold HastaElUltimoDiaDelMesDe
  infer_instance

/-- [RRF 15.3] [RRF DT2] `f` no va más allá del mismo día y mes `n` años después de `d`. -/
def DentroDeAnios (n : Nat) (d f : Fecha) : Prop :=
  Fecha.le d f = true ∧ Fecha.le f (aniosDespues d n) = true

instance (n : Nat) (d f : Fecha) : Decidable (DentroDeAnios n d f) := by
  unfold DentroDeAnios
  infer_instance

/-! ## Comprobaciones de las fechas -/

/-- [Simplificación: los años bisiestos] Febrero de 2028 tiene 29 días y marzo, 31. -/
example : diasDelMes 2028 2 = 29 ∧ diasDelMes 2028 3 = 31 := by
  refine ⟨by decide, by decide⟩

/-- [Simplificación: los años bisiestos] 2100 no es bisiesto, porque es divisible por 100 y no por
400. -/
example : esBisiesto 2100 = false := by decide

/-- [Simplificación: los años bisiestos] El último día de febrero de 2027 es el 28. -/
example : ultimoDiaDelMes 2027 2 = ⟨2027, 2, 28⟩ := by decide

/-- [RRF 11.1] El día 16 del mes siguiente a una operación de diciembre cae en enero del año
siguiente. -/
example : dieciseisDelMesSiguiente ⟨2013, 12, 20⟩ = ⟨2014, 1, 16⟩ := by decide

/-- [RRF 11.1] El de una operación de enero se queda en febrero del mismo año. -/
example : dieciseisDelMesSiguiente ⟨2013, 1, 20⟩ = ⟨2013, 2, 16⟩ := by decide

/-- [RRF 15.3] Cuatro años después del 1 de febrero de 2018 es el 1 de febrero de 2022. -/
example : aniosDespues ⟨2018, 2, 1⟩ 4 = ⟨2022, 2, 1⟩ := by decide

/-- [RRF 11.1] El 15 de enero de 2014 es anterior al día 16 del mes siguiente a un devengo del 20 de
diciembre de 2013. -/
example : AntesDelDiaDieciseisDelMesSiguiente ⟨2013, 12, 20⟩ ⟨2014, 1, 15⟩ := by decide

/-- [RRF 11.1] El 16 de enero de 2014 ya no lo es: el plazo vence ese día. -/
example : ¬ AntesDelDiaDieciseisDelMesSiguiente ⟨2013, 12, 20⟩ ⟨2014, 1, 16⟩ := by decide

/-- [RRF 13.2] El último día de febrero de 2028 es el 29. -/
example : ultimoDiaDelMes 2028 2 = ⟨2028, 2, 29⟩ := by decide

/-- [RRF 13.2] El 31 de enero está dentro del mes natural de una operación del 5 de enero. -/
example : HastaElUltimoDiaDelMesDe ⟨2028, 1, 5⟩ ⟨2028, 1, 31⟩ := by decide

/-- [RRF 13.2] El 1 de febrero ya no. -/
example : ¬ HastaElUltimoDiaDelMesDe ⟨2028, 1, 5⟩ ⟨2028, 2, 1⟩ := by decide

/-- [RRF 15.3] El mismo día y mes cuatro años después está dentro del plazo. -/
example : DentroDeAnios 4 ⟨2018, 2, 1⟩ ⟨2022, 2, 1⟩ := by decide

/-- [RRF 15.3] Un día más tarde queda fuera. -/
example : ¬ DentroDeAnios 4 ⟨2018, 2, 1⟩ ⟨2022, 2, 2⟩ := by decide

/-- El día 16 del mes siguiente a una fecha de diciembre cae en enero del año siguiente. -/
theorem dieciseisDeDiciembrePasaAlAnioSiguiente (anio dia : Nat) :
    dieciseisDelMesSiguiente ⟨anio, 12, dia⟩ = ⟨anio + 1, 1, 16⟩ := by
  simp [dieciseisDelMesSiguiente, mesSiguiente]

/-- El día 16 del mes siguiente a una fecha de enero cae en febrero del mismo año. -/
theorem dieciseisDeEneroSeQuedaEnElAnio (anio dia : Nat) :
    dieciseisDelMesSiguiente ⟨anio, 1, dia⟩ = ⟨anio, 2, 16⟩ := by
  simp [dieciseisDelMesSiguiente, mesSiguiente]

/-! ## Título preliminar: el deber de documentar las operaciones (art. 1) -/

/-- [RRF 1] Clase de sujeto a la que el reglamento impone el deber de expedir, entregar y conservar
justificantes. -/
inductive ClaseDeObligado where
  /-- [RRF 1] Empresario o profesional que realiza las operaciones en el desarrollo de su actividad. -/
  | empresarioOProfesional
  /-- [RRF 1] «Otras personas y entidades que no tengan la condición de empresarios o profesionales»,
  obligadas «en los términos establecidos en este Reglamento». -/
  | otraPersonaOEntidad
  /-- [RRF 1] Sujeto no alcanzado por el reglamento. -/
  | noAlcanzado
  deriving Repr, DecidableEq, BEq

/-- [RRF 1] ¿Alcanza al sujeto el deber de expedir y conservar factura u otros justificantes? -/
def alcanzadoPorElDeberDeFacturar : ClaseDeObligado → Bool
  | .empresarioOProfesional => true
  | .otraPersonaOEntidad => true
  | .noAlcanzado => false

/-- [RRF 1] El empresario o profesional está obligado a expedir y entregar factura y a conservar copia
o matriz de las facturas expedidas. -/
example : alcanzadoPorElDeberDeFacturar .empresarioOProfesional = true := by decide

/-- [RRF 1] El régimen alcanza también a quien no es empresario o profesional, en los términos del
reglamento. -/
example : alcanzadoPorElDeberDeFacturar .otraPersonaOEntidad = true := by decide

/-- [RRF 1] Quien no realiza operaciones en el desarrollo de una actividad empresarial o profesional
queda fuera del deber de facturar. -/
example : alcanzadoPorElDeberDeFacturar .noAlcanzado = false := by decide

/-! ## Capítulo I: supuestos de expedición de factura (arts. 2 a 5) -/

/-- [RRF 2.2] Supuestos en que la factura es obligatoria «en todo caso», con independencia de las
excepciones del art. 3. -/
inductive SupuestoDeFacturaObligatoria where
  /-- [RRF 2.2.a] El destinatario es un empresario o profesional que actúa como tal. -/
  | destinatarioEmpresario
  /-- [RRF 2.2.a] El destinatario exige la factura para el ejercicio de un derecho de naturaleza
  tributaria. -/
  | destinatarioQueLoExige
  /-- [RRF 2.2.b] Entrega de bienes destinados a otro Estado miembro del art. 25 de la Ley del
  Impuesto. -/
  | entregaDestinadaAOtroEstadoMiembro
  /-- [RRF 2.2.c] Entrega del art. 68.Tres.a) y cinco de la Ley del Impuesto realizada en el
  territorio de aplicación, salvo que le resulte aplicable el régimen especial de la sección 3.ª del
  capítulo XI del título IX y el Estado miembro de identificación no sea España: entonces decide ese
  Estado. -/
  | entregaDelArt68Tres
  /-- [RRF 2.2.d] Entrega de bienes expedidos o transportados fuera de la Comunidad Europea, salvo en
  las tiendas libres de impuestos. -/
  | entregaFueraDeLaComunidad
  /-- [RRF 2.2.e] Entrega de bienes que han de ser objeto de instalación o montaje antes de su puesta
  a disposición. -/
  | entregaConInstalacionOMontaje
  /-- [RRF 2.2.f] Destinatario que es persona jurídica que no actúa como empresario o profesional, o
  Administración Pública del art. 2 de la Ley 39/2015. -/
  | personaJuridicaOAdministracionPublica
  deriving Repr, DecidableEq, BEq

/-- [RRF 3.2] [RRF DA7] Entidad que realiza las prestaciones de servicios financieros y de seguros
del art. 20.uno.16.º y 18.º de la Ley del Impuesto. -/
inductive Entidad where
  /-- [RRF 3.2.b] Entidad aseguradora. -/
  | aseguradora
  /-- [RRF 3.2.b] Sociedad gestora de instituciones de inversión colectiva. -/
  | gestoraDeInstitucionesDeInversionColectiva
  /-- [RRF 3.2.b] Entidad gestora de fondos de pensiones. -/
  | gestoraDeFondosDePensiones
  /-- [RRF 3.2.b] Fondo de titulización o su sociedad gestora. -/
  | fondoDeTitulizacionOSuGestora
  /-- [RRF 3.2.b] Entidad de crédito. -/
  | entidadDeCredito
  /-- [RRF DA7] Sociedad de Gestión de Activos Procedentes de la Reestructuración Bancaria. -/
  | sociedadDeGestionDeActivosProcedentesDeLaReestructuracionBancaria
  /-- [RRF 3.2.b] Cualquier otro empresario o profesional. -/
  | otroEmpresario
  deriving Repr, DecidableEq, BEq

/-- [RRF DA7] La SAREB tiene la consideración de entidad de crédito a efectos del art. 3.2. -/
def esEntidadDeCredito : Entidad → Bool
  | .entidadDeCredito => true
  | .sociedadDeGestionDeActivosProcedentesDeLaReestructuracionBancaria => true
  | _ => false

/-- [RRF 3.2.b] Entidad excluida de la excepción de los servicios financieros y de seguros: las
enumeradas en la letra b), entre ellas la SAREB por la DA7. -/
def esEntidadExcluidaDeLaExcepcion : Entidad → Bool
  | .aseguradora => true
  | .gestoraDeInstitucionesDeInversionColectiva => true
  | .gestoraDeFondosDePensiones => true
  | .fondoDeTitulizacionOSuGestora => true
  | .entidadDeCredito => true
  | .sociedadDeGestionDeActivosProcedentesDeLaReestructuracionBancaria => true
  | .otroEmpresario => false

/-- [RRF 3] Excepción a la obligación de expedir factura. -/
inductive ExcepcionAExpedir where
  /-- [RRF 3.1.a] Operación exenta del Impuesto por el art. 20 de su ley reguladora. -/
  | operacionExentaDelArt20
  /-- [RRF 3.1.b] Operación sujeta al régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  /-- [RRF 3.1.c] Operación acogida al régimen simplificado. -/
  | regimenSimplificado
  /-- [RRF 3.1.d] Operación autorizada por el Departamento de Gestión Tributaria. -/
  | autorizacionDeGestionTributaria
  /-- [RRF 3.2] Servicios financieros y de seguros del art. 20.uno.16.º y 18.º. -/
  | serviciosFinancierosYDeSeguros
  /-- [RRF 3.3] Actividad acogida al régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaYPesca
  deriving Repr, DecidableEq, BEq

/-- [RRF 2] [RRF 3] Datos de la operación que deciden si nace la obligación de expedir factura. -/
structure Operacion where
  /-- [RRF 1] Clase de obligado a la expedición. -/
  obligado : ClaseDeObligado := .empresarioOProfesional
  /-- [RRF 2.2] Supuesto que obliga a facturar en todo caso, si concurre. -/
  supuesto : Option SupuestoDeFacturaObligatoria := none
  /-- [RRF 2.2.d] La entrega fuera de la Comunidad se realiza en una tienda libre de impuestos. -/
  tiendaLibreDeImpuestos : Bool := false
  /-- [RRF 2.2.c] A la entrega del art. 68.Tres le resulta aplicable el régimen especial de la
  sección 3.ª del capítulo XI del título IX de la Ley del Impuesto. -/
  regimenDeLaSeccionTerceraDelCapituloXI : Bool := false
  /-- [RRF 2.2.c] El Estado miembro de identificación de ese régimen especial es el Reino de España. -/
  estadoMiembroDeIdentificacionEsEspana : Bool := true
  /-- [RRF 2.2.c] El Estado miembro de identificación, distinto de España, determina que existe
  obligación de expedir factura. Es un dato externo: lo fija ese Estado, no este reglamento. -/
  elEstadoDeIdentificacionExigeFactura : Bool := true
  /-- [RRF 2.1] Pago recibido antes de la realización de la entrega o prestación. -/
  pagoAnticipado : Bool := false
  /-- [RRF 2.1] La entrega de bienes está exenta por el art. 25 de la Ley del Impuesto. -/
  entregaExentaDelArt25 : Bool := false
  /-- [RRF 3.1.a] Operación exenta del Impuesto por el art. 20 de su ley reguladora. -/
  exentaDelArt20 : Bool := false
  /-- [RRF 3.1.a] La exención es una de las que obligan a facturar del art. 20.Uno (2.º, 3.º, 4.º,
  5.º, 15.º, 20.º, 22.º, 24.º, 25.º y 28.º). -/
  exencionQueObligaAFacturar : Bool := false
  /-- [RRF 3.1.b] Operación sujeta al régimen especial del recargo de equivalencia. -/
  recargoDeEquivalencia : Bool := false
  /-- [RRF 3.1.b] Entrega de inmueble sujeta y no exenta. -/
  entregaDeInmuebleSujetaYNoExenta : Bool := false
  /-- [RRF 3.1.c] Operación acogida al régimen simplificado. -/
  regimenSimplificado : Bool := false
  /-- [RRF 3.1.c] Las cuotas devengadas se determinan en atención al volumen de ingresos. -/
  cuotasPorVolumenDeIngresos : Bool := false
  /-- [RRF 3.1.c] Transmisión de activos fijos del art. 123.Uno.B).3.º de la Ley del Impuesto. -/
  transmisionDeActivoFijo : Bool := false
  /-- [RRF 3.1.d] Autorización del Departamento de Gestión Tributaria para no expedir factura. -/
  autorizacionParaNoExpedir : Bool := false
  /-- [RRF 3.2] Prestación de los servicios financieros y de seguros del art. 20.uno.16.º y 18.º. -/
  servicioFinancieroOSeguro : Bool := false
  /-- [RRF 3.2] Entidad que realiza la prestación. -/
  entidad : Entidad := .otroEmpresario
  /-- [RRF 3.2.a] La operación se entiende realizada en el territorio de aplicación del Impuesto. -/
  enTerritorioDeAplicacion : Bool := true
  /-- [RRF 3.2.a] La operación se entiende realizada en otro Estado miembro de la Unión Europea. -/
  enOtroEstadoMiembro : Bool := false
  /-- [RRF 3.2] La operación está sujeta al Impuesto. -/
  sujeta : Bool := true
  /-- [RRF 3.2] La operación está exenta del Impuesto. -/
  exenta : Bool := false
  /-- [RRF 3.2.b] Conforme a las reglas de localización, la operación se entiende realizada en el
  territorio de aplicación del Impuesto, Canarias, Ceuta o Melilla. -/
  localizadaEnElTerritorioDeAplicacionOCanariasCeutaOMelilla : Bool := false
  /-- [RRF 3.2.b] La entidad actúa a través de la sede de su actividad económica o de un
  establecimiento permanente situado en el citado territorio. -/
  sedeOEstablecimientoEnElTerritorio : Bool := false
  /-- [RRF 3.3] Actividad acogida al régimen especial de la agricultura, ganadería y pesca. -/
  agriculturaGanaderiaYPesca : Bool := false
  /-- [RRF 3.3] Entrega de inmuebles del art. 129.uno, párrafo segundo, de la Ley del Impuesto. -/
  entregaDeInmuebleDelArt129 : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 2.2.c] [RRF 2.2.d] El supuesto concurre si la entrega no se hace en una tienda libre de
impuestos y, en la entrega del art. 68.Tres, si no la decide el Estado miembro de identificación del
régimen especial de la sección 3.ª del capítulo XI del título IX: cuando ese Estado no es España,
la obligación de expedir factura es la que él fije. -/
def concurreElSupuesto (op : Operacion) (s : SupuestoDeFacturaObligatoria) : Bool :=
  match s with
  | .entregaFueraDeLaComunidad => !op.tiendaLibreDeImpuestos
  | .entregaDelArt68Tres =>
      if op.regimenDeLaSeccionTerceraDelCapituloXI && !op.estadoMiembroDeIdentificacionEsEspana then
        op.elEstadoDeIdentificacionExigeFactura
      else true
  | _ => true

/-- [RRF 3.2] La excepción de los servicios financieros y de seguros decae, y vuelve la obligación de
facturar, cuando la operación se entiende realizada en el territorio de aplicación o en otro Estado
miembro y está sujeta y no exenta, o cuando se realiza desde la sede o establecimiento de una entidad
distinta de las excluidas y está sujeta y exenta. -/
def elServicioFinancieroObligaAFacturar (op : Operacion) : Bool :=
  ((op.enTerritorioDeAplicacion || op.enOtroEstadoMiembro) && op.sujeta && !op.exenta) ||
    (op.localizadaEnElTerritorioDeAplicacionOCanariasCeutaOMelilla &&
      op.sedeOEstablecimientoEnElTerritorio && op.sujeta && op.exenta &&
      !(esEntidadExcluidaDeLaExcepcion op.entidad))

/-- [RRF 3] Excepciones que concurren en la operación. Se acumulan las que el texto reconoce, sin
inventar un orden de preferencia entre ellas. -/
def excepcionesAplicables (op : Operacion) : List ExcepcionAExpedir :=
  (if op.supuesto.isSome then [] else
    (if op.agriculturaGanaderiaYPesca && !op.entregaDeInmuebleDelArt129 then
      [.agriculturaGanaderiaYPesca] else []) ++
    (if op.servicioFinancieroOSeguro && !(elServicioFinancieroObligaAFacturar op) then
      [.serviciosFinancierosYDeSeguros] else []) ++
    (if op.exentaDelArt20 && !op.exencionQueObligaAFacturar && !op.servicioFinancieroOSeguro then
      [.operacionExentaDelArt20] else []) ++
    (if op.recargoDeEquivalencia && !op.entregaDeInmuebleSujetaYNoExenta then
      [.recargoDeEquivalencia] else []) ++
    (if op.regimenSimplificado && !op.cuotasPorVolumenDeIngresos && !op.transmisionDeActivoFijo then
      [.regimenSimplificado] else []) ++
    (if op.autorizacionParaNoExpedir then [.autorizacionDeGestionTributaria] else []))

/-- [RRF 3] ¿Concurre alguna excepción a la obligación de expedir factura? -/
def hayExcepcion (op : Operacion) : Bool :=
  !(excepcionesAplicables op).isEmpty

/-- [RRF 2] [RRF 3] ¿Nace la obligación de expedir factura por la operación? Los supuestos del
art. 2.2 se imponen a las excepciones del art. 3, que el propio art. 3.1 excluye para ellos. -/
def debeExpedirFactura (op : Operacion) (c : Criterios := {}) : Bool :=
  if op.obligado = .noAlcanzado then false
  else if op.supuesto.isSome then
    (match op.supuesto with
      | some s => concurreElSupuesto op s
      | none => true)
  else if op.pagoAnticipado then
    (if op.entregaExentaDelArt25 then false
     else if c.lasExcepcionesDelArt3AlcanzanALosPagosAnticipados then !(hayExcepcion op) else true)
  else !(hayExcepcion op)

/-- [RRF 2] [RRF 3] La obligación de expedir factura, como proposición decidible. -/
def DebeExpedirFactura (op : Operacion) (c : Criterios := {}) : Prop :=
  debeExpedirFactura op c = true

instance (op : Operacion) (c : Criterios) : Decidable (DebeExpedirFactura op c) := by
  unfold DebeExpedirFactura
  infer_instance

/-! ## Comprobaciones de los arts. 2 y 3 -/

/-- [RRF 2.1] Un empresario que entrega bienes a un consumidor final expide factura. -/
example : debeExpedirFactura {} = true := by decide

/-- [RRF 2.2.a] La operación cuyo destinatario es un empresario obliga a facturar. -/
example : debeExpedirFactura { supuesto := some .destinatarioEmpresario } = true := by decide

/-- [RRF 2.2.d] La entrega en tienda libre de impuestos no es el supuesto de la letra d). -/
example : debeExpedirFactura
    { supuesto := some .entregaFueraDeLaComunidad, tiendaLibreDeImpuestos := true } = false := by
  decide

/-- [RRF 2.2.c] La entrega del art. 68.Tres con España como Estado miembro de identificación obliga a
facturar. -/
example : debeExpedirFactura
    { supuesto := some .entregaDelArt68Tres,
      regimenDeLaSeccionTerceraDelCapituloXI := true } = true := by decide

/-- [RRF 2.2.c] Fuera del régimen especial de la sección 3.ª, el Estado de identificación no decide y
la entrega obliga a facturar aunque no sea España. -/
example : debeExpedirFactura
    { supuesto := some .entregaDelArt68Tres,
      estadoMiembroDeIdentificacionEsEspana := false,
      elEstadoDeIdentificacionExigeFactura := false } = true := by decide

/-- [RRF 2.2.c] Si el régimen especial se aplica y el Estado de identificación no es España, ese
Estado decide: cuando no exige factura, este reglamento no la impone. -/
example : debeExpedirFactura
    { supuesto := some .entregaDelArt68Tres, regimenDeLaSeccionTerceraDelCapituloXI := true,
      estadoMiembroDeIdentificacionEsEspana := false,
      elEstadoDeIdentificacionExigeFactura := false } = false := by decide

/-- [RRF 2.2.c] Y cuando ese Estado sí la exige, la entrega obliga a facturar. -/
example : debeExpedirFactura
    { supuesto := some .entregaDelArt68Tres, regimenDeLaSeccionTerceraDelCapituloXI := true,
      estadoMiembroDeIdentificacionEsEspana := false } = true := by decide

/-- [RRF 2.2.c] En la entrega del art. 68.Tres con el régimen especial de la sección 3.ª y un Estado
de identificación distinto de España, la obligación de facturar es la que fija ese Estado: este
reglamento no la afirma ni la niega por sí solo. -/
theorem laSalvedadDelEstadoDeIdentificacionDesplazaLaDecision (op : Operacion)
    (h : op.regimenDeLaSeccionTerceraDelCapituloXI = true)
    (h2 : op.estadoMiembroDeIdentificacionEsEspana = false) :
    concurreElSupuesto op .entregaDelArt68Tres = op.elEstadoDeIdentificacionExigeFactura := by
  simp [concurreElSupuesto, h, h2]

/-- [RRF 3.1.a] La operación exenta del art. 20 a un consumidor no obliga a facturar. -/
example : debeExpedirFactura { exentaDelArt20 := true } = false := by decide

/-- [RRF 3.1.a] La exención del art. 20.Uno que obliga a facturar no exime. -/
example : debeExpedirFactura { exentaDelArt20 := true, exencionQueObligaAFacturar := true } = true := by
  decide

/-- [RRF 3.1.b] El recargo de equivalencia exime de facturar. -/
example : debeExpedirFactura { recargoDeEquivalencia := true } = false := by decide

/-- [RRF 3.1.b] Pero no exime en las entregas de inmuebles sujetas y no exentas. -/
example : debeExpedirFactura
    { recargoDeEquivalencia := true, entregaDeInmuebleSujetaYNoExenta := true } = true := by decide

/-- [RRF 3.1.c] El régimen simplificado exime, salvo cuando las cuotas se determinan por el volumen
de ingresos. -/
example : debeExpedirFactura { regimenSimplificado := true } = false ∧
    debeExpedirFactura { regimenSimplificado := true, cuotasPorVolumenDeIngresos := true } = true := by
  refine ⟨by decide, by decide⟩

/-- [RRF 3.1.c] El régimen simplificado no exime en las transmisiones de activos fijos. -/
example : debeExpedirFactura
    { regimenSimplificado := true, transmisionDeActivoFijo := true } = true := by decide

/-- [RRF 3.1.d] La autorización del Departamento de Gestión Tributaria exime de facturar. -/
example : debeExpedirFactura { autorizacionParaNoExpedir := true } = false := by decide

/-- [RRF 3.3] El régimen de la agricultura, ganadería y pesca exime de facturar. -/
example : debeExpedirFactura { agriculturaGanaderiaYPesca := true } = false := by decide

/-- [RRF 3.3] Salvo por las entregas de inmuebles del art. 129.uno. -/
example : debeExpedirFactura
    { agriculturaGanaderiaYPesca := true, entregaDeInmuebleDelArt129 := true } = true := by decide

/-- [RRF 3.2.a] El seguro exento realizado en el territorio de aplicación está sujeto y no exento: sí
obliga. -/
example : debeExpedirFactura
    { servicioFinancieroOSeguro := true, entidad := .aseguradora, enTerritorioDeAplicacion := true,
      sujeta := true, exenta := false } = true := by decide

/-- [RRF 3.2.a] El mismo seguro no sujeto no obliga a facturar. -/
example : debeExpedirFactura
    { servicioFinancieroOSeguro := true, entidad := .aseguradora, enTerritorioDeAplicacion := true,
      sujeta := false } = false := by decide

/-- [RRF 2] Sin pago anticipado, el criterio de los pagos anticipados no altera el resultado: la
cuestión que el art. 2.1 deja abierta sólo se plantea en los anticipos. -/
theorem elCriterioDeLosPagosAnticipadosSoloAfectaALosAnticipos (op : Operacion)
    (h : op.pagoAnticipado = false) (c c' : Criterios) :
    debeExpedirFactura op c = debeExpedirFactura op c' := by
  simp [debeExpedirFactura, h]

/-- [RRF 2.2.a] Una operación exenta del art. 20 cuyo destinatario es un empresario obliga a facturar,
porque el supuesto del art. 2.2.a) se impone a la excepción del art. 3.1.a). -/
theorem elSupuestoDelArt2DosVenceALaExcepcion (op : Operacion) (c : Criterios)
    (h : op.obligado = .empresarioOProfesional) (s : SupuestoDeFacturaObligatoria)
    (hs : op.supuesto = some s) (hc : concurreElSupuesto op s = true) :
    debeExpedirFactura op c = true := by
  simp [debeExpedirFactura, h, hs, hc]

/-- [RRF 2.2.a] Con destinatario empresario, la operación exenta también obliga a facturar, cualquiera
que sea la lectura de los pagos anticipados. -/
theorem elDestinatarioEmpresarioObligaAFacturarAunqueLaOperacionEsteExenta (c : Criterios) :
    debeExpedirFactura
      { supuesto := some .destinatarioEmpresario, exentaDelArt20 := true } c = true := by
  simp [debeExpedirFactura, concurreElSupuesto]

/-- [RRF 2.1] El pago anticipado de una entrega exenta del art. 25 de la Ley del Impuesto no obliga a
facturar. -/
theorem elPagoAnticipadoDeUnaEntregaExentaDelArt25NoObligaAFacturar (c : Criterios) :
    debeExpedirFactura { pagoAnticipado := true, entregaExentaDelArt25 := true } c = false := by
  simp [debeExpedirFactura]

/-- [RRF 2.1] El pago anticipado de una operación no exenta obliga a facturar, sin que el criterio de
los pagos anticipados lo altere. -/
theorem elPagoAnticipadoDeUnaOperacionNoExentaObligaAFacturar (c : Criterios) :
    debeExpedirFactura { pagoAnticipado := true } c = true := by
  simp [debeExpedirFactura, excepcionesAplicables, hayExcepcion]

/-- [RRF 2.1] [Criterios.lasExcepcionesDelArt3AlcanzanALosPagosAnticipados] El anticipo de una obra
exenta depende de la lectura: con la adoptada no hay factura y con la alternativa sí. -/
theorem elPagoAnticipadoDeUnaOperacionExentaDependeDelCriterio (c : Criterios) :
    debeExpedirFactura { pagoAnticipado := true, exentaDelArt20 := true } c =
      (if c.lasExcepcionesDelArt3AlcanzanALosPagosAnticipados then false else true) := by
  simp [debeExpedirFactura, excepcionesAplicables, hayExcepcion]

/-- [RRF 3.2.b] [RRF DA7] La SAREB es entidad de crédito y por eso queda excluida de la excepción de
los servicios financieros y de seguros. -/
theorem laSarebEsEntidadDeCredito : esEntidadDeCredito
    .sociedadDeGestionDeActivosProcedentesDeLaReestructuracionBancaria = true := by decide

/-- [RRF 3.2.b] El empresario que no es ninguna de las entidades excluidas y presta el servicio
exento desde su sede en el territorio sí tiene que facturar, porque la letra b) levanta la excepción
para él. -/
theorem otroEmpresarioTieneQueFacturarLosServiciosFinancierosExentos (c : Criterios) :
    debeExpedirFactura
      { servicioFinancieroOSeguro := true, sujeta := true, exenta := true,
        localizadaEnElTerritorioDeAplicacionOCanariasCeutaOMelilla := true,
        sedeOEstablecimientoEnElTerritorio := true, entidad := .otroEmpresario } c = true := by
  rw [elCriterioDeLosPagosAnticipadosSoloAfectaALosAnticipos _ rfl c {}]
  decide

/-- [RRF 3.2.b] [RRF DA7] La SAREB, a la que la DA7 da la consideración de entidad de crédito, queda
fuera de la letra b) y por eso no tiene que facturar los servicios financieros exentos que presta
desde su sede: recibe el mismo trato que las entidades de crédito. -/
theorem laSarebNoTieneQueFacturarLosServiciosFinancierosExentos (c : Criterios) :
    debeExpedirFactura
      { servicioFinancieroOSeguro := true, sujeta := true, exenta := true,
        localizadaEnElTerritorioDeAplicacionOCanariasCeutaOMelilla := true,
        sedeOEstablecimientoEnElTerritorio := true,
        entidad := .sociedadDeGestionDeActivosProcedentesDeLaReestructuracionBancaria } c = false := by
  rw [elCriterioDeLosPagosAnticipadosSoloAfectaALosAnticipos _ rfl c {}]
  decide

/-- [RRF 1] Quien no es empresario ni profesional y no está alcanzado por el reglamento no tiene deber
de facturar. -/
theorem elNoAlcanzadoNoExpideFactura (op : Operacion) (c : Criterios)
    (h : op.obligado = .noAlcanzado) : debeExpedirFactura op c = false := by
  simp [debeExpedirFactura, h]

/-- [RRF 3] Una operación con dos excepciones acumuladas sigue sin obligar a facturar. -/
theorem lasExcepcionesSeAcumulanSinAlterarElResultado :
    debeExpedirFactura
      { regimenSimplificado := true, recargoDeEquivalencia := true } = false := by
  decide

/-! ## La factura simplificada (art. 4) -/

/-- [RRF 4.2.a] a [RRF 4.2.n] Operaciones en las que cabe la factura simplificada hasta 3.000 euros. -/
inductive OperacionDelArt4Dos where
  /-- [RRF 4.2.a] Ventas al por menor, incluso las de fabricantes o elaboradores. -/
  | ventaAlPorMenor
  /-- [RRF 4.2.b] Ventas o servicios en ambulancia. -/
  | ventaOServicioEnAmbulancia
  /-- [RRF 4.2.c] Ventas o servicios a domicilio del consumidor. -/
  | ventaOServicioADomicilioDelConsumidor
  /-- [RRF 4.2.d] Transportes de personas y sus equipajes. -/
  | transporteDePersonasYEquipajes
  /-- [RRF 4.2.e] Servicios de hostelería y restauración y suministro de bebidas o comidas para
  consumir en el acto. -/
  | hosteleriaYRestauracion
  /-- [RRF 4.2.f] Servicios prestados por salas de baile y discotecas. -/
  | salasDeBaileYDiscotecas
  /-- [RRF 4.2.g] Servicios telefónicos mediante cabinas de uso público o tarjetas que no permiten
  identificar al portador. -/
  | serviciosTelefonicosMedianteCabinasOTarjetas
  /-- [RRF 4.2.h] Servicios de peluquería y los prestados por institutos de belleza. -/
  | peluqueriaEInstitutosDeBelleza
  /-- [RRF 4.2.i] Utilización de instalaciones deportivas. -/
  | instalacionesDeportivas
  /-- [RRF 4.2.j] Revelado de fotografías y servicios de estudios fotográficos. -/
  | reveladoDeFotografias
  /-- [RRF 4.2.k] Aparcamiento y estacionamiento de vehículos. -/
  | aparcamientoYEstacionamientoDeVehiculos
  /-- [RRF 4.2.l] Alquiler de películas. -/
  | alquilerDePeliculas
  /-- [RRF 4.2.m] Servicios de tintorería y lavandería. -/
  | tintoreriaYLavanderia
  /-- [RRF 4.2.n] Utilización de autopistas de peaje. -/
  | autopistasDePeaje
  deriving Repr, DecidableEq, BEq

/-- Importe de la contraprestación con el Impuesto ya repercutido («IVA incluido»). -/
def importeConIva (base : Centimos) (pb : PuntosBasicos) : Centimos :=
  base + aplicarPB base pb

/-- [RRF 4] Datos de la factura que deciden si puede expedirse como simplificada. -/
structure FacturaSimplificable where
  /-- [RRF 4.1.a] [RRF 4.2] Importe de la contraprestación, Impuesto incluido. -/
  importe : Centimos := 0
  /-- [RRF 4.1.b] Debe expedirse una factura rectificativa. -/
  esRectificativa : Bool := false
  /-- [RRF 4.2] Operación de las del apartado 2, si concurre. -/
  operacionDelArt4Dos : Option OperacionDelArt4Dos := none
  /-- [RRF 4.4.a] Entrega de bienes destinados a otro Estado miembro del art. 25. -/
  entregaDestinadaAOtroEstadoMiembro : Bool := false
  /-- [RRF 4.4.b] Entrega del art. 68.Tres.a), salvo el régimen especial del capítulo XI. -/
  entregaDelArt68TresA : Bool := false
  /-- [RRF 4.4.b] A la entrega le resulta aplicable el régimen especial del capítulo XI del título IX de
  la Ley del Impuesto, que levanta la prohibición de la letra b). -/
  regimenEspecialDelCapituloXI : Bool := false
  /-- [RRF 4.4.c] Factura expedida por el destinatario con arreglo al art. 5. -/
  expedidaPorElDestinatario : Bool := false
  /-- [RRF 4.4.d] Operación del art. 2.3.b).b'). -/
  operacionDelArt2TresBBPrima : Bool := false
  /-- [RRF 4.3] Autorización del Departamento de Gestión Tributaria para expedir simplificadas en
  supuestos distintos de los de los apartados 1 y 2. -/
  autorizacionParaSimplificada : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 4.3] ¿Está la operación ya en un supuesto de los apartados 1 ó 2, de modo que la autorización
del apartado 3 no la alcance? Son los supuestos: la factura rectificativa y las catorce operaciones
del apartado 2. -/
def enUnSupuestoDeLosApartadosAnteriores (f : FacturaSimplificable) : Bool :=
  f.esRectificativa || f.operacionDelArt4Dos.isSome

/-- [RRF 4] ¿Cabe expedir la factura como simplificada? Las cuatro prohibiciones del apartado 4 se
imponen a los umbrales del apartado 1 y a la autorización del apartado 3. -/
def cabeFacturaSimplificada (f : FacturaSimplificable) (c : Criterios := {}) : Bool :=
  if f.entregaDestinadaAOtroEstadoMiembro ||
      (f.entregaDelArt68TresA && !f.regimenEspecialDelCapituloXI) ||
      f.expedidaPorElDestinatario || f.operacionDelArt2TresBBPrima then false
  else if f.importe ≤ euros 400 then true
  else if f.esRectificativa then true
  else if f.operacionDelArt4Dos.isSome && f.importe ≤ euros 3000 then true
  else if c.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos then
    f.autorizacionParaSimplificada && !enUnSupuestoDeLosApartadosAnteriores f
  else f.autorizacionParaSimplificada

/-- [RRF 4.1.a] Una factura de 400 euros, IVA incluido, cabe como simplificada. -/
example : cabeFacturaSimplificada { importe := euros 400 } = true := by decide

/-- [RRF 4.1.a] Un céntimo más ya no cabe por el límite general. -/
example : cabeFacturaSimplificada { importe := euros 400 + 1 } = false := by decide

/-- [RRF 4.1.b] La factura rectificativa cabe como simplificada cualquiera que sea su importe. -/
example : cabeFacturaSimplificada { importe := euros 10000, esRectificativa := true } = true := by
  decide

/-- [RRF 4.2] Hasta 3.000 euros cabe la simplificada en las operaciones del apartado 2. -/
example : cabeFacturaSimplificada
    { importe := euros 3000, operacionDelArt4Dos := some .ventaAlPorMenor } = true := by decide

/-- [RRF 4.2] El límite de 3.000 euros no alcanza a las operaciones que no son del apartado 2. -/
example : cabeFacturaSimplificada { importe := euros 3000 } = false := by decide

/-- [RRF 4.2] Por encima de 3.000 euros no cabe la simplificada de la letra a). -/
example : cabeFacturaSimplificada
    { importe := euros 3000 + 1, operacionDelArt4Dos := some .ventaAlPorMenor } = false := by decide

/-- [RRF 4.3] La autorización del Departamento de Gestión Tributaria permite la simplificada, por
cualquier importe, en un supuesto distinto de los de los apartados 1 y 2. -/
example : cabeFacturaSimplificada
    { importe := euros 10000, autorizacionParaSimplificada := true } = true := by decide

/-- [RRF 4.3] [Criterios.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos] Una venta al por menor
de 10.000 euros es una operación del apartado 2: la autorización no levanta su techo de 3.000 euros. -/
example : cabeFacturaSimplificada
    { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
      autorizacionParaSimplificada := true } = false := by decide

/-- [RRF 4.3] [Criterios.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos] Con la lectura
alternativa, esa misma autorización sí cubre la venta al por menor de 10.000 euros. -/
example : cabeFacturaSimplificada
    { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
      autorizacionParaSimplificada := true }
    { laAutorizacionDelArt4TresSeLimitaASupuestosDistintos := false } = true := by decide

/-- [RRF 4.3] La autorización del art. 4.3 no alza el techo de 3.000 euros del apartado 2: la venta al
por menor de 10.000 euros sigue sin caber aunque se haya autorizado, porque no es un supuesto
distinto. -/
theorem laAutorizacionDelArt4TresNoAlzaElTechoDelApartadoDos (c : Criterios)
    (h : c.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos = true) :
    cabeFacturaSimplificada
      { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
        autorizacionParaSimplificada := true } c = false := by
  simp [cabeFacturaSimplificada, enUnSupuestoDeLosApartadosAnteriores, h]
  decide

/-- [RRF 4.3] [Criterios.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos] Con la lectura
alternativa, la misma autorización sí alcanza a la venta al por menor por encima del umbral. -/
theorem conLaLecturaAlternativaLaAutorizacionAlzaElTecho (c : Criterios)
    (h : c.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos = false) :
    cabeFacturaSimplificada
      { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
        autorizacionParaSimplificada := true } c = true := by
  simp [cabeFacturaSimplificada, h]

/-- [RRF 4.4.a] La entrega intracomunitaria no admite factura simplificada ni por 200 euros. -/
example : cabeFacturaSimplificada
    { importe := euros 200, entregaDestinadaAOtroEstadoMiembro := true } = false := by decide

/-- [RRF 4.4.c] Tampoco la factura que expide el destinatario. -/
example : cabeFacturaSimplificada
    { importe := euros 200, expedidaPorElDestinatario := true } = false := by decide

/-- [RRF 4.1.a] [Simplificación: los umbrales se cuentan con el IVA incluido] Una base de 330 euros
al 21 % da 399,30 euros y cabe; una de 331 euros da 400,51 euros y no cabe. -/
theorem elUmbralSeCompruebaConElIvaIncluido :
    cabeFacturaSimplificada { importe := importeConIva (euros 330) 2100 } = true ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 331) 2100 } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 4.4] Cualquiera de las cuatro prohibiciones del apartado 4 impide la factura simplificada,
aunque el importe esté por debajo de los umbrales del apartado 1. -/
theorem lasProhibicionesDelArt4CuatroVencenAlUmbral (f : FacturaSimplificable)
    (h : f.entregaDestinadaAOtroEstadoMiembro = true) :
    cabeFacturaSimplificada f = false := by
  simp [cabeFacturaSimplificada, h]

/-- [RRF 4.1.a] [RRF 4.2] El límite general es de 400 euros y el de las operaciones del apartado 2, de
3.000: la misma operación de 1.000 euros a un consumidor final sólo cabe como simplificada si es de
las del apartado 2. -/
theorem elLimiteSeElevaSoloEnLasOperacionesDelApartadoDos :
    cabeFacturaSimplificada { importe := euros 1000 } = false ∧
      cabeFacturaSimplificada
        { importe := euros 1000, operacionDelArt4Dos := some .hosteleriaYRestauracion } = true := by
  refine ⟨by decide, by decide⟩


/-- [RRF 2.3] Supuesto de aplicación de las normas del reglamento a la obligación de expedir factura. -/
structure SupuestoDeAplicacionDeLasNormas where
  /-- [RRF 2.3.a] Operación de los regímenes especiales del capítulo XI del título IX de la Ley del
  Impuesto con el Reino de España como Estado miembro de identificación. -/
  regimenEspecialConEspanaComoEstadoDeIdentificacion : Bool := false
  /-- [RRF 2.3.b).a')] La operación se entiende realizada en el territorio de aplicación del Impuesto. -/
  realizadaEnElTerritorioDeAplicacion : Bool := false
  /-- [RRF 2.3.b).a')] El proveedor no está establecido en el territorio, el sujeto pasivo es el
  destinatario y la factura no la expide este último con arreglo al art. 5. -/
  elPrestadorNoEstaEstablecidoYLaFacturaNoLaExpideElDestinatario : Bool := false
  /-- [RRF 2.3.b).b')] El proveedor está establecido en el territorio y la operación no se entiende
  realizada en él. -/
  establecidoEnElTerritorioYOperacionFueraDeEl : Bool := false
  /-- [RRF 2.3.b).b').a'')] La operación está sujeta en otro Estado miembro, el sujeto pasivo es el
  destinatario y la factura no la expide materialmente él. -/
  sujetaEnOtroEstadoMiembroConInversionSinFacturaDelDestinatario : Bool := false
  /-- [RRF 2.3.b).b').b'')] La operación se entiende realizada fuera de la Comunidad. -/
  realizadaFueraDeLaComunidad : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 2.3] ¿Se ajusta la obligación de expedir factura a las normas del reglamento en este supuesto? -/
def seAplicanLasNormasDelReglamento (s : SupuestoDeAplicacionDeLasNormas) : Bool :=
  s.regimenEspecialConEspanaComoEstadoDeIdentificacion ||
    (s.realizadaEnElTerritorioDeAplicacion &&
      !s.elPrestadorNoEstaEstablecidoYLaFacturaNoLaExpideElDestinatario) ||
    (s.establecidoEnElTerritorioYOperacionFueraDeEl &&
      (s.sujetaEnOtroEstadoMiembroConInversionSinFacturaDelDestinatario ||
        s.realizadaFueraDeLaComunidad))

/-- [RRF 2.3.a] Las operaciones de los regímenes especiales con España como Estado de identificación se
rigen por el reglamento. -/
example : seAplicanLasNormasDelReglamento
    { regimenEspecialConEspanaComoEstadoDeIdentificacion := true } = true := by decide

/-- [RRF 2.3.b).a')] La operación realizada en el territorio se rige por el reglamento. -/
example : seAplicanLasNormasDelReglamento { realizadaEnElTerritorioDeAplicacion := true } = true := by
  decide

/-- [RRF 2.3.b).a')] Salvo que el proveedor no esté establecido y la factura la expida el destinatario. -/
example : seAplicanLasNormasDelReglamento
    { realizadaEnElTerritorioDeAplicacion := true,
      elPrestadorNoEstaEstablecidoYLaFacturaNoLaExpideElDestinatario := true } = false := by decide

/-- [RRF 2.3.b).b').a'')] La operación sujeta en otro Estado miembro con inversión y sin factura del
destinatario se rige por el reglamento si el proveedor está establecido en el territorio. -/
example : seAplicanLasNormasDelReglamento
    { establecidoEnElTerritorioYOperacionFueraDeEl := true,
      sujetaEnOtroEstadoMiembroConInversionSinFacturaDelDestinatario := true } = true := by decide

/-- [RRF 2.3.b).b').b'')] Y la realizada fuera de la Comunidad. -/
example : seAplicanLasNormasDelReglamento
    { establecidoEnElTerritorioYOperacionFueraDeEl := true,
      realizadaFueraDeLaComunidad := true } = true := by decide

/-- [RRF 2.3] Sin ninguno de los supuestos, la operación queda fuera de las normas del reglamento. -/
example : seAplicanLasNormasDelReglamento {} = false := by decide

/-- [RRF 2.4] Tiene la consideración de justificante contable del art. 97.Uno.4.º de la Ley del Impuesto
cualquier documento que sirva de soporte a la anotación contable de la operación cuando quien la
realice sea un empresario o profesional no establecido en la Comunidad. -/
def esJustificanteContable (sirveDeSoporteALaAnotacion : Bool)
    (empresarioNoEstablecidoEnLaComunidad : Bool) : Bool :=
  sirveDeSoporteALaAnotacion && empresarioNoEstablecidoEnLaComunidad

/-- [RRF 2.4] El soporte contable de una operación de un empresario no establecido es justificante
contable. -/
example : esJustificanteContable true true = true := by decide

/-- [RRF 2.4] El de un empresario establecido, no. -/
example : esJustificanteContable true false = false := by decide

/-- [RRF 2.3] Las normas del reglamento no alcanzan a la operación realizada en el territorio cuando el
proveedor no está establecido y la factura la expide el destinatario: el supuesto de la letra a')
excluye expresamente ese caso. -/
theorem laFacturaDelDestinatarioSacaLaOperacionDelReglamento (s : SupuestoDeAplicacionDeLasNormas)
    (h : s.regimenEspecialConEspanaComoEstadoDeIdentificacion = false)
    (h2 : s.establecidoEnElTerritorioYOperacionFueraDeEl = false)
    (h3 : s.elPrestadorNoEstaEstablecidoYLaFacturaNoLaExpideElDestinatario = true) :
    seAplicanLasNormasDelReglamento s = false := by
  simp [seAplicanLasNormasDelReglamento, h, h2, h3]

/-! ## Cumplimiento por el destinatario o por un tercero (art. 5) -/

/-- [RRF 5.1] [RRF 5.3] Quién cumple materialmente la obligación de expedir factura. -/
inductive ModoDeCumplimiento where
  /-- [RRF 5.1] El propio obligado a la expedición. -/
  | porElObligado
  /-- [RRF 5.1] Los destinatarios de las operaciones. -/
  | porElDestinatario
  /-- [RRF 5.3] Terceros a los que el obligado encomienda la expedición. -/
  | porUnTercero
  deriving Repr, DecidableEq, BEq

/-- [RRF 5] Datos del encargo material de la expedición. -/
structure EncargoDeFacturacion where
  /-- [RRF 5.1] Quién expide materialmente. -/
  modo : ModoDeCumplimiento := .porElObligado
  /-- [RRF 5.2.a] Acuerdo previo en que el obligado autoriza al destinatario y se especifican las
  operaciones a las que se refiere. -/
  acuerdoPrevioQueEspecificaLasOperaciones : Bool := false
  /-- [RRF 5.2.b] Procedimiento de aceptación de cada factura por el obligado. -/
  procedimientoDeAceptacionDeCadaFactura : Bool := false
  /-- [RRF 5.2.c] Copia de la factura al empresario que realizó las operaciones. -/
  copiaAlEmpresario : Bool := false
  /-- [RRF 5.2.d] Factura expedida en nombre y por cuenta del empresario. -/
  expedidaEnNombreYPorCuentaDelEmpresario : Bool := false
  /-- [RRF 5.4] El destinatario o el tercero está establecido en la Unión Europea, en Canarias, Ceuta
  o Melilla o en un país con instrumento de asistencia mutua de ámbito similar. -/
  establecidoEnTerritorioConAsistenciaMutua : Bool := true
  /-- [RRF 5.4] Comunicación previa a la Agencia Estatal de Administración Tributaria. -/
  comunicacionPreviaALaAgencia : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 5.4] La comunicación previa sólo es excusable si el destinatario o el tercero está
establecido en la Unión Europea, en Canarias, Ceuta o Melilla o en un país con instrumento de
asistencia mutua. -/
def laComunicacionEsExcusable (e : EncargoDeFacturacion) : Bool :=
  e.establecidoEnTerritorioConAsistenciaMutua

/-- [RRF 5.1] [RRF 5.2] [RRF 5.3] [RRF 5.4] ¿Se cumple materialmente la obligación con el encargo? -/
def cumplimientoMaterialValido (e : EncargoDeFacturacion) : Bool :=
  match e.modo with
  | .porElObligado => true
  | .porUnTercero => laComunicacionEsExcusable e || e.comunicacionPreviaALaAgencia
  | .porElDestinatario =>
      e.acuerdoPrevioQueEspecificaLasOperaciones && e.procedimientoDeAceptacionDeCadaFactura &&
        e.copiaAlEmpresario && e.expedidaEnNombreYPorCuentaDelEmpresario &&
        (laComunicacionEsExcusable e || e.comunicacionPreviaALaAgencia)

/-- [RRF 5.2] El destinatario que expide con los cuatro requisitos cumple la obligación. -/
example : cumplimientoMaterialValido
    { modo := .porElDestinatario, acuerdoPrevioQueEspecificaLasOperaciones := true,
      procedimientoDeAceptacionDeCadaFactura := true, copiaAlEmpresario := true,
      expedidaEnNombreYPorCuentaDelEmpresario := true } = true := by decide

/-- [RRF 5.2.a] Sin acuerdo previo que especifique las operaciones, el destinatario no cumple. -/
example : cumplimientoMaterialValido
    { modo := .porElDestinatario, procedimientoDeAceptacionDeCadaFactura := true,
      copiaAlEmpresario := true, expedidaEnNombreYPorCuentaDelEmpresario := true } = false := by
  decide

/-- [RRF 5.3] La contratación de un tercero establecido en la Unión Europea cumple la obligación. -/
example : cumplimientoMaterialValido { modo := .porUnTercero } = true := by decide

/-- [RRF 5.4] Un tercero no establecido en territorio equivalente exige comunicación previa. -/
example : cumplimientoMaterialValido
    { modo := .porUnTercero, establecidoEnTerritorioConAsistenciaMutua := false } = false := by decide

/-- [RRF 5.4] Con la comunicación previa, el tercero no establecido en territorio equivalente cumple. -/
example : cumplimientoMaterialValido
    { modo := .porUnTercero, establecidoEnTerritorioConAsistenciaMutua := false,
      comunicacionPreviaALaAgencia := true } = true := by decide

/-- [RRF 5.2.a] El acuerdo previo que especifica las operaciones es condición necesaria del
cumplimiento por el destinatario. -/
theorem elDestinatarioSinAcuerdoPrevioNoCumple (e : EncargoDeFacturacion)
    (h : e.modo = .porElDestinatario) (ha : e.acuerdoPrevioQueEspecificaLasOperaciones = false) :
    cumplimientoMaterialValido e = false := by
  simp [cumplimientoMaterialValido, h, ha]

/-- [RRF 5.2] Con los cuatro requisitos del apartado 2, el destinatario cumple la obligación. -/
theorem elDestinatarioConLosCuatroRequisitosCumple (e : EncargoDeFacturacion)
    (h : e.modo = .porElDestinatario) (h1 : e.acuerdoPrevioQueEspecificaLasOperaciones = true)
    (h2 : e.procedimientoDeAceptacionDeCadaFactura = true) (h3 : e.copiaAlEmpresario = true)
    (h4 : e.expedidaEnNombreYPorCuentaDelEmpresario = true)
    (h5 : e.establecidoEnTerritorioConAsistenciaMutua = true) :
    cumplimientoMaterialValido e = true := by
  simp [cumplimientoMaterialValido, h, h1, h2, h3, h4, laComunicacionEsExcusable, h5]


/-- [RRF 5.1] Las personas y entidades del art. 62.6 del Reglamento del Impuesto que optan por que la
obligación se cumpla por los destinatarios o por terceros deben presentar declaración censal
comunicando la opción, la fecha desde la que la ejercen y, en su caso, la renuncia. -/
def exigeDeclaracionCensal (optaPorElCumplimientoPorDestinatariosOTerceros : Bool) : Bool :=
  optaPorElCumplimientoPorDestinatariosOTerceros

/-- [RRF 5.1] La entidad que opta por el cumplimiento por terceros presenta declaración censal. -/
example : exigeDeclaracionCensal true = true := by decide

/-- [RRF 5.1] La que no opta, no. -/
example : exigeDeclaracionCensal false = false := by decide

/-! ## Contenido de la factura (art. 6) -/

/-- [RRF 6.1] [RRF 6.3] [RRF 6.5] Datos y requisitos que pueden exigirse a una factura: los del
apartado 1, de la letra a) a la p), más el importe sujeto por referencia del apartado 3 y el contenido
del apartado 5. La lista es cerrada, de modo que el art. 7.4.a) no permite exigir más información que
la que cabe en este tipo. -/
inductive RequisitoDeFactura where
  /-- [RRF 6.1.a] Número y, en su caso, serie. -/
  | numeroYSerie
  /-- [RRF 6.1.a] Numeración correlativa dentro de cada serie. -/
  | numeracionCorrelativa
  /-- [RRF 6.1.a] Serie específica obligatoria: facturas expedidas por el destinatario o un tercero,
  rectificativas y las de los supuestos de las letras 3.ª a 5.ª del párrafo tercero. -/
  | serieEspecifica
  /-- [RRF 6.1.b] Fecha de expedición. -/
  | fechaDeExpedicion
  /-- [RRF 6.1.c] Nombre y apellidos, razón o denominación social completa del obligado y del
  destinatario. -/
  | nombreDelObligadoYDelDestinatario
  /-- [RRF 6.1.d] Número de Identificación Fiscal del obligado a expedir. -/
  | nifDelObligado
  /-- [RRF 6.1.d] Número de Identificación Fiscal del destinatario en los tres supuestos del párrafo
  segundo. -/
  | nifDelDestinatario
  /-- [RRF 6.1.e] Domicilio del obligado y del destinatario. -/
  | domicilioDelObligadoYDelDestinatario
  /-- [RRF 6.1.f] Descripción de las operaciones con todos los datos necesarios para determinar la
  base imponible y su importe. -/
  | descripcionDeLasOperaciones
  /-- [RRF 6.1.f] Precio unitario sin Impuesto de las operaciones descritas. -/
  | precioUnitarioSinImpuesto
  /-- [RRF 6.1.f] Cualquier descuento o rebaja que no esté incluido en ese precio unitario. -/
  | descuentoORebajaNoIncluidoEnElPrecio
  /-- [RRF 6.1.g] Tipo o tipos impositivos aplicados. -/
  | tipoImpositivo
  /-- [RRF 6.1.h] Cuota tributaria repercutida, consignada por separado. -/
  | cuotaRepercutida
  /-- [RRF 6.1.i] Fecha de las operaciones o del pago anticipado, si difiere de la de expedición. -/
  | fechaDeLasOperaciones
  /-- [RRF 6.1.j] Referencia a la exención o indicación de que la operación está exenta. -/
  | referenciaDeExencion
  /-- [RRF 6.1.k] Características y fechas de los medios de transporte nuevos. -/
  | identificacionDeMediosDeTransporteNuevos
  /-- [RRF 6.1.l] Mención «facturación por el destinatario». -/
  | mencionFacturacionPorElDestinatario
  /-- [RRF 6.1.m] Mención «inversión del sujeto pasivo». -/
  | mencionInversionDelSujetoPasivo
  /-- [RRF 6.1.n] Mención «régimen especial de las agencias de viajes». -/
  | mencionAgenciasDeViajes
  /-- [RRF 6.1.o] Mención del régimen especial de los bienes usados, objetos de arte o antigüedades. -/
  | mencionBienesUsados
  /-- [RRF 6.1.p] Mención «régimen especial del criterio de caja». -/
  | mencionCriterioDeCaja
  /-- [RRF 6.3] Importe sujeto al Impuesto indicado por referencia a la cantidad o alcance y a la
  naturaleza de los bienes o servicios, en lugar de la descripción, el tipo y la cuota. -/
  | importeSujetoPorReferencia
  /-- [RRF 6.5.a] Representación gráfica del contenido parcial de la factura mediante código «QR». -/
  | representacionGraficaQR
  /-- [RRF 6.5.b] Frase «Factura verificable en la sede electrónica de la AEAT» o «VERI*FACTU». -/
  | leyendaFacturaVerificable
  deriving Repr, DecidableEq, BEq

/-- [RRF 6] Circunstancias que determinan qué datos exige la factura. -/
structure ContenidoExigible where
  /-- [RRF 6.1.a] La factura ha de expedirse en serie específica. -/
  exigeSerieEspecifica : Bool := false
  /-- [RRF 6.1.d] Concurre uno de los tres supuestos que obligan a consignar el NIF del destinatario. -/
  exigeNifDelDestinatario : Bool := false
  /-- [RRF 6.1.i] La operación o el pago anticipado tiene fecha distinta de la de expedición. -/
  laOperacionTieneFechaDistintaDeLaDeExpedicion : Bool := false
  /-- [RRF 6.1.j] La operación documentada está exenta. -/
  operacionExenta : Bool := false
  /-- [RRF 6.1.k] Entrega de medios de transporte nuevos del art. 25. -/
  entregaDeMediosDeTransporteNuevos : Bool := false
  /-- [RRF 6.1.l] La factura la expide el destinatario conforme al art. 5. -/
  expideElDestinatario : Bool := false
  /-- [RRF 6.1.m] El sujeto pasivo es el adquirente o destinatario. -/
  inversionDelSujetoPasivo : Bool := false
  /-- [RRF 6.1.n] Régimen especial de las agencias de viajes. -/
  agenciasDeViajes : Bool := false
  /-- [RRF 6.1.o] Régimen especial de los bienes usados, objetos de arte, antigüedades y objetos de
  colección. -/
  bienesUsados : Bool := false
  /-- [RRF 6.1.p] Régimen especial del criterio de caja. -/
  criterioDeCaja : Bool := false
  /-- [RRF 6.1.g] [RRF 6.1.h] La factura repercute cuota: sus datos de tipo y cuota son exigibles. -/
  seRepercuteLaCuota : Bool := true
  /-- [RRF 6.3] Operación del art. 2.3.b).b').a''). -/
  operacionDelArt2TresBBPrima : Bool := false
  /-- [RRF 6.5] La factura se expide con los sistemas informáticos del reglamento de los sistemas y
  programas de facturación. -/
  sistemaInformaticoDeFacturacion : Bool := false
  /-- [RRF 6.5.b] El sistema remite todos los registros de facturación a la Agencia. -/
  remiteTodosLosRegistrosALaAgencia : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 6.1] [RRF 6.2] [RRF 6.3] [RRF 6.5] Datos que exige la factura para el supuesto descrito. -/
def requisitosDeLaFactura (s : ContenidoExigible) : List RequisitoDeFactura :=
  [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
   .nombreDelObligadoYDelDestinatario, .nifDelObligado,
   .domicilioDelObligadoYDelDestinatario]
  ++ (if s.operacionDelArt2TresBBPrima then [.importeSujetoPorReferencia]
      else [.descripcionDeLasOperaciones, .precioUnitarioSinImpuesto,
            .descuentoORebajaNoIncluidoEnElPrecio]
        ++ (if s.seRepercuteLaCuota then [.tipoImpositivo, .cuotaRepercutida] else []))
  ++ (if s.exigeSerieEspecifica then [.serieEspecifica] else [])
  ++ (if s.exigeNifDelDestinatario then [.nifDelDestinatario] else [])
  ++ (if s.laOperacionTieneFechaDistintaDeLaDeExpedicion then [.fechaDeLasOperaciones] else [])
  ++ (if s.operacionExenta then [.referenciaDeExencion] else [])
  ++ (if s.entregaDeMediosDeTransporteNuevos
      then [.identificacionDeMediosDeTransporteNuevos] else [])
  ++ (if s.expideElDestinatario then [.mencionFacturacionPorElDestinatario] else [])
  ++ (if s.inversionDelSujetoPasivo then [.mencionInversionDelSujetoPasivo] else [])
  ++ (if s.agenciasDeViajes then [.mencionAgenciasDeViajes] else [])
  ++ (if s.bienesUsados then [.mencionBienesUsados] else [])
  ++ (if s.criterioDeCaja then [.mencionCriterioDeCaja] else [])
  ++ (if s.sistemaInformaticoDeFacturacion then [.representacionGraficaQR] else [])
  ++ (if s.sistemaInformaticoDeFacturacion && s.remiteTodosLosRegistrosALaAgencia
      then [.leyendaFacturaVerificable] else [])

/-- [RRF 6.4] A efectos del art. 97.Uno de la Ley del Impuesto, tiene la consideración de factura el
documento que contiene todos los datos y reúne los requisitos del art. 6. -/
def EsFactura (contenido : List RequisitoDeFactura) (s : ContenidoExigible) : Prop :=
  (requisitosDeLaFactura s).all (fun r => contenido.contains r) = true

instance (contenido : List RequisitoDeFactura) (s : ContenidoExigible) :
    Decidable (EsFactura contenido s) := by
  unfold EsFactura
  infer_instance

/-- [RRF 6.1] Una factura con los datos básicos del art. 6.1 es factura a efectos del art. 97.Uno. -/
example : EsFactura
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
     .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.f] La descripción sin el precio unitario sin Impuesto no basta: no es factura. -/
example : ¬ EsFactura
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo, .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.f] Tampoco la que omite el descuento o rebaja que no está incluido en ese precio
unitario. -/
example : ¬ EsFactura
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .precioUnitarioSinImpuesto, .tipoImpositivo, .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.f] El precio unitario sin Impuesto y el descuento no incluido en él acompañan siempre a
la descripción de las operaciones: no son menciones potestativas de la factura. -/
theorem elPrecioUnitarioYElDescuentoAcompananALaDescripcion :
    (requisitosDeLaFactura {}).contains .precioUnitarioSinImpuesto = true ∧
      (requisitosDeLaFactura {}).contains .descuentoORebajaNoIncluidoEnElPrecio = true := by
  refine ⟨by decide, by decide⟩

/-- [RRF 6.4] Un documento con el número y la serie, y nada más, no es factura. -/
example : ¬ EsFactura [.numeroYSerie, .numeracionCorrelativa] {} := by decide

/-- [RRF 6.1.d] Si el destinatario es el sujeto pasivo, la factura exige además su NIF. -/
example : ¬ EsFactura
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
     .cuotaRepercutida] { exigeNifDelDestinatario := true } := by decide

/-- [RRF 6.1.j] La factura de una operación exenta tiene que referirse a la exención. -/
example : ¬ EsFactura
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
     .cuotaRepercutida] { operacionExenta := true } := by decide

/-- [RRF 6.5.a] [RRF 6.5.b] La factura de un sistema informático de facturación lleva el código «QR»,
y la leyenda «VERI*FACTU» sólo cuando remite todos los registros a la Agencia. -/
example : requisitosDeLaFactura { sistemaInformaticoDeFacturacion := true } =
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
     .cuotaRepercutida, .representacionGraficaQR] := by decide

/-- [RRF 6.5.b] La leyenda «VERI*FACTU» se añade cuando el sistema remite todos los registros. -/
example : (requisitosDeLaFactura
    { sistemaInformaticoDeFacturacion := true,
      remiteTodosLosRegistrosALaAgencia := true }).contains
      .leyendaFacturaVerificable = true := by
  decide

/-- [RRF 6.1.a] La serie específica obligatoria es un dato más de la factura. -/
example : (requisitosDeLaFactura { exigeSerieEspecifica := true }).contains .serieEspecifica = true := by
  decide

/-- [RRF 6.1.g] [RRF 6.1.h] La factura de una operación exenta que no repercute cuota no exige el tipo
ni la cuota: sólo la referencia a la exención. -/
example : requisitosDeLaFactura { operacionExenta := true, seRepercuteLaCuota := false } =
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
     .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio,
     .referenciaDeExencion] := by decide

/-- [RRF 6.3] En las operaciones del art. 2.3.b).b').a'') el modelo exige el importe sujeto por
referencia en lugar de la descripción con el precio unitario y los descuentos, el tipo y la cuota. -/
example : requisitosDeLaFactura { operacionDelArt2TresBBPrima := true } =
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
     .nombreDelObligadoYDelDestinatario, .nifDelObligado,
     .domicilioDelObligadoYDelDestinatario, .importeSujetoPorReferencia] := by decide

/-- [RRF 6.2] Datos de una factura que documenta varias operaciones. -/
structure FacturaConVariasOperaciones where
  /-- [RRF 6.2.a] Se documentan operaciones exentas y otras que no lo están. -/
  hayOperacionesExentasYNoExentas : Bool := false
  /-- [RRF 6.2.b] Se incluyen operaciones con inversión del sujeto pasivo y otras sin ella. -/
  hayOperacionesConInversionDelSujetoPasivoYNo : Bool := false
  /-- [RRF 6.2.c] Se comprenden operaciones sujetas a tipos distintos. -/
  hayTiposDistintos : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 6.2] ¿Debe especificarse por separado la base imponible de cada operación? -/
def exigeBaseImponiblePorSeparado (f : FacturaConVariasOperaciones) : Bool :=
  f.hayOperacionesExentasYNoExentas || f.hayOperacionesConInversionDelSujetoPasivoYNo ||
    f.hayTiposDistintos

/-- [RRF 6.2.c] Dos operaciones a tipos distintos exigen la base por separado. -/
example : exigeBaseImponiblePorSeparado { hayTiposDistintos := true } = true := by decide

/-- [RRF 6.2] Una factura con dos operaciones del mismo tipo y ninguna exenta no exige la base por
separado. -/
example : exigeBaseImponiblePorSeparado {} = false := by decide

/-- [RRF 6.2.c)] Cualquiera de los tres supuestos del apartado 2 basta para exigir la base imponible
por separado: unas operaciones a tipos distintos la exigen aunque no haya ninguna exenta ni con
inversión del sujeto pasivo. -/
theorem unSoloSupuestoYaExigeLaBasePorSeparado (f : FacturaConVariasOperaciones)
    (h : f.hayTiposDistintos = true) : exigeBaseImponiblePorSeparado f = true := by
  simp [exigeBaseImponiblePorSeparado, h]

/-! ## Contenido de las facturas simplificadas (art. 7) -/

/-- [RRF 7.1] Datos y requisitos de la factura simplificada. -/
inductive RequisitoDeSimplificada where
  /-- [RRF 7.1.a] Número y, en su caso, serie. -/
  | numeroYSerie
  /-- [RRF 7.1.a] Numeración correlativa dentro de cada serie. -/
  | numeracionCorrelativa
  /-- [RRF 7.1.b] Fecha de expedición. -/
  | fechaDeExpedicion
  /-- [RRF 7.1.c] Fecha de las operaciones o del pago anticipado, si difiere de la de expedición. -/
  | fechaDeLasOperaciones
  /-- [RRF 7.1.d] NIF, nombre y apellidos o denominación social del obligado a expedir. -/
  | nifYNombreDelObligado
  /-- [RRF 7.1.e] Identificación del tipo de bienes entregados o de servicios prestados. -/
  | identificacionDelTipoDeBienesOServicios
  /-- [RRF 7.1.f] Tipo impositivo aplicado. -/
  | tipoImpositivo
  /-- [RRF 7.1.g] Contraprestación total. -/
  | contraprestacionTotal
  /-- [RRF 7.1.f] Base imponible de cada tipo cuando la factura comprende operaciones a tipos
  distintos. -/
  | baseImponiblePorTipo
  /-- [RRF 7.1.h] Referencia expresa e inequívoca de la factura rectificada y de lo que se modifica. -/
  | referenciaALaFacturaRectificada
  /-- [RRF 7.1.i] Menciones de las letras j) a p) del art. 6.1 cuando concurran. -/
  | mencionesDelArt6LetrasJAP
  /-- [RRF 7.2.a] NIF del destinatario. -/
  | nifDelDestinatario
  /-- [RRF 7.2.a] Domicilio del destinatario. -/
  | domicilioDelDestinatario
  /-- [RRF 7.2.b] Cuota tributaria repercutida, consignada por separado. -/
  | cuotaRepercutida
  /-- [RRF 7.5] [RRF 6.5.a] Representación gráfica mediante código «QR». -/
  | representacionGraficaQR
  /-- [RRF 7.5] [RRF 6.5.b] Leyenda «VERI*FACTU». -/
  | leyendaFacturaVerificable
  deriving Repr, DecidableEq, BEq

/-- [RRF 7] Circunstancias que determinan qué datos exige la factura simplificada. -/
structure ContenidoSimplificadaExigible where
  /-- [RRF 7.1.c] La operación o el pago anticipado tiene fecha distinta de la de expedición. -/
  laOperacionTieneFechaDistintaDeLaDeExpedicion : Bool := false
  /-- [RRF 7.1.f] La factura comprende operaciones sujetas a tipos distintos. -/
  tiposImpositivosDistintos : Bool := false
  /-- [RRF 7.1.h] La factura es rectificativa. -/
  esRectificativa : Bool := false
  /-- [RRF 7.1.i] Concurre alguna de las circunstancias de las letras j) a p) del art. 6.1. -/
  concurrenLasMencionesDelArt6LetrasJAP : Bool := false
  /-- [RRF 7.2] El destinatario es empresario o profesional y exige los datos del apartado 2. -/
  elDestinatarioEmpresarioLoExige : Bool := false
  /-- [RRF 7.3] El destinatario no es empresario o profesional y los exige para el ejercicio de un
  derecho de naturaleza tributaria. -/
  elDestinatarioNoEmpresarioLoExigeParaUnDerechoTributario : Bool := false
  /-- [RRF 7.5] La factura se expide con los sistemas informáticos del reglamento de facturación. -/
  sistemaInformaticoDeFacturacion : Bool := false
  /-- [RRF 7.5] El sistema remite todos los registros de facturación a la Agencia. -/
  remiteTodosLosRegistrosALaAgencia : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 7.2] [RRF 7.3] ¿Se exigen los datos del apartado 2 por instancia del destinatario? -/
def seExigeLaAmpliacionDelApartadoDos (s : ContenidoSimplificadaExigible) : Bool :=
  s.elDestinatarioEmpresarioLoExige ||
    s.elDestinatarioNoEmpresarioLoExigeParaUnDerechoTributario

/-- [RRF 7.1] [RRF 7.2] [RRF 7.3] [RRF 7.5] Datos que exige la factura simplificada. -/
def requisitosDeLaSimplificada (s : ContenidoSimplificadaExigible) : List RequisitoDeSimplificada :=
  [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion, .nifYNombreDelObligado,
   .identificacionDelTipoDeBienesOServicios, .tipoImpositivo, .contraprestacionTotal]
  ++ (if s.laOperacionTieneFechaDistintaDeLaDeExpedicion then [.fechaDeLasOperaciones] else [])
  ++ (if s.tiposImpositivosDistintos then [.baseImponiblePorTipo] else [])
  ++ (if s.esRectificativa then [.referenciaALaFacturaRectificada] else [])
  ++ (if s.concurrenLasMencionesDelArt6LetrasJAP then [.mencionesDelArt6LetrasJAP] else [])
  ++ (if seExigeLaAmpliacionDelApartadoDos s
      then [.nifDelDestinatario, .domicilioDelDestinatario, .cuotaRepercutida] else [])
  ++ (if s.sistemaInformaticoDeFacturacion then [.representacionGraficaQR] else [])
  ++ (if s.sistemaInformaticoDeFacturacion && s.remiteTodosLosRegistrosALaAgencia
      then [.leyendaFacturaVerificable] else [])

/-- [RRF 7.1] A efectos del art. 97.Uno de la Ley del Impuesto, la factura simplificada contiene los
datos del art. 7.1 que le corresponden. -/
def EsFacturaSimplificada (contenido : List RequisitoDeSimplificada)
    (s : ContenidoSimplificadaExigible) : Prop :=
  (requisitosDeLaSimplificada s).all (fun r => contenido.contains r) = true

instance (contenido : List RequisitoDeSimplificada) (s : ContenidoSimplificadaExigible) :
    Decidable (EsFacturaSimplificada contenido s) := by
  unfold EsFacturaSimplificada
  infer_instance

/-- [RRF 7.1] La factura simplificada de un consumidor final con los siete datos básicos es válida. -/
example : EsFacturaSimplificada
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion, .nifYNombreDelObligado,
     .identificacionDelTipoDeBienesOServicios, .tipoImpositivo, .contraprestacionTotal] {} := by
  decide

/-- [RRF 7.2.a] [RRF 7.2.b] Si el destinatario empresario lo exige, faltan el NIF, el domicilio y la
cuota. -/
example : ¬ EsFacturaSimplificada
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion, .nifYNombreDelObligado,
     .identificacionDelTipoDeBienesOServicios, .tipoImpositivo, .contraprestacionTotal]
    { elDestinatarioEmpresarioLoExige := true } := by decide

/-- [RRF 7.2] Con los tres datos añadidos, la factura simplificada cumple. -/
example : EsFacturaSimplificada
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion, .nifYNombreDelObligado,
     .identificacionDelTipoDeBienesOServicios, .tipoImpositivo, .contraprestacionTotal,
     .nifDelDestinatario, .domicilioDelDestinatario, .cuotaRepercutida]
    { elDestinatarioEmpresarioLoExige := true } := by decide

/-- [RRF 7.1.h] La factura simplificada rectificativa referencia la factura rectificada. -/
example : ¬ EsFacturaSimplificada
    [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion, .nifYNombreDelObligado,
     .identificacionDelTipoDeBienesOServicios, .tipoImpositivo, .contraprestacionTotal]
    { esRectificativa := true } := by decide

/-- [RRF 7.4] Autorizaciones del Departamento de Gestión Tributaria sobre las menciones de la factura
simplificada. -/
structure OmisionAutorizada where
  /-- [RRF 7.4.b] Se autoriza omitir el número y la serie. -/
  omiteNumeroYSerie : Bool := false
  /-- [RRF 7.4.b] Se autoriza omitir la fecha de las operaciones. -/
  omiteFechaDeLasOperaciones : Bool := false
  /-- [RRF 7.4.b] Se autoriza omitir el tipo impositivo. -/
  omiteTipoImpositivo : Bool := false
  /-- [RRF 7.4.b] Se autoriza omitir la contraprestación total. -/
  omiteContraprestacionTotal : Bool := false
  /-- [RRF 7.4.b] Se autoriza omitir las menciones del art. 6.1.j) a p). -/
  omiteMencionesDelArt6 : Bool := false
  /-- [RRF 7.4.b] Se autoriza omitir los datos del apartado 2. -/
  omiteDatosDelApartadoDos : Bool := false
  /-- [RRF 7.4.b] [RRF 7.1.f] [RRF 7.1.g] Al omitir el tipo o la contraprestación, consta la cuota o
  los datos que permiten calcularla. -/
  constaLaCuotaOLosDatosParaCalcularla : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 7.4.b] ¿Es válida la omisión autorizada? Cuando se omite el tipo o la contraprestación, ha de
constar la cuota o los datos que permiten calcularla. -/
def laOmisionEsValida (o : OmisionAutorizada) : Bool :=
  if o.omiteTipoImpositivo || o.omiteContraprestacionTotal then o.constaLaCuotaOLosDatosParaCalcularla
  else true

/-- [RRF 7.4.b] Omitir la contraprestación sin que conste la cuota ni los datos para calcularla no es
válido. -/
example : laOmisionEsValida { omiteContraprestacionTotal := true } = false := by decide

/-- [RRF 7.4.b] Con la cuota a la vista, la omisión de la contraprestación es válida. -/
example : laOmisionEsValida
    { omiteContraprestacionTotal := true, constaLaCuotaOLosDatosParaCalcularla := true } = true := by
  decide

/-- [RRF 7.4.b] Omitir el número y la serie no exige más que la autorización. -/
example : laOmisionEsValida { omiteNumeroYSerie := true } = true := by decide

/-- [RRF 7.4.b] La autorización no dispensa de que conste la cuota o los datos para calcularla cuando
se omite el tipo impositivo o la contraprestación total. -/
theorem laAutorizacionNoDispensaDeLaCuota (o : OmisionAutorizada)
    (h : o.omiteTipoImpositivo = true) (h2 : o.constaLaCuotaOLosDatosParaCalcularla = false) :
    laOmisionEsValida o = false := by
  simp [laOmisionEsValida, h, h2]

/-- [RRF 7.4.a] La Agencia puede exigir menciones adicionales, pero nunca más información que la del
art. 6: el tipo `RequisitoDeFactura` es la lista cerrada de sus letras a) a p), del importe sujeto del
apartado 3 y del contenido del apartado 5. -/
theorem lasMencionesAdicionalesSeQuedanEnElArt6 (r : RequisitoDeFactura) :
    r = .numeroYSerie ∨ r = .numeracionCorrelativa ∨ r = .serieEspecifica ∨
      r = .fechaDeExpedicion ∨
      r = .nombreDelObligadoYDelDestinatario ∨ r = .nifDelObligado ∨ r = .nifDelDestinatario ∨
      r = .domicilioDelObligadoYDelDestinatario ∨ r = .descripcionDeLasOperaciones ∨
      r = .precioUnitarioSinImpuesto ∨ r = .descuentoORebajaNoIncluidoEnElPrecio ∨
      r = .tipoImpositivo ∨ r = .cuotaRepercutida ∨ r = .fechaDeLasOperaciones ∨
      r = .referenciaDeExencion ∨ r = .identificacionDeMediosDeTransporteNuevos ∨
      r = .mencionFacturacionPorElDestinatario ∨ r = .mencionInversionDelSujetoPasivo ∨
      r = .mencionAgenciasDeViajes ∨ r = .mencionBienesUsados ∨ r = .mencionCriterioDeCaja ∨
      r = .importeSujetoPorReferencia ∨ r = .representacionGraficaQR ∨
      r = .leyendaFacturaVerificable := by
  cases r <;> simp

/-! ## Medios de expedición y factura electrónica (arts. 8 a 10) -/

/-- [RRF 8.1] Datos de la expedición de la factura por cualquier medio, en papel o electrónico. -/
structure FacturaExpedida where
  /-- [RRF 8.2] La autenticidad del origen garantiza la identidad del obligado y del emisor. -/
  autenticidadDelOrigen : Bool := false
  /-- [RRF 8.2] La integridad garantiza que el contenido no ha sido modificado. -/
  integridadDelContenido : Bool := false
  /-- [RRF 8.1] La factura es legible desde su expedición y durante todo el periodo de conservación. -/
  legibilidad : Bool := false
  /-- [RRF 8.4] La factura se ha expedido con un sistema o programa informático conforme al
  reglamento de los sistemas y programas de facturación. -/
  sistemaInformaticoConforme : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 8.1] [RRF 8.3] [RRF 8.4] ¿Se garantizan la autenticidad, la integridad y la legibilidad por
cualquier medio de prueba, por los controles de gestión o por el sistema informático conforme? -/
def cumpleLosMediosDeExpedicion (f : FacturaExpedida) : Bool :=
  (f.autenticidadDelOrigen && f.integridadDelContenido && f.legibilidad) ||
    f.sistemaInformaticoConforme

/-- [RRF 8.1] La factura que garantiza autenticidad, integridad y legibilidad cumple. -/
example : cumpleLosMediosDeExpedicion
    { autenticidadDelOrigen := true, integridadDelContenido := true, legibilidad := true } = true := by
  decide

/-- [RRF 8.4] La presunción del apartado 4 cubre las tres garantías: basta con el sistema informático
conforme, aunque el modelo no reciba las tres por separado. -/
example : cumpleLosMediosDeExpedicion { sistemaInformaticoConforme := true } = true := by decide

/-- [RRF 8.1] Una factura sin ninguna garantía no cumple los medios de expedición. -/
example : cumpleLosMediosDeExpedicion {} = false := by decide

/-- [RRF 8.4] La expedición con un sistema informático conforme presume acreditadas la autenticidad y
la integridad, sin necesidad de los controles de gestión. -/
theorem elSistemaInformaticoConformePresumeLaAutenticidad (f : FacturaExpedida)
    (h : f.sistemaInformaticoConforme = true) : cumpleLosMediosDeExpedicion f = true := by
  simp [cumpleLosMediosDeExpedicion, h]

/-- [RRF 9] Datos de la factura electrónica. -/
structure FacturaElectronica where
  /-- [RRF 8bis.1] El destinatario es un empresario o profesional con la sede de su actividad
  económica, un establecimiento permanente o su domicilio o residencia habitual en España. -/
  destinatarioEmpresarioConSedeEnEspana : Bool := false
  /-- [RRF 8bis.1] La factura es simplificada. -/
  esSimplificada : Bool := false
  /-- [RRF 8bis.1] [RRF 7.2] La factura simplificada lleva los datos del art. 7.2. -/
  tieneLosDatosDelApartadoDosDelArt7 : Bool := false
  /-- [RRF 8bis.2] El Ministerio ha excluido la operación de la obligación. -/
  exclusionDelMinisterio : Bool := false
  /-- [RRF 9.2] El destinatario ha dado su consentimiento a la factura electrónica. -/
  elDestinatarioHaDadoSuConsentimiento : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 8bis.1] [RRF 8bis.2] ¿Es obligatoria la factura electrónica? Lo es entre empresarios y
profesionales con sede en España, salvo las facturas simplificadas que no sean las del art. 7.2 y
salvo la exclusión del Ministerio. -/
def esObligatoriaLaFacturaElectronica (f : FacturaElectronica) : Bool :=
  f.destinatarioEmpresarioConSedeEnEspana && !f.exclusionDelMinisterio &&
    !(f.esSimplificada && !f.tieneLosDatosDelApartadoDosDelArt7)

/-- [RRF 9.2] ¿Cabe expedir, transmitir y recibir la factura electrónica? Cabe si es obligatoria o si
el destinatario ha dado su consentimiento. -/
def cabeLaFacturaElectronica (f : FacturaElectronica) : Bool :=
  esObligatoriaLaFacturaElectronica f || f.elDestinatarioHaDadoSuConsentimiento

/-- [RRF 8bis.1] La factura entre empresarios con sede en España es electrónica obligatoria. -/
example : esObligatoriaLaFacturaElectronica
    { destinatarioEmpresarioConSedeEnEspana := true } = true := by decide

/-- [RRF 8bis.1] La factura simplificada común no está sujeta a la obligación. -/
example : esObligatoriaLaFacturaElectronica
    { destinatarioEmpresarioConSedeEnEspana := true, esSimplificada := true } = false := by decide

/-- [RRF 8bis.1] [RRF 7.2] Pero la simplificada que lleva los datos del art. 7.2 sí lo está. -/
example : esObligatoriaLaFacturaElectronica
    { destinatarioEmpresarioConSedeEnEspana := true, esSimplificada := true,
      tieneLosDatosDelApartadoDosDelArt7 := true } = true := by decide

/-- [RRF 8bis.2] La exclusión del Ministerio deja la operación fuera de la obligación. -/
example : esObligatoriaLaFacturaElectronica
    { destinatarioEmpresarioConSedeEnEspana := true, exclusionDelMinisterio := true } = false := by
  decide

/-- [RRF 9.2] Sin consentimiento no cabe la factura electrónica cuando no es obligatoria. -/
example : cabeLaFacturaElectronica { destinatarioEmpresarioConSedeEnEspana := false } = false := by
  decide

/-- [RRF 9.2] Con consentimiento, cabe. -/
example : cabeLaFacturaElectronica { elDestinatarioHaDadoSuConsentimiento := true } = true := by
  decide

/-- [RRF 9.2] Y cuando es obligatoria, cabe aunque el destinatario no la haya consentido. -/
example : cabeLaFacturaElectronica { destinatarioEmpresarioConSedeEnEspana := true } = true := by
  decide

/-- [RRF 8bis.1] [RRF 7.2] La factura simplificada con los datos del art. 7.2 queda sujeta a la
factura electrónica obligatoria entre empresarios, y la simplificada común no. -/
theorem laSimplificadaDelArt7DosQuedaSujetaALaObligacion :
    esObligatoriaLaFacturaElectronica
        { destinatarioEmpresarioConSedeEnEspana := true, esSimplificada := true,
          tieneLosDatosDelApartadoDosDelArt7 := true } = true ∧
      esObligatoriaLaFacturaElectronica
        { destinatarioEmpresarioConSedeEnEspana := true, esSimplificada := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 9.2] [RRF 8bis.1] La excepción al consentimiento del art. 9.2 es la factura electrónica
obligatoria: sin obligación y sin consentimiento no cabe la expedición electrónica. -/
theorem sinConsentimientoNoCabeLaFacturaElectronica (f : FacturaElectronica)
    (h : esObligatoriaLaFacturaElectronica f = false)
    (h2 : f.elDestinatarioHaDadoSuConsentimiento = false) :
    cabeLaFacturaElectronica f = false := by
  simp [cabeLaFacturaElectronica, h, h2]

/-- [RRF 10.1] Medios que garantizan la autenticidad del origen y la integridad del contenido de la
factura electrónica. -/
inductive MedioDeGarantiaElectronica where
  /-- [RRF 10.1.a] Firma electrónica avanzada basada en certificado cualificado. -/
  | firmaElectronicaAvanzada
  /-- [RRF 10.1.a] Sello electrónico avanzado basado en certificado cualificado. -/
  | selloElectronicoAvanzado
  /-- [RRF 10.1.b] Intercambio electrónico de datos con acuerdo que prevea los procedimientos. -/
  | intercambioElectronicoDeDatos
  /-- [RRF 10.1.c] Otros medios comunicados y validados por la Agencia. -/
  | otroMedioValidadoPorLaAgencia
  /-- [RRF 10] Ningún medio de garantía. -/
  | ninguno
  deriving Repr, DecidableEq, BEq

/-- [RRF 10.1] ¿Garantiza el medio la autenticidad del origen y la integridad del contenido? -/
def garantizaLaAutenticidadDeLaFacturaElectronica : MedioDeGarantiaElectronica → Bool
  | .firmaElectronicaAvanzada => true
  | .selloElectronicoAvanzado => true
  | .intercambioElectronicoDeDatos => true
  | .otroMedioValidadoPorLaAgencia => true
  | .ninguno => false

/-- [RRF 10.1.a] La firma electrónica avanzada garantiza la factura electrónica. -/
example : garantizaLaAutenticidadDeLaFacturaElectronica .firmaElectronicaAvanzada = true := by decide

/-- [RRF 10.1] Sin firma, sello, intercambio ni validación no hay garantía. -/
example : garantizaLaAutenticidadDeLaFacturaElectronica .ninguno = false := by decide

/-- [RRF 10.1] Los cuatro medios del art. 10.1 garantizan la autenticidad y ninguno más. -/
theorem losMediosDelArt10GarantizanLaAutenticidad (m : MedioDeGarantiaElectronica) :
    garantizaLaAutenticidadDeLaFacturaElectronica m = true ↔ m ≠ .ninguno := by
  cases m <;> simp [garantizaLaAutenticidadDeLaFacturaElectronica]

/-! ## Plazo para la expedición de las facturas (art. 11) -/

/-- `true` si las dos fechas son el mismo día. -/
def laMismaFecha (a b : Fecha) : Bool :=
  Fecha.le a b && Fecha.le b a

/-- [RRF 11] Datos que fijan el plazo de expedición de la factura. -/
structure Expedicion where
  /-- [RRF 11.1] Fecha en que se produce el devengo del Impuesto. -/
  fechaDelDevengo : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 11.1] Fecha de realización de la operación. -/
  fechaDeLaOperacion : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 11] Fecha en que se expide la factura. -/
  fechaDeExpedicion : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 11.1] El destinatario es un empresario o profesional que actúa como tal. -/
  destinatarioEmpresario : Bool := false
  /-- [RRF 11.2] Entrega de bienes comprendida en el art. 75.Uno.8.º de la Ley del Impuesto. -/
  entregaDelArt75UnoOcho : Bool := false
  /-- [RRF 11.2] Fecha en que se inicia la expedición o el transporte de los bienes. -/
  fechaDeInicioDeLaExpedicionOTransporte : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 11.3] Operación acogida al régimen especial del criterio de caja. -/
  criterioDeCaja : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] La factura se expide «en el momento
de realizarse la operación»: el mismo día, o hasta el último día del mes de la operación si el
criterio adopta la lectura alternativa. -/
def expedidaEnElMomentoDeLaOperacion (e : Expedicion) (c : Criterios := {}) : Bool :=
  if c.elMomentoDeLaOperacionExigeElMismoDia then
    laMismaFecha e.fechaDeExpedicion e.fechaDeLaOperacion
  else
    Fecha.le e.fechaDeExpedicion
      (ultimoDiaDelMes e.fechaDeLaOperacion.anio e.fechaDeLaOperacion.mes)

/-- [RRF 11] ¿Se cumple el plazo de expedición? -/
def plazoDeExpedicionCumplido (e : Expedicion) (c : Criterios := {}) : Bool :=
  if e.entregaDelArt75UnoOcho then
    Fecha.lt e.fechaDeExpedicion (dieciseisDelMesSiguiente e.fechaDeInicioDeLaExpedicionOTransporte)
  else if e.criterioDeCaja then
    (if e.destinatarioEmpresario then
      Fecha.lt e.fechaDeExpedicion (dieciseisDelMesSiguiente e.fechaDeLaOperacion)
     else expedidaEnElMomentoDeLaOperacion e c)
  else if e.destinatarioEmpresario then
    Fecha.lt e.fechaDeExpedicion (dieciseisDelMesSiguiente e.fechaDelDevengo)
  else expedidaEnElMomentoDeLaOperacion e c

/-- [RRF 11.1] La factura se expide el mismo día de la operación. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
      fechaDeExpedicion := ⟨2013, 3, 3⟩ } = true := by decide

/-- [RRF 11.1] La factura al consumidor final expedida al día siguiente incumple. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
      fechaDeExpedicion := ⟨2013, 3, 4⟩ } = false := by decide

/-- [RRF 11.1] Al empresario destinatario le basta con expedir antes del día 16 del mes siguiente. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
      fechaDeExpedicion := ⟨2013, 2, 15⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] El día 16 del mes siguiente es el primero que incumple. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
      fechaDeExpedicion := ⟨2013, 2, 16⟩, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11.1] El devengo de diciembre lleva el plazo a enero del año siguiente. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 12, 20⟩, fechaDeLaOperacion := ⟨2013, 12, 20⟩,
      fechaDeExpedicion := ⟨2014, 1, 15⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.2] En las entregas del art. 75.Uno.8.º el plazo se cuenta desde el inicio de la expedición
o del transporte. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
      fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
      fechaDeExpedicion := ⟨2013, 5, 15⟩, entregaDelArt75UnoOcho := true } = true := by decide

/-- [RRF 11.2] Un día más tarde ya incumple el apartado 2. -/
example : plazoDeExpedicionCumplido
    { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
      fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
      fechaDeExpedicion := ⟨2013, 5, 16⟩, entregaDelArt75UnoOcho := true } = false := by decide

/-- [RRF 11.3] En el criterio de caja, la factura al empresario se expide antes del día 16 del mes
siguiente a la operación. -/
example : plazoDeExpedicionCumplido
    { fechaDeLaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 15⟩,
      criterioDeCaja := true, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] [RRF 11.2] [RRF 11.3] El plazo no es el mismo en los cuatro casos: una factura
expedida el 15 de febrero por una operación de 20 de enero cumple con destinatario empresario, cumple
en criterio de caja y no cumple con destinatario consumidor final (con la lectura adoptada del
criterio `elMomentoDeLaOperacionExigeElMismoDia`). -/
theorem elPlazoDependeDelDestinatarioYDelRegimen :
    plazoDeExpedicionCumplido
        { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
          fechaDeExpedicion := ⟨2013, 2, 15⟩, destinatarioEmpresario := true } = true ∧
      plazoDeExpedicionCumplido
        { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
          fechaDeExpedicion := ⟨2013, 2, 15⟩, criterioDeCaja := true,
          destinatarioEmpresario := true } = true ∧
      plazoDeExpedicionCumplido
        { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
          fechaDeExpedicion := ⟨2013, 2, 15⟩ } = false := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] La factura al consumidor expedida al
día siguiente de la operación depende de la lectura del «momento»: incumple con la adoptada y cumple
con la alternativa. -/
theorem laFacturaAlConsumidorDelDiaSiguienteDependeDelCriterio (c : Criterios) :
    plazoDeExpedicionCumplido
        { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
          fechaDeExpedicion := ⟨2013, 3, 4⟩ } c =
      !c.elMomentoDeLaOperacionExigeElMismoDia := by
  cases h : c.elMomentoDeLaOperacionExigeElMismoDia <;>
    simp [plazoDeExpedicionCumplido, expedidaEnElMomentoDeLaOperacion, laMismaFecha, h,
      Fecha.le, ultimoDiaDelMes, diasDelMes]

/-- [RRF 11.2] El apartado 2 se impone a los demás: la entrega del art. 75.Uno.8.º con destinatario
empresario se cuenta desde el transporte y no desde el devengo. -/
theorem laEntregaDelArt75UnoOchoCuentaDesdeElTransporte :
    plazoDeExpedicionCumplido
        { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
          fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
          fechaDeExpedicion := ⟨2013, 5, 15⟩, entregaDelArt75UnoOcho := true,
          destinatarioEmpresario := true } = true ∧
      plazoDeExpedicionCumplido
        { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
          fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
          fechaDeExpedicion := ⟨2013, 5, 16⟩, entregaDelArt75UnoOcho := true,
          destinatarioEmpresario := true } = false := by
  refine ⟨by decide, by decide⟩

/-! ## Moneda y lengua (art. 12) -/

/-- [RRF 12.1] Moneda en que se expresan los importes de la factura. -/
inductive Moneda where
  /-- [RRF 12.1] Euro. -/
  | euro
  /-- [RRF 12.1] Cualquier otra moneda. -/
  | otra
  deriving Repr, DecidableEq, BEq

/-- [RRF 12] Datos de moneda y lengua de la factura. -/
structure DatosFormalesDeLaFactura where
  /-- [RRF 12.1] Moneda de los importes. -/
  moneda : Moneda := .euro
  /-- [RRF 12.1] El importe del Impuesto repercutido se expresa en euros, al tipo de cambio del
  art. 79.Once de la Ley del Impuesto. -/
  laCuotaSeExpresaEnEuros : Bool := true
  /-- [RRF 12.2] La Administración exige la traducción de una factura expedida en lengua no oficial. -/
  laAdministracionExigeTraduccion : Bool := false
  /-- [RRF 12.2] Se aporta la traducción al castellano o a otra lengua oficial en España. -/
  seAportaTraduccion : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 12.1] [RRF 12.2] ¿Cumple la factura la regla de moneda y lengua? -/
def cumpleMonedaYLengua (d : DatosFormalesDeLaFactura) : Bool :=
  (d.moneda = .euro || d.laCuotaSeExpresaEnEuros) &&
    !(d.laAdministracionExigeTraduccion && !d.seAportaTraduccion)

/-- [RRF 12.1] La factura en otra moneda con la cuota en euros cumple. -/
example : cumpleMonedaYLengua { moneda := .otra } = true := by decide

/-- [RRF 12.1] La factura en otra moneda con la cuota en esa moneda no cumple. -/
example : cumpleMonedaYLengua { moneda := .otra, laCuotaSeExpresaEnEuros := false } = false := by
  decide

/-- [RRF 12.2] La Administración puede exigir la traducción y, sin ella, la factura no cumple. -/
example : cumpleMonedaYLengua
    { moneda := .otra, laAdministracionExigeTraduccion := true } = false := by decide

/-- [RRF 12.2] Aportada la traducción, cumple. -/
example : cumpleMonedaYLengua
    { moneda := .otra, laAdministracionExigeTraduccion := true, seAportaTraduccion := true } = true := by
  decide

/-- [RRF 12.1] Es la cuota del Impuesto, y no el resto de los importes, la que ha de expresarse en
euros: con la cuota en euros, cualquier moneda sirve. -/
theorem laCuotaEnEurosSalvaLaMonedaExtranjera (d : DatosFormalesDeLaFactura)
    (h : d.laCuotaSeExpresaEnEuros = true) (h2 : d.laAdministracionExigeTraduccion = false) :
    cumpleMonedaYLengua d = true := by
  simp [cumpleMonedaYLengua, h, h2]

/-! ## Facturas recapitulativas (art. 13) -/

/-- [RRF 13] Datos de la factura recapitulativa. -/
structure Recapitulativa where
  /-- [RRF 13.1] Las operaciones se han efectuado dentro de un mismo mes natural. -/
  operacionesDelMismoMesNatural : Bool := false
  /-- [RRF 13.1] Las operaciones son para un mismo destinatario. -/
  mismoDestinatario : Bool := false
  /-- [RRF 13.2] Fecha de la última de las operaciones documentadas. -/
  fechaDeLaUltimaOperacion : Fecha := ⟨2013, 1, 31⟩
  /-- [RRF 13.2] Fecha de expedición de la factura recapitulativa. -/
  fechaDeExpedicion : Fecha := ⟨2013, 1, 31⟩
  /-- [RRF 13.2] El destinatario es un empresario o profesional que actúa como tal. -/
  destinatarioEmpresario : Bool := false
  /-- [RRF 13.3] Entrega de bienes comprendida en el art. 75.Uno.8.º. -/
  entregaDelArt75UnoOcho : Bool := false
  /-- [RRF 13.3] Fecha en que se inicia la expedición o el transporte. -/
  fechaDeInicioDeLaExpedicionOTransporte : Fecha := ⟨2013, 1, 1⟩
  deriving Repr, DecidableEq, BEq

/-- [RRF 13.1] ¿Cabe agrupar las operaciones en una sola factura? Sólo si son de un mismo mes natural
y de un mismo destinatario. -/
def cabeFacturaRecapitulativa (r : Recapitulativa) : Bool :=
  r.operacionesDelMismoMesNatural && r.mismoDestinatario

/-- [RRF 13.2] [RRF 13.3] ¿Se cumple el plazo de la factura recapitulativa? -/
def plazoDeRecapitulativaCumplido (r : Recapitulativa) : Bool :=
  if r.entregaDelArt75UnoOcho then
    Fecha.lt r.fechaDeExpedicion (dieciseisDelMesSiguiente r.fechaDeInicioDeLaExpedicionOTransporte)
  else if r.destinatarioEmpresario then
    Fecha.lt r.fechaDeExpedicion (dieciseisDelMesSiguiente r.fechaDeLaUltimaOperacion)
  else
    Fecha.le r.fechaDeExpedicion
      (ultimoDiaDelMes r.fechaDeLaUltimaOperacion.anio r.fechaDeLaUltimaOperacion.mes)

/-- [RRF 13.1] Operaciones del mismo mes para el mismo destinatario caben en una factura. -/
example : cabeFacturaRecapitulativa
    { operacionesDelMismoMesNatural := true, mismoDestinatario := true } = true := by decide

/-- [RRF 13.1] Operaciones de meses distintos no caben. -/
example : cabeFacturaRecapitulativa { mismoDestinatario := true } = false := by decide

/-- [RRF 13.1] Operaciones para destinatarios distintos tampoco. -/
example : cabeFacturaRecapitulativa { operacionesDelMismoMesNatural := true } = false := by decide

/-- [RRF 13.2] Al consumidor final, la recapitulativa se expide como máximo el último día del mes. -/
example : plazoDeRecapitulativaCumplido
    { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
      fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 1, 31⟩ } = true := by
  decide

/-- [RRF 13.2] Un día de febrero ya incumple. -/
example : plazoDeRecapitulativaCumplido
    { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
      fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 1⟩ } = false := by
  decide

/-- [RRF 13.2] Al empresario, antes del día 16 del mes siguiente. -/
example : plazoDeRecapitulativaCumplido
    { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
      fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 15⟩,
      destinatarioEmpresario := true } = true := by decide

/-- [RRF 13.2] El día 16 incumple. -/
example : plazoDeRecapitulativaCumplido
    { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
      fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 16⟩,
      destinatarioEmpresario := true } = false := by decide

/-- [RRF 13.3] En las entregas del art. 75.Uno.8.º el plazo va desde el transporte. -/
example : plazoDeRecapitulativaCumplido
    { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
      fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
      fechaDeExpedicion := ⟨2013, 5, 15⟩, entregaDelArt75UnoOcho := true } = true := by decide

/-- [RRF 13.1] [RRF 13.2] La recapitulativa al consumidor tiene el doble límite del mes natural: las
operaciones han de ser del mismo mes y la factura ha de expedirse antes de que acabe. -/
theorem laRecapitulativaAlConsumidorSeQuedaEnElMes :
    plazoDeRecapitulativaCumplido
        { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
          fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 1, 31⟩ } = true ∧
      plazoDeRecapitulativaCumplido
        { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
          fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 1⟩ } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 13.2] Con destinatario empresario, el plazo se alarga al día 16 del mes siguiente. -/
theorem laRecapitulativaAlEmpresarioLlegaAlDiaDieciseis (r : Recapitulativa)
    (h : r.destinatarioEmpresario = true) (h2 : r.entregaDelArt75UnoOcho = false)
    (h3 : Fecha.lt r.fechaDeExpedicion (dieciseisDelMesSiguiente r.fechaDeLaUltimaOperacion) = true) :
    plazoDeRecapitulativaCumplido r = true := by
  simp [plazoDeRecapitulativaCumplido, h, h2, h3]

/-! ## Duplicados de las facturas (art. 14) -/

/-- [RRF 14.2] [RRF 14.4] Ejemplar de la factura. -/
inductive EjemplarDeFactura where
  /-- [RRF 14.1] Original. -/
  | original
  /-- [RRF 14.2] Duplicado. -/
  | duplicado
  deriving Repr, DecidableEq, BEq

/-- [RRF 14] Datos de la emisión de un ejemplar de la factura. -/
structure EmisionDeEjemplar where
  /-- [RRF 14] Ejemplar que se expide. -/
  ejemplar : EjemplarDeFactura := .original
  /-- [RRF 14.2.a] En una misma entrega o prestación concurren varios destinatarios. -/
  variosDestinatariosEnLaMismaOperacion : Bool := false
  /-- [RRF 14.2.b] Se ha perdido el original. -/
  perdidaDelOriginal : Bool := false
  /-- [RRF 14.2.a] Consta en el original y en cada duplicado la porción de base y de cuota de cada
  destinatario. -/
  porcionDeBaseYCuotaPorDestinatario : Bool := false
  /-- [RRF 14.4] El ejemplar duplicado lleva la expresión «duplicado». -/
  constaLaExpresionDuplicado : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 14.1] [RRF 14.2] ¿Es admisible el ejemplar? Un solo original y duplicados sólo por las dos
causas del apartado 2, con la porción de cada destinatario cuando concurren varios. -/
def admiteElEjemplar (e : EmisionDeEjemplar) : Bool :=
  match e.ejemplar with
  | .original => true
  | .duplicado =>
      (e.variosDestinatariosEnLaMismaOperacion || e.perdidaDelOriginal) &&
        (if e.variosDestinatariosEnLaMismaOperacion then e.porcionDeBaseYCuotaPorDestinatario
         else true)

/-- [RRF 14.4] ¿Lleva el ejemplar la expresión que le corresponde? -/
def elEjemplarEstaBienIdentificado (e : EmisionDeEjemplar) : Bool :=
  match e.ejemplar with
  | .original => true
  | .duplicado => e.constaLaExpresionDuplicado

/-- [RRF 14.1] El original siempre es admisible. -/
example : admiteElEjemplar {} = true := by decide

/-- [RRF 14.2] El duplicado sin causa no es admisible. -/
example : admiteElEjemplar { ejemplar := .duplicado } = false := by decide

/-- [RRF 14.2.b] El duplicado por pérdida del original sí lo es. -/
example : admiteElEjemplar
    { ejemplar := .duplicado, perdidaDelOriginal := true } = true := by decide

/-- [RRF 14.2.a] Con varios destinatarios, el duplicado exige la porción de cada uno. -/
example : admiteElEjemplar
    { ejemplar := .duplicado, variosDestinatariosEnLaMismaOperacion := true } = false := by decide

/-- [RRF 14.2.a] Con la porción de base y cuota, es admisible. -/
example : admiteElEjemplar
    { ejemplar := .duplicado, variosDestinatariosEnLaMismaOperacion := true,
      porcionDeBaseYCuotaPorDestinatario := true } = true := by decide

/-- [RRF 14.4] El duplicado sin la expresión «duplicado» no está bien identificado. -/
example : elEjemplarEstaBienIdentificado { ejemplar := .duplicado } = false := by decide

/-- [RRF 14.2] [RRF 14.4] El duplicado admisible ha de llevar además la expresión «duplicado»: las
dos condiciones son independientes. -/
theorem elDuplicadoAdmisiblePuedeNoEstarIdentificado :
    admiteElEjemplar { ejemplar := .duplicado, perdidaDelOriginal := true } = true ∧
      elEjemplarEstaBienIdentificado { ejemplar := .duplicado, perdidaDelOriginal := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 14.1] [RRF 14.2] No cabe un segundo original: la única forma de repetir el ejemplar es el
duplicado, y el duplicado necesita una de las dos causas del apartado 2. -/
theorem elDuplicadoNecesitaCausa (e : EmisionDeEjemplar) (h : e.ejemplar = .duplicado)
    (ha : admiteElEjemplar e = true) :
    e.perdidaDelOriginal = true ∨ e.variosDestinatariosEnLaMismaOperacion = true := by
  by_cases h1 : e.perdidaDelOriginal = true
  · exact Or.inl h1
  · by_cases h2 : e.variosDestinatariosEnLaMismaOperacion = true
    · exact Or.inr h2
    · have hf : admiteElEjemplar e = false := by
        simp [admiteElEjemplar, h, h1, h2]
      rw [hf] at ha
      exact Bool.noConfusion ha

/-! ## Facturas rectificativas (art. 15) -/

/-- [RRF 15] Motivo por el que se expide una nueva factura. -/
inductive MotivoDeNuevaFactura where
  /-- [RRF 15.1] La factura original no cumple algún requisito de los arts. 6 ó 7. -/
  | faltaDeRequisito
  /-- [RRF 15.2] Las cuotas impositivas repercutidas se determinaron incorrectamente. -/
  | cuotaDeterminadaIncorrectamente
  /-- [RRF 15.2] Concurren las circunstancias del art. 80 de la Ley del Impuesto. -/
  | circunstanciaDelArt80
  /-- [RRF 15.2] Devolución de mercancías o envases en un suministro posterior al mismo destinatario. -/
  | devolucionDeMercanciasOEnvases
  /-- [RRF 15.6] Sustitución o canje de una factura simplificada expedida antes. -/
  | sustitucionOCanjeDeSimplificada
  deriving Repr, DecidableEq, BEq

/-- [RRF 15] Datos de la nueva factura que rectifica o sustituye a otra. -/
structure Rectificacion where
  /-- [RRF 15] Motivo de la nueva factura. -/
  motivo : MotivoDeNuevaFactura := .faltaDeRequisito
  /-- [RRF 15.3] Fecha del devengo del Impuesto o de las circunstancias del art. 80. -/
  fechaDelDevengoOCircunstancia : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 15.3] Fecha de expedición de la factura rectificativa. -/
  fechaDeExpedicion : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 15.2] La devolución se produce con ocasión de un suministro posterior al mismo destinatario. -/
  suministroPosteriorAlMismoDestinatario : Bool := false
  /-- [RRF 15.2] El tipo impositivo es el mismo en todas las operaciones. -/
  mismoTipoImpositivoEnAmbasOperaciones : Bool := false
  /-- [RRF 15.2] Por la operación en la que se entregaron las mercancías o los envases se había
  expedido factura. -/
  seExpidioFacturaPorLaOperacionDeLaEntrega : Bool := false
  /-- [RRF 15.6] La factura simplificada sustituida cumplía los requisitos del art. 7.1. -/
  laSimplificadaCumpliaElApartadoUnoDelArt7 : Bool := true
  deriving Repr, DecidableEq, BEq

/-- [RRF 15.1] [RRF 15.2] [RRF 15.6] ¿Procede expedir factura rectificativa? No procede en la
devolución de mercancías o envases que se resta en el suministro posterior al mismo tipo y por la que
se había expedido factura, ni en la sustitución de una simplificada que cumplía el art. 7.1. -/
def procedeFacturaRectificativa (r : Rectificacion) : Bool :=
  match r.motivo with
  | .faltaDeRequisito => true
  | .cuotaDeterminadaIncorrectamente => true
  | .circunstanciaDelArt80 => true
  | .devolucionDeMercanciasOEnvases =>
      !(r.suministroPosteriorAlMismoDestinatario && r.mismoTipoImpositivoEnAmbasOperaciones &&
        r.seExpidioFacturaPorLaOperacionDeLaEntrega)
  | .sustitucionOCanjeDeSimplificada => !r.laSimplificadaCumpliaElApartadoUnoDelArt7

/-- [RRF 15.3] ¿Está en plazo la factura rectificativa? -/
def dentroDelPlazoDeRectificacion (r : Rectificacion) (c : Criterios := {}) : Bool :=
  if c.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion then
    Fecha.le r.fechaDeExpedicion (aniosDespues r.fechaDelDevengoOCircunstancia 4)
  else Fecha.lt r.fechaDeExpedicion (aniosDespues r.fechaDelDevengoOCircunstancia 4)

/-- [RRF 15.1] La factura que no cumple los requisitos del art. 6 se rectifica. -/
example : procedeFacturaRectificativa { motivo := .faltaDeRequisito } = true := by decide

/-- [RRF 15.2] La cuota mal determinada obliga a rectificar. -/
example : procedeFacturaRectificativa { motivo := .cuotaDeterminadaIncorrectamente } = true := by
  decide

/-- [RRF 15.2] La devolución de envases sin suministro posterior al mismo tipo obliga a rectificar. -/
example : procedeFacturaRectificativa
    { motivo := .devolucionDeMercanciasOEnvases } = true := by decide

/-- [RRF 15.2] Con las tres condiciones del párrafo segundo — suministro posterior al mismo
destinatario, mismo tipo en todas las operaciones y factura por la operación en la que se entregaron
—, el importe se resta en la factura posterior y no hay rectificativa. -/
example : procedeFacturaRectificativa
    { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := true,
      mismoTipoImpositivoEnAmbasOperaciones := true,
      seExpidioFacturaPorLaOperacionDeLaEntrega := true } = false := by decide

/-- [RRF 15.2] Si por la operación en la que se entregaron no se había expedido factura, falta la
tercera condición y vuelve la regla general de la rectificativa. -/
example : procedeFacturaRectificativa
    { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := true,
      mismoTipoImpositivoEnAmbasOperaciones := true,
      seExpidioFacturaPorLaOperacionDeLaEntrega := false } = true := by decide

/-- [RRF 15.2] La resta en el suministro posterior exige las tres condiciones del párrafo segundo. Sin
factura por la operación en la que se entregaron las mercancías o los envases no cabe restar el
importe en la factura del suministro posterior, y la devolución se documenta por la regla general de
la factura rectificativa. -/
theorem laDevolucionSinFacturaOriginalNoSeRestaEnElSuministroPosterior (r : Rectificacion)
    (h : r.motivo = .devolucionDeMercanciasOEnvases)
    (h2 : r.seExpidioFacturaPorLaOperacionDeLaEntrega = false) :
    procedeFacturaRectificativa r = true := by
  simp [procedeFacturaRectificativa, h, h2]

/-- [RRF 15.6] La sustitución de una simplificada conforme al art. 7.1 no es rectificativa. -/
example : procedeFacturaRectificativa
    { motivo := .sustitucionOCanjeDeSimplificada } = false := by decide

/-- [RRF 15.6] Si la simplificada sustituida no cumplía el art. 7.1, la nueva factura sí rectifica. -/
example : procedeFacturaRectificativa
    { motivo := .sustitucionOCanjeDeSimplificada,
      laSimplificadaCumpliaElApartadoUnoDelArt7 := false } = true := by decide

/-- [RRF 15.3] La rectificativa de un devengo de 2018 expedida el 31 de enero de 2022 está en plazo. -/
example : dentroDelPlazoDeRectificacion
    { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
      fechaDeExpedicion := ⟨2022, 1, 31⟩ } = true := by decide

/-- [RRF 15.3] [Criterios.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion] La expedida el 2 de
febrero de 2022 ya está fuera de plazo. -/
example : dentroDelPlazoDeRectificacion
    { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
      fechaDeExpedicion := ⟨2022, 2, 2⟩ } = false := by decide

/-- [RRF 15.3] [Criterios.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion] El mismo día del cuarto
aniversario depende de la lectura: en plazo con la adoptada y fuera con la alternativa. -/
theorem elCuartoAniversarioDependeDelCriterio (c : Criterios) :
    dentroDelPlazoDeRectificacion
        { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
          fechaDeExpedicion := ⟨2022, 2, 1⟩ } c =
      c.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion := by
  cases h : c.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion <;>
    simp [dentroDelPlazoDeRectificacion, h, Fecha.le, Fecha.lt, aniosDespues]

/-- [RRF 15.3] Un día después del cuarto aniversario queda fuera en las dos lecturas. -/
theorem pasadoElCuartoAniversarioNoCabeRectificar (c : Criterios) :
    dentroDelPlazoDeRectificacion
        { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
          fechaDeExpedicion := ⟨2022, 2, 2⟩ } c = false := by
  cases h : c.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion <;>
    simp [dentroDelPlazoDeRectificacion, h, Fecha.le, Fecha.lt, aniosDespues]

/-- [RRF 15.4] [RRF 15.5] Contenido de la factura rectificativa. -/
structure ContenidoDeLaRectificativa where
  /-- [RRF 15.5] Referencia a la factura rectificada y a las especificaciones que se modifican. -/
  referenciaALaFacturaRectificadaYALoQueSeModifica : Bool := false
  /-- [RRF 15.5] Los datos del art. 6.1.f), g) y h) expresan la rectificación efectuada. -/
  expresaElImporteDeLaRectificacion : Bool := false
  /-- [RRF 15.4] Se identifican todas las facturas rectificadas cuando se rectifican varias en un solo
  documento. -/
  identificaTodasLasFacturasRectificadas : Bool := false
  /-- [RRF 15.4] La modificación deriva de descuentos o bonificaciones por volumen de operaciones o
  está autorizada por el Departamento de Gestión Tributaria. -/
  descuentosPorVolumenOAutorizacion : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 15.4] [RRF 15.5] ¿Cumple la rectificativa el contenido que le exige el art. 15? -/
def cumpleElContenidoDeLaRectificativa (c : ContenidoDeLaRectificativa) : Bool :=
  c.referenciaALaFacturaRectificadaYALoQueSeModifica && c.expresaElImporteDeLaRectificacion &&
    (c.descuentosPorVolumenOAutorizacion || c.identificaTodasLasFacturasRectificadas)

/-- [RRF 15.5] La rectificativa que no referencia la factura rectificada no cumple. -/
example : cumpleElContenidoDeLaRectificativa
    { expresaElImporteDeLaRectificacion := true,
      identificaTodasLasFacturasRectificadas := true } = false := by decide

/-- [RRF 15.5] Con referencia e importe, y una sola factura rectificada identificada, cumple. -/
example : cumpleElContenidoDeLaRectificativa
    { referenciaALaFacturaRectificadaYALoQueSeModifica := true,
      expresaElImporteDeLaRectificacion := true,
      identificaTodasLasFacturasRectificadas := true } = true := by decide

/-- [RRF 15.4] El descuento por volumen de operaciones dispensa de identificar las facturas rectificadas:
basta determinar el periodo. -/
theorem elDescuentoPorVolumenDispensaDeIdentificarLasFacturas :
    cumpleElContenidoDeLaRectificativa
        { referenciaALaFacturaRectificadaYALoQueSeModifica := true,
          expresaElImporteDeLaRectificacion := true,
          descuentosPorVolumenOAutorizacion := true } = true := by decide

/-- [RRF 15.5] Sin expresar la rectificación, la factura no cumple el apartado 5 aunque identifique la
factura rectificada. -/
theorem laRectificativaSinImporteNoCumple (c : ContenidoDeLaRectificativa)
    (h : c.expresaElImporteDeLaRectificacion = false) :
    cumpleElContenidoDeLaRectificativa c = false := by
  simp [cumpleElContenidoDeLaRectificativa, h]

/-- [RRF 15.6] [RRF DT2] ¿Cabe la sustitución o canje de los documentos sustitutivos dentro de los
cuatro años siguientes al devengo? -/
def admiteLaSustitucionTransitoria (fechaDelDevengo fechaDeLaSustitucion : Fecha)
    (c : Criterios := {}) : Bool :=
  if c.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion then
    Fecha.le fechaDeLaSustitucion (aniosDespues fechaDelDevengo 4)
  else Fecha.lt fechaDeLaSustitucion (aniosDespues fechaDelDevengo 4)

/-- [RRF DT2] El canje de un documento sustitutivo de 2013 hecho en 2016 está en plazo. -/
example : admiteLaSustitucionTransitoria ⟨2013, 3, 1⟩ ⟨2016, 12, 31⟩ = true := by decide

/-- [RRF DT2] El de 2017 ya está fuera del plazo de cuatro años. -/
example : admiteLaSustitucionTransitoria ⟨2013, 3, 1⟩ ⟨2017, 3, 2⟩ = false := by decide

/-! ## Particularidades de los regímenes especiales (art. 16) -/

/-- [RRF 16] Régimen especial del Impuesto con reglas propias de facturación. -/
inductive RegimenEspecial where
  /-- [RRF 16.1] Régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaYPesca
  /-- [RRF 16.2] Régimen especial de los bienes usados, objetos de arte, antigüedades y objetos de
  colección. -/
  | bienesUsadosObjetosDeArteYAntiguedades
  /-- [RRF 16.3] Régimen especial de las agencias de viajes. -/
  | agenciasDeViajes
  /-- [RRF 16.4] Régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  deriving Repr, DecidableEq, BEq

/-- [RRF 16.2.c)] [RRF 16.3] ¿Puede consignarse por separado la cuota repercutida? No en el régimen de
los bienes usados ni en el de las agencias de viajes, en que el Impuesto se entiende incluido en el
precio. -/
def puedeConsignarSeparadamenteLaCuota : RegimenEspecial → Bool
  | .bienesUsadosObjetosDeArteYAntiguedades => false
  | .agenciasDeViajes => false
  | .agriculturaGanaderiaYPesca => true
  | .recargoDeEquivalencia => true

/-- [RRF 16.2.c)] El revendedor de bienes usados no consigna la cuota por separado. -/
example : puedeConsignarSeparadamenteLaCuota .bienesUsadosObjetosDeArteYAntiguedades = false := by
  decide

/-- [RRF 16.3] La agencia de viajes tampoco. -/
example : puedeConsignarSeparadamenteLaCuota .agenciasDeViajes = false := by decide

/-- [RRF 16.1] Datos del recibo que expide quien reintegra las compensaciones del régimen especial de
la agricultura, ganadería y pesca. -/
inductive RequisitoDelRecibo where
  /-- [RRF 16.1.a] Serie y número, con numeración correlativa. -/
  | serieYNumero
  /-- [RRF 16.1.b] Nombre, NIF y domicilio del obligado y del titular de la explotación, con
  indicación del régimen. -/
  | datosDelObligadoYDelTitular
  /-- [RRF 16.1.c] Descripción de los bienes o servicios y lugar y fecha de realización. -/
  | descripcionYLugarYFecha
  /-- [RRF 16.1.d] Precio determinado con arreglo al art. 130.Cinco de la Ley del Impuesto. -/
  | precioDelArt130Cinco
  /-- [RRF 16.1.e] Porcentaje de compensación aplicado. -/
  | porcentajeDeCompensacion
  /-- [RRF 16.1.f] Importe de la compensación. -/
  | importeDeLaCompensacion
  /-- [RRF 16.1.g] Firma del titular de la explotación. -/
  | firmaDelTitular
  deriving Repr, DecidableEq, BEq

/-- [RRF 16.1] Datos que exige el recibo del régimen especial de la agricultura, ganadería y pesca. -/
def requisitosDelRecibo : List RequisitoDelRecibo :=
  [.serieYNumero, .datosDelObligadoYDelTitular, .descripcionYLugarYFecha, .precioDelArt130Cinco,
   .porcentajeDeCompensacion, .importeDeLaCompensacion, .firmaDelTitular]

/-- [RRF 16.1] ¿Cumple el recibo con los siete datos del apartado 1? -/
def cumpleElRecibo (contenido : List RequisitoDelRecibo) : Bool :=
  requisitosDelRecibo.all (fun r => contenido.contains r)

/-- [RRF 16.1] El recibo con los siete datos cumple. -/
example : cumpleElRecibo requisitosDelRecibo = true := by decide

/-- [RRF 16.1.g] Sin la firma del titular, el recibo no cumple. -/
example : cumpleElRecibo
    [.serieYNumero, .datosDelObligadoYDelTitular, .descripcionYLugarYFecha, .precioDelArt130Cinco,
     .porcentajeDeCompensacion, .importeDeLaCompensacion] = false := by decide

/-- [RRF 16.4] ¿Exige el régimen facturas separadas para documentar sus operaciones? Sólo el recargo de
equivalencia, que las exige «en todo caso». -/
def exigeFacturasSeparadas : RegimenEspecial → Bool
  | .recargoDeEquivalencia => true
  | _ => false

/-- [RRF 16.4] Las entregas con recargo de equivalencia se documentan en facturas separadas. -/
example : exigeFacturasSeparadas .recargoDeEquivalencia = true := by decide

/-- [RRF 16.1.g] El recibo del régimen de la agricultura sin la firma del titular no cumple: los siete
datos del apartado 1 son condición necesaria del cumplimiento. -/
theorem elReciboSinLaFirmaNoCumple (contenido : List RequisitoDelRecibo)
    (h : contenido.contains .firmaDelTitular = false) : cumpleElRecibo contenido = false := by
  simp [cumpleElRecibo, requisitosDelRecibo, h]

/-! ## Remisión de las facturas (arts. 17 y 18) -/

/-- [RRF 18] Datos que fijan el plazo de remisión de la factura al destinatario. -/
structure Remision where
  /-- [RRF 18] Fecha de expedición de la factura. -/
  fechaDeExpedicion : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 18] Fecha del devengo del Impuesto. -/
  fechaDelDevengo : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 18] Fecha de realización de la operación acogida al criterio de caja. -/
  fechaDeLaOperacion : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 18] Fecha en que la factura llega al destinatario. -/
  fechaDeEntregaAlDestinatario : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 18] El destinatario es un empresario o profesional que actúa como tal. -/
  destinatarioEmpresario : Bool := false
  /-- [RRF 18] Operación acogida al régimen especial del criterio de caja. -/
  criterioDeCaja : Bool := false
  /-- [RRF 18] La factura es rectificativa. -/
  esRectificativa : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 17] [RRF 18] ¿Se cumple el plazo de remisión? Al destinatario que no es empresario se le
remite en el mismo momento de la expedición; al empresario, antes del día 16 del mes siguiente al
devengo, a la operación o a la expedición según el caso. -/
def plazoDeRemisionCumplido (r : Remision) : Bool :=
  if r.destinatarioEmpresario = false then
    laMismaFecha r.fechaDeEntregaAlDestinatario r.fechaDeExpedicion
  else if r.criterioDeCaja then
    Fecha.lt r.fechaDeEntregaAlDestinatario (dieciseisDelMesSiguiente r.fechaDeLaOperacion)
  else if r.esRectificativa then
    Fecha.lt r.fechaDeEntregaAlDestinatario (dieciseisDelMesSiguiente r.fechaDeExpedicion)
  else Fecha.lt r.fechaDeEntregaAlDestinatario (dieciseisDelMesSiguiente r.fechaDelDevengo)

/-- [RRF 18] Al consumidor final se le remite la factura el mismo día de su expedición. -/
example : plazoDeRemisionCumplido
    { fechaDeExpedicion := ⟨2013, 1, 20⟩, fechaDeEntregaAlDestinatario := ⟨2013, 1, 20⟩ } = true := by
  decide

/-- [RRF 18] Al día siguiente ya no cumple. -/
example : plazoDeRemisionCumplido
    { fechaDeExpedicion := ⟨2013, 1, 20⟩, fechaDeEntregaAlDestinatario := ⟨2013, 1, 21⟩ } = false := by
  decide

/-- [RRF 18] Al empresario se le remite antes del día 16 del mes siguiente al devengo. -/
example : plazoDeRemisionCumplido
    { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 1, 10⟩,
      fechaDeEntregaAlDestinatario := ⟨2013, 2, 15⟩, destinatarioEmpresario := true } = true := by
  decide

/-- [RRF 18] En criterio de caja el plazo va desde la operación. -/
example : plazoDeRemisionCumplido
    { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeLaOperacion := ⟨2013, 3, 5⟩,
      fechaDeExpedicion := ⟨2013, 3, 5⟩, fechaDeEntregaAlDestinatario := ⟨2013, 4, 15⟩,
      destinatarioEmpresario := true, criterioDeCaja := true } = true := by decide

/-- [RRF 18] En las rectificativas, desde la expedición de la factura. -/
example : plazoDeRemisionCumplido
    { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 6, 20⟩,
      fechaDeEntregaAlDestinatario := ⟨2013, 7, 15⟩, destinatarioEmpresario := true,
      esRectificativa := true } = true := by decide

/-- [RRF 18] Remitir la rectificativa el día 16 del mes siguiente ya incumple. -/
example : plazoDeRemisionCumplido
    { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 6, 20⟩,
      fechaDeEntregaAlDestinatario := ⟨2013, 7, 16⟩, destinatarioEmpresario := true,
      esRectificativa := true } = false := by decide

/-- [RRF 18] El destinatario no empresario no tiene el plazo del día 16: su factura se remite en el
momento de la expedición, no antes del día 16 del mes siguiente. -/
theorem elConsumidorNoTieneElPlazoDelDiaDieciseis (r : Remision)
    (h : r.destinatarioEmpresario = false)
    (h3 : laMismaFecha r.fechaDeEntregaAlDestinatario r.fechaDeExpedicion = false) :
    plazoDeRemisionCumplido r = false := by
  simp [plazoDeRemisionCumplido, h, h3]

/-- [RRF 18] Con destinatario empresario, el envío antes del día 16 del mes siguiente al devengo cumple,
aunque no sea el mismo día de la expedición. -/
theorem laRemisionAlEmpresarioLlegaAlDiaDieciseis (r : Remision)
    (h : r.destinatarioEmpresario = true) (h2 : r.criterioDeCaja = false)
    (h3 : r.esRectificativa = false)
    (h4 : Fecha.lt r.fechaDeEntregaAlDestinatario (dieciseisDelMesSiguiente r.fechaDelDevengo) = true) :
    plazoDeRemisionCumplido r = true := by
  simp [plazoDeRemisionCumplido, h, h2, h3, h4]

/-! ## Conservación de facturas y otros documentos (arts. 19 a 23) -/

/-- [RRF 19.1] Documentos que el reglamento obliga a conservar. -/
inductive DocumentoAConservar where
  /-- [RRF 19.1.a] Facturas recibidas. -/
  | facturasRecibidas
  /-- [RRF 19.1.b] Copias o matrices de las facturas expedidas. -/
  | copiasDeLasFacturasExpedidas
  /-- [RRF 19.1.c] Justificantes contables del art. 97.Uno.4.º de la Ley del Impuesto. -/
  | justificantesContables
  /-- [RRF 19.1.d] Recibos del art. 16.1, original para el expedidor y copia para el titular. -/
  | recibosDelArt16
  /-- [RRF 19.1.e] Documentos del art. 97.Uno.3.º en las importaciones. -/
  | documentosDeImportacion
  deriving Repr, DecidableEq, BEq

/-- [RRF 19.1] Datos de la obligación de conservación. -/
structure Conservacion where
  /-- [RRF 19.1] Clase de obligado a la conservación. -/
  claseDeObligado : ClaseDeObligado := .empresarioOProfesional
  /-- [RRF 19.1] Fecha del devengo de la operación documentada. -/
  fechaDelDevengo : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 19.1] Fecha de la comprobación de la Administración. -/
  fechaDeLaComprobacion : Fecha := ⟨2013, 1, 1⟩
  /-- [RRF 19.1] Años del plazo de conservación de la LGT, que el reglamento no cifra. -/
  aniosDelPlazoDeLaLeyGeneralTributaria : Nat := 4
  deriving Repr, DecidableEq, BEq

/-- [RRF 19.1] ¿Alcanza el deber de conservación a este documento? Al sujeto pasivo que no es
empresario o profesional sólo le alcanza por las facturas recibidas y los justificantes contables. -/
def debeConservar (c : Conservacion) (d : DocumentoAConservar) : Bool :=
  match c.claseDeObligado with
  | .empresarioOProfesional => true
  | .otraPersonaOEntidad =>
      d = .facturasRecibidas || d = .justificantesContables
  | .noAlcanzado => false

/-- [RRF 19.1] ¿Está dentro del plazo de conservación? -/
def dentroDelPlazoDeConservacion (c : Conservacion) : Bool :=
  Fecha.le c.fechaDeLaComprobacion
    (aniosDespues c.fechaDelDevengo c.aniosDelPlazoDeLaLeyGeneralTributaria)

/-- [RRF 19.1] El empresario conserva las cinco clases de documentos. -/
example : debeConservar {} .recibosDelArt16 = true := by decide

/-- [RRF 19.1] El sujeto pasivo que no es empresario conserva las facturas recibidas. -/
example : debeConservar { claseDeObligado := .otraPersonaOEntidad } .facturasRecibidas = true := by decide

/-- [RRF 19.1] Pero no las copias de las facturas expedidas. -/
example : debeConservar { claseDeObligado := .otraPersonaOEntidad }
    .copiasDeLasFacturasExpedidas = false := by decide

/-- [RRF 19.1] Los cuatro años de la LGT alcanzan la comprobación del 1 de febrero de 2022 sobre una
operación devengada el 1 de febrero de 2018. -/
example : dentroDelPlazoDeConservacion
    { fechaDelDevengo := ⟨2018, 2, 1⟩, fechaDeLaComprobacion := ⟨2022, 2, 1⟩ } = true := by decide

/-- [RRF 19.1] Un día después, ya no. -/
example : dentroDelPlazoDeConservacion
    { fechaDelDevengo := ⟨2018, 2, 1⟩, fechaDeLaComprobacion := ⟨2022, 2, 2⟩ } = false := by decide

/-- [Simplificación: el plazo de la LGT es un parámetro] Con seis años de la normativa mercantil, la
misma comprobación de 2022 sigue dentro del plazo. -/
example : dentroDelPlazoDeConservacion
    { fechaDelDevengo := ⟨2018, 2, 1⟩, fechaDeLaComprobacion := ⟨2022, 2, 2⟩,
      aniosDelPlazoDeLaLeyGeneralTributaria := 6 } = true := by decide

/-- [RRF 19.1] El sujeto pasivo que no es empresario no conserva las copias de las facturas que expide
ni los recibos del art. 16.1: sólo las facturas recibidas y los justificantes contables. -/
theorem elSujetoPasivoNoEmpresarioConservaSoloLoQueRecibe :
    debeConservar { claseDeObligado := .otraPersonaOEntidad } .facturasRecibidas = true ∧
      debeConservar { claseDeObligado := .otraPersonaOEntidad } .copiasDeLasFacturasExpedidas = false ∧
      debeConservar { claseDeObligado := .otraPersonaOEntidad } .recibosDelArt16 = false := by
  refine ⟨by decide, by decide, by decide⟩


/-- [RRF 19.3] [RRF 19.4] Datos de la conservación material por un tercero. -/
structure EncargoDeConservacion where
  /-- [RRF 19.3] El tercero actúa en todo caso en nombre y por cuenta del obligado. -/
  actuaEnNombreYPorCuentaDelObligado : Bool := true
  /-- [RRF 19.4] El tercero está establecido en la Unión Europea, en Canarias, Ceuta o Melilla o en un
  país con instrumento de asistencia mutua de ámbito similar. -/
  establecidoEnTerritorioConAsistenciaMutua : Bool := true
  /-- [RRF 19.4] Comunicación previa a la Agencia Estatal de Administración Tributaria. -/
  comunicacionPreviaALaAgencia : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 19.3] [RRF 19.4] ¿Es válido el encargo de conservación a un tercero? Ha de actuar en nombre y
por cuenta del obligado y, si no está en territorio con asistencia mutua, ha de comunicarse antes a la
Agencia. -/
def cumpleElEncargoDeConservacion (e : EncargoDeConservacion) : Bool :=
  e.actuaEnNombreYPorCuentaDelObligado &&
    (e.establecidoEnTerritorioConAsistenciaMutua || e.comunicacionPreviaALaAgencia)

/-- [RRF 19.3] El tercero establecido en la Unión Europea cumple el encargo. -/
example : cumpleElEncargoDeConservacion {} = true := by decide

/-- [RRF 19.3] El tercero que no actúa en nombre y por cuenta del obligado no lo cumple. -/
example : cumpleElEncargoDeConservacion
    { actuaEnNombreYPorCuentaDelObligado := false } = false := by decide

/-- [RRF 19.4] El tercero de fuera de la Unión Europea necesita comunicación previa. -/
example : cumpleElEncargoDeConservacion
    { establecidoEnTerritorioConAsistenciaMutua := false } = false := by decide

/-- [RRF 19.4] Con la comunicación previa, el tercero de fuera cumple. -/
example : cumpleElEncargoDeConservacion
    { establecidoEnTerritorioConAsistenciaMutua := false,
      comunicacionPreviaALaAgencia := true } = true := by decide

/-- [RRF 19.3] La conservación por un tercero no traslada la responsabilidad: el encargo se limita a
exigir que actúe en nombre y por cuenta del obligado y, fuera del territorio con asistencia mutua, que
se comunique antes a la Agencia. -/
theorem elTerceroDeFueraSinComunicacionNoCumpleElEncargo (e : EncargoDeConservacion)
    (h : e.establecidoEnTerritorioConAsistenciaMutua = false)
    (h2 : e.comunicacionPreviaALaAgencia = false) :
    cumpleElEncargoDeConservacion e = false := by
  simp [cumpleElEncargoDeConservacion, h, h2]

/-- [RRF 20.1] [RRF 21.1] [RRF 22.2] Datos de la conservación por medios electrónicos. -/
structure ConservacionElectronica where
  /-- [RRF 20.1] La conservación garantiza la autenticidad del origen. -/
  autenticidadDelOrigen : Bool := false
  /-- [RRF 20.1] Garantiza la integridad del contenido. -/
  integridadDelContenido : Bool := false
  /-- [RRF 21.1] Asegura la legibilidad en el formato original. -/
  legibilidadEnElFormatoOriginal : Bool := false
  /-- [RRF 21.2] Permite el acceso en línea a los datos. -/
  accesoEnLinea : Bool := false
  /-- [RRF 21.2] Permite la carga remota y la utilización por la Administración. -/
  cargaRemotaYUtilizacion : Bool := false
  /-- [RRF 21.1] La Administración exige la transformación en lenguaje legible. -/
  laAdministracionExigeTransformacion : Bool := false
  /-- [RRF 21.1] Se aporta la transformación en lenguaje legible. -/
  seTransformaEnLenguajeLegible : Bool := false
  /-- [RRF 22.1] La documentación se pone a disposición del órgano que comprueba, ante cualquier
  solicitud y sin demora injustificada. -/
  sePoneADisposicionSinDemoraInjustificada : Bool := true
  /-- [RRF 22.2] La conservación se efectúa fuera de España. -/
  seConservaFueraDeEspana : Bool := false
  /-- [RRF 22.2] Se comunica con carácter previo a la Agencia. -/
  comunicacionPreviaALaAgencia : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 20.1] [RRF 21] [RRF 22.2] [RRF 23] ¿Es válida la conservación electrónica? Ha de garantizar
autenticidad, integridad y legibilidad, permitir el acceso en línea con carga remota y utilización,
atender la transformación exigida y, fuera de España, comunicarse previamente a la Agencia. -/
def conservacionElectronicaValida (c : ConservacionElectronica) : Bool :=
  c.autenticidadDelOrigen && c.integridadDelContenido && c.legibilidadEnElFormatoOriginal &&
    c.accesoEnLinea && c.cargaRemotaYUtilizacion && c.sePoneADisposicionSinDemoraInjustificada &&
    !(c.laAdministracionExigeTransformacion && !c.seTransformaEnLenguajeLegible) &&
    (c.seConservaFueraDeEspana = false || c.comunicacionPreviaALaAgencia)

/-- [RRF 20.1] La conservación con las tres garantías y el acceso en línea es válida. -/
example : conservacionElectronicaValida
    { autenticidadDelOrigen := true, integridadDelContenido := true,
      legibilidadEnElFormatoOriginal := true, accesoEnLinea := true,
      cargaRemotaYUtilizacion := true } = true := by decide

/-- [RRF 21] Sin acceso en línea no vale la conservación electrónica. -/
example : conservacionElectronicaValida
    { autenticidadDelOrigen := true, integridadDelContenido := true,
      legibilidadEnElFormatoOriginal := true } = false := by decide

/-- [RRF 21.1] La transformación exigida y no aportada invalida la conservación. -/
example : conservacionElectronicaValida
    { autenticidadDelOrigen := true, integridadDelContenido := true,
      legibilidadEnElFormatoOriginal := true, accesoEnLinea := true, cargaRemotaYUtilizacion := true,
      laAdministracionExigeTransformacion := true } = false := by decide

/-- [RRF 22.2] La conservación fuera de España exige comunicación previa. -/
example : conservacionElectronicaValida
    { autenticidadDelOrigen := true, integridadDelContenido := true,
      legibilidadEnElFormatoOriginal := true, accesoEnLinea := true, cargaRemotaYUtilizacion := true,
      seConservaFueraDeEspana := true } = false := by decide

/-- [RRF 22.2] Con la comunicación previa, la conservación fuera de España es válida. -/
example : conservacionElectronicaValida
    { autenticidadDelOrigen := true, integridadDelContenido := true,
      legibilidadEnElFormatoOriginal := true, accesoEnLinea := true, cargaRemotaYUtilizacion := true,
      seConservaFueraDeEspana := true, comunicacionPreviaALaAgencia := true } = true := by decide

/-- [RRF 22.2] [RRF 23] La conservación fuera de España no rebaja las garantías: sigue exigiendo el
acceso en línea y la carga remota, y añade la comunicación previa. -/
theorem laConservacionFueraDeEspanaExigeLaComunicacionPrevia (c : ConservacionElectronica)
    (h : c.seConservaFueraDeEspana = true) (h2 : c.comunicacionPreviaALaAgencia = false) :
    conservacionElectronicaValida c = false := by
  simp [conservacionElectronicaValida, h, h2]

/-! ## Controversias en materia de facturación (art. 24) -/

/-- [RRF 24] Vía de impugnación de una controversia en materia de facturación. -/
inductive ViaDeImpugnacion where
  /-- [RRF 24] Reclamación económico-administrativa. -/
  | reclamacionEconomicoAdministrativa
  /-- [RRF 24] Cualquier otra vía. -/
  | otra
  deriving Repr, DecidableEq, BEq

/-- [RRF 24] Datos de la controversia. -/
structure ControversiaDeFacturacion where
  /-- [RRF 24] La controversia versa sobre la expedición, la rectificación o la remisión de facturas. -/
  versaSobreLaExpedicionRectificacionORemision : Bool := false
  /-- [RRF 24] Está motivada por hechos o cuestiones de derecho de naturaleza tributaria. -/
  motivadaPorHechosODerechoTributario : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 24] ¿Es la controversia de naturaleza tributaria a efectos de la reclamación
económico-administrativa? -/
def viaDeImpugnacion (c : ControversiaDeFacturacion) : ViaDeImpugnacion :=
  if c.versaSobreLaExpedicionRectificacionORemision && c.motivadaPorHechosODerechoTributario then
    .reclamacionEconomicoAdministrativa
  else .otra

/-- [RRF 24] La controversia sobre la expedición motivada por cuestiones tributarias va a la reclamación
económico-administrativa. -/
example : viaDeImpugnacion
    { versaSobreLaExpedicionRectificacionORemision := true,
      motivadaPorHechosODerechoTributario := true } = .reclamacionEconomicoAdministrativa := by decide

/-- [RRF 24] La que se motiva en cuestiones no tributarias no. -/
example : viaDeImpugnacion { versaSobreLaExpedicionRectificacionORemision := true } = .otra := by decide

/-- [RRF 24] Son las dos condiciones, y no una sola, las que llevan la controversia a la vía
económico-administrativa. -/
theorem laViaExigeLasDosCondiciones (c : ControversiaDeFacturacion)
    (h : c.motivadaPorHechosODerechoTributario = false) : viaDeImpugnacion c = .otra := by
  simp [viaDeImpugnacion, h]

/-! ## Título II: otros tributos y el IRPF (arts. 25 y 26) -/

/-- [RRF 25] Ámbito en que se plantea la aplicación del título I. -/
inductive AmbitoDeAplicacion where
  /-- [RRF 25] Operaciones del propio Impuesto sobre el Valor Añadido. -/
  | impuestoSobreElValorAniadido
  /-- [RRF 25] Cualquier otro tributo. -/
  | otroTributo
  /-- [RRF 25] Subvención o ayuda pública. -/
  | subvencionOAyudaPublica
  /-- [RRF 25] Ámbito ajeno al reglamento. -/
  | ajeno
  deriving Repr, DecidableEq, BEq

/-- [RRF 25] Datos de la aplicación del título I a otros ámbitos. -/
structure AplicacionDelTituloI where
  /-- [RRF 25] Ámbito de que se trata. -/
  ambito : AmbitoDeAplicacion := .impuestoSobreElValorAniadido
  /-- [RRF 25] La normativa propia del tributo, subvención o ayuda dispone otra cosa. -/
  laNormaPropiaDisponeOtraCosa : Bool := false
  /-- [RRF 26] Se trata de un contribuyente del IRPF con las particularidades del art. 26. -/
  esContribuyenteDelIrpfDelArt26 : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF 25] ¿Alcanza el título I del reglamento al ámbito? Sí, salvo que sea ajeno o que la normativa
propia disponga otra cosa. -/
def alcanzaElTituloI (a : AplicacionDelTituloI) : Bool :=
  a.ambito != .ajeno && !a.laNormaPropiaDisponeOtraCosa

/-- [RRF 25] El título I alcanza a otro tributo. -/
example : alcanzaElTituloI { ambito := .otroTributo } = true := by decide

/-- [RRF 25] Y a una subvención o ayuda pública. -/
example : alcanzaElTituloI { ambito := .subvencionOAyudaPublica } = true := by decide

/-- [RRF 25] Salvo que la normativa propia disponga otra cosa. -/
example : alcanzaElTituloI
    { ambito := .otroTributo, laNormaPropiaDisponeOtraCosa := true } = false := by decide

/-- [RRF 26.1] Método de determinación de los rendimientos de actividades económicas en el IRPF. -/
inductive MetodoDeDeterminacion where
  /-- [RRF 26.1] Estimación directa. -/
  | estimacionDirecta
  /-- [RRF 26.1] Estimación objetiva. -/
  | estimacionObjetiva
  deriving Repr, DecidableEq, BEq

/-- [RRF 26] Datos del contribuyente del IRPF con rendimientos de actividades económicas. -/
structure ContribuyenteDelIrpf where
  /-- [RRF 26.1] Método de determinación de los rendimientos. -/
  metodo : MetodoDeDeterminacion := .estimacionDirecta
  /-- [RRF 26.1] En estimación objetiva, el rendimiento neto se determina en función del volumen de
  ingresos. -/
  rendimientoNetoPorVolumenDeIngresos : Bool := false
  /-- [RRF 26.1] El contribuyente está acogido a algún régimen del Impuesto sobre el Valor Añadido. -/
  acogidoAUnRegimenDelImpuesto : Bool := true
  deriving Repr, DecidableEq, BEq

/-- [RRF 26.1] ¿Debe expedir factura el contribuyente del IRPF? En estimación directa, siempre y con
independencia del régimen del Impuesto sobre el Valor Añadido; en estimación objetiva, sólo si el
rendimiento neto se determina por el volumen de ingresos. -/
def debeExpedirFacturaIrpf (c : ContribuyenteDelIrpf) : Bool :=
  match c.metodo with
  | .estimacionDirecta => true
  | .estimacionObjetiva => c.rendimientoNetoPorVolumenDeIngresos

/-- [RRF 26.1] El contribuyente en estimación directa expide factura aunque esté acogido al régimen
especial de la agricultura, ganadería y pesca del Impuesto sobre el Valor Añadido. -/
example : debeExpedirFacturaIrpf
    { metodo := .estimacionDirecta, acogidoAUnRegimenDelImpuesto := true } = true := by decide

/-- [RRF 26.1] En estimación objetiva sin volumen de ingresos, no. -/
example : debeExpedirFacturaIrpf { metodo := .estimacionObjetiva } = false := by decide

/-- [RRF 26.1] En estimación objetiva con volumen de ingresos, sí. -/
example : debeExpedirFacturaIrpf
    { metodo := .estimacionObjetiva, rendimientoNetoPorVolumenDeIngresos := true } = true := by decide

/-- [RRF 26.2] La obligación del contribuyente del IRPF por el régimen de la agricultura, ganadería y
pesca se entiende cumplida con el recibo del art. 16.1 expedido por el destinatario. -/
def laObligacionDelIrpfSeCumpleConElRecibo (actividadEnElRegimenDeAgricultura : Bool) : Bool :=
  actividadEnElRegimenDeAgricultura

/-- [RRF 26.2] El contribuyente acogido a la agricultura cumple con el recibo; el que no lo está, no. -/
example : laObligacionDelIrpfSeCumpleConElRecibo true = true ∧
    laObligacionDelIrpfSeCumpleConElRecibo false = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 26.1] La estimación directa impone la factura con independencia del régimen del Impuesto sobre
el Valor Añadido: el régimen que exime de facturar en el Impuesto no exime en el IRPF. -/
theorem laEstimacionDirectaImponeLaFacturaEnElIrpf (c : ContribuyenteDelIrpf)
    (h : c.metodo = .estimacionDirecta) : debeExpedirFacturaIrpf c = true := by
  simp [debeExpedirFacturaIrpf, h]

/-- [RRF 26.1] El régimen del Impuesto sobre el Valor Añadido al que esté acogido el contribuyente no
altera su obligación de facturar en el IRPF: dos contribuyentes que sólo difieran en ese dato expiden
factura o no en los mismos casos. -/
theorem elRegimenDelImpuestoNoAlteraLaObligacionDelIrpf (c : ContribuyenteDelIrpf) (b : Bool) :
    debeExpedirFacturaIrpf c =
      debeExpedirFacturaIrpf { c with acogidoAUnRegimenDelImpuesto := b } := by
  cases h : c.metodo <;> simp [debeExpedirFacturaIrpf, h]

/-! ## Disposiciones adicionales del reglamento -/

/-- [RRF DA2] Cálculo de las «cuotas de IGIC incluidas en el precio» de las agencias de viajes: el
precio total multiplicado por 2 y dividido por 100. -/
def cuotasDeIgicIncluidasEnElPrecio (precioTotal : Centimos) : Centimos :=
  (precioTotal * 2) / 100

/-- [RRF DA2] Un precio de 1.000 euros lleva 20 euros de cuotas de IGIC incluidas en el precio. -/
example : cuotasDeIgicIncluidasEnElPrecio (euros 1000) = euros 20 := by decide

/-- [RRF DA2] El cálculo es el 2 % del precio total. -/
theorem lasCuotasDeIgicSonElDosPorCiento (precioTotal : Centimos) :
    cuotasDeIgicIncluidasEnElPrecio precioTotal = aplicarPorcentaje precioTotal 2 := by
  simp [cuotasDeIgicIncluidasEnElPrecio, aplicarPorcentaje]

/-- [RRF DA3] Quién expide la factura de las entregas de energía eléctrica y a quién se remite. -/
inductive SujetoDeLaFacturaDeEnergia where
  /-- [RRF DA3] Operador del sistema. -/
  | operadorDelSistema
  /-- [RRF DA3] Entidad suministradora. -/
  | suministrador
  /-- [RRF DA3] Adquirente de la energía. -/
  | adquirente
  deriving Repr, DecidableEq, BEq

/-- [RRF DA3.2] [RRF DA3.3] Sentido de la entrega de energía documentada. -/
inductive SentidoDeLaEntregaDeEnergia where
  /-- [RRF DA3.2] Entrega del suministrador al operador del sistema. -/
  | delSuministradorAlOperador
  /-- [RRF DA3.3] Entrega del operador al adquirente. -/
  | delOperadorAlAdquirente
  deriving Repr, DecidableEq, BEq

/-- [RRF DA3.2] [RRF DA3.3] El operador del sistema expide siempre la factura, en nombre y por cuenta de
las entidades suministradoras. -/
def expedidorDeLaFacturaDeEnergia : SujetoDeLaFacturaDeEnergia := .operadorDelSistema

/-- [RRF DA3.2] [RRF DA3.3] ¿A quién se remite la factura de energía? Al suministrador cuando la entrega
va al operador y al adquirente cuando la entrega va del operador. -/
def destinatarioDeLaFacturaDeEnergia : SentidoDeLaEntregaDeEnergia → SujetoDeLaFacturaDeEnergia
  | .delSuministradorAlOperador => .suministrador
  | .delOperadorAlAdquirente => .adquirente

/-- [RRF DA3] El operador del sistema es quien expide las facturas de energía, en los dos sentidos. -/
example : expedidorDeLaFacturaDeEnergia = .operadorDelSistema := by decide

/-- [RRF DA3.2] En la entrega al operador, la factura se remite al suministrador. -/
example : destinatarioDeLaFacturaDeEnergia .delSuministradorAlOperador = .suministrador := by decide

/-- [RRF DA3.3] En la entrega del operador, al adquirente. -/
example : destinatarioDeLaFacturaDeEnergia .delOperadorAlAdquirente = .adquirente := by decide

/-- [RRF DA3] El operador del sistema expide siempre y nunca es el destinatario de la factura de
energía: cambia a quién se remite, no quién expide. -/
theorem elOperadorDelSistemaSiempreExpide : expedidorDeLaFacturaDeEnergia = .operadorDelSistema ∧
    destinatarioDeLaFacturaDeEnergia .delSuministradorAlOperador ≠ .operadorDelSistema ∧
    destinatarioDeLaFacturaDeEnergia .delOperadorAlAdquirente ≠ .operadorDelSistema := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RRF DA4] Datos de la factura que expide la agencia de viajes como mediadora en nombre y por cuenta
ajena. -/
structure FacturaDeAgenciaMediadora where
  /-- [RRF DA4.1.a] La agencia interviene como mediadora en nombre y por cuenta ajena. -/
  intervieneComoMediadoraEnNombreYPorCuentaAjena : Bool := false
  /-- [RRF DA4.1.b] El destinatario solicita la factura correspondiente a los servicios. -/
  elDestinatarioSolicitaLaFactura : Bool := false
  /-- [RRF DA4.1.c] El servicio es de los del apartado 1.c). -/
  servicioDeLosDelApartadoUnoC : Bool := false
  /-- [RRF DA4.2.a] Se indica expresamente que la factura se expide al amparo de la disposición
  adicional. -/
  indicacionDeLaDisposicionAdicional : Bool := true
  /-- [RRF DA4.2.b] Constan los datos de la agencia y no los del prestador del servicio. -/
  datosDeLaAgenciaEnLugarDeLosDelPrestador : Bool := false
  /-- [RRF DA4.2.c] Referencia inequívoca a todos y cada uno de los servicios documentados. -/
  referenciaInequivocaATodosLosServicios : Bool := false
  /-- [RRF DA4.2.c] La factura se expide en serie separada del resto. -/
  serieSeparada : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [RRF DA4.1] ¿Se aplica la disposición adicional cuarta? Sólo si la agencia media en nombre y por
cuenta ajena, el destinatario pide la factura y el servicio es de los del apartado 1.c). -/
def seAplicaLaFacturaDeAgenciaMediadora (f : FacturaDeAgenciaMediadora) : Bool :=
  f.intervieneComoMediadoraEnNombreYPorCuentaAjena && f.elDestinatarioSolicitaLaFactura &&
    f.servicioDeLosDelApartadoUnoC

/-- [RRF DA4.2] ¿Cumple los requisitos de la factura de la agencia mediadora? -/
def cumpleLaFacturaDeAgenciaMediadora (f : FacturaDeAgenciaMediadora) : Bool :=
  seAplicaLaFacturaDeAgenciaMediadora f = false ||
    (f.datosDeLaAgenciaEnLugarDeLosDelPrestador && f.referenciaInequivocaATodosLosServicios &&
      f.serieSeparada)

/-- [RRF DA4.2.c] La factura de la agencia sin serie separada no cumple. -/
example : cumpleLaFacturaDeAgenciaMediadora
    { intervieneComoMediadoraEnNombreYPorCuentaAjena := true, elDestinatarioSolicitaLaFactura := true,
      servicioDeLosDelApartadoUnoC := true, datosDeLaAgenciaEnLugarDeLosDelPrestador := true,
      referenciaInequivocaATodosLosServicios := true } = false := by decide

/-- [RRF DA4.2] Con serie separada, los datos de la agencia y la referencia a los servicios, cumple. -/
example : cumpleLaFacturaDeAgenciaMediadora
    { intervieneComoMediadoraEnNombreYPorCuentaAjena := true, elDestinatarioSolicitaLaFactura := true,
      servicioDeLosDelApartadoUnoC := true, datosDeLaAgenciaEnLugarDeLosDelPrestador := true,
      referenciaInequivocaATodosLosServicios := true, serieSeparada := true } = true := by decide

/-- [RRF DA4.2.b] Cuando no concurren los requisitos del apartado 1, la disposición adicional no se
aplica y la factura se rige por el régimen general. -/
example : cumpleLaFacturaDeAgenciaMediadora {} = true := by decide

/-- [RRF DA4.2.c] La factura de la agencia mediadora exige serie separada: es una serie específica
obligatoria más de las del art. 6.1.a). -/
theorem laFacturaDeLaAgenciaExigeSerieSeparada (f : FacturaDeAgenciaMediadora)
    (h : seAplicaLaFacturaDeAgenciaMediadora f = true)
    (h2 : f.datosDeLaAgenciaEnLugarDeLosDelPrestador = true)
    (h3 : f.referenciaInequivocaATodosLosServicios = true)
    (h4 : cumpleLaFacturaDeAgenciaMediadora f = false) : f.serieSeparada = false := by
  have hc : cumpleLaFacturaDeAgenciaMediadora f = f.serieSeparada := by
    simp [cumpleLaFacturaDeAgenciaMediadora, h, h2, h3]
  rw [hc] at h4
  exact h4

/-! ## Disposiciones del real decreto -/

/-- [RRF RD 2] Operaciones financieras con un medio de justificación propio. -/
inductive OperacionFinanciera where
  /-- [RRF RD 2.1] Adquisición de valores mobiliarios. -/
  | adquisicionDeValoresMobiliarios
  /-- [RRF RD 2.2] Gastos y deducciones por operaciones de entidades de crédito. -/
  | gastoDeEntidadDeCredito
  deriving Repr, DecidableEq, BEq

/-- [RRF RD 2] Documentos que pueden justificar las operaciones financieras. -/
inductive DocumentoJustificativo where
  /-- [RRF RD 2] Factura. -/
  | factura
  /-- [RRF RD 2.1] Documento público extendido por el fedatario interviniente. -/
  | documentoPublicoDelFedatario
  /-- [RRF RD 2.1] Documento de la entidad financiera o de la empresa de servicios de inversión,
  comprensivo de todos los datos de la operación. -/
  | documentoDeLaEntidadFinanciera
  /-- [RRF RD 2.2] Extracto o nota de cargo de la entidad con los datos propios de una factura salvo su
  número y serie. -/
  | extractoConLosDatosDeUnaFacturaSalvoNumeroYSerie
  /-- [RRF RD 2.2] Extracto o nota de cargo sin los datos propios de una factura. -/
  | extractoSinLosDatosDeUnaFactura
  deriving Repr, DecidableEq, BEq

/-- [RRF RD 2.1] [RRF RD 2.2] ¿Justifica el documento la operación financiera? -/
def justificaLaOperacionFinanciera : OperacionFinanciera → DocumentoJustificativo → Bool
  | _, .factura => true
  | .adquisicionDeValoresMobiliarios, .documentoPublicoDelFedatario => true
  | .adquisicionDeValoresMobiliarios, .documentoDeLaEntidadFinanciera => true
  | .gastoDeEntidadDeCredito, .extractoConLosDatosDeUnaFacturaSalvoNumeroYSerie => true
  | _, _ => false

/-- [RRF RD 2.1] El documento público del fedatario justifica la adquisición de valores mobiliarios. -/
example : justificaLaOperacionFinanciera .adquisicionDeValoresMobiliarios
    .documentoPublicoDelFedatario = true := by decide

/-- [RRF RD 2.2] El extracto de la entidad con los datos de una factura justifica el gasto de la entidad
de crédito. -/
example : justificaLaOperacionFinanciera .gastoDeEntidadDeCredito
    .extractoConLosDatosDeUnaFacturaSalvoNumeroYSerie = true := by decide

/-- [RRF RD 2.2] El extracto sin esos datos no lo justifica. -/
example : justificaLaOperacionFinanciera .gastoDeEntidadDeCredito
    .extractoSinLosDatosDeUnaFactura = false := by decide

/-- [RRF RD 2] El extracto de la entidad no justifica la adquisición de valores mobiliarios: la
disposición atribuye cada medio a su operación. -/
theorem elExtractoNoJustificaLaAdquisicionDeValores :
    justificaLaOperacionFinanciera .adquisicionDeValoresMobiliarios
      .extractoConLosDatosDeUnaFacturaSalvoNumeroYSerie = false := by decide

/-- [RRF RD 3] [RRF 3.1.d] [RRF 4.3] [RRF 7.4] [RRF 15.4] Órgano competente en las habilitaciones del
reglamento. -/
inductive OrganoCompetente where
  /-- [RRF RD 3] El Ministro de Hacienda y Administraciones Públicas. -/
  | ministroDeHacienda
  /-- [RRF 3.1.d] [RRF 4.3] [RRF 7.4] [RRF 15.4] El Departamento de Gestión Tributaria de la Agencia
  Estatal de Administración Tributaria. -/
  | departamentoDeGestionTributaria
  deriving Repr, DecidableEq, BEq

/-- [RRF RD 3] Las condiciones de la operativa de las entidades colaboradoras en la devolución del
Impuesto en régimen de viajeros las determina el Ministro. -/
def organoQueDeterminaLasCondicionesDeLasEntidadesColaboradoras : OrganoCompetente :=
  .ministroDeHacienda

/-- [RRF 3.1.d] [RRF 4.3] [RRF 7.4] [RRF 15.4] Las autorizaciones sobre expedición, contenido y
rectificación de facturas las concede el Departamento de Gestión Tributaria. -/
def organoQueAutorizaLasExcepcionesDeFacturacion : OrganoCompetente :=
  .departamentoDeGestionTributaria

/-- [RRF RD 3] La devolución en régimen de viajeros se desarrolla por el Ministro. -/
example : organoQueDeterminaLasCondicionesDeLasEntidadesColaboradoras = .ministroDeHacienda := by
  decide

/-- [RRF 4.3] La autorización para expedir facturas simplificadas fuera de los supuestos del art. 4 la
da el Departamento de Gestión Tributaria. -/
example : organoQueAutorizaLasExcepcionesDeFacturacion = .departamentoDeGestionTributaria := by decide

/-- [RRF RD 3] [RRF 3.1.d] Las dos habilitaciones del reglamento no las ejerce el mismo órgano: el
Ministro fija las condiciones de la operativa de las entidades colaboradoras y el Departamento de
Gestión Tributaria autoriza las excepciones de facturación. -/
theorem lasDosHabilitacionesTienenOrganosDistintos :
    organoQueDeterminaLasCondicionesDeLasEntidadesColaboradoras ≠
      organoQueAutorizaLasExcepcionesDeFacturacion := by
  decide

/-- [RRF RD DT1] Autorización concedida al amparo del Real Decreto 2402/1985 o del reglamento de 2003. -/
inductive AutorizacionAnterior where
  /-- [RRF RD DT1.a] Autorización para no expedir facturas. -/
  | paraNoExpedirFacturas
  /-- [RRF RD DT1.b] Autorización para no especificar las facturas rectificadas. -/
  | paraNoEspecificarLasRectificadas
  /-- [RRF RD DT1.c] Autorización de los elementos de las facturas. -/
  | deLosElementosDeLasFacturas
  deriving Repr, DecidableEq, BEq

/-- [RRF RD DT1] ¿Sigue vigente la autorización anterior? Se mantiene mientras no se revoque
expresamente. -/
def sigueVigenteLaAutorizacionAnterior (_ : AutorizacionAnterior) (revocadaExpresamente : Bool) : Bool :=
  !revocadaExpresamente

/-- [RRF RD DT1] La autorización anterior no revocada sigue vigente. -/
example : sigueVigenteLaAutorizacionAnterior .paraNoExpedirFacturas false = true := by decide

/-- [RRF RD DT1] Revocada expresamente, deja de estarlo. -/
example : sigueVigenteLaAutorizacionAnterior .paraNoExpedirFacturas true = false := by decide

/-- [RRF RD DT1] La vigencia de las tres autorizaciones anteriores depende sólo de la revocación
expresa, no de su contenido. -/
theorem lasAutorizacionesAnterioresSiguenHastaLaRevocacion (a : AutorizacionAnterior) :
    sigueVigenteLaAutorizacionAnterior a false = true ∧
      sigueVigenteLaAutorizacionAnterior a true = false := by
  constructor <;> cases a <;> rfl

/-- [RRF RD DF4] Entrada en vigor del real decreto: 1 de enero de 2013. -/
def entradaEnVigorDelReglamento : Fecha := ⟨2013, 1, 1⟩

/-- [RRF RD DF4] El reglamento entra en vigor el 1 de enero de 2013. -/
example : entradaEnVigorDelReglamento = ⟨2013, 1, 1⟩ := by decide

/-- [RRF RD DF4] La entrada en vigor es anterior a cualquier devengo de 2013 y posterior al último día
de 2012. -/
theorem laEntradaEnVigorEsElPrimerDiaDe2013 :
    Fecha.lt ⟨2012, 12, 31⟩ entradaEnVigorDelReglamento = true ∧
      Fecha.le entradaEnVigorDelReglamento ⟨2013, 1, 1⟩ = true := by
  refine ⟨by decide, by decide⟩

/-! ## Propuestas para el núcleo

Las utilidades de fecha de este módulo —`esBisiesto`, `diasDelMes`, `ultimoDiaDelMes`,
`mesSiguiente`, `dieciseisDelMesSiguiente`, `aniosDespues` y `DentroDeAnios`— sirven igual a los
plazos de expedición, remisión, rectificación y conservación de cualquier norma tributaria, y ya
existen versiones parciales en `LeyEspanola.LGT.RevisionYReposicion` (`avanzarMeses`, `DentroDeMeses`)
y en `LeyEspanola.LGT.SancionesPrincipiosYCuantificacion` (`Fecha.masAnios`, `DentroDeAnios`).
Deberían vivir en `LeyEspanola/Nucleo/Calendario.lean`, junto al cómputo de meses de fecha a fecha del
Reglamento del Congreso, y no duplicarse módulo a módulo; aquí se definen porque este módulo solo
puede importar `LeyEspanola.LGT.Tipos` sin arrastrar módulos de instrucción ajenos a la facturación.
-/

end LeyEspanola.LGT.ReglamentoFacturacion
