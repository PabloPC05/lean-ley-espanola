import LeyEspanola.IVA.Tipos

/-!
# Reglamento del Impuesto sobre el Valor Añadido (Real Decreto 1624/1992)

Formaliza las reglas comprobables del Reglamento del IVA, aprobado por el Real Decreto 1624/1992, de
29 de diciembre (BOE-A-1992-28925; texto consolidado de 25/11/2026 en
`fuentes/es/BOE-A-1992-28925.md`, 128 artículos), en los bloques en que el Reglamento añade algo
ejecutable a la Ley: plazos, documentos, umbrales, opciones y silencios administrativos.

Se formaliza:
* los plazos como datos: meses de fecha a fecha con el día recortado (`sumarMeses`) o hasta el último
  día del mes de vencimiento (`finDePlazoMeses`, con el cómputo que fija cada artículo en
  `ComputoDeMeses`), días naturales (`sumarDias`), el fin del mes siguiente (`finDelMesSiguiente`),
  el día 16 del mes siguiente (`diaDieciseisDelMesSiguiente`) y el plazo de prescripción de cuatro
  años ([LGT 66]);
* las exenciones en las exportaciones ([RIVA 9]): la salida efectiva con los cuatro justificantes
  conservados ([RIVA 9.1.1.º]); la expedición comercial con la conducción a la aduana en el mes
  siguiente a la puesta a disposición, el documento aduanero con el proveedor y su factura y la copia
  diligenciada ([RIVA 9.1.2.ºA]); el régimen de viajeros con factura, residencia acreditada,
  documento electrónico de reembolso, salida antes del fin de los tres meses siguientes a aquel en
  que se efectuó la entrega y reembolso en los quince días ([RIVA 9.1.2.ºB]); las tiendas libres de
  impuestos con el billete de transporte ([RIVA 9.1.2.ºC]); los trabajos sobre bienes muebles con los
  seis meses de fecha a fecha, la prórroga, el acuse de recibo y el envío a la aduana en el mes
  siguiente ([RIVA 9.1.3.º]); las entregas a Organismos reconocidos con sus tres meses desde la
  adquisición y los quince días ([RIVA 9.1.4.º]); los servicios relacionados con las exportaciones
  con sus tres meses por partida doble ([RIVA 9.1.5.º]); y el efecto del incumplimiento, que es
  liquidar y repercutir ([RIVA 9.2]);
* las entregas intracomunitarias ([RIVA 13]): las condiciones del art. 25 de la Ley ([RIVA 13.1]), la
  justificación del transporte por cualquier medio de prueba ([RIVA 13.2]), la acreditación de la
  condición del adquirente mediante su número de identificación ([RIVA 13.3]) y los tres extremos de
  las transferencias de bienes del art. 9.3 de la Ley ([RIVA 13.4]);
* la modificación de la base imponible ([RIVA 24]): la factura rectificativa, la acreditación de su
  remisión y la copia a la administración concursal como obligación autónoma ([RIVA 24.1]); los
  requisitos de los créditos concursales e incobrables, con las exclusiones de los créditos
  garantizados, entre vinculados y de destinatarios no establecidos, la comunicación electrónica en
  el mes siguiente y la prueba de la reclamación ([RIVA 24.2.a)]); las obligaciones del destinatario,
  con la declaración del período en que se hizo constar cada cuota rectificada del art. 80.Tres, sus
  tres excepciones y el plazo de la autoliquidación del período de recepción ([RIVA 24.2.b)]); el
  requerimiento al destinatario no empresario ([RIVA 24.2.c)]); la pervivencia de la minoración tras
  el convenio de acreedores ([RIVA 24.2.d)]); y la reducción por la devolución de impuestos
  especiales en las adquisiciones intracomunitarias ([RIVA 24.3]);
* la prorrata y los sectores diferenciados ([RIVA 28]): los dos plazos de la opción por la prorrata
  especial, su validez mínima de tres años naturales y la revocación ([RIVA 28.1.1.º]); los plazos de
  la solicitud de régimen de deducción común para los sectores diferenciados, sus efectos y la
  exclusión del año en que el régimen común excede en un 20 por 100 o más del independiente
  ([RIVA 28.1.2.º]); los plazos de los porcentajes provisionales de deducción ([RIVA 28.1.3.º] a
  [RIVA 28.1.5.º]); y el mes de silencio positivo de la Administración ([RIVA 28.2]);
* la devolución mensual ([RIVA 30]): la exigencia de inscripción en el registro, los requisitos de
  acceso, los efectos de la solicitud según su fecha, el silencio desestimatorio de tres meses, la
  exclusión y sus tres años, la permanencia mínima, la baja voluntaria de noviembre y la baja por incumplimiento
  ([RIVA 30.1] a [RIVA 30.10]); la devolución de los transportistas por carretera con las categorías
  N1, N2 y N3 y los 2.500 kilogramos ([RIVA 30 bis]); la remisión al Estado miembro en quince días
  ([RIVA 30 ter]); y las devoluciones a no establecidos ([RIVA 31], [RIVA 31 bis]) con la duración
  del período, el plazo del 30 de septiembre, los mínimos de 400 y 50 euros, los umbrales de copia de
  factura de 1.000 y 250 euros, los cuatro, seis y ocho meses de resolución y los diez días de abono,
  más las devoluciones por entregas ocasionales de medios de transporte nuevos ([RIVA 32]);
* los regímenes especiales: la renuncia y su validez mínima ([RIVA 33.2], [RIVA 35]); los sujetos y
  las actividades del simplificado ([RIVA 34], [RIVA 37]); los límites de 150.000 y 250.000 euros con
  su elevación al año ([RIVA 36.1.b)], [RIVA 36.1.f)]) y las causas de exclusión con sus efectos
  ([RIVA 36.1], [RIVA 36.2]); la cuota con la cuota mínima y las cuatro declaraciones-liquidaciones
  ([RIVA 38.1], [RIVA 39], [RIVA 41]) y la publicación de los módulos ([RIVA 42.3]); los límites del
  régimen de la agricultura ([RIVA 43]), las operaciones que no son transformación ([RIVA 45]), los
  servicios accesorios ([RIVA 46]), el reintegro ([RIVA 48]), la deducción de las compensaciones
  ([RIVA 49]) y el inventario de quince días ([RIVA 49 bis]); el recargo de equivalencia con sus
  quince artículos exceptuados, las siete piedras preciosas, las 35 micras y los damasquinados
  ([RIVA 54], [RIVA 59], [RIVA 60], [RIVA 61]); el criterio de caja con los 2.000.000 y los 100.000
  euros, la renuncia de tres años y la factura en el momento de la realización o, si el destinatario
  es empresario o profesional, antes del día 16 ([RIVA 61 septies] a [RIVA 61 undecies]); y los libros
  registro y el suministro inmediato de información ([RIVA 62] a [RIVA 70]) con los cuatro libros, los
  cuatro y ocho días que computan descontados sábados, domingos y festivos nacionales, y el día 16;
* los períodos de liquidación: el mensual por volumen de 6.010.121,04 euros, por el registro de
  devolución mensual, por el grupo de entidades o por los depósitos fiscales ([RIVA 71.3]) y los
  plazos de presentación trimestral, anual y mensual ([RIVA 71.4]).

El módulo formaliza el Reglamento y no la Ley: los conceptos que la Ley del Impuesto define (arts. 21,
25, 80, 101 a 111, 115 a 119 bis, 122 a 134 y 163 undecies y siguientes) se reciben como parámetros o
campos, y cada remisión se cita en el docstring de la declaración que la usa. No hay dependencia de
los demás módulos de IVA (`ENLACE: LIVA arts. 21, 25, 80, 101, 103, 105, 111, 119, 122 a 134,
163 undecies`) porque el Reglamento no reproduce sus definiciones.

Simplificaciones:
* Las fechas son datos y no se comprueba su validez: se supone el mes entre 1 y 12 y el día dentro del
  mes, como en el resto de módulos de IVA.
  Caso: una fecha con mes 0 se trata como enero al sumar meses y no se rechaza.
  Fuente: RIVA arts. 9, 24 y 30 (BOE-A-1992-28925), que no fijan formato de fechas.
* Los documentos exigidos se modelan como indicadores de que existen, se conservan o se remiten, no
  como documentos con su contenido.
  Caso: una factura sin el número de identificación del viajero cuenta como expedida si el documento
  electrónico de reembolso lleva los datos.
  Fuente: RIVA arts. 9.1.2.ºB.c) y 24.2.a).a').
* Los cómputos de días son de días naturales, salvo la exclusión de sábados, domingos y festivos
  nacionales del art. 69 bis, que se modela sobre una lista de clases de día (`ClaseDeDia`,
  `diasQueComputan`) y no sobre el calendario: los días que median entre la expedición y el suministro
  se reciben como dato (`PlazoDeSuministro.diasTranscurridos`) y son los que cuentan el plazo.
  Caso: cinco días naturales con sábado y domingo computan tres, de modo que una factura del martes 10
  de marzo de 2026 se puede suministrar el 17 —con el 14 y el 15 fin de semana y el 16 festivo— y no
  el 18.
  Fuente: RIVA art. 69 bis.1, párrafo último.

Interpretaciones:
* El art. 9.1.1.º manda conservar «las copias de las facturas, los contratos o notas de pedidos, los
  documentos de transporte, los documentos acreditativos de la salida de los bienes y demás
  justificantes de la operación». Se exigen los cuatro documentos nominados y no se exige el cajón de
  los «demás justificantes», que el texto no determina.
  Caso: con las cuatro copias y sin ningún otro justificante la exención se acredita; sin el documento
  de transporte, no.
  Fuente: RIVA art. 9.1.1.º, párrafo tercero (BOE-A-1992-28925).
* El art. 9.1.3.º limita la exención de los trabajos al plazo de seis meses desde la recepción y
  admite prórroga «por el tiempo necesario»; el modelo trata la prórroga autorizada como plazo sin
  límite en lugar de inventar una duración.
  Caso: unos trabajos terminados a los ocho meses están fuera de plazo y solo se eximen si consta la
  prórroga.
  Fuente: RIVA art. 9.1.3.ºd), párrafos primero y segundo (BOE-A-1992-28925).
* El art. 13.2 remite a los elementos de prueba del art. 45 bis del Reglamento de Ejecución (UE)
  282/2011; el modelo distingue tres grados —ningún medio, cualquier medio admitido en derecho y los
  elementos del art. 45 bis— porque el texto admite los tres y solo excluye el primero.
  Caso: una expedición sin ningún documento no justifica la exención; una con el documento de
  transporte firmado por el transportista, sí.
  Fuente: RIVA art. 13.2 y Reglamento de Ejecución (UE) 282/2011, art. 45 bis.
* El art. 45.b) excluye de la no-transformación la obtención de materias primas «que no requieran el
  sacrificio del ganado»; el modelo deduce que la obtención con sacrificio sí es transformación.
  Caso: el despiece de ganado sacrificado en la explotación es transformación y saca la operación del
  régimen de la agricultura.
  Fuente: RIVA art. 45, letra b) (BOE-A-1992-28925), y LIVA art. 126.uno.1.º.
* El art. 59.2.5.º exceptúa de la excepción los objetos bañados o chapados de oro o platino con
  espesor inferior a 35 micras y los damasquinados; el modelo los hace soportar el recargo aunque
  lleven piedras preciosas.
  Caso: un anillo bañado en oro de 20 micras soporta el 5,2 por 100 de recargo y uno macizo no.
  Fuente: RIVA art. 59.2.5.º, párrafos segundo y tercero (BOE-A-1992-28925).
* El art. 61 nonies eleva al año el volumen de operaciones cuando la actividad comenzó en el año, pero
  no dice lo mismo de los cobros en efectivo; el modelo no los eleva.
  Caso: dos millones exactos de volumen no excluyen y cien mil un euros de cobros en efectivo sí.
  Fuente: RIVA art. 61 nonies, párrafos primero a tercero (BOE-A-1992-28925).
* El art. 9.1.2.ºB.d) cuenta la salida del viajero «en el plazo de los tres meses siguientes a aquel en
  que se haya efectuado la entrega»: el referente es el mes de la entrega, de modo que el plazo corre
  por meses naturales y vence el último día del tercer mes siguiente. Los arts. 9.1.3.ºd) y 9.1.4.º
  cuentan desde una fecha («a la recepción de los bienes», «a la fecha de su adquisición») y vencen el
  mismo día del mes de vencimiento, recortado si no existe; el modelo recoge los dos cómputos en
  `ComputoDeMeses` en vez de forzar uno solo.
  Caso: entrega el 15 de marzo de 2026 y salida el 16 de junio; con el cómputo del art. 9.1.2.ºB.d) el
  plazo vence el 30 de junio y la salida es puntual, mientras que de fecha a fecha habría vencido el 15
  de junio.
  Fuente: RIVA art. 9.1.2.ºB.d), art. 9.1.3.ºd) y art. 9.1.4.º (BOE-A-1992-28925).
* El art. 24.1 impone la copia de la factura rectificativa a la administración concursal «asimismo» y
  «en el mismo plazo», como obligación propia del sujeto pasivo, y condiciona la disminución de la base
  solo a «la expedición y remisión de la factura que rectifique a la anteriormente expedida», más la
  acreditación de esa remisión en los supuestos de los apartados tres y cuatro del art. 80 de la Ley. El
  modelo separa las dos cosas: la copia se incumple sin impedir la minoración.
  Caso: concurso con factura rectificativa expedida y remitida y remisión acreditada, pero sin copia a
  la administración concursal; la base se minora y el sujeto pasivo queda con la obligación de la copia
  incumplida.
  Fuente: RIVA art. 24.1, párrafos primero y segundo (BOE-A-1992-28925).
* El art. 13.3 exige el número de identificación del adquirente, que en las transferencias de bienes del
  art. 9.3 de la Ley no existe: allí el art. 13.4 pide la expedición (apartado 2), el gravamen en
  destino (apartado 2) y el número que el Estado miembro de destino atribuye al propio sujeto
  (apartado 3). El modelo aplica el art. 13.3 solo a las entregas ordinarias.
  Caso: transferencia de stock con el número de identificación atribuido en destino y sin número de
  adquirente: exenta; con el número de adquirente y sin el atribuido en destino, no.
  Fuente: RIVA arts. 13.3 y 13.4 (BOE-A-1992-28925) y LIVA art. 9, número 3 (BOE-A-1992-28740).
* El art. 61 undecies.2 manda expedir la factura «en el momento de su realización» cuando el destinatario
  no es empresario o profesional; el modelo toma ese momento como el mismo día de la operación.
  Caso: operación del 30 de marzo de 2026 a un particular con factura del 15 de abril: incumple, aunque
  esté antes del día 16.
  Fuente: RIVA art. 61 undecies, apartado 2 (BOE-A-1992-28925).

No formalizado:
- [RIVA 1] a [RIVA 8 bis] no formalizados: definen conceptos y aplican exenciones de la Ley (precios
  autorizados, entidades sociales, enseñanza, inmuebles, materiales de recuperación) sin fijar plazos,
  documentos ni umbrales propios; su contenido operativo está en los arts. 20, 20 bis y 22 de la Ley.
- [RIVA 10] a [RIVA 12] no formalizados: afección de buques y aeronaves, depósito temporal y regímenes
  aduaneros, que remiten al Registro de Matrícula y a la legislación aduanera.
- [RIVA 14] a [RIVA 21] no formalizados: exenciones en importaciones y regímenes suspensivos que
  remiten a la legislación aduanera y a los arts. 27 a 67 de la Ley.
- [RIVA 22] y [RIVA 23] no formalizados: opciones de localización que reproducen los arts. 68 a 70 de
  la Ley.
- [RIVA 23 bis] no formalizado: reglas de devengo que reproducen el art. 75 de la Ley.
- [RIVA 24 bis] a [RIVA 24 quinquies] no formalizados: base imponible del oro y reglas de inversión
  del sujeto pasivo, que remiten a los arts. 79 y 84 de la Ley.
- [RIVA 25] y [RIVA 26] no formalizados: especialidades de repercusión y tipos que dependen de los
  arts. 90 y 91 de la Ley.
- [RIVA 27] no formalizado: deducciones anteriores al inicio de la actividad, materia del art. 111 de
  la Ley.
- [RIVA 29] no formalizado: devoluciones de oficio, que se rigen por el procedimiento de la Ley
  General Tributaria.
- [RIVA 30.3.e)] no formalizado: exige que todas las entidades del grupo de entidades acuerden la
  inscripción y reúnan los requisitos; el modelo no distingue grupos.
- [RIVA 30.11] y [RIVA 30.12] no formalizados: compatibilidad con el servicio de notificaciones
  electrónicas y abono exclusivamente por transferencia, sin consecuencia comprobable propia.
- [RIVA 31.1] no formalizado en su contenido: los datos e identificaciones de la solicitud y la
  descripción de la actividad son campos del formulario; se formalizan el umbral de copia de factura
  ([RIVA 31.1.c)]) y la declaración de no realizar operaciones distintas.
- [RIVA 31.6] no formalizado: la corrección del porcentaje provisional regularizado en el Estado de
  establecimiento se presenta en la solicitud del año siguiente; el modelo no encadena solicitudes.
- [RIVA 31.10] y [RIVA 31.11] no formalizados: recursos y lengua de la solicitud, ajenos al contenido
  del derecho.
- [RIVA 32] no formalizado en el modelo de la solicitud: el modelo y la Delegación competente se
  determinan por orden ministerial; se formalizan los documentos que se adjuntan.
- [RIVA 33.1] no formalizado: la opción y la renuncia al régimen especial de declaración anual para
  pequeños empresarios se formalizan solo en su plazo y en su efecto de renuncia implícita
  (`laOpcionPorElRegistroImplicaRenunciaAlRegimenAnual`).
- [RIVA 33.3] no formalizado: remite la forma de las opciones y renuncias al Reglamento General de las
  actuaciones y procedimientos de gestión e inspección tributaria.
- [RIVA 35] no formalizado en su primer párrafo: repite la remisión al art. 33; se formaliza el
  segundo, la renuncia por todos los partícipes.
- [RIVA 38.2] no formalizado: la deducción de las cuotas de activos fijos se remite al Capítulo I del
  Título VIII de la Ley y su regla temporal depende de cuándo se liquiden las adquisiciones.
- [RIVA 38.3] y [RIVA 38.4] no formalizados: la reducción de índices por incendios, inundaciones o
  averías y su solicitud en 30 días dependen de la orden de módulos y de la prueba de la alteración.
- [RIVA 40.2] no formalizado: la conservación de los justificantes de los índices o módulos se remite
  a la orden ministerial que los aprueba.
- [RIVA 42.1] y [RIVA 42.2] no formalizados: la aprobación de índices y módulos y su período superior
  al año son potestades del Ministro sin regla de contenido.
- [RIVA 44] no formalizado: el concepto de explotación agrícola, forestal, ganadera o pesquera
  enumera actividades sin consecuencia temporal ni cuantitativa propia.
- [RIVA 47] no formalizado: las obligaciones formales del régimen de la agricultura se remiten a los
  libros de los arts. 40 y 62.
- [RIVA 50] a [RIVA 51 quater] no formalizados: regímenes de bienes usados y oro de inversión, que
  remiten a los arts. 135 a 140 de la Ley.
- [RIVA 52] y [RIVA 53] no formalizados: régimen de las agencias de viajes, que remite al art. 141 de
  la Ley.
- [RIVA 55] a [RIVA 58] no formalizados: derogados.
- [RIVA 61 bis] a [RIVA 61 sexies] no formalizados: régimen especial del grupo de entidades, cuyas
  reglas de perímetro, porcentajes y control remiten a los arts. 163 bis a 163 septies de la Ley.
- [RIVA 61 decies] no formalizado en su detalle: las menciones del libro registro de cobros y pagos se
  reducen a la fecha y el importe del cobro (`DatosDelCobro`).
- [RIVA 61 duodecies] a [RIVA 61 octodecies] no formalizados: regímenes de ventanilla única y
  declaración anual de pequeños empresarios, que remiten a los Capítulos X y XI del Título IX de la
  Ley y a los regímenes de ventanilla única de la Unión.
- [RIVA 62 bis] y [RIVA 62 ter] no formalizados: registro de operaciones y registros de proveedores de
  servicios de pago, con remisión a la orden ministerial y a la Directiva (UE) 2020/284.
- [RIVA 63] a [RIVA 67] no formalizados en su contenido: las menciones de cada libro registro se
  detallan por orden ministerial; se formalizan los libros obligatorios y el plazo de anotación.
- [RIVA 68 ter] no formalizado: la información del período anterior a la llevanza electrónica se
  suministra hasta el 31 de diciembre del ejercicio, regla de una sola vez.
- [RIVA 71.1], [RIVA 71.2] y [RIVA 71.5] a [RIVA 71.8] no formalizados: presentación electrónica,
  concurso y declaraciones especiales no periódicas, que remiten a los modelos y a los arts. 164 y 165
  de la Ley.
- [RIVA 72] a [RIVA 85] no formalizados: recaudación, liquidación de importaciones, declaración
  recapitulativa, representante fiscal e infracciones simples, que remiten a los arts. 164 a 170 de la
  Ley y al procedimiento recaudatorio.
- [RIVA DA1] a [RIVA DA8] no formalizadas: revocación de renuncias, devoluciones del recargo de 1993,
  remisiones al art. 71, tasas y recaudación en período ejecutivo.
- [RIVA DT1] a [RIVA DT7] no formalizadas: regímenes transitorios de 1993, 2017, 2018 y 2026.
-/

namespace LeyEspanola.IVA.ReglamentoIVA

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 28.1.1.º: la opción por la prorrata especial tiene «una validez mínima de tres años
  naturales, incluido el año natural a que se refiere la opción ejercitada». `true` = los tres años
  se cuentan desde el año en que se ejercita la opción (lectura literal adoptada); `false` = desde el
  año siguiente, en el que la opción despliega sus efectos.
  Caso: opción ejercitada en la última declaración-liquidación de 2025; con `true` la validez mínima
  cubre 2025, 2026 y 2027 y con `false` cubre 2026, 2027 y 2028.
  Fuente: RIVA art. 28.1.1.º, párrafo cuarto (BOE-A-1992-28925). -/
  opcionProrrataEspecialIncluyeElAnioDeLaOpcion : Bool := true
  /-- Art. 28.1.1.º: la revocación de la prorrata especial puede efectuarse «una vez transcurrido el
  período mínimo». `true` = la primera revocación cabe en la última declaración-liquidación del año
  siguiente al último año cubierto por la validez mínima (adoptada, porque el período ha de estar
  consumido); `false` = cabe ya en la última declaración-liquidación del último año cubierto.
  Caso: opción ejercitada en 2025 con validez mínima 2025-2027; con `true` la revocación más
  temprana es la de 2028 y con `false` la de 2027.
  Fuente: RIVA art. 28.1.1.º, párrafos cuarto y quinto (BOE-A-1992-28925). -/
  revocacionDesdeElAnioSiguienteAlUltimoCubierto : Bool := true
  /-- Art. 28.1.2.º, último párrafo: el régimen de deducción común no surte efectos en los años en
  que el montante total de las cuotas deducibles «exceda en un 20 por 100 o más» del que resultaría
  de aplicar con independencia el régimen de cada sector. `true` = el 20 por 100 se calcula sobre el
  importe del régimen independiente (adoptada: es el término de comparación del texto); `false` =
  sobre el importe del régimen común.
  Caso: 1.200 euros con el régimen común y 1.000 con el independiente; con `true` el exceso es del 20
  por 100 exacto y el régimen común no surte efectos, con `false` el exceso es del 16,7 por 100 y sí
  surte efectos.
  Fuente: RIVA art. 28.1.2.º, último párrafo (BOE-A-1992-28925). -/
  elVeintePorCientoSeCalculaSobreElRegimenIndependiente : Bool := true
  /-- Art. 24.2.a).2.º: en los créditos incobrables el acreedor debe hacer constar «que el deudor no
  ha sido declarado en concurso o, en su caso, que la factura rectificativa expedida es anterior a la
  fecha del auto de declaración del concurso o de la resolución de apertura del procedimiento de
  insolvencia». `true` = basta una de las dos cosas (adoptada, por la conjunción «o»); `false` = la
  segunda solo vale para el procedimiento de insolvencia del Reglamento (UE) 2015/848 y no para el
  concurso español.
  Caso: deudor concursado el 1 de marzo y factura rectificativa de 20 de febrero; con `true` la
  reducción procede y con `false` no.
  Fuente: RIVA art. 24.2.a).2.º (BOE-A-1992-28925) y LIVA art. 80.Cuatro (BOE-A-1992-28740). -/
  elIncobrableAdmiteLaRectificativaAnteriorAlAuto : Bool := true

/-! ## Plazos: meses, años y vencimientos

El Reglamento fija plazos en meses y en años (tres meses para la salida de los bienes, un mes para
conducirlos a la aduana, quince días para reembolsar al viajero, cuatro años de prescripción). El
módulo los computa sobre `Fecha` en vez de contarlos a mano en cada artículo. -/

/-- Año bisiesto en el calendario gregoriano: divisible por 4, salvo los siglos que no lo son por
400. -/
def esBisiesto (anio : Nat) : Bool :=
  (anio % 4 == 0 && anio % 100 != 0) || anio % 400 == 0

/-- Días del mes, con febrero según el año. Devuelve 0 si el mes no existe. -/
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

/-- Suma `n` meses a una fecha, con el día recortado al último del mes de destino. -/
def sumarMeses (f : Fecha) (n : Nat) : Fecha :=
  let total := f.mes + n
  let anio := f.anio + (total - 1) / 12
  let mes := (total - 1) % 12 + 1
  { anio := anio, mes := mes,
    dia := if f.dia ≤ diasDelMes anio mes then f.dia else diasDelMes anio mes }

/-- [RIVA 9] [RIVA 24] Cómo cuenta el Reglamento un plazo de meses. No usa una sola forma: cuenta
desde una fecha cuando dice «siguientes a la fecha de su adquisición» o «a la recepción» (art. 9.1.3.ºd)
y desde el mes cuando dice «siguientes a aquel en que se haya efectuado la entrega» (art. 9.1.2.ºB.d),
en cuyo caso el plazo corre por meses naturales completos y vence el último día del mes de vencimiento.
-/
inductive ComputoDeMeses where
  /-- De fecha a fecha: vence el mismo día del mes de vencimiento, recortado al último del mes si no
  existe. Arts. 9.1.2.ºA.b), 9.1.3.ºd), 9.1.4.º, 9.1.5.º y 24.2.a).2.º, que cuentan desde una fecha. -/
  | deFechaAFecha
  /-- Hasta el último día del mes de vencimiento, sin día equivalente. Art. 9.1.2.ºB.d), que cuenta
  «los tres meses siguientes a aquel en que se haya efectuado la entrega». -/
  | hastaElFinDelMes
  deriving Repr, DecidableEq

/-- [RIVA 9] Vencimiento de un plazo de meses. Con `deFechaAFecha` vence el mismo día del mes de
vencimiento (recortado si no existe); con `hastaElFinDelMes`, el último día de ese mes. -/
def finDePlazoMeses : ComputoDeMeses → Fecha → Nat → Fecha
  | .deFechaAFecha, inicio, n => sumarMeses inicio n
  | .hastaElFinDelMes, inicio, n =>
    let total := inicio.mes + n
    let anio := inicio.anio + (total - 1) / 12
    let mes := (total - 1) % 12 + 1
    { anio := anio, mes := mes, dia := diasDelMes anio mes }

/-- [RIVA 9] ¿Es `a` anterior o igual a `b`? -/
def Fecha.AntesOIgual (a b : Fecha) : Prop := a.le b = true

instance (a b : Fecha) : Decidable (Fecha.AntesOIgual a b) := by
  unfold Fecha.AntesOIgual
  infer_instance

/-- [RIVA 61 undecies] [RIVA 69 bis] ¿Es `a` estrictamente anterior a `b`? El Reglamento usa esta
comparación cuando dice «antes del día 16 del mes siguiente». -/
def Fecha.AntesDe (a b : Fecha) : Prop := a.lt b = true

instance (a b : Fecha) : Decidable (Fecha.AntesDe a b) := by
  unfold Fecha.AntesDe
  infer_instance

/-- [RIVA 9] [RIVA 13] [RIVA 24] [RIVA 30] ¿Cae `fin` dentro del plazo de `meses` que empieza en
`inicio`, contado como fija el artículo (`modo`)? -/
def DentroDelPlazo (modo : ComputoDeMeses) (inicio fin : Fecha) (meses : Nat) : Prop :=
  Fecha.AntesOIgual fin (finDePlazoMeses modo inicio meses)

instance (modo : ComputoDeMeses) (inicio fin : Fecha) (meses : Nat) :
    Decidable (DentroDelPlazo modo inicio fin meses) := by
  unfold DentroDelPlazo
  infer_instance

/-- [RIVA 9] Versión en `Bool` de `DentroDelPlazo`, para componer con los demás requisitos. -/
def dentroDelPlazo (modo : ComputoDeMeses) (inicio fin : Fecha) (meses : Nat) : Bool :=
  decide (DentroDelPlazo modo inicio fin meses)

/-- [RIVA 9] El `Bool` y la proposición coinciden. -/
theorem dentroDelPlazo_iff (modo : ComputoDeMeses) (inicio fin : Fecha) (meses : Nat) :
    dentroDelPlazo modo inicio fin meses = true ↔ DentroDelPlazo modo inicio fin meses :=
  decide_eq_true_iff

/-- [RIVA 9.1.2.ºB.d)] Tres meses desde el 15 de marzo contados hasta el fin del mes de vencimiento:
el plazo vence el 30 de junio. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2026, 3, 15⟩ 3 = ⟨2026, 6, 30⟩ := by decide

/-- [RIVA 9] Los mismos tres meses de fecha a fecha vencen el 15 de junio: es el cómputo de los arts.
9.1.3.ºd) y 9.1.4.º, no el de las entregas en régimen de viajeros. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 3, 15⟩ 3 = ⟨2026, 6, 15⟩ := by decide

/-- [RIVA 9] El fin del mes de vencimiento recorta el día cuando el mes de destino es más corto: un mes
desde el 31 de enero vence el 28 de febrero. -/
example : finDePlazoMeses .hastaElFinDelMes ⟨2026, 1, 31⟩ 1 = ⟨2026, 2, 28⟩ := by decide

/-- [RIVA 9] Los dos cómputos solo coinciden cuando la fecha de inicio cae el último día del mes. -/
example : finDePlazoMeses .deFechaAFecha ⟨2026, 3, 31⟩ 3 = finDePlazoMeses .hastaElFinDelMes
    ⟨2026, 3, 31⟩ 3 := by decide

/-- Día siguiente a una fecha, con el cambio de mes y de año. -/
def avanzarUnDia (f : Fecha) : Fecha :=
  if f.dia < diasDelMes f.anio f.mes then { f with dia := f.dia + 1 }
  else if f.mes < 12 then { f with mes := f.mes + 1, dia := 1 }
  else { anio := f.anio + 1, mes := 1, dia := 1 }

/-- Suma `n` días naturales a una fecha. -/
def sumarDias : Fecha → Nat → Fecha
  | f, 0 => f
  | f, n + 1 => avanzarUnDia (sumarDias f n)

/-- [RIVA 9] [RIVA 30 bis] [RIVA 48] ¿Cae `fin` dentro del plazo de `dias` naturales que empieza en
`inicio`? -/
def DentroDelPlazoDias (inicio fin : Fecha) (dias : Nat) : Prop :=
  Fecha.AntesOIgual fin (sumarDias inicio dias)

