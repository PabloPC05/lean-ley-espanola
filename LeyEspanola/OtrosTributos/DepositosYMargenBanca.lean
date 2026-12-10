import LeyEspanola.OtrosTributos.Tipos

/-!
# Depósitos, margen de intereses y comisiones de la banca y líquidos para cigarrillos electrónicos

Formaliza tres figuras del sistema tributario estatal que comparten sujeto financiero o ámbito
aduanero:

* el **Impuesto sobre los Depósitos en las Entidades de Crédito** ([IDEC]), creado por el art. 19 de
  la Ley 16/2012, de 27 de diciembre (`fuentes/es/BOE-A-2012-15650.md`);
* el **Impuesto sobre el margen de intereses y comisiones de determinadas entidades financieras**
  ([IMIC]), creado por la disposición final novena de la Ley 7/2024, de 20 de diciembre
  (`fuentes/es/BOE-A-2024-26694.md`);
* el **Impuesto sobre los Líquidos para Cigarrillos Electrónicos y otros Productos relacionados con
  el Tabaco** ([ILCE]), que la disposición final segunda de la misma Ley 7/2024 incorpora como
  capítulo IX del título I de la Ley 38/1992, de Impuestos Especiales, con sus disposiciones
  transitorias novena a undécima.

El módulo `LeyEspanola.OtrosTributos.ImpuestoComplementario` formaliza el primero de los impuestos de
la Ley 7/2024 y deja fuera, expresamente, estos dos; aquí se formalizan ellos.

## Qué se formaliza

IDEC (Ley 16/2012, art. 19):

* la naturaleza directa y el objeto ([IDEC 19.Uno]) y el ámbito territorial con la salvaguarda foral
  y de los tratados ([IDEC 19.Dos]);
* el **hecho imponible**: fondos de terceros con obligación de restitución, salvo los de sucursales
  fuera de España ([IDEC 19.Tres]);
* las **exenciones** del apartado cuatro: Banco de España y autoridades de regulación monetaria,
  Banco Europeo de Inversiones, Banco Central Europeo e Instituto de Crédito Oficial
  ([IDEC 19.Cuatro]);
* el **periodo impositivo** (año natural, con el periodo del primer año de actividad y la conclusión
  anticipada por extinción o cese en territorio español) y el devengo el último día ([IDEC 19.Cinco]);
* los **contribuyentes** ([IDEC 19.Seis]);
* la **base imponible**: promedio aritmético de los saldos finales de cada mes del año natural
  minorados en los ajustes por valoración, y la imputación al adquirente de los depósitos transmitidos
  con efectos contables a 1 de enero ([IDEC 19.Siete]);
* el **tipo del 0,03 por ciento** y la cuota diferencial ([IDEC 19.Ocho]);
* la autoliquidación de julio del año siguiente ([IDEC 19.Nueve]) y el **pago a cuenta del 50 por
  ciento** con su regla propia de 2014 ([IDEC 19.Diez]);
* la habilitación a la Ley de Presupuestos Generales del Estado ([IDEC 19.Once]);
* la remisión sancionadora a la LGT ([IDEC 19.Doce]);
* la compensación del art. 6.2 de la LOFCA, limitada a las leyes autonómicas anteriores al 1 de
  diciembre de 2012 y minorada desde 2014 en la recaudación distribuida ([IDEC 19.Trece]);
* el **reparto de la recaudación** por sede y sucursales y el de los fondos de comercialización no
  presencial ([IDEC 19.Catorce]) y la entrada en vigor ([IDEC 19.Quince]).

IMIC (Ley 7/2024, disposición final novena):

* naturaleza, ámbito y salvaguarda de tratados ([IMIC DF9.Uno], [IMIC DF9.Dos], [IMIC DF9.Tres]);
* **hecho imponible**: margen positivo obtenido en territorio español ([IMIC DF9.Cuatro]);
* **contribuyentes**: entidades de crédito, establecimientos financieros de crédito y sucursales de
  entidades extranjeras, y qué regla de cómputo rige para cada uno ([IMIC DF9.Cinco],
  [IMIC DF9.Cuatro]);
* periodo impositivo y sus causas de conclusión, y devengo ([IMIC DF9.Seis], [IMIC DF9.Siete]);
* **base imponible** (saldo positivo; cero si negativo) y estimación directa e indirecta
  ([IMIC DF9.Ocho]);
* **base liquidable**: reducción de 100 millones de euros, prorrateada por los días del periodo cuando
  este dura menos de doce meses ([IMIC DF9.Nueve]);
* la **escala progresiva del 1 al 7 por ciento**, comprobada contra las cuotas íntegras que la propia
  tabla tabula ([IMIC DF9.Diez]);
* la **cuota líquida**: minoración del 25 por ciento de la cuota líquida del IS o del IRNR, con la
  regla del grupo fiscal, y la prohibición de cuota líquida negativa ([IMIC DF9.Once]);
* la **deducción extraordinaria** por rentabilidad sobre el activo total inferior al 0,7 por ciento
  ([IMIC DF9.Doce]);
* la no deducibilidad del impuesto ([IMIC DF9.Trece]);
* el **pago fraccionado del 40 por ciento** y la autoliquidación, con sus plazos y sus supuestos de
  no obligación ([IMIC DF9.Catorce], [IMIC DF9.Quince]);
* la **devolución** y sus seis meses, con el interés de demora ([IMIC DF9.Dieciséis]);
* la vigencia temporal y el primer pago fraccionado de 2025 ([IMIC DF9.Diecinueve],
  [IMIC DF9.Veinte]);
* el reparto de la recaudación por PIB regional y su destino a vivienda en 2027
  ([IMIC DF9.Veintiuno]).

ILCE (Ley 38/1992, capítulo IX del título I, arts. 64 a 64 decies):

* el **ámbito objetivo** y las definiciones de líquidos, cigarrillos electrónicos, bolsas de nicotina
  y otros productos de nicotina ([ILCE 64]);
* hecho imponible, no sujeción, devengo y contribuyentes ([ILCE 64 bis] a [ILCE 64 quinquies]);
* la **base imponible** en mililitros o gramos y su redondeo ([ILCE 64 sexies]);
* los **tipos: 0,15 euros por mililitro** para los líquidos sin nicotina o con 15 mg/ml o menos y
  **0,20 euros por mililitro** para los de más de 15 mg/ml, además de los 0,10 euros por gramo de las
  bolsas y de los demás productos de nicotina ([ILCE 64 septies]);
* las **exenciones** cuantitativas de viajeros y de envíos entre particulares y la objetiva de los
  productos destinados a los usos del apartado 1 del artículo 9 ([ILCE 64 octies]);
* las devoluciones y la presunción de entrega intracomunitaria ([ILCE 64 nonies]);
* las reglas de circulación intracomunitaria que no se aplican ([ILCE 64 decies]);
* la presunción de fines comerciales del art. 15.9 de la Ley 38/1992 con sus umbrales ([ILCE 15.9]);
* las disposiciones transitorias novena a undécima: declaración de existencias en 30 días,
  regularización de los productos almacenados y plazo del 1 al 20 de abril de 2025 ([ILCE DT9],
  [ILCE DT10], [ILCE DT11]);
* el **periodo de liquidación de un mes natural** y el plazo de autoliquidación de los veinte primeros
  días naturales del mes siguiente ([ILCE R44.3.a]);
* la habilitación a las Leyes de Presupuestos sobre el ámbito objetivo, las definiciones y los
  epígrafes ([ILCE DF2]).

Las citas distinguen la Ley 38/1992 ([ILCE]) del Reglamento de los Impuestos Especiales, aprobado por
el Real Decreto 1165/1995 ([ILCE R], `fuentes/es/BOE-A-1995-18266.md`), ambos en la redacción que les
dio la disposición final segunda de la Ley 7/2024; el periodo de liquidación y el plazo de
autoliquidación no están en la ley, sino en el Reglamento, que la misma disposición modificó.

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los tipos en puntos básicos (`PuntosBasicos`,
  100 % = 10000), como en el resto del directorio. Toda división trunca al céntimo inferior.
  Caso: con un ROA del 0,17 por ciento el porcentaje de deducción extraordinaria sale 7571,42 puntos
  básicos y el modelo aplica 7571, de modo que la deducción queda unas centésimas por debajo de la
  fórmula y nunca por encima.
  Fuente: `LeyEspanola/OtrosTributos/Tipos.lean` (`aplicarPuntosBasicos`).
* La base imponible del IDEC es el promedio de doce saldos mensuales, que casi nunca es entero: se
  trunca al céntimo. El texto no dice cómo redondear el cociente.
  Caso: tres meses de 1.000.000,01 euros dan 250.000,0025 euros de promedio, que el modelo lleva a
  250.000,00 euros y el texto deja sin resolver.
  Fuente: [IDEC 19.Siete], que ordena «promediar aritméticamente» sin regla de redondeo.
* El margen de intereses y comisiones y el resultado contable entran como datos: el modelo no
  reconstruye la cuenta de pérdidas y ganancias ni la normativa contable a la que remiten
  [IMIC DF9.Ocho.3] y [IMIC DF9.Doce.2].
  Caso: dos entidades con el mismo margen y distinto desglose de comisiones dan la misma base; el
  desglose lo fija la normativa contable, no el texto fiscal.
  Fuente: [IMIC DF9.Ocho.3] («normas previstas en el Código de Comercio, en las demás leyes relativas
  a dicha determinación y en las disposiciones que se dicten en desarrollo»).
* El indicador de rentabilidad sobre el activo total se lleva a puntos básicos truncando, y el gasto
  del propio impuesto se recibe ya excluido del resultado contable, como pide [IMIC DF9.Doce.2].
  Caso: un ROA de 0,6999 por ciento se trunca a 69 puntos básicos y da algo más de deducción que el
  0,6999 exacto; la diferencia es de una diezmilésima de la cuota líquida.
  Fuente: [IMIC DF9.Doce.2] y [IMIC DF9.Doce.3].
* Los plazos se modelan como «los primeros `dias` días naturales del `meses`-ésimo mes posterior», con
  aritmética de mes y año; no se modelan días inhábiles, ni el traslado al día siguiente, ni el mes de
  agosto, porque el texto no los menciona.
  Caso: el 20 de febrero de 2025 es el último día del pago fraccionado de un periodo cerrado el
  31 de diciembre de 2024; el 21 queda fuera.
  Fuente: [IMIC DF9.Catorce] («primeros 20 días naturales del segundo mes posterior»).
* La duración del periodo impositivo se recibe en meses y en días, como datos del supuesto: el modelo no
  la calcula a partir de las fechas de inicio y cierre.
  Caso: un periodo del 1 de febrero de 2023 al 31 de enero de 2024 son doce meses y 365 días, y su
  reducción del [IMIC DF9.Nueve] es entera; del 2 de febrero al 31 de enero son once meses y 29 días, y
  prorratea.
  Fuente: [IMIC DF9.Nueve], que prorratea solo «cuando el periodo impositivo del contribuyente sea
  inferior a 12 meses» y ordena hacerlo «en función de los días de duración del periodo impositivo».
* La escala del IMIC se recorre como la tabla, con cuatro tramos de límite superior y un resto sin
  límite; no se modelan tramos adicionales ni bonificaciones autonómicas, porque el texto no las
  prevé.
  Caso: 5.000 millones de base liquidable tributan la cuota acumulada de 225,75 millones y el resto
  al 7 por ciento.
  Fuente: [IMIC DF9.Diez].

## Interpretaciones

* La fórmula del porcentaje de deducción extraordinaria del [IMIC DF9.Doce.3] consta en el BOE como
  imagen y no en el texto de `fuentes/`; se adopta la que publica la AEAT en las instrucciones del
  modelo 781, que es también la proporción que describe el apartado primero: `1 − ROA / 0,7`, en
  porcentaje.
  Caso: con un ROA del 0,35 por ciento la deducción es el 50 por ciento de la cuota líquida; leyendo
  la fórmula como una diferencia en puntos porcentuales, sería el 0,35 por ciento.
  Fuente: AEAT, instrucciones del modelo 781, casilla [10]: «Porcentaje de deducción = (1 − casilla
  [09] / 0,7) × 100»
  (https://sede.agenciatributaria.gob.es/Sede/declaraciones-informativas-otros-impuestos-tasas/otros-impuestos/impuesto-sobre-margen-intereses-comisiones-financieras/instrucciones-modelo-781.html).
* La escala del [IMIC DF9.Diez] se aplica por tramos, a la parte de base liquidable comprendida en
  cada uno, y no de golpe al tipo marginal: la propia tabla da la cuota íntegra ya acumulada en cada
  punto de corte, y el modelo comprueba que sale la misma.
  Caso: con 1.500 millones de base liquidable la cuota es 33,75 millones; aplicando el 3,5 por ciento
  al total saldrían 52,5 millones.
  Fuente: [IMIC DF9.Diez], columnas «Base liquidable – Hasta», «Cuota íntegra» y «Resto base
  liquidable».
* El IDEC se modela como vigente y exigible: la STC 211/2015 anuló el art. 124 del Real Decreto-ley
  8/2014, pero el texto que rige es el que reiteró el art. 124.1 de la Ley 18/2014, tramitada como
  proyecto de ley, que el texto consolidado mantiene como redacción del artículo.
  Caso: una liquidación del IDEC de 2014 se apoya en la Ley 18/2014 y no en el decreto-ley anulado.
  Fuente: nota del texto consolidado a los apartados 5 y 7 a 10 del art. 19 («Téngase en cuenta que se
  declara la inconstitucionalidad y nulidad del art. 124 del Real Decreto-ley 8/2014 … por Sentencia
  del TC 211/2015, de 8 de octubre», BOE-A-2015-12296), y la nota de las mismas modificaciones
  atribuidas al art. 124.1 de la Ley 18/2014 (BOE-A-2014-10517).
* El ILCE se exige desde el 1 de enero de 2025: la disposición final segunda de la Ley 7/2024 modifica
  la Ley 38/1992 con esa fecha de efectos, salvo los apartados 7 del artículo 15 y 7 del artículo 53,
  que surten efectos desde la entrada en vigor de la ley. Las modificaciones del Real Decreto-ley
  9/2024, de 23 de diciembre, sobre esa disposición quedaron sin efecto por Resolución de 22 de enero
  de 2025, de modo que el texto consolidado y el modelo coinciden.
  Caso: los líquidos expedidos en enero de 2025 soportan ya el tipo de 0,15 euros por mililitro.
  Fuente: encabezamiento de la disposición final segunda de la Ley 7/2024 y nota del texto consolidado
  («Se deja sin efecto las modificaciones … por Resolución de 22 de enero de 2025», BOE-A-2025-1136).

## Dudas

* [IMIC DF9.Diecinueve] ordena aplicar el impuesto «en los tres primeros periodos impositivos
  consecutivos que se inicien desde el 1 de enero de 2024» y, además, en los que se inicien durante
  2027; no dice si un periodo inferior a doce meses, por conclusión anticipada, consume uno de los
  tres.
  Caso: una entidad que cierra un periodo de seis meses en 2024 y luego tres anuales: con la lectura
  del cómputo por periodos, el de 2027 ya no está sujeto; con la del cómputo por años, sí.
  Fuente: [IMIC DF9.Diecinueve] y [IMIC DF9.Seis.1], que permiten periodos inferiores a doce meses.

## Fricción

* [IDEC 19.Catorce] manda distribuir la recaudación entre las comunidades y [IDEC 19.Trece] manda
  minorar en esa misma recaudación las compensaciones del art. 6.2 de la LOFCA: el mismo importe se
  suma a unas comunidades y se resta de la compensación de otras, de modo que la regla del apartado
  trece solo se entiende leyendo el catorce.
  Caso: una comunidad con tributo propio anterior a 2012 recibe la recaudación del IDEC de las
  entidades con sede en su territorio y ve reducida en ese importe su compensación: el efecto neto
  para ella puede ser cero.
  Fuente: [IDEC 19.Trece], párrafo tercero, y [IDEC 19.Catorce].
* La [ILCE DT9] manda clasificar los productos almacenados «en función de los apartados
  correspondientes a los tipos impositivos regulados en el artículo 64 sexies», pero los tipos están
  en el artículo 64 septies: el 64 sexies es el de la base imponible. La remisión se lee como una
  errata y se refiere a los epígrafes del 64 septies, que es lo que el modelo usa.
  Caso: un almacén con 500 mililitros de líquido de 18 mg/ml consigna el epígrafe 2, que es el del
  artículo 64 septies, y no un apartado del 64 sexies, que no tiene epígrafes.
  Fuente: [ILCE DT9], [ILCE 64 sexies] y [ILCE 64 septies].

## No formalizado

- [IDEC 19.Siete], párrafo tercero, no formalizado: remite los parámetros de la base imponible a la
  Circular 4/2004 del Banco de España («o norma que la sustituya»), que no está en `fuentes/`.
- [IDEC 19.Diez], párrafo segundo, no formalizado en su literalidad: la regla del pago a cuenta de
  2014 se reduce a la base de 2013 y al mes de diciembre, que sí se formalizan; el resto es la misma
  operación del párrafo primero.
- [IMIC DF9.Dieciocho] no formalizado: las facultades de la Administración consisten en aplicar las
  normas del apartado ocho, que ya se formaliza allí; aquí solo se registra la remisión.
- [ILCE 64 ter] no formalizado en su contenido: remite en bloque a los supuestos del art. 6 de la Ley
  38/1992 («no sujeción en régimen suspensivo» y los demás que enumera), que no se formaliza en este
  módulo.
- [ILCE 64 octies.1.c] y [ILCE 64 octies.1.d] no formalizados en su contenido: dependen de las salidas
  en régimen suspensivo y de los análisis científicos, que son hechos que el modelo recibe como datos
  del supuesto de exención.
- [ILCE 64 octies.2] no formalizado: la exención de las tiendas libres de impuestos exige que el
  viajero se traslade por vía aérea o marítima fuera del ámbito territorial interno, y el módulo no
  tiene predicado de medio de transporte.
-/

namespace LeyEspanola.OtrosTributos.DepositosYMargenBanca

open LeyEspanola.OtrosTributos

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [IDEC 19.Siete] ¿El promedio de los saldos finales se calcula sobre los doce meses del año
  natural aunque el periodo impositivo sea más corto? `true` = sí, porque el precepto promedia el
  saldo «de cada uno de los meses del año natural … con independencia de la duración del periodo
  impositivo» (lectura adoptada); `false` = se promedia sobre los meses transcurridos.
  Caso: una entidad que empieza en octubre con 100 millones de saldo computable cada mes tiene una
  base de 25 millones con `true` y de 100 millones con `false`.
  Fuente: [IDEC 19.Siete], párrafo primero, y [IDEC 19.Cinco], que admite un periodo que empieza con
  la actividad. -/
  promedioSobreLosDoceMeses : Bool := true
  /-- [IDEC 19.Ocho] ¿Se devuelve el exceso del pago a cuenta sobre la cuota íntegra? `false` = no, que
  es la lectura adoptada: el art. 19 no regula devolución alguna, a diferencia del
  [IMIC DF9.Dieciséis]; `true` = sí, por simetría con el resto del sistema.
  Caso: una entidad con una base de 10.000 millones en 2013 y de 1.000 millones en 2014 paga a cuenta
  150 millones y debe 15: con `false` pierde 135 millones, con `true` se los devuelven.
  Fuente: [IDEC 19.Ocho], que solo define la cuota diferencial como resta, y [IDEC 19.Diez], que no
  menciona devolución, frente al apartado dieciséis del [IMIC DF9]. -/
  devolucionDelExcesoDePagoACuenta : Bool := false
  /-- [IMIC DF9.Nueve] El prorrateo de los cien millones, cuando el periodo dura menos de doce meses, ¿se
  hace sobre los días del año natural en que termina el periodo o sobre 365? `true` = sobre los días del
  año natural, de modo que en un año bisiesto el divisor es 366 (lectura adoptada); `false` = siempre 365.
  El criterio no decide si hay prorrateo —eso lo fija la duración en meses del periodo—, sino solo el
  denominador.
  Caso: un periodo de 183 días cerrado en 2024 reduce 50.000.000 euros con `true` y 50.136.986,30 con
  `false`.
  Fuente: [IMIC DF9.Nueve], que ordena prorratear «en función de los días de duración del periodo
  impositivo» sin fijar el denominador. -/
  prorrateoSobreDiasDelAnioNatural : Bool := true

/-! ## Vocabulario común: territorio, fechas, plazos, devengo y reparto -/

/-- Territorios con régimen tributario propio a los que se remiten las salvaguardas de los dos
impuestos. -/
inductive Territorio where
  /-- Territorio en el que rige la ley estatal sin régimen foral. -/
  | regimenComun
  /-- Territorios Históricos del País Vasco (Concierto Económico). -/
  | paisVasco
  /-- Comunidad Foral de Navarra (Convenio Económico). -/
  | navarra
  deriving Repr, DecidableEq

/-- [IDEC 19.Dos] [IMIC DF9.Dos] Los regímenes tributarios forales de concierto y convenio económico
en vigor. -/
def TieneRegimenForal : Territorio → Bool
  | .regimenComun => false
  | .paisVasco => true
  | .navarra => true

/-- [IDEC 19.Dos] El impuesto es exigible en todo el territorio español. -/
def territoriosDondeSeExige : List Territorio := [.regimenComun, .paisVasco, .navarra]

theorem se_exige_en_todo_el_territorio (t : Territorio) : t ∈ territoriosDondeSeExige := by
  cases t <;> decide

/-- [IDEC 19.Dos] Leer la cláusula foral como una exclusión del ámbito dejaría fuera a dos de los tres
territorios: dentro del ámbito hay dos territorios con régimen propio, de modo que la cláusula es una
salvaguarda y no una excepción territorial. -/
theorem la_clausula_foral_no_reduce_el_ambito :
    (territoriosDondeSeExige.filter TieneRegimenForal).length = 2 ∧
      territoriosDondeSeExige.length = 3 := by
  decide

example : TieneRegimenForal .navarra = true := by decide
example : TieneRegimenForal .regimenComun = false := by decide

/-- Normas a las que el texto remite una institución. -/
inductive Norma where
  /-- Los tratados y convenios internacionales del art. 96 de la Constitución. -/
  | constitucion96
  /-- La Ley 58/2003, General Tributaria, sin más precisiones. -/
  | lgt
  /-- La LGT «y demás normas de general aplicación». -/
  | lgtYDemasNormasDeGeneralAplicacion
  /-- Los artículos 124 a 127 de la LGT, procedimiento de devolución. -/
  | lgtArticulos124a127
  /-- Los artículos 26.6 y 31 de la LGT, interés de demora. -/
  | lgtInteresDeDemora
  /-- El art. 6.2 de la LO 8/1980, de financiación de las comunidades autónomas. -/
  | lofca62
  /-- El art. 86 de la Ley 47/2003, General Presupuestaria. -/
  | lgp86
  /-- Ninguna: el precepto no prevé la institución. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [IDEC 19.Dos] [IMIC DF9.Tres] Lo dispuesto se entiende sin perjuicio de los tratados y convenios
internacionales que hayan pasado a formar parte del ordenamiento interno. -/
def salvaguardaDeTratados : Norma := .constitucion96

/-- Momento del devengo. -/
inductive Devengo where
  /-- El último día del periodo impositivo. -/
  | ultimoDiaDelPeriodo
  /-- El día siguiente al de finalización del periodo impositivo. -/
  | diaSiguienteAlFinDelPeriodo
  deriving Repr, DecidableEq

/-- [IDEC 19.Doce] Las infracciones del IDEC se califican y sancionan con la LGT. -/
def normaSancionadoraIDEC : Norma := .lgt

/-- [IMIC DF9.Diecisiete] Las infracciones del IMIC se califican y sancionan con la LGT «y demás
normas de general aplicación». -/
def normaSancionadoraIMIC : Norma := .lgtYDemasNormasDeGeneralAplicacion

/-- Fecha (año, mes y día). -/
structure Fecha where
  /-- Año. -/
  anio : Nat
  /-- Mes, de 1 a 12. -/
  mes : Nat
  /-- Día del mes. -/
  dia : Nat
  deriving Repr, DecidableEq

/-- La fecha `a` es anterior a la `b`. -/
def Fecha.anteriorA (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia < b.dia)))

