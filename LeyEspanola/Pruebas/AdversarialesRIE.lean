import LeyEspanola.ImpuestosEspeciales.ReglamentoIIEE

/-!
# Pruebas adversariales del Reglamento de los Impuestos Especiales (RD 1165/1995)

Casos límite y trampas jurídicas sobre la formalización del **Reglamento de los Impuestos
Especiales**, aprobado por el Real Decreto 1165/1995, de 7 de julio
(`LeyEspanola/ImpuestosEspeciales/ReglamentoIIEE.lean`). Los casos se escriben contra el texto
oficial del BOE (`fuentes/es/BOE-A-1995-18266.md`, consolidado a 24/09/2026), no contra los
`example` del módulo probado: se busca la frontera exacta —los 25.000 litros de alcohol puro de las
bebidas derivadas y los 25.001, el 50 por 100 justo de fabricación propia del art. 45.1 frente al
49,99, el litro de alcohol puro que separa 59 de 60 litros de pérdida admisible, el importe de
999,99 euros de la dispensa del art. 43.15 frente a los 1.000— y la propiedad que debe valer para
todo dato (el 2,5 por 100 de la base que nunca deja de ser exigible en las bebidas derivadas
pequeñas, el euro por litro que nunca baja de 3.000 euros, la garantía complementaria que nunca
excede la cuota de la expedición, la deducción del 80 por 100 que nunca eleva la garantía).

Criterio de las fronteras: el Reglamento dice «no superen», «inferior a», «como mínimo», «hasta»,
«no podrá ser superior a» y «exclusivamente». El límite entra en el supuesto cuando el texto dice
«no superen», «como mínimo» o «hasta» y queda fuera cuando dice «inferior a» o «superior a». Cada
caso lleva en el comentario la lectura que aplica.

Criterio de los importes: se llevan en céntimos (`euros n` = `n * 100`, `eurosC e c`) y los
porcentajes en partes por cien mil (100 % = 100000), con truncamiento al céntimo inferior, como en
el módulo probado ([RIE 43.2.b], [RIE 116.2.p]). Las pérdidas se cuentan en la unidad del proceso
(litros, hectólitros) y su porcentaje también en partes por cien mil ([RIE 1.12]).

Cobertura: 162 `example ... := by decide` y 52 teoremas de regresión (dos de ellos, lemas auxiliares
de la deducción del 80 por 100 del art. 43.6), en trece bloques:

1. `unidades` — la escala de porcentajes y el truncamiento al céntimo.
2. `art. 43.2 a 43.7` — garantías de fabricantes, depósitos, almacenes y destinatarios: las tablas
   de porcentajes, los mínimos por categoría, el tope de veinte millones y las filas que el texto
   no recoge para una clase de establecimiento.
3. `art. 43.2.b.1.º` — alcohol con salidas desnaturalizadas: el 1,5 por 100 de la porción
   desnaturalizada y el tope de veinte millones sobre la suma o sólo sobre el 2,5 por 100.
4. `art. 43.6` — deducción del 80 por 100 por depositario no titular y garantía complementaria.
5. `arts. 43.15 y 43.16` — dispensa por debajo de 1.000 euros, líquidos para cigarrillos
   electrónicos y modos de cumplir la garantía.
6. `art. 43.9 y 43.10` — expedidores registrados: mínimos por categoría, los dos umbrales de
   litros y los 3.000 euros del destino intracomunitario.
7. `art. 43.11` — garantía global intracomunitaria: el 1 por 1.000 de la vía marítima y del vino,
   el 1 por 100 del gas natural y de la tarifa 2.ª y los mínimos con sus umbrales.
8. `art. 43.11.a.3.º` — bebidas derivadas de hasta 25.000 litros de alcohol puro: el 2,5 por 100
   de la base del apartado 2.º, el euro por litro y el mínimo de 3.000 euros, y el salto al mínimo
   general de 60.000 en los 25.001 litros.
9. `art. 45.1` — el 50 por 100 de fabricación propia en las fábricas que reciben sin transformar y
   la garantía de los mínimos de los depósitos fiscales cuando no se alcanza.
10. `art. 45.2` — la garantía global ante una sola oficina gestora.
11. `arts. 1.12 y 15` — pérdidas admisibles, exceso sujeto, proporcionalidad por días y las tablas
    de cerveza, vino y alcohol.
12. `art. 44.1` — autoliquidación a cero del depositario autorizado y del sustituto del
    contribuyente del gas natural, autoliquidación por cambio de tipos y periodos.
13. `arts. 6 a 9` — devoluciones: cuota soportada, liquidación definitiva a los cuatro años, los
    tres plazos del art. 6.8 y sus silencios, agrupación de exportaciones y solicitud trimestral.

Fricciones y dudas que las pruebas dejan a la vista (no se corrigen aquí: el fichero sólo prueba):

* El art. 43.16 saca a los líquidos para cigarrillos electrónicos de los apartados 1 a 11 del
  art. 43 y les fija 6.000 euros. Las funciones de los apartados 2 y 11 no lo saben:
  `garantiaExigible` devuelve cero para un fabricante de líquidos y `garantiaIntracomunitaria`
  devuelve el mínimo general de 60.000 euros. El 6.000 vive en
  `garantiaDeLiquidosParaCigarrillosElectronicos`. Caso: una base de un millón de euros en
  líquidos da 60.000 euros por la tabla del apartado 11, cero por la del apartado 2 y 6.000 por el
  apartado 16.
  Fuente: RIE arts. 43.2.b, 43.11.a.3.º y 43.16 (BOE-A-1995-18266).
* `minimoGarantia .depositoFiscal .hidrocarburos` devuelve el mínimo general de 60.000 euros, no
  los 450.000 del [RIE 43.3.c.1.º]: esa fila exige elegir la categoría `.hidrocarburosExceptoGLP`.
  Caso: un depósito fiscal de hidrocarburos modelado con `.hidrocarburos` presta 60.000 euros y el
  mismo depósito con `.hidrocarburosExceptoGLP`, 450.000.
  Fuente: RIE art. 43.3.c.1.º, que excluye GLP, gas natural, biocarburantes y tarifa 2.ª.
* `garantiaDelAlcohol` resta con truncamiento a cero: si la porción desnaturalizada supera la base
  total, la porción sin desnaturalizar queda en cero y el 1,5 por 100 se aplica a la
  desnaturalizada. Es un dato que el Reglamento no admite —la porción es parte de la base—, así
  que el caso sólo comprueba que la resta no da la vuelta.
  Fuente: RIE art. 43.2.b.1.º («la porción de base que corresponda»).
* Duda del art. 45.1: la remisión a la garantía del art. 43.2.c) son los mínimos de los depósitos
  fiscales, y el [RIE 43.3.c.9.º] no los exige para el vino y las bebidas fermentadas. Una fábrica
  que recibe vino sin transformarlo e incumple el 50 por 100 no presta garantía adicional alguna,
  de modo que la inhabilitación no tiene precio. Caso: 40 por 100 de fabricación propia en una
  fábrica que recibe vino da 0 euros y en una que recibe cerveza, 10.000.
  Fuente: RIE arts. 45.1, párrafo cuarto, 43.2.c) y 43.3.c.9.º (BOE-A-1995-18266).
* Laguna del art. 44.3 ya anotada en el módulo: tras la Ley 7/2024 el precepto sólo fija el periodo
  mensual de la letra a) y los cuatro impuestos del alcohol quedan sin periodo en el Reglamento.
  Caso: `periodoDeLiquidacion .cerveza` es `none` y `diasDePlazoDePresentacion .mensual` sigue
  siendo 20.
  Fuente: RIE art. 44.3 y disposición final 5.5 de la Ley 7/2024 (BOE-A-2024-26694).
* Duda del art. 6.3: la liquidación provisional se convierte en definitiva «cuando no hubieran sido
  comprobadas dentro del plazo de cuatro años». El modelo da por agotado el plazo el último día del
  cuatrienio (`fecha + 4 * diasPorAnio ≤ hoy`), de modo que el día 1460 con años de 365 días ya es
  definitivo y el 1459 no; con la lectura más estricta el carácter definitivo llegaría al día
  siguiente. La prueba fija la frontera actual para que un cambio de lectura no pase inadvertido.
  Fuente: RIE art. 6.3 (BOE-A-1995-18266).
-/

namespace LeyEspanola.Pruebas.AdversarialesRIE

open LeyEspanola.ImpuestosEspeciales
open LeyEspanola.ImpuestosEspeciales.Reglamento

