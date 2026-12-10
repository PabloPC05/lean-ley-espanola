import LeyEspanola.IRNR.Tipos

/-!
# Texto Refundido de la Ley del Impuesto sobre la Renta de no Residentes (arts. 1 a 53)

Formalización del **Real Decreto Legislativo 5/2004, de 5 de marzo, por el que se aprueba el texto refundido de
la Ley del Impuesto sobre la Renta de no Residentes** (TRLIRNR), sobre el texto consolidado del BOE a 25/05/2023
(`fuentes/es/BOE-A-2004-4527.md`).

Se formaliza:

* **Capítulo preliminar** (arts. 1 a 4): la naturaleza directa del tributo y la materia gravada ([TRLIRNR 1]);
  las partes del territorio español y la prevalencia de los regímenes forales, con las especialidades de
  Canarias, Ceuta y Melilla ([TRLIRNR 2.1], [TRLIRNR 2.2], [TRLIRNR 2.3], [TRLIRNR 2.4]); la norma de
  concordancia —LIRPF para las personas físicas, LIS para las entidades— ([TRLIRNR 3]); y la prevalencia del
  tratado internacional que forma parte del ordenamiento interno ([TRLIRNR 4]).

* **Capítulo I** (arts. 5 a 11): los contribuyentes de las tres letras del art. 5 ([TRLIRNR 5.a], [TRLIRNR 5.b],
  [TRLIRNR 5.c]); la remisión en materia de residencia ([TRLIRNR 6]); la atribución de rentas y retenciones a los
  miembros ([TRLIRNR 7]); la individualización de rentas, sólo para personas físicas ([TRLIRNR 8]); la
  responsabilidad solidaria del pagador y del depositario, con la exclusión de la simple mediación de pago y de
  los supuestos del art. 31 y la exigencia sin acto de derivación en paraísos fiscales ([TRLIRNR 9.1],
  [TRLIRNR 9.2], [TRLIRNR 9.3], [TRLIRNR 9.4]); la obligación de nombrar representante, sus exclusiones, el
  representante presunto y la multa de 2.000 o 6.000 euros ([TRLIRNR 10.1], [TRLIRNR 10.3], [TRLIRNR 10.4]); el
  domicilio fiscal y las notificaciones sustitutorias ([TRLIRNR 11.1], [TRLIRNR 11.2]).

* **Capítulo II** (arts. 12 a 14): el hecho imponible, la presunción de retribución y la no sujeción de las
  rentas del Impuesto sobre Sucesiones y Donaciones ([TRLIRNR 12.1], [TRLIRNR 12.2], [TRLIRNR 12.3]); las rentas
  obtenidas en territorio español con la definición de establecimiento permanente —incluidas las obras de
  construcción, instalación o montaje de más de seis meses y el agente dependiente— ([TRLIRNR 13.1.a]), las
  actividades sin establecimiento permanente con el umbral del 20 por ciento de la instalación de maquinaria y la
  parte de la prestación que sirve en España ([TRLIRNR 13.1.b).1.º], [TRLIRNR 13.1.b).2.º], [TRLIRNR
  13.1.b).3.º]), los rendimientos del trabajo con su excepción ([TRLIRNR 13.1.c]), las pensiones ([TRLIRNR
  13.1.d]), los administradores ([TRLIRNR 13.1.e]), el capital mobiliario y la lista de cánones ([TRLIRNR
  13.1.f).1.º] a [TRLIRNR 13.1.f).4.º]), los inmuebles y su imputación ([TRLIRNR 13.1.g], [TRLIRNR 13.1.h]), las
  ganancias patrimoniales ([TRLIRNR 13.1.i).1.º] a [TRLIRNR 13.1.i).4.º]), las exclusiones del apartado 2
  ([TRLIRNR 13.2]) y el criterio supletorio de calificación ([TRLIRNR 13.3]); y las rentas exentas: intereses y
  ganancias de bienes muebles de residentes en la Unión Europea o en el Espacio Económico Europeo con
  intercambio ([TRLIRNR 14.1.c]), Deuda Pública ([TRLIRNR 14.1.d]), valores emitidos en España por no
  residentes ([TRLIRNR 14.1.e]), cuentas de no residentes ([TRLIRNR 14.1.f]), contenedores, buques y aeronaves a
  casco desnudo con el umbral del 50 por ciento ([TRLIRNR 14.1.g]), **dividendos matriz-filial** con la
  participación del 5 por ciento, el mantenimiento de un año y la cláusula antiabuso ([TRLIRNR 14.1.h]),
  transmisiones en mercados secundarios oficiales con convenio y cláusula de intercambio ([TRLIRNR 14.1.i]),
  fondos de pensiones equivalentes ([TRLIRNR 14.1.k]), instituciones de inversión colectiva con su suelo de
  tributación ([TRLIRNR 14.1.l]) y **cánones entre sociedades asociadas** con el 25 por ciento ([TRLIRNR
  14.1.m]); más las exclusiones por paraíso fiscal ([TRLIRNR 14.2]) y la exención recíproca de navegación
  ([TRLIRNR 14.3]).

* **Capítulo III** (arts. 15 a 23): las formas de sujeción y la prohibición de compensación entre rentas sin
  establecimiento permanente ([TRLIRNR 15.1]); la vinculación con la casa central ([TRLIRNR 15.2]); los conceptos
  imputables, los elementos afectos, la desafectación a tres períodos y la reexportación ([TRLIRNR 16.1],
  [TRLIRNR 16.2]); los establecimientos permanentes distintos sin compensación entre ellos ([TRLIRNR 17.1],
  [TRLIRNR 17.2]); la base imponible conforme a la LIS, con la no deducibilidad de cánones, intereses, comisiones
  y asistencia técnica a la casa central —salvo los intereses de los establecimientos de bancos extranjeros—, los
  gastos de dirección con sus tres requisitos y sus criterios de reparto, la no imputación del coste de capitales
  propios, la compensación de bases negativas, el régimen del ciclo mercantil incompleto, el régimen de las obras
  de más de seis meses con opción por el régimen general, la integración de la diferencia de valor, las
  asimetrías híbridas, el fraccionamiento en quintas partes y la exclusión de los activos de financiación
  ([TRLIRNR 18.1.a], [TRLIRNR 18.1.b], [TRLIRNR 18.1.c], [TRLIRNR 18.2], [TRLIRNR 18.3], [TRLIRNR 18.4],
  [TRLIRNR 18.5], [TRLIRNR 18.6], [TRLIRNR 18.7], [TRLIRNR 18.8], [TRLIRNR 18.9], [TRLIRNR 18.10]); **el tipo de
  gravamen del establecimiento permanente igual al del Impuesto sobre Sociedades** ([TRLIRNR 19.1]) y **la
  imposición complementaria del 19 por ciento** sobre las rentas transferidas al extranjero, con las exenciones
  de residentes en la Unión Europea y de los convenios con reciprocidad ([TRLIRNR 19.2], [TRLIRNR 19.3]),
  la cuota líquida no trasladable entre establecimientos ([TRLIRNR 19.4]), la deducción de pagos a cuenta
  ([TRLIRNR 19.5]) y la devolución de oficio ([TRLIRNR 19.6]); el período impositivo de doce meses como máximo y
  sus causas de conclusión ([TRLIRNR 20.1], [TRLIRNR 20.2]) con el devengo el último día ([TRLIRNR 20.3]); el
  plazo de declaración de seis meses y veinticinco días naturales ([TRLIRNR 21.1], [TRLIRNR 21.2]); la
  contabilidad separada ([TRLIRNR 22.1], [TRLIRNR 22.2]); y los pagos a cuenta ([TRLIRNR 23.1], [TRLIRNR 23.2]).

* **Capítulo IV** (arts. 24 a 33): la base imponible del importe íntegro sin gastos ([TRLIRNR 24.1]), la de
  servicios y obras con sólo tres clases de gasto ([TRLIRNR 24.2]), la del reaseguro ([TRLIRNR 24.3]), la de las
  ganancias patrimoniales con las adquisiciones lucrativas, la proporcionalidad inmobiliaria y el cambio de
  residencia ([TRLIRNR 24.4]), la renta imputada ([TRLIRNR 24.5]) y **la deducción de gastos de los residentes en
  la Unión Europea o en el Espacio Económico Europeo con intercambio** ([TRLIRNR 24.6]); **los tipos de gravamen
  del 24 por ciento general, 19 por ciento para esos residentes, la escala de pensiones del 8, 30 y 40 por ciento,
  el 8 por ciento de las misiones diplomáticas, el 1,5 por ciento del reaseguro, el 4 por ciento de la navegación,
  el 19 por ciento de dividendos, intereses y ganancias y el 2 por ciento del trabajo de temporada** ([TRLIRNR
  25.1.a] a [TRLIRNR 25.1.g]); **la retención del 3 por ciento del adquirente en la transmisión de inmuebles, con
  la afección del bien por el importe menor entre la retención y el impuesto** ([TRLIRNR 25.2]) y la afección de
  las ganancias del art. 13.1.i).3.º ([TRLIRNR 25.3]); las dos únicas deducciones de la cuota ([TRLIRNR 26]); el
  devengo de cada clase de renta ([TRLIRNR 27.1.a], [TRLIRNR 27.1.b], [TRLIRNR 27.1.c], [TRLIRNR 27.1.d],
  [TRLIRNR 27.2], [TRLIRNR 27.3]); la obligación de declarar y su excepción con retención ([TRLIRNR 28.1],
  [TRLIRNR 28.2], [TRLIRNR 28.3]); el borrador de declaración inmobiliaria ([TRLIRNR 28 bis.1], [TRLIRNR 28 bis.2],
  [TRLIRNR 28 bis.3], [TRLIRNR 28 bis.4]); las obligaciones formales ([TRLIRNR 29.1], [TRLIRNR 29.2]); las
  retenciones que practica el contribuyente sin establecimiento permanente ([TRLIRNR 30]); los sujetos obligados a
  retener y la exclusión de las misiones diplomáticas ([TRLIRNR 31.1]), la base de la retención sin los arts.
  24.2, 24.6, 26 y 44 ([TRLIRNR 31.2]), la asunción del ingreso ([TRLIRNR 31.3]), los supuestos en que no procede
  retención con la excepción de las letras k) y l) ([TRLIRNR 31.4]), las obligaciones del retenedor ([TRLIRNR
  31.5]) y la independencia de la retención del art. 25.2 ([TRLIRNR 31.6]); la retención por cambio de residencia
  ([TRLIRNR 32]).

* **Capítulo V** (arts. 34 a 39): la aplicación de la sección 2.ª del título VII de la LIRPF ([TRLIRNR 34.1],
  [TRLIRNR 34.2]); los miembros con establecimiento permanente si la entidad española tiene actividad económica
  ([TRLIRNR 35]) y sin él si no la tiene ([TRLIRNR 36.1]), con el ingreso a cuenta de la diferencia de retención
  ([TRLIRNR 36.2]), la retención del 3 por ciento sobre la parte de los no residentes ([TRLIRNR 36.3]) y la
  determinación ministerial de la forma, lugar y plazos de ese ingreso a cuenta ([TRLIRNR 36.4]); la entidad
  extranjera análoga ([TRLIRNR 37]); la entidad con presencia en España como contribuyente, con su base, cuota,
  declaración informativa, pagos fraccionados y convenio ([TRLIRNR 38.1], [TRLIRNR 38.2], [TRLIRNR 38.3],
  [TRLIRNR 38.4]); y las entidades sin presencia, con las dos reglas de retención y la regla forzosa para los
  paraísos fiscales ([TRLIRNR 39.1], [TRLIRNR 39.2], [TRLIRNR 39.3], [TRLIRNR 39.4]).

* **Capítulo VI** (arts. 40 a 45): **el gravamen especial del 3 por ciento sobre el valor catastral de los
  inmuebles de entidades residentes en paraísos fiscales**, con sus tres exenciones, la proporción en la
  titularidad, la deducibilidad como gasto y el devengo a 31 de diciembre con declaración en enero ([TRLIRNR 40],
  [TRLIRNR 41.1], [TRLIRNR 41.2], [TRLIRNR 42], [TRLIRNR 43], [TRLIRNR 44], [TRLIRNR 45.1], [TRLIRNR 45.2],
  [TRLIRNR 45.3]).

* **Capítulo VII** (art. 46): la **opción por tributar como contribuyente del IRPF** de los residentes en otro
  Estado miembro de la Unión Europea, con el umbral del **75 por ciento** de rentas del trabajo y de actividades
  económicas y la alternativa del **90 por ciento del mínimo personal y familiar** ([TRLIRNR 46.1.a], [TRLIRNR
  46.1.b]), la renta gravable ([TRLIRNR 46.2]), el tipo medio con dos decimales ([TRLIRNR 46.3]), la cuota
  ([TRLIRNR 46.4]), el período y devengo ([TRLIRNR 46.5]), la conservación de la condición de contribuyente
  ([TRLIRNR 46.6]), la exclusión de los paraísos fiscales ([TRLIRNR 46.7]), la tributación conjunta ([TRLIRNR
  46.8]), la extensión al Espacio Económico Europeo ([TRLIRNR 46.9]) y el desarrollo reglamentario ([TRLIRNR
  46.10]).

* **Capítulo VIII** (arts. 47 a 53): la sucesión sin sanciones ([TRLIRNR 47]), la responsabilidad de los bienes
  gananciales ([TRLIRNR 48]), la norma sancionadora ([TRLIRNR 49]), el orden jurisdiccional ([TRLIRNR 50]), la
  liquidación provisional ([TRLIRNR 51.1], [TRLIRNR 51.2]), los pagos a cuenta del IRPF como retenciones de este
  impuesto ([TRLIRNR 52]) y las obligaciones sobre activos financieros, con el límite del 20 por ciento, el
  retenedor de los rendimientos implícitos, el depósito a disposición judicial y las obligaciones de información
  ([TRLIRNR 53.1], [TRLIRNR 53.2], [TRLIRNR 53.3], [TRLIRNR 53.4], [TRLIRNR 53.5], [TRLIRNR 53.6]).

* Las **disposiciones** que modulan esos artículos: las garantías admisibles en los procedimientos amistosos
  ([TRLIRNR DA1.5], [TRLIRNR DA1.6.2.º], [TRLIRNR DA1.6.3.º]); la elevación de tipos de 2012 a 2014 ([TRLIRNR
  DA3]); la exención parcial del 50 por ciento de 2012 ([TRLIRNR DA4]); el gravamen especial sobre los premios,
  su retención del 20 por ciento y la devolución del exceso sobre lo que resulte del convenio ([TRLIRNR DA5.1],
  [TRLIRNR DA5.2], [TRLIRNR DA5.3], [TRLIRNR DA5.4], [TRLIRNR DA5.5]); los gastos estimados de las operaciones
  internas del establecimiento permanente ([TRLIRNR DA6.1.º] a [TRLIRNR DA6.4.º]); la exención por reinversión en
  vivienda habitual, con la retención del art. 25.2, la declaración del art. 28.1 y el cómputo de la reinversión
  anterior a la declaración ([TRLIRNR DA7.1], [TRLIRNR DA7.3], [TRLIRNR DA7.4]); la equivalencia de las
  referencias al Espacio Económico Europeo ([TRLIRNR DA8]); los tipos de 2015 ([TRLIRNR DA9]); la tributación
  mínima ([TRLIRNR DA10]); las disposiciones transitorias del IRPF ([TRLIRNR DT1.1]), el régimen transitorio de
  la exención matriz-filial ([TRLIRNR DT2]) y el de los procedimientos amistosos ([TRLIRNR DT3.1]); y las
  habilitaciones ([TRLIRNR DF1], [TRLIRNR DF2.2]).

Todo predicado de este módulo se decide: las funciones devuelven `Bool` sobre datos finitos y las calificaciones
que se enuncian como proposición (`EsContribuyente`, `Sujeta`, `TieneEstablecimientoPermanente`,
`ObtenidaEnTerritorioEspanol`, `Exenta`, `PuedeOptar`) llevan su instancia `Decidable`, de modo que los casos se
comprueban con `by decide`.

Simplificaciones:

* Los importes van en céntimos de euro y los porcentajes en puntos básicos (`100 % = 10000`), con división entera
  truncada (`LeyEspanola.IRNR.Tipos`). Los umbrales que el texto enuncia con una fracción se comparan con
  productos cruzados para que el truncamiento no altere el resultado.
  Caso: la instalación de maquinaria del art. 13.1.b).1.º se decide con `importe * 100 ≤ precio * 20`, de modo que
  un importe de 20.000 euros sobre una maquinaria de 100.000 (exactamente el 20 por ciento) no se considera
  obtenido en España, y uno de 20.001 sí.
  Fuente: TRLIRNR art. 13.1.b).1.º (BOE-A-2004-4527): «su importe no exceda del 20 por ciento del precio de
  adquisición».
* La residencia del art. 6, el mínimo personal y familiar del art. 46.1.b), la renta imputada del art. 24.5, los
  gastos deducibles de los arts. 24.6 y 26.a), el tipo del Impuesto sobre Sociedades del art. 19.1 y la cuota del
  IRPF del art. 46.3 entran como datos ya determinados por la LIRPF, la LIS o el reglamento: este módulo no
  reformaliza esos textos.
  Caso: la base del establecimiento permanente se calcula con `tipoDeGravamenDelEP tipoLIS`, donde `tipoLIS` es
  un parámetro; el módulo no afirma que el tipo general del Impuesto sobre Sociedades sea el 25 por ciento.
  Fuente: TRLIRNR arts. 6, 19.1, 24.5, 24.6, 26.a) y 46.3 (BOE-A-2004-4527), que remiten a la LIRPF y a la LIS.
* «Paraíso fiscal» y «efectivo intercambio de información tributaria» son datos del `Estado` de residencia y no
  listas de países: la ley no las contiene y las fija el desarrollo reglamentario (disposición adicional primera
  de la Ley 36/2006, de 29 de noviembre).
  Caso: un residente en el Espacio Económico Europeo con `intercambioEfectivo := false` no accede a la exención
  de intereses del art. 14.1.c) ni al tipo del 19 por ciento del art. 25.1.a).
  Fuente: TRLIRNR arts. 14.1.c) párrafo segundo, 14.2 y 19.3.a) y disposición adicional octava (BOE-A-2004-4527).
* Las fechas son ternas de año, mes y día sin calendario real: la ley sólo ordena devengos (anterior o posterior)
  y no cuenta días hábiles en este texto.
  Caso: el devengo del art. 27.1.a) se resuelve con `cobro.le exigible`, que compara años, meses y días en ese
  orden; no hace falta saber si el mes tiene 28, 30 o 31 días.
  Fuente: TRLIRNR arts. 20.3, 27.1 y 45.1 (BOE-A-2004-4527).
* Las remisiones se citan tal como las hace el texto. Varias apuntan al texto refundido del IRPF de 2004, cuyos
  artículos han sido renumerados por la Ley 35/2006: el art. 87 de 2004 (renta imputada de inmuebles) es hoy el
  art. 85 y el art. 91 de 2004 (información de las entidades en atribución de rentas) es hoy el art. 90.
  Caso: el art. 24.5 del TRLIRNR remite al «artículo 87 del texto refundido de la Ley del Impuesto sobre la Renta
  de las Personas Físicas, aprobado por el Real Decreto Legislativo 3/2004»; en la Ley 35/2006 esa regla está en
  el art. 85 («Imputación de rentas inmobiliarias»).
  Fuente: LIRPF (BOE-A-2006-20764) arts. 85 y 90, y el texto del TRLIRNR art. 24.5 (BOE-A-2004-4527).
* El porcentaje del art. 18.3.b).1.ª lo señala el Ministro de Economía y Hacienda: es un parámetro
  (`porcentajeDelMinistro`), no una constante inventada.
  Caso: con un porcentaje del 10 por ciento y 100.000 euros de gastos, un establecimiento permanente que no cierra
  ciclo mercantil tiene una base de 10.000 euros; si el porcentaje fuera otro, la base cambia con él.
  Fuente: TRLIRNR art. 18.3.b).1.ª (BOE-A-2004-4527): «el porcentaje que a estos efectos señale el Ministro».
* El art. 5.b) remite al art. 9.4 del texto refundido del IRPF de 2004, que no existe en la Ley 35/2006: se modela
  como el dato «residente por presunción legal», explicado en el campo correspondiente de `Sujeto`.
  Caso: un nacional que reside en el extranjero con su cónyuge e hijos y mantiene vivienda en España discute si
  es contribuyente del IRPF o de este impuesto; el módulo recibe esa calificación como dato.
  Fuente: LIRPF (BOE-A-2006-20764) art. 9, con dos apartados, y el segundo párrafo de su letra b).

Interpretaciones (las dos bifurcaciones están en `Criterios`):

* Art. 19.2: la imposición complementaria se calcula sobre todas las cuantías transferidas o sólo sobre los pagos
  del art. 18.1.a) no deducibles. Se adopta la lectura literal (`soloPagosNoDeducibles := false`).
  Caso: 400.000 euros transferidos y 100.000 de cánones no deducibles dan una base de 500.000 euros (cuota 95.000)
  con la lectura literal y de 100.000 euros (cuota 19.000) con la restrictiva.
  Fuente: TRLIRNR art. 19.2 (BOE-A-2004-4527): «sobre las cuantías transferidas con cargo a las rentas del
  establecimiento permanente, incluidos los pagos a que hace referencia el artículo 18.1.a), que no hayan sido
  gastos deducibles».
* Art. 25.1: el tipo del 19 por ciento de los residentes en la Unión Europea desplaza o no la escala de pensiones
  de la letra b). Se adopta la prevalencia de la escala especial (`tipoReducidoUEEnPensiones := false`).
  Caso: un pensionista residente en Francia con 20.000 euros de pensión tributa 3.490 euros con la escala y 3.800
  con el 19 por ciento.
  Fuente: TRLIRNR art. 25.1.a) y b) (BOE-A-2004-4527).

No formalizado:

- [TRLIRNR 33] no formalizado: el artículo está derogado por el art. 2.2 de la Ley 4/2008, de 23 de diciembre, y
  no queda regla que formalizar; se registra con `articulo33Derogado`.
- [TRLIRNR 14.1.j] no formalizado: la letra está suprimida por el art. 2.2 de la Ley 26/2014, de 27 de noviembre;
  el art. 14.2 la sigue mencionando y así se documenta en `ClaseExenta`.
- [TRLIRNR DA2] no formalizado: la disposición adicional segunda está suprimida por el art. 2.11 de la Ley 26/2014;
  se registra con `disposicionAdicionalSegundaSuprimida`.
- [TRLIRNR 10.1] no formalizado: los párrafos cuarto y quinto (comunicación del nombramiento a la Delegación de la
  Agencia Estatal de Administración Tributaria con la aceptación expresa del representante) son un trámite de
  comunicación sin consecuencia cuantificable propia; el plazo de dos meses del párrafo cuarto sí se formaliza.
- [TRLIRNR 14.1.k] no formalizado: los tres requisitos de equivalencia de los fondos de pensiones remiten a la Ley
  de Planes y Fondos de Pensiones y a su art. 8.6, que este módulo no reformaliza; se modelan como el dato
  `fondoDePensionesEquivalente`.
- [TRLIRNR 14.1.h] no formalizado: las formas societarias del anexo de la Directiva 2011/96/UE y los tributos del
  art. 2.c) de esa Directiva se modelan como datos (`formaDelAnexo`, `sujetasYNoExentas`), porque son listas de
  Derecho de la Unión y no reglas de este texto.
- [TRLIRNR 16.1] no formalizado: los «requisitos establecidos reglamentariamente» para considerar afectos los
  activos representativos de fondos propios de una sucursal registrada se modelan como un dato
  (`requisitosReglamentarios`), porque el texto no los enuncia.
- [TRLIRNR 18.3.a)] no formalizado: se limita a remitir la valoración de los ingresos y gastos del establecimiento
  permanente a las normas del art. 16 del texto refundido del Impuesto sobre Sociedades, sin regla propia.
- [TRLIRNR 18.8] no formalizado: los párrafos tercero a sexto (intereses de demora de cada fracción, garantías sólo
  con indicios racionales de frustración del cobro, requerimiento en seis meses y diez días, y procedimiento de
  apremio) son reglas de recaudación que remiten a la Ley 58/2003; se formalizan el número de fracciones, su
  importe, el ámbito de la opción y las causas de pérdida de vigencia.
- [TRLIRNR 28 bis.5] y [TRLIRNR 28 bis.6] no formalizados: la rectificación del borrador y el procedimiento de
  solicitud se remiten a los supuestos y condiciones que se determinen reglamentariamente.
- [TRLIRNR 31.4.e)] no formalizado: la letra remite a «las rentas que se establezcan reglamentariamente»; se
  formaliza como clase (`rentaReglamentaria`) sin contenido propio.
- [TRLIRNR 44] no formalizado en su efecto: se formaliza la consideración de la cuota del gravamen especial como
  gasto deducible (`cuotaDeducibleComoGasto`), pero no la minoración de la base imponible del impuesto que
  corresponda conforme a los artículos anteriores, que depende de la clase de renta y se calcula en otro lugar del
  módulo.
- [TRLIRNR 49] no formalizado: la calificación y sanción de las infracciones se remite íntegramente a la Ley
  58/2003; se registra la norma aplicable sin regla cuantificable propia.
- [TRLIRNR DA1.3] a [TRLIRNR DA1.13] no formalizados: regulan la firmeza del acuerdo, la comisión consultiva, el
  sigilo y la interacción con los procedimientos de revisión y con las sanciones, con remisión a la Ley 58/2003 y a
  la Directiva (UE) 2017/1852; del art. DA1 sólo se formalizan la garantía admisible, el límite de la suspensión y
  la ausencia de recurso contra el acuerdo ([TRLIRNR DA1.5], [TRLIRNR DA1.6.2.º], [TRLIRNR DA1.6.3.º]).
- [TRLIRNR DA7.2] no formalizado: remite el cómputo de la reinversión al art. 38 de la Ley 35/2006 y a su
  normativa de desarrollo, que este módulo no reformaliza; lo que exige el art. 38 entra como dato
  (`importePercibido` e `importeReinvertido` de `gananciaExcluidaPorReinversion`).
- [TRLIRNR DA7.5] no formalizado: las condiciones para solicitar la devolución que proceda «se determinarán
  reglamentariamente» y el texto no las enuncia, de modo que no queda regla que comprobar.
- [TRLIRNR DF2.1] no formalizado: habilita al Gobierno para dictar cuantas disposiciones sean necesarias para el
  desarrollo y ejecución de la ley, sin regla propia que comprobar; el apartado 2 de la misma disposición final,
  que aprueba los modelos y fija la forma, lugar y plazos, sí se formaliza (`losModelosSeApruebanPorElMinistro`).
- [TRLIRNR 2.2] no formalizado en su descripción física: la delimitación del mar territorial y de las áreas
  exteriores se modela como una enumeración (`ParteDelTerritorio`) con la misma consecuencia jurídica para todas
  las partes.
-/

open LeyEspanola.IRNR

namespace LeyEspanola.IRNR.NoResidentes

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 19.2: ¿la imposición complementaria del 19 % recae sobre todas las cuantías
  transferidas al extranjero con cargo a las rentas del establecimiento permanente, o sólo sobre
  los pagos del art. 18.1.a) que no fueron gasto deducible? `false` = base igual a todas las
  cuantías transferidas, que es la lectura literal del sujeto «las cuantías transferidas»
  (adoptada por defecto); `true` = base limitada a los pagos del art. 18.1.a) no deducibles.
  Caso: el establecimiento permanente de una sociedad estadounidense obtiene 1.000.000 € de
  beneficios y transfiere a su casa central 400.000 € y, además, satisface 100.000 € de cánones no
  deducibles: con `false` la base es 500.000 € y la cuota 95.000 €; con `true`, 100.000 € y
  19.000 €.
  Fuente: TRLIRNR art. 19.2 (BOE-A-2004-4527): «sobre las cuantías transferidas con cargo a las
  rentas del establecimiento permanente, incluidos los pagos a que hace referencia el artículo
  18.1.a), que no hayan sido gastos deducibles a efectos de fijación de la base imponible». -/
  soloPagosNoDeducibles : Bool := false
  /-- Art. 25.1: ¿el tipo reducido del 19 % para residentes en otro Estado miembro de la Unión
  Europea o del Espacio Económico Europeo desplaza la escala de pensiones de la letra b)? `false` =
  no, la escala especial de pensiones prevalece (adoptada por defecto); `true` = sí, el «No
  obstante» de la letra a) alcanza también a las pensiones.
  Caso: un pensionista residente en Francia cobra 20.000 € anuales de una pensión generada por un
  empleo prestado en España: con `false` tributa 2.970 € más el 40 % de 1.300 € = 3.490 €
  (17,45 %); con `true`, el 19 % = 3.800 €.
  Fuente: TRLIRNR art. 25.1.a) y b) (BOE-A-2004-4527): la letra a) fija el 24 % «con carácter
  general» y el 19 % «No obstante» para residentes en la UE o el EEE; la letra b) establece una
  escala propia para las pensiones sin excepcionar a esos residentes. -/
  tipoReducidoUEEnPensiones : Bool := false

/-! ## Vocabulario común -/

/-- Zona de residencia del contribuyente a efectos del TRLIRNR. -/
inductive Zona where
  /-- España. -/
  | espana
  /-- Otro Estado miembro de la Unión Europea. -/
  | unionEuropea
  /-- Estado integrante del Espacio Económico Europeo que no es Estado miembro de la Unión
  Europea ([TRLIRNR 10.1] párrafo segundo, [TRLIRNR 14.1.c] párrafo segundo). -/
  | espacioEconomicoEuropeo
  /-- Tercer Estado: ni la Unión Europea ni el Espacio Económico Europeo. -/
  | tercerEstado
  deriving Repr, DecidableEq

/-- Datos del Estado o territorio de residencia que el TRLIRNR usa como condición ([TRLIRNR
14.1.c], [TRLIRNR 24.6], [TRLIRNR 25.1.a], [TRLIRNR 40]).

El «efectivo intercambio de información tributaria en los términos previstos en el apartado 4 de la
disposición adicional primera de la Ley 36/2006» se modela como un dato, no como una lista de
Estados: la ley no la contiene y la fija el desarrollo reglamentario. -/
structure Estado where
  /-- Zona a la que pertenece. -/
  zona : Zona := .tercerEstado
  /-- Existe efectivo intercambio de información tributaria con España. -/
  intercambioEfectivo : Bool := false
  /-- Tiene la consideración de paraíso fiscal (hoy «jurisdicción no cooperativa»), conforme a la
  remisión del art. 14.2 a la disposición adicional primera de la Ley 36/2006. -/
  paraisoFiscal : Bool := false
  /-- Tiene suscrito con España un convenio para evitar la doble imposición. -/
  convenioDobleImposicion : Bool := false
  /-- Ese convenio contiene cláusula de intercambio de información ([TRLIRNR 14.1.i]). -/
  clausulaDeIntercambio : Bool := false
  /-- Ese convenio prevé expresamente otra cosa para la imposición complementaria ([TRLIRNR
  19.3.b]). -/
  elConvenioEstableceOtraCosa : Bool := false
  /-- Existe tratamiento recíproco ([TRLIRNR 19.3.b]). -/
  tratamientoReciproco : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 14.1.c] [TRLIRNR 24.6] [TRLIRNR 25.1.a] [TRLIRNR 46.9] Residente en otro Estado
miembro de la Unión Europea, o en un Estado integrante del Espacio Económico Europeo con el que
exista efectivo intercambio de información tributaria. El residente en España y el de un tercer
Estado no lo son.

Es la condición que el texto repite en el lugar del viejo «Espacio Económico Europeo siempre que
estos hayan suscrito un convenio con España para evitar la doble imposición internacional con
cláusula de intercambio de información o un acuerdo de intercambio de información en materia
tributaria», según la equivalencia de la disposición adicional octava. -/
def ResidenteUEOEEEConIntercambio (e : Estado) : Bool :=
  e.zona == Zona.unionEuropea ||
    (e.zona == Zona.espacioEconomicoEuropeo && e.intercambioEfectivo)

/-- [TRLIRNR 14.1.i] Residente en un Estado que tiene suscrito con España un convenio para evitar
la doble imposición con cláusula de intercambio de información. -/
def ResidenteConConvenioConClausula (e : Estado) : Bool :=
  e.convenioDobleImposicion && e.clausulaDeIntercambio

/-- Clase de contribuyente ([TRLIRNR 5]). -/
inductive ClaseContribuyente where
  /-- Persona física. -/
  | personaFisica
  /-- Entidad. -/
  | entidad
  deriving Repr, DecidableEq

/-- Formas de sujeción del art. 15.1: con establecimiento permanente o sin él. -/
inductive FormaDeSujecion where
  /-- Rentas obtenidas mediante establecimiento permanente (capítulo III). -/
  | medianteEP
  /-- Rentas obtenidas sin mediación de establecimiento permanente (capítulo IV). -/
  | sinEP
  deriving Repr, DecidableEq

/-- Fecha (año, mes, día) para devengos y plazos ([TRLIRNR 20.3], [TRLIRNR 27]).

Simplificación: los días se cuentan como números naturales sin calendario real, porque la ley sólo
ordena fechas (devengo anterior o posterior) y no cuenta días hábiles en este texto.
Caso: el devengo del art. 27.1.a) compara la fecha de exigibilidad con la de cobro y se queda con la
anterior; para ello basta ordenar año, mes y día, sin saber si el mes tiene 28, 30 o 31 días.
Fuente: TRLIRNR arts. 20.3, 27.1 y 45.1 (BOE-A-2004-4527), que sólo fijan fechas de devengo. -/
structure Fecha where
  /-- Año. -/
  anio : Nat
  /-- Mes (1 a 12). -/
  mes : Nat
  /-- Día del mes. -/
  dia : Nat
  deriving Repr, DecidableEq

/-- `a` no es posterior a `b`. -/
def Fecha.le (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia)))

/-- Toda fecha no es posterior a sí misma. -/
theorem fecha_le_refl (f : Fecha) : f.le f = true := by
  unfold Fecha.le
  simp

/-- Un tramo de una escala progresiva por escalones, con la cuota íntegra acumulada hasta `hasta`
y el tipo marginal en puntos básicos aplicable al exceso ([TRLIRNR 25.1.b]).

Nota: `LeyEspanola.IRPF.Tipos` ya define `TramoEscala` y `aplicarEscala` con la misma semántica;
no se importan para no arrastrar el IRPF a este módulo. Ver «Propuestas para el núcleo». -/
structure Tramo where
  /-- Límite superior del tramo, en céntimos. -/
  hasta : Centimos
  /-- Cuota íntegra acumulada hasta `hasta`, en céntimos. -/
  cuotaPrevia : Centimos
  /-- Tipo marginal aplicable al exceso sobre `hasta`, en puntos básicos. -/
  tipo : PuntosBasicos
  deriving Repr, DecidableEq