/-- El 1 de enero del año natural, que es la fecha a la que se refiere el Producto Interior Bruto
regional del [IMIC DF9.Veintiuno]. -/
def unoDeEnero (anio : Nat) : Fecha := { anio := anio, mes := 1, dia := 1 }

example : (unoDeEnero 2025).anteriorA { anio := 2025, mes := 1, dia := 2 } = true := by decide
example : ({ anio := 2024, mes := 12, dia := 31 } : Fecha).anteriorA (unoDeEnero 2025) = true := by
  decide
example : Fecha.anteriorA (unoDeEnero 2025) (unoDeEnero 2025) = false := by decide

/-- Mes de un año: el año y el mes, este de 1 a 12. -/
structure MesDelAnio where
  /-- Año. -/
  anio : Nat
  /-- Mes, de 1 a 12. -/
  mes : Nat
  deriving Repr, DecidableEq

namespace MesDelAnio

/-- El mes que resulta de avanzar `n` meses. -/
def desplazar (m : MesDelAnio) (n : Nat) : MesDelAnio :=
  { anio := (m.anio * 12 + (m.mes - 1) + n) / 12,
    mes := (m.anio * 12 + (m.mes - 1) + n) % 12 + 1 }

/-- El mes desplazado sigue siendo un mes del año. -/
theorem el_mes_es_valido (m : MesDelAnio) (n : Nat) :
    1 ≤ (m.desplazar n).mes ∧ (m.desplazar n).mes ≤ 12 := by
  simp only [desplazar]
  omega

/-- Desplazar meses suma meses: el índice «año por 12 más mes, menos uno» avanza exactamente `n`. -/
theorem conserva_el_indice (m : MesDelAnio) (n : Nat) :
    (m.desplazar n).anio * 12 + ((m.desplazar n).mes - 1) =
      m.anio * 12 + (m.mes - 1) + n := by
  have hmod := Nat.mod_lt (m.anio * 12 + (m.mes - 1) + n) (by decide : 0 < 12)
  have hdiv := Nat.div_add_mod (m.anio * 12 + (m.mes - 1) + n) 12
  simp only [desplazar]
  omega

end MesDelAnio

/-- Plazo expresado como «los primeros `dias` días naturales del `meses`-ésimo mes posterior» al mes de
finalización del periodo impositivo. -/
structure Plazo where
  /-- Número de meses que se cuentan desde el mes de cierre. -/
  meses : Nat
  /-- Último día natural del plazo, contado desde el 1. -/
  dias : Nat
  deriving Repr, DecidableEq

/-- `fecha` cae dentro de los primeros `dias` días naturales del mes que resulta de contar `p.meses`
meses desde el mes de cierre. -/
def DentroDelPlazo (p : Plazo) (cierre : MesDelAnio) (fecha : Fecha) : Prop :=
  fecha.anio = (cierre.desplazar p.meses).anio ∧
    fecha.mes = (cierre.desplazar p.meses).mes ∧ 1 ≤ fecha.dia ∧ fecha.dia ≤ p.dias

instance (p : Plazo) (cierre : MesDelAnio) (fecha : Fecha) :
    Decidable (DentroDelPlazo p cierre fecha) := by
  unfold DentroDelPlazo
  infer_instance

example : DentroDelPlazo { meses := 2, dias := 20 } { anio := 2024, mes := 12 }
    { anio := 2025, mes := 2, dia := 20 } := by decide
example : ¬ DentroDelPlazo { meses := 2, dias := 20 } { anio := 2024, mes := 12 }
    { anio := 2025, mes := 2, dia := 21 } := by decide
example : ¬ DentroDelPlazo { meses := 2, dias := 20 } { anio := 2024, mes := 12 }
    { anio := 2025, mes := 3, dia := 1 } := by decide
example : ({ anio := 2024, mes := 12 } : MesDelAnio).desplazar 2 = { anio := 2025, mes := 2 } := by
  decide
example : ({ anio := 2024, mes := 1 } : MesDelAnio).desplazar 11 = { anio := 2024, mes := 12 } := by
  decide

/-- Reparto proporcional de un importe entre pesos: a cada peso le corresponde la parte que representa
sobre el total, truncada al céntimo. -/
def repartirProporcionalmente (importe : Centimos) (pesos : List Centimos) : List Centimos :=
  if pesos.sum = 0 then pesos.map (fun _ => 0)
  else pesos.map (fun x => importe * x / pesos.sum)

example : repartirProporcionalmente (euros 100) [euros 50, euros 30, euros 20] =
    [euros 50, euros 30, euros 20] := by decide
example : repartirProporcionalmente (euros 100) [euros 1, euros 1] = [euros 50, euros 50] := by
  decide
example : repartirProporcionalmente (euros 100) [] = [] := by decide

/-- Con una sola comunidad, todo el importe va a ella. -/
theorem un_solo_peso_se_lleva_todo (importe x : Centimos) (hx : 0 < x) :
    repartirProporcionalmente importe [x] = [importe] := by
  have hsum : ([x] : List Centimos).sum = x := by simp
  simp [repartirProporcionalmente, hsum, Nat.ne_of_gt hx, Nat.mul_div_cancel _ hx]

/-! ## IDEC: naturaleza, ámbito y hecho imponible (Ley 16/2012, art. 19) -/

/-- Naturaleza de un tributo. -/
inductive Naturaleza where
  /-- Grava una manifestación directa de la capacidad económica. -/
  | directa
  /-- Grava el consumo o el tráfico. -/
  | indirecta
  deriving Repr, DecidableEq

/-- [IDEC 19.Uno] El IDEC es un tributo de carácter directo que grava, en la forma y condiciones del
artículo, los depósitos constituidos en las entidades de crédito. -/
def naturalezaDelIDEC : Naturaleza := .directa

example : naturalezaDelIDEC = .directa := by decide
example : naturalezaDelIDEC ≠ .indirecta := by decide

/-- [IDEC 19.Tres] Fondos sobre los que se predica el hecho imponible. -/
structure Fondos where
  /-- Los fondos son de terceros. -/
  deTerceros : Bool
  /-- Comportan obligación de restitución. -/
  obligacionDeRestitucion : Bool
  /-- Se mantienen en una sucursal situada fuera del territorio español. -/
  enSucursalFueraDeEspana : Bool
  deriving Repr, DecidableEq

/-- [IDEC 19.Tres] Constituye el hecho imponible el mantenimiento de fondos de terceros, cualquiera
que sea su naturaleza jurídica, que comporten la obligación de restitución, a excepción de los fondos
mantenidos en sucursales fuera del territorio español. -/
def ConstituyeHechoImponibleIDEC (f : Fondos) : Prop :=
  f.deTerceros = true ∧ f.obligacionDeRestitucion = true ∧ f.enSucursalFueraDeEspana = false

instance (f : Fondos) : Decidable (ConstituyeHechoImponibleIDEC f) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : ConstituyeHechoImponibleIDEC
    { deTerceros := true, obligacionDeRestitucion := true, enSucursalFueraDeEspana := false } := by
  decide
example : ¬ ConstituyeHechoImponibleIDEC
    { deTerceros := true, obligacionDeRestitucion := true, enSucursalFueraDeEspana := true } := by
  decide
example : ¬ ConstituyeHechoImponibleIDEC
    { deTerceros := false, obligacionDeRestitucion := true, enSucursalFueraDeEspana := false } := by
  decide
example : ¬ ConstituyeHechoImponibleIDEC
    { deTerceros := true, obligacionDeRestitucion := false, enSucursalFueraDeEspana := false } := by
  decide

/-- [IDEC 19.Tres] Los fondos de una sucursal extranjera no realizan el hecho imponible. -/
theorem la_sucursal_extranjera_no_realiza_el_hecho (f : Fondos)
    (h : f.enSucursalFueraDeEspana = true) : ¬ ConstituyeHechoImponibleIDEC f := by
  unfold ConstituyeHechoImponibleIDEC
  simp [h]

/-- [IDEC 19.Tres] Un fondo sin obligación de restitución tampoco lo realiza, sea cual sea su
naturaleza jurídica y aunque sea de terceros. -/
theorem sin_restituccion_no_hay_sujecion (f : Fondos) (h : f.obligacionDeRestitucion = false) :
    ¬ ConstituyeHechoImponibleIDEC f := by
  unfold ConstituyeHechoImponibleIDEC
  simp [h]

/-! ## IDEC: exenciones y contribuyentes (art. 19.Cuatro y 19.Seis) -/

/-- [IDEC 19.Cuatro] Entidades a las que el artículo alcanza: las cuatro exentas y las dos clases de
contribuyentes del apartado seis. -/
inductive Entidad where
  /-- Banco de España y autoridades de regulación monetaria. -/
  | bancoDeEspana
  /-- Banco Europeo de Inversiones. -/
  | bancoEuropeoDeInversiones
  /-- Banco Central Europeo. -/
  | bancoCentralEuropeo
  /-- Instituto de Crédito Oficial. -/
  | institutoDeCreditoOficial
  /-- Entidad de crédito del art. 1 del RDL 1298/1986. -/
  | entidadDeCredito
  /-- Sucursal en España de una entidad de crédito extranjera. -/
  | sucursalDeEntidadExtranjera
  deriving Repr, DecidableEq

/-- [IDEC 19.Cuatro] Están exentos el Banco de España y las autoridades de regulación monetaria, el
Banco Europeo de Inversiones, el Banco Central Europeo y el Instituto de Crédito Oficial. -/
def EstaExenta : Entidad → Bool
  | .bancoDeEspana | .bancoEuropeoDeInversiones | .bancoCentralEuropeo | .institutoDeCreditoOficial =>
    true
  | .entidadDeCredito | .sucursalDeEntidadExtranjera => false

/-- [IDEC 19.Cuatro] Las exentas son exactamente el Banco de España, el BEI, el BCE y el ICO. -/
theorem las_exentas_son_cuatro (e : Entidad) :
    EstaExenta e = true ↔
      e ∈ [Entidad.bancoDeEspana, .bancoEuropeoDeInversiones, .bancoCentralEuropeo,
        .institutoDeCreditoOficial] := by
  cases e <;> decide

example : EstaExenta .institutoDeCreditoOficial = true := by decide
example : EstaExenta .sucursalDeEntidadExtranjera = false := by decide

/-- [IDEC 19.Seis] Sujetos a los que el apartado atribuye o niega la condición de contribuyente. -/
inductive Sujeto where
  /-- Entidad de crédito definida en el art. 1 del RDL 1298/1986. -/
  | entidadDeCredito
  /-- Sucursal en territorio español de una entidad de crédito extranjera. -/
  | sucursalEnEspanaDeEntidadExtranjera
  /-- Cualquier otro sujeto, que no es ni una ni otra. -/
  | otraEntidad
  deriving Repr, DecidableEq

/-- [IDEC 19.Seis] Son contribuyentes las entidades de crédito y las sucursales en territorio español
de entidades de crédito extranjeras. -/
def EsContribuyenteIDEC : Sujeto → Bool
  | .entidadDeCredito | .sucursalEnEspanaDeEntidadExtranjera => true
  | .otraEntidad => false

example : EsContribuyenteIDEC .entidadDeCredito = true := by decide
example : EsContribuyenteIDEC .sucursalEnEspanaDeEntidadExtranjera = true := by decide
example : EsContribuyenteIDEC .otraEntidad = false := by decide

/-- [IDEC 19.Seis] Quien no es entidad de crédito ni su sucursal no es contribuyente. -/
theorem quien_no_es_entidad_de_credito_no_es_contribuyente (s : Sujeto) (h : s = .otraEntidad) :
    EsContribuyenteIDEC s = false := by
  rw [h]
  decide

/-- [IDEC 19.Seis] La sucursal en España de una entidad extranjera sí es contribuyente, y no está
exenta: el apartado cuatro no la menciona. -/
theorem la_sucursal_extranjera_es_contribuyente :
    EsContribuyenteIDEC .sucursalEnEspanaDeEntidadExtranjera = true ∧
      EstaExenta .sucursalDeEntidadExtranjera = false := by
  decide

/-! ## IDEC: periodo impositivo, devengo y base imponible (art. 19.Cinco y 19.Siete) -/

/-- [IDEC 19.Cinco] Causas por las que el periodo impositivo concluye en todo caso, antes del fin del
año natural. -/
inductive CausaDeConclusionIDEC where
  /-- La entidad, o la sucursal, se extingue. -/
  | extincionDeLaEntidadOLaSucursal
  /-- La entidad o la sucursal cesa en su actividad en territorio español. -/
  | ceseDeLaActividadEnTerritorioEspanol
  deriving Repr, DecidableEq

/-- [IDEC 19.Cinco] Las dos causas hacen concluir el periodo en todo caso. -/
def concluyeElPeriodoIDEC : CausaDeConclusionIDEC → Bool
  | .extincionDeLaEntidadOLaSucursal | .ceseDeLaActividadEnTerritorioEspanol => true

/-- [IDEC 19.Cinco] Las causas de conclusión son exactamente las dos del párrafo tercero: la extinción
y el cese en la actividad en territorio español. -/
theorem las_causas_de_conclusion_del_idec_son_dos (c : CausaDeConclusionIDEC) :
    concluyeElPeriodoIDEC c = true ∧
      c ∈ [CausaDeConclusionIDEC.extincionDeLaEntidadOLaSucursal,
        .ceseDeLaActividadEnTerritorioEspanol] := by
  cases c <;> decide

example : concluyeElPeriodoIDEC .extincionDeLaEntidadOLaSucursal = true := by decide
example : concluyeElPeriodoIDEC .ceseDeLaActividadEnTerritorioEspanol = true := by decide

/-- [IDEC 19.Cinco] Día en que concluye el periodo si concurre una de las causas del párrafo tercero; sin
causa, el periodo no concluye antes del fin del año natural. -/
def diaDeConclusionPorCausa (causa : Option CausaDeConclusionIDEC) (diaDelAnio : Nat) : Option Nat :=
  match causa with
  | none => none
  | some _ => some diaDelAnio

/-- [IDEC 19.Cinco] Último día del periodo impositivo: el último del año natural o, si antes se extingue
la entidad o cesa la sucursal, el de la conclusión, que es el día del devengo. -/
def ultimoDiaDelPeriodoIDEC (diaDeConclusion : Option Nat) (diasDelAnio : Nat) : Nat :=
  match diaDeConclusion with
  | none => diasDelAnio
  | some dia => dia

/-- [IDEC 19.Cinco] Primer día del periodo impositivo: el 1 de enero o, el año del inicio de la
actividad, el día en que esta comienza. -/
def primerDiaDelPeriodoIDEC (inicioDeLaActividad : Option Nat) : Nat :=
  match inicioDeLaActividad with
  | none => 1
  | some dia => dia

/-- [IDEC 19.Cinco] Días del periodo impositivo: del primer día —el 1 de enero o el del comienzo de la
actividad— al último —el del fin del año natural o el de la extinción o el cese—, ambos incluidos. Los
días se expresan como día del año, de modo que el 30 de junio es el 181. -/
def diasDelPeriodoIDEC (inicioDeLaActividad diaDeConclusion : Option Nat) (diasDelAnio : Nat) : Nat :=
  ultimoDiaDelPeriodoIDEC diaDeConclusion diasDelAnio - (primerDiaDelPeriodoIDEC inicioDeLaActividad - 1)

example : diasDelPeriodoIDEC none none 365 = 365 := by decide
example : diasDelPeriodoIDEC (some 1) none 365 = 365 := by decide
example : diasDelPeriodoIDEC (some 92) none 365 = 274 := by decide
-- Una entidad que cesa el 30 de junio de un año de 365 días tiene un periodo de 181 días.
example : diasDelPeriodoIDEC none (some 181) 365 = 181 := by decide
example : diasDelPeriodoIDEC none (some 366) 366 = 366 := by decide
-- Del 1 de febrero al 30 de junio, ambos incluidos: 150 días.
example : diasDelPeriodoIDEC (some 32) (some 181) 365 = 150 := by decide
-- Las dos causas del párrafo tercero cierran el periodo el día del cese o de la extinción; sin causa, el
-- periodo llega al 31 de diciembre.
example : diasDelPeriodoIDEC none
    (diaDeConclusionPorCausa (some .ceseDeLaActividadEnTerritorioEspanol) 181) 365 = 181 := by decide