/-! ## 1. Unidades: partes por cien mil y céntimos

El 1 por 1.000 es 100, el 2,5 por 100 es 2500 y el 6 por 100 es 6000: la misma escala del
[RIE 43.2.b] sirve para todos los porcentajes del Reglamento.
-/

-- 100.000 euros al 2,5 por 100 son 2.500 euros.
example : aplicarPorcentaje (euros 100000) 2500 = euros 2500 := by decide
-- Los mismos 100.000 euros al 1 por 1.000 son 100 euros.
example : aplicarPorcentaje (euros 100000) 100 = euros 100 := by decide
-- 3.000.000 de euros al 6 por 100 son 180.000 euros.
example : aplicarPorcentaje (euros 3000000) 6000 = euros 180000 := by decide
-- 199 céntimos al 2,5 por 100 son 4,97 céntimos: se truncan a 4.
example : aplicarPorcentaje 199 2500 = 4 := by decide
-- Un porcentaje cero no da importe aunque la base sea positiva.
example : aplicarPorcentaje (euros 1000) 0 = 0 := by decide
-- El 2,5 por 100 en puntos básicos es el 2,5 por 100 en partes por cien mil.
example : dePuntosBasicos 250 = 2500 := by decide

/-! ## 2. Garantías de fábricas, depósitos, almacenes y destinatarios (arts. 43.2 a 43.7) -/

-- Un fabricante de bebidas derivadas con 1.000.000 de euros de base presta el 6 por 100.
example : garantiaExigible .fabricante .bebidasDerivadas (euros 1000000) = euros 60000 := by decide
-- Un depósito fiscal de alcohol con 100 euros de base no baja del mínimo general de 60.000.
example : garantiaExigible .depositoFiscal .alcohol (euros 100) = euros 60000 := by decide
-- El gas natural no figura en la fila de los 450.000 ni en la del GLP: paga el mínimo general.
example : garantiaExigible .depositoFiscal .gasNatural (euros 1000) = euros 60000 := by decide
-- El GLP tiene mínimo propio de 15.000 euros ([RIE 43.3.c.7.º]).
example : garantiaExigible .depositoFiscal .glp (euros 1000) = euros 15000 := by decide
-- La fila de 450.000 euros es la de los hidrocarburos excepto GLP, gas natural y tarifa 2.ª.
example : garantiaExigible .depositoFiscal .hidrocarburosExceptoGLP (euros 1000) = euros 450000 :=
  by decide
-- Un depósito fiscal de hidrocarburos modelado con la categoría genérica paga el mínimo general.
example : garantiaExigible .depositoFiscal .hidrocarburos (euros 1000) = euros 60000 := by decide
-- El alcohol de un fabricante con 1.000 millones de base no pasa de veinte millones.
example : garantiaExigible .fabricante .alcohol (euros 1000000000) = euros 20000000 := by decide
-- El alcohol desnaturalizado lleva el mismo tope, aunque su porcentaje sea el 1,5 por 100.
example :
    garantiaExigible .fabricante .alcoholDesnaturalizado (euros 2000000000) = euros 20000000 :=
  by decide
-- Las bebidas derivadas no tienen tope: 10.000 millones al 6 por 100 son 600 millones.
example :
    garantiaExigible .fabricante .bebidasDerivadas (euros 10000000000) = euros 600000000 :=
  by decide
-- La tarifa 2.ª al por menor no figura en la tabla de almacenes fiscales: sólo paga el mínimo.
example : garantiaExigible .almacenFiscal .tarifa2Menudeo (euros 1000000) = euros 30000 := by decide
-- Y lo mismo los extractos en un almacén fiscal, que sí pagan el 5 por 100 en un depósito.
example : garantiaExigible .almacenFiscal .extractos (euros 1000000) = euros 30000 := by decide
-- Un destinatario registrado que recibe sólo cerveza tiene el mínimo reducido de 3.000 euros.
example : garantiaExigible .destinatarioRegistrado .cerveza (euros 1000) = euros 3000 := by decide
-- El que recibe cerveza, vino y bebidas fermentadas no recibe «exclusivamente cerveza»: 30.000.
example :
    garantiaExigible .destinatarioRegistrado .cervezaVinoFermentadas (euros 1000) = euros 30000 :=
  by decide
-- 60.000.000 de euros al 0,5 por 1.000 dan exactamente el mínimo de 30.000.
example :
    garantiaExigible .destinatarioRegistrado .hidrocarburos (euros 60000000) = euros 30000 :=
  by decide
-- El destinatario registrado de alcohol lleva el 2 por 100 y el mismo tope de veinte millones.
example :
    garantiaExigible .destinatarioRegistrado .alcohol (euros 2000000000) = euros 20000000 :=
  by decide
-- El representante fiscal presta el 2,5 por 100.
example : garantiaExigible .representanteFiscal .alcohol (euros 1000000) = euros 25000 := by decide
-- Pero los líquidos para cigarrillos electrónicos quedan fuera de la tabla ([RIE 43.16]).
example : garantiaExigible .representanteFiscal .liquidos (euros 1000000) = 0 := by decide
-- Y tampoco un fabricante de líquidos presta el porcentaje del apartado 2.
example : garantiaExigible .fabricante .liquidos (euros 1000000) = 0 := by decide
-- Las tablas no recogen los extractos ni la cerveza con vino entre los almacenes fiscales.
example : porcentajeGarantia .almacenFiscal .extractos = none := by decide
example : porcentajeGarantia .almacenFiscal .cervezaConVino = none := by decide
example : porcentajeGarantia .destinatarioRegistrado .cervezaConVino = none := by decide
-- El depósito fiscal de bioetanol paga el 1 por 1.000; el fabricante, el 2,5 por 100.
example : porcentajeGarantia .depositoFiscal .bioetanolBiometanol = some 100 := by decide
example : porcentajeGarantia .fabricante .bioetanolBiometanol = some 2500 := by decide

/-- [RIE 43.3.c] El mínimo se exige aunque la base sea mínima: el porcentaje nunca lo reduce. -/
theorem el_minimo_no_reduce_el_porcentaje (e : ClaseEstablecimiento) (c : Categoria)
    (base : Centimos) : garantiaPorcentual e c base ≤ importeGarantia e c base := by
  unfold importeGarantia
  split
  · exact Nat.le_refl _
  · exact Nat.le_max_right _ _

/-- [RIE 43.2.b.1.º] El tope de la tabla nunca eleva la garantía: la recorta o la deja igual. -/
theorem el_tope_no_eleva_la_garantia (e : ClaseEstablecimiento) (c : Categoria) (base : Centimos) :
    garantiaExigible e c base ≤ importeGarantia e c base := by
  unfold garantiaExigible
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

/-- [RIE 43.2.b] Una categoría que la tabla no recoge no aporta porcentaje: la garantía es cero
antes de aplicar el mínimo. -/
theorem el_porcentaje_que_la_tabla_no_fija_es_cero (e : ClaseEstablecimiento) (c : Categoria)
    (base : Centimos) (h : porcentajeGarantia e c = none) : garantiaPorcentual e c base = 0 := by
  unfold garantiaPorcentual
  rw [h]

/-- [RIE 43.3.c.1.º] [RIE 43.3.c.7.º] El gas natural no tiene el mínimo reducido del GLP: paga los
60.000 euros de la fila general, no los 15.000 del gas licuado. -/
theorem el_gas_natural_paga_el_minimo_general_y_el_glp_el_reducido :
    minimoGarantia .depositoFiscal .gasNatural = some (euros 60000) ∧
      minimoGarantia .depositoFiscal .glp = some (euros 15000) := by decide

/-- [RIE 43.7.c] El mínimo reducido de 3.000 euros exige recibir exclusivamente cerveza, productos
intermedios o extractos: quien recibe también vino paga los 30.000. -/
theorem el_minimo_reducido_del_destinatario_exige_recepcion_exclusiva :
    minimoGarantia .destinatarioRegistrado .cerveza = some (euros 3000) ∧
      minimoGarantia .destinatarioRegistrado .cervezaVinoFermentadas = some (euros 30000) := by
  decide

/-- [RIE 43.4.b] Un almacén fiscal de extractos no tiene porcentaje en la tabla: sólo presta el
mínimo de 30.000 euros, aunque el mismo negocio en depósito fiscal pague el 5 por 100. -/
theorem el_almacen_fiscal_de_extractos_solo_presta_el_minimo :
    porcentajeGarantia .almacenFiscal .extractos = none ∧
      importeGarantia .almacenFiscal .extractos (euros 1000000) = euros 30000 := by decide

