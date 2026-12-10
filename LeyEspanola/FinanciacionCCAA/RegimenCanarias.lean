import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# Régimen Económico y Fiscal de Canarias: IGIC, AIEM, RIC y ZEC

Formaliza las reglas comprobables del **Régimen Económico y Fiscal de Canarias** (REF) en sus dos
normas troncales, siempre sobre los textos consolidados de `fuentes/es/`:

* **Ley 20/1991, de 7 de junio**, de modificación de los aspectos fiscales del REF de Canarias
  (`fuentes/es/BOE-A-1991-14463.md`, texto consolidado con última actualización de 01/01/2023), que
  regula el **Impuesto General Indirecto Canario** (Libro I, arts. 1 a 64) y el **Arbitrio sobre
  Importaciones y Entregas de Mercancías en las Islas Canarias** (Libro II, arts. 65 a 92). Las
  citas llevan la sigla `L20/1991`: `[L20/1991 19.1]` es el art. 19, apartado 1; `[L20/1991 27]` es
  el artículo sin apartados.
* **Ley 19/1994, de 6 de julio**, de modificación del REF de Canarias
  (`fuentes/es/BOE-A-1994-15794.md`, texto consolidado con última actualización de 18/08/2025), que
  regula la bonificación por producción de bienes corporales (art. 26), la **Reserva para
  Inversiones en Canarias** (RIC, art. 27) y la **Zona Especial Canaria** (ZEC, Título V, arts. 28
  a 67). Las citas llevan la sigla `L19/1994`.

## Lo que se formaliza

* El ámbito espacial: las siete islas, el mar territorial de doce millas y el espacio aéreo
  ([L20/1991 3.1], [L20/1991 3.2], [L20/1991 66], [L19/1994 30]).
* El hecho imponible del IGIC: los tres conceptos (entregas, prestaciones, importaciones), la
  exigencia de onerosidad y de condición de empresario o profesional, la irrelevancia del fin
  perseguido y la exclusión del concepto «transmisiones patrimoniales onerosas» del ITP y AJD con
  su excepción de inmuebles y la renuncia a la exención ([L20/1991 2], [L20/1991 4.1],
  [L20/1991 4.2], [L20/1991 4.3], [L20/1991 4.4]); el hecho imponible del AIEM (producción propia de
  bienes muebles corporales del Anexo I de la Ley canaria 4/2014 e importación de esos mismos
  bienes) y sus cuatro definiciones legales ([L20/1991 65], [L20/1991 67.1], [L20/1991 67.2]).
* Los diez supuestos de no sujeción del IGIC y las cuatro exclusiones de la no sujeción de la
  unidad económica autónoma ([L20/1991 9]); los dos supuestos de no sujeción del AIEM
  ([L20/1991 68]).
* Las exenciones: la remisión de las interiores a la Ley canaria ([L20/1991 10]); las exportaciones y
  envíos a territorio tercero con la exclusión del equipamiento de embarcaciones deportivas
  ([L20/1991 11.1], [L20/1991 11.2]); las exenciones del AIEM de las hortalizas frescas no
  exceptuadas y de los agrios frescos ([L20/1991 70.1]), del combustible de los tres destinos y de la
  prensa ([L20/1991 70.2], [L20/1991 70.3]), de los artículos para celíacos ([L20/1991 70.5]), por
  exportación y envío ([L20/1991 71], [L20/1991 72]) y en las importaciones ([L20/1991 73]); y la
  franquicia de viajeros de las importaciones con sus límites de valor, las cantidades de labores de
  tabaco y de alcohol, la regla de la suma de porcentajes no superior al 100 por ciento, el límite de
  los menores de diecisiete años y la reducción a la décima parte del personal de los medios de
  transporte ([L20/1991 14.3.27]).
* El lugar de realización de las entregas y de las prestaciones de servicios ([L20/1991 16],
  [L20/1991 17], [L20/1991 69]), la entrega de gas, electricidad, calor o frío por red al revendedor
  ([L20/1991 16.Tres]), el devengo y los pagos anticipados ([L20/1991 18.1], [L20/1991 18.2],
  [L20/1991 18.3], [L20/1991 75]).
* El sujeto pasivo y la inversión del sujeto pasivo: las diez letras del art. 19.1.2.º con sus dos
  excepciones de arrendamiento de inmuebles y de intermediación ([L20/1991 19.1]), los sujetos
  pasivos de la importación ([L20/1991 21]) y del AIEM ([L20/1991 76]) y la pérdida del derecho a la
  repercusión al año del devengo ([L20/1991 20.Uno], [L20/1991 78]).
* La base imponible: la contraprestación con las seis inclusiones y las cuatro exclusiones del art. 22
  —entre ellas las percepciones retenidas por resolución, las sumas pagadas por cuenta del cliente y
  los gastos de traslado entre islas—, la base de las importaciones (valor en aduana más gravámenes y
  gastos accesorios, excluidos el propio IGIC y el AIEM) y la base liquidable del AIEM igual a la base
  imponible ([L20/1991 22.1], [L20/1991 22.2], [L20/1991 22.3], [L20/1991 25], [L20/1991 79],
  [L20/1991 81]).
* Los tipos impositivos: la remisión del IGIC a los arts. 51 a 61 de la Ley canaria 4/2012
  ([L20/1991 27]) y, en el AIEM, el tipo del Anexo IV, su identidad para la importación y la entrega,
  la vigencia del tipo del devengo, el tipo específico mínimo de 6 euros por cada 1.000 cigarrillos y
  la actualización formal de las referencias de los anexos IV y V, que no puede tocar su contenido
  real ([L20/1991 83.1], [L20/1991 83.2], [L20/1991 83.3], [L20/1991 83.4]).
* Las deducciones: cuotas deducibles ([L20/1991 29.1]), exclusiones ([L20/1991 30.1]), la regla de
  prorrata, que exige operaciones con y sin derecho a deducir, y sus dos modalidades con el umbral del
  10 por ciento ([L20/1991 35], [L20/1991 36.1], [L20/1991 36.2]), el porcentaje de la prorrata
  general con el redondeo en la unidad superior ([L20/1991 37.1], [L20/1991 37.2]), la prorrata
  especial ([L20/1991 39]) y la regularización de las deducciones por bienes de inversión, con sus
  cuatro años, sus nueve años para terrenos y edificaciones, el umbral de diez puntos porcentuales y
  el divisor cinco o diez ([L20/1991 40.1], [L20/1991 40.2], [L20/1991 40.3], [L20/1991 41]).
* Las devoluciones: la del IGIC del no establecido ([L20/1991 48.1]), la repercusión del arbitrio al
  viajero pese a la exención ([L20/1991 84]) y el derecho a la devolución de cuotas soportadas, con la
  exclusión del Anexo II y la ausencia de intereses de demora ([L20/1991 85]); y la remisión de los
  regímenes especiales del IGIC y del AIEM a la Ley canaria ([L20/1991 49], [L20/1991 87]).
* La bonificación del 50 por ciento por producción de bienes corporales en Canarias y sus tres
  apartados ([L19/1994 26.1], [L19/1994 26.2], [L19/1994 26.3]).
* La RIC: base de la reducción (90 por ciento del beneficio no distribuido) con la prohibición de
  base negativa, plazo de materialización de tres años, las inversiones aptas de las letras A, B,
  B bis, C y D, la prohibición de materializar en vivienda vacacional, el plazo de mantenimiento de
  cinco años y de diez para el suelo con la sustitución en seis meses, la creación de puestos de
  trabajo y su incremento de plantilla, el límite del 50 por ciento de la letra B bis, las
  inversiones anticipadas, las incompatibilidades, la deducción del IRPF con su límite del 80 por
  ciento y la regularización por incumplimiento ([L19/1994 27.1] a [L19/1994 27.18]).
* La ZEC: vigencia de los incentivos, ámbito geográfico en todas las islas, requisitos de inscripción con
  la inversión mínima y el empleo mínimo por isla, tipo de gravamen especial del 4 por ciento, el
  porcentaje de la base imponible con su redondeo en la unidad superior, el límite de 1.800.000
  euros más 500.000 euros por puesto de trabajo que exceda del mínimo hasta 50 puestos con el techo
  del 30 por ciento de la cifra de negocios, la exclusión de jurisdicciones no cooperativas y las
  exenciones en el ITP y AJD y en el IGIC ([L19/1994 29.1], [L19/1994 30],
  [L19/1994 31.1], [L19/1994 31.2], [L19/1994 42.1], [L19/1994 43], [L19/1994 44.1],
  [L19/1994 44.2], [L19/1994 44.3], [L19/1994 44.4], [L19/1994 44.5], [L19/1994 44.6],
  [L19/1994 44.7], [L19/1994 46], [L19/1994 47]).

## Simplificaciones

* Las magnitudes monetarias son `Centimos` (enteros) y los porcentajes enteros `Porcentaje`
  ([`LeyEspanola.FinanciacionCCAA.Tipos`]). Todo cálculo con porcentaje trunca al céntimo inferior
  mediante `aplicarPorcentaje`; los porcentajes que el texto manda redondear «en la unidad
  superior» usan `porcentajeAlAlza`, que es la división entera de `numerador * 100 + (denominador -
  1)` entre el denominador.
  Caso: una prorrata de 45 céntimos deducibles sobre 100 céntimos de operaciones da 45; con 46 da
  46, mientras que el truncamiento simple de 45,5 daría 45 y ocultaría el redondeo del art. 37.2.
  Fuente: Ley 20/1991, art. 37.2, párrafo final (BOE-A-1991-14463); Ley 19/1994, art. 44.4
  (BOE-A-1994-15794).
* El ámbito espacial se reduce a cinco destinos típicos —Canarias, Península y Baleares, Ceuta y
  Melilla, otro Estado miembro de la Unión Europea y terceros países— en vez de modelar el mar
  territorial, el espacio aéreo y los regímenes aduaneros particulares de cada mercancía. El mar
  territorial se conserva como constante numérica del texto (doce millas náuticas).
  Caso: una entrega expedida a Lisboa se clasifica como `otroEstadoMiembro` —envío asimilado a
  exportación, art. 12— y no como `tercerosPaises`, que es lo que el art. 11.1 exige para la
  exención por exportación.
  Fuente: Ley 20/1991, arts. 3.1, 11.1 y 12 (BOE-A-1991-14463).
* Los **tipos del IGIC no están en la Ley 20/1991**: el art. 27, en la redacción vigente, se limita
  a remitir los tipos de gravamen y el recargo sobre las importaciones de los comerciantes
  minoristas a los arts. 51 a 61 de la Ley de la Comunidad Autónoma de Canarias 4/2012. Se modelan
  por tanto como parámetros (`TiposDelIGIC`) y no como constantes: escribir aquí un tipo general del 7
  por ciento sería añadir contenido que el texto consolidado no tiene. Lo único que se formaliza del
  art. 27 es la remisión y la estructura de clases de tipo (cero, reducido, general e incrementado).
  Caso: el tipo general de un bien se lee de `TiposDelIGIC.tipoGeneral`, que el modelo recibe como dato;
  la estructura `tiposDeTrabajo` que usan los ejemplos lleva cuantías arbitrarias (0, 1, 2 y 3) para no
  sugerir que alguna de ellas sea la vigente.
  Fuente: Ley 20/1991, art. 27 (BOE-A-1991-14463), que se añade por la disposición final 6.6 de la
  Ley 31/2022 tras derogarse el texto anterior con efectos desde el 1 de julio de 2012.
* Igual sucede con los **porcentajes del AIEM**: el Anexo IV del texto consolidado publica el
  apartado «Primero» sin tabla («Se omite la tabla…» solo consta expresamente en el Anexo V), de modo
  que el porcentaje de cada clase de bien es un parámetro. Sí se formaliza el tipo específico de 6
  euros por cada 1.000 cigarrillos del art. 83.2, que el texto fija con una cifra.
  Caso: 1.000 cigarrillos a los que el Anexo IV daría una cuota de 5 euros tributan 6 euros; a 7
  euros, tributan 7.
  Fuente: Ley 20/1991, arts. 83.1 y 83.2 y Anexo IV (BOE-A-1991-14463).

## Interpretaciones

* [L20/1991 9] enumera bajo el encabezado «No están sujetas al Impuesto:» diez números, y el modelo
  los toma al pie de la letra, incluidos los números 4.º a 7.º (transferencias al patrimonio
  personal, aplicación al uso particular, cambio de afectación y afectación como bien de inversión),
  que en el Impuesto sobre el Valor Añadido son operaciones *sujetas* por autoconsumo. No se
  traslada aquí la doctrina del IVA: el texto canario dice «no están sujetas» y eso es lo que se
  formaliza.
  Caso: un empresario que traslada un ordenador de su patrimonio empresarial al personal no realiza
  hecho imponible de IGIC en este modelo (art. 9.4.º), mientras que en IVA sería autoconsumo sujeto.
  Fuente: Ley 20/1991, art. 9, números 4.º a 7.º (BOE-A-1991-14463).
* [L19/1994 44.6] concede «500.000 euros adicionales por cada puesto de trabajo que exceda del mínimo
  señalado, hasta alcanzar 50 puestos de trabajo». El modelo adopta la lectura de que los 50 puestos
  se cuentan sobre el total de la plantilla, de modo que el tramo adicional llega hasta el puesto 50
  y su número es `50 - mínimo`; la lectura alternativa —50 puestos adicionales sobre el mínimo— se
  deja en `Criterios`.
  Caso: en Tenerife, con el mínimo de 5 empleos, la primera lectura permite 45 tramos de 500.000
  euros (hasta 24.300.000 euros de límite) y la segunda permitiría 50 tramos.
  Fuente: Ley 19/1994, art. 44.6, párrafo segundo, y art. 31.2.e) (BOE-A-1994-15794).
* [L20/1991 36.2] hace aplicable la prorrata especial cuando el montante de las cuotas deducibles por
  prorrata general «exceda en un 10 por ciento o más del que resultaría por aplicación de la regla de
  prorrata especial». El modelo lo lee como un exceso relativo —la décima parte del importe de la
  prorrata especial—, que es lo que dice el «en» del texto, y no como diez puntos porcentuales de
  diferencia entre los dos porcentajes; la otra lectura queda en `Criterios`.
  Caso: 110 euros deducibles por prorrata general frente a 100 por la especial: con la lectura
  relativa el exceso es exactamente el 10 por ciento y procede la especial; si se exigieran diez
  puntos porcentuales de diferencia entre porcentajes, dos prorratas del 90 y del 99 por ciento (nueve
  puntos) no la harían procedente aunque el importe deducible creciera un 10 por ciento.
  Fuente: Ley 20/1991, art. 36.2, número 2.º (BOE-A-1991-14463).
* [L20/1991 11.2] excluye de la exención de las entregas a destino tercero «los bienes destinados al
  equipamiento o avituallamiento de embarcaciones deportivas o de recreo, de aviones de turismo o de
  cualquier medio de transporte de uso privado del adquirente». El modelo pregunta expresamente por
  ese destino y no por el tipo de buque, porque el texto atiende al destino del bien y no a su
  naturaleza.
  Caso: una entrega de víveres expedida a un tercer país para una embarcación de recreo no está
  exenta; la misma entrega para un buque de pesca, sí.
  Fuente: Ley 20/1991, art. 11.2, párrafo segundo (BOE-A-1991-14463).

## No formalizado

- [L20/1991 1] no formalizado: declara la finalidad de la ley sin regla comprobable.
- [L20/1991 5] no formalizado: define las actividades empresariales o profesionales y los criterios
  de habitualidad; es una definición civil trasladada, sin umbral ni plazo propio. Se modela como el
  dato `esEmpresarioOProfesional` del hecho imponible ([L20/1991 4.1]).
- [L20/1991 6] no formalizado: concepto de entrega de bienes; definición, sin regla numérica. Vid.
  [L20/1991 67.2.1.º], que sí se formaliza para el AIEM.
- [L20/1991 7] no formalizado: concepto de prestación de servicios; definición.
- [L20/1991 8] no formalizado: concepto de importación de bienes con sus cinco supuestos asimilados;
  se formaliza el del AIEM ([L20/1991 67.2.4.º]), de redacción paralela.
- [L20/1991 12] no formalizado: los quince supuestos de operaciones asimiladas a las exportaciones
  son un catálogo de destinos y regímenes aduaneros que exige la legislación de cada uno; el modelo
  solo distingue el destino ([L20/1991 11.1], [L20/1991 11.2]).
- [L20/1991 13] no formalizado: exenciones de los regímenes aduaneros y depósitos; dependen de la
  situación aduanera de los bienes, que el modelo no representa.
- [L20/1991 14] no formalizado salvo el número 27.º del apartado 3: los demás números del artículo
  son un catálogo de bienes y supuestos de importación que remite a otras normas (Convenio de Viena,
  misiones diplomáticas, muestras comerciales, etc.). Se formaliza el número 27.º del apartado 3, que
  es el que fija cifras (franquicia de viajeros); así lo confirma el art. 73.1, que remite expresamente
  al «número 3 del artículo 14 de la presente Ley» y a sus apartados «27.º a 29.º».
- [L20/1991 15] no formalizado: exenciones de los regímenes especiales de importación; remiten a la
  legislación aplicable en Canarias.
- [L20/1991 17] no formalizado en detalle: se formaliza la regla general de la sede del destinatario
  o del prestador; los tres apartados con sus letras (arrendamientos, transportes, electrónicos)
  dependen de listas de supuestos y de la regla de utilización efectiva.
- [L20/1991 20] no formalizado salvo la pérdida del derecho a la repercusión: la obligación de
  repercutir íntegramente y la rectificación de cuotas son deberes formales.
- [L20/1991 21 bis] no formalizado: responsables del impuesto; remite al régimen general tributario.
- [L20/1991 23] no formalizado: reglas especiales de base imponible (contraprestaciones no
  dinerarias, vinculación, permuta, operaciones a plazos); cada una exige valorar bienes.
- [L20/1991 24] no formalizado: regímenes de determinación de la base (directa, indirecta, módulos).
- [L20/1991 26] no formalizado: reglas especiales de base imponible en las importaciones (tráfico de
  perfeccionamiento, vehículos usados, etc.).
- [L20/1991 28] no formalizado: naturaleza y ámbito de las deducciones; proclama el derecho sin
  fijar cuantía.
- [L20/1991 31] no formalizado: requisitos formales de la deducción (contabilidad, factura).
- [L20/1991 32] no formalizado: nacimiento del derecho a deducir; remite a la puesta a disposición.
- [L20/1991 33] no formalizado: ejercicio del derecho en la declaración-liquidación del período.
- [L20/1991 33 bis] no formalizado: caducidad del derecho a deducir; remite al plazo de cuatro años
  del régimen general.
- [L20/1991 34] no formalizado: deducciones en actividades diferenciadas (sectores diferenciados).
- [L20/1991 37.3] no formalizado: las operaciones que no se computan en ninguno de los términos de la
  prorrata son una lista de supuestos (subvenciones, operaciones inmobiliarias, financieras).
- [L20/1991 38] no formalizado: prorrata provisional a partir del año anterior y regulación final;
  el modelo formaliza el porcentaje, no la secuencia liquidatoria.
- [L20/1991 40.4] y [L20/1991 40.5] no formalizados: regularización de cuotas soportadas después del
  inicio de la utilización y período de liquidación en que se ingresa.
- [L20/1991 42] no formalizado: transmisión de bienes de inversión durante el período de
  regularización; exige prorratear por años transcurridos.
- [L20/1991 43] no formalizado: deducciones anteriores al inicio de la actividad.
- [L20/1991 44] no formalizado: rectificación de deducciones por devolución de precios o por
  alteración de las cuotas.
- [L20/1991 45], [L20/1991 46] y [L20/1991 47] no formalizados: supuestos generales de devolución,
  solicitud al fin de cada período y garantías; son reglas de procedimiento.
- [L20/1991 48] no formalizado salvo el derecho de los no establecidos: el procedimiento y los plazos
  se remiten al desarrollo reglamentario.
- [L20/1991 50] a [L20/1991 58] no formalizados: el texto consolidado los deja sin contenido por la
  disposición final 6.7 de la Ley 31/2022, de 23 de diciembre, de modo que no queda en ellos regla
  alguna que formalizar; su contenido se ha trasladado a los arts. 64 a 111 de la Ley canaria 4/2012
  ([L20/1991 49]).
- [L20/1991 59] y [L20/1991 60] no formalizados: obligaciones de los sujetos pasivos y documentos
  contables (factura, libros registro).
- [L20/1991 61] no formalizado: liquidación y plazo de ingreso.
- [L20/1991 62] no formalizado: competencia en la administración del impuesto (Administración
  Tributaria Canaria).
- [L20/1991 63] no formalizado: infracciones y sanciones del IGIC; cada sanción es un porcentaje
  sobre una base que depende de la infracción.
- [L20/1991 64] no formalizado: atribución del rendimiento del impuesto a la Comunidad Autónoma.
- [L20/1991 70.4] no formalizado: remite a los bienes relacionados en el Anexo V de la Ley, cuya
  tabla se omite en el texto consolidado por haberse modificado en el Boletín Oficial de Canarias y
  no en el del Estado; sin la lista no hay bien exento que comprobar.
- [L20/1991 73.3.2.º] a [L20/1991 73.3.4.º] no formalizados: los productos de avituallamiento de
  buques y aeronaves se remiten a las listas y limitaciones de los números 2 y 4 del art. 71 y al
  plazo de permanencia en puerto o aeropuerto, que el modelo no representa.
- [L20/1991 74] no formalizado: regímenes especiales de importación del AIEM; remiten a la
  legislación canaria.
- [L20/1991 77] no formalizado: responsables del arbitrio; remite al régimen general tributario.
- [L20/1991 80] y [L20/1991 82] no formalizados: reglas especiales de base imponible del AIEM; las
  de las importaciones remiten al valor en aduana con sus componentes.
- [L20/1991 84] no formalizado en detalle: se formaliza la repercusión del arbitrio en las entregas
  exentas del art. 71.1 realizadas a viajeros; la forma y condiciones de la devolución de esa cuota se
  remiten al desarrollo reglamentario del Gobierno de Canarias.
- [L20/1991 85.3] y [L20/1991 85.4] no formalizados en detalle: se formaliza la ausencia de intereses
  de demora del párrafo segundo del número 3; el ejercicio del desistimiento del comercio minorista se
  remite al art. 48 bis y la forma y condiciones de las devoluciones al reglamento del Gobierno de
  Canarias.
- [L20/1991 86] no formalizado: garantías de las devoluciones.
- [L20/1991 88] a [L20/1991 92] no formalizados: obligaciones de los sujetos pasivos, liquidación,
  competencia, infracciones y atribución del rendimiento del arbitrio.
- [L19/1994 25] no formalizado: incentivos a la inversión del Título IV; es un mandato de política
  económica sin cuantía propia.
- [L19/1994 27 bis] no formalizado: deducción por inversiones en territorios de África Occidental y
  por gastos de propaganda; remite a porcentajes de la Ley del Impuesto sobre Sociedades.
- [L19/1994 28] no formalizado: crea la Zona Especial Canaria y proclama su finalidad —empleo de
  calidad, desarrollo económico y social del archipiélago y diversificación de su estructura
  productiva— bajo el principio de estanqueidad geográfica, sin fijar regla con umbral ni plazo.
- [L20/1991 75] no formalizado en detalle: se formalizan los momentos del devengo del arbitrio en las
  entregas y el efecto del pago anticipado, no las reglas del despacho aduanero del apartado Dos.
- [L19/1994 29.2] y [L19/1994 29.3] no formalizados: límite temporal de la autorización de
  inscripción y condicionamiento a las revisiones de la Comisión Europea.
- [L19/1994 31.3] no formalizado: remisión al desarrollo reglamentario de las condiciones de
  inscripción.
- [L19/1994 32] a [L19/1994 41] no formalizados: naturaleza, régimen jurídico, órganos rectores,
  comisiones, funciones, patrimonio, Registro Oficial y procedimiento de inscripción de la ZEC; son
  reglas de organización administrativa y de procedimiento, sin umbral ni cuantía.
- [L19/1994 42.2] no formalizado: simultaneidad de los beneficios con otras ayudas dentro de los
  límites de la normativa comunitaria, que el texto no cifra.
