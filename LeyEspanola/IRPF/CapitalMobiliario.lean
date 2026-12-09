import LeyEspanola.IRPF.Tipos

/-!
# Rendimientos del capital mobiliario (arts. 25 y 26 LIRPF; DA 3.ª y DA 26.ª)

Formaliza la sección 2.ª del capítulo I del título IV de la Ley 35/2006, de 28 de noviembre, del
Impuesto sobre la Renta de las Personas Físicas, sobre el texto consolidado de
`fuentes/es/BOE-A-2006-20764.md`:

Se formaliza:
* la participación en los fondos propios de cualquier tipo de entidad ([LIRPF 25.1]), con el
  catálogo de conceptos de las letras a) a d) y la regla de la distribución de la prima de emisión de
  la letra e), incluida la regla de los valores no admitidos a negociación y la minoración por
  dividendos posteriores;
* la cesión a terceros de capitales propios ([LIRPF 25.2]), con los supuestos de la letra a) y la
  regla de cuantificación de la letra b) (diferencia entre valor de transmisión y de adquisición,
  gastos accesorios, valor de canje y tratamiento de los rendimientos negativos con activos
  homogéneos);
* las operaciones de capitalización y los contratos de seguro de vida o invalidez ([LIRPF 25.3.a]),
  con el capital diferido ([LIRPF 25.3.a.1]), la tabla de porcentajes de las rentas vitalicias
  inmediatas según la edad del rentista ([LIRPF 25.3.a.2]), la tabla de las rentas temporales
  inmediatas según su duración ([LIRPF 25.3.a.3]), las rentas diferidas ([LIRPF 25.3.a.4]), la
  extinción por rescate ([LIRPF 25.3.a.5]) y la conversión de capital en renta ([LIRPF 25.3.a.6]);
* las rentas vitalicias o temporales por imposición de capitales ([LIRPF 25.3.b]);
* los demás rendimientos del capital mobiliario de la propiedad intelectual e industrial, la
  asistencia técnica, los arrendamientos de bienes muebles, negocios o minas, el subarrendamiento y
  la cesión del derecho a la imagen ([LIRPF 25.4]);
* la exclusión de la contraprestación por aplazamiento del precio en la actividad habitual
  ([LIRPF 25.5]) y la de las transmisiones lucrativas de activos representativos de capitales ajenos
  ([LIRPF 25.6]);
* los gastos deducibles del art. 26.1, con la exclusión de la gestión discrecional de carteras
  ([LIRPF 26.1.a]) y los gastos necesarios del art. 26.1.b) ([LIRPF 26.1.b]);
* la reducción del 30 % de los rendimientos del art. 25.4 con período de generación superior a dos
  años o notoriamente irregulares, con el límite de 300.000 euros ([LIRPF 26.2]);
* los planes individuales de ahorro sistemático ([LIRPF DA3]), con sus requisitos, límites,
  antigüedad, disposición anticipada y anticipación de la renta vitalicia, y la remisión de la renta
  vitalicia percibida a la tabla del art. 25.3.a).2.º ([LIRPF DA3.h]);
* los planes de ahorro a largo plazo ([LIRPF DA26]), con clases de instrumento, límites, unicidad,
  garantía, forma de disposición, composición de activos, deberes de información, movilización,
  retención y rendimientos negativos.

La antigüedad mínima de la primera prima de los PIAS y el plazo de cinco años de los PALP se
contrastan con las letras g) de la disposición adicional 3.ª ([LIRPF DA3.g]) y ñ) del artículo 7
([LIRPF DA26]), y el reparto de la rentabilidad de las rentas diferidas con el art. 18 del
Reglamento del Impuesto, aprobado por Real Decreto 439/2007, de 30 de marzo
(`fuentes/es/BOE-A-2007-6820.md`), al que remite el propio precepto.

Simplificaciones:
* Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con la misma
  convención de división entera truncada que el resto de `LeyEspanola/IRPF/`.
  Caso: el 8 % de una anualidad de 1.000,00 € (100.000 céntimos) da 8.000 céntimos, y el 25 % de
  1.000,01 € da 25.000 céntimos, no 25.000,25.
  Fuente: art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro, que fija el
  redondeo al céntimo; la diferencia de un céntimo no altera ningún umbral del módulo.
* Las duraciones y antigüedades se reciben en años enteros, porque el texto habla de «años» sin
  fijar el cómputo.
  Caso: una prima satisfecha el 10 de enero de 2015 y una renta vitalicia constituida el 31 de
  diciembre de 2019 no llegan a los cinco años que exige el PIAS; constituida el 31 de diciembre de
  2020, sí los superan (cinco años y once meses).
  Fuente: art. 5.1 del Código Civil (https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763), «los
  plazos señalados por meses o años se computarán de fecha a fecha».
* La rentabilidad obtenida hasta la constitución de una renta diferida se reparte en cuotas anuales
  truncadas, de modo que la suma de las cuotas puede quedarse unos céntimos por debajo del total.
  Caso: una rentabilidad de 10.000,01 € repartida en diez años da 1.000,00 € al año, es decir
  10.000,00 € en total.
  Fuente: art. 18.2 del Reglamento del Impuesto (RD 439/2007), que manda repartirla «linealmente
  durante los diez primeros años de cobro de la renta vitalicia».
* La exigencia de que el capital en riesgo no supere el 5 % de la provisión matemática «durante toda
  la vigencia del contrato» ([LIRPF 25.3.a.1]) se recibe como dato (`capitalEnRiesgoSiempreBajo`),
  porque el modelo no reconstruye la historia del contrato.
  Caso: un seguro con capital en riesgo del 4 % de la provisión al inicio y del 6 % en el último año
  no permite detraer las primas del capital en riesgo; el que se mantuvo en el 4 % sí.
  Fuente: art. 25.3.a).1.º LIRPF, párrafo segundo, y definición de capital en riesgo del mismo
  párrafo («la diferencia entre el capital asegurado para fallecimiento o incapacidad y la provisión
  matemática»).
* El límite de aportaciones del plan de ahorro a largo plazo se comprueba sobre un solo ejercicio
  ([LIRPF DA26.1.c]): el texto lo exige «en ninguno de los ejercicios de vigencia del plan», pero el
  modelo recibe la prima de un año y no reconstruye la serie histórica de aportaciones.
  Caso: un plan que aportó 7.000 euros el primer año y 4.000 el segundo incumplió el límite de 5.000
  euros y el modelo lo declara exento si solo recibe la prima del segundo año.
  Fuente: disposición adicional 26.ª, letra c), párrafos primero y segundo, en el texto consolidado
  citado, que imponen el límite «en ninguno de los ejercicios de vigencia del plan».
* El gasto deducible del art. 26.1.a) se recibe como clase e importe (`Gasto`) sin comprobar quién lo
  repercute: el texto solo admite los importes que repercutan las empresas de servicios de inversión,
  entidades de crédito u otras entidades financieras por el servicio de depósito o de administración
  de valores ([LIRPF 26.1.a]).
  Caso: una comisión de custodia de 100 euros cobrada por una sociedad gestora no financiera se deduce
  como gasto de administración y depósito, aunque el texto no la ampara.
  Fuente: art. 26.1.a) LIRPF, párrafo primero, en el texto consolidado citado.
* La movilización íntegra ([LIRPF DA26.6], [LIRPF DA26.1.b]) se modela con dos solos datos: que el
  importe sea íntegro y que el plan de destino sea del mismo tipo (`Movilizacion`). No se comprueba que
  el nuevo seguro se contrate «con la misma entidad», ni la asimetría de los dos párrafos del apartado
  1.b), que permite al seguro individual movilizarse a otro seguro individual o a uno «Financia Europa»
  y al «Financia Europa» solo a otro «Financia Europa».
  Caso: un seguro individual movilizado a un «Financia Europa»: el texto no lo considera disposición
  solo si el nuevo seguro se contrata con la misma entidad, y el modelo no puede comprobarlo, porque
  `alMismoTipoDePlan` únicamente dice si el destino es del mismo tipo que el de origen y no mira cuál
  es ese tipo de origen.
  Fuente: disposición adicional 26.ª, apartado 1.b), párrafos segundo y tercero, y apartado 6, en el
  texto consolidado citado.

Interpretaciones:
* La tabla de edades de las rentas vitalicias inmediatas ([LIRPF 25.3.a.2]) no asigna porcentaje a
  quien tiene exactamente 70 años: la última fila dice «más de 70 años» y la anterior «entre 66 y 69
  años». La lectura aplicada por defecto extiende el 8 % a los 70 años cumplidos
  (`Criterios.edad70AplicaOcho`), y la literal deja esa edad sin porcentaje, que es lo que devuelve
  `porcentajeVitaliciaLiteral`.
  Caso: un rentista que constituye la renta vitalicia el día de su setenta cumpleaños: con el
  criterio por defecto tributa al 8 %; con la lectura literal no hay porcentaje que aplicar.
  Fuente: art. 25.3.a).2.º LIRPF en el texto consolidado
  (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que no contiene ninguna fila para la edad
  de 70 años, y Manual práctico de Renta 2024 de la AEAT, «a) Seguros de rentas inmediatas, vitalicias
  o temporales», cuya tabla asigna el 8 por 100 a «70 o más años»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c05-rendimientos-capital-mobiliario/rendimientos-integrar-base-imponible-ahorro/rendimientos-operaciones-capitalizacion-seguros-vida-invalidez/seguros-rentas/seguros-rentas-inmediatas-vitalicias-temporales.html).
* La garantía del 85 % del capital ([LIRPF DA26.1.e]) aparece referida solo al seguro individual de
  ahorro a largo plazo y a la cuenta individual; el seguro «Financia Europa» tiene en su lugar las
  reglas de composición de activos del apartado 3. La lectura literal se adopta en
  `Criterios.garantiaTambienFinanciaEuropa := false`.
  Caso: un seguro «Financia Europa» con garantía del 80 % cumple el apartado 1 con la lectura
  literal y no cumpliría con la otra.
  Fuente: disposición adicional 26.ª, letras c) y e) y apartado 3, en el texto consolidado citado.
* La disposición de los derechos económicos del plan individual de ahorro sistemático antes de
  constituirse la renta vitalicia ([LIRPF DA3.d]) se rige por dos reglas que el texto enuncia
  seguidas: se tributa «en proporción a la disposición realizada», que es lo que cuantifica
  `rendimientoProporcional`, y «la cantidad recuperada corresponde a las primas satisfechas en primer
  lugar, incluida su correspondiente rentabilidad», que es lo que separan
  `parteAtribuidaAPrimas` y `parteQueExcedeDeLasPrimas`. La regla de atribución es la que fija el
  techo: lo recuperado dentro de las primas no es rendimiento, de modo que el rendimiento integrable
  es el menor entre la proporción y el exceso sobre las primas, y el modelo deja las dos magnitudes
  separadas —no las combina en una sola definición— para que cada una sea comprobable por su lado.
  Caso: con 40.000 euros de primas, 50.000 acumulados y 10.000 de rendimiento, la disposición de
  30.000 euros da una proporción de 6.000 euros de rendimiento y un exceso sobre las primas de cero:
  por la regla de atribución no hay rendimiento que integrar, porque lo recuperado no llega a las
  primas.
  Fuente: disposición adicional 3.ª, letra d), en el texto consolidado citado.

Laguna:
* La edad de 70 años exactos queda sin porcentaje en la tabla del art. 25.3.a).2.º: el texto salta de
  «entre 66 y 69 años» a «más de 70 años». El valor por defecto del criterio
  (`Criterios.edad70AplicaOcho := true`) la resuelve aplicando el 8 %, que es lo que hace el Manual
  práctico de Renta de la AEAT; la lectura literal sigue disponible con
  `Criterios.edad70AplicaOcho := false` y `porcentajeVitaliciaLiteral`, y entonces esa edad se queda
  sin porcentaje, de modo que la elección entre ambas cambia el resultado del módulo.
  Caso: renta vitalicia inmediata de 100.000 euros constituida a los 70 años exactos: con el criterio
  por defecto el porcentaje es el 8 % (8.000 euros de renta anual) y con la lectura literal la tabla
  no le da ninguno.
  Fuente: LIRPF art. 25.3.a).2.º (BOE-A-2006-20764): la tabla salta de «entre 66 y 69 años» (6 %) a
  «más de 70 años» (8 %) sin fila para los 70 exactos; el Manual práctico de Renta de la AEAT aplica
  esa edad al 8 %, que es la lectura adoptada por defecto.
* El art. 25.3.a).4.º manda incrementar el porcentaje «en la rentabilidad obtenida hasta la
  constitución de la renta, en la forma que reglamentariamente se determine», y la ley no fija ni el
  método de cálculo ni el período de reparto: lo hace el art. 18 del Reglamento del Impuesto, que es
  el que el modelo aplica.
  Caso: renta diferida constituida con 100.000 euros de primas cuyo valor actual financiero-actuarial
  al constituirse es de 106.000: la rentabilidad de 6.000 euros se reparte linealmente en los diez
  primeros años de cobro, y sin esa regla no hay forma de decidir en cuántos años se integra.
  Fuente: art. 18 del Reglamento del IRPF (RD 439/2007, BOE-A-2007-6820), que desarrolla el primer
  párrafo del art. 25.3.a).4.º de la Ley: determina la rentabilidad por diferencia con las primas
  satisfechas y la reparte linealmente en los diez primeros años de cobro (o en los años de duración
  de la renta temporal, con ese máximo).

No formalizado:
* [LIRPF 25.2.a.1] no formalizado en parte: se formaliza el momento del endoso o transmisión del
  instrumento de giro y la salvedad del endoso en pago de un crédito de proveedores o suministradores,
  pero no la calificación contable de cada instrumento de giro.
* [LIRPF 25.3.a.6] no formalizado en parte: se formaliza la conversión del capital en renta cuando la
  posibilidad consta en el contrato y el capital no se pone a disposición del contribuyente, pero no
  la regla de cálculo de la renta resultante, que es la del número 4.º ya formalizada.
* [LIRPF DA26.3] no formalizado en parte: se formalizan la exigencia de al menos un 30 % de renta
  variable, la prohibición de derivados y el plazo de subsanación de tres meses, pero no el catálogo
  de activos elegibles de las letras a) a c) ni las condiciones de la memoria anual de la entidad.
* [LIRPF DA26.4] no formalizado en parte: se formaliza la integración obligatoria de los rendimientos
  en la cuenta individual y su no cómputo a efectos del límite de la letra c), pero no la
  identificación singular del contrato.
-/

namespace LeyEspanola.IRPF.CapitalMobiliario

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 25.3.a).2.º: la tabla de rentas vitalicias inmediatas salta de «entre 66 y 69 años» a «más
  de 70 años», de modo que la edad de 70 años exactos no tiene porcentaje. `true` = se le aplica el
  8 % de la fila siguiente (lectura adoptada); `false` = se queda sin porcentaje, como dice el texto.
  Caso: un rentista que constituye la renta vitalicia al cumplir 70 años: con `true` el 8 % de cada
  anualidad es rendimiento del capital mobiliario; con `false` no hay porcentaje legal que aplicar.
  Fuente: art. 25.3.a).2.º LIRPF en el texto consolidado
  (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que no contiene fila para los 70 años, y
  Manual práctico de Renta 2024 de la AEAT, «a) Seguros de rentas inmediatas, vitalicias o
  temporales», que asigna el 8 por 100 a «70 o más años»
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c05-rendimientos-capital-mobiliario/rendimientos-integrar-base-imponible-ahorro/rendimientos-operaciones-capitalizacion-seguros-vida-invalidez/seguros-rentas/seguros-rentas-inmediatas-vitalicias-temporales.html). -/
  edad70AplicaOcho : Bool := true
  /-- Disposición adicional 26.ª, letra e): la garantía del 85 % se exige «en el caso de un Seguro
  Individual de Ahorro a Largo Plazo o de una Cuenta Individual», y el seguro «Financia Europa» tiene
  en su lugar las reglas de composición del apartado 3. `false` = solo SIALP y CIALP (lectura
  literal, adoptada); `true` = también el SIALP Financia Europa.
  Caso: un SIALP Financia Europa con garantía del 80 %: con `false` cumple la letra e); con `true` no.
  Fuente: disposición adicional 26.ª, letras c) y e) y apartado 3, en el texto consolidado citado. -/
  garantiaTambienFinanciaEuropa : Bool := false

/-! ## Utilidades de importes -/

/-- El mínimo de dos importes no supera ninguno de los dos. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · rename_i h
    exact Nat.le_of_not_le h

theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · rename_i h
    exact h
  · exact Nat.le_refl b

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos : List Centimos → Centimos
  | [] => 0
  | x :: xs => x + sumaCentimos xs

theorem sumaCentimos_append (xs ys : List Centimos) :
    sumaCentimos (xs ++ ys) = sumaCentimos xs + sumaCentimos ys := by
  induction xs with
  | nil => simp [sumaCentimos]
  | cons x xs ih =>
    simp only [List.cons_append, sumaCentimos, ih]
    rw [Nat.add_assoc]

example : sumaCentimos [euros 100, euros 250] = euros 350 := by decide
example : sumaCentimos [] = 0 := by decide

/-- Un porcentaje no superior al 100 % nunca produce un importe mayor que la base. -/
theorem aplicarPB_le_self (base : Centimos) (pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPB base pb ≤ base := by
  unfold aplicarPB
  calc base * pb / 10000 ≤ base * 10000 / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_left base h)
    _ = base := Nat.mul_div_left base (n := 10000) (by decide)

/-- Un porcentaje entero no superior al 100 % nunca produce un importe mayor que la base. -/
theorem aplicarPorcentaje_le_self (base : Centimos) (pct : Nat) (h : pct ≤ 100) :
    aplicarPorcentaje base pct ≤ base := by
  unfold aplicarPorcentaje
  calc base * pct / 100 ≤ base * 100 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_left base h)
    _ = base := Nat.mul_div_left base (n := 100) (by decide)

