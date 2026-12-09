import LeyEspanola.IVA.Tipos

/-!
# Títulos III y IV de la Ley 37/1992, del IVA: lugar de realización y devengo (arts. 68 a 77)

Formaliza los Títulos III («Lugar de realización del hecho imponible», arts. 68 a 74) y IV («Devengo
del impuesto», arts. 75 a 77) de la Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor
Añadido, sobre el texto consolidado de `fuentes/es/BOE-A-1992-28740.md` (última actualización de
25/11/2026).

Se formaliza:
* el lugar de realización de las entregas de bienes: la puesta a disposición en el territorio de
  aplicación ([LIVA 68.Uno]); las entregas con expedición o transporte iniciados en él, con la regla
  de las entregas sucesivas y del intermediario que comunica un NIF-IVA español ([LIVA 68.Dos.1]);
  los bienes que han de ser objeto de instalación o montaje con inmovilización ([LIVA 68.Dos.2]);
  los bienes inmuebles ([LIVA 68.Dos.3]); las entregas a pasajeros a bordo de buque, avión o tren
  ([LIVA 68.Dos.4], con las definiciones de sus letras a), b) y c)); las ventas a distancia
  intracomunitarias en sus letras a) a d) y la exclusión por el régimen especial de bienes usados
  ([LIVA 68.Tres]); la regla negativa y la de los impuestos especiales ([LIVA 68.Cuatro],
  [LIVA 68.Cinco]); y el gas, la electricidad, el calor y el frío ([LIVA 68.Seis]);
* el lugar de realización de las prestaciones de servicios: la regla general B2B en la sede del
  destinatario ([LIVA 69.Uno.1]) y la B2C en la del prestador ([LIVA 69.Uno.2]); la excepción de los
  servicios enumerados a los destinatarios no empresarios establecidos fuera de la Comunidad y su
  salvedad para Canarias, Ceuta y Melilla ([LIVA 69.Dos], letras a) a l), con las excepciones
  internas de las letras d) y j)); las definiciones de sede de la actividad económica, establecimiento
  permanente, servicios de telecomunicación, servicios por vía electrónica y servicios de
  radiodifusión y televisión ([LIVA 69.Tres], números 1.º a 5.º);
* las reglas especiales del art. 70.Uno: inmuebles con sus letras a) a h) ([LIVA 70.Uno.1]);
  transporte de pasajeros y de bienes ([LIVA 70.Uno.2]); acceso a manifestaciones ([LIVA 70.Uno.3]);
  servicios electrónicos, de telecomunicaciones y de radiodifusión a consumidores finales
  ([LIVA 70.Uno.4], [LIVA 70.Uno.8]); restauración y catering, con las definiciones de su letra B)
  ([LIVA 70.Uno.5]); mediación ([LIVA 70.Uno.6]); servicios accesorios, trabajos sobre muebles y
  servicios de organización ([LIVA 70.Uno.7]); y arrendamiento de medios de transporte con el plazo
  del número 9.º.B) ([LIVA 70.Uno.9]);
* la regla de utilización o explotación efectivas ([LIVA 70.Dos]), con el ámbito que le dio la
  redacción vigente tras el art. 73 de la Ley 31/2022: los servicios del art. 69.Dos solo cuando el
  destinatario no sea empresario y el arrendamiento de medios de transporte cualquiera que sea el
  destinatario;
* el lugar de las adquisiciones intracomunitarias por la llegada de la expedición y la red de
  seguridad del NIF-IVA español ([LIVA 71.Uno], [LIVA 71.Dos]);
* el lugar de los transportes intracomunitarios de bienes a destinatarios no empresarios y sus
  definiciones ([LIVA 72.Uno], [LIVA 72.Dos]);
* el límite cuantitativo único de 10.000 euros del año natural precedente y del año en curso, su
  inaplicación cuando las ventas se efectúan desde otro Estado miembro y la opción de tributación en
  destino vinculada como mínimo dos años naturales, con la prohibición de fraccionar el importe de la
  contraprestación ([LIVA 73.Uno], [LIVA 73.Dos]);
* el devengo: las entregas de bienes y las prestaciones de servicios, con sus reglas especiales
  ([LIVA 75.Uno.1], [LIVA 75.Uno.2], [LIVA 75.Uno.2 bis], [LIVA 75.Uno.3], [LIVA 75.Uno.4],
  [LIVA 75.Uno.5], [LIVA 75.Uno.7], [LIVA 75.Uno.8]); los pagos anticipados ([LIVA 75.Dos]); las
  entregas del art. 8 bis ([LIVA 75.Tres]); las adquisiciones intracomunitarias ([LIVA 76]); y las
  importaciones y operaciones asimiladas ([LIVA 77.Uno], [LIVA 77.Dos]);
* las fechas del devengo a que remiten el art. 75.Uno.7.º (último día de cada mes), el art. 75.Uno.8.º
  (día 15 del mes siguiente y día siguiente a la expiración de los doce meses) y el art. 75.Uno.2.º y
  7.º (31 de diciembre), con el calendario gregoriano y la regla del año bisiesto.

El módulo añade el vocabulario que los dos Títulos comparten y que no está en `LeyEspanola/IVA/Tipos.lean`:
`enLaComunidad`, `Sujeto` (sede, establecimientos permanentes y domicilio o residencia habitual) con sus
localizaciones, `LugarRealizacion` y `Criterios`. La sección final «Propuestas para el núcleo» explica por
qué deberían pasar a `Tipos.lean` al formalizar los demás Títulos.

El módulo se organiza en el orden del texto: primero el Título III (arts. 68 a 73) y después el
Título IV (arts. 75 a 77). El art. 74, que regulaba la mediación en los transportes intracomunitarios
de bienes y los servicios accesorios, está derogado.

Simplificaciones:
* El art. 68 solo decide si la entrega se entiende realizada en el territorio de aplicación; cuando
  no lo está, el módulo devuelve el territorio que resulta del propio punto de conexión de la regla
  (el de llegada de la expedición en las ventas a distancia que tributan en destino, el inicio de la
  expedición en las entregas con transporte, el lugar del inmueble, la radicación del adquirente en el
  gas, la electricidad, el calor y el frío) y, cuando la regla especial no fija ninguno o no se
  cumple, el de la puesta a disposición del art. 68.Uno. Una regla especial evaluada y no cumplida no
  sitúa nunca la entrega en el territorio de aplicación: la deja fuera, en el territorio del punto de
  conexión que sí lo determina o en la regla general que corresponda.
  Caso: una venta a distancia intracomunitaria que llega a Sevilla pero cuyo proveedor está
  establecido solo en Francia y no ha superado el límite no se entiende realizada en el territorio de
  aplicación por el art. 68.Tres.a), de modo que el módulo no la sitúa en el territorio de llegada; una
  nave industrial instalada en Francia sin inmovilización de los bienes no se entiende entregada en
  Francia por el art. 68.Dos.2.º si los bienes se ponen a disposición en España; y una entrega de
  mercancía expedida desde Lyon no se entiende realizada en el territorio de aplicación por el
  art. 68.Dos.1.º, sino en el Estado miembro en el que se inicia la expedición.
  Fuente: art. 68.Dos.1.º.A LIVA (BOE-A-1992-28740), que conecta la entrega con el lugar en que «se
  inicien» la expedición o el transporte; art. 68.Tres.a), que la conecta con el «lugar de llegada»;
  art. 68.Dos.2.º, que exige que «la instalación o montaje implique la inmovilización de los bienes
  entregados»; art. 68.Uno, que la sitúa donde los bienes «se pongan a disposición del adquirente».
* La Ley no define en el Título III qué es una «venta a distancia intracomunitaria» ni una «venta a
  distancia de bienes importados»; el módulo las recibe como datos de la operación
  (`ventaDistanciaIntracomunitaria` y `ventaDistanciaDeBienesImportados`) y formaliza el lugar que
  cada letra les asigna.
  Caso: una tienda establecida solo en España que vende a un particular francés con envío desde
  Madrid es una venta a distancia intracomunitaria y se enjuicia por el art. 68.Tres.b); la misma
  venta con envío desde un almacén francés no lo es por esa letra, porque la expedición no se inicia
  en el territorio de aplicación.
  Fuente: art. 68.Tres, letras a) a d), LIVA (BOE-A-1992-28740), que presupone la calificación y solo
  fija el lugar de cada supuesto; art. 73.Uno, que se refiere a «dichas entregas de bienes».
* Los establecimientos permanentes se reciben como territorios, sin comprobar la concurrencia de los
  requisitos del art. 69.Tres.2.º más allá de la duración de las obras de construcción, instalación o
  montaje.
  Caso: una sociedad alemana con sede en Múnich y una oficina en Barcelona tiene un establecimiento
  permanente en el territorio de aplicación a efectos del art. 69.Uno.1.º; el módulo no comprueba si
  la oficina es un «lugar fijo de negocios», pero sí que una obra de doce meses no llega a serlo.
  Fuente: art. 69.Tres.2.º, letras a) a g), y art. 69.Tres.2.º.c) LIVA («cuya duración exceda de doce
  meses»).
* La localización del destinatario y del prestador se reduce a la sede, los establecimientos
  permanentes en la Comunidad y el domicilio o residencia habitual; el módulo no comprueba el
  «destinatario efectivo» de los servicios ni el uso de una sucursal concreta.
  Caso: un servicio facturado a la sede de Barcelona de una sociedad con sede en París se entiende
  realizado en el territorio de aplicación por el art. 69.Uno.1.º, porque el destinatario tiene allí
  un establecimiento permanente al que el servicio se destina.
  Fuente: art. 69.Uno.1.º LIVA («siempre que se trate de servicios que tengan por destinatarios a
  dicha sede, establecimiento permanente, domicilio o residencia habitual»).
* El art. 70.Dos exige que el servicio no se entienda realizado «en la Comunidad, Islas Canarias,
  Ceuta o Melilla» conforme a las reglas de lugar aplicables. El módulo lo comprueba sobre el lugar
  que la regla aplicable toma como punto de conexión: el destinatario en los servicios B2B, en los
  del art. 69.Dos y en los electrónicos, de telecomunicaciones y de radiodifusión, y el prestador en
  los demás servicios B2C.
  Caso: una sociedad estadounidense arrienda una embarcación que utiliza en aguas españolas; ni el
  prestador ni el destinatario tienen sede, establecimiento ni domicilio en la Comunidad, Canarias,
  Ceuta o Melilla, de modo que el servicio se atrae al territorio de aplicación por el art. 70.Dos.2.º.
  Fuente: art. 70.Dos LIVA, en la redacción del art. 73 de la Ley 31/2022, de 23 de diciembre
  (BOE-A-2022-22128).
* Las fechas del devengo se calculan con el calendario gregoriano (año bisiesto: divisible por 4 y no
  por 100, o divisible por 400) y no con días hábiles ni con meses de fecha a fecha.
  Caso: una entrega del art. 25 cuyo transporte se inicia el 20 de diciembre de 2025 devenga el 15 de
  enero de 2026, y la puesta a disposición de un suministro mensual del art. 25.Uno con precio no
  determinado devenga el 31 de enero, no el 28 de febrero.
  Fuente: art. 75.Uno.7.º, párrafo 3.º, y art. 75.Uno.8.º LIVA («el último día de cada mes», «el día
  15 del mes siguiente»).

Interpretaciones:
* El art. 73.Uno fija el límite «en 10.000 euros» y lo considera superado cuando las operaciones
  «superen el límite»; el módulo usa la desigualdad estricta, de modo que un importe exactamente
  igual a 10.000 euros no lo supera.
  Caso: un empresario con 10.000 euros exactos de ventas a distancia intracomunitarias en el año
  precedente sigue tributando en origen; con 10.000,01 euros pasa a tributar en destino.
  Fuente: art. 73.Uno LIVA («el límite referido será de 10.000 euros» y «Cuando las operaciones
  efectuadas durante el año en curso superen el límite indicado»), y art. 68.Tres.a).b'), que exige
  que «no se haya superado el límite».
* El art. 68.Dos.4.º exige que el lugar de llegada del transporte esté «en otro punto de la
  Comunidad» partiendo de un lugar de inicio situado en el ámbito espacial del Impuesto. El módulo
  lee «otro punto» como un punto distinto del de inicio y no como un territorio distinto del de
  aplicación, porque el propio número 4.º ya exige que el inicio esté en el ámbito del Impuesto y el
  texto no excluye los trayectos interiores.
  Caso: la venta a bordo de un vuelo Madrid-Barcelona se entiende realizada en el territorio de
  aplicación por el art. 68.Dos.4.º; la de un vuelo Madrid-Lyon también; la de un vuelo
  Lyon-Madrid, no, porque el inicio no está en el territorio.
  Fuente: art. 68.Dos.4.º LIVA («cuyo lugar de inicio se encuentre en el ámbito espacial del Impuesto
  y el lugar de llegada en otro punto de la Comunidad»).
* El art. 68.Dos.1.º.A, párrafo 2.º, sitúa en el territorio de aplicación las entregas del importador
  y de los adquirentes sucesivos cuando la expedición de bienes que hayan de ser objeto de importación
  se inicia en un país tercero, sin decir dónde debe efectuarse la importación. El módulo exige que
  la importación se efectúe en el territorio de aplicación, que es el presupuesto de que la entrega
  pueda entenderse realizada en él (criterio `importacionDeLosBienesEnElTAI`).
  Caso: un mayorista español importa en Algeciras mercancía enviada desde Japón y la revende a un
  cliente francés con envío directo: la entrega del importador se entiende realizada en el territorio
  de aplicación; si la mercancía se importara en Francia y se revendiera desde allí con envío desde
  Japón, la lectura contraria también la situaría en España, que es el resultado que el criterio
  descarta por defecto.
  Fuente: art. 68.Dos.1.º.A LIVA, párrafo 2.º (BOE-A-1992-28740), que no menciona el lugar de la
  importación; art. 68.Tres.c) y d), que sí atienden al lugar de llegada.

* El art. 76 remite, para el devengo de la adquisición intracomunitaria, al momento en que «se
  consideren efectuadas las entregas de bienes similares», sin decir qué número del art. 75 se aplica
  cuando la entrega similar es una entrega del art. 25. El módulo lo decide con el criterio
  `devengoAIBUsaReglaDelDia15`: por defecto atiende al número 8.º —día 15 del mes siguiente o fecha de
  la factura anterior—, y con el criterio contrario a la puesta a disposición del número 1.º.
  Caso: un particular español compra en una tienda establecida solo en Francia y la mercancía se expide
  desde Lyon el 20 de diciembre de 2025; la adquisición intracomunitaria devenga el 15 de enero de 2026
  con la lectura adoptada y con la puesta a disposición de los bienes con la contraria.
  Fuente: art. 76 LIVA (BOE-A-1992-28740), que remite al art. 75; art. 75.Uno.8.º LIVA, que fija «el
  día 15 del mes siguiente» y la fecha de la factura anterior.

Criterios:
* Cuatro bifurcaciones del texto se parametrizan en `Criterios`: el lugar de la importación en las
  entregas del importador y de los adquirentes sucesivos del art. 68.Dos.1.º.A, la lectura del plazo
  de noventa días de los buques del art. 70.Uno.9.º.B, el ámbito del arrendamiento de medios de
  transporte en la regla de uso y explotación efectivas del art. 70.Dos.2.º y la remisión del art. 76
  al número 8.º o al número 1.º del art. 75. Cada campo lleva su `Caso:` y su `Fuente:`.

No formalizado:
* [LIVA 68.Siete] no formalizado: el texto consolidado del art. 68 no contiene un número 7.º —sus notas
  de consolidación registran modificaciones de un «apartado 7», pero el cuerpo del artículo termina en el
  apartado seis—, de modo que el módulo no crea un apartado que el texto no tiene.
* [LIVA 74] no formalizado: el artículo, que regulaba el lugar de realización de los servicios de
  mediación en los transportes intracomunitarios de bienes y en los servicios accesorios a dichos
  transportes, está derogado por la disposición derogatoria de la Ley 2/2010, de 1 de marzo, con
  efectos desde el 1 de enero de 2010.
* [LIVA 75.Uno.6] no formalizado: el número 6.º del apartado Uno está suprimido por el art. 76 de la
  Ley 22/2013, de 23 de diciembre; el texto consolidado no le da contenido.
* [LIVA 75.Uno.5] queda parcialmente formalizado: el texto consolidado numera las letras a), b), c) y
  e) del art. 9.Uno.1.º.d), párrafo 3.º, sin letra d); el módulo formaliza las cuatro letras que
  figuran y no crea la que falta.
-/

namespace LeyEspanola.IVA.LugarYDevengo

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 68.Dos.1.º.A, párrafo 2.º: ¿exige la regla que la importación de los bienes se efectúe en
  el territorio de aplicación? `true` = sí (lectura adoptada): la entrega del importador y de los
  adquirentes sucesivos se entiende realizada en el territorio de aplicación cuando la expedición se
  inicia en un país tercero y la importación se ultima en él; `false` = no, basta con que la
  expedición se inicie en un país tercero.
  Caso: un mayorista español importa en Algeciras mercancía enviada desde Japón y la revende con
  envío directo a un cliente francés; con `true` la entrega del importador se entiende realizada en el
  territorio de aplicación, y con `false` también se situaría allí una reventa con importación en
  Francia.
  Fuente: art. 68.Dos.1.º.A, párrafo 2.º, LIVA (BOE-A-1992-28740), que no menciona el lugar de la
  importación; art. 68.Tres.c) y d) LIVA, que atienden al lugar de llegada de la expedición. -/
  importacionDeLosBienesEnElTAI : Bool := true
  /-- Art. 70.Uno.9.º.B: el plazo de corto plazo es de treinta días y, «en el caso de los buques, no
  superior a noventa días». `true` = el plazo de los buques es de noventa días y sustituye al de
  treinta (lectura adoptada); `false` = los buques han de cumplir además el plazo de treinta días, con
  lo que la mención de los noventa días no tendría efecto.
  Caso: el alquiler de un velero por sesenta días es a corto plazo con `true` —y se entiende realizado
  donde se pone el medio en posesión del destinatario— y a largo plazo con `false` —y se aplica la
  letra b) del número 9.º.A), con el domicilio del destinatario como punto de conexión—.
  Fuente: art. 70.Uno.9.º.B LIVA: «se entenderá por corto plazo la tenencia o el uso continuado de los
  medios de transporte durante un periodo ininterrumpido no superior a treinta días y, en el caso de
  los buques, no superior a noventa días». -/
  buquesPlazoCortoNoventaDias : Bool := true
  /-- Art. 70.Dos.2.º: tras el art. 73 de la Ley 31/2022 el número 2.º ya no limita la regla de uso y
  explotación efectivas a los destinatarios no empresarios, a diferencia del número 1.º. `false` = se
  aplica a cualquier arrendamiento de medios de transporte, también B2B (lectura adoptada);
  `true` = solo a los arrendamientos cuyo destinatario no sea empresario.
  Caso: una sociedad estadounidense arrienda una embarcación que utiliza en aguas españolas; con
  `false` el arrendamiento se entiende realizado en el territorio de aplicación por el art. 70.Dos.2.º
  y con `true` queda fuera del impuesto español.
  Fuente: art. 70.Dos.2.º LIVA, en la redacción del art. 73 de la Ley 31/2022, de 23 de diciembre
  (BOE-A-2022-22128), frente al número 1.º, que exige «cuyo destinatario no tenga la consideración de
  empresario o profesional actuando como tal»; la nota de consolidación del propio texto registra
  también la modificación de la disposición final 1.2.1 de la Ley 13/2023. -/
  usoEfectivoDelArrendamientoSoloB2C : Bool := false
  /-- Art. 76: la adquisición intracomunitaria devenga «en el momento en que se consideren efectuadas las
  entregas de bienes similares de conformidad con lo dispuesto en el artículo 75». `true` = cuando la
  entrega similar es una entrega del art. 25 (venta a distancia intracomunitaria) se atiende al número 8.º
  del apartado uno, es decir, al día 15 del mes siguiente al hecho que inicia el cómputo o a la fecha de la
  factura anterior (lectura adoptada); `false` = se atiende a la puesta a disposición del número 1.º, porque
  el número 8.º se refiere a las entregas del art. 25 «distintas de las señaladas en el número anterior».
  Caso: un particular español compra en una tienda establecida solo en Francia, con envío desde Lyon, y la
  mercancía se expide el 20 de diciembre de 2025; con `true` la adquisición intracomunitaria devenga el 15
  de enero de 2026 y con `false` devenga con la puesta a disposición de los bienes.
  Fuente: art. 76 LIVA (BOE-A-1992-28740), que remite al art. 75; art. 75.Uno.8.º LIVA («el día 15 del mes
  siguiente a aquel» y «si con anterioridad a la citada fecha se hubiera expedido factura… el devengo del
  Impuesto tendrá lugar en la fecha de expedición de la misma»); art. 75.Uno.1.º LIVA. -/
  devengoAIBUsaReglaDelDia15 : Bool := true

/-! ## Vocabulario territorial y de localización -/

/-- [LIVA 70.Dos] [LIVA 68.Dos.4] ¿Está el territorio dentro de la Comunidad a efectos del impuesto?
El art. 70.Dos enumera por separado «la Comunidad, Islas Canarias, Ceuta o Melilla», de modo que
Canarias, Ceuta y Melilla no se computan como Comunidad, y el art. 3.2 las excluye del territorio de
aplicación. -/
def enLaComunidad : TerritorioIVA → Bool
  | .tai => true
  | .otroEstadoMiembroUE => true
  | .canarias => false
  | .ceutaYMelilla => false
  | .paisTercero => false

/-- [LIVA 70.Dos] ¿Es un territorio del ámbito que el art. 70.Dos excluye para atraer el servicio por
su utilización o explotación efectivas: la Comunidad, las Islas Canarias, Ceuta o Melilla? -/
def esDelAmbitoDelArt70Dos (t : TerritorioIVA) : Bool :=
  enLaComunidad t || t == .canarias || t == .ceutaYMelilla

example : enLaComunidad .tai = true := by decide
example : enLaComunidad .canarias = false := by decide
example : esDelAmbitoDelArt70Dos .ceutaYMelilla = true := by decide
example : esDelAmbitoDelArt70Dos .paisTercero = false := by decide

/-- [LIVA 69.Uno] Condición del destinatario de la operación: empresario o profesional actuando como
tal, o cualquier otro destinatario. -/
inductive CondicionDestinatario where
  /-- Empresario o profesional que actúa como tal (B2B). -/
  | empresario
  /-- Destinatario que no es empresario ni profesional actuando como tal (B2C). -/
  | particular
  deriving Repr, DecidableEq

/-- [LIVA 69.Tres.1] [LIVA 69.Tres.2] Dónde está establecido un empresario o profesional: sede de la
actividad económica, establecimientos permanentes situados en la Comunidad y, en su defecto, domicilio
o residencia habitual. -/
structure Sujeto where
  /-- Territorio de la sede de la actividad económica (art. 69.Tres.1.º). -/
  sede : Option TerritorioIVA := none
  /-- Territorios de los establecimientos permanentes situados en la Comunidad (art. 69.Tres.2.º). -/
  establecimientos : List TerritorioIVA := []
  /-- Territorio del domicilio o residencia habitual. -/
  domicilio : Option TerritorioIVA := none
  deriving Repr, DecidableEq

/-- [LIVA 69.Uno.1] Lugares que localizan al sujeto: la sede, los establecimientos permanentes y, en
su defecto —solo si no tiene sede ni establecimiento—, el domicilio o residencia habitual. -/
def Sujeto.lugares (s : Sujeto) : List TerritorioIVA :=
  match s.sede, s.establecimientos, s.domicilio with
  | none, [], dom => dom.toList
  | none, est, _ => est
  | some t, est, _ => t :: est

/-- [LIVA 69.Uno.1] ¿Radica el sujeto en `t`? La sede en `t`, o un establecimiento permanente en `t`,
o, en su defecto, el domicilio o residencia habitual en `t`. -/
def Sujeto.radicaEn (s : Sujeto) (t : TerritorioIVA) : Bool :=
  s.lugares.contains t

/-- [LIVA 68.Tres.a)] [LIVA 70.Uno.4] ¿Está el sujeto establecido únicamente en `t`? Se exige que
radique en `t` y que todos sus lugares de establecimiento estén en `t`: la sede, el único
establecimiento o establecimientos permanentes en la Comunidad o, en su defecto, el domicilio o
residencia habitual. -/
def Sujeto.establecidoUnicamenteEn (s : Sujeto) (t : TerritorioIVA) : Bool :=
  s.radicaEn t && s.lugares.all (fun u => u == t)

/-- [LIVA 69.Dos] ¿Está el sujeto establecido fuera de la Comunidad? Todos sus lugares de
establecimiento quedan fuera de ella. -/
def Sujeto.fueraDeLaComunidad (s : Sujeto) : Bool :=
  s.lugares.all (fun t => !enLaComunidad t)

/-- [LIVA 69.Dos] ¿Está el sujeto establecido o tiene su domicilio o residencia habitual en las Islas
Canarias, Ceuta o Melilla? -/
def Sujeto.enCanariasCeutaOMelilla (s : Sujeto) : Bool :=
  s.lugares.any (fun t => t == .canarias || t == .ceutaYMelilla)

/-- [LIVA 70.Dos] ¿Alguno de los lugares de establecimiento del sujeto está en el ámbito que el
art. 70.Dos excluye (Comunidad, Canarias, Ceuta o Melilla)? -/
def Sujeto.enElAmbitoDelArt70Dos (s : Sujeto) : Bool :=
  s.lugares.any esDelAmbitoDelArt70Dos

theorem establecidoUnicamenteEn_radicaEn (s : Sujeto) (t : TerritorioIVA) :
    s.establecidoUnicamenteEn t = true → s.radicaEn t = true := by
  intro h
  simp only [Sujeto.establecidoUnicamenteEn, Bool.and_eq_true] at h
  exact h.1

/-- [LIVA 69.Uno.1] El domicilio no suple a la sede: con sede en el territorio de aplicación y domicilio
en un país tercero, el sujeto no radica en el país tercero. -/
theorem domicilioNoSupleALaSede :
    (Sujeto.mk (some .tai) [] (some .paisTercero)).radicaEn .paisTercero = false := by decide