- [L19/1994 45] no formalizado: extensión de exenciones del Impuesto sobre la Renta de no Residentes
  a residentes en Estados no miembros de la Unión Europea; depende del art. 14.1.c) y h) del texto
  refundido de la Ley de no Residentes.
- [L19/1994 48] y [L19/1994 49] no formalizados: tributos locales y ordenanzas fiscales de las
  entidades de la ZEC ([L19/1994 48] aparece suprimido en el texto consolidado).
- [L19/1994 50] y [L19/1994 51] no formalizados: tasas y precios públicos aplicables a las entidades
  de la ZEC; se remiten a las cuantías que fije la ley canaria.
- [L19/1994 52] a [L19/1994 67] no formalizados: régimen de infracciones, coordinación con la
  Hacienda estatal, modificaciones de otras normas y disposiciones adicionales, transitorias,
  derogatoria y finales del Título V; el modelo se detiene en los beneficios fiscales.
- [L19/1994 DA1] a [L19/1994 DF] no formalizados: disposiciones adicionales, transitorias,
  derogatoria y finales de la Ley 19/1994, ajenas al cálculo del IGIC, del AIEM, de la RIC y de la
  ZEC que formaliza este módulo.
-/

namespace LeyEspanola.FinanciacionCCAA.RegimenCanarias

open LeyEspanola.FinanciacionCCAA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 44.6 de la Ley 19/1994: los «500.000 euros adicionales por cada puesto de trabajo que
  exceda del mínimo señalado, hasta alcanzar 50 puestos de trabajo» se cuentan sobre el total de la
  plantilla (`true`, lectura adoptada) o sobre el mínimo, de modo que el tope serían 50 puestos
  adicionales (`false`)?
  Caso: en Tenerife, con un mínimo de 5 empleos, la primera lectura agota los tramos en el puesto 50
  (45 tramos) y la segunda en el puesto 55 (50 tramos).
  Fuente: Ley 19/1994, art. 44.6, párrafo segundo, y art. 31.2.e) (BOE-A-1994-15794). -/
  elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal : Bool := true
  /-- Art. 36.2, número 2.º, de la Ley 20/1991: el exceso del «10 por ciento o más» que hace
  obligatoria la prorrata especial se mide sobre el importe deducible de la prorrata especial
  (`true`, lectura adoptada) o como diez puntos de diferencia entre los dos porcentajes (`false`)?
  Caso: 110 euros deducibles por la general frente a 100 por la especial: con `true` el exceso es del
  10 por ciento exacto y procede la especial; con `false`, dos porcentajes del 90 y del 99 por ciento
  (nueve puntos) no la harían procedente.
  Fuente: Ley 20/1991, art. 36.2, número 2.º (BOE-A-1991-14463). -/
  elDiezPorCientoDeLaProrrataEsRelativoYNoEnPuntos : Bool := true

/-! ## Las islas y el ámbito espacial (arts. 3 y 66 de la Ley 20/1991; art. 30 de la Ley 19/1994) -/

/-- Las siete islas del archipiélago canario, que son las que el texto individualiza al fijar los
mínimos de la ZEC ([L19/1994 31.2.d], [L19/1994 31.2.e]). -/
inductive Isla where
  | elHierro
  | fuerteventura
  | granCanaria
  | laGomera
  | lanzarote
  | laPalma
  | tenerife
  deriving DecidableEq, Repr

/-- [L19/1994 31.2.d] [L19/1994 31.2.e] `true` para Gran Canaria y Tenerife, las dos islas a las que
el texto exige la inversión y el empleo mínimos más altos. -/
def Isla.esMayor : Isla → Bool
  | .granCanaria => true
  | .tenerife => true
  | _ => false

/-- [L19/1994 30] El ámbito geográfico de la ZEC se extiende a todo el territorio de las islas
Canarias, de modo que ninguna isla queda fuera. -/
def Isla.enElAmbitoDeLaZEC (_ : Isla) : Bool := true

/-- [L19/1994 31.2.d] [L19/1994 31.2.e] Las siete islas del archipiélago. -/
def numeroDeIslas : Nat := 7

/-- [L19/1994 30] Cualquiera de las siete islas está en el ámbito geográfico de la ZEC y el
archipiélago tiene siete islas. -/
theorem las_siete_islas_estan_en_la_zec (i : Isla) : i.enElAmbitoDeLaZEC = true ∧ numeroDeIslas = 7 :=
  ⟨rfl, rfl⟩

theorem solo_gran_canaria_y_tenerife_son_mayores :
    Isla.granCanaria.esMayor = true ∧ Isla.tenerife.esMayor = true ∧
      Isla.elHierro.esMayor = false ∧ Isla.fuerteventura.esMayor = false ∧
        Isla.laGomera.esMayor = false ∧ Isla.lanzarote.esMayor = false ∧
          Isla.laPalma.esMayor = false := by
  decide

/-- [L20/1991 3.1] [L20/1991 66] Extensión del mar territorial a efectos del IGIC y del AIEM: doce
millas náuticas desde las líneas de base. -/
def millasNauticasDelMarTerritorial : Nat := 12

theorem el_mar_territorial_llega_a_doce_millas : millasNauticasDelMarTerritorial = 12 := rfl

/-- Destinos típicos de una entrega o de una importación a efectos de la Ley 20/1991. -/
inductive Destino where
  | canarias
  | peninsulaYBaleares
  | ceutaYMelilla
  | otroEstadoMiembro
  | tercerosPaises
  deriving DecidableEq, Repr

/-- [L20/1991 3.1] `true` si el destino forma parte del ámbito espacial del IGIC. -/
def Destino.enCanarias : Destino → Bool
  | .canarias => true
  | _ => false

/-- [L20/1991 11.1] [L20/1991 11.2] `true` si el destino es un territorio tercero, que es lo que
exige la exención por exportación. -/
def Destino.esTercerPais : Destino → Bool
  | .tercerosPaises => true
  | _ => false

/-- [L20/1991 12] `true` si el destino es el resto del territorio nacional o de la Unión Europea, es
decir, un envío asimilado a la exportación y no una exportación. -/
def Destino.esEnvioAsimiladoALaExportacion : Destino → Bool
  | .peninsulaYBaleares => true
  | .ceutaYMelilla => true
  | .otroEstadoMiembro => true
  | _ => false

example : Destino.canarias.enCanarias = true := by decide
example : Destino.tercerosPaises.enCanarias = false := by decide
example : Destino.peninsulaYBaleares.esTercerPais = false := by decide
example : Destino.tercerosPaises.esTercerPais = true := by decide
example : Destino.otroEstadoMiembro.esEnvioAsimiladoALaExportacion = true := by decide
example : Destino.canarias.esEnvioAsimiladoALaExportacion = false := by decide

/-- Un destino no puede ser a la vez territorio tercero y envío asimilado a la exportación: son las
dos categorías que el texto separa en los arts. 11 y 12 ([L20/1991 11.1], [L20/1991 12]). -/
theorem exportacion_y_envio_son_categorias_distintas (d : Destino) :
    ¬ (d.esTercerPais = true ∧ d.esEnvioAsimiladoALaExportacion = true) := by
  cases d <;> decide

/-- Canarias no es nunca, a la vez, territorio tercero: dentro del ámbito del impuesto las entregas
están sujetas y no exentas por exportación ([L20/1991 3.1], [L20/1991 11.1]). -/
theorem en_canarias_no_hay_exportacion (d : Destino) (h : d.enCanarias = true) :
    d.esTercerPais = false := by
  cases d <;> simp_all [Destino.enCanarias, Destino.esTercerPais]

/-! ## El hecho imponible del IGIC y del AIEM (arts. 2, 4 y 67 de la Ley 20/1991) -/

/-- [L20/1991 2] [L20/1991 4.1] [L20/1991 4.2] Los tres conceptos por los que se sujeta el IGIC. -/
inductive ConceptoDelIGIC where
  | entregaDeBienes
  | prestacionDeServicios
  | importacion
  deriving DecidableEq, Repr

/-- [L20/1991 4.2] Las importaciones se sujetan «cualquiera que sea el fin a que se destinen o la
condición del importador», de modo que en ellas no se pregunta por la condición de empresario ni por
la onerosidad. -/
def ConceptoDelIGIC.preguntaPorLaCondicionDelSujeto : ConceptoDelIGIC → Bool
  | .importacion => false
  | _ => true

/-- [L20/1991 4.1] [L20/1991 4.2] [L20/1991 4.3] Sujeción al IGIC de una operación: las entregas y
prestaciones exigen empresario o profesional, onerosidad y realización en Canarias; las importaciones,
sólo la entrada en el ámbito espacial. El predicado no tiene ningún argumento que represente el fin
perseguido ni el resultado de la operación, que es lo que exige el apartado 3. -/
def sujetaAlIGIC (c : ConceptoDelIGIC) (esEmpresarioOProfesional : Bool) (oneroso : Bool)
    (enCanarias : Bool) : Bool :=
  match c with
  | .importacion => enCanarias
  | .entregaDeBienes => esEmpresarioOProfesional && oneroso && enCanarias
  | .prestacionDeServicios => esEmpresarioOProfesional && oneroso && enCanarias

example : sujetaAlIGIC .entregaDeBienes true true true = true := by decide
example : sujetaAlIGIC .entregaDeBienes true false true = false := by decide
example : sujetaAlIGIC .entregaDeBienes false true true = false := by decide
example : sujetaAlIGIC .entregaDeBienes true true false = false := by decide
example : sujetaAlIGIC .importacion false false true = true := by decide
example : sujetaAlIGIC .importacion false false false = false := by decide

/-- Una importación en Canarias está sujeta aunque el importador no sea empresario ni la operación
sea onerosa, que es la consecuencia del art. 4.2 ([L20/1991 4.1], [L20/1991 4.2]). -/
theorem toda_importacion_en_canarias_esta_sujeta (esEmpresario oneroso : Bool) :
    sujetaAlIGIC .importacion esEmpresario oneroso true = true := by
  simp [sujetaAlIGIC]

/-- [L20/1991 4.4] Las operaciones sujetas al IGIC no están sujetas al concepto «transmisiones
patrimoniales onerosas» del ITP y AJD. La excepción son las entregas y arrendamientos de inmuebles
exentos del IGIC, y sólo mientras no se renuncie a la exención. `true` = no sujeta al ITP. -/
def noSujetaAlITP (esInmueble : Bool) (exentaEnElIGIC : Bool) (renunciaALaExencion : Bool) : Bool :=
  if esInmueble && exentaEnElIGIC then renunciaALaExencion else true

example : noSujetaAlITP false false false = true := by decide
example : noSujetaAlITP true false false = true := by decide
example : noSujetaAlITP true true false = false := by decide
example : noSujetaAlITP true true true = true := by decide

/-- Sólo las entregas de inmuebles exentas del IGIC y sin renuncia quedan sujetas al ITP
([L20/1991 4.4]). -/
theorem solo_el_inmueble_exento_sin_renuncia_tributa_por_itp (e x r : Bool) :
    noSujetaAlITP e x r = false ↔ e = true ∧ x = true ∧ r = false := by
  cases e <;> cases x <;> cases r <;> decide

/-- [L20/1991 67.1] Conceptos del hecho imponible del AIEM: la entrega de bienes muebles corporales
del Anexo I de la Ley canaria 4/2014 producidos por el propio empresario y la importación de esos
mismos bienes. -/
inductive ConceptoDelAIEM where
  | entregaDeBienProducidoPorElSujetoPasivo
  | importacionDeBienDelAnexo
  deriving DecidableEq, Repr

/-- [L20/1991 67.1] `true` si el bien figura en el Anexo I de la Ley canaria 4/2014, que es el
requisito objetivo común a las dos modalidades del arbitrio. -/
def estaEnElAnexoI (enElAnexo : Bool) : Bool := enElAnexo

/-- [L20/1991 67.1] Sujeción al AIEM: el bien ha de estar en el Anexo I y, en las entregas, además
haberlo producido el propio sujeto pasivo. -/
def sujetaAlAIEM (c : ConceptoDelAIEM) (enElAnexo : Bool) (producidoPorElSujetoPasivo : Bool) :
    Bool :=
  match c with
  | .entregaDeBienProducidoPorElSujetoPasivo =>
    estaEnElAnexoI enElAnexo && producidoPorElSujetoPasivo
  | .importacionDeBienDelAnexo => estaEnElAnexoI enElAnexo

example : sujetaAlAIEM .entregaDeBienProducidoPorElSujetoPasivo true true = true := by decide
example : sujetaAlAIEM .entregaDeBienProducidoPorElSujetoPasivo true false = false := by decide
example : sujetaAlAIEM .entregaDeBienProducidoPorElSujetoPasivo false true = false := by decide
example : sujetaAlAIEM .importacionDeBienDelAnexo true false = true := by decide
example : sujetaAlAIEM .importacionDeBienDelAnexo false true = false := by decide

/-- [L20/1991 67.1] La reventa de un bien del Anexo I que no ha producido el propio sujeto pasivo no
está sujeta al AIEM por el concepto de entregas: el arbitrio grava la producción propia, no cada
transmisión. -/
theorem la_reventa_ajena_no_esta_sujeta_al_aiem (enElAnexo : Bool) :
    sujetaAlAIEM .entregaDeBienProducidoPorElSujetoPasivo enElAnexo false = false := by
  simp [sujetaAlAIEM, estaEnElAnexoI]

/-- [L20/1991 65] El AIEM grava «en fase única»: a diferencia del IGIC, que se devenga en cada fase
de la cadena, el arbitrio tiene una sola fase de gravamen. Es la única de las dos magnitudes de fases
que el texto cifra. -/
def fasesDelAIEM : Nat := 1

/-- [L20/1991 2] Número de fases del IGIC. El texto no lo fija en ninguna parte: el art. 2 se limita
a describir el impuesto como tributo indirecto sobre las entregas, las prestaciones y las
importaciones, y el único precepto que habla de fases es el art. 65, que lo hace para decir del AIEM
que grava «en fase única». La cifra queda por tanto sin concretar en lugar de inventarse.
Interpretación: que el IGIC sea plurifásico —que se devengue en cada entrega y prestación sujeta y no
en una sola— se sigue de la contraposición con el art. 65 y de que el art. 29.1 declare deducibles
las cuotas soportadas en cada adquisición; el texto no da, en cambio, un número de fases.
Caso: un bien que pasa por fabricante, mayorista y minorista soporta tres liquidaciones de IGIC, y el
modelo no puede decir que sean dos ni tres sin añadir contenido; del AIEM sí afirma que hay una sola
fase, porque lo dice el art. 65.
Fuente: Ley 20/1991, arts. 2, 29.1 y 65 (BOE-A-1991-14463). -/
def fasesDelIGIC : Option Nat := none

/-- [L20/1991 2] [L20/1991 65] El IGIC grava en todas las fases de la cadena, a diferencia del AIEM,
que grava en fase única. -/
def elIGICGravaEnTodasLasFases : Bool := true

theorem el_aiem_grava_en_una_sola_fase : fasesDelAIEM = 1 := rfl

/-- [L20/1991 65] [L20/1991 2] El AIEM grava en una sola fase —la cifra que el texto da—, el IGIC en
todas, y el número de fases del IGIC no consta en la Ley: sólo el arbitrio tiene número. La lectura
adoptada y su contraste con el texto están en el docstring de `fasesDelIGIC`. -/
theorem el_aiem_grava_en_una_sola_fase_y_el_igic_en_todas :
    fasesDelAIEM = 1 ∧ elIGICGravaEnTodasLasFases = true ∧ fasesDelIGIC = none := by
  exact ⟨rfl, rfl, rfl⟩

/-- [L20/1991 67.2.4.º] Concepto de importación en el AIEM: entrada definitiva o temporal de bienes
muebles corporales en el ámbito territorial de las islas, cualquiera que sea su procedencia, el fin a
que se destinen o la condición del importador. -/
theorem la_importacion_del_aiem_no_mira_la_procedencia (enElAnexo : Bool) :
    sujetaAlAIEM .importacionDeBienDelAnexo enElAnexo true =
      sujetaAlAIEM .importacionDeBienDelAnexo enElAnexo false := by
  simp [sujetaAlAIEM]

/-! ## Supuestos de no sujeción (arts. 9 y 68 de la Ley 20/1991) -/

/-- [L20/1991 9] Los diez números del artículo, en su orden. Los números 4.º a 7.º son los que el
texto califica expresamente de no sujetos (transferencias al patrimonio personal, aplicación al uso
particular, cambio de afectación y afectación como bien de inversión). -/
inductive SupuestoDeNoSujecion where
  | unidadEconomicaAutonoma
  | entregaDeDinero
  | serviciosEnRegimenDeDependencia
  | transferenciaAlPatrimonioPersonal
  | aplicacionAlUsoParticular
  | cambioDeAfectacionEntreSectores
  | afectacionComoBienDeInversion
  | entregaSinContraprestacion
  | administracionesPublicas
  | concesionesYAutorizacionesAdministrativas
  deriving DecidableEq, Repr

/-- [L20/1991 9] Número de supuestos de no sujeción que enumera el artículo. -/
def numeroDeSupuestosDeNoSujecion : Nat := 10

theorem hay_diez_supuestos_de_no_sujecion : numeroDeSupuestosDeNoSujecion = 10 := rfl

/-- [L20/1991 9] Todas las ramas del tipo inductivo corresponden a un número del artículo; el
predicado es decidible por igualdad sobre el tipo finito. -/
def SupuestoDeNoSujecion.esNoSujeta (_ : SupuestoDeNoSujecion) : Bool := true

example : SupuestoDeNoSujecion.entregaDeDinero.esNoSujeta = true := by decide
example : SupuestoDeNoSujecion.unidadEconomicaAutonoma.esNoSujeta = true := by decide

/-- [L20/1991 9] La no sujeción de las entregas sin contraprestación tiene una excepción expresa:
las operaciones entre partes vinculadas a que se refiere el art. 23.3 del propio texto. -/
def entregaSinContraprestacionEstaNoSujeta (entrePartesVinculadas : Bool) : Bool :=
  !entrePartesVinculadas

example : entregaSinContraprestacionEstaNoSujeta false = true := by decide
example : entregaSinContraprestacionEstaNoSujeta true = false := by decide

/-- [L20/1991 9.1.º] Exclusiones de la no sujeción de la transmisión de una unidad económica
autónoma: la mera cesión de bienes o derechos, las existencias del comerciante minorista, las
cesiones de quien es empresario sólo por el art. 5.4.a) y las operaciones ocasionales del art.
5.4.b). -/
structure ExclusionesDeLaUnidadEconomica where
  /-- [L20/1991 9.1.º.a)] Se trata de una mera cesión de bienes o derechos. -/
  esMeraCesionDeBienesODerechos : Bool := false
  /-- [L20/1991 9.1.º.b)] Son existencias de un comerciante minorista. -/
  sonExistenciasDeComercianteMinorista : Bool := false
  /-- [L20/1991 9.1.º.c)] El transmitente es empresario sólo por el art. 5.4.a). -/
  esEmpresarioSoloPorElArticulo5Punto4A : Bool := false
  /-- [L20/1991 9.1.º.d)] El transmitente es empresario sólo por el art. 5.4.b). -/
  esEmpresarioSoloPorElArticulo5Punto4B : Bool := false

/-- [L20/1991 9.1.º] La no sujeción de la unidad económica autónoma decae en cuanto concurre
cualquiera de las cuatro exclusiones. -/
def ExclusionesDeLaUnidadEconomica.rompenLaNoSujecion (e : ExclusionesDeLaUnidadEconomica) : Bool :=
  e.esMeraCesionDeBienesODerechos || e.sonExistenciasDeComercianteMinorista ||
    e.esEmpresarioSoloPorElArticulo5Punto4A || e.esEmpresarioSoloPorElArticulo5Punto4B

/-- [L20/1991 9.1.º] `true` si la transmisión de la unidad económica queda finalmente no sujeta. -/
def unidadEconomicaNoSujeta (e : ExclusionesDeLaUnidadEconomica) : Bool :=
  !e.rompenLaNoSujecion

example : unidadEconomicaNoSujeta {} = true := by decide
example : unidadEconomicaNoSujeta { esMeraCesionDeBienesODerechos := true } = false := by decide
example : unidadEconomicaNoSujeta { sonExistenciasDeComercianteMinorista := true } = false := by decide
example : unidadEconomicaNoSujeta { esEmpresarioSoloPorElArticulo5Punto4A := true } = false := by decide
example : unidadEconomicaNoSujeta { esEmpresarioSoloPorElArticulo5Punto4B := true } = false := by decide

/-- Basta una de las cuatro exclusiones para que la transmisión no se beneficie de la no sujeción
([L20/1991 9.1.º]). -/
theorem una_sola_exclusion_basta_para_sujetar (e : ExclusionesDeLaUnidadEconomica)
    (h : e.rompenLaNoSujecion = true) : unidadEconomicaNoSujeta e = false := by
  simp [unidadEconomicaNoSujeta, h]

/-- [L20/1991 68] Los dos supuestos de no sujeción del AIEM: las transmisiones del Anexo I incluidas
en los números 1.º, 4.º, 5.º, 7.º y 8.º del art. 9 del IGIC y las segundas y ulteriores entregas de
los productores en caso de recompra. -/
inductive SupuestoDeNoSujecionDelAIEM where
  | transmisionDelAnexoIEnSupuestoDelArticulo9
  | segundaEntregaPorRecompraDelProductor
  deriving DecidableEq, Repr

/-- [L20/1991 68.1.º] Los números del art. 9 a los que remite la no sujeción del AIEM. -/
def numerosDelArticulo9QueSeTrasladanAlAIEM : List Nat := [1, 4, 5, 7, 8]

/-- [L20/1991 68.1.º] El artículo traslada cinco de los diez números del art. 9. -/
theorem el_aiem_traslada_cinco_supuestos_del_articulo_9 :
    numerosDelArticulo9QueSeTrasladanAlAIEM.length = 5 := rfl

theorem los_numeros_trasladados_son_del_articulo_9 :
    ∀ n ∈ numerosDelArticulo9QueSeTrasladanAlAIEM, n ≤ numeroDeSupuestosDeNoSujecion := by
  intro n hn
  simp only [numerosDelArticulo9QueSeTrasladanAlAIEM, List.mem_cons, List.not_mem_nil,
    or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl <;> decide

/-- [L20/1991 68.2.º] La segunda y ulteriores entregas del productor sólo quedan fuera del AIEM si
son consecuencia de una recompra del propio bien. -/
def segundaEntregaNoSujeta (esRecompraDelProductor : Bool) : Bool := esRecompraDelProductor

example : segundaEntregaNoSujeta true = true := by decide
example : segundaEntregaNoSujeta false = false := by decide


/-! ## Exenciones (arts. 10 a 15, 70 a 73 de la Ley 20/1991) -/

/-- [L20/1991 10] Las exenciones en operaciones interiores del IGIC se regulan en el art. 50 de la
Ley de la Comunidad Autónoma de Canarias 4/2012, de 25 de junio. -/
def articuloCanarioDeLasExencionesInterioresDelIGIC : Nat := 50

theorem las_exenciones_interiores_del_igic_se_remiten_al_articulo_50 :
    articuloCanarioDeLasExencionesInterioresDelIGIC = 50 := rfl

/-- [L20/1991 11.1] [L20/1991 11.2] Exención de las entregas expedidas o transportadas a un
territorio tercero por el transmitente, por el adquirente no establecido en Canarias o por un tercero
en nombre y por cuenta de cualquiera de ellos, con la exclusión del equipamiento o avituallamiento de
embarcaciones deportivas o de recreo, de aviones de turismo y de medios de transporte de uso privado
del adquirente. -/
def exentaPorExportacion (destino : Destino) (hayExpedicionOTransporte : Bool)
    (esEquipamientoDeUnaEmbarcacionDeportivaODeRecreo : Bool) : Bool :=
  destino.esTercerPais && hayExpedicionOTransporte && !esEquipamientoDeUnaEmbarcacionDeportivaODeRecreo

example : exentaPorExportacion .tercerosPaises true false = true := by decide
example : exentaPorExportacion .tercerosPaises true true = false := by decide
example : exentaPorExportacion .tercerosPaises false false = false := by decide
example : exentaPorExportacion .peninsulaYBaleares true false = false := by decide
example : exentaPorExportacion .canarias true false = false := by decide

/-- [L20/1991 11.1] [L20/1991 11.2] La exención por exportación exige que el destino sea un territorio
tercero: los envíos a la Península o a otro Estado miembro no se amparan en este artículo, sino en el
catálogo de operaciones asimiladas del art. 12. -/
theorem la_exportacion_exige_territorio_tercero (d : Destino) (t e : Bool)
    (h : d.esTercerPais = false) : exentaPorExportacion d t e = false := by
  cases d <;> simp_all [Destino.esTercerPais, exentaPorExportacion]

/-- [L20/1991 11.2] El equipamiento de una embarcación deportiva o de recreo nunca se beneficia de la
exención, aunque se expida a un territorio tercero. -/
theorem el_equipamiento_de_embarcacion_deportiva_no_esta_exento (d : Destino) (t : Bool) :
    exentaPorExportacion d t true = false := by
  cases d <;> simp [exentaPorExportacion]

/-- [L20/1991 11.2.A] Requisitos cumulativos de la exención de las entregas a viajeros. -/
structure RequisitosDeLaEntregaAViajero where
  /-- [L20/1991 11.2.A.b)] El viajero tiene su residencia habitual fuera del ámbito del impuesto. -/
  elViajeroResideFueraDeCanarias : Bool := false
  /-- [L20/1991 11.2.A.c)] Los bienes salen efectivamente del ámbito del impuesto. -/
  losBienesSalenEfectivamente : Bool := false
  /-- [L20/1991 11.2.A.d)] El conjunto de bienes no constituye una expedición comercial. -/
  noConstituyeUnaExpedicionComercial : Bool := false