/-- [RIE 43.2.b.8.º] [RIE 43.3.b.8.º] La excepción del bioetanol y el biometanol está en la tabla de
fabricantes y no en la de depósitos: el mismo producto cambia de porcentaje según el
establecimiento. -/
theorem el_bioetanol_cambia_de_porcentaje_segun_el_establecimiento :
    porcentajeGarantia .fabricante .bioetanolBiometanol = some 2500 ∧
      porcentajeGarantia .depositoFiscal .bioetanolBiometanol = some 100 := by decide

/-- [RIE 43.2.b.1.º] El tope de veinte millones sólo alcanza al alcohol y a su porción
desnaturalizada en fábricas y depósitos: no hay tope para las bebidas derivadas ni para los
almacenes fiscales, que no lo tienen en el texto. -/
theorem el_tope_de_veinte_millones_solo_alcanza_al_alcohol :
    topeGarantia .fabricante .alcohol = some (euros 20000000) ∧
      topeGarantia .fabricante .alcoholDesnaturalizado = some (euros 20000000) ∧
        topeGarantia .fabricante .bebidasDerivadas = none ∧
          topeGarantia .almacenFiscal .alcohol = none := by decide

/-! ## 3. Alcohol con salidas desnaturalizadas (art. 43.2.b.1.º)

La porción desnaturalizada paga el 1,5 por 100 y la demás el 2,5; el tope de veinte millones se
aplica a la suma con la lectura adoptada por defecto.
-/

-- 1.000.000 de euros con la mitad desnaturalizada: 12.500 + 7.500 = 20.000 euros.
example : garantiaDelAlcohol (euros 1000000) (euros 500000) = euros 20000 := by decide
-- Con todo el alcohol desnaturalizado, el 1,5 por 100 de 1.000.000 son 15.000 euros.
example : garantiaDelAlcohol (euros 1000000) (euros 1000000) = euros 15000 := by decide
-- 600.000 desnaturalizados: 10.000 por la porción limpia y 9.000 por la desnaturalizada.
example : garantiaDelAlcohol (euros 1000000) (euros 600000) = euros 19000 := by decide
-- 2.400 millones al 2,5 por 100 serían 60 millones: el tope los deja en 20.
example : garantiaDelAlcohol (euros 2400000000) 0 = euros 20000000 := by decide
-- Con el tope sólo sobre la porción del 2,5 por 100, los mismos datos dan 35 millones.
example :
    garantiaDelAlcohol (euros 2000000000) (euros 1000000000)
      { topeDeVeinteMillonesCubreLasDosPorcionesDeAlcohol := false } = euros 35000000 := by decide
-- Dato imposible (desnaturalizado mayor que la base): la resta trunca a cero y quedan 30 euros.
example : garantiaDelAlcohol (euros 1000) (euros 2000) = euros 30 := by decide

/-- [RIE 43.2.b.1.º] Con el tope referido a «esta garantía», el alcohol nunca pasa de veinte
millones por mucha base que tenga. -/
theorem el_alcohol_con_el_tope_en_la_suma_no_pasa_de_veinte_millones (total desnaturalizada :
    Centimos) : garantiaDelAlcohol total desnaturalizada ≤ euros 20000000 := by
  unfold garantiaDelAlcohol
  exact Nat.min_le_right _ _

/-- [RIE 43.2.b.1.º] Sin salidas desnaturalizadas no hay porción al 1,5 por 100: la garantía es el
2,5 por 100 de la base, salvo que el tope la recorte. -/
theorem sin_salidas_desnaturalizadas_el_alcohol_paga_el_dos_y_medio (base : Centimos)
    (h : aplicarPorcentaje base 2500 ≤ euros 20000000) :
    garantiaDelAlcohol base 0 = aplicarPorcentaje base 2500 := by
  unfold garantiaDelAlcohol
  have hz : aplicarPorcentaje 0 1500 = 0 := by decide
  simp [hz]
  exact Nat.min_eq_left h

/-- [RIE 43.2.b.1.º] La porción desnaturalizada nunca paga tanto como la que no lo está: el 1,5 por
100 es menor que el 2,5 por 100 sobre la misma base. -/
theorem el_desnaturalizado_nunca_paga_tanto_como_el_alcohol (base : Centimos) :
    aplicarPorcentaje base 1500 ≤ aplicarPorcentaje base 2500 :=
  porcentaje_mayor_da_importe_mayor base (by decide)

/-! ## 4. Deducción del 80 por 100 y garantía complementaria (art. 43.6 y 43.9.b) -/

-- 200.000 euros de cuotas permiten deducir 160.000.
example : deduccionPorDepositarioNoTitular (euros 200000) = euros 160000 := by decide
-- La garantía de un millón baja a 840.000 con la autorización.
example : garantiaConDeduccion (euros 1000000) (euros 200000) true = euros 840000 := by decide
-- Sin autorización se queda en el millón.
example : garantiaConDeduccion (euros 1000000) (euros 200000) false = euros 1000000 := by decide
-- Si la deducción supera la garantía, no se resta más de lo que hay.
example : garantiaConDeduccion (euros 100) (euros 1000000) true = 0 := by decide
-- Una expedición de 80.000 euros con garantía global de 60.000 exige 20.000 de complementaria.
example : garantiaComplementaria (euros 60000) (euros 80000) = euros 20000 := by decide
-- Si la cuota es exactamente la garantía, no hay complementaria.
example : garantiaComplementaria (euros 60000) (euros 60000) = 0 := by decide
-- Sin garantía global constituida, toda la cuota es complementaria.
example : garantiaComplementaria 0 (euros 1000) = euros 1000 := by decide

/-- [RIE 43.6] La deducción del 80 por 100 nunca eleva la garantía, con autorización o sin ella. -/
theorem la_deduccion_no_aumenta_la_garantia (garantia cuotas : Centimos) (autorizada : Bool) :
    garantiaConDeduccion garantia cuotas autorizada ≤ garantia := by
  cases autorizada
  · exact Nat.le_refl _
  · unfold garantiaConDeduccion
    exact Nat.sub_le _ _

/-- [RIE 43.6] Restar el mínimo de dos importes es restar el segundo: `minCentimos a b` vale `a` si
cabe en `b` y `b` en otro caso, y en los dos la resta da lo mismo. -/
theorem resta_del_minimo (garantia cuotas : Centimos) :
    garantia - minCentimos cuotas garantia = garantia - cuotas := by
  unfold minCentimos
  split
  · rfl
  · next h =>
      rw [Nat.sub_self, Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.lt_of_not_ge h))]

/-- [RIE 43.6] Con la autorización, la garantía del titular es la que tenía menos la deducción del
80 por 100 de las cuotas del depositario no titular. -/
theorem garantiaConDeduccion_autorizada (garantia cuotas : Centimos) :
    garantiaConDeduccion garantia cuotas true =
      garantia - deduccionPorDepositarioNoTitular cuotas := by
  show garantia - minCentimos (deduccionPorDepositarioNoTitular cuotas) garantia =
    garantia - deduccionPorDepositarioNoTitular cuotas
  exact resta_del_minimo garantia (deduccionPorDepositarioNoTitular cuotas)

/-- [RIE 43.6] Más cuotas del depositario no titular nunca elevan la garantía del titular: la
deducción crece con ellas y la garantía es lo que queda. -/
theorem mas_cuotas_del_depositario_no_titular_nunca_elevan_la_garantia (garantia c1 c2 : Centimos)
    (h : c1 ≤ c2) :
    garantiaConDeduccion garantia c2 true ≤ garantiaConDeduccion garantia c1 true := by
  rw [garantiaConDeduccion_autorizada, garantiaConDeduccion_autorizada]
  have hd : deduccionPorDepositarioNoTitular c1 ≤ deduccionPorDepositarioNoTitular c2 := by
    unfold deduccionPorDepositarioNoTitular aplicarPorcentaje
    exact Nat.div_le_div_right (Nat.mul_le_mul_right 80000 h)
  exact Nat.sub_le_sub_left hd garantia

/-- [RIE 43.9.b] La garantía global y su complementaria cubren siempre la expedición: la suma
alcanza la cuota aunque la garantía constituida no llegue. -/
theorem la_complementaria_cubre_la_expedicion (garantia cuota : Centimos) :
    cuota ≤ garantia + garantiaComplementaria garantia cuota := by
  unfold garantiaComplementaria minCentimos
  split
  · next h => rw [Nat.sub_self, Nat.add_zero]; exact h
  · next h =>
      exact Nat.le_of_eq (Nat.add_sub_of_le (Nat.le_of_lt (Nat.lt_of_not_ge h))).symm