/-- Aplica una escala ordenada de menor a mayor `hasta` a una base en céntimos: busca el tramo más
alto cuyo `hasta` no exceda de la base y suma `cuotaPrevia + tipo × exceso`. -/
def aplicarEscala (escala : List Tramo) (base : Centimos) : Centimos :=
  let rec go (actual : Option Tramo) : List Tramo → Centimos
    | [] =>
      match actual with
      | none => 0
      | some t => t.cuotaPrevia + aplicarPuntosBasicos (base - t.hasta) t.tipo
    | t :: ts =>
      if t.hasta ≤ base then go (some t) ts
      else
        match actual with
        | none => 0
        | some prev => prev.cuotaPrevia + aplicarPuntosBasicos (base - prev.hasta) prev.tipo
  go none escala

/-! ## Capítulo preliminar: naturaleza, objeto y ámbito de aplicación (arts. 1 a 4) -/

/-- [TRLIRNR 1] El Impuesto sobre la Renta de no Residentes es un tributo de carácter directo. -/
def esTributoDirecto : Bool := true

/-- [TRLIRNR 1] El impuesto grava la renta obtenida en territorio español por las personas físicas
y entidades no residentes en éste: no es un impuesto sobre el patrimonio ni sobre el consumo. -/
inductive MateriaGravada where
  /-- La renta obtenida. -/
  | renta
  /-- El patrimonio. -/
  | patrimonio
  /-- El consumo. -/
  | consumo
  deriving Repr, DecidableEq

/-- [TRLIRNR 1] Materia gravada por el impuesto. -/
def materiaGravada : MateriaGravada := .renta

/-- Parte del territorio español del art. 2.2. -/
inductive ParteDelTerritorio where
  /-- Territorio del Estado español. -/
  | estadoEspanol
  /-- Espacio aéreo. -/
  | espacioAereo
  /-- Aguas interiores. -/
  | aguasInteriores
  /-- Mar territorial. -/
  | marTerritorial
  /-- Áreas exteriores al mar territorial en las que España ejerce o puede ejercer jurisdicción o
  derechos de soberanía sobre el fondo marino, su subsuelo, las aguas suprayacentes y sus recursos
  naturales. -/
  | areasExteriores
  deriving Repr, DecidableEq

/-- [TRLIRNR 2.2] Todas las partes enumeradas forman el territorio español a efectos del impuesto:
no se distingue entre suelo, vuelo y mar. -/
def estaEnTerritorioEspanol : ParteDelTerritorio → Bool
  | .estadoEspanol => true
  | .espacioAereo => true
  | .aguasInteriores => true
  | .marTerritorial => true
  | .areasExteriores => true

example : estaEnTerritorioEspanol .areasExteriores = true := by decide
example : estaEnTerritorioEspanol .marTerritorial = true := by decide

/-- [TRLIRNR 2.1] El impuesto se aplica en todo el territorio español. -/
def aplicaEnTodoElTerritorio (parte : ParteDelTerritorio) : Bool :=
  estaEnTerritorioEspanol parte

/-- Régimen tributario territorial ([TRLIRNR 2.3], [TRLIRNR 2.4]). -/
inductive RegimenTerritorial where
  /-- Territorio común. -/
  | comun
  /-- Territorios Históricos del País Vasco: concierto económico. -/
  | foralPaisVasco
  /-- Comunidad Foral de Navarra: convenio económico. -/
  | foralNavarra
  /-- Canarias: régimen económico y fiscal. -/
  | canarias
  /-- Ceuta. -/
  | ceuta
  /-- Melilla. -/
  | melilla
  deriving Repr, DecidableEq

/-- [TRLIRNR 2.3] El régimen foral de concierto y convenio económico se entiende sin perjuicio de
la aplicación de este impuesto: donde rige, prevalece la normativa foral. -/
def prevaleceElRegimenForal : RegimenTerritorial → Bool
  | .foralPaisVasco => true
  | .foralNavarra => true
  | _ => false

/-- [TRLIRNR 2.4] Canarias, Ceuta y Melilla tienen las especialidades de su normativa específica y
de este texto refundido. -/
def tieneEspecialidadesTerritoriales : RegimenTerritorial → Bool
  | .canarias => true
  | .ceuta => true
  | .melilla => true
  | _ => false

/-- [TRLIRNR 2.1] [TRLIRNR 2.3] El impuesto se aplica en todo el territorio español, salvo en los
territorios forales, donde rige el concierto o convenio económico. -/
def seAplicaEsteImpuesto (r : RegimenTerritorial) : Bool :=
  !prevaleceElRegimenForal r

example : seAplicaEsteImpuesto .comun = true := by decide
example : seAplicaEsteImpuesto .foralNavarra = false := by decide
example : tieneEspecialidadesTerritoriales .canarias = true := by decide
example : tieneEspecialidadesTerritoriales .comun = false := by decide

theorem foral_no_aplica : seAplicaEsteImpuesto .foralPaisVasco = false := by decide

theorem canarias_especialidades_sin_regimen_foral :
    tieneEspecialidadesTerritoriales .canarias = true ∧
      prevaleceElRegimenForal .canarias = false := by decide

/-- Norma con la que se interpreta concordadamente este impuesto ([TRLIRNR 3]). -/
inductive NormaConcordante where
  /-- Texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas. -/
  | lirpf
  /-- Texto refundido de la Ley del Impuesto sobre Sociedades. -/
  | lis
  deriving Repr, DecidableEq

/-- [TRLIRNR 3] El impuesto se interpreta en concordancia con la normativa del IRPF y del
Impuesto sobre Sociedades «según proceda»: la LIRPF para las personas físicas y la LIS para las
entidades. -/
def normaDeConcordancia : ClaseContribuyente → NormaConcordante
  | .personaFisica => .lirpf
  | .entidad => .lis

example : normaDeConcordancia .personaFisica = .lirpf := by decide
example : normaDeConcordancia .entidad = .lis := by decide

/-- Norma aplicable a una controversia ([TRLIRNR 4]). -/
inductive NormaAplicable where
  /-- Tratado o convenio internacional que forma parte del ordenamiento interno (art. 96 CE). -/
  | tratadoInternacional
  /-- Este texto refundido. -/
  | leyInterna
  deriving Repr, DecidableEq

/-- [TRLIRNR 4] Lo establecido en la ley se entiende sin perjuicio de los tratados y convenios que
hayan pasado a formar parte del ordenamiento interno: el tratado prevalece sobre la ley interna. -/
def normaAplicable (tratadoVigente : Bool) (enOrdenamientoInterno : Bool) : NormaAplicable :=
  if tratadoVigente && enOrdenamientoInterno then .tratadoInternacional else .leyInterna

theorem tratado_prevalece (tratadoVigente : Bool) (h : tratadoVigente = true) :
    normaAplicable tratadoVigente true = .tratadoInternacional := by
  rw [normaAplicable, ite_eq_left]
  simp [h]

theorem sin_tratado_rige_la_ley :
    normaAplicable false false = .leyInterna := by decide

theorem tratado_no_interno_no_desplaza_la_ley :
    normaAplicable true false = .leyInterna := by decide

/-! ## Capítulo I: elementos personales (arts. 5 a 11) -/

/-- Sujeto con los hechos personales que el capítulo I usa para calificarlo ([TRLIRNR 5],
[TRLIRNR 6]).

Simplificación: el art. 5.a) exige la no residencia «conforme al artículo 6», que remite al art. 9
del texto refundido del IRPF y al art. 8.1 del texto refundido del Impuesto sobre Sociedades; la
residencia entra aquí como dato ya determinado por esas normas, que no se reformalizan.
Caso: un ingeniero residente en Argelia que pasa 200 días al año en España es residente por el art. 9
de la LIRPF y tributa por el IRPF; este módulo no lo decide, recibe `residenteEnEspana := true` y
concluye que no es contribuyente por este impuesto.
Fuente: TRLIRNR arts. 5.a) y 6 (BOE-A-2004-4527) y LIRPF (BOE-A-2006-20764) art. 9.1.a). -/
structure Sujeto where
  /-- Persona física o entidad. -/
  clase : ClaseContribuyente := .personaFisica
  /-- Es residente en territorio español según el art. 6. -/
  residenteEnEspana : Bool := false
  /-- Obtiene rentas en territorio español ([TRLIRNR 13]). -/
  obtieneRentasEnEspana : Bool := true
  /-- Es contribuyente por el IRPF (excluye la letra a del art. 5). -/
  contribuyentePorIRPF : Bool := false
  /-- Residente en España por la presunción del art. 9.4 del texto refundido del IRPF de 2004, hoy
  art. 9.1.b) párrafo segundo de la Ley 35/2006 ([TRLIRNR 5.b]).

  Simplificación: el precepto remitido, el art. 9.4 del RDL 3/2004, no existe en el texto vigente
  (la Ley 35/2006 regula la residencia en un art. 9 con dos apartados); se modela el dato «es
  residente por presunción legal» sin fijar cuál es la presunción.
  Caso: un nacional español que reside en Venezuela con su cónyuge e hijos mantiene una vivienda en
  España y no acredita su residencia fiscal fuera: la Administración lo tiene por residente por la
  presunción del art. 9.1.b) párrafo segundo y, si se le discute, el debate es el de este dato.
  Fuente: LIRPF (BOE-A-2006-20764) art. 9, que sólo tiene dos apartados, y el segundo párrafo de su
  letra b), que presume la residencia habitual cuando en España residen el cónyuge no separado y los
  hijos menores. -/
  residentePorPresuncionLegal : Bool := false
  /-- Entidad en régimen de atribución de rentas constituida en el extranjero con presencia en
  territorio español ([TRLIRNR 5.c], [TRLIRNR 38.1]). -/
  entidadAtribucionExtranjeraConPresencia : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 5] Son contribuyentes: a) las personas físicas y entidades no residentes que obtengan
rentas en España, salvo que sean contribuyentes por el IRPF; b) las personas físicas residentes por
la presunción legal del art. 9.4 del texto refundido del IRPF de 2004; c) las entidades en régimen
de atribución de rentas con presencia del art. 38. -/
def esContribuyenteBool (s : Sujeto) : Bool :=
  (s.clase == ClaseContribuyente.personaFisica || s.clase == ClaseContribuyente.entidad) &&
      !s.residenteEnEspana && s.obtieneRentasEnEspana && !s.contribuyentePorIRPF ||
    (s.clase == ClaseContribuyente.personaFisica && s.residentePorPresuncionLegal) ||
    (s.clase == ClaseContribuyente.entidad && s.entidadAtribucionExtranjeraConPresencia)

/-- [TRLIRNR 5] Predicado de contribuyente. -/
def EsContribuyente (s : Sujeto) : Prop := esContribuyenteBool s = true

instance (s : Sujeto) : Decidable (EsContribuyente s) := by
  unfold EsContribuyente
  infer_instance

example : EsContribuyente { clase := .personaFisica, residenteEnEspana := false } := by decide
example : ¬ EsContribuyente { clase := .personaFisica, residenteEnEspana := true } := by decide
example : ¬ EsContribuyente { clase := .entidad, contribuyentePorIRPF := true } := by decide
example : ¬ EsContribuyente
    { clase := .personaFisica, obtieneRentasEnEspana := false } := by decide
example : EsContribuyente
    { clase := .entidad, entidadAtribucionExtranjeraConPresencia := true,
      residenteEnEspana := true } := by decide
example : EsContribuyente
    { clase := .personaFisica, residenteEnEspana := true,
      residentePorPresuncionLegal := true } := by decide

/-- Un residente en España no es contribuyente por este impuesto ([TRLIRNR 5.a]): la residencia
excluye, aunque obtenga rentas en territorio español. -/
theorem residente_no_es_contribuyente (clase : ClaseContribuyente) (rentas : Bool) :
    esContribuyenteBool
      { clase := clase, residenteEnEspana := true, obtieneRentasEnEspana := rentas } = false := by
  cases clase <;> rfl

/-- Quien es contribuyente por el IRPF queda fuera del art. 5.a) ([TRLIRNR 5.a]). -/
theorem contribuyente_irpf_excluido (s : Sujeto) (h : s.contribuyentePorIRPF = true)
    (hr : s.residenteEnEspana = false) (hpres : s.residentePorPresuncionLegal = false)
    (hatr : s.entidadAtribucionExtranjeraConPresencia = false) :
    esContribuyenteBool s = false := by
  cases s with
  | mk clase residente rentas irpf presuncion atribucion =>
    cases clase <;> simp_all [esContribuyenteBool]

/-- La entidad en régimen de atribución de rentas constituida en el extranjero con presencia en
España es contribuyente por el art. 5.c) aunque sea residente en su Estado ([TRLIRNR 5.c]). -/
theorem entidad_atribucion_con_presencia_es_contribuyente (s : Sujeto)
    (h : s.entidadAtribucionExtranjeraConPresencia = true)
    (hc : s.clase = ClaseContribuyente.entidad) : esContribuyenteBool s = true := by
  cases s with
  | mk clase residente rentas irpf presuncion atribucion =>
    cases clase <;> simp_all [esContribuyenteBool]

/-- Norma a la que el art. 6 remite la residencia ([TRLIRNR 6]). -/
inductive NormaDeResidencia where
  /-- Art. 9 del texto refundido del IRPF, para las personas físicas. -/
  | art9LIRPF
  /-- Art. 8.1 del texto refundido del Impuesto sobre Sociedades, para las entidades (hoy art. 8.1
  de la Ley 27/2014). -/
  | art81LIS
  deriving Repr, DecidableEq

/-- [TRLIRNR 6] La residencia en territorio español se determina por el art. 9 del texto refundido
del IRPF para las personas físicas y por el art. 8.1 del texto refundido del Impuesto sobre
Sociedades para las entidades. -/
def normaDeResidencia : ClaseContribuyente → NormaDeResidencia
  | .personaFisica => .art9LIRPF
  | .entidad => .art81LIS

example : normaDeResidencia .personaFisica = .art9LIRPF := by decide
example : normaDeResidencia .entidad = .art81LIS := by decide

/-- [TRLIRNR 7] Renta y retenciones de una entidad en régimen de atribución de rentas, que se
atribuyen a socios, herederos, comuneros o partícipes. -/
structure Atribucion where
  /-- Renta total de la entidad. -/
  rentaTotal : Centimos := 0
  /-- Retenciones e ingresos a cuenta soportados por la entidad. -/
  retencionesSoportadas : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLIRNR 7] Parte de la renta atribuible a un miembro, en proporción a su cuota. -/
def rentaAtribuida (a : Atribucion) (cuota : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos a.rentaTotal cuota

/-- [TRLIRNR 7] Retenciones e ingresos a cuenta atribuidos al mismo miembro, en la misma
proporción. -/
def retencionesAtribuidas (a : Atribucion) (cuota : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos a.retencionesSoportadas cuota

example : rentaAtribuida { rentaTotal := euros 10000 } 5000 = euros 5000 := by decide
example : rentaAtribuida { rentaTotal := euros 10000 } 2500 = euros 2500 := by decide

/-- La renta atribuida a un miembro nunca supera la renta total de la entidad ([TRLIRNR 7]). -/
theorem rentaAtribuida_le_total (a : Atribucion) (cuota : PuntosBasicos)
    (h : cuota ≤ 10000) : rentaAtribuida a cuota ≤ a.rentaTotal :=
  aplicarPuntosBasicos_le_importe a.rentaTotal cuota h

/-- Las retenciones atribuidas nunca superan las soportadas por la entidad ([TRLIRNR 7]). -/
theorem retencionesAtribuidas_le_soportadas (a : Atribucion) (cuota : PuntosBasicos)
    (h : cuota ≤ 10000) : retencionesAtribuidas a cuota ≤ a.retencionesSoportadas :=
  aplicarPuntosBasicos_le_importe a.retencionesSoportadas cuota h

/-- [TRLIRNR 8] La individualización de rentas del art. 11 del texto refundido del IRPF se aplica a
los contribuyentes personas físicas, no a las entidades. -/
def aplicaIndividualizacionDeRentas : ClaseContribuyente → Bool
  | .personaFisica => true
  | .entidad => false

example : aplicaIndividualizacionDeRentas .personaFisica = true := by decide
example : aplicaIndividualizacionDeRentas .entidad = false := by decide

/-- Hechos del art. 9 sobre el pagador, el depositario o el representante. -/
structure DatosResponsable where
  /-- Es pagador de rendimientos devengados sin mediación de establecimiento permanente. -/
  esPagadorDeRendimientosSinEP : Bool := false
  /-- Es depositario o gestor de bienes o derechos no afectos a un establecimiento permanente. -/
  esDepositarioOGestor : Bool := false
  /-- Se limita a efectuar una simple mediación de pago: abono por cuenta y orden de un tercero. -/
  esSimpleMediacionDePago : Bool := false
  /-- Resulta de aplicación la obligación de retener e ingresar a cuenta del art. 31. -/
  sujetoAObligacionDeRetener : Bool := false
  /-- El contribuyente es residente en un país o territorio considerado paraíso fiscal. -/
  contribuyenteEnParaisoFiscal : Bool := false
  /-- Ha sido designado representante del contribuyente ([TRLIRNR 9.4], [TRLIRNR 10.1]). -/
  designadoRepresentante : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 9.1] [TRLIRNR 9.2] Responde solidariamente el pagador de rendimientos o el
depositario o gestor de bienes, salvo que se limite a una simple mediación de pago y salvo que
resulte de aplicación la obligación de retener e ingresar a cuenta del art. 31. -/
def responsableSolidarioPorPago (d : DatosResponsable) : Bool :=
  (d.esPagadorDeRendimientosSinEP || d.esDepositarioOGestor) &&
    !d.esSimpleMediacionDePago && !d.sujetoAObligacionDeRetener

/-- [TRLIRNR 9.4] Responde solidariamente quien haya sido designado representante de los
contribuyentes del art. 10.1 que operen por mediación de establecimiento permanente o en los
supuestos del art. 38. -/
def responsableSolidarioPorRepresentacion (d : DatosResponsable) : Bool :=
  d.designadoRepresentante

/-- [TRLIRNR 9.3] Cuando el contribuyente reside en un paraíso fiscal, la deuda es exigible
directamente al responsable, sin el acto administrativo previo de derivación de responsabilidad del
art. 41.5 de la Ley 58/2003. -/
def exigeSinActoDeDerivacion (d : DatosResponsable) : Bool :=
  d.contribuyenteEnParaisoFiscal && responsableSolidarioPorPago d

example : responsableSolidarioPorPago { esPagadorDeRendimientosSinEP := true } = true := by decide
example : responsableSolidarioPorPago
    { esPagadorDeRendimientosSinEP := true, esSimpleMediacionDePago := true } = false := by decide
example : responsableSolidarioPorPago
    { esPagadorDeRendimientosSinEP := true, sujetoAObligacionDeRetener := true } = false := by decide
example : exigeSinActoDeDerivacion
    { esPagadorDeRendimientosSinEP := true, contribuyenteEnParaisoFiscal := true } = true := by
  decide
example : exigeSinActoDeDerivacion { esPagadorDeRendimientosSinEP := true } = false := by decide

/-- La simple mediación de pago excluye la responsabilidad solidaria ([TRLIRNR 9.2]). -/
theorem simple_mediacion_no_responde (d : DatosResponsable)
    (h : d.esSimpleMediacionDePago = true) : responsableSolidarioPorPago d = false := by
  cases d with
  | mk pagador depositario mediacion retener paraiso representante =>
    simp_all [responsableSolidarioPorPago]

/-- Cuando existe obligación de retener e ingresar a cuenta del art. 31 no hay responsabilidad
solidaria del pagador, «sin perjuicio de las responsabilidades que deriven de la condición de
retenedor» ([TRLIRNR 9.1]). -/
theorem con_retencion_del_31_no_hay_responsabilidad_solidaria (d : DatosResponsable)
    (h : d.sujetoAObligacionDeRetener = true) : responsableSolidarioPorPago d = false := by
  cases d with
  | mk pagador depositario mediacion retener paraiso representante =>
    simp_all [responsableSolidarioPorPago]

/-- Solo en paraíso fiscal la deuda se exige al responsable sin acto previo de derivación
([TRLIRNR 9.3]). -/
theorem sin_paraiso_hay_derivacion (d : DatosResponsable)
    (h : d.contribuyenteEnParaisoFiscal = false) : exigeSinActoDeDerivacion d = false := by
  cases d with
  | mk pagador depositario mediacion retener paraiso representante =>
    simp_all [exigeSinActoDeDerivacion]

/-- Datos del art. 10 sobre la obligación de nombrar representante. -/
structure DatosRepresentante where
  /-- Residente en otro Estado miembro de la Unión Europea. -/
  residenteUE : Bool := false
  /-- Estado del Espacio Económico Europeo no miembro de la Unión Europea con normativa de
  asistencia mutua en intercambio de información y recaudación. -/
  eeeConAsistenciaMutua : Bool := false
  /-- Opera por mediación de establecimiento permanente. -/
  operaMedianteEP : Bool := false
  /-- Obtiene rentas de las del art. 24.2. -/
  rentasDelApartado242 : Bool := false
  /-- Está en los supuestos del art. 38. -/
  supuestoDelArt38 : Bool := false
  /-- La Administración lo requiere por la cuantía o características de la renta o por poseer un
  inmueble en España. -/
  requeridoPorLaAdministracion : Bool := false
  /-- Es titular de bienes o derechos en España y reside en un país sin efectivo intercambio de
  información. -/
  titularDeBienesSinIntercambio : Bool := false
  /-- Reside en un país o territorio sin efectivo intercambio de información (art. 10.4). -/
  sinIntercambioEfectivo : Bool := false
  /-- Figura un representante en el Registro Mercantil. -/
  hayRepresentanteEnRegistroMercantil : Bool := false
  /-- Existe alguien facultado para contratar en nombre del contribuyente. -/
  hayFacultadoParaContratar : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 10.1] Debe nombrarse representante con residencia en España: el contribuyente que no
sea residente en otro Estado miembro de la Unión Europea, cuando opere mediante establecimiento
permanente, en los supuestos de los arts. 24.2 y 38, o cuando lo requiera la Administración; y,
además, el titular de bienes o derechos en España residente en un país sin efectivo intercambio de
información. Los Estados del Espacio Económico Europeo con asistencia mutua quedan fuera de la
primera obligación. -/
def debeNombrarRepresentante (d : DatosRepresentante) : Bool :=
  (!d.residenteUE && !d.eeeConAsistenciaMutua &&
      (d.operaMedianteEP || d.rentasDelApartado242 || d.supuestoDelArt38 ||
        d.requeridoPorLaAdministracion)) ||
    d.titularDeBienesSinIntercambio

/-- [TRLIRNR 10.4] Multa por no nombrar representante: 2.000 euros, o 6.000 euros si el
contribuyente reside en un país o territorio sin efectivo intercambio de información. -/
def multaPorNoNombrar (d : DatosRepresentante) : Centimos :=
  if d.sinIntercambioEfectivo then euros 6000 else euros 2000

/-- [TRLIRNR 10.1] Plazo para poner el nombramiento en conocimiento de la Administración: dos
meses desde la fecha del nombramiento. -/
def plazoDeComunicacionDelNombramientoEnMeses : Nat := 2

/-- [TRLIRNR 10.3] A quién puede tener la Administración por representante cuando no se nombró. -/
inductive RepresentantePresunto where
  /-- El que figura como tal en el Registro Mercantil. -/
  | inscritoEnElRegistroMercantil
  /-- Quien esté facultado para contratar en nombre del establecimiento o del contribuyente. -/
  | facultadoParaContratar
  /-- El depositario o gestor de los bienes, si el contribuyente reside en un país sin efectivo
  intercambio de información. -/
  | depositarioOGestor
  /-- No hay representante presunto. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [TRLIRNR 10.3] Representante que la Administración puede considerar designado. -/
def representantePresunto (d : DatosRepresentante) : RepresentantePresunto :=
  if d.sinIntercambioEfectivo then .depositarioOGestor
  else if d.hayRepresentanteEnRegistroMercantil then .inscritoEnElRegistroMercantil
  else if d.hayFacultadoParaContratar then .facultadoParaContratar
  else .ninguno

example : debeNombrarRepresentante { operaMedianteEP := true } = true := by decide
example : debeNombrarRepresentante { operaMedianteEP := true, residenteUE := true } = false := by
  decide
example : debeNombrarRepresentante
    { operaMedianteEP := true, eeeConAsistenciaMutua := true } = false := by decide
example : debeNombrarRepresentante { titularDeBienesSinIntercambio := true } = true := by decide
example : multaPorNoNombrar {} = euros 2000 := by decide
example : multaPorNoNombrar { sinIntercambioEfectivo := true } = euros 6000 := by decide
example :
    representantePresunto { hayRepresentanteEnRegistroMercantil := true } =
      RepresentantePresunto.inscritoEnElRegistroMercantil := by decide
example :
    representantePresunto
      { sinIntercambioEfectivo := true, hayRepresentanteEnRegistroMercantil := true } =
        RepresentantePresunto.depositarioOGestor := by decide

/-- El residente en otro Estado miembro de la Unión Europea no está obligado a nombrar
representante ([TRLIRNR 10.1]). -/
theorem residente_ue_no_nombra (d : DatosRepresentante) (h : d.residenteUE = true)
    (ht : d.titularDeBienesSinIntercambio = false) : debeNombrarRepresentante d = false := by
  cases d with
  | mk ue eee ep r242 a38 requerido titular sinInt registro facultado =>
    simp_all [debeNombrarRepresentante]

/-- El residente en un Estado del Espacio Económico Europeo con asistencia mutua tampoco nombra
representante por la primera obligación del art. 10.1 ([TRLIRNR 10.1] párrafo segundo). -/
theorem eee_con_asistencia_mutua_no_nombra (d : DatosRepresentante)
    (h : d.eeeConAsistenciaMutua = true) (ht : d.titularDeBienesSinIntercambio = false) :
    debeNombrarRepresentante d = false := by
  cases d with
  | mk ue eee ep r242 a38 requerido titular sinInt registro facultado =>
    simp_all [debeNombrarRepresentante]

/-- La multa por no nombrar representante se sextuplica si el contribuyente reside en un país sin
efectivo intercambio de información ([TRLIRNR 10.4]). -/
theorem multa_para_paises_sin_intercambio (d : DatosRepresentante)
    (h : d.sinIntercambioEfectivo = true) : multaPorNoNombrar d = euros 6000 := by
  cases d with
  | mk ue eee ep r242 a38 requerido titular sinInt registro facultado =>
    simp_all [multaPorNoNombrar]

/-- Datos del art. 11 para fijar el domicilio fiscal. -/
structure DatosDomicilio where
  /-- Opera en España a través de establecimiento permanente. -/
  operaMedianteEP : Bool := false
  /-- Puede establecerse el lugar donde radica la efectiva gestión administrativa y la dirección de
  los negocios en España. -/
  puedeDeterminarseLaGestion : Bool := true
  /-- Obtiene rentas derivadas de bienes inmuebles. -/
  rentasDeBienesInmuebles : Bool := false
  /-- Ha designado representante. -/
  hayRepresentante : Bool := true
  /-- Existe responsable solidario. -/
  hayResponsableSolidario : Bool := true
  deriving Repr, DecidableEq

/-- Domicilio fiscal de los contribuyentes no residentes ([TRLIRNR 11.1]). -/
inductive DomicilioFiscal where
  /-- Lugar de la efectiva gestión administrativa y dirección de los negocios. -/
  | gestionAdministrativa
  /-- Lugar donde radica el mayor valor del inmovilizado. -/
  | mayorValorDelInmovilizado
  /-- Domicilio fiscal del representante. -/
  | domicilioDelRepresentante
  /-- Lugar de situación del inmueble. -/
  | lugarDeSituacionDelInmueble
  /-- Domicilio fiscal del responsable solidario. -/
  | domicilioDelResponsableSolidario
  deriving Repr, DecidableEq

/-- [TRLIRNR 11.1] Domicilio fiscal: a) con establecimiento permanente, donde radique la gestión
administrativa y, en su defecto, donde radique el mayor valor del inmovilizado; b) por rentas de
inmuebles, el del representante y, en su defecto, el lugar del inmueble; c) en los restantes casos,
el del representante o, en su defecto, el del responsable solidario. -/
def domicilioFiscal (d : DatosDomicilio) : DomicilioFiscal :=
  if d.operaMedianteEP then
    if d.puedeDeterminarseLaGestion then .gestionAdministrativa else .mayorValorDelInmovilizado
  else if d.rentasDeBienesInmuebles then
    if d.hayRepresentante then .domicilioDelRepresentante else .lugarDeSituacionDelInmueble
  else if d.hayRepresentante then .domicilioDelRepresentante
  else .domicilioDelResponsableSolidario

example : domicilioFiscal { operaMedianteEP := true } = .gestionAdministrativa := by decide
example : domicilioFiscal { operaMedianteEP := true, puedeDeterminarseLaGestion := false } =
    .mayorValorDelInmovilizado := by decide
example : domicilioFiscal { rentasDeBienesInmuebles := true, hayRepresentante := false } =
    .lugarDeSituacionDelInmueble := by decide
example : domicilioFiscal { hayRepresentante := false } = .domicilioDelResponsableSolidario := by
  decide

/-- Con establecimiento permanente el domicilio fiscal es el de la gestión administrativa, y sólo
si no puede establecerse se acude al mayor valor del inmovilizado ([TRLIRNR 11.1.a]). -/
theorem con_ep_domicilio_en_la_gestion (d : DatosDomicilio) (hep : d.operaMedianteEP = true)
    (hg : d.puedeDeterminarseLaGestion = true) :
    domicilioFiscal d = .gestionAdministrativa := by
  cases d with
  | mk ep gestion inmuebles representante responsable =>
    simp_all [domicilioFiscal]

/-- Datos del art. 11.2 sobre notificaciones. -/
structure DatosNotificacion where
  /-- Se ha designado representante. -/
  hayRepresentante : Bool := true
  /-- Existe responsable solidario. -/
  hayResponsableSolidario : Bool := true
  /-- Reside en un país o territorio sin efectivo intercambio de información. -/
  resideSinIntercambio : Bool := false
  /-- Es titular de algún inmueble en España. -/
  hayInmuebles : Bool := false
  deriving Repr, DecidableEq

/-- Lugar donde la notificación produce los mismos efectos que si se hubiera practicado al
contribuyente ([TRLIRNR 11.2]). -/
inductive LugarDeNotificacion where
  /-- Domicilio del responsable solidario. -/
  | domicilioDelResponsableSolidario
  /-- Lugar de situación de cualquiera de los inmuebles del contribuyente. -/
  | lugarDeSituacionDeCualquierInmueble
  /-- No hay lugar alternativo: la notificación ha de practicarse al contribuyente. -/
  | soloAlContribuyente
  deriving Repr, DecidableEq

/-- [TRLIRNR 11.2] Sin representante designado, las notificaciones en el domicilio del responsable
solidario valen como practicadas al contribuyente; para residentes en países sin efectivo
intercambio de información y sin responsable solidario, valen las practicadas en el lugar de
situación de cualquiera de sus inmuebles. -/
def lugarDeNotificacion (d : DatosNotificacion) : LugarDeNotificacion :=
  if !d.hayRepresentante then
    if d.hayResponsableSolidario then .domicilioDelResponsableSolidario
    else if d.resideSinIntercambio && d.hayInmuebles then .lugarDeSituacionDeCualquierInmueble
    else .soloAlContribuyente
  else .soloAlContribuyente

example :
    lugarDeNotificacion { hayRepresentante := false } =
      LugarDeNotificacion.domicilioDelResponsableSolidario := by decide
example :
    lugarDeNotificacion
      { hayRepresentante := false, hayResponsableSolidario := false,
        resideSinIntercambio := true, hayInmuebles := true } =
      LugarDeNotificacion.lugarDeSituacionDeCualquierInmueble := by decide
example : lugarDeNotificacion {} = .soloAlContribuyente := by decide

/-- Con representante designado no hay notificación sustitutoria ([TRLIRNR 11.2]). -/
theorem con_representante_se_notifica_al_contribuyente (d : DatosNotificacion)
    (h : d.hayRepresentante = true) : lugarDeNotificacion d = .soloAlContribuyente := by
  cases d with
  | mk representante responsable sinInt inmuebles => simp_all [lugarDeNotificacion]

/-! ## Capítulo II: sujeción al impuesto (arts. 12 a 14) -/

/-- Datos del hecho imponible ([TRLIRNR 12]). -/
structure DatosHechoImponible where
  /-- Quien obtiene la renta es contribuyente por este impuesto ([TRLIRNR 5]). -/
  esContribuyente : Bool := true
  /-- La renta se obtiene en territorio español ([TRLIRNR 13]). -/
  rentaObtenidaEnTerritorioEspanol : Bool := true
  /-- La renta es dineraria o en especie. -/
  dinerariaOEnEspecie : Bool := true
  /-- La renta está sujeta al Impuesto sobre Sucesiones y Donaciones. -/
  sujetaAlImpuestoSobreSucesionesYDonaciones : Bool := false
  /-- Hay una prestación o cesión de bienes, derechos o servicios susceptible de generar renta. -/
  prestacionSusceptibleDeGenerarRenta : Bool := true
  /-- Se ha probado que la prestación no fue retribuida. -/
  pruebaEnContrarioDeLaRetribucion : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 12.1] [TRLIRNR 12.3] Constituye el hecho imponible la obtención de rentas, dinerarias
o en especie, en territorio español por los contribuyentes. No están sujetas las rentas sujetas al
Impuesto sobre Sucesiones y Donaciones. -/
def sujetaAlImpuesto (d : DatosHechoImponible) : Bool :=
  d.esContribuyente && d.rentaObtenidaEnTerritorioEspanol && d.dinerariaOEnEspecie &&
    !d.sujetaAlImpuestoSobreSucesionesYDonaciones

/-- [TRLIRNR 12.1] Predicado de sujeción al impuesto. -/
def Sujeta (d : DatosHechoImponible) : Prop := sujetaAlImpuesto d = true

instance (d : DatosHechoImponible) : Decidable (Sujeta d) := by
  unfold Sujeta
  infer_instance

/-- [TRLIRNR 12.2] Las prestaciones o cesiones de bienes, derechos y servicios susceptibles de
generar rentas sujetas se presumen retribuidas, salvo prueba en contrario. -/
def sePresumeRetribuida (d : DatosHechoImponible) : Bool :=
  d.prestacionSusceptibleDeGenerarRenta && !d.pruebaEnContrarioDeLaRetribucion

example : Sujeta {} := by decide
example : ¬ Sujeta { rentaObtenidaEnTerritorioEspanol := false } := by decide
example : ¬ Sujeta { sujetaAlImpuestoSobreSucesionesYDonaciones := true } := by decide
example : ¬ Sujeta { esContribuyente := false } := by decide
example : sePresumeRetribuida {} = true := by decide
example : sePresumeRetribuida { pruebaEnContrarioDeLaRetribucion := true } = false := by decide

/-- Una renta sujeta al Impuesto sobre Sucesiones y Donaciones no está sujeta a este impuesto
([TRLIRNR 12.3]): la herencia de un no residente no tributa dos veces. -/
theorem sucesiones_excluye (d : DatosHechoImponible)
    (h : d.sujetaAlImpuestoSobreSucesionesYDonaciones = true) : sujetaAlImpuesto d = false := by
  cases d with
  | mk contribuyente renta especie isd prestacion prueba =>
    simp_all [sujetaAlImpuesto]