instance (inicio fin : Fecha) (dias : Nat) : Decidable (DentroDelPlazoDias inicio fin dias) := by
  unfold DentroDelPlazoDias
  infer_instance

/-- [RIVA 9] Versión en `Bool` de `DentroDelPlazoDias`. -/
def dentroDelPlazoDias (inicio fin : Fecha) (dias : Nat) : Bool :=
  decide (DentroDelPlazoDias inicio fin dias)

/-- [RIVA 9] El `Bool` y la proposición de los plazos en días coinciden. -/
theorem dentroDelPlazoDias_iff (inicio fin : Fecha) (dias : Nat) :
    dentroDelPlazoDias inicio fin dias = true ↔ DentroDelPlazoDias inicio fin dias :=
  decide_eq_true_iff

/-- [RIVA 9] Quince días después del 12 de junio es el 27 de junio. -/
example : sumarDias ⟨2025, 6, 12⟩ 15 = ⟨2025, 6, 27⟩ := by decide

/-- [RIVA 9] El 28 de junio queda fuera de los quince días del 12 de junio. -/
example : ¬ DentroDelPlazoDias ⟨2025, 6, 12⟩ ⟨2025, 6, 28⟩ 15 := by decide

/-- [RIVA 9] Los quince días que cruzan el fin de año llegan al 5 de enero del año siguiente. -/
example : sumarDias ⟨2025, 12, 21⟩ 15 = ⟨2026, 1, 5⟩ := by decide

/-- [RIVA 9] Los quince días de un febrero bisiesto: del 20 de febrero de 2024 al 6 de marzo. -/
example : sumarDias ⟨2024, 2, 20⟩ 15 = ⟨2024, 3, 6⟩ := by decide

/-- [RIVA 9] Los quince días de un febrero común: del 20 de febrero de 2025 al 7 de marzo. -/
example : sumarDias ⟨2025, 2, 20⟩ 15 = ⟨2025, 3, 7⟩ := by decide

/-- [LGT 66] Plazo de prescripción de los derechos tributarios, en años: el Reglamento manda conservar
los justificantes «durante el plazo de prescripción del Impuesto» (arts. 9.1.1.º, 31.7 y 49.3) y la
Ley General Tributaria lo fija en cuatro años. -/
def aniosDePrescripcion : Nat := 4

/-- [RIVA 9.1.1.º] Los cuatro documentos que el Reglamento nombra para justificar la exportación. -/
structure JustificantesDeLaExportacion where
  /-- Copias de las facturas. -/
  copiasDeFacturas : Bool := false
  /-- Contratos o notas de pedidos. -/
  contratosONotasDePedidos : Bool := false
  /-- Documentos de transporte. -/
  documentosDeTransporte : Bool := false
  /-- Documentos acreditativos de la salida de los bienes. -/
  documentosDeSalida : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 9.1.1.º] ¿Están los cuatro documentos nominados por el artículo? -/
def JustificantesDeLaExportacion.completos (j : JustificantesDeLaExportacion) : Bool :=
  j.copiasDeFacturas && j.contratosONotasDePedidos && j.documentosDeTransporte &&
    j.documentosDeSalida

/-- [RIVA 9.1.1.º] Todos los justificantes: la exportación se acredita. -/
example : JustificantesDeLaExportacion.completos ⟨true, true, true, true⟩ = true := by decide

/-- [RIVA 9.1.1.º] Sin el documento de transporte no se acredita, aunque haya factura y contrato. -/
example : JustificantesDeLaExportacion.completos ⟨true, true, false, true⟩ = false := by decide

/-- [RIVA 9.1.1.º] Los cuatro documentos son necesarios: falta cualquiera y no están completos. -/
theorem justificantes_completos_iff (j : JustificantesDeLaExportacion) :
    j.completos = true ↔
      (j.copiasDeFacturas = true ∧ j.contratosONotasDePedidos = true ∧
        j.documentosDeTransporte = true ∧ j.documentosDeSalida = true) := by
  simp [JustificantesDeLaExportacion.completos, Bool.and_eq_true, and_assoc]

/-! ## Artículo 9. Exenciones relativas a las exportaciones -/

/-- [RIVA 9.1.1.º] Entrega exportada por el transmitente, por quien ostenta la condición de
exportador distinto de él o por otra persona que actúe en su nombre y por su cuenta. -/
structure ExportacionDirecta where
  /-- Salida efectiva de los bienes del territorio de la Comunidad, entendida producida cuando así
  resulte de la legislación aduanera. -/
  salidaEfectiva : Bool := false
  /-- Justificantes conservados a disposición de la Administración durante el plazo de
  prescripción. -/
  justificantes : JustificantesDeLaExportacion := {}
  deriving Repr, DecidableEq

/-- [RIVA 9.1.1.º] ¿Está exenta la entrega? Exige salida efectiva y los justificantes. -/
def ExportacionDirecta.exentaB (e : ExportacionDirecta) : Bool :=
  e.salidaEfectiva && e.justificantes.completos

/-- [RIVA 9.1.1.º] Predicado de exención, decidible. -/
def ExportacionDirecta.Exenta (e : ExportacionDirecta) : Prop := e.exentaB = true

instance (e : ExportacionDirecta) : Decidable e.Exenta := by
  unfold ExportacionDirecta.Exenta
  infer_instance

/-- [RIVA 9.1.1.º] Con salida efectiva y los cuatro documentos, la entrega está exenta. -/
example : (⟨true, ⟨true, true, true, true⟩⟩ : ExportacionDirecta).Exenta := by decide

/-- [RIVA 9.1.1.º] Sin salida efectiva no hay exención. -/
example : ¬ (⟨false, ⟨true, true, true, true⟩⟩ : ExportacionDirecta).Exenta := by decide

/-- [RIVA 9.1.1.º] La falta de salida efectiva determina la no exención. -/
theorem exportacionDirecta_sinSalida_noExenta (e : ExportacionDirecta)
    (h : e.salidaEfectiva = false) : ¬ e.Exenta := by
  simp [ExportacionDirecta.Exenta, ExportacionDirecta.exentaB, h]

/-- [RIVA 9.1.1.º] La falta de justificantes determina la no exención. -/
theorem exportacionDirecta_sinJustificantes_noExenta (e : ExportacionDirecta)
    (h : e.justificantes.completos = false) : ¬ e.Exenta := by
  simp [ExportacionDirecta.Exenta, ExportacionDirecta.exentaB, h]

/-- [RIVA 9.1.1.º] La exención exige las dos cosas: la salida efectiva y los justificantes. -/
theorem exportacionDirecta_exenta_descompone (e : ExportacionDirecta) (h : e.Exenta) :
    e.salidaEfectiva = true ∧ e.justificantes.completos = true := by
  simpa [ExportacionDirecta.Exenta, ExportacionDirecta.exentaB, Bool.and_eq_true] using h

/-- [RIVA 9.1.2.ºA] Plazo para conducir los bienes a la aduana desde su puesta a disposición, en
meses. -/
def plazoDeConduccionAAduana : Nat := 1

/-- [RIVA 9.1.2.ºA] Entrega en régimen comercial: los bienes forman una expedición comercial que el
adquirente no establecido exporta. -/
structure ExpedicionComercial where
  /-- Requisitos del número 1.º: salida efectiva y justificantes. -/
  exportacion : ExportacionDirecta := {}
  /-- Fecha de la puesta a disposición de los bienes. -/
  puestaADisposicion : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de conducción a la aduana y presentación del documento aduanero de exportación. -/
  conduccionAAduana : Fecha := ⟨2000, 1, 1⟩
  /-- El documento aduanero hace constar el nombre del proveedor establecido en la Comunidad y su
  número de identificación fiscal. -/
  documentoConProveedorYNif : Bool := false
  /-- El documento aduanero referencia la factura expedida por el proveedor. -/
  referenciaALaFacturaDelProveedor : Bool := false
  /-- El adquirente remite al proveedor una copia del documento diligenciada por la aduana de
  salida. -/
  copiaDiligenciadaAlProveedor : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 9.1.2.ºA] ¿Está exenta la expedición comercial? El apartado b) cuenta el mes «siguiente a su
puesta a disposición», que es una fecha, de modo que el plazo vence el mismo día del mes siguiente. -/
def ExpedicionComercial.exentaB (x : ExpedicionComercial) : Bool :=
  x.exportacion.exentaB && dentroDelPlazo .deFechaAFecha x.puestaADisposicion x.conduccionAAduana
      plazoDeConduccionAAduana && x.documentoConProveedorYNif &&
    x.referenciaALaFacturaDelProveedor && x.copiaDiligenciadaAlProveedor

/-- [RIVA 9.1.2.ºA] Predicado de exención, decidible. -/
def ExpedicionComercial.Exenta (x : ExpedicionComercial) : Prop :=
  x.exentaB = true

instance (x : ExpedicionComercial) : Decidable x.Exenta := by
  unfold ExpedicionComercial.Exenta
  infer_instance

/-- Expedición comercial cumplidora: salida efectiva, los cuatro justificantes, puesta a disposición
el 10 de enero, aduana el 5 de febrero (dentro del mes) y el documento con proveedor, factura y copia
diligenciada. -/
def expedicionComercialCumplidora : ExpedicionComercial where
  exportacion := ⟨true, ⟨true, true, true, true⟩⟩
  puestaADisposicion := ⟨2025, 1, 10⟩
  conduccionAAduana := ⟨2025, 2, 5⟩
  documentoConProveedorYNif := true
  referenciaALaFacturaDelProveedor := true
  copiaDiligenciadaAlProveedor := true

/-- [RIVA 9.1.2.ºA] La expedición cumplidora está exenta. -/
example : expedicionComercialCumplidora.Exenta := by decide

/-- [RIVA 9.1.2.ºA] Conducir los bienes a la aduana el 11 de febrero, un mes y un día después de la
puesta a disposición del 10 de enero, impide la exención. -/
example :
    ¬ (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 1, 10⟩, ⟨2025, 2, 11⟩, true, true,
        true⟩ : ExpedicionComercial).Exenta := by decide

/-- [RIVA 9.1.2.ºA] El plazo de un mes vence exactamente el mismo día del mes siguiente: la
conducción el 10 de febrero es puntual. -/
example :
    (⟨⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 1, 10⟩, ⟨2025, 2, 10⟩, true, true,
        true⟩ : ExpedicionComercial).exentaB = true := by decide

/-- [RIVA 9.1.2.ºA] Superar el plazo de conducción a la aduana impide la exención. -/
theorem expedicionComercial_fueraDePlazo (x : ExpedicionComercial)
    (h : dentroDelPlazo .deFechaAFecha x.puestaADisposicion x.conduccionAAduana
      plazoDeConduccionAAduana = false) : ¬ x.Exenta := by
  simp [ExpedicionComercial.Exenta, ExpedicionComercial.exentaB, h]

/-- [RIVA 9.1.2.ºA] Sin la copia diligenciada remitida al proveedor no hay exención. -/
theorem expedicionComercial_sinCopia (x : ExpedicionComercial)
    (h : x.copiaDiligenciadaAlProveedor = false) : ¬ x.Exenta := by
  simp [ExpedicionComercial.Exenta, ExpedicionComercial.exentaB, h]

/-- [RIVA 9.1.2.ºB] Plazo de salida de los bienes del territorio de la Comunidad en el régimen de
viajeros, en meses. -/
def plazoDeSalidaDelViajero : Nat := 3

/-- [RIVA 9.1.2.ºB] Plazo para devolver al viajero la cuota repercutida, en días. -/
def plazoDeReembolsoAlViajero : Nat := 15

/-- [RIVA 9.1.2.ºB] Entrega en régimen de viajeros. -/
structure EntregaARegimenDeViajeros where
  /-- La entrega se documenta en factura (letra a). -/
  factura : Bool := false
  /-- La residencia habitual del viajero se acredita por pasaporte, documento de identidad u otro
  medio de prueba admitido en derecho (letra b). -/
  residenciaAcreditada : Bool := false
  /-- El vendedor expide el documento electrónico de reembolso de la Sede electrónica (letra c). -/
  documentoElectronicoDeReembolso : Bool := false
  /-- El documento electrónico consigna identidad, fecha de nacimiento y número de pasaporte o de
  documento de identidad (letra c, párrafo segundo). -/
  datosDelViajero : Bool := false
  /-- La aduana de exportación visa el documento electrónico (letra d). -/
  visadoDeLaAduana : Bool := false
  /-- Fecha de la entrega. -/
  entrega : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de salida de los bienes del territorio de la Comunidad. -/
  salida : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha en que el proveedor recibe el documento visado. -/
  recepcionDelDocumentoVisado : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha del reembolso al viajero. -/
  reembolso : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- [RIVA 9.1.2.ºB] ¿Está exenta la entrega al viajero? -/
def EntregaARegimenDeViajeros.exentaB (v : EntregaARegimenDeViajeros) : Bool :=
  v.factura && v.residenciaAcreditada && v.documentoElectronicoDeReembolso && v.datosDelViajero &&
    v.visadoDeLaAduana && dentroDelPlazo .hastaElFinDelMes v.entrega v.salida
      plazoDeSalidaDelViajero &&
    dentroDelPlazoDias v.recepcionDelDocumentoVisado v.reembolso plazoDeReembolsoAlViajero

/-- [RIVA 9.1.2.ºB] Predicado de exención, decidible. -/
def EntregaARegimenDeViajeros.Exenta (v : EntregaARegimenDeViajeros) : Prop := v.exentaB = true

instance (v : EntregaARegimenDeViajeros) : Decidable v.Exenta := by
  unfold EntregaARegimenDeViajeros.Exenta
  infer_instance

/-- Viajero cumplidor: factura, residencia acreditada, documento con sus datos, visado, entrega el 15
de marzo, salida el 10 de junio (dentro de los tres meses) y reembolso ocho días después de recibir
el documento. -/
def viajeroCumplidor : EntregaARegimenDeViajeros where
  factura := true
  residenciaAcreditada := true
  documentoElectronicoDeReembolso := true
  datosDelViajero := true
  visadoDeLaAduana := true
  entrega := ⟨2025, 3, 15⟩
  salida := ⟨2025, 6, 10⟩
  recepcionDelDocumentoVisado := ⟨2025, 6, 12⟩
  reembolso := ⟨2025, 6, 20⟩

/-- [RIVA 9.1.2.ºB] El viajero cumplidor determina la exención. -/
example : viajeroCumplidor.Exenta := by decide

/-- [RIVA 9.1.2.ºB.d)] Entrega del 15 de marzo de 2026 y salida el 16 de junio: los tres meses
siguientes «a aquel» en que se efectuó la entrega son abril, mayo y junio, de modo que el plazo vence
el 30 de junio y la salida es puntual. -/
example :
    (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 16⟩, ⟨2026, 6, 18⟩,
        ⟨2026, 6, 20⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.d)] Salir el 30 de junio, último día de los tres meses siguientes al de la entrega
del 15 de marzo, sigue exento. -/
example :
    (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 6, 30⟩, ⟨2026, 6, 30⟩,
        ⟨2026, 7, 5⟩⟩ : EntregaARegimenDeViajeros).exentaB = true := by decide

/-- [RIVA 9.1.2.ºB.d)] Salir el 1 de julio queda fuera: el plazo se agotó el 30 de junio. -/
example :
    ¬ (⟨true, true, true, true, true, ⟨2026, 3, 15⟩, ⟨2026, 7, 1⟩, ⟨2026, 7, 2⟩,
        ⟨2026, 7, 3⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.d)] El plazo de salida del viajero vence el último día del tercer mes siguiente al
de la entrega, no el mismo día del mes de vencimiento. -/
theorem elPlazoDeSalidaDelViajeroVenceAlFinDelMes (v : EntregaARegimenDeViajeros) :
    finDePlazoMeses .hastaElFinDelMes v.entrega plazoDeSalidaDelViajero =
      finDePlazoMeses .hastaElFinDelMes ⟨v.entrega.anio, v.entrega.mes, 1⟩
        plazoDeSalidaDelViajero := by
  simp [finDePlazoMeses, plazoDeSalidaDelViajero]

/-- [RIVA 9.1.2.ºB.d)] La salida fuera de plazo impide la exención. -/
theorem viajero_fueraDePlazo (v : EntregaARegimenDeViajeros)
    (h : dentroDelPlazo .hastaElFinDelMes v.entrega v.salida plazoDeSalidaDelViajero = false) :
    ¬ v.Exenta := by
  simp [EntregaARegimenDeViajeros.Exenta, EntregaARegimenDeViajeros.exentaB, h]

/-- [RIVA 9.1.2.ºB.e)] Reembolsar al viajero al día dieciséis de recibir el documento visado queda
fuera del plazo de quince días. -/
example :
    ¬ (⟨true, true, true, true, true, ⟨2025, 3, 15⟩, ⟨2025, 6, 10⟩, ⟨2025, 6, 12⟩,
        ⟨2025, 6, 28⟩⟩ : EntregaARegimenDeViajeros).Exenta := by decide

/-- [RIVA 9.1.2.ºB.a)] Sin factura no hay exención, aunque el resto esté cumplido. -/
theorem viajero_sinFacturaNoExenta (v : EntregaARegimenDeViajeros)
    (h : v.factura = false) : ¬ v.Exenta := by
  simp [EntregaARegimenDeViajeros.Exenta, EntregaARegimenDeViajeros.exentaB, h]

/-- [RIVA 9.1.2.ºB.b)] Sin acreditar la residencia del viajero no hay exención. -/
theorem viajero_sinResidenciaAcreditada (v : EntregaARegimenDeViajeros)
    (h : v.residenciaAcreditada = false) : ¬ v.Exenta := by
  simp [EntregaARegimenDeViajeros.Exenta, EntregaARegimenDeViajeros.exentaB, h]

/-- [RIVA 9.1.2.ºC] Entrega en tienda libre de impuestos. -/
structure EntregaEnTiendaLibreDeImpuestos where
  /-- Salida inmediata del viajero. -/
  salidaInmediata : Bool := false
  /-- La salida se acredita con el billete del transporte. -/
  billeteDeTransporte : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 9.1.2.ºC] La exención exige la salida inmediata acreditada con el billete. -/
def EntregaEnTiendaLibreDeImpuestos.exentaB
    (t : EntregaEnTiendaLibreDeImpuestos) : Bool :=
  t.salidaInmediata && t.billeteDeTransporte

/-- [RIVA 9.1.2.ºC] Predicado de exención, decidible. -/
def EntregaEnTiendaLibreDeImpuestos.Exenta
    (t : EntregaEnTiendaLibreDeImpuestos) : Prop := t.exentaB = true

instance (t : EntregaEnTiendaLibreDeImpuestos) : Decidable t.Exenta := by
  unfold EntregaEnTiendaLibreDeImpuestos.Exenta
  infer_instance

/-- [RIVA 9.1.2.ºC] Con salida inmediata y billete, la entrega está exenta. -/
example : (⟨true, true⟩ : EntregaEnTiendaLibreDeImpuestos).Exenta := by decide

/-- [RIVA 9.1.2.ºC] Sin billete no hay exención: la salida inmediata sola no basta. -/
example : ¬ (⟨true, false⟩ : EntregaEnTiendaLibreDeImpuestos).Exenta := by decide

/-- [RIVA 9.1.2.ºC] La salida no inmediata impide la exención. -/
theorem tienda_sinSalidaInmediata (t : EntregaEnTiendaLibreDeImpuestos)
    (h : t.salidaInmediata = false) : ¬ t.Exenta := by
  simp [EntregaEnTiendaLibreDeImpuestos.Exenta, EntregaEnTiendaLibreDeImpuestos.exentaB, h]

/-- [RIVA 9.1.3.º] Plazo para efectuar los trabajos sobre bienes muebles exportados, en meses desde
la recepción. -/
def plazoDeLosTrabajos : Nat := 6

/-- [RIVA 9.1.3.º] Plazo para enviar los bienes a la aduana una vez terminados los trabajos, en
meses. -/
def plazoDeEnvioAAduanaTrasLosTrabajos : Nat := 1

/-- [RIVA 9.1.3.º] Trabajos de perfeccionamiento, transformación, mantenimiento o reparación sobre
bienes adquiridos o importados por personas no establecidas y exportados después. -/
structure TrabajosSobreBienesMuebles where
  /-- Los bienes están al amparo de los regímenes de importación temporal, con exención total o
  parcial de derechos o del régimen fiscal de importación temporal: la exención no comprende los
  trabajos. -/
  alAmparoDeImportacionTemporal : Bool := false
  /-- Requisitos del número 2.º, cumplimentados por el destinatario o el prestador. -/
  exportacion : ExportacionDirecta := {}
  /-- Los bienes los adquirieron o importaron personas no establecidas para incorporarles los
  trabajos. -/
  bienesDePersonaNoEstablecida : Bool := false
  /-- Los trabajos se prestan por cuenta de los adquirentes o importadores no establecidos. -/
  trabajosPorCuentaDeNoEstablecido : Bool := false
  /-- Fecha de recepción de los bienes por el prestador. -/
  recepcion : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de terminación de los trabajos. -/
  terminacion : Fecha := ⟨2000, 1, 1⟩
  /-- Prórroga del plazo autorizada por el Departamento de Aduanas por la naturaleza de los
  trabajos. -/
  prorrogaAutorizada : Bool := false
  /-- Acuse de recibo remitido al adquirente no establecido o al proveedor. -/
  acuseDeRecibo : Bool := false
  /-- Fecha de envío de los bienes a la aduana para su exportación. -/
  envioAAduana : Fecha := ⟨2000, 1, 1⟩
  /-- Copia del documento de exportación diligenciada por la aduana de salida, remitida al proveedor
  de los bienes. -/
  copiaDiligenciadaAlProveedor : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 9.1.3.º] ¿Están exentos los trabajos? -/
def TrabajosSobreBienesMuebles.exentaB (t : TrabajosSobreBienesMuebles) : Bool :=
  !t.alAmparoDeImportacionTemporal && t.exportacion.exentaB && t.bienesDePersonaNoEstablecida &&
    t.trabajosPorCuentaDeNoEstablecido && t.acuseDeRecibo &&
      (t.prorrogaAutorizada ||
        dentroDelPlazo .deFechaAFecha t.recepcion t.terminacion plazoDeLosTrabajos) &&
    dentroDelPlazo .deFechaAFecha t.terminacion t.envioAAduana plazoDeEnvioAAduanaTrasLosTrabajos &&
    t.copiaDiligenciadaAlProveedor

/-- [RIVA 9.1.3.º] Predicado de exención, decidible. -/
def TrabajosSobreBienesMuebles.Exenta (t : TrabajosSobreBienesMuebles) : Prop :=
  t.exentaB = true

instance (t : TrabajosSobreBienesMuebles) : Decidable t.Exenta := by
  unfold TrabajosSobreBienesMuebles.Exenta
  infer_instance

/-- Trabajos cumplidores: sin importación temporal, exportación acreditada, bienes de no establecido,
recepción el 1 de febrero, terminación el 1 de julio (cinco meses), acuse remitido, envío a la aduana
el 20 de julio (dentro del mes) y copia diligenciada. -/
def trabajosCumplidores : TrabajosSobreBienesMuebles where
  exportacion := ⟨true, ⟨true, true, true, true⟩⟩
  bienesDePersonaNoEstablecida := true
  trabajosPorCuentaDeNoEstablecido := true
  recepcion := ⟨2025, 2, 1⟩
  terminacion := ⟨2025, 7, 1⟩
  acuseDeRecibo := true
  envioAAduana := ⟨2025, 7, 20⟩
  copiaDiligenciadaAlProveedor := true

/-- [RIVA 9.1.3.º] Los trabajos cumplidores están exentos. -/
example : trabajosCumplidores.Exenta := by decide

/-- [RIVA 9.1.3.º] Terminar los trabajos el 2 de agosto, seis meses y un día después de la recepción
del 1 de febrero, impide la exención. -/
example :
    ¬ (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2025, 2, 1⟩, ⟨2025, 8, 2⟩, false,
        true, ⟨2025, 8, 10⟩, true⟩ : TrabajosSobreBienesMuebles).Exenta := by decide

/-- [RIVA 9.1.3.º] Con la prórroga autorizada, los trabajos de ocho meses siguen exentos. -/
example :
    (⟨false, ⟨true, ⟨true, true, true, true⟩⟩, true, true, ⟨2025, 2, 1⟩, ⟨2025, 10, 1⟩, true,
        true, ⟨2025, 10, 10⟩, true⟩ : TrabajosSobreBienesMuebles).exentaB = true := by decide

/-- [RIVA 9.1.3.º] Los trabajos al amparo del régimen de importación temporal quedan fuera de la
exención. -/
theorem trabajos_enImportacionTemporal (t : TrabajosSobreBienesMuebles)
    (h : t.alAmparoDeImportacionTemporal = true) : ¬ t.Exenta := by
  simp [TrabajosSobreBienesMuebles.Exenta, TrabajosSobreBienesMuebles.exentaB, h]

/-- [RIVA 9.1.3.ºd)] Terminar los trabajos fuera de plazo sin prórroga impide la exención. -/
theorem trabajos_fueraDePlazo (t : TrabajosSobreBienesMuebles)
    (hp : dentroDelPlazo .deFechaAFecha t.recepcion t.terminacion plazoDeLosTrabajos = false)
    (hpr : t.prorrogaAutorizada = false) : ¬ t.Exenta := by
  simp [TrabajosSobreBienesMuebles.Exenta, TrabajosSobreBienesMuebles.exentaB, hp, hpr]

/-- [RIVA 9.1.3.ºe)] Enviar los bienes a la aduana más de un mes después de terminados los trabajos
impide la exención. -/
theorem trabajos_envioTardio (t : TrabajosSobreBienesMuebles)
    (h : dentroDelPlazo .deFechaAFecha t.terminacion t.envioAAduana
      plazoDeEnvioAAduanaTrasLosTrabajos = false) : ¬ t.Exenta := by
  simp [TrabajosSobreBienesMuebles.Exenta, TrabajosSobreBienesMuebles.exentaB, h]

/-- [RIVA 9.1.4.º] Plazo de exportación de las entregas a Organismos reconocidos, en meses desde la
adquisición. -/
def plazoDeExportacionDeLosOrganismos : Nat := 3

/-- [RIVA 9.1.4.º] Plazo para remitir al proveedor la copia del documento de salida, en días. -/
def plazoDeRemisionDeLaCopia : Nat := 15

/-- [RIVA 9.1.4.º] Entrega a Organismo reconocido para su posterior exportación. -/
structure EntregaAOrganismoReconocido where
  /-- El Departamento de Gestión ha reconocido oficialmente al Organismo, que actúa sin fin de
  lucro. -/
  organismoReconocido : Bool := false
  /-- Requisitos del número 1.º. -/
  exportacion : ExportacionDirecta := {}
  /-- Fecha de adquisición de los bienes. -/
  adquisicion : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de exportación de los bienes fuera de la Comunidad. -/
  exportacionEfectiva : Fecha := ⟨2000, 1, 1⟩
  /-- Plazo superior autorizado por la Agencia Estatal de Administración Tributaria. -/
  plazoSuperiorAutorizado : Bool := false
  /-- Copia del documento de salida remitida al proveedor. -/
  copiaDelDocumentoDeSalida : Bool := false
  /-- Fecha de remisión de la copia. -/
  remisionDeLaCopia : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- [RIVA 9.1.4.º] ¿Está exenta la entrega al Organismo? -/
def EntregaAOrganismoReconocido.exentaB (e : EntregaAOrganismoReconocido) : Bool :=
  e.organismoReconocido && e.exportacion.exentaB && e.copiaDelDocumentoDeSalida &&
    (e.plazoSuperiorAutorizado ||
      dentroDelPlazo .deFechaAFecha e.adquisicion e.exportacionEfectiva
        plazoDeExportacionDeLosOrganismos) &&
    dentroDelPlazoDias e.exportacionEfectiva e.remisionDeLaCopia plazoDeRemisionDeLaCopia

/-- [RIVA 9.1.4.º] Predicado de exención, decidible. -/
def EntregaAOrganismoReconocido.Exenta (e : EntregaAOrganismoReconocido) : Prop :=
  e.exentaB = true

instance (e : EntregaAOrganismoReconocido) : Decidable e.Exenta := by
  unfold EntregaAOrganismoReconocido.Exenta
  infer_instance

/-- Organismo cumplidor: reconocido, exportación acreditada, adquisición el 1 de abril, exportación
el 1 de junio (dos meses), copia remitida el 10 de junio (nueve días después). -/
def organismoCumplidor : EntregaAOrganismoReconocido where
  organismoReconocido := true
  exportacion := ⟨true, ⟨true, true, true, true⟩⟩
  adquisicion := ⟨2025, 4, 1⟩
  exportacionEfectiva := ⟨2025, 6, 1⟩
  copiaDelDocumentoDeSalida := true
  remisionDeLaCopia := ⟨2025, 6, 10⟩

/-- [RIVA 9.1.4.º] El Organismo cumplidor determina la exención. -/
example : organismoCumplidor.Exenta := by decide

/-- [RIVA 9.1.4.º] Exportar el 2 de julio, tres meses y un día después de la adquisición del 1 de
abril, impide la exención si no hay plazo superior autorizado. -/
example :
    ¬ (⟨true, ⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 4, 1⟩, ⟨2025, 7, 2⟩, false, true,
        ⟨2025, 7, 10⟩⟩ : EntregaAOrganismoReconocido).Exenta := by decide

/-- [RIVA 9.1.4.º] El plazo superior autorizado salva la exportación tardía. -/
example :
    (⟨true, ⟨true, ⟨true, true, true, true⟩⟩, ⟨2025, 4, 1⟩, ⟨2025, 7, 2⟩, true, true,
        ⟨2025, 7, 10⟩⟩ : EntregaAOrganismoReconocido).exentaB = true := by decide

/-- [RIVA 9.1.4.º] Sin reconocimiento oficial del Organismo no hay exención. -/
theorem organismo_sinReconocimiento (e : EntregaAOrganismoReconocido)
    (h : e.organismoReconocido = false) : ¬ e.Exenta := by
  simp [EntregaAOrganismoReconocido.Exenta, EntregaAOrganismoReconocido.exentaB, h]

/-- [RIVA 9.1.4.º] La copia del documento de salida es necesaria para la exención. -/
theorem organismo_sinCopia (e : EntregaAOrganismoReconocido)
    (h : e.copiaDelDocumentoDeSalida = false) : ¬ e.Exenta := by
  simp [EntregaAOrganismoReconocido.Exenta, EntregaAOrganismoReconocido.exentaB, h]

/-- [RIVA 9.1.5.º] Plazo de salida de los bienes tras la prestación del servicio, en meses. -/
def plazoDeSalidaDeLosServicios : Nat := 3

/-- [RIVA 9.1.5.º] Servicio directamente relacionado con la exportación. -/
structure ServicioVinculadoAExportacion where
  /-- Se presta a quien exporta, a los adquirentes o a los intermediarios o representantes aduaneros
  que actúan por su cuenta (letra a). -/
  prestadoAExportadorOAdquirente : Bool := false
  /-- Se lleva a cabo con ocasión de la exportación (letra b). -/
  conOcasionDeLaExportacion : Bool := false
  /-- Se realiza desde que los bienes se expiden directamente fuera de la Comunidad o a una zona
  portuaria, aeroportuaria o fronteriza de consolidación (letra c). -/
  desdeLaExpedicion : Bool := false
  /-- Arrendamiento de medios de transporte, embalaje, acondicionamiento, reconocimiento de mercancías
  y análogos previos e imprescindibles, para los que no se exige la letra c). -/
  esDeLosPreviosImprescindibles : Bool := false
  /-- Fecha de la prestación del servicio. -/
  prestacion : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de salida de los bienes de la Comunidad. -/
  salida : Fecha := ⟨2000, 1, 1⟩
  /-- La salida se justifica con cualquier medio de prueba admitido en derecho (letra b del apartado
  B). -/
  salidaJustificada : Bool := false
  /-- Fecha de remisión de los documentos de la salida al prestador del servicio. -/
  remisionAlPrestador : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- [RIVA 9.1.5.º] ¿Está exento el servicio? -/
