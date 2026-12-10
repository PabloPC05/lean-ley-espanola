import LeyEspanola.FinanciacionCCAA.Tipos
import LeyEspanola.IVA.HechoImponible
import LeyEspanola.Nucleo.Calendario

/-!
# Ley 8/1991, de 25 de marzo — Impuesto sobre la Producción, los Servicios y la Importación en las
Ciudades de Ceuta y Melilla (IPSI)

Formaliza las reglas comprobables del **Impuesto sobre la Producción, los Servicios y la Importación**
en Ceuta y Melilla sobre el texto consolidado de `fuentes/es/BOE-A-1991-7645.md`: identificador del
BOE `BOE-A-1991-7645`, última actualización de 28/07/2013, con los 25 artículos, el art. 18 bis, tres
disposiciones transitorias, la derogatoria y la final. El título del BOE sigue siendo el original
—«por la que se aprueba el arbitrio sobre la producción y la importación en las ciudades de Ceuta y
Melilla»— porque el art. 68.1 de la Ley 13/1996, de 30 de
diciembre, ordena que las referencias al Arbitrio se entiendan hechas al Impuesto sobre la Producción,
los Servicios y la Importación, y el art. 2 del Real Decreto-ley 14/1996, de 8 de noviembre, que las
hechas a los Ayuntamientos de Ceuta y Melilla se entiendan hechas a las Ciudades. El identificador
`BOE-A-1991-7627`, que a veces se cita como el de esta Ley, corresponde en el catálogo del BOE a la
Orden de 26 de febrero de 1991 que publica una sentencia del Tribunal Superior de Justicia de la
Comunidad Valenciana, ajena a este texto: no es la fuente de este módulo.

Las citas se escriben `[L8/1991 <artículo>.<apartado>]`; el art. 18 bis se cita `[L8/1991 18bis.A]` y
`[L8/1991 18bis.B]`. Los importes van en céntimos de euro (`Centimos`) y los tipos en puntos básicos
(`PuntosBasicos`: 100 % = 10000, de modo que 0,5 % = 50 y 10 % = 1000), como en
`LeyEspanola/FinanciacionCCAA/Tipos.lean`. Las dos cuantías que el texto conserva en pesetas —los
100 millones de pesetas del art. 17.2 y los tipos específicos del tabaco— van en pesetas.

## Lo que se formaliza

* El ámbito territorial de las dos Ciudades ([L8/1991 2]) y la naturaleza del tributo como impuesto
  indirecto de carácter municipal, con las cuatro clases de operación que enuncia el art. 1 —el consumo
  de energía eléctrica no está en su tenor y lo añade el art. 3.d— ([L8/1991 1]).
* El hecho imponible ([L8/1991 3]): la producción o elaboración habitual de bienes muebles corporales
  por empresarios y la importación de esos bienes ([L8/1991 3.a]), con las seis clases de actividad
  productiva, la consideración de las ejecuciones de obra por encargo del dueño y la exclusión de las
  manipulaciones usuales de conservación o presentación comercial; las prestaciones de servicios de
  empresarios o profesionales con la regla de localización del IVA y la salvedad de que sean
  producción de bienes ([L8/1991 3.b]); las entregas de bienes inmuebles, con la construcción y la
  ejecución de obras inmobiliarias como entregas y la incompatibilidad con las transmisiones
  patrimoniales onerosas ([L8/1991 3.c]); y el consumo de energía eléctrica en fase única al facturar
  la distribuidora, que repercute el impuesto sobre el importe total facturado, con la no sujeción de
  la producción y la importación de electricidad ([L8/1991 3.d]).
* El concepto de empresario o profesional por remisión a la Ley del IVA ([L8/1991 4]) y el de
  importación, que no depende de la procedencia, del fin ni de la condición del importador, más la
  autorización para el consumo de bienes en regímenes especiales ([L8/1991 5.1], [L8/1991 5.2]).
* La no sujeción por remisión a los doce supuestos del art. 7 de la Ley del IVA, reutilizando el
  tipo `SupuestoNoSujeto` de `LeyEspanola/IVA/HechoImponible.lean` ([L8/1991 6]).
* Las exenciones: la de las operaciones interiores por remisión a la legislación común del IVA
  ([L8/1991 7]); la de las exportaciones y operaciones asimiladas con sus dos exclusiones —tiendas
  libres de impuestos, ventas a bordo en las travesías con la península o entre las dos Ciudades y
  provisiones de a bordo de labores de tabaco— ([L8/1991 8.1], [L8/1991 8.2]); la de las
  importaciones definitivas —con la asimilación, «en todo caso», de las exenciones que resulten de
  aplicación a las operaciones interiores— y la del régimen de viajeros con su suelo de 90,15 euros
  ([L8/1991 9]); y la de los seis regímenes especiales de importación ([L8/1991 10]).
* El devengo ([L8/1991 11]) y, en la sección de disposiciones, la regla de la transitoria tercera para
  los vehículos, embarcaciones y aeronaves importados antes del 1 de enero de 2013 y pendientes de
  matriculación ([L8/1991 DT3]).
* El sujeto pasivo en las operaciones interiores, con la inversión del sujeto pasivo de la
  [L8/1991 12.2] y la responsabilidad solidaria de la [L8/1991 12.3]; el de las importaciones
  ([L8/1991 13.1], [L8/1991 13.2], [L8/1991 13.3]); y la repercusión por remisión al IVA
  ([L8/1991 14]).
* La base imponible: la de las operaciones interiores y la de las importaciones con la integración
  obligatoria de los gravámenes complementarios ([L8/1991 15.1], [L8/1991 15.2], [L8/1991 16.1],
  [L8/1991 16.2]) y la determinación por estimación directa, objetiva o indirecta con el umbral de los
  100 millones de pesetas y la exclusión de las importaciones ([L8/1991 17.1], [L8/1991 17.2]).
* Los tipos de gravamen: la horquilla del 0,5 al 10 por ciento, la prohibición de distinguir entre
  producción e importación y el tipo vigente en el devengo ([L8/1991 18.1], [L8/1991 18.2],
  [L8/1991 18.3]), regla que el art. 18 bis repite para los dos gravámenes complementarios
  ([L8/1991 18bis.A.3.e], [L8/1991 18bis.B.2]).
* Los dos gravámenes complementarios del art. 18 bis: el de las labores del tabaco con sus tipos
  proporcionales y específicos, sus mínimos, la suspensión en depósitos fiscales con el titular como
  sustituto del contribuyente y las condiciones de autorización de esos depósitos —informe favorable
  de la Ciudad, salidas directas a los expendedores de la Ciudad, sin volumen mínimo y con revocación
  por incumplimiento— ([L8/1991 18bis.A]); y el de los carburantes y combustibles petrolíferos, con
  las unidades fiscales, el tope del tipo del Impuesto sobre Hidrocarburos y la devolución
  ([L8/1991 18bis.B]).
* La cuota ([L8/1991 19]), las deducciones y devoluciones con sus exclusiones, las exigencias que la
  legislación común del IVA impone para deducir y el saldo a favor a 31 de diciembre
  ([L8/1991 20.1], [L8/1991 20.2], [L8/1991 20.3], [L8/1991 20.4]).
* La gestión: las obligaciones de los sujetos pasivos empresarios y no empresarios ([L8/1991 21.1],
  [L8/1991 21.2]), la liquidación y la autoliquidación con el pago previo al despacho o a la entrada
  de las mercancías y el plazo de 90 días ([L8/1991 22.1], [L8/1991 22.2], [L8/1991 22.3]), el régimen
  de infracciones por remisión a la
  Ley General Tributaria y a la Ley del IVA ([L8/1991 23]), la Administración competente
  ([L8/1991 24]) y las Ordenanzas fiscales ([L8/1991 25]), con el contraste de validez de una
  Ordenanza completa.
* Las disposiciones: la pervivencia del arbitrio a la entrada de mercancías hasta la aplicación del
  nuevo y las deudas ya devengadas ([L8/1991 DT1], [L8/1991 DT2]), la derogación ([L8/1991 DD.1],
  [L8/1991 DD.2]) y la entrada en vigor, el plazo de seis meses para las Ordenanzas y la aplicación a
  los treinta días de su publicación ([L8/1991 DF.1], [L8/1991 DF.2]).

## Simplificaciones

* Las remisiones a la legislación del IVA ([L8/1991 3.b], [L8/1991 4], [L8/1991 6], [L8/1991 7],
  [L8/1991 9], [L8/1991 14], [L8/1991 15.1], [L8/1991 16.1], [L8/1991 20.1]) se reciben como dato
  booleano, salvo la lista de los doce supuestos de no sujeción del art. 7 de la Ley del IVA, que se
  reutiliza del módulo del IVA. El modelo no recalcula las exenciones interiores del IVA porque sus
  supuestos son del art. 20 de esa Ley y no de esta.
  Caso: una entrega de un bien mueble en Ceuta que la Ley del IVA declara exenta llega al modelo con
  `exentaEnLaLegislacionComunDelIVA := true` y queda exenta; si el mismo dato viene en `false`, queda
  sujeta y devenga, porque la Ley 8/1991 no crea exenciones propias en operaciones interiores.
  Fuente: L8/1991 art. 7 (BOE-A-1991-7645): «cuando las entregas de los bienes producidos o
  elaborados, las prestaciones de servicios, las entregas de bienes inmuebles o el consumo de energía
  eléctrica tengan reconocida tal exención en la legislación común del Impuesto sobre el Valor
  Añadido».
* Las dos cuantías que el texto conserva en pesetas se manejan en pesetas y no se convierten: los 100
  millones de pesetas del art. 17.2 y los 500 y 300 pesetas por cada 1.000 cigarrillos del art. 18 bis.
  La equivalencia a euro, a la paridad irrevocable de 166,386 pesetas por euro, es 601.012,10 € y
  3,01 € y 1,80 € respectivamente; el módulo no la usa, para no mezclar unidades en una misma cuenta.
  Caso: una base de 601.012,11 € —60.101.211 céntimos, equivalentes a 100.000.000,9 pesetas— supera el
  umbral del art. 17.2 y queda fuera de la estimación objetiva; el modelo lo resuelve con la cifra en
  pesetas.
  Fuente: L8/1991 arts. 17.2 y 18bis.A.3 y la Ley 46/1998, de 17 de diciembre, sobre introducción del
  euro (paridad 1 € = 166,386 pesetas).
* La «manipulación usual en la legislación aduanera» del art. 3.a y la calificación de una actividad
  como «análoga» a las extractivas, agrícolas, ganaderas, forestales, pesqueras o industriales se
  reciben como dato: la Ley se remite a la legislación aduanera y no las define.
  Caso: el envasado de un producto para su venta llega como `esManipulacionUsual... := true` y no es
  producción, aunque lo haga un empresario con carácter habitual; el mismo envasado con el dato en
  `false` sí devenga.
  Fuente: L8/1991 art. 3.a, párrafo segundo: «las destinadas a asegurar la conservación o presentación
  comercial de los bienes, calificadas como manipulaciones usuales en la legislación aduanera».
* Los plazos que el texto deja a la Ordenanza o al reglamento ([L8/1991 21.1], [L8/1991 22.1]) no se
  fijan: se modela la obligación y se recibe el plazo como parámetro. Los dos plazos que la Ley sí
  fija —los 90 días del art. 22.3 y los seis meses del art. DF.2— se cuentan con
  `DentroDeDias` y `Calendario.DentroDeMeses` de `LeyEspanola/Nucleo/`, con el calendario de días
  naturales, que da 180 días por seis meses.
  Caso: unas Ordenanzas aprobadas el día 180 desde la entrada en vigor están en plazo y las aprobadas
  el 181 no; con un calendario de días hábiles el día de vencimiento cambiaría.
  Fuente: L8/1991 art. DF.2 («dentro de los seis meses siguientes») y `LeyEspanola/Nucleo/Calendario.lean`,
  donde el calendario es un parámetro porque qué días son hábiles depende del año.

* Las condiciones que la legislación aduanera de la Unión Europea establece para tener por hecha a
  nombre del importador la declaración o el acto de efectos equivalentes no se reproducen: el modelo
  recibe como dato que la declaración se hizo a nombre de quien considera importador
  ([L8/1991 13.2]).
  Caso: una declaración presentada a nombre de un representante aduanero sin poder bastante llega como
  `laDeclaracionSeHizoANombreDelImportador := false` y esa persona no es el importador; con el dato en
  `true`, sí lo es.
  Fuente: L8/1991 art. 13.2, que remite a «las condiciones establecidas a este respecto en la
  legislación aduanera vigente en la Unión Europea».
* El acuerdo reglamentario que selecciona los sectores o actividades y fija las limitaciones de la
  estimación objetiva no se decide aquí: se modela el umbral de los 100 millones de pesetas y la
  exclusión de las importaciones, suponiendo que la actividad está incluida en el régimen
  ([L8/1991 17.2]).
  Caso: dos talleres de Ceuta con la misma base del año precedente van los dos por estimación objetiva
  en el modelo, aunque el reglamento solo haya incluido el sector de uno de ellos.
  Fuente: L8/1991 art. 17.2, que remite a lo que «reglamentariamente, en los sectores o actividades
  económicas y con las limitaciones que se especifiquen» se acuerde.

* La repercusión se modela con el único dato que la remisión del art. 14 hace comprobable: la cuota se
  consigna separadamente en la factura y se repercute íntegra; sin esa consignación el modelo no
  repercute nada, en vez de reproducir las demás consecuencias —la pérdida del derecho a repercutir al
  año, entre otras—, que no se formalizan aquí.
  Caso: una factura con la cuota del IPSI separada repercute los 50 euros devengados; sin la cuota
  separada el modelo repercute 0.
  Fuente: L8/1991 art. 14 (remisión a la normativa del IVA), LIVA arts. 88.Dos (cuota separada) y
  88.Cuatro (pérdida del derecho transcurrido un año).
* [L8/1991 18bis.A.5] De las condiciones de la autorización del depósito fiscal de labores del tabaco
  quedan fuera, y se reciben como datos, las cuatro siguientes. La entrega directa a los expendedores
  de la Red de Expendedurías de Tabaco y Timbre de la respectiva Ciudad se recoge en un solo dato
  booleano, que no comprueba la documentación de cada salida ni la pertenencia del destinatario a la
  Red. La no exigencia del volumen mínimo de salidas se escribe como constante y no se contrasta con el
  volumen que la normativa del Impuesto sobre las Labores del Tabaco exige para autorizar sus depósitos
  fiscales —normativa que el módulo no reproduce—, como tampoco se contrastan las demás condiciones de
  esa normativa, a las que el precepto se remite. La revocación de la autorización se modela como lo
  que el texto dice —el incumplimiento «podrá dar lugar» a ella—, sin el procedimiento ni los efectos
  de la revocación. Y el control del depósito por los servicios del Departamento de Aduanas e Impuestos
  Especiales «en colaboración con los servicios fiscales de las respectivas ciudades» solo consta como
  Administración interviniente: el modelo no reparte funciones entre las dos ni modela la colaboración.
  Caso: un depósito cuyas salidas son entregas directas a expendedores de la Ciudad que no pertenecen a
  la Red de Expendedurías de Tabaco y Timbre llega al modelo con
  `todasLasSalidasSonEntregasDirectasALosExpendedoresDeLaCiudad := true`, de modo que su autorización
  resulta conforme y no concurre causa de revocación; con el dato en `false`, la autorización es
  disconforme y la revocación, posible.
  Fuente: L8/1991 art. 18bis.A.5, párrafos segundo a sexto (BOE-A-1991-7645), y Ley 38/1992
  (BOE-A-1992-28741), que regula el régimen suspensivo y los depósitos fiscales a que el precepto
  remite.
* [L8/1991 18bis.B.2] El tope del gravamen de los carburantes se contrasta producto a producto y sin
  separar usos: el precepto limita los tipos a los del Impuesto sobre Hidrocarburos «al mismo producto
  y, en su caso, por el mismo uso», y el modelo recibe un solo tipo por producto, de modo que la
  dimensión del uso —la que el inciso «en su caso» hace depender de la normativa del impuesto
  especial— no se comprueba. La Ley 8/1991 no enumera los usos; los delimita la Ley 38/1992 con sus
  epígrafes, y el módulo no los reproduce.
  Caso: con el Impuesto sobre Hidrocarburos a 379 euros por 1.000 litros para el gasóleo de uso general
  (epígrafe 1.3) y a 96,71 euros para el bonificado (epígrafe 1.4), un gravamen complementario de 100
  euros por 1.000 litros de gasóleo respeta el tope en el contraste del modelo contra el primero de esos
  tipos y lo excede frente al segundo: el modelo no distingue el uso y da el tope por respetado.
  Fuente: L8/1991 art. 18bis.B.2 (BOE-A-1991-7645) y Ley 38/1992, art. 50.1, tarifa 1.ª, epígrafes 1.3
  y 1.4 (BOE-A-1992-28741), que fijan esos dos tipos para el mismo producto según su uso.

## Interpretaciones

* [L8/1991 3.c, párrafo 3] La Ley no dice cuál de los dos tributos cede cuando un acto del tráfico
  inmobiliario puede caer en el IPSI y en las transmisiones patrimoniales onerosas: se remite a «las
  normas de la legislación común». La bifurcación queda en
  `Criterios.resuelveLaIncompatibilidadAFavorDelIPSI`, con la lectura del IVA —la operación sujeta al
  impuesto indirecto queda fuera del impuesto sobre transmisiones— adoptada por defecto.
  Caso: la segunda transmisión de una vivienda en Melilla por un empresario: con la lectura adoptada
  tributa por el IPSI y no por transmisiones patrimoniales; con la contraria, al revés, y en ningún
  caso por los dos.
  Fuente: L8/1991 art. 3.c, párrafo 3, y LIVA art. 4.Cuatro (BOE-A-1992-28740): «Las operaciones
  sujetas a este impuesto no estarán sujetas al concepto "transmisiones patrimoniales onerosas" del
  Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados», con la excepción de las
  entregas de inmuebles cuando estén exentas.
* [L8/1991 5.2] y [L8/1991 10] El art. 5.2 considera importación la «autorización para el consumo»
  de bienes que están en un régimen especial, y el art. 10 exime las importaciones realizadas «al
  amparo» de esos regímenes. El texto no dice si la autorización para el consumo sigue amparada por la
  exención; la bifurcación queda en
  `Criterios.laAutorizacionParaElConsumoDejaDeEstarAlAmparoDelRegimen`, con la lectura de que la
  exención se agota al salir del régimen, adoptada por defecto.
  Caso: un bien importado en depósito y luego autorizado para el consumo: con la lectura adoptada
  devenga el IPSI al autorizarse; con la contraria, no devenga nunca.
  Fuente: L8/1991 arts. 5.2 y 10, que hablan de la importación «al amparo» de los regímenes, y la
  misma lógica del art. 18bis.A.5, que aplaza el devengo del gravamen complementario «hasta, en su
  caso, su salida» del depósito.
* [L8/1991 17.2] La Ley excluye la estimación objetiva «cuando el importe de la base imponible en el
  año precedente supere los 100 millones de pesetas», y no dice qué ocurre en el primer año de
  actividad, en el que no hay base del año precedente. La bifurcación queda en
  `Criterios.sinBaseDelAnioPrecedenteSeAdmiteLaObjetiva`, con la lectura de que se admite —no hay base
  que supere el umbral— adoptada por defecto.
  Caso: un empresario que abre un taller en Ceuta en 2026: con la lectura adoptada puede acogerse a la
  estimación objetiva desde el primer año; con la contraria, no hasta 2027.
  Fuente: L8/1991 art. 17.2, cuyo tenor condiciona la exclusión a que la base del año precedente
  «supere» el umbral, y el silencio del precepto sobre el primer año.

## No formalizado

* El preámbulo (apartados I y II) no formalizado: es una exposición de motivos —la sustitución del
  «Aforo», la adaptación al Protocolo número 2 del Tratado de Adhesión y la finalidad recaudatoria—
  sin regla comprobable.
* [L8/1991 2] no formalizado en parte: el ámbito territorial de las dos Ciudades se modela; la cláusula
  «sin perjuicio de los Tratados y Convenios Internacionales» no determina por sí sola qué tratado ni
  qué convenio prevalece ni en qué materia, y el módulo no la resuelve.
* [L8/1991 24] no formalizado en parte: la competencia de los Ayuntamientos de Ceuta y Melilla para la
  gestión, liquidación, recaudación, inspección y revisión (párrafo primero) se modela; el ejercicio de
  esas funciones «se ajustará a lo previsto en los artículos 10 a 14» de la Ley 39/1988 (párrafo
  segundo), que este módulo no formaliza, y el convenio de colaboración del párrafo tercero es
  potestativo y de contenido abierto.
