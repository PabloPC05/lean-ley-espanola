import LeyEspanola.IRPF.ActividadesEconomicas
import LeyEspanola.IRPF.PagosACuenta
import LeyEspanola.IRPF.ReglamentoIRPF

/-!
# Modelo 130: pago fraccionado trimestral del IRPF (arts. 109 a 111 RIRPF)

Formaliza el pago fraccionado trimestral del Impuesto sobre la Renta de las Personas Físicas de los
contribuyentes que determinan el rendimiento de sus actividades económicas por el método de
estimación directa, en cualquiera de sus modalidades —el modelo 130 de autoliquidación—, sobre el
texto consolidado del Reglamento del Impuesto aprobado por el Real Decreto 439/2007, de 30 de marzo
(`fuentes/es/BOE-A-2007-6820.md`, artículos 109 a 111) y sobre las remisiones que esos artículos
hacen a la Ley 35/2006, de 28 de noviembre (`fuentes/es/BOE-A-2006-20764.md`).

Se formaliza:
* los contribuyentes que ejercen actividades económicas y están obligados a autoliquidar e ingresar
  el pago fraccionado ([RIRPF 109.1]);
* la exención de quien determina el rendimiento por estimación directa en actividades distintas de
  las agrícolas, ganaderas, forestales o pesqueras cuando el importe neto de la cifra de negocios del
  último período cerrado es inferior a 85.000 euros anuales ([RIRPF 109.2.a]) y la cuota diferencial
  de ese período es negativa e igual o superior en valor absoluto a los pagos fraccionados realizados
  ([RIRPF 109.2.b]);
* la exención del profesional cuando al menos el 70 por ciento de los ingresos de la actividad del
  año natural anterior soportó retención o ingreso a cuenta ([RIRPF 109.2], párrafo final);
* la exención de las actividades agrícolas y ganaderas ([RIRPF 109.3]) y de las forestales
  ([RIRPF 109.4]) con el mismo umbral, excluyendo del cómputo las subvenciones corrientes y de
  capital y las indemnizaciones;
* el cómputo del porcentaje en el año de inicio de la actividad ([RIRPF 109.5]);
* el porcentaje del pago fraccionado en estimación directa —el 20 por ciento del [RIRPF 110.1.a)], que
  es el vigente, y el 19 por ciento del [LIRPF 101.11.a)], cuyos efectos el art. 2.1 del Real
  Decreto-ley 43/2026, de 24 de noviembre, difiere al 1 de enero de 2027—, con la reducción del 60 por
  ciento de las actividades con derecho a la deducción del art. 68.4 LIRPF ([RIRPF 110.2]) y los
  porcentajes superiores que el contribuyente puede aplicar ([RIRPF 110.4]);
* el rendimiento neto acumulado desde el 1 de enero hasta el último día del trimestre, con los gastos
  de difícil justificación del 5 por ciento en la modalidad simplificada ([RIRPF 110.1.a],
  [RIRPF 30.2.ª]);
* la deducción de las retenciones e ingresos a cuenta soportados en el año en los tres supuestos de
  la letra a) del apartado 3 ([RIRPF 110.3.a.1.º], [RIRPF 110.3.a.2.º], [RIRPF 110.3.a.3.º]);
* la minoración de 100, 75, 50 o 25 euros según los rendimientos netos del ejercicio anterior y el
  arrastre del exceso que no pudo deducirse ([RIRPF 110.3.c]);
* la deducción del 2 por ciento por adquisición o rehabilitación de la vivienda habitual con
  financiación ajena, con el umbral de 33.007,2 euros de rendimientos íntegros previsibles, el tope
  de 660,14 euros por trimestre y las exclusiones del párrafo final ([RIRPF 110.3.d.1.º],
  [RIRPF 110.3.d]);
* la opción por el tipo medio de gravamen con pagos del 25 por ciento del resultado, sus requisitos y
  la reducción del 60 por ciento ([RIRPF 110.5]), con efectos desde el 1 de enero de 2027 por el art.
  2.5 del Real Decreto-ley 43/2026, de 24 de noviembre, y el tipo medio de los arts. 63.2 y 74.2
  LIRPF a que el precepto remite;
* los plazos de presentación de los cuatro trimestres, la declaración negativa, la prórroga y el
  ingreso semestral que puede establecer el Ministro y el órgano y destino del ingreso
  ([RIRPF 111.1.a], [RIRPF 111.1.b], [RIRPF 111.1], párrafo segundo, [RIRPF 111.2], [RIRPF 111.3]);
* el cálculo acumulado de los cuatro trimestres: la deducción de los pagos fraccionados positivos de
  los trimestres anteriores sin la minoración del art. 110.3.c) —casilla 05—, la de las retenciones
  soportadas —casilla 06— y el arrastre de los resultados negativos entre trimestres, que el modelo
  recoge en la casilla 15 y en el resultado negativo de la casilla 19 ([RIRPF 110.1.a], párrafo
  segundo; [RIRPF 110.3.c], párrafo segundo).

No formalizado:
* [RIRPF 110.1.b] no formalizado: el 4 por ciento —3 y 2 por ciento según el personal asalariado— de
  los rendimientos de la estimación objetiva corresponde a otro modelo de autoliquidación, cuyo
  ámbito es el método objetivo y no el que este módulo formaliza, que es el de la estimación directa
  del art. 110.1.a).
* [RIRPF 110.1.c] no formalizado: el 2 por ciento del volumen de ingresos del trimestre de las
  actividades agrícolas, ganaderas, forestales o pesqueras queda fuera del modelo 130 —que es el de
  la estimación directa de las actividades no agrarias— por la misma razón que la letra b); este
  módulo formaliza la exención de esas actividades ([RIRPF 109.3], [RIRPF 109.4]), no su importe.
* [RIRPF 110.3.b] no formalizado: la deducción de las retenciones e ingresos a cuenta del trimestre
  en la estimación objetiva y en las actividades agrícolas, ganaderas o forestales no incluidas en el
  número 1.º, con el arrastre del exceso a los pagos siguientes, acompaña al pago fraccionado de esas
  actividades y no al de la estimación directa.
* [RIRPF 110.3.d.2.º] y [RIRPF 110.3.d.3.º] no formalizados: las deducciones del 0,5 por ciento de la
  estimación objetiva y del 2 por ciento del volumen de ingresos de las actividades agrarias
  acompañan a los pagos fraccionados de las letras b) y c) del art. 110.1 y no al de la estimación
  directa; el párrafo final de la letra d), que sí alcanza a este modelo, se formaliza.
* [RIRPF 110.5] no formalizado en parte: el código internacional de cuenta bancaria, la renuncia, la
  domiciliación del ingreso y la información que la Agencia Estatal de Administración Tributaria pone a
  disposición en la Sede electrónica son trámites y soportes que el precepto describe sin fijar una
  regla aritmética; se formalizan los requisitos —entre ellos la declaración censal de diciembre, que
  el párrafo segundo del precepto impone— y el importe del pago.
* [LIRPF 32.1] no formalizado: la instrucción de la casilla 03 del modelo advierte que los rendimientos
  netos en los que concurra alguna de las circunstancias del art. 32.1 LIRPF «se computarán a efectos
  del pago fraccionado previa aplicación de la reducción establecida en el citado artículo»; el módulo
  toma el rendimiento neto acumulado de las casillas 01 y 02 sin esa reducción, que depende de los
  rendimientos con período de generación superior a dos años o notoriamente irregulares del trimestre.
  Caso: un profesional con 40.000 euros de rendimientos netos acumulados, 10.000 de ellos con período
  de generación superior a dos años, aplica el 20 por ciento sobre 37.000 —los 30.000 ordinarios más
  los 7.000 que quedan de los 10.000 tras la reducción del 30 por ciento— y no sobre 40.000.
  Fuente: art. 32.1 LIRPF (BOE-A-2006-20764) y art. 110.1.a) RIRPF (BOE-A-2007-6820), con la
  instrucción de la casilla 03 del modelo 130 de la Agencia Estatal de Administración Tributaria.
* [RIRPF 111.2] no formalizado en parte: el Reglamento permite al Ministro establecer el ingreso
  semestral «con las adaptaciones que procedan de los porcentajes determinados en el artículo
  anterior» sin decir cuáles son; se formaliza la habilitación y el número de plazos, y la adaptación
  queda como parámetro.
* [RIRPF 111.3] no formalizado en parte: las condiciones y requisitos de la declaración y la forma y
  lugar del ingreso los determina el Ministro; se formaliza el órgano ante el que se presenta, el
  destino del ingreso y su consideración de deuda tributaria ([LIRPF 99.1]).

Simplificaciones:
* Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera
  truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: el 20 por ciento de un rendimiento neto acumulado de 3.000 euros da 600 euros exactos, y el 2
  por ciento de 33.005 euros da 660,10 euros, que no agota el tope de 660,14 euros de la letra d).
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo), y `LeyEspanola/IRPF/Tipos.lean`, donde se fija la misma convención.
* El porcentaje de ingresos con retención se compara sin dividir: la condición «al menos el 70 por
  ciento» se evalúa como `10000 × ingresos con retención ≥ 7000 × ingresos totales`, de modo que una
  fracción exacta del 70 por ciento la cumple y un céntimo menos no.
  Caso: 7.000 euros de ingresos con retención sobre 10.000 euros de ingresos cumplen el umbral y
  6.999,99 euros sobre 10.000 no lo cumplen, sin que la división entera pueda redondear el primero
  por debajo del 70 por ciento.
  Fuente: art. 109.2, párrafo final, y arts. 109.3 y 109.4 RIRPF (BOE-A-2007-6820), que fijan el
  porcentaje sin regla de redondeo.
* El cuarto trimestre se declara en enero del año siguiente al del ejercicio y el módulo recibe por
  separado el año del ejercicio y la fecha de presentación.
  Caso: el pago fraccionado del cuarto trimestre de 2026 se presenta entre el 1 y el 30 de enero de
  2027, y el del primero, entre el 1 y el 20 de abril de 2026.
  Fuente: art. 111.1.a) y b) RIRPF (BOE-A-2007-6820).

Interpretaciones:
* El art. 109.2, párrafo final, hace descansar la exención del profesional en que «al menos el 70 por
  ciento de los ingresos de la actividad fueron objeto de retención o ingreso a cuenta», y el art.
  109.5 remite, en caso de inicio de la actividad, al porcentaje del período a que se refiere el pago
  fraccionado. Se interpreta que sin ingresos no puede tenerse por cumplido el porcentaje: la
  exención no se aplica y el contribuyente presenta la declaración, que será negativa (art. 111.1,
  párrafo segundo).
  Caso: un profesional que inicia la actividad el 1 de febrero sin ingresos en el primer trimestre no
  está exceptuado por el 70 por ciento y presenta la declaración negativa del primer trimestre; si se
  tuviera por cumplido el porcentaje con cero ingresos, no presentaría nada.
  Fuente: arts. 109.2, párrafo final, 109.5 y 111.1, párrafo segundo, RIRPF (BOE-A-2007-6820), que
  presuponen ingresos de la actividad sobre los que calcular el porcentaje.
* El art. 110.1.a), párrafo segundo, ordena deducir los pagos fraccionados «que habría correspondido
  ingresar en los trimestres anteriores del mismo año si no se hubiera aplicado lo dispuesto en la
  letra c) del apartado 3». Se interpreta que la referencia excluye solo la minoración de la letra c)
  y conserva las demás deducciones: el pago de referencia de cada trimestre anterior es la cuota
  menos las retenciones de la letra a) y la deducción por vivienda habitual de la letra d), sin bajar
  de cero.
  Caso: un profesional que en el primer trimestre tuvo 4.000 euros de cuota, 1.000 de retenciones y
  100 de minoración ingresó 2.900 euros; en el segundo trimestre deduce 3.000 euros —4.000 menos
  1.000— y no 2.900, de modo que la minoración no se descuenta dos veces.
  Fuente: art. 110.1.a), párrafo segundo, y art. 110.3, letras a) y c), RIRPF (BOE-A-2007-6820), que
  solo exceptúan la letra c) del cómputo de los pagos anteriores.
* La minoración de la letra c) del art. 110.3 se aplica en cada uno de los pagos fraccionados del año
  y no una sola vez: el precepto dice que «se podrán deducir, en su caso» y remite a los rendimientos
  netos del ejercicio anterior, sin acumular la minoración de los trimestres ya presentados.
  Caso: un autónomo con 8.000 euros de rendimientos netos el año anterior deduce 100 euros en cada
  trimestre y 400 euros al año, y no 100 euros en total.
  Fuente: art. 110.3.c) RIRPF (BOE-A-2007-6820), cuyo cuadro se refiere a «la cuantía de los
  rendimientos netos del ejercicio anterior» y no a los del ejercicio en curso.
* El 2 por ciento de la letra d) se calcula sobre el rendimiento neto acumulado desde el 1 de enero
  hasta el último día del trimestre, igual que el porcentaje del pago fraccionado, porque el precepto
  dice «el rendimiento neto correspondiente al período de tiempo transcurrido desde el primer día del
  año hasta el último día del trimestre».
  Caso: un autónomo con 30.000 euros de rendimiento neto acumulado a 30 de junio deduce 600 euros en
  el segundo trimestre; si se calculara sobre el rendimiento del trimestre aislado, deduciría lo que
  correspondiera a los tres meses y no al semestre.
  Fuente: art. 110.3.d).1.º RIRPF (BOE-A-2007-6820).
* El art. 110.5 fija el importe del pago cuando se ejercita la opción por el tipo medio —el 25 por
  ciento del resultado de aplicar al rendimiento neto del período anterior el tipo medio general estatal
  más el autonómico—, mientras que el párrafo 4.º de la letra a) del apartado 11 del art. 101 LIRPF
  describe la opción como la aplicación de ese tipo medio en concepto de porcentaje. El módulo no fija
  dos importes para el mismo pago: se aplica el del Reglamento, que es la norma que la Ley habilita a
  desarrollar «en los términos y con los requisitos establecidos reglamentariamente», y el criterio
  `Criterios.laOpcionSePagaComoElReglamento` permite formalizar la otra lectura.
  Caso: con 40.000 euros de rendimiento neto del período anterior y un tipo medio del 30 por ciento, los
  cuatro pagos suman 12.000 euros —3.000 cada uno— y no los 3.000 euros en total que resultan de aplicar
  el 30 por ciento sobre un rendimiento neto acumulado de 10.000 euros.
  Fuente: art. 110.5 RIRPF, añadido con efectos desde el 1 de enero de 2027 por el art. 2.5 del Real
  Decreto-ley 43/2026, de 24 de noviembre, y art. 101.11.a), párrafo 4.º, LIRPF, modificado con los
  mismos efectos por el art. 2.1.

Dudas:
* El Reglamento no numera las casillas del modelo: la 01 y la 02 de los ingresos y gastos acumulados,
  la 03 del rendimiento neto, la 04 del importe que resulta de aplicar el porcentaje a la casilla 03, la
  05 de los pagos fraccionados anteriores, la 06 de las retenciones, la 13 de la minoración, la 15 de los
  resultados negativos de los trimestres anteriores, la 16 de la deducción por vivienda habitual y la 19
  del resultado de la autoliquidación son las del modelo 130 aprobado por la Orden EHA/672/2007, de 19 de
  marzo. Este módulo las usa como etiquetas de las magnitudes que el Reglamento define, no como reglas.
  Caso: la casilla 05 del segundo trimestre es la suma de los importes positivos de la casilla 07 del
  primer trimestre minorada en la casilla 16 de esa misma declaración, que es lo que el art. 110.1.a),
  párrafo segundo, manda deducir.
  Fuente: Orden EHA/672/2007, de 19 de marzo, por la que se aprueban los modelos 130 y 131
  (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6032), y el art. 111.3 RIRPF, que remite la forma y
  lugar de presentación al Ministro.
* El art. 110.3 ordena deducir las retenciones, la minoración y la deducción por vivienda «de la
  cantidad resultante por aplicación de lo dispuesto en los apartados anteriores», y el art. 110.5 fija
  el importe del pago de la opción sin decir si esas deducciones se le aplican. El módulo no las aplica
  en ese camino, por la referencia del apartado 3 a los apartados 1 y 2; la Agencia Estatal de
  Administración Tributaria no ha publicado todavía el modelo 130 del ejercicio 2027 que lo aclare.
  Caso: con la opción ejercitada y 3.000 euros de pago por el art. 110.5, el módulo ingresa 3.000 euros
  por trimestre sin descontar las retenciones soportadas.
  Fuente: arts. 110.3 y 110.5 RIRPF (BOE-A-2007-6820).
