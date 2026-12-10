import LeyEspanola.Nucleo.Calendario
import LeyEspanola.OtrosTributos.Tipos

/-!
# Código Aduanero de la Unión: deuda aduanera, valor, origen, garantía y cobro

Se formalizan las reglas comprobables del **Reglamento (UE) n.º 952/2013 del Parlamento Europeo y
del Consejo, de 9 de octubre de 2013, por el que se establece el código aduanero de la Unión**
(«CAU»), publicado en el DOUE L 269, de 10 de octubre de 2013, en la versión consolidada que resulta
de sus correcciones de errores (DO L 269 y corrección publicada el 12-01-2017). El texto se ha
consultado artículo por artículo en EUR-Lex (`CELEX:32013R0952`) y en el repositorio consolidado de
Iberley; la norma no está en `fuentes/`, que guarda el Markdown del BOE de las normas españolas,
porque el CAU es Derecho de la Unión publicado en el DOUE.

En las citas, `[CAU 77.1]` es el apartado 1 del art. 77 y `[CAU 121.1.a]` la letra a) del apartado 1
del art. 121. Los reglamentos delegado y de ejecución que desarrollan el código
(**[RD 2015/2446]** y **[RE 2015/2447]**) se citan solo como fuente de los datos que el CAU les
remite, no se formalizan.

## Qué se formaliza

* el **valor en aduana**: el valor de transacción y sus ajustes al alza ([CAU 70], [CAU 71]), los
  elementos que no se incluyen ([CAU 72]) y los métodos secundarios con su jerarquía y la inversión
  de las letras c) y d) a petición del declarante ([CAU 74]);
* el **origen**: no preferencial por obtención entera o última transformación sustancial
  ([CAU 60]), para qué medidas se exige ([CAU 59]), la prueba del origen ([CAU 61]) y el origen
  preferencial con la excepción temporal ([CAU 64]);
* el **nacimiento de la deuda aduanera** por despacho a libre práctica o importación temporal con
  exención parcial ([CAU 77]), por incumplimiento ([CAU 79]) y por exportación o perfeccionamiento
  pasivo ([CAU 81]), con el momento de nacimiento y los deudores de cada supuesto;
* la **garantía**: supuestos en que no se exige ([CAU 89.7 a 89.9]), importe de la obligatoria y de
  la facultativa ([CAU 90], [CAU 91]), formas y elección de la garantía ([CAU 92], [CAU 93]), el
  fiador ([CAU 94]) y la garantía global con su reducción o dispensa ([CAU 95]);
* el **plazo para notificar la deuda** —los «límites de la deuda aduanera» del art. 103, que la
  práctica llama prescripción—: tres años, ampliables a cinco o diez cuando el acto era perseguible
  penalmente al cometerse, con las suspensiones ([CAU 103]);
* el **plazo de pago**: diez días desde la notificación, la ampliación por control posterior y las
  causas de suspensión ([CAU 108]);
* la **devolución y condonación**: motivos ([CAU 116.1]), umbral de 10 euros ([CAU 116.2]),
  transmisión a la Comisión en cualquiera de los cuatro supuestos del apartado 3 ([CAU 116.3]),
  devolución de oficio ([CAU 116.4]), exclusión por fraude ([CAU 116.5]), intereses por ejecución
  tardía ([CAU 116.6]), restablecimiento de la deuda ([CAU 116.7]), las condiciones de cada motivo
  ([CAU 117], [CAU 118], [CAU 119], [CAU 120]), con la devolución por error del art. 119.2 cuando no
  se cumplen las del art. 117.2, y los plazos de solicitud de tres años y de un año ([CAU 121.1]), su
  prórroga por caso fortuito o fuerza mayor ([CAU 121.1, párrafo segundo]), la suspensión por recurso
  ([CAU 121.3]) y la información a la Comisión ([CAU 121.4]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), y el porcentaje se aplica truncando al céntimo inferior, como en el resto de
  módulos de `OtrosTributos`.
  Caso: un valor de transacción de 1.000 euros con un ajuste del 1 % en concepto de seguro añade
  10 euros exactos.
  Fuente: `LeyEspanola/OtrosTributos/Tipos.lean` (`euros`, `aplicarPuntosBasicos`).
* Los años y meses se cuentan con un `Calendario`: el CAU habla de «tres años» y de «tres meses» y
  no fija cuántos días son, que depende del calendario.
  Caso: con `Calendario.naturales` (un mes son 30 días) el plazo de tres meses del art. 116.6 son 90
  días y el de tres años del art. 103.1 son 1.080; con un calendario de meses de 31 días serían otros.
  Fuente: [CAU 103.1], [CAU 116.6], [CAU 121.1]; `LeyEspanola/Nucleo/Calendario.lean`.
* Los países se identifican por un número (`Pais`): el módulo no usa la nomenclatura de países ni
  la de territorios aduaneros, que el CAU deja a otras normas.
  Caso: dos transformaciones en el país 1 y en el país 2 se comparan por su número, sin que el
  modelo sepa si el 1 es un Estado miembro.
  Fuente: [CAU 60] («un solo país o territorio»), que trata el país como un dato.
* Las cuestiones de hecho se reciben como datos: si la vinculación entre comprador y vendedor
  influyó en el precio, si las mercancías eran defectuosas, si el deudor pudo detectar el error, si
  la última transformación fue económicamente justificada o si la información falsa llevó a no
  percibir los derechos exigibles. El modelo no las averigua.
  Caso: dos declaraciones con el mismo precio dan valores distintos si en una el comprador y el
  vendedor están vinculados y esa vinculación influyó en el precio; y un dato falso que no altera la
  cuota no convierte en deudor a quien lo suministró.
  Fuente: [CAU 70.3.d], [CAU 118.1], [CAU 119.1.a], [CAU 60.2], [CAU 77.3], [CAU 79.4] y
  [CAU 81.3], que remiten a la apreciación de la autoridad aduanera.

## Interpretaciones

* El orden de los métodos del art. 74 es una jerarquía cerrada: el valor de transacción del art. 70
  se intenta primero y los métodos secundarios solo si aquel no es posible; dentro de los
  secundarios, la letra que primero permita determinar el valor se aplica y las siguientes no se
  examinan, salvo la inversión de las letras c) y d) que el declarante puede pedir.
  Caso: mercancías idénticas disponibles y valor deductivo también: se aplica el de las idénticas y
  no hace falta llegar al deductivo.
  Fuente: [CAU 70.1] («la base principal»), [CAU 74.1] («se irán aplicando sucesivamente [...] hasta
  llegar a aquella que permita en primer lugar determinar dicho valor»).
* El ajuste del art. 71.2 se modela como requisito para sumar: un elemento que no se base en datos
  objetivos y cuantificables no se añade al precio.
  Caso: un canon de 5.000 euros pactado como porcentaje de la cifra de negocios futura del comprador
  no se suma; el mismo canon fijado en 5.000 euros por unidad, sí.
  Fuente: [CAU 71.2] («se basará exclusivamente en datos objetivos y cuantificables») y
  [CAU 71.3] («únicamente podrán sumarse [...] los elementos previstos en el presente artículo»).
* La última transformación del art. 60.2 es la última de la cadena de producción, no la última que
  confiera origen: si la última no es sustancial, las mercancías no adquieren el origen del país
  donde se practicó, y el modelo no retrocede a la anterior.
  Caso: tejido fabricado en el país 1 y planchado y empaquetado en el país 2 sin transformación
  sustancial: el origen no es el 2.
  Fuente: [CAU 60.2], que sitúa el origen en el país de la última transformación «sustancial,
  económicamente justificada», y [CAU 62], que remite las operaciones que no confieren origen al
  reglamento delegado ([RD 2015/2446]).
* Los diez días del art. 108.1 se cuentan desde el día siguiente a la notificación, como en el resto
  del repositorio; la otra lectura queda en `Criterios.diezDiasDePagoIncluyenElDiaDeNotificacion`.
  Caso: notificación el día 100: el pago del día 110 es puntual y el del 111, extemporáneo.
  Fuente: [CAU 108.1] («dicho plazo no sobrepasará los diez días siguientes a la notificación»);
  convención de cómputo de `LeyEspanola/Nucleo/Calendario.lean`.
* El plazo del art. 103.2 se aplica según la perseguibilidad penal en el momento de cometerse el
  acto, no según lo que después se descubra o se decida.
  Caso: un acto que en 2019 no era delito y que en 2021 se investiga como tal: el plazo de
  notificación sigue siendo de tres años.
  Fuente: [CAU 103.2] («un acto que, en el momento en que fue cometido, fuera susceptible de dar
  lugar a procedimientos judiciales penales»).
* El art. 95.2 no remite al art. 95.1: la reducción o la dispensa de la garantía global exige solo los
  criterios del art. 39, letras b) y c), y no el establecimiento en la Unión ni el uso habitual de los
  regímenes que el art. 95.1 pide para autorizar la garantía global.
  Caso: operador solvente y con control acreditados que no usa habitualmente los regímenes: la
  reducción le corresponde sin pasar por las condiciones del art. 95.1.
  Fuente: [CAU 95.2] («siempre que satisfaga los criterios establecidos en el artículo 39, letras b) y
  c)»), frente a las tres condiciones que el art. 95.1 enumera para la autorización.

## Dudas

* El art. 95.4, tal como quedó el texto consolidado, no fija el importe de la garantía global
  reducida: «será equivalente a la constitución de una garantía». El porcentaje lo fijan los actos
  de ejecución ([RE 2015/2447]), de modo que el modelo lo recibe como parámetro y no como constante.
  Caso: con un importe garantizado de 100.000 euros, un porcentaje del 30 % deja la garantía
  reducida en 30.000 y uno del 50 %, en 50.000: el módulo no elige.
  Fuente: [CAU 95.4] y considerando (39) del propio reglamento, que remite la garantía global a
  actos delegados.

## No formalizado

- [CAU 56] no formalizado: clasifica las medidas arancelarias y preferenciales; solo se usa como
  remisión del art. 59 y del art. 64, sin regla propia que decida un caso.
- [CAU 62] no formalizado: habilita a la Comisión para adoptar el acto delegado que fija las
  operaciones que confieren origen; no contiene la regla, que está en el [RD 2015/2446].
- [CAU 63] no formalizado: atribuye a la Comisión actos de ejecución sobre la prueba de origen, sin
  fijar el procedimiento.
- [CAU 64.2 a 64.5] no formalizado: determinan de qué norma (acuerdo, medida autónoma, Protocolo
  n.º 2 del Acta de adhesión de 1985, régimen de países y territorios de ultramar) salen las reglas
  de origen preferencial; el contenido de esas reglas no está en el código.
- [CAU 65] no formalizado: habilita a la Comisión para establecer las normas de origen preferencial
  de las medidas autónomas.
- [CAU 89.2, 89.4 y 89.6] no formalizado: describen qué cubre la garantía, que solo se exige respecto
  de mercancías o declaraciones determinadas, y el control que ejercen las autoridades, sin regla que
  decida un caso concreto.
- Los artículos del capítulo 3 que no se citan en este módulo (determinación del importe, contracción
  y facilidades de pago distintas de la prórroga del art. 108.1) no se formalizan: el módulo recibe el
  importe notificado y el día de la notificación como datos.
- [CAU 108.2] no formalizado: remite a las facilidades de pago de los arts. 110 a 112, fuera de este
  módulo.
- [CAU 112] no formalizado: fija el tipo de interés que el art. 116.6 toma prestado; el módulo precisa
  desde cuándo corren los intereses y deja fuera el tipo, que es el del art. 112.
- [CAU 116.3, párrafo segundo] no formalizado: exime de la transmisión a la Comisión cuando ya hay
  decisión o examen sobre un caso comparable; es una regla de tramitación sin cuantía.
- [CAU 116.7, párrafo segundo] no formalizado: ordena reembolsar los intereses del art. 116.6 cuando
  la deuda restablecida vuelve a ser exigible; no fija importe ni plazo propio.
- [CAU 118.4] no formalizado: permite incluir las mercancías en otro régimen en lugar de sacarlas
  del territorio aduanero; es una autorización potestativa sin condición numérica.

Nota: el módulo no está importado desde `LeyEspanola.lean`, de modo que `lake build LeyEspanola` no
lo compila; se comprueba con `lake env lean LeyEspanola/OtrosTributos/CodigoAduaneroUnion.lean`.
-/

namespace LeyEspanola.OtrosTributos.CodigoAduaneroUnion

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 108.1: «no sobrepasará los diez días siguientes a la notificación», ¿se cuenta el día de
  la notificación (`true`) o se empieza a contar el día siguiente (`false`, lectura adoptada)?
  Caso: notificación el día 100: con `false` el último día de pago es el 110 y con `true`, el 109.
  Fuente: [CAU 108.1]; convención de cómputo «desde el día siguiente» de
  `LeyEspanola/Nucleo/Calendario.lean`. -/
  diezDiasDePagoIncluyenElDiaDeNotificacion : Bool := false

/-! ## Valor en aduana ([CAU 70], [CAU 71], [CAU 72]) -/

/-- [CAU 71.1], [CAU 72] Conceptos que pueden presentarse al determinar el valor en aduana: los que
se suman al precio y los que no se incluyen. -/
inductive Concepto where
  /-- [CAU 72.e] Comisión de compra: no se suma, aunque el art. 71.1.a) sume las comisiones. -/
  | comisionDeCompra
  /-- [CAU 71.1.a.i)] Comisiones y gastos de corretaje, salvo las de compra. -/
  | comisionDeVentaYCorretaje
  /-- [CAU 71.1.a.ii)] Envases que forman un todo con la mercancía. -/
  | envases
  /-- [CAU 71.1.a.iii)] Embalaje, mano de obra y materiales. -/
  | embalaje
  /-- [CAU 71.1.b)] Bienes y servicios aportados por el comprador. -/
  | bienesAportadosPorElComprador
  /-- [CAU 71.1.c)] Cánones y derechos de licencia condición de la venta. -/
  | canonesYLicencias
  /-- [CAU 71.1.d)] Parte del producto de la reventa que revierte al vendedor. -/
  | reversionDeLaReventa
  /-- [CAU 71.1.e.i)] Transporte hasta el lugar de introducción en la Unión. -/
  | transporteHastaLaUnion
  /-- [CAU 71.1.e.i)] Seguro hasta el lugar de introducción en la Unión. -/
  | seguroHastaLaUnion
  /-- [CAU 71.1.e.ii)] Carga y manipulación asociadas al transporte. -/
  | cargaYManipulacion
  /-- [CAU 72.a)] Transporte posterior a la entrada en el territorio aduanero. -/
  | transporteDespuesDeLaEntrada
  /-- [CAU 72.b)] Construcción, instalación, montaje, mantenimiento o asistencia técnica posteriores. -/
  | construccionYMontaje
  /-- [CAU 72.c)] Intereses de un acuerdo escrito de financiación de la compra. -/
  | interesesDeFinanciacion
  /-- [CAU 72.d)] Derechos de reproducción en la Unión. -/
  | derechosDeReproduccion
  /-- [CAU 72.f)] Derechos de importación y otros gravámenes pagaderos en la Unión. -/
  | derechosDeImportacionYUOtrosGravamenes
  /-- [CAU 72.g)] Derecho de distribución o reventa que no es condición de la venta. -/
  | derechoDeDistribucionOReventa
  deriving Repr, DecidableEq

/-- [CAU 71.1] ¿Se suma este concepto al precio realmente pagado o por pagar? Los del art. 72 no se
incluyen y la comisión de compra queda excluida por el propio art. 71.1.a.i). -/
def seSumaAlPrecio : Concepto → Bool
  | .comisionDeCompra => false
  | .comisionDeVentaYCorretaje => true
  | .envases => true
  | .embalaje => true
  | .bienesAportadosPorElComprador => true
  | .canonesYLicencias => true
  | .reversionDeLaReventa => true
  | .transporteHastaLaUnion => true
  | .seguroHastaLaUnion => true
  | .cargaYManipulacion => true
  | .transporteDespuesDeLaEntrada => false
  | .construccionYMontaje => false
  | .interesesDeFinanciacion => false
  | .derechosDeReproduccion => false
  | .derechosDeImportacionYUOtrosGravamenes => false
  | .derechoDeDistribucionOReventa => false

/-- [CAU 71.2] Un elemento del art. 71: su importe y si se apoya en datos objetivos y cuantificables. -/
structure Ajuste where
  /-- Concepto de que se trata. -/
  concepto : Concepto
  /-- Importe del elemento. -/
  importe : Centimos
  /-- [CAU 71.2] ¿Se apoya exclusivamente en datos objetivos y cuantificables? -/
  objetivoYCuantificable : Bool := true
  deriving Repr, DecidableEq