/-- [LIVA 69.Uno.1] El domicilio sí localiza al sujeto cuando no tiene sede ni establecimiento. -/
theorem domicilioEnDefectoDeSede :
    (Sujeto.mk none [] (some .paisTercero)).radicaEn .paisTercero = true := by decide

/-- [LIVA 69.Uno.1] Un establecimiento permanente en el territorio de aplicación localiza al sujeto
aunque su sede esté en otro Estado miembro. -/
theorem establecimientoPermanenteLocalizaAlSujeto :
    (Sujeto.mk (some .otroEstadoMiembroUE) [.tai] none).radicaEn .tai = true := by decide

example : (Sujeto.mk (some .tai) [] none).establecidoUnicamenteEn .tai = true := by decide
example : (Sujeto.mk (some .tai) [.otroEstadoMiembroUE] none).establecidoUnicamenteEn .tai = false :=
  by decide
example : (Sujeto.mk none [] (some .paisTercero)).fueraDeLaComunidad = true := by decide
example : (Sujeto.mk (some .tai) [] none).fueraDeLaComunidad = false := by decide
example : (Sujeto.mk (some .canarias) [] none).enCanariasCeutaOMelilla = true := by decide
example : (Sujeto.mk (some .tai) [] none).enCanariasCeutaOMelilla = false := by decide

/-! ## Resultado de las reglas de lugar -/

/-- [LIVA 68] [LIVA 69] [LIVA 70] Dónde se entiende realizada una operación: si en el territorio de
aplicación del impuesto y, cuando la regla fija un lugar concreto, ese territorio. -/
structure LugarRealizacion where
  /-- ¿Se entiende realizada la operación en el territorio de aplicación del impuesto? -/
  enElTAI : Bool
  /-- Territorio concreto cuando la regla lo determina (llegada de la expedición, lugar del inmueble,
  inicio de la expedición); `none` cuando la regla solo decide si la operación se entiende realizada
  en el territorio de aplicación. -/
  territorio : Option TerritorioIVA := none
  deriving Repr, DecidableEq

/-- Operación entendida realizada en el territorio de aplicación del impuesto. -/
def LugarRealizacion.enElTerritorio : LugarRealizacion := ⟨true, none⟩

/-- Operación entendida realizada fuera del territorio de aplicación del impuesto. -/
def LugarRealizacion.fueraDelTerritorio : LugarRealizacion := ⟨false, none⟩

/-- Operación entendida realizada en el territorio `t`, con la indicación de si es el de aplicación. -/
def LugarRealizacion.en (t : TerritorioIVA) : LugarRealizacion := ⟨t.esTAI, some t⟩

theorem LugarRealizacion.en_esTAI (t : TerritorioIVA) : (LugarRealizacion.en t).enElTAI = t.esTAI :=
  rfl

example : (LugarRealizacion.en .tai).enElTAI = true := by decide
example : (LugarRealizacion.en .otroEstadoMiembroUE).enElTAI = false := by decide
example : LugarRealizacion.fueraDelTerritorio.enElTAI = false := by decide

/-! ## Establecimiento permanente (art. 69.Tres.2.º) -/

/-- [LIVA 69.Tres.2] Clases de lugar fijo de negocios que el art. 69.Tres.2.º considera
establecimiento permanente: las de la letra a) (sede de dirección, sucursales, oficinas, fábricas,
talleres, instalaciones, tiendas y agencias o representaciones autorizadas para contratar en nombre y
por cuenta del sujeto pasivo), las de las letras b) a g) y la obra de construcción, instalación o
montaje de la letra c), que solo lo es si su duración excede de doce meses. -/
inductive ClaseEstablecimiento where
  /-- [LIVA 69.Tres.2.a)] Sede de dirección. -/
  | sedeDeDireccion
  /-- [LIVA 69.Tres.2.a)] Sucursal. -/
  | sucursal
  /-- [LIVA 69.Tres.2.a)] Oficina. -/
  | oficina
  /-- [LIVA 69.Tres.2.a)] Fábrica. -/
  | fabrica
  /-- [LIVA 69.Tres.2.a)] Taller. -/
  | taller
  /-- [LIVA 69.Tres.2.a)] Instalación. -/
  | instalacion
  /-- [LIVA 69.Tres.2.a)] Tienda. -/
  | tienda
  /-- [LIVA 69.Tres.2.a)] Agencia o representación autorizada para contratar en nombre y por cuenta
    del sujeto pasivo. -/
  | agenciaORepresentacion
  /-- [LIVA 69.Tres.2.b)] Mina, cantera o escorial, pozo de petróleo o de gas u otro lugar de
    extracción de productos naturales. -/
  | lugarDeExtraccion
  /-- [LIVA 69.Tres.2.c)] Obra de construcción, instalación o montaje. -/
  | obraDeConstruccionInstalacionOMontaje
  /-- [LIVA 69.Tres.2.d)] Explotación agraria, forestal o pecuaria. -/
  | explotacionAgrariaForestalOPecuaria
  /-- [LIVA 69.Tres.2.e)] Instalación explotada con carácter de permanencia para el almacenamiento y
    posterior entrega de mercancías. -/
  | instalacionDeAlmacenamiento
  /-- [LIVA 69.Tres.2.f)] Centro de compras de bienes o de adquisición de servicios. -/
  | centroDeCompras
  /-- [LIVA 69.Tres.2.g)] Bienes inmuebles explotados en arrendamiento o por cualquier título. -/
  | inmuebleExplotado
  deriving Repr, DecidableEq

/-- [LIVA 69.Tres.2.c)] ¿Exige esta clase de lugar que su duración exceda de doce meses para ser
establecimiento permanente? Solo la obra de construcción, instalación o montaje. -/
def ClaseEstablecimiento.exigeDuracionSuperiorADoceMeses : ClaseEstablecimiento → Bool
  | .obraDeConstruccionInstalacionOMontaje => true
  | _ => false

/-- [LIVA 69.Tres.2] Lugar fijo de negocios con su duración en meses. -/
structure LugarFijo where
  /-- Clase de lugar fijo de negocios. -/
  clase : ClaseEstablecimiento := .oficina
  /-- Duración en meses, relevante para las obras de la letra c). -/
  duracionMeses : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 69.Tres.2] ¿Es el lugar fijo de negocios un establecimiento permanente? La obra de
construcción, instalación o montaje lo es solo si su duración excede de doce meses; las demás clases,
siempre. -/
def LugarFijo.esEstablecimientoPermanente (l : LugarFijo) : Bool :=
  if l.clase.exigeDuracionSuperiorADoceMeses = true then decide (12 < l.duracionMeses) else true

/-- [LIVA 69.Tres.2.a)] Una oficina es establecimiento permanente cualquiera que sea su duración. -/
theorem oficinaEsEstablecimientoPermanente (d : Nat) :
    ({ clase := .oficina, duracionMeses := d } : LugarFijo).esEstablecimientoPermanente = true :=
  ite_eq_right (by decide : ¬ (ClaseEstablecimiento.oficina.exigeDuracionSuperiorADoceMeses = true))

/-- [LIVA 69.Tres.2.c)] Una obra de construcción de trece meses es establecimiento permanente: se
cumple la condición de duración y la obra excede de doce meses. -/
theorem obraDeTreceMesesEsEstablecimientoPermanente :
    ({ clase := .obraDeConstruccionInstalacionOMontaje,
        duracionMeses := 13 } : LugarFijo).esEstablecimientoPermanente = true :=
  ite_eq_left (by decide : ClaseEstablecimiento.obraDeConstruccionInstalacionOMontaje.exigeDuracionSuperiorADoceMeses = true)

/-- [LIVA 69.Tres.2.c)] Una obra de construcción de doce meses exactos no es establecimiento
permanente: el texto exige que la duración «exceda» de doce meses. -/
theorem obraDeDoceMesesNoEsEstablecimientoPermanente :
    ({ clase := .obraDeConstruccionInstalacionOMontaje,
        duracionMeses := 12 } : LugarFijo).esEstablecimientoPermanente = false := by decide

/-! ## Artículo 68. Lugar de realización de las entregas de bienes -/

/-- [LIVA 68.Dos.4.a)] [LIVA 70.Uno.5.B.a)] Parte de un transporte realizada en el interior de la
Comunidad: la que, sin escalas en territorios terceros, discurre entre lugares de inicio y de llegada
situados en la Comunidad. -/
def parteInteriorDeLaComunidad (inicio llegada : TerritorioIVA) (escalasEnTerceros : Bool) : Bool :=
  !escalasEnTerceros && enLaComunidad inicio && enLaComunidad llegada

example : parteInteriorDeLaComunidad .tai .otroEstadoMiembroUE false = true := by decide
example : parteInteriorDeLaComunidad .tai .paisTercero false = false := by decide
example : parteInteriorDeLaComunidad .tai .otroEstadoMiembroUE true = false := by decide

/-- [LIVA 68] Hechos de una entrega de bienes relevantes para determinar su lugar de realización. -/
structure Entrega where
  /-- El bien entregado es inmueble (art. 68.Dos.3.º). -/
  esInmueble : Bool := false
  /-- Territorio donde radica el inmueble entregado (art. 68.Dos.3.º). -/
  ubicacionInmueble : TerritorioIVA := .tai
  /-- La entrega es de bienes muebles corporales que deben ser objeto de expedición o transporte con
  destino al adquirente (art. 68.Dos.1.º). -/
  objetoExpedicion : Bool := false
  /-- Territorio donde se inicia la expedición o el transporte (art. 68.Dos.1.º.A). -/
  inicioExpedicion : TerritorioIVA := .tai
  /-- Territorio de llegada de la expedición o del transporte (arts. 68.Tres y 68.Cuatro). -/
  llegadaExpedicion : TerritorioIVA := .otroEstadoMiembroUE
  /-- Territorio donde los bienes se ponen a disposición del adquirente (art. 68.Uno). -/
  puestaADisposicion : TerritorioIVA := .tai
  /-- Los bienes han de ser objeto de instalación o montaje antes de su puesta a disposición
  (art. 68.Dos.2.º). -/
  objetoInstalacion : Bool := false
  /-- Territorio donde se ultima la instalación o el montaje (art. 68.Dos.2.º). -/
  lugarInstalacion : TerritorioIVA := .tai
  /-- La instalación o el montaje implica la inmovilización de los bienes entregados
  (art. 68.Dos.2.º). -/
  instalacionInmoviliza : Bool := false
  /-- La entrega se efectúa a pasajeros a bordo de un buque, un avión o un tren (art. 68.Dos.4.º). -/
  aBordo : Bool := false
  /-- El transporte discurre por la parte interior de la Comunidad ([LIVA 68.Dos.4.a)]). -/
  transporteInteriorComunitario : Bool := false
  /-- Lugar de inicio del transporte de pasajeros ([LIVA 68.Dos.4.b)]). -/
  inicioTransporte : TerritorioIVA := .tai
  /-- Lugar de llegada del transporte de pasajeros ([LIVA 68.Dos.4.c)]). -/
  llegadaTransporte : TerritorioIVA := .otroEstadoMiembroUE
  /-- La operación es una venta a distancia intracomunitaria (art. 68.Tres.a y b). -/
  ventaDistanciaIntracomunitaria : Bool := false
  /-- La operación es una venta a distancia de bienes importados de países o territorios terceros
  (art. 68.Tres.c y d). -/
  ventaDistanciaDeBienesImportados : Bool := false
  /-- El proveedor está establecido únicamente en otro Estado miembro (art. 68.Tres.a.a'). -/
  proveedorSoloEnOtroEstadoMiembro : Bool := false
  /-- El proveedor está establecido únicamente en el territorio de aplicación (art. 68.Tres.b). -/
  proveedorSoloEnElTAI : Bool := false
  /-- Se ha superado el límite cuantitativo del art. 73 (art. 68.Tres.a.b' y b.b'). -/
  superaUmbral : Bool := false
  /-- Se ha ejercitado la opción de tributación en destino del art. 73.Dos. -/
  opcionDestino : Bool := false
  /-- La venta a distancia se efectúa, total o parcialmente, desde un Estado miembro distinto del de
  establecimiento (art. 73.Uno, párrafo 3.º). -/
  ventaDesdeOtroEstadoMiembro : Bool := false
  /-- Los bienes se importan en un Estado miembro distinto del de llegada (art. 68.Tres.c). -/
  importacionEnEstadoDistintoDelDeLlegada : Bool := false
  /-- La declaración se hace por el régimen especial del Título IX, Capítulo XI, Sección 4.ª
  (art. 68.Tres.d). -/
  regimenEspecialVentasDeImportados : Bool := false
  /-- Los bienes han tributado por el régimen especial de bienes usados, objetos de arte,
  antigüedades y objetos de colección en el Estado miembro de inicio (art. 68.Tres, párrafo final). -/
  regimenBienesUsadosEnElOrigen : Bool := false
  /-- Los bienes son objeto de impuestos especiales (arts. 68.Cuatro y 68.Cinco). -/
  impuestosEspeciales : Bool := false
  /-- El destinatario es una persona cuyas adquisiciones intracomunitarias no están sujetas por el
  art. 14 o su equivalente (arts. 68.Cuatro y 68.Cinco). -/
  destinatarioNoSujetoArt14 : Bool := false
  /-- Los bienes han de ser objeto de importación (art. 68.Dos.1.º.A, párrafo 2.º). -/
  objetoDeImportacion : Bool := false
  /-- La entrega la efectúa el importador o un adquirente sucesivo (art. 68.Dos.1.º.A, párrafo 2.º). -/
  entregaPorImportadorOSucesivos : Bool := false
  /-- La importación de los bienes se efectúa en el territorio de aplicación (art. 68.Dos.1.º.A,
  párrafo 2.º). -/
  importacionEnElTAI : Bool := true
  /-- La operación es una entrega en cadena con envío directo del primer proveedor al adquirente
  final (art. 68.Dos.1.º.B). -/
  entregaEnCadena : Bool := false
  /-- El intermediario ha comunicado a su proveedor un número de identificación fiscal a efectos del
  impuesto suministrado por el Reino de España (art. 68.Dos.1.º.B, párrafo 2.º). -/
  intermediarioComunicoNIFIVAespanol : Bool := false
  /-- La entrega la efectúa un empresario o profesional en los términos del artículo 8 bis
  (art. 68.Dos.1.º.B, párrafo final). -/
  supuestoArt8bis : Bool := false
  /-- Se trata de entregas de gas, electricidad, calor o frío a través de redes (art. 68.Seis). -/
  gasElectricidadCalorFrio : Bool := false
  /-- El adquirente es empresario o profesional revendedor de esos bienes (art. 68.Seis.1.º). -/
  adquirenteRevendedor : Bool := false
  /-- Radicación del adquirente (art. 68.Seis.1.º y 2.º). -/
  radicacionAdquirente : Sujeto := {}
  /-- La entrega tiene por destinataria la sede, el establecimiento permanente o el domicilio del
  adquirente (art. 68.Seis.1.º y 2.º, párrafo 2.º). -/
  destinadaALaRadicacion : Bool := true
  /-- El adquirente efectúa el uso o consumo efectivos de los bienes en el territorio de aplicación,
  por hallarse allí el contador en el que se efectúa su medición (art. 68.Seis.2.º). -/
  usoOConsumoEfectivoEnElTAI : Bool := false
  /-- El adquirente consume efectivamente la totalidad de los bienes (art. 68.Seis.2.º, párrafo 2.º). -/
  consumeLaTotalidad : Bool := true
  deriving Repr, DecidableEq

/-! ### Regla general de la puesta a disposición (art. 68.Uno) -/

/-- [LIVA 68.Uno] Las entregas de bienes que no sean objeto de expedición o transporte se entienden
realizadas en el territorio de aplicación cuando los bienes se ponen a disposición del adquirente en
dicho territorio. -/
def art68UnoEnTAI (e : Entrega) : Bool :=
  !e.objetoExpedicion && e.puestaADisposicion.esTAI

example : art68UnoEnTAI { puestaADisposicion := .tai } = true := by decide
example : art68UnoEnTAI { puestaADisposicion := .paisTercero } = false := by decide
example : art68UnoEnTAI { objetoExpedicion := true } = false := by decide

/-- [LIVA 68.Uno] La entrega sin expedición se entiende realizada donde los bienes se ponen a
disposición: si se ponen a disposición en un país tercero, no se entiende realizada en el territorio
de aplicación. -/
theorem art68Uno_puestaADisposicionFuera (e : Entrega) (h : e.puestaADisposicion = .paisTercero) :
    art68UnoEnTAI e = false := by
  simp [art68UnoEnTAI, h, TerritorioIVA.esTAI]

/-! ### Entregas con expedición o transporte (art. 68.Dos.1.º) -/

/-- [LIVA 68.Dos.1.A] Párrafo primero: las entregas de bienes muebles corporales que deban ser objeto
de expedición o transporte con destino al adquirente, distintas de las de los apartados tres y cuatro,
se entienden realizadas en el territorio de aplicación cuando la expedición o el transporte se inician
en él. -/
def art68DosUnoAParrafoPrimeroEnTAI (e : Entrega) : Bool :=
  e.objetoExpedicion && !e.esInmueble && e.inicioExpedicion.esTAI &&
    !e.ventaDistanciaIntracomunitaria && !e.ventaDistanciaDeBienesImportados

/-- [LIVA 68.Dos.1.A] Párrafo segundo: cuando la expedición de bienes que hayan de ser objeto de
importación se inicia en un país tercero, las entregas efectuadas por el importador y por los
adquirentes sucesivos se entienden realizadas en el territorio de aplicación. -/
def art68DosUnoAParrafoSegundoEnTAI (e : Entrega) (c : Criterios := {}) : Bool :=
  e.objetoExpedicion && e.objetoDeImportacion && e.entregaPorImportadorOSucesivos &&
    e.inicioExpedicion == .paisTercero && (!c.importacionDeLosBienesEnElTAI || e.importacionEnElTAI)

/-- [LIVA 68.Dos.1.A] Las dos reglas del número 1.º.A: el párrafo primero y el párrafo segundo. -/
def art68DosUnoAEnTAI (e : Entrega) (c : Criterios := {}) : Bool :=
  art68DosUnoAParrafoPrimeroEnTAI e || art68DosUnoAParrafoSegundoEnTAI e c

/-- Datos de la reventa de bienes importados por el importador con expedición iniciada en un país
tercero (art. 68.Dos.1.º.A, párrafo 2.º). -/
def entregaDelImportadorDesdePaisTercero : Entrega := {
  objetoExpedicion := true
  objetoDeImportacion := true
  entregaPorImportadorOSucesivos := true
  inicioExpedicion := .paisTercero
}

/-- Datos de una entrega con expedición iniciada en otro Estado miembro y sin importación
(art. 68.Dos.1.º.A, párrafo 1.º). -/
def entregaExpedidaDesdeOtroEstadoMiembro : Entrega := {
  objetoExpedicion := true
  inicioExpedicion := .otroEstadoMiembroUE
}

example : art68DosUnoAEnTAI {
    objetoExpedicion := true,
    inicioExpedicion := .tai } = true := by decide
example : art68DosUnoAEnTAI entregaDelImportadorDesdePaisTercero = true := by decide
example : art68DosUnoAEnTAI { objetoExpedicion := true, esInmueble := true } = false := by decide
example : art68DosUnoAEnTAI {
    objetoExpedicion := true,
    ventaDistanciaIntracomunitaria := true } = false :=
  by decide
example :
    art68DosUnoAParrafoSegundoEnTAI { entregaDelImportadorDesdePaisTercero with importacionEnElTAI := false } =
      false := by decide
example :
    art68DosUnoAParrafoSegundoEnTAI { entregaDelImportadorDesdePaisTercero with importacionEnElTAI := false }
      { importacionDeLosBienesEnElTAI := false } = true := by decide

/-- [LIVA 68.Dos.1.A] Párrafo segundo: la entrega del importador con expedición iniciada en un país
tercero se entiende realizada en el territorio de aplicación, sin que importe que el destinatario sea
un adquirente sucesivo. -/
theorem art68DosUnoA_entregaDelImportadorEnElTAI :
    art68DosUnoAEnTAI entregaDelImportadorDesdePaisTercero = true := by decide

/-- [LIVA 68.Dos.1.A] Párrafo primero: si la expedición se inicia en otro Estado miembro y los bienes
no son de importación, la entrega no se entiende realizada en el territorio de aplicación. -/
theorem art68DosUnoA_expedicionDesdeOtroEstadoMiembro :
    art68DosUnoAEnTAI entregaExpedidaDesdeOtroEstadoMiembro = false := by decide

/-- [LIVA 68.Dos.1.A] El criterio sobre el lugar de la importación cambia el resultado: con
`importacionDeLosBienesEnElTAI = false` la misma entrega del importador se entiende realizada en el
territorio de aplicación aunque la importación se haya efectuado en otro Estado miembro. -/
theorem art68DosUnoA_criterioImportacion :
    art68DosUnoAParrafoSegundoEnTAI { entregaDelImportadorDesdePaisTercero with
      importacionEnElTAI := false } { importacionDeLosBienesEnElTAI := false } = true := by decide

/-! ### Entregas sucesivas o en cadena (art. 68.Dos.1.º.B) -/

/-- [LIVA 68.Dos.1.B] A qué entrega de la cadena se vincula la expedición o el transporte cuando los
bienes se envían directamente del primer proveedor al adquirente final de la cadena. -/
inductive VinculacionDeLaExpedicion where
  /-- La expedición se vincula únicamente a la entrega efectuada a favor del intermediario. -/
  | aLaEntregaAlIntermediario
  /-- La expedición se vincula únicamente a la entrega efectuada por el intermediario. -/
  | aLaEntregaDelIntermediario
  deriving Repr, DecidableEq

/-- [LIVA 68.Dos.1.B] En las entregas sucesivas enviadas a otro Estado miembro directamente desde el
primer proveedor al adquirente final, la expedición se entiende vinculada únicamente a la entrega
efectuada a favor del intermediario, salvo que este haya comunicado a su proveedor un número de
identificación fiscal a efectos del impuesto suministrado por el Reino de España, en cuyo caso se
vincula a la entrega efectuada por el intermediario. La regla no se aplica a los supuestos del
artículo 8 bis. -/
def vinculacionDeLaExpedicion (e : Entrega) : Option VinculacionDeLaExpedicion :=
  if e.entregaEnCadena && !e.supuestoArt8bis then
    some (if e.intermediarioComunicoNIFIVAespanol then .aLaEntregaDelIntermediario
          else .aLaEntregaAlIntermediario)
  else none

theorem cadena_sinNIFIVAespanol_vinculaAlPrimerProveedor :
    vinculacionDeLaExpedicion { entregaEnCadena := true } = some .aLaEntregaAlIntermediario :=
  by decide

theorem cadena_conNIFIVAespanol_vinculaAlIntermediario :
    vinculacionDeLaExpedicion {
        entregaEnCadena := true,
        intermediarioComunicoNIFIVAespanol := true } =
      some .aLaEntregaDelIntermediario := by decide

theorem cadena_art8bis_noAplicaLaregla :
    vinculacionDeLaExpedicion {
        entregaEnCadena := true,
        supuestoArt8bis := true } = none := by decide

theorem vinculacion_sinCadena (e : Entrega) (h : e.entregaEnCadena = false) :
    vinculacionDeLaExpedicion e = none := by
  simp [vinculacionDeLaExpedicion, h]

/-! ### Instalación o montaje, inmuebles y entregas a bordo (art. 68.Dos.2.º a 4.º) -/

/-- [LIVA 68.Dos.2] Las entregas de bienes que hayan de ser objeto de instalación o montaje antes de
su puesta a disposición se entienden realizadas en el territorio de aplicación cuando la instalación se
ultima en él y siempre que la instalación o el montaje implique la inmovilización de los bienes
entregados. -/
def art68DosDosEnTAI (e : Entrega) : Bool :=
  e.objetoInstalacion && e.lugarInstalacion.esTAI && e.instalacionInmoviliza

example : art68DosDosEnTAI { objetoInstalacion := true, instalacionInmoviliza := true } = true :=
  by decide
example : art68DosDosEnTAI { objetoInstalacion := true, instalacionInmoviliza := false } = false :=
  by decide
example :
    art68DosDosEnTAI {
        objetoInstalacion := true,
        instalacionInmoviliza := true,
        lugarInstalacion := .otroEstadoMiembroUE } =
      false := by decide

/-- [LIVA 68.Dos.2] La instalación ultimada fuera del territorio de aplicación no atrae la entrega,
aunque los bienes se hayan expedido desde él. -/
theorem art68DosDos_instalacionFuera (e : Entrega)
    (h : e.lugarInstalacion = .otroEstadoMiembroUE) :
    art68DosDosEnTAI { e with objetoInstalacion := true, instalacionInmoviliza := true } = false := by
  simp [art68DosDosEnTAI, h, TerritorioIVA.esTAI]

/-- [LIVA 68.Dos.3] Las entregas de bienes inmuebles que radiquen en el territorio de aplicación se
entienden realizadas en él. -/
def art68DosTresEnTAI (e : Entrega) : Bool :=
  e.esInmueble && e.ubicacionInmueble.esTAI

example : art68DosTresEnTAI { esInmueble := true } = true := by decide
example : art68DosTresEnTAI {
    esInmueble := true,
    ubicacionInmueble := .canarias } = false := by decide
example : art68DosTresEnTAI { ubicacionInmueble := .tai } = false := by decide

/-- [LIVA 68.Dos.3] El inmueble sito en Canarias no se entiende entregado en el territorio de
aplicación, aunque el adquirente sea residente en él: Canarias está excluida por el art. 3.2. -/
theorem art68DosTres_inmuebleEnCanarias :
    art68DosTresEnTAI { esInmueble := true, ubicacionInmueble := .canarias } = false := by decide

/-- [LIVA 68.Dos.4] ¿Se entiende realizada en el territorio de aplicación una entrega a bordo en el
trayecto que discurre de `inicio` a `llegada`? Se exige que el trayecto sea interior a la Comunidad,
que el lugar de inicio esté en el ámbito espacial del Impuesto y que el lugar de llegada esté en la
Comunidad. -/
def aBordoEnElTAI (inicio llegada : TerritorioIVA) (interiorComunitario : Bool) : Bool :=
  interiorComunitario && inicio.esTAI && enLaComunidad llegada

/-- [LIVA 68.Dos.4] Las entregas de bienes a los pasajeros efectuadas a bordo de un buque, un avión o
un tren, en el curso de la parte de un transporte realizada en el interior de la Comunidad cuyo lugar
de inicio se encuentre en el ámbito espacial del Impuesto y el lugar de llegada en otro punto de la
Comunidad, se entienden realizadas en el territorio de aplicación. -/
def art68DosCuatroEnTAI (e : Entrega) : Bool :=
  e.aBordo && aBordoEnElTAI e.inicioTransporte e.llegadaTransporte e.transporteInteriorComunitario

/-- Datos de una entrega a bordo de un avión en un trayecto interior a la Comunidad que parte del
territorio de aplicación (art. 68.Dos.4.º). -/
def entregaABordoDesdeElTAI : Entrega := {
  aBordo := true
  transporteInteriorComunitario := true
}

example : art68DosCuatroEnTAI entregaABordoDesdeElTAI = true := by decide
example : art68DosCuatroEnTAI ({ aBordo := true, transporteInteriorComunitario := true,
                                 inicioTransporte := .otroEstadoMiembroUE } : Entrega) = false :=
  by decide
example : art68DosCuatroEnTAI { entregaABordoDesdeElTAI with llegadaTransporte := .paisTercero } =
  false := by decide
example : art68DosCuatroEnTAI { transporteInteriorComunitario := true } = false := by decide

/-- [LIVA 68.Dos.4] El trayecto de ida de un transporte de ida y vuelta que parte del territorio de
aplicación se entiende realizado en él. -/
theorem idaPartiendoDelTAI : aBordoEnElTAI .tai .otroEstadoMiembroUE true = true := by decide

/-- [LIVA 68.Dos.4] El trayecto de vuelta se considera un transporte distinto y, como su lugar de
inicio no está en el ámbito espacial del Impuesto, no se entiende realizado en él. -/
theorem vueltaDesdeOtroEstadoMiembroDistintoTransporte :
    aBordoEnElTAI .otroEstadoMiembroUE .tai true = false := by decide

/-- [LIVA 68.Dos.4.a)] Un trayecto con escala en territorio tercero no es parte de un transporte
realizado en el interior de la Comunidad. -/
theorem aBordo_conEscalaEnTerceros :
    parteInteriorDeLaComunidad .tai .otroEstadoMiembroUE true = false := by decide

