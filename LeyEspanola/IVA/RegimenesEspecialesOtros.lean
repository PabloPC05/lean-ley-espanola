import LeyEspanola.IVA.Tipos

/-!
# Título IX, Capítulos IV, V, VI y IX, de la Ley 37/1992: bienes usados, objetos de arte,
antigüedades y objetos de colección, oro de inversión, agencias de viajes y grupo de entidades
(arts. 135 a 147 y 163 quinquies a 163 nonies)

Formaliza los Capítulos IV («Régimen especial de los bienes usados, objetos de arte, antigüedades y
objetos de colección», arts. 135 a 139), V («Régimen especial del oro de inversión», arts. 140 a 140
sexies), VI («Régimen especial de las agencias de viajes», arts. 141 a 147) y IX («Régimen especial
del grupo de entidades», arts. 163 quinquies a 163 nonies) del Título IX de la Ley 37/1992, de 28 de
diciembre, del Impuesto sobre el Valor Añadido, sobre el texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (BOE-A-1992-28740, última actualización 25/11/2026), líneas
5181-5482 y 5649-5808. Los importes van en céntimos de euro (`Centimos`), los porcentajes y
porcentajes de participación en puntos básicos (`PuntosBasicos`, `100 % = 10000`) y las
comparaciones se hacen en aritmética entera exacta para que el kernel las decida.

Se formaliza:

* [LIVA 136.Uno.1.º] el concepto de bien usado —bien mueble corporal susceptible de uso duradero,
  utilizado antes por un tercero y susceptible de nueva utilización para sus fines específicos— con
  las exclusiones de la letra a) (materiales de recuperación, envases, embalajes, oro, platino y
  piedras preciosas) y de la letra b) (bienes utilizados o transformados por el propio transmitente
  o por su cuenta y renovaciones cuyo coste exceda del precio de adquisición);
* [LIVA 136.Uno.2.º] las siete letras de los objetos de arte: cuadros, «collages», pinturas y dibujos
  con sus tres exclusiones (letra a); grabados, estampas y litografías de tirada limitada a 200
  ejemplares procedentes de planchas ejecutadas a mano (letra b); esculturas originales y vaciados de
  tirada limitada a ocho ejemplares (letra c); tapicerías y textiles murales tejidos a mano sobre
  cartones originales con un máximo de ocho ejemplares (letra d); ejemplares únicos de cerámica
  firmados por el artista (letra e); esmaltes sobre cobre a mano, numerados, con límite de ocho
  ejemplares y firma, sin bisutería, orfebrería ni joyería (letra f); y fotografías del artista
  reveladas e impresas por él o bajo su control, firmadas y numeradas, con límite de treinta
  ejemplares (letra g);
* [LIVA 136.Uno.3.º] los objetos de colección de la letra a) (sellos, timbres, marcas postales,
  sobres primer día y análogos sin curso legal ni llamado a tenerlo) y de la letra b) (colecciones y
  especímenes de zoología, botánica, mineralogía o anatomía y los de interés histórico,
  arqueológico, paleontológico, etnográfico o numismático);
* [LIVA 136.Uno.4.º] las antigüedades: más de cien años de antigüedad sin ser objeto de arte ni de
  colección;
* [LIVA 136.Uno.5.º] el revendedor de bienes —empresario que entrega habitualmente los bienes de los
  números anteriores adquiridos o importados para su reventa— y el organizador de subastas públicas
  que actúa en nombre propio en virtud de contrato de comisión de venta;
* [LIVA 136.Dos] la exclusión absoluta del oro de inversión del art. 140 del REBU;
* [LIVA 135.Uno.1.º] el ámbito del REBU respecto de los bienes adquiridos de quien no es empresario
  ni profesional (letra a), de empresario acogido a franquicia en el Estado miembro de inicio cuando
  el bien era para él bien de inversión (letra b), de empresario en virtud de entrega exenta por los
  arts. 20.Uno.24.º o 25.º (letra c) y de otro revendedor que aplicó el REBU (letra d);
* [LIVA 135.Uno.2.º] y [LIVA 135.Uno.3.º] los dos supuestos adicionales —objetos de arte,
  antigüedades u objetos de colección importados por el revendedor y objetos de arte adquiridos con
  el tipo reducido del art. 91.Uno.4 y 5—, que no alcanzan a los bienes usados, y la exclusión de
  los medios de transporte nuevos del art. 13.2.º entregados en las condiciones del art. 25.Uno, Dos
  y Tres;
* [LIVA 135.Dos] la opción por el régimen general para cualquiera de esas operaciones, con el
  derecho a deducir las cuotas soportadas en la adquisición o importación del bien;
* [LIVA 137.Uno] la base imponible del REBU: base = margen de beneficio de cada operación minorado en
  la cuota del Impuesto correspondiente a dicho margen, con margen = precio de venta menos precio de
  compra, precio de venta = contraprestación de los arts. 78 y 79 más la cuota, precio de compra =
  contraprestación de los arts. 78, 79 y 82 más la cuota soportada y, en los bienes importados,
  base de la importación del art. 83 más la cuota de la importación;
* [LIVA 137.Dos] el margen de beneficio global por período de liquidación: los bienes admisibles de la
  regla 1.ª (sellos, efectos timbrados, billetes y monedas de interés filatélico o numismático;
  discos, cintas y demás soportes sonoros o de imagen; libros, revistas y publicaciones) y la
  autorización administrativa para otros bienes; la regla 2.ª (opción reglamentaria, vigencia hasta
  la renuncia y como mínimo hasta el final del año natural siguiente, cómputo de todas las entregas
  de esos bienes sin poder acogerse al régimen general); la regla 3.ª (margen global negativo: base
  cero y arrastre a las compras del período siguiente); la regla 4.ª (regularización anual de
  existencias); la regla 5.ª (entregas exentas de los arts. 21, 22, 23 o 24 y valor de mercado
  sustitutivo del precio de compra desconocido); y la regla 6.ª (inventario al inicio y al cese);
* [LIVA 138] la prohibición de consignar separadamente la cuota repercutida en el REBU y la
  no deducibilidad de las cuotas soportadas por el adquirente de bienes entregados con el REBU;
* [LIVA 139] la no deducibilidad de las cuotas soportadas por el revendedor en la adquisición o
  importación de los bienes que transmite con el REBU;
* [LIVA 140.1.º] los lingotes y láminas de ley igual o superior a 995 milésimas con el peso del
  apartado noveno del anexo, y [LIVA 140.2.º] las monedas de oro de ley igual o superior a 900
  milésimas, acuñadas después de 1800, que sean o hayan sido de curso legal en su país de origen y
  se comercialicen habitualmente por precio no superior en un 80 por 100 al valor de mercado del oro
  contenido, con la presunción del párrafo final para las monedas de la relación publicada en el
  DOCE serie C (año natural siguiente al de publicación y años sucesivos mientras no se modifique);
* [LIVA 140 bis.Uno.1.º] la exención de las entregas, adquisiciones intracomunitarias e importaciones
  de oro de inversión, extendida a préstamos, permutas financieras y operaciones derivadas de
  contratos de futuro o a plazo que impliquen la transmisión del poder de disposición, con las dos
  excepciones de las letras a) y b); [LIVA 140 bis.Uno.2.º] la exención de los servicios de mediación
  prestados en nombre y por cuenta ajena en esas operaciones; y [LIVA 140 bis.Dos] la preferencia de
  esta exención sobre la del art. 25 salvo renuncia, que solo opera cuando la operación está exenta
  por el art. 140 bis.Uno;
* [LIVA 140 ter.Uno] los dos requisitos de la renuncia a la exención de las entregas —transmitente
  que se dedica con habitualidad a la producción de oro de inversión o a la transformación de oro no
  de inversión en oro de inversión, con entrega de oro resultante de esas actividades, y adquirente
  empresario o profesional en el ejercicio de su actividad— y [LIVA 140 ter.Dos] la renuncia en los
  servicios de mediación, condicionada a la renuncia de la entrega mediada;
* [LIVA 140 cuarter.Uno] la no deducibilidad en la medida en que las cuotas se utilicen en entregas
  exentas de oro de inversión, con las excepciones del [LIVA 140 cuarter.Dos] (renuncia del proveedor
  —también en la adquisición intracomunitaria con renuncia en origen—, oro que no reunía los
  requisitos al adquirirse o importarse y se transformó después, y servicios de cambio de forma, peso
  o ley) y del [LIVA 140 cuarter.Tres] (productores directos o por transformación);
* [LIVA 140 quinque] la inversión del sujeto pasivo en las entregas gravadas por renuncia;
* [LIVA 140 sexies] el deber de conservar copias de facturas y registros durante cinco años;
* [LIVA 141.Uno.1.º] el ámbito del régimen especial de las agencias de viajes —actuación en nombre
  propio respecto de los viajeros utilizando bienes o servicios de otros empresarios o profesionales—
  y el concepto de viaje (hospedaje o transporte, conjunta o separadamente, con servicios accesorios
  o complementarios); [LIVA 141.Uno.2.º] su extensión a los organizadores de circuitos turísticos y a
  cualquier empresario o profesional en esas circunstancias; y [LIVA 141.Dos] su exclusión cuando se
  utilizan exclusivamente medios propios de transporte o hostelería y su aplicación parcial cuando se
  usan en parte medios propios y en parte ajenos;
* [LIVA 142] la no obligación de consignar separadamente la cuota repercutida, que se entiende
  comprendida en el precio;
* [LIVA 143] la exención de los servicios de las agencias cuando las adquisiciones en beneficio del
  viajero se realizan fuera de la Comunidad, con la exención parcial en el caso de realización
  parcial;
* [LIVA 144] la consideración de prestación de servicios única por viajero y el lugar de realización
  (sede de la actividad económica o establecimiento permanente desde donde se efectúa la operación);
* [LIVA 145.Uno] la base imponible —margen bruto de la agencia, con la exclusión de servicios de
  mediación de las minoristas en nombre y por cuenta de las mayoristas y con la no computación de las
  operaciones exentas del art. 143 ni de los bienes y servicios empleados en ellas— y [LIVA 145.Dos]
  los gastos que no se consideran prestados para el viaje (compraventa o cambio de moneda extranjera
  y teléfono, télex, correspondencia y análogos);
* [LIVA 146] las deducciones de la agencia, con la no deducibilidad del Impuesto soportado en
  adquisiciones que redunden directamente en beneficio del viajero;
* [LIVA 147] la opción por el régimen general operación por operación para servicios cuyo destinatario
  sea empresario o profesional con derecho a la deducción o a la devolución;
* [LIVA 163 quinquies.Uno] el grupo de entidades —dominante y dependientes firmemente vinculadas en
  los órdenes financiero, económico y de organización, con sede o establecimiento permanente en el
  territorio de aplicación del Impuesto— y la prohibición de pertenecer a más de un grupo;
  [LIVA 163 quinquies.Dos] los cuatro requisitos de la dominante (personalidad jurídica propia con la
  salvedad de los establecimientos permanentes, control efectivo por participación directa o
  indirecta de más del 50 por 100 del capital o de los derechos de voto, mantenimiento durante todo el
  año natural y no dependencia de otra entidad del territorio); [LIVA 163 quinquies.Tres] la
  dependiente —empresario o profesional distinto, establecido en el territorio, con participación que
  cumpla las letras b) y c), sin que un establecimiento permanente pueda ser dependiente por sí
  mismo—; [LIVA 163 quinquies.Cuatro] la integración desde el año natural siguiente a la adquisición
  y desde la constitución en las entidades de nueva creación; y [LIVA 163 quinquies.Cinco] la
  exclusión desde el período de liquidación en que se pierde la condición;
* [LIVA 163 sexies.Uno] la opción individual con validez mínima de tres años, prorrogable salvo
  renuncia (también de tres años mínimos) y condicionada a que la ejerza la dominante;
  [LIVA 163 sexies.Dos] y [LIVA 163 sexies.Tres] la adopción del acuerdo por los Consejos de
  administración antes del inicio del año natural (también para las entidades que se integran
  después); [LIVA 163 sexies.Cuatro] el efecto del acuerdo faltante o extemporáneo, limitado a las
  entidades afectadas; y [LIVA 163 sexies.Cinco] la opción por el contenido de los apartados uno y
  tres del art. 163 octies, referida al conjunto del grupo, con la facultad de renunciar a las
  exenciones del art. 20.Uno;
* [LIVA 163 septies.Uno] las dos causas de pérdida (estimación indirecta del art. 53 de la Ley
  58/2003 e incumplimiento del sistema de información del art. 163 nonies.Cuatro.3.ª), con la
  salvedad sancionadora; [LIVA 163 septies.Dos] su eficacia en el período de liquidación en que
  concurren; y [LIVA 163 septies.Tres] la exclusión de la entidad en concurso o en liquidación, sin
  perjuicio del resto;
* [LIVA 163 octies.Uno] la base imponible por el coste de los bienes y servicios utilizados en las
  operaciones intragrupo cuando se ejerce la opción, con la imputación íntegra de los bienes de
  inversión en el período de regularización del art. 107.Uno y Tres y la valoración por los arts. 78
  y 79 a efectos de los arts. 101 a 119 y 121; [LIVA 163 octies.Dos] la irrelevancia del régimen en
  las operaciones con terceros; [LIVA 163 octies.Tres] el sector diferenciado y la deducción íntegra
  de las cuotas de los bienes afectos según el destino previsible; [LIVA 163 octies.Cuatro] la
  deducción individual y la imposibilidad de compensar después un saldo incluido en una
  declaración-liquidación agregada; y [LIVA 163 octies.Cinco] la preferencia del régimen de
  deducciones de los demás regímenes especiales;
* [LIVA 163 nonies.Uno] a [LIVA 163 nonies.Cuatro]: las obligaciones del capítulo, la representación
  del grupo por la dominante, el cumplimiento del art. 164 con la excepción del pago y de la
  solicitud de compensación o devolución, las cuatro informaciones del mes de diciembre anterior, las
  autoliquidaciones agregadas (con el período de liquidación mensual, la devolución del exceso con el
  límite de cuatro años y la imputación proporcional al volumen de operaciones si el régimen cesa) y
  el sistema de información analítica con su memoria justificativa;
* [LIVA 163 nonies.Cinco] los recargos e intereses de las autoliquidaciones extemporáneas (individuales
  y agregada, con responsabilidad de la dominante); [LIVA 163 nonies.Siete] las dos sanciones por el
  sistema de información —2 por 100 del volumen de operaciones del grupo y 10 por 100 del importe de
  los bienes y servicios adquiridos a terceros a que se refiera la información inexacta u omitida—,
  su compatibilidad con los arts. 191, 193, 194 y 195 de la Ley 58/2003 y la responsabilidad solidaria
  de las demás entidades; [LIVA 163 nonies.Seis] la responsabilidad solidaria por la deuda tributaria
  del régimen; y [LIVA 163 nonies.Ocho] las actuaciones de comprobación con la dominante, la
  interrupción de la prescripción del total del grupo y la complejidad especial del art. 150.1 de la
  Ley 58/2003.

El módulo sigue el orden del texto salvo en el Capítulo IV, donde el vocabulario del art. 136 va
delante porque el art. 135 lo usa.

No formalizado:
- [LIVA 136.Uno.2.º] no formalizado en los códigos de la nomenclatura combinada (9701, 9702 00 00,
  9703 00 00, 5805 00 00, 6304 00 00, 9704 00 00, 9705 00 00 y 9706 00 00): son datos de
  clasificación aduanera que se reciben como tales y no cambian ninguna regla del capítulo.
- [LIVA 140.1.º] no formalizado en el peso: la remisión es al apartado noveno del anexo de la Ley,
  que queda fuera del rango de líneas formalizado; el cumplimiento se recibe como dato
  (`pesoAjustadoAlApartadoNueveDelAnexo`).
- [LIVA 137.Dos.1.ª] no formalizado en la autorización administrativa para bienes distintos de los de
  las letras a), b) y c): sus condiciones y su revocación quedan «a la Administración tributaria» y
  se reciben como dato (`autorizacionParaOtrosBienes`).
- [LIVA 137.Dos.2.ª] no formalizado en la forma de la opción: se efectúa «en la forma que se determine
  reglamentariamente»; se modela como dato (`cumpleLaFormaReglamentaria`).
- [LIVA 140.2.º] no formalizado en la relación de monedas del DOCE: el contenido de la relación no es
  texto de la Ley; se formaliza el efecto temporal del párrafo final con datos de publicación y
  modificación.
- [LIVA 140 ter.Uno] y [LIVA 140 ter.Dos] no formalizado en la forma y requisitos de la renuncia: se
  determinan reglamentariamente y se reciben como dato (`cumpleLosRequisitosReglamentarios`).
- [LIVA 147] no formalizado en la forma: la opción por el régimen general «en la forma que se
  establezca reglamentariamente» se recibe como dato (`cumpleLaFormaReglamentaria`).
- [LIVA 163 quinquies.Uno] no formalizado en la vinculación «firmemente vinculadas entre sí en los
  órdenes financiero, económico y de organización, en los términos que se desarrollen
  reglamentariamente»: el desarrollo reglamentario no forma parte de las fuentes de este repositorio;
  se recibe como dato (`firmementeVinculadas`).
- [LIVA 163 septies.Uno.1.ª] no formalizado en el contenido: las circunstancias que determinan la
  estimación indirecta son las del art. 53 de la Ley 58/2003, General Tributaria, que no forma parte
  de las fuentes de este repositorio; se recibe como dato
  (`concurrenLasCircunstanciasDelArt53DeLaLGT`).
- [LIVA 163 nonies.Cuatro] no formalizado en los requisitos, límites y condiciones «que se determinen
  reglamentariamente» de las cuatro obligaciones de la dominante: se reciben como datos.
- [LIVA 163 nonies.Cinco] y [LIVA 163 nonies.Ocho] no formalizados en las remisiones a los arts. 27 y
  150.1 de la Ley 58/2003: los recargos, intereses y la complejidad especial se reciben como datos.
- [LIVA 163 nonies.Siete] no formalizado en las remisiones a los arts. 191, 193, 194 y 195 de la Ley
  58/2003: la compatibilidad y la prohibición de recalificar se reciben como datos.

Simplificaciones:
* El redondeo al céntimo de las cuotas y de las bases calculadas por margen usa división entera
  truncada, como en el resto de los módulos del IVA (`Tipos.lean`), de modo que el margen negativo
  trunca a cero y satisface por sí mismo la regla 3.ª del art. 137.Dos.
  Caso: un margen de 121 euros al 21 por 100 da una base de 100 euros exactos
  (`12100 * 10000 / 12100 = 10000`), y un margen de 120 euros da 99 euros y 17 céntimos por truncamiento.
  Fuente: [LIVA 137.Uno] («minorado en la cuota del Impuesto sobre el Valor Añadido correspondiente a
  dicho margen») y `LeyEspanola.IVA.Tipos`.
* La vinculación «firmemente vinculadas entre sí en los órdenes financiero, económico y de
  organización, en los términos que se desarrollen reglamentariamente» del art. 163 quinquies.Uno se
  recibe como un dato booleano por entidad, porque el desarrollo reglamentario no está en `fuentes/`.
  Caso: dos sociedades con el 100 por 100 del capital en manos de la misma dominante pero sin
  dirección común declarada entran en el grupo si el dato es `true` y no entran si es `false`.
  Fuente: [LIVA 163 quinquies.Uno] y el Reglamento del IVA (Real Decreto 1624/1992) como norma de
  desarrollo que el repositorio no fichera.
* El porcentaje de participación relevante del art. 163 quinquies.Dos.b) se recibe ya calculado y
  expresado en puntos básicos, sin recomponer las cadenas de participación directa e indirecta, que
  fija el desarrollo reglamentario.
  Caso: una dominante con el 30 por 100 directo y el 25 por 100 a través de una filial ejerce el
  control si el porcentaje efectivo recibido es `5500` (55 por 100) y no lo ejerce si es `4500`.
  Fuente: [LIVA 163 quinquies.Dos.b)] («participación, directa o indirecta, de más del 50 por ciento»)
  y [LIVA 163 quinquies.Uno] («en los términos que se desarrollen reglamentariamente»).

Interpretaciones:
* [LIVA 140.2.º.d)] El texto exige que las monedas «sean comercializadas habitualmente por un precio
  no superior en un 80 por 100 al valor de mercado del oro contenido en ellas». La letra, leída como
  precio ≤ 80 por 100 del valor, vaciaría el supuesto —el valor de mercado del oro contenido es un
  mínimo del precio de una moneda de oro— y contradiría el párrafo final del propio número, que tiene
  por cumplidos todos los requisitos en las monedas de la relación del DOCE. Se modela como
  interpretación «no superior en más de un 80 por 100», es decir, precio ≤ 180 por 100 del valor, con
  la bifurcación en `Criterios.precioDeLaMonedaNoSuperiorEnOchentaPorCiento`.
  Caso: una moneda de 900 milésimas cuyo oro vale 300 euros se comercializa a 500 euros; con la
  lectura adoptada (precio ≤ 540 euros) es oro de inversión y con la literal (precio ≤ 240 euros) no
  lo sería.
  Fuente: [LIVA 140.2.º.d)] y [LIVA 140.2.º] párrafo final (relación del DOCE serie C), en el texto
  consolidado de `fuentes/es/BOE-A-1992-28740.md`.
* [LIVA 145.Uno] La base imponible es el «margen bruto», que resulta de la cantidad cargada al cliente
  «excluido el Impuesto sobre el Valor Añadido que grave la operación» menos el importe efectivo,
  «impuestos incluidos», de las adquisiciones. Como el art. 142 permite no consignar en factura la
  cuota separada, que se entiende comprendida en el precio de la operación, el precio cobrado al cliente
  y el margen que se obtiene de él la llevan dentro; el texto no dice si ese margen es ya la base que
  hay que escribir «excluido el Impuesto» o si hay que minorarlo en la cuota, como hace expresamente el
  art. 137.Uno para el REBU. Se modela la minoración (bifurcación en
  `Criterios.margenDeAgenciaYaExcluyeLaCuota`), que es la que deja la cantidad «excluido el Impuesto».
  Caso: un viaje cargado al cliente por 1.210 euros con 1.000 euros de adquisiciones a terceros: con
  la minoración la base es 173,55 euros (210 / 1,21) y sin ella 210 euros.
  Fuente: [LIVA 145.Uno] y [LIVA 142] frente a [LIVA 137.Uno] («minorado en la cuota del Impuesto sobre
  el Valor Añadido correspondiente a dicho margen»), en el texto consolidado.
* [LIVA 163 sexies.Cinco] y [LIVA 163 octies.Uno]/[LIVA 163 octies.Tres] La Ley no usa los nombres
  «nivel básico» y «nivel avanzado», que son del desarrollo reglamentario: el nivel básico es el
  régimen sin la opción del art. 163 sexies.Cinco —con autoliquidación agregada del art. 163
  nonies.Cuatro.2.ª— y el avanzado añade la base imponible por coste del art. 163 octies.Uno y el
  sector diferenciado del art. 163 octies.Tres.
  Caso: dos entidades del grupo se prestan servicios por 100.000 euros con un coste soportado de
  60.000; en nivel avanzado la base es 60.000 y en nivel básico la contraprestación de los arts. 78 y
  79.
  Fuente: [LIVA 163 sexies.Cinco], [LIVA 163 octies.Uno] y [LIVA 163 octies.Tres].
-/

namespace LeyEspanola.IVA.RegimenesEspecialesOtros

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 140.2.º.d): el precio habitual de la moneda «no superior en un 80 por 100 al valor de
  mercado del oro contenido» se lee como precio ≤ 80 por 100 del valor (`true`, lectura literal) o como
  precio ≤ 180 por 100 del valor (`false`, lectura adoptada: «no superior en más de un 80 por 100»).
  Caso: una moneda de 900 milésimas con 300 euros de oro contenido que se comercializa a 500 euros; con
  `false` es oro de inversión (500 ≤ 540) y con `true` no lo es (500 > 240).
  Fuente: [LIVA 140.2.º.d)] y el párrafo final del mismo número, que tiene por cumplidos todos los
  requisitos en las monedas de la relación del DOCE serie C; el texto consolidado está en
  `fuentes/es/BOE-A-1992-28740.md`. -/
  precioDeLaMonedaNoSuperiorEnOchentaPorCiento : Bool := false
  /-- Art. 145.Uno: del margen bruto de la agencia —la cantidad cargada al cliente, que con el Impuesto
  incluido del art. 142 comprende la cuota, menos el importe de las adquisiciones— se lee que ya excluye
  el Impuesto y se toma como base imponible tal cual (`true`) o, en la lectura adoptada, que aún lo
  comprende y se minora en la cuota que grava el margen (`false`, la del art. 137.Uno para el REBU).
  Caso: un viaje cargado al cliente por 1.210 euros con 1.000 euros de adquisiciones a terceros y tipo
  del 21 por 100; con `false` la base es 173,55 euros (210 / 1,21) y con `true` 210 euros.
  Fuente: [LIVA 145.Uno] y [LIVA 142] frente a [LIVA 137.Uno] («minorado en la cuota del Impuesto sobre
  el Valor Añadido correspondiente a dicho margen»), en el texto consolidado. -/
  margenDeAgenciaYaExcluyeLaCuota : Bool := false

/-! ## Capítulo IV. Régimen especial de los bienes usados, objetos de arte, antigüedades y objetos de
colección (arts. 135 a 139) -/

/-! ### Artículo 136. Concepto de bienes usados, objetos de arte, antigüedades y objetos de colección
y de sujeto pasivo revendedor -/

/-- [LIVA 136.Uno] Las cuatro clases de bienes del Capítulo IV y, aparte, el bien que no es de
ninguna de ellas. -/
inductive ClaseDeBien where
  /-- Número 1.º: bienes usados. -/
  | bienUsado
  /-- Número 2.º: objetos de arte. -/
  | objetoDeArte
  /-- Número 4.º: antigüedades. -/
  | antiguedad
  /-- Número 3.º: objetos de colección. -/
  | objetoDeColeccion
  /-- Bien que no es de ninguna de las cuatro clases anteriores. -/
  | ningunoDeLosDel136
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno] ¿Es el bien de una de las cuatro clases del precepto? -/
def ClaseDeBien.comprendidaEnEl136 : ClaseDeBien → Bool
  | .ningunoDeLosDel136 => false
  | _ => true

/-- [LIVA 136.Uno] Predicado de pertenencia a alguna de las cuatro clases del artículo. -/
def EsClaseDel136 (c : ClaseDeBien) : Prop := c.comprendidaEnEl136 = true

instance : DecidablePred EsClaseDel136 :=
  fun c => inferInstanceAs (Decidable (c.comprendidaEnEl136 = true))

example : ClaseDeBien.bienUsado.comprendidaEnEl136 = true := by decide
example : ClaseDeBien.objetoDeColeccion.comprendidaEnEl136 = true := by decide
example : ClaseDeBien.ningunoDeLosDel136.comprendidaEnEl136 = false := by decide
example : EsClaseDel136 .antiguedad := by decide
example : ¬ EsClaseDel136 .ningunoDeLosDel136 := by decide

/-- [LIVA 136.Uno.1.º] Bien mueble corporal con los datos que el precepto exige para ser bien usado y
con las exclusiones de las letras a) y b). -/
structure BienUsado where
  /-- El bien es mueble y corporal. -/
  muebleCorporal : Bool := false
  /-- Es susceptible de uso duradero. -/
  susceptibleDeUsoDuradero : Bool := false
  /-- Ha sido utilizado con anterioridad por un tercero. -/
  utilizadoAntesPorUnTercero : Bool := false
  /-- Es susceptible de nueva utilización para sus fines específicos. -/
  susceptibleDeNuevaUtilizacionParaSusFinesEspecificos : Bool := false
  /-- [LIVA 136.Uno.1.º.a)] Es material de recuperación. -/
  esMaterialDeRecuperacion : Bool := false
  /-- [LIVA 136.Uno.1.º.a)] Es envase o embalaje. -/
  esEnvaseOEmbalaje : Bool := false
  /-- [LIVA 136.Uno.1.º.a)] Es oro, platino o piedra preciosa. -/
  esOroPlatinoOPiedraPreciosa : Bool := false
  /-- [LIVA 136.Uno.1.º.b)] Ha sido utilizado por el propio transmitente o por su cuenta. -/
  utilizadoPorElPropioTransmitenteOSuCuenta : Bool := false
  /-- [LIVA 136.Uno.1.º.b)] Ha sido transformado por el propio transmitente o por su cuenta. -/
  transformadoPorElPropioTransmitenteOSuCuenta : Bool := false
  /-- [LIVA 136.Uno.1.º.b)] Ha sido renovado por el propio transmitente o por su cuenta. -/
  renovadoPorElPropioTransmitenteOSuCuenta : Bool := false
  /-- [LIVA 136.Uno.1.º.b)] El coste de la renovación excede del precio de adquisición del bien. -/
  costeDeLaRenovacionExcedeElPrecioDeAdquisicion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.1.º.b)] Se consideran de renovación las operaciones que tengan por finalidad el
mantenimiento de las características originales de los bienes cuando su coste exceda del precio de
adquisición. -/
def BienUsado.esRenovacion (b : BienUsado) : Bool :=
  b.renovadoPorElPropioTransmitenteOSuCuenta && b.costeDeLaRenovacionExcedeElPrecioDeAdquisicion

/-- [LIVA 136.Uno.1.º] Concepto de bien usado, con las exclusiones de las letras a) —materiales de
recuperación, envases, embalajes, oro, platino y piedras preciosas— y b) —bienes utilizados,
transformados o renovados por el propio sujeto pasivo transmitente o por su cuenta—. -/
def BienUsado.esBienUsado (b : BienUsado) : Bool :=
  b.muebleCorporal && b.susceptibleDeUsoDuradero && b.utilizadoAntesPorUnTercero &&
    b.susceptibleDeNuevaUtilizacionParaSusFinesEspecificos &&
    !(b.esMaterialDeRecuperacion || b.esEnvaseOEmbalaje || b.esOroPlatinoOPiedraPreciosa) &&
    !(b.utilizadoPorElPropioTransmitenteOSuCuenta ||
      b.transformadoPorElPropioTransmitenteOSuCuenta || b.esRenovacion)