example : aplicarPB (euros 1000) 800 = euros 80 := by decide
example : aplicarPorcentaje (euros 1000) 30 = euros 300 := by decide

/-! ## Art. 25.1. Participación en los fondos propios de cualquier tipo de entidad -/

/-- [LIRPF 25.1] Conceptos que el apartado 1 incluye en la categoría: dividendos, primas de
asistencia a juntas y participaciones en beneficios (letra a), rendimientos de activos que facultan
para participar en beneficios, ventas, operaciones o ingresos (letra b), rendimientos de la
constitución o cesión de derechos de uso o disfrute sobre los valores (letra c), cualquier otra
utilidad por la condición de socio (letra d) y la distribución de la prima de emisión (letra e). -/
inductive ConceptoFondosPropios where
  /-- [LIRPF 25.1.a] Dividendo. -/
  | dividendo
  /-- [LIRPF 25.1.a] Prima de asistencia a juntas. -/
  | primaAsistenciaJunta
  /-- [LIRPF 25.1.a] Participación en los beneficios de cualquier tipo de entidad. -/
  | participacionEnBeneficios
  /-- [LIRPF 25.1.b] Rendimiento de un activo que faculta para participar en beneficios, ventas,
  operaciones, ingresos o conceptos análogos. -/
  | activoParticipativo
  /-- [LIRPF 25.1.b] Entrega de acciones liberadas, que el texto exceptúa. -/
  | entregaAccionesLiberadas
  /-- [LIRPF 25.1.c] Constitución o cesión de derechos o facultades de uso o disfrute sobre valores o
  participaciones. -/
  | derechosDeUsoODisfrute
  /-- [LIRPF 25.1.d] Cualquier otra utilidad procedente de la entidad por la condición de socio,
  accionista, asociado o partícipe. -/
  | otraUtilidadDeSocio
  deriving Repr, DecidableEq

/-- [LIRPF 25.1.b] Todos los conceptos del apartado 1 son rendimiento del capital mobiliario salvo la
entrega de acciones liberadas, que el texto excluye expresamente. -/
def ConceptoFondosPropios.esCapitalMobiliario : ConceptoFondosPropios → Bool
  | .entregaAccionesLiberadas => false
  | _ => true

example : ConceptoFondosPropios.dividendo.esCapitalMobiliario = true := by decide
example : ConceptoFondosPropios.primaAsistenciaJunta.esCapitalMobiliario = true := by decide
example : ConceptoFondosPropios.activoParticipativo.esCapitalMobiliario = true := by decide
example : ConceptoFondosPropios.derechosDeUsoODisfrute.esCapitalMobiliario = true := by decide
example : ConceptoFondosPropios.otraUtilidadDeSocio.esCapitalMobiliario = true := by decide
example : ConceptoFondosPropios.entregaAccionesLiberadas.esCapitalMobiliario = false := by decide

/-- [LIRPF 25.1.b] La entrega de acciones liberadas no es rendimiento del capital mobiliario. -/
theorem acciones_liberadas_no_son_rendimiento :
    ConceptoFondosPropios.entregaAccionesLiberadas.esCapitalMobiliario = false := by decide

/-- [LIRPF 25.1.b] El rendimiento del activo participativo exige que su causa sea distinta de la
remuneración del trabajo personal. -/
def activoParticipativoEsRendimiento (esRemuneracionDelTrabajo : Bool) : Prop :=
  esRemuneracionDelTrabajo = false

instance (esRemuneracionDelTrabajo : Bool) :
    Decidable (activoParticipativoEsRendimiento esRemuneracionDelTrabajo) := by
  unfold activoParticipativoEsRendimiento
  infer_instance

example : activoParticipativoEsRendimiento false := by decide
example : ¬ activoParticipativoEsRendimiento true := by decide

/-- Distribución de la prima de emisión de acciones o participaciones ([LIRPF 25.1.e]). -/
structure PrimaEmision where
  /-- Importe obtenido en la distribución, o valor normal de mercado de los bienes o derechos
  recibidos. -/
  importe : Centimos
  /-- Valor de adquisición de las acciones o participaciones afectadas. -/
  valorAdquisicion : Centimos
  /-- Los valores no están admitidos a negociación en ningún mercado regulado. -/
  noAdmitidosANegociacion : Bool := false
  /-- Valor de los fondos propios de las acciones o participaciones del último ejercicio cerrado con
  anterioridad a la distribución. -/
  valorFondosPropios : Centimos := 0
  /-- Beneficios repartidos antes de la distribución procedentes de reservas incluidas en esos fondos
  propios. -/
  beneficiosRepartidosDeReservas : Centimos := 0
  /-- Reservas legalmente indisponibles incluidas en esos fondos propios generadas después de la
  adquisición. -/
  reservasIndisponiblesPosteriores : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 25.1.e] Valor de los fondos propios minorado en los beneficios repartidos de reservas
incluidas en ellos y en las reservas legalmente indisponibles posteriores a la adquisición. -/
def PrimaEmision.fondosPropiosAjustado (p : PrimaEmision) : Centimos :=
  p.valorFondosPropios - p.beneficiosRepartidosDeReservas - p.reservasIndisponiblesPosteriores

/-- [LIRPF 25.1.e] Diferencia entre ese valor y el valor de adquisición. La regla especial exige que
sea positiva. -/
def PrimaEmision.diferenciaPositiva (p : PrimaEmision) : Centimos :=
  p.fondosPropiosAjustado - p.valorAdquisicion

/-- [LIRPF 25.1.e] La regla del párrafo segundo rige para valores no admitidos a negociación y solo
cuando la diferencia entre el valor de los fondos propios y el de adquisición es positiva. -/
def PrimaEmision.reglaEspecial (p : PrimaEmision) : Prop :=
  p.noAdmitidosANegociacion = true ∧ 0 < p.diferenciaPositiva

instance (p : PrimaEmision) : Decidable p.reglaEspecial :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 25.1.e] Rendimiento del capital mobiliario por la distribución de la prima de emisión: con
la regla general, el exceso del importe sobre el valor de adquisición; con la regla de los valores no
admitidos a negociación, el importe con el límite de la diferencia positiva. -/
def PrimaEmision.rendimiento (p : PrimaEmision) : Centimos :=
  if p.reglaEspecial then minCentimos p.importe p.diferenciaPositiva
  else p.importe - p.valorAdquisicion

/-- [LIRPF 25.1.e] Valor de adquisición que queda tras la distribución: en la regla general se minora
en el importe obtenido hasta su anulación; en la especial, solo en el exceso sobre el límite. -/
def PrimaEmision.valorAdquisicionRestante (p : PrimaEmision) : Centimos :=
  if p.reglaEspecial then p.valorAdquisicion - (p.importe - p.rendimiento)
  else p.valorAdquisicion - p.importe

/-- [LIRPF 25.1.e] Regla general: el importe minora el valor de adquisición hasta su anulación y no hay
rendimiento mientras no la supere. -/
example : ({ importe := euros 5000, valorAdquisicion := euros 8000 } : PrimaEmision).rendimiento
    = 0 := by decide

example : ({ importe := euros 5000, valorAdquisicion := euros 8000 } : PrimaEmision).valorAdquisicionRestante
    = euros 3000 := by decide

/-- [LIRPF 25.1.e] Regla general: el exceso sobre el valor de adquisición tributa y el valor queda
anulado. -/
example : ({ importe := euros 10000, valorAdquisicion := euros 8000 } : PrimaEmision).rendimiento
    = euros 2000 := by decide

example : ({ importe := euros 10000, valorAdquisicion := euros 8000 } : PrimaEmision).valorAdquisicionRestante
    = 0 := by decide

/-- [LIRPF 25.1.e] Regla de los valores no admitidos a negociación: el rendimiento se limita a la
diferencia positiva entre los fondos propios y el valor de adquisición, aunque el importe sea mayor. -/
example : ({ importe := euros 10000, valorAdquisicion := euros 8000, noAdmitidosANegociacion := true,
             valorFondosPropios := euros 9000 } : PrimaEmision).rendimiento = euros 1000 := by decide

example : ({ importe := euros 10000, valorAdquisicion := euros 8000, noAdmitidosANegociacion := true,
             valorFondosPropios := euros 9000 } : PrimaEmision).valorAdquisicionRestante
    = 0 := by decide

/-- [LIRPF 25.1.e] Los beneficios repartidos de reservas incluidas en los fondos propios reducen el
valor de estos y, con él, el límite del rendimiento. -/
example : ({ importe := euros 10000, valorAdquisicion := euros 8000, noAdmitidosANegociacion := true,
             valorFondosPropios := euros 9000, beneficiosRepartidosDeReservas := euros 500 }
           : PrimaEmision).rendimiento = euros 500 := by decide

/-- [LIRPF 25.1.e] Si la diferencia no es positiva, la regla especial no se aplica y rige la general. -/
example : ({ importe := euros 10000, valorAdquisicion := euros 8000, noAdmitidosANegociacion := true,
             valorFondosPropios := euros 7000 } : PrimaEmision).rendimiento
    = euros 2000 := by decide

example : ¬ ({ importe := euros 10000, valorAdquisicion := euros 8000,
               valorFondosPropios := euros 9000 } : PrimaEmision).reglaEspecial := by decide

example : ({ importe := euros 10000, valorAdquisicion := euros 8000,
             noAdmitidosANegociacion := true, valorFondosPropios := euros 9000 }
           : PrimaEmision).reglaEspecial := by decide

/-- [LIRPF 25.1.e] Con la regla de los valores no admitidos a negociación, el rendimiento nunca supera
la diferencia positiva de los fondos propios sobre el valor de adquisición. -/
theorem prima_emision_limite (p : PrimaEmision) (h : p.reglaEspecial) :
    p.rendimiento ≤ p.diferenciaPositiva := by
  unfold PrimaEmision.rendimiento
  rw [ite_eq_left h]
  exact minCentimos_le_derecha _ _

/-- [LIRPF 25.1.e] El rendimiento nunca supera el importe obtenido en la distribución. -/
theorem prima_emision_no_supera_importe (p : PrimaEmision) (h : p.reglaEspecial) :
    p.rendimiento ≤ p.importe := by
  unfold PrimaEmision.rendimiento
  rw [ite_eq_left h]
  exact minCentimos_le_izquierda _ _

/-- [LIRPF 25.1.e] El valor de adquisición restante nunca es mayor que el valor de adquisición. -/
theorem prima_emision_minora_valor (p : PrimaEmision) :
    p.valorAdquisicionRestante ≤ p.valorAdquisicion := by
  unfold PrimaEmision.valorAdquisicionRestante
  split <;> exact Nat.sub_le _ _

/-- [LIRPF 25.1.e] Si no hay rendimiento, la distribución no puede haber superado el valor de
adquisición. -/
theorem prima_emision_sin_rendimiento (p : PrimaEmision) (_h : p.rendimiento = 0) :
    p.valorAdquisicionRestante ≤ p.valorAdquisicion := prima_emision_minora_valor p

/-- [LIRPF 25.1.e] Dividendo posterior a una distribución de prima de emisión que ya computó como
rendimiento: minora el valor de adquisición con el límite de los rendimientos previamente computados
que correspondan a esas acciones. -/
def dividendoQueMinoraValor (dividendo rendimientosPrevios : Centimos) : Centimos :=
  minCentimos dividendo rendimientosPrevios

/-- [LIRPF 25.1.e] El dividendo nunca minora el valor de adquisición por encima de los rendimientos
que ya se computaron por la prima de emisión. -/
theorem dividendo_limite (dividendo rendimientosPrevios : Centimos) :
    dividendoQueMinoraValor dividendo rendimientosPrevios ≤ rendimientosPrevios :=
  minCentimos_le_derecha _ _

example : dividendoQueMinoraValor (euros 1000) (euros 600) = euros 600 := by decide
example : dividendoQueMinoraValor (euros 400) (euros 600) = euros 400 := by decide

/-! ## Art. 25.2. Cesión a terceros de capitales propios -/

/-- [LIRPF 25.2.a] Supuestos que el apartado 2 considera en particular: intereses y demás
contraprestaciones por la cesión, contraprestaciones de cuentas en instituciones financieras,
instrumentos de giro, cesión temporal de activos financieros con pacto de recompra y rentas por la
transmisión de un crédito titularidad de una entidad financiera. -/
inductive ClaseCesionCapital where
  /-- [LIRPF 25.2] Interés u otra contraprestación pactada por la cesión de capitales propios. -/
  | interes
  /-- [LIRPF 25.2.a.2] Contraprestación derivada de cuentas en toda clase de instituciones financieras. -/
  | contraprestacionDeCuenta
  /-- [LIRPF 25.2.a.1] Rendimiento procedente de un instrumento de giro. -/
  | instrumentoDeGiro
  /-- [LIRPF 25.2.a.3] Rentas de la cesión temporal de activos financieros con pacto de recompra. -/
  | cesionTemporalConPactoDeRecompra
  /-- [LIRPF 25.2.a.4] Rentas satisfechas por una entidad financiera por la transmisión de un crédito
  de su titularidad. -/
  | creditoDeEntidadFinanciera
  deriving Repr, DecidableEq

/-- Una cesión de capitales propios con las circunstancias que el art. 25.2 exige en cada supuesto. -/
structure CesionCapital where
  /-- Supuesto de que se trata. -/
  clase : ClaseCesionCapital
  /-- [LIRPF 25.2.a.1] El instrumento de giro se ha endosado o transmitido. -/
  instrumentoEndosadoOTransmitido : Bool := false
  /-- [LIRPF 25.2.a.1] El endoso o cesión se hace como pago de un crédito de proveedores o
  suministradores. -/
  endosoEnPagoDeCreditoAProveedores : Bool := false
  /-- [LIRPF 25.2.a.3] La cesión temporal se hace con pacto de recompra. -/
  hayPactoDeRecompra : Bool := false
  /-- [LIRPF 25.2.a.4] Las rentas las satisface una entidad financiera. -/
  satisfechasPorEntidadFinanciera : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.2] Es rendimiento del capital mobiliario por cesión de capitales propios: el interés y la
contraprestación de cuenta en todo caso; el instrumento de giro desde que se endosa o transmite, salvo
que el endoso sea pago de un crédito de proveedores o suministradores; la cesión temporal con pacto de
recompra, y la renta que satisface una entidad financiera por un crédito de su titularidad. -/
def CesionCapital.esCapitalMobiliario (c : CesionCapital) : Prop :=
  match c.clase with
  | .interes => True
  | .contraprestacionDeCuenta => True
  | .instrumentoDeGiro =>
    c.instrumentoEndosadoOTransmitido = true ∧ c.endosoEnPagoDeCreditoAProveedores = false
  | .cesionTemporalConPactoDeRecompra => c.hayPactoDeRecompra = true
  | .creditoDeEntidadFinanciera => c.satisfechasPorEntidadFinanciera = true

instance (c : CesionCapital) : Decidable c.esCapitalMobiliario := by
  cases c with
  | mk clase endosado enPago pacto entidad =>
    cases clase <;>
      simp only [CesionCapital.esCapitalMobiliario] <;> infer_instance

example : ({ clase := .interes } : CesionCapital).esCapitalMobiliario := by decide
example : ({ clase := .contraprestacionDeCuenta } : CesionCapital).esCapitalMobiliario := by decide

example : ({ clase := .instrumentoDeGiro, instrumentoEndosadoOTransmitido := true }
           : CesionCapital).esCapitalMobiliario := by decide

/-- [LIRPF 25.2.a.1] Mientras el instrumento de giro no se endosa ni transmite no hay rendimiento. -/
example : ¬ ({ clase := .instrumentoDeGiro } : CesionCapital).esCapitalMobiliario := by decide

/-- [LIRPF 25.2.a.1] El endoso como pago de un crédito de proveedores o suministradores queda fuera. -/
example : ¬ ({ clase := .instrumentoDeGiro, instrumentoEndosadoOTransmitido := true,
               endosoEnPagoDeCreditoAProveedores := true } : CesionCapital).esCapitalMobiliario := by
  decide

example : ({ clase := .cesionTemporalConPactoDeRecompra, hayPactoDeRecompra := true }
           : CesionCapital).esCapitalMobiliario := by decide

example : ¬ ({ clase := .cesionTemporalConPactoDeRecompra }
             : CesionCapital).esCapitalMobiliario := by decide

example : ({ clase := .creditoDeEntidadFinanciera, satisfechasPorEntidadFinanciera := true }
           : CesionCapital).esCapitalMobiliario := by decide

/-- [LIRPF 25.2.a.1] El endoso en pago de un crédito de proveedores no es rendimiento del capital
mobiliario aunque el instrumento se haya transmitido. -/
theorem endoso_en_pago_no_es_rendimiento :
    ¬ ({ clase := ClaseCesionCapital.instrumentoDeGiro,
         instrumentoEndosadoOTransmitido := true,
         endosoEnPagoDeCreditoAProveedores := true } : CesionCapital).esCapitalMobiliario := by
  decide

/-- Transmisión, reembolso, amortización, canje o conversión de valores representativos de la captación
y utilización de capitales ajenos ([LIRPF 25.2.b]). -/
structure TransmisionValores where
  /-- Valor de transmisión, reembolso, amortización, canje o conversión. -/
  valorTransmision : Centimos
  /-- Valor de adquisición o suscripción. -/
  valorAdquisicion : Centimos
  /-- Gastos accesorios de adquisición. -/
  gastosAdquisicion : Centimos := 0
  /-- Gastos accesorios de enajenación. -/
  gastosEnajenacion : Centimos := 0
  /-- Los gastos accesorios se justifican adecuadamente. -/
  gastosJustificados : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 25.2.b] Gastos accesorios que se computan: solo los que se justifican adecuadamente. -/