/-- [CAU 71.2] El ajuste se computa solo si el concepto se suma y el dato es objetivo y
cuantificable. -/
def seComputa (a : Ajuste) : Bool :=
  seSumaAlPrecio a.concepto && a.objetivoYCuantificable

/-- [CAU 70.3.a)] Restricciones a la utilización o disposición de las mercancías por el comprador. -/
inductive Restriccion where
  /-- No hay más restricciones que las del art. 70.3.a). -/
  | ninguna
  /-- [CAU 70.3.a.i)] Impuestas o exigidas por las normas o las autoridades públicas de la Unión. -/
  | impuestaPorLasNormas
  /-- [CAU 70.3.a.ii)] Limitación de la zona geográfica de reventa. -/
  | limitacionGeografica
  /-- [CAU 70.3.a.iii)] Restricción que no afecta sustancialmente al valor. -/
  | noAfectaSustancialmenteAlValor
  /-- Restricción que afecta sustancialmente al valor y no está amparada por el art. 70.3.a). -/
  | afectaSustancialmenteAlValor
  deriving Repr, DecidableEq

/-- [CAU 70.3.a)] Las tres restricciones admitidas y la ausencia de restricción no impiden aplicar el
valor de transacción. -/
def admiteElValor : Restriccion → Bool
  | .ninguna => true
  | .impuestaPorLasNormas => true
  | .limitacionGeografica => true
  | .noAfectaSustancialmenteAlValor => true
  | .afectaSustancialmenteAlValor => false

/-- [CAU 70.3] Condiciones para aplicar el valor de transacción. -/
structure Condiciones where
  /-- [CAU 70.3.a)] Restricciones a la utilización o disposición de las mercancías. -/
  restriccion : Restriccion := .ninguna
  /-- [CAU 70.3.b)] ¿La venta o el precio están sujetos a condiciones que impiden determinarlo? -/
  ventaOPrecioSujetosACondiciones : Bool := false
  /-- [CAU 70.3.c)] ¿El beneficio de la reventa revierte en el vendedor sin poder ajustarse? -/
  reversionSinAjuste : Bool := false
  /-- [CAU 70.3.d)] ¿Hay vinculación entre comprador y vendedor y esta influye en el precio? -/
  vinculacionInfluyeEnElPrecio : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 70.3] Se aplica el valor de transacción si se cumplen las cuatro condiciones. -/
def admiteElValorDeTransaccion (c : Condiciones) : Bool :=
  admiteElValor c.restriccion && !c.ventaOPrecioSujetosACondiciones && !c.reversionSinAjuste &&
    !c.vinculacionInfluyeEnElPrecio

/-- [CAU 70.2] Precio realmente pagado o por pagar: el pago total al vendedor o a un tercero en
favor del vendedor, con los ajustes del art. 71 que se computen. -/
structure Transaccion where
  /-- Pago total efectuado o por efectuar al vendedor o a un tercero en favor del vendedor. -/
  precioPagado : Centimos
  /-- Elementos del art. 71 invocados por el declarante. -/
  ajustes : List Ajuste := []
  /-- [CAU 70.3] Condiciones del valor de transacción. -/
  condiciones : Condiciones := {}
  deriving Repr

/-- Suma de los ajustes que se computan. -/
def totalAjustes (t : Transaccion) : Centimos :=
  (t.ajustes.filter seComputa).foldl (fun acc a => acc + a.importe) 0

/-- [CAU 70.1] Valor de transacción: el precio, ajustado en su caso con los elementos del art. 71. -/
def valorDeTransaccion (t : Transaccion) : Centimos :=
  t.precioPagado + totalAjustes t

/-- [CAU 70.1] El valor de transacción es la base principal siempre que se cumplan las condiciones del
art. 70.3; si no, hay que acudir al art. 74. -/
def hayValorDeTransaccion (t : Transaccion) : Bool :=
  admiteElValorDeTransaccion t.condiciones

example : seSumaAlPrecio .comisionDeCompra = false := by decide
example : seSumaAlPrecio .comisionDeVentaYCorretaje = true := by decide
example : seSumaAlPrecio .transporteHastaLaUnion = true := by decide
example : seSumaAlPrecio .transporteDespuesDeLaEntrada = false := by decide
example : seSumaAlPrecio .interesesDeFinanciacion = false := by decide

-- Sin ajustes, el valor de transacción es el precio.
example : valorDeTransaccion { precioPagado := euros 1000 } = euros 1000 := by decide

-- Un ajuste no objetivo y cuantificable no se suma ([CAU 71.2]).
example :
    valorDeTransaccion
        { precioPagado := euros 1000
          ajustes := [{ concepto := .canonesYLicencias, importe := euros 50,
                        objetivoYCuantificable := false }] } =
      euros 1000 := by decide

-- Una comisión de compra no se suma aunque el declarante la invoque ([CAU 72.e]).
example :
    valorDeTransaccion
        { precioPagado := euros 1000
          ajustes := [{ concepto := .comisionDeCompra, importe := euros 100 }] } =
      euros 1000 := by decide

-- Ajuste por seguro y flete: 1.000 + 200 de transporte + 50 de seguro.
example :
    valorDeTransaccion
        { precioPagado := euros 1000
          ajustes :=
            [{ concepto := .transporteHastaLaUnion, importe := euros 200 },
             { concepto := .seguroHastaLaUnion, importe := euros 50 }] } =
      euros 1250 := by decide

-- Vinculación que influye en el precio: no hay valor de transacción ([CAU 70.3.d]).
example :
    hayValorDeTransaccion { precioPagado := euros 1000,
                             condiciones := { vinculacionInfluyeEnElPrecio := true } } =
      false := by decide

-- Vinculación que no influye: sí lo hay.
example :
    hayValorDeTransaccion { precioPagado := euros 1000,
                             condiciones := { vinculacionInfluyeEnElPrecio := false } } =
      true := by decide

-- Una restricción geográfica admitida no impide aplicar el valor de transacción.
example :
    hayValorDeTransaccion
        { precioPagado := euros 1000, condiciones := { restriccion := .limitacionGeografica } } =
      true := by decide

-- Una restricción que afecta sustancialmente al valor lo impide ([CAU 70.3.a]).
example :
    hayValorDeTransaccion
        { precioPagado := euros 1000,
          condiciones := { restriccion := .afectaSustancialmenteAlValor } } =
      false := by decide

theorem totalAjustes_sinAjustes (precio : Centimos) :
    totalAjustes { precioPagado := precio, ajustes := [] } = 0 := rfl

/-- [CAU 71.2] Un ajuste excluido por el art. 72 no altera el valor de transacción. -/
theorem ajusteExcluidoNoAlteraElValor (precio : Centimos) (a : Ajuste)
    (h : seSumaAlPrecio a.concepto = false) :
    valorDeTransaccion { precioPagado := precio, ajustes := [a] } = precio := by
  have hc : seComputa a = false := by
    unfold seComputa
    rw [h]
    rfl
  unfold valorDeTransaccion totalAjustes
  simp [hc]

/-- [CAU 71.3] Solo se suman los elementos del art. 71: si ninguno de los invocados se computa, el
valor es el precio. -/
theorem sinElementosComputablesElValorEsElPrecio (t : Transaccion)
    (h : t.ajustes.filter seComputa = []) :
    valorDeTransaccion t = t.precioPagado := by
  unfold valorDeTransaccion totalAjustes
  simp [h]

/-! ## Métodos secundarios de valoración ([CAU 74]) -/

/-- [CAU 74] Métodos de determinación del valor en aduana, en el orden en que se intentan. -/
inductive Metodo where
  /-- [CAU 70] Valor de transacción de las mercancías que se valoran. -/
  | valorDeTransaccion
  /-- [CAU 74.2.a)] Valor de transacción de mercancías idénticas. -/
  | mercanciasIdenticas
  /-- [CAU 74.2.b)] Valor de transacción de mercancías similares. -/
  | mercanciasSimilares
  /-- [CAU 74.2.c)] Valor deductivo, a partir del precio unitario de reventa en la Unión. -/
  | valorDeductivo
  /-- [CAU 74.2.d)] Valor calculado, a partir del coste de producción. -/
  | valorCalculado
  /-- [CAU 74.3] Último recurso, con medios razonables. -/
  | ultimoRecurso
  deriving Repr, DecidableEq

/-- [CAU 74.1] Orden de las letras a) a d) del art. 74.2. La inversión de las letras c) y d) solo se
produce si el declarante lo solicita. -/
def ordenDel74 (invierteElDeclarante : Bool) : List Metodo :=
  if invierteElDeclarante then
    [.mercanciasIdenticas, .mercanciasSimilares, .valorCalculado, .valorDeductivo]
  else
    [.mercanciasIdenticas, .mercanciasSimilares, .valorDeductivo, .valorCalculado]

/-- [CAU 70.1], [CAU 74.1], [CAU 74.3] Método aplicable: el valor de transacción si es posible; si no,
el primero del art. 74.2 que permita determinar el valor; y solo si ninguno lo permite, el último
recurso del art. 74.3. -/
def metodoAplicable (disponible : Metodo → Bool) (invierteElDeclarante : Bool) : Metodo :=
  if disponible .valorDeTransaccion then
    .valorDeTransaccion
  else
    match (ordenDel74 invierteElDeclarante).find? disponible with
    | some m => m
    | none => .ultimoRecurso

/-- [CAU 74.1] La inversión no añade ni quita métodos: solo cambia el orden de las letras c) y d). -/
theorem ordenDel74_sinInversion :
    ordenDel74 false =
      [.mercanciasIdenticas, .mercanciasSimilares, .valorDeductivo, .valorCalculado] := rfl

/-- [CAU 74.1] Con la solicitud del declarante, el valor calculado se intenta antes que el deductivo. -/
theorem ordenDel74_conInversion :
    ordenDel74 true =
      [.mercanciasIdenticas, .mercanciasSimilares, .valorCalculado, .valorDeductivo] := rfl

/-- [CAU 70.1] Si el valor de transacción es posible, no se examina ningún método secundario. -/
theorem primeroElValorDeTransaccion (disponible : Metodo → Bool) (invierteElDeclarante : Bool)
    (h : disponible .valorDeTransaccion = true) :
    metodoAplicable disponible invierteElDeclarante = .valorDeTransaccion := by
  unfold metodoAplicable
  rw [h]
  rfl

/-- [CAU 74.1] Si no hay valor de transacción y las mercancías idénticas lo permiten, se aplica ese
método y no se llega a los demás. -/
theorem luegoLasMercanciasIdenticas (disponible : Metodo → Bool) (invierteElDeclarante : Bool)
    (h70 : disponible .valorDeTransaccion = false) (hId : disponible .mercanciasIdenticas = true) :
    metodoAplicable disponible invierteElDeclarante = .mercanciasIdenticas := by
  unfold metodoAplicable
  rw [h70]
  cases invierteElDeclarante <;> simp [ordenDel74, hId]

/-- [CAU 74.1] Si no hay valor de transacción, el orden invertido cambia el método cuando solo están
disponibles el deductivo y el calculado. -/
theorem laInversionDecideEntreDeductivoYCalculado
    (disponible : Metodo → Bool) (h70 : disponible .valorDeTransaccion = false)
    (hid : disponible .mercanciasIdenticas = false) (hsim : disponible .mercanciasSimilares = false)
    (hcal : disponible .valorCalculado = true) (hded : disponible .valorDeductivo = true) :
    metodoAplicable disponible false = .valorDeductivo ∧
      metodoAplicable disponible true = .valorCalculado := by
  constructor
  · unfold metodoAplicable
    rw [h70]
    simp [ordenDel74, hid, hsim, hded]
  · unfold metodoAplicable
    rw [h70]
    simp [ordenDel74, hid, hsim, hcal]

/-- [CAU 74.3] El último recurso solo se aplica cuando ni el valor de transacción ni ninguno de los
métodos del art. 74.2 permiten determinar el valor. -/
theorem ultimoRecursoSoloSiNingunoSirve (disponible : Metodo → Bool)
    (invierteElDeclarante : Bool) (h70 : disponible .valorDeTransaccion = false)
    (h : ∀ m ∈ ordenDel74 invierteElDeclarante, disponible m = false) :
    metodoAplicable disponible invierteElDeclarante = .ultimoRecurso := by
  unfold metodoAplicable
  rw [h70]
  simp
  have hnone : (ordenDel74 invierteElDeclarante).find? disponible = none := by
    apply List.find?_eq_none.mpr
    intro m hm
    simp [h m hm]
  rw [hnone]

-- A la vista de la tabla, el valor calculado solo se intenta en último lugar sin la solicitud.
example :
    metodoAplicable (fun m => m == .valorDeductivo || m == .valorCalculado) false =
      .valorDeductivo := by decide
example :
    metodoAplicable (fun m => m == .valorDeductivo || m == .valorCalculado) true =
      .valorCalculado := by decide
-- Con mercancías idénticas disponibles no se llega al valor calculado.
example :
    metodoAplicable (fun m => m == .mercanciasIdenticas || m == .valorCalculado) false =
      .mercanciasIdenticas := by decide
-- Sin ningún método disponible se aplica el último recurso.
example : metodoAplicable (fun _ => false) false = .ultimoRecurso := by decide

/-! ## Origen de las mercancías ([CAU 59], [CAU 60], [CAU 61], [CAU 64]) -/

/-- País o territorio, identificado por un número. -/
abbrev Pais := Nat

/-- [CAU 59] Medidas para las que se determina el origen no preferencial. -/
inductive Medida where
  /-- [CAU 59.a)] Arancel aduanero común. -/
  | arancelAduaneroComun
  /-- [CAU 56.2.d) y e)] Medida arancelaria preferencial: no exige origen no preferencial. -/
  | medidaArancelariaPreferencial
  /-- [CAU 59.b)] Medida no arancelaria de la Unión. -/
  | medidaNoArancelaria
  /-- [CAU 59.c)] Otra medida de la Unión relacionada con el origen. -/
  | otraMedidaDeLaUnion
  deriving Repr, DecidableEq

/-- [CAU 59] El origen no preferencial se determina para el arancel común, las medidas no arancelarias
y las demás medidas de la Unión, pero no para las medidas preferenciales, que se rigen por el
art. 64. -/
def exigeOrigenNoPreferencial : Medida → Bool
  | .arancelAduaneroComun => true
  | .medidaArancelariaPreferencial => false
  | .medidaNoArancelaria => true
  | .otraMedidaDeLaUnion => true

/-- [CAU 60.2] Transformación o elaboración practicada en un país. -/
structure Transformacion where
  /-- País donde se practica. -/
  pais : Pais
  /-- [CAU 60.2] ¿Es económicamente justificada? -/
  economicamenteJustificada : Bool := true
  /-- [CAU 60.2] ¿Se efectúa en una empresa equipada a tal efecto? -/
  empresaEquipada : Bool := true
  /-- [CAU 60.2] ¿Conduce a un producto nuevo o a un grado de fabricación importante? -/
  productoNuevoOEtapaImportante : Bool := true
  deriving Repr, DecidableEq

/-- [CAU 60.2] Una transformación confiere origen si es sustancial, económicamente justificada y se
practica en una empresa equipada a tal efecto. -/
def confiereOrigen (t : Transformacion) : Bool :=
  t.economicamenteJustificada && t.empresaEquipada && t.productoNuevoOEtapaImportante

/-- [CAU 60] Producción de las mercancías: el país donde se obtuvieron enteramente o la cadena de
transformaciones que sufrieron. -/
structure Produccion where
  /-- [CAU 60.1] País donde las mercancías se obtuvieron enteramente, si es el caso. -/
  paisDeObtencionEntera : Option Pais := none
  /-- [CAU 60.2] Transformaciones, en el orden en que se practicaron. -/
  transformaciones : List Transformacion := []
  deriving Repr

/-- [CAU 60.2] Última transformación de la cadena. -/
def ultimaTransformacion (p : Produccion) : Option Transformacion :=
  p.transformaciones.reverse.head?

/-- [CAU 60.1] Si las mercancías se obtuvieron enteramente en un país, su origen es ese país, sin que
importen las transformaciones posteriores. -/
def origenPorObtencionEntera (q : Pais) : Option Pais := some q

/-- [CAU 60] Origen no preferencial: el país de obtención entera o, si la producción interviene en
más de un país, el de la última transformación sustancial. -/
def origenNoPreferencial (p : Produccion) : Option Pais :=
  match p.paisDeObtencionEntera with
  | some q => origenPorObtencionEntera q
  | none =>
    match ultimaTransformacion p with
    | some t => if confiereOrigen t then some t.pais else none
    | none => none

/-- [CAU 60] ¿Tienen origen no preferencial las mercancías? -/
def tieneOrigen (p : Produccion) : Bool := (origenNoPreferencial p).isSome

-- El arancel común exige origen no preferencial; la medida preferencial, no ([CAU 59]).
example : exigeOrigenNoPreferencial .arancelAduaneroComun = true := by decide
example : exigeOrigenNoPreferencial .medidaArancelariaPreferencial = false := by decide