/-- [LIVA 136.Uno.1.º] Predicado de bien usado. -/
def EsBienUsado (b : BienUsado) : Prop := b.esBienUsado = true

instance : DecidablePred EsBienUsado :=
  fun b => inferInstanceAs (Decidable (b.esBienUsado = true))

/-- Un turismo de segunda mano es un bien usado. -/
example :
    EsBienUsado
      { muebleCorporal := true, susceptibleDeUsoDuradero := true, utilizadoAntesPorUnTercero := true
        susceptibleDeNuevaUtilizacionParaSusFinesEspecificos := true } := by decide

/-- [LIVA 136.Uno.1.º.a)] Un lingote de oro no es bien usado. -/
example :
    ¬ EsBienUsado
      { muebleCorporal := true, susceptibleDeUsoDuradero := true, utilizadoAntesPorUnTercero := true
        susceptibleDeNuevaUtilizacionParaSusFinesEspecificos := true
        esOroPlatinoOPiedraPreciosa := true } := by decide

/-- [LIVA 136.Uno.1.º.a)] Un envase reutilizable no es bien usado. -/
example :
    ¬ EsBienUsado
      { muebleCorporal := true, susceptibleDeUsoDuradero := true, utilizadoAntesPorUnTercero := true
        susceptibleDeNuevaUtilizacionParaSusFinesEspecificos := true, esEnvaseOEmbalaje := true } := by
  decide

/-- [LIVA 136.Uno.1.º.b)] Una renovación por el propio transmitente cuyo coste no excede del precio de
adquisición no se considera renovación y el bien sigue siendo usado. -/
theorem renovacionConCosteInferiorNoExcluyeElBienUsado :
    ({ muebleCorporal := true, susceptibleDeUsoDuradero := true, utilizadoAntesPorUnTercero := true
       susceptibleDeNuevaUtilizacionParaSusFinesEspecificos := true
       renovadoPorElPropioTransmitenteOSuCuenta := true
       costeDeLaRenovacionExcedeElPrecioDeAdquisicion := false } : BienUsado).esBienUsado = true := by
  decide

/-- [LIVA 136.Uno.1.º.b)] La misma renovación con coste superior al precio de adquisición excluye el
bien del concepto de bien usado. -/
theorem renovacionConCosteSuperiorExcluyeElBienUsado :
    ({ muebleCorporal := true, susceptibleDeUsoDuradero := true, utilizadoAntesPorUnTercero := true
       susceptibleDeNuevaUtilizacionParaSusFinesEspecificos := true
       renovadoPorElPropioTransmitenteOSuCuenta := true
       costeDeLaRenovacionExcedeElPrecioDeAdquisicion := true } : BienUsado).esBienUsado = false := by
  decide

/-- [LIVA 136.Uno.1.º.b)] Un bien utilizado por el propio transmitente queda fuera aunque su coste de
mantenimiento sea nulo: la exclusión de la utilización no depende del coste. -/
theorem utilizadoPorElTransmitenteExcluyeAunqueNoSeaRenovacion :
    ({ muebleCorporal := true, susceptibleDeUsoDuradero := true, utilizadoAntesPorUnTercero := true
       susceptibleDeNuevaUtilizacionParaSusFinesEspecificos := true
       utilizadoPorElPropioTransmitenteOSuCuenta := true
       costeDeLaRenovacionExcedeElPrecioDeAdquisicion := false } : BienUsado).esBienUsado = false := by
  decide

/-- [LIVA 136.Uno.2.º] Las siete letras de los objetos de arte. -/
inductive ClaseDeObjetoDeArte where
  /-- Letra a): cuadros, «collages» y cuadros de pequeño tamaño similares, pinturas y dibujos. -/
  | cuadroCollagePinturaODibujo
  /-- Letra b): grabados, estampas y litografías originales de tirada limitada. -/
  | grabadoEstampaOLitografia
  /-- Letra c), primer supuesto: esculturas originales y estatuas. -/
  | esculturaOriginal
  /-- Letra c), segundo supuesto: vaciados de esculturas. -/
  | vaciadoDeEscultura
  /-- Letra d): tapicerías y textiles murales. -/
  | tapiceriaOTextilMural
  /-- Letra e): ejemplares únicos de cerámica. -/
  | ceramica
  /-- Letra f): esmaltes sobre cobre. -/
  | esmalteSobreCobre
  /-- Letra g): fotografías. -/
  | fotografia
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.2.º] Datos de un bien mueble para comprobar si es objeto de arte por alguna de las
siete letras. Los requisitos que el precepto no impone a una letra quedan como datos libres. -/
structure ObjetoDeArte where
  /-- Letra del número 2.º por la que se examina el bien. -/
  clase : ClaseDeObjetoDeArte := .cuadroCollagePinturaODibujo
  /-- Realizado totalmente a mano por el artista (letras a), c), e) y f)). -/
  realizadoTotalmenteAManoPorElArtista : Bool := false
  /-- [LIVA 136.Uno.2.º.a)] Es plano de arquitectura o ingeniería o dibujo industrial, comercial,
  topográfico o similar. -/
  esPlanoDeArquitecturaOIngenieriaODibujoIndustrialComercialTopograficoOSimilar : Bool := false
  /-- [LIVA 136.Uno.2.º.a)] Es artículo manufacturado decorado a mano o lienzo pintado para decorados
  de teatro, fondos de estudio o usos análogos. -/
  esArticuloManufacturadoDecoradoAManoOLienzoPintadoParaDecoradoOFondosDeEstudio : Bool := false
  /-- Número de ejemplares de la tirada (letras b), c), d), e), f) y g)). -/
  numeroDeEjemplaresDeLaTirada : Nat := 1
  /-- [LIVA 136.Uno.2.º.b)] Procede directamente de una o varias planchas totalmente ejecutadas a mano
  por el artista. -/
  procedeDePlanchasEjecutadasTotalmenteAManoPorElArtista : Bool := false
  /-- [LIVA 136.Uno.2.º.c)] La tirada está controlada por el artista o sus derechohabientes. -/
  controladaPorElArtistaOSusDerechohabientes : Bool := false
  /-- [LIVA 136.Uno.2.º.d)] Tejido a mano sobre la base de cartones originales realizados por
  artistas. -/
  tejidoAManoSobreCartonesOriginalesDeArtistas : Bool := false
  /-- [LIVA 136.Uno.2.º.e)] y g) Firmado por el artista. -/
  firmadoPorElArtista : Bool := false
  /-- [LIVA 136.Uno.2.º.f)] Aparece la firma del artista o del taller. -/
  firmadoPorElArtistaODelTaller : Bool := false
  /-- [LIVA 136.Uno.2.º.f)] Es artículo de bisutería, orfebrería o joyería. -/
  esBisuteriaOrfebreriaOJoyeria : Bool := false
  /-- [LIVA 136.Uno.2.º.g)] Revelada e impresa por el autor o bajo su control. -/
  reveladaEImpresaPorElAutorOBajoSuControl : Bool := false
  /-- [LIVA 136.Uno.2.º.f)] y g) Numerada. -/
  numerada : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.2.º] Concepto de objeto de arte letra por letra: cuadros y dibujos a mano sin planos
ni manufacturas decoradas (a); grabados de tirada limitada a 200 ejemplares de planchas a mano (b);
esculturas realizadas totalmente por el artista y vaciados de tirada limitada a ocho ejemplares
controlada (c); tapicerías y textiles murales tejidos a mano sobre cartones originales con un máximo de
ocho ejemplares (d); ejemplares únicos de cerámica firmados por el artista (e); esmaltes sobre cobre a
mano, numerados, de ocho ejemplares como máximo, con firma y sin bisutería, orfebrería ni joyería (f);
y fotografías del artista reveladas e impresas por él o bajo su control, firmadas y numeradas, con
límite de treinta ejemplares (g). -/
def ObjetoDeArte.cumple (o : ObjetoDeArte) : Bool :=
  match o.clase with
  | .cuadroCollagePinturaODibujo =>
      o.realizadoTotalmenteAManoPorElArtista &&
        !o.esPlanoDeArquitecturaOIngenieriaODibujoIndustrialComercialTopograficoOSimilar &&
        !o.esArticuloManufacturadoDecoradoAManoOLienzoPintadoParaDecoradoOFondosDeEstudio
  | .grabadoEstampaOLitografia =>
      o.procedeDePlanchasEjecutadasTotalmenteAManoPorElArtista &&
        decide (o.numeroDeEjemplaresDeLaTirada ≤ 200)
  | .esculturaOriginal => o.realizadoTotalmenteAManoPorElArtista
  | .vaciadoDeEscultura =>
      o.controladaPorElArtistaOSusDerechohabientes &&
        decide (o.numeroDeEjemplaresDeLaTirada ≤ 8)
  | .tapiceriaOTextilMural =>
      o.tejidoAManoSobreCartonesOriginalesDeArtistas &&
        decide (o.numeroDeEjemplaresDeLaTirada ≤ 8)
  | .ceramica =>
      o.realizadoTotalmenteAManoPorElArtista && o.firmadoPorElArtista &&
        decide (o.numeroDeEjemplaresDeLaTirada = 1)
  | .esmalteSobreCobre =>
      o.realizadoTotalmenteAManoPorElArtista && o.numerada && o.firmadoPorElArtistaODelTaller &&
        decide (o.numeroDeEjemplaresDeLaTirada ≤ 8) && !o.esBisuteriaOrfebreriaOJoyeria
  | .fotografia =>
      o.firmadoPorElArtista && o.numerada && o.reveladaEImpresaPorElAutorOBajoSuControl &&
        decide (o.numeroDeEjemplaresDeLaTirada ≤ 30)

/-- [LIVA 136.Uno.2.º] Predicado de objeto de arte. -/
def EsObjetoDeArte (o : ObjetoDeArte) : Prop := o.cumple = true

instance : DecidablePred EsObjetoDeArte :=
  fun o => inferInstanceAs (Decidable (o.cumple = true))

/-- [LIVA 136.Uno.2.º.a)] Un cuadro pintado a mano por el artista es objeto de arte. -/
example : EsObjetoDeArte { realizadoTotalmenteAManoPorElArtista := true } := by decide

/-- [LIVA 136.Uno.2.º.a)] Un plano de arquitectura no es objeto de arte. -/
example :
    ¬ EsObjetoDeArte
      { realizadoTotalmenteAManoPorElArtista := true
        esPlanoDeArquitecturaOIngenieriaODibujoIndustrialComercialTopograficoOSimilar := true } := by
  decide

/-- [LIVA 136.Uno.2.º.b)] Un grabado de 200 ejemplares procedente de planchas ejecutadas a mano es
objeto de arte; con 201 ejemplares ya no lo es. -/
example :
    EsObjetoDeArte
      { clase := .grabadoEstampaOLitografia
        procedeDePlanchasEjecutadasTotalmenteAManoPorElArtista := true
        numeroDeEjemplaresDeLaTirada := 200 } := by decide

example :
    ¬ EsObjetoDeArte
      { clase := .grabadoEstampaOLitografia
        procedeDePlanchasEjecutadasTotalmenteAManoPorElArtista := true
        numeroDeEjemplaresDeLaTirada := 201 } := by decide

/-- [LIVA 136.Uno.2.º.c)] Un vaciado de nueve ejemplares no es objeto de arte. -/
example :
    ¬ EsObjetoDeArte
      { clase := .vaciadoDeEscultura, controladaPorElArtistaOSusDerechohabientes := true
        numeroDeEjemplaresDeLaTirada := 9 } := by decide

/-- [LIVA 136.Uno.2.º.d)] Un textil mural de ocho ejemplares tejido a mano sobre cartones originales es
objeto de arte. -/
example :
    EsObjetoDeArte
      { clase := .tapiceriaOTextilMural, tejidoAManoSobreCartonesOriginalesDeArtistas := true
        numeroDeEjemplaresDeLaTirada := 8 } := by decide

/-- [LIVA 136.Uno.2.º.e)] La cerámica exige ejemplar único firmado por el artista. -/
example :
    EsObjetoDeArte
      { clase := .ceramica, realizadoTotalmenteAManoPorElArtista := true
        firmadoPorElArtista := true, numeroDeEjemplaresDeLaTirada := 1 } := by decide

example :
    ¬ EsObjetoDeArte
      { clase := .ceramica, realizadoTotalmenteAManoPorElArtista := true
        firmadoPorElArtista := true, numeroDeEjemplaresDeLaTirada := 2 } := by decide

/-- [LIVA 136.Uno.2.º.f)] Un esmalte sobre cobre de ocho ejemplares numerados y firmados por el taller
es objeto de arte; si es joyería, no. -/
example :
    EsObjetoDeArte
      { clase := .esmalteSobreCobre, realizadoTotalmenteAManoPorElArtista := true, numerada := true
        firmadoPorElArtistaODelTaller := true, numeroDeEjemplaresDeLaTirada := 8 } := by decide

example :
    ¬ EsObjetoDeArte
      { clase := .esmalteSobreCobre, realizadoTotalmenteAManoPorElArtista := true, numerada := true
        firmadoPorElArtistaODelTaller := true, numeroDeEjemplaresDeLaTirada := 8
        esBisuteriaOrfebreriaOJoyeria := true } := by decide

/-- [LIVA 136.Uno.2.º.g)] Una fotografía firmada, numerada y revelada por el autor es objeto de arte
hasta treinta ejemplares. -/
example :
    EsObjetoDeArte
      { clase := .fotografia, firmadoPorElArtista := true, numerada := true
        reveladaEImpresaPorElAutorOBajoSuControl := true, numeroDeEjemplaresDeLaTirada := 30 } := by
  decide

/-- [LIVA 136.Uno.2.º] El límite de ejemplares de los grabados es más alto que el de los vaciados: un
grabado de cincuenta ejemplares es objeto de arte y un vaciado de cincuenta, no. -/
theorem elLimiteDeLosGrabadosEsMayorQueElDeLosVaciados :
    ({ clase := .grabadoEstampaOLitografia
       procedeDePlanchasEjecutadasTotalmenteAManoPorElArtista := true
       numeroDeEjemplaresDeLaTirada := 50 } : ObjetoDeArte).cumple = true ∧
      ({ clase := .vaciadoDeEscultura, controladaPorElArtistaOSusDerechohabientes := true
         numeroDeEjemplaresDeLaTirada := 50 } : ObjetoDeArte).cumple = false := by
  decide

/-- [LIVA 136.Uno.3.º] Las dos letras de los objetos de colección. -/
inductive ClaseDeObjetoDeColeccion where
  /-- Letra a): sellos de correos, timbres fiscales, marcas postales, sobres primer día y análogos. -/
  | sellosTimbresMarcasPostalesYSobresPrimerDia
  /-- Letra b): colecciones y especímenes para colecciones. -/
  | coleccionesYEspecimenes
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.3.º] Datos de un bien para comprobar si es objeto de colección. -/
structure ObjetoDeColeccion where
  /-- Letra del número 3.º por la que se examina el bien. -/
  clase : ClaseDeObjetoDeColeccion := .sellosTimbresMarcasPostalesYSobresPrimerDia
  /-- [LIVA 136.Uno.3.º.a)] Está obliterado o sin obliterar. -/
  obliteradoOSinObliterar : Bool := true
  /-- [LIVA 136.Uno.3.º.a)] Tiene o ha de tener curso legal. -/
  tieneOHaDeTenerCursoLegal : Bool := false
  /-- [LIVA 136.Uno.3.º.b)] Es colección o espécimen de zoología, botánica, mineralogía o anatomía. -/
  esColeccionOEspecimenDeZoologiaBotanicaMineralogiaOAnatomia : Bool := false
  /-- [LIVA 136.Uno.3.º.b)] Tiene interés histórico, arqueológico, paleontológico, etnográfico o
  numismático. -/
  interesHistoricoArqueologicoPaleontologicoEtnograficoONumismatico : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.3.º] Concepto de objeto de colección: los sellos y análogos que no tengan ni hayan de
tener curso legal (letra a) y las colecciones y especímenes de zoología, botánica, mineralogía o
anatomía o con interés histórico, arqueológico, paleontológico, etnográfico o numismático (letra b). -/
def ObjetoDeColeccion.cumple (o : ObjetoDeColeccion) : Bool :=
  match o.clase with
  | .sellosTimbresMarcasPostalesYSobresPrimerDia => !o.tieneOHaDeTenerCursoLegal
  | .coleccionesYEspecimenes =>
      o.esColeccionOEspecimenDeZoologiaBotanicaMineralogiaOAnatomia ||
        o.interesHistoricoArqueologicoPaleontologicoEtnograficoONumismatico

/-- [LIVA 136.Uno.3.º] Predicado de objeto de colección. -/
def EsObjetoDeColeccion (o : ObjetoDeColeccion) : Prop := o.cumple = true

instance : DecidablePred EsObjetoDeColeccion :=
  fun o => inferInstanceAs (Decidable (o.cumple = true))

/-- [LIVA 136.Uno.3.º.a)] Un sello sin curso legal es objeto de colección. -/
example : EsObjetoDeColeccion {} := by decide

/-- [LIVA 136.Uno.3.º.a)] Un sello de curso legal no es objeto de colección. -/
example : ¬ EsObjetoDeColeccion { tieneOHaDeTenerCursoLegal := true } := by decide

/-- [LIVA 136.Uno.3.º.b)] Una colección de mineralogía es objeto de colección y una colección sin
interés ni materia del precepto, no. -/
theorem coleccionesBastanLaMateriaOElInteres :
    ({ clase := .coleccionesYEspecimenes
       esColeccionOEspecimenDeZoologiaBotanicaMineralogiaOAnatomia := true } :
        ObjetoDeColeccion).cumple = true ∧
      ({ clase := .coleccionesYEspecimenes, interesHistoricoArqueologicoPaleontologicoEtnograficoONumismatico
          := true } : ObjetoDeColeccion).cumple = true ∧
      ({ clase := .coleccionesYEspecimenes } : ObjetoDeColeccion).cumple = false := by
  decide

/-- [LIVA 136.Uno.4.º] Datos de un bien para comprobar si es antigüedad. -/
structure Antiguedad where
  /-- Años de antigüedad del objeto. -/
  aniosDeAntiguedad : Nat := 0
  /-- Es objeto de arte o de colección, que el número 4.º excluye. -/
  esObjetoDeArteODeColeccion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.4.º] Antigüedades: los objetos que tengan más de cien años de antigüedad y no sean
objetos de arte o de colección. -/
def Antiguedad.cumple (a : Antiguedad) : Bool :=
  decide (100 < a.aniosDeAntiguedad) && !a.esObjetoDeArteODeColeccion

/-- [LIVA 136.Uno.4.º] Predicado de antigüedad. -/
def EsAntiguedad (a : Antiguedad) : Prop := a.cumple = true

instance : DecidablePred EsAntiguedad :=
  fun a => inferInstanceAs (Decidable (a.cumple = true))

example : EsAntiguedad { aniosDeAntiguedad := 101 } := by decide
example : ¬ EsAntiguedad { aniosDeAntiguedad := 100 } := by decide

/-- [LIVA 136.Uno.4.º] El umbral es «más de cien años»: a los cien años justos el objeto no es
antigüedad y a los ciento uno sí. -/
theorem elUmbralDeLaAntiguedadEsMasDeCienAnios :
    ({ aniosDeAntiguedad := 100 } : Antiguedad).cumple = false ∧
      ({ aniosDeAntiguedad := 101 } : Antiguedad).cumple = true := by
  decide

/-- [LIVA 136.Uno.5.º] Datos de un empresario para comprobar si es revendedor de bienes. -/
structure Revendedor where
  /-- El sujeto es empresario o profesional. -/
  esEmpresarioOProfesional : Bool := true
  /-- Realiza con carácter habitual entregas de los bienes de los números anteriores. -/
  entregaConCaracterHabitualLosBienesDel136 : Bool := false
  /-- Los adquirió o importó para su posterior reventa. -/
  losAdquirioOImportoParaSuPosteriorReventa : Bool := false
  /-- Es organizador de ventas en subasta pública de esos bienes. -/
  esOrganizadorDeVentasEnSubastaPublica : Bool := false
  /-- Actúa en nombre propio en virtud de un contrato de comisión de venta. -/
  actuaEnNombrePropioEnVirtudDeContratoDeComisionDeVenta : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 136.Uno.5.º] Revendedor de bienes: el empresario que realice con carácter habitual entregas
de los bienes de los números anteriores adquiridos o importados para su posterior reventa; también el
organizador de ventas en subasta pública que actúe en nombre propio en virtud de un contrato de comisión
de venta. -/
def Revendedor.esRevendedorDeBienes (r : Revendedor) : Bool :=
  r.esEmpresarioOProfesional &&
    ((r.entregaConCaracterHabitualLosBienesDel136 && r.losAdquirioOImportoParaSuPosteriorReventa) ||
      (r.esOrganizadorDeVentasEnSubastaPublica &&
        r.actuaEnNombrePropioEnVirtudDeContratoDeComisionDeVenta))

/-- [LIVA 136.Uno.5.º] Predicado de revendedor de bienes. -/
def EsRevendedorDeBienes (r : Revendedor) : Prop := r.esRevendedorDeBienes = true

instance : DecidablePred EsRevendedorDeBienes :=
  fun r => inferInstanceAs (Decidable (r.esRevendedorDeBienes = true))

example :
    EsRevendedorDeBienes
      { entregaConCaracterHabitualLosBienesDel136 := true
        losAdquirioOImportoParaSuPosteriorReventa := true } := by decide

example : EsRevendedorDeBienes
    { esEmpresarioOProfesional := true, esOrganizadorDeVentasEnSubastaPublica := true
      actuaEnNombrePropioEnVirtudDeContratoDeComisionDeVenta := true } := by decide

/-- [LIVA 136.Uno.5.º] El organizador de subastas que no actúa en nombre propio no es revendedor, y el
empresario que revende bienes que no adquirió para revender tampoco. -/
theorem sinNombrePropioOSinAdquisicionParaReventaNoHayRevendedor :
    ({ esOrganizadorDeVentasEnSubastaPublica := true } : Revendedor).esRevendedorDeBienes = false ∧
      ({ entregaConCaracterHabitualLosBienesDel136 := true } : Revendedor).esRevendedorDeBienes
        = false := by
  decide

/-- [LIVA 136.Dos] En ningún caso se aplica el REBU al oro de inversión definido en el art. 140. -/
def excluidaPorSerOroDeInversion (esOroDeInversionDel140 : Bool) : Bool := !esOroDeInversionDel140

example : excluidaPorSerOroDeInversion true = false := by decide
example : excluidaPorSerOroDeInversion false = true := by decide

/-! ### Artículo 135. Ámbito del régimen especial -/

/-- [LIVA 135.Uno.1.º] Procedencia del bien adquirido por el revendedor. -/
inductive ProcedenciaDelBien where
  /-- [LIVA 135.Uno.1.º.a)] Una persona que no tenga la condición de empresario o profesional. -/
  | dePersonaQueNoEsEmpresarioNiProfesional
  /-- [LIVA 135.Uno.1.º.b)] Un empresario o profesional que se beneficie del régimen de franquicia del
  Impuesto en el Estado miembro de inicio de la expedición o transporte del bien, siempre que dicho bien
  tuviera para él la consideración de bien de inversión. -/
  | deEmpresarioEnFranquiciaConBienDeInversion
  /-- [LIVA 135.Uno.1.º.c)] Un empresario o profesional en virtud de una entrega exenta del Impuesto por
  aplicación del art. 20, apartado uno, números 24.º o 25.º. -/
  | deEmpresarioPorEntregaExentaDeLosNumeros24O25
  /-- [LIVA 135.Uno.1.º.d)] Otro sujeto pasivo revendedor que haya aplicado a su entrega el régimen
  especial de los bienes usados, objetos de arte, antigüedades y objetos de colección. -/
  | deOtroRevendedorQueAplicoElREBU
  /-- [LIVA 135.Uno.2.º] Objetos de arte, antigüedades u objetos de colección importados por el propio
  sujeto pasivo revendedor. -/
  | deImportacionPorElPropioRevendedor
  /-- [LIVA 135.Uno.3.º] Objetos de arte adquiridos a empresarios o profesionales en virtud de operaciones
  a las que haya sido de aplicación el tipo reducido del art. 91, apartado uno, números 4 y 5. -/
  | deEmpresarioConTipoReducidoDel91Uno4o5
  /-- [LIVA 135.Uno] Procedencia no comprendida en ninguno de los tres números del apartado uno. -/
  | deOtraProcedencia
  deriving Repr, DecidableEq

/-- [LIVA 135.Uno] El apartado uno enumera las entregas por la clase del bien adquirido: las cuatro
letras del número 1.º alcanzan a las cuatro clases del art. 136, el número 2.º solo a los objetos de
arte, antigüedades y objetos de colección importados, y el número 3.º solo a los objetos de arte. -/
def ProcedenciaDelBien.admiteLaClase (p : ProcedenciaDelBien) (clase : ClaseDeBien) : Bool :=
  match p with
  | .dePersonaQueNoEsEmpresarioNiProfesional
  | .deEmpresarioEnFranquiciaConBienDeInversion
  | .deEmpresarioPorEntregaExentaDeLosNumeros24O25
  | .deOtroRevendedorQueAplicoElREBU => clase.comprendidaEnEl136
  | .deImportacionPorElPropioRevendedor =>
      match clase with
      | .objetoDeArte => true
      | .antiguedad => true
      | .objetoDeColeccion => true
      | _ => false
  | .deEmpresarioConTipoReducidoDel91Uno4o5 =>
      match clase with
      | .objetoDeArte => true
      | _ => false
  | .deOtraProcedencia => false

example :
    ProcedenciaDelBien.deImportacionPorElPropioRevendedor.admiteLaClase .antiguedad = true := by
  decide
example :
    ProcedenciaDelBien.deImportacionPorElPropioRevendedor.admiteLaClase .bienUsado = false := by
  decide
example :
    ProcedenciaDelBien.deEmpresarioConTipoReducidoDel91Uno4o5.admiteLaClase .objetoDeArte = true := by
  decide
example :
    ProcedenciaDelBien.deEmpresarioConTipoReducidoDel91Uno4o5.admiteLaClase .antiguedad = false := by
  decide
example :
    ProcedenciaDelBien.dePersonaQueNoEsEmpresarioNiProfesional.admiteLaClase .bienUsado = true := by
  decide
example : ProcedenciaDelBien.deOtraProcedencia.admiteLaClase .objetoDeArte = false := by decide

/-- [LIVA 135.Uno.2.º] Un bien usado importado por el propio revendedor no entra en el REBU: el número
2.º solo alcanza a objetos de arte, antigüedades y objetos de colección. -/
theorem elBienUsadoImportadoNoEntraEnElREBU :
    ProcedenciaDelBien.deImportacionPorElPropioRevendedor.admiteLaClase .bienUsado = false := by
  decide

/-- [LIVA 135.Uno.3.º] El número 3.º solo alcanza a los objetos de arte: un objeto de colección
adquirido con el tipo reducido del art. 91.Uno.4 y 5 no entra en el REBU. -/
theorem elObjetoDeColeccionConTipoReducidoNoEntraEnElREBU :
    ProcedenciaDelBien.deEmpresarioConTipoReducidoDel91Uno4o5.admiteLaClase .objetoDeColeccion
      = false := by
  decide

/-- [LIVA 135.Uno] Datos de una entrega de bienes de un sujeto pasivo revendedor. -/
structure EntregaDelRevendedor where
  /-- Clase del bien entregado (art. 136.Uno). -/
  clase : ClaseDeBien := .bienUsado
  /-- Procedencia del bien (art. 135.Uno). -/
  procedencia : ProcedenciaDelBien := .dePersonaQueNoEsEmpresarioNiProfesional
  /-- [LIVA 136.Dos] El bien es oro de inversión del art. 140. -/
  esOroDeInversionDel140 : Bool := false
  /-- [LIVA 135.Tres] El bien es un medio de transporte nuevo del art. 13, número 2.º. -/
  esMedioDeTransporteNuevoDel13Numero2 : Bool := false
  /-- [LIVA 135.Tres] La entrega se realiza en las condiciones del art. 25, apartados uno, dos y tres. -/
  entregaEnLasCondicionesDelArt25UnoDosYTres : Bool := false
  /-- [LIVA 135.Dos] El revendedor opta por aplicar a esta operación el régimen general del Impuesto. -/
  optaPorElRegimenGeneral : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 135.Uno] Extensión del régimen especial a la entrega concreta, con la exclusión del oro de
inversión del art. 136.Dos y la de los medios de transporte nuevos del art. 135.Tres. -/
def EntregaDelRevendedor.comprendidaEnElRegimenEspecial (e : EntregaDelRevendedor) : Bool :=
  e.procedencia.admiteLaClase e.clase && !e.esOroDeInversionDel140 &&
    !(e.esMedioDeTransporteNuevoDel13Numero2 && e.entregaEnLasCondicionesDelArt25UnoDosYTres)

/-- [LIVA 135.Dos] y [LIVA 135.Tres] Predicado de entrega comprendida en el REBU. -/
def EsEntregaComprendidaEnElREBU (e : EntregaDelRevendedor) : Prop :=
  e.comprendidaEnElRegimenEspecial = true

instance : DecidablePred EsEntregaComprendidaEnElREBU :=
  fun e => inferInstanceAs (Decidable (e.comprendidaEnElRegimenEspecial = true))

/-- Régimen que se aplica finalmente a la entrega. -/
inductive RegimenAplicable where
  /-- La entrega no está comprendida en el REBU: no hay opción que ejercer. -/
  | ninguno
  /-- [LIVA 135.Dos] Régimen general del Impuesto. -/
  | general
  /-- [LIVA 135.Uno] Régimen especial de los bienes usados, objetos de arte, antigüedades y objetos de
  colección. -/
  | especial
  deriving Repr, DecidableEq