/-- [RIE 43.9.b] La complementaria nunca supera la cuota de la expedición: es la diferencia con la
garantía global, no una segunda garantía. -/
theorem la_complementaria_no_supera_la_cuota (garantia cuota : Centimos) :
    garantiaComplementaria garantia cuota ≤ cuota := by
  unfold garantiaComplementaria
  exact Nat.sub_le _ _

/-! ## 5. Dispensa, líquidos y modo de cumplir la garantía (arts. 43.3.e, 43.14, 43.15 y 43.16) -/

-- 999,99 euros son menos de 1.000: el interesado queda dispensado.
example : garantiaDispensada (eurosC 999 99) false = true := by decide
-- 1.000 euros justos ya no son «inferiores a 1.000».
example : garantiaDispensada (euros 1000) false = false := by decide
-- Y con circulación intracomunitaria no hay dispensa en ningún caso.
example : garantiaDispensada (eurosC 999 99) true = false := by decide
-- Los líquidos para cigarrillos electrónicos prestan 6.000 euros.
example : garantiaDeLiquidosParaCigarrillosElectronicos false = euros 6000 := by decide
-- Salvo que el titular sea una tienda libre de impuestos.
example : garantiaDeLiquidosParaCigarrillosElectronicos true = 0 := by decide
-- Una Administración pública titular sustituye la garantía por su compromiso.
example : modoDeCumplirLaGarantia true false = .compromisoDeLaAdministracion := by decide
-- Una tienda libre de impuestos queda exonerada.
example : modoDeCumplirLaGarantia false true = .exonerado := by decide
-- Los demás prestan la garantía.
example : modoDeCumplirLaGarantia false false = .garantiaPrestada := by decide
-- Notificada el día 100, la actualización de la garantía cabe hasta el 115.
example : ActualizacionEnPlazo 100 115 := by decide
-- Al día siguiente, no.
example : ¬ ActualizacionEnPlazo 100 116 := by decide

/-- [RIE 43.15] La dispensa exige que el importe sea inferior a 1.000 euros: si hay dispensa sin
circulación intracomunitaria, el importe está por debajo del umbral. -/
theorem la_dispensa_exige_importe_inferior_a_mil_euros (importe : Centimos)
    (h : garantiaDispensada importe false = true) : importe < euros 1000 := by
  unfold garantiaDispensada at h
  by_cases hc : decide (importe < euros 1000) = true
  · exact of_decide_eq_true hc
  · have hf : decide (importe < euros 1000) = false := by
      cases hb : decide (importe < euros 1000)
      · rfl
      · exact absurd hb hc
    rw [hf] at h
    exact absurd h (by decide)

/-- [RIE 43.3.e] La Administración pública titular nunca presta la garantía: la sustituye por el
compromiso de responder, sea o no tienda libre de impuestos. -/
theorem la_administracion_publica_sustituye_la_garantia_por_su_compromiso (esTiendaLibre : Bool) :
    modoDeCumplirLaGarantia true esTiendaLibre = .compromisoDeLaAdministracion := by
  cases esTiendaLibre <;> rfl

/-- [RIE 43.16] Las tiendas libres de impuestos no prestan los 6.000 euros de los líquidos. -/
theorem las_tiendas_libres_no_prestan_la_garantia_de_liquidos :
    garantiaDeLiquidosParaCigarrillosElectronicos true = 0 := by decide

/-! ## 6. Expedidores registrados (arts. 43.9 y 43.10) -/

-- 2.000.000 de euros de cuotas al 2,5 por 100 son 50.000: manda el mínimo de 60.000.
example :
    garantiaGlobalDelExpedidorRegistrado .bebidasDerivadas (euros 2000000) 0 = euros 60000 :=
  by decide
-- Con 3.000.000 de cuotas el 2,5 por 100 son 75.000 y supera el mínimo.
example :
    garantiaGlobalDelExpedidorRegistrado .bebidasDerivadas (euros 3000000) 0 = euros 75000 :=
  by decide
-- Los extractos tienen el mínimo excepcional de 6.000 euros.
example : garantiaGlobalDelExpedidorRegistrado .extractos (euros 1000) 0 = euros 6000 := by decide
-- La cerveza con 200.000 litros anuales tiene el mínimo reducido de 1.500.
example :
    garantiaGlobalDelExpedidorRegistrado .cerveza (euros 10000) 200000 = euros 1500 := by decide
-- Un litro más y vuelve a los 6.000.
example :
    garantiaGlobalDelExpedidorRegistrado .cerveza (euros 10000) 200001 = euros 6000 := by decide
-- Los productos intermedios cambian en los 100.000 litros.
example :
    garantiaGlobalDelExpedidorRegistrado .productosIntermedios (euros 10000) 100000 = euros 1500 :=
  by decide
example :
    garantiaGlobalDelExpedidorRegistrado .productosIntermedios (euros 10000) 100001 = euros 6000 :=
  by decide
-- El expedidor sólo de vino no presta garantía con destino interno.
example : garantiaGlobalDelExpedidorRegistrado .vinoYFermentadas (euros 1000000) 0 = 0 := by decide
-- Los hidrocarburos no tienen excepción en el apartado 9: el 2,5 por 100 de 100.000.000.
example :
    garantiaGlobalDelExpedidorRegistrado .hidrocarburos (euros 100000000) 0 = euros 2500000 :=
  by decide
-- Con destino intracomunitario, la tarifa 2.ª y el vino prestan 3.000 euros fijos.
example : garantiaDelExpedidorConDestinoIntracomunitario .tarifa2 (euros 1000) 0 = euros 3000 :=
  by decide
example :
    garantiaDelExpedidorConDestinoIntracomunitario .vinoYFermentadas (euros 1000) 0 = euros 3000 :=
  by decide
-- Con la lectura alternativa, el expedidor de vino no presta nada tampoco con ese destino.
example :
    garantiaDelExpedidorConDestinoIntracomunitario .vinoYFermentadas (euros 1000) 0
      { losExpedidoresDeVinoConDestinoIntracomunitarioPrestanTresMil := false } = 0 := by decide
-- La cerveza no es vino ni tarifa 2.ª: vuelve a la regla del apartado 9.
example :
    garantiaDelExpedidorConDestinoIntracomunitario .cerveza (euros 10000000) 0 = euros 250000 :=
  by decide

/-- [RIE 43.9.b] [RIE 43.10] El mismo expedidor de vino no presta garantía para el ámbito interno y
presta 3.000 euros para el comunitario no interno: el destino cambia la garantía. -/
theorem el_expedidor_de_vino_cambia_de_garantia_segun_el_destino (cuotas : Centimos) (litros : Nat) :
    garantiaGlobalDelExpedidorRegistrado .vinoYFermentadas cuotas litros = 0 ∧
      garantiaDelExpedidorConDestinoIntracomunitario .vinoYFermentadas cuotas litros =
        euros 3000 := by
  constructor
  · simp [garantiaGlobalDelExpedidorRegistrado, minimoGarantiaGlobalDelExpedidor]
  · simp [garantiaDelExpedidorConDestinoIntracomunitario]

/-- [RIE 43.9.b.3.º] El mínimo reducido de la cerveza dura mientras los envíos «no superen» los
200.000 litros: en el litro 200.001 se pasa al mínimo general. -/
theorem el_minimo_del_expedidor_de_cerveza_cambia_en_el_litro_doscientos_mil_uno :
    minimoGarantiaGlobalDelExpedidor .cerveza 200000 = some (euros 1500) ∧
      minimoGarantiaGlobalDelExpedidor .cerveza 200001 = some (euros 6000) := by decide

/-! ## 7. Garantía global intracomunitaria (art. 43.11) -/

-- 1.000.000 de euros por vía marítima al 1 por 1.000 son 1.000: manda el mínimo de 60.000.
example : garantiaIntracomunitaria .hidrocarburos (euros 1000000) 0 true = euros 60000 := by decide
-- Por carretera serían 25.000, también por debajo del mínimo.
example : garantiaIntracomunitaria .hidrocarburos (euros 1000000) 0 false = euros 60000 := by decide
-- 100.000.000 por vía marítima: 100.000 euros, por encima del mínimo.
example : garantiaIntracomunitaria .hidrocarburos (euros 100000000) 0 true = euros 100000 := by decide
-- Los mismos por carretera al 2,5 por 100: 2.500.000.
example : garantiaIntracomunitaria .hidrocarburos (euros 100000000) 0 false = euros 2500000 :=
  by decide