-- Sin obtención entera ni transformación sustancial no hay origen ([CAU 60]).
example : tieneOrigen {} = false := by decide
example : tieneOrigen { paisDeObtencionEntera := some 1 } = true := by decide

-- Obtención entera: origen del país donde se obtuvieron.
example :
    origenNoPreferencial { paisDeObtencionEntera := some 3 } = some 3 := by decide

-- Dos transformaciones sustanciales: manda la última ([CAU 60.2]).
example :
    origenNoPreferencial
        { transformaciones := [{ pais := 1 }, { pais := 2 }] } = some 2 := by decide

-- La última transformación no es sustancial: no hay origen en ese país.
example :
    origenNoPreferencial
        { transformaciones := [{ pais := 1 }, { pais := 2, productoNuevoOEtapaImportante := false }] } =
      none := by decide

-- Transformación no justificada económicamente: no confiere origen ([CAU 60.2]).
example :
    origenNoPreferencial
        { transformaciones := [{ pais := 4, economicamenteJustificada := false }] } = none := by decide

-- Empresa no equipada: no confiere origen ([CAU 60.2]).
example :
    origenNoPreferencial { transformaciones := [{ pais := 4, empresaEquipada := false }] } =
      none := by decide

/-- [CAU 60.1] Las mercancías obtenidas enteramente en un país tienen su origen en ese país. -/
theorem obtencionEnteraDaElOrigen (q : Pais) (t : List Transformacion) :
    origenNoPreferencial { paisDeObtencionEntera := some q, transformaciones := t } = some q := rfl

/-- [CAU 60.2] Manda la última transformación, no la primera. -/
theorem laUltimaTransformacionManda (t1 t2 : Transformacion) (h : confiereOrigen t2 = true) :
    origenNoPreferencial { transformaciones := [t1, t2] } = some t2.pais := by
  have ht : ultimaTransformacion { transformaciones := [t1, t2] } = some t2 := rfl
  unfold origenNoPreferencial
  simp [ht, h]

/-- [CAU 60.2] Si la última transformación no es sustancial, las mercancías no adquieren el origen del
país donde se practicó. -/
theorem transformacionNoSustancialNoDaOrigen (p : Produccion) (t : Transformacion)
    (hEnt : p.paisDeObtencionEntera = none) (hUlt : ultimaTransformacion p = some t)
    (hNo : confiereOrigen t = false) : origenNoPreferencial p = none := by
  unfold origenNoPreferencial
  rw [hEnt]
  simp only
  rw [hUlt]
  simp [hNo]

/-- [CAU 61.1] Documento con que el declarante acredita el origen. -/
inductive PruebaDeOrigen where
  /-- Certificado de origen expedido por la autoridad del país de origen. -/
  | certificadoDeOrigen
  /-- Declaración del exportador. -/
  | declaracionDelExportador
  /-- Cualquier otro documento admitido por la legislación aduanera. -/
  | otroDocumento
  /-- No se aporta prueba alguna. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [CAU 61.1] ¿Se acredita el origen con esta prueba? -/
def acreditaElOrigen (p : PruebaDeOrigen) : Bool := p != .ninguna

/-- [CAU 61.2] Prueba complementaria exigible cuando hay dudas razonables sobre la prueba aportada. -/
def procedePruebaComplementaria (dudasRazonables : Bool) : Bool := dudasRazonables

/-- [CAU 61.1], [CAU 61.2] El origen queda acreditado si se aporta una prueba y, habiendo dudas
razonables, se atiende además la prueba complementaria que exijan las autoridades. -/
def OrigenAcreditado (prueba : PruebaDeOrigen) (dudasRazonables pruebaComplementaria : Bool) : Prop :=
  acreditaElOrigen prueba = true →
    procedePruebaComplementaria dudasRazonables = true → pruebaComplementaria = true

instance (prueba : PruebaDeOrigen) (dudasRazonables pruebaComplementaria : Bool) :
    Decidable (OrigenAcreditado prueba dudasRazonables pruebaComplementaria) :=
  inferInstanceAs (Decidable (_ → _ → _))

example : acreditaElOrigen .certificadoDeOrigen = true := by decide
example : acreditaElOrigen .ninguna = false := by decide
example : procedePruebaComplementaria true = true := by decide

-- Sin dudas razonables basta la prueba aportada ([CAU 61.1]).
example : OrigenAcreditado .declaracionDelExportador false false := by decide
-- Con dudas razonables y sin prueba complementaria, el origen no queda acreditado ([CAU 61.2]).
example : ¬ OrigenAcreditado .certificadoDeOrigen true false := by decide
-- Con dudas razonables y prueba complementaria, sí.
example : OrigenAcreditado .certificadoDeOrigen true true := by decide

/-- [CAU 61.2] Con dudas razonables, una prueba sin complemento no acredita el origen. -/
theorem conDudasHaceFaltaPruebaComplementaria (p : PruebaDeOrigen)
    (h : acreditaElOrigen p = true) :
    ¬ OrigenAcreditado p true false := by
  intro hc
  have := hc h rfl
  exact Bool.false_ne_true this

/-- [CAU 64.1] Las mercancías se acogen a las medidas preferenciales si cumplen las normas de origen
preferencial que les son aplicables. -/
def TieneDerechoAlTratoPreferencial (cumpleLasNormasPreferenciales : Bool) : Prop :=
  cumpleLasNormasPreferenciales = true

instance (b : Bool) : Decidable (TieneDerechoAlTratoPreferencial b) :=
  inferInstanceAs (Decidable (_ = true))

/-- [CAU 64.6] Excepción temporal a las normas de origen preferencial de las medidas autónomas. -/
structure ExcepcionTemporal where
  /-- País o territorio beneficiario. -/
  paisBeneficiario : Pais
  /-- [CAU 64.6.a)] Factores que impiden temporalmente cumplir las normas. -/
  imposibilidadTemporal : Bool := false
  /-- [CAU 64.6.b)] Necesidad de un período de preparación. -/
  periodoDePreparacion : Bool := false
  /-- [CAU 64.6] La solicitud se presenta por escrito con los motivos y los documentos. -/
  solicitudEscrita : Bool := false
  /-- [CAU 64.6] La excepción se limita a la duración de los efectos o al plazo de preparación. -/
  limitadaALosEfectos : Bool := true
  /-- [CAU 64.6] El beneficiario asume los requisitos de información y gestión de cantidades. -/
  asumeLosRequisitosDeInformacion : Bool := true
  deriving Repr, DecidableEq

/-- [CAU 64.6] Procede la excepción temporal si hay uno de los dos motivos, la solicitud es escrita y
se aceptan la limitación temporal y los requisitos de información. -/
def procedeExcepcionTemporal (e : ExcepcionTemporal) : Bool :=
  (e.imposibilidadTemporal || e.periodoDePreparacion) && e.solicitudEscrita &&
    e.limitadaALosEfectos && e.asumeLosRequisitosDeInformacion

example : TieneDerechoAlTratoPreferencial true := by decide
example : ¬ TieneDerechoAlTratoPreferencial false := by decide

example :
    procedeExcepcionTemporal
        { paisBeneficiario := 1, imposibilidadTemporal := true, solicitudEscrita := true } =
      true := by decide
example :
    procedeExcepcionTemporal { paisBeneficiario := 1, solicitudEscrita := true } = false := by decide
example :
    procedeExcepcionTemporal { paisBeneficiario := 1, periodoDePreparacion := true } = false := by decide

/-- [CAU 64.6] Sin motivo del apartado 6, no procede excepción temporal alguna. -/
theorem sinMotivoNoHayExcepcion (e : ExcepcionTemporal) (h1 : e.imposibilidadTemporal = false)
    (h2 : e.periodoDePreparacion = false) : procedeExcepcionTemporal e = false := by
  unfold procedeExcepcionTemporal
  rw [h1, h2]
  rfl

/-- [CAU 64.1] Sin cumplir las normas de origen preferencial no hay derecho al trato preferencial. -/
theorem sinNormasNoHayTratoPreferencial (b : Bool) (h : b = false) :
    ¬ TieneDerechoAlTratoPreferencial b := by
  intro hc
  unfold TieneDerechoAlTratoPreferencial at hc
  rw [h] at hc
  exact Bool.false_ne_true hc

/-! ## Nacimiento de la deuda aduanera ([CAU 77], [CAU 79], [CAU 81]) -/

/-- [CAU 5.16] Regímenes aduaneros y demás situaciones a que pueden acogerse las mercancías. -/
inductive Regimen where
  /-- [CAU 77.1.a)] Despacho a libre práctica. -/
  | despachoALibrePractica
  /-- [CAU 77.1.a)] Despacho a libre práctica con arreglo a las disposiciones del destino final. -/
  | despachoALibrePracticaConDestinoFinal
  /-- [CAU 77.1.b)] Importación temporal con exención parcial de derechos de importación. -/
  | importacionTemporalExencionParcial
  /-- [CAU 81.1] Régimen de exportación. -/
  | exportacion
  /-- [CAU 81.1] Régimen de perfeccionamiento pasivo. -/
  | perfeccionamientoPasivo
  /-- [CAU 237 y ss.] Depósito aduanero: no hace nacer la deuda por el art. 77. -/
  | depositoAduanero
  /-- [CAU 226 y ss.] Tránsito de la Unión. -/
  | transitoDeLaUnion
  /-- [CAU 256 y ss.] Perfeccionamiento activo. -/
  | perfeccionamientoActivo
  deriving Repr, DecidableEq

/-- [CAU 77.1] La deuda aduanera de importación nace con el despacho a libre práctica, incluso el
destino final, y con la importación temporal con exención parcial. -/
def naceDeudaDeImportacion : Regimen → Bool
  | .despachoALibrePractica => true
  | .despachoALibrePracticaConDestinoFinal => true
  | .importacionTemporalExencionParcial => true
  | _ => false

/-- [CAU 81.1] La deuda aduanera de exportación nace al incluir las mercancías sujetas a derechos de
exportación en el régimen de exportación o en el de perfeccionamiento pasivo. -/
def naceDeudaDeExportacion : Regimen → Bool
  | .exportacion => true
  | .perfeccionamientoPasivo => true
  | _ => false

/-- [CAU 77.2] [CAU 81.2] Momento en que nace la deuda aduanera. -/
inductive Momento where
  /-- [CAU 77.2], [CAU 81.2] Admisión de la declaración en aduana. -/
  | admisionDeLaDeclaracion
  /-- [CAU 79.2.a)] Incumplimiento o cese del cumplimiento de la obligación. -/
  | incumplimientoDeLaObligacion
  deriving Repr, DecidableEq

/-- [CAU 77.2], [CAU 81.2] Por despacho a libre práctica, importación temporal con exención parcial,
exportación o perfeccionamiento pasivo, la deuda nace con la admisión de la declaración. -/
def momentoDeLosArts77y81 : Momento := .admisionDeLaDeclaracion

/-- [CAU 79.2] Por incumplimiento, la deuda nace cuando se incumple la obligación o, si la declaración
ya se había admitido y después se comprueba que faltaba una condición, en el momento de su
admisión. -/
def momentoDel79 (condicionIncumplidaAlAdmitirseLaDeclaracion : Bool) : Momento :=
  if condicionIncumplidaAlAdmitirseLaDeclaracion then .admisionDeLaDeclaracion
  else .incumplimientoDeLaObligacion

/-- [CAU 79.1] Obligación cuyo incumplimiento hace nacer la deuda aduanera de importación. -/
inductive ObligacionIncumplida where
  /-- [CAU 79.1.a)] Introducción, retirada de la vigilancia, circulación, transformación, depósito,
  depósito temporal, importación temporal o disposición de las mercancías. -/
  | introduccionVigilanciaOCirculacion
  /-- [CAU 79.1.b)] Destino final de las mercancías. -/
  | destinoFinal
  /-- [CAU 79.1.c)] Condición de inclusión en el régimen o de la exención o reducción por destino final. -/
  | condicionDeInclusionODeExencion
  deriving Repr, DecidableEq

/-- Posición de una persona en el hecho que origina la deuda aduanera. -/
structure Persona where
  /-- [CAU 77.3], [CAU 81.3] Es el declarante. -/
  esDeclarante : Bool := false
  /-- [CAU 77.3], [CAU 81.3] Hay representación indirecta. -/
  representacionIndirecta : Bool := false
  /-- [CAU 77.3], [CAU 81.3] La declaración se efectúa por su cuenta: es la persona por cuya cuenta se
  hace la declaración en la representación indirecta. -/
  declaracionPorSuCuenta : Bool := false
  /-- [CAU 77.3], [CAU 79.4], [CAU 81.3] Suministró la información requerida para la declaración. -/
  suministroInformacion : Bool := false
  /-- [CAU 77.3], [CAU 79.4], [CAU 81.3] Sabía o debía razonablemente haber sabido que era falsa. -/
  sabiaQueEraFalsa : Bool := false
  /-- [CAU 77.3], [CAU 79.4], [CAU 81.3] La información falsa lleva a no percibir la totalidad o parte
  de los derechos exigibles. -/
  laInformacionEvitoLaPercepcion : Bool := false
  /-- [CAU 79.3.a)] Se le había exigido el cumplimiento de la obligación incumplida. -/
  obligadoAlCumplimiento : Bool := false
  /-- [CAU 79.3.b)] Actuó por cuenta del obligado o participó en el acto del incumplimiento. -/
  actuoPorCuentaOParticipo : Bool := false
  /-- [CAU 79.3.b), 79.3.c)] Sabía o debía razonablemente haber sabido del incumplimiento. -/
  sabiaDelIncumplimiento : Bool := false
  /-- [CAU 79.3.c)] Adquirió o poseyó las mercancías. -/
  adquirioOPoseyo : Bool := false
  /-- [CAU 79.4] Debe cumplir las condiciones de inclusión en el régimen o de la exención. -/
  debeCumplirLasCondiciones : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 77.3] Deudor de la deuda del art. 77: el declarante; en representación indirecta, también la
persona por cuya cuenta se hace la declaración; y quien suministró información falsa que llevó a no
percibir la totalidad o parte de los derechos exigibles, sabiéndolo o debiendo saberlo. -/
def deudor77 (p : Persona) : Bool :=
  p.esDeclarante || (p.representacionIndirecta && p.declaracionPorSuCuenta) ||
    (p.suministroInformacion && p.sabiaQueEraFalsa && p.laInformacionEvitoLaPercepcion)

/-- [CAU 79.3] Deudores en los supuestos de las letras a) y b) del art. 79.1: el obligado al
cumplimiento, quien sabiendo del incumplimiento actuó por cuenta del obligado o participó en el acto y
quien, sabiéndolo, adquirió o poseyó las mercancías. -/
def deudor79LetrasAyB (p : Persona) : Bool :=
  p.obligadoAlCumplimiento ||
    (p.sabiaDelIncumplimiento && p.actuoPorCuentaOParticipo) ||
      (p.sabiaDelIncumplimiento && p.adquirioOPoseyo)

/-- [CAU 79.4] Deudor en el supuesto de la letra c) del art. 79.1: quien debe cumplir las condiciones y,
cuando la información falsa conduzca a no percibir los derechos exigibles y la conociera, también quien
la suministró. -/
def deudor79LetraC (p : Persona) : Bool :=
  p.debeCumplirLasCondiciones ||
    (p.suministroInformacion && p.sabiaQueEraFalsa && p.laInformacionEvitoLaPercepcion)

/-- [CAU 79.3], [CAU 79.4] Deudor según la obligación incumplida: la letra c) del apartado 1 tiene su
propio régimen de deudores en el apartado 4. -/
def deudor79 : ObligacionIncumplida → Persona → Bool
  | .condicionDeInclusionODeExencion, p => deudor79LetraC p
  | _, p => deudor79LetrasAyB p

/-- [CAU 81.3] Deudor de la deuda de exportación: el declarante; en representación indirecta, también
la persona por cuya cuenta se declara; y quien suministró información falsa que llevó a no percibir la
totalidad o parte de los derechos exigibles, sabiéndolo o debiendo saberlo. -/
def deudor81 (p : Persona) : Bool :=
  p.esDeclarante || (p.representacionIndirecta && p.declaracionPorSuCuenta) ||
    (p.suministroInformacion && p.sabiaQueEraFalsa && p.laInformacionEvitoLaPercepcion)

-- El despacho a libre práctica y la importación temporal con exención parcial hacen nacer la deuda.
example : naceDeudaDeImportacion .despachoALibrePractica = true := by decide
example : naceDeudaDeImportacion .despachoALibrePracticaConDestinoFinal = true := by decide
example : naceDeudaDeImportacion .importacionTemporalExencionParcial = true := by decide
-- El depósito aduanero y el tránsito no la hacen nacer por el art. 77.
example : naceDeudaDeImportacion .depositoAduanero = false := by decide
example : naceDeudaDeImportacion .transitoDeLaUnion = false := by decide
-- La exportación y el perfeccionamiento pasivo hacen nacer la deuda de exportación ([CAU 81.1]).
example : naceDeudaDeExportacion .exportacion = true := by decide
example : naceDeudaDeExportacion .perfeccionamientoPasivo = true := by decide
example : naceDeudaDeExportacion .despachoALibrePractica = false := by decide