example : diasDelPeriodoIDEC none
    (diaDeConclusionPorCausa (some .extincionDeLaEntidadOLaSucursal) 181) 365 = 181 := by decide
example : diasDelPeriodoIDEC none (diaDeConclusionPorCausa none 181) 365 = 365 := by decide

/-- [IDEC 19.Cinco] El periodo impositivo es el año natural: empiece cuando empiece la actividad, nunca
excede del año. -/
theorem el_periodo_no_excede_el_anio (inicio : Option Nat) (diasDelAnio : Nat) :
    diasDelPeriodoIDEC inicio none diasDelAnio ≤ diasDelAnio := by
  unfold diasDelPeriodoIDEC ultimoDiaDelPeriodoIDEC
  exact Nat.sub_le _ _

/-- [IDEC 19.Cinco] La conclusión anticipada solo puede acortar el periodo: extinguirse o cesar antes del
31 de diciembre no lo alarga nunca. -/
theorem la_conclusion_no_alarga_el_periodo (inicio : Option Nat) (diasDelAnio dia : Nat)
    (h : dia ≤ diasDelAnio) :
    diasDelPeriodoIDEC inicio (some dia) diasDelAnio ≤ diasDelPeriodoIDEC inicio none diasDelAnio := by
  unfold diasDelPeriodoIDEC ultimoDiaDelPeriodoIDEC
  exact Nat.sub_le_sub_right h _

/-- [IDEC 19.Cinco] Un periodo que concluye por extinción o cese es más corto que el año: la conclusión
el 30 de junio deja 181 días frente a los 365 del año natural. -/
theorem la_conclusion_acorta_el_periodo :
    diasDelPeriodoIDEC none (some 181) 365 < diasDelPeriodoIDEC none none 365 := by
  decide

/-- [IDEC 19.Cinco] El impuesto se devenga el último día del periodo impositivo. -/
def devengoIDEC : Devengo := .ultimoDiaDelPeriodo

example : devengoIDEC = .ultimoDiaDelPeriodo := by decide

/-- [IDEC 19.Cinco] Con el cese el 30 de junio el devengo cae el 30 de junio y no el 31 de diciembre: el
último día del periodo es el del cese, porque el devengo no tiene regla propia para la conclusión. -/
theorem el_devengo_del_idec_sigue_al_cese :
    ultimoDiaDelPeriodoIDEC (some 181) 365 = 181 ∧
      ultimoDiaDelPeriodoIDEC (some 181) 365 ≠ ultimoDiaDelPeriodoIDEC none 365 := by
  decide

/-- [IDEC 19.Siete] Saldo final de un mes del año natural y los «ajustes por valoración» que lo
minoran. -/
structure SaldoMensual where
  /-- Saldo final de la partida «Depósitos de la clientela» del pasivo del balance reservado. -/
  saldoFinal : Centimos
  /-- Cuantía de los «Ajustes por valoración» de las partidas 4.1.5, 4.2.5, 4.3.2 y 4.4.5. -/
  ajustesPorValoracion : Centimos
  deriving Repr, DecidableEq

/-- [IDEC 19.Siete] Saldo computable de un mes: el saldo final minorado en los ajustes por valoración.
La resta trunca en cero, porque el texto no admite saldos negativos en la partida. -/
def saldoComputable (s : SaldoMensual) : Centimos := s.saldoFinal - s.ajustesPorValoracion

example : saldoComputable { saldoFinal := euros 1000, ajustesPorValoracion := euros 100 } =
    euros 900 := by decide
example : saldoComputable { saldoFinal := euros 100, ajustesPorValoracion := euros 300 } = 0 := by
  decide

/-- Meses sobre los que se promedia la base imponible. -/
def mesesDelPromedio (c : Criterios) (meses : List SaldoMensual) : Nat :=
  if c.promedioSobreLosDoceMeses then 12 else meses.length

/-- [IDEC 19.Siete] La base imponible es el importe resultante de promediar aritméticamente el saldo
final de cada uno de los meses del año natural, minorado en los ajustes por valoración. -/
def baseImponibleIDEC (c : Criterios := {}) (meses : List SaldoMensual) : Centimos :=
  if mesesDelPromedio c meses = 0 then 0
  else (meses.map saldoComputable).sum / mesesDelPromedio c meses

/-- Doce meses de cien millones de euros de saldo final, sin ajustes por valoración. -/
def doceMesesDeCienMillones : List SaldoMensual :=
  List.replicate 12 { saldoFinal := euros 100000000, ajustesPorValoracion := 0 }

/-- Tres meses de cien millones de euros: el periodo del primer año de actividad. -/
def tresMesesDeCienMillones : List SaldoMensual :=
  List.replicate 3 { saldoFinal := euros 100000000, ajustesPorValoracion := 0 }

example : baseImponibleIDEC {} doceMesesDeCienMillones = euros 100000000 := by decide
example : baseImponibleIDEC {} tresMesesDeCienMillones = euros 25000000 := by decide
example : baseImponibleIDEC { promedioSobreLosDoceMeses := false } tresMesesDeCienMillones =
    euros 100000000 := by decide
example : baseImponibleIDEC {} [] = 0 := by decide

/-- [IDEC 19.Siete] «Con independencia de la duración del periodo impositivo»: un periodo de tres meses
con el mismo saldo promedia sobre los doce meses del año, de modo que su base es la cuarta parte de la
que saldría promediando sobre los meses transcurridos. -/
theorem el_periodo_corto_promedia_sobre_el_anio :
    baseImponibleIDEC {} tresMesesDeCienMillones =
      baseImponibleIDEC { promedioSobreLosDoceMeses := false } tresMesesDeCienMillones / 4 := by
  decide

/-- [IDEC 19.Cinco] [IDEC 19.Siete] El periodo concluido el 30 de junio dura 181 días, pero la base
imponible no se promedia sobre los meses transcurridos: sigue dividiendo por los doce del año natural,
de modo que seis meses de 1.200.000 euros dan 600.000 y no 1.200.000. -/
theorem el_cese_a_mitad_de_anio_no_acorta_el_promedio :
    diasDelPeriodoIDEC none (some 181) 365 = 181 ∧
      baseImponibleIDEC {}
          (List.replicate 6 { saldoFinal := euros 1200000, ajustesPorValoracion := 0 }) =
        euros 600000 := by
  decide

/-- [IDEC 19.Siete] Los ajustes por valoración minoran la base: con los mismos saldos finales, más
ajustes dan menos base. -/
theorem mas_ajustes_menos_base (saldo ajuste1 ajuste2 : Centimos) (h : ajuste1 ≤ ajuste2) :
    saldoComputable { saldoFinal := saldo, ajustesPorValoracion := ajuste2 } ≤
      saldoComputable { saldoFinal := saldo, ajustesPorValoracion := ajuste1 } := by
  unfold saldoComputable
  exact Nat.sub_le_sub_left h saldo

/-- [IDEC 19.Siete] Parte de la operación de transmisión de los depósitos del párrafo cuarto. -/
inductive ParteDeLaTransmision where
  /-- La entidad o la sucursal que se extingue o cesa en la actividad y transmite los depósitos. -/
  | transmitente
  /-- El otro contribuyente que los adquiere. -/
  | adquirente
  deriving Repr, DecidableEq

/-- [IDEC 19.Siete] Supuesto del párrafo cuarto: una entidad o sucursal se extingue o cesa en la actividad
en territorio español antes del 31 de diciembre y transmite los depósitos sujetos al impuesto a otro
contribuyente. -/
structure TransmisionDeDepositos where
  /-- La entidad o la sucursal se extingue o cesa en la actividad antes del 31 de diciembre del año de la
  operación. -/
  concluyeAntesDelTreintaYUnoDeDiciembre : Bool
  /-- La transmisión de los depósitos se acordó con efectos contables a 1 de enero del año de la
  operación. -/
  efectosContablesAUnoDeEnero : Bool
  deriving Repr, DecidableEq

/-- [IDEC 19.Siete] Depósitos transmitidos que computa cada parte. Con efectos contables a 1 de enero, los
depósitos solo se computan por el adquirente: el transmitente los deja fuera de su base aunque los
mantuviera hasta su extinción o cese. Sin ese acuerdo contable, la regla del párrafo cuarto no se aplica y
cada uno
computa los depósitos que figuran en sus estados financieros. -/
def depositosTransmitidosComputables (t : TransmisionDeDepositos) (parte : ParteDeLaTransmision)
    (saldoTransmitido : Centimos) : Centimos :=
  if parte = .adquirente then saldoTransmitido
  else if t.concluyeAntesDelTreintaYUnoDeDiciembre && t.efectosContablesAUnoDeEnero then 0
  else saldoTransmitido

/-- Transmisión acordada con efectos contables a 1 de enero del año de la operación. -/
def transmisionConEfectosAUnoDeEnero : TransmisionDeDepositos :=
  { concluyeAntesDelTreintaYUnoDeDiciembre := true, efectosContablesAUnoDeEnero := true }

/-- Transmisión de una entidad que se extingue o cesa sin acuerdo de efectos contables a 1 de enero. -/
def transmisionSinEfectosContablesAUnoDeEnero : TransmisionDeDepositos :=
  { concluyeAntesDelTreintaYUnoDeDiciembre := true, efectosContablesAUnoDeEnero := false }

example : depositosTransmitidosComputables transmisionConEfectosAUnoDeEnero .adquirente
    (euros 1000) = euros 1000 := by decide
example : depositosTransmitidosComputables transmisionConEfectosAUnoDeEnero .transmitente
    (euros 1000) = 0 := by decide
example : depositosTransmitidosComputables transmisionSinEfectosContablesAUnoDeEnero .transmitente
    (euros 1000) = euros 1000 := by decide
example : depositosTransmitidosComputables
    { concluyeAntesDelTreintaYUnoDeDiciembre := false, efectosContablesAUnoDeEnero := true } .transmitente
    (euros 1000) = euros 1000 := by decide

/-- [IDEC 19.Siete] Con los efectos contables a 1 de enero los depósitos transmitidos solo los computa el
adquirente: el transmitente los deja a cero en su base y el adquirente los computa íntegros. -/
theorem con_efectos_contables_solo_los_computa_el_adquirente (t : TransmisionDeDepositos)
    (saldo : Centimos) (hconclusion : t.concluyeAntesDelTreintaYUnoDeDiciembre = true)
    (hefectos : t.efectosContablesAUnoDeEnero = true) :
    depositosTransmitidosComputables t .transmitente saldo = 0 ∧
      depositosTransmitidosComputables t .adquirente saldo = saldo := by
  unfold depositosTransmitidosComputables
  simp [hconclusion, hefectos]

/-- [IDEC 19.Siete] La regla del párrafo cuarto exige las dos condiciones: sin la extinción o el cese antes
del 31 de diciembre, el acuerdo con efectos contables a 1 de enero no desplaza los depósitos al adquirente
y el transmitente los sigue computando. -/
theorem sin_conclusion_no_hay_regla_del_uno_de_enero (t : TransmisionDeDepositos) (saldo : Centimos)
    (h : t.concluyeAntesDelTreintaYUnoDeDiciembre = false) :
    depositosTransmitidosComputables t .transmitente saldo = saldo := by
  unfold depositosTransmitidosComputables
  simp [h]

/-- [IDEC 19.Siete] Sin el acuerdo contable a 1 de enero tampoco se aplica: el transmitente computa los
depósitos que mantenía hasta el cese. -/
theorem sin_efectos_contables_el_transmitente_los_sigue_computando (t : TransmisionDeDepositos)
    (saldo : Centimos) (h : t.efectosContablesAUnoDeEnero = false) :
    depositosTransmitidosComputables t .transmitente saldo = saldo := by
  unfold depositosTransmitidosComputables
  simp [h]

/-- [IDEC 19.Siete] La regla evita el doble cómputo: con los efectos contables a 1 de enero los dos
contribuyentes computan entre ambos el saldo transmitido una sola vez. -/
theorem la_regla_evita_el_doble_computo (t : TransmisionDeDepositos) (saldo : Centimos)
    (hconclusion : t.concluyeAntesDelTreintaYUnoDeDiciembre = true)
    (hefectos : t.efectosContablesAUnoDeEnero = true) :
    depositosTransmitidosComputables t .transmitente saldo +
        depositosTransmitidosComputables t .adquirente saldo =
      saldo := by
  unfold depositosTransmitidosComputables
  simp [hconclusion, hefectos]

/-! ## IDEC: cuota, autoliquidación y pago a cuenta (art. 19.Ocho a 19.Once) -/

/-- [IDEC 19.Ocho] El tipo de gravamen es el 0,03 por ciento, es decir, 3 puntos básicos. -/
def tipoIDEC : PuntosBasicos := 3

/-- [IDEC 19.Ocho] La cuota íntegra es el resultado de aplicar a la base imponible el tipo de
gravamen. -/
def cuotaIntegraIDEC (baseImponible : Centimos) : Centimos :=
  aplicarPuntosBasicos baseImponible tipoIDEC

/-- [IDEC 19.Ocho] La cuota diferencial se obtiene deduciendo de la cuota íntegra el pago a cuenta
realizado. -/
def cuotaDiferencialIDEC (cuotaIntegra pagoACuenta : Centimos) : Centimos :=
  cuotaIntegra - pagoACuenta

example : cuotaIntegraIDEC (euros 1000000000) = euros 300000 := by decide
example : cuotaIntegraIDEC (euros 500000) = euros 150 := by decide
example : cuotaDiferencialIDEC (euros 300000) (euros 150000) = euros 150000 := by decide
example : cuotaDiferencialIDEC (euros 15000) (euros 150000) = 0 := by decide

/-- [IDEC 19.Ocho] La cuota diferencial no puede ser negativa: el texto no regula la devolución del
exceso del pago a cuenta. -/
theorem la_cuota_diferencial_no_es_negativa (cuotaIntegra pagoACuenta : Centimos) :
    cuotaDiferencialIDEC cuotaIntegra pagoACuenta ≤ cuotaIntegra :=
  Nat.sub_le _ _

/-- [IDEC 19.Ocho] El exceso del pago a cuenta sobre la cuota íntegra se devuelve solo con la lectura
que lo prevé: el texto no lo regula. -/
def devolucionDelExcesoIDEC (c : Criterios := {}) (cuotaIntegra pagoACuenta : Centimos) : Centimos :=
  if c.devolucionDelExcesoDePagoACuenta && cuotaIntegra < pagoACuenta then
    pagoACuenta - cuotaIntegra
  else 0

example : devolucionDelExcesoIDEC {} (euros 15000) (euros 150000) = 0 := by decide
example : devolucionDelExcesoIDEC { devolucionDelExcesoDePagoACuenta := true } (euros 15000)
    (euros 150000) = euros 135000 := by decide
example : devolucionDelExcesoIDEC { devolucionDelExcesoDePagoACuenta := true } (euros 150000)
    (euros 15000) = 0 := by decide

/-- [IDEC 19.Ocho] Con la lectura del texto no se devuelve exceso alguno: una base que cae de un año a
otro hace perder el pago a cuenta. -/
theorem sin_devolucion_el_exceso_se_pierde (cuotaIntegra pagoACuenta : Centimos) :
    devolucionDelExcesoIDEC {} cuotaIntegra pagoACuenta = 0 := by
  unfold devolucionDelExcesoIDEC
  simp

/-- [IDEC 19.Diez] El pago a cuenta es el 50 por ciento de la cuantía resultante de aplicar el tipo de
gravamen a la base imponible del periodo impositivo anterior. -/
def pagoACuentaIDEC (baseImponibleDelPeriodoAnterior : Centimos) : Centimos :=
  aplicarPuntosBasicos baseImponibleDelPeriodoAnterior tipoIDEC / 2

example : pagoACuentaIDEC (euros 1000000000) = euros 150000 := by decide
example : pagoACuentaIDEC (euros 10000000000) = euros 1500000 := by decide

/-- [IDEC 19.Diez] La base del pago a cuenta es la del periodo impositivo anterior, también en el pago
de 2014, que se calcula sobre los estados financieros de 2013. -/
def periodoDeLaBaseDelPagoACuenta (anio : Nat) : Nat := anio - 1

example : periodoDeLaBaseDelPagoACuenta 2014 = 2013 := by decide
example : periodoDeLaBaseDelPagoACuenta 2025 = 2024 := by decide

/-- [IDEC 19.Diez] El pago a cuenta se presenta en el mes de julio de cada ejercicio; el de 2014, en
diciembre. -/
def mesDelPagoACuentaIDEC (anio : Nat) : Nat := if anio = 2014 then 12 else 7

example : mesDelPagoACuentaIDEC 2013 = 7 := by decide
example : mesDelPagoACuentaIDEC 2014 = 12 := by decide
example : mesDelPagoACuentaIDEC 2015 = 7 := by decide

/-- [IDEC 19.Diez] El pago a cuenta de 2014 es el único que no se presenta en julio. -/
theorem el_pago_a_cuenta_de_2014_no_cae_en_julio (anio : Nat) :
    mesDelPagoACuentaIDEC anio ≠ 7 ↔ anio = 2014 := by
  unfold mesDelPagoACuentaIDEC
  by_cases h : anio = 2014
  · simp [h]
  · simp [h]

/-- [IDEC 19.Once] La Ley de Presupuestos Generales del Estado podrá modificar el tipo de gravamen. -/
def tipoIDECConLPGE (lpge : Option PuntosBasicos) : PuntosBasicos := lpge.getD tipoIDEC

/-- [IDEC 19.Once] La Ley de Presupuestos Generales del Estado podrá modificar el pago a cuenta. -/
def porcentajeDelPagoACuentaIDEC (lpge : Option PuntosBasicos) : PuntosBasicos := lpge.getD 5000

example : tipoIDECConLPGE none = tipoIDEC := by decide
example : tipoIDECConLPGE (some 5) = 5 := by decide
example : porcentajeDelPagoACuentaIDEC none = 5000 := by decide

/-- [IDEC 19.Once] Sin Ley de Presupuestos el tipo es el 0,03 por ciento; con ella, el que esta fije, de
modo que el tipo del apartado ocho es solo el de partida. -/
theorem la_lpge_puede_mover_el_tipo (t : PuntosBasicos) : tipoIDECConLPGE (some t) = t := rfl

/-- [IDEC 19.Nueve] Mes de presentación de la autoliquidación: julio. -/
def mesDeLaAutoliquidacionIDEC : Nat := 7

/-- [IDEC 19.Nueve] Año de presentación de la autoliquidación: el siguiente al del periodo
impositivo. -/
def anioDeLaAutoliquidacionIDEC (anioDelPeriodo : Nat) : Nat := anioDelPeriodo + 1

example : mesDeLaAutoliquidacionIDEC = 7 := by decide
example : anioDeLaAutoliquidacionIDEC 2013 = 2014 := by decide

/-- [IDEC 19.Nueve] La autoliquidación se presenta en el año siguiente al del periodo: nunca dentro de
él. -/
theorem la_autoliquidacion_no_cae_en_su_periodo (anio : Nat) :
    anioDeLaAutoliquidacionIDEC anio ≠ anio := by
  unfold anioDeLaAutoliquidacionIDEC
  omega

/-! ## IDEC: infracciones, LOFCA y reparto de la recaudación (art. 19.Doce a 19.Catorce) -/

/-- [IDEC 19.Doce] Las infracciones tributarias se califican y sancionan con la LGT. -/
def normaSancionadoraDelIDEC : Norma := normaSancionadoraIDEC

/-- [IDEC 19.Trece] La compensación del art. 6.2 de la LOFCA solo opera respecto de los tributos propios
de las comunidades autónomas establecidos en una ley aprobada antes del 1 de diciembre de 2012. -/
def LeyAutonomicaAnteriorAlUnoDeDiciembreDe2012 (f : Fecha) : Prop :=
  f.anteriorA { anio := 2012, mes := 12, dia := 1 } = true

instance (f : Fecha) : Decidable (LeyAutonomicaAnteriorAlUnoDeDiciembreDe2012 f) :=
  inferInstanceAs (Decidable (_ = true))