-/

namespace LeyEspanola.Autonomos.Modelo130Trimestral

open LeyEspanola.IRPF
open LeyEspanola.IRPF.ActividadesEconomicas

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 110.1.a), párrafo segundo, y art. 110.3.c), párrafo segundo: ¿qué resultado negativo se
  arrastra al trimestre siguiente? `false` = solo el exceso de la minoración del art. 110.3.c), que es
  lo único que el Reglamento manda arrastrar (lectura adoptada); `true` = todo el resultado negativo
  del trimestre, como indica la casilla 15 del modelo, que recoge los resultados negativos de la casilla
  19 de los trimestres anteriores.
  Caso: un año con 500 euros de cuota y 700 de retenciones en el primer trimestre y 1.000 y 700 en los
  tres restantes ingresa 300 euros con `false` —la casilla 06, que es acumulada, ya absorbe el exceso
  del primer trimestre— y 100 con `true`, que vuelve a deducir ese exceso en la casilla 15.
  Fuente: art. 110.1.a), párrafo segundo, RIRPF, que deduce los pagos «que habría correspondido
  ingresar» y no los efectivamente ingresados, y art. 110.3.c), párrafo segundo, que solo autoriza a
  arrastrar «la diferencia» de la minoración; el modelo 130 (Orden EHA/672/2007) recoge los resultados
  negativos de los trimestres anteriores en la casilla 15 y el resultado negativo de la autoliquidación
  en la casilla 19 sin distinguir su origen. -/
  arrastraTodoElResultadoNegativo : Bool := false
  /-- Art. 110.3.d), párrafo final: «no resultarán de aplicación cuando los contribuyentes ejerzan
  dos o más actividades comprendidas en ordinales distintos». `true` = los ordinales de la propia
  letra d) —estimación directa, estimación objetiva y agrarias—, que es la lectura adoptada; `false` =
  los ordinales de la letra a) del mismo apartado —profesionales, arrendamiento de inmuebles urbanos
  como actividad económica y cesión del derecho a la imagen—.
  Caso: un arquitecto en estimación directa que además tiene una panadería en estimación objetiva
  ejerce actividades en ordinales distintos de la letra d): con `true` pierde el 2 por ciento por
  vivienda habitual y con `false` lo conserva, porque sus dos actividades no figuran en la letra a).
  Fuente: art. 110.3.d), párrafo final, RIRPF (BOE-A-2007-6820), que habla de «ordinales distintos»
  dentro de la letra que regula las tres deducciones y no remite a la letra a). -/
  ordinalesDistintosSonLosDeLaLetraD : Bool := true
  /-- Art. 110.5: la opción por el tipo medio de gravamen hace que cada pago sea «el 25 por ciento del
  resultado de aplicar a la cuantía del rendimiento neto de las actividades [...] el porcentaje
  resultante de sumar el tipo medio de gravamen general estatal y autonómico [...] correspondiente al
  período impositivo referido en la letra a) anterior». `true` = la cuantía es el rendimiento neto de
  ese período anterior, del que se toma el tipo medio (lectura adoptada); `false` = el rendimiento
  neto acumulado del ejercicio en curso.
  Caso: un autónomo con 40.000 euros de rendimiento neto el año anterior y un tipo medio del 30 por
  ciento paga 3.000 euros cada trimestre con `true`; si este año lleva 10.000 euros acumulados, con
  `false` pagaría 750 euros.
  Fuente: art. 110.5 RIRPF (BOE-A-2007-6820), que toma el tipo medio «correspondiente al período
  impositivo referido en la letra a) anterior» —el último cerrado— y la información que la Agencia
  Estatal de Administración Tributaria publica antes de cada plazo, que no puede depender del
  rendimiento del trimestre que se está declarando. -/
  cuantiaDelRendimientoEnLaOpcionEsLaDelPeriodoAnterior : Bool := true
  /-- Art. 110.5 frente al párrafo 4.º de la letra a) del apartado 11 del art. 101 LIRPF: ¿qué paga cada
  trimestre quien ejercita la opción por el tipo medio? `true` = el 25 por ciento del resultado de
  aplicar al rendimiento neto del período anterior el tipo medio general estatal más el autonómico, que
  es el importe que fija el Reglamento (lectura adoptada); `false` = el tipo medio como porcentaje del
  pago fraccionado sobre el rendimiento neto acumulado del ejercicio, que es la lectura literal de la
  Ley.
  Caso: con 40.000 euros de rendimiento neto del período anterior, un tipo medio del 30 por ciento y
  10.000 euros de rendimiento neto acumulado en el año, los cuatro pagos suman 12.000 euros con `true`
  —3.000 cada trimestre— y 3.000 en total con `false`.
  Fuente: art. 110.5 RIRPF, añadido con efectos desde el 1 de enero de 2027 por el art. 2.5 del Real
  Decreto-ley 43/2026, de 24 de noviembre, y art. 101.11.a), párrafo 4.º, LIRPF, modificado con los
  mismos efectos por el art. 2.1; el Reglamento es la norma que la Ley habilita a desarrollar «en los
  términos y con los requisitos establecidos reglamentariamente». -/
  laOpcionSePagaComoElReglamento : Bool := true

/-! ## Utilidades -/

/-- Trimestres naturales a que se refiere el art. 111.1. -/
inductive Trimestre where
  /-- Del 1 de enero al 31 de marzo. -/
  | primero
  /-- Del 1 de abril al 30 de junio. -/
  | segundo
  /-- Del 1 de julio al 30 de septiembre. -/
  | tercero
  /-- Del 1 de octubre al 31 de diciembre. -/
  | cuarto
  deriving Repr, DecidableEq

/-- Número de orden del trimestre. -/
def Trimestre.numero : Trimestre → Nat
  | .primero => 1
  | .segundo => 2
  | .tercero => 3
  | .cuarto => 4

/-- Trimestre siguiente del mismo año; el cuarto cierra el período impositivo. -/
def Trimestre.siguiente : Trimestre → Option Trimestre
  | .primero => some .segundo
  | .segundo => some .tercero
  | .tercero => some .cuarto
  | .cuarto => none

/-- Los cuatro trimestres del año, en orden. -/
def trimestres : List Trimestre := [.primero, .segundo, .tercero, .cuarto]

example : Trimestre.primero.numero = 1 := by decide
example : Trimestre.cuarto.numero = 4 := by decide
example : Trimestre.tercero.siguiente = some .cuarto := by decide
example : Trimestre.cuarto.siguiente = none := by decide
example : trimestres.length = 4 := by decide

/-- El año tiene cuatro pagos fraccionados. -/
theorem hayCuatroPagosFraccionados : trimestres.length = 4 := by decide

/-- El último trimestre no tiene siguiente. -/
theorem elCuartoTrimestreCierraElAnio : Trimestre.cuarto.siguiente = none := by decide

/-- Ningún trimestre se sigue de sí mismo. -/
theorem ningunTrimestreSeSigueDeSiMismo (t : Trimestre) : t.siguiente ≠ some t := by
  cases t <;> decide

/-- [RIRPF 109.2] Clases de actividad a las que el Reglamento anuda una exención distinta. -/
inductive ClaseActividad where
  /-- Actividad profesional. -/
  | profesional
  /-- Actividad empresarial distinta de las agrícolas, ganaderas, forestales y pesqueras. -/
  | empresarial
  /-- Actividad agrícola. -/
  | agricola
  /-- Actividad ganadera. -/
  | ganadera
  /-- Actividad forestal. -/
  | forestal
  /-- Actividad pesquera. -/
  | pesquera
  deriving Repr, DecidableEq

/-- [RIRPF 109.2], párrafo final: la actividad es profesional. -/
def ClaseActividad.esProfesional : ClaseActividad → Bool
  | .profesional => true
  | _ => false

/-- [RIRPF 109.2] Las actividades excluidas de la exención de las letras a) y b). -/
def ClaseActividad.esAgrariaGanaderaForestalOPesquera : ClaseActividad → Bool
  | .agricola | .ganadera | .forestal | .pesquera => true
  | _ => false

/-- [RIRPF 109.3] La actividad es agrícola o ganadera. -/
def ClaseActividad.esAgricolaOGanadera : ClaseActividad → Bool
  | .agricola | .ganadera => true
  | _ => false

/-- [RIRPF 109.4] La actividad es forestal. -/
def ClaseActividad.esForestal : ClaseActividad → Bool
  | .forestal => true
  | _ => false

example : ClaseActividad.profesional.esProfesional = true := by decide
example : ClaseActividad.empresarial.esProfesional = false := by decide
example : ClaseActividad.pesquera.esAgrariaGanaderaForestalOPesquera = true := by decide
example : ClaseActividad.empresarial.esAgrariaGanaderaForestalOPesquera = false := by decide
example : ClaseActividad.ganadera.esAgricolaOGanadera = true := by decide
example : ClaseActividad.forestal.esAgricolaOGanadera = false := by decide

/-- El mínimo de dos importes no excede el primero. -/
theorem elMinimoNoExcedeElPrimero (a b : Centimos) : minCentimos a b ≤ a := by
  by_cases h : a ≤ b
  · simp [minCentimos, h]
  · have hba : b ≤ a := Nat.le_of_lt (Nat.lt_of_not_le h)
    simp [minCentimos, h, hba]

/-- El mínimo de dos importes no excede el segundo. -/
theorem elMinimoNoExcedeElSegundo (a b : Centimos) : minCentimos a b ≤ b := by
  by_cases h : a ≤ b
  · simp_all [minCentimos]
  · simp [minCentimos, h]

/-- [RIRPF 109.2 y 109.4] Una actividad no puede ser a la vez agrícola o ganadera y forestal. -/
theorem ningunaActividadEsAgrariaYForestalALaVez (c : ClaseActividad) :
    c.esAgricolaOGanadera = true → c.esForestal = false := by
  cases c <;> decide

/-- [RIRPF 109.2] Las actividades profesionales nunca son agrarias, ganaderas, forestales ni
pesqueras. -/
theorem lasProfesionalesNoSonAgrarias (c : ClaseActividad) (h : c.esProfesional = true) :
    c.esAgrariaGanaderaForestalOPesquera = false := by
  cases c <;>
    simp_all [ClaseActividad.esProfesional, ClaseActividad.esAgrariaGanaderaForestalOPesquera]

/-! ## Obligación de presentar (art. 109) -/

/-! ### Contribuyentes obligados (art. 109.1) -/

/-- [RIRPF 109.1] ¿Está el contribuyente obligado a autoliquidar e ingresar el pago fraccionado? Lo
está quien ejerce actividades económicas, sin perjuicio de las excepciones de los apartados
siguientes. -/
def obligadoAAutoliquidar (ejerceActividadesEconomicas exceptuado : Bool) : Bool :=
  ejerceActividadesEconomicas && !exceptuado

example : obligadoAAutoliquidar true false = true := by decide
example : obligadoAAutoliquidar true true = false := by decide
example : obligadoAAutoliquidar false false = false := by decide

/-- [RIRPF 109.1] Quien no ejerce actividades económicas no presenta el modelo 130, concurra o no
alguna excepción. -/
theorem sinActividadesEconomicasNoHayPagoFraccionado (exceptuado : Bool) :
    obligadoAAutoliquidar false exceptuado = false := by
  unfold obligadoAAutoliquidar
  rfl

/-- [RIRPF 109.1] La excepción no crea una obligación que el apartado 1 no impone: excluye la de quien
la tendría y no alcanza a quien no ejerce actividades económicas. -/
theorem laExcepcionNoCreaObligacion :
    obligadoAAutoliquidar false true = false ∧ obligadoAAutoliquidar true true = false := by
  decide

/-! ### Estimación directa no agraria (art. 109.2) -/

/-- [RIRPF 109.2.a)] Importe neto de la cifra de negocios que exceptúa del pago fraccionado: 85.000
euros anuales. -/
def umbralDeCifraDeNegocios : Centimos := euros 85000

/-- [RIRPF 109.2.a)] Datos del último período impositivo cuyo plazo de presentación de declaración
hubiera finalizado con anterioridad al inicio del plazo del primer pago fraccionado. -/
structure UltimoPeriodoCerrado where
  /-- Existe tal período: en el año de inicio de la actividad no hay ninguno. -/
  hayPeriodoCerrado : Bool := true
  /-- Importe neto de la cifra de negocios del período. -/
  cifraDeNegocios : Centimos := 0
  /-- En ese período se iniciaron las actividades, por lo que la cifra se eleva al año. -/
  seIniciaronLasActividades : Bool := false
  /-- Meses de duración del período impositivo. -/
  meses : Nat := 12
  /-- Cuota diferencial del art. 79 LIRPF de ese período; puede ser negativa. -/
  cuotaDiferencial : Saldo := 0
  /-- Pagos fraccionados realizados en ese período en relación con las actividades. -/
  pagosFraccionadosDelPeriodo : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 109.2.a)] Cifra de negocios del período, elevada al año si en él se iniciaron las
actividades. -/
def cifraDeNegociosDelPeriodo (p : UltimoPeriodoCerrado) : Centimos :=
  if p.seIniciaronLasActividades then
    PagosACuenta.cifraDeNegociosAnualizada p.cifraDeNegocios p.meses
  else p.cifraDeNegocios

/-- [RIRPF 109.2.a)] La cifra de negocios del último período cerrado es inferior a 85.000 euros
anuales. -/
def cumpleLaLetraA (p : UltimoPeriodoCerrado) : Bool :=
  p.hayPeriodoCerrado && decide (cifraDeNegociosDelPeriodo p < umbralDeCifraDeNegocios)

/-- [RIRPF 109.2.b)] La cuota diferencial del período fue negativa e igual o superior en valor
absoluto a los pagos fraccionados realizados. -/
def cumpleLaLetraB (p : UltimoPeriodoCerrado) : Bool :=
  p.hayPeriodoCerrado && decide (p.cuotaDiferencial < 0) &&
    decide (-p.cuotaDiferencial ≥ (p.pagosFraccionadosDelPeriodo : Saldo))

/-- [RIRPF 109.2] Concurrencia de las circunstancias de las letras a) y b): el precepto exige las
dos. -/
def concurrenLasLetrasAYB (p : UltimoPeriodoCerrado) : Bool :=
  cumpleLaLetraA p && cumpleLaLetraB p

example : cifraDeNegociosDelPeriodo ⟨true, euros 50000, true, 6, 0, 0⟩ = euros 100000 := by decide
example : cumpleLaLetraA ⟨true, euros 85000, false, 12, 0, 0⟩ = false := by decide
example : cumpleLaLetraA ⟨true, euros 84999, false, 12, 0, 0⟩ = true := by decide
example : cumpleLaLetraB ⟨true, 0, false, 12, -200000, euros 1350⟩ = true := by decide
example : cumpleLaLetraB ⟨true, 0, false, 12, -200000, euros 2001⟩ = false := by decide
/-- [RIRPF 109.2.b)] «igual o superior»: una cuota diferencial de menos 2.000 euros frente a 2.000
euros de pagos fraccionados cumple la letra b). -/
example : cumpleLaLetraB ⟨true, 0, false, 12, -200000, euros 2000⟩ = true := by decide
example : cumpleLaLetraB ⟨true, 0, false, 12, 100, 0⟩ = false := by decide
example : concurrenLasLetrasAYB ⟨true, euros 60000, false, 12, -200000, euros 1350⟩ = true := by
  decide
example : concurrenLasLetrasAYB ⟨true, euros 60000, false, 12, 200000, euros 1350⟩ = false := by
  decide

/-- [RIRPF 109.2] Las letras a) y b) exigen las dos circunstancias: un período que solo cumpla una de
ellas no exceptúa. -/
theorem lasLetrasAYBSeExigenLasDos (p : UltimoPeriodoCerrado) (h : cumpleLaLetraA p = false) :
    concurrenLasLetrasAYB p = false := by
  unfold concurrenLasLetrasAYB
  rw [h]
  rfl

/-- [RIRPF 109.2.a)] Con 85.000 euros exactos de cifra de negocios no se cumple la letra a): el
precepto exige una cifra inferior. -/
theorem conOchentaYCincoMilEurosNoSeExceptua :
    cumpleLaLetraA ⟨true, euros 85000, false, 12, 0, 0⟩ = false := by decide