-- El declarante es deudor; quien no es nada de lo previsto, no ([CAU 77.3]).
example : deudor77 { esDeclarante := true } = true := by decide
example : deudor77 {} = false := by decide
-- En representación indirecta también responde la persona por cuya cuenta se declara.
example : deudor77 { representacionIndirecta := true, declaracionPorSuCuenta := true } = true := by decide
-- Sin representación indirecta, la declaración por cuenta ajena no basta.
example : deudor77 { representacionIndirecta := false, declaracionPorSuCuenta := true } = false := by decide
-- Quien suministró información falsa sin saberlo no es deudor.
example : deudor77 { suministroInformacion := true, sabiaQueEraFalsa := false } = false := by decide
-- Sabiéndola falsa, pero sin que la declaración deje de percibir derechos, tampoco ([CAU 77.3]).
example : deudor77 { suministroInformacion := true, sabiaQueEraFalsa := true } = false := by decide
-- Con el nexo causal entre la información falsa y la falta de percepción, sí ([CAU 77.3]).
example :
    deudor77 { suministroInformacion := true, sabiaQueEraFalsa := true,
               laInformacionEvitoLaPercepcion := true } = true := by decide
-- Lo mismo en la deuda de exportación ([CAU 81.3]).
example : deudor81 { suministroInformacion := true, sabiaQueEraFalsa := true } = false := by decide
example :
    deudor81 { suministroInformacion := true, sabiaQueEraFalsa := true,
               laInformacionEvitoLaPercepcion := true } = true := by decide
-- Y en la letra c) del art. 79.1, donde el art. 79.4 lo exige expresamente ([CAU 79.4]).
example :
    deudor79 .condicionDeInclusionODeExencion
        { suministroInformacion := true, sabiaQueEraFalsa := true } = false := by decide
example :
    deudor79 .condicionDeInclusionODeExencion
        { suministroInformacion := true, sabiaQueEraFalsa := true,
          laInformacionEvitoLaPercepcion := true } = true := by decide

-- Quien solo adquirió las mercancías sin saber del incumplimiento no responde ([CAU 79.3.c]).
example : deudor79LetrasAyB { adquirioOPoseyo := true, sabiaDelIncumplimiento := false } = false := by decide
-- Quien adquirió sabiendo del incumplimiento, sí.
example : deudor79LetrasAyB { adquirioOPoseyo := true, sabiaDelIncumplimiento := true } = true := by decide
-- La letra c) del apartado 1 se rige por el apartado 4, no por el 3 ([CAU 79.4]).
example : deudor79 .condicionDeInclusionODeExencion { debeCumplirLasCondiciones := true } = true := by decide
example :
    deudor79 .condicionDeInclusionODeExencion { obligadoAlCumplimiento := true } = false := by decide

-- El momento del 77.2 y del 81.2 es la admisión de la declaración.
example : momentoDeLosArts77y81 = .admisionDeLaDeclaracion := by decide
-- El del 79.2 depende de si la condición faltaba ya al admitirse la declaración.
example : momentoDel79 true = .admisionDeLaDeclaracion := by decide
example : momentoDel79 false = .incumplimientoDeLaObligacion := by decide

/-- [CAU 77.1] El destino final no excluye el nacimiento de la deuda: el despacho a libre práctica con
destino final la hace nacer igual que el ordinario. -/
theorem elDestinoFinalNoEvitaElNacimiento :
    naceDeudaDeImportacion .despachoALibrePracticaConDestinoFinal =
      naceDeudaDeImportacion .despachoALibrePractica := rfl

/-- [CAU 77.1], [CAU 81.1] Ningún régimen hace nacer a la vez la deuda de importación y la de
exportación. -/
theorem ningunRegimenNaceLasDosDeudas (r : Regimen) :
    ¬ (naceDeudaDeImportacion r = true ∧ naceDeudaDeExportacion r = true) := by
  cases r <;> decide

/-- [CAU 77.3] El declarante siempre es deudor. -/
theorem elDeclaranteEsDeudor (p : Persona) (h : p.esDeclarante = true) : deudor77 p = true := by
  unfold deudor77
  rw [h]
  rfl

/-- [CAU 79.3.c)] Poseer las mercancías sin saber del incumplimiento no hace deudor. -/
theorem poseerSinSaberNoHaceDeudor (p : Persona) (hadq : p.adquirioOPoseyo = true)
    (hsab : p.sabiaDelIncumplimiento = false) (hobl : p.obligadoAlCumplimiento = false)
    (hpart : p.actuoPorCuentaOParticipo = false) : deudor79LetrasAyB p = false := by
  unfold deudor79LetrasAyB
  rw [hadq, hsab, hobl, hpart]
  rfl

/-- [CAU 81.3] Suministrar información sin saber que era falsa no convierte a nadie en deudor de la
deuda de exportación. -/
theorem suministrarSinSaberNoHaceDeudor (p : Persona) (hsum : p.suministroInformacion = true)
    (hsab : p.sabiaQueEraFalsa = false) (hdec : p.esDeclarante = false)
    (hind : p.representacionIndirecta = false) : deudor81 p = false := by
  simp [deudor81, hsum, hsab, hdec, hind]

/-- [CAU 77.3], [CAU 79.4], [CAU 81.3] La información falsa que no lleva a dejar de percibir los derechos
exigibles no convierte en deudor a quien la suministró, aunque la conociera falsa. Caso: un dato falso
que no altera la cuota. -/
theorem informacionInocuaNoHaceDeudor (p : Persona) (hsab : p.sabiaQueEraFalsa = true)
    (hno : p.laInformacionEvitoLaPercepcion = false) (hdec : p.esDeclarante = false)
    (hind : p.representacionIndirecta = false) : deudor77 p = false := by
  simp [deudor77, hsab, hno, hdec, hind]

/-- [CAU 79.4] En la letra c) del art. 79.1 la información falsa que no impide percibir tampoco hace
deudor a quien la suministró, aunque no fuera él quien debía cumplir las condiciones. -/
theorem informacionInocuaNoHaceDeudorDel79 (p : Persona) (hsab : p.sabiaQueEraFalsa = true)
    (hno : p.laInformacionEvitoLaPercepcion = false) (hcond : p.debeCumplirLasCondiciones = false) :
    deudor79 .condicionDeInclusionODeExencion p = false := by
  simp [deudor79, deudor79LetraC, hsab, hno, hcond]

/-! ## Garantía de la deuda aduanera ([CAU 89] a [CAU 95]) -/

/-- [CAU 89.7], [CAU 89.8] Supuestos respecto de los que se plantea si se exige garantía. -/
inductive SupuestoGarantia where
  /-- [CAU 89.1] Deuda aduanera ya nacida. -/
  | deudaExistente
  /-- [CAU 89.1] Deuda aduanera que pueda nacer. -/
  | deudaPotencial
  /-- [CAU 89.5] Garantía global para dos o más operaciones, declaraciones o regímenes. -/
  | garantiaGlobal
  /-- [CAU 89.7] Actuación de un Estado o de un organismo público como autoridad pública. -/
  | autoridadPublica
  /-- [CAU 89.8.a)] Mercancías transportadas por el Rin o el Danubio y sus vías navegables. -/
  | transportePorElRinODanubio
  /-- [CAU 89.8.b)] Mercancías transportadas mediante instalaciones de transporte fijas. -/
  | instalacionesFijasDeTransporte
  /-- [CAU 89.8.c)] Supuestos específicos de importación temporal. -/
  | importacionTemporalEspecifica
  /-- [CAU 89.8.d)] Tránsito de la Unión con la simplificación del art. 233.4.e) por aire o mar. -/
  | transitoSimplificadoAereoOMaritimo
  deriving Repr, DecidableEq

/-- [CAU 89.7], [CAU 89.8] No se exige garantía en los supuestos de los apartados 7 y 8. -/
def exentaDeGarantia : SupuestoGarantia → Bool
  | .autoridadPublica => true
  | .transportePorElRinODanubio => true
  | .instalacionesFijasDeTransporte => true
  | .importacionTemporalEspecifica => true
  | .transitoSimplificadoAereoOMaritimo => true
  | _ => false

/-- [CAU 89.9] Dispensa potestativa cuando el importe que deba garantizarse no supera el umbral
estadístico de las declaraciones. -/
def cabeDispensaPorUmbral (importe umbralEstadistico : Centimos) : Bool :=
  importe ≤ umbralEstadistico

/-- [CAU 89.5] La garantía global cubre dos o más operaciones, declaraciones o regímenes. -/
def cubreVariasOperaciones (operaciones : Nat) : Bool := operaciones ≥ 2

/-- [CAU 90.1] Importe de la garantía obligatoria: el exacto cuando puede determinarse con certeza en el
momento de exigirla y, cuando no, el más elevado que estime la autoridad aduanera. -/
def importeGarantiaObligatoria (importeExacto : Option Centimos) (estimacionMaxima : Centimos) :
    Centimos :=
  match importeExacto with
  | some i => i
  | none => estimacionMaxima

/-- [CAU 90.2] La garantía global de una deuda cuyo importe varía ha de cubrir en todo momento el
importe de los derechos y demás gravámenes. -/
def cubreEnTodoMomento (garantia : Centimos) (importes : List Centimos) : Bool :=
  importes.all (fun i => decide (i ≤ garantia))

/-- [CAU 91] La garantía facultativa se exige cuando las autoridades consideran que no hay certeza de
pago en plazo. -/
def procedeGarantiaFacultativa (certezaDelPago : Bool) : Bool := !certezaDelPago

/-- [CAU 91] El importe de la garantía facultativa no sobrepasa el nivel del art. 90. -/
def importeGarantiaFacultativa (importe nivelDelArt90 : Centimos) : Prop :=
  importe ≤ nivelDelArt90

instance (importe nivelDelArt90 : Centimos) :
    Decidable (importeGarantiaFacultativa importe nivelDelArt90) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CAU 92.1] Formas que puede adoptar la garantía. -/
inductive FormaDeGarantia where
  /-- [CAU 92.1.a)] Depósito en metálico o medio de pago equivalente. -/
  | depositoEnMetalico
  /-- [CAU 92.1.b)] Compromiso suscrito por un fiador. -/
  | compromisoDeFiador
  /-- [CAU 92.1.c)] Otra forma que proporcione una seguridad equivalente. -/
  | otraFormaEquivalente
  deriving Repr, DecidableEq

/-- [CAU 92.1] Las tres formas que puede adoptar la garantía. -/
def formasDelApartado1 : List FormaDeGarantia :=
  [.depositoEnMetalico, .compromisoDeFiador, .otraFormaEquivalente]

/-- [CAU 92.1] No hay una cuarta forma: toda garantía es depósito, compromiso de fiador u otra forma que
proporcione una seguridad equivalente. -/
theorem todaGarantiaEsUnaDeLasTresFormas (f : FormaDeGarantia) :
    f = .depositoEnMetalico ∨ f = .compromisoDeFiador ∨ f = .otraFormaEquivalente := by
  cases f <;> simp

/-- [CAU 92.2] El depósito en metálico no devenga intereses a cargo de las autoridades aduaneras, que no
tienen que pagar ninguno. La constitución del depósito se rige por las disposiciones del Estado miembro
en que se exija la garantía y las demás formas no se mencionan en cuanto a intereses: ese dato se recibe
como parámetro.
Interpretación: para las formas distintas del depósito, el código guarda silencio, de modo que el módulo
no afirma ni niega que devenguen intereses y lo deja a lo que disponga el Estado miembro.
Caso: un depósito de 5.000 euros no genera intereses en ningún caso; un compromiso de fiador, solo si el
Derecho aplicable los prevé (`interesesSegunElEstadoMiembro := true`).
Fuente: [CAU 92.2]. -/
def devenganIntereses (f : FormaDeGarantia) (interesesSegunElEstadoMiembro : Bool) : Bool :=
  if f == .depositoEnMetalico then false else interesesSegunElEstadoMiembro

/-- [CAU 93] La persona a la que se exige la garantía elige la forma, salvo que sea incompatible con el
adecuado funcionamiento del régimen aduanero. -/
def puedeElegirLaForma (incompatibleConElRegimen : Bool) : Bool := !incompatibleConElRegimen

/-- [CAU 94.1], [CAU 94.2] Fiador que responde del importe garantizado. -/
structure Fiador where
  /-- [CAU 94.1] Es una tercera persona establecida en el territorio aduanero de la Unión. -/
  establecidoEnLaUnion : Bool := false
  /-- [CAU 94.1] Es entidad de crédito, institución financiera o compañía de seguros acreditada. -/
  entidadAcreditada : Bool := false
  /-- [CAU 94.1] Está aprobado por las autoridades aduaneras que exigen la garantía. -/
  aprobado : Bool := false
  /-- [CAU 94.2] Se compromete por escrito a pagar el importe garantizado. -/
  compromisoPorEscrito : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 94.1], [CAU 94.2] El fiador es aceptable si está establecido en la Unión, está aprobado o es
una entidad acreditada y se compromete por escrito. -/
def fiadorAceptable (f : Fiador) : Bool :=
  f.establecidoEnLaUnion && (f.entidadAcreditada || f.aprobado) && f.compromisoPorEscrito

/-- [CAU 94.3] La autoridad puede negarse a aprobar al fiador o el tipo de garantía propuestos cuando
considere que no queda suficientemente garantizado el pago en el plazo establecido. -/
def puedeNegarseLaAprobacion (pagoSuficientementeGarantizado : Bool) : Bool :=
  !pagoSuficientementeGarantizado

/-- Datos de un operador económico a efectos de la garantía global ([CAU 95] con los criterios del
[CAU 39]). -/
structure Operador where
  /-- [CAU 95.1.a)] Está establecido en el territorio aduanero de la Unión. -/
  establecidoEnLaUnion : Bool := false
  /-- [CAU 39.a)] No tiene infracciones graves ni condenas penales en su actividad económica. -/
  sinInfraccionesGraves : Bool := false
  /-- [CAU 95.1.c)] Utiliza habitualmente los regímenes aduaneros de que se trate. -/
  usaHabitualmenteLosRegimenes : Bool := false
  /-- [CAU 95.1.c)] Es operador de instalaciones de depósito temporal. -/
  operadorDeDepositoTemporal : Bool := false
  /-- [CAU 39.d)] Tiene un nivel adecuado de competencia o cualificaciones profesionales. -/
  nivelAdecuadoDeCompetencia : Bool := false
  /-- [CAU 39.b)] Demuestra un alto nivel de control de sus operaciones y del flujo de mercancías. -/
  altoNivelDeControl : Bool := false
  /-- [CAU 39.c)] Tiene solvencia financiera. -/
  solvenciaFinanciera : Bool := false
  /-- [CAU 38.2.a)] Es operador económico autorizado de simplificaciones aduaneras. -/
  operadorEconomicoAutorizadoDeSimplificaciones : Bool := false
  /-- [CAU 95.3] Solicita la garantía global de importe reducido. -/
  solicitaReduccion : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 95.1] Se autoriza la garantía global del art. 89.5 al operador establecido en la Unión que
cumple el criterio del art. 39.a) y que usa habitualmente los regímenes, es operador de depósito
temporal o cumple el criterio del art. 39.d). -/
def puedeGarantiaGlobal (o : Operador) : Bool :=
  o.establecidoEnLaUnion && o.sinInfraccionesGraves &&
    (o.usaHabitualmenteLosRegimenes || o.operadorDeDepositoTemporal || o.nivelAdecuadoDeCompetencia)

/-- [CAU 95.2] Para deudas y gravámenes que puedan nacer, cabe la garantía global de importe reducido o
la dispensa si el operador cumple los criterios del art. 39, letras b) y c), es decir, el control de sus
operaciones y del flujo de mercancías y la solvencia financiera. El apartado no remite al art. 95.1, de
modo que no se le exigen el establecimiento en la Unión ni el uso habitual de los regímenes. -/
def puedeReducirODispensar (o : Operador) : Bool :=
  o.altoNivelDeControl && o.solvenciaFinanciera

/-- [CAU 95.3] Para deudas ya devengadas, se autoriza, previa solicitud, la garantía global de importe
reducido al operador económico autorizado de simplificaciones aduaneras. -/
def puedeGarantiaGlobalReducida (o : Operador) : Bool :=
  o.solicitaReduccion && o.operadorEconomicoAutorizadoDeSimplificaciones