/-! ### Ventas a distancia intracomunitarias y de bienes importados (art. 68.Tres) -/

/-- [LIVA 68.Tres.a)] Requisito excluyente de la letra a) en sus letras a') y b'): que el proveedor esté
establecido únicamente en otro Estado miembro ([LIVA 68.Tres.a.a')]) y que no se haya superado el límite
del art. 73 ni se haya ejercitado la opción de tributación en destino ([LIVA 68.Tres.a.b')]). -/
def art68TresAExcepcion (e : Entrega) : Bool :=
  e.proveedorSoloEnOtroEstadoMiembro && !e.superaUmbral && !e.opcionDestino

/-- [LIVA 68.Tres.a)] Las ventas a distancia intracomunitarias de bienes se entienden realizadas en el
territorio de aplicación cuando este sea el lugar de llegada de la expedición o del transporte con
destino al cliente, salvo que concurran los requisitos de las letras a') y b'). -/
def art68TresAEnTAI (e : Entrega) : Bool :=
  e.ventaDistanciaIntracomunitaria && e.llegadaExpedicion.esTAI && !art68TresAExcepcion e

/-- [LIVA 68.Tres.b)] Las ventas a distancia intracomunitarias efectuadas por un empresario establecido
únicamente en el territorio de aplicación se entienden realizadas en él cuando este sea el lugar de
inicio de la expedición ([LIVA 68.Tres.b.a')]) y no se haya superado el límite del art. 73 ni se haya
ejercitado la opción ([LIVA 68.Tres.b.b')]). -/
def art68TresBEnTAI (e : Entrega) : Bool :=
  e.ventaDistanciaIntracomunitaria && e.proveedorSoloEnElTAI && e.inicioExpedicion.esTAI &&
    !e.superaUmbral && !e.opcionDestino

/-- [LIVA 68.Tres.c)] Las ventas a distancia de bienes importados de países o territorios terceros en
un Estado miembro distinto del de llegada se entienden realizadas en el territorio de aplicación
cuando este sea el lugar de llegada de la expedición o del transporte. -/
def art68TresCEnTAI (e : Entrega) : Bool :=
  e.ventaDistanciaDeBienesImportados && e.importacionEnEstadoDistintoDelDeLlegada &&
    e.llegadaExpedicion.esTAI

/-- [LIVA 68.Tres.d)] Las ventas a distancia de bienes importados de países o territorios terceros en
el Estado miembro de llegada se entienden realizadas en el territorio de aplicación cuando este sea el
lugar de llegada y el impuesto se declare por el régimen especial del Título IX, Capítulo XI, Sección
4.ª. -/
def art68TresDEnTAI (e : Entrega) : Bool :=
  e.ventaDistanciaDeBienesImportados && !e.importacionEnEstadoDistintoDelDeLlegada &&
    e.llegadaExpedicion.esTAI && e.regimenEspecialVentasDeImportados

/-- [LIVA 68.Tres] Las letras a) a d) del apartado tres, con la exclusión del párrafo final
([LIVA 68.Tres, párrafo final]): no se aplica a los bienes cuyas entregas hayan tributado por el régimen
especial de bienes usados, objetos de arte, antigüedades y objetos de colección en el Estado miembro de
inicio. -/
def art68TresEnTAI (e : Entrega) : Bool :=
  !e.regimenBienesUsadosEnElOrigen &&
    (art68TresAEnTAI e || art68TresBEnTAI e || art68TresCEnTAI e || art68TresDEnTAI e)

/-- Datos de una venta a distancia intracomunitaria con llegada al territorio de aplicación, proveedor
establecido solo en otro Estado miembro y límite ya superado (art. 68.Tres.a). -/
def ventaDistanciaConLlegadaAlTAIProveedorExtranjeroSuperado : Entrega := {
  ventaDistanciaIntracomunitaria := true
  llegadaExpedicion := .tai
  proveedorSoloEnOtroEstadoMiembro := true
  superaUmbral := true
}

/-- Datos de la entrega de gas o electricidad con uso o consumo efectivos en el territorio de
aplicación (art. 68.Seis.2.º). -/
def entregaConUsoEfectivoEnElTAI : Entrega := {
  gasElectricidadCalorFrio := true
  usoOConsumoEfectivoEnElTAI := true
}

/-- Datos de la entrega de gas o electricidad en la que el adquirente no consume la totalidad de los
bienes y tiene su sede en el territorio de aplicación (art. 68.Seis.2.º, párrafo 2.º). -/
def entregaConParteNoConsumida : Entrega := {
  gasElectricidadCalorFrio := true
  consumeLaTotalidad := false
  radicacionAdquirente := { sede := some .tai }
}

/-- Datos de una venta a distancia intracomunitaria con llegada al territorio de aplicación
(art. 68.Tres.a). -/
def ventaDistanciaConLlegadaAlTAI : Entrega := {
  ventaDistanciaIntracomunitaria := true
  llegadaExpedicion := .tai
  inicioExpedicion := .otroEstadoMiembroUE
}

/-- Datos de una venta a distancia intracomunitaria efectuada desde el territorio de aplicación por un
proveedor en él establecido (art. 68.Tres.b). -/
def ventaDistanciaDesdeElTAI : Entrega := {
  ventaDistanciaIntracomunitaria := true
  proveedorSoloEnElTAI := true
  inicioExpedicion := .tai
  llegadaExpedicion := .otroEstadoMiembroUE
}

/-- Datos de una venta a distancia de bienes importados en un Estado miembro distinto del de llegada,
con llegada al territorio de aplicación (art. 68.Tres.c). -/
def ventaDistanciaDeImportadosConLlegadaAlTAI : Entrega := {
  ventaDistanciaDeBienesImportados := true
  importacionEnEstadoDistintoDelDeLlegada := true
  llegadaExpedicion := .tai
}

example : art68TresAEnTAI ventaDistanciaConLlegadaAlTAI = true := by decide
example :
    art68TresAEnTAI { ventaDistanciaConLlegadaAlTAI with proveedorSoloEnOtroEstadoMiembro := true } =
      false := by decide
example : art68TresAEnTAI ventaDistanciaConLlegadaAlTAIProveedorExtranjeroSuperado = true :=
  by decide
example : art68TresBEnTAI ventaDistanciaDesdeElTAI = true := by decide
example : art68TresBEnTAI { ventaDistanciaDesdeElTAI with superaUmbral := true } = false := by decide
example : art68TresBEnTAI { ventaDistanciaDesdeElTAI with opcionDestino := true } = false := by decide
/-- Datos de una venta a distancia de bienes importados en el propio Estado miembro de llegada,
declarada por el régimen especial del Título IX, Capítulo XI, Sección 4.ª (art. 68.Tres.d). -/
def ventaDistanciaDeImportadosConRegimenEspecial : Entrega := {
  ventaDistanciaDeBienesImportados := true
  regimenEspecialVentasDeImportados := true
  llegadaExpedicion := .tai
}

example : art68TresCEnTAI ventaDistanciaDeImportadosConLlegadaAlTAI = true := by decide
example : art68TresDEnTAI ventaDistanciaDeImportadosConRegimenEspecial = true := by decide
example : art68TresDEnTAI { ventaDistanciaDeImportadosConRegimenEspecial with
    regimenEspecialVentasDeImportados := false } = false := by decide
example : art68TresEnTAI { ventaDistanciaDeImportadosConRegimenEspecial with
    regimenBienesUsadosEnElOrigen := true } = false := by decide

/-- [LIVA 68.Tres.b)] La venta a distancia desde el territorio de aplicación solo se entiende realizada
en él si el proveedor está establecido únicamente en él y no ha superado el límite ni ejercitado la
opción. -/
theorem art68TresB_limiteSuperado_noEnElTAI :
    art68TresBEnTAI { ventaDistanciaDesdeElTAI with superaUmbral := true } = false := by decide

/-- [LIVA 68.Tres.a)] Con el límite superado, la venta a distancia cuyo destino es el territorio de
aplicación se entiende realizada en él aunque el proveedor esté establecido solo en otro Estado
miembro. -/
theorem art68TresA_limiteSuperado_enElTAI :
    art68TresAEnTAI { ventaDistanciaConLlegadaAlTAI with
      proveedorSoloEnOtroEstadoMiembro := true, superaUmbral := true } = true := by decide

/-- [LIVA 68.Tres, párrafo final] El régimen especial de bienes usados del Estado miembro de inicio
excluye la aplicación del apartado tres. -/
theorem art68Tres_bienesUsadosNoAplica (e : Entrega)
    (h : e.regimenBienesUsadosEnElOrigen = true) : art68TresEnTAI e = false := by
  simp [art68TresEnTAI, h]

/-! ### Regla negativa e impuestos especiales (arts. 68.Cuatro y 68.Cinco) -/

/-- [LIVA 68.Cuatro] No se entienden realizadas en el territorio de aplicación las entregas cuya
expedición o transporte se inicie en él con destino a otro Estado miembro de llegada al cliente final,
cuando se trate de ventas a distancia intracomunitarias distintas de las de la letra b) del apartado
tres; y, en ningún caso, las de esa letra b) cuando los bienes sean objeto de impuestos especiales y los
destinatarios sean personas cuyas adquisiciones intracomunitarias no estén sujetas por el art. 14 o su
equivalente. -/
def art68CuatroExcluyeDelTAI (e : Entrega) : Bool :=
  e.ventaDistanciaIntracomunitaria && e.inicioExpedicion.esTAI &&
    e.llegadaExpedicion == .otroEstadoMiembroUE &&
    (!art68TresBEnTAI e || (e.impuestosEspeciales && e.destinatarioNoSujetoArt14))

example : art68CuatroExcluyeDelTAI { ventaDistanciaDesdeElTAI with superaUmbral := true } = true :=
  by decide
example : art68CuatroExcluyeDelTAI ventaDistanciaDesdeElTAI = false := by decide
example : art68CuatroExcluyeDelTAI {
    ventaDistanciaDesdeElTAI with
    impuestosEspeciales := true,
    destinatarioNoSujetoArt14 := true } = true := by decide
example :
    art68CuatroExcluyeDelTAI ({ ventaDistanciaIntracomunitaria := true, inicioExpedicion := .tai,
                                llegadaExpedicion := .paisTercero } : Entrega) = false := by decide

/-- [LIVA 68.Cuatro] Una venta a distancia desde el territorio de aplicación a otro Estado miembro no
se entiende realizada en el territorio de aplicación: la mercancía sale del país con destino a otro
Estado miembro y se grava en destino. -/
theorem art68Cuatro_ventaDesdeElTAIHaciaOtroEstadoMiembro :
    art68CuatroExcluyeDelTAI { ventaDistanciaDesdeElTAI with superaUmbral := true } = true :=
  by decide

/-- [LIVA 68.Cuatro] La exportación a un país tercero no queda excluida por el apartado cuatro, que
solo alcanza a las entregas con destino a otro Estado miembro. -/
theorem art68Cuatro_exportacionNoExcluida :
    art68CuatroExcluyeDelTAI ({
        ventaDistanciaIntracomunitaria := true,
        inicioExpedicion := .tai,
        llegadaExpedicion := .paisTercero } : Entrega) = false := by decide

/-- [LIVA 68.Cinco] Las entregas de bienes que sean objeto de impuestos especiales efectuadas en las
condiciones del apartado tres, letra a), se entienden en todo caso realizadas en el territorio de
aplicación cuando el lugar de llegada se encuentre en él y los destinatarios sean personas cuyas
adquisiciones intracomunitarias no estén sujetas por el art. 14. -/
def art68CincoEnTAI (e : Entrega) : Bool :=
  e.impuestosEspeciales && e.destinatarioNoSujetoArt14 && e.ventaDistanciaIntracomunitaria &&
    e.llegadaExpedicion.esTAI

/-- Datos de una entrega de bienes objeto de impuestos especiales con llegada al territorio de
aplicación y destinatario no sujeto por el art. 14 (art. 68.Cinco). -/
def entregaDeImpuestosEspeciales : Entrega := {
  impuestosEspeciales := true
  destinatarioNoSujetoArt14 := true
  ventaDistanciaIntracomunitaria := true
  llegadaExpedicion := .tai
}

example : art68CincoEnTAI entregaDeImpuestosEspeciales = true := by decide
example : art68CincoEnTAI { entregaDeImpuestosEspeciales with
    destinatarioNoSujetoArt14 := false } = false := by decide
example : art68CincoEnTAI { entregaDeImpuestosEspeciales with
    llegadaExpedicion := .otroEstadoMiembroUE } = false := by decide

/-- [LIVA 68.Cinco] El apartado cinco se aplica «en todo caso»: aunque el proveedor esté establecido
solo en otro Estado miembro y no haya superado el límite, la entrega de bienes objeto de impuestos
especiales a un destinatario no sujeto por el art. 14 se entiende realizada en el territorio de
aplicación si la llegada está en él. -/
theorem art68Cinco_enTodoCasoSobreLaLetraA :
    art68CincoEnTAI { entregaDeImpuestosEspeciales with
      proveedorSoloEnOtroEstadoMiembro := true } = true := by decide

/-- [LIVA 68.Cinco] El importe de las entregas del apartado cinco no se computa para determinar el
límite del art. 73. -/
def importeComputableParaElLimite (importe : Centimos) (e : Entrega) : Centimos :=
  if art68CincoEnTAI e then 0 else importe

theorem importeComputableParaElLimite_cinco :
    importeComputableParaElLimite (euros 5000) entregaDeImpuestosEspeciales = 0 := by decide

theorem importeComputableParaElLimite_otros :
    importeComputableParaElLimite (euros 5000) ventaDistanciaConLlegadaAlTAI = euros 5000 := by decide

/-! ### Gas, electricidad, calor y frío (art. 68.Seis) -/

/-- [LIVA 68.Seis] Las entregas de gas a través de una red de gas natural situada en el territorio de
la Comunidad o de cualquier red conectada a ella, las de electricidad y las de calor o frío a través de
las redes de calefacción o refrigeración se entienden efectuadas en el territorio de aplicación:
1.º las efectuadas a un empresario o profesional revendedor cuando tenga en él la sede, un
establecimiento permanente o, en su defecto, su domicilio, siempre que las entregas tengan por
destinatarios a esa sede, establecimiento o domicilio; 2.º cualesquiera otras cuando el adquirente
efectúe allí el uso o consumo efectivos, presumido cuando en él se encuentre el contador, y, para la
parte no consumida [LIVA 68.Seis.2, párrafo 2.º], cuando tenga allí la sede, el establecimiento o el
domicilio y la entrega se destinara a ellos. -/
def art68SeisEnTAI (e : Entrega) : Bool :=
  e.gasElectricidadCalorFrio &&
    (if e.adquirenteRevendedor then
       e.radicacionAdquirente.radicaEn .tai && e.destinadaALaRadicacion
     else
       e.usoOConsumoEfectivoEnElTAI ||
         (!e.consumeLaTotalidad && e.radicacionAdquirente.radicaEn .tai &&
           e.destinadaALaRadicacion))

/-- Datos de la entrega de electricidad a un revendedor con sede en el territorio de aplicación
(art. 68.Seis.1.º). -/
def entregaARevendedorConSedeEnElTAI : Entrega := {
  gasElectricidadCalorFrio := true
  adquirenteRevendedor := true
  radicacionAdquirente := { sede := some .tai }
}

example : art68SeisEnTAI entregaARevendedorConSedeEnElTAI = true := by decide
example : art68SeisEnTAI {
    entregaARevendedorConSedeEnElTAI with
    radicacionAdquirente := { sede := some .otroEstadoMiembroUE } } = false := by decide
example : art68SeisEnTAI entregaConUsoEfectivoEnElTAI = true := by decide
example : art68SeisEnTAI ({ gasElectricidadCalorFrio := true } : Entrega) = false := by decide
example : art68SeisEnTAI entregaConParteNoConsumida = true := by decide
example : art68SeisEnTAI { usoOConsumoEfectivoEnElTAI := true } = false := by decide

/-- [LIVA 68.Seis.1] Al revendedor se le entiende realizada la entrega donde tiene la sede, aunque no
consuma el gas o la electricidad en el territorio de aplicación. -/
theorem art68Seis_revendedorConSedeEnElTAI :
    art68SeisEnTAI entregaARevendedorConSedeEnElTAI = true := by decide

/-- [LIVA 68.Seis.2] El consumo de la parte no consumida se localiza donde el adquirente tiene la sede
solo si la entrega se destinaba a ella; si no, no hay uso ni consumo en el territorio de aplicación. -/
theorem art68Seis_noConsumidoSinDestinoALaRadicacion :
    art68SeisEnTAI ({
        gasElectricidadCalorFrio := true,
        consumeLaTotalidad := false,
        destinadaALaRadicacion := false,
        radicacionAdquirente := { sede := some .tai } } : Entrega) = false :=
  by decide

/-! ### Lugar de realización de la entrega de bienes -/

/-- [LIVA 68.Tres] [LIVA 68.Cuatro] [LIVA 73.Uno] Cuando la venta a distancia no se entiende realizada
en el territorio de aplicación, el territorio en que se entiende realizada: el de llegada de la
expedición o del transporte, si el proveedor está establecido únicamente en el territorio de
aplicación, porque la venta deja de tributar en origen al superarse el límite o al ejercitarse la opción
y se grava en destino; y, en los demás casos, fuera del territorio de aplicación, sin fijar territorio,
porque el punto de conexión es el establecimiento del proveedor en otro Estado miembro, que la operación
no localiza y que el módulo no presume. -/
def territorioVentaDistanciaFueraDelTAI (e : Entrega) : LugarRealizacion :=
  if e.proveedorSoloEnElTAI && !e.llegadaExpedicion.esTAI then
    LugarRealizacion.en e.llegadaExpedicion
  else LugarRealizacion.fueraDelTerritorio

example : (territorioVentaDistanciaFueraDelTAI ventaDistanciaDesdeElTAI).territorio =
  some .otroEstadoMiembroUE := by decide
example : (territorioVentaDistanciaFueraDelTAI {
    ventaDistanciaIntracomunitaria := true,
    proveedorSoloEnOtroEstadoMiembro := true,
    llegadaExpedicion := .tai }).enElTAI = false := by decide
example : (territorioVentaDistanciaFueraDelTAI {
    ventaDistanciaIntracomunitaria := true,
    proveedorSoloEnElTAI := true,
    llegadaExpedicion := .tai }).enElTAI = false := by decide

/-- [LIVA 68.Seis] Cuando la entrega de gas, electricidad, calor o frío no se entiende realizada en el
territorio de aplicación, el territorio de la sede, del establecimiento permanente o del domicilio del
adquirente: el apartado seis conecta la entrega con la radicación del adquirente y con el lugar del uso
o consumo efectivos, no con la llegada de la expedición. Si el adquirente no tiene radicación conocida o
la tiene en el propio territorio de aplicación —supuesto en que la regla falla por otra causa, como el
consumo fuera de él—, el módulo no presume el territorio y sitúa la entrega fuera. -/
def territorioDelAdquirenteFueraDelTAI (s : Sujeto) : LugarRealizacion :=
  match s.lugares with
  | t :: _ => if t.esTAI then LugarRealizacion.fueraDelTerritorio else LugarRealizacion.en t
  | [] => LugarRealizacion.fueraDelTerritorio

example : (territorioDelAdquirenteFueraDelTAI { sede := some .otroEstadoMiembroUE }).territorio =
  some .otroEstadoMiembroUE := by decide
example : (territorioDelAdquirenteFueraDelTAI { sede := some .tai }).enElTAI = false := by decide
example : (territorioDelAdquirenteFueraDelTAI {}).enElTAI = false := by decide

/-- [LIVA 68.Dos.3] [LIVA 68.Dos.1] [LIVA 68.Uno] Lugar de realización de la entrega que no cae en la
regla que le es propia: si el bien es inmueble, donde radica ([LIVA 68.Dos.3]); si es objeto de expedición
o transporte, donde este se inicia ([LIVA 68.Dos.1.A]); y, en los demás casos, donde los bienes se ponen a
disposición del adquirente ([LIVA 68.Uno]). -/
def lugarEntregaGeneral (e : Entrega) (c : Criterios := {}) : LugarRealizacion :=
  if e.esInmueble then
    if art68DosTresEnTAI e then LugarRealizacion.en .tai
    else LugarRealizacion.en e.ubicacionInmueble
  else if e.objetoExpedicion then
    if art68DosUnoAEnTAI e c then LugarRealizacion.en .tai
    else LugarRealizacion.en e.inicioExpedicion
  else LugarRealizacion.en e.puestaADisposicion

/-- [LIVA 68] Lugar de realización de una entrega de bienes, aplicando las reglas del artículo en el
orden en que el precepto las especializa: gas, electricidad, calor y frío ([LIVA 68.Seis]); ventas a
distancia ([LIVA 68.Cuatro], [LIVA 68.Tres] y [LIVA 68.Cinco]); instalación o montaje ([LIVA 68.Dos.2]);
inmuebles ([LIVA 68.Dos.3]); entregas a bordo ([LIVA 68.Dos.4]); y, en último término, las reglas
generales de la expedición ([LIVA 68.Dos.1]) y de la puesta a disposición ([LIVA 68.Uno]). Cuando una
regla especial se ha evaluado y no se cumple, la entrega no se sitúa en el territorio de llegada de la
expedición ni en el lugar de la instalación: pasa a la regla general que corresponda o queda fuera del
territorio de aplicación, de modo que el resultado nunca afirma que la entrega se entiende realizada en
el territorio de aplicación por el solo hecho de que la expedición llegue a él. -/
def lugarEntrega (e : Entrega) (c : Criterios := {}) : LugarRealizacion :=
  if e.gasElectricidadCalorFrio then
    if art68SeisEnTAI e then LugarRealizacion.enElTerritorio
    else territorioDelAdquirenteFueraDelTAI e.radicacionAdquirente
  else if e.ventaDistanciaIntracomunitaria || e.ventaDistanciaDeBienesImportados then
    if art68CuatroExcluyeDelTAI e then LugarRealizacion.en e.llegadaExpedicion
    else if art68TresEnTAI e || art68CincoEnTAI e then LugarRealizacion.en .tai
    else territorioVentaDistanciaFueraDelTAI e
  else if e.objetoInstalacion then
    if art68DosDosEnTAI e then LugarRealizacion.en .tai
    else lugarEntregaGeneral e c
  else if e.esInmueble then
    if art68DosTresEnTAI e then LugarRealizacion.en .tai
    else LugarRealizacion.en e.ubicacionInmueble
  else if e.aBordo then
    if art68DosCuatroEnTAI e then LugarRealizacion.en .tai
    else LugarRealizacion.en e.puestaADisposicion
  else lugarEntregaGeneral e c

example : (lugarEntrega {}).territorio = some .tai := by decide
example : (lugarEntrega { puestaADisposicion := .paisTercero }).territorio = some .paisTercero :=
  by decide
example : (lugarEntrega entregaExpedidaDesdeOtroEstadoMiembro).territorio =
  some .otroEstadoMiembroUE := by decide
example : (lugarEntrega { esInmueble := true, ubicacionInmueble := .canarias }).territorio =
  some .canarias := by decide
example : (lugarEntrega {
    esInmueble := true,
    puestaADisposicion := .tai,
    ubicacionInmueble := .canarias }).enElTAI = false := by decide
example : (lugarEntrega ventaDistanciaConLlegadaAlTAI).territorio = some .tai := by decide
example : (lugarEntrega { ventaDistanciaDesdeElTAI with superaUmbral := true }).territorio =
  some .otroEstadoMiembroUE := by decide
example : (lugarEntrega {
    objetoInstalacion := true,
    instalacionInmoviliza := true }).territorio = some .tai := by decide
example : (lugarEntrega {
    objetoInstalacion := true,
    instalacionInmoviliza := false,
    lugarInstalacion := .tai,
    puestaADisposicion := .otroEstadoMiembroUE }).territorio =
  some .otroEstadoMiembroUE := by decide
example : (lugarEntrega {
    objetoInstalacion := true,
    instalacionInmoviliza := false,
    lugarInstalacion := .otroEstadoMiembroUE }).territorio = some .tai := by decide
example : (lugarEntrega entregaARevendedorConSedeEnElTAI).enElTAI = true := by decide
example : (lugarEntrega {
    gasElectricidadCalorFrio := true,
    llegadaExpedicion := .tai }).enElTAI = false := by decide