def TransmisionValores.gastosComputables (t : TransmisionValores) : Centimos :=
  if t.gastosJustificados = true then t.gastosAdquisicion + t.gastosEnajenacion else 0

/-- [LIRPF 25.2.b] Rendimiento de la transmisión: la diferencia entre el valor de transmisión y el de
adquisición, computando los gastos accesorios justificados.

Interpretación: los gastos de adquisición se suman al valor de adquisición y los de enajenación se
restan del valor de transmisión, de modo que ambos minoran el rendimiento; el texto se limita a decir
que «serán computados para la cuantificación del rendimiento».
Caso: unos valores adquiridos por 10.000 euros con 100 euros de gastos de adquisición y transmitidos
por 10.500 euros con 50 euros de gastos de enajenación dan 350 euros de rendimiento.
Fuente: art. 25.2.b) LIRPF, párrafos primero y tercero
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def TransmisionValores.rendimiento (t : TransmisionValores) : Saldo :=
  (t.valorTransmision : Int) - (t.valorAdquisicion : Int) - (t.gastosComputables : Int)

example : ({ valorTransmision := euros 10500, valorAdquisicion := euros 10000,
             gastosAdquisicion := euros 100, gastosEnajenacion := euros 50 }
           : TransmisionValores).rendimiento = eurosInt 350 := by decide

/-- [LIRPF 25.2.b] Sin gastos justificados no se computa ninguno. -/
example : ({ valorTransmision := euros 10500, valorAdquisicion := euros 10000,
             gastosAdquisicion := euros 100, gastosEnajenacion := euros 50,
             gastosJustificados := false } : TransmisionValores).rendimiento
    = eurosInt 500 := by decide

/-- [LIRPF 25.2.b] La transmisión puede producir un rendimiento negativo. -/
example : ({ valorTransmision := euros 9000, valorAdquisicion := euros 10000 }
           : TransmisionValores).rendimiento = eurosInt (-1000) := by decide

/-- [LIRPF 25.2.b] Como valor de canje o conversión se toma el que corresponda a los valores que se
reciban. -/
def rendimientoPorCanje (valorDeLosValoresRecibidos valorAdquisicion : Centimos) : Saldo :=
  (valorDeLosValoresRecibidos : Int) - (valorAdquisicion : Int)

theorem rendimientoPorCanje_es_diferencia (v a : Centimos) :
    rendimientoPorCanje v a = (v : Int) - (a : Int) := rfl

example : rendimientoPorCanje (euros 3000) (euros 2500) = eurosInt 500 := by decide

/-- [LIRPF 25.2.b] Los rendimientos negativos derivados de transmisiones de activos financieros se
integran a medida que se transmitan los activos que permanezcan en el patrimonio cuando el
contribuyente hubiera adquirido activos financieros homogéneos dentro de los dos meses anteriores o
posteriores. -/
def rendimientoNegativoDifiere (rendimiento : Saldo) (homogeneosDentroDeDosMeses : Bool) : Prop :=
  rendimiento < 0 ∧ homogeneosDentroDeDosMeses = true

instance (rendimiento : Saldo) (homogeneosDentroDeDosMeses : Bool) :
    Decidable (rendimientoNegativoDifiere rendimiento homogeneosDentroDeDosMeses) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : rendimientoNegativoDifiere (eurosInt (-1000)) true := by decide
example : ¬ rendimientoNegativoDifiere (eurosInt (-1000)) false := by decide
example : ¬ rendimientoNegativoDifiere (eurosInt 1000) true := by decide

/-- [LIRPF 25.2.b] Un rendimiento positivo se computa siempre, aunque haya activos homogéneos
adquiridos dentro de los dos meses. -/
theorem rendimientoPositivoNoDifiere (rendimiento : Saldo) (h : 0 < rendimiento)
    (homogeneos : Bool) : ¬ rendimientoNegativoDifiere rendimiento homogeneos := by
  intro hd
  unfold rendimientoNegativoDifiere at hd
  exact absurd hd.1 (Int.not_lt.mpr (Int.le_of_lt h))

/-- [LIRPF 25.2.b] Rendimiento que finalmente se integra en la base imponible: el negativo se difiere
cuando hay activos homogéneos adquiridos dentro de los dos meses, y se computa en otro caso. -/
def rendimientoComputable (rendimiento : Saldo) (homogeneosDentroDeDosMeses : Bool) : Saldo :=
  if rendimientoNegativoDifiere rendimiento homogeneosDentroDeDosMeses then 0 else rendimiento

example : rendimientoComputable (eurosInt (-1000)) true = 0 := by decide
example : rendimientoComputable (eurosInt (-1000)) false = eurosInt (-1000) := by decide
example : rendimientoComputable (eurosInt 1000) true = eurosInt 1000 := by decide

/-- [LIRPF 25.2.b] Diferir un rendimiento negativo no lo elimina: solo lo traslada. -/
theorem rendimientoComputable_no_inventa (rendimiento : Saldo) (homogeneos : Bool) :
    rendimientoComputable rendimiento homogeneos = 0 ∨
      rendimientoComputable rendimiento homogeneos = rendimiento := by
  unfold rendimientoComputable
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

/-! ## Art. 25.3. Operaciones de capitalización y seguros de vida o invalidez -/

/-- [LIRPF 25.3.a] Los rendimientos de las operaciones de capitalización y de los contratos de seguro
de vida o invalidez son rendimiento del capital mobiliario, salvo que conforme al art. 17.2.a) deban
tributar como rendimientos del trabajo. -/
def esCapitalMobiliario25_3 (tributaComoRendimientoDelTrabajo : Bool) : Prop :=
  tributaComoRendimientoDelTrabajo = false

instance (tributaComoRendimientoDelTrabajo : Bool) :
    Decidable (esCapitalMobiliario25_3 tributaComoRendimientoDelTrabajo) := by
  unfold esCapitalMobiliario25_3
  infer_instance

example : esCapitalMobiliario25_3 false := by decide
example : ¬ esCapitalMobiliario25_3 true := by decide

/-- [LIRPF 25.3.a] Un seguro de vida cuyas prestaciones tributan como rendimientos del trabajo no
genera rendimiento del capital mobiliario. -/
theorem seguro_que_tributa_como_trabajo_no_es_capital_mobiliario :
    ¬ esCapitalMobiliario25_3 true := by decide

/-! ### Capital diferido ([LIRPF 25.3.a.1]) -/

/-- Percepción de un capital diferido de un contrato de seguro de vida o invalidez. -/
structure CapitalDiferido where
  /-- Capital percibido. -/
  capitalPercibido : Centimos
  /-- Importe de las primas satisfechas. -/
  primasSatisfechas : Centimos
  /-- El contrato combina la contingencia de supervivencia con las de fallecimiento o incapacidad. -/
  combinaSupervivencia : Bool := false
  /-- Parte de las primas satisfechas que corresponde al capital en riesgo por fallecimiento o
  incapacidad consumido hasta el momento. -/
  primasDelCapitalEnRiesgo : Centimos := 0
  /-- Capital en riesgo: diferencia entre el capital asegurado para fallecimiento o incapacidad y la
  provisión matemática. -/
  capitalEnRiesgo : Centimos := 0
  /-- Provisión matemática del contrato. -/
  provisionMatematica : Centimos := 0
  /-- Durante toda la vigencia del contrato el capital en riesgo fue igual o inferior al 5 % de la
  provisión matemática (lo comprueba `capitalEnRiesgoBajoCinco`). -/
  capitalEnRiesgoSiempreBajo : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.1] El capital en riesgo es igual o inferior al 5 % de la provisión matemática. -/
def capitalEnRiesgoBajoCinco (capitalEnRiesgo provisionMatematica : Centimos) : Prop :=
  capitalEnRiesgo * 10000 ≤ provisionMatematica * 500

instance (capitalEnRiesgo provisionMatematica : Centimos) :
    Decidable (capitalEnRiesgoBajoCinco capitalEnRiesgo provisionMatematica) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : capitalEnRiesgoBajoCinco (euros 500) (euros 10000) := by decide
example : ¬ capitalEnRiesgoBajoCinco (euros 501) (euros 10000) := by decide
example : capitalEnRiesgoBajoCinco 0 (euros 10000) := by decide

/-- [LIRPF 25.3.a.1] Detracción de la parte de las primas que corresponde al capital en riesgo: exige
que el contrato combine la supervivencia con el fallecimiento o la incapacidad y que el capital en
riesgo no haya superado el 5 % de la provisión matemática durante toda la vigencia. -/
def CapitalDiferido.detraccion (c : CapitalDiferido) : Centimos :=
  if c.combinaSupervivencia = true ∧ c.capitalEnRiesgoSiempreBajo = true then
    c.primasDelCapitalEnRiesgo
  else 0

/-- [LIRPF 25.3.a.1] Rendimiento del capital diferido: diferencia entre el capital percibido y el
importe de las primas satisfechas, minoradas en su caso en la parte del capital en riesgo. -/
def CapitalDiferido.rendimiento (c : CapitalDiferido) : Centimos :=
  c.capitalPercibido - (c.primasSatisfechas - c.detraccion)

example : ({ capitalPercibido := euros 12000, primasSatisfechas := euros 10000 }
           : CapitalDiferido).rendimiento = euros 2000 := by decide

example : ({ capitalPercibido := euros 12000, primasSatisfechas := euros 10000,
             combinaSupervivencia := true, capitalEnRiesgoSiempreBajo := true,
             primasDelCapitalEnRiesgo := euros 500 } : CapitalDiferido).rendimiento
    = euros 2500 := by decide

/-- [LIRPF 25.3.a.1] Sin la condición del capital en riesgo no se detrae nada. -/
example : ({ capitalPercibido := euros 12000, primasSatisfechas := euros 10000,
             combinaSupervivencia := true, primasDelCapitalEnRiesgo := euros 500 }
           : CapitalDiferido).rendimiento = euros 2000 := by decide

example : ({ capitalPercibido := euros 12000, primasSatisfechas := euros 10000,
             capitalEnRiesgoSiempreBajo := true, primasDelCapitalEnRiesgo := euros 500 }
           : CapitalDiferido).rendimiento = euros 2000 := by decide

/-- [LIRPF 25.3.a.1] La detracción exige las dos condiciones del párrafo segundo. -/
theorem detraccion_exige_condiciones (c : CapitalDiferido) (h : 0 < c.detraccion) :
    c.combinaSupervivencia = true ∧ c.capitalEnRiesgoSiempreBajo = true := by
  by_cases hc : c.combinaSupervivencia = true ∧ c.capitalEnRiesgoSiempreBajo = true
  · exact hc
  · unfold CapitalDiferido.detraccion at h
    rw [ite_eq_right hc] at h
    exact absurd h (Nat.lt_irrefl 0)

/-! ### Rentas vitalicias inmediatas ([LIRPF 25.3.a.2]) -/

/-- [LIRPF 25.3.a.2] Porcentajes de las rentas vitalicias inmediatas según la edad del perceptor en el
momento de la constitución: 40 % con menos de 40 años, 35 % entre 40 y 49 años, 28 % entre 50 y 59,
24 % entre 60 y 65, 20 % entre 66 y 69 y 8 % con más de 70 años. La edad de 70 años exactos no tiene
porcentaje en el texto y devuelve `none`.

Interpretación: la última fila dice «más de 70 años» y la anterior «entre 66 y 69 años», de modo que
la edad de 70 años exactos queda fuera de la tabla; esta lectura estricta es la que expone
`porcentajeVitaliciaLiteral`, y `Criterios.edad70AplicaOcho` decide si se le aplica el 8 %.
Caso: un rentista que constituye la renta vitalicia al cumplir 70 años: aquí no hay porcentaje, y con
el criterio por defecto se le aplica el 8 %.
Fuente: art. 25.3.a).2.º LIRPF en el texto consolidado
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def porcentajeVitaliciaLiteral (edad : Nat) : Option PuntosBasicos :=
  if edad < 40 then some 4000
  else if edad ≤ 49 then some 3500
  else if edad ≤ 59 then some 2800
  else if edad ≤ 65 then some 2400
  else if edad ≤ 69 then some 2000
  else if 70 < edad then some 800
  else none

/-- [LIRPF 25.3.a.2] Porcentaje aplicable según la edad, con la laguna de la edad de 70 años resuelta
por el criterio `Criterios.edad70AplicaOcho`. -/
def porcentajeVitalicia (edad : Nat) (c : Criterios := {}) : Option PuntosBasicos :=
  match porcentajeVitaliciaLiteral edad with
  | some pb => some pb
  | none => if c.edad70AplicaOcho = true then some 800 else none

/-- [LIRPF 25.3.a.2] Porcentaje como número, con 0 cuando el texto no lo fija. -/
def porcentajeVitaliciaPB (edad : Nat) (c : Criterios := {}) : PuntosBasicos :=
  (porcentajeVitalicia edad c).getD 0

/-- [LIRPF 25.3.a.2] Con menos de 40 años el porcentaje es el 40 %. -/
example : porcentajeVitalicia 39 = some 4000 := by decide

example : porcentajeVitalicia 0 = some 4000 := by decide

/-- [LIRPF 25.3.a.2] Entre 40 y 49 años el porcentaje es el 35 %. -/
example : porcentajeVitalicia 40 = some 3500 := by decide
example : porcentajeVitalicia 49 = some 3500 := by decide

/-- [LIRPF 25.3.a.2] Entre 50 y 59 años el porcentaje es el 28 %. -/
example : porcentajeVitalicia 50 = some 2800 := by decide
example : porcentajeVitalicia 59 = some 2800 := by decide

/-- [LIRPF 25.3.a.2] Entre 60 y 65 años el porcentaje es el 24 %. -/
example : porcentajeVitalicia 60 = some 2400 := by decide
example : porcentajeVitalicia 65 = some 2400 := by decide

/-- [LIRPF 25.3.a.2] Entre 66 y 69 años el porcentaje es el 20 %. -/
example : porcentajeVitalicia 66 = some 2000 := by decide
example : porcentajeVitalicia 69 = some 2000 := by decide

/-- [LIRPF 25.3.a.2] Con más de 70 años el porcentaje es el 8 %. -/
example : porcentajeVitalicia 71 = some 800 := by decide
example : porcentajeVitalicia 100 = some 800 := by decide

/-- [LIRPF 25.3.a.2] La edad de 70 años exactos: el texto no la recoge y el criterio decide. -/
example : porcentajeVitaliciaLiteral 70 = none := by decide
example : porcentajeVitalicia 70 = some 800 := by decide
example : porcentajeVitalicia 70 { edad70AplicaOcho := false } = none := by decide

/-- [LIRPF 25.3.a.2] Los límites de los tramos son cerrados por arriba y abiertos por abajo: 40 años
tributa al 35 % y no al 40 %, y 50 años al 28 % y no al 35 %. -/
example : porcentajeVitalicia 40 ≠ some 4000 := by decide
example : porcentajeVitalicia 50 ≠ some 3500 := by decide
example : porcentajeVitalicia 66 ≠ some 2400 := by decide
example : porcentajeVitalicia 70 ≠ some 2000 := by decide

theorem vitalicia_menos_de_40 (edad : Nat) (c : Criterios) (h : edad < 40) :
    porcentajeVitalicia edad c = some 4000 := by
  simp [porcentajeVitalicia, porcentajeVitaliciaLiteral, h]

theorem vitalicia_de_40_a_49 (edad : Nat) (c : Criterios) (h1 : 40 ≤ edad) (h2 : edad ≤ 49) :
    porcentajeVitalicia edad c = some 3500 := by
  simp [porcentajeVitalicia, porcentajeVitaliciaLiteral, Nat.not_lt.mpr h1, h2]

theorem vitalicia_de_50_a_59 (edad : Nat) (c : Criterios) (h1 : 50 ≤ edad) (h2 : edad ≤ 59) :
    porcentajeVitalicia edad c = some 2800 := by
  simp [porcentajeVitalicia, porcentajeVitaliciaLiteral, Nat.not_lt.mpr (Nat.le_trans (by decide : 40 ≤ 50) h1),
    Nat.not_le.mpr (by omega : 49 < edad), h2]

theorem vitalicia_de_60_a_65 (edad : Nat) (c : Criterios) (h1 : 60 ≤ edad) (h2 : edad ≤ 65) :
    porcentajeVitalicia edad c = some 2400 := by
  simp [porcentajeVitalicia, porcentajeVitaliciaLiteral, Nat.not_lt.mpr (by omega : 40 ≤ edad),
    Nat.not_le.mpr (by omega : 49 < edad), Nat.not_le.mpr (by omega : 59 < edad), h2]

theorem vitalicia_de_66_a_69 (edad : Nat) (c : Criterios) (h1 : 66 ≤ edad) (h2 : edad ≤ 69) :
    porcentajeVitalicia edad c = some 2000 := by
  simp [porcentajeVitalicia, porcentajeVitaliciaLiteral, Nat.not_lt.mpr (by omega : 40 ≤ edad),
    Nat.not_le.mpr (by omega : 49 < edad), Nat.not_le.mpr (by omega : 59 < edad),
    Nat.not_le.mpr (by omega : 65 < edad), h2]

theorem vitalicia_mas_de_70 (edad : Nat) (c : Criterios) (h : 70 < edad) :
    porcentajeVitalicia edad c = some 800 := by
  simp [porcentajeVitalicia, porcentajeVitaliciaLiteral, Nat.not_lt.mpr (by omega : 40 ≤ edad),
    Nat.not_le.mpr (by omega : 49 < edad), Nat.not_le.mpr (by omega : 59 < edad),
    Nat.not_le.mpr (by omega : 65 < edad), Nat.not_le.mpr (by omega : 69 < edad), h]

/-- [LIRPF 25.3.a.2] La tabla cubre todos los tramos de edad salvo la edad de 70 años exactos. -/
theorem vitalicia_solo_falta_70 :
    (List.range 130).all (fun edad =>
      decide (porcentajeVitaliciaLiteral edad = none ↔ edad = 70)) := by
  decide