-- El vino tiene el mínimo de 1.000 euros aunque no haya base.
example : garantiaIntracomunitaria .vinoYFermentadas 0 0 false = euros 1000 := by decide
-- La tarifa 2.ª va al 1 por 100 del valor.
example : garantiaIntracomunitaria .tarifa2 (euros 100000000) 0 false = euros 1000000 := by decide
-- Y el gas natural, igual.
example : garantiaIntracomunitaria .gasNatural (euros 100000000) 0 false = euros 1000000 := by
  decide
-- Los productos intermedios con 100.000 litros tienen el mínimo de 1.500.
example :
    garantiaIntracomunitaria .productosIntermedios (euros 10000) 100000 false = euros 1500 :=
  by decide
-- Con 100.001 litros, 6.000.
example :
    garantiaIntracomunitaria .productosIntermedios (euros 10000) 100001 false = euros 6000 :=
  by decide
-- Los extractos, 6.000; el GLP, 30.000.
example : garantiaIntracomunitaria .extractos (euros 1000) 0 false = euros 6000 := by decide
example : garantiaIntracomunitaria .glp (euros 1000) 0 false = euros 30000 := by decide
-- La cerveza cambia de mínimo en los 200.000 litros.
example : garantiaIntracomunitaria .cerveza (euros 1000) 200000 false = euros 1500 := by decide
example : garantiaIntracomunitaria .cerveza (euros 1000) 200001 false = euros 6000 := by decide
-- Una bebida derivada grande con 1.000 litros ya no tiene la regla del euro por litro.
example :
    garantiaIntracomunitaria .bebidasDerivadas (euros 10000000) 100000 false = euros 250000 :=
  by decide
-- Los líquidos quedan fuera de los apartados 1 a 11, pero la tabla les aplica el mínimo general.
example : garantiaIntracomunitaria .liquidos (euros 1000000) 0 false = euros 60000 := by decide

/-- [RIE 43.11.a.2.º] La vía marítima, fluvial o por tuberías nunca eleva la garantía de los
hidrocarburos: baja el porcentaje del 2,5 por 100 al 1 por 1.000 con el mismo mínimo. -/
theorem la_via_maritima_nunca_eleva_la_garantia_de_los_hidrocarburos (base : Centimos) :
    garantiaIntracomunitaria .hidrocarburos base 0 true ≤
      garantiaIntracomunitaria .hidrocarburos base 0 false := by
  have h : aplicarPorcentaje base 100 ≤ aplicarPorcentaje base 2500 :=
    porcentaje_mayor_da_importe_mayor base (by decide)
  have hmar : garantiaIntracomunitaria .hidrocarburos base 0 true =
      max 6000000 (aplicarPorcentaje base 100) := by
    simp [garantiaIntracomunitaria, minimoGarantiaIntracomunitaria,
      porcentajeGarantiaIntracomunitaria]
  have hcarretera : garantiaIntracomunitaria .hidrocarburos base 0 false =
      max 6000000 (aplicarPorcentaje base 2500) := by
    simp [garantiaIntracomunitaria, minimoGarantiaIntracomunitaria,
      porcentajeGarantiaIntracomunitaria]
  rw [hmar, hcarretera]
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans h (Nat.le_max_right _ _)⟩

/-- [RIE 43.11.a.3.º] El vino y la tarifa 2.ª tienen mínimo de 1.000 euros y las bebidas derivadas
pequeñas no tienen mínimo en la tabla: su regla propia es el euro por litro. -/
theorem el_vino_intracomunitario_tiene_el_minimo_de_mil_euros :
    minimoGarantiaIntracomunitaria .vinoYFermentadas 0 = some (euros 1000) ∧
      minimoGarantiaIntracomunitaria .bebidasDerivadas 0 = none := by decide

/-- [RIE 43.11.a.2.º] El gas natural y la tarifa 2.ª van al 1 por 100 del valor y los hidrocarburos
por carretera al 2,5 por 100: el porcentaje depende del producto y de la vía. -/
theorem la_tarifa_dos_paga_el_uno_por_cien_y_los_hidrocarburos_por_carretera_el_dos_y_medio :
    porcentajeGarantiaIntracomunitaria .tarifa2 false = 1000 ∧
      porcentajeGarantiaIntracomunitaria .gasNatural true = 1000 ∧
        porcentajeGarantiaIntracomunitaria .hidrocarburos false = 2500 := by decide

/-! ## 8. Bebidas derivadas de hasta 25.000 litros (art. 43.11.a.3.º, último guion)

El último guion fija un **importe mínimo** —un euro por litro de alcohol puro con un mínimo de
3.000 euros— y no sustituye al 2,5 por 100 del apartado 2.º: la garantía es el mayor de los tres.
A partir de los 25.001 litros desaparece el euro por litro y vuelve el mínimo general de 60.000.
-/

-- 400.000 euros de base y 25.000 litros: el euro por litro (25.000) supera el 2,5 por 100 (10.000).
example : garantiaIntracomunitaria .bebidasDerivadas (euros 400000) 25000 false = euros 25000 :=
  by decide
-- Un litro más: fuera de la excepción, manda el mínimo general de 60.000.
example : garantiaIntracomunitaria .bebidasDerivadas (euros 400000) 25001 false = euros 60000 :=
  by decide
-- 20.000 litros dan 20.000 euros por el euro por litro.
example : garantiaDeBebidasDerivadasPequenias (euros 400000) 20000 = euros 20000 := by decide
-- Con 1.000 litros el 2,5 por 100 (10.000) sigue siendo exigible: no lo sustituye el euro por litro.
example : garantiaDeBebidasDerivadasPequenias (euros 400000) 1000 = euros 10000 := by decide
-- Sin litros, el mínimo de 3.000 euros.
example : garantiaDeBebidasDerivadasPequenias (euros 40000) 0 = euros 3000 := by decide
-- 120.000 euros de base y 3.000 litros coinciden en 3.000 euros por las tres reglas.
example : garantiaDeBebidasDerivadasPequenias (euros 120000) 3000 = euros 3000 := by decide
-- Un euro más de base y manda el 2,5 por 100: 3.025 euros.
example : garantiaDeBebidasDerivadasPequenias (euros 121000) 3000 = euros 3025 := by decide
-- Sin base, los 4.000 litros dan 4.000 euros.
example : garantiaDeBebidasDerivadasPequenias 0 4000 = euros 4000 := by decide
-- Una base grande deja muy atrás el euro por litro: 10.000.000 al 2,5 por 100 son 250.000 euros.
example :
    garantiaIntracomunitaria .bebidasDerivadas (euros 10000000) 1000 false = euros 250000 :=
  by decide

/-- [RIE 43.11.a.3.º] El 2,5 por 100 de la base del apartado 2.º sigue siendo exigible en las
bebidas derivadas pequeñas: el euro por litro es un mínimo, no un tipo sustitutivo. -/
theorem el_dos_y_medio_por_cien_sigue_siendo_exigible_en_las_bebidas_pequenias (base : Centimos)
    (litrosDeAlcoholPuro : Nat) :
    aplicarPorcentaje base 2500 ≤ garantiaDeBebidasDerivadasPequenias base litrosDeAlcoholPuro := by
  unfold garantiaDeBebidasDerivadasPequenias
  exact Nat.le_max_right _ _

/-- [RIE 43.11.a.3.º] El euro por cada litro de alcohol puro es un mínimo que se suma al juego del
2,5 por 100 y del mínimo de 3.000. -/
theorem el_euro_por_litro_de_alcohol_puro_es_un_minimo (base : Centimos)
    (litrosDeAlcoholPuro : Nat) :
    litrosDeAlcoholPuro * 100 ≤ garantiaDeBebidasDerivadasPequenias base litrosDeAlcoholPuro := by
  unfold garantiaDeBebidasDerivadasPequenias
  exact Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _)

/-- [RIE 43.11.a.3.º] La garantía de las bebidas derivadas pequeñas nunca baja de 3.000 euros, ni
con cero litros ni con base cero. -/
theorem la_garantia_de_las_bebidas_pequenias_nunca_baja_de_tres_mil_euros (base : Centimos)
    (litrosDeAlcoholPuro : Nat) :
    euros 3000 ≤ garantiaDeBebidasDerivadasPequenias base litrosDeAlcoholPuro := by
  unfold garantiaDeBebidasDerivadasPequenias
  exact Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _)