/-- [LIVA 135.Dos] Regla de aplicación: si la entrega está comprendida en el apartado uno, el revendedor
elige entre el régimen especial y el general operación por operación; si no lo está, no hay régimen
especial que aplicar. -/
def EntregaDelRevendedor.regimenAplicable (e : EntregaDelRevendedor) : RegimenAplicable :=
  if e.comprendidaEnElRegimenEspecial then
    if e.optaPorElRegimenGeneral then .general else .especial
  else .ninguno

example :
    ({ procedencia := .deOtroRevendedorQueAplicoElREBU } : EntregaDelRevendedor).regimenAplicable
      = .especial := by decide
example :
    ({ procedencia := .deOtroRevendedorQueAplicoElREBU, optaPorElRegimenGeneral := true } :
        EntregaDelRevendedor).regimenAplicable = .general := by decide
example :
    ({ procedencia := .deOtraProcedencia } : EntregaDelRevendedor).regimenAplicable
      = .ninguno := by decide

/-- [LIVA 135.Uno] La entrega comprendida sin optar por el régimen general se somete al régimen
especial. -/
theorem regimenEspecialPorDefecto (e : EntregaDelRevendedor)
    (h : e.comprendidaEnElRegimenEspecial = true) (ho : e.optaPorElRegimenGeneral = false) :
    e.regimenAplicable = .especial := by
  unfold EntregaDelRevendedor.regimenAplicable
  rw [ite_eq_left h, ite_eq_right (by rw [ho]; simp)]

/-- [LIVA 135.Dos] La opción por el régimen general se ejerce operación por operación y cambia el
régimen de esa entrega, sin exigir comunicación previa en el texto. -/
theorem opcionPorElRegimenGeneralOperacionPorOperacion (e : EntregaDelRevendedor)
    (h : e.comprendidaEnElRegimenEspecial = true) (ho : e.optaPorElRegimenGeneral = true) :
    e.regimenAplicable = .general := by
  unfold EntregaDelRevendedor.regimenAplicable
  rw [ite_eq_left h, ite_eq_left ho]

/-- [LIVA 136.Dos] Ninguna entrega de oro de inversión del art. 140 se somete al REBU, y por tanto en
ella no hay opción por el régimen general al amparo del art. 135.Dos. -/
theorem elOroDeInversionNuncaSeSometeAlREBU (e : EntregaDelRevendedor)
    (h : e.esOroDeInversionDel140 = true) : e.regimenAplicable = .ninguno := by
  have hc : e.comprendidaEnElRegimenEspecial = false := by
    unfold EntregaDelRevendedor.comprendidaEnElRegimenEspecial
    rw [h]
    simp
  unfold EntregaDelRevendedor.regimenAplicable
  rw [ite_eq_right (by rw [hc]; simp)]

/-- [LIVA 135.Tres] Los medios de transporte nuevos del art. 13, número 2.º entregados en las
condiciones del art. 25, apartados uno, dos y tres quedan fuera del régimen especial. -/
theorem losMediosDeTransporteNuevosDelArt25QuedanFuera :
    ({ esMedioDeTransporteNuevoDel13Numero2 := true
       entregaEnLasCondicionesDelArt25UnoDosYTres := true } :
        EntregaDelRevendedor).comprendidaEnElRegimenEspecial = false := by
  decide

/-- [LIVA 135.Tres] Un medio de transporte nuevo entregado fuera de las condiciones del art. 25 sí se
somete al régimen especial. -/
theorem elMedioDeTransporteNuevoFueraDelArt25SiEntra :
    ({ esMedioDeTransporteNuevoDel13Numero2 := true
       entregaEnLasCondicionesDelArt25UnoDosYTres := false } :
        EntregaDelRevendedor).comprendidaEnElRegimenEspecial = true := by
  decide

/-! ### Artículo 137. La base imponible -/

/-- [LIVA 137.Uno] Precio de venta: el importe total de la contraprestación de la transmisión,
determinada conforme a los arts. 78 y 79, más la cuota del Impuesto que grave la operación. -/
def precioDeVenta (contraprestacion : Centimos) (cuotaRepercutida : Centimos) : Centimos :=
  contraprestacion + cuotaRepercutida

/-- [LIVA 137.Uno] Precio de compra: el importe total de la contraprestación correspondiente a la
adquisición, determinado conforme a los arts. 78, 79 y 82, más el importe del Impuesto que, en su caso,
haya gravado la operación. -/
def precioDeCompra (contraprestacion : Centimos) (cuotaSoportada : Centimos) : Centimos :=
  contraprestacion + cuotaSoportada

/-- [LIVA 137.Uno] Precio de compra de objetos de arte, antigüedades u objetos de colección importados
por el revendedor: la base imponible de la importación del art. 83 más la cuota del Impuesto que grave
la importación. -/
def precioDeCompraDeBienImportado (baseDeLaImportacion cuotaDeLaImportacion : Centimos) : Centimos :=
  baseDeLaImportacion + cuotaDeLaImportacion

/-- [LIVA 137.Uno] Margen de beneficio de una operación: la diferencia entre el precio de venta y el
precio de compra del bien. -/
def margenDeBeneficio (precioVenta precioCompra : Centimos) : Centimos :=
  precioVenta - precioCompra

/-- [LIVA 137.Uno] Base imponible de cada operación: el margen de beneficio minorado en la cuota del
Impuesto correspondiente a dicho margen, es decir, `margen * 100 / (100 + tipo)` con el tipo en puntos
básicos (`2100` = 21 por 100). -/
def baseImponiblePorMargen (precioVenta precioCompra : Centimos) (tipo : PuntosBasicos) : Centimos :=
  (margenDeBeneficio precioVenta precioCompra * 10000) / (10000 + tipo)

/-- [LIVA 137.Uno] La base imponible nunca supera el margen de beneficio: la minoración de la cuota
solo puede reducirlo. -/
theorem baseImponiblePorMargen_le_margen (precioVenta precioCompra : Centimos)
    (tipo : PuntosBasicos) :
    baseImponiblePorMargen precioVenta precioCompra tipo
      ≤ margenDeBeneficio precioVenta precioCompra := by
  unfold baseImponiblePorMargen
  have h : (margenDeBeneficio precioVenta precioCompra * 10000) / (10000 + tipo)
      ≤ (margenDeBeneficio precioVenta precioCompra * 10000) / 10000 :=
    Nat.div_le_div_left (Nat.le_add_right 10000 tipo) (by decide : 0 < 10000)
  have h2 : (margenDeBeneficio precioVenta precioCompra * 10000) / 10000
      = margenDeBeneficio precioVenta precioCompra := by
    rw [Nat.mul_comm (margenDeBeneficio precioVenta precioCompra) 10000]
    exact Nat.mul_div_right _ (by decide : 0 < 10000)
  rw [h2] at h
  exact h

/-- Aritmética del margen del art. 137.Uno: la base `(margen * 100) / (100 + tipo)` más la cuota que
corresponde a esa base no supera el margen. -/
theorem aritmeticaDelMargen (margen tipo : Centimos) :
    (margen * 10000) / (10000 + tipo) + aplicarPB ((margen * 10000) / (10000 + tipo)) tipo ≤ margen := by
  have h1 : ((margen * 10000) / (10000 + tipo)) * (10000 + tipo) ≤ margen * 10000 :=
    Nat.div_mul_le_self (margen * 10000) (10000 + tipo)
  have h2 : aplicarPB ((margen * 10000) / (10000 + tipo)) tipo * 10000
      ≤ ((margen * 10000) / (10000 + tipo)) * tipo := by
    simpa [aplicarPB] using
      Nat.div_mul_le_self (((margen * 10000) / (10000 + tipo)) * tipo) 10000
  have h3 : (((margen * 10000) / (10000 + tipo)) +
        aplicarPB ((margen * 10000) / (10000 + tipo)) tipo) * 10000 ≤ margen * 10000 := by
    calc (((margen * 10000) / (10000 + tipo)) +
            aplicarPB ((margen * 10000) / (10000 + tipo)) tipo) * 10000
        = ((margen * 10000) / (10000 + tipo)) * 10000 +
            aplicarPB ((margen * 10000) / (10000 + tipo)) tipo * 10000 := Nat.add_mul _ _ _
      _ ≤ ((margen * 10000) / (10000 + tipo)) * 10000 +
            ((margen * 10000) / (10000 + tipo)) * tipo := Nat.add_le_add_left h2 _
      _ = ((margen * 10000) / (10000 + tipo)) * (10000 + tipo) := by rw [Nat.mul_add]
      _ ≤ margen * 10000 := h1
  exact Nat.le_of_mul_le_mul_right h3 (by decide : 0 < 10000)

/-- [LIVA 137.Uno] La base más la cuota que corresponde al margen no supera el margen de beneficio: la
suma de ambas reproduce el margen salvo el truncamiento al céntimo. -/
theorem baseImponiblePorMargen_masCuota_noSuperaElMargen (precioVenta precioCompra : Centimos)
    (tipo : PuntosBasicos) :
    baseImponiblePorMargen precioVenta precioCompra tipo +
        aplicarPB (baseImponiblePorMargen precioVenta precioCompra tipo) tipo
      ≤ margenDeBeneficio precioVenta precioCompra :=
  aritmeticaDelMargen (margenDeBeneficio precioVenta precioCompra) tipo

/-- [LIVA 137.Uno] Sin margen de beneficio no hay base imponible: si el precio de venta no supera el de
compra, la base es cero. -/
theorem baseImponiblePorMargen_sinMargen (precioVenta precioCompra : Centimos)
    (tipo : PuntosBasicos) (h : precioVenta ≤ precioCompra) :
    baseImponiblePorMargen precioVenta precioCompra tipo = 0 := by
  unfold baseImponiblePorMargen margenDeBeneficio
  rw [Nat.sub_eq_zero_of_le h]
  simp

/-- [LIVA 137.Uno] Un margen de 121 euros al 21 por 100 da una base de 100 euros exactos. -/
example : baseImponiblePorMargen (euros 121) 0 2100 = euros 100 := by decide

/-- [LIVA 137.Uno] Un margen de 100 euros al 21 por 100 da una base de 82 euros y 64 céntimos: la
minoración es la cuota del margen, no un 21 por 100 de descuento. -/
example : baseImponiblePorMargen (euros 100) 0 2100 = 8264 := by decide

/-- [LIVA 137.Uno] Si el precio de compra supera el de venta, la base imponible del régimen especial de
cada operación es cero. -/
example : baseImponiblePorMargen (euros 100) (euros 150) 2100 = 0 := by decide

/-- [LIVA 137.Uno] En el margen de 121 euros al 21 por 100 la base y su cuota suman exactamente el
margen: 100 euros de base y 21 de cuota. -/
theorem margenIgualABaseMasCuota :
    baseImponiblePorMargen (euros 121) 0 2100 + aplicarPB (baseImponiblePorMargen (euros 121) 0 2100) 2100
      = euros 121 := by decide

/-- [LIVA 137.Uno] El precio de venta incorpora la cuota repercutida y el precio de compra la cuota
soportada; el margen es la diferencia de ambos precios con impuestos incluidos. -/
theorem elMargenSeCalculaConImpuestosIncluidos :
    margenDeBeneficio (precioDeVenta (euros 1000) (euros 210)) (precioDeCompra (euros 800) (euros 168))
      = euros 242 := by decide

/-- [LIVA 137.Uno] En los bienes importados el precio de compra es la base de la importación más la
cuota de la importación: no entra el margen del importador anterior. -/
theorem elPrecioDeCompraDelImportadoEsLaBaseDeLaImportacion :
    margenDeBeneficio (precioDeVenta (euros 500) (euros 50))
        (precioDeCompraDeBienImportado (euros 400) (euros 40)) = euros 110 := by decide

/-! #### Artículo 137.Dos. Margen de beneficio global -/

/-- [LIVA 137.Dos.1.ª] Bienes que admiten la modalidad de margen de beneficio global. -/
inductive ClaseDeBienConMargenGlobal where
  /-- Letra a): sellos, efectos timbrados, billetes y monedas, de interés filatélico o numismático. -/
  | sellosEfectosTimbradosBilletesYMonedas
  /-- Letra b): discos, cintas magnéticas y otros soportes sonoros o de imagen. -/
  | discosCintasYSoportesSonorosODeImagen
  /-- Letra c): libros, revistas y otras publicaciones. -/
  | librosRevistasYPublicaciones
  /-- Bien distinto de los de las letras a), b) y c). -/
  | otrosBienes
  deriving Repr, DecidableEq

/-- [LIVA 137.Dos.1.ª] Los bienes de las letras a), b) y c): el margen global solo puede aplicarse a
ellos sin autorización de la Administración tributaria. -/
def ClaseDeBienConMargenGlobal.comprendidaEnLaRegla1 : ClaseDeBienConMargenGlobal → Bool
  | .otrosBienes => false
  | _ => true

/-- [LIVA 137.Dos.1.ª] Predicado de bien admisible en la modalidad de margen global. -/
def EsClaseConMargenGlobal (c : ClaseDeBienConMargenGlobal) : Prop := c.comprendidaEnLaRegla1 = true

instance : DecidablePred EsClaseConMargenGlobal :=
  fun c => inferInstanceAs (Decidable (c.comprendidaEnLaRegla1 = true))

example : EsClaseConMargenGlobal .librosRevistasYPublicaciones := by decide
example : ¬ EsClaseConMargenGlobal .otrosBienes := by decide

/-- [LIVA 137.Dos.1.ª] La Administración tributaria, previa solicitud del interesado, puede autorizar la
modalidad del margen global para bienes distintos de los de las letras a), b) y c). -/
def admiteMargenGlobal (clase : ClaseDeBienConMargenGlobal)
    (autorizacionParaOtrosBienes : Bool) : Bool :=
  clase.comprendidaEnLaRegla1 || autorizacionParaOtrosBienes

/-- [LIVA 137.Dos.1.ª] Un bien de la letra c) admite el margen global sin autorización; uno de los
«otros bienes» solo con autorización administrativa. -/
theorem laAutorizacionSoloHaceFaltaParaLosOtrosBienes :
    admiteMargenGlobal .librosRevistasYPublicaciones false = true ∧
      admiteMargenGlobal .otrosBienes false = false ∧
      admiteMargenGlobal .otrosBienes true = true := by
  decide

/-- [LIVA 137.Dos] Datos de un período de liquidación con la modalidad de margen de beneficio global. -/
structure PeriodoDeLiquidacion where
  /-- Precio de venta de todas las entregas de bienes del período. -/
  ventasDelPeriodo : Centimos := 0
  /-- Precio de compra de todas esas entregas. -/
  comprasDelPeriodo : Centimos := 0
  /-- [LIVA 137.Dos.3.ª] Margen negativo del período anterior, que se añade a las compras de este. -/
  margenNegativoPendienteDelPeriodoAnterior : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 137.Dos] Margen de beneficio global: la diferencia entre el precio de venta y el precio de
compra de todas las entregas de bienes efectuadas en el período de liquidación, con el margen negativo
del período anterior añadido a las compras. -/
def margenDeBeneficioGlobal (p : PeriodoDeLiquidacion) : Centimos :=
  p.ventasDelPeriodo - (p.comprasDelPeriodo + p.margenNegativoPendienteDelPeriodoAnterior)

/-- [LIVA 137.Dos] Base imponible por el margen de beneficio global del período, minorada en la cuota
del Impuesto correspondiente a dicho margen. -/
def baseImponibleGlobal (p : PeriodoDeLiquidacion) (tipo : PuntosBasicos) : Centimos :=
  (margenDeBeneficioGlobal p * 10000) / (10000 + tipo)

/-- [LIVA 137.Dos.3.ª] Si el margen de beneficio global de un período de liquidación es negativo, la
base imponible de dicho período es cero. -/
theorem margenGlobalNegativoDaBaseCero (p : PeriodoDeLiquidacion) (tipo : PuntosBasicos)
    (h : p.ventasDelPeriodo ≤ p.comprasDelPeriodo + p.margenNegativoPendienteDelPeriodoAnterior) :
    baseImponibleGlobal p tipo = 0 := by
  unfold baseImponibleGlobal margenDeBeneficioGlobal
  rw [Nat.sub_eq_zero_of_le h]
  simp

/-- [LIVA 137.Dos.3.ª] El margen negativo se añade al importe de las compras del período siguiente y por
tanto reduce su margen: 100 euros de pérdida en un período con 500 de ventas y 600 de compras dejan el
margen del siguiente, con 700 de ventas y 500 de compras, en 100 euros. -/
theorem elMargenNegativoSeArrastraAlPeriodoSiguiente :
    margenDeBeneficioGlobal
        { ventasDelPeriodo := euros 500, comprasDelPeriodo := euros 600 } = 0 ∧
      margenDeBeneficioGlobal
          { ventasDelPeriodo := euros 700, comprasDelPeriodo := euros 500
            margenNegativoPendienteDelPeriodoAnterior := euros 100 } = euros 100 := by
  decide

/-- [LIVA 137.Dos.4.ª] Diferencia entre el saldo final y el inicial de las existencias de un año. -/
structure AjusteDeExistencias where
  /-- Saldo inicial de las existencias del año. -/
  saldoInicial : Centimos := 0
  /-- Saldo final de las existencias del año. -/
  saldoFinal : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 137.Dos.4.ª] Si la diferencia es positiva, se añade al importe de las ventas del último
período. -/
def AjusteDeExistencias.sobreLasVentas (a : AjusteDeExistencias) : Centimos :=
  a.saldoFinal - a.saldoInicial

/-- [LIVA 137.Dos.4.ª] Si la diferencia es negativa, se añade al importe de las compras del mismo
período. -/
def AjusteDeExistencias.sobreLasCompras (a : AjusteDeExistencias) : Centimos :=
  a.saldoInicial - a.saldoFinal

example : ({ saldoInicial := euros 100, saldoFinal := euros 150 } : AjusteDeExistencias).sobreLasVentas
    = euros 50 := by decide
example : ({ saldoInicial := euros 150, saldoFinal := euros 100 } : AjusteDeExistencias).sobreLasCompras
    = euros 50 := by decide

/-- [LIVA 137.Dos.4.ª] La regularización anual de existencias añade la diferencia a las ventas o a las
compras, nunca a las dos a la vez. -/
theorem laRegularizacionSumaAVentasOaCompras (a : AjusteDeExistencias) :
    a.sobreLasVentas = 0 ∨ a.sobreLasCompras = 0 := by
  unfold AjusteDeExistencias.sobreLasVentas AjusteDeExistencias.sobreLasCompras
  by_cases h : a.saldoFinal ≤ a.saldoInicial
  · exact Or.inl (Nat.sub_eq_zero_of_le h)
  · exact Or.inr (Nat.sub_eq_zero_of_le (Nat.le_of_not_le h))

/-- [LIVA 137.Dos.5.ª] Entregas exentas de los arts. 21, 22, 23 o 24 realizadas en el período, con el
precio de compra de los bienes entregados y, si no se conoce, su valor de mercado en el momento de la
adquisición. -/
structure EntregasExentasDelPeriodo where
  /-- Importe total de las ventas del período. -/
  ventasTotalesDelPeriodo : Centimos := 0
  /-- Importe total de las compras del período. -/
  comprasTotalesDelPeriodo : Centimos := 0
  /-- Importe de las entregas exentas de los arts. 21 a 24. -/
  importeDeLasEntregasExentasDelPeriodo : Centimos := 0
  /-- ¿Se conoce el precio de compra de los bienes entregados exentos? -/
  precioDeCompraConocido : Bool := true
  /-- Precio de compra de los bienes entregados exentos. -/
  precioDeCompraDeLosBienesEntregadosExentos : Centimos := 0
  /-- Valor de mercado de esos bienes en el momento de su adquisición por el revendedor. -/
  valorDeMercadoEnElMomentoDeLaAdquisicion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 137.Dos.5.ª] Precio de compra que se descuenta de las compras del período: el precio de compra
conocido o, en su defecto, el valor de mercado en el momento de la adquisición. -/
def EntregasExentasDelPeriodo.precioDeCompraAComputar (e : EntregasExentasDelPeriodo) : Centimos :=
  if e.precioDeCompraConocido then e.precioDeCompraDeLosBienesEntregadosExentos
  else e.valorDeMercadoEnElMomentoDeLaAdquisicion

/-- [LIVA 137.Dos.5.ª] Con precio de compra conocido se computa ese precio. -/
theorem precioDeCompraAComputar_conocido (e : EntregasExentasDelPeriodo)
    (h : e.precioDeCompraConocido = true) :
    e.precioDeCompraAComputar = e.precioDeCompraDeLosBienesEntregadosExentos := by
  unfold EntregasExentasDelPeriodo.precioDeCompraAComputar
  rw [ite_eq_left h]

/-- [LIVA 137.Dos.5.ª] Sin precio de compra conocido se computa el valor de mercado en el momento de la
adquisición. -/
theorem precioDeCompraAComputar_desconocido (e : EntregasExentasDelPeriodo)
    (h : e.precioDeCompraConocido = false) :
    e.precioDeCompraAComputar = e.valorDeMercadoEnElMomentoDeLaAdquisicion := by
  unfold EntregasExentasDelPeriodo.precioDeCompraAComputar
  rw [ite_eq_right (by rw [h]; simp)]

/-- [LIVA 137.Dos.5.ª] El precio de compra de los bienes entregados exentos se disminuye del importe total
de las compras del período. -/
def EntregasExentasDelPeriodo.comprasComputables (e : EntregasExentasDelPeriodo) : Centimos :=
  e.comprasTotalesDelPeriodo - e.precioDeCompraAComputar

/-- [LIVA 137.Dos.5.ª] El importe de las entregas exentas no se computa entre las ventas del período. -/
def EntregasExentasDelPeriodo.ventasComputables (e : EntregasExentasDelPeriodo) : Centimos :=
  e.ventasTotalesDelPeriodo - e.importeDeLasEntregasExentasDelPeriodo

/-- [LIVA 137.Dos.5.ª] Una entrega exenta no altera el margen global: se descuenta de las ventas y su
precio de compra de las compras. -/
theorem laEntregaExentaNoAlteraElMargen :
    let e : EntregasExentasDelPeriodo :=
      { ventasTotalesDelPeriodo := euros 1000, comprasTotalesDelPeriodo := euros 800
        importeDeLasEntregasExentasDelPeriodo := euros 200
        precioDeCompraDeLosBienesEntregadosExentos := euros 180 }
    e.ventasComputables - e.comprasComputables = euros 180 := by
  decide

/-- [LIVA 137.Dos.6.ª] Inventario de existencias a la fecha de inicio o de cese en la modalidad de
margen global. -/
structure InventarioDeExistencias where
  /-- ¿Se conoce el precio de compra de los bienes inventariados? -/
  precioDeCompraConocido : Bool := true
  /-- Precio de compra de los bienes. -/
  precioDeCompra : Centimos := 0
  /-- Valor del bien en la fecha de su adquisición. -/
  valorDelBienEnLaFechaDeSuAdquisicion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 137.Dos.6.ª] Se consigna el precio de compra de los bienes o, en su defecto, el valor del bien
en la fecha de su adquisición. -/
def InventarioDeExistencias.valorAConsignar (i : InventarioDeExistencias) : Centimos :=
  if i.precioDeCompraConocido then i.precioDeCompra else i.valorDelBienEnLaFechaDeSuAdquisicion

example :
    ({ precioDeCompra := euros 300, valorDelBienEnLaFechaDeSuAdquisicion := euros 250 } :
        InventarioDeExistencias).valorAConsignar = euros 300 := by decide
example :
    ({ precioDeCompraConocido := false, precioDeCompra := euros 300
       valorDelBienEnLaFechaDeSuAdquisicion := euros 250 } :
        InventarioDeExistencias).valorAConsignar = euros 250 := by decide

/-- [LIVA 137.Dos.2.ª] Opción por la modalidad del margen de beneficio global: año de la opción, forma
reglamentaria y, en su caso, renuncia comunicada con su año. -/
structure OpcionDeMargenGlobal where
  /-- Año natural desde el que surte efectos la opción. -/
  anioDeLaOpcion : Nat := 0
  /-- Se ha renunciado a la opción. -/
  seRenuncia : Bool := false
  /-- Año en que se comunica la renuncia. -/
  anioDeLaRenunciaComunicada : Nat := 0
  /-- La opción se ha efectuado en la forma que se determine reglamentariamente. -/
  cumpleLaFormaReglamentaria : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 137.Dos.2.ª] La opción surte efectos hasta su renuncia y, como mínimo, hasta la finalización
del año natural siguiente al de la opción: la renuncia no puede acortar esos dos años. -/
def anioEfectivoDeLaRenuncia (o : OpcionDeMargenGlobal) : Nat :=
  max (o.anioDeLaOpcion + 2) o.anioDeLaRenunciaComunicada

/-- [LIVA 137.Dos.2.ª] ¿Está vigente la opción en un año natural? -/
def OpcionDeMargenGlobal.vigenteEnElAnio (o : OpcionDeMargenGlobal) (anio : Nat) : Bool :=
  o.cumpleLaFormaReglamentaria && decide (o.anioDeLaOpcion ≤ anio) &&
    (!o.seRenuncia || decide (anio < anioEfectivoDeLaRenuncia o))

/-- [LIVA 137.Dos.2.ª] La opción está vigente en su año de inicio. -/
theorem opcionVigenteEnSuAnio (o : OpcionDeMargenGlobal)
    (h : o.cumpleLaFormaReglamentaria = true) : o.vigenteEnElAnio o.anioDeLaOpcion = true := by
  unfold OpcionDeMargenGlobal.vigenteEnElAnio anioEfectivoDeLaRenuncia
  rw [h]
  simp only [Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · omega
  · by_cases hr : o.seRenuncia = true
    · simp only [hr, Bool.not_true, Bool.false_or]
      rw [decide_eq_true_eq]
      omega
    · simp [hr]

/-- [LIVA 137.Dos.2.ª] Una renuncia comunicada en el año siguiente al de la opción no la acorta: sigue
vigente durante todo ese año natural, que es el mínimo legal. -/
theorem laRenunciaNoAcortaLaValidezMinima (o : OpcionDeMargenGlobal)
    (h : o.cumpleLaFormaReglamentaria = true) (hr : o.seRenuncia = true)
    (hd : o.anioDeLaRenunciaComunicada = o.anioDeLaOpcion + 1) :
    o.vigenteEnElAnio (o.anioDeLaOpcion + 1) = true := by
  unfold OpcionDeMargenGlobal.vigenteEnElAnio anioEfectivoDeLaRenuncia
  rw [h, hr, hd]
  simp only [Bool.true_and, Bool.not_true, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · omega
  · omega

/-- [LIVA 137.Dos.2.ª] La opción de 2024 renunciada en 2025 sigue vigente en 2025 y deja de estarlo en
2026. -/
theorem laRenunciaDe2025SurteEfectoEn2026 :
    let o : OpcionDeMargenGlobal :=
      { anioDeLaOpcion := 2024, seRenuncia := true, anioDeLaRenunciaComunicada := 2025 }
    o.vigenteEnElAnio 2025 = true ∧ o.vigenteEnElAnio 2026 = false := by
  decide

/-- [LIVA 137.Dos.2.ª] La opción sin renuncia se entiende prorrogada: sigue vigente en los años
posteriores. -/
theorem laOpcionSinRenunciaSeProrroga (o : OpcionDeMargenGlobal)
    (h : o.cumpleLaFormaReglamentaria = true) (hr : o.seRenuncia = false)
    (hanio : o.anioDeLaOpcion ≤ anio) : o.vigenteEnElAnio anio = true := by
  unfold OpcionDeMargenGlobal.vigenteEnElAnio
  rw [h, hr]
  simp only [Bool.true_and, Bool.not_false, Bool.true_or, Bool.and_true, decide_eq_true_eq]
  exact hanio

/-- [LIVA 137.Dos.2.ª] Mientras está vigente la opción por el margen global, las entregas de esos bienes
se determinan con esa modalidad y no cabe aplicarles el régimen general del art. 135.Dos. -/
def cabeOpcionPorElRegimenGeneralEnElAnio (o : OpcionDeMargenGlobal) (anio : Nat) : Bool :=
  !o.vigenteEnElAnio anio

/-- [LIVA 137.Dos.2.ª] Con la opción vigente no cabe el régimen general para las entregas de los bienes
de la modalidad; sin ella, sí. -/
theorem conMargenGlobalVigenteNoCabeElRegimenGeneral :
    cabeOpcionPorElRegimenGeneralEnElAnio
        { anioDeLaOpcion := 2024, seRenuncia := true, anioDeLaRenunciaComunicada := 2026 } 2025
      = false ∧
      cabeOpcionPorElRegimenGeneralEnElAnio
          { anioDeLaOpcion := 2024, seRenuncia := true, anioDeLaRenunciaComunicada := 2026 } 2026
        = true := by
  decide

/-! ### Artículo 138. Repercusión del Impuesto -/

/-- [LIVA 138, párrafo primero] En las facturas de las operaciones del régimen especial los sujetos
pasivos no pueden consignar separadamente la cuota repercutida, que se entiende comprendida en el precio
total de la operación. -/
def puedeConsignarseSeparadamenteLaCuota : RegimenAplicable → Bool
  | .especial => false
  | _ => true

/-- [LIVA 138, párrafo segundo] Las cuotas soportadas por los adquirentes de bienes entregados por
revendedores con el régimen especial no son deducibles. -/
def prohibidaLaDeduccionAlAdquirente : RegimenAplicable → Bool
  | .especial => true
  | _ => false

/-- [LIVA 139] Los sujetos pasivos revendedores no pueden deducir las cuotas soportadas o satisfechas por
la adquisición o importación de bienes que transmiten con el régimen especial. -/
def prohibidaLaDeduccionAlRevendedor : RegimenAplicable → Bool
  | .especial => true
  | _ => false

/-- [LIVA 138] En el régimen especial no se consigna la cuota en factura porque está comprendida en el
precio. -/
theorem enElREBUNoSeConsignaLaCuota :
    puedeConsignarseSeparadamenteLaCuota .especial = false ∧
      puedeConsignarseSeparadamenteLaCuota .general = true := by
  decide

/-- [LIVA 138] y [LIVA 139] La misma entrega sometida al régimen especial cierra la deducción por los dos
lados: ni el revendedor que la realiza ni el adquirente que la soporta pueden deducir. -/
theorem elREBUCierraLaDeduccionPorLosDosLados (r : RegimenAplicable) :
    prohibidaLaDeduccionAlRevendedor r = prohibidaLaDeduccionAlAdquirente r := by
  cases r <;> rfl

/-- [LIVA 135.Dos] El revendedor que opta por el régimen general recupera el derecho a deducir las
cuotas soportadas en la adquisición o importación del bien: la prohibición del art. 139 solo alcanza a
las entregas sometidas al régimen especial. -/
theorem optarPorElRegimenGeneralDevuelveLaDeduccion (e : EntregaDelRevendedor)
    (h : e.comprendidaEnElRegimenEspecial = true) (ho : e.optaPorElRegimenGeneral = true) :
    prohibidaLaDeduccionAlRevendedor e.regimenAplicable = false := by
  rw [opcionPorElRegimenGeneralOperacionPorOperacion e h ho]
  rfl

/-- [LIVA 139] Una entrega no comprendida en el régimen especial no queda afectada por la prohibición de
deducir. -/
theorem fueraDelREBUNaHayProhibicionDeDeducir (e : EntregaDelRevendedor)
    (h : e.comprendidaEnElRegimenEspecial = false) :
    prohibidaLaDeduccionAlRevendedor e.regimenAplicable = false := by
  unfold EntregaDelRevendedor.regimenAplicable
  rw [ite_eq_right (by rw [h]; simp)]
  rfl

/-! ## Capítulo V. Régimen especial del oro de inversión (arts. 140 a 140 sexies) -/

/-! ### Artículo 140. Concepto de oro de inversión -/

/-- [LIVA 140] Las dos formas de oro de inversión del artículo: lingotes o láminas (número 1.º) y
monedas (número 2.º). -/
inductive FormaDeOro where
  /-- Número 1.º: lingote o lámina de oro. -/
  | lingoteOLamina
  /-- Número 2.º: moneda de oro. -/
  | moneda
  deriving Repr, DecidableEq

/-- [LIVA 140] Datos de una pieza de oro para comprobar si es oro de inversión. -/
structure Oro where
  /-- Forma de la pieza. -/
  forma : FormaDeOro := .lingoteOLamina
  /-- Ley de la pieza en milésimas. -/
  leyEnMilesimas : Nat := 0
  /-- [LIVA 140.1.º] El peso se ajusta al apartado noveno del anexo de la Ley (dato: el anexo queda
  fuera del rango formalizado). -/
  pesoAjustadoAlApartadoNueveDelAnexo : Bool := true
  /-- [LIVA 140.2.º.b)] Año de acuñación de la moneda. -/
  anioDeAcunacion : Nat := 0
  /-- [LIVA 140.2.º.c)] Es o ha sido moneda de curso legal en su país de origen. -/
  esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen : Bool := false
  /-- [LIVA 140.2.º.d)] Precio habitual de comercialización de la moneda. -/
  precioHabitualDeComercializacion : Centimos := 0
  /-- [LIVA 140.2.º.d)] Valor de mercado del oro contenido en la moneda. -/
  valorDeMercadoDelOroContenido : Centimos := 0
  /-- [LIVA 140.2.º] Párrafo final: la moneda figura en la relación publicada en el DOCE serie C. -/
  figuraEnLaRelacionDelDOCESerieC : Bool := false
  /-- Año de publicación de la relación del DOCE serie C (antes del 1 de diciembre). -/
  anioDePublicacionDeLaRelacion : Nat := 0
  /-- Año de la última modificación de la relación; `0` = no se ha modificado. -/
  anioDeLaUltimaModificacionDeLaRelacion : Nat := 0
  /-- Año natural en que se examina la moneda. -/
  anioConsiderado : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 140.2.º] Párrafo final: las monedas de la relación del DOCE serie C cumplen los requisitos