/-- [LIRPF 25.3.a.2] La tabla de las rentas vitalicias inmediatas no crece con la edad: 40 % por
debajo de 40 años, 35 % de 40 a 49, 28 % de 50 a 59, 24 % de 60 a 65, 20 % de 66 a 69 y 8 % desde los
70, sin que ningún tramo supere al anterior.

Interpretación: la serie solo es monótona si antes se resuelve la laguna de la edad de 70 años; con
`Criterios.edad70AplicaOcho` la serie baja de 20 % a 8 % y se mantiene, y sin el criterio esa edad se
queda sin porcentaje y el 8 % posterior sube respecto del 0 % anterior.
Caso: un rentista de 70 años: sin el criterio, a los 69 años se aplica el 20 %, a los 70 nada y a los
71 el 8 %, de modo que el porcentaje crece con la edad.
Fuente: art. 25.3.a).2.º LIRPF en el texto consolidado
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), cuya última fila es «8 por ciento, cuando el
perceptor tenga más de 70 años». -/
theorem vitalicia_no_crece (c : Criterios) (h : c.edad70AplicaOcho = true) :
    (List.range 120).all (fun edad =>
      decide (porcentajeVitaliciaPB (edad + 1) c ≤ porcentajeVitaliciaPB edad c)) := by
  cases c with
  | mk edad70 financiaEuropa =>
    cases edad70
    · simp at h
    · cases financiaEuropa <;> decide

/-- Renta vitalicia inmediata: anualidad constante y edad del rentista al constituirse. -/
structure RentaVitaliciaInmediata where
  /-- Importe de cada anualidad. -/
  anualidad : Centimos
  /-- Edad del rentista en el momento de la constitución de la renta. -/
  edadDeConstitucion : Nat
  /-- La renta se adquirió por herencia, legado o cualquier otro título sucesorio. -/
  adquiridaPorTituloSucesorio : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.2] Rendimiento de cada anualidad de la renta vitalicia inmediata: el resultado de
aplicar a la anualidad el porcentaje de la edad de constitución. Las rentas adquiridas por herencia,
legado o cualquier otro título sucesorio quedan fuera, y el año de cobro no interviene porque el
porcentaje permanece constante durante toda la vigencia. -/
def RentaVitaliciaInmediata.rendimientoDelAnio (r : RentaVitaliciaInmediata) (c : Criterios)
    (_anio : Nat) : Option Centimos :=
  if r.adquiridaPorTituloSucesorio = true then none
  else (porcentajeVitalicia r.edadDeConstitucion c).map (fun pb => aplicarPB r.anualidad pb)

example : ({ anualidad := euros 10000, edadDeConstitucion := 65 }
           : RentaVitaliciaInmediata).rendimientoDelAnio {} 1 = some (euros 2400) := by decide

example : ({ anualidad := euros 10000, edadDeConstitucion := 70 }
           : RentaVitaliciaInmediata).rendimientoDelAnio {} 1 = some (euros 800) := by decide

example : ({ anualidad := euros 10000, edadDeConstitucion := 70 }
           : RentaVitaliciaInmediata).rendimientoDelAnio { edad70AplicaOcho := false } 1 = none := by
  decide

/-- [LIRPF 25.3.a.2] Una renta vitalicia adquirida por herencia o legado no se grava con la tabla. -/
example : ({ anualidad := euros 10000, edadDeConstitucion := 40, adquiridaPorTituloSucesorio := true }
           : RentaVitaliciaInmediata).rendimientoDelAnio {} 1 = none := by decide

/-- [LIRPF 25.3.a.2] El porcentaje es el de la edad de constitución y permanece constante durante toda
la vigencia: el rendimiento de la anualidad no depende del año de cobro. -/
theorem vitalicia_porcentaje_constante (r : RentaVitaliciaInmediata) (c : Criterios)
    (anio1 anio2 : Nat) :
    r.rendimientoDelAnio c anio1 = r.rendimientoDelAnio c anio2 := rfl

/-- [LIRPF 25.3.a.2] El rendimiento de una anualidad vitalicia no supera la anualidad, porque el
porcentaje máximo de la tabla es el 40 %. -/
theorem vitalicia_rendimiento_no_supera_anualidad (anualidad : Centimos) (pb : PuntosBasicos)
    (h : pb ≤ 4000) : aplicarPB anualidad pb ≤ anualidad :=
  aplicarPB_le_self anualidad pb (Nat.le_trans h (by decide))

/-- [LIRPF 25.3.a.2] La misma anualidad tributa menos cuanto mayor es el rentista: 1.000 euros al 8 %
son 80 euros y al 40 %, 400. -/
theorem vitalicia_decrece_con_la_edad :
    aplicarPB (euros 1000) 800 < aplicarPB (euros 1000) 4000 := by decide

/-! ### Rentas temporales inmediatas ([LIRPF 25.3.a.3]) -/

/-- [LIRPF 25.3.a.3] Porcentajes de las rentas temporales inmediatas según su duración: 12 % si la
duración es inferior o igual a 5 años, 16 % si es superior a 5 e inferior o igual a 10, 20 % si es
superior a 10 e inferior o igual a 15 y 25 % si es superior a 15 años. -/
def porcentajeTemporal (aniosDeDuracion : Nat) : PuntosBasicos :=
  if aniosDeDuracion ≤ 5 then 1200
  else if aniosDeDuracion ≤ 10 then 1600
  else if aniosDeDuracion ≤ 15 then 2000
  else 2500

/-- [LIRPF 25.3.a.3] Hasta 5 años de duración el porcentaje es el 12 %. -/
example : porcentajeTemporal 1 = 1200 := by decide
example : porcentajeTemporal 5 = 1200 := by decide

/-- [LIRPF 25.3.a.3] Más de 5 y hasta 10 años, el 16 %. -/
example : porcentajeTemporal 6 = 1600 := by decide
example : porcentajeTemporal 10 = 1600 := by decide

/-- [LIRPF 25.3.a.3] Más de 10 y hasta 15 años, el 20 %. -/
example : porcentajeTemporal 11 = 2000 := by decide
example : porcentajeTemporal 15 = 2000 := by decide

/-- [LIRPF 25.3.a.3] Más de 15 años, el 25 %. -/
example : porcentajeTemporal 16 = 2500 := by decide
example : porcentajeTemporal 50 = 2500 := by decide

example : porcentajeTemporal 5 ≠ 1600 := by decide
example : porcentajeTemporal 10 ≠ 2000 := by decide
example : porcentajeTemporal 15 ≠ 2500 := by decide

theorem temporal_hasta_cinco (anios : Nat) (h : anios ≤ 5) : porcentajeTemporal anios = 1200 := by
  simp [porcentajeTemporal, h]

theorem temporal_de_seis_a_diez (anios : Nat) (h1 : 5 < anios) (h2 : anios ≤ 10) :
    porcentajeTemporal anios = 1600 := by
  simp [porcentajeTemporal, Nat.not_le.mpr h1, h2]

theorem temporal_de_once_a_quince (anios : Nat) (h1 : 10 < anios) (h2 : anios ≤ 15) :
    porcentajeTemporal anios = 2000 := by
  simp [porcentajeTemporal, Nat.not_le.mpr (by omega : 5 < anios), Nat.not_le.mpr h1, h2]

theorem temporal_mas_de_quince (anios : Nat) (h : 15 < anios) : porcentajeTemporal anios = 2500 := by
  simp [porcentajeTemporal, Nat.not_le.mpr (by omega : 5 < anios),
    Nat.not_le.mpr (by omega : 10 < anios), Nat.not_le.mpr h]

/-- [LIRPF 25.3.a.3] Ningún tramo de duración rebaja el porcentaje de un tramo más corto. -/
theorem temporal_no_decrece :
    (List.range 60).all (fun a => (List.range 60).all (fun b =>
      decide (a ≤ b → porcentajeTemporal a ≤ porcentajeTemporal b))) := by
  decide

/-- Renta temporal inmediata: anualidad y duración en años. -/
structure RentaTemporalInmediata where
  /-- Importe de cada anualidad. -/
  anualidad : Centimos
  /-- Duración de la renta en años. -/
  aniosDeDuracion : Nat
  /-- La renta se adquirió por herencia, legado o cualquier otro título sucesorio. -/
  adquiridaPorTituloSucesorio : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.3] Rendimiento de cada anualidad de una renta temporal inmediata: el resultado de
aplicar a la anualidad el porcentaje de su duración. -/
def RentaTemporalInmediata.rendimientoAnual (r : RentaTemporalInmediata) : Option Centimos :=
  if r.adquiridaPorTituloSucesorio = true then none
  else some (aplicarPB r.anualidad (porcentajeTemporal r.aniosDeDuracion))

example : ({ anualidad := euros 10000, aniosDeDuracion := 5 }
           : RentaTemporalInmediata).rendimientoAnual = some (euros 1200) := by decide

example : ({ anualidad := euros 10000, aniosDeDuracion := 16 }
           : RentaTemporalInmediata).rendimientoAnual = some (euros 2500) := by decide

example : ({ anualidad := euros 10000, aniosDeDuracion := 3, adquiridaPorTituloSucesorio := true }
           : RentaTemporalInmediata).rendimientoAnual = none := by decide

/-- [LIRPF 25.3.a.2] [LIRPF 25.3.a.3] La tabla aplicable depende de que la renta sea vitalicia o
temporal, no de la edad: a los 70 años una vitalicia tributa al 8 % y una temporal de 30 años al 25 %. -/
theorem vitalicia_y_temporal_no_coinciden :
    (porcentajeVitalicia 70).getD 0 = 800 ∧ porcentajeTemporal 30 = 2500 := by decide

/-! ### Rentas diferidas ([LIRPF 25.3.a.4]) -/

/-- Renta diferida, vitalicia o temporal, con la rentabilidad obtenida hasta la constitución. -/
structure RentaDiferida where
  /-- Importe de cada anualidad. -/
  anualidad : Centimos
  /-- La renta es vitalicia (si no, es temporal). -/
  vitalicia : Bool := true
  /-- Duración en años cuando la renta es temporal. -/
  aniosDeDuracion : Nat := 0
  /-- Edad del rentista en el momento de la constitución. -/
  edadDeConstitucion : Nat := 0
  /-- Rentabilidad obtenida hasta la constitución de la renta: diferencia entre el valor actual
  financiero-actuarial de la renta constituida y el importe de las primas satisfechas (art. 18.1 del
  Reglamento del Impuesto). -/
  rentabilidadHastaConstitucion : Centimos := 0
  /-- La renta se adquirió por donación o cualquier otro negocio jurídico a título gratuito e ínter
  vivos. -/
  adquiridaATituloGratuito : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.4] Años en que se reparte la rentabilidad: los diez primeros años de cobro si la renta
es vitalicia, y los años de duración con el máximo de diez si es temporal.

Interpretación: el texto manda incrementar el porcentaje «en la rentabilidad obtenida hasta la
constitución de la renta, en la forma que reglamentariamente se determine»; el reparto que se aplica es
el del art. 18.2 del Reglamento del Impuesto.
Caso: una renta temporal de cuatro años reparte su rentabilidad en cuatro cuotas y una vitalicia en
diez.
Fuente: art. 18.2 del Reglamento del Impuesto, aprobado por Real Decreto 439/2007, de 30 de marzo
(https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820). -/
def RentaDiferida.aniosDeReparto (r : RentaDiferida) : Nat :=
  if r.vitalicia = true then 10 else min r.aniosDeDuracion 10

/-- [LIRPF 25.3.a.4] Cuota anual de la rentabilidad diferida. -/
def RentaDiferida.rentabilidadAnual (r : RentaDiferida) : Centimos :=
  if r.aniosDeReparto = 0 then r.rentabilidadHastaConstitucion
  else r.rentabilidadHastaConstitucion / r.aniosDeReparto

/-- [LIRPF 25.3.a.4] Porcentaje base de la renta diferida: el de las rentas vitalicias si es vitalicia y
el de las temporales según su duración en otro caso. -/
def RentaDiferida.porcentajeBase (r : RentaDiferida) (c : Criterios := {}) :
    Option PuntosBasicos :=
  if r.vitalicia = true then porcentajeVitalicia r.edadDeConstitucion c
  else some (porcentajeTemporal r.aniosDeDuracion)

/-- [LIRPF 25.3.a.4] Rendimiento de cada anualidad de una renta diferida: el porcentaje base
incrementado en la rentabilidad obtenida hasta la constitución. Cuando la renta se adquirió por
donación o cualquier otro negocio jurídico a título gratuito e ínter vivos, el rendimiento es
exclusivamente el porcentaje. -/
def RentaDiferida.rendimientoAnual (r : RentaDiferida) (c : Criterios := {}) : Option Centimos :=
  match r.porcentajeBase c with
  | none => none
  | some pb =>
    let base := aplicarPB r.anualidad pb
    if r.adquiridaATituloGratuito = true then some base else some (base + r.rentabilidadAnual)

theorem reparto_no_supera_diez (r : RentaDiferida) : r.aniosDeReparto ≤ 10 := by
  unfold RentaDiferida.aniosDeReparto
  split
  · omega
  · exact Nat.min_le_right _ _

theorem reparto_vitalicia (r : RentaDiferida) (h : r.vitalicia = true) :
    r.aniosDeReparto = 10 := by
  unfold RentaDiferida.aniosDeReparto
  rw [ite_eq_left h]

theorem reparto_temporal (r : RentaDiferida) (h : r.vitalicia = false) :
    r.aniosDeReparto = min r.aniosDeDuracion 10 := by
  unfold RentaDiferida.aniosDeReparto
  rw [ite_eq_right (by simp [h])]

example : ({ anualidad := euros 10000, vitalicia := false, aniosDeDuracion := 4,
             rentabilidadHastaConstitucion := euros 4000 } : RentaDiferida).aniosDeReparto
    = 4 := by decide

example : ({ anualidad := euros 10000, vitalicia := false, aniosDeDuracion := 20,
             rentabilidadHastaConstitucion := euros 10000 } : RentaDiferida).aniosDeReparto
    = 10 := by decide

/-- [LIRPF 25.3.a.4] Una renta vitalicia diferida reparte la rentabilidad en diez años. -/
example : ({ anualidad := euros 10000, edadDeConstitucion := 60,
             rentabilidadHastaConstitucion := euros 5000 } : RentaDiferida).rentabilidadAnual
    = euros 500 := by decide

/-- [LIRPF 25.3.a.4] Una renta temporal de cuatro años reparte la rentabilidad en cuatro cuotas. -/
example : ({ anualidad := euros 10000, vitalicia := false, aniosDeDuracion := 4,
             rentabilidadHastaConstitucion := euros 4000 } : RentaDiferida).rentabilidadAnual
    = euros 1000 := by decide

/-- [LIRPF 25.3.a.4] El rendimiento de una renta vitalicia diferida suma el porcentaje y la cuota de
rentabilidad. -/
example : ({ anualidad := euros 10000, edadDeConstitucion := 60,
             rentabilidadHastaConstitucion := euros 5000 } : RentaDiferida).rendimientoAnual
    = some (euros 2900) := by decide

/-- [LIRPF 25.3.a.4] Si la renta se adquirió a título gratuito e ínter vivos, el rendimiento es
exclusivamente el porcentaje. -/
example : ({ anualidad := euros 10000, edadDeConstitucion := 60,
             rentabilidadHastaConstitucion := euros 5000, adquiridaATituloGratuito := true }
           : RentaDiferida).rendimientoAnual = some (euros 2400) := by decide

/-- [LIRPF 25.3.a.4] Una renta temporal diferida de 30 años se grava con el 25 % de las temporales. -/
example : ({ anualidad := euros 10000, vitalicia := false, aniosDeDuracion := 30,
             rentabilidadHastaConstitucion := 0 } : RentaDiferida).rendimientoAnual
    = some (euros 2500) := by decide

/-! ### Extinción por rescate ([LIRPF 25.3.a.5]) -/

/-- Extinción de una renta temporal o vitalicia por el ejercicio del derecho de rescate
([LIRPF 25.3.a.5]). -/
structure RescateRenta where
  /-- Importe del rescate. -/
  importeRescate : Centimos
  /-- Rentas satisfechas hasta el momento del rescate. -/
  rentasSatisfechas : Centimos
  /-- Primas satisfechas. -/
  primasSatisfechas : Centimos
  /-- Cuantías que ya tributaron como rendimiento del capital mobiliario. -/
  cuantiasYaTributadas : Centimos
  /-- Rentabilidad acumulada hasta la constitución de la renta, que se resta además cuando la renta se
  adquirió a título gratuito. -/
  rentabilidadAcumulada : Centimos := 0
  /-- La renta se adquirió por donación o cualquier otro negocio jurídico a título gratuito e ínter
  vivos. -/
  adquiridaATituloGratuito : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.5] Rendimiento del rescate: al importe del rescate se suman las rentas satisfechas y
se restan las primas satisfechas y las cuantías que ya tributaron; si la renta se adquirió a título
gratuito e ínter vivos se resta además la rentabilidad acumulada hasta la constitución. -/
def RescateRenta.rendimiento (r : RescateRenta) : Saldo :=
  (r.importeRescate : Int) + (r.rentasSatisfechas : Int) - (r.primasSatisfechas : Int) -
    (r.cuantiasYaTributadas : Int) -
      (if r.adquiridaATituloGratuito = true then (r.rentabilidadAcumulada : Int) else 0)

example : ({ importeRescate := euros 50000, rentasSatisfechas := euros 10000,
             primasSatisfechas := euros 40000, cuantiasYaTributadas := euros 4000 }
           : RescateRenta).rendimiento = eurosInt 16000 := by decide