/-- La presunción de retribución del art. 12.2 cede ante la prueba en contrario ([TRLIRNR 12.2]). -/
theorem presuncion_cede_con_prueba (d : DatosHechoImponible)
    (h : d.pruebaEnContrarioDeLaRetribucion = true) : sePresumeRetribuida d = false := by
  cases d with
  | mk contribuyente renta especie isd prestacion prueba =>
    simp_all [sePresumeRetribuida]

/-- Lugar de trabajo del art. 13.1.a) párrafo tercero. -/
inductive LugarDeTrabajo where
  /-- Sede de dirección. -/
  | sedeDeDireccion
  /-- Sucursal. -/
  | sucursal
  /-- Oficina. -/
  | oficina
  /-- Fábrica. -/
  | fabrica
  /-- Taller. -/
  | taller
  /-- Almacén. -/
  | almacen
  /-- Tienda u otro establecimiento. -/
  | tienda
  /-- Mina. -/
  | mina
  /-- Pozo de petróleo o de gas. -/
  | pozoDePetroleoOGas
  /-- Cantera. -/
  | cantera
  /-- Explotación agrícola, forestal o pecuaria. -/
  | explotacionAgricolaForestalOPecuaria
  /-- Cualquier otro lugar de exploración o de extracción de recursos naturales. -/
  | otroLugarDeExploracionODeExtraccion
  /-- Obra de construcción, instalación o montaje. -/
  | obraDeConstruccionInstalacionOMontaje
  deriving Repr, DecidableEq

/-- [TRLIRNR 13.1.a] La obra de construcción, instalación o montaje sólo es establecimiento
permanente cuando su duración excede de seis meses. -/
def requierePlazoDeSeisMeses : LugarDeTrabajo → Bool
  | .obraDeConstruccionInstalacionOMontaje => true
  | _ => false

/-- [TRLIRNR 18.4] Las obras de construcción, instalación o montaje de duración superior a seis
meses tienen además un régimen de tributación propio. -/
def plazoDeLaObraEnMeses : Nat := 6

/-- [TRLIRNR 13.1.a] El lugar de trabajo constituye establecimiento permanente: las obras de
construcción, instalación o montaje sólo si su duración «exceda de seis meses», es decir, si supera
los seis meses (no si dura exactamente seis). -/
def constituyeEstablecimientoPermanente (l : LugarDeTrabajo) (duracionEnMeses : Nat) : Bool :=
  if requierePlazoDeSeisMeses l then plazoDeLaObraEnMeses < duracionEnMeses else true

example : constituyeEstablecimientoPermanente .oficina 0 = true := by decide
example : constituyeEstablecimientoPermanente .mina 0 = true := by decide
example : constituyeEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 6 =
    false := by decide
example : constituyeEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 7 =
    true := by decide

/-- Datos del art. 13.1.a) para decidir si el contribuyente opera mediante establecimiento
permanente. -/
structure DatosEP where
  /-- Dispone en España, por cualquier título y de forma continuada o habitual, de instalaciones o
  lugares de trabajo en los que realiza toda o parte de su actividad. -/
  instalacionesDeFormaContinuadaOHabitual : Bool := false
  /-- Clase de lugar de trabajo. -/
  lugar : LugarDeTrabajo := .oficina
  /-- Duración de la obra, instalación o montaje, en meses. -/
  duracionDeLaObraEnMeses : Nat := 0
  /-- Actúa por medio de un agente autorizado para contratar, en nombre y por cuenta del
  contribuyente, que ejerce con habitualidad dichos poderes. -/
  agenteAutorizadoParaContratarConHabitualidad : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 13.1.a] Se opera mediante establecimiento permanente cuando se dispone de forma
continuada o habitual de instalaciones o lugares de trabajo en los que se realiza toda o parte de
la actividad, o cuando se actúa por medio de un agente autorizado para contratar en nombre y por
cuenta del contribuyente que ejerce con habitualidad esos poderes. -/
def operaMedianteEstablecimientoPermanente (d : DatosEP) : Bool :=
  (d.instalacionesDeFormaContinuadaOHabitual &&
      constituyeEstablecimientoPermanente d.lugar d.duracionDeLaObraEnMeses) ||
    d.agenteAutorizadoParaContratarConHabitualidad

/-- [TRLIRNR 13.1.a] Predicado de establecimiento permanente. -/
def TieneEstablecimientoPermanente (d : DatosEP) : Prop :=
  operaMedianteEstablecimientoPermanente d = true

instance (d : DatosEP) : Decidable (TieneEstablecimientoPermanente d) := by
  unfold TieneEstablecimientoPermanente
  infer_instance

example : TieneEstablecimientoPermanente
    { instalacionesDeFormaContinuadaOHabitual := true, lugar := .sucursal } := by decide
example : ¬ TieneEstablecimientoPermanente
    { lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := 60 } := by
  decide
example : TieneEstablecimientoPermanente
    { agenteAutorizadoParaContratarConHabitualidad := true } := by decide
example : ¬ TieneEstablecimientoPermanente { lugar := .oficina } := by decide
example : ¬ TieneEstablecimientoPermanente
    { instalacionesDeFormaContinuadaOHabitual := true,
      lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := 6 } := by
  decide

/-- Un agente autorizado para contratar con habitualidad basta por sí solo para tener
establecimiento permanente, aunque no haya instalaciones ([TRLIRNR 13.1.a]). -/
theorem agente_dependiente_es_ep (d : DatosEP)
    (h : d.agenteAutorizadoParaContratarConHabitualidad = true) :
    operaMedianteEstablecimientoPermanente d = true := by
  cases d with
  | mk instalaciones lugar duracion agente =>
    simp_all [operaMedianteEstablecimientoPermanente]

/-- Una obra de construcción, instalación o montaje de seis meses exactos no es establecimiento
permanente: el precepto exige que la duración «exceda de seis meses» ([TRLIRNR 13.1.a]). -/
theorem obra_de_seis_meses_no_es_ep :
    operaMedianteEstablecimientoPermanente
      { instalacionesDeFormaContinuadaOHabitual := true,
        lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := 6 } =
        false := by decide

/-- Clase de derecho cuya cesión genera cánones o regalías ([TRLIRNR 13.1.f).3.º]). -/
inductive ClaseDeCanon where
  /-- Derechos sobre obras literarias, artísticas o científicas, incluidas las películas
  cinematográficas. -/
  | obrasLiterariasArtisticasOCientificas
  /-- Patentes, marcas de fábrica o de comercio, dibujos o modelos, planos, fórmulas o
  procedimientos secretos. -/
  | patentesMarcasDibujosOModelos
  /-- Derechos sobre programas informáticos. -/
  | programasInformaticos
  /-- Informaciones relativas a experiencias industriales, comerciales o científicas. -/
  | experienciasIndustrialesComercialesOCientificas
  /-- Derechos personales susceptibles de cesión, tales como los derechos de imagen. -/
  | derechosPersonalesSusceptiblesDeCesion
  /-- Equipos industriales, comerciales o científicos. -/
  | equiposIndustrialesComercialesOCientificos
  /-- Cualquier derecho similar a los anteriores. -/
  | otroDerechoSimilar
  deriving Repr, DecidableEq

/-- [TRLIRNR 13.1.f).3.º] Todas las clases enumeradas son cánones o regalías. -/
def esCanon : ClaseDeCanon → Bool
  | _ => true

example : esCanon .programasInformaticos = true := by decide
example : esCanon .derechosPersonalesSusceptiblesDeCesion = true := by decide

/-- Clase de renta del art. 13.1 con los hechos que deciden su localización. -/
inductive Renta where
  /-- [TRLIRNR 13.1.a] Rentas de actividades o explotaciones económicas realizadas mediante
  establecimiento permanente. -/
  | actividadMedianteEP (hayEstablecimientoPermanente : Bool)
  /-- [TRLIRNR 13.1.b).1.º] Rentas de actividades económicas realizadas en territorio español sin
  establecimiento permanente. -/
  | actividadSinEPRealizadaEnEspana (realizadaEnEspana : Bool)
  /-- [TRLIRNR 13.1.b).1.º] Instalación o montaje de maquinaria o instalaciones procedentes del
  extranjero realizados por su proveedor. -/
  | instalacionDeMaquinariaPorElProveedor (importe : Centimos) (precioDeAdquisicion : Centimos)
  /-- [TRLIRNR 13.1.b).2.º] Prestaciones de servicios utilizadas en territorio español: estudios,
  proyectos, asistencia técnica o apoyo a la gestión. -/
  | prestacionDeServicios (utilizadaEnEspana : Bool) (parteQueSirveEnEspana : PuntosBasicos)
  /-- [TRLIRNR 13.1.b).3.º] Actuación personal en España de artistas o deportistas, aunque la renta
  la perciba otra persona. -/
  | actuacionDeArtistaODeportista (enEspana : Bool)
  /-- [TRLIRNR 13.1.c] Rendimientos del trabajo. -/
  | rendimientoDelTrabajo (actividadPersonalEnEspana : Bool)
      (retribucionPublicaEspanola : Bool) (pagadorResidenteOEP : Bool)
      (empleoABordoDeBuqueOAeronaveEnTraficoInternacional : Bool)
      (trabajoIntegramenteEnElExtranjero : Bool)
      (sujetoAImpuestoPersonalEnElExtranjero : Bool)
  /-- [TRLIRNR 13.1.d] Pensiones y demás prestaciones similares. -/
  | pension (derivaDeEmpleoEnEspana : Bool) (pagadorResidenteOEP : Bool)
  /-- [TRLIRNR 13.1.e] Retribuciones de administradores y miembros de órganos representativos. -/
  | retribucionDeAdministrador (entidadResidente : Bool)
  /-- [TRLIRNR 13.1.f).1.º] Dividendos y otros rendimientos de la participación en fondos propios. -/
  | dividendo (entidadResidente : Bool)
  /-- [TRLIRNR 13.1.f).2.º] Intereses y otros rendimientos de la cesión de capitales propios. -/
  | interes (pagadorResidenteOEP : Bool) (capitalUtilizadoEnEspana : Bool)
  /-- [TRLIRNR 13.1.f).3.º] Cánones o regalías. -/
  | canon (pagadorResidenteOEP : Bool) (utilizadoEnEspana : Bool)
  /-- [TRLIRNR 13.1.f).4.º] Otros rendimientos del capital mobiliario. -/
  | otroRendimientoDeCapitalMobiliario (pagadorEntidadResidenteOEP : Bool)
      (pagadorPersonaFisicaConActividadEconomica : Bool)
  /-- [TRLIRNR 13.1.g] Rendimientos derivados de bienes inmuebles o de derechos sobre ellos. -/
  | rendimientoDeBienInmueble (inmuebleEnEspana : Bool)
  /-- [TRLIRNR 13.1.h] Renta imputada a personas físicas titulares de inmuebles urbanos no afectos
  a actividades económicas. -/
  | rentaImputadaDeInmuebleUrbano (inmuebleUrbanoNoAfectoEnEspana : Bool)
  /-- [TRLIRNR 13.1.i).1.º] Ganancias patrimoniales derivadas de valores emitidos por residentes. -/
  | gananciaPorValores (emitidosPorResidente : Bool)
  /-- [TRLIRNR 13.1.i).2.º] Ganancias patrimoniales derivadas de otros bienes muebles distintos de
  los valores. -/
  | gananciaPorOtrosBienesMuebles (bienOSituadoODerechoEjercitableEnEspana : Bool)
  /-- [TRLIRNR 13.1.i).3.º] Ganancias patrimoniales que proceden de bienes inmuebles situados en
  España o de derechos sobre ellos. -/
  | gananciaPorBienInmueble (inmuebleEnEspana : Bool)
  /-- [TRLIRNR 13.1.i).3.º] Ganancias derivadas de derechos o participaciones en una entidad cuyo
  activo esté constituido principalmente por inmuebles situados en España. -/
  | gananciaPorParticipacionEnEntidadConActivoInmobiliario
      (activoPrincipalmenteInmueblesEnEspana : Bool)
  /-- [TRLIRNR 13.1.i).3.º] Ganancias derivadas de derechos o participaciones que atribuyen el
  derecho de disfrute sobre inmuebles situados en España. -/
  | gananciaPorDerechoDeDisfruteSobreInmueble (inmuebleEnEspana : Bool)
  /-- [TRLIRNR 13.1.i).4.º] Ganancias que se incorporan al patrimonio sin transmisión previa, como
  las del juego. -/
  | gananciaQueSeIncorporaAlPatrimonio (bienODerechoEnEspana : Bool)
  deriving Repr, DecidableEq

/-- [TRLIRNR 13.1.b).1.º] El importe de la instalación o montaje realizado por el proveedor no
excede del 20 por ciento del precio de adquisición de la maquinaria: se compara con productos
cruzados para que el truncamiento de la división no altere el resultado. -/
def importeDeLaInstalacionNoExcedeDelVeinte (importe : Centimos) (precio : Centimos) : Bool :=
  importe * 100 ≤ precio * 20

/-- [TRLIRNR 13.1] Rentas que se consideran obtenidas en territorio español por su propia
naturaleza, antes de aplicar las exclusiones del apartado 2. -/
def obtenidaPorElApartado1 : Renta → Bool
  | .actividadMedianteEP hayEP => hayEP
  | .actividadSinEPRealizadaEnEspana realizada => realizada
  | .instalacionDeMaquinariaPorElProveedor importe precio =>
    !importeDeLaInstalacionNoExcedeDelVeinte importe precio
  | .prestacionDeServicios utilizada parte => utilizada && 0 < parte
  | .actuacionDeArtistaODeportista enEspana => enEspana
  | .rendimientoDelTrabajo personal publica pagador abordo integro extranjero =>
    personal ||
      ((publica || (pagador && abordo)) && !(integro && extranjero))
  | .pension empleoEnEspana pagador => empleoEnEspana || pagador
  | .retribucionDeAdministrador entidadResidente => entidadResidente
  | .dividendo entidadResidente => entidadResidente
  | .interes pagador capital => pagador || capital
  | .canon pagador utilizado => pagador || utilizado
  | .otroRendimientoDeCapitalMobiliario entidad personaFisica => entidad || personaFisica
  | .rendimientoDeBienInmueble enEspana => enEspana
  | .rentaImputadaDeInmuebleUrbano noAfecto => noAfecto
  | .gananciaPorValores residente => residente
  | .gananciaPorOtrosBienesMuebles enEspana => enEspana
  | .gananciaPorBienInmueble enEspana => enEspana
  | .gananciaPorParticipacionEnEntidadConActivoInmobiliario enEspana => enEspana
  | .gananciaPorDerechoDeDisfruteSobreInmueble enEspana => enEspana
  | .gananciaQueSeIncorporaAlPatrimonio enEspana => enEspana

/-- Causas de exclusión del art. 13.2: compraventas internacionales de mercancías, con sus
comisiones de mediación y gastos accesorios, y pagos de establecimientos permanentes situados en el
extranjero vinculados con su actividad. -/
structure Exclusion132 where
  /-- El rendimiento se satisface por razón de una compraventa internacional de mercancías. -/
  compraventaInternacionalDeMercancias : Bool := false
  /-- Es una comisión de mediación en esa compraventa. -/
  comisionDeMediacion : Bool := false
  /-- Es un gasto accesorio o conexo de esa compraventa. -/
  gastoAccesorioOConexo : Bool := false
  /-- Lo satisface un establecimiento permanente situado en el extranjero con cargo a éste. -/
  satisfechoPorEPEnElExtranjeroConCargoAEl : Bool := false
  /-- La prestación está vinculada con la actividad de ese establecimiento permanente. -/
  vinculadoConLaActividadDelEP : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 13.2] No se consideran obtenidos en territorio español los rendimientos satisfechos por
razón de compraventas internacionales de mercancías —incluidas las comisiones de mediación y los
gastos accesorios y conexos— ni los satisfechos a no residentes por establecimientos permanentes
situados en el extranjero con cargo a éstos cuando las prestaciones estén vinculadas con la
actividad del establecimiento. -/
def excluidaPorElApartado2 (e : Exclusion132) : Bool :=
  e.compraventaInternacionalDeMercancias || e.comisionDeMediacion || e.gastoAccesorioOConexo ||
    (e.satisfechoPorEPEnElExtranjeroConCargoAEl && e.vinculadoConLaActividadDelEP)

/-- [TRLIRNR 13.1] [TRLIRNR 13.2] Predicado: la renta se obtiene en territorio español si la
localiza el apartado 1 y no la excluye el apartado 2. -/
def ObtenidaEnTerritorioEspanol (r : Renta) (e : Exclusion132) : Prop :=
  obtenidaPorElApartado1 r && !excluidaPorElApartado2 e = true

instance (r : Renta) (e : Exclusion132) : Decidable (ObtenidaEnTerritorioEspanol r e) := by
  unfold ObtenidaEnTerritorioEspanol
  infer_instance

/-- [TRLIRNR 13.1.b).2.º] Parte de la renta que se considera obtenida en España cuando la
prestación sirve sólo parcialmente a la actividad desarrollada en España, en puntos básicos. -/
def parteObtenidaEnTerritorio : Renta → PuntosBasicos
  | .prestacionDeServicios _ parte => if 10000 < parte then 10000 else parte
  | _ => 10000

example : ObtenidaEnTerritorioEspanol (.actividadMedianteEP true) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.actividadMedianteEP false) {} := by decide
example : ObtenidaEnTerritorioEspanol (.dividendo true) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.dividendo false) {} := by decide
example : ObtenidaEnTerritorioEspanol (.canon false true) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.canon false false) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.interes false false) {} := by decide
example :
    ObtenidaEnTerritorioEspanol
      (.rendimientoDelTrabajo false true false false false false) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol
    (.rendimientoDelTrabajo false true false false true true) {} := by decide
example : ObtenidaEnTerritorioEspanol
    (.rendimientoDelTrabajo true false false false true true) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol
    (.instalacionDeMaquinariaPorElProveedor (euros 10000) (euros 100000)) {} := by decide
example : ObtenidaEnTerritorioEspanol
    (.instalacionDeMaquinariaPorElProveedor (euros 21000) (euros 100000)) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.prestacionDeServicios true 0) {} := by decide
example : ObtenidaEnTerritorioEspanol (.prestacionDeServicios true 4000) {} := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.dividendo true)
    { comisionDeMediacion := true } := by decide
example : ¬ ObtenidaEnTerritorioEspanol (.canon true true)
    { satisfechoPorEPEnElExtranjeroConCargoAEl := true, vinculadoConLaActividadDelEP := true } := by
  decide
example : ObtenidaEnTerritorioEspanol (.canon true true)
    { satisfechoPorEPEnElExtranjeroConCargoAEl := true } := by decide

/-- Una comisión de mediación en una compraventa internacional de mercancías no se obtiene en
territorio español ([TRLIRNR 13.2.a]), aunque la pague una entidad residente ([TRLIRNR
13.1.f).4.º]). -/
theorem comision_internacional_no_es_renta_espanola :
    ObtenidaEnTerritorioEspanol (.otroRendimientoDeCapitalMobiliario true false)
      { comisionDeMediacion := true } = False := by decide

/-- El importe exacto del 20 por ciento del precio de adquisición nunca excede de ese 20 por
ciento, de modo que la instalación o montaje de maquinaria extranjera por su proveedor no se
considera obtenida en España ([TRLIRNR 13.1.b).1.º]). -/
theorem instalacion_hasta_el_veinte_no_es_renta_espanola (precio : Centimos) :
    importeDeLaInstalacionNoExcedeDelVeinte (precio * 20 / 100) precio = true := by
  unfold importeDeLaInstalacionNoExcedeDelVeinte
  exact decide_eq_true (Nat.div_mul_le_self (precio * 20) 100)

/-- [TRLIRNR 13.3] Criterio de calificación de las rentas en función de su procedencia. -/
inductive CriterioDeCalificacion where
  /-- El propio art. 13. -/
  | esteArticulo
  /-- En su defecto, los criterios del texto refundido del IRPF. -/
  | lirpfSupletoria
  deriving Repr, DecidableEq

/-- [TRLIRNR 13.3] Para calificar los conceptos de renta en función de su procedencia se atiende a lo dispuesto
en el art. 13 y, en su defecto, a los criterios del texto refundido del IRPF. -/
def criterioDeCalificacion (reguladaEnEsteArticulo : Bool) : CriterioDeCalificacion :=
  if reguladaEnEsteArticulo then .esteArticulo else .lirpfSupletoria

example : criterioDeCalificacion true = CriterioDeCalificacion.esteArticulo := by decide
example : criterioDeCalificacion false = CriterioDeCalificacion.lirpfSupletoria := by decide

/-- Una renta que el art. 13 no contempla se califica con los criterios supletorios del texto refundido del
IRPF ([TRLIRNR 13.3]). -/
theorem renta_no_contemplada_va_al_irpf :
    criterioDeCalificacion false = .lirpfSupletoria := by decide

/-- La parte de la prestación de servicios que se considera obtenida en España nunca supera el total
([TRLIRNR 13.1.b).2.º]). -/
theorem parteObtenidaEnTerritorio_le_cien (r : Renta) : parteObtenidaEnTerritorio r ≤ 10000 := by
  cases r with
  | prestacionDeServicios u p =>
    show (if 10000 < p then (10000 : Nat) else p) ≤ 10000
    by_cases h : 10000 < p
    · rw [ite_eq_left h]
      exact Nat.le_refl 10000
    · rw [ite_eq_right h]
      exact Nat.not_lt.mp h
  | _ => exact Nat.le_refl 10000

/-! ## Artículo 14: rentas exentas -/

/-- [TRLIRNR 14.1.h] Participación mínima en el capital de la sociedad filial: 5 por ciento. -/
def participacionMinimaMatrizFilial : PuntosBasicos := 500

/-- [TRLIRNR 14.1.m].4.º] Participación mínima entre sociedades asociadas: 25 por ciento. -/
def participacionMinimaSociedadesAsociadas : PuntosBasicos := 2500

/-- [TRLIRNR 14.1.g)] Grado de utilización de la aeronave en trayectos internacionales que amplía la
exención, conforme al párrafo segundo de la letra g): más del 50 por ciento de la distancia total recorrida
en los vuelos efectuados por todas las aeronaves utilizadas por la compañía arrendataria. -/
def utilizacionInternacionalQueAmpliaLaExencion : PuntosBasicos := 5000

/-- Clases de renta del art. 14.1.

[TRLIRNR 14.1.j] La letra j) está suprimida por el art. 2.2 de la Ley 26/2014, de 27 de noviembre, y por eso
no tiene constructor: no hay renta exenta que formalizar en esa letra. El art. 14.2 la sigue mencionando. -/
inductive ClaseExenta where
  /-- [TRLIRNR 14.1.a] Rentas del art. 7 del texto refundido del IRPF. -/
  | rentaDelArt7LIRPF
  /-- [TRLIRNR 14.1.a] Rendimientos del trabajo en especie del art. 42.3 del texto refundido del
  IRPF. -/
  | trabajoEnEspecieDelArt423LIRPF
  /-- [TRLIRNR 14.1.a] Prestación por razón de necesidad de los españoles residentes en el exterior
  y retornados (Real Decreto 8/2008). -/
  | prestacionPorRazonDeNecesidad
  /-- [TRLIRNR 14.1.b] Becas y otras cantidades satisfechas por las Administraciones públicas en
  virtud de convenios de cooperación o del plan anual de cooperación internacional. -/
  | becaDeAdministracionPublica
  /-- [TRLIRNR 14.1.c] Intereses y demás rendimientos de la cesión a terceros de capitales propios
  del art. 25.2 del texto refundido del IRPF. -/
  | interesesDelArt252LIRPF
  /-- [TRLIRNR 14.1.c] Ganancias patrimoniales derivadas de bienes muebles. -/
  | gananciaDeBienMueble
  /-- [TRLIRNR 14.1.d] Rendimientos derivados de la Deuda Pública. -/
  | deudaPublica
  /-- [TRLIRNR 14.1.e] Rentas derivadas de valores emitidos en España por personas físicas o
  entidades no residentes. -/
  | valoresEmitidosEnEspana
  /-- [TRLIRNR 14.1.f] Rendimientos de las cuentas de no residentes. -/
  | cuentaDeNoResidentes
  /-- [TRLIRNR 14.1.g] Arrendamiento, cesión o transmisión de contenedores, buques y aeronaves a
  casco desnudo utilizados en la navegación marítima o aérea internacional. -/
  | contenedoresBuquesYAeronavesACascoDesnudo
  /-- [TRLIRNR 14.1.h] Beneficios distribuidos por sociedades filiales residentes a sus matrices
  residentes en otro Estado miembro de la Unión Europea o del Espacio Económico Europeo. -/
  | dividendoMatrizFilial
  /-- [TRLIRNR 14.1.i] Rentas de transmisiones de valores o reembolsos de participaciones en fondos
  de inversión realizados en mercados secundarios oficiales españoles. -/
  | transmisionEnMercadoSecundarioOficial
  /-- [TRLIRNR 14.1.k] Dividendos y participaciones en beneficios obtenidos por fondos de pensiones
  equivalentes. -/
  | dividendoDeFondoDePensiones
  /-- [TRLIRNR 14.1.l] Dividendos y participaciones en beneficios obtenidos por instituciones de
  inversión colectiva de la Directiva 2009/65/CE. -/
  | dividendoDeInstitucionDeInversionColectiva
  /-- [TRLIRNR 14.1.m] Cánones o regalías satisfechos entre sociedades asociadas de Estados
  miembros de la Unión Europea. -/
  | canonesEntreSociedadesAsociadas
  /-- Renta no comprendida en el art. 14.1. -/
  | otra
  deriving Repr, DecidableEq

/-- Datos del art. 14 sobre la concurrencia de sus requisitos.

Simplificación: la letra a) remite a las rentas del art. 7 y a los rendimientos del trabajo en
especie del art. 42.3 del texto refundido del IRPF, que no se reformalizan aquí: se modelan como
datos de la clase de renta, no como requisitos que este módulo compruebe.
Caso: una indemnización por responsabilidad patrimonial del Estado a un no residente, exenta por el
art. 7 LIRPF, entra por la letra a) con el dato `rentaDelArt7LIRPF`; el módulo no vuelve a probar que
sea una indemnización.
Fuente: TRLIRNR art. 14.1.a) y LIRPF (BOE-A-2006-20764) arts. 7 y 42.3. -/
structure DatosExencion where
  /-- Clase de renta. -/
  clase : ClaseExenta := .otra
  /-- El perceptor es persona física. -/
  perceptorPersonaFisica : Bool := false
  /-- La renta se obtiene sin mediación de establecimiento permanente. -/
  sinEstablecimientoPermanente : Bool := true
  /-- Estado de residencia del perceptor. -/
  estado : Estado := {}
  /-- [TRLIRNR 14.2] La renta se obtiene a través de un país o territorio que es paraíso fiscal. -/
  aTravesDeParaisoFiscal : Bool := false
  /-- [TRLIRNR 14.2] La sociedad matriz tiene su residencia, o el establecimiento permanente está
  situado, en un paraíso fiscal. -/
  matrizOEstablecimientoEnParaisoFiscal : Bool := false
  /-- [TRLIRNR 14.1.c] El activo de la entidad consiste principalmente, directa o indirectamente, en
  bienes inmuebles situados en territorio español. -/
  activoPrincipalmenteInmueblesEspanoles : Bool := false
  /-- [TRLIRNR 14.1.c] La persona física participó, directa o indirectamente, en al menos el 25 por
  ciento del capital o patrimonio de la entidad en los 12 meses precedentes. -/
  participoAlMenosElVeinticincoPorCiento : Bool := false
  /-- [TRLIRNR 14.1.c] La transmisión cumple los requisitos del art. 21 del texto refundido del
  Impuesto sobre Sociedades (hoy art. 21 de la Ley 27/2014). -/
  cumpleRequisitosDelArt21LIS : Bool := false
  /-- [TRLIRNR 14.1.e] Los valores están emitidos en España por personas físicas o entidades no
  residentes. -/
  valoresEmitidosPorNoResidente : Bool := true
  /-- [TRLIRNR 14.1.e] El titular de los valores es un establecimiento permanente en territorio
  español. -/
  titularEsEstablecimientoPermanenteEnEspana : Bool := false
  /-- [TRLIRNR 14.1.f] El pago se realiza a un establecimiento permanente situado en territorio
  español. -/
  pagoAEstablecimientoPermanenteEnEspana : Bool := false
  /-- [TRLIRNR 14.1.g] El arrendamiento o cesión es a casco desnudo. -/
  aCascoDesnudo : Bool := true
  /-- [TRLIRNR 14.1.g] El contenedor, buque o aeronave se utiliza en la navegación marítima o aérea
  internacional. -/
  utilizadoEnNavegacionInternacional : Bool := true
  /-- [TRLIRNR 14.1.g] El bien es una aeronave. -/
  esAeronave : Bool := false
  /-- [TRLIRNR 14.1.g] Grado de utilización de la aeronave en trayectos internacionales, en puntos
  básicos de la distancia total recorrida. -/
  utilizacionInternacionalDeLaAeronave : PuntosBasicos := 0
  /-- [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] Ambas sociedades están sujetas y no exentas a alguno de los
  tributos del art. 2.c) de la Directiva 2011/96/UE. -/
  sujetasYNoExentas : Bool := false
  /-- [TRLIRNR 14.1.h].2.º] La distribución del beneficio es consecuencia de la liquidación de la
  sociedad filial. -/
  esConsecuenciaDeLaLiquidacionDeLaFilial : Bool := false
  /-- [TRLIRNR 14.1.h].3.º] [TRLIRNR 14.1.m].2.º] Ambas sociedades revisten una forma del anexo de
  la Directiva. -/
  formaDelAnexo : Bool := false
  /-- [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] Participación en el capital de la otra sociedad, directa o
  indirecta, en puntos básicos. -/
  participacion : PuntosBasicos := 0
  /-- [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] La participación se mantuvo de forma ininterrumpida durante
  el año anterior o se mantendrá el tiempo necesario para completarlo. -/
  mantenimientoDuranteUnAnio : Bool := false
  /-- [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] Cláusula antiabuso: la mayoría de los derechos de voto se
  posee, directa o indirectamente, por personas que no residen en Estados miembros de la Unión
  Europea ni en Estados del Espacio Económico Europeo con efectivo intercambio. -/
  mayoriaDeDerechosDeVotoFueraDeLaUEOEEE : Bool := false
  /-- [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] La constitución y operativa de la sociedad responde a
  motivos económicos válidos y razones empresariales sustantivas. -/
  motivosEconomicosValidos : Bool := false
  /-- [TRLIRNR 14.1.m].4.º] Las dos sociedades son asociadas: una posee al menos el 25 por ciento
  del capital de la otra, o una tercera posee al menos el 25 por ciento de cada una. -/
  sociedadesAsociadas : Bool := false
  /-- [TRLIRNR 14.1.m].3.º] Ambas sociedades son residentes fiscales en la Unión Europea y no se
  consideran residentes de un tercer Estado a efectos de un convenio. -/
  residentesFiscalesEnLaUEYNoDeUnTercerEstado : Bool := false
  /-- [TRLIRNR 14.1.m].5.º] Las cantidades son deducibles para el establecimiento permanente que
  satisface los rendimientos en el Estado en que está situado. -/
  deduciblesParaElEstablecimientoPermanente : Bool := true
  /-- [TRLIRNR 14.1.m].6.º] La sociedad que recibe los pagos lo hace en su propio beneficio y no
  como mera intermediaria o agente autorizado. -/
  recibeEnPropioBeneficio : Bool := false
  /-- [TRLIRNR 14.1.m] Los cánones los satisface una sociedad residente en España o un
  establecimiento permanente situado en éste. -/
  pagadorResidenteEnEspanaOEP : Bool := true
  /-- [TRLIRNR 14.1.b] La beca la satisface una Administración pública en virtud de un acuerdo o
  convenio internacional de cooperación cultural, educativa y científica, o del plan anual de
  cooperación internacional aprobado en Consejo de Ministros. -/
  becaPublicaPorConvenioOPlanAnualDeCooperacion : Bool := false
  /-- [TRLIRNR 14.1.i] La transmisión o el reembolso se realiza en un mercado secundario oficial de
  valores español. -/
  enMercadoSecundarioOficialEspanol : Bool := true
  /-- [TRLIRNR 14.1.k] El fondo de pensiones es equivalente a los regulados en el texto refundido de
  la Ley de Planes y Fondos de Pensiones. -/
  fondoDePensionesEquivalente : Bool := false
  /-- [TRLIRNR 14.1.l] La institución de inversión colectiva está regulada por la Directiva
  2009/65/CE. -/
  institucionDeInversionColectivaDeLaDirectiva : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 14.1.h] La exención de la letra h) exige una participación de, al menos, el 5 por
ciento en el capital de la filial. -/
def participacionSuficienteMatrizFilial (d : DatosExencion) : Bool :=
  participacionMinimaMatrizFilial ≤ d.participacion

/-- [TRLIRNR 14.1.m].4.º] La exención de cánones exige que las sociedades sean asociadas: el texto
exige una participación directa de, al menos, el 25 por ciento y que se mantenga el año anterior. -/
def participacionSuficienteSociedadesAsociadas (d : DatosExencion) : Bool :=
  d.sociedadesAsociadas && participacionMinimaSociedadesAsociadas ≤ d.participacion

/-- [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] Cláusula antiabuso: la exención se pierde cuando la mayoría de
los derechos de voto se posee por personas que no residen en la Unión Europea o en el Espacio
Económico Europeo, salvo que la constitución y operativa responda a motivos económicos válidos y
razones empresariales sustantivas. -/
def respetaLaClausulaAntiabuso (d : DatosExencion) : Bool :=
  !d.mayoriaDeDerechosDeVotoFueraDeLaUEOEEE || d.motivosEconomicosValidos

/-- [TRLIRNR 14.1.c] Exclusión de la exención de las ganancias de bienes muebles: no alcanza a las
ganancias de transmisiones de acciones, participaciones u otros derechos en una entidad cuando el
activo es principalmente inmobiliario en España, cuando la persona física participó al menos en el
25 por ciento en los 12 meses precedentes o cuando, tratándose de entidades, la transmisión no
cumple los requisitos del art. 21 del texto refundido del Impuesto sobre Sociedades. -/
def excluidaLaGananciaDeBienMueble (d : DatosExencion) : Bool :=
  d.activoPrincipalmenteInmueblesEspanoles ||
    (d.perceptorPersonaFisica && d.participoAlMenosElVeinticincoPorCiento) ||
    (!d.perceptorPersonaFisica && !d.cumpleRequisitosDelArt21LIS)

/-- [TRLIRNR 14.2] Las exenciones de las letras c) e i) —y la suprimida j)— no se aplican nunca a los
rendimientos y ganancias obtenidos a través de países o territorios que tengan la consideración de
paraíso fiscal, ni la de la letra h) cuando la matriz o el establecimiento permanente estén situados
en uno de ellos. -/
def excluidaPorElApartado2DelArt14 (d : DatosExencion) : Bool :=
  (d.aTravesDeParaisoFiscal &&
      (d.clase == ClaseExenta.interesesDelArt252LIRPF ||
        d.clase == ClaseExenta.gananciaDeBienMueble ||
        d.clase == ClaseExenta.transmisionEnMercadoSecundarioOficial)) ||
    (d.clase == ClaseExenta.dividendoMatrizFilial && d.matrizOEstablecimientoEnParaisoFiscal)