durante el año natural siguiente al de la publicación de la relación y en los años sucesivos mientras no
se modifiquen las publicadas anteriormente. -/
def Oro.cubiertaPorLaRelacionDelDOCE (o : Oro) : Bool :=
  o.figuraEnLaRelacionDelDOCESerieC && decide (o.anioDePublicacionDeLaRelacion + 1 ≤ o.anioConsiderado) &&
    (o.anioDeLaUltimaModificacionDeLaRelacion = 0 ||
      decide (o.anioConsiderado < o.anioDeLaUltimaModificacionDeLaRelacion))

/-- [LIVA 140.2.º.d)] El precio habitual de comercialización no supera el 80 por 100 del valor de mercado
del oro contenido (lectura literal) o el 180 por 100 (lectura adoptada, «no superior en más de un 80 por
100»), según `Criterios.precioDeLaMonedaNoSuperiorEnOchentaPorCiento`. -/
def Oro.cumpleElPrecioHabitual (o : Oro) (c : Criterios := {}) : Bool :=
  if c.precioDeLaMonedaNoSuperiorEnOchentaPorCiento then
    decide (o.precioHabitualDeComercializacion * 100 ≤ o.valorDeMercadoDelOroContenido * 80)
  else decide (o.precioHabitualDeComercializacion * 100 ≤ o.valorDeMercadoDelOroContenido * 180)

/-- [LIVA 140.1.º] Lingotes o láminas de oro de ley igual o superior a 995 milésimas cuyo peso se ajuste
al apartado noveno del anexo. -/
def Oro.esLingoteOLaminaDeInversion (o : Oro) : Bool :=
  decide (995 ≤ o.leyEnMilesimas) && o.pesoAjustadoAlApartadoNueveDelAnexo

/-- [LIVA 140.2.º] Monedas de oro de ley igual o superior a 900 milésimas, acuñadas con posterioridad al
año 1800, que sean o hayan sido moneda de curso legal en su país de origen y se comercialicen
habitualmente por un precio no superior en un 80 por 100 al valor de mercado del oro contenido. La
relación del DOCE serie C tiene por cumplidos todos los requisitos. -/
def Oro.esMonedaDeInversion (o : Oro) (c : Criterios := {}) : Bool :=
  o.cubiertaPorLaRelacionDelDOCE ||
    (decide (900 ≤ o.leyEnMilesimas) && decide (1800 < o.anioDeAcunacion) &&
      o.esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen && o.cumpleElPrecioHabitual c)

/-- [LIVA 140] Concepto de oro de inversión: lingotes o láminas de 995 milésimas o más con el peso del
anexo y monedas de 900 milésimas o más, acuñadas después de 1800, de curso legal en su país y
comercializadas con el límite de precio. -/
def Oro.esOroDeInversion (o : Oro) (c : Criterios := {}) : Bool :=
  match o.forma with
  | .lingoteOLamina => o.esLingoteOLaminaDeInversion
  | .moneda => o.esMonedaDeInversion c

/-- [LIVA 140] Predicado de oro de inversión. -/
def EsOroDeInversion (o : Oro) (c : Criterios := {}) : Prop := o.esOroDeInversion c = true

instance (c : Criterios) : DecidablePred fun o : Oro => EsOroDeInversion o c :=
  fun o => inferInstanceAs (Decidable (o.esOroDeInversion c = true))

/-- [LIVA 140.1.º] Un lingote de 995 milésimas con el peso del anexo es oro de inversión. -/
example : EsOroDeInversion { leyEnMilesimas := 995 } := by decide

/-- [LIVA 140.1.º] Un lingote de 994 milésimas no es oro de inversión. -/
example : ¬ EsOroDeInversion { leyEnMilesimas := 994 } := by decide

/-- [LIVA 140.1.º] Un lingote de ley suficiente cuyo peso no se ajusta al anexo no es oro de inversión. -/
example : ¬ EsOroDeInversion { leyEnMilesimas := 999, pesoAjustadoAlApartadoNueveDelAnexo := false } := by
  decide

/-- [LIVA 140.2.º.a)] Una moneda de 900 milésimas cumple la ley; una de 899, no. -/
theorem laLeyDeLaMonedaEsDe900Milesimas :
    ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1900
       esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
       precioHabitualDeComercializacion := euros 500
       valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = true ∧
      ({ forma := .moneda, leyEnMilesimas := 899, anioDeAcunacion := 1900
         esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
         precioHabitualDeComercializacion := euros 500
         valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = false := by
  decide

/-- [LIVA 140.2.º.b)] La moneda acuñada en 1800 no es oro de inversión; la acuñada en 1801, sí. -/
theorem laAcunacionEsPosteriorA1800 :
    ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1800
       esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
       precioHabitualDeComercializacion := euros 500
       valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = false ∧
      ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1801
         esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
         precioHabitualDeComercializacion := euros 500
         valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = true := by
  decide

/-- [LIVA 140.2.º.c)] Una moneda que no es ni ha sido de curso legal en su país no es oro de inversión. -/
example :
    ¬ EsOroDeInversion
      { forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1900
        precioHabitualDeComercializacion := euros 500
        valorDeMercadoDelOroContenido := euros 300 } := by
  decide

/-- [LIVA 140.2.º.d)] Con la lectura adoptada, una moneda con 300 euros de oro contenido que se
comercializa a 500 euros es oro de inversión; con la lectura literal del 80 por 100, no. -/
theorem laLecturaDelPrecioDecideLaCalificacionDeLaMoneda :
    ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1900
       esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
       precioHabitualDeComercializacion := euros 500
       valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = true ∧
      ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1900
         esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
         precioHabitualDeComercializacion := euros 500
         valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion
          { precioDeLaMonedaNoSuperiorEnOchentaPorCiento := true } = false := by
  decide

/-- [LIVA 140.2.º.d)] El límite de precio se mide sobre el valor de mercado del oro contenido: 540 euros
es el tope con la lectura adoptada y 240 con la literal para un oro de 300 euros. -/
theorem elLimiteDePrecioSeMideSobreElOroContenido :
    ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1900
       esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
       precioHabitualDeComercializacion := euros 540
       valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = true ∧
      ({ forma := .moneda, leyEnMilesimas := 900, anioDeAcunacion := 1900
         esOHaSidoMonedaDeCursoLegalEnSuPaisDeOrigen := true
         precioHabitualDeComercializacion := euros 541
         valorDeMercadoDelOroContenido := euros 300 } : Oro).esOroDeInversion = false := by
  decide

/-- [LIVA 140.2.º] Párrafo final: la moneda de la relación del DOCE serie C se tiene por oro de inversión
sin examinar los requisitos de las letras a) a d). -/
example :
    EsOroDeInversion
      { forma := .moneda, figuraEnLaRelacionDelDOCESerieC := true
        anioDePublicacionDeLaRelacion := 2025, anioConsiderado := 2026 } := by
  decide

/-- [LIVA 140.2.º] Párrafo final: la relación publicada en 2025 cubre el año 2026 y no el propio 2025. -/
theorem laRelacionCubreElAnioSiguiente :
    ({ figuraEnLaRelacionDelDOCESerieC := true, anioDePublicacionDeLaRelacion := 2025
       anioConsiderado := 2025 } : Oro).cubiertaPorLaRelacionDelDOCE = false ∧
      ({ figuraEnLaRelacionDelDOCESerieC := true, anioDePublicacionDeLaRelacion := 2025
         anioConsiderado := 2026 } : Oro).cubiertaPorLaRelacionDelDOCE = true := by
  decide

/-- [LIVA 140.2.º] Párrafo final: la relación deja de cubrir las monedas en el año de su modificación. -/
theorem laModificacionDeLaRelacionInterrumpeLaPresuncion :
    ({ figuraEnLaRelacionDelDOCESerieC := true, anioDePublicacionDeLaRelacion := 2025
       anioDeLaUltimaModificacionDeLaRelacion := 2026, anioConsiderado := 2026 } :
        Oro).cubiertaPorLaRelacionDelDOCE = false := by
  decide

/-- [LIVA 140.2.º] La presunción del párrafo final vale mientras no se modifique la relación publicada:
una relación de 2025 no modificada sigue cubriendo 2027. -/
theorem laPresuncionSeProrrogaMientrasNoSeModifique :
    ({ figuraEnLaRelacionDelDOCESerieC := true, anioDePublicacionDeLaRelacion := 2025
       anioConsiderado := 2027 } : Oro).cubiertaPorLaRelacionDelDOCE = true := by
  decide

/-! ### Artículo 140 bis. Exenciones -/

/-- [LIVA 140 bis.Uno] Las operaciones con oro de inversión a las que alcanza la exención. -/
inductive ClaseDeOperacionConOro where
  /-- Número 1.º, párrafo primero: entregas de oro de inversión. -/
  | entregaDeBienes
  /-- Número 1.º, párrafo primero: adquisiciones intracomunitarias de oro de inversión. -/
  | adquisicionIntracomunitaria
  /-- Número 1.º, párrafo primero: importaciones de oro de inversión. -/
  | importacion
  /-- Número 1.º, párrafo segundo: préstamos que tienen por objeto oro de inversión. -/
  | prestamo
  /-- Número 1.º, párrafo segundo: operaciones de permuta financiera. -/
  | permutaFinanciera
  /-- Número 1.º, párrafo segundo: operaciones derivadas de contratos de futuro o a plazo. -/
  | operacionDerivadaDeContratoDeFuturoOAPlazo
  /-- Número 1.º, letra a): prestaciones de servicios que tengan por objeto oro de inversión. -/
  | prestacionDeServicios
  /-- Número 2.º: servicios de mediación en las operaciones exentas del número 1.º. -/
  | servicioDeMediacion
  deriving Repr, DecidableEq

/-- [LIVA 140 bis] Datos de una operación con oro de inversión. -/
structure OperacionConOro where
  /-- Clase de operación. -/
  clase : ClaseDeOperacionConOro := .entregaDeBienes
  /-- El objeto de la operación es oro de inversión del art. 140. -/
  elObjetoEsOroDeInversion : Bool := true
  /-- [LIVA 140 bis.Uno.1.º] Párrafo segundo: la operación implica la transmisión del poder de
  disposición sobre el oro. -/
  implicaTransmisionDelPoderDeDisposicion : Bool := true
  /-- [LIVA 140 bis.Uno.1.º.b)] El empresario que efectúa la entrega renunció a la exención en el Estado
  miembro de origen. -/
  elTransmitenteRenuncioALaExencionEnElEstadoMiembroDeOrigen : Bool := false
  /-- [LIVA 140 bis.Uno.2.º] El servicio de mediación se presta en nombre y por cuenta ajena. -/
  sePrestaEnNombreYPorCuentaAjena : Bool := false
  /-- [LIVA 140 bis.Uno.2.º] La operación mediada está exenta por el número 1.º. -/
  laOperacionMediadaEstaExentaPorElNumero1 : Bool := false
  /-- [LIVA 140 bis.Dos] La misma entrega está también exenta por el art. 25. -/
  tambienExentaPorElArt25 : Bool := false
  /-- [LIVA 140 ter.Uno] Se ha renunciado a la exención del art. 140 bis.Uno.1.º. -/
  seRenuncioALaExencionDel140TerUno : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 140 bis.Uno.1.º] Exención de las entregas, adquisiciones intracomunitarias e importaciones de
oro de inversión, con la extensión a préstamos, permutas financieras y operaciones derivadas de
contratos de futuro o a plazo que impliquen la transmisión del poder de disposición, y con las dos
excepciones de las letras a) —prestaciones de servicios— y b) —adquisición intracomunitaria con renuncia
en el Estado miembro de origen—. -/
def OperacionConOro.exentaPorEl140BisUno (o : OperacionConOro) : Bool :=
  match o.clase with
  | .entregaDeBienes => o.elObjetoEsOroDeInversion
  | .importacion => o.elObjetoEsOroDeInversion
  | .adquisicionIntracomunitaria =>
      o.elObjetoEsOroDeInversion && !o.elTransmitenteRenuncioALaExencionEnElEstadoMiembroDeOrigen
  | .prestamo
  | .permutaFinanciera
  | .operacionDerivadaDeContratoDeFuturoOAPlazo =>
      o.elObjetoEsOroDeInversion && o.implicaTransmisionDelPoderDeDisposicion
  | .prestacionDeServicios => false
  | .servicioDeMediacion =>
      o.sePrestaEnNombreYPorCuentaAjena && o.laOperacionMediadaEstaExentaPorElNumero1

/-- [LIVA 140 bis.Uno] Predicado de exención del oro de inversión. -/
def EsOperacionExentaDeOro (o : OperacionConOro) : Prop := o.exentaPorEl140BisUno = true

instance : DecidablePred EsOperacionExentaDeOro :=
  fun o => inferInstanceAs (Decidable (o.exentaPorEl140BisUno = true))

/-- [LIVA 140 bis.Uno.1.º] La entrega de oro de inversión está exenta. -/
example : EsOperacionExentaDeOro {} := by decide

/-- [LIVA 140 bis.Uno.1.º] La entrega de un bien que no es oro de inversión no está exenta por este
precepto. -/
example : ¬ EsOperacionExentaDeOro { elObjetoEsOroDeInversion := false } := by decide

/-- [LIVA 140 bis.Uno.1.º.a)] La prestación de servicios que tiene por objeto oro de inversión no está
exenta, sin perjuicio de los servicios de mediación del número 2.º. -/
example : ¬ EsOperacionExentaDeOro { clase := .prestacionDeServicios } := by decide

/-- [LIVA 140 bis.Uno.1.º.b)] La adquisición intracomunitaria deja de estar exenta cuando el empresario
del Estado miembro de origen renunció a la exención. -/
theorem laAdquisicionIntracomunitariaConRenunciaEnOrigenNoEstaExenta :
    ({ clase := .adquisicionIntracomunitaria } : OperacionConOro).exentaPorEl140BisUno = true ∧
      ({ clase := .adquisicionIntracomunitaria
         elTransmitenteRenuncioALaExencionEnElEstadoMiembroDeOrigen := true } :
          OperacionConOro).exentaPorEl140BisUno = false := by
  decide

/-- [LIVA 140 bis.Uno.1.º] Párrafo segundo: los préstamos y las permutas financieras sobre oro de
inversión se incluyen en la exención como entregas solo si implican la transmisión del poder de
disposición. -/
theorem elPrestamoSinTransmisionDelPoderDeDisposicionNoEstaExento :
    ({ clase := .prestamo } : OperacionConOro).exentaPorEl140BisUno = true ∧
      ({ clase := .prestamo, implicaTransmisionDelPoderDeDisposicion := false } :
          OperacionConOro).exentaPorEl140BisUno = false := by
  decide

/-- [LIVA 140 bis.Uno.2.º] El servicio de mediación en las operaciones exentas del número 1.º está exento
si se presta en nombre y por cuenta ajena. -/
theorem laMediacionExigeNombreYCuentaAjena :
    ({ clase := .servicioDeMediacion, sePrestaEnNombreYPorCuentaAjena := true
       laOperacionMediadaEstaExentaPorElNumero1 := true } : OperacionConOro).exentaPorEl140BisUno
        = true ∧
      ({ clase := .servicioDeMediacion, sePrestaEnNombreYPorCuentaAjena := false
         laOperacionMediadaEstaExentaPorElNumero1 := true } : OperacionConOro).exentaPorEl140BisUno
          = false := by
  decide

/-- [LIVA 140 bis.Uno.2.º] La mediación en una operación no exenta del número 1.º no está exenta. -/
theorem laMediacionEnOperacionNoExentaNoEstaExenta :
    ({ clase := .servicioDeMediacion, sePrestaEnNombreYPorCuentaAjena := true
       laOperacionMediadaEstaExentaPorElNumero1 := false } :
        OperacionConOro).exentaPorEl140BisUno = false := by
  decide

/-- [LIVA 140 bis.Dos] Exención aplicable cuando la misma entrega está exenta por el art. 140 bis y por el
art. 25, o cuando solo lo está por el art. 25. -/
inductive ExencionAplicable where
  /-- Se aplica la exención del art. 140 bis. -/
  | laDel140Bis
  /-- Se aplica la exención del art. 25: por renuncia a la del art. 140 bis cuando concurren ambas, o por
  ser la única que ampara la operación cuando esta no está exenta por el art. 140 bis.Uno. -/
  | laDelArt25
  /-- La operación no está exenta. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIVA 140 bis.Dos] Cuando a una misma entrega le sean de aplicación la exención de este precepto y la
del art. 25, se considera aplicable la de este precepto, salvo que se efectúe la renuncia del
art. 140 ter.Uno. La preferencia presupone que la operación está exenta por el art. 140 bis.Uno: si no
lo está, no hay concurrencia que resolver y rige la exención del art. 25 cuando le sea aplicable. -/
def OperacionConOro.exencionAplicable (o : OperacionConOro) : ExencionAplicable :=
  if o.exentaPorEl140BisUno then
    if o.tambienExentaPorElArt25 && !o.seRenuncioALaExencionDel140TerUno then .laDel140Bis
    else if o.tambienExentaPorElArt25 then .laDelArt25 else .laDel140Bis
  else if o.tambienExentaPorElArt25 then .laDelArt25 else .ninguna

/-- [LIVA 140 bis.Dos] Sin concurrencia de la exención del art. 25 se aplica la del art. 140 bis si la
operación está exenta. -/
theorem sinConcurrenciaSeAplicaLaDel140Bis (o : OperacionConOro)
    (h : o.tambienExentaPorElArt25 = false) (he : o.exentaPorEl140BisUno = true) :
    o.exencionAplicable = .laDel140Bis := by
  unfold OperacionConOro.exencionAplicable
  rw [ite_eq_left he, ite_eq_right (by rw [h]; simp), ite_eq_right (by rw [h]; simp)]

/-- [LIVA 140 bis.Dos] Con concurrencia de ambas exenciones se aplica la del art. 140 bis. -/
theorem conConcurrenciaSeAplicaLaDel140Bis (o : OperacionConOro)
    (he : o.exentaPorEl140BisUno = true) (h : o.tambienExentaPorElArt25 = true)
    (hr : o.seRenuncioALaExencionDel140TerUno = false) :
    o.exencionAplicable = .laDel140Bis := by
  unfold OperacionConOro.exencionAplicable
  rw [ite_eq_left he, ite_eq_left (by rw [h, hr]; simp)]

/-- [LIVA 140 bis.Dos] La renuncia hace aplicable la exención del art. 25. -/
theorem conRenunciaSeAplicaLaDelArt25 (o : OperacionConOro)
    (he : o.exentaPorEl140BisUno = true) (h : o.tambienExentaPorElArt25 = true)
    (hr : o.seRenuncioALaExencionDel140TerUno = true) :
    o.exencionAplicable = .laDelArt25 := by
  unfold OperacionConOro.exencionAplicable
  rw [ite_eq_left he, ite_eq_right (by rw [h, hr]; simp), ite_eq_left h]

/-- [LIVA 140 bis.Dos] La preferencia del art. 140 bis sobre el art. 25 solo opera si la operación está
exenta por el art. 140 bis.Uno: la prestación de servicios, que no lo está, recibe la exención del
art. 25 cuando le es aplicable —no la del art. 140 bis— y no está exenta cuando no le es aplicable. -/
theorem sinExencionDel140BisSeAplicaLaDelArt25 :
    ({ clase := .prestacionDeServicios, tambienExentaPorElArt25 := true } :
        OperacionConOro).exencionAplicable = .laDelArt25 ∧
      ({ clase := .prestacionDeServicios, tambienExentaPorElArt25 := false } :
        OperacionConOro).exencionAplicable = .ninguna := by
  decide

/-! ### Artículo 140 ter. Renuncia a la exención -/

/-- [LIVA 140 ter] Datos de la renuncia a la exención del oro de inversión. -/
structure RenunciaALaExencionDelOro where
  /-- Operación cuya exención se renuncia: la entrega del apartado uno o el servicio de mediación del
  apartado dos. -/
  clase : ClaseDeOperacionConOro := .entregaDeBienes
  /-- [LIVA 140 ter.Uno.1.ª] El transmitente se dedica con habitualidad a la producción de oro de
  inversión o a la transformación de oro que no sea de inversión en oro de inversión. -/
  elTransmitenteSeDedicaConHabitualidadALaProduccionOTransformacion : Bool := false
  /-- [LIVA 140 ter.Uno.1.ª] La entrega tiene por objeto oro de inversión resultante de esas
  actividades. -/
  laEntregaTienePorObjetoOroResultanteDeEsasActividades : Bool := false
  /-- [LIVA 140 ter.Uno.2.ª] El adquirente es un empresario o profesional que actúa en el ejercicio de
  sus actividades. -/
  elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad : Bool := false
  /-- [LIVA 140 ter.Dos] Se efectúa la renuncia a la exención aplicable a la entrega del oro a que se
  refiere el servicio de mediación. -/
  seRenuncioALaExencionDeLaEntregaDelOroMediada : Bool := false
  /-- [LIVA 140 ter.Uno] y [LIVA 140 ter.Dos] La renuncia se efectúa en la forma y con los requisitos que
  se determinen reglamentariamente. -/
  cumpleLosRequisitosReglamentarios : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 140 ter.Uno] y [LIVA 140 ter.Dos] La renuncia es eficaz en las entregas cuando el transmitente
se dedica con habitualidad a la producción o transformación, la entrega tiene por objeto el oro resultante
de esas actividades y el adquirente es empresario o profesional en el ejercicio de su actividad; y en los
servicios de mediación cuando el destinatario es empresario o profesional y se ha renunciado a la exención
de la entrega mediada. En todo caso hace falta la forma y los requisitos reglamentarios. -/
def RenunciaALaExencionDelOro.esEficaz (r : RenunciaALaExencionDelOro) : Bool :=
  r.cumpleLosRequisitosReglamentarios &&
    match r.clase with
    | .entregaDeBienes =>
        r.elTransmitenteSeDedicaConHabitualidadALaProduccionOTransformacion &&
          r.laEntregaTienePorObjetoOroResultanteDeEsasActividades &&
          r.elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad
    | .servicioDeMediacion =>
        r.elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad &&
          r.seRenuncioALaExencionDeLaEntregaDelOroMediada
    | _ => false

/-- [LIVA 140 ter.Uno] Predicado de renuncia eficaz. -/
def EsRenunciaEficaz (r : RenunciaALaExencionDelOro) : Prop := r.esEficaz = true

instance : DecidablePred EsRenunciaEficaz :=
  fun r => inferInstanceAs (Decidable (r.esEficaz = true))

/-- [LIVA 140 ter.Uno] La renuncia de la entrega con todos los requisitos es eficaz. -/
example :
    EsRenunciaEficaz
      { clase := .entregaDeBienes
        elTransmitenteSeDedicaConHabitualidadALaProduccionOTransformacion := true
        laEntregaTienePorObjetoOroResultanteDeEsasActividades := true
        elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad := true } := by
  decide

/-- [LIVA 140 ter.Uno.1.ª] Sin habitualidad en la producción o transformación no hay renuncia de la
entrega (en el servicio de mediación ese requisito no se exige). -/
theorem laRenunciaExigeHabitualidadEnLaProduccionOTransformacion (r : RenunciaALaExencionDelOro)
    (hc : r.clase = .entregaDeBienes)
    (hr : r.elTransmitenteSeDedicaConHabitualidadALaProduccionOTransformacion = false) :
    r.esEficaz = false := by
  simp [RenunciaALaExencionDelOro.esEficaz, hc, hr]

/-- [LIVA 140 ter.Uno.2.ª] Sin adquirente empresario o profesional que actúe en el ejercicio de su
actividad no hay renuncia, ni en las entregas ni en los servicios de mediación. -/
theorem laRenunciaExigeAdquirenteEmpresarioOProfesional (r : RenunciaALaExencionDelOro)
    (hr : r.elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad = false) :
    r.esEficaz = false := by
  cases h : r.clase <;> simp [RenunciaALaExencionDelOro.esEficaz, hr, h]

/-- [LIVA 140 ter.Dos] La renuncia del servicio de mediación exige la renuncia de la entrega del oro
mediada. -/
theorem laMediacionExigeLaRenunciaDeLaEntregaMediada (r : RenunciaALaExencionDelOro)
    (hc : r.clase = .servicioDeMediacion)
    (hr : r.seRenuncioALaExencionDeLaEntregaDelOroMediada = false) : r.esEficaz = false := by
  simp [RenunciaALaExencionDelOro.esEficaz, hc, hr]

/-- [LIVA 140 ter.Uno] y [LIVA 140 ter.Dos] La renuncia no alcanza a las operaciones distintas de la
entrega y del servicio de mediación. -/
theorem laRenunciaSoloAlcanzaALaEntregaYALaMediacion :
    ({ clase := .importacion, elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad := true
       elTransmitenteSeDedicaConHabitualidadALaProduccionOTransformacion := true
       laEntregaTienePorObjetoOroResultanteDeEsasActividades := true } :
        RenunciaALaExencionDelOro).esEficaz = false := by
  decide

/-! ### Artículo 140 quinque. Sujeto pasivo -/

/-- [LIVA 140 quinque] Quién es sujeto pasivo de la entrega de oro de inversión. -/
inductive SujetoPasivoDelOro where
  /-- El transmitente de la entrega, que es la regla general. -/
  | elTransmitente
  /-- [LIVA 140 quinque] El empresario o profesional para quien se efectúa la operación gravada. -/
  | elAdquirenteEmpresarioOProfesional
  deriving Repr, DecidableEq

/-- [LIVA 140 quinque] En las entregas de oro de inversión gravadas por haberse efectuado la renuncia del
art. 140 ter, es sujeto pasivo el empresario o profesional para quien se efectúa la operación gravada:
inversión del sujeto pasivo. -/
def sujetoPasivoDeLaEntregaDeOro (r : RenunciaALaExencionDelOro) : SujetoPasivoDelOro :=
  if r.esEficaz then .elAdquirenteEmpresarioOProfesional else .elTransmitente