def ServicioVinculadoAExportacion.exentaB (s : ServicioVinculadoAExportacion) : Bool :=
  s.prestadoAExportadorOAdquirente && s.conOcasionDeLaExportacion &&
    (s.desdeLaExpedicion || s.esDeLosPreviosImprescindibles) && s.salidaJustificada &&
    dentroDelPlazo .deFechaAFecha s.prestacion s.salida plazoDeSalidaDeLosServicios &&
    dentroDelPlazo .deFechaAFecha s.salida s.remisionAlPrestador plazoDeSalidaDeLosServicios

/-- [RIVA 9.1.5.º] Predicado de exención, decidible. -/
def ServicioVinculadoAExportacion.Exenta (s : ServicioVinculadoAExportacion) : Prop :=
  s.exentaB = true

instance (s : ServicioVinculadoAExportacion) : Decidable s.Exenta := by
  unfold ServicioVinculadoAExportacion.Exenta
  infer_instance

/-- Servicio cumplidor: prestado al exportador con ocasión de la exportación, desde la expedición,
prestado el 1 de mayo, salida el 20 de junio (menos de tres meses), justificada y documentos remitidos
el 1 de agosto. -/
def servicioCumplidor : ServicioVinculadoAExportacion where
  prestadoAExportadorOAdquirente := true
  conOcasionDeLaExportacion := true
  desdeLaExpedicion := true
  prestacion := ⟨2025, 5, 1⟩
  salida := ⟨2025, 6, 20⟩
  salidaJustificada := true
  remisionAlPrestador := ⟨2025, 8, 1⟩

/-- [RIVA 9.1.5.º] El servicio cumplidor está exento. -/
example : servicioCumplidor.Exenta := by decide

/-- [RIVA 9.1.5.ºB.a)] La salida el 2 de agosto, tres meses y un día después de la prestación del 1
de mayo, impide la exención. -/
example :
    ¬ (⟨true, true, true, false, ⟨2025, 5, 1⟩, ⟨2025, 8, 2⟩, true,
        ⟨2025, 9, 1⟩⟩ : ServicioVinculadoAExportacion).Exenta := by decide

/-- [RIVA 9.1.5.ºB.c)] Remitir los documentos al prestador el 1 de octubre, más de tres meses después
de la salida del 20 de junio, impide la exención. -/
example :
    ¬ (⟨true, true, true, false, ⟨2025, 5, 1⟩, ⟨2025, 6, 20⟩, true,
        ⟨2025, 10, 1⟩⟩ : ServicioVinculadoAExportacion).Exenta := by decide

/-- [RIVA 9.1.5.ºB.b)] Sin justificar la salida no hay exención. -/
theorem servicio_sinJustificarLaSalida (s : ServicioVinculadoAExportacion)
    (h : s.salidaJustificada = false) : ¬ s.Exenta := by
  simp [ServicioVinculadoAExportacion.Exenta, ServicioVinculadoAExportacion.exentaB, h]

/-- [RIVA 9.1.5.ºA.c)] Un servicio de los previos e imprescindibles no necesita cumplir la letra c). -/
theorem servicio_previoImprescindible (s : ServicioVinculadoAExportacion)
    (h : s.esDeLosPreviosImprescindibles = true) :
    (s.exentaB = true) ↔
      (s.prestadoAExportadorOAdquirente && s.conOcasionDeLaExportacion && s.salidaJustificada &&
        dentroDelPlazo .deFechaAFecha s.prestacion s.salida plazoDeSalidaDeLosServicios &&
          dentroDelPlazo .deFechaAFecha s.salida s.remisionAlPrestador
            plazoDeSalidaDeLosServicios = true) := by
  simp [ServicioVinculadoAExportacion.exentaB, h]

/-- [RIVA 9.2] Efecto del cumplimiento o del incumplimiento de los requisitos del apartado 1. -/
inductive EfectoDelIncumplimiento where
  /-- Se cumplieron los requisitos: la operación queda exenta. -/
  | noProcedeLiquidar
  /-- Se incumplieron: el sujeto pasivo debe liquidar y repercutir el Impuesto al destinatario. -/
  | liquidarYRepercutir
  deriving Repr, DecidableEq

/-- [RIVA 9.2] El incumplimiento obliga a liquidar y repercutir el Impuesto al destinatario. -/
def efectoDelIncumplimiento (exenta : Bool) : EfectoDelIncumplimiento :=
  if exenta then .noProcedeLiquidar else .liquidarYRepercutir

/-- [RIVA 9.2] Si la operación no está exenta, procede liquidar y repercutir. -/
theorem efectoDelIncumplimiento_noExenta {exenta : Bool} (h : exenta = false) :
    efectoDelIncumplimiento exenta = .liquidarYRepercutir := by
  simp [efectoDelIncumplimiento, h]

/-- [RIVA 9.2] Si está exenta, no procede liquidar. -/
theorem efectoDelIncumplimiento_exenta {exenta : Bool} (h : exenta = true) :
    efectoDelIncumplimiento exenta = .noProcedeLiquidar := by
  simp [efectoDelIncumplimiento, h]

/-- [RIVA 9.2] La falta de salida efectiva de una entrega exportada obliga a liquidar y repercutir. -/
theorem exportacionSinSalidaObligaALiquidar (e : ExportacionDirecta)
    (h : e.salidaEfectiva = false) :
    efectoDelIncumplimiento e.exentaB = .liquidarYRepercutir :=
  efectoDelIncumplimiento_noExenta (by simp [ExportacionDirecta.exentaB, h])

/-! ## Artículo 13. Exenciones relativas a las entregas de bienes destinados a otro Estado miembro -/

/-- [RIVA 13.2] Grados de prueba de la expedición o transporte de los bienes al Estado miembro de
destino. -/
inductive MedioDePruebaDeLaExpedicion where
  /-- Sin ningún medio de prueba. -/
  | ninguno
  /-- Cualquier medio de prueba admitido en derecho. -/
  | cualquierMedioAdmitidoEnDerecho
  /-- Los elementos de prueba del art. 45 bis del Reglamento de Ejecución (UE) 282/2011. -/
  | elementosDelArticulo45Bis
  deriving Repr, DecidableEq

/-- [RIVA 13.2] ¿Justifica la expedición o el transporte al Estado miembro de destino? -/
def MedioDePruebaDeLaExpedicion.justifica : MedioDePruebaDeLaExpedicion → Bool
  | .ninguno => false
  | .cualquierMedioAdmitidoEnDerecho => true
  | .elementosDelArticulo45Bis => true

/-- [RIVA 13.4] Clase de operación: la entrega ordinaria o la transferencia de bienes del art. 9,
número 3, de la Ley del Impuesto. -/
inductive ClaseDeOperacionIntracomunitaria where
  /-- Entrega de bienes con destino a otro Estado miembro (art. 25 de la Ley). -/
  | entregaDeBienes
  /-- Transferencia de bienes del art. 9, número 3, de la Ley. -/
  | transferenciaDeBienesDelArt9Tres
  deriving Repr, DecidableEq

/-- [RIVA 13] Entrega de bienes destinada a otro Estado miembro. -/
structure EntregaIntracomunitaria where
  /-- Art. 13.1: se cumplen las condiciones y requisitos del art. 25 de la Ley del Impuesto. -/
  condicionesDelArticulo25 : Bool := false
  /-- Art. 13.2: la expedición o transporte al Estado miembro de destino se justifica. -/
  medioDePrueba : MedioDePruebaDeLaExpedicion := .ninguno
  /-- Art. 13.3: el adquirente acredita su condición mediante el número de identificación a efectos
  del Impuesto que suministra al vendedor. Solo rige para las entregas ordinarias: en las
  transferencias del art. 9.3 de la Ley no hay adquirente y el requisito es el del art. 13.4.3.º. -/
  nifIvaDelAdquirenteSuministrado : Bool := false
  /-- Art. 13.4: clase de operación. -/
  clase : ClaseDeOperacionIntracomunitaria := .entregaDeBienes
  /-- Art. 13.4.2.º: las adquisiciones intracomunitarias se gravan en el Estado miembro de
  destino. -/
  gravamenEnElEstadoMiembroDeDestino : Bool := false
  /-- Art. 13.4.3.º: el Estado miembro de destino ha atribuido al propio sujeto pasivo que transfiere
  los bienes un número de identificación a efectos del Impuesto. -/
  nifIvaAtribuidoPorElEstadoMiembroDeDestino : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 13] ¿Está exenta la entrega intracomunitaria? El art. 13.3 exige el número de identificación
del adquirente en las entregas ordinarias; el art. 13.4, en las transferencias de bienes del art. 9.3
de la Ley, exige la expedición (apartado 2), el gravamen en destino y el número de identificación
atribuido al propio sujeto (apartado 3). -/
def EntregaIntracomunitaria.exentaB (e : EntregaIntracomunitaria) : Bool :=
  e.condicionesDelArticulo25 && e.medioDePrueba.justifica &&
    (match e.clase with
      | .entregaDeBienes => e.nifIvaDelAdquirenteSuministrado
      | .transferenciaDeBienesDelArt9Tres =>
          e.gravamenEnElEstadoMiembroDeDestino && e.nifIvaAtribuidoPorElEstadoMiembroDeDestino)

/-- [RIVA 13] Predicado de exención, decidible. -/
def EntregaIntracomunitaria.Exenta (e : EntregaIntracomunitaria) : Prop := e.exentaB = true

instance (e : EntregaIntracomunitaria) : Decidable e.Exenta := by
  unfold EntregaIntracomunitaria.Exenta
  infer_instance

/-- [RIVA 13] Entrega cumplidora: condiciones del art. 25, elementos del art. 45 bis y NIF-IVA del
adquirente. -/
def entregaIntracomunitariaCumplidora : EntregaIntracomunitaria where
  condicionesDelArticulo25 := true
  medioDePrueba := .elementosDelArticulo45Bis
  nifIvaDelAdquirenteSuministrado := true

/-- [RIVA 13] La entrega cumplidora está exenta. -/
example : entregaIntracomunitariaCumplidora.Exenta := by decide

/-- [RIVA 13.3] Sin el número de identificación del adquirente no hay exención. -/
example :
    ¬ ({ condicionesDelArticulo25 := true, medioDePrueba := .elementosDelArticulo45Bis, nifIvaDelAdquirenteSuministrado := false } : EntregaIntracomunitaria).Exenta := by
  decide

/-- [RIVA 13.2] Sin ningún medio de prueba de la expedición no hay exención. -/
example :
    ¬ ({ condicionesDelArticulo25 := true, nifIvaDelAdquirenteSuministrado := true } :
        EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.2] Los elementos del art. 45 bis y cualquier medio admitido en derecho justifican por
igual: el Reglamento no exige los primeros. -/
example :
    ({ condicionesDelArticulo25 := true, medioDePrueba := .cualquierMedioAdmitidoEnDerecho,
        nifIvaDelAdquirenteSuministrado := true } : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.4] Una transferencia de bienes exige además el gravamen en destino y el NIF-IVA
atribuido allí. -/
example :
    ¬ (⟨true, .elementosDelArticulo45Bis, true, .transferenciaDeBienesDelArt9Tres, true,
        false⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.4] Con los tres extremos, la transferencia está exenta. -/
example :
    (⟨true, .elementosDelArticulo45Bis, true, .transferenciaDeBienesDelArt9Tres, true,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.4.3.º] La transferencia no tiene adquirente al que pedir el número de identificación: con
el que el Estado miembro de destino atribuye al propio sujeto, la exención procede aunque el campo del
art. 13.3 esté vacío. -/
example :
    (⟨true, .cualquierMedioAdmitidoEnDerecho, false, .transferenciaDeBienesDelArt9Tres, true,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.3] En cambio, en la entrega ordinaria el número del adquirente sigue siendo necesario. -/
example :
    ¬ (⟨true, .elementosDelArticulo45Bis, false, .entregaDeBienes, true,
        true⟩ : EntregaIntracomunitaria).Exenta := by decide

/-- [RIVA 13.3] En las entregas ordinarias, la falta del NIF-IVA del adquirente impide la exención. -/
theorem entregaIntracomunitaria_sinNif (e : EntregaIntracomunitaria)
    (hc : e.clase = .entregaDeBienes) (h : e.nifIvaDelAdquirenteSuministrado = false) :
    ¬ e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, h]

/-- [RIVA 13.4.3.º] En las transferencias de bienes la exención no depende del NIF del adquirente, que
no existe: depende del número que el Estado miembro de destino atribuye al propio sujeto. -/
theorem transferencia_noExigeNifDelAdquirente (e : EntregaIntracomunitaria)
    (hc : e.clase = .transferenciaDeBienesDelArt9Tres)
    (h : e.nifIvaAtribuidoPorElEstadoMiembroDeDestino = true)
    (hg : e.gravamenEnElEstadoMiembroDeDestino = true) (h1 : e.condicionesDelArticulo25 = true)
    (h2 : e.medioDePrueba.justifica = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, h, hg, h1, h2]

/-- [RIVA 13.4] En las transferencias de bienes la exención exige el número de identificación
atribuido en destino. -/
theorem transferencia_exigeNifEnDestino (e : EntregaIntracomunitaria)
    (hc : e.clase = .transferenciaDeBienesDelArt9Tres)
    (h : e.nifIvaAtribuidoPorElEstadoMiembroDeDestino = false) : ¬ e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, h]

/-- [RIVA 13.2] La falta de prueba de la expedición impide la exención. -/
theorem entregaIntracomunitaria_sinPrueba (e : EntregaIntracomunitaria)
    (h : e.medioDePrueba = .ninguno) : ¬ e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, h,
    MedioDePruebaDeLaExpedicion.justifica]

/-- [RIVA 13.4] En las transferencias de bienes la exención exige el gravamen en destino. -/
theorem transferencia_exigeGravamenEnDestino (e : EntregaIntracomunitaria)
    (hc : e.clase = .transferenciaDeBienesDelArt9Tres)
    (h : e.gravamenEnElEstadoMiembroDeDestino = false) : ¬ e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, h]

/-- [RIVA 13.4] Una entrega ordinaria no necesita los extremos de la transferencia: la clase decide
qué requisitos se aplican, de modo que sin gravamen ni NIF en destino la entrega sigue exenta. -/
theorem entregaOrdinaria_noExigeExtremosDeLaTransferencia (e : EntregaIntracomunitaria)
    (hc : e.clase = .entregaDeBienes) (h1 : e.condicionesDelArticulo25 = true)
    (h2 : e.nifIvaDelAdquirenteSuministrado = true)
    (h3 : e.medioDePrueba.justifica = true) : e.Exenta := by
  simp [EntregaIntracomunitaria.Exenta, EntregaIntracomunitaria.exentaB, hc, h1, h2, h3]

/-! ## Artículo 24. Modificación de la base imponible -/

/-- [RIVA 24.1] Causas de modificación de la base imponible del art. 80 de la Ley del Impuesto. -/
inductive CausaDeLaModificacion where
  /-- Art. 80.Uno.1.º: envases y embalajes reutilizables devueltos. -/
  | envasesYEmbalajesDevueltos
  /-- Art. 80.Uno.2.º: descuentos y bonificaciones posteriores justificados. -/
  | descuentosOBonificacionesPosteriores
  /-- Art. 80.Dos: resolución firme o alteración del precio posterior a la operación. -/
  | resolucionOAlteracionDelPrecio
  /-- Art. 80.Tres: auto de declaración de concurso del destinatario. -/
  | concursoDelDestinatario
  /-- Art. 80.Cuatro: crédito total o parcialmente incobrable. -/
  | creditoIncobrable
  deriving Repr, DecidableEq

/-- [RIVA 24] Plazo para comunicar electrónicamente la modificación, en meses desde la expedición de
la factura rectificativa. -/
def plazoDeComunicacionDeLaModificacion : Nat := 1

/-- [RIVA 24] Datos de la modificación de la base imponible. -/
structure ModificacionDeLaBase where
  /-- Causa de la modificación. -/
  causa : CausaDeLaModificacion := .descuentosOBonificacionesPosteriores
  /-- Art. 24.1: el sujeto pasivo expide y remite al destinatario una nueva factura que rectifica o
  anula la cuota repercutida. -/
  facturaRectificativaExpedidaYRemitida : Bool := false
  /-- Art. 24.1: en los supuestos del art. 80.Tres se remite además copia a la administración
  concursal, en el mismo plazo. Es una obligación autónoma: no condiciona la minoración. -/
  copiaALaAdministracionConcursal : Bool := false
  /-- Art. 24.1, párrafo segundo: en los supuestos de los apartados tres y cuatro del art. 80 de la Ley
  el sujeto pasivo debe acreditar la remisión de la factura rectificativa al destinatario. -/
  acreditaLaRemisionAlDestinatario : Bool := false
  /-- Art. 24.2.a).1.º: la operación se facturó y se anotó en el libro registro de facturas
  expedidas en tiempo y forma. -/
  anotadaEnElLibroDeFacturasExpedidas : Bool := false
  /-- Fecha de expedición de la factura rectificativa. -/
  expedicionDeLaRectificativa : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de la comunicación electrónica a la Agencia Estatal de Administración Tributaria. -/
  comunicacionElectronica : Fecha := ⟨2000, 1, 1⟩
  /-- Art. 24.2.a).2.º: el crédito no está garantizado, afianzado ni asegurado. -/
  noEstaGarantizadoAfianzadoOAsegurado : Bool := true
  /-- Art. 24.2.a).2.º: no es un crédito entre personas o entidades vinculadas. -/
  noEsCreditoEntreVinculados : Bool := true
  /-- Art. 24.2.a).2.º: el destinatario está establecido en el territorio de aplicación del Impuesto
  o en Canarias, Ceuta o Melilla. -/
  destinatarioEstablecido : Bool := true
  /-- Art. 24.2.a).2.º: el destinatario está incurso en un procedimiento de insolvencia del
  Reglamento (UE) 2015/848, que exceptúa la exclusión de los no establecidos. -/
  destinatarioEnProcedimientoDeInsolvencia : Bool := false
  /-- Art. 24.2.a).2.º, créditos incobrables: el deudor no ha sido declarado en concurso. -/
  deudorNoDeclaradoEnConcurso : Bool := true
  /-- Art. 24.2.a).2.º, créditos incobrables: la factura rectificativa es anterior al auto de
  declaración del concurso o a la resolución de apertura del procedimiento de insolvencia. -/
  facturaAnteriorAlAuto : Bool := false
  /-- Art. 24.2.a).b': el acreedor ha instado el cobro por reclamación judicial, requerimiento
  notarial u otro medio fehaciente. -/
  cobroInstado : Bool := true
  /-- Art. 24.2.a).c'): el crédito es de un Ente público y se aporta su certificado. -/
  esEntePublico : Bool := false
  /-- Art. 24.2.a).c'): certificado del órgano competente del Ente público deudor. -/
  certificadoDelEntePublico : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 24.2.a)] ¿Exige esta causa los requisitos del apartado 2? El artículo los impone al concurso
y a los créditos incobrables, no a los descuentos, las devoluciones de envases ni la resolución. -/
def CausaDeLaModificacion.exigeLosRequisitosDelApartadoDos :
    CausaDeLaModificacion → Bool
  | .concursoDelDestinatario => true
  | .creditoIncobrable => true
  | _ => false

/-- [RIVA 24.1, párrafo segundo] ¿Exige esta causa acreditar la remisión de la factura rectificativa?
Solo en los supuestos de los apartados tres y cuatro del art. 80 de la Ley. -/
def exigeAcreditarLaRemisionDeLaRectificativa : CausaDeLaModificacion → Bool
  | .concursoDelDestinatario => true
  | .creditoIncobrable => true
  | _ => false

/-- [RIVA 24.1, párrafo primero] ¿Nace la obligación de remitir copia de la factura rectificativa a la
administración concursal? Solo en el supuesto del art. 80.Tres de la Ley. -/
def exigeCopiaALaAdministracionConcursal : CausaDeLaModificacion → Bool
  | .concursoDelDestinatario => true
  | _ => false

/-- [RIVA 24.1, párrafo primero] ¿Se ha cumplido la obligación autónoma de la copia a la
administración concursal? En las demás causas no hay obligación y se tiene por cumplida. -/
def ModificacionDeLaBase.cumpleLaCopiaALaAdministracionConcursal
    (m : ModificacionDeLaBase) : Bool :=
  !exigeCopiaALaAdministracionConcursal m.causa || m.copiaALaAdministracionConcursal

/-- [RIVA 24.1, párrafo segundo] ¿Se ha acreditado la remisión de la rectificativa al destinatario,
cuando la causa la exige? -/
def ModificacionDeLaBase.cumpleLaAcreditacionDeLaRemision (m : ModificacionDeLaBase) : Bool :=
  !exigeAcreditarLaRemisionDeLaRectificativa m.causa || m.acreditaLaRemisionAlDestinatario

/-- [RIVA 24.2.a)] Requisitos comunes del apartado 2: anotación registral, comunicación en el mes
siguiente, exclusión de garantizados, vinculados y no establecidos, y prueba de la reclamación del
cobro. El número 2.º cuenta el mes «desde la fecha de expedición de la factura rectificativa», de modo
que el plazo vence el mismo día del mes siguiente. -/
def ModificacionDeLaBase.requisitosDelApartadoDos (m : ModificacionDeLaBase) : Bool :=
  m.anotadaEnElLibroDeFacturasExpedidas &&
    dentroDelPlazo .deFechaAFecha m.expedicionDeLaRectificativa m.comunicacionElectronica
      plazoDeComunicacionDeLaModificacion &&
    m.noEstaGarantizadoAfianzadoOAsegurado && m.noEsCreditoEntreVinculados &&
    (m.destinatarioEstablecido || m.destinatarioEnProcedimientoDeInsolvencia) &&
    (if m.esEntePublico then m.certificadoDelEntePublico else m.cobroInstado)

/-- [RIVA 24.2.a).2.º] ¿Concurre la condición de los créditos incobrables: deudor no concursado o
factura anterior al auto? -/
def ModificacionDeLaBase.cumpleLaCondicionDelIncobrable (c : Criterios := {})
    (m : ModificacionDeLaBase) : Bool :=
  m.deudorNoDeclaradoEnConcurso ||
    (m.facturaAnteriorAlAuto &&
      (c.elIncobrableAdmiteLaRectificativaAnteriorAlAuto || m.destinatarioEnProcedimientoDeInsolvencia))

/-- [RIVA 24.1] ¿Procede la minoración de la base imponible? Depende de la expedición y remisión de la
factura que rectifica (párrafo primero), de la acreditación de esa remisión cuando la causa es de los
apartados tres o cuatro del art. 80 de la Ley (párrafo segundo) y, en las causas del apartado 24.2, de
los requisitos del apartado 2. La copia a la administración concursal no condiciona la minoración. -/
def ModificacionDeLaBase.procedeLaMinoracion (c : Criterios := {})
    (m : ModificacionDeLaBase) : Bool :=
  m.facturaRectificativaExpedidaYRemitida && m.cumpleLaAcreditacionDeLaRemision &&
    (match m.causa with
      | .concursoDelDestinatario => m.requisitosDelApartadoDos
      | .creditoIncobrable => m.cumpleLaCondicionDelIncobrable c && m.requisitosDelApartadoDos
      | _ => true)

/-- [RIVA 24.2] Predicado de la minoración, decidible. -/
def ModificacionDeLaBase.ProcedeLaMinoracion (c : Criterios)
    (m : ModificacionDeLaBase) : Prop := m.procedeLaMinoracion c = true

instance (c : Criterios) (m : ModificacionDeLaBase) : Decidable (m.ProcedeLaMinoracion c) := by
  unfold ModificacionDeLaBase.ProcedeLaMinoracion
  infer_instance

/-- [RIVA 24.1] Un descuento posterior con la factura rectificativa expedida y remitida: la minoración
procede y no se le exigen los requisitos del apartado 2. -/
def descuentoPosterior : ModificacionDeLaBase where
  causa := .descuentosOBonificacionesPosteriores
  facturaRectificativaExpedidaYRemitida := true

/-- [RIVA 24.1] El descuento posterior determina la minoración. -/
example : descuentoPosterior.ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2] Concurso cumplidor: factura rectificativa con copia a la administración concursal y
remisión acreditada, anotada, comunicada el 10 de febrero (dentro del mes de la expedición del 5 de
febrero), no garantizada, no vinculada, destinatario establecido y cobro instado. -/
def concursoCumplidor : ModificacionDeLaBase where
  causa := .concursoDelDestinatario
  facturaRectificativaExpedidaYRemitida := true
  copiaALaAdministracionConcursal := true
  acreditaLaRemisionAlDestinatario := true
  anotadaEnElLibroDeFacturasExpedidas := true
  expedicionDeLaRectificativa := ⟨2025, 2, 5⟩
  comunicacionElectronica := ⟨2025, 2, 10⟩
  cobroInstado := true

/-- [RIVA 24.2] El concurso cumplidor permite la minoración. -/
example : concursoCumplidor.ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.1] La copia a la administración concursal es una obligación autónoma: incumplida, la
minoración procede igualmente con la factura rectificativa expedida y remitida. -/
example : ({ concursoCumplidor with copiaALaAdministracionConcursal := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = true := by decide

/-- [RIVA 24.1] Y entonces el sujeto pasivo queda con la copia sin remitir: la obligación del párrafo
primero se incumple aunque la base se haya minorado. -/
example : ({ concursoCumplidor with copiaALaAdministracionConcursal := false } :
    ModificacionDeLaBase).cumpleLaCopiaALaAdministracionConcursal = false := by decide

/-- [RIVA 24.1] Fuera del concurso del art. 80.Tres no hay obligación de copia: se tiene por cumplida. -/
example : descuentoPosterior.cumpleLaCopiaALaAdministracionConcursal = true := by decide

/-- [RIVA 24.1, párrafo segundo] En los supuestos de los apartados tres y cuatro del art. 80 la
minoración sí exige acreditar la remisión de la rectificativa al destinatario. -/
example : ({ concursoCumplidor with acreditaLaRemisionAlDestinatario := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] Comunicar la modificación el 6 de marzo, un mes y un día después de la
expedición del 5 de febrero, impide la minoración. -/
example :
    ¬ ({ concursoCumplidor with comunicacionElectronica := ⟨2025, 3, 6⟩ } :
        ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2.a).2.º] Un crédito garantizado no permite la minoración. -/
example :
    ¬ ({ concursoCumplidor with noEstaGarantizadoAfianzadoOAsegurado := false } :
        ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2.a).2.º] Un crédito entre vinculados no permite la minoración. -/
example :
    ¬ ({ concursoCumplidor with noEsCreditoEntreVinculados := false } :
        ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2.a).2.º] Un destinatario no establecido impide la minoración. -/
example :
    ¬ ({ concursoCumplidor with destinatarioEstablecido := false } :
        ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2.a).2.º] La excepción del procedimiento de insolvencia del Reglamento (UE) 2015/848
salva la exclusión del destinatario no establecido. -/
example :
    ({ concursoCumplidor with destinatarioEstablecido := false, destinatarioEnProcedimientoDeInsolvencia := true } : ModificacionDeLaBase).procedeLaMinoracion {} = true := by
  decide

/-- [RIVA 24.2.a).2.º] Un incobrable con el deudor no concursado procede, con la remisión de la
rectificativa acreditada. -/
def incobrableCumplidor : ModificacionDeLaBase where
  causa := .creditoIncobrable
  facturaRectificativaExpedidaYRemitida := true
  acreditaLaRemisionAlDestinatario := true
  anotadaEnElLibroDeFacturasExpedidas := true
  expedicionDeLaRectificativa := ⟨2025, 5, 10⟩
  comunicacionElectronica := ⟨2025, 5, 20⟩

/-- [RIVA 24.2.a).2.º] El incobrable con el deudor no concursado permite la minoración. -/
example : incobrableCumplidor.ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.1, párrafo segundo] En el crédito incobrable del art. 80.Cuatro también se exige acreditar
la remisión: sin ella no hay minoración aunque el deudor no esté concursado. -/
example : ({ incobrableCumplidor with acreditaLaRemisionAlDestinatario := false } :
    ModificacionDeLaBase).procedeLaMinoracion {} = false := by decide

/-- [RIVA 24.2.a).2.º] Si el deudor ha sido declarado en concurso y la factura rectificativa es
posterior al auto, no procede la minoración. -/
example :
    ¬ ({ incobrableCumplidor with deudorNoDeclaradoEnConcurso := false } :
        ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2.a).2.º] Con la factura rectificativa anterior al auto, la minoración procede. -/
example :
    ({ incobrableCumplidor with deudorNoDeclaradoEnConcurso := false, facturaAnteriorAlAuto := true } : ModificacionDeLaBase).procedeLaMinoracion {} = true := by
  decide

/-- [RIVA 24.2.a).2.º] La lectura restrictiva del criterio exige que el deudor esté en un
procedimiento de insolvencia del Reglamento (UE) 2015/848 para admitir la factura anterior al
auto. -/
example :
    ¬ ({ incobrableCumplidor with deudorNoDeclaradoEnConcurso := false, facturaAnteriorAlAuto := true } : ModificacionDeLaBase).ProcedeLaMinoracion { elIncobrableAdmiteLaRectificativaAnteriorAlAuto := false } := by
  decide

/-- [RIVA 24.2.a).2.º] Con un Ente público deudor se exige el certificado y no la reclamación. -/
example :
    ¬ ({ incobrableCumplidor with esEntePublico := true } :
        ModificacionDeLaBase).ProcedeLaMinoracion {} := by decide

/-- [RIVA 24.2] Sin factura rectificativa no procede la minoración, sea cual sea la causa. -/
theorem sinFacturaRectificativaNoProcede (c : Criterios) (m : ModificacionDeLaBase)
    (h : m.facturaRectificativaExpedidaYRemitida = false) : ¬ m.ProcedeLaMinoracion c := by
  simp [ModificacionDeLaBase.ProcedeLaMinoracion, ModificacionDeLaBase.procedeLaMinoracion, h]

/-- [RIVA 24.2.a).1.º] Sin la anotación registral en tiempo y forma no procede la minoración de un
crédito del apartado 2. -/
theorem sinAnotacionRegistralNoProcede (c : Criterios) (m : ModificacionDeLaBase)
    (hc : m.causa = .creditoIncobrable) (h : m.anotadaEnElLibroDeFacturasExpedidas = false) :
    ¬ m.ProcedeLaMinoracion c := by
  simp [ModificacionDeLaBase.ProcedeLaMinoracion, ModificacionDeLaBase.procedeLaMinoracion,
    ModificacionDeLaBase.requisitosDelApartadoDos, hc, h]