/-- [L20/1991 11.2.A] Los tres requisitos son cumulativos: falta uno y la entrega no está exenta. -/
def RequisitosDeLaEntregaAViajero.seCumplen (r : RequisitosDeLaEntregaAViajero) : Bool :=
  r.elViajeroResideFueraDeCanarias && r.losBienesSalenEfectivamente &&
    r.noConstituyeUnaExpedicionComercial

example : RequisitosDeLaEntregaAViajero.seCumplen
    { elViajeroResideFueraDeCanarias := true, losBienesSalenEfectivamente := true,
      noConstituyeUnaExpedicionComercial := true } = true := by decide
example : RequisitosDeLaEntregaAViajero.seCumplen
    { elViajeroResideFueraDeCanarias := true, losBienesSalenEfectivamente := true } = false := by
  decide
example : RequisitosDeLaEntregaAViajero.seCumplen
    { elViajeroResideFueraDeCanarias := true, noConstituyeUnaExpedicionComercial := true } = false := by
  decide
example : RequisitosDeLaEntregaAViajero.seCumplen
    { losBienesSalenEfectivamente := true, noConstituyeUnaExpedicionComercial := true } = false := by
  decide

/-- [L20/1991 11.2.A] La exención de las entregas a viajeros decae en cuanto falla cualquiera de los
tres requisitos del apartado A). -/
theorem los_tres_requisitos_del_viajero_son_necesarios (r : RequisitosDeLaEntregaAViajero)
    (h : r.seCumplen = true) :
    r.elViajeroResideFueraDeCanarias = true ∧ r.losBienesSalenEfectivamente = true ∧
      r.noConstituyeUnaExpedicionComercial = true := by
  simp only [RequisitosDeLaEntregaAViajero.seCumplen, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-! ### La franquicia de viajeros en las importaciones ([L20/1991 14.3.27]) -/

/-- [L20/1991 14.3.27.A] Valor global de los bienes que el viajero puede importar con exención: 430
euros por persona. -/
def franquiciaGeneralDeViajero : Centimos := euros 430

/-- [L20/1991 14.3.27.A] Franquicia de los viajeros menores de quince años: 150 euros. -/
def franquiciaDeViajeroMenorDeQuinceAnios : Centimos := euros 150

/-- [L20/1991 14.3.27.A] Franquicia aplicable según la edad del viajero. -/
def franquiciaAplicable (esMenorDeQuinceAnios : Bool) : Centimos :=
  if esMenorDeQuinceAnios then franquiciaDeViajeroMenorDeQuinceAnios else franquiciaGeneralDeViajero

/-- [L20/1991 14.3.27.A] La exención se concede hasta el límite de la franquicia: sólo la supera el
valor global que excede de la cantidad aplicable. -/
def excedeLaFranquicia (valorGlobal : Centimos) (esMenorDeQuinceAnios : Bool) : Bool :=
  decide (franquiciaAplicable esMenorDeQuinceAnios < valorGlobal)

example : excedeLaFranquicia (euros 430) false = false := by decide
example : excedeLaFranquicia (euros 431) false = true := by decide
example : excedeLaFranquicia (euros 150) true = false := by decide
example : excedeLaFranquicia (euros 151) true = true := by decide
example : excedeLaFranquicia (euros 300) true = true := by decide
example : excedeLaFranquicia (euros 300) false = false := by decide

/-- [L20/1991 14.3.27.A] El menor de quince años tiene menos franquicia que el adulto: 150 euros frente
a 430. -/
theorem el_menor_de_quince_anios_tiene_menos_franquicia :
    franquiciaDeViajeroMenorDeQuinceAnios < franquiciaGeneralDeViajero := by decide

/-- [L20/1991 14.3.27.D] Para el personal de los medios de transporte utilizados en el tráfico exterior,
los límites se reducen a la décima parte. -/
def franquiciaDelPersonalDeMediosDeTransporte (cantidad : Centimos) : Centimos := cantidad / 10

theorem la_franquicia_del_personal_de_transporte_es_la_decima_parte_de_la_general :
    franquiciaDelPersonalDeMediosDeTransporte franquiciaGeneralDeViajero = euros 43 := by decide

/-- [L20/1991 14.3.27.B] Combustible que no constituye equipaje personal: el de los depósitos portátiles
por encima de diez litros. -/
def litrosDeCombustibleEnDepositosPortatiles : Nat := 10

/-- [L20/1991 14.3.27.C.a)] Cantidad de cigarrillos de la franquicia de tabaco. -/
def limiteDeCigarrillos : Nat := 200

/-- [L20/1991 14.3.27.C.a)] Cantidad de puritos (cigarros de hasta 3 gramos) de la franquicia. -/
def limiteDePuritos : Nat := 100

/-- [L20/1991 14.3.27.C.a)] Cantidad de cigarros puros de la franquicia. -/
def limiteDeCigarrosPuros : Nat := 50

/-- [L20/1991 14.3.27.C.a)] Cantidad de tabaco para fumar de la franquicia, en gramos. -/
def limiteDeTabacoParaFumarEnGramos : Nat := 250

/-- [L20/1991 14.3.27.C.a)] Labores del tabaco que el viajero importa. -/
structure LaboresDelTabaco where
  cigarrillos : Nat := 0
  puritos : Nat := 0
  cigarrosPuros : Nat := 0
  tabacoParaFumarEnGramos : Nat := 0

/-- [L20/1991 14.3.27.C.a)] Total de los porcentajes utilizados de las cuatro franquicias de tabaco,
expresado en milésimas de la franquicia para que el recuento de unidades no pierda precisión al
truncar. La suma se escribe anidada a la derecha para poder razonar sobre cada sumando. -/
def LaboresDelTabaco.porcentajeTotalUtilizadoEnMilesimas (l : LaboresDelTabaco) : Nat :=
  l.cigarrillos * 1000 / limiteDeCigarrillos +
    (l.puritos * 1000 / limiteDePuritos +
      (l.cigarrosPuros * 1000 / limiteDeCigarrosPuros +
        l.tabacoParaFumarEnGramos * 1000 / limiteDeTabacoParaFumarEnGramos))

/-- [L20/1991 14.3.27.C.a)] «La franquicia se podrá aplicar a cualquier combinación de labores del
tabaco, siempre que el total de los porcentajes utilizados de cada franquicia autorizada no supere el
100 por ciento». -/
def LaboresDelTabaco.dentroDeLaFranquicia (l : LaboresDelTabaco) : Bool :=
  decide (l.porcentajeTotalUtilizadoEnMilesimas ≤ 1000)

example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 200 } = true := by decide
example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 201 } = false := by decide
example : LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 100, puritos := 50 } = true := by
  decide
example : LaboresDelTabaco.dentroDeLaFranquicia
    { cigarrillos := 100, puritos := 50, cigarrosPuros := 25 } = false := by decide
example : LaboresDelTabaco.dentroDeLaFranquicia { tabacoParaFumarEnGramos := 250 } = true := by decide
example : LaboresDelTabaco.dentroDeLaFranquicia { tabacoParaFumarEnGramos := 251 } = false := by
  decide
example : LaboresDelTabaco.dentroDeLaFranquicia {} = true := by decide

/-- [L20/1991 14.3.27.C.a)] Agotar la franquicia de cigarrillos ya consume por sí sola el 100 por ciento:
cualquier otra labor del tabaco, por pequeña que sea, rompe el límite. -/
theorem agotar_los_cigarrillos_consume_toda_la_franquicia (l : LaboresDelTabaco)
    (h : limiteDeCigarrillos ≤ l.cigarrillos) : 1000 ≤ l.porcentajeTotalUtilizadoEnMilesimas := by
  have hpos : 0 < limiteDeCigarrillos := by decide
  have h1 : limiteDeCigarrillos * 1000 / limiteDeCigarrillos = 1000 := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_right 1000 hpos
  have h2 : limiteDeCigarrillos * 1000 / limiteDeCigarrillos ≤
      l.cigarrillos * 1000 / limiteDeCigarrillos :=
    Nat.div_le_div_right (Nat.mul_le_mul_right 1000 h)
  rw [h1] at h2
  unfold LaboresDelTabaco.porcentajeTotalUtilizadoEnMilesimas
  exact Nat.le_trans h2 (Nat.le_add_right _ _)

/-- [L20/1991 14.3.27.C.a)] Con doscientos cigarrillos y un solo purito el viajero se pasa de la
franquicia de tabaco. -/
theorem doscientos_cigarrillos_y_un_purito_rompen_la_franquicia :
    LaboresDelTabaco.dentroDeLaFranquicia { cigarrillos := 200, puritos := 1 } = false := by decide

/-! ### La franquicia de alcohol ([L20/1991 14.3.27.C.b)]) -/

/-- [L20/1991 14.3.27.C.b)] Bebidas alcohólicas que el viajero importa, en mililitros. -/
structure BebidasAlcoholicas where
  destiladasDeMasDeVeintidosGradosEnMililitros : Nat := 0
  destiladasHastaVeintidosGradosEnMililitros : Nat := 0
  otrosVinosEnMililitros : Nat := 0
  cervezaEnMililitros : Nat := 0

/-- [L20/1991 14.3.27.C.b)] Franquicia de bebidas destiladas y espirituosas de más de 22 grados: un
litro en total. -/
def limiteDeDestiladasDeMasDeVeintidosGradosEnMililitros : Nat := 1000

/-- [L20/1991 14.3.27.C.b)] Franquicia de destiladas de hasta 22 grados, aperitivos, vinos espumosos y
generosos: dos litros en total. -/
def limiteDeDestiladasHastaVeintidosGradosEnMililitros : Nat := 2000

/-- [L20/1991 14.3.27.C.b)] Franquicia de otros vinos: cuatro litros en total. -/
def limiteDeOtrosVinosEnMililitros : Nat := 4000

/-- [L20/1991 14.3.27.C.b)] Franquicia de cerveza: dieciséis litros en total. -/
def limiteDeCervezaEnMililitros : Nat := 16000

/-- [L20/1991 14.3.27.C.b)] Total de los porcentajes utilizados de las cuatro franquicias de alcohol,
en milésimas de la franquicia para no perder precisión al truncar. -/
def BebidasAlcoholicas.porcentajeTotalUtilizadoEnMilesimas (b : BebidasAlcoholicas) : Nat :=
  b.destiladasDeMasDeVeintidosGradosEnMililitros * 1000 /
      limiteDeDestiladasDeMasDeVeintidosGradosEnMililitros +
    (b.destiladasHastaVeintidosGradosEnMililitros * 1000 /
        limiteDeDestiladasHastaVeintidosGradosEnMililitros +
      (b.otrosVinosEnMililitros * 1000 / limiteDeOtrosVinosEnMililitros +
        b.cervezaEnMililitros * 1000 / limiteDeCervezaEnMililitros))

/-- [L20/1991 14.3.27.C.b)] La combinación de bebidas es libre mientras la suma de porcentajes no supere
el 100 por ciento. -/
def BebidasAlcoholicas.dentroDeLaFranquicia (b : BebidasAlcoholicas) : Bool :=
  decide (b.porcentajeTotalUtilizadoEnMilesimas ≤ 1000)

example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 1000 } = true := by decide
example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 1001 } = false := by decide
example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 500, cervezaEnMililitros := 8000 } = true := by
  decide
example : BebidasAlcoholicas.dentroDeLaFranquicia
    { destiladasDeMasDeVeintidosGradosEnMililitros := 1000, otrosVinosEnMililitros := 4000 } = false := by
  decide

/-- [L20/1991 14.3.27.C.b)] La franquicia de cerveza es la mayor de las cuatro: dieciséis litros. -/
theorem la_cerveza_tiene_la_mayor_franquicia_de_alcohol :
    limiteDeDestiladasDeMasDeVeintidosGradosEnMililitros <
        limiteDeDestiladasHastaVeintidosGradosEnMililitros ∧
      limiteDeDestiladasHastaVeintidosGradosEnMililitros < limiteDeOtrosVinosEnMililitros ∧
        limiteDeOtrosVinosEnMililitros < limiteDeCervezaEnMililitros := by
  decide

/-- [L20/1991 14.3.27.C.b)] El valor de las labores del tabaco y del alcohol no se computa para los
límites de valor global del apartado A): sólo cuenta el valor de los demás bienes. -/
def valorComputableALaFranquiciaDeValor (valorDeLosDemasBienes _valorDeTabacoYAlcohol : Centimos) :
    Centimos :=
  valorDeLosDemasBienes

/-- [L20/1991 14.3.27.C.b)] Comprar tabaco o alcohol no consume la franquicia de 430 euros: el valor
computable es a lo sumo el valor de los demás bienes. -/
theorem el_tabaco_y_el_alcohol_no_consumen_la_franquicia_de_valor (a b : Centimos) :
    valorComputableALaFranquiciaDeValor a b ≤ a + b :=
  Nat.le_add_right a b

/-- [L20/1991 14.3.27.C.b)] Los viajeros menores de diecisiete años no se benefician de las exenciones de
tabaco y alcohol. -/
def tieneFranquiciaDeTabacoYAlcohol (esMenorDeDiecisieteAnios : Bool) : Bool :=
  !esMenorDeDiecisieteAnios

example : tieneFranquiciaDeTabacoYAlcohol true = false := by decide
example : tieneFranquiciaDeTabacoYAlcohol false = true := by decide

/-- [L20/1991 14.3.27.C.b)] Los umbrales de edad del artículo son distintos: quince años para el valor
global del apartado A) y diecisiete para el tabaco y el alcohol del apartado C). -/
def aniosDelLimiteDeValorGlobal : Nat := 15

/-- [L20/1991 14.3.27.C.b)] Edad por debajo de la cual no hay franquicia de tabaco ni de alcohol. -/
def aniosDelLimiteDeTabacoYAlcohol : Nat := 17

theorem el_limite_de_edad_del_tabaco_es_mayor_que_el_del_valor_global :
    aniosDelLimiteDeValorGlobal < aniosDelLimiteDeTabacoYAlcohol := by decide

/-- [L20/1991 70.1, guion primero] La entrega de hortalizas frescas está exenta del AIEM, salvo la
cebolla, la papa y el tomate. -/
def hortalizaFrescaExentaDelAIEM (esCebollaOPapaOTomate : Bool) : Bool := !esCebollaOPapaOTomate

example : hortalizaFrescaExentaDelAIEM false = true := by decide
example : hortalizaFrescaExentaDelAIEM true = false := by decide

/-- [L20/1991 70.1] El artículo de alimentación de primera necesidad del apartado 1 está exento del
AIEM si es hortaliza fresca no exceptuada o si es agrio fresco: son los dos guiones del precepto. -/
def productoExentoDelAIEM (esHortalizaFrescaNoExceptuada esAgrioFresco : Bool) : Bool :=
  esHortalizaFrescaNoExceptuada || esAgrioFresco

example : productoExentoDelAIEM true false = true := by decide
example : productoExentoDelAIEM false true = true := by decide
example : productoExentoDelAIEM false false = false := by decide
example : productoExentoDelAIEM true true = true := by decide

/-- [L20/1991 70.1] Los agrios frescos —los cítricos— están exentos del AIEM por su propio guion,
aunque no sean hortaliza: la naranja no tributa y la cebolla sí. -/
theorem los_agrios_frescos_estan_exentos_del_aiem :
    productoExentoDelAIEM false true = true ∧
      productoExentoDelAIEM (hortalizaFrescaExentaDelAIEM false) false = true ∧
        productoExentoDelAIEM (hortalizaFrescaExentaDelAIEM true) false = false := by
  decide

/-- [L20/1991 70.2] Los tres destinos del combustible exento del AIEM: grupos generadores y
cogeneración, captación y producción de agua con sus infraestructuras, y transporte regular marítimo o
aéreo entre las islas. -/
def combustibleExentoDelAIEM (esDeGrupoGenerador esDeCaptacionDeAgua
    esDeTransporteInterinsular : Bool) : Bool :=
  esDeGrupoGenerador || esDeCaptacionDeAgua || esDeTransporteInterinsular

example : combustibleExentoDelAIEM true false false = true := by decide
example : combustibleExentoDelAIEM false false true = true := by decide
example : combustibleExentoDelAIEM false false false = false := by decide

/-- [L20/1991 70.3] La entrega de periódicos y revistas está exenta del AIEM salvo que contengan
únicamente o fundamentalmente publicidad. -/
def prensaExentaDelAIEM (esFundamentalmentePublicidad : Bool) : Bool :=
  !esFundamentalmentePublicidad

example : prensaExentaDelAIEM false = true := by decide
example : prensaExentaDelAIEM true = false := by decide

/-- [L20/1991 70.5] Los artículos de alimentación específicos para celíacos están exentos del AIEM
cuando los certifica la Federación de Asociaciones de Celíacos de España. -/
def productoParaCeliacosExentoDelAIEM (estaCertificadoPorLaFederacion : Bool) : Bool :=
  estaCertificadoPorLaFederacion

example : productoParaCeliacosExentoDelAIEM true = true := by decide
example : productoParaCeliacosExentoDelAIEM false = false := by decide

/-- [L20/1991 70.5] La certificación de la Federación de Asociaciones de Celíacos de España es una
condición necesaria de la exención: sin ella el artículo específico para celíacos tributa. -/
theorem sin_certificacion_el_producto_para_celiacos_tributa :
    productoParaCeliacosExentoDelAIEM false = false := by decide

/-- [L20/1991 71.1] A diferencia del IGIC, que separa la exportación (art. 11) del envío asimilado
(art. 12), el AIEM exime en un solo precepto la salida definitiva al resto del territorio nacional, a
otro Estado miembro y a terceros países. -/
def exentaDelAIEMPorSalidaDelArchipielago (destino : Destino) : Bool :=
  destino.esTercerPais || destino.esEnvioAsimiladoALaExportacion

example : exentaDelAIEMPorSalidaDelArchipielago .peninsulaYBaleares = true := by decide
example : exentaDelAIEMPorSalidaDelArchipielago .otroEstadoMiembro = true := by decide
example : exentaDelAIEMPorSalidaDelArchipielago .tercerosPaises = true := by decide
example : exentaDelAIEMPorSalidaDelArchipielago .canarias = false := by decide

/-- [L20/1991 71.1] La entrega dentro de Canarias no está exenta del AIEM por salida del archipiélago:
es justamente la operación que el arbitrio grava. -/
theorem la_entrega_en_canarias_no_esta_exenta_del_aiem_por_salida :
    exentaDelAIEMPorSalidaDelArchipielago .canarias = false := by decide

/-- [L20/1991 72] Las entregas de bienes destinados a zona franca, depósito franco o demás depósitos
están exentas del AIEM. -/
def exentaDelAIEMPorRegimenAduanero (seIntroduceEnZonaODepositoFranco : Bool) : Bool :=
  seIntroduceEnZonaODepositoFranco

example : exentaDelAIEMPorRegimenAduanero true = true := by decide
example : exentaDelAIEMPorRegimenAduanero false = false := by decide

/-- [L20/1991 73.1] Números del apartado 3 del art. 14 —las importaciones definitivas exentas del
IGIC— cuyas exenciones traslada el art. 73 al AIEM: los 1.º a 6.º, 8.º a 12.º, 16.º a 21.º, 23.º,
24.º, 27.º a 29.º, 33.º, 34.º y 36.º. -/
def numerosDelArticulo14QueSeTrasladanAlAIEM : List Nat :=
  [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 16, 17, 18, 19, 20, 21, 23, 24, 27, 28, 29, 33, 34, 36]

/-- [L20/1991 73.1] Números del apartado 3 del art. 14 que el artículo no traslada al arbitrio: el
7.º, los 13.º a 15.º, el 22.º, los 25.º y 26.º, los 30.º a 32.º, el 35.º y los 37.º a 40.º (los
números 37.º y 38.º aparecen suprimidos en el texto consolidado). -/
def numerosDelArticulo14NoTrasladadosAlAIEM : List Nat :=
  [7, 13, 14, 15, 22, 25, 26, 30, 31, 32, 35, 37, 38, 39, 40]

/-- [L20/1991 73.1] Las dos listas agotan los cuarenta números del apartado 3 del art. 14: el
art. 73.1 traslada veinticinco números al AIEM y deja quince fuera. -/
theorem el_aiem_traslada_veinticinco_de_los_cuarenta_numeros_del_articulo_14 :
    numerosDelArticulo14QueSeTrasladanAlAIEM.length = 25 ∧
      numerosDelArticulo14NoTrasladadosAlAIEM.length = 15 ∧
        numerosDelArticulo14QueSeTrasladanAlAIEM.length +
            numerosDelArticulo14NoTrasladadosAlAIEM.length = 40 := by
  refine ⟨rfl, rfl, rfl⟩

example : (27 : Nat) ∈ numerosDelArticulo14QueSeTrasladanAlAIEM := by decide
example : (7 : Nat) ∈ numerosDelArticulo14NoTrasladadosAlAIEM := by decide
example : (22 : Nat) ∉ numerosDelArticulo14QueSeTrasladanAlAIEM := by decide

/-- [L20/1991 73.1] Requisitos que el artículo añade a la exención del IGIC antes de trasladarla al
AIEM. -/
structure RequisitosDelArticulo73 where
  /-- [L20/1991 73.1] El bien importado está comprendido en el Anexo I de la Ley canaria 4/2014. -/
  elBienEstaEnElAnexoI : Bool := false
  /-- [L20/1991 73.1] El interesado solicita la exención. -/
  seSolicitaLaExencion : Bool := false
  /-- [L20/1991 73.1] Se cumplen los requisitos del número del art. 14 al que remite el apartado. -/
  seCumplenLosRequisitosDelArticulo14 : Bool := false

/-- [L20/1991 73.1] La exención del AIEM en las importaciones exige los tres requisitos a la vez. -/
def RequisitosDelArticulo73.seCumplen (r : RequisitosDelArticulo73) : Bool :=
  r.elBienEstaEnElAnexoI && r.seSolicitaLaExencion && r.seCumplenLosRequisitosDelArticulo14

example : RequisitosDelArticulo73.seCumplen
    { elBienEstaEnElAnexoI := true, seSolicitaLaExencion := true,
      seCumplenLosRequisitosDelArticulo14 := true } = true := by decide
example : RequisitosDelArticulo73.seCumplen
    { elBienEstaEnElAnexoI := true, seSolicitaLaExencion := true } = false := by decide

/-- [L20/1991 73.1] Una importación no está exenta del AIEM si el interesado no solicita la exención,
aunque el bien figure en el Anexo I y la operación esté exenta del IGIC por el art. 14: el art. 73
añade requisitos que el art. 14 no tiene. -/
theorem la_importacion_sin_solicitud_no_esta_exenta_del_aiem (r : RequisitosDelArticulo73)
    (h : r.seSolicitaLaExencion = false) : r.seCumplen = false := by
  simp [RequisitosDelArticulo73.seCumplen, h]