/-- [RIRPF 109.2] Sin período impositivo cerrado no concurren las letras a) y b). -/
theorem sinPeriodoCerradoNoConcurrenLasLetras (cuota : Saldo) (pagos : Centimos) :
    concurrenLasLetrasAYB ⟨false, 0, false, 12, cuota, pagos⟩ = false := by
  unfold concurrenLasLetrasAYB cumpleLaLetraA cumpleLaLetraB
  simp

/-! ### Profesionales con retención (art. 109.2, párrafo final) -/

/-- [RIRPF 109.2] Porcentaje de ingresos con retención o ingreso a cuenta que exceptúa del pago
fraccionado: el 70 por ciento. Es el mismo umbral que el art. 99.7 LIRPF remite al Reglamento, que
`LeyEspanola/IRPF/PagosACuenta.lean` ya fija. -/
def umbralDeIngresosConRetencion : PuntosBasicos :=
  PagosACuenta.umbralDeExcepcionDelPagoFraccionado

/-- [RIRPF 109.2] Porcentaje de ingresos con retención, en puntos básicos. -/
def porcentajeConRetencion (ingresosConRetencion ingresosTotales : Centimos) : PuntosBasicos :=
  if ingresosTotales = 0 then 0 else ingresosConRetencion * 10000 / ingresosTotales

/-- [RIRPF 109.2] ¿Alcanzan los ingresos con retención o ingreso a cuenta el 70 por ciento de los
ingresos de la actividad? -/
def alcanzaElSetentaPorCiento (ingresosConRetencion ingresosTotales : Centimos) : Bool :=
  if ingresosTotales = 0 then false
  else decide (ingresosConRetencion * 10000 ≥ umbralDeIngresosConRetencion * ingresosTotales)

example : umbralDeIngresosConRetencion = 7000 := by decide
example : porcentajeConRetencion (euros 7000) (euros 10000) = 7000 := by decide
example : alcanzaElSetentaPorCiento (euros 7000) (euros 10000) = true := by decide
example : alcanzaElSetentaPorCiento 699999 (euros 10000) = false := by decide
example : alcanzaElSetentaPorCiento (euros 9000) (euros 12000) = true := by decide
example : alcanzaElSetentaPorCiento 0 0 = false := by decide

/-- [RIRPF 109.2] El umbral es exactamente el 70 por ciento: quien lo alcanza justo queda exceptuado
y un céntimo menos no. -/
theorem elUmbralEsElSetentaPorCientoExacto :
    alcanzaElSetentaPorCiento (euros 7000) (euros 10000) = true ∧
      alcanzaElSetentaPorCiento 699999 (euros 10000) = false := by decide

/-- [RIRPF 109.2] El porcentaje de ingresos con retención nunca supera el 100 por ciento. -/
theorem elPorcentajeConRetencionNoSuperaElCien (conRetencion totales : Centimos)
    (h : conRetencion ≤ totales) : porcentajeConRetencion conRetencion totales ≤ 10000 := by
  unfold porcentajeConRetencion
  split
  · exact Nat.zero_le _
  · rename_i htotal
    have h1 : conRetencion * 10000 ≤ totales * 10000 := Nat.mul_le_mul_right 10000 h
    have h2 : conRetencion * 10000 / totales ≤ totales * 10000 / totales :=
      Nat.div_le_div_right (c := totales) h1
    have h3 : totales * 10000 / totales = 10000 := by
      rw [Nat.mul_comm totales 10000]
      exact Nat.mul_div_cancel 10000 (Nat.pos_of_ne_zero htotal)
    rwa [h3] at h2

/-! ### La exención del modelo (arts. 109.2 a 109.5) -/

/-- [RIRPF 109.2 a 109.5] Datos para decidir si una actividad está exceptuada del pago fraccionado. -/
structure DatosDeLaExencion where
  /-- Clase de actividad. -/
  clase : ClaseActividad := .profesional
  /-- Método de determinación del rendimiento neto. -/
  metodo : MetodoDeterminacion := .estimacionDirectaSimplificada
  /-- Último período impositivo cerrado, para las letras a) y b) del art. 109.2. -/
  ultimoPeriodo : UltimoPeriodoCerrado := {}
  /-- Ingresos de la actividad que soportaron retención o ingreso a cuenta. -/
  ingresosConRetencion : Centimos := 0
  /-- Ingresos totales de la actividad, antes de excluir subvenciones e indemnizaciones. -/
  ingresosTotales : Centimos := 0
  /-- Subvenciones corrientes y de capital e indemnizaciones comprendidas en los ingresos totales
  ([RIRPF 109.3], [RIRPF 109.4]). -/
  subvencionesEIndemnizaciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 109.3] Ingresos computables de la explotación: los ingresos totales menos las subvenciones
corrientes y de capital y las indemnizaciones. -/
def ingresosComputablesDeLaExplotacion (d : DatosDeLaExencion) : Centimos :=
  d.ingresosTotales - d.subvencionesEIndemnizaciones

/-- [RIRPF 109.2] Las letras a) y b) solo alcanzan a las actividades que determinen el rendimiento
neto por estimación directa, en cualquiera de sus modalidades, distintas de las agrícolas, ganaderas,
forestales o pesqueras. -/
def admiteLaExencionDeLasLetrasAYB (d : DatosDeLaExencion) : Bool :=
  d.metodo.esEstimacionDirecta && !d.clase.esAgrariaGanaderaForestalOPesquera

/-- [RIRPF 109.2], párrafo final: el profesional queda exceptuado si al menos el 70 por ciento de los
ingresos de la actividad soportó retención o ingreso a cuenta. -/
def exceptuadoPorRetencionProfesional (d : DatosDeLaExencion) : Bool :=
  d.clase.esProfesional && alcanzaElSetentaPorCiento d.ingresosConRetencion d.ingresosTotales

/-- [RIRPF 109.3] y [RIRPF 109.4]: las actividades agrícolas, ganaderas y forestales quedan
exceptuadas con el mismo umbral, excluyendo del cómputo las subvenciones corrientes y de capital y
las indemnizaciones. -/
def exceptuadoPorRetencionAgraria (d : DatosDeLaExencion) : Bool :=
  (d.clase.esAgricolaOGanadera || d.clase.esForestal) &&
    alcanzaElSetentaPorCiento d.ingresosConRetencion (ingresosComputablesDeLaExplotacion d)

/-- [RIRPF 109.2 a 109.4] Una actividad está exceptuada por retención: el 70 por ciento del párrafo
final del art. 109.2, el del art. 109.3 o el del art. 109.4. -/
def exceptuadoPorRetencion (d : DatosDeLaExencion) : Bool :=
  exceptuadoPorRetencionProfesional d || exceptuadoPorRetencionAgraria d

/-- [RIRPF 109.2 a 109.5] ¿Está exceptuada la actividad del pago fraccionado? Lo está si concurren
las letras a) y b) del art. 109.2 o si el 70 por ciento de los ingresos soportó retención. -/
def exceptuado (d : DatosDeLaExencion) : Bool :=
  (admiteLaExencionDeLasLetrasAYB d && concurrenLasLetrasAYB d.ultimoPeriodo) ||
    exceptuadoPorRetencion d

/-- [RIRPF 109.2 a 109.5] y Orden EHA/672/2007: ¿debe el contribuyente presentar el modelo 130 por esta
actividad? Solo en estimación directa: la estimación objetiva se autoliquida en el modelo 131 —la Orden
aprueba el 130 para las actividades en estimación directa y el 131 para las actividades en estimación
objetiva— y la indirecta no es un método de autoliquidación del pago fraccionado. -/
def obligado (d : DatosDeLaExencion) : Bool :=
  d.metodo.esEstimacionDirecta && obligadoAAutoliquidar true (exceptuado d)

/-- [RIRPF 109.2 a 109.5] Predicado decidible de la obligación de presentar. -/
def Obligado (d : DatosDeLaExencion) : Prop := obligado d = true

instance (d : DatosDeLaExencion) : Decidable (Obligado d) := by
  unfold Obligado
  infer_instance

/-- [RIRPF 110.1.b)] y Orden EHA/672/2007: quien determina el rendimiento por estimación objetiva no
presenta el modelo 130 por esa actividad, sea cual sea su clase, porque esa modalidad se autoliquida en
el modelo 131. -/
theorem laEstimacionObjetivaNoVaPorElModelo130 (d : DatosDeLaExencion)
    (hMetodo : d.metodo = .estimacionObjetiva) : obligado d = false := by
  have hEs : d.metodo.esEstimacionDirecta = false := by rw [hMetodo]; rfl
  unfold obligado
  rw [hEs]
  rfl

/-- [RIRPF 109.2 a 109.5] La obligación de presentar el modelo 130 exige un método de estimación
directa: sin él no hay pago fraccionado que declarar. -/
theorem sinEstimacionDirectaNoHayModelo130 (d : DatosDeLaExencion)
    (h : d.metodo.esEstimacionDirecta = false) : obligado d = false := by
  unfold obligado
  rw [h]
  rfl

/-- [RIRPF 109.2] Predicado decidible de la concurrencia de las letras a) y b). -/
def ConcurrenLasLetrasAYB (p : UltimoPeriodoCerrado) : Prop := concurrenLasLetrasAYB p = true

instance (p : UltimoPeriodoCerrado) : Decidable (ConcurrenLasLetrasAYB p) := by
  unfold ConcurrenLasLetrasAYB
  infer_instance

/-- [RIRPF 109.2] Profesional con el 75 por ciento de sus ingresos retenidos, cifra de negocios de
60.000 euros y cuota diferencial positiva en el último período. -/
def profesionalRetenido : DatosDeLaExencion :=
  { clase := .profesional
    metodo := .estimacionDirectaSimplificada
    ultimoPeriodo := ⟨true, euros 60000, false, 12, 200000, 0⟩
    ingresosConRetencion := euros 18000
    ingresosTotales := euros 24000 }

/-- [RIRPF 109.2] Profesional con el 60 por ciento de sus ingresos retenidos y cifra de negocios de
40.000 euros con cuota diferencial negativa: cumple las letras a) y b). -/
def profesionalConLetrasAYB : DatosDeLaExencion :=
  { clase := .profesional
    metodo := .estimacionDirectaNormal
    ultimoPeriodo := ⟨true, euros 40000, false, 12, -200000, euros 1000⟩
    ingresosConRetencion := euros 6000
    ingresosTotales := euros 10000 }

/-- [RIRPF 109.2.a)] Profesional sin retención suficiente, con 120.000 euros de cifra de negocios y
cuota diferencial positiva: está obligado a presentar el modelo 130. -/
def profesionalObligado : DatosDeLaExencion :=
  { clase := .profesional
    metodo := .estimacionDirectaNormal
    ultimoPeriodo := ⟨true, euros 120000, false, 12, 100000, euros 500⟩
    ingresosConRetencion := euros 6000
    ingresosTotales := euros 10000 }

example : exceptuado profesionalRetenido = true := by decide
example : obligado profesionalRetenido = false := by decide
example : exceptuado profesionalConLetrasAYB = true := by decide
example : exceptuado profesionalObligado = false := by decide
example : obligado profesionalObligado = true := by decide
example : Obligado profesionalObligado := by decide
example : ¬ Obligado profesionalRetenido := by decide
example : ¬ Obligado profesionalConLetrasAYB := by decide

/-- [RIRPF 109.2], párrafo final: el profesional con al menos el 70 por ciento de sus ingresos
sometidos a retención no está obligado, aunque su cifra de negocios supere los 85.000 euros y su
cuota diferencial haya sido positiva. -/
theorem elProfesionalConSetentaPorCientoNoEstaObligado
    (p : UltimoPeriodoCerrado) (conRetencion totales : Centimos)
    (h : alcanzaElSetentaPorCiento conRetencion totales = true) :
    obligado { clase := .profesional, metodo := .estimacionDirectaSimplificada, ultimoPeriodo := p,
               ingresosConRetencion := conRetencion, ingresosTotales := totales } = false := by
  simp [obligado, obligadoAAutoliquidar, exceptuado, exceptuadoPorRetencion,
    exceptuadoPorRetencionProfesional, ClaseActividad.esProfesional, h]

/-- [RIRPF 109.2.a)] y [RIRPF 109.2], párrafo final: quien no alcanza el 70 por ciento y tampoco
cumple la letra a) —porque su cifra de negocios no es inferior a 85.000 euros— está obligado. -/
theorem elProfesionalSinRetencionYSinCifraEstaObligado
    (p : UltimoPeriodoCerrado) (conRetencion totales : Centimos)
    (hRet : alcanzaElSetentaPorCiento conRetencion totales = false)
    (hA : cumpleLaLetraA p = false) :
    obligado { clase := .profesional, metodo := .estimacionDirectaSimplificada, ultimoPeriodo := p,
               ingresosConRetencion := conRetencion, ingresosTotales := totales } = true := by
  simp [obligado, obligadoAAutoliquidar, exceptuado, exceptuadoPorRetencion,
    exceptuadoPorRetencionProfesional, exceptuadoPorRetencionAgraria, ClaseActividad.esProfesional,
    ClaseActividad.esAgricolaOGanadera, ClaseActividad.esForestal, concurrenLasLetrasAYB,
    admiteLaExencionDeLasLetrasAYB, MetodoDeterminacion.esEstimacionDirecta, hRet, hA]

/-- [RIRPF 109.2] Las letras a) y b) no alcanzan a las actividades agrícolas, ganaderas, forestales ni
pesqueras: el precepto las excluye expresamente. -/
theorem lasAgrariasNoVanPorLasLetrasAYB (c : ClaseActividad)
    (h : c.esAgrariaGanaderaForestalOPesquera = true) (m : MetodoDeterminacion) :
    admiteLaExencionDeLasLetrasAYB { clase := c, metodo := m } = false := by
  unfold admiteLaExencionDeLasLetrasAYB
  rw [h]
  simp

/-- [RIRPF 109.3] Las subvenciones corrientes y de capital y las indemnizaciones no cuentan para el
70 por ciento de las actividades agrícolas y ganaderas. -/
theorem lasSubvencionesNoCuentanEnElSetentaPorCientoAgrario :
    alcanzaElSetentaPorCiento (euros 7000) (ingresosComputablesDeLaExplotacion
      { clase := .agricola, ingresosConRetencion := euros 7000, ingresosTotales := euros 12000,
        subvencionesEIndemnizaciones := euros 2000 }) = true := by decide

/-- [RIRPF 109.3] Sin excluir las subvenciones, los mismos ingresos no alcanzarían el 70 por
ciento. -/
theorem sinExcluirLasSubvencionesNoSeAlcanzaElUmbral :
    alcanzaElSetentaPorCiento (euros 7000) (euros 12000) = false := by decide

/-- [RIRPF 109.3] Una explotación agrícola con el 70 por ciento de sus ingresos computables
retenidos está exceptuada. -/
theorem laExplotacionAgricolaRetenidaEstaExceptuada (d : DatosDeLaExencion)
    (hClase : d.clase = .agricola)
    (h : alcanzaElSetentaPorCiento d.ingresosConRetencion
      (d.ingresosTotales - d.subvencionesEIndemnizaciones) = true) :
    exceptuado d = true := by
  have h1 : exceptuadoPorRetencionAgraria d = true := by
    unfold exceptuadoPorRetencionAgraria ingresosComputablesDeLaExplotacion
    rw [hClase]
    simp [ClaseActividad.esAgricolaOGanadera, h]
  simp [exceptuado, exceptuadoPorRetencion, h1]

/-- [RIRPF 109.3] y [RIRPF 109.4] La actividad forestal se exceptúa con el mismo umbral que la
agrícola y la ganadera. -/
theorem laForestalYLaGanaderaSeExceptuanIgual :
    exceptuadoPorRetencionAgraria ⟨.forestal, .estimacionDirectaNormal, {}, euros 5000, euros 5000, 0⟩ =
      exceptuadoPorRetencionAgraria
        ⟨.ganadera, .estimacionDirectaNormal, {}, euros 5000, euros 5000, 0⟩ := by
  decide

/-- [RIRPF 109.2] y [RIRPF 109.5] En el año de inicio de la actividad la cifra de negocios se eleva
al año. -/
theorem elInicioDeActividadAnualizaLaCifra :
    cifraDeNegociosDelPeriodo ⟨true, euros 20000, true, 3, 0, 0⟩ = euros 80000 := by decide