example : (lugarEntrega {
    ventaDistanciaIntracomunitaria := true,
    proveedorSoloEnOtroEstadoMiembro := true,
    llegadaExpedicion := .tai }).enElTAI = false := by decide
example : (lugarEntrega {
    ventaDistanciaIntracomunitaria := true,
    proveedorSoloEnOtroEstadoMiembro := true,
    inicioExpedicion := .otroEstadoMiembroUE,
    llegadaExpedicion := .tai }).territorio = none := by decide
example : (lugarEntrega { ventaDistanciaDesdeElTAI with
    impuestosEspeciales := true, destinatarioNoSujetoArt14 := true }).enElTAI = false := by decide

/-- [LIVA 68.Uno] La entrega sin expedición, sin instalación, que no es inmueble, no se efectúa a bordo
y no es venta a distancia se entiende realizada en el lugar de la puesta a disposición. -/
theorem lugarEntrega_puestaADisposicion (e : Entrega) (c : Criterios)
    (hg : e.gasElectricidadCalorFrio = false)
    (hd : e.ventaDistanciaIntracomunitaria = false)
    (hdi : e.ventaDistanciaDeBienesImportados = false)
    (hi : e.objetoInstalacion = false) (him : e.esInmueble = false) (hab : e.aBordo = false)
    (he : e.objetoExpedicion = false) :
    lugarEntrega e c = LugarRealizacion.en e.puestaADisposicion := by
  simp [lugarEntrega, lugarEntregaGeneral, hg, hd, hdi, hi, him, hab, he]

/-- [LIVA 68.Uno] En la regla general, la entrega se entiende realizada en el territorio de aplicación
si y solo si lo está el lugar de la puesta a disposición. -/
theorem lugarEntrega_enElTAI_iff (e : Entrega) (c : Criterios)
    (hg : e.gasElectricidadCalorFrio = false)
    (hd : e.ventaDistanciaIntracomunitaria = false)
    (hdi : e.ventaDistanciaDeBienesImportados = false)
    (hi : e.objetoInstalacion = false) (him : e.esInmueble = false) (hab : e.aBordo = false)
    (he : e.objetoExpedicion = false) :
    (lugarEntrega e c).enElTAI = e.puestaADisposicion.esTAI := by
  simp [lugarEntrega, lugarEntregaGeneral, hg, hd, hdi, hi, him, hab, he,
    LugarRealizacion.en_esTAI]

/-- [LIVA 68.Dos.3] La entrega de un inmueble sito en el territorio de aplicación se entiende realizada
en él aunque los bienes se pongan a disposición en otro territorio. -/
theorem lugarEntrega_inmuebleEnElTAI :
    (lugarEntrega {
        esInmueble := true,
        ubicacionInmueble := .tai,
        puestaADisposicion := .otroEstadoMiembroUE }).enElTAI = true := by decide

/-- [LIVA 68.Tres.b] Una venta a distancia desde el territorio de aplicación a otro Estado miembro en
la que el proveedor está establecido únicamente en él y no ha superado el límite se entiende realizada
en el territorio de aplicación. -/
theorem lugarEntrega_ventaDistanciaLetraB : (lugarEntrega ventaDistanciaDesdeElTAI).enElTAI = true :=
  by decide

/-- [LIVA 68.Tres.a)] [LIVA 73.Uno] Superado el límite, la misma venta a distancia deja de entenderse
realizada en el territorio de aplicación y pasa a gravarse en el Estado de llegada. -/
theorem lugarEntrega_ventaDistanciaSuperadoElLimite :
    (lugarEntrega { ventaDistanciaDesdeElTAI with superaUmbral := true }).territorio =
      some .otroEstadoMiembroUE := by decide

/-- [LIVA 68.Seis] La entrega de electricidad a un revendedor con sede en el territorio de aplicación
se entiende realizada en él. -/
theorem lugarEntrega_electricidadARevendedor :
    (lugarEntrega entregaARevendedorConSedeEnElTAI).enElTAI = true := by decide

/-- [LIVA 68.Seis] La entrega de gas, electricidad, calor o frío que no se entiende realizada en el
territorio de aplicación no se sitúa en él por el hecho de que la expedición llegue a su territorio: el
apartado seis atiende a la radicación del adquirente y al lugar del uso o consumo efectivos. -/
theorem lugarEntrega_gasSinUsoEnElTAI :
    (lugarEntrega { gasElectricidadCalorFrio := true, llegadaExpedicion := .tai }).enElTAI = false :=
  by decide

/-- [LIVA 68.Seis.1.º] La entrega de gas a un revendedor con sede en otro Estado miembro se entiende
realizada allí, no en el territorio de llegada de la expedición. -/
theorem lugarEntrega_gasARevendedorConSedeFuera :
    (lugarEntrega {
        entregaARevendedorConSedeEnElTAI with
        radicacionAdquirente := { sede := some .otroEstadoMiembroUE } }).territorio =
      some .otroEstadoMiembroUE := by decide

/-- [LIVA 68.Tres.a)] [LIVA 68.Cuatro] La venta a distancia intracomunitaria cuyo proveedor está
establecido únicamente en otro Estado miembro y que no ha superado el límite no se entiende realizada en
el territorio de aplicación, aunque la expedición llegue a él: la letra a') del apartado tres la excluye
y el apartado cuatro no la reintroduce. -/
theorem lugarEntrega_ventaDistanciaConProveedorExtranjero :
    (lugarEntrega {
        ventaDistanciaIntracomunitaria := true,
        proveedorSoloEnOtroEstadoMiembro := true,
        llegadaExpedicion := .tai }).enElTAI = false := by decide

/-- [LIVA 68.Cuatro] La regla negativa opera en el lugar de realización de la entrega: la venta a
distancia iniciada en el territorio de aplicación con destino a otro Estado miembro que no sea la de la
letra b) del apartado tres no se entiende realizada en el territorio de aplicación. -/
theorem lugarEntrega_cuatro_excluyeLaVentaDesdeElTAI :
    (lugarEntrega { ventaDistanciaDesdeElTAI with superaUmbral := true }).enElTAI = false := by decide

/-- [LIVA 68.Cuatro] «En ningún caso»: la venta a distancia de la letra b) del apartado tres cuyos bienes
son objeto de impuestos especiales y cuyos destinatarios no están sujetos por el art. 14 no se entiende
realizada en el territorio de aplicación, aunque la letra b) concurra. -/
theorem lugarEntrega_cuatro_ventaLetraBConImpuestosEspeciales :
    (lugarEntrega { ventaDistanciaDesdeElTAI with
        impuestosEspeciales := true, destinatarioNoSujetoArt14 := true }).enElTAI = false := by decide

/-- [LIVA 68.Dos.2] La instalación o el montaje que no implica la inmovilización de los bienes no atrae la
entrega al territorio de aplicación: la regla general la sitúa donde los bienes se ponen a disposición,
aunque la instalación se ultime en el territorio de aplicación. -/
theorem lugarEntrega_instalacionSinInmovilizacion :
    (lugarEntrega {
        objetoInstalacion := true,
        instalacionInmoviliza := false,
        lugarInstalacion := .tai,
        puestaADisposicion := .otroEstadoMiembroUE }).territorio =
      some .otroEstadoMiembroUE := by decide

/-- [LIVA 68.Dos.1.A] Si la instalación ultimada fuera del territorio de aplicación no implica la
inmovilización de los bienes, la entrega se rige por la regla general de la expedición y se entiende
realizada en el territorio de aplicación porque la expedición se inicia en él. -/
theorem lugarEntrega_instalacionFueraConExpedicionDesdeElTAI :
    (lugarEntrega {
        objetoInstalacion := true,
        instalacionInmoviliza := false,
        lugarInstalacion := .otroEstadoMiembroUE,
        objetoExpedicion := true }).enElTAI = true := by decide

/-! ## Artículo 69. Lugar de realización de las prestaciones de servicios. Reglas generales -/

/-- [LIVA 69.Dos] Servicios enumerados en las letras a) a l) del art. 69.Dos, cuya realización se
excluye del territorio de aplicación cuando el destinatario no sea empresario y esté establecido fuera
de la Comunidad. -/
inductive ServicioArt69Dos where
  /-- [LIVA 69.Dos.a)] Cesiones y concesiones de derechos de autor, patentes, licencias, marcas de
    fábrica o comerciales y los demás derechos de propiedad intelectual o industrial y derechos
    similares. -/
  | derechosDeAutorYPropiedadIndustrial
  /-- [LIVA 69.Dos.b)] Cesión o concesión de fondos de comercio, de exclusivas de compra o venta o del
    derecho a ejercer una actividad profesional. -/
  | fondosDeComercioYExclusivas
  /-- [LIVA 69.Dos.c)] Servicios de publicidad. -/
  | publicidad
  /-- [LIVA 69.Dos.d)] Asesoramiento, auditoría, ingeniería, gabinete de estudios, abogacía,
    consultores, expertos contables o fiscales y otros similares, con excepción de los del art.
    70.Uno.1.º. -/
  | asesoramientoYConsultoria
  /-- [LIVA 69.Dos.e)] Tratamiento de datos y suministro de informaciones, incluidos los
    procedimientos y experiencias de carácter comercial. -/
  | tratamientoDeDatosYSuministroDeInformaciones
  /-- [LIVA 69.Dos.f)] Traducción, corrección o composición de textos y servicios prestados por
    intérpretes. -/
  | traduccionCorreccionOComposicion
  /-- [LIVA 69.Dos.g)] Seguro, reaseguro y capitalización y servicios financieros del art. 20.Uno.16.º
    y 18.º, incluidos los no exentos, salvo el alquiler de cajas de seguridad. -/
  | seguroReaseguroCapitalizacionYFinancieros
  /-- [LIVA 69.Dos.h)] Cesión de personal. -/
  | cesionDePersonal
  /-- [LIVA 69.Dos.i)] Doblaje de películas. -/
  | doblajeDePeliculas
  /-- [LIVA 69.Dos.j)] Arrendamiento de bienes muebles corporales, salvo los que tengan por objeto
    medios de transporte o contenedores. -/
  | arrendamientoDeBienesMuebles
  /-- [LIVA 69.Dos.k)] Provisión de acceso a las redes de gas natural, electricidad, calefacción o
    refrigeración y transporte o distribución por dichas redes, así como los servicios directamente
    relacionados. -/
  | accesoYTransportePorRedesDeEnergia
  /-- [LIVA 69.Dos.l)] Obligaciones de no prestar, total o parcialmente, cualquiera de los servicios
    del apartado. -/
  | obligacionesDeNoPrestar
  deriving Repr, DecidableEq

/-- [LIVA 69.Dos.d)] [LIVA 69.Dos.j)] Excepciones internas de las letras d) y j): el asesoramiento
excluye los servicios comprendidos en el art. 70.Uno.1.º y el arrendamiento de bienes muebles excluye
los que tengan por objeto medios de transporte y contenedores. -/
def ServicioArt69Dos.excepcionInterna (s : ServicioArt69Dos) (esDelArt70Uno1 : Bool)
    (esMedioDeTransporteOContenedor : Bool) : Bool :=
  match s with
  | .asesoramientoYConsultoria => esDelArt70Uno1
  | .arrendamientoDeBienesMuebles => esMedioDeTransporteOContenedor
  | _ => false

/-- [LIVA 69.Dos] ¿Queda el servicio fuera del territorio de aplicación por la excepción del apartado
dos? Se exige que el destinatario no sea empresario ni profesional actuando como tal, que esté
establecido o tenga su domicilio o residencia habitual fuera de la Comunidad y que no lo esté en las
Islas Canarias, Ceuta o Melilla. -/
def art69DosExcluye (servicio : ServicioArt69Dos) (destinatario : CondicionDestinatario)
    (radicacion : Sujeto) (esDelArt70Uno1 esMedioDeTransporteOContenedor : Bool) : Bool :=
  destinatario == .particular && radicacion.fueraDeLaComunidad &&
    !radicacion.enCanariasCeutaOMelilla &&
    !servicio.excepcionInterna esDelArt70Uno1 esMedioDeTransporteOContenedor

example : art69DosExcluye .publicidad .particular ({ sede := some .paisTercero } : Sujeto) false false = true :=
  by decide
example : art69DosExcluye .publicidad .empresario ({ sede := some .paisTercero } : Sujeto) false false = false :=
  by decide
example : art69DosExcluye .publicidad .particular ({ sede := some .tai } : Sujeto) false false = false := by decide
example : art69DosExcluye .publicidad .particular ({ sede := some .canarias } : Sujeto) false false = false :=
  by decide
example : art69DosExcluye .asesoramientoYConsultoria .particular ({ sede := some .paisTercero } : Sujeto) true false =
  false := by decide
example : art69DosExcluye .arrendamientoDeBienesMuebles .particular ({ sede := some .paisTercero } : Sujeto) false true =
  false := by decide

/-- [LIVA 69.Dos] Los servicios de publicidad a un particular establecido en un país tercero no se
entienden realizados en el territorio de aplicación. -/
theorem art69Dos_publicidadAParticularExtracomunitario :
    art69DosExcluye .publicidad .particular ({ sede := some .paisTercero } : Sujeto) false false = true := by decide

/-- [LIVA 69.Dos] La salvedad de Canarias: el mismo servicio de publicidad a un particular establecido
en Canarias sí se entiende realizado en el territorio de aplicación. -/
theorem art69Dos_salvedadDeCanarias :
    art69DosExcluye .publicidad .particular ({ sede := some .canarias } : Sujeto) false false = false := by decide

/-- [LIVA 69.Dos.d)] El asesoramiento sobre un inmueble sito en el territorio de aplicación no queda
comprendido en la excepción de la letra d). -/
theorem art69Dos_asesoramientoSobreInmuebleNoExceptuado :
    art69DosExcluye .asesoramientoYConsultoria .particular ({ sede := some .paisTercero } : Sujeto) true false =
      false := by decide

/-- [LIVA 69.Dos.j)] El arrendamiento de un medio de transporte no queda comprendido en la excepción de
la letra j). -/
theorem art69Dos_arrendamientoDeMedioDeTransporteNoExceptuado :
    art69DosExcluye .arrendamientoDeBienesMuebles .particular ({ sede := some .paisTercero } : Sujeto) false true =
      false := by decide

/-! ### Definiciones del art. 69.Tres -/

/-- [LIVA 69.Tres.3] Servicio de telecomunicación: el que tiene por objeto la transmisión, emisión y
recepción de señales, textos, imágenes y sonidos o información de cualquier naturaleza, por hilo,
radio, medios ópticos u otros medios electromagnéticos, incluidas la cesión o concesión de un derecho
al uso de medios para tal transmisión, emisión o recepción y la provisión de acceso a redes
informáticas. -/
structure ServicioDeTelecomunicacion where
  /-- Transmite, emite o recibe señales, textos, imágenes, sonidos o información. -/
  transmiteSenialesTextosImagenesOSonidos : Bool := false
  /-- La transmisión se efectúa por hilo, radio, medios ópticos u otros medios electromagnéticos. -/
  porMediosElectromagneticos : Bool := false
  /-- Consiste en la cesión o concesión de un derecho al uso de medios para la transmisión. -/
  cesionDeDerechoAlUsoDeMedios : Bool := false
  /-- Consiste en la provisión de acceso a redes informáticas. -/
  provisionDeAccesoARedesInformaticas : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 69.Tres.3] ¿Es el servicio un servicio de telecomunicación? -/
def ServicioDeTelecomunicacion.esTelecomunicacion (s : ServicioDeTelecomunicacion) : Bool :=
  (s.transmiteSenialesTextosImagenesOSonidos && s.porMediosElectromagneticos) ||
    s.cesionDeDerechoAlUsoDeMedios || s.provisionDeAccesoARedesInformaticas

example : ({
    transmiteSenialesTextosImagenesOSonidos := true,
    porMediosElectromagneticos := true } : ServicioDeTelecomunicacion).esTelecomunicacion = true := by decide
example : ({ transmiteSenialesTextosImagenesOSonidos := true } : ServicioDeTelecomunicacion).esTelecomunicacion = false := by decide
example : ({ provisionDeAccesoARedesInformaticas := true } : ServicioDeTelecomunicacion).esTelecomunicacion = true := by decide

/-- [LIVA 69.Tres.4] Servicios prestados por vía electrónica enumerados en las letras a) a f) del
art. 69.Tres.4.º: los que consisten en la transmisión enviada inicialmente y recibida en destino por
medio de equipos de procesamiento, incluida la compresión numérica y el almacenamiento de datos, y
enteramente transmitida, transportada y recibida por cable, radio, sistema óptico u otros medios
electrónicos. -/
inductive ServicioElectronico where
  /-- [LIVA 69.Tres.4.a)] Suministro y alojamiento de sitios informáticos. -/
  | suministroYAlojamientoDeSitiosInformaticos
  /-- [LIVA 69.Tres.4.b)] Mantenimiento a distancia de programas y de equipos. -/
  | mantenimientoADistanciaDeProgramasYEquipos
  /-- [LIVA 69.Tres.4.c)] Suministro de programas y su actualización. -/
  | suministroDeProgramasYSuActualizacion
  /-- [LIVA 69.Tres.4.d)] Suministro de imágenes, texto, información y puesta a disposición de bases
    de datos. -/
  | suministroDeImagenesTextoInformacionYBasesDeDatos
  /-- [LIVA 69.Tres.4.e)] Suministro de música, películas, juegos, incluidos los de azar o de dinero,
    y de emisiones y manifestaciones políticas, culturales, artísticas, deportivas, científicas o de
    ocio. -/
  | suministroDeMusicaPeliculasJuegosYEmisiones
  /-- [LIVA 69.Tres.4.f)] Suministro de enseñanza a distancia. -/
  | suministroDeEnsenanzaADistancia
  /-- Otros servicios prestados por vía electrónica no enumerados («entre otros»). -/
  | otroPrestadoPorViaElectronica
  deriving Repr, DecidableEq

/-- [LIVA 69.Tres.4] ¿Es el servicio prestado por vía electrónica? Los enumerados en las letras a) a f)
lo son; los demás, solo si se prestan enteramente por medios electrónicos. El hecho de que prestador y
destinatario se comuniquen por correo electrónico no implica por sí mismo que el servicio sea
electrónico, de modo que la mera comunicación por esa vía no basta. -/
def ServicioElectronico.esServicioElectronico (s : ServicioElectronico)
    (prestadoPorViaElectronica : Bool) : Bool :=
  match s with
  | .otroPrestadoPorViaElectronica => prestadoPorViaElectronica
  | _ => true

example : ServicioElectronico.suministroDeEnsenanzaADistancia.esServicioElectronico false = true :=
  by decide
example : ServicioElectronico.otroPrestadoPorViaElectronica.esServicioElectronico false = false :=
  by decide
example : ServicioElectronico.otroPrestadoPorViaElectronica.esServicioElectronico true = true :=
  by decide

/-- [LIVA 69.Tres.4, párrafo final] La mera comunicación por correo electrónico entre prestador y
destinatario no basta para calificar el servicio como prestado por vía electrónica. -/
theorem correoElectronicoNoBastaParaSerServicioElectronico :
    ServicioElectronico.otroPrestadoPorViaElectronica.esServicioElectronico false = false := by decide

/-- [LIVA 69.Tres.5] Servicios de radiodifusión y televisión: los consistentes en el suministro de
contenidos de audio y audiovisuales, tales como los programas de radio o de televisión suministrados al
público a través de las redes de comunicaciones por un prestador de servicios de comunicación que actúe
bajo su propia responsabilidad editorial, para ser escuchados o vistos simultáneamente siguiendo un
horario de programación. -/
structure ServicioDeRadiodifusion where
  /-- Suministra contenidos de audio y audiovisuales. -/
  suministraContenidosDeAudioYAudiovisuales : Bool := false
  /-- Se suministra al público a través de redes de comunicaciones. -/
  alPublicoPorRedesDeComunicaciones : Bool := false
  /-- El prestador actúa bajo su propia responsabilidad editorial. -/
  bajoResponsabilidadEditorial : Bool := false
  /-- Se suministra para ser escuchado o visto simultáneamente siguiendo un horario de programación. -/
  simultaneoSegunHorarioDeProgramacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 69.Tres.5] ¿Es el servicio de radiodifusión o televisión? Se exigen los cuatro elementos de
la definición. -/
def ServicioDeRadiodifusion.esRadiodifusion (s : ServicioDeRadiodifusion) : Bool :=
  s.suministraContenidosDeAudioYAudiovisuales && s.alPublicoPorRedesDeComunicaciones &&
    s.bajoResponsabilidadEditorial && s.simultaneoSegunHorarioDeProgramacion

/-- Datos completos de un servicio de radiodifusión del art. 69.Tres.5.º. -/
def radiodifusionCompleta : ServicioDeRadiodifusion := {
  suministraContenidosDeAudioYAudiovisuales := true
  alPublicoPorRedesDeComunicaciones := true
  bajoResponsabilidadEditorial := true
  simultaneoSegunHorarioDeProgramacion := true
}

example : radiodifusionCompleta.esRadiodifusion = true := by decide
example : ({
    suministraContenidosDeAudioYAudiovisuales := true,
    alPublicoPorRedesDeComunicaciones := true,
    bajoResponsabilidadEditorial := true } : ServicioDeRadiodifusion).esRadiodifusion = false := by decide

/-- [LIVA 69.Tres.5] Sin responsabilidad editorial no hay servicio de radiodifusión: la definición la
exige junto con la difusión al público por redes. -/
theorem radiodifusionSinResponsabilidadEditorial :
    ({
        suministraContenidosDeAudioYAudiovisuales := true,
        alPublicoPorRedesDeComunicaciones := true,
        simultaneoSegunHorarioDeProgramacion := true } : ServicioDeRadiodifusion).esRadiodifusion = false := by decide

/-! ### Reglas generales del art. 69.Uno y estructura de una prestación -/

/-- [LIVA 69] [LIVA 70] Clase de servicio a efectos de las reglas especiales del art. 70.Uno. -/
inductive ClaseServicio where
  /-- Servicio no comprendido en las reglas especiales del art. 70.Uno. -/
  | general
  /-- Servicio relacionado con bienes inmuebles (art. 70.Uno.1.º). -/
  | relacionadoConBienesInmuebles
  /-- Transporte de pasajeros (art. 70.Uno.2.º.a). -/
  | transporteDePasajeros
  /-- Transporte de bienes (art. 70.Uno.2.º.b). -/
  | transporteDeBienes
  /-- Acceso a manifestaciones culturales, artísticas, deportivas, científicas, educativas, recreativas
  o similares (art. 70.Uno.3.º). -/
  | accesoAManifestaciones
  /-- Servicios por vía electrónica, de telecomunicaciones y de radiodifusión y televisión
  (arts. 70.Uno.4.º y 70.Uno.8.º). -/
  | electronicoTelecomunicacionYRadiodifusion
  /-- Restauración y catering (art. 70.Uno.5.º). -/
  | restauracionYCatering
  /-- Mediación en nombre y por cuenta ajena (art. 70.Uno.6.º). -/
  | mediacion
  /-- Servicios accesorios a los transportes (art. 70.Uno.7.º.a). -/
  | accesorioDeTransporte
  /-- Trabajos y ejecuciones de obra sobre bienes muebles corporales e informes periciales
  (art. 70.Uno.7.º.b). -/
  | trabajoSobreBienesMuebles
  /-- Servicios relacionados con manifestaciones y de organización de las mismas (art. 70.Uno.7.º.c). -/
  | relacionadoConManifestaciones
  /-- Arrendamiento de medios de transporte (art. 70.Uno.9.º). -/
  | arrendamientoDeMedioDeTransporte
  deriving Repr, DecidableEq