/-- [RIVA 24.2.a).2.º] La comunicación fuera del mes siguiente impide la minoración del crédito
incobrable. -/
theorem comunicacionFueraDePlazoNoProcede (c : Criterios) (m : ModificacionDeLaBase)
    (hc : m.causa = .creditoIncobrable)
    (h : dentroDelPlazo .deFechaAFecha m.expedicionDeLaRectificativa m.comunicacionElectronica
      plazoDeComunicacionDeLaModificacion = false) : ¬ m.ProcedeLaMinoracion c := by
  simp [ModificacionDeLaBase.ProcedeLaMinoracion, ModificacionDeLaBase.procedeLaMinoracion,
    ModificacionDeLaBase.requisitosDelApartadoDos, hc, h]

/-- [RIVA 24.2.b)] Obligaciones del destinatario que sea empresario o profesional. -/
structure ObligacionesDelDestinatario where
  /-- Art. 24.2.b).1.º: comunica por vía electrónica haber recibido las facturas rectificativas,
  consignando el importe total de las cuotas rectificadas. -/
  comunicoLaRecepcion : Bool := false
  /-- Art. 24.2.b).2.º: hace constar el importe de las cuotas rectificadas como minoración de las
  deducidas en la declaración-liquidación del período en que las recibe. -/
  consignoLaMinoracionEnLaAutoliquidacion : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 24.2.b).1.º] El incumplimiento de las obligaciones del destinatario no impide la
modificación de la base imponible por el acreedor. -/
def elIncumplimientoDelDestinatarioImpideLaMinoracionDelAcreedor : Bool := false

/-- [RIVA 24.2.b).1.º] Aunque el destinatario no comunique la recepción ni consigne la minoración,
el acreedor minora: las dos cosas se dan a la vez. -/
example :
    concursoCumplidor.procedeLaMinoracion {} = true ∧
      ({ comunicoLaRecepcion := false,
          consignoLaMinoracionEnLaAutoliquidacion := false } :
        ObligacionesDelDestinatario).comunicoLaRecepcion = false := by
  decide

/-- [RIVA 24.2.b).1.º] El incumplimiento del destinatario no condiciona la minoración del acreedor. -/
theorem elDestinatarioNoCondicionaLaMinoracion :
    elIncumplimientoDelDestinatarioImpideLaMinoracionDelAcreedor = false := by decide

/-- [RIVA 24.2.b).2.º] El destinatario empresario minora las cuotas rectificadas en la
declaración-liquidación del período en que recibe las facturas. -/
def cuotasRectificadasAMenorar (cuotasDeducidas cuotasRectificadas : Centimos) : Saldo :=
  (cuotasDeducidas : Int) - (cuotasRectificadas : Int)

/-- [RIVA 24.2.b).2.º] Cien euros deducidos y veinte rectificados dejan ochenta de deducción. -/
example : cuotasRectificadasAMenorar (euros 100) (euros 20) = 8000 := by decide

/-- [RIVA 24.2.b).2.º] La minoración traslada la reducción a la cuota deducida del destinatario. -/
theorem cuotasRectificadasAMenorar_monotona {a b : Centimos} (h : a ≤ b) (r : Centimos) :
    cuotasRectificadasAMenorar a r ≤ cuotasRectificadasAMenorar b r := by
  unfold cuotasRectificadasAMenorar
  exact Int.sub_le_sub_right (Int.ofNat_le.mpr h) _

/-- [RIVA 24.2.b).3.º] Declaración-liquidación en la que el destinatario hace constar las cuotas
rectificadas del art. 80.Tres de la Ley. -/
inductive PeriodoDeLaCuotaRectificada where
  /-- Letra a'): las declaraciones de los períodos en que se ejercitó el derecho a la deducción. -/
  | periodoEnQueSeDedujo
  /-- Letra b'): la declaración relativa a hechos imponibles anteriores al concurso (art. 71.5 del
  Reglamento). -/
  | periodoAnteriorAlConcurso
  deriving Repr, DecidableEq

/-- [RIVA 24.2.b).3.º] Cuotas rectificadas por un concurso del art. 80.Tres, con las circunstancias
que abren las excepciones de la letra b'). -/
structure CuotasRectificadasDelConcurso where
  /-- Parte de la cuota rectificada que el destinatario no tenía derecho a deducir. -/
  cuotaNoDeducible : Centimos := 0
  /-- Parte de la cuota rectificada que el destinatario sí podía deducir. -/
  cuotaDeducible : Centimos := 0
  /-- Letra b').b''): ha prescrito el derecho de la Administración a determinar la deuda del período
  en que se dedujo. -/
  derechoPrescrito : Bool := false
  /-- Letra b').c''): el destinatario está incurso en un procedimiento de insolvencia del Reglamento
  (UE) 2015/848. -/
  destinatarioEnInsolvenciaDel2015_848 : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 24.2.b).3.º.a'')] ¿Hay una parte no deducible que haya que hacer constar aparte? -/
def CuotasRectificadasDelConcurso.hayParteNoDeducible
    (r : CuotasRectificadasDelConcurso) : Bool :=
  r.cuotaNoDeducible != 0

/-- [RIVA 24.2.b).3.º.a'')] Declaración de la parte no deducible: la del período anterior al concurso,
y ninguna si no hay parte no deducible. -/
def CuotasRectificadasDelConcurso.periodoDeLaParteNoDeducible
    (r : CuotasRectificadasDelConcurso) : Option PeriodoDeLaCuotaRectificada :=
  if r.hayParteNoDeducible then some .periodoAnteriorAlConcurso else none

/-- [RIVA 24.2.b).3.º] La parte deducible va a la declaración del período en que se dedujo, salvo
prescripción del derecho de la Administración o insolvencia del destinatario, que la llevan a la
declaración del período anterior al concurso. -/
def CuotasRectificadasDelConcurso.periodoDeLaParteDeducible
    (r : CuotasRectificadasDelConcurso) : PeriodoDeLaCuotaRectificada :=
  if r.derechoPrescrito || r.destinatarioEnInsolvenciaDel2015_848 then .periodoAnteriorAlConcurso
  else .periodoEnQueSeDedujo

/-- [RIVA 24.2.b).3.º] Mil euros de cuota deducible sin prescripción ni insolvencia van al período en
que se dedujeron. -/
example : (⟨0, euros 1000, false, false⟩ : CuotasRectificadasDelConcurso).periodoDeLaParteDeducible =
    .periodoEnQueSeDedujo := by decide

/-- [RIVA 24.2.b).3.º] Con el derecho prescrito, esos mismos mil euros van a la declaración anterior al
concurso. -/
example : (⟨0, euros 1000, true, false⟩ : CuotasRectificadasDelConcurso).periodoDeLaParteDeducible =
    .periodoAnteriorAlConcurso := by decide

/-- [RIVA 24.2.b).3.º] La insolvencia del Reglamento (UE) 2015/848 produce el mismo traslado. -/
example : (⟨0, euros 1000, false, true⟩ : CuotasRectificadasDelConcurso).periodoDeLaParteDeducible =
    .periodoAnteriorAlConcurso := by decide

/-- [RIVA 24.2.b).3.º.a'')] Con parte no deducible, la declaración es la del período anterior al
concurso y no la del período de la deducción. -/
theorem laParteNoDeducibleVaAlPeriodoAnteriorAlConcurso (r : CuotasRectificadasDelConcurso)
    (h : r.hayParteNoDeducible = true) :
    r.periodoDeLaParteNoDeducible = some .periodoAnteriorAlConcurso := by
  simp [CuotasRectificadasDelConcurso.periodoDeLaParteNoDeducible, h]

/-- [RIVA 24.2.b).3.º.a'')] Sin parte no deducible no hay nada que trasladar al período anterior al
concurso: el traslado de la letra b') no la alcanza. -/
theorem sinParteNoDeducibleNoHayTrasladoAlPeriodoAnterior (r : CuotasRectificadasDelConcurso)
    (h : r.cuotaNoDeducible = 0) : r.periodoDeLaParteNoDeducible = none := by
  simp [CuotasRectificadasDelConcurso.periodoDeLaParteNoDeducible,
    CuotasRectificadasDelConcurso.hayParteNoDeducible, h]

/-- [RIVA 24.2.b).3.º] Una cuota de 210 euros no deducible y 1.000 deducible, sin prescripción: la no
deducible va al período anterior al concurso y la deducible al de la deducción. -/
example :
    (⟨euros 210, euros 1000, false, false⟩ : CuotasRectificadasDelConcurso).periodoDeLaParteNoDeducible =
        some .periodoAnteriorAlConcurso ∧
      (⟨euros 210, euros 1000, false, false⟩ :
        CuotasRectificadasDelConcurso).periodoDeLaParteDeducible = .periodoEnQueSeDedujo := by
  decide

/-- [RIVA 24.2.b).3.º.b'')] Sin prescripción ni insolvencia, la parte deducible no se traslada. -/
theorem sinPrescripcionNiInsolvenciaLaParteDeducibleNoSeTraslada (r : CuotasRectificadasDelConcurso)
    (hp : r.derechoPrescrito = false) (hi : r.destinatarioEnInsolvenciaDel2015_848 = false) :
    r.periodoDeLaParteDeducible = .periodoEnQueSeDedujo := by
  simp [CuotasRectificadasDelConcurso.periodoDeLaParteDeducible, hp, hi]

/-- [RIVA 24.2.b).4.º] El destinatario presenta la rectificación en el mismo plazo que la
declaración-liquidación correspondiente al período en que recibió las facturas rectificativas. -/
structure DeclaracionDelDestinatario where
  /-- Fecha en que recibió las facturas rectificativas. -/
  recepcionDeLasFacturas : Fecha := ⟨2000, 1, 1⟩
  /-- Vencimiento del plazo de la declaración-liquidación del período de recepción. -/
  vencimientoDeLaAutoliquidacion : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha en que presenta la rectificación. -/
  presentacionDeLaRectificacion : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- [RIVA 24.2.b).4.º] ¿Presenta la rectificación dentro del plazo de la autoliquidación del período de
recepción? -/
def DeclaracionDelDestinatario.enPlazo (d : DeclaracionDelDestinatario) : Bool :=
  decide (Fecha.AntesOIgual d.presentacionDeLaRectificacion d.vencimientoDeLaAutoliquidacion)

/-- [RIVA 24.2.b).4.º] Facturas recibidas el 5 de febrero, autoliquidación del período que vence el 20
de marzo y rectificación presentada el 20 de marzo: en plazo. -/
example :
    (⟨⟨2026, 2, 5⟩, ⟨2026, 3, 20⟩, ⟨2026, 3, 20⟩⟩ : DeclaracionDelDestinatario).enPlazo = true := by
  decide

/-- [RIVA 24.2.b).4.º] Presentada el 21 de marzo, un día después del vencimiento: fuera de plazo. -/
example :
    (⟨⟨2026, 2, 5⟩, ⟨2026, 3, 20⟩, ⟨2026, 3, 21⟩⟩ : DeclaracionDelDestinatario).enPlazo = false := by
  decide

/-- [RIVA 24.2.b).4.º] Presentar después del vencimiento de la autoliquidación del período de recepción
incumple el plazo. -/
theorem fueraDelPlazoDeLaAutoliquidacionNoHayRectificacionEnPlazo
    (d : DeclaracionDelDestinatario)
    (h : d.presentacionDeLaRectificacion.le d.vencimientoDeLaAutoliquidacion = false) :
    d.enPlazo = false := by
  simp [DeclaracionDelDestinatario.enPlazo, Fecha.AntesOIgual, h]

/-- [RIVA 24.2.c)] ¿Puede la Administración requerir al destinatario las facturas rectificativas? Solo
cuando no tiene la condición de empresario o profesional. -/
def laAdministracionPuedeRequerirLasFacturas (destinatarioEsEmpresarioOProfesional : Bool) : Bool :=
  !destinatarioEsEmpresarioOProfesional

/-- [RIVA 24.2.c)] A un particular puede requerírsele la aportación de las rectificativas. -/
example : laAdministracionPuedeRequerirLasFacturas false = true := by decide

/-- [RIVA 24.2.c)] Al destinatario empresario o profesional no se le requiere por esta vía: tiene sus
propias obligaciones en la letra b). -/
theorem alEmpresarioNoSeLeRequierenLasFacturas :
    laAdministracionPuedeRequerirLasFacturas true = false := by decide

/-- [RIVA 24.2.d)] Minoración de la base imponible que subsiste tras aprobarse el convenio de
acreedores: la ya practicada, apruebe o no el convenio. -/
def minoracionQueSubsisteTrasElConvenio (minoracionYaPracticada _convenioAprobado : Bool) : Bool :=
  minoracionYaPracticada

/-- [RIVA 24.2.d)] El convenio de acreedores no afecta a la modificación ya efectuada: la minoración
previa subsiste con convenio y sin él. -/
theorem elConvenioDeAcreedoresNoAfectaLaMinoracionPrevia (m convenio : Bool) :
    minoracionQueSubsisteTrasElConvenio m convenio = minoracionQueSubsisteTrasElConvenio m false := by
  rfl

/-- [RIVA 24.2.d)] Con convenio aprobado, una minoración previa de la base sigue en pie. -/
example : minoracionQueSubsisteTrasElConvenio true true = true := by decide

/-- [RIVA 24.3] Adquisición intracomunitaria en la que el adquirente obtiene la devolución de los
impuestos especiales en el Estado miembro de inicio. -/
structure AdquisicionConDevolucionDeImpuestosEspeciales where
  /-- Base imponible declarada. -/
  baseDeclarada : Centimos := 0
  /-- Importe de los impuestos especiales devueltos en el Estado miembro de inicio. -/
  devolucionDeImpuestosEspeciales : Centimos := 0
  /-- La cuota ya se había deducido totalmente. -/
  cuotaYaDeducidaTotalmente : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 24.3] La base imponible se reduce en la cuantía de la devolución. -/
def AdquisicionConDevolucionDeImpuestosEspeciales.baseTrasLaDevolucion
    (a : AdquisicionConDevolucionDeImpuestosEspeciales) : Centimos :=
  a.baseDeclarada - a.devolucionDeImpuestosEspeciales

/-- [RIVA 24.3] Base de 10.000 euros con 500 de impuestos especiales devueltos: la base baja a 9.500.
-/
example :
    (⟨euros 10000, euros 500, false⟩ :
        AdquisicionConDevolucionDeImpuestosEspeciales).baseTrasLaDevolucion = euros 9500 := by
  decide

/-- [RIVA 24.3] La reducción es exactamente el importe de la devolución. -/
theorem baseTrasLaDevolucion_descuenta (a : AdquisicionConDevolucionDeImpuestosEspeciales)
    (h : a.devolucionDeImpuestosEspeciales ≤ a.baseDeclarada) :
    a.baseDeclarada - a.baseTrasLaDevolucion = a.devolucionDeImpuestosEspeciales := by
  unfold AdquisicionConDevolucionDeImpuestosEspeciales.baseTrasLaDevolucion
  rw [Nat.sub_sub_self h]

/-- [RIVA 24.3] La variación de la cuota se refleja en la liquidación del período de la devolución,
salvo que la cuota ya estuviera totalmente deducida. -/
def procedeRegularizarLaCuota (a : AdquisicionConDevolucionDeImpuestosEspeciales) : Bool :=
  !a.cuotaYaDeducidaTotalmente

/-- [RIVA 24.3] Si la cuota ya se dedujo totalmente, no procede regularización alguna. -/
theorem cuotaYaDeducida_noRegulariza (a : AdquisicionConDevolucionDeImpuestosEspeciales)
    (h : a.cuotaYaDeducidaTotalmente = true) : procedeRegularizarLaCuota a = false := by
  simp [procedeRegularizarLaCuota, h]

/-- [RIVA 24.3] La declaración recapitulativa del art. 78 no se modifica aunque se reduzca la base. -/
def seModificaLaDeclaracionRecapitulativa : Bool := false

/-- [RIVA 24.3] La reducción de la base no altera la declaración recapitulativa. -/
example : seModificaLaDeclaracionRecapitulativa = false := by decide

/-! ## Artículo 28. Opción y solicitudes en materia de deducciones

El Reglamento no calcula la prorrata: fija cuándo se opta por la especial, cuánto dura la opción,
cuándo se solicita el régimen de deducción común de los sectores diferenciados y cuándo deja de
surtir efectos. El cálculo de los porcentajes es materia de los arts. 101 a 111 de la Ley del
Impuesto. -/

/-- [RIVA 28.1.1.º] Validez mínima de la opción por la prorrata especial, en años naturales. -/
def aniosDeValidezMinimaDeLaProrrata : Nat := 3

/-- [RIVA 28] Momento en que se ejercita una opción o se presenta una solicitud. -/
inductive MomentoDeLaOpcion where
  /-- En la última declaración-liquidación de cada año natural. -/
  | ultimaDeclaracionLiquidacionDelAnio
  /-- Al inicio de las actividades: hasta el final del plazo de la declaración-liquidación del
  período en que comienzan. -/
  | inicioDeActividades
  /-- Fuera de los plazos del artículo. -/
  | fueraDePlazo
  deriving Repr, DecidableEq

/-- [RIVA 28.1.1.º] Datos de la opción por la prorrata especial. -/
structure OpcionProrrataEspecial where
  /-- Momento del ejercicio de la opción. -/
  momento : MomentoDeLaOpcion := .ultimaDeclaracionLiquidacionDelAnio
  /-- Año natural a que se refiere la opción ejercitada. -/
  anioDeLaOpcion : Nat := 2000
  /-- Año en que se plantea la revocación. -/
  anioDeLaRevocacion : Nat := 2000
  /-- Momento de la revocación. -/
  momentoDeLaRevocacion : MomentoDeLaOpcion := .ultimaDeclaracionLiquidacionDelAnio
  /-- El sujeto pasivo ha revocado expresamente la opción. -/
  revocada : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 28.1.1.º] Primer año natural cubierto por la opción. Con la lectura literal es el año de la
opción; con la otra, el siguiente. -/
def anioPrimeroCubierto (c : Criterios) (o : OpcionProrrataEspecial) : Nat :=
  o.anioDeLaOpcion + (if c.opcionProrrataEspecialIncluyeElAnioDeLaOpcion then 0 else 1)

/-- [RIVA 28.1.1.º] Último año natural cubierto por la validez mínima de tres años. -/
def anioUltimoCubierto (c : Criterios) (o : OpcionProrrataEspecial) : Nat :=
  anioPrimeroCubierto c o + (aniosDeValidezMinimaDeLaProrrata - 1)

/-- [RIVA 28.1.1.º] Primer año en que cabe revocar la opción: el siguiente al último cubierto, o el
último cubierto si el período mínimo se entiende consumido con él. -/
def anioMinimoDeRevocacion (c : Criterios) (o : OpcionProrrataEspecial) : Nat :=
  anioUltimoCubierto c o + (if c.revocacionDesdeElAnioSiguienteAlUltimoCubierto then 1 else 0)

/-- [RIVA 28.1.1.º] ¿Cabe ejercitar la opción en el momento elegido? -/
def OpcionProrrataEspecial.procedeElEjercicio (o : OpcionProrrataEspecial) : Bool :=
  match o.momento with
  | .fueraDePlazo => false
  | _ => true

/-- [RIVA 28.1.1.º] ¿Procede la revocación? Exige revocación expresa, en la última
declaración-liquidación de un año natural y una vez transcurrido el período mínimo. -/
def OpcionProrrataEspecial.procedeLaRevocacion (c : Criterios := {})
    (o : OpcionProrrataEspecial) : Bool :=
  o.revocada && (o.momentoDeLaRevocacion == .ultimaDeclaracionLiquidacionDelAnio) &&
    decide (anioMinimoDeRevocacion c o ≤ o.anioDeLaRevocacion)

/-- [RIVA 28.1.1.º] Predicado de la revocación, decidible. -/
def OpcionProrrataEspecial.ProcedeLaRevocacion (c : Criterios)
    (o : OpcionProrrataEspecial) : Prop := o.procedeLaRevocacion c = true

instance (c : Criterios) (o : OpcionProrrataEspecial) : Decidable (o.ProcedeLaRevocacion c) := by
  unfold OpcionProrrataEspecial.ProcedeLaRevocacion
  infer_instance

/-- [RIVA 28.1.1.º] La validez mínima son tres años naturales. -/
example : anioUltimoCubierto {} ⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2028, .ultimaDeclaracionLiquidacionDelAnio, true⟩ = 2027 := by
  decide

/-- [RIVA 28.1.1.º] Opción ejercitada en 2025: la revocación de 2027 no procede con la lectura
adoptada, porque el período mínimo termina en 2027. -/
example :
    ¬ (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2027, .ultimaDeclaracionLiquidacionDelAnio, true⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] Con la lectura que permite revocar en el último año cubierto, la de 2027 sí
procede. -/
example :
    (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2027, .ultimaDeclaracionLiquidacionDelAnio, true⟩ : OpcionProrrataEspecial).procedeLaRevocacion { revocacionDesdeElAnioSiguienteAlUltimoCubierto := false } = true := by
  decide

/-- [RIVA 28.1.1.º] La revocación de 2028 procede con la lectura adoptada. -/
example :
    (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2028, .ultimaDeclaracionLiquidacionDelAnio, true⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] Quien no revoca expresamente sigue en la prorrata especial. -/
example :
    ¬ (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2030, .ultimaDeclaracionLiquidacionDelAnio, false⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] La revocación fuera de la última declaración-liquidación del año no procede. -/
example :
    ¬ (⟨.ultimaDeclaracionLiquidacionDelAnio, 2025, 2030, .inicioDeActividades, true⟩ : OpcionProrrataEspecial).ProcedeLaRevocacion {} := by
  decide

/-- [RIVA 28.1.1.º] La opción no puede ejercitarse fuera de plazo. -/
theorem opcionFueraDePlazoNoProcede :
    ¬ (⟨.fueraDePlazo, 2025, 2025, .ultimaDeclaracionLiquidacionDelAnio, false⟩ : OpcionProrrataEspecial).procedeElEjercicio = true := by
  decide

/-- [RIVA 28.1.1.º] El período mínimo cubre exactamente tres años naturales, se cuente desde el año de
la opción o desde el siguiente. -/
theorem validezMinimaDeTresAnios (c : Criterios) (o : OpcionProrrataEspecial) :
    anioUltimoCubierto c o - anioPrimeroCubierto c o + 1 = aniosDeValidezMinimaDeLaProrrata := by
  unfold anioUltimoCubierto aniosDeValidezMinimaDeLaProrrata
  omega

/-- [RIVA 28.1.1.º] La revocación exige la revocación expresa y que haya transcurrido el período
mínimo. -/
theorem procedeLaRevocacion_imp (c : Criterios) (o : OpcionProrrataEspecial)
    (h : o.procedeLaRevocacion c = true) :
    o.revocada = true ∧ anioMinimoDeRevocacion c o ≤ o.anioDeLaRevocacion := by
  simp [OpcionProrrataEspecial.procedeLaRevocacion, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.2⟩

/-- [RIVA 28.1.1.º] El período mínimo de tres años siempre empieza después del año de la opción, se
cuente desde ese año o desde el siguiente. -/
theorem anioDeLaOpcion_lt_minimoDeRevocacion (c : Criterios) (o : OpcionProrrataEspecial) :
    o.anioDeLaOpcion < anioMinimoDeRevocacion c o := by
  unfold anioMinimoDeRevocacion anioUltimoCubierto anioPrimeroCubierto
  unfold aniosDeValidezMinimaDeLaProrrata
  split <;> split <;> omega

/-- [RIVA 28.1.1.º] La revocación exige que la opción haya desplegado su validez mínima: en el año de
la opción nunca procede. -/
theorem noSeRevocaEnElAnioDeLaOpcion (c : Criterios) (o : OpcionProrrataEspecial)
    (h : o.anioDeLaRevocacion = o.anioDeLaOpcion) : o.procedeLaRevocacion c = false := by
  cases hb : o.procedeLaRevocacion c with
  | false => rfl
  | true =>
      have hle : anioMinimoDeRevocacion c o ≤ o.anioDeLaRevocacion :=
        (procedeLaRevocacion_imp c o hb).2
      have hlt := anioDeLaOpcion_lt_minimoDeRevocacion c o
      omega

/-- [RIVA 28.1.2.º] Forma de la solicitud del régimen de deducción común para los sectores
diferenciados del art. 9.1.c).a') de la Ley. -/
inductive FormaDeLaSolicitud where
  /-- En general, durante el mes de noviembre del año anterior. -/
  | noviembreDelAnioAnterior
  /-- Al inicio de las actividades, hasta el final del mes siguiente al del comienzo. -/
  | hastaElMesSiguienteAlComienzo
  /-- Fuera de los plazos del artículo. -/
  | fueraDePlazo
  deriving Repr, DecidableEq

/-- [RIVA 28.1.2.º] Fin del mes siguiente a una fecha. -/
def finDelMesSiguiente (f : Fecha) : Fecha :=
  let total := f.mes + 1
  let anio := f.anio + (total - 1) / 12
  let mes := (total - 1) % 12 + 1
  { anio := anio, mes := mes, dia := diasDelMes anio mes }

/-- [RIVA 28.1.2.º] ¿Cae `limite` dentro del mes siguiente a `f`? -/
def hastaElFinDelMesSiguiente (f limite : Fecha) : Bool :=
  decide (Fecha.AntesOIgual limite (finDelMesSiguiente f))

/-- [RIVA 28.1.2.º] El fin del mes siguiente al 15 de diciembre de 2025 es el 31 de enero de 2026. -/
example : finDelMesSiguiente ⟨2025, 12, 15⟩ = ⟨2026, 1, 31⟩ := by decide

/-- [RIVA 28.1.2.º] Solicitud del régimen de deducción común de los sectores diferenciados. -/
structure SolicitudDeRegimenComun where
  /-- Forma de la solicitud. -/
  forma : FormaDeLaSolicitud := .noviembreDelAnioAnterior
  /-- Año natural en el que el régimen debe comenzar a surtir efectos. -/
  anioDeEfectos : Nat := 2000
  /-- Fecha del comienzo de la actividad que constituye el sector diferenciado. -/
  comienzo : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de presentación de la solicitud. -/
  presentacion : Fecha := ⟨2000, 1, 1⟩
  /-- Cuotas deducibles aplicando el régimen común a todos los sectores. -/
  cuotasConElRegimenComun : Centimos := 0
  /-- Cuotas deducibles aplicando con independencia el régimen de cada sector. -/
  cuotasConLosRegimenesIndependientes : Centimos := 0
  /-- El sujeto pasivo ha renunciado al régimen en el mes de diciembre anterior. -/
  renunciadaPorElSujetoPasivo : Bool := false
  /-- La Administración ha revocado el régimen. -/
  revocadaPorLaAdministracion : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 28.1.2.º] ¿Se presentó la solicitud en plazo? -/
def SolicitudDeRegimenComun.presentadaEnPlazo (s : SolicitudDeRegimenComun) : Bool :=
  match s.forma with
  | .noviembreDelAnioAnterior =>
      s.presentacion.mes == 11 && s.presentacion.anio + 1 == s.anioDeEfectos
  | .hastaElMesSiguienteAlComienzo => hastaElFinDelMesSiguiente s.comienzo s.presentacion
  | .fueraDePlazo => false

/-- [RIVA 28.1.2.º] ¿El régimen común excede en un 20 por 100 o más del independiente? -/
def excedeEnVeintePorCiento (c : Criterios) (s : SolicitudDeRegimenComun) : Bool :=
  if c.elVeintePorCientoSeCalculaSobreElRegimenIndependiente then
    decide (s.cuotasConElRegimenComun * 100 ≥ s.cuotasConLosRegimenesIndependientes * 120)
  else
    decide (s.cuotasConLosRegimenesIndependientes * 100 ≤ s.cuotasConElRegimenComun * 80)

/-- [RIVA 28.1.2.º] ¿Surte efectos el régimen de deducción común en el año? -/
def SolicitudDeRegimenComun.surteEfectos (c : Criterios := {})
    (s : SolicitudDeRegimenComun) : Bool :=
  s.presentadaEnPlazo && !excedeEnVeintePorCiento c s && !s.renunciadaPorElSujetoPasivo &&
    !s.revocadaPorLaAdministracion

/-- [RIVA 28.1.2.º] Predicado de efectos, decidible. -/
def SolicitudDeRegimenComun.SurteEfectos (c : Criterios)
    (s : SolicitudDeRegimenComun) : Prop := s.surteEfectos c = true

instance (c : Criterios) (s : SolicitudDeRegimenComun) : Decidable (s.SurteEfectos c) := by
  unfold SolicitudDeRegimenComun.SurteEfectos
  infer_instance

/-- [RIVA 28.1.2.º] Solicitud de noviembre cumplidora: presentada el 10 de noviembre de 2024 y con
1.000 euros de cuotas en los dos regímenes. -/
def solicitudDeNoviembre : SolicitudDeRegimenComun where
  forma := .noviembreDelAnioAnterior
  anioDeEfectos := 2025
  presentacion := ⟨2024, 11, 10⟩
  cuotasConElRegimenComun := euros 1000
  cuotasConLosRegimenesIndependientes := euros 1000

/-- [RIVA 28.1.2.º] La solicitud de noviembre con cuotas iguales surte efectos. -/
example : solicitudDeNoviembre.SurteEfectos {} := by decide

/-- [RIVA 28.1.2.º] Presentada el 1 de diciembre, fuera del mes de noviembre, no surte efectos. -/
example :
    ¬ ({ solicitudDeNoviembre with presentacion := ⟨2024, 12, 1⟩ } : SolicitudDeRegimenComun).SurteEfectos {} := by
  decide

/-- [RIVA 28.1.2.º] La solicitud por inicio de actividad puede presentarse hasta el fin del mes
siguiente al comienzo: comienzo el 20 de marzo y solicitud el 30 de abril. -/
example :
    ({ solicitudDeNoviembre with forma := .hastaElMesSiguienteAlComienzo, comienzo := ⟨2025, 3, 20⟩, presentacion := ⟨2025, 4, 30⟩ } : SolicitudDeRegimenComun).presentadaEnPlazo = true := by
  decide

/-- [RIVA 28.1.2.º] Presentada el 1 de mayo, un día después del fin de abril, queda fuera de plazo. -/
example :
    ({ solicitudDeNoviembre with forma := .hastaElMesSiguienteAlComienzo, comienzo := ⟨2025, 3, 20⟩, presentacion := ⟨2025, 5, 1⟩ } : SolicitudDeRegimenComun).presentadaEnPlazo = false := by
  decide

/-- [RIVA 28.1.2.º] Con 1.200 euros de régimen común y 1.000 de los independientes el exceso es del 20
por 100 exacto: el régimen común no surte efectos. -/
example :
    excedeEnVeintePorCiento {} ({ solicitudDeNoviembre with cuotasConElRegimenComun := euros 1200, cuotasConLosRegimenesIndependientes := euros 1000 } : SolicitudDeRegimenComun) = true := by
  decide

/-- [RIVA 28.1.2.º] Un euro menos de exceso (1.199 sobre 1.000) no llega al 20 por 100. -/
example :
    excedeEnVeintePorCiento {} ({ solicitudDeNoviembre with cuotasConElRegimenComun := euros 1199, cuotasConLosRegimenesIndependientes := euros 1000 } : SolicitudDeRegimenComun) = false := by
  decide

/-- [RIVA 28.1.2.º] Con la otra lectura del 20 por 100, 1.000 sobre 1.200 no llega al umbral y el
régimen común sí surte efectos: los dos criterios discrepan en el caso límite. -/
example :
    excedeEnVeintePorCiento { elVeintePorCientoSeCalculaSobreElRegimenIndependiente := false } ({ solicitudDeNoviembre with cuotasConElRegimenComun := euros 1200, cuotasConLosRegimenesIndependientes := euros 1000 } : SolicitudDeRegimenComun) = false := by
  decide