* [L8/1991 23] no formalizado en parte: el modelo fija qué norma rige con carácter general y cuál con
  carácter especial, pero el catálogo de infracciones y sanciones es el de la Ley 58/2003 y el de la
  Ley 37/1992 y no se reproduce aquí.
-/

namespace LeyEspanola.FinanciacionCCAA.IPSICeutaYMelilla

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 3.c, párrafo 3: cuando un acto del tráfico inmobiliario cae a la vez en el IPSI y en el
  impuesto sobre transmisiones patrimoniales onerosas, la Ley se remite a «las normas de la legislación
  común». `true` = la operación sujeta al IPSI queda fuera del impuesto sobre transmisiones, que es la
  lectura del art. 4.Cuatro de la Ley del IVA (adoptada por defecto); `false` = cede el IPSI.
  Caso: la segunda transmisión de una vivienda en Melilla por un empresario tributa por el IPSI con
  `true` y por transmisiones patrimoniales con `false`, pero nunca por los dos.
  Fuente: L8/1991 art. 3.c, párrafo 3, y LIVA art. 4.Cuatro (BOE-A-1992-28740), que excluye del
  concepto «transmisiones patrimoniales onerosas» las operaciones sujetas al IVA y deja fuera de la
  exclusión las entregas de inmuebles exentas. -/
  resuelveLaIncompatibilidadAFavorDelIPSI : Bool := true
  /-- Art. 5.2 y art. 10: `true` = la autorización para el consumo de bienes que están en un régimen
  especial deja de estar «al amparo» del régimen y la importación devenga (adoptado por defecto);
  `false` = la exención del art. 10 alcanza también a la autorización para el consumo.
  Caso: un bien importado en depósito y autorizado después para el consumo devenga el IPSI con `true`
  y no devenga nunca con `false`.
  Fuente: L8/1991 arts. 5.2 y 10, y la misma lógica del art. 18bis.A.5, que aplaza el devengo «hasta,
  en su caso, su salida» del depósito. -/
  laAutorizacionParaElConsumoDejaDeEstarAlAmparoDelRegimen : Bool := true
  /-- Art. 17.2: `true` = en el primer año de actividad, sin base del año precedente, no hay base que
  supere el umbral de los 100 millones de pesetas y se admite la estimación objetiva (adoptado por
  defecto); `false` = se exige base del año precedente y no se admite hasta el segundo año.
  Caso: un taller que abre en Ceuta en 2026 puede acogerse a la estimación objetiva ese mismo año con
  `true` y solo desde 2027 con `false`.
  Fuente: L8/1991 art. 17.2, que condiciona la exclusión a que la base del año precedente «supere» el
  umbral y no dice nada del primer año. -/
  sinBaseDelAnioPrecedenteSeAdmiteLaObjetiva : Bool := true
  deriving Repr, DecidableEq

/-! ## Importes y unidades -/

/-- Peseta. El texto conserva en pesetas el umbral de los 100 millones del art. 17.2 y los tipos
específicos del tabaco del art. 18bis.A.3 y A.4; se manejan en su unidad para no mezclarlas con los
céntimos de euro, y la equivalencia a euro queda en el docstring del módulo. -/
abbrev Pesetas := Nat

/-- Los dos tipos específicos del art. 18bis.A se expresan por cada mil cigarrillos. -/
def CigarrillosPorUnidadDeTipo : Nat := 1000

/-! ## Ámbito y naturaleza (arts. 1 y 2) -/

/-- [L8/1991 2] Las dos Ciudades en cuyo ámbito territorial se aplica la Ley. -/
inductive Ciudad where
  | ceuta
  | melilla
  deriving Repr, DecidableEq

/-- [L8/1991 2] Las dos Ciudades del ámbito territorial. -/
def ciudades : List Ciudad := [.ceuta, .melilla]

/-- [L8/1991 2] ¿Está la Ciudad en el ámbito territorial de la Ley? -/
def Ciudad.enElAmbitoTerritorial (c : Ciudad) : Bool :=
  decide (c ∈ ciudades)

theorem las_dos_ciudades_estan_en_el_ambito (c : Ciudad) : c.enElAmbitoTerritorial = true := by
  cases c <;> decide

/-- [L8/1991 2] La Ley no se aplica fuera de las dos Ciudades: el modelo solo tiene esas dos. -/
theorem no_hay_una_tercera_ciudad_en_el_ambito : ciudades.length = 2 := by decide

/-- [L8/1991 1] Clase del tributo según el art. 1: indirecto y de carácter municipal. -/
inductive ClaseDeTributo where
  | impuestoIndirectoMunicipal
  | impuestoDirectoEstatal
  deriving Repr, DecidableEq

/-- [L8/1991 1] El IPSI es un impuesto indirecto de carácter municipal. -/
def naturalezaDelIPSI : ClaseDeTributo := .impuestoIndirectoMunicipal

/-- [L8/1991 1] El IPSI no es un impuesto directo del Estado: grava el consumo y su producto es de las
Ciudades, que son quienes lo gestionan ([L8/1991 24]). -/
theorem el_ipsi_no_es_un_impuesto_directo : naturalezaDelIPSI ≠ .impuestoDirectoEstatal := by decide

/-- [L8/1991 1] [L8/1991 3] Las cinco clases de operación que grava el impuesto: las cuatro que
enumera el art. 1 y la del art. 3.d. -/
inductive ClaseDeOperacion where
  | produccionOElaboracion
  | prestacionDeServicios
  | entregaDeBienInmueble
  | importacionDeBienes
  | consumoDeEnergiaElectrica
  deriving Repr, DecidableEq

/-- [L8/1991 1] [L8/1991 3.d] Las cinco clases, en el orden de los arts. 1 y 3. -/
def clasesDeOperacion : List ClaseDeOperacion :=
  [.produccionOElaboracion, .prestacionDeServicios, .entregaDeBienInmueble, .importacionDeBienes,
   .consumoDeEnergiaElectrica]

/-- [L8/1991 1] Las cuatro clases que enuncia el art. 1: la producción, elaboración e importación de
toda clase de bienes muebles corporales, las prestaciones de servicios y las entregas de bienes
inmuebles situados en las Ciudades. El consumo de energía eléctrica no figura en su tenor; lo añade el
art. 3.d. -/
def clasesDelArticulo1 : List ClaseDeOperacion :=
  [.produccionOElaboracion, .prestacionDeServicios, .entregaDeBienInmueble, .importacionDeBienes]

/-- [L8/1991 1] Toda clase que enuncia el art. 1 es una de las que grava el impuesto. -/
theorem las_clases_del_articulo_1_estan_entre_las_gravadas (cl : ClaseDeOperacion) :
    cl ∈ clasesDelArticulo1 → cl ∈ clasesDeOperacion := by
  cases cl <;> decide

/-- [L8/1991 1] El art. 1 no menciona el consumo de energía eléctrica: solo enuncia la producción,
elaboración e importación de bienes muebles corporales, las prestaciones de servicios y las entregas de
bienes inmuebles. -/
theorem el_articulo_1_no_menciona_el_consumo_de_electricidad :
    ¬ (.consumoDeEnergiaElectrica ∈ clasesDelArticulo1) := by decide

/-- [L8/1991 3.d] La quinta clase la añade el art. 3.d, que grava el consumo de energía eléctrica en
fase única y excluye del impuesto su producción y su importación. -/
theorem la_quinta_clase_la_anade_el_articulo_3_d :
    .consumoDeEnergiaElectrica ∈ clasesDeOperacion ∧
      ¬ (.consumoDeEnergiaElectrica ∈ clasesDelArticulo1) := by
  decide

/-! ## Hecho imponible (art. 3) -/

/-- [L8/1991 3.a] Clases de actividad que el precepto considera de producción: extractivas,
agrícolas, ganaderas, forestales, pesqueras, industriales y otras análogas. -/
inductive ActividadProductiva where
  | extractiva
  | agricola
  | ganadera
  | forestal
  | pesquera
  | industrial
  | analoga
  deriving Repr, DecidableEq

/-- [L8/1991 3.a] Las siete clases de actividad productiva, en el orden del precepto. -/
def actividadesProductivas : List ActividadProductiva :=
  [.extractiva, .agricola, .ganadera, .forestal, .pesquera, .industrial, .analoga]

/-- [L8/1991 3.a] Toda actividad de la enumeración se considera de producción; la calificación de una
actividad concreta como «análoga» a las otras seis es el dato que el modelo recibe. -/
def ActividadProductiva.esProduccion (_a : ActividadProductiva) : Bool := true

theorem las_siete_actividades_son_produccion (a : ActividadProductiva) : a.esProduccion = true := by
  cases a <;> rfl

/-- [L8/1991 3.a] Las siete clases de la enumeración —las seis del precepto y las «otras análogas»— son
todas de producción. -/
theorem las_siete_clases_de_la_enumeracion_son_produccion :
    actividadesProductivas.map ActividadProductiva.esProduccion = List.replicate 7 true := by decide

/-- [L8/1991 3] Datos de una operación a efectos del hecho imponible. -/
structure Operacion where
  /-- [L8/1991 3] Clase de operación. -/
  clase : ClaseDeOperacion := .produccionOElaboracion
  /-- [L8/1991 3.a] [L8/1991 3.b] [L8/1991 3.c] La realiza un empresario o profesional en el
  desarrollo de su actividad. -/
  realizadaPorEmpresarioOProfesional : Bool := true
  /-- [L8/1991 3.a] La producción o elaboración se realiza con carácter habitual. -/
  conCaracterHabitual : Bool := true
  /-- [L8/1991 3.a] La actividad es una de las que el precepto considera de producción. -/
  laActividadEsDeProduccion : Bool := true
  /-- [L8/1991 3.a, párrafo 2] La operación se destina a asegurar la conservación o presentación
  comercial de los bienes y es manipulación usual en la legislación aduanera. -/
  esManipulacionUsualDeConservacionOPresentacion : Bool := false
  /-- [L8/1991 3.a, párrafo 2] La operación es una ejecución de obra que tiene por objeto la
  construcción o ensamblaje de un bien mueble corporal por el empresario, previo encargo del dueño. -/
  esEjecucionDeObraDeBienMueblePorEncargoDelDuenio : Bool := false
  /-- [L8/1991 3.a] Los bienes están en el ámbito territorial de las Ciudades. -/
  enElAmbitoTerritorial : Bool := true
  /-- [L8/1991 3.b] La prestación de servicios se entiende localizada en Ceuta o Melilla al aplicar a
  estos territorios las reglas del IVA para el territorio peninsular o las Islas Baleares. -/
  servicioLocalizadoEnCeutaOMelilla : Bool := true
  /-- [L8/1991 3.b] La operación se considera producción o elaboración de bienes en los términos de la
  letra a). -/
  seConsideraProduccionOElaboracionDeBienes : Bool := false
  /-- [L8/1991 3.c] El bien inmueble radica en el ámbito territorial de las Ciudades. -/
  elInmuebleRadicaEnElAmbitoTerritorial : Bool := true
  /-- [L8/1991 3.c, párrafo 3] El acto del tráfico inmobiliario tributa además por el impuesto sobre
  transmisiones patrimoniales onerosas. -/
  tributaPorTransmisionesPatrimonialesOnerosas : Bool := false
  /-- [L8/1991 3.c, párrafo 2] El acto es construcción, ejecución de obra inmobiliaria o transmisión
  de un bien inmueble. -/
  esConstruccionEjecucionDeObraOTransmisionDeInmueble : Bool := false
  /-- [L8/1991 3.d] La energía eléctrica se factura al usuario por la empresa distribuidora. -/
  facturadaAlUsuarioPorLaEmpresaDistribuidora : Bool := false
  /-- [L8/1991 3.d] Los bienes son energía eléctrica. -/
  esEnergiaElectrica : Bool := false
  /-- [L8/1991 6] Concurre alguno de los supuestos de no sujeción del art. 7 de la Ley del IVA. -/
  concurreSupuestoDeNoSujecionDelArticulo7DeLaLeyDelIVA : Bool := false
  deriving Repr, DecidableEq

/-- [L8/1991 3.a, párrafo 2] ¿Tiene la operación la consideración de producción o elaboración? Lo son
las actividades de la enumeración y las ejecuciones de obra de bienes muebles por encargo del dueño;
no lo son las manipulaciones usuales de conservación o presentación comercial. -/
def esProduccionOElaboracion (o : Operacion) : Bool :=
  (o.laActividadEsDeProduccion || o.esEjecucionDeObraDeBienMueblePorEncargoDelDuenio) &&
    !o.esManipulacionUsualDeConservacionOPresentacion

/-- [L8/1991 3.c, párrafo 2] ¿Es el acto una entrega de bien inmueble? Lo son la construcción, la
ejecución de obras inmobiliarias y la transmisión de dichos bienes. -/
def esEntregaDeBienInmueble (o : Operacion) : Bool :=
  o.esConstruccionEjecucionDeObraOTransmisionDeInmueble

/-- [L8/1991 3] ¿Constituye la operación el hecho imponible del impuesto? La no sujeción del art. 6
gana a cualquier clase de operación; en las demás, cada letra del art. 3 impone sus requisitos. -/
def sujeta (c : Criterios) (o : Operacion) : Bool :=
  if o.concurreSupuestoDeNoSujecionDelArticulo7DeLaLeyDelIVA then
    false
  else
    match o.clase with
    | .produccionOElaboracion =>
        o.enElAmbitoTerritorial && o.realizadaPorEmpresarioOProfesional && o.conCaracterHabitual &&
          esProduccionOElaboracion o && !o.esEnergiaElectrica
    | .importacionDeBienes =>
        o.enElAmbitoTerritorial && !o.esEnergiaElectrica
    | .prestacionDeServicios =>
        o.realizadaPorEmpresarioOProfesional && o.servicioLocalizadoEnCeutaOMelilla &&
          !o.seConsideraProduccionOElaboracionDeBienes
    | .entregaDeBienInmueble =>
        o.realizadaPorEmpresarioOProfesional && esEntregaDeBienInmueble o &&
          o.elInmuebleRadicaEnElAmbitoTerritorial &&
          (!o.tributaPorTransmisionesPatrimonialesOnerosas ||
            c.resuelveLaIncompatibilidadAFavorDelIPSI)
    | .consumoDeEnergiaElectrica => o.facturadaAlUsuarioPorLaEmpresaDistribuidora

/-- [L8/1991 3] La operación está sujeta al impuesto. -/
def Sujeta (c : Criterios) (o : Operacion) : Prop :=
  sujeta c o = true

instance (c : Criterios) (o : Operacion) : Decidable (Sujeta c o) := by
  unfold Sujeta
  infer_instance

example : Sujeta {} {} := by decide

example : sujeta {} {} = true := by decide

/-- [L8/1991 3.a] La producción habitual de un empresario está sujeta. -/
theorem la_produccion_habitual_esta_sujeta : Sujeta {} {} := by decide

/-- [L8/1991 3.a] La producción sin carácter habitual no está sujeta: el precepto exige la habitualidad.
-/
theorem la_produccion_sin_caracter_habitual_no_esta_sujeta :
    ¬ Sujeta {} { conCaracterHabitual := false } := by decide

/-- [L8/1991 3.a] La producción sin empresario no está sujeta. -/
theorem la_produccion_no_realizada_por_empresario_no_esta_sujeta :
    ¬ Sujeta {} { realizadaPorEmpresarioOProfesional := false } := by decide

/-- [L8/1991 3.a] La producción fuera del ámbito territorial no está sujeta. -/
theorem la_produccion_fuera_del_ambito_no_esta_sujeta :
    ¬ Sujeta {} { enElAmbitoTerritorial := false } := by decide

/-- [L8/1991 3.a, párrafo 2] La manipulación usual de conservación o presentación comercial no es
producción aunque la realice un empresario con carácter habitual. -/
theorem la_manipulacion_usual_no_es_produccion :
    ¬ Sujeta {} { esManipulacionUsualDeConservacionOPresentacion := true } := by decide

/-- [L8/1991 3.a, párrafo 2] La ejecución de obra de un bien mueble por encargo del dueño tiene la
consideración de producción aunque el empresario no realice ninguna de las actividades enumeradas. -/
theorem la_ejecucion_de_obra_de_bien_mueble_es_produccion :
    Sujeta {} { laActividadEsDeProduccion := false,
                esEjecucionDeObraDeBienMueblePorEncargoDelDuenio := true } := by decide

/-- [L8/1991 3.a] Una actividad que no es de producción ni ejecución de obra de bien mueble no está
sujeta por la letra a). -/
theorem la_actividad_que_no_es_de_produccion_no_esta_sujeta :
    ¬ Sujeta {} { laActividadEsDeProduccion := false } := by decide

/-- [L8/1991 3.b] La prestación de servicios de un empresario localizada en Ceuta o Melilla está sujeta.
-/
theorem la_prestacion_de_servicios_localizada_esta_sujeta :
    Sujeta {} { clase := .prestacionDeServicios } := by decide

/-- [L8/1991 3.b] La prestación de servicios no localizada en Ceuta o Melilla no está sujeta. -/
theorem el_servicio_no_localizado_no_esta_sujeto :
    ¬ Sujeta {} { clase := .prestacionDeServicios, servicioLocalizadoEnCeutaOMelilla := false } := by
  decide

/-- [L8/1991 3.b] La operación que se considera producción o elaboración de bienes no tributa como
prestación de servicios: se rige por la letra a). -/
theorem la_prestacion_que_es_produccion_de_bienes_no_tributa_como_servicio :
    ¬ Sujeta {} { clase := .prestacionDeServicios,
                  seConsideraProduccionOElaboracionDeBienes := true } := by decide

/-- [L8/1991 3.c] La entrega de un inmueble situado en el ámbito por un empresario está sujeta. -/
theorem la_entrega_de_inmueble_situado_en_el_ambito_esta_sujeta :
    Sujeta {} { clase := .entregaDeBienInmueble,
                esConstruccionEjecucionDeObraOTransmisionDeInmueble := true } := by decide

/-- [L8/1991 3.c] La entrega de un inmueble que radica fuera del ámbito no está sujeta. -/
theorem la_entrega_de_inmueble_fuera_del_ambito_no_esta_sujeta :
    ¬ Sujeta {} { clase := .entregaDeBienInmueble,
                  elInmuebleRadicaEnElAmbitoTerritorial := false } := by decide

/-- [L8/1991 3.c, párrafo 2] La construcción, la ejecución de obra inmobiliaria y la transmisión de un
inmueble son, las tres, entregas de bienes inmuebles. -/
theorem la_construccion_y_la_transmision_son_entregas_de_inmueble :
    esEntregaDeBienInmueble { esConstruccionEjecucionDeObraOTransmisionDeInmueble := true } = true ∧
      esEntregaDeBienInmueble { esConstruccionEjecucionDeObraOTransmisionDeInmueble := false } =
        false := by decide

/-- [L8/1991 3.c, párrafo 2] Un acto del tráfico inmobiliario que no sea construcción, ejecución de obra
inmobiliaria ni transmisión del inmueble no se considera entrega de bien inmueble a estos efectos. -/
theorem el_acto_que_no_es_construccion_ejecucion_ni_transmision_no_es_entrega :
    ¬ Sujeta {} { clase := .entregaDeBienInmueble } := by decide

/-- [L8/1991 3.d] La producción y la importación de energía eléctrica no están sujetas: solo se grava
el consumo, en fase única, cuando la distribuidora lo factura al usuario. -/
theorem la_produccion_y_la_importacion_de_electricidad_no_estan_sujetas :
    ¬ Sujeta {} { esEnergiaElectrica := true } ∧
      ¬ Sujeta {} { clase := .importacionDeBienes, esEnergiaElectrica := true } := by decide

/-- [L8/1991 3.d] El consumo de energía eléctrica facturado por la distribuidora al usuario está sujeto.
-/
theorem el_consumo_de_electricidad_facturado_esta_sujeto :
    Sujeta {} { clase := .consumoDeEnergiaElectrica,
                facturadaAlUsuarioPorLaEmpresaDistribuidora := true } := by decide

/-- [L8/1991 3.d] El consumo de energía eléctrica que la distribuidora no factura al usuario no está
sujeto: el precepto grava la facturación. -/
theorem el_consumo_no_facturado_no_esta_sujeto :
    ¬ Sujeta {} { clase := .consumoDeEnergiaElectrica } := by decide

/-- [L8/1991 3.d] Importe que soporta el usuario del consumo de energía eléctrica: el total facturado por
la distribuidora más el impuesto repercutido sobre ese mismo total. -/
def importeQueSoportaElUsuarioDeLaElectricidad (importeTotalFacturado : Centimos)
    (tipo : PuntosBasicos) : Centimos :=
  importeTotalFacturado + aplicarPuntosBasicos importeTotalFacturado tipo

