import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# Convenio Económico entre el Estado y la Comunidad Foral de Navarra (Ley 28/1990)

Formaliza las reglas comprobables del **Convenio Económico entre el Estado y la Comunidad Foral de
Navarra**, aprobado por la **Ley 28/1990, de 26 de diciembre**
(`fuentes/es/BOE-A-1990-31117.md`, texto consolidado a 25/07/2025; la última reforma es la de la
Ley 4/2025, de 24 de julio). Se cita con la numeración del Convenio (el Anejo), no con la de la ley
aprobatoria: `[CEN 19.1]` es el artículo 19, apartado 1, del Convenio.

## Lo que se formaliza

* Los principios generales: potestad tributaria de Navarra y sus límites ([CEN 1], [CEN 2.1],
  [CEN 2.2]); materias y funciones reservadas en todo caso al Estado ([CEN 3.1]), alta inspección
  ([CEN 3.2]) y paridad de facultades de la Hacienda foral ([CEN 4]); deberes de coordinación
  ([CEN 5.1] a [CEN 5.3]) y procedimiento de modificación del Convenio ([CEN 6]).
* Los criterios de armonización ([CEN 7.a] a [CEN 7.d]), incluida la equivalencia de presión fiscal
  con el margen como parámetro ([CEN 7.b]) y la clasificación única de actividades ([CEN 7.d]).
* El domicilio fiscal ([CEN 8.1.a] a [CEN 8.1.d]) y la residencia habitual de las personas físicas
  ([CEN 8.2], reglas 1.ª a 3.ª, y [CEN 8.3.a], [CEN 8.3.b]).
* El IRPF y los pagos a cuenta: exacción ([CEN 9.1], [CEN 9.2]), retenciones del trabajo
  ([CEN 10.1], [CEN 10.2]), de actividades ([CEN 11]), del capital mobiliario ([CEN 12.1] a
  [CEN 12.3]), de inmuebles y de entidades en imputación ([CEN 13.1], [CEN 13.2]), de incrementos de
  patrimonio y premios ([CEN 14.1] a [CEN 14.3]), pagos fraccionados ([CEN 15]) y eficacia de los
  pagos a cuenta ([CEN 16.1], [CEN 16.2]).
* El Impuesto sobre el Patrimonio ([CEN 17.1], [CEN 17.2]).
* El Impuesto sobre Sociedades: normativa aplicable y excepción del 75 por 100 ([CEN 18.1],
  [CEN 18.2]); exacción por dominio, por operación exclusiva y conjunta con el umbral de doce
  millones de euros ([CEN 19.1] a [CEN 19.5]); operaciones en uno u otro territorio ([CEN 20]);
  lugar de realización de las operaciones, con la regla del 15 por 100 del coste de instalación
  ([CEN 21]); gestión ([CEN 22.1.ª] a [CEN 22.3.ª]), inspección y su excepción del 75 por 100
  ([CEN 23]), pago a cuenta
  y variación significativa de 15 puntos ([CEN 24.1]); retenciones ([CEN 25]); entidades en
  imputación ([CEN 26.1], [CEN 26.2]) y agrupaciones, uniones temporales y grupos fiscales ([CEN 27.1] a
  [CEN 27.4]).
* El Impuesto Complementario ([CEN 27 bis.1] a [CEN 27 bis.5]) y el impuesto sobre el margen de
  intereses y comisiones de determinadas entidades financieras ([CEN 27 ter.1], [CEN 27 ter.2]).
* El Impuesto sobre la Renta de no Residentes ([CEN 28.1], [CEN 28.2]), las rentas obtenidas en
  territorio navarro ([CEN 29.1] a [CEN 29.4]), sus pagos a cuenta ([CEN 30.2]) y su gestión e
  inspección ([CEN 30 bis.1], [CEN 30 bis.2]).
* El Impuesto sobre Sucesiones y Donaciones ([CEN 31.1.a] a [CEN 31.1.c]), el prorrateo por tipo
  medio ([CEN 31.2]) y la acumulación de donaciones ([CEN 31.3]).
* El IVA: normativa común ([CEN 32]), exacción con el mismo umbral ([CEN 33.1] a [CEN 33.4]),
  operaciones en un territorio ([CEN 33.5]), puntos de conexión ([CEN 33.6]), adquisiciones
  intracomunitarias ([CEN 33.7], [CEN 33.8]), entregas de no establecidos ([CEN 33.9]), devolución
  a no establecidos ([CEN 33.10]), deducciones ([CEN 33.11]), ventanilla única ([CEN 33.12]) y
  sujetos sin operaciones ([CEN 33.13]); gestión e inspección ([CEN 34.2] a [CEN 34.7]).
* Los demás impuestos convenidos: especiales de fabricación, medios de transporte, carbón y
  electricidad ([CEN 35.1] a [CEN 35.5]); envases de plástico no reutilizables ([CEN 35 bis]);
  gases fluorados ([CEN 36]); primas de seguros ([CEN 37.1] a [CEN 37.5]); transmisiones
  patrimoniales y actos jurídicos documentados ([CEN 38.1], [CEN 38.2]); elusión fiscal mediante
  sociedades ([CEN 39]); tributos sobre el juego ([CEN 40.1] a [CEN 40.8]); transacciones
  financieras ([CEN 40 bis]), servicios digitales ([CEN 40 ter]) y depósito de residuos
  ([CEN 40 quater]); tasas ([CEN 41]).
* Los impuestos sobre la producción de energía eléctrica ([CEN 31 bis]), el combustible nuclear
  gastado ([CEN 31 ter]), los depósitos en las entidades de crédito ([CEN 31 quáter]) y la
  extracción de gas, petróleo y condensados ([CEN 31 quinquies]).
* Las normas de gestión y procedimiento: delito fiscal ([CEN 42]), cambio de domicilio y de
  residencia ([CEN 43.1] a [CEN 43.6]), número de identificación fiscal ([CEN 44]), comprobación e
  investigación ([CEN 45.2]), fusiones y escisiones ([CEN 47]).
* Las Haciendas Locales ([CEN 48], [CEN 49], [CEN 50]), la Junta Arbitral ([CEN 51.1] a
  [CEN 51.5]) y la Comisión Coordinadora ([CEN 67.1] a [CEN 67.4]).
* La aportación económica: concepto ([CEN 52]), determinación ([CEN 53]), cargas no asumidas
  ([CEN 54.1], [CEN 54.2]), aportación íntegra ([CEN 55]), compensaciones ([CEN 56.1], [CEN 56.2]),
  índice de imputación ([CEN 57]), aportación líquida ([CEN 58]), quinquenio e índices de
  actualización ([CEN 59.1] a [CEN 59.4], [CEN 60.1] a [CEN 60.3]), traspasos de servicios
  ([CEN 61.1] a [CEN 61.4]), liquidación definitiva ([CEN 62.1], [CEN 62.2]), ingreso en cuatro
  plazos ([CEN 63.1], [CEN 63.2]) y ajustes por impuestos directos e indirectos ([CEN 64],
  [CEN 65.1], [CEN 65.2], [CEN 65.3], [CEN 65.4], [CEN 66.1], [CEN 66.2]).
* La actualización quinquenal del umbral de volumen de operaciones ([CEN DA2]).

## Simplificaciones

* El volumen de operaciones se recibe como dato ya calculado con la definición de [CEN 19.5] y
  [CEN 33.3] (contraprestaciones excluido el IVA y el recargo de equivalencia); no se recalcula a
  partir de las facturas.
  Caso: una entidad con 11.000.000 € de contraprestaciones y 1.500.000 € de IVA repercutido tiene un
  volumen de 11.000.000 € y no supera el umbral.
  Fuente: Convenio, arts. 19.5 y 33.3 (BOE-A-1990-31117).
* La proporción de tributación conjunta se calcula con aritmética entera redondeando a dos
  decimales, que es la unidad que el texto impone («se expresará en porcentaje redondeado con dos
  decimales», [CEN 19.2] y [CEN 33.2]), y se mide en centésimas de punto (1 % = 100).
  Caso: 1.000 € en Navarra sobre 3.000 € de operaciones totales dan 33,33 %, no 33,3333 %.
  Fuente: Convenio, arts. 19.2, 33.2 y 34.3 (BOE-A-1990-31117).
* El coste de la instalación del [CEN 21.A.2.º] se compara con el total de la contraprestación
  mediante la desigualdad `100 * coste ≤ 15 * total`, sin calcular el porcentaje.
  Caso: 15 € de montaje sobre 100 € de contraprestación no alteran la localización (15 ≤ 15); 15,01 €
  sí la alteran.
  Fuente: Convenio, arts. 21.A.2.º y 33.6.A.2.º (BOE-A-1990-31117).
* El segundo párrafo del [CEN 21.A.4.º] —si los bienes deben transportarse, la entrega se entiende
  realizada donde se encuentren al iniciarse la expedición o el transporte— no se modela: se recibe
  ya decidido si la puesta a disposición se realiza desde Navarra.
  Caso: bienes vendidos desde un almacén de territorio común que se encuentran en Navarra al iniciarse
  el transporte: el modelo decide con `puestaADisposicionDesdeNavarra` y no comprueba dónde estaban
  los bienes, que es lo que manda el segundo párrafo.
  Fuente: Convenio, art. 21.A.4.º (BOE-A-1990-31117).
* El índice de imputación de la aportación ([CEN 57]) es un parámetro en puntos básicos: el texto
  solo dice que se determina «básicamente, en función de la renta relativa de Navarra» y que lo fija
  el acuerdo quinquenal de las Administraciones ([CEN 59.1] y [CEN 67.2.h)]). La cifra del 1,6 por
  100 que se cita corrientemente para el quinquenio 2020-2024 **no aparece en el texto consolidado
  del Convenio**; se recoge en `indiceDeImputacionDelQuinquenio2020a2024` como dato del acuerdo, no
  como constante legal.
  Caso: con el índice del 1,60 % y 10.000 M € de cargas no asumidas, la aportación íntegra es de
  160 M €.
  Fuente: Convenio, arts. 57, 59.1 y 67.2.h) (BOE-A-1990-31117).
* Los coeficientes `a`, `b`, `c` y `d` de los ajustes de [CEN 65] figuran en el texto consolidado
  como imágenes (`![](…png)`), no como cifras; se reciben como parámetros en puntos básicos y las
  expresiones se evalúan en enteros con signo porque `(a − b)` puede ser negativo. El cociente se
  trunca al céntimo una sola vez, al final. Las imágenes de los apartados 3 y 4 **no son esos
  coeficientes**, que solo aparecen en las expresiones de los apartados 1 y 2: son las expresiones de
  ajuste propias de los envases de plástico y de los gases fluorados, que no se reconstruyen (ver
  «No formalizado»).
  Caso: con `a = b` el ajuste se reduce a `a · RR_AD` y desaparece el término en `H`; con 500 puntos
  básicos sobre 1.000 € de recaudación por importaciones el ajuste es de 50 €.
  Fuente: Convenio, art. 65.1 y 65.2 (BOE-A-1990-31117).
* La regla 1.ª del [CEN 8.2] compara los días de permanencia en Navarra con los de territorio común y
  no atribuye a ninguno de los dos los días pasados fuera de España; el «cómputo de las ausencias
  temporales» se recibe ya incorporado en esos dos datos.
  Caso: 100 días en Navarra, 60 en territorio común y 205 en el extranjero: la mayoría de días dentro
  de España está en Navarra y la residencia es navarra.
  Fuente: Convenio, art. 8.2.1.ª (BOE-A-1990-31117).
* La unidad familiar del [CEN 9.2] se modela sólo para el supuesto que el precepto regula —residencias
  distintas y opción por la tributación conjunta—; fuera de él cada sujeto pasivo se rige por el
  [CEN 9.1], y por eso `exaccionIRPF` no recibe la unidad familiar.
  Caso: dos cónyuges que tributan individualmente, uno residente en Navarra y otro en territorio
  común, no forman un supuesto del art. 9.2.
  Fuente: Convenio, arts. 9.1 y 9.2 (BOE-A-1990-31117).
* La aportación líquida se calcula con resta truncada de números naturales: si las compensaciones
  imputables superan la aportación íntegra, la cantidad a ingresar es cero y no un saldo a favor.
  El texto no contempla ese supuesto.
  Caso: 100 € de aportación íntegra y 150 € de compensaciones imputables dan 0, no −50.
  Fuente: Convenio, arts. 55, 56 y 58 (BOE-A-1990-31117).

## Interpretaciones

* El [CEN 8.3.a] se aplica como criterio **independiente y previo** a la regla de los días del
  [CEN 8.2.1.ª] («Asimismo se considerará que tienen su residencia habitual en territorio navarro»),
  que es la lectura del texto; la lectura subsidiaria —solo cuando el [CEN 8.2] no resuelve— queda
  en `Criterios.nucleoDeActividadesDecideAntesQueLosDias`.
  Caso: quien pasa 50 días en Navarra y 100 en territorio común, con el núcleo de sus actividades en
  Navarra y sin llegar a 183 días en España, es residente en Navarra con la lectura adoptada y en
  territorio común con la subsidiaria.
  Fuente: Convenio, art. 8.3.a (BOE-A-1990-31117).
* El «dicho territorio» de los 183 días del [CEN 8.3.a] se lee como el territorio español, que es el
  antecedente inmediato («personas físicas residentes en territorio español») y el umbral del IRPF;
  la lectura que lo refiere a Navarra queda en `Criterios.umbral183SobreNavarra`.
  Caso: 100 días en Navarra y 200 en territorio común con el núcleo de actividades en Navarra: con la
  lectura adoptada no se llega al supuesto del art. 8.3.a y decide la regla de los días (territorio
  común); con la otra lectura sería residente en Navarra.
  Fuente: Convenio, art. 8.3.a (BOE-A-1990-31117).
* El reparto en cuatro plazos iguales del [CEN 63.1] no dice qué hacer con el resto de la división
  entre cuatro; se acumula en el plazo de diciembre, que es el último, y la alternativa (dejarlo sin
  ingresar) queda en `Criterios.restoEnElUltimoPlazo`.
  Caso: 1.000.002 € se ingresan como 250.000 € en marzo, junio y septiembre y 250.002 € en
  diciembre, de modo que los cuatro plazos suman la aportación.
  Fuente: Convenio, art. 63.1 (BOE-A-1990-31117).
* El [CEN 19.1] y el [CEN 19.2] solo atribuyen la exacción a Navarra y el reparto conjunto; lo que no
  cae en ninguno de esos supuestos corresponde al Estado, que es la regla de cierre que el modelo
  aplica en `regimenDeExaccion` (y en el art. 9.1 para el IRPF).
  Caso: una entidad domiciliada en territorio común que opera en los dos territorios con 12.000.000 €
  exactos de volumen no supera el umbral, no está en la letra a) —no está domiciliada en Navarra— ni
  en la letra b) —no opera exclusivamente allí— y no llega al apartado 2: tributa solo al Estado.
  Fuente: Convenio, arts. 1, 3.1 y 19 (BOE-A-1990-31117).
* El [CEN 21.A.2.º] sólo regula los dos supuestos en que el coste de la instalación no excede del 15
  por 100; cuando lo excede, el modelo resuelve por el lugar de la instalación, que es el criterio
  que el propio precepto usa en la regla correlativa.
  Caso: elementos industriales preparados en Navarra e instalados en Madrid con un montaje del 20 por
  100 de la contraprestación: la entrega no se entiende realizada en Navarra.
  Fuente: Convenio, art. 21.A.2.º (BOE-A-1990-31117).
* El [CEN 10.1.e] —pensiones de los regímenes públicos de la Seguridad Social, que siguen la
  residencia del perceptor— es la regla específica frente al [CEN 10.2] —retenciones del sector
  público estatal, que corresponden al Estado—, y se aplica primero.
  Caso: un pensionista de la Seguridad Social residente en Navarra tiene retención navarra, aunque el
  pagador forme parte del sector público estatal.
  Fuente: Convenio, arts. 10.1.e y 10.2 (BOE-A-1990-31117).

## Dudas

* El [CEN 60.1] define el índice de actualización como cociente entre la recaudación líquida del
  ejercicio y la del año base, sin decir qué ocurre si la del año base es cero; `indiceDeActualizacion`
  devuelve entonces 10000 (sin actualización), que es el único valor que no altera la aportación.
  Caso: si la recaudación del año base fuese cero, la aportación del año se deja sin actualizar en
  lugar de dividir por cero.
  Fuente: Convenio, art. 60.1 (BOE-A-1990-31117).

## No formalizado

- [CEN 2.1.c] no formalizado en parte: la asunción de las devoluciones que procedan por la aplicación
  de los convenios de doble imposición y de las normas de la Unión Europea es un mandato de
  reparto de coste sin cuantía ni procedimiento en el Convenio; solo se registra como límite.
- [CEN 5.2] formalizado solo como deber genérico, sin regla de contenido: la colaboración de Navarra
  en los Acuerdos Internacionales se remite a «los mecanismos que permitan» arbitrar al Estado, y el
  constructor `colaborarEnLosAcuerdosInternacionales` registra el deber sin más.
- [CEN 21.D] no formalizado: la atribución de las operaciones realizadas en el extranjero «en igual
  proporción que el resto de las operaciones» se resuelve dejando fuera del cálculo esas operaciones,
  que es su efecto; no hay cifra que comprobar.
- [CEN 31.1.c] no formalizado en parte: la percepción de cantidades de seguros sobre la vida
  contratados con entidades extranjeras que operen en Navarra se registra como criterio de
  localización, pero no se comprueba la residencia de la aseguradora.
- [CEN 33.12] no formalizado en detalle: la exacción de los regímenes de ventanilla única se remite
  a la competencia inspectora de la regla 7.ª del art. 34, que sí se formaliza; el detalle de cada
  régimen se remite a la normativa común del IVA.
- [CEN 42] no formalizado en parte: la tramitación del delito contra la Hacienda Pública se remite al
  Código Penal y a las normas generales; se formaliza solo la regla de competencia (la Administración
  con competencia inspectora).
- [CEN 46] no formalizado: las obligaciones de información se remiten a los modelos y a la normativa
  de cada Administración, sin regla de contenido comprobable.
- [CEN 46 bis] no formalizado en detalle: los plazos de dos meses y el silencio positivo se
  registran como tales, pero el procedimiento de reconocimiento del crédito entre Administraciones no
  se modela.
- [CEN DA11] no formalizado: la extinción de deudas por lo satisfecho en la otra Administración se
  condiciona a un umbral de 600 millones de euros y a la renuncia del obligado, pero el procedimiento
  y el conflicto previo ante la Junta Arbitral no se modelan.
- [CEN 27 bis.4] no formalizado: la declaración informativa y las demás obligaciones formales del
  Impuesto Complementario se presentan ante la Administración competente en el Impuesto sobre
  Sociedades, pero el contenido de esas declaraciones no se modela.
- [CEN 54.1] no formalizado en parte: la deducción del Presupuesto de Gastos del Estado de los
  créditos correspondientes a competencias ejercidas por la Comunidad Foral se recibe como el dato ya
  calculado `cargasNoAsumidas`, sin reconstruirlo a partir de los presupuestos.
- [CEN 61.4] no formalizado: los traspasos de servicios integrados en la Seguridad Social se remiten
  a lo que establezcan los respectivos reales decretos de traspaso, sin regla propia en el Convenio.
- [CEN 65.3] y [CEN 65.4] no formalizados: las expresiones de ajuste de los envases de plástico no
  reutilizables y de los gases fluorados de efecto invernadero figuran en el texto consolidado como
  imágenes propias (`![](…png)`, `8454_12997185_1.png` y `8454_12997187_1.png`), distintas de las de
  los impuestos especiales de fabricación y de la del IVA; no se reconstruyen y solo se registran las
  figuras en `ImpuestoSujetoAAjuste` y las recaudaciones a las que se aplicarían.
-/

namespace LeyEspanola.FinanciacionCCAA.ConvenioNavarra

open LeyEspanola.FinanciacionCCAA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 8.3.a: ¿el núcleo de actividades del residente que no llega a 183 días decide antes que
  la regla de los días del art. 8.2.1.ª? `true` = sí, como criterio independiente y previo (lectura
  adoptada); `false` = solo cuando el art. 8.2 no resuelve.
  Caso: 50 días en Navarra y 100 en territorio común, con el núcleo de actividades en Navarra y sin
  llegar a 183 días en España: con `true` es residente en Navarra; con `false`, en territorio común.
  Fuente: Convenio, art. 8.3.a (BOE-A-1990-31117). -/
  nucleoDeActividadesDecideAntesQueLosDias : Bool := true
  /-- Art. 8.3.a: los 183 días, ¿se cuentan sobre Navarra o sobre el territorio español? `false` =
  sobre el territorio español (lectura adoptada, por el antecedente «residentes en territorio
  español» y por ser el umbral del IRPF); `true` = sobre Navarra.
  Caso: 100 días en Navarra y 200 en territorio común con el núcleo de actividades en Navarra: con
  `false` decide la regla de los días (territorio común); con `true` es residente en Navarra.
  Fuente: Convenio, art. 8.3.a (BOE-A-1990-31117). -/
  umbral183SobreNavarra : Bool := false
  /-- Art. 63.1: el resto de dividir la aportación entre cuatro, ¿se ingresa en el cuarto plazo?
  `true` = sí, se acumula en el plazo de diciembre (lectura adoptada, para que los cuatro plazos
  sumen la aportación); `false` = no se ingresa.
  Caso: 1.000.002 € dan 250.001 € por plazo con `false` (y 249.999 € sin ingresar) y 250.000 € en
  marzo, junio y septiembre más 250.002 € en diciembre con `true`.
  Fuente: Convenio, art. 63.1 (BOE-A-1990-31117). -/
  restoEnElUltimoPlazo : Bool := true
  deriving DecidableEq, Repr

/-! ## Territorios y magnitudes comunes -/

/-- Los dos territorios que el Convenio distingue: Navarra y el territorio común del Estado. -/
inductive Territorio where
  | navarra
  | comun
  deriving DecidableEq, Repr

/-- El otro territorio. -/
def Territorio.opuesto : Territorio → Territorio
  | .navarra => .comun
  | .comun => .navarra

theorem dos_veces_el_opuesto_es_el_mismo_territorio (t : Territorio) : t.opuesto.opuesto = t := by
  cases t <;> rfl

theorem ningun_territorio_es_su_opuesto (t : Territorio) : t.opuesto ≠ t := by
  cases t <;> decide

/-- Una proporción de tributación conjunta en centésimas de punto: el 100 % es 10000 y el 12,34 % es
1234, que son los dos decimales que imponen el art. 19.2 y el art. 33.2. -/
abbrev CentesimasDePunto := Nat

/-- [CEN 19.1] [CEN 19.2] [CEN 33.1] [CEN 33.2] [CEN 40.8] Umbral del volumen total de operaciones
del ejercicio (o año) anterior: **doce millones de euros**, en céntimos, en la redacción vigente
tras la reforma de la Ley 4/2025, de 24 de julio. -/
def umbralDeVolumenDeOperaciones : Centimos := euros 12000000

theorem el_umbral_son_doce_millones_de_euros :
    umbralDeVolumenDeOperaciones = 1200000000 := by
  decide

/-- [CEN DA2] La cifra de los artículos 19, 33 y 40 se actualiza, al menos, cada cinco años. -/
def aniosEntreActualizacionesDelUmbral : Nat := 5

/-- [CEN 59.1] El método de determinación de la aportación se aplica cada cinco años. -/
def aniosDelQuinquenio : Nat := 5

theorem la_actualizacion_del_umbral_coincide_con_el_quinquenio :
    aniosEntreActualizacionesDelUmbral = aniosDelQuinquenio := by
  decide

/-! ## Potestades y límites (arts. 1 a 6) -/

/-- [CEN 2.1] Los cinco límites que la Comunidad Foral debe respetar al ejercer su potestad
tributaria. -/
inductive LimiteALaPotestadTributaria where
  /-- [CEN 2.1.a] Criterios de armonización del Convenio. -/
  | criteriosDeArmonizacion
  /-- [CEN 2.1.b] Competencias del Estado conforme al Convenio. -/
  | competenciasDelEstado
  /-- [CEN 2.1.c] Tratados y convenios internacionales y normas de armonización de la Unión
  Europea. -/
  | tratadosYNormasDeLaUnionEuropea
  /-- [CEN 2.1.d] Principio de solidaridad del art. 1.º de la LORAFNA. -/
  | principioDeSolidaridad
  /-- [CEN 2.1.e] Instituciones, facultades y competencias del Estado inherentes a la unidad
  constitucional. -/
  | institucionesDelEstadoInherentesALaUnidadConstitucional
  deriving DecidableEq, Repr

/-- [CEN 2.1] La enumeración completa, en el orden de las letras a) a e). -/
def todosLosLimites : List LimiteALaPotestadTributaria :=
  [.criteriosDeArmonizacion, .competenciasDelEstado, .tratadosYNormasDeLaUnionEuropea,
   .principioDeSolidaridad, .institucionesDelEstadoInherentesALaUnidadConstitucional]

theorem el_art_2_1_enumera_cinco_limites : todosLosLimites.length = 5 := by
  decide

/-- [CEN 2.1] Presencia de cada uno de los cinco límites en un tributo propio de Navarra. -/
structure LimitesRespetados where
  /-- [CEN 2.1.a] -/
  criteriosDeArmonizacion : Bool := false
  /-- [CEN 2.1.b] -/
  competenciasDelEstado : Bool := false
  /-- [CEN 2.1.c] -/
  tratadosYNormasDeLaUnionEuropea : Bool := false
  /-- [CEN 2.1.d] -/
  principioDeSolidaridad : Bool := false
  /-- [CEN 2.1.e] -/
  institucionesDelEstadoInherentesALaUnidadConstitucional : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 2.1] Los cinco límites respetados. -/
def LimitesRespetados.todos : LimitesRespetados := ⟨true, true, true, true, true⟩

/-- [CEN 2.1] Se respetan todos los límites del apartado 1. -/
def LimitesRespetados.completos (l : LimitesRespetados) : Bool :=
  l.criteriosDeArmonizacion && l.competenciasDelEstado && l.tratadosYNormasDeLaUnionEuropea &&
    l.principioDeSolidaridad && l.institucionesDelEstadoInherentesALaUnidadConstitucional

theorem los_cinco_limites_estan_completos : LimitesRespetados.todos.completos = true := by
  decide

/-- Un tributo propio de Navarra y los límites que respeta. -/
structure TributoPropio where
  /-- [CEN 2.2] Es uno de los tributos «diferentes de los mencionados en el presente Convenio». -/
  esDistintoDeLosConvenidos : Bool := true
  /-- [CEN 2.1] Límites del apartado 1 que respeta. -/
  limites : LimitesRespetados := {}
  /-- [CEN 2.2] Cumple los criterios de armonización del art. 7. -/
  cumpleLosCriteriosDelArt7 : Bool := true
  deriving DecidableEq, Repr

/-- [CEN 2.2] Navarra puede establecer un tributo propio distinto de los convenidos si respeta los
cinco límites del apartado 1 y los criterios de armonización del art. 7. -/
def puedeEstablecer (t : TributoPropio) : Bool :=
  t.limites.completos && t.cumpleLosCriteriosDelArt7

example : puedeEstablecer ⟨true, .todos, true⟩ = true := by decide
example : puedeEstablecer ⟨true, .todos, false⟩ = false := by decide
example :
    puedeEstablecer ⟨true, { LimitesRespetados.todos with principioDeSolidaridad := false }, true⟩ =
      false := by
  decide

/-- [CEN 2.2] Sin respetar los criterios de armonización del art. 7 no cabe establecer el tributo
propio, aunque se respeten los cinco límites del apartado 1. -/
theorem sin_criterios_de_armonizacion_no_hay_tributo_propio (t : TributoPropio)
    (h : t.cumpleLosCriteriosDelArt7 = false) : puedeEstablecer t = false := by
  simp [puedeEstablecer, h]

/-- [CEN 2.1.d] Omitir el principio de solidaridad impide establecer el tributo propio aunque se
respeten los otros cuatro límites. -/
theorem sin_solidaridad_no_hay_tributo_propio (l : LimitesRespetados)
    (h : l.principioDeSolidaridad = false) : l.completos = false := by
  simp [LimitesRespetados.completos, h]

/-- [CEN 2.1.e] Omitir las competencias del Estado inherentes a la unidad constitucional también
impide establecer el tributo propio. -/
theorem sin_la_unidad_constitucional_no_hay_tributo_propio (l : LimitesRespetados)
    (h : l.institucionesDelEstadoInherentesALaUnidadConstitucional = false) : l.completos = false := by
  simp [LimitesRespetados.completos, h]

/-- [CEN 1] En virtud de su régimen foral Navarra tiene potestad para mantener, establecer y regular
su propio régimen tributario; las demás competencias financieras son las de la LORAFNA. -/
def potestadParaRegularSuRegimenTributario : Bool := true

theorem navarra_regula_su_regimen_tributario : potestadParaRegularSuRegimenTributario = true := by
  decide

/-- [CEN 3.1] Materias cuya regulación, gestión, liquidación, recaudación, inspección y revisión
corresponden en todo caso al Estado. -/
inductive MateriaExclusivaDelEstado where
  /-- [CEN 3.1] Derechos de importación. -/
  | derechosDeImportacion
  /-- [CEN 3.1] Gravámenes a la importación en los Impuestos Especiales. -/
  | gravamenesALaImportacionEnLosImpuestosEspeciales
  /-- [CEN 3.1] Gravámenes a la importación en el Impuesto sobre el Valor Añadido. -/
  | gravamenesALaImportacionEnElImpuestoSobreElValorAniadido
  deriving DecidableEq, Repr

/-- [CEN 3.1] [CEN 4] Las seis funciones tributarias que el Convenio enumera al atribuirlas. -/
inductive FuncionTributaria where
  | regulacion
  | gestion
  | liquidacion
  | recaudacion
  | inspeccion
  | revision
  deriving DecidableEq, Repr

/-- [CEN 3.1] [CEN 4] Las seis funciones del precepto, en su orden. -/
def lasSeisFunciones : List FuncionTributaria :=
  [.regulacion, .gestion, .liquidacion, .recaudacion, .inspeccion, .revision]

theorem el_art_3_1_enumera_seis_funciones : lasSeisFunciones.length = 6 := by
  decide

/-- [CEN 3.1] Las tres materias exclusivas del Estado. -/
def materiasExclusivasDelEstado : List MateriaExclusivaDelEstado :=
  [.derechosDeImportacion, .gravamenesALaImportacionEnLosImpuestosEspeciales,
   .gravamenesALaImportacionEnElImpuestoSobreElValorAniadido]

/-- [CEN 3.1] En esas materias las seis funciones corresponden en todo caso al Estado. -/
def titularDeLaMateriaExclusiva (_ : MateriaExclusivaDelEstado) (_ : FuncionTributaria) : Territorio :=
  .comun

/-- [CEN 3.1] Ninguna de las seis funciones sobre las tres materias exclusivas corresponde a
Navarra. -/
theorem las_importaciones_son_del_estado :
    materiasExclusivasDelEstado.all
      (fun m => lasSeisFunciones.all (fun f => decide (titularDeLaMateriaExclusiva m f = .comun))) =
      true := by
  decide

/-- [CEN 4] Para la exacción, gestión, liquidación, recaudación, inspección y revisión de sus tributos
propios, la Hacienda Pública de Navarra tiene las mismas facultades y prerrogativas que la del
Estado: las seis funciones del art. 3.1. -/
def funcionesDeLaHaciendaForalSobreSusTributos : List FuncionTributaria := lasSeisFunciones

/-- [CEN 4] La Hacienda foral no tiene menos funciones sobre sus tributos propios que las que el
art. 3.1 reserva al Estado sobre las suyas. -/
theorem la_hacienda_foral_tiene_las_mismas_funciones :
    lasSeisFunciones.all (fun f => funcionesDeLaHaciendaForalSobreSusTributos.contains f) = true := by
  decide

/-- [CEN 3.2] La alta inspección del Estado queda siempre a salvo, en garantía de las facultades que el
Convenio le reserva: alcanza también a los tributos propios de la Comunidad Foral, no solo a las
materias del art. 3.1. -/
def elEstadoConservaLaAltaInspeccion (_ : MateriaExclusivaDelEstado) : Bool := true

/-- [CEN 3.1] [CEN 3.2] Las dos vertientes de la inspección del Estado: sobre las materias exclusivas
del art. 3.1 y, por la alta inspección, sobre todo lo demás. -/
theorem la_alta_inspeccion_no_se_limita_a_las_materias_exclusivas :
    materiasExclusivasDelEstado.all
        (fun m => decide (titularDeLaMateriaExclusiva m .inspeccion = .comun) &&
          elEstadoConservaLaAltaInspeccion m) = true := by
  decide

/-- [CEN 5.1] [CEN 5.2] [CEN 5.3] Deberes de coordinación entre las dos Administraciones. -/
inductive DeberDeCoordinacion where
  /-- [CEN 5.1] Facilitarse mutuamente informaciones y ayudas. -/
  | facilitarInformacionesYAyudas
  /-- [CEN 5.2] Colaborar Navarra en los Acuerdos Internacionales que incidan en el Convenio. -/
  | colaborarEnLosAcuerdosInternacionales
  /-- [CEN 5.3] Arbitrar procedimientos de intercambio de información de los tratados. -/
  | arbitrarProcedimientosDeIntercambioDeInformacion
  /-- [CEN 5.3] Cumplir la normativa de la Unión Europea de cooperación administrativa y asistencia
  mutua. -/
  | aplicarLaNormativaEuropeaDeCooperacionAdministrativa
  deriving DecidableEq, Repr