/-- [RIVA 28.1.2.º] El exceso del 20 por 100 impide los efectos del régimen común. -/
theorem excesoDelVeintePorCientoImpideElRegimenComun (c : Criterios) (s : SolicitudDeRegimenComun)
    (h : excedeEnVeintePorCiento c s = true) : ¬ s.SurteEfectos c := by
  simp [SolicitudDeRegimenComun.SurteEfectos, SolicitudDeRegimenComun.surteEfectos, h]

/-- [RIVA 28.1.2.º] La renuncia del sujeto pasivo impide los efectos del régimen común. -/
theorem renunciaImpideElRegimenComun (c : Criterios) (s : SolicitudDeRegimenComun)
    (h : s.renunciadaPorElSujetoPasivo = true) : ¬ s.SurteEfectos c := by
  simp [SolicitudDeRegimenComun.SurteEfectos, SolicitudDeRegimenComun.surteEfectos, h]

/-- [RIVA 28.1.2.º] El límite del 20 por 100 es un umbral: por debajo, el régimen común surte
efectos. -/
theorem porDebajoDelVeintePorCientoSurteEfectos (c : Criterios) (s : SolicitudDeRegimenComun)
    (hp : s.presentadaEnPlazo = true) (h : excedeEnVeintePorCiento c s = false)
    (hr : s.renunciadaPorElSujetoPasivo = false)
    (ha : s.revocadaPorLaAdministracion = false) : s.SurteEfectos c := by
  simp [SolicitudDeRegimenComun.SurteEfectos, SolicitudDeRegimenComun.surteEfectos, hp, h, hr,
    ha]

/-- [RIVA 28.1.3.º] Clase de solicitud en materia de porcentaje provisional de deducción. -/
inductive ClaseDeSolicitudDelPorcentaje where
  /-- Un porcentaje provisional distinto del fijado como definitivo para el año precedente. -/
  | distintoDelFijadoComoDefinitivo
  /-- Propuesta del porcentaje provisional aplicable al inicio de la actividad (número 4.º). -/
  | alIniciarLaActividad
  /-- Porcentaje provisional del inicio cuando no se determinó el de la propuesta (número 5.º). -/
  | delInicioSinPropuesta
  deriving Repr, DecidableEq

/-- [RIVA 28.1.3.º] [RIVA 28.1.4.º] [RIVA 28.1.5.º] Solicitud en materia de porcentaje provisional de
deducción. -/
structure SolicitudDePorcentajeProvisional where
  /-- Clase de solicitud. -/
  clase : ClaseDeSolicitudDelPorcentaje := .distintoDelFijadoComoDefinitivo
  /-- Fecha de presentación de la solicitud. -/
  presentacion : Fecha := ⟨2000, 1, 1⟩
  /-- Año en el que se desea que el porcentaje surta efectos. -/
  anioDeEfectos : Nat := 2000
  /-- Fecha en que se producen las circunstancias que hacen inadecuado el porcentaje definitivo. -/
  circunstancias : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha del comienzo de la actividad. -/
  comienzo : Fecha := ⟨2000, 1, 1⟩
  /-- La solicitud se formula al presentar la declaración censal de inicio. -/
  conLaDeclaracionCensal : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 28.1.3.º] [RIVA 28.1.4.º] [RIVA 28.1.5.º] ¿Se presentó en plazo? En enero del año de los
efectos o hasta el fin del mes siguiente a las circunstancias (número 3.º), con la declaración censal
(número 4.º) o hasta el fin del mes siguiente al comienzo (número 5.º). -/
def SolicitudDePorcentajeProvisional.presentadaEnPlazo
    (s : SolicitudDePorcentajeProvisional) : Bool :=
  match s.clase with
    | .distintoDelFijadoComoDefinitivo =>
        (s.presentacion.mes == 1 && s.presentacion.anio == s.anioDeEfectos) ||
          hastaElFinDelMesSiguiente s.circunstancias s.presentacion
    | .alIniciarLaActividad => s.conLaDeclaracionCensal
    | .delInicioSinPropuesta => hastaElFinDelMesSiguiente s.comienzo s.presentacion

/-- [RIVA 28.1.3.º] Solicitud presentada el 20 de enero de 2025 con efectos en 2025: en plazo. -/
example :
    (⟨.distintoDelFijadoComoDefinitivo, ⟨2025, 1, 20⟩, 2025, ⟨2024, 7, 1⟩, ⟨2024, 7, 1⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.3.º] La misma solicitud presentada el 15 de febrero queda fuera del mes de enero. -/
example :
    (⟨.distintoDelFijadoComoDefinitivo, ⟨2025, 2, 15⟩, 2025, ⟨2024, 7, 1⟩, ⟨2024, 7, 1⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = false := by decide

/-- [RIVA 28.1.3.º.b)] Si las circunstancias se producen en el año en curso, el plazo llega al fin del
mes siguiente: circunstancias el 10 de junio y solicitud el 31 de julio. -/
example :
    (⟨.distintoDelFijadoComoDefinitivo, ⟨2025, 7, 31⟩, 2025, ⟨2025, 6, 10⟩, ⟨2024, 7, 1⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.3.º.b)] Presentada el 1 de agosto, queda fuera del fin de julio. -/
example :
    (⟨.distintoDelFijadoComoDefinitivo, ⟨2025, 8, 1⟩, 2025, ⟨2025, 6, 10⟩, ⟨2024, 7, 1⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = false := by decide

/-- [RIVA 28.1.5.º] La solicitud del porcentaje del inicio se presenta hasta el fin del mes siguiente
al comienzo: comienzo el 15 de marzo y solicitud el 30 de abril. -/
example :
    (⟨.delInicioSinPropuesta, ⟨2025, 4, 30⟩, 2025, ⟨2025, 1, 1⟩, ⟨2025, 3, 15⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.5.º] Presentada el 1 de mayo, fuera de plazo. -/
example :
    (⟨.delInicioSinPropuesta, ⟨2025, 5, 1⟩, 2025, ⟨2025, 1, 1⟩, ⟨2025, 3, 15⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = false := by decide

/-- [RIVA 28.1.4.º] La propuesta del porcentaje del inicio se presenta con la declaración censal. -/
example :
    (⟨.alIniciarLaActividad, ⟨2025, 3, 15⟩, 2025, ⟨2025, 1, 1⟩, ⟨2025, 3, 15⟩, true⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = true := by decide

/-- [RIVA 28.1.4.º] Sin la declaración censal, la propuesta no está en plazo. -/
example :
    (⟨.alIniciarLaActividad, ⟨2025, 3, 15⟩, 2025, ⟨2025, 1, 1⟩, ⟨2025, 3, 15⟩, false⟩ :
      SolicitudDePorcentajeProvisional).presentadaEnPlazo = false := by decide

/-- [RIVA 28.2] Plazo de la Administración para notificar la resolución de las solicitudes, en
meses. -/
def plazoDeLaAdministracionParaResolver : Nat := 1

/-- [RIVA 28.2] Las solicitudes se entienden concedidas si transcurre el mes sin notificación: el
silencio es positivo, al contrario que en las devoluciones del art. 31.8. -/
def silencioPositivoEnLasSolicitudesDel28 : Bool := true

/-- [RIVA 28.2] El silencio de un mes en las solicitudes del art. 28 es positivo. -/
example : silencioPositivoEnLasSolicitudesDel28 = true := by decide

/-! ## Artículo 30. Registro de devolución mensual -/

/-- [RIVA 30.5] Plazo de silencio de la solicitud de inscripción, en meses. -/
def plazoDeSilencioDelRegistro : Nat := 3

/-- [RIVA 30.5] ¿Han transcurrido los tres meses desde la presentación de la solicitud sin que el
sujeto pasivo haya recibido notificación expresa de la resolución? -/
def transcurrioElPlazoDeSilencioDelRegistro (presentacion notificacion : Fecha) : Bool :=
  decide (Fecha.AntesDe (finDePlazoMeses .deFechaAFecha presentacion plazoDeSilencioDelRegistro)
    notificacion)

/-- [RIVA 30.5] ¿Se entiende desestimada la solicitud de inscripción? Sí cuando transcurre el plazo de
silencio sin notificación expresa: el art. 30.5 permite al sujeto pasivo «entender desestimada» la
solicitud. Es el signo contrario al del art. 28.2. -/
def seEntiendeDesestimadaLaSolicitudDeInscripcion (notificacionExpresa : Bool)
    (transcurrioElPlazo : Bool) : Bool :=
  !notificacionExpresa && transcurrioElPlazo

/-- [RIVA 30.5] Presentada el 10 de noviembre de 2025 y sin notificación hasta el 11 de marzo de 2026,
la solicitud se entiende desestimada. -/
example :
    seEntiendeDesestimadaLaSolicitudDeInscripcion false
      (transcurrioElPlazoDeSilencioDelRegistro ⟨2025, 11, 10⟩ ⟨2026, 3, 11⟩) = true := by decide

/-- [RIVA 30.5] Notificada el 10 de febrero de 2026, dentro de los tres meses, no hay silencio: resuelve
la Administración. -/
example :
    seEntiendeDesestimadaLaSolicitudDeInscripcion true
      (transcurrioElPlazoDeSilencioDelRegistro ⟨2025, 11, 10⟩ ⟨2026, 2, 10⟩) = false := by decide

/-- [RIVA 30.5] El silencio del registro es desestimatorio, mientras que el del art. 28.2 es positivo. -/
theorem elSilencioDelRegistroEsDesestimatorioYElDel28Positivo :
    seEntiendeDesestimadaLaSolicitudDeInscripcion false true = true ∧
      silencioPositivoEnLasSolicitudesDel28 = true := by decide

/-- [RIVA 30.5] Con notificación expresa dentro de plazo nunca hay silencio, transcurra o no el plazo. -/
theorem laNotificacionExpresaDescartaElSilencio (t : Bool) :
    seEntiendeDesestimadaLaSolicitudDeInscripcion true t = false := by
  simp [seEntiendeDesestimadaLaSolicitudDeInscripcion]

/-- [RIVA 30.6] Años durante los que no se admite una nueva inscripción tras la exclusión. -/
def aniosDeInadmisionTrasLaExclusion : Nat := 3

/-- [RIVA 30.3] Requisitos de acceso al registro de devolución mensual. -/
structure RequisitosDelRegistro where
  /-- Letra a): solicitud mediante declaración censal. -/
  solicitudPorDeclaracionCensal : Bool := false
  /-- Letra b): al corriente de las obligaciones tributarias. -/
  alCorrienteDeObligaciones : Bool := false
  /-- Letra c): no incurso en los supuestos de baja cautelar del registro o revocación del número de
  identificación fiscal. -/
  noIncursoEnBajaCautelarORevocacionDelNif : Bool := false
  /-- Letra d): no realiza actividades que tributen en el régimen simplificado. -/
  noRealizaActividadesDelSimplificado : Bool := false
  /-- Letra f): no opta por el régimen especial de declaración anual para pequeños empresarios. -/
  noOptaPorElRegimenAnual : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 30.3] ¿Concurren todos los requisitos? -/
def RequisitosDelRegistro.cumple (r : RequisitosDelRegistro) : Bool :=
  r.solicitudPorDeclaracionCensal && r.alCorrienteDeObligaciones &&
    r.noIncursoEnBajaCautelarORevocacionDelNif && r.noRealizaActividadesDelSimplificado &&
    r.noOptaPorElRegimenAnual

/-- [RIVA 30.3] Requisitos cumplidos: los cinco concurren. -/
example : RequisitosDelRegistro.cumple ⟨true, true, true, true, true⟩ = true := by decide

/-- [RIVA 30.3.d)] Quien tributa en el régimen simplificado no puede inscribirse. -/
example : RequisitosDelRegistro.cumple ⟨true, true, true, false, true⟩ = false := by decide

/-- [RIVA 30.3.d)] El requisito del régimen simplificado es necesario. -/
theorem simplificadoImpideLaInscripcion (r : RequisitosDelRegistro)
    (h : r.noRealizaActividadesDelSimplificado = false) : r.cumple = false := by
  simp [RequisitosDelRegistro.cumple, h]

/-- [RIVA 30.3.f)] La opción por la inclusión en el registro implica la renuncia al régimen anual de
pequeños empresarios. -/
def laOpcionPorElRegistroImplicaRenunciaAlRegimenAnual : Bool := true

/-- [RIVA 30.4] Plazos de la solicitud de inscripción. -/
inductive SolicitudDeInscripcion where
  /-- En el mes de noviembre del año anterior: efectos desde el 1 de enero. -/
  | noviembreDelAnioAnterior
  /-- En el plazo de presentación de las declaraciones-liquidaciones periódicas: efectos desde el día
  siguiente al fin del período. -/
  | duranteLasAutoliquidacionesPeriodicas
  /-- Fuera de plazo: desestimación y archivo. -/
  | fueraDePlazo
  deriving Repr, DecidableEq

/-- [RIVA 30.4] Efectos de la inscripción según el momento de la solicitud. -/
inductive EfectoDeLaInscripcion where
  /-- Desde el 1 de enero del año en que debe surtir efectos. -/
  | desdeElUnoDeEnero
  /-- Desde el día siguiente al que finaliza el período de liquidación de las autoliquidaciones. -/
  | desdeElDiaSiguienteAlFinDelPeriodo
  /-- La solicitud se desestima y se archiva sin más trámite. -/
  | desestimadaYArchivada
  deriving Repr, DecidableEq

/-- [RIVA 30.4] Efecto de la solicitud de inscripción. -/
def efectoDeLaSolicitudDeInscripcion : SolicitudDeInscripcion → EfectoDeLaInscripcion
  | .noviembreDelAnioAnterior => .desdeElUnoDeEnero
  | .duranteLasAutoliquidacionesPeriodicas => .desdeElDiaSiguienteAlFinDelPeriodo
  | .fueraDePlazo => .desestimadaYArchivada

/-- [RIVA 30.4] La solicitud de noviembre produce efectos desde el 1 de enero. -/
example : efectoDeLaSolicitudDeInscripcion .noviembreDelAnioAnterior = .desdeElUnoDeEnero := by
  decide

/-- [RIVA 30.4] La solicitud presentada fuera de plazo se desestima y se archiva. -/
example : efectoDeLaSolicitudDeInscripcion .fueraDePlazo = .desestimadaYArchivada := by decide

/-- [RIVA 30.4] Una solicitud fuera de plazo no produce ninguna inscripción con efectos. -/
theorem solicitudFueraDePlazoSeArchiva :
    efectoDeLaSolicitudDeInscripcion .fueraDePlazo ≠ .desdeElUnoDeEnero := by decide

/-- [RIVA 30.7] Años de permanencia mínima en el registro. Quien se inscribió en el plazo de las
autoliquidaciones periódicas debe permanecer el año de la solicitud y el siguiente. -/
def aniosDePermanenciaMinima (solicitudDuranteLasAutoliquidaciones : Bool) : Nat :=
  if solicitudDuranteLasAutoliquidaciones then 2 else 1

/-- [RIVA 30.7] La inscripción ordinaria obliga a permanecer un año. -/
example : aniosDePermanenciaMinima false = 1 := by decide

/-- [RIVA 30.7] La inscripción durante las autoliquidaciones obliga a dos años. -/
example : aniosDePermanenciaMinima true = 2 := by decide

/-- [RIVA 30.7] La permanencia mínima de la inscripción tardía cubre el año en que se solicita y el
inmediato siguiente. -/
theorem permanenciaDeLaInscripcionTardia : aniosDePermanenciaMinima true = 2 := by decide

/-- [RIVA 30.6] La exclusión del registro impide volver a inscribirse durante tres años. -/
theorem exclusionImpideLaInscripcionDuranteTresAnios :
    aniosDeInadmisionTrasLaExclusion = 3 := by decide

/-- [RIVA 30.1] Sin inscripción en el registro solo cabe la devolución del saldo del último período de
liquidación de cada año natural. -/
def periodoDelQueSePuedeSolicitarLaDevolucion (inscritoEnElRegistro : Bool) : Bool → Bool
  | esUltimoPeriodoDelAnio => inscritoEnElRegistro || esUltimoPeriodoDelAnio

/-- [RIVA 30.1] Un sujeto no inscrito no puede pedir la devolución de un trimestre intermedio. -/
example : periodoDelQueSePuedeSolicitarLaDevolucion false false = false := by decide

/-- [RIVA 30.1] Un sujeto inscrito puede pedirla en cualquier período. -/
example : periodoDelQueSePuedeSolicitarLaDevolucion true false = true := by decide

/-- [RIVA 30.1] El no inscrito conserva la devolución del último período del año. -/
example : periodoDelQueSePuedeSolicitarLaDevolucion false true = true := by decide

/-- [RIVA 30.9] Las solicitudes de devolución de períodos distintos del último año presentadas por no
inscritos no inician el procedimiento de devolución. -/
theorem solicitudDeNoInscritoNoIniciaElProcedimiento (esUltimoPeriodoDelAnio : Bool)
    (h : esUltimoPeriodoDelAnio = false) :
    periodoDelQueSePuedeSolicitarLaDevolucion false esUltimoPeriodoDelAnio = false := by
  simp [periodoDelQueSePuedeSolicitarLaDevolucion, h]

/-- [RIVA 30.10] Los inscritos presentan sus declaraciones-liquidaciones exclusivamente por vía
electrónica y con periodicidad mensual. -/
def periodicidadDeLosInscritos : Bool := false

/-- [RIVA 30.10] El registro impone la periodicidad mensual, no la trimestral. -/
theorem losInscritosNoLiquidanPorTrimestres : periodicidadDeLosInscritos = false := by decide

/-- [RIVA 30.8] ¿Se presenta la baja voluntaria en el mes de noviembre del año anterior? -/
def laBajaVoluntariaSePresentaEnNoviembre (f : Fecha) : Bool := f.mes == 11

/-- [RIVA 30.8] La baja voluntaria de noviembre es válida. -/
example : laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 11, 30⟩ = true := by decide

/-- [RIVA 30.8] La de octubre no lo es. -/
example : laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 10, 31⟩ = false := by decide

/-- [RIVA 30.8] La baja voluntaria solo vale en noviembre: ni en octubre ni en diciembre. -/
theorem laBajaVoluntariaSoloValeEnNoviembre :
    laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 10, 31⟩ = false ∧
      laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 11, 30⟩ = true ∧
        laBajaVoluntariaSePresentaEnNoviembre ⟨2025, 12, 1⟩ = false := by
  decide

/-- [RIVA 30.8] La baja obligatoria por dejar de cumplir el requisito del régimen simplificado surte
efectos desde el inicio del mes del incumplimiento. -/
def laBajaPorIncumplimientoSurteEfectosDesdeElInicioDelMes : Bool := true

/-- [RIVA 30.8] La baja por incumplimiento se presenta en el plazo de la autoliquidación del mes en
que se produce. -/
def laBajaPorIncumplimientoSePresentaConLaAutoliquidacionDelMes : Bool := true

/-- [RIVA 30.8] Tras la baja no puede volver a solicitarse la inscripción en el mismo año natural. -/
def puedeVolverASolicitarseLaInscripcionEnElAnioDeLaBaja : Bool := false

/-- [RIVA 30.8] Quien pidió la baja no puede reinscribirse ese mismo año. -/
example : puedeVolverASolicitarseLaInscripcionEnElAnioDeLaBaja = false := by decide

/-- [RIVA 30.8] La baja por incumplimiento retrotrae sus efectos al inicio del mes. -/
theorem laBajaPorIncumplimientoRetrotraeSusEfectos :
    laBajaPorIncumplimientoSurteEfectosDesdeElInicioDelMes = true := by decide

/-! ## Artículos 30 bis a 32. Devoluciones a no establecidos y otras devoluciones -/

/-- [RIVA 30 bis] Plazo de solicitud de los transportistas por carretera, en días naturales del mes
siguiente a la adquisición. -/
def plazoDeSolicitudDelTransportista : Nat := 20

/-- [RIVA 30 bis] Masa máxima autorizada, en kilogramos, que debe alcanzar la categoría N1. -/
def masaMinimaDeLaCategoriaN1 : Nat := 2500

/-- [RIVA 30 bis] Categorías de vehículos del art. 4 del Reglamento (UE) 2018/858 que dan derecho a la
devolución en el transporte de mercancías por carretera. -/
inductive CategoriaDeVehiculo where
  /-- Categoría N1 con su masa máxima autorizada en kilogramos. -/
  | n1 (masaMaximaAutorizada : Nat)
  /-- Categoría N2. -/
  | n2
  /-- Categoría N3. -/
  | n3
  /-- Cualquier otra categoría. -/
  | otra
  deriving Repr, DecidableEq

/-- [RIVA 30 bis] ¿Está la categoría comprendida en la devolución del transporte de mercancías? N1
solo desde 2.500 kilogramos de masa máxima autorizada. -/
def CategoriaDeVehiculo.admitida : CategoriaDeVehiculo → Bool
  | .n1 masa => decide (masaMinimaDeLaCategoriaN1 ≤ masa)
  | .n2 => true
  | .n3 => true
  | .otra => false

/-- [RIVA 30 bis] Una N1 de 2.500 kilogramos está admitida. -/
example : (CategoriaDeVehiculo.n1 2500).admitida = true := by decide

/-- [RIVA 30 bis] Una N1 de 2.499 kilogramos no está admitida. -/
example : (CategoriaDeVehiculo.n1 2499).admitida = false := by decide

/-- [RIVA 30 bis] Las N2 y N3 están admitidas sin límite de masa. -/
example : CategoriaDeVehiculo.n3.admitida = true := by decide

/-- [RIVA 30 bis] La N1 por debajo de 2.500 kilogramos queda fuera de la devolución. -/
theorem n1PorDebajoDeLaMasaNoSeAdmite (masa : Nat) (h : masa < masaMinimaDeLaCategoriaN1) :
    (CategoriaDeVehiculo.n1 masa).admitida = false := by
  simpa [CategoriaDeVehiculo.admitida, masaMinimaDeLaCategoriaN1] using
    decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)

/-- [RIVA 30 ter] Plazo para remitir la solicitud al Estado miembro donde se soportaron las cuotas, en
días. -/
def plazoDeRemisionAlEstadoMiembro : Nat := 15

/-- [RIVA 30 ter] ¿Procede remitir la solicitud al Estado miembro? No procede en las tres
circunstancias del apartado 2. -/
def procedeLaRemisionAlEstadoMiembro (fueEmpresario : Bool)
    (soloOperacionesSinDeduccionTotal : Bool)
    (soloRegimenesDeAgriculturaORecargo : Bool) : Bool :=
  fueEmpresario && !soloOperacionesSinDeduccionTotal && !soloRegimenesDeAgriculturaORecargo

/-- [RIVA 30 ter] Quien solo tributa por el régimen de la agricultura no remite la solicitud. -/
example : procedeLaRemisionAlEstadoMiembro true false true = false := by decide

/-- [RIVA 30 ter] Quien realizó operaciones con derecho a deducción sí la remite. -/
example : procedeLaRemisionAlEstadoMiembro true false false = true := by decide

/-- [RIVA 30 ter] La remisión exige haber actuado como empresario o profesional. -/
theorem sinCondicionDeEmpresarioNoSeRemite :
    procedeLaRemisionAlEstadoMiembro false false false = false := by decide

/-- [RIVA 31.3] Meses mínimos del período de devolución. -/
def mesesMinimosDelPeriodoDeDevolucion : Nat := 3

/-- [RIVA 31.3] Meses máximos del período de devolución. -/
def mesesMaximosDelPeriodoDeDevolucion : Nat := 12

/-- [RIVA 31.5] Importe mínimo de la solicitud cuando el período es inferior al año natural, en
céntimos. -/
def importeMinimoPorPeriodoInferiorAlAnio : Centimos := euros 400

/-- [RIVA 31.5] Importe mínimo de la solicitud cuando el período es el año natural o su parte
restante, en céntimos. -/
def importeMinimoPorAnioNaturalOParteRestante : Centimos := euros 50

/-- [RIVA 31.1.c)] Base imponible a partir de la cual se acompaña copia electrónica de la factura, en
céntimos. -/
def baseQueExigeCopiaDeLaFactura : Centimos := euros 1000

/-- [RIVA 31.1.c)] Base imponible del carburante a partir de la cual se acompaña copia, en
céntimos. -/
def baseQueExigeCopiaDeLaFacturaDeCarburante : Centimos := euros 250

/-- [RIVA 31] Solicitud de devolución de un empresario o profesional no establecido en el territorio de
aplicación del Impuesto. -/
structure SolicitudDeDevolucionNoEstablecido where
  /-- Meses que comprende el período de devolución. -/
  mesesDelPeriodo : Nat := 0
  /-- El período es la parte restante del año natural. -/
  esParteRestanteDelAnioNatural : Bool := false
  /-- Importe del Impuesto incluido en la solicitud. -/
  importeDelImpuesto : Centimos := 0
  /-- Año natural en que se soportaron las cuotas. -/
  anioEnQueSeSoportaronLasCuotas : Nat := 0
  /-- Fecha de presentación de la solicitud. -/
  fechaDePresentacion : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- [RIVA 31.3] ¿Es válido el período de devolución? No superior al año natural ni inferior a tres
meses, salvo que sea la parte restante del año. -/
def SolicitudDeDevolucionNoEstablecido.periodoValido
    (s : SolicitudDeDevolucionNoEstablecido) : Bool :=
  (s.mesesDelPeriodo ≤ mesesMaximosDelPeriodoDeDevolucion &&
      mesesMinimosDelPeriodoDeDevolucion ≤ s.mesesDelPeriodo) ||
    (s.esParteRestanteDelAnioNatural && s.mesesDelPeriodo < mesesMinimosDelPeriodoDeDevolucion)

/-- [RIVA 31.5] Importe mínimo aplicable: 400 euros para el período inferior al año y 50 euros para el
año natural o su parte restante. -/
def SolicitudDeDevolucionNoEstablecido.importeMinimo
    (s : SolicitudDeDevolucionNoEstablecido) : Centimos :=
  if s.mesesDelPeriodo == mesesMaximosDelPeriodoDeDevolucion || s.esParteRestanteDelAnioNatural then
    importeMinimoPorAnioNaturalOParteRestante
  else importeMinimoPorPeriodoInferiorAlAnio

/-- [RIVA 31.5] ¿Alcanza el importe el mínimo? -/
def SolicitudDeDevolucionNoEstablecido.cumpleElImporteMinimo
    (s : SolicitudDeDevolucionNoEstablecido) : Bool :=
  decide (s.importeMinimo ≤ s.importeDelImpuesto)

/-- [RIVA 31.4] Plazo de presentación: hasta el 30 de septiembre siguiente al año en que se soportaron
las cuotas. -/
def SolicitudDeDevolucionNoEstablecido.finDelPlazoDePresentacion
    (s : SolicitudDeDevolucionNoEstablecido) : Fecha :=
  ⟨s.anioEnQueSeSoportaronLasCuotas + 1, 9, 30⟩

/-- [RIVA 31.4] ¿Se presentó en plazo? -/
def SolicitudDeDevolucionNoEstablecido.presentadaEnPlazo
    (s : SolicitudDeDevolucionNoEstablecido) : Bool :=
  decide (Fecha.AntesOIgual s.fechaDePresentacion s.finDelPlazoDePresentacion)

/-- [RIVA 31.3] Un período de tres meses es válido. -/
example :
    (⟨3, false, euros 400, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).periodoValido = true := by decide

/-- [RIVA 31.3] Un período de dos meses solo vale si es la parte restante del año natural. -/
example :
    (⟨2, false, euros 400, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).periodoValido = false := by decide

/-- [RIVA 31.3] Dos meses que son la parte restante del año natural sí valen. -/
example :
    (⟨2, true, euros 400, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).periodoValido = true := by decide

/-- [RIVA 31.3] Un período de trece meses supera el año natural y no vale. -/
example :
    (⟨13, false, euros 400, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).periodoValido = false := by decide

/-- [RIVA 31.5] Con un período de tres meses el mínimo es de 400 euros. -/
example :
    (⟨3, false, euros 400, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).cumpleElImporteMinimo = true := by decide

/-- [RIVA 31.5] Con 399 euros y un período de tres meses no se alcanza el mínimo. -/
example :
    (⟨3, false, euros 399, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).cumpleElImporteMinimo = false := by decide

/-- [RIVA 31.5] Con el año natural completo el mínimo baja a 50 euros. -/
example :
    (⟨12, false, euros 50, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).cumpleElImporteMinimo = true := by decide

/-- [RIVA 31.5] El mínimo del año natural no admite los 49 euros. -/
example :
    (⟨12, false, euros 49, 2024, ⟨2025, 4, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).cumpleElImporteMinimo = false := by decide

/-- [RIVA 31.4] Presentada el 30 de septiembre del año siguiente, está en plazo. -/
example :
    (⟨12, false, euros 400, 2024, ⟨2025, 9, 30⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).presentadaEnPlazo = true := by decide

/-- [RIVA 31.4] Presentada el 1 de octubre, está fuera de plazo. -/
example :
    (⟨12, false, euros 400, 2024, ⟨2025, 10, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).presentadaEnPlazo = false := by decide

/-- [RIVA 31.5] El mínimo del período inferior al año es mayor que el del año completo. -/
theorem elMinimoDelPeriodoInferiorEsMayor :
    importeMinimoPorAnioNaturalOParteRestante < importeMinimoPorPeriodoInferiorAlAnio := by decide

/-- [RIVA 31.3] El período de tres meses es el mínimo y uno de dos meses sin ser parte restante del año
no vale. -/
theorem dosMesesSinSerParteRestanteNoValen :
    (⟨2, false, euros 1000, 2024, ⟨2025, 1, 1⟩⟩ :
      SolicitudDeDevolucionNoEstablecido).periodoValido = false := by decide

/-- [RIVA 31.1.c)] La copia de la factura se exige por encima de 1.000 euros y de 250 en el
carburante. -/
def exigeCopiaDeLaFactura (base : Centimos) (esCarburante : Bool) : Bool :=
  decide ((if esCarburante then baseQueExigeCopiaDeLaFacturaDeCarburante else baseQueExigeCopiaDeLaFactura) < base)

/-- [RIVA 31.1.c)] Una factura de 1.001 euros exige copia. -/
example : exigeCopiaDeLaFactura (euros 1001) false = true := by decide

/-- [RIVA 31.1.c)] Una de 1.000 euros no la exige: el texto dice «supere». -/
example : exigeCopiaDeLaFactura (euros 1000) false = false := by decide

/-- [RIVA 31.1.c)] En el carburante basta superar 250 euros. -/
example : exigeCopiaDeLaFactura (euros 251) true = true := by decide

/-- [RIVA 31.1.c)] El umbral del carburante no alcanza a 250 euros exactos. -/
theorem carburanteEnElUmbralNoExigeCopia :
    exigeCopiaDeLaFactura (euros 250) true = false := by decide

/-- [RIVA 31.7] Plazo para requerir información adicional, en meses desde la recepción. -/
def plazoDeLaSolicitudDeInformacion : Nat := 4

/-- [RIVA 31.7] Plazo para atender la información requerida, en meses. -/
def plazoDeContestacionALaInformacion : Nat := 1

/-- [RIVA 31.8] Plazo de resolución sin información adicional, en meses. -/
def plazoDeResolucionSinInformacion : Nat := 4

/-- [RIVA 31.8] Plazo de resolución desde la información adicional, en meses. -/
def plazoDeResolucionConInformacion : Nat := 2