/-- [L8/1991 3.d] La distribuidora repercute el impuesto sobre el importe total facturado y lo suma a
él: 1.000 euros de consumo a un tipo del 5 por 100 se facturan por 1.050 euros. -/
theorem el_impuesto_de_la_electricidad_se_repercute_sobre_el_total_facturado :
    importeQueSoportaElUsuarioDeLaElectricidad (euros 1000) 500 = euros 1050 := by decide

/-- [L8/1991 6] La no sujeción por el art. 7 de la Ley del IVA gana a cualquier clase de operación. -/
theorem la_no_sujecion_del_articulo_6_gana_a_cualquier_clase (c : Criterios)
    (o : Operacion) (h : o.concurreSupuestoDeNoSujecionDelArticulo7DeLaLeyDelIVA = true) :
    sujeta c o = false := by
  simp [sujeta, h]

/-! ## Conceptos de empresario y de importación (arts. 4 y 5) -/

/-- [L8/1991 4] Tienen la condición de empresarios o profesionales las personas o entidades
consideradas como tales a efectos del IVA por su Ley reguladora. -/
def esEmpresarioOProfesional (loConsideraAsiLaLeyDelIVA : Bool) : Bool :=
  loConsideraAsiLaLeyDelIVA

/-- [L8/1991 4] Quien no es empresario a efectos del IVA tampoco lo es a efectos del IPSI. -/
theorem quien_no_es_empresario_en_el_iva_no_lo_es_en_el_ipsi :
    esEmpresarioOProfesional false = false := by decide

/-- [L8/1991 5] Datos de una importación. -/
structure DatosDeImportacion where
  /-- [L8/1991 5.1] Los bienes entran en el ámbito territorial de las Ciudades. -/
  entraEnElAmbitoTerritorial : Bool := true
  /-- [L8/1991 5.1] Los bienes proceden del territorio peninsular o de las Islas Baleares. -/
  procedeDelTerritorioPeninsular : Bool := true
  /-- [L8/1991 5.1] Los bienes se destinan a la reventa. -/
  seDestinaALaReventa : Bool := true
  /-- [L8/1991 5.1] El importador actúa como empresario. -/
  elImportadorEsEmpresario : Bool := true
  /-- [L8/1991 5.2] Se autoriza el consumo de bienes que están en uno de los regímenes especiales del
  art. 10. -/
  esAutorizacionParaElConsumoDeBienesEnRegimenEspecial : Bool := false
  /-- [L8/1991 5.2] [L8/1991 10] Los bienes están al amparo de uno de los regímenes especiales. -/
  alAmparoDeUnRegimenEspecialDelArticulo10 : Bool := false
  /-- [L8/1991 9] La importación definitiva está exenta en los mismos términos que en la legislación
  común del IVA. -/
  exentaEnLaLegislacionComunDelIVA : Bool := false
  /-- [L8/1991 9] La operación interior equivalente está exenta: el precepto manda asimilar a esta
  exención, «en todo caso», las que resulten de aplicación a las operaciones interiores. -/
  laOperacionInteriorEstaExenta : Bool := false
  /-- [L8/1991 3.d] Los bienes son energía eléctrica, cuya importación no se somete al impuesto. -/
  esEnergiaElectrica : Bool := false
  deriving Repr, DecidableEq

/-- [L8/1991 5.1] ¿Es importación? Lo es la entrada de los bienes en el ámbito territorial cualquiera
que sea su procedencia, el fin a que se destinen o la condición del importador. -/
def DatosDeImportacion.entra (d : DatosDeImportacion) : Bool :=
  d.entraEnElAmbitoTerritorial

/-- [L8/1991 5.1] [L8/1991 5.2] ¿Es importación a efectos del impuesto? La entrada en el ámbito y,
además, la autorización para el consumo de bienes que están en un régimen especial. -/
def esImportacion (d : DatosDeImportacion) : Bool :=
  d.entraEnElAmbitoTerritorial || d.esAutorizacionParaElConsumoDeBienesEnRegimenEspecial

/-- [L8/1991 5.1] La procedencia de los bienes no altera la calificación de la importación. -/
theorem la_procedencia_no_altera_la_importacion (d : DatosDeImportacion) (p : Bool) :
    esImportacion { d with procedeDelTerritorioPeninsular := p } = esImportacion d := by rfl

/-- [L8/1991 5.1] El fin a que se destinan los bienes no altera la calificación de la importación. -/
theorem el_fin_no_altera_la_importacion (d : DatosDeImportacion) (f : Bool) :
    esImportacion { d with seDestinaALaReventa := f } = esImportacion d := by rfl

/-- [L8/1991 5.1] La condición del importador no altera la calificación de la importación. -/
theorem la_condicion_del_importador_no_altera_la_importacion (d : DatosDeImportacion) (e : Bool) :
    esImportacion { d with elImportadorEsEmpresario := e } = esImportacion d := by rfl

/-- [L8/1991 5.2] La autorización para el consumo de bienes que están en un régimen especial es también
importación, aunque los bienes ya estén en el ámbito territorial. -/
theorem la_autorizacion_para_el_consumo_es_importacion :
    esImportacion { entraEnElAmbitoTerritorial := false,
                    esAutorizacionParaElConsumoDeBienesEnRegimenEspecial := true } = true := by decide

/-- [L8/1991 5.1] Si los bienes no entran y no hay autorización para el consumo, no hay importación. -/
theorem sin_entrada_ni_autorizacion_no_hay_importacion :
    esImportacion { entraEnElAmbitoTerritorial := false } = false := by decide

/-! ## No sujeción (art. 6) -/

/-- [L8/1991 6] Los supuestos de no sujeción son los doce del art. 7 de la Ley 37/1992, del IVA, cuyo
tipo `SupuestoNoSujeto` se reutiliza de `LeyEspanola/IVA/HechoImponible.lean`. -/
abbrev SupuestoNoSujetoLIVA := LeyEspanola.IVA.HechoImponible.SupuestoNoSujeto

/-- [L8/1991 6] ¿Concurre un supuesto de no sujeción? Se recibe como opción: `none` = no concurre
ninguno de los doce. -/
def concurreSupuestoDeNoSujecion (s : Option SupuestoNoSujetoLIVA) : Bool :=
  s.isSome

/-- [L8/1991 6] Cualquiera de los doce supuestos del art. 7 de la Ley del IVA deja la operación no
sujeta. -/
theorem cualquier_supuesto_del_articulo_7_de_la_liva_deja_no_sujeta (s : SupuestoNoSujetoLIVA) :
    concurreSupuestoDeNoSujecion (some s) = true := by
  rfl

/-- [L8/1991 6] Sin supuesto del art. 7 de la Ley del IVA la operación no queda no sujeta por este
precepto. -/
theorem sin_supuesto_no_hay_no_sujecion_por_el_articulo_6 :
    concurreSupuestoDeNoSujecion none = false := by decide

/-- [L8/1991 6] La remisión es a los doce supuestos del art. 7 de la Ley del IVA, ni uno más ni uno
menos. -/
theorem la_remision_es_a_los_doce_supuestos_del_articulo_7 :
    LeyEspanola.IVA.HechoImponible.supuestosNoSujetos.length = 12 := by decide

/-! ## Exenciones en operaciones interiores (art. 7) -/

/-- [L8/1991 7] Clases de operación interior a las que el precepto extiende la exención. -/
inductive OperacionInterior where
  | produccionOElaboracion
  | prestacionDeServicios
  | entregaDeBienInmueble
  | consumoDeEnergiaElectrica
  deriving Repr, DecidableEq

/-- [L8/1991 7] Las cuatro clases de operación interior, en el orden del precepto. -/
def operacionesInteriores : List OperacionInterior :=
  [.produccionOElaboracion, .prestacionDeServicios, .entregaDeBienInmueble, .consumoDeEnergiaElectrica]

/-- [L8/1991 7] El art. 7 no deja fuera ninguna de las cuatro clases: las cuatro pueden estar exentas
si la legislación del IVA les reconoce la exención. -/
theorem las_cuatro_operaciones_interiores_estan_en_el_articulo_7 (cl : OperacionInterior) :
    cl ∈ operacionesInteriores := by
  cases cl <;> decide

/-- [L8/1991 7] ¿Está exenta la operación interior? Exactamente cuando la entrega, la prestación, la
entrega del inmueble o el consumo de energía eléctrica tengan reconocida la exención en la legislación
común del IVA: el IPSI no añade exenciones propias. -/
def exentaEnOperacionInterior (exentaEnLaLegislacionComunDelIVA : Bool) : Bool :=
  exentaEnLaLegislacionComunDelIVA

/-- [L8/1991 7] La exención interior del IPSI es, sin más, la del IVA. -/
theorem la_exencion_interior_es_la_del_iva (b : Bool) : exentaEnOperacionInterior b = b := rfl

/-- [L8/1991 7] Nadie está exento en operaciones interiores si la legislación del IVA no le reconoce la
exención: el IPSI no crea exenciones propias. -/
theorem el_ipsi_no_crea_exenciones_interiores_propias (b : Bool) :
    exentaEnOperacionInterior b = true → b = true := by
  intro h
  exact h

/-- [L8/1991 7] [L8/1991 8] [L8/1991 9] [L8/1991 10] Artículos que regulan la exención de cada
clase de operación: el 7 en las operaciones interiores y, además, el 8 cuando la producción, la
elaboración o la prestación de servicios se exportan definitivamente; en las importaciones, el 9 y el 10. -/
def articulosQueRegulanLaExencion : ClaseDeOperacion → List Nat
  | .produccionOElaboracion => [7, 8]
  | .prestacionDeServicios => [7, 8]
  | .entregaDeBienInmueble => [7]
  | .consumoDeEnergiaElectrica => [7]
  | .importacionDeBienes => [9, 10]

/-- [L8/1991 7] [L8/1991 9] [L8/1991 10] Las importaciones no se eximen por el art. 7: su exención está
en los arts. 9 y 10. -/
theorem la_importacion_no_se_exime_por_el_articulo_7 :
    ¬ (7 ∈ articulosQueRegulanLaExencion .importacionDeBienes) ∧
      9 ∈ articulosQueRegulanLaExencion .importacionDeBienes ∧
        10 ∈ articulosQueRegulanLaExencion .importacionDeBienes := by decide

/-- [L8/1991 7] [L8/1991 8] La producción se rige por el art. 7 cuando es operación interior y por el
art. 8 cuando se exporta definitivamente en régimen comercial. -/
theorem la_produccion_interior_se_exime_por_el_articulo_7 :
    7 ∈ articulosQueRegulanLaExencion .produccionOElaboracion ∧
      8 ∈ articulosQueRegulanLaExencion .produccionOElaboracion := by decide

/-! ## Exenciones en las exportaciones y operaciones asimiladas (art. 8) -/

/-- [L8/1991 8] Datos de una exportación de bienes producidos o de servicios prestados en las Ciudades.
-/
structure DatosDeExportacion where
  /-- [L8/1991 8.1] Los bienes o servicios se exportan definitivamente en régimen comercial al resto del
  territorio nacional o al extranjero. -/
  exportacionDefinitivaEnRegimenComercial : Bool := true
  /-- [L8/1991 8.2.a] La exportación se destina a las tiendas libres de impuestos. -/
  destinadaATiendaLibreDeImpuestos : Bool := false
  /-- [L8/1991 8.2.a] La exportación se destina a ventas efectuadas a bordo de medios de transporte. -/
  ventaABordoDeUnMedioDeTransporte : Bool := false
  /-- [L8/1991 8.2.b] La exportación son provisiones de a bordo de labores de tabaco. -/
  provisionDeABordoDeLaboresDeTabaco : Bool := false
  /-- [L8/1991 8.2.a] El medio de transporte realiza la travesía entre el territorio peninsular y las
  Ciudades o la travesía entre las dos Ciudades. -/
  travesiaEntreLaPeninsulaYLasCiudadesOEntreLasDosCiudades : Bool := false
  deriving Repr, DecidableEq

/-- [L8/1991 8.2] ¿Es la exportación una de las que el apartado 2 excluye de la exención? Las
destinadas a tiendas libres de impuestos y, en las travesías con la península o entre las dos Ciudades,
las ventas a bordo y las provisiones de a bordo de labores de tabaco. -/
def esExportacionExcluidaDeLaExencion (d : DatosDeExportacion) : Bool :=
  d.destinadaATiendaLibreDeImpuestos ||
    ((d.ventaABordoDeUnMedioDeTransporte || d.provisionDeABordoDeLaboresDeTabaco) &&
      d.travesiaEntreLaPeninsulaYLasCiudadesOEntreLasDosCiudades)

/-- [L8/1991 8.1] [L8/1991 8.2] ¿Está exenta la exportación? La exportación definitiva en régimen
comercial lo está, salvo las dos exclusiones del apartado 2. -/
def exentaPorExportacion (d : DatosDeExportacion) : Bool :=
  d.exportacionDefinitivaEnRegimenComercial && !esExportacionExcluidaDeLaExencion d

/-- [L8/1991 8.1] La exportación definitiva en régimen comercial está exenta. -/
theorem la_exportacion_definitiva_esta_exenta : exentaPorExportacion {} = true := by decide

/-- [L8/1991 8.2.a] La exportación destinada a tiendas libres de impuestos no está exenta aunque sea
definitiva en régimen comercial. -/
theorem la_exportacion_a_tiendas_libres_no_esta_exenta :
    exentaPorExportacion { destinadaATiendaLibreDeImpuestos := true } = false := by decide

/-- [L8/1991 8.2.b] Las provisiones de a bordo de labores de tabaco para las travesías con la península
o entre las dos Ciudades no están exentas. -/
theorem las_provisiones_de_tabaco_para_la_travesia_no_estan_exentas :
    exentaPorExportacion { provisionDeABordoDeLaboresDeTabaco := true,
                           travesiaEntreLaPeninsulaYLasCiudadesOEntreLasDosCiudades := true } =
      false := by decide

/-- [L8/1991 8.2.a] La venta a bordo sin travesía con la península o entre las dos Ciudades no entra en
la exclusión: sigue exenta. -/
theorem la_venta_a_bordo_sin_esa_travesia_sigue_exenta :
    exentaPorExportacion { ventaABordoDeUnMedioDeTransporte := true } = true := by decide

/-- [L8/1991 8.2.b] La provisión de a bordo de labores de tabaco sin esa travesía tampoco entra en la
exclusión. -/
theorem la_provision_de_tabaco_sin_esa_travesia_sigue_exenta :
    exentaPorExportacion { provisionDeABordoDeLaboresDeTabaco := true } = true := by decide

/-- [L8/1991 8.1] La operación que no es exportación definitiva en régimen comercial no se exime por el
art. 8. -/
theorem lo_que_no_se_exporta_definitivamente_no_se_exime :
    exentaPorExportacion { exportacionDefinitivaEnRegimenComercial := false } = false := by decide

/-! ## Exenciones en las importaciones (art. 9) -/

/-- [L8/1991 9] ¿Está exenta la importación definitiva? En los mismos términos que en la legislación
común del IVA, y se asimilan las exenciones que resulten de aplicación a las operaciones interiores. -/
def exentaLaImportacionDefinitiva (exentaEnLaLegislacionComunDelIVA : Bool) : Bool :=
  exentaEnLaLegislacionComunDelIVA

/-- [L8/1991 9] ¿Se asimila a la operación interior exenta? La Ley manda asimilar, a efectos de esta
exención, las que resulten de aplicación a las operaciones interiores. -/
def exentaPorAsimilacionAOperacionesInteriores (laOperacionInteriorEstaExenta : Bool) : Bool :=
  laOperacionInteriorEstaExenta

/-- [L8/1991 9] La importación definitiva se rige por la exención del IVA. -/
theorem la_importacion_definitiva_es_la_exencion_del_iva (b : Bool) :
    exentaLaImportacionDefinitiva b = b := rfl

/-- [L8/1991 9] La cuantía mínima del régimen de viajeros en la Ordenanza fiscal: 90,15 euros, es decir
9.015 céntimos. -/
def cuantiaMinimaEnRegimenDeViajeros : Centimos := 9015

/-- [L8/1991 9] ¿Es admisible la cuantía que fija la Ordenanza en el régimen de viajeros? Solo si no
baja de los 90,15 euros. -/
def CuantiaValidaEnRegimenDeViajeros (c : Centimos) : Prop :=
  cuantiaMinimaEnRegimenDeViajeros ≤ c

instance (c : Centimos) : Decidable (CuantiaValidaEnRegimenDeViajeros c) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [L8/1991 9] La cuantía de la Ordenanza en el régimen de viajeros: puede reducir la del IVA, pero no
bajar de 90,15 euros ni superar la cuantía de la legislación común. -/
def cuantiaDeLaOrdenanzaEnRegimenDeViajeros (cuantiaDeLaLegislacionComunDelIVA
    cuantiaPretendida : Centimos) : Centimos :=
  if cuantiaPretendida < cuantiaMinimaEnRegimenDeViajeros then cuantiaDeLaLegislacionComunDelIVA
  else if cuantiaDeLaLegislacionComunDelIVA < cuantiaPretendida then cuantiaDeLaLegislacionComunDelIVA
  else cuantiaPretendida

/-- [L8/1991 9] ¿Está exenta la importación en régimen de viajeros? Solo hasta la cuantía que resulte
aplicable. -/
def exentaLaImportacionDeViajeros (valorDeLosBienes cuantiaAplicable : Centimos) : Bool :=
  valorDeLosBienes ≤ cuantiaAplicable

example : CuantiaValidaEnRegimenDeViajeros 9015 := by decide
example : ¬ CuantiaValidaEnRegimenDeViajeros 9014 := by decide

/-- [L8/1991 9] Una cuantía de 90,14 euros no es admisible: el suelo es 90,15. -/
theorem la_ordenanza_no_puede_bajar_de_noventa_euros_con_quince :
    cuantiaDeLaOrdenanzaEnRegimenDeViajeros (euros 100) (euros 90 + 14) = euros 100 := by decide

/-- [L8/1991 9] La reducción a 90,15 euros se admite. -/
theorem la_ordenanza_puede_bajar_a_noventa_euros_con_quince :
    cuantiaDeLaOrdenanzaEnRegimenDeViajeros (euros 100) 9015 = 9015 := by decide

/-- [L8/1991 9] La Ordenanza solo puede reducir la cuantía del IVA, no elevarla. -/
theorem la_ordenanza_no_puede_superar_la_cuantia_del_iva :
    cuantiaDeLaOrdenanzaEnRegimenDeViajeros (euros 100) (euros 200) = euros 100 := by decide

/-- [L8/1991 9] Unas mercancías de 150 euros están exentas en régimen de viajeros si la cuantía
aplicable es de 300 euros, y no lo están si es de 100. -/
theorem el_limite_del_regimen_de_viajeros_depende_de_la_cuantia :
    exentaLaImportacionDeViajeros (euros 150) (euros 300) = true ∧
      exentaLaImportacionDeViajeros (euros 150) (euros 100) = false := by decide

/-! ## Regímenes especiales de importación (art. 10) -/

/-- [L8/1991 10] Los seis regímenes especiales de importación al amparo de los cuales la importación
está exenta. -/
inductive RegimenEspecialDeImportacion where
  | transito
  | importacionTemporal
  | deposito
  | perfeccionamientoActivo
  | perfeccionamientoPasivo
  | transformacionBajoControlAduanero
  deriving Repr, DecidableEq

/-- [L8/1991 10] Los seis regímenes, en el orden del precepto. -/
def regimenesEspecialesDeImportacion : List RegimenEspecialDeImportacion :=
  [.transito, .importacionTemporal, .deposito, .perfeccionamientoActivo, .perfeccionamientoPasivo,
   .transformacionBajoControlAduanero]

/-- [L8/1991 10] ¿Está exenta la importación realizada al amparo de un régimen especial? Las seis lo
están. -/
def exentaLaImportacionAlAmparoDelRegimen (_r : RegimenEspecialDeImportacion) : Bool := true

theorem las_seis_importaciones_en_regimen_especial_estan_exentas (r : RegimenEspecialDeImportacion) :
    exentaLaImportacionAlAmparoDelRegimen r = true := by
  cases r <;> rfl

/-- [L8/1991 10] La enumeración del precepto no deja fuera ningún régimen: los seis están en ella. -/
theorem los_seis_regimenes_estan_en_la_enumeracion (r : RegimenEspecialDeImportacion) :
    r ∈ regimenesEspecialesDeImportacion := by
  cases r <;> decide

/-- [L8/1991 10] Son seis los regímenes especiales de importación. -/
theorem los_regimenes_especiales_son_seis : regimenesEspecialesDeImportacion.length = 6 := by decide