/-- [RIRPF 109.5] En el año de inicio de la actividad el porcentaje se mide sobre los ingresos del
período a que se refiere el pago fraccionado: 3.000 de 4.000 euros retenidos en el primer trimestre
alcanzan el 70 por ciento, aunque no haya año natural anterior. -/
theorem enElAnioDeInicioSeMideSobreElTrimestre :
    alcanzaElSetentaPorCiento (euros 3000) (euros 4000) = true := by decide

/-- [RIRPF 109.2, 109.3 y 109.4] Laguna: las actividades pesqueras quedan excluidas de las letras a)
y b) del art. 109.2 y no figuran ni en el art. 109.3 ni en el art. 109.4, de modo que el Reglamento
no las exceptúa nunca y siempre hay que presentar el pago fraccionado por ellas en estimación directa.
Caso: un armador en estimación directa con 40.000 euros de cifra de negocios, cuota diferencial
negativa de 3.000 euros y el 95 por ciento de sus ingresos con retención está obligado a presentar
el pago fraccionado, mientras que un profesional en su misma situación no lo está.
Fuente: arts. 109.2, 109.3 y 109.4 RIRPF (BOE-A-2007-6820): el apartado 2 excluye de sus letras las
actividades pesqueras y los apartados 3 y 4 solo nombran las agrícolas, ganaderas y forestales. -/
theorem laActividadPesqueraSiempreEstaObligada (d : DatosDeLaExencion) (hClase : d.clase = .pesquera)
    (hMetodo : d.metodo.esEstimacionDirecta = true) : obligado d = true := by
  have h1 : d.clase.esAgrariaGanaderaForestalOPesquera = true := by
    rw [hClase]
    rfl
  have h2 : d.clase.esProfesional = false := by
    rw [hClase]
    rfl
  have h3 : d.clase.esAgricolaOGanadera = false := by
    rw [hClase]
    rfl
  have h4 : d.clase.esForestal = false := by
    rw [hClase]
    rfl
  simp [obligado, obligadoAAutoliquidar, exceptuado, exceptuadoPorRetencion,
    exceptuadoPorRetencionProfesional, exceptuadoPorRetencionAgraria,
    admiteLaExencionDeLasLetrasAYB, h1, h2, h3, h4, hMetodo]

/-! ## Importe del fraccionamiento (art. 110) -/

/-! ### Porcentaje del pago fraccionado (arts. 110.1.a, 110.2 y 110.4) -/

/-- [RIRPF 110.1.a)] y [LIRPF 101.11.a)] Datos que fijan el porcentaje del pago fraccionado en la
estimación directa. -/
structure DatosDelPorcentaje where
  /-- Importe neto de la cifra de negocios del último período cerrado, ya elevado al año. -/
  cifraDeNegocios : Centimos := 0
  /-- En ese período se ejercieron las actividades sujetas al método de estimación directa. -/
  seEjercieronLasActividades : Bool := true
  /-- La actividad tiene derecho a la deducción del art. 68.4 LIRPF. -/
  derechoALaDeduccionDel684 : Bool := false
  /-- El ejercicio se rige por la regla del 19 por ciento de la letra a) del apartado 11 del art. 101
  LIRPF, en vigor desde el 1 de enero de 2027 por el art. 2.1 del Real Decreto-ley 43/2026, de 24 de
  noviembre; `false` —el valor por defecto— deja el porcentaje en el 20 por ciento del art. 110.1.a)
  RIRPF, que es el que rige en 2026.
  Caso: con 100.000 euros de cifra de negocios y las actividades ejercidas en ese período, el porcentaje
  es el 20 por ciento si el ejercicio es 2026 y el 19 por ciento si es 2027.
  Fuente: art. 110.1.a) RIRPF (BOE-A-2007-6820); art. 101.11.a) LIRPF (BOE-A-2006-20764, con la nota
  «se modifica el apartado 11, con efectos desde 1 de enero de 2027»); e instrucción de la casilla 04
  del modelo 130, que para 2026 manda aplicar «el porcentaje del 20 por 100» sobre la casilla 03. -/
  aplicaLaReglaDelDiecinuevePorCiento : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 110.1.a)] y [LIRPF 101.11.a)] Porcentaje del pago fraccionado antes de la reducción del
apartado 2: el 20 por ciento y, cuando la regla del 19 por ciento está en vigor y la cifra de negocios
del último período cerrado es inferior a 250.000 euros o en él no se ejercieron las actividades, el 19
por ciento. La opción por el tipo medio no se formaliza como porcentaje, sino por el importe que fija
el [RIRPF 110.5]. -/
def porcentajeSinReduccion (d : DatosDelPorcentaje) : PuntosBasicos :=
  if !d.aplicaLaReglaDelDiecinuevePorCiento then 2000
  else if !d.seEjercieronLasActividades then 1900
  else if d.cifraDeNegocios < euros 250000 then 1900
  else 2000

/-- [RIRPF 110.2] Los porcentajes del apartado anterior se reducen en un 60 por ciento para las
actividades económicas que tengan derecho a la deducción del art. 68.4 LIRPF. -/
def porcentajeAplicable (d : DatosDelPorcentaje) : PuntosBasicos :=
  if d.derechoALaDeduccionDel684 then
    PagosACuenta.reducirSesentaPorCiento (porcentajeSinReduccion d)
  else porcentajeSinReduccion d

/-- [RIRPF 110.4] El contribuyente puede aplicar en cada pago fraccionado un porcentaje superior al
que le corresponde; nunca inferior. -/
def porcentajeAplicado (porcentajeComunicado : PuntosBasicos) (d : DatosDelPorcentaje) :
    PuntosBasicos :=
  max (porcentajeAplicable d) porcentajeComunicado

example : porcentajeSinReduccion {} = 2000 := by decide
example : porcentajeSinReduccion ⟨euros 300000, true, false, true⟩ = 2000 := by decide
example : porcentajeSinReduccion ⟨euros 249999, true, false, true⟩ = 1900 := by decide
example : porcentajeSinReduccion ⟨euros 249999, true, false, false⟩ = 2000 := by decide
example : porcentajeSinReduccion ⟨euros 300000, true, false, false⟩ = 2000 := by decide
example : porcentajeSinReduccion ⟨0, false, false, true⟩ = 1900 := by decide
example : porcentajeSinReduccion ⟨0, false, false, false⟩ = 2000 := by decide
example : porcentajeAplicable ⟨euros 300000, true, true, false⟩ = 800 := by decide
example : porcentajeAplicable ⟨euros 100000, true, true, true⟩ = 760 := by decide
example : porcentajeAplicado 2500 ⟨euros 300000, true, false, false⟩ = 2500 := by decide
example : porcentajeAplicado 1000 ⟨euros 300000, true, false, false⟩ = 2000 := by decide

/-- [RIRPF 110.2] La reducción del 60 por ciento no aumenta nunca el porcentaje: el 20 por ciento se
queda en el 8 y el 19 en el 7,6. -/
theorem laReduccionDelSesentaPorCientoNoAumentaElPorcentaje (d : DatosDelPorcentaje) :
    porcentajeAplicable d ≤ porcentajeSinReduccion d := by
  unfold porcentajeAplicable
  split
  · exact PagosACuenta.laReduccionSesentaNoAumentaElTipo _
  · exact Nat.le_refl _

/-- [RIRPF 110.2] Con derecho a la deducción del art. 68.4 LIRPF el 20 por ciento se queda en el 8 por
ciento. -/
theorem enCeutaYMelillaElVeintePorCientoEsElOcho :
    porcentajeAplicable ⟨euros 300000, true, true, false⟩ = 800 := by decide

/-- [RIRPF 110.4] El porcentaje que el contribuyente aplica nunca es inferior al que le
corresponde. -/
theorem elPorcentajeAplicadoNoBajaDelLegal (pb : PuntosBasicos) (d : DatosDelPorcentaje) :
    porcentajeAplicable d ≤ porcentajeAplicado pb d := by
  unfold porcentajeAplicado
  exact Nat.le_max_left _ _

/-- [RIRPF 110.1.a)] Con una cifra de negocios de 250.000 euros o más el porcentaje es el 20 por
ciento: el 19 por ciento no alcanza a ese tramo ([LIRPF 101.11.a)]). -/
theorem aPartirDeDoscientosCincuentaMilElPorcentajeEsElVeinte (d : DatosDelPorcentaje)
    (hEjercio : d.seEjercieronLasActividades = true) (hCifra : euros 250000 ≤ d.cifraDeNegocios) :
    porcentajeSinReduccion d = 2000 := by
  have hlt : ¬ d.cifraDeNegocios < euros 250000 := Nat.not_lt.mpr hCifra
  by_cases h : d.aplicaLaReglaDelDiecinuevePorCiento <;>
    simp [porcentajeSinReduccion, hEjercio, hlt, h]

/-- [LIRPF 101.11.a)] La regla del 19 por ciento no existe antes del 1 de enero de 2027: mientras no
esté en vigor, el porcentaje es el 20 por ciento cualquiera que sea la cifra de negocios. -/
theorem sinLaReglaDelDiecinueveElPorcentajeEsElVeinte (d : DatosDelPorcentaje)
    (h : d.aplicaLaReglaDelDiecinuevePorCiento = false) : porcentajeSinReduccion d = 2000 := by
  simp [porcentajeSinReduccion, h]

/-- [LIRPF 101.11.a)] Con la regla del 19 por ciento en vigor, una cifra de negocios de 249.999 euros
baja el porcentaje al 19 y 250.000 lo dejan en el 20. -/
theorem laReglaDelDiecinueveSoloAlcanzaAlTramoInferior :
    porcentajeSinReduccion ⟨euros 249999, true, false, true⟩ = 1900 ∧
      porcentajeSinReduccion ⟨euros 250000, true, false, true⟩ = 2000 := by decide

/-! ### Retenciones e ingresos a cuenta (art. 110.3.a) -/

/-- [RIRPF 110.3.a)] Supuestos en que se deducen las retenciones e ingresos a cuenta soportados desde
el primer día del año. -/
inductive SupuestoDeRetencion where
  /-- [RIRPF 110.3.a.1.º] Actividades profesionales en estimación directa, en cualquiera de sus
  modalidades. -/
  | actividadProfesional
  /-- [RIRPF 110.3.a.2.º] Arrendamiento de inmuebles urbanos que constituya actividad económica. -/
  | arrendamientoDeInmueblesUrbanos
  /-- [RIRPF 110.3.a.3.º] Cesión del derecho a la explotación de la imagen y demás rentas del art.
  75.2.b) RIRPF que constituyan actividad económica. -/
  | cesionDelDerechoALaImagen
  deriving Repr, DecidableEq

/-- [RIRPF 110.3.a)] Los tres supuestos de la letra a). -/
def supuestosDeRetencion : List SupuestoDeRetencion :=
  [.actividadProfesional, .arrendamientoDeInmueblesUrbanos, .cesionDelDerechoALaImagen]

/-- [RIRPF 110.3.a)] ¿Es la actividad uno de los supuestos que permiten deducir las retenciones del
año? Fuera de ellos la letra a) no autoriza la deducción: solo la letra b) la permite, y para las
actividades en estimación objetiva y las agrarias, que no van por este modelo. -/
def esUnSupuestoDeLaLetraA (s : Option SupuestoDeRetencion) : Bool := s.isSome

example : esUnSupuestoDeLaLetraA (some .actividadProfesional) = true := by decide
example : esUnSupuestoDeLaLetraA (some .arrendamientoDeInmueblesUrbanos) = true := by decide
example : esUnSupuestoDeLaLetraA none = false := by decide
example : supuestosDeRetencion.length = 3 := by decide

/-- [RIRPF 110.3.a)] Ningún supuesto de la letra a) queda fuera de la lista. -/
theorem losTresSupuestosEstanEnLaLista (s : SupuestoDeRetencion) :
    supuestosDeRetencion.contains s = true := by
  cases s <;> decide

/-! ### Rendimiento neto acumulado (art. 110.1.a) -/

/-- [RIRPF 30.2.ª] Gastos de difícil justificación del rendimiento neto acumulado: el 5 por ciento con
el tope de 2.000 euros anuales en la modalidad simplificada y ninguno en la normal (y en las demás, que
no se autoliquidan en este modelo). No proceden cuando el contribuyente opta por la reducción del art.
26.1 del Reglamento. -/
def gastosDeDificilJustificacionDelTrimestre (m : MetodoDeterminacion)
    (rendimientoNetoPrevioAcumulado : Centimos)
    (optaPorLaReduccionDelArticulo26Uno : Bool := false) : Centimos :=
  if m = .estimacionDirectaSimplificada then
    Reglamento.gastosDeDificilJustificacion rendimientoNetoPrevioAcumulado
      optaPorLaReduccionDelArticulo26Uno
  else 0

/-- [RIRPF 110.1.a)] Casillas 01, 02 y 06 del modelo: ingresos computables y gastos deducibles
acumulados desde el primer día del año hasta el último día del trimestre, y retenciones e ingresos a
cuenta soportados en ese mismo período. -/
structure AcumuladoDelTrimestre where
  /-- Ingresos computables acumulados. -/
  ingresosComputables : Centimos := 0
  /-- Gastos deducibles acumulados, sin el 5 por ciento de difícil justificación. -/
  gastosDeducibles : Centimos := 0
  /-- Retenciones e ingresos a cuenta soportados en el año hasta el fin del trimestre. -/
  retencionesSoportadas : Centimos := 0
  /-- [RIRPF 110.3.a)] Supuesto de la letra a) en que se encuadra la actividad; `none` si no es ninguno
  de los tres y entonces las retenciones no se deducen. -/
  supuestoDeRetencion : Option SupuestoDeRetencion := some .actividadProfesional
  deriving Repr, DecidableEq

/-- [RIRPF 110.3.a)] Casilla 06: retenciones e ingresos a cuenta deducibles. Solo lo son si la actividad
es uno de los tres supuestos de la letra a); fuera de ellos el precepto no autoriza la deducción. -/
def retencionesDeducibles (t : AcumuladoDelTrimestre) : Centimos :=
  if esUnSupuestoDeLaLetraA t.supuestoDeRetencion then t.retencionesSoportadas else 0

/-- [RIRPF 110.1.a)] Casilla 03: rendimiento neto acumulado, el de los ingresos computables menos los
gastos deducibles y los gastos de difícil justificación de la modalidad simplificada. Puede ser
negativo. -/
def rendimientoNetoAcumulado (m : MetodoDeterminacion) (a : AcumuladoDelTrimestre)
    (optaPorLaReduccionDelArticulo26Uno : Bool := false) : Saldo :=
  let previo : Saldo := (a.ingresosComputables : Saldo) - (a.gastosDeducibles : Saldo)
  previo - (gastosDeDificilJustificacionDelTrimestre m (partePositiva previo)
    optaPorLaReduccionDelArticulo26Uno : Saldo)

/-- [RIRPF 110.1.a)] Casilla 04: el porcentaje sobre el rendimiento neto acumulado. Con rendimiento
nulo o negativo no hay cuota. -/
def cuotaDelTrimestre (pb : PuntosBasicos) (r : Saldo) : Centimos :=
  if r ≤ 0 then 0 else aplicarPB r.toNat pb

example : gastosDeDificilJustificacionDelTrimestre .estimacionDirectaSimplificada (euros 20000) =
  euros 1000 := by decide
example : gastosDeDificilJustificacionDelTrimestre .estimacionDirectaNormal (euros 20000) = 0 := by
  decide
example : gastosDeDificilJustificacionDelTrimestre .estimacionDirectaSimplificada (euros 80000) =
  euros 2000 := by decide
example : gastosDeDificilJustificacionDelTrimestre .estimacionDirectaSimplificada (euros 20000) true =
  0 := by decide
example : gastosDeDificilJustificacionDelTrimestre .estimacionDirectaNormal (euros 20000) true = 0 := by
  decide
example : rendimientoNetoAcumulado .estimacionDirectaSimplificada
  ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ = 285000 := by decide
example : rendimientoNetoAcumulado .estimacionDirectaNormal
  ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ = 300000 := by decide
example : rendimientoNetoAcumulado .estimacionDirectaSimplificada
  ⟨euros 100, euros 500, 0, some .actividadProfesional⟩ = -40000 := by decide
example : rendimientoNetoAcumulado .estimacionDirectaSimplificada
  ⟨euros 4000, euros 1000, 0, none⟩ = 285000 := by decide