/-- [RIVA 31.8] Duración mínima del procedimiento con información adicional, en meses. -/
def duracionMinimaConInformacion : Nat := 6

/-- [RIVA 31.8] Plazo máximo de resolución, en meses. -/
def plazoMaximoDeResolucion : Nat := 8

/-- [RIVA 31.9] Plazo de abono una vez reconocida la devolución, en días. -/
def plazoDeAbonoDeLaDevolucion : Nat := 10

/-- [RIVA 31.8] El plazo máximo de ocho meses absorbe los demás: cuatro de resolución, dos desde la
información y seis de duración mínima. -/
theorem elPlazoMaximoAbsorbeLosDemas :
    plazoDeResolucionSinInformacion ≤ plazoMaximoDeResolucion ∧
      plazoDeResolucionConInformacion ≤ plazoMaximoDeResolucion ∧
        duracionMinimaConInformacion ≤ plazoMaximoDeResolucion := by decide

/-- [RIVA 31.8] Transcurrido el plazo sin notificación, la solicitud se entiende desestimada. -/
def silencioEnLaSolicitudDeDevolucion (notificadaEnPlazo : Bool) : Bool :=
  notificadaEnPlazo

/-- [RIVA 31.8] Sin notificación expresa, la solicitud se entiende desestimada. -/
example : silencioEnLaSolicitudDeDevolucion false = false := by decide

/-- [RIVA 31.8] El silencio es negativo: la falta de notificación no equivale a concesión. -/
theorem elSilencioEsNegativo :
    silencioEnLaSolicitudDeDevolucion false ≠ silencioEnLaSolicitudDeDevolucion true := by decide

/-- [RIVA 28.2] [RIVA 31.8] El silencio del art. 28 favorece al sujeto pasivo y el del art. 31 le
perjudica: son reglas contrarias y el modelo las distingue. -/
theorem elSilencioDel28NoEsElDel31 :
    silencioPositivoEnLasSolicitudesDel28 = true ∧
      silencioEnLaSolicitudDeDevolucion false = false := by
  decide

/-- [RIVA 31 bis.1.d).3.º] Certificación del Estado de establecimiento que acredita la actividad sujeta
al Impuesto o a un tributo análogo. -/
structure DocumentacionDelNoComunitario where
  /-- Certificación de las autoridades del Estado de establecimiento. -/
  certificacionDelEstado : Bool := false
  /-- Poder de representación, cuando actúa un representante. -/
  poderDeRepresentacion : Bool := false
  /-- Compromiso de reembolsar las devoluciones improcedentes. -/
  compromisoDeReembolso : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 31 bis.1.d).3.º] Sin la certificación del Estado no se considera presentada la solicitud. -/
def DocumentacionDelNoComunitario.solicitudPresentada
    (d : DocumentacionDelNoComunitario) : Bool :=
  d.certificacionDelEstado && d.poderDeRepresentacion && d.compromisoDeReembolso

/-- [RIVA 31 bis] Con certificación, poder y compromiso, la solicitud está presentada. -/
example : DocumentacionDelNoComunitario.solicitudPresentada ⟨true, true, true⟩ = true := by decide

/-- [RIVA 31 bis] Sin la certificación del Estado la solicitud no está presentada. -/
example : DocumentacionDelNoComunitario.solicitudPresentada ⟨false, true, true⟩ = false := by decide

/-- [RIVA 31 bis] La certificación del Estado es necesaria para tener por presentada la solicitud. -/
theorem sinCertificacionNoHaySolicitud (d : DocumentacionDelNoComunitario)
    (h : d.certificacionDelEstado = false) : d.solicitudPresentada = false := by
  simp [DocumentacionDelNoComunitario.solicitudPresentada, h]

/-- [RIVA 32] Documentos que se adjuntan a la solicitud de devolución por entregas ocasionales de
medios de transporte nuevos. -/
structure DocumentosDelMedioDeTransporteNuevo where
  /-- Original de la factura en la que consta la cuota cuya devolución se solicita. -/
  facturaDeLaCuotaSoportada : Bool := false
  /-- Original de la factura de la entrega ocasional. -/
  facturaDeLaEntregaOcasional : Bool := false
  /-- Las dos facturas contienen los datos técnicos del medio de transporte. -/
  datosTecnicosDelMedio : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 32] La solicitud exige las dos facturas con los datos técnicos del medio de transporte. -/
def DocumentosDelMedioDeTransporteNuevo.completos
    (d : DocumentosDelMedioDeTransporteNuevo) : Bool :=
  d.facturaDeLaCuotaSoportada && d.facturaDeLaEntregaOcasional && d.datosTecnicosDelMedio

/-- [RIVA 32] Con las dos facturas y los datos técnicos, la documentación está completa. -/
example : DocumentosDelMedioDeTransporteNuevo.completos ⟨true, true, true⟩ = true := by decide

/-- [RIVA 32] Sin la factura de la entrega ocasional no hay devolución. -/
example : DocumentosDelMedioDeTransporteNuevo.completos ⟨true, false, true⟩ = false := by decide

/-- [RIVA 32] Las dos facturas son necesarias. -/
theorem sinFacturaDeLaEntregaNoProcede (d : DocumentosDelMedioDeTransporteNuevo)
    (h : d.facturaDeLaEntregaOcasional = false) : d.completos = false := by
  simp [DocumentosDelMedioDeTransporteNuevo.completos, h]

/-! ## Artículos 33 a 37. Opción, renuncia y ámbito del régimen simplificado -/

/-- [RIVA 33.1] Mes anterior al inicio del año natural en que la opción o la renuncia deben surtir
efecto. -/
def mesDeLaOpcionYDeLaRenuncia : Nat := 12

/-- [RIVA 33.1] [RIVA 33.2] Validez mínima de la renuncia, en años. -/
def aniosDeValidezMinimaDeLaRenuncia : Nat := 3

/-- [RIVA 33.1] ¿Cae la declaración censal en el mes de diciembre anterior? -/
def esDiciembre (f : Fecha) : Bool := f.mes == mesDeLaOpcionYDeLaRenuncia

/-- [RIVA 33.2] Momento de la renuncia a los regímenes simplificado y de la agricultura. -/
inductive MomentoDeLaRenuncia where
  /-- Al presentar la declaración de comienzo de la actividad: efectos desde el inicio. -/
  | alComienzoDeLaActividad
  /-- Durante el mes de diciembre anterior al inicio del año natural. -/
  | diciembreAnterior
  /-- Se entiende realizada al presentar en plazo la primera declaración-liquidación aplicando el
  régimen general. -/
  | enLaPrimeraAutoliquidacion
  /-- Fuera de los plazos del artículo. -/
  | fueraDePlazo
  deriving Repr, DecidableEq

/-- [RIVA 33] Renuncia a los regímenes especiales simplificado y de la agricultura, ganadería y
pesca. -/
structure RenunciaAlRegimenEspecial where
  /-- Momento de la renuncia. -/
  momento : MomentoDeLaRenuncia := .diciembreAnterior
  /-- Art. 35: en las entidades en régimen de atribución de rentas la renuncia la formulan todos los
  socios, herederos, comuneros o partícipes. -/
  formuladaPorTodosLosParticipes : Bool := true
  /-- Art. 33.2, párrafo quinto: en el año inmediato anterior se superó el límite que determina el
  ámbito del régimen. -/
  seSuperoElLimiteElAnioAnterior : Bool := false
  /-- Art. 33.2, párrafo sexto: la renuncia a la estimación objetiva del IRPF supone la renuncia a los
  dos regímenes del IVA. -/
  renuncioALaEstimacionObjetivaDelIRPF : Bool := false
  /-- Fecha de la declaración. -/
  fechaDeLaDeclaracion : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- [RIVA 33.2] ¿Procede la renuncia en el momento elegido? -/
def RenunciaAlRegimenEspecial.procede (r : RenunciaAlRegimenEspecial) : Bool :=
  (match r.momento with
    | .fueraDePlazo => false
    | .diciembreAnterior => esDiciembre r.fechaDeLaDeclaracion
    | _ => true) &&
    r.formuladaPorTodosLosParticipes

/-- [RIVA 33.2] ¿Tiene efecto la renuncia? La renuncia formulada cuando el año anterior se superó el
límite se tiene por no efectuada. -/
def RenunciaAlRegimenEspecial.tieneEfecto (r : RenunciaAlRegimenEspecial) : Bool :=
  r.procede && !r.seSuperoElLimiteElAnioAnterior

/-- [RIVA 33] Predicado de efectos, decidible. -/
def RenunciaAlRegimenEspecial.TieneEfecto (r : RenunciaAlRegimenEspecial) : Prop :=
  r.tieneEfecto = true

instance (r : RenunciaAlRegimenEspecial) : Decidable r.TieneEfecto := by
  unfold RenunciaAlRegimenEspecial.TieneEfecto
  infer_instance

/-- [RIVA 33.2] Renuncia de diciembre, formulada por todos, sin superar el límite: tiene efecto. -/
example : (⟨.diciembreAnterior, true, false, false, ⟨2024, 12, 15⟩⟩ : RenunciaAlRegimenEspecial).TieneEfecto := by
  decide

/-- [RIVA 33.2] Si el año anterior se superó el límite, la renuncia se tiene por no efectuada. -/
example :
    ¬ (⟨.diciembreAnterior, true, true, false, ⟨2024, 12, 15⟩⟩ : RenunciaAlRegimenEspecial).TieneEfecto := by
  decide

/-- [RIVA 33.2] La renuncia presentada fuera de plazo no tiene efecto. -/
example :
    ¬ (⟨.fueraDePlazo, true, false, false, ⟨2024, 12, 15⟩⟩ : RenunciaAlRegimenEspecial).TieneEfecto := by
  decide

/-- [RIVA 35] En las entidades en régimen de atribución la renuncia debe formularla la totalidad de
los partícipes. -/
example :
    ¬ (⟨.diciembreAnterior, false, false, false, ⟨2024, 12, 15⟩⟩ : RenunciaAlRegimenEspecial).TieneEfecto := by
  decide

/-- [RIVA 33.2] Superar el límite el año anterior deja la renuncia sin efecto. -/
theorem laRenunciaConLimiteSuperadoNoTieneEfecto (r : RenunciaAlRegimenEspecial)
    (h : r.seSuperoElLimiteElAnioAnterior = true) : ¬ r.TieneEfecto := by
  simp [RenunciaAlRegimenEspecial.TieneEfecto, RenunciaAlRegimenEspecial.tieneEfecto, h]

/-- [RIVA 35] La renuncia de una entidad en atribución exige el acuerdo de todos sus partícipes. -/
theorem sinTodosLosParticipesNoHayRenuncia (r : RenunciaAlRegimenEspecial)
    (h : r.formuladaPorTodosLosParticipes = false) : ¬ r.TieneEfecto := by
  simp [RenunciaAlRegimenEspecial.TieneEfecto, RenunciaAlRegimenEspecial.tieneEfecto,
    RenunciaAlRegimenEspecial.procede, h]

/-- [RIVA 36.1.b).a')] Límite anual de las actividades empresariales o profesionales distintas de las
agrícolas, forestales y ganaderas, en céntimos. -/
def limiteDeLasActividadesNoAgricolas : Centimos := euros 150000

/-- [RIVA 36.1.b).b')] Límite anual del conjunto de actividades agrícolas, forestales y ganaderas, en
céntimos. -/
def limiteDeLasActividadesAgricolas : Centimos := euros 250000

/-- [RIVA 36.1.f)] Límite anual de las adquisiciones e importaciones de bienes y servicios, excluidos
los elementos del inmovilizado, en céntimos. -/
def limiteDeLasAdquisiciones : Centimos := euros 150000

/-- [RIVA 36.1.b)] Eleva al año el importe de una actividad iniciada el año anterior: `importe · 12 /
meses`. -/
def elevarAlAnio (importe : Centimos) (mesesDeActividad : Nat) : Centimos :=
  if mesesDeActividad = 0 then importe else importe * 12 / mesesDeActividad

/-- [RIVA 36.1.b)] Cincuenta mil euros en seis meses de actividad se elevan a cien mil al año. -/
example : elevarAlAnio (euros 50000) 6 = euros 100000 := by decide

/-- [RIVA 36.1.b)] Sin meses de actividad declarados no se eleva nada. -/
example : elevarAlAnio (euros 50000) 0 = euros 50000 := by decide

/-- [RIVA 36.1.b)] Volúmenes del régimen simplificado. -/
structure VolumenesDelSimplificado where
  /-- Entregas del conjunto de actividades no agrícolas, forestales ni ganaderas. -/
  entregasNoAgricolas : Centimos := 0
  /-- Entregas del conjunto de actividades agrícolas, forestales y ganaderas. -/
  entregasAgricolas : Centimos := 0
  /-- Adquisiciones e importaciones de bienes y servicios, excluido el inmovilizado. -/
  adquisicionesEImportaciones : Centimos := 0
  /-- La actividad se inició el año inmediato anterior. -/
  iniciadaElAnioAnterior : Bool := false
  /-- Meses de actividad del año del inicio. -/
  mesesDeActividad : Nat := 12
  deriving Repr, DecidableEq

/-- [RIVA 36.1.b)] Importe computable, elevado al año si la actividad se inició el año anterior. -/
def VolumenesDelSimplificado.alAnio (v : VolumenesDelSimplificado)
    (importe : Centimos) : Centimos :=
  if v.iniciadaElAnioAnterior then elevarAlAnio importe v.mesesDeActividad else importe

/-- [RIVA 36.1.b)] ¿Supera alguno de los tres límites? -/
def VolumenesDelSimplificado.superaAlgunLimite (v : VolumenesDelSimplificado) : Bool :=
  decide (limiteDeLasActividadesNoAgricolas < v.alAnio v.entregasNoAgricolas) ||
    decide (limiteDeLasActividadesAgricolas < v.alAnio v.entregasAgricolas) ||
      decide (limiteDeLasAdquisiciones < v.alAnio v.adquisicionesEImportaciones)

/-- [RIVA 36.1.b)] Predicado de superación, decidible. -/
def VolumenesDelSimplificado.SuperaAlgunLimite (v : VolumenesDelSimplificado) : Prop :=
  v.superaAlgunLimite = true

instance (v : VolumenesDelSimplificado) : Decidable v.SuperaAlgunLimite := by
  unfold VolumenesDelSimplificado.SuperaAlgunLimite
  infer_instance

/-- [RIVA 36.1.b)] 150.000 euros exactos de entregas no agrícolas no superan el límite: el texto dice
«haber superado». -/
example :
    ¬ (⟨euros 150000, 0, 0, false, 12⟩ : VolumenesDelSimplificado).SuperaAlgunLimite := by decide

/-- [RIVA 36.1.b)] 150.001 euros sí lo superan. -/
example : (⟨euros 150001, 0, 0, false, 12⟩ : VolumenesDelSimplificado).SuperaAlgunLimite := by
  decide

/-- [RIVA 36.1.b).b')] 250.000 euros de entregas agrícolas no superan su límite. -/
example : ¬ (⟨0, euros 250000, 0, false, 12⟩ : VolumenesDelSimplificado).SuperaAlgunLimite := by
  decide

/-- [RIVA 36.1.f)] 150.001 euros de adquisiciones superan el límite aunque no haya ventas. -/
example : (⟨0, 0, euros 150001, false, 12⟩ : VolumenesDelSimplificado).SuperaAlgunLimite := by
  decide

/-- [RIVA 36.1.b)] La elevación al año puede convertir en superación lo que en el año del inicio no lo
era: 80.000 euros en seis meses son 160.000 al año. -/
example : (⟨euros 80000, 0, 0, true, 6⟩ : VolumenesDelSimplificado).SuperaAlgunLimite := by decide

/-- [RIVA 36.1.b)] Sin la elevación, esos mismos 80.000 euros no superan el límite. -/
example : ¬ (⟨euros 80000, 0, 0, false, 6⟩ : VolumenesDelSimplificado).SuperaAlgunLimite := by
  decide

/-- [RIVA 36.1.b)] Los límites se superan en sentido estricto: el importe exacto no excluye. -/
theorem elImporteExactoNoSuperaElLimite :
    ¬ (⟨limiteDeLasActividadesNoAgricolas, 0, 0, false, 12⟩ :
        VolumenesDelSimplificado).SuperaAlgunLimite := by decide

/-- [RIVA 34] Sujetos que pueden tributar por el régimen simplificado. -/
inductive SujetoDelSimplificado where
  /-- Persona física. -/
  | personaFisica
  /-- Entidad en régimen de atribución de rentas del IRPF cuyos socios, herederos, comuneros o
  partícipes son todos personas físicas. -/
  | entidadConTodosLosSociosPersonasFisicas
  /-- Entidad en régimen de atribución de rentas con algún partícipe que no es persona física. -/
  | entidadConSociosQueNoSonPersonasFisicas
  /-- Sociedad mercantil u otra persona jurídica. -/
  | sociedadMercantil
  deriving Repr, DecidableEq

/-- [RIVA 34.1.º] ¿Puede el sujeto tributar por el régimen simplificado? -/
def SujetoDelSimplificado.admitido : SujetoDelSimplificado → Bool
  | .personaFisica => true
  | .entidadConTodosLosSociosPersonasFisicas => true
  | .entidadConSociosQueNoSonPersonasFisicas => false
  | .sociedadMercantil => false

/-- [RIVA 34.1.º] La persona física está admitida. -/
example : SujetoDelSimplificado.personaFisica.admitido = true := by decide

/-- [RIVA 34.1.º] La entidad con un socio que no es persona física no está admitida. -/
example : SujetoDelSimplificado.entidadConSociosQueNoSonPersonasFisicas.admitido = false := by
  decide

/-- [RIVA 34.1.º] La sociedad mercantil no está admitida. -/
example : SujetoDelSimplificado.sociedadMercantil.admitido = false := by decide

/-- [RIVA 34.1.º] Solo la persona física y la entidad en atribución con todos los partícipes personas
físicas quedan dentro. -/
theorem soloDosSujetosAdmitidos (s : SujetoDelSimplificado) (h : s.admitido = true) :
    s = .personaFisica ∨ s = .entidadConTodosLosSociosPersonasFisicas := by
  cases s <;> simp_all [SujetoDelSimplificado.admitido]

/-- [RIVA 37.1] Cada actividad de la estimación objetiva del IRPF es una actividad independiente a
efectos del régimen simplificado, salvo que le sea de aplicación otro régimen especial. -/
def actividadIndependienteDelSimplificado (sujetaAOtroRegimenEspecial : Bool) : Bool :=
  !sujetaAOtroRegimenEspecial

/-- [RIVA 37.1] La actividad no sujeta a otro régimen especial es independiente. -/
example : actividadIndependienteDelSimplificado false = true := by decide

/-- [RIVA 37.1] La sujeta al régimen del recargo o de la agricultura no entra en el simplificado. -/
example : actividadIndependienteDelSimplificado true = false := by decide

/-- [RIVA 36.1] Causas de exclusión del régimen simplificado. -/
inductive CausaDeExclusionDelSimplificado where
  /-- Letra a): superar los límites que para cada actividad determine el Ministro. -/
  | superacionDeLosLimitesDeLaActividad
  /-- Letra b): superar los 150.000 o 250.000 euros anuales de entregas. -/
  | superacionDeLosImportesDeEntregas
  /-- Letra c): modificación normativa del ámbito objetivo. -/
  | modificacionNormativaDelAmbito
  /-- Letra d): quedar excluido de la estimación objetiva del IRPF. -/
  | exclusionDeLaEstimacionObjetivaDelIRPF
  /-- Letra e): realizar actividades no acogidas a los regímenes especiales del comercio minorista. -/
  | otrasActividadesNoAcogidas
  /-- Letra f): superar los 150.000 euros anuales de adquisiciones e importaciones. -/
  | superacionDeLasAdquisiciones
  deriving Repr, DecidableEq

/-- [RIVA 36.2] ¿Surte efectos la exclusión en el mismo año en que se produce? Solo la exclusión de la
estimación objetiva del IRPF; las demás, en el año inmediato posterior. -/
def CausaDeExclusionDelSimplificado.surteEfectosElMismoAnio :
    CausaDeExclusionDelSimplificado → Bool
  | .exclusionDeLaEstimacionObjetivaDelIRPF => true
  | _ => false

/-- [RIVA 36.2] La exclusión por la estimación objetiva del IRPF surte efectos el mismo año. -/
example :
    CausaDeExclusionDelSimplificado.exclusionDeLaEstimacionObjetivaDelIRPF.surteEfectosElMismoAnio =
      true := by
  decide

/-- [RIVA 36.2] La superación de los importes de entregas surte efectos al año siguiente. -/
example :
    CausaDeExclusionDelSimplificado.superacionDeLosImportesDeEntregas.surteEfectosElMismoAnio =
      false := by
  decide

/-- [RIVA 36.2] Solo la exclusión del IRPF objetiva es inmediata; las demás esperan al año siguiente.
-/
theorem soloLaExclusionDelIRPFEsInmediata (c : CausaDeExclusionDelSimplificado)
    (h : c.surteEfectosElMismoAnio = true) : c = .exclusionDeLaEstimacionObjetivaDelIRPF := by
  cases c <;> simp_all [CausaDeExclusionDelSimplificado.surteEfectosElMismoAnio]

/-! ## Artículos 38 a 42. Cuota, periodificación y declaraciones del régimen simplificado -/

/-- [RIVA 38.1] Cuota derivada del régimen simplificado: cuotas devengadas por módulos menos las
cuotas soportadas deducibles, con la cuota mínima que fije la orden ministerial. -/
structure CuotaDelSimplificado where
  /-- Cuotas devengadas por la imputación de índices y módulos. -/
  cuotasPorModulos : Centimos := 0
  /-- Cuotas soportadas o satisfechas deducibles del art. 123.uno.A), párrafo segundo, de la Ley. -/
  cuotasSoportadasDeducibles : Centimos := 0
  /-- Importe mínimo de las cuotas a ingresar que fije el Ministro para la actividad. -/
  cuotaMinima : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIVA 38.1] Cuota a ingresar: el exceso de las cuotas por módulos sobre las deducibles, sin bajar
de la cuota mínima. -/
def CuotaDelSimplificado.cuotaAIngresar (q : CuotaDelSimplificado) : Centimos :=
  maxCentimos (q.cuotasPorModulos - q.cuotasSoportadasDeducibles) q.cuotaMinima

/-- [RIVA 38.1] 10.000 euros por módulos y 2.000 deducibles: la cuota es 8.000. -/
example : (⟨euros 10000, euros 2000, 0⟩ : CuotaDelSimplificado).cuotaAIngresar = euros 8000 := by
  decide

/-- [RIVA 38.1] Con cuota mínima de 8.500 euros, la cuota sube a 8.500. -/
example :
    (⟨euros 10000, euros 2000, euros 8500⟩ : CuotaDelSimplificado).cuotaAIngresar = euros 8500 := by
  decide

/-- [RIVA 38.1] La cuota mínima no rebaja nunca la cuota derivada de los módulos. -/
example :
    (⟨euros 10000, euros 2000, euros 7000⟩ : CuotaDelSimplificado).cuotaAIngresar = euros 8000 := by
  decide

/-- [RIVA 38.1] La cuota a ingresar nunca es inferior a la mínima. -/
theorem laCuotaNoBajaDelMinimo (q : CuotaDelSimplificado) :
    q.cuotaMinima ≤ q.cuotaAIngresar := by
  unfold CuotaDelSimplificado.cuotaAIngresar maxCentimos
  split
  · exact Nat.le_refl _
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- [RIVA 38.1] Sin cuota mínima, la cuota es exactamente el exceso de las deducibles. -/
theorem sinMinimoLaCuotaEsLaDiferencia (a b : Centimos) :
    (⟨a, b, 0⟩ : CuotaDelSimplificado).cuotaAIngresar = maxCentimos (a - b) 0 := by
  rfl

/-- [RIVA 39] Número de trimestres en que se ingresan cantidades a cuenta del resultado anual. -/
def trimestresDeIngresoACuenta : Nat := 3

/-- [RIVA 39] Los tres primeros trimestres del año se ingresan a cuenta y el resultado se determina al
terminar el año. -/
theorem seIngresaACuentaEnLosTresPrimerosTrimestres :
    trimestresDeIngresoACuenta = 3 := by decide

/-- [RIVA 40] Libro registro de facturas recibidas del régimen simplificado: se anotan separadamente
las adquisiciones de activos fijos y las de cada sector diferenciado. -/
structure LibroDelSimplificado where
  /-- Facturas de adquisiciones e importaciones afectas al régimen. -/
  facturasRecibidas : Nat := 0
  /-- Activos fijos separados de las operaciones corrientes. -/
  activosFijosSeparados : Bool := false
  /-- Adquisiciones de cada sector diferenciado, anotadas por separado. -/
  sectoresSeparados : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 40.1] ¿Cumple el libro las separaciones exigidas? -/
def LibroDelSimplificado.cumple (l : LibroDelSimplificado) : Bool :=
  l.activosFijosSeparados && l.sectoresSeparados

/-- [RIVA 40.1] Con las dos separaciones, el libro cumple. -/
example : (⟨5, true, true⟩ : LibroDelSimplificado).cumple = true := by decide

/-- [RIVA 40.1] Sin separar los activos fijos no cumple. -/
example : (⟨5, false, true⟩ : LibroDelSimplificado).cumple = false := by decide

/-- [RIVA 40.1] La separación de los activos fijos es necesaria. -/
theorem sinSepararLosActivosFijosNoCumple (l : LibroDelSimplificado)
    (h : l.activosFijosSeparados = false) : l.cumple = false := by
  simp [LibroDelSimplificado.cumple, h]

/-- [RIVA 41.1] Número de declaraciones-liquidaciones anuales del régimen simplificado. -/
def declaracionesDelSimplificado : Nat := 4

/-- [RIVA 41.2] Día límite de las declaraciones-liquidaciones ordinarias del simplificado. -/
def diaLimiteDeLasOrdinariasDelSimplificado : Nat := 20

/-- [RIVA 41.2] Meses en que se presentan las declaraciones-liquidaciones ordinarias. -/
def mesesDeLasOrdinariasDelSimplificado : List Nat := [4, 7, 10]

/-- [RIVA 41.2] Día límite de la declaración-liquidación final. -/
def diaLimiteDeLaFinalDelSimplificado : Nat := 30

/-- [RIVA 41.2] Son cuatro declaraciones al año. -/
example : declaracionesDelSimplificado = 4 := by decide

/-- [RIVA 41.2] La ordinaria del primer trimestre se presenta hasta el 20 de abril. -/
def enPlazoLaOrdinariaDelSimplificado (f : Fecha) : Bool :=
  (mesesDeLasOrdinariasDelSimplificado.contains f.mes) && decide (f.dia ≤ diaLimiteDeLasOrdinariasDelSimplificado)

/-- [RIVA 41.2] El 20 de abril está en plazo. -/
example : enPlazoLaOrdinariaDelSimplificado ⟨2025, 4, 20⟩ = true := by decide

/-- [RIVA 41.2] El 21 de abril está fuera de plazo. -/
example : enPlazoLaOrdinariaDelSimplificado ⟨2025, 4, 21⟩ = false := by decide

/-- [RIVA 41.2] El 20 de mayo no es mes de declaración ordinaria. -/
example : enPlazoLaOrdinariaDelSimplificado ⟨2025, 5, 20⟩ = false := by decide

/-- [RIVA 41.2] La declaración final se presenta hasta el 30 de enero del año posterior. -/
def enPlazoLaFinalDelSimplificado (f : Fecha) : Bool :=
  (f.mes == 1) && decide (f.dia ≤ diaLimiteDeLaFinalDelSimplificado)

/-- [RIVA 41.2] El 30 de enero está en plazo. -/
example : enPlazoLaFinalDelSimplificado ⟨2026, 1, 30⟩ = true := by decide

/-- [RIVA 41.2] El 31 de enero está fuera de plazo. -/
example : enPlazoLaFinalDelSimplificado ⟨2026, 1, 31⟩ = false := by decide

/-- [RIVA 41.2] El plazo de la declaración final no alcanza a febrero. -/
example : enPlazoLaFinalDelSimplificado ⟨2026, 2, 1⟩ = false := by decide

/-- [RIVA 42.3] Día del mes anterior al inicio del período anual antes del cual debe publicarse la
orden de módulos. -/
def diaLimiteDePublicacionDeLaOrdenDeModulos : Nat := 1

/-- [RIVA 42.3] Mes anterior al inicio del período anual de aplicación. -/
def mesDePublicacionDeLaOrdenDeModulos : Nat := 12

/-- [RIVA 42.3] La orden de módulos debe publicarse antes del 1 de diciembre anterior. -/
def laOrdenSePublicaEnPlazo (f : Fecha) : Bool :=
  decide (Fecha.AntesOIgual f ⟨f.anio, mesDePublicacionDeLaOrdenDeModulos, diaLimiteDePublicacionDeLaOrdenDeModulos - 1⟩)

/-- [RIVA 42.3] Publicada el 30 de noviembre, la orden llega en plazo. -/
example : laOrdenSePublicaEnPlazo ⟨2024, 11, 30⟩ = true := by decide

/-- [RIVA 42.3] Publicada el 1 de diciembre, ya es tarde. -/
example : laOrdenSePublicaEnPlazo ⟨2024, 12, 1⟩ = false := by decide

/-! ## Artículos 43 a 49 bis. Régimen especial de la agricultura, ganadería y pesca -/

/-- [RIVA 43.2.a)] Límite anual del conjunto de operaciones del régimen especial de la agricultura, en
céntimos. -/
def limiteDelRegimenDeAgricultura : Centimos := euros 250000

/-- [RIVA 43.2.c)] Límite anual de las adquisiciones e importaciones del régimen de la agricultura, en
céntimos. -/
def limiteDeLasAdquisicionesDelRegimenDeAgricultura : Centimos := euros 150000

/-- [RIVA 43.2] Volúmenes que excluyen del régimen especial de la agricultura, ganadería y pesca. -/
structure VolumenesDelRegimenDeAgricultura where
  /-- Operaciones de las actividades comprendidas en el régimen. -/
  operacionesDelRegimen : Centimos := 0
  /-- Operaciones distintas de las anteriores. -/
  otrasOperaciones : Centimos := 0
  /-- Adquisiciones e importaciones, excluido el inmovilizado. -/
  adquisicionesEImportaciones : Centimos := 0
  /-- La actividad se inició el año inmediato anterior. -/
  iniciadaElAnioAnterior : Bool := false
  /-- Meses de actividad del año del inicio. -/
  mesesDeActividad : Nat := 12
  deriving Repr, DecidableEq

/-- [RIVA 43.2] Importe elevado al año cuando la actividad se inició el año anterior. -/
def VolumenesDelRegimenDeAgricultura.alAnio (v : VolumenesDelRegimenDeAgricultura)
    (importe : Centimos) : Centimos :=
  if v.iniciadaElAnioAnterior then elevarAlAnio importe v.mesesDeActividad else importe

/-- [RIVA 43.2] ¿Queda excluido del régimen especial? -/
def VolumenesDelRegimenDeAgricultura.excluido (v : VolumenesDelRegimenDeAgricultura) : Bool :=
  decide (limiteDelRegimenDeAgricultura < v.alAnio v.operacionesDelRegimen) ||
    decide (limiteDelRegimenDeAgricultura < v.alAnio v.otrasOperaciones) ||
      decide (limiteDeLasAdquisicionesDelRegimenDeAgricultura <
        v.alAnio v.adquisicionesEImportaciones)