/-- [TRLIRNR 14.1.a] [TRLIRNR 14.1.b] [TRLIRNR 14.1.c] [TRLIRNR 14.1.d] [TRLIRNR 14.1.e]
[TRLIRNR 14.1.f] [TRLIRNR 14.1.g] [TRLIRNR 14.1.h] [TRLIRNR 14.1.i] [TRLIRNR 14.1.k]
[TRLIRNR 14.1.l] [TRLIRNR 14.1.m] [TRLIRNR 14.2] Rentas exentas: la renta está exenta cuando
concurren los requisitos de su letra y no la excluye el apartado 2.

Simplificación: en la letra c) se exige la obtención sin mediación de establecimiento permanente tanto para los
intereses como para las ganancias de bienes muebles, aunque el texto sólo lo dice expresamente de las ganancias;
la renta imputable a un establecimiento permanente tributa por el capítulo III ([TRLIRNR 15.1]) y no por esta
exención, de modo que la consecuencia jurídica es la misma.
Caso: los intereses que percibe la sucursal en España de un banco suizo no quedan exentos por la letra c), que
además exige residencia en otro Estado miembro de la Unión Europea o del Espacio Económico Europeo.
Fuente: TRLIRNR arts. 14.1.c) y 15.1 (BOE-A-2004-4527). -/
def exenta (d : DatosExencion) : Bool :=
  if excluidaPorElApartado2DelArt14 d then false
  else
    match d.clase with
    | .otra => false
    | .rentaDelArt7LIRPF => d.perceptorPersonaFisica
    | .trabajoEnEspecieDelArt423LIRPF => d.perceptorPersonaFisica
    | .prestacionPorRazonDeNecesidad => d.perceptorPersonaFisica
    | .becaDeAdministracionPublica =>
      d.perceptorPersonaFisica && d.becaPublicaPorConvenioOPlanAnualDeCooperacion
    | .interesesDelArt252LIRPF =>
      d.sinEstablecimientoPermanente && ResidenteUEOEEEConIntercambio d.estado
    | .gananciaDeBienMueble =>
      d.sinEstablecimientoPermanente && ResidenteUEOEEEConIntercambio d.estado &&
        !excluidaLaGananciaDeBienMueble d
    | .deudaPublica => d.sinEstablecimientoPermanente
    | .valoresEmitidosEnEspana =>
      d.sinEstablecimientoPermanente && d.valoresEmitidosPorNoResidente &&
        !d.titularEsEstablecimientoPermanenteEnEspana
    | .cuentaDeNoResidentes => !d.pagoAEstablecimientoPermanenteEnEspana
    | .contenedoresBuquesYAeronavesACascoDesnudo =>
      d.sinEstablecimientoPermanente && d.aCascoDesnudo &&
        (d.utilizadoEnNavegacionInternacional ||
          (d.esAeronave && utilizacionInternacionalQueAmpliaLaExencion <
            d.utilizacionInternacionalDeLaAeronave))
    | .dividendoMatrizFilial =>
      d.sinEstablecimientoPermanente && ResidenteUEOEEEConIntercambio d.estado &&
        d.sujetasYNoExentas && !d.esConsecuenciaDeLaLiquidacionDeLaFilial && d.formaDelAnexo &&
        participacionSuficienteMatrizFilial d && d.mantenimientoDuranteUnAnio &&
        respetaLaClausulaAntiabuso d
    | .transmisionEnMercadoSecundarioOficial =>
      d.sinEstablecimientoPermanente && d.enMercadoSecundarioOficialEspanol &&
        ResidenteConConvenioConClausula d.estado
    | .dividendoDeFondoDePensiones =>
      d.sinEstablecimientoPermanente && d.fondoDePensionesEquivalente &&
        ResidenteUEOEEEConIntercambio d.estado
    | .dividendoDeInstitucionDeInversionColectiva =>
      d.sinEstablecimientoPermanente && d.institucionDeInversionColectivaDeLaDirectiva &&
        ResidenteUEOEEEConIntercambio d.estado
    | .canonesEntreSociedadesAsociadas =>
      d.pagadorResidenteEnEspanaOEP && d.sujetasYNoExentas && d.formaDelAnexo &&
        d.residentesFiscalesEnLaUEYNoDeUnTercerEstado &&
        participacionSuficienteSociedadesAsociadas d && d.mantenimientoDuranteUnAnio &&
        d.deduciblesParaElEstablecimientoPermanente && d.recibeEnPropioBeneficio &&
        respetaLaClausulaAntiabuso d

/-- [TRLIRNR 14] Predicado de renta exenta. -/
def Exenta (d : DatosExencion) : Prop := exenta d = true

instance (d : DatosExencion) : Decidable (Exenta d) := by
  unfold Exenta
  infer_instance

/-- [TRLIRNR 14.1.h] Requisitos completos de la exención matriz-filial: una matriz alemana con el 5
por ciento del capital, mantenido el año anterior, sobre una filial española que no se liquida. -/
def matrizFilialAlemanaCompleta : DatosExencion where
  clase := .dividendoMatrizFilial
  estado := { zona := .unionEuropea }
  sujetasYNoExentas := true
  formaDelAnexo := true
  participacion := 500
  mantenimientoDuranteUnAnio := true

example : Exenta matrizFilialAlemanaCompleta := by decide
example : ¬ Exenta { matrizFilialAlemanaCompleta with participacion := 499 } := by decide
example : Exenta { matrizFilialAlemanaCompleta with participacion := 10000 } := by decide
example : ¬ Exenta { matrizFilialAlemanaCompleta with mantenimientoDuranteUnAnio := false } := by
  decide
example : ¬ Exenta
    { matrizFilialAlemanaCompleta with esConsecuenciaDeLaLiquidacionDeLaFilial := true } := by
  decide
example : ¬ Exenta { matrizFilialAlemanaCompleta with sujetasYNoExentas := false } := by decide
example : ¬ Exenta { matrizFilialAlemanaCompleta with formaDelAnexo := false } := by decide
example : ¬ Exenta
    { matrizFilialAlemanaCompleta with mayoriaDeDerechosDeVotoFueraDeLaUEOEEE := true } := by
  decide
example :
    Exenta
      { matrizFilialAlemanaCompleta with
          mayoriaDeDerechosDeVotoFueraDeLaUEOEEE := true,
          motivosEconomicosValidos := true } := by
  decide
example : ¬ Exenta
    { matrizFilialAlemanaCompleta with matrizOEstablecimientoEnParaisoFiscal := true } := by decide

/-- La exención matriz-filial alcanza al Espacio Económico Europeo sólo con efectivo intercambio de
información ([TRLIRNR 14.1.h] párrafo final, [TRLIRNR 14.1.c] párrafo segundo). -/
example :
    Exenta
      { matrizFilialAlemanaCompleta with
        estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } := by decide
example : ¬ Exenta
    { matrizFilialAlemanaCompleta with estado := { zona := .espacioEconomicoEuropeo } } := by decide
example : ¬ Exenta
    { matrizFilialAlemanaCompleta with estado := { zona := .tercerEstado } } := by decide

/-- Los intereses percibidos por un residente en otro Estado miembro de la Unión Europea están
exentos del impuesto ([TRLIRNR 14.1.c]). -/
example : Exenta { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea } } := by
  decide
example : ¬ Exenta { clase := .interesesDelArt252LIRPF, estado := { zona := .tercerEstado } } := by
  decide
example : ¬ Exenta
    { clase := .interesesDelArt252LIRPF, estado := { zona := .espacioEconomicoEuropeo } } := by
  decide
example : Exenta
    { clase := .interesesDelArt252LIRPF,
      estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } := by decide
example : ¬ Exenta
    { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea },
      aTravesDeParaisoFiscal := true } := by decide

/-- Los rendimientos de la Deuda Pública están exentos, sin exigir residencia en la Unión Europea
([TRLIRNR 14.1.d]). -/
example : Exenta { clase := .deudaPublica } := by decide
example : ¬ Exenta { clase := .deudaPublica, sinEstablecimientoPermanente := false } := by decide

/-- Las rentas de valores emitidos en España por no residentes están exentas, pero no si el titular
es un establecimiento permanente en España ([TRLIRNR 14.1.e]). -/
example : Exenta { clase := .valoresEmitidosEnEspana } := by decide
example : ¬ Exenta
    { clase := .valoresEmitidosEnEspana, titularEsEstablecimientoPermanenteEnEspana := true } := by
  decide
example : ¬ Exenta
    { clase := .valoresEmitidosEnEspana, valoresEmitidosPorNoResidente := false } := by decide

/-- El arrendamiento de una aeronave a casco desnudo queda exento si el grado de utilización en
trayectos internacionales supera el 50 por ciento de la distancia total ([TRLIRNR 14.1.g]). -/
example : Exenta
    { clase := .contenedoresBuquesYAeronavesACascoDesnudo, esAeronave := true,
      utilizadoEnNavegacionInternacional := false,
      utilizacionInternacionalDeLaAeronave := 5001 } := by decide
example : ¬ Exenta
    { clase := .contenedoresBuquesYAeronavesACascoDesnudo, esAeronave := true,
      utilizadoEnNavegacionInternacional := false,
      utilizacionInternacionalDeLaAeronave := 5000 } := by decide
example : ¬ Exenta
    { clase := .contenedoresBuquesYAeronavesACascoDesnudo, aCascoDesnudo := false } := by decide

/-- El fondo de pensiones equivalente de otro Estado miembro está exento por sus dividendos
([TRLIRNR 14.1.k]). -/
example : Exenta
    { clase := .dividendoDeFondoDePensiones, fondoDePensionesEquivalente := true,
      estado := { zona := .unionEuropea } } := by decide
example : ¬ Exenta
    { clase := .dividendoDeFondoDePensiones, estado := { zona := .unionEuropea } } := by decide

/-- Los cánones entre sociedades asociadas exigen una participación directa de al menos el 25 por
ciento ([TRLIRNR 14.1.m].4.º). -/
def canonesAsociadasCompletos : DatosExencion where
  clase := .canonesEntreSociedadesAsociadas
  sociedadesAsociadas := true
  participacion := 2500
  mantenimientoDuranteUnAnio := true
  sujetasYNoExentas := true
  formaDelAnexo := true
  residentesFiscalesEnLaUEYNoDeUnTercerEstado := true
  recibeEnPropioBeneficio := true

example : Exenta canonesAsociadasCompletos := by decide
example : ¬ Exenta { canonesAsociadasCompletos with participacion := 2499 } := by decide
example : ¬ Exenta { canonesAsociadasCompletos with sociedadesAsociadas := false } := by decide
example : ¬ Exenta
    { canonesAsociadasCompletos with deduciblesParaElEstablecimientoPermanente := false } := by
  decide
example : ¬ Exenta { canonesAsociadasCompletos with recibeEnPropioBeneficio := false } := by decide

/-- En ningún caso la exención matriz-filial ampara una distribución acordada en la liquidación de la
filial ([TRLIRNR 14.1.h].2.º). -/
theorem liquidacion_excluye_matriz_filial (d : DatosExencion)
    (h : d.esConsecuenciaDeLaLiquidacionDeLaFilial = true) :
    exenta { d with clase := .dividendoMatrizFilial } = false := by
  cases d with
  | mk clase pf sinEP estado paraiso matriz inmuebles veinticinco lis valores titular pago casco
      navegacion aeronave utilizacion sujetas liquidacion forma participacion mantenimiento
      mayoria motivos asociadas residentes deducibles beneficio pagador beca mercado fondo
      institucion =>
    simp_all [exenta, excluidaPorElApartado2DelArt14, respetaLaClausulaAntiabuso,
      participacionSuficienteMatrizFilial, ResidenteUEOEEEConIntercambio]

/-- Una participación de 4,99 por ciento no alcanza el 5 por ciento de la letra h) ([TRLIRNR
14.1.h]). -/
theorem cuatro_coma_noventa_y_nueve_no_alcanza (d : DatosExencion)
    (h : d.participacion = 499) : participacionSuficienteMatrizFilial d = false := by
  cases d with
  | mk clase pf sinEP estado paraiso matriz inmuebles veinticinco lis valores titular pago casco
      navegacion aeronave utilizacion sujetas liquidacion forma participacion mantenimiento
      mayoria motivos asociados residentes deducibles beneficio pagador beca mercado fondo
      institucion =>
    simp_all [participacionSuficienteMatrizFilial, participacionMinimaMatrizFilial]

/-- La renta obtenida a través de un paraíso fiscal nunca está exenta por la letra c) ni por la letra
i) ([TRLIRNR 14.2]). -/
theorem paraiso_excluye_intereses (d : DatosExencion) (h : d.aTravesDeParaisoFiscal = true) :
    exenta { d with clase := .interesesDelArt252LIRPF } = false := by
  cases d with
  | mk clase pf sinEP estado paraiso matriz inmuebles veinticinco lis valores titular pago casco
      navegacion aeronave utilizacion sujetas liquidacion forma participacion mantenimiento
      mayoria motivos asociados residentes deducibles beneficio pagador beca mercado fondo
      institucion =>
    simp_all [exenta, excluidaPorElApartado2DelArt14]

/-- La exención de la letra c) para intereses no distingue entre personas físicas y entidades: basta
la residencia en otro Estado miembro ([TRLIRNR 14.1.c]). -/
theorem intereses_de_entidad_ue_exentos :
    exenta { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea } } = true := by
  decide

/-- [TRLIRNR 14.1.l] La exención de los dividendos de las instituciones de inversión colectiva no puede dar lugar
a una tributación inferior a la que habría resultado de aplicar a esas rentas el mismo tipo por el que tributan
en el Impuesto sobre Sociedades las instituciones de inversión colectiva residentes en España. -/
def cuotaMinimaDeLaInstitucionDeInversionColectiva (base : Centimos)
    (tipoDeLasInstitucionesDeInversionColectivaResidentes : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos base tipoDeLasInstitucionesDeInversionColectivaResidentes

example : cuotaMinimaDeLaInstitucionDeInversionColectiva (euros 10000) 100 = euros 100 := by decide

/-- La exención de la letra l) no puede reducir la tributación por debajo del tipo del Impuesto sobre Sociedades
de las instituciones de inversión colectiva residentes ([TRLIRNR 14.1.l]). -/
theorem suelo_de_la_inversion_colectiva (base : Centimos) :
    cuotaMinimaDeLaInstitucionDeInversionColectiva base 100 ≤ base :=
  aplicarPuntosBasicos_le_importe base 100 (by decide)

/-- [TRLIRNR 14.3] El Ministro de Economía y Hacienda puede declarar, a condición de reciprocidad, la
exención de los rendimientos de entidades de navegación marítima o aérea residentes en el extranjero
cuyos buques o aeronaves toquen territorio español, aunque tengan en éste consignatarios o agentes. -/
def exencionReciprocaDeNavegacion (declaradaPorElMinistro : Bool) : Bool := declaradaPorElMinistro

example : exencionReciprocaDeNavegacion true = true := by decide
example : exencionReciprocaDeNavegacion false = false := by decide

/-- La exención del art. 14.3 no es automática: exige declaración ministerial y reciprocidad
([TRLIRNR 14.3]). -/
theorem exencion_de_navegacion_requiere_declaracion :
    exencionReciprocaDeNavegacion false = false := by decide

/-! ## Capítulo III: rentas obtenidas mediante establecimiento permanente (arts. 15 a 23) -/

/-- Parte positiva de un saldo en céntimos ([TRLIRNR 15.1]: las rentas sin establecimiento
permanente no admiten compensación entre sí). -/
def partePositiva (s : Saldo) : Centimos := s.toNat

/-- [TRLIRNR 15.1] Con establecimiento permanente se tributa por la totalidad de la renta imputable a
él, cualquiera que sea el lugar de su obtención: las rentas se suman con signo y las pérdidas
compensan. -/
def baseImponibleConEP (rentasImputables : List Saldo) : Saldo :=
  rentasImputables.foldl (· + ·) 0

/-- [TRLIRNR 15.1] Sin establecimiento permanente se tributa de forma separada por cada devengo, sin
que sea posible compensación alguna entre ellos: las pérdidas de un devengo no restan de otro. -/
def baseImponibleSinEP (rentas : List Saldo) : Centimos :=
  sumaCentimos (rentas.map partePositiva)

example : baseImponibleConEP [100, -40] = 60 := by decide
example : baseImponibleSinEP [100, -40] = 100 := by decide
example : baseImponibleSinEP [100] = 100 := by decide

/-- Sin establecimiento permanente la pérdida de una operación no reduce la base de otra ([TRLIRNR
15.1]): «sin que sea posible compensación alguna entre aquéllas». -/
theorem sin_ep_no_compensa (ganancia perdida : Centimos) :
    baseImponibleSinEP [(ganancia : Saldo), -(perdida : Saldo)] = ganancia := by
  unfold baseImponibleSinEP partePositiva
  simp [sumaCentimos]

/-- Con establecimiento permanente las pérdidas sí compensan dentro del mismo establecimiento
([TRLIRNR 15.1]): el titular de un hotel en España con pérdidas de explotación no tributa por el
beneficio aislado de una de sus plantas. -/
theorem con_ep_si_compensa (ganancia perdida : Centimos) (h : perdida ≤ ganancia) :
    baseImponibleConEP [(ganancia : Saldo), -(perdida : Saldo)] =
      ((ganancia - perdida : Centimos) : Saldo) := by
  unfold baseImponibleConEP
  simp only [List.foldl, Int.zero_add]
  rw [Int.natCast_sub h, Int.sub_eq_add_neg]

/-- Clases de vinculación del art. 15.2. -/
inductive ClaseDeVinculo where
  /-- Personas o entidades vinculadas del art. 16.3 del texto refundido del Impuesto sobre
  Sociedades. -/
  | personasDelArt163LIS
  /-- La casa central del establecimiento permanente. -/
  | casaCentral
  /-- Otro establecimiento permanente de la misma casa central. -/
  | otroEPDeLaMismaCasaCentral
  /-- Persona o entidad vinculada a la casa central o a sus establecimientos permanentes. -/
  | vinculadaALaCasaCentral
  /-- Tercero independiente. -/
  | terceroIndependiente
  deriving Repr, DecidableEq

/-- [TRLIRNR 15.2] Existe vinculación entre el establecimiento permanente y su casa central, los demás
establecimientos permanentes de ésta y las personas o entidades vinculadas a la casa central o a sus
establecimientos, estén donde estén; y, fuera de ese caso, en los supuestos del art. 16.3 del texto
refundido del Impuesto sobre Sociedades. -/
def esVinculada : ClaseDeVinculo → Bool
  | .terceroIndependiente => false
  | _ => true

example : esVinculada .casaCentral = true := by decide
example : esVinculada .terceroIndependiente = false := by decide

/-- [TRLIRNR 15.2] El establecimiento permanente puede solicitar a la Administración que determine la
valoración de los gastos de dirección y generales de administración deducibles, conforme al art. 16.7
del texto refundido del Impuesto sobre Sociedades. -/
def puedeSolicitarValoracionDeGastosDeDireccion : Bool := true

theorem vinculacion_con_la_casa_central : esVinculada .casaCentral = true := by decide

/-- Conceptos que componen la renta imputable al establecimiento permanente ([TRLIRNR 16.1]). -/
inductive ConceptoImputable where
  /-- Rendimientos de las actividades o explotaciones económicas del establecimiento. -/
  | rendimientosDeLaActividad
  /-- Rendimientos derivados de elementos patrimoniales afectos. -/
  | rendimientosDeElementosAfectos
  /-- Ganancias o pérdidas patrimoniales derivadas de elementos patrimoniales afectos. -/
  | gananciasOPerdidasDeElementosAfectos
  deriving Repr, DecidableEq

/-- [TRLIRNR 16.1] Los tres conceptos componen la renta imputable al establecimiento permanente. -/
def componeLaRentaImputable : ConceptoImputable → Bool
  | _ => true

example : componeLaRentaImputable .gananciasOPerdidasDeElementosAfectos = true := by decide

/-- [TRLIRNR 16.1] Un elemento patrimonial está afecto al establecimiento permanente cuando está
vinculado funcionalmente al desarrollo de su actividad. Los activos representativos de la
participación en fondos propios de una entidad sólo se consideran afectos cuando el establecimiento es
una sucursal registrada en el Registro Mercantil y se cumplen los requisitos reglamentarios. -/
def esElementoAfecto (vinculadoFuncionalmente : Bool) (fondosPropios : Bool)
    (sucursalRegistradaEnElRegistroMercantil : Bool) (requisitosReglamentarios : Bool) : Bool :=
  vinculadoFuncionalmente &&
    (!fondosPropios || (sucursalRegistradaEnElRegistroMercantil && requisitosReglamentarios))

example : esElementoAfecto true false false false = true := by decide
example : esElementoAfecto true true false false = false := by decide
example : esElementoAfecto true true true true = true := by decide
example : esElementoAfecto false true true true = false := by decide

/-- [TRLIRNR 16.1] Siguen considerándose afectos los elementos transmitidos dentro de los tres períodos
impositivos siguientes al de la desafectación. -/
def afectoTrasLaDesafectacion (periodosTranscurridos : Nat) : Bool :=
  periodosTranscurridos ≤ 3

example : afectoTrasLaDesafectacion 1 = true := by decide
example : afectoTrasLaDesafectacion 3 = true := by decide
example : afectoTrasLaDesafectacion 4 = false := by decide

/-- Un bien desafectado deja de estar afecto en el cuarto período impositivo ([TRLIRNR 16.1]). -/
theorem desafectacion_caduca_en_el_cuarto_periodo :
    afectoTrasLaDesafectacion 4 = false := by decide

/-- Clase de bien previamente importado que se reexporta ([TRLIRNR 16.2]). -/
inductive ClaseDeBienReexportado where
  /-- Elemento de inmovilizado importado temporalmente. -/
  | inmovilizadoImportadoTemporalmente
  /-- Elemento de inmovilizado adquirido para su utilización en las actividades del establecimiento
  permanente. -/
  | inmovilizadoAdquiridoParaElEstablecimiento
  /-- Elemento que tiene la consideración de existencias. -/
  | existencias
  deriving Repr, DecidableEq

/-- Efecto de la reexportación ([TRLIRNR 16.2]). -/
inductive EfectoDeLaReexportacion where
  /-- No se ha producido alteración patrimonial. -/
  | sinAlteracionPatrimonial
  /-- Se ha producido alteración patrimonial. -/
  | alteracionPatrimonial
  /-- Se ha producido rendimiento positivo o negativo de la actividad. -/
  | rendimientoDeLaActividad
  deriving Repr, DecidableEq

/-- [TRLIRNR 16.2] En la reexportación de bienes previamente importados por el mismo contribuyente: no
hay alteración patrimonial en el inmovilizado importado temporalmente, sí en el inmovilizado adquirido
para el establecimiento permanente y hay rendimiento de actividad si son existencias. -/
def efectoDeLaReexportacion : ClaseDeBienReexportado → EfectoDeLaReexportacion
  | .inmovilizadoImportadoTemporalmente => .sinAlteracionPatrimonial
  | .inmovilizadoAdquiridoParaElEstablecimiento => .alteracionPatrimonial
  | .existencias => .rendimientoDeLaActividad

example : efectoDeLaReexportacion .existencias = .rendimientoDeLaActividad := by decide
example : efectoDeLaReexportacion .inmovilizadoImportadoTemporalmente =
    .sinAlteracionPatrimonial := by decide

/-- [TRLIRNR 17.1] Hay establecimientos permanentes distintos cuando los centros de actividad realizan
actividades claramente diferenciables y su gestión se lleva de modo separado; en tal caso se gravan
separadamente. -/
def sonEstablecimientosDistintos (actividadesClaramenteDiferenciables : Bool)
    (gestionSeparada : Bool) : Bool :=
  actividadesClaramenteDiferenciables && gestionSeparada

/-- [TRLIRNR 17.2] En ningún caso es posible la compensación de rentas entre establecimientos
permanentes distintos. -/
def seCompensanRentasEntreEstablecimientos : Bool := false

/-- [TRLIRNR 17.2] Base imponible de cada establecimiento permanente distinto: su renta se grava por separado y
las pérdidas de uno no restan de las ganancias del otro. -/
def baseImponiblePorEstablecimiento (rentaDelEstablecimiento : Saldo) : Centimos :=
  partePositiva rentaDelEstablecimiento

example : sonEstablecimientosDistintos true true = true := by decide
example : sonEstablecimientosDistintos true false = false := by decide
example : seCompensanRentasEntreEstablecimientos = false := by decide

/-- Las pérdidas de un establecimiento permanente no compensan las ganancias de otro distinto: el primero
tributa por cero y el segundo por su ganancia íntegra ([TRLIRNR 17.2]). -/
theorem no_compensacion_entre_establecimientos (ganancia perdida : Centimos) :
    baseImponiblePorEstablecimiento (-(perdida : Saldo)) +
        baseImponiblePorEstablecimiento (ganancia : Saldo) = ganancia := by
  unfold baseImponiblePorEstablecimiento partePositiva
  simp

/-- Clase de pago del establecimiento permanente a la casa central ([TRLIRNR 18.1.a]). -/
inductive ClaseDePagoALaCasaCentral where
  /-- Cánones. -/
  | canones
  /-- Intereses. -/
  | intereses
  /-- Comisiones. -/
  | comisiones
  /-- Servicios de asistencia técnica. -/
  | serviciosDeAsistenciaTecnica
  /-- Uso o cesión de bienes o derechos. -/
  | usoOCesionDeBienesODerechos
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.1.a] No son deducibles los pagos del establecimiento permanente a la casa central o a
otro de sus establecimientos permanentes por cánones, intereses, comisiones, asistencia técnica o uso o
cesión de bienes o derechos. Sí son deducibles los intereses que los establecimientos permanentes de
bancos extranjeros abonan a su casa central o a otros establecimientos para realizar su actividad. -/
def deduciblePagoALaCasaCentral (clase : ClaseDePagoALaCasaCentral)
    (esEPDeBancoExtranjero : Bool) : Bool :=
  esEPDeBancoExtranjero && clase == ClaseDePagoALaCasaCentral.intereses

example : deduciblePagoALaCasaCentral .canones false = false := by decide
example : deduciblePagoALaCasaCentral .intereses false = false := by decide
example : deduciblePagoALaCasaCentral .intereses true = true := by decide
example : deduciblePagoALaCasaCentral .comisiones true = false := by decide

/-- Los cánones pagados a la casa central nunca son deducibles, ni siquiera para el establecimiento
permanente de un banco extranjero ([TRLIRNR 18.1.a]): la excepción alcanza sólo a los intereses. -/
theorem canones_a_la_casa_central_nunca_deducibles (banco : Bool) :
    deduciblePagoALaCasaCentral .canones banco = false := by
  cases banco <;> decide

/-- Datos de los gastos de dirección y generales de administración imputables al establecimiento
permanente ([TRLIRNR 18.1.b]). -/
structure DatosGastosDeDireccion where
  /-- Los gastos están reflejados en los estados contables del establecimiento permanente. -/
  reflejadosEnLosEstadosContables : Bool := false
  /-- Se presenta memoria informativa con la declaración con los importes, criterios y módulos de
  reparto. -/
  memoriaInformativaConImportesCriteriosYModulos : Bool := false
  /-- Los criterios de imputación adoptados son racionales y continuos. -/
  criteriosRacionalesYContinuos : Bool := false
  /-- Parte razonable de los gastos que corresponde al establecimiento, en céntimos. -/
  parteRazonable : Centimos := 0
  /-- Importe imputado por el contribuyente, en céntimos. -/
  importeImputado : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.1.b] Son deducibles los gastos de dirección y generales de administración en su parte
razonable, si están reflejados en los estados contables, constan en memoria informativa con sus
importes, criterios y módulos de reparto, y los criterios son racionales y continuos. -/
def procedeLaDeduccionDeGastosDeDireccion (d : DatosGastosDeDireccion) : Bool :=
  d.reflejadosEnLosEstadosContables && d.memoriaInformativaConImportesCriteriosYModulos &&
    d.criteriosRacionalesYContinuos

/-- [TRLIRNR 18.1.b] Importe deducible: la parte razonable imputada, y nada si falta algún requisito. -/
def gastosDeDireccionDeducibles (d : DatosGastosDeDireccion) : Centimos :=
  if procedeLaDeduccionDeGastosDeDireccion d then minCentimos d.importeImputado d.parteRazonable
  else 0

/-- Criterios de reparto de los gastos de dirección ([TRLIRNR 18.1.b]). -/
inductive CriterioDeReparto where
  /-- Utilización de factores por el establecimiento permanente y coste total de dichos factores. -/
  | factoresYSuCosteTotal
  /-- Cifra de negocios. -/
  | cifraDeNegocios
  /-- Costes y gastos directos. -/
  | costesYGastosDirectos
  /-- Inversión media en elementos de inmovilizado material afecto. -/
  | inversionMediaEnInmovilizadoMaterial
  /-- Inversión media total en elementos afectos. -/
  | inversionMediaTotal
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.1.b] El criterio de la utilización de factores y su coste total es el preferente; los
demás sólo proceden cuando no sea posible aplicar aquél. -/
def esCriterioPreferente : CriterioDeReparto → Bool
  | .factoresYSuCosteTotal => true
  | _ => false

example : esCriterioPreferente .factoresYSuCosteTotal = true := by decide
example : esCriterioPreferente .cifraDeNegocios = false := by decide

/-- Sin los tres requisitos del art. 18.1.b) no se deduce ningún gasto de dirección, aunque el importe
imputado sea razonable ([TRLIRNR 18.1.b]). -/
theorem sin_memoria_no_hay_deduccion (d : DatosGastosDeDireccion)
    (h : d.memoriaInformativaConImportesCriteriosYModulos = false) :
    gastosDeDireccionDeducibles d = 0 := by
  cases d with
  | mk estados memoria criterios razonable imputado =>
    simp_all [gastosDeDireccionDeducibles, procedeLaDeduccionDeGastosDeDireccion]

/-- [TRLIRNR 18.1.c] En ningún caso son imputables las cantidades correspondientes al coste de los
capitales propios de la entidad afectos al establecimiento permanente. -/
def imputableElCosteDeLosCapitalesPropios : Bool := false

theorem coste_de_capitales_propios_no_se_imputa :
    imputableElCosteDeLosCapitalesPropios = false := by decide

/-- [TRLIRNR 18.2] El establecimiento permanente compensa sus bases imponibles negativas de acuerdo con
el art. 25 del texto refundido del Impuesto sobre Sociedades. -/
def baseTrasCompensarBasesNegativas (basePositiva baseNegativa : Centimos) : Centimos :=
  restarTruncado basePositiva baseNegativa

example : baseTrasCompensarBasesNegativas (euros 1000) (euros 300) = euros 700 := by decide
example : baseTrasCompensarBasesNegativas (euros 300) (euros 1000) = 0 := by decide

/-- La compensación de bases negativas nunca deja la base por debajo de cero ([TRLIRNR 18.2]). -/
theorem base_negativa_no_altera_el_signo (base baseNegativa : Centimos) :
    baseTrasCompensarBasesNegativas base baseNegativa ≤ base :=
  Nat.sub_le base baseNegativa

/-- Datos del régimen de ciclo mercantil incompleto ([TRLIRNR 18.3]). -/
structure DatosCicloIncompleto where
  /-- Las operaciones en España no cierran un ciclo mercantil completo determinante de ingresos. -/
  noCierraCicloMercantilCompleto : Bool := true
  /-- No hay contraprestación distinta de la cobertura de los gastos originados. -/
  sinContraprestacionDistintaDeLaCoberturaDeGastos : Bool := true
  /-- No se destina la totalidad o parte de los productos o servicios a terceros distintos del propio
  contribuyente. -/
  productosNoDestinadosATerceros : Bool := true
  /-- Porcentaje que señale el Ministro de Economía y Hacienda sobre los gastos, en puntos básicos. -/
  porcentajeDelMinistro : PuntosBasicos := 0
  /-- Total de los gastos incurridos, por su cuantía íntegra. -/
  gastos : Centimos := 0
  /-- Ingresos de carácter accesorio que no constituyen el objeto empresarial. -/
  ingresosAccesorios : Centimos := 0
  /-- Ganancias y pérdidas de los elementos patrimoniales afectos. -/
  gananciasOPerdidasDeElementosAfectos : Saldo := 0
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.3] Aplica el régimen subsidiario del ciclo mercantil incompleto cuando las operaciones
en España no cierran un ciclo completo, no hay contraprestación distinta de la cobertura de gastos y no
se destinan productos o servicios a terceros. -/
def aplicaElCicloIncompleto (d : DatosCicloIncompleto) : Bool :=
  d.noCierraCicloMercantilCompleto && d.sinContraprestacionDistintaDeLaCoberturaDeGastos &&
    d.productosNoDestinadosATerceros

/-- [TRLIRNR 18.3.b).1.ª] Base imponible: el porcentaje ministerial sobre el total de los gastos
computados íntegramente, más la cuantía íntegra de los ingresos accesorios y de las ganancias y
pérdidas de los elementos afectos. -/
def baseImponibleCicloIncompleto (d : DatosCicloIncompleto) : Saldo :=
  (aplicarPuntosBasicos d.gastos d.porcentajeDelMinistro : Saldo) + (d.ingresosAccesorios : Saldo) +
    d.gananciasOPerdidasDeElementosAfectos

example : baseImponibleCicloIncompleto
    { porcentajeDelMinistro := 1000, gastos := euros 100000 } = (euros 10000 : Saldo) := by decide
example : baseImponibleCicloIncompleto
    { porcentajeDelMinistro := 1000, gastos := euros 100000, ingresosAccesorios := euros 500 } =
      (euros 10500 : Saldo) := by decide
example : baseImponibleCicloIncompleto
    { porcentajeDelMinistro := 1000, gastos := euros 100000,
      gananciasOPerdidasDeElementosAfectos := -(euros 2000 : Saldo) } = (euros 8000 : Saldo) := by
  decide

/-- [TRLIRNR 18.3.b).2.ª] La cuota íntegra se determina aplicando el tipo de gravamen general, sin las
deducciones y bonificaciones del régimen general. -/
def cuotaIntegraCicloIncompleto (base : Saldo) (tipoGeneral : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos (partePositiva base) tipoGeneral

example : cuotaIntegraCicloIncompleto (euros 10000) 2500 = euros 2500 := by decide
example : cuotaIntegraCicloIncompleto (-(euros 10000)) 2500 = 0 := by decide

/-- Régimen de tributación del establecimiento permanente ([TRLIRNR 18.4]). -/
inductive RegimenDelEP where
  /-- Régimen de las rentas obtenidas en territorio español sin mediación de establecimiento
  permanente (arts. 24.2 y 25), del art. 18.4.a). -/
  | rentasSinEstablecimientoPermanente
  /-- Régimen general de los establecimientos permanentes. -/
  | regimenGeneral
  deriving Repr, DecidableEq