/-- [RIE 43.11.a.3.º] El umbral es de 25.000 litros: en los 25.000 rige el euro por litro y en los
25.001 se abandona esa regla y se aplica el mínimo general de 60.000 euros. -/
theorem un_litro_mas_de_veinticinco_mil_abandona_el_euro_por_litro (base : Centimos) :
    garantiaIntracomunitaria .bebidasDerivadas base 25000 false =
        garantiaDeBebidasDerivadasPequenias base 25000 ∧
      garantiaIntracomunitaria .bebidasDerivadas base 25001 false =
        max (euros 60000) (aplicarPorcentaje base 2500) := by
  constructor <;> rfl

/-- [RIE 43.11.a.3.º] Más base nunca reduce la garantía de las bebidas derivadas pequeñas: el 2,5
por 100 crece con ella y los mínimos no se mueven. -/
theorem mas_base_nunca_reduce_la_garantia_de_las_bebidas_pequenias (base1 base2 : Centimos)
    (litrosDeAlcoholPuro : Nat) (h : base1 ≤ base2) :
    garantiaDeBebidasDerivadasPequenias base1 litrosDeAlcoholPuro ≤
      garantiaDeBebidasDerivadasPequenias base2 litrosDeAlcoholPuro := by
  have hp : aplicarPorcentaje base1 2500 ≤ aplicarPorcentaje base2 2500 := by
    unfold aplicarPorcentaje
    exact Nat.div_le_div_right (Nat.mul_le_mul_right 2500 h)
  unfold garantiaDeBebidasDerivadasPequenias
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans hp (Nat.le_max_right _ _)⟩

/-! ## 9. El 50 por 100 de fabricación propia (art. 45.1)

La fábrica que recibe productos sin transformarlos conserva el régimen suspensivo si la fabricación
supone «como mínimo» el 50 por 100 del volumen de las salidas anuales; si no, ha de prestar la
garantía de los mínimos de los depósitos fiscales del art. 43.2.c).
-/

-- El 50 por 100 justo cumple: el texto dice «como mínimo».
example : alcanzaElCincuentaPorCientoDeFabricacion 5000 = true := by decide
-- El 49,99 por 100 no cumple.
example : alcanzaElCincuentaPorCientoDeFabricacion 4999 = false := by decide
-- Cumpliendo el 50 por 100 no hay garantía adicional.
example : garantiaAdicionalDeLaFabricaReceptora 5000 .hidrocarburosExceptoGLP = 0 := by decide
-- Con el 40 por 100, los 450.000 euros del depósito fiscal de hidrocarburos.
example :
    garantiaAdicionalDeLaFabricaReceptora 4000 .hidrocarburosExceptoGLP = euros 450000 := by decide
-- Los 10.000 del depósito fiscal de cerveza, al margen de la base de la fábrica.
example : garantiaAdicionalDeLaFabricaReceptora 4000 .cerveza = euros 10000 := by decide
-- La categoría genérica de hidrocarburos lleva el mínimo general de 60.000.
example : garantiaAdicionalDeLaFabricaReceptora 4000 .hidrocarburos = euros 60000 := by decide
-- El vino no tiene mínimo de depósito fiscal: la garantía adicional es cero.
example : garantiaAdicionalDeLaFabricaReceptora 4000 .vinoYFermentadas = 0 := by decide
-- Y cumpliendo el 50 por 100 tampoco hay garantía adicional en cerveza.
example : garantiaAdicionalDeLaFabricaReceptora 5000 .cerveza = 0 := by decide

/-- [RIE 45.1] El umbral del 50 por 100 es exacto y va en partes por cien mil: 5000 es el 50 por 100
y 4999 no llega. -/
theorem el_umbral_del_cincuenta_por_ciento (p : PartesPorCienMil) :
    alcanzaElCincuentaPorCientoDeFabricacion p = true ↔ 5000 ≤ p := by
  unfold alcanzaElCincuentaPorCientoDeFabricacion
  constructor
  · intro h
    exact of_decide_eq_true h
  · intro h
    exact decide_eq_true h

/-- [RIE 45.1] Si no se alcanza el 50 por 100, la garantía adicional es exactamente el mínimo que el
art. 43.3.c fija para el depósito fiscal de esa categoría, sin depender de la base de la fábrica. -/
theorem la_fabrica_que_no_alcanza_el_cincuenta_por_ciento_presta_el_minimo_del_deposito
    (p : PartesPorCienMil) (c : Categoria) (m : Centimos)
    (hp : alcanzaElCincuentaPorCientoDeFabricacion p = false)
    (hm : minimoGarantia .depositoFiscal c = some m) :
    garantiaAdicionalDeLaFabricaReceptora p c = m := by
  unfold garantiaAdicionalDeLaFabricaReceptora
  split
  · next h => rw [hp] at h; exact absurd h (by decide)
  · rw [hm]
    rfl

/-- [RIE 45.1] [RIE 43.3.c.9.º] La fábrica que recibe vino no presta garantía adicional ni
incumpliendo el 50 por 100: el mínimo de los depósitos fiscales de vino no es exigible. -/
theorem la_fabrica_de_vino_no_presta_garantia_adicional_ni_incumpliendo_el_cincuenta
    (p : PartesPorCienMil) : garantiaAdicionalDeLaFabricaReceptora p .vinoYFermentadas = 0 := by
  unfold garantiaAdicionalDeLaFabricaReceptora
  split <;> rfl

/-- [RIE 45.1] Un punto por debajo del 50 por 100 ya habilita la garantía adicional: en
hidrocarburos, 4999 partes por cien mil cuestan 450.000 euros y 5000, nada. -/
theorem un_punto_por_debajo_del_cincuenta_por_ciento_habilita_la_garantia_adicional :
    garantiaAdicionalDeLaFabricaReceptora 4999 .hidrocarburosExceptoGLP = euros 450000 ∧
      garantiaAdicionalDeLaFabricaReceptora 5000 .hidrocarburosExceptoGLP = 0 := by decide

/-! ## 10. Garantía global ante una sola oficina gestora (art. 45.2) -/

-- Una garantía de 10.000 euros cubre tres establecimientos de 1.000, 2.000 y 3.000.
example : GarantiaGlobalSuficiente (euros 10000) [euros 1000, euros 2000, euros 3000] := by decide
-- No cubre uno de 20.000.
example : ¬ GarantiaGlobalSuficiente (euros 10000) [euros 1000, euros 20000] := by decide
-- Sin establecimientos, cualquier garantía basta.
example : GarantiaGlobalSuficiente (euros 10000) [] := by decide
-- Y con dos establecimientos que caben justos, también.
example : GarantiaGlobalSuficiente (euros 5000) [euros 5000, euros 5000] := by decide

/-- [RIE 45.2] Una garantía global suficiente cubre cada establecimiento: si alguno la supera, no
responde de todos y no sirve para el artículo 45.2. -/
theorem una_garantia_global_suficiente_cubre_cada_establecimiento (garantiaGlobal g : Centimos)
    (gs : List Centimos) (hs : GarantiaGlobalSuficiente garantiaGlobal gs) (hm : g ∈ gs) :
    g ≤ garantiaGlobal := by
  unfold GarantiaGlobalSuficiente at hs
  exact of_decide_eq_true ((List.all_eq_true.mp hs) g hm)

/-- [RIE 45.2] Sin establecimientos no hay nada que garantizar: la condición se cumple siempre. -/
theorem sin_establecimientos_cualquier_garantia_global_basta (garantiaGlobal : Centimos) :
    GarantiaGlobalSuficiente garantiaGlobal [] := by rfl

/-! ## 11. Pérdidas admisibles (arts. 1.12 y 15) -/