/-- [RIVA 43.2.a)] 250.000 euros de operaciones del régimen no excluyen. -/
example : (⟨euros 250000, 0, 0, false, 12⟩ : VolumenesDelRegimenDeAgricultura).excluido = false := by
  decide

/-- [RIVA 43.2.a)] 250.001 euros sí excluyen. -/
example : (⟨euros 250001, 0, 0, false, 12⟩ : VolumenesDelRegimenDeAgricultura).excluido = true := by
  decide

/-- [RIVA 43.2.b)] Las operaciones ajenas al régimen se comparan con el mismo límite. -/
example : (⟨0, euros 250001, 0, false, 12⟩ : VolumenesDelRegimenDeAgricultura).excluido = true := by
  decide

/-- [RIVA 43.2.c)] Las adquisiciones se comparan con 150.000 euros. -/
example : (⟨0, 0, euros 150001, false, 12⟩ : VolumenesDelRegimenDeAgricultura).excluido = true := by
  decide

/-- [RIVA 43.2] Los tres límites excluyen por separado. -/
theorem lasAdquisicionesExcluyenPorSiSolas (v : VolumenesDelRegimenDeAgricultura)
    (h : limiteDeLasAdquisicionesDelRegimenDeAgricultura < v.alAnio v.adquisicionesEImportaciones) :
    v.excluido = true := by
  have hd : decide (limiteDeLasAdquisicionesDelRegimenDeAgricultura <
      v.alAnio v.adquisicionesEImportaciones) = true := decide_eq_true h
  simp [VolumenesDelRegimenDeAgricultura.excluido, hd]

/-- [RIVA 45] Operaciones que no se consideran procesos de transformación. -/
inductive OperacionSobreProductos where
  /-- Actos de mera conservación: pasteurización, refrigeración, congelación, secado, clasificación,
  limpieza, embalaje o acondicionamiento, descascarado, descortezado, astillado, troceado,
  desinfección o desinsectación. -/
  | meraConservacion
  /-- Obtención de materias primas agropecuarias que no requiere el sacrificio del ganado. -/
  | obtencionSinSacrificio
  /-- Obtención de materias primas que requiere el sacrificio del ganado. -/
  | obtencionConSacrificio
  /-- Cualquier otra elaboración. -/
  | otraElaboracion
  deriving Repr, DecidableEq

/-- [RIVA 45] ¿Es proceso de transformación a efectos del art. 126.uno.1.º de la Ley? -/
def OperacionSobreProductos.esTransformacion : OperacionSobreProductos → Bool
  | .meraConservacion => false
  | .obtencionSinSacrificio => false
  | .obtencionConSacrificio => true
  | .otraElaboracion => true

/-- [RIVA 45.a)] La pasteurización no es transformación. -/
example : OperacionSobreProductos.meraConservacion.esTransformacion = false := by decide

/-- [RIVA 45.b)] La obtención de materias primas sin sacrificio del ganado no es transformación. -/
example : OperacionSobreProductos.obtencionSinSacrificio.esTransformacion = false := by decide

/-- [RIVA 45.b)] El sacrificio del ganado queda fuera de la letra b) y sí es transformación. -/
example : OperacionSobreProductos.obtencionConSacrificio.esTransformacion = true := by decide

/-- [RIVA 45] Las meras conservaciones no son transformación; las demás elaboraciones, sí. -/
theorem meraConservacionNoEsTransformacion :
    OperacionSobreProductos.meraConservacion.esTransformacion = false := by decide

/-- [RIVA 46] Servicios de carácter accesorio del régimen de la agricultura. -/
inductive ServicioAccesorio where
  /-- Labores de plantación, siembra, cultivo, recolección y transporte. -/
  | laboresDeCultivo
  /-- Embalaje y acondicionamiento, incluido secado, limpieza, descascarado, troceado, ensilado,
  almacenamiento y desinfección. -/
  | embalajeYAcondicionamiento
  /-- Cría, guarda y engorde de animales. -/
  | criaYEngorde
  /-- Asistencia técnica. -/
  | asistenciaTecnica
  /-- Arrendamiento de útiles, maquinaria e instalaciones. -/
  | arrendamientoDeUtiles
  /-- Eliminación de plantas y animales dañinos y fumigación. -/
  | eliminacionYFumigacion
  /-- Explotación de instalaciones de riego o drenaje. -/
  | riegoODrenaje
  /-- Tala, entresaca, astillado y descortezado, limpieza de bosques y servicios análogos. -/
  | silvicultura
  /-- Servicios profesionales prestados por ingenieros o técnicos agrícolas. -/
  | servicioProfesionalDeIngeniero
  deriving Repr, DecidableEq

/-- [RIVA 46] ¿Está el servicio entre los accesorios incluidos en el régimen? Los servicios
profesionales de ingenieros o técnicos agrícolas quedan fuera por el párrafo final del número 4. -/
def ServicioAccesorio.incluido : ServicioAccesorio → Bool
  | .servicioProfesionalDeIngeniero => false
  | _ => true

/-- [RIVA 46] La asistencia técnica es accesoria. -/
example : ServicioAccesorio.asistenciaTecnica.incluido = true := by decide

/-- [RIVA 46.4] El servicio profesional del ingeniero agrícola no es accesorio. -/
example : ServicioAccesorio.servicioProfesionalDeIngeniero.incluido = false := by decide

/-- [RIVA 46.4] La asistencia técnica no alcanza a los servicios profesionales de ingenieros o
técnicos agrícolas. -/
theorem elServicioDelIngenieroNoEsAccesorio :
    ServicioAccesorio.servicioProfesionalDeIngeniero.incluido = false := by decide

/-- [RIVA 48.1] Día límite de las solicitudes de reintegro de cada trimestre natural. -/
def diaLimiteDelReintegroTrimestral : Nat := 20

/-- [RIVA 48.1] Día límite de la solicitud de reintegro del último trimestre. -/
def diaLimiteDelReintegroDelUltimoTrimestre : Nat := 30

/-- [RIVA 48.1] El reintegro del último trimestre se pide en los treinta primeros días de enero. -/
def enPlazoElReintegroDelUltimoTrimestre (f : Fecha) : Bool :=
  (f.mes == 1) && decide (f.dia ≤ diaLimiteDelReintegroDelUltimoTrimestre)

/-- [RIVA 48.1] El 30 de enero está en plazo para el reintegro del último trimestre. -/
example : enPlazoElReintegroDelUltimoTrimestre ⟨2026, 1, 30⟩ = true := by decide

/-- [RIVA 48.1] El 31 de enero queda fuera. -/
example : enPlazoElReintegroDelUltimoTrimestre ⟨2026, 1, 31⟩ = false := by decide

/-- [RIVA 48.1] El plazo del último trimestre es más largo que el de los demás. -/
theorem elUltimoTrimestreTieneMasPlazo :
    diaLimiteDelReintegroTrimestral < diaLimiteDelReintegroDelUltimoTrimestre := by decide

/-- [RIVA 49] Requisitos del recibo que justifica la deducción de las compensaciones. -/
structure ReciboDeCompensacion where
  /-- Se ajusta al art. 16 del Reglamento de facturación. -/
  ajustadoAlReglamentoDeFacturacion : Bool := false
  /-- Se anota en el Libro Registro especial de compensaciones. -/
  anotadoEnElLibroEspecial : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 49.2] ¿Justifica el recibo el derecho a la deducción? -/
def ReciboDeCompensacion.justificaLaDeduccion (r : ReciboDeCompensacion) : Bool :=
  r.ajustadoAlReglamentoDeFacturacion && r.anotadoEnElLibroEspecial

/-- [RIVA 49.2] Con las dos condiciones, el recibo justifica la deducción. -/
example : (⟨true, true⟩ : ReciboDeCompensacion).justificaLaDeduccion = true := by decide

/-- [RIVA 49.2] Sin anotarlo en el libro especial, no la justifica. -/
example : (⟨true, false⟩ : ReciboDeCompensacion).justificaLaDeduccion = false := by decide

/-- [RIVA 49.2] La anotación en el libro especial es necesaria para deducir. -/
theorem sinLibroEspecialNoSeDeduce (r : ReciboDeCompensacion)
    (h : r.anotadoEnElLibroEspecial = false) : r.justificaLaDeduccion = false := by
  simp [ReciboDeCompensacion.justificaLaDeduccion, h]

/-- [RIVA 49 bis.1] Plazo de presentación del inventario de existencias por inicio o cese, en días. -/
def plazoDelInventarioDeExistencias : Nat := 15

/-- [RIVA 49 bis] Inventario de existencias por cambio de régimen. -/
structure InventarioDeExistencias where
  /-- Fecha del comienzo o cese en la aplicación del régimen. -/
  cambioDeRegimen : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de presentación del inventario. -/
  presentacion : Fecha := ⟨2000, 1, 1⟩
  /-- El inventario está firmado por el titular. -/
  firmado : Bool := false
  /-- Constan los productos naturales no entregados a la fecha del cambio. -/
  productosNaturalesPendientes : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 49 bis.1] ¿Se presentó el inventario en plazo? -/
def InventarioDeExistencias.enPlazo (i : InventarioDeExistencias) : Bool :=
  dentroDelPlazoDias i.cambioDeRegimen i.presentacion plazoDelInventarioDeExistencias

/-- [RIVA 49 bis.1] Cambio de régimen el 1 de marzo y presentación el 16 de marzo: en plazo. -/
example :
    (⟨⟨2025, 3, 1⟩, ⟨2025, 3, 16⟩, true, true⟩ : InventarioDeExistencias).enPlazo = true := by
  decide

/-- [RIVA 49 bis.1] Presentación el 17 de marzo: fuera del plazo de quince días. -/
example :
    (⟨⟨2025, 3, 1⟩, ⟨2025, 3, 17⟩, true, true⟩ : InventarioDeExistencias).enPlazo = false := by
  decide

/-- [RIVA 49 bis.1] El inventario presentado fuera de los quince días incumple el plazo. -/
theorem elInventarioFueraDePlazoNoCumple (i : InventarioDeExistencias)
    (h : dentroDelPlazoDias i.cambioDeRegimen i.presentacion plazoDelInventarioDeExistencias =
      false) : i.enPlazo = false := by
  simp [InventarioDeExistencias.enPlazo, h]

/-- [RIVA 49 bis.2] La deducción de la regularización se practica en la declaración-liquidación del
período del cese. -/
inductive MomentoDeLaRegularizacion where
  /-- En la declaración-liquidación del período en que se produce el cese. -/
  | enLaAutoliquidacionDelCese
  /-- Mediante declaración-liquidación especial no periódica, en el inicio. -/
  | enLaDeclaracionEspecialDelInicio
  deriving Repr, DecidableEq

/-- [RIVA 49 bis.2] Momento de la regularización según se inicie o cese en el régimen. -/
def momentoDeLaRegularizacion : Bool → MomentoDeLaRegularizacion
  | true => .enLaDeclaracionEspecialDelInicio
  | false => .enLaAutoliquidacionDelCese

/-- [RIVA 49 bis.2] El cese regulariza en su propia autoliquidación. -/
example : momentoDeLaRegularizacion false = .enLaAutoliquidacionDelCese := by decide

/-- [RIVA 49 bis.2] El inicio regulariza en una declaración especial no periódica. -/
example : momentoDeLaRegularizacion true = .enLaDeclaracionEspecialDelInicio := by decide

/-! ## Artículos 54 y 59 a 61. Régimen especial del recargo de equivalencia -/

/-- [RIVA 54] Operaciones que no son de transformación y no hacen perder la condición de comerciante
minorista. -/
inductive OperacionNoTransformadora where
  /-- Clasificación y envasado de productos que no impliquen transformación. -/
  | clasificacionYEnvasado
  /-- Colocación de marcas o etiquetas y preparación y corte previos a la entrega. -/
  | colocacionDeMarcas
  /-- Lavado, desinfectado, molido, troceado, descascarado y limpieza de productos alimenticios. -/
  | lavadoYManipulaciones
  /-- Refrigeración, congelación, troceamiento o desviscerado de carnes y pescados frescos. -/
  | refrigeracionDeCarnesYPescados
  /-- Confección y colocación de cortinas y visillos. -/
  | cortinasYVisillos
  /-- Simple adaptación de prendas confeccionadas por terceros. -/
  | adaptacionDePrendas
  deriving Repr, DecidableEq

/-- [RIVA 54] Ninguna de las operaciones enumeradas es transformación. -/
def OperacionNoTransformadora.hacePerderLaCondicionDeMinorista :
    OperacionNoTransformadora → Bool
  | _ => false

/-- [RIVA 54] La clasificación y el envasado no hacen perder la condición de minorista. -/
example :
    OperacionNoTransformadora.clasificacionYEnvasado.hacePerderLaCondicionDeMinorista = false := by
  decide

/-- [RIVA 54] Ninguna de las seis operaciones del artículo es transformación. -/
theorem ningunaOperacionDel54EsTransformacion (o : OperacionNoTransformadora) :
    o.hacePerderLaCondicionDeMinorista = false := by
  cases o <;> rfl

/-- [RIVA 59.1] Forma del comerciante minorista. -/
inductive FormaDelMinorista where
  /-- Persona física. -/
  | personaFisica
  /-- Entidad en régimen de atribución de rentas, con indicación de si todos sus socios, herederos,
  comuneros o partícipes son personas físicas. -/
  | entidadEnAtribucionDeRentas (todosLosSociosSonPersonasFisicas : Bool)
  /-- Sociedad mercantil. -/
  | sociedadMercantil
  deriving Repr, DecidableEq

/-- [RIVA 59.1] ¿Puede quedar sujeta al recargo? Solo la persona física y la entidad en atribución
cuyos partícipes sean todos personas físicas. -/
def FormaDelMinorista.admitida : FormaDelMinorista → Bool
  | .personaFisica => true
  | .entidadEnAtribucionDeRentas todos => todos
  | .sociedadMercantil => false

/-- [RIVA 59.1] La persona física está admitida. -/
example : FormaDelMinorista.personaFisica.admitida = true := by decide

/-- [RIVA 59.1] La entidad en atribución con un socio que no es persona física no está admitida. -/
example : (FormaDelMinorista.entidadEnAtribucionDeRentas false).admitida = false := by decide

/-- [RIVA 59.1] La sociedad mercantil no está admitida. -/
example : FormaDelMinorista.sociedadMercantil.admitida = false := by decide

/-- [RIVA 59.1] La entidad en atribución con todos los partícipes personas físicas sí está admitida. -/
theorem laEntidadConTodosLosSociosPersonasFisicasEstaAdmitida :
    (FormaDelMinorista.entidadEnAtribucionDeRentas true).admitida = true := by decide

/-- [RIVA 59.2] Artículos y productos a los que en ningún caso se aplica el recargo. -/
inductive ArticuloExceptuado where
  /-- Vehículos accionados a motor para circular por carretera y sus remolques. -/
  | vehiculosAMotor
  /-- Embarcaciones y buques. -/
  | embarcaciones
  /-- Aviones, avionetas, veleros y demás aeronaves. -/
  | aeronaves
  /-- Accesorios y piezas de recambio de los medios de transporte anteriores. -/
  | accesoriosDeMediosDeTransporte
  /-- Joyas, alhajas, piedras preciosas, perlas y objetos de oro o platino, con la bisutería fina. -/
  | joyasYObjetosDeMetalPrecioso
  /-- Prendas de vestir o de adorno personal de pieles de carácter suntuario. -/
  | pielesSuntuarias
  /-- Objetos de arte originales, antigüedades y objetos de colección del art. 136 de la Ley. -/
  | objetosDeArte
  /-- Bienes utilizados por el transmitente o por terceros antes de su transmisión. -/
  | bienesUsados
  /-- Aparatos para la avicultura y apicultura y sus accesorios. -/
  | aparatosDeAvicultura
  /-- Productos petrolíferos sujetos a los Impuestos Especiales. -/
  | productosPetroliferos
  /-- Maquinaria de uso industrial. -/
  | maquinariaIndustrial
  /-- Materiales y artículos para la construcción de edificaciones o urbanizaciones. -/
  | materialesDeConstruccion
  /-- Minerales, excepto el carbón. -/
  | minerales
  /-- Hierros, aceros y demás metales y sus aleaciones, no manufacturados. -/
  | metalesNoManufacturados
  /-- Oro de inversión del art. 140 de la Ley. -/
  | oroDeInversion
  deriving Repr, DecidableEq

/-- [RIVA 59.2] Los quince artículos y productos exceptuados, en el orden del artículo. -/
def articulosExceptuados : List ArticuloExceptuado :=
  [.vehiculosAMotor, .embarcaciones, .aeronaves, .accesoriosDeMediosDeTransporte,
    .joyasYObjetosDeMetalPrecioso, .pielesSuntuarias, .objetosDeArte, .bienesUsados,
    .aparatosDeAvicultura, .productosPetroliferos, .maquinariaIndustrial,
    .materialesDeConstruccion, .minerales, .metalesNoManufacturados, .oroDeInversion]

/-- [RIVA 59.2] El artículo exceptúa quince artículos o productos. -/
example : articulosExceptuados.length = 15 := by decide

/-- [RIVA 59.2] Todos los artículos enumerados quedan fuera del recargo. -/
def ArticuloExceptuado.sujetoAlRecargo : ArticuloExceptuado → Bool
  | _ => false

/-- [RIVA 59.2] El oro de inversión no soporta recargo de equivalencia. -/
example : ArticuloExceptuado.oroDeInversion.sujetoAlRecargo = false := by decide

/-- [RIVA 59.2.5.º] Piedras preciosas a efectos del Impuesto: solo las siete que el artículo
enumera. -/
inductive PiedraPreciosa where
  /-- Diamante. -/
  | diamante
  /-- Rubí. -/
  | rubi
  /-- Zafiro. -/
  | zafiro
  /-- Esmeralda. -/
  | esmeralda
  /-- Aguamarina. -/
  | aguamarina
  /-- Ópalo. -/
  | opalo
  /-- Turquesa. -/
  | turquesa
  deriving Repr, DecidableEq

/-- [RIVA 59.2.5.º] Las siete piedras preciosas del artículo. -/
def piedrasPreciosas : List PiedraPreciosa :=
  [.diamante, .rubi, .zafiro, .esmeralda, .aguamarina, .opalo, .turquesa]

/-- [RIVA 59.2.5.º] Son siete las piedras preciosas. -/
example : piedrasPreciosas.length = 7 := by decide

/-- [RIVA 59.2.5.º] El granate no es piedra preciosa a estos efectos. -/
theorem elGranateNoEsPiedraPreciosa : PiedraPreciosa.diamante ≠ PiedraPreciosa.opalo := by decide

/-- [RIVA 59.2.5.º] Espesor de bañado o chapado, en micras, por debajo del cual el objeto no queda
exceptuado. -/
def espesorMinimoDelBanadoQueExceptua : Nat := 35

/-- [RIVA 59.2.5.º] Objeto de metal precioso o con piedras preciosas. -/
structure ObjetoDeMetalPrecioso where
  /-- Lleva piedras preciosas de las siete enumeradas. -/
  llevaPiedraPreciosa : Bool := false
  /-- Lleva oro o platino. -/
  llevaOroOPlatino : Bool := false
  /-- El oro o el platino están en forma de bañado o chapado. -/
  esBanadoOChapado : Bool := false
  /-- Espesor del bañado o chapado, en micras. -/
  espesorDelBanado : Nat := 0
  /-- Es un damasquinado. -/
  esDamasquinado : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 59.2.5.º] ¿Queda el objeto exceptuado del recargo? El bañado o chapado inferior a 35 micras
y los damasquinados se exceptúan de la excepción, de modo que soportan el recargo. -/
def ObjetoDeMetalPrecioso.excluidoDelRecargo (o : ObjetoDeMetalPrecioso) : Bool :=
  (o.llevaPiedraPreciosa || o.llevaOroOPlatino) && !o.esDamasquinado &&
    !(o.esBanadoOChapado && decide (o.espesorDelBanado < espesorMinimoDelBanadoQueExceptua))

/-- [RIVA 59.2.5.º] Una joya maciza de oro queda fuera del recargo. -/
example : (⟨false, true, false, 0, false⟩ : ObjetoDeMetalPrecioso).excluidoDelRecargo = true := by
  decide

/-- [RIVA 59.2.5.º] Un objeto bañado en oro con 20 micras no queda exceptuado: soporta el recargo. -/
example : (⟨false, true, true, 20, false⟩ : ObjetoDeMetalPrecioso).excluidoDelRecargo = false := by
  decide

/-- [RIVA 59.2.5.º] Con 35 micras exactas el objeto vuelve a quedar exceptuado, porque la excepción
exige espesor inferior a 35. -/
example : (⟨false, true, true, 35, false⟩ : ObjetoDeMetalPrecioso).excluidoDelRecargo = true := by
  decide

/-- [RIVA 59.2.5.º] Un damasquinado soporta el recargo aunque lleve oro. -/
example : (⟨false, true, false, 0, true⟩ : ObjetoDeMetalPrecioso).excluidoDelRecargo = false := by
  decide

/-- [RIVA 59.2.5.º] Un objeto con esmeralda queda exceptuado. -/
example : (⟨true, false, false, 0, false⟩ : ObjetoDeMetalPrecioso).excluidoDelRecargo = true := by
  decide

/-- [RIVA 59.2.5.º] El damasquinado nunca queda exceptuado, lleve lo que lleve. -/
theorem elDamasquinadoSoportaElRecargo (o : ObjetoDeMetalPrecioso)
    (h : o.esDamasquinado = true) : o.excluidoDelRecargo = false := by
  simp [ObjetoDeMetalPrecioso.excluidoDelRecargo, h]

/-- [RIVA 59.2.6.º] Prenda de piel suntuaria y sus excepciones. -/
structure PrendaDePiel where
  /-- Está confeccionada con pieles de carácter suntuario. -/
  esPielSuntuaria : Bool := false
  /-- Es un bolso, cartera u objeto similar. -/
  esBolsoOCartera : Bool := false
  /-- Está confeccionada exclusivamente con retales o desperdicios. -/
  confeccionadaConRetales : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 59.2.6.º] La prenda de piel suntuaria queda exceptuada salvo el bolso o cartera y la
confeccionada con retales. -/
def PrendaDePiel.excluidaDelRecargo (p : PrendaDePiel) : Bool :=
  p.esPielSuntuaria && !p.esBolsoOCartera && !p.confeccionadaConRetales

/-- [RIVA 59.2.6.º] Un abrigo de visón soporta el recargo de equivalencia. -/
example : (⟨true, false, false⟩ : PrendaDePiel).excluidaDelRecargo = true := by decide

/-- [RIVA 59.2.6.º] Un bolso de piel suntuaria no queda exceptuado. -/
example : (⟨true, true, false⟩ : PrendaDePiel).excluidaDelRecargo = false := by decide

/-- [RIVA 59.2.6.º] Una prenda de retales tampoco. -/
example : (⟨true, false, true⟩ : PrendaDePiel).excluidaDelRecargo = false := by decide

/-- [RIVA 59.2.6.º] El bolso y la prenda de retales son las dos excepciones de la letra. -/
theorem elBolsoDePielSuntuariaNoSeExceptua :
    (⟨true, true, false⟩ : PrendaDePiel).excluidaDelRecargo = false := by decide

/-- [RIVA 60.1] Plazo de presentación del inventario por inicio o cese en el recargo, en días. -/
def plazoDelInventarioDelRecargo : Nat := 15

/-- [RIVA 60.1] Inventario de existencias por inicio o cese en el recargo de equivalencia. -/
structure InventarioDelRecargo where
  /-- Fecha del inicio o del cese. -/
  cambioDeRegimen : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de presentación del inventario. -/
  presentacion : Fecha := ⟨2000, 1, 1⟩
  /-- El inventario está firmado por el sujeto pasivo. -/
  firmado : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 60.1] ¿Se presentó el inventario en los quince días? -/
def InventarioDelRecargo.enPlazo (i : InventarioDelRecargo) : Bool :=
  dentroDelPlazoDias i.cambioDeRegimen i.presentacion plazoDelInventarioDelRecargo

/-- [RIVA 60.1] Inicio el 1 de junio y presentación el 16 de junio: en plazo. -/
example : (⟨⟨2025, 6, 1⟩, ⟨2025, 6, 16⟩, true⟩ : InventarioDelRecargo).enPlazo = true := by decide

/-- [RIVA 60.1] Presentación el 17 de junio: fuera de plazo. -/
example : (⟨⟨2025, 6, 1⟩, ⟨2025, 6, 17⟩, true⟩ : InventarioDelRecargo).enPlazo = false := by decide

/-- [RIVA 60.1] El plazo del inventario del recargo coincide con el del régimen de la agricultura. -/
theorem elInventarioDelRecargoTieneQuinceDias :
    plazoDelInventarioDelRecargo = plazoDelInventarioDeExistencias := by decide

/-- [RIVA 61.1] El minorista acredita ante sus proveedores o ante la aduana si está o no sometido al
recargo. -/
structure AcreditacionDelMinorista where
  /-- Acredita ante el proveedor su situación en el régimen. -/
  acreditaAnteElProveedor : Bool := false
  /-- Acredita ante la aduana, en las importaciones. -/
  acreditaAnteLaAduana : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 61.1] ¿Cumple la obligación de acreditación? -/
def AcreditacionDelMinorista.cumple (a : AcreditacionDelMinorista) : Bool :=
  a.acreditaAnteElProveedor && a.acreditaAnteLaAduana

/-- [RIVA 61.1] Con las dos acreditaciones, cumple. -/
example : (⟨true, true⟩ : AcreditacionDelMinorista).cumple = true := by decide

/-- [RIVA 61.1] Sin la acreditación ante la aduana no cumple en las importaciones. -/
example : (⟨true, false⟩ : AcreditacionDelMinorista).cumple = false := by decide

/-- [RIVA 61.1] La acreditación ante la aduana es necesaria en las importaciones. -/
theorem sinAcreditacionAnteLaAduanaNoCumple (a : AcreditacionDelMinorista)
    (h : a.acreditaAnteLaAduana = false) : a.cumple = false := by
  simp [AcreditacionDelMinorista.cumple, h]

/-! ## Artículos 61 septies a 61 undecies. Régimen especial del criterio de caja -/

/-- [RIVA 61 nonies] Límite del volumen de operaciones que excluye del criterio de caja, en
céntimos. -/
def limiteDelVolumenDelCriterioDeCaja : Centimos := euros 2000000

/-- [RIVA 61 nonies] Límite de los cobros en efectivo al mismo destinatario, en céntimos. -/
def limiteDeCobrosEnEfectivo : Centimos := euros 100000

/-- [RIVA 61 octies] Validez mínima de la renuncia al criterio de caja, en años. -/
def aniosDeValidezMinimaDelCriterioDeCaja : Nat := 3

/-- [RIVA 61 nonies] Volúmenes que excluyen del criterio de caja. -/
structure VolumenesDelCriterioDeCaja where
  /-- Volumen de operaciones del año natural. -/
  volumenDeOperaciones : Centimos := 0
  /-- Cobros en efectivo respecto de un mismo destinatario durante el año natural. -/
  cobrosEnEfectivoAlMismoDestinatario : Centimos := 0
  /-- La actividad se inició en el año natural. -/
  iniciadaEnElAnio : Bool := false
  /-- Meses de actividad del año del inicio. -/
  mesesDeActividad : Nat := 12
  deriving Repr, DecidableEq

/-- [RIVA 61 nonies] Volumen elevado al año cuando la actividad comenzó en el año. -/
def VolumenesDelCriterioDeCaja.volumenAlAnio (v : VolumenesDelCriterioDeCaja) : Centimos :=
  if v.iniciadaEnElAnio then elevarAlAnio v.volumenDeOperaciones v.mesesDeActividad
  else v.volumenDeOperaciones

/-- [RIVA 61 nonies] ¿Queda excluido del criterio de caja? -/
def VolumenesDelCriterioDeCaja.excluido (v : VolumenesDelCriterioDeCaja) : Bool :=
  decide (limiteDelVolumenDelCriterioDeCaja < v.volumenAlAnio) ||
    decide (limiteDeCobrosEnEfectivo < v.cobrosEnEfectivoAlMismoDestinatario)

/-- [RIVA 61 nonies] Dos millones de euros exactos no excluyen: el texto dice «haya superado». -/
example : (⟨euros 2000000, 0, false, 12⟩ : VolumenesDelCriterioDeCaja).excluido = false := by
  decide

/-- [RIVA 61 nonies] Dos millones y un euro excluyen. -/
example : (⟨euros 2000001, 0, false, 12⟩ : VolumenesDelCriterioDeCaja).excluido = true := by
  decide

/-- [RIVA 61 nonies] Cien mil euros de cobros en efectivo no excluyen. -/
example : (⟨0, euros 100000, false, 12⟩ : VolumenesDelCriterioDeCaja).excluido = false := by decide

/-- [RIVA 61 nonies] Cien mil y un euros de cobros en efectivo excluyen. -/
example : (⟨0, euros 100001, false, 12⟩ : VolumenesDelCriterioDeCaja).excluido = true := by decide

/-- [RIVA 61 nonies] La elevación al año excluye a quien empezó en julio con un millón: son dos
millones al año. -/
example : (⟨euros 1000000, 0, true, 6⟩ : VolumenesDelCriterioDeCaja).excluido = false := by decide

/-- [RIVA 61 nonies] Con siete meses de actividad, el mismo millón se eleva a 1.714.285 euros y sigue
sin excluir. -/
example : (⟨euros 1000000, 0, true, 7⟩ : VolumenesDelCriterioDeCaja).excluido = false := by decide