/-- Datos del art. 18.4 sobre el régimen aplicable. -/
structure Datos184 where
  /-- La actividad en España consiste en obras de construcción, instalación o montaje de duración
  superior a seis meses. -/
  obraDeMasDeSeisMeses : Bool := false
  /-- La actividad es de temporada o estacional. -/
  actividadDeTemporadaOEstacional : Bool := false
  /-- La actividad es de exploración de recursos naturales. -/
  actividadDeExploracionDeRecursosNaturales : Bool := false
  /-- El establecimiento dispone de contabilidad separada de las rentas obtenidas en España. -/
  disponeDeContabilidadSeparada : Bool := true
  /-- El contribuyente opta por el régimen general. -/
  optaPorElRegimenGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.4] Las obras de construcción, instalación o montaje de más de seis meses, las
actividades de temporada o estacionales y las de exploración de recursos naturales tributan por el
régimen de las rentas sin establecimiento permanente, salvo que el contribuyente opte por el régimen
general. La opción no cabe cuando el establecimiento no dispone de contabilidad separada. -/
def regimenDeTributacion (d : Datos184) : RegimenDelEP :=
  if d.obraDeMasDeSeisMeses || d.actividadDeTemporadaOEstacional ||
      d.actividadDeExploracionDeRecursosNaturales then
    if d.optaPorElRegimenGeneral && d.disponeDeContabilidadSeparada then .regimenGeneral
    else .rentasSinEstablecimientoPermanente
  else .regimenGeneral

example : regimenDeTributacion { obraDeMasDeSeisMeses := true } =
    RegimenDelEP.rentasSinEstablecimientoPermanente := by decide
example : regimenDeTributacion
    { obraDeMasDeSeisMeses := true, optaPorElRegimenGeneral := true } =
      RegimenDelEP.regimenGeneral := by decide
example : regimenDeTributacion
    { obraDeMasDeSeisMeses := true, optaPorElRegimenGeneral := true,
      disponeDeContabilidadSeparada := false } =
      RegimenDelEP.rentasSinEstablecimientoPermanente := by decide
example : regimenDeTributacion { actividadDeTemporadaOEstacional := true } =
    RegimenDelEP.rentasSinEstablecimientoPermanente := by decide
example : regimenDeTributacion {} = RegimenDelEP.regimenGeneral := by decide

/-- Sin contabilidad separada la opción por el régimen general es inoperante: el art. 18.4.b) impone el
sistema de las rentas sin establecimiento permanente ([TRLIRNR 18.4.b]). -/
theorem sin_contabilidad_no_hay_opcion (d : Datos184)
    (h : d.disponeDeContabilidadSeparada = false) (hobra : d.obraDeMasDeSeisMeses = true) :
    regimenDeTributacion d = .rentasSinEstablecimientoPermanente := by
  cases d with
  | mk obra temporada exploracion contabilidad opta =>
    simp_all [regimenDeTributacion]

/-- [TRLIRNR 18.4.c] A los contribuyentes que siguen el sistema del art. 18.4.a) no les resultan
aplicables las reglas de los convenios para evitar la doble imposición previstas para las rentas
obtenidas sin establecimiento permanente. -/
def aplicanLasReglasDeLosConvenios : RegimenDelEP → Bool
  | .regimenGeneral => true
  | .rentasSinEstablecimientoPermanente => false

example : aplicanLasReglasDeLosConvenios .regimenGeneral = true := by decide
example : aplicanLasReglasDeLosConvenios .rentasSinEstablecimientoPermanente = false := by decide

/-- Causas de integración de la diferencia entre valor de mercado y valor fiscal ([TRLIRNR 18.5]). -/
inductive CausaDeIntegracion where
  /-- El establecimiento permanente situado en España cesa en su actividad. -/
  | ceseDeLaActividad
  /-- Los elementos afectos son transferidos al extranjero. -/
  | transferenciaAlExtranjero
  /-- El establecimiento permanente traslada su actividad al extranjero. -/
  | trasladoDeLaActividadAlExtranjero
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.5] En los tres supuestos se integra en la base imponible la diferencia entre el valor de
mercado y el valor fiscal de los elementos patrimoniales. -/
def seIntegraLaDiferenciaDeValor : CausaDeIntegracion → Bool
  | _ => true

/-- [TRLIRNR 18.5] Diferencia integrable: valor de mercado menos valor fiscal, con signo. -/
def diferenciaEntreValorDeMercadoYFiscal (valorDeMercado valorFiscal : Centimos) : Saldo :=
  (valorDeMercado : Saldo) - (valorFiscal : Saldo)

example : seIntegraLaDiferenciaDeValor .transferenciaAlExtranjero = true := by decide
example : diferenciaEntreValorDeMercadoYFiscal (euros 1000) (euros 600) = (euros 400 : Saldo) := by
  decide
example : diferenciaEntreValorDeMercadoYFiscal (euros 600) (euros 1000) = (-(euros 400) : Saldo) := by
  decide

/-- Datos de un gasto por operación interna con la casa central ([TRLIRNR 18.6]). -/
structure DatosGastoInterno where
  /-- La operación se realiza con la casa central o con alguno de sus establecimientos permanentes, o
  con una persona o entidad vinculada a ellos. -/
  conLaCasaCentralOConVinculadas : Bool := true
  /-- El gasto genera un ingreso en la otra parte. -/
  generaUnIngresoEnLaOtraParte : Bool := true
  /-- Es un gasto estimado por operaciones internas. -/
  esGastoEstimado : Bool := false
  /-- El gasto es además fiscalmente deducible en la casa central. -/
  tambienDeducibleEnLaCasaCentral : Bool := false
  /-- El establecimiento permanente de la casa central no es reconocido fiscalmente en su país. -/
  establecimientoNoReconocidoFiscalmente : Bool := false
  /-- El importe se compensa con ingresos que generan renta de doble inclusión. -/
  compensadoConIngresosQueGeneranDobleInclusion : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 18.6] [TRLIRNR 18.6.c)] [TRLIRNR 18.6.d)] No son fiscalmente deducibles los gastos por operaciones
internas que, por una diferencia fiscal en su atribución, no generen un ingreso; los gastos estimados que no
generen ingreso en la parte que no se compense con ingresos que generen renta de doble inclusión; los gastos que
sean también deducibles en la casa central en la parte no compensada; y los de un establecimiento permanente de
la casa central no reconocido fiscalmente en su país. -/
def gastoInternoNoDeducible (d : DatosGastoInterno) : Bool :=
  (d.conLaCasaCentralOConVinculadas && !d.generaUnIngresoEnLaOtraParte) ||
    (d.esGastoEstimado && !d.compensadoConIngresosQueGeneranDobleInclusion) ||
    (d.tambienDeducibleEnLaCasaCentral && !d.compensadoConIngresosQueGeneranDobleInclusion) ||
    d.establecimientoNoReconocidoFiscalmente

/-- [TRLIRNR 18.6.b) y c)] Los gastos no deducidos pueden deducirse en los períodos impositivos que
concluyan dentro de los tres años siguientes, en la medida en que se compensen con ingresos que generen
renta de doble inclusión. -/
def deducibleEnLosTresAniosSiguientes (aniosTranscurridos : Nat)
    (compensadoConIngresosQueGeneranDobleInclusion : Bool) : Bool :=
  aniosTranscurridos ≤ 3 && compensadoConIngresosQueGeneranDobleInclusion

example : gastoInternoNoDeducible { generaUnIngresoEnLaOtraParte := false } = true := by decide
example : gastoInternoNoDeducible {} = false := by decide
example : deducibleEnLosTresAniosSiguientes 3 true = true := by decide
example : deducibleEnLosTresAniosSiguientes 4 true = false := by decide

/-- [TRLIRNR 18.7.a)] Un ingreso genera renta de doble inclusión cuando está sometido a tributación con
arreglo a este texto refundido y a la legislación del otro país o territorio. -/
def ingresoGeneraRentaDeDobleInclusion (sometidoAquiYEnElOtroPais : Bool) : Bool :=
  sometidoAquiYEnElOtroPais

/-- [TRLIRNR 18.7.b).1.º] Hay vinculación del apartado 7 cuando una entidad ostenta, directa o
indirectamente, al menos el 25 por ciento de los derechos de voto o de los beneficios.

Los demás supuestos de la letra b) —la actuación conjunta sobre los derechos de voto o el capital ([TRLIRNR
18.7.b).2.º]) y la influencia significativa en la gestión ([TRLIRNR 18.7.b).3.º])— no se modelan por separado: son
criterios de control que la ley remite a la valoración de los hechos y que el módulo representa con este único
umbral cuantificado. -/
def vinculacionDelApartado7 (participacionEnDerechosDeVotoOBeneficios : PuntosBasicos) : Bool :=
  2500 ≤ participacionEnDerechosDeVotoOBeneficios

example : ingresoGeneraRentaDeDobleInclusion true = true := by decide
example : vinculacionDelApartado7 2500 = true := by decide
example : vinculacionDelApartado7 2499 = false := by decide

/-- [TRLIRNR 18.8] El pago de la deuda tributaria por la transferencia de elementos patrimoniales puede
fraccionarse en cinco partes anuales iguales cuando el destino es un Estado miembro de la Unión Europea
o del Espacio Económico Europeo con asistencia mutua en el cobro. -/
def numeroDeFraccionesDelArt188 : Nat := 5

/-- [TRLIRNR 18.8] Importe de cada fracción anual. -/
def fraccionAnual (deuda : Centimos) : Centimos := deuda / numeroDeFraccionesDelArt188

/-- [TRLIRNR 18.8] El fraccionamiento sólo se ofrece si el Estado de destino es miembro de la Unión
Europea o del Espacio Económico Europeo con asistencia mutua en el cobro. -/
def admiteFraccionamiento (estadoDeDestino : Estado) : Bool :=
  estadoDeDestino.zona == Zona.unionEuropea ||
    (estadoDeDestino.zona == Zona.espacioEconomicoEuropeo && estadoDeDestino.intercambioEfectivo)

/-- [TRLIRNR 18.8] Causas de pérdida de vigencia del fraccionamiento. -/
inductive CausaDePerdidaDeVigencia where
  /-- Transmisión de los elementos afectados a terceros. -/
  | transmisionATerceros
  /-- Traslado de los elementos a un tercer Estado distinto de los señalados. -/
  | trasladoDeLosElementos
  /-- Traslado de la actividad a un tercer Estado distinto de los señalados. -/
  | trasladoDeLaActividad
  /-- Liquidación o procedimiento de ejecución colectiva del contribuyente. -/
  | liquidacionOConcurso
  /-- Impago de la fracción. -/
  | impago
  deriving Repr, DecidableEq

example : fraccionAnual (euros 10000) = euros 2000 := by decide
example : numeroDeFraccionesDelArt188 = 5 := by decide
example : admiteFraccionamiento { zona := .unionEuropea } = true := by decide
example : admiteFraccionamiento { zona := .tercerEstado } = false := by decide

/-- Cada una de las cinco fracciones es una quinta parte de la deuda ([TRLIRNR 18.8]). -/
theorem cinco_fracciones_iguales (deuda : Centimos) :
    fraccionAnual (deuda * 5) = deuda := by
  unfold fraccionAnual numeroDeFraccionesDelArt188
  exact Nat.mul_div_cancel deuda (by decide : 0 < 5)

/-- [TRLIRNR 18.9] En la transferencia a España de elementos patrimoniales o de actividades que hayan
sido objeto de una imposición de salida en otro Estado miembro, el valor determinado por el Estado de
salida es el valor fiscal en España, salvo que no refleje el valor de mercado. -/
def valorFiscalTrasImposicionDeSalida (valorDelEstadoDeSalida valorDeMercado : Centimos)
    (reflejaElValorDeMercado : Bool) : Centimos :=
  if reflejaElValorDeMercado then valorDelEstadoDeSalida else valorDeMercado

example : valorFiscalTrasImposicionDeSalida (euros 1000) (euros 1200) true = euros 1000 := by decide
example : valorFiscalTrasImposicionDeSalida (euros 1000) (euros 1200) false = euros 1200 := by decide

/-- [TRLIRNR 18.10] No se integra la diferencia de valor de los elementos transferidos relacionados con
la financiación, la entrega de garantías o los requisitos prudenciales de capital o de gestión de
liquidez, siempre que se prevea que vuelvan a territorio español en el plazo máximo de un año. -/
def seExcluyeLaIntegracion (relacionadoConFinanciacionOGarantias : Bool)
    (retornoPrevistoEnUnAnio : Bool) : Bool :=
  relacionadoConFinanciacionOGarantias && retornoPrevistoEnUnAnio

example : seExcluyeLaIntegracion true true = true := by decide
example : seExcluyeLaIntegracion true false = false := by decide

/-- [TRLIRNR 19.1] A la base imponible del establecimiento permanente se le aplica el tipo de gravamen
que corresponda de entre los previstos en la normativa del Impuesto sobre Sociedades: el tipo general
del IRNR con establecimiento permanente es el del Impuesto sobre Sociedades, no el 24 por ciento de las
rentas sin establecimiento permanente. -/
def tipoDeGravamenDelEP (tipoGeneralDelImpuestoSobreSociedades : PuntosBasicos) : PuntosBasicos :=
  tipoGeneralDelImpuestoSobreSociedades

/-- [TRLIRNR 19.1] Cuota íntegra del establecimiento permanente. -/
def cuotaIntegraDelEP (base : Centimos)
    (tipoGeneralDelImpuestoSobreSociedades : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos base (tipoDeGravamenDelEP tipoGeneralDelImpuestoSobreSociedades)

/-- [TRLIRNR 19.2] Tipo de la imposición complementaria sobre las rentas transferidas al extranjero: 19
por ciento. -/
def tipoDeLaImposicionComplementaria : PuntosBasicos := 1900

/-- Datos de la imposición complementaria del art. 19.2. -/
structure DatosImposicionComplementaria where
  /-- Cuantías transferidas al extranjero con cargo a las rentas del establecimiento permanente,
  distintas de los pagos del art. 18.1.a). -/
  cuantiasTransferidas : Centimos := 0
  /-- Pagos del art. 18.1.a) (cánones, intereses, comisiones, asistencia técnica) que no fueron gasto
  deducible en la base imponible del establecimiento. -/
  pagosDelArt181aNoDeducibles : Centimos := 0
  /-- Estado de residencia de la entidad. -/
  estado : Estado := {}
  deriving Repr, DecidableEq

/-- [TRLIRNR 19.2] Base de la imposición complementaria. -/
def baseDeLaImposicionComplementaria (d : DatosImposicionComplementaria)
    (c : Criterios := {}) : Centimos :=
  if c.soloPagosNoDeducibles then d.pagosDelArt181aNoDeducibles
  else d.cuantiasTransferidas + d.pagosDelArt181aNoDeducibles

/-- [TRLIRNR 19.2] Cuota de la imposición complementaria: el 19 por ciento de las cuantías
transferidas. -/
def cuotaDeLaImposicionComplementaria (d : DatosImposicionComplementaria)
    (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos (baseDeLaImposicionComplementaria d c) tipoDeLaImposicionComplementaria

/-- [TRLIRNR 19.3] La imposición complementaria no es aplicable a las entidades residentes en otro
Estado miembro de la Unión Europea —salvo que sea paraíso fiscal— ni a las residentes en un Estado con
convenio para evitar la doble imposición que no establezca otra cosa y en el que exista tratamiento
recíproco. -/
def imposicionComplementariaExigible (d : DatosImposicionComplementaria) : Bool :=
  !((d.estado.zona == Zona.unionEuropea && !d.estado.paraisoFiscal) ||
    (d.estado.convenioDobleImposicion && !d.estado.elConvenioEstableceOtraCosa &&
      d.estado.tratamientoReciproco))

/-- [TRLIRNR 19.2] [TRLIRNR 19.3] Cuota a ingresar por la imposición complementaria: cero cuando el art. 19.3
la declara inaplicable. -/
def imposicionComplementariaAOIngresar (d : DatosImposicionComplementaria) (c : Criterios := {}) :
    Centimos :=
  if imposicionComplementariaExigible d then cuotaDeLaImposicionComplementaria d c else 0

example : cuotaDeLaImposicionComplementaria
    { cuantiasTransferidas := euros 100000 } = euros 19000 := by decide
example : imposicionComplementariaAOIngresar
    { cuantiasTransferidas := euros 100000 } = euros 19000 := by decide
example : imposicionComplementariaAOIngresar
    { cuantiasTransferidas := euros 100000, estado := { zona := .unionEuropea } } = 0 := by decide
example : imposicionComplementariaExigible
    { estado := { zona := .tercerEstado } } = true := by decide
example : imposicionComplementariaExigible
    { estado := { zona := .unionEuropea } } = false := by decide
example : imposicionComplementariaExigible
    { estado := { zona := .unionEuropea, paraisoFiscal := true } } = true := by decide
example : imposicionComplementariaExigible
    { estado := { convenioDobleImposicion := true, tratamientoReciproco := true } } = false := by
  decide
example : imposicionComplementariaExigible
    { estado := { convenioDobleImposicion := true, tratamientoReciproco := false } } = true := by
  decide
example :
    imposicionComplementariaExigible { estado :=
      { convenioDobleImposicion := true, tratamientoReciproco := true,
        elConvenioEstableceOtraCosa := true } } = true := by decide

/-- La entidad residente en otro Estado miembro de la Unión Europea no soporta la imposición
complementaria al repatriar sus rentas ([TRLIRNR 19.3.a]). -/
theorem entidad_ue_sin_imposicion_complementaria (d : DatosImposicionComplementaria)
    (hz : d.estado.zona = Zona.unionEuropea) (hp : d.estado.paraisoFiscal = false) :
    imposicionComplementariaExigible d = false := by
  cases d with
  | mk cuantias pagos estado =>
    cases estado with
    | mk zona intercambio paraiso convenio clausula otra reciproco =>
      cases zona <;> simp_all [imposicionComplementariaExigible]

/-- Con convenio y reciprocidad, y sin previsión expresa en contra, la imposición complementaria no es
exigible ([TRLIRNR 19.3.b]). -/
theorem convenio_con_reciprocidad_exime (estado : Estado)
    (hc : estado.convenioDobleImposicion = true) (hr : estado.tratamientoReciproco = true)
    (ho : estado.elConvenioEstableceOtraCosa = false) :
    imposicionComplementariaExigible
      { cuantiasTransferidas := 0, estado := estado } = false := by
  cases estado with
  | mk zona intercambio paraiso convenio clausula otra reciproco =>
    cases zona <;> simp_all [imposicionComplementariaExigible]

/-- La lectura amplia incluye en la base las cuantías transferidas además de los pagos no deducibles del
art. 18.1.a); la restrictiva, sólo éstos ([TRLIRNR 19.2]). -/
theorem base_de_la_imposicion_segun_el_criterio (d : DatosImposicionComplementaria) :
    baseDeLaImposicionComplementaria d { soloPagosNoDeducibles := true } =
        d.pagosDelArt181aNoDeducibles ∧
      baseDeLaImposicionComplementaria d { soloPagosNoDeducibles := false } =
        d.cuantiasTransferidas + d.pagosDelArt181aNoDeducibles := by
  constructor <;> rfl

/-- [TRLIRNR 19.4] La cuota líquida del establecimiento permanente resulta de aplicar a la cuota íntegra
las bonificaciones y deducciones del Impuesto sobre Sociedades y no puede ser negativa. -/
def cuotaLiquidaDelEP (cuotaIntegra bonificaciones deducciones : Centimos) : Centimos :=
  restarTruncado (restarTruncado cuotaIntegra bonificaciones) deducciones

/-- [TRLIRNR 19.4] Las deducciones y bonificaciones se practican en función de las circunstancias que concurran
en el establecimiento permanente y no son trasladables a otros distintos del mismo contribuyente en territorio
español. -/
def sonTrasladablesLasDeduccionesEntreEstablecimientos : Bool := false

example : sonTrasladablesLasDeduccionesEntreEstablecimientos = false := by decide

/-- [TRLIRNR 19.5] De la cuota líquida se deducen las retenciones, los ingresos a cuenta y los pagos
fraccionados. -/
def cuotaDiferencialDelEP (cuotaLiquida retenciones ingresosACuenta pagosFraccionados : Centimos) :
    Saldo :=
  (cuotaLiquida : Saldo) - (retenciones : Saldo) - (ingresosACuenta : Saldo) -
    (pagosFraccionados : Saldo)

/-- [TRLIRNR 19.6] Si las retenciones, ingresos a cuenta y pagos fraccionados superan la cuota líquida,
la Administración devuelve de oficio el exceso. -/
def aDevolverDeOficio (pagosACuenta cuotaLiquida : Centimos) : Centimos :=
  restarTruncado pagosACuenta cuotaLiquida

example : cuotaLiquidaDelEP (euros 1000) (euros 100) (euros 200) = euros 700 := by decide
example : cuotaLiquidaDelEP (euros 100) (euros 500) (euros 500) = 0 := by decide
example : aDevolverDeOficio (euros 1000) (euros 800) = euros 200 := by decide
example : aDevolverDeOficio (euros 800) (euros 1000) = 0 := by decide

/-- La cuota líquida nunca es negativa ni supera la íntegra: las deducciones y bonificaciones no generan
saldo a devolver por sí mismas ([TRLIRNR 19.4]). -/
theorem cuota_liquida_acotada (cuotaIntegra bonificaciones deducciones : Centimos) :
    cuotaLiquidaDelEP cuotaIntegra bonificaciones deducciones ≤ cuotaIntegra :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [TRLIRNR 20.1] El período impositivo coincide con el ejercicio económico declarado y no puede exceder
de doce meses; si no se declara otro, se entiende referido al año natural. -/
def duracionMaximaDelPeriodoEnMeses : Nat := 12

/-- [TRLIRNR 20.1] Duración del período impositivo, en meses. -/
def duracionDelPeriodoImpositivo (mesesDeclarados : Nat) : Nat :=
  if 0 < mesesDeclarados && mesesDeclarados ≤ duracionMaximaDelPeriodoEnMeses then mesesDeclarados
  else duracionMaximaDelPeriodoEnMeses

example : duracionDelPeriodoImpositivo 0 = 12 := by decide
example : duracionDelPeriodoImpositivo 6 = 6 := by decide
example : duracionDelPeriodoImpositivo 18 = 12 := by decide

/-- El período impositivo nunca excede de doce meses, se declare lo que se declare ([TRLIRNR 20.1]). -/
theorem periodo_no_excede_doce_meses (meses : Nat) : duracionDelPeriodoImpositivo meses ≤ 12 := by
  unfold duracionDelPeriodoImpositivo duracionMaximaDelPeriodoEnMeses
  split
  · next h => simp_all
  · exact Nat.le_refl 12

/-- Causas de conclusión del período impositivo ([TRLIRNR 20.2]). -/
inductive CausaDeConclusion where
  /-- Cese en la actividad. -/
  | ceseEnLaActividad
  /-- Desafectación de la inversión efectuada respecto del establecimiento permanente. -/
  | desafectacionDeLaInversion
  /-- Traslado de la actividad al extranjero. -/
  | trasladoDeLaActividadAlExtranjero
  /-- Transmisión del establecimiento permanente a otra persona física o entidad. -/
  | transmisionDelEstablecimiento
  /-- Traslado de la residencia de la casa central. -/
  | trasladoDeLaResidenciaDeLaCasaCentral
  /-- Fallecimiento del titular. -/
  | fallecimientoDelTitular
  deriving Repr, DecidableEq

/-- [TRLIRNR 20.2] Cualquiera de los seis supuestos concluye el período impositivo. -/
def concluyeElPeriodoImpositivo : CausaDeConclusion → Bool
  | _ => true

example : concluyeElPeriodoImpositivo .fallecimientoDelTitular = true := by decide
example : concluyeElPeriodoImpositivo .trasladoDeLaResidenciaDeLaCasaCentral = true := by decide

/-- [TRLIRNR 20.3] El impuesto se devenga el último día del período impositivo. -/
def fechaDeDevengo (ultimoDiaDelPeriodoImpositivo : Fecha) : Fecha := ultimoDiaDelPeriodoImpositivo

example : fechaDeDevengo ⟨2024, 12, 31⟩ = ⟨2024, 12, 31⟩ := by decide

/-- El devengo coincide exactamente con el último día del período impositivo y no se adelanta al fallecimiento del
titular ni al cese, que lo que hacen es concluir el período ([TRLIRNR 20.3], [TRLIRNR 20.2]): el devengo no es
posterior ni anterior al último día. -/
theorem devengo_el_ultimo_dia (f : Fecha) :
    (fechaDeDevengo f).le f = true ∧ f.le (fechaDeDevengo f) = true :=
  ⟨fecha_le_refl f, fecha_le_refl f⟩

/-- Plazo de declaración del establecimiento permanente ([TRLIRNR 21.1]). -/
structure PlazoDeDeclaracion where
  /-- Meses que se cuentan desde la conclusión del período impositivo. -/
  meses : Nat := 6
  /-- Días naturales siguientes a esos meses. -/
  diasNaturales : Nat := 25
  deriving Repr, DecidableEq

/-- [TRLIRNR 21.1] Plazo de la declaración del establecimiento permanente: veinticinco días naturales
siguientes a los seis meses posteriores a la conclusión del período impositivo. Cuando el período
concluye por los supuestos del art. 20.2, el plazo es el general de las rentas sin establecimiento
permanente, que la ley no fija en días ([TRLIRNR 21.2]). -/
def plazoDeDeclaracion (concluyePorElApartado202 : Bool) : Option PlazoDeDeclaracion :=
  if concluyePorElApartado202 then none else some { meses := 6, diasNaturales := 25 }

example : plazoDeDeclaracion false = some { meses := 6, diasNaturales := 25 } := by decide
example : plazoDeDeclaracion true = none := by decide

/-- El plazo del establecimiento permanente es de seis meses y veinticinco días naturales, no de veinte
días hábiles ([TRLIRNR 21.1]). -/
theorem plazo_de_veinticinco_dias_naturales :
    plazoDeDeclaracion false = some { meses := 6, diasNaturales := 25 } := by decide

/-- [TRLIRNR 21.2] No puede autorizarse la baja en el Índice de Entidades en tanto no se haya presentado la
declaración. -/
def puedeAutorizarseLaBajaDelIndiceDeEntidades (declaracionPresentada : Bool) : Bool :=
  declaracionPresentada

example : puedeAutorizarseLaBajaDelIndiceDeEntidades true = true := by decide
example : puedeAutorizarseLaBajaDelIndiceDeEntidades false = false := by decide

/-- [TRLIRNR 22.1] El establecimiento permanente lleva contabilidad separada de las operaciones que
realiza y de los elementos patrimoniales afectos. -/
def obligadoAContabilidadSeparada : FormaDeSujecion → Bool
  | .medianteEP => true
  | .sinEP => false

/-- [TRLIRNR 22.2] El establecimiento permanente cumple las restantes obligaciones contables, registrales
o formales exigibles a las entidades residentes por las normas del Impuesto sobre Sociedades. -/
def obligacionesFormalesComoEntidadResidente : FormaDeSujecion → Bool
  | .medianteEP => true
  | .sinEP => false

example : obligadoAContabilidadSeparada .medianteEP = true := by decide
example : obligadoAContabilidadSeparada .sinEP = false := by decide

/-- [TRLIRNR 23.1] El establecimiento permanente está sometido al régimen de retenciones del Impuesto
sobre Sociedades por las rentas que perciba y debe efectuar pagos fraccionados. -/
def sometidoARetencionesYPagosFraccionados : FormaDeSujecion → Bool
  | .medianteEP => true
  | .sinEP => false

/-- [TRLIRNR 23.2] El establecimiento permanente practica retenciones e ingresos a cuenta en los mismos
términos que las entidades residentes. -/
def obligadoAPracticarRetencionesComoResidente : FormaDeSujecion → Bool
  | .medianteEP => true
  | .sinEP => false

example : sometidoARetencionesYPagosFraccionados .medianteEP = true := by decide
example : obligadoAPracticarRetencionesComoResidente .sinEP = false := by decide

/-! ## Capítulo IV: rentas obtenidas sin mediación de establecimiento permanente (arts. 24 a 33) -/

/-- Clase de renta del art. 24. -/
inductive ClaseBaseImponible where
  /-- [TRLIRNR 24.1] Regla general: el importe íntegro. -/
  | general
  /-- [TRLIRNR 24.2] Prestaciones de servicios, asistencia técnica, obras de instalación o montaje
  derivadas de contratos de ingeniería y, en general, actividades económicas. -/
  | serviciosYObras
  /-- [TRLIRNR 24.3] Operaciones de reaseguro. -/
  | reaseguro
  /-- [TRLIRNR 24.4] Ganancias patrimoniales. -/
  | gananciaPatrimonial
  /-- [TRLIRNR 24.5] Rentas imputadas de bienes inmuebles de personas físicas. -/
  | rentaInmobiliariaImputada
  deriving Repr, DecidableEq

/-- Datos de la base imponible de las rentas obtenidas sin establecimiento permanente ([TRLIRNR 24]). -/
structure DatosBaseSinEP where
  /-- Clase de renta. -/
  clase : ClaseBaseImponible := .general
  /-- Importe íntegro del rendimiento ([TRLIRNR 24.1]). -/
  importeIntegro : Centimos := 0
  /-- Gastos de personal ([TRLIRNR 24.2]). -/
  gastosDePersonal : Centimos := 0
  /-- Aprovisionamiento de materiales incorporados a las obras o trabajos ([TRLIRNR 24.2]). -/
  aprovisionamientoDeMateriales : Centimos := 0
  /-- Suministros ([TRLIRNR 24.2]). -/
  suministros : Centimos := 0
  /-- Cualquier otro gasto distinto de los tres anteriores del art. 24.2. -/
  otrosGastos : Centimos := 0
  /-- Primas cedidas en reaseguro al reasegurador no residente ([TRLIRNR 24.3]). -/
  primasCedidas : Centimos := 0
  /-- Valor de transmisión de la ganancia patrimonial ([TRLIRNR 24.4]). -/
  valorDeTransmision : Centimos := 0
  /-- Valor de adquisición de la ganancia patrimonial ([TRLIRNR 24.4]). -/
  valorDeAdquisicion : Centimos := 0
  /-- La adquisición fue a título lucrativo: en las entidades no residentes el importe es el valor de
  mercado del elemento adquirido ([TRLIRNR 24.4]). -/
  adquisicionATituloLucrativo : Bool := false
  /-- Valor de mercado del elemento adquirido ([TRLIRNR 24.4]). -/
  valorDeMercado : Centimos := 0
  /-- El contribuyente tributó por el IRPF por ganancias patrimoniales por cambio de residencia: el
  valor de adquisición es el valor de mercado que se tuvo en cuenta ([TRLIRNR 24.4]). -/
  tributoPorCambioDeResidenciaEnElIRPF : Bool := false
  /-- Renta imputada determinada conforme al art. 87 del texto refundido del IRPF ([TRLIRNR 24.5]). -/
  rentaImputadaSegunElArt87LIRPF : Centimos := 0
  /-- El perceptor es persona física (para elegir entre los gastos del IRPF y los del Impuesto sobre
  Sociedades, [TRLIRNR 24.6]). -/
  perceptorPersonaFisica : Bool := true
  /-- Gastos previstos en la Ley del IRPF ([TRLIRNR 24.6].1.ª.a)]). -/
  gastosDelIRPF : Centimos := 0
  /-- Gastos deducibles según la Ley del Impuesto sobre Sociedades ([TRLIRNR 24.6].1.ª.b)]). -/
  gastosDelImpuestoSobreSociedades : Centimos := 0
  /-- El contribuyente acredita que los gastos están relacionados directamente con los rendimientos
  obtenidos en España y tienen un vínculo económico directo e indisociable con la actividad realizada
  en España ([TRLIRNR 24.6].1.ª]). -/
  gastosAcreditadosComoDirectamenteRelacionados : Bool := false
  /-- Estado de residencia del contribuyente. -/
  estado : Estado := {}
  deriving Repr, DecidableEq

/-- [TRLIRNR 24.1] Con carácter general la base imponible es el importe íntegro del rendimiento, sin
deducción de gastos, sin los porcentajes multiplicadores del art. 23.1 del texto refundido del IRPF y
sin reducciones. -/
def baseImponibleIntegra (d : DatosBaseSinEP) : Centimos := d.importeIntegro

/-- [TRLIRNR 24.1] No se aplican los porcentajes multiplicadores del art. 23.1 del texto refundido del
IRPF ni las reducciones. -/
def aplicaPorcentajesMultiplicadoresYReducciones : Bool := false

/-- [TRLIRNR 24.2] En las prestaciones de servicios, asistencia técnica, obras de instalación o montaje
derivadas de contratos de ingeniería y, en general, actividades económicas realizadas en España sin
establecimiento permanente, la base es la diferencia entre los ingresos íntegros y los gastos de
personal, de aprovisionamiento de materiales incorporados a las obras o trabajos y de suministros. -/
def baseImponibleDeServiciosYObras (d : DatosBaseSinEP) : Centimos :=
  restarTruncado (restarTruncado (restarTruncado d.importeIntegro d.gastosDePersonal)
    d.aprovisionamientoDeMateriales) d.suministros

/-- [TRLIRNR 24.3] En las operaciones de reaseguro la base es el importe de las primas cedidas al
reasegurador no residente. -/
def baseImponibleDelReaseguro (d : DatosBaseSinEP) : Centimos := d.primasCedidas

/-- [TRLIRNR 24.4] En las ganancias patrimoniales la base se determina por cada alteración patrimonial;
en las adquisiciones a título lucrativo de entidades no residentes es el valor de mercado del elemento
adquirido, y si el contribuyente tributó por el IRPF por cambio de residencia se toma como valor de
adquisición el valor de mercado allí tenido en cuenta. -/
def baseImponibleDeLaGananciaPatrimonial (d : DatosBaseSinEP) : Saldo :=
  if d.adquisicionATituloLucrativo then (d.valorDeMercado : Saldo)
  else if d.tributoPorCambioDeResidenciaEnElIRPF then
    (d.valorDeTransmision : Saldo) - (d.valorDeMercado : Saldo)
  else (d.valorDeTransmision : Saldo) - (d.valorDeAdquisicion : Saldo)

/-- [TRLIRNR 24.5] La renta imputada de los bienes inmuebles situados en España se determina conforme al
art. 87 del texto refundido del IRPF. -/
def baseImponibleDeLaRentaImputada (d : DatosBaseSinEP) : Centimos := d.rentaImputadaSegunElArt87LIRPF

/-- [TRLIRNR 24] Base imponible de las rentas obtenidas sin establecimiento permanente, antes de la
regla especial del apartado 6. -/
def baseImponibleSinEstablecimientoPermanente (d : DatosBaseSinEP) : Saldo :=
  match d.clase with
  | .general => (baseImponibleIntegra d : Saldo)
  | .serviciosYObras => (baseImponibleDeServiciosYObras d : Saldo)
  | .reaseguro => (baseImponibleDelReaseguro d : Saldo)
  | .gananciaPatrimonial => baseImponibleDeLaGananciaPatrimonial d
  | .rentaInmobiliariaImputada => (baseImponibleDeLaRentaImputada d : Saldo)

/-- [TRLIRNR 24.6] Los contribuyentes residentes en otro Estado miembro de la Unión Europea, o en el
Espacio Económico Europeo con efectivo intercambio de información, pueden deducir los gastos previstos
en la Ley del IRPF (personas físicas) o los deducibles según la Ley del Impuesto sobre Sociedades
(entidades), siempre que acrediten que están relacionados directamente con los rendimientos obtenidos en
España y que tienen un vínculo económico directo e indisociable con la actividad realizada en España. -/
def gastosDeduciblesDel246 (d : DatosBaseSinEP) : Centimos :=
  if ResidenteUEOEEEConIntercambio d.estado && d.gastosAcreditadosComoDirectamenteRelacionados then
    if d.perceptorPersonaFisica then d.gastosDelIRPF else d.gastosDelImpuestoSobreSociedades
  else 0