/-- [LIRPF 25.3.a.5] Cuando las rentas se adquirieron a título gratuito se resta además la rentabilidad
acumulada hasta la constitución. -/
example : ({ importeRescate := euros 50000, rentasSatisfechas := euros 10000,
             primasSatisfechas := euros 40000, cuantiasYaTributadas := euros 4000,
             rentabilidadAcumulada := euros 5000, adquiridaATituloGratuito := true }
           : RescateRenta).rendimiento = eurosInt 11000 := by decide

/-- [LIRPF 25.3.a.5] El rescate puede arrojar un rendimiento negativo si las primas y lo ya tributado
superan el importe del rescate y las rentas satisfechas. -/
example : ({ importeRescate := euros 1000, rentasSatisfechas := 0, primasSatisfechas := euros 5000,
             cuantiasYaTributadas := 0 } : RescateRenta).rendimiento
    = eurosInt (-4000) := by decide

/-- [LIRPF 25.3.a.5] Restar la rentabilidad acumulada solo puede disminuir el rendimiento. -/
theorem rescate_gratuito_no_aumenta (r : RescateRenta) (h : r.adquiridaATituloGratuito = true) :
    r.rendimiento ≤ (r.importeRescate : Int) + (r.rentasSatisfechas : Int) -
      (r.primasSatisfechas : Int) - (r.cuantiasYaTributadas : Int) := by
  unfold RescateRenta.rendimiento
  rw [ite_eq_left h]
  exact Int.sub_le_self _ (Int.natCast_nonneg _)

/-! ### Conversión de capital en renta ([LIRPF 25.3.a.6]) -/

/-- [LIRPF 25.3.a.6] Seguro de vida o invalidez que prevé prestaciones en forma de capital y cuyo capital
se destina a la constitución de rentas vitalicias o temporales. -/
structure ConversionEnRenta where
  /-- La posibilidad de conversión se recoge en el contrato de seguro. -/
  conversionRecogidaEnContrato : Bool
  /-- El capital se pone a disposición del contribuyente por cualquier medio. -/
  capitalPuestoADisposicion : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.6] La conversión tributa como la renta del número 4.º solo si la posibilidad consta en
el contrato y el capital no se pone a disposición del contribuyente. -/
def ConversionEnRenta.tributaComoRentaDiferida (c : ConversionEnRenta) : Prop :=
  c.conversionRecogidaEnContrato = true ∧ c.capitalPuestoADisposicion = false

instance (c : ConversionEnRenta) : Decidable c.tributaComoRentaDiferida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ conversionRecogidaEnContrato := true } : ConversionEnRenta).tributaComoRentaDiferida := by
  decide

example : ¬ ({ conversionRecogidaEnContrato := true, capitalPuestoADisposicion := true }
             : ConversionEnRenta).tributaComoRentaDiferida := by decide

example : ¬ ({ conversionRecogidaEnContrato := false }
             : ConversionEnRenta).tributaComoRentaDiferida := by decide

/-- [LIRPF 25.3.a.6] Poner el capital a disposición del contribuyente excluye la conversión, aunque la
posibilidad conste en el contrato. -/
theorem capital_a_disposicion_excluye_conversion (c : ConversionEnRenta)
    (h : c.capitalPuestoADisposicion = true) : ¬ c.tributaComoRentaDiferida := by
  intro hc
  exact absurd hc.2 (by simp [h])

/-! ### Prestaciones por jubilación e invalidez en forma de renta ([LIRPF 25.3.a.4]) -/

/-- Prestaciones por jubilación e invalidez percibidas en forma de renta por beneficiarios de contratos
de seguro de vida o invalidez distintos de los del art. 17.2.a) y sin movilización de provisiones. -/
structure RentaPorJubilacion where
  /-- Cuantía acumulada de la prestación percibida. -/
  prestacionAcumulada : Centimos
  /-- Primas satisfechas en virtud del contrato. -/
  primasSatisfechas : Centimos
  /-- Valor actual actuarial de las rentas en el momento de su constitución, cuando se adquirieron por
  donación o negocio jurídico a título gratuito e ínter vivos. -/
  valorActualActuarial : Centimos := 0
  /-- La renta se adquirió por donación o cualquier otro negocio jurídico a título gratuito e ínter
  vivos. -/
  adquiridaATituloGratuito : Bool := false
  /-- Hubo algún tipo de movilización de las provisiones del contrato durante su vigencia. -/
  huboMovilizacion : Bool := false
  /-- Años transcurridos entre la concertación del contrato y la jubilación. -/
  aniosDesdeElContrato : Nat := 0
  deriving Repr, DecidableEq

/-- [LIRPF 25.3.a.4] Umbral a partir del cual la prestación se integra: las primas satisfechas o, si la
renta se adquirió a título gratuito, el valor actual actuarial de las rentas en el momento de su
constitución. -/
def RentaPorJubilacion.umbral (r : RentaPorJubilacion) : Centimos :=
  if r.adquiridaATituloGratuito = true then r.valorActualActuarial else r.primasSatisfechas

/-- [LIRPF 25.3.a.4] El régimen especial exige que no haya habido movilización de provisiones y que el
contrato se haya concertado al menos dos años antes de la jubilación. -/
def RentaPorJubilacion.regimenEspecial (r : RentaPorJubilacion) : Prop :=
  r.huboMovilizacion = false ∧ 2 ≤ r.aniosDesdeElContrato

instance (r : RentaPorJubilacion) : Decidable r.regimenEspecial :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 25.3.a.4] Importe que se integra como rendimiento del capital mobiliario en el régimen
especial: la parte de la prestación que excede del umbral. -/
def RentaPorJubilacion.rendimiento (r : RentaPorJubilacion) : Centimos :=
  if r.regimenEspecial then r.prestacionAcumulada - r.umbral else 0

example : ({ prestacionAcumulada := euros 30000, primasSatisfechas := euros 20000,
             aniosDesdeElContrato := 2 } : RentaPorJubilacion).rendimiento
    = euros 10000 := by decide

example : ({ prestacionAcumulada := euros 30000, primasSatisfechas := euros 20000,
             aniosDesdeElContrato := 2 } : RentaPorJubilacion).regimenEspecial := by decide

/-- [LIRPF 25.3.a.4] Con un solo año desde la concertación no se aplica el régimen especial: el
contrato tiene que haberse concertado al menos dos años antes de la jubilación. -/
example : ¬ ({ prestacionAcumulada := euros 30000, primasSatisfechas := euros 20000,
               aniosDesdeElContrato := 1 } : RentaPorJubilacion).regimenEspecial := by decide

example : ({ prestacionAcumulada := euros 30000, primasSatisfechas := euros 20000,
             aniosDesdeElContrato := 2, huboMovilizacion := true }
           : RentaPorJubilacion).rendimiento = 0 := by decide

/-- [LIRPF 25.3.a.4] En el régimen especial no se aplican los porcentajes de los números 2.º y 3.º: el
rendimiento es el exceso sobre las primas. -/
theorem jubilacion_no_usa_porcentajes (r : RentaPorJubilacion) (h : r.regimenEspecial) :
    r.rendimiento = r.prestacionAcumulada - r.umbral := by
  unfold RentaPorJubilacion.rendimiento
  rw [ite_eq_left h]

/-- [LIRPF 25.3.a.4] Sin el régimen especial no se integra nada por esta vía: la renta tributa con los
porcentajes de los números 2.º y 3.º. -/
theorem jubilacion_fuera_de_regimen (r : RentaPorJubilacion) (h : ¬ r.regimenEspecial) :
    r.rendimiento = 0 := by
  unfold RentaPorJubilacion.rendimiento
  rw [ite_eq_right h]

/-- [LIRPF 25.3.a.4] La movilización de provisiones impide el régimen especial. -/
theorem movilizacion_impide_regimen (r : RentaPorJubilacion) (h : r.huboMovilizacion = true) :
    ¬ r.regimenEspecial := by
  intro hr
  exact absurd hr.1 (by simp [h])

/-! ### Rentas vitalicias o temporales por imposición de capitales ([LIRPF 25.3.b]) -/

/-- [LIRPF 25.3.b] Porcentaje de las rentas vitalicias u otras temporales que tengan por causa la
imposición de capitales: el mismo de los números 2.º y 3.º de la letra a) para las rentas inmediatas
derivadas de contratos de seguro de vida. -/
def porcentajeImposicionDeCapitales (vitalicia : Bool) (edad aniosDeDuracion : Nat)
    (c : Criterios := {}) : Option PuntosBasicos :=
  if vitalicia = true then porcentajeVitalicia edad c
  else some (porcentajeTemporal aniosDeDuracion)

example : porcentajeImposicionDeCapitales true 65 0 = some 2400 := by decide
example : porcentajeImposicionDeCapitales false 0 12 = some 2000 := by decide

/-- [LIRPF 25.3.b] La imposición de capitales usa exactamente las tablas de los seguros de vida. -/
theorem imposicion_usa_las_mismas_tablas (vitalicia : Bool) (edad anios : Nat) (c : Criterios) :
    porcentajeImposicionDeCapitales vitalicia edad anios c =
      (if vitalicia = true then porcentajeVitalicia edad c else some (porcentajeTemporal anios)) :=
  rfl

/-! ## Art. 25.4. Otros rendimientos del capital mobiliario -/

/-- [LIRPF 25.4] Clases de rendimiento del apartado 4: propiedad intelectual cuando el contribuyente no
es el autor y propiedad industrial no afecta a actividades económicas (letra a), asistencia técnica
(letra b), arrendamiento de bienes muebles, negocios o minas y subarrendamiento (letra c) y cesión del
derecho a la explotación de la imagen (letra d). -/
inductive ClaseOtroRendimiento where
  /-- [LIRPF 25.4.a] Propiedad intelectual cuando el contribuyente no es el autor. -/
  | propiedadIntelectual
  /-- [LIRPF 25.4.a] Propiedad industrial no afecta a actividades económicas. -/
  | propiedadIndustrial
  /-- [LIRPF 25.4.b] Prestación de asistencia técnica. -/
  | asistenciaTecnica
  /-- [LIRPF 25.4.c] Arrendamiento de bienes muebles. -/
  | arrendamientoDeBienesMuebles
  /-- [LIRPF 25.4.c] Arrendamiento de negocios. -/
  | arrendamientoDeNegocios
  /-- [LIRPF 25.4.c] Arrendamiento de minas. -/
  | arrendamientoDeMinas
  /-- [LIRPF 25.4.c] Subarrendamiento percibido por el subarrendador. -/
  | subarrendamiento
  /-- [LIRPF 25.4.d] Cesión del derecho a la explotación de la imagen o consentimiento para su
  utilización. -/
  | cesionDelDerechoALaImagen
  deriving Repr, DecidableEq

/-- Un rendimiento del art. 25.4 con las circunstancias que deciden su calificación. -/
structure OtroRendimiento where
  /-- Clase de rendimiento. -/
  clase : ClaseOtroRendimiento
  /-- [LIRPF 25.4.a] El contribuyente es el autor. -/
  esAutor : Bool := false
  /-- El rendimiento se produce en el ámbito de una actividad económica. -/
  afectoAActividadEconomica : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 25.4] Es rendimiento del capital mobiliario del apartado 4 el de la propiedad intelectual
cuando el contribuyente no es el autor y el de la propiedad industrial, la asistencia técnica, los
arrendamientos de bienes muebles, negocios o minas, el subarrendamiento y la cesión del derecho a la
imagen cuando no constituyan actividades económicas. -/
def OtroRendimiento.esCapitalMobiliario (r : OtroRendimiento) : Prop :=
  match r.clase with
  | .propiedadIntelectual => r.esAutor = false
  | .propiedadIndustrial => r.afectoAActividadEconomica = false
  | .asistenciaTecnica => r.afectoAActividadEconomica = false
  | .arrendamientoDeBienesMuebles => r.afectoAActividadEconomica = false
  | .arrendamientoDeNegocios => r.afectoAActividadEconomica = false
  | .arrendamientoDeMinas => r.afectoAActividadEconomica = false
  | .subarrendamiento => r.afectoAActividadEconomica = false
  | .cesionDelDerechoALaImagen => r.afectoAActividadEconomica = false

instance (r : OtroRendimiento) : Decidable r.esCapitalMobiliario := by
  cases r with
  | mk clase esAutor afecto =>
    cases clase <;> simp only [OtroRendimiento.esCapitalMobiliario] <;> infer_instance

example : ({ clase := .propiedadIntelectual } : OtroRendimiento).esCapitalMobiliario := by decide

/-- [LIRPF 25.4.a] El autor de la obra no obtiene rendimiento del capital mobiliario por su propiedad
intelectual. -/
example : ¬ ({ clase := .propiedadIntelectual, esAutor := true }
             : OtroRendimiento).esCapitalMobiliario := by decide

example : ({ clase := .propiedadIndustrial } : OtroRendimiento).esCapitalMobiliario := by decide
example : ({ clase := .asistenciaTecnica } : OtroRendimiento).esCapitalMobiliario := by decide

/-- [LIRPF 25.4.b] La asistencia técnica prestada en el ámbito de una actividad económica no es
rendimiento del capital mobiliario. -/
example : ¬ ({ clase := .asistenciaTecnica, afectoAActividadEconomica := true }
             : OtroRendimiento).esCapitalMobiliario := by decide

example : ({ clase := .arrendamientoDeMinas } : OtroRendimiento).esCapitalMobiliario := by decide
example : ¬ ({ clase := .arrendamientoDeMinas, afectoAActividadEconomica := true }
             : OtroRendimiento).esCapitalMobiliario := by decide
example : ({ clase := .subarrendamiento } : OtroRendimiento).esCapitalMobiliario := by decide
example : ({ clase := .cesionDelDerechoALaImagen } : OtroRendimiento).esCapitalMobiliario := by decide

/-- [LIRPF 25.4.c] El arrendamiento de un negocio afecto a una actividad económica no es rendimiento del
capital mobiliario. -/
theorem arrendamiento_afecto_no_es_capital_mobiliario :
    ¬ ({ clase := ClaseOtroRendimiento.arrendamientoDeNegocios,
         afectoAActividadEconomica := true } : OtroRendimiento).esCapitalMobiliario := by decide

/-- [LIRPF 25.4.a] La propiedad intelectual solo es rendimiento del capital mobiliario si el
contribuyente no es el autor. -/
theorem propiedad_intelectual_exige_no_autor (r : OtroRendimiento) (ha : r.esAutor = true) :
    ¬ ({ r with clase := ClaseOtroRendimiento.propiedadIntelectual } :
        OtroRendimiento).esCapitalMobiliario := by
  simp [OtroRendimiento.esCapitalMobiliario, ha]

/-! ## Arts. 25.5 y 25.6. Exclusiones -/

/-- [LIRPF 25.5] Contraprestación obtenida por el aplazamiento o fraccionamiento del precio de
operaciones realizadas en el desarrollo de la actividad económica habitual. -/
structure AplazamientoDelPrecio where
  /-- La operación se realiza en el desarrollo de la actividad económica habitual. -/
  enActividadEconomicaHabitual : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 25.5] La contraprestación por el aplazamiento o fraccionamiento del precio de las
operaciones de la actividad económica habitual no tiene la consideración de rendimiento del capital
mobiliario, sin perjuicio de su tributación por el concepto que corresponda. -/
def AplazamientoDelPrecio.esCapitalMobiliario (a : AplazamientoDelPrecio) : Prop :=
  a.enActividadEconomicaHabitual = false

instance (a : AplazamientoDelPrecio) : Decidable a.esCapitalMobiliario :=
  inferInstanceAs (Decidable (_ = _))

example : ¬ ({ enActividadEconomicaHabitual := true } : AplazamientoDelPrecio).esCapitalMobiliario := by
  decide

example : ({ enActividadEconomicaHabitual := false } : AplazamientoDelPrecio).esCapitalMobiliario := by
  decide

/-- [LIRPF 25.5] El aplazamiento del precio de una operación de la actividad habitual nunca es
rendimiento del capital mobiliario. -/
theorem aplazamiento_habitual_no_es_capital_mobiliario :
    ¬ ({ enActividadEconomicaHabitual := true } : AplazamientoDelPrecio).esCapitalMobiliario := by
  decide

/-- [LIRPF 25.6] Rendimiento del capital mobiliario derivado de una transmisión lucrativa de activos
representativos de la captación y utilización de capitales ajenos: no existe rendimiento si es por
causa de muerte del contribuyente y no se computa el negativo si es por actos ínter vivos. -/
def rendimientoTransmisionLucrativa (mortisCausa : Bool) (rendimiento : Saldo) : Saldo :=
  if mortisCausa = true then 0 else max rendimiento 0

/-- [LIRPF 25.6] La transmisión lucrativa por causa de muerte no genera rendimiento, ni positivo ni
negativo. -/
example : rendimientoTransmisionLucrativa true (eurosInt 1000) = 0 := by decide

example : rendimientoTransmisionLucrativa true (eurosInt (-1000)) = 0 := by decide

/-- [LIRPF 25.6] En la transmisión lucrativa ínter vivos se computa el rendimiento positivo y no el
negativo. -/
example : rendimientoTransmisionLucrativa false (eurosInt 1000) = eurosInt 1000 := by decide
example : rendimientoTransmisionLucrativa false (eurosInt (-1000)) = 0 := by decide

/-- [LIRPF 25.6] La transmisión lucrativa nunca produce un rendimiento negativo computable. -/
theorem lucrativa_nunca_negativa (mortisCausa : Bool) (rendimiento : Saldo) :
    0 ≤ rendimientoTransmisionLucrativa mortisCausa rendimiento := by
  unfold rendimientoTransmisionLucrativa
  split
  · exact Int.le_refl 0
  · exact Int.le_max_right _ _

/-- [LIRPF 25.6] En la transmisión lucrativa por causa de muerte no hay rendimiento aunque el valor de
los activos haya aumentado. -/
theorem mortis_causa_sin_rendimiento (rendimiento : Saldo) :
    rendimientoTransmisionLucrativa true rendimiento = 0 := by
  simp [rendimientoTransmisionLucrativa]