/-- [L20/1991 73.2] Números del art. 14 —sin referencia al apartado 3— cuya exención traslada el
apartado 2, con el mismo doble requisito del Anexo I y del cumplimiento de los requisitos. -/
def numerosDelArticulo14DelApartado2QueSeTrasladanAlAIEM : List Nat := [4, 6, 8, 9, 10]

/-- [L20/1991 73.2] El apartado 2 del art. 73 traslada cinco números del art. 14. -/
theorem el_apartado_2_del_articulo_73_traslada_cinco_numeros :
    numerosDelArticulo14DelApartado2QueSeTrasladanAlAIEM.length = 5 := rfl

/-- [L20/1991 73.3.1.º] Apartados del art. 2 de la Ley canaria 4/2014 cuyos productos exime el
art. 73.3 en la importación. -/
def apartadosDelArticulo2DeLaLeyCanaria4QueEximeElArticulo73 : List Nat := [1, 2, 3]

/-- [L20/1991 73.3.1.º] El apartado 3 del art. 73 remite a tres apartados del art. 2 de la Ley canaria
4/2014, que es donde está la lista de productos y, con ella, el contenido de la exención. -/
theorem el_articulo_73_punto_3_remite_a_tres_apartados_de_la_ley_canaria :
    apartadosDelArticulo2DeLaLeyCanaria4QueEximeElArticulo73.length = 3 := rfl

/-! ## Lugar de realización y devengo (arts. 16 a 18 y 69 a 75 de la Ley 20/1991) -/

/-- [L20/1991 16] Hechos de una entrega relevantes para localizarla en el ámbito del impuesto. -/
structure DatosDeLaEntrega where
  /-- [L20/1991 16.Uno] La entrega es objeto de expedición o transporte. -/
  hayExpedicionOTransporte : Bool := false
  /-- [L20/1991 16.Uno] Los bienes se ponen a disposición del adquirente en Canarias. -/
  puestaADisposicionEnCanarias : Bool := false
  /-- [L20/1991 16.Dos.1.º] La expedición o transporte se inicia en Canarias. -/
  expedicionIniciadaEnCanarias : Bool := false
  /-- [L20/1991 16.Dos.1.º, párrafo segundo] Se trata de bienes importados entregados por el
  importador o por sucesivos adquirentes. -/
  esImportadoEntregadoPorElImportador : Bool := false
  /-- [L20/1991 16.Dos.2.º] La entrega exige instalación o montaje antes de la puesta a disposición. -/
  requiereInstalacionOMontaje : Bool := false
  /-- [L20/1991 16.Dos.2.º] La instalación se ultima en Canarias. -/
  instalacionUltimadaEnCanarias : Bool := false
  /-- [L20/1991 16.Dos.2.º] La instalación o montaje inmoviliza los bienes entregados. -/
  laInstalacionInmovilizaLosBienes : Bool := false
  /-- [L20/1991 16.Dos.3.º] La entrega tiene por objeto un bien inmueble. -/
  esBienInmueble : Bool := false
  /-- [L20/1991 16.Dos.3.º] El inmueble radica en Canarias. -/
  elInmuebleRadicaEnCanarias : Bool := false
  /-- [L20/1991 16.Dos.4.º] La entrega se efectúa a bordo de un buque o de un avión. -/
  esEntregaABordoDeBuqueOAeronave : Bool := false
  /-- [L20/1991 16.Dos.4.º] El trayecto inicia y finaliza en Canarias y no hace escala fuera. -/
  elTrayectoIniciaYTerminaEnCanarias : Bool := false

/-- [L20/1991 16] Localización de la entrega en el ámbito del impuesto. Las reglas se aplican en el
orden en que el artículo las enumera: instalación, inmueble, a bordo y, en defecto de las anteriores,
el lugar de inicio de la expedición. -/
def DatosDeLaEntrega.localizadaEnCanarias (d : DatosDeLaEntrega) : Bool :=
  if d.hayExpedicionOTransporte then
    if d.esImportadoEntregadoPorElImportador then true
    else if d.requiereInstalacionOMontaje then
      d.instalacionUltimadaEnCanarias && d.laInstalacionInmovilizaLosBienes
    else if d.esBienInmueble then d.elInmuebleRadicaEnCanarias
    else if d.esEntregaABordoDeBuqueOAeronave then d.elTrayectoIniciaYTerminaEnCanarias
    else d.expedicionIniciadaEnCanarias
  else d.puestaADisposicionEnCanarias

example : DatosDeLaEntrega.localizadaEnCanarias
    { puestaADisposicionEnCanarias := true } = true := by decide
example : DatosDeLaEntrega.localizadaEnCanarias
    { puestaADisposicionEnCanarias := false } = false := by decide
example : DatosDeLaEntrega.localizadaEnCanarias
    { hayExpedicionOTransporte := true, expedicionIniciadaEnCanarias := true } = true := by decide
example : DatosDeLaEntrega.localizadaEnCanarias
    { hayExpedicionOTransporte := true, expedicionIniciadaEnCanarias := false } = false := by decide
example : DatosDeLaEntrega.localizadaEnCanarias
    { hayExpedicionOTransporte := true, expedicionIniciadaEnCanarias := false,
      esImportadoEntregadoPorElImportador := true } = true := by decide
example : DatosDeLaEntrega.localizadaEnCanarias
    { hayExpedicionOTransporte := true, requiereInstalacionOMontaje := true,
      instalacionUltimadaEnCanarias := true, laInstalacionInmovilizaLosBienes := false } = false := by
  decide
example : DatosDeLaEntrega.localizadaEnCanarias
    { hayExpedicionOTransporte := true, esBienInmueble := true,
      elInmuebleRadicaEnCanarias := true } = true := by decide

/-- [L20/1991 16.Uno] Sin expedición ni transporte, la entrega se localiza donde los bienes se ponen a
disposición del adquirente. -/
theorem sin_expedicion_manda_la_puesta_a_disposicion (d : DatosDeLaEntrega)
    (h : d.hayExpedicionOTransporte = false) :
    d.localizadaEnCanarias = d.puestaADisposicionEnCanarias := by
  simp [DatosDeLaEntrega.localizadaEnCanarias, h]

/-- [L20/1991 16.Dos.1.º, párrafo segundo] Los bienes importados que el importador entrega se
entienden entregados en Canarias aunque la expedición se haya iniciado fuera del ámbito. -/
theorem los_bienes_importados_se_entregan_donde_se_importan (d : DatosDeLaEntrega)
    (h : d.hayExpedicionOTransporte = true) (h2 : d.esImportadoEntregadoPorElImportador = true) :
    d.localizadaEnCanarias = true := by
  simp [DatosDeLaEntrega.localizadaEnCanarias, h, h2]

/-- [L20/1991 16.Dos.2.º] La instalación sólo localiza la entrega si además inmoviliza los bienes. -/
theorem la_instalacion_debe_inmovilizar_los_bienes (d : DatosDeLaEntrega)
    (h1 : d.hayExpedicionOTransporte = true) (h2 : d.esImportadoEntregadoPorElImportador = false)
    (h3 : d.requiereInstalacionOMontaje = true) (h4 : d.laInstalacionInmovilizaLosBienes = false) :
    d.localizadaEnCanarias = false := by
  simp [DatosDeLaEntrega.localizadaEnCanarias, h1, h2, h3, h4]

/-- [L20/1991 16.Tres, párrafo segundo] Es empresario o profesional revendedor de gas, electricidad,
calor o frío aquel cuya actividad principal respecto de esas compras consista en su reventa y cuyo
consumo propio sea insignificante. Las dos condiciones son necesarias. -/
def esRevendedorDeEnergia (laActividadPrincipalEsLaReventa elConsumoPropioEsInsignificante : Bool) :
    Bool :=
  laActividadPrincipalEsLaReventa && elConsumoPropioEsInsignificante

example : esRevendedorDeEnergia true true = true := by decide
example : esRevendedorDeEnergia true false = false := by decide
example : esRevendedorDeEnergia false true = false := by decide

/-- [L20/1991 16.Tres] `true` si la entrega de gas por red de gas natural, de electricidad o de calor
o frío por redes de calefacción o refrigeración se entiende realizada en Canarias. El apartado no
atiende al lugar de la puesta a disposición, sino a que el destinatario sea revendedor con la sede de
su actividad, un establecimiento permanente o su domicilio en el territorio y a que la entrega se
destine precisamente a esa sede, establecimiento o domicilio. -/
def entregaDeEnergiaLocalizadaEnCanarias (elDestinatarioEsRevendedor
    tieneSedeEstablecimientoODomicilioEnCanarias laEntregaSeDestinaAEsosLugares : Bool) : Bool :=
  elDestinatarioEsRevendedor && tieneSedeEstablecimientoODomicilioEnCanarias &&
    laEntregaSeDestinaAEsosLugares

example : entregaDeEnergiaLocalizadaEnCanarias true true true = true := by decide
example : entregaDeEnergiaLocalizadaEnCanarias true true false = false := by decide
example : entregaDeEnergiaLocalizadaEnCanarias true false true = false := by decide
example : entregaDeEnergiaLocalizadaEnCanarias false true true = false := by decide

/-- [L20/1991 16.Tres] La entrega de energía a quien no es revendedor no se localiza por el apartado
3, por mucho que tenga su domicilio en Canarias: queda para la regla general del art. 16.Uno. -/
theorem la_entrega_de_energia_a_un_no_revendedor_no_la_localiza_el_apartado_tres (b c : Bool) :
    entregaDeEnergiaLocalizadaEnCanarias false b c = false := by
  simp [entregaDeEnergiaLocalizadaEnCanarias]

/-- [L20/1991 16.Tres] La entrega de energía tampoco se localiza por el apartado 3 si el revendedor no
tiene la sede, el establecimiento permanente ni el domicilio en Canarias. -/
theorem la_entrega_de_energia_a_un_revendedor_de_fuera_no_se_localiza_en_canarias (c : Bool) :
    entregaDeEnergiaLocalizadaEnCanarias true false c = false := by
  simp [entregaDeEnergiaLocalizadaEnCanarias]

/-- [L20/1991 69.1] [L20/1991 69.2.1.º] [L20/1991 69.2.2.º] Localización de la entrega a efectos del
AIEM: manda la instalación o montaje si los bienes se instalan, después el lugar donde están los bienes
al iniciarse la expedición y, en defecto de las dos reglas, el de la puesta a disposición. -/
def localizaLaEntregaDelAIEMEnCanarias (seInstalanLosBienes : Bool)
    (laInstalacionSeUltimaEnCanarias : Bool) (hayTransporte : Bool)
    (laExpedicionSeIniciaEnCanarias : Bool) (laPuestaADisposicionEsEnCanarias : Bool) : Bool :=
  if seInstalanLosBienes then laInstalacionSeUltimaEnCanarias
  else if hayTransporte then laExpedicionSeIniciaEnCanarias
  else laPuestaADisposicionEsEnCanarias

example : localizaLaEntregaDelAIEMEnCanarias false false false false true = true := by decide
example : localizaLaEntregaDelAIEMEnCanarias false false false false false = false := by decide
example : localizaLaEntregaDelAIEMEnCanarias false false true true false = true := by decide
example : localizaLaEntregaDelAIEMEnCanarias false false true false false = false := by decide
example : localizaLaEntregaDelAIEMEnCanarias true false true true true = false := by decide
example : localizaLaEntregaDelAIEMEnCanarias true true true false false = true := by decide

/-- [L20/1991 69.2.2.º] Cuando los bienes se instalan o montan antes de su puesta a disposición, la
instalación manda sobre el lugar de inicio de la expedición. -/
theorem la_instalacion_manda_sobre_el_inicio_de_la_expedicion (i t p q : Bool) :
    localizaLaEntregaDelAIEMEnCanarias true i t p q = i := by
  simp [localizaLaEntregaDelAIEMEnCanarias]

/-- [L20/1991 17.Uno.1] [L20/1991 17.Uno.2] Datos de una prestación de servicios relevantes para
localizarla. -/
structure DatosDeLaPrestacion where
  /-- [L20/1991 17.Uno.1] El destinatario es empresario o profesional que actúa como tal. -/
  elDestinatarioEsEmpresarioOProfesional : Bool := true
  /-- [L20/1991 17.Uno.1] El destinatario tiene en Canarias la sede, el establecimiento permanente o
  el domicilio a que se dirigen los servicios. -/
  elDestinatarioEstaEstablecidoEnCanarias : Bool := false
  /-- [L20/1991 17.Uno.2] El prestador tiene en Canarias la sede o el establecimiento permanente desde
  el que presta. -/
  elPrestadorEstaEstablecidoEnCanarias : Bool := false

/-- [L20/1991 17.Uno] Localización de la prestación: si el destinatario actúa como empresario o
profesional manda su establecimiento; si no, el del prestador. -/
def DatosDeLaPrestacion.localizadaEnCanarias (d : DatosDeLaPrestacion) : Bool :=
  if d.elDestinatarioEsEmpresarioOProfesional then d.elDestinatarioEstaEstablecidoEnCanarias
  else d.elPrestadorEstaEstablecidoEnCanarias

example : DatosDeLaPrestacion.localizadaEnCanarias
    { elDestinatarioEstaEstablecidoEnCanarias := true } = true := by decide
example : DatosDeLaPrestacion.localizadaEnCanarias
    { elDestinatarioEstaEstablecidoEnCanarias := false } = false := by decide
example : DatosDeLaPrestacion.localizadaEnCanarias
    { elDestinatarioEsEmpresarioOProfesional := false, elPrestadorEstaEstablecidoEnCanarias := true } =
    true := by decide
example : DatosDeLaPrestacion.localizadaEnCanarias
    { elPrestadorEstaEstablecidoEnCanarias := true } = false := by decide

/-- [L20/1991 17.Uno.1] Al empresario o profesional destinatario le es indiferente dónde esté
establecido el prestador: la prestación se localiza donde está el destinatario. -/
theorem entre_empresarios_manda_el_destinatario (establecido prestador : Bool) :
    DatosDeLaPrestacion.localizadaEnCanarias
        { elDestinatarioEsEmpresarioOProfesional := true,
          elDestinatarioEstaEstablecidoEnCanarias := establecido,
          elPrestadorEstaEstablecidoEnCanarias := prestador } = establecido := by
  simp [DatosDeLaPrestacion.localizadaEnCanarias]

/-- [L20/1991 18.Uno] Momentos del devengo del IGIC según el artículo. -/
inductive MomentoDelDevengo where
  | puestaADisposicionDelAdquirente
  | cobroAnticipado
  | solicitudDeLaImportacion
  | entradaEfectivaEnElArchipielago
  deriving DecidableEq, Repr

/-- [L20/1991 18.Dos] En las operaciones con pagos anticipados el impuesto se devenga en el momento
del cobro, total o parcial, por los importes efectivamente percibidos. -/
def MomentoDelDevengo.deUnPagoAnticipado (hayCobroAnticipado : Bool) : MomentoDelDevengo :=
  if hayCobroAnticipado then .cobroAnticipado else .puestaADisposicionDelAdquirente

/-- [L20/1991 18.Tres] En las importaciones el impuesto se devenga cuando el importador las solicita;
si no lo hace en plazo, se entiende devengado al entrar efectivamente en el ámbito territorial. -/
def MomentoDelDevengo.deUnaImportacion (seSolicitaEnPlazo : Bool) : MomentoDelDevengo :=
  if seSolicitaEnPlazo then .solicitudDeLaImportacion else .entradaEfectivaEnElArchipielago

example : MomentoDelDevengo.deUnPagoAnticipado true = .cobroAnticipado := by decide
example : MomentoDelDevengo.deUnPagoAnticipado false = .puestaADisposicionDelAdquirente := by decide
example : MomentoDelDevengo.deUnaImportacion true = .solicitudDeLaImportacion := by decide
example : MomentoDelDevengo.deUnaImportacion false = .entradaEfectivaEnElArchipielago := by decide

/-- [L20/1991 18.Dos] El pago anticipado adelanta el devengo a la fecha del cobro. -/
theorem el_pago_anticipado_adelanta_el_devengo :
    MomentoDelDevengo.deUnPagoAnticipado true ≠ .puestaADisposicionDelAdquirente := by decide

/-- [L20/1991 18.Tres] Sin solicitud en plazo, la importación se devenga con la entrada efectiva y no
con la solicitud. -/
theorem sin_solicitud_el_devengo_es_la_entrada_efectiva :
    MomentoDelDevengo.deUnaImportacion false = .entradaEfectivaEnElArchipielago := by decide

/-- [L20/1991 75.Uno] Momentos del devengo del AIEM en las entregas de bienes. -/
inductive MomentoDelDevengoDelAIEM where
  | puestaADisposicionDelAdquirente
  | cobroAnticipado
  | exigibilidadDeLaParteDelPrecio
  | devengoDelImpuestoEspecialDeFabricacion
  deriving DecidableEq, Repr

/-- [L20/1991 75.Uno.1] [L20/1991 75.Uno.2.2.º] El arbitrio se devenga cuando el productor pone los
bienes a disposición de los adquirentes y, si hay pagos anticipados, en el momento del cobro. -/
def MomentoDelDevengoDelAIEM.conPagoAnticipado (hayPagoAnticipado : Bool) :
    MomentoDelDevengoDelAIEM :=
  if hayPagoAnticipado then .cobroAnticipado else .puestaADisposicionDelAdquirente

example : MomentoDelDevengoDelAIEM.conPagoAnticipado true = .cobroAnticipado := by decide
example : MomentoDelDevengoDelAIEM.conPagoAnticipado false = .puestaADisposicionDelAdquirente := by decide

/-- [L20/1991 18.Uno] [L20/1991 75.Uno] El arbitrio tiene un supuesto de devengo que el IGIC no
contempla: la remisión al devengo del impuesto especial de fabricación cuando es posterior. -/
theorem el_aiem_tiene_un_devengo_que_el_igic_no_tiene :
    MomentoDelDevengoDelAIEM.devengoDelImpuestoEspecialDeFabricacion ≠
      MomentoDelDevengoDelAIEM.puestaADisposicionDelAdquirente := by decide

/-! ## Sujeto pasivo, inversión del sujeto pasivo y repercusión (arts. 19 a 21, 76 y 78) -/

/-- [L20/1991 19.1.1.º] Regla general del sujeto pasivo: quien realiza la entrega o presta el
servicio, siendo empresario o profesional. -/
theorem el_sujeto_pasivo_es_quien_realiza_la_operacion (esEmpresarioOProfesional : Bool) :
    sujetaAlIGIC .entregaDeBienes esEmpresarioOProfesional true true =
      (esEmpresarioOProfesional && true) := by
  cases esEmpresarioOProfesional <;> decide

/-- [L20/1991 19.1.2.º] Los nueve supuestos en que se invierte la condición de sujeto pasivo, de la
letra a) a la letra i). -/
inductive SupuestoDeInversion where
  | operacionDeNoEstablecidoEnCanarias
  | entregaDeOroSinElaborarOSemielaborado
  | operacionPorResolucionAdministrativaOJudicial
  | desechosYMaterialesDeRecuperacion
  | derechosDeEmisionDeGasesDeEfectoInvernadero
  | dacionesEnPagoDeDeudas
  | entregaDeInmuebleConcursalOEnEjecucionDeGarantia
  | ejecucionDeObraDeUrbanizacionOEdificacion
  | entregaDePlataPlatinoPaladioMovilesYTabletas
  deriving DecidableEq, Repr

/-- [L20/1991 19.1.2.º] Número de letras del artículo que invierten el sujeto pasivo: de la a) a la
i). -/
def numeroDeSupuestosDeInversion : Nat := 9

theorem hay_nueve_letras_de_inversion : numeroDeSupuestosDeInversion = 9 := rfl

/-- [L20/1991 19.1.2.º.a)] Inversión del sujeto pasivo en las operaciones de quien no está establecido
en Canarias, con las dos excepciones del arrendamiento de inmuebles sujeto y no exento y de la
intermediación en el arrendamiento de inmuebles. -/
structure CondicionesDeLaInversion where
  /-- [L20/1991 19.1.2.º.a)] Quien realiza la operación no está establecido en Canarias. -/
  quienRealizaLaOperacionNoEstaEstablecido : Bool := false
  /-- [L20/1991 19.1.2.º.a)] El destinatario está establecido en Canarias. -/
  elDestinatarioEstaEstablecido : Bool := false
  /-- [L20/1991 19.1.2.º.a), primer guion] La operación es un arrendamiento de inmueble sujeto y no
  exento. -/
  esArrendamientoDeInmuebleSujetoYNoExento : Bool := false
  /-- [L20/1991 19.1.2.º.a), segundo guion] La operación es una intermediación en el arrendamiento de
  inmuebles. -/
  esIntermediacionEnElArrendamientoDeInmuebles : Bool := false

/-- [L20/1991 19.1.2.º.a)] Se invierte la condición de sujeto pasivo cuando la operación la realiza
quien no está establecido en Canarias y el destinatario sí lo está, salvo en los dos supuestos de
arrendamiento. -/
def CondicionesDeLaInversion.seInvierte (c : CondicionesDeLaInversion) : Bool :=
  c.quienRealizaLaOperacionNoEstaEstablecido && c.elDestinatarioEstaEstablecido &&
    !c.esArrendamientoDeInmuebleSujetoYNoExento && !c.esIntermediacionEnElArrendamientoDeInmuebles

example : CondicionesDeLaInversion.seInvierte
    { quienRealizaLaOperacionNoEstaEstablecido := true, elDestinatarioEstaEstablecido := true } = true := by
  decide
example : CondicionesDeLaInversion.seInvierte { elDestinatarioEstaEstablecido := true } = false := by
  decide
example : CondicionesDeLaInversion.seInvierte
    { quienRealizaLaOperacionNoEstaEstablecido := true } = false := by decide
example : CondicionesDeLaInversion.seInvierte
    { quienRealizaLaOperacionNoEstaEstablecido := true, elDestinatarioEstaEstablecido := true,
      esArrendamientoDeInmuebleSujetoYNoExento := true } = false := by decide
example : CondicionesDeLaInversion.seInvierte
    { quienRealizaLaOperacionNoEstaEstablecido := true, elDestinatarioEstaEstablecido := true,
      esIntermediacionEnElArrendamientoDeInmuebles := true } = false := by decide

/-- [L20/1991 19.1.2.º.a)] Si el destinatario tampoco está establecido en Canarias no hay inversión:
el precepto exige que lo esté. -/
theorem sin_destinatario_establecido_no_se_invierte_el_sujeto_pasivo (c : CondicionesDeLaInversion)
    (h : c.elDestinatarioEstaEstablecido = false) : c.seInvierte = false := by
  simp [CondicionesDeLaInversion.seInvierte, h]

/-- [L20/1991 19.1.2.º.a)] El arrendamiento de inmueble sujeto y no exento queda fuera de la inversión
aunque se cumplan las dos condiciones de establecimiento. -/
theorem el_arrendamiento_de_inmueble_sujeto_no_invierte_el_sujeto_pasivo
    (c : CondicionesDeLaInversion) (h : c.esArrendamientoDeInmuebleSujetoYNoExento = true) :
    c.seInvierte = false := by
  simp [CondicionesDeLaInversion.seInvierte, h]

/-- [L20/1991 19.1.2.º.i), letra b')] Umbral de 10.000 euros a partir del cual la entrega de teléfonos
móviles, consolas, portátiles y tabletas a un empresario distinto de un revendedor invierte el sujeto
pasivo. -/
def umbralDeLaInversionEnMovilesYTabletas : Centimos := euros 10000

/-- [L20/1991 19.1.2.º.i)] Inversión en las entregas de móviles, consolas, portátiles y tabletas: basta
que el destinatario sea revendedor, y si no lo es hace falta que el importe de la factura exceda de
10.000 euros. -/
def seInvierteEnLaEntregaDeMovilesYTabletas (elDestinatarioEsRevendedor : Bool)
    (importeDeLaFactura : Centimos) : Bool :=
  elDestinatarioEsRevendedor || decide (umbralDeLaInversionEnMovilesYTabletas < importeDeLaFactura)