example : rendimientoNetoAcumulado .estimacionDirectaSimplificada
  ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ true = 300000 := by decide
example : retencionesDeducibles ⟨euros 4000, 0, euros 700, some .actividadProfesional⟩ =
  euros 700 := by decide
example : retencionesDeducibles ⟨euros 4000, 0, euros 700, some .cesionDelDerechoALaImagen⟩ =
  euros 700 := by decide
example : retencionesDeducibles ⟨euros 4000, 0, euros 700, none⟩ = 0 := by decide
example : cuotaDelTrimestre 2000 285000 = 57000 := by decide
example : cuotaDelTrimestre 2000 (-400) = 0 := by decide
example : cuotaDelTrimestre 2000 0 = 0 := by decide

/-- [RIRPF 110.3.a)] Sin supuesto de la letra a) no se deducen retenciones, por muchas que se hayan
soportado. -/
theorem sinSupuestoNoHayDeduccionDeRetenciones (t : AcumuladoDelTrimestre)
    (h : t.supuestoDeRetencion = none) : retencionesDeducibles t = 0 := by
  simp [retencionesDeducibles, esUnSupuestoDeLaLetraA, h]

/-- [RIRPF 30.2.ª] Cuando el contribuyente opta por la reducción del art. 26.1 del Reglamento no hay
gastos de difícil justificación: los 4.000 euros de ingresos menos 1.000 de gastos valen 3.000 de
rendimiento neto y no 2.850. -/
theorem conLaReduccionDelArticulo26UnoNoHayGastosDeDificilJustificacion :
    rendimientoNetoAcumulado .estimacionDirectaSimplificada
        ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ true = 300000 ∧
      rendimientoNetoAcumulado .estimacionDirectaSimplificada
        ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ false = 285000 := by decide

/-- [RIRPF 110.1.a)] El rendimiento neto acumulado nunca es mayor que los ingresos computables: los
gastos y el 5 por ciento de difícil justificación solo lo reducen. -/
theorem elRendimientoNetoNoSuperaLosIngresos (m : MetodoDeterminacion) (a : AcumuladoDelTrimestre) :
    rendimientoNetoAcumulado m a ≤ (a.ingresosComputables : Saldo) := by
  unfold rendimientoNetoAcumulado
  dsimp only
  refine Int.le_trans (Int.sub_le_self _ ?_) (Int.sub_le_self _ ?_)
  · exact Int.natCast_nonneg _
  · exact Int.natCast_nonneg _

/-- [RIRPF 110.1.a)] Sin rendimiento neto acumulado no hay cuota que ingresar. -/
theorem sinRendimientoNoHayCuota (pb : PuntosBasicos) (h : r ≤ 0) :
    cuotaDelTrimestre pb r = 0 := by
  unfold cuotaDelTrimestre
  simp [h]

/-- [RIRPF 110.1.a)] La cuota del trimestre nunca supera el rendimiento neto cuando el porcentaje no
pasa del 100 por ciento. -/
theorem laCuotaNoSuperaElRendimiento (r : Saldo) (pb : PuntosBasicos) (h : pb ≤ 10000) :
    cuotaDelTrimestre pb r ≤ r.toNat := by
  unfold cuotaDelTrimestre
  split
  · exact Nat.zero_le _
  · exact PagosACuenta.aplicarPB_le_self _ _ h

/-! ### Minoración por rendimientos netos del ejercicio anterior (art. 110.3.c) -/

/-- [RIRPF 110.3.c)] Cuantía de la minoración según los rendimientos netos del ejercicio anterior:
100 euros hasta 9.000, 75 hasta 10.000, 50 hasta 11.000 y 25 hasta 12.000. -/
def minoracionPorRendimientosNetos (rendimientosNetosDelAnioAnterior : Centimos) : Centimos :=
  if rendimientosNetosDelAnioAnterior ≤ euros 9000 then euros 100
  else if rendimientosNetosDelAnioAnterior ≤ euros 10000 then euros 75
  else if rendimientosNetosDelAnioAnterior ≤ euros 11000 then euros 50
  else if rendimientosNetosDelAnioAnterior ≤ euros 12000 then euros 25
  else 0

example : minoracionPorRendimientosNetos (euros 9000) = euros 100 := by decide
example : minoracionPorRendimientosNetos 900001 = euros 75 := by decide
example : minoracionPorRendimientosNetos (euros 10000) = euros 75 := by decide
example : minoracionPorRendimientosNetos 1000001 = euros 50 := by decide
example : minoracionPorRendimientosNetos (euros 11000) = euros 50 := by decide
example : minoracionPorRendimientosNetos 1100001 = euros 25 := by decide
example : minoracionPorRendimientosNetos (euros 12000) = euros 25 := by decide
example : minoracionPorRendimientosNetos 1200001 = 0 := by decide
example : minoracionPorRendimientosNetos 0 = euros 100 := by decide

/-- [RIRPF 110.3.c)] La minoración nunca supera los 100 euros. -/
theorem laMinoracionNoSuperaCienEuros (r : Centimos) :
    minoracionPorRendimientosNetos r ≤ euros 100 := by
  by_cases h1 : r ≤ euros 9000
  · simp [minoracionPorRendimientosNetos, h1] <;> decide
  · by_cases h2 : r ≤ euros 10000
    · simp [minoracionPorRendimientosNetos, h1, h2] <;> decide
    · by_cases h3 : r ≤ euros 11000
      · simp [minoracionPorRendimientosNetos, h1, h2, h3] <;> decide
      · by_cases h4 : r ≤ euros 12000
        · simp [minoracionPorRendimientosNetos, h1, h2, h3, h4] <;> decide
        · simp [minoracionPorRendimientosNetos, h1, h2, h3, h4] <;> decide

/-- [RIRPF 110.3.c)] Por encima de 12.000 euros de rendimientos netos del ejercicio anterior no hay
minoración. -/
theorem sinMinoracionPorEncimaDeDoceMil (r : Centimos) (h : euros 12000 < r) :
    minoracionPorRendimientosNetos r = 0 := by
  have h' : 1200000 < r := by
    have hk : euros 12000 = 1200000 := by decide
    rwa [hk] at h
  have h9 : ¬ r ≤ euros 9000 := by
    have hk : euros 9000 = 900000 := by decide
    rw [hk]
    exact Nat.not_le.mpr (Nat.lt_of_le_of_lt (by decide : 900000 ≤ 1200000) h')
  have h10 : ¬ r ≤ euros 10000 := by
    have hk : euros 10000 = 1000000 := by decide
    rw [hk]
    exact Nat.not_le.mpr (Nat.lt_of_le_of_lt (by decide : 1000000 ≤ 1200000) h')
  have h11 : ¬ r ≤ euros 11000 := by
    have hk : euros 11000 = 1100000 := by decide
    rw [hk]
    exact Nat.not_le.mpr (Nat.lt_of_le_of_lt (by decide : 1100000 ≤ 1200000) h')
  have h12 : ¬ r ≤ euros 12000 := by
    have hk : euros 12000 = 1200000 := by decide
    rw [hk]
    exact Nat.not_le.mpr (Nat.lt_of_le_of_lt (by decide : 1200000 ≤ 1200000) h')
  simp [minoracionPorRendimientosNetos, h9, h10, h11, h12]

/-- [RIRPF 110.3.c)] El cuadro es escalonado y sus tramos son cerrados por arriba: 9.000 euros
están en el tramo de 100 y 9.000,01 en el de 75. -/
theorem losTramosDelCuadroSonCerradosPorArriba :
    minoracionPorRendimientosNetos (euros 9000) = euros 100 ∧
      minoracionPorRendimientosNetos 900001 = euros 75 ∧
        minoracionPorRendimientosNetos (euros 12000) = euros 25 ∧
          minoracionPorRendimientosNetos 1200001 = 0 := by decide

/-! ### Deducción por vivienda habitual (art. 110.3.d) -/

/-- [RIRPF 110.3.d.1.º] Rendimientos íntegros previsibles que permiten la deducción: 33.007,2 euros. -/
def umbralDeRendimientosIntegros : Centimos := 3300720

/-- [RIRPF 110.3.d.1.º] Tope de la deducción por cada trimestre: 660,14 euros. -/
def topeTrimestralDeLaVivienda : Centimos := 66014

/-- [RIRPF 110.3.d.1.º] Porcentaje de la deducción por adquisición o rehabilitación de la vivienda
habitual con financiación ajena: el 2 por ciento del rendimiento neto acumulado. -/
def porcentajeDeLaViviendaHabitual : PuntosBasicos := 200

/-- [RIRPF 110.3.d.1.º] Datos de la deducción por adquisición o rehabilitación de la vivienda
habitual. -/
structure DatosDeLaViviendaHabitual where
  /-- El contribuyente tendrá derecho a la deducción de la disposición transitoria decimoctava de la
  Ley del Impuesto. -/
  tieneDerechoALaDeduccionDeLaDisposicionTransitoriaDecimoctava : Bool := false
  /-- Rendimientos íntegros previsibles del período: los del primer trimestre elevados al año. -/
  rendimientosIntegrosPrevisibles : Centimos := 0
  /-- Las cantidades se destinan a la adquisición o rehabilitación y no a la construcción o
  ampliación. -/
  seDestinanAAdquisicionORehabilitacion : Bool := true
  /-- Ejerce dos o más actividades comprendidas en ordinales distintos de la letra d). -/
  ordinalesDistintosDeLaLetraD : Bool := false
  /-- Ejerce dos o más actividades comprendidas en ordinales distintos de la letra a). -/
  ordinalesDistintosDeLaLetraA : Bool := false
  /-- Percibe rendimientos del trabajo y ha efectuado al pagador la comunicación del art. 88.1,
  párrafo segundo. -/
  comunicoAlPagadorDelTrabajo : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 110.3.d), párrafo final] El contribuyente ejerce dos o más actividades comprendidas en
ordinales distintos, según la lectura de `Criterios.ordinalesDistintosSonLosDeLaLetraD`. -/
def ejerceActividadesEnOrdinalesDistintos (c : Criterios) (d : DatosDeLaViviendaHabitual) : Bool :=
  if c.ordinalesDistintosSonLosDeLaLetraD then d.ordinalesDistintosDeLaLetraD
  else d.ordinalesDistintosDeLaLetraA

/-- [RIRPF 110.3.d)] Procede la deducción si el contribuyente tiene derecho a la de la disposición
transitoria decimoctava, sus rendimientos íntegros previsibles son inferiores a 33.007,2 euros, las
cantidades se destinan a adquisición o rehabilitación y no concurre ninguna de las exclusiones del
párrafo final. -/
def procedeLaDeduccionPorVivienda (c : Criterios) (d : DatosDeLaViviendaHabitual) : Bool :=
  d.tieneDerechoALaDeduccionDeLaDisposicionTransitoriaDecimoctava &&
    decide (d.rendimientosIntegrosPrevisibles < umbralDeRendimientosIntegros) &&
    d.seDestinanAAdquisicionORehabilitacion &&
    !ejerceActividadesEnOrdinalesDistintos c d &&
    !d.comunicoAlPagadorDelTrabajo

/-- [RIRPF 110.3.d)] Predicado decidible de la deducción por adquisición o rehabilitación de la
vivienda habitual. -/
def ProcedeLaDeduccionPorVivienda (c : Criterios) (d : DatosDeLaViviendaHabitual) : Prop :=
  procedeLaDeduccionPorVivienda c d = true

instance (c : Criterios) (d : DatosDeLaViviendaHabitual) :
    Decidable (ProcedeLaDeduccionPorVivienda c d) := by
  unfold ProcedeLaDeduccionPorVivienda
  infer_instance

/-- [RIRPF 110.3.d.1.º] Deducción por adquisición o rehabilitación de la vivienda habitual: el 2 por
ciento del rendimiento neto acumulado, con el tope de 660,14 euros por trimestre. -/
def deduccionPorViviendaHabitual (c : Criterios) (d : DatosDeLaViviendaHabitual)
    (rendimientoNetoAcumulado : Centimos) : Centimos :=
  if procedeLaDeduccionPorVivienda c d then
    minCentimos (aplicarPB rendimientoNetoAcumulado porcentajeDeLaViviendaHabitual)
      topeTrimestralDeLaVivienda
  else 0

/-- [RIRPF 110.3.d.1.º] Contribuyente con derecho a la deducción de la disposición transitoria
decimoctava y 21.000 euros de rendimientos íntegros previsibles. -/
def viviendaHabitual : DatosDeLaViviendaHabitual :=
  { tieneDerechoALaDeduccionDeLaDisposicionTransitoriaDecimoctava := true
    rendimientosIntegrosPrevisibles := euros 21000 }

example : procedeLaDeduccionPorVivienda {} viviendaHabitual = true := by decide
example : ProcedeLaDeduccionPorVivienda {} viviendaHabitual := by decide
example : ¬ ProcedeLaDeduccionPorVivienda {} { viviendaHabitual with
  comunicoAlPagadorDelTrabajo := true } := by decide
example : deduccionPorViviendaHabitual {} viviendaHabitual (euros 30000) = euros 600 := by decide
example : deduccionPorViviendaHabitual {} viviendaHabitual (euros 100000) =
  topeTrimestralDeLaVivienda := by decide
example : deduccionPorViviendaHabitual {} { viviendaHabitual with
  rendimientosIntegrosPrevisibles := umbralDeRendimientosIntegros } (euros 30000) = 0 := by decide
example : deduccionPorViviendaHabitual {} { viviendaHabitual with
  rendimientosIntegrosPrevisibles := umbralDeRendimientosIntegros - 1 } (euros 30000) = euros 600 :=
  by decide
example : deduccionPorViviendaHabitual {} { viviendaHabitual with
  comunicoAlPagadorDelTrabajo := true } (euros 30000) = 0 := by decide
example : deduccionPorViviendaHabitual {} { viviendaHabitual with
  seDestinanAAdquisicionORehabilitacion := false } (euros 30000) = 0 := by decide
example : deduccionPorViviendaHabitual {} { viviendaHabitual with
  ordinalesDistintosDeLaLetraD := true } (euros 30000) = 0 := by decide
example : deduccionPorViviendaHabitual {} { viviendaHabitual with
  ordinalesDistintosDeLaLetraA := true } (euros 30000) = euros 600 := by decide
example : deduccionPorViviendaHabitual { ordinalesDistintosSonLosDeLaLetraD := false }
  { viviendaHabitual with ordinalesDistintosDeLaLetraA := true } (euros 30000) = 0 := by decide

/-- [RIRPF 110.3.d.1.º] La deducción por vivienda habitual nunca supera los 660,14 euros por
trimestre. -/
theorem laDeduccionPorViviendaNoSuperaElTope (c : Criterios) (d : DatosDeLaViviendaHabitual)
    (r : Centimos) : deduccionPorViviendaHabitual c d r ≤ topeTrimestralDeLaVivienda := by
  unfold deduccionPorViviendaHabitual
  split
  · exact elMinimoNoExcedeElSegundo _ _
  · exact Nat.zero_le _

/-- [RIRPF 110.3.d.1.º] Con rendimientos íntegros previsibles de 33.007,2 euros o más no hay
deducción. -/
theorem sinDeduccionPorViviendaSiSeAlcanzanLosRendimientos (c : Criterios)
    (d : DatosDeLaViviendaHabitual) (r : Centimos)
    (h : umbralDeRendimientosIntegros ≤ d.rendimientosIntegrosPrevisibles) :
    deduccionPorViviendaHabitual c d r = 0 := by
  have hlt : ¬ d.rendimientosIntegrosPrevisibles < umbralDeRendimientosIntegros :=
    Nat.not_lt.mpr h
  have hf : decide (d.rendimientosIntegrosPrevisibles < umbralDeRendimientosIntegros) = false := by
    simp [hlt]
  simp [deduccionPorViviendaHabitual, procedeLaDeduccionPorVivienda, hf]

/-- [RIRPF 110.3.d), párrafo final] La comunicación al pagador de los rendimientos del trabajo excluye
la deducción por vivienda habitual. -/
theorem laComunicacionAlPagadorExcluyeLaDeduccion (c : Criterios)
    (d : DatosDeLaViviendaHabitual) (r : Centimos) (h : d.comunicoAlPagadorDelTrabajo = true) :
    deduccionPorViviendaHabitual c d r = 0 := by
  simp [deduccionPorViviendaHabitual, procedeLaDeduccionPorVivienda, h]