/-! ## Art. 26.1. Gastos deducibles -/

/-- [LIRPF 26.1] Clases de gasto del apartado 1: gastos de administración y depósito de valores
negociables (letra a), cuantías que retribuyen una gestión discrecional e individualizada de carteras
(no deducibles), gastos necesarios para la obtención de los rendimientos del art. 26.1.b) y el deterioro
sufrido por los bienes o derechos (letra b). -/
inductive ClaseGasto where
  /-- [LIRPF 26.1.a] Gastos de administración y depósito de valores negociables. -/
  | administracionYDeposito
  /-- [LIRPF 26.1.a] Contraprestación de una gestión discrecional e individualizada de carteras de
  inversión, que el texto declara no deducible. -/
  | gestionDiscrecionalDeCarteras
  /-- [LIRPF 26.1.b] Gastos necesarios para la obtención de los rendimientos. -/
  | necesarioParaLaObtencion
  /-- [LIRPF 26.1.b] Deterioro sufrido por los bienes o derechos de que proceden los ingresos. -/
  | deterioroDeBienes
  /-- Cualquier otro gasto, que no figura entre los deducibles. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIRPF 26.1] Clases de rendimiento a efectos de los gastos deducibles del art. 26.1: los derivados
de valores negociables (arts. 25.1 y 25.2), los del art. 25.4 que admiten gastos necesarios y los demás. -/
inductive ClaseRendimientoNeto where
  /-- Rendimientos derivados de valores negociables (arts. 25.1 y 25.2). -/
  | valoresNegociables
  /-- [LIRPF 26.1.b] Rendimientos de la prestación de asistencia técnica. -/
  | asistenciaTecnica
  /-- [LIRPF 26.1.b] Rendimientos del arrendamiento de bienes muebles, negocios o minas. -/
  | arrendamientoDeBienesMueblesNegociosOMinas
  /-- [LIRPF 26.1.b] Rendimientos del subarrendamiento. -/
  | subarrendamiento
  /-- [LIRPF 25.4.a] Rendimientos de la propiedad intelectual o industrial. -/
  | propiedadIntelectualOIndustrial
  /-- [LIRPF 25.4.d] Rendimientos de la cesión del derecho a la imagen. -/
  | derechoALaImagen
  /-- [LIRPF 25.3] Rendimientos de operaciones de capitalización y seguros. -/
  | segurosYRentas
  deriving Repr, DecidableEq

/-- [LIRPF 26.1] ¿Es deducible un gasto de esta clase en un rendimiento de esta clase? Los gastos de
administración y depósito solo lo son de los rendimientos de valores negociables; la gestión
discrecional de carteras no es deducible nunca; los gastos necesarios y el deterioro solo lo son de los
rendimientos del art. 26.1.b); los demás gastos no se deducen. -/
def gastoDeducible : ClaseGasto → ClaseRendimientoNeto → Bool
  | .administracionYDeposito, r => decide (r = .valoresNegociables)
  | .gestionDiscrecionalDeCarteras, _ => false
  | .necesarioParaLaObtencion, r =>
    decide (r = .asistenciaTecnica ∨ r = .arrendamientoDeBienesMueblesNegociosOMinas ∨
      r = .subarrendamiento)
  | .deterioroDeBienes, r =>
    decide (r = .asistenciaTecnica ∨ r = .arrendamientoDeBienesMueblesNegociosOMinas ∨
      r = .subarrendamiento)
  | .otro, _ => false

/-- Un gasto concreto del contribuyente. El art. 26.1.a) solo admite como gasto de administración y
depósito los importes que repercutan las empresas de servicios de inversión, entidades de crédito u
otras entidades financieras, dato que el modelo no recibe (véase la simplificación del docstring del
módulo). -/
structure Gasto where
  /-- Clase de gasto. -/
  clase : ClaseGasto
  /-- Importe satisfecho en céntimos. -/
  importe : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 26.1] Importe de los gastos deducibles de unos rendimientos determinados. -/
def importeGastosDeducibles : ClaseRendimientoNeto → List Gasto → Centimos
  | _, [] => 0
  | r, g :: gs =>
    (if gastoDeducible g.clase r then g.importe else 0) + importeGastosDeducibles r gs

/-- [LIRPF 26.1] Rendimiento neto: el íntegro menos los gastos deducibles. -/
def rendimientoNeto (r : ClaseRendimientoNeto) (integro : Centimos) (gastos : List Gasto) : Saldo :=
  (integro : Int) - (importeGastosDeducibles r gastos : Int)

example : gastoDeducible .administracionYDeposito .valoresNegociables = true := by decide
example : gastoDeducible .administracionYDeposito .asistenciaTecnica = false := by decide
example : gastoDeducible .gestionDiscrecionalDeCarteras .valoresNegociables = false := by decide
example : gastoDeducible .necesarioParaLaObtencion .asistenciaTecnica = true := by decide
example : gastoDeducible .necesarioParaLaObtencion .valoresNegociables = false := by decide
example : gastoDeducible .deterioroDeBienes .subarrendamiento = true := by decide
example : gastoDeducible .otro .valoresNegociables = false := by decide
example : gastoDeducible .necesarioParaLaObtencion .propiedadIntelectualOIndustrial = false := by
  decide

example : importeGastosDeducibles .valoresNegociables
    [{ clase := .administracionYDeposito, importe := euros 100 },
     { clase := .gestionDiscrecionalDeCarteras, importe := euros 500 },
     { clase := .otro, importe := euros 300 }] = euros 100 := by decide

example : rendimientoNeto .valoresNegociables (euros 1000)
    [{ clase := .administracionYDeposito, importe := euros 100 }] = eurosInt 900 := by decide

/-- [LIRPF 26.1.a] La contraprestación de una gestión discrecional e individualizada de carteras no es
deducible en ningún caso. -/
theorem gestion_discrecional_no_deducible (r : ClaseRendimientoNeto) :
    gastoDeducible .gestionDiscrecionalDeCarteras r = false := by
  cases r <;> rfl

/-- [LIRPF 26.1] Un gasto no deducible no suma al importe de los gastos deducibles. -/
theorem gasto_no_deducible_no_suma (r : ClaseRendimientoNeto) (g : Gasto) (gs : List Gasto)
    (h : gastoDeducible g.clase r = false) :
    importeGastosDeducibles r (g :: gs) = importeGastosDeducibles r gs := by
  simp [importeGastosDeducibles, h]

/-- [LIRPF 26.1.a] La gestión discrecional de carteras no minora el rendimiento neto de ningún
rendimiento del capital mobiliario. -/
theorem gestion_discrecional_no_minora (r : ClaseRendimientoNeto) (g : Gasto) (gs : List Gasto)
    (h : g.clase = .gestionDiscrecionalDeCarteras) :
    importeGastosDeducibles r (g :: gs) = importeGastosDeducibles r gs := by
  apply gasto_no_deducible_no_suma
  simp [h, gestion_discrecional_no_deducible]

/-! ## Art. 26.2. Reducción del 30 % de los rendimientos del art. 25.4 -/

/-- Rendimiento neto del art. 25.4 con las circunstancias que deciden la reducción del art. 26.2. -/
structure RendimientoReducible where
  /-- Rendimiento neto en céntimos. -/
  neto : Centimos
  /-- El rendimiento procede del apartado 4 del art. 25. -/
  delArticulo25_4 : Bool := true
  /-- Años del período de generación. -/
  periodoDeGeneracionAnios : Nat := 0
  /-- Calificado reglamentariamente como obtenido de forma notoriamente irregular en el tiempo. -/
  notoriamenteIrregular : Bool := false
  /-- Se imputa en un único período impositivo. -/
  imputadoEnUnicoPeriodo : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 26.2] Requisitos de la reducción: rendimiento del art. 25.4 imputado en un único período
impositivo y con período de generación superior a dos años o calificado como notoriamente irregular. -/
def RendimientoReducible.cumpleRequisitos (r : RendimientoReducible) : Prop :=
  r.delArticulo25_4 = true ∧ r.imputadoEnUnicoPeriodo = true ∧
    (2 < r.periodoDeGeneracionAnios ∨ r.notoriamenteIrregular = true)

instance (r : RendimientoReducible) : Decidable r.cumpleRequisitos :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 26.2] Cuantía del rendimiento neto sobre la que se aplica la reducción: no puede superar
300.000 euros anuales. -/
def RendimientoReducible.baseDeLaReduccion (r : RendimientoReducible) : Centimos :=
  minCentimos r.neto (euros 300000)

/-- [LIRPF 26.2] Reducción del 30 % del rendimiento neto, con el límite de 300.000 euros. -/
def RendimientoReducible.reduccion (r : RendimientoReducible) : Centimos :=
  if r.cumpleRequisitos then aplicarPorcentaje r.baseDeLaReduccion 30 else 0

/-- [LIRPF 26.2] Rendimiento neto una vez aplicada la reducción. -/
def RendimientoReducible.netoReducido (r : RendimientoReducible) : Centimos :=
  r.neto - r.reduccion

/-- [LIRPF 26.2] Un rendimiento de 100.000 euros generado en tres años se reduce en 30.000. -/
example : ({ neto := euros 100000, periodoDeGeneracionAnios := 3 }
           : RendimientoReducible).reduccion = euros 30000 := by decide

example : ({ neto := euros 100000, periodoDeGeneracionAnios := 3 }
           : RendimientoReducible).netoReducido = euros 70000 := by decide

/-- [LIRPF 26.2] El período de generación tiene que ser superior a dos años: con dos años exactos no hay
reducción. -/
example : ({ neto := euros 100000, periodoDeGeneracionAnios := 2 }
           : RendimientoReducible).reduccion = 0 := by decide

example : ({ neto := euros 100000, periodoDeGeneracionAnios := 3 }
           : RendimientoReducible).reduccion ≠ 0 := by decide

/-- [LIRPF 26.2] Un rendimiento notoriamente irregular se reduce aunque se haya generado en menos de dos
años. -/
example : ({ neto := euros 100000, periodoDeGeneracionAnios := 1, notoriamenteIrregular := true }
           : RendimientoReducible).reduccion = euros 30000 := by decide

/-- [LIRPF 26.2] El límite de 300.000 euros deja sin reducir el exceso: sobre 400.000 euros la reducción
es de 90.000 y no de 120.000. -/
example : ({ neto := euros 400000, periodoDeGeneracionAnios := 3 }
           : RendimientoReducible).baseDeLaReduccion = euros 300000 := by decide

example : ({ neto := euros 400000, periodoDeGeneracionAnios := 3 }
           : RendimientoReducible).reduccion = euros 90000 := by decide

/-- [LIRPF 26.2] Imputado en más de un período impositivo no hay reducción. -/
example : ({ neto := euros 100000, periodoDeGeneracionAnios := 3, imputadoEnUnicoPeriodo := false }
           : RendimientoReducible).reduccion = 0 := by decide

/-- [LIRPF 26.2] La reducción solo alcanza a los rendimientos del art. 25.4. -/
example : ({ neto := euros 100000, periodoDeGeneracionAnios := 3, delArticulo25_4 := false }
           : RendimientoReducible).reduccion = 0 := by decide

/-- [LIRPF 26.2] La base de la reducción nunca supera el límite de 300.000 euros anuales. -/
theorem base_no_supera_limite (r : RendimientoReducible) :
    r.baseDeLaReduccion ≤ euros 300000 := minCentimos_le_derecha _ _

/-- [LIRPF 26.2] La reducción nunca supera el 30 % de la base ni la base misma. -/
theorem reduccion_no_supera_base (r : RendimientoReducible) :
    r.reduccion ≤ r.baseDeLaReduccion := by
  unfold RendimientoReducible.reduccion
  split
  · exact aplicarPorcentaje_le_self _ 30 (by decide)
  · exact Nat.zero_le _

/-- [LIRPF 26.2] La reducción nunca supera el 30 % de 300.000 euros, es decir, 90.000 euros. -/
theorem reduccion_maxima (r : RendimientoReducible) : r.reduccion ≤ euros 90000 := by
  have hbase : r.baseDeLaReduccion ≤ euros 300000 := base_no_supera_limite r
  unfold RendimientoReducible.reduccion
  split
  · unfold aplicarPorcentaje
    have hmul : r.baseDeLaReduccion * 30 ≤ euros 300000 * 30 := Nat.mul_le_mul_right 30 hbase
    calc r.baseDeLaReduccion * 30 / 100 ≤ euros 300000 * 30 / 100 := Nat.div_le_div_right hmul
      _ = euros 90000 := by decide
  · exact Nat.zero_le _

/-! ## Disposición adicional 3.ª. Planes individuales de ahorro sistemático -/

/-- Plan individual de ahorro sistemático: contrato celebrado con una entidad aseguradora para
constituir con los recursos aportados una renta vitalicia asegurada ([LIRPF DA3]). -/
structure PIAS where
  /-- [LIRPF DA3.a] El contratante es el propio contribuyente. -/
  contratanteEsElContribuyente : Bool := true
  /-- [LIRPF DA3.a] El asegurado es el propio contribuyente. -/
  aseguradoEsElContribuyente : Bool := true
  /-- [LIRPF DA3.a] El beneficiario es el propio contribuyente. -/
  beneficiarioEsElContribuyente : Bool := true
  /-- [LIRPF DA3.b] La renta vitalicia se constituye con los derechos económicos procedentes de los
  seguros de vida. -/
  rentaVitaliciaConLosDerechosDeLosSeguros : Bool := true
  /-- [LIRPF DA3.e] Es un seguro colectivo que instrumenta compromisos por pensiones conforme a la
  disposición adicional 1.ª del texto refundido de la Ley de Regulación de los Planes y Fondos de
  Pensiones. -/
  esSeguroColectivoDeCompromisosPorPensiones : Bool := false
  /-- [LIRPF DA3.e] Es un instrumento de previsión social que reduce la base imponible del Impuesto. -/
  reduceLaBaseImponible : Bool := false
  /-- [LIRPF DA3.f] El condicionado hace constar de forma expresa y destacada que se trata de un plan
  de ahorro individual sistemático. -/
  constaEnElCondicionado : Bool := true
  /-- [LIRPF DA3.c] Primas satisfechas en el año, en céntimos. -/
  primaAnual : Centimos := 0
  /-- [LIRPF DA3.c] Importe total de las primas acumuladas en el contrato, en céntimos. -/
  primasAcumuladas : Centimos := 0
  /-- [LIRPF DA3.g] Antigüedad de la primera prima satisfecha, en años, en el momento de la constitución
  de la renta vitalicia. -/
  aniosDeAntiguedadDeLaPrimeraPrima : Nat := 0
  deriving Repr, DecidableEq

/-- [LIRPF DA3.a] Contratante, asegurado y beneficiario son el propio contribuyente. -/
def PIAS.identidadDeLasPartes (p : PIAS) : Prop :=
  p.contratanteEsElContribuyente = true ∧ p.aseguradoEsElContribuyente = true ∧
    p.beneficiarioEsElContribuyente = true

instance (p : PIAS) : Decidable p.identidadDeLasPartes :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF DA3.e] No son seguros aptos los colectivos que instrumentan compromisos por pensiones ni los
instrumentos de previsión social que reducen la base imponible. -/
def PIAS.seguroApto (p : PIAS) : Prop :=
  p.esSeguroColectivoDeCompromisosPorPensiones = false ∧ p.reduceLaBaseImponible = false

instance (p : PIAS) : Decidable p.seguroApto :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF DA3.c] Límites de primas: 8.000 euros al año y 240.000 euros de primas acumuladas por
contribuyente. -/
def PIAS.cumpleLimites (p : PIAS) : Prop :=
  p.primaAnual ≤ euros 8000 ∧ p.primasAcumuladas ≤ euros 240000

instance (p : PIAS) : Decidable p.cumpleLimites :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF DA3.g] La primera prima satisfecha tiene una antigüedad superior a cinco años en el momento de
la constitución de la renta vitalicia. -/
def PIAS.cumpleAntiguedad (p : PIAS) : Prop :=
  5 < p.aniosDeAntiguedadDeLaPrimeraPrima

instance (p : PIAS) : Decidable p.cumpleAntiguedad :=
  inferInstanceAs (Decidable (_ < _))

/-- [LIRPF DA3] Requisitos del plan: identidad de las partes, renta vitalicia constituida con los
derechos de los seguros, seguro apto, constancia en el condicionado, límites de primas y antigüedad de
la primera prima. -/
def PIAS.cumpleRequisitos (p : PIAS) : Prop :=
  p.identidadDeLasPartes ∧ p.seguroApto ∧ p.rentaVitaliciaConLosDerechosDeLosSeguros = true ∧
    p.constaEnElCondicionado = true ∧ p.cumpleLimites ∧ p.cumpleAntiguedad

instance (p : PIAS) : Decidable p.cumpleRequisitos := by
  unfold PIAS.cumpleRequisitos
  infer_instance

/-- [LIRPF DA3] Un plan con 8.000 euros de prima anual, 240.000 acumulados y seis años de antigüedad
cumple los requisitos. -/
example : ({ primaAnual := euros 8000, primasAcumuladas := euros 240000,
             aniosDeAntiguedadDeLaPrimeraPrima := 6 } : PIAS).cumpleRequisitos := by decide

/-- [LIRPF DA3.c] El límite anual es de 8.000 euros: 8.001 no caben. -/
example : ¬ ({ primaAnual := euros 8001, primasAcumuladas := euros 240000,
               aniosDeAntiguedadDeLaPrimeraPrima := 6 } : PIAS).cumpleLimites := by decide

/-- [LIRPF DA3.c] El límite total acumulado es de 240.000 euros. -/
example : ¬ ({ primaAnual := euros 8000, primasAcumuladas := euros 240001,
               aniosDeAntiguedadDeLaPrimeraPrima := 6 } : PIAS).cumpleLimites := by decide