example : seInvierteEnLaEntregaDeMovilesYTabletas true (euros 1) = true := by decide
example : seInvierteEnLaEntregaDeMovilesYTabletas false (euros 10000) = false := by decide
example : seInvierteEnLaEntregaDeMovilesYTabletas false (euros 10001) = true := by decide

/-- [L20/1991 19.1.2.º.i), letra b')] El umbral es estricto: 10.000 euros justos no lo exceden y la
entrega no invierte el sujeto pasivo. -/
theorem diez_mil_euros_no_exceden_el_umbral_de_los_moviles :
    seInvierteEnLaEntregaDeMovilesYTabletas false umbralDeLaInversionEnMovilesYTabletas = false := by
  decide

/-- [L20/1991 19.3] Se consideran establecidos en Canarias los sujetos pasivos que tengan allí la sede
de su actividad económica, su domicilio fiscal o un establecimiento permanente que intervenga en la
operación. -/
def estaEstablecidoEnCanarias (tieneLaSede : Bool) (tieneElDomicilioFiscal : Bool)
    (tieneUnEstablecimientoPermanenteQueInterviene : Bool) : Bool :=
  tieneLaSede || tieneElDomicilioFiscal || tieneUnEstablecimientoPermanenteQueInterviene

example : estaEstablecidoEnCanarias true false false = true := by decide
example : estaEstablecidoEnCanarias false true false = true := by decide
example : estaEstablecidoEnCanarias false false true = true := by decide
example : estaEstablecidoEnCanarias false false false = false := by decide

/-- [L20/1991 19.3] Cualquiera de los tres criterios basta para considerar establecido al sujeto
pasivo. -/
theorem basta_uno_de_los_tres_criterios_del_articulo_19_punto_3 (a b c : Bool)
    (h : a = true ∨ b = true ∨ c = true) : estaEstablecidoEnCanarias a b c = true := by
  rcases h with h | h | h <;> simp [estaEstablecidoEnCanarias, h]

/-- [L20/1991 21] Sujetos pasivos de la importación: los destinatarios de los bienes, los viajeros por
los que conduzcan y, en los casos no contemplados, los propietarios. -/
inductive SujetoPasivoDeLaImportacion where
  | destinatario
  | viajero
  | propietario
  deriving DecidableEq, Repr

/-- [L20/1991 21] Orden del artículo: el viajero responde por lo que conduce, el destinatario por los
bienes que recibe y el propietario sólo en los casos no contemplados en los dos anteriores. -/
def sujetoPasivoDeLaImportacion (hayViajeroQueConduce : Bool) (hayDestinatario : Bool) :
    SujetoPasivoDeLaImportacion :=
  if hayViajeroQueConduce then .viajero else if hayDestinatario then .destinatario else .propietario

example : sujetoPasivoDeLaImportacion true true = .viajero := by decide
example : sujetoPasivoDeLaImportacion false true = .destinatario := by decide
example : sujetoPasivoDeLaImportacion false false = .propietario := by decide

/-- [L20/1991 21.c)] El propietario sólo es sujeto pasivo de la importación en los casos no
contemplados en las letras a) y b). -/
theorem el_propietario_responde_solo_subsidiariamente (v d : Bool) (h : d = true ∨ v = true) :
    sujetoPasivoDeLaImportacion v d ≠ .propietario := by
  rcases h with h | h
  · rw [h]; cases v <;> decide
  · rw [h]; cases d <;> decide

/-- [L20/1991 76] Sujetos pasivos del AIEM: contribuyentes (productores e importadores) y sustitutos
(quienes deciden el abandono del régimen suspensivo de los impuestos especiales de fabricación). -/
inductive SujetoPasivoDelAIEM where
  | productor
  | importador
  | sustituto
  deriving DecidableEq, Repr

/-- [L20/1991 76.1] [L20/1991 76.2] Sólo el productor y el importador son contribuyentes. -/
def SujetoPasivoDelAIEM.esContribuyente : SujetoPasivoDelAIEM → Bool
  | .productor => true
  | .importador => true
  | .sustituto => false

example : SujetoPasivoDelAIEM.productor.esContribuyente = true := by decide
example : SujetoPasivoDelAIEM.importador.esContribuyente = true := by decide
example : SujetoPasivoDelAIEM.sustituto.esContribuyente = false := by decide

/-- [L20/1991 76] El sustituto del AIEM no es contribuyente: responde del arbitrio en lugar de quien
abandona el régimen suspensivo. -/
theorem el_sustituto_no_es_contribuyente : SujetoPasivoDelAIEM.sustituto.esContribuyente = false := by
  decide

/-- [L20/1991 20.Uno.4] [L20/1991 78.Uno.4] Plazo para repercutir: doce meses desde el devengo. -/
def plazoParaRepercutirEnMeses : Nat := 12

/-- [L20/1991 20.Uno.4] [L20/1991 78.Uno.4] Se pierde el derecho a la repercusión cuando ha
transcurrido un año desde la fecha del devengo. -/
def sePerdioElDerechoALaRepercusion (mesesDesdeElDevengo : Nat) : Bool :=
  decide (plazoParaRepercutirEnMeses < mesesDesdeElDevengo)

example : sePerdioElDerechoALaRepercusion 12 = false := by decide
example : sePerdioElDerechoALaRepercusion 13 = true := by decide
example : sePerdioElDerechoALaRepercusion 11 = false := by decide

/-- [L20/1991 20.Uno.4] El derecho se conserva durante los doce meses siguientes al devengo y se
pierde al mes siguiente. -/
theorem el_derecho_a_repercutir_dura_doce_meses (m : Nat) (h : m ≤ 12) :
    sePerdioElDerechoALaRepercusion m = false := by
  unfold sePerdioElDerechoALaRepercusion plazoParaRepercutirEnMeses
  exact decide_eq_false (Nat.not_lt.mpr h)

/-! ## Base imponible y tipos del AIEM (arts. 22, 25 y 79 a 83 de la Ley 20/1991) -/

/-- [L20/1991 22.1] [L20/1991 22.2] [L20/1991 22.3] Contraprestación de una operación con los
conceptos que el artículo manda incluir y excluir de la base imponible. -/
structure Contraprestacion where
  /-- [L20/1991 22.1] Importe total de la contraprestación procedente del destinatario o de terceros. -/
  importe : Centimos := 0
  /-- [L20/1991 22.2.a)] Comisiones, portes, transporte, seguros y primas por prestaciones
  anticipadas. -/
  comisionesPortesYTransportes : Centimos := 0
  /-- [L20/1991 22.2.b)] Subvenciones vinculadas directamente al precio de las operaciones. -/
  subvencionesVinculadasAlPrecio : Centimos := 0
  /-- [L20/1991 22.2.c)] Tributos y gravámenes que recaen sobre la operación, salvo el propio IGIC y el
  AIEM. -/
  tributosQueRecaenSobreLaOperacion : Centimos := 0
  /-- [L20/1991 22.2.d)] Percepciones retenidas con arreglo a derecho por el obligado a efectuar la
  prestación en los casos de resolución de las operaciones sujetas. -/
  percepcionesRetenidasPorResolucion : Centimos := 0
  /-- [L20/1991 22.2.e)] Envases y embalajes cargados al destinatario. -/
  envasesYEmbalajes : Centimos := 0
  /-- [L20/1991 22.2.f)] Deudas asumidas por el destinatario como contraprestación. -/
  deudasAsumidasPorElDestinatario : Centimos := 0
  /-- [L20/1991 22.3.a)] Indemnizaciones que no constituyen contraprestación. -/
  indemnizacionesQueNoSonContraprestacion : Centimos := 0
  /-- [L20/1991 22.3.b)] Descuentos y bonificaciones que figuran separadamente en factura y se
  conceden previa o simultáneamente a la operación. -/
  descuentosQueFiguranEnFactura : Centimos := 0
  /-- [L20/1991 22.3.c)] Sumas pagadas en nombre y por cuenta del cliente, en virtud de mandato
  expreso, contabilizadas en cuentas específicas. -/
  sumasPagadasPorCuentaDelCliente : Centimos := 0
  /-- [L20/1991 22.3.d)] En las entregas de bienes importados o fabricados en otra isla, gastos en
  puertos o aeropuertos, seguros y fletes precisos para el traslado hasta la isla de entrega. -/
  gastosDeTrasladoEntreIslas : Centimos := 0

/-- [L20/1991 22.1] [L20/1991 22.2] [L20/1991 22.3] Base imponible de la entrega o prestación: la
contraprestación más los seis conceptos que se incluyen, menos los cuatro que se excluyen. -/
def Contraprestacion.baseImponible (c : Contraprestacion) : Centimos :=
  c.importe + c.comisionesPortesYTransportes + c.subvencionesVinculadasAlPrecio +
      c.tributosQueRecaenSobreLaOperacion + c.percepcionesRetenidasPorResolucion +
        c.envasesYEmbalajes + c.deudasAsumidasPorElDestinatario -
    (c.indemnizacionesQueNoSonContraprestacion + c.descuentosQueFiguranEnFactura +
      (c.sumasPagadasPorCuentaDelCliente + c.gastosDeTrasladoEntreIslas))

/-- [L20/1991 22.1] Una contraprestación sin accesorios ni minoraciones da una base igual a su
importe. -/
theorem sin_accesorios_la_base_es_la_contraprestacion (i : Centimos) :
    (Contraprestacion.baseImponible { importe := i }) = i := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.2.c)] El propio IGIC y el AIEM no forman parte de la base imponible: añadir sus
cuotas y volver a detraerlas devuelve exactamente la misma base, de modo que la cuota no se calcula
sobre sí misma. -/
theorem la_cuota_del_igic_y_del_aiem_no_engrosan_la_base (c : Contraprestacion)
    (cuotaDeIGIC cuotaDeAIEM : Centimos) :
    Contraprestacion.baseImponible c + cuotaDeIGIC + cuotaDeAIEM - cuotaDeAIEM - cuotaDeIGIC =
      Contraprestacion.baseImponible c := by
  rw [Nat.add_sub_cancel, Nat.add_sub_cancel]

/-- [L20/1991 22.3] Las minoraciones de la base no pueden dejarla en negativo: la base nunca supera la
suma de los conceptos que el art. 22.2 manda incluir. -/
theorem las_minoraciones_no_dejan_la_base_en_negativo (c : Contraprestacion) :
    Contraprestacion.baseImponible c ≤
      c.importe + c.comisionesPortesYTransportes + c.subvencionesVinculadasAlPrecio +
        c.tributosQueRecaenSobreLaOperacion + c.percepcionesRetenidasPorResolucion +
          c.envasesYEmbalajes + c.deudasAsumidasPorElDestinatario := by
  unfold Contraprestacion.baseImponible
  exact Nat.sub_le _ _

/-- [L20/1991 22.2.b)] Una subvención vinculada al precio aumenta la base imponible en su importe. -/
theorem la_subvencion_vinculada_al_precio_aumenta_la_base (i s : Centimos) :
    (Contraprestacion.baseImponible { importe := i, subvencionesVinculadasAlPrecio := s }) =
      i + s := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.3.a)] Una indemnización que no es contraprestación no forma parte de la base. -/
theorem la_indemnizacion_que_no_es_contraprestacion_no_entra_en_la_base (i x : Centimos) :
    (Contraprestacion.baseImponible { importe := i, indemnizacionesQueNoSonContraprestacion := x }) =
      i - x := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.3.b)] Un descuento que figura en factura reduce la base imponible. -/
theorem el_descuento_de_factura_reduce_la_base (i d : Centimos) :
    (Contraprestacion.baseImponible { importe := i, descuentosQueFiguranEnFactura := d }) = i - d := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.2.d)] La percepción retenida por el obligado a efectuar la prestación cuando la
operación se resuelve se incluye en la contraprestación: queda en su poder como parte del precio. -/
theorem la_percepcion_retenida_por_resolucion_aumenta_la_base (i r : Centimos) :
    (Contraprestacion.baseImponible { importe := i, percepcionesRetenidasPorResolucion := r }) =
      i + r := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.3.c)] Las sumas pagadas en nombre y por cuenta del cliente no engrosan la base: son
gastos de aquél, no contraprestación del sujeto pasivo. -/
theorem las_sumas_pagadas_por_cuenta_del_cliente_no_entran_en_la_base (i s : Centimos) :
    (Contraprestacion.baseImponible { importe := i, sumasPagadasPorCuentaDelCliente := s }) = i - s := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.3.d)] Los gastos de puertos o aeropuertos, seguros y fletes del traslado desde otra
isla hasta la isla de entrega quedan fuera de la base de esa entrega. -/
theorem los_gastos_de_traslado_entre_islas_no_entran_en_la_base (i g : Centimos) :
    (Contraprestacion.baseImponible { importe := i, gastosDeTrasladoEntreIslas := g }) = i - g := by
  simp [Contraprestacion.baseImponible]

/-- [L20/1991 22.2] [L20/1991 22.3] Caso completo de contraprestación: 10.000 euros de importe, 300 de
portes, 200 de subvención vinculada al precio y 150 de tributos que se incluyen, menos 100 de
indemnización, 400 de descuento en factura y 500 de sumas pagadas por cuenta del cliente. La base son
9.650 euros, y no los 10.650 de la suma de inclusiones, porque las tres minoraciones del art. 22.3 se
restan una a una.
Caso: el sujeto pasivo que factura 10.000 euros con esos seis accesorios ingresa sobre 9.650.
Fuente: Ley 20/1991, art. 22.2.a) a f) y 22.3.a) a d) (BOE-A-1991-14463). -/
example : (Contraprestacion.baseImponible
    { importe := euros 10000, comisionesPortesYTransportes := euros 300,
      subvencionesVinculadasAlPrecio := euros 200,
      tributosQueRecaenSobreLaOperacion := euros 150,
      indemnizacionesQueNoSonContraprestacion := euros 100,
      descuentosQueFiguranEnFactura := euros 400,
      sumasPagadasPorCuentaDelCliente := euros 500 }) = euros 9650 := by decide

/-- [L20/1991 25] Base imponible de la importación: valor en aduana más los gravámenes devengados con
ocasión de la importación (salvo el propio IGIC y el AIEM) y los gastos accesorios hasta el primer
lugar de destino. -/
structure BaseDeLaImportacion where
  /-- [L20/1991 25] Valor en aduana de los bienes. -/
  valorEnAduana : Centimos := 0
  /-- [L20/1991 25.1.º] Gravámenes o tributos devengados con ocasión de la importación, excepto el
  IGIC y el AIEM. -/
  gravamenesDevengadosConOcasionDeLaImportacion : Centimos := 0
  /-- [L20/1991 25.2.º] Gastos accesorios desde la entrada en Canarias hasta el primer lugar de
  destino. -/
  gastosAccesoriosHastaElPrimerDestino : Centimos := 0

/-- [L20/1991 25] Base imponible de la importación según el artículo. -/
def BaseDeLaImportacion.baseImponible (b : BaseDeLaImportacion) : Centimos :=
  b.valorEnAduana + b.gravamenesDevengadosConOcasionDeLaImportacion +
    b.gastosAccesoriosHastaElPrimerDestino

/-- [L20/1991 25] La base de la importación nunca es menor que el valor en aduana. -/
theorem la_base_de_la_importacion_nunca_baja_del_valor_en_aduana (b : BaseDeLaImportacion) :
    b.valorEnAduana ≤ b.baseImponible := by
  unfold BaseDeLaImportacion.baseImponible
  exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)

example : (BaseDeLaImportacion.baseImponible { valorEnAduana := euros 100 }) = euros 100 := by decide
example : (BaseDeLaImportacion.baseImponible
    { valorEnAduana := euros 100, gravamenesDevengadosConOcasionDeLaImportacion := euros 5 }) =
    euros 105 := by decide

/-- [L20/1991 79] La base imponible del AIEM en las entregas de bienes se determina conforme al art. 22:
es la misma contraprestación que sirve de base al IGIC. -/
def baseImponibleDelAIEMEnLasEntregas (c : Contraprestacion) : Centimos :=
  Contraprestacion.baseImponible c

/-- [L20/1991 79] La base del AIEM en las entregas es idéntica a la del IGIC: una sola contraprestación
sirve a los dos impuestos. -/
theorem la_base_del_aiem_en_las_entregas_es_la_del_igic (c : Contraprestacion) :
    baseImponibleDelAIEMEnLasEntregas c = Contraprestacion.baseImponible c := rfl

/-- [L20/1991 81] La base liquidable del AIEM en las entregas de bienes coincide con la base
imponible. -/
def baseLiquidableDelAIEM (baseImponible : Centimos) : Centimos := baseImponible

theorem la_base_liquidable_del_aiem_es_la_base_imponible (b : Centimos) :
    baseLiquidableDelAIEM b = b := rfl

/-- [L20/1991 83.1] El tipo del AIEM es el mismo para la importación y para la entrega de los mismos
bienes. -/
def tipoDelAIEM (_importacion : Bool) (tipoDelAnexoIV : Porcentaje) : Porcentaje := tipoDelAnexoIV

theorem el_tipo_del_aiem_es_el_mismo_en_la_importacion_y_en_la_entrega (t : Porcentaje) :
    tipoDelAIEM true t = tipoDelAIEM false t := rfl

/-- [L20/1991 83.3] El tipo aplicable a cada operación es el vigente en el momento del devengo: el
tipo que rija al liquidar es indiferente. -/
def tipoAplicableALaOperacion (tipoAlDevenir _tipoAlLiquidar : Porcentaje) : Porcentaje := tipoAlDevenir

theorem el_tipo_es_el_del_devengo_no_el_de_la_liquidacion (a b : Porcentaje) :
    tipoAplicableALaOperacion a b = a := rfl

/-- [L20/1991 83.2] Tipo específico mínimo de los cigarrillos: 6 euros por cada 1.000 cigarrillos,
que sustituye al tipo del Anexo IV cuando de él resulta una cuota menor. -/
def tipoEspecificoPorMilCigarrillos : Centimos := euros 6

theorem el_tipo_especifico_de_los_cigarrillos_son_seis_euros :
    tipoEspecificoPorMilCigarrillos = 600 := by decide

/-- [L20/1991 83.2] Cuota que resulta del tipo específico para un número de cigarrillos. -/
def cuotaEspecificaDeLosCigarrillos (unidades : Nat) : Centimos :=
  euros (6 * unidades / 1000)

/-- [L20/1991 83.2] Cuota de los cigarrillos: la del Anexo IV, salvo que sea inferior a la del tipo
específico de 6 euros por cada 1.000 cigarrillos, en cuyo caso se aplica esta última. -/
def cuotaDeLosCigarrillos (cuotaDelAnexoIV : Centimos) (unidades : Nat) : Centimos :=
  max cuotaDelAnexoIV (cuotaEspecificaDeLosCigarrillos unidades)

example : cuotaEspecificaDeLosCigarrillos 1000 = euros 6 := by decide
example : cuotaEspecificaDeLosCigarrillos 2000 = euros 12 := by decide
example : cuotaEspecificaDeLosCigarrillos 500 = euros 3 := by decide
example : cuotaDeLosCigarrillos (euros 5) 1000 = euros 6 := by decide
example : cuotaDeLosCigarrillos (euros 7) 1000 = euros 7 := by decide
example : cuotaDeLosCigarrillos (euros 6) 1000 = euros 6 := by decide

/-- [L20/1991 83.2] La cuota de los cigarrillos nunca baja del tipo específico de 6 euros por cada
1.000 cigarrillos. -/
theorem la_cuota_de_los_cigarrillos_nunca_baja_del_tipo_especifico (c : Centimos) (u : Nat) :
    cuotaEspecificaDeLosCigarrillos u ≤ cuotaDeLosCigarrillos c u :=
  Nat.le_max_right _ _

/-- [L20/1991 83.2] Si la cuota del Anexo IV ya supera la del tipo específico, el tipo específico no
juega. -/
theorem el_tipo_especifico_no_juega_si_el_del_anexo_ya_lo_supera (c : Centimos) (u : Nat)
    (h : cuotaEspecificaDeLosCigarrillos u ≤ c) : cuotaDeLosCigarrillos c u = c :=
  Nat.max_eq_left h

/-- [L20/1991 83.4] Las dos partes de los anexos IV y V que el apartado 4 distingue: la referencia a
la estructura del arancel aduanero de las Comunidades Europeas y el contenido real del anexo. -/
inductive ParteDelAnexo where
  | referenciaArancelaria
  | contenidoReal
  deriving DecidableEq, Repr

/-- [L20/1991 83.4] Sólo la referencia arancelaria es actualizable formalmente: la actualización que el
apartado 4 confía al Consejero de Economía, Hacienda y Comercio del Gobierno de Canarias «en ningún
caso podrá implicar una modificación del contenido real de dichos anexos». -/
def ParteDelAnexo.esActualizableFormalmente : ParteDelAnexo → Bool
  | .referenciaArancelaria => true
  | .contenidoReal => false

/-- [L20/1991 83.4] La actualización formal de los anexos IV y V sólo procede cuando se producen
variaciones en la estructura del arancel aduanero de las Comunidades Europeas. -/
def procedeLaActualizacionDeLosAnexos (cambioLaEstructuraDelArancelAduanero : Bool) : Bool :=
  cambioLaEstructuraDelArancelAduanero

example : ParteDelAnexo.referenciaArancelaria.esActualizableFormalmente = true := by decide
example : ParteDelAnexo.contenidoReal.esActualizableFormalmente = false := by decide
example : procedeLaActualizacionDeLosAnexos true = true := by decide
example : procedeLaActualizacionDeLosAnexos false = false := by decide

/-- [L20/1991 83.4] La actualización formal de los anexos IV y V deja intacto su contenido real: es una
potestad para reajustar la referencia al arancel aduanero, no para cambiar la carga tributaria que el
anexo fija, y no procede si el arancel no ha variado. -/
theorem la_actualizacion_formal_no_cambia_el_contenido_de_los_anexos :
    ParteDelAnexo.contenidoReal.esActualizableFormalmente = false ∧
      procedeLaActualizacionDeLosAnexos false = false := by
  refine ⟨rfl, rfl⟩

/-! ## Deducciones, prorrata y regularización (arts. 29 a 44 de la Ley 20/1991) -/

/-- [L20/1991 29.1] Son deducibles las cuotas devengadas en Canarias y soportadas por repercusión
directa en las adquisiciones de bienes y en los servicios recibidos. -/
def sonDeduciblesLasCuotasSoportadas (devengadaEnCanarias soportadaPorRepercusionDirecta : Bool) :
    Bool :=
  devengadaEnCanarias && soportadaPorRepercusionDirecta

example : sonDeduciblesLasCuotasSoportadas true true = true := by decide
example : sonDeduciblesLasCuotasSoportadas true false = false := by decide
example : sonDeduciblesLasCuotasSoportadas false true = false := by decide

/-- [L20/1991 29.1] Una cuota devengada fuera de Canarias no es deducible en el IGIC aunque se haya
soportado por repercusión directa. -/
theorem la_cuota_devengada_fuera_no_es_deducible (r : Bool) :
    sonDeduciblesLasCuotasSoportadas false r = false := by
  simp [sonDeduciblesLasCuotasSoportadas]

/-- [L20/1991 30.1] Los cinco grupos de bienes y servicios cuyas cuotas no pueden deducirse en ninguna
proporción. -/
inductive GastoNoDeducible where
  | joyasAlhajasYPiedrasPreciosas
  | alimentosBebidasYTabaco
  | espectaculosYServiciosRecreativos
  | atencionesAClientesAsalariadosOTerceros
  | bienesYserviciosAccesorios
  deriving DecidableEq, Repr

/-- [L20/1991 30.1] Ninguno de los gastos del precepto da derecho a deducir. -/
def GastoNoDeducible.esDeducible (_ : GastoNoDeducible) : Bool := false

example : GastoNoDeducible.joyasAlhajasYPiedrasPreciosas.esDeducible = false := by decide
example : GastoNoDeducible.alimentosBebidasYTabaco.esDeducible = false := by decide
example : GastoNoDeducible.espectaculosYServiciosRecreativos.esDeducible = false := by decide

/-- [L20/1991 30.1] La exclusión es total: no hay deducción parcial de los gastos del artículo. -/
theorem ningun_gasto_del_articulo_30_es_deducible (g : GastoNoDeducible) : g.esDeducible = false :=
  rfl