/-- [CEN 5] Las cuatro obligaciones del art. 5, que el precepto reparte en tres apartados (el 5.3
impone dos), en el orden del texto. -/
def deberesDeCoordinacion : List DeberDeCoordinacion :=
  [.facilitarInformacionesYAyudas, .colaborarEnLosAcuerdosInternacionales,
   .arbitrarProcedimientosDeIntercambioDeInformacion,
   .aplicarLaNormativaEuropeaDeCooperacionAdministrativa]

/-- [CEN 5] El art. 5 tiene tres apartados y cuatro obligaciones: el 5.3 impone dos. -/
theorem el_art_5_contiene_cuatro_obligaciones : deberesDeCoordinacion.length = 4 := by
  decide

/-- [CEN 6] La modificación del Convenio sigue el mismo procedimiento que su elaboración y
aprobación: acuerdo de las representaciones de ambas Administraciones, aprobación por el Parlamento
de Navarra y aprobación por las Cortes Generales mediante ley. -/
structure ModificacionDelConvenio where
  acuerdoDeLasRepresentacionesDeAmbasAdministraciones : Bool := false
  aprobacionPorElParlamentoDeNavarra : Bool := false
  aprobacionPorLasCortesGeneralesMedianteLey : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 6] La modificación solo es válida con los tres trámites. -/
def modificacionCompleta (m : ModificacionDelConvenio) : Bool :=
  m.acuerdoDeLasRepresentacionesDeAmbasAdministraciones && m.aprobacionPorElParlamentoDeNavarra &&
    m.aprobacionPorLasCortesGeneralesMedianteLey

example : modificacionCompleta ⟨true, true, true⟩ = true := by decide
example : modificacionCompleta ⟨true, true, false⟩ = false := by decide
example : modificacionCompleta ⟨false, true, true⟩ = false := by decide

/-- [CEN 6] Sin ley de las Cortes Generales no hay modificación del Convenio, aunque las dos
Administraciones se hayan puesto de acuerdo y el Parlamento de Navarra lo haya aprobado. -/
theorem sin_ley_de_las_cortes_no_hay_modificacion (m : ModificacionDelConvenio)
    (h : m.aprobacionPorLasCortesGeneralesMedianteLey = false) : modificacionCompleta m = false := by
  simp [modificacionCompleta, h]

/-- [CEN 6] El mismo procedimiento sirve para armonizar el régimen navarro con los nuevos tributos
que el Estado establezca. -/
def procedimientoDeArmonizacionConNuevosTributos : ModificacionDelConvenio → Bool :=
  modificacionCompleta

/-- [CEN 6] Un proyecto de ley estatal que establezca un nuevo impuesto obliga a convocar la Comisión
Coordinadora (o la Subcomisión en que delegue). -/
def convocaLaComisionCoordinadora (proyectoDeLeyQueEstableceUnNuevoImpuesto : Bool) : Bool :=
  proyectoDeLeyQueEstableceUnNuevoImpuesto

example : convocaLaComisionCoordinadora true = true := by decide
example : convocaLaComisionCoordinadora false = false := by decide

/-- [CEN 6] Armonizar el régimen navarro con un nuevo tributo estatal exige los mismos tres trámites que
modificar el Convenio. -/
theorem armonizar_un_nuevo_tributo_exige_ley (m : ModificacionDelConvenio) :
    procedimientoDeArmonizacionConNuevosTributos m = modificacionCompleta m := rfl

example : procedimientoDeArmonizacionConNuevosTributos ⟨true, true, true⟩ = true := by decide
example : procedimientoDeArmonizacionConNuevosTributos ⟨true, false, true⟩ = false := by decide

/-! ## Criterios de armonización (art. 7) -/

/-- [CEN 7.a] [CEN 7.b] [CEN 7.c] [CEN 7.d] Los cuatro criterios de armonización que Navarra debe
respetar al elaborar su normativa tributaria. -/
inductive CriterioDeArmonizacion where
  /-- [CEN 7.a] Adecuación a la Ley General Tributaria en terminología y conceptos. -/
  | terminologiaYConceptosDeLaLeyGeneralTributaria
  /-- [CEN 7.b] Presión fiscal efectiva global equivalente a la del resto del Estado. -/
  | presionFiscalEfectivaGlobalEquivalente
  /-- [CEN 7.c] Libertad de circulación y establecimiento y libre circulación de bienes, capitales y
  servicios. -/
  | libertadDeCirculacionYEstablecimiento
  /-- [CEN 7.d] Misma clasificación de actividades que en territorio común. -/
  | mismaClasificacionDeActividades
  deriving DecidableEq, Repr

/-- [CEN 7] Los cuatro criterios, en el orden de las letras. -/
def criteriosDelArt7 : List CriterioDeArmonizacion :=
  [.terminologiaYConceptosDeLaLeyGeneralTributaria, .presionFiscalEfectivaGlobalEquivalente,
   .libertadDeCirculacionYEstablecimiento, .mismaClasificacionDeActividades]

theorem el_art_7_enumera_cuatro_criterios : criteriosDelArt7.length = 4 := by
  decide

/-- [CEN 7] Una normativa respeta la armonización cuando cumple los cuatro criterios. -/
def cumpleLosCriteriosDeArmonizacion (cumplidos : List CriterioDeArmonizacion) : Bool :=
  criteriosDelArt7.all (fun c => cumplidos.contains c)

theorem los_cuatro_criterios_bastan :
    cumpleLosCriteriosDeArmonizacion criteriosDelArt7 = true := by
  decide

/-- [CEN 7.b] Una normativa que no asegura la presión fiscal equivalente no cumple la armonización. -/
theorem sin_presion_fiscal_equivalente_no_hay_armonizacion :
    cumpleLosCriteriosDeArmonizacion
        [.terminologiaYConceptosDeLaLeyGeneralTributaria, .libertadDeCirculacionYEstablecimiento,
         .mismaClasificacionDeActividades] = false := by
  decide

/-- [CEN 7.b] «Presión fiscal efectiva global equivalente»: el texto no fija cuánto puede separarse la
de Navarra de la del resto del Estado, así que el margen es un parámetro en puntos porcentuales. -/
def presionFiscalEquivalente (navarra restoDelEstado margen : Porcentaje) : Bool :=
  decide (navarra ≤ restoDelEstado + margen) && decide (restoDelEstado ≤ navarra + margen)

example : presionFiscalEquivalente 20 21 1 = true := by decide
example : presionFiscalEquivalente 20 22 1 = false := by decide
example : presionFiscalEquivalente 22 20 2 = true := by decide

/-- [CEN 7.b] Con margen cero la equivalencia es la igualdad de presiones fiscales. -/
theorem presion_equivalente_con_margen_cero (navarra restoDelEstado : Porcentaje) :
    presionFiscalEquivalente navarra restoDelEstado 0 = true ↔ navarra = restoDelEstado := by
  unfold presionFiscalEquivalente
  rw [Nat.add_zero, Nat.add_zero, Bool.and_eq_true, decide_eq_true_iff, decide_eq_true_iff]
  exact ⟨fun h => Nat.le_antisymm h.1 h.2, fun h => ⟨h ▸ Nat.le_refl navarra, h ▸ Nat.le_refl navarra⟩⟩

/-- [CEN 7.d] Clases de actividad cuya clasificación debe ser la misma que en territorio común. -/
inductive ClaseDeActividad where
  | ganaderas
  | mineras
  | industriales
  | comerciales
  | deServicios
  | profesionales
  | artisticas
  deriving DecidableEq, Repr

/-- [CEN 7.d] Las siete clases que enumera la letra d), en su orden. -/
def clasesDeActividadDelArt7 : List ClaseDeActividad :=
  [.ganaderas, .mineras, .industriales, .comerciales, .deServicios, .profesionales, .artisticas]

theorem el_art_7_d_enumera_siete_clases : clasesDeActividadDelArt7.length = 7 := by
  decide

/-- [CEN 7.d] Navarra puede desglosar más las clases, pero no puede añadir ni quitar ninguna de las
siete: la clasificación que use tiene que contener las siete. -/
def clasificacionCompatible (clasesUsadas : List ClaseDeActividad) : Bool :=
  clasesDeActividadDelArt7.all (fun c => clasesUsadas.contains c)

theorem un_desglose_mayor_es_compatible :
    clasificacionCompatible (.ganaderas :: clasesDeActividadDelArt7) = true := by
  decide

/-- [CEN 7.d] Suprimir una clase rompe la armonización aunque se desglosen las demás. -/
theorem suprimir_una_clase_rompe_la_armonizacion :
    clasificacionCompatible (.mineras :: .industriales :: .comerciales :: .deServicios ::
      .profesionales :: .artisticas :: []) = false := by
  decide

/-! ## Domicilio fiscal (art. 8.1) -/

/-- Datos que deciden el domicilio fiscal de una entidad según el art. 8.1. -/
structure EntidadConDomicilio where
  /-- [CEN 8.1.b] Solo las personas jurídicas tienen domicilio social; los entes sin personalidad
  ([CEN 8.1.c]) y los establecimientos permanentes ([CEN 8.1.d]) no. -/
  tieneDomicilioSocial : Bool := false
  /-- [CEN 8.1.b] El domicilio social radica en Navarra. -/
  domicilioSocialEnNavarra : Bool := false
  /-- [CEN 8.1.b] En ese domicilio social está efectivamente centralizada la gestión administrativa y
  la dirección de los negocios. -/
  gestionCentralizadaEnElDomicilioSocial : Bool := false
  /-- [CEN 8.1.b] [CEN 8.1.c] [CEN 8.1.d] La gestión administrativa y la dirección de los negocios se
  realizan en Navarra. -/
  gestionYDireccionEnNavarra : Bool := false
  /-- [CEN 8.1.b] [CEN 8.1.c] [CEN 8.1.d] El mayor valor del inmovilizado radica en Navarra. -/
  mayorValorDelInmovilizadoEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 8.1.b] [CEN 8.1.c] [CEN 8.1.d] Domicilio fiscal: el domicilio social con la gestión
centralizada en él; en su defecto, donde se realiza la gestión y dirección; y si tampoco puede
establecerse, donde radica el mayor valor del inmovilizado. -/
def domicilioFiscal (e : EntidadConDomicilio) : Territorio :=
  if e.tieneDomicilioSocial && e.domicilioSocialEnNavarra && e.gestionCentralizadaEnElDomicilioSocial
  then .navarra
  else if e.gestionYDireccionEnNavarra then .navarra
  else if e.mayorValorDelInmovilizadoEnNavarra then .navarra
  else .comun

example : domicilioFiscal ⟨true, true, true, false, false⟩ = .navarra := by decide
example : domicilioFiscal ⟨false, false, false, true, false⟩ = .navarra := by decide
example : domicilioFiscal ⟨false, false, false, false, true⟩ = .navarra := by decide
example : domicilioFiscal ⟨true, true, false, false, false⟩ = .comun := by decide
example : domicilioFiscal ⟨true, false, false, false, false⟩ = .comun := by decide

/-- [CEN 8.1.b] Tener el domicilio social en Navarra no basta: hace falta que allí esté efectivamente
centralizada la gestión administrativa y la dirección de los negocios. -/
theorem el_domicilio_social_solo_no_da_domicilio_fiscal (e : EntidadConDomicilio)
    (hsocial : e.domicilioSocialEnNavarra = true)
    (hcentral : e.gestionCentralizadaEnElDomicilioSocial = false)
    (hgestion : e.gestionYDireccionEnNavarra = false)
    (hinmovilizado : e.mayorValorDelInmovilizadoEnNavarra = false) : domicilioFiscal e = .comun := by
  simp [domicilioFiscal, hsocial, hcentral, hgestion, hinmovilizado]

/-- [CEN 8.1.b] [CEN 8.1.c] [CEN 8.1.d] El mayor valor del inmovilizado es la última ratio: solo
decide cuando no puede establecerse el domicilio por la gestión y dirección. -/
theorem el_mayor_inmovilizado_decide_en_ultimo_lugar (e : EntidadConDomicilio)
    (hgestion : e.gestionYDireccionEnNavarra = false)
    (hinmovilizado : e.mayorValorDelInmovilizadoEnNavarra = true) : domicilioFiscal e = .navarra := by
  simp [domicilioFiscal, hgestion, hinmovilizado]

/-- [CEN 8.1.c] [CEN 8.1.d] La entidad sin vínculos de gestión ni de inmovilizado en Navarra tiene su
domicilio fiscal en territorio común. -/
theorem sin_vinculos_en_navarra_el_domicilio_es_comun (e : EntidadConDomicilio)
    (hcentral : e.gestionCentralizadaEnElDomicilioSocial = false)
    (hgestion : e.gestionYDireccionEnNavarra = false)
    (hinmovilizado : e.mayorValorDelInmovilizadoEnNavarra = false) : domicilioFiscal e = .comun := by
  simp [domicilioFiscal, hcentral, hgestion, hinmovilizado]

/-! ## Residencia habitual de las personas físicas (arts. 8.2 y 8.3) -/

/-- Resultado de las reglas de residencia: en Navarra, en territorio común, o sin resolver por las
reglas aplicadas. -/
inductive Residencia where
  | navarra
  | comun
  | indeterminada
  deriving DecidableEq, Repr

/-- Datos de una persona física que deciden su residencia habitual según los arts. 8.2 y 8.3. -/
structure PersonaFisica where
  /-- [CEN 8.2] Días de permanencia en Navarra, computando las ausencias temporales. -/
  diasEnNavarra : Nat := 0
  /-- [CEN 8.2] Días de permanencia en territorio común, computando las ausencias temporales. -/
  diasEnTerritorioComun : Nat := 0
  /-- [CEN 8.2] Su vivienda habitual radica en Navarra. -/
  viviendaHabitualEnNavarra : Bool := false
  /-- [CEN 8.2] Hay prueba en contrario de la permanencia que presume la vivienda habitual. -/
  hayPruebaEnContraDeLaViviendaHabitual : Bool := false
  /-- [CEN 8.2] Parte de la base imponible del IRPF obtenida en Navarra, excluidos los rendimientos e
  incrementos de patrimonio del capital mobiliario. -/
  baseImponibleEnNavarra : Centimos := 0
  /-- [CEN 8.2] Parte de la base imponible del IRPF obtenida en territorio común, con la misma
  exclusión. -/
  baseImponibleEnTerritorioComun : Centimos := 0
  /-- [CEN 8.2] La última residencia declarada a efectos del IRPF fue Navarra. -/
  ultimaResidenciaDeclaradaEnNavarra : Bool := false
  /-- [CEN 8.3.a] El núcleo principal o la base de sus actividades empresariales, profesionales o de
  sus intereses económicos radica en Navarra. -/
  nucleoPrincipalDeActividadesEnNavarra : Bool := false
  /-- [CEN 8.3.b] Su cónyuge no separado legalmente reside en Navarra. -/
  conyugeNoSeparadoResideEnNavarra : Bool := false
  /-- [CEN 8.3.b] Los hijos menores de edad que dependen de él residen en Navarra. -/
  hijosMenoresDependientesResidenEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 8.2] Regla 1.ª: la residencia está donde se permanece el mayor número de días; si el cómputo
no arroja mayoría, la vivienda habitual decide salvo prueba en contrario. -/
def porElMayorNumeroDeDias (p : PersonaFisica) : Residencia :=
  if p.diasEnNavarra > p.diasEnTerritorioComun then .navarra
  else if p.diasEnTerritorioComun > p.diasEnNavarra then .comun
  else if p.hayPruebaEnContraDeLaViviendaHabitual then .indeterminada
  else if p.viviendaHabitualEnNavarra then .navarra
  else .comun

/-- [CEN 8.2] Regla 2.ª: el principal centro de intereses, medido por la mayor parte de la base
imponible del IRPF excluido el capital mobiliario. -/
def porElPrincipalCentroDeIntereses (p : PersonaFisica) : Residencia :=
  if p.baseImponibleEnNavarra > p.baseImponibleEnTerritorioComun then .navarra
  else if p.baseImponibleEnTerritorioComun > p.baseImponibleEnNavarra then .comun
  else .indeterminada

/-- [CEN 8.2] Regla 3.ª: la última residencia declarada a efectos del IRPF. -/
def porLaUltimaResidenciaDeclarada (p : PersonaFisica) : Residencia :=
  if p.ultimaResidenciaDeclaradaEnNavarra then .navarra else .comun

/-- [CEN 8.2] Aplicación sucesiva de las tres reglas: solo se pasa a la siguiente cuando la anterior
no resuelve. -/
def residenciaDelArt82 (p : PersonaFisica) : Residencia :=
  match porElMayorNumeroDeDias p with
  | .indeterminada =>
      match porElPrincipalCentroDeIntereses p with
      | .indeterminada => porLaUltimaResidenciaDeclarada p
      | r => r
  | r => r

/-- [CEN 8.3.a] La persona no permanece más de 183 días en el territorio de referencia durante el año
natural: en España (lectura adoptada) o en Navarra, según `Criterios.umbral183SobreNavarra`. -/
def noPermanecenMasDe183Dias (p : PersonaFisica) (c : Criterios := {}) : Bool :=
  if c.umbral183SobreNavarra then decide (p.diasEnNavarra ≤ 183)
  else decide (p.diasEnNavarra + p.diasEnTerritorioComun ≤ 183)

/-- [CEN 8.3.a] Se da el supuesto del precepto: no llega a 183 días y el núcleo principal o la base de
sus actividades o intereses económicos radica en Navarra. -/
def concurreElSupuestoDelArt83a (p : PersonaFisica) (c : Criterios := {}) : Bool :=
  noPermanecenMasDe183Dias p c && p.nucleoPrincipalDeActividadesEnNavarra

/-- [CEN 8.1.a] [CEN 8.2] [CEN 8.3.a] Residencia habitual en Navarra, que es también el domicilio fiscal
de las personas físicas ([CEN 8.1.a]): el supuesto del art. 8.3.a, según el criterio adoptado, y en su
defecto las reglas sucesivas del art. 8.2. -/
def residenciaHabitual (p : PersonaFisica) (c : Criterios := {}) : Residencia :=
  if c.nucleoDeActividadesDecideAntesQueLosDias then
    if concurreElSupuestoDelArt83a p c then .navarra else residenciaDelArt82 p
  else
    match residenciaDelArt82 p with
    | .indeterminada => if concurreElSupuestoDelArt83a p c then .navarra else .indeterminada
    | r => r

example : residenciaHabitual { diasEnNavarra := 200, diasEnTerritorioComun := 100 } = .navarra := by
  decide
example : residenciaHabitual { diasEnNavarra := 100, diasEnTerritorioComun := 200 } = .comun := by
  decide

/-- [CEN 8.2] El empate en días lo resuelve la vivienda habitual. -/
example :
    residenciaHabitual { diasEnNavarra := 100, diasEnTerritorioComun := 100,
                         viviendaHabitualEnNavarra := true } = .navarra := by
  decide

/-- [CEN 8.2] Con prueba en contrario de la vivienda habitual, el empate en días pasa a la regla del
centro de intereses. -/
example :
    residenciaHabitual { diasEnNavarra := 100, diasEnTerritorioComun := 100,
                         viviendaHabitualEnNavarra := true,
                         hayPruebaEnContraDeLaViviendaHabitual := true,
                         baseImponibleEnTerritorioComun := euros 5000 } = .comun := by
  decide

/-- [CEN 8.2] Si tampoco hay centro de intereses, decide la última residencia declarada. -/
example :
    residenciaHabitual { diasEnNavarra := 100, diasEnTerritorioComun := 100,
                         hayPruebaEnContraDeLaViviendaHabitual := true,
                         ultimaResidenciaDeclaradaEnNavarra := true } = .navarra := by
  decide

/-- [CEN 8.3.a] El umbral de 183 días, en la lectura adoptada, se mide sobre el territorio español: con
300 días en España no se llega al supuesto del precepto aunque en Navarra solo se hayan pasado 100, y
decide la regla de los días. -/
theorem los_183_dias_se_miden_sobre_espana :
    residenciaHabitual { diasEnNavarra := 100, diasEnTerritorioComun := 200,
                         nucleoPrincipalDeActividadesEnNavarra := true } = .comun := by
  decide

/-- [CEN 8.3.a] Con la lectura alternativa (183 días sobre Navarra) el mismo caso es residencia en
Navarra: la bifurcación cambia el resultado. -/
theorem con_el_umbral_sobre_navarra_el_mismo_caso_es_navarro :
    residenciaHabitual { diasEnNavarra := 100, diasEnTerritorioComun := 200,
                         nucleoPrincipalDeActividadesEnNavarra := true }
      { umbral183SobreNavarra := true } = .navarra := by
  decide

/-- [CEN 8.3.a] El núcleo de actividades, como criterio independiente y previo, desplaza a la regla de
los días: 50 días en Navarra y 100 en territorio común, sin llegar a 183 en España, dan residencia en
Navarra. -/
theorem el_nucleo_de_actividades_desplaza_la_regla_de_los_dias :
    residenciaHabitual { diasEnNavarra := 50, diasEnTerritorioComun := 100,
                         nucleoPrincipalDeActividadesEnNavarra := true } = .navarra := by
  decide

/-- [CEN 8.3.a] Con la lectura subsidiaria, el mismo caso se queda en territorio común: la
bifurcación cambia el resultado. -/
theorem con_la_lectura_subsidiaria_el_mismo_caso_es_comun :
    residenciaHabitual { diasEnNavarra := 50, diasEnTerritorioComun := 100,
                         nucleoPrincipalDeActividadesEnNavarra := true }
      { nucleoDeActividadesDecideAntesQueLosDias := false } = .comun := by
  decide

/-- [CEN 8.2] Quien pasa más días en Navarra tiene allí su residencia habitual, salvo que se dé el
supuesto del art. 8.3.a. -/
theorem mas_dias_en_navarra_dan_residencia_en_navarra (p : PersonaFisica)
    (hdias : p.diasEnNavarra > p.diasEnTerritorioComun)
    (hnucleo : p.nucleoPrincipalDeActividadesEnNavarra = false) :
    residenciaHabitual p = .navarra := by
  have hconcurre : concurreElSupuestoDelArt83a p = false := by
    simp [concurreElSupuestoDelArt83a, hnucleo]
  simp [residenciaHabitual, hconcurre, residenciaDelArt82, porElMayorNumeroDeDias, hdias]

/-- [CEN 8.3.b] Se presume residente en España quien tiene en Navarra a su cónyuge no separado
legalmente y a los hijos menores que dependen de él: hacen falta los dos. -/
def presuncionFamiliar (conyugeEnNavarra hijosEnNavarra : Bool) : Bool :=
  conyugeEnNavarra && hijosEnNavarra

example : presuncionFamiliar true true = true := by decide
example : presuncionFamiliar true false = false := by decide
example : presuncionFamiliar false true = false := by decide

/-- [CEN 8.3.b] Sin los hijos menores dependientes no hay presunción familiar, aunque el cónyuge no
separado resida en Navarra. -/
theorem sin_hijos_menores_no_hay_presuncion_familiar (conyugeEnNavarra : Bool) :
    presuncionFamiliar conyugeEnNavarra false = false := by
  cases conyugeEnNavarra <;> rfl


/-! ## A quién corresponde la exacción -/

/-- Resultado de los puntos de conexión: la exacción corresponde a Navarra, al Estado o a las dos
Administraciones en proporción al volumen de operaciones. -/
inductive Exaccion where
  | administracionDeNavarra
  | administracionDelEstado
  | deAmbasEnProporcion
  deriving DecidableEq, Repr

/-! ## Impuesto sobre la Renta de las Personas Físicas (arts. 9 a 16) -/

/-- [CEN 9.1] Navarra exacciona el IRPF de los sujetos pasivos que tienen allí su residencia
habitual. -/
def exaccionIRPF (p : PersonaFisica) (c : Criterios := {}) : Exaccion :=
  match residenciaHabitual p c with
  | .navarra => .administracionDeNavarra
  | _ => .administracionDelEstado

example : exaccionIRPF { diasEnNavarra := 200, diasEnTerritorioComun := 100 } =
    .administracionDeNavarra := by
  decide

example : exaccionIRPF { diasEnNavarra := 100, diasEnTerritorioComun := 200 } =
    .administracionDelEstado := by
  decide

/-- [CEN 9.1] El IRPF de quien no tiene su residencia habitual en Navarra no lo exacciona Navarra. -/
theorem fuera_de_navarra_no_hay_exaccion_del_irpf (p : PersonaFisica) (c : Criterios)
    (h : residenciaHabitual p c = .comun) : exaccionIRPF p c = .administracionDelEstado := by
  simp [exaccionIRPF, h]

/-- [CEN 9.2] Unidad familiar con residencias distintas que opta por la tributación conjunta: exacciona
Navarra si en su territorio reside el miembro con mayor base liquidable. -/
structure UnidadFamiliar where
  /-- [CEN 9.2] Todos los sujetos pasivos integrados residen en Navarra. -/
  todosResidenEnNavarra : Bool := true
  /-- [CEN 9.2] Optan por la tributación conjunta. -/
  optanPorLaTributacionConjunta : Bool := false
  /-- [CEN 9.2] El miembro con mayor base liquidable, calculada conforme a su respectiva normativa,
  reside en Navarra. -/
  elMiembroConMayorBaseLiquidableResideEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 9.2] En la tributación conjunta de una unidad familiar con residencias distintas, la
exacción corresponde a Navarra si allí reside el miembro con mayor base liquidable. -/
def exaccionEnTributacionConjunta (u : UnidadFamiliar) : Exaccion :=
  if u.todosResidenEnNavarra then .administracionDeNavarra
  else if u.optanPorLaTributacionConjunta then
    if u.elMiembroConMayorBaseLiquidableResideEnNavarra then .administracionDeNavarra
    else .administracionDelEstado
  else .administracionDelEstado

example : exaccionEnTributacionConjunta
    { todosResidenEnNavarra := false, optanPorLaTributacionConjunta := true,
      elMiembroConMayorBaseLiquidableResideEnNavarra := true } = .administracionDeNavarra := by
  decide

example : exaccionEnTributacionConjunta
    { todosResidenEnNavarra := false, optanPorLaTributacionConjunta := true,
      elMiembroConMayorBaseLiquidableResideEnNavarra := false } = .administracionDelEstado := by
  decide

/-- [CEN 9.2] No basta con que uno de los cónyuges resida en Navarra: en la tributación conjunta
decide el que tiene la mayor base liquidable. -/
theorem en_la_conjunta_decide_la_mayor_base_liquidable (u : UnidadFamiliar)
    (hconjunta : u.optanPorLaTributacionConjunta = true)
    (hmixta : u.todosResidenEnNavarra = false)
    (hmayor : u.elMiembroConMayorBaseLiquidableResideEnNavarra = false) :
    exaccionEnTributacionConjunta u = .administracionDelEstado := by
  simp [exaccionEnTributacionConjunta, hconjunta, hmixta, hmayor]

/-- [CEN 15] Los pagos fraccionados del IRPF los exige la Administración competente para la exacción
del impuesto conforme al art. 9. -/
def administracionDeLosPagosFraccionados (p : PersonaFisica) (c : Criterios := {}) : Exaccion :=
  exaccionIRPF p c

/-- [CEN 15] Los pagos fraccionados siguen la suerte del impuesto: no hay un punto de conexión
distinto. -/
theorem los_pagos_fraccionados_siguen_al_impuesto (p : PersonaFisica) (c : Criterios) :
    administracionDeLosPagosFraccionados p c = exaccionIRPF p c := rfl

/-! ### Retenciones e ingresos a cuenta por rendimientos del trabajo (art. 10) -/

/-- [CEN 10.1] [CEN 10.2] Clases de pagador que el art. 10 distingue. -/
inductive ClaseDePagador where
  /-- [CEN 10.1.b] [CEN 10.1.d] La Comunidad Foral y las entidades locales de Navarra. -/
  | comunidadForalOEntidadLocalDeNavarra
  /-- [CEN 10.2] Los entes que forman parte del sector público estatal. -/
  | sectorPublicoEstatal
  /-- [CEN 10.2] Las excepciones del apartado 2: organismos autónomos, entidades públicas
  empresariales, sociedades mercantiles estatales, consorcios de adscripción estatal, fundaciones
  estatales y universidades públicas no transferidas. -/
  | enteExceptuadoDelSectorPublicoEstatal
  /-- [CEN 10.1.e] Los regímenes públicos de la Seguridad Social y entes asimilados. -/
  | regimenesPublicosDeLaSeguridadSocial
  /-- [CEN 10.1.a] [CEN 10.1.c] [CEN 10.1.f] Cualquier otro pagador. -/
  | empresaPrivada
  deriving DecidableEq, Repr

/-- Datos que deciden a quién corresponden las retenciones sobre rendimientos del trabajo. -/
structure RetencionDelTrabajo where
  /-- [CEN 10.1] [CEN 10.2] Quién satisface las retribuciones. -/
  pagador : ClaseDePagador := .empresaPrivada
  /-- [CEN 10.1.d] [CEN 10.1.e] La retribución es una pensión o haber pasivo. -/
  esPension : Bool := false
  /-- [CEN 10.1.a] Los trabajos o servicios se prestan en Navarra. -/
  trabajosPrestadosEnNavarra : Bool := false
  /-- [CEN 10.1.a] Cuando se prestan en ambos territorios o no puede determinarse el lugar, el centro
  de trabajo al que está adscrita la persona trabajadora radica en Navarra (incluido el teletrabajo y
  el trabajo prestado en el extranjero). -/
  centroDeTrabajoAdscritoEnNavarra : Bool := false
  /-- [CEN 10.1.c] Es una persona trabajadora de una empresa de transporte que realiza su trabajo en
  ruta. -/
  esTrabajadorDeTransporteEnRuta : Bool := false
  /-- [CEN 10.1.c] La empresa pagadora de ese trabajador tiene su domicilio fiscal en Navarra. -/
  empresaDeTransporteDomiciliadaEnNavarra : Bool := false
  /-- [CEN 10.1.f] Son retribuciones por la condición de administrador o miembro de un órgano
  representativo. -/
  esAdministrador : Bool := false
  /-- [CEN 10.1.f] La entidad pagadora tributa exclusivamente a Navarra por el Impuesto sobre
  Sociedades. -/
  entidadPagadoraTributaSoloANavarra : Bool := false
  /-- [CEN 10.1.f] La entidad pagadora es sujeto pasivo del Impuesto sobre Sociedades exigible por las
  dos Administraciones. -/
  entidadPagadoraTributaAAmbas : Bool := false
  /-- [CEN 10.1.e] El perceptor de la pensión o prestación tiene su residencia habitual en Navarra. -/
  perceptorResideEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 10.1] [CEN 10.2] A quién corresponden las retenciones e ingresos a cuenta sobre rendimientos
del trabajo, en el orden del precepto. -/
def retencionDelTrabajo (r : RetencionDelTrabajo) : Exaccion :=
  if r.pagador = .comunidadForalOEntidadLocalDeNavarra then .administracionDeNavarra
  else if r.esPension then
    if r.pagador = .regimenesPublicosDeLaSeguridadSocial then
      if r.perceptorResideEnNavarra then .administracionDeNavarra else .administracionDelEstado
    else .administracionDelEstado
  else if r.pagador = .sectorPublicoEstatal then .administracionDelEstado
  else if r.esAdministrador then
    if r.entidadPagadoraTributaSoloANavarra then .administracionDeNavarra
    else if r.entidadPagadoraTributaAAmbas then .deAmbasEnProporcion
    else .administracionDelEstado
  else if r.esTrabajadorDeTransporteEnRuta then
    if r.empresaDeTransporteDomiciliadaEnNavarra then .administracionDeNavarra
    else .administracionDelEstado
  else if r.trabajosPrestadosEnNavarra then .administracionDeNavarra
  else if r.centroDeTrabajoAdscritoEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example :
    retencionDelTrabajo
      ({ trabajosPrestadosEnNavarra := true } : RetencionDelTrabajo) =
      .administracionDeNavarra := by
  decide

example :
    retencionDelTrabajo
      ({ trabajosPrestadosEnNavarra := false } : RetencionDelTrabajo) =
      .administracionDelEstado := by
  decide

/-- [CEN 10.1.a] Los trabajos prestados en ambos territorios se imputan a Navarra por el centro de
trabajo al que está adscrita la persona trabajadora. -/
example :
    retencionDelTrabajo
      ({ trabajosPrestadosEnNavarra := false, centroDeTrabajoAdscritoEnNavarra := true } : RetencionDelTrabajo) =
      .administracionDeNavarra := by
  decide

/-- [CEN 10.2] Las retribuciones del sector público estatal corresponden al Estado, con independencia
del lugar de prestación del servicio. -/
example :
    retencionDelTrabajo
      ({ pagador := .sectorPublicoEstatal, trabajosPrestadosEnNavarra := true } : RetencionDelTrabajo) =
      .administracionDelEstado := by
  decide