-- El 1,5 por 100 de 1.000 litros son 15 litros.
example : perdidaAdmisible 1000 1500 = 15 := by decide
-- El 6 por 100 de 1.000 litros son 60.
example : perdidaAdmisible 1000 6000 = 60 := by decide
-- Pero el 6 por 100 de 999 litros son 59,94: se truncan a 59.
example : perdidaAdmisible 999 6000 = 59 := by decide
-- Por eso 60 litros perdidos sobre 999 exceden del porcentaje.
example : ExcedeElPorcentaje 999 60 6000 := by decide
-- Y los mismos 60 sobre 1.000 no.
example : ¬ ExcedeElPorcentaje 1000 60 6000 := by decide
-- El exceso de un litro se considera bien fabricado y salido ([RIE 15.1]).
example : cantidadSujetaPorExceso 999 60 6000 = 1 := by decide
-- Sin exceso no hay cantidad que sujetar.
example : cantidadSujetaPorExceso 1000 60 6000 = 0 := by decide
-- De 80 litros perdidos con un 6 por 100 admisible, 20 se sujetan.
example : cantidadSujetaPorExceso 1000 80 6000 = 20 := by decide
-- 30 días de un trimestre de 91 dan 1978 partes por cien mil (el 6 por 100 prorrateado).
example : porcentajeProporcionalALosDias 6000 30 91 = 1978 := by decide
-- El primer día de un trimestre de 90 días da 5 partes por cien mil.
example : porcentajeProporcionalALosDias 500 1 90 = 5 := by decide
-- Y con un porcentaje pequeño, el primer día no da ni una parte por cien mil.
example : porcentajeProporcionalALosDias 50 1 90 = 0 := by decide
-- Las pérdidas no consignadas se tienen por no habidas ([RIE 15.5]).
example : perdidasConsignadas false 500 = 0 := by decide
-- Consignadas, cuentan.
example : perdidasConsignadas true 500 = 500 := by decide
-- La cocción de una fábrica de cerveza de 10.000 hectólitros va al 5,9 por 100.
example : porcentajeCerveza 10000 false .coccion = some 5900 := by decide
-- La de 5.000 entra en la tabla reducida: 6 por 100.
example : porcentajeCerveza 5000 false .coccion = some 6000 := by decide
-- Y la pequeña no tiene porcentaje por proceso de envasado.
example : porcentajeCerveza 5000 false .envasadoEnBarriles = none := by decide
-- El almacenamiento del vino en madera sin revestir sube al 1,5 por 100.
example : porcentajeVino true .almacenamiento = 1500 := by decide
-- En otro envase, al 0,5.
example : porcentajeVino false .almacenamiento = 500 := by decide
-- La fermentación de sustancias azucaradas admite el 10 por 100.
example : porcentajeAlcohol false .fermentacionDeSustanciasAzucaradas = 10000 := by decide
-- El añejamiento en madera sin revestir, el 1,5 por 100.
example : porcentajeAlcohol true .elaboracionPorAniejamiento = 1500 := by decide
-- El 10 por 100 de 200 litros son 20 litros admisibles.
example : perdidaAdmisible 200 10000 = 20 := by decide
-- La fábrica que destila orujos admite 30 litros por rectificación y 50 por destilación.
example : perdidasAdmisiblesDeOrujos {} 1000 = 80 := by decide
-- Con la lectura alternativa, la rectificación también va al 5 por 100: 100 litros.
example :
    perdidasAdmisiblesDeOrujos { elCincoPorCientoDeOrujosSustituyeSoloAlDeDestilacion := false }
      1000 = 100 := by decide

/-- [RIE 1.12] Las pérdidas admisibles nunca superan lo entrado mientras el porcentaje no pase del
100 por 100: la garantía de que el porcentaje se aplica sobre la entrada y no al revés. -/
theorem las_perdidas_admisibles_nunca_superan_lo_entrado (entrada : Nat) (p : PorcentajePerdidas)
    (hp : p ≤ 100000) : perdidaAdmisible entrada p ≤ entrada := by
  unfold perdidaAdmisible
  calc entrada * p / 100000 ≤ entrada * 100000 / 100000 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left entrada hp)
    _ = entrada := Nat.mul_div_cancel entrada (by decide)

/-- [RIE 1.12] Un porcentaje mayor admite más pérdidas sobre la misma entrada. -/
theorem un_porcentaje_mayor_admite_mas_perdidas (entrada : Nat) {p q : PorcentajePerdidas}
    (h : p ≤ q) : perdidaAdmisible entrada p ≤ perdidaAdmisible entrada q := by
  unfold perdidaAdmisible
  exact Nat.div_le_div_right (Nat.mul_le_mul_left entrada h)

/-- [RIE 15.1] Más pérdida nunca reduce la cantidad que se sujeta: lo sujeto es lo perdido menos lo
admisible. -/
theorem mas_perdida_nunca_reduce_la_cantidad_sujeta (entrada : Nat) (p : PorcentajePerdidas)
    {l1 l2 : Nat} (h : l1 ≤ l2) :
    cantidadSujetaPorExceso entrada l1 p ≤ cantidadSujetaPorExceso entrada l2 p := by
  unfold cantidadSujetaPorExceso
  exact Nat.sub_le_sub_right h _

/-- [RIE 15.1] Perder exactamente el porcentaje reglamentario no es excederlo: el exceso empieza en
el litro siguiente. -/
theorem la_perdida_justa_en_el_porcentaje_no_excede (entrada : Nat) (p : PorcentajePerdidas) :
    ¬ ExcedeElPorcentaje entrada (perdidaAdmisible entrada p) p := by
  unfold ExcedeElPorcentaje
  omega

/-- [RIE 15.1] Un litro más de la pérdida admisible ya es exceso y se considera bien fabricado y
salido. -/
theorem un_litro_mas_de_la_perdida_admisible_excede (entrada : Nat) (p : PorcentajePerdidas) :
    ExcedeElPorcentaje entrada (perdidaAdmisible entrada p + 1) p := by
  unfold ExcedeElPorcentaje
  omega

/-- [RIE 15.1] La cantidad sujeta por exceso nunca supera lo perdido: no se sujeta más de lo que
falta. -/
theorem el_exceso_nunca_supera_lo_perdido (entrada perdida : Nat) (p : PorcentajePerdidas) :
    cantidadSujetaPorExceso entrada perdida p ≤ perdida := by
  unfold cantidadSujetaPorExceso
  exact Nat.sub_le _ _

/-- [RIE 15.4] El porcentaje proporcional crece con los días transcurridos del trimestre: la
pérdida admisible de enero no es la del trimestre entero. -/
theorem el_porcentaje_proporcional_crece_con_los_dias (p diasDelTrimestre : Nat) {d1 d2 : Nat}
    (h : d1 ≤ d2) :
    porcentajeProporcionalALosDias p d1 diasDelTrimestre ≤
      porcentajeProporcionalALosDias p d2 diasDelTrimestre := by
  unfold porcentajeProporcionalALosDias
  exact Nat.div_le_div_right (Nat.mul_le_mul_left p h)

/-! ## 12. Autoliquidación a cero de gas natural por sustituto y periodos (arts. 44.1 y 44.3) -/

-- En el gas natural declara quien es sustituto del contribuyente, aunque la cuota sea cero.
example : debeAutoliquidarSinCuota .sustitutoDelContribuyente = true := by decide
-- El contribuyente sustituido no está obligado a declarar a cero.
example : debeAutoliquidarSinCuota .contribuyente = false := by decide
-- El depositario autorizado sí declara en los periodos sin cuota.
example : debeAutoliquidarSinCuota .depositarioAutorizado = true := by decide
-- Sin cambio de tipos hay una autoliquidación por periodo.
example : autoliquidacionesPorCambioDeTipos 0 = 1 := by decide
-- Con cuatro tramos de tipo distinto, cuatro autoliquidaciones.
example : autoliquidacionesPorCambioDeTipos 4 = 4 := by decide
-- Tres establecimientos y doce meses dan 36 declaraciones ([RIE 44.5]).
example : declaracionesPorEstablecimientoYPeriodo 3 12 = 36 := by decide
-- Los hidrocarburos liquidan por meses.
example : periodoDeLiquidacion .hidrocarburos = some .mensual := by decide
-- La cerveza no tiene periodo en el Reglamento tras la Ley 7/2024: la laguna del art. 44.3.
example : periodoDeLiquidacion .cerveza = none := by decide
-- El plazo de presentación es de veinte días naturales.
example : diasDePlazoDePresentacion .mensual = 20 := by decide
-- Fin de mes el día 31: el vencimiento cae el 51.
example : vencimientoDeLaAutoliquidacion 31 = 51 := by decide
-- Presentar el 51 está en plazo; el 52, no.
example : PresentadaEnPlazo 31 51 := by decide
example : ¬ PresentadaEnPlazo 31 52 := by decide
-- El carbón liquida por trimestres naturales ([RIE 140.3]).
example : periodoDeLiquidacionDelCarbon = .trimestral := by decide
-- La electricidad sigue el periodo del IVA: 6.010.121,04 euros justos son trimestrales.
example : periodoDeIVAPorVolumen (eurosC 6010121 4) = .trimestral := by decide
-- Un céntimo más y pasa a mensual ([RIE 147.3]).
example : periodoDeIVAPorVolumen (eurosC 6010121 5) = .mensual := by decide
-- Los contribuyentes del art. 96.3 de la Ley liquidan por año natural.
example : periodoDeLosContribuyentesDelArticulo96Tres = .anual := by decide