example : LeyAutonomicaAnteriorAlUnoDeDiciembreDe2012 { anio := 2012, mes := 11, dia := 30 } := by
  decide
example : ¬ LeyAutonomicaAnteriorAlUnoDeDiciembreDe2012 { anio := 2012, mes := 12, dia := 1 } := by
  decide
example : ¬ LeyAutonomicaAnteriorAlUnoDeDiciembreDe2012 { anio := 2013, mes := 1, dia := 1 } := by
  decide

/-- [IDEC 19.Trece] El mismo día 1 de diciembre de 2012 queda fuera de la compensación: la ley
autonómica ha de ser anterior, no coetánea. -/
theorem el_uno_de_diciembre_de_2012_queda_fuera :
    ¬ LeyAutonomicaAnteriorAlUnoDeDiciembreDe2012 { anio := 2012, mes := 12, dia := 1 } := by
  decide

/-- [IDEC 19.Trece] Desde los periodos que se inicien el 1 de enero de 2014, las compensaciones del
art. 6.2 de la LOFCA se minoran en el importe de la recaudación que se distribuya a la comunidad. -/
def compensacionLOFCA (anioDeInicio : Nat) (compensacion recaudacionDistribuida : Centimos) :
    Centimos :=
  if anioDeInicio ≥ 2014 then compensacion - recaudacionDistribuida else compensacion

example : compensacionLOFCA 2013 (euros 1000) (euros 100) = euros 1000 := by decide
example : compensacionLOFCA 2014 (euros 1000) (euros 100) = euros 900 := by decide
example : compensacionLOFCA 2014 (euros 100) (euros 1000) = 0 := by decide

/-- [IDEC 19.Trece] La minoración no puede aumentar la compensación: desde 2014 solo la reduce. -/
theorem la_compensacion_nunca_crece (anio : Nat) (compensacion recaudacion : Centimos) :
    compensacionLOFCA anio compensacion recaudacion ≤ compensacion := by
  unfold compensacionLOFCA
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

/-- [IDEC 19.Catorce] La recaudación se distribuye entre las comunidades en función de dónde radiquen la
sede central o las sucursales en que se mantienen los fondos gravados; la derivada de fondos mantenidos
por comercialización no presencial se reparte entre todas en proporción a lo distribuido conforme a la
regla anterior. -/
def repartoDeLaRecaudacionIDEC (recaudacionPorSede recaudacionNoPresencial : List Centimos) :
    List Centimos :=
  List.zipWith (· + ·) recaudacionPorSede
    (repartirProporcionalmente recaudacionNoPresencial.sum recaudacionPorSede)

example : repartoDeLaRecaudacionIDEC [euros 50, euros 30, euros 20] [0, 0, 0] =
    [euros 50, euros 30, euros 20] := by decide
example : repartoDeLaRecaudacionIDEC [euros 50, euros 30, euros 20] [euros 100, 0, 0] =
    [euros 100, euros 60, euros 40] := by decide
example : repartoDeLaRecaudacionIDEC [euros 50, euros 30, euros 20] [euros 20, euros 12, euros 8] =
    [euros 70, euros 42, euros 28] := by decide

/-- [IDEC 19.Catorce] El reparto no presencial es proporcional a lo distribuido por sede: la comunidad
que recibe la mitad recibe la mitad del fondo no presencial. -/
theorem el_reparto_no_presencial_es_proporcional :
    repartoDeLaRecaudacionIDEC [euros 100, euros 50] [euros 30, euros 15] =
      [euros 130, euros 65] := by
  decide

/-- [IDEC 19.Quince] El impuesto se exige con efectos para los periodos impositivos iniciados a partir
del 1 de enero de 2013. -/
def primerPeriodoDelIDEC : Nat := 2013

/-- [IDEC 19.Quince] El IDEC es exigible en un periodo que empiece en 2013 o después. -/
def ExigibleElIDEC (anioDeInicio : Nat) : Prop := primerPeriodoDelIDEC ≤ anioDeInicio

instance (anio : Nat) : Decidable (ExigibleElIDEC anio) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ExigibleElIDEC 2013 := by decide
example : ExigibleElIDEC 2026 := by decide
example : ¬ ExigibleElIDEC 2012 := by decide

/-- [IDEC 19.Quince] El impuesto no alcanza a ningún periodo anterior a 2013. -/
theorem ningun_periodo_anterior_a_2013 (anio : Nat) (h : anio ≤ 2012) : ¬ ExigibleElIDEC anio := by
  unfold ExigibleElIDEC primerPeriodoDelIDEC
  omega

/-! ## IMIC: naturaleza, hecho imponible y contribuyentes (DF 9ª, apartados Uno a Cinco) -/

/-- [IMIC DF9.Uno] El IMIC es un tributo de naturaleza directa que grava el margen de intereses y
comisiones obtenido en territorio español. -/
def naturalezaDelIMIC : Naturaleza := .directa

/-- [IDEC 19.Uno] [IMIC DF9.Uno] Los dos impuestos son directos, y ninguno es un impuesto sobre el
consumo. -/
theorem los_dos_impuestos_son_directos :
    naturalezaDelIDEC = Naturaleza.directa ∧ naturalezaDelIMIC = Naturaleza.directa := by
  decide

/-- [IMIC DF9.Cinco] Clases de sujeto a las que el apartado cinco atribuye o niega la condición de
contribuyente. -/
inductive ClaseDeContribuyente where
  /-- Entidad de crédito establecida en España, de las letras a), b) y c) del art. 1.2 de la Ley
  10/2014. -/
  | entidadDeCredito
  /-- Establecimiento financiero de crédito del art. 6 de la Ley 5/2015. -/
  | establecimientoFinancieroDeCredito
  /-- Sucursal establecida en territorio español de una entidad de crédito extranjera. -/
  | sucursalDeEntidadExtranjera
  /-- Cualquier otro sujeto, que no es contribuyente. -/
  | otroSujeto
  deriving Repr, DecidableEq

/-- [IMIC DF9.Cinco] Son contribuyentes las entidades de crédito establecidas en España, los
establecimientos financieros de crédito y las sucursales de entidades de crédito extranjeras. -/
def EsContribuyenteIMIC : ClaseDeContribuyente → Bool
  | .entidadDeCredito | .establecimientoFinancieroDeCredito | .sucursalDeEntidadExtranjera => true
  | .otroSujeto => false

/-- [IMIC DF9.Cinco] Los contribuyentes son exactamente las tres clases de las letras a), b) y c). -/
theorem los_contribuyentes_son_tres_clases (c : ClaseDeContribuyente) :
    EsContribuyenteIMIC c = true ↔
      c ∈ [ClaseDeContribuyente.entidadDeCredito, .establecimientoFinancieroDeCredito,
        .sucursalDeEntidadExtranjera] := by
  cases c <;> decide

example : EsContribuyenteIMIC .establecimientoFinancieroDeCredito = true := by decide
example : EsContribuyenteIMIC .sucursalDeEntidadExtranjera = true := by decide
example : EsContribuyenteIMIC .otroSujeto = false := by decide

/-- [IMIC DF9.Cuatro] Regla con la que se computa el margen de intereses y comisiones obtenido en
territorio español. -/
inductive ReglaDeComputo where
  /-- La totalidad de los ingresos y gastos por intereses y comisiones, excluidos los imputables a
  sucursales situadas en el extranjero. -/
  | totalidadExcluidasLasSucursalesExtranjeras
  /-- Los ingresos y gastos imputables conforme al art. 16 del texto refundido de la Ley del Impuesto
  sobre la Renta de no Residentes. -/
  | imputablesConformeAlArt16
  deriving Repr, DecidableEq

/-- [IMIC DF9.Cuatro] Los contribuyentes de las letras a) y b) computan la totalidad de sus ingresos y
gastos por intereses y comisiones, excluidos los de sus sucursales en el extranjero; los de la letra
c) computan los que les son imputables conforme al art. 16 de la ley de no residentes. -/
def reglaDeComputo (c : ClaseDeContribuyente) : ReglaDeComputo :=
  match c with
  | .entidadDeCredito | .establecimientoFinancieroDeCredito =>
    .totalidadExcluidasLasSucursalesExtranjeras
  | .sucursalDeEntidadExtranjera => .imputablesConformeAlArt16
  | .otroSujeto => .totalidadExcluidasLasSucursalesExtranjeras

/-- [IMIC DF9.Cuatro] Solo la sucursal de una entidad extranjera se computa por la regla del art. 16
de la ley de no residentes. -/
theorem solo_la_sucursal_usa_el_art16 (c : ClaseDeContribuyente) :
    reglaDeComputo c = .imputablesConformeAlArt16 ↔ c = .sucursalDeEntidadExtranjera := by
  cases c <;> decide

/-- [IMIC DF9.Cuatro] Margen computable según la clase de contribuyente: el total menos las sucursales
extranjeras, o el imputable conforme al art. 16 de la ley de no residentes. -/
def margenComputable (c : ClaseDeContribuyente) (margenTotal margenDeLasSucursalesExtranjeras
    margenImputableConformeAlArt16 : Centimos) : Centimos :=
  match reglaDeComputo c with
  | .totalidadExcluidasLasSucursalesExtranjeras => margenTotal - margenDeLasSucursalesExtranjeras
  | .imputablesConformeAlArt16 => margenImputableConformeAlArt16

example : margenComputable .entidadDeCredito (euros 1000) (euros 400) (euros 50) = euros 600 := by
  decide
example : margenComputable .sucursalDeEntidadExtranjera (euros 1000) (euros 400) (euros 50) =
    euros 50 := by decide
example : margenComputable .establecimientoFinancieroDeCredito (euros 100) (euros 400) 0 = 0 := by
  decide

/-- [IMIC DF9.Cuatro] Las sucursales extranjeras de una entidad española no entran en el margen: el
margen computable no crece con ellas. -/
theorem las_sucursales_extranjeras_no_suman_margen (c : ClaseDeContribuyente) (total sucursal :
    Centimos) : margenComputable c total sucursal 0 ≤ total := by
  cases c <;> simp [margenComputable, reglaDeComputo] <;> exact Nat.sub_le _ _

/-- [IMIC DF9.Cuatro] El hecho imponible es la obtención en territorio español de un margen positivo de
intereses y comisiones. -/
def ConstituyeHechoImponibleIMIC (margenObtenidoEnEspana : Centimos) : Prop :=
  0 < margenObtenidoEnEspana

instance (m : Centimos) : Decidable (ConstituyeHechoImponibleIMIC m) :=
  inferInstanceAs (Decidable (_ < _))

example : ConstituyeHechoImponibleIMIC (euros 1) := by decide
example : ¬ ConstituyeHechoImponibleIMIC 0 := by decide

/-- [IMIC DF9.Cuatro] Sin margen positivo no hay hecho imponible: el margen nulo no está sujeto. -/
theorem sin_margen_positivo_no_hay_hecho_imponible (m : Centimos) (h : m = 0) :
    ¬ ConstituyeHechoImponibleIMIC m := by
  unfold ConstituyeHechoImponibleIMIC
  simp [h]

/-! ## IMIC: periodo impositivo y devengo (DF 9ª, apartados Seis y Siete) -/

/-- [IMIC DF9.Seis.1] El periodo impositivo coincide con el ejercicio económico y no puede exceder de
doce meses. -/
def PeriodoConformeIMIC (mesesDelEjercicio : Nat) : Prop := mesesDelEjercicio ≤ 12

instance (m : Nat) : Decidable (PeriodoConformeIMIC m) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : PeriodoConformeIMIC 12 := by decide
example : ¬ PeriodoConformeIMIC 13 := by decide
example : PeriodoConformeIMIC 0 := by decide

/-- [IMIC DF9.Seis.1] Un ejercicio económico de más de doce meses no cabe en el periodo impositivo. -/
theorem un_ejercicio_de_mas_de_doce_meses_no_cabe (m : Nat) (h : 12 < m) :
    ¬ PeriodoConformeIMIC m := by
  unfold PeriodoConformeIMIC
  omega

/-- [IMIC DF9.Seis.2] Causas por las que concluye el periodo impositivo en todo caso. -/
inductive CausaDeConclusion where
  /-- La entidad se extingue. -/
  | extincionDeLaEntidad
  /-- La entidad deja de estar establecida en España. -/
  | perdidaDelEstablecimientoEnEspana
  /-- La entidad pierde su condición de contribuyente por transformación, cambio de estatuto o
  cualquier otra causa. -/
  | perdidaDeLaCondicionDeContribuyente
  /-- La sucursal cesa su actividad en territorio español o se transmite a un tercero. -/
  | ceseOTramsmisionDeLaSucursal
  deriving Repr, DecidableEq

/-- [IMIC DF9.Seis.2] Las cuatro causas hacen concluir el periodo en todo caso. -/
def concluyeElPeriodo : CausaDeConclusion → Bool
  | .extincionDeLaEntidad | .perdidaDelEstablecimientoEnEspana
  | .perdidaDeLaCondicionDeContribuyente | .ceseOTramsmisionDeLaSucursal => true

/-- [IMIC DF9.Seis.2] Las causas de conclusión son exactamente las cuatro del número 2. -/
theorem las_causas_de_conclusion_son_cuatro (c : CausaDeConclusion) :
    concluyeElPeriodo c = true ∧
      c ∈ [CausaDeConclusion.extincionDeLaEntidad, .perdidaDelEstablecimientoEnEspana,
        .perdidaDeLaCondicionDeContribuyente, .ceseOTramsmisionDeLaSucursal] := by
  cases c <;> decide

example : concluyeElPeriodo .perdidaDeLaCondicionDeContribuyente = true := by decide

/-- [IMIC DF9.Siete.2] El impuesto se devenga el último día del periodo cuando este concluye por las
causas del apartado seis, número 2. -/
def devengoIMICConConclusion : Devengo := .ultimoDiaDelPeriodo

/-- [IMIC DF9.Siete.1] El impuesto se devenga el día siguiente al de finalización del periodo cuando
este termina por su término ordinario. -/
def devengoIMICSinConclusion : Devengo := .diaSiguienteAlFinDelPeriodo

/-- [IMIC DF9.Siete] Devengo según haya concluido o no el periodo por las causas del apartado seis. -/
def devengoIMIC (concluye : Bool) : Devengo :=
  if concluye then .ultimoDiaDelPeriodo else .diaSiguienteAlFinDelPeriodo

example : devengoIMIC true = .ultimoDiaDelPeriodo := by decide
example : devengoIMIC false = .diaSiguienteAlFinDelPeriodo := by decide

/-- [IMIC DF9.Siete] Con el mismo fin de periodo, el IMIC y el IDEC no devengan el mismo día: el IMIC
lo hace al día siguiente y el IDEC el último día del periodo. -/
theorem el_imic_y_el_idec_no_devengan_el_mismo_dia : devengoIMIC false ≠ devengoIDEC := by decide

/-! ## IMIC: base imponible y base liquidable (DF 9ª, apartados Ocho y Nueve) -/

/-- [IMIC DF9.Ocho.1] La base imponible es el saldo positivo resultante de integrar y compensar el
margen de intereses y los ingresos y gastos por comisiones; si el saldo es negativo, la base es cero. -/
def baseImponibleIMIC (saldo : Int) : Centimos :=
  if 0 < saldo then saldo.toNat else 0

example : baseImponibleIMIC 1000 = 1000 := by decide
example : baseImponibleIMIC (-500) = 0 := by decide
example : baseImponibleIMIC 0 = 0 := by decide

/-- [IMIC DF9.Ocho.1] Un saldo no positivo no genera base imponible. -/
theorem el_saldo_negativo_no_genera_base (saldo : Int) (h : saldo ≤ 0) :
    baseImponibleIMIC saldo = 0 := by
  unfold baseImponibleIMIC
  split
  · exfalso
    omega
  · rfl

/-- [IMIC DF9.Ocho.2] Métodos de determinación de la base imponible. -/
inductive MetodoDeDeterminacion where
  /-- Estimación directa, a partir de las partidas de la cuenta de pérdidas y ganancias. -/
  | estimacionDirecta
  /-- Estimación indirecta, subsidiaria, conforme a la LGT. -/
  | estimacionIndirecta
  deriving Repr, DecidableEq

/-- [IMIC DF9.Ocho.2] La base se determina por estimación directa y, subsidiariamente, por la
indirecta. -/
def metodosDeDeterminacion : List MetodoDeDeterminacion :=
  [.estimacionDirecta, .estimacionIndirecta]

/-- [IMIC DF9.Ocho.2] La estimación indirecta es subsidiaria: solo entra cuando no cabe la directa. -/
def esSubsidiaria : MetodoDeDeterminacion → Bool
  | .estimacionDirecta => false
  | .estimacionIndirecta => true

theorem la_estimacion_indirecta_es_subsidiaria :
    esSubsidiaria .estimacionIndirecta = true ∧ esSubsidiaria .estimacionDirecta = false := by
  decide

/-- [IMIC DF9.Dieciocho] Para determinar la base imponible, la Administración aplica las normas del
apartado ocho, que son las de la LGT sobre estimación directa e indirecta. -/
def normasQueAplicaLaAdministracionIMIC : Norma := .lgt

/-- [IMIC DF9.Nueve] Reducción de la base imponible: cien millones de euros. -/
def reduccionDeLaBaseLiquidable : Centimos := euros 100000000

/-- [IMIC DF9.Nueve] Doce meses: la duración del periodo impositivo que el texto toma como referencia
para prorratear la reducción. -/
def mesesDelPeriodoAnual : Nat := 12

/-- [IMIC DF9.Nueve] El periodo impositivo es inferior a doce meses, que es el supuesto del prorrateo. La
duración se mide en meses y no en días: un periodo del 1 de febrero al 31 de enero del año siguiente dura
doce meses —365 días, o 366 si el año en que termina es bisiesto— y su reducción es entera. -/
def PeriodoInferiorADoceMeses (mesesDelPeriodo : Nat) : Prop :=
  mesesDelPeriodo < mesesDelPeriodoAnual

instance (meses : Nat) : Decidable (PeriodoInferiorADoceMeses meses) :=
  inferInstanceAs (Decidable (_ < _))

/-- [IMIC DF9.Nueve] Días sobre los que se prorratea la reducción: los del año natural, o siempre
365. -/
def diasDelProrrateo (c : Criterios) (diasDelAnio : Nat) : Nat :=
  if c.prorrateoSobreDiasDelAnioNatural then diasDelAnio else 365

/-- [IMIC DF9.Nueve] La reducción de cien millones se prorratea en función de los días de duración del
periodo solo cuando este es inferior a doce meses; si dura doce meses o más, la reducción es entera. -/
def reduccionProrrateada (c : Criterios := {}) (mesesDelPeriodo diasDelPeriodo diasDelAnio : Nat) :
    Centimos :=
  if PeriodoInferiorADoceMeses mesesDelPeriodo then
    reduccionDeLaBaseLiquidable * diasDelPeriodo / diasDelProrrateo c diasDelAnio
  else reduccionDeLaBaseLiquidable

/-- [IMIC DF9.Nueve] La base liquidable es el resultado de reducir la base imponible en el importe de
cien millones de euros, sin que en ningún caso pueda ser negativa: la resta se trunca en cero. -/
def baseLiquidableIMIC (c : Criterios := {}) (baseImponible : Centimos) (mesesDelPeriodo diasDelPeriodo
    diasDelAnio : Nat) : Centimos :=
  baseImponible - reduccionProrrateada c mesesDelPeriodo diasDelPeriodo diasDelAnio

example : baseLiquidableIMIC {} (euros 250000000) 12 365 365 = euros 150000000 := by decide
example : baseLiquidableIMIC {} (euros 250000000) 12 366 366 = euros 150000000 := by decide
-- El periodo del 1 de febrero de 2023 al 31 de enero de 2024 dura doce meses y 365 días, aunque cierre
-- en un año bisiesto: la reducción es la entera.
example : baseLiquidableIMIC {} (euros 250000000) 12 365 366 = euros 150000000 := by decide
example : baseLiquidableIMIC {} (euros 80000000) 12 365 365 = 0 := by decide
example : baseLiquidableIMIC {} (euros 250000000) 6 183 366 = euros 200000000 := by decide
example : baseLiquidableIMIC { prorrateoSobreDiasDelAnioNatural := false } (euros 250000000) 6 146 366 =
    euros 210000000 := by decide