/-- [LIVA 69] [LIVA 70] Hechos de una prestación de servicios relevantes para determinar su lugar de
realización. -/
structure Prestacion where
  /-- Clase de servicio a efectos del art. 70.Uno. -/
  clase : ClaseServicio := .general
  /-- Condición del destinatario (art. 69.Uno.1.º y 2.º). -/
  destinatario : CondicionDestinatario := .empresario
  /-- Radicación del destinatario. -/
  radicacionDestinatario : Sujeto := {}
  /-- Radicación del prestador. -/
  radicacionPrestador : Sujeto := {}
  /-- El servicio tiene por destinataria la sede, el establecimiento permanente, el domicilio o la
  residencia habitual del destinatario (art. 69.Uno.1.º). -/
  destinadoALaRadicacionDelDestinatario : Bool := true
  /-- Servicio enumerado del art. 69.Dos, cuando lo sea. -/
  servicioArt69Dos : Option ServicioArt69Dos := none
  /-- El servicio tiene por objeto un medio de transporte o un contenedor ([LIVA 69.Dos.j)]). -/
  medioDeTransporteOContenedor : Bool := false
  /-- Territorio donde radica el inmueble (art. 70.Uno.1.º). -/
  ubicacionInmueble : TerritorioIVA := .tai
  /-- La parte del trayecto discurre por el territorio de aplicación (art. 70.Uno.2.º). -/
  parteDelTrayectoEnElTAI : Bool := false
  /-- El transporte de bienes es de los referidos en el art. 72. -/
  transporteDelArt72 : Bool := false
  /-- La manifestación tiene lugar efectivamente en el territorio de aplicación
  (art. 70.Uno.3.º). -/
  manifestacionEnElTAI : Bool := false
  /-- El prestador está establecido únicamente en otro Estado miembro (art. 70.Uno.4.º.a.a'). -/
  proveedorSoloEnOtroEstadoMiembro : Bool := false
  /-- El prestador está establecido únicamente en el territorio de aplicación (art. 70.Uno.8.º). -/
  proveedorSoloEnElTAI : Bool := false
  /-- Se ha superado el límite del art. 73 (arts. 70.Uno.4.º.a.b' y 70.Uno.8.º.b). -/
  superaUmbral : Bool := false
  /-- Se ha ejercitado la opción de tributación en destino del art. 73.Dos. -/
  opcionDestino : Bool := false
  /-- La restauración se presta a bordo de un buque, un avión o un tren
  (art. 70.Uno.5.º.A.a). -/
  aBordo : Bool := false
  /-- El transporte de pasajeros a bordo es interior a la Comunidad (art. 70.Uno.5.º.B.a). -/
  transporteDePasajerosInteriorComunitario : Bool := false
  /-- Lugar de inicio del transporte de pasajeros (art. 70.Uno.5.º.B.b). -/
  inicioDelTransporte : TerritorioIVA := .tai
  /-- El servicio se presta materialmente en el territorio de aplicación
  (arts. 70.Uno.5.º.A.b y 70.Uno.7.º). -/
  prestadoMaterialmenteEnElTAI : Bool := false
  /-- Las operaciones respecto de las que se intermedia se entienden realizadas en el territorio de
  aplicación (art. 70.Uno.6.º). -/
  operacionMediadaEnElTAI : Bool := false
  /-- Duración en días del arrendamiento del medio de transporte (art. 70.Uno.9.º.B). -/
  duracionDias : Nat := 0
  /-- El medio de transporte arrendado es un buque (art. 70.Uno.9.º.B). -/
  esBuque : Bool := false
  /-- El medio de transporte se pone efectivamente en posesión del destinatario en el territorio de
  aplicación (art. 70.Uno.9.º.A). -/
  puestoEnPosesionEnElTAI : Bool := false
  /-- El arrendamiento a largo plazo tiene por objeto una embarcación de recreo
  (art. 70.Uno.9.º.A, párrafo 2.º). -/
  embarcacionDeRecreo : Bool := false
  /-- El servicio se utiliza o explota efectivamente en el territorio de aplicación
  (art. 70.Dos). -/
  utilizadoOExplotadoEnElTAI : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 69.Uno.1] Servicios B2B: se entienden realizados en el territorio de aplicación cuando el
destinatario, empresario o profesional actuando como tal, radica en él —sede de la actividad económica,
establecimiento permanente o, en su defecto, domicilio o residencia habitual— y el servicio tiene por
destinataria esa sede, establecimiento, domicilio o residencia habitual, con independencia de dónde
esté establecido el prestador y del lugar desde el que preste. -/
def art69UnoUnoEnTAI (p : Prestacion) : Bool :=
  p.destinatario == .empresario && p.radicacionDestinatario.radicaEn .tai &&
    p.destinadoALaRadicacionDelDestinatario

/-- [LIVA 69.Uno.2] Servicios B2C: se entienden realizados en el territorio de aplicación cuando los
presta un empresario o profesional y la sede de su actividad económica, el establecimiento permanente
desde el que los preste o, en su defecto, el lugar de su domicilio o residencia habitual se encuentra en
él. -/
def art69UnoDosEnTAI (p : Prestacion) : Bool :=
  p.destinatario == .particular && p.radicacionPrestador.radicaEn .tai

/-- [LIVA 69.Uno] Las dos reglas generales del apartado Uno: la del número 1.º (B2B) y la del número 2.º
(B2C). -/
def art69UnoEnTAI (p : Prestacion) : Bool :=
  art69UnoUnoEnTAI p || art69UnoDosEnTAI p

/-- Datos de un servicio B2B prestado a un destinatario con sede en el territorio de aplicación. -/
def servicioB2BEnElTAI : Prestacion := {
  destinatario := .empresario
  radicacionDestinatario := { sede := some .tai }
}

/-- Datos de un servicio B2C prestado desde el territorio de aplicación. -/
def servicioB2CDesdeElTAI : Prestacion := {
  destinatario := .particular
  radicacionPrestador := { sede := some .tai }
}

example : art69UnoUnoEnTAI servicioB2BEnElTAI = true := by decide
example : art69UnoUnoEnTAI {
    servicioB2BEnElTAI with
    radicacionDestinatario := { sede := some .otroEstadoMiembroUE } } = false := by decide
example : art69UnoUnoEnTAI { servicioB2BEnElTAI with destinatario := .particular } = false := by decide
example : art69UnoUnoEnTAI {
    servicioB2BEnElTAI with
    destinadoALaRadicacionDelDestinatario := false } = false := by decide
example : art69UnoDosEnTAI servicioB2CDesdeElTAI = true := by decide
example : art69UnoDosEnTAI {
    servicioB2CDesdeElTAI with
    radicacionPrestador := { sede := some .paisTercero } } = false := by decide
example : art69UnoDosEnTAI { servicioB2CDesdeElTAI with destinatario := .empresario } = false := by decide

/-- [LIVA 69.Uno.1] Los servicios B2B se localizan en el domicilio del destinatario solo en defecto de
sede y de establecimiento permanente. -/
theorem art69UnoUno_domicilioEnDefectoDeSede :
    art69UnoUnoEnTAI {
        servicioB2BEnElTAI with
        radicacionDestinatario := { domicilio := some .tai } } = true := by decide

/-- [LIVA 69.Uno.1] [LIVA 69.Uno.2] Las dos reglas generales del apartado Uno son excluyentes: la
condición del destinatario determina cuál se aplica. -/
theorem art69Uno_disjuntos (p : Prestacion) :
    art69UnoUnoEnTAI p = false ∨ art69UnoDosEnTAI p = false := by
  cases h : p.destinatario <;> simp [art69UnoUnoEnTAI, art69UnoDosEnTAI, h]

/-- [LIVA 69.Uno.1] El prestador puede estar establecido en el extranjero: el servicio B2B a un
destinatario español se entiende realizado en el territorio de aplicación. -/
theorem art69UnoUno_prestadorExtranjero :
    art69UnoUnoEnTAI {
        servicioB2BEnElTAI with
        radicacionPrestador := { sede := some .paisTercero } } = true := by decide

/-! ## Artículo 70. Lugar de realización de las prestaciones de servicios. Reglas especiales -/

/-- [LIVA 70.Uno.1] Servicios que el art. 70.Uno.1.º considera relacionados con bienes inmuebles:
las letras a) a h) y, además, los demás que lo estén («entre otros»). -/
inductive ServicioInmobiliario where
  /-- [LIVA 70.Uno.1.a)] Arrendamiento o cesión de uso por cualquier título de los inmuebles,
    incluidas las viviendas amuebladas. -/
  | arrendamientoOCesionDeUso
  /-- [LIVA 70.Uno.1.b)] Preparación, coordinación y realización de las ejecuciones de obra
    inmobiliarias. -/
  | preparacionCoordinacionYRealizacionDeEjecucionesDeObra
  /-- [LIVA 70.Uno.1.c)] Servicios de carácter técnico relativos a las ejecuciones de obra, incluidos
    los prestados por arquitectos, arquitectos técnicos e ingenieros. -/
  | tecnicoDeEjecucionesDeObra
  /-- [LIVA 70.Uno.1.d)] Servicios de gestión relativos a bienes inmuebles u operaciones
    inmobiliarias. -/
  | gestionDeBienesInmuebles
  /-- [LIVA 70.Uno.1.e)] Servicios de vigilancia o seguridad relativos a bienes inmuebles. -/
  | vigilanciaOSeguridad
  /-- [LIVA 70.Uno.1.f)] Servicios de alquiler de cajas de seguridad. -/
  | alquilerDeCajasDeSeguridad
  /-- [LIVA 70.Uno.1.g)] Utilización de vías de peaje. -/
  | utilizacionDeViasDePeaje
  /-- [LIVA 70.Uno.1.h)] Servicios de alojamiento en establecimientos de hostelería, acampamento y
    balneario. -/
  | alojamientoEnEstablecimientosDeHosteleria
  /-- Otros servicios relacionados con bienes inmuebles distintos de los enumerados. -/
  | otroRelacionadoConBienesInmuebles
  deriving Repr, DecidableEq

/-- [LIVA 70.Uno.1] Todos los servicios enumerados en el art. 70.Uno.1.º se consideran relacionados con
bienes inmuebles; el precepto los enumera sin cerrar la lista. -/
def ServicioInmobiliario.estaRelacionadoConInmuebles (_ : ServicioInmobiliario) : Bool := true

/-- [LIVA 70.Uno.1] Los servicios relacionados con bienes inmuebles que radiquen en el territorio de
aplicación se entienden prestados en él. -/
def art70UnoUnoEnTAI (p : Prestacion) : Bool :=
  p.clase == .relacionadoConBienesInmuebles && p.ubicacionInmueble.esTAI

/-- [LIVA 70.Uno.2] Los servicios de transporte se entienden prestados en el territorio de aplicación
por la parte de trayecto que discurra por él: los de transporte de pasajeros, cualquiera que sea su
destinatario ([LIVA 70.Uno.2.a)]); y los de transporte de bienes distintos de los del art. 72 cuyo
destinatario no sea empresario ni profesional actuando como tal ([LIVA 70.Uno.2.b)]). -/
def art70UnoDosEnTAI (p : Prestacion) : Bool :=
  p.parteDelTrayectoEnElTAI &&
    (p.clase == .transporteDePasajeros ||
      (p.clase == .transporteDeBienes && p.destinatario == .particular && !p.transporteDelArt72))

/-- [LIVA 70.Uno.3] El acceso a manifestaciones culturales, artísticas, deportivas, científicas,
educativas, recreativas o similares, como las ferias y exposiciones, y los servicios accesorios, se
entienden prestados en el territorio de aplicación cuando su destinatario sea empresario o profesional
actuando como tal y las manifestaciones tengan lugar efectivamente en él. -/
def art70UnoTresEnTAI (p : Prestacion) : Bool :=
  p.clase == .accesoAManifestaciones && p.destinatario == .empresario && p.manifestacionEnElTAI

/-- [LIVA 70.Uno.4] Los servicios por vía electrónica, de telecomunicaciones y de radiodifusión y
televisión prestados a quien no es empresario ni profesional se entienden realizados en el territorio de
aplicación cuando el destinatario esté establecido o tenga su residencia o domicilio habitual en él y
concurra alguno de estos supuestos: que los preste un empresario establecido únicamente en otro Estado
miembro ([LIVA 70.Uno.4.a.a')]) y se haya superado el límite del art. 73 o se haya ejercitado la opción
de tributación en destino ([LIVA 70.Uno.4.a.b')]), o que los preste cualquier otro empresario
([LIVA 70.Uno.4.b)]). -/
def art70UnoCuatroEnTAI (p : Prestacion) : Bool :=
  p.clase == .electronicoTelecomunicacionYRadiodifusion && p.destinatario == .particular &&
    p.radicacionDestinatario.radicaEn .tai &&
    ((p.proveedorSoloEnOtroEstadoMiembro && (p.superaUmbral || p.opcionDestino)) ||
      !p.proveedorSoloEnOtroEstadoMiembro)

/-- [LIVA 70.Uno.5] Los servicios de restauración y catering: los prestados a bordo de un buque, un
avión o un tren en el curso de la parte de un transporte de pasajeros realizado en la Comunidad cuyo
lugar de inicio se encuentre en el territorio de aplicación ([LIVA 70.Uno.5.A.a)]), con la parte del
transporte, el lugar de inicio y el lugar de llegada de la letra B) ([LIVA 70.Uno.5.B.a)],
[LIVA 70.Uno.5.B.b)], [LIVA 70.Uno.5.B.c)]); y los restantes, cuando se presten materialmente en el
territorio de aplicación ([LIVA 70.Uno.5.A.b)]). -/
def art70UnoCincoEnTAI (p : Prestacion) : Bool :=
  p.clase == .restauracionYCatering &&
    ((p.aBordo && p.transporteDePasajerosInteriorComunitario && p.inicioDelTransporte.esTAI) ||
      p.prestadoMaterialmenteEnElTAI)

/-- [LIVA 70.Uno.6] Los servicios de mediación en nombre y por cuenta ajena cuyo destinatario no sea
empresario ni profesional actuando como tal se entienden prestados en el territorio de aplicación cuando
las operaciones respecto de las que se intermedia se entiendan realizadas en él. -/
def art70UnoSeisEnTAI (p : Prestacion) : Bool :=
  p.clase == .mediacion && p.destinatario == .particular && p.operacionMediadaEnElTAI

/-- [LIVA 70.Uno.7] Los servicios accesorios a los transportes ([LIVA 70.Uno.7.a)]), los trabajos y
ejecuciones de obra sobre bienes muebles corporales con los informes periciales, valoraciones y
dictámenes relativos a ellos ([LIVA 70.Uno.7.b)]) y los relacionados con manifestaciones —incluidos los
de organización— ([LIVA 70.Uno.7.c)]) se entienden prestados en el territorio de aplicación cuando se
presten materialmente en él y su destinatario no sea empresario ni profesional actuando como tal. -/
def art70UnoSieteEnTAI (p : Prestacion) : Bool :=
  (p.clase == .accesorioDeTransporte || p.clase == .trabajoSobreBienesMuebles ||
      p.clase == .relacionadoConManifestaciones) &&
    p.prestadoMaterialmenteEnElTAI && p.destinatario == .particular

/-- [LIVA 70.Uno.9.B] Corto plazo: la tenencia o el uso continuado de los medios de transporte durante
un periodo ininterrumpido no superior a treinta días y, en el caso de los buques, no superior a noventa
días. -/
def esCortoPlazo (esBuque : Bool) (duracionDias : Nat) (c : Criterios := {}) : Bool :=
  if c.buquesPlazoCortoNoventaDias && esBuque then duracionDias ≤ 90 else duracionDias ≤ 30

/-- [LIVA 70.Uno.9] El arrendamiento de medios de transporte: los de corto plazo, cuando el medio se
ponga efectivamente en posesión del destinatario en el territorio de aplicación
([LIVA 70.Uno.9.A.a)]); los de largo plazo cuyo destinatario no sea empresario y esté establecido en él
([LIVA 70.Uno.9.A.b)]), salvo que tengan por objeto embarcaciones de recreo, en cuyo caso se exige la
puesta en posesión en el territorio de aplicación y que el servicio lo preste realmente un empresario
desde la sede de su actividad económica o un establecimiento permanente situado en él
([LIVA 70.Uno.9.A, párrafo 2.º]). -/
def art70UnoNueveEnTAI (p : Prestacion) (c : Criterios := {}) : Bool :=
  if esCortoPlazo p.esBuque p.duracionDias c then
    p.puestoEnPosesionEnElTAI
  else if p.destinatario == .particular && p.embarcacionDeRecreo then
    p.puestoEnPosesionEnElTAI && p.radicacionPrestador.radicaEn .tai
  else
    p.destinatario == .particular && p.radicacionDestinatario.radicaEn .tai

/-- [LIVA 70.Uno] ¿Es aplicable la regla especial de los servicios relacionados con bienes inmuebles? -/
def aplica70UnoUno (p : Prestacion) : Bool :=
  p.clase == .relacionadoConBienesInmuebles

/-- [LIVA 70.Uno] ¿Es aplicable la regla especial de los transportes? -/
def aplica70UnoDos (p : Prestacion) : Bool :=
  p.clase == .transporteDePasajeros || p.clase == .transporteDeBienes

/-- [LIVA 70.Uno.3] ¿Es aplicable la regla especial del acceso a manifestaciones? -/
def aplica70UnoTres (p : Prestacion) : Bool :=
  p.clase == .accesoAManifestaciones

/-- [LIVA 70.Uno.4] [LIVA 70.Uno.8] ¿Es aplicable la regla especial de los servicios electrónicos, de
telecomunicaciones y de radiodifusión y televisión? -/
def aplica70UnoCuatroYOcho (p : Prestacion) : Bool :=
  p.clase == .electronicoTelecomunicacionYRadiodifusion

/-- [LIVA 70.Uno.5] ¿Es aplicable la regla especial de la restauración y el catering? -/
def aplica70UnoCinco (p : Prestacion) : Bool :=
  p.clase == .restauracionYCatering

/-- [LIVA 70.Uno.6] ¿Es aplicable la regla especial de la mediación? -/
def aplica70UnoSeis (p : Prestacion) : Bool :=
  p.clase == .mediacion

/-- [LIVA 70.Uno.7] ¿Es aplicable la regla especial de los servicios accesorios, los trabajos sobre
bienes muebles y los servicios relacionados con manifestaciones? -/
def aplica70UnoSiete (p : Prestacion) : Bool :=
  p.clase == .accesorioDeTransporte || p.clase == .trabajoSobreBienesMuebles ||
    p.clase == .relacionadoConManifestaciones

/-- [LIVA 70.Uno.9] ¿Es aplicable la regla especial del arrendamiento de medios de transporte? -/
def aplica70UnoNueve (p : Prestacion) : Bool :=
  p.clase == .arrendamientoDeMedioDeTransporte

/-- [LIVA 70.Uno.8] Los servicios por vía electrónica, de telecomunicaciones y de radiodifusión y
televisión efectuados por un empresario establecido únicamente en el territorio de aplicación, cuando el
destinatario no sea empresario y esté establecido o tenga su residencia o domicilio habitual en otro
Estado miembro ([LIVA 70.Uno.8.a)]), se entienden realizados en el territorio de aplicación siempre que
no se haya superado el límite del art. 73 ni se haya ejercitado la opción de tributación en destino
([LIVA 70.Uno.8.b)]). -/
def art70UnoOchoEnTAI (p : Prestacion) : Bool :=
  p.clase == .electronicoTelecomunicacionYRadiodifusion && p.destinatario == .particular &&
    p.proveedorSoloEnElTAI && p.radicacionDestinatario.radicaEn .otroEstadoMiembroUE &&
    !p.superaUmbral && !p.opcionDestino

/-- Datos de un servicio relacionado con un inmueble sito en el territorio de aplicación
(art. 70.Uno.1.º). -/
def servicioInmobiliarioEnElTAI : Prestacion := {
  clase := .relacionadoConBienesInmuebles
  ubicacionInmueble := .tai
  destinatario := .particular
  radicacionDestinatario := { sede := some .paisTercero }
}

/-- Datos de un servicio electrónico B2C cuyo destinatario está en el territorio de aplicación
(art. 70.Uno.4.º). -/
def servicioElectronicoB2CEnElTAI : Prestacion := {
  clase := .electronicoTelecomunicacionYRadiodifusion
  destinatario := .particular
  radicacionDestinatario := { sede := some .tai }
}

/-- Datos de un servicio electrónico B2C prestado desde el territorio de aplicación a un destinatario de
otro Estado miembro por un prestador en él establecido (art. 70.Uno.8.º). -/
def servicioElectronicoB2CDesdeElTAI : Prestacion := {
  clase := .electronicoTelecomunicacionYRadiodifusion
  destinatario := .particular
  proveedorSoloEnElTAI := true
  radicacionDestinatario := { sede := some .otroEstadoMiembroUE }
}

/-- Datos de un arrendamiento de un velero por sesenta días puesto en posesión en el territorio de
aplicación (art. 70.Uno.9.º). -/
def arrendamientoDeVeleroSesentaDias : Prestacion := {
  clase := .arrendamientoDeMedioDeTransporte
  destinatario := .particular
  esBuque := true
  duracionDias := 60
  puestoEnPosesionEnElTAI := true
}

example : art70UnoUnoEnTAI servicioInmobiliarioEnElTAI = true := by decide
example : art70UnoUnoEnTAI { servicioInmobiliarioEnElTAI with ubicacionInmueble := .canarias } = false := by decide
example : art70UnoDosEnTAI {
    clase := .transporteDePasajeros,
    parteDelTrayectoEnElTAI := true,
    destinatario := .empresario } = true := by decide
example : art70UnoDosEnTAI {
    clase := .transporteDeBienes,
    parteDelTrayectoEnElTAI := true,
    destinatario := .particular } = true := by decide
example : art70UnoDosEnTAI {
    clase := .transporteDeBienes,
    parteDelTrayectoEnElTAI := true,
    destinatario := .empresario } = false := by decide
example : art70UnoDosEnTAI {
    clase := .transporteDeBienes,
    parteDelTrayectoEnElTAI := true,
    destinatario := .particular,
    transporteDelArt72 := true } = false := by decide
example : art70UnoDosEnTAI {
    clase := .transporteDePasajeros,
    parteDelTrayectoEnElTAI := false } = false := by decide
example : art70UnoTresEnTAI {
    clase := .accesoAManifestaciones,
    manifestacionEnElTAI := true,
    destinatario := .empresario } = true := by decide
example : art70UnoTresEnTAI {
    clase := .accesoAManifestaciones,
    manifestacionEnElTAI := true,
    destinatario := .particular } = false := by decide
example : art70UnoTresEnTAI {
    clase := .accesoAManifestaciones,
    manifestacionEnElTAI := false,
    destinatario := .empresario } = false := by decide
example : art70UnoCuatroEnTAI servicioElectronicoB2CEnElTAI = true := by decide
example : art70UnoCuatroEnTAI {
    servicioElectronicoB2CEnElTAI with
    proveedorSoloEnOtroEstadoMiembro := true } = false := by decide
example : art70UnoCuatroEnTAI {
    servicioElectronicoB2CEnElTAI with
    proveedorSoloEnOtroEstadoMiembro := true,
    superaUmbral := true } = true := by decide
example : art70UnoCuatroEnTAI { servicioElectronicoB2CEnElTAI with destinatario := .empresario } = false := by decide
example : art70UnoOchoEnTAI servicioElectronicoB2CDesdeElTAI = true := by decide
example : art70UnoOchoEnTAI { servicioElectronicoB2CDesdeElTAI with superaUmbral := true } = false := by decide
example : art70UnoOchoEnTAI { servicioElectronicoB2CDesdeElTAI with opcionDestino := true } = false := by decide
example : art70UnoCincoEnTAI {
    clase := .restauracionYCatering,
    prestadoMaterialmenteEnElTAI := true } = true := by decide
example : art70UnoCincoEnTAI {
    clase := .restauracionYCatering,
    aBordo := true,
    transporteDePasajerosInteriorComunitario := true } = true := by decide
example : art70UnoCincoEnTAI {
    clase := .restauracionYCatering,
    aBordo := true,
    transporteDePasajerosInteriorComunitario := true,
    inicioDelTransporte := .otroEstadoMiembroUE } = false := by decide
example : art70UnoSeisEnTAI {
    clase := .mediacion,
    destinatario := .particular,
    operacionMediadaEnElTAI := true } = true := by decide
example : art70UnoSeisEnTAI {
    clase := .mediacion,
    destinatario := .empresario,
    operacionMediadaEnElTAI := true } = false := by decide
example : art70UnoSieteEnTAI {
    clase := .trabajoSobreBienesMuebles,
    prestadoMaterialmenteEnElTAI := true,
    destinatario := .particular } = true := by decide
example : art70UnoSieteEnTAI {
    clase := .trabajoSobreBienesMuebles,
    prestadoMaterialmenteEnElTAI := true,
    destinatario := .empresario } = false := by decide
example : art70UnoSieteEnTAI {
    clase := .accesorioDeTransporte,
    prestadoMaterialmenteEnElTAI := false,
    destinatario := .particular } = false := by decide
example : art70UnoNueveEnTAI arrendamientoDeVeleroSesentaDias = true := by decide
example : art70UnoNueveEnTAI arrendamientoDeVeleroSesentaDias { buquesPlazoCortoNoventaDias := false } = false := by decide
example : art70UnoNueveEnTAI {
    clase := .arrendamientoDeMedioDeTransporte,
    destinatario := .particular,
    duracionDias := 31 } = false := by decide
example : art70UnoNueveEnTAI {
    clase := .arrendamientoDeMedioDeTransporte,
    destinatario := .particular,
    duracionDias := 400,
    radicacionDestinatario := { sede := some .tai } } = true := by decide
example : art70UnoNueveEnTAI {
    clase := .arrendamientoDeMedioDeTransporte,
    destinatario := .empresario,
    duracionDias := 400,
    radicacionDestinatario := { sede := some .tai } } = false := by decide

/-- [LIVA 70.Uno.9.B] El alquiler de un velero por sesenta días es a corto plazo si el plazo de los
buques es de noventa días: se entiende realizado donde se pone el medio en posesión del destinatario. -/
theorem arrendamientoDeVeleroSesentaDias_cortoPlazo :
    art70UnoNueveEnTAI arrendamientoDeVeleroSesentaDias = true := by decide

/-- [LIVA 70.Uno.9.B] Con la lectura contraria del plazo de los buques, el mismo arrendamiento de
sesenta días es a largo plazo y deja de entenderse realizado en el territorio de aplicación, porque el
destinatario no está establecido en él. -/
theorem arrendamientoDeVeleroSesentaDias_largoPlazoSinDestinatarioEnElTAI :
    art70UnoNueveEnTAI arrendamientoDeVeleroSesentaDias { buquesPlazoCortoNoventaDias := false } =
      false := by decide

/-- [LIVA 70.Uno.9.A.b] Un arrendamiento de treinta y un días de un automóvil no es a corto plazo
—el plazo de treinta días se ha superado— y solo se localiza en el territorio de aplicación si el
destinatario no es empresario y está establecido en él. -/
theorem arrendamientoDeCocheTreintaYUnoDias_largoPlazo :
    art70UnoNueveEnTAI ({
        clase := .arrendamientoDeMedioDeTransporte,
        destinatario := .particular,
        duracionDias := 31 } : Prestacion) = false := by decide

/-- [LIVA 70.Uno.8] El prestador establecido solo en el territorio de aplicación que sirve a un
consumidor de otro Estado miembro se entiende realizando el servicio en el territorio de aplicación
mientras no haya superado el límite ni ejercitado la opción. -/
theorem art70UnoOcho_sinSuperarElLimite :
    art70UnoOchoEnTAI servicioElectronicoB2CDesdeElTAI = true := by decide

/-- [LIVA 70.Uno.4] [LIVA 73.Uno] Superado el límite, el servicio electrónico a un consumidor de otro
Estado miembro deja de entenderse realizado en el territorio de aplicación y pasa a gravarse en destino. -/
theorem art70UnoCuatro_superadoElLimite :
    art70UnoCuatroEnTAI {
        servicioElectronicoB2CEnElTAI with
        proveedorSoloEnOtroEstadoMiembro := true,
        superaUmbral := true } = true := by decide

/-! ### Utilización o explotación efectivas (art. 70.Dos) -/

/-- [LIVA 70.Dos] ¿Queda el servicio, conforme a la regla de lugar aplicable, fuera de la Comunidad, las
Islas Canarias, Ceuta y Melilla? Se toma el punto de conexión de esa regla: el destinatario en los
servicios B2B, en los del art. 69.Dos y en los electrónicos, de telecomunicaciones y de radiodifusión; y
el prestador en los demás servicios B2C. -/
def fueraDelAmbitoDelArt70Dos (p : Prestacion) : Bool :=
  if p.destinatario == .empresario || p.servicioArt69Dos.isSome ||
      p.clase == .electronicoTelecomunicacionYRadiodifusion then
    !p.radicacionDestinatario.enElAmbitoDelArt70Dos
  else
    !p.radicacionPrestador.enElAmbitoDelArt70Dos