/-- [RIE 44.1] Sólo el contribuyente sustituido queda fuera de la declaración a cero: el depositario
autorizado y, en el gas natural, el sustituto están obligados a declarar aunque no haya cuota. -/
theorem solo_el_contribuyente_queda_fuera_de_la_declaracion_a_cero (o : ObligadoALiquidar) :
    debeAutoliquidarSinCuota o = false ↔ o = .contribuyente := by
  cases o <;> simp [debeAutoliquidarSinCuota]

/-- [RIE 44.1] El sustituto del contribuyente del gas natural declara cada mes aunque la cuota sea
cero: el periodo mensual del art. 44.3.a y el plazo de veinte días van con esa obligación. -/
theorem el_sustituto_del_gas_natural_declara_cada_mes_aunque_no_haya_cuota :
    debeAutoliquidarSinCuota .sustitutoDelContribuyente = true ∧
      periodoDeLiquidacion .hidrocarburos = some .mensual ∧
        diasDePlazoDePresentacion .mensual = 20 := by decide

/-- [RIE 44.3] El plazo de presentación es de veinte días naturales en los tres periodos. -/
theorem el_plazo_de_presentacion_es_el_mismo_en_los_tres_periodos :
    diasDePlazoDePresentacion .mensual = 20 ∧
      diasDePlazoDePresentacion .trimestral = 20 ∧
        diasDePlazoDePresentacion .anual = 20 := by decide

/-- [RIE 44.1] Con un tramo por cada tipo distinto hay una autoliquidación por tramo: no se suman
los tipos en una sola declaración. -/
theorem con_un_tramo_de_cada_tipo_hay_una_autoliquidacion_por_tramo (tramos : Nat)
    (h : 1 ≤ tramos) : autoliquidacionesPorCambioDeTipos tramos = tramos := by
  unfold autoliquidacionesPorCambioDeTipos
  exact Nat.max_eq_right h

/-! ## 13. Devoluciones (arts. 6 a 9) -/

-- Si la cuota es determinable, se devuelve la soportada.
example : cuotaADevolver (euros 1210) (euros 1200) true = euros 1210 := by decide
-- Si no, la del tipo vigente tres meses antes.
example : cuotaADevolver (euros 1210) (euros 1200) false = euros 1200 := by decide
-- A los cuatro años de 365 días la liquidación provisional es definitiva.
example : liquidacionDeLaDevolucionEsDefinitiva 365 0 1460 false = true := by decide
-- Un día antes, todavía no.
example : liquidacionDeLaDevolucionEsDefinitiva 365 0 1459 false = false := by decide
-- Con años de 366 días el plazo se corre al 1464: el 1463 no basta.
example : liquidacionDeLaDevolucionEsDefinitiva 366 0 1463 false = false := by decide
-- Comprobada por la Inspección, es definitiva de inmediato.
example : liquidacionDeLaDevolucionEsDefinitiva 365 0 0 true = true := by decide
-- Los procedimientos del art. 6.7 resuelven en seis meses.
example : plazoDeResolucion .exportacion = Plazo.meses 6 := by decide
-- El reenvío a fábrica tiene siete días ([RIE 6.8]).
example : plazoDeResolucion .reenvioAFabricaODepositoFiscal = Plazo.dias 7 := by decide
-- La determinación del importe, seis meses.
example : plazoDeResolucion .determinacionDelImporteDeLaCuota = Plazo.meses 6 := by decide
-- Y el pago al solicitante, un mes.
example : plazoDeResolucion .pagoDelImporteAlSolicitante = Plazo.meses 1 := by decide
-- El silencio de la devolución por exportación la deja desestimada.
example : sentidoDelSilencio .exportacion = some .desestimada := by decide
-- El del reenvío lo entiende autorizado.
example : sentidoDelSilencio .reenvioAFabricaODepositoFiscal = some .estimada := by decide
-- El de la determinación del importe toma los datos del interesado.
example :
    sentidoDelSilencio .determinacionDelImporteDeLaCuota = some .elImporteDeLosDatosDelInteresado :=
  by decide
-- El mes del pago no tiene silencio previsto.
example : sentidoDelSilencio .pagoDelImporteAlSolicitante = none := by decide
-- Las cuotas del art. 22 de la Ley no entran en la solicitud de exportación ([RIE 7.2]).
example : admiteLaSolicitud (some .articulo22) = false := by decide
-- Las demás, sí.
example : admiteLaSolicitud none = true := by decide
-- La agrupación de exportaciones se presenta hasta el día séptimo del mes siguiente.
example : AgrupacionDeExportacionesEnPlazo 31 38 := by decide
-- El octavo ya no.
example : ¬ AgrupacionDeExportacionesEnPlazo 31 39 := by decide
-- Y nunca antes de acabar el mes.
example : ¬ AgrupacionDeExportacionesEnPlazo 31 30 := by decide
-- La solicitud trimestral de los envíos garantizados, en los veinte primeros días ([RIE 9.5]).
example : SolicitudTrimestralEnPlazo 90 110 := by decide
-- El día veintiuno, fuera.
example : ¬ SolicitudTrimestralEnPlazo 90 111 := by decide
-- Los documentos de las devoluciones se conservan cuatro años ([RIE 9.7]).
example : aniosDeConservacionDeLaDocumentacion = 4 := by decide

/-- [RIE 6.8] El reenvío es el único procedimiento de devolución que el silencio entiende estimado:
en los demás, seis meses sin resolución desestiman o dejan el importe en los datos del interesado. -/
theorem el_reenvio_es_el_unico_procedimiento_que_se_entiende_estimado
    (p : ProcedimientoDeDevolucion) (h : sentidoDelSilencio p = some .estimada) :
    p = .reenvioAFabricaODepositoFiscal := by
  cases p <;> simp [sentidoDelSilencio] at h ⊢

/-- [RIE 6.8] El pago al solicitante es el único plazo del art. 6.8 sin silencio previsto: el texto
no dice qué ocurre si el depositario no hace efectivo el importe en el mes. -/
theorem el_pago_al_solicitante_es_el_unico_plazo_sin_silencio (p : ProcedimientoDeDevolucion)
    (h : sentidoDelSilencio p = none) : p = .pagoDelImporteAlSolicitante := by
  cases p <;> simp [sentidoDelSilencio] at h ⊢

/-- [RIE 6.7] Los seis procedimientos del apartado 7 resuelven en seis meses, y el mismo plazo tiene
la determinación del importe del art. 6.8. -/
theorem los_procedimientos_del_apartado_siete_resuelven_en_seis_meses :
    plazoDeResolucion .suministroDeCarburantes = Plazo.meses 6 ∧
      plazoDeResolucion .exportacion = Plazo.meses 6 ∧
        plazoDeResolucion .envioAlAmbitoComunitarioNoInterno = Plazo.meses 6 ∧
          plazoDeResolucion .alcoholEnProcesosIndustriales = Plazo.meses 6 ∧
            plazoDeResolucion .hidrocarburosEnCiertosUsos = Plazo.meses 6 ∧
              plazoDeResolucion .recicladoODestruccionDeTabaco = Plazo.meses 6 := by decide

/-- [RIE 6.3] Cumplidos los cuatro años desde la operación, la liquidación provisional es definitiva
sin necesidad de comprobación. -/
theorem pasados_los_cuatro_anios_la_liquidacion_provisional_es_definitiva
    (diasPorAnio : DiasPorAnio) (fecha hoy : Dia) (h : fecha + 4 * diasPorAnio ≤ hoy) :
    liquidacionDeLaDevolucionEsDefinitiva diasPorAnio fecha hoy false = true := by
  unfold liquidacionDeLaDevolucionEsDefinitiva
  have hd : decide (fecha + 4 * diasPorAnio ≤ hoy) = true := decide_eq_true h
  simp [hd]

/-- [RIE 9.5] La solicitud trimestral no admite presentarla pasados los veinte primeros días del mes
siguiente al trimestre. -/
theorem la_solicitud_trimestral_no_admite_el_dia_veintiuno (finDelTrimestre presentacion : Dia)
    (h : finDelTrimestre + 20 < presentacion) :
    ¬ SolicitudTrimestralEnPlazo finDelTrimestre presentacion := by
  rintro ⟨_, h2⟩
  exact absurd h2 (Nat.not_le.mpr h)

end LeyEspanola.Pruebas.AdversarialesRIE