/-- [IMIC DF9.Nueve] El denominador del prorrateo cambia la base: un periodo de seis meses cerrado en un
año bisiesto no reduce lo mismo repartiendo cien millones entre 366 días que entre 365. -/
theorem el_denominador_del_prorrateo_cambia_la_base :
    baseLiquidableIMIC {} (euros 250000000) 6 300 366 ≠
      baseLiquidableIMIC { prorrateoSobreDiasDelAnioNatural := false } (euros 250000000) 6 300 366 := by
  decide

/-- [IMIC DF9.Nueve] La reducción nunca supera los cien millones de euros: el prorrateo no regala
reducción. -/
theorem la_reduccion_no_supera_cien_millones (c : Criterios) (mesesDelPeriodo diasDelPeriodo
    diasDelAnio : Nat) (h : diasDelPeriodo ≤ diasDelProrrateo c diasDelAnio) :
    reduccionProrrateada c mesesDelPeriodo diasDelPeriodo diasDelAnio ≤
      reduccionDeLaBaseLiquidable := by
  unfold reduccionProrrateada
  split
  · have hmul : reduccionDeLaBaseLiquidable * diasDelPeriodo ≤
        diasDelProrrateo c diasDelAnio * reduccionDeLaBaseLiquidable := by
      rw [Nat.mul_comm (diasDelProrrateo c diasDelAnio)]
      exact Nat.mul_le_mul_left _ h
    exact Nat.div_le_of_le_mul hmul
  · exact Nat.le_refl _

/-- [IMIC DF9.Nueve] La base liquidable no supera la base imponible: la reducción solo resta. -/
theorem la_base_liquidable_no_supera_la_imponible (c : Criterios) (baseImponible mesesDelPeriodo
    diasDelPeriodo diasDelAnio : Nat) :
    baseLiquidableIMIC c baseImponible mesesDelPeriodo diasDelPeriodo diasDelAnio ≤ baseImponible :=
  Nat.sub_le _ _

/-- [IMIC DF9.Nueve] Con un año de 365 días el divisor del prorrateo es 365, se elija el criterio que
se elija. -/
theorem dias_del_prorrateo_de_un_anio (c : Criterios) : diasDelProrrateo c 365 = 365 := by
  unfold diasDelProrrateo
  split <;> rfl

/-- [IMIC DF9.Nueve] Un periodo de doce meses no prorratea, dure los días que dure: la reducción es la
entera aunque el año en que termina sea bisiesto. -/
theorem la_reduccion_del_periodo_completo (c : Criterios) (diasDelPeriodo diasDelAnio : Nat) :
    reduccionProrrateada c mesesDelPeriodoAnual diasDelPeriodo diasDelAnio =
      reduccionDeLaBaseLiquidable := by
  unfold reduccionProrrateada PeriodoInferiorADoceMeses
  simp

/-- [IMIC DF9.Nueve] El periodo de doce meses que no cierra el 31 de diciembre no tributa de más: con una
base imponible de 250.000.000 de euros, el periodo del 1 de febrero de 2023 al 31 de enero de 2024 —doce
meses y 365 días, cerrado en año bisiesto— deja la base liquidable en 150.000.000 de euros, no en
150.273.224,05. -/
theorem el_periodo_que_no_cierra_el_anio_no_prorratea :
    baseLiquidableIMIC {} (euros 250000000) 12 365 366 = euros 150000000 := by
  decide

/-- [IMIC DF9.Nueve] Con una base imponible de cien millones o menos la base liquidable es cero: el
umbral deja fuera a las entidades pequeñas. -/
theorem con_base_de_cien_millones_no_hay_base_liquidable (c : Criterios) (baseImponible : Centimos)
    (h : baseImponible ≤ reduccionDeLaBaseLiquidable) :
    baseLiquidableIMIC c baseImponible 12 365 365 = 0 := by
  show baseImponible - reduccionProrrateada c mesesDelPeriodoAnual 365 365 = 0
  rw [la_reduccion_del_periodo_completo]
  exact Nat.sub_eq_zero_of_le h

/-! ## IMIC: escala y cuota íntegra (DF 9ª, apartado Diez) -/

/-- Tramo de la escala del [IMIC DF9.Diez]. -/
structure Tramo where
  /-- Base liquidable acumulada hasta la que alcanza el tramo, en céntimos. -/
  hasta : Centimos
  /-- Tipo aplicable a la parte de base liquidable comprendida en el tramo, en puntos básicos. -/
  tipo : PuntosBasicos
  deriving Repr, DecidableEq

/-- [IMIC DF9.Diez] La escala de la tabla: el 1 por ciento hasta 750 millones, el 3,5 hasta 1.500, el
4,8 hasta 3.000 y el 6 hasta 5.000. -/
def escalaIMIC : List Tramo :=
  [{ hasta := euros 750000000, tipo := 100 },
   { hasta := euros 1500000000, tipo := 350 },
   { hasta := euros 3000000000, tipo := 480 },
   { hasta := euros 5000000000, tipo := 600 }]

/-- [IMIC DF9.Diez] El último tramo de la tabla no tiene límite: «en adelante», al 7 por ciento. -/
def tipoDelResto : PuntosBasicos := 700

/-- [IMIC DF9.Diez] Cuota íntegra que la propia tabla tabula en el punto de corte de 750 millones. -/
def cuotaTablaHasta750 : Centimos := euros 7500000

/-- Parte de la base liquidable comprendida entre dos límites del tramo, sin bajar de cero. -/
def parteDelTramo (base desde hasta : Centimos) : Centimos := min base hasta - desde

/-- [IMIC DF9.Diez] Cuota de la escala: cada tramo grava la parte de base liquidable comprendida en él
y el resto se grava al tipo del último tramo. -/
def cuotaEnLosTramos (base desde : Centimos) : List Tramo → Centimos
  | [] => aplicarPuntosBasicos (base - desde) tipoDelResto
  | t :: resto =>
    aplicarPuntosBasicos (parteDelTramo base desde t.hasta) t.tipo +
      cuotaEnLosTramos base t.hasta resto

/-- [IMIC DF9.Diez] Cuota íntegra: la escala aplicada a la base liquidable. -/
def cuotaIntegraIMIC (baseLiquidable : Centimos) : Centimos :=
  cuotaEnLosTramos baseLiquidable 0 escalaIMIC

example : cuotaIntegraIMIC 0 = 0 := by decide
example : cuotaIntegraIMIC (euros 100000000) = euros 1000000 := by decide
example : cuotaIntegraIMIC (euros 750000000) = euros 7500000 := by decide
example : cuotaIntegraIMIC (euros 1000000000) = euros 16250000 := by decide
example : cuotaIntegraIMIC (euros 6000000000) = euros 295750000 := by decide

/-- [IMIC DF9.Diez] La escala del texto reproduce las cuotas íntegras que la propia tabla tabula en
sus cuatro puntos de corte. -/
theorem la_escala_reproduce_la_tabla :
    cuotaIntegraIMIC (euros 750000000) = cuotaTablaHasta750 ∧
      cuotaIntegraIMIC (euros 1500000000) = euros 33750000 ∧
      cuotaIntegraIMIC (euros 3000000000) = euros 105750000 ∧
      cuotaIntegraIMIC (euros 5000000000) = euros 225750000 := by
  decide

/-- [IMIC DF9.Diez] La escala es progresiva por tramos: 1.500 millones de base liquidable no soportan
el 3,5 por ciento de todo, sino la cuota acumulada de la tabla. -/
theorem la_escala_no_grava_todo_al_tipo_marginal :
    cuotaIntegraIMIC (euros 1500000000) < aplicarPuntosBasicos (euros 1500000000) 350 := by
  decide

/-- [IMIC DF9.Diez] Los tramos no se solapan: la parte de base liquidable que grava cada uno es la que
va de su límite inferior a su límite superior. -/
theorem los_tramos_no_se_solapan :
    parteDelTramo (euros 2000000000) (euros 750000000) (euros 1500000000) = euros 750000000 ∧
      parteDelTramo (euros 2000000000) (euros 1500000000) (euros 3000000000) = euros 500000000 := by
  decide

/-! ## IMIC: cuota líquida y deducciones (DF 9ª, apartados Once a Trece) -/

/-- [IMIC DF9.Once.1] Cuota líquida del Impuesto sobre Sociedades imputable a un contribuyente que
tributa en consolidación fiscal: la parte de la cuota del grupo que represente su base imponible
individual sobre la base imponible del grupo, ambas previas a la compensación de bases negativas. -/
def cuotaLiquidaDelGrupoAtribuida (cuotaLiquidaDelGrupo baseImponibleIndividual baseImponibleDelGrupo :
    Centimos) : Centimos :=
  if baseImponibleDelGrupo = 0 then 0
  else cuotaLiquidaDelGrupo * baseImponibleIndividual / baseImponibleDelGrupo

example : cuotaLiquidaDelGrupoAtribuida (euros 4000000) (euros 1000000) (euros 4000000) =
    euros 1000000 := by decide
example : cuotaLiquidaDelGrupoAtribuida (euros 4000000) (euros 1000000) 0 = 0 := by decide

/-- [IMIC DF9.Once.1] La cuota líquida del impuesto se obtiene minorando la cuota íntegra en el 25 por
ciento de la cuota líquida del Impuesto sobre Sociedades o del IRNR del mismo periodo; si la base
imponible del contribuyente es negativa no cabe la deducción. -/
def cuotaLiquidaIMIC (cuotaIntegra cuotaLiquidaDelImpuestoSobreSociedades : Centimos)
    (baseImponibleNegativa : Bool) : Centimos :=
  if baseImponibleNegativa then cuotaIntegra
  else cuotaIntegra - aplicarPuntosBasicos cuotaLiquidaDelImpuestoSobreSociedades 2500

example : cuotaLiquidaIMIC (euros 10000000) (euros 4000000) false = euros 9000000 := by decide
example : cuotaLiquidaIMIC (euros 10000000) (euros 4000000) true = euros 10000000 := by decide
example : cuotaLiquidaIMIC (euros 1000000) (euros 40000000) false = 0 := by decide

/-- [IMIC DF9.Once.1] Con base imponible negativa no hay deducción del 25 por ciento: la cuota líquida
es la íntegra. -/
theorem con_base_negativa_no_cabe_la_deduccion (cuotaIntegra cuotaIS : Centimos) :
    cuotaLiquidaIMIC cuotaIntegra cuotaIS true = cuotaIntegra := by
  unfold cuotaLiquidaIMIC
  rfl

/-- [IMIC DF9.Once.2] La cuota líquida no puede ser negativa: la minoración se trunca en cero. -/
theorem la_cuota_liquida_no_supera_la_integra (cuotaIntegra cuotaIS : Centimos) (negativa : Bool) :
    cuotaLiquidaIMIC cuotaIntegra cuotaIS negativa ≤ cuotaIntegra := by
  unfold cuotaLiquidaIMIC
  split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

/-- [IMIC DF9.Trece] Deducibilidad del impuesto en los impuestos sobre la renta. -/
inductive Deducibilidad where
  /-- El tributo minora la base del impuesto sobre la renta. -/
  | deducible
  /-- El tributo no es deducible. -/
  | noDeducible
  deriving Repr, DecidableEq

/-- [IMIC DF9.Trece] El impuesto no es deducible en el Impuesto sobre Sociedades ni en el Impuesto
sobre la Renta de no Residentes. -/
def deducibilidadDelIMIC : Deducibilidad := .noDeducible

example : deducibilidadDelIMIC = .noDeducible := by decide

/-- [IMIC DF9.Trece] El IMIC no minora la base de los impuestos sobre la renta: su gasto no es
deducible, de modo que la cuota del impuesto se soporta íntegra. -/
theorem el_imic_no_minora_la_base_de_los_impuestos_sobre_la_renta :
    deducibilidadDelIMIC ≠ .deducible := by decide

/-- [IMIC DF9.Doce.1] Valor de referencia de la rentabilidad sobre el activo total: 0,7 por ciento, en
puntos básicos. -/
def valorDeReferenciaDelROA : PuntosBasicos := 70

/-- [IMIC DF9.Doce.2] Indicador de la rentabilidad sobre el activo total: el resultado contable del
periodo, sin incluir el gasto correspondiente a este impuesto, dividido por el activo total a la
finalización del periodo y multiplicado por cien, en puntos básicos. -/
def rentabilidadSobreElActivoTotal (resultadoContable activoTotal : Centimos) : PuntosBasicos :=
  if activoTotal = 0 then 0 else resultadoContable * 10000 / activoTotal

example : rentabilidadSobreElActivoTotal (euros 7000) (euros 1000000) = 70 := by decide
example : rentabilidadSobreElActivoTotal (euros 3500) (euros 1000000) = 35 := by decide
example : rentabilidadSobreElActivoTotal (euros 10000) (euros 1000000) = 100 := by decide

/-- [IMIC DF9.Doce] Un activo total nulo no da indicador: el modelo lo deja en cero, que es el valor
que no activa la deducción. -/
theorem sin_activo_no_hay_indicador (resultado : Centimos) :
    rentabilidadSobreElActivoTotal resultado 0 = 0 := by
  unfold rentabilidadSobreElActivoTotal
  rfl

/-- [IMIC DF9.Doce.3] Porcentaje que resulta de la fórmula del apartado 3, `1 − ROA / 0,7`, en puntos
básicos de la cuota líquida, sin el límite del indicador alto que pone el apartado 1. -/
def porcentajeDeDeduccionBruto (roa : PuntosBasicos) : PuntosBasicos :=
  (valorDeReferenciaDelROA - roa) * 10000 / valorDeReferenciaDelROA

/-- [IMIC DF9.Doce.1] Porcentaje de deducción extraordinaria: el que resulta de la fórmula, y cero
cuando el indicador alcanza el valor de referencia, porque entonces no hay deducción que practicar. -/
def porcentajeDeDeduccionExtraordinaria (roa : PuntosBasicos) : PuntosBasicos :=
  if roa ≥ valorDeReferenciaDelROA then 0 else porcentajeDeDeduccionBruto roa

example : porcentajeDeDeduccionExtraordinaria 70 = 0 := by decide
example : porcentajeDeDeduccionExtraordinaria 71 = 0 := by decide
example : porcentajeDeDeduccionExtraordinaria 35 = 5000 := by decide
example : porcentajeDeDeduccionExtraordinaria 0 = 10000 := by decide
example : porcentajeDeDeduccionExtraordinaria 17 = 7571 := by decide

/-- [IMIC DF9.Doce.4] Importe de la deducción extraordinaria: el porcentaje sobre la cuota líquida, sin
que pueda exceder del importe de la citada cuota. -/
def deduccionExtraordinaria (cuotaLiquida : Centimos) (roa : PuntosBasicos) : Centimos :=
  min cuotaLiquida (aplicarPuntosBasicos cuotaLiquida (porcentajeDeDeduccionExtraordinaria roa))

example : deduccionExtraordinaria (euros 1000000) 35 = euros 500000 := by decide
example : deduccionExtraordinaria (euros 1000000) 0 = euros 1000000 := by decide
example : deduccionExtraordinaria (euros 1000000) 70 = 0 := by decide
example : deduccionExtraordinaria (euros 1000000) 71 = 0 := by decide

/-- [IMIC DF9.Doce.4] La deducción no puede exceder del importe de la cuota líquida. -/
theorem la_deduccion_no_excede_la_cuota_liquida (cuotaLiquida : Centimos) (roa : PuntosBasicos) :
    deduccionExtraordinaria cuotaLiquida roa ≤ cuotaLiquida :=
  Nat.min_le_left _ _

/-- [IMIC DF9.Doce.1] Con una rentabilidad igual o superior al 0,7 por ciento no hay deducción
extraordinaria: el supuesto exige que el indicador sea inferior al valor de referencia. -/
theorem con_rentabilidad_del_cero_siete_no_hay_deduccion (cuotaLiquida : Centimos) {roa : PuntosBasicos}
    (h : valorDeReferenciaDelROA ≤ roa) : deduccionExtraordinaria cuotaLiquida roa = 0 := by
  simp [deduccionExtraordinaria, porcentajeDeDeduccionExtraordinaria, aplicarPuntosBasicos, h]

/-- [IMIC DF9.Doce.3] Cuanto menor es la rentabilidad, mayor es el porcentaje que sale de la fórmula:
el orden del indicador se invierte en la deducción. -/
theorem a_menor_rentabilidad_mayor_deduccion (roa1 roa2 : PuntosBasicos) (h : roa1 ≤ roa2) :
    porcentajeDeDeduccionBruto roa1 ≥ porcentajeDeDeduccionBruto roa2 := by
  unfold porcentajeDeDeduccionBruto
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 10000 (Nat.sub_le_sub_left h _))

/-! ## IMIC: pagos a cuenta, autoliquidación y devolución (DF 9ª, apartados Catorce a Dieciséis) -/

/-- [IMIC DF9.Catorce] El pago fraccionado se ingresa en los primeros 20 días naturales del segundo mes
posterior al de finalización del periodo impositivo. -/
def plazoDelPagoFraccionadoIMIC : Plazo := { meses := 2, dias := 20 }

/-- [IMIC DF9.Quince.1] La autoliquidación se presenta en los primeros 20 días naturales del noveno mes
posterior al de finalización del periodo impositivo. -/
def plazoDeLaAutoliquidacionIMIC : Plazo := { meses := 9, dias := 20 }

/-- [IMIC DF9.Veinte] El primer pago fraccionado, el de 2025, se ingresa en los primeros 20 días
naturales del sexto mes posterior al de finalización del periodo impositivo. -/
def plazoDelPrimerPagoFraccionadoIMIC : Plazo := { meses := 6, dias := 20 }

example : DentroDelPlazo plazoDelPagoFraccionadoIMIC { anio := 2024, mes := 12 }
    { anio := 2025, mes := 2, dia := 20 } := by decide
example : ¬ DentroDelPlazo plazoDelPagoFraccionadoIMIC { anio := 2024, mes := 12 }
    { anio := 2025, mes := 2, dia := 21 } := by decide
example : DentroDelPlazo plazoDeLaAutoliquidacionIMIC { anio := 2024, mes := 12 }
    { anio := 2025, mes := 9, dia := 1 } := by decide
example : ¬ DentroDelPlazo plazoDeLaAutoliquidacionIMIC { anio := 2024, mes := 12 }
    { anio := 2025, mes := 10, dia := 1 } := by decide
example : DentroDelPlazo plazoDelPrimerPagoFraccionadoIMIC { anio := 2024, mes := 12 }
    { anio := 2025, mes := 6, dia := 20 } := by decide
example : ¬ DentroDelPlazo plazoDelPrimerPagoFraccionadoIMIC { anio := 2024, mes := 12 }
    { anio := 2025, mes := 2, dia := 20 } := by decide

/-- [IMIC DF9.Catorce] [IMIC DF9.Quince.1] El plazo del pago fraccionado vence siempre antes que el de
la autoliquidación, sea cual sea el mes de cierre del periodo impositivo. -/
theorem el_pago_fraccionado_vence_antes (cierre : MesDelAnio) :
    (cierre.desplazar 2).anio * 12 + ((cierre.desplazar 2).mes - 1) <
      (cierre.desplazar 9).anio * 12 + ((cierre.desplazar 9).mes - 1) := by
  rw [MesDelAnio.conserva_el_indice, MesDelAnio.conserva_el_indice]
  omega

/-- [IMIC DF9.Veinte] El primer pago fraccionado se retrasa cuatro meses respecto del ordinario. -/
theorem el_primer_pago_fraccionado_se_retrasa :
    plazoDelPagoFraccionadoIMIC.meses < plazoDelPrimerPagoFraccionadoIMIC.meses := by decide

/-- [IMIC DF9.Catorce] El pago fraccionado es el 40 por ciento de la cuota líquida o, en su caso, de la
cuota líquida minorada en la deducción extraordinaria. -/
def pagoFraccionadoIMIC (cuotaLiquida deduccion : Centimos) : Centimos :=
  aplicarPuntosBasicos (cuotaLiquida - deduccion) 4000