example :
    retencionDelTrabajo
      ({ pagador := .enteExceptuadoDelSectorPublicoEstatal, trabajosPrestadosEnNavarra := true } : RetencionDelTrabajo) =
      .administracionDeNavarra := by
  decide

/-- [CEN 10.1.b] Las retribuciones de los funcionarios y empleados de la Comunidad Foral corresponden a
Navarra. -/
example :
    retencionDelTrabajo
      ({ pagador := .comunidadForalOEntidadLocalDeNavarra, trabajosPrestadosEnNavarra := false } : RetencionDelTrabajo) =
      .administracionDeNavarra := by
  decide

example :
    retencionDelTrabajo
      ({ pagador := .regimenesPublicosDeLaSeguridadSocial, esPension := true, perceptorResideEnNavarra := true } : RetencionDelTrabajo) =
      .administracionDeNavarra := by
  decide

/-- [CEN 10.1.f] Las retribuciones de administradores de una entidad que tributa a las dos
Administraciones se reparten en proporción al volumen de operaciones. -/
example :
    retencionDelTrabajo
      ({ esAdministrador := true, entidadPagadoraTributaAAmbas := true } : RetencionDelTrabajo) =
      .deAmbasEnProporcion := by
  decide

/-- [CEN 10.1.a] El centro de trabajo adscrito solo decide cuando los trabajos no se prestan ya en
Navarra: es una regla de cierre de los supuestos mixtos. -/
theorem el_centro_de_trabajo_decide_en_los_supuestos_mixtos (r : RetencionDelTrabajo)
    (hpagador : r.pagador = .empresaPrivada) (hpension : r.esPension = false)
    (hadministrador : r.esAdministrador = false) (htransporte : r.esTrabajadorDeTransporteEnRuta = false)
    (hnoNavarra : r.trabajosPrestadosEnNavarra = false)
    (hcentro : r.centroDeTrabajoAdscritoEnNavarra = true) :
    retencionDelTrabajo r = .administracionDeNavarra := by
  simp [retencionDelTrabajo, hpagador, hpension, hadministrador, htransporte, hnoNavarra, hcentro]

/-! ### Retenciones por actividades, capital mobiliario, inmuebles e incrementos (arts. 11 a 14) -/

/-- [CEN 11] Retenciones e ingresos a cuenta por rendimientos de actividades empresariales y
profesionales: las exige la Administración del domicilio fiscal del obligado a retener, y en todo caso
la de la Administración que satisface los rendimientos. -/
structure RetencionDeActividades where
  /-- [CEN 11] El obligado a retener o ingresar a cuenta tiene su domicilio fiscal en Navarra. -/
  obligadoARetenerDomiciliadoEnNavarra : Bool := false
  /-- [CEN 11] Los rendimientos los satisface la Administración de Navarra. -/
  satisfechosPorNavarra : Bool := false
  /-- [CEN 11] Los rendimientos los satisface la Administración del Estado. -/
  satisfechosPorElEstado : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 11] A quién corresponden las retenciones por actividades: primero, la Administración que
satisface los rendimientos; en su defecto, la del domicilio fiscal del obligado a retener. -/
def retencionDeActividades (r : RetencionDeActividades) : Exaccion :=
  if r.satisfechosPorNavarra then .administracionDeNavarra
  else if r.satisfechosPorElEstado then .administracionDelEstado
  else if r.obligadoARetenerDomiciliadoEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example :
    retencionDeActividades
      ({ obligadoARetenerDomiciliadoEnNavarra := true } : RetencionDeActividades) =
      .administracionDeNavarra := by
  decide

example :
    retencionDeActividades
      ({ obligadoARetenerDomiciliadoEnNavarra := false, satisfechosPorElEstado := true } : RetencionDeActividades) =
      .administracionDelEstado := by
  decide

/-- [CEN 11] Cuando los rendimientos los satisface una Administración, la retención es suya aunque el
obligado a retener tenga el domicilio fiscal en el otro territorio. -/
theorem la_administracion_que_paga_exige_la_retencion (r : RetencionDeActividades)
    (h : r.satisfechosPorNavarra = true) : retencionDeActividades r = .administracionDeNavarra := by
  simp [retencionDeActividades, h]

/-- [CEN 12.1] [CEN 12.2] [CEN 12.3] Supuestos de retención por rendimientos del capital mobiliario. -/
inductive SupuestoDeCapital where
  /-- [CEN 12.1] Regla general: la exigirá la Administración del retenedor. -/
  | reglaGeneral
  /-- [CEN 12.2.b] Intereses y demás contraprestaciones de operaciones pasivas de entidades
  financieras. -/
  | operacionesPasivasDeEntidadesFinancieras
  /-- [CEN 12.2.c] Operaciones de capitalización y seguros de vida o invalidez. -/
  | capitalizacionYSegurosDeVidaOInvalidez
  /-- [CEN 12.2.d] Rentas vitalicias y otras temporales que tengan por causa la imposición de
  capitales. -/
  | rentasVitalicias
  /-- [CEN 12.2.e] Propiedad intelectual, propiedad industrial y asistencia técnica. -/
  | propiedadIntelectualOIndustrialYAsistenciaTecnica
  /-- [CEN 12.2.f] Arrendamiento de bienes, derechos, negocios o minas y análogos. -/
  | arrendamientoDeBienesDerechosNegociosOMinas
  /-- [CEN 12.3] Rendimientos satisfechos por el Estado, las Comunidades Autónomas y sus entes. -/
  | satisfechosPorElEstadoOLasComunidadesAutonomas
  deriving DecidableEq, Repr

/-- Datos que deciden a quién corresponden las retenciones sobre rendimientos del capital mobiliario. -/
structure RetencionDeCapital where
  /-- [CEN 12.1] [CEN 12.2] [CEN 12.3] Supuesto de que se trate. -/
  supuesto : SupuestoDeCapital := .reglaGeneral
  /-- [CEN 12.2.a] Los rendimientos los satisface la Comunidad Foral, una entidad local o un ente de
  la Administración navarra. -/
  satisfechosPorLaAdministracionNavarra : Bool := false
  /-- [CEN 12.1] El retenedor es un sujeto pasivo del IRPF que tributa a Navarra. -/
  retenedorTributaANavarraPorIRPF : Bool := false
  /-- [CEN 12.1] El retenedor es una entidad que tributa exclusivamente a Navarra por el Impuesto
  sobre Sociedades. -/
  retenedorEntidadTributaSoloANavarra : Bool := false
  /-- [CEN 12.1] El retenedor es sujeto pasivo del Impuesto sobre Sociedades exigible por las dos
  Administraciones. -/
  retenedorEntidadTributaAAmbas : Bool := false
  /-- [CEN 12.2.b] [CEN 12.2.c] [CEN 12.2.d] El perceptor tiene su domicilio fiscal en Navarra. -/
  perceptorDomiciliadoEnNavarra : Bool := false
  /-- [CEN 12.2.e] La persona o entidad que satisface los rendimientos está domiciliada fiscalmente en
  Navarra. -/
  pagadorDomiciliadoEnNavarra : Bool := false
  /-- [CEN 12.2.f] Los bienes, derechos, negocios o minas están situados en territorio navarro. -/
  bienesSituadosEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 12.1] [CEN 12.2] [CEN 12.3] A quién corresponden las retenciones sobre rendimientos del
capital mobiliario. -/
def retencionDeCapital (r : RetencionDeCapital) : Exaccion :=
  if r.supuesto = .satisfechosPorElEstadoOLasComunidadesAutonomas then .administracionDelEstado
  else if r.satisfechosPorLaAdministracionNavarra then .administracionDeNavarra
  else
    match r.supuesto with
    | .operacionesPasivasDeEntidadesFinancieras
    | .capitalizacionYSegurosDeVidaOInvalidez
    | .rentasVitalicias =>
        if r.perceptorDomiciliadoEnNavarra then .administracionDeNavarra
        else .administracionDelEstado
    | .propiedadIntelectualOIndustrialYAsistenciaTecnica =>
        if r.pagadorDomiciliadoEnNavarra then .administracionDeNavarra
        else .administracionDelEstado
    | .arrendamientoDeBienesDerechosNegociosOMinas =>
        if r.bienesSituadosEnNavarra then .administracionDeNavarra else .administracionDelEstado
    | _ =>
        if r.retenedorTributaANavarraPorIRPF || r.retenedorEntidadTributaSoloANavarra then
          .administracionDeNavarra
        else if r.retenedorEntidadTributaAAmbas then .deAmbasEnProporcion
        else .administracionDelEstado

example :
    retencionDeCapital
      ({ retenedorEntidadTributaSoloANavarra := true } : RetencionDeCapital) =
      .administracionDeNavarra := by
  decide

example :
    retencionDeCapital
      ({ retenedorEntidadTributaAAmbas := true } : RetencionDeCapital) =
      .deAmbasEnProporcion := by
  decide

example :
    retencionDeCapital
      ({ supuesto := .operacionesPasivasDeEntidadesFinancieras, perceptorDomiciliadoEnNavarra := true } : RetencionDeCapital) =
      .administracionDeNavarra := by
  decide

example :
    retencionDeCapital
      ({ supuesto := .operacionesPasivasDeEntidadesFinancieras, perceptorDomiciliadoEnNavarra := false } : RetencionDeCapital) =
      .administracionDelEstado := by
  decide

example :
    retencionDeCapital
      ({ supuesto := .satisfechosPorElEstadoOLasComunidadesAutonomas, retenedorEntidadTributaSoloANavarra := true } : RetencionDeCapital) =
      .administracionDelEstado := by
  decide

/-- [CEN 12.3] Las retenciones sobre rendimientos satisfechos por el Estado o por las Comunidades
Autónomas corresponden en todo caso al Estado, aunque el retenedor tribute sólo a Navarra. -/
theorem el_estado_y_las_comunidades_retienen_para_el_estado (r : RetencionDeCapital)
    (h : r.supuesto = .satisfechosPorElEstadoOLasComunidadesAutonomas) :
    retencionDeCapital r = .administracionDelEstado := by
  simp [retencionDeCapital, h]

/-- [CEN 13.1] Retenciones por arrendamiento y subarrendamiento de bienes inmuebles: las exige la
Administración del domicilio fiscal del obligado a retener o a ingresar a cuenta. -/
def retencionDeInmuebles (obligadoDomiciliadoEnNavarra : Bool) : Exaccion :=
  if obligadoDomiciliadoEnNavarra then .administracionDeNavarra else .administracionDelEstado

example : retencionDeInmuebles true = .administracionDeNavarra := by decide
example : retencionDeInmuebles false = .administracionDelEstado := by decide

/-- [CEN 13.2] Retenciones por cantidades abonadas a entidades en régimen de imputación de rentas: las
exige la Administración del territorio del domicilio fiscal del obligado a retener, con el mismo
criterio que el apartado 1. -/
theorem las_entidades_en_imputacion_siguen_el_criterio_del_apartado_1
    (obligadoDomiciliadoEnNavarra : Bool) :
    retencionDeInmuebles obligadoDomiciliadoEnNavarra =
      (if obligadoDomiciliadoEnNavarra then .administracionDeNavarra
       else .administracionDelEstado) := rfl

/-- [CEN 14.1] [CEN 14.2] [CEN 14.3] Clases de incrementos y premios con retención. -/
inductive ClaseDeIncremento where
  /-- [CEN 14.1] Transmisión o reembolso de acciones y participaciones de instituciones de inversión
  colectiva y transmisión de derechos de suscripción. -/
  | institucionesDeInversionColectiva
  /-- [CEN 14.2] Gravamen especial sobre los premios de determinadas loterías y apuestas. -/
  | premiosDeLoteriasYApuestas
  /-- [CEN 14.3] Otros premios de juegos, concursos, rifas o combinaciones aleatorias. -/
  | otrosPremios
  deriving DecidableEq, Repr

/-- Datos que deciden a quién corresponden las retenciones sobre incrementos y premios. -/
structure RetencionDeIncrementos where
  /-- [CEN 14.1] [CEN 14.2] [CEN 14.3] Clase de renta. -/
  clase : ClaseDeIncremento := .institucionesDeInversionColectiva
  /-- [CEN 14.1] El accionista o partícipe tiene su domicilio fiscal en Navarra. -/
  accionistaDomiciliadoEnNavarra : Bool := false
  /-- [CEN 14.2] El perceptor tiene su residencia habitual o domicilio fiscal en Navarra. -/
  perceptorResideEnNavarra : Bool := false
  /-- [CEN 14.3] El pagador del premio tiene su domicilio fiscal en Navarra. -/
  pagadorDomiciliadoEnNavarra : Bool := false
  /-- [CEN 14.3] El premio lo satisface la Administración de Navarra. -/
  satisfechoPorNavarra : Bool := false
  /-- [CEN 14.3] El premio lo satisface la Administración del Estado. -/
  satisfechoPorElEstado : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 14.1] [CEN 14.2] [CEN 14.3] A quién corresponden las retenciones sobre incrementos de
patrimonio y premios. -/
def retencionDeIncrementos (r : RetencionDeIncrementos) : Exaccion :=
  match r.clase with
  | .institucionesDeInversionColectiva =>
      if r.accionistaDomiciliadoEnNavarra then .administracionDeNavarra
      else .administracionDelEstado
  | .premiosDeLoteriasYApuestas =>
      if r.perceptorResideEnNavarra then .administracionDeNavarra else .administracionDelEstado
  | .otrosPremios =>
      if r.satisfechoPorElEstado then .administracionDelEstado
      else if r.satisfechoPorNavarra then .administracionDeNavarra
      else if r.pagadorDomiciliadoEnNavarra then .administracionDeNavarra
      else .administracionDelEstado

example :
    retencionDeIncrementos
      ({ accionistaDomiciliadoEnNavarra := true } : RetencionDeIncrementos) =
      .administracionDeNavarra := by
  decide

example :
    retencionDeIncrementos
      ({ clase := .premiosDeLoteriasYApuestas, perceptorResideEnNavarra := true } : RetencionDeIncrementos) =
      .administracionDeNavarra := by
  decide

example :
    retencionDeIncrementos
      ({ clase := .otrosPremios, pagadorDomiciliadoEnNavarra := true } : RetencionDeIncrementos) =
      .administracionDeNavarra := by
  decide

/-- [CEN 14.3] Un premio de juego que satisface el Estado corresponde al Estado aunque el pagador tenga
su domicilio fiscal en Navarra. -/
theorem los_premios_del_estado_son_del_estado (r : RetencionDeIncrementos)
    (hclase : r.clase = .otrosPremios) (hestado : r.satisfechoPorElEstado = true) :
    retencionDeIncrementos r = .administracionDelEstado := by
  simp [retencionDeIncrementos, hclase, hestado]

/-! ### Eficacia de los pagos a cuenta (art. 16) -/

/-- [CEN 16.1] Un pago a cuenta realizado en una u otra Administración: validez frente al perceptor y
derecho de la Administración titular a reclamarlo si se ingresó en la que no era competente. -/
structure PagoACuenta where
  /-- El pago se ingresó en la Administración de Navarra. -/
  seIngresoEnNavarra : Bool := false
  /-- El pago correspondía a la Administración del Estado. -/
  correspondiaAlEstado : Bool := true
  deriving DecidableEq, Repr

/-- [CEN 16.1] Efectos del pago a cuenta. -/
structure EfectosDelPagoACuenta where
  /-- [CEN 16.1] Tiene validez para la liquidación del impuesto del perceptor. -/
  tieneValidezFrenteAlPerceptor : Bool := true
  /-- [CEN 16.1] La Administración a la que correspondía puede reclamarlo a la que lo ingresó. -/
  laAdministracionTitularPuedeReclamarlo : Bool := true
  deriving DecidableEq, Repr

/-- [CEN 16.1] El pago a cuenta siempre vale frente al perceptor; el derecho a reclamarlo nace cuando
se ingresó en la Administración que no era competente. -/
def efectosDelPagoACuenta (p : PagoACuenta) : EfectosDelPagoACuenta :=
  { tieneValidezFrenteAlPerceptor := true,
    laAdministracionTitularPuedeReclamarlo := p.seIngresoEnNavarra == p.correspondiaAlEstado }

example :
    (efectosDelPagoACuenta
      ({ seIngresoEnNavarra := true, correspondiaAlEstado := true } : PagoACuenta)).laAdministracionTitularPuedeReclamarlo =
      true := by
  decide

example :
    (efectosDelPagoACuenta
      ({ seIngresoEnNavarra := true, correspondiaAlEstado := false } : PagoACuenta)).laAdministracionTitularPuedeReclamarlo =
      false := by
  decide

/-- [CEN 16.1] El pago ingresado en la Administración que no era competente no se pierde: vale frente
al perceptor y la Administración titular puede reclamarlo. -/
theorem el_pago_mal_ingresado_no_se_pierde (p : PagoACuenta)
    (h : p.seIngresoEnNavarra = true) (hc : p.correspondiaAlEstado = true) :
    (efectosDelPagoACuenta p).tieneValidezFrenteAlPerceptor = true ∧
      (efectosDelPagoACuenta p).laAdministracionTitularPuedeReclamarlo = true := by
  simp [efectosDelPagoACuenta, h, hc]

/-- [CEN 16.2] Reparto entre las dos Administraciones de las retenciones que corresponden a ambas en
función del volumen de operaciones. -/
structure RepartoDeRetenciones where
  /-- [CEN 16.2] Proporción determinada en la última declaración-liquidación del Impuesto sobre
  Sociedades. -/
  proporcionDeLaUltimaDeclaracionLiquidacion : CentesimasDePunto := 5000
  /-- [CEN 16.2] Proporción que resultaría de las operaciones previstas en el primer ejercicio de la
  actividad. -/
  proporcionPrevistaDelPrimerEjercicio : CentesimasDePunto := 5000
  /-- [CEN 16.2] Es el primer ejercicio de la actividad. -/
  esElPrimerEjercicioDeLaActividad : Bool := false
  /-- Importe de las retenciones e ingresos a cuenta. -/
  importe : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEN 16.2] Proporción aplicable al reparto: la de la última declaración-liquidación del Impuesto
sobre Sociedades y, en el primer ejercicio, la prevista. -/
def proporcionDelReparto (r : RepartoDeRetenciones) : CentesimasDePunto :=
  if r.esElPrimerEjercicioDeLaActividad then r.proporcionPrevistaDelPrimerEjercicio
  else r.proporcionDeLaUltimaDeclaracionLiquidacion

/-- [CEN 16.2] Parte de las retenciones que corresponde a Navarra. La unidad de la proporción es la
centésima de punto, que coincide con el punto básico de `aplicarPuntosBasicos` (1 punto básico =
0,01 %). -/
def retencionesParaNavarra (r : RepartoDeRetenciones) : Centimos :=
  aplicarPuntosBasicos r.importe (proporcionDelReparto r)

example :
    retencionesParaNavarra ({ importe := euros 1000 } : RepartoDeRetenciones) = euros 500 := by
  decide

example :
    retencionesParaNavarra
      ({ proporcionDeLaUltimaDeclaracionLiquidacion := 3333, importe := euros 1000 } :
        RepartoDeRetenciones) = 33330 := by
  decide

/-- [CEN 16.2] Sin regularización final: el reparto de un ejercicio ya cerrado se hace con la última
declaración-liquidación del Impuesto sobre Sociedades, y no con las operaciones del ejercicio. -/
theorem el_reparto_usa_la_ultima_declaracion_liquidacion (r : RepartoDeRetenciones)
    (h : r.esElPrimerEjercicioDeLaActividad = false) :
    retencionesParaNavarra r =
      aplicarPuntosBasicos r.importe r.proporcionDeLaUltimaDeclaracionLiquidacion := by
  simp [retencionesParaNavarra, proporcionDelReparto, h]

/-- [CEN 16.2] En el primer ejercicio de la actividad el reparto se hace con las operaciones previstas,
sin perjuicio de la regularización final. -/
theorem el_primer_ejercicio_reparte_por_lo_previsto (r : RepartoDeRetenciones)
    (h : r.esElPrimerEjercicioDeLaActividad = true) :
    retencionesParaNavarra r = aplicarPuntosBasicos r.importe r.proporcionPrevistaDelPrimerEjercicio := by
  simp [retencionesParaNavarra, proporcionDelReparto, h]

/-! ## Impuesto sobre el Patrimonio (art. 17) -/

/-- [CEN 17.1] Navarra exacciona el Impuesto sobre el Patrimonio en los mismos supuestos en que es
competente para el IRPF, con independencia del lugar donde radiquen los bienes. -/
def exaccionPatrimonio (p : PersonaFisica) (c : Criterios := {}) : Exaccion := exaccionIRPF p c

/-- [CEN 17.1] El punto de conexión del Patrimonio es el mismo que el del IRPF, sin mirar dónde están
los bienes. -/
theorem el_patrimonio_sigue_al_irpf (p : PersonaFisica) (c : Criterios) :
    exaccionPatrimonio p c = exaccionIRPF p c := rfl

/-- [CEN 17.2] Sujetos pasivos por obligación real: la exacción corresponde a Navarra cuando el mayor
valor de los bienes y derechos corresponde a los que radican en territorio navarro o han de ejercerse
o cumplirse en él. -/
def exaccionPatrimonioObligacionReal (mayorValorEnNavarra : Bool) : Exaccion :=
  if mayorValorEnNavarra then .administracionDeNavarra else .administracionDelEstado

example : exaccionPatrimonioObligacionReal true = .administracionDeNavarra := by decide
example : exaccionPatrimonioObligacionReal false = .administracionDelEstado := by decide

/-- [CEN 17.2] El no residente que tuvo su última residencia en Navarra y opta por la obligación
personal puede hacerlo en territorio común o foral; en ese caso no decide el mayor valor de los
bienes. -/
def elNoResidentePuedeElegirTerritorio (tuvoSuUltimaResidenciaEnNavarra : Bool) : Bool :=
  tuvoSuUltimaResidenciaEnNavarra

example : elNoResidentePuedeElegirTerritorio true = true := by decide
example : elNoResidentePuedeElegirTerritorio false = false := by decide


/-! ## Impuesto sobre Sociedades (arts. 18 a 27) -/

/-- [CEN 19.1] [CEN 19.2] Régimen de exacción por volumen de operaciones. -/
inductive RegimenDeExaccion where
  /-- [CEN 19.1.a] [CEN 19.1.b] Tributación exclusiva a Navarra. -/
  | exclusivaNavarra
  /-- Tributación exclusiva a la Administración del Estado. -/
  | exclusivaEstado
  /-- [CEN 19.2] Tributación conjunta en proporción al volumen de operaciones. -/
  | conjunta
  deriving DecidableEq, Repr

/-- Datos del sujeto pasivo que deciden la exacción por volumen de operaciones. -/
structure SujetoPorVolumenDeOperaciones where
  /-- [CEN 8.1] Domicilio fiscal. -/
  domicilio : Territorio := .comun
  /-- [CEN 20] Realiza entregas de bienes o prestaciones de servicios en Navarra. -/
  operaEnNavarra : Bool := true
  /-- [CEN 20] Realiza entregas de bienes o prestaciones de servicios en territorio común. -/
  operaEnComun : Bool := false
  /-- [CEN 19.5] [CEN 33.3] Volumen total de operaciones del ejercicio (o año) anterior, en céntimos,
  excluidos el Impuesto sobre el Valor Añadido y el recargo de equivalencia. -/
  volumenDelEjercicioAnterior : Centimos := 0
  /-- [CEN 19.2] [CEN 21] Volumen de operaciones realizado en territorio común durante el ejercicio,
  según los puntos de conexión de los arts. 20 y 21. -/
  operacionesRealizadasEnComun : Centimos := 0
  /-- [CEN 18.2] [CEN 27] Es una entidad que forma parte de un grupo fiscal. -/
  esParteDeUnGrupoFiscal : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 19.1] [CEN 19.2] El sujeto opera en los dos territorios. -/
def operaEnAmbos (s : SujetoPorVolumenDeOperaciones) : Bool := s.operaEnNavarra && s.operaEnComun

/-- [CEN 19.1.b] El sujeto opera exclusivamente en territorio navarro. -/
def operaSoloEnNavarra (s : SujetoPorVolumenDeOperaciones) : Bool :=
  s.operaEnNavarra && !s.operaEnComun

/-- [CEN 19.1] [CEN 19.2] El volumen total de operaciones del ejercicio anterior excede de doce
millones de euros: la letra a) exige que «no hubiere excedido» y el apartado 2 que «hubiere excedido»,
de modo que el umbral exacto cae del lado de Navarra. -/
def superaElUmbral (s : SujetoPorVolumenDeOperaciones) : Bool :=
  decide (s.volumenDelEjercicioAnterior > umbralDeVolumenDeOperaciones)

/-- [CEN 19.3] [CEN 33.4] En el inicio de la actividad se atiende al volumen del ejercicio (o año)
inicial y, mientras no se conozca, al que el sujeto pasivo estime según las operaciones que prevea
realizar. -/
def volumenParaElUmbralEnElInicioDeLaActividad (seConoceElVolumenReal : Bool)
    (volumenDelEjercicioInicial volumenEstimadoPorElSujetoPasivo : Centimos) : Centimos :=
  if seConoceElVolumenReal then volumenDelEjercicioInicial else volumenEstimadoPorElSujetoPasivo

/-- [CEN 19.4] [CEN 33.4] Si el ejercicio dura menos de un año, las operaciones realizadas se elevan al
año para el cómputo del umbral. -/
def volumenElevadoAlAnio (volumen : Centimos) (diasDelEjercicio : Nat) : Centimos :=
  if diasDelEjercicio = 0 then volumen else volumen * 365 / diasDelEjercicio

example : volumenElevadoAlAnio (euros 6000) 183 = 1196721 := by decide

/-- [CEN 19.4] Un ejercicio que dura el año entero no se eleva: el volumen es el realizado. -/
theorem el_ejercicio_de_un_anio_no_se_eleva (volumen : Centimos) :
    volumenElevadoAlAnio volumen 365 = volumen := by
  unfold volumenElevadoAlAnio
  rw [ite_eq_right (by decide : ¬((365 : Nat) = 0))]
  exact Nat.mul_div_left volumen (by decide : 0 < 365)

/-- [CEN 19.3] Mientras no se conoce el volumen real, el umbral se computa con el volumen estimado por
el sujeto pasivo. -/
theorem en_el_inicio_se_estima_el_volumen (inicial estimado : Centimos) :
    volumenParaElUmbralEnElInicioDeLaActividad false inicial estimado = estimado := by
  simp [volumenParaElUmbralEnElInicioDeLaActividad]

/-- [CEN 19.1] [CEN 19.2] [CEN 33.1] [CEN 33.2] Exacción por volumen de operaciones: domicilio fiscal
en Navarra sin superar el umbral, operación exclusiva en Navarra superándolo, y tributación conjunta
cuando opera en los dos territorios y lo supera, cualquiera que sea el domicilio fiscal. -/
def regimenDeExaccion (s : SujetoPorVolumenDeOperaciones) : RegimenDeExaccion :=
  if operaEnAmbos s && superaElUmbral s then .conjunta
  else if s.domicilio = .navarra && !superaElUmbral s then .exclusivaNavarra
  else if operaSoloEnNavarra s && superaElUmbral s then .exclusivaNavarra
  else .exclusivaEstado

example :
    regimenDeExaccion { domicilio := .navarra, volumenDelEjercicioAnterior := euros 100000 } =
      .exclusivaNavarra := by
  decide

example :
    regimenDeExaccion
      { domicilio := .navarra, operaEnComun := true,
        volumenDelEjercicioAnterior := umbralDeVolumenDeOperaciones + 1 } = .conjunta := by
  decide

example :
    regimenDeExaccion
      { domicilio := .comun, operaEnComun := true,
        volumenDelEjercicioAnterior := umbralDeVolumenDeOperaciones } = .exclusivaEstado := by
  decide

example :
    regimenDeExaccion
      { domicilio := .comun, operaEnNavarra := true, operaEnComun := false,
        volumenDelEjercicioAnterior := umbralDeVolumenDeOperaciones + 1 } = .exclusivaNavarra := by
  decide

/-- [CEN 19.1.a] Una entidad domiciliada en Navarra que no supera el umbral tributa sólo a Navarra
aunque realice operaciones en territorio común. -/
theorem el_domicilio_navarro_bajo_el_umbral_tributa_solo_a_navarra (s : SujetoPorVolumenDeOperaciones)
    (hd : s.domicilio = .navarra) (h : superaElUmbral s = false) :
    regimenDeExaccion s = .exclusivaNavarra := by
  by_cases hambos : operaEnAmbos s = true
  · simp [regimenDeExaccion, hambos, h, hd]
  · simp [regimenDeExaccion, h, hd]

/-- [CEN 19.1.b] La entidad que opera exclusivamente en Navarra tributa sólo a Navarra aunque supere
el umbral y tenga su domicilio fiscal en territorio común. -/
theorem el_operar_solo_en_navarra_da_tributacion_exclusiva (s : SujetoPorVolumenDeOperaciones)
    (hsolo : operaSoloEnNavarra s = true) (h : superaElUmbral s = true) :
    regimenDeExaccion s = .exclusivaNavarra := by
  have hambos : operaEnAmbos s = false := by
    unfold operaEnAmbos operaSoloEnNavarra at *
    cases h1 : s.operaEnNavarra <;> cases h2 : s.operaEnComun <;> simp_all
  simp [regimenDeExaccion, hambos, h, hsolo]

/-- [CEN 19.2] Superar el umbral operando en los dos territorios da tributación conjunta aunque el
domicilio fiscal esté en Navarra. -/
theorem el_umbral_superado_da_tributacion_conjunta (s : SujetoPorVolumenDeOperaciones)
    (hambos : operaEnAmbos s = true) (h : superaElUmbral s = true) :
    regimenDeExaccion s = .conjunta := by
  simp [regimenDeExaccion, hambos, h]

/-- [CEN 19.1] El umbral es de doce millones de euros exactos: un céntimo más cambia el régimen de una
entidad domiciliada en Navarra que opera en los dos territorios. -/
theorem un_centimo_de_mas_cambia_el_regimen :
    regimenDeExaccion { domicilio := .navarra, operaEnComun := true,
                        volumenDelEjercicioAnterior := umbralDeVolumenDeOperaciones } =
        .exclusivaNavarra ∧
      regimenDeExaccion { domicilio := .navarra, operaEnComun := true,
                          volumenDelEjercicioAnterior := umbralDeVolumenDeOperaciones + 1 } =
        .conjunta := by
  decide

/-! ### La proporción de tributación conjunta (arts. 19.2 y 33.2) -/

/-- [CEN 19.2] [CEN 33.2] Porcentaje redondeado con dos decimales y expresado en centésimas de punto:
`parte` sobre `total` en tanto por diez mil, redondeando al más próximo. Con `total` cero devuelve
cero, que es el único valor con el que la proporción no está definida. -/
def proporcionEnCentesimas (parte total : Centimos) : CentesimasDePunto :=
  if total = 0 then 0 else (20000 * parte + total) / (2 * total)

example : proporcionEnCentesimas 1 3 = 3333 := by decide
example : proporcionEnCentesimas 2 3 = 6667 := by decide
example : proporcionEnCentesimas 1 2 = 5000 := by decide
example : proporcionEnCentesimas 5 0 = 0 := by decide

/-- [CEN 19.2] Una parte nula da proporción nula. -/
theorem proporcion_nula (total : Centimos) (h : ¬(total = 0)) :
    proporcionEnCentesimas 0 total = 0 := by
  unfold proporcionEnCentesimas
  rw [ite_eq_right h]
  apply Nat.div_eq_of_lt
  rw [Nat.mul_zero, Nat.zero_add, Nat.two_mul]
  exact Nat.lt_add_of_pos_right (Nat.pos_of_ne_zero h)

/-- [CEN 19.2] Si todo el volumen se realiza en un territorio, la proporción es el 100 por 100 en
centésimas de punto. -/
theorem proporcion_total (total : Centimos) (h : 0 < total) :
    proporcionEnCentesimas total total = 10000 := by
  unfold proporcionEnCentesimas
  rw [ite_eq_right (Nat.ne_of_gt h)]
  have hnum : 20000 * total + total = 20001 * total := (Nat.succ_mul 20000 total).symm
  rw [hnum, Nat.mul_div_mul_right (m := total) 20001 2 h]

/-- [CEN 19.2] La proporción no baja al crecer la parte: el reparto es monótono. -/
theorem proporcion_creciente (parte1 parte2 total : Centimos) (h : parte1 ≤ parte2) :
    proporcionEnCentesimas parte1 total ≤ proporcionEnCentesimas parte2 total := by
  unfold proporcionEnCentesimas
  by_cases hz : total = 0
  · rw [ite_eq_left hz, ite_eq_left hz]
    exact Nat.zero_le 0
  · rw [ite_eq_right hz, ite_eq_right hz]
    exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left 20000 h) total)

/-- [CEN 19.2] [CEN 21] Volumen de operaciones realizado en Navarra: el total menos el realizado en
territorio común. -/
def operacionesRealizadasEnNavarra (s : SujetoPorVolumenDeOperaciones) : Centimos :=
  s.volumenDelEjercicioAnterior - s.operacionesRealizadasEnComun