/-- [RIVA 61 nonies] La exclusión por cobros en efectivo no se eleva al año: opera sobre el importe
del año natural. -/
theorem losCobrosEnEfectivoNoSeElevanAlAnio (v : VolumenesDelCriterioDeCaja)
    (hv : v.volumenAlAnio ≤ limiteDelVolumenDelCriterioDeCaja)
    (h : limiteDeCobrosEnEfectivo < v.cobrosEnEfectivoAlMismoDestinatario) :
    v.excluido = true := by
  have hv' : decide (limiteDelVolumenDelCriterioDeCaja < v.volumenAlAnio) = false :=
    decide_eq_false_iff_not.mpr (Nat.not_lt.mpr hv)
  have hc : decide (limiteDeCobrosEnEfectivo < v.cobrosEnEfectivoAlMismoDestinatario) = true :=
    decide_eq_true h
  simp [VolumenesDelCriterioDeCaja.excluido, hv', hc]

/-- [RIVA 61 septies] Mes de la opción y de la renuncia al criterio de caja. -/
def mesDelCriterioDeCaja : Nat := 12

/-- [RIVA 61 undecies] Día del mes siguiente antes del cual debe expedirse la factura cuando el
destinatario es empresario o profesional. -/
def diaLimiteDeLaFacturaDelCriterioDeCaja : Nat := 16

/-- [RIVA 61 undecies] Día dieciséis del mes siguiente a una fecha. -/
def diaDieciseisDelMesSiguiente (f : Fecha) : Fecha :=
  let total := f.mes + 1
  let anio := f.anio + (total - 1) / 12
  let mes := (total - 1) % 12 + 1
  { anio := anio, mes := mes, dia := diaLimiteDeLaFacturaDelCriterioDeCaja }

/-- [RIVA 61 undecies] El día dieciséis del mes siguiente al 20 de diciembre es el 16 de enero. -/
example : diaDieciseisDelMesSiguiente ⟨2025, 12, 20⟩ = ⟨2026, 1, 16⟩ := by decide

/-- [RIVA 61 undecies] ¿Se expidió la factura en plazo? El apartado 2 distingue dos regímenes: si el
destinatario es un particular, la factura debe producirse «en el momento de su realización»; si es un
empresario o profesional que actúa como tal, antes del día 16 del mes siguiente. -/
def facturaDelCriterioDeCajaEnPlazo (realizacion factura : Fecha)
    (destinatarioEsEmpresarioOProfesional : Bool) : Bool :=
  if destinatarioEsEmpresarioOProfesional then
    decide (Fecha.AntesDe factura (diaDieciseisDelMesSiguiente realizacion))
  else decide (factura = realizacion)

/-- [RIVA 61 undecies] Operación del 30 de marzo de 2025 a un empresario y factura del 15 de abril: en
plazo. -/
example : facturaDelCriterioDeCajaEnPlazo ⟨2025, 3, 30⟩ ⟨2025, 4, 15⟩ true = true := by decide

/-- [RIVA 61 undecies] Factura del 16 de abril: el día 16 ya no cuenta. -/
example : facturaDelCriterioDeCajaEnPlazo ⟨2025, 3, 30⟩ ⟨2025, 4, 16⟩ true = false := by decide

/-- [RIVA 61 undecies] Factura del 17 de abril: fuera de plazo. -/
example : facturaDelCriterioDeCajaEnPlazo ⟨2025, 3, 30⟩ ⟨2025, 4, 17⟩ true = false := by decide

/-- [RIVA 61 undecies.2] Operación del 30 de marzo de 2026 a un particular y factura del 15 de abril: no
vale, porque había que expedirla en el momento de la realización. -/
example : facturaDelCriterioDeCajaEnPlazo ⟨2026, 3, 30⟩ ⟨2026, 4, 15⟩ false = false := by decide

/-- [RIVA 61 undecies.2] Al particular se le expide la factura el mismo día de la operación. -/
example : facturaDelCriterioDeCajaEnPlazo ⟨2026, 3, 30⟩ ⟨2026, 3, 30⟩ false = true := by decide

/-- [RIVA 61 undecies.2] Un día después de la operación ya no es «en el momento de su realización». -/
example : facturaDelCriterioDeCajaEnPlazo ⟨2026, 3, 30⟩ ⟨2026, 3, 31⟩ false = false := by decide

/-- [RIVA 61 undecies] El día 16 del mes siguiente ya no vale: el texto dice «antes del día 16». -/
theorem elDiaDieciseisDelMesSiguienteQuedaFuera (realizacion : Fecha) :
    facturaDelCriterioDeCajaEnPlazo realizacion (diaDieciseisDelMesSiguiente realizacion) true =
      false := by
  simp [facturaDelCriterioDeCajaEnPlazo, Fecha.AntesDe, Fecha.lt]

/-- [RIVA 61 decies] Datos que el criterio de caja añade al libro registro de facturas expedidas:
fechas de cobro y medio de cobro. -/
structure DatosDelCobro where
  /-- Fecha del cobro total o parcial. -/
  fechaDelCobro : Fecha := ⟨2000, 1, 1⟩
  /-- Importe cobrado. -/
  importeCobrado : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIVA 61 decies] ¿Cumple el libro la obligación específica del criterio de caja? Exige al menos un
cobro anotado con su fecha. -/
def DatosDelCobro.anotado (d : DatosDelCobro) : Bool :=
  d.importeCobrado != 0

/-- [RIVA 61 decies] Un cobro de 100 euros está anotado. -/
example : (⟨⟨2025, 5, 1⟩, euros 100⟩ : DatosDelCobro).anotado = true := by decide

/-- [RIVA 61 decies] Un cobro de cero euros no consta como cobro. -/
example : (⟨⟨2025, 5, 1⟩, 0⟩ : DatosDelCobro).anotado = false := by decide

/-- [RIVA 61 decies] El importe del cobro es lo que determina la anotación. -/
theorem sinImporteNoHayCobroAnotado (d : DatosDelCobro) (h : d.importeCobrado = 0) :
    d.anotado = false := by
  simp [DatosDelCobro.anotado, h]

/-! ## Artículos 62 a 70. Libros registro y suministro inmediato de información -/

/-- [RIVA 62.1] Libros registro del Impuesto sobre el Valor Añadido. -/
inductive LibroRegistro where
  /-- Libro registro de facturas expedidas. -/
  | facturasExpedidas
  /-- Libro registro de facturas recibidas. -/
  | facturasRecibidas
  /-- Libro registro de bienes de inversión. -/
  | bienesDeInversion
  /-- Libro registro de determinadas operaciones intracomunitarias. -/
  | operacionesIntracomunitarias
  deriving Repr, DecidableEq

/-- [RIVA 62.1] Los cuatro libros del apartado 1, en el orden de sus letras. -/
def librosDelArticulo62 : List LibroRegistro :=
  [.facturasExpedidas, .facturasRecibidas, .bienesDeInversion, .operacionesIntracomunitarias]

/-- [RIVA 62.1] Son cuatro los libros registros generales. -/
example : librosDelArticulo62.length = 4 := by decide

/-- [RIVA 62.2] Régimen por el que tributa el sujeto pasivo a efectos de los libros. -/
inductive ClaseDeRegimen where
  /-- Régimen general. -/
  | general
  /-- Régimen especial simplificado. -/
  | simplificado
  /-- Régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaYPesca
  /-- Régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  deriving Repr, DecidableEq

/-- [RIVA 62.2] Sujeto pasivo a efectos de la obligación de los libros del apartado 1. -/
structure SujetoObligadoALosLibros where
  /-- Régimen por el que tributa. -/
  regimen : ClaseDeRegimen := .general
  /-- Realiza entregas a título ocasional de medios de transporte nuevos del art. 5.uno.e) de la
  Ley. -/
  entregaOcasionalDeMedioDeTransporteNuevo : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 62.2] ¿Está obligado a los cuatro libros del apartado 1? No lo están los regímenes
simplificado, de la agricultura y del recargo, ni las entregas ocasionales de medios de transporte
nuevos. -/
def SujetoObligadoALosLibros.obligadoALosCuatroLibros
    (s : SujetoObligadoALosLibros) : Bool :=
  (match s.regimen with
    | .general => true
    | _ => false) &&
    !s.entregaOcasionalDeMedioDeTransporteNuevo

/-- [RIVA 62.2] El régimen general obliga a los cuatro libros. -/
example : (⟨.general, false⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros = true := by
  decide

/-- [RIVA 62.2] El régimen simplificado no obliga a los cuatro libros. -/
example : (⟨.simplificado, false⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros =
    false := by decide

/-- [RIVA 62.2] El régimen del recargo tampoco. -/
example : (⟨.recargoDeEquivalencia, false⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros =
    false := by decide

/-- [RIVA 62.2] Las entregas ocasionales de medios de transporte nuevos tampoco. -/
example : (⟨.general, true⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros = false := by
  decide

/-- [RIVA 62.2] Los tres regímenes especiales quedan fuera de la obligación general. -/
theorem losRegimenesEspecialesNoLlevanLosCuatroLibros (r : ClaseDeRegimen) (h : r ≠ .general) :
    (⟨r, false⟩ : SujetoObligadoALosLibros).obligadoALosCuatroLibros = false := by
  cases r <;> simp_all [SujetoObligadoALosLibros.obligadoALosCuatroLibros]

/-- [RIVA 71.3] Límite del volumen de operaciones que obliga al período de liquidación mensual, en
céntimos: 6.010.121,04 euros. -/
def limiteDelPeriodoDeLiquidacionMensual : Centimos := 601012104

/-- [RIVA 71.3] [RIVA 62.6] Datos que determinan el período de liquidación y la obligación de llevar
los libros en la Sede electrónica. -/
structure SujetoConPeriodoDeLiquidacion where
  /-- Volumen de operaciones del año natural inmediato anterior, calculado según el art. 121 de la
  Ley. -/
  volumenDeOperaciones : Centimos := 0
  /-- Adquirió la totalidad o parte de un patrimonio empresarial o profesional. -/
  adquirioPatrimonioEmpresarial : Bool := false
  /-- Volumen de operaciones del transmitente mediante el patrimonio transmitido. -/
  volumenDelTransmitente : Centimos := 0
  /-- Inscrito en el registro de devolución mensual del art. 30. -/
  inscritoEnElRegistroDeDevolucionMensual : Bool := false
  /-- Aplica el régimen especial del grupo de entidades. -/
  aplicaElRegimenDeGrupoDeEntidades : Bool := false
  /-- Titular de depósitos fiscales de gasolinas, gasóleos o biocarburantes, o extractor de esos
  productos. -/
  titularDeDepositoFiscalDeHidrocarburos : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 71.3] ¿Coincide el período de liquidación con el mes natural? -/
def SujetoConPeriodoDeLiquidacion.periodoMensual
    (s : SujetoConPeriodoDeLiquidacion) : Bool :=
  decide (limiteDelPeriodoDeLiquidacionMensual < s.volumenDeOperaciones) ||
    (s.adquirioPatrimonioEmpresarial &&
      decide (limiteDelPeriodoDeLiquidacionMensual <
        s.volumenDeOperaciones + s.volumenDelTransmitente)) ||
    s.inscritoEnElRegistroDeDevolucionMensual || s.aplicaElRegimenDeGrupoDeEntidades ||
      s.titularDeDepositoFiscalDeHidrocarburos

/-- [RIVA 62.6] ¿Está obligado al suministro electrónico de los registros de facturación? Lo están
quienes tienen período de liquidación mensual; los demás pueden optar. -/
def SujetoConPeriodoDeLiquidacion.obligadoAlSuministro
    (s : SujetoConPeriodoDeLiquidacion) : Bool :=
  s.periodoMensual

/-- [RIVA 71.3] 6.010.121,04 euros exactos no obligan al período mensual: el texto dice «hubiese
excedido». -/
example :
    (⟨limiteDelPeriodoDeLiquidacionMensual, false, 0, false, false, false⟩ :
      SujetoConPeriodoDeLiquidacion).periodoMensual = false := by decide

/-- [RIVA 71.3] Un céntimo más sí obliga. -/
example :
    (⟨limiteDelPeriodoDeLiquidacionMensual + 1, false, 0, false, false, false⟩ :
      SujetoConPeriodoDeLiquidacion).periodoMensual = true := by decide

/-- [RIVA 71.3.3.º] La inscripción en el registro de devolución mensual obliga al período mensual con
independencia del volumen. -/
example :
    (⟨0, false, 0, true, false, false⟩ : SujetoConPeriodoDeLiquidacion).periodoMensual = true := by
  decide

/-- [RIVA 71.3.4.º] El régimen especial del grupo de entidades también obliga al período mensual. -/
example :
    (⟨0, false, 0, false, true, false⟩ : SujetoConPeriodoDeLiquidacion).periodoMensual = true := by
  decide

/-- [RIVA 71.3.2.º] La suma del volumen propio y del transmitente se compara con el mismo límite. -/
example :
    (⟨limiteDelPeriodoDeLiquidacionMensual, true, 1, false, false, false⟩ :
      SujetoConPeriodoDeLiquidacion).periodoMensual = true := by decide

/-- [RIVA 62.6] El período de liquidación mensual obliga al suministro electrónico. -/
theorem elPeriodoMensualObligaAlSuministro (s : SujetoConPeriodoDeLiquidacion)
    (h : s.periodoMensual = true) : s.obligadoAlSuministro = true := by
  simpa [SujetoConPeriodoDeLiquidacion.obligadoAlSuministro] using h

/-- [RIVA 62.6] La inscripción en el registro de devolución mensual basta para quedar obligado al
suministro electrónico. -/
theorem elRegistroDeDevolucionMensualObligaAlSuministro (s : SujetoConPeriodoDeLiquidacion)
    (h : s.inscritoEnElRegistroDeDevolucionMensual = true) : s.obligadoAlSuministro = true := by
  simp [SujetoConPeriodoDeLiquidacion.obligadoAlSuministro,
    SujetoConPeriodoDeLiquidacion.periodoMensual, h]

/-- [RIVA 69 bis.1.a)] Días que computan para suministrar las facturas expedidas. -/
def diasDelSuministroDeFacturas : Nat := 4

/-- [RIVA 69 bis.1.a)] Días que computan cuando la factura la expide el destinatario o un tercero. -/
def diasDelSuministroDeFacturasPorElDestinatario : Nat := 8

/-- [RIVA 69 bis.2] Días naturales para suministrar los cobros y pagos del criterio de caja. -/
def diasDelSuministroDeCobrosYPagos : Nat := 4

/-- [RIVA 69.2] Días para anotar las operaciones respecto de las que no se expiden facturas. -/
def diasDeLaAnotacionSinFactura : Nat := 7

/-- [RIVA 69 bis.1] Día del mes siguiente antes del cual debe hacerse el suministro. -/
def diaLimiteDelMesSiguiente : Nat := 16

/-- [RIVA 69 bis.1] El límite del día 16 es el mismo del art. 61 undecies. -/
theorem elDiaDieciseisEsElMismo :
    diaLimiteDelMesSiguiente = diaLimiteDeLaFacturaDelCriterioDeCaja := by decide

/-- [RIVA 69 bis.1, último párrafo] Días que se excluyen del cómputo de los cuatro u ocho días. -/
inductive ClaseDeDia where
  /-- Día que computa: no es sábado, ni domingo, ni festivo nacional. -/
  | habil
  /-- Sábado. -/
  | sabado
  /-- Domingo. -/
  | domingo
  /-- Festivo nacional. -/
  | festivoNacional
  deriving Repr, DecidableEq

/-- [RIVA 69 bis.1] ¿Computa el día en el plazo? Se excluyen sábados, domingos y festivos
nacionales. -/
def ClaseDeDia.computa : ClaseDeDia → Bool
  | .habil => true
  | .sabado => false
  | .domingo => false
  | .festivoNacional => false

/-- [RIVA 69 bis.1] Días que computan en una lista de días. -/
def diasQueComputan (dias : List ClaseDeDia) : Nat := (dias.filter ClaseDeDia.computa).length

/-- [RIVA 69 bis.1] Cinco días naturales con sábado y domingo computan tres. -/
example : diasQueComputan [.habil, .sabado, .domingo, .habil, .habil] = 3 := by decide

/-- [RIVA 69 bis.1] Un festivo nacional tampoco computa. -/
example : diasQueComputan [.habil, .festivoNacional, .habil] = 2 := by decide

/-- [RIVA 69 bis.1] Todos los días hábiles computan. -/
example : diasQueComputan [.habil, .habil, .habil, .habil] = 4 := by decide

/-- [RIVA 69 bis.1] El domingo no computa en el plazo. -/
theorem elDomingoNoComputa (dias : List ClaseDeDia) :
    diasQueComputan (.domingo :: dias) = diasQueComputan dias := by
  simp [diasQueComputan, ClaseDeDia.computa]

/-- [RIVA 69 bis.1] El sábado tampoco computa. -/
theorem elSabadoNoComputa (dias : List ClaseDeDia) :
    diasQueComputan (.sabado :: dias) = diasQueComputan dias := by
  simp [diasQueComputan, ClaseDeDia.computa]

/-- [RIVA 69 bis.1] Plazo de suministro de un registro de facturación. -/
structure PlazoDeSuministro where
  /-- Fecha de expedición de la factura. -/
  expedicion : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha del suministro electrónico. -/
  suministro : Fecha := ⟨2000, 1, 1⟩
  /-- La factura la expide el destinatario o un tercero. -/
  expedidaPorElDestinatario : Bool := false
  /-- Clases de los días que median entre la expedición y el suministro: el primero es el día siguiente
  a la expedición y el último el del suministro. Es el calendario sobre el que opera la exclusión de
  sábados, domingos y festivos nacionales del último párrafo del art. 69 bis.1. -/
  diasTranscurridos : List ClaseDeDia := []
  deriving Repr, DecidableEq

/-- [RIVA 69 bis.1.a)] Días de plazo: cuatro, u ocho si la factura la expide el destinatario o un
tercero. -/
def PlazoDeSuministro.dias (p : PlazoDeSuministro) : Nat :=
  if p.expedidaPorElDestinatario then diasDelSuministroDeFacturasPorElDestinatario
  else diasDelSuministroDeFacturas

/-- [RIVA 69 bis.1, último párrafo] Días que computan hasta el suministro: se descuentan los sábados,
los domingos y los festivos nacionales. -/
def PlazoDeSuministro.diasComputados (p : PlazoDeSuministro) : Nat :=
  diasQueComputan p.diasTranscurridos

/-- [RIVA 69 bis.1] ¿Está en plazo el suministro? Cuatro u ocho días que computan —descontados los
sábados, los domingos y los festivos nacionales— y, en todo caso, antes del día 16 del mes siguiente. -/
def PlazoDeSuministro.enPlazo (p : PlazoDeSuministro) : Bool :=
  decide (p.diasComputados ≤ p.dias) &&
    decide (Fecha.AntesDe p.suministro (diaDieciseisDelMesSiguiente p.expedicion))

/-- [RIVA 69 bis.1.a)] Factura del martes 10 de marzo de 2026, con el 14 y el 15 fin de semana y el 16
festivo nacional, suministrada el 17: los cuatro días que computan son el 11, el 12, el 13 y el 17, de
modo que el suministro está en plazo. -/
example :
    (⟨⟨2026, 3, 10⟩, ⟨2026, 3, 17⟩, false, [.habil, .habil, .habil, .sabado, .domingo,
        .festivoNacional, .habil]⟩ : PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1.a)] El mismo calendario con suministro el 18 de marzo: ese día ya es el quinto que
computa y queda fuera. -/
example :
    (⟨⟨2026, 3, 10⟩, ⟨2026, 3, 18⟩, false, [.habil, .habil, .habil, .sabado, .domingo,
        .festivoNacional, .habil, .habil]⟩ : PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1.a)] Cuatro días hábiles desde el 10 de marzo: el 14 de marzo es el cuarto y el 15 el
quinto. -/
example :
    (⟨⟨2026, 3, 10⟩, ⟨2026, 3, 14⟩, false,
        [.habil, .habil, .habil, .habil]⟩ : PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1.a)] Suministrada el 15 de marzo: cinco días que computan, fuera de plazo. -/
example :
    (⟨⟨2026, 3, 10⟩, ⟨2026, 3, 15⟩, false,
        [.habil, .habil, .habil, .habil, .habil]⟩ : PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1.a)] Si la factura la expide el destinatario, el plazo es de ocho días: el octavo día,
el 18 de marzo, sigue en plazo. -/
example :
    (⟨⟨2026, 3, 10⟩, ⟨2026, 3, 18⟩, true, [.habil, .habil, .habil, .habil, .habil, .habil, .habil,
        .habil]⟩ : PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1.a)] Con ocho días, el noveno queda fuera. -/
example :
    (⟨⟨2026, 3, 10⟩, ⟨2026, 3, 19⟩, true, [.habil, .habil, .habil, .habil, .habil, .habil, .habil,
        .habil, .habil]⟩ : PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1.a)] Factura del 29 de enero de 2026 suministrada el 2 de febrero: cuatro días que
computan contando el fin de semana, antes del 16 de febrero. -/
example :
    (⟨⟨2026, 1, 29⟩, ⟨2026, 2, 2⟩, false,
        [.habil, .sabado, .domingo, .habil]⟩ : PlazoDeSuministro).enPlazo = true := by decide

/-- [RIVA 69 bis.1] El límite del día 16 se acumula al de los cuatro u ocho días: el mismo día 16 del
mes siguiente ya queda fuera, como el 16 de abril para una factura del 30 de marzo. -/
example :
    (⟨⟨2026, 3, 30⟩, ⟨2026, 4, 16⟩, false,
        [.habil, .habil, .habil, .habil, .habil, .habil, .habil, .habil, .habil, .habil, .habil,
          .habil, .habil, .habil, .habil, .habil, .habil]⟩ :
      PlazoDeSuministro).enPlazo = false := by decide

/-- [RIVA 69 bis.1, último párrafo] Un sábado en el calendario no consume plazo: el suministro queda
igual de en plazo con él y sin él. -/
theorem elSabadoNoConsumePlazo (e s : Fecha) (dias : List ClaseDeDia) :
    (⟨e, s, false, .sabado :: dias⟩ : PlazoDeSuministro).enPlazo =
      (⟨e, s, false, dias⟩ : PlazoDeSuministro).enPlazo := by
  simp [PlazoDeSuministro.enPlazo, PlazoDeSuministro.diasComputados, PlazoDeSuministro.dias,
    elSabadoNoComputa]

/-- [RIVA 69 bis.1, último párrafo] Un domingo tampoco consume plazo. -/
theorem elDomingoNoConsumePlazo (e s : Fecha) (dias : List ClaseDeDia) :
    (⟨e, s, false, .domingo :: dias⟩ : PlazoDeSuministro).enPlazo =
      (⟨e, s, false, dias⟩ : PlazoDeSuministro).enPlazo := by
  simp [PlazoDeSuministro.enPlazo, PlazoDeSuministro.diasComputados, PlazoDeSuministro.dias,
    elDomingoNoComputa]

/-- [RIVA 69 bis.1] Agotar los días que computan deja el suministro fuera de plazo. -/
theorem fueraDeLosDiasQueComputanNoHaySuministroEnPlazo (p : PlazoDeSuministro)
    (h : decide (p.diasComputados ≤ p.dias) = false) : p.enPlazo = false := by
  simp [PlazoDeSuministro.enPlazo, h]

/-- [RIVA 69 bis.1] El límite del día 16 también es necesario. -/
theorem despuesDelDiaDieciseisNoHaySuministroEnPlazo (p : PlazoDeSuministro)
    (h : Fecha.AntesDe p.suministro (diaDieciseisDelMesSiguiente p.expedicion) = false) :
    p.enPlazo = false := by
  simp [PlazoDeSuministro.enPlazo, h]

/-- [RIVA 68.1] Requisitos formales de los libros registro. -/
structure RequisitosFormales where
  /-- Llevanza por orden de fechas, sin espacios en blanco, interpolaciones, raspaduras ni
  tachaduras. -/
  ordenDeFechasSinEspaciosEnBlanco : Bool := false
  /-- Las anotaciones expresan los valores en euros. -/
  valoresEnEuros : Bool := false
  /-- Páginas numeradas correlativamente. -/
  paginasNumeradas : Bool := false
  deriving Repr, DecidableEq

/-- [RIVA 68.1] [RIVA 68.4] ¿Cumple los requisitos formales? A los obligados al suministro
electrónico solo se les exige expresar los valores en euros. -/
def RequisitosFormales.cumple (esObligadoAlSuministro : Bool)
    (r : RequisitosFormales) : Bool :=
  r.valoresEnEuros &&
    (esObligadoAlSuministro ||
      (r.ordenDeFechasSinEspaciosEnBlanco && r.paginasNumeradas))

/-- [RIVA 68.4] Al obligado al suministro electrónico solo se le exige el euro. -/
example : (⟨false, true, false⟩ : RequisitosFormales).cumple true = true := by decide

/-- [RIVA 68.1] Al demás sujeto le hacen falta el orden de fechas y la numeración. -/
example : (⟨false, true, false⟩ : RequisitosFormales).cumple false = false := by decide

/-- [RIVA 68.1] Sin expresar los valores en euros no cumple nadie. -/
theorem sinEurosNoCumpleNadie (esObligadoAlSuministro : Bool)
    (r : RequisitosFormales) (h : r.valoresEnEuros = false) : r.cumple esObligadoAlSuministro = false := by
  simp [RequisitosFormales.cumple, h]

/-- [RIVA 68 bis] Mes de la renuncia a la llevanza electrónica de los libros. -/
def mesDeLaRenunciaALosLibrosElectronicos : Nat := 11

/-- [RIVA 68 bis] Años naturales mínimos de suministro tras ejercitar la opción. -/
def aniosMinimosDeSuministroTrasLaOpcion : Nat := 1

/-- [RIVA 68 bis] ¿Cae la renuncia en el mes de noviembre anterior? -/
def laRenunciaALosLibrosSePresentaEnNoviembre (f : Fecha) : Bool :=
  f.mes == mesDeLaRenunciaALosLibrosElectronicos

/-- [RIVA 68 bis] La renuncia de noviembre es válida. -/
example : laRenunciaALosLibrosSePresentaEnNoviembre ⟨2025, 11, 20⟩ = true := by decide

/-- [RIVA 68 bis] La de diciembre ya no lo es. -/
example : laRenunciaALosLibrosSePresentaEnNoviembre ⟨2025, 12, 1⟩ = false := by decide

/-- [RIVA 68 bis] Quien opta por la llevanza electrónica debe suministrar al menos un año natural. -/
theorem laOpcionObligaAlMenosUnAnio :
    aniosMinimosDeSuministroTrasLaOpcion = 1 := by decide

/-- [RIVA 69.2] Plazo de siete días para anotar las operaciones sin factura. -/
def enPlazoLaAnotacionSinFactura (operacion anotacion : Fecha) : Bool :=
  dentroDelPlazoDias operacion anotacion diasDeLaAnotacionSinFactura

/-- [RIVA 69.2] Operación del 10 de marzo anotada el 17: dentro de los siete días. -/
example : enPlazoLaAnotacionSinFactura ⟨2025, 3, 10⟩ ⟨2025, 3, 17⟩ = true := by decide

/-- [RIVA 69.2] Anotada el 18: fuera de plazo. -/
example : enPlazoLaAnotacionSinFactura ⟨2025, 3, 10⟩ ⟨2025, 3, 18⟩ = false := by decide

/-- [RIVA 69.2] Los siete días de la anotación sin factura son más que los cuatro del suministro. -/
theorem laAnotacionSinFacturaTieneMasPlazo :
    diasDelSuministroDeFacturas < diasDeLaAnotacionSinFactura := by decide

/-- [RIVA 70.1] La rectificación de las anotaciones se efectúa tan pronto se tiene constancia del
error: el modelo la hace depender solo de que el error conste. -/
def procedeLaRectificacionRegistral (errorConocido : Bool) : Bool := errorConocido

/-- [RIVA 70.1] Conocido el error, procede rectificar. -/
example : procedeLaRectificacionRegistral true = true := by decide

/-- [RIVA 70.1] Sin constancia del error no hay nada que rectificar. -/
example : procedeLaRectificacionRegistral false = false := by decide

/-- [RIVA 70.1] La rectificación se anuda a la constancia del error, no a un plazo. -/
theorem sinErrorConocidoNoSeRectifica : procedeLaRectificacionRegistral false = false := by decide

/-- [RIVA 69 bis.3] Plazo de suministro de las rectificaciones registrales: antes del día 16 del mes
siguiente al período en que se tiene constancia del error. -/
def enPlazoLaRectificacionEnElSuministro (conocimiento rectificacion : Fecha) : Bool :=
  decide (Fecha.AntesDe rectificacion (diaDieciseisDelMesSiguiente conocimiento))

/-- [RIVA 69 bis.3] Error conocido el 5 de marzo y rectificación el 15 de abril: en plazo. -/
example : enPlazoLaRectificacionEnElSuministro ⟨2025, 3, 5⟩ ⟨2025, 4, 15⟩ = true := by decide

/-- [RIVA 69 bis.3] Rectificación el 16 de abril: fuera de plazo. -/
example : enPlazoLaRectificacionEnElSuministro ⟨2025, 3, 5⟩ ⟨2025, 4, 16⟩ = false := by decide

/-- [RIVA 69 bis.3] La rectificación del suministro vence antes del día 16 del mes siguiente. -/
theorem laRectificacionVenceAntesDelDiaDieciseis (conocimiento rectificacion : Fecha)
    (h : Fecha.AntesDe rectificacion (diaDieciseisDelMesSiguiente conocimiento) = false) :
    enPlazoLaRectificacionEnElSuministro conocimiento rectificacion = false := by
  simpa [enPlazoLaRectificacionEnElSuministro] using h

/-! ## Artículo 71. Períodos de liquidación y plazos de presentación -/

/-- [RIVA 71.4] Días naturales del mes siguiente para presentar la declaración-liquidación
trimestral. -/
def diasDePresentacionTrimestral : Nat := 20

/-- [RIVA 71.4] Días naturales de enero para presentar la declaración-liquidación del último
período. -/
def diasDePresentacionDelUltimoPeriodo : Nat := 30

/-- [RIVA 71.4] Días naturales del mes siguiente para presentar la declaración-liquidación mensual de
los obligados al suministro. -/
def diasDePresentacionMensual : Nat := 30

/-- [RIVA 71.4] ¿Está en plazo la declaración-liquidación trimestral? Los veinte primeros días
naturales del mes siguiente al período. -/
def enPlazoLaTrimestral (f : Fecha) : Bool :=
  decide (f.dia ≤ diasDePresentacionTrimestral)

/-- [RIVA 71.4] El 20 de abril está en plazo para el primer trimestre. -/
example : enPlazoLaTrimestral ⟨2025, 4, 20⟩ = true := by decide

/-- [RIVA 71.4] El 21 de abril está fuera de plazo. -/
example : enPlazoLaTrimestral ⟨2025, 4, 21⟩ = false := by decide

/-- [RIVA 71.4] ¿Está en plazo la declaración-liquidación del último período? Los treinta primeros
días naturales de enero. -/
def enPlazoLaDelUltimoPeriodo (f : Fecha) : Bool :=
  (f.mes == 1) && decide (f.dia ≤ diasDePresentacionDelUltimoPeriodo)

/-- [RIVA 71.4] El 30 de enero está en plazo. -/
example : enPlazoLaDelUltimoPeriodo ⟨2026, 1, 30⟩ = true := by decide

/-- [RIVA 71.4] El 31 de enero está fuera. -/
example : enPlazoLaDelUltimoPeriodo ⟨2026, 1, 31⟩ = false := by decide

/-- [RIVA 71.4] ¿Está en plazo la declaración-liquidación mensual de los obligados al suministro? Los
treinta primeros días naturales del mes siguiente. -/
def enPlazoLaMensual (f : Fecha) : Bool :=
  decide (f.dia ≤ diasDePresentacionMensual)

/-- [RIVA 71.4] La declaración de enero se presenta hasta el último día de febrero. -/
def enPlazoLaDeEneroDeLosObligadosAlSuministro (f : Fecha) : Bool :=
  (f.mes == 2) && decide (f.dia ≤ diasDelMes f.anio f.mes)

/-- [RIVA 71.4] El 28 de febrero de 2025 está en plazo para la declaración de enero. -/
example : enPlazoLaDeEneroDeLosObligadosAlSuministro ⟨2025, 2, 28⟩ = true := by decide

/-- [RIVA 71.4] En año bisiesto el plazo alcanza el 29 de febrero. -/
example : enPlazoLaDeEneroDeLosObligadosAlSuministro ⟨2024, 2, 29⟩ = true := by decide

/-- [RIVA 71.4] El 1 de marzo está fuera de plazo para la declaración de enero. -/
example : enPlazoLaDeEneroDeLosObligadosAlSuministro ⟨2025, 3, 1⟩ = false := by decide

/-- [RIVA 71.4] El plazo del último período es mayor que el trimestral. -/
theorem elUltimoPeriodoTieneMasDias :
    diasDePresentacionTrimestral < diasDePresentacionDelUltimoPeriodo := by decide

/-- [RIVA 71.4] El plazo mensual de los obligados al suministro es el del último período. -/
theorem elPlazoMensualEsElDelUltimoPeriodo :
    diasDePresentacionMensual = diasDePresentacionDelUltimoPeriodo := by decide

end LeyEspanola.IVA.ReglamentoIVA