/-- [LIVA 140 quinque] Con renuncia eficaz, el sujeto pasivo es el adquirente. -/
theorem conRenunciaElSujetoPasivoEsElAdquirente (r : RenunciaALaExencionDelOro)
    (h : r.esEficaz = true) : sujetoPasivoDeLaEntregaDeOro r = .elAdquirenteEmpresarioOProfesional := by
  unfold sujetoPasivoDeLaEntregaDeOro
  rw [ite_eq_left h]

/-- [LIVA 140 quinque] Sin renuncia el sujeto pasivo sigue siendo el transmitente. -/
theorem sinRenunciaElSujetoPasivoEsElTransmitente (r : RenunciaALaExencionDelOro)
    (h : r.esEficaz = false) : sujetoPasivoDeLaEntregaDeOro r = .elTransmitente := by
  unfold sujetoPasivoDeLaEntregaDeOro
  rw [ite_eq_right (by rw [h]; simp)]

/-- [LIVA 140 quinque] La inversión del sujeto pasivo solo se produce si el adquirente es empresario o
profesional: el art. 140 ter.Uno.2.ª lo exige para que haya renuncia. -/
theorem laInversionExigeAdquirenteEmpresarioOProfesional (r : RenunciaALaExencionDelOro)
    (h : sujetoPasivoDeLaEntregaDeOro r = .elAdquirenteEmpresarioOProfesional) :
    r.elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad = true := by
  cases hid : r.elAdquirenteEsEmpresarioOProfesionalEnEjercicioDeSuActividad with
  | true => rfl
  | false =>
    have he : r.esEficaz = false := laRenunciaExigeAdquirenteEmpresarioOProfesional r hid
    rw [sinRenunciaElSujetoPasivoEsElTransmitente r he] at h
    exact SujetoPasivoDelOro.noConfusion h

/-! ### Artículo 140 cuarter. Deducciones -/

/-- [LIVA 140 cuarter] Datos de una cuota soportada en bienes o servicios relacionados con entregas de
oro de inversión. -/
structure CuotaSoportadaEnOro where
  /-- Importe de la cuota soportada o satisfecha. -/
  cuotaSoportada : Centimos := 0
  /-- [LIVA 140 cuarter.Uno] Medida en que los bienes o servicios se utilizan en la realización de las
  entregas de oro de inversión exentas del art. 140 bis, en puntos básicos (`10000` = 100 por 100). -/
  porcentajeDeUtilizacionEnEntregasExentasDeOroPB : PuntosBasicos := 0
  /-- [LIVA 140 cuarter.Dos.1.º] El proveedor del oro efectuó la renuncia del art. 140 ter.Uno. -/
  elProveedorRenuncioALaExencionDel140TerUno : Bool := false
  /-- [LIVA 140 cuarter.Dos.1.º] La adquisición es intracomunitaria y el empresario del Estado miembro de
  origen renunció a la exención. -/
  seAdquirioIntracomunitariamenteConRenunciaEnElEstadoMiembroDeOrigen : Bool := false
  /-- [LIVA 140 cuarter.Dos.2.º] El oro no reunía los requisitos al adquirirse o importarse y fue
  transformado en oro de inversión por quien efectúa la entrega exenta o por su cuenta. -/
  noReuniaLosRequisitosAlAdquirirOImportarYSeTransformoEnOroDeInversion : Bool := false
  /-- [LIVA 140 cuarter.Dos.3.º] La cuota corresponde a servicios que consisten en el cambio de forma, de
  peso o de ley del oro. -/
  esServicioDeCambioDeFormaPesoOLey : Bool := false
  /-- [LIVA 140 cuarter.Tres] El empresario produjo directamente el oro u lo obtuvo mediante
  transformación. -/
  elEmpresarioLoProdujoDirectamenteOLoObtuvoPorTransformacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 140 cuarter.Dos] y [LIVA 140 cuarter.Tres] Excepciones a la no deducibilidad: renuncia del
proveedor (también en la adquisición intracomunitaria con renuncia en origen), oro transformado en oro de
inversión después de la adquisición o importación, servicios de cambio de forma, peso o ley, y producción
directa u obtención por transformación por el propio empresario. -/
def CuotaSoportadaEnOro.concurreAlgunaExcepcion (q : CuotaSoportadaEnOro) : Bool :=
  q.elProveedorRenuncioALaExencionDel140TerUno ||
    q.seAdquirioIntracomunitariamenteConRenunciaEnElEstadoMiembroDeOrigen ||
    q.noReuniaLosRequisitosAlAdquirirOImportarYSeTransformoEnOroDeInversion ||
    q.esServicioDeCambioDeFormaPesoOLey ||
    q.elEmpresarioLoProdujoDirectamenteOLoObtuvoPorTransformacion

/-- [LIVA 140 cuarter.Uno] Parte de la cuota que no es deducible: la que corresponde a la utilización en
entregas de oro de inversión exentas. -/
def CuotaSoportadaEnOro.parteNoDeducible (q : CuotaSoportadaEnOro) : Centimos :=
  aplicarPB q.cuotaSoportada q.porcentajeDeUtilizacionEnEntregasExentasDeOroPB

/-- [LIVA 140 cuarter.Uno], [LIVA 140 cuarter.Dos] y [LIVA 140 cuarter.Tres] Cuota deducible: la
totalidad cuando concurre alguna excepción y, si no concurre, la cuota menos la parte utilizada en entregas
exentas de oro de inversión. -/
def CuotaSoportadaEnOro.cuotaDeducible (q : CuotaSoportadaEnOro) : Centimos :=
  if q.concurreAlgunaExcepcion then q.cuotaSoportada
  else q.cuotaSoportada - q.parteNoDeducible

/-- [LIVA 140 cuarter.Dos] Con una excepción del apartado dos o del apartado tres la cuota es deducible
íntegramente. -/
theorem conExcepcionSeDeduceTodo (q : CuotaSoportadaEnOro) (h : q.concurreAlgunaExcepcion = true) :
    q.cuotaDeducible = q.cuotaSoportada := by
  unfold CuotaSoportadaEnOro.cuotaDeducible
  exact ite_eq_left h

/-- [LIVA 140 cuarter.Uno] Sin excepción se deduce la cuota menos la parte no deducible. -/
theorem sinExcepcionSeDeduceLaParteNoAfecta (q : CuotaSoportadaEnOro)
    (h : q.concurreAlgunaExcepcion = false) :
    q.cuotaDeducible = q.cuotaSoportada - q.parteNoDeducible := by
  unfold CuotaSoportadaEnOro.cuotaDeducible
  exact ite_eq_right (by rw [h]; simp)

/-- La cuota de un porcentaje del 100 por 100 es la cuota íntegra. -/
theorem aplicarPB_deCienPorCien (base : Centimos) : aplicarPB base 10000 = base := by
  unfold aplicarPB
  rw [Nat.mul_comm base 10000]
  exact Nat.mul_div_right base (by decide : 0 < 10000)

/-- [LIVA 140 cuarter.Uno] La cuota deducible no supera nunca la cuota soportada. -/
theorem laCuotaDeducibleNoSuperaALaSoportada (q : CuotaSoportadaEnOro) :
    q.cuotaDeducible ≤ q.cuotaSoportada := by
  unfold CuotaSoportadaEnOro.cuotaDeducible
  by_cases h : q.concurreAlgunaExcepcion = true
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    exact Nat.sub_le _ _

/-- [LIVA 140 cuarter.Uno] Si los bienes o servicios no se utilizan en entregas exentas de oro de
inversión, la cuota es íntegramente deducible. -/
theorem sinUtilizacionEnEntregasExentasSeDeduceTodo (q : CuotaSoportadaEnOro)
    (h : q.porcentajeDeUtilizacionEnEntregasExentasDeOroPB = 0) :
    q.cuotaDeducible = q.cuotaSoportada := by
  unfold CuotaSoportadaEnOro.cuotaDeducible CuotaSoportadaEnOro.parteNoDeducible
  rw [h, aplicarPB_cero]
  by_cases hc : q.concurreAlgunaExcepcion = true
  · rw [ite_eq_left hc]
  · rw [ite_eq_right hc, Nat.sub_zero]

/-- [LIVA 140 cuarter.Uno] Si la utilización en entregas exentas es total, no se deduce nada (salvo
excepción). -/
theorem conUtilizacionTotalNoSeDeduceNada (q : CuotaSoportadaEnOro)
    (h : q.porcentajeDeUtilizacionEnEntregasExentasDeOroPB = 10000)
    (hc : q.concurreAlgunaExcepcion = false) : q.cuotaDeducible = 0 := by
  rw [sinExcepcionSeDeduceLaParteNoAfecta q hc]
  unfold CuotaSoportadaEnOro.parteNoDeducible
  rw [h, aplicarPB_deCienPorCien]
  exact Nat.sub_self _

/-- [LIVA 140 cuarter.Dos.1.º] Con la renuncia del proveedor la cuota soportada en la adquisición del oro
es deducible aunque el oro se entregue exento. -/
example :
    ({ cuotaSoportada := euros 210, porcentajeDeUtilizacionEnEntregasExentasDeOroPB := 10000
       elProveedorRenuncioALaExencionDel140TerUno := true } : CuotaSoportadaEnOro).cuotaDeducible
      = euros 210 := by
  decide

/-- [LIVA 140 cuarter.Uno] La misma cuota sin la renuncia del proveedor y con utilización total en
entregas exentas no se deduce. -/
example :
    ({ cuotaSoportada := euros 210, porcentajeDeUtilizacionEnEntregasExentasDeOroPB := 10000 } :
        CuotaSoportadaEnOro).cuotaDeducible = 0 := by
  decide

/-- [LIVA 140 cuarter.Uno] La no deducibilidad es proporcional a la utilización: con el 40 por 100 de
utilización en entregas exentas se deduce el 60 por 100 de la cuota. -/
example :
    ({ cuotaSoportada := euros 100, porcentajeDeUtilizacionEnEntregasExentasDeOroPB := 4000 } :
        CuotaSoportadaEnOro).cuotaDeducible = euros 60 := by
  decide

/-- [LIVA 140 cuarter.Dos.3.º] Los servicios de cambio de forma, peso o ley del oro generan derecho a
deducir su cuota. -/
theorem elCambioDeFormaPesoOLeyEsDeducible :
    ({ cuotaSoportada := euros 50, porcentajeDeUtilizacionEnEntregasExentasDeOroPB := 10000
       esServicioDeCambioDeFormaPesoOLey := true } : CuotaSoportadaEnOro).cuotaDeducible
      = euros 50 := by
  decide

/-- [LIVA 140 cuarter.Dos.2.º] La cuota soportada por oro que no reunía los requisitos al importarse y se
transformó después es deducible. -/
theorem elOroTransformadoDespuesEsDeducible :
    ({ cuotaSoportada := euros 84, porcentajeDeUtilizacionEnEntregasExentasDeOroPB := 10000
       noReuniaLosRequisitosAlAdquirirOImportarYSeTransformoEnOroDeInversion := true } :
        CuotaSoportadaEnOro).cuotaDeducible = euros 84 := by
  decide

/-- [LIVA 140 cuarter.Tres] El productor directo o por transformación deduce las cuotas soportadas por la
adquisición o importación de bienes y servicios vinculados con esa producción o transformación. -/
theorem elProductorDirectoDeduceLasCuotasVinculadas :
    ({ cuotaSoportada := euros 1000, porcentajeDeUtilizacionEnEntregasExentasDeOroPB := 10000
       elEmpresarioLoProdujoDirectamenteOLoObtuvoPorTransformacion := true } :
        CuotaSoportadaEnOro).cuotaDeducible = euros 1000 := by
  decide

/-- Aritmética de la deducción del oro: sin excepción, la cuota deducible más la parte no deducible
reconstruye la cuota soportada. -/
theorem laParteDeducibleYLaNoDeducibleSumanLaCuota (q : CuotaSoportadaEnOro)
    (h : q.concurreAlgunaExcepcion = false)
    (hpb : q.porcentajeDeUtilizacionEnEntregasExentasDeOroPB ≤ 10000) :
    q.cuotaDeducible + q.parteNoDeducible = q.cuotaSoportada := by
  rw [sinExcepcionSeDeduceLaParteNoAfecta q h]
  exact Nat.sub_add_cancel (aplicarPB_le_self _ _ hpb)

/-! ### Artículo 140 sexies. Conservación de las facturas -/

/-- [LIVA 140 sexies] Los empresarios y profesionales que realicen operaciones que tengan por objeto oro de
inversión deben conservar las copias de las facturas y los registros de esas operaciones durante cinco
años. -/
def aniosDeConservacionDeFacturasYRegistros : Nat := 5

/-- [LIVA 140 sexies] ¿Se ha conservado durante el plazo de cinco años? -/
def conservaDuranteElPlazoLegal (anios : Nat) : Bool :=
  decide (aniosDeConservacionDeFacturasYRegistros ≤ anios)

/-- [LIVA 140 sexies] Predicado de conservación durante el plazo legal. -/
def ConservaDuranteElPlazoLegal (anios : Nat) : Prop := conservaDuranteElPlazoLegal anios = true

instance : DecidablePred ConservaDuranteElPlazoLegal :=
  fun anios => inferInstanceAs (Decidable (conservaDuranteElPlazoLegal anios = true))

example : ConservaDuranteElPlazoLegal 5 := by decide
example : ¬ ConservaDuranteElPlazoLegal 4 := by decide

/-- [LIVA 140 sexies] El plazo es de cinco años: cuatro no bastan y cinco sí. -/
theorem elPlazoDeConservacionEsDeCincoAnios :
    aniosDeConservacionDeFacturasYRegistros = 5 ∧
      conservaDuranteElPlazoLegal 4 = false ∧ conservaDuranteElPlazoLegal 5 = true := by
  decide

/-! ## Capítulo VI. Régimen especial de las agencias de viajes (arts. 141 a 147) -/

/-! ### Artículo 141. Ámbito del régimen especial -/

/-- [LIVA 141.Uno.1.º] y [LIVA 141.Uno.2.º] Sujetos a los que se aplica el régimen especial. -/
inductive ClaseDeSujeto where
  /-- Número 1.º: agencia de viajes. -/
  | agenciaDeViajes
  /-- Número 2.º: organizador de circuitos turísticos. -/
  | organizadorDeCircuitosTuristicos
  /-- Número 2.º: cualquier otro empresario o profesional en el que concurran las circunstancias del
  número anterior. -/
  | otroEmpresarioOProfesional
  deriving Repr, DecidableEq

/-- [LIVA 141.Uno.1.º] Párrafo segundo: se considerarán viajes los servicios de hospedaje o transporte
prestados conjuntamente o por separado y, en su caso, con otros de carácter accesorio o complementario de
los mismos. -/
inductive ClaseDeViaje where
  /-- Hospedaje prestado por separado. -/
  | hospedaje
  /-- Transporte prestado por separado. -/
  | transporte
  /-- Hospedaje y transporte prestados conjuntamente. -/
  | hospedajeYTransporte
  /-- Servicio accesorio o complementario del hospedaje o del transporte. -/
  | accesorioOComplementarioDeHospedajeOTransporte
  /-- Servicio que no es hospedaje, transporte ni accesorio o complementario de ellos. -/
  | otroServicio
  deriving Repr, DecidableEq

/-- [LIVA 141.Uno.1.º] Predicado de viaje. -/
def ClaseDeViaje.esViaje : ClaseDeViaje → Bool
  | .otroServicio => false
  | _ => true

/-- [LIVA 141.Uno.1.º] Predicado de servicio que constituye viaje. -/
def EsViaje (c : ClaseDeViaje) : Prop := c.esViaje = true

instance : DecidablePred EsViaje :=
  fun c => inferInstanceAs (Decidable (c.esViaje = true))

example : EsViaje .hospedaje := by decide
example : EsViaje .accesorioOComplementarioDeHospedajeOTransporte := by decide
example : ¬ EsViaje .otroServicio := by decide

/-- [LIVA 141.Dos] Medio con el que se presta cada servicio del viaje. -/
inductive MedioDelServicio where
  /-- Medio de transporte o de hostelería propio. -/
  | propio
  /-- Bien entregado o servicio prestado por otro empresario o profesional. -/
  | ajeno
  deriving Repr, DecidableEq

/-- [LIVA 141.Dos] El régimen especial sólo se aplica respecto de los servicios prestados mediante medios
ajenos. -/
def seAplicaALoServicio : MedioDelServicio → Bool
  | .propio => false
  | .ajeno => true

example : seAplicaALoServicio .ajeno = true := by decide
example : seAplicaALoServicio .propio = false := by decide

/-- [LIVA 141] Datos de una operación de una agencia de viajes. -/
structure OperacionDeAgencia where
  /-- Sujeto que realiza la operación ([LIVA 141.Uno]). -/
  claseDeSujeto : ClaseDeSujeto := .agenciaDeViajes
  /-- Clase del servicio prestado ([LIVA 141.Uno.1.º], párrafo segundo). -/
  claseDeViaje : ClaseDeViaje := .hospedaje
  /-- [LIVA 141.Uno.1.º] La agencia actúa en nombre propio respecto de los viajeros. -/
  actuaEnNombrePropioRespectoDeLosViajeros : Bool := false
  /-- [LIVA 141.Uno.1.º] Utiliza en la realización del viaje bienes entregados o servicios prestados por
  otros empresarios o profesionales. -/
  utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales : Bool := false
  /-- [LIVA 141.Dos] Utiliza exclusivamente medios de transporte o de hostelería propios. -/
  utilizaExclusivamenteMediosDeTransporteOHosteleriaPropios : Bool := false
  /-- [LIVA 147] El sujeto pasivo aplica el régimen general operación por operación. -/
  seAcogeAlRegimenGeneralOperacionPorOperacion : Bool := false
  /-- [LIVA 147] El destinatario del servicio es empresario o profesional con derecho a la deducción o a
  la devolución del Impuesto. -/
  elDestinatarioEsEmpresarioOProfesionalConDerechoALaDeduccionOLaDevolucion : Bool := false
  /-- [LIVA 147] La opción se ejerce en la forma que se establezca reglamentariamente. -/
  cumpleLaFormaReglamentaria : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 141.Uno.1.º] Circunstancias del número 1.º: la agencia actúa en nombre propio respecto de los
viajeros y utiliza bienes entregados o servicios prestados por otros empresarios o profesionales, en un
viaje del párrafo segundo y sin utilizar exclusivamente medios propios ([LIVA 141.Dos]). -/
def OperacionDeAgencia.comprendidaEnEl141Uno (o : OperacionDeAgencia) : Bool :=
  o.claseDeViaje.esViaje && o.actuaEnNombrePropioRespectoDeLosViajeros &&
    o.utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales &&
    !o.utilizaExclusivamenteMediosDeTransporteOHosteleriaPropios

/-- [LIVA 141.Uno.2.º] Las circunstancias del número 1.º alcanzan a los organizadores de circuitos
turísticos y a cualquier empresario o profesional: la clase de sujeto no restringe el régimen especial. -/
theorem cualquierEmpresarioConLasCircunstanciasDel141Uno (s : ClaseDeSujeto)
    (o : OperacionDeAgencia) :
    ({ o with claseDeSujeto := s } : OperacionDeAgencia).comprendidaEnEl141Uno
      = o.comprendidaEnEl141Uno := by
  cases s <;> rfl

/-- [LIVA 141.Dos] Con medios exclusivamente propios no se aplica el régimen especial. -/
theorem losMediosExclusivamentePropiosQuedanFueraDelRegimenEspecial :
    ({ claseDeViaje := .transporte, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true
       utilizaExclusivamenteMediosDeTransporteOHosteleriaPropios := true } :
        OperacionDeAgencia).comprendidaEnEl141Uno = false := by
  decide

/-- [LIVA 141.Dos] Con medios propios y ajenos la operación entra en el régimen especial solo por los
servicios prestados con medios ajenos. -/
theorem losMediosMixtosEntranSoloPorLaParteAjena :
    ({ claseDeViaje := .hospedajeYTransporte, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true
       utilizaExclusivamenteMediosDeTransporteOHosteleriaPropios := false } :
        OperacionDeAgencia).comprendidaEnEl141Uno = true := by
  decide

/-- [LIVA 141.Uno.1.º] Sin actuar en nombre propio respecto de los viajeros no hay régimen especial: la
mediación en nombre ajeno no queda comprendida. -/
theorem sinNombrePropioNoHayRegimenEspecial :
    ({ claseDeViaje := .hospedaje, utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true } :
        OperacionDeAgencia).comprendidaEnEl141Uno = false := by
  decide

/-- [LIVA 141.Uno.1.º] Párrafo segundo: un servicio que no es hospedaje, transporte ni accesorio o
complementario de ellos no es viaje. -/
theorem elServicioAjenoAlViajeNoEntra :
    ({ claseDeViaje := .otroServicio, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true } :
        OperacionDeAgencia).comprendidaEnEl141Uno = false := by
  decide

/-- [LIVA 147] La opción por el régimen general exige que el destinatario sea empresario o profesional con
derecho a la deducción o a la devolución y que se cumpla la forma reglamentaria. -/
def OperacionDeAgencia.procedeLaOpcionDel147 (o : OperacionDeAgencia) : Bool :=
  o.elDestinatarioEsEmpresarioOProfesionalConDerechoALaDeduccionOLaDevolucion &&
    o.cumpleLaFormaReglamentaria

/-- [LIVA 147] La opción se ejerce operación por operación sobre los servicios con destinatario empresario o
profesional. -/
def OperacionDeAgencia.aplicaLaOpcionDel147 (o : OperacionDeAgencia) : Bool :=
  o.seAcogeAlRegimenGeneralOperacionPorOperacion && o.procedeLaOpcionDel147

/-- [LIVA 141] y [LIVA 147] Régimen aplicable a la operación de la agencia. -/
inductive RegimenDeLaAgencia where
  /-- [LIVA 141.Uno] Régimen especial de las agencias de viajes. -/
  | especial
  /-- [LIVA 147] Régimen general del Impuesto, por la opción operación por operación. -/
  | general
  /-- La operación no está comprendida en el régimen especial. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIVA 141] y [LIVA 147] Regimen aplicable: el especial si la operación está comprendida y no se opta por
el general; el general si se opta en los términos del art. 147; y ninguno si la operación no está
comprendida. -/
def OperacionDeAgencia.regimenAplicable (o : OperacionDeAgencia) : RegimenDeLaAgencia :=
  if o.comprendidaEnEl141Uno then
    if o.aplicaLaOpcionDel147 then .general else .especial
  else .ninguno

example :
    ({ claseDeViaje := .hospedaje, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true } :
        OperacionDeAgencia).regimenAplicable = .especial := by
  decide

/-- [LIVA 147] Con destinatario empresario o profesional con derecho a la deducción y opción ejercida, la
operación va por el régimen general. -/
theorem el147LlevaAlRegimenGeneral :
    ({ claseDeViaje := .hospedaje, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true
       seAcogeAlRegimenGeneralOperacionPorOperacion := true
       elDestinatarioEsEmpresarioOProfesionalConDerechoALaDeduccionOLaDevolucion := true } :
        OperacionDeAgencia).regimenAplicable = .general := by
  decide

/-- [LIVA 147] Si el destinatario no tiene derecho a la deducción o a la devolución, la opción no procede y
la operación sigue en el régimen especial. -/
theorem sinDerechoADeduccionNoProcedeLaOpcionDel147 :
    ({ claseDeViaje := .hospedaje, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true
       seAcogeAlRegimenGeneralOperacionPorOperacion := true
       elDestinatarioEsEmpresarioOProfesionalConDerechoALaDeduccionOLaDevolucion := false } :
        OperacionDeAgencia).regimenAplicable = .especial := by
  decide

/-- [LIVA 147] La opción del art. 147 es operación por operación: ejercitarla en una no altera las demás. -/
theorem laOpcionDel147EsOperacionPorOperacion :
    ({ claseDeViaje := .hospedaje, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true
       seAcogeAlRegimenGeneralOperacionPorOperacion := true
       elDestinatarioEsEmpresarioOProfesionalConDerechoALaDeduccionOLaDevolucion := true } :
        OperacionDeAgencia).regimenAplicable = .general ∧
      ({ claseDeViaje := .transporte, actuaEnNombrePropioRespectoDeLosViajeros := true
         utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true } :
          OperacionDeAgencia).regimenAplicable = .especial := by
  decide

/-- [LIVA 141] Sin opción por el régimen general, la operación comprendida se somete al régimen especial. -/
theorem regimenEspecialDeLaAgenciaPorDefecto (o : OperacionDeAgencia)
    (h : o.comprendidaEnEl141Uno = true) (ho : o.aplicaLaOpcionDel147 = false) :
    o.regimenAplicable = .especial := by
  unfold OperacionDeAgencia.regimenAplicable
  rw [ite_eq_left h, ite_eq_right (by rw [ho]; simp)]

/-- [LIVA 141] Una operación no comprendida no tiene régimen especial ni opción que ejercer. -/
theorem fueraDel141UnoNoHayRegimen (o : OperacionDeAgencia)
    (h : o.comprendidaEnEl141Uno = false) : o.regimenAplicable = .ninguno := by
  unfold OperacionDeAgencia.regimenAplicable
  rw [ite_eq_right (by rw [h]; simp)]

/-! ### Artículo 142. Repercusión del impuesto -/

/-- [LIVA 142] En las operaciones del régimen especial los sujetos pasivos no están obligados a consignar
en factura separadamente la cuota repercutida, que se entiende comprendida en el precio de la operación. -/
def obligadoAConsignarSeparadamenteLaCuota : RegimenDeLaAgencia → Bool
  | .especial => false
  | _ => true

/-- [LIVA 142] La dispensa de consignar la cuota es propia del régimen especial. -/
theorem el142SoloDispensaEnElRegimenEspecial :
    obligadoAConsignarSeparadamenteLaCuota .especial = false ∧
      obligadoAConsignarSeparadamenteLaCuota .general = true := by
  decide

/-- [LIVA 142] Sin obligación de consignar la cuota, esta se entiende comprendida en el precio de la
operación. -/
theorem laCuotaSeEntiendeComprendidaEnElPrecio (o : OperacionDeAgencia)
    (h : o.comprendidaEnEl141Uno = true) (ho : o.aplicaLaOpcionDel147 = false) :
    obligadoAConsignarSeparadamenteLaCuota o.regimenAplicable = false := by
  rw [regimenEspecialDeLaAgenciaPorDefecto o h ho]
  rfl

/-! ### Artículo 143. Exenciones -/

/-- [LIVA 143] Lugar en que se realizan las entregas de bienes o prestaciones de servicios adquiridas en
beneficio del viajero. -/
inductive LugarDeLasAdquisiciones where
  /-- Se realizan fuera de la Comunidad. -/
  | integramenteFueraDeLaComunidad
  /-- Se realizan en el territorio de la Comunidad. -/
  | integramenteEnLaComunidad
  /-- Se realizan sólo parcialmente fuera de la Comunidad. -/
  | parcialmenteFueraDeLaComunidad
  deriving Repr, DecidableEq

/-- [LIVA 143] Datos del servicio de la agencia sometido al régimen especial. -/
structure ServicioDeAgencia where
  /-- Lugar de realización de las adquisiciones en beneficio del viajero. -/
  lugar : LugarDeLasAdquisiciones := .integramenteEnLaComunidad
  /-- Importe total de la prestación de servicios de la agencia. -/
  importeTotalDeLaPrestacion : Centimos := 0
  /-- Importe de las adquisiciones realizadas fuera de la Comunidad. -/
  importeDeLasAdquisicionesRealizadasFueraDeLaComunidad : Centimos := 0
  /-- Importe total de las adquisiciones en beneficio del viajero. -/
  importeTotalDeLasAdquisicionesEnBeneficioDelViajero : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 143] Están exentos los servicios de las agencias cuando las entregas de bienes o prestaciones de
servicios adquiridas en beneficio del viajero se realicen fuera de la Comunidad. -/
def ServicioDeAgencia.exentaPorEl143 (s : ServicioDeAgencia) : Bool :=
  match s.lugar with
  | .integramenteFueraDeLaComunidad => true
  | _ => false

/-- [LIVA 143] Predicado de exención del art. 143. -/
def EsServicioExentoDel143 (s : ServicioDeAgencia) : Prop := s.exentaPorEl143 = true

instance : DecidablePred EsServicioExentoDel143 :=
  fun s => inferInstanceAs (Decidable (s.exentaPorEl143 = true))

example : EsServicioExentoDel143 { lugar := .integramenteFueraDeLaComunidad } := by decide
example : ¬ EsServicioExentoDel143 { lugar := .integramenteEnLaComunidad } := by decide

/-- [LIVA 143] Párrafo segundo: si las adquisiciones se realizan sólo parcialmente fuera de la Comunidad,
únicamente goza de exención la parte de la prestación correspondiente a las efectuadas fuera de dicho
territorio.

Interpretación: el párrafo segundo enuncia la regla como una exención de «la parte de la prestación de
servicios de la agencia correspondiente a las efectuadas fuera de dicho territorio», sin fijar cómo se
cuantifica esa parte. Se fija por prorrata de exención, en proporción al importe de las adquisiciones
realizadas fuera de la Comunidad sobre el total de las adquiridas en beneficio del viajero, que es la
magnitud a la que atiende el párrafo primero para decidir la exención.
Caso: una prestación de 1.000 euros con 800 euros de adquisiciones en beneficio del viajero, de los que
400 se realizan fuera de la Comunidad, deja exentos 500 euros; con 200 euros fuera, 250 euros.
Fuente: [LIVA 143], párrafo segundo, leído con el párrafo primero del mismo precepto, que atiende al lugar
de realización de las adquisiciones.

Sin adquisiciones en beneficio del viajero no hay base de prorrata: la parte exenta es cero en lugar de
dividir por cero. -/
def ServicioDeAgencia.parteExentaDeLaPrestacion (s : ServicioDeAgencia) : Centimos :=
  match s.lugar with
  | .integramenteFueraDeLaComunidad => s.importeTotalDeLaPrestacion
  | .integramenteEnLaComunidad => 0
  | .parcialmenteFueraDeLaComunidad =>
      if s.importeTotalDeLasAdquisicionesEnBeneficioDelViajero = 0 then 0
      else
        (s.importeTotalDeLaPrestacion * s.importeDeLasAdquisicionesRealizadasFueraDeLaComunidad) /
          s.importeTotalDeLasAdquisicionesEnBeneficioDelViajero