example : pagoFraccionadoIMIC (euros 10000000) 0 = euros 4000000 := by decide
example : pagoFraccionadoIMIC (euros 10000000) (euros 5000000) = euros 2000000 := by decide

/-- [IMIC DF9.Catorce] No existe obligación de autoliquidar el pago fraccionado cuando la cuota líquida
no es positiva. -/
def ObligadoAlPagoFraccionado (cuotaLiquida : Centimos) : Prop := 0 < cuotaLiquida

instance (cuota : Centimos) : Decidable (ObligadoAlPagoFraccionado cuota) :=
  inferInstanceAs (Decidable (_ < _))

example : ObligadoAlPagoFraccionado (euros 1) := by decide
example : ¬ ObligadoAlPagoFraccionado 0 := by decide

/-- [IMIC DF9.Catorce] Con cuota líquida nula no hay pago fraccionado que presentar. -/
theorem sin_cuota_liquida_no_hay_pago_fraccionado (cuotaLiquida : Centimos) (h : cuotaLiquida = 0) :
    ¬ ObligadoAlPagoFraccionado cuotaLiquida := by
  unfold ObligadoAlPagoFraccionado
  simp [h]

/-- [IMIC DF9.Quince.2] No están obligados a presentar la autoliquidación los contribuyentes cuya base
liquidable no sea positiva. -/
def ObligadoALaAutoliquidacion (baseLiquidable : Centimos) : Prop := 0 < baseLiquidable

instance (base : Centimos) : Decidable (ObligadoALaAutoliquidacion base) :=
  inferInstanceAs (Decidable (_ < _))

example : ObligadoALaAutoliquidacion (euros 1) := by decide
example : ¬ ObligadoALaAutoliquidacion 0 := by decide

/-- [IMIC DF9.Quince.2] Una base liquidable nula exime de presentar la autoliquidación. -/
theorem sin_base_liquidable_no_hay_autoliquidacion (baseLiquidable : Centimos)
    (h : baseLiquidable = 0) : ¬ ObligadoALaAutoliquidacion baseLiquidable := by
  unfold ObligadoALaAutoliquidacion
  simp [h]

/-- [IMIC DF9.Dieciséis.1] Momento desde el que se cuentan los seis meses de la liquidación provisional. -/
inductive InicioDelPlazoDeLaDevolucion where
  /-- El término del plazo establecido para presentar la declaración. -/
  | finDelPlazoDeDeclaracion
  /-- La fecha de presentación, cuando la declaración se presentó fuera de plazo. -/
  | fechaDePresentacion
  deriving Repr, DecidableEq

/-- [IMIC DF9.Dieciséis.1] Meses del plazo para practicar la liquidación provisional. -/
def mesesDeLaLiquidacionProvisional : Nat := 6

/-- [IMIC DF9.Dieciséis.1] Una declaración presentada fuera de plazo cuenta los seis meses desde su
presentación. -/
def inicioDelPlazoDeLaDevolucion (presentadaFueraDePlazo : Bool) : InicioDelPlazoDeLaDevolucion :=
  if presentadaFueraDePlazo then .fechaDePresentacion else .finDelPlazoDeDeclaracion

example : inicioDelPlazoDeLaDevolucion true = .fechaDePresentacion := by decide
example : inicioDelPlazoDeLaDevolucion false = .finDelPlazoDeDeclaracion := by decide

/-- [IMIC DF9.Dieciséis.5] El procedimiento de devolución es el de los artículos 124 a 127 de la LGT. -/
def normaDelProcedimientoDeDevolucionIMIC : Norma := .lgtArticulos124a127

/-- [IMIC DF9.Dieciséis.4] Transcurrido el plazo sin que se haya ordenado el pago, la cantidad
pendiente devenga el interés de demora de los artículos 26.6 y 31 de la LGT. -/
def normaDelInteresDeDemoraIMIC : Norma := .lgtInteresDeDemora

/-- [IMIC DF9.Dieciséis] La presentación fuera de plazo retrasa el inicio de los seis meses: la
Administración gana el tiempo que el contribuyente tardó. -/
theorem la_presentacion_fuera_de_plazo_retrasa_el_plazo :
    inicioDelPlazoDeLaDevolucion true ≠ inicioDelPlazoDeLaDevolucion false := by decide

/-! ## IMIC: vigencia y reparto de la recaudación (DF 9ª, apartados Diecinueve a Veintiuno) -/

/-- [IMIC DF9.Diecinueve] El impuesto se aplica en los tres primeros periodos impositivos consecutivos
que se inicien desde el 1 de enero de 2024 y, además, en los que se inicien durante 2027. -/
def SujetoAlIMIC (ordenDelPeriodoDesde2024 anioDeInicio : Nat) : Prop :=
  ordenDelPeriodoDesde2024 ≤ 3 ∨ anioDeInicio = 2027

instance (orden anio : Nat) : Decidable (SujetoAlIMIC orden anio) := by
  unfold SujetoAlIMIC
  infer_instance

example : SujetoAlIMIC 1 2024 := by decide
example : SujetoAlIMIC 3 2026 := by decide
example : ¬ SujetoAlIMIC 4 2026 := by decide
example : SujetoAlIMIC 4 2027 := by decide
example : ¬ SujetoAlIMIC 4 2028 := by decide

/-- [IMIC DF9.Diecinueve] El cuarto período ya no está sujeto por la regla de los tres primeros, pero
sí si empieza durante 2027: la prórroga se cuenta por el año de inicio, no por el ordinal. -/
theorem el_cuarto_periodo_solo_esta_sujeto_si_empieza_en_2027 :
    SujetoAlIMIC 4 2027 ∧ ¬ SujetoAlIMIC 4 2026 ∧ ¬ SujetoAlIMIC 5 2028 := by
  decide

/-- [IMIC DF9.Diecinueve] Los tres primeros periodos están sujetos sea cual sea el año en que empiecen. -/
theorem los_tres_primeros_periodos_estan_sujetos (anio : Nat) : SujetoAlIMIC 3 anio := by
  unfold SujetoAlIMIC
  omega

/-- [IMIC DF9.Veintiuno] Destino de la recaudación del impuesto. -/
inductive DestinoDeLaRecaudacion where
  /-- Reparto entre las comunidades autónomas de régimen común según su Producto Interior Bruto
  regional. -/
  | porProductoInteriorBrutoRegional
  /-- Políticas de vivienda, con reparto en la Conferencia Sectorial conforme al art. 86 de la Ley
  47/2003, General Presupuestaria. -/
  | politicasDeVivienda
  deriving Repr, DecidableEq

/-- [IMIC DF9.Veintiuno] La recaudación de los periodos que se inicien durante 2027 se destina a
políticas de vivienda; la de los demás, al reparto por PIB regional. -/
def destinoDeLaRecaudacion (anioDeInicioDelPeriodo : Nat) : DestinoDeLaRecaudacion :=
  if anioDeInicioDelPeriodo = 2027 then .politicasDeVivienda else .porProductoInteriorBrutoRegional

example : destinoDeLaRecaudacion 2027 = .politicasDeVivienda := by decide
example : destinoDeLaRecaudacion 2024 = .porProductoInteriorBrutoRegional := by decide

/-- [IMIC DF9.Veintiuno] El PIB regional se toma a fecha de 1 de enero del año natural en el que debe
autoliquidarse el impuesto, que el modelo hace coincidir con el año de la autoliquidación. -/
def anioDeReferenciaDelPIB (anioDeAutoliquidacion : Nat) : Nat := anioDeAutoliquidacion

/-- [IMIC DF9.Veintiuno] La recaudación se pone a disposición de las comunidades en el ejercicio
siguiente al de su recaudación. -/
def anioDelLibramiento (anioDeLaRecaudacion : Nat) : Nat := anioDeLaRecaudacion + 1

/-- [IMIC DF9.Veintiuno] El PIB de referencia es el del 1 de enero del año en que se autoliquida, y el
libramiento, el del año siguiente al de la recaudación. -/
theorem el_pib_y_el_libramiento_no_caen_el_mismo_anio (anio : Nat) :
    anioDeReferenciaDelPIB anio ≠ anioDelLibramiento anio := by
  unfold anioDeReferenciaDelPIB anioDelLibramiento
  omega

/-- [IMIC DF9.Veintiuno] Reparto de la recaudación entre las comunidades de régimen común en función de
su Producto Interior Bruto regional. -/
def repartoPorPIB (recaudacion : Centimos) (pibRegional : List Centimos) : List Centimos :=
  repartirProporcionalmente recaudacion pibRegional

example : repartoPorPIB (euros 1000) [euros 3, euros 1] = [euros 750, euros 250] := by decide
example : repartoPorPIB (euros 1000) [euros 1, euros 1, euros 2] =
    [euros 250, euros 250, euros 500] := by decide

/-! ## IMIC: infracciones (DF 9ª, apartado Diecisiete) -/

/-- [IMIC DF9.Diecisiete] Las infracciones del impuesto se califican y sancionan con la LGT y demás
normas de general aplicación. -/
def normaSancionadoraDelIMIC : Norma := normaSancionadoraIMIC

/-- [IDEC 19.Doce] [IMIC DF9.Diecisiete] Los dos impuestos remiten a la LGT, aunque el IMIC añade
«y demás normas de general aplicación». -/
theorem los_dos_impuestos_remiten_a_la_lgt :
    normaSancionadoraDelIDEC = .lgt ∧ normaSancionadoraDelIMIC = .lgtYDemasNormasDeGeneralAplicacion := by
  decide

/-! ## ILCE: ámbito objetivo y definiciones (Ley 38/1992, art. 64) -/

/-- [ILCE 64.1] Productos a los que alcanza el impuesto y productos que el propio precepto deja fuera. -/
inductive Producto where
  /-- Líquido para cigarrillos electrónicos. -/
  | liquidoParaCigarrillosElectronicos
  /-- Bolsa de nicotina. -/
  | bolsaDeNicotina
  /-- Otro producto de nicotina distinto de los anteriores. -/
  | otroProductoDeNicotina
  /-- Producto que tiene la consideración de medicamento. -/
  | medicamento
  /-- Labor del tabaco, comprendida en el Impuesto sobre las Labores del Tabaco. -/
  | laborDelTabaco
  deriving Repr, DecidableEq

/-- [ILCE 64.1] El ámbito objetivo lo forman los líquidos, las bolsas de nicotina y los demás productos
de nicotina, cuando no tengan la consideración de medicamentos y no estén comprendidos en el ámbito
objetivo del Impuesto sobre las Labores del Tabaco. -/
def EnElAmbitoObjetivo : Producto → Bool
  | .liquidoParaCigarrillosElectronicos | .bolsaDeNicotina | .otroProductoDeNicotina => true
  | .medicamento | .laborDelTabaco => false

/-- [ILCE 64.1] El ámbito objetivo son exactamente los tres productos de las letras del apartado 1. -/
theorem el_ambito_objetivo_son_tres_productos (p : Producto) :
    EnElAmbitoObjetivo p = true ↔
      p ∈ [Producto.liquidoParaCigarrillosElectronicos, .bolsaDeNicotina, .otroProductoDeNicotina] := by
  cases p <;> decide

example : EnElAmbitoObjetivo .bolsaDeNicotina = true := by decide
example : EnElAmbitoObjetivo .medicamento = false := by decide
example : EnElAmbitoObjetivo .laborDelTabaco = false := by decide

/-- [ILCE 64.2] Rasgos de un líquido. -/
structure Liquido where
  /-- Puede utilizarse en cigarrillos electrónicos o dispositivos vaporizadores similares, o para
  recargarlos. -/
  utilizableEnCigarrilloElectronico : Bool
  /-- Contiene nicotina. -/
  contieneNicotina : Bool
  deriving Repr, DecidableEq

/-- [ILCE 64.2] Es líquido para cigarrillos electrónicos el que, conteniendo o no nicotina, pueda
utilizarse en cigarrillos electrónicos o dispositivos vaporizadores similares o para recargarlos. -/
def EsLiquidoParaCigarrillosElectronicos (l : Liquido) : Prop :=
  l.utilizableEnCigarrilloElectronico = true

instance (l : Liquido) : Decidable (EsLiquidoParaCigarrillosElectronicos l) :=
  inferInstanceAs (Decidable (_ = true))

example : EsLiquidoParaCigarrillosElectronicos
    { utilizableEnCigarrilloElectronico := true, contieneNicotina := false } := by decide
example : ¬ EsLiquidoParaCigarrillosElectronicos
    { utilizableEnCigarrilloElectronico := false, contieneNicotina := true } := by decide

/-- [ILCE 64.2] La nicotina no decide qué es un líquido para cigarrillos electrónicos: la definición
alcanza a los líquidos que no la contienen, y la concentración solo decide el epígrafe del artículo 64
septies. -/
theorem la_nicotina_no_decide_la_definicion (l : Liquido) :
    EsLiquidoParaCigarrillosElectronicos l ↔
      EsLiquidoParaCigarrillosElectronicos { l with contieneNicotina := !l.contieneNicotina } := by
  cases l with
  | mk utilizable nicotina =>
    cases utilizable <;> cases nicotina <;> decide

/-- [ILCE 64.4] Rasgos de un producto de administración oral. -/
structure ProductoOral where
  /-- Contiene nicotina. -/
  contieneNicotina : Bool
  /-- Contiene tabaco. -/
  contieneTabaco : Bool
  /-- Se presenta en bolsita o bolsitas porosas o formato equivalente, mezclado con fibras vegetales o
  sustrato equivalente. -/
  enBolsitaPorosa : Bool
  deriving Repr, DecidableEq

/-- [ILCE 64.4] Es bolsa de nicotina el producto de administración oral que contiene nicotina pero no
tabaco, mezclado con fibras vegetales o sustrato equivalente y presentado en bolsita porosa. -/
def EsBolsaDeNicotina (p : ProductoOral) : Prop :=
  p.contieneNicotina = true ∧ p.contieneTabaco = false ∧ p.enBolsitaPorosa = true

instance (p : ProductoOral) : Decidable (EsBolsaDeNicotina p) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : EsBolsaDeNicotina
    { contieneNicotina := true, contieneTabaco := false, enBolsitaPorosa := true } := by decide
example : ¬ EsBolsaDeNicotina
    { contieneNicotina := true, contieneTabaco := true, enBolsitaPorosa := true } := by decide
example : ¬ EsBolsaDeNicotina
    { contieneNicotina := false, contieneTabaco := false, enBolsitaPorosa := true } := by decide

/-- [ILCE 64.4] Un producto con tabaco no es bolsa de nicotina, aunque contenga nicotina: queda en el
Impuesto sobre las Labores del Tabaco. -/
theorem con_tabaco_no_hay_bolsa_de_nicotina (p : ProductoOral) (h : p.contieneTabaco = true) :
    ¬ EsBolsaDeNicotina p := by
  unfold EsBolsaDeNicotina
  simp [h]

/-! ## ILCE: hecho imponible, devengo y contribuyentes (arts. 64 bis a 64 quinquies) -/

/-- [ILCE 64 bis] Además de lo establecido en el art. 5, está sujeta al impuesto la introducción en el
ámbito territorial interno de los productos comprendidos en el ámbito objetivo desde el territorio de
otros Estados miembros. -/
def ConstituyeHechoImponibleILCE (producto : Producto) (seIntroduceDesdeOtroEstadoMiembro : Bool) :
    Prop :=
  EnElAmbitoObjetivo producto = true ∧ seIntroduceDesdeOtroEstadoMiembro = true

instance (producto : Producto) (desdeOtroEstado : Bool) :
    Decidable (ConstituyeHechoImponibleILCE producto desdeOtroEstado) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ConstituyeHechoImponibleILCE .liquidoParaCigarrillosElectronicos true := by decide
example : ¬ ConstituyeHechoImponibleILCE .liquidoParaCigarrillosElectronicos false := by decide
example : ¬ ConstituyeHechoImponibleILCE .medicamento true := by decide

/-- [ILCE 64 bis] Un producto fuera del ámbito objetivo no queda sujeto aunque se introduzca desde otro
Estado miembro: la introducción solo es hecho imponible si el producto está en el ámbito. -/
theorem fuera_del_ambito_no_hay_hecho_imponible (producto : Producto) (desdeOtroEstado : Bool)
    (h : EnElAmbitoObjetivo producto = false) :
    ¬ ConstituyeHechoImponibleILCE producto desdeOtroEstado := by
  unfold ConstituyeHechoImponibleILCE
  simp [h]

/-- [ILCE 64 bis] Extremos que el documento mercantil debe identificar. -/
structure DocumentoMercantil where
  /-- Fecha del inicio de la expedición. -/
  fechaDeInicioDeLaExpedicion : Bool
  /-- Expedidor de la mercancía. -/
  expedidor : Bool
  /-- Destinatario de la mercancía. -/
  destinatario : Bool
  /-- Naturaleza y cantidad de la mercancía transportada. -/
  naturalezaYCantidad : Bool
  deriving Repr, DecidableEq

/-- [ILCE 64 bis] La circulación y tenencia de los productos, desde el lugar de entrada en el ámbito
territorial interno hasta el lugar de recepción, debe estar amparada por un documento mercantil que
identifique los cuatro extremos. -/
def AmparaLaCirculacion (d : DocumentoMercantil) : Prop :=
  d.fechaDeInicioDeLaExpedicion = true ∧ d.expedidor = true ∧ d.destinatario = true ∧
    d.naturalezaYCantidad = true

instance (d : DocumentoMercantil) : Decidable (AmparaLaCirculacion d) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- Documento mercantil completo: identifica fecha, expedidor, destinatario y mercancía. -/
def documentoCompleto : DocumentoMercantil :=
  { fechaDeInicioDeLaExpedicion := true, expedidor := true, destinatario := true,
    naturalezaYCantidad := true }

example : AmparaLaCirculacion documentoCompleto := by decide
example : ¬ AmparaLaCirculacion { documentoCompleto with destinatario := false } := by decide
example : ¬ AmparaLaCirculacion { documentoCompleto with naturalezaYCantidad := false } := by decide

/-- [ILCE 64 bis] Un documento al que le falta cualquiera de los cuatro extremos no ampara la
circulación: la enumeración del precepto es cerrada. -/
theorem un_documento_incompleto_no_ampara (d : DocumentoMercantil) (h : d.expedidor = false) :
    ¬ AmparaLaCirculacion d := by
  unfold AmparaLaCirculacion
  simp [h]

/-- [ILCE 64 quater] Momento del devengo en la introducción de los productos en el ámbito territorial
interno. -/
inductive DevengoILCE where
  /-- La recepción por su destinatario en el ámbito territorial interno. -/
  | recepcionPorElDestinatario
  /-- El día de la entrada en vigor del impuesto, para los productos almacenados. -/
  | diaDeLaEntradaEnVigor
  /-- La vinculación al régimen suspensivo, cuando la introducción se hace directamente en fábrica o
  depósito fiscal. -/
  | vinculacionAlRegimenSuspensivo
  deriving Repr, DecidableEq

/-- [ILCE 64 quater] El impuesto se devenga con la recepción por el destinatario; si los productos se
introducen directamente en fábrica o depósito fiscal, la introducción se hace en régimen suspensivo. -/
def devengoDeLaIntroduccion (seIntroduceEnFabricaODepositoFiscal : Bool) : DevengoILCE :=
  if seIntroduceEnFabricaODepositoFiscal then .vinculacionAlRegimenSuspensivo
  else .recepcionPorElDestinatario

example : devengoDeLaIntroduccion false = .recepcionPorElDestinatario := by decide
example : devengoDeLaIntroduccion true = .vinculacionAlRegimenSuspensivo := by decide

/-- [ILCE 64 quater] La introducción directa en fábrica o depósito fiscal no devenga el impuesto: queda
en régimen suspensivo. -/
theorem la_entrada_en_fabrica_no_devenga :
    devengoDeLaIntroduccion true ≠ .recepcionPorElDestinatario := by decide

/-- [ILCE 64 quinquies] Contribuyentes del impuesto en la introducción. -/
inductive ContribuyenteILCE where
  /-- Expedidor de los productos. -/
  | expedidor
  /-- Destinatario de los productos. -/
  | destinatario
  /-- Viajero procedente del ámbito territorial comunitario no interno. -/
  | viajero
  deriving Repr, DecidableEq