/-- [L8/1991 9] [L8/1991 10] ¿Está exenta la importación? Por la exención del art. 9 —la del IVA o,
por asimilación, la que resulte de aplicación a la operación interior equivalente— o por estar al amparo
de uno de los regímenes del art. 10, salvo que la autorización para el consumo la saque del régimen, que
es la lectura adoptada en `Criterios`. -/
def exentaLaImportacion (c : Criterios) (d : DatosDeImportacion) : Bool :=
  exentaLaImportacionDefinitiva d.exentaEnLaLegislacionComunDelIVA ||
    exentaPorAsimilacionAOperacionesInteriores d.laOperacionInteriorEstaExenta ||
      (d.alAmparoDeUnRegimenEspecialDelArticulo10 &&
        !(d.esAutorizacionParaElConsumoDeBienesEnRegimenEspecial &&
          c.laAutorizacionParaElConsumoDejaDeEstarAlAmparoDelRegimen))

/-- [L8/1991 9] La importación se exime por asimilación cuando la operación interior equivalente está
exenta, aunque no concurra la exención de importación de la legislación común del IVA. -/
example : exentaLaImportacion {} { laOperacionInteriorEstaExenta := true } = true := by decide

/-- [L8/1991 9] Sin la exención del IVA, sin la asimilada y fuera de los regímenes del art. 10, la
importación no está exenta. -/
example : exentaLaImportacion {} { laOperacionInteriorEstaExenta := false } = false := by decide

/-- [L8/1991 10] Una importación al amparo de un régimen especial está exenta mientras no se autorice
su consumo. -/
theorem la_importacion_en_deposito_esta_exenta :
    exentaLaImportacion {} { alAmparoDeUnRegimenEspecialDelArticulo10 := true } = true := by decide

/-- [L8/1991 5.2] [L8/1991 10] Con la lectura adoptada, la autorización para el consumo de bienes que
estaban en régimen especial no está exenta: devenga el impuesto. -/
theorem la_autorizacion_para_el_consumo_no_esta_exenta :
    exentaLaImportacion {} { alAmparoDeUnRegimenEspecialDelArticulo10 := true,
                             esAutorizacionParaElConsumoDeBienesEnRegimenEspecial := true } = false := by
  decide

/-- [L8/1991 10] Con la lectura contraria, la exención del régimen alcanzaría a la autorización para el
consumo: la bifurcación cambia el resultado. -/
theorem la_otra_lectura_mantiene_exenta_la_autorizacion :
    exentaLaImportacion
        { laAutorizacionParaElConsumoDejaDeEstarAlAmparoDelRegimen := false }
        { alAmparoDeUnRegimenEspecialDelArticulo10 := true,
          esAutorizacionParaElConsumoDeBienesEnRegimenEspecial := true } = true := by
  decide

/-- [L8/1991 9] [L8/1991 10] Fuera de un régimen especial y sin la exención del IVA ni la asimilada de
la operación interior, la importación no está exenta. -/
theorem la_importacion_ordinaria_no_esta_exenta :
    exentaLaImportacion {} {} = false := by decide

/-- [L8/1991 9] La importación que la legislación del IVA declara exenta lo está también aquí. -/
theorem la_importacion_exenta_en_el_iva_esta_exenta :
    exentaLaImportacion {} { exentaEnLaLegislacionComunDelIVA := true } = true := by decide

/-- [L8/1991 9] La exención de la operación interior se asimila a la de la importación. -/
theorem la_exencion_de_la_operacion_interior_se_asimila (c : Criterios) :
    exentaPorAsimilacionAOperacionesInteriores true = true ∧
      exentaLaImportacion c { laOperacionInteriorEstaExenta := true } = true := by
  refine ⟨rfl, ?_⟩
  simp [exentaLaImportacion, exentaPorAsimilacionAOperacionesInteriores]

/-! ## Devengo (art. 11) -/

/-- [L8/1991 11] Momentos del devengo que el precepto y el art. 3.d señalan. -/
inductive MomentoDeDevengo where
  /-- [L8/1991 11.a] Producción o elaboración: cuando los bienes se ponen a disposición de los
  adquirentes. -/
  | puestaADisposicionDeLosAdquirentes
  /-- [L8/1991 11.b] Importación: admisión de la declaración para el despacho de importación. -/
  | admisionDeLaDeclaracionParaElDespachoDeImportacion
  /-- [L8/1991 11.b] Importación en su defecto: entrada de los bienes en el territorio de sujeción. -/
  | entradaDeLosBienesEnElTerritorioDeSujecion
  /-- [L8/1991 11.c] Entregas de inmuebles y prestaciones de servicios: cuando se devenga el IVA. -/
  | devengoDelIVA
  /-- [L8/1991 3.d] Consumo de energía eléctrica: al tiempo de su facturación a los usuarios por las
  empresas distribuidoras. -/
  | facturacionAlUsuarioPorLaEmpresaDistribuidora
  deriving Repr, DecidableEq

/-- [L8/1991 11] Momento del devengo de cada clase de operación. -/
def momentoDelDevengo : ClaseDeOperacion → MomentoDeDevengo
  | .produccionOElaboracion => .puestaADisposicionDeLosAdquirentes
  | .importacionDeBienes => .admisionDeLaDeclaracionParaElDespachoDeImportacion
  | .prestacionDeServicios => .devengoDelIVA
  | .entregaDeBienInmueble => .devengoDelIVA
  | .consumoDeEnergiaElectrica => .facturacionAlUsuarioPorLaEmpresaDistribuidora

/-- [L8/1991 11.b] En las importaciones el devengo es el de la admisión de la declaración y, en su
defecto, el de la entrada de los bienes en el territorio de sujeción. -/
def momentoDelDevengoEnLaImportacion (hayDeclaracionParaElDespacho : Bool) : MomentoDeDevengo :=
  if hayDeclaracionParaElDespacho then .admisionDeLaDeclaracionParaElDespachoDeImportacion
  else .entradaDeLosBienesEnElTerritorioDeSujecion

/-- [L8/1991 11.a] La producción se devenga al poner los bienes a disposición de los adquirentes. -/
theorem la_produccion_se_devenga_al_ponerse_a_disposicion :
    momentoDelDevengo .produccionOElaboracion = .puestaADisposicionDeLosAdquirentes := by decide

/-- [L8/1991 11.c] La entrega de inmuebles y la prestación de servicios se devengan cuando el IVA. -/
theorem los_inmuebles_y_los_servicios_se_devengan_cuando_el_iva :
    momentoDelDevengo .entregaDeBienInmueble = .devengoDelIVA ∧
      momentoDelDevengo .prestacionDeServicios = .devengoDelIVA := by decide

/-- [L8/1991 11.b] Con declaración para el despacho, la importación se devenga en la admisión. -/
theorem con_declaracion_la_importacion_se_devenga_en_la_admision :
    momentoDelDevengoEnLaImportacion true = .admisionDeLaDeclaracionParaElDespachoDeImportacion := by
  decide

/-- [L8/1991 11.b] Sin declaración, la importación se devenga con la entrada de los bienes. -/
theorem sin_declaracion_la_importacion_se_devenga_con_la_entrada :
    momentoDelDevengoEnLaImportacion false = .entradaDeLosBienesEnElTerritorioDeSujecion := by decide

/-- [L8/1991 3.d] El consumo de energía eléctrica se devenga al facturarse. -/
theorem el_consumo_de_electricidad_se_devenga_al_facturarse :
    momentoDelDevengo .consumoDeEnergiaElectrica = .facturacionAlUsuarioPorLaEmpresaDistribuidora := by
  decide

/-! ## Sujeto pasivo en las operaciones interiores (art. 12) -/

/-- [L8/1991 12] Quién es el sujeto pasivo de la operación. -/
inductive QuienEsElSujetoPasivo where
  /-- [L8/1991 12.1] La persona física o jurídica o la entidad del art. 33 de la Ley General
  Tributaria que realiza la entrega o la prestación. -/
  | quienRealizaLaOperacion
  /-- [L8/1991 12.2] El destinatario, cuando hay inversión del sujeto pasivo. -/
  | elDestinatarioDeLaOperacion
  /-- [L8/1991 13.1] El importador. -/
  | elImportador
  /-- [L8/1991 18bis.A.5] El titular del depósito fiscal autorizado, como sustituto del contribuyente,
  en los gravámenes complementarios. -/
  | elTitularDelDepositoFiscal
  deriving Repr, DecidableEq

/-- [L8/1991 12.1] [L8/1991 18bis.A.5] Calidad con la que se es sujeto pasivo. -/
inductive CalidadDelSujetoPasivo where
  | contribuyente
  | sustitutoDelContribuyente
  deriving Repr, DecidableEq

/-- [L8/1991 12.1] [L8/1991 12.2] [L8/1991 12.3] Datos de la sujeción pasiva en una operación
interior. -/
structure DatosDeSujecionPasiva where
  /-- [L8/1991 12.1] [L8/1991 12.2] Clase de operación. -/
  clase : ClaseDeOperacion := .prestacionDeServicios
  /-- [L8/1991 12.1] El obligado es persona física o jurídica o entidad del art. 33 de la Ley General
  Tributaria. -/
  esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria : Bool := true
  /-- [L8/1991 12.2] El empresario o profesional que realiza la entrega del inmueble o la prestación
  está establecido en el territorio de aplicación del impuesto. -/
  elPrestadorEstaEstablecidoEnElTerritorioDeAplicacionDelImpuesto : Bool := true
  /-- [L8/1991 12.2] El destinatario es empresario o profesional establecido en el territorio de
  aplicación del impuesto. -/
  elDestinatarioEsEmpresarioEstablecidoEnElTerritorio : Bool := true
  deriving Repr, DecidableEq

/-- [L8/1991 12.2] ¿Hay inversión del sujeto pasivo? Solo en las entregas de bienes inmuebles y en las
prestaciones de servicios realizadas por empresarios o profesionales no establecidos en el territorio
cuyos destinatarios sean empresarios o profesionales establecidos en él. -/
def hayInversionDelSujetoPasivo (d : DatosDeSujecionPasiva) : Bool :=
  (d.clase == .entregaDeBienInmueble || d.clase == .prestacionDeServicios) &&
    !d.elPrestadorEstaEstablecidoEnElTerritorioDeAplicacionDelImpuesto &&
    d.elDestinatarioEsEmpresarioEstablecidoEnElTerritorio

/-- [L8/1991 12.1] [L8/1991 12.2] ¿Quién es el sujeto pasivo de la operación interior? El destinatario
cuando hay inversión; en los demás casos, quien realiza la entrega o la prestación, siempre que sea una
persona física o jurídica o una entidad del art. 33 de la Ley General Tributaria, que es la condición
subjetiva que exige el apartado 1. `none` = no hay sujeto pasivo. -/
def sujetoPasivoEnLasOperacionesInteriores (d : DatosDeSujecionPasiva) :
    Option QuienEsElSujetoPasivo :=
  if hayInversionDelSujetoPasivo d then some .elDestinatarioDeLaOperacion
  else if d.esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria then some .quienRealizaLaOperacion
  else none

/-- [L8/1991 12.1] Quien realiza la operación es sujeto pasivo, sin inversión, si es persona física o
jurídica o entidad del art. 33 de la Ley General Tributaria. -/
example : sujetoPasivoEnLasOperacionesInteriores {} = some .quienRealizaLaOperacion := by decide

/-- [L8/1991 12.1] Quien no es persona física o jurídica ni entidad del art. 33 de la Ley General
Tributaria no es sujeto pasivo aunque realice la entrega o la prestación: el precepto no atribuye la
condición a cualquier centro de imputación. -/
theorem quien_no_es_persona_o_entidad_del_articulo_33_no_es_sujeto_pasivo :
    sujetoPasivoEnLasOperacionesInteriores
        { esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria := false } = none := by decide

/-- [L8/1991 12.2] La inversión del sujeto pasivo no depende de la condición subjetiva del apartado 1:
el destinatario es sujeto pasivo aunque quien realiza la operación no sea persona o entidad del art. 33
de la Ley General Tributaria. -/
theorem la_inversion_designa_al_destinatario_aunque_el_prestador_no_sea_del_articulo_33 :
    sujetoPasivoEnLasOperacionesInteriores
        { esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria := false,
          elPrestadorEstaEstablecidoEnElTerritorioDeAplicacionDelImpuesto := false } =
      some .elDestinatarioDeLaOperacion := by decide

/-- [L8/1991 12.2] La prestación de servicios de un empresario no establecido a un empresario
establecido invierte el sujeto pasivo. -/
theorem la_prestacion_de_un_no_establecido_invierte_el_sujeto_pasivo :
    sujetoPasivoEnLasOperacionesInteriores
        { elPrestadorEstaEstablecidoEnElTerritorioDeAplicacionDelImpuesto := false } =
      some .elDestinatarioDeLaOperacion := by decide

/-- [L8/1991 12.2] La inversión no alcanza a la producción ni a la importación: el precepto la limita a
las entregas de inmuebles y a las prestaciones de servicios. -/
theorem la_inversion_no_alcanza_a_la_produccion :
    sujetoPasivoEnLasOperacionesInteriores
        { clase := .produccionOElaboracion,
          elPrestadorEstaEstablecidoEnElTerritorioDeAplicacionDelImpuesto := false } =
      some .quienRealizaLaOperacion := by decide

/-- [L8/1991 12.2] Tampoco hay inversión si el destinatario no es empresario establecido en el
territorio. -/
theorem sin_destinatario_establecido_no_hay_inversion :
    hayInversionDelSujetoPasivo
        { elPrestadorEstaEstablecidoEnElTerritorioDeAplicacionDelImpuesto := false,
          elDestinatarioEsEmpresarioEstablecidoEnElTerritorio := false } = false := by decide

/-- [L8/1991 12.3] Datos de la responsabilidad solidaria del destinatario. -/
structure DatosDeResponsabilidadSolidaria where
  /-- [L8/1991 12.3] La operación es una entrega de bien inmueble o una prestación de servicios. -/
  laOperacionEsEntregaDeInmuebleOPrestacionDeServicios : Bool := true
  /-- [L8/1991 12.3] El destinatario se benefició de una exención, de un supuesto de no sujeción o de
  un tipo menor del procedente. -/
  seBeneficioDeUnaExencionNoSujecionOTipoMenor : Bool := true
  /-- [L8/1991 12.3] El beneficio se produjo mediante declaraciones o manifestaciones inexactas del
  destinatario. -/
  medianteDeclaracionesOManifestacionesInexactas : Bool := true
  deriving Repr, DecidableEq

/-- [L8/1991 12.3] ¿Responde solidariamente el destinatario de la deuda tributaria? -/
def respondeSolidariamenteElDestinatario (d : DatosDeResponsabilidadSolidaria) : Bool :=
  d.laOperacionEsEntregaDeInmuebleOPrestacionDeServicios &&
    d.seBeneficioDeUnaExencionNoSujecionOTipoMenor && d.medianteDeclaracionesOManifestacionesInexactas

/-- [L8/1991 12.3] El destinatario que se benefició con declaraciones inexactas responde
solidariamente. -/
theorem el_destinatario_que_se_beneficio_responde_solidariamente :
    respondeSolidariamenteElDestinatario {} = true := by decide

/-- [L8/1991 12.3] Sin declaración inexacta no hay responsabilidad solidaria: el precepto la anuda a las
manifestaciones inexactas del destinatario. -/
theorem sin_declaracion_inexacta_no_hay_responsabilidad :
    respondeSolidariamenteElDestinatario
        { medianteDeclaracionesOManifestacionesInexactas := false } = false := by decide

/-- [L8/1991 12.3] La responsabilidad solidaria no alcanza a la producción: el precepto la limita a las
entregas de inmuebles y a las prestaciones de servicios. -/
theorem la_responsabilidad_no_alcanza_a_la_produccion :
    respondeSolidariamenteElDestinatario
        { laOperacionEsEntregaDeInmuebleOPrestacionDeServicios := false } = false := by decide

/-! ## Sujeto pasivo en las importaciones (art. 13) -/

/-- [L8/1991 13.1] [L8/1991 13.2] Datos del sujeto pasivo de la importación. -/
structure DatosDeLaImportacion where
  /-- [L8/1991 13.1] El obligado es persona física o jurídica o entidad del art. 33 de la Ley General
  Tributaria. -/
  esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria : Bool := true
  /-- [L8/1991 13.2] La declaración para el despacho, o el acto de efectos jurídicos equivalentes, se
  hizo a nombre de quien se considera importador. -/
  laDeclaracionSeHizoANombreDelImportador : Bool := true
  deriving Repr, DecidableEq

/-- [L8/1991 13.2] ¿Es importador? Lo es la persona a cuyo nombre se haya hecho la declaración para el
despacho o cualquier otro acto que tenga los mismos efectos jurídicos. -/
def DatosDeLaImportacion.esImportador (d : DatosDeLaImportacion) : Bool :=
  d.laDeclaracionSeHizoANombreDelImportador

/-- [L8/1991 13.1] [L8/1991 13.2] ¿Quién es el sujeto pasivo de la importación? El importador —quien
declara a su nombre—, siempre que sea una persona física o jurídica o una entidad del art. 33 de la Ley
General Tributaria; `none` = no hay sujeto pasivo. -/
def sujetoPasivoEnLaImportacion (d : DatosDeLaImportacion) : Option QuienEsElSujetoPasivo :=
  if d.esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria then some .elImportador else none

/-- [L8/1991 13.1] El sujeto pasivo de la importación es el importador. -/
theorem el_sujeto_pasivo_de_la_importacion_es_el_importador :
    sujetoPasivoEnLaImportacion {} = some .elImportador := by decide

/-- [L8/1991 13.1] Quien no es persona física o jurídica ni entidad del art. 33 de la Ley General
Tributaria no es sujeto pasivo de la importación. -/
theorem quien_no_es_persona_o_entidad_del_articulo_33_no_es_sujeto_pasivo_en_la_importacion :
    sujetoPasivoEnLaImportacion
        { esPersonaOEntidadDelArticulo33DeLaLeyGeneralTributaria := false } = none := by decide

/-- [L8/1991 13.2] Quien declara a su nombre es el importador. -/
theorem quien_declara_a_su_nombre_es_el_importador :
    DatosDeLaImportacion.esImportador {} = true := by decide

/-- [L8/1991 13.2] Quien no figura en la declaración no es el importador. -/
theorem quien_no_figura_en_la_declaracion_no_es_el_importador :
    DatosDeLaImportacion.esImportador { laDeclaracionSeHizoANombreDelImportador := false } =
      false := by decide

/-- [L8/1991 13.3] ¿Responde solidariamente del pago del impuesto de la importación la persona o entidad
que resulte como tal por la legislación aduanera vigente en la Unión Europea? -/
def respondeSolidariamenteEnLaImportacion
    (resultaComoResponsableDeLaLegislacionAduanera : Bool) : Bool :=
  resultaComoResponsableDeLaLegislacionAduanera

/-- [L8/1991 13.3] La persona que la legislación aduanera señala como responsable responde
solidariamente con el sujeto pasivo. -/
theorem el_responsable_aduanero_responde_solidariamente :
    respondeSolidariamenteEnLaImportacion true = true := by decide

/-- [L8/1991 13.3] Sin ese título de la legislación aduanera no hay responsabilidad solidaria. -/
theorem sin_titulo_aduanero_no_hay_responsabilidad_solidaria :
    respondeSolidariamenteEnLaImportacion false = false := by decide

/-! ## Repercusión del impuesto (art. 14) -/

/-- [L8/1991 14] Datos de la repercusión, que se sujeta a las mismas normas que la del IVA. -/
structure DatosDeRepercusion where
  /-- [L8/1991 14] La cuota se consigna separadamente en la factura. -/
  laCuotaSeConsignaSeparadamenteEnLaFactura : Bool := true
  deriving Repr, DecidableEq

/-- [L8/1991 14] Importe que se repercute al destinatario: la cuota devengada si se consigna
separadamente, y nada si no se consigna. -/
def importeRepercutido (d : DatosDeRepercusion) (cuotaDevengada : Centimos) : Centimos :=
  if d.laCuotaSeConsignaSeparadamenteEnLaFactura then cuotaDevengada else 0

/-- [L8/1991 14] La repercusión es íntegra: no puede ser parcial, ni mayor que la cuota devengada. -/
theorem la_repercusion_no_puede_ser_parcial (d : DatosDeRepercusion) (cuotaDevengada : Centimos) :
    importeRepercutido d cuotaDevengada ≤ cuotaDevengada := by
  unfold importeRepercutido
  split <;> simp

/-- [L8/1991 14] Con la cuota consignada separadamente, se repercute la cuota íntegra. -/
theorem con_cuota_separada_se_repercute_la_cuota_integra (cuotaDevengada : Centimos) :
    importeRepercutido {} cuotaDevengada = cuotaDevengada := by
  rfl