/-- [LIVA 143] Si todas las adquisiciones se realizan fuera de la Comunidad, la prestación está exenta
íntegramente. -/
theorem fueraDeLaComunidadLaPrestacionEstaExentaIntegramente :
    ({ lugar := .integramenteFueraDeLaComunidad, importeTotalDeLaPrestacion := euros 1000 } :
        ServicioDeAgencia).parteExentaDeLaPrestacion = euros 1000 := by
  decide

/-- [LIVA 143] Si las adquisiciones se realizan en la Comunidad, no hay parte exenta. -/
theorem enLaComunidadNoHayParteExenta :
    ({ lugar := .integramenteEnLaComunidad, importeTotalDeLaPrestacion := euros 1000
       importeDeLasAdquisicionesRealizadasFueraDeLaComunidad := 0
       importeTotalDeLasAdquisicionesEnBeneficioDelViajero := euros 500 } :
        ServicioDeAgencia).parteExentaDeLaPrestacion = 0 := by
  decide

/-- [LIVA 143] Párrafo segundo: con la mitad de las adquisiciones fuera de la Comunidad se exime la mitad de
la prestación. -/
theorem laParteExentaEsProporcionalALasAdquisicionesFuera :
    ({ lugar := .parcialmenteFueraDeLaComunidad, importeTotalDeLaPrestacion := euros 1000
       importeDeLasAdquisicionesRealizadasFueraDeLaComunidad := euros 400
       importeTotalDeLasAdquisicionesEnBeneficioDelViajero := euros 800 } :
        ServicioDeAgencia).parteExentaDeLaPrestacion = euros 500 := by
  decide

/-- [LIVA 143] La exención parcial no se extiende a la prestación realizada en la Comunidad: con una cuarta
parte de adquisiciones fuera solo se exime la cuarta parte. -/
theorem laExencionParcialNoAlcanzaALaParteComunitaria :
    ({ lugar := .parcialmenteFueraDeLaComunidad, importeTotalDeLaPrestacion := euros 1000
       importeDeLasAdquisicionesRealizadasFueraDeLaComunidad := euros 200
       importeTotalDeLasAdquisicionesEnBeneficioDelViajero := euros 800 } :
        ServicioDeAgencia).parteExentaDeLaPrestacion = euros 250 := by
  decide

/-- [LIVA 143] Párrafo segundo: sin adquisiciones en beneficio del viajero no hay base de prorrata y la
parte exenta es cero, sin dividir por cero. -/
theorem sinAdquisicionesEnBeneficioDelViajeroNoHayParteExenta :
    ({ lugar := .parcialmenteFueraDeLaComunidad, importeTotalDeLaPrestacion := euros 1000
       importeDeLasAdquisicionesRealizadasFueraDeLaComunidad := 0
       importeTotalDeLasAdquisicionesEnBeneficioDelViajero := 0 } :
        ServicioDeAgencia).parteExentaDeLaPrestacion = 0 := by
  decide

/-- [LIVA 143] La exención del art. 143 y la exención plena del art. 143 son la misma regla: solo se exime
lo que se realiza fuera de la Comunidad. -/
theorem soloSeEximeLoRealizadoFueraDeLaComunidad (s : ServicioDeAgencia) :
    s.exentaPorEl143 = true → s.parteExentaDeLaPrestacion = s.importeTotalDeLaPrestacion := by
  intro h
  unfold ServicioDeAgencia.exentaPorEl143 at h
  cases hl : s.lugar <;> simp [ServicioDeAgencia.parteExentaDeLaPrestacion, hl] at h ⊢

/-! ### Artículo 144. Lugar de realización del hecho imponible -/

/-- [LIVA 144] Sede de la actividad económica de la agencia y establecimiento permanente desde donde efectúa
la operación. -/
structure SedeDeLaAgencia where
  /-- Territorio donde la agencia tiene establecida la sede de su actividad económica. -/
  sedeDeLaActividadEconomicaEn : TerritorioIVA := .tai
  /-- La agencia posee un establecimiento permanente desde donde efectúa la operación. -/
  tieneEstablecimientoPermanenteDesdeDondeEfectuaLaOperacion : Bool := false
  /-- Territorio del establecimiento permanente. -/
  territorioDelEstablecimientoPermanente : TerritorioIVA := .tai
  deriving Repr, DecidableEq

/-- [LIVA 144] La prestación se entiende realizada en el lugar donde la agencia tenga establecida la sede de
su actividad económica o posea un establecimiento permanente desde donde efectúe la operación. -/
def SedeDeLaAgencia.lugarDeRealizacion (s : SedeDeLaAgencia) : TerritorioIVA :=
  if s.tieneEstablecimientoPermanenteDesdeDondeEfectuaLaOperacion then
    s.territorioDelEstablecimientoPermanente
  else s.sedeDeLaActividadEconomicaEn

/-- [LIVA 144] Con establecimiento permanente desde donde se efectúa la operación, el lugar de realización es
el del establecimiento. -/
theorem conEstablecimientoPermanenteElLugarEsElSuyo :
    ({ sedeDeLaActividadEconomicaEn := .tai
       tieneEstablecimientoPermanenteDesdeDondeEfectuaLaOperacion := true
       territorioDelEstablecimientoPermanente := .otroEstadoMiembroUE } :
        SedeDeLaAgencia).lugarDeRealizacion = .otroEstadoMiembroUE := by
  decide

/-- [LIVA 144] Sin establecimiento permanente, el lugar de realización es el de la sede de la actividad
económica. -/
theorem sinEstablecimientoElLugarEsLaSede :
    ({ sedeDeLaActividadEconomicaEn := .tai } : SedeDeLaAgencia).lugarDeRealizacion = .tai := by
  decide

/-- [LIVA 144] Párrafo primero: las operaciones respecto de cada viajero son una prestación de servicios
única aunque se le proporcionen varias entregas o servicios. -/
def numeroDePrestacionesPorViajero (_numeroDeEntregasOServiciosDelViaje : Nat) : Nat := 1

/-- [LIVA 144] Párrafo primero: un viaje con tres entregas o servicios es una sola prestación. -/
example : numeroDePrestacionesPorViajero 3 = 1 := by decide

/-- [LIVA 144] Párrafo primero: la unidad de la prestación no depende de cuántos servicios comprenda el
viaje. -/
example : numeroDePrestacionesPorViajero 1 = numeroDePrestacionesPorViajero 17 := by decide

/-! ### Artículo 145. La base imponible -/

/-- [LIVA 145.Uno] Datos del margen bruto de la agencia, con la exclusión de las operaciones exentas del
art. 143 y de los bienes y servicios empleados en ellas. -/
structure MargenBrutoDeLaAgencia where
  /-- [LIVA 145.Uno] y [LIVA 142] Precio total cobrado al cliente, con el Impuesto sobre el Valor Añadido
  incluido: el art. 142 exime de consignar la cuota separada en factura y la entiende comprendida en el
  precio de la operación. La minoración en la cuota de `baseImponibleDeLaAgencia` es la que deja la base
  en la cantidad «excluido el Impuesto sobre el Valor Añadido que grave la operación» del art. 145.Uno. -/
  cantidadTotalCargadaAlCliente : Centimos := 0
  /-- Importe efectivo, impuestos incluidos, de las entregas y prestaciones adquiridas para el viaje que
  redundan directamente en beneficio del viajero. -/
  importeEfectivoDeLasAdquisicionesConImpuestosIncluidos : Centimos := 0
  /-- Cantidades correspondientes a las operaciones exentas del art. 143. -/
  importeDeLasOperacionesExentasDel143 : Centimos := 0
  /-- Importe de los bienes o servicios utilizados para realizar las operaciones exentas del art. 143. -/
  importeDeLasAdquisicionesEmpleadasEnLasOperacionesExentas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 145.Uno] Margen bruto de la agencia: la diferencia entre la cantidad total cargada al cliente
—el precio con el Impuesto incluido del art. 142— y el importe efectivo, impuestos incluidos, de las
adquisiciones que redundan directamente en beneficio del viajero, sin computar las operaciones exentas del
art. 143 ni los bienes y servicios empleados en ellas. La diferencia sigue conteniendo el Impuesto, que la
minoración de `baseImponibleDeLaAgencia` extrae hasta dejar la base «excluido el Impuesto» del art. 145.Uno. -/
def MargenBrutoDeLaAgencia.margenBruto (m : MargenBrutoDeLaAgencia) : Centimos :=
  (m.cantidadTotalCargadaAlCliente - m.importeDeLasOperacionesExentasDel143) -
    (m.importeEfectivoDeLasAdquisicionesConImpuestosIncluidos -
      m.importeDeLasAdquisicionesEmpleadasEnLasOperacionesExentas)

/-- [LIVA 145.Uno] Base imponible: el margen bruto de la agencia, minorado en la cuota del Impuesto
correspondiente a dicho margen salvo que se lea que el margen ya excluye el Impuesto
(`Criterios.margenDeAgenciaYaExcluyeLaCuota`). -/
def baseImponibleDeLaAgencia (m : MargenBrutoDeLaAgencia) (tipo : PuntosBasicos)
    (c : Criterios := {}) : Centimos :=
  if c.margenDeAgenciaYaExcluyeLaCuota then m.margenBruto
  else (m.margenBruto * 10000) / (10000 + tipo)

/-- [LIVA 145.Uno] Con la lectura adoptada, la base es el margen bruto minorado en la cuota del Impuesto que
grava el margen. -/
theorem baseImponibleDeLaAgencia_conMinoracion (m : MargenBrutoDeLaAgencia) (tipo : PuntosBasicos) :
    baseImponibleDeLaAgencia m tipo
      = (m.margenBruto * 10000) / (10000 + tipo) := by
  simp [baseImponibleDeLaAgencia]

/-- [LIVA 145.Uno] Con la lectura de que el margen cargado al cliente ya excluye el Impuesto, la base es el
margen bruto. -/
theorem baseImponibleDeLaAgencia_sinMinoracion (m : MargenBrutoDeLaAgencia) (tipo : PuntosBasicos) :
    baseImponibleDeLaAgencia m tipo { margenDeAgenciaYaExcluyeLaCuota := true } = m.margenBruto := by
  unfold baseImponibleDeLaAgencia
  rw [ite_eq_left rfl]

/-- [LIVA 145.Uno] La base imponible de la agencia nunca supera el margen bruto. -/
theorem laBaseImponibleDeLaAgenciaNoSuperaElMargen (m : MargenBrutoDeLaAgencia)
    (tipo : PuntosBasicos) : baseImponibleDeLaAgencia m tipo ≤ m.margenBruto := by
  rw [baseImponibleDeLaAgencia_conMinoracion]
  simpa [baseImponiblePorMargen, margenDeBeneficio] using
    baseImponiblePorMargen_le_margen m.margenBruto 0 tipo

/-- [LIVA 145.Uno] Un viaje por el que se cobran al cliente 1.210 euros —precio total con el Impuesto
incluido del art. 142— con 1.000 euros de adquisiciones a terceros tiene 210 euros de margen bruto, que
todavía comprenden la cuota; la minoración deja la base «excluido el Impuesto» del art. 145.Uno en 173 euros
y 55 céntimos al 21 por 100. -/
example :
    baseImponibleDeLaAgencia
        { cantidadTotalCargadaAlCliente := euros 1210
          importeEfectivoDeLasAdquisicionesConImpuestosIncluidos := euros 1000 } 2100
      = 17355 := by
  decide

/-- [LIVA 145.Uno] El margen bruto descuenta las operaciones exentas del art. 143 y los bienes y servicios
empleados en ellas. -/
theorem elMargenBrutoDescuentaLoExentoDel143 :
    ({ cantidadTotalCargadaAlCliente := euros 1000
       importeEfectivoDeLasAdquisicionesConImpuestosIncluidos := euros 800
       importeDeLasOperacionesExentasDel143 := euros 300
       importeDeLasAdquisicionesEmpleadasEnLasOperacionesExentas := euros 260 } :
        MargenBrutoDeLaAgencia).margenBruto = euros 160 := by
  decide

/-- [LIVA 145.Uno] Párrafo tercero: servicios de otras agencias de viajes adquiridos por la agencia para su
utilización en la realización del viaje. -/
inductive ClaseDeServicioDeOtraAgencia where
  /-- Servicio prestado por otra agencia de viajes con la finalidad de realizar el viaje. -/
  | prestadoParaLaRealizacionDelViaje
  /-- Servicio de mediación prestado por una agencia minorista, en nombre y por cuenta de la mayorista, en la
  venta de viajes organizados por esta última. -/
  | mediacionDeLaMinoristaEnNombreYPorCuentaDeLaMayorista
  deriving Repr, DecidableEq

/-- [LIVA 145.Uno] Párrafo tercero: se consideran adquiridos para la utilización en el viaje los servicios
prestados por otras agencias de viajes con esa finalidad, excepto los servicios de mediación prestados por las
agencias minoristas, en nombre y por cuenta de las mayoristas, en la venta de viajes organizados por estas
últimas. -/
def ClaseDeServicioDeOtraAgencia.computaEnElMargenBruto : ClaseDeServicioDeOtraAgencia → Bool
  | .prestadoParaLaRealizacionDelViaje => true
  | .mediacionDeLaMinoristaEnNombreYPorCuentaDeLaMayorista => false

example :
    ClaseDeServicioDeOtraAgencia.computaEnElMargenBruto .prestadoParaLaRealizacionDelViaje = true := by
  decide
example :
    ClaseDeServicioDeOtraAgencia.computaEnElMargenBruto
        .mediacionDeLaMinoristaEnNombreYPorCuentaDeLaMayorista = false := by
  decide

/-- [LIVA 145.Uno] Párrafo tercero: la mediación de la minorista en nombre y por cuenta de la mayorista no
reduce el margen bruto de la agencia, mientras que el servicio prestado por otra agencia para el viaje sí. -/
theorem laMediacionDeLaMinoristaNoReduceElMargenBruto :
    ClaseDeServicioDeOtraAgencia.computaEnElMargenBruto .prestadoParaLaRealizacionDelViaje = true ∧
      ClaseDeServicioDeOtraAgencia.computaEnElMargenBruto
        .mediacionDeLaMinoristaEnNombreYPorCuentaDeLaMayorista = false := by
  decide

/-- [LIVA 145.Dos] Gastos de la agencia que no se consideran prestados para la realización de un viaje. -/
inductive GastoDeLaAgencia where
  /-- Número 1.º: operaciones de compraventa o cambio de moneda extranjera. -/
  | compraventaOCambioDeMonedaExtranjera
  /-- Número 2.º: gastos de teléfono, télex, correspondencia y otros análogos. -/
  | telefonoTelexCorrespondenciaYAnalogos
  /-- Adquisición de bienes o servicios empleada en la realización del viaje. -/
  | adquisicionParaElViaje
  deriving Repr, DecidableEq

/-- [LIVA 145.Dos] Los gastos de los números 1.º y 2.º no se computan como adquiridos para la realización
del viaje. -/
def GastoDeLaAgencia.computaEnElMargenBruto : GastoDeLaAgencia → Bool
  | .adquisicionParaElViaje => true
  | _ => false

example : GastoDeLaAgencia.computaEnElMargenBruto .adquisicionParaElViaje = true := by decide
example : GastoDeLaAgencia.computaEnElMargenBruto .compraventaOCambioDeMonedaExtranjera = false := by
  decide
example : GastoDeLaAgencia.computaEnElMargenBruto .telefonoTelexCorrespondenciaYAnalogos = false := by
  decide

/-- [LIVA 145.Dos] El cambio de moneda extranjera y los gastos de teléfono, télex y correspondencia no
reducen el margen bruto de la agencia. -/
theorem losGastosDel145DosNoReducenElMargen :
    GastoDeLaAgencia.computaEnElMargenBruto .compraventaOCambioDeMonedaExtranjera = false ∧
      GastoDeLaAgencia.computaEnElMargenBruto .telefonoTelexCorrespondenciaYAnalogos = false := by
  decide

/-! ### Artículo 146. Deducciones -/

/-- [LIVA 146] Las agencias a las que se aplique el régimen especial practican sus deducciones por el
Título VIII, pero no pueden deducir el Impuesto soportado en las adquisiciones que, efectuadas para la
realización del viaje, redunden directamente en beneficio del viajero. -/
def puedeDeducirLaAgencia (redundaDirectamenteEnBeneficioDelViajero : Bool) : Bool :=
  !redundaDirectamenteEnBeneficioDelViajero

/-- [LIVA 146] Predicado de deducibilidad de la cuota soportada por la agencia. -/
def PuedeDeducirLaAgencia (b : Bool) : Prop := puedeDeducirLaAgencia b = true

instance : DecidablePred PuedeDeducirLaAgencia :=
  fun b => inferInstanceAs (Decidable (puedeDeducirLaAgencia b = true))

example : PuedeDeducirLaAgencia false := by decide
example : ¬ PuedeDeducirLaAgencia true := by decide

/-- [LIVA 146] La cuota soportada en una adquisición que redunda directamente en beneficio del viajero no es
deducible; la de un gasto general de la agencia, sí. -/
theorem el146SoloExcluyeLoQueRedundaEnElViajero :
    puedeDeducirLaAgencia true = false ∧ puedeDeducirLaAgencia false = true := by
  decide

/-! ### Artículo 147. Supuesto de no aplicación del régimen especial -/

/-- [LIVA 147] Por excepción al art. 141, y en la forma que se establezca reglamentariamente, los sujetos
pasivos pueden no aplicar el régimen especial y aplicar el régimen general, operación por operación,
respecto de los servicios cuyos destinatarios sean empresarios o profesionales con derecho a la deducción o
a la devolución del Impuesto. -/
def puedeNoAplicarseElRegimenEspecial (destinatarioEsEmpresarioOProfesional : Bool)
    (tieneDerechoALaDeduccionOLaDevolucion : Bool) (cumpleLaFormaReglamentaria : Bool) : Bool :=
  destinatarioEsEmpresarioOProfesional && tieneDerechoALaDeduccionOLaDevolucion &&
    cumpleLaFormaReglamentaria

/-- [LIVA 147] Predicado de no aplicación del régimen especial. -/
def PuedeNoAplicarseElRegimenEspecial (destinatarioEsEmpresarioOProfesional
    tieneDerechoALaDeduccionOLaDevolucion cumpleLaFormaReglamentaria : Bool) : Prop :=
  puedeNoAplicarseElRegimenEspecial destinatarioEsEmpresarioOProfesional
      tieneDerechoALaDeduccionOLaDevolucion cumpleLaFormaReglamentaria = true

instance (a b c : Bool) : Decidable (PuedeNoAplicarseElRegimenEspecial a b c) :=
  inferInstanceAs (Decidable (puedeNoAplicarseElRegimenEspecial a b c = true))

example : PuedeNoAplicarseElRegimenEspecial true true true := by decide
example : ¬ PuedeNoAplicarseElRegimenEspecial true false true := by decide

/-- [LIVA 147] La opción del art. 147 es operación por operación y exige destinatario empresario o
profesional con derecho a la deducción o a la devolución y la forma reglamentaria. -/
theorem el147ExigeDestinatarioConDerechoYFormaReglamentaria :
    puedeNoAplicarseElRegimenEspecial true true true = true ∧
      puedeNoAplicarseElRegimenEspecial true false true = false ∧
      puedeNoAplicarseElRegimenEspecial false true true = false ∧
      puedeNoAplicarseElRegimenEspecial true true false = false := by
  decide

/-- [LIVA 147] El art. 147 es una excepción al art. 141: la operación sigue comprendida en el régimen
especial, pero se le aplica el régimen general por la opción. -/
theorem laOpcionDel147NoSacaLaOperacionDelAmbito :
    ({ claseDeViaje := .hospedaje, actuaEnNombrePropioRespectoDeLosViajeros := true
       utilizaBienesOServiciosDeOtrosEmpresariosOProfesionales := true
       seAcogeAlRegimenGeneralOperacionPorOperacion := true
       elDestinatarioEsEmpresarioOProfesionalConDerechoALaDeduccionOLaDevolucion := true } :
        OperacionDeAgencia).comprendidaEnEl141Uno = true := by
  decide

/-! ## Capítulo IX. Régimen especial del grupo de entidades (arts. 163 quinquies a 163 nonies) -/

/-! ### Artículo 163 quinquies. Requisitos subjetivos del régimen especial del grupo de entidades -/

/-- [LIVA 163 quinquies] Datos de una entidad a los efectos del grupo de entidades. -/
structure Entidad where
  /-- Identificador de la entidad. -/
  identificador : Nat := 0
  /-- [LIVA 163 quinquies.Uno] La sede de actividad económica o el establecimiento permanente radica en el
  territorio de aplicación del Impuesto. -/
  sedeOEstablecimientoPermanenteEnElTAI : Bool := true
  /-- [LIVA 163 quinquies.Uno] Está firmemente vinculada con las demás entidades en los órdenes financiero,
  económico y de organización, en los términos del desarrollo reglamentario. -/
  firmementeVinculadaEnLosOrdenesFinancieroEconomicoYDeOrganizacion : Bool := true
  /-- [LIVA 163 quinquies.Dos.a)] Tiene personalidad jurídica propia. -/
  tienePersonalidadJuridicaPropia : Bool := true
  /-- [LIVA 163 quinquies.Dos.a)] Es un establecimiento permanente ubicado en el territorio de aplicación del
  Impuesto. -/
  esEstablecimientoPermanenteEnElTAI : Bool := false
  /-- [LIVA 163 quinquies.Dos.a)] Las participaciones están afectas a ese establecimiento permanente. -/
  participacionesAfectasAlEstablecimientoPermanente : Bool := false
  /-- [LIVA 163 quinquies.Dos.d)] Es dependiente de otra entidad establecida en el territorio de aplicación
  del Impuesto que reúne los requisitos para ser dominante. -/
  esDependienteDeOtraEntidadDelTAIConRequisitosDeDominante : Bool := false
  /-- [LIVA 163 quinquies.Dos] Es sociedad mercantil que no actúa como empresario o profesional. -/
  esSociedadMercantilQueNoActuaComoEmpresarioOProfesional : Bool := false
  /-- [LIVA 163 quinquies.Tres] Es empresario o profesional. -/
  esEmpresarioOProfesional : Bool := true
  /-- [LIVA 163 quinquies.Tres] Es establecimiento permanente, que nunca puede constituir por sí mismo una
  entidad dependiente. -/
  esEstablecimientoPermanente : Bool := false
  /-- [LIVA 163 septies.Tres] Al término del período de liquidación está en situación de concurso o en
  proceso de liquidación. -/
  enConcursoOEnProcesoDeLiquidacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 quinquies.Dos.b)] y [LIVA 163 quinquies.Dos.c)] Participación de la dominante: porcentaje
efectivo, directo o indirecto, en el capital y en los derechos de voto, y su mantenimiento durante todo el
año natural. -/
structure Participacion where
  /-- Porcentaje efectivo en el capital, en puntos básicos (`5001` = 50,01 por 100). -/
  efectivaEnElCapitalPB : PuntosBasicos := 0
  /-- Porcentaje efectivo en los derechos de voto, en puntos básicos. -/
  efectivaEnLosDerechosDeVotoPB : PuntosBasicos := 0
  /-- La participación se mantiene durante todo el año natural. -/
  seMantieneDuranteTodoElAnioNatural : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 163 quinquies.Dos.b)] Control efectivo a través de una participación, directa o indirecta, de más
del 50 por 100 en el capital o en los derechos de voto. -/
def Participacion.excedeElCincuentaPorCiento (p : Participacion) : Bool :=
  decide (5000 < p.efectivaEnElCapitalPB) || decide (5000 < p.efectivaEnLosDerechosDeVotoPB)

/-- [LIVA 163 quinquies.Dos.b)] y [LIVA 163 quinquies.Dos.c)] La participación reúne los requisitos de las
letras b) —más del 50 por 100 en el capital o en los derechos de voto— y c) —mantenimiento durante todo el
año natural—. -/
def Participacion.cumpleLasLetrasBYC (p : Participacion) : Bool :=
  p.excedeElCincuentaPorCiento && p.seMantieneDuranteTodoElAnioNatural

example :
    ({ efectivaEnElCapitalPB := 5001 } : Participacion).cumpleLasLetrasBYC = true := by decide
example :
    ({ efectivaEnElCapitalPB := 5000 } : Participacion).cumpleLasLetrasBYC = false := by decide

/-- [LIVA 163 quinquies.Dos.b)] El 50 por 100 exacto no basta: hacen falta más de 50 puntos porcentuales. -/
theorem elCincuentaPorCientoExactoNoDaControl :
    ({ efectivaEnElCapitalPB := 5000, efectivaEnLosDerechosDeVotoPB := 5000 } :
        Participacion).excedeElCincuentaPorCiento = false := by
  decide

/-- [LIVA 163 quinquies.Dos.b)] Basta superar el 50 por 100 en el capital o en los derechos de voto: no se
exige en ambos. -/
theorem bastaSuperarElCincuentaEnCapitalOEnVotos :
    ({ efectivaEnElCapitalPB := 4000, efectivaEnLosDerechosDeVotoPB := 7000 } :
        Participacion).excedeElCincuentaPorCiento = true := by
  decide

/-- [LIVA 163 quinquies.Dos.c)] Una participación que no se mantiene todo el año natural no sirve aunque
supere el 50 por 100. -/
theorem sinMantenimientoDuranteElAnioNoHayRequisitoC :
    ({ efectivaEnElCapitalPB := 9000, seMantieneDuranteTodoElAnioNatural := false } :
        Participacion).cumpleLasLetrasBYC = false := by
  decide

/-- [LIVA 163 quinquies.Dos] Requisitos de la entidad dominante: personalidad jurídica propia —con la salvedad
del establecimiento permanente respecto de las entidades cuyas participaciones le están afectas—, control
efectivo por más del 50 por 100 del capital o de los derechos de voto mantenido todo el año natural, sede en
el territorio de aplicación del Impuesto y no dependencia de otra entidad del territorio que reúna los
requisitos para ser dominante. -/
def Entidad.puedeSerDominante (e : Entidad) (p : Participacion) : Bool :=
  (e.tienePersonalidadJuridicaPropia ||
      (e.esEstablecimientoPermanenteEnElTAI && e.participacionesAfectasAlEstablecimientoPermanente)) &&
    p.cumpleLasLetrasBYC && e.sedeOEstablecimientoPermanenteEnElTAI &&
    !e.esDependienteDeOtraEntidadDelTAIConRequisitosDeDominante

/-- [LIVA 163 quinquies.Dos] Predicado de entidad que puede ser dominante. -/
def PuedeSerDominante (e : Entidad) (p : Participacion) : Prop := e.puedeSerDominante p = true

instance (p : Participacion) : DecidablePred fun e : Entidad => PuedeSerDominante e p :=
  fun e => inferInstanceAs (Decidable (e.puedeSerDominante p = true))

/-- [LIVA 163 quinquies.Dos] Sin personalidad jurídica propia no se puede ser dominante. -/
theorem sinPersonalidadJuridicaNoHayDominante :
    ({ tienePersonalidadJuridicaPropia := false } : Entidad).puedeSerDominante
        { efectivaEnElCapitalPB := 10000 } = false := by
  decide

/-- [LIVA 163 quinquies.Dos] El establecimiento permanente ubicado en el territorio puede ser dominante
respecto de las entidades cuyas participaciones le están afectas, pero no si no lo están. -/
theorem elEstablecimientoPermanentePuedeSerDominanteSiLasParticipacionesLeEstanAfectas :
    ({ tienePersonalidadJuridicaPropia := false, esEstablecimientoPermanenteEnElTAI := true
       participacionesAfectasAlEstablecimientoPermanente := true } : Entidad).puedeSerDominante
        { efectivaEnElCapitalPB := 6000 } = true ∧
      ({ tienePersonalidadJuridicaPropia := false, esEstablecimientoPermanenteEnElTAI := true
         participacionesAfectasAlEstablecimientoPermanente := false } : Entidad).puedeSerDominante
          { efectivaEnElCapitalPB := 6000 } = false := by
  decide

/-- [LIVA 163 quinquies.Dos] Una entidad dependiente de otra que reúne los requisitos para ser dominante no
puede ser dominante ella misma. -/
theorem laEntidadDependienteNoEsDominante :
    ({ esDependienteDeOtraEntidadDelTAIConRequisitosDeDominante := true } :
        Entidad).puedeSerDominante { efectivaEnElCapitalPB := 10000 } = false := by
  decide

/-- [LIVA 163 quinquies.Dos] Párrafo final: las sociedades mercantiles que no actúen como empresarios o
profesionales pueden ser entidad dominante si cumplen los requisitos. -/
theorem laSociedadMercantilNoEmpresariaPuedeSerDominante :
    ({ esEmpresarioOProfesional := false, esSociedadMercantilQueNoActuaComoEmpresarioOProfesional := true } :
        Entidad).puedeSerDominante { efectivaEnElCapitalPB := 10000 } = true := by
  decide

/-- [LIVA 163 quinquies.Tres] Requisitos de la entidad dependiente: ser empresario o profesional distinto de
la dominante, estar establecida en el territorio de aplicación del Impuesto, no ser establecimiento
permanente y estar participada con los requisitos de las letras b) y c) del apartado dos. -/
def esEntidadDependiente (dominante dependiente : Entidad) (p : Participacion) : Bool :=
  dependiente.esEmpresarioOProfesional && dependiente.sedeOEstablecimientoPermanenteEnElTAI &&
    !dependiente.esEstablecimientoPermanente &&
    dependiente.identificador != dominante.identificador && p.cumpleLasLetrasBYC