/-- [ILCE 64 quinquies.1] Son contribuyentes los expedidores, salvo que la introducción sea con fines
comerciales, en cuyo caso lo son los destinatarios. -/
def contribuyenteDeLaIntroduccion (finesComerciales : Bool) : ContribuyenteILCE :=
  if finesComerciales then .destinatario else .expedidor

/-- [ILCE 64 quinquies.1] En todo caso tienen la consideración de expedidores los titulares de las
plataformas electrónicas que faciliten la entrega de los productos en el ámbito territorial interno. -/
def consideracionDeLosTitularesDePlataformas : ContribuyenteILCE := .expedidor

example : contribuyenteDeLaIntroduccion false = .expedidor := by decide
example : contribuyenteDeLaIntroduccion true = .destinatario := by decide
example : consideracionDeLosTitularesDePlataformas = .expedidor := by decide

/-- [ILCE 64 quinquies.1] La plataforma que facilita la entrega ocupa el lugar del expedidor y no el del
destinatario, aunque la introducción sea con fines comerciales. -/
theorem la_plataforma_es_expedidora :
    consideracionDeLosTitularesDePlataformas = .expedidor ∧
      consideracionDeLosTitularesDePlataformas ≠ contribuyenteDeLaIntroduccion true := by
  decide

/-- [ILCE 64 quinquies.2] Los viajeros procedentes del ámbito territorial comunitario no interno son
contribuyentes por los productos que conduzcan personalmente. -/
def EsContribuyenteElViajero (conducePersonalmente : Bool) : Prop := conducePersonalmente = true

instance (c : Bool) : Decidable (EsContribuyenteElViajero c) :=
  inferInstanceAs (Decidable (_ = true))

example : EsContribuyenteElViajero true := by decide
example : ¬ EsContribuyenteElViajero false := by decide

/-! ## ILCE: base imponible y tipos (arts. 64 sexies y 64 septies) -/

/-- [ILCE 64 sexies.2] Redondeo de la base imponible: si el volumen o el peso se expresa en un número
decimal se redondea por exceso, al número siguiente, cuando la cifra del primer decimal es igual o
superior a cinco, y por defecto en los demás casos. La base se recibe en décimas de mililitro o de
gramo. -/
def redondearDecimas (decimas : Nat) : Nat := (decimas + 5) / 10

example : redondearDecimas 0 = 0 := by decide
example : redondearDecimas 4 = 0 := by decide
example : redondearDecimas 5 = 1 := by decide
example : redondearDecimas 14 = 1 := by decide
example : redondearDecimas 15 = 2 := by decide
example : redondearDecimas 25 = 3 := by decide

/-- [ILCE 64 sexies.2] Una cantidad entera de mililitros o de gramos no se altera al redondear. -/
theorem una_cantidad_entera_no_se_redondea (unidades : Nat) :
    redondearDecimas (10 * unidades) = unidades := by
  unfold redondearDecimas
  exact Nat.div_eq_of_lt_le (by omega) (by omega)

/-- [ILCE 64 sexies.2] El primer decimal de cinco o más redondea hacia arriba, y el de cuatro o menos,
hacia abajo. -/
theorem el_redondeo_de_medio_hacia_arriba :
    redondearDecimas 5 = 1 ∧ redondearDecimas 4 = 0 ∧ redondearDecimas 15 = 2 ∧
      redondearDecimas 14 = 1 := by
  decide

/-- [ILCE 64 sexies.1] Base imponible: el volumen en mililitros para los líquidos y el peso del contenido
en gramos para las bolsas de nicotina y los demás productos de nicotina, redondeados conforme al
apartado 2. -/
def baseImponibleILCE (medidaEnDecimas : Nat) : Nat := redondearDecimas medidaEnDecimas

example : baseImponibleILCE 10 = 1 := by decide
example : baseImponibleILCE 250 = 25 := by decide
example : baseImponibleILCE 246 = 25 := by decide

/-- [ILCE 64 septies] Epígrafes de la tarifa del impuesto. -/
inductive Epigrafe where
  /-- Líquido que no contiene nicotina o que contiene 15 miligramos por mililitro o menos. -/
  | liquidoHasta15Miligramos
  /-- Líquido que contiene más de 15 miligramos de nicotina por mililitro. -/
  | liquidoDeMasDe15Miligramos
  /-- Bolsas de nicotina. -/
  | bolsasDeNicotina
  /-- Otros productos de nicotina. -/
  | otrosProductosDeNicotina
  deriving Repr, DecidableEq

/-- [ILCE 64 septies] Concentración a partir de la cual cambia el epígrafe: más de 15 miligramos de
nicotina por mililitro de producto. -/
def miligramosQueCambianDeEpigrafe : Nat := 15

/-- [ILCE 64 septies] Epígrafe de un líquido según su concentración de nicotina; la concentración nula,
que es la de un líquido sin nicotina, se queda en el epígrafe 1. -/
def epigrafeDelLiquido (miligramosPorMililitro : Nat) : Epigrafe :=
  if miligramosPorMililitro > miligramosQueCambianDeEpigrafe then .liquidoDeMasDe15Miligramos
  else .liquidoHasta15Miligramos

/-- [ILCE 64 septies] Tipo por unidad de base imponible —mililitro o gramo—, en céntimos de euro: 0,15
euros por mililitro en el epígrafe 1, 0,20 en el 2 y 0,10 euros por gramo en los epígrafes 3 y 4. -/
def tipoPorUnidad : Epigrafe → Centimos
  | .liquidoHasta15Miligramos => 15
  | .liquidoDeMasDe15Miligramos => 20
  | .bolsasDeNicotina => 10
  | .otrosProductosDeNicotina => 10

/-- [ILCE 64 septies] Cuota del impuesto: el tipo por unidad aplicado a la base imponible. -/
def cuotaILCE (epigrafe : Epigrafe) (baseImponible : Nat) : Centimos :=
  tipoPorUnidad epigrafe * baseImponible

example : tipoPorUnidad .liquidoHasta15Miligramos = 15 := by decide
example : tipoPorUnidad .liquidoDeMasDe15Miligramos = 20 := by decide
example : tipoPorUnidad .bolsasDeNicotina = 10 := by decide
example : cuotaILCE .liquidoHasta15Miligramos 10 = 150 := by decide

/-- [ILCE 64 septies] La frontera entre los dos epígrafes de líquidos está en los 15 miligramos: con 15
exactos rige el tipo de 0,15 euros y con 16 el de 0,20, porque el texto dice «más de 15». -/
theorem la_frontera_de_los_epigrafes :
    epigrafeDelLiquido 15 = .liquidoHasta15Miligramos ∧
      epigrafeDelLiquido 16 = .liquidoDeMasDe15Miligramos := by
  decide

/-- [ILCE 64 septies] Un líquido sin nicotina va al epígrafe 1: el tipo no distingue entre el líquido
que la contiene en poca cantidad y el que no la contiene. -/
theorem el_liquido_sin_nicotina_va_al_epigrafe_uno :
    epigrafeDelLiquido 0 = .liquidoHasta15Miligramos := by decide

/-- [ILCE 64 septies] El líquido más concentrado paga más por mililitro: 0,20 euros frente a 0,15. -/
theorem el_liquido_mas_concentrado_paga_mas :
    tipoPorUnidad .liquidoDeMasDe15Miligramos > tipoPorUnidad .liquidoHasta15Miligramos := by decide

/-- [ILCE 64 septies] Las bolsas y los demás productos de nicotina comparten tipo por gramo. -/
theorem las_bolsas_y_los_demas_productos_comparten_tipo :
    tipoPorUnidad .bolsasDeNicotina = tipoPorUnidad .otrosProductosDeNicotina := by decide

/-- [ILCE 64 septies] La cuota de un líquido del epígrafe 1 es de 0,15 euros por cada mililitro: diez
mililitros son 150 céntimos —1,50 euros— y veinte, 300 céntimos. -/
theorem la_cuota_de_los_liquidos_del_epigrafe_uno :
    cuotaILCE .liquidoHasta15Miligramos 10 = 150 ∧
      cuotaILCE .liquidoHasta15Miligramos 20 = 300 := by
  decide

/-- [ILCE 64 septies] [ILCE 64 sexies] La cuota se calcula sobre la base ya redondeada: un envase de
24,6 mililitros se grava como 25. -/
theorem la_cuota_se_calcula_sobre_la_base_redondeada :
    cuotaILCE .liquidoDeMasDe15Miligramos (baseImponibleILCE 246) =
      cuotaILCE .liquidoDeMasDe15Miligramos 25 := by
  decide

/-! ## ILCE: exenciones (art. 64 octies) -/

/-- [ILCE 64 octies.3] Usos del apartado 1 del artículo 9 de la Ley 38/1992 a los que puede destinarse la
introducción: las relaciones diplomáticas y consulares, las organizaciones internacionales, las fuerzas
armadas de la OTAN, el consumo en el marco de un acuerdo con países terceros u organizaciones
internacionales, el avituallamiento de buques y de aeronaves y las fuerzas armadas de la Unión Europea. -/
inductive UsoDelArticuloNueve where
  /-- Entrega en el marco de las relaciones diplomáticas o consulares. -/
  | relacionesDiplomaticasOConsulares
  /-- Entrega a organizaciones internacionales reconocidas como tales en España y a sus miembros. -/
  | organizacionesInternacionales
  /-- Entrega a las fuerzas armadas de un Estado parte del Tratado del Atlántico Norte. -/
  | fuerzasArmadasDeLaOTAN
  /-- Consumo en el marco de un acuerdo celebrado con países terceros u organizaciones internacionales. -/
  | consumoEnElMarcoDeUnAcuerdo
  /-- Avituallamiento de buques en navegación marítima internacional o afectos al salvamento o a la
  asistencia marítima. -/
  | avituallamientoDeBuques
  /-- Avituallamiento de aeronaves en navegación aérea internacional. -/
  | avituallamientoDeAeronaves
  /-- Entrega a las fuerzas armadas de otro Estado miembro afectadas a un esfuerzo de defensa de la
  Unión. -/
  | fuerzasArmadasDeLaUnionEuropea
  /-- Ningún uso del apartado 1 del artículo 9: el destino no da derecho a la exención. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [ILCE 64 octies.3] Los siete usos de las letras a) a g) del apartado 1 del artículo 9; el valor
`ninguno` representa un destino ajeno a ese apartado. -/
def EsUsoDelApartadoUnoDelArticuloNueve : UsoDelArticuloNueve → Bool
  | .ninguno => false
  | .relacionesDiplomaticasOConsulares | .organizacionesInternacionales | .fuerzasArmadasDeLaOTAN
  | .consumoEnElMarcoDeUnAcuerdo | .avituallamientoDeBuques | .avituallamientoDeAeronaves
  | .fuerzasArmadasDeLaUnionEuropea => true

/-- [ILCE 64 octies.3] Los usos del apartado 1 del artículo 9 son exactamente los siete de sus letras a)
a g). -/
theorem los_usos_del_articulo_nueve_son_siete (u : UsoDelArticuloNueve) :
    EsUsoDelApartadoUnoDelArticuloNueve u = true ↔
      u ∈ [UsoDelArticuloNueve.relacionesDiplomaticasOConsulares, .organizacionesInternacionales,
        .fuerzasArmadasDeLaOTAN, .consumoEnElMarcoDeUnAcuerdo, .avituallamientoDeBuques,
        .avituallamientoDeAeronaves, .fuerzasArmadasDeLaUnionEuropea] := by
  cases u <;> decide

example : EsUsoDelApartadoUnoDelArticuloNueve .avituallamientoDeAeronaves = true := by decide
example : EsUsoDelApartadoUnoDelArticuloNueve .ninguno = false := by decide

/-- [ILCE 64 octies.1] Supuesto de importación o introducción cuya exención se examina. -/
structure SupuestoDeExencion where
  /-- Producto de que se trata. -/
  producto : Producto
  /-- Cantidad, en mililitros, unidades o gramos, ya redondeada. -/
  unidades : Nat
  /-- Los productos los conduce personalmente un viajero. -/
  esViajero : Bool
  /-- Edad del viajero. -/
  edad : Nat
  /-- Envío ocasional de un particular a otro particular sin pago de ninguna clase. -/
  esRegaloEntreParticulares : Bool
  /-- [ILCE 64 octies.3] Uso del apartado 1 del artículo 9 al que se destinan los productos; `ninguno`
  si el destino es ajeno a ese apartado. -/
  uso : UsoDelArticuloNueve := .ninguno
  deriving Repr, DecidableEq

/-- [ILCE 64 octies.1.a] Cantidad máxima que el viajero puede conducir sin que el impuesto se exija: 20
mililitros de líquido, 200 bolsas de nicotina y 200 gramos de otros productos. -/
def limiteDelViajero : Producto → Nat
  | .liquidoParaCigarrillosElectronicos => 20
  | .bolsaDeNicotina => 200
  | .otroProductoDeNicotina => 200
  | .medicamento => 0
  | .laborDelTabaco => 0

/-- [ILCE 64 octies.1.b] Cantidad máxima del envío ocasional entre particulares: 10 mililitros de
líquido, 30 bolsas de nicotina y 150 gramos de otros productos. -/
def limiteDelRegalo : Producto → Nat
  | .liquidoParaCigarrillosElectronicos => 10
  | .bolsaDeNicotina => 30
  | .otroProductoDeNicotina => 150
  | .medicamento => 0
  | .laborDelTabaco => 0

/-- Supuesto de un viajero de `edad` años que conduce personalmente `unidades` del producto. -/
def supuestoDeViajero (producto : Producto) (unidades edad : Nat) : SupuestoDeExencion :=
  { producto := producto, unidades := unidades, esViajero := true, edad := edad,
    esRegaloEntreParticulares := false }

/-- Supuesto de un envío ocasional de particular a particular, sin pago, de `unidades` del
producto. -/
def supuestoDeRegalo (producto : Producto) (unidades : Nat) : SupuestoDeExencion :=
  { producto := producto, unidades := unidades, esViajero := false, edad := 30,
    esRegaloEntreParticulares := true }

/-- Supuesto de una introducción destinada a un uso del apartado 1 del artículo 9. -/
def supuestoDeUso (producto : Producto) (unidades : Nat) (uso : UsoDelArticuloNueve) :
    SupuestoDeExencion :=
  { producto := producto, unidades := unidades, esViajero := false, edad := 0,
    esRegaloEntreParticulares := false, uso := uso }

/-- [ILCE 64 octies.1] [ILCE 64 octies.3] Está exenta la introducción de los productos del ámbito objetivo
que conduce personalmente un viajero mayor de diecisiete años hasta los límites de la letra a), la del
envío ocasional de particular a particular sin pago hasta los de la letra b) y, sin límite de cantidad ni
condición del viajero, la de los productos que se destinen a los usos del apartado 1 del artículo 9. -/
def ExentaLaIntroduccion (s : SupuestoDeExencion) : Prop :=
  EnElAmbitoObjetivo s.producto = true ∧
    (EsUsoDelApartadoUnoDelArticuloNueve s.uso = true ∨
      ((s.esViajero = true ∧ 17 < s.edad ∧ s.unidades ≤ limiteDelViajero s.producto) ∨
        (s.esRegaloEntreParticulares = true ∧ s.unidades ≤ limiteDelRegalo s.producto)))

instance (s : SupuestoDeExencion) : Decidable (ExentaLaIntroduccion s) := by
  unfold ExentaLaIntroduccion
  infer_instance

example : ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 20 18) := by
  decide
example : ¬ ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 21 18) := by
  decide
example : ¬ ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 20 16) := by
  decide
example : ExentaLaIntroduccion (supuestoDeViajero .bolsaDeNicotina 200 18) := by decide
example : ExentaLaIntroduccion (supuestoDeRegalo .liquidoParaCigarrillosElectronicos 10) := by decide
example : ¬ ExentaLaIntroduccion (supuestoDeRegalo .liquidoParaCigarrillosElectronicos 11) := by
  decide
example : ExentaLaIntroduccion
    (supuestoDeUso .liquidoParaCigarrillosElectronicos 1000 .fuerzasArmadasDeLaOTAN) := by decide
example : ExentaLaIntroduccion (supuestoDeUso .bolsaDeNicotina 5000 .avituallamientoDeBuques) := by
  decide
example : ¬ ExentaLaIntroduccion
    (supuestoDeUso .liquidoParaCigarrillosElectronicos 10 .ninguno) := by decide

/-- [ILCE 64 octies.1.a] La exención del viajero exige ser mayor de diecisiete años: el viajero de
diecisiete cumplidos no está exento. -/
theorem el_viajero_de_diecisiete_anios_no_esta_exento :
    ¬ ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 10 17) := by
  decide

/-- [ILCE 64 octies.3] La exención por destino no tiene límite de cantidad: mil mililitros destinados a las
fuerzas armadas de la OTAN están exentos, y los mismos mililitros conducidos por un viajero no lo están. -/
theorem la_exencion_por_destino_no_tiene_limite_de_cantidad :
    ExentaLaIntroduccion
        (supuestoDeUso .liquidoParaCigarrillosElectronicos 1000 .fuerzasArmadasDeLaOTAN) ∧
      ¬ ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 1000 30) := by
  decide

/-- [ILCE 64 octies.3] Tampoco mira la edad ni la condición del viajero: diez mililitros destinados a una
entrega consular están exentos, y los mismos mililitros conducidos por un menor de dieciocho años no lo
están. -/
theorem el_destino_exime_al_margen_del_viajero :
    ExentaLaIntroduccion
        (supuestoDeUso .liquidoParaCigarrillosElectronicos 10 .relacionesDiplomaticasOConsulares) ∧
      ¬ ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 10 16) := by
  decide

/-- [ILCE 64 octies.3] [ILCE 64.1] La exención del apartado 3 alcanza solo a los productos objeto del
impuesto: un medicamento no está exento aunque se destine a un uso del artículo 9, porque queda fuera del
ámbito objetivo. -/
theorem el_medicamento_no_se_exime_por_el_destino :
    ¬ ExentaLaIntroduccion (supuestoDeUso .medicamento 1 .relacionesDiplomaticasOConsulares) := by
  decide

/-- [ILCE 64 octies.1.a] [ILCE 64 octies.1.b] El envío entre particulares tiene menos margen que el
viajero: la mitad en líquidos y en otros productos de nicotina. -/
theorem el_regalo_tiene_menos_margen_que_el_viajero :
    limiteDelRegalo .liquidoParaCigarrillosElectronicos <
        limiteDelViajero .liquidoParaCigarrillosElectronicos ∧
      limiteDelRegalo .otroProductoDeNicotina < limiteDelViajero .otroProductoDeNicotina := by
  decide

/-- [ILCE 64 octies.1] Un medicamento no está exento: está fuera del ámbito objetivo, que es cosa
distinta. -/
theorem el_medicamento_no_esta_en_el_ambito :
    EnElAmbitoObjetivo .medicamento = false ∧
      ¬ ExentaLaIntroduccion (supuestoDeViajero .medicamento 1 40) := by
  decide

/-! ## ILCE: devoluciones y circulación intracomunitaria (arts. 64 nonies y 64 decies) -/

/-- [ILCE 64 nonies] Causas de devolución que el impuesto añade a las del art. 10 de la Ley 38/1992. -/
inductive CausaDeDevolucion where
  /-- Destrucción de los productos bajo control de la Administración tributaria. -/
  | destruccionBajoControl
  /-- Devolución a fábrica para su reciclado. -/
  | devolucionAFabricaParaReciclado
  /-- Expedición desde el ámbito territorial interno con destino a otros Estados miembros. -/
  | expedicionAOtrosEstadosMiembros
  deriving Repr, DecidableEq

/-- [ILCE 64 nonies] Las tres causas dan derecho a la devolución de las cuotas. -/
def DaDerechoADevolucion : CausaDeDevolucion → Bool
  | .destruccionBajoControl | .devolucionAFabricaParaReciclado | .expedicionAOtrosEstadosMiembros =>
    true