/-- [L8/1991 14] Sin consignar la cuota no hay repercusión. -/
theorem sin_cuota_separada_no_hay_repercusion (cuotaDevengada : Centimos) :
    importeRepercutido { laCuotaSeConsignaSeparadamenteEnLaFactura := false } cuotaDevengada = 0 := by
  rfl

/-! ## Base imponible (arts. 15, 16 y 17) -/

/-- [L8/1991 15.2] [L8/1991 16.2] Base imponible de la operación: el importe que resulta de las normas
del IVA más los gravámenes complementarios del art. 18 bis, que se integran en todo caso. -/
def baseImponible (importeSegunLasNormasDelIVA gravamenesComplementarios : Centimos) : Centimos :=
  importeSegunLasNormasDelIVA + gravamenesComplementarios

/-- [L8/1991 15.2] [L8/1991 16.2] Los gravámenes complementarios se integran siempre en la base: no hay
base sin ellos. -/
theorem los_gravamenes_complementarios_se_integran_en_la_base
    (importeSegunLasNormasDelIVA gravamenesComplementarios : Centimos) :
    baseImponible importeSegunLasNormasDelIVA gravamenesComplementarios =
      importeSegunLasNormasDelIVA + gravamenesComplementarios := rfl

/-- [L8/1991 15.2] La base nunca es menor que el importe que resulta de las normas del IVA. -/
theorem la_base_nunca_es_menor_que_el_importe_del_iva
    (importeSegunLasNormasDelIVA gravamenesComplementarios : Centimos) :
    importeSegunLasNormasDelIVA ≤ baseImponible importeSegunLasNormasDelIVA gravamenesComplementarios :=
  Nat.le_add_right _ _

/-- [L8/1991 15.2] Un gravamen complementario de 10 euros sobre un importe del IVA de 100 euros deja la
base en 110 euros. -/
theorem un_gravamen_complementario_aumenta_la_base :
    baseImponible (euros 100) (euros 10) = euros 110 := by decide

/-- [L8/1991 15.1] [L8/1991 16.1] ¿Se modifica la base imponible? Por los mismos supuestos y con las
mismas condiciones que en el IVA: el precepto se remite a sus normas. -/
def seModificaLaBase (esCausaDeModificacionEnLaLegislacionDelIVA : Bool) : Bool :=
  esCausaDeModificacionEnLaLegislacionDelIVA

/-- [L8/1991 15.1] La base imponible se modifica en los mismos supuestos que en el IVA. -/
theorem la_base_se_modifica_en_los_mismos_supuestos_que_el_iva (b : Bool) :
    seModificaLaBase b = b := rfl

/-- [L8/1991 17] Métodos de determinación de la base imponible. -/
inductive MetodoDeDeterminacion where
  /-- [L8/1991 17.1] Con carácter general. -/
  | estimacionDirecta
  /-- [L8/1991 17.2] Reglamentariamente, en los sectores y con las limitaciones que se especifiquen. -/
  | estimacionObjetiva
  /-- [L8/1991 17.1] Las normas reguladoras del régimen de estimación indirecta. -/
  | estimacionIndirecta
  deriving Repr, DecidableEq

/-- [L8/1991 17.2] Umbral de la estimación objetiva: los 100 millones de pesetas que el precepto
conserva en pesetas. -/
def umbralDeLaEstimacionObjetivaEnPesetas : Pesetas := 100000000

/-- [L8/1991 17.2] El umbral, en pesetas, es el que el precepto enuncia. -/
theorem el_umbral_es_de_cien_millones_de_pesetas :
    umbralDeLaEstimacionObjetivaEnPesetas = 100000000 := by rfl

/-- [L8/1991 17.2] ¿Cabe la estimación objetiva? No en las importaciones, y no en las operaciones
interiores cuando la base del año precedente supere los 100 millones de pesetas. En el primer año de
actividad, sin base del año precedente, decide el criterio
`sinBaseDelAnioPrecedenteSeAdmiteLaObjetiva`. -/
def admiteEstimacionObjetiva (c : Criterios) (esImportacion hayBaseDelAnioPrecedente : Bool)
    (baseDelAnioPrecedenteEnPesetas : Pesetas) : Bool :=
  !esImportacion &&
    (if hayBaseDelAnioPrecedente then
      baseDelAnioPrecedenteEnPesetas ≤ umbralDeLaEstimacionObjetivaEnPesetas
    else c.sinBaseDelAnioPrecedenteSeAdmiteLaObjetiva)

/-- [L8/1991 17.2] La estimación objetiva no se aplica nunca a las importaciones. -/
theorem la_importacion_nunca_va_por_estimacion_objetiva (c : Criterios)
    (hayBaseDelAnioPrecedente : Bool) (baseDelAnioPrecedenteEnPesetas : Pesetas) :
    admiteEstimacionObjetiva c true hayBaseDelAnioPrecedente baseDelAnioPrecedenteEnPesetas = false := by
  simp [admiteEstimacionObjetiva]

/-- [L8/1991 17.2] Una base del año precedente de 100 millones de pesetas no supera el umbral: la
estimación objetiva se admite. -/
theorem la_base_igual_al_umbral_admite_la_estimacion_objetiva :
    admiteEstimacionObjetiva {} false true 100000000 = true := by decide

/-- [L8/1991 17.2] Una base de un millón de pesetas más que el umbral lo supera: la estimación objetiva
no se admite. -/
theorem una_base_que_supera_el_umbral_no_admite_la_estimacion_objetiva :
    admiteEstimacionObjetiva {} false true 100000001 = false := by decide

/-- [L8/1991 17.2] Con la lectura adoptada, en el primer año de actividad se admite la estimación
objetiva porque no hay base del año precedente que supere el umbral. -/
theorem sin_base_del_anio_precedente_se_admite_la_objetiva :
    admiteEstimacionObjetiva { sinBaseDelAnioPrecedenteSeAdmiteLaObjetiva := true } false false 0 =
      true := by decide

/-- [L8/1991 17.2] Con la lectura contraria, el primer año de actividad queda fuera de la estimación
objetiva. -/
theorem con_la_otra_lectura_el_primer_anio_no_se_admite :
    admiteEstimacionObjetiva { sinBaseDelAnioPrecedenteSeAdmiteLaObjetiva := false } false false 0 =
      false := by decide

/-- [L8/1991 17] Método de determinación que corresponde: la estimación indirecta cuando proceda por sus
normas, la objetiva cuando se admita y, en los demás casos, la directa. -/
def metodoDeDeterminacion (c : Criterios) (esImportacion hayBaseDelAnioPrecedente : Bool)
    (baseDelAnioPrecedenteEnPesetas : Pesetas) (procedeLaEstimacionIndirecta : Bool) :
    MetodoDeDeterminacion :=
  if procedeLaEstimacionIndirecta then .estimacionIndirecta
  else if admiteEstimacionObjetiva c esImportacion hayBaseDelAnioPrecedente
      baseDelAnioPrecedenteEnPesetas then .estimacionObjetiva
  else .estimacionDirecta

/-- [L8/1991 17.1] Con carácter general la base se determina en estimación directa. -/
theorem con_caracter_general_la_base_es_de_estimacion_directa :
    metodoDeDeterminacion {} true false 0 false = .estimacionDirecta := by decide

/-- [L8/1991 17.1] Cuando procede la estimación indirecta, se aplica antes que las otras dos. -/
theorem la_estimacion_indirecta_precede_a_las_demas :
    metodoDeDeterminacion {} false true 100000000 true = .estimacionIndirecta := by decide

/-- [L8/1991 17.2] Una operación interior con base del año precedente por debajo del umbral va por
estimación objetiva si no procede la indirecta. -/
theorem por_debajo_del_umbral_cabe_la_estimacion_objetiva :
    metodoDeDeterminacion {} false true 50000000 false = .estimacionObjetiva := by decide

/-! ## Tipos de gravamen (art. 18) -/

/-- [L8/1991 18.1] Tipo mínimo de la horquilla: 0,5 por 100, es decir 50 puntos básicos. -/
def tipoMinimo : PuntosBasicos := 50

/-- [L8/1991 18.1] Tipo máximo de la horquilla: 10 por 100, es decir 1000 puntos básicos. -/
def tipoMaximo : PuntosBasicos := 1000

/-- [L8/1991 18.1] ¿Está el tipo dentro de la horquilla legal del 0,5 al 10 por 100, ambos incluidos?
Los tipos los fijan las Ordenanzas de cada Ciudad y no pueden salir de ella. -/
def DentroDeLaHorquilla (puntosBasicos : PuntosBasicos) : Prop :=
  tipoMinimo ≤ puntosBasicos ∧ puntosBasicos ≤ tipoMaximo

instance (puntosBasicos : PuntosBasicos) : Decidable (DentroDeLaHorquilla puntosBasicos) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DentroDeLaHorquilla 500 := by decide
example : ¬ DentroDeLaHorquilla 40 := by decide
example : ¬ DentroDeLaHorquilla 1010 := by decide

/-- [L8/1991 18.1] El 0,5 por 100 es el extremo inferior admitido. -/
theorem el_medio_por_ciento_esta_dentro_de_la_horquilla : DentroDeLaHorquilla 50 := by decide

/-- [L8/1991 18.1] El 10 por 100 es el extremo superior admitido. -/
theorem el_diez_por_ciento_esta_dentro_de_la_horquilla : DentroDeLaHorquilla 1000 := by decide

/-- [L8/1991 18.1] Un tipo del 0,4 por 100 —40 puntos básicos— queda por debajo del mínimo legal. -/
theorem el_tipo_del_cero_coma_cuatro_no_es_admisible : ¬ DentroDeLaHorquilla 40 := by decide

/-- [L8/1991 18.1] Un tipo del 0 por 100 no es admisible: la horquilla empieza en el 0,5. -/
theorem el_tipo_cero_no_es_admisible : ¬ DentroDeLaHorquilla 0 := by decide

/-- [L8/1991 18.1] Un tipo del 10,1 por 100 —1010 puntos básicos— queda por encima del máximo
legal. -/
theorem el_tipo_del_diez_coma_uno_no_es_admisible : ¬ DentroDeLaHorquilla 1010 := by decide

/-- [L8/1991 18.1] Todo tipo admitido está entre el 0,5 y el 10 por 100. -/
theorem todo_tipo_admitido_esta_entre_el_medio_y_el_diez (puntosBasicos : PuntosBasicos)
    (h : DentroDeLaHorquilla puntosBasicos) : 50 ≤ puntosBasicos ∧ puntosBasicos ≤ 1000 := h

/-- [L8/1991 18.1] Cualquier tipo de más de 10 por 100 queda fuera de la horquilla. -/
theorem un_tipo_mayor_que_el_diez_por_ciento_no_es_admisible (puntosBasicos : PuntosBasicos)
    (h : 1001 ≤ puntosBasicos) : ¬ DentroDeLaHorquilla puntosBasicos := by
  intro hh
  have h2 : puntosBasicos ≤ 1000 := hh.2
  exact Nat.not_lt_of_le h2 (Nat.lt_of_succ_le h)

/-- [L8/1991 18.2] ¿Son armónicos los dos tipos? El precepto prohíbe establecer distinción alguna entre
el tipo aplicable a la producción o elaboración y el aplicable a la importación de bienes muebles
corporales. -/
def TiposArmonicos (tipoDeProduccion tipoDeImportacion : PuntosBasicos) : Prop :=
  tipoDeProduccion = tipoDeImportacion

instance (tipoDeProduccion tipoDeImportacion : PuntosBasicos) :
    Decidable (TiposArmonicos tipoDeProduccion tipoDeImportacion) :=
  inferInstanceAs (Decidable (_ = _))

/-- [L8/1991 18.2] Distinguir la producción de la importación con tipos distintos es ilegal. -/
theorem distinguir_la_produccion_de_la_importacion_es_ilegal : ¬ TiposArmonicos 500 800 := by decide

/-- [L8/1991 18.2] El mismo bien producido e importado soporta el mismo tipo. -/
theorem la_produccion_y_la_importacion_soportan_el_mismo_tipo : TiposArmonicos 500 500 := by decide

/-- [L8/1991 18.3] Tipos de una Ordenanza que cambian a lo largo del tiempo. -/
structure TiposEnElTiempo where
  /-- [L8/1991 18.3] Tipo vigente antes del cambio. -/
  tipoAntesDelCambio : PuntosBasicos := 500
  /-- [L8/1991 18.3] Tipo vigente después del cambio. -/
  tipoDespuesDelCambio : PuntosBasicos := 800
  deriving Repr, DecidableEq

/-- [L8/1991 18.3] [L8/1991 18bis.A.3.e] Tipo aplicable a la operación: el vigente en el momento del
devengo, no el que rija cuando se liquide. La regla del art. 18.3 la repite el art. 18bis.A.3.e para los
tipos del gravamen complementario del tabaco. -/
def tipoAplicableAlDevengo (t : TiposEnElTiempo) (elDevengoEsAnteriorAlCambio : Bool) : PuntosBasicos :=
  if elDevengoEsAnteriorAlCambio then t.tipoAntesDelCambio else t.tipoDespuesDelCambio

/-- [L8/1991 18.3] Un cambio posterior al devengo no alcanza a la operación ya devengada. -/
theorem el_cambio_posterior_no_alcanza_al_devengo_anterior :
    tipoAplicableAlDevengo {} true = 500 := by decide

/-- [L8/1991 18.3] La operación que se devenga después del cambio soporta el tipo nuevo. -/
theorem el_devengo_posterior_soporta_el_tipo_nuevo : tipoAplicableAlDevengo {} false = 800 := by decide

/-- [L8/1991 18bis.A.3.e] El cambio de los tipos del gravamen complementario del tabaco tampoco alcanza a
la operación devengada antes: del 54 al 36 por 100, la operación anterior soporta el 54. -/
theorem el_cambio_del_tabaco_no_alcanza_al_devengo_anterior :
    tipoAplicableAlDevengo { tipoAntesDelCambio := 5400, tipoDespuesDelCambio := 3600 } true = 5400 := by
  decide

/-! ## Gravamen complementario sobre las labores del tabaco (art. 18 bis A) -/

/-- [L8/1991 18bis.A.1] Labores del tabaco a las que se aplica el gravamen complementario, en los
términos de los arts. 56 y 59 de la Ley 38/1992, de 28 de diciembre, de Impuestos Especiales. -/
inductive LaborDeTabaco where
  | cigarrillos
  | cigarrosYCigarritos
  | picaduraParaLiar
  | demasLabores
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.A.3] Tipos proporcionales máximos, en puntos básicos: cigarrillos 54 por 100,
cigarros y cigarritos 12,5 por 100, picadura para liar 37,5 por 100 y las demás labores 22,5 por 100.
-/
def tipoProporcionalMaximo : LaborDeTabaco → PuntosBasicos
  | .cigarrillos => 5400
  | .cigarrosYCigarritos => 1250
  | .picaduraParaLiar => 3750
  | .demasLabores => 2250

/-- [L8/1991 18bis.A.4] Tipos proporcionales mínimos que puede dejar la reducción de la Ordenanza:
cigarrillos 36 por 100, cigarros y cigarritos 8,5 por 100, picadura para liar 25 por 100 y las demás
labores 15 por 100. -/
def tipoProporcionalMinimo : LaborDeTabaco → PuntosBasicos
  | .cigarrillos => 3600
  | .cigarrosYCigarritos => 850
  | .picaduraParaLiar => 2500
  | .demasLabores => 1500

/-- [L8/1991 18bis.A.3.a.2] Tipo específico máximo de los cigarrillos: 500 pesetas por cada 1.000
cigarrillos. -/
def tipoEspecificoMaximoDeLosCigarrillos : Pesetas := 500

/-- [L8/1991 18bis.A.4.a.2] Tipo específico mínimo de los cigarrillos que puede dejar la reducción: 300
pesetas por cada 1.000 cigarrillos. -/
def tipoEspecificoMinimoDeLosCigarrillos : Pesetas := 300

/-- [L8/1991 18bis.A.3] [L8/1991 18bis.A.4] ¿Está el tipo proporcional dentro del margen que la Ley
deja a la Ordenanza? Entre el mínimo del apartado 4 y el tipo del apartado 3. -/
def TipoProporcionalValido (labor : LaborDeTabaco) (puntosBasicos : PuntosBasicos) : Prop :=
  tipoProporcionalMinimo labor ≤ puntosBasicos ∧ puntosBasicos ≤ tipoProporcionalMaximo labor

instance (labor : LaborDeTabaco) (puntosBasicos : PuntosBasicos) :
    Decidable (TipoProporcionalValido labor puntosBasicos) := by
  unfold TipoProporcionalValido
  infer_instance

/-- [L8/1991 18bis.A.3.a.2] [L8/1991 18bis.A.4.a.2] ¿Está el tipo específico de los cigarrillos dentro
del margen permitido, entre 300 y 500 pesetas por cada 1.000 cigarrillos? -/
def TipoEspecificoValido (pesetasPorMilCigarrillos : Pesetas) : Prop :=
  tipoEspecificoMinimoDeLosCigarrillos ≤ pesetasPorMilCigarrillos ∧
    pesetasPorMilCigarrillos ≤ tipoEspecificoMaximoDeLosCigarrillos

instance (pesetasPorMilCigarrillos : Pesetas) :
    Decidable (TipoEspecificoValido pesetasPorMilCigarrillos) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [L8/1991 18bis.A.3] [L8/1991 18bis.A.4] Tipos del gravamen complementario del tabaco que fija la
Ordenanza. -/
structure TiposDelTabaco where
  /-- [L8/1991 18bis.A.3.a.1] Tipo proporcional de los cigarrillos. -/
  cigarrillosProporcional : PuntosBasicos := 5400
  /-- [L8/1991 18bis.A.3.a.2] Tipo específico de los cigarrillos, en pesetas por cada 1.000. -/
  cigarrillosEspecificoPorMil : Pesetas := 500
  /-- [L8/1991 18bis.A.3.b] Tipo de los cigarros y cigarritos. -/
  cigarrosYCigarritos : PuntosBasicos := 1250
  /-- [L8/1991 18bis.A.3.c] Tipo de la picadura para liar. -/
  picaduraParaLiar : PuntosBasicos := 3750
  /-- [L8/1991 18bis.A.3.d] Tipo de las demás labores del tabaco. -/
  demasLabores : PuntosBasicos := 2250
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.A.4] ¿Están los cinco tipos dentro del margen que la Ley deja a la Ordenanza? -/
def TiposDelTabaco.validos (t : TiposDelTabaco) : Prop :=
  TipoProporcionalValido .cigarrillos t.cigarrillosProporcional ∧
    TipoEspecificoValido t.cigarrillosEspecificoPorMil ∧
    TipoProporcionalValido .cigarrosYCigarritos t.cigarrosYCigarritos ∧
    TipoProporcionalValido .picaduraParaLiar t.picaduraParaLiar ∧
    TipoProporcionalValido .demasLabores t.demasLabores

instance (t : TiposDelTabaco) : Decidable t.validos := by
  unfold TiposDelTabaco.validos
  infer_instance

example : TipoProporcionalValido .cigarrillos 5400 := by decide
example : TipoProporcionalValido .cigarrillos 3600 := by decide
example : ¬ TipoProporcionalValido .cigarrillos 3599 := by decide
example : ¬ TipoProporcionalValido .cigarrillos 5401 := by decide
example : TipoEspecificoValido 500 := by decide
example : ¬ TipoEspecificoValido 299 := by decide
example : ({} : TiposDelTabaco).validos := by decide

/-- [L8/1991 18bis.A.3] El tipo de los cigarrillos es el 54 por 100. -/
theorem el_tipo_de_los_cigarrillos_es_el_cincuenta_y_cuatro :
    tipoProporcionalMaximo .cigarrillos = 5400 := by decide

/-- [L8/1991 18bis.A.3] Los cuatro tipos proporcionales del apartado 3, en el orden de sus letras. -/
theorem los_cuatro_tipos_proporcionales_son_los_del_apartado_3 :
    tipoProporcionalMaximo .cigarrillos = 5400 ∧
      tipoProporcionalMaximo .cigarrosYCigarritos = 1250 ∧
      tipoProporcionalMaximo .picaduraParaLiar = 3750 ∧
      tipoProporcionalMaximo .demasLabores = 2250 := by
  decide

/-- [L8/1991 18bis.A.4] Los cuatro mínimos del apartado 4, en el orden de sus letras. -/
theorem los_cuatro_minimos_son_los_del_apartado_4 :
    tipoProporcionalMinimo .cigarrillos = 3600 ∧
      tipoProporcionalMinimo .cigarrosYCigarritos = 850 ∧
      tipoProporcionalMinimo .picaduraParaLiar = 2500 ∧
      tipoProporcionalMinimo .demasLabores = 1500 := by
  decide