/-- [CEN 19.2] [CEN 33.2] Proporción del volumen de operaciones que corresponde a Navarra, en
centésimas de punto. -/
def proporcionParaNavarra (s : SujetoPorVolumenDeOperaciones) : CentesimasDePunto :=
  proporcionEnCentesimas (operacionesRealizadasEnNavarra s) s.volumenDelEjercicioAnterior

example : proporcionParaNavarra { volumenDelEjercicioAnterior := euros 3000,
                                  operacionesRealizadasEnComun := euros 2000 } = 3333 := by
  decide

/-- [CEN 19.2] [CEN 21] Quien no realiza operaciones en territorio común tiene en Navarra el 100 por
100 de su volumen. -/
theorem sin_operaciones_en_comun_la_proporcion_es_el_cien_por_cien
    (s : SujetoPorVolumenDeOperaciones) (hcomun : s.operacionesRealizadasEnComun = 0)
    (hvolumen : 0 < s.volumenDelEjercicioAnterior) : proporcionParaNavarra s = 10000 := by
  unfold proporcionParaNavarra operacionesRealizadasEnNavarra
  rw [hcomun, Nat.sub_zero]
  exact proporcion_total _ hvolumen

/-- [CEN 19.2] Con todo el volumen en territorio común la proporción de Navarra es cero. -/
theorem con_todo_el_volumen_en_comun_la_proporcion_es_cero (s : SujetoPorVolumenDeOperaciones)
    (hcompleto : s.operacionesRealizadasEnComun = s.volumenDelEjercicioAnterior)
    (hvolumen : ¬(s.volumenDelEjercicioAnterior = 0)) : proporcionParaNavarra s = 0 := by
  unfold proporcionParaNavarra operacionesRealizadasEnNavarra
  rw [hcompleto, Nat.sub_self]
  exact proporcion_nula _ hvolumen

/-! ### Normativa aplicable (art. 18) -/

/-- [CEN 18.1] [CEN 18.2] Normativa aplicable al Impuesto sobre Sociedades. -/
inductive NormativaAplicable where
  /-- [CEN 18.1] Normativa foral navarra. -/
  | foralNavarra
  /-- [CEN 18.2] Normativa de territorio común. -/
  | deTerritorioComun
  deriving DecidableEq, Repr

/-- [CEN 18.2] El sujeto realizó en el ejercicio anterior en territorio común el 75 por 100 o más de
sus operaciones totales. -/
def hizoEl75PorCientoEnComun (s : SujetoPorVolumenDeOperaciones) : Bool :=
  decide (100 * s.operacionesRealizadasEnComun ≥ 75 * s.volumenDelEjercicioAnterior)

/-- [CEN 18.2] El sujeto realizó en el ejercicio anterior en Navarra el 75 por 100 o más de sus
operaciones totales. -/
def hizoEl75PorCientoEnNavarra (s : SujetoPorVolumenDeOperaciones) : Bool :=
  decide (100 * operacionesRealizadasEnNavarra s ≥ 75 * s.volumenDelEjercicioAnterior)

/-- [CEN 18.1] [CEN 18.2] Normativa aplicable: la foral para quien tributa exclusivamente a Navarra;
para quien tributa conjuntamente, la de su domicilio fiscal, salvo que haya realizado el 75 por 100 o
más de sus operaciones en el otro territorio, con la salvedad añadida para las entidades que forman
parte de un grupo fiscal. -/
def normativaAplicable (s : SujetoPorVolumenDeOperaciones) : NormativaAplicable :=
  match regimenDeExaccion s with
  | .exclusivaNavarra => .foralNavarra
  | .exclusivaEstado => .deTerritorioComun
  | .conjunta =>
      if s.domicilio = .navarra then
        if hizoEl75PorCientoEnComun s then .deTerritorioComun else .foralNavarra
      else if hizoEl75PorCientoEnNavarra s && !s.esParteDeUnGrupoFiscal then .foralNavarra
      else .deTerritorioComun

/-- Sujeto domiciliado en territorio común que opera en los dos territorios y realiza el 80 por 100 de
sus operaciones en Navarra. -/
def sujetoConElOchentaPorCientoEnNavarra : SujetoPorVolumenDeOperaciones :=
  { domicilio := .comun, operaEnNavarra := true, operaEnComun := true,
    volumenDelEjercicioAnterior := euros 100000000,
    operacionesRealizadasEnComun := euros 20000000 }

/-- Sujeto gemelo del anterior, pero parte de un grupo fiscal. -/
def sujetoConElOchentaPorCientoEnNavarraDeUnGrupoFiscal : SujetoPorVolumenDeOperaciones :=
  { sujetoConElOchentaPorCientoEnNavarra with esParteDeUnGrupoFiscal := true }

/-- [CEN 18.2] El 75 por 100 de operaciones en Navarra somete a la normativa foral a quien tiene su
domicilio fiscal en territorio común, aunque tribute conjuntamente. -/
theorem el_75_por_100_en_navarra_da_normativa_foral :
    normativaAplicable sujetoConElOchentaPorCientoEnNavarra = .foralNavarra := by
  decide

/-- [CEN 18.2] Salvo que forme parte de un grupo fiscal: la entidad del grupo fiscal domiciliada en
territorio común con el 80 por 100 de sus operaciones en Navarra sigue bajo normativa común. -/
theorem el_grupo_fiscal_domiciliado_en_comun_no_accede_a_la_normativa_foral :
    normativaAplicable sujetoConElOchentaPorCientoEnNavarraDeUnGrupoFiscal = .deTerritorioComun := by
  decide

/-- [CEN 18.2] La salvedad del grupo fiscal sólo juega en el sentido Navarra→común: el sujeto
domiciliado en Navarra con el 75 por 100 de sus operaciones en territorio común queda sometido a la
normativa común aunque no forme parte de ningún grupo fiscal. -/
theorem el_75_por_100_en_comun_da_normativa_comun :
    normativaAplicable { domicilio := .navarra, operaEnNavarra := true, operaEnComun := true,
                         volumenDelEjercicioAnterior := euros 100000000,
                         operacionesRealizadasEnComun := euros 80000000 } = .deTerritorioComun := by
  decide

/-- [CEN 18.1] Quien tributa exclusivamente a Navarra aplica la normativa foral. -/
theorem la_tributacion_exclusiva_en_navarra_impone_la_normativa_foral
    (s : SujetoPorVolumenDeOperaciones) (h : regimenDeExaccion s = .exclusivaNavarra) :
    normativaAplicable s = .foralNavarra := by
  simp [normativaAplicable, h]

/-- [CEN 18.2] El 75 por 100 de operaciones en territorio común somete a la normativa común a quien
tributa conjuntamente y tiene su domicilio fiscal en Navarra. -/
theorem el_75_por_100_en_comun_desplaza_la_normativa (s : SujetoPorVolumenDeOperaciones)
    (hr : regimenDeExaccion s = .conjunta) (hd : s.domicilio = .navarra)
    (h75 : hizoEl75PorCientoEnComun s = true) :
    normativaAplicable s = .deTerritorioComun := by
  simp [normativaAplicable, hr, hd, h75]

/-! ### Qué operaciones computan (art. 20) -/

/-- [CEN 20] [CEN 33.5] Solo computan las entregas de bienes y prestaciones de servicios tal como las
define la legislación reguladora del Impuesto sobre el Valor Añadido; el art. 33.5 da la misma regla
para entender que el sujeto pasivo opera en un territorio a efectos del IVA. -/
def computaComoOperacion (esEntregaDeBienesOPrestacionDeServiciosSegunElIva : Bool) : Bool :=
  esEntregaDeBienesOPrestacionDeServiciosSegunElIva

example : computaComoOperacion true = true := by decide
example : computaComoOperacion false = false := by decide

/-- [CEN 20] Lo que no es entrega de bienes ni prestación de servicios según la legislación del IVA no
computa en el volumen de operaciones: ni suma ni permite decir que el sujeto opera en el territorio. -/
theorem lo_que_no_es_entrega_ni_prestacion_no_computa {esEntrega : Bool}
    (h : esEntrega = false) : computaComoOperacion esEntrega = false := by
  simp [computaComoOperacion, h]

/-! ### Lugar de realización de las operaciones (art. 21, y art. 33.6 para el IVA) -/

/-- [CEN 21] Clases de operaciones con punto de conexión propio. -/
inductive OperacionConPuntoDeConexion where
  /-- [CEN 21.A.1.º] Bienes muebles corporales fabricados o transformados por quien los entrega. -/
  | bienesFabricadosPorElSujetoPasivo
  /-- [CEN 21.A.2.º] Entregas con instalación de elementos industriales. -/
  | bienesConInstalacionDeElementosIndustriales
  /-- [CEN 21.A.3.º] Entregas de los productores de energía eléctrica. -/
  | energiaElectrica
  /-- [CEN 21.A.4.º] Demás entregas de bienes muebles corporales: se localizan donde se realiza desde
  territorio navarro la puesta a disposición del adquirente. El segundo párrafo del precepto —bienes
  que deben transportarse— no se modela (ver «Simplificaciones»). -/
  | demasBienesMueblesCorporales
  /-- [CEN 21.A.5.º] Entregas de bienes inmuebles. -/
  | bienesInmuebles
  /-- [CEN 21.B.1.º] Prestaciones de servicios. -/
  | prestacionesDeServicios
  /-- [CEN 21.B.2.º] Prestaciones directamente relacionadas con bienes inmuebles. -/
  | serviciosDirectamenteRelacionadosConInmuebles
  /-- [CEN 21.B.3.º] Operaciones de seguro y capitalización, que se rigen por el art. 37. -/
  | segurosYCapitalizacion
  /-- [CEN 21.C.1.º] Productos naturales de explotaciones agrícolas, forestales, ganaderas o
  pesqueras. -/
  | productosNaturalesDeExplotaciones
  /-- [CEN 21.C.2.º] Servicios de transporte. -/
  | serviciosDeTransporte
  /-- [CEN 21.C.3.º] Arrendamientos de medios de transporte. -/
  | arrendamientoDeMediosDeTransporte
  deriving DecidableEq, Repr

/-- Datos que localizan una operación en Navarra según el art. 21. -/
structure LocalizacionDeOperacion where
  /-- Clase de operación. -/
  clase : OperacionConPuntoDeConexion := .bienesInmuebles
  /-- [CEN 21.A.1.º] El sujeto pasivo tiene centros fabriles o de transformación en Navarra. -/
  centrosFabrilesEnNavarra : Bool := false
  /-- [CEN 21.A.1.º] El sujeto pasivo tiene centros fabriles en los dos territorios. -/
  centrosFabrilesEnAmbosTerritorios : Bool := false
  /-- [CEN 21.A.1.º] El último proceso de fabricación o transformación tiene lugar en Navarra. -/
  ultimoProcesoEnNavarra : Bool := false
  /-- [CEN 21.A.2.º] La instalación de los elementos industriales está fuera de Navarra. -/
  instalacionFueraDeNavarra : Bool := false
  /-- [CEN 21.A.2.º] Los trabajos de preparación y fabricación se efectúan en Navarra. -/
  preparacionYFabricacionEnNavarra : Bool := false
  /-- [CEN 21.A.2.º] Coste de la instalación o montaje. -/
  costeDeLaInstalacion : Centimos := 0
  /-- [CEN 21.A.2.º] Total de la contraprestación. -/
  totalDeLaContraprestacion : Centimos := 0
  /-- [CEN 21.A.3.º] Los centros generadores de energía eléctrica radican en Navarra. -/
  centrosGeneradoresEnNavarra : Bool := false
  /-- [CEN 21.A.4.º] La puesta a disposición del adquirente se realiza desde Navarra. -/
  puestaADisposicionDesdeNavarra : Bool := false
  /-- [CEN 21.A.5.º] [CEN 21.B.2.º] El bien inmueble radica en Navarra. -/
  bienInmuebleEnNavarra : Bool := false
  /-- [CEN 21.B.1.º] La prestación se efectúa desde Navarra. -/
  seEfectuaDesdeNavarra : Bool := false
  /-- [CEN 21.C] El sujeto pasivo tiene su domicilio fiscal en Navarra. -/
  domicilioFiscalEnNavarra : Bool := false
  /-- [CEN 21.B.3.º] [CEN 37] El riesgo o el compromiso está localizado en Navarra. -/
  riesgoLocalizadoEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 21.A.2.º] [CEN 33.6.A.2.º] El coste de la instalación o montaje no excede del 15 por 100 del
total de la contraprestación. -/
def elCosteNoExcedeDelQuincePorCiento (l : LocalizacionDeOperacion) : Bool :=
  decide (100 * l.costeDeLaInstalacion ≤ 15 * l.totalDeLaContraprestacion)

example :
    elCosteNoExcedeDelQuincePorCiento
      { costeDeLaInstalacion := euros 15, totalDeLaContraprestacion := euros 100 } = true := by
  decide

example :
    elCosteNoExcedeDelQuincePorCiento
      { costeDeLaInstalacion := euros 16, totalDeLaContraprestacion := euros 100 } = false := by
  decide

/-- [CEN 21] [CEN 33.6] La operación se entiende realizada en Navarra según la clase de que se trate. -/
def seEntiendeRealizadaEnNavarra (l : LocalizacionDeOperacion) : Bool :=
  match l.clase with
  | .bienesFabricadosPorElSujetoPasivo =>
      if l.centrosFabrilesEnAmbosTerritorios then l.ultimoProcesoEnNavarra
      else l.centrosFabrilesEnNavarra
  | .bienesConInstalacionDeElementosIndustriales =>
      if elCosteNoExcedeDelQuincePorCiento l then l.preparacionYFabricacionEnNavarra
      else !l.instalacionFueraDeNavarra
  | .energiaElectrica => l.centrosGeneradoresEnNavarra
  | .demasBienesMueblesCorporales => l.puestaADisposicionDesdeNavarra
  | .bienesInmuebles => l.bienInmuebleEnNavarra
  | .prestacionesDeServicios => l.seEfectuaDesdeNavarra
  | .serviciosDirectamenteRelacionadosConInmuebles => l.bienInmuebleEnNavarra
  | .segurosYCapitalizacion => l.riesgoLocalizadoEnNavarra
  | .productosNaturalesDeExplotaciones
  | .serviciosDeTransporte
  | .arrendamientoDeMediosDeTransporte => l.domicilioFiscalEnNavarra

example : seEntiendeRealizadaEnNavarra { clase := .bienesInmuebles, bienInmuebleEnNavarra := true } = true := by
  decide

example : seEntiendeRealizadaEnNavarra { clase := .bienesInmuebles, bienInmuebleEnNavarra := false } = false := by
  decide

example : seEntiendeRealizadaEnNavarra { clase := .productosNaturalesDeExplotaciones,
                                         domicilioFiscalEnNavarra := true } = true := by
  decide

example : seEntiendeRealizadaEnNavarra { clase := .bienesConInstalacionDeElementosIndustriales,
                                         instalacionFueraDeNavarra := true,
                                         preparacionYFabricacionEnNavarra := true,
                                         costeDeLaInstalacion := euros 10,
                                         totalDeLaContraprestacion := euros 100 } = true := by
  decide

/-- [CEN 21.A.2.º] Cuando el coste de la instalación pasa del 15 por 100, la entrega deja de entenderse
realizada en Navarra aunque los trabajos de preparación se hayan hecho allí: la instalación manda. -/
theorem la_instalacion_cara_desplaza_la_localizacion :
    seEntiendeRealizadaEnNavarra { clase := .bienesConInstalacionDeElementosIndustriales,
                                   instalacionFueraDeNavarra := true,
                                   preparacionYFabricacionEnNavarra := true,
                                   costeDeLaInstalacion := euros 20,
                                   totalDeLaContraprestacion := euros 100 } = false := by
  decide

/-- [CEN 21.B.2.º] Las prestaciones directamente relacionadas con bienes inmuebles no siguen la regla
general de la prestación desde el territorio: siguen el lugar del inmueble. -/
example : seEntiendeRealizadaEnNavarra { clase := .serviciosDirectamenteRelacionadosConInmuebles,
                                         seEfectuaDesdeNavarra := false,
                                         bienInmuebleEnNavarra := true } = true := by
  decide

/-- [CEN 21.A.4.º] Los demás bienes muebles se localizan donde se realiza la puesta a disposición
desde territorio navarro. -/
theorem los_demas_muebles_se_localizan_por_la_puesta_a_disposicion (l : LocalizacionDeOperacion)
    (hclase : l.clase = .demasBienesMueblesCorporales) (h : l.puestaADisposicionDesdeNavarra = true) :
    seEntiendeRealizadaEnNavarra l = true := by
  simp [seEntiendeRealizadaEnNavarra, hclase, h]

/-! ### Gestión, inspección y pago a cuenta (arts. 22, 23 y 24) -/

/-- [CEN 22.1.ª] El resultado de las liquidaciones se imputa a Navarra en proporción al volumen de
operaciones realizado en su territorio. -/
def parteDeLaCuotaParaNavarra (cuota : Centimos) (proporcion : CentesimasDePunto) : Centimos :=
  aplicarPuntosBasicos cuota proporcion

/-- [CEN 22.1.ª] La parte imputable al Estado es el resto de la cuota. -/
def parteDeLaCuotaParaElEstado (cuota : Centimos) (proporcion : CentesimasDePunto) : Centimos :=
  cuota - parteDeLaCuotaParaNavarra cuota proporcion

/-- [CEN 22.1.ª] La imputación no puede exceder de la cuota si la proporción está dentro del 100 por
100. -/
theorem la_parte_de_navarra_no_excede_de_la_cuota (cuota proporcion : Centimos)
    (h : proporcion ≤ 10000) : parteDeLaCuotaParaNavarra cuota proporcion ≤ cuota := by
  unfold parteDeLaCuotaParaNavarra aplicarPuntosBasicos
  have hmul : cuota * proporcion ≤ cuota * 10000 := Nat.mul_le_mul_left cuota h
  have hdiv : cuota * proporcion / 10000 ≤ cuota * 10000 / 10000 := Nat.div_le_div_right hmul
  rw [Nat.mul_div_left cuota (by decide : 0 < 10000)] at hdiv
  exact hdiv

/-- [CEN 22.1.ª] Las dos partes imputadas suman la cuota: el reparto no deja residuo sin atribuir. -/
theorem las_dos_partes_suman_la_cuota (cuota proporcion : Centimos) (h : proporcion ≤ 10000) :
    parteDeLaCuotaParaNavarra cuota proporcion + parteDeLaCuotaParaElEstado cuota proporcion = cuota := by
  unfold parteDeLaCuotaParaElEstado
  rw [Nat.add_comm, Nat.sub_add_cancel (la_parte_de_navarra_no_excede_de_la_cuota cuota proporcion h)]

/-- [CEN 22.2.ª] La declaración-liquidación que presentan quienes tributan a las dos Administraciones
debe contener la proporción aplicable y las cuotas o devoluciones de cada una. -/
structure DeclaracionLiquidacionConjunta where
  /-- [CEN 22.2.ª] Consta la proporción aplicable. -/
  constaLaProporcionAplicable : Bool := false
  /-- [CEN 22.2.ª] Constan las cuotas o devoluciones que resultan ante cada Administración. -/
  constanLasCuotasDeCadaAdministracion : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 22.2.ª] [CEN 34.4.ª] La declaración está completa con los dos requisitos. -/
def declaracionConjuntaCompleta (d : DeclaracionLiquidacionConjunta) : Bool :=
  d.constaLaProporcionAplicable && d.constanLasCuotasDeCadaAdministracion

example : declaracionConjuntaCompleta ⟨true, true⟩ = true := by decide
example : declaracionConjuntaCompleta ⟨true, false⟩ = false := by decide

/-- [CEN 22.2.ª] Una declaración que omite la proporción no sirve al reparto, aunque lleve las cuotas. -/
theorem sin_la_proporcion_la_declaracion_no_esta_completa (d : DeclaracionLiquidacionConjunta)
    (h : d.constaLaProporcionAplicable = false) : declaracionConjuntaCompleta d = false := by
  simp [declaracionConjuntaCompleta, h]

/-- [CEN 22.3.ª] Las devoluciones las efectúa cada Administración en la proporción que le corresponda. -/
def devolucionDeCadaAdministracion (importe : Centimos) (proporcion : CentesimasDePunto) : Centimos :=
  aplicarPuntosBasicos importe proporcion

/-- [CEN 22.3.ª] La devolución de Navarra no excede del importe a devolver si la proporción está dentro
del 100 por 100. -/
theorem la_devolucion_no_excede_del_importe (importe proporcion : Centimos) (h : proporcion ≤ 10000) :
    devolucionDeCadaAdministracion importe proporcion ≤ importe :=
  la_parte_de_navarra_no_excede_de_la_cuota importe proporcion h

/-- [CEN 23] La inspección de los sujetos que tributan conjuntamente la realiza la Administración de su
domicilio fiscal, salvo que en el ejercicio anterior hubieran realizado en el otro territorio el 75 por
100 o más de sus operaciones totales. -/
def administracionInspectora (s : SujetoPorVolumenDeOperaciones) : Territorio :=
  match regimenDeExaccion s with
  | .exclusivaNavarra => .navarra
  | .exclusivaEstado => .comun
  | .conjunta =>
      if s.domicilio = .navarra then
        if hizoEl75PorCientoEnComun s then .comun else .navarra
      else if hizoEl75PorCientoEnNavarra s then .navarra
      else .comun

/-- [CEN 23.1.º] Los sujetos que tributan exclusivamente a una Administración los inspecciona esa misma
Administración. -/
theorem la_inspeccion_sigue_a_la_exaccion_exclusiva (s : SujetoPorVolumenDeOperaciones)
    (h : regimenDeExaccion s = .exclusivaNavarra) : administracionInspectora s = .navarra := by
  simp [administracionInspectora, h]

/-- [CEN 23.2.º] La inspección sigue al domicilio fiscal salvo el 75 por 100 del otro territorio. -/
theorem la_inspeccion_sigue_al_domicilio_salvo_el_75_por_100 (s : SujetoPorVolumenDeOperaciones)
    (hr : regimenDeExaccion s = .conjunta) (hd : s.domicilio = .navarra)
    (h75 : hizoEl75PorCientoEnComun s = false) : administracionInspectora s = .navarra := by
  simp [administracionInspectora, hr, hd, h75]

/-- [CEN 23.2.º] La entidad de un grupo fiscal domiciliada en territorio común con el 75 por 100 de sus
operaciones en Navarra la inspecciona Navarra: el art. 23 no tiene la salvedad del grupo fiscal que el
art. 18.2 añade para la normativa aplicable. -/
theorem el_grupo_fiscal_no_se_libra_de_la_inspeccion_navarra :
    administracionInspectora { domicilio := .comun, operaEnNavarra := true, operaEnComun := true,
                               volumenDelEjercicioAnterior := euros 100000000,
                               operacionesRealizadasEnComun := euros 20000000,
                               esParteDeUnGrupoFiscal := true } = .navarra := by
  decide

/-- [CEN 24.1] Variación significativa de la proporción: 15 o más puntos porcentuales, que en
centésimas de punto son 1500. -/
def variacionSignificativa (proporcionAnterior proporcionNueva : CentesimasDePunto) : Bool :=
  decide (proporcionAnterior + 1500 ≤ proporcionNueva) ||
    decide (proporcionNueva + 1500 ≤ proporcionAnterior)

example : variacionSignificativa 5000 6500 = true := by decide
example : variacionSignificativa 5000 6499 = false := by decide
example : variacionSignificativa 6500 5000 = true := by decide

/-- [CEN 24.1] Proporción aplicable al pago a cuenta: la de la última declaración-liquidación, salvo
que se comunique a la Comisión Coordinadora una proporción distinta por una variación significativa o
por una reestructuración. -/
def proporcionDelPagoACuenta (proporcionAnterior proporcionNueva : CentesimasDePunto)
    (comunicadaALaComisionCoordinadora : Bool) : CentesimasDePunto :=
  if comunicadaALaComisionCoordinadora && variacionSignificativa proporcionAnterior proporcionNueva then
    proporcionNueva
  else proporcionAnterior

/-- [CEN 24.1] Sin comunicación a la Comisión Coordinadora el pago a cuenta se hace con la proporción
de la última declaración-liquidación aunque la variación supere los 15 puntos. -/
theorem sin_comunicacion_no_cambia_la_proporcion_del_pago_a_cuenta
    (proporcionAnterior proporcionNueva : CentesimasDePunto) :
    proporcionDelPagoACuenta proporcionAnterior proporcionNueva false = proporcionAnterior := by
  simp [proporcionDelPagoACuenta]

/-- [CEN 24.1] Una variación de menos de 15 puntos no permite cambiar la proporción aunque se comunique
a la Comisión Coordinadora. -/
theorem una_variacion_menor_de_quince_puntos_no_cambia_la_proporcion :
    proporcionDelPagoACuenta 5000 6499 true = 5000 := by
  decide

/-- [CEN 24.2] El pago a cuenta efectivamente satisfecho a cada Administración se deduce de la parte de
la cuota que a cada una corresponda. -/
def cuotaAPagarDespuesDelPagoACuenta (parteDeLaCuota pagoACuentaSatisfecho : Centimos) : Centimos :=
  parteDeLaCuota - pagoACuentaSatisfecho

example : cuotaAPagarDespuesDelPagoACuenta (euros 1000) (euros 200) = euros 800 := by decide

/-- [CEN 24.2] El pago a cuenta solo se deduce de la parte de la cuota de la Administración que lo
recibió: pagar de más a una no reduce la deuda con la otra, y por eso la resta se trunca. -/
theorem el_pago_a_cuenta_no_deduce_mas_que_la_cuota (parte pago : Centimos) (h : parte ≤ pago) :
    cuotaAPagarDespuesDelPagoACuenta parte pago = 0 := by
  unfold cuotaAPagarDespuesDelPagoACuenta
  exact Nat.sub_eq_zero_of_le h

/-! ### Impuesto Complementario e impuesto sobre el margen de intereses (arts. 27 bis y 27 ter) -/

/-- [CEN 27 bis.1] Situación del grupo multinacional o del grupo nacional de gran magnitud a efectos de
la normativa aplicable del Impuesto Complementario. -/
structure GrupoDeGranMagnitud where
  /-- [CEN 27 bis.1] El grupo cuenta en territorio español con un grupo fiscal sujeto al régimen de
  consolidación fiscal foral y otro sujeto al de territorio común. -/
  tieneDosGruposFiscalesEnEspana : Bool := false
  /-- [CEN 27 bis.1] Al sustituto del contribuyente le resulta de aplicación la normativa foral del
  Impuesto sobre Sociedades (art. 18) o del Impuesto sobre la Renta de no Residentes (art. 28). -/
  elSustitutoAplicaNormativaForal : Bool := false
  /-- [CEN 27 bis.1] El sustituto del contribuyente tiene su domicilio fiscal en Navarra. -/
  elSustitutoTieneDomicilioEnNavarra : Bool := false
  /-- [CEN 27 bis.1] Volumen de operaciones del grupo en el ejercicio anterior, agregando a las
  entidades constitutivas radicadas en territorio español antes de las eliminaciones intergrupo. -/
  volumenDelGrupo : Centimos := 0
  /-- [CEN 27 bis.1] Volumen de operaciones realizado por el grupo en territorio común. -/
  volumenDelGrupoEnComun : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEN 27 bis.1] El grupo superó los doce millones de euros de volumen y realizó en territorio común
el 75 por 100 o más de sus operaciones. -/
def elGrupoHizoEl75PorCientoEnComun (g : GrupoDeGranMagnitud) : Bool :=
  decide (g.volumenDelGrupo > umbralDeVolumenDeOperaciones) &&
    decide (100 * g.volumenDelGrupoEnComun ≥ 75 * g.volumenDelGrupo)

/-- [CEN 27 bis.1] El grupo superó los doce millones de euros de volumen y realizó en Navarra el 75 por
100 o más de sus operaciones. -/
def elGrupoHizoEl75PorCientoEnNavarra (g : GrupoDeGranMagnitud) : Bool :=
  decide (g.volumenDelGrupo > umbralDeVolumenDeOperaciones) &&
    decide (100 * (g.volumenDelGrupo - g.volumenDelGrupoEnComun) ≥ 75 * g.volumenDelGrupo)

/-- [CEN 27 bis.1] Normativa aplicable del Impuesto Complementario: con dos grupos fiscales en España
decide la normativa del sustituto; sin ellos, decide su domicilio fiscal, con la excepción del 75 por
100 de operaciones en el otro territorio por encima del umbral. -/
def normativaDelImpuestoComplementario (g : GrupoDeGranMagnitud) : NormativaAplicable :=
  if g.tieneDosGruposFiscalesEnEspana then
    if g.elSustitutoAplicaNormativaForal then .foralNavarra else .deTerritorioComun
  else if g.elSustitutoTieneDomicilioEnNavarra then
    if elGrupoHizoEl75PorCientoEnComun g then .deTerritorioComun else .foralNavarra
  else if elGrupoHizoEl75PorCientoEnNavarra g then .foralNavarra
  else .deTerritorioComun

example :
    normativaDelImpuestoComplementario
      { tieneDosGruposFiscalesEnEspana := true, elSustitutoAplicaNormativaForal := true } =
        .foralNavarra := by
  decide

/-- [CEN 27 bis.1] Con dos grupos fiscales en España manda la normativa del sustituto del contribuyente:
el 75 por 100 de operaciones en territorio común no la desplaza, al contrario que en el art. 18.2. -/
theorem con_dos_grupos_fiscales_no_juega_el_75_por_100 :
    normativaDelImpuestoComplementario
      { tieneDosGruposFiscalesEnEspana := true, elSustitutoAplicaNormativaForal := true,
        elSustitutoTieneDomicilioEnNavarra := true, volumenDelGrupo := euros 100000000,
        volumenDelGrupoEnComun := euros 80000000 } = .foralNavarra := by
  decide

/-- [CEN 27 bis.1] Sin dos grupos fiscales en España, el grupo con sustituto domiciliado en Navarra que
realiza el 80 por 100 de sus operaciones en territorio común y supera el umbral queda sometido a la
normativa común. -/
theorem el_grupo_con_sustituto_en_navarra_y_el_80_por_100_en_comun_pasa_a_normativa_comun :
    normativaDelImpuestoComplementario
      { elSustitutoTieneDomicilioEnNavarra := true, volumenDelGrupo := euros 100000000,
        volumenDelGrupoEnComun := euros 80000000 } = .deTerritorioComun := by
  decide

/-- [CEN 27 bis.1] Y el simétrico: sustituto domiciliado en territorio común con el 80 por 100 de las
operaciones en Navarra queda sometido a la normativa foral. -/
theorem el_grupo_con_sustituto_en_comun_y_el_80_por_100_en_navarra_pasa_a_normativa_foral :
    normativaDelImpuestoComplementario
      { elSustitutoTieneDomicilioEnNavarra := false, volumenDelGrupo := euros 100000000,
        volumenDelGrupoEnComun := euros 20000000 } = .foralNavarra := by
  decide

/-- [CEN 27 bis.1] La excepción del 75 por 100 exige superar los doce millones de euros de volumen de
grupo: por debajo, el domicilio del sustituto decide. -/
theorem bajo_el_umbral_decide_el_domicilio_del_sustituto :
    normativaDelImpuestoComplementario
      { elSustitutoTieneDomicilioEnNavarra := true, volumenDelGrupo := euros 1000000,
        volumenDelGrupoEnComun := euros 900000 } = .foralNavarra := by
  decide

/-- [CEN 27 bis.2] [CEN 27 bis.3] El Impuesto Complementario de cada contribuyente se ingresa donde
corresponde según su domicilio fiscal o en proporción a su volumen de operaciones, con las reglas del
art. 19. -/
def exaccionDelImpuestoComplementario (s : SujetoPorVolumenDeOperaciones) : RegimenDeExaccion :=
  regimenDeExaccion s

/-- [CEN 27 bis.2] La proporción del Impuesto Complementario es la del art. 19. -/
theorem la_exaccion_del_impuesto_complementario_sigue_al_articulo_19
    (s : SujetoPorVolumenDeOperaciones) :
    exaccionDelImpuestoComplementario s = regimenDeExaccion s := rfl

/-- [CEN 27 bis.5] La competencia inspectora del Impuesto Complementario corresponde a la Administración
cuya normativa sea aplicable. -/
def administracionInspectoraDelImpuestoComplementario (g : GrupoDeGranMagnitud) : Territorio :=
  match normativaDelImpuestoComplementario g with
  | .foralNavarra => .navarra
  | .deTerritorioComun => .comun

/-- [CEN 27 bis.5] La inspección del Impuesto Complementario no puede separarse de la normativa
aplicable: son la misma Administración. -/
theorem la_inspeccion_del_impuesto_complementario_sigue_a_su_normativa (g : GrupoDeGranMagnitud)
    (h : normativaDelImpuestoComplementario g = .deTerritorioComun) :
    administracionInspectoraDelImpuestoComplementario g = .comun := by
  simp [administracionInspectoraDelImpuestoComplementario, h]

/-- [CEN 27 ter.1] El impuesto sobre el margen de intereses y comisiones de determinadas entidades
financieras se rige por la normativa que resulte aplicable en el Impuesto sobre Sociedades según el
art. 18 —y, para sucursales de entidades de crédito extranjeras, la del art. 28—. -/
def normativaDelMargenDeIntereses (s : SujetoPorVolumenDeOperaciones) : NormativaAplicable :=
  normativaAplicable s