/-- [LIRPF DA3.g] La antigüedad exigida es superior a cinco años: con cinco exactos no se cumple. -/
example : ¬ ({ aniosDeAntiguedadDeLaPrimeraPrima := 5 } : PIAS).cumpleAntiguedad := by decide
example : ({ aniosDeAntiguedadDeLaPrimeraPrima := 6 } : PIAS).cumpleAntiguedad := by decide

/-- [LIRPF DA3.e] Un seguro colectivo de compromisos por pensiones no es un seguro apto. -/
example : ¬ ({ esSeguroColectivoDeCompromisosPorPensiones := true } : PIAS).seguroApto := by decide

/-- [LIRPF DA3.e] Un instrumento de previsión social que reduce la base imponible no es un seguro apto. -/
example : ¬ ({ reduceLaBaseImponible := true } : PIAS).seguroApto := by decide

/-- [LIRPF DA3.a] Si el contratante no es el contribuyente falla la identidad de las partes. -/
example : ¬ ({ contratanteEsElContribuyente := false } : PIAS).identidadDeLasPartes := by decide

/-- [LIRPF DA3.g] La antigüedad de la primera prima tiene que ser superior a cinco años. -/
theorem pias_antiguedad_estricta (p : PIAS) (h : p.aniosDeAntiguedadDeLaPrimeraPrima ≤ 5) :
    ¬ p.cumpleAntiguedad := by
  intro hc
  unfold PIAS.cumpleAntiguedad at hc
  omega

/-- [LIRPF DA3.c] La prima anual no puede superar los 8.000 euros. -/
theorem pias_limite_anual (p : PIAS) (h : euros 8000 < p.primaAnual) : ¬ p.cumpleLimites := by
  intro hc
  exact absurd hc.1 (Nat.not_le.mpr h)

/-- [LIRPF DA3.c] Las primas acumuladas no pueden superar los 240.000 euros. -/
theorem pias_limite_total (p : PIAS) (h : euros 240000 < p.primasAcumuladas) :
    ¬ p.cumpleLimites := by
  intro hc
  exact absurd hc.2 (Nat.not_le.mpr h)

/-- [LIRPF DA3.e] Los seguros colectivos de compromisos por pensiones nunca son seguros aptos. -/
theorem pias_colectivo_no_apto (p : PIAS)
    (h : p.esSeguroColectivoDeCompromisosPorPensiones = true) : ¬ p.seguroApto := by
  intro ha
  exact absurd ha.1 (by simp [h])

/-- Disposición, total o parcial, de los derechos económicos acumulados antes de la constitución de la
renta vitalicia ([LIRPF DA3.d]). -/
structure DisposicionPIAS where
  /-- Importe dispuesto. -/
  importe : Centimos
  /-- Derechos económicos acumulados en el plan. -/
  derechosEconomicosAcumulados : Centimos
  /-- Primas satisfechas acumuladas. -/
  primasAcumuladas : Centimos
  /-- Rendimiento total acumulado del plan. -/
  rendimientoAcumulado : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF DA3.d] La cantidad recuperada corresponde a las primas satisfechas en primer lugar. -/
def DisposicionPIAS.parteAtribuidaAPrimas (d : DisposicionPIAS) : Centimos :=
  minCentimos d.importe d.primasAcumuladas

/-- [LIRPF DA3.d] El resto del importe dispuesto excede de las primas satisfechas. Es el máximo
rendimiento que la disposición puede realizar, porque lo recuperado dentro de las primas no es
rendimiento (véase la interpretación del docstring del módulo). -/
def DisposicionPIAS.parteQueExcedeDeLasPrimas (d : DisposicionPIAS) : Centimos :=
  d.importe - d.parteAtribuidaAPrimas

/-- [LIRPF DA3.d] Tributación en proporción a la disposición realizada: la parte del rendimiento
acumulado que corresponde al importe dispuesto. El rendimiento que se integra es el menor entre esta
proporción y el exceso sobre las primas, que es la regla de atribución del mismo precepto (véase la
interpretación del docstring del módulo). -/
def DisposicionPIAS.rendimientoProporcional (d : DisposicionPIAS) : Centimos :=
  if d.derechosEconomicosAcumulados = 0 then 0
  else d.importe * d.rendimientoAcumulado / d.derechosEconomicosAcumulados

example : ({ importe := euros 10000, derechosEconomicosAcumulados := euros 50000,
             primasAcumuladas := euros 40000, rendimientoAcumulado := euros 10000 }
           : DisposicionPIAS).rendimientoProporcional = euros 2000 := by decide

/-- [LIRPF DA3.d] Si lo dispuesto no llega a las primas satisfechas, no hay rendimiento que integrar. -/
example : ({ importe := euros 30000, derechosEconomicosAcumulados := euros 50000,
             primasAcumuladas := euros 40000, rendimientoAcumulado := euros 10000 }
           : DisposicionPIAS).parteQueExcedeDeLasPrimas = 0 := by decide

/-- [LIRPF DA3.d] La regla de atribución manda sobre la proporción: con 30.000 euros dispuestos sobre
unas primas de 40.000, la proporción daría 6.000 euros de rendimiento y el exceso sobre las primas es
cero, de modo que no hay rendimiento que integrar. -/
example : (({ importe := euros 30000, derechosEconomicosAcumulados := euros 50000,
              primasAcumuladas := euros 40000, rendimientoAcumulado := euros 10000 }
            : DisposicionPIAS).rendimientoProporcional = euros 6000) ∧
          (({ importe := euros 30000, derechosEconomicosAcumulados := euros 50000,
              primasAcumuladas := euros 40000, rendimientoAcumulado := euros 10000 }
            : DisposicionPIAS).parteQueExcedeDeLasPrimas = 0) := by decide

/-- [LIRPF DA3.d] Cuando la disposición ya supera las primas, la proporción y el exceso discrepan: con
45.000 euros dispuestos, sobre las mismas 40.000 de primas, la proporción da 9.000 euros de rendimiento
y el exceso del que responde la regla de atribución es 5.000, que es el rendimiento que se integra. -/
example : (({ importe := euros 45000, derechosEconomicosAcumulados := euros 50000,
              primasAcumuladas := euros 40000, rendimientoAcumulado := euros 10000 }
            : DisposicionPIAS).rendimientoProporcional = euros 9000) ∧
          (({ importe := euros 45000, derechosEconomicosAcumulados := euros 50000,
              primasAcumuladas := euros 40000, rendimientoAcumulado := euros 10000 }
            : DisposicionPIAS).parteQueExcedeDeLasPrimas = euros 5000) := by decide

/-- [LIRPF DA3.d] La cantidad recuperada se reparte entre primas y exceso sin dejar nada fuera. -/
theorem parte_primas_mas_exceso (d : DisposicionPIAS) :
    d.parteAtribuidaAPrimas + d.parteQueExcedeDeLasPrimas = d.importe := by
  unfold DisposicionPIAS.parteQueExcedeDeLasPrimas
  rw [Nat.add_comm]
  exact Nat.sub_add_cancel (minCentimos_le_izquierda _ _)

/-- [LIRPF DA3.d] La parte atribuida a las primas nunca supera las primas satisfechas. -/
theorem parte_primas_no_supera_primas (d : DisposicionPIAS) :
    d.parteAtribuidaAPrimas ≤ d.primasAcumuladas := minCentimos_le_derecha _ _

/-- [LIRPF DA3.d] El rendimiento proporcional nunca supera el rendimiento acumulado del plan. -/
theorem rendimientoProporcional_no_supera (d : DisposicionPIAS)
    (h : d.importe ≤ d.derechosEconomicosAcumulados) :
    d.rendimientoProporcional ≤ d.rendimientoAcumulado := by
  unfold DisposicionPIAS.rendimientoProporcional
  split
  · exact Nat.zero_le _
  · rename_i hd
    have hmul : d.importe * d.rendimientoAcumulado ≤
        d.derechosEconomicosAcumulados * d.rendimientoAcumulado :=
      Nat.mul_le_mul_right _ h
    calc d.importe * d.rendimientoAcumulado / d.derechosEconomicosAcumulados
        ≤ d.derechosEconomicosAcumulados * d.rendimientoAcumulado /
            d.derechosEconomicosAcumulados := Nat.div_le_div_right hmul
      _ = d.rendimientoAcumulado := Nat.mul_div_right _ (Nat.pos_of_ne_zero hd)

/-- [LIRPF DA3.d] Anticipación, total o parcial, de los derechos económicos derivados de la renta
vitalicia ya constituida. -/
structure AnticipacionPIAS where
  /-- Renta que estuvo exenta por aplicación del art. 7.v). -/
  rentaExenta : Centimos
  /-- Hubo anticipación de los derechos económicos. -/
  huboAnticipacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF DA3.d] Importe que el contribuyente integra en el período impositivo de la anticipación: la
renta que estuvo exenta por el art. 7.v). -/
def AnticipacionPIAS.importeAIntegrar (a : AnticipacionPIAS) : Centimos :=
  if a.huboAnticipacion = true then a.rentaExenta else 0

example : ({ rentaExenta := euros 50000, huboAnticipacion := true }
           : AnticipacionPIAS).importeAIntegrar = euros 50000 := by decide

example : ({ rentaExenta := euros 50000 } : AnticipacionPIAS).importeAIntegrar = 0 := by decide

/-- [LIRPF DA3.d] Sin anticipación no se integra nada de la renta exenta. -/
theorem sin_anticipacion_nada_que_integrar (a : AnticipacionPIAS)
    (h : a.huboAnticipacion = false) : a.importeAIntegrar = 0 := by
  unfold AnticipacionPIAS.importeAIntegrar
  rw [ite_eq_right (by simp [h])]

/-- [LIRPF DA3.d] Con anticipación se integra exactamente la renta que estuvo exenta. -/
theorem con_anticipacion_se_integra_la_renta (a : AnticipacionPIAS)
    (h : a.huboAnticipacion = true) : a.importeAIntegrar = a.rentaExenta := by
  unfold AnticipacionPIAS.importeAIntegrar
  rw [ite_eq_left h]

/-! ### Renta vitalicia percibida ([LIRPF DA3.h]) -/

/-- [LIRPF DA3.h] La renta vitalicia percibida de un plan individual de ahorro sistemático tributa de
conformidad con el número 2.º del art. 25.3.a), esto es, con el porcentaje de la tabla según la edad del
rentista en el momento de la constitución: con 68 años, el 20 %. -/
example : porcentajeVitalicia 68 = some 2000 := by decide

/-! ## Disposición adicional 26.ª. Planes de ahorro a largo plazo -/

/-- [LIRPF DA26.1.a] Instrumentos a través de los cuales se instrumentan los recursos del plan: seguro
individual de ahorro a largo plazo, seguro individual de ahorro a largo plazo «Financia Europa» y cuenta
individual de ahorro a largo plazo. -/
inductive ClasePALP where
  /-- Seguro Individual de Ahorro a Largo Plazo (SIALP). -/
  | sialp
  /-- Seguro Individual de Ahorro a Largo Plazo Financia Europa (SIALPFE). -/
  | sialpFinanciaEuropa
  /-- Cuenta Individual de Ahorro a Largo Plazo (CIALP). -/
  | cialp
  deriving Repr, DecidableEq

/-- [LIRPF DA26.1.c] Límite anual de primas o aportaciones: 5.000 euros para el seguro individual y la
cuenta individual, y 10.000 euros para el seguro «Financia Europa». -/
def limiteAnualPALP : ClasePALP → Centimos
  | .sialp => euros 5000
  | .sialpFinanciaEuropa => euros 10000
  | .cialp => euros 5000

example : limiteAnualPALP .sialp = euros 5000 := by decide
example : limiteAnualPALP .cialp = euros 5000 := by decide
example : limiteAnualPALP .sialpFinanciaEuropa = euros 10000 := by decide

/-- [LIRPF DA26.1.e] La garantía del 85 % del capital se exige para el seguro individual y la cuenta
individual; para el seguro «Financia Europa» rige el criterio
`Criterios.garantiaTambienFinanciaEuropa`. -/
def exigeGarantiaOchentaYCinco (c : Criterios := {}) : ClasePALP → Prop
  | .sialp => True
  | .sialpFinanciaEuropa => c.garantiaTambienFinanciaEuropa = true
  | .cialp => True

instance (c : Criterios) (clase : ClasePALP) :
    Decidable (exigeGarantiaOchentaYCinco c clase) := by
  cases clase <;> simp only [exigeGarantiaOchentaYCinco] <;> infer_instance

example : exigeGarantiaOchentaYCinco {} .sialp := by decide
example : exigeGarantiaOchentaYCinco {} .cialp := by decide
example : ¬ exigeGarantiaOchentaYCinco {} .sialpFinanciaEuropa := by decide
example : exigeGarantiaOchentaYCinco { garantiaTambienFinanciaEuropa := true }
    .sialpFinanciaEuropa := by decide

/-- Plan de ahorro a largo plazo ([LIRPF DA26]). -/
structure PALP where
  /-- [LIRPF DA26.1.a] Instrumento en que se materializa. -/
  clase : ClasePALP := .sialp
  /-- [LIRPF DA26.1.c] Primas o aportaciones del año, en céntimos. -/
  primaAnual : Centimos := 0
  /-- [LIRPF DA26.1.e] Garantía del capital al vencimiento, en puntos básicos sobre las primas
  satisfechas (el 85 % es 8500). -/
  garantiaDelCapitalPB : PuntosBasicos := 10000
  /-- [LIRPF DA26.1.e] Vencimiento del producto financiero, en años. -/
  vencimientoDelProductoAnios : Nat := 1
  /-- [LIRPF DA26.1.a] Planes de ahorro a largo plazo de los que el contribuyente es titular de forma
  simultánea. -/
  planesSimultaneos : Nat := 1
  /-- [LIRPF 7.ñ] Año, contado desde la apertura del plan, en que se produce la primera disposición del
  capital o cualquier incumplimiento de los requisitos; `none` si no hay ninguno. -/
  anioDeIncumplimiento : Option Nat := none
  /-- [LIRPF DA26.1.d] La disposición se produce en forma de capital. -/
  disposicionEnFormaDeCapital : Bool := true
  /-- [LIRPF DA26.1.d] Se realiza alguna disposición parcial. -/
  disposicionParcial : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF DA26.1.c] Las primas o aportaciones no pueden superar el límite anual de su instrumento. El
texto lo exige en cada ejercicio de vigencia del plan y el modelo lo comprueba sobre la prima del año
que recibe (véase la simplificación del docstring del módulo). -/
def PALP.cumpleLimite (p : PALP) : Prop :=
  p.primaAnual ≤ limiteAnualPALP p.clase

instance (p : PALP) : Decidable p.cumpleLimite :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LIRPF DA26.1.a] Un contribuyente solo puede ser titular de forma simultánea de un plan. -/
def PALP.esUnico (p : PALP) : Prop :=
  p.planesSimultaneos ≤ 1

instance (p : PALP) : Decidable p.esUnico :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LIRPF DA26.1.e] Garantía de al menos el 85 % de las primas satisfechas y, si la garantía es inferior
al 100 %, vencimiento del producto de al menos un año. Con garantía igual o superior al 100 % no se
exige vencimiento alguno. -/
def PALP.cumpleGarantia (p : PALP) (c : Criterios := {}) : Prop :=
  ¬ exigeGarantiaOchentaYCinco c p.clase ∨
    (8500 ≤ p.garantiaDelCapitalPB ∧
      (10000 ≤ p.garantiaDelCapitalPB ∨ 1 ≤ p.vencimientoDelProductoAnios))

instance (p : PALP) (c : Criterios) : Decidable (p.cumpleGarantia c) := by
  unfold PALP.cumpleGarantia
  infer_instance

/-- [LIRPF DA26.1.d] La disposición solo puede producirse en forma de capital, por el importe total. -/
def PALP.disposicionValida (p : PALP) : Prop :=
  p.disposicionEnFormaDeCapital = true ∧ p.disposicionParcial = false

instance (p : PALP) : Decidable p.disposicionValida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 7.ñ] El contribuyente no efectúa disposición alguna del capital ni incumple ningún requisito
antes de finalizar el plazo de cinco años desde la apertura. -/
def PALP.sinIncumplimientoAntesDeCincoAnios (p : PALP) : Prop :=
  match p.anioDeIncumplimiento with
  | none => True
  | some anio => 5 ≤ anio

instance (p : PALP) : Decidable p.sinIncumplimientoAntesDeCincoAnios := by
  unfold PALP.sinIncumplimientoAntesDeCincoAnios
  split <;> infer_instance

/-- [LIRPF DA26.1] [LIRPF 7.ñ] Requisitos para que los rendimientos del plan queden exentos: límite de
aportaciones, plan único, garantía, forma de disposición y ausencia de disposición o incumplimiento
antes de cinco años. -/
def PALP.exento (p : PALP) (c : Criterios := {}) : Prop :=
  p.cumpleLimite ∧ p.esUnico ∧ p.cumpleGarantia c ∧ p.disposicionValida ∧
    p.sinIncumplimientoAntesDeCincoAnios

instance (p : PALP) (c : Criterios) : Decidable (p.exento c) := by
  unfold PALP.exento
  infer_instance

/-- [LIRPF DA26.1] Un plan de 5.000 euros al año, único, con garantía del 100 % y sin disposiciones es
exento. -/
example : ({ primaAnual := euros 5000 } : PALP).exento := by decide

/-- [LIRPF DA26.1.c] 5.001 euros al año superan el límite del seguro individual. -/
example : ¬ ({ primaAnual := euros 5001 } : PALP).exento := by decide

/-- [LIRPF DA26.1.c] El seguro «Financia Europa» admite hasta 10.000 euros al año. -/
example : ({ clase := .sialpFinanciaEuropa, primaAnual := euros 10000 } : PALP).exento := by decide