/-- [CAU 95.4] Importe de la garantía global reducida: un porcentaje del importe que cubriría la
garantía conforme a los arts. 90 y 91. El porcentaje lo fijan los actos de ejecución, de modo que se
recibe como parámetro. -/
def importeGarantiaGlobalReducida (importeQueCubriria porcentaje : Nat) : Centimos :=
  aplicarPuntosBasicos importeQueCubriria porcentaje

-- Por debajo del umbral estadístico cabe la dispensa de garantía; por encima, no ([CAU 89.9]).
example : cabeDispensaPorUmbral (euros 1000) (euros 1000) = true := by decide
example : cabeDispensaPorUmbral (euros 1001) (euros 1000) = false := by decide
-- Una autoridad pública no presta garantía; una deuda existente, sí ([CAU 89.7]).
example : exentaDeGarantia .autoridadPublica = true := by decide
example : exentaDeGarantia .deudaExistente = false := by decide
-- El transporte por el Rin y las instalaciones fijas tampoco ([CAU 89.8.a y b]).
example : exentaDeGarantia .transportePorElRinODanubio = true := by decide
example : exentaDeGarantia .instalacionesFijasDeTransporte = true := by decide
-- La garantía global no es un supuesto de exención.
example : exentaDeGarantia .garantiaGlobal = false := by decide

-- Importe exacto: la garantía es ese importe ([CAU 90.1]).
example : importeGarantiaObligatoria (some (euros 5000)) (euros 9000) = euros 5000 := by decide
-- Importe no determinable: la estimación más elevada de la autoridad ([CAU 90.1]).
example : importeGarantiaObligatoria none (euros 9000) = euros 9000 := by decide

-- La garantía global ha de cubrir todos los importes que vayan devengándose ([CAU 90.2]).
example : cubreEnTodoMomento (euros 3000) [euros 1000, euros 3000] = true := by decide
example : cubreEnTodoMomento (euros 3000) [euros 1000, euros 3001] = false := by decide

-- Garantía facultativa: solo si no hay certeza del pago ([CAU 91]).
example : procedeGarantiaFacultativa false = true := by decide
example : procedeGarantiaFacultativa true = false := by decide
example : importeGarantiaFacultativa (euros 1000) (euros 1200) := by decide
example : ¬ importeGarantiaFacultativa (euros 1300) (euros 1200) := by decide

-- La forma de la garantía la elige quien la presta, salvo incompatibilidad ([CAU 93]).
example : puedeElegirLaForma false = true := by decide
example : puedeElegirLaForma true = false := by decide

-- El depósito en metálico no devenga intereses; las demás formas, según el Estado miembro ([CAU 92.2]).
example : devenganIntereses .depositoEnMetalico true = false := by decide
example : devenganIntereses .compromisoDeFiador true = true := by decide
example : devenganIntereses .compromisoDeFiador false = false := by decide

-- Si el pago no queda suficientemente garantizado, la autoridad puede negarse a aprobar el fiador o el
-- tipo de garantía ([CAU 94.3]).
example : puedeNegarseLaAprobacion false = true := by decide
example : puedeNegarseLaAprobacion true = false := by decide

-- Una entidad de crédito acreditada no necesita aprobación expresa, pero sí compromiso escrito.
example :
    fiadorAceptable { establecidoEnLaUnion := true, entidadAcreditada := true,
                      compromisoPorEscrito := true } = true := by decide
example :
    fiadorAceptable { establecidoEnLaUnion := true, entidadAcreditada := true } = false := by decide
-- Un fiador no establecido en la Unión no es aceptable ([CAU 94.1]).
example :
    fiadorAceptable { establecidoEnLaUnion := false, aprobado := true,
                      compromisoPorEscrito := true } = false := by decide

-- El operador que usa habitualmente los regímenes obtiene la garantía global ([CAU 95.1]).
example :
    puedeGarantiaGlobal
        { establecidoEnLaUnion := true, sinInfraccionesGraves := true,
          usaHabitualmenteLosRegimenes := true } = true := by decide
-- Sin establecimiento en la Unión, no.
example :
    puedeGarantiaGlobal { establecidoEnLaUnion := false, sinInfraccionesGraves := false,
                          nivelAdecuadoDeCompetencia := true } = false := by decide
-- Control y solvencia, aunque no use habitualmente los regímenes ni esté establecido en la Unión:
-- la reducción o dispensa del art. 95.2 no le exige las condiciones del art. 95.1 ([CAU 95.2]).
example :
    puedeReducirODispensar { altoNivelDeControl := true, solvenciaFinanciera := true } = true := by decide
-- Sin alto nivel de control, no hay reducción ([CAU 39.b]).
example : puedeReducirODispensar { solvenciaFinanciera := true } = false := by decide
-- El operador económico autorizado de simplificaciones obtiene la reducción si la pide ([CAU 95.3]).
example :
    puedeGarantiaGlobalReducida
        { solicitaReduccion := true, operadorEconomicoAutorizadoDeSimplificaciones := true } =
      true := by decide
-- Sin solicitud no hay reducción.
example :
    puedeGarantiaGlobalReducida { operadorEconomicoAutorizadoDeSimplificaciones := true } =
      false := by decide

-- Garantía global reducida al 30 % y al 50 % de 100.000 euros.
example : importeGarantiaGlobalReducida (euros 100000) 3000 = euros 30000 := by decide
example : importeGarantiaGlobalReducida (euros 100000) 5000 = euros 50000 := by decide

/-- [CAU 89.9] Por encima del umbral estadístico no cabe la dispensa de garantía. -/
theorem porEncimaDelUmbralNoHayDispensa (importe umbral : Centimos) (h : umbral < importe) :
    cabeDispensaPorUmbral importe umbral = false := by
  unfold cabeDispensaPorUmbral
  have hnot : ¬ importe ≤ umbral := Nat.not_le.mpr h
  simp [hnot]

/-- [CAU 89.5] Una sola operación no puede cubrirse con garantía global. -/
theorem unaSolaOperacionNoEsGarantiaGlobal : cubreVariasOperaciones 1 = false := by decide

/-- [CAU 89.8] Solo los supuestos expresamente previstos quedan exentos de garantía. -/
theorem laDeudaExistenteNuncaEstaExenta :
    exentaDeGarantia .deudaExistente = false ∧ exentaDeGarantia .deudaPotencial = false := by decide

/-- [CAU 90.1] Si el importe puede determinarse con certeza, la garantía es exactamente ese importe y no
la estimación más elevada. -/
theorem conImporteExactoNoSeTomaLaEstimacion (i m : Centimos) :
    importeGarantiaObligatoria (some i) m = i := rfl

/-- [CAU 90.2] Si la garantía cubre todos los importes, cubre también el mayor de ellos. -/
theorem cubreElMayorDeLosImportes (garantia : Centimos) (importes : List Centimos)
    (h : cubreEnTodoMomento garantia importes = true) (i : Centimos) (hi : i ∈ importes) :
    i ≤ garantia := by
  unfold cubreEnTodoMomento at h
  have := (List.all_eq_true.mp h) i hi
  exact of_decide_eq_true this

/-- [CAU 91] Si hay certeza de pago no se exige garantía facultativa. -/
theorem conCertezaNoHayGarantiaFacultativa : procedeGarantiaFacultativa true = false := rfl

/-- [CAU 94.1] El fiador ha de ser una tercera persona establecida en el territorio aduanero de la
Unión. -/
theorem fiadorFueraDeLaUnionNoSirve (f : Fiador) (h : f.establecidoEnLaUnion = false) :
    fiadorAceptable f = false := by
  unfold fiadorAceptable
  rw [h]
  rfl

/-- [CAU 92.2] El depósito en metálico no devenga intereses, diga lo que diga el Derecho del Estado
miembro sobre las demás formas. -/
theorem elDepositoEnMetalicoNoDevengaIntereses (b : Bool) :
    devenganIntereses .depositoEnMetalico b = false := rfl

/-- [CAU 95.1] Sin establecimiento en la Unión no se autoriza la garantía global. -/
theorem sinEstablecimientoNoHayGarantiaGlobal (o : Operador) (h : o.establecidoEnLaUnion = false) :
    puedeGarantiaGlobal o = false := by
  unfold puedeGarantiaGlobal
  rw [h]
  rfl

/-- [CAU 95.2] La reducción o dispensa exige siempre los criterios del art. 39, letras b) y c): control
de las operaciones y solvencia. -/
theorem laReduccionExigeControlYSolvencia (o : Operador)
    (h : o.solvenciaFinanciera = false) : puedeReducirODispensar o = false := by
  unfold puedeReducirODispensar
  rw [h]
  simp only [Bool.and_false]

/-- [CAU 95.3] Sin la condición de operador económico autorizado de simplificaciones no hay garantía
global de importe reducido, aunque se solicite. -/
theorem sinAutorizacionNoHayReduccion (o : Operador)
    (h : o.operadorEconomicoAutorizadoDeSimplificaciones = false) :
    puedeGarantiaGlobalReducida o = false := by
  unfold puedeGarantiaGlobalReducida
  rw [h]
  simp only [Bool.and_false]

/-- [CAU 95.4] La garantía global reducida no supera el importe que cubriría la garantía ordinaria
cuando el porcentaje no pasa del 100 %. -/
theorem laReducidaNoSuperaLaTotal (importe porcentaje : Nat) (h : porcentaje ≤ 10000) :
    importeGarantiaGlobalReducida importe porcentaje ≤ importe := by
  unfold importeGarantiaGlobalReducida aplicarPuntosBasicos
  calc
    importe * porcentaje / 10000 ≤ importe * 10000 / 10000 := by
      exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)
    _ = importe := by simp

/-! ## Notificación de la deuda aduanera y límites ([CAU 103]) -/

/-- [CAU 103.1], [CAU 103.2] Años de que dispone la autoridad para notificar la deuda: tres en general
y, cuando el nacimiento es consecuencia de un acto perseguible penalmente al cometerse, el que fije el
Derecho nacional entre cinco y diez. -/
def aniosDeNotificacion (perseguiblePenalmenteAlCometerse : Bool) (aniosSegunElDerechoNacional : Nat) :
    Nat :=
  if perseguiblePenalmenteAlCometerse then max 5 (min 10 aniosSegunElDerechoNacional) else 3

/-- [CAU 103.1], [CAU 103.2] Días de plazo de notificación, con los días que se tomen por año. -/
def plazoDeNotificacionDias (perseguiblePenalmenteAlCometerse : Bool) (aniosSegunElDerechoNacional
    diasPorAnio : Nat) : Nat :=
  aniosDeNotificacion perseguiblePenalmenteAlCometerse aniosSegunElDerechoNacional * diasPorAnio

/-- [CAU 103.3], [CAU 103.4] Causas por las que se suspenden los plazos del art. 103. -/
inductive CausaDeSuspension where
  /-- [CAU 103.3.a)] Recurso interpuesto con arreglo al art. 44. -/
  | recurso
  /-- [CAU 103.3.b)] Comunicación de los motivos por los que se pretende notificar la deuda (art. 22.6). -/
  | comunicacionDeMotivos
  /-- [CAU 103.4] Restablecimiento de la deuda del art. 116.7, desde la solicitud de devolución o
  condonación del art. 121 hasta la decisión. -/
  | restablecimientoDeLaDeuda
  deriving Repr, DecidableEq

/-- Tramo de suspensión: desde `inicio` hasta `fin`. -/
structure Suspension where
  /-- Causa de la suspensión. -/
  causa : CausaDeSuspension
  /-- Día en que empieza a contarse la suspensión. -/
  inicio : Dia
  /-- Día en que termina. -/
  fin : Dia
  deriving Repr, DecidableEq

/-- Días que dura una suspensión. -/
def Suspension.dias (s : Suspension) : Nat := s.fin - s.inicio

/-- Días añadidos al plazo por las suspensiones. -/
def diasSuspendidos (suspensiones : List Suspension) : Nat :=
  (suspensiones.map Suspension.dias).foldl (fun acc n => acc + n) 0

/-- [CAU 103.1 a 103.4] La deuda aduanera puede notificarse mientras no transcurra el plazo del
apartado 1 o 2, ampliado con los días en que estuvo suspendido. -/
def NotificableEn (perseguiblePenalmenteAlCometerse : Bool) (aniosSegunElDerechoNacional diasPorAnio : Nat)
    (suspensiones : List Suspension) (nacimiento notificacion : Dia) : Prop :=
  DentroDeDias nacimiento notificacion
    (plazoDeNotificacionDias perseguiblePenalmenteAlCometerse aniosSegunElDerechoNacional diasPorAnio +
      diasSuspendidos suspensiones)

instance (penal : Bool) (aniosDerechoNacional diasPorAnio : Nat) (suspensiones : List Suspension)
    (nacimiento notificacion : Dia) :
    Decidable (NotificableEn penal aniosDerechoNacional diasPorAnio suspensiones nacimiento
      notificacion) :=
  inferInstanceAs (Decidable (DentroDeDias _ _ _))

-- El plazo general es de tres años ([CAU 103.1]).
example : aniosDeNotificacion false 7 = 3 := by decide
-- Con Derecho nacional de tres años y acto penal, el mínimo de cinco se impone ([CAU 103.2]).
example : aniosDeNotificacion true 3 = 5 := by decide
-- Con Derecho nacional de veinte años, el máximo de diez se impone ([CAU 103.2]).
example : aniosDeNotificacion true 20 = 10 := by decide
-- Con Derecho nacional de siete años, se respeta ([CAU 103.2]).
example : aniosDeNotificacion true 7 = 7 := by decide

-- Tres años de 365 días: se puede notificar el día 1.095 y ya no el 1.096 ([CAU 103.1]).
example : NotificableEn false 0 365 [] 0 1095 := by decide
example : ¬ NotificableEn false 0 365 [] 0 1096 := by decide
-- Con un acto perseguible penalmente y Derecho nacional de cinco años, hasta el día 1.825.
example : NotificableEn true 5 365 [] 0 1825 := by decide
example : ¬ NotificableEn true 5 365 [] 0 1826 := by decide
-- Una suspensión de 200 días permite notificar el día 1.200 ([CAU 103.3]).
example : NotificableEn false 0 365 [{ causa := .recurso, inicio := 10, fin := 210 }] 0 1295 := by decide
example : ¬ NotificableEn false 0 365 [{ causa := .recurso, inicio := 10, fin := 210 }] 0 1296 := by decide

/-- [CAU 103.1] El plazo general no depende del Derecho nacional: son siempre tres años. -/
theorem elPlazoGeneralEsDeTresAnios (n : Nat) : aniosDeNotificacion false n = 3 := by
  simp [aniosDeNotificacion]

/-- [CAU 103.2] Cuando el acto era perseguible penalmente al cometerse, el plazo nunca baja de cinco
años, diga lo que diga el Derecho nacional. -/
theorem elPlazoPenalNoBajaDeCincoAnios (n : Nat) : 5 ≤ aniosDeNotificacion true n := by
  unfold aniosDeNotificacion
  exact Nat.le_max_left 5 (min 10 n)

/-- [CAU 103.2] Y nunca pasa de diez, aunque el Derecho nacional fije más. -/
theorem elPlazoPenalNoPasaDeDiezAnios (n : Nat) : aniosDeNotificacion true n ≤ 10 := by
  unfold aniosDeNotificacion
  exact Nat.max_le.mpr ⟨by decide, Nat.min_le_left 10 n⟩

/-- [CAU 103.1], [CAU 103.2] El plazo penal es siempre mayor o igual que el general. -/
theorem elPlazoPenalNoEsMenorQueElGeneral (n : Nat) :
    aniosDeNotificacion false n ≤ aniosDeNotificacion true n := by
  rw [elPlazoGeneralEsDeTresAnios]
  have := elPlazoPenalNoBajaDeCincoAnios n
  omega

/-- [CAU 103.3], [CAU 103.4] Una suspensión nunca acorta el plazo: lo que podía notificarse sin ella
sigue pudiendo notificarse con ella. -/
theorem laSuspensionNoAcortaElPlazo (penal : Bool) (aniosDerechoNacional diasPorAnio : Nat)
    (suspensiones : List Suspension) (nacimiento notificacion : Dia)
    (h : NotificableEn penal aniosDerechoNacional diasPorAnio [] nacimiento notificacion) :
    NotificableEn penal aniosDerechoNacional diasPorAnio suspensiones nacimiento notificacion := by
  unfold NotificableEn at *
  simp only [diasSuspendidos, List.map_nil, List.foldl_nil] at h
  obtain ⟨h1, h2⟩ := h
  refine ⟨h1, Nat.le_trans h2 ?_⟩
  apply Nat.add_le_add_left
  exact Nat.add_le_add_left (Nat.zero_le _) _