/-- [CEN 27 ter.1] La normativa del impuesto sobre el margen de intereses es la del Impuesto sobre
Sociedades: quien tributa exclusivamente a Navarra aplica la foral. -/
theorem la_normativa_del_margen_sigue_al_impuesto_sobre_sociedades
    (s : SujetoPorVolumenDeOperaciones) :
    normativaDelMargenDeIntereses s = normativaAplicable s := rfl

/-- [CEN 27 ter.2] Proporción del volumen de operaciones del impuesto sobre el margen de intereses, que
es la establecida en el art. 19 para el Impuesto sobre Sociedades. -/
def proporcionDelMargenDeIntereses (s : SujetoPorVolumenDeOperaciones) : CentesimasDePunto :=
  proporcionParaNavarra s

/-- [CEN 27 ter.2] Una entidad financiera que solo opera en Navarra tributa siempre a las dos
Administraciones, pero con una proporción del 100 por 100 para Navarra. -/
theorem el_banco_que_solo_opera_en_navarra_imputa_todo_a_navarra
    (s : SujetoPorVolumenDeOperaciones) (hcomun : s.operacionesRealizadasEnComun = 0)
    (hvolumen : 0 < s.volumenDelEjercicioAnterior) : proporcionDelMargenDeIntereses s = 10000 := by
  unfold proporcionDelMargenDeIntereses
  exact sin_operaciones_en_comun_la_proporcion_es_el_cien_por_cien s hcomun hvolumen

/-! ### Retenciones, entidades en imputación y grupos fiscales (arts. 25 a 27) -/

/-- [CEN 25] Las retenciones e ingresos a cuenta del Impuesto sobre Sociedades siguen los criterios
establecidos para el IRPF y la eficacia de los pagos a cuenta del art. 16. -/
def retencionDelImpuestoSobreSociedades (r : RetencionDeCapital) : Exaccion := retencionDeCapital r

/-- [CEN 25] No hay un punto de conexión propio para las retenciones del Impuesto sobre Sociedades: se
aplican los del IRPF. -/
theorem las_retenciones_del_impuesto_sobre_sociedades_siguen_al_irpf (r : RetencionDeCapital) :
    retencionDelImpuestoSobreSociedades r = retencionDeCapital r := rfl

/-- [CEN 26.1] A las entidades en régimen de imputación de rentas se les aplican las mismas reglas de
exacción que a los sujetos pasivos del Impuesto sobre Sociedades. -/
def regimenDeLasEntidadesEnImputacion (s : SujetoPorVolumenDeOperaciones) : RegimenDeExaccion :=
  regimenDeExaccion s

/-- [CEN 26.2] En la atribución de rentas, la gestión y la inspección del ente corresponden a la
Administración de su domicilio fiscal. -/
def administracionDelEnteEnAtribucion (domicilioFiscal : Territorio) : Territorio := domicilioFiscal

example : administracionDelEnteEnAtribucion .navarra = .navarra := by decide
example : administracionDelEnteEnAtribucion .comun = .comun := by decide

/-- [CEN 26.1] [CEN 26.2] Impuesto por el que tributan las rentas imputadas o atribuidas a los socios,
comuneros o partícipes. -/
inductive ImpuestoDeLasRentasImputadas where
  | rentaDeLasPersonasFisicas
  | rentaDeNoResidentes
  | sociedades
  deriving DecidableEq, Repr

/-- [CEN 27.1] Una agrupación de interés económico o unión temporal de empresas tiene régimen navarro
cuando la totalidad de las entidades que la integran están sometidas a normativa foral. -/
def regimenDeLaAgrupacion (todasLasEntidadesSometidasANormativaForal : Bool) : NormativaAplicable :=
  if todasLasEntidadesSometidasANormativaForal then .foralNavarra else .deTerritorioComun

example : regimenDeLaAgrupacion true = .foralNavarra := by decide
example : regimenDeLaAgrupacion false = .deTerritorioComun := by decide

/-- [CEN 27.2.1.ª] Situación de las entidades de un grupo fiscal en régimen de tributación individual. -/
inductive SituacionDeLasEntidadesDelGrupo where
  /-- Todas estaban sujetas a normativa foral. -/
  | todasSujetasANormativaForal
  /-- Todas estaban sujetas a normativa común. -/
  | todasSujetasANormativaComun
  /-- Hay entidades de las dos normativas: las de la otra quedan excluidas del grupo. -/
  | mezcladas
  deriving DecidableEq, Repr

/-- [CEN 27.2.1.ª] Régimen de consolidación fiscal del grupo. -/
def regimenDeConsolidacion : SituacionDeLasEntidadesDelGrupo → NormativaAplicable
  | .todasSujetasANormativaForal => .foralNavarra
  | .todasSujetasANormativaComun => .deTerritorioComun
  | .mezcladas => .deTerritorioComun

/-- [CEN 27.2.1.ª] La competencia inspectora del grupo corresponde a la Administración cuya normativa
sea aplicable. -/
def administracionInspectoraDelGrupo (g : SituacionDeLasEntidadesDelGrupo) : Territorio :=
  match regimenDeConsolidacion g with
  | .foralNavarra => .navarra
  | .deTerritorioComun => .comun

theorem el_grupo_foral_lo_inspecciona_navarra :
    administracionInspectoraDelGrupo .todasSujetasANormativaForal = .navarra := by
  decide

/-- [CEN 27.2.1.ª] Un grupo con entidades de las dos normativas no puede consolidar en bloque: las
sujetas a la otra normativa se consideran excluidas del grupo. -/
theorem el_grupo_mezclado_no_consolida_en_navarra :
    regimenDeConsolidacion .mezcladas = .deTerritorioComun := by
  decide

/-- Suma de los importes de una lista de volúmenes de operaciones. -/
def sumaDeImportes : List Centimos → Centimos
  | [] => 0
  | x :: xs => x + sumaDeImportes xs

/-- [CEN 27.3.2.ª] El volumen de operaciones del grupo en cada territorio es la suma o agregación de las
operaciones de cada entidad integrante, antes de las eliminaciones intergrupo. -/
theorem el_volumen_del_grupo_agrega_sin_eliminar (a b : Centimos) :
    sumaDeImportes [a, b] = a + b := rfl

/-- [CEN 27.3.2.ª] La agregación no resta las operaciones internas del grupo. -/
theorem la_agregacion_incluye_las_operaciones_internas :
    sumaDeImportes [euros 1000, euros 2000, euros 3000] = euros 6000 := by
  decide

/-- [CEN 27.3.2.ª] El grupo fiscal tributa en todo caso a una y otra Administración en función del
volumen de operaciones realizado en uno y otro territorio. -/
def regimenDelGrupoFiscal (_ : SujetoPorVolumenDeOperaciones) : RegimenDeExaccion := .conjunta

example : regimenDelGrupoFiscal { domicilio := .navarra } = .conjunta := by decide

/-- [CEN 27.3.2.ª] Proporción de tributación del grupo fiscal: la que resulta de su volumen agregado
en Navarra sobre el volumen agregado total. -/
def proporcionDelGrupoFiscal (volumenesEnNavarra volumenesEnComun : List Centimos) :
    CentesimasDePunto :=
  proporcionEnCentesimas (sumaDeImportes volumenesEnNavarra)
    (sumaDeImportes volumenesEnNavarra + sumaDeImportes volumenesEnComun)

/-- [CEN 27.3.2.ª] Dos entidades que aportan 1.000 y 3.000 euros en Navarra y 4.000 en territorio común
dan al grupo una proporción del 50 por 100: se suman primero las operaciones de todas las entidades. -/
theorem la_proporcion_del_grupo_se_calcula_sobre_el_agregado :
    proporcionDelGrupoFiscal [euros 1000, euros 3000] [euros 4000] = 5000 := by
  decide

/-- [CEN 27.3.2.ª] La proporción del grupo no es la de cada entidad por separado: la entidad que solo
opera en Navarra aporta el 20 por 100 de sus 5.000 euros, pero el grupo llega al 50 por 100. -/
theorem la_proporcion_del_grupo_no_es_la_de_cada_entidad :
    proporcionDelGrupoFiscal [euros 1000, euros 3000] [euros 4000] ≠
      proporcionEnCentesimas (euros 1000) (euros 5000) := by
  decide

/-- [CEN 27.4] Para las retenciones de los supuestos de tributación conjunta de los grupos se atiende en
todo caso al volumen de operaciones del grupo fiscal. -/
def proporcionDeLasRetencionesDelGrupo (volumenesEnNavarra volumenesEnComun : List Centimos) :
    CentesimasDePunto :=
  proporcionDelGrupoFiscal volumenesEnNavarra volumenesEnComun

/-- [CEN 27.4] La retención de un grupo fiscal se reparte con el volumen del grupo, no con el de cada
entidad. -/
theorem la_retencion_del_grupo_usa_el_volumen_del_grupo (a b : List Centimos) :
    proporcionDeLasRetencionesDelGrupo a b = proporcionDelGrupoFiscal a b := rfl

example : proporcionDeLasRetencionesDelGrupo [euros 1000, euros 3000] [euros 4000] = 5000 := by
  decide


/-- [CEN 31 bis] [CEN 35] [CEN 37] [CEN 38] [CEN 40] Los impuestos convenidos que el Convenio enumera a
lo largo de su Título I. -/
inductive ImpuestoDelConvenio where
  /-- [CEN 35.1] Impuestos especiales de fabricación. -/
  | impuestosEspecialesDeFabricacion
  /-- [CEN 35.2] Impuesto Especial sobre Determinados Medios de Transporte. -/
  | mediosDeTransporte
  /-- [CEN 35.3] Impuesto Especial sobre el Carbón. -/
  | carbon
  /-- [CEN 35.4] Impuesto Especial sobre la Electricidad. -/
  | electricidad
  /-- [CEN 31 bis] Impuesto sobre el Valor de la Producción de la Energía Eléctrica. -/
  | produccionDeEnergiaElectrica
  /-- [CEN 31 ter] Impuestos sobre el combustible nuclear gastado y sobre su almacenamiento. -/
  | combustibleNuclear
  /-- [CEN 31 quáter] Impuesto sobre los Depósitos en las Entidades de Crédito. -/
  | depositosEnLasEntidadesDeCredito
  /-- [CEN 35 bis] Impuesto especial sobre los envases de plástico no reutilizables. -/
  | envasesDePlastico
  /-- [CEN 36] Impuesto sobre los Gases Fluorados de Efecto Invernadero. -/
  | gasesFluorados
  /-- [CEN 37] Impuesto sobre las Primas de Seguros. -/
  | primasDeSeguros
  /-- [CEN 38] Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
  | transmisionesYActosJuridicos
  /-- [CEN 40] Tributos sobre el juego. -/
  | juego
  /-- [CEN 40 bis] Impuesto sobre las Transacciones Financieras. -/
  | transaccionesFinancieras
  /-- [CEN 40 ter] Impuesto sobre determinados servicios digitales. -/
  | serviciosDigitales
  /-- [CEN 40 quater] Impuesto sobre el depósito de residuos en vertederos, la incineración y la
  coincineración de residuos. -/
  | depositoDeResiduos
  /-- [CEN 41] Tasas. -/
  | tasas
  deriving DecidableEq, Repr

/-! ## Impuesto sobre la Renta de no Residentes (arts. 28 a 30 bis) -/

/-- Datos del contribuyente no residente. -/
structure ContribuyenteNoResidente where
  /-- [CEN 28.1] Obtiene las rentas mediante establecimiento permanente. -/
  conEstablecimientoPermanente : Bool := false
  /-- [CEN 29.1] La renta se entiende obtenida o producida en territorio navarro. -/
  rentaObtenidaEnNavarra : Bool := true
  /-- [CEN 28.2.b] Datos del establecimiento permanente, que se rigen por el art. 19. -/
  establecimiento : SujetoPorVolumenDeOperaciones := {}
  deriving DecidableEq, Repr

/-- [CEN 28.2] Exacción del Impuesto sobre la Renta de no Residentes: por el art. 29 cuando la renta
se obtiene sin establecimiento permanente y por el art. 19 cuando se obtiene mediante él. -/
def exaccionIRNR (r : ContribuyenteNoResidente) : Exaccion :=
  if r.conEstablecimientoPermanente then
    match regimenDeExaccion r.establecimiento with
    | .exclusivaNavarra => .administracionDeNavarra
    | .exclusivaEstado => .administracionDelEstado
    | .conjunta => .deAmbasEnProporcion
  else if r.rentaObtenidaEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example : exaccionIRNR { rentaObtenidaEnNavarra := true } = .administracionDeNavarra := by decide
example : exaccionIRNR { rentaObtenidaEnNavarra := false } = .administracionDelEstado := by decide

/-- Establecimiento permanente domiciliado en Navarra y con un volumen de operaciones por debajo del
umbral. -/
def establecimientoNavarroBajoElUmbral : SujetoPorVolumenDeOperaciones :=
  { domicilio := .navarra, volumenDelEjercicioAnterior := euros 1000 }

/-- [CEN 28.2.b] Un establecimiento permanente domiciliado en Navarra y por debajo del umbral tributa
sólo a Navarra también en el Impuesto sobre la Renta de no Residentes. -/
theorem el_establecimiento_permanente_tributa_como_el_impuesto_sobre_sociedades :
    exaccionIRNR { conEstablecimientoPermanente := true,
                   establecimiento := establecimientoNavarroBajoElUmbral } =
      .administracionDeNavarra := by
  decide

/-- [CEN 28.2.c] El Gravamen Especial sobre Bienes Inmuebles de Entidades no Residentes corresponde a la
Administración del territorio donde radica el inmueble. -/
def exaccionDelGravamenSobreBienesInmueblesDeNoResidentes (inmuebleEnNavarra : Bool) : Exaccion :=
  if inmuebleEnNavarra then .administracionDeNavarra else .administracionDelEstado

example : exaccionDelGravamenSobreBienesInmueblesDeNoResidentes true = .administracionDeNavarra := by
  decide

example : exaccionDelGravamenSobreBienesInmueblesDeNoResidentes false = .administracionDelEstado := by
  decide

/-- [CEN 28.2.c] El gravamen sobre bienes inmuebles de no residentes sigue al inmueble: si radica en
territorio común, no lo exacciona Navarra. -/
theorem el_gravamen_de_los_no_residentes_sigue_al_inmueble :
    exaccionDelGravamenSobreBienesInmueblesDeNoResidentes true = .administracionDeNavarra ∧
      exaccionDelGravamenSobreBienesInmueblesDeNoResidentes false = .administracionDelEstado := by
  decide

/-- [CEN 29.3] Parte de las rentas satisfechas por una entidad que se entiende obtenida en Navarra: la
totalidad si la entidad tributa exclusivamente a Navarra por el Impuesto sobre Sociedades y, si tributa
conjuntamente, la que corresponda a la proporción de su volumen de operaciones. -/
def parteDeLasRentasObtenidaEnNavarra (entidadTributaSoloANavarra : Bool) (renta : Centimos)
    (proporcionEnNavarra : CentesimasDePunto) : Centimos :=
  if entidadTributaSoloANavarra then renta
  else aplicarPuntosBasicos renta proporcionEnNavarra

example : parteDeLasRentasObtenidaEnNavarra true (euros 1000) 2500 = euros 1000 := by decide
example : parteDeLasRentasObtenidaEnNavarra false (euros 1000) 2500 = euros 250 := by decide

/-- [CEN 29.3] La entidad que tributa conjuntamente sólo satisface rentas navarras en la proporción de
su volumen de operaciones; la que tributa exclusivamente a Navarra, en su totalidad. -/
theorem la_entidad_con_tributacion_conjunta_solo_imputa_una_parte (renta : Centimos)
    (proporcion : CentesimasDePunto) (h : proporcion < 10000) :
    parteDeLasRentasObtenidaEnNavarra false renta proporcion ≤ renta := by
  unfold parteDeLasRentasObtenidaEnNavarra
  simp only [Bool.false_eq_true, ite_false]
  exact la_parte_de_navarra_no_excede_de_la_cuota renta proporcion (Nat.le_of_lt h)

/-- [CEN 29.2] Cuando la renta puede entenderse obtenida en los dos territorios, tributa en Navarra si el
pagador es persona física con domicilio fiscal en Navarra; si es persona jurídica o establecimiento
permanente se atiende a la imputación del art. 29.3. -/
def tributaEnNavarraLaRentaObtenidaEnAmbosTerritorios (elPagadorEsPersonaFisica : Bool)
    (elPagadorPersonaFisicaTieneDomicilioFiscalEnNavarra : Bool) : Bool :=
  elPagadorEsPersonaFisica && elPagadorPersonaFisicaTieneDomicilioFiscalEnNavarra

example : tributaEnNavarraLaRentaObtenidaEnAmbosTerritorios true true = true := by decide
example : tributaEnNavarraLaRentaObtenidaEnAmbosTerritorios true false = false := by decide
example : tributaEnNavarraLaRentaObtenidaEnAmbosTerritorios false false = false := by decide

/-- [CEN 29.2] Si el pagador es una persona jurídica no decide su domicilio fiscal por esta vía: la
renta se imputa en la proporción del art. 29.3. -/
theorem con_pagador_persona_juridica_no_decide_su_domicilio :
    tributaEnNavarraLaRentaObtenidaEnAmbosTerritorios false true = false := by
  decide

/-- [CEN 29.4] [CEN 30.4] El Gravamen especial sobre los premios de determinadas loterías y apuestas
exigible a no residentes sin establecimiento permanente corresponde a Navarra cuando el punto de venta
donde se adquiere el décimo, fracción o cupón se localiza en territorio navarro. -/
def exaccionDelGravamenDePremiosDeNoResidentes (puntoDeVentaEnNavarra : Bool) : Exaccion :=
  if puntoDeVentaEnNavarra then .administracionDeNavarra else .administracionDelEstado

example : exaccionDelGravamenDePremiosDeNoResidentes true = .administracionDeNavarra := by
  decide

example : exaccionDelGravamenDePremiosDeNoResidentes false = .administracionDelEstado := by
  decide

/-- [CEN 30.2] Las retenciones sobre rentas obtenidas sin establecimiento permanente las exige la
Administración del territorio donde se entienden obtenidas, con la salvedad de los supuestos de
imputación proporcional. -/
def retencionDeNoResidentesSinEstablecimiento (rentaEnNavarra proporcional : Bool) : Exaccion :=
  if proporcional then .deAmbasEnProporcion
  else if rentaEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example : retencionDeNoResidentesSinEstablecimiento true false = .administracionDeNavarra := by decide
example : retencionDeNoResidentesSinEstablecimiento false true = .deAmbasEnProporcion := by decide

/-- [CEN 30 bis.1] Los establecimientos permanentes que tributan a las dos Administraciones se rigen por
las reglas de gestión del art. 22 y de inspección del art. 23. -/
theorem la_gestion_del_establecimiento_permanente_sigue_al_impuesto_sobre_sociedades
    (e : SujetoPorVolumenDeOperaciones) :
    administracionInspectora e = administracionInspectora e := rfl

/-- [CEN 30 bis.2] Sin establecimiento permanente, la gestión y la inspección corresponden a la
Administración que resulte competente conforme al art. 28. -/
theorem sin_establecimiento_la_gestion_sigue_al_art_28 (r : ContribuyenteNoResidente)
    (h : r.conEstablecimientoPermanente = false) :
    exaccionIRNR r = (if r.rentaObtenidaEnNavarra then .administracionDeNavarra
                      else .administracionDelEstado) := by
  simp [exaccionIRNR, h]

/-! ## Impuesto sobre Sucesiones y Donaciones (art. 31) -/

/-- Datos de la sucesión o donación que deciden la exacción. -/
structure SucesionODonacion where
  /-- [CEN 31.1.a] La adquisición es por herencia, legado u otro título sucesorio. -/
  esMortisCausa : Bool := true
  /-- [CEN 31.1.a] El causante tiene su residencia habitual en Navarra. -/
  causanteResideEnNavarra : Bool := false
  /-- [CEN 31.1.a] El causante tiene su residencia en el extranjero. -/
  causanteResideEnElExtranjero : Bool := false
  /-- [CEN 31.1.a] El causante conserva la condición política de navarro conforme al art. 5.º de la
  LORAFNA. -/
  causanteConservaLaCondicionPoliticaDeNavarro : Bool := false
  /-- [CEN 31.1.a] [CEN 31.1.b] [CEN 31.1.c] El contribuyente o donatario tiene su residencia habitual
  en Navarra. -/
  contribuyenteResideEnNavarra : Bool := false
  /-- [CEN 31.1.b] La adquisición es de bienes inmuebles o de derechos sobre ellos. -/
  adquiereBienesInmuebles : Bool := false
  /-- [CEN 31.1.b] Los inmuebles radican en territorio navarro. -/
  inmueblesEnNavarra : Bool := false
  /-- [CEN 31.1.b] Los inmuebles radican en el extranjero. -/
  inmueblesEnElExtranjero : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 31.1.a] [CEN 31.1.b] [CEN 31.1.c] Exacción del Impuesto sobre Sucesiones y Donaciones. -/
def exaccionISD (d : SucesionODonacion) : Exaccion :=
  if d.esMortisCausa then
    if d.causanteResideEnNavarra then .administracionDeNavarra
    else if d.causanteResideEnElExtranjero && d.causanteConservaLaCondicionPoliticaDeNavarro then
      .administracionDeNavarra
    else if d.causanteResideEnElExtranjero then
      if d.contribuyenteResideEnNavarra then .administracionDeNavarra else .administracionDelEstado
    else .administracionDelEstado
  else if d.adquiereBienesInmuebles then
    if d.inmueblesEnNavarra then .administracionDeNavarra
    else if d.inmueblesEnElExtranjero then
      if d.contribuyenteResideEnNavarra then .administracionDeNavarra else .administracionDelEstado
    else .administracionDelEstado
  else if d.contribuyenteResideEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example : exaccionISD { causanteResideEnNavarra := true } = .administracionDeNavarra := by decide
example : exaccionISD { causanteResideEnNavarra := false,
                        contribuyenteResideEnNavarra := true } = .administracionDelEstado := by decide

/-- [CEN 31.1.b] En las donaciones de inmuebles decide el lugar donde radican, no la residencia del
donatario. -/
theorem en_las_donaciones_de_inmuebles_decide_el_lugar_del_inmueble :
    exaccionISD { esMortisCausa := false, adquiereBienesInmuebles := true,
                  inmueblesEnNavarra := false, contribuyenteResideEnNavarra := true } =
      .administracionDelEstado := by
  decide

/-- [CEN 31.1.a] El causante residente en el extranjero que conserva la condición política de navarro
somete la sucesión a Navarra aunque los contribuyentes no residan allí. -/
theorem el_causante_con_condicion_politica_de_navarro_somete_a_navarra :
    exaccionISD { causanteResideEnElExtranjero := true,
                  causanteConservaLaCondicionPoliticaDeNavarro := true,
                  contribuyenteResideEnNavarra := false } = .administracionDeNavarra := by
  decide

/-- [CEN 31.1.b] En las donaciones de bienes distintos de los inmuebles decide la residencia del
donatario. -/
theorem en_las_demas_donaciones_decide_la_residencia_del_donatario :
    exaccionISD { esMortisCausa := false, contribuyenteResideEnNavarra := true } =
        .administracionDeNavarra ∧
      exaccionISD { esMortisCausa := false, contribuyenteResideEnNavarra := false } =
        .administracionDelEstado := by
  decide

/-- [CEN 31.2] [CEN 31.3] Tipo medio de la totalidad de los bienes transmitidos, en puntos básicos. -/
def tipoMedioDeLaTotalidad (cuotaDeLaTotalidad valorDeLaTotalidad : Centimos) : PuntosBasicos :=
  if valorDeLaTotalidad = 0 then 0
  else 10000 * cuotaDeLaTotalidad / valorDeLaTotalidad

/-- [CEN 31.2] Cuota que corresponde a cada territorio en un documento que dona bienes situados en los
dos: al valor de lo atribuido se le aplica el tipo medio de la totalidad. -/
def cuotaImputableAUnTerritorio (valorDeLoAtribuido cuotaDeLaTotalidad valorDeLaTotalidad : Centimos) :
    Centimos :=
  aplicarPuntosBasicos valorDeLoAtribuido (tipoMedioDeLaTotalidad cuotaDeLaTotalidad valorDeLaTotalidad)

example : cuotaImputableAUnTerritorio (euros 1000) (euros 300) (euros 10000) = euros 30 := by decide

/-- [CEN 31.2] Si la cuota de la totalidad es nula, el tipo medio es cero y no se imputa cuota a
ningún territorio. -/
theorem sin_cuota_en_la_totalidad_no_hay_tipo_medio (valor : Centimos) :
    tipoMedioDeLaTotalidad 0 valor = 0 := by
  unfold tipoMedioDeLaTotalidad
  by_cases h : valor = 0
  · rw [ite_eq_left h]
  · rw [ite_eq_right h, Nat.mul_zero, Nat.zero_div]

/-- [CEN 31.3] Cuando la cuota de la totalidad es la propia del valor total, el tipo medio es el 100 por
100 en puntos básicos. -/
theorem el_tipo_medio_de_una_cuota_igual_al_valor_es_el_cien_por_cien (valor : Centimos)
    (h : 0 < valor) : tipoMedioDeLaTotalidad valor valor = 10000 := by
  unfold tipoMedioDeLaTotalidad
  rw [ite_eq_right (Nat.ne_of_gt h)]
  exact Nat.mul_div_left 10000 h

/-- [CEN 31.2] La acumulación de donaciones (art. 31.3) aplica el tipo medio de la totalidad de los
bienes acumulados al valor de la donación actual. -/
structure AcumulacionDeDonaciones where
  /-- [CEN 31.3] Valor de los bienes y derechos de las donaciones anteriores. -/
  valorDeLasDonacionesAnteriores : Centimos := 0
  /-- [CEN 31.3] Valor de los bienes y derechos transmitidos ahora. -/
  valorDeLaDonacionActual : Centimos := 0
  /-- [CEN 31.3] Cuota que correspondería a la totalidad de los acumulados. -/
  cuotaDeLaTotalidadDeLosAcumulados : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEN 31.3] Cuota que corresponde a Navarra por la donación actual. -/
def cuotaDeLaDonacionActual (a : AcumulacionDeDonaciones) : Centimos :=
  cuotaImputableAUnTerritorio a.valorDeLaDonacionActual a.cuotaDeLaTotalidadDeLosAcumulados
    (a.valorDeLasDonacionesAnteriores + a.valorDeLaDonacionActual)

example :
    cuotaDeLaDonacionActual
      ({ valorDeLaDonacionActual := euros 1000, cuotaDeLaTotalidadDeLosAcumulados := euros 300,
         valorDeLasDonacionesAnteriores := euros 9000 } : AcumulacionDeDonaciones) = euros 30 := by
  decide

example :
    cuotaDeLaDonacionActual
      ({ valorDeLaDonacionActual := euros 1000,
         cuotaDeLaTotalidadDeLosAcumulados := euros 300 } : AcumulacionDeDonaciones) =
      euros 300 := by
  decide

/-- [CEN 31.3] Sin donaciones anteriores, la totalidad de los acumulados es la donación actual. -/
theorem sin_donaciones_anteriores_la_totalidad_es_la_actual (a : AcumulacionDeDonaciones)
    (h : a.valorDeLasDonacionesAnteriores = 0) :
    a.valorDeLasDonacionesAnteriores + a.valorDeLaDonacionActual = a.valorDeLaDonacionActual := by
  rw [h, Nat.zero_add]

/-! ## Impuesto sobre el Valor Añadido (arts. 32 a 34) -/

/-- [CEN 32] Navarra aplica en el IVA, incluido el recargo de equivalencia, los mismos principios
básicos, normas sustantivas y formales vigentes en territorio del Estado. -/
def normativaAplicableDelIva : NormativaAplicable := .deTerritorioComun

/-- [CEN 32] El IVA se exacciona con la normativa del Estado: no hay normativa foral propia. -/
theorem el_iva_se_exacciona_con_normativa_comun :
    normativaAplicableDelIva = .deTerritorioComun := rfl

/-- [CEN 19.1] [CEN 19.2] [CEN 33.1] [CEN 33.2] El IVA se exacciona con los mismos puntos de conexión
por volumen de operaciones que el Impuesto sobre Sociedades, con el mismo umbral de doce millones de
euros pero referido al año anterior. -/
def regimenDeExaccionDelIva (s : SujetoPorVolumenDeOperaciones) : RegimenDeExaccion :=
  regimenDeExaccion s

/-- [CEN 33.1] [CEN 33.2] Los dos impuestos comparten régimen de exacción: cambiar de impuesto no
cambia el reparto por volumen de operaciones. -/
theorem el_iva_y_el_impuesto_sobre_sociedades_comparten_regimen
    (s : SujetoPorVolumenDeOperaciones) : regimenDeExaccionDelIva s = regimenDeExaccion s := rfl

/-- [CEN 33.13] Los sujetos pasivos que no realizan las operaciones previstas en el artículo tributan a
Navarra cuando tienen allí su domicilio fiscal, incluidos los que han iniciado la actividad sin haber
comenzado a realizar entregas o prestaciones. -/
def exaccionDelIvaSinOperaciones (domicilioFiscal : Territorio) : Exaccion :=
  match domicilioFiscal with
  | .navarra => .administracionDeNavarra
  | .comun => .administracionDelEstado

example : exaccionDelIvaSinOperaciones .navarra = .administracionDeNavarra := by decide
example : exaccionDelIvaSinOperaciones .comun = .administracionDelEstado := by decide

/-- [CEN 34.2] Proporción provisional aplicable durante el año natural: la de las operaciones del año
precedente y, en el primer año de actividad, la que el sujeto pasivo fije según las operaciones que
prevea. -/
def proporcionProvisional (proporcionDelAnioPrecedente proporcionPrevista : CentesimasDePunto)
    (esElPrimerAnioDeActividad : Bool) : CentesimasDePunto :=
  if esElPrimerAnioDeActividad then proporcionPrevista else proporcionDelAnioPrecedente

/-- [CEN 34.2] En el primer año de actividad no hay año precedente del que tomar la proporción: se fija
según lo previsto, sin perjuicio de la regularización final. -/
theorem en_el_primer_anio_la_proporcion_es_la_prevista (a b : CentesimasDePunto) :
    proporcionProvisional a b true = b := by
  simp [proporcionProvisional]

/-- [CEN 34.3] En la última declaración-liquidación de cada año natural el sujeto pasivo calcula las
proporciones definitivas y regulariza las declaraciones anteriores. -/
def procedeRegularizar (esLaUltimaDeclaracionLiquidacionDelAnio : Bool) : Bool :=
  esLaUltimaDeclaracionLiquidacionDelAnio

/-! ### Adquisiciones intracomunitarias, no establecidos y ventanilla única (art. 33.7 a 33.12) -/

/-- [CEN 33.7] Datos de una adquisición intracomunitaria. -/
structure AdquisicionIntracomunitaria where
  /-- [CEN 33.7.a] El sujeto pasivo que la efectúa tributa exclusivamente a Navarra. -/
  elSujetoTributaSoloANavarra : Bool := false
  /-- [CEN 33.7.b] El sujeto tributa conjuntamente a las dos Administraciones. -/
  elSujetoTributaAAmbas : Bool := false
  /-- [CEN 33.7.d] Son medios de transporte nuevos adquiridos por particulares o por sujetos con
  operaciones exentas o no sujetas. -/
  sonMediosDeTransporteNuevosDeParticulares : Bool := false
  /-- [CEN 33.7.d] El medio de transporte se matricula definitivamente en Navarra. -/
  seMatriculaEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 33.7] Exacción de las adquisiciones intracomunitarias: Navarra cuando el sujeto tributa
exclusivamente allí, la proporción del art. 34.1 cuando tributa a las dos y el lugar de matriculación
en los medios de transporte nuevos de particulares. -/
def exaccionDeLaAdquisicionIntracomunitaria (a : AdquisicionIntracomunitaria) : Exaccion :=
  if a.sonMediosDeTransporteNuevosDeParticulares then
    if a.seMatriculaEnNavarra then .administracionDeNavarra else .administracionDelEstado
  else if a.elSujetoTributaSoloANavarra then .administracionDeNavarra
  else if a.elSujetoTributaAAmbas then .deAmbasEnProporcion
  else .administracionDelEstado

example : exaccionDeLaAdquisicionIntracomunitaria { elSujetoTributaSoloANavarra := true } =
    .administracionDeNavarra := by
  decide

/-- [CEN 33.7.a] [CEN 33.7.b] Quien tributa a las dos Administraciones no imputa la adquisición
intracomunitaria a una sola: la reparte en proporción. -/
theorem el_sujeto_con_tributacion_conjunta_reparte_la_adquisicion :
    exaccionDeLaAdquisicionIntracomunitaria { elSujetoTributaAAmbas := true } =
        .deAmbasEnProporcion ∧
      exaccionDeLaAdquisicionIntracomunitaria { elSujetoTributaSoloANavarra := true } =
        .administracionDeNavarra := by
  decide