/-- [LIVA 163 quinquies.Tres] Predicado de entidad que puede ser dependiente. -/
def EsEntidadDependiente (dominante dependiente : Entidad) (p : Participacion) : Prop :=
  esEntidadDependiente dominante dependiente p = true

instance (dominante : Entidad) (p : Participacion) :
    DecidablePred fun dependiente : Entidad => EsEntidadDependiente dominante dependiente p :=
  fun d => inferInstanceAs (Decidable (esEntidadDependiente dominante d p = true))

/-- [LIVA 163 quinquies.Tres] En ningún caso un establecimiento permanente ubicado en el territorio puede
constituir por sí mismo una entidad dependiente. -/
theorem elEstablecimientoPermanenteNoEsDependiente :
    esEntidadDependiente { identificador := 0 }
        { identificador := 1, esEstablecimientoPermanente := true } { efectivaEnElCapitalPB := 10000 }
      = false := by
  decide

/-- [LIVA 163 quinquies.Tres] La entidad dependiente ha de ser distinta de la dominante. -/
theorem laDependienteNoEsLaPropiaDominante :
    esEntidadDependiente { identificador := 7 } { identificador := 7 }
        { efectivaEnElCapitalPB := 10000 } = false := by
  decide

/-- [LIVA 163 quinquies.Tres] Una entidad que no es empresario o profesional no puede ser dependiente. -/
theorem sinCondicionDeEmpresarioNoHayDependiente :
    esEntidadDependiente { identificador := 0 }
        { identificador := 1, esEmpresarioOProfesional := false } { efectivaEnElCapitalPB := 10000 }
      = false := by
  decide

/-- [LIVA 163 quinquies.Cuatro] Forma en que una entidad llega al grupo. -/
inductive FormaDeIncorporacion where
  /-- Se adquiere una participación como la de la letra b) del apartado dos. -/
  | adquisicionDeParticipacion (anioDeAdquisicion : Nat)
  /-- Entidad de nueva creación. -/
  | nuevaCreacion (anioDeConstitucion : Nat)
  /-- Entidad que ya formaba parte del grupo al iniciarse el régimen. -/
  | desdeElInicio (anioDeInicio : Nat)
  deriving Repr, DecidableEq

/-- [LIVA 163 quinquies.Cuatro] Año desde el que la entidad se integra en el grupo: el siguiente al de la
adquisición de la participación, y el de la constitución en las entidades de nueva creación, en ambos casos
siempre que se cumplan los restantes requisitos. -/
def anioDeIntegracion (f : FormaDeIncorporacion) (cumpleLosRestantesRequisitos : Bool) : Option Nat :=
  if cumpleLosRestantesRequisitos then
    match f with
    | .adquisicionDeParticipacion a => some (a + 1)
    | .nuevaCreacion c => some c
    | .desdeElInicio a => some a
  else none

example : anioDeIntegracion (.adquisicionDeParticipacion 2025) true = some 2026 := by decide
example : anioDeIntegracion (.nuevaCreacion 2025) true = some 2025 := by decide
example : anioDeIntegracion (.nuevaCreacion 2025) false = none := by decide

/-- [LIVA 163 quinquies.Cuatro] La entidad cuya participación se adquiere no se integra en el mismo año de la
adquisición, sino en el siguiente. -/
theorem laEntidadAdquiridaSeIntegraAlAnioSiguiente (a : Nat) :
    anioDeIntegracion (.adquisicionDeParticipacion a) true ≠ some a := by
  intro h
  simp [anioDeIntegracion] at h

/-- [LIVA 163 quinquies.Cuatro] La entidad de nueva creación se integra desde el momento de su constitución,
pero solo si se cumplen los restantes requisitos. -/
theorem laNuevaCreacionSeIntegraDesdeSuConstitucion (c : Nat) :
    anioDeIntegracion (.nuevaCreacion c) true = some c ∧
      anioDeIntegracion (.nuevaCreacion c) false = none := by
  simp [anioDeIntegracion]

/-- [LIVA 163 quinquies.Cinco] ¿Está la entidad dependiente en el grupo en un período de liquidación? La
pérdida de la condición de dependiente excluye del grupo con efecto desde el período de liquidación en que se
produce. -/
def estaEnElGrupoEnElPeriodo (periodoEnQuePierdeLaCondicion periodo : Nat) : Bool :=
  decide (periodo < periodoEnQuePierdeLaCondicion)

/-- [LIVA 163 quinquies.Cinco] La pérdida de la condición de dependiente excluye desde su propio período de
liquidación y en todos los posteriores. -/
theorem laPerdidaDeCondicionExcluyeDesdeSuPropioPeriodo (k p : Nat) :
    estaEnElGrupoEnElPeriodo k p = false ↔ k ≤ p := by
  unfold estaEnElGrupoEnElPeriodo
  rw [decide_eq_false_iff_not, Nat.not_lt]

/-- [LIVA 163 quinquies.Cinco] En los períodos anteriores a la pérdida de la condición la entidad sigue en el
grupo. -/
theorem antesDeLaPerdidaLaEntidadSigueEnElGrupo (k p : Nat) (h : p < k) :
    estaEnElGrupoEnElPeriodo k p = true := by
  unfold estaEnElGrupoEnElPeriodo
  rw [decide_eq_true_eq]
  exact h

/-- [LIVA 163 quinquies] Entidad del grupo con su participación y sus datos de aplicación del régimen. -/
structure EntidadDelGrupo where
  /-- Datos de la entidad. -/
  entidad : Entidad := {}
  /-- Participación de la dominante en la entidad. -/
  participacion : Participacion := {}
  deriving Repr, DecidableEq

/-- [LIVA 163 quinquies.Uno] El grupo de entidades: una entidad dominante y sus entidades dependientes,
firmemente vinculadas entre sí en los órdenes financiero, económico y de organización, con las sedes de
actividad económica o establecimientos permanentes de todas y cada una de ellas en el territorio de
aplicación del Impuesto. -/
structure Grupo where
  /-- Entidad dominante y participación que ostenta. -/
  dominante : EntidadDelGrupo := {}
  /-- Entidades dependientes y participación de la dominante en cada una. -/
  dependientes : List EntidadDelGrupo := []
  deriving Repr, DecidableEq

/-- [LIVA 163 quinquies.Uno] Las sedes de actividad económica o establecimientos permanentes de todas y cada
una de las entidades radican en el territorio de aplicación del Impuesto. -/
def Grupo.todasLasSedesEnElTAI (g : Grupo) : Bool :=
  g.dominante.entidad.sedeOEstablecimientoPermanenteEnElTAI &&
    g.dependientes.all (fun d => d.entidad.sedeOEstablecimientoPermanenteEnElTAI)

/-- [LIVA 163 quinquies.Uno] Todas las entidades están firmemente vinculadas entre sí en los órdenes
financiero, económico y de organización. -/
def Grupo.firmementeVinculadas (g : Grupo) : Bool :=
  g.dominante.entidad.firmementeVinculadaEnLosOrdenesFinancieroEconomicoYDeOrganizacion &&
    g.dependientes.all
      (fun d => d.entidad.firmementeVinculadaEnLosOrdenesFinancieroEconomicoYDeOrganizacion)

/-- [LIVA 163 quinquies] El grupo es un grupo de entidades válido cuando la dominante puede serlo, cada
dependiente cumple sus requisitos con la participación que declara el grupo, todas las sedes están en el
territorio de aplicación del Impuesto y todas están firmemente vinculadas. -/
def Grupo.esGrupoDeEntidades (g : Grupo) : Bool :=
  g.dominante.entidad.puedeSerDominante g.dominante.participacion && g.todasLasSedesEnElTAI &&
    g.firmementeVinculadas &&
    g.dependientes.all (fun d => esEntidadDependiente g.dominante.entidad d.entidad d.participacion)

/-- [LIVA 163 quinquies.Uno] Predicado de grupo de entidades válido. -/
def EsGrupoDeEntidades (g : Grupo) : Prop := g.esGrupoDeEntidades = true

instance : DecidablePred EsGrupoDeEntidades :=
  fun g => inferInstanceAs (Decidable (g.esGrupoDeEntidades = true))

/-- [LIVA 163 quinquies.Uno] Una dominante con el 100 por 100 de una dependiente constituye un grupo de
entidades. -/
example :
    EsGrupoDeEntidades
      { dominante := { entidad := { identificador := 0 }
                       participacion := { efectivaEnElCapitalPB := 10000 } }
        dependientes := [{ entidad := { identificador := 1 }
                           participacion := { efectivaEnElCapitalPB := 10000 } }] } := by
  decide

/-- [LIVA 163 quinquies.Uno] Si una entidad del grupo tiene su sede fuera del territorio de aplicación del
Impuesto, no hay grupo de entidades. -/
theorem unaSedeFueraDelTAIDeshaceElGrupo :
    ({ dominante :=
        { entidad := { identificador := 0 }, participacion := { efectivaEnElCapitalPB := 10000 } }
       dependientes :=
        [{ entidad := { identificador := 1, sedeOEstablecimientoPermanenteEnElTAI := false }
           participacion := { efectivaEnElCapitalPB := 10000 } }] } : Grupo).esGrupoDeEntidades
      = false := by
  decide

/-- [LIVA 163 quinquies.Uno] Sin la firme vinculación en los órdenes financiero, económico y de organización
tampoco hay grupo de entidades. -/
theorem sinVinculacionFirmeNoHayGrupo :
    ({ dominante :=
        { entidad :=
            { identificador := 0
              firmementeVinculadaEnLosOrdenesFinancieroEconomicoYDeOrganizacion := false }
          participacion := { efectivaEnElCapitalPB := 10000 } } } : Grupo).esGrupoDeEntidades
      = false := by
  decide

/-- [LIVA 163 quinquies.Uno] Una dependiente participada al 40 por 100 deja fuera de la definición al grupo. -/
theorem unaParticipacionInsuficienteDeshaceElGrupo :
    ({ dominante :=
        { entidad := { identificador := 0 }, participacion := { efectivaEnElCapitalPB := 10000 } }
       dependientes :=
        [{ entidad := { identificador := 1 }, participacion := { efectivaEnElCapitalPB := 4000 } }] } :
        Grupo).esGrupoDeEntidades = false := by
  decide

/-- [LIVA 163 quinquies.Uno] ¿Forma la entidad parte del grupo? -/
def Grupo.contiene (g : Grupo) (e : Entidad) : Bool :=
  (g.dominante.entidad.identificador == e.identificador) ||
    g.dependientes.any (fun d => d.entidad.identificador == e.identificador)

/-- [LIVA 163 quinquies.Uno] En cuántos de los grupos dados está incluida la entidad. -/
def numeroDeGruposEnLosQueEsta (grupos : List Grupo) (e : Entidad) : Nat :=
  (grupos.filter (fun g => g.contiene e)).length

/-- [LIVA 163 quinquies.Uno] Ningún empresario o profesional puede formar parte simultáneamente de más de un
grupo de entidades. -/
def perteneceASoloUnGrupo (grupos : List Grupo) (e : Entidad) : Bool :=
  decide (numeroDeGruposEnLosQueEsta grupos e ≤ 1)

example :
    perteneceASoloUnGrupo [{ dominante := { entidad := { identificador := 0 } } }]
      { identificador := 0 } = true := by
  decide

/-- [LIVA 163 quinquies.Uno] Predicado de pertenencia a un solo grupo. -/
def PerteneceASoloUnGrupo (grupos : List Grupo) (e : Entidad) : Prop :=
  perteneceASoloUnGrupo grupos e = true

instance (e : Entidad) : DecidablePred fun g : List Grupo => PerteneceASoloUnGrupo g e :=
  fun g => inferInstanceAs (Decidable (perteneceASoloUnGrupo g e = true))

/-- [LIVA 163 quinquies.Uno] Si la entidad está en más de un grupo se vulnera la prohibición del apartado
uno. -/
theorem masDeUnGrupoVulneraLaProhibicion (grupos : List Grupo) (e : Entidad)
    (h : 1 < numeroDeGruposEnLosQueEsta grupos e) : perteneceASoloUnGrupo grupos e = false := by
  unfold perteneceASoloUnGrupo
  rw [decide_eq_false_iff_not, Nat.not_le]
  exact h

/-- [LIVA 163 quinquies.Uno] La misma entidad en dos grupos distintos no puede pertenecer a un solo grupo. -/
theorem dosGruposConLaMismaEntidadNoSonPosibles :
    perteneceASoloUnGrupo
        [{ dominante := { entidad := { identificador := 5 } } },
         { dependientes :=
            [{ entidad := { identificador := 5 }, participacion := { efectivaEnElCapitalPB := 10000 } }] }]
        { identificador := 5 } = false := by
  decide

/-! ### Artículo 163 sexies. Condiciones para la aplicación del régimen especial -/

/-- [LIVA 163 sexies] Opción por el régimen especial del grupo de entidades. -/
structure OpcionDelGrupo where
  /-- [LIVA 163 sexies.Uno] Las entidades que cumplan los requisitos lo acuerdan individualmente y optan por
  su aplicación. -/
  acordadaIndividualmentePorLasEntidades : Bool := false
  /-- [LIVA 163 sexies.Dos] El acuerdo se adopta por los Consejos de administración antes del inicio del año
  natural en que vaya a resultar de aplicación. -/
  adoptadaAntesDelInicioDelAnioNatural : Bool := false
  /-- Año natural desde el que se aplica. -/
  anioDeInicioDeAplicacion : Nat := 0
  /-- [LIVA 163 sexies.Uno] Se renuncia a la aplicación, con validez mínima de tres años. -/
  seRenuncia : Bool := false
  /-- Año de la renuncia. -/
  anioDeRenunciaComunicada : Nat := 0
  /-- [LIVA 163 sexies.Uno] La aplicación del régimen queda condicionada a su aplicación por la entidad
  dominante. -/
  laAplicaLaEntidadDominante : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 sexies.Uno] La opción tiene una validez mínima de tres años y la renuncia también: la renuncia
no puede acortar los tres años de aplicación. -/
def anioEfectivoDeLaRenunciaDelGrupo (o : OpcionDelGrupo) : Nat :=
  max (o.anioDeInicioDeAplicacion + 3) o.anioDeRenunciaComunicada

/-- [LIVA 163 sexies.Uno] ¿Se aplica el régimen especial del grupo en un año natural? -/
def OpcionDelGrupo.aplicaEnElAnio (o : OpcionDelGrupo) (anio : Nat) : Bool :=
  o.acordadaIndividualmentePorLasEntidades && o.adoptadaAntesDelInicioDelAnioNatural &&
    o.laAplicaLaEntidadDominante && decide (o.anioDeInicioDeAplicacion ≤ anio) &&
    (!o.seRenuncia || decide (anio < anioEfectivoDeLaRenunciaDelGrupo o))

/-- [LIVA 163 sexies.Uno] La opción con todos sus requisitos se aplica en su primer año. -/
example :
    ({ acordadaIndividualmentePorLasEntidades := true, adoptadaAntesDelInicioDelAnioNatural := true
       anioDeInicioDeAplicacion := 2025, laAplicaLaEntidadDominante := true } :
        OpcionDelGrupo).aplicaEnElAnio 2025 = true := by
  decide

/-- [LIVA 163 sexies.Uno] Sin la aplicación por la entidad dominante no se aplica el régimen, aunque las
demás entidades hayan optado. -/
theorem sinLaDominanteNoSeAplicaElRegimen :
    ({ acordadaIndividualmentePorLasEntidades := true
       adoptadaAntesDelInicioDelAnioNatural := true, anioDeInicioDeAplicacion := 2025 } :
        OpcionDelGrupo).aplicaEnElAnio 2025 = false := by
  decide

/-- [LIVA 163 sexies.Uno] La opción vale al menos tres años: se aplica en el año de inicio y en los dos
siguientes. -/
theorem laOpcionDelGrupoValeAlMenosTresAnios (o : OpcionDelGrupo)
    (hac : o.acordadaIndividualmentePorLasEntidades = true)
    (had : o.adoptadaAntesDelInicioDelAnioNatural = true)
    (hdom : o.laAplicaLaEntidadDominante = true) (hren : o.seRenuncia = false) :
    o.aplicaEnElAnio o.anioDeInicioDeAplicacion = true ∧
      o.aplicaEnElAnio (o.anioDeInicioDeAplicacion + 1) = true ∧
      o.aplicaEnElAnio (o.anioDeInicioDeAplicacion + 2) = true := by
  refine ⟨?_, ?_, ?_⟩ <;>
    { unfold OpcionDelGrupo.aplicaEnElAnio
      rw [hac, had, hdom, hren]
      simp only [Bool.true_and, Bool.and_true, Bool.not_false, Bool.true_or, decide_eq_true_eq]
      omega }

/-- [LIVA 163 sexies.Uno] Una renuncia comunicada en el segundo año no lo acorta: se aplica en el año de
inicio y en los dos siguientes. -/
theorem laRenunciaDelGrupoNoAcortaLaValidezMinima :
    let o : OpcionDelGrupo :=
      { acordadaIndividualmentePorLasEntidades := true
        adoptadaAntesDelInicioDelAnioNatural := true, anioDeInicioDeAplicacion := 2024
        seRenuncia := true, anioDeRenunciaComunicada := 2025, laAplicaLaEntidadDominante := true }
    o.aplicaEnElAnio 2026 = true ∧ o.aplicaEnElAnio 2027 = false := by
  decide

/-- [LIVA 163 sexies.Dos] y [LIVA 163 sexies.Tres] El acuerdo debe adoptarse antes del inicio del año natural
en que vaya a resultar de aplicación el régimen. -/
def acuerdoEnTiempoYForma (anioDelAcuerdo anioDeAplicacion : Nat) : Bool :=
  decide (anioDelAcuerdo < anioDeAplicacion)

example : acuerdoEnTiempoYForma 2024 2025 = true := by decide
example : acuerdoEnTiempoYForma 2025 2025 = false := by decide

/-- [LIVA 163 sexies.Cuatro] La falta del acuerdo en tiempo y forma determina la imposibilidad de aplicar el
régimen especial por parte de las entidades en las que falte, sin perjuicio de su aplicación al resto. -/
def entidadesQueAplicanElRegimen (acuerdosDeLasEntidades : List Bool) : List Bool :=
  acuerdosDeLasEntidades.filter id

/-- [LIVA 163 sexies.Cuatro] La entidad sin acuerdo en tiempo y forma queda fuera del régimen. -/
theorem sinAcuerdoNoHayRegimenParaLaEntidad :
    entidadesQueAplicanElRegimen [false] = [] := by
  decide

/-- [LIVA 163 sexies.Cuatro] La falta de acuerdo de una entidad no afecta a las demás: las que acordaron en
tiempo y forma siguen aplicando el régimen. -/
theorem laFaltaDeAcuerdoNoAlcanzaAlResto :
    entidadesQueAplicanElRegimen [true, false, true] = [true, true] := by
  decide

/-- [LIVA 163 sexies.Cinco] Nivel de aplicación del régimen: el básico, sin la opción por el contenido de los
apartados uno y tres del art. 163 octies, y el avanzado, con esa opción. La Ley no usa estos nombres, que son
del desarrollo reglamentario. -/
inductive NivelDeAplicacion where
  /-- Régimen del grupo con la autoliquidación agregada del art. 163 nonies.Cuatro.2.ª y sin la base imponible
  por coste. -/
  | nivelBasico
  /-- [LIVA 163 sexies.Cinco] Régimen del grupo con la opción por los apartados uno y tres del art. 163
  octies. -/
  | nivelAvanzado
  deriving Repr, DecidableEq

/-- [LIVA 163 sexies.Cinco] y [LIVA 163 octies.Uno] En el nivel avanzado la base imponible de las operaciones
intragrupo es el coste de los bienes y servicios utilizados. -/
def NivelDeAplicacion.baseImponibleIntragrupoPorCoste : NivelDeAplicacion → Bool
  | .nivelAvanzado => true
  | .nivelBasico => false

/-- [LIVA 163 octies.Tres] En el nivel avanzado las operaciones intragrupo constituyen un sector diferenciado
de la actividad. -/
def NivelDeAplicacion.sectorDiferenciado : NivelDeAplicacion → Bool
  | .nivelAvanzado => true
  | .nivelBasico => false

/-- [LIVA 163 sexies.Cinco] y [LIVA 163 nonies.Cuatro.3.ª] El nivel avanzado obliga a disponer del sistema de
información analítica. -/
def NivelDeAplicacion.exigeSistemaDeInformacion : NivelDeAplicacion → Bool
  | .nivelAvanzado => true
  | .nivelBasico => false

/-- [LIVA 163 sexies.Cinco] El nivel básico no exige ni el sistema de información ni el sector diferenciado. -/
theorem elNivelBasicoNoExigeLoDelAvanzado :
    NivelDeAplicacion.nivelBasico.exigeSistemaDeInformacion = false ∧
      NivelDeAplicacion.nivelBasico.sectorDiferenciado = false := by
  decide

/-- [LIVA 163 sexies.Cinco] El nivel avanzado reúne las tres consecuencias del art. 163 octies.Uno y Tres y del
art. 163 nonies.Cuatro.3.ª -/
theorem elNivelAvanzadoReuneLasTresConsecuencias :
    NivelDeAplicacion.nivelAvanzado.baseImponibleIntragrupoPorCoste = true ∧
      NivelDeAplicacion.nivelAvanzado.sectorDiferenciado = true ∧
      NivelDeAplicacion.nivelAvanzado.exigeSistemaDeInformacion = true := by
  decide

/-! ### Artículo 163 septies. Causas determinantes de la pérdida del derecho -/

/-- [LIVA 163 septies] Causas de pérdida del régimen especial del grupo de entidades. -/
inductive CausaDePerdidaDelRegimen where
  /-- [LIVA 163 septies.Uno.1.ª] Concurrencia de cualquiera de las circunstancias del art. 53 de la Ley
  58/2003 que determinan la estimación indirecta. -/
  | estimacionIndirecta
  /-- [LIVA 163 septies.Uno.2.ª] Incumplimiento de la obligación de confección y conservación del sistema de
  información del art. 163 nonies.Cuatro.3.ª -/
  | incumplimientoDelSistemaDeInformacion
  /-- [LIVA 163 septies.Tres] Entidad en situación de concurso o en proceso de liquidación al término de
  cualquier período de liquidación. -/
  | concursoOProcesoDeLiquidacion
  /-- Ninguna causa concurrente. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIVA 163 septies.Uno] Las dos causas del apartado uno hacen que el régimen se deje de aplicar por el
conjunto de las entidades. -/
def CausaDePerdidaDelRegimen.cesaElRegimenParaTodoElGrupo : CausaDePerdidaDelRegimen → Bool
  | .estimacionIndirecta => true
  | .incumplimientoDelSistemaDeInformacion => true
  | _ => false

/-- [LIVA 163 septies.Tres] El concurso o la liquidación de una entidad la excluyen a ella sola. -/
def CausaDePerdidaDelRegimen.soloExcluyeALaEntidadAfectada : CausaDePerdidaDelRegimen → Bool
  | .concursoOProcesoDeLiquidacion => true
  | _ => false

example : CausaDePerdidaDelRegimen.estimacionIndirecta.cesaElRegimenParaTodoElGrupo = true := by decide
example : CausaDePerdidaDelRegimen.concursoOProcesoDeLiquidacion.cesaElRegimenParaTodoElGrupo = false := by
  decide

/-- [LIVA 163 septies] El concurso o la liquidación de una entidad no cierra el régimen para el grupo: solo
excluye a la entidad afectada, sin perjuicio de que se continúe aplicando al resto. -/
theorem elConcursoSoloExcluyeALaEntidadAfectada :
    CausaDePerdidaDelRegimen.concursoOProcesoDeLiquidacion.soloExcluyeALaEntidadAfectada = true ∧
      CausaDePerdidaDelRegimen.concursoOProcesoDeLiquidacion.cesaElRegimenParaTodoElGrupo = false ∧
      CausaDePerdidaDelRegimen.estimacionIndirecta.soloExcluyeALaEntidadAfectada = false := by
  decide

/-- [LIVA 163 septies.Dos] El cese surte efecto en el período de liquidación en que concurre la circunstancia
y en los siguientes. -/
def cesaElRegimenDesdeElPeriodo (periodoEnQueConcurre periodo : Nat) : Bool :=
  decide (periodoEnQueConcurre ≤ periodo)

/-- [LIVA 163 septies.Dos] El cese no espera al período siguiente: surte efecto en el propio período en que
concurre la causa. -/
theorem elCeseSurteEfectoEnElMismoPeriodo (k : Nat) : cesaElRegimenDesdeElPeriodo k k = true := by
  unfold cesaElRegimenDesdeElPeriodo
  rw [decide_eq_true_eq]
  exact Nat.le_refl k

/-- [LIVA 163 septies.Dos] En los períodos anteriores a la causa el régimen sigue aplicándose. -/
theorem antesDeLaCausaElRegimenSigueAplicandose (k p : Nat) (h : p < k) :
    cesaElRegimenDesdeElPeriodo k p = false := by
  unfold cesaElRegimenDesdeElPeriodo
  rw [decide_eq_false_iff_not]
  omega

/-- [LIVA 163 septies.Tres] La entidad en concurso o en liquidación queda excluida desde ese período, no desde
el siguiente. -/
theorem laEntidadEnConcursoQuedaExcluidaEnSuPeriodo :
    estaEnElGrupoEnElPeriodo 7 7 = false ∧ estaEnElGrupoEnElPeriodo 7 8 = false ∧
      estaEnElGrupoEnElPeriodo 7 6 = true := by
  decide

/-! ### Artículo 163 octies. Contenido del régimen especial del grupo de entidades -/

/-- [LIVA 163 octies.Uno] Operación entre entidades del mismo grupo que aplican el régimen especial. -/
structure OperacionIntragrupo where
  /-- Contraprestación determinada conforme a los arts. 78 y 79. -/
  contraprestacionConformeALosArticulos78Y79 : Centimos := 0
  /-- Coste de los bienes y servicios utilizados directa o indirectamente, total o parcialmente, en la
  realización de la operación y por los cuales se ha soportado o satisfecho efectivamente el Impuesto. -/
  costeDeLosBienesYServiciosUtilizadosConImpuestoSoportado : Centimos := 0
  /-- Los bienes utilizados tienen la condición de bienes de inversión. -/
  losBienesUtilizadosSonBienesDeInversion : Bool := false
  /-- Años durante los que se imputa el coste del bien de inversión. -/
  aniosDeImputacionDelCoste : Nat := 0
  /-- Años del período de regularización de cuotas del art. 107, apartados uno y tres. -/
  aniosDelPeriodoDeRegularizacionDelArt107 : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 163 octies.Uno] Base imponible de las entregas y prestaciones entre entidades del grupo que aplican
el régimen: el coste de los bienes y servicios utilizados en su realización, cuando se ejercita la opción del
art. 163 sexies.Cinco, y la contraprestación de los arts. 78 y 79 en el nivel básico. -/
def baseImponibleEnOperacionesIntragrupo (o : OperacionIntragrupo) (nivel : NivelDeAplicacion) : Centimos :=
  if nivel.baseImponibleIntragrupoPorCoste then o.costeDeLosBienesYServiciosUtilizadosConImpuestoSoportado
  else o.contraprestacionConformeALosArticulos78Y79

/-- [LIVA 163 octies.Uno] Con la opción del art. 163 sexies.Cinco la base es el coste soportado. -/
theorem enNivelAvanzadoLaBaseEsElCoste (o : OperacionIntragrupo) :
    baseImponibleEnOperacionesIntragrupo o .nivelAvanzado
      = o.costeDeLosBienesYServiciosUtilizadosConImpuestoSoportado := by
  unfold baseImponibleEnOperacionesIntragrupo
  rw [ite_eq_left (by decide : NivelDeAplicacion.nivelAvanzado.baseImponibleIntragrupoPorCoste = true)]

/-- [LIVA 163 octies.Uno] Sin la opción la base es la contraprestación de los arts. 78 y 79. -/
theorem enNivelBasicoLaBaseEsLaContraprestacion (o : OperacionIntragrupo) :
    baseImponibleEnOperacionesIntragrupo o .nivelBasico
      = o.contraprestacionConformeALosArticulos78Y79 := by
  unfold baseImponibleEnOperacionesIntragrupo
  rw [ite_eq_right (by decide : ¬ (NivelDeAplicacion.nivelBasico.baseImponibleIntragrupoPorCoste = true))]

/-- [LIVA 163 octies.Uno] Un servicio intragrupo prestado por 100.000 euros con 60.000 de coste soportado tiene
base de 60.000 en nivel avanzado y de 100.000 en nivel básico. -/
theorem elNivelCambiaLaBaseImponibleIntragrupo :
    baseImponibleEnOperacionesIntragrupo
        { contraprestacionConformeALosArticulos78Y79 := euros 100000
          costeDeLosBienesYServiciosUtilizadosConImpuestoSoportado := euros 60000 } .nivelAvanzado
      = euros 60000 ∧
      baseImponibleEnOperacionesIntragrupo
          { contraprestacionConformeALosArticulos78Y79 := euros 100000
            costeDeLosBienesYServiciosUtilizadosConImpuestoSoportado := euros 60000 } .nivelBasico
        = euros 100000 := by
  decide

/-- [LIVA 163 octies.Uno] Cuando los bienes utilizados son bienes de inversión, la imputación de su coste se
efectúa por completo dentro del período de regularización de cuotas del art. 107, apartados uno y tres. -/
def imputacionDentroDelPeriodoDeRegularizacion (o : OperacionIntragrupo) : Bool :=
  decide (o.aniosDeImputacionDelCoste ≤ o.aniosDelPeriodoDeRegularizacionDelArt107)

/-- [LIVA 163 octies.Uno] Predicado de imputación correcta del coste del bien de inversión. -/
def ImputacionDentroDelPeriodoDeRegularizacion (o : OperacionIntragrupo) : Prop :=
  imputacionDentroDelPeriodoDeRegularizacion o = true

instance : DecidablePred ImputacionDentroDelPeriodoDeRegularizacion :=
  fun o => inferInstanceAs (Decidable (imputacionDentroDelPeriodoDeRegularizacion o = true))