/-- [TRLIRNR 24.6] Base imponible aplicando la regla especial de los residentes en la Unión Europea y en
el Espacio Económico Europeo. -/
def baseImponibleConDeduccionDeGastos (d : DatosBaseSinEP) : Saldo :=
  baseImponibleSinEstablecimientoPermanente d - (gastosDeduciblesDel246 d : Saldo)

/-- [TRLIRNR 24.4] Valor de transmisión proporcional al valor de mercado de los bienes inmuebles situados
en España, en las ganancias del art. 13.1.i).3.º procedentes de la transmisión de derechos o
participaciones en entidades residentes en países sin efectivo intercambio de información: la parte de
la contraprestación que corresponde al valor de mercado de esos inmuebles. -/
def valorDeTransmisionProporcional (contraprestacion valorDeLosInmuebles valorDeLaParticipacion :
    Centimos) : Centimos :=
  if valorDeLaParticipacion = 0 then 0
  else aplicarPuntosBasicos contraprestacion (valorDeLosInmuebles * 10000 / valorDeLaParticipacion)

example : valorDeTransmisionProporcional (euros 100000) (euros 80000) (euros 100000) =
    euros 80000 := by decide
example : valorDeTransmisionProporcional (euros 100000) (euros 50000) (euros 100000) =
    euros 50000 := by decide
example : valorDeTransmisionProporcional (euros 100000) (euros 50000) 0 = 0 := by decide

example : baseImponibleSinEstablecimientoPermanente
    { importeIntegro := euros 10000 } = (euros 10000 : Saldo) := by decide
example : baseImponibleSinEstablecimientoPermanente
    { importeIntegro := euros 10000, otrosGastos := euros 3000 } = (euros 10000 : Saldo) := by decide
example : baseImponibleSinEstablecimientoPermanente
    { clase := .serviciosYObras, importeIntegro := euros 10000, gastosDePersonal := euros 3000,
      aprovisionamientoDeMateriales := euros 1000, suministros := euros 500 } =
      (euros 5500 : Saldo) := by decide
example : baseImponibleSinEstablecimientoPermanente
    { clase := .serviciosYObras, importeIntegro := euros 10000, otrosGastos := euros 3000 } =
      (euros 10000 : Saldo) := by decide
example : baseImponibleSinEstablecimientoPermanente
    { clase := .reaseguro, primasCedidas := euros 50000 } = (euros 50000 : Saldo) := by decide
example : baseImponibleSinEstablecimientoPermanente
    { clase := .gananciaPatrimonial, valorDeTransmision := euros 10000,
      valorDeAdquisicion := euros 4000 } = (euros 6000 : Saldo) := by decide
example : baseImponibleSinEstablecimientoPermanente
    { clase := .gananciaPatrimonial, valorDeTransmision := euros 4000,
      valorDeAdquisicion := euros 10000 } = (-(euros 6000) : Saldo) := by decide

/-- En la regla general del art. 24.1 no se deduce ningún gasto: la base es el importe íntegro aunque el
contribuyente haya soportado gastos ([TRLIRNR 24.1]). -/
theorem regla_general_sin_gastos (importe gastos : Centimos) :
    baseImponibleSinEstablecimientoPermanente
      { importeIntegro := importe, otrosGastos := gastos,
        gastosDePersonal := gastos } = (importe : Saldo) := rfl

/-- En las actividades y prestaciones de servicios del art. 24.2 sólo se deducen los gastos de personal,
el aprovisionamiento de materiales y los suministros: cualquier otro gasto no minora la base ([TRLIRNR
24.2]). -/
theorem art242_solo_tres_clases_de_gasto (ingresos personal materiales suministros otros : Centimos) :
    baseImponibleSinEstablecimientoPermanente
      { clase := .serviciosYObras, importeIntegro := ingresos, gastosDePersonal := personal,
        aprovisionamientoDeMateriales := materiales, suministros := suministros,
        otrosGastos := otros } =
      (restarTruncado (restarTruncado (restarTruncado ingresos personal) materiales)
        suministros : Saldo) := rfl

/-- El residente en otro Estado miembro de la Unión Europea deduce los gastos del art. 24.6 y el
residente en un tercer Estado no ([TRLIRNR 24.6]). -/
theorem residente_ue_deduce_gastos :
    baseImponibleConDeduccionDeGastos
        { clase := .serviciosYObras, importeIntegro := euros 10000,
          gastosDePersonal := euros 2000, otrosGastos := euros 3000,
          gastosDelIRPF := euros 3000, gastosAcreditadosComoDirectamenteRelacionados := true,
          estado := { zona := .unionEuropea } } =
      (euros 5000 : Saldo) ∧
    baseImponibleConDeduccionDeGastos
        { clase := .serviciosYObras, importeIntegro := euros 10000,
          gastosDePersonal := euros 2000, otrosGastos := euros 3000,
          gastosDelIRPF := euros 3000, gastosAcreditadosComoDirectamenteRelacionados := true,
          estado := { zona := .tercerEstado } } =
      (euros 8000 : Saldo) := by
  constructor <;> decide

/-- Sin acreditar el vínculo directo e indisociable de los gastos con la actividad realizada en España no
hay deducción del art. 24.6, aunque el contribuyente resida en otro Estado miembro ([TRLIRNR
24.6].1.ª]). -/
theorem sin_acreditacion_no_hay_deduccion (d : DatosBaseSinEP)
    (h : d.gastosAcreditadosComoDirectamenteRelacionados = false) :
    gastosDeduciblesDel246 d = 0 := by
  cases d with
  | mk clase integro personal materiales suministros otros primas transmision adquisicion lucrativo
      mercado cambio imputada fisica gastosIRPF gastosLIS acreditados estado =>
    simp_all [gastosDeduciblesDel246]

/-- Clase de renta del art. 25.1. -/
inductive ClaseRenta25 where
  /-- [TRLIRNR 25.1.a] Rentas a las que se aplica el tipo general del 24 por ciento, o el 19 por ciento
  para residentes en otro Estado miembro de la Unión Europea o del Espacio Económico Europeo con
  efectivo intercambio de información. -/
  | general
  /-- [TRLIRNR 25.1.b] Pensiones y demás prestaciones similares percibidas por personas físicas. -/
  | pension
  /-- [TRLIRNR 25.1.c] Rendimientos del trabajo en misiones diplomáticas y representaciones consulares
  de España en el extranjero. -/
  | misionDiplomaticaOConsular
  /-- [TRLIRNR 25.1.d] Rendimientos derivados de operaciones de reaseguro. -/
  | reaseguro
  /-- [TRLIRNR 25.1.e] Entidades de navegación marítima o aérea residentes en el extranjero cuyos buques
  o aeronaves tocan territorio español. -/
  | navegacionMaritimaOAerea
  /-- [TRLIRNR 25.1.f] Dividendos, intereses y ganancias patrimoniales. -/
  | dividendosInteresesYGanancias
  /-- [TRLIRNR 25.1.g] Rendimientos del trabajo de temporada de personas físicas no residentes. -/
  | trabajoDeTemporada
  deriving Repr, DecidableEq

/-- Datos del tipo de gravamen de las rentas sin establecimiento permanente ([TRLIRNR 25.1]). -/
structure DatosTipoDeGravamen where
  /-- Clase de renta. -/
  clase : ClaseRenta25 := .general
  /-- Estado de residencia del contribuyente. -/
  estado : Estado := {}
  /-- En la letra c) procede una norma específica derivada de un tratado internacional del que España
  sea parte. -/
  procedeNormaEspecificaDeTratado : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 25.1.b] Escala de gravamen de las pensiones: 8 por ciento hasta 12.000 euros, 960 euros más
el 30 por ciento del resto hasta 18.700 euros, y 2.970 euros más el 40 por ciento del exceso. -/
def escalaDePensiones : List Tramo :=
  [ { hasta := 0, cuotaPrevia := 0, tipo := 800 },
    { hasta := euros 12000, cuotaPrevia := euros 960, tipo := 3000 },
    { hasta := euros 18700, cuotaPrevia := euros 2970, tipo := 4000 } ]

/-- [TRLIRNR 25.1.a] Tipo general: 24 por ciento; 19 por ciento para los contribuyentes residentes en otro
Estado miembro de la Unión Europea o del Espacio Económico Europeo con efectivo intercambio de
información. -/
def tipoGeneral : PuntosBasicos := 2400

/-- [TRLIRNR 25.1.a] Tipo reducido de los residentes en otro Estado miembro de la Unión Europea o del
Espacio Económico Europeo con efectivo intercambio de información: 19 por ciento. -/
def tipoReducidoUnionEuropea : PuntosBasicos := 1900

/-- [TRLIRNR 25.1] Tipo de gravamen de las rentas obtenidas sin establecimiento permanente. Devuelve
`none` cuando la ley no fija un tipo único: las pensiones de la letra b), que se gravan por escala, y los
rendimientos de la letra c) cuando procede una norma específica de un tratado internacional. -/
def tipoDeGravamen (d : DatosTipoDeGravamen) : Option PuntosBasicos :=
  match d.clase with
  | .general =>
    some (if ResidenteUEOEEEConIntercambio d.estado then tipoReducidoUnionEuropea else tipoGeneral)
  | .pension => none
  | .misionDiplomaticaOConsular =>
    if d.procedeNormaEspecificaDeTratado then none else some 800
  | .reaseguro => some 150
  | .navegacionMaritimaOAerea => some 400
  | .dividendosInteresesYGanancias => some 1900
  | .trabajoDeTemporada => some 200

/-- [TRLIRNR 25.1.b] Escala de las pensiones aplicada a una base en céntimos. -/
def cuotaDeLaPension (base : Centimos) : Centimos := aplicarEscala escalaDePensiones base

/-- [TRLIRNR 25.1] Cuota tributaria de las rentas obtenidas sin establecimiento permanente. -/
def cuotaSinEstablecimientoPermanente (d : DatosTipoDeGravamen) (base : Centimos)
    (c : Criterios := {}) : Centimos :=
  match tipoDeGravamen d with
  | some pb => aplicarPuntosBasicos base pb
  | none =>
    match d.clase with
    | .pension =>
      if c.tipoReducidoUEEnPensiones && ResidenteUEOEEEConIntercambio d.estado then
        aplicarPuntosBasicos base tipoReducidoUnionEuropea
      else cuotaDeLaPension base
    | _ => 0

example : tipoDeGravamen {} = some 2400 := by decide
example : tipoDeGravamen { estado := { zona := .unionEuropea } } = some 1900 := by decide
example : tipoDeGravamen { estado := { zona := .espacioEconomicoEuropeo } } = some 2400 := by decide
example :
    tipoDeGravamen { estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } =
      some 1900 := by decide
example : tipoDeGravamen { clase := .reaseguro } = some 150 := by decide
example : tipoDeGravamen { clase := .navegacionMaritimaOAerea } = some 400 := by decide
example : tipoDeGravamen { clase := .dividendosInteresesYGanancias } = some 1900 := by decide
example : tipoDeGravamen { clase := .trabajoDeTemporada } = some 200 := by decide
example : tipoDeGravamen { clase := .misionDiplomaticaOConsular } = some 800 := by decide
example :
    tipoDeGravamen
      { clase := .misionDiplomaticaOConsular, procedeNormaEspecificaDeTratado := true } =
        none := by decide
example : tipoDeGravamen { clase := .pension } = none := by decide

/-- La escala de pensiones reproduce las tres cuotas acumuladas de la tabla del art. 25.1.b):
12.000 euros dan 960 euros y 18.700 euros dan 2.970 euros ([TRLIRNR 25.1.b]). -/
theorem escala_de_pensiones_en_los_limites :
    cuotaDeLaPension (euros 12000) = euros 960 ∧
      cuotaDeLaPension (euros 18700) = euros 2970 := by
  constructor <;> decide

example : cuotaDeLaPension 0 = 0 := by decide
example : cuotaDeLaPension (euros 10000) = euros 800 := by decide
example : cuotaDeLaPension (euros 15000) = euros 1860 := by decide
example : cuotaDeLaPension (euros 20000) = euros 3490 := by decide

/-- Una pensión de 20.000 euros anuales tributa 3.490 euros: 2.970 de los dos primeros tramos y el 40
por ciento de los 1.300 restantes ([TRLIRNR 25.1.b]). -/
theorem pension_de_veinte_mil :
    cuotaDeLaPension (euros 20000) = euros 3490 := by decide

/-- El tipo reducido del 19 por ciento de la letra a) desplaza la escala de pensiones sólo si se adopta esa
lectura ([TRLIRNR 25.1.a)] y b)]). -/
theorem pension_ue_segun_el_criterio (c : Criterios) :
    cuotaSinEstablecimientoPermanente { clase := .pension, estado := { zona := .unionEuropea } }
        (euros 20000) c = (if c.tipoReducidoUEEnPensiones then euros 3800 else euros 3490) := by
  cases c with
  | mk soloPagos pensiones =>
    cases soloPagos <;> cases pensiones <;> decide

/-- [TRLIRNR 25.2] Tipo de retención en la transmisión de bienes inmuebles situados en España por
contribuyentes sin establecimiento permanente: 3 por ciento de la contraprestación acordada. -/
def tipoDeRetencionPorTransmisionDeInmueble : PuntosBasicos := 300

/-- [TRLIRNR 25.2] Retención o ingreso a cuenta del adquirente en la transmisión de bienes inmuebles
situados en territorio español.

Presupuesto de aplicación: el transmitente ha de actuar **sin establecimiento permanente**. El apartado sólo
se aplica «tratándose de transmisiones de bienes inmuebles situados en territorio español por contribuyentes
que actúen sin establecimiento permanente»; por eso `sinEstablecimientoPermanente` es el primer dato de la
definición y, con establecimiento permanente, la retención es 0: la renta se determina por las reglas de los
arts. 18 y 19 y el adquirente no practica el pago a cuenta del art. 25.2.

No procede tampoco en la aportación de bienes inmuebles a la constitución o aumento de capitales de
sociedades residentes en España.
Caso: el adquirente de un inmueble de 300.000 euros vendido por un no residente sin establecimiento
permanente retiene 9.000 euros; si el transmitente actúa con establecimiento permanente, retiene 0.
Fuente: TRLIRNR art. 25.2, párrafos primero y segundo (BOE-A-2004-4527); el mismo presupuesto se lee en los
arts. 36.1 y 36.3 para los miembros no residentes de una entidad en régimen de atribución de rentas. -/
def retencionPorTransmisionDeInmueble (contraprestacionAcordada : Centimos)
    (esAportacionAUnAumentoDeCapitalDeSociedadResidente : Bool)
    (sinEstablecimientoPermanente : Bool := true) : Centimos :=
  if !sinEstablecimientoPermanente then 0
  else if esAportacionAUnAumentoDeCapitalDeSociedadResidente then 0
  else aplicarPuntosBasicos contraprestacionAcordada tipoDeRetencionPorTransmisionDeInmueble

example : retencionPorTransmisionDeInmueble (euros 300000) false = euros 9000 := by decide
example : retencionPorTransmisionDeInmueble (euros 300000) true = 0 := by decide
example : retencionPorTransmisionDeInmueble (euros 100000) false = euros 3000 := by decide
example : retencionPorTransmisionDeInmueble (euros 300000) false false = 0 := by decide

/-- El presupuesto del art. 25.2 es que el transmitente no residente actúe sin establecimiento permanente:
con establecimiento permanente el adquirente no practica la retención del 3 por ciento, sea cual sea la
contraprestación ([TRLIRNR 25.2]). -/
theorem con_establecimiento_permanente_no_hay_retencion (contraprestacion : Centimos)
    (esAportacion : Bool) :
    retencionPorTransmisionDeInmueble contraprestacion esAportacion false = 0 := by
  simp [retencionPorTransmisionDeInmueble]

/-- [TRLIRNR 25.2] Si la retención no se ingresa, los bienes transmitidos quedan afectos al pago del
importe que resulte menor entre la retención o ingreso a cuenta y el impuesto correspondiente. -/
def importeAfectoAlPago (retencionNoIngresada impuestoCorrespondiente : Centimos) : Centimos :=
  minCentimos retencionNoIngresada impuestoCorrespondiente

example : importeAfectoAlPago (euros 9000) (euros 12000) = euros 9000 := by decide
example : importeAfectoAlPago (euros 9000) (euros 5000) = euros 5000 := by decide

/-- La afección del inmueble nunca excede del impuesto que corresponde al transmitente ni de la retención
debida ([TRLIRNR 25.2]). -/
theorem afeccion_acotada (retencion impuesto : Centimos) :
    importeAfectoAlPago retencion impuesto ≤ retencion ∧
      importeAfectoAlPago retencion impuesto ≤ impuesto :=
  ⟨minCentimos_le_izq retencion impuesto, minCentimos_le_der retencion impuesto⟩

/-- [TRLIRNR 25.2] La retención del 3 por ciento nunca supera la contraprestación acordada. -/
theorem retencion_no_excede_la_contraprestacion (contraprestacion : Centimos) :
    retencionPorTransmisionDeInmueble contraprestacion false ≤ contraprestacion :=
  aplicarPuntosBasicos_le_importe contraprestacion tipoDeRetencionPorTransmisionDeInmueble
    (by decide)

/-- Bien afecto al pago del impuesto en las ganancias del art. 13.1.i).3.º procedentes de países sin
efectivo intercambio de información ([TRLIRNR 25.3]). -/
inductive BienAfecto where
  /-- Los bienes inmuebles situados en territorio español. -/
  | inmueblesSituadosEnEspana
  /-- Los derechos o participaciones en la entidad residente titular de los inmuebles que, directa o
  indirectamente, correspondan al contribuyente. -/
  | derechosOParticipacionesEnLaEntidadResidente
  deriving Repr, DecidableEq

/-- [TRLIRNR 25.3] El titular de los inmuebles queda afecto al pago; si es una entidad residente en
España, quedan afectos los derechos o participaciones en ella. -/
def bienAfecto (elTitularDeLosInmueblesEsEntidadResidenteEnEspana : Bool) : BienAfecto :=
  if elTitularDeLosInmueblesEsEntidadResidenteEnEspana then .derechosOParticipacionesEnLaEntidadResidente
  else .inmueblesSituadosEnEspana

example : bienAfecto false = BienAfecto.inmueblesSituadosEnEspana := by decide
example : bienAfecto true = BienAfecto.derechosOParticipacionesEnLaEntidadResidente := by decide

/-- Conceptos que la ley permite deducir de la cuota ([TRLIRNR 26]). -/
inductive ConceptoDeducible26 where
  /-- [TRLIRNR 26.a] Deducciones por donativos del art. 69.3 del texto refundido del IRPF. -/
  | donativos
  /-- [TRLIRNR 26.b] Retenciones e ingresos a cuenta practicados sobre las rentas del contribuyente. -/
  | retencionesEIngresosACuenta
  /-- Cualquier otro concepto que el contribuyente pretenda deducir. -/
  | otro
  deriving Repr, DecidableEq

/-- [TRLIRNR 26] «De la cuota sólo se deducirán» los donativos y las retenciones e ingresos a cuenta. -/
def admiteDeduccion : ConceptoDeducible26 → Bool
  | .otro => false
  | _ => true

/-- [TRLIRNR 26] Cuota líquida de las rentas sin establecimiento permanente: cuota menos donativos y
retenciones. -/
def cuotaLiquidaSinEP (cuota donativos retencionesEIngresosACuenta : Centimos) : Centimos :=
  restarTruncado (restarTruncado cuota donativos) retencionesEIngresosACuenta

example : admiteDeduccion .donativos = true := by decide
example : admiteDeduccion .otro = false := by decide
example : cuotaLiquidaSinEP (euros 1000) (euros 100) (euros 200) = euros 700 := by decide

/-- Ningún concepto distinto de los dos del art. 26 se deduce de la cuota ([TRLIRNR 26]). -/
theorem solo_dos_conceptos_deducibles :
    ([ConceptoDeducible26.donativos, .retencionesEIngresosACuenta, .otro].filter
      admiteDeduccion) = [.donativos, .retencionesEIngresosACuenta] := by decide

/-- [TRLIRNR 27.1.a] Los rendimientos se devengan cuando resulten exigibles o en la fecha del cobro si
ésta fuera anterior. -/
def fechaDeDevengoDeRendimiento (exigible cobro : Fecha) : Fecha :=
  if cobro.le exigible then cobro else exigible

/-- [TRLIRNR 27.1.c] Las rentas imputadas de bienes inmuebles urbanos se devengan el 31 de diciembre de
cada año. -/
def fechaDeDevengoDeLaRentaImputada (anio : Nat) : Fecha := ⟨anio, 12, 31⟩

/-- [TRLIRNR 27.1.b] Las ganancias patrimoniales se devengan cuando tiene lugar la alteración patrimonial. -/
def fechaDeDevengoDeLaGananciaPatrimonial (alteracionPatrimonial : Fecha) : Fecha := alteracionPatrimonial

/-- [TRLIRNR 27.1.d] En los restantes casos el impuesto se devenga cuando sean exigibles las correspondientes
rentas. -/
def fechaDeDevengoDeLasDemasRentas (exigibilidad : Fecha) : Fecha := exigibilidad

/-- [TRLIRNR 27.3] En caso de fallecimiento del contribuyente, todas las rentas pendientes de imputación
se entienden exigibles en la fecha del fallecimiento. -/
def fechaDeDevengoPorFallecimiento (fallecimiento : Fecha) : Fecha := fallecimiento

example : fechaDeDevengoDeRendimiento ⟨2024, 6, 1⟩ ⟨2024, 3, 1⟩ = ⟨2024, 3, 1⟩ := by decide
example : fechaDeDevengoDeRendimiento ⟨2024, 3, 1⟩ ⟨2024, 6, 1⟩ = ⟨2024, 3, 1⟩ := by decide
example : fechaDeDevengoDeLaRentaImputada 2024 = ⟨2024, 12, 31⟩ := by decide
example : fechaDeDevengoDeLaGananciaPatrimonial ⟨2024, 3, 15⟩ = ⟨2024, 3, 15⟩ := by decide
example : fechaDeDevengoDeLasDemasRentas ⟨2024, 9, 30⟩ = ⟨2024, 9, 30⟩ := by decide

/-- El devengo de un rendimiento nunca es posterior a su exigibilidad ni al cobro ([TRLIRNR 27.1.a]). -/
theorem devengo_no_posterior (exigible cobro : Fecha) :
    (fechaDeDevengoDeRendimiento exigible cobro).le exigible = true := by
  unfold fechaDeDevengoDeRendimiento
  by_cases h : cobro.le exigible = true
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right (by
      cases hb : cobro.le exigible <;> simp_all)]
    exact fecha_le_refl exigible

/-- La renta imputada de un inmueble urbano se devenga siempre el 31 de diciembre, con independencia de
cuándo se haya percibido ([TRLIRNR 27.1.c]). -/
theorem renta_imputada_se_devenga_a_31_de_diciembre (anio : Nat) :
    (fechaDeDevengoDeLaRentaImputada anio).mes = 12 ∧
      (fechaDeDevengoDeLaRentaImputada anio).dia = 31 := by
  constructor <;> rfl

/-- [TRLIRNR 27.2] Las rentas presuntas se devengan cuando resultaran exigibles o, en su defecto, el 31 de
diciembre de cada año. -/
def fechaDeDevengoDeLaRentaPresunta (exigible : Option Fecha) (anio : Nat) : Fecha :=
  match exigible with
  | some f => f
  | none => fechaDeDevengoDeLaRentaImputada anio

example : fechaDeDevengoDeLaRentaPresunta (some ⟨2024, 5, 5⟩) 2024 = ⟨2024, 5, 5⟩ := by decide
example : fechaDeDevengoDeLaRentaPresunta none 2024 = ⟨2024, 12, 31⟩ := by decide

/-- Datos de la obligación de declarar de las rentas sin establecimiento permanente ([TRLIRNR 28]). -/
structure DatosDeclaracion28 where
  /-- Se practicó la retención o se efectuó el ingreso a cuenta del art. 31. -/
  sePracticoRetencionOIngresoACuenta : Bool := false
  /-- La renta es una ganancia patrimonial por reembolso de participaciones en fondos de inversión de la
  Ley 35/2003. -/
  esReembolsoDeParticipacionesEnFondosDeInversion : Bool := false
  /-- La retención practicada resultó inferior a la cuota calculada conforme a los arts. 24 y 25. -/
  laRetencionFueInferiorALaCuota : Bool := false
  /-- Quien declara es un responsable solidario del art. 9. -/
  esResponsableSolidario : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 28.1] [TRLIRNR 28.3] Los contribuyentes que obtengan rentas sin establecimiento permanente
declaran e ingresan; no se exige declaración por las rentas con retención o ingreso a cuenta, salvo en
las ganancias por reembolso de participaciones en fondos de inversión cuando la retención fue inferior a
la cuota. -/
def debePresentarDeclaracion (d : DatosDeclaracion28) : Bool :=
  !d.sePracticoRetencionOIngresoACuenta ||
    (d.esReembolsoDeParticipacionesEnFondosDeInversion && d.laRetencionFueInferiorALaCuota)

/-- [TRLIRNR 28.2] Los responsables solidarios del art. 9 pueden también efectuar la declaración e
ingreso de la deuda. -/
def puedeDeclararElResponsableSolidario : Bool := true

example : debePresentarDeclaracion {} = true := by decide
example : debePresentarDeclaracion { sePracticoRetencionOIngresoACuenta := true } = false := by decide
example :
    debePresentarDeclaracion
      { sePracticoRetencionOIngresoACuenta := true,
        esReembolsoDeParticipacionesEnFondosDeInversion := true } = false := by decide
example :
    debePresentarDeclaracion
      { sePracticoRetencionOIngresoACuenta := true,
        esReembolsoDeParticipacionesEnFondosDeInversion := true,
        laRetencionFueInferiorALaCuota := true } = true := by decide

/-- Con retención practicada no hay que declarar, salvo que el reembolso de un fondo de inversión haya
soportado una retención inferior a la cuota ([TRLIRNR 28.3]). -/
theorem con_retencion_no_se_declara (d : DatosDeclaracion28)
    (h : d.sePracticoRetencionOIngresoACuenta = true) (hf : d.esReembolsoDeParticipacionesEnFondosDeInversion = false) :
    debePresentarDeclaracion d = false := by
  cases d with
  | mk retencion reembolso inferior solidario =>
    simp_all [debePresentarDeclaracion]

/-- [TRLIRNR 28 bis.1] Se genera un borrador de declaración por cada inmueble que origine imputación de
rentas inmobiliarias. -/
def numeroDeBorradores (inmueblesUrbanosQueOriginanImputacion : Nat) : Nat :=
  inmueblesUrbanosQueOriginanImputacion

/-- [TRLIRNR 28 bis.2] No pueden suscribir ni confirmar el borrador los contribuyentes que pretendan
regularizar situaciones tributarias procedentes de declaraciones anteriores. -/
def puedeSuscribirElBorrador (pretendeRegularizar : Bool) : Bool := !pretendeRegularizar

/-- [TRLIRNR 28 bis.4] El borrador confirmado tiene la consideración de declaración por este impuesto. -/
def confirmacionDelBorradorEsDeclaracion : Bool := true

/-- [TRLIRNR 28 bis.1] El borrador sólo alcanza a las rentas inmobiliarias imputadas del art. 13.1.h). -/
def elBorradorCubre : ClaseBaseImponible → Bool
  | .rentaInmobiliariaImputada => true
  | _ => false

/-- [TRLIRNR 28 bis.3] La falta de puesta a disposición del borrador no exonera de presentar declaración. -/
def laFaltaDeBorradorExoneraDeDeclarar : Bool := false

example : numeroDeBorradores 3 = 3 := by decide
example : puedeSuscribirElBorrador false = true := by decide
example : puedeSuscribirElBorrador true = false := by decide
example : elBorradorCubre .rentaInmobiliariaImputada = true := by decide
example : elBorradorCubre .general = false := by decide

/-- El borrador del art. 28 bis no cubre las rentas generales del art. 24.1, que exigen declaración
([TRLIRNR 28 bis.1] y [TRLIRNR 28.1]). -/
theorem borrador_solo_para_rentas_inmobiliarias :
    elBorradorCubre .general = false ∧ laFaltaDeBorradorExoneraDeDeclarar = false := by
  constructor <;> decide

/-- [TRLIRNR 29.1] Los contribuyentes con rentas del art. 24.2 llevan registros de ingresos y gastos. -/
def obligadoARegistrosDeIngresosYGastos (obtieneRentasDel242 : Bool) : Bool := obtieneRentasDel242

/-- [TRLIRNR 29.2] Quienes practiquen retenciones e ingresos a cuenta presentan declaración censal y
llevan los registros que se determinen. -/
def obligadoADeclaracionCensal (practicaRetencionesEIngresosACuenta : Bool) : Bool :=
  practicaRetencionesEIngresosACuenta

example : obligadoARegistrosDeIngresosYGastos true = true := by decide
example : obligadoADeclaracionCensal false = false := by decide

/-- Clases de rendimientos sobre los que el contribuyente sin establecimiento permanente debe retener
([TRLIRNR 30]). -/
inductive ClaseRetencionDel30 where
  /-- Rendimientos del trabajo que satisfaga. -/
  | rendimientosDelTrabajo
  /-- Otros rendimientos sometidos a retención que constituyan gasto deducible para la obtención de las
  rentas del art. 24.2. -/
  | otrosRendimientosGastoDeducibleDel242
  /-- Cualquier otro rendimiento. -/
  | otro
  deriving Repr, DecidableEq

/-- [TRLIRNR 30] El contribuyente que opera en España sin establecimiento permanente practica retenciones
por los rendimientos del trabajo que satisfaga y por los demás rendimientos sometidos a retención que
sean gasto deducible de las rentas del art. 24.2. -/
def debeRetenerComoContribuyenteSinEP : ClaseRetencionDel30 → Bool
  | .otro => false
  | _ => true

example : debeRetenerComoContribuyenteSinEP .rendimientosDelTrabajo = true := by decide
example : debeRetenerComoContribuyenteSinEP .otro = false := by decide

/-- Sujetos obligados a practicar retención e ingreso a cuenta ([TRLIRNR 31.1]). -/
inductive SujetoObligadoARetener where
  /-- Entidades, incluidas las entidades en régimen de atribución, residentes en España. -/
  | entidadResidente
  /-- Personas físicas residentes que realicen actividades económicas. -/
  | personaFisicaResidenteConActividadEconomica
  /-- Contribuyentes de este impuesto con establecimiento permanente. -/
  | contribuyenteConEstablecimientoPermanente
  /-- Contribuyentes de este impuesto sin establecimiento permanente, sólo por los rendimientos del art.
  30. -/
  | contribuyenteSinEstablecimientoPermanente
  /-- Contribuyentes del art. 5.c). -/
  | contribuyenteDelArt5c
  /-- Aseguradoras domiciliadas en otro Estado del Espacio Económico Europeo que operen en España en
  régimen de libre prestación de servicios. -/
  | aseguradoraEEELibrePrestacion
  /-- Misiones diplomáticas u oficinas consulares en España de Estados extranjeros. -/
  | misionDiplomaticaUOficinaConsular
  deriving Repr, DecidableEq

/-- [TRLIRNR 31.1] Están obligados a practicar retención e ingreso a cuenta los sujetos de las letras a)
a e); «en ningún caso» lo están las misiones diplomáticas u oficinas consulares en España de Estados
extranjeros. -/
def obligadoARetenerEIngresarACuenta : SujetoObligadoARetener → Bool
  | .misionDiplomaticaUOficinaConsular => false
  | _ => true

/-- Normas que se tienen o no en cuenta para calcular la retención ([TRLIRNR 31.2]). -/
inductive NormaDeRetencion where
  /-- Reglas generales de determinación de la deuda sin establecimiento permanente. -/
  | reglasGenerales
  /-- Art. 24.2 (base de servicios y obras). -/
  | art242
  /-- Art. 24.6 (deducción de gastos de residentes en la Unión Europea y el Espacio Económico Europeo). -/
  | art246
  /-- Art. 26 (deducciones de la cuota). -/
  | art26
  /-- Art. 44 (deducibilidad del gravamen especial). -/
  | art44
  deriving Repr, DecidableEq

/-- [TRLIRNR 31.2] La retención es una cantidad equivalente a la que resulte de aplicar las disposiciones
de esta ley para determinar la deuda tributaria sin establecimiento permanente, o las del convenio
aplicable, «sin tener en consideración lo dispuesto en los artículos 24.2, 24.6, 26 y 44». -/
def seAplicaEnLaRetencion : NormaDeRetencion → Bool
  | .reglasGenerales => true
  | _ => false

example : obligadoARetenerEIngresarACuenta .entidadResidente = true := by decide
example : obligadoARetenerEIngresarACuenta .misionDiplomaticaUOficinaConsular = false := by decide
example : seAplicaEnLaRetencion .reglasGenerales = true := by decide
example : seAplicaEnLaRetencion .art246 = false := by decide
example : seAplicaEnLaRetencion .art242 = false := by decide

/-- El contribuyente residente en otro Estado miembro que deduce gastos por el art. 24.6 no los deduce en
la retención que le practican: el art. 31.2 excluye expresamente esa regla ([TRLIRNR 31.2]). -/
theorem los_gastos_del_246_no_juegan_en_la_retencion :
    seAplicaEnLaRetencion .art246 = false ∧ seAplicaEnLaRetencion .reglasGenerales = true := by
  constructor <;> decide

/-- [TRLIRNR 31.1] Las misiones diplomáticas y oficinas consulares nunca retienen, pero sí lo hacen las
aseguradoras del Espacio Económico Europeo en libre prestación por las operaciones realizadas en España
([TRLIRNR 31.1]). -/
theorem misiones_no_retienen :
    obligadoARetenerEIngresarACuenta .misionDiplomaticaUOficinaConsular = false ∧
      obligadoARetenerEIngresarACuenta .aseguradoraEEELibrePrestacion = true := by
  constructor <;> decide

/-- Clases de renta respecto de las que no procede retención o ingreso a cuenta ([TRLIRNR 31.4]). -/
inductive ClaseNoSujetaARetencion where
  /-- [TRLIRNR 31.4.a] Renta exenta por el art. 14. -/
  | exentaDelArt14
  /-- [TRLIRNR 31.4.a] Renta exenta por un convenio para evitar la doble imposición. -/
  | exentaPorConvenio
  /-- [TRLIRNR 31.4.a] Renta de la letra k) del art. 14.1, que sí soporta retención. -/
  | dividendoDeFondoDePensionesDel14_1k
  /-- [TRLIRNR 31.4.a] Renta de la letra l) del art. 14.1, que sí soporta retención. -/
  | dividendoDeInstitucionDeInversionColectivaDel14_1l
  /-- [TRLIRNR 31.4.b] Prima de emisión o reducción de capital. -/
  | primaDeEmisionOReduccionDeCapital
  /-- [TRLIRNR 31.4.c] Renta satisfecha a contribuyente sin establecimiento permanente cuando se acredita
  el pago del impuesto o la procedencia de la exención. -/
  | seAcreditaElPagoOExencion
  /-- [TRLIRNR 31.4.d] Renta del art. 118.1.c) del texto refundido del Impuesto sobre Sociedades. -/
  | rentaDelArt118_1_cLIS
  /-- [TRLIRNR 31.4.e] Renta que se establezca reglamentariamente. -/
  | rentaReglamentaria
  /-- Renta no comprendida en el art. 31.4. -/
  | otra
  deriving Repr, DecidableEq