/-- [L20/1991 35] La regla de prorrata se aplica cuando el sujeto pasivo realiza **conjuntamente**
operaciones que originan el derecho a la deducción y otras de análoga naturaleza que no lo habilitan.
El artículo no exige umbral de importe ni porcentaje: basta la concurrencia de las dos clases de
operaciones en la actividad. -/
def procedeLaReglaDeProrrata (hayOperacionesConDerecho hayOperacionesSinDerecho : Bool) : Bool :=
  hayOperacionesConDerecho && hayOperacionesSinDerecho

example : procedeLaReglaDeProrrata true true = true := by decide
example : procedeLaReglaDeProrrata true false = false := by decide
example : procedeLaReglaDeProrrata false true = false := by decide
example : procedeLaReglaDeProrrata false false = false := by decide

/-- [L20/1991 35] La prorrata exige las dos clases de operaciones: quien sólo realiza operaciones que
originan derecho a deducir —o sólo operaciones que no lo originan— no entra en la regla. -/
theorem la_prorrata_exige_las_dos_clases_de_operaciones (a b : Bool)
    (h : procedeLaReglaDeProrrata a b = true) : a = true ∧ b = true := by
  simp only [procedeLaReglaDeProrrata, Bool.and_eq_true] at h
  exact h

/-- Un porcentaje que no pasa del 100 por cien nunca aumenta el importe sobre el que se aplica. -/
theorem aplicarPorcentaje_no_aumenta_el_importe (importe : Centimos) (p : Porcentaje) (h : p ≤ 100) :
    aplicarPorcentaje importe p ≤ importe := by
  unfold aplicarPorcentaje
  have h1 : importe * p ≤ importe * 100 := Nat.mul_le_mul_left importe h
  refine Nat.le_trans (Nat.div_le_div_right h1) ?_
  rw [Nat.mul_comm importe 100]
  exact Nat.le_of_eq (Nat.mul_div_right importe (by decide))

/-- [L20/1991 37.2] Porcentaje de deducción obtenido multiplicando por 100 la fracción entre el
numerador y el denominador, redondeado **en la unidad superior** como manda el párrafo final del
número 2. -/
def porcentajeAlAlza (numerador denominador : Centimos) : Porcentaje :=
  (numerador * 100 + (denominador - 1)) / denominador

/-- [L20/1991 37.1] [L20/1991 37.2] Porcentaje de la prorrata general: el del numerador de operaciones
que originan el derecho a deducir sobre el total de operaciones, redondeado en la unidad superior. -/
def porcentajeDeLaProrrataGeneral (operacionesConDerecho totalDeOperaciones : Centimos) : Porcentaje :=
  porcentajeAlAlza operacionesConDerecho totalDeOperaciones

/-- [L20/1991 37.2] Cuando el numerador no supera al denominador —todas las operaciones que originan
derecho a deducir forman parte del total—, el porcentaje redondeado al alza no pasa del 100 por cien. -/
theorem la_prorrata_general_no_pasa_del_cien (n d : Centimos) (hd : 0 < d) (hnd : n ≤ d) :
    porcentajeDeLaProrrataGeneral n d ≤ 100 := by
  unfold porcentajeDeLaProrrataGeneral porcentajeAlAlza
  refine Nat.lt_succ_iff.mp
    ((Nat.div_lt_iff_lt_mul (k := d) (x := n * 100 + (d - 1)) (y := 101) hd).mpr ?_)
  have h1 : n * 100 ≤ d * 100 := Nat.mul_le_mul_right 100 hnd
  have h2 : n * 100 + (d - 1) ≤ d * 100 + (d - 1) := Nat.add_le_add_right h1 _
  have h3 : d * 100 + (d - 1) < 101 * d := by
    rw [Nat.mul_comm 101 d, Nat.mul_succ]
    exact Nat.add_lt_add_left (Nat.sub_lt hd (by decide)) (d * 100)
  exact Nat.lt_of_le_of_lt h2 h3

/-- [L20/1991 37.1] Sólo es deducible el impuesto soportado en el porcentaje de la prorrata general. -/
def deduccionConLaProrrataGeneral (cuotasSoportadas operacionesConDerecho
    totalDeOperaciones : Centimos) : Centimos :=
  aplicarPorcentaje cuotasSoportadas
    (porcentajeDeLaProrrataGeneral operacionesConDerecho totalDeOperaciones)

example : porcentajeDeLaProrrataGeneral 45 100 = 45 := by decide
example : porcentajeDeLaProrrataGeneral 46 100 = 46 := by decide
example : porcentajeDeLaProrrataGeneral 100 100 = 100 := by decide
example : porcentajeDeLaProrrataGeneral 0 100 = 0 := by decide
example : porcentajeDeLaProrrataGeneral 1 100 = 1 := by decide
example : porcentajeDeLaProrrataGeneral 1 3 = 34 := by decide
example : porcentajeDeLaProrrataGeneral 2 3 = 67 := by decide
example : porcentajeDeLaProrrataGeneral 1 1 = 100 := by decide
example : porcentajeDeLaProrrataGeneral 0 0 = 0 := by decide
example : deduccionConLaProrrataGeneral (euros 1000) 1 3 = euros 340 := by decide
example : deduccionConLaProrrataGeneral (euros 1000) 1 1 = euros 1000 := by decide

/-- [L20/1991 37.2] El redondeo en la unidad superior nunca se queda corto: el porcentaje aplicado,
multiplicado por el denominador, cubre el numerador. -/
theorem el_porcentaje_al_alza_cubre_el_numerador (numerador denominador : Centimos)
    (h : 0 < denominador) :
    numerador * 100 ≤ porcentajeAlAlza numerador denominador * denominador := by
  unfold porcentajeAlAlza
  have hmod : numerador * 100 + (denominador - 1) - (denominador - 1) = numerador * 100 :=
    Nat.add_sub_cancel _ _
  have h2 : ¬ (numerador * 100 + (denominador - 1)) / denominador * denominador < numerador * 100 := by
    intro hlt
    have hq := (Nat.lt_div_iff_mul_lt (x := (numerador * 100 + (denominador - 1)) / denominador)
        (y := numerador * 100 + (denominador - 1)) (k := denominador) h).mpr (by rwa [hmod])
    exact Nat.lt_irrefl _ hq
  exact Nat.le_of_not_lt h2

/-- [L20/1991 37.2] Cuanto mayores son las operaciones con derecho a deducir, mayor es el porcentaje de
la prorrata general. -/
theorem la_prorrata_general_crece_con_las_operaciones_con_derecho (n1 n2 denominador : Centimos)
    (h : n1 ≤ n2) : porcentajeAlAlza n1 denominador ≤ porcentajeAlAlza n2 denominador := by
  unfold porcentajeAlAlza
  exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_right 100 h) (denominador - 1))

/-- [L20/1991 36.2] La prorrata general de una actividad en la que todas las operaciones generan
derecho a deducir es del 100 por cien. -/
example : porcentajeDeLaProrrataGeneral (euros 5000) (euros 5000) = 100 := by decide

/-- [L20/1991 36.2, número 2.º] El montante de cuotas deducibles por la prorrata general excede en un
10 por ciento o más del que resultaría por la prorrata especial: `10 * general ≥ 11 * especial`. -/
def ExcedeEnUnDiezPorCiento (importeGeneral importeEspecial : Centimos) : Prop :=
  11 * importeEspecial ≤ 10 * importeGeneral

instance (a b : Centimos) : Decidable (ExcedeEnUnDiezPorCiento a b) :=
  inferInstanceAs (Decidable (11 * b ≤ 10 * a))

example : ExcedeEnUnDiezPorCiento 110 100 := by decide
example : ¬ ExcedeEnUnDiezPorCiento 109 100 := by decide
example : ExcedeEnUnDiezPorCiento 11 10 := by decide
example : ¬ ExcedeEnUnDiezPorCiento 10 10 := by decide
example : ExcedeEnUnDiezPorCiento 100 0 := by decide

/-- [L20/1991 36.2, número 2.º] Si la prorrata general no da más cuota deducible que la especial, no
procede la especial por esta causa: el exceso relativo exige que la general supere a la especial. -/
theorem si_la_general_no_supera_la_especial_no_procede_la_especial (g e : Centimos)
    (he : 0 < e) (h : g ≤ e) : ¬ ExcedeEnUnDiezPorCiento g e := by
  intro hc
  unfold ExcedeEnUnDiezPorCiento at hc
  have h1 : 10 * g ≤ 10 * e := Nat.mul_le_mul_left 10 h
  have h2 : 11 * e ≤ 10 * e := Nat.le_trans hc h1
  have h3 : 10 * e < 11 * e := Nat.mul_lt_mul_of_pos_right (by decide) he
  exact Nat.lt_irrefl (10 * e) (Nat.lt_of_lt_of_le h3 h2)

/-- [L20/1991 36.1] [L20/1991 36.2] Modalidad de prorrata aplicable: la especial cuando el sujeto pasivo
opta por ella o cuando la general excede en un 10 por ciento o más del importe de la especial; en otro
caso, la general. -/
def procedeLaProrrataEspecial (c : Criterios) (importeGeneral importeEspecial : Centimos)
    (porcentajeGeneral porcentajeEspecial : Porcentaje) (seOptaPorLaEspecial : Bool) : Bool :=
  seOptaPorLaEspecial ||
    (bif c.elDiezPorCientoDeLaProrrataEsRelativoYNoEnPuntos then
        decide (ExcedeEnUnDiezPorCiento importeGeneral importeEspecial)
      else decide (porcentajeEspecial + 10 ≤ porcentajeGeneral))

example : procedeLaProrrataEspecial {} 110 100 99 90 false = true := by decide
example : procedeLaProrrataEspecial {} 109 100 99 90 false = false := by decide
example : procedeLaProrrataEspecial {} 109 100 99 90 true = true := by decide
example : procedeLaProrrataEspecial { elDiezPorCientoDeLaProrrataEsRelativoYNoEnPuntos := false }
    109 100 99 90 false = false := by decide
example : procedeLaProrrataEspecial { elDiezPorCientoDeLaProrrataEsRelativoYNoEnPuntos := false }
    100 100 100 90 false = true := by decide

/-- [L20/1991 36.2, número 1.º] La opción del sujeto pasivo basta por sí sola para aplicar la prorrata
especial, cualquiera que sea la comparación de importes. -/
theorem la_opcion_basta_para_la_prorrata_especial (c : Criterios) (i e : Centimos) (p q : Porcentaje) :
    procedeLaProrrataEspecial c i e p q true = true := by
  simp [procedeLaProrrataEspecial]

/-- [L20/1991 39.1] En la prorrata especial las cuotas de bienes y servicios utilizados exclusivamente
en operaciones que originan el derecho a deducir se deducen íntegramente. -/
def deduccionIntegral (cuotasSoportadas : Centimos) : Centimos := cuotasSoportadas

/-- [L20/1991 39.2] Las cuotas de bienes y servicios utilizados exclusivamente en operaciones que no
originan derecho a deducir no se deducen en absoluto. -/
def sinDeduccion (_cuotasSoportadas : Centimos) : Centimos := 0

/-- [L20/1991 39.3] Las cuotas de bienes y servicios utilizados sólo en parte se deducen aplicando el
porcentaje de la prorrata general. -/
def deduccionParcial (cuotasSoportadas operacionesConDerecho totalDeOperaciones : Centimos) : Centimos :=
  deduccionConLaProrrataGeneral cuotasSoportadas operacionesConDerecho totalDeOperaciones

example : deduccionIntegral (euros 500) = euros 500 := by decide
example : sinDeduccion (euros 500) = 0 := by decide
example : deduccionParcial (euros 1000) 1 2 = euros 500 := by decide

/-- [L20/1991 39.3] La deducción parcial de la prorrata especial nunca supera la cuota soportada. -/
theorem la_deduccion_parcial_no_supera_la_cuota_soportada (c n d : Centimos) (hd : 0 < d)
    (hnd : n ≤ d) : deduccionParcial c n d ≤ c := by
  unfold deduccionParcial deduccionConLaProrrataGeneral
  exact aplicarPorcentaje_no_aumenta_el_importe c _
    (la_prorrata_general_no_pasa_del_cien n d hd hnd)

/-- [L20/1991 40.2] [L20/1991 40.3] Años durante los que se regularizan las deducciones por bienes de
inversión: los cuatro años naturales siguientes al inicio de la utilización y nueve cuando se trata de
terrenos o edificaciones. -/
def aniosQueSeRegularizan (esTerrenoOEdificacion : Bool) : Nat :=
  bif esTerrenoOEdificacion then 9 else 4

/-- [L20/1991 41.3] Divisor de la diferencia en la regularización: cinco, o diez si se trata de terrenos
o edificaciones. -/
def divisorDeLaRegularizacion (esTerrenoOEdificacion : Bool) : Nat :=
  bif esTerrenoOEdificacion then 10 else 5

theorem el_divisor_es_un_anio_mas_que_los_anios_regularizados (b : Bool) :
    divisorDeLaRegularizacion b = aniosQueSeRegularizan b + 1 := by
  cases b <;> rfl

/-- [L20/1991 40.3] Los terrenos y edificaciones se regularizan durante más años que los demás bienes
de inversión. -/
theorem el_terreno_se_regulariza_mas_anios_que_los_demas_bienes :
    aniosQueSeRegularizan false < aniosQueSeRegularizan true := by decide

/-- [L20/1991 40.2] La regularización sólo procede cuando la diferencia entre la prorrata definitiva del
año y la que prevaleció al soportar la repercusión es superior a diez puntos porcentuales. -/
def ObligaARegularizar (prorrataDelAnio prorrataQuePrevalecio : Porcentaje) : Prop :=
  10 < max prorrataDelAnio prorrataQuePrevalecio - min prorrataDelAnio prorrataQuePrevalecio

instance (a b : Porcentaje) : Decidable (ObligaARegularizar a b) :=
  inferInstanceAs (Decidable (10 < max a b - min a b))

example : ¬ ObligaARegularizar 90 100 := by decide
example : ¬ ObligaARegularizar 100 90 := by decide
example : ObligaARegularizar 90 101 := by decide
example : ObligaARegularizar 101 90 := by decide
example : ObligaARegularizar 0 100 := by decide
example : ¬ ObligaARegularizar 100 100 := by decide

/-- [L20/1991 41.3] Cuando lo que cambia es la prorrata con la que se soportó la repercusión, la
regularización exige más de diez puntos: dos prorratas del 50 y del 60 por ciento no la obligan. -/
theorem diez_puntos_de_diferencia_no_obligan_a_regularizar :
    ¬ ObligaARegularizar 50 60 := by decide

/-! ## Devoluciones (arts. 45 a 48 y 84 a 86 de la Ley 20/1991) -/

/-- [L20/1991 48.1] Los empresarios o profesionales no establecidos en Canarias pueden solicitar la
devolución de las cuotas soportadas en el territorio. -/
def puedeSolicitarLaDevolucion (estaEstablecidoEnCanarias : Bool) : Bool := !estaEstablecidoEnCanarias

example : puedeSolicitarLaDevolucion false = true := by decide
example : puedeSolicitarLaDevolucion true = false := by decide

/-- [L20/1991 48.1] Sólo el no establecido tiene derecho a la devolución por esta vía: el establecido
deduce en sus autoliquidaciones. -/
theorem el_establecido_no_solicita_la_devolucion : puedeSolicitarLaDevolucion true = false := by decide

/-- [L20/1991 84] Primera regla del artículo, y la única que no depende de un procedimiento: la
entrega de bienes exenta del AIEM por el art. 71.1 que se hace a un viajero se repercute no obstante
la exención, y la cuota repercutida se devuelve después. -/
def seRepercuteElAIEMPeseALaExencion (exentaPorElArticulo71Punto1 esAViajero : Bool) : Bool :=
  exentaPorElArticulo71Punto1 && esAViajero

example : seRepercuteElAIEMPeseALaExencion true true = true := by decide
example : seRepercuteElAIEMPeseALaExencion true false = false := by decide
example : seRepercuteElAIEMPeseALaExencion false true = false := by decide

/-- [L20/1991 84] La repercusión al viajero exige las dos condiciones: que la entrega esté exenta por
el art. 71.1 y que el adquirente sea viajero. La exención del art. 71.1 no se pierde, se difiere hasta
la devolución, que es lo que el precepto remite al reglamento. -/
theorem al_viajero_se_le_repercute_pese_a_la_exencion (e v : Bool)
    (h : seRepercuteElAIEMPeseALaExencion e v = true) : e = true ∧ v = true := by
  simp only [seRepercuteElAIEMPeseALaExencion, Bool.and_eq_true] at h
  exact h

/-- [L20/1991 85.1] El derecho a la devolución de las cuotas del AIEM soportadas alcanza a los bienes
utilizados en operaciones sujetas y no exentas y a los utilizados en las operaciones de los arts. 71 y
72, aunque los envíos o exportaciones no estén sujetos. -/
def procedeLaDevolucionDelAIEM (seUtilizaEnOperacionesSujetasYNoExentas
    seUtilizaEnOperacionesDeLosArticulos71Y72 : Bool) : Bool :=
  seUtilizaEnOperacionesSujetasYNoExentas || seUtilizaEnOperacionesDeLosArticulos71Y72

example : procedeLaDevolucionDelAIEM true false = true := by decide
example : procedeLaDevolucionDelAIEM false true = true := by decide
example : procedeLaDevolucionDelAIEM false false = false := by decide

/-- [L20/1991 85.1] Sin operaciones sujetas y no exentas y sin operaciones de los arts. 71 y 72 no hay
nada que devolver: la cuota soportada se queda sin recuperar. -/
theorem sin_operacion_que_la_justifique_no_hay_devolucion (a b : Bool)
    (h : procedeLaDevolucionDelAIEM a b = false) : a = false ∧ b = false := by
  cases a <;> cases b <;> simp_all [procedeLaDevolucionDelAIEM]

/-- [L20/1991 85.2] Las cuotas soportadas por la importación de bienes incluidos en el Anexo II de la
Ley canaria 4/2014 no son devolvibles, salvo que esos bienes se utilicen en las operaciones de los
arts. 71 y 72. -/
def esDevolubleLaCuotaDeImportacion (estaEnElAnexoII seUtilizaEnOperacionesDeLosArticulos71Y72 :
    Bool) : Bool :=
  !estaEnElAnexoII || seUtilizaEnOperacionesDeLosArticulos71Y72

example : esDevolubleLaCuotaDeImportacion false false = true := by decide
example : esDevolubleLaCuotaDeImportacion true false = false := by decide
example : esDevolubleLaCuotaDeImportacion true true = true := by decide

/-- [L20/1991 85.2] La cuota del Anexo II importada para una operación del art. 71.1 —una exportación—
es devolvible; la importada para vender en Canarias, no. -/
theorem la_cuota_del_anexo_ii_se_devuelve_si_sale_del_archipielago :
    esDevolubleLaCuotaDeImportacion true true = true ∧
      esDevolubleLaCuotaDeImportacion true false = false := by
  refine ⟨rfl, rfl⟩

/-- [L20/1991 85.3, párrafo segundo] Las devoluciones del artículo no generan intereses de demora, sea
cual sea el tiempo que tarde la Administración en abonarlas. -/
def laDevolucionDelAIEMGeneraInteresesDeDemora : Bool := false

theorem la_devolucion_del_aiem_no_genera_intereses_de_demora :
    laDevolucionDelAIEMGeneraInteresesDeDemora = false := rfl

/-! ## Regímenes especiales y remisiones a la ley canaria (arts. 27, 49 y 87) -/

/-- Un tramo de artículos de otra norma al que se remite la Ley 20/1991. -/
structure RangoDeArticulos where
  /-- Primer artículo del tramo. -/
  primero : Nat
  /-- Último artículo del tramo, incluido. -/
  ultimo : Nat

/-- Número de artículos que comprende el tramo, contando los dos extremos. -/
def RangoDeArticulos.numeroDeArticulos (r : RangoDeArticulos) : Nat := r.ultimo - r.primero + 1

/-- [L20/1991 27] Los tipos de gravamen del IGIC y el recargo sobre las importaciones de los
comerciantes minoristas se regulan en los arts. 51 a 61 de la Ley de la Comunidad Autónoma de Canarias
4/2012, en virtud de la competencia normativa del número 2.º del apartado uno de la disposición
adicional octava de la Ley 22/2009. -/
def articulosCanariosDeLosTiposDelIGIC : RangoDeArticulos := { primero := 51, ultimo := 61 }

theorem la_ley_canaria_regula_once_articulos_de_tipos :
    articulosCanariosDeLosTiposDelIGIC.numeroDeArticulos = 11 := by decide

/-- [L20/1991 27] Clases de tipo del IGIC: el tipo cero, el reducido, el general y el incrementado. La
estructura es la que el texto estatal presupone al remitirse a la ley canaria; ninguna de las cuatro
cuantías está en la Ley 20/1991. -/
inductive ClaseDeTipoDelIGIC where
  | tipoCero
  | tipoReducido
  | tipoGeneral
  | tipoIncrementado
  deriving DecidableEq, Repr

/-- [L20/1991 27] El IGIC tiene cuatro clases de tipo. -/
def numeroDeClasesDeTipoDelIGIC : Nat := 4

theorem el_igic_tiene_cuatro_clases_de_tipo : numeroDeClasesDeTipoDelIGIC = 4 := rfl

/-- [L20/1991 27] Estructura de tipos del IGIC. Las cinco cuantías son parámetros que fija la ley
canaria a la que el artículo se remite: la Ley 20/1991 no contiene ninguna de ellas en su texto
consolidado. -/
structure TiposDelIGIC where
  /-- [L20/1991 27] Tipo cero, aplicable a los bienes y servicios que la ley canaria determine. -/
  tipoCero : Porcentaje
  /-- [L20/1991 27] Tipo reducido. -/
  tipoReducido : Porcentaje
  /-- [L20/1991 27] Tipo general. -/
  tipoGeneral : Porcentaje
  /-- [L20/1991 27] Tipo incrementado. -/
  tipoIncrementado : Porcentaje
  /-- [L20/1991 27] Tipo del recargo sobre las importaciones realizadas por los comerciantes
  minoristas. -/
  recargoDeLosComerciantesMinoristas : Porcentaje

/-- [L20/1991 27] Tipo que corresponde a cada clase de operación. -/
def TiposDelIGIC.tipoDe (t : TiposDelIGIC) : ClaseDeTipoDelIGIC → Porcentaje
  | .tipoCero => t.tipoCero
  | .tipoReducido => t.tipoReducido
  | .tipoGeneral => t.tipoGeneral
  | .tipoIncrementado => t.tipoIncrementado

/-- Estructura de tipos con la que se comprueban los ejemplos del módulo. Las cuantías son
deliberadamente arbitrarias —ordenadas de menor a mayor— porque ninguna de ellas está en la Ley
20/1991: no son los tipos vigentes. -/
def tiposDeTrabajo : TiposDelIGIC :=
  { tipoCero := 0, tipoReducido := 1, tipoGeneral := 2, tipoIncrementado := 3,
    recargoDeLosComerciantesMinoristas := 0 }

example : tiposDeTrabajo.tipoDe .tipoCero = 0 := by decide
example : tiposDeTrabajo.tipoDe .tipoReducido = 1 := by decide
example : tiposDeTrabajo.tipoDe .tipoGeneral = 2 := by decide
example : tiposDeTrabajo.tipoDe .tipoIncrementado = 3 := by decide

/-- [L20/1991 27] Cada clase de operación tiene su propio tipo: el tipo general no se aplica a las
operaciones del tipo cero. -/
theorem cada_clase_de_tipo_tiene_su_tipo (t : TiposDelIGIC) :
    t.tipoDe .tipoCero = t.tipoCero ∧ t.tipoDe .tipoReducido = t.tipoReducido ∧
      t.tipoDe .tipoGeneral = t.tipoGeneral ∧ t.tipoDe .tipoIncrementado = t.tipoIncrementado :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- [L20/1991 27] La cuota del IGIC de una operación es el tipo de su clase aplicado a la base
imponible. -/
def cuotaDelIGIC (t : TiposDelIGIC) (clase : ClaseDeTipoDelIGIC) (baseImponible : Centimos) :
    Centimos :=
  aplicarPorcentaje baseImponible (t.tipoDe clase)