/-- [ILCE 64 nonies] Las causas de devolución son exactamente las tres de las letras a), b) y c). -/
theorem las_causas_de_devolucion_son_tres (c : CausaDeDevolucion) :
    DaDerechoADevolucion c = true ∧
      c ∈ [CausaDeDevolucion.destruccionBajoControl, .devolucionAFabricaParaReciclado,
        .expedicionAOtrosEstadosMiembros] := by
  cases c <;> decide

/-- [ILCE 64 nonies] Se presume, salvo prueba en contrario, que los productos se han expedido fuera del
ámbito territorial interno cuando su entrega está exenta del IVA por ser entrega intracomunitaria. -/
def SePresumeExpedidoFuera (entregaIntracomunitariaExentaDeIVA : Bool) : Bool :=
  entregaIntracomunitariaExentaDeIVA

/-- [ILCE 64 nonies] La presunción es *iuris tantum*: admite prueba en contrario. -/
def laPresuncionAdmitePruebaEnContrario : Bool := true

example : SePresumeExpedidoFuera true = true := by decide
example : SePresumeExpedidoFuera false = false := by decide

/-- [ILCE 64 nonies] La presunción de expedición no altera el derecho a la devolución: es una regla de
prueba, no un requisito. -/
theorem la_presuncion_no_toca_la_devolucion (entregaExenta : Bool) :
    SePresumeExpedidoFuera entregaExenta = entregaExenta ∧
      DaDerechoADevolucion .expedicionAOtrosEstadosMiembros = true := by
  cases entregaExenta <;> decide

/-- Referencia a un precepto de la Ley 38/1992: el artículo y, si procede, el apartado o la letra. El
apartado vacío designa el artículo entero. -/
structure Referencia where
  /-- Artículo de la Ley 38/1992. -/
  articulo : String
  /-- Apartado o letra; vacío, si se cita el artículo entero. -/
  apartado : String
  deriving Repr, DecidableEq

/-- [ILCE 64 decies] Disposiciones de la circulación intracomunitaria que el precepto declara no
aplicables al impuesto. -/
def reglasDeCirculacionNoAplicables : List Referencia :=
  [{ articulo := "4", apartado := "8" }, { articulo := "4", apartado := "10" },
   { articulo := "4", apartado := "11" }, { articulo := "4", apartado := "12" },
   { articulo := "4", apartado := "14" }, { articulo := "4", apartado := "15" },
   { articulo := "4", apartado := "16" }, { articulo := "4", apartado := "27" },
   { articulo := "4", apartado := "34" },
   { articulo := "7", apartado := "1.c" }, { articulo := "7", apartado := "1.d" },
   { articulo := "7", apartado := "1.f" }, { articulo := "7", apartado := "1.g" },
   { articulo := "7", apartado := "1.i" }, { articulo := "7", apartado := "1.m" },
   { articulo := "8", apartado := "2.c" }, { articulo := "8", apartado := "2.d" },
   { articulo := "8", apartado := "2.e" }, { articulo := "8", apartado := "3" },
   { articulo := "8", apartado := "4" }, { articulo := "8", apartado := "6" },
   { articulo := "8", apartado := "9" },
   { articulo := "10", apartado := "1.c" }, { articulo := "10", apartado := "1.d" },
   { articulo := "10", apartado := "1.e" },
   { articulo := "13", apartado := "2" },
   { articulo := "15", apartado := "7" },
   { articulo := "16", apartado := "2" }, { articulo := "16", apartado := "3" },
   { articulo := "16", apartado := "4" },
   { articulo := "17", apartado := "" }]

/-- [ILCE 64 decies] La regla de circulación intracomunitaria se aplica al impuesto salvo que esté en
la lista de exclusiones. -/
def SeAplicaLaReglaDeCirculacion (r : Referencia) : Prop := r ∉ reglasDeCirculacionNoAplicables

instance (r : Referencia) : Decidable (SeAplicaLaReglaDeCirculacion r) :=
  inferInstanceAs (Decidable (r ∉ reglasDeCirculacionNoAplicables))

example : ¬ SeAplicaLaReglaDeCirculacion { articulo := "17", apartado := "" } := by decide
example : ¬ SeAplicaLaReglaDeCirculacion { articulo := "15", apartado := "7" } := by decide
example : ¬ SeAplicaLaReglaDeCirculacion { articulo := "10", apartado := "1.e" } := by decide
example : SeAplicaLaReglaDeCirculacion { articulo := "15", apartado := "9" } := by decide
example : SeAplicaLaReglaDeCirculacion { articulo := "4", apartado := "7" } := by decide

/-- [ILCE 64 decies] El artículo 17 de la Ley 38/1992 —el que regula la periodicidad de los impuestos
especiales— no se aplica a este impuesto. -/
theorem el_articulo_17_no_se_aplica :
    ¬ SeAplicaLaReglaDeCirculacion { articulo := "17", apartado := "" } := by
  decide

/-- [ILCE 64 decies] La presunción de fines comerciales del apartado 9 del artículo 15 sí se aplica: el
precepto excluye el apartado 7 y no el 9. -/
theorem la_presuncion_de_fines_comerciales_si_se_aplica :
    SeAplicaLaReglaDeCirculacion { articulo := "15", apartado := "9" } := by
  decide

/-- [ILCE 64 decies] Las exclusiones son treinta y una referencias, sin repeticiones: nueve apartados
del artículo 4, seis letras del 7, siete del 8, tres del 10, uno del 13, uno del 15, tres del 16 y el
artículo 17 entero. -/
theorem las_exclusiones_son_treinta_y_una :
    reglasDeCirculacionNoAplicables.length = 31 ∧
      reglasDeCirculacionNoAplicables.Nodup := by
  decide

/-! ## ILCE: presunción de fines comerciales (art. 15.9) -/

/-- [ILCE 15.9] Cantidades a partir de las cuales se considera, salvo prueba en contrario, que los
productos se tienen con fines comerciales: 40 mililitros de líquido, 400 bolsas de nicotina y 500 gramos
de otros productos. -/
def limiteDeLaPresuncionComercial : Producto → Nat
  | .liquidoParaCigarrillosElectronicos => 40
  | .bolsaDeNicotina => 400
  | .otroProductoDeNicotina => 500
  | .medicamento => 0
  | .laborDelTabaco => 0

/-- [ILCE 15.9] Se consideran tenidos con fines comerciales, salvo prueba en contrario, los productos
cuya cantidad excede del umbral. -/
def SePresumenComerciales (p : Producto) (unidades : Nat) : Prop :=
  limiteDeLaPresuncionComercial p < unidades

instance (p : Producto) (unidades : Nat) : Decidable (SePresumenComerciales p unidades) :=
  inferInstanceAs (Decidable (_ < _))

example : ¬ SePresumenComerciales .liquidoParaCigarrillosElectronicos 40 := by decide
example : SePresumenComerciales .liquidoParaCigarrillosElectronicos 41 := by decide
example : ¬ SePresumenComerciales .bolsaDeNicotina 400 := by decide
example : SePresumenComerciales .bolsaDeNicotina 401 := by decide

/-- [ILCE 15.9] La cantidad exacta no activa la presunción: el texto dice «cuando las cantidades
excedan». -/
theorem la_cantidad_exacta_no_es_comercial (p : Producto) :
    ¬ SePresumenComerciales p (limiteDeLaPresuncionComercial p) := by
  unfold SePresumenComerciales
  exact Nat.not_lt.mpr (Nat.le_refl _)

/-- [ILCE 64 octies.1.a] [ILCE 15.9] El umbral de la presunción comercial no coincide con el de la
exención del viajero: 40 mililitros frente a 20, de modo que hay cantidades exentas sin presunción y
cantidades no exentas sin presunción. -/
theorem el_umbral_comercial_no_es_el_de_la_exencion :
    limiteDelViajero .liquidoParaCigarrillosElectronicos <
      limiteDeLaPresuncionComercial .liquidoParaCigarrillosElectronicos := by
  decide

/-- [ILCE 64 octies.1.a] [ILCE 15.9] Un viajero con 30 mililitros no está exento y tampoco se presume
que los tenga con fines comerciales: paga como viajero, que es el contribuyente del art. 64
quinquies.2. -/
theorem el_viajero_con_treinta_mililitros_no_esta_exento_ni_se_presume_comercial :
    ¬ ExentaLaIntroduccion (supuestoDeViajero .liquidoParaCigarrillosElectronicos 30 20) ∧
      ¬ SePresumenComerciales .liquidoParaCigarrillosElectronicos 30 := by
  decide

/-! ## ILCE: periodo de liquidación y autoliquidación (art. 44.3.a del Reglamento) -/

/-- [ILCE R44.3.a] El periodo de liquidación del impuesto es de un mes natural. -/
def mesesDelPeriodoDeLiquidacionILCE : Nat := 1

/-- [ILCE R44.3.a] La autoliquidación se presenta en los veinte primeros días naturales siguientes a
aquel en que finaliza el mes en que se hayan producido los devengos. -/
def plazoDeLaAutoliquidacionILCE : Plazo := { meses := 1, dias := 20 }

example : mesesDelPeriodoDeLiquidacionILCE = 1 := by decide
example : DentroDelPlazo plazoDeLaAutoliquidacionILCE { anio := 2025, mes := 1 }
    { anio := 2025, mes := 2, dia := 20 } := by decide
example : ¬ DentroDelPlazo plazoDeLaAutoliquidacionILCE { anio := 2025, mes := 1 }
    { anio := 2025, mes := 2, dia := 21 } := by decide
example : DentroDelPlazo plazoDeLaAutoliquidacionILCE { anio := 2025, mes := 12 }
    { anio := 2026, mes := 1, dia := 1 } := by decide

/-- [ILCE R44.3.a] El plazo vence en el mes siguiente al del devengo, no en el mismo: un devengo de
diciembre se autoliquida en enero del año siguiente. -/
theorem el_plazo_vence_en_el_mes_siguiente (cierre : MesDelAnio) :
    (cierre.desplazar mesesDelPeriodoDeLiquidacionILCE).anio * 12 +
        ((cierre.desplazar mesesDelPeriodoDeLiquidacionILCE).mes - 1) =
      cierre.anio * 12 + (cierre.mes - 1) + 1 :=
  MesDelAnio.conserva_el_indice cierre 1

/-- [ILCE R44.3.a] [ILCE DT11] La ventana del 1 al 20 de abril de 2025 es la del periodo de marzo: el
plazo de un mes natural lleva del cierre de marzo a los veinte primeros días de abril. -/
theorem la_ventana_de_abril_cierra_el_mes_de_marzo :
    DentroDelPlazo plazoDeLaAutoliquidacionILCE { anio := 2025, mes := 3 }
        { anio := 2025, mes := 4, dia := 20 } ∧
      ¬ DentroDelPlazo plazoDeLaAutoliquidacionILCE { anio := 2025, mes := 3 }
        { anio := 2025, mes := 4, dia := 21 } := by
  decide

/-! ## ILCE: disposiciones transitorias y habilitación (DT 9ª a 11ª y DF 2ª) -/

/-- [ILCE DT9] Plazo de la declaración informativa de existencias: los treinta días siguientes a la
entrada en vigor del impuesto. La declaración debe clasificar los productos según «los apartados
correspondientes a los tipos impositivos regulados en el artículo 64 sexies», que es el de la base
imponible: los epígrafes están en el 64 septies. -/
def diasDeLaDeclaracionDeExistencias : Nat := 30

/-- [ILCE DT9] La presentación fuera de plazo o inexacta de la declaración informativa es infracción
tributaria grave. -/
inductive Calificacion where
  /-- Infracción leve. -/
  | leve
  /-- Infracción grave. -/
  | grave
  deriving Repr, DecidableEq

/-- [ILCE DT9] Calificación de la falta de declaración informativa de existencias. -/
def calificacionDeLaFaltaDeDeclaracion : Calificacion := .grave

/-- [ILCE DT9] La sanción es una multa pecuniaria fija de 500 euros. -/
def sancionPorNoDeclararLasExistencias : Centimos := euros 500

example : diasDeLaDeclaracionDeExistencias = 30 := by decide
example : calificacionDeLaFaltaDeDeclaracion = .grave := by decide
example : sancionPorNoDeclararLasExistencias = euros 500 := by decide

/-- [ILCE DT9] La sanción es fija y grave: no depende de la cantidad almacenada. -/
theorem la_sancion_no_depende_de_la_cantidad :
    sancionPorNoDeclararLasExistencias = euros 500 ∧ calificacionDeLaFaltaDeDeclaracion = .grave := by
  decide

/-- [ILCE DT10] La regularización de los productos almacenados grava la tenencia con fines comerciales,
es contribuyente quien los posee y el devengo se produce el día de la entrada en vigor del impuesto,
salvo que se vinculen al régimen suspensivo. -/
def devengoDeLaRegularizacion (vinculadosAlRegimenSuspensivo : Bool) : DevengoILCE :=
  if vinculadosAlRegimenSuspensivo then .vinculacionAlRegimenSuspensivo else .diaDeLaEntradaEnVigor

example : devengoDeLaRegularizacion false = .diaDeLaEntradaEnVigor := by decide
example : devengoDeLaRegularizacion true = .vinculacionAlRegimenSuspensivo := by decide

/-- [ILCE DT10] La regularización se devenga el día de la entrada en vigor, no con la recepción: no hay
introducción que esperar. -/
theorem la_regularizacion_no_espera_la_recepcion :
    devengoDeLaRegularizacion false ≠ devengoDeLaIntroduccion false := by decide

/-- [ILCE DT10] El tipo de la regularización es el del artículo 64 septies, sin tipo transitorio
propio. -/
def tipoDeLaRegularizacion : Epigrafe → Centimos := tipoPorUnidad

/-- [ILCE DT10] [ILCE DT11] Ventana de presentación del 1 al 20 de abril de 2025, común a la
regularización y a las autoliquidaciones de enero a marzo de 2025. -/
def ventanaDeAbrilDe2025 : Fecha × Fecha :=
  ({ anio := 2025, mes := 4, dia := 1 }, { anio := 2025, mes := 4, dia := 20 })

/-- La fecha `f` está entre `inicio` y `fin`, ambos incluidos. -/
def EntreDosFechas (inicio fin f : Fecha) : Prop :=
  f.anteriorA inicio = false ∧ fin.anteriorA f = false

instance (inicio fin f : Fecha) : Decidable (EntreDosFechas inicio fin f) := by
  unfold EntreDosFechas
  infer_instance

/-- [ILCE DT11] La autoliquidación de los tres primeros meses de 2025 se presenta dentro de la ventana
del 1 al 20 de abril de 2025. -/
def DentroDeLaVentanaDe2025 (f : Fecha) : Prop :=
  EntreDosFechas ventanaDeAbrilDe2025.1 ventanaDeAbrilDe2025.2 f

instance (f : Fecha) : Decidable (DentroDeLaVentanaDe2025 f) :=
  inferInstanceAs (Decidable (EntreDosFechas _ _ _))

example : DentroDeLaVentanaDe2025 { anio := 2025, mes := 4, dia := 1 } := by decide
example : DentroDeLaVentanaDe2025 { anio := 2025, mes := 4, dia := 20 } := by decide
example : ¬ DentroDeLaVentanaDe2025 { anio := 2025, mes := 4, dia := 21 } := by decide
example : ¬ DentroDeLaVentanaDe2025 { anio := 2025, mes := 3, dia := 31 } := by decide
example : ¬ DentroDeLaVentanaDe2025 { anio := 2025, mes := 5, dia := 1 } := by decide

/-- [ILCE DT11] La ventana dura veinte días naturales de abril de 2025 y empieza el día 1. -/
theorem la_ventana_de_2025 :
    ventanaDeAbrilDe2025.1 = { anio := 2025, mes := 4, dia := 1 } ∧
      ventanaDeAbrilDe2025.2 = { anio := 2025, mes := 4, dia := 20 } := by
  decide

/-- [ILCE DF2] Piezas del impuesto sobre las que puede incidir la Ley de Presupuestos. -/
inductive PiezaDelImpuesto where
  /-- Ámbito objetivo. -/
  | ambitoObjetivo
  /-- Definiciones de los productos gravados. -/
  | definicionesDeLosProductos
  /-- Epígrafes en función de los cuales se determinan los tipos impositivos. -/
  | epigrafesDeLosTipos
  /-- Hecho imponible. -/
  | hechoImponible
  /-- Base imponible. -/
  | baseImponible
  /-- Periodo de liquidación y plazo de autoliquidación. -/
  | gestionDelImpuesto
  deriving Repr, DecidableEq

/-- [ILCE DF2] Las Leyes de Presupuestos de cada año podrán modificar el ámbito objetivo, las
definiciones de los productos gravados y los epígrafes en función de los cuales se determinan los tipos
impositivos; la habilitación es cerrada y no alcanza al hecho imponible, a la base ni a la gestión. -/
def PuedeLaLPGEModificar : PiezaDelImpuesto → Bool
  | .ambitoObjetivo | .definicionesDeLosProductos | .epigrafesDeLosTipos => true
  | .hechoImponible | .baseImponible | .gestionDelImpuesto => false

example : PuedeLaLPGEModificar .epigrafesDeLosTipos = true := by decide
example : PuedeLaLPGEModificar .hechoImponible = false := by decide

/-- [ILCE DF2] La habilitación presupuestaria alcanza exactamente a las tres piezas que el precepto
enumera, de modo que una Ley de Presupuestos puede cambiar el tipo sin tocar el artículo 64 septies,
pero no puede crear un hecho imponible ni una base nuevos por esa vía. -/
theorem la_lpge_solo_puede_mover_tres_piezas (pieza : PiezaDelImpuesto) :
    PuedeLaLPGEModificar pieza = true ↔
      pieza ∈ [PiezaDelImpuesto.ambitoObjetivo, .definicionesDeLosProductos, .epigrafesDeLosTipos] := by
  cases pieza <;> decide

/-- [ILCE DF2] El capítulo se aplica con efectos desde el 1 de enero de 2025. -/
def primerAnioDelILCE : Nat := 2025

/-- [ILCE DF2] El ILCE es exigible en un periodo de liquidación que empiece en 2025 o después. -/
def ExigibleElILCE (anioDeInicio : Nat) : Prop := primerAnioDelILCE ≤ anioDeInicio

instance (anio : Nat) : Decidable (ExigibleElILCE anio) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ExigibleElILCE 2025 := by decide
example : ¬ ExigibleElILCE 2024 := by decide

/-- [ILCE DF2] El impuesto no alcanza a ningún periodo anterior a 2025. -/
theorem ningun_periodo_anterior_a_2025 (anio : Nat) (h : anio ≤ 2024) : ¬ ExigibleElILCE anio := by
  unfold ExigibleElILCE primerAnioDelILCE
  omega

/-- [IDEC 19.Quince] [ILCE DF2] Los dos impuestos no empiezan el mismo año: el IDEC en 2013 y el ILCE
en 2025. -/
theorem el_idec_y_el_ilce_no_empiezan_el_mismo_anio : primerPeriodoDelIDEC ≠ primerAnioDelILCE := by
  decide

/-! ## Propuestas para el núcleo

Estas piezas no viven en `LeyEspanola/Nucleo/` porque hoy solo las usa este módulo, pero servirían a
cualquier otro que formalice plazos o repartos de recaudación:

* `MesDelAnio` y su `desplazar`, con las pruebas de que el mes desplazado sigue siendo un mes del año y
  de que el índice «año por 12 más mes, menos uno» avanza exactamente lo pedido. Encaja en
  `Nucleo/Calendario.lean`, junto a `DentroDeMeses`, que cuenta meses de fecha a fecha y no necesita
  saber el mes del año.
* `Plazo` y `DentroDelPlazo`, que expresan el plazo como «los primeros `dias` días naturales del
  `meses`-ésimo mes posterior»: es la forma en que la ley tributaria fija casi todos sus vencimientos
  ([IMIC DF9.Catorce], [IMIC DF9.Quince.1], [IMIC DF9.Veinte]).
* `Fecha` y `Fecha.anteriorA`, con `EntreDosFechas`, para las ventanas de presentación que el texto da
  con dos fechas ([ILCE DT11]).
* `repartirProporcionalmente`, que es el reparto de la recaudación entre comunidades del
  [IDEC 19.Catorce] y del [IMIC DF9.Veintiuno]. -/

end LeyEspanola.OtrosTributos.DepositosYMargenBanca