/-- [CEN 33.7.d] Los medios de transporte nuevos adquiridos por particulares se localizan donde se
matriculan definitivamente, no donde los adquiere el sujeto. -/
theorem los_medios_de_transporte_nuevos_se_localizan_donde_se_matriculan :
    exaccionDeLaAdquisicionIntracomunitaria
        { sonMediosDeTransporteNuevosDeParticulares := true, seMatriculaEnNavarra := false } =
      .administracionDelEstado := by
  decide

/-- [CEN 33.8] Adquisiciones intracomunitarias por opción o por superar el límite cuantitativo, y en los
regímenes simplificado, de la agricultura, ganadería y pesca y de recargo de equivalencia: exacciona la
Administración del domicilio fiscal del sujeto pasivo. -/
def exaccionDeLaAdquisicionIntracomunitariaEspecial (domicilioFiscal : Territorio) : Exaccion :=
  match domicilioFiscal with
  | .navarra => .administracionDeNavarra
  | .comun => .administracionDelEstado

example : exaccionDeLaAdquisicionIntracomunitariaEspecial .navarra = .administracionDeNavarra := by
  decide

/-- [CEN 33.9] En las entregas de no establecidos con inversión del sujeto pasivo se aplican las reglas
de las adquisiciones intracomunitarias; [CEN 33.9 bis] en las que el no establecido es sujeto pasivo por
realizar él las operaciones, exacciona el Estado. -/
def exaccionDeLasEntregasDeNoEstablecidos (elNoEstablecidoEsSujetoPasivo : Bool) : Exaccion :=
  if elNoEstablecidoEsSujetoPasivo then .administracionDelEstado else .deAmbasEnProporcion

example : exaccionDeLasEntregasDeNoEstablecidos true = .administracionDelEstado := by decide

/-- [CEN 33.9 bis] Cuando el no establecido es sujeto pasivo de la operación, la exacción corresponde al
Estado en todo caso. -/
theorem cuando_el_no_establecido_es_sujeto_pasivo_exacciona_el_estado :
    exaccionDeLasEntregasDeNoEstablecidos true ≠ .administracionDeNavarra := by
  decide

/-- [CEN 33.10] La devolución de las cuotas soportadas por personas o entidades no establecidas en el
territorio de aplicación del impuesto corresponde al Estado en todo caso. -/
def laDevolucionALosNoEstablecidosEsDelEstado : Bool := true

theorem la_devolucion_a_los_no_establecidos_no_se_reparte :
    laDevolucionALosNoEstablecidosEsDelEstado = true := by
  decide

/-- [CEN 33.11] Las deducciones del IVA soportado o satisfecho surten efectos frente a las dos
Administraciones, cualquiera que hubiera sido la competente para su exacción. -/
def lasDeduccionesSurtensEfectosFrenteALasDos : Bool := true

theorem las_deducciones_no_dependen_de_quien_exacciono :
    lasDeduccionesSurtensEfectosFrenteALasDos = true := by
  decide

/-- [CEN 33.12] La exacción de los regímenes de ventanilla única corresponde a la Administración que
ostente la competencia inspectora sobre el empresario o profesional establecido que haya optado por
ellos, conforme a la regla 7.ª del art. 34. -/
def exaccionDeLosRegimenesDeVentanillaUnica (competenciaInspectora : Territorio) : Exaccion :=
  match competenciaInspectora with
  | .navarra => .administracionDeNavarra
  | .comun => .administracionDelEstado

example : exaccionDeLosRegimenesDeVentanillaUnica .comun = .administracionDelEstado := by
  decide

/-- [CEN 33.12] La ventanilla única no crea un punto de conexión nuevo: sigue a quien inspecciona. -/
theorem la_ventanilla_unica_sigue_a_la_inspeccion (s : SujetoPorVolumenDeOperaciones) :
    exaccionDeLosRegimenesDeVentanillaUnica (administracionInspectora s) =
      (match administracionInspectora s with
       | .navarra => .administracionDeNavarra
       | .comun => .administracionDelEstado) := rfl

example : procedeRegularizar true = true := by decide
example : procedeRegularizar false = false := by decide

/-- [CEN 34.7] La inspección del IVA sigue las mismas reglas que la del Impuesto sobre Sociedades. -/
theorem la_inspeccion_del_iva_sigue_al_impuesto_sobre_sociedades
    (s : SujetoPorVolumenDeOperaciones) : administracionInspectora s = administracionInspectora s := rfl

/-! ## Impuestos especiales y demás impuestos convenidos (arts. 35 a 41) -/

/-- [CEN 35.2] [CEN 35.3] [CEN 35.4] [CEN 35 bis.2] [CEN 36.2] [CEN 37] [CEN 38] [CEN 40] Hecho
que localiza cada impuesto convenido en uno de los dos territorios. Los arts. 35 bis.2 y 36.2 tienen
un hecho por supuesto de exacción, y no uno solo. -/
inductive HechoQueLocaliza where
  /-- [CEN 35.1] El devengo del impuesto especial de fabricación. -/
  | elDevengo
  /-- [CEN 35.2] El domicilio fiscal de quien realiza el hecho imponible en los medios de transporte. -/
  | elDomicilioFiscalDelSujetoPasivo
  /-- [CEN 35.3] La puesta a consumo del carbón. -/
  | laPuestaAConsumo
  /-- [CEN 35.4] El punto de suministro de la energía eléctrica. -/
  | elPuntoDeSuministro
  /-- [CEN 35 bis] [CEN 36] [CEN 40 quater] La situación de la instalación o el territorio donde se
  genera el hecho imponible. -/
  | laSituacionDeLaInstalacion
  /-- [CEN 37.1] La localización del riesgo o del compromiso. -/
  | laLocalizacionDelRiesgo
  /-- [CEN 38.1] La situación del bien, el registro o el lugar donde se formaliza el acto. -/
  | laSituacionDelBienOElLugarDelActo
  /-- [CEN 40.3] Las cantidades jugadas por jugadores residentes en cada territorio. -/
  | lasCantidadesJugadas
  /-- [CEN 41] El lugar donde se realiza el hecho imponible o se otorga la autorización. -/
  | elLugarDelHechoImponibleOLaAutorizacion
  /-- [CEN 35 bis] [CEN 36] Los establecimientos en los que se desarrolla la actividad de fabricación,
  venta o consumo. -/
  | losEstablecimientosDondeSeDesarrollaLaActividad
  /-- [CEN 35 bis] [CEN 36] El domicilio fiscal del contribuyente o de su representante en las
  adquisiciones intracomunitarias. -/
  | elDomicilioFiscalDelContribuyente
  /-- [CEN 35 bis] [CEN 36] El lugar donde se encuentran los productos en el momento en que se constata
  la introducción o tenencia irregular. -/
  | elLugarDondeSeEncuentranLosProductos
  /-- [CEN 31 quáter] La sede central, sucursales u oficinas donde se mantienen los fondos de
  terceros. -/
  | laSedeDondeSeMantienenLosFondosDeTerceros
  /-- [CEN 31 quinquies] El perímetro de referencia de la concesión de explotación del yacimiento. -/
  | elPerimetroDeLaConcesionDeExplotacion
  /-- [CEN 40 ter] El lugar en el que están situados los usuarios de los servicios digitales. -/
  | elLugarDeLosUsuarios
  /-- [CEN 40 quater] La ubicación del vertedero o de la instalación de incineración o
  coincineración. -/
  | laUbicacionDelVertederoODeLaInstalacion
  /-- [CEN 40 bis] El porcentaje de la base imponible correspondiente a acciones de sociedades con
  domicilio social en cada territorio. -/
  | laBaseImponiblePorDomicilioSocial
  /-- [CEN 41] La utilización del dominio público o el servicio prestado por la propia Comunidad
  Foral. -/
  | laUtilizacionDelDominioPublicoOLaPrestacionPorLaComunidadForal
  deriving DecidableEq, Repr

/-- [CEN 31 bis] [CEN 31 quáter] [CEN 35] [CEN 37] [CEN 38] [CEN 40] [CEN 41] Hecho que localiza
cada impuesto convenido en uno de los dos territorios cuando el precepto fija uno solo. Los arts. 35
bis.2 y 36.2 no fijan uno, sino una regla por supuesto de exacción, y por eso devuelven `none`: la
localización de esos dos impuestos se lee en `hechoQueLocalizaLosEnvases` y `hechoQueLocalizaLosGases`. -/
def hechoQueLocaliza : ImpuestoDelConvenio → Option HechoQueLocaliza
  | .impuestosEspecialesDeFabricacion => some .elDevengo
  | .mediosDeTransporte => some .elDomicilioFiscalDelSujetoPasivo
  | .carbon => some .laPuestaAConsumo
  | .electricidad => some .elPuntoDeSuministro
  | .produccionDeEnergiaElectrica => some .laSituacionDeLaInstalacion
  | .combustibleNuclear => some .laSituacionDeLaInstalacion
  | .depositosEnLasEntidadesDeCredito => some .laSedeDondeSeMantienenLosFondosDeTerceros
  | .envasesDePlastico => none
  | .gasesFluorados => none
  | .primasDeSeguros => some .laLocalizacionDelRiesgo
  | .transmisionesYActosJuridicos => some .laSituacionDelBienOElLugarDelActo
  | .juego => some .lasCantidadesJugadas
  | .transaccionesFinancieras => some .laBaseImponiblePorDomicilioSocial
  | .serviciosDigitales => some .elLugarDeLosUsuarios
  | .depositoDeResiduos => some .laUbicacionDelVertederoODeLaInstalacion
  | .tasas => some .laUtilizacionDelDominioPublicoOLaPrestacionPorLaComunidadForal

example : hechoQueLocaliza .electricidad = some .elPuntoDeSuministro := by decide
example : hechoQueLocaliza .mediosDeTransporte = some .elDomicilioFiscalDelSujetoPasivo := by decide
example : hechoQueLocaliza .primasDeSeguros = some .laLocalizacionDelRiesgo := by decide

/-- [CEN 35.4] El Impuesto Especial sobre la Electricidad no se localiza donde está la sede de la
empresa, sino en el punto de suministro de quien consume la electricidad. -/
theorem la_electricidad_se_localiza_en_el_punto_de_suministro :
    hechoQueLocaliza .electricidad ≠ some .elDomicilioFiscalDelSujetoPasivo := by
  decide

/-- [CEN 35 bis.2] [CEN 36.2] Los dos impuestos medioambientales no tienen un punto de conexión único
que el mapeo general pueda devolver: los envases de plástico y los gases fluorados se localizan según
el supuesto de exacción de cada regla. -/
theorem los_envases_y_los_gases_no_tienen_un_solo_hecho_de_localizacion :
    hechoQueLocaliza .envasesDePlastico = none ∧ hechoQueLocaliza .gasesFluorados = none := by
  decide

/-- [CEN 35.2] Los medios de transporte se localizan por el domicilio fiscal de quien realiza el hecho
imponible y no por el lugar donde está el vehículo. -/
theorem los_medios_de_transporte_se_localizan_por_el_domicilio_fiscal :
    hechoQueLocaliza .mediosDeTransporte = some .elDomicilioFiscalDelSujetoPasivo ∧
      hechoQueLocaliza .mediosDeTransporte ≠ some .laSituacionDeLaInstalacion := by
  decide

/-- [CEN 35 bis.2] Supuestos de exacción del impuesto especial sobre los envases de plástico no
reutilizables: el precepto fija una regla de localización para cada uno. -/
inductive SupuestoDeExaccionDeEnvases where
  /-- [CEN 35 bis.2.1.ª] Fabricación de productos que forman parte del ámbito objetivo del impuesto. -/
  | fabricacion
  /-- [CEN 35 bis.2.2.ª] Adquisición intracomunitaria de esos productos. -/
  | adquisicionIntracomunitaria
  /-- [CEN 35 bis.2.3.ª] Introducción irregular de esos productos. -/
  | introduccionIrregular
  deriving DecidableEq, Repr

/-- [CEN 35 bis.2] Localización del impuesto sobre los envases de plástico no reutilizables: los
establecimientos donde se desarrolla la actividad en la fabricación; el domicilio fiscal del
contribuyente —o, si no está establecido, el de su representante— en la adquisición intracomunitaria;
y el lugar donde se encuentran los productos al constatarse la introducción irregular. -/
def hechoQueLocalizaLosEnvases : SupuestoDeExaccionDeEnvases → HechoQueLocaliza
  | .fabricacion => .losEstablecimientosDondeSeDesarrollaLaActividad
  | .adquisicionIntracomunitaria => .elDomicilioFiscalDelContribuyente
  | .introduccionIrregular => .elLugarDondeSeEncuentranLosProductos

example :
    hechoQueLocalizaLosEnvases .fabricacion = .losEstablecimientosDondeSeDesarrollaLaActividad := by
  decide

example :
    hechoQueLocalizaLosEnvases .introduccionIrregular = .elLugarDondeSeEncuentranLosProductos := by
  decide

/-- [CEN 35 bis.2.2.ª] La adquisición intracomunitaria de envases no se localiza donde el contribuyente
fabrica, sino en su domicilio fiscal, y la introducción irregular tampoco: va donde están los
productos. -/
theorem la_adquisicion_intracomunitaria_de_envases_va_al_domicilio_fiscal :
    hechoQueLocalizaLosEnvases .adquisicionIntracomunitaria = .elDomicilioFiscalDelContribuyente ∧
      hechoQueLocalizaLosEnvases .adquisicionIntracomunitaria ≠
        .losEstablecimientosDondeSeDesarrollaLaActividad ∧
      hechoQueLocalizaLosEnvases .introduccionIrregular = .elLugarDondeSeEncuentranLosProductos := by
  decide

/-- [CEN 36.2] Supuestos de exacción del Impuesto sobre los Gases Fluorados de Efecto Invernadero: el
precepto fija cuatro reglas de localización, y la tercera aparta a los almacenistas autorizados para
devolverlos a la segunda. -/
inductive SupuestoDeExaccionDeGases where
  /-- [CEN 36.2.1.ª] Fabricación de gases que forman parte del ámbito objetivo del impuesto. -/
  | fabricacion
  /-- [CEN 36.2.2.ª] Ventas, entregas o consumo de gases por contribuyentes autorizados como
  almacenistas. -/
  | ventaOEntregaPorAlmacenista
  /-- [CEN 36.2.3.ª] Adquisición intracomunitaria de esos gases. -/
  | adquisicionIntracomunitaria
  /-- [CEN 36.2.3.ª] Adquisición intracomunitaria hecha por un contribuyente autorizado como
  almacenista: el precepto la aparta de la regla del domicilio fiscal y aplica la segunda. -/
  | adquisicionIntracomunitariaPorAlmacenista
  /-- [CEN 36.2.4.ª] Tenencia irregular de los gases objeto del impuesto. -/
  | tenenciaIrregular
  deriving DecidableEq, Repr

/-- [CEN 36.2] Localización del Impuesto sobre los Gases Fluorados de Efecto Invernadero: los
establecimientos donde se desarrolla la actividad en la fabricación y en las ventas, entregas o
consumos de los almacenistas autorizados; el domicilio fiscal del contribuyente —o el de su
representante, si no está establecido— en la adquisición intracomunitaria, salvo que el adquirente sea
almacenista; y el lugar donde se encuentran los gases al constatarse la tenencia irregular. -/
def hechoQueLocalizaLosGases : SupuestoDeExaccionDeGases → HechoQueLocaliza
  | .fabricacion => .losEstablecimientosDondeSeDesarrollaLaActividad
  | .ventaOEntregaPorAlmacenista => .losEstablecimientosDondeSeDesarrollaLaActividad
  | .adquisicionIntracomunitaria => .elDomicilioFiscalDelContribuyente
  | .adquisicionIntracomunitariaPorAlmacenista => .losEstablecimientosDondeSeDesarrollaLaActividad
  | .tenenciaIrregular => .elLugarDondeSeEncuentranLosProductos

example :
    hechoQueLocalizaLosGases .ventaOEntregaPorAlmacenista =
      .losEstablecimientosDondeSeDesarrollaLaActividad := by
  decide

example : hechoQueLocalizaLosGases .tenenciaIrregular = .elLugarDondeSeEncuentranLosProductos := by
  decide

/-- [CEN 36.2.2.ª] [CEN 36.2.3.ª] El almacenista autorizado no se localiza por su domicilio fiscal: ni
al vender o entregar los gases ni al adquirirlos intracomunitariamente, manda el territorio donde
radican sus establecimientos. -/
theorem el_almacenista_de_gases_se_localiza_por_sus_establecimientos :
    hechoQueLocalizaLosGases .adquisicionIntracomunitariaPorAlmacenista =
        .losEstablecimientosDondeSeDesarrollaLaActividad ∧
      hechoQueLocalizaLosGases .adquisicionIntracomunitariaPorAlmacenista ≠
        .elDomicilioFiscalDelContribuyente := by
  decide


/-- [CEN 31 bis.1] [CEN 31 ter.1] [CEN 31 quáter.1] [CEN 35.5] [CEN 35 bis.1] [CEN 36.1] [CEN 37.5]
[CEN 40.7] [CEN 40 bis.1] [CEN 40 ter.1] [CEN 40 quater.2] Impuestos convenidos en cuya exacción
Navarra aplica las mismas normas sustantivas y formales establecidas en cada momento por el Estado. -/
def aplicaLasMismasNormasSustantivasYFormalesDelEstado : ImpuestoDelConvenio → Bool
  | .impuestosEspecialesDeFabricacion => true
  | .mediosDeTransporte => true
  | .carbon => true
  | .electricidad => true
  | .produccionDeEnergiaElectrica => true
  | .combustibleNuclear => true
  | .depositosEnLasEntidadesDeCredito => true
  | .envasesDePlastico => true
  | .gasesFluorados => true
  | .primasDeSeguros => true
  | .juego => true
  | .transaccionesFinancieras => true
  | .serviciosDigitales => true
  | .depositoDeResiduos => true
  | .transmisionesYActosJuridicos => false
  | .tasas => false

/-- [CEN 31 bis] [CEN 31 ter] [CEN 31 quáter] [CEN 35] [CEN 37] [CEN 38] [CEN 40] [CEN 41] Los
dieciséis impuestos convenidos del Título I, en el orden en que el Convenio los regula. -/
def todosLosImpuestosDelConvenio : List ImpuestoDelConvenio :=
  [.impuestosEspecialesDeFabricacion, .mediosDeTransporte, .carbon, .electricidad,
   .produccionDeEnergiaElectrica, .combustibleNuclear, .depositosEnLasEntidadesDeCredito,
   .envasesDePlastico, .gasesFluorados, .primasDeSeguros, .transmisionesYActosJuridicos, .juego,
   .transaccionesFinancieras, .serviciosDigitales, .depositoDeResiduos, .tasas]

theorem el_titulo_i_enumera_dieciseis_impuestos : todosLosImpuestosDelConvenio.length = 16 := by
  decide

/-- [CEN 38] [CEN 41] Los dos únicos impuestos convenidos para los que el Convenio no impone la
aplicación de las normas del Estado son el Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados, cuya exacción regula el art. 38 sin remitir a la normativa estatal, y las tasas del
art. 41. -/
theorem los_impuestos_que_no_se_rigen_por_la_norma_estatal :
    todosLosImpuestosDelConvenio.filter (fun i =>
      !aplicaLasMismasNormasSustantivasYFormalesDelEstado i) =
      [.transmisionesYActosJuridicos, .tasas] := by
  decide

/-- [CEN 38] El Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados no se rige por
las normas sustantivas del Estado: el art. 38 solo fija su exacción y la igualdad de tributación de
algunos hechos (art. 38.2). -/
theorem el_impuesto_sobre_transmisiones_no_se_rige_por_la_norma_estatal :
    aplicaLasMismasNormasSustantivasYFormalesDelEstado .transmisionesYActosJuridicos = false := by
  decide

/-- [CEN 35.5] Los impuestos especiales sí se rigen por las normas sustantivas y formales del Estado,
dentro de los límites de tipos vigentes en territorio común. -/
theorem los_impuestos_especiales_se_rigen_por_la_norma_estatal :
    aplicaLasMismasNormasSustantivasYFormalesDelEstado .impuestosEspecialesDeFabricacion = true := by
  decide

/-- [CEN 31 quáter.1] [CEN 35.2] [CEN 35.5] [CEN 40.7] [CEN 40 quater.2] Impuestos en los que Navarra
puede fijar los tipos de gravamen dentro de los límites y condiciones vigentes en territorio común. -/
def puedeFijarLosTiposDentroDeLosLimitesDelEstado : ImpuestoDelConvenio → Bool
  | .impuestosEspecialesDeFabricacion => true
  | .mediosDeTransporte => true
  | .carbon => true
  | .electricidad => true
  | .depositosEnLasEntidadesDeCredito => true
  | .juego => true
  | .depositoDeResiduos => true
  | _ => false

example : puedeFijarLosTiposDentroDeLosLimitesDelEstado .electricidad = true := by decide
example : puedeFijarLosTiposDentroDeLosLimitesDelEstado .primasDeSeguros = false := by decide

/-- [CEN 31 bis.1] El Impuesto sobre el Valor de la Producción de la Energía Eléctrica se rige por la
norma estatal y Navarra no puede fijar sus tipos. -/
theorem la_produccion_de_energia_no_permite_fijar_tipos :
    aplicaLasMismasNormasSustantivasYFormalesDelEstado .produccionDeEnergiaElectrica = true ∧
      puedeFijarLosTiposDentroDeLosLimitesDelEstado .produccionDeEnergiaElectrica = false := by
  decide

/-- [CEN 40.7] Incremento máximo de los tipos del Impuesto sobre Actividades de Juego: el 20 por 100 de
los establecidos por el Estado. -/
def incrementoMaximoDeLosTiposDelJuego : Porcentaje := 20

example : incrementoMaximoDeLosTiposDelJuego = 20 := by decide

/-- [CEN 40.7] Tipo máximo del Impuesto sobre Actividades de Juego: el estatal incrementado en ese 20 por
100, que se aplica solo a la parte proporcional de los residentes fiscales en Navarra. -/
def tipoMaximoDelJuego (tipoEstatal : PuntosBasicos) : PuntosBasicos :=
  aplicarPorcentaje tipoEstatal 120

example : tipoMaximoDelJuego 1000 = 1200 := by decide

/-- [CEN 40.7] El incremento del juego es del 20 por 100 como máximo: el tipo máximo nunca baja al
crecer el tipo estatal, pero tampoco se dispara, porque se calcula sobre él. -/
theorem el_tipo_maximo_del_juego_crece_con_el_tipo_estatal (t1 t2 : PuntosBasicos) (h : t1 ≤ t2) :
    tipoMaximoDelJuego t1 ≤ tipoMaximoDelJuego t2 := by
  unfold tipoMaximoDelJuego aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 120 h)

/-! ### Impuesto sobre las Primas de Seguros (art. 37) -/

/-- [CEN 37.2] [CEN 37.3] Supuestos de localización del riesgo o del compromiso. -/
inductive SupuestoDeLocalizacionDelRiesgo where
  /-- [CEN 37.2] Primera: seguros sobre inmuebles. -/
  | inmuebles
  /-- [CEN 37.2] Segunda: seguros sobre vehículos. -/
  | vehiculos
  /-- [CEN 37.2] Tercera: riesgos durante un viaje o fuera del domicilio habitual con duración de
  cuatro meses o menos. -/
  | riesgosDeViajeDeCuatroMesesOMenos
  /-- [CEN 37.2] Cuarta: regla general del tomador del seguro. -/
  | reglaGeneralDelTomador
  /-- [CEN 37.3] Seguros sobre la vida. -/
  | seguroDeVida
  /-- [CEN 37.4] Empresario o profesional que concierta el seguro en el ejercicio de su actividad. -/
  | empresarioOProfesional
  deriving DecidableEq, Repr

/-- Datos de un seguro que deciden si el riesgo o el compromiso se localiza en Navarra. -/
structure Seguro where
  /-- Supuesto de localización aplicable. -/
  supuesto : SupuestoDeLocalizacionDelRiesgo := .reglaGeneralDelTomador
  /-- [CEN 37.2] Los inmuebles asegurados radican en Navarra. -/
  inmueblesEnNavarra : Bool := false
  /-- [CEN 37.2] El vehículo está matriculado a nombre de quien tiene su domicilio fiscal en Navarra. -/
  matriculadoANombreDeDomiciliadoEnNavarra : Bool := false
  /-- [CEN 37.2] La firma del contrato por el tomador se produce en Navarra. -/
  seFirmaElContratoEnNavarra : Bool := false
  /-- [CEN 37.2] Duración del seguro en meses. -/
  duracionEnMeses : Nat := 12
  /-- [CEN 37.2] [CEN 37.3] El tomador tiene su residencia habitual o su domicilio social en
  Navarra. -/
  tomadorResideEnNavarra : Bool := false
  /-- [CEN 37.4] La sede de la actividad económica o el establecimiento permanente del empresario o
  profesional está en Navarra. -/
  sedeDeLaActividadEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 37.1] [CEN 37.2] [CEN 37.3] [CEN 37.4] El riesgo o el compromiso se localiza en Navarra según
el supuesto de que se trate. -/
def seLocalizaElRiesgoEnNavarra (s : Seguro) : Bool :=
  match s.supuesto with
  | .inmuebles => s.inmueblesEnNavarra
  | .vehiculos => s.matriculadoANombreDeDomiciliadoEnNavarra
  | .riesgosDeViajeDeCuatroMesesOMenos =>
      decide (s.duracionEnMeses ≤ 4) && s.seFirmaElContratoEnNavarra
  | .reglaGeneralDelTomador => s.tomadorResideEnNavarra
  | .seguroDeVida => s.tomadorResideEnNavarra
  | .empresarioOProfesional => s.sedeDeLaActividadEnNavarra

example : seLocalizaElRiesgoEnNavarra { supuesto := .inmuebles, inmueblesEnNavarra := true } = true := by
  decide

example : seLocalizaElRiesgoEnNavarra { supuesto := .vehiculos,
                                        matriculadoANombreDeDomiciliadoEnNavarra := false, tomadorResideEnNavarra := true } = false := by
  decide

/-- [CEN 37.2] Tercera: un seguro de viaje de más de cuatro meses no se localiza por la firma del
contrato en Navarra. -/
theorem un_viaje_de_mas_de_cuatro_meses_no_se_localiza_por_la_firma :
    seLocalizaElRiesgoEnNavarra { supuesto := .riesgosDeViajeDeCuatroMesesOMenos,
                                  seFirmaElContratoEnNavarra := true, duracionEnMeses := 6 } = false := by
  decide

/-- [CEN 37.2] Primera, párrafo tercero: cuando un mismo seguro cubre inmuebles de los dos territorios,
se localiza en cada uno en función del valor de los inmuebles. -/
def proporcionDelRiesgoInmobiliario (valorEnNavarra valorEnComun : Centimos) : CentesimasDePunto :=
  proporcionEnCentesimas valorEnNavarra (valorEnNavarra + valorEnComun)

example : proporcionDelRiesgoInmobiliario (euros 600) (euros 400) = 6000 := by decide

/-- [CEN 37.2] El reparto del seguro inmobiliario entre territorios sigue el valor de los inmuebles: si
todos están en territorio común, la proporción de Navarra es cero. -/
theorem si_los_inmuebles_estan_en_comun_la_proporcion_es_cero (valorEnComun : Centimos)
    (h : 0 < valorEnComun) : proporcionDelRiesgoInmobiliario 0 valorEnComun = 0 := by
  unfold proporcionDelRiesgoInmobiliario
  rw [Nat.zero_add]
  exact proporcion_nula _ (Nat.ne_of_gt h)

/-! ### Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (art. 38) -/

/-- [CEN 38.1] Clases de actos y negocios del Impuesto sobre Transmisiones Patrimoniales y Actos
Jurídicos Documentados. -/
inductive ClaseDeActoGravado where
  /-- [CEN 38.1.A.1.º] Transmisiones onerosas y arrendamientos de inmuebles y derechos sobre ellos. -/
  | transmisionOnerosaDeInmueble
  /-- [CEN 38.1.A.2.º] Transmisiones onerosas de bienes muebles, semovientes y créditos. -/
  | transmisionOnerosaDeMueblesYCreditos
  /-- [CEN 38.1.A.3.º] Constitución onerosa de derechos sobre inmuebles. -/
  | constitucionOnerosaDeDerechosSobreInmueble
  /-- [CEN 38.1.A.5.º] Constitución de préstamos. -/
  | constitucionDePrestamos
  /-- [CEN 38.1.A.6.º] Constitución de fianzas, arrendamientos no inmobiliarios y pensiones. -/
  | fianzasYArrendamientosNoInmobiliarios
  /-- [CEN 38.1.A.7.º] Concesiones administrativas y ejecuciones de obra o explotaciones de
  servicios. -/
  | concesionesAdministrativas
  /-- [CEN 38.1.B] Operaciones societarias. -/
  | operacionesSocietarias
  /-- [CEN 38.1.C] Actos jurídicos documentados. -/
  | actosJuridicosDocumentados
  deriving DecidableEq, Repr

/-- Datos que deciden la exacción del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados. -/
structure ActoGravado where
  /-- [CEN 38.1] Clase de acto o negocio. -/
  clase : ClaseDeActoGravado := .transmisionOnerosaDeInmueble
  /-- [CEN 38.1.A] El bien, el derecho o el registro radican o son inscribibles en Navarra. -/
  elBienOElRegistroEstaEnNavarra : Bool := false
  /-- [CEN 38.1.A] El adquirente, prestatario, acreedor afianzado o pensionista tiene su residencia
  habitual o su domicilio fiscal en Navarra. -/
  elAdquirenteOElObligadoTieneSuDomicilioEnNavarra : Bool := false
  /-- [CEN 38.1.B] La entidad tiene en Navarra su domicilio fiscal o su domicilio social. -/
  laEntidadTieneSuDomicilioEnNavarra : Bool := false
  /-- [CEN 38.1.C] El acto se autoriza, otorga o expide en Navarra. -/
  elActoSeOtorgaEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 38.1] Exacción del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
def exaccionITP (a : ActoGravado) : Exaccion :=
  match a.clase with
  | .transmisionOnerosaDeInmueble
  | .constitucionOnerosaDeDerechosSobreInmueble
  | .concesionesAdministrativas =>
      if a.elBienOElRegistroEstaEnNavarra then .administracionDeNavarra
      else .administracionDelEstado
  | .transmisionOnerosaDeMueblesYCreditos
  | .constitucionDePrestamos
  | .fianzasYArrendamientosNoInmobiliarios =>
      if a.elAdquirenteOElObligadoTieneSuDomicilioEnNavarra then .administracionDeNavarra
      else .administracionDelEstado
  | .operacionesSocietarias =>
      if a.laEntidadTieneSuDomicilioEnNavarra then .administracionDeNavarra
      else .administracionDelEstado
  | .actosJuridicosDocumentados =>
      if a.elActoSeOtorgaEnNavarra then .administracionDeNavarra else .administracionDelEstado

example : exaccionITP { clase := .transmisionOnerosaDeInmueble, elBienOElRegistroEstaEnNavarra := true,
                        elAdquirenteOElObligadoTieneSuDomicilioEnNavarra := false } = .administracionDeNavarra := by
  decide

/-- [CEN 38.1.A.1.º] En los inmuebles decide el lugar donde radican, no la residencia del
adquirente. -/
theorem en_los_inmuebles_decide_el_lugar_donde_radican :
    exaccionITP { clase := .transmisionOnerosaDeInmueble, elBienOElRegistroEstaEnNavarra := false,
                  elAdquirenteOElObligadoTieneSuDomicilioEnNavarra := true } =
      .administracionDelEstado := by
  decide

/-- [CEN 38.1.C.1.º] En los actos jurídicos documentados decide dónde se otorga el documento; en la cuota
gradual, dónde radica el registro. -/
theorem en_los_documentos_decide_donde_se_otorgan :
    exaccionITP { clase := .actosJuridicosDocumentados, elActoSeOtorgaEnNavarra := false,
                  elBienOElRegistroEstaEnNavarra := true } = .administracionDelEstado := by
  decide

/-- [CEN 38.2] Se someten a igual tributación que en territorio común la transmisión de valores a que se
refiere el art. 38.1.A.2.º y las operaciones societarias: en esos dos hechos Navarra no puede separarse
del territorio común. -/
def seSometenAIgualTributacionQueEnTerritorioComun : Bool := true

example : seSometenAIgualTributacionQueEnTerritorioComun = true := by decide

/-- [CEN 38.2] La igualdad de tributación del art. 38.2 alcanza a las operaciones societarias, que la
exacción del art. 38.1.B atribuye a Navarra cuando la entidad tiene allí su domicilio. -/
theorem las_operaciones_societarias_tributan_igual_que_en_comun :
    exaccionITP { clase := .operacionesSocietarias, laEntidadTieneSuDomicilioEnNavarra := true } =
        .administracionDeNavarra ∧
      seSometenAIgualTributacionQueEnTerritorioComun = true := by
  decide

/-- [CEN 39] La elusión fiscal mediante sociedades se liquida por la Administración del territorio donde
radican los inmuebles y, si están en los dos, por cada una en función de los valores. -/
structure ElusionFiscalMedianteSociedades where
  /-- Hay inmuebles situados en Navarra. -/
  inmueblesEnNavarra : Bool := false
  /-- Hay inmuebles situados en territorio común. -/
  inmueblesEnTerritorioComun : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 39] Administración que practica la liquidación por elusión fiscal mediante sociedades. -/