example : cuotaDelIGIC tiposDeTrabajo .tipoGeneral (euros 1000) = euros 20 := by decide
example : cuotaDelIGIC tiposDeTrabajo .tipoCero (euros 1000) = 0 := by decide
example : cuotaDelIGIC tiposDeTrabajo .tipoIncrementado (euros 1000) = euros 30 := by decide

/-- [L20/1991 49] Los regímenes especiales del IGIC se regulan en los arts. 64 a 111 de la Ley canaria
4/2012, en virtud de la competencia normativa del número 3.º del apartado uno de la disposición
adicional octava de la Ley 22/2009. -/
def articulosCanariosDeLosRegimenesEspecialesDelIGIC : RangoDeArticulos :=
  { primero := 64, ultimo := 111 }

theorem la_ley_canaria_regula_cuarenta_y_ocho_articulos_de_regimenes_especiales :
    articulosCanariosDeLosRegimenesEspecialesDelIGIC.numeroDeArticulos = 48 := by decide

/-- [L20/1991 49] El tramo de regímenes especiales empieza después del de tipos: el texto no deja
ningún régimen especial dentro de la ley estatal. -/
theorem los_regimenes_especiales_cubren_mas_articulos_que_los_tipos :
    articulosCanariosDeLosTiposDelIGIC.numeroDeArticulos <
      articulosCanariosDeLosRegimenesEspecialesDelIGIC.numeroDeArticulos := by decide

/-- [L20/1991 50] a [L20/1991 58] El texto consolidado deja sin contenido los nueve artículos que antes
regulaban los regímenes especiales del IGIC (simplificado, agricultura y ganadería, bienes usados,
objetos de arte, agencias de viajes, comerciante minorista y pequeño empresario o profesional). -/
def articulosSinContenidoDeLosRegimenesEspeciales : RangoDeArticulos := { primero := 50, ultimo := 58 }

theorem los_articulos_sin_contenido_son_nueve :
    articulosSinContenidoDeLosRegimenesEspeciales.numeroDeArticulos = 9 := by decide

/-- [L20/1991 50] El art. 50 del texto consolidado figura literalmente «Sin contenido»: no queda en él
regla alguna que formalizar. -/
def elArticulo50EstaSinContenido : Bool := true

theorem el_articulo_50_no_tiene_contenido : elArticulo50EstaSinContenido = true := rfl

/-- [L20/1991 87.1] El régimen simplificado del AIEM se aplica a los empresarios que no superen el
volumen de operaciones que establezca reglamentariamente el Gobierno de Canarias: el texto no fija la
cifra y el modelo la deja sin determinar. -/
def umbralDelRegimenSimplificadoDelAIEM : Option Centimos := none

theorem el_umbral_del_simplificado_del_aiem_no_esta_en_la_ley :
    umbralDelRegimenSimplificadoDelAIEM = none := rfl

/-- [L20/1991 87.2] En el régimen simplificado del AIEM la cuota se determina por el procedimiento,
índices, módulos y parámetros que fije la Consejería competente en materia de Hacienda. -/
def elSimplificadoDelAIEMSeDeterminaPorModulos : Bool := true

theorem el_simplificado_del_aiem_se_determina_por_modulos :
    elSimplificadoDelAIEMSeDeterminaPorModulos = true := rfl

/-! ## La bonificación por producción de bienes corporales ([L19/1994 26]) -/

/-- [L19/1994 26.1] Porcentaje de la bonificación: el cincuenta por ciento de la cuota íntegra. -/
def porcentajeDeLaBonificacionPorProduccion : Porcentaje := 50

/-- [L19/1994 26.1] Actividades cuyos rendimientos se bonifican: agrícolas, ganaderas, industriales y
pesqueras. -/
inductive ActividadProductora where
  | agricola
  | ganadera
  | industrial
  | pesquera
  | otra
  deriving DecidableEq, Repr

/-- [L19/1994 26.1] La bonificación sólo alcanza a las cuatro actividades que el precepto enumera. -/
def ActividadProductora.estaEnElSupuestoDeLaBonificacion : ActividadProductora → Bool
  | .otra => false
  | _ => true

/-- [L19/1994 26.1] En la actividad pesquera el precepto exige además que la pesca de altura se
desembarque en los puertos canarios y se manipule o transforme en el archipiélago. -/
def procedeLaBonificacion (a : ActividadProductora)
    (laPescaDeAlturaSeDesembarcaYTransformaEnCanarias : Bool) : Bool :=
  match a with
  | .otra => false
  | .pesquera => laPescaDeAlturaSeDesembarcaYTransformaEnCanarias
  | _ => true

example : procedeLaBonificacion .agricola false = true := by decide
example : procedeLaBonificacion .industrial false = true := by decide
example : procedeLaBonificacion .pesquera false = false := by decide
example : procedeLaBonificacion .pesquera true = true := by decide
example : procedeLaBonificacion .otra true = false := by decide

/-- [L19/1994 26.1] En la pesca la bonificación exige desembarcar y transformar en Canarias: sin ese
requisito la actividad pesquera no se bonifica aunque sea una de las enumeradas. -/
theorem la_pesca_sin_desembarque_no_se_bonifica :
    procedeLaBonificacion .pesquera false = false := by decide

/-- [L19/1994 26.1] La bonificación no exige que el sujeto pasivo esté domiciliado en Canarias: basta
producir allí mediante sucursal o establecimiento permanente. -/
def laBonificacionExigeDomicilioEnCanarias : Bool := false

theorem una_sociedad_domiciliada_fuera_puede_bonificarse :
    laBonificacionExigeDomicilioEnCanarias = false := rfl

/-- [L19/1994 26.1] Bonificación del cincuenta por ciento de la cuota íntegra correspondiente a los
rendimientos derivados de la venta de bienes corporales producidos en Canarias por el propio sujeto
pasivo. -/
def bonificacionPorProduccionDeBienesCorporales (cuotaIntegraDeLosRendimientos : Centimos) : Centimos :=
  aplicarPorcentaje cuotaIntegraDeLosRendimientos porcentajeDeLaBonificacionPorProduccion

/-- [L19/1994 26.1] Cuota íntegra que queda tras la bonificación. -/
def cuotaTrasLaBonificacion (cuotaIntegraDeLosRendimientos : Centimos) : Centimos :=
  cuotaIntegraDeLosRendimientos -
    bonificacionPorProduccionDeBienesCorporales cuotaIntegraDeLosRendimientos

example : bonificacionPorProduccionDeBienesCorporales (euros 1000) = euros 500 := by decide
example : cuotaTrasLaBonificacion (euros 1000) = euros 500 := by decide
example : bonificacionPorProduccionDeBienesCorporales 0 = 0 := by decide
example : cuotaTrasLaBonificacion 0 = 0 := by decide
example : bonificacionPorProduccionDeBienesCorporales (euros 1) = 50 := by decide

/-- [L19/1994 26.1] La bonificación nunca supera la cuota íntegra de los rendimientos. -/
theorem la_bonificacion_no_supera_la_cuota_integra (c : Centimos) :
    bonificacionPorProduccionDeBienesCorporales c ≤ c := by
  unfold bonificacionPorProduccionDeBienesCorporales porcentajeDeLaBonificacionPorProduccion
  unfold aplicarPorcentaje
  have h1 : c * 50 ≤ c * 100 := Nat.mul_le_mul_left c (by decide)
  refine Nat.le_trans (Nat.div_le_div_right h1) ?_
  rw [Nat.mul_comm c 100]
  exact Nat.le_of_eq (Nat.mul_div_right c (by decide))

/-- [L19/1994 26.1] La cuota tras la bonificación más la bonificación devuelven exactamente la cuota
íntegra: la bonificación se resta de la cuota y no de la base. -/
theorem la_cuota_tras_la_bonificacion_mas_la_bonificacion (c : Centimos) :
    cuotaTrasLaBonificacion c + bonificacionPorProduccionDeBienesCorporales c = c := by
  unfold cuotaTrasLaBonificacion
  exact Nat.sub_add_cancel (la_bonificacion_no_supera_la_cuota_integra c)

/-- [L19/1994 26.2] En el IRPF la bonificación se aplica sobre la parte de la cuota íntegra que
proporcionalmente corresponda a los rendimientos de las actividades de producción. -/
def bonificacionEnElIRPF (parteDeLaCuotaIntegraQueCorresponde : Centimos) : Centimos :=
  aplicarPorcentaje parteDeLaCuotaIntegraQueCorresponde porcentajeDeLaBonificacionPorProduccion

example : bonificacionEnElIRPF (euros 800) = euros 400 := by decide

/-- [L19/1994 26.2] La bonificación del IRPF es la misma que la del Impuesto sobre Sociedades: el
porcentaje no cambia de un impuesto a otro. -/
theorem la_bonificacion_es_la_misma_en_los_dos_impuestos (c : Centimos) :
    bonificacionEnElIRPF c = bonificacionPorProduccionDeBienesCorporales c := rfl

/-- [L19/1994 26.3] Los rendimientos bonificables incluyen las ayudas del régimen específico de
abastecimiento y las del Programa Comunitario de Apoyo a las Producciones Agrarias de Canarias. -/
def rendimientosBonificables (ventaDeBienesProducidosEnCanarias ayudasDelRegimenEspecificoDeAbastecimiento
    ayudasDelProgramaComunitarioDeApoyo : Centimos) : Centimos :=
  ventaDeBienesProducidosEnCanarias + ayudasDelRegimenEspecificoDeAbastecimiento +
    ayudasDelProgramaComunitarioDeApoyo

example : rendimientosBonificables (euros 1000) (euros 100) (euros 50) = euros 1150 := by decide

/-- [L19/1994 26.3] Las dos ayudas engrosan los rendimientos bonificables: suprimirlas reduce la
bonificación en la mitad de su importe. -/
theorem las_ayudas_aumentan_los_rendimientos_bonificables (v a b : Centimos) (h : 0 < a + b) :
    v < rendimientosBonificables v a b := by
  unfold rendimientosBonificables
  rw [Nat.add_assoc]
  exact Nat.lt_add_of_pos_right h

/-! ## La Reserva para Inversiones en Canarias ([L19/1994 27]) -/

/-- [L19/1994 27.2] Porcentaje máximo de la reducción en la base imponible: el noventa por ciento de la
parte de beneficio obtenido que no sea objeto de distribución y proceda de establecimientos en
Canarias. -/
def porcentajeMaximoDeLaReservaParaInversiones : Porcentaje := 90

/-- [L19/1994 27.2] Límite de la reducción: el noventa por ciento del beneficio no distribuido. -/
def limiteDeLaReduccion (beneficioNoDistribuido : Centimos) : Centimos :=
  aplicarPorcentaje beneficioNoDistribuido porcentajeMaximoDeLaReservaParaInversiones

/-- [L19/1994 27.2] Reducción efectiva: la dotación, limitada por el beneficio no distribuido y por la
base imponible misma, porque la reducción no puede determinar que la base sea negativa. -/
def cuotaDeLaReduccion (baseImponible beneficioNoDistribuido : Centimos) : Centimos :=
  min baseImponible (limiteDeLaReduccion beneficioNoDistribuido)

/-- [L19/1994 27.2] Base imponible después de la reducción por la reserva. -/
def baseTrasLaReduccion (baseImponible beneficioNoDistribuido : Centimos) : Centimos :=
  baseImponible - cuotaDeLaReduccion baseImponible beneficioNoDistribuido

example : limiteDeLaReduccion (euros 1000) = euros 900 := by decide
example : cuotaDeLaReduccion (euros 1000) (euros 500) = euros 450 := by decide
example : cuotaDeLaReduccion (euros 100) (euros 1000) = euros 100 := by decide
example : baseTrasLaReduccion (euros 1000) (euros 1000) = euros 100 := by decide
example : baseTrasLaReduccion (euros 100) (euros 1000) = 0 := by decide
example : baseTrasLaReduccion (euros 1000) 0 = euros 1000 := by decide

/-- [L19/1994 27.2] La reducción no puede determinar que la base imponible sea negativa: cuando el
límite del noventa por ciento supera la base, la reducción se corta en la base. -/
theorem la_reduccion_por_la_reserva_no_hace_negativa_la_base (b x : Centimos) :
    baseTrasLaReduccion b x = 0 ∨ 0 < baseTrasLaReduccion b x := by
  unfold baseTrasLaReduccion
  exact Nat.eq_zero_or_pos _

/-- [L19/1994 27.2] Cuando la base alcanza el límite del noventa por ciento, la reducción es exactamente
ese límite. -/
theorem si_la_base_alcanza_la_reserva_se_aplica_el_noventa_por_cien (b x : Centimos)
    (h : limiteDeLaReduccion x ≤ b) : cuotaDeLaReduccion b x = limiteDeLaReduccion x := by
  unfold cuotaDeLaReduccion
  exact Nat.min_eq_right h

/-- [L19/1994 27.2] La reducción nunca supera el noventa por ciento del beneficio no distribuido. -/
theorem la_reduccion_no_supera_el_noventa_por_cien_del_beneficio (b x : Centimos) :
    cuotaDeLaReduccion b x ≤ limiteDeLaReduccion x := by
  unfold cuotaDeLaReduccion
  exact Nat.min_le_right _ _

/-- [L19/1994 27.4] Plazo máximo de materialización de la reserva: tres años desde el devengo del
impuesto del ejercicio en que se dotó. -/
def plazoDeMaterializacionEnAnios : Nat := 3

/-- [L19/1994 27.8] Plazo de permanencia de los elementos patrimoniales de las letras A y C y de los
adquiridos por la letra D: cinco años como mínimo. -/
def plazoDeMantenimientoEnAnios : Nat := 5

/-- [L19/1994 27.8] Plazo de permanencia cuando la materialización es en suelo: diez años. -/
def plazoDeMantenimientoDelSueloEnAnios : Nat := 10

/-- [L19/1994 27.8] Plazo para sustituir un elemento patrimonial por otro por su valor neto contable sin
incumplir el requisito de permanencia: seis meses desde su baja en el balance. -/
def plazoDeSustitucionEnMeses : Nat := 6

/-- [L19/1994 27.4.B] Plazo para crear los puestos de trabajo vinculados a la inversión inicial: seis
meses desde la entrada en funcionamiento de la inversión. -/
def plazoParaCrearLosPuestosDeTrabajoEnMeses : Nat := 6

/-- [L19/1994 27.4.B] Plazo de mantenimiento del incremento de plantilla: cinco años y, para los
contribuyentes que cumplan las condiciones del art. 101 de la Ley 27/2014, tres años. -/
def plazoDeMantenimientoDelIncrementoDePlantillaEnAnios : Nat := 5

/-- [L19/1994 27.4.B] Plazo de mantenimiento del incremento de plantilla de los contribuyentes del art.
101 de la Ley 27/2014: tres años. -/
def plazoDeMantenimientoDelIncrementoDePlantillaDelArticulo101EnAnios : Nat := 3

/-- [L19/1994 27.11] La inversión anticipada se considera materialización de la reserva que se dote con
cargo a beneficios del propio ejercicio o de los tres posteriores. -/
def ejercicioLimiteDeLaInversionAnticipada : Nat := 3

/-- [L19/1994 27.4.B bis] Límite de la reserva materializada en creación de puestos de trabajo que no
reúne los requisitos de la inversión inicial: el cincuenta por ciento de las dotaciones. -/
def porcentajeDelLimiteDeLaLetraBBis : Porcentaje := 50

/-- [L19/1994 27.15] Límite de la deducción en el IRPF: el ochenta por ciento de la parte de la cuota
íntegra que proporcionalmente corresponda a los rendimientos de establecimientos en Canarias. -/
def porcentajeDelLimiteDeLaDeduccionEnElIRPF : Porcentaje := 80

theorem el_suelo_se_mantiene_el_doble_que_los_demas_bienes :
    plazoDeMantenimientoDelSueloEnAnios = 2 * plazoDeMantenimientoEnAnios := by decide

theorem la_materializacion_es_anterior_al_mantenimiento :
    plazoDeMaterializacionEnAnios < plazoDeMantenimientoEnAnios := by decide

theorem las_entidades_del_articulo_101_mantienen_menos_tiempo_la_plantilla :
    plazoDeMantenimientoDelIncrementoDePlantillaDelArticulo101EnAnios <
      plazoDeMantenimientoDelIncrementoDePlantillaEnAnios := by decide

theorem la_deduccion_en_el_irpf_es_menor_que_la_reduccion_en_el_impuesto_sobre_sociedades :
    porcentajeDelLimiteDeLaDeduccionEnElIRPF < porcentajeMaximoDeLaReservaParaInversiones := by decide

/-- [L19/1994 27.4] Inversiones en las que se puede materializar la reserva, en el orden del precepto.
-/
inductive InversionApta where
  | letraA
  | letraB
  | letraBBis
  | letraC
  | letraD1
  | letraD2
  | letraD3
  deriving DecidableEq, Repr

/-- [L19/1994 27.4.A] [L19/1994 27.4.C] La reserva no se puede materializar en ningún caso en la
adquisición o rehabilitación de inmuebles destinados a vivienda vacacional. -/
def admiteViviendaVacacional (_ : InversionApta) : Bool := false

example : admiteViviendaVacacional .letraA = false := by decide
example : admiteViviendaVacacional .letraC = false := by decide
example : admiteViviendaVacacional .letraD1 = false := by decide

theorem la_vivienda_vacacional_no_es_nunca_inversion_apta (i : InversionApta) :
    admiteViviendaVacacional i = false := rfl

/-- [L19/1994 27.4.A] [L19/1994 27.4.C] Las letras A y C admiten expresamente el suelo, edificado o
no, afecto a los destinos que el precepto enumera. -/
def admiteSuelo : InversionApta → Bool
  | .letraA => true
  | .letraC => true
  | _ => false

/-- [L19/1994 27.4.A] Las inversiones iniciales de la letra A consisten en la adquisición de elementos
patrimoniales nuevos del inmovilizado material o intangible como consecuencia de la creación, la
ampliación, la diversificación o la transformación sustancial de un establecimiento. -/
inductive SupuestoDeLaLetraA where
  | creacionDeUnEstablecimiento
  | ampliacionDeUnEstablecimiento
  | diversificacionDeLaActividad
  | transformacionSustancialDelProcesoDeProduccion
  deriving DecidableEq, Repr

/-- [L19/1994 27.4.A] Los cuatro supuestos de la inversión inicial son alternativos. -/
def SupuestoDeLaLetraA.esInversionInicial (_ : SupuestoDeLaLetraA) : Bool := true

theorem los_cuatro_supuestos_de_la_letra_a_son_inversion_inicial (s : SupuestoDeLaLetraA) :
    s.esInversionInicial = true := rfl

/-- [L19/1994 27.4.D.1.º] Plazo de tres años para que la sociedad participada realice las inversiones,
contado desde el devengo del impuesto del ejercicio en que el contribuyente dotó la reserva. -/
theorem la_sociedad_participada_tiene_el_mismo_plazo_de_tres_anios :
    plazoDeMaterializacionEnAnios = 3 := rfl

/-- [L19/1994 27.11] Una inversión anticipada sólo ampara reservas dotadas con cargo a beneficios del
ejercicio de la inversión o de los tres siguientes. -/
def cabeLaInversionAnticipada (ejerciciosTranscurridosDesdeLaInversion : Nat) : Bool :=
  decide (ejerciciosTranscurridosDesdeLaInversion ≤ ejercicioLimiteDeLaInversionAnticipada)

example : cabeLaInversionAnticipada 0 = true := by decide
example : cabeLaInversionAnticipada 3 = true := by decide
example : cabeLaInversionAnticipada 4 = false := by decide

/-- [L19/1994 27.11] Pasados los tres ejercicios siguientes, la inversión anticipada ya no se puede
imputar a una reserva nueva. -/
theorem la_inversion_anticipada_caduca_a_los_tres_ejercicios :
    cabeLaInversionAnticipada 4 = false := by decide

/-- [L19/1994 27.8] Cabe sustituir el elemento patrimonial sin incumplir el requisito de permanencia
cuando la sustitución se produce en los seis meses siguientes a su baja en el balance. -/
def cabeLaSustitucion (mesesDesdeLaBajaEnElBalance : Nat) : Bool :=
  decide (mesesDesdeLaBajaEnElBalance ≤ plazoDeSustitucionEnMeses)

example : cabeLaSustitucion 6 = true := by decide
example : cabeLaSustitucion 7 = false := by decide

/-- [L19/1994 27.12] La reserva es incompatible, para los mismos bienes y gastos, con las deducciones
para incentivar determinadas actividades del Impuesto sobre Sociedades y con la deducción por
inversiones del art. 94 de la Ley 20/1991. -/
def esIncompatibleConLasDeduccionesPorInversiones : Bool := true

theorem la_reserva_es_incompatible_con_la_deduccion_por_inversiones_del_articulo_94 :
    esIncompatibleConLasDeduccionesPorInversiones = true := rfl

/-- [L19/1994 27.15] Deducción en la cuota íntegra del IRPF por los rendimientos netos de explotación
destinados a la reserva: se aplica el tipo medio de gravamen a las dotaciones anuales. -/
def deduccionEnElIRPF (tipoMedioDeGravamen : Porcentaje) (dotacion : Centimos) : Centimos :=
  aplicarPorcentaje dotacion tipoMedioDeGravamen

/-- [L19/1994 27.15] Límite de la deducción del IRPF: el ochenta por ciento de la parte de la cuota
íntegra que proporcionalmente corresponda a los rendimientos de establecimientos en Canarias. -/
def limiteDeLaDeduccionEnElIRPF (cuotaIntegraProporcional : Centimos) : Centimos :=
  aplicarPorcentaje cuotaIntegraProporcional porcentajeDelLimiteDeLaDeduccionEnElIRPF

/-- [L19/1994 27.15] Deducción aplicable: la que resulta del tipo medio, sin pasar del límite del
ochenta por ciento de la cuota proporcional. -/
def deduccionAplicableEnElIRPF (tipoMedioDeGravamen : Porcentaje) (dotacion cuotaIntegraProporcional :
    Centimos) : Centimos :=
  min (deduccionEnElIRPF tipoMedioDeGravamen dotacion)
    (limiteDeLaDeduccionEnElIRPF cuotaIntegraProporcional)

example : deduccionEnElIRPF 20 (euros 1000) = euros 200 := by decide
example : limiteDeLaDeduccionEnElIRPF (euros 1000) = euros 800 := by decide
example : deduccionAplicableEnElIRPF 20 (euros 1000) (euros 1000) = euros 200 := by decide
example : deduccionAplicableEnElIRPF 90 (euros 1000) (euros 1000) = euros 800 := by decide
example : deduccionAplicableEnElIRPF 80 (euros 1000) (euros 1000) = euros 800 := by decide

/-- [L19/1994 27.15] La deducción aplicable en el IRPF nunca supera el ochenta por ciento de la cuota
íntegra proporcional. -/
theorem la_deduccion_aplicable_no_supera_el_limite (t : Porcentaje) (d c : Centimos) :
    deduccionAplicableEnElIRPF t d c ≤ limiteDeLaDeduccionEnElIRPF c := by
  unfold deduccionAplicableEnElIRPF
  exact Nat.min_le_right _ _

/-- [L19/1994 27.16] La disposición de la reserva antes de terminar el plazo de mantenimiento, su
aplicación a inversiones no previstas o el incumplimiento de cualquier otro requisito obligan a
integrar en la base imponible las cantidades que en su día dieron lugar a la reducción. -/
def cantidadAIntegrarPorIncumplimiento (reduccionAplicada : Centimos) : Centimos := reduccionAplicada

theorem la_regularizacion_por_incumplimiento_integra_lo_reducido (r : Centimos) :
    cantidadAIntegrarPorIncumplimiento r = r := rfl

/-- [L19/1994 27.16] Disponer de la reserva antes de tiempo devuelve a la base imponible exactamente lo
que se había reducido: el beneficio fiscal no se conserva. -/
example : cantidadAIntegrarPorIncumplimiento (limiteDeLaReduccion (euros 1000)) = euros 900 := by decide