/-- [L8/1991 18bis.A.4] El mínimo de cada labor es un tipo válido: la reducción puede llegar justo hasta
él. -/
theorem el_minimo_de_cada_labor_es_un_tipo_valido (labor : LaborDeTabaco) :
    TipoProporcionalValido labor (tipoProporcionalMinimo labor) := by
  cases labor <;> decide

/-- [L8/1991 18bis.A.4] Un tipo por debajo del mínimo no es válido: la Ordenanza no puede reducir más.
-/
theorem un_tipo_por_debajo_del_minimo_no_es_valido :
    ¬ TipoProporcionalValido .cigarrillos 3599 := by decide

/-- [L8/1991 18bis.A.4] El mínimo específico de los cigarrillos es un tipo válido. -/
theorem el_minimo_especifico_es_valido :
    TipoEspecificoValido tipoEspecificoMinimoDeLosCigarrillos := by decide

/-- [L8/1991 18bis.A.4] Un tipo específico por debajo de las 300 pesetas no es válido. -/
theorem un_especifico_por_debajo_del_minimo_no_es_valido :
    ¬ TipoEspecificoValido 299 := by decide

/-- [L8/1991 18bis.A.2] Clase de tipo del gravamen complementario. -/
inductive ClaseDeTipoDelTabaco where
  /-- [L8/1991 18bis.A.2.a] Tipo proporcional, sobre el valor de las labores. -/
  | proporcional
  /-- [L8/1991 18bis.A.2.b] Tipo específico, sobre el número de unidades. -/
  | especifico
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.A.2] Base del gravamen complementario del tabaco. -/
inductive BaseDelGravamenDelTabaco where
  /-- [L8/1991 18bis.A.2.a] El valor de las labores según su precio máximo de venta al público en
  expendedurías de la península o Islas Baleares, incluidos todos los impuestos. -/
  | valor (centimos : Centimos)
  /-- [L8/1991 18bis.A.2.b] El número de unidades. -/
  | unidades (numero : Nat)
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.A.2] Base del gravamen según la clase de tipo. -/
def baseDelGravamenDelTabaco (clase : ClaseDeTipoDelTabaco) (valorDeLasLabores : Centimos)
    (numeroDeUnidades : Nat) : BaseDelGravamenDelTabaco :=
  match clase with
  | .proporcional => .valor valorDeLasLabores
  | .especifico => .unidades numeroDeUnidades

/-- [L8/1991 18bis.A.2.a] Con tipo proporcional la base es el valor de las labores. -/
theorem con_tipo_proporcional_la_base_es_el_valor :
    baseDelGravamenDelTabaco .proporcional (euros 100) 5000 = .valor (euros 100) := by decide

/-- [L8/1991 18bis.A.2.b] Con tipo específico la base es el número de unidades. -/
theorem con_tipo_especifico_la_base_son_las_unidades :
    baseDelGravamenDelTabaco .especifico (euros 100) 5000 = .unidades 5000 := by decide

/-- [L8/1991 18bis.A.3.a.1] Cuota proporcional: el tipo sobre el valor de las labores. -/
def cuotaProporcionalDelTabaco (valorDeLasLabores : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos valorDeLasLabores tipo

/-- [L8/1991 18bis.A.3.a.2] Cuota específica de los cigarrillos: pesetas por cada 1.000 cigarrillos. -/
def cuotaEspecificaDeLosCigarrillos (numeroDeCigarrillos pesetasPorMil : Pesetas) : Pesetas :=
  numeroDeCigarrillos * pesetasPorMil / CigarrillosPorUnidadDeTipo

/-- [L8/1991 18bis.A.3.a.1] Un valor de 100 euros al 54 por 100 da una cuota proporcional de 54 euros. -/
theorem la_cuota_proporcional_del_cigarrillo :
    cuotaProporcionalDelTabaco (euros 100) 5400 = euros 54 := by decide

/-- [L8/1991 18bis.A.3.a.2] 10.000 cigarrillos a 500 pesetas por cada 1.000 son 5.000 pesetas. -/
theorem la_cuota_especifica_de_diez_mil_cigarrillos :
    cuotaEspecificaDeLosCigarrillos 10000 500 = 5000 := by decide

/-- [L8/1991 18bis.A.3.a.2] Con el mínimo, 10.000 cigarrillos son 3.000 pesetas. -/
theorem la_cuota_especifica_con_el_minimo :
    cuotaEspecificaDeLosCigarrillos 10000 tipoEspecificoMinimoDeLosCigarrillos = 3000 := by decide

/-- [L8/1991 18bis.A.3.a.2] La cuota específica se liquida por mil cigarrillos sin la regla de la
fracción: 999 cigarrillos a 500 pesetas por mil son 499 pesetas. -/
theorem la_cuota_especifica_no_cuenta_la_fraccion_de_mil :
    cuotaEspecificaDeLosCigarrillos 999 500 = 499 := by decide

/-- [L8/1991 18bis.A.5] ¿Es exigible el gravamen complementario del tabaco? No en las mismas
circunstancias que determinarían la no exigibilidad del Impuesto sobre las Labores del Tabaco, ni
mientras las labores están en un depósito fiscal autorizado: el devengo se aplaza hasta su salida. -/
def exigibleElGravamenDelTabaco
    (noEsExigiblePorLasMismasCircunstanciasQueElImpuestoSobreLasLaboresDelTabaco
      lasLaboresEstanEnUnDepositoFiscalAutorizado : Bool) : Bool :=
  !noEsExigiblePorLasMismasCircunstanciasQueElImpuestoSobreLasLaboresDelTabaco &&
    !lasLaboresEstanEnUnDepositoFiscalAutorizado

/-- [L8/1991 18bis.A.5] Mientras las labores están en el depósito fiscal, el gravamen no se devenga. -/
theorem en_el_deposito_fiscal_no_se_devenga_el_gravamen :
    exigibleElGravamenDelTabaco false true = false := by decide

/-- [L8/1991 18bis.A.5] A la salida del depósito fiscal el gravamen se devenga. -/
theorem a_la_salida_del_deposito_se_devenga_el_gravamen :
    exigibleElGravamenDelTabaco false false = true := by decide

/-- [L8/1991 18bis.A.5] En las circunstancias que hacen no exigible el Impuesto sobre las Labores del
Tabaco, el gravamen complementario tampoco se exige. -/
theorem en_las_circunstancias_del_impuesto_especial_tampoco_se_exige :
    exigibleElGravamenDelTabaco true false = false := by decide

/-- [L8/1991 18bis.A.5] El titular del depósito fiscal autorizado es sujeto pasivo en calidad de
sustituto del contribuyente, no como contribuyente. -/
def calidadDelTitularDelDepositoFiscal : CalidadDelSujetoPasivo := .sustitutoDelContribuyente

/-- [L8/1991 18bis.A.5] El titular del depósito fiscal no es el contribuyente: es su sustituto. -/
theorem el_titular_del_deposito_no_es_el_contribuyente :
    calidadDelTitularDelDepositoFiscal ≠ .contribuyente := by decide

/-- [L8/1991 18bis.A.5] Quién es el sujeto pasivo del gravamen cuando las labores están en depósito. -/
def sujetoPasivoDelDepositoFiscal : QuienEsElSujetoPasivo := .elTitularDelDepositoFiscal

/-- [L8/1991 18bis.A.5] El sujeto pasivo del gravamen en depósito es el titular del depósito. -/
theorem el_sujeto_pasivo_en_deposito_es_el_titular :
    sujetoPasivoDelDepositoFiscal = .elTitularDelDepositoFiscal := by rfl

/-- [L8/1991 18bis.A.5] Datos de la autorización de un depósito fiscal de labores del tabaco. La
estructura recoge las condiciones del precepto como datos: el modelo no comprueba la pertenencia del
destinatario a la Red de Expendedurías de Tabaco y Timbre, ni contrasta el volumen mínimo con la
normativa del Impuesto sobre las Labores del Tabaco, ni modela el procedimiento de revocación, ni el
reparto del control entre el Departamento de Aduanas y los servicios fiscales de la Ciudad (véase
«Simplificaciones», en el docstring del módulo). -/
structure DepositoFiscalDeTabaco where
  /-- [L8/1991 18bis.A.5] La autorización la otorga el Departamento de Aduanas e Impuestos Especiales de
  la Agencia Estatal de Administración Tributaria. -/
  laOtorgaElDepartamentoDeAduanasEImpuestosEspeciales : Bool := true
  /-- [L8/1991 18bis.A.5] Se emitió el informe favorable de la respectiva Ciudad. -/
  informoFavorablementeLaCiudad : Bool := true
  /-- [L8/1991 18bis.A.5] La totalidad de las salidas del depósito son entregas directas a los
  expendedores de la Red de Expendedurías de Tabaco y Timbre de la respectiva Ciudad. -/
  todasLasSalidasSonEntregasDirectasALosExpendedoresDeLaCiudad : Bool := true
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.A.5] ¿Se ajusta la autorización del depósito a las condiciones del precepto? La
otorga el Departamento de Aduanas previo informe favorable de la Ciudad y está condicionada a que todas
las salidas sean entregas directas a los expendedores de la Ciudad. -/
def autorizacionDelDepositoEsConforme (d : DepositoFiscalDeTabaco) : Bool :=
  d.laOtorgaElDepartamentoDeAduanasEImpuestosEspeciales && d.informoFavorablementeLaCiudad &&
    d.todasLasSalidasSonEntregasDirectasALosExpendedoresDeLaCiudad

/-- [L8/1991 18bis.A.5] El volumen mínimo de salidas que la normativa del Impuesto sobre las Labores del
Tabaco exige para autorizar depósitos fiscales no se exige a estos depósitos. -/
def seExigeElVolumenMinimoDeSalidasDelImpuestoEspecial : Bool := false

/-- [L8/1991 18bis.A.5] ¿Concurre causa de revocación de la autorización? El incumplimiento de las
condiciones y requisitos «podrá dar lugar» a la revocación: el precepto faculta, no impone. -/
def concurreCausaDeRevocacion (d : DepositoFiscalDeTabaco) : Bool :=
  !autorizacionDelDepositoEsConforme d

/-- [L8/1991 18bis.A.5] Sin el informe favorable de la Ciudad no hay autorización conforme. -/
theorem sin_informe_favorable_de_la_ciudad_no_hay_autorizacion_conforme :
    autorizacionDelDepositoEsConforme { informoFavorablementeLaCiudad := false } = false := by decide

/-- [L8/1991 18bis.A.5] Una salida que no sea entrega directa a los expendedores de la Ciudad incumple la
condición de la autorización y da lugar a su revocación. -/
theorem una_salida_que_no_es_entrega_directa_da_lugar_a_la_revocacion :
    concurreCausaDeRevocacion
      { todasLasSalidasSonEntregasDirectasALosExpendedoresDeLaCiudad := false } = true := by decide

/-- [L8/1991 18bis.A.5] La autorización que cumple las condiciones no da lugar a revocación. -/
theorem la_autorizacion_conforme_no_se_revoca : concurreCausaDeRevocacion {} = false := by decide

/-- [L8/1991 18bis.A.5] El volumen mínimo de salidas del Impuesto sobre las Labores del Tabaco no rige en
estos depósitos. -/
theorem no_se_exige_el_volumen_minimo_de_salidas :
    seExigeElVolumenMinimoDeSalidasDelImpuestoEspecial = false := by decide

/-- [L8/1991 18bis.A.6] ¿Hay derecho a la devolución del gravamen complementario del tabaco? En las
mismas circunstancias en que se produciría la devolución de las cuotas del Impuesto sobre las Labores
del Tabaco. -/
def hayDerechoALaDevolucionDelGravamenDelTabaco
    (concurrenLasCircunstanciasDelImpuestoSobreLasLaboresDelTabaco : Bool) : Bool :=
  concurrenLasCircunstanciasDelImpuestoSobreLasLaboresDelTabaco

/-- [L8/1991 18bis.A.6] Cuando concurren las circunstancias del Impuesto sobre las Labores del Tabaco,
hay derecho a la devolución. -/
theorem con_las_circunstancias_del_impuesto_especial_hay_devolucion :
    hayDerechoALaDevolucionDelGravamenDelTabaco true = true := by decide

/-- [L8/1991 18bis.A.6] Sin esas circunstancias no hay devolución. -/
theorem sin_las_circunstancias_del_impuesto_especial_no_hay_devolucion :
    hayDerechoALaDevolucionDelGravamenDelTabaco false = false := by decide

/-! ## Gravamen complementario sobre carburantes y combustibles petrolíferos (art. 18 bis B) -/

/-- [L8/1991 18bis.B.1] Carburantes y combustibles petrolíferos a los que puede alcanzar el gravamen
complementario. -/
inductive Carburante where
  | gasolina
  | gasoleo
  | queroseno
  | fueloleo
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.B.1] Unidad fiscal de la base del gravamen complementario. -/
inductive UnidadFiscal where
  /-- [L8/1991 18bis.B.1.a] Pesetas por mil litros. -/
  | pesetasPorMilLitros
  /-- [L8/1991 18bis.B.1.b] Pesetas por tonelada. -/
  | pesetasPorTonelada
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.B.1] Unidad fiscal de cada carburante: la gasolina, el gasóleo y el queroseno van por
mil litros, y el fuelóleo por tonelada. -/
def unidadFiscal : Carburante → UnidadFiscal
  | .gasolina => .pesetasPorMilLitros
  | .gasoleo => .pesetasPorMilLitros
  | .queroseno => .pesetasPorMilLitros
  | .fueloleo => .pesetasPorTonelada

/-- [L8/1991 18bis.B.1] La gasolina, el gasóleo y el queroseno se gravan por mil litros. -/
theorem los_liquidos_se_gravan_por_mil_litros :
    unidadFiscal .gasolina = .pesetasPorMilLitros ∧
      unidadFiscal .gasoleo = .pesetasPorMilLitros ∧
      unidadFiscal .queroseno = .pesetasPorMilLitros := by
  decide

/-- [L8/1991 18bis.B.1] El fuelóleo se grava por tonelada. -/
theorem el_fueloleo_se_grava_por_tonelada : unidadFiscal .fueloleo = .pesetasPorTonelada := by decide

/-- [L8/1991 18bis.B.2] Tipos del gravamen complementario de los carburantes, en pesetas por unidad
fiscal. -/
structure TiposDeCarburantes where
  /-- [L8/1991 18bis.B.1.a] Pesetas por mil litros de gasolina. -/
  gasolina : Pesetas := 0
  /-- [L8/1991 18bis.B.1.a] Pesetas por mil litros de gasóleo. -/
  gasoleo : Pesetas := 0
  /-- [L8/1991 18bis.B.1.a] Pesetas por mil litros de queroseno. -/
  queroseno : Pesetas := 0
  /-- [L8/1991 18bis.B.1.b] Pesetas por tonelada de fuelóleo. -/
  fueloleo : Pesetas := 0
  deriving Repr, DecidableEq

/-- [L8/1991 18bis.B.2] ¿Se quedan los tipos de la Ordenanza dentro del tope legal? No pueden exceder de
los tipos del Impuesto sobre Hidrocarburos aplicables en el ámbito de la Ciudad, al mismo producto y
por el mismo uso. El contraste se hace producto a producto, con un tipo por producto: el inciso «y, en
su caso, por el mismo uso» queda fuera y se declara en «Simplificaciones», en el docstring del
módulo. -/
def NoExcedenLosDelImpuestoSobreHidrocarburos (tipos tiposDelImpuestoEspecial : TiposDeCarburantes) :
    Prop :=
  tipos.gasolina ≤ tiposDelImpuestoEspecial.gasolina ∧
    tipos.gasoleo ≤ tiposDelImpuestoEspecial.gasoleo ∧
      tipos.queroseno ≤ tiposDelImpuestoEspecial.queroseno ∧
        tipos.fueloleo ≤ tiposDelImpuestoEspecial.fueloleo

instance (tipos tiposDelImpuestoEspecial : TiposDeCarburantes) :
    Decidable (NoExcedenLosDelImpuestoSobreHidrocarburos tipos tiposDelImpuestoEspecial) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [L8/1991 18bis.B.2] El gravamen complementario puede ser de cero pesetas: la Ciudad no está obligada
a establecerlo. -/
theorem el_gravamen_de_los_carburantes_puede_ser_cero :
    NoExcedenLosDelImpuestoSobreHidrocarburos {} { gasolina := 100, gasoleo := 80 } := by decide

/-- [L8/1991 18bis.B.2] Un gravamen igual al del Impuesto sobre Hidrocarburos es admisible. -/
theorem el_gravamen_igual_al_impuesto_especial_es_admisible :
    NoExcedenLosDelImpuestoSobreHidrocarburos { gasolina := 100 } { gasolina := 100 } := by decide

/-- [L8/1991 18bis.B.2] Un gravamen de una peseta más que el Impuesto sobre Hidrocarburos no es
admisible. -/
theorem un_gravamen_mayor_que_el_impuesto_especial_no_es_admisible :
    ¬ NoExcedenLosDelImpuestoSobreHidrocarburos { gasolina := 101 } { gasolina := 100 } := by decide

/-- [L8/1991 18bis.B.2] El tope se compara producto a producto: pasarse en el fuelóleo no se compensa
quedándose corto en la gasolina. -/
theorem el_tope_se_compara_producto_a_producto :
    ¬ NoExcedenLosDelImpuestoSobreHidrocarburos { gasolina := 10, fueloleo := 21 }
        { gasolina := 100, fueloleo := 20 } := by decide

/-- [L8/1991 18bis.B.2] Tipos del gravamen de los carburantes aplicables: los vigentes en el momento del
devengo, que el precepto ordena en su párrafo segundo. -/
def tiposDeCarburantesAplicablesAlDevengo (antesDelCambio despuesDelCambio : TiposDeCarburantes)
    (elDevengoEsAnteriorAlCambio : Bool) : TiposDeCarburantes :=
  if elDevengoEsAnteriorAlCambio then antesDelCambio else despuesDelCambio

/-- [L8/1991 18bis.B.2] El cambio de los tipos del gravamen de los carburantes no alcanza a la operación
ya devengada: con un cambio de 20 a 30 pesetas por mil litros, la anterior soporta 20. -/
theorem el_cambio_de_los_carburantes_no_alcanza_al_devengo_anterior :
    tiposDeCarburantesAplicablesAlDevengo { gasolina := 20 } { gasolina := 30 } true =
      { gasolina := 20 } := by
  decide

/-- [L8/1991 18bis.B.1] ¿Se somete al gravamen el producto que se utiliza como carburante en sustitución
de los carburantes indicados? Sí, en las mismas condiciones. -/
def seSujetaElProductoSustitutivo (seUtilizaComoCarburanteEnSustitucion : Bool) : Bool :=
  seUtilizaComoCarburanteEnSustitucion

/-- [L8/1991 18bis.B.1] El producto que sustituye a un carburante se somete al gravamen. -/
theorem el_producto_sustitutivo_se_somete_al_gravamen :
    seSujetaElProductoSustitutivo true = true := by decide

/-- [L8/1991 18bis.B.1] El producto que no se utiliza como carburante no se somete. -/
theorem el_producto_no_utilizado_como_carburante_no_se_somete :
    seSujetaElProductoSustitutivo false = false := by decide

/-- [L8/1991 18bis.B.2] Cuota del gravamen: las pesetas por unidad fiscal que fija la Ordenanza sobre
las unidades fiscales de la base. -/
def cuotaDelGravamenDeLosCarburantes (baseEnUnidadesFiscales tipo : Pesetas) : Pesetas :=
  baseEnUnidadesFiscales * tipo

/-- [L8/1991 18bis.B.2] Mil litros de gasolina con un gravamen de 20 pesetas por mil litros son 20
pesetas. -/
theorem la_cuota_de_mil_litros_de_gasolina : cuotaDelGravamenDeLosCarburantes 1 20 = 20 := by decide

/-- [L8/1991 18bis.B.3] ¿Es exigible el gravamen de los carburantes? No en las mismas circunstancias que
determinarían la no exigibilidad del Impuesto sobre Hidrocarburos, ni mientras están en un depósito
fiscal autorizado: el devengo se aplaza hasta su salida. -/
def exigibleElGravamenDeLosCarburantes
    (noEsExigiblePorLasMismasCircunstanciasQueElImpuestoSobreHidrocarburos
      estanEnUnDepositoFiscalAutorizado : Bool) : Bool :=
  !noEsExigiblePorLasMismasCircunstanciasQueElImpuestoSobreHidrocarburos &&
    !estanEnUnDepositoFiscalAutorizado

/-- [L8/1991 18bis.B.3] En el depósito fiscal el gravamen de los carburantes no se devenga. -/
theorem en_el_deposito_no_se_devenga_el_gravamen_de_los_carburantes :
    exigibleElGravamenDeLosCarburantes false true = false := by decide