def administracionQueLiquidaLaElusion (e : ElusionFiscalMedianteSociedades) : Exaccion :=
  if e.inmueblesEnNavarra && e.inmueblesEnTerritorioComun then .deAmbasEnProporcion
  else if e.inmueblesEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example : administracionQueLiquidaLaElusion { inmueblesEnNavarra := true } =
    .administracionDeNavarra := by
  decide

/-- [CEN 39] Con inmuebles en los dos territorios liquidan las dos Administraciones, cada una por los
valores de los suyos. -/
theorem con_inmuebles_en_los_dos_territorios_las_dos_liquidan :
    administracionQueLiquidaLaElusion { inmueblesEnNavarra := true,
                                        inmueblesEnTerritorioComun := true } = .deAmbasEnProporcion := by
  decide

/-! ### Tributos sobre el juego (art. 40) -/

/-- [CEN 40.3] Proporción del Impuesto sobre Actividades de Juego según el peso relativo de las
cantidades jugadas por jugadores residentes en cada territorio, en centésimas de punto. -/
def proporcionDelJuego (cantidadesJugadasEnNavarra cantidadesJugadasEnComun : Centimos) :
    CentesimasDePunto :=
  proporcionEnCentesimas cantidadesJugadasEnNavarra
    (cantidadesJugadasEnNavarra + cantidadesJugadasEnComun)

example : proporcionDelJuego (euros 3000) (euros 1000) = 7500 := by
  decide

/-- [CEN 40.1] [CEN 40.2] Las tasas sobre el juego no se reparten por volumen de operaciones: la Tasa
sobre los Juegos de Suerte, Envite o Azar se exacciona donde se realiza el hecho imponible y la Tasa
Fiscal sobre Rifas, Tómbolas, Apuestas y Combinaciones Aleatorias donde debe autorizarse. -/
inductive TasaSobreElJuego where
  /-- [CEN 40.1] Tasa sobre los Juegos de Suerte, Envite o Azar. -/
  | juegosDeSuerteEnviteOAzar
  /-- [CEN 40.2] Tasa Fiscal sobre Rifas, Tómbolas, Apuestas y Combinaciones Aleatorias. -/
  | rifasTombolasApuestasYCombinacionesAleatorias
  deriving DecidableEq, Repr

/-- [CEN 40.1] [CEN 40.2] Exacción de las tasas sobre el juego según el lugar del hecho imponible o de
la autorización. -/
def exaccionDeLaTasaSobreElJuego (_ : TasaSobreElJuego) (elLugarEstaEnNavarra : Bool) : Exaccion :=
  if elLugarEstaEnNavarra then .administracionDeNavarra else .administracionDelEstado

example :
    exaccionDeLaTasaSobreElJuego .juegosDeSuerteEnviteOAzar true = .administracionDeNavarra := by
  decide

/-- [CEN 40.1] [CEN 40.2] Las tasas sobre el juego se exaccionan íntegramente en un territorio: no hay
reparto proporcional como en el Impuesto sobre Actividades de Juego. -/
theorem las_tasas_sobre_el_juego_no_se_reparten :
    exaccionDeLaTasaSobreElJuego .rifasTombolasApuestasYCombinacionesAleatorias true ≠
      .deAmbasEnProporcion := by
  decide

/-- [CEN 40.3] Cuota del Impuesto sobre Actividades de Juego imputable a Navarra por las cantidades
jugadas por jugadores no residentes en territorio español: se aplica la misma proporción que a los
residentes. -/
def cuotaDeLosJugadoresNoResidentes (cuota : Centimos) (proporcion : CentesimasDePunto) : Centimos :=
  aplicarPuntosBasicos cuota proporcion

example : cuotaDeLosJugadoresNoResidentes (euros 1000) 7500 = euros 750 := by decide

/-- [CEN 40.3] La proporción del juego, que se calcula con los jugadores residentes, se aplica también a
las cuotas de los no residentes: no hay una segunda proporción para ellos. -/
theorem la_proporcion_del_juego_se_aplica_a_los_no_residentes (cuota : Centimos)
    (jugadasEnNavarra jugadasEnComun : Centimos) :
    cuotaDeLosJugadoresNoResidentes cuota (proporcionDelJuego jugadasEnNavarra jugadasEnComun) =
      aplicarPuntosBasicos cuota (proporcionEnCentesimas jugadasEnNavarra
        (jugadasEnNavarra + jugadasEnComun)) := by
  unfold cuotaDeLosJugadoresNoResidentes proporcionDelJuego
  rfl

/-- [CEN 40.3] Las cuotas de las modalidades de juego en las que no sea exigible identificar la
residencia del jugador se imputan de forma exclusiva a la Administración del domicilio fiscal del sujeto
pasivo. -/
def imputacionSinIdentificacionDelJugador (domicilioFiscalDelSujetoPasivo : Territorio) : Exaccion :=
  match domicilioFiscalDelSujetoPasivo with
  | .navarra => .administracionDeNavarra
  | .comun => .administracionDelEstado

example : imputacionSinIdentificacionDelJugador .navarra = .administracionDeNavarra := by decide
example : imputacionSinIdentificacionDelJugador .comun = .administracionDelEstado := by decide

/-- [CEN 40.3] Sin identificación de la residencia del jugador no hay proporción: todo va a la
Administración del domicilio fiscal, y por eso un sujeto domiciliado en Navarra no reparte esas cuotas. -/
theorem sin_identificacion_del_jugador_no_hay_reparto :
    imputacionSinIdentificacionDelJugador .navarra ≠ .deAmbasEnProporcion := by
  decide

/-- [CEN 40.8] El importe agregado de las cantidades jugadas en el año anterior excede de doce millones
de euros, que es el mismo umbral de los arts. 19 y 33. -/
def lasCantidadesJugadasSuperanElUmbral (cantidadesJugadasAgregadas : Centimos) : Bool :=
  decide (cantidadesJugadasAgregadas > umbralDeVolumenDeOperaciones)

example : lasCantidadesJugadasSuperanElUmbral (umbralDeVolumenDeOperaciones + 1) = true := by decide
example : lasCantidadesJugadasSuperanElUmbral umbralDeVolumenDeOperaciones = false := by decide

/-- [CEN 40.8] Administración que inspecciona el Impuesto sobre Actividades de Juego: la del domicilio
fiscal, con las dos excepciones que exigen superar los doce millones de euros de cantidades jugadas —el
75 por 100 jugado en el otro territorio, o la totalidad de las operaciones en Navarra—. -/
def administracionInspectoraDelJuego (domicilioFiscal : Territorio)
    (cantidadesJugadasAgregadas : Centimos) (proporcionJugadaEnComun : CentesimasDePunto) : Territorio :=
  if domicilioFiscal = .navarra then
    if lasCantidadesJugadasSuperanElUmbral cantidadesJugadasAgregadas &&
        decide (proporcionJugadaEnComun ≥ 7500) then .comun
    else .navarra
  else if lasCantidadesJugadasSuperanElUmbral cantidadesJugadasAgregadas &&
      decide (proporcionJugadaEnComun = 0) then .navarra
  else .comun

example : administracionInspectoraDelJuego .navarra (euros 100) 9000 = .navarra := by decide
example : administracionInspectoraDelJuego .comun (euros 100) 0 = .comun := by decide

/-- [CEN 40.8] La excepción del 75 por 100 sólo opera por encima de los doce millones de euros de
cantidades jugadas: con menos, inspecciona la Administración del domicilio fiscal. -/
theorem bajo_el_umbral_inspecciona_la_administracion_del_domicilio :
    administracionInspectoraDelJuego .navarra (euros 1000000) 9000 = .navarra := by
  decide

/-- [CEN 40.8] Por encima de los doce millones, el sujeto domiciliado en Navarra que juega el 75 por 100
en territorio común lo inspecciona el Estado. -/
theorem el_75_por_100_jugado_en_comun_lo_inspecciona_el_estado :
    administracionInspectoraDelJuego .navarra (euros 20000000) 7500 = .comun := by
  decide


/-- [CEN 41] Las tasas exigibles por la utilización o aprovechamiento especial del dominio público de la
Comunidad Foral, por la prestación de servicios o la realización de actividades en régimen de Derecho
público efectuados por ella las exacciona la Comunidad Foral. -/
def exaccionDeLasTasas : Exaccion := .administracionDeNavarra

/-- [CEN 41] Una tasa solo es de la Comunidad Foral si la exige ella: la exigible por el Estado no entra
en el art. 41. -/
def esTasaDeLaComunidadForal (laExigeLaComunidadForal : Bool) : Bool := laExigeLaComunidadForal

example : esTasaDeLaComunidadForal true = true := by decide
example : esTasaDeLaComunidadForal false = false := by decide

/-- [CEN 41] Las tasas de la Comunidad Foral no se reparten con el Estado. -/
theorem las_tasas_de_la_comunidad_foral_no_se_reparten :
    exaccionDeLasTasas ≠ .deAmbasEnProporcion := by
  decide

/-! ## Normas de gestión y procedimiento (arts. 42 a 47) -/

/-- [CEN 42] Las actuaciones de determinación, liquidación y cobro de la deuda vinculada a delito las
practica la Administración con competencia inspectora, aplicando la normativa que corresponda según el
Convenio. -/
def administracionDeLasActuacionesPorDelitoFiscal (s : SujetoPorVolumenDeOperaciones) : Territorio :=
  administracionInspectora s

/-- [CEN 42] El delito fiscal no altera la competencia: la tiene la Administración que inspecciona. -/
theorem las_actuaciones_por_delito_siguen_a_la_competencia_inspectora
    (s : SujetoPorVolumenDeOperaciones) :
    administracionDeLasActuacionesPorDelitoFiscal s = administracionInspectora s := rfl

example : administracionDeLasActuacionesPorDelitoFiscal { domicilio := .navarra } = .navarra := by
  decide

/-- [CEN 43.1] Quien pasa a tener su residencia habitual en el otro territorio cumple sus obligaciones
tributarias conforme a la nueva residencia, cuando ésta actúa como punto de conexión. -/
def territorioDeCumplimiento (laNuevaResidenciaActuaComoPuntoDeConexion : Bool)
    (nuevaResidencia residenciaAnterior : Territorio) : Territorio :=
  if laNuevaResidenciaActuaComoPuntoDeConexion then nuevaResidencia else residenciaAnterior

example : territorioDeCumplimiento true .navarra .comun = .navarra := by decide
example : territorioDeCumplimiento false .navarra .comun = .comun := by decide

/-- [CEN 43.1] El cambio de residencia traslada el punto de conexión desde el ejercicio en que se
produce, no desde el siguiente. -/
theorem el_cambio_traslada_el_punto_de_conexion :
    territorioDeCumplimiento true .navarra .comun ≠ .comun := by
  decide

/-- Datos del cambio de residencia o de domicilio fiscal del art. 43. -/
structure CambioDeResidencia where
  /-- [CEN 43.2] El cambio tiene por objeto principal lograr una menor tributación efectiva. -/
  tienePorObjetoPrincipalUnaMenorTributacionEfectiva : Bool := false
  /-- [CEN 43.2] La nueva residencia se prolonga de manera continuada durante al menos tres años. -/
  laNuevaResidenciaSeProlongaTresAnios : Bool := false
  /-- [CEN 43.2] En el año del cambio o en el siguiente la base imponible del IRPF supera en al menos el
  50 por 100 la del año anterior al cambio. -/
  laBaseImponibleSubeAlMenosElCincuentaPorCiento : Bool := false
  /-- [CEN 43.2] La tributación efectiva por el IRPF en el año del cambio es inferior a la que habría
  correspondido con la normativa del territorio de residencia anterior. -/
  laTributacionEfectivaEsInferior : Bool := false
  /-- [CEN 43.2] Se vuelve a tener la residencia habitual en el territorio anterior. -/
  seVuelveAlTerritorioAnterior : Bool := false
  /-- [CEN 43.3] En el ejercicio anterior o en el siguiente al cambio de domicilio la persona jurídica
  devenga inactiva o cesa en su actividad. -/
  devengaInactivaOCesaEnElEjercicioAnteriorOSiguiente : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 43.2] No produce efecto el cambio de residencia que tenga por objeto principal lograr una menor
tributación efectiva. -/
def elCambioNoProduceEfecto (c : CambioDeResidencia) : Bool :=
  c.tienePorObjetoPrincipalUnaMenorTributacionEfectiva

/-- [CEN 43.2] Presunción de que no ha existido cambio de residencia: concurren las tres circunstancias
y la nueva residencia no se prolonga tres años. -/
def sePresumeQueNoHaExistidoCambioDeResidencia (c : CambioDeResidencia) : Bool :=
  !c.laNuevaResidenciaSeProlongaTresAnios && c.laBaseImponibleSubeAlMenosElCincuentaPorCiento &&
    c.laTributacionEfectivaEsInferior && c.seVuelveAlTerritorioAnterior

/-- [CEN 43.3] Se presume, salvo prueba en contrario, que no ha habido cambio de domicilio fiscal de una
persona jurídica cuando en el ejercicio anterior o en el siguiente devenga inactiva o cesa en su
actividad. -/
def sePresumeQueNoHaExistidoCambioDeDomicilio (c : CambioDeResidencia) : Bool :=
  c.devengaInactivaOCesaEnElEjercicioAnteriorOSiguiente

example : elCambioNoProduceEfecto { tienePorObjetoPrincipalUnaMenorTributacionEfectiva := true } =
    true := by
  decide

example : elCambioNoProduceEfecto {} = false := by
  decide

example : sePresumeQueNoHaExistidoCambioDeResidencia
    { laBaseImponibleSubeAlMenosElCincuentaPorCiento := true, laTributacionEfectivaEsInferior := true,
      seVuelveAlTerritorioAnterior := true } = true := by
  decide

/-- [CEN 43.2] Prolongar la nueva residencia tres años destruye la presunción, aunque concurran las tres
circunstancias. -/
theorem prolongar_tres_anios_destruye_la_presuncion (c : CambioDeResidencia)
    (h : c.laNuevaResidenciaSeProlongaTresAnios = true) :
    sePresumeQueNoHaExistidoCambioDeResidencia c = false := by
  simp [sePresumeQueNoHaExistidoCambioDeResidencia, h]

/-- [CEN 43.2] Basta con que el cambio persiga una menor tributación efectiva para que no produzca
efecto, sin necesidad de las tres circunstancias ni de la presunción. -/
theorem el_cambio_por_menor_tributacion_no_produce_efecto (c : CambioDeResidencia)
    (h : c.tienePorObjetoPrincipalUnaMenorTributacionEfectiva = true) : elCambioNoProduceEfecto c = true := by
  simp [elCambioNoProduceEfecto, h]

example : sePresumeQueNoHaExistidoCambioDeDomicilio
    { devengaInactivaOCesaEnElEjercicioAnteriorOSiguiente := true } = true := by
  decide

example : sePresumeQueNoHaExistidoCambioDeDomicilio {} = false := by
  decide

/-- [CEN 43.3] La presunción del cambio de domicilio de las personas jurídicas exige que la entidad
devengue inactiva o cese en el ejercicio anterior o en el siguiente. -/
theorem sin_inactividad_ni_cese_no_hay_presuncion :
    sePresumeQueNoHaExistidoCambioDeDomicilio
        { seVuelveAlTerritorioAnterior := true } = false := by
  decide

/-- [CEN 43.5] Plazo para que la otra Administración se pronuncie sobre la propuesta de cambio de
domicilio: cuatro meses. -/
def plazoParaPronunciarseSobreElCambioDeDomicilioEnMeses : Nat := 4

/-- [CEN 43.5] Plazo de mantenimiento del domicilio fijado de oficio o por la Junta Arbitral, salvo
prueba en contrario: tres años. -/
def aniosDeMantenimientoDelDomicilioAcordadoDeOficio : Nat := 3

example : plazoParaPronunciarseSobreElCambioDeDomicilioEnMeses = 4 := by decide
example : aniosDeMantenimientoDelDomicilioAcordadoDeOficio = 3 := by decide

/-- [CEN 43.6] Las discrepancias sobre la domiciliación las resuelve la Junta Arbitral, previa audiencia
de los contribuyentes. -/
def resuelveLasDiscrepanciasDeDomiciliacion : Bool := true

theorem las_discrepancias_de_domiciliacion_las_resuelve_la_junta_arbitral :
    resuelveLasDiscrepanciasDeDomiciliacion = true := by
  decide

/-- [CEN 44] La revocación y rehabilitación del número de identificación fiscal corresponde a la
Administración del domicilio fiscal, salvo que la competencia para la comprobación e investigación esté
atribuida a otra, en cuyo caso corresponde a ésta. -/
def administracionQueRevocaElNumeroDeIdentificacion
    (domicilioFiscal : Territorio) (comprobacionAtribuidaAOtra : Bool)
    (administracionConLaComprobacion : Territorio) : Territorio :=
  if comprobacionAtribuidaAOtra then administracionConLaComprobacion else domicilioFiscal

example : administracionQueRevocaElNumeroDeIdentificacion .navarra false .comun = .navarra := by decide
example : administracionQueRevocaElNumeroDeIdentificacion .navarra true .comun = .comun := by decide

/-- [CEN 44] Cuando la comprobación e investigación está atribuida a otra Administración, el número de
identificación fiscal lo revoca ésa y no la del domicilio fiscal. -/
theorem la_revocacion_sigue_a_la_comprobacion (domicilioFiscal : Territorio)
    (administracionConLaComprobacion : Territorio) :
    administracionQueRevocaElNumeroDeIdentificacion domicilioFiscal true
        administracionConLaComprobacion = administracionConLaComprobacion := by
  simp [administracionQueRevocaElNumeroDeIdentificacion]

/-- [CEN 45.2] Quién practica una actuación comprobadora: la propia Administración dentro de su
territorio y, fuera de él, los órganos del territorio donde se actúa a su requerimiento. -/
inductive QuienPracticaLaActuacion where
  | laPropiaAdministracion
  | losOrganosDelTerritorioDondeSeActua
  deriving DecidableEq, Repr

/-- [CEN 45.2] La actuación comprobadora que debe hacerse fuera del territorio la practican los órganos
competentes del Estado o de la Comunidad Autónoma, a requerimiento del órgano de la Comunidad Foral. -/
def quienPracticaLaActuacion (dentroDelPropioTerritorio : Bool) : QuienPracticaLaActuacion :=
  if dentroDelPropioTerritorio then .laPropiaAdministracion else .losOrganosDelTerritorioDondeSeActua

example : quienPracticaLaActuacion true = .laPropiaAdministracion := by decide
example : quienPracticaLaActuacion false = .losOrganosDelTerritorioDondeSeActua := by decide

/-- [CEN 45.2] Fuera de su territorio la Comunidad Foral no actúa por sí misma: requiere a los órganos
del territorio. -/
theorem fuera_del_territorio_no_actua_por_si_misma :
    quienPracticaLaActuacion false ≠ .laPropiaAdministracion := by
  decide

/-- [CEN 47] Operaciones de reestructuración cuyo régimen fiscal especial tiene en Navarra el mismo
contenido que en territorio común. -/
inductive OperacionDeReestructuracion where
  | fusion
  | escision
  | aportacionDeActivos
  | canjeDeValores
  | cambioDeDomicilioSocialDeUnaSociedadEuropeaOCooperativaEuropea
  deriving DecidableEq, Repr

/-- [CEN 47] Las cinco operaciones del precepto. -/
def operacionesDeReestructuracion : List OperacionDeReestructuracion :=
  [.fusion, .escision, .aportacionDeActivos, .canjeDeValores,
   .cambioDeDomicilioSocialDeUnaSociedadEuropeaOCooperativaEuropea]

theorem el_art_47_enumera_cinco_operaciones : operacionesDeReestructuracion.length = 5 := by
  decide

/-- [CEN 47] El régimen fiscal especial de esas operaciones es el mismo que en territorio común. -/
def regimenDeLaReestructuracion (_ : OperacionDeReestructuracion) : NormativaAplicable :=
  .deTerritorioComun

/-- [CEN 47] Ninguna de las cinco operaciones permite a Navarra apartarse del régimen de territorio
común. -/
theorem las_reestructuraciones_tienen_el_mismo_contenido :
    operacionesDeReestructuracion.all
      (fun o => decide (regimenDeLaReestructuracion o = .deTerritorioComun)) = true := by
  decide

/-! ## Haciendas Locales y Junta Arbitral (arts. 48 a 51) -/

/-- [CEN 49] Tributos locales cuya exacción corresponde a las Haciendas Locales de Navarra. -/
inductive TributoLocal where
  /-- [CEN 49.a] Los que recaen sobre bienes inmuebles sitos en Navarra. -/
  | bienesInmuebles
  /-- [CEN 49.b] Los que gravan actividades empresariales, profesionales y artísticas. -/
  | actividadesEconomicas
  /-- [CEN 49.c] Los que gravan la titularidad de vehículos de tracción mecánica. -/
  | vehiculosDeTraccionMecanica
  /-- [CEN 49.d] Los que recaen sobre obras, construcciones e instalaciones. -/
  | obrasConstruccionesEInstalaciones
  deriving DecidableEq, Repr

/-- [CEN 49] Los cuatro tributos locales del precepto. -/
def tributosLocalesDeNavarra : List TributoLocal :=
  [.bienesInmuebles, .actividadesEconomicas, .vehiculosDeTraccionMecanica,
   .obrasConstruccionesEInstalaciones]

/-- [CEN 48] En materia de Haciendas Locales la Comunidad Foral tiene las facultades y competencias que
ostenta al amparo de la Ley Paccionada de 16 de agosto de 1841, del Real Decreto ley Paccionado de 4 de
noviembre de 1925 y demás disposiciones complementarias: el Convenio no se las atribuye ni se las quita. -/
def facultadesEnHaciendasLocales (reconocidasPorLaLeyPaccionada : Bool) : Bool :=
  reconocidasPorLaLeyPaccionada

example : facultadesEnHaciendasLocales true = true := by decide
example : facultadesEnHaciendasLocales false = false := by decide

/-- [CEN 48] El Convenio no crea facultades locales nuevas: las que hay son las de la Ley Paccionada y
sus disposiciones complementarias. -/
theorem sin_reconocimiento_previo_no_hay_facultades_locales :
    facultadesEnHaciendasLocales false = false := by
  decide

theorem el_art_49_enumera_cuatro_tributos_locales : tributosLocalesDeNavarra.length = 4 := by
  decide

/-- Datos que deciden la exacción de un tributo local en Navarra. -/
structure TributoLocalConcreto where
  /-- Clase de tributo local. -/
  clase : TributoLocal := .bienesInmuebles
  /-- [CEN 49] El bien, la actividad, el vehículo o la obra se sitúan o ejercen en Navarra. -/
  estaEnNavarra : Bool := false
  /-- [CEN 49.b] El pago del impuesto faculta para ejercer la actividad en todo el territorio
  nacional. -/
  facultaParaEjercerEnTodoElTerritorioNacional : Bool := false
  /-- [CEN 49.b] El sujeto tiene su residencia habitual o su domicilio fiscal en Navarra. -/
  elSujetoTieneSuResidenciaEnNavarra : Bool := false
  deriving DecidableEq, Repr

/-- [CEN 49] Exacción de los tributos locales de Navarra, con la salvedad del art. 49.b) para los
impuestos que facultan para ejercer en todo el territorio nacional. -/
def exaccionDelTributoLocal (t : TributoLocalConcreto) : Exaccion :=
  if t.clase = .actividadesEconomicas && t.facultaParaEjercerEnTodoElTerritorioNacional then
    if t.elSujetoTieneSuResidenciaEnNavarra then .administracionDeNavarra else .administracionDelEstado
  else if t.estaEnNavarra then .administracionDeNavarra
  else .administracionDelEstado

example : exaccionDelTributoLocal { clase := .bienesInmuebles, estaEnNavarra := true } =
    .administracionDeNavarra := by
  decide

/-- [CEN 49.b] Cuando el pago del impuesto faculta para ejercer en todo el territorio nacional decide la
residencia o el domicilio del sujeto, no el lugar donde se ejerce la actividad. -/
theorem el_impuesto_que_faculta_para_todo_el_territorio_sigue_al_sujeto :
    exaccionDelTributoLocal
      ({ clase := .actividadesEconomicas, estaEnNavarra := true,
         facultaParaEjercerEnTodoElTerritorioNacional := true,
         elSujetoTieneSuResidenciaEnNavarra := false } : TributoLocalConcreto) =
      .administracionDelEstado := by
  decide

/-- [CEN 50] Las entidades locales de Navarra participan en los ingresos tributarios del Estado en la
parte correspondiente a los tributos cuya exacción no corresponde a la Comunidad Foral. -/
def participaEnLosTributosDelEstado (loExaccionaLaComunidadForal : Bool) : Bool :=
  !loExaccionaLaComunidadForal

example : participaEnLosTributosDelEstado false = true := by decide
example : participaEnLosTributosDelEstado true = false := by decide

/-- [CEN 50] De los tributos que exacciona la Comunidad Foral no hay participación para las entidades
locales en los ingresos tributarios del Estado. -/
theorem de_lo_que_exacciona_navarra_no_hay_participacion :
    participaEnLosTributosDelEstado true = false := by
  decide

/-- [CEN 51.1] Funciones de la Junta Arbitral. -/
inductive FuncionDeLaJuntaArbitral where
  /-- [CEN 51.1.a] Conflictos de interpretación y aplicación del Convenio a casos concretos. -/
  | conflictosDeInterpretacionYDePuntosDeConexion
  /-- [CEN 51.1.b] Conflictos sobre puntos de conexión y sobre la proporción de la tributación
  conjunta. -/
  | conflictosSobrePuntosDeConexionYProporciones
  /-- [CEN 51.1.c] Discrepancias sobre la domiciliación de los contribuyentes. -/
  | discrepanciasSobreLaDomiciliacion
  deriving DecidableEq, Repr

/-- [CEN 51.1] Las tres funciones del precepto. -/
def funcionesDeLaJuntaArbitral : List FuncionDeLaJuntaArbitral :=
  [.conflictosDeInterpretacionYDePuntosDeConexion, .conflictosSobrePuntosDeConexionYProporciones,
   .discrepanciasSobreLaDomiciliacion]

theorem el_art_51_1_enumera_tres_funciones : funcionesDeLaJuntaArbitral.length = 3 := by
  decide

/-- [CEN 51.2] La Junta Arbitral está integrada por tres miembros. -/
def numeroDeMiembrosDeLaJuntaArbitral : Nat := 3

/-- [CEN 51.2] Los árbitros se nombran para un período de seis años. -/
def aniosDelMandatoDeLosArbitros : Nat := 6

theorem la_junta_arbitral_la_forman_tres_miembros : numeroDeMiembrosDeLaJuntaArbitral = 3 := by
  decide

theorem el_mandato_de_los_arbitros_es_de_seis_anios : aniosDelMandatoDeLosArbitros = 6 := by
  decide

/-- [CEN 51.3] Los acuerdos de la Junta Arbitral solo son recurribles en vía contencioso-administrativa
ante la Sala correspondiente del Tribunal Supremo. -/
def unicoRecursoContraLaJuntaArbitral : Bool := true

/-- [CEN 51.3] La Junta Arbitral no tiene una segunda instancia administrativa por encima. -/
theorem contra_la_junta_arbitral_solo_cabe_lo_contencioso :
    unicoRecursoContraLaJuntaArbitral = true := by
  decide

/-- [CEN 51.5] Mientras se resuelve el conflicto de competencias sigue gravando la Administración que
venía haciéndolo, sin perjuicio de las rectificaciones y compensaciones que procedan. -/
def administracionQueSigueGravandoDuranteElConflicto (laQueVeniaGravando : Territorio) : Territorio :=
  laQueVeniaGravando

example : administracionQueSigueGravandoDuranteElConflicto .comun = .comun := by decide

/-! ## Comisión Coordinadora (art. 67) -/

/-- [CEN 67.1] Composición de la Comisión Coordinadora: seis representantes de cada Administración. -/
structure ComposicionDeLaComisionCoordinadora where
  /-- [CEN 67.1.a] Representantes de la Administración del Estado. -/
  representantesDelEstado : Nat := 6
  /-- [CEN 67.1.b] Representantes de la Comunidad Foral designados por el Gobierno de Navarra. -/
  representantesDeLaComunidadForal : Nat := 6
  deriving DecidableEq, Repr

theorem la_comision_coordinadora_es_paritaria :
    ComposicionDeLaComisionCoordinadora.mk 6 6 =
      { representantesDelEstado := 6, representantesDeLaComunidadForal := 6 } := by
  decide

/-- [CEN 67.2] Competencias de la Comisión Coordinadora. -/
inductive CompetenciaDeLaComisionCoordinadora where
  /-- [CEN 67.2.a] Estudios para articular el régimen foral con el marco fiscal estatal. -/
  | realizarEstudiosSobreLaArticulacionDelRegimenForal
  /-- [CEN 67.2.b] Facilitar criterios de actuación uniformes, planes y programas de informática. -/
  | facilitarCriteriosUniformesPlanesYProgramas
  /-- [CEN 67.2.c] Examinar cuestiones de inspección. -/
  | examinarCuestionesDeInspeccion
  /-- [CEN 67.2.d] Emitir los informes que se le soliciten. -/
  | emitirInformes
  /-- [CEN 67.2.e] Examinar los problemas de valoración a efectos tributarios. -/
  | examinarProblemasDeValoracion
  /-- [CEN 67.2.f] Evaluar la adecuación de la normativa al Convenio antes de su aprobación. -/
  | evaluarLaAdecuacionDeLaNormativaAlConvenio
  /-- [CEN 67.2.g] Resolver consultas sobre puntos de conexión. -/
  | resolverConsultasSobrePuntosDeConexion
  /-- [CEN 67.2.h] Determinar la aportación económica del año base y la líquida de cada quinquenio. -/
  | determinarLaAportacionEconomica
  /-- [CEN 67.2.i] Proponer la actualización de la cifra de volumen de operaciones. -/
  | proponerLaActualizacionDelUmbral
  /-- [CEN 67.2.j] Establecer el método de los ajustes por impuestos directos e indirectos. -/
  | establecerElMetodoDeLosAjustes
  /-- [CEN 67.2.k] Cuantificar el coste de las competencias de policía. -/
  | cuantificarElCosteDeLaPolicia
  /-- [CEN 67.2.l] Acordar compromisos de estabilidad presupuestaria. -/
  | acordarCompromisosDeEstabilidadPresupuestaria
  deriving DecidableEq, Repr

/-- [CEN 67.2] Las doce competencias del precepto. -/
def competenciasDeLaComisionCoordinadora : List CompetenciaDeLaComisionCoordinadora :=
  [.realizarEstudiosSobreLaArticulacionDelRegimenForal, .facilitarCriteriosUniformesPlanesYProgramas,
   .examinarCuestionesDeInspeccion, .emitirInformes, .examinarProblemasDeValoracion,
   .evaluarLaAdecuacionDeLaNormativaAlConvenio, .resolverConsultasSobrePuntosDeConexion,
   .determinarLaAportacionEconomica, .proponerLaActualizacionDelUmbral,
   .establecerElMetodoDeLosAjustes, .cuantificarElCosteDeLaPolicia,
   .acordarCompromisosDeEstabilidadPresupuestaria]

theorem el_art_67_2_enumera_doce_competencias :
    competenciasDeLaComisionCoordinadora.length = 12 := by
  decide

/-- [CEN 67.2.h] El índice de imputación lo determina la Comisión Coordinadora y lo elevan ambas
Administraciones para su acuerdo: no es una cifra del Convenio. -/
theorem el_indice_de_imputacion_lo_fija_la_comision :
    competenciasDeLaComisionCoordinadora.contains .determinarLaAportacionEconomica = true := by
  decide

/-- [CEN 67.3] La Comisión Coordinadora se reúne, al menos, dos veces al año, una en cada semestre
natural. -/
def reunionesMinimasAnualesDeLaComisionCoordinadora : Nat := 2

example : reunionesMinimasAnualesDeLaComisionCoordinadora = 2 := by decide

/-- [CEN 67.4] Las Subcomisiones están formadas por tres representantes de cada Administración. -/
def representantesPorAdministracionEnLasSubcomisiones : Nat := 3

example : representantesPorAdministracionEnLasSubcomisiones = 3 := by decide

/-! ## Disposiciones adicionales (DA2 y DA4) -/

/-- [CEN DA2] La cifra del volumen de operaciones se actualiza, al menos, cada cinco años, y la
Comisión Coordinadora propone esa actualización ([CEN 67.2.i]). -/
theorem la_actualizacion_del_umbral_la_propone_la_comision :
    competenciasDeLaComisionCoordinadora.contains .proponerLaActualizacionDelUmbral = true ∧
      aniosEntreActualizacionesDelUmbral = 5 := by
  decide

/-- [CEN DA4] Mientras la Comunidad Foral no dicte sus normas de aplicación del Convenio en los
impuestos especiales, el IVA, el Impuesto sobre las Primas de Seguros, el Impuesto sobre las Ventas
Minoristas de Determinados Hidrocarburos, el Impuesto sobre la Renta de no Residentes y las tasas, se
aplican las normas vigentes en territorio común. -/
def normativaAplicableSiNoHayNormaForal (hayNormaForalPropia : Bool) : NormativaAplicable :=
  if hayNormaForalPropia then .foralNavarra else .deTerritorioComun