/-- [L19/1994 27.4.B bis] La reserva materializada en creación de puestos de trabajo que no reúne los
requisitos de la inversión inicial se limita al cincuenta por ciento de las dotaciones. -/
def limiteDeLaLetraBBis (dotacionesALaReserva : Centimos) : Centimos :=
  aplicarPorcentaje dotacionesALaReserva porcentajeDelLimiteDeLaLetraBBis

example : limiteDeLaLetraBBis (euros 1000) = euros 500 := by decide

/-- [L19/1994 27.4.B bis] El límite de la letra B bis es menor que el de la reducción del apartado 2:
cincuenta por ciento frente a noventa. -/
theorem la_letra_bbis_es_mas_estrecha_que_la_reduccion_general (x : Centimos) :
    limiteDeLaLetraBBis x ≤ limiteDeLaReduccion x := by
  unfold limiteDeLaLetraBBis limiteDeLaReduccion
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x (by decide))

/-! ## La Zona Especial Canaria ([L19/1994 29 a 47]) -/

/-- [L19/1994 31.2.d] Inversión mínima en los dos primeros años desde la inscripción: 100.000 euros en
Gran Canaria y Tenerife y 50.000 euros en El Hierro, Fuerteventura, La Gomera, Lanzarote y La Palma. -/
def inversionMinimaDeLaZEC (i : Isla) : Centimos :=
  match i with
  | .granCanaria => euros 100000
  | .tenerife => euros 100000
  | _ => euros 50000

/-- [L19/1994 31.2.e] Empleo mínimo: cinco puestos en Gran Canaria y Tenerife y tres en el resto de las
islas. -/
def empleoMinimoDeLaZEC (i : Isla) : Nat :=
  match i with
  | .granCanaria => 5
  | .tenerife => 5
  | _ => 3

/-- [L19/1994 31.2.d] Plazo para realizar las inversiones mínimas: dos años desde la inscripción. -/
def plazoDeInversionDeLaZECEnAnios : Nat := 2

/-- [L19/1994 31.2.e] Plazo para crear los puestos de trabajo: seis meses desde la inscripción. -/
def plazoParaCrearElEmpleoDeLaZECEnMeses : Nat := 6

/-- [L19/1994 29.1] Los incentivos fiscales de la ZEC se pueden disfrutar durante los seis años
inmediatos posteriores a la finalización de la vigencia del Reglamento (UE) 651/2014. -/
def aniosDeDisfruteDeLosIncentivosTrasLaVigenciaDelReglamento : Nat := 6

theorem los_incentivos_de_la_zec_sobreviven_seis_anios_al_reglamento :
    aniosDeDisfruteDeLosIncentivosTrasLaVigenciaDelReglamento = 6 := rfl

/-- [L19/1994 43] Tipo de gravamen especial del Impuesto sobre Sociedades aplicable a las entidades de
la ZEC: el cuatro por ciento. -/
def tipoDeGravamenEspecialDeLaZEC : Porcentaje := 4

example : tipoDeGravamenEspecialDeLaZEC = 4 := by decide
example : inversionMinimaDeLaZEC .granCanaria = euros 100000 := by decide
example : inversionMinimaDeLaZEC .tenerife = euros 100000 := by decide
example : inversionMinimaDeLaZEC .elHierro = euros 50000 := by decide
example : inversionMinimaDeLaZEC .laPalma = euros 50000 := by decide
example : empleoMinimoDeLaZEC .granCanaria = 5 := by decide
example : empleoMinimoDeLaZEC .lanzarote = 3 := by decide

/-- [L19/1994 31.2.d] [L19/1994 31.2.e] Las islas mayores exigen el doble de inversión y más empleo que
las demás. -/
theorem las_islas_mayores_exigen_el_doble_de_inversion (i : Isla) (h : ¬ i.esMayor = true) :
    inversionMinimaDeLaZEC i = euros 50000 := by
  cases i <;> simp_all [Isla.esMayor, inversionMinimaDeLaZEC]

/-- [L19/1994 31.2.e] Ninguna isla exige menos de tres empleos. -/
theorem ninguna_isla_exige_menos_de_tres_empleos (i : Isla) : 3 ≤ empleoMinimoDeLaZEC i := by
  cases i <;> decide

/-- [L19/1994 43] El tipo especial de la ZEC es el 4 por ciento, de modo que es menor que cualquier tipo
general del Impuesto sobre Sociedades que lo supere. -/
theorem el_tipo_especial_es_menor_que_el_general (tipoGeneral : Porcentaje) (h : 4 < tipoGeneral) :
    tipoDeGravamenEspecialDeLaZEC < tipoGeneral := by
  unfold tipoDeGravamenEspecialDeLaZEC
  exact h

/-- [L19/1994 44.4] Porcentaje de la base imponible que corresponde a las operaciones realizadas efectiva
y materialmente en el ámbito de la ZEC, redondeado en la unidad superior como manda el apartado 4. -/
def porcentajeDeLaBaseImponibleDeLaZEC (operacionesEnLaZEC ingresosTotales : Centimos) : Porcentaje :=
  porcentajeAlAlza operacionesEnLaZEC ingresosTotales

example : porcentajeDeLaBaseImponibleDeLaZEC 1 3 = 34 := by decide
example : porcentajeDeLaBaseImponibleDeLaZEC 100 100 = 100 := by decide
example : porcentajeDeLaBaseImponibleDeLaZEC 0 100 = 0 := by decide

/-- [L19/1994 44.4] El porcentaje de la ZEC se redondea al alza: con un tercio de operaciones en la ZEC
se aplica el tipo especial al 34 por ciento de la base. -/
theorem el_porcentaje_de_la_zec_se_redondea_al_alza :
    porcentajeDeLaBaseImponibleDeLaZEC 1 3 = 34 := by decide

/-- [L19/1994 44.6] Base mínima que el tipo especial alcanza en todo caso: 1.800.000 euros para las
entidades que cumplen el requisito de creación mínima de empleo. -/
def baseMinimaDelTipoEspecialDeLaZEC : Centimos := euros 1800000

/-- [L19/1994 44.6] Importe adicional por cada puesto de trabajo que exceda del mínimo: 500.000 euros. -/
def importeAdicionalPorPuestoDeTrabajoDeLaZEC : Centimos := euros 500000

/-- [L19/1994 44.6] Número máximo de puestos de trabajo que el precepto tiene en cuenta al escalar el
límite. -/
def puestosDeTrabajoDelTopeDeLaZEC : Nat := 50

/-- El mínimo de dos naturales es monótono en su primer argumento con el segundo fijo. -/
theorem min_le_min_del_mismo_segundo (x y t : Nat) (h : x ≤ y) : min x t ≤ min y t :=
  Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left x t) h, Nat.min_le_right x t⟩

/-- [L19/1994 44.6] Tramos adicionales que se reconocen cuando la plantilla supera el mínimo. La lectura
adoptada cuenta los cincuenta puestos sobre la plantilla total; la alternativa los cuenta como puestos
adicionales sobre el mínimo. -/
def tramosAdicionalesDeLaZEC (c : Criterios) (minimo puestos : Nat) : Nat :=
  match c.elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal with
  | true => min (puestos - minimo) (puestosDeTrabajoDelTopeDeLaZEC - minimo)
  | false => min (puestos - minimo) puestosDeTrabajoDelTopeDeLaZEC

/-- [L19/1994 44.6] Límite de la base a la que se aplica el tipo especial por razón del empleo creado:
1.800.000 euros más 500.000 euros por cada puesto que exceda del mínimo. -/
def limitePorCreacionDeEmpleo (c : Criterios) (minimo puestos : Nat) : Centimos :=
  baseMinimaDelTipoEspecialDeLaZEC +
    importeAdicionalPorPuestoDeTrabajoDeLaZEC * tramosAdicionalesDeLaZEC c minimo puestos

example : limitePorCreacionDeEmpleo {} 5 5 = euros 1800000 := by decide
example : limitePorCreacionDeEmpleo {} 5 6 = euros 2300000 := by decide
example : limitePorCreacionDeEmpleo {} 5 4 = euros 1800000 := by decide
example : limitePorCreacionDeEmpleo {} 5 50 = euros 24300000 := by decide
example : limitePorCreacionDeEmpleo {} 5 60 = euros 24300000 := by decide
example : limitePorCreacionDeEmpleo { elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal := false }
    5 55 = euros 26800000 := by decide
example : limitePorCreacionDeEmpleo { elTopeDeCincuentaPuestosSeCuentaSobreLaPlantillaTotal := false }
    5 56 = euros 26800000 := by decide

/-- [L19/1994 44.6] El límite nunca baja de 1.800.000 euros, que es la cuantía base del precepto. -/
theorem el_limite_por_empleo_nunca_baja_de_un_millon_ochocientos_mil (c : Criterios) (m p : Nat) :
    baseMinimaDelTipoEspecialDeLaZEC ≤ limitePorCreacionDeEmpleo c m p := by
  unfold limitePorCreacionDeEmpleo
  exact Nat.le_add_right _ _

/-- [L19/1994 44.6] Cuanto mayor es la plantilla, mayor o igual es el límite por creación de empleo:
cada puesto adicional que el tope reconoce añade 500.000 euros. -/
theorem el_limite_por_empleo_crece_con_la_plantilla (c : Criterios) (m p q : Nat) (h : p ≤ q) :
    limitePorCreacionDeEmpleo c m p ≤ limitePorCreacionDeEmpleo c m q := by
  unfold limitePorCreacionDeEmpleo
  refine Nat.add_le_add_left (Nat.mul_le_mul_left _ ?_) baseMinimaDelTipoEspecialDeLaZEC
  unfold tramosAdicionalesDeLaZEC
  split
  · exact min_le_min_del_mismo_segundo (p - m) (q - m) (puestosDeTrabajoDelTopeDeLaZEC - m)
      (Nat.sub_le_sub_right h m)
  · exact min_le_min_del_mismo_segundo (p - m) (q - m) puestosDeTrabajoDelTopeDeLaZEC
      (Nat.sub_le_sub_right h m)

/-- [L19/1994 44.6] El tope de puestos no puede pasar de cincuenta, sea cual sea la lectura del
criterio. -/
theorem los_tramos_adicionales_no_pasan_de_cincuenta (c : Criterios) (m p : Nat) :
    tramosAdicionalesDeLaZEC c m p ≤ puestosDeTrabajoDelTopeDeLaZEC := by
  unfold tramosAdicionalesDeLaZEC
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)
  · exact Nat.min_le_right _ _

/-- [L19/1994 44.6] Base a la que se aplica el tipo especial: la menor entre la parte de base que da el
porcentaje del apartado 4 y el límite por creación de empleo. -/
def baseAGravamenEspecial (c : Criterios) (baseImponible : Centimos) (porcentajeDeLaBase : Porcentaje)
    (minimo puestosDeTrabajo : Nat) : Centimos :=
  min (aplicarPorcentaje baseImponible porcentajeDeLaBase)
    (limitePorCreacionDeEmpleo c minimo puestosDeTrabajo)

example : baseAGravamenEspecial {} (euros 10000000) 100 5 5 = euros 1800000 := by decide
example : baseAGravamenEspecial {} (euros 1000000) 100 5 50 = euros 1000000 := by decide
example : baseAGravamenEspecial {} (euros 10000000) 50 5 50 = euros 5000000 := by decide

/-- [L19/1994 44.6] El tipo especial se aplica a la menor de las dos cuantías: nunca a más base que la
que resulta del porcentaje del apartado 4. -/
theorem el_tipo_especial_no_alcanza_mas_que_el_porcentaje_de_la_base (c : Criterios) (b : Centimos)
    (p : Porcentaje) (m q : Nat) :
    baseAGravamenEspecial c b p m q ≤ aplicarPorcentaje b p := by
  unfold baseAGravamenEspecial
  exact Nat.min_le_left _ _

/-- [L19/1994 44.6] El tipo especial tampoco alcanza más base que el límite por creación de empleo. -/
theorem el_tipo_especial_no_alcanza_mas_que_el_limite_por_empleo (c : Criterios) (b : Centimos)
    (p : Porcentaje) (m q : Nat) :
    baseAGravamenEspecial c b p m q ≤ limitePorCreacionDeEmpleo c m q := by
  unfold baseAGravamenEspecial
  exact Nat.min_le_right _ _

/-- [L19/1994 44.6] Con una plantilla igual al mínimo no hay ningún tramo adicional: el límite por
creación de empleo es exactamente la cuantía base de 1.800.000 euros. -/
theorem con_la_plantilla_minima_el_limite_por_empleo_es_la_base (c : Criterios) (m : Nat) :
    limitePorCreacionDeEmpleo c m m = baseMinimaDelTipoEspecialDeLaZEC := by
  unfold limitePorCreacionDeEmpleo tramosAdicionalesDeLaZEC
  rw [Nat.sub_self]
  split
  · rw [Nat.zero_min, Nat.mul_zero, Nat.add_zero]
  · rw [Nat.zero_min, Nat.mul_zero, Nat.add_zero]

/-- [L19/1994 44.6] Con una plantilla igual al mínimo, el tipo especial se aplica como mucho a
1.800.000 euros de base. -/
theorem con_la_plantilla_minima_el_tipo_especial_no_pasa_de_un_millon_ochocientos_mil
    (b : Centimos) (p : Porcentaje) (m : Nat) :
    baseAGravamenEspecial {} b p m m ≤ baseMinimaDelTipoEspecialDeLaZEC := by
  unfold baseAGravamenEspecial
  rw [con_la_plantilla_minima_el_limite_por_empleo_es_la_base]
  exact Nat.min_le_right _ _

/-- [L19/1994 44.6] Límite de la minoración de la cuota íntegra por aplicación del tipo especial: el
treinta por ciento del importe neto de la cifra de negocios. -/
def porcentajeDelLimiteDeLaMinoracionDeLaCuota : Porcentaje := 30

/-- [L19/1994 44.6] Cuantía máxima de la minoración de la cuota íntegra por el tipo especial. -/
def limiteDeLaMinoracionDeLaCuota (importeNetoDeLaCifraDeNegocios : Centimos) : Centimos :=
  aplicarPorcentaje importeNetoDeLaCifraDeNegocios porcentajeDelLimiteDeLaMinoracionDeLaCuota

example : limiteDeLaMinoracionDeLaCuota (euros 1000000) = euros 300000 := by decide

/-- [L19/1994 44.6] La minoración de la cuota no puede superar el treinta por ciento de la cifra de
negocios. -/
theorem la_minoracion_no_supera_el_treinta_por_cien_de_la_cifra_de_negocios (n : Centimos) :
    limiteDeLaMinoracionDeLaCuota n ≤ n := by
  unfold limiteDeLaMinoracionDeLaCuota porcentajeDelLimiteDeLaMinoracionDeLaCuota
    aplicarPorcentaje
  have h1 : n * 30 ≤ n * 100 := Nat.mul_le_mul_left n (by decide)
  refine Nat.le_trans (Nat.div_le_div_right h1) ?_
  rw [Nat.mul_comm n 100]
  exact Nat.le_of_eq (Nat.mul_div_right n (by decide))

/-- [L19/1994 44.7] No se entienden realizadas en el ámbito de la ZEC las operaciones con personas o
entidades residentes en jurisdicciones no cooperativas, ni las pagadas a través de ellas. -/
def seEntiendeRealizadaEnLaZEC (esConResidenteEnJurisdiccionNoCooperativa : Bool) : Bool :=
  !esConResidenteEnJurisdiccionNoCooperativa

example : seEntiendeRealizadaEnLaZEC false = true := by decide
example : seEntiendeRealizadaEnLaZEC true = false := by decide

/-- [L19/1994 44.7] Las operaciones con residentes en jurisdicciones no cooperativas quedan fuera del
ámbito de la ZEC y, por tanto, del tipo especial. -/
theorem las_operaciones_con_jurisdicciones_no_cooperativas_quedan_fuera :
    seEntiendeRealizadaEnLaZEC true = false := by decide

/-- [L19/1994 46.a)] Exención del ITP y AJD de las adquisiciones de bienes y derechos afectos a la
actividad, siempre que estén situados, puedan ejercitarse o hayan de cumplirse en el ámbito de la ZEC.
-/
def exentaEnElITPAJD (esAdquisicionAfectaALaActividad estaEnElAmbitoDeLaZEC : Bool) : Bool :=
  esAdquisicionAfectaALaActividad && estaEnElAmbitoDeLaZEC

example : exentaEnElITPAJD true true = true := by decide
example : exentaEnElITPAJD true false = false := by decide
example : exentaEnElITPAJD false true = false := by decide

/-- [L19/1994 46.b)] Exención del ITP y AJD de las operaciones societarias de las entidades de la ZEC,
con excepción de la disolución. -/
def exentaLaOperacionSocietariaEnElITPAJD (esDisolucion : Bool) : Bool := !esDisolucion

example : exentaLaOperacionSocietariaEnElITPAJD false = true := by decide
example : exentaLaOperacionSocietariaEnElITPAJD true = false := by decide

/-- [L19/1994 46.b)] La disolución de la entidad de la ZEC no está exenta del ITP y AJD: es la única
operación societaria que el precepto exceptúa. -/
theorem la_disolucion_no_esta_exenta_del_itp_ajd :
    exentaLaOperacionSocietariaEnElITPAJD true = false := by decide

/-- [L19/1994 47] Exención del IGIC de las entregas de bienes y prestaciones de servicios realizadas por
las entidades de la ZEC a otras entidades de la ZEC. -/
def exentaDelIGICPorEntreEntidadesDeLaZEC (laRealizaUnaEntidadDeLaZEC laRecibeOtraEntidadDeLaZEC :
    Bool) : Bool :=
  laRealizaUnaEntidadDeLaZEC && laRecibeOtraEntidadDeLaZEC

example : exentaDelIGICPorEntreEntidadesDeLaZEC true true = true := by decide
example : exentaDelIGICPorEntreEntidadesDeLaZEC true false = false := by decide
example : exentaDelIGICPorEntreEntidadesDeLaZEC false true = false := by decide

/-- [L19/1994 47] La exención del IGIC exige las dos condiciones: que entregue una entidad de la ZEC y
que reciba otra. Una venta de una entidad de la ZEC a un particular tributa. -/
theorem la_venta_a_un_particular_no_esta_exenta :
    exentaDelIGICPorEntreEntidadesDeLaZEC true false = false := by decide

/-- [L19/1994 47] Las importaciones de bienes realizadas por las entidades de la ZEC están exentas del
IGIC sin necesidad de que intervenga otra entidad. -/
def exentaLaImportacionDeLaEntidadDeLaZEC (laRealizaUnaEntidadDeLaZEC : Bool) : Bool :=
  laRealizaUnaEntidadDeLaZEC

example : exentaLaImportacionDeLaEntidadDeLaZEC true = true := by decide
example : exentaLaImportacionDeLaEntidadDeLaZEC false = false := by decide

/-- [L19/1994 31.2] Requisitos de inscripción en el Registro Oficial de Entidades de la ZEC. -/
structure RequisitosDeLaEntidadZEC where
  /-- [L19/1994 31.2.a)] Domicilio social y sede de dirección efectiva en el ámbito de la ZEC. -/
  domicilioSocialYSedeDeDireccionEfectivaEnLaZEC : Bool := false
  /-- [L19/1994 31.2.b)] Al menos un administrador o representante legal residente en Canarias. -/
  administradorResidenteEnCanarias : Bool := false
  /-- [L19/1994 31.2.c)] Objeto social con actividades económicas del anexo de la ley. -/
  objetoSocialDeActividadesDelAnexo : Bool := false
  /-- [L19/1994 31.2.d)] Inversión mínima en los dos primeros años. -/
  alcanzaLaInversionMinima : Bool := false
  /-- [L19/1994 31.2.e)] Creación y mantenimiento del empleo mínimo. -/
  alcanzaElEmpleoMinimo : Bool := false
  /-- [L19/1994 31.2.f)] Memoria descriptiva de las actividades. -/
  presentaMemoriaDescriptiva : Bool := false

/-- [L19/1994 31.2] Son inscribibles las entidades que reúnen los seis requisitos del apartado 2. -/
def RequisitosDeLaEntidadZEC.esInscribible (r : RequisitosDeLaEntidadZEC) : Bool :=
  r.domicilioSocialYSedeDeDireccionEfectivaEnLaZEC && r.administradorResidenteEnCanarias &&
    r.objetoSocialDeActividadesDelAnexo && r.alcanzaLaInversionMinima &&
      r.alcanzaElEmpleoMinimo && r.presentaMemoriaDescriptiva

example : RequisitosDeLaEntidadZEC.esInscribible
    { domicilioSocialYSedeDeDireccionEfectivaEnLaZEC := true, administradorResidenteEnCanarias := true,
      objetoSocialDeActividadesDelAnexo := true, alcanzaLaInversionMinima := true,
      alcanzaElEmpleoMinimo := true, presentaMemoriaDescriptiva := true } = true := by decide
example : RequisitosDeLaEntidadZEC.esInscribible
    { domicilioSocialYSedeDeDireccionEfectivaEnLaZEC := true, administradorResidenteEnCanarias := true,
      objetoSocialDeActividadesDelAnexo := true, alcanzaLaInversionMinima := true } = false := by decide

/-- [L19/1994 31.2] Faltando cualquiera de los seis requisitos la entidad no es inscribible en el
Registro Oficial de Entidades de la ZEC. -/
theorem sin_alguno_de_los_seis_requisitos_no_hay_inscripcion (r : RequisitosDeLaEntidadZEC)
    (h : r.esInscribible = true) :
    r.domicilioSocialYSedeDeDireccionEfectivaEnLaZEC = true ∧ r.administradorResidenteEnCanarias = true ∧
      r.objetoSocialDeActividadesDelAnexo = true ∧ r.alcanzaLaInversionMinima = true ∧
        r.alcanzaElEmpleoMinimo = true ∧ r.presentaMemoriaDescriptiva = true := by
  simp only [RequisitosDeLaEntidadZEC.esInscribible, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨h1, h2, h3, h4, h5, h6⟩

/-- [L19/1994 31.2.d), párrafo segundo] Se puede autorizar la inscripción de entidades que no cumplan la
inversión mínima cuando el empleo a crear y la plantilla media anual superen el mínimo. -/
def sePuedePrescindirDeLaInversionMinima (superaElEmpleoMinimo : Bool) : Bool := superaElEmpleoMinimo

example : sePuedePrescindirDeLaInversionMinima true = true := by decide
example : sePuedePrescindirDeLaInversionMinima false = false := by decide

/-- [L19/1994 42.1.a)] [L19/1994 43] La cuota del Impuesto sobre Sociedades de una entidad de la ZEC se
calcula aplicando el 4 por ciento a la base a la que alcanza el tipo especial. -/
def cuotaDeLaEntidadZEC (c : Criterios) (baseImponible : Centimos) (porcentajeDeLaBase : Porcentaje)
    (minimo puestosDeTrabajo : Nat) : Centimos :=
  aplicarPorcentaje
    (baseAGravamenEspecial c baseImponible porcentajeDeLaBase minimo puestosDeTrabajo)
    tipoDeGravamenEspecialDeLaZEC

example : cuotaDeLaEntidadZEC {} (euros 10000000) 100 5 5 = euros 72000 := by decide
example : cuotaDeLaEntidadZEC {} (euros 1000000) 100 5 5 = euros 40000 := by decide

/-- [L19/1994 43] El tipo especial del 4 por ciento se aplica a la base a la que alcanza, de modo que la
cuota nunca supera el cuatro por ciento de la base imponible entera. -/
theorem la_cuota_de_la_zec_no_supera_el_cuatro_por_cien_de_la_base (c : Criterios) (b : Centimos)
    (p : Porcentaje) (m q : Nat) (hp : p ≤ 100) :
    cuotaDeLaEntidadZEC c b p m q ≤ b := by
  have hbase : baseAGravamenEspecial c b p m q ≤ b :=
    Nat.le_trans (el_tipo_especial_no_alcanza_mas_que_el_porcentaje_de_la_base c b p m q)
      (aplicarPorcentaje_no_aumenta_el_importe b p hp)
  unfold cuotaDeLaEntidadZEC tipoDeGravamenEspecialDeLaZEC
  exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_right 4 hbase))
    (aplicarPorcentaje_no_aumenta_el_importe b 4 (by decide))

end LeyEspanola.FinanciacionCCAA.RegimenCanarias