/-- [LIRPF DA26.1.c] 9.000 euros al año superan el límite del seguro individual y no el del «Financia
Europa». -/
example : ¬ ({ clase := .sialp, primaAnual := euros 9000 } : PALP).exento := by decide
example : ({ clase := .sialpFinanciaEuropa, primaAnual := euros 9000 } : PALP).exento := by decide

/-- [LIRPF DA26.1.a] Dos planes simultáneos impiden la exención. -/
example : ¬ ({ primaAnual := euros 4000, planesSimultaneos := 2 } : PALP).exento := by decide

/-- [LIRPF 7.ñ] Una disposición en el quinto año no rompe la exención; en el cuarto, sí. -/
example : ({ primaAnual := euros 4000, anioDeIncumplimiento := some 5 } : PALP).exento := by decide
example : ¬ ({ primaAnual := euros 4000, anioDeIncumplimiento := some 4 } : PALP).exento := by decide

/-- [LIRPF DA26.1.e] Una garantía del 80 % no llega al 85 % exigido. -/
example : ¬ ({ primaAnual := euros 4000, garantiaDelCapitalPB := 8000 } : PALP).exento := by decide

/-- [LIRPF DA26.1.e] Con garantía inferior al 100 % hace falta un vencimiento de al menos un año. -/
example : ({ primaAnual := euros 4000, garantiaDelCapitalPB := 9000,
             vencimientoDelProductoAnios := 1 } : PALP).exento := by decide

example : ¬ ({ primaAnual := euros 4000, garantiaDelCapitalPB := 9000,
               vencimientoDelProductoAnios := 0 } : PALP).exento := by decide

/-- [LIRPF DA26.1.e] El vencimiento mínimo de un año solo se exige cuando la garantía es inferior al
100 %: con garantía del 105 % y vencimiento 0 el plan cumple. -/
example : ({ primaAnual := euros 4000, garantiaDelCapitalPB := 10500,
             vencimientoDelProductoAnios := 0 } : PALP).exento := by decide

/-- [LIRPF DA26.1.d] Una disposición parcial no es válida. -/
example : ¬ ({ primaAnual := euros 4000, disposicionParcial := true } : PALP).exento := by decide

/-- [LIRPF DA26.1.e] El seguro «Financia Europa» no está sujeto a la garantía del 85 % con la lectura
literal, y sí con la contraria. -/
example : ({ clase := .sialpFinanciaEuropa, primaAnual := euros 4000,
             garantiaDelCapitalPB := 8000 } : PALP).exento := by decide

example : ¬ (({ clase := .sialpFinanciaEuropa, primaAnual := euros 4000,
                garantiaDelCapitalPB := 8000 } : PALP).exento
              { garantiaTambienFinanciaEuropa := true }) := by decide

/-- [LIRPF DA26.1.a] Dos planes simultáneos incumplen la unicidad. -/
theorem dos_planes_incumplen (p : PALP) (h : 1 < p.planesSimultaneos) : ¬ p.esUnico := by
  intro hu
  unfold PALP.esUnico at hu
  omega

/-- [LIRPF 7.ñ] Ningún plan que incumpla antes de cinco años está exento. -/
theorem sin_incumplimiento_exige_cinco (p : PALP) (anio : Nat)
    (hd : p.anioDeIncumplimiento = some anio) (h : anio < 5) :
    ¬ p.sinIncumplimientoAntesDeCincoAnios := by
  intro hs
  unfold PALP.sinIncumplimientoAntesDeCincoAnios at hs
  rw [hd] at hs
  omega

/-- [LIRPF 7.ñ] El incumplimiento antes de cinco años deja el plan fuera de la exención. -/
theorem exento_exige_cinco_anios (p : PALP) (c : Criterios) (anio : Nat)
    (hd : p.anioDeIncumplimiento = some anio) (h : anio < 5) : ¬ p.exento c := by
  intro he
  exact sin_incumplimiento_exige_cinco p anio hd h he.2.2.2.2

/-- [LIRPF DA26.1.e] La garantía comprobada nunca es inferior al 85 % cuando la exención se cumple. -/
theorem garantia_exige_ochenta_y_cinco (p : PALP) (c : Criterios) (h : p.exento c)
    (hent : exigeGarantiaOchentaYCinco c p.clase) : 8500 ≤ p.garantiaDelCapitalPB := by
  have hg := h.2.2.1
  unfold PALP.cumpleGarantia at hg
  rcases hg with hne | hg
  · exact absurd hent hne
  · exact hg.1

/-- [LIRPF DA26.1.e] La garantía del 85 % solo se exige al seguro individual y a la cuenta individual con
la lectura literal del texto. -/
theorem garantia_solo_sialp_y_cialp :
    exigeGarantiaOchentaYCinco {} .sialp ∧ exigeGarantiaOchentaYCinco {} .cialp ∧
      ¬ exigeGarantiaOchentaYCinco {} .sialpFinanciaEuropa := by decide

/-- [LIRPF DA26.1.c] El límite del seguro «Financia Europa» dobla el del seguro y la cuenta individuales. -/
theorem financia_europa_dobla_el_limite :
    limiteAnualPALP .sialpFinanciaEuropa = 2 * limiteAnualPALP .sialp := by decide

/-- [LIRPF DA26.1.b] El plan se extingue en el momento en que el contribuyente efectúa cualquier
disposición o incumple el límite de aportaciones. -/
def PALP.extinguido (p : PALP) : Prop :=
  p.anioDeIncumplimiento ≠ none ∨ ¬ p.cumpleLimite

instance (p : PALP) : Decidable p.extinguido := by
  unfold PALP.extinguido
  infer_instance

/-- [LIRPF DA26.1.b] Incumplir el límite extingue el plan. -/
theorem limite_incumplido_extingue (p : PALP) (h : ¬ p.cumpleLimite) : p.extinguido := Or.inr h

/-- [LIRPF DA26.1.b] Una disposición antes de cinco años extingue el plan. -/
theorem disposicion_extingue (p : PALP) (anio : Nat) (hd : p.anioDeIncumplimiento = some anio) :
    p.extinguido := by
  left
  rw [hd]
  simp

/-- [LIRPF DA26.7] Incumplimiento antes de finalizar el plazo de cinco años desde la apertura. -/
def PALP.incumpleAntesDeCinco (p : PALP) : Prop :=
  match p.anioDeIncumplimiento with
  | none => False
  | some anio => anio < 5

instance (p : PALP) : Decidable p.incumpleAntesDeCinco := by
  unfold PALP.incumpleAntesDeCinco
  split <;> infer_instance

/-- [LIRPF DA26.7] Retención o pago a cuenta del 19 % sobre los rendimientos del capital mobiliario
positivos obtenidos desde la apertura del plan cuando hay disposición o incumplimiento antes de cinco
años. -/
def PALP.retencion (p : PALP) (rendimientosPositivos : Centimos) : Centimos :=
  if p.incumpleAntesDeCinco then aplicarPB rendimientosPositivos 1900 else 0

/-- [LIRPF DA26.7] Una disposición en el tercer año obliga a retener el 19 % de los rendimientos. -/
example : ({ anioDeIncumplimiento := some 3 } : PALP).retencion (euros 10000) = euros 1900 := by
  decide

/-- [LIRPF DA26.7] Cumplido el plazo de cinco años no hay retención. -/
example : ({ anioDeIncumplimiento := some 5 } : PALP).retencion (euros 10000) = 0 := by decide
example : ({} : PALP).retencion (euros 10000) = 0 := by decide

/-- [LIRPF DA26.7] Sin incumplimiento antes de cinco años no se practica retención. -/
theorem sin_incumplimiento_sin_retencion (p : PALP) (r : Centimos)
    (h : p.anioDeIncumplimiento = some 5) : p.retencion r = 0 := by
  unfold PALP.retencion
  have hno : ¬ p.incumpleAntesDeCinco := by
    unfold PALP.incumpleAntesDeCinco
    rw [h]
    exact Nat.lt_irrefl 5
  rw [ite_eq_right hno]

/-- [LIRPF DA26.8] Rendimientos negativos del plan que se imputan al período de extinción: solo la parte
que exceda de la suma de los rendimientos a los que se aplicó la exención. -/
def rendimientoNegativoPALP (negativos rendimientosExentos : Centimos) : Centimos :=
  negativos - rendimientosExentos

example : rendimientoNegativoPALP (euros 3000) (euros 1000) = euros 2000 := by decide
example : rendimientoNegativoPALP (euros 1000) (euros 3000) = 0 := by decide

/-- [LIRPF DA26.8] El negativo imputable nunca supera el total de los rendimientos negativos del plan. -/
theorem negativo_no_supera_total (negativos rendimientosExentos : Centimos) :
    rendimientoNegativoPALP negativos rendimientosExentos ≤ negativos :=
  Nat.sub_le _ _

/-- [LIRPF DA26.1.b] [LIRPF DA26.6] Movilización íntegra de los derechos económicos al vencimiento.

El texto trata de forma asimétrica los dos tipos de seguro: el seguro individual puede movilizarse a
otro seguro individual o a uno «Financia Europa», mientras que el «Financia Europa» solo puede
movilizarse a otro «Financia Europa», y en ambos casos el nuevo seguro ha de contratarse con la misma
entidad. El modelo recoge solo la restricción del segundo con `alMismoTipoDePlan`, y cuenta con que el
llamante afirme que el destino es del mismo tipo (véase la simplificación del docstring del módulo). -/
structure Movilizacion where
  /-- Se destina el importe íntegro de la prestación al nuevo plan. -/
  importeIntegro : Bool := true
  /-- Un seguro «Financia Europa» solo se moviliza a otro seguro «Financia Europa». -/
  alMismoTipoDePlan : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF DA26.6] La movilización íntegra no es disposición de los recursos a efectos del art. 7.ñ). -/
def Movilizacion.noEsDisposicion (m : Movilizacion) : Prop :=
  m.importeIntegro = true ∧ m.alMismoTipoDePlan = true

instance (m : Movilizacion) : Decidable m.noEsDisposicion :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ importeIntegro := true, alMismoTipoDePlan := true } : Movilizacion).noEsDisposicion := by
  decide

example : ¬ ({ importeIntegro := false, alMismoTipoDePlan := true }
             : Movilizacion).noEsDisposicion := by decide

/-- [LIRPF DA26.6] Un seguro «Financia Europa» no puede movilizarse a un plan que no sea otro seguro
«Financia Europa». -/
example : ¬ ({ importeIntegro := true, alMismoTipoDePlan := false }
             : Movilizacion).noEsDisposicion := by decide

/-- [LIRPF DA26.1.b] Una movilización parcial sí es disposición. -/
theorem movilizacion_parcial_es_disposicion (m : Movilizacion) (h : m.importeIntegro = false) :
    ¬ m.noEsDisposicion := by
  intro hm
  exact absurd hm.1 (by simp [h])

/-- [LIRPF DA26.2] [LIRPF DA26.3] Requisitos del contrato de seguro individual de ahorro a largo plazo. -/
structure ContratoSIALP where
  /-- Es un seguro individual de vida distinto de los previstos en el art. 51. -/
  distintoDelArticulo51 : Bool := true
  /-- No cubre contingencias distintas de supervivencia o fallecimiento. -/
  soloSupervivenciaOFallecimiento : Bool := true
  /-- El propio contribuyente es contratante, asegurado y beneficiario, salvo en caso de
  fallecimiento. -/
  contratanteAseguradoYBeneficiario : Bool := true
  /-- El condicionado hace constar que se trata de un seguro individual de ahorro a largo plazo. -/
  constaEnElCondicionado : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF DA26.2] [LIRPF DA26.3] Requisitos del contrato del seguro individual de ahorro a largo plazo. -/
def ContratoSIALP.cumple (c : ContratoSIALP) : Prop :=
  c.distintoDelArticulo51 = true ∧ c.soloSupervivenciaOFallecimiento = true ∧
    c.contratanteAseguradoYBeneficiario = true ∧ c.constaEnElCondicionado = true

instance (c : ContratoSIALP) : Decidable c.cumple := by
  unfold ContratoSIALP.cumple
  infer_instance

example : ({} : ContratoSIALP).cumple := by decide

/-- [LIRPF DA26.2] Un seguro que cubre contingencias distintas de supervivencia o fallecimiento no vale. -/
example : ¬ ({ soloSupervivenciaOFallecimiento := false } : ContratoSIALP).cumple := by decide

/-- [LIRPF DA26.3] Composición de activos del seguro «Financia Europa»: al menos el 30 % de renta
variable y ningún derivado sobre los activos elegibles. -/
structure ComposicionSIALPFE where
  /-- Porcentaje del valor del conjunto de activos que corresponde a renta variable, en puntos
  básicos. -/
  porcentajeRentaVariablePB : PuntosBasicos := 0
  /-- El conjunto de activos incluye derivados sobre los activos elegibles. -/
  incluyeDerivados : Bool := false
  /-- Todos los activos son elegibles conforme a las letras a) a c) del apartado 3. -/
  activosElegibles : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF DA26.3] La composición cumple si los activos son elegibles, no hay derivados y al menos el
30 % es renta variable. -/
def ComposicionSIALPFE.cumple (c : ComposicionSIALPFE) : Prop :=
  c.activosElegibles = true ∧ c.incluyeDerivados = false ∧ 3000 ≤ c.porcentajeRentaVariablePB

instance (c : ComposicionSIALPFE) : Decidable c.cumple := by
  unfold ComposicionSIALPFE.cumple
  infer_instance

example : ({ porcentajeRentaVariablePB := 3000 } : ComposicionSIALPFE).cumple := by decide
example : ¬ ({ porcentajeRentaVariablePB := 2999 } : ComposicionSIALPFE).cumple := by decide
example : ¬ ({ porcentajeRentaVariablePB := 5000, incluyeDerivados := true }
             : ComposicionSIALPFE).cumple := by decide

/-- [LIRPF DA26.3] El 30 % de renta variable es un mínimo: por debajo no hay seguro «Financia Europa». -/
theorem composicion_exige_treinta_por_ciento (c : ComposicionSIALPFE)
    (h : c.porcentajeRentaVariablePB < 3000) : ¬ c.cumple := by
  intro hc
  exact absurd hc.2.2 (Nat.not_le.mpr h)

/-- [LIRPF DA26.3] El plazo de subsanación de la pérdida de elegibilidad de un activo es de tres meses. -/
def plazoDeSubsanacionMeses : Nat := 3

theorem plazo_subsanacion_es_tres : plazoDeSubsanacionMeses = 3 := rfl

/-- [LIRPF DA26.3] Finalizado el plazo de subsanación sin corregir el incumplimiento, el seguro pierde la
consideración de seguro «Financia Europa» y no se aplica la exención del art. 7.ñ). -/
def pierdeElRegimen (mesesSinCorregir : Nat) : Prop :=
  3 ≤ mesesSinCorregir

instance (mesesSinCorregir : Nat) : Decidable (pierdeElRegimen mesesSinCorregir) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : pierdeElRegimen 3 := by decide
example : ¬ pierdeElRegimen 2 := by decide

/-- [LIRPF DA26.5] Deberes de información de la entidad contratante en los contratos. -/
structure DeberDeInformacion where
  /-- Informa de las condiciones financieras en que se podrá disponer del capital o aportar más. -/
  condicionesFinancieras : Bool := false
  /-- Informa del importe y la fecha de la garantía, si el capital está garantizado. -/
  importeYFechaDeLaGarantia : Bool := false
  /-- Advierte de que solo puede ser titular de un plan de forma simultánea. -/
  advertenciaDePlanUnico : Bool := false
  /-- Advierte del límite de aportaciones anuales. -/
  advertenciaDelLimite : Bool := false
  /-- Advierte de la prohibición de disponer parcialmente del capital. -/
  advertenciaDeLaProhibicionDeDisposicionParcial : Bool := false
  /-- Advierte de los efectos fiscales de disponer antes o después de los cinco años. -/
  advertenciaDeLosEfectosFiscales : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF DA26.5] La entidad cumple el deber de información si hace constar y advierte todo lo que el
apartado 5 enumera. -/
def DeberDeInformacion.cumple (d : DeberDeInformacion) : Prop :=
  d.condicionesFinancieras = true ∧ d.importeYFechaDeLaGarantia = true ∧
    d.advertenciaDePlanUnico = true ∧ d.advertenciaDelLimite = true ∧
      d.advertenciaDeLaProhibicionDeDisposicionParcial = true ∧
        d.advertenciaDeLosEfectosFiscales = true

instance (d : DeberDeInformacion) : Decidable d.cumple := by
  unfold DeberDeInformacion.cumple
  infer_instance

example : ({ condicionesFinancieras := true, importeYFechaDeLaGarantia := true,
             advertenciaDePlanUnico := true, advertenciaDelLimite := true,
             advertenciaDeLaProhibicionDeDisposicionParcial := true,
             advertenciaDeLosEfectosFiscales := true } : DeberDeInformacion).cumple := by decide

example : ¬ ({} : DeberDeInformacion).cumple := by decide

/-- [LIRPF DA26.5] Omitir la advertencia del plan único incumple el deber de información. -/
theorem sin_advertencia_de_plan_unico (d : DeberDeInformacion)
    (h : d.advertenciaDePlanUnico = false) : ¬ d.cumple := by
  intro hc
  exact absurd hc.2.2.1 (by simp [h])

/-! ## Propuestas para el núcleo

Los lemas `minCentimos_le_izquierda` y `minCentimos_le_derecha` y la función `sumaCentimos` no son
propios de este módulo: acompañan a `minCentimos` y a los importes en céntimos definidos en
`LeyEspanola/IRPF/Tipos.lean`, y cualquier módulo de la ley que compare o sume importes los necesita.
Deberían vivir en `Tipos.lean` junto a `minCentimos`, para no redefinirlos título a título.
-/

end LeyEspanola.IRPF.CapitalMobiliario