/-- [CAU 103.1] Notificar después de transcurrido el plazo general ya no es posible. -/
theorem fueraDelPlazoGeneralNoSeNotifica (diasPorAnio : Nat) (nacimiento notificacion : Dia)
    (h : nacimiento + 3 * diasPorAnio < notificacion) :
    ¬ NotificableEn false 0 diasPorAnio [] nacimiento notificacion := by
  intro hc
  have hp : plazoDeNotificacionDias false 0 diasPorAnio = 3 * diasPorAnio := by
    unfold plazoDeNotificacionDias
    rw [elPlazoGeneralEsDeTresAnios]
  have hz : diasSuspendidos ([] : List Suspension) = 0 := rfl
  unfold NotificableEn at hc
  rw [hp, hz, Nat.add_zero] at hc
  unfold DentroDeDias at hc
  obtain ⟨-, h2⟩ := hc
  exact Nat.lt_irrefl notificacion (Nat.lt_of_le_of_lt h2 h)

/-! ## Plazo de pago ([CAU 108]) -/

/-- [CAU 108.1] El plazo de pago no sobrepasa los diez días siguientes a la notificación. -/
def diasMaximosDePago : Nat := 10

/-- [CAU 108.1] Último día de pago: la notificación más los días concedidos; si se cuenta el día de la
notificación, uno menos. -/
def vencimientoDelPago (c : Criterios) (notificacion : Dia) (diasConcedidos : Nat) : Dia :=
  if c.diezDiasDePagoIncluyenElDiaDeNotificacion then notificacion + diasConcedidos - 1
  else notificacion + diasConcedidos

/-- [CAU 108.1] El pago es puntual si se hace desde la notificación y no más tarde del vencimiento. -/
def PagoEnPlazo (c : Criterios) (notificacion pago : Dia) (diasConcedidos : Nat) : Prop :=
  notificacion ≤ pago ∧ pago ≤ vencimientoDelPago c notificacion diasConcedidos

instance (c : Criterios) (notificacion pago : Dia) (diasConcedidos : Nat) :
    Decidable (PagoEnPlazo c notificacion pago diasConcedidos) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CAU 108.1] Prórroga cuando el importe se determina en el control posterior al levante: no puede
exceder del tiempo necesario para que el deudor ultime su obligación. -/
def prorrogaNoExcedeDelTiempoNecesario (diasDeProrroga diasNecesarios : Nat) : Prop :=
  diasDeProrroga ≤ diasNecesarios

instance (diasDeProrroga diasNecesarios : Nat) :
    Decidable (prorrogaNoExcedeDelTiempoNecesario diasDeProrroga diasNecesarios) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CAU 108.1, párrafo segundo] Con acumulación de contracciones, el plazo no puede ser más largo que
el pago aplazado del art. 110. -/
def plazoPorAcumulacionNoSuperaElAplazamiento (diasConcedidos diasDelAplazamiento : Nat) : Prop :=
  diasConcedidos ≤ diasDelAplazamiento

instance (diasConcedidos diasDelAplazamiento : Nat) :
    Decidable (plazoPorAcumulacionNoSuperaElAplazamiento diasConcedidos diasDelAplazamiento) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CAU 108.3] Causas de suspensión del plazo de pago. -/
inductive CausaDeSuspensionDelPago where
  /-- [CAU 108.3.a)] Solicitud de condonación de derechos con arreglo al art. 121. -/
  | solicitudDeCondonacion
  /-- [CAU 108.3.b)] Mercancías que han de ser decomisadas, destruidas o abandonadas en beneficio del
  Estado. -/
  | decomisoDestruccionOAbandono
  /-- [CAU 108.3.c)] Deuda nacida con arreglo al art. 79 con más de un deudor. -/
  | variosDeudoresPorEl79
  deriving Repr, DecidableEq

/-- [CAU 108.3] Las tres causas del apartado 3 suspenden el plazo de pago. -/
def suspendeElPlazoDePago : CausaDeSuspensionDelPago → Bool
  | .solicitudDeCondonacion => true
  | .decomisoDestruccionOAbandono => true
  | .variosDeudoresPorEl79 => true

/-- [CAU 108.3] Mientras el plazo está suspendido, el importe no es exigible. -/
def ExigibleElPago (haySuspension : Bool) : Prop := haySuspension = false

instance (haySuspension : Bool) : Decidable (ExigibleElPago haySuspension) := by
  unfold ExigibleElPago
  infer_instance

-- El pago del día 110, notificada la deuda el 100, es puntual; el del 111, no ([CAU 108.1]).
example : PagoEnPlazo {} 100 110 10 := by decide
example : ¬ PagoEnPlazo {} 100 111 10 := by decide
-- Con el criterio de contar el día de la notificación, el último día es el 109.
example : PagoEnPlazo { diezDiasDePagoIncluyenElDiaDeNotificacion := true } 100 109 10 := by decide
example : ¬ PagoEnPlazo { diezDiasDePagoIncluyenElDiaDeNotificacion := true } 100 110 10 := by decide

-- La prórroga por control posterior no puede exceder del tiempo necesario ([CAU 108.1]).
example : prorrogaNoExcedeDelTiempoNecesario 20 20 := by decide
example : ¬ prorrogaNoExcedeDelTiempoNecesario 21 20 := by decide
-- El plazo por acumulación no supera el aplazamiento del art. 110.
example : plazoPorAcumulacionNoSuperaElAplazamiento 10 30 := by decide
example : ¬ plazoPorAcumulacionNoSuperaElAplazamiento 40 30 := by decide

-- Las tres causas del apartado 3 suspenden el plazo ([CAU 108.3]).
example : suspendeElPlazoDePago .solicitudDeCondonacion = true := by decide
example : suspendeElPlazoDePago .variosDeudoresPorEl79 = true := by decide
-- Con suspensión, el importe no es exigible.
example : ¬ ExigibleElPago true := by decide
example : ExigibleElPago false := by decide

/-- [CAU 108.1] El plazo de pago nunca pasa de diez días desde la notificación. -/
theorem elPlazoDePagoNoPasaDeDiezDias (c : Criterios) (notificacion : Dia) (diasConcedidos : Nat)
    (h : diasConcedidos ≤ diasMaximosDePago) :
    vencimientoDelPago c notificacion diasConcedidos ≤ notificacion + diasMaximosDePago := by
  unfold vencimientoDelPago
  split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.add_le_add_left h notificacion)
  · exact Nat.add_le_add_left h notificacion

/-- [CAU 108.1] Con diez días concedidos y el cómputo desde el día siguiente, el pago del undécimo día
ya es extemporáneo. -/
theorem elUndecimoDiaEsExtemporaneo (notificacion : Dia) :
    ¬ PagoEnPlazo {} notificacion (notificacion + 11) diasMaximosDePago := by
  intro h
  unfold PagoEnPlazo at h
  obtain ⟨-, h2⟩ := h
  have hv : vencimientoDelPago {} notificacion diasMaximosDePago = notificacion + 10 := rfl
  rw [hv] at h2
  have h2' : 11 ≤ 10 := Nat.add_le_add_iff_left.mp h2
  exact absurd h2' (by decide)

/-- [CAU 108.3] Mientras hay causa de suspensión, el pago no es exigible. -/
theorem conSuspensionNoSeExigeElPago (causa : CausaDeSuspensionDelPago) :
    ¬ ExigibleElPago (suspendeElPlazoDePago causa) := by
  cases causa <;> decide

/-! ## Devolución y condonación ([CAU 116] a [CAU 121]) -/

/-- [CAU 116.1] Motivos de devolución o condonación de los derechos de importación o de exportación. -/
inductive Motivo where
  /-- [CAU 116.1.a)] Cobro excesivo de importes (art. 117). -/
  | cobroExcesivo
  /-- [CAU 116.1.b)] Mercancías defectuosas o que incumplen los términos del contrato (art. 118). -/
  | mercanciasDefectuosas
  /-- [CAU 116.1.c)] Error de las autoridades competentes (art. 119). -/
  | errorDeLasAutoridades
  /-- [CAU 116.1.d)] Equidad (art. 120). -/
  | equidad
  /-- [CAU 116.1, párrafo segundo] Invalidación de la declaración en aduana (art. 174). -/
  | invalidacionDeLaDeclaracion
  deriving Repr, DecidableEq

/-- [CAU 116.2] Umbral mínimo de la devolución o condonación: 10 euros. -/
def umbralDeDevolucion : Centimos := euros 10

/-- [CAU 116.2] Se devuelve o condona si el importe llega a 10 euros, salvo que el interesado solicite
un importe menor. -/
def superaElUmbral (importe : Centimos) (solicitaImporteMenor : Bool) : Bool :=
  decide (importe ≥ umbralDeDevolucion) || solicitaImporteMenor

/-- [CAU 121.1] Meses para presentar la solicitud: tres años para el cobro excesivo, el error y la
equidad; un año para las mercancías defectuosas; y, en la invalidación, el plazo de las normas de
invalidación. -/
def plazoDeSolicitudEnMeses (m : Motivo) (plazoDeInvalidacionEnMeses : Nat) : Nat :=
  match m with
  | .mercanciasDefectuosas => 12
  | .invalidacionDeLaDeclaracion => plazoDeInvalidacionEnMeses
  | _ => 36

/-- [CAU 116.2] Comprobación del umbral. -/
def DevolucionSuperaUmbral (importe : Centimos) (solicitaImporteMenor : Bool) : Prop :=
  superaElUmbral importe solicitaImporteMenor = true

instance (importe : Centimos) (solicitaImporteMenor : Bool) :
    Decidable (DevolucionSuperaUmbral importe solicitaImporteMenor) :=
  inferInstanceAs (Decidable (_ = true))

/-- [CAU 117.1], [CAU 117.2] Datos del cobro excesivo. -/
structure Exceso where
  /-- Importe de la deuda tal como se notificó. -/
  importeNotificado : Centimos := 0
  /-- Importe legalmente exigible. -/
  importeExigible : Centimos := 0
  /-- [CAU 117.1] La deuda aduanera se notificó al deudor en contra de lo establecido en el art. 102.1,
  párrafo segundo, letras c) o d). -/
  notificadaContraEl102 : Bool := false
  /-- [CAU 117.2] La solicitud se basa en un derecho reducido o de tipo cero de un contingente o límite
  máximo arancelario. -/
  seBasaEnDerechoReducido : Bool := false
  /-- [CAU 117.2.a)] Se trata de un contingente arancelario. -/
  esContingenteArancelario : Bool := false
  /-- [CAU 117.2.a)] El contingente está agotado. -/
  contingenteAgotado : Bool := false
  /-- [CAU 117.2.b)] Se ha restablecido el derecho normalmente debido. -/
  derechoRestablecido : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 117.1] Importe a devolver por cobro excesivo: lo notificado de más sobre lo exigible. En el
supuesto de notificación hecha en contra de lo establecido en el art. 102.1, párrafo segundo, letras c) o
d), se devuelve lo notificado entero y este cálculo no procede. -/
def excesoDeCobro (e : Exceso) : Centimos := e.importeNotificado - e.importeExigible

/-- [CAU 116.1.a)], [CAU 117] Procede el cobro excesivo en la medida en que lo notificado exceda de lo
exigible —y, cuando la solicitud se basa en un derecho reducido o de tipo cero, siempre que el contingente
no se haya agotado o el derecho no se haya restablecido— o cuando la deuda se haya notificado en contra
de lo establecido en el art. 102.1, párrafo segundo, letras c) o d), supuesto en que se devuelve
lo notificado sin necesidad de exceso. -/
def procedeElExceso (e : Exceso) : Bool :=
  e.notificadaContraEl102 ||
    (decide (e.importeExigible < e.importeNotificado) &&
      (if e.seBasaEnDerechoReducido then
          (if e.esContingenteArancelario then !e.contingenteAgotado else !e.derechoRestablecido)
        else true))

/-- [CAU 118] Datos de la devolución por mercancías defectuosas o que incumplen el contrato. -/
structure Defectuosas where
  /-- [CAU 118.1] El importador las rechazó por defectuosas o por incumplir el contrato. -/
  rechazadasPorElImportador : Bool := false
  /-- [CAU 118.1] Eran defectuosas o no cumplían los términos del contrato. -/
  defectuosasOIncumplenElContrato : Bool := false
  /-- [CAU 118.1] Estaban dañadas antes del levante, que se asimila a defectuosas. -/
  danadasAntesDelLevante : Bool := false
  /-- [CAU 118.2] Se usaron más allá de lo necesario para comprobar su estado. -/
  utilizadas : Bool := false
  /-- [CAU 118.2] Han salido del territorio aduanero de la Unión. -/
  salieronDelTerritorio : Bool := false
  /-- [CAU 118.3.a)] Se incluyeron en un régimen especial para someterlas a pruebas. -/
  incluidasEnRegimenParaPruebas : Bool := false
  /-- [CAU 118.3.a)] Las pruebas permitían normalmente detectar el defecto o el incumplimiento. -/
  lasPruebasPermitianDetectarlo : Bool := true
  /-- [CAU 118.3.b)] El defecto se tuvo en cuenta al fijar los términos del contrato, en particular el
  precio. -/
  defectoConsideradoEnElPrecio : Bool := false
  /-- [CAU 118.3.c)] Se vendieron después de comprobar el defecto. -/
  vendidasTrasComprobarElDefecto : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 116.1.b)], [CAU 118] Procede la devolución por mercancías defectuosas si se rechazaron por serlo
o por estar dañadas antes del levante, no se usaron, salieron del territorio y no concurre ninguna de
las exclusiones del art. 118.3. -/
def procedePorMercanciasDefectuosas (d : Defectuosas) : Bool :=
  d.rechazadasPorElImportador && (d.defectuosasOIncumplenElContrato || d.danadasAntesDelLevante) &&
    !d.utilizadas && d.salieronDelTerritorio &&
      !(d.incluidasEnRegimenParaPruebas && d.lasPruebasPermitianDetectarlo) &&
        !d.defectoConsideradoEnElPrecio && !d.vendidasTrasComprobarElDefecto

/-- [CAU 119] Datos de la devolución por error de las autoridades competentes. -/
structure Error where
  /-- [CAU 119.1] Hubo un error de las autoridades competentes. -/
  huboError : Bool := false
  /-- [CAU 119.1.a)] El deudor pudo detectar razonablemente el error. -/
  detectableRazonablemente : Bool := false
  /-- [CAU 119.1.b)] El deudor actuó de buena fe. -/
  buenaFe : Bool := false
  /-- [CAU 119.2] ¿Se cumplen las condiciones del art. 117.2, es decir, no se agotó el contingente o no se
  restableció el derecho normalmente debido? -/
  cumpleLasCondicionesDel1172 : Bool := false
  /-- [CAU 119.2] No se aplicó el derecho reducido o de tipo cero que correspondía. -/
  noSeAplicoElDerechoReducidoOTipoCero : Bool := false
  /-- [CAU 119.2] La declaración de despacho a libre práctica contenía todos los elementos y estaba
  acompañada de todos los documentos necesarios para aplicar el derecho reducido o de tipo cero. -/
  declaracionCompletaYDocumentada : Bool := false
  /-- [CAU 119.3] El error consiste en un certificado incorrecto expedido por las autoridades de un país
  o territorio tercero. -/
  certificadoDeTercerPais : Bool := false
  /-- [CAU 119.3] El certificado se basa en una relación de los hechos incorrecta del exportador. -/
  certificadoBasadoEnHechosIncorrectos : Bool := false
  /-- [CAU 119.3] Las autoridades expedidoras sabían o debían haber sabido que las mercancías no
  cumplían las condiciones. -/
  lasAutoridadesLoSabian : Bool := false
  /-- [CAU 119.3] La Comisión ha publicado un anuncio en el DOUE con motivos para dudar del acuerdo
  preferencial. -/
  anuncioDeLaComision : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 119.1.a)], [CAU 119.3] El error no era razonablemente detectable; el certificado incorrecto de
un tercer país cuenta como no detectable salvo que se base en hechos incorrectos del exportador sin que
las autoridades lo supieran. -/
def errorNoDetectable (e : Error) : Bool :=
  if e.certificadoDeTercerPais then
    !(e.certificadoBasadoEnHechosIncorrectos && !e.lasAutoridadesLoSabian)
  else !e.detectableRazonablemente

/-- [CAU 119.1.b)], [CAU 119.3] Buena fe del deudor; no puede alegarla si la Comisión ha publicado el
anuncio. -/
def hayBuenaFe (e : Error) : Bool := e.buenaFe && !e.anuncioDeLaComision

/-- [CAU 116.1.c)], [CAU 119] Procede la devolución por error si lo hubo, no era detectable y el deudor
actuó de buena fe. -/
def procedePorError (e : Error) : Bool :=
  e.huboError && errorNoDetectable e && hayBuenaFe e