example : ImputacionDentroDelPeriodoDeRegularizacion
    { losBienesUtilizadosSonBienesDeInversion := true, aniosDeImputacionDelCoste := 5
      aniosDelPeriodoDeRegularizacionDelArt107 := 5 } := by
  decide
example : ¬ ImputacionDentroDelPeriodoDeRegularizacion
    { losBienesUtilizadosSonBienesDeInversion := true, aniosDeImputacionDelCoste := 6
      aniosDelPeriodoDeRegularizacionDelArt107 := 5 } := by
  decide

/-- [LIVA 163 octies.Uno] El coste del bien de inversión no puede imputarse más allá del período de
regularización del art. 107. -/
theorem elCosteDelBienDeInversionNoSeSaleDelPeriodoDeRegularizacion (o : OperacionIntragrupo)
    (h : o.aniosDelPeriodoDeRegularizacionDelArt107 < o.aniosDeImputacionDelCoste) :
    imputacionDentroDelPeriodoDeRegularizacion o = false := by
  unfold imputacionDentroDelPeriodoDeRegularizacion
  rw [decide_eq_false_iff_not]
  omega

/-- [LIVA 163 octies.Uno] Párrafo segundo: a los efectos de los arts. 101 a 119 y 121 la valoración de estas
operaciones se hace conforme a los arts. 78 y 79, no por el coste. -/
def valoracionALosEfectosDeLaProrrataYDelVolumenDeOperaciones (o : OperacionIntragrupo) : Centimos :=
  o.contraprestacionConformeALosArticulos78Y79

/-- [LIVA 163 octies.Uno] La valoración por el coste no sirve para la prorrata ni para el volumen de
operaciones: allí rige la contraprestación de los arts. 78 y 79. -/
theorem laValoracionParaLaProrrataNoEsElCoste :
    let o : OperacionIntragrupo :=
      { contraprestacionConformeALosArticulos78Y79 := euros 100000
        costeDeLosBienesYServiciosUtilizadosConImpuestoSoportado := euros 60000 }
    valoracionALosEfectosDeLaProrrataYDelVolumenDeOperaciones o = euros 100000 ∧
      baseImponibleEnOperacionesIntragrupo o .nivelAvanzado = euros 60000 := by
  decide

/-- [LIVA 163 octies.Dos] Cada entidad, en sus operaciones con entidades que no forman parte del grupo, actúa
conforme a las reglas generales del Impuesto: el régimen del grupo no produce efecto alguno. -/
def baseImponibleFrenteATerceros (contraprestacionConformeALosArticulos78Y79 : Centimos) : Centimos :=
  contraprestacionConformeALosArticulos78Y79

/-- [LIVA 163 octies.Dos] Aunque el grupo aplique el régimen, frente a terceros la base no es el coste: un
servicio prestado a un tercero por 100.000 euros con 60.000 de coste tiene base de 100.000. -/
theorem frenteATercerosNoSeAplicaLaBasePorCoste :
    baseImponibleFrenteATerceros (euros 100000) = euros 100000 ∧
      baseImponibleFrenteATerceros (euros 100000) ≠ euros 60000 := by
  decide

/-- [LIVA 163 octies.Tres] Con la opción del art. 163 sexies.Cinco, las operaciones intragrupo constituyen un
sector diferenciado de la actividad, al que se entienden afectos los bienes y servicios utilizados en ellas. -/
def esSectorDiferenciado (nivel : NivelDeAplicacion) : Bool := nivel.sectorDiferenciado

/-- [LIVA 163 octies.Tres] Predicado de sector diferenciado. -/
def EsSectorDiferenciado (nivel : NivelDeAplicacion) : Prop := esSectorDiferenciado nivel = true

instance : DecidablePred EsSectorDiferenciado :=
  fun n => inferInstanceAs (Decidable (esSectorDiferenciado n = true))

example : EsSectorDiferenciado .nivelAvanzado := by decide
example : ¬ EsSectorDiferenciado .nivelBasico := by decide

/-- [LIVA 163 octies.Tres] Cuota deducible de las adquisiciones afectas a las operaciones intragrupo: íntegra
si los bienes y servicios se utilizan en operaciones que generan el derecho a la deducción del art. 94. -/
def cuotaDeducibleDelSectorDiferenciado (cuotaSoportada : Centimos)
    (seUtilizaEnOperacionesQueGeneranDerechoADeducir : Bool) : Centimos :=
  if seUtilizaEnOperacionesQueGeneranDerechoADeducir then cuotaSoportada else 0

/-- [LIVA 163 octies.Tres] La deducción del sector diferenciado es íntegra cuando los bienes se destinan a
operaciones con derecho a deducir. -/
theorem laDeduccionDelSectorDiferenciadoEsIntegra :
    cuotaDeducibleDelSectorDiferenciado (euros 210) true = euros 210 := by
  unfold cuotaDeducibleDelSectorDiferenciado
  rw [ite_eq_left rfl]

/-- [LIVA 163 octies.Tres] Si los bienes no se utilizan en operaciones con derecho a deducir, la cuota del
sector diferenciado no es deducible. -/
theorem sinDerechoADeducirNoHayDeduccionEnElSector :
    cuotaDeducibleDelSectorDiferenciado (euros 210) false = 0 := by
  unfold cuotaDeducibleDelSectorDiferenciado
  rw [ite_eq_right (by decide : ¬ (false = true))]

/-- [LIVA 163 octies.Cuatro] La cuota deducible se determina individualmente por cada entidad del grupo, con
el Capítulo I del Título VIII y las reglas especiales del apartado tres. -/
def cuotaDeducibleDeLaEntidad (cuotaConformeAlCapituloIDelTituloVIII : Centimos) : Centimos :=
  cuotaConformeAlCapituloIDelTituloVIII

/-- [LIVA 163 octies.Cuatro] Un saldo a compensar incluido en una autoliquidación agregada del grupo no puede
compensarse después en ninguna autoliquidación individual. -/
def puedeCompensarseIndividualmenteDespues (seIncluyoEnUnaAutoliquidacionAgregada : Bool) : Bool :=
  !seIncluyoEnUnaAutoliquidacionAgregada

/-- [LIVA 163 octies.Cuatro] Predicado de compensación individual ulterior posible. -/
def PuedeCompensarseIndividualmenteDespues (b : Bool) : Prop :=
  puedeCompensarseIndividualmenteDespues b = true

instance : DecidablePred PuedeCompensarseIndividualmenteDespues :=
  fun b => inferInstanceAs (Decidable (puedeCompensarseIndividualmenteDespues b = true))

example : PuedeCompensarseIndividualmenteDespues false := by decide
example : ¬ PuedeCompensarseIndividualmenteDespues true := by decide

/-- [LIVA 163 octies.Cuatro] El saldo que se llevó a la agregada se pierde para las autoliquidaciones
individuales posteriores, con independencia de que después se aplique o no el régimen del grupo. -/
theorem elSaldoDeLaAgregadaNoVuelveALasIndividuales :
    puedeCompensarseIndividualmenteDespues true = false := by
  decide

/-- [LIVA 163 octies.Cinco] Régimen de deducciones aplicable a las operaciones de una entidad del grupo a las
que sea aplicable otro régimen especial. -/
inductive RegimenDeDeducciones where
  /-- El del régimen del grupo de entidades. -/
  | elDelGrupo
  /-- El del otro régimen especial aplicable a la operación. -/
  | elDelOtroRegimenEspecial
  deriving Repr, DecidableEq

/-- [LIVA 163 octies.Cinco] Si a las operaciones les fuera aplicable otro régimen especial, siguen el régimen
de deducciones que les corresponda según ese régimen. -/
def regimenDeDeduccionesAplicable (leEsAplicableOtroRegimenEspecial : Bool) : RegimenDeDeducciones :=
  if leEsAplicableOtroRegimenEspecial then .elDelOtroRegimenEspecial else .elDelGrupo

/-- [LIVA 163 octies.Cinco] Con otro régimen especial aplicable, las deducciones siguen el de ese régimen. -/
theorem conOtroRegimenEspecialMandaSuRegimenDeDeducciones :
    regimenDeDeduccionesAplicable true = .elDelOtroRegimenEspecial := by
  unfold regimenDeDeduccionesAplicable
  rw [ite_eq_left rfl]

/-- [LIVA 163 octies.Cinco] Sin otro régimen especial, las deducciones son las del régimen del grupo. -/
theorem sinOtroRegimenEspecialMandaElDelGrupo :
    regimenDeDeduccionesAplicable false = .elDelGrupo := by
  unfold regimenDeDeduccionesAplicable
  rw [ite_eq_right (by decide : ¬ (false = true))]

/-! ### Artículo 163 nonies. Obligaciones específicas -/

/-- [LIVA 163 nonies.Cuatro.1.ª] Comunicación a la Administración tributaria en el mes de diciembre anterior al
inicio del año natural en que se va a aplicar el régimen (también para la renuncia y para la opción del
art. 163 sexies.Cinco). -/
def comunicaEnDiciembreAnterior (mesDeLaComunicacion anioDeLaComunicacion anioDeAplicacion : Nat) : Bool :=
  decide (mesDeLaComunicacion = 12) && decide (anioDeLaComunicacion + 1 = anioDeAplicacion)

example : comunicaEnDiciembreAnterior 12 2024 2025 = true := by decide
example : comunicaEnDiciembreAnterior 11 2024 2025 = false := by decide
example : comunicaEnDiciembreAnterior 12 2025 2025 = false := by decide

/-- [LIVA 163 nonies.Cuatro.1.ª] Las cuatro informaciones que la entidad dominante comunica a la
Administración tributaria. -/
inductive InformacionDelMesDeDiciembre where
  /-- Letra a): el cumplimiento de los requisitos, la adopción de los acuerdos y la opción por la aplicación
  del régimen. -/
  | requisitosAcuerdosYOpinion
  /-- Letra b): la relación de entidades del grupo que apliquen el régimen especial. -/
  | relacionDeEntidades
  /-- Letra c): la renuncia al régimen especial. -/
  | renuncia
  /-- Letra d): la opción por el contenido de los apartados uno y tres del art. 163 octies. -/
  | opcionPorElContenidoDel163Octies
  deriving Repr, DecidableEq

/-- [LIVA 163 nonies.Cuatro.1.ª] Las cuatro informaciones se presentan en el mes de diciembre anterior al
inicio del año natural en que hayan de surtir efecto. -/
def InformacionDelMesDeDiciembre.mesDePresentacion : InformacionDelMesDeDiciembre → Nat
  | .requisitosAcuerdosYOpinion => 12
  | .relacionDeEntidades => 12
  | .renuncia => 12
  | .opcionPorElContenidoDel163Octies => 12

/-- [LIVA 163 nonies.Cuatro.1.ª] Las cuatro informaciones comparten el mismo plazo: el mes de diciembre
anterior. -/
theorem lasCuatroInformacionesSonDeDiciembre :
    [InformacionDelMesDeDiciembre.requisitosAcuerdosYOpinion,
      InformacionDelMesDeDiciembre.relacionDeEntidades, InformacionDelMesDeDiciembre.renuncia,
      InformacionDelMesDeDiciembre.opcionPorElContenidoDel163Octies].map
        InformacionDelMesDeDiciembre.mesDePresentacion = [12, 12, 12, 12] := by
  decide

/-- [LIVA 163 nonies.Cuatro.1.ª] La comunicación ha de hacerse en diciembre del año anterior al de aplicación:
ni antes ni en el propio año de aplicación. -/
theorem laComunicacionEsDelDiciembreAnterior :
    comunicaEnDiciembreAnterior 12 2024 2025 = true ∧
      comunicaEnDiciembreAnterior 1 2025 2025 = false := by
  decide

/-- [LIVA 163 nonies.Tres] Las entidades cumplen las obligaciones del art. 164, excepción hecha del pago de la
deuda tributaria y de la solicitud de compensación o devolución, que se asumen en la autoliquidación agregada
del art. 163 nonies.Cuatro.2.ª -/
def obligacionDelArt164ExigibleACadaEntidad (esPagoOCompensacionODevolucion : Bool) : Bool :=
  !esPagoOCompensacionODevolucion

/-- [LIVA 163 nonies.Tres] El pago y la solicitud de compensación o devolución no son obligación individual de
cada entidad. -/
theorem elPagoNoEsObligacionIndividual :
    obligacionDelArt164ExigibleACadaEntidad true = false ∧
      obligacionDelArt164ExigibleACadaEntidad false = true := by
  decide

/-- [LIVA 163 nonies.Cuatro.2.ª] La autoliquidación periódica agregada del grupo integra los resultados de las
autoliquidaciones individuales y se presenta una vez presentadas estas. -/
def puedePresentarseLaAgregada (seHanPresentadoLasIndividuales : Bool) : Bool :=
  seHanPresentadoLasIndividuales

/-- [LIVA 163 nonies.Cuatro.2.ª] Predicado de presentación posible de la agregada. -/
def PuedePresentarseLaAgregada (b : Bool) : Prop := puedePresentarseLaAgregada b = true

instance : DecidablePred PuedePresentarseLaAgregada :=
  fun b => inferInstanceAs (Decidable (puedePresentarseLaAgregada b = true))

example : PuedePresentarseLaAgregada true := by decide
example : ¬ PuedePresentarseLaAgregada false := by decide

/-- [LIVA 163 nonies.Cuatro.2.ª] El período de liquidación de las entidades del grupo coincide con el mes
natural, con independencia de su volumen de operaciones. -/
def periodoDeLiquidacionDelGrupoEnMeses (_volumenDeOperaciones : Centimos) : Nat := 1

/-- [LIVA 163 nonies.Cuatro.2.ª] El período de liquidación es mensual cualquiera que sea el volumen de
operaciones. -/
example : periodoDeLiquidacionDelGrupoEnMeses (euros 6000000) = 1 := by decide

/-- [LIVA 163 nonies.Cuatro.2.ª] Puede solicitarse la devolución del exceso cuando la cuantía total de los
saldos a devolver supera el importe de los saldos a ingresar del mismo período y no han transcurrido cuatro
años desde la presentación de las autoliquidaciones individuales en que se originó. -/
def puedeSolicitarseLaDevolucionDelExceso (saldosADevolver saldosAIngresar : Centimos)
    (aniosTranscurridos : Nat) : Bool :=
  decide (saldosAIngresar < saldosADevolver) && decide (aniosTranscurridos < 4)

example : puedeSolicitarseLaDevolucionDelExceso (euros 1000) (euros 400) 3 = true := by decide
example : puedeSolicitarseLaDevolucionDelExceso (euros 1000) (euros 400) 4 = false := by decide
example : puedeSolicitarseLaDevolucionDelExceso (euros 400) (euros 1000) 1 = false := by decide

/-- [LIVA 163 nonies.Cuatro.2.ª] La devolución del exceso exige exceso de saldos a devolver y que no hayan
transcurrido cuatro años: con tres años transcurridos cabe y con cuatro ya no. -/
theorem laDevolucionDelExcesoExigeExcesoYCuatroAnios :
    puedeSolicitarseLaDevolucionDelExceso (euros 1000) (euros 400) 3 = true ∧
      puedeSolicitarseLaDevolucionDelExceso (euros 1000) (euros 400) 4 = false ∧
      puedeSolicitarseLaDevolucionDelExceso (euros 400) (euros 400) 0 = false := by
  decide

/-- [LIVA 163 nonies.Cuatro.2.ª] Si el régimen deja de aplicarse y quedan cantidades pendientes de devolución
o compensación, se imputan a las entidades en proporción a su volumen de operaciones del último año de
aplicación. -/
def imputacionDeLoPendiente (volumenDeLaEntidad volumenTotalDelGrupo importePendiente : Centimos) :
    Centimos :=
  if volumenTotalDelGrupo = 0 then 0
  else (importePendiente * volumenDeLaEntidad) / volumenTotalDelGrupo

/-- [LIVA 163 nonies.Cuatro.2.ª] Predicado de imputación proporcional. -/
def ImputacionDeLoPendiente (volumenDeLaEntidad volumenTotalDelGrupo importePendiente : Centimos) : Prop :=
  imputacionDeLoPendiente volumenDeLaEntidad volumenTotalDelGrupo importePendiente
    = (importePendiente * volumenDeLaEntidad) / volumenTotalDelGrupo

/-- [LIVA 163 nonies.Cuatro.2.ª] La imputación es proporcional al volumen de operaciones: la mitad del volumen
del grupo recibe la mitad del saldo pendiente. -/
theorem laImputacionEsProporcionalAlVolumen :
    imputacionDeLoPendiente (euros 500) (euros 1000) (euros 400) = euros 200 := by
  decide

/-- [LIVA 163 nonies.Cuatro.2.ª] Sin volumen de operaciones del grupo no hay nada que imputar. -/
theorem sinVolumenDelGrupoNoHayImputacion :
    imputacionDeLoPendiente (euros 500) 0 (euros 400) = 0 := by
  unfold imputacionDeLoPendiente
  rw [ite_eq_left rfl]

/-- [LIVA 163 nonies.Cuatro.3.ª] Sistema de información analítica del grupo. -/
structure SistemaDeInformacion where
  /-- Se basa en criterios razonables de imputación de los bienes y servicios utilizados en las operaciones del
  art. 163 octies.Uno. -/
  criteriosRazonablesDeImputacion : Bool := false
  /-- Refleja la utilización sucesiva de esos bienes y servicios hasta su aplicación final fuera del grupo. -/
  reflejaLaUtilizacionSucesivaHastaLaAplicacionFueraDelGrupo : Bool := false
  /-- Incluye una memoria justificativa de los criterios de imputación. -/
  memoriaJustificativa : Bool := false
  /-- Los criterios son homogéneos para todas las entidades del grupo. -/
  criteriosHomogeneosParaTodasLasEntidades : Bool := false
  /-- Se mantiene durante todos los períodos de aplicación, salvo modificación por causas razonables
  justificadas en la propia memoria. -/
  seMantieneSalvoModificacionJustificada : Bool := true
  /-- Se conserva durante el plazo de prescripción del Impuesto. -/
  seConservaDuranteElPlazoDePrescripcion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 163 nonies.Cuatro.3.ª] El sistema de información cumple el precepto cuando tiene criterios razonables
y homogéneos, refleja la utilización sucesiva, incluye la memoria justificativa y se conserva durante el plazo
de prescripción. -/
def SistemaDeInformacion.cumpleEl163NoniesCuatroTres (s : SistemaDeInformacion) : Bool :=
  s.criteriosRazonablesDeImputacion && s.reflejaLaUtilizacionSucesivaHastaLaAplicacionFueraDelGrupo &&
    s.memoriaJustificativa && s.criteriosHomogeneosParaTodasLasEntidades &&
    s.seMantieneSalvoModificacionJustificada && s.seConservaDuranteElPlazoDePrescripcion

/-- [LIVA 163 nonies.Cuatro.3.ª] Predicado de sistema de información conforme. -/
def CumpleElSistemaDeInformacion (s : SistemaDeInformacion) : Prop :=
  s.cumpleEl163NoniesCuatroTres = true

instance : DecidablePred CumpleElSistemaDeInformacion :=
  fun s => inferInstanceAs (Decidable (s.cumpleEl163NoniesCuatroTres = true))

example : CumpleElSistemaDeInformacion
    { criteriosRazonablesDeImputacion := true
      reflejaLaUtilizacionSucesivaHastaLaAplicacionFueraDelGrupo := true, memoriaJustificativa := true
      criteriosHomogeneosParaTodasLasEntidades := true
      seConservaDuranteElPlazoDePrescripcion := true } := by
  decide

/-- [LIVA 163 nonies.Cuatro.3.ª] Sin memoria justificativa el sistema de información no cumple el precepto. -/
theorem sinMemoriaJustificativaNoHaySistemaConforme :
    ({ criteriosRazonablesDeImputacion := true
       reflejaLaUtilizacionSucesivaHastaLaAplicacionFueraDelGrupo := true
       criteriosHomogeneosParaTodasLasEntidades := true
       seConservaDuranteElPlazoDePrescripcion := true } : SistemaDeInformacion).cumpleEl163NoniesCuatroTres
      = false := by
  decide

/-- [LIVA 163 nonies.Cuatro.3.ª] La falta de conservación durante el plazo de prescripción hace incumplir el
sistema de información y, por el art. 163 septies.Uno.2.ª, determina la pérdida del régimen. -/
theorem sinConservacionSeIncumpleElSistemaYPierdeElRegimen :
    ({ criteriosRazonablesDeImputacion := true
       reflejaLaUtilizacionSucesivaHastaLaAplicacionFueraDelGrupo := true, memoriaJustificativa := true
       criteriosHomogeneosParaTodasLasEntidades := true,
       seConservaDuranteElPlazoDePrescripcion := false } :
        SistemaDeInformacion).cumpleEl163NoniesCuatroTres = false ∧
      CausaDePerdidaDelRegimen.incumplimientoDelSistemaDeInformacion.cesaElRegimenParaTodoElGrupo
        = true := by
  decide

/-- [LIVA 163 nonies] Quién responde de cada obligación del régimen del grupo. -/
inductive ResponsableDelGrupo where
  /-- [LIVA 163 nonies.Dos] La entidad dominante, que ostenta la representación del grupo. -/
  | laEntidadDominante
  /-- [LIVA 163 nonies.Cuatro] Cada entidad, en sus obligaciones propias. -/
  | cadaEntidad
  deriving Repr, DecidableEq

/-- [LIVA 163 nonies.Cinco] La autoliquidación individual extemporánea de una entidad del grupo no queda
cubierta por la agregada: se le aplican los recargos e intereses que procedan. -/
def seAplicanRecargosEIntereses (esIndividualExtemporanea : Bool) : Bool :=
  esIndividualExtemporanea

/-- [LIVA 163 nonies.Cinco] Cuando la autoliquidación agregada se presenta extemporáneamente, los recargos se
aplican sobre el resultado de la misma y responde de su ingreso la entidad dominante. -/
def responsableDelIngresoDeLosRecargosDeLaAgregada (sePresentoExtemporaneamente : Bool) :
    Option ResponsableDelGrupo :=
  if sePresentoExtemporaneamente then some .laEntidadDominante else none


/-- [LIVA 163 nonies.Cinco] Con presentación extemporánea de la agregada responde la dominante; con
presentación en plazo, nadie responde por recargos. -/
theorem laAgregadaExtemporaneaHaceResponderALaDominante :
    responsableDelIngresoDeLosRecargosDeLaAgregada true = some .laEntidadDominante ∧
      responsableDelIngresoDeLosRecargosDeLaAgregada false = none := by
  decide

/-- [LIVA 163 nonies.Siete] Sanción por la no llevanza o conservación del sistema de información: multa
pecuniaria proporcional del 2 por 100 del volumen de operaciones del grupo. -/
def sancionPorNoLlevarElSistemaDeInformacion (volumenDeOperacionesDelGrupo : Centimos) : Centimos :=
  aplicarPorcentaje volumenDeOperacionesDelGrupo 2

/-- [LIVA 163 nonies.Siete] Sanción por inexactitudes u omisiones en el sistema de información: multa
pecuniaria proporcional del 10 por 100 del importe de los bienes y servicios adquiridos a terceros a que se
refiera la información inexacta u omitida. -/
def sancionPorInexactitudesUOmisiones (importeDeLosBienesYServiciosAdquiridosATerceros : Centimos) :
    Centimos :=
  aplicarPorcentaje importeDeLosBienesYServiciosAdquiridosATerceros 10

/-- [LIVA 163 nonies.Siete] Un grupo con 10.000.000 de euros de volumen de operaciones soporta 200.000 euros de
sanción por no llevar el sistema de información. -/
example : sancionPorNoLlevarElSistemaDeInformacion (euros 10000000) = euros 200000 := by decide

/-- [LIVA 163 nonies.Siete] Una información inexacta referida a 100.000 euros de adquisiciones a terceros
determina 10.000 euros de sanción. -/
example : sancionPorInexactitudesUOmisiones (euros 100000) = euros 10000 := by decide

/-- [LIVA 163 nonies.Siete] Las dos sanciones se calculan sobre bases distintas: la primera sobre el volumen de
operaciones del grupo y la segunda sobre el importe de los bienes y servicios adquiridos a terceros. -/
theorem lasDosSancionesTienenBasesDistintas :
    sancionPorNoLlevarElSistemaDeInformacion (euros 1000000) = euros 20000 ∧
      sancionPorInexactitudesUOmisiones (euros 1000000) = euros 100000 := by
  decide

/-- [LIVA 163 nonies.Siete] Las sanciones son compatibles con las que procedan por los arts. 191, 193, 194 y
195 de la Ley 58/2003: se acumulan. -/
def sancionTotal (sancionDel163NoniesSiete sancionDeLosArticulos191A195DeLaLGT : Centimos) : Centimos :=
  sancionDel163NoniesSiete + sancionDeLosArticulos191A195DeLaLGT

/-- [LIVA 163 nonies.Siete] Compatibilidad de sanciones: la del sistema de información se suma a la de la Ley
General Tributaria. -/
theorem lasSancionesDelSistemaDeInformacionSonCompatibles :
    sancionTotal (euros 20000) (euros 60000) = euros 80000 := by
  decide

/-- [LIVA 163 nonies.Siete] El tipo de la sanción por no llevar el sistema de información es del 2 por 100: la
sanción es la quincuagésima parte del volumen de operaciones del grupo. -/
theorem laSancionPorNoLlevarElSistemaEsLaQuincuagesimaParteDelVolumen :
    sancionPorNoLlevarElSistemaDeInformacion (euros 5000000) = euros 100000 := by
  decide

/-- [LIVA 163 nonies.Ocho] Las actuaciones de comprobación se entienden con la entidad dominante como
representante del grupo y también con las entidades dependientes. -/
def seEntiendenLasActuacionesCon (laEntidadDominante : Bool) (lasEntidadesDependientes : Bool) : Bool :=
  laEntidadDominante || lasEntidadesDependientes

/-- [LIVA 163 nonies.Ocho] Basta con que las actuaciones se entiendan con la dominante: es la representante del
grupo. -/
theorem bastaLaDominanteParaLasActuaciones :
    seEntiendenLasActuacionesCon true false = true ∧ seEntiendenLasActuacionesCon false true = true ∧
      seEntiendenLasActuacionesCon false false = false := by
  decide

/-- [LIVA 163 nonies.Ocho] Las actuaciones de comprobación o investigación realizadas a cualquier entidad del
grupo interrumpen el plazo de prescripción del Impuesto referente al total de las entidades desde que la
dominante tiene conocimiento formal de ellas. -/
def entidadesConLaPrescripcionInterrumpida (actuacionSobreAlgunaEntidad conocimientoFormalPorLaDominante : Bool)
    (identificadores : List Nat) : List Nat :=
  if actuacionSobreAlgunaEntidad && conocimientoFormalPorLaDominante then identificadores else []

/-- [LIVA 163 nonies.Ocho] Con una actuación sobre cualquier entidad y el conocimiento formal de la dominante,
la prescripción queda interrumpida para el total de las entidades del grupo. -/
theorem laActuacionSobreUnaEntidadInterrumpeParaTodoElGrupo :
    entidadesConLaPrescripcionInterrumpida true true [1, 2, 3] = [1, 2, 3] := by
  decide

/-- [LIVA 163 nonies.Ocho] Sin el conocimiento formal de la entidad dominante no hay interrupción para el
resto del grupo. -/
theorem sinConocimientoFormalNoHayInterrupcion :
    entidadesConLaPrescripcionInterrumpida true false [1, 2, 3] = [] := by
  decide

/-- [LIVA 163 nonies.Ocho] La interrupción exige las dos cosas: actuación sobre alguna entidad y conocimiento
formal por la dominante. -/
theorem laInterrupcionExigeActuacionYConocimientoFormal :
    entidadesConLaPrescripcionInterrumpida true true [1] = [1] ∧
      entidadesConLaPrescripcionInterrumpida true false [1] = [] ∧
      entidadesConLaPrescripcionInterrumpida false true [1] = [] := by
  decide

/-- [LIVA 163 nonies.Ocho] Las actas y liquidaciones que deriven de la comprobación del régimen especial se
extienden a la entidad dominante. -/
def seExtiendenLasActasALaEntidadDominante (derivanDeLaComprobacionDelRegimenEspecial : Bool) : Bool :=
  derivanDeLaComprobacionDelRegimenEspecial

/-- [LIVA 163 nonies.Ocho] Se entiende que concurre la circunstancia de especial complejidad del art. 150.1 de
la Ley 58/2003 cuando se aplique el régimen especial del grupo de entidades. -/
def concurreLaComplejidadEspecialDelArt150UnoDeLaLGT (seAplicaElRegimenDelGrupo : Bool) : Bool :=
  seAplicaElRegimenDelGrupo

/-- [LIVA 163 nonies.Ocho] Aplicar el régimen del grupo basta para que concurra la especial complejidad del
art. 150.1 de la Ley 58/2003. -/
theorem elRegimenDelGrupoEsDeComplejidadEspecial :
    concurreLaComplejidadEspecialDelArt150UnoDeLaLGT true = true ∧
      concurreLaComplejidadEspecialDelArt150UnoDeLaLGT false = false := by
  decide

/-- [LIVA 163 nonies.Siete] Las entidades que apliquen el régimen responden solidariamente del pago de la deuda
tributaria derivada de este régimen especial. -/
def respondenSolidariamenteDelPago (numeroDeEntidadesQueAplicanElRegimen : Nat) : Bool :=
  decide (1 < numeroDeEntidadesQueAplicanElRegimen)

/-- [LIVA 163 nonies.Siete] y [LIVA 163 nonies.Seis] Con más de una entidad que aplica el régimen hay
responsabilidad solidaria por la deuda y por las sanciones. -/
theorem conVariasEntidadesHayResponsabilidadSolidaria :
    respondenSolidariamenteDelPago 3 = true ∧ respondenSolidariamenteDelPago 1 = false := by
  decide

end LeyEspanola.IVA.RegimenesEspecialesOtros