/-- [TRLIRNR 31.4] No procede practicar retención ni ingreso a cuenta en los supuestos de las letras a) a
e), salvo las rentas de las letras k) y l) del art. 14.1, que sí la soportan. -/
def noProcedeRetencion : ClaseNoSujetaARetencion → Bool
  | .exentaDelArt14 => true
  | .exentaPorConvenio => true
  | .primaDeEmisionOReduccionDeCapital => true
  | .seAcreditaElPagoOExencion => true
  | .rentaDelArt118_1_cLIS => true
  | .rentaReglamentaria => true
  | _ => false

/-- [TRLIRNR 31.4.a] No existe obligación de presentar declaración respecto de los rendimientos del art.
14.1.d) (Deuda Pública). -/
def debeDeclararseLaDeudaPublica : Bool := false

example : noProcedeRetencion .exentaDelArt14 = true := by decide
example : noProcedeRetencion .dividendoDeFondoDePensionesDel14_1k = false := by decide
example : noProcedeRetencion .dividendoDeInstitucionDeInversionColectivaDel14_1l = false := by decide
example : debeDeclararseLaDeudaPublica = false := by decide

/-- Los dividendos exentos del art. 14.1.k) y l) sí soportan retención aunque la renta esté exenta
([TRLIRNR 31.4.a] párrafo segundo). -/
theorem k_y_l_si_retienen :
    noProcedeRetencion .dividendoDeFondoDePensionesDel14_1k = false ∧
      noProcedeRetencion .dividendoDeInstitucionDeInversionColectivaDel14_1l = false := by
  constructor <;> decide

/-- [TRLIRNR 31.3] El sujeto obligado asume la obligación de efectuar el ingreso en el Tesoro, sin que el
incumplimiento de la obligación de retener pueda excusarle. -/
def elIncumplimientoExcusaElIngreso : Bool := false

/-- [TRLIRNR 31.5] El sujeto obligado presenta declaración, resumen anual, conserva la documentación y
expide certificación de las retenciones. -/
def obligadoAResumenAnualYCertificacion : Bool := true

/-- [TRLIRNR 31.6] Lo establecido en el art. 31 se entiende sin perjuicio de la retención del 3 por ciento
del art. 25.2 en la transmisión de inmuebles. -/
def laRetencionDel31SustituyeALaDel252 : Bool := false

example : elIncumplimientoExcusaElIngreso = false := by decide
example : laRetencionDel31SustituyeALaDel252 = false := by decide

/-- Datos del art. 32 sobre el cambio de residencia del trabajador. -/
structure DatosCambioDeResidencia where
  /-- El trabajador comunica a la Administración su desplazamiento al extranjero con la fecha de salida. -/
  comunicaElDesplazamiento : Bool := false
  /-- La Administración expide el documento acreditativo. -/
  laAdministracionExpideDocumentoAcreditativo : Bool := false
  /-- El trabajador comunica el documento al pagador de sus rendimientos. -/
  comunicaElDocumentoAlPagador : Bool := false
  /-- El pagador es residente o tiene establecimiento permanente en España. -/
  elPagadorEsResidenteOConEPEnEspana : Bool := true
  deriving Repr, DecidableEq

/-- [TRLIRNR 32] Las retenciones se practican por este impuesto desde la fecha del documento acreditativo,
que el trabajador comunica al pagador residente o con establecimiento permanente en España. -/
def practicaRetencionPorEsteImpuesto (d : DatosCambioDeResidencia) : Bool :=
  d.comunicaElDesplazamiento && d.laAdministracionExpideDocumentoAcreditativo &&
    d.comunicaElDocumentoAlPagador && d.elPagadorEsResidenteOConEPEnEspana

/-- [TRLIRNR 32] El documento acreditativo no exonera al trabajador de acreditar su nueva residencia
fiscal ante la Administración. -/
def elDocumentoExoneraDeAcreditarLaResidencia : Bool := false

example : practicaRetencionPorEsteImpuesto {} = false := by decide
example : practicaRetencionPorEsteImpuesto
    { comunicaElDesplazamiento := true, laAdministracionExpideDocumentoAcreditativo := true,
      comunicaElDocumentoAlPagador := true } = true := by decide

/-- Sin el documento acreditativo el pagador sigue reteniendo como si el trabajador fuera residente
([TRLIRNR 32]). -/
theorem sin_documento_no_cambia_la_retencion (d : DatosCambioDeResidencia)
    (h : d.laAdministracionExpideDocumentoAcreditativo = false) :
    practicaRetencionPorEsteImpuesto d = false := by
  cases d with
  | mk comunica expide documento pagador =>
    simp_all [practicaRetencionPorEsteImpuesto]

/-- [TRLIRNR 33] El art. 33 (inversiones de no residentes en letras del Tesoro y en otras modalidades de
Deuda Pública) está derogado por el art. 2.2 de la Ley 4/2008, de 23 de diciembre: no queda regla que
formalizar. Se registra la derogación para que la ausencia de regla no se confunda con un olvido. -/
def articulo33Derogado : Bool := true

example : articulo33Derogado = true := by decide

/-! ## Capítulo V: entidades en régimen de atribución de rentas (arts. 34 a 39) -/

/-- Lugar de constitución de la entidad en régimen de atribución de rentas ([TRLIRNR 34]). -/
inductive LugarDeConstitucion where
  /-- Constituida en España (sección 1.ª del capítulo V). -/
  | espana
  /-- Constituida en el extranjero (sección 2.ª del capítulo V). -/
  | extranjero
  deriving Repr, DecidableEq

/-- [TRLIRNR 34.1] Las entidades en régimen de atribución de rentas con miembros que sean contribuyentes
por este impuesto aplican la sección 2.ª del título VII del texto refundido del IRPF, con las
especialidades del capítulo V según estén constituidas en España o en el extranjero. -/
def aplicaLaSeccion2DelTituloVIILIRPF : LugarDeConstitucion → Bool
  | _ => true

/-- [TRLIRNR 34.2] Los miembros de la entidad que sean contribuyentes de este impuesto aplican las especialidades
del capítulo V. -/
def losMiembrosAplicanLasEspecialidadesDelCapituloV (esContribuyente : Bool) : Bool := esContribuyente

example : aplicaLaSeccion2DelTituloVIILIRPF .extranjero = true := by decide
example : losMiembrosAplicanLasEspecialidadesDelCapituloV true = true := by decide
example : losMiembrosAplicanLasEspecialidadesDelCapituloV false = false := by decide

/-- Datos de la entidad en régimen de atribución de rentas ([TRLIRNR 34] a [TRLIRNR 39]). -/
structure EntidadEnAtribucion where
  /-- Lugar de constitución. -/
  constitucion : LugarDeConstitucion := .espana
  /-- Desarrolla una actividad económica en territorio español. -/
  desarrollaActividadEconomicaEnEspana : Bool := false
  /-- Realiza una actividad económica en España mediante instalaciones o lugares de trabajo de forma
  continuada o habitual, o mediante un agente autorizado para contratar ([TRLIRNR 38.1]). -/
  tienePresenciaEnEspana : Bool := false
  /-- Está constituida en un país o territorio calificado reglamentariamente como paraíso fiscal. -/
  esParaisoFiscal : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 35] En las entidades en régimen de atribución de rentas constituidas en España que desarrollan
una actividad económica en territorio español, los miembros no residentes son contribuyentes de este
impuesto con establecimiento permanente. -/
def losMiembrosTienenEstablecimientoPermanente (e : EntidadEnAtribucion) : Bool :=
  e.constitucion == .espana && e.desarrollaActividadEconomicaEnEspana

/-- [TRLIRNR 36.1] En las entidades constituidas en España que no desarrollan actividad económica, los
miembros no residentes son contribuyentes sin establecimiento permanente y su renta se determina conforme
al capítulo IV. -/
def losMiembrosNoTienenEstablecimientoPermanente (e : EntidadEnAtribucion) : Bool :=
  !losMiembrosTienenEstablecimientoPermanente e

/-- [TRLIRNR 38.1] La entidad en régimen de atribución de rentas constituida en el extranjero que realiza
una actividad económica en España con presencia en éste es contribuyente de este impuesto y presenta una
autoliquidación anual. -/
def laEntidadEsContribuyente (e : EntidadEnAtribucion) : Bool :=
  e.constitucion == .extranjero && e.tienePresenciaEnEspana

/-- [TRLIRNR 35] [TRLIRNR 36.1] [TRLIRNR 39.1] Forma de sujeción de los miembros no residentes. -/
def formaDeSujecionDeLosMiembros : EntidadEnAtribucion → FormaDeSujecion
  | e => if losMiembrosTienenEstablecimientoPermanente e then .medianteEP else .sinEP

example : formaDeSujecionDeLosMiembros
    { constitucion := .espana, desarrollaActividadEconomicaEnEspana := true } =
      FormaDeSujecion.medianteEP := by decide
example : formaDeSujecionDeLosMiembros { constitucion := .espana } =
    FormaDeSujecion.sinEP := by decide
example : laEntidadEsContribuyente { constitucion := .extranjero, tienePresenciaEnEspana := true } =
    true := by decide
example : laEntidadEsContribuyente { constitucion := .espana, tienePresenciaEnEspana := true } =
    false := by decide

/-- Una entidad constituida en España sin actividad económica deja a sus miembros no residentes sin
establecimiento permanente ([TRLIRNR 36.1]). -/
theorem entidad_espanola_sin_actividad :
    formaDeSujecionDeLosMiembros { constitucion := .espana } = .sinEP := by decide

/-- La entidad extranjera con presencia en España es contribuyente aunque sus miembros no lo sean con
establecimiento permanente ([TRLIRNR 38.1]). -/
theorem entidad_extranjera_con_presencia_es_contribuyente :
    laEntidadEsContribuyente { constitucion := .extranjero, tienePresenciaEnEspana := true } = true ∧
      formaDeSujecionDeLosMiembros
        { constitucion := .extranjero, tienePresenciaEnEspana := true } =
          FormaDeSujecion.sinEP := by
  constructor <;> decide

/-- [TRLIRNR 36.2] La entidad debe ingresar a cuenta la diferencia entre la parte de la retención soportada
que corresponde al miembro no residente y la que habría resultado de aplicar el art. 31 directamente sobre
la renta atribuida. -/
def ingresoACuentaDeLaEntidad (retencionQueCorrespondeAlMiembro retencionSegunElArt31 : Centimos) :
    Centimos :=
  restarTruncado retencionQueCorrespondeAlMiembro retencionSegunElArt31

example : ingresoACuentaDeLaEntidad (euros 1900) (euros 2400) = 0 := by decide
example : ingresoACuentaDeLaEntidad (euros 2400) (euros 1900) = euros 500 := by decide

/-- [TRLIRNR 36.3] [TRLIRNR 39.3] En las transmisiones de inmuebles situados en España, el adquirente
practica sobre la parte de la contraprestación que corresponda a los miembros no residentes la retención
del art. 25.2. -/
def retencionSobreLaParteDeLosMiembrosNoResidentes (contraprestacionAcordada : Centimos)
    (parteQueCorrespondeALosNoResidentes : PuntosBasicos) : Centimos :=
  retencionPorTransmisionDeInmueble
    (aplicarPuntosBasicos contraprestacionAcordada parteQueCorrespondeALosNoResidentes) false

example : retencionSobreLaParteDeLosMiembrosNoResidentes (euros 100000) 5000 =
    retencionPorTransmisionDeInmueble (euros 50000) false := by decide
example : retencionSobreLaParteDeLosMiembrosNoResidentes (euros 100000) 5000 = euros 1500 := by
  decide

/-- [TRLIRNR 36.4] El Ministro de Hacienda determina la forma, lugar y plazos de la obligación de ingreso a
cuenta. -/
def elMinistroDeterminaLaFormaYPlazosDelIngresoACuenta : Bool := true

/-- [TRLIRNR 37] Tienen la consideración de entidades en régimen de atribución de rentas las constituidas
en el extranjero cuya naturaleza jurídica sea idéntica o análoga a la de las constituidas de acuerdo con las
leyes españolas. -/
def esEntidadEnAtribucionExtranjera (naturalezaIdenticaOAnálogaALasEspanolas : Bool) : Bool :=
  naturalezaIdenticaOAnálogaALasEspanolas

example : esEntidadEnAtribucionExtranjera true = true := by decide

/-- [TRLIRNR 38.1] Regla 1.ª: la base imponible de la entidad con presencia es la parte de la renta,
cualquiera que sea el lugar de su obtención, determinada conforme al art. 90 del texto refundido del IRPF,
que resulte atribuible a los miembros no residentes. -/
def baseImponibleDeLaEntidadConPresencia (rentaDeterminadaSegunElArt90LIRPF : Centimos)
    (parteAtribuibleALosMiembrosNoResidentes : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos rentaDeterminadaSegunElArt90LIRPF parteAtribuibleALosMiembrosNoResidentes

/-- [TRLIRNR 38.1] Regla 2.ª: la cuota íntegra se determina aplicando el tipo de gravamen que corresponda de
entre los previstos en la normativa del Impuesto sobre Sociedades. -/
def cuotaIntegraDeLaEntidadConPresencia (base : Centimos)
    (tipoDelImpuestoSobreSociedades : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos base tipoDelImpuestoSobreSociedades

/-- [TRLIRNR 38.1] Regla 3.ª: la cuota se minora con las bonificaciones y deducciones que permite el art.
19.4 y con los pagos a cuenta, en la parte correspondiente a los miembros no residentes. -/
def cuotaDeLaEntidadConPresencia (cuotaIntegra bonificacionesYDeducciones pagosACuenta : Centimos) :
    Centimos :=
  restarTruncado (restarTruncado cuotaIntegra bonificacionesYDeducciones) pagosACuenta

/-- [TRLIRNR 38.2] La entidad presenta la declaración informativa del art. 91 del texto refundido del IRPF
por la parte de renta atribuible a los miembros residentes. -/
def presentaDeclaracionInformativaPorLosMiembrosResidentes : Bool := true

/-- [TRLIRNR 38.3] Los contribuyentes del art. 38.1 realizan pagos fraccionados autoliquidando e ingresando
su importe. -/
def obligadaAPagosFraccionados : Bool := true

/-- [TRLIRNR 38.4] Cuando un miembro no residente invoca un convenio de doble imposición, se considera que
las cuotas satisfechas por la entidad fueron satisfechas por él en la parte que le corresponda. -/
def lasCuotasSeConsideranSatisfechasPorLosMiembros : Bool := true

example : baseImponibleDeLaEntidadConPresencia (euros 100000) 4000 = euros 40000 := by decide
example : cuotaIntegraDeLaEntidadConPresencia (euros 40000) 2500 = euros 10000 := by decide
example : cuotaDeLaEntidadConPresencia (euros 10000) (euros 1000) (euros 500) = euros 8500 := by decide

/-- La cuota de la entidad con presencia nunca es negativa aunque las deducciones excedan la cuota íntegra
([TRLIRNR 38.1], regla 3.ª). -/
theorem cuota_entidad_con_presencia_acotada (i d p : Centimos) :
    cuotaDeLaEntidadConPresencia i d p ≤ i :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- Regla de retención de las rentas de las entidades constituidas en el extranjero sin presencia
([TRLIRNR 39.2]). -/
inductive ReglaDeRetencion39 where
  /-- [TRLIRNR 39.2.a] Se acredita al pagador la residencia de los miembros y la proporción en que se les
  atribuye la renta: se aplica a cada miembro la retención de su propio impuesto. -/
  | segunLaResidenciaYProporcionAcreditadas
  /-- [TRLIRNR 39.2.b] No se acreditan: se retiene con arreglo a este impuesto, sin considerar la
  residencia de los miembros ni las exenciones del art. 14, al tipo del art. 25.1. -/
  | segunLasNormasDeEsteImpuesto
  deriving Repr, DecidableEq

/-- [TRLIRNR 39.2] Regla de retención aplicable a las rentas de la entidad sin presencia: la regla a) exige
acreditar la residencia y la proporción; si la entidad está constituida en un paraíso fiscal se aplica en
todo caso la regla b). -/
def reglaDeRetencionDeLaEntidadSinPresencia (seAcreditaResidenciaYProporcion : Bool)
    (esParaisoFiscal : Bool) : ReglaDeRetencion39 :=
  if seAcreditaResidenciaYProporcion && !esParaisoFiscal then .segunLaResidenciaYProporcionAcreditadas
  else .segunLasNormasDeEsteImpuesto

/-- [TRLIRNR 39.2.b] Tipo de retención cuando no se acreditan las circunstancias: el del art. 25.1. -/
def tipoDeRetencionDeLaEntidadSinPresencia (clase : ClaseRenta25) : Option PuntosBasicos :=
  tipoDeGravamen { clase := clase }

/-- [TRLIRNR 39.2] La retención o ingreso a cuenta es deducible de la imposición personal del socio,
heredero, comunero o partícipe, en la misma proporción en que se atribuyan las rentas. -/
def retencionDeducibleDeLaImposicionPersonal (retencion : Centimos)
    (proporcionAtribuida : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos retencion proporcionAtribuida

/-- [TRLIRNR 39.4] Las entidades sin presencia en España no están sometidas a la obligación de información
del art. 91 del texto refundido del IRPF. -/
def sujetaAObligacionDeInformacionDel91LIRPF : Bool := false

example : reglaDeRetencionDeLaEntidadSinPresencia true false =
    ReglaDeRetencion39.segunLaResidenciaYProporcionAcreditadas := by decide
example : reglaDeRetencionDeLaEntidadSinPresencia true true =
    ReglaDeRetencion39.segunLasNormasDeEsteImpuesto := by decide
example : reglaDeRetencionDeLaEntidadSinPresencia false false =
    ReglaDeRetencion39.segunLasNormasDeEsteImpuesto := by decide
example : tipoDeRetencionDeLaEntidadSinPresencia .general = some 2400 := by decide
example : retencionDeducibleDeLaImposicionPersonal (euros 1000) 2500 = euros 250 := by decide
example : sujetaAObligacionDeInformacionDel91LIRPF = false := by decide

/-- La entidad constituida en un paraíso fiscal nunca accede a la regla de retención por la residencia de sus
miembros ([TRLIRNR 39.2] párrafo final). -/
theorem entidad_en_paraiso_siempre_la_regla_b (acredita : Bool) :
    reglaDeRetencionDeLaEntidadSinPresencia acredita true = .segunLasNormasDeEsteImpuesto := by
  cases acredita <;> rfl

/-! ## Capítulo VI: gravamen especial sobre bienes inmuebles de entidades no residentes (arts. 40 a 45) -/

/-- Datos del gravamen especial sobre bienes inmuebles ([TRLIRNR 40] a [TRLIRNR 45]). -/
structure DatosGravamenEspecial where
  /-- La entidad es residente en un país o territorio que tiene la consideración de paraíso fiscal. -/
  residenteEnParaisoFiscal : Bool := false
  /-- Es propietaria o posee en España, por cualquier título, bienes inmuebles. -/
  propietariaOPoseedoraDeInmuebles : Bool := false
  /-- Posee derechos reales de goce o disfrute sobre inmuebles. -/
  poseeDerechosRealesDeGoce : Bool := false
  /-- Es un Estado o institución pública extranjera u organismo internacional. -/
  esEstadoInstitucionPublicaUOrganismoInternacional : Bool := false
  /-- Desarrolla en España, de modo continuado o habitual, explotaciones económicas diferenciables de la
  simple tenencia o arrendamiento del inmueble. -/
  explotacionDiferenciableDeLaSimpleTenencia : Bool := false
  /-- Cotiza en mercados secundarios de valores oficialmente reconocidos. -/
  cotizaEnMercadosSecundariosOficiales : Bool := false
  /-- Existe valor catastral del inmueble. -/
  existeValorCatastral : Bool := true
  /-- Valor catastral, en céntimos. -/
  valorCatastral : Centimos := 0
  /-- Valor determinado conforme al Impuesto sobre el Patrimonio, en céntimos. -/
  valorSegunElImpuestoSobreElPatrimonio : Centimos := 0
  /-- Parte del valor que corresponde a la entidad cuando comparte la titularidad, en puntos básicos. -/
  parteEnLaTitularidad : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [TRLIRNR 40] Están sujetas al gravamen especial las entidades residentes en un paraíso fiscal que sean
propietarias o posean en España, por cualquier título, bienes inmuebles o derechos reales de goce o disfrute
sobre ellos. -/
def sujetoAlGravamenEspecial (d : DatosGravamenEspecial) : Bool :=
  d.residenteEnParaisoFiscal && (d.propietariaOPoseedoraDeInmuebles || d.poseeDerechosRealesDeGoce)

/-- [TRLIRNR 42] No se exige el gravamen especial a los Estados e instituciones públicas extranjeras y
organismos internacionales, a las entidades que desarrollen en España explotaciones económicas
diferenciables de la simple tenencia o arrendamiento del inmueble y a las sociedades que coticen en mercados
secundarios de valores oficialmente reconocidos. -/
def exentoDelGravamenEspecial (d : DatosGravamenEspecial) : Bool :=
  d.esEstadoInstitucionPublicaUOrganismoInternacional || d.explotacionDiferenciableDeLaSimpleTenencia ||
    d.cotizaEnMercadosSecundariosOficiales

/-- [TRLIRNR 40] [TRLIRNR 42] El gravamen especial se exige cuando la entidad está sujeta y no goza de
exención. -/
def exigibleElGravamenEspecial (d : DatosGravamenEspecial) : Bool :=
  sujetoAlGravamenEspecial d && !exentoDelGravamenEspecial d

/-- [TRLIRNR 41.1] [TRLIRNR 41.2] Base imponible: el valor catastral del inmueble o, si no existe, el valor
determinado conforme al Impuesto sobre el Patrimonio, por la parte del valor que corresponda a la entidad
cuando comparte la titularidad. -/
def baseImponibleDelGravamenEspecial (d : DatosGravamenEspecial) : Centimos :=
  let valor := if d.existeValorCatastral then d.valorCatastral else d.valorSegunElImpuestoSobreElPatrimonio
  aplicarPuntosBasicos valor d.parteEnLaTitularidad

/-- [TRLIRNR 43] Tipo del gravamen especial: 3 por ciento. -/
def tipoDelGravamenEspecial : PuntosBasicos := 300

/-- [TRLIRNR 43] Cuota del gravamen especial. -/
def cuotaDelGravamenEspecial (d : DatosGravamenEspecial) : Centimos :=
  aplicarPuntosBasicos (baseImponibleDelGravamenEspecial d) tipoDelGravamenEspecial

/-- [TRLIRNR 44] La cuota del gravamen especial es gasto deducible en la base imponible del impuesto que
corresponda conforme a los artículos anteriores. -/
def cuotaDeducibleComoGasto (cuota : Centimos) : Centimos := cuota

/-- [TRLIRNR 45.1] El gravamen especial se devenga el 31 de diciembre de cada año. -/
def fechaDeDevengoDelGravamenEspecial (anio : Nat) : Fecha := ⟨anio, 12, 31⟩

/-- [TRLIRNR 45.1] Debe declararse e ingresarse en el mes de enero siguiente al devengo. -/
def mesDeDeclaracionDelGravamenEspecial : Nat := 1

/-- [TRLIRNR 45.2] La falta de autoliquidación e ingreso en el plazo del apartado 1 da lugar a la exigibilidad
por el procedimiento de apremio sobre los bienes inmuebles, siendo título suficiente la certificación de la
Administración del vencimiento del plazo voluntario sin ingreso y de su cuantía. -/
def seExigePorApremioSobreLosBienesInmuebles (faltaDeAutoliquidacionEnPlazo : Bool) : Bool :=
  faltaDeAutoliquidacionEnPlazo

/-- [TRLIRNR 45.3] En las transmisiones de inmuebles por entidades sujetas al gravamen especial, los bienes
transmitidos quedan afectos al pago de dicho gravamen. -/
def bienesAfectosAlPagoDelGravamenEspecial : Bool := true

example : exigibleElGravamenEspecial
    { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true } = true := by decide
example : exigibleElGravamenEspecial { propietariaOPoseedoraDeInmuebles := true } = false := by decide
example : exigibleElGravamenEspecial
    { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true,
      cotizaEnMercadosSecundariosOficiales := true } = false := by decide
example : exigibleElGravamenEspecial
    { residenteEnParaisoFiscal := true, poseeDerechosRealesDeGoce := true } = true := by decide
example : baseImponibleDelGravamenEspecial
    { valorCatastral := euros 100000 } = euros 100000 := by decide
example : baseImponibleDelGravamenEspecial
    { existeValorCatastral := false, valorSegunElImpuestoSobreElPatrimonio := euros 120000 } =
      euros 120000 := by decide
example : baseImponibleDelGravamenEspecial
    { valorCatastral := euros 100000, parteEnLaTitularidad := 5000 } = euros 50000 := by decide
example : cuotaDelGravamenEspecial { valorCatastral := euros 100000 } = euros 3000 := by decide
example : tipoDelGravamenEspecial = 300 := by decide
example : cuotaDeducibleComoGasto (euros 3000) = euros 3000 := by decide
example : fechaDeDevengoDelGravamenEspecial 2024 = ⟨2024, 12, 31⟩ := by decide
example : mesDeDeclaracionDelGravamenEspecial = 1 := by decide
example : bienesAfectosAlPagoDelGravamenEspecial = true := by decide
example : seExigePorApremioSobreLosBienesInmuebles true = true := by decide
example : seExigePorApremioSobreLosBienesInmuebles false = false := by decide

/-- Sólo las entidades residentes en paraísos fiscales están sujetas al gravamen especial: una sociedad
alemana con un inmueble en España no lo soporta ([TRLIRNR 40]). -/
theorem solo_paraisos_fiscales (d : DatosGravamenEspecial)
    (h : d.residenteEnParaisoFiscal = false) : exigibleElGravamenEspecial d = false := by
  cases d with
  | mk paraiso inmuebles derechos estado explotacion cotiza existe catastral patrimonio parte =>
    simp_all [exigibleElGravamenEspecial, sujetoAlGravamenEspecial]

/-- El gravamen especial es del 3 por ciento del valor catastral ([TRLIRNR 43]): una entidad de un paraíso
fiscal con un inmueble de 500.000 euros de valor catastral ingresa 15.000 euros al año. -/
theorem tres_por_ciento_del_valor_catastral :
    cuotaDelGravamenEspecial { valorCatastral := euros 500000 } = euros 15000 := by decide

/-- La exención de las sociedades cotizadas del art. 42.c) se aplica aunque la entidad resida en un paraíso
fiscal ([TRLIRNR 42]). -/
theorem cotizadas_exentas :
    exigibleElGravamenEspecial
      { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true,
        cotizaEnMercadosSecundariosOficiales := true } = false := by decide

/-- La base del gravamen especial nunca supera el valor catastral cuando la entidad es titular pleno
([TRLIRNR 41.2]). -/
theorem base_no_excede_el_valor_catastral (d : DatosGravamenEspecial)
    (h : d.parteEnLaTitularidad ≤ 10000) :
    baseImponibleDelGravamenEspecial d ≤ d.valorCatastral + d.valorSegunElImpuestoSobreElPatrimonio := by
  cases d with
  | mk paraiso inmuebles derechos estado explotacion cotiza existe catastral patrimonio parte =>
    simp_all [baseImponibleDelGravamenEspecial]
    split
    · exact Nat.le_trans (aplicarPuntosBasicos_le_importe catastral parte h) (Nat.le_add_right _ _)
    · exact Nat.le_trans (aplicarPuntosBasicos_le_importe patrimonio parte h) (Nat.le_add_left _ _)

/-! ## Capítulo VII: opción para contribuyentes residentes en otros Estados miembros de la Unión
Europea (art. 46) -/

/-- Datos de la opción del art. 46. -/
structure DatosOpcion46 where
  /-- Estado de residencia del contribuyente. -/
  estado : Estado := {}
  /-- El contribuyente es persona física. -/
  esPersonaFisica : Bool := true
  /-- Se acredita que tiene fijado su domicilio o residencia habitual en un Estado miembro de la Unión
  Europea ([TRLIRNR 46.1]). -/
  domicilioAcreditado : Bool := false
  /-- Totalidad de la renta obtenida durante el ejercicio, en céntimos ([TRLIRNR 46.1.a]). -/
  rentaTotalMundial : Centimos := 0
  /-- Rentas del trabajo y de actividades económicas obtenidas en España durante el ejercicio, en céntimos
  ([TRLIRNR 46.1.a]). -/
  rentaDelTrabajoYActividadesEnEspana : Centimos := 0
  /-- Renta obtenida durante el ejercicio en España, en céntimos ([TRLIRNR 46.1.b]). -/
  rentaEnEspana : Centimos := 0
  /-- Renta obtenida fuera de España, en céntimos ([TRLIRNR 46.1.b]). -/
  rentaFueraDeEspana : Centimos := 0
  /-- Mínimo personal y familiar que le habría correspondido de haber sido residente en España, en céntimos
  ([TRLIRNR 46.1.b]). -/
  minimoPersonalYFamiliar : Centimos := 0
  /-- Las rentas han tributado efectivamente durante el período por este impuesto ([TRLIRNR 46.1]). -/
  tributaronEfectivamentePorEsteImpuesto : Bool := false
  /-- El contribuyente forma parte de una unidad familiar del art. 84.1 del texto refundido del IRPF
  ([TRLIRNR 46.8]). -/
  formaParteDeUnaUnidadFamiliar : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 46.1.a] El contribuyente obtuvo en España, por rendimientos del trabajo y de actividades
económicas, como mínimo el 75 por ciento de la totalidad de su renta, y esas rentas tributaron efectivamente
por este impuesto. La comparación se hace con productos cruzados para que el truncamiento no altere el
resultado. -/
def cumpleLaLetraADel461 (d : DatosOpcion46) : Bool :=
  d.rentaTotalMundial * 75 ≤ d.rentaDelTrabajoYActividadesEnEspana * 100 &&
    d.tributaronEfectivamentePorEsteImpuesto

/-- [TRLIRNR 46.1.b] La renta obtenida en España fue inferior al 90 por ciento del mínimo personal y familiar
y la obtenida fuera de España fue asimismo inferior a ese mínimo, con tributación efectiva por este impuesto.
«Inferior» es estrictamente menor. -/
def cumpleLaLetraBDel461 (d : DatosOpcion46) : Bool :=
  d.rentaEnEspana * 100 < d.minimoPersonalYFamiliar * 90 &&
    d.rentaFueraDeEspana < d.minimoPersonalYFamiliar &&
      d.tributaronEfectivamentePorEsteImpuesto

/-- [TRLIRNR 46.1] [TRLIRNR 46.7] [TRLIRNR 46.9] Puede optar la persona física residente en otro Estado
miembro de la Unión Europea —o en un Estado del Espacio Económico Europeo con efectivo intercambio de
información— que acredite su domicilio y cumpla la letra a) o la letra b). No puede optar el residente en un
paraíso fiscal. -/
def puedeOptar (d : DatosOpcion46) : Bool :=
  d.esPersonaFisica && ResidenteUEOEEEConIntercambio d.estado && d.domicilioAcreditado &&
    !d.estado.paraisoFiscal && (cumpleLaLetraADel461 d || cumpleLaLetraBDel461 d)

/-- [TRLIRNR 46] Predicado de la opción del art. 46. -/
def PuedeOptar (d : DatosOpcion46) : Prop := puedeOptar d = true

instance (d : DatosOpcion46) : Decidable (PuedeOptar d) := by
  unfold PuedeOptar
  infer_instance

/-- [TRLIRNR 46.3] Tipo medio de gravamen resultante de aplicar las normas del IRPF a la totalidad de las
rentas, expresado en puntos básicos y por tanto con dos decimales. -/
def tipoMedioDeGravamen (cuotaSegunElIRPF rentaTotalMundial : Centimos) : PuntosBasicos :=
  if rentaTotalMundial = 0 then 0 else cuotaSegunElIRPF * 10000 / rentaTotalMundial

/-- [TRLIRNR 46.4] Cuota tributaria de la opción: el tipo medio aplicado a la parte de base liquidable
correspondiente a las rentas obtenidas en España. -/
def cuotaDeLaOpcion (tipoMedio : PuntosBasicos) (baseLiquidableEnEspana : Centimos) : Centimos :=
  aplicarPuntosBasicos baseLiquidableEnEspana tipoMedio

/-- [TRLIRNR 46.2] La renta gravable es la totalidad de las rentas obtenidas en España, computadas por sus
importes netos conforme al texto refundido del IRPF. -/
def rentaGravableDeLaOpcion (rentasNetasObtenidasEnEspana : Centimos) : Centimos :=
  rentasNetasObtenidasEnEspana

/-- [TRLIRNR 46.6] Quienes se acogen al régimen opcional no pierden su condición de contribuyentes por este
impuesto. -/
def laOpcionHacePerderLaCondicionDeContribuyente : Bool := false

/-- [TRLIRNR 46.5] El período impositivo y el devengo de la opción se rigen por el texto refundido del IRPF. -/
def rinjenPorElIRPFElPeriodoYElDevengo : Bool := true

/-- [TRLIRNR 46.8] Los contribuyentes que formen parte de una unidad familiar pueden solicitar que se les
apliquen las normas de tributación conjunta del título VI del texto refundido del IRPF. -/
def puedeSolicitarTributacionConjunta (formaParteDeUnaUnidadFamiliar : Bool) : Bool :=
  formaParteDeUnaUnidadFamiliar

/-- [TRLIRNR 46.10] El contenido del régimen opcional se desarrolla reglamentariamente. -/
def elRegimenOpcionalSeDesarrollaReglamentariamente : Bool := true

/-- Un residente en Francia con 100.000 euros de renta, de los que 80.000 son rendimientos del trabajo
obtenidos en España que tributaron por este impuesto, cumple la letra a) del art. 46.1. -/
def opcionFrancesaCompleta : DatosOpcion46 where
  estado := { zona := .unionEuropea }
  domicilioAcreditado := true
  rentaTotalMundial := euros 100000
  rentaDelTrabajoYActividadesEnEspana := euros 80000
  tributaronEfectivamentePorEsteImpuesto := true

example : PuedeOptar opcionFrancesaCompleta := by decide
example :
    ¬ PuedeOptar
      { opcionFrancesaCompleta with rentaDelTrabajoYActividadesEnEspana := euros 74000 } := by
  decide
example :
    PuedeOptar
      { opcionFrancesaCompleta with rentaDelTrabajoYActividadesEnEspana := euros 75000 } := by
  decide