/-- [L8/1991 18bis.B.3] A la salida del depósito el gravamen de los carburantes se devenga. -/
theorem a_la_salida_del_deposito_se_devenga_el_gravamen_de_los_carburantes :
    exigibleElGravamenDeLosCarburantes false false = true := by decide

/-- [L8/1991 18bis.B.3] En las circunstancias que hacen no exigible el Impuesto sobre Hidrocarburos, el
gravamen complementario tampoco se exige. -/
theorem en_las_circunstancias_del_impuesto_sobre_hidrocarburos_tampoco_se_exige :
    exigibleElGravamenDeLosCarburantes true false = false := by decide

/-- [L8/1991 18bis.B.3] El titular del depósito de carburantes es sujeto pasivo como sustituto del
contribuyente. -/
def calidadDelTitularDelDepositoDeCarburantes : CalidadDelSujetoPasivo := .sustitutoDelContribuyente

/-- [L8/1991 18bis.B.3] El titular del depósito de carburantes no es el contribuyente. -/
theorem el_titular_del_deposito_de_carburantes_no_es_el_contribuyente :
    calidadDelTitularDelDepositoDeCarburantes ≠ .contribuyente := by decide

/-- [L8/1991 18bis.B.4] ¿Hay derecho a la devolución del gravamen de los carburantes? En las mismas
circunstancias en que se produciría la devolución de las cuotas del Impuesto sobre Hidrocarburos. -/
def hayDerechoALaDevolucionDelGravamenDeLosCarburantes
    (concurrenLasCircunstanciasDelImpuestoSobreHidrocarburos : Bool) : Bool :=
  concurrenLasCircunstanciasDelImpuestoSobreHidrocarburos

/-- [L8/1991 18bis.B.4] Con las circunstancias del Impuesto sobre Hidrocarburos hay devolución. -/
theorem con_las_circunstancias_del_impuesto_sobre_hidrocarburos_hay_devolucion :
    hayDerechoALaDevolucionDelGravamenDeLosCarburantes true = true := by decide

/-! ## Cuota tributaria (art. 19) -/

/-- [L8/1991 19] La cuota es el resultado de aplicar a la base imponible el tipo de gravamen que
corresponda. -/
def cuota (baseImponible : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos baseImponible tipo

example : cuota (euros 1000) 500 = euros 50 := by decide
example : cuota (euros 1000) 50 = euros 5 := by decide
example : cuota (euros 1000) 1000 = euros 100 := by decide

/-- [L8/1991 19] Con un tipo del 5 por 100, una base de 1.000 euros da una cuota de 50 euros. -/
theorem la_cuota_al_cinco_por_ciento_de_mil_euros_es_cincuenta : cuota (euros 1000) 500 = euros 50 := by
  decide

/-- [L8/1991 19] Un tipo de cero no genera cuota. -/
theorem un_tipo_de_cero_no_genera_cuota (base : Centimos) : cuota base 0 = 0 := by
  unfold cuota aplicarPuntosBasicos
  simp

/-- [L8/1991 19] Con el tipo máximo del art. 18 la cuota no supera la base. -/
theorem la_cuota_no_supera_la_base (base : Centimos) : cuota base tipoMaximo ≤ base := by
  unfold cuota aplicarPuntosBasicos tipoMaximo
  exact Nat.div_le_of_le_mul (m := base * 1000) (k := 10000) (n := base)
    (by rw [Nat.mul_comm 10000 base]; exact Nat.mul_le_mul_left base (by decide : 1000 ≤ 10000))

/-- [L8/1991 19] Cuanto mayor es el tipo, mayor o igual es la cuota. -/
theorem un_tipo_mayor_da_una_cuota_no_menor (base : Centimos) {tipoMenor tipoMayor : PuntosBasicos}
    (h : tipoMenor ≤ tipoMayor) : cuota base tipoMenor ≤ cuota base tipoMayor := by
  unfold cuota aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [L8/1991 15.2] [L8/1991 19] La cuota se calcula sobre la base que ya incorpora el gravamen
complementario: 100 euros más 10 de gravamen al 5 por 100 son 5,50 euros. -/
theorem la_cuota_se_calcula_sobre_la_base_con_el_gravamen :
    cuota (baseImponible (euros 100) (euros 10)) 500 = euros 5 + 50 := by decide

/-! ## Deducciones y devoluciones (art. 20) -/

/-- [L8/1991 20] Datos de una cuota soportada por el sujeto pasivo. -/
structure CuotaSoportada where
  /-- [L8/1991 20.1] La cuota se soporta por repercusión directa o se satisface en la adquisición o
  importación de bienes. -/
  esDeUnaAdquisicionOImportacionDeBienes : Bool := true
  /-- [L8/1991 20.1] Los bienes se utilizan en las actividades de producción o elaboración de la letra a)
  del art. 3. -/
  seUtilizaEnLaProduccionOElaboracion : Bool := true
  /-- [L8/1991 20.1] Los bienes se exportan definitivamente al resto del territorio nacional o al
  extranjero. -/
  seExportaDefinitivamente : Bool := false
  /-- [L8/1991 20.1, párrafo 2] La exportación resulta exenta conforme al art. 8. -/
  laExportacionEstaExenta : Bool := false
  /-- [L8/1991 20.1, párrafo 3] La cuota cumple las exigencias, limitaciones y restricciones que la
  legislación común del IVA impone para la deducción de las cuotas soportadas. -/
  cumpleLasExigenciasDeLaLegislacionComunDelIVA : Bool := true
  /-- [L8/1991 20.3] La cuota se soporta en relación con entregas de bienes inmuebles. -/
  enRelacionConEntregasDeBienesInmuebles : Bool := false
  /-- [L8/1991 20.3] La cuota se soporta en relación con prestaciones de servicios. -/
  enRelacionConPrestacionesDeServicios : Bool := false
  /-- [L8/1991 20.3] La cuota se soporta en relación con el consumo de energía eléctrica. -/
  enRelacionConElConsumoDeEnergiaElectrica : Bool := false
  /-- [L8/1991 20.3] La cuota es de uno de los gravámenes complementarios del art. 18 bis. -/
  esDeUnGravamenComplementario : Bool := false
  deriving Repr, DecidableEq

/-- [L8/1991 20.3] ¿Está la cuota en alguna de las clases que el apartado 3 excluye de la deducción?
Las entregas de bienes inmuebles, las prestaciones de servicios, el consumo de energía eléctrica y los
gravámenes complementarios. -/
def estaExcluidaDeLaDeduccion (d : CuotaSoportada) : Bool :=
  d.enRelacionConEntregasDeBienesInmuebles || d.enRelacionConPrestacionesDeServicios ||
    d.enRelacionConElConsumoDeEnergiaElectrica || d.esDeUnGravamenComplementario

/-- [L8/1991 20.1] [L8/1991 20.1, párrafo 3] [L8/1991 20.3] ¿Es deducible la cuota? Solo si se
soporta en una adquisición o importación de bienes afectos a la producción o a la exportación definitiva,
si cumple las exigencias que la legislación común del IVA impone para deducir, si no está en las
exclusiones del apartado 3 y si, cuando la exportación no está exenta, tampoco se deduce. -/
def deducibleLaCuota (d : CuotaSoportada) : Bool :=
  d.esDeUnaAdquisicionOImportacionDeBienes && !estaExcluidaDeLaDeduccion d &&
    d.cumpleLasExigenciasDeLaLegislacionComunDelIVA &&
    (d.seUtilizaEnLaProduccionOElaboracion || d.seExportaDefinitivamente) &&
    !(d.seExportaDefinitivamente && !d.laExportacionEstaExenta)

example : deducibleLaCuota {} = true := by decide
example : ¬ deducibleLaCuota { enRelacionConPrestacionesDeServicios := true } := by decide

/-- [L8/1991 20.1] La cuota de un bien afecto a la producción o elaboración es deducible. -/
theorem la_cuota_de_un_bien_afecto_a_la_produccion_es_deducible :
    deducibleLaCuota {} = true := by decide

/-- [L8/1991 20.1, párrafo 3] La cuota que no cumple las exigencias de la legislación común del IVA no es
deducible, aunque se haya soportado en la adquisición de un bien afecto a la producción. -/
theorem sin_las_exigencias_del_iva_no_hay_deduccion :
    ¬ deducibleLaCuota { cumpleLasExigenciasDeLaLegislacionComunDelIVA := false } := by decide

/-- [L8/1991 20.3] La cuota soportada en relación con una prestación de servicios no es deducible en
ningún caso. -/
theorem una_cuota_de_servicios_no_es_deducible_nunca (d : CuotaSoportada)
    (h : d.enRelacionConPrestacionesDeServicios = true) : deducibleLaCuota d = false := by
  simp [deducibleLaCuota, estaExcluidaDeLaDeduccion, h]

/-- [L8/1991 20.3] La cuota del consumo de energía eléctrica no es deducible. -/
theorem la_cuota_de_la_electricidad_no_es_deducible :
    ¬ deducibleLaCuota { enRelacionConElConsumoDeEnergiaElectrica := true } := by decide

/-- [L8/1991 20.3] La cuota de una entrega de bien inmueble no es deducible. -/
theorem la_cuota_de_un_inmueble_no_es_deducible :
    ¬ deducibleLaCuota { enRelacionConEntregasDeBienesInmuebles := true } := by decide

/-- [L8/1991 20.3] La cuota de un gravamen complementario no es deducible. -/
theorem la_cuota_de_un_gravamen_complementario_no_es_deducible :
    ¬ deducibleLaCuota { esDeUnGravamenComplementario := true } := by decide

/-- [L8/1991 20.1] La exportación definitiva exenta permite deducir la cuota soportada. -/
theorem la_cuota_de_una_exportacion_exenta_es_deducible :
    deducibleLaCuota { seUtilizaEnLaProduccionOElaboracion := false,
                       seExportaDefinitivamente := true, laExportacionEstaExenta := true } := by decide

/-- [L8/1991 20.1, párrafo 2] [L8/1991 8.2] La exportación que no resulta exenta —la destinada a
tiendas libres de impuestos— no permite deducir la cuota. -/
theorem la_cuota_de_una_exportacion_no_exenta_no_es_deducible :
    ¬ deducibleLaCuota { seUtilizaEnLaProduccionOElaboracion := false,
                         seExportaDefinitivamente := true, laExportacionEstaExenta := false } := by decide

/-- [L8/1991 20.1] La cuota de un bien que no se afecta a la producción ni se exporta no es deducible.
-/
theorem la_cuota_de_un_bien_no_afecto_no_es_deducible :
    ¬ deducibleLaCuota { seUtilizaEnLaProduccionOElaboracion := false } := by decide

/-- [L8/1991 20.1] La cuota satisfecha en una importación de bienes afectos a la producción es
deducible, igual que la soportada por repercusión. -/
theorem la_cuota_de_la_importacion_de_un_bien_afecto_es_deducible :
    deducibleLaCuota { esDeUnaAdquisicionOImportacionDeBienes := true } := by decide

/-- [L8/1991 20.2] Saldo a favor a 31 de diciembre: lo que las cuotas deducibles exceden de las
devengadas. -/
def saldoAFavor (cuotasDeducibles cuotasDevengadas : Centimos) : Centimos :=
  cuotasDeducibles - cuotasDevengadas

/-- [L8/1991 20.2] ¿Nace el derecho a la devolución del saldo? Solo si las cuotas deducibles exceden de
las devengadas. -/
def hayDerechoALaDevolucionDelSaldo (cuotasDeducibles cuotasDevengadas : Centimos) : Bool :=
  cuotasDevengadas < cuotasDeducibles

/-- [L8/1991 20.2] El saldo a favor es la diferencia entre lo deducible y lo devengado. -/
theorem el_saldo_a_favor_es_la_diferencia :
    saldoAFavor (euros 150) (euros 100) = euros 50 := by decide

/-- [L8/1991 20.2] Sin exceso de cuotas deducibles no hay saldo que devolver. -/
theorem sin_exceso_no_hay_devolucion_del_saldo :
    hayDerechoALaDevolucionDelSaldo (euros 100) (euros 150) = false := by decide

/-- [L8/1991 20.2] Con exceso de cuotas deducibles nace el derecho a la devolución. -/
theorem con_exceso_nace_el_derecho_a_la_devolucion :
    hayDerechoALaDevolucionDelSaldo (euros 150) (euros 100) = true := by decide

/-- [L8/1991 20.2] La devolución del saldo requiere saldo positivo a 31 de diciembre. -/
theorem el_saldo_cero_no_da_derecho_a_devolucion :
    hayDerechoALaDevolucionDelSaldo (euros 100) (euros 100) = false := by decide

/-- [L8/1991 20.4] ¿Se acredita la exportación a efectos de la deducción o devolución? Conforme a los
requisitos que se establezcan en la Ordenanza Fiscal. -/
def seAcreditaLaExportacion (seAcreditaConformeALaOrdenanzaFiscal : Bool) : Bool :=
  seAcreditaConformeALaOrdenanzaFiscal

/-- [L8/1991 20.4] Sin acreditar la exportación conforme a la Ordenanza no hay deducción ni devolución.
-/
theorem sin_acreditar_la_exportacion_no_hay_devolucion :
    seAcreditaLaExportacion false = false := by decide

/-- [L8/1991 20.3] [L8/1991 18bis.A.6] [L8/1991 18bis.B.4] La cuota del gravamen complementario no se
deduce, pero da derecho a devolución por la vía del art. 18 bis. -/
theorem el_gravamen_no_se_deduce_pero_se_devuelve :
    deducibleLaCuota { esDeUnGravamenComplementario := true } = false ∧
      hayDerechoALaDevolucionDelGravamenDelTabaco true = true ∧
        hayDerechoALaDevolucionDelGravamenDeLosCarburantes true = true := by
  decide

/-! ## Obligaciones de los sujetos pasivos (art. 21) -/

/-- [L8/1991 21] Obligaciones de los sujetos pasivos. -/
inductive ObligacionDelSujetoPasivo where
  /-- [L8/1991 21.1.a] Presentar declaraciones de comienzo, modificación y cese de actividades. -/
  | declaracionesDeComienzoModificacionYCese
  /-- [L8/1991 21.1.b] Llevar la contabilidad en la forma que se determine. -/
  | llevarContabilidad
  /-- [L8/1991 21.1.c] Expedir y entregar facturas de sus operaciones. -/
  | expedirYEntregarFacturas
  /-- [L8/1991 21.1.d] Presentar las declaraciones y liquidaciones de cada período. -/
  | presentarDeclaracionesYLiquidaciones
  /-- [L8/1991 21.1.e] Presentar al Ayuntamiento la información de sus operaciones con terceros cuando
  sea requerido. -/
  | informarAlAyuntamientoCuandoSeaRequerido
  deriving Repr, DecidableEq

/-- [L8/1991 21.1] Las cinco obligaciones de los sujetos pasivos empresarios. -/
def obligacionesDelEmpresario : List ObligacionDelSujetoPasivo :=
  [.declaracionesDeComienzoModificacionYCese, .llevarContabilidad, .expedirYEntregarFacturas,
   .presentarDeclaracionesYLiquidaciones, .informarAlAyuntamientoCuandoSeaRequerido]

/-- [L8/1991 21.2] Los sujetos pasivos no empresarios solo están obligados a presentar las
correspondientes declaraciones y liquidaciones. -/
def obligacionesDelNoEmpresario : List ObligacionDelSujetoPasivo :=
  [.presentarDeclaracionesYLiquidaciones]

/-- [L8/1991 21.1] [L8/1991 21.2] Obligaciones del sujeto pasivo según sea empresario o no. -/
def obligacionesDelSujetoPasivo (esEmpresario : Bool) : List ObligacionDelSujetoPasivo :=
  if esEmpresario then obligacionesDelEmpresario else obligacionesDelNoEmpresario

/-- [L8/1991 21.2] El sujeto pasivo no empresario solo tiene la obligación de presentar declaraciones y
liquidaciones. -/
theorem el_no_empresario_solo_presenta_declaraciones (o : ObligacionDelSujetoPasivo)
    (h : o ∈ obligacionesDelSujetoPasivo false) : o = .presentarDeclaracionesYLiquidaciones := by
  simpa [obligacionesDelSujetoPasivo, obligacionesDelNoEmpresario] using h

/-- [L8/1991 21.2] El sujeto pasivo no empresario no está obligado a llevar contabilidad. -/
theorem el_no_empresario_no_lleva_contabilidad :
    .llevarContabilidad ∉ obligacionesDelSujetoPasivo false := by decide

/-- [L8/1991 21.1.b] El sujeto pasivo empresario sí está obligado a llevar contabilidad. -/
theorem el_empresario_lleva_contabilidad :
    .llevarContabilidad ∈ obligacionesDelSujetoPasivo true := by decide

/-- [L8/1991 21.2] Las obligaciones del no empresario son un subconjunto de las del empresario. -/
theorem las_obligaciones_del_no_empresario_estan_entre_las_del_empresario
    (o : ObligacionDelSujetoPasivo) (h : o ∈ obligacionesDelSujetoPasivo false) :
    o ∈ obligacionesDelSujetoPasivo true := by
  rw [el_no_empresario_solo_presenta_declaraciones o h]
  decide

/-- [L8/1991 21.1.e] La obligación de informar solo existe cuando el sujeto pasivo es requerido. -/
theorem informar_solo_cuando_se_requiere :
    .informarAlAyuntamientoCuandoSeaRequerido ∈ obligacionesDelSujetoPasivo true := by decide

/-! ## Liquidación (art. 22) -/

/-- [L8/1991 22.1] ¿Puede la Administración practicar liquidaciones provisionales de oficio? El precepto
lo permite. -/
def admiteLiquidacionesProvisionalesDeOficio : Bool := true

/-- [L8/1991 22.2] ¿Puede la Ciudad exigir el impuesto en régimen de autoliquidación? El precepto lo
permite. -/
def admiteLaAutoliquidacion : Bool := true

/-- [L8/1991 22.1] La liquidación provisional de oficio es posible. -/
theorem la_liquidacion_provisional_de_oficio_es_posible :
    admiteLiquidacionesProvisionalesDeOficio = true := by decide

/-- [L8/1991 22.2] La autoliquidación es posible. -/
theorem la_autoliquidacion_es_posible : admiteLaAutoliquidacion = true := by decide

/-- [L8/1991 22.3] Días de aplazamiento del pago del impuesto de la importación: 90 desde la
introducción de las mercancías, y solo si, a juicio de la Administración o de los órganos gestores,
queda suficientemente garantizada la deuda; sin garantía no hay aplazamiento. -/
def diasDeAplazamientoDelPagoEnLaImportacion (quedaSuficientementeGarantizadaLaDeuda : Bool) : Nat :=
  if quedaSuficientementeGarantizadaLaDeuda then 90 else 0

/-- [L8/1991 22.3] Plazo máximo de aplazamiento del pago en la importación. -/
def plazoMaximoDePagoEnLaImportacion (quedaSuficientementeGarantizadaLaDeuda : Bool) : Plazo :=
  Plazo.dias (diasDeAplazamientoDelPagoEnLaImportacion quedaSuficientementeGarantizadaLaDeuda)

/-- [L8/1991 22.3] ¿Se paga el impuesto de la importación dentro de lo que el precepto permite? Con la
deuda garantizada, dentro de los 90 días siguientes a la introducción de las mercancías; sin garantía,
con anterioridad al acto administrativo de despacho o a la entrada de las mercancías en el territorio de
sujeción, que el precepto enuncia como alternativas. -/
def pagaEnPlazoElImpuestoDeLaImportacion (quedaSuficientementeGarantizadaLaDeuda : Bool)
    (introduccion pago actoDeDespacho entradaDeLasMercancias : Dia) : Prop :=
  match quedaSuficientementeGarantizadaLaDeuda with
  | true => DentroDeDias introduccion pago 90
  | false => pago < actoDeDespacho ∨ pago < entradaDeLasMercancias

instance (garantizada : Bool) (introduccion pago actoDeDespacho entradaDeLasMercancias : Dia) :
    Decidable (pagaEnPlazoElImpuestoDeLaImportacion garantizada introduccion pago actoDeDespacho
      entradaDeLasMercancias) := by
  unfold pagaEnPlazoElImpuestoDeLaImportacion
  cases garantizada <;> infer_instance

/-- [L8/1991 22.3] Con la deuda garantizada, el pago el día 90 desde la introducción está en plazo. -/
theorem con_garantia_el_dia_noventa_esta_en_plazo :
    pagaEnPlazoElImpuestoDeLaImportacion true 0 90 100 100 := by decide

/-- [L8/1991 22.3] Con la deuda garantizada, el pago el día 91 ya está fuera de plazo. -/
theorem con_garantia_el_dia_noventa_y_uno_no_esta_en_plazo :
    ¬ pagaEnPlazoElImpuestoDeLaImportacion true 0 91 100 100 := by decide