/-- [RIRPF 110.3.d), párrafo final] Quien destina las cantidades a la construcción o ampliación de la
vivienda no deduce el 2 por ciento. -/
theorem construirOAmpliarExcluyeLaDeduccion (c : Criterios) (d : DatosDeLaViviendaHabitual)
    (r : Centimos) (h : d.seDestinanAAdquisicionORehabilitacion = false) :
    deduccionPorViviendaHabitual c d r = 0 := by
  simp [deduccionPorViviendaHabitual, procedeLaDeduccionPorVivienda, h]

/-! ## Cálculo del trimestre (casillas 04 a 07 y 13 a 19) -/

/-- [RIRPF 110.1.a), párrafo segundo] Pago fraccionado que habría correspondido ingresar en un
trimestre si no se hubiera aplicado la letra c) del apartado 3: la cuota menos los pagos de los
trimestres anteriores, las retenciones y la deducción por vivienda habitual, sin bajar de cero. Lo que
se acumula es este importe —la variación de la casilla 05—, no la cuota acumulada del trimestre. -/
def pagoTeoricoDelTrimestre (previos cuota retenciones vivienda : Centimos) : Centimos :=
  cuota - (previos + retenciones + vivienda)

/-- [RIRPF 110.1.a), párrafo segundo] Casilla 05: suma de las cantidades positivas que habría
correspondido ingresar en los trimestres anteriores del mismo año, minorada en la deducción por vivienda
habitual de esas mismas declaraciones. -/
def pagosFraccionadosPrevios (pagos : List Centimos) : Centimos := pagos.sum

/-- Estado que se arrastra de un trimestre al siguiente: la casilla 05, con los pagos positivos ya
computados, y la casilla 15, con lo que no pudo deducirse. -/
structure EstadoDelAnio where
  /-- Pagos fraccionados positivos de los trimestres anteriores (casilla 05). -/
  pagosFraccionadosPrevios : Centimos := 0
  /-- Cantidad pendiente de deducir en los trimestres siguientes (casilla 15). -/
  pendienteDeDeducir : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 110.3.c), párrafo segundo] Diferencia que la minoración no pudo deducir por falta de
importe positivo. -/
def excesoDeLaMinoracion (minoracion disponible : Centimos) : Centimos :=
  minoracion - disponible

/-- [RIRPF 110.1.a), párrafo segundo, y 110.3.c), párrafo segundo] Cantidad que se traslada al
trimestre siguiente, según la lectura de `Criterios.arrastraTodoElResultadoNegativo`: solo el exceso
de la minoración que no cupo en el trimestre, o todo lo que quedó sin deducir. -/
def pendienteQueSeArrastra (c : Criterios) (minoracion disponible sinDeducir : Centimos) :
    Centimos :=
  if c.arrastraTodoElResultadoNegativo then sinDeducir
  else minCentimos (excesoDeLaMinoracion minoracion disponible) sinDeducir

/-- El mínimo de dos importes es el primero cuando no es mayor que el segundo. -/
theorem elMinimoEsElPrimeroSiEsMenor (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  simp [minCentimos, h]

/-- Liquidación de un trimestre: lo que se ingresa y lo que pasa al trimestre siguiente. -/
structure LiquidacionDelTrimestre where
  /-- Casilla 04: el importe resultante de aplicar el porcentaje al rendimiento neto acumulado de la
  casilla 03; cero si la casilla 03 es negativa. -/
  cuota : Centimos := 0
  /-- Casilla 05: pagos fraccionados positivos de los trimestres anteriores. -/
  pagosFraccionadosPrevios : Centimos := 0
  /-- Casilla 06: retenciones e ingresos a cuenta soportados en el año. -/
  retencionesSoportadas : Centimos := 0
  /-- Casilla 16: la deducción por adquisición o rehabilitación de la vivienda habitual del art.
  110.3.d), después de la minoración. -/
  deduccionPorVivienda : Centimos := 0
  /-- Casilla 13: la minoración del art. 110.3.c) efectivamente aplicada. -/
  minoracionAplicada : Centimos := 0
  /-- Casilla 15: la cantidad pendiente de trimestres anteriores efectivamente deducida. -/
  pendienteAplicado : Centimos := 0
  /-- Casilla 19: el resultado de la autoliquidación, la casilla 07 menos las casillas 13, 15 y 16;
  puede ser negativo. -/
  resultado : Saldo := 0
  /-- Importe a ingresar: la parte positiva de la casilla 19. -/
  aIngresar : Centimos := 0
  /-- Lo que pasa al trimestre siguiente: el resultado negativo que se consigna en la casilla 15 de la
  autoliquidación siguiente. -/
  pendienteSiguiente : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 110.1.a), 110.3.a), 110.3.c) y 110.3.d)] Liquidación del trimestre: el porcentaje sobre el
rendimiento neto acumulado, menos los pagos fraccionados de los trimestres anteriores, las
retenciones soportadas, la deducción por vivienda habitual y la minoración, con lo que no cabe en el
trimestre trasladado al siguiente. Ejercitada la opción por el tipo medio, el importe de cada pago es el
del art. 110.5 y no el del porcentaje de la letra a) del apartado 1 (`opcion`), y en ese camino las
casillas 04 a 17 no se rellenan: el importe no resulta del porcentaje ni de restar la minoración ni la
deducción por vivienda. -/
def liquidarTrimestre (c : Criterios) (estado : EstadoDelAnio)
    (cuota retenciones vivienda minoracion : Centimos) (opcion : Option Centimos := none) :
    LiquidacionDelTrimestre :=
  match opcion with
  | some importe =>
    { pagosFraccionadosPrevios := estado.pagosFraccionadosPrevios
      retencionesSoportadas := retenciones
      deduccionPorVivienda := vivienda
      resultado := (importe : Saldo)
      aIngresar := importe }
  | none =>
    let previos := estado.pagosFraccionadosPrevios
    let disponible := cuota - (previos + retenciones + vivienda)
    let minoracionAplicada := minCentimos minoracion disponible
    let pendienteAplicado := minCentimos estado.pendienteDeDeducir (disponible - minoracionAplicada)
    let aIngresar := disponible - (minoracionAplicada + pendienteAplicado)
    let deducciones := previos + retenciones + vivienda + minoracion + estado.pendienteDeDeducir
    let sinDeducir := deducciones - cuota
    { cuota := cuota
      pagosFraccionadosPrevios := previos
      retencionesSoportadas := retenciones
      deduccionPorVivienda := vivienda
      minoracionAplicada := minoracionAplicada
      pendienteAplicado := pendienteAplicado
      resultado := (aIngresar : Saldo) - (sinDeducir : Saldo)
      aIngresar := aIngresar
      pendienteSiguiente := pendienteQueSeArrastra c minoracion disponible sinDeducir }

example : pagoTeoricoDelTrimestre 0 (euros 4000) (euros 1000) 0 = euros 3000 := by decide
example : pagoTeoricoDelTrimestre 0 (euros 500) (euros 700) 0 = 0 := by decide
example : pagoTeoricoDelTrimestre (euros 2000) (euros 6000) 0 0 = euros 4000 := by decide
example : pagosFraccionadosPrevios [euros 3000, 0, euros 500] = euros 3500 := by decide

/-- [RIRPF 110.5] Ejercitada la opción por el tipo medio, cada trimestre ingresa el importe del
precepto: 3.000 euros, sin que el porcentaje del art. 110.1.a) intervenga. -/
example : (liquidarTrimestre {} {} (euros 2000) 0 0 0 (some (euros 3000))).aIngresar =
  euros 3000 := by decide

/-- Un trimestre con 570 euros de cuota y 100 de minoración ingresa 470 euros. -/
example : (liquidarTrimestre {} {} (euros 570) 0 0 (euros 100)).aIngresar = euros 470 := by decide

/-- Un trimestre con 570 euros de cuota y 570 ya ingresados no ingresa nada y arrastra los 100 euros de
la minoración. -/
example : (liquidarTrimestre {} ⟨euros 570, 0⟩ (euros 570) 0 0 (euros 100)).aIngresar = 0 := by
  decide
example : (liquidarTrimestre {} ⟨euros 570, 0⟩ (euros 570) 0 0 (euros 100)).pendienteSiguiente =
  euros 100 := by decide
example : (liquidarTrimestre {} ⟨euros 570, 0⟩ (euros 570) 0 0 (euros 100)).resultado = -10000 := by
  decide

/-- Un trimestre con 500 euros de cuota y 700 de retenciones no ingresa nada ni arrastra cantidad
alguna: la lectura adoptada no computa el exceso de retenciones como pendiente. -/
example : (liquidarTrimestre {} {} (euros 500) (euros 700) 0 0).aIngresar = 0 := by decide
example : (liquidarTrimestre {} {} (euros 500) (euros 700) 0 0).resultado = -20000 := by decide
example : (liquidarTrimestre {} {} (euros 500) (euros 700) 0 0).pendienteSiguiente = 0 := by decide

/-- Con la otra lectura, el exceso de retenciones se arrastra al trimestre siguiente. -/
example : (liquidarTrimestre { arrastraTodoElResultadoNegativo := true } {} (euros 500) (euros 700) 0
  0).pendienteSiguiente = euros 200 := by decide

/-- [RIRPF 110.1.a), párrafo segundo] Con la lectura adoptada, lo que se arrastra es el exceso de la
minoración que no cupo en el trimestre. -/
theorem elPendienteAdoptadoEsElExceso (minoracion disponible sinDeducir : Centimos) :
    pendienteQueSeArrastra {} minoracion disponible sinDeducir =
      minCentimos (minoracion - disponible) sinDeducir := by
  unfold pendienteQueSeArrastra excesoDeLaMinoracion
  rfl

/-- [RIRPF 110.3.c), párrafo segundo] La minoración que no cabe en un trimestre se arrastra íntegra al
siguiente cuando no hay más que deducir. -/
theorem elExcesoDeLaMinoracionSeArrastra (disponible minoracion sinDeducir : Centimos)
    (h : disponible < minoracion) (h2 : minoracion - disponible ≤ sinDeducir) :
    pendienteQueSeArrastra {} minoracion disponible sinDeducir = minoracion - disponible ∧
      0 < pendienteQueSeArrastra {} minoracion disponible sinDeducir := by
  have hpos : 0 < minoracion - disponible := Nat.sub_pos_of_lt h
  rw [elPendienteAdoptadoEsElExceso, elMinimoEsElPrimeroSiEsMenor _ _ h2]
  exact ⟨rfl, hpos⟩

/-- Lo que se arrastra nunca supera lo que quedó sin deducir. -/
theorem elPendienteNoSuperaLoNoDeducido (c : Criterios) (minoracion disponible sinDeducir : Centimos) :
    pendienteQueSeArrastra c minoracion disponible sinDeducir ≤ sinDeducir := by
  unfold pendienteQueSeArrastra
  by_cases h : c.arrastraTodoElResultadoNegativo
  · simp [h]
  · simp only [h]
    exact elMinimoNoExcedeElSegundo _ _

/-- [RIRPF 110.1.a)] Lo que se ingresa en un trimestre nunca supera su cuota. -/
theorem loIngresadoNoSuperaLaCuota (c : Criterios) (e : EstadoDelAnio)
    (cuota retenciones vivienda minoracion : Centimos) :
    (liquidarTrimestre c e cuota retenciones vivienda minoracion).aIngresar ≤ cuota := by
  unfold liquidarTrimestre
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [RIRPF 110.1.a)] Si no hay cuota no hay nada que ingresar, por muchas deducciones que queden
pendientes. -/
theorem sinCuotaNoSeIngresa (c : Criterios) (e : EstadoDelAnio)
    (retenciones vivienda minoracion : Centimos) :
    (liquidarTrimestre c e 0 retenciones vivienda minoracion).aIngresar = 0 := by
  unfold liquidarTrimestre minCentimos
  simp

/-- [RIRPF 110.3.c), párrafo segundo] La minoración aplicada en un trimestre nunca supera su
importe. -/
theorem laMinoracionAplicadaNoSuperaLaMinoracion (c : Criterios) (e : EstadoDelAnio)
    (cuota retenciones vivienda minoracion : Centimos) :
    (liquidarTrimestre c e cuota retenciones vivienda minoracion).minoracionAplicada ≤ minoracion := by
  unfold liquidarTrimestre
  exact elMinimoNoExcedeElPrimero _ _

/-! ## Liquidación de los cuatro trimestres y arrastre (art. 110) -/

/-- [RIRPF 110] Perfil del contribuyente durante el año. -/
structure PerfilDelAnio where
  /-- Método de determinación del rendimiento neto. -/
  metodo : MetodoDeterminacion := .estimacionDirectaNormal
  /-- Porcentaje del pago fraccionado que se aplica. -/
  porcentaje : PuntosBasicos := 2000
  /-- El contribuyente opta por la reducción del art. 26.1 del Reglamento, que excluye los gastos de
  difícil justificación del art. 30.2.ª -/
  optaPorLaReduccionDelArticulo26Uno : Bool := false
  /-- Rendimientos netos de actividades económicas del ejercicio anterior, para el art. 110.3.c). -/
  rendimientosNetosDelAnioAnterior : Centimos := 0
  /-- Datos de la deducción por vivienda habitual del art. 110.3.d). -/
  vivienda : DatosDeLaViviendaHabitual := {}
  /-- [RIRPF 110.5] Importe del pago fraccionado cuando se ha ejercitado la opción por el tipo medio;
  `none` si no se ha optado y rige el porcentaje. -/
  opcion : Option Centimos := none
  deriving Repr, DecidableEq

/-- [RIRPF 110.1.a) y 110.3] Liquidación de una lista de trimestres, arrastrando de cada uno al
siguiente los pagos fraccionados positivos (casilla 05) y lo que no pudo deducirse (casilla 15). -/
def liquidacionDeLosTrimestres (c : Criterios) (p : PerfilDelAnio) :
    List AcumuladoDelTrimestre → EstadoDelAnio → List LiquidacionDelTrimestre
  | [], _ => []
  | t :: ts, estado =>
    let r := rendimientoNetoAcumulado p.metodo t p.optaPorLaReduccionDelArticulo26Uno
    let cuota := cuotaDelTrimestre p.porcentaje r
    let retenciones := retencionesDeducibles t
    let vivienda := deduccionPorViviendaHabitual c p.vivienda (partePositiva r)
    let minoracion := minoracionPorRendimientosNetos p.rendimientosNetosDelAnioAnterior
    let l := liquidarTrimestre c estado cuota retenciones vivienda minoracion p.opcion
    let siguiente : EstadoDelAnio :=
      match p.opcion with
      | some _ => estado
      | none =>
        { pagosFraccionadosPrevios :=
            estado.pagosFraccionadosPrevios +
              pagoTeoricoDelTrimestre estado.pagosFraccionadosPrevios cuota retenciones vivienda
          pendienteDeDeducir := l.pendienteSiguiente }
    l :: liquidacionDeLosTrimestres c p ts siguiente

/-- [RIRPF 110] Liquidación de los cuatro trimestres del año, del primero al cuarto. -/
def liquidacionDelAnio (c : Criterios) (p : PerfilDelAnio)
    (t1 t2 t3 t4 : AcumuladoDelTrimestre) : List LiquidacionDelTrimestre :=
  liquidacionDeLosTrimestres c p [t1, t2, t3, t4] {}

/-- [RIRPF 110.1.a)] Total ingresado en el año: la suma de las casillas 19 positivas. -/
def totalIngresado (ls : List LiquidacionDelTrimestre) : Centimos := (ls.map (·.aIngresar)).sum

/-- [RIRPF 110.3.c), párrafo segundo] Lo que queda pendiente al cerrar el año: el resultado negativo de
la casilla 19 del cuarto trimestre, que ya no se consigna en la casilla 15 de ninguna otra
autoliquidación del ejercicio. -/
def pendienteAlCierre (ls : List LiquidacionDelTrimestre) : Centimos :=
  match ls.reverse with
  | [] => 0
  | l :: _ => l.pendienteSiguiente

/-- [RIRPF 110.3.c), párrafo segundo] Nada de lo pendiente al cerrar el año se aplica en el año
siguiente: la letra c) limita el arrastre a los pagos «correspondientes al mismo período
impositivo». -/
def pendienteQueSeAplicaEnElAnioSiguiente (_ : Centimos) : Centimos := 0