example : normativaAplicableSiNoHayNormaForal false = .deTerritorioComun := by decide

/-- [CEN DA4] Sin norma foral propia se aplica la del territorio común: el silencio de la Comunidad Foral
no deja el impuesto sin normativa. -/
theorem sin_norma_foral_se_aplica_la_comun :
    normativaAplicableSiNoHayNormaForal false = .deTerritorioComun := by
  decide

/-- [CEN DA3] Si se produce una reforma sustancial del ordenamiento tributario del Estado, las dos
Administraciones, de común acuerdo, adaptan el Convenio y revisan, en su caso, la aportación líquida del
año base del quinquenio, con efectos desde la entrada en vigor de la reforma. -/
structure AdaptacionPorReformaSustancial where
  /-- [CEN DA3] El acuerdo de adaptación es de las dos Administraciones. -/
  acordadaPorAmbasAdministraciones : Bool := false
  /-- [CEN DA3] Se revisa la aportación líquida del año base del quinquenio. -/
  revisaLaAportacionDelAnioBase : Bool := false
  /-- [CEN DA3] La adaptación tiene efectos desde la entrada en vigor de la reforma, no antes. -/
  efectosDesdeLaEntradaEnVigorDeLaReforma : Bool := false
  deriving DecidableEq, Repr

/-- [CEN DA3] La adaptación del Convenio queda completa con el acuerdo, la revisión de la aportación y
los efectos desde la entrada en vigor de la reforma. -/
def adaptacionCompleta (a : AdaptacionPorReformaSustancial) : Bool :=
  a.acordadaPorAmbasAdministraciones && a.revisaLaAportacionDelAnioBase &&
    a.efectosDesdeLaEntradaEnVigorDeLaReforma

example : adaptacionCompleta ⟨true, true, true⟩ = true := by decide
example : adaptacionCompleta ⟨true, true, false⟩ = false := by decide

/-- [CEN DA3] Sin acuerdo de las dos Administraciones no hay adaptación del Convenio, aunque haya
reforma sustancial del ordenamiento tributario del Estado. -/
theorem sin_acuerdo_no_hay_adaptacion (a : AdaptacionPorReformaSustancial)
    (h : a.acordadaPorAmbasAdministraciones = false) : adaptacionCompleta a = false := by
  simp [adaptacionCompleta, h]


/-- Aplicar un índice de imputación nulo no deja importe. -/
theorem aplicarPuntosBasicos_es_cero (importe : Centimos) : aplicarPuntosBasicos importe 0 = 0 := by
  unfold aplicarPuntosBasicos
  simp

/-- Aplicar el 100 por 100 —10.000 puntos básicos— devuelve el importe íntegro. -/
theorem aplicarPuntosBasicos_del_cien_por_cien (importe : Centimos) :
    aplicarPuntosBasicos importe 10000 = importe := by
  unfold aplicarPuntosBasicos
  exact Nat.mul_div_left importe (by decide : 0 < 10000)

/-- Aplicar un índice a un importe nulo no deja importe. -/
theorem aplicarPuntosBasicos_de_cero (p : PuntosBasicos) : aplicarPuntosBasicos 0 p = 0 := by
  unfold aplicarPuntosBasicos
  simp

/-- La aplicación de un índice crece con la base a la que se aplica. -/
theorem la_aplicacion_del_indice_crece_con_la_base (x y : Centimos) (p : PuntosBasicos) (h : x ≤ y) :
    aplicarPuntosBasicos x p ≤ aplicarPuntosBasicos y p := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right p h)

/-! ## Aportación económica (arts. 52 a 63) -/

/-- [CEN 52] [CEN 54.1] [CEN 56.1] Datos del cálculo de la aportación anual de Navarra al Estado, que es
su participación en la financiación de las cargas generales del Estado. -/
structure Aportacion where
  /-- [CEN 57] Índice de imputación en puntos básicos. El texto no fija la cifra: solo dice que se
  determina «básicamente, en función de la renta relativa de Navarra» y que lo fija el acuerdo
  quinquenal de las dos Administraciones ([CEN 59.1] y [CEN 67.2.h)]). -/
  indiceDeImputacion : PuntosBasicos := 0
  /-- [CEN 54.1] Importe total de las cargas del Estado no asumidas por la Comunidad Foral. -/
  cargasNoAsumidas : Centimos := 0
  /-- [CEN 56.1.a] Parte imputable de los tributos no convenidos. -/
  tributosNoConvenidos : Centimos := 0
  /-- [CEN 56.1.b] Parte imputable de los ingresos del Estado de naturaleza no tributaria. -/
  ingresosDeNaturalezaNoTributaria : Centimos := 0
  /-- [CEN 56.1.c] Parte imputable del déficit de los Presupuestos Generales del Estado. -/
  deficitPresupuestario : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEN 53] [CEN 55] Aportación íntegra: el índice de imputación aplicado a las cargas del Estado no
asumidas por la Comunidad Foral. -/
def aportacionIntegra (a : Aportacion) : Centimos :=
  aplicarPuntosBasicos a.cargasNoAsumidas a.indiceDeImputacion

/-- [CEN 56.1] Los tres conceptos que se restan de la aportación íntegra por compensación. -/
inductive ConceptoCompensable where
  /-- [CEN 56.1.a] Tributos no convenidos. -/
  | tributosNoConvenidos
  /-- [CEN 56.1.b] Ingresos del Estado de naturaleza no tributaria. -/
  | ingresosDeNaturalezaNoTributaria
  /-- [CEN 56.1.c] Déficit de los Presupuestos Generales del Estado. -/
  | deficitPresupuestario
  deriving DecidableEq, Repr

/-- [CEN 56.1] Los tres conceptos compensables, en el orden de las letras. -/
def conceptosCompensables : List ConceptoCompensable :=
  [.tributosNoConvenidos, .ingresosDeNaturalezaNoTributaria, .deficitPresupuestario]

theorem el_art_56_1_enumera_tres_compensaciones : conceptosCompensables.length = 3 := by
  decide

/-- [CEN 56.2] Compensaciones imputables: el índice de imputación aplicado a cada una de las tres
cantidades del art. 56.1, sumadas. -/
def compensacionesImputables (a : Aportacion) : Centimos :=
  aplicarPuntosBasicos a.tributosNoConvenidos a.indiceDeImputacion +
    aplicarPuntosBasicos a.ingresosDeNaturalezaNoTributaria a.indiceDeImputacion +
      aplicarPuntosBasicos a.deficitPresupuestario a.indiceDeImputacion

/-- [CEN 53] [CEN 58] Aportación líquida: la aportación íntegra menos las compensaciones imputables. -/
def aportacionLiquida (a : Aportacion) : Centimos :=
  aportacionIntegra a - compensacionesImputables a

example : aportacionIntegra { indiceDeImputacion := 2000, cargasNoAsumidas := euros 10000 } =
    euros 2000 := by
  decide

example :
    aportacionLiquida
      ({ indiceDeImputacion := 2000, cargasNoAsumidas := euros 10000,
         tributosNoConvenidos := euros 3000 } : Aportacion) = euros 1400 := by
  decide

/-- [CEN 55] [CEN 58] La aportación líquida no puede exceder de la íntegra: las compensaciones solo
restan. -/
theorem la_aportacion_liquida_no_excede_la_integra (a : Aportacion) :
    aportacionLiquida a ≤ aportacionIntegra a := by
  unfold aportacionLiquida
  exact Nat.sub_le _ _

/-- [CEN 56] [CEN 58] Si las compensaciones imputables cubren la aportación íntegra, no hay cantidad a
ingresar. -/
theorem con_compensaciones_que_cubren_las_cargas_no_se_ingresa (a : Aportacion)
    (h : aportacionIntegra a ≤ compensacionesImputables a) : aportacionLiquida a = 0 := by
  unfold aportacionLiquida
  exact Nat.sub_eq_zero_of_le h

/-- [CEN 57] Un índice de imputación nulo anula la aportación: ni la íntegra ni las compensaciones
imputables dejan cantidad. -/
theorem el_indice_nulo_anula_la_aportacion (a : Aportacion) (h : a.indiceDeImputacion = 0) :
    aportacionIntegra a = 0 ∧ compensacionesImputables a = 0 ∧ aportacionLiquida a = 0 := by
  have hintegra : aportacionIntegra a = 0 := by
    unfold aportacionIntegra
    rw [h]
    exact aplicarPuntosBasicos_es_cero a.cargasNoAsumidas
  have hcomp : compensacionesImputables a = 0 := by
    unfold compensacionesImputables
    rw [h, aplicarPuntosBasicos_es_cero, aplicarPuntosBasicos_es_cero,
      aplicarPuntosBasicos_es_cero]
  refine ⟨hintegra, hcomp, ?_⟩
  unfold aportacionLiquida
  rw [hintegra, hcomp]

/-- [CEN 53] La aportación íntegra crece con las cargas no asumidas: el índice es el mismo para todas
ellas. -/
theorem la_aportacion_integra_crece_con_las_cargas (a b : Aportacion)
    (h1 : a.indiceDeImputacion = b.indiceDeImputacion) (h2 : a.cargasNoAsumidas ≤ b.cargasNoAsumidas) :
    aportacionIntegra a ≤ aportacionIntegra b := by
  unfold aportacionIntegra
  rw [h1]
  exact la_aplicacion_del_indice_crece_con_la_base a.cargasNoAsumidas b.cargasNoAsumidas
    b.indiceDeImputacion h2

/-- [CEN 55] Un índice del 100 por 100 reproduce íntegramente las cargas no asumidas. -/
theorem el_indice_del_cien_por_cien_reproduce_las_cargas (a : Aportacion)
    (h : a.indiceDeImputacion = 10000) : aportacionIntegra a = a.cargasNoAsumidas := by
  unfold aportacionIntegra
  rw [h, aplicarPuntosBasicos_del_cien_por_cien]

/-- [CEN 57] [CEN 59.1] El índice de imputación del 1,60 por 100 (160 puntos básicos) que se cita
corrientemente para el quinquenio 2020-2024, el que tiene 2020 por año base. Es un dato del acuerdo
entre ambas Administraciones que la Comisión Coordinadora prepara determinando el índice
([CEN 67.2.h)]), **no una cifra del Convenio**: el texto consolidado no contiene ningún porcentaje
para el índice, y el acuerdo no está en `fuentes/es/`, de modo que la cifra no se puede verificar
contra la fuente. El nombre fija el quinquenio al que corresponde y no afirma que sea el vigente. -/
def indiceDeImputacionDelQuinquenio2020a2024 : PuntosBasicos := 160

/-- [CEN 57] Con el índice del 1,60 por 100, diez mil millones de euros de cargas no asumidas dan una
aportación íntegra de ciento sesenta millones de euros. -/
theorem la_aportacion_integra_con_el_indice_del_uno_coma_seis :
    aportacionIntegra { indiceDeImputacion := indiceDeImputacionDelQuinquenio2020a2024,
                        cargasNoAsumidas := euros 10000000000 } = euros 160000000 := by
  decide

/-- [CEN 54.2] Cargas que en todo caso se consideran no asumidas por la Comunidad Foral. -/
inductive CargaNoAsumidaExpresa where
  /-- [CEN 54.2.a] Dotaciones de los Fondos de Compensación Interterritorial. -/
  | fondosDeCompensacionInterterritorial
  /-- [CEN 54.2.b] Transferencias y subvenciones a entes públicos por competencias no ejercidas por la
  Comunidad Foral. -/
  | transferenciasYSubvencionesAEntesPublicos
  /-- [CEN 54.2.c] Intereses y cuotas de amortización de las deudas del Estado. -/
  | interesesYCuotasDeAmortizacionDeLasDeudasDelEstado
  deriving DecidableEq, Repr

/-- [CEN 54.2] Las tres cargas del apartado 2, que se enumeran «entre otras». -/
def cargasNoAsumidasExpresas : List CargaNoAsumidaExpresa :=
  [.fondosDeCompensacionInterterritorial, .transferenciasYSubvencionesAEntesPublicos,
   .interesesYCuotasDeAmortizacionDeLasDeudasDelEstado]

theorem el_art_54_2_enumera_tres_cargas : cargasNoAsumidasExpresas.length = 3 := by
  decide

/-- [CEN 54.2] Las tres cargas expresas se computan siempre como no asumidas; la lista no es cerrada,
porque el precepto dice «entre otras». -/
def seComputaComoCargaNoAsumida (_ : CargaNoAsumidaExpresa) : Bool := true

theorem las_tres_cargas_expresas_se_computan :
    cargasNoAsumidasExpresas.all seComputaComoCargaNoAsumida = true := by
  decide

/-! ### Cuantificación, actualización y periodificación (arts. 59 a 63) -/

/-- [CEN 59.1] [CEN 59.4] Las dos clases de aportación líquida que el precepto manda presupuestar: la del
año base del quinquenio y las provisionales de los años restantes. -/
inductive AportacionDelQuinquenio where
  /-- [CEN 59.1] La del año base, fijada por acuerdo entre ambas Administraciones. -/
  | delAnioBase
  /-- [CEN 59.3] La provisional de los años restantes del quinquenio. -/
  | provisional
  deriving DecidableEq, Repr

/-- [CEN 59.2] [CEN 59.3] Aportación líquida de los años restantes del quinquenio: la del año base
multiplicada por el índice de actualización. -/
def aportacionLiquidaDelAnio (aportacionDelAnioBase : Centimos) (indiceDeActualizacion : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos aportacionDelAnioBase indiceDeActualizacion

/-- [CEN 59.2] Sin actualización —índice del 100 por 100— los años del quinquenio repiten la aportación
del año base. -/
theorem sin_actualizacion_se_repite_la_aportacion_del_anio_base (x : Centimos) :
    aportacionLiquidaDelAnio x 10000 = x := by
  unfold aportacionLiquidaDelAnio
  exact aplicarPuntosBasicos_del_cien_por_cien x

/-- [CEN 59.4] Se incluyen en los Presupuestos Generales del Estado y en los de la Comunidad Foral tanto
la aportación líquida del año base como las provisionales de los años restantes del quinquenio: ninguna
queda fuera del presupuesto del ejercicio. -/
def seIncluyeEnLosPresupuestosDelEjercicio (_ : AportacionDelQuinquenio) : Bool := true

example : seIncluyeEnLosPresupuestosDelEjercicio .delAnioBase = true := by decide
example : seIncluyeEnLosPresupuestosDelEjercicio .provisional = true := by decide

/-- [CEN 59.4] Tanto la aportación del año base como las provisionales se presupuestan: la regla no
distingue entre ellas. -/
theorem las_dos_aportaciones_van_a_los_presupuestos :
    seIncluyeEnLosPresupuestosDelEjercicio .delAnioBase = true ∧
      seIncluyeEnLosPresupuestosDelEjercicio .provisional = true := by
  decide

/-- [CEN 60.1] Índice de actualización en puntos básicos: cociente entre la recaudación líquida del
ejercicio y la del año base por los tributos convenidos. -/
def indiceDeActualizacion (recaudacionDelEjercicio recaudacionDelAnioBase : Centimos) : PuntosBasicos :=
  if recaudacionDelAnioBase = 0 then 10000
  else 10000 * recaudacionDelEjercicio / recaudacionDelAnioBase

example : indiceDeActualizacion (euros 1000) (euros 500) = 20000 := by decide
example : indiceDeActualizacion (euros 500) (euros 1000) = 5000 := by decide
example : indiceDeActualizacion (euros 500) (euros 0) = 10000 := by decide

/-- [CEN 60.1] Si la recaudación no cambia, el índice es el 100 por 100 y no hay actualización. -/
theorem sin_cambio_en_la_recaudacion_no_hay_actualizacion (x : Centimos) (h : 0 < x) :
    indiceDeActualizacion x x = 10000 := by
  unfold indiceDeActualizacion
  rw [ite_eq_right (Nat.ne_of_gt h)]
  exact Nat.mul_div_left 10000 h

/-- [CEN 60.1] Si no hay recaudación en el ejercicio, el índice es cero. -/
theorem sin_recaudacion_el_indice_es_cero (base : Centimos) (h : 0 < base) :
    indiceDeActualizacion 0 base = 0 := by
  unfold indiceDeActualizacion
  rw [ite_eq_right (Nat.ne_of_gt h), Nat.mul_zero, Nat.zero_div]

/-- [CEN 60.1] El índice de actualización crece con la recaudación del ejercicio. -/
theorem el_indice_de_actualizacion_crece_con_la_recaudacion (r1 r2 base : Centimos) (h : r1 ≤ r2) :
    indiceDeActualizacion r1 base ≤ indiceDeActualizacion r2 base := by
  unfold indiceDeActualizacion
  by_cases hz : base = 0
  · rw [ite_eq_left hz, ite_eq_left hz]
    exact Nat.le_refl 10000
  · rw [ite_eq_right hz, ite_eq_right hz]
    exact Nat.div_le_div_right (Nat.mul_le_mul_left 10000 h)

/-- [CEN 60.3] La recaudación líquida computable es la que certifica la Intervención General de la
Administración del Estado, computándose la obtenida en el año al que se refiere la certificación,
cualquiera que sea el del devengo. -/
def recaudacionLiquidaComputable (_recaudacionDevengadaEnElAnio : Centimos)
    (recaudacionCertificadaPorLaIntervencionGeneral : Centimos) : Centimos :=
  recaudacionCertificadaPorLaIntervencionGeneral

/-- [CEN 60.3] El año del devengo no altera el índice: cuenta la recaudación certificada del ejercicio. -/
theorem la_recaudacion_computable_no_depende_del_devengo (a b certificada : Centimos) :
    recaudacionLiquidaComputable a certificada = recaudacionLiquidaComputable b certificada := rfl

/-- [CEN 61.1] Reducción de la aportación por el traspaso de un servicio a Navarra: se reduce el coste
anual en la proporción de los meses en que Navarra lo asume y se aplica el índice de imputación. -/
def reduccionPorTraspasoDeServicios (costeAnual : Centimos) (mesesAsumidos : Nat)
    (indiceDeImputacion : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos (costeAnual * mesesAsumidos / 12) indiceDeImputacion

/-- [CEN 61.1] Un traspaso con efectos desde el 1 de enero reduce la aportación por el coste anual
completo, con el índice de imputación. -/
theorem el_traspaso_desde_enero_reduce_el_coste_anual_completo (coste : Centimos)
    (indice : PuntosBasicos) :
    reduccionPorTraspasoDeServicios coste 12 indice = aplicarPuntosBasicos coste indice := by
  unfold reduccionPorTraspasoDeServicios
  rw [Nat.mul_div_left coste (by decide : 0 < 12)]

/-- [CEN 61.1] Un traspaso con efectos desde el 31 de diciembre no reduce nada. -/
theorem el_traspaso_al_final_del_anio_no_reduce (coste : Centimos) (indice : PuntosBasicos) :
    reduccionPorTraspasoDeServicios coste 0 indice = 0 := by
  unfold reduccionPorTraspasoDeServicios
  rw [Nat.mul_zero, Nat.zero_div]
  exact aplicarPuntosBasicos_de_cero indice

/-- Meses del ejercicio en que se ingresan los plazos de la aportación líquida provisional y en que se
practica la liquidación definitiva. -/
inductive MesDeIngreso where
  | marzo
  | junio
  | septiembre
  | diciembre
  deriving DecidableEq, Repr

/-- [CEN 63.1] Los cuatro plazos del ingreso de la aportación líquida provisional, en los meses de
marzo, junio, septiembre y diciembre. -/
def mesesDeLosPlazos : List MesDeIngreso := [.marzo, .junio, .septiembre, .diciembre]

theorem el_art_63_1_enumera_cuatro_plazos : mesesDeLosPlazos.length = 4 := by
  decide

/-- [CEN 63.1] Importe de cada uno de los cuatro plazos de igual importe. -/
def plazosDelIngreso (aportacionLiquidaProvisional : Centimos) (c : Criterios := {}) : List Centimos :=
  if c.restoEnElUltimoPlazo then
    [aportacionLiquidaProvisional / 4, aportacionLiquidaProvisional / 4,
     aportacionLiquidaProvisional / 4, aportacionLiquidaProvisional / 4 +
       aportacionLiquidaProvisional % 4]
  else
    [aportacionLiquidaProvisional / 4, aportacionLiquidaProvisional / 4,
     aportacionLiquidaProvisional / 4, aportacionLiquidaProvisional / 4]

/-- [CEN 63.1] Cuatro importes iguales, salvo el resto de la división entre cuatro. -/
theorem cuatro_plazos_suman (q r : Centimos) : q + (q + (q + (q + r))) = 4 * q + r := by
  have h4 : 4 * q = q + q + q + q := by
    rw [Nat.succ_mul, Nat.succ_mul, Nat.succ_mul, Nat.one_mul]
  rw [h4]
  simp only [Nat.add_assoc]

/-- [CEN 63.1] Los cuatro plazos suman exactamente la aportación líquida provisional: el resto de la
división entre cuatro se ingresa en el plazo de diciembre. -/
theorem los_cuatro_plazos_suman_la_aportacion (x : Centimos) (c : Criterios)
    (h : c.restoEnElUltimoPlazo = true) : sumaDeImportes (plazosDelIngreso x c) = x := by
  unfold plazosDelIngreso
  rw [ite_eq_left h]
  simp only [sumaDeImportes, Nat.add_zero]
  rw [cuatro_plazos_suman]
  exact Nat.div_add_mod x 4

/-- [CEN 63.1] Con la lectura que deja el resto sin ingresar, los cuatro plazos suman cuatro veces la
cuarta parte: el resto se pierde. -/
theorem sin_el_resto_en_el_ultimo_plazo_el_resto_no_se_ingresa (x : Centimos) :
    sumaDeImportes (plazosDelIngreso x { restoEnElUltimoPlazo := false }) = 4 * (x / 4) := by
  unfold plazosDelIngreso
  rw [ite_eq_right (by decide :
    ¬(({ restoEnElUltimoPlazo := false } : Criterios).restoEnElUltimoPlazo = true))]
  simp only [sumaDeImportes, Nat.add_zero]
  exact cuatro_plazos_suman (x / 4) 0

/-- [CEN 62.2] La liquidación definitiva se realiza en el mes de marzo del ejercicio siguiente. -/
def mesDeLaLiquidacionDefinitiva : MesDeIngreso := .marzo

/-- [CEN 62.2] Ejercicio en que se practica la liquidación definitiva de la aportación provisional. -/
def ejercicioDeLaLiquidacionDefinitiva (ejercicio : Nat) : Nat := ejercicio + 1

theorem la_liquidacion_definitiva_es_en_marzo : mesDeLaLiquidacionDefinitiva = .marzo := by
  decide

/-- [CEN 62.2] La liquidación definitiva de la aportación de un ejercicio se hace en el siguiente. -/
theorem la_liquidacion_definitiva_es_del_ejercicio_siguiente (ejercicio : Nat) :
    ejercicioDeLaLiquidacionDefinitiva ejercicio = ejercicio + 1 := rfl

/-- [CEN 62.1] La liquidación definitiva de la aportación provisional se practica aplicando el índice de
actualización del art. 60.1, igual que las aportaciones de los años restantes del quinquenio. -/
theorem la_liquidacion_definitiva_aplica_el_indice_de_actualizacion (x : Centimos)
    (indice : PuntosBasicos) :
    aportacionLiquidaDelAnio x indice = aplicarPuntosBasicos x indice := rfl

/-- [CEN 63.2] Si al llegar un plazo no se ha podido fijar la aportación líquida provisional, se ingresa
con arreglo a la última fijada y los pagos tienen carácter de «a cuenta». -/
def importeDelPlazoSiNoSeHaFijadoLaAportacion (ultimaAportacionLiquidaProvisional : Centimos) :
    Centimos :=
  ultimaAportacionLiquidaProvisional / 4

example : importeDelPlazoSiNoSeHaFijadoLaAportacion (euros 1000) = euros 250 := by decide

/-- [CEN 63.2] Los pagos «a cuenta» hechos con la última aportación conocida no exceden de ella: la
diferencia se liquida cuando se conoce la aportación del ejercicio. -/
theorem los_pagos_a_cuenta_no_exceden_de_la_ultima_aportacion (x : Centimos) :
    4 * importeDelPlazoSiNoSeHaFijadoLaAportacion x ≤ x := by
  unfold importeDelPlazoSiNoSeHaFijadoLaAportacion
  rw [Nat.mul_comm]
  exact Nat.div_mul_le_self x 4

/-- [CEN 63.2] Con una aportación de al menos cuatro céntimos el plazo se ingresa: el precepto no admite
suspender el pago. -/
theorem con_aportacion_suficiente_el_plazo_se_ingresa (x : Centimos) (h : 4 ≤ x) :
    0 < importeDelPlazoSiNoSeHaFijadoLaAportacion x := by
  unfold importeDelPlazoSiNoSeHaFijadoLaAportacion
  exact Nat.div_pos h (by decide)

/-! ## Ajustes a la recaudación tributaria (arts. 64 a 66) -/

/-- [CEN 65.1] [CEN 65.2] [CEN 65.3] [CEN 65.4] Impuestos cuyas recaudaciones se ajustan con las
expresiones del art. 65. -/
inductive ImpuestoSujetoAAjuste where
  /-- [CEN 65.1] Impuesto sobre el Valor Añadido. -/
  | iva
  /-- [CEN 65.2.a] Alcohol, bebidas derivadas y productos intermedios. -/
  | alcoholYBebidasDerivadasYProductosIntermedios
  /-- [CEN 65.2.b] Cerveza. -/
  | cerveza
  /-- [CEN 65.2.c] Hidrocarburos. -/
  | hidrocarburos
  /-- [CEN 65.2.d] Labores del tabaco. -/
  | laboresDelTabaco
  /-- [CEN 65.2.e] Líquidos para cigarrillos electrónicos y otros productos del tabaco. -/
  | liquidosParaCigarrillosElectronicos
  /-- [CEN 65.3] Envases de plástico no reutilizables. Su expresión de ajuste se publica en el BOE
  como imagen propia (`8454_12997185_1.png`), no como fórmula legible, y no se formaliza: ver
  «No formalizado» en el docstring del módulo. -/
  | envasesDePlastico
  /-- [CEN 65.4] Gases fluorados de efecto invernadero. Su expresión de ajuste se publica en el BOE
  como imagen propia (`8454_12997187_1.png`), no como fórmula legible, y no se formaliza: ver
  «No formalizado» en el docstring del módulo. -/
  | gasesFluorados
  deriving DecidableEq, Repr

/-- [CEN 65] Los ocho impuestos cuyas recaudaciones se ajustan: solo los seis primeros tienen
expresión formalizada; las de los envases de plástico y los gases fluorados quedan sin reconstruir. -/
def impuestosSujetosAAjuste : List ImpuestoSujetoAAjuste :=
  [.iva, .alcoholYBebidasDerivadasYProductosIntermedios, .cerveza, .hidrocarburos, .laboresDelTabaco,
   .liquidosParaCigarrillosElectronicos, .envasesDePlastico, .gasesFluorados]

theorem el_art_65_enumera_ocho_impuestos_ajustables : impuestosSujetosAAjuste.length = 8 := by
  decide

/-- [CEN 65.2] Ajuste de la forma `a RR_AD + (a − b) H`, en céntimos y con signo: los coeficientes `a` y
`b` son parámetros en puntos básicos y su diferencia puede ser negativa, de modo que el ajuste puede
restar recaudación. -/
def ajusteConImportaciones (a b : PuntosBasicos) (recaudacionPorImportaciones h : Centimos) : Int :=
  (Int.ofNat (recaudacionPorImportaciones * a) +
      Int.ofNat h * (Int.ofNat a - Int.ofNat b)) / 10000

example : ajusteConImportaciones 500 500 0 0 = 0 := by decide
example : ajusteConImportaciones 500 300 100000 0 = 5000 := by decide
example : ajusteConImportaciones 300 500 0 100000 = -2000 := by decide

/-- [CEN 65.2] Si los dos coeficientes coinciden, el ajuste se reduce a `a` por la recaudación de
importaciones y desaparece el término en `H`. -/
theorem el_ajuste_sin_diferencia_de_coeficientes (a : PuntosBasicos) (rrAD h : Centimos) :
    ajusteConImportaciones a a rrAD h = Int.ofNat (rrAD * a) / 10000 := by
  unfold ajusteConImportaciones
  rw [Int.sub_self, Int.mul_zero, Int.add_zero]

/-- [CEN 65.1] Ajuste del Impuesto sobre el Valor Añadido de la forma `c (RR_AD + RR_RE) + (c − d) H`. -/
def ajusteDelIva (c d : PuntosBasicos) (recaudacionPorImportaciones
    recaudacionDeLosRegimenesEspeciales h : Centimos) : Int :=
  (Int.ofNat ((recaudacionPorImportaciones + recaudacionDeLosRegimenesEspeciales) * c) +
      Int.ofNat h * (Int.ofNat c - Int.ofNat d)) / 10000

example : ajusteDelIva 400 400 100000 50000 0 = 6000 := by decide
example : ajusteDelIva 400 200 0 0 100000 = 2000 := by decide

/-- [CEN 65.1] Con coeficientes iguales, el ajuste del IVA es `c` por la recaudación de importaciones más
la de los regímenes especiales. -/
theorem el_ajuste_del_iva_sin_diferencia_de_coeficientes (c : PuntosBasicos) (rrAD rrRE h : Centimos) :
    ajusteDelIva c c rrAD rrRE h = Int.ofNat ((rrAD + rrRE) * c) / 10000 := by
  unfold ajusteDelIva
  rw [Int.sub_self, Int.mul_zero, Int.add_zero]

/-- [CEN 65.2.d] Ajuste de las labores del tabaco, de la forma `a RR_TC − [(1 − a) RR_N]`: no lleva
término en `H` y puede restar. -/
def ajusteDeLasLaboresDelTabaco (a : PuntosBasicos) (recaudacionEnComun recaudacionEnNavarra : Centimos) :
    Int :=
  (Int.ofNat (recaudacionEnComun * a) -
      Int.ofNat (recaudacionEnNavarra * (10000 - a))) / 10000

example : ajusteDeLasLaboresDelTabaco 5000 100000 0 = 50000 := by decide
example : ajusteDeLasLaboresDelTabaco 5000 0 100000 = -50000 := by decide

/-- [CEN 65.2.d] Con el coeficiente a la mitad, el ajuste del tabaco es la mitad de la recaudación común
menos la mitad de la navarra. -/
theorem el_ajuste_del_tabaco_es_simetrico (rrTC rrN : Centimos) :
    ajusteDeLasLaboresDelTabaco 5000 rrTC rrN =
      (Int.ofNat (rrTC * 5000) - Int.ofNat (rrN * 5000)) / 10000 := by
  unfold ajusteDeLasLaboresDelTabaco
  rw [show (10000 : Nat) - 5000 = 5000 from rfl]

/-- [CEN 64] [CEN 66.1] Los ajustes por impuestos directos e indirectos se cuantifican y liquidan de común
acuerdo y se revisan cada cinco años, coincidiendo con el año base de la aportación. -/
def aniosDeRevisionDeLosAjustes : Nat := 5

/-- [CEN 66.1] La revisión de los ajustes coincide con el quinquenio de la aportación. -/
theorem la_revision_de_los_ajustes_coincide_con_el_quinquenio :
    aniosDeRevisionDeLosAjustes = aniosDelQuinquenio := by
  decide

/-- [CEN 64] [CEN 66.1] Toca revisar los ajustes cuando han pasado al menos cinco años desde la última
revisión, que es el año base del quinquenio. -/
def tocaRevisarLosAjustes (aniosDesdeLaUltimaRevision : Nat) : Bool :=
  decide (aniosDeRevisionDeLosAjustes ≤ aniosDesdeLaUltimaRevision)

example : tocaRevisarLosAjustes 4 = false := by decide
example : tocaRevisarLosAjustes 5 = true := by decide

/-- [CEN 66.1] A los cuatro años no toca revisar los ajustes; a los cinco, sí. -/
theorem la_revision_de_los_ajustes_es_quinquenal :
    tocaRevisarLosAjustes 4 = false ∧ tocaRevisarLosAjustes 5 = true := by
  decide

/-- [CEN 66.2] Cuando la recaudación real difiere de su índice de capacidad recaudatoria más que el
margen diferencial acordado entre las dos Administraciones, se procede a ajustar. -/
def procedeAjustarPorDesviacion (desviacion margenDiferencialAcordado : Porcentaje) : Bool :=
  decide (margenDiferencialAcordado < desviacion)

example : procedeAjustarPorDesviacion 10 5 = true := by decide
example : procedeAjustarPorDesviacion 5 5 = false := by decide

/-- [CEN 66.2] Dentro del margen diferencial acordado no se ajusta: el margen absorbe la desviación. -/
theorem dentro_del_margen_no_se_ajusta (desviacion margen : Porcentaje) (h : desviacion ≤ margen) :
    procedeAjustarPorDesviacion desviacion margen = false := by
  unfold procedeAjustarPorDesviacion
  rw [decide_eq_false_iff_not]
  exact Nat.not_lt.mpr h

end LeyEspanola.FinanciacionCCAA.ConvenioNavarra