/-- [CAU 116.1.c)], [CAU 119.2] Cuando no se cumplen las condiciones del art. 117.2, la devolución o
condonación se concede igualmente si, como consecuencia de un error de las autoridades aduaneras, no se
aplicó el derecho reducido o de tipo cero y la declaración de despacho a libre práctica contenía todos los
elementos y estaba acompañada de todos los documentos necesarios para aplicar ese derecho. -/
def procedePorErrorDelApartado2 (e : Error) : Bool :=
  e.huboError && !e.cumpleLasCondicionesDel1172 && e.noSeAplicoElDerechoReducidoOTipoCero &&
    e.declaracionCompletaYDocumentada

/-- [CAU 120] Datos de la devolución por equidad. -/
structure Equidad where
  /-- [CAU 120.2] El deudor se halla en una situación excepcional frente a otros operadores de la misma
  actividad. -/
  situacionExcepcionalFrenteAOtrosOperadores : Bool := false
  /-- [CAU 120.2] Sin esas circunstancias no habría sufrido el perjuicio del cobro. -/
  perjuicioSinLasCircunstancias : Bool := true
  /-- [CAU 120.1] Concurre fraude o negligencia manifiesta del deudor. -/
  fraudeONegligenciaManifiesta : Bool := false
  deriving Repr, DecidableEq

/-- [CAU 120.2] Hay circunstancias especiales si el caso pone de manifiesto una situación excepcional y,
sin ellas, el deudor no habría sufrido el perjuicio. -/
def hayCircunstanciasEspeciales (q : Equidad) : Bool :=
  q.situacionExcepcionalFrenteAOtrosOperadores && q.perjuicioSinLasCircunstancias

/-- [CAU 116.1.d)], [CAU 120.1] Procede por equidad si hay circunstancias especiales y no hay fraude ni
negligencia manifiesta. -/
def procedePorEquidad (q : Equidad) : Bool :=
  hayCircunstanciasEspeciales q && !q.fraudeONegligenciaManifiesta

/-- [CAU 116.3.d)] Umbral a partir del cual el Estado miembro transmite el caso a la Comisión. -/
def umbralDeTransmisionALaComision : Centimos := euros 500000

/-- [CAU 116.3] Supuestos en que el Estado miembro transmite el caso a la Comisión cuando la devolución o
condonación se concede sobre la base de los arts. 119 o 120. -/
inductive CausaDeTransmision where
  /-- [CAU 116.3.a)] Las circunstancias especiales son consecuencia de un incumplimiento de sus
  obligaciones por parte de la Comisión. -/
  | incumplimientoDeLaComision
  /-- [CAU 116.3.b)] La Comisión ha cometido un error con arreglo al art. 119. -/
  | errorDeLaComision
  /-- [CAU 116.3.c)] Las circunstancias se vinculan a una investigación de la Unión hecha al amparo del
  Reglamento (CE) n.º 515/97 o de otro acto o acuerdo que la prevea. -/
  | investigacionDeLaUnion
  /-- [CAU 116.3.d)] El importe del que deba responder el interesado alcanza 500.000 euros como
  consecuencia de un error o de circunstancias especiales. -/
  | importeDeQuinientosMilEuros
  deriving Repr, DecidableEq

/-- [CAU 116.3] ¿Concurre esta causa de transmisión? Solo la letra d) tiene umbral: las letras a), b) y
c) obligan a transmitir el caso cualquiera que sea el importe. -/
def concurreCausaDeTransmision (importe : Centimos) : CausaDeTransmision → Bool
  | .incumplimientoDeLaComision => true
  | .errorDeLaComision => true
  | .investigacionDeLaUnion => true
  | .importeDeQuinientosMilEuros => decide (importe ≥ umbralDeTransmisionALaComision)

/-- [CAU 116.3] Se transmite el caso a la Comisión cuando la devolución o condonación se concede por error
de las autoridades o por equidad y concurre alguna de las cuatro causas del apartado. El párrafo segundo,
que exime de la transmisión cuando ya hay decisión o examen sobre un caso comparable, no se formaliza. -/
def debeTransmitirseALaComision (importe : Centimos) (porErrorOEquidad : Bool)
    (causas : List CausaDeTransmision) : Bool :=
  porErrorOEquidad && causas.any (concurreCausaDeTransmision importe)

/-- [CAU 116.4] La autoridad devuelve o condona de oficio solo por los motivos de los arts. 117, 119 y
120, dentro del plazo del art. 121.1. -/
def cabeDeOficio : Motivo → Bool
  | .cobroExcesivo => true
  | .errorDeLasAutoridades => true
  | .equidad => true
  | _ => false

/-- [CAU 116.6] Meses para ejecutar la decisión de devolución antes de que devengue intereses. -/
def mesesParaEjecutarLaDevolucion : Nat := 3

/-- [CAU 116.6] Se ejecutó en plazo si no pasan de tres meses desde la decisión. -/
def SeEjecutoEnPlazo (cal : Calendario) (decision ejecucion : Dia) : Prop :=
  cal.DentroDeMeses decision ejecucion mesesParaEjecutarLaDevolucion

instance (cal : Calendario) (decision ejecucion : Dia) :
    Decidable (SeEjecutoEnPlazo cal decision ejecucion) :=
  inferInstanceAs (Decidable (cal.DentroDeMeses decision ejecucion
    mesesParaEjecutarLaDevolucion))

/-- [CAU 116.6] Se deben intereses cuando la devolución no se ejecuta dentro de los tres meses, salvo
que el retraso no sea imputable a las autoridades aduaneras. -/
def ProcedenIntereses (cal : Calendario) (decision ejecucion : Dia)
    (retrasoNoImputableALasAutoridades : Bool) : Prop :=
  ¬ SeEjecutoEnPlazo cal decision ejecucion ∧ retrasoNoImputableALasAutoridades = false

instance (cal : Calendario) (decision ejecucion : Dia) (retraso : Bool) :
    Decidable (ProcedenIntereses cal decision ejecucion retraso) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CAU 116.6] Los intereses se pagan desde la expiración del plazo de tres meses hasta la fecha de la
devolución; si la decisión se ejecutó en plazo, no hay días de intereses.
Interpretación: el tipo de interés es el del art. 112, que el módulo no formaliza, de modo que aquí solo
se fija el período.
Caso: decisión del día 0 ejecutada el día 100, con meses de 30 días: 10 días de intereses (del 91 al
100).
Fuente: [CAU 116.6] («los intereses serán pagados desde la fecha de expiración del plazo de tres meses
hasta la fecha de la devolución»). -/
def diasDeIntereses (cal : Calendario) (decision ejecucion : Dia) : Nat :=
  if SeEjecutoEnPlazo cal decision ejecucion then 0
  else ejecucion - cal.masMeses decision mesesParaEjecutarLaDevolucion

/-- [CAU 116.7] La deuda vuelve a ser exigible si la devolución se concedió indebidamente y no han
vencido los plazos del art. 103. -/
def laDeudaVuelveASerExigible (concedidaIndebidamente plazoDel103Vencido : Bool) : Bool :=
  concedidaIndebidamente && !plazoDel103Vencido

/-- [CAU 121.2] Si el motivo invocado no permite concederla, la autoridad ha de examinar los demás
motivos del art. 116.1. -/
def debeExaminarOtrosMotivos (cumpleElMotivoInvocado : Bool) : Bool := !cumpleElMotivoInvocado

/-- [CAU 121.4] El Estado miembro informa a la Comisión de las devoluciones y condonaciones concedidas
conforme a los arts. 119 y 120, es decir, por error de las autoridades o por equidad. -/
def debeInformarseALaComision : Motivo → Bool
  | .errorDeLasAutoridades => true
  | .equidad => true
  | _ => false

/-- [CAU 121.1] Días de plazo de solicitud: los meses que corresponden al motivo, contados desde la
notificación. -/
def plazoDeSolicitudEnDias (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses : Nat)
    (notificacion : Dia) : Nat :=
  cal.masMeses notificacion (plazoDeSolicitudEnMeses m plazoDeInvalidacionEnMeses) - notificacion

/-- [CAU 121.1] La solicitud está en plazo si se presenta dentro de los días que corresponden a su
motivo y no antes de la notificación. -/
def SolicitudEnPlazo (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses : Nat)
    (notificacion solicitud : Dia) : Prop :=
  DentroDeDias notificacion solicitud (plazoDeSolicitudEnDias cal m plazoDeInvalidacionEnMeses
    notificacion)

instance (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses : Nat) (notificacion solicitud : Dia) :
    Decidable (SolicitudEnPlazo cal m plazoDeInvalidacionEnMeses notificacion solicitud) :=
  inferInstanceAs (Decidable (DentroDeDias _ _ _))

/-- [CAU 121.3] Un recurso del art. 44 contra la notificación suspende el plazo de solicitud, que se
amplía con los días de suspensión. -/
def SolicitudEnPlazoConSuspension (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses : Nat)
    (suspensiones : List Suspension) (notificacion solicitud : Dia) : Prop :=
  DentroDeDias notificacion solicitud
    (plazoDeSolicitudEnDias cal m plazoDeInvalidacionEnMeses notificacion +
      diasSuspendidos suspensiones)

instance (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses : Nat)
    (suspensiones : List Suspension) (notificacion solicitud : Dia) :
    Decidable (SolicitudEnPlazoConSuspension cal m plazoDeInvalidacionEnMeses suspensiones
      notificacion solicitud) :=
  inferInstanceAs (Decidable (DentroDeDias _ _ _))

/-- [CAU 121.1, párrafo segundo] Los plazos de las letras a) y b) se prorrogan cuando el solicitante
presenta pruebas de que se vio imposibilitado para presentar la solicitud en plazo por un caso fortuito o
de fuerza mayor. El código no fija cuánto dura la prórroga, de modo que los días se reciben como
parámetro; sin caso fortuito probado (`false`), el plazo es el del párrafo primero.
Caso: solicitud de devolución por mercancías defectuosas presentada el día 400 —fuera del año— con caso
fortuito probado y 30 días de prórroga: 360 + 30 = 390 sigue fuera, mientras que con 100 días de prórroga
entra en plazo.
Fuente: [CAU 121.1, párrafo segundo] («se prorrogará cuando el solicitante presente pruebas de que se vio
imposibilitado para presentar una solicitud dentro del plazo [...] por tratarse de un caso fortuito o de
fuerza mayor»). -/
def prorrogaPorCasoFortuito (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses diasDeProrroga :
    Nat) (casoFortuitoOFuerzaMayor : Bool) (notificacion solicitud : Dia) : Prop :=
  DentroDeDias notificacion solicitud
    (plazoDeSolicitudEnDias cal m plazoDeInvalidacionEnMeses notificacion +
      (if casoFortuitoOFuerzaMayor then diasDeProrroga else 0))

instance (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses diasDeProrroga : Nat)
    (casoFortuitoOFuerzaMayor : Bool) (notificacion solicitud : Dia) :
    Decidable (prorrogaPorCasoFortuito cal m plazoDeInvalidacionEnMeses diasDeProrroga
      casoFortuitoOFuerzaMayor notificacion solicitud) :=
  inferInstanceAs (Decidable (DentroDeDias _ _ _))

/-- Datos de una solicitud de devolución o condonación. -/
structure Solicitud where
  /-- Motivo invocado ([CAU 116.1]). -/
  motivo : Motivo := .cobroExcesivo
  /-- Día en que se notificó la deuda aduanera. -/
  notificacion : Dia := 0
  /-- Día de presentación de la solicitud. -/
  fechaDeSolicitud : Dia := 0
  /-- [CAU 121.1.c)] Plazo de las normas sobre invalidación de la declaración. -/
  plazoDeInvalidacionEnMeses : Nat := 0
  /-- [CAU 121.1, párrafo segundo] El solicitante prueba un caso fortuito o de fuerza mayor que le impidió
  presentar la solicitud en plazo. -/
  casoFortuitoOFuerzaMayor : Bool := false
  /-- [CAU 121.1, párrafo segundo] Días que ampara esa prueba; el código no los fija. -/
  diasDeProrroga : Nat := 0
  /-- Importe cuya devolución o condonación se solicita. -/
  importeSolicitado : Centimos := 0
  /-- [CAU 116.2] El interesado solicita un importe inferior a 10 euros. -/
  solicitaImporteMenor : Bool := false
  /-- [CAU 116.5] La situación que llevó a notificar la deuda es consecuencia de un acto fraudulento del
  deudor. -/
  actoFraudulento : Bool := false
  /-- [CAU 116.1, párrafo segundo] La declaración en aduana se invalidó conforme al art. 174. -/
  declaracionInvalidada : Bool := false
  /-- Datos del cobro excesivo. -/
  exceso : Exceso := {}
  /-- Datos de las mercancías defectuosas. -/
  defectuosas : Defectuosas := {}
  /-- Datos del error de las autoridades. -/
  error : Error := {}
  /-- Datos de la equidad. -/
  equidad : Equidad := {}
  deriving Repr

/-- [CAU 116.1], [CAU 117] a [CAU 120] Condición sustantiva que corresponde al motivo invocado. El motivo
del error de las autoridades comprende los dos apartados del art. 119. -/
def cumpleElMotivo (s : Solicitud) : Bool :=
  match s.motivo with
  | .cobroExcesivo => procedeElExceso s.exceso
  | .mercanciasDefectuosas => procedePorMercanciasDefectuosas s.defectuosas
  | .errorDeLasAutoridades => procedePorError s.error || procedePorErrorDelApartado2 s.error
  | .equidad => procedePorEquidad s.equidad
  | .invalidacionDeLaDeclaracion => s.declaracionInvalidada

/-- [CAU 116], [CAU 121.1] Procede la devolución o condonación si se cumple el motivo, la solicitud está
en plazo —con la prórroga del párrafo segundo del art. 121.1 cuando se prueba un caso fortuito o de fuerza
mayor—, el importe alcanza el umbral y no hay acto fraudulento. -/
def procede (cal : Calendario) (s : Solicitud) : Bool :=
  cumpleElMotivo s &&
    decide (prorrogaPorCasoFortuito cal s.motivo s.plazoDeInvalidacionEnMeses s.diasDeProrroga
      s.casoFortuitoOFuerzaMayor s.notificacion s.fechaDeSolicitud) &&
      superaElUmbral s.importeSolicitado s.solicitaImporteMenor && !s.actoFraudulento

/-- [CAU 116] Procede la devolución o condonación. -/
def Procede (cal : Calendario) (s : Solicitud) : Prop := procede cal s = true

instance (cal : Calendario) (s : Solicitud) : Decidable (Procede cal s) :=
  inferInstanceAs (Decidable (_ = true))

-- Con el calendario de días naturales, tres años son 1.080 días y un año, 360 ([CAU 121.1]).
example : plazoDeSolicitudEnDias Calendario.naturales .cobroExcesivo 0 0 = 1080 := by decide
example : plazoDeSolicitudEnDias Calendario.naturales .mercanciasDefectuosas 0 0 = 360 := by decide
example : plazoDeSolicitudEnDias Calendario.naturales .errorDeLasAutoridades 0 0 = 1080 := by decide
example : plazoDeSolicitudEnDias Calendario.naturales .equidad 0 0 = 1080 := by decide
-- Los tres meses del art. 116.6 son 90 días con meses de 30 días.
example : Calendario.naturales.masMeses 0 mesesParaEjecutarLaDevolucion = 90 := by decide

-- Fuera del año, la devolución por mercancías defectuosas solo entra con la prórroga del párrafo segundo
-- del art. 121.1, y solo si los días de prórroga probados alcanzan ([CAU 121.1]).
example : ¬ prorrogaPorCasoFortuito Calendario.naturales .mercanciasDefectuosas 0 30 false 0 400 := by decide
example : ¬ prorrogaPorCasoFortuito Calendario.naturales .mercanciasDefectuosas 0 30 true 0 400 := by decide
example : prorrogaPorCasoFortuito Calendario.naturales .mercanciasDefectuosas 0 100 true 0 400 := by decide
-- La prórroga, alegada ante la autoridad, hace proceder la solicitud ([CAU 121.1, párrafo segundo]).
example :
    procede Calendario.naturales
        { motivo := .mercanciasDefectuosas, fechaDeSolicitud := 400, importeSolicitado := euros 100,
          casoFortuitoOFuerzaMayor := true, diasDeProrroga := 100,
          defectuosas := { rechazadasPorElImportador := true,
                           defectuosasOIncumplenElContrato := true, salieronDelTerritorio := true } } =
      true := by decide

-- Cobro excesivo de 100 euros solicitado al día siguiente de la notificación ([CAU 117.1]).
example :
    procede Calendario.naturales
        { motivo := .cobroExcesivo, fechaDeSolicitud := 1, importeSolicitado := euros 100,
          exceso := { importeNotificado := euros 500, importeExigible := euros 400 } } = true := by decide