/-- [L8/1991 22.3] Sin garantía, el pago el mismo día del despacho y de la entrada de las mercancías no
está en plazo: ha de ser anterior a una u otra. -/
theorem sin_garantia_el_pago_el_dia_del_despacho_no_esta_en_plazo :
    ¬ pagaEnPlazoElImpuestoDeLaImportacion false 0 5 5 5 := by decide

/-- [L8/1991 22.3] Sin garantía, el pago el día anterior al despacho está en plazo. -/
theorem sin_garantia_el_pago_el_dia_anterior_esta_en_plazo :
    pagaEnPlazoElImpuestoDeLaImportacion false 0 4 5 5 := by decide

/-- [L8/1991 22.3] Sin garantía también se paga en plazo antes de la entrada de las mercancías en el
territorio de sujeción, aunque el acto de despacho sea posterior: el precepto da las dos alternativas. -/
theorem sin_garantia_el_pago_anterior_a_la_entrada_esta_en_plazo :
    pagaEnPlazoElImpuestoDeLaImportacion false 0 4 10 5 := by decide

/-- [L8/1991 22.3] Sin garantía, el pago posterior al acto de despacho y a la entrada de las mercancías
está fuera de plazo. -/
theorem sin_garantia_el_pago_posterior_a_los_dos_no_esta_en_plazo :
    ¬ pagaEnPlazoElImpuestoDeLaImportacion false 0 6 5 5 := by decide

/-- [L8/1991 22.3] El aplazamiento es de 90 días con garantía y de ninguno sin ella. -/
theorem el_aplazamiento_es_de_noventa_dias_con_garantia :
    plazoMaximoDePagoEnLaImportacion true = Plazo.dias 90 ∧
      plazoMaximoDePagoEnLaImportacion false = Plazo.dias 0 := by
  decide

/-! ## Infracciones y sanciones (art. 23) -/

/-- [L8/1991 23] Carácter con que se aplica el régimen de infracciones y sanciones. -/
inductive CaracterDelRegimenSancionador where
  | general
  | especial
  deriving Repr, DecidableEq

/-- [L8/1991 23] Normas del régimen de infracciones y sanciones. -/
inductive NormaDelRegimenSancionador where
  /-- [L8/1991 23] La Ley 58/2003, de 17 de diciembre, General Tributaria, y las disposiciones que la
  complementan y desarrollan. -/
  | leyGeneralTributaria
  /-- [L8/1991 23] La Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido. -/
  | leyDelIVA
  deriving Repr, DecidableEq

/-- [L8/1991 23] Norma aplicable: con carácter general la Ley General Tributaria y con carácter especial
la Ley del IVA. -/
def normaDelRegimenSancionador : CaracterDelRegimenSancionador → NormaDelRegimenSancionador
  | .general => .leyGeneralTributaria
  | .especial => .leyDelIVA

/-- [L8/1991 23] Con carácter general rige la Ley General Tributaria. -/
theorem con_caracter_general_rige_la_ley_general_tributaria :
    normaDelRegimenSancionador .general = .leyGeneralTributaria := by decide

/-- [L8/1991 23] Con carácter especial rige la Ley del IVA. -/
theorem con_caracter_especial_rige_la_ley_del_iva :
    normaDelRegimenSancionador .especial = .leyDelIVA := by decide

/-- [L8/1991 23] Las dos normas del régimen sancionador son distintas: no se aplica la misma con los dos
caracteres. -/
theorem las_dos_normas_del_regimen_sancionador_son_distintas :
    normaDelRegimenSancionador .general ≠ normaDelRegimenSancionador .especial := by decide

/-! ## Administración competente (art. 24) -/

/-- [L8/1991 24, párrafo 1] Funciones cuya competencia atribuye el precepto a los Ayuntamientos de
Ceuta y Melilla. -/
inductive FuncionTributaria where
  | gestion
  | liquidacion
  | recaudacion
  | inspeccion
  | revisionDeLosActosDictados
  deriving Repr, DecidableEq

/-- [L8/1991 24, párrafo 1] [L8/1991 24, párrafo 3] [L8/1991 18bis.A.5] [L8/1991 18bis.B.3]
Administraciones que intervienen en el impuesto. -/
inductive Administracion where
  /-- [L8/1991 24, párrafo 1] El Ayuntamiento de la Ciudad. -/
  | ayuntamiento (ciudad : Ciudad)
  /-- [L8/1991 24, párrafo 3] La Administración Tributaria del Estado, que puede convenir la
  colaboración. -/
  | administracionTributariaDelEstado
  /-- [L8/1991 18bis.A.5] El Departamento de Aduanas e Impuestos Especiales, que autoriza y controla los
  depósitos fiscales de los gravámenes complementarios. -/
  | departamentoDeAduanasEImpuestosEspeciales
  deriving Repr, DecidableEq

/-- [L8/1991 24, párrafo 1] ¿A quién corresponde cada función? A la gestión, la liquidación, la
recaudación y la inspección del impuesto, así como a la revisión de los actos dictados en su aplicación,
corresponde el Ayuntamiento de la Ciudad. -/
def administracionCompetente (ciudad : Ciudad) (_funcion : FuncionTributaria) : Administracion :=
  .ayuntamiento ciudad

/-- [L8/1991 24, párrafo 1] La gestión del impuesto en Ceuta corresponde al Ayuntamiento de Ceuta. -/
theorem la_gestion_de_ceuta_corresponde_a_ceuta (funcion : FuncionTributaria) :
    administracionCompetente .ceuta funcion = .ayuntamiento .ceuta := by rfl

/-- [L8/1991 24, párrafo 1] La revisión de los actos dictados en Melilla corresponde al Ayuntamiento de
Melilla, no al de Ceuta. -/
theorem la_revision_de_melilla_corresponde_a_melilla :
    administracionCompetente .melilla .revisionDeLosActosDictados ≠
      administracionCompetente .ceuta .revisionDeLosActosDictados := by
  decide

/-- [L8/1991 24, párrafo 3] ¿Cabe convenir un régimen de colaboración entre la Administración Tributaria
del Estado y el Ayuntamiento para la exacción del impuesto? El precepto lo permite al amparo del art. 8
de la Ley 39/1988. -/
def cabeConvenioDeColaboracion : Bool := true

/-- [L8/1991 24, párrafo 3] El convenio de colaboración es posible. -/
theorem el_convenio_de_colaboracion_es_posible : cabeConvenioDeColaboracion = true := by decide

/-! ## Ordenanzas fiscales (art. 25) -/

/-- [L8/1991 25] Ordenanza fiscal de la Ciudad, con las cuantías que la Ley deja a su potestad
reglamentaria y que este módulo contrasta. -/
structure Ordenanza where
  /-- [L8/1991 18.1] Tipo aplicable a la producción o elaboración. -/
  tipoDeProduccionOElaboracion : PuntosBasicos := 500
  /-- [L8/1991 18.2] Tipo aplicable a la importación de bienes muebles corporales. -/
  tipoDeImportacion : PuntosBasicos := 500
  /-- [L8/1991 9] Cuantía de la importación en régimen de viajeros. -/
  cuantiaDeLaImportacionEnRegimenDeViajeros : Centimos := 9015
  /-- [L8/1991 18bis.A] Tipos del gravamen complementario del tabaco. -/
  tiposDelTabaco : TiposDelTabaco := {}
  /-- [L8/1991 18bis.B] Tipos del gravamen complementario de los carburantes. -/
  tiposDeCarburantes : TiposDeCarburantes := {}
  /-- [L8/1991 18bis.B.2] Tipos del Impuesto sobre Hidrocarburos con los que se compara el tope: los del
  uso al que la Ordenanza destina cada producto. -/
  tiposDelImpuestoSobreHidrocarburos : TiposDeCarburantes := {}
  deriving Repr, DecidableEq

/-- [L8/1991 25] [L8/1991 18.1] [L8/1991 18.2] [L8/1991 9] [L8/1991 18bis.A.4] [L8/1991 18bis.B.2] ¿Es
válida la Ordenanza? Ha de sujetarse a los límites que la Ley fija: los tipos dentro de la horquilla y
armónicos entre producción e importación, la cuantía de viajeros no por debajo de 90,15 euros, los
tipos del tabaco dentro de su margen y los de los carburantes sin exceder del impuesto especial. -/
def valida (o : Ordenanza) : Prop :=
  DentroDeLaHorquilla o.tipoDeProduccionOElaboracion ∧
    DentroDeLaHorquilla o.tipoDeImportacion ∧
      TiposArmonicos o.tipoDeProduccionOElaboracion o.tipoDeImportacion ∧
        CuantiaValidaEnRegimenDeViajeros o.cuantiaDeLaImportacionEnRegimenDeViajeros ∧
          o.tiposDelTabaco.validos ∧
            NoExcedenLosDelImpuestoSobreHidrocarburos o.tiposDeCarburantes
              o.tiposDelImpuestoSobreHidrocarburos

instance (o : Ordenanza) : Decidable (valida o) := by
  unfold valida
  infer_instance

/-- [L8/1991 25] La Ordenanza que se atiene a todos los límites legales es válida. -/
theorem la_ordenanza_que_respeta_los_limites_es_valida : valida {} := by decide

/-- [L8/1991 18.1] Una Ordenanza con un tipo del 10,1 por 100 no es válida. -/
theorem una_ordenanza_con_un_tipo_del_diez_coma_uno_por_ciento_no_es_valida :
    ¬ valida { tipoDeProduccionOElaboracion := 1010, tipoDeImportacion := 1010 } := by decide

/-- [L8/1991 18.1] Una Ordenanza con un tipo del 0,4 por 100 no es válida. -/
theorem una_ordenanza_con_un_tipo_del_cero_coma_cuatro_no_es_valida :
    ¬ valida { tipoDeProduccionOElaboracion := 40, tipoDeImportacion := 40 } := by decide

/-- [L8/1991 18.2] Una Ordenanza que distingue la producción de la importación no es válida. -/
theorem una_ordenanza_que_distingue_produccion_e_importacion_no_es_valida :
    ¬ valida { tipoDeProduccionOElaboracion := 500, tipoDeImportacion := 800 } := by decide

/-- [L8/1991 9] Una Ordenanza que baja la cuantía de viajeros de los 90,15 euros no es válida. -/
theorem una_ordenanza_con_cuantia_de_viajeros_insuficiente_no_es_valida :
    ¬ valida { cuantiaDeLaImportacionEnRegimenDeViajeros := 9014 } := by decide

/-- [L8/1991 18bis.A.4] Una Ordenanza con el tipo del tabaco por debajo del mínimo no es válida. -/
theorem una_ordenanza_con_el_tabaco_por_debajo_del_minimo_no_es_valida :
    ¬ valida { tiposDelTabaco := { cigarrillosProporcional := 3599 } } := by decide

/-- [L8/1991 18bis.A.4] Una Ordenanza que reduce el tipo del tabaco hasta el mínimo sí es válida. -/
theorem una_ordenanza_con_el_tabaco_en_el_minimo_es_valida :
    valida { tiposDelTabaco := { cigarrillosProporcional := 3600,
                                 cigarrillosEspecificoPorMil := 300,
                                 cigarrosYCigarritos := 850, picaduraParaLiar := 2500,
                                 demasLabores := 1500 } } := by decide

/-- [L8/1991 18bis.B.2] Una Ordenanza con un gravamen de carburantes mayor que el impuesto especial no
es válida. -/
theorem una_ordenanza_con_carburante_por_encima_del_impuesto_especial_no_es_valida :
    ¬ valida { tiposDeCarburantes := { gasolina := 50 },
               tiposDelImpuestoSobreHidrocarburos := { gasolina := 40 } } := by decide

/-- [L8/1991 18bis.B.2] Una Ordenanza que fija el gravamen de los carburantes igual al impuesto especial
es válida. -/
theorem una_ordenanza_con_carburante_igual_al_impuesto_especial_es_valida :
    valida { tiposDeCarburantes := { gasolina := 40 },
             tiposDelImpuestoSobreHidrocarburos := { gasolina := 40 } } := by decide

/-! ## Disposiciones (DT1, DT2, DT3, DD y DF) -/

/-- [L8/1991 DT1] [L8/1991 DT2] Tributo exigible en las Ciudades en cada momento. -/
inductive TributoExigible where
  /-- [L8/1991 DT1] El arbitrio a la entrada de mercancías que la Ley sustituye. -/
  | arbitrioALaEntradaDeMercancias
  /-- [L8/1991 DT1] El impuesto que establece la Ley. -/
  | impuesto
  deriving Repr, DecidableEq

/-- [L8/1991 DT1] Tributo exigible: el arbitrio a la entrada de mercancías hasta la fecha en que empiece
a aplicarse el impuesto, y el impuesto desde entonces. -/
def tributoExigible (diaDeAplicacionDelImpuesto dia : Dia) : TributoExigible :=
  if dia < diaDeAplicacionDelImpuesto then .arbitrioALaEntradaDeMercancias else .impuesto

/-- [L8/1991 DT1] Antes de la aplicación del impuesto se sigue exigiendo el arbitrio a la entrada de
mercancías. -/
theorem antes_de_la_aplicacion_se_exige_el_arbitrio :
    tributoExigible 100 99 = .arbitrioALaEntradaDeMercancias := by decide

/-- [L8/1991 DT1] Desde la fecha de aplicación se exige el impuesto y queda suprimido el arbitrio. -/
theorem desde_la_aplicacion_se_exige_el_impuesto : tributoExigible 100 100 = .impuesto := by decide

/-- [L8/1991 DT2] ¿Sigue exigible la deuda devengada con anterioridad a la supresión del arbitrio? -/
def sigueExigibleLaDeudaAnterior (devengadaAntesDeLaSupresion : Bool) : Bool :=
  devengadaAntesDeLaSupresion

/-- [L8/1991 DT2] Las deudas devengadas antes de la supresión siguen exigibles. -/
theorem las_deudas_anteriores_siguen_exigibles : sigueExigibleLaDeudaAnterior true = true := by decide

/-! ### Disposición transitoria tercera: vehículos pendientes de matriculación -/

/-- [L8/1991 DT3] Datos de un vehículo de tracción mecánica, embarcación o aeronave importado en las
Ciudades. -/
structure VehiculoImportado where
  /-- [L8/1991 DT3] Había cumplido las formalidades de importación antes del 1 de enero de 2013. -/
  formalidadesDeImportacionCumplidasAntesDelPrimeroDeEneroDe2013 : Bool := true
  /-- [L8/1991 DT3] Está pendiente de matriculación en Ceuta o Melilla. -/
  pendienteDeMatriculacion : Bool := true
  deriving Repr, DecidableEq

/-- [L8/1991 DT3] ¿Devenga el impuesto al matricularse en lugar de con la importación? Solo el vehículo
que ya había cumplido las formalidades de importación antes del 1 de enero de 2013 y sigue pendiente de
matriculación. -/
def devengaAlMatricularse (v : VehiculoImportado) : Bool :=
  v.formalidadesDeImportacionCumplidasAntesDelPrimeroDeEneroDe2013 && v.pendienteDeMatriculacion

/-- [L8/1991 DT3] El vehículo importado antes de 2013 y pendiente de matriculación devenga al
matricularse. -/
theorem el_vehiculo_pendiente_devenga_al_matricularse : devengaAlMatricularse {} = true := by decide

/-- [L8/1991 DT3] El vehículo que no había cumplido las formalidades antes de 2013 no se acoge a la
regla: devengó con la importación. -/
theorem el_vehiculo_no_importado_antes_de_2013_no_se_acoge :
    devengaAlMatricularse { formalidadesDeImportacionCumplidasAntesDelPrimeroDeEneroDe2013 := false } =
      false := by decide

/-- [L8/1991 DT3] El vehículo ya matriculado tampoco se acoge a la regla. -/
theorem el_vehiculo_ya_matriculado_no_se_acoge :
    devengaAlMatricularse { pendienteDeMatriculacion := false } = false := by decide


/-- [L8/1991 DD.1] ¿Quedan derogadas las disposiciones legales y reglamentarias que regulan el arbitrio
a la entrada de mercancías? -/
def quedanDerogadasLasDisposicionesDelArbitrio : Bool := true

/-- [L8/1991 DD.1] El arbitrio a la entrada de mercancías queda derogado. -/
theorem el_arbitrio_antiguo_queda_derogado : quedanDerogadasLasDisposicionesDelArbitrio = true := by
  decide

/-- [L8/1991 DD.2] La derogación se entiende sin perjuicio de las disposiciones transitorias: el arbitrio
queda derogado y, a la vez, las deudas anteriores siguen exigiéndose. -/
theorem la_derogacion_no_borra_las_deudas_anteriores :
    quedanDerogadasLasDisposicionesDelArbitrio = true ∧ sigueExigibleLaDeudaAnterior true = true := by
  decide

/-- [L8/1991 DF.1] ¿Está autorizado el Gobierno de la Nación para dictar las disposiciones necesarias
para el desarrollo y aplicación de la Ley? -/
def cabeDesarrolloReglamentarioDelGobierno : Bool := true

/-- [L8/1991 DF.1] El Gobierno puede dictar las disposiciones de desarrollo y aplicación. -/
theorem el_gobierno_puede_dictar_el_desarrollo : cabeDesarrolloReglamentarioDelGobierno = true := by
  decide

/-- [L8/1991 DF.2] La Ley entró en vigor el día siguiente al de su publicación. -/
def diaSiguienteAlDeLaPublicacion (publicacion : Dia) : Dia :=
  publicacion + 1

/-- [L8/1991 DF.2] La entrada en vigor es el día siguiente al de la publicación. -/
theorem la_entrada_en_vigor_es_el_dia_siguiente : diaSiguienteAlDeLaPublicacion 100 = 101 := by decide

/-- [L8/1991 DF.2] ¿Se aprueban y publican las Ordenanzas dentro de los seis meses siguientes a la
entrada en vigor? -/
def seApruebanLasOrdenanzasDentroDelPlazo (entradaEnVigor aprobacion : Dia) : Prop :=
  Calendario.naturales.DentroDeMeses entradaEnVigor aprobacion 6

instance (entradaEnVigor aprobacion : Dia) :
    Decidable (seApruebanLasOrdenanzasDentroDelPlazo entradaEnVigor aprobacion) := by
  unfold seApruebanLasOrdenanzasDentroDelPlazo
  infer_instance

/-- [L8/1991 DF.2] Aprobadas el último día de los seis meses, están en plazo. -/
theorem el_ultimo_dia_de_los_seis_meses_esta_en_plazo :
    seApruebanLasOrdenanzasDentroDelPlazo 0 180 := by decide

/-- [L8/1991 DF.2] Aprobadas un día después, están fuera de plazo. -/
theorem un_dia_despues_de_los_seis_meses_no_esta_en_plazo :
    ¬ seApruebanLasOrdenanzasDentroDelPlazo 0 181 := by decide

/-- [L8/1991 DF.2] El impuesto comienza a aplicarse a los treinta días de la publicación de las
Ordenanzas. -/
def diaDeAplicacionDelImpuesto (publicacionDeLaOrdenanza : Dia) : Dia :=
  publicacionDeLaOrdenanza + 30

/-- [L8/1991 DF.2] La aplicación del impuesto se difiere treinta días desde la publicación de la
Ordenanza. -/
theorem el_impuesto_se_aplica_a_los_treinta_dias : diaDeAplicacionDelImpuesto 10 = 40 := by decide

/-- [L8/1991 DF.2] Hasta el día de aplicación sigue rigiendo el arbitrio a la entrada de mercancías. -/
theorem hasta_la_aplicacion_sigue_el_arbitrio :
    tributoExigible (diaDeAplicacionDelImpuesto 10) 39 = .arbitrioALaEntradaDeMercancias := by decide

/-! ## Propuestas para el núcleo -/

/-!
La peseta es la unidad de dos cuantías de esta Ley —los 100 millones del art. 17.2 y los tipos
específicos del tabaco del art. 18 bis— y de otras normas ya formalizadas
(`LeyEspanola/ITPAJD/TransmisionesYActosJuridicos.lean` convierte los 2.000.000 de pesetas del art. 14.6
y `LeyEspanola/IVA/DeduccionesYProrrata.lean` las 500.000 del art. 108.Dos.5.º). Convendría un
`LeyEspanola/Nucleo/Importes.lean` con `Pesetas`, la paridad irrevocable de 166,386 pesetas por euro y
`pesetasACentimosDeEuro`, para que los tres módulos conviertan con la misma definición en vez de repetir
la cifra; este módulo no lo crea porque solo puede añadir su propio fichero.
-/

end LeyEspanola.FinanciacionCCAA.IPSICeutaYMelilla