/-- [LIVA 70.Dos] Se consideran prestados en el territorio de aplicación, por su utilización o
explotación efectivas en él, los servicios del art. 69.Dos cuyo destinatario no sea empresario (número
1.º) y los de arrendamiento de medios de transporte (número 2.º), cuando conforme a las reglas de lugar
aplicables no se entiendan realizados en la Comunidad, las Islas Canarias, Ceuta o Melilla. -/
def art70DosEnTAI (p : Prestacion) (c : Criterios := {}) : Bool :=
  p.utilizadoOExplotadoEnElTAI && fueraDelAmbitoDelArt70Dos p &&
    ((p.servicioArt69Dos.isSome && p.destinatario == .particular) ||
      (p.clase == .arrendamientoDeMedioDeTransporte &&
        !(c.usoEfectivoDelArrendamientoSoloB2C && p.destinatario == .empresario)))

/-- Datos de un servicio de publicidad del art. 69.Dos prestado a un particular establecido fuera de la
Comunidad y utilizado en el territorio de aplicación (art. 70.Dos.1.º). -/
def publicidadUtilizadaEnElTAI : Prestacion := {
  servicioArt69Dos := some .publicidad
  destinatario := .particular
  radicacionDestinatario := { sede := some .paisTercero }
  utilizadoOExplotadoEnElTAI := true
}

/-- Datos del arrendamiento de una embarcación a una sociedad estadounidense que la utiliza en aguas
españolas (art. 70.Dos.2.º). -/
def arrendamientoAUnaSociedadEstadounidenseUtilizadoEnElTAI : Prestacion := {
  clase := .arrendamientoDeMedioDeTransporte
  destinatario := .empresario
  radicacionDestinatario := { sede := some .paisTercero }
  radicacionPrestador := { sede := some .paisTercero }
  duracionDias := 400
  utilizadoOExplotadoEnElTAI := true
}

example : art70DosEnTAI publicidadUtilizadaEnElTAI = true := by decide
example : art70DosEnTAI { publicidadUtilizadaEnElTAI with utilizadoOExplotadoEnElTAI := false } = false := by decide
example : art70DosEnTAI {
    publicidadUtilizadaEnElTAI with
    radicacionDestinatario := { sede := some .otroEstadoMiembroUE } } = false := by decide
example : art70DosEnTAI arrendamientoAUnaSociedadEstadounidenseUtilizadoEnElTAI = true := by decide
example : art70DosEnTAI arrendamientoAUnaSociedadEstadounidenseUtilizadoEnElTAI { usoEfectivoDelArrendamientoSoloB2C := true } = false := by decide

/-- [LIVA 70.Dos.2] El arrendamiento de una embarcación a una sociedad estadounidense que la utiliza en
aguas españolas se entiende realizado en el territorio de aplicación por la regla de uso y explotación
efectivas, que la redacción vigente no limita a los destinatarios no empresarios. -/
theorem art70Dos_arrendamientoB2BUtilizadoEnElTAI :
    art70DosEnTAI arrendamientoAUnaSociedadEstadounidenseUtilizadoEnElTAI = true := by decide

/-- [LIVA 70.Dos.1] La publicidad dirigida a un particular establecido fuera de la Comunidad y utilizada
en el territorio de aplicación se le entiende prestada en él. -/
theorem art70Dos_publicidadUtilizadaEnElTAI :
    art70DosEnTAI publicidadUtilizadaEnElTAI = true := by decide

/-- [LIVA 70.Dos] Si el servicio se entiende realizado en otro Estado miembro, no hay utilización
efectiva que lo atraiga: el precepto solo actúa cuando la regla aplicable lo sitúa fuera de la Comunidad,
Canarias, Ceuta y Melilla. -/
theorem art70Dos_noAplicaDesdeOtroEstadoMiembro :
    art70DosEnTAI {
        publicidadUtilizadaEnElTAI with
        radicacionDestinatario := { sede := some .otroEstadoMiembroUE } } = false := by decide

/-! ### Lugar de realización de la prestación de servicios -/

/-- [LIVA 69] [LIVA 70.Uno] ¿Se entiende prestado el servicio en el territorio de aplicación conforme a
las reglas del art. 69 y a las reglas especiales del art. 70.Uno, aplicadas en el orden del precepto e
incluida la excepción del art. 69.Dos para los destinatarios no empresarios establecidos fuera de la
Comunidad? -/
def lugarSegunArt69Y70Uno (p : Prestacion) (c : Criterios := {}) : Bool :=
  if aplica70UnoUno p then
    art70UnoUnoEnTAI p
  else if aplica70UnoDos p then
    art70UnoDosEnTAI p
  else if aplica70UnoTres p then
    art70UnoTresEnTAI p
  else if aplica70UnoCuatroYOcho p then
    art70UnoCuatroEnTAI p || art70UnoOchoEnTAI p
  else if aplica70UnoCinco p then
    art70UnoCincoEnTAI p
  else if aplica70UnoSeis p then
    art70UnoSeisEnTAI p
  else if aplica70UnoSiete p then
    art70UnoSieteEnTAI p
  else if aplica70UnoNueve p then
    art70UnoNueveEnTAI p c
  else
    match p.servicioArt69Dos with
    | some servicio =>
      !(art69DosExcluye servicio p.destinatario p.radicacionDestinatario
          (p.clase == .relacionadoConBienesInmuebles) p.medioDeTransporteOContenedor) &&
        art69UnoEnTAI p
    | none => art69UnoEnTAI p

/-- [LIVA 69] [LIVA 70] Lugar de realización de una prestación de servicios: las reglas del art. 69 y
las especiales del art. 70.Uno deciden si el servicio se entiende realizado en el territorio de
aplicación y, si no lo está, el art. 70.Dos puede atraerlo por su utilización o explotación efectivas. -/
def lugarPrestacion (p : Prestacion) (c : Criterios := {}) : LugarRealizacion :=
  if lugarSegunArt69Y70Uno p c then LugarRealizacion.enElTerritorio
  else if art70DosEnTAI p c then LugarRealizacion.enElTerritorio
  else LugarRealizacion.fueraDelTerritorio

example : (lugarPrestacion servicioB2BEnElTAI).enElTAI = true := by decide
example : (lugarPrestacion servicioB2CDesdeElTAI).enElTAI = true := by decide
example : (lugarPrestacion {
    servicioB2CDesdeElTAI with
    radicacionPrestador := { sede := some .otroEstadoMiembroUE } }).enElTAI = false := by decide
example : (lugarPrestacion servicioInmobiliarioEnElTAI).enElTAI = true := by decide
example : (lugarPrestacion {
    servicioInmobiliarioEnElTAI with
    ubicacionInmueble := .paisTercero }).enElTAI = false := by decide
example : (lugarPrestacion publicidadUtilizadaEnElTAI).enElTAI = true := by decide
example : (lugarPrestacion {
    servicioElectronicoB2CEnElTAI with
    proveedorSoloEnOtroEstadoMiembro := true,
    superaUmbral := true }).enElTAI = true := by decide
example : (lugarPrestacion {
    clase := .transporteDePasajeros,
    parteDelTrayectoEnElTAI := false }).enElTAI = false := by decide

/-- [LIVA 70.Uno.1] El arrendamiento de un inmueble sito en el territorio de aplicación se entiende
prestado en él aunque el destinatario sea un particular establecido en un país tercero: la regla especial
del número 1.º prevalece sobre la excepción del art. 69.Dos. -/
theorem lugarPrestacion_inmuebleEnElTAIParticularExtracomunitario :
    (lugarPrestacion servicioInmobiliarioEnElTAI).enElTAI = true := by decide

/-- [LIVA 69.Uno.2] El servicio B2C prestado desde un país tercero a un consumidor español no se entiende
realizado en el territorio de aplicación por la regla general, y el art. 70.Dos no lo atrae porque no es
un servicio del art. 69.Dos ni un arrendamiento de medio de transporte. -/
theorem lugarPrestacion_B2CDesdePaisTercero :
    (lugarPrestacion {
        servicioB2CDesdeElTAI with
        radicacionPrestador := { sede := some .paisTercero } }).enElTAI = false := by decide

/-- [LIVA 70.Dos] La regla de uso y explotación efectivas rescata el servicio cuando la utilización se
produce en el territorio de aplicación. -/
theorem lugarPrestacion_usoEfectivoRescata :
    (lugarPrestacion { publicidadUtilizadaEnElTAI with utilizadoOExplotadoEnElTAI := true }).enElTAI = true := by decide

/-- [LIVA 70.Uno.3] El acceso a una manifestación que tiene lugar en el territorio de aplicación a un
empresario se entiende prestado en él. -/
theorem lugarPrestacion_accesoAManifestacion :
    (lugarPrestacion {
        clase := .accesoAManifestaciones,
        manifestacionEnElTAI := true,
        destinatario := .empresario }).enElTAI = true := by decide

/-- [LIVA 70.Uno.5] La restauración prestada materialmente en el territorio de aplicación se entiende
realizada en él aunque el destinatario no esté establecido en España. -/
theorem lugarPrestacion_restauracionMaterial :
    (lugarPrestacion {
        clase := .restauracionYCatering,
        prestadoMaterialmenteEnElTAI := true,
        destinatario := .particular,
        radicacionDestinatario := { sede := some .paisTercero } }).enElTAI = true := by decide

/-! ## Artículo 71. Lugar de realización de las adquisiciones intracomunitarias de bienes -/

/-- [LIVA 71] Hechos de una adquisición intracomunitaria de bienes relevantes para determinar su lugar
de realización. -/
structure Adquisicion where
  /-- Lugar de llegada de la expedición o transporte con destino al adquirente (art. 71.Uno). -/
  llegadaExpedicion : TerritorioIVA := .tai
  /-- La adquisición es de las comprendidas en el art. 13, número 1.º (art. 71.Dos). -/
  delArt13Uno : Bool := false
  /-- El adquirente ha comunicado al vendedor el número de identificación a efectos del impuesto
  atribuido por la Administración española (art. 71.Dos). -/
  comunicoNIFIVAespanol : Bool := false
  /-- Las adquisiciones han sido gravadas en el Estado miembro de llegada (art. 71.Dos). -/
  gravadaEnElEstadoDeLlegada : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 71.Uno] Las adquisiciones intracomunitarias de bienes se consideran realizadas en el
territorio de aplicación cuando se encuentre en él el lugar de la llegada de la expedición o transporte
con destino al adquirente. -/
def art71UnoEnTAI (a : Adquisicion) : Bool :=
  a.llegadaExpedicion.esTAI

/-- [LIVA 71.Dos] También se consideran realizadas en el territorio de aplicación las adquisiciones
intracomunitarias del art. 13, número 1.º, cuando el adquirente haya comunicado al vendedor el número de
identificación a efectos del impuesto atribuido por la Administración española, en la medida en que no
hayan sido gravadas en el Estado miembro de llegada de la expedición o del transporte. -/
def art71DosEnTAI (a : Adquisicion) : Bool :=
  a.delArt13Uno && a.comunicoNIFIVAespanol && !a.gravadaEnElEstadoDeLlegada

/-- [LIVA 71] Lugar de realización de la adquisición intracomunitaria de bienes: la regla de la llegada
del apartado uno y la red de seguridad del número de identificación español del apartado dos. -/
def lugarAIB (a : Adquisicion) : LugarRealizacion :=
  if art71UnoEnTAI a then LugarRealizacion.en a.llegadaExpedicion
  else if art71DosEnTAI a then LugarRealizacion.enElTerritorio
  else LugarRealizacion.en a.llegadaExpedicion

/-- Datos de una adquisición intracomunitaria del art. 13, número 1.º, con número de identificación
español comunicado y no gravada en el Estado de llegada (art. 71.Dos). -/
def adquisicionConNIFIVAespanol : Adquisicion := {
  llegadaExpedicion := .otroEstadoMiembroUE
  delArt13Uno := true
  comunicoNIFIVAespanol := true
}

example : art71UnoEnTAI { llegadaExpedicion := .tai } = true := by decide
example : art71UnoEnTAI { llegadaExpedicion := .otroEstadoMiembroUE } = false := by decide
example : art71DosEnTAI adquisicionConNIFIVAespanol = true := by decide
example : art71DosEnTAI { adquisicionConNIFIVAespanol with gravadaEnElEstadoDeLlegada := true } = false := by decide
example : art71DosEnTAI { adquisicionConNIFIVAespanol with comunicoNIFIVAespanol := false } = false := by decide
example : art71DosEnTAI { adquisicionConNIFIVAespanol with delArt13Uno := false } = false := by decide
example : (lugarAIB { llegadaExpedicion := .tai }).territorio = some .tai := by decide
example : (lugarAIB { llegadaExpedicion := .otroEstadoMiembroUE }).enElTAI = false := by decide
example : (lugarAIB adquisicionConNIFIVAespanol).enElTAI = true := by decide

/-- [LIVA 71.Uno] Si la expedición llega a otro Estado miembro, la adquisición no se entiende realizada
en el territorio de aplicación. -/
theorem art71Uno_llegadaFuera :
    (lugarAIB { llegadaExpedicion := .otroEstadoMiembroUE }).enElTAI = false := by decide

/-- [LIVA 71.Dos] El número de identificación español comunicado por el adquirente atrae al territorio de
aplicación la adquisición cuya expedición llega a otro Estado miembro, siempre que no haya sido gravada
allí. -/
theorem art71Dos_redDeSeguridad : (lugarAIB adquisicionConNIFIVAespanol).enElTAI = true := by decide

/-- [LIVA 71.Dos] Si la adquisición fue gravada en el Estado miembro de llegada, la red de seguridad del
número de identificación no la atrae al territorio de aplicación. -/
theorem art71Dos_gravadaEnElEstadoDeLlegada :
    (lugarAIB { adquisicionConNIFIVAespanol with gravadaEnElEstadoDeLlegada := true }).enElTAI = false :=
  by decide

/-! ## Artículo 72. Transportes intracomunitarios de bienes a destinatarios no empresarios -/

/-- [LIVA 72] Hechos de un transporte de bienes relevante para el art. 72. -/
structure TransporteIntracomunitario where
  /-- Lugar donde comienza efectivamente el transporte ([LIVA 72.Dos.b)]). -/
  inicio : TerritorioIVA := .tai
  /-- Lugar donde termina efectivamente el transporte ([LIVA 72.Dos.c)]). -/
  llegada : TerritorioIVA := .otroEstadoMiembroUE
  /-- Condición del destinatario del transporte (art. 72.Uno). -/
  destinatario : CondicionDestinatario := .particular
  deriving Repr, DecidableEq

/-- [LIVA 72.Dos.a)] Transporte intracomunitario de bienes: el transporte cuyos lugares de inicio y de
llegada están situados en los territorios de dos Estados miembros diferentes. -/
def esTransporteIntracomunitario (t : TransporteIntracomunitario) : Bool :=
  (enLaComunidad t.inicio && enLaComunidad t.llegada) && t.inicio != t.llegada

/-- [LIVA 72.Uno] Los transportes intracomunitarios de bienes cuyo destinatario no sea un empresario o
profesional actuando como tal se consideran realizados en el territorio de aplicación cuando se inicien
en él. -/
def art72UnoEnTAI (t : TransporteIntracomunitario) : Bool :=
  esTransporteIntracomunitario t && t.destinatario == .particular && t.inicio.esTAI

/-- Datos de un transporte intracomunitario de bienes que se inicia en el territorio de aplicación
(art. 72.Uno). -/
def transporteIntracomunitarioDesdeElTAI : TransporteIntracomunitario := {
  inicio := .tai
  llegada := .otroEstadoMiembroUE
  destinatario := .particular
}

example : esTransporteIntracomunitario transporteIntracomunitarioDesdeElTAI = true := by decide
example : esTransporteIntracomunitario { inicio := .tai, llegada := .tai } = false := by decide
example : esTransporteIntracomunitario {
    inicio := .tai,
    llegada := .paisTercero } = false := by decide
example : art72UnoEnTAI transporteIntracomunitarioDesdeElTAI = true := by decide
example : art72UnoEnTAI { transporteIntracomunitarioDesdeElTAI with destinatario := .empresario } = false := by decide
example : art72UnoEnTAI {
    transporteIntracomunitarioDesdeElTAI with
    inicio := .otroEstadoMiembroUE,
    llegada := .tai } = false := by decide

/-- [LIVA 72.Uno] El transporte intracomunitario que se inicia en el territorio de aplicación a un
destinatario no empresario se entiende realizado en él. -/
theorem art72Uno_transporteDesdeElTAI :
    art72UnoEnTAI transporteIntracomunitarioDesdeElTAI = true := by decide

/-- [LIVA 72.Dos.a)] Un transporte cuyo lugar de llegada está en un país tercero no es transporte
intracomunitario y queda fuera del ámbito del artículo. -/
theorem transporteHaciaPaisTerceroNoEsIntracomunitario :
    esTransporteIntracomunitario { inicio := .tai, llegada := .paisTercero } = false := by decide

/-! ## Artículo 73. Límite cuantitativo de las ventas a distancia y de los servicios electrónicos -/

/-- [LIVA 73.Uno] El límite referido por los arts. 68.Tres.a) y b) y 70.Uno.4.º y 8.º es de 10.000 euros
para el importe total, excluido el impuesto, de las entregas y prestaciones realizadas en la Comunidad
durante el año natural precedente. -/
def limiteArt73 : Centimos := euros 10000

/-- [LIVA 73] Hechos de un empresario o profesional relevantes para el límite cuantitativo. -/
structure Umbral where
  /-- Importe total, excluido el impuesto, de las operaciones del año natural precedente
  ([LIVA 73.Uno, párrafo 1.º]). -/
  importeAnioAnterior : Centimos := 0
  /-- Importe de las operaciones efectuadas durante el año en curso ([LIVA 73.Uno, párrafo 2.º]). -/
  importeAnioEnCurso : Centimos := 0
  /-- Las ventas a distancia se efectúan, total o parcialmente, desde un Estado miembro distinto del de
  establecimiento ([LIVA 73.Uno, párrafo 3.º]). -/
  ventaDesdeOtroEstadoMiembro : Bool := false
  /-- Se ha ejercitado la opción por la tributación en destino (art. 73.Dos). -/
  opcionDestino : Bool := false
  /-- Años naturales que comprende la opción ejercitada en el territorio de aplicación
  (art. 73.Dos). -/
  aniosDeLaOpcion : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 73.Uno, párrafo 1.º] ¿Se ha superado el límite por el importe total del año natural
precedente? -/
def superaUmbralAnioAnterior (u : Umbral) : Bool :=
  limiteArt73 < u.importeAnioAnterior

/-- [LIVA 73.Uno, párrafo 2.º] ¿Superan las operaciones del año en curso el límite? -/
def superaUmbralAnioEnCurso (u : Umbral) : Bool :=
  limiteArt73 < u.importeAnioEnCurso

/-- [LIVA 73.Uno, párrafo 3.º] El límite del párrafo primero no se aplica cuando las ventas a distancia
intracomunitarias de bienes se efectúan, total o parcialmente, desde un Estado miembro distinto del de
establecimiento. -/
def limiteNoAplicable (u : Umbral) : Bool :=
  u.ventaDesdeOtroEstadoMiembro

/-- [LIVA 73.Uno] ¿Se ha superado el límite del art. 73? No se ha superado cuando el límite no resulta
aplicable; en otro caso, cuando lo supera el importe del año precedente o el del año en curso. -/
def superaUmbralArt73 (u : Umbral) : Bool :=
  !limiteNoAplicable u && (superaUmbralAnioAnterior u || superaUmbralAnioEnCurso u)

/-- [LIVA 73] ¿Tributan las operaciones en el Estado miembro de destino? Se aplican las reglas de destino
del art. 68.Tres.a) y del art. 70.Uno.4.º.a) cuando se ha superado el límite, cuando el límite no resulta
aplicable y cuando se ha ejercitado la opción de tributación en destino del art. 73.Dos. -/
def tributaEnDestino (u : Umbral) : Bool :=
  u.opcionDestino || limiteNoAplicable u || superaUmbralArt73 u

/-- [LIVA 73.Dos] La opción por la tributación en destino ejercitada en el territorio de aplicación
comprende, como mínimo, dos años naturales. -/
def opcionCumpleDuracionMinima (anios : Nat) : Bool :=
  2 ≤ anios

/-- [LIVA 73.Dos, párrafo 2.º] El importe de la contraprestación de las operaciones no puede fraccionarse
a efectos del límite: se computa íntegro el importe de cada operación. -/
def importeComputableDelUmbral (importes : List Centimos) : Centimos :=
  importes.sum

example : limiteArt73 = 1000000 := by decide
example : superaUmbralAnioAnterior { importeAnioAnterior := euros 9999 } = false := by decide
example : superaUmbralAnioAnterior { importeAnioAnterior := euros 10000 } = false := by decide
example : superaUmbralAnioAnterior { importeAnioAnterior := euros 10001 } = true := by decide
example : superaUmbralAnioEnCurso { importeAnioEnCurso := euros 10001 } = true := by decide
example : superaUmbralArt73 {
    importeAnioAnterior := euros 10001,
    ventaDesdeOtroEstadoMiembro := true } = false := by decide
example : tributaEnDestino { importeAnioAnterior := euros 10001 } = true := by decide
example : tributaEnDestino { importeAnioAnterior := euros 5000 } = false := by decide
example : tributaEnDestino { opcionDestino := true } = true := by decide
example : tributaEnDestino { ventaDesdeOtroEstadoMiembro := true } = true := by decide
example : opcionCumpleDuracionMinima 2 = true := by decide
example : opcionCumpleDuracionMinima 1 = false := by decide

/-- [LIVA 73.Uno] Con 10.000 euros exactos en el año natural precedente el límite no se ha superado: el
precepto exige que las operaciones «superen» el límite. -/
theorem limite_exactoNoSeSupera :
    superaUmbralAnioAnterior { importeAnioAnterior := limiteArt73 } = false := by decide

/-- [LIVA 73.Uno] Un céntimo más que el límite hace que se tenga por superado. -/
theorem limite_unCentimoMasSiSeSupera :
    superaUmbralAnioAnterior { importeAnioAnterior := limiteArt73 + 1 } = true := by decide

/-- [LIVA 73.Uno, párrafo 3.º] Si las ventas se efectúan desde un Estado miembro distinto del de
establecimiento, el límite no se aplica y no puede tenerse por superado. -/
theorem limite_noAplicableNoSeSupera (u : Umbral) (h : u.ventaDesdeOtroEstadoMiembro = true) :
    superaUmbralArt73 u = false := by
  simp [superaUmbralArt73, limiteNoAplicable, h]

/-- [LIVA 73.Dos] La opción de un solo año natural no cumple la duración mínima de dos años. -/
theorem opcion_deUnAnioNoCumple : opcionCumpleDuracionMinima 1 = false := by decide

/-- [LIVA 73.Dos] La opción de dos años naturales cumple la duración mínima. -/
theorem opcion_deDosAniosCumple : opcionCumpleDuracionMinima 2 = true := by decide

/-- [LIVA 73.Dos, párrafo 2.º] Fraccionar el importe de la contraprestación no reduce el cómputo: la suma
de las dos partes es la del importe íntegro, que es el que se computa. -/
theorem fraccionarNoReduceElComputo (a b : Centimos) (resto : List Centimos) :
    importeComputableDelUmbral ((a + b) :: resto) = importeComputableDelUmbral (a :: b :: resto) := by
  simp [importeComputableDelUmbral, List.sum_cons, Nat.add_assoc]

/-- [LIVA 73] La tributación en destino procede cuando se ha superado el límite del año precedente. -/
theorem tributaEnDestino_porSuperarElLimite :
    tributaEnDestino { importeAnioAnterior := euros 10001 } = true := by decide

/-- [LIVA 73] Sin superación del límite, sin opción y sin ventas desde otro Estado miembro, las
operaciones siguen tributando en el Estado miembro de origen. -/
theorem tributaEnOrigen_sinSuperacionNiOpcion :
    tributaEnDestino { importeAnioAnterior := euros 10000, importeAnioEnCurso := euros 10000 } =
      false := by decide

/-! ## Artículo 75. Devengo del impuesto: entregas de bienes y prestaciones de servicios -/

/-- [LIVA 75] ¿Es bisiesto el año? Divisible por 4 y no por 100, o divisible por 400. -/
def esBisiesto (anio : Nat) : Bool :=
  (anio % 4 == 0 && anio % 100 != 0) || anio % 400 == 0

/-- [LIVA 75] Días del mes `mes` del año `anio`, con la regla del año bisiesto. -/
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

/-- [LIVA 75.Uno.7, párrafo 3.º] Último día del mes de la fecha. -/
def ultimoDiaDelMes (f : Fecha) : Fecha :=
  { f with dia := diasDelMes f.anio f.mes }

/-- [LIVA 75.Uno.2, párrafo 2.º] [LIVA 75.Uno.7, párrafo 2.º] El 31 de diciembre del año de la fecha. -/
def treintaYUnoDeDiciembre (anio : Nat) : Fecha :=
  { anio := anio, mes := 12, dia := 31 }

/-- [LIVA 75.Uno.8] El día 15 del mes siguiente al de la fecha, con el salto de diciembre a enero del año
siguiente. -/
def diaQuinceDelMesSiguiente (f : Fecha) : Fecha :=
  if f.mes == 12 then { anio := f.anio + 1, mes := 1, dia := 15 }
  else { anio := f.anio, mes := f.mes + 1, dia := 15 }

/-- [LIVA 75.Uno.8.d)] El día siguiente a la fecha. -/
def diaSiguiente (f : Fecha) : Fecha :=
  { f with dia := f.dia + 1 }

example : esBisiesto 2024 = true := by decide
example : esBisiesto 1900 = false := by decide
example : esBisiesto 2000 = true := by decide
example : esBisiesto 2023 = false := by decide
example : diasDelMes 2024 2 = 29 := by decide
example : diasDelMes 2023 2 = 28 := by decide
example : diasDelMes 2025 4 = 30 := by decide
example : diasDelMes 2025 13 = 0 := by decide
example : ultimoDiaDelMes ⟨2025, 1, 10⟩ = ⟨2025, 1, 31⟩ := by decide
example : ultimoDiaDelMes ⟨2024, 2, 1⟩ = ⟨2024, 2, 29⟩ := by decide
example : diaQuinceDelMesSiguiente ⟨2025, 12, 20⟩ = ⟨2026, 1, 15⟩ := by decide
example : diaQuinceDelMesSiguiente ⟨2025, 6, 20⟩ = ⟨2025, 7, 15⟩ := by decide
example : treintaYUnoDeDiciembre 2025 = ⟨2025, 12, 31⟩ := by decide
example : diaSiguiente ⟨2025, 6, 30⟩ = ⟨2025, 6, 31⟩ := by decide