-- El mismo cobro excesivo, solicitado al día 1.081: fuera del plazo de tres años ([CAU 121.1.a]).
example :
    procede Calendario.naturales
        { motivo := .cobroExcesivo, fechaDeSolicitud := 1081, importeSolicitado := euros 100,
          exceso := { importeNotificado := euros 500, importeExigible := euros 400 } } = false := by decide

-- Mercancías defectuosas: en plazo al día 360 y fuera al 361 ([CAU 121.1.b]).
example :
    procede Calendario.naturales
        { motivo := .mercanciasDefectuosas, fechaDeSolicitud := 360, importeSolicitado := euros 100,
          defectuosas := { rechazadasPorElImportador := true,
                           defectuosasOIncumplenElContrato := true, salieronDelTerritorio := true } } =
      true := by decide
example :
    procede Calendario.naturales
        { motivo := .mercanciasDefectuosas, fechaDeSolicitud := 361, importeSolicitado := euros 100,
          defectuosas := { rechazadasPorElImportador := true,
                           defectuosasOIncumplenElContrato := true, salieronDelTerritorio := true } } =
      false := by decide
-- Mercancías usadas más allá de la comprobación: no procede ([CAU 118.2]).
example :
    procedePorMercanciasDefectuosas
        { rechazadasPorElImportador := true, defectuosasOIncumplenElContrato := true,
          utilizadas := true, salieronDelTerritorio := true } = false := by decide
-- Vendidas después de comprobar el defecto: no procede ([CAU 118.3.c]).
example :
    procedePorMercanciasDefectuosas
        { rechazadasPorElImportador := true, defectuosasOIncumplenElContrato := true,
          salieronDelTerritorio := true, vendidasTrasComprobarElDefecto := true } = false := by decide

-- Una solicitud de 10 euros alcanza el umbral ([CAU 116.2]).
theorem diezEurosAlcanzanElUmbral : DevolucionSuperaUmbral (euros 10) false := by decide

-- Si el motivo invocado no prospera, la autoridad ha de examinar los demás ([CAU 121.2]).
example : debeExaminarOtrosMotivos false = true := by decide
example : debeExaminarOtrosMotivos true = false := by decide

-- Por debajo de 10 euros no se devuelve, salvo que el interesado pida menos ([CAU 116.2]).
example : superaElUmbral (euros 10) false = true := by decide
example : superaElUmbral (euros 9) false = false := by decide
example : superaElUmbral (euros 9) true = true := by decide

-- El exceso es lo notificado de más: 500 - 400 = 100 euros ([CAU 117.1]).
example :
    excesoDeCobro { importeNotificado := euros 500, importeExigible := euros 400 } = euros 100 := by decide
-- Si lo exigible supera lo notificado no hay exceso que devolver.
example :
    excesoDeCobro { importeNotificado := euros 400, importeExigible := euros 500 } = 0 := by decide

-- Contingente agotado: no procede el cobro excesivo basado en el derecho reducido ([CAU 117.2.a]).
example :
    procedeElExceso
        { importeNotificado := euros 500, importeExigible := euros 400,
          seBasaEnDerechoReducido := true, esContingenteArancelario := true,
          contingenteAgotado := true } = false := by decide
-- Derecho restablecido en un supuesto que no es contingente: tampoco ([CAU 117.2.b]).
example :
    procedeElExceso
        { importeNotificado := euros 500, importeExigible := euros 400,
          seBasaEnDerechoReducido := true, derechoRestablecido := true } = false := by decide
-- Notificada la deuda en contra de lo establecido en el art. 102.1, párrafo segundo, letras c) o d), se
-- devuelve aunque no haya exceso alguno ([CAU 117.1]).
example :
    procedeElExceso
        { importeNotificado := euros 500, importeExigible := euros 500,
          notificadaContraEl102 := true } = true := by decide

-- Sin las condiciones del art. 117.2, la devolución por error se concede con la declaración completa y
-- documentada ([CAU 119.2]).
example :
    procedePorErrorDelApartado2
        { huboError := true, noSeAplicoElDerechoReducidoOTipoCero := true,
          declaracionCompletaYDocumentada := true } = true := by decide
-- Si faltaban documentos, no.
example :
    procedePorErrorDelApartado2
        { huboError := true, noSeAplicoElDerechoReducidoOTipoCero := true } = false := by decide
-- Si se cumplen las condiciones del art. 117.2, no se aplica este apartado, sino el 117.
example :
    procedePorErrorDelApartado2
        { huboError := true, cumpleLasCondicionesDel1172 := true,
          noSeAplicoElDerechoReducidoOTipoCero := true,
          declaracionCompletaYDocumentada := true } = false := by decide

-- El acto fraudulento excluye la devolución, aunque el motivo concurra ([CAU 116.5]).
example :
    procede Calendario.naturales
        { motivo := .cobroExcesivo, fechaDeSolicitud := 1, importeSolicitado := euros 100,
          actoFraudulento := true,
          exceso := { importeNotificado := euros 500, importeExigible := euros 400 } } = false := by decide

-- Error de las autoridades no detectable y buena fe: procede ([CAU 119.1]).
example : procedePorError { huboError := true, buenaFe := true } = true := by decide
-- Error detectable por el deudor: no procede ([CAU 119.1.a]).
example :
    procedePorError { huboError := true, buenaFe := true, detectableRazonablemente := true } =
      false := by decide
-- Con anuncio de la Comisión no hay buena fe ([CAU 119.3]).
example : procedePorError { huboError := true, buenaFe := true, anuncioDeLaComision := true } = false := by decide
-- Certificado incorrecto de un tercer país: el error no es detectable ([CAU 119.3]).
example : errorNoDetectable { certificadoDeTercerPais := true } = true := by decide
-- Salvo que se base en hechos incorrectos del exportador que las autoridades no conocían.
example :
    errorNoDetectable
        { certificadoDeTercerPais := true, certificadoBasadoEnHechosIncorrectos := true } =
      false := by decide
-- Si las autoridades lo sabían, el error vuelve a no ser detectable.
example :
    errorNoDetectable
        { certificadoDeTercerPais := true, certificadoBasadoEnHechosIncorrectos := true,
          lasAutoridadesLoSabian := true } = true := by decide

-- Equidad: hacen falta circunstancias especiales ([CAU 120.2]).
example : procedePorEquidad { situacionExcepcionalFrenteAOtrosOperadores := true } = true := by decide
example : procedePorEquidad {} = false := by decide
example :
    procedePorEquidad { situacionExcepcionalFrenteAOtrosOperadores := true,
                        fraudeONegligenciaManifiesta := true } = false := by decide

-- La invalidación de la declaración es motivo de devolución si efectivamente se invalidó ([CAU 116.1]).
example :
    cumpleElMotivo { motivo := .invalidacionDeLaDeclaracion, declaracionInvalidada := true } = true := by decide
example :
    cumpleElMotivo { motivo := .invalidacionDeLaDeclaracion, declaracionInvalidada := false } =
      false := by decide

-- Alcanzado 500.000 euros, se transmite el caso a la Comisión ([CAU 116.3.d]).
example : debeTransmitirseALaComision (euros 500000) true [.importeDeQuinientosMilEuros] = true := by decide
example : debeTransmitirseALaComision (euros 499999) true [.importeDeQuinientosMilEuros] = false := by decide
-- Un error de la Comisión obliga a transmitir sin umbral ([CAU 116.3.b]).
example : debeTransmitirseALaComision (euros 100) true [.errorDeLaComision] = true := by decide
-- Y una investigación de la Unión, también ([CAU 116.3.c]).
example : debeTransmitirseALaComision (euros 100) true [.investigacionDeLaUnion] = true := by decide
-- Sin error ni equidad, no procede la transmisión.
example : debeTransmitirseALaComision (euros 600000) false [.importeDeQuinientosMilEuros] = false := by decide

-- De oficio solo cabe por los motivos de los arts. 117, 119 y 120 ([CAU 116.4]).
example : cabeDeOficio .cobroExcesivo = true := by decide
example : cabeDeOficio .errorDeLasAutoridades = true := by decide
example : cabeDeOficio .mercanciasDefectuosas = false := by decide
example : cabeDeOficio .invalidacionDeLaDeclaracion = false := by decide

-- Intereses: sin ejecución dentro de los tres meses, proceden ([CAU 116.6]).
example : SeEjecutoEnPlazo Calendario.naturales 0 90 := by decide
example : ProcedenIntereses Calendario.naturales 0 91 false := by decide
example : ¬ ProcedenIntereses Calendario.naturales 0 90 false := by decide
-- Si el retraso no es imputable a las autoridades, no hay intereses.
example : ¬ ProcedenIntereses Calendario.naturales 0 91 true := by decide
-- Corren desde la expiración de los tres meses hasta la devolución: del día 91 al 100, diez días.
example : diasDeIntereses Calendario.naturales 0 90 = 0 := by decide
example : diasDeIntereses Calendario.naturales 0 100 = 10 := by decide

-- La devolución por error o por equidad se comunica a la Comisión ([CAU 121.4]).
example : debeInformarseALaComision .errorDeLasAutoridades = true := by decide
example : debeInformarseALaComision .equidad = true := by decide
example : debeInformarseALaComision .mercanciasDefectuosas = false := by decide

-- La deuda vuelve a ser exigible si la devolución fue indebida y no ha vencido el art. 103 ([CAU 116.7]).
example : laDeudaVuelveASerExigible true false = true := by decide
example : laDeudaVuelveASerExigible true true = false := by decide
example : laDeudaVuelveASerExigible false false = false := by decide

/-- [CAU 117.1] Sin exceso y sin notificación hecha en contra de lo establecido en el art. 102.1, párrafo
segundo, letras c) o d), no hay nada que devolver. -/
theorem sinExcesoNoHayDevolucion (e : Exceso) (h : e.importeNotificado ≤ e.importeExigible)
    (hn : e.notificadaContraEl102 = false) : procedeElExceso e = false := by
  unfold procedeElExceso
  have hlt : decide (e.importeExigible < e.importeNotificado) = false := by
    simp [Nat.not_lt.mpr h]
  rw [hn, hlt]
  rfl

/-- [CAU 117.1] La notificación hecha en contra de lo establecido en el art. 102.1, párrafo segundo,
letras c) o d), da derecho a la devolución aunque lo notificado no exceda de lo exigible.
Caso: deuda de 500 euros notificada contra el art. 102.1, párrafo segundo, letra c), sin exceso alguno. -/
theorem laNotificacionContraEl102DaDerechoADevolucion (e : Exceso)
    (h : e.notificadaContraEl102 = true) : procedeElExceso e = true := by
  unfold procedeElExceso
  rw [h]
  rfl

/-- [CAU 121.1] El plazo de un año de las mercancías defectuosas es más corto que el de tres años de los
demás motivos. -/
theorem lasDefectuosasCaducanAntes (p : Nat) :
    plazoDeSolicitudEnMeses .mercanciasDefectuosas p <
      plazoDeSolicitudEnMeses .cobroExcesivo p := by
  simp [plazoDeSolicitudEnMeses]

/-- [CAU 116.5] El acto fraudulento del deudor impide la devolución o condonación. -/
theorem elFraudeImpideLaDevolucion (cal : Calendario) (s : Solicitud) (h : s.actoFraudulento = true) :
    procede cal s = false := by
  unfold procede
  rw [h]
  simp only [Bool.and_false, Bool.not_true]

/-- [CAU 119.1] El error que el deudor pudo detectar razonablemente no da derecho a la devolución. -/
theorem elErrorDetectableNoDaDerechoADevolucion (e : Error) (h : e.certificadoDeTercerPais = false)
    (hd : e.detectableRazonablemente = true) : procedePorError e = false := by
  unfold procedePorError errorNoDetectable
  rw [h]
  simp only [Bool.false_eq_true, ite_false, hd, Bool.not_true, Bool.and_false, Bool.false_and]

/-- [CAU 116.6] Si la devolución se ejecuta en plazo, no devenga intereses. -/
theorem ejecutadaEnPlazoNoHayIntereses (cal : Calendario) (decision ejecucion : Dia)
    (retraso : Bool) (h : SeEjecutoEnPlazo cal decision ejecucion) :
    ¬ ProcedenIntereses cal decision ejecucion retraso := by
  intro hno
  exact hno.1 h

/-- [CAU 116.6] Si el retraso no es imputable a las autoridades, tampoco proceden intereses. -/
theorem retrasoNoImputableNoDevengaIntereses (cal : Calendario) (decision ejecucion : Dia) :
    ¬ ProcedenIntereses cal decision ejecucion true := by
  intro h
  exact Bool.noConfusion h.2

/-- [CAU 120.1] La equidad exige circunstancias especiales: sin situación excepcional no procede. -/
theorem sinCircunstanciasEspecialesNoHayEquidad (q : Equidad)
    (h : q.situacionExcepcionalFrenteAOtrosOperadores = false) : procedePorEquidad q = false := by
  unfold procedePorEquidad hayCircunstanciasEspeciales
  rw [h]
  simp only [Bool.false_and]

/-- [CAU 116.7] Restablecida la deuda, solo es exigible si no ha vencido el plazo del art. 103. -/
theorem laDeudaRestablecidaSoloEsExigibleSiNoVencioElArt103 (plazoVencido : Bool) :
    laDeudaVuelveASerExigible true plazoVencido = !plazoVencido := by
  cases plazoVencido <;> rfl

/-- [CAU 121.3] La suspensión por recurso no acorta el plazo de solicitud. -/
theorem laSuspensionAlargaElPlazoDeSolicitud (cal : Calendario) (m : Motivo)
    (plazoDeInvalidacionEnMeses : Nat) (suspensiones : List Suspension) (notificacion solicitud : Dia)
    (h : SolicitudEnPlazo cal m plazoDeInvalidacionEnMeses notificacion solicitud) :
    SolicitudEnPlazoConSuspension cal m plazoDeInvalidacionEnMeses suspensiones notificacion
      solicitud := by
  unfold SolicitudEnPlazo at h
  unfold SolicitudEnPlazoConSuspension
  obtain ⟨h1, h2⟩ := h
  refine ⟨h1, Nat.le_trans h2 ?_⟩
  apply Nat.add_le_add_left
  exact Nat.le_add_right _ _

/-- [CAU 116.3.a), b) y c)] Las causas distintas del umbral de la letra d) obligan a transmitir el caso a
la Comisión cualquiera que sea el importe: bastan 100 euros si la Comisión ha cometido un error. -/
theorem lasCausasSinUmbralObliganCualquierImporte (importe : Centimos) :
    debeTransmitirseALaComision importe true [.errorDeLaComision] = true := by
  simp [debeTransmitirseALaComision, concurreCausaDeTransmision]

/-- [CAU 116.6] Ejecutada la devolución en plazo, no hay días de intereses que contar. -/
theorem ejecutadaEnPlazoNoDevengaDiasDeIntereses (cal : Calendario) (decision ejecucion : Dia)
    (h : SeEjecutoEnPlazo cal decision ejecucion) : diasDeIntereses cal decision ejecucion = 0 := by
  simp [diasDeIntereses, h]

/-- [CAU 119.2] El error de las autoridades con las condiciones del art. 117.2 incumplidas y la
declaración completa es motivo de devolución, aunque no concurran el error no detectable ni la buena fe
del art. 119.1. -/
theorem sinLasCondicionesDel1172TambienHayDevolucionPorError (s : Solicitud)
    (hm : s.motivo = .errorDeLasAutoridades) (h : procedePorErrorDelApartado2 s.error = true) :
    cumpleElMotivo s = true := by
  unfold cumpleElMotivo
  rw [hm]
  simp [h]

/-- [CAU 121.1, párrafo segundo] Sin caso fortuito ni fuerza mayor probados no hay prórroga: el plazo es
el del párrafo primero, digan lo que digan los días que se invoquen. -/
theorem sinCasoFortuitoNoHayProrroga (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses
    diasDeProrroga : Nat) (notificacion solicitud : Dia) :
    prorrogaPorCasoFortuito cal m plazoDeInvalidacionEnMeses diasDeProrroga false notificacion solicitud ↔
      SolicitudEnPlazo cal m plazoDeInvalidacionEnMeses notificacion solicitud := by
  unfold prorrogaPorCasoFortuito SolicitudEnPlazo
  simp

/-- [CAU 121.1, párrafo segundo] Probado el caso fortuito, la prórroga cubre lo que el párrafo primero
dejaba fuera de plazo. -/
theorem elCasoFortuitoProrrogaElPlazo (cal : Calendario) (m : Motivo) (plazoDeInvalidacionEnMeses
    diasDeProrroga : Nat) (notificacion solicitud : Dia)
    (h : DentroDeDias notificacion solicitud
      (plazoDeSolicitudEnDias cal m plazoDeInvalidacionEnMeses notificacion + diasDeProrroga)) :
    prorrogaPorCasoFortuito cal m plazoDeInvalidacionEnMeses diasDeProrroga true notificacion solicitud := by
  simpa [prorrogaPorCasoFortuito] using h
