import LeyEspanola.IRPF.GananciasPatrimoniales

/-!
# Motor FIFO de valores, criptomonedas y fondos (arts. 33.5, 34.1, 35, 37.1.c, 37.1.h, 37.2 y 94 LIRPF)

Formaliza el cálculo determinista de la ganancia o pérdida patrimonial que se pone de manifiesto al
transmitir valores homogéneos, sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md` y como
continuación de `LeyEspanola/IRPF/GananciasPatrimoniales.lean`, de cuyo vocabulario reutiliza el
concepto de permuta, la clase de valor (`ClaseValor`) y los plazos de la regla antiaplicación; la clase
de activo de este módulo (`ClaseActivo`) distingue los valores de los elementos patrimoniales que no lo
son, a los que el texto reserva la letra e) del art. 33.5.

Se formaliza:
* la **cartera** como lista de lotes de adquisición ordenada de la más antigua a la más reciente, con
  la cantidad en unidades enteras escaladas (satoshis en las criptomonedas, millonésimas de
  participación en los fondos de inversión), el importe satisfecho, las comisiones y la fecha;
* el **consumo estricto de los lotes más antiguos** en cada transmisión, también cuando la transmisión
  no agota el lote más antiguo y hay que partir su coste ([LIRPF 37.2]);
* el **resultado de la venta**: el valor de transmisión, minorado en los gastos y tributos de la
  transmisión, menos el coste de adquisición de los valores que el orden de antigüedad atribuye a ella
  ([LIRPF 34.1.a], [LIRPF 35.1], [LIRPF 35.2]);
* la **permuta cripto-cripto**: se valora la transmisión por el mayor de los dos valores de mercado
  ([LIRPF 37.1.h]) y el lote recibido se anota por el importe que resulte del criterio
  `loteRecibidoAlMayorDeLosDos`, con la fecha de la permuta;
* el **diferimiento del traspaso** entre instituciones de inversión colectiva, que no computa ganancia
  ni pérdida y conserva el valor y la fecha de adquisición de las participaciones reembolsadas
  ([LIRPF 94.1]), con el valor de transmisión de las participaciones del art. 37.1.c) ([LIRPF 37.1.c])
  y, cuando la institución no está regulada por la Ley 35/2003, con los requisitos añadidos del
  art. 94.2 ([LIRPF 94.2]);
* la **regla antiaplicación** de las pérdidas por recompra de valores homogéneos dentro de los dos
  meses anteriores o posteriores (valores admitidos a negociación, [LIRPF 33.5.f]) o del año anterior
  o posterior (no admitidos, [LIRPF 33.5.g]), y la de los **elementos patrimoniales que no son valores
  ni participaciones** —los criptoactivos—, cuya readquisición solo cuenta si es posterior y dentro del
  año siguiente ([LIRPF 33.5.e]);
* la **integración de la pérdida diferida**, prorrateada por las unidades que se transmitan en las
  letras f) y g) ([LIRPF 33.5, párrafo final]) e íntegra en la transmisión posterior del elemento
  patrimonial en la letra e);
* el **motor** que recorre el diario de operaciones, que debe venir ordenado por fecha —el módulo lo
  declara en `DiarioEnOrden` y no lo comprueba, ni ordena el diario— y devuelve la cartera que queda,
  los lotes recibidos por permuta, el resultado computado y las pérdidas diferidas.

El modelo es una cartera por valor homogéneo: dos criptomonedas distintas, o dos fondos distintos, no
son valores homogéneos y no comparten el orden de antigüedad, de modo que cada una lleva su propia
cartera y su propio diario. El traspaso del art. 94.1 se formaliza por eso entre dos carteras, como
una función que devuelve las dos y el resultado que computa.

Simplificaciones:
* Las cantidades se anotan en la unidad mínima divisible de cada valor, sin decimales: satoshis para
  las criptomonedas y millonésimas de participación para los fondos.
  Caso: 0,5 bitcoin son `50000000` unidades y 12,345678 participaciones son `12345678`.
  Fuente: no hay norma que fije la unidad de cuenta: el art. 37.2 LIRPF no la regula, y ni la LIRPF ni
  el Reglamento de desarrollo de la Ley 35/2003 aprobado por el RD 1082/2012, de 13 de julio, fijan seis
  decimales para las participaciones. La anotación en millonésimas es una convención interna del modelo
  y el bitcoin se divide en cien millones de satoshis por un hecho técnico, no jurídico.
* La parte proporcional del coste que corresponde a una transmisión parcial se calcula con división
  entera truncada y el resto permanece en el lote por diferencia, de modo que el coste de la cartera
  ni se crea ni se destruye.
  Caso: un lote de 3 unidades adquirido por 100 céntimos del que se venden 1 consume 33 céntimos de
  coste y deja 67 en el lote.
  Fuente: art. 35.1 LIRPF (el valor de adquisición es el importe real más los gastos inherentes) y
  art. 37.2 LIRPF (los transmitidos son los adquiridos en primer lugar). Que el resto permanezca en el
  lote, de modo que el coste total ni se cree ni se destruya, es la regla del apartado 2 del art. 11 de
  la Ley 46/1998, de 17 de diciembre, sobre introducción del euro, que impide alterar el importe por
  redondeos de operaciones intermedias; la división entera truncada —y no el redondeo al céntimo más
  próximo de su apartado 1— es la convención del módulo `LeyEspanola/IRPF/Tipos.lean`, y la diferencia
  nunca excede de un céntimo por lote.
* Las comisiones de adquisición se suman al coste del lote y las de transmisión se restan del valor de
  transmisión; en la permuta y en el traspaso no se modelan comisiones del lado de lo recibido.
  Caso: comprar 1 bitcoin por 30.000 € con 100 € de comisión y venderlo por 40.000 € con 150 € de
  comisión da 9.750 € de ganancia (3.985.000 − 3.010.000 céntimos), no 10.000 €.
  Fuente: art. 35.1.b) LIRPF («los gastos y tributos inherentes a la adquisición, excluidos los
  intereses, que hubieran sido satisfechos por el adquirente») y art. 35.2 LIRPF («De este valor se
  deducirán los gastos y tributos a que se refiere la letra b) del apartado 1 en cuanto resulten
  satisfechos por el transmitente»).
* Toda adquisición anota unidades: las carteras que maneja el motor no tienen lotes vacíos, y ese
  invariante (`SinLotesVacios`) es la hipótesis con la que se demuestra que transmitir toda la cartera
  la deja vacía.
  Caso: un lote de 0 unidades y 200 céntimos de coste no es alcanzable con las operaciones del módulo,
  porque una compra de cero unidades no adquiere nada y el consumo parcial deja siempre unidades.
  Fuente: art. 37.2 LIRPF (los lotes son valores adquiridos) y art. 35.1 LIRPF (el valor de adquisición
  es el importe satisfecho por lo adquirido).
* El motor cuenta la pérdida diferida por la regla antiaplicación en unidades de la cartera que
  permanece en el patrimonio y la integra, en las letras f) y g), en proporción a las unidades que se
  transmiten después; en la letra e) la integra íntegra en cuanto se produce una transmisión posterior
  del elemento patrimonial.
  Caso: diferidos 2.000 € de pérdida con 0,2 bitcoin en cartera, transmitir los 0,2 bitcoin íntegros
  integra los 2.000 €; con la letra e) transmitir solo 0,1 bitcoin también integra los 2.000 €, porque
  la regla no prorratea.
  Fuente: art. 33.5, párrafo final, LIRPF («las pérdidas patrimoniales se integrarán a medida que se
  transmitan los valores o participaciones que permanezcan en el patrimonio del contribuyente»), que
  solo alcanza a los párrafos f) y g), frente a la letra e), que dice «esta pérdida patrimonial se
  integrará cuando se produzca la posterior transmisión del elemento patrimonial».

Interpretaciones:
* El art. 37.2 ordena consumir los valores adquiridos en primer lugar, pero no dice qué ocurre con el
  resto del lote cuando la transmisión no lo agota. Este módulo lo parte: la parte transmitida lleva
  su parte proporcional del coste y lo que permanece conserva la fecha de adquisición original y el
  coste no consumido, de modo que la transmisión siguiente vuelve a tomar de ese mismo lote antes que
  de los posteriores.
  Caso: dos lotes de 1.000 acciones a 10 € y 30 €; transmitir 500 consume 500 acciones del lote
  antiguo por 5.000 € y las 500 restantes siguen siendo las más antiguas.
  Fuente: art. 37.2, párrafo 1, LIRPF («cuando existan valores homogéneos se considerará que los
  transmitidos por el contribuyente son aquéllos que adquirió en primer lugar»).
* La permuta cripto-cripto es una alteración patrimonial sujeta: el art. 37.1.h) determina la ganancia
  o pérdida «por la diferencia entre el valor de adquisición del bien o derecho que se cede y el mayor
  de los dos siguientes: – El valor de mercado del bien o derecho entregado. – El valor de mercado del
  bien o derecho que se recibe a cambio», y la ley no contempla para ella un diferimiento equivalente
  al del art. 94.1 para los fondos.
  Caso: permutar 1 bitcoin comprado por 10.000 € por 1 ether cuando el bitcoin vale 40.000 € y el
  ether 39.000 € deja una ganancia de 30.000 €.
  Fuente: art. 37.1.h) LIRPF y art. 33.1 LIRPF, que sujeta las variaciones patrimoniales salvo que la
  ley las califique de otra forma.
* El art. 37.1.h) fija el valor de la transmisión, pero no el de adquisición del bien recibido a
  cambio. Este módulo lo anota por el mayor de los dos valores de mercado (`true`, lectura adoptada),
  que es lo coherente con la valoración de la transmisión y con el art. 37.1.b), párrafo 3, y con el
  art. 37.1.d), párrafo final; el criterio `loteRecibidoAlMayorDeLosDos := false` lo anota, en cambio,
  por el valor de mercado de lo que se recibe, que es la lectura literal del art. 35.1.a) («el importe
  real por el que dicha adquisición se hubiera efectuado»).
  Caso: permutar un bitcoin que vale 40.000 € por un ether que vale 39.000 €: con la lectura adoptada
  el ether entra por 40.000 € y no se fabrica una pérdida latente de 1.000 €; con la otra entra por
  39.000 €.
  Fuente: art. 37.1.h) LIRPF, que solo valora la transmisión, y art. 35.1.a) LIRPF, que remite al
  importe real de la adquisición; ninguna de las dos fija cuál es ese importe cuando lo adquirido no se
  compra, sino que se permuta.
* El art. 37.2 limita su regla a «las letras a), b) y c) del apartado anterior»: no alcanza a la
  permuta de la letra h). Aplicar el orden de antigüedad a la permuta cripto-cripto es una decisión de
  modelización coherente con el art. 33.3.a), que considera amortizadas las adquiridas en primer lugar,
  y con el art. 94.1.a) para las instituciones de inversión colectiva, pero no está ordenada por el
  art. 37.2.
  Caso: quien permuta 0,5 bitcoin de un lote de 2021 teniendo otro de 2019 consume primero el de 2019;
  el art. 37.2 no impone ese orden en la permuta, y el art. 33.3.a) sí lo impone en la reducción de
  capital.
  Fuente: art. 37.2 LIRPF («A efectos de lo dispuesto en las letras a), b) y c) del apartado anterior,
  cuando existan valores homogéneos…»), art. 33.3.a) LIRPF y art. 94.1.a) LIRPF.
* El art. 94.1 no exige que la institución de inversión colectiva esté armonizada con la Directiva
  2009/65/CE: se aplica a las reguladas en la Ley 35/2003, de 4 de noviembre, y solo excluye del
  diferimiento los fondos de inversión cotizados y las acciones de las sociedades del mismo tipo. El
  apartado 1 no lo pide; el apartado 2 sí lo exige, junto con la inscripción en el registro especial de
  la Comisión Nacional del Mercado de Valores, para las instituciones constituidas y domiciliadas en
  otros Estados miembros, y añade que la operación se realice a través de entidades comercializadoras
  inscritas en la CNMV y que no tenga por objeto participaciones análogas a los fondos cotizados. El
  módulo no añade el requisito de armonización a las instituciones españolas y lo exige a las
  extranjeras.
  Caso: el traspaso entre dos fondos españoles regulados por la Ley 35/2003 difiere aunque alguno no
  figure entre los armonizados; el reembolso de un fondo cotizado se computa siempre; y el traspaso a
  un fondo luxemburgués que no esté armonizado, inscrito y comercializado por entidad inscrita en la
  CNMV no difiere.
  Fuente: art. 94.1.a), párrafo 1, LIRPF («instituciones de inversión colectiva reguladas en la Ley
  35/2003, de 4 de noviembre, de Instituciones de Inversión Colectiva»), párrafo 3, que excluye «fondos
  de inversión cotizados o acciones de las sociedades del mismo tipo», y art. 94.2.a), que extiende el
  régimen a las instituciones «reguladas por la Directiva 2009/65/CE… constituidas y domiciliadas en
  algún Estado miembro de la Unión Europea e inscritas en el registro especial de la Comisión Nacional
  del Mercado de Valores» con los tres requisitos de sus números 1.º a 3.º.
* Las condiciones del art. 94.1.a), número 2.º, se acreditan por el procedimiento del Reglamento: el
  número de socios es el del último informe trimestral remitido a la CNMV y el contribuyente debe
  comunicar documentalmente, al ordenar la operación, que no ha participado en más del 5 por ciento del
  capital ([RIRPF 52.1], [RIRPF 52.2]); la exclusión de los fondos cotizados se reitera en la
  disposición adicional cuarta del Reglamento ([RIRPF DA4]).
  Caso: una SICAV con 800 socios en la que el contribuyente tuvo el 3 % del capital difiere si
  comunica documentalmente ese extremo al ordenar la operación; si no lo comunica, la transmisión se
  computa.
  Fuente: art. 52.1.a) y b) y art. 52.2 del Reglamento del IRPF, aprobado por el RD 439/2007, de 30 de
  marzo, y su disposición adicional cuarta; art. 94.3 LIRPF, que remite la determinación del número de
  socios y del porcentaje al «procedimiento que reglamentariamente se establezca».

Criterios:
* Una lectura del texto cambia el resultado y queda parametrizada en `Criterios`: los campos
  `laRecompraSonLosValoresQuePermanecen`, `criptoSeRigePorLaLetraE` y `loteRecibidoAlMayorDeLosDos`,
  cada uno con su caso y su fuente.
* La proporción de la pérdida que se difiere cuando solo se readquiere parte de los valores
  transmitidos es el criterio `antiaplicacionProporcional` de
  `LeyEspanola.IRPF.GananciasPatrimoniales`; este módulo computa o difiere íntegra la pérdida de cada
  transmisión y no lo duplica.

No formalizado:
* [LIRPF 33.5.e] no formalizado, en la parte en que la pérdida diferida se integra «cuando se produzca la
  posterior transmisión del elemento patrimonial»: se modela como integración íntegra en la primera
  transmisión posterior, pero no se sigue el rastro de cada lote readquirido por separado.
* [LIRPF 37.1.c] no formalizado, en la parte que fija el valor sustitutivo cuando no existe valor
  liquidativo («se tomará el valor del patrimonio neto que corresponda a las acciones o participaciones
  transmitidas resultante del balance»): el valor liquidativo, el precio pactado y la cotización entran
  como datos y el modelo no levanta el patrimonio neto del balance.
* [LIRPF 94.2.a), número 2.º] no formalizado: el cómputo del número de socios y del porcentaje por
  compartimento o subfondo comercializado se recibe como dato ya referido al compartimento, porque el
  modelo no representa la estructura interna de la institución.
* [LIRPF 94.1.b] no formalizado: los resultados distribuidos por las instituciones de inversión
  colectiva son rendimientos del capital mobiliario, que se formalizan en
  `LeyEspanola/IRPF/CapitalMobiliario.lean`.
* [LIRPF 94.1.c] no formalizado: la reducción de capital de las sociedades de inversión de capital
  variable con devolución de aportaciones se califica como rendimiento del capital mobiliario con los
  límites de la letra c), que pertenecen al art. 25.1.a) y no al cálculo de la ganancia patrimonial.
* [LIRPF 94.1.a], párrafo 3, en la parte que se remite al «procedimiento que reglamentariamente se
  establezca» para destinar el importe del reembolso: se modela como dato el destino del importe,
  porque el Reglamento no fija un procedimiento que cambie el resultado.
-/

namespace LeyEspanola.IRPF.FIFOValoresYCripto

open LeyEspanola.IRPF
open LeyEspanola.IRPF.GananciasPatrimoniales (ordenDeFecha dentroDeMesesEnAmbosSentidos
  dentroDeMesesSiguientes mesesPorAnio plazoAntiaplicacionMeses valorDeTransmisionPermuta
  permuta_toma_el_valor_del_entregado maxCentimos ClaseValor)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 33.5.f) y g): ¿la recompra que activa la regla antiaplicación son los valores homogéneos que
  permanecen en el patrimonio del contribuyente (`true`, lectura adoptada) o también la propia
  adquisición de los valores que se transmiten cuando cae dentro del plazo (`false`)?
  Caso: comprar 100 acciones el 1 de febrero y venderlas todas con pérdida el 1 de marzo. Con la
  lectura adoptada la pérdida se computa, porque no queda ningún valor homogéneo en el patrimonio; con
  la otra se difiere siempre, porque la adquisición de esos mismos valores está dentro de los dos
  meses anteriores.
  Fuente: art. 33.5, párrafo final, LIRPF («las pérdidas patrimoniales se integrarán a medida que se
  transmitan los valores o participaciones que permanezcan en el patrimonio del contribuyente»), que
  liga la pérdida diferida a los valores que permanecen y no a los transmitidos. -/
  laRecompraSonLosValoresQuePermanecen : Bool := true
  /-- Art. 33.5.e): ¿la pérdida de la transmisión de un elemento patrimonial que no es valor ni
  participación —una criptomoneda— se rige por la letra e) (`true`, lectura adoptada), con ventana solo
  posterior de un año e integración íntegra en la transmisión posterior, o se trata como un valor no
  admitido a negociación de la letra g) (`false`), con ventana de un año en ambos sentidos e
  integración prorrateada?
  Caso: vender 1 bitcoin con 2.000 € de pérdida el 1 de marzo de 2020 y recomprar 0,2 bitcoin el 1 de
  diciembre de 2019. Con la lectura adoptada la pérdida se computa, porque la recompra es anterior; con
  la otra se difiere, porque la letra g) también mira el año anterior.
  Fuente: art. 33.5.e) LIRPF, que habla de «elementos patrimoniales» y de «el año siguiente», frente a
  las letras f) y g), que hablan de «valores o participaciones» admitidos o no a negociación en los
  mercados de la Directiva 2004/39/CE y de «el año anterior o posterior». -/
  criptoSeRigePorLaLetraE : Bool := true
  /-- Art. 37.1.h) y 35.1.a): ¿el lote recibido en la permuta se anota por el mayor de los dos valores
  de mercado (`true`, lectura adoptada) o por el valor de mercado del bien que se recibe (`false`)?
  Caso: permutar un bitcoin que vale 40.000 € por un ether que vale 39.000 €: con la lectura adoptada
  el ether entra por 40.000 €, y con la otra por 39.000 €, 1.000 € menos.
  Fuente: art. 37.1.h) LIRPF, que solo fija el valor de la transmisión, y art. 35.1.a) LIRPF, que
  remite al «importe real por el que dicha adquisición se hubiera efectuado». -/
  loteRecibidoAlMayorDeLosDos : Bool := true

/-! ## Unidades escaladas y lotes de adquisición -/

/-- Cantidad de un valor en su unidad mínima divisible, para operar con enteros exactos y decidibles:
satoshis en las criptomonedas y millonésimas de participación en los fondos de inversión. -/
abbrev Unidades := Nat

/-- Un bitcoin se anota en cien millones de satoshis. -/
def satoshisPorBitcoin : Unidades := 100000000

/-- Una participación de institución de inversión colectiva se anota con seis decimales. -/
def millonesimasPorParticipacion : Unidades := 1000000

example : satoshisPorBitcoin = 100000000 := by decide
example : millonesimasPorParticipacion = 1000000 := by decide

/-- Parte de un importe que corresponde a `n` de las `unidades` de un lote, en división entera
truncada. Un lote sin unidades no tiene parte que asignar. -/
def parteProporcional (importe unidades n : Nat) : Centimos :=
  if unidades = 0 then 0 else importe * n / unidades

/-- Si se consumen todas las unidades del lote, la parte proporcional es el importe entero. -/
theorem parteProporcional_de_todo (importe unidades : Nat) (h : 0 < unidades) :
    parteProporcional importe unidades unidades = importe := by
  have hne : unidades ≠ 0 := Nat.ne_of_gt h
  simp only [parteProporcional, hne]
  exact Nat.mul_div_left importe h

/-- La parte proporcional de un lote nunca supera el importe del lote. -/
theorem parteProporcional_no_excede (importe unidades n : Nat) (h : n ≤ unidades) :
    parteProporcional importe unidades n ≤ importe := by
  unfold parteProporcional
  split
  · exact Nat.zero_le _
  · rename_i hunidades
    have hpos : 0 < unidades := Nat.pos_of_ne_zero hunidades
    calc importe * n / unidades ≤ importe * unidades / unidades :=
          Nat.div_le_div_right (Nat.mul_le_mul_left importe h)
      _ = importe := Nat.mul_div_left importe hpos

/-- Consumir ninguna unidad no consume importe. -/
theorem parteProporcional_cero (importe unidades : Nat) :
    parteProporcional importe unidades 0 = 0 := by
  unfold parteProporcional
  split <;> simp

/-- La parte consumida de un lote y la que permanece suman lo que había: sirve tanto para las
unidades como para el coste. -/
theorem parte_y_resto (n total resto : Nat) (h : n ≤ total) :
    n + (total - n + resto) = total + resto := by
  rw [← Nat.add_assoc, Nat.add_sub_cancel' h]

/-- La parte consumida de un lote y la que permanece suman lo que había, para el coste y las comisiones
a la vez. -/
theorem costes_parte_y_resto (c c' f f' resto : Nat) (h1 : c ≤ c') (h2 : f ≤ f') :
    (c + f) + ((c' - c + (f' - f)) + resto) = (c' + f') + resto := by
  have e1 : c + (c' - c) = c' := Nat.add_sub_cancel' h1
  have e2 : f + (f' - f) = f' := Nat.add_sub_cancel' h2
  omega

example : parteProporcional (euros 1000) 3 1 = 33333 := by decide
example : parteProporcional (euros 1000) 4 2 = 50000 := by decide
example : parteProporcional (euros 1000) 4 4 = 100000 := by decide
example : parteProporcional (euros 1000) 0 5 = 0 := by decide

/-- [LIRPF 37.2] Lote de valores homogéneos: lo adquirido en una misma operación, con la cantidad, el
importe satisfecho, las comisiones de la adquisición y la fecha, que fija su antigüedad. -/
structure Lote where
  /-- Cantidad adquirida, en unidades escaladas. -/
  unidades : Unidades
  /-- Importe real satisfecho en la adquisición. -/
  coste : Centimos
  /-- Comisiones y gastos inherentes a la adquisición. -/
  comisiones : Centimos := 0
  /-- Fecha de adquisición, que fija el orden de antigüedad del art. 37.2. -/
  fecha : Fecha := ⟨2000, 1, 1⟩
  deriving Repr, DecidableEq

/-- Lote de adquisición con las comisiones y la fecha por defecto. -/
def lote (unidades : Unidades) (coste : Centimos) (comisiones : Centimos := 0)
    (fecha : Fecha := ⟨2000, 1, 1⟩) : Lote :=
  { unidades := unidades, coste := coste, comisiones := comisiones, fecha := fecha }

/-- [LIRPF 35.1] Coste de adquisición del lote: el importe real satisfecho más los gastos y tributos
inherentes a la adquisición, que son las comisiones. -/
def Lote.costeDeAdquisicion (l : Lote) : Centimos := l.coste + l.comisiones

/-- Cantidad de una cartera, en unidades escaladas. -/
def unidadesDe (lotes : List Lote) : Unidades := (lotes.map Lote.unidades).sum

/-- [LIRPF 35.1] Coste de adquisición de una cartera. -/
def costeDe (lotes : List Lote) : Centimos := (lotes.map Lote.costeDeAdquisicion).sum

@[simp] theorem unidadesDe_nil : unidadesDe ([] : List Lote) = 0 := rfl
@[simp] theorem unidadesDe_cons (l : Lote) (ls : List Lote) :
    unidadesDe (l :: ls) = l.unidades + unidadesDe ls := rfl
@[simp] theorem costeDe_nil : costeDe ([] : List Lote) = 0 := rfl
@[simp] theorem costeDe_cons (l : Lote) (ls : List Lote) :
    costeDe (l :: ls) = l.costeDeAdquisicion + costeDe ls := rfl

/-- Ningún lote de la cartera está vacío: toda adquisición tiene unidades. Es el invariante que
mantienen las operaciones del motor, porque una compra de cero unidades no adquiere nada. -/
def SinLotesVacios (lotes : List Lote) : Prop := ∀ l ∈ lotes, 0 < l.unidades

/-- El primer lote de una cartera sin lotes vacíos tiene unidades y el resto de la cartera tampoco
tiene lotes vacíos. -/
theorem sinLotesVacios_cons (l : Lote) (ls : List Lote) (h : SinLotesVacios (l :: ls)) :
    0 < l.unidades ∧ SinLotesVacios ls := by
  refine ⟨h l (by simp), ?_⟩
  intro x hx
  exact h x (by simp [hx])

example : (lote 1000 (euros 10)).costeDeAdquisicion = euros 10 := by decide
example : (lote 1000 (euros 10) (euros 1)).costeDeAdquisicion = euros 11 := by decide
example : costeDe [lote 1000 (euros 10), lote 1000 (euros 30)] = euros 40 := by decide
example : unidadesDe [lote 1000 (euros 10), lote 500 (euros 30)] = 1500 := by decide
example : (lote 1000 (euros 10) 0 ⟨2010, 3, 1⟩).fecha = ⟨2010, 3, 1⟩ := by decide
example : SinLotesVacios [lote 1000 (euros 10), lote 500 (euros 30)] := by
  intro l hl
  simp at hl
  rcases hl with rfl | rfl <;> decide

/-! ## Consumo de los valores adquiridos en primer lugar (art. 37.2) -/

/-- [LIRPF 37.2] Resultado de consumir unidades de una cartera por el orden de antigüedad: los lotes
consumidos, con la parte proporcional de su coste, y los que permanecen en el patrimonio. -/
structure Consumo where
  /-- Lotes que el orden de antigüedad atribuye a la transmisión. -/
  consumidos : List Lote
  /-- Lotes que permanecen en el patrimonio del contribuyente. -/
  restantes : List Lote
  deriving Repr, DecidableEq

/-- Unidades consumidas por la transmisión. -/
def Consumo.unidadesConsumidas (c : Consumo) : Unidades := unidadesDe c.consumidos

/-- Unidades que permanecen en el patrimonio. -/
def Consumo.unidadesRestantes (c : Consumo) : Unidades := unidadesDe c.restantes

/-- [LIRPF 35.1] Coste de adquisición de lo consumido, comisiones incluidas. -/
def Consumo.costeDeAdquisicion (c : Consumo) : Centimos := costeDe c.consumidos

/-- [LIRPF 35.1] Coste de adquisición de lo que permanece, comisiones incluidas. -/
def Consumo.costeRestante (c : Consumo) : Centimos := costeDe c.restantes

/-- [LIRPF 37.2] [LIRPF 94.1.a] Consumo de las `n` primeras unidades por el orden de antigüedad. La cartera
se recorre de la más antigua a la más reciente; el lote más antiguo se consume entero o se parte, y solo se
pasa al siguiente cuando el anterior se agota. El art. 37.2 ordena ese orden para las letras a), b) y c) del
apartado 1 y el art. 94.1.a) para las instituciones de inversión colectiva; en la permuta y en los
criptoactivos es la decisión de modelización documentada en el docstring del módulo. -/
def consumirFIFO : List Lote → Nat → Consumo
  | [], _ => ⟨[], []⟩
  | l :: ls, n =>
    if n = 0 then ⟨[], l :: ls⟩
    else if n < l.unidades then
      ⟨[{ l with unidades := n,
                  coste := parteProporcional l.coste l.unidades n,
                  comisiones := parteProporcional l.comisiones l.unidades n }],
       { l with unidades := l.unidades - n,
                coste := l.coste - parteProporcional l.coste l.unidades n,
                comisiones := l.comisiones - parteProporcional l.comisiones l.unidades n } :: ls⟩
    else
      ⟨l :: (consumirFIFO ls (n - l.unidades)).consumidos,
       (consumirFIFO ls (n - l.unidades)).restantes⟩

/-- [LIRPF 37.2] No transmitir ninguna unidad no consume ningún lote. -/
theorem consumirFIFO_cero (lotes : List Lote) : consumirFIFO lotes 0 = ⟨[], lotes⟩ := by
  cases lotes with
  | nil => rfl
  | cons l ls => simp [consumirFIFO]

/-- [LIRPF 37.2] Cuando la transmisión no agota el lote más antiguo, se consume la parte pedida de ese
lote y el resto permanece con su fecha y su coste no consumido. -/
theorem consumirFIFO_parte (l : Lote) (ls : List Lote) (n : Nat) (hn : 0 < n)
    (hlt : n < l.unidades) :
    consumirFIFO (l :: ls) n =
      ⟨[{ l with unidades := n,
                  coste := parteProporcional l.coste l.unidades n,
                  comisiones := parteProporcional l.comisiones l.unidades n }],
       { l with unidades := l.unidades - n,
                coste := l.coste - parteProporcional l.coste l.unidades n,
                comisiones := l.comisiones - parteProporcional l.comisiones l.unidades n } :: ls⟩ := by
  simp [consumirFIFO, Nat.ne_of_gt hn, hlt]

/-- [LIRPF 37.2] Cuando la transmisión agota el lote más antiguo, se consume entero y se sigue con los
posteriores, que son los que el orden de antigüedad coloca después. -/
theorem consumirFIFO_agota (l : Lote) (ls : List Lote) (n : Nat) (hn : 0 < n)
    (hge : l.unidades ≤ n) :
    consumirFIFO (l :: ls) n =
      ⟨l :: (consumirFIFO ls (n - l.unidades)).consumidos,
       (consumirFIFO ls (n - l.unidades)).restantes⟩ := by
  simp [consumirFIFO, Nat.ne_of_gt hn, Nat.not_lt.mpr hge]

/-- [LIRPF 37.2] El consumo conserva las unidades: las que se consumen más las que permanecen son las
que había en la cartera. -/
theorem unidades_del_consumo (lotes : List Lote) (n : Nat) :
    (consumirFIFO lotes n).unidadesConsumidas + (consumirFIFO lotes n).unidadesRestantes
      = unidadesDe lotes := by
  induction lotes generalizing n with
  | nil => simp [Consumo.unidadesConsumidas, Consumo.unidadesRestantes, consumirFIFO]
  | cons l ls ih =>
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      rw [consumirFIFO_cero]
      simp [Consumo.unidadesConsumidas, Consumo.unidadesRestantes]
    · rcases Nat.lt_or_ge n l.unidades with hlt | hge
      · rw [consumirFIFO_parte l ls n hpos hlt]
        simp only [Consumo.unidadesConsumidas, Consumo.unidadesRestantes, unidadesDe_cons,
          unidadesDe_nil, Nat.add_zero]
        exact parte_y_resto n l.unidades (unidadesDe ls) (Nat.le_of_lt hlt)
      · rw [consumirFIFO_agota l ls n hpos hge]
        have hih := ih (n - l.unidades)
        simp only [Consumo.unidadesConsumidas, Consumo.unidadesRestantes] at hih
        simp only [Consumo.unidadesConsumidas, Consumo.unidadesRestantes, unidadesDe_cons]
        rw [Nat.add_assoc, hih]

/-- [LIRPF 37.2] [LIRPF 35.1] El consumo conserva los costes: el coste de lo consumido más el de lo que
permanece es el coste de la cartera. -/
theorem costes_del_consumo (lotes : List Lote) (n : Nat) :
    (consumirFIFO lotes n).costeDeAdquisicion + (consumirFIFO lotes n).costeRestante
      = costeDe lotes := by
  induction lotes generalizing n with
  | nil => simp [Consumo.costeDeAdquisicion, Consumo.costeRestante, consumirFIFO]
  | cons l ls ih =>
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      rw [consumirFIFO_cero]
      simp [Consumo.costeDeAdquisicion, Consumo.costeRestante]
    · rcases Nat.lt_or_ge n l.unidades with hlt | hge
      · rw [consumirFIFO_parte l ls n hpos hlt]
        have hc : parteProporcional l.coste l.unidades n ≤ l.coste :=
          parteProporcional_no_excede l.coste l.unidades n (Nat.le_of_lt hlt)
        have hi : parteProporcional l.comisiones l.unidades n ≤ l.comisiones :=
          parteProporcional_no_excede l.comisiones l.unidades n (Nat.le_of_lt hlt)
        simp only [Consumo.costeDeAdquisicion, Consumo.costeRestante, costeDe_cons, costeDe_nil,
          Lote.costeDeAdquisicion, Nat.add_zero]
        exact costes_parte_y_resto (parteProporcional l.coste l.unidades n) l.coste
          (parteProporcional l.comisiones l.unidades n) l.comisiones (costeDe ls) hc hi
      · rw [consumirFIFO_agota l ls n hpos hge]
        have hih := ih (n - l.unidades)
        simp only [Consumo.costeDeAdquisicion, Consumo.costeRestante] at hih
        simp only [Consumo.costeDeAdquisicion, Consumo.costeRestante, costeDe_cons,
          Lote.costeDeAdquisicion]
        rw [Nat.add_assoc, hih]

/-- [LIRPF 37.2] Quien transmite todas las unidades de su cartera se queda sin valores: el consumo no
deja lotes cuando ya no quedan unidades que consumir. -/
theorem cartera_vacia_al_consumir_todo (lotes : List Lote) (n : Nat) (h : unidadesDe lotes ≤ n)
    (hvacios : SinLotesVacios lotes) : (consumirFIFO lotes n).restantes = [] := by
  induction lotes generalizing n with
  | nil => rfl
  | cons l ls ih =>
    obtain ⟨hlu, hls⟩ := sinLotesVacios_cons l ls hvacios
    have h' : l.unidades + unidadesDe ls ≤ n := by simpa using h
    have hge : l.unidades ≤ n :=
      Nat.le_trans (Nat.le_add_right l.unidades (unidadesDe ls)) h'
    have hpos : 0 < n := Nat.lt_of_lt_of_le hlu hge
    rw [consumirFIFO_agota l ls n hpos hge]
    refine ih (n - l.unidades) ?_ hls
    exact Nat.le_sub_of_add_le (by simpa [Nat.add_comm] using h')

/-- [LIRPF 37.2] Lo que se transmite es lo que sale de la cartera: las unidades consumidas son
exactamente las transmitidas cuando la cartera las tiene. -/
theorem unidades_consumidas_son_las_transmitidas (lotes : List Lote) (n : Nat)
    (h : n ≤ unidadesDe lotes) : (consumirFIFO lotes n).unidadesConsumidas = n := by
  induction lotes generalizing n with
  | nil =>
    have h0 : n = 0 := by simpa using h
    subst h0
    simp [Consumo.unidadesConsumidas, consumirFIFO]
  | cons l ls ih =>
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      rw [consumirFIFO_cero]
      simp [Consumo.unidadesConsumidas]
    · rcases Nat.lt_or_ge n l.unidades with hlt | hge
      · rw [consumirFIFO_parte l ls n hpos hlt]
        simp [Consumo.unidadesConsumidas]
      · rw [consumirFIFO_agota l ls n hpos hge]
        have h' : n ≤ l.unidades + unidadesDe ls := by simpa using h
        have hresto : n - l.unidades ≤ unidadesDe ls := by omega
        have hih := ih (n - l.unidades) hresto
        simp only [Consumo.unidadesConsumidas] at hih
        simp only [Consumo.unidadesConsumidas, unidadesDe_cons]
        rw [hih, Nat.add_sub_cancel' hge]

/-- [LIRPF 37.2] El consumo nunca atribuye a la transmisión más unidades de las transmitidas, aunque la
cartera no las tenga. -/
theorem unidades_consumidas_no_exceden (lotes : List Lote) (n : Nat) :
    (consumirFIFO lotes n).unidadesConsumidas ≤ n := by
  induction lotes generalizing n with
  | nil => simp [Consumo.unidadesConsumidas, consumirFIFO]
  | cons l ls ih =>
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      rw [consumirFIFO_cero]
      simp [Consumo.unidadesConsumidas]
    · rcases Nat.lt_or_ge n l.unidades with hlt | hge
      · rw [consumirFIFO_parte l ls n hpos hlt]
        simp [Consumo.unidadesConsumidas]
      · rw [consumirFIFO_agota l ls n hpos hge]
        have hih := ih (n - l.unidades)
        simp only [Consumo.unidadesConsumidas] at hih
        simp only [Consumo.unidadesConsumidas, unidadesDe_cons]
        have h1 : l.unidades + (n - l.unidades) ≤ n :=
          Nat.le_of_eq (Nat.add_sub_cancel' hge)
        exact Nat.le_trans (Nat.add_le_add_left hih l.unidades) (Nat.le_of_eq (Nat.add_sub_cancel' hge))

/-- [LIRPF 37.2] Mientras el lote más antiguo tenga unidades suficientes, la transmisión no toca los
lotes posteriores: los valores que se consumen son de aquél. -/
theorem los_lotes_posteriores_no_se_tocan (l : Lote) (ls : List Lote) (n : Nat)
    (hn : 0 < n) (h : n < l.unidades) : (consumirFIFO (l :: ls) n).restantes.drop 1 = ls := by
  rw [consumirFIFO_parte l ls n hn h]
  simp

/-- [LIRPF 37.2] La parte no consumida del lote más antiguo conserva su fecha de adquisición: la
transmisión parcial no rejuvenece los valores que permanecen. -/
theorem la_parte_no_consumida_conserva_la_fecha (l : Lote) (ls : List Lote) (n : Nat)
    (hn : 0 < n) (h : n < l.unidades) :
    ((consumirFIFO (l :: ls) n).restantes.map Lote.fecha).drop 1 = ls.map Lote.fecha := by
  rw [consumirFIFO_parte l ls n hn h]
  simp

/-- [LIRPF 37.2] [LIRPF 35.1] Al transmitirse todas las unidades de la cartera, el coste consumido es la
suma de los costes de adquisición de todos los lotes: el orden de antigüedad reparte ese coste entre
unas transmisiones y otras, pero no lo altera. -/
theorem el_consumo_de_toda_la_cartera_es_la_suma_de_los_costes (lotes : List Lote)
    (hvacios : SinLotesVacios lotes) :
    (consumirFIFO lotes (unidadesDe lotes)).costeDeAdquisicion = costeDe lotes := by
  have hvac : (consumirFIFO lotes (unidadesDe lotes)).restantes = [] :=
    cartera_vacia_al_consumir_todo lotes (unidadesDe lotes) (Nat.le_refl _) hvacios
  have hcons := costes_del_consumo lotes (unidadesDe lotes)
  simp only [Consumo.costeRestante, hvac, costeDe_nil, Nat.add_zero] at hcons
  exact hcons

/-- [LIRPF 37.2] Primer lote de 1.000 valores a 10,00 € del 1 de marzo de 2010 (10.000 € de coste) y
segundo lote de 1.000 valores a 30,00 € del 15 de junio de 2015 (30.000 € de coste). -/
def carteraDeDosLotes : List Lote :=
  [lote 1000 (euros 10000) 0 ⟨2010, 3, 1⟩, lote 1000 (euros 30000) 0 ⟨2015, 6, 15⟩]

/-- [LIRPF 37.2] Transmitir 1.000 valores consume el lote de 2010 (10.000 €) y no el de 2015
(30.000 €): el orden de antigüedad decide el valor de adquisición. -/
example : (consumirFIFO carteraDeDosLotes 1000).costeDeAdquisicion = euros 10000 := by decide
example : (consumirFIFO carteraDeDosLotes 1500).costeDeAdquisicion = euros 25000 := by decide
example : (consumirFIFO carteraDeDosLotes 2500).costeDeAdquisicion = euros 40000 := by decide
example : (consumirFIFO carteraDeDosLotes 1500).unidadesRestantes = 500 := by decide
example : (consumirFIFO carteraDeDosLotes 2500).restantes = [] := by decide
example : (consumirFIFO carteraDeDosLotes 500).restantes.map Lote.fecha =
  [⟨2010, 3, 1⟩, ⟨2015, 6, 15⟩] := by decide
example : (consumirFIFO carteraDeDosLotes 1000).restantes.map Lote.fecha = [⟨2015, 6, 15⟩] :=
  by decide
/-- El consumo de toda la cartera cuesta lo mismo que la suma de los dos lotes. -/
example : (consumirFIFO carteraDeDosLotes 2000).costeDeAdquisicion = euros 40000 := by decide
/-- La mitad del lote antiguo conserva su fecha, y el lote de 2015 sigue detrás. -/
example : (consumirFIFO carteraDeDosLotes 500).consumidos.map Lote.fecha =
  [⟨2010, 3, 1⟩] := by decide

/-- [LIRPF 37.2] Cartera de dos lotes de la misma criptomoneda: 0,5 bitcoin a 30.000 € y 0,25 bitcoin a
40.000 €, sin comisiones. -/
def carteraDeBitcoins : List Lote :=
  [lote 50000000 (euros 30000) 0 ⟨2021, 1, 5⟩, lote 25000000 (euros 40000) 0 ⟨2021, 9, 20⟩]

example : (consumirFIFO carteraDeBitcoins 50000000).costeDeAdquisicion = euros 30000 := by decide
/-- Transmitir 0,6 bitcoin consume el lote antiguo entero (30.000 €) y 0,1 del siguiente (16.000 €). -/
example : (consumirFIFO carteraDeBitcoins 60000000).costeDeAdquisicion = euros 46000 := by decide
example : (consumirFIFO carteraDeBitcoins 60000000).unidadesRestantes = 15000000 := by decide

/-! ## Valor de transmisión y resultado de la venta (arts. 34.1 y 35) -/

/-- [LIRPF 35.2, párrafo 1] Valor de transmisión: el importe real de la enajenación menos los gastos y
tributos inherentes a la transmisión satisfechos por el transmitente. -/
def valorDeTransmision (importe comisiones : Centimos) : Centimos := importe - comisiones

/-- [LIRPF 34.1.a] Resultado de la transmisión: la diferencia entre el valor de transmisión y el coste
de adquisición de los valores que el orden de antigüedad atribuye a ella. -/
def resultadoDeLaTransmision (valorDeTransmision costeDeAdquisicion : Centimos) : Saldo :=
  (valorDeTransmision : Int) - (costeDeAdquisicion : Int)

/-- [LIRPF 35.2, párrafo 1] Cuanto mayores son las comisiones de la transmisión, menor es el valor de
transmisión. -/
theorem las_comisiones_minoran_el_valor_de_transmision (importe c1 c2 : Centimos) (h : c1 ≤ c2) :
    valorDeTransmision importe c2 ≤ valorDeTransmision importe c1 :=
  Nat.sub_le_sub_left h importe

/-- [LIRPF 34.1.a] Si el valor de transmisión iguala el coste de adquisición no hay ganancia ni pérdida
patrimonial. -/
theorem venta_al_coste_no_da_resultado (importe comisiones coste : Centimos)
    (h : valorDeTransmision importe comisiones = coste) :
    resultadoDeLaTransmision (valorDeTransmision importe comisiones) coste = 0 := by
  rw [h]
  simp [resultadoDeLaTransmision]

/-- [LIRPF 34.1.a] [LIRPF 35.1] [LIRPF 35.2] Las comisiones reducen el resultado euro a euro: la de la
adquisición encarece el coste y la de la transmisión rebaja el valor de transmisión. -/
theorem las_comisiones_reducen_el_resultado (l : Lote) (importe comisiones : Centimos)
    (h : comisiones ≤ importe) :
    resultadoDeLaTransmision (valorDeTransmision importe comisiones) l.costeDeAdquisicion
      = (importe : Int) - (comisiones : Int) - (l.costeDeAdquisicion : Int) := by
  unfold resultadoDeLaTransmision valorDeTransmision Lote.costeDeAdquisicion
  rw [Int.ofNat_sub h]

example : valorDeTransmision (euros 40000) (euros 150) = 3985000 := by decide
example : resultadoDeLaTransmision (euros 40000) (euros 30000) = eurosInt 10000 := by decide
example : resultadoDeLaTransmision (euros 28000) (euros 30000) = eurosInt (-2000) := by decide
example : resultadoDeLaTransmision (euros 39850) (euros 40000) = eurosInt (-150) := by decide
/-- Vender 1 bitcoin comprado por 30.000 € con 100 € de comisión, por 40.000 € con 150 € de comisión
deja 9.750 € de ganancia. -/
example : resultadoDeLaTransmision (valorDeTransmision (euros 40000) (euros 150))
  (lote 100000000 (euros 30000) (euros 100)).costeDeAdquisicion = 975000 := by decide

/-! ## Permuta cripto-cripto (art. 37.1.h) -/

/-- [LIRPF 37.1.h] Resultado de una permuta: se consume la cartera del valor entregado por el orden de
antigüedad, se valora la transmisión por el mayor de los dos valores de mercado y el lote recibido se
anota por el importe que resulte del criterio `loteRecibidoAlMayorDeLosDos`. -/
structure Permuta where
  /-- Consumo del valor entregado por el orden de antigüedad. -/
  consumo : Consumo
  /-- Valor de transmisión: el mayor de los dos valores de mercado. -/
  valorDeTransmision : Centimos
  /-- Lote del valor recibido. -/
  recibido : Lote
  deriving Repr, DecidableEq

/-- [LIRPF 37.1.h] Ganancia o pérdida de la permuta: el valor de transmisión menos el coste de
adquisición de lo entregado. -/
def Permuta.resultado (p : Permuta) : Saldo :=
  resultadoDeLaTransmision p.valorDeTransmision p.consumo.costeDeAdquisicion

/-- [LIRPF 37.1.h] [LIRPF 35.1.a] Importe por el que se anota el lote recibido en la permuta: el mayor de
los dos valores de mercado con la lectura adoptada y el valor de mercado del bien que se recibe con la
otra. -/
def costeDelLoteRecibido (c : Criterios) (mercadoEntregado mercadoRecibido : Centimos) : Centimos :=
  if c.loteRecibidoAlMayorDeLosDos then valorDeTransmisionPermuta mercadoEntregado mercadoRecibido
  else mercadoRecibido

/-- [LIRPF 37.1.h] Permuta de `unidades` de una criptomoneda por `unidadesRecibidas` de otra: el valor
de transmisión es el mayor de los dos valores de mercado y el lote recibido se anota por el importe del
criterio `loteRecibidoAlMayorDeLosDos`, con la fecha de la permuta como fecha de adquisición. -/
def permutarCripto (c : Criterios) (cartera : List Lote) (unidades : Unidades)
    (mercadoEntregado : Centimos) (unidadesRecibidas : Unidades) (mercadoRecibido : Centimos)
    (fecha : Fecha) : Permuta :=
  { consumo := consumirFIFO cartera unidades
    valorDeTransmision := valorDeTransmisionPermuta mercadoEntregado mercadoRecibido
    recibido := { unidades := unidadesRecibidas
                  coste := costeDelLoteRecibido c mercadoEntregado mercadoRecibido
                  comisiones := 0
                  fecha := fecha } }

/-- [LIRPF 37.1.h] El valor de mercado del bien entregado es el que se toma cuando es el mayor. -/
theorem la_permuta_toma_el_mayor_de_los_dos_valores (c : Criterios) (cartera : List Lote)
    (unidades : Unidades) (entregado : Centimos) (unidadesRecibidas : Unidades) (recibido : Centimos)
    (fecha : Fecha) (h : recibido ≤ entregado) :
    (permutarCripto c cartera unidades entregado unidadesRecibidas recibido fecha).valorDeTransmision
      = entregado := by
  simp only [permutarCripto]
  exact permuta_toma_el_valor_del_entregado entregado recibido h

/-- [LIRPF 37.1.h] Con la lectura adoptada, el lote recibido se anota por el mayor de los dos valores de
mercado y no por el valor de lo que se recibe: el art. 37.1.h) valora así la transmisión y anotar el
lote por otro importe fabricaría una pérdida latente que el mercado no reconoce. -/
theorem el_lote_recibido_se_anota_al_mayor_de_los_dos (c : Criterios) (cartera : List Lote)
    (unidades : Unidades) (entregado : Centimos) (unidadesRecibidas : Unidades) (recibido : Centimos)
    (fecha : Fecha) (h : c.loteRecibidoAlMayorDeLosDos = true) :
    ((permutarCripto c cartera unidades entregado unidadesRecibidas recibido fecha).recibido).costeDeAdquisicion
      = valorDeTransmisionPermuta entregado recibido := by
  simp [permutarCripto, costeDelLoteRecibido, h, Lote.costeDeAdquisicion]

/-- [LIRPF 37.1.h] [LIRPF 35.1.a] Con la lectura alternativa, el lote recibido se anota por el valor de
mercado del bien que se recibe, que es el importe real de su adquisición. -/
theorem el_lote_recibido_se_anota_al_valor_de_lo_recibido (c : Criterios) (cartera : List Lote)
    (unidades : Unidades) (entregado : Centimos) (unidadesRecibidas : Unidades) (recibido : Centimos)
    (fecha : Fecha) (h : c.loteRecibidoAlMayorDeLosDos = false) :
    ((permutarCripto c cartera unidades entregado unidadesRecibidas recibido fecha).recibido).costeDeAdquisicion
      = recibido := by
  simp [permutarCripto, costeDelLoteRecibido, h, Lote.costeDeAdquisicion]

/-- [LIRPF 37.1.h] La permuta no permite diferir: si el bien entregado vale más que el precio pagado
por él, la ganancia se computa aunque lo recibido valga menos. -/
theorem la_permuta_no_difiere_la_ganancia (c : Criterios) (cartera : List Lote) (unidades : Unidades)
    (entregado : Centimos) (unidadesRecibidas : Unidades) (recibido : Centimos) (fecha : Fecha)
    (h : recibido ≤ entregado)
    (hcosteMenor : (consumirFIFO cartera unidades).costeDeAdquisicion < entregado) :
    0 < (permutarCripto c cartera unidades entregado unidadesRecibidas recibido fecha).resultado := by
  have hvalor := la_permuta_toma_el_mayor_de_los_dos_valores c cartera unidades entregado
    unidadesRecibidas recibido fecha h
  have hlt : ((consumirFIFO cartera unidades).costeDeAdquisicion : Int) < (entregado : Int) :=
    Int.ofNat_lt.mpr hcosteMenor
  unfold Permuta.resultado
  rw [hvalor]
  exact Int.sub_pos_of_lt hlt

example : (permutarCripto {} carteraDeBitcoins 50000000 (euros 40000) 100000000 (euros 39000)
  ⟨2022, 2, 1⟩).valorDeTransmision = euros 40000 := by decide
example : (permutarCripto {} carteraDeBitcoins 50000000 (euros 40000) 100000000 (euros 39000)
  ⟨2022, 2, 1⟩).resultado = eurosInt 10000 := by decide
/-- Con la lectura adoptada el ether entra por 40.000 € y no se fabrica una pérdida de 1.000 €. -/
example : (permutarCripto {} carteraDeBitcoins 50000000 (euros 40000) 100000000 (euros 39000)
  ⟨2022, 2, 1⟩).recibido.costeDeAdquisicion = euros 40000 := by decide
/-- Con la lectura alternativa el ether entra por su valor de mercado, 39.000 €. -/
example : (permutarCripto { loteRecibidoAlMayorDeLosDos := false } carteraDeBitcoins 50000000
  (euros 40000) 100000000 (euros 39000) ⟨2022, 2, 1⟩).recibido.costeDeAdquisicion =
  euros 39000 := by decide
example : (permutarCripto {} carteraDeBitcoins 50000000 (euros 40000) 100000000 (euros 39000)
  ⟨2022, 2, 1⟩).recibido.unidades = 100000000 := by decide
/-- Permutar 0,5 bitcoin por 1 ether cuando el ether vale más toma el valor del ether. -/
example : (permutarCripto {} carteraDeBitcoins 50000000 (euros 30000) 100000000 (euros 45000)
  ⟨2022, 2, 1⟩).resultado = eurosInt 15000 := by decide

/-! ## Traspaso entre instituciones de inversión colectiva (arts. 37.1.c y 94) -/

/-- [LIRPF 94.1.a] Clase de institución de inversión colectiva de la que proceden las participaciones
reembolsadas: fondo de inversión (número 1.º) o sociedad de inversión cuyas acciones se transmiten
(número 2.º). -/
inductive ClaseIIC where
  /-- Reembolso de participaciones de una institución de inversión colectiva que tiene la consideración
  de fondo de inversión ([LIRPF 94.1.a], número 1.º). -/
  | fondoDeInversion
  /-- Transmisión de acciones de una institución de inversión colectiva con forma societaria
  ([LIRPF 94.1.a], número 2.º). -/
  | sociedadDeInversion
  deriving Repr, DecidableEq

/-- [LIRPF 94.1.a] [LIRPF 94.2.a] [LIRPF 37.1.c] Datos del traspaso relevantes para el diferimiento. -/
structure DatosIIC where
  /-- Clase de institución de la que proceden las participaciones reembolsadas. -/
  clase : ClaseIIC := .fondoDeInversion
  /-- Número de socios de la institución de la que se transmiten las acciones. -/
  numeroDeSocios : Nat := 0
  /-- Participación del contribuyente en el capital en los doce meses anteriores a la transmisión, en
  puntos básicos (`5 % = 500`). -/
  participacionPreviaPB : PuntosBasicos := 0
  /-- ¿Se puso a disposición del contribuyente, por cualquier medio, el importe del reembolso o de la
  transmisión? -/
  puestoADisposicion : Bool := false
  /-- ¿Se trata de participaciones de un fondo de inversión cotizado o de acciones de una sociedad del
  mismo tipo? -/
  cotizada : Bool := false
  /-- ¿Comunicó el contribuyente documentalmente, en el momento de ordenar la operación, que no ha
  participado en más del 5 por ciento del capital? Es la forma de acogerse al régimen cuando la
  institución tiene forma societaria ([RIRPF 52.2]). -/
  comunicacionDelPorcentaje : Bool := false
  /-- ¿Está la institución regulada por la Ley 35/2003? Si es `false`, está constituida y domiciliada en
  otro Estado miembro y el art. 94.2.a) añade requisitos ([LIRPF 94.2.a]). -/
  reguladaPorLaLey352003 : Bool := true
  /-- ¿Está la institución regulada por la Directiva 2009/65/CE, constituida y domiciliada en un Estado
  miembro e inscrita en el registro especial de la Comisión Nacional del Mercado de Valores a efectos de
  su comercialización en España? ([LIRPF 94.2.a]). -/
  armonizadaEInscritaEnLaCNMV : Bool := false
  /-- ¿Se realizan la adquisición, suscripción, transmisión y reembolso a través de entidades
  comercializadoras inscritas en la Comisión Nacional del Mercado de Valores?
  ([LIRPF 94.2.a], número 1.º). -/
  aTravesDeComercializadoraInscrita : Bool := false
  /-- ¿Tiene la operación por objeto participaciones o acciones análogas a los fondos de inversión
  cotizados o sociedades del mismo tipo, cualquiera que sea el mercado en que coticen y el índice que
  reproduzcan? ([LIRPF 94.2.a], número 3.º). -/
  analogaAFondoCotizado : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 94.2.a] Requisitos que el apartado 2 añade cuando la institución no está regulada por la Ley
35/2003: armonización e inscripción en el registro especial de la CNMV, realización de la operación a
través de entidad comercializadora inscrita y objeto no análogo a los fondos de inversión cotizados. Para
las instituciones reguladas por la Ley 35/2003 no se añade ninguno. -/
def DatosIIC.cumpleElApartado2 (d : DatosIIC) : Bool :=
  d.reguladaPorLaLey352003 ||
    (d.armonizadaEInscritaEnLaCNMV && d.aTravesDeComercializadoraInscrita &&
      !d.analogaAFondoCotizado)

/-- [LIRPF 94.1.a] [LIRPF 94.2.a] [RIRPF 52.2] El traspaso difiere cuando el importe se destina a la
adquisición o suscripción de otras participaciones y no se pone a disposición del contribuyente: en los
reembolsos de participaciones de fondos de inversión (número 1.º) siempre que no sean cotizados, y en las
transmisiones de acciones de instituciones con forma societaria (número 2.º) cuando la institución tenga
más de 500 socios, el contribuyente no haya participado en más del 5 por ciento de su capital en los doce
meses anteriores y lo comunique documentalmente al ordenar la operación. Si la institución no está
regulada por la Ley 35/2003 hay que cumplir además el art. 94.2. -/
def DatosIIC.difiereElTraspaso (d : DatosIIC) : Bool :=
  d.cumpleElApartado2 && !d.puestoADisposicion && !d.cotizada &&
    (match d.clase with
     | .fondoDeInversion => true
     | .sociedadDeInversion =>
       decide (500 < d.numeroDeSocios) && decide (d.participacionPreviaPB ≤ 500) &&
         d.comunicacionDelPorcentaje)

/-- [LIRPF 94.1.a] Proposición del diferimiento del traspaso. -/
def DatosIIC.puedeDiferir (d : DatosIIC) : Prop := d.difiereElTraspaso = true

instance (d : DatosIIC) : Decidable d.puedeDiferir :=
  inferInstanceAs (Decidable (d.difiereElTraspaso = true))

/-- [LIRPF 37.1.c] Valor de transmisión de las participaciones o acciones de una institución de inversión
colectiva: el valor liquidativo aplicable en la fecha de la transmisión o del reembolso y, en los
supuestos distintos del reembolso de participaciones, el mayor entre ese valor liquidativo, el precio
efectivamente pactado y el valor de cotización en mercados secundarios oficiales de valores. -/
def valorDeTransmisionDeIIC (clase : ClaseIIC) (valorLiquidativo precioPactado cotizacion : Centimos) :
    Centimos :=
  match clase with
  | .fondoDeInversion => valorLiquidativo
  | .sociedadDeInversion =>
    maxCentimos valorLiquidativo (maxCentimos precioPactado cotizacion)

/-- [LIRPF 94.1.a] Coloca un lote en una cartera ordenada de la más antigua a la más reciente, antes del
primer lote posterior a él, para que el traspaso no altere el orden de antigüedad. -/
def insertarPorFecha (a : Lote) : List Lote → List Lote
  | [] => [a]
  | b :: bs =>
    if ordenDeFecha a.fecha < ordenDeFecha b.fecha then a :: b :: bs
    else b :: insertarPorFecha a bs

/-- [LIRPF 94.1.a] Coloca una cartera de participaciones suscritas en otra, conservando el orden de
antigüedad de todas ellas. -/
def insertarCartera : List Lote → List Lote → List Lote
  | [], b => b
  | a :: as, b => insertarCartera as (insertarPorFecha a b)

/-- [LIRPF 94.1.a] Colocar un lote en una cartera conserva las unidades. -/
theorem insertarPorFecha_conserva_las_unidades (a : Lote) (b : List Lote) :
    unidadesDe (insertarPorFecha a b) = a.unidades + unidadesDe b := by
  induction b with
  | nil => simp [insertarPorFecha]
  | cons x xs ih =>
    simp only [insertarPorFecha]
    split
    · simp
    · simp only [unidadesDe_cons] at ih ⊢
      rw [ih]
      simp only [Nat.add_left_comm]

/-- [LIRPF 94.1.a] [LIRPF 35.1] Colocar un lote en una cartera conserva el coste de adquisición. -/
theorem insertarPorFecha_conserva_el_coste (a : Lote) (b : List Lote) :
    costeDe (insertarPorFecha a b) = a.costeDeAdquisicion + costeDe b := by
  induction b with
  | nil => simp [insertarPorFecha]
  | cons x xs ih =>
    simp only [insertarPorFecha]
    split
    · simp only [costeDe_cons, Lote.costeDeAdquisicion, Nat.add_left_comm, Nat.add_assoc]
    · simp only [costeDe_cons, Lote.costeDeAdquisicion] at ih ⊢
      rw [ih]
      simp only [Nat.add_left_comm]

/-- [LIRPF 94.1.a] Colocar una cartera en otra conserva las unidades. -/
theorem insertarCartera_conserva_las_unidades (as b : List Lote) :
    unidadesDe (insertarCartera as b) = (as.map Lote.unidades).sum + unidadesDe b := by
  induction as generalizing b with
  | nil => simp [insertarCartera]
  | cons a as ih =>
    simp only [insertarCartera, List.map_cons, List.sum_cons]
    rw [ih (insertarPorFecha a b), insertarPorFecha_conserva_las_unidades]
    simp only [unidadesDe, Nat.add_left_comm, Nat.add_assoc]

/-- [LIRPF 94.1.a] [LIRPF 35.1] Colocar una cartera en otra conserva el coste de adquisición de las
participaciones: el traspaso no las valora a precio de mercado. -/
theorem insertarCartera_conserva_el_coste (as b : List Lote) :
    costeDe (insertarCartera as b) = (as.map Lote.costeDeAdquisicion).sum + costeDe b := by
  induction as generalizing b with
  | nil => simp [insertarCartera]
  | cons a as ih =>
    simp only [insertarCartera, List.map_cons, List.sum_cons]
    rw [ih (insertarPorFecha a b), insertarPorFecha_conserva_el_coste]
    simp only [costeDe, Nat.add_left_comm, Nat.add_assoc]

/-- [LIRPF 94.1.a] Resultado de un traspaso entre instituciones de inversión colectiva: las
participaciones que quedan en el fondo de origen, las que pasan al de destino y la ganancia o pérdida
que se computa, que es cero cuando el régimen de diferimiento se aplica. -/
structure Traspaso where
  /-- Participaciones que permanecen en el fondo de origen. -/
  origen : List Lote
  /-- Participaciones del fondo de destino, con su fecha de adquisición. -/
  destino : List Lote
  /-- Ganancia o pérdida computada en el período. -/
  resultado : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 94.1.a] [LIRPF 37.1.c] Traspaso de `unidades` del fondo de origen al de destino, valorado por
el valor de transmisión del art. 37.1.c) —el valor liquidativo y, fuera del reembolso de participaciones,
el mayor entre éste, el precio pactado y la cotización—. Si el régimen de diferimiento se aplica, no se
computa ganancia ni pérdida y las participaciones suscritas conservan el valor y la fecha de adquisición
de las reembolsadas; si no se aplica, el reembolso es una transmisión que se computa con su valor de
mercado y las participaciones nuevas se anotan por ese valor. -/
def traspasar (origen destino : List Lote) (unidades : Unidades) (datos : DatosIIC)
    (valorLiquidativo precioPactado cotizacion : Centimos) (fecha : Fecha) : Traspaso :=
  if datos.difiereElTraspaso = true then
    { origen := (consumirFIFO origen unidades).restantes
      destino := insertarCartera (consumirFIFO origen unidades).consumidos destino
      resultado := 0 }
  else
    { origen := (consumirFIFO origen unidades).restantes
      destino := insertarCartera
        [{ unidades := unidades
           coste := valorDeTransmisionDeIIC datos.clase valorLiquidativo precioPactado cotizacion
           comisiones := 0
           fecha := fecha }] destino
      resultado := resultadoDeLaTransmision
        (valorDeTransmisionDeIIC datos.clase valorLiquidativo precioPactado cotizacion)
        (consumirFIFO origen unidades).costeDeAdquisicion }

/-- [LIRPF 94.1.a] El traspaso que cumple los requisitos del art. 94 no computa ganancia ni pérdida
patrimonial en el período impositivo. -/
theorem el_traspaso_que_difiere_no_computa_resultado (origen destino : List Lote)
    (unidades : Unidades) (datos : DatosIIC) (valorLiquidativo precioPactado cotizacion : Centimos)
    (fecha : Fecha) (h : datos.difiereElTraspaso = true) :
    (traspasar origen destino unidades datos valorLiquidativo precioPactado cotizacion fecha).resultado
      = 0 := by
  simp [traspasar, h]

/-- [LIRPF 94.1.a] [LIRPF 37.1.c] El traspaso que no cumple los requisitos se computa como una transmisión:
la ganancia es el valor de transmisión del art. 37.1.c) menos el coste de adquisición de lo reembolsado. -/
theorem el_traspaso_que_no_difiere_se_computa (origen destino : List Lote) (unidades : Unidades)
    (datos : DatosIIC) (valorLiquidativo precioPactado cotizacion : Centimos) (fecha : Fecha)
    (h : datos.difiereElTraspaso = false) :
    (traspasar origen destino unidades datos valorLiquidativo precioPactado cotizacion fecha).resultado =
      resultadoDeLaTransmision
        (valorDeTransmisionDeIIC datos.clase valorLiquidativo precioPactado cotizacion)
        (consumirFIFO origen unidades).costeDeAdquisicion := by
  simp [traspasar, h]

/-- [LIRPF 94.1.a] [LIRPF 35.1] El traspaso que difiere conserva el coste de adquisición de las
participaciones reembolsadas: la cartera de destino no se valora por el importe del reembolso. -/
theorem el_traspaso_conserva_el_coste_historico (origen destino : List Lote) (unidades : Unidades)
    (datos : DatosIIC) (valorLiquidativo precioPactado cotizacion : Centimos) (fecha : Fecha)
    (h : datos.difiereElTraspaso = true) :
    costeDe (traspasar origen destino unidades datos valorLiquidativo precioPactado cotizacion fecha).destino =
      costeDe destino + (consumirFIFO origen unidades).costeDeAdquisicion := by
  simp only [traspasar]
  split
  · rw [insertarCartera_conserva_el_coste]
    simp only [Consumo.costeDeAdquisicion, costeDe, Nat.add_comm]
  · rename_i hno
    exact absurd h hno

/-- [LIRPF 94.1.a] El traspaso que difiere no pierde unidades: las del fondo de destino son las que ya
tenía más las reembolsadas. -/
theorem el_traspaso_conserva_las_unidades (origen destino : List Lote) (unidades : Unidades)
    (datos : DatosIIC) (valorLiquidativo precioPactado cotizacion : Centimos) (fecha : Fecha)
    (h : datos.difiereElTraspaso = true) :
    unidadesDe (traspasar origen destino unidades datos valorLiquidativo precioPactado cotizacion fecha).destino =
      unidadesDe destino + (consumirFIFO origen unidades).unidadesConsumidas := by
  simp only [traspasar]
  split
  · rw [insertarCartera_conserva_las_unidades]
    simp only [Consumo.unidadesConsumidas, unidadesDe, Nat.add_comm]
  · rename_i hno
    exact absurd h hno

/-- [LIRPF 94.1.a] Si el traspaso no agota el lote más antiguo, las participaciones suscritas en el fondo
de destino conservan su fecha de adquisición: la antigüedad no se reinicia con la fecha del traspaso. -/
theorem el_traspaso_no_reinicia_la_antiguedad (l : Lote) (unidades : Unidades) (datos : DatosIIC)
    (valorLiquidativo precioPactado cotizacion : Centimos) (fechaDelTraspaso : Fecha)
    (h : datos.difiereElTraspaso = true) (hn : 0 < unidades) (hu : unidades < l.unidades) :
    (traspasar [l] [] unidades datos valorLiquidativo precioPactado cotizacion
      fechaDelTraspaso).destino.map Lote.fecha = [l.fecha] := by
  simp only [traspasar]
  split
  · rw [consumirFIFO_parte l [] unidades hn hu]
    simp [insertarCartera, insertarPorFecha]
  · rename_i hno
    exact absurd h hno

example : DatosIIC.difiereElTraspaso {} = true := by decide
example : DatosIIC.difiereElTraspaso { puestoADisposicion := true } = false := by decide
example : DatosIIC.difiereElTraspaso { cotizada := true } = false := by decide
example : DatosIIC.difiereElTraspaso
  { clase := .sociedadDeInversion, numeroDeSocios := 800, participacionPreviaPB := 300
    comunicacionDelPorcentaje := true } = true := by decide
example : DatosIIC.difiereElTraspaso { clase := .sociedadDeInversion, numeroDeSocios := 400 } =
  false := by decide
example : DatosIIC.difiereElTraspaso
  { clase := .sociedadDeInversion, numeroDeSocios := 800, participacionPreviaPB := 600
    comunicacionDelPorcentaje := true } = false := by decide
/-- [RIRPF 52.2] La SICAV con más de 500 socios en la que el contribuyente no llegó al 5 % no difiere si
no comunica documentalmente ese extremo al ordenar la operación. -/
example : DatosIIC.difiereElTraspaso
  { clase := .sociedadDeInversion, numeroDeSocios := 800, participacionPreviaPB := 300 } = false :=
  by decide
/-- [LIRPF 94.2.a] El traspaso a un fondo luxemburgués armonizado, inscrito en la CNMV y comercializado
por entidad inscrita difiere igual que el de un fondo español. -/
example : DatosIIC.difiereElTraspaso
  { reguladaPorLaLey352003 := false, armonizadaEInscritaEnLaCNMV := true
    aTravesDeComercializadoraInscrita := true } = true := by decide
/-- [LIRPF 94.2.a] Sin inscripción en el registro especial de la CNMV, el traspaso a ese mismo fondo no
difiere: el apartado 2 no se cumple. -/
example : DatosIIC.difiereElTraspaso
  { reguladaPorLaLey352003 := false, aTravesDeComercializadoraInscrita := true } = false := by decide

/-- [LIRPF 94.1.a] Fondo de origen con una participación adquirida en 2010 por 10.000 €. -/
def fondoDeOrigen : List Lote := [lote 1000000 (euros 10000) 0 ⟨2010, 5, 3⟩]

/-- [LIRPF 94.1.a] El traspaso de todas las participaciones a otro fondo no computa resultado y deja las
participaciones en el fondo de destino con su coste y su fecha de 2010. -/
example : (traspasar fondoDeOrigen [] 1000000 {} (euros 25000) 0 0 ⟨2024, 4, 1⟩).resultado =
  0 := by decide
example : (traspasar fondoDeOrigen [] 1000000 {} (euros 25000) 0 0 ⟨2024, 4, 1⟩).origen = [] :=
  by decide
example : (traspasar fondoDeOrigen [] 1000000 {} (euros 25000) 0 0 ⟨2024, 4, 1⟩).destino =
  [lote 1000000 (euros 10000) 0 ⟨2010, 5, 3⟩] := by decide
/-- El mismo reembolso sin reinvertir en otro fondo se computa: 15.000 € de ganancia. -/
example : (traspasar fondoDeOrigen [] 1000000 { puestoADisposicion := true } (euros 25000) 0 0
  ⟨2024, 4, 1⟩).resultado = eurosInt 15000 := by decide
example : (traspasar fondoDeOrigen [] 1000000 { puestoADisposicion := true } (euros 25000) 0 0
  ⟨2024, 4, 1⟩).destino = [lote 1000000 (euros 25000) 0 ⟨2024, 4, 1⟩] := by decide
/-- [LIRPF 37.1.c] Fuera del reembolso de participaciones, el valor de transmisión no baja del mayor entre
el precio pactado y la cotización: con un valor liquidativo de 25.000 € y un precio pactado de 30.000 € se
computa por 30.000 €. -/
example : valorDeTransmisionDeIIC .sociedadDeInversion (euros 25000) (euros 30000) 0 =
  euros 30000 := by decide
/-- [LIRPF 37.1.c] En el reembolso de participaciones de un fondo el valor es el liquidativo, sin suelo. -/
example : valorDeTransmisionDeIIC .fondoDeInversion (euros 25000) (euros 30000) 0 =
  euros 25000 := by decide

/-! ## Regla antiaplicación de las pérdidas (art. 33.5) -/

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] Clase del activo transmitido a efectos de la regla
antiaplicación: los valores o participaciones se rigen por la letra f) si están admitidos a negociación en
los mercados secundarios oficiales de valores definidos en la Directiva 2004/39/CE y por la letra g) si no
lo están; los elementos patrimoniales que no son valores ni participaciones —los criptoactivos— por la
letra e). -/
inductive ClaseActivo where
  /-- Valor o participación admitido a negociación en alguno de los mercados secundarios oficiales de
  valores definidos en la Directiva 2004/39/CE ([LIRPF 33.5.f]). -/
  | valorCotizado
  /-- Valor o participación no admitido a negociación en esos mercados ([LIRPF 33.5.g]). -/
  | valorNoCotizado
  /-- Elemento patrimonial que no es valor ni participación, como una criptomoneda ([LIRPF 33.5.e]). -/
  | elementoPatrimonial
  deriving Repr, DecidableEq

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] Plazo de la regla antiaplicación, en meses: dos para los
valores admitidos a negociación, un año para los no admitidos y un año para los elementos patrimoniales de
la letra e). -/
def plazoDeLaRegla : ClaseActivo → Nat
  | .valorCotizado => plazoAntiaplicacionMeses .cotizado
  | .valorNoCotizado => plazoAntiaplicacionMeses .noCotizado
  | .elementoPatrimonial => mesesPorAnio

example : plazoDeLaRegla .valorCotizado = 2 := by decide
example : plazoDeLaRegla .valorNoCotizado = 12 := by decide
example : plazoDeLaRegla .elementoPatrimonial = 12 := by decide

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] ¿Se readquirió el activo homogéneo dentro del plazo de la
regla antiaplicación? Las letras f) y g) alcanzan a la readquisición anterior y a la posterior; la letra e)
solo a la posterior. Con `criptoSeRigePorLaLetraE := false` los elementos patrimoniales se tratan como
valores no admitidos a negociación, que es la lectura alternativa. -/
def recompraEnElPlazo (c : Criterios) (activo : ClaseActivo) (fecha : Fecha)
    (recompras : List Fecha) : Bool :=
  recompras.any fun f =>
    match activo with
    | .elementoPatrimonial =>
      if c.criptoSeRigePorLaLetraE then
        decide (dentroDeMesesSiguientes fecha f (plazoDeLaRegla .elementoPatrimonial))
      else
        decide (dentroDeMesesEnAmbosSentidos fecha f (plazoDeLaRegla .elementoPatrimonial))
    | .valorCotizado => decide (dentroDeMesesEnAmbosSentidos fecha f (plazoDeLaRegla activo))
    | .valorNoCotizado => decide (dentroDeMesesEnAmbosSentidos fecha f (plazoDeLaRegla activo))

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] La regla antiaplicación opera cuando la transmisión arroja
una pérdida y hay readquisición del activo homogéneo dentro del plazo. -/
def hayAntiaplicacion (c : Criterios) (activo : ClaseActivo) (fecha : Fecha) (resultado : Saldo)
    (recompras : List Fecha) : Prop :=
  resultado < 0 ∧ recompraEnElPlazo c activo fecha recompras = true

instance (c : Criterios) (activo : ClaseActivo) (fecha : Fecha) (resultado : Saldo)
    (recompras : List Fecha) : Decidable (hayAntiaplicacion c activo fecha resultado recompras) := by
  unfold hayAntiaplicacion
  infer_instance

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] Sin readquisición del activo homogéneo en el plazo la
regla no alcanza: la pérdida se computa. -/
theorem sin_recompra_no_hay_antiaplicacion (c : Criterios) (activo : ClaseActivo) (fecha : Fecha)
    (resultado : Saldo) : ¬ hayAntiaplicacion c activo fecha resultado [] := by
  simp [hayAntiaplicacion, recompraEnElPlazo]

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] La regla antiaplicación solo alcanza a las pérdidas: una
ganancia se computa aunque se readquieran activos homogéneos en el plazo. -/
theorem la_regla_solo_alcanza_a_las_perdidas (c : Criterios) (activo : ClaseActivo) (fecha : Fecha)
    (recompras : List Fecha) (importe : Centimos) (h : 0 ≤ (importe : Saldo)) :
    ¬ hayAntiaplicacion c activo fecha (importe : Saldo) recompras := by
  unfold hayAntiaplicacion
  rintro ⟨hperdida, _⟩
  exact absurd h (Int.not_le.mpr hperdida)

/-- [LIRPF 33.5.f] Basta una readquisición de un valor admitido a negociación dentro de los dos meses para
que la regla alcance a la pérdida, sea anterior o posterior a la transmisión. -/
theorem la_recompra_en_la_ventana_activa_la_regla (c : Criterios) (fecha recompra : Fecha)
    (h : dentroDeMesesEnAmbosSentidos fecha recompra (plazoAntiaplicacionMeses .cotizado)) :
    hayAntiaplicacion c .valorCotizado fecha (-1) [recompra] := by
  refine ⟨by decide, ?_⟩
  simp [recompraEnElPlazo, plazoDeLaRegla, h]

/-- [LIRPF 33.5.e] La readquisición posterior dentro del año siguiente activa la letra e) de los elementos
patrimoniales. -/
theorem la_recompra_posterior_activa_la_letra_e (c : Criterios) (fecha recompra : Fecha)
    (hc : c.criptoSeRigePorLaLetraE = true)
    (h : dentroDeMesesSiguientes fecha recompra mesesPorAnio) :
    hayAntiaplicacion c .elementoPatrimonial fecha (-1) [recompra] := by
  refine ⟨by decide, ?_⟩
  simp [recompraEnElPlazo, plazoDeLaRegla, hc, h]

/-- [LIRPF 33.5.f] Con valores admitidos a negociación, la recompra a los dos meses activa la regla y a los
tres meses no. -/
theorem dos_meses_para_los_valores_admitidos :
    hayAntiaplicacion {} .valorCotizado ⟨2020, 1, 10⟩ (-500000) [⟨2020, 3, 10⟩] ∧
      ¬ hayAntiaplicacion {} .valorCotizado ⟨2020, 1, 10⟩ (-500000) [⟨2020, 3, 11⟩] := by decide

/-- [LIRPF 33.5.g] Con valores no admitidos a negociación el plazo es de un año, y la recompra anterior
cuenta igual que la posterior. -/
theorem un_anio_para_los_valores_no_admitidos :
    hayAntiaplicacion {} .valorNoCotizado ⟨2020, 1, 10⟩ (-500000) [⟨2019, 1, 10⟩] ∧
      ¬ hayAntiaplicacion {} .valorNoCotizado ⟨2020, 1, 10⟩ (-500000) [⟨2019, 1, 9⟩] := by decide

/-- [LIRPF 33.5.e] Para un criptoactivo el plazo es de un año y solo mira hacia delante: la recompra a los
once meses activa la regla y la de los trece no. -/
theorem un_anio_posterior_para_los_criptoactivos :
    hayAntiaplicacion {} .elementoPatrimonial ⟨2020, 1, 10⟩ (-500000) [⟨2020, 12, 10⟩] ∧
      ¬ hayAntiaplicacion {} .elementoPatrimonial ⟨2020, 1, 10⟩ (-500000) [⟨2021, 1, 11⟩] := by decide

/-- [LIRPF 33.5.e] La ventana de la letra e) no mira la readquisición anterior: recomprar tres meses antes
de vender con pérdida no activa la regla de los elementos patrimoniales, mientras que sí activa la de los
valores no admitidos a negociación de la letra g). -/
theorem la_letra_e_ignora_la_recompra_anterior :
    ¬ hayAntiaplicacion {} .elementoPatrimonial ⟨2020, 3, 1⟩ (-200000) [⟨2019, 12, 1⟩] ∧
      hayAntiaplicacion {} .valorNoCotizado ⟨2020, 3, 1⟩ (-200000) [⟨2019, 12, 1⟩] := by decide

/-- [LIRPF 33.5.e] Con la lectura alternativa, el elemento patrimonial se rige por la letra g) y la
readquisición anterior sí cuenta. -/
theorem la_lectura_alternativa_simetriza_la_ventana :
    hayAntiaplicacion { criptoSeRigePorLaLetraE := false } .elementoPatrimonial ⟨2020, 3, 1⟩
      (-200000) [⟨2019, 12, 1⟩] := by decide

/-- [LIRPF 33.5.e] La pérdida diferida por la letra e) se integra íntegra cuando se produce la posterior
transmisión del elemento patrimonial: la regla no prorratea por unidades. -/
def integracionDeLaLetraE (diferida : Centimos) (hayTransmision : Bool) : Centimos :=
  if hayTransmision then diferida else 0

example : integracionDeLaLetraE 200000 true = 200000 := by decide
example : integracionDeLaLetraE 200000 false = 0 := by decide

/-- [LIRPF 33.5, párrafo final] Pérdida diferida que se integra al transmitirse `transmitidas` de las
`retenidas` unidades que permanecían en el patrimonio: la parte proporcional de la pérdida. -/
def perdidaQueSeIntegra (diferida retenidas transmitidas : Unidades) : Centimos :=
  if retenidas = 0 then diferida else diferida * transmitidas / retenidas

/-- [LIRPF 33.5, párrafo final] Al transmitirse todas las unidades que permanecían se integra la totalidad
de la pérdida diferida. -/
theorem al_transmitir_todo_se_integra_toda_la_perdida (diferida : Centimos) (retenidas : Unidades)
    (h : 0 < retenidas) : perdidaQueSeIntegra diferida retenidas retenidas = diferida := by
  have hne : retenidas ≠ 0 := Nat.ne_of_gt h
  simp only [perdidaQueSeIntegra, hne]
  exact Nat.mul_div_left diferida h

/-- [LIRPF 33.5, párrafo final] La pérdida que se integra nunca supera la diferida. -/
theorem la_perdida_que_se_integra_no_excede (diferida retenidas transmitidas : Unidades)
    (h : transmitidas ≤ retenidas) :
    perdidaQueSeIntegra diferida retenidas transmitidas ≤ diferida := by
  unfold perdidaQueSeIntegra
  split
  · exact Nat.le_refl _
  · rename_i hretenidas
    have hpos : 0 < retenidas := Nat.pos_of_ne_zero hretenidas
    calc diferida * transmitidas / retenidas ≤ diferida * retenidas / retenidas :=
          Nat.div_le_div_right (Nat.mul_le_mul_left diferida h)
      _ = diferida := Nat.mul_div_left diferida hpos

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] Pérdida diferida que se integra con una transmisión según
la letra que rija el activo: íntegra en la letra e) en cuanto hay transmisión posterior, y prorrateada por
unidades en las letras f) y g). -/
def perdidaQueSeIntegraCon (c : Criterios) (activo : ClaseActivo) (diferida retenidas
    transmitidas : Unidades) : Centimos :=
  match activo with
  | .elementoPatrimonial =>
    if c.criptoSeRigePorLaLetraE then
      integracionDeLaLetraE diferida (decide (0 < transmitidas))
    else perdidaQueSeIntegra diferida retenidas transmitidas
  | .valorCotizado => perdidaQueSeIntegra diferida retenidas transmitidas
  | .valorNoCotizado => perdidaQueSeIntegra diferida retenidas transmitidas

/-- [LIRPF 33.5.e] Con la letra e), transmitir una sola unidad del elemento patrimonial integra toda la
pérdida diferida, aunque queden unidades en el patrimonio. -/
theorem la_letra_e_integra_toda_la_perdida (diferida : Centimos) (retenidas transmitidas : Unidades)
    (h : 0 < transmitidas) :
    perdidaQueSeIntegraCon {} .elementoPatrimonial diferida retenidas transmitidas = diferida := by
  simp [perdidaQueSeIntegraCon, integracionDeLaLetraE, h]

/-- [LIRPF 33.5.e] Sin transmisión posterior no hay nada que integrar en la letra e). -/
theorem la_letra_e_no_integra_sin_transmision (diferida retenidas : Unidades) :
    perdidaQueSeIntegraCon {} .elementoPatrimonial diferida retenidas 0 = 0 := by
  simp [perdidaQueSeIntegraCon, integracionDeLaLetraE]

/-- [LIRPF 33.5, párrafo final] En las letras f) y g) la integración es la proporcional por unidades que
permanecen en el patrimonio. -/
theorem las_letras_f_y_g_prorratean (c : Criterios) (diferida retenidas transmitidas : Unidades) :
    perdidaQueSeIntegraCon c .valorNoCotizado diferida retenidas transmitidas =
      perdidaQueSeIntegra diferida retenidas transmitidas := rfl

/-- [LIRPF 33.5.e] Con la lectura alternativa, el elemento patrimonial se integra también de forma
proporcional. -/
theorem la_lectura_alternativa_prorratea (diferida retenidas transmitidas : Unidades) :
    perdidaQueSeIntegraCon { criptoSeRigePorLaLetraE := false } .elementoPatrimonial diferida
      retenidas transmitidas = perdidaQueSeIntegra diferida retenidas transmitidas := rfl

example : perdidaQueSeIntegra 200000 20000000 20000000 = 200000 := by decide
example : perdidaQueSeIntegra 200000 20000000 10000000 = 100000 := by decide
example : perdidaQueSeIntegra 200000 0 5 = 200000 := by decide
example : recompraEnElPlazo {} .valorCotizado ⟨2020, 1, 10⟩ [⟨2019, 11, 10⟩] = true := by decide
example : recompraEnElPlazo {} .valorCotizado ⟨2020, 1, 10⟩ [⟨2020, 4, 10⟩] = false := by decide
example : recompraEnElPlazo {} .valorNoCotizado ⟨2020, 1, 10⟩ [⟨2020, 4, 10⟩] = true := by decide
example : recompraEnElPlazo {} .valorNoCotizado ⟨2020, 1, 10⟩ [⟨2021, 1, 11⟩] = false := by decide
example : recompraEnElPlazo {} .elementoPatrimonial ⟨2020, 1, 10⟩ [⟨2019, 11, 10⟩] = false := by decide
example : recompraEnElPlazo {} .elementoPatrimonial ⟨2020, 1, 10⟩ [⟨2020, 4, 10⟩] = true := by decide

/-! ## El motor: diario de operaciones y cartera resultante -/

/-- Operación del diario de un valor homogéneo. -/
inductive Operacion where
  /-- Adquisición de `unidades` por `coste`, con `comisiones` y en una fecha. -/
  | compra (unidades : Unidades) (coste : Centimos) (comisiones : Centimos) (fecha : Fecha)
  /-- Transmisión de `unidades` por `importe`, con `comisiones` de la transmisión y en una fecha. -/
  | venta (unidades : Unidades) (importe : Centimos) (comisiones : Centimos) (fecha : Fecha)
  /-- Permuta de `unidades` del valor por `unidadesRecibidas` de otro, con los dos valores de mercado
  ([LIRPF 37.1.h]). -/
  | permuta (unidades : Unidades) (mercadoEntregado : Centimos) (unidadesRecibidas : Unidades)
      (mercadoRecibido : Centimos) (fecha : Fecha)
  deriving Repr, DecidableEq

/-- Fecha de adquisición que aporta una operación, si la aporta. -/
def Operacion.fechaDeAdquisicion : Operacion → Option Fecha
  | .compra _ _ _ fecha => some fecha
  | .venta _ _ _ _ => none
  | .permuta _ _ _ _ _ => none

/-- Fecha en que se realiza la operación, sea de adquisición o de transmisión. -/
def Operacion.fecha : Operacion → Fecha
  | .compra _ _ _ fecha => fecha
  | .venta _ _ _ fecha => fecha
  | .permuta _ _ _ _ fecha => fecha

/-- Fechas de las adquisiciones del diario, que son las que pueden activar la regla antiaplicación como
recompra posterior a una transmisión. -/
def fechasDeAdquisicion (diario : List Operacion) : List Fecha :=
  diario.filterMap Operacion.fechaDeAdquisicion

/-- ¿Es la operación `a` anterior o igual a la operación `b` en el orden del diario? -/
def noDecreciente (a b : Operacion) : Bool :=
  decide (ordenDeFecha a.fecha ≤ ordenDeFecha b.fecha)

/-- El diario viene ordenado por fecha, de la operación más antigua a la más reciente. El motor recorre la
lista tal cual, sin ordenarla: `procesar` no comprueba esta condición, y sin ella las adquisiciones que
toma del resto del diario no son necesariamente posteriores a la transmisión. -/
def DiarioEnOrden : List Operacion → Bool
  | [] => true
  | [_] => true
  | a :: b :: resto => noDecreciente a b && DiarioEnOrden (b :: resto)

example : DiarioEnOrden [] = true := by decide
example : DiarioEnOrden [.compra 1 (euros 1) 0 ⟨2020, 1, 1⟩] = true := by decide

/-- Con el diario en orden, la fecha de cualquier operación posterior no es anterior a la de la primera. -/
theorem la_fecha_no_retrocede : ∀ (x : Operacion) (resto : List Operacion),
    DiarioEnOrden (x :: resto) = true → ∀ z ∈ resto, ordenDeFecha x.fecha ≤ ordenDeFecha z.fecha
  | _, [], _ => by intro z hz; simp at hz
  | x, [y], h => by
    intro z hz
    have h' : noDecreciente x y && DiarioEnOrden [y] = true := h
    rw [Bool.and_eq_true] at h'
    obtain ⟨hxy, _⟩ := h'
    simp only [noDecreciente] at hxy
    rcases List.mem_singleton.mp hz with rfl
    exact of_decide_eq_true hxy
  | x, y :: z :: ys, h => by
    intro w hw
    have h' : noDecreciente x y && DiarioEnOrden (y :: z :: ys) = true := h
    rw [Bool.and_eq_true] at h'
    obtain ⟨hxy, hyresto⟩ := h'
    simp only [noDecreciente] at hxy
    have hxy' : ordenDeFecha x.fecha ≤ ordenDeFecha y.fecha := of_decide_eq_true hxy
    rcases List.mem_cons.mp hw with rfl | hw'
    · exact hxy'
    · exact Nat.le_trans hxy' (la_fecha_no_retrocede y (z :: ys) hyresto w hw')

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] Si el diario viene ordenado por fecha, las adquisiciones
que el motor toma del resto del diario son posteriores a la operación que se liquida: la ventana posterior
de la regla antiaplicación no alcanza a operaciones que ya habían ocurrido. -/
theorem las_recompras_futuras_son_posteriores (op : Operacion) (resto : List Operacion)
    (h : DiarioEnOrden (op :: resto) = true) :
    ∀ f ∈ fechasDeAdquisicion resto, ordenDeFecha op.fecha ≤ ordenDeFecha f := by
  intro f hf
  simp only [fechasDeAdquisicion, List.mem_filterMap] at hf
  obtain ⟨z, hz, hzf⟩ := hf
  have hfecha : z.fecha = f := by
    cases z with
    | compra u c com fi => simpa [Operacion.fechaDeAdquisicion, Operacion.fecha] using hzf
    | venta u i com fi => simp [Operacion.fechaDeAdquisicion] at hzf
    | permuta u a b c fi => simp [Operacion.fechaDeAdquisicion] at hzf
  rw [← hfecha]
  exact la_fecha_no_retrocede op resto h z hz

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] ¿Procede diferir la pérdida de una transmisión? Solo
cuando arroja pérdida y hay readquisición del activo homogéneo dentro del plazo. -/
def seDifiereLaPerdida (c : Criterios) (activo : ClaseActivo) (fecha : Fecha) (resultado : Saldo)
    (recompras : List Fecha) : Bool :=
  decide (resultado < 0) && recompraEnElPlazo c activo fecha recompras

/-- Estado del motor: la cartera del valor, los lotes recibidos por permuta, el resultado computado y las
pérdidas diferidas por la regla antiaplicación. -/
structure Estado where
  /-- Cartera del valor, ordenada de la más antigua a la más reciente. -/
  cartera : List Lote := []
  /-- Lotes recibidos por permuta, que hay que anotar en la cartera del valor recibido. -/
  recibidos : List Lote := []
  /-- Resultado computado en el período: ganancias menos pérdidas computables. -/
  resultado : Saldo := 0
  /-- Pérdidas no computadas por la regla antiaplicación, pendientes de integrar. -/
  perdidasDiferidas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] Adquisiciones de activos homogéneos que el motor tiene en
cuenta para la regla antiaplicación: las que permanecen en la cartera después de la transmisión, las de los
activos transmitidos si el criterio las incluye, y las que caen dentro del plazo posterior. -/
def recomprasDe (c : Criterios) (consumo : Consumo) (futuras : List Fecha) : List Fecha :=
  consumo.restantes.map Lote.fecha ++
    (if c.laRecompraSonLosValoresQuePermanecen then [] else consumo.consumidos.map Lote.fecha) ++
    futuras

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] [LIRPF 37.2] Ejecución de una operación del diario. La
compra añade un lote al final de la cartera; la venta y la permuta consumen los lotes más antiguos y, si el
resultado es una pérdida con readquisición de activos homogéneos dentro del plazo, la difieren en lugar de
computarla. Al computar un resultado se integra la parte de las pérdidas diferidas que corresponda según la
letra aplicable. -/
def ejecutar (activo : ClaseActivo) (recomprasFuturas : List Fecha) (c : Criterios) (e : Estado) :
    Operacion → Estado
  | .compra unidades coste comisiones fecha =>
    { e with cartera := e.cartera ++
        [{ unidades := unidades, coste := coste, comisiones := comisiones, fecha := fecha }] }
  | .venta unidades importe comisiones fecha =>
    let consumo := consumirFIFO e.cartera unidades
    let ganancia := resultadoDeLaTransmision (valorDeTransmision importe comisiones)
      consumo.costeDeAdquisicion
    let integrada := perdidaQueSeIntegraCon c activo e.perdidasDiferidas (unidadesDe e.cartera) unidades
    let difiere := seDifiereLaPerdida c activo fecha ganancia
      (recomprasDe c consumo recomprasFuturas)
    { cartera := consumo.restantes
      recibidos := e.recibidos
      resultado := (if difiere then e.resultado else e.resultado + ganancia) - (integrada : Int)
      perdidasDiferidas := (if difiere then e.perdidasDiferidas + (-ganancia).toNat
                            else e.perdidasDiferidas) - integrada }
  | .permuta unidades mercadoEntregado unidadesRecibidas mercadoRecibido fecha =>
    let p := permutarCripto c e.cartera unidades mercadoEntregado unidadesRecibidas mercadoRecibido fecha
    let integrada := perdidaQueSeIntegraCon c activo e.perdidasDiferidas (unidadesDe e.cartera) unidades
    let difiere := seDifiereLaPerdida c activo fecha p.resultado
      (recomprasDe c p.consumo recomprasFuturas)
    { cartera := p.consumo.restantes
      recibidos := p.recibido :: e.recibidos
      resultado := (if difiere then e.resultado else e.resultado + p.resultado) - (integrada : Int)
      perdidasDiferidas := (if difiere then e.perdidasDiferidas + (-p.resultado).toNat
                            else e.perdidasDiferidas) - integrada }

/-- [LIRPF 34.1] Recorre el diario sin reordenarlo: el diario debe venir ordenado por fecha (`DiarioEnOrden`)
y el módulo no lo comprueba, de modo que cada transmisión decide la regla antiaplicación con las
adquisiciones que permanecen en la cartera y con las que todavía no han ocurrido pero caen dentro del plazo
posterior. -/
def procesar (activo : ClaseActivo) (c : Criterios) : List Operacion → Estado → Estado
  | [], e => e
  | op :: resto, e => procesar activo c resto (ejecutar activo (fechasDeAdquisicion resto) c e op)

/-- [LIRPF 34.1] Liquidación de un diario de operaciones ordenado por fecha. -/
def liquidar (activo : ClaseActivo) (diario : List Operacion) (c : Criterios := {}) : Estado :=
  procesar activo c diario {}

/-- [LIRPF 34.1] Comprar no genera ganancia ni pérdida patrimonial: la alteración en la composición del
patrimonio se produce al transmitir, no al adquirir. -/
theorem la_compra_no_genera_resultado (activo : ClaseActivo) (recompras : List Fecha) (c : Criterios)
    (e : Estado) (unidades : Unidades) (coste comisiones : Centimos) (fecha : Fecha) :
    (ejecutar activo recompras c e (.compra unidades coste comisiones fecha)).resultado
      = e.resultado := by
  simp [ejecutar]

/-- [LIRPF 37.2] La compra añade el lote al final de la cartera: la antigüedad la fija la fecha y los lotes
anteriores no se tocan. -/
theorem la_compra_anhade_un_lote_al_final (activo : ClaseActivo) (recompras : List Fecha)
    (c : Criterios) (e : Estado) (unidades : Unidades) (coste comisiones : Centimos) (fecha : Fecha) :
    (ejecutar activo recompras c e (.compra unidades coste comisiones fecha)).cartera
      = e.cartera ++ [{ unidades := unidades, coste := coste, comisiones := comisiones,
                        fecha := fecha }] := by
  simp [ejecutar]

/-- [LIRPF 37.2] La transmisión consume la cartera por el orden de antigüedad y lo que no se consume
permanece con su coste y su fecha. -/
theorem la_transmision_conserva_lo_que_permanece (activo : ClaseActivo) (recompras : List Fecha)
    (c : Criterios) (e : Estado) (unidades : Unidades) (importe comisiones : Centimos)
    (fecha : Fecha) :
    (ejecutar activo recompras c e (.venta unidades importe comisiones fecha)).cartera
      = (consumirFIFO e.cartera unidades).restantes := rfl

/-- [LIRPF 37.2] Quien transmite todas las unidades que tiene deja la cartera vacía. -/
theorem la_venta_de_todo_vacia_la_cartera (activo : ClaseActivo) (recompras : List Fecha)
    (c : Criterios) (e : Estado) (importe comisiones : Centimos) (fecha : Fecha)
    (hvacios : SinLotesVacios e.cartera) :
    (ejecutar activo recompras c e (.venta (unidadesDe e.cartera) importe comisiones fecha)).cartera
      = [] := by
  exact cartera_vacia_al_consumir_todo e.cartera (unidadesDe e.cartera) (Nat.le_refl _) hvacios

/-- [LIRPF 33.5.e] [LIRPF 33.5.f] [LIRPF 33.5.g] La pérdida con readquisición de activos homogéneos en el
plazo no se computa: se difiere íntegra y la cartera queda con lo que permanecía. El resultado del período
solo se mueve, en su caso, por la pérdida diferida de una transmisión anterior que se integre con ésta. -/
theorem la_perdida_con_recompra_se_difiere (activo : ClaseActivo) (recompras : List Fecha)
    (c : Criterios) (e : Estado) (unidades : Unidades) (importe comisiones : Centimos) (fecha : Fecha)
    (h : seDifiereLaPerdida c activo fecha
      (resultadoDeLaTransmision (valorDeTransmision importe comisiones)
        (consumirFIFO e.cartera unidades).costeDeAdquisicion)
      (recomprasDe c (consumirFIFO e.cartera unidades) recompras) = true) :
    (ejecutar activo recompras c e (.venta unidades importe comisiones fecha)).resultado
        = e.resultado -
          (perdidaQueSeIntegraCon c activo e.perdidasDiferidas (unidadesDe e.cartera) unidades : Int) ∧
      (ejecutar activo recompras c e (.venta unidades importe comisiones fecha)).perdidasDiferidas
        = e.perdidasDiferidas +
            (-(resultadoDeLaTransmision (valorDeTransmision importe comisiones)
              (consumirFIFO e.cartera unidades).costeDeAdquisicion)).toNat -
          perdidaQueSeIntegraCon c activo e.perdidasDiferidas (unidadesDe e.cartera) unidades := by
  simp only [ejecutar]
  simp [h]

/-- [LIRPF 33.5, párrafo final] Transmitir todas las unidades que permanecían integra toda la pérdida
diferida en las letras f) y g). -/
theorem la_integracion_de_la_perdida_diferida (c : Criterios) (e : Estado)
    (hunidades : 0 < unidadesDe e.cartera) :
    perdidaQueSeIntegraCon c .valorCotizado e.perdidasDiferidas (unidadesDe e.cartera)
        (unidadesDe e.cartera) = e.perdidasDiferidas :=
  al_transmitir_todo_se_integra_toda_la_perdida e.perdidasDiferidas (unidadesDe e.cartera) hunidades

/-! ## Ejemplos del motor -/

/-- [LIRPF 37.2] Diario de un contribuyente que compra 1 bitcoin por 30.000 € con 100 € de comisión, compra
0,5 bitcoin por 25.000 € con 50 € de comisión y vende 1 bitcoin por 40.000 € con 150 € de comisión. -/
def diarioDelContribuyente : List Operacion :=
  [.compra 100000000 (euros 30000) (euros 100) ⟨2020, 1, 10⟩,
   .compra 50000000 (euros 25000) (euros 50) ⟨2020, 6, 1⟩,
   .venta 100000000 (euros 40000) (euros 150) ⟨2021, 3, 1⟩]

/-- [LIRPF 37.2] La venta consume el primer lote (3.010.000 céntimos) y deja la ganancia en 975.000 céntimos:
9.750 €. El lote de 2020 que permanece no se toca y no activa la regla antiaplicación, porque es anterior a
la venta y la letra e) solo mira la readquisición posterior. -/
example : (liquidar .elementoPatrimonial diarioDelContribuyente).resultado = 975000 := by decide
example : (liquidar .elementoPatrimonial diarioDelContribuyente).cartera =
  [lote 50000000 (euros 25000) (euros 50) ⟨2020, 6, 1⟩] := by decide
example : (liquidar .elementoPatrimonial diarioDelContribuyente).perdidasDiferidas = 0 := by decide
example : (liquidar .elementoPatrimonial diarioDelContribuyente).recibidos = [] := by decide
example : DiarioEnOrden diarioDelContribuyente = true := by decide

/-- [LIRPF 33.5.e] Diario con pérdida y recompra posterior dentro del año: se vende 1 bitcoin con 2.000 € de
pérdida el 1 de marzo de 2020 y se readquieren 0,2 bitcoin el 20 de marzo de 2020. -/
def diarioHastaLaRecompra : List Operacion :=
  [.compra 100000000 (euros 30000) 0 ⟨2020, 1, 10⟩,
   .venta 100000000 (euros 28000) 0 ⟨2020, 3, 1⟩,
   .compra 20000000 (euros 5600) 0 ⟨2020, 3, 20⟩]

/-- [LIRPF 33.5.e] La pérdida de la primera venta no se computa: se difiere entera. -/
example : (liquidar .elementoPatrimonial diarioHastaLaRecompra).resultado = 0 := by decide
example : (liquidar .elementoPatrimonial diarioHastaLaRecompra).perdidasDiferidas = euros 2000 := by decide
example : (liquidar .elementoPatrimonial diarioHastaLaRecompra).cartera =
  [lote 20000000 (euros 5600) 0 ⟨2020, 3, 20⟩] := by decide
example : DiarioEnOrden diarioHastaLaRecompra = true := by decide

/-- [LIRPF 33.5.e] La misma pérdida diferida, integrada al transmitirse después las 0,2 unidades readquiridas:
400 € de ganancia menos 2.000 € de pérdida. -/
def diarioConRecompra : List Operacion :=
  [.compra 100000000 (euros 30000) 0 ⟨2020, 1, 10⟩,
   .venta 100000000 (euros 28000) 0 ⟨2020, 3, 1⟩,
   .compra 20000000 (euros 5600) 0 ⟨2020, 3, 20⟩,
   .venta 20000000 (euros 6000) 0 ⟨2020, 6, 1⟩]

example : (liquidar .elementoPatrimonial diarioConRecompra).resultado = eurosInt (-1600) := by decide
example : (liquidar .elementoPatrimonial diarioConRecompra).perdidasDiferidas = 0 := by decide
example : (liquidar .elementoPatrimonial diarioConRecompra).cartera = [] := by decide

/-- [LIRPF 33.5.e] La integración de la letra e) no prorratea: transmitir la mitad de los bitcoins
readquiridos integra igualmente los 2.000 € diferidos, y el resultado baja en esos 2.000 €. -/
def diarioConIntegracionParcial : List Operacion :=
  [.compra 100000000 (euros 30000) 0 ⟨2020, 1, 10⟩,
   .venta 100000000 (euros 28000) 0 ⟨2020, 3, 1⟩,
   .compra 20000000 (euros 5600) 0 ⟨2020, 3, 20⟩,
   .venta 10000000 (euros 3000) 0 ⟨2020, 6, 1⟩]

example : (liquidar .elementoPatrimonial diarioConIntegracionParcial).resultado =
  eurosInt (-1800) := by decide
example : (liquidar .elementoPatrimonial diarioConIntegracionParcial).perdidasDiferidas = 0 := by decide
/-- [LIRPF 33.5, párrafo final] Con las letras f) y g) la integración es proporcional: de los 2.000 €
diferidos se integran solo los 1.000 € que corresponden a la mitad transmitida. -/
example : (liquidar .valorCotizado diarioConIntegracionParcial).resultado = eurosInt (-800) := by decide
example : (liquidar .valorCotizado diarioConIntegracionParcial).perdidasDiferidas = euros 1000 := by decide

/-- [LIRPF 33.5.e] Los mismos hechos con un criptoactivo: la recompra a los tres meses sigue dentro del año
siguiente de la letra e), de modo que la pérdida se difiere, mientras que la letra f) la habría computado. -/
def diarioConRecompraTardia : List Operacion :=
  [.compra 100000000 (euros 30000) 0 ⟨2020, 1, 10⟩,
   .venta 100000000 (euros 28000) 0 ⟨2020, 3, 1⟩,
   .compra 20000000 (euros 5600) 0 ⟨2020, 6, 1⟩]

example : (liquidar .elementoPatrimonial diarioConRecompraTardia).resultado = 0 := by decide
example : (liquidar .elementoPatrimonial diarioConRecompraTardia).perdidasDiferidas = euros 2000 := by decide

/-- [LIRPF 33.5.f] [LIRPF 33.5.g] El mismo diario con un valor: 1.000 unidades compradas por 30.000 €,
vendidas por 28.000 € el 1 de marzo de 2020 y readquiridas en parte el 1 de junio de 2020. -/
def diarioDeValoresConRecompraTardia : List Operacion :=
  [.compra 1000 (euros 30000) 0 ⟨2020, 1, 10⟩,
   .venta 1000 (euros 28000) 0 ⟨2020, 3, 1⟩,
   .compra 200 (euros 5600) 0 ⟨2020, 6, 1⟩]

/-- [LIRPF 33.5.f] Con un valor admitido a negociación, la recompra a los tres meses queda fuera de los dos
meses y la pérdida de 2.000 € se computa en el período. -/
example : (liquidar .valorCotizado diarioDeValoresConRecompraTardia).resultado =
  eurosInt (-2000) := by decide
example : (liquidar .valorCotizado diarioDeValoresConRecompraTardia).perdidasDiferidas = 0 := by decide
/-- [LIRPF 33.5.g] Con un valor no admitido a negociación la misma recompra sí alcanza la regla: el plazo es
de un año y cuenta en ambos sentidos. -/
example : (liquidar .valorNoCotizado diarioDeValoresConRecompraTardia).resultado = 0 := by decide
example : (liquidar .valorNoCotizado diarioDeValoresConRecompraTardia).perdidasDiferidas =
  euros 2000 := by decide

/-- El criterio del art. 33.5.f) y g) cambia el resultado de estos mismos hechos: si la recompra incluyera la
adquisición de los valores transmitidos, la pérdida de 2.000 € se diferiría también con la recompra a los
tres meses, porque el lote vendido se adquirió dos meses antes de la venta. -/
example : (liquidar .valorCotizado diarioDeValoresConRecompraTardia
  { laRecompraSonLosValoresQuePermanecen := false }).resultado = 0 := by decide
example : (liquidar .valorCotizado diarioDeValoresConRecompraTardia
  { laRecompraSonLosValoresQuePermanecen := false }).perdidasDiferidas = euros 2000 := by decide

/-- [LIRPF 37.1.h] Diario de una permuta: 1 bitcoin comprado por 20.000 € permutado por 20.000 USDT cuando
el bitcoin vale 45.000 € y los USDT 44.000 €. -/
def diarioConPermuta : List Operacion :=
  [.compra 100000000 (euros 20000) 0 ⟨2021, 1, 10⟩,
   .permuta 100000000 (euros 45000) 20000000000 (euros 44000) ⟨2021, 7, 1⟩]

/-- [LIRPF 37.1.h] La permuta computa 25.000 € de ganancia y anota los USDT recibidos por el mayor de los dos
valores de mercado, 45.000 €. -/
example : (liquidar .elementoPatrimonial diarioConPermuta).resultado = eurosInt 25000 := by decide
example : (liquidar .elementoPatrimonial diarioConPermuta).cartera = [] := by decide
example : (liquidar .elementoPatrimonial diarioConPermuta).recibidos =
  [lote 20000000000 (euros 45000) 0 ⟨2021, 7, 1⟩] := by decide
/-- Con la lectura alternativa del valor de adquisición de lo recibido, los USDT entran por 44.000 €. -/
example : (liquidar .elementoPatrimonial diarioConPermuta
  { loteRecibidoAlMayorDeLosDos := false }).recibidos =
  [lote 20000000000 (euros 44000) 0 ⟨2021, 7, 1⟩] := by decide

/-- [LIRPF 37.1.h] Diario con pérdida y sin recompra: la permuta de 1 bitcoin comprado por 40.000 € por
30.000 USDT cuando el bitcoin vale 30.000 € y los USDT 29.000 €. -/
def diarioConPerdidaSinRecompra : List Operacion :=
  [.compra 100000000 (euros 40000) 0 ⟨2022, 1, 10⟩,
   .permuta 100000000 (euros 30000) 30000000000 (euros 29000) ⟨2022, 2, 1⟩]

example : (liquidar .elementoPatrimonial diarioConPerdidaSinRecompra).resultado =
  eurosInt (-10000) := by decide
example : (liquidar .elementoPatrimonial diarioConPerdidaSinRecompra).perdidasDiferidas = 0 := by decide

/-- [LIRPF 37.2] Dos compras y dos ventas de todo lo comprado: la primera venta consume el lote de 10.000 € y
la segunda el de 20.000 €. -/
def diarioDeIdaYVuelta : List Operacion :=
  [.compra 100000000 (euros 10000) 0 ⟨2023, 1, 10⟩,
   .compra 100000000 (euros 20000) 0 ⟨2023, 2, 10⟩,
   .venta 100000000 (euros 25000) 0 ⟨2023, 3, 10⟩,
   .venta 100000000 (euros 15000) 0 ⟨2023, 4, 10⟩]

example : (liquidar .valorCotizado diarioDeIdaYVuelta).resultado = eurosInt 10000 := by decide
example : (liquidar .valorCotizado diarioDeIdaYVuelta).cartera = [] := by decide
example : DiarioEnOrden diarioDeIdaYVuelta = true := by decide
example : (liquidar .valorCotizado []).resultado = 0 := by decide
example : (liquidar .valorCotizado []).cartera = [] := by decide

/-- Un diario desordenado no cumple `DiarioEnOrden`: la compra del 1 de junio de 2020 figura antes de la
venta del 1 de marzo de 2020, de modo que el motor la tiene en la cartera y la consume en esa misma venta.
El diario no es un relato posible —no se puede vender en marzo lo que se compró en junio— y por eso el
contrato del módulo exige el orden y no lo comprueba. -/
def diarioDesordenado : List Operacion :=
  [.compra 100000000 (euros 30000) 0 ⟨2020, 1, 10⟩,
   .compra 20000000 (euros 5600) 0 ⟨2020, 6, 1⟩,
   .venta 120000000 (euros 33600) 0 ⟨2020, 3, 1⟩]

example : DiarioEnOrden diarioDesordenado = false := by decide
/-- La venta consume los dos lotes, también el que la fecha sitúa después de la venta: 35.600 € de coste
frente a 33.600 € de valor de transmisión, y la pérdida se computa porque el motor no ve recompra alguna. -/
example : (liquidar .elementoPatrimonial diarioDesordenado).resultado = eurosInt (-2000) := by decide
example : (liquidar .elementoPatrimonial diarioDesordenado).perdidasDiferidas = 0 := by decide

end LeyEspanola.IRPF.FIFOValoresYCripto