/-- [LIVA 75.Uno.8] El vencimiento del día 15 del mes siguiente a diciembre cae en enero del año
siguiente. -/
theorem diaQuinceDelMesSiguiente_diciembre (anio dia : Nat) :
    diaQuinceDelMesSiguiente ⟨anio, 12, dia⟩ = ⟨anio + 1, 1, 15⟩ := by
  simp [diaQuinceDelMesSiguiente]

/-- [LIVA 75.Uno.7, párrafo 3.º] El último día de un mes de treinta días es el día 30. -/
theorem ultimoDiaDeAbril (anio dia : Nat) :
    ultimoDiaDelMes ⟨anio, 4, dia⟩ = ⟨anio, 4, 30⟩ := by
  simp [ultimoDiaDelMes, diasDelMes]

/-- [LIVA 75] En un año bisiesto febrero tiene 29 días. -/
theorem febreroDeAnioBisiesto (anio : Nat) (h : esBisiesto anio = true) :
    diasDelMes anio 2 = 29 := by
  simp [diasDelMes, h]

/-- [LIVA 75] En un año no bisiesto febrero tiene 28 días. -/
theorem febreroDeAnioNoBisiesto (anio : Nat) (h : esBisiesto anio = false) :
    diasDelMes anio 2 = 28 := by
  simp [diasDelMes, h]

/-- [LIVA 75] Hechos que determinan el devengo del impuesto. -/
inductive HechoDevengo where
  /-- [LIVA 75.Uno.1] Puesta a disposición de los bienes al adquirente. -/
  | puestaADisposicionDelAdquirente
  /-- [LIVA 75.Uno.1, párrafo 2.º] Puesta en posesión de los bienes en las ventas con reserva de dominio,
  condición suspensiva, arrendamiento-venta o arrendamiento con cláusula de transferencia de la
  propiedad. -/
  | puestaEnPosesionDelAdquirente
  /-- [LIVA 75.Uno.2] Prestación, ejecución o efectiva realización de los servicios. -/
  | realizacionDelServicio
  /-- [LIVA 75.Uno.2, párrafo 2.º] El 31 de diciembre de cada año por la parte proporcional del servicio
  continuado. -/
  | treintaYUnoDeDiciembre
  /-- [LIVA 75.Uno.2, párrafo 3.º] Puesta a disposición de los bienes al dueño de la obra en las
  ejecuciones de obra con aportación de materiales. -/
  | puestaADisposicionAlDuenioDeLaObra
  /-- [LIVA 75.Uno.2 bis] Recepción de la obra por la Administración pública. -/
  | recepcionPorLaAdministracion
  /-- [LIVA 75.Uno.3] Entrega de los bienes por el comisionista en la comisión de venta. -/
  | entregaPorElComisionista
  /-- [LIVA 75.Uno.3, párrafo 2.º] Puesta a disposición del adquirente por quien recibió los bienes con
  valor estimado. -/
  | puestaADisposicionPorElReceptorDeLosBienes
  /-- [LIVA 75.Uno.4] Entrega de los bienes al comisionista en la comisión de compra. -/
  | entregaAlComisionista
  /-- [LIVA 75.Uno.5] Realización de las operaciones gravadas en el autoconsumo. -/
  | realizacionDelAutoconsumo
  /-- [LIVA 75.Uno.5.a)] Producción de las circunstancias que determinan la limitación o exclusión del
  derecho a la deducción. -/
  | circunstanciasQueLimitanLaDeduccion
  /-- [LIVA 75.Uno.5.b) y c)] El último día del año en que los bienes se destinan a operaciones sin
  derecho a deducción o en que se aplica la prorrata general. -/
  | ultimoDiaDelAnio
  /-- [LIVA 75.Uno.5.e)] Devengo de la entrega exenta. -/
  | devengoDeLaEntregaExenta
  /-- [LIVA 75.Uno.7, párrafo 1.º] Exigibilidad de la parte del precio que comprende cada percepción. -/
  | exigibilidadDeLaParteDelPrecio
  /-- [LIVA 75.Uno.7, párrafo 3.º] El último día de cada mes en los suministros del art. 25. -/
  | ultimoDiaDeCadaMes
  /-- [LIVA 75.Uno.8] El día 15 del mes siguiente al hecho que corresponda. -/
  | diaQuinceDelMesSiguiente
  /-- [LIVA 75.Uno.8, párrafo 2.º] Fecha de expedición de la factura anterior al día 15. -/
  | fechaDeExpedicionDeLaFactura
  /-- [LIVA 75.Uno.8.c)] Incumplimiento de las condiciones del art. 9 bis, apartado tres. -/
  | incumplimientoDeLasCondicionesDelArt9bisTres
  /-- [LIVA 75.Uno.8.d)] Día siguiente a la expiración del plazo de doce meses del art. 9 bis, apartado
  cuatro. -/
  | diaSiguienteAlTranscursoDeLosDoceMeses
  /-- [LIVA 75.Dos] Cobro total o parcial del precio en los pagos anticipados. -/
  | cobroDelPrecio
  /-- [LIVA 75.Tres] Aceptación del pago del cliente en las entregas del art. 8 bis. -/
  | aceptacionDelPagoDelCliente
  /-- [LIVA 77.Uno] Exigibilidad de los derechos de importación. -/
  | exigibilidadDeLosDerechosDeImportacion
  /-- [LIVA 77.Uno, párrafo 2.º] Abandono del régimen de depósito distinto del aduanero. -/
  | abandonoDelRegimenDeDepositoDistintoDelAduanero
  /-- [LIVA 77.Dos] Acaecimiento de las circunstancias del art. 19 en las operaciones asimiladas a las
  importaciones. -/
  | acaecimientoDeLasCircunstanciasDelArt19
  deriving Repr, DecidableEq

/-- [LIVA 75] Clase de operación cuyo devengo se determina. -/
inductive OperacionDevengo where
  /-- [LIVA 75.Uno.1] Entrega de bienes. -/
  | entregaDeBienes
  /-- [LIVA 75.Uno.2] Prestación de servicios. -/
  | prestacionDeServicios
  /-- [LIVA 75.Uno.2, párrafo 3.º] Ejecución de obra con aportación de materiales. -/
  | ejecucionDeObraConAportacionDeMateriales
  /-- [LIVA 75.Uno.2 bis] Ejecución de obra, con o sin aportación de materiales, para las
  Administraciones públicas. -/
  | ejecucionDeObraParaAdministracionesPublicas
  /-- [LIVA 75.Uno.3] Comisión de venta. -/
  | comisionDeVenta
  /-- [LIVA 75.Uno.3, párrafo 2.º] Comisión de venta de bienes muebles con valor estimado y obligación de
  procurar su venta. -/
  | comisionDeVentaDeBienesConValorEstimado
  /-- [LIVA 75.Uno.4] Comisión de compra. -/
  | comisionDeCompra
  /-- [LIVA 75.Uno.5] Autoconsumo. -/
  | autoconsumo
  /-- [LIVA 75.Uno.7] Arrendamientos, suministros y operaciones de tracto sucesivo o continuado. -/
  | tractoSucesivo
  /-- [LIVA 75.Uno.8] Entregas de bienes del art. 25 distintas de las del número 7.º. -/
  | entregaDelArt25
  /-- [LIVA 75.Tres] Entrega de bienes en los términos del art. 8 bis. -/
  | entregaDelArt8bis
  /-- [LIVA 76] Adquisición intracomunitaria de bienes. -/
  | adquisicionIntracomunitaria
  /-- [LIVA 77.Uno] Importación de bienes. -/
  | importacion
  /-- [LIVA 77.Dos] Operación asimilada a la importación del art. 19. -/
  | operacionAsimiladaAImportacion
  deriving Repr, DecidableEq

/-- [LIVA 75.Uno.8] Hecho que inicia el cómputo del día 15 del mes siguiente en las entregas del
art. 25: el inicio de la expedición ([LIVA 75.Uno.8.a)]), la puesta a disposición del art. 9 bis,
apartado dos ([LIVA 75.Uno.8.b)]), el incumplimiento de las condiciones del art. 9 bis, apartado tres
([LIVA 75.Uno.8.c)]) y la expiración del plazo de doce meses del art. 9 bis, apartado cuatro
([LIVA 75.Uno.8.d)]). -/
inductive HechoArt75UnoOcho where
  /-- [LIVA 75.Uno.8.a)] El mes en que se inicia la expedición o el transporte con destino al
    adquirente. -/
  | inicioDeLaExpedicion
  /-- [LIVA 75.Uno.8.b)] El mes en que los bienes se ponen a disposición del adquirente en las
    entregas del art. 9 bis, apartado dos. -/
  | puestaADisposicionDelArt9bisDos
  /-- [LIVA 75.Uno.8.c)] El incumplimiento de las condiciones del art. 9 bis, apartado tres. -/
  | incumplimientoDelArt9bisTres
  /-- [LIVA 75.Uno.8.d)] La expiración del plazo de doce meses del art. 9 bis, apartado cuatro. -/
  | transcursoDeLosDoceMesesDelArt9bisCuatro
  deriving Repr, DecidableEq

/-- [LIVA 75.Uno.5] Supuestos en que se devenga el autoconsumo del art. 9.Uno.1.º.d), párrafo 3.º, con
las letras a), b), c) y e) que figuran en el texto consolidado. -/
inductive SupuestoAutoconsumoArt9 where
  /-- Regla general del primer párrafo del número 5.º: cuando se efectúen las operaciones gravadas. -/
  | realizacionDeLaOperacionGravada
  /-- Letra a): cuando se produzcan las circunstancias que determinan la limitación o exclusión del
  derecho a la deducción. -/
  | limitacionOExclusionDeLaDeduccion
  /-- Letra b): el último día del año en que los bienes se destinen a operaciones que no originen el
  derecho a la deducción. -/
  | destinoAOperacionesSinDeduccion
  /-- Letra c): el último día del año en que sea de aplicación la regla de prorrata general. -/
  | prorrataGeneral
  /-- Letra e): cuando se produzca el devengo de la entrega exenta. -/
  | devengoDeLaEntregaExenta
  deriving Repr, DecidableEq

/-- [LIVA 75] Hechos de la operación relevantes para fijar el devengo. -/
structure DatosDevengo where
  /-- Venta con pacto de reserva de dominio, condición suspensiva, arrendamiento-venta o arrendamiento
  con cláusula de transferencia de la propiedad vinculante para ambas partes
  (art. 75.Uno.1.º, párrafo 2.º). -/
  reservaDeDominioOCondicionSuspensiva : Bool := false
  /-- El destinatario del servicio es el sujeto pasivo por los números 2.º y 3.º del art. 84.Uno
  (art. 75.Uno.2.º, párrafo 2.º). -/
  destinatarioSujetoPasivoArt84 : Bool := false
  /-- El servicio se lleva a cabo de forma continuada durante un plazo superior a un año
  (art. 75.Uno.2.º, párrafo 2.º). -/
  continuadoMasDeUnAnio : Bool := false
  /-- Durante ese período se producen pagos anticipados (art. 75.Uno.2.º, párrafo 2.º). -/
  pagosAnticipadosDuranteElPeriodo : Bool := false
  /-- La prestación es una ejecución de obra con aportación de materiales (art. 75.Uno.2.º,
  párrafo 3.º). -/
  ejecucionDeObraConAportacionDeMateriales : Bool := false
  /-- El suministro constituye una entrega de bienes del art. 25.Uno o Tres
  (art. 75.Uno.7.º, párrafo 3.º). -/
  suministroDelArt25 : Bool := false
  /-- Se ha pactado precio y se ha determinado el momento de su exigibilidad
  (art. 75.Uno.7.º, párrafo 1.º). -/
  exigibilidadDeterminada : Bool := false
  /-- La exigibilidad se ha establecido con una periodicidad superior a un año natural
  (art. 75.Uno.7.º, párrafo 2.º). -/
  periodicidadSuperiorAUnAnio : Bool := false
  /-- La exigibilidad se ha establecido con una periodicidad superior a un mes natural
  (art. 75.Uno.7.º, párrafo 3.º). -/
  periodicidadSuperiorAUnMes : Bool := false
  /-- Se ha cobrado total o parcialmente el precio antes de la realización del hecho imponible
  (art. 75.Dos). -/
  pagoAnticipadoCobrado : Bool := false
  /-- Se ha expedido factura antes del día 15 del mes siguiente (art. 75.Uno.8.º, párrafo 2.º). -/
  facturaExpedidaAntesDelDiaQuince : Bool := false
  /-- Hecho que inicia el cómputo en las entregas del art. 25 (art. 75.Uno.8.º). -/
  hechoDelArt25 : HechoArt75UnoOcho := .inicioDeLaExpedicion
  /-- Supuesto de autoconsumo aplicable (art. 75.Uno.5.º). -/
  supuestoAutoconsumo : SupuestoAutoconsumoArt9 := .realizacionDeLaOperacionGravada
  deriving Repr, DecidableEq

/-- [LIVA 75.Uno.1] Devengo de las entregas de bienes: cuando tenga lugar su puesta a disposición del
adquirente o cuando se efectúen conforme a la legislación que les sea aplicable; y, en las ventas con
pacto de reserva de dominio o cualquier otra condición suspensiva, en el arrendamiento-venta de bienes o
en el arrendamiento con cláusula de transferencia de la propiedad vinculante para ambas partes, cuando los
bienes se pongan en posesión del adquirente. -/
def devengoEntregaDeBienes (d : DatosDevengo) : HechoDevengo :=
  if d.reservaDeDominioOCondicionSuspensiva then .puestaEnPosesionDelAdquirente
  else .puestaADisposicionDelAdquirente

/-- [LIVA 75.Uno.2] Devengo de las prestaciones de servicios: cuando se presten, ejecuten o efectúen las
operaciones gravadas; en los servicios en que el destinatario sea el sujeto pasivo por los números 2.º y
3.º del art. 84.Uno, se lleven a cabo de forma continuada durante un plazo superior a un año y no den
lugar a pagos anticipados durante ese período, el 31 de diciembre de cada año por la parte proporcional
del período transcurrido ([LIVA 75.Uno.2, párrafo 2.º]); y, por excepción de los párrafos anteriores, en
las ejecuciones de obra con aportación de materiales, cuando los bienes se pongan a disposición del dueño
de la obra ([LIVA 75.Uno.2, párrafo 3.º]). -/
def devengoPrestacionDeServicios (d : DatosDevengo) : HechoDevengo :=
  if d.ejecucionDeObraConAportacionDeMateriales then .puestaADisposicionAlDuenioDeLaObra
  else if d.destinatarioSujetoPasivoArt84 && d.continuadoMasDeUnAnio &&
      !d.pagosAnticipadosDuranteElPeriodo then
    .treintaYUnoDeDiciembre
  else .realizacionDelServicio

/-- [LIVA 75.Uno.5] Devengo del autoconsumo: la letra a) lo sitúa cuando se producen las circunstancias
que limitan o excluyen la deducción, las letras b) y c) el último día del año y la letra e) cuando se
devenga la entrega exenta. -/
def devengoAutoconsumo (s : SupuestoAutoconsumoArt9) : HechoDevengo :=
  match s with
  | .realizacionDeLaOperacionGravada => .realizacionDelAutoconsumo
  | .limitacionOExclusionDeLaDeduccion => .circunstanciasQueLimitanLaDeduccion
  | .destinoAOperacionesSinDeduccion => .ultimoDiaDelAnio
  | .prorrataGeneral => .ultimoDiaDelAnio
  | .devengoDeLaEntregaExenta => .devengoDeLaEntregaExenta

/-- [LIVA 75.Uno.7] Devengo de los arrendamientos, suministros y operaciones de tracto sucesivo o
continuado: cuando resulte exigible la parte del precio que comprenda cada percepción
([LIVA 75.Uno.7, párrafo 1.º]); si no se ha pactado precio, no se ha determinado el momento de su
exigibilidad o este se ha establecido con periodicidad superior a un año natural, el 31 de diciembre de
cada año por la parte proporcional ([LIVA 75.Uno.7, párrafo 2.º]); y, en los suministros que constituyan
entregas del art. 25.Uno o Tres, el último día de cada mes cuando no haya precio pactado, no se haya
determinado su exigibilidad o esta tenga periodicidad superior a un mes natural
([LIVA 75.Uno.7, párrafo 3.º]). Se exceptúan las operaciones del párrafo segundo del número 1.º
([LIVA 75.Uno.7, párrafo 4.º]), que devengan conforme a ese párrafo: cuando los bienes se pongan en
posesión del adquirente. -/
def devengoTractoSucesivo (d : DatosDevengo) : HechoDevengo :=
  if d.reservaDeDominioOCondicionSuspensiva then .puestaEnPosesionDelAdquirente
  else if d.suministroDelArt25 then
    if d.exigibilidadDeterminada && !d.periodicidadSuperiorAUnMes then .exigibilidadDeLaParteDelPrecio
    else .ultimoDiaDeCadaMes
  else
    if d.exigibilidadDeterminada && !d.periodicidadSuperiorAUnAnio then
      .exigibilidadDeLaParteDelPrecio
    else .treintaYUnoDeDiciembre

/-- [LIVA 75.Uno.8] Devengo de las entregas del art. 25: el día 15 del mes siguiente al hecho que
corresponda —el inicio de la expedición o la puesta a disposición del art. 9 bis, apartado dos—, salvo que
se haya expedido factura antes, en cuyo caso devengan en la fecha de la factura; y, en los supuestos de
las letras c) y d), en el momento del incumplimiento y el día siguiente a la expiración del plazo de doce
meses. -/
def devengoEntregaDelArt25 (d : DatosDevengo) : HechoDevengo :=
  match d.hechoDelArt25 with
  | .incumplimientoDelArt9bisTres => .incumplimientoDeLasCondicionesDelArt9bisTres
  | .transcursoDeLosDoceMesesDelArt9bisCuatro => .diaSiguienteAlTranscursoDeLosDoceMeses
  | _ =>
    if d.facturaExpedidaAntesDelDiaQuince then .fechaDeExpedicionDeLaFactura
    else .diaQuinceDelMesSiguiente

/-- [LIVA 75.Dos] [LIVA 76] [LIVA 77] ¿Procede el devengo por el cobro de pagos anticipados? Se aplica a
las operaciones sujetas a gravamen que originen pagos anticipados anteriores a la realización del hecho
imponible, salvo en las entregas de bienes del art. 25 y en las adquisiciones intracomunitarias, respecto
de las que el art. 76 declara inaplicable el apartado dos del art. 75, y salvo en las importaciones y
operaciones asimiladas a las importaciones, que se devengan por el art. 77, en el Capítulo III del
Título IV, y no por el apartado dos del art. 75, que se encuentra en el Capítulo I. -/
def devengoPorPagoAnticipado (o : OperacionDevengo) (d : DatosDevengo) : Bool :=
  d.pagoAnticipadoCobrado && !(o == .entregaDelArt25) && !(o == .adquisicionIntracomunitaria) &&
    !(o == .importacion) && !(o == .operacionAsimiladaAImportacion)

/-- [LIVA 75.Uno.8] Fecha del devengo de la entrega del art. 25 a partir de la fecha del hecho que inicia
el cómputo y de la fecha de la factura: el día 15 del mes siguiente o, si la factura se expidió antes, la
fecha de la factura. -/
def fechaDevengoEntregaDelArt25 (hecho factura : Fecha) (facturaExpedidaAntes : Bool) : Fecha :=
  if facturaExpedidaAntes then factura else diaQuinceDelMesSiguiente hecho

/-- [LIVA 75.Uno.8] Si se expide factura antes del día 15, el devengo se produce en la fecha de la
factura. -/
theorem fechaDevengoEntregaDelArt25_conFactura (hecho factura : Fecha) :
    fechaDevengoEntregaDelArt25 hecho factura true = factura :=
  ite_true factura (diaQuinceDelMesSiguiente hecho)

/-- [LIVA 75.Uno.8] Sin factura anterior, el devengo se produce el día 15 del mes siguiente. -/
theorem fechaDevengoEntregaDelArt25_sinFactura (hecho factura : Fecha) :
    fechaDevengoEntregaDelArt25 hecho factura false = diaQuinceDelMesSiguiente hecho :=
  ite_false factura (diaQuinceDelMesSiguiente hecho)

/-- [LIVA 75.Uno.8] Una entrega del art. 25 cuyo transporte se inicia el 20 de diciembre de 2025 devenga el
15 de enero de 2026. -/
theorem devengoDeDiciembre_pasaAEnero :
    fechaDevengoEntregaDelArt25 ⟨2025, 12, 20⟩ ⟨2025, 12, 21⟩ false = ⟨2026, 1, 15⟩ := by decide

/-- [LIVA 75] Momento del devengo según la clase de operación y los hechos de la operación: en primer
lugar, las entregas del art. 8 bis ([LIVA 75.Tres]), que prevalecen por su «no obstante lo dispuesto en los
apartados anteriores» y devengan con la aceptación del pago del cliente; después, los pagos anticipados del
apartado dos ([LIVA 75.Dos]); y, en su defecto, la regla de cada número del apartado uno. -/
def devengo (o : OperacionDevengo) (d : DatosDevengo) : HechoDevengo :=
  if o == .entregaDelArt8bis then .aceptacionDelPagoDelCliente
  else if devengoPorPagoAnticipado o d then .cobroDelPrecio
  else
    match o with
    | .entregaDeBienes => devengoEntregaDeBienes d
    | .prestacionDeServicios => devengoPrestacionDeServicios d
    | .ejecucionDeObraConAportacionDeMateriales => .puestaADisposicionAlDuenioDeLaObra
    | .ejecucionDeObraParaAdministracionesPublicas => .recepcionPorLaAdministracion
    | .comisionDeVenta => .entregaPorElComisionista
    | .comisionDeVentaDeBienesConValorEstimado => .puestaADisposicionPorElReceptorDeLosBienes
    | .comisionDeCompra => .entregaAlComisionista
    | .autoconsumo => devengoAutoconsumo d.supuestoAutoconsumo
    | .tractoSucesivo => devengoTractoSucesivo d
    | .entregaDelArt25 => devengoEntregaDelArt25 d
    | .entregaDelArt8bis => .aceptacionDelPagoDelCliente
    | .adquisicionIntracomunitaria => devengoEntregaDeBienes d
    | .importacion => .exigibilidadDeLosDerechosDeImportacion
    | .operacionAsimiladaAImportacion => .acaecimientoDeLasCircunstanciasDelArt19

/-- Datos de una prestación de servicios continuada por más de un año en la que el destinatario es el
sujeto pasivo del art. 84.Uno, sin pagos anticipados (art. 75.Uno.2.º, párrafo 2.º). -/
def servicioContinuadoSinPagosAnticipados : DatosDevengo := {
  destinatarioSujetoPasivoArt84 := true
  continuadoMasDeUnAnio := true
}

/-- Datos de un suministro mensual del art. 25.Uno con precio pactado y exigibilidad mensual
(art. 75.Uno.7.º, párrafo 1.º). -/
def suministroMensualDelArt25ConExigibilidad : DatosDevengo := {
  suministroDelArt25 := true
  exigibilidadDeterminada := true
}

/-- Datos de un suministro del art. 25.Uno con precio no determinado (art. 75.Uno.7.º, párrafo 3.º). -/
def suministroDelArt25SinPrecioDeterminado : DatosDevengo := {
  suministroDelArt25 := true
}

example : devengo .entregaDeBienes {} = .puestaADisposicionDelAdquirente := by decide
example : devengo .entregaDeBienes { reservaDeDominioOCondicionSuspensiva := true } = .puestaEnPosesionDelAdquirente := by decide
example : devengo .prestacionDeServicios {} = .realizacionDelServicio := by decide
example : devengo .prestacionDeServicios servicioContinuadoSinPagosAnticipados = .treintaYUnoDeDiciembre := by decide
example : devengo .prestacionDeServicios {
    servicioContinuadoSinPagosAnticipados with
    pagosAnticipadosDuranteElPeriodo := true } = .realizacionDelServicio := by decide
example : devengo .ejecucionDeObraConAportacionDeMateriales {} = .puestaADisposicionAlDuenioDeLaObra := by decide
example : devengo .ejecucionDeObraParaAdministracionesPublicas {} = .recepcionPorLaAdministracion := by decide
example : devengo .comisionDeVenta {} = .entregaPorElComisionista := by decide
example : devengo .comisionDeVentaDeBienesConValorEstimado {} = .puestaADisposicionPorElReceptorDeLosBienes := by decide
example : devengo .comisionDeCompra {} = .entregaAlComisionista := by decide
example : devengo .autoconsumo {} = .realizacionDelAutoconsumo := by decide
example : devengo .autoconsumo { supuestoAutoconsumo := .limitacionOExclusionDeLaDeduccion } = .circunstanciasQueLimitanLaDeduccion := by decide
example : devengo .autoconsumo { supuestoAutoconsumo := .destinoAOperacionesSinDeduccion } = .ultimoDiaDelAnio := by decide
example : devengo .autoconsumo { supuestoAutoconsumo := .prorrataGeneral } = .ultimoDiaDelAnio := by decide
example : devengo .autoconsumo { supuestoAutoconsumo := .devengoDeLaEntregaExenta } = .devengoDeLaEntregaExenta := by decide
example : devengo .tractoSucesivo {} = .treintaYUnoDeDiciembre := by decide
example : devengo .tractoSucesivo { exigibilidadDeterminada := true } = .exigibilidadDeLaParteDelPrecio := by decide
example : devengo .tractoSucesivo {
    exigibilidadDeterminada := true,
    periodicidadSuperiorAUnAnio := true } = .treintaYUnoDeDiciembre := by decide