/-- [RIRPF 110.1.a), 110.2 y 110.4] Perfil del año a partir de los datos que fijan el porcentaje: el
contribuyente aplica el que le corresponde y, si quiere, uno superior, y el módulo lo lleva al cálculo
de los cuatro trimestres. -/
def perfilDelContribuyente (d : DatosDelPorcentaje) (rendimientosNetosDelAnioAnterior : Centimos)
    (vivienda : DatosDeLaViviendaHabitual) (porcentajeComunicado : PuntosBasicos)
    (metodo : MetodoDeterminacion) : PerfilDelAnio :=
  { metodo := metodo
    porcentaje := porcentajeAplicado porcentajeComunicado d
    rendimientosNetosDelAnioAnterior := rendimientosNetosDelAnioAnterior
    vivienda := vivienda }

/-- [RIRPF 110.2] Con derecho a la deducción del art. 68.4 LIRPF el 20 por ciento se queda en el 8 por
ciento también al calcular los trimestres. -/
example : (perfilDelContribuyente ⟨euros 300000, true, true, false⟩ 0 {} 0
  .estimacionDirectaNormal).porcentaje = 800 := by decide

/-- [RIRPF 110.4] El porcentaje comunicado, si es superior, es el que se aplica. -/
example : (perfilDelContribuyente ⟨euros 300000, true, false, false⟩ 0 {} 2500
  .estimacionDirectaNormal).porcentaje = 2500 := by decide

/-- Perfil de un profesional en estimación directa normal con 8.000 euros de rendimientos netos el año
anterior: le corresponde la minoración de 100 euros en cada trimestre. -/
def perfilConMinoracion : PerfilDelAnio :=
  { metodo := .estimacionDirectaNormal
    porcentaje := 2000
    rendimientosNetosDelAnioAnterior := euros 8000 }

/-- Perfil de un profesional al que no le corresponde la minoración: 20.000 euros de rendimientos netos
el año anterior. -/
def perfilSinMinoracion : PerfilDelAnio :=
  { metodo := .estimacionDirectaNormal
    porcentaje := 2000
    rendimientosNetosDelAnioAnterior := euros 20000 }

example : (liquidacionDelAnio {} perfilConMinoracion ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩).map
      (·.aIngresar) = [euros 1900, 0, 0, 0] := by decide

example : totalIngresado (liquidacionDelAnio {} perfilConMinoracion ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩) = euros 1900 := by
  decide

example : pendienteAlCierre (liquidacionDelAnio {} perfilConMinoracion ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩) = euros 100 := by
  decide

/-- [RIRPF 110.3.c), párrafo segundo] Las dos lecturas del arrastre no dan el mismo total: el año con 500
euros de cuota y 700 de retenciones en el primer trimestre y 1.000 y 700 en los tres restantes ingresa
300 euros sin arrastrar el exceso de retenciones, porque la casilla 06 es acumulada, y 100 si se
arrastra. -/
example : totalIngresado (liquidacionDelAnio { arrastraTodoElResultadoNegativo := true }
    { perfilSinMinoracion with rendimientosNetosDelAnioAnterior := euros 20000 }
    ⟨euros 2500, 0, euros 700, some .actividadProfesional⟩
    ⟨euros 5000, 0, euros 700, some .actividadProfesional⟩
    ⟨euros 5000, 0, euros 700, some .actividadProfesional⟩
    ⟨euros 5000, 0, euros 700, some .actividadProfesional⟩) = euros 100 := by decide

example : totalIngresado (liquidacionDelAnio {}
    { perfilSinMinoracion with rendimientosNetosDelAnioAnterior := euros 20000 }
    ⟨euros 2500, 0, euros 700, some .actividadProfesional⟩
    ⟨euros 5000, 0, euros 700, some .actividadProfesional⟩
    ⟨euros 5000, 0, euros 700, some .actividadProfesional⟩
    ⟨euros 5000, 0, euros 700, some .actividadProfesional⟩) = euros 300 := by decide

/-- Un año en el que el rendimiento acumulado crece: 10.000 euros en el primer trimestre y 30.000 en
el segundo. Los pagos suman la cuota acumulada del segundo trimestre. -/
example : (liquidacionDelAnio {} perfilSinMinoracion ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 30000, 0, 0, some .actividadProfesional⟩ ⟨euros 30000, 0, 0, some .actividadProfesional⟩ ⟨euros 30000, 0, 0, some .actividadProfesional⟩).map
      (·.aIngresar) = [euros 2000, euros 4000, 0, 0] := by decide

/-- Un profesional en estimación directa simplificada con 4.000 euros de ingresos y 1.000 de gastos en
cada trimestre: el 20 por ciento de 2.850 euros —los 3.000 menos los 150 del 5 por ciento de difícil
justificación— es 570 euros, que se ingresan en el primer trimestre. -/
example : (liquidacionDelAnio {} { perfilSinMinoracion with metodo := .estimacionDirectaSimplificada }
    ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩
    ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩ ⟨euros 4000, euros 1000, 0, some .actividadProfesional⟩).map (·.aIngresar) =
      [euros 570, 0, 0, 0] := by decide

/-- Las retenciones soportadas se deducen del pago del trimestre en que se acumulan: 1.200 euros de
retenciones sobre una cuota de 2.000 dejan 800 por ingresar. -/
example : (liquidacionDelAnio {} perfilSinMinoracion ⟨euros 10000, 0, euros 1200, some .actividadProfesional⟩
    ⟨euros 10000, 0, euros 1200, some .actividadProfesional⟩ ⟨euros 10000, 0, euros 1200, some .actividadProfesional⟩
    ⟨euros 10000, 0, euros 1200, some .actividadProfesional⟩).map (·.aIngresar) = [euros 800, 0, 0, 0] := by decide

/-- [RIRPF 110.1.a), párrafo segundo] La traza que delataba el doble cómputo: con 10.000, 20.000, 30.000
y 40.000 euros de rendimiento acumulado al 20 por ciento, cada trimestre ingresa 2.000 euros y el año
8.000, no los 4.000 que salían de restar dos veces los pagos de los trimestres anteriores. -/
example : (liquidacionDelAnio {} perfilSinMinoracion
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 20000, 0, 0, some .actividadProfesional⟩
    ⟨euros 30000, 0, 0, some .actividadProfesional⟩
    ⟨euros 40000, 0, 0, some .actividadProfesional⟩).map (·.aIngresar) =
      [euros 2000, euros 2000, euros 2000, euros 2000] := by decide

/-- [RIRPF 110.1.a)] El total del año es la cuota acumulada del cuarto trimestre: 8.000 euros. -/
example : totalIngresado (liquidacionDelAnio {} perfilSinMinoracion
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 20000, 0, 0, some .actividadProfesional⟩
    ⟨euros 30000, 0, 0, some .actividadProfesional⟩
    ⟨euros 40000, 0, 0, some .actividadProfesional⟩) = euros 8000 := by decide

/-- [RIRPF 110.1.a)] Los cuatro trimestres producen cuatro liquidaciones. -/
theorem losCuatroTrimestresProducenCuatroLiquidaciones (c : Criterios) (p : PerfilDelAnio)
    (t1 t2 t3 t4 : AcumuladoDelTrimestre) : (liquidacionDelAnio c p t1 t2 t3 t4).length = 4 := by
  unfold liquidacionDelAnio liquidacionDeLosTrimestres
  rfl

/-- [RIRPF 110.3.c), párrafo segundo] El pendiente que queda al cerrar el año no se aplica en el año
siguiente. -/
theorem elPendienteAlCierreNoPasaAlAnioSiguiente (p : Centimos) :
    pendienteQueSeAplicaEnElAnioSiguiente p = 0 := by
  rfl

/-- [RIRPF 110.1.a), párrafo segundo] La casilla 05 acumula el pago de cada trimestre anterior —la
cuota acumulada de ese trimestre menos los pagos que ya la redujeron—, no la cuota acumulada entera: sin
deducciones de ningún tipo, el pago de un trimestre es la variación de la cuota acumulada. -/
theorem elPagoTeoricoAcumulaSoloLoQueFalta (a b : Centimos) :
    pagoTeoricoDelTrimestre a b 0 0 = b - a := by
  unfold pagoTeoricoDelTrimestre
  simp

/-- [RIRPF 110.1.a)] Sin deducciones de ningún tipo y con cuotas acumuladas crecientes, lo ingresado
en dos trimestres suma la cuota acumulada del segundo: el pago fraccionado es acumulado y no se cobra
dos veces el mismo rendimiento. -/
theorem dosTrimestresSinDeduccionesSumanLaCuota (c1 c2 : Centimos) (h : c1 ≤ c2) :
    (liquidarTrimestre {} {} c1 0 0 0).aIngresar +
      (liquidarTrimestre {} ⟨pagoTeoricoDelTrimestre 0 c1 0 0, 0⟩ c2 0 0 0).aIngresar = c2 := by
  have h1 : (liquidarTrimestre {} {} c1 0 0 0).aIngresar = c1 := by
    unfold liquidarTrimestre minCentimos
    simp
  have h2 : pagoTeoricoDelTrimestre 0 c1 0 0 = c1 := by
    unfold pagoTeoricoDelTrimestre
    simp
  have h3 : (liquidarTrimestre {} ⟨c1, 0⟩ c2 0 0 0).aIngresar = c2 - c1 := by
    unfold liquidarTrimestre minCentimos
    simp
  rw [h1, h2, h3]
  exact Nat.add_sub_of_le h

/-- [RIRPF 110.1.a), párrafo segundo] El pago de un trimestre es la variación de la cuota acumulada, no
la cuota acumulada entera: con cuotas acumuladas de 2.000, 4.000, 6.000 y 8.000 euros, los cuatro pagos
suman 8.000 euros —2.000 cada uno— y no los 4.000 que resultan de computar dos veces los trimestres
anteriores. -/
theorem cuatroTrimestresSinDeduccionesSumanLaCuota (c1 c2 c3 c4 : Centimos)
    (h1 : c1 ≤ c2) (h2 : c2 ≤ c3) (h3 : c3 ≤ c4) :
    (liquidarTrimestre {} {} c1 0 0 0).aIngresar +
        (liquidarTrimestre {} ⟨c1, 0⟩ c2 0 0 0).aIngresar +
        (liquidarTrimestre {} ⟨c2, 0⟩ c3 0 0 0).aIngresar +
        (liquidarTrimestre {} ⟨c3, 0⟩ c4 0 0 0).aIngresar = c4 := by
  have i1 : (liquidarTrimestre {} {} c1 0 0 0).aIngresar = c1 := by
    unfold liquidarTrimestre minCentimos
    simp
  have i2 : (liquidarTrimestre {} ⟨c1, 0⟩ c2 0 0 0).aIngresar = c2 - c1 := by
    unfold liquidarTrimestre minCentimos
    simp
  have i3 : (liquidarTrimestre {} ⟨c2, 0⟩ c3 0 0 0).aIngresar = c3 - c2 := by
    unfold liquidarTrimestre minCentimos
    simp
  have i4 : (liquidarTrimestre {} ⟨c3, 0⟩ c4 0 0 0).aIngresar = c4 - c3 := by
    unfold liquidarTrimestre minCentimos
    simp
  rw [i1, i2, i3, i4, Nat.add_sub_of_le h1, Nat.add_sub_of_le h2, Nat.add_sub_of_le h3]

/-- [RIRPF 110.1.a), párrafo segundo] La minoración del art. 110.3.c) no reduce los pagos que se
deducen en los trimestres siguientes: el pago de referencia se calcula sin ella. -/
theorem laMinoracionNoReduceLosPagosPrevios (estado : EstadoDelAnio) (cuota retenciones vivienda a b :
    Centimos) :
    (liquidarTrimestre {} estado cuota retenciones vivienda a).pagosFraccionadosPrevios =
      (liquidarTrimestre {} estado cuota retenciones vivienda b).pagosFraccionadosPrevios := by
  unfold liquidarTrimestre
  rfl

/-- [RIRPF 110.1.a), párrafo segundo] El pago de referencia nunca es mayor que la cuota. -/
theorem elPagoTeoricoNoSuperaLaCuota (previos cuota retenciones vivienda : Centimos) :
    pagoTeoricoDelTrimestre previos cuota retenciones vivienda ≤ cuota := by
  unfold pagoTeoricoDelTrimestre
  exact Nat.sub_le _ _

/-! ## Opción por el tipo medio de gravamen (art. 110.5) -/

/-- [RIRPF 110.5] Requisitos de la opción por el tipo medio de gravamen. -/
structure RequisitosDeLaOpcion where
  /-- Importe neto de la cifra de negocios del último período cerrado. -/
  cifraDeNegocios : Centimos := 0
  /-- En ese período se iniciaron las actividades, por lo que la cifra se eleva al año. -/
  seIniciaronLasActividades : Bool := false
  /-- Meses de duración del período. -/
  meses : Nat := 12
  /-- Cuota diferencial del art. 79 LIRPF de ese período. -/
  cuotaDiferencial : Saldo := 0
  /-- Se efectuaron pagos fraccionados en ese período en relación con las actividades. -/
  seEfectuaronPagosFraccionados : Bool := false
  /-- Se presentó la declaración censal en el mes de diciembre anterior. -/
  presentoLaDeclaracionCensalEnDiciembre : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 110.5.a)] La cifra de negocios del último período cerrado, elevada al año solo si en él se
iniciaron las actividades, es inferior a 250.000 euros. -/
def cumpleLaLetraADeLaOpcion (r : RequisitosDeLaOpcion) : Bool :=
  decide ((if r.seIniciaronLasActividades then
      PagosACuenta.cifraDeNegociosAnualizada r.cifraDeNegocios r.meses
    else r.cifraDeNegocios) < euros 250000)

/-- [RIRPF 110.5.b)] La cuota diferencial del período fue negativa y se efectuaron pagos fraccionados
en él. -/
def cumpleLaLetraBDeLaOpcion (r : RequisitosDeLaOpcion) : Bool :=
  decide (r.cuotaDiferencial < 0) && r.seEfectuaronPagosFraccionados

/-- [RIRPF 110.5] ¿Puede el contribuyente optar por el tipo medio de gravamen? Exige los requisitos de
las letras a) y b) y el ejercicio de la opción mediante la declaración censal del mes de diciembre
anterior, que el párrafo segundo del precepto impone. -/
def puedeOptarPorElTipoMedio (r : RequisitosDeLaOpcion) : Bool :=
  cumpleLaLetraADeLaOpcion r && cumpleLaLetraBDeLaOpcion r && r.presentoLaDeclaracionCensalEnDiciembre

/-- [RIRPF 110.5] Predicado decidible de la opción por el tipo medio de gravamen. -/
def PuedeOptarPorElTipoMedio (r : RequisitosDeLaOpcion) : Prop := puedeOptarPorElTipoMedio r = true

instance (r : RequisitosDeLaOpcion) : Decidable (PuedeOptarPorElTipoMedio r) := by
  unfold PuedeOptarPorElTipoMedio
  infer_instance

example : PuedeOptarPorElTipoMedio ⟨euros 100000, false, 12, -1000, true, true⟩ := by decide
example : ¬ PuedeOptarPorElTipoMedio ⟨euros 300000, false, 12, -1000, true, true⟩ := by decide

example : cumpleLaLetraADeLaOpcion ⟨euros 200000, false, 12, 0, false, true⟩ = true := by decide
example : cumpleLaLetraADeLaOpcion ⟨euros 250000, false, 12, 0, false, true⟩ = false := by decide
example : cumpleLaLetraADeLaOpcion ⟨euros 30000, true, 3, 0, false, true⟩ = true := by decide
example : cumpleLaLetraADeLaOpcion ⟨euros 70000, true, 3, 0, false, true⟩ = false := by decide
example : cumpleLaLetraADeLaOpcion ⟨euros 70000, false, 3, 0, false, true⟩ = true := by decide
example : cumpleLaLetraBDeLaOpcion ⟨0, false, 12, -1000, true, true⟩ = true := by decide
example : cumpleLaLetraBDeLaOpcion ⟨0, false, 12, -1000, false, true⟩ = false := by decide
example : puedeOptarPorElTipoMedio ⟨euros 100000, false, 12, -1000, true, true⟩ = true := by decide
example : puedeOptarPorElTipoMedio ⟨euros 300000, false, 12, -1000, true, true⟩ = false := by decide
example : puedeOptarPorElTipoMedio ⟨euros 100000, false, 12, -1000, true, false⟩ = false := by decide