example : ¬ PuedeOptar { opcionFrancesaCompleta with estado := { zona := .tercerEstado } } := by decide
example : ¬ PuedeOptar { opcionFrancesaCompleta with domicilioAcreditado := false } := by decide
example :
    ¬ PuedeOptar
      { opcionFrancesaCompleta with
          estado := { zona := .unionEuropea, paraisoFiscal := true } } := by
  decide
example : ¬ PuedeOptar { opcionFrancesaCompleta with tributaronEfectivamentePorEsteImpuesto := false } := by
  decide

/-- Con renta mundial de 10.000 euros, 1.000 en España (10 por ciento del mínimo de 12.000), 4.000 fuera —
ambas por debajo del mínimo— el contribuyente cumple la letra b) del art. 46.1 ([TRLIRNR 46.1.b]). -/
example :
    PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 10000, rentaEnEspana := euros 1000,
        rentaFueraDeEspana := euros 4000, minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } := by decide

/-- [TRLIRNR 46.1.b] Con la misma renta en España pero con renta fuera de España igual al mínimo ya no se
cumple la letra b): la comparación es estricta. -/
example :
    ¬ PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 13000, rentaEnEspana := euros 1000,
        rentaFueraDeEspana := euros 12000, minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } := by decide

/-- El residente en un paraíso fiscal no puede optar por tributar como contribuyente del IRPF ([TRLIRNR
46.7]). -/
theorem paraiso_no_opta (d : DatosOpcion46) (h : d.estado.paraisoFiscal = true) :
    puedeOptar d = false := by
  simp [puedeOptar, h]

/-- El umbral de la letra a) es del 75 por ciento: con 74.999 euros de rendimientos del trabajo sobre una renta
mundial de 100.000 euros no se alcanza ([TRLIRNR 46.1.a]). -/
theorem setenta_y_cinco_por_ciento_no_alcanza :
    cumpleLaLetraADel461
      { rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 74999,
        tributaronEfectivamentePorEsteImpuesto := true } = false := by decide

/-- Con 75.000 euros exactos sí se alcanza el 75 por ciento de la letra a) ([TRLIRNR 46.1.a]). -/
theorem setenta_y_cinco_por_ciento_alcanza :
    cumpleLaLetraADel461
      { rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := true } = true := by decide

/-- La opción del art. 46 no priva de la condición de contribuyente por este impuesto ([TRLIRNR 46.6]). -/
theorem la_opcion_no_cambia_la_condicion :
    laOpcionHacePerderLaCondicionDeContribuyente = false := by decide

/-- El tipo medio del art. 46.3 se expresa con dos decimales: una cuota de 3.000 euros sobre una renta mundial
de 20.000 euros da el 15,00 por ciento ([TRLIRNR 46.3]). -/
theorem tipo_medio_con_dos_decimales :
    tipoMedioDeGravamen (euros 3000) (euros 20000) = 1500 := by decide

example : tipoMedioDeGravamen (euros 3000) 0 = 0 := by decide
example : cuotaDeLaOpcion 1500 (euros 20000) = euros 3000 := by decide

/-! ## Capítulo VIII: otras disposiciones (arts. 47 a 53) -/

/-- [TRLIRNR 47] En caso de fallecimiento del contribuyente, los sucesores quedan obligados a cumplir las
obligaciones tributarias pendientes del causante. -/
def respondenLosSucesores (hayFallecimiento : Bool) : Bool := hayFallecimiento

/-- [TRLIRNR 47] La sucesión excluye las sanciones. -/
def lasSancionesSeTransmitenALosSucesores : Bool := false

example : respondenLosSucesores true = true := by decide
example : lasSancionesSeTransmitenALosSucesores = false := by decide

/-- Los herederos responden de la deuda del causante pero no de sus sanciones ([TRLIRNR 47]). -/
theorem sucesion_sin_sanciones :
    lasSancionesSeTransmitenALosSucesores = false ∧ respondenLosSucesores true = true := by
  constructor <;> decide

/-- [TRLIRNR 48] Las deudas por este impuesto tienen la misma consideración que las del art. 1365 del Código
Civil: los bienes gananciales responden directamente frente a la Hacienda pública. -/
def respondenLosBienesGananciales : Bool := true

example : respondenLosBienesGananciales = true := by decide

/-- [TRLIRNR 49] Las infracciones tributarias de este impuesto se califican y sancionan conforme a la Ley
58/2003, General Tributaria. -/
def normaSancionadora : String := "Ley 58/2003, de 17 de diciembre, General Tributaria"

/-- [TRLIRNR 50] La jurisdicción contencioso-administrativa, previo agotamiento de la vía
económico-administrativa, es la única competente. -/
inductive OrdenJurisdiccional where
  /-- Orden contencioso-administrativo. -/
  | contenciosoAdministrativo
  /-- Orden civil. -/
  | civil
  /-- Orden social. -/
  | social
  deriving Repr, DecidableEq

/-- [TRLIRNR 50] Orden jurisdiccional competente. -/
def ordenJurisdiccionalCompetente : OrdenJurisdiccional := .contenciosoAdministrativo

/-- [TRLIRNR 50] Se exige el previo agotamiento de la vía económico-administrativa. -/
def exigeAgotarLaViaEconomicoAdministrativa : Bool := true

example : ordenJurisdiccionalCompetente = .contenciosoAdministrativo := by decide
example : exigeAgotarLaViaEconomicoAdministrativa = true := by decide

/-- [TRLIRNR 51.1] Los órganos de gestión pueden girar liquidación provisional conforme a los arts. 133 y 139
de la Ley 58/2003. -/
def puedeGirarseLiquidacionProvisional : Bool := true

/-- [TRLIRNR 51.2] La liquidación provisional se entiende sin perjuicio de la posterior comprobación e
investigación. -/
def laLiquidacionProvisionalImpideLaComprobacion : Bool := false

example : laLiquidacionProvisionalImpideLaComprobacion = false := by decide

/-- Datos del art. 52 sobre los pagos a cuenta del IRPF practicados antes del cambio de residencia. -/
structure DatosArt52 where
  /-- El contribuyente adquiere su condición por cambio de residencia. -/
  adquiereLaCondicionPorCambioDeResidencia : Bool := false
  /-- Los pagos a cuenta corresponden a rentas sujetas a este impuesto percibidas por el contribuyente. -/
  losPagosCorrespondenARentasSujetasAEsteImpuesto : Bool := true
  /-- Se ha acreditado ante la Administración el cambio de residencia. -/
  seAcreditoElCambioDeResidencia : Bool := false
  deriving Repr, DecidableEq

/-- [TRLIRNR 52] Los pagos a cuenta del IRPF practicados desde el inicio del año hasta que se acredite el
cambio de residencia tienen la consideración de retenciones o ingresos a cuenta de este impuesto cuando
correspondan a rentas sujetas a él. -/
def losPagosDelIRPFSonRetencionesDeEsteImpuesto (d : DatosArt52) : Bool :=
  d.adquiereLaCondicionPorCambioDeResidencia && d.losPagosCorrespondenARentasSujetasAEsteImpuesto

example : losPagosDelIRPFSonRetencionesDeEsteImpuesto {} = false := by decide
example : losPagosDelIRPFSonRetencionesDeEsteImpuesto
    { adquiereLaCondicionPorCambioDeResidencia := true } = true := by decide

/-- [TRLIRNR 53.1] Reglamentariamente puede establecerse la obligación de efectuar pagos a cuenta a cargo del
transmitente de acciones y participaciones de instituciones de inversión colectiva, con el límite del 20 por
ciento de la renta obtenida. -/
def limiteDelPagoACuentaEnInstitucionesDeInversionColectiva (rentaObtenida : Centimos) : Centimos :=
  aplicarPuntosBasicos rentaObtenida 2000

/-- Soporte del rendimiento implícito del capital mobiliario ([TRLIRNR 53.2]). -/
inductive SoporteDelRendimientoImplicito where
  /-- Activos financieros sobre los que reglamentariamente se hubiera establecido la obligación de
  retener. -/
  | activoFinancieroConObligacionDeRetener
  /-- Operaciones que no se documenten en títulos. -/
  | operacionNoDocumentadaEnTitulos
  /-- Transmisiones encargadas a una institución financiera. -/
  | transmisionEncargadaAUnaInstitucionFinanciera
  /-- Cualquier otro supuesto. -/
  | otroSupuesto
  deriving Repr, DecidableEq

/-- Quién debe practicar la retención sobre los rendimientos implícitos ([TRLIRNR 53.2]). -/
inductive RetenedorDelRendimientoImplicito where
  /-- La entidad emisora o las instituciones financieras encargadas de la operación. -/
  | entidadEmisoraOInstitucionesFinancierasEncargadas
  /-- El banco, caja o entidad que actúe por cuenta del transmitente. -/
  | bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  /-- El fedatario público que intervenga. -/
  | fedatarioPublico
  deriving Repr, DecidableEq

/-- [TRLIRNR 53.2] Retenedor según el soporte del rendimiento implícito. -/
def retenedorDelRendimientoImplicito : SoporteDelRendimientoImplicito → RetenedorDelRendimientoImplicito
  | .activoFinancieroConObligacionDeRetener => .entidadEmisoraOInstitucionesFinancierasEncargadas
  | .operacionNoDocumentadaEnTitulos => .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  | .transmisionEncargadaAUnaInstitucionFinanciera => .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  | .otroSupuesto => .fedatarioPublico

/-- [TRLIRNR 53.3] Cuando el emisor o las instituciones financieras no deban efectuar el reembolso al tenedor,
deben constituir depósito a disposición de la autoridad judicial. -/
def depositoADisposicionDeLaAutoridadJudicial : Bool := true

/-- [TRLIRNR 53.4] Los fedatarios públicos y las entidades y establecimientos financieros comunican a la
Administración las operaciones sobre efectos públicos, valores y activos financieros. -/
def obligadoAComunicarLasOperacionesSobreValores : Bool := true

/-- [TRLIRNR 53.6] Los apartados 2 y 3 del art. 53 se aplican también a la obligación de retener o ingresar a
cuenta que se establezca reglamentariamente respecto de las transmisiones de activos financieros de rendimiento
explícito. -/
def aplicaAlRendimientoExplicito (esActivoFinancieroDeRendimientoExplicito : Bool) : Bool :=
  esActivoFinancieroDeRendimientoExplicito

/-- [TRLIRNR 53.5] Debe comunicarse la emisión de certificados, resguardos o documentos representativos de la
adquisición de metales u objetos preciosos, timbres de valor filatélico o piezas de numismática. -/
def obligadoAComunicarLosCertificadosDeMetalesYTimbres : Bool := true

example : limiteDelPagoACuentaEnInstitucionesDeInversionColectiva (euros 10000) = euros 2000 := by
  decide
example : retenedorDelRendimientoImplicito .operacionNoDocumentadaEnTitulos =
    RetenedorDelRendimientoImplicito.bancoCajaOEntidadQueActuaPorCuentaDelTransmitente := by decide
example : retenedorDelRendimientoImplicito .otroSupuesto =
    RetenedorDelRendimientoImplicito.fedatarioPublico := by decide
example : depositoADisposicionDeLaAutoridadJudicial = true := by decide
example : aplicaAlRendimientoExplicito true = true := by decide
example : aplicaAlRendimientoExplicito false = false := by decide

/-- En los supuestos no recogidos en los párrafos anteriores del art. 53.2 es obligatoria la intervención de
fedatario público, que practica la retención ([TRLIRNR 53.2.c]). -/
theorem el_fedatario_retiene_en_los_demas_supuestos :
    retenedorDelRendimientoImplicito .otroSupuesto = .fedatarioPublico := by decide

/-- El pago a cuenta de las instituciones de inversión colectiva no excede del 20 por ciento de la renta
obtenida ([TRLIRNR 53.1]). -/
theorem pago_a_cuenta_acotado (renta : Centimos) :
    limiteDelPagoACuentaEnInstitucionesDeInversionColectiva renta ≤ renta :=
  aplicarPuntosBasicos_le_importe renta 2000 (by decide)

/-! ## Disposiciones que modulan los artículos anteriores -/

/-- [TRLIRNR DA1.6.2.º] Garantías admisibles para obtener la suspensión automática del ingreso de la deuda en
un procedimiento amistoso. -/
inductive GarantiaAceptable where
  /-- Depósito de dinero o valores públicos. -/
  | depositoDeDineroOValoresPublicos
  /-- Aval o fianza de carácter solidario de entidad de crédito o sociedad de garantía recíproca. -/
  | avalOFianzaSolidaria
  /-- Certificado de seguro de caución. -/
  | certificadoDeSeguroDeCaucion
  /-- Hipoteca sobre un inmueble. -/
  | hipoteca
  /-- Aval personal de un socio. -/
  | avalPersonalDeUnSocio
  deriving Repr, DecidableEq

/-- [TRLIRNR DA1.6.2.º] Las garantías admisibles son «exclusivamente» el depósito de dinero o valores
públicos, el aval o fianza solidaria de entidad de crédito o sociedad de garantía recíproca y el certificado
de seguro de caución. -/
def esGarantiaAdmisibleParaLaSuspension : GarantiaAceptable → Bool
  | .depositoDeDineroOValoresPublicos => true
  | .avalOFianzaSolidaria => true
  | .certificadoDeSeguroDeCaucion => true
  | _ => false

/-- [TRLIRNR DA1.6.3.º] Si el procedimiento amistoso no se refiere a la totalidad de la deuda, la suspensión se
limita al importe afectado. -/
def importeSuspendido (importeAfectadoPorElProcedimiento importeTotalDeLaDeuda : Centimos) : Centimos :=
  minCentimos importeAfectadoPorElProcedimiento importeTotalDeLaDeuda

/-- [TRLIRNR DA1.5] No puede interponerse recurso alguno contra los acuerdos de los procedimientos amistosos,
sin perjuicio de los recursos contra los actos administrativos que los apliquen. -/
def cabeRecursoContraElAcuerdoAmistoso : Bool := false

example : esGarantiaAdmisibleParaLaSuspension .depositoDeDineroOValoresPublicos = true := by decide
example : esGarantiaAdmisibleParaLaSuspension .hipoteca = false := by decide
example : esGarantiaAdmisibleParaLaSuspension .avalPersonalDeUnSocio = false := by decide
example : importeSuspendido (euros 1000) (euros 5000) = euros 1000 := by decide
example : cabeRecursoContraElAcuerdoAmistoso = false := by decide

/-- La lista «exclusiva» del art. DA1.6.2.º no admite garantías distintas de las tres previstas ([TRLIRNR
DA1.6.2.º]). -/
theorem hipoteca_no_suspende : esGarantiaAdmisibleParaLaSuspension .hipoteca = false := by decide

/-- [TRLIRNR DA2] La disposición adicional segunda está suprimida por el art. 2.11 de la Ley 26/2014, de 27 de
noviembre: no queda regla que formalizar.

Interpretación: se cita aquí para dejar constancia de que el hueco de numeración no es un olvido de este
módulo.
Caso: una consulta sobre el régimen de las rentas obtenidas por establecimientos permanentes de entidades
residentes en otro Estado miembro con anterioridad a 2015 encuentra la disposición suprimida.
Fuente: TRLIRNR (BOE-A-2004-4527) disposición adicional segunda, «(Suprimida)». -/
def disposicionAdicionalSegundaSuprimida : Bool := true

/-- [TRLIRNR DA3] En los ejercicios 2012, 2013 y 2014 el tipo del 19 por ciento de los arts. 19.2 y 25.1.f) se
eleva al 21 por ciento y el del 24 por ciento del art. 25.1.a) al 24,75 por ciento. -/
def tipoElevadoDeLosEjercicios2012a2014 (tipo : PuntosBasicos) (anio : Nat) : PuntosBasicos :=
  if anio = 2012 || anio = 2013 || anio = 2014 then
    match tipo with
    | 1900 => 2100
    | 2400 => 2475
    | t => t
  else tipo

example : tipoElevadoDeLosEjercicios2012a2014 1900 2012 = 2100 := by decide
example : tipoElevadoDeLosEjercicios2012a2014 2400 2013 = 2475 := by decide
example : tipoElevadoDeLosEjercicios2012a2014 1900 2015 = 1900 := by decide

/-- Fuera de los ejercicios 2012 a 2014 rige el tipo de la ley sin la elevación de la disposición adicional
tercera ([TRLIRNR DA3]). -/
theorem sin_elevacion_fuera_de_2012_a_2014 (tipo : PuntosBasicos) :
    tipoElevadoDeLosEjercicios2012a2014 tipo 2024 = tipo := by
  unfold tipoElevadoDeLosEjercicios2012a2014
  simp

/-- [TRLIRNR DA4] Están exentas en un 50 por ciento las ganancias patrimoniales obtenidas sin establecimiento
permanente derivadas de la enajenación de bienes inmuebles urbanos situados en España adquiridos desde la
entrada en vigor del Real Decreto-ley 18/2012 hasta el 31 de diciembre de 2012. -/
def gananciaExentaDeLaDisposicionAdicionalCuarta (ganancia : Centimos)
    (adquiridoEnElPeriodo : Bool) (concurrenLasCircunstanciasExcluyentes : Bool) : Centimos :=
  if adquiridoEnElPeriodo && !concurrenLasCircunstanciasExcluyentes then aplicarPuntosBasicos ganancia 5000
  else 0

example : gananciaExentaDeLaDisposicionAdicionalCuarta (euros 10000) true false = euros 5000 := by
  decide
example : gananciaExentaDeLaDisposicionAdicionalCuarta (euros 10000) false false = 0 := by decide
example : gananciaExentaDeLaDisposicionAdicionalCuarta (euros 10000) true true = 0 := by decide

/-- [TRLIRNR DA5.1] Están sujetos a este impuesto mediante un gravamen especial los premios incluidos en el
apartado 1.a) de la disposición adicional trigésima tercera de la Ley 35/2006 obtenidos por contribuyentes sin
mediación de establecimiento permanente.

Simplificación: qué premios caen en el apartado 1.a) de esa disposición adicional y en qué términos lo fija el
texto del IRPF, que este módulo no reformaliza, de modo que entra como dato.
Caso: un premio de lotería obtenido por un no residente sin establecimiento permanente queda sujeto al
gravamen especial; el mismo premio obtenido con mediación de establecimiento permanente no entra en la
disposición adicional quinta.
Fuente: TRLIRNR disposición adicional quinta, apartado 1 (BOE-A-2004-4527): «obtenidos por contribuyentes sin
mediación de establecimiento permanente». -/
def premioSujetoAlGravamenEspecial (esPremioDelApartado1aDeLaDisposicionAdicionalTrigintaTresLIRPF
    sinEstablecimientoPermanente : Bool) : Bool :=
  esPremioDelApartado1aDeLaDisposicionAdicionalTrigintaTresLIRPF && sinEstablecimientoPermanente

/-- [TRLIRNR DA5.2] Porcentaje de retención o ingreso a cuenta del gravamen especial sobre los premios de
determinadas loterías y apuestas: 20 por ciento. -/
def tipoDeRetencionDeLosPremios : PuntosBasicos := 2000

/-- [TRLIRNR DA5.2] Retención o ingreso a cuenta del gravamen especial sobre premios. -/
def retencionDelGravamenSobrePremios (baseImponibleDelGravamen : Centimos) : Centimos :=
  aplicarPuntosBasicos baseImponibleDelGravamen tipoDeRetencionDeLosPremios

/-- [TRLIRNR DA5.3] No hay obligación de declarar por el premio cuando su cuantía fue inferior al importe
exento o cuando se practicó la retención o el ingreso a cuenta. -/
def debeDeclararseElPremio (importeInferiorAlExento retencionPracticada : Bool) : Bool :=
  !importeInferiorAlExento && !retencionPracticada

/-- [TRLIRNR DA5.4] Cuando se hayan ingresado en el Tesoro cantidades o soportado retenciones a cuenta por el
gravamen especial en cuantía superior a la que resulte de aplicar el convenio para evitar la doble
imposición, puede solicitarse la aplicación del convenio y la devolución consiguiente del exceso.

Simplificación: las condiciones de la solicitud se fijan reglamentariamente y no se modelan; se modela el
derecho al exceso y su cuantía, que es lo que fija el apartado.
Caso: con 2.000 euros ingresados por el gravamen especial y 1.500 euros de cuota según el convenio, la
devolución es de 500 euros; si no procede el convenio, la devolución es 0.
Fuente: TRLIRNR disposición adicional quinta, apartado 4 (BOE-A-2004-4527): «en cuantías superiores a las que
se deriven de la aplicación de un convenio para evitar la doble imposición, se podrá solicitar dicha
aplicación y la devolución consiguiente». -/
def devolucionDelExcesoPorElConvenio (ingresadoOSoportado cuotaSegunElConvenio : Centimos)
    (procedeElConvenio : Bool) : Centimos :=
  if procedeElConvenio then restarTruncado ingresadoOSoportado cuotaSegunElConvenio else 0

/-- [TRLIRNR DA5.5] En el ámbito de este impuesto los premios de la disposición adicional quinta sólo pueden ser
gravados por ese gravamen especial. -/
def elPremioSeGravaSoloPorElGravamenEspecial : Bool := true

example : retencionDelGravamenSobrePremios (euros 10000) = euros 2000 := by decide
example : debeDeclararseElPremio true false = false := by decide
example : debeDeclararseElPremio false true = false := by decide
example : debeDeclararseElPremio false false = true := by decide
example : premioSujetoAlGravamenEspecial true true = true := by decide
example : premioSujetoAlGravamenEspecial true false = false := by decide
example : premioSujetoAlGravamenEspecial false true = false := by decide
example : devolucionDelExcesoPorElConvenio (euros 2000) (euros 1500) true = euros 500 := by decide
example : devolucionDelExcesoPorElConvenio (euros 2000) (euros 2000) true = 0 := by decide
example : devolucionDelExcesoPorElConvenio (euros 2000) (euros 1500) false = 0 := by decide

/-- El gravamen especial sobre los premios exige que el contribuyente los obtenga sin mediación de
establecimiento permanente ([TRLIRNR DA5.1]). -/
theorem premio_gravado_solo_sin_establecimiento_permanente
    (esPremioDelApartado1a sinEstablecimientoPermanente : Bool)
    (h : premioSujetoAlGravamenEspecial esPremioDelApartado1a sinEstablecimientoPermanente = true) :
    sinEstablecimientoPermanente = true := by
  cases esPremioDelApartado1a <;> cases sinEstablecimientoPermanente <;>
    simp [premioSujetoAlGravamenEspecial] at h ⊢

/-- Si no hay exceso sobre la cuota del convenio no hay devolución que solicitar ([TRLIRNR DA5.4]). -/
theorem sin_exceso_no_hay_devolucion (ingresado cuotaSegunElConvenio : Centimos)
    (h : ingresado ≤ cuotaSegunElConvenio) (procedeElConvenio : Bool) :
    devolucionDelExcesoPorElConvenio ingresado cuotaSegunElConvenio procedeElConvenio = 0 := by
  cases procedeElConvenio
  · simp [devolucionDelExcesoPorElConvenio]
  · simp [devolucionDelExcesoPorElConvenio, restarTruncado, Nat.sub_eq_zero_of_le h]

/-- Lo ingresado por el gravamen especial se reparte entre la cuota del convenio y la devolución del exceso,
sin que la devolución altere lo ingresado ([TRLIRNR DA5.4]). -/
theorem convenio_mas_devolucion_igual_a_lo_ingresado (ingresado cuotaSegunElConvenio : Centimos)
    (h : cuotaSegunElConvenio ≤ ingresado) :
    cuotaSegunElConvenio + devolucionDelExcesoPorElConvenio ingresado cuotaSegunElConvenio true = ingresado := by
  simp [devolucionDelExcesoPorElConvenio, restarTruncado, Nat.add_sub_of_le h]

/-- [TRLIRNR DA6.1.º] Cuando el convenio permite deducir gastos estimados por operaciones internas, no se aplica
la no deducibilidad de los pagos a la casa central del art. 18.1.a). -/
def seAplicaElArt181a (elConvenioPermiteDeducirGastosEstimados : Bool) : Bool :=
  !elConvenioPermiteDeducirGastosEstimados

/-- [TRLIRNR DA6.2.º] Los rendimientos imputados a la casa central que se correspondan con esos gastos estimados
se consideran rentas obtenidas en territorio español sin mediación de establecimiento permanente. -/
def seConsideranRentasObtenidasEnEspana (elConvenioPermiteDeducirGastosEstimados : Bool) : Bool :=
  elConvenioPermiteDeducirGastosEstimados

/-- [TRLIRNR DA6.3.º] El impuesto correspondiente a los rendimientos imputados se devenga el 31 de diciembre de
cada año. -/
def fechaDeDevengoDeLosRendimientosImputados (anio : Nat) : Fecha := ⟨anio, 12, 31⟩

/-- [TRLIRNR DA6.4.º] El establecimiento permanente está obligado a practicar retención e ingreso a cuenta por
los rendimientos imputados conforme al art. 31. -/
def elEPRetienePorLosRendimientosImputados : Bool := true

example : seAplicaElArt181a true = false := by decide
example : seConsideranRentasObtenidasEnEspana true = true := by decide
example : elEPRetienePorLosRendimientosImputados = true := by decide

/-- [TRLIRNR DA7.1] Pueden excluirse de gravamen las ganancias patrimoniales de los contribuyentes residentes en
un Estado miembro de la Unión Europea por la transmisión de la que haya sido su vivienda habitual en España,
siempre que el importe total obtenido se reinvierta en una nueva vivienda habitual; si se reinvierte menos, sólo
se excluye la parte proporcional. -/
def gananciaExcluidaPorReinversion (ganancia importePercibido importeReinvertido : Centimos) : Centimos :=
  if importePercibido = 0 then 0
  else
    aplicarPuntosBasicos ganancia
      (minCentimos importeReinvertido importePercibido * 10000 / importePercibido)

example : gananciaExcluidaPorReinversion (euros 20000) (euros 200000) (euros 200000) = euros 20000 := by
  decide
example : gananciaExcluidaPorReinversion (euros 20000) (euros 200000) (euros 100000) = euros 10000 := by
  decide
example : gananciaExcluidaPorReinversion (euros 20000) (euros 200000) (euros 50000) = euros 5000 := by
  decide
example : gananciaExcluidaPorReinversion (euros 20000) 0 (euros 50000) = 0 := by decide

/-- [TRLIRNR DA7.3] La exención por reinversión no excluye las obligaciones que acompañan a la transmisión: la
retención del art. 25.2 y la presentación de la declaración e ingreso de la deuda del art. 28.1 se aplican
también a la ganancia excluida de gravamen. -/
def subsistenLaRetencionYLaDeclaracionEnLaReinversion : Bool := true

/-- [TRLIRNR DA7.3] La reinversión, total o parcial, que se haya producido con anterioridad a la fecha en la que
deba presentarse la declaración puede tenerse en cuenta para determinar la deuda tributaria; la posterior, no. -/
def laReinversionSeComputaEnLaDeuda (reinversionAnteriorALaFechaDeLaDeclaracion : Bool) : Bool :=
  reinversionAnteriorALaFechaDeLaDeclaracion

example : subsistenLaRetencionYLaDeclaracionEnLaReinversion = true := by decide
example : laReinversionSeComputaEnLaDeuda true = true := by decide
example : laReinversionSeComputaEnLaDeuda false = false := by decide

/-- Sólo se computa para la deuda tributaria la reinversión anterior a la presentación de la declaración
([TRLIRNR DA7.3]). -/
theorem solo_se_computa_la_reinversion_anterior (reinversionAnteriorALaDeclaracion : Bool) :
    laReinversionSeComputaEnLaDeuda reinversionAnteriorALaDeclaracion = true ↔
      reinversionAnteriorALaDeclaracion = true := by
  cases reinversionAnteriorALaDeclaracion <;> decide

/-- Aunque la ganancia quede íntegramente excluida por reinversión, la retención del 3 por ciento del
adquirente y la declaración del art. 28.1 se practican sobre la transmisión ([TRLIRNR DA7.3], [TRLIRNR 25.2]
y [TRLIRNR 28.1]). -/
theorem la_reinversion_no_exime_de_la_retencion :
    gananciaExcluidaPorReinversion (euros 20000) (euros 300000) (euros 300000) = euros 20000 ∧
      retencionPorTransmisionDeInmueble (euros 300000) false = euros 9000 ∧
      subsistenLaRetencionYLaDeclaracionEnLaReinversion = true := by
  refine ⟨?_, ?_, rfl⟩ <;> decide

/-- [TRLIRNR DA7.4] La exención por reinversión se aplica igualmente a los contribuyentes residentes en un
Estado del Espacio Económico Europeo con efectivo intercambio de información. -/
def aplicaLaExencionPorReinversion (estado : Estado) : Bool :=
  ResidenteUEOEEEConIntercambio estado

example : aplicaLaExencionPorReinversion { zona := .unionEuropea } = true := by decide
example : aplicaLaExencionPorReinversion { zona := .tercerEstado } = false := by decide

/-- [TRLIRNR DA8] Las referencias del texto refundido al Espacio Económico Europeo con convenio o acuerdo de
intercambio de información se entienden hechas a los Estados miembros del Espacio Económico Europeo con
efectivo intercambio de información tributaria. -/
def referenciaAlEspacioEconomicoEuropeo (intercambioEfectivo : Bool) : Bool := intercambioEfectivo

example : referenciaAlEspacioEconomicoEuropeo true = true := by decide
example : referenciaAlEspacioEconomicoEuropeo false = false := by decide

/-- La equivalencia de la disposición adicional octava es la que hace que `ResidenteUEOEEEConIntercambio` exija
el efectivo intercambio a los Estados del Espacio Económico Europeo y no a los de la Unión Europea ([TRLIRNR
DA8], [TRLIRNR 14.1.c]). -/
theorem eee_exige_intercambio (intercambio : Bool) :
    ResidenteUEOEEEConIntercambio { zona := .espacioEconomicoEuropeo, intercambioEfectivo := intercambio } =
      intercambio := by
  cases intercambio <;> rfl

/-- [TRLIRNR DA9] En 2015 el tipo del 19 por ciento de los arts. 19.2 y 25.1.a) y f) es del 20 por ciento para
los impuestos devengados antes del 12 de julio de 2015 y del 19,5 por ciento desde esa fecha. -/
def tipoDelDiecinueveEn2015 (devengo : Fecha) : PuntosBasicos :=
  if devengo.le ⟨2015, 7, 11⟩ then 2000 else 1950

example : tipoDelDiecinueveEn2015 ⟨2015, 7, 11⟩ = 2000 := by decide
example : tipoDelDiecinueveEn2015 ⟨2015, 7, 12⟩ = 1950 := by decide
example : tipoDelDiecinueveEn2015 ⟨2016, 1, 1⟩ = 1950 := by decide

/-- [TRLIRNR DA10] Para determinar la deuda tributaria de este impuesto resulta de aplicación la tributación
mínima del art. 30 bis de la Ley 27/2014, del Impuesto sobre Sociedades. -/
def aplicaLaTributacionMinimaDelArt30bisLIS : Bool := true

/-- [TRLIRNR DT1.1] Las disposiciones transitorias segunda, quinta, novena y décima del texto refundido del IRPF
se aplican a los contribuyentes sin establecimiento permanente que sean personas físicas. -/
def aplicanLasDisposicionesTransitoriasDelIRPF (esPersonaFisicaSinEstablecimientoPermanente : Bool) : Bool :=
  esPersonaFisicaSinEstablecimientoPermanente

/-- [TRLIRNR DT2] Durante los años 2021 a 2025 la exención del art. 14.1.h) se aplica a las participaciones
adquiridas antes del 1 de enero de 2021 cuyo valor de adquisición sea superior a 20 millones de euros, sin que
sea necesario que la participación alcance el 5 por ciento. -/
def umbralDeLaDisposicionTransitoriaSegunda : Centimos := euros 20000000

/-- [TRLIRNR DT2] Aplica el régimen transitorio de la exención matriz-filial. -/
def aplicaElRegimenTransitorioDeLaExencion (anio : Nat) (valorDeAdquisicion : Centimos)
    (adquiridaAntesDe2021 : Bool) : Bool :=
  2021 ≤ anio && anio ≤ 2025 && adquiridaAntesDe2021 &&
    umbralDeLaDisposicionTransitoriaSegunda < valorDeAdquisicion

example : aplicaElRegimenTransitorioDeLaExencion 2021 (euros 20000001) true = true := by decide
example : aplicaElRegimenTransitorioDeLaExencion 2021 (euros 20000000) true = false := by decide
example : aplicaElRegimenTransitorioDeLaExencion 2026 (euros 30000000) true = false := by decide
example : aplicaElRegimenTransitorioDeLaExencion 2023 (euros 30000000) false = false := by decide
example : aplicaLaTributacionMinimaDelArt30bisLIS = true := by decide
example : aplicanLasDisposicionesTransitoriasDelIRPF true = true := by decide

/-- El régimen transitorio del art. 14.1.h) exige superar 20 millones de euros de valor de adquisición: 20
millones exactos no bastan ([TRLIRNR DT2]). -/
theorem veinte_millones_exactos_no_bastan :
    aplicaElRegimenTransitorioDeLaExencion 2021 umbralDeLaDisposicionTransitoriaSegunda true = false := by
  decide

/-- [TRLIRNR DT3.1] Los procedimientos amistosos iniciados antes del 6 de febrero de 2020 se rigen por la
normativa anterior a esa fecha hasta su conclusión. -/
def seRigePorLaNormativaAnterior (iniciadoAntesDel6DeFebreroDe2020 : Bool) : Bool :=
  iniciadoAntesDel6DeFebreroDe2020

example : seRigePorLaNormativaAnterior true = true := by decide

/-- [TRLIRNR DF1] La Ley de Presupuestos Generales del Estado puede modificar los tipos de gravamen, los límites
cuantitativos y porcentajes fijos e introducir las normas precisas para cumplir las obligaciones derivadas del
Tratado de la Unión Europea. -/
def laLeyDePresupuestosPuedeModificarLosTipos : Bool := true

/-- [TRLIRNR DF2.2] Los modelos de declaración y de pagos a cuenta se aprueban por el Ministro de Hacienda, que
establece la forma, lugar y plazos de presentación. -/
def losModelosSeApruebanPorElMinistro : Bool := true

example : laLeyDePresupuestosPuedeModificarLosTipos = true := by decide
example : losModelosSeApruebanPorElMinistro = true := by decide

/-! ## Propuestas para el núcleo

`Tramo` y `aplicarEscala`, definidos aquí porque `LeyEspanola.IRNR.Tipos` no los tiene, reproducen `TramoEscala`
y `aplicarEscala` de `LeyEspanola.IRPF.Tipos`. Lo que debería vivir en un módulo común (p. ej.
`LeyEspanola/Nucleo/Escalas.lean`) es:

* `Tramo` y `aplicarEscala` como escala progresiva genérica, que ya usan el IRPF (arts. 63, 66, 74 y 76) y este
  módulo (art. 25.1.b del TRLIRNR);
* `partePositiva` de un `Saldo`, que el IRPF ya define y que este texto necesita para el art. 15.1;
* `Fecha` y su orden, que el IRPF ya tiene y que este módulo vuelve a definir para los devengos de los arts. 20.3,
  27 y 45.

No se ha extraído aquí porque este encargo sólo autoriza a crear `LeyEspanola/IRNR/NoResidentes.lean`.
-/

end LeyEspanola.IRNR.NoResidentes