example : devengo .tractoSucesivo suministroMensualDelArt25ConExigibilidad = .exigibilidadDeLaParteDelPrecio := by decide
example : devengo .tractoSucesivo suministroDelArt25SinPrecioDeterminado = .ultimoDiaDeCadaMes := by decide
example : devengo .tractoSucesivo {
    suministroDelArt25 := true,
    exigibilidadDeterminada := true,
    periodicidadSuperiorAUnMes := true } = .ultimoDiaDeCadaMes := by decide
example : devengo .entregaDelArt25 {} = .diaQuinceDelMesSiguiente := by decide
example : devengo .entregaDelArt25 { facturaExpedidaAntesDelDiaQuince := true } = .fechaDeExpedicionDeLaFactura := by decide
example : devengo .entregaDelArt25 { hechoDelArt25 := .incumplimientoDelArt9bisTres } = .incumplimientoDeLasCondicionesDelArt9bisTres := by decide
example : devengo .entregaDelArt25 { hechoDelArt25 := .transcursoDeLosDoceMesesDelArt9bisCuatro } = .diaSiguienteAlTranscursoDeLosDoceMeses := by decide
example : devengo .entregaDelArt8bis {} = .aceptacionDelPagoDelCliente := by decide
example : devengo .importacion {} = .exigibilidadDeLosDerechosDeImportacion := by decide
example : devengo .operacionAsimiladaAImportacion {} = .acaecimientoDeLasCircunstanciasDelArt19 := by decide
example : devengo .entregaDeBienes { pagoAnticipadoCobrado := true } = .cobroDelPrecio := by decide
example : devengo .entregaDelArt25 { pagoAnticipadoCobrado := true } = .diaQuinceDelMesSiguiente := by decide
example : devengo .adquisicionIntracomunitaria { pagoAnticipadoCobrado := true } = .puestaADisposicionDelAdquirente := by decide
example : devengo .importacion { pagoAnticipadoCobrado := true } = .exigibilidadDeLosDerechosDeImportacion := by decide
example : devengo .operacionAsimiladaAImportacion { pagoAnticipadoCobrado := true } = .acaecimientoDeLasCircunstanciasDelArt19 := by decide
example : devengo .entregaDelArt8bis { pagoAnticipadoCobrado := true } = .aceptacionDelPagoDelCliente := by decide

/-- [LIVA 75.Uno.1] La entrega de bienes devenga con la puesta a disposición, y con la puesta en posesión
cuando media reserva de dominio o condición suspensiva. -/
theorem devengo_entregaDeBienes (d : DatosDevengo)
    (hpa : d.pagoAnticipadoCobrado = false) (hres : d.reservaDeDominioOCondicionSuspensiva = false) :
    devengo .entregaDeBienes d = .puestaADisposicionDelAdquirente := by
  simp [devengo, devengoPorPagoAnticipado, devengoEntregaDeBienes, hpa, hres]

/-- [LIVA 75.Uno.1] En la venta con reserva de dominio el devengo se traslada a la puesta en posesión de
los bienes. -/
theorem devengo_entregaConReservaDeDominio (d : DatosDevengo)
    (hpa : d.pagoAnticipadoCobrado = false) (hres : d.reservaDeDominioOCondicionSuspensiva = true) :
    devengo .entregaDeBienes d = .puestaEnPosesionDelAdquirente := by
  simp [devengo, devengoPorPagoAnticipado, devengoEntregaDeBienes, hpa, hres]

/-- [LIVA 75.Uno.1] Ninguna de las dos lecturas del número 1.º sitúa el devengo de la entrega en el cobro
del precio: el devengo por pagos anticipados lo añade el apartado dos, que no forma parte de este número. -/
theorem devengoEntregaDeBienes_noEsCobroDelPrecio (d : DatosDevengo) :
    devengoEntregaDeBienes d ≠ .cobroDelPrecio := by
  unfold devengoEntregaDeBienes
  split <;> intro h <;> cases h

/-- [LIVA 75.Dos] El cobro de un pago anticipado hace devengar el impuesto en el momento del cobro, por los
importes efectivamente percibidos, salvo en las entregas del art. 25, en las adquisiciones
intracomunitarias ([LIVA 76]), en las importaciones y operaciones asimiladas a las importaciones
([LIVA 77], Capítulo III del Título IV) y en las entregas del art. 8 bis, que devengan con la aceptación
del pago del cliente por el apartado tres ([LIVA 75.Tres]). -/
theorem devengo_pagoAnticipado (o : OperacionDevengo) (d : DatosDevengo)
    (h : d.pagoAnticipadoCobrado = true) (h25 : ¬ o = .entregaDelArt25)
    (haib : ¬ o = .adquisicionIntracomunitaria) (himp : ¬ o = .importacion)
    (hasim : ¬ o = .operacionAsimiladaAImportacion) (h8 : ¬ o = .entregaDelArt8bis) :
    devengo o d = .cobroDelPrecio := by
  have ho : devengoPorPagoAnticipado o d = true := by
    simp [devengoPorPagoAnticipado, h, h25, haib, himp, hasim]
  have h8' : (o == .entregaDelArt8bis) = false := by
    cases o <;> simp_all
  simp [devengo, ho, h8']

/-- [LIVA 75.Dos, párrafo 2.º] El devengo por pagos anticipados no se aplica a las entregas del art. 25: en
ellas rige el día 15 del mes siguiente. -/
theorem devengo_entregaDelArt25_ignoraElPagoAnticipado :
    devengo .entregaDelArt25 { pagoAnticipadoCobrado := true } = .diaQuinceDelMesSiguiente := by decide

/-- [LIVA 75.Dos] [LIVA 77] El devengo por pagos anticipados es una regla del Capítulo I del Título IV y no
alcanza a las importaciones ni a las operaciones asimiladas a las importaciones, que se devengan por el
art. 77: el cobro de un anticipo no adelanta su devengo. -/
theorem devengoPorPagoAnticipado_noAlcanzaLasImportaciones (d : DatosDevengo) :
    devengoPorPagoAnticipado .importacion d = false ∧
      devengoPorPagoAnticipado .operacionAsimiladaAImportacion d = false := by
  constructor <;> (unfold devengoPorPagoAnticipado; cases h : d.pagoAnticipadoCobrado <;> rfl)

/-- [LIVA 77.Uno] La importación devenga con la exigibilidad de los derechos de importación aunque se haya
cobrado un pago anticipado: no se le aplica el art. 75.Dos. -/
theorem devengo_importacion_ignoraElPagoAnticipado :
    devengo .importacion { pagoAnticipadoCobrado := true } =
      .exigibilidadDeLosDerechosDeImportacion := by decide

/-- [LIVA 77.Dos] La operación asimilada a la importación devenga cuando acaecen las circunstancias del
art. 19 aunque se haya cobrado un pago anticipado: no se le aplica el art. 75.Dos. -/
theorem devengo_operacionAsimilada_ignoraElPagoAnticipado :
    devengo .operacionAsimiladaAImportacion { pagoAnticipadoCobrado := true } =
      .acaecimientoDeLasCircunstanciasDelArt19 := by decide

/-- [LIVA 75.Tres] El apartado tres prevalece sobre el apartado dos por su «no obstante lo dispuesto en los
apartados anteriores»: la entrega del art. 8 bis devenga con la aceptación del pago del cliente y no con el
cobro del pago anticipado. -/
theorem devengo_entregaArt8bis_prevaleceSobreElPagoAnticipado :
    devengo .entregaDelArt8bis { pagoAnticipadoCobrado := true } = .aceptacionDelPagoDelCliente :=
  by decide

/-- [LIVA 75.Tres] [LIVA 75.Dos] El resultado de la entrega del art. 8 bis con anticipo es distinto del de
la entrega ordinaria con anticipo: la prevalencia del apartado tres cambia el hecho que se toma en cuenta. -/
theorem devengo_entregaArt8bis_noEsElCobroDelAnticipo :
    devengo .entregaDelArt8bis { pagoAnticipadoCobrado := true } ≠
      devengo .entregaDeBienes { pagoAnticipadoCobrado := true } := by decide

/-- [LIVA 75.Uno.2, párrafo 2.º] El servicio continuado por más de un año al sujeto pasivo del art. 84.Uno
devenga el 31 de diciembre de cada año. -/
theorem devengo_servicioContinuado (d : DatosDevengo)
    (h : d.destinatarioSujetoPasivoArt84 = true) (hc : d.continuadoMasDeUnAnio = true)
    (hp : d.pagosAnticipadosDuranteElPeriodo = false) (hpa : d.pagoAnticipadoCobrado = false)
    (heo : d.ejecucionDeObraConAportacionDeMateriales = false) :
    devengo .prestacionDeServicios d = .treintaYUnoDeDiciembre := by
  simp [devengo, devengoPorPagoAnticipado, devengoPrestacionDeServicios, h, hc, hp, hpa, heo]

/-- [LIVA 75.Uno.2, párrafo 2.º] Si hay pagos anticipados durante el período, el devengo vuelve a la regla
general de la prestación del servicio. -/
theorem devengo_servicioContinuadoConPagosAnticipados (d : DatosDevengo)
    (h : d.destinatarioSujetoPasivoArt84 = true) (hc : d.continuadoMasDeUnAnio = true)
    (hp : d.pagosAnticipadosDuranteElPeriodo = true) (hpa : d.pagoAnticipadoCobrado = false)
    (heo : d.ejecucionDeObraConAportacionDeMateriales = false) :
    devengo .prestacionDeServicios d = .realizacionDelServicio := by
  simp [devengo, devengoPorPagoAnticipado, devengoPrestacionDeServicios, h, hc, hp, hpa, heo]

/-- [LIVA 75.Uno.2, párrafo 3.º] La ejecución de obra con aportación de materiales devenga cuando los
bienes se ponen a disposición del dueño de la obra, tanto si se declara por la clase de operación como si
se declara por el hecho de la prestación. -/
theorem devengo_ejecucionDeObraConMateriales :
    devengo .prestacionDeServicios { ejecucionDeObraConAportacionDeMateriales := true } =
      devengo .ejecucionDeObraConAportacionDeMateriales {} := by decide

/-- [LIVA 75.Uno.2, párrafo 3.º] La ejecución de obra con aportación de materiales no se somete al devengo
del 31 de diciembre aunque se trate de un servicio continuado al sujeto pasivo del art. 84.Uno. -/
theorem devengo_ejecucionDeObraConMateriales_noTreintaYUnoDeDiciembre :
    devengo .prestacionDeServicios { servicioContinuadoSinPagosAnticipados with
      ejecucionDeObraConAportacionDeMateriales := true } = .puestaADisposicionAlDuenioDeLaObra :=
  by decide

/-- [LIVA 75.Uno.5.b) y c)] Las letras b) y c) del número 5.º comparten el mismo momento de devengo: el
último día del año. -/
theorem devengo_autoconsumoSinDeduccionYProrrata :
    devengoAutoconsumo .destinoAOperacionesSinDeduccion =
      devengoAutoconsumo .prorrataGeneral := rfl

/-- [LIVA 75.Uno.7, párrafo 1.º] En las operaciones de tracto sucesivo con precio exigible devenga la parte
del precio que comprende cada percepción. -/
theorem devengo_tractoSucesivoExigible (d : DatosDevengo) (h : d.exigibilidadDeterminada = true)
    (hp : d.periodicidadSuperiorAUnAnio = false) (hs : d.suministroDelArt25 = false)
    (hpa : d.pagoAnticipadoCobrado = false)
    (hres : d.reservaDeDominioOCondicionSuspensiva = false) :
    devengo .tractoSucesivo d = .exigibilidadDeLaParteDelPrecio := by
  simp [devengo, devengoPorPagoAnticipado, devengoTractoSucesivo, h, hp, hs, hpa, hres]

/-- [LIVA 75.Uno.7, párrafo 2.º] Sin precio pactado, sin exigibilidad determinada o con periodicidad
superior al año, el devengo se produce el 31 de diciembre de cada año. -/
theorem devengo_tractoSucesivo_sinPrecio (d : DatosDevengo)
    (h : d.exigibilidadDeterminada = false) (hs : d.suministroDelArt25 = false)
    (hpa : d.pagoAnticipadoCobrado = false)
    (hres : d.reservaDeDominioOCondicionSuspensiva = false) :
    devengo .tractoSucesivo d = .treintaYUnoDeDiciembre := by
  simp [devengo, devengoPorPagoAnticipado, devengoTractoSucesivo, h, hs, hpa, hres]

/-- [LIVA 75.Uno.7, párrafo 3.º] En los suministros del art. 25 sin precio determinado el devengo se
produce el último día de cada mes, no el 31 de diciembre. -/
theorem devengo_suministroArt25_ultimoDiaDeCadaMes :
    devengo .tractoSucesivo suministroDelArt25SinPrecioDeterminado = .ultimoDiaDeCadaMes := by decide

/-- [LIVA 75.Uno.7, párrafo 4.º] La excepción de las operaciones del párrafo segundo del número 1.º hace
que las ventas con reserva de dominio no sigan la regla del tracto sucesivo y devenguen cuando los bienes
se pongan en posesión del adquirente. -/
theorem devengo_tractoSucesivoConReservaDeDominio :
    devengo .tractoSucesivo { reservaDeDominioOCondicionSuspensiva := true } =
      .puestaEnPosesionDelAdquirente := by decide

/-- [LIVA 75.Uno.8] La entrega del art. 25 devenga el día 15 del mes siguiente al inicio de la expedición. -/
theorem devengo_entregaArt25_diaQuince :
    devengo .entregaDelArt25 { hechoDelArt25 := .inicioDeLaExpedicion } =
      .diaQuinceDelMesSiguiente := by decide

/-- [LIVA 75.Uno.8, párrafo 2.º] Si se expide factura antes del día 15, el devengo se traslada a la fecha
de la factura. -/
theorem devengo_entregaArt25_fechaDeLaFactura :
    devengo .entregaDelArt25 { facturaExpedidaAntesDelDiaQuince := true } =
      .fechaDeExpedicionDeLaFactura := by decide

/-- [LIVA 75.Uno.8] Ninguna de las reglas del número 8.º sitúa el devengo de la entrega del art. 25 en el
cobro del precio: el día 15, la fecha de la factura, el incumplimiento del art. 9 bis y la expiración de los
doce meses son hechos distintos del cobro. -/
theorem devengoEntregaDelArt25_noEsCobroDelPrecio (d : DatosDevengo) :
    devengoEntregaDelArt25 d ≠ .cobroDelPrecio := by
  unfold devengoEntregaDelArt25
  split <;> (try split) <;> intro h <;> cases h

/-- [LIVA 75.Tres] En las entregas del art. 8 bis el devengo se produce con la aceptación del pago del
cliente, tanto en la entrega a favor del empresario que facilita la venta como en la efectuada por él. -/
theorem devengo_entregaArt8bis :
    devengo .entregaDelArt8bis {} = .aceptacionDelPagoDelCliente := by decide

/-! ## Artículo 76. Devengo en las adquisiciones intracomunitarias de bienes -/

/-- [LIVA 76] En las adquisiciones intracomunitarias de bienes el impuesto se devenga en el momento en que
se consideren efectuadas las entregas de bienes similares conforme al art. 75: si la entrega similar es una
entrega del art. 25, devenga el día 15 del mes siguiente al hecho que inicia el cómputo —o en la fecha de la
factura expedida antes— ([LIVA 75.Uno.8.º]) con el criterio `devengoAIBUsaReglaDelDia15`, y en otro caso
devenga con la puesta a disposición ([LIVA 75.Uno.1.º]). Nunca se le aplica el devengo por pagos
anticipados ([LIVA 76, párrafo 2.º]). -/
def devengoAIB (d : DatosDevengo) (c : Criterios := {}) : HechoDevengo :=
  if c.devengoAIBUsaReglaDelDia15 && d.suministroDelArt25 then devengoEntregaDelArt25 d
  else devengoEntregaDeBienes d

example : devengoAIB {} = .puestaADisposicionDelAdquirente := by decide
example : devengoAIB { suministroDelArt25 := true } { devengoAIBUsaReglaDelDia15 := true } =
  .diaQuinceDelMesSiguiente := by decide
example : devengoAIB { suministroDelArt25 := true } { devengoAIBUsaReglaDelDia15 := false } =
  .puestaADisposicionDelAdquirente := by decide
example : devengoAIB { suministroDelArt25 := true, facturaExpedidaAntesDelDiaQuince := true }
  { devengoAIBUsaReglaDelDia15 := true } = .fechaDeExpedicionDeLaFactura := by decide
example : devengoAIB { suministroDelArt25 := true, hechoDelArt25 := .incumplimientoDelArt9bisTres }
  { devengoAIBUsaReglaDelDia15 := true } = .incumplimientoDeLasCondicionesDelArt9bisTres := by decide

/-- [LIVA 76] Si la entrega similar no es una entrega del art. 25, la adquisición intracomunitaria devenga
cuando devengaría esa entrega de bienes: con la puesta a disposición y, si media reserva de dominio o
condición suspensiva, con la puesta en posesión ([LIVA 75.Uno.1.º]). -/
theorem devengoAIB_comoLaEntregaSimilar (d : DatosDevengo) (c : Criterios)
    (h : d.suministroDelArt25 = false) :
    devengoAIB d c = devengoEntregaDeBienes d := by
  simp [devengoAIB, h]

/-- [LIVA 76] [LIVA 75.Uno.8.º] Si la entrega similar es una entrega del art. 25 y se lee la remisión al
número 8.º, la adquisición intracomunitaria devenga el día 15 del mes siguiente —o en la fecha de la factura
anterior— y no con la puesta a disposición. -/
theorem devengoAIB_ventaADistanciaDiaQuince (d : DatosDevengo)
    (h : d.suministroDelArt25 = true) :
    devengoAIB d { devengoAIBUsaReglaDelDia15 := true } = devengoEntregaDelArt25 d := by
  simp [devengoAIB, h]

/-- [LIVA 76] [LIVA 75.Uno.1.º] Con la lectura contraria, la adquisición intracomunitaria devenga con la
puesta a disposición aunque la entrega similar sea una entrega del art. 25. -/
theorem devengoAIB_sinRemisionAlDiaQuince (d : DatosDevengo)
    (h : d.suministroDelArt25 = true) :
    devengoAIB d { devengoAIBUsaReglaDelDia15 := false } = devengoEntregaDeBienes d := by
  simp [devengoAIB, h]

/-- [LIVA 76] [LIVA 75.Uno.8.º] El criterio cambia el resultado: la adquisición intracomunitaria que
corresponde a una venta a distancia devenga el día 15 del mes siguiente con una lectura y con la puesta a
disposición con la otra. -/
theorem devengoAIB_criterioCambiaElResultado :
    devengoAIB { suministroDelArt25 := true } { devengoAIBUsaReglaDelDia15 := true } ≠
      devengoAIB { suministroDelArt25 := true } { devengoAIBUsaReglaDelDia15 := false } := by decide

/-- [LIVA 76] [LIVA 75.Uno.8.º] La adquisición intracomunitaria correspondiente a una venta a distancia
cuyo transporte se inicia el 20 de diciembre de 2025 devenga el 15 de enero de 2026, no con la puesta a
disposición del art. 75.Uno.1.º. -/
theorem devengoAIB_ventaADistancia_diaQuinceDeEnero :
    devengoAIB { suministroDelArt25 := true, hechoDelArt25 := .inicioDeLaExpedicion } =
        .diaQuinceDelMesSiguiente ∧
      fechaDevengoEntregaDelArt25 ⟨2025, 12, 20⟩ ⟨2025, 12, 21⟩ false = ⟨2026, 1, 15⟩ :=
  ⟨by decide, by decide⟩

/-- [LIVA 76, párrafo 2.º] En las adquisiciones intracomunitarias no se aplica el devengo por pagos
anticipados del art. 75.Dos: el resultado no cambia aunque se haya cobrado un anticipo. -/
theorem devengoAIB_ignoraLosPagosAnticipados (d : DatosDevengo) :
    devengoAIB { d with pagoAnticipadoCobrado := true } = devengoAIB d := rfl

/-- [LIVA 76, párrafo 2.º] La adquisición intracomunitaria no devenga nunca por el cobro de un pago
anticipado: ninguna de las dos reglas del art. 75 a las que remite la sitúa en ese momento. -/
theorem devengoAIB_nuncaEsCobroDelPrecio (d : DatosDevengo) (c : Criterios) :
    devengoAIB d c ≠ .cobroDelPrecio := by
  unfold devengoAIB
  split
  · exact devengoEntregaDelArt25_noEsCobroDelPrecio d
  · exact devengoEntregaDeBienes_noEsCobroDelPrecio d

/-- [LIVA 76, párrafo 2.º] El devengo de la adquisición intracomunitaria no se adelanta por el cobro de un
pago anticipado: no se le aplica el art. 75.Dos. -/
theorem devengo_adquisicionIntracomunitaria_ignoraPagosAnticipados :
    devengo .adquisicionIntracomunitaria { pagoAnticipadoCobrado := true } =
      .puestaADisposicionDelAdquirente := by decide

/-- [LIVA 76] La adquisición intracomunitaria de bienes con reserva de dominio devenga con la puesta en
posesión, igual que la entrega similar. -/
theorem devengoAIB_conReservaDeDominio :
    devengoAIB { reservaDeDominioOCondicionSuspensiva := true } = .puestaEnPosesionDelAdquirente :=
  by decide

/-! ## Artículo 77. Devengo en las importaciones -/

/-- [LIVA 77.Uno] En las importaciones de bienes el devengo se produce en el momento en que hubiera tenido
lugar el devengo de los derechos de importación, de acuerdo con la legislación aduanera,
independientemente de que las importaciones estén o no sujetas a ellos; y, en el abandono del régimen de
depósito distinto del aduanero, en el momento en que tenga lugar el abandono. -/
def devengoImportacion (sujetaADerechosDeImportacion : Bool) (abandonoDelDeposito : Bool) :
    HechoDevengo :=
  if abandonoDelDeposito then .abandonoDelRegimenDeDepositoDistintoDelAduanero
  else if sujetaADerechosDeImportacion then .exigibilidadDeLosDerechosDeImportacion
  else .exigibilidadDeLosDerechosDeImportacion

/-- [LIVA 77.Uno] El devengo de la importación es el mismo esté o no sujeta a derechos de importación: el
precepto lo desliga expresamente. -/
theorem devengoImportacion_independienteDeLosDerechos (abandonoDelDeposito : Bool) :
    devengoImportacion true abandonoDelDeposito = devengoImportacion false abandonoDelDeposito := by
  cases abandonoDelDeposito <;> rfl

/-- [LIVA 77.Uno, párrafo 2.º] El abandono del régimen de depósito distinto del aduanero determina el
devengo en el momento del abandono, con independencia de los derechos de importación. -/
theorem devengoImportacion_abandonoDelDeposito :
    devengoImportacion false true = .abandonoDelRegimenDeDepositoDistintoDelAduanero := rfl

/-- [LIVA 77.Uno] Sin abandono del depósito, el devengo de la importación coincide con el de los derechos
de importación. -/
theorem devengoImportacion_sinAbandono :
    devengoImportacion true false = .exigibilidadDeLosDerechosDeImportacion :=
  ite_eq_right (by decide : ¬ (false = true))

/-- [LIVA 77.Dos] En las operaciones asimiladas a las importaciones del art. 19 el devengo se produce en el
momento en que tengan lugar las circunstancias que en él se indican. -/
theorem devengo_operacionAsimilada :
    devengo .operacionAsimiladaAImportacion {} = .acaecimientoDeLasCircunstanciasDelArt19 := by decide

/-! ## Comprobaciones transversales de los Títulos III y IV -/

/-- [LIVA 71.Uno] [LIVA 76] La adquisición intracomunitaria devenga donde se entiende realizada: si la
expedición llega al territorio de aplicación, la operación se grava en él. -/
theorem adquisicionEnElTAI_devengaEnElTAI :
    (lugarAIB { llegadaExpedicion := .tai }).enElTAI = true ∧
      devengoAIB {} = .puestaADisposicionDelAdquirente := by
  exact ⟨by decide, by decide⟩

/-- [LIVA 68.Uno] [LIVA 75.Uno.1] En la entrega de bienes sin expedición, el lugar de realización y el
momento del devengo son los mismos hechos: la puesta a disposición en el territorio de aplicación y su
acaecimiento. -/
theorem entregaSinExpedicion_lugarYDevengo :
    (lugarEntrega { puestaADisposicion := .tai }).enElTAI = true ∧
      devengo .entregaDeBienes {} = .puestaADisposicionDelAdquirente := by
  exact ⟨by decide, by decide⟩

/-- [LIVA 70.Uno.9] [LIVA 75.Uno.7] El arrendamiento de un medio de transporte a corto plazo puesto en
posesión en el territorio de aplicación se entiende realizado en él y, como operación de tracto sucesivo
con precio exigible, devenga cada percepción. -/
theorem arrendamientoCortoPlazo_lugarYDevengo :
    (lugarPrestacion arrendamientoDeVeleroSesentaDias).enElTAI = true ∧
      devengo .tractoSucesivo { exigibilidadDeterminada := true } =
        .exigibilidadDeLaParteDelPrecio := by
  exact ⟨by decide, by decide⟩

/-! ## Propuestas para el núcleo -/

/-
Los conceptos siguientes son vocabulario común a los módulos de `LeyEspanola/IVA/` y deberían vivir en
`LeyEspanola/IVA/Tipos.lean` cuando se formalicen los demás Títulos de la Ley 37/1992:

* `enLaComunidad` y `esDelAmbitoDelArt70Dos`: la distinción entre el territorio de aplicación, el resto de
  la Comunidad y Canarias, Ceuta y Melilla la usan los arts. 3, 21, 22, 25, 68, 69, 70, 72 y 73. Se definen
  aquí porque `Tipos.lean` solo distingue los territorios y no su pertenencia a la Comunidad. Al ser
  funciones sobre `TerritorioIVA` y no estar en el espacio de nombres del tipo, se invocan como
  `enLaComunidad t` y no como `t.enLaComunidad`.
* `Sujeto` y sus derivadas (`lugares`, `radicaEn`, `establecidoUnicamenteEn`, `fueraDeLaComunidad`,
  `enCanariasCeutaOMelilla`): la localización del prestador y del destinatario por la sede, los
  establecimientos permanentes y el domicilio o residencia habitual la necesitan los arts. 69, 70 y 84.
* `LugarRealizacion`: el resultado de las reglas de lugar lo comparten los Títulos III y IV y el régimen
  especial del Título IX.
-/

end LeyEspanola.IVA.LugarYDevengo