/-- [RIRPF 110.5.a)] La cifra de negocios se eleva al año solo cuando las actividades se iniciaron en
el período: 70.000 euros en tres meses no alcanzan los 250.000 si no hubo inicio, y sí los alcanzan
—280.000— si lo hubo. -/
theorem laCifraSoloSeAnualizaSiSeIniciaronLasActividades :
    cumpleLaLetraADeLaOpcion ⟨euros 70000, false, 3, 0, false, true⟩ = true ∧
      cumpleLaLetraADeLaOpcion ⟨euros 70000, true, 3, 0, false, true⟩ = false := by decide

/-- [RIRPF 110.5], párrafo segundo: sin la declaración censal de diciembre no hay opción, aunque se
cumplan las dos letras del apartado. -/
theorem sinDeclaracionCensalNoHayOpcion (r : RequisitosDeLaOpcion)
    (h : r.presentoLaDeclaracionCensalEnDiciembre = false) : puedeOptarPorElTipoMedio r = false := by
  unfold puedeOptarPorElTipoMedio
  simp [h]

/-- [RIRPF 110.5] La opción exige que la cuota diferencial del período anterior haya sido negativa:
con cuota positiva no hay opción, sea cual sea la cifra de negocios. -/
theorem laOpcionExigeCuotaDiferencialNegativa (r : RequisitosDeLaOpcion)
    (h : 0 ≤ r.cuotaDiferencial) : puedeOptarPorElTipoMedio r = false := by
  have hlt : ¬ r.cuotaDiferencial < 0 := Int.not_lt.mpr h
  have hf : decide (r.cuotaDiferencial < 0) = false := by simp [hlt]
  unfold puedeOptarPorElTipoMedio cumpleLaLetraBDeLaOpcion
  simp [hf]

/-- `aplicarPB` es monótono en la base: una base mayor no da un pago menor. -/
theorem aplicarPBMonotonoEnLaBase {a b : Centimos} (h : a ≤ b) (pb : PuntosBasicos) :
    aplicarPB a pb ≤ aplicarPB b pb := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- `aplicarPB` es monótono en el tipo: un porcentaje mayor no da un pago menor. -/
theorem aplicarPBMonotonoEnElTipo (base : Centimos) {a b : PuntosBasicos} (h : a ≤ b) :
    aplicarPB base a ≤ aplicarPB base b := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [RIRPF 110.5] Los pagos de la opción son el 25 por ciento del resultado de aplicar al rendimiento
neto el tipo medio de gravamen general estatal y autonómico de los arts. 63.2 y 74.2 LIRPF —a los que
el precepto remite, y no al art. 101.11.a), que es la habilitación de la opción—, con la reducción del
60 por ciento del art. 68.4 LIRPF. -/
def importeDeLaOpcion (c : Criterios) (rendimientoNetoDelPeriodoAnterior rendimientoNetoAcumulado :
    Centimos) (tipoMedio : PuntosBasicos) (derechoALaDeduccionDel684 : Bool) : Centimos :=
  let base :=
    if c.cuantiaDelRendimientoEnLaOpcionEsLaDelPeriodoAnterior then rendimientoNetoDelPeriodoAnterior
    else rendimientoNetoAcumulado
  let pb :=
    if derechoALaDeduccionDel684 then PagosACuenta.reducirSesentaPorCiento tipoMedio else tipoMedio
  aplicarPB (aplicarPB base pb) 2500

/-- [RIRPF 110.5] Perfil del año de quien ha ejercitado la opción por el tipo medio: con la lectura del
Reglamento cada pago es el importe del art. 110.5 y no el porcentaje del art. 110.1.a); con la lectura
literal del párrafo 4.º de la letra a) del apartado 11 del art. 101 LIRPF, el tipo medio entra como
porcentaje y no hay importe fijo. -/
def perfilConLaOpcion (c : Criterios) (metodo : MetodoDeterminacion) (tipoMedio : PuntosBasicos)
    (rendimientoNetoDelPeriodoAnterior rendimientoNetoAcumulado : Centimos)
    (derechoALaDeduccionDel684 : Bool) : PerfilDelAnio :=
  if c.laOpcionSePagaComoElReglamento then
    { metodo := metodo
      porcentaje := 0
      opcion := some (importeDeLaOpcion c rendimientoNetoDelPeriodoAnterior rendimientoNetoAcumulado
        tipoMedio derechoALaDeduccionDel684) }
  else { metodo := metodo, porcentaje := tipoMedio }

example : importeDeLaOpcion {} (euros 40000) (euros 10000) 3000 false = euros 3000 := by decide
example : importeDeLaOpcion { cuantiaDelRendimientoEnLaOpcionEsLaDelPeriodoAnterior := false }
  (euros 40000) (euros 10000) 3000 false = euros 750 := by decide
example : importeDeLaOpcion {} (euros 40000) (euros 10000) 3000 true = euros 1200 := by decide
example : importeDeLaOpcion {} 0 0 3000 false = 0 := by decide

/-- [RIRPF 110.5] Ejercitada la opción, los cuatro trimestres ingresan el importe del precepto: con
40.000 euros de rendimiento neto del período anterior y un tipo medio del 30 por ciento, 3.000 euros
cada uno y 12.000 al año, en vez de los 2.000 que daría el porcentaje del art. 110.1.a). -/
example : (liquidacionDelAnio {}
    (perfilConLaOpcion {} .estimacionDirectaNormal 3000 (euros 40000) 0 false)
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩).map
      (·.aIngresar) = [euros 3000, euros 3000, euros 3000, euros 3000] := by decide

/-- [RIRPF 110.5] Sin la opción, los mismos trimestres van por el porcentaje del art. 110.1.a): 2.000
euros el primero y nada los demás porque la cuota acumulada no crece. -/
example : (liquidacionDelAnio {} { perfilSinMinoracion with porcentaje := 2000 }
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩
    ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩).map
      (·.aIngresar) = [euros 2000, 0, 0, 0] := by decide

/-- [RIRPF 110.5] Con la lectura literal del párrafo 4.º de la letra a) del apartado 11 del art. 101
LIRPF, el tipo medio entra como porcentaje y los cuatro pagos suman 3.000 euros en total, no 12.000. -/
theorem lasDosLecturasDeLaOpcionNoCoinciden :
    totalIngresado (liquidacionDelAnio {}
        (perfilConLaOpcion {} .estimacionDirectaNormal 3000 (euros 40000) 0 false)
        ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩
        ⟨euros 10000, 0, 0, some .actividadProfesional⟩
        ⟨euros 10000, 0, 0, some .actividadProfesional⟩) = euros 12000 ∧
      totalIngresado (liquidacionDelAnio {}
        { perfilConLaOpcion { laOpcionSePagaComoElReglamento := false } .estimacionDirectaNormal 3000
            (euros 40000) 0 false with
          rendimientosNetosDelAnioAnterior := euros 20000 }
        ⟨euros 10000, 0, 0, some .actividadProfesional⟩ ⟨euros 10000, 0, 0, some .actividadProfesional⟩
        ⟨euros 10000, 0, 0, some .actividadProfesional⟩
        ⟨euros 10000, 0, 0, some .actividadProfesional⟩) = euros 3000 := by decide

/-- [RIRPF 110.5] Cuatro pagos del 25 por ciento suman el tipo medio aplicado al rendimiento: 40.000
euros al 30 por ciento dan 3.000 euros por trimestre y 12.000 al año. -/
theorem losCuatroPagosDeLaOpcionSumanElTipoMedio :
    importeDeLaOpcion {} (euros 40000) 0 3000 false = euros 3000 ∧
      4 * importeDeLaOpcion {} (euros 40000) 0 3000 false = euros 12000 := by decide

/-- [RIRPF 110.5] La reducción del 60 por ciento por Ceuta y Melilla nunca aumenta el pago de la
opción. -/
theorem laReduccionDeLaOpcionNoAumentaElPago (c : Criterios) (r1 r2 : Centimos)
    (tipoMedio : PuntosBasicos) :
    importeDeLaOpcion c r1 r2 (PagosACuenta.reducirSesentaPorCiento tipoMedio) false ≤
      importeDeLaOpcion c r1 r2 tipoMedio false := by
  unfold importeDeLaOpcion
  simp only [Bool.false_eq_true, ite_false]
  exact aplicarPBMonotonoEnLaBase
    (aplicarPBMonotonoEnElTipo _ (PagosACuenta.laReduccionSesentaNoAumentaElTipo _)) 2500

/-! ## Declaración e ingreso (art. 111) -/

/-- [RIRPF 111.1] Plazo de presentación de un pago fraccionado. -/
structure PlazoDePresentacion where
  /-- Mes de apertura del plazo, contado desde enero. -/
  mes : Nat := 0
  /-- Primer día del plazo. -/
  diaDeInicio : Nat := 1
  /-- Último día del plazo. -/
  diaDeFin : Nat := 20
  /-- El plazo vence en el año siguiente al del ejercicio. -/
  venceEnElAnioSiguiente : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 111.1.a)] Del 1 al 20 de abril, de julio y de octubre para los tres primeros trimestres;
[RIRPF 111.1.b)] del 1 al 30 de enero del año siguiente para el cuarto. -/
def plazoDePresentacion : Trimestre → PlazoDePresentacion
  | .primero => ⟨4, 1, 20, false⟩
  | .segundo => ⟨7, 1, 20, false⟩
  | .tercero => ⟨10, 1, 20, false⟩
  | .cuarto => ⟨1, 1, 30, true⟩

/-- [RIRPF 111.1] ¿Cae la fecha dentro del plazo del trimestre del año del ejercicio indicado? -/
def estaEnPlazo (t : Trimestre) (anioDelEjercicio : Nat) (f : Fecha) : Bool :=
  let p := plazoDePresentacion t
  let anio := if p.venceEnElAnioSiguiente then anioDelEjercicio + 1 else anioDelEjercicio
  f.anio == anio && f.mes == p.mes &&
    decide (p.diaDeInicio ≤ f.dia && f.dia ≤ p.diaDeFin)

example : (plazoDePresentacion .primero).mes = 4 := by decide
example : (plazoDePresentacion .segundo).mes = 7 := by decide
example : (plazoDePresentacion .tercero).mes = 10 := by decide
example : estaEnPlazo .primero 2026 ⟨2026, 4, 1⟩ = true := by decide
example : estaEnPlazo .primero 2026 ⟨2026, 4, 20⟩ = true := by decide
example : estaEnPlazo .primero 2026 ⟨2026, 4, 21⟩ = false := by decide
example : estaEnPlazo .primero 2026 ⟨2026, 3, 31⟩ = false := by decide
example : estaEnPlazo .cuarto 2026 ⟨2027, 1, 30⟩ = true := by decide
example : estaEnPlazo .cuarto 2026 ⟨2027, 1, 31⟩ = false := by decide
example : estaEnPlazo .cuarto 2026 ⟨2026, 1, 30⟩ = false := by decide

/-- [RIRPF 111.1.a)] El plazo de los tres primeros trimestres acaba el día 20 y el del cuarto el día
30. -/
theorem elCuartoTrimestreTieneMasPlazo :
    (plazoDePresentacion .cuarto).diaDeFin > (plazoDePresentacion .tercero).diaDeFin := by decide

/-- [RIRPF 111.2] El Ministro de Economía y Hacienda puede prorrogar los plazos del artículo anterior:
la prórroga se suma al último día del plazo. -/
def plazoProrrogado (p : PlazoDePresentacion) (diasDeProrroga : Nat) : PlazoDePresentacion :=
  { p with diaDeFin := p.diaDeFin + diasDeProrroga }

example : (plazoProrrogado (plazoDePresentacion .primero) 5).diaDeFin = 25 := by decide

/-- [RIRPF 111.2] La prórroga solo puede ampliar el plazo, nunca acortarlo. -/
theorem laProrrogaNoAcortaElPlazo (p : PlazoDePresentacion) (diasDeProrroga : Nat) :
    p.diaDeFin ≤ (plazoProrrogado p diasDeProrroga).diaDeFin := by
  unfold plazoProrrogado
  simp

/-- [RIRPF 111.1.b)] El cuarto trimestre se declara en enero del año siguiente: el 30 de enero de 2027
es el último día del cuarto trimestre de 2026, y el 31 de diciembre de 2026 no lo es. -/
theorem elCuartoTrimestreVenceEnEneroDelAnioSiguiente :
    estaEnPlazo .cuarto 2026 ⟨2027, 1, 30⟩ = true ∧ estaEnPlazo .cuarto 2026 ⟨2026, 12, 31⟩ = false :=
  by decide

/-- [RIRPF 111.1.a)] Ningún trimestre se declara en el mes en que termina: el primero se declara en
abril y no en marzo. -/
theorem elPrimerTrimestreNoSeDeclaraEnMarzo :
    estaEnPlazo .primero 2026 ⟨2026, 3, 31⟩ = false := by decide

/-- [RIRPF 111.1], párrafo segundo: la declaración del trimestre. -/
inductive DeclaracionDelTrimestre where
  /-- Hay cantidad a ingresar. -/
  | positiva
  /-- No hay cantidad a ingresar. -/
  | negativa
  deriving Repr, DecidableEq

/-- [RIRPF 111.1], párrafo segundo: cuando no resultan cantidades a ingresar se presenta una
declaración negativa. -/
def declaracionDelTrimestre (aIngresar : Centimos) : DeclaracionDelTrimestre :=
  if aIngresar = 0 then .negativa else .positiva

/-- [RIRPF 111.1], párrafo segundo: la declaración se presenta siempre que exista obligación, aunque
no resulte cantidad a ingresar. -/
def hayQuePresentar (obligado : Bool) (_ : DeclaracionDelTrimestre) : Bool := obligado

example : declaracionDelTrimestre 0 = .negativa := by decide
example : declaracionDelTrimestre (euros 470) = .positiva := by decide
example : hayQuePresentar true (declaracionDelTrimestre 0) = true := by decide
example : hayQuePresentar false (declaracionDelTrimestre 0) = false := by decide

/-- [RIRPF 111.1], párrafo segundo: sin cantidad a ingresar no se deja de presentar la declaración;
solo cambia su signo. -/
theorem sinCantidadAIngresarLaDeclaracionEsNegativa (obligado : Bool) :
    declaracionDelTrimestre 0 = .negativa ∧
      hayQuePresentar obligado (declaracionDelTrimestre 0) = obligado := by
  refine ⟨by decide, ?_⟩
  unfold hayQuePresentar
  rfl

/-- [RIRPF 111.2] Periodicidad del pago fraccionado: la general trimestral y la semestral que puede
establecer el Ministro. -/
inductive Periodicidad where
  /-- Cuatro pagos al año ([RIRPF 111.1]). -/
  | trimestral
  /-- Dos pagos al año ([RIRPF 111.2]). -/
  | semestral
  deriving Repr, DecidableEq

/-- [RIRPF 111.1] La periodicidad general es la trimestral. -/
def periodicidadGeneral : Periodicidad := .trimestral

/-- [RIRPF 111.1] y [RIRPF 111.2] Número de pagos fraccionados al año según la periodicidad. -/
def numeroDePagos : Periodicidad → Nat
  | .trimestral => 4
  | .semestral => 2

example : numeroDePagos periodicidadGeneral = 4 := by decide
example : numeroDePagos .semestral = 2 := by decide

/-- [RIRPF 111.2] El ingreso semestral reduce a la mitad el número de pagos del año. -/
theorem elIngresoSemestralReduceLosPagosALaMitad :
    numeroDePagos .semestral * 2 = numeroDePagos .trimestral := by decide

/-- [RIRPF 111.3] El pago fraccionado se ingresa en el Tesoro Público como pago a cuenta del Impuesto
y tiene la consideración de deuda tributaria en todo caso ([LIRPF 99.1]). -/
def conceptoDelIngreso : PagosACuenta.ClasePagoACuenta := .pagoFraccionado

example : PagosACuenta.esDeudaTributaria conceptoDelIngreso = true := by decide

/-- [RIRPF 111.3] y [LIRPF 99.1] El importe que se declara en el modelo 130 es deuda tributaria, no un
depósito ni una garantía. -/
theorem elPagoFraccionadoEsDeudaTributaria :
    PagosACuenta.EsDeudaTributaria conceptoDelIngreso := by
  unfold PagosACuenta.EsDeudaTributaria conceptoDelIngreso
  rfl

end LeyEspanola.Autonomos.Modelo130Trimestral
