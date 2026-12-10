import LeyEspanola.OtrosTributos.ImpuestoComplementario

/-!
# Pruebas adversariales del Impuesto Complementario (Ley 7/2024) — Pilar 2

Casos límite y propiedades de seguridad sobre
`LeyEspanola/OtrosTributos/ImpuestoComplementario.lean`, el módulo que formaliza el Impuesto
Complementario de la Ley 7/2024 (`BOE-A-2024-26694`, consolidado a 25/11/2026). Los casos se
escriben contra el texto del BOE y no copiando los `example` del módulo probado: se busca la
frontera exacta —el período que queda en los 750 millones y el que queda un céntimo por debajo, el
tipo efectivo que llega justo al 15 por ciento y el que se queda en el 14,999999, el año de la tabla
transitoria en que el porcentaje baja ochenta puntos básicos y no veinte, la media de ingresos que
queda exactamente en diez millones— y la propiedad que debe valer para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola/OtrosTributos/Tipos.lean`.

Criterio de las fronteras: el texto dice «igual o superior a 750 millones» ([LIC 6.1]), «inferior
al tipo impositivo mínimo» ([LIC 1.1], [LIC 4.1], [LIC 24.2]), «por debajo de 10 millones»
([LIC 33.1.a]) e «inferior a un 1 millón» ([LIC 33.1.b]). El umbral de la cifra de negocios lleva
dentro el valor exacto —750 millones computan— y los otros tres lo dejan fuera: diez millones de
ingresos medios, un millón de resultado medio y un tipo efectivo del 15,0000 por ciento no excluyen
ni gravan.

Los nombres se citan sin cualificar porque este fichero importa un solo módulo sustantivo.

Cobertura: comprobaciones `example ... := by decide` y teoremas de regresión en seis bloques:

1. Umbral de 750 millones en **dos de los cuatro** períodos inmediatamente anteriores (art. 6.1):
   el valor exacto del umbral, el céntimo que lo deja fuera, la anualización de los períodos que no
   duran doce meses —seis meses con 375 millones computan, con un céntimo menos no— y la
   irrelevancia del orden de los cuatro períodos.
2. Tipo impositivo efectivo y **tipo mínimo del 15 por ciento** (arts. 5, 22, 23 y 24.2): la frontera
   de los 1500 puntos básicos, el tipo de gravamen truncado en cero, la diferencia entre la
   truncatura del modelo y el redondeo a cuatro decimales que manda el texto, y la cuota completa de
   una jurisdicción.
3. **Exclusión por sustancia económica** (art. 14 y DT 2.ª): la tabla transitoria recorrida año a año
   desde el período que empieza en 2024 hasta el que empieza en 2034, con la fila del año anterior
   —el «desplazamiento» de la [LIC DT2.1]—, el salto de ochenta puntos básicos del año 2030 y la
   suma por jurisdicción de las entidades.
4. Exclusión ***de minimis*** (art. 33): las dos medias, el millón exacto y el diez millones
   exactos, las dos lecturas del resultado negativo y el cómputo sobre el período en curso y los dos
   anteriores.
5. **Modalidades** nacional, primaria y secundaria (arts. 6, 24, 25, 26, 27, 28 y 29): quién es
   contribuyente de cada una, el reparto 50/50 del secundario, la compensación del primario y la no
   exigibilidad temporal de la DT 6.ª.
6. **Plazos de la DT 5.ª** (arts. 47.6 y 50.1 y DT 5.ª): los dieciocho meses más veinticinco días
   del período de transición frente a los quince más veinticinco del ordinario, y las sanciones
   formales que cuelgan de las mismas fechas.

## Observaciones

* El modelo trunca el tipo efectivo a puntos básicos enteros, mientras que el [LIC 22.1] manda
  redondearlo a cuatro decimales. El caso del bloque 2 —14.999.999 € de impuestos cubiertos sobre
  100.000.000 € de ganancias admisibles netas, un 14,999999 por ciento— lo deja a la vista: el texto
  redondea al 15,0000 por ciento y no hay tipo de gravamen, y el modelo trunca a 1499 puntos básicos
  y grava uno, es decir, 10.000 € sobre una base de cien millones.
  Fuente: [LIC 22.1], segundo párrafo; [LIC 23]; el docstring de
  `LeyEspanola/OtrosTributos/ImpuestoComplementario.lean`.
* `importeAnualizado` divide entre los meses del período: con `meses := 0` el cociente es cero y el
  período no computa aunque su cifra de negocios sea de mil millones. La ley no conoce períodos de
  cero meses —el [LIC 31] los hace coincidir con el ejercicio económico o con el año natural—, de
  modo que es un dato imposible; se comprueba para dejar constancia de que el modelo no lo rechaza.
  Fuente: [LIC 6.1], [LIC 31].
* La tabla de la DT 2.ª se indexa por el año natural en que **empieza** el período y toma la fila del
  año anterior: el período que empieza en 2024 lleva el 10 y el 8 por ciento, el de 2025 el 9,8 y el
  7,8, y desde el que empieza en 2034 rige el 5 por ciento general. El modelo no distingue el día del
  inicio, que es la simplificación que declara su docstring.
  Fuente: [LIC DT2.1], [LIC DT2.2], [LIC DF22].
-/

namespace LeyEspanola.Pruebas.AdversarialesPilar2

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.ImpuestoComplementario

/-! ## 1. El umbral de 750 millones en dos de los cuatro períodos (art. 6.1) -/

/-- [LIC 6.1] Una cifra de negocios de exactamente 750 millones computa al umbral: el precepto dice
«igual o superior». -/
example : ComputaAlUmbral { ingresos := euros 750000000 } := by decide

/-- [LIC 6.1] Un céntimo menos deja el período fuera del umbral. -/
example : ¬ ComputaAlUmbral { ingresos := euros 750000000 - 1 } := by decide

/-- [LIC 6.1] Un período sin cifra de negocios no computa. -/
example : ¬ ComputaAlUmbral { ingresos := 0 } := by decide

/-- [LIC 6.1] Dos períodos en el umbral y dos sin cifra de negocios: computan dos de los cuatro y el
grupo está sujeto. -/
example : AlcanzaElUmbral (cuatroPeriodos (euros 750000000) (euros 750000000) 0 0) := by decide

/-- [LIC 6.1] Cuatro períodos un céntimo por debajo del umbral no sujetan al grupo. -/
example : ¬ AlcanzaElUmbral (cuatroPeriodos (euros 750000000 - 1) (euros 750000000 - 1)
    (euros 750000000 - 1) (euros 750000000 - 1)) := by decide

/-- [LIC 6.1] Un solo período de los cuatro no sujeta: la regla pide dos. -/
example : ¬ AlcanzaElUmbral (cuatroPeriodos (euros 750000000) 0 0 0) := by decide

/-- [LIC 6.1] Los dos últimos de los cuatro también sujetan. -/
example : AlcanzaElUmbral (cuatroPeriodos 0 0 (euros 750000000) (euros 750000000)) := by decide

/-- [LIC 6.1] Dos períodos alternos, intercalados con otros que no computan, siguen sujetando. -/
example : AlcanzaElUmbral (cuatroPeriodos (euros 750000000) 0 (euros 750000000) 0) := by decide

/-- [LIC 6.1] Cuatro períodos por encima del umbral: computan los cuatro. -/
example : NumeroQueComputan (cuatroPeriodos (euros 750000000) (euros 800000000) (euros 900000000)
    (euros 1000000000)) = 4 := by decide

/-- [LIC 6.1] Tres por encima y uno por debajo: computan tres. -/
example : NumeroQueComputan (cuatroPeriodos (euros 750000000 - 1) (euros 800000000)
    (euros 900000000) (euros 1000000000)) = 3 := by decide

/-- [LIC 6.1] Dos en el umbral y dos por debajo: computan exactamente dos. -/
example : NumeroQueComputan (cuatroPeriodos (euros 750000000) (euros 750000000 - 1)
    (euros 750000000) (euros 750000000 - 1)) = 2 := by decide

/-- [LIC 6.1] La anualización no altera un período de doce meses. -/
example : importeAnualizado (euros 800000000) 12 = euros 800000000 := by decide

/-- [LIC 6.1] Un período de seis meses con 375 millones se anualiza exactamente a 750. -/
example : importeAnualizado (euros 375000000) 6 = euros 750000000 := by decide

/-- [LIC 6.1] Un período de seis meses con 374.999.999 € anualiza a 749.999.998 € y no computa. -/
example : ¬ ComputaAlUmbral { ingresos := euros 374999999, meses := 6 } := by decide

/-- [LIC 6.1] Un período de seis meses con 375 millones computa: la anualización lo lleva al umbral
exacto. -/
example : ComputaAlUmbral { ingresos := euros 375000000, meses := 6 } := by decide

/-- [LIC 6.1] Un período de tres meses con 187,5 millones se anualiza a 750 y computa. -/
example : ComputaAlUmbral { ingresos := euros 187500000, meses := 3 } := by decide

/-- [LIC 6.1] Un período de un mes con 62,5 millones se anualiza a 750 y computa. -/
example : ComputaAlUmbral { ingresos := euros 62500000, meses := 1 } := by decide

/-- [LIC 6.1] Un período de veinticuatro meses con 1.500 millones se anualiza a 750 y computa. -/
example : ComputaAlUmbral { ingresos := euros 1500000000, meses := 24 } := by decide

/-- [LIC 6.1] El mismo período con un céntimo menos anualiza a 749.999.999,99 € y no computa. -/
example : ¬ ComputaAlUmbral { ingresos := euros 1500000000 - 1, meses := 24 } := by decide

/-- [LIC 6.1] Un período de dieciocho meses con 1.125 millones se anualiza a 750 y computa. -/
example : ComputaAlUmbral { ingresos := euros 1125000000, meses := 18 } := by decide

/-- [LIC 6.1] El ajuste proporcional se aplica a la cifra de negocios: 500 millones en ocho meses son
750 al año. -/
example : PeriodoPrevio.importeAjustado { ingresos := euros 500000000, meses := 8 } =
    euros 750000000 := by decide

/-- [LIC 6.1] Con tres períodos previos bastan dos que computen. -/
example : AlcanzaElUmbral [{ ingresos := euros 800000000 }, { ingresos := euros 750000000 },
    { ingresos := euros 1 }] := by decide

/-- [LIC 6.1] Cuatro períodos de 700 millones no sujetan: el período en curso no entra en el cómputo
y los cuatro anteriores están por debajo del umbral. -/
example : ¬ AlcanzaElUmbral (cuatroPeriodos (euros 700000000) (euros 700000000) (euros 700000000)
    (euros 700000000)) := by decide

/-- [LIC 6.1] Un período de cero meses se anualiza a nada: el modelo divide entre `meses` y el
cociente es cero. Es un dato imposible para la ley, que no conoce períodos de duración nula. -/
example : importeAnualizado (euros 1000000000) 0 = 0 := by decide

/-- [LIC 6.1] Por lo mismo, ese período de cero meses no computa ni con una cifra de negocios de mil
millones. -/
example : ¬ ComputaAlUmbral { ingresos := euros 1000000000, meses := 0 } := by decide

/-- [LIC 6.1] El umbral se alcanza con dos períodos que computen, estén donde estén en la lista de
los períodos inmediatamente anteriores. -/
theorem dos_periodos_que_computen_sujetan (previos posteriores : List PeriodoPrevio)
    (p q : PeriodoPrevio) (hp : ComputaAlUmbral p) (hq : ComputaAlUmbral q) :
    AlcanzaElUmbral (previos ++ p :: q :: posteriores) := by
  unfold AlcanzaElUmbral NumeroQueComputan
  simp [hp, hq] <;> omega

/-- [LIC 6.1] Un solo período no alcanza el umbral, por alta que sea su cifra de negocios: la regla
pide dos períodos. -/
theorem un_solo_periodo_no_alcanza_el_umbral (p : PeriodoPrevio) : ¬ AlcanzaElUmbral [p] := by
  intro hcontra
  have hle : NumeroQueComputan [p] ≤ 1 := by
    unfold NumeroQueComputan
    have hfiltro := List.length_filter_le (fun r => decide (ComputaAlUmbral r)) [p]
    simpa using hfiltro
  unfold AlcanzaElUmbral at hcontra
  omega

/-- [LIC 6.1] El ajuste proporcional no toca los períodos de doce meses. -/
theorem la_anualizacion_no_altera_doce_meses (ingresos : Centimos) :
    importeAnualizado ingresos 12 = ingresos := by
  unfold importeAnualizado
  exact Nat.mul_div_left ingresos (by decide : 0 < 12)

/-- [LIC 6.1] Un período de duración nula no computa nunca: la anualización lo reduce a cero. -/
theorem un_periodo_de_cero_meses_no_computa (ingresos : Centimos) :
    ¬ ComputaAlUmbral { ingresos := ingresos, meses := 0 } := by
  unfold ComputaAlUmbral PeriodoPrevio.importeAjustado importeAnualizado umbralDeLaCifraDeNegocios
    euros
  simp

/-- [LIC 6.1] Sin el umbral no hay sujeto pasivo: la cifra de negocios es condición necesaria de la
sujeción, no un dato que se pueda suplir con la residencia en España. -/
theorem sin_umbral_no_hay_sujeto_pasivo (e : Entidad) (periodos : List PeriodoPrevio)
    (h : ¬ AlcanzaElUmbral periodos) : ¬ EsSujetoPasivo e periodos := by
  intro hcontra
  exact h hcontra.2.2

/-! ## 2. Tipo efectivo y tipo mínimo del 15 por ciento (arts. 5, 22, 23 y 24.2) -/

/-- [LIC 5] Punto 43: el tipo impositivo mínimo son 1500 puntos básicos. -/
example : tipoImpositivoMinimo = 1500 := by decide

/-- [LIC 1.1] [LIC 4.1] Un tipo efectivo de 1499 puntos básicos deja la renta gravada. -/
example : RentaGravada (euros 1) 1499 := by decide

/-- [LIC 1.1] Un tipo efectivo de exactamente el 15 por ciento no deja renta que gravar. -/
example : ¬ RentaGravada (euros 1) 1500 := by decide

/-- [LIC 1.1] Un tipo efectivo nulo deja gravada toda la renta positiva. -/
example : RentaGravada (euros 1) 0 := by decide

/-- [LIC 1.1] Sin renta positiva no hay hecho imponible, por bajo que sea el tipo. -/
example : ¬ RentaGravada 0 1499 := by decide

/-- [LIC 4.1] Una renta de un millón con un tipo efectivo del 14,99 por ciento está gravada. -/
example : RentaGravada (euros 1000000) 1499 := by decide

/-- [LIC 22.1] Quince millones de impuestos sobre cien millones de ganancias dan el 15 por ciento
exacto. -/
example : tipoImpositivoEfectivo (euros 15000000) (euros 100000000) = some 1500 := by decide

/-- [LIC 22.1] Un céntimo menos de impuestos deja el tipo efectivo en 1499 puntos básicos. -/
example : tipoImpositivoEfectivo (euros 15000000 - 1) (euros 100000000) = some 1499 := by decide

/-- [LIC 22.1] Un céntimo más de impuestos mantiene el tipo en 1500 puntos básicos. -/
example : tipoImpositivoEfectivo (euros 15000000 + 1) (euros 100000000) = some 1500 := by decide

/-- [LIC 22.1] Sin impuestos cubiertos el tipo efectivo es cero. -/
example : tipoImpositivoEfectivo 0 (euros 1000000) = some 0 := by decide

/-- [LIC 22.1] Unos impuestos del doble de las ganancias dan un tipo del 200 por ciento. -/
example : tipoImpositivoEfectivo (euros 200000000) (euros 100000000) = some 20000 := by decide

/-- [LIC 23] Un tipo efectivo de 1499 puntos básicos deja un punto básico de tipo de gravamen. -/
example : tipoDeGravamen (some 1499) = 1 := by decide

/-- [LIC 23] Un tipo efectivo del 15 por ciento no deja tipo de gravamen. -/
example : tipoDeGravamen (some 1500) = 0 := by decide

/-- [LIC 23] Sin impuestos cubiertos el tipo de gravamen es el 15 por ciento entero. -/
example : tipoDeGravamen (some 0) = 1500 := by decide

/-- [LIC 23] Un tipo efectivo del 200 por ciento no genera tipo de gravamen negativo. -/
example : tipoDeGravamen (some 20000) = 0 := by decide

/-- [LIC 22.1] [LIC 23] El caso límite completo: 14.999.999 € de impuestos sobre cien millones de
ganancias admisibles netas dejan un punto básico de gravamen en el modelo. -/
example : tipoDeGravamen (tipoImpositivoEfectivo (euros 15000000 - 1) (euros 100000000)) = 1 := by
  decide

/-- [LIC 22.1] La regla de los cuatro decimales del precepto redondea ese mismo caso al 15,0000 por
ciento. -/
example : tipoEfectivoRedondeado (euros 15000000 - 1) (euros 100000000) = some 150000 := by decide

/-- [LIC 22.1] Con 14.999.900 € de impuestos el redondeo baja a 149999 centésimas de punto básico:
aquí el texto y el modelo coinciden en que hay gravamen. -/
example : tipoEfectivoRedondeado (euros 14999900) (euros 100000000) = some 149999 := by decide

/-- [LIC 22.1] El redondeo del 15 por ciento exacto son 150000 centésimas de punto básico. -/
example : tipoEfectivoRedondeado (euros 15000000) (euros 100000000) = some 150000 := by decide

/-- [LIC 24.2] Un tipo efectivo de 1499 puntos básicos obliga a calcular el impuesto. -/
example : CalculaElImpuestoDeLaJurisdiccion (some 1499) := by decide

/-- [LIC 24.2] Un tipo efectivo del 15 por ciento no obliga a calcularlo. -/
example : ¬ CalculaElImpuestoDeLaJurisdiccion (some 1500) := by decide

/-- [LIC 22.1] [LIC 24.2] Sin ganancias admisibles netas no hay tipo efectivo y tampoco cálculo. -/
example : ¬ CalculaElImpuestoDeLaJurisdiccion none := by decide

/-- [LIC 24.4] Un punto de gravamen sobre una base de cien millones son 10.000 € de impuesto. -/
example : impuestoComplementarioDeLaJurisdiccion (euros 100000000) 1 = euros 10000 := by decide

/-- [LIC 25.1] Con un tipo efectivo del 10 por ciento la cuota nacional es el cinco por ciento de la
base. -/
example : impuestoComplementarioNacional (euros 100000000) (some 1000) = euros 5000000 := by decide

/-- [LIC 25.1] Cien millones de ganancias, sin sustancia y diez millones de impuestos cubiertos:
tipo efectivo del 10 por ciento y cinco millones de cuota nacional. -/
example : impuestoComplementarioNacionalCompleto (euros 100000000) [] (euros 10000000) =
    euros 5000000 := by decide

/-- [LIC 25.1] Los mismos cien millones con quince millones de impuestos cubiertos: tipo efectivo del
15 por ciento y ninguna cuota. -/
example : impuestoComplementarioNacionalCompleto (euros 100000000) [] (euros 15000000) = 0 := by
  decide

/-- [LIC 22.1] La truncatura del modelo pierde un céntimo cuando el importe es diminuto: siete
céntimos al 10 por ciento más siete céntimos al 5 por ciento no llegan al 15 por ciento de siete. -/
example : aplicarPuntosBasicos 7 1000 + aplicarPuntosBasicos 7 500 = 0 := by decide

/-- [LIC 22.1] El 15 por ciento de esos siete céntimos sí es un céntimo: la doble truncatura se lo
lleva. -/
example : aplicarPuntosBasicos 7 1500 = 1 := by decide

/-- [LIC 23] El tipo de gravamen completa el tipo efectivo hasta el 15 por ciento: no hay jurisdicción
a la que se grave por debajo del mínimo ni por encima, sumadas las dos magnitudes. -/
theorem el_tipo_efectivo_mas_el_gravamen_sumam_el_minimo (t : PuntosBasicos)
    (h : t ≤ tipoImpositivoMinimo) : t + tipoDeGravamen (some t) = tipoImpositivoMinimo := by
  rw [tipoDeGravamen_de_alguno]
  unfold restarTruncado
  rw [Nat.add_comm]
  exact Nat.sub_add_cancel h

/-- [LIC 23] Desde el 15 por ciento el tipo de gravamen es nulo: el precepto pide la diferencia
positiva. -/
theorem el_tipo_de_gravamen_es_nulo_desde_el_minimo (t : PuntosBasicos)
    (h : tipoImpositivoMinimo ≤ t) : tipoDeGravamen (some t) = 0 := by
  rw [tipoDeGravamen_de_alguno]
  exact Nat.sub_eq_zero_of_le h

/-- [LIC 1.1] La renta gravada exige un tipo efectivo por debajo del mínimo. -/
theorem la_renta_gravada_exige_tipo_bajo (renta : Centimos) (tipo : PuntosBasicos)
    (h : RentaGravada renta tipo) : tipo < tipoImpositivoMinimo := h.2

/-- [LIC 22.1] [LIC 23] La truncatura y el redondeo legal discrepan justo en el caso límite: el texto
no ve gravamen y el modelo grava un punto básico. -/
theorem la_truncatura_grava_donde_el_redondeo_no :
    tipoEfectivoRedondeado (euros 15000000 - 1) (euros 100000000) = some 150000 ∧
      tipoDeGravamen (tipoImpositivoEfectivo (euros 15000000 - 1) (euros 100000000)) = 1 := by
  decide

/-! ## 3. Exclusión por sustancia económica y tabla transitoria desplazada (art. 14 y DT 2.ª) -/

/-- [LIC DT2.1] El período que empieza en 2024 toma la fila 2023 de la tabla: el 10 por ciento de las
nóminas. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2024 } =
    euros 2000000 := by decide

/-- [LIC DT2.1] El período que empieza en 2025 toma la fila 2024: el 9,8 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2025 } =
    euros 1960000 := by decide

/-- [LIC DT2.1] El período que empieza en 2026 toma la fila 2025: el 9,6 por ciento, la celda «9, 6»
de la tabla. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2026 } =
    euros 1920000 := by decide

/-- [LIC DT2.1] El período que empieza en 2027 toma la fila 2026: el 9,4 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2027 } =
    euros 1880000 := by decide

/-- [LIC DT2.1] El período que empieza en 2028 toma la fila 2027: el 9,2 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2028 } =
    euros 1840000 := by decide

/-- [LIC DT2.1] El período que empieza en 2029 toma la fila 2028: el 9,0 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2029 } =
    euros 1800000 := by decide

/-- [LIC DT2.1] El período que empieza en 2030 toma la fila 2029: el 8,2 por ciento, el primer año en
que el porcentaje baja ochenta puntos básicos. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2030 } =
    euros 1640000 := by decide

/-- [LIC DT2.1] El período que empieza en 2031 toma la fila 2030: el 7,4 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2031 } =
    euros 1480000 := by decide

/-- [LIC DT2.1] El período que empieza en 2032 toma la fila 2031: el 6,6 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2032 } =
    euros 1320000 := by decide

/-- [LIC DT2.1] El período que empieza en 2033 toma la fila 2032, la última transitoria: el 5,8 por
ciento. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2033 } =
    euros 1160000 := by decide

/-- [LIC DT2.1] El período que empieza en 2034 ya lleva el 5 por ciento general del art. 14. -/
example : exclusionDeNominas { costesSalariales := euros 20000000, anioDeInicio := 2034 } =
    euros 1000000 := by decide

/-- [LIC DT2.2] El período que empieza en 2024 toma la fila 2023 de los activos: el 8 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2024 } =
    euros 3200000 := by decide

/-- [LIC DT2.2] El período que empieza en 2025 toma la fila 2024: el 7,8 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2025 } =
    euros 3120000 := by decide

/-- [LIC DT2.2] El período que empieza en 2026 toma la fila 2025: el 7,6 por ciento, la celda
«7, 6». -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2026 } =
    euros 3040000 := by decide

/-- [LIC DT2.2] El período que empieza en 2027 toma la fila 2026: el 7,4 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2027 } =
    euros 2960000 := by decide

/-- [LIC DT2.2] El período que empieza en 2028 toma la fila 2027: el 7,2 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2028 } =
    euros 2880000 := by decide

/-- [LIC DT2.2] El período que empieza en 2029 toma la fila 2028: el 7,0 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2029 } =
    euros 2800000 := by decide

/-- [LIC DT2.2] El período que empieza en 2030 toma la fila 2029: el 6,6 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2030 } =
    euros 2640000 := by decide

/-- [LIC DT2.2] El período que empieza en 2031 toma la fila 2030: el 6,2 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2031 } =
    euros 2480000 := by decide

/-- [LIC DT2.2] El período que empieza en 2032 toma la fila 2031: el 5,8 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2032 } =
    euros 2320000 := by decide

/-- [LIC DT2.2] El período que empieza en 2033 toma la fila 2032: el 5,4 por ciento. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2033 } =
    euros 2160000 := by decide

/-- [LIC DT2.2] El período que empieza en 2034 ya lleva el 5 por ciento general. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 40000000, anioDeInicio := 2034 } =
    euros 2000000 := by decide

/-- [LIC 14.2] El período que empieza en 2024 excluye 5.200.000 € con 20 millones de nóminas y 40 de
activos. -/
example : exclusionDeLaEntidad
    { costesSalariales := euros 20000000, activosMateriales := euros 40000000, anioDeInicio := 2024 } =
    euros 5200000 := by decide

/-- [LIC 14.2] El que empieza en 2030 excluye 4.280.000 €. -/
example : exclusionDeLaEntidad
    { costesSalariales := euros 20000000, activosMateriales := euros 40000000, anioDeInicio := 2030 } =
    euros 4280000 := by decide

/-- [LIC DT 2.ª] El que empieza en 2034 excluye 3.000.000 €: el 5 por ciento de las dos magnitudes. -/
example : exclusionDeLaEntidad
    { costesSalariales := euros 20000000, activosMateriales := euros 40000000, anioDeInicio := 2034 } =
    euros 3000000 := by decide

/-- [LIC DT2.1] El salto del año 2030: de 2029 a 2030 la tabla baja ochenta puntos básicos, no
veinte como en los tramos anteriores. -/
example : porcentajeDeNominas 2029 - porcentajeDeNominas 2030 = 80 := by decide

/-- [LIC DT2.1] De 2028 a 2029 baja veinte puntos básicos: el salto de ochenta es el de 2030. -/
example : porcentajeDeNominas 2028 - porcentajeDeNominas 2029 = 20 := by decide

/-- [LIC DT2.1] El porcentaje de las nóminas del período que empieza en 2029 es el 9,0 por ciento. -/
example : porcentajeDeNominas 2029 = 900 := by decide

/-- [LIC DT2.1] El del período que empieza en 2030 es el 8,2 por ciento. -/
example : porcentajeDeNominas 2030 = 820 := by decide

/-- [LIC DT2.2] El porcentaje de los activos del período que empieza en 2030 es el 6,6 por ciento. -/
example : porcentajeDeActivosMateriales 2030 = 660 := by decide

/-- [LIC DT 2.ª] Fuera de la tabla rige el 5 por ciento: un período que empezara en 2023 —anterior al
ámbito temporal de la ley— no lleva porcentaje transitorio. -/
example : porcentajeDeNominas 2023 = 500 := by decide

/-- [LIC DT 2.ª] Después de 2033 tampoco hay transitoriedad: 2040 lleva el 5 por ciento. -/
example : porcentajeDeNominas 2040 = 500 := by decide

/-- [LIC 14.2] Dos entidades del mismo año suman sus exclusiones en la jurisdicción: 2.000.000 € y
1.000.000 € son 3.000.000 €. -/
example : exclusionDeLaJurisdiccion
    [{ costesSalariales := euros 20000000, anioDeInicio := 2024 },
     { costesSalariales := euros 10000000, anioDeInicio := 2024 }] = euros 3000000 := by decide

/-- [LIC 14.9] La sustancia de una entidad de inversión no entra en la exclusión de la jurisdicción. -/
example : exclusionDeLaJurisdiccion
    [{ costesSalariales := euros 20000000, anioDeInicio := 2024, esEntidadDeInversion := true }] = 0 := by
  decide

/-- [LIC 14.6] Un establecimiento permanente computable al 40 por ciento excluye el 40 por ciento de
la exclusión de la entidad. -/
example : exclusionDelEstablecimientoPermanente
    { costesSalariales := euros 20000000, anioDeInicio := 2034,
      proporcionComputableDelEstablecimiento := 4000 } = euros 400000 := by decide

/-- [LIC 15.1] Doscientos millones de ganancias con la sustancia del período que empieza en 2026
—4.960.000 € de exclusión— dejan la base en 195.040.000 €. -/
example : baseImponibleDeLaJurisdiccion (euros 200000000)
    [{ costesSalariales := euros 20000000, activosMateriales := euros 40000000,
       anioDeInicio := 2026 }] = euros 195040000 := by decide

/-- [LIC 25.1] El cálculo completo con esa sustancia: el tipo efectivo del 10 por ciento sobre la base
de 195.040.000 € da 9.752.000 € de impuesto nacional. -/
example : impuestoComplementarioNacionalCompleto (euros 200000000)
    [{ costesSalariales := euros 20000000, activosMateriales := euros 40000000,
       anioDeInicio := 2026 }] (euros 20000000) = euros 9752000 := by decide

/-- [LIC DT2.1] Los años en que puede comenzar el período impositivo, del primero al que alcanza la
ley (2024) al primero con el porcentaje general (2034). -/
def aniosDelPeriodo : List Nat :=
  [2024, 2025, 2026, 2027, 2028, 2029, 2030, 2031, 2032, 2033, 2034]

/-- Los pares de años consecutivos de la tabla, para comprobar que el porcentaje no sube en ningún
tramo. -/
def tramosConsecutivos : List (Nat × Nat) := aniosDelPeriodo.zip (aniosDelPeriodo.drop 1)

/-- [LIC DT2.1] La tabla de las nóminas no sube en ningún tramo: es decreciente de 2024 a 2034. -/
theorem la_tabla_de_nominas_no_sube_en_ningun_tramo :
    tramosConsecutivos.all
      (fun p => decide (porcentajeDeNominas p.2 ≤ porcentajeDeNominas p.1)) = true := by
  decide

/-- [LIC DT2.2] La tabla de los activos materiales tampoco sube en ningún tramo. -/
theorem la_tabla_de_activos_no_sube_en_ningun_tramo :
    tramosConsecutivos.all
      (fun p => decide (porcentajeDeActivosMateriales p.2 ≤ porcentajeDeActivosMateriales p.1)) =
      true := by
  decide

/-- [LIC DT 2.ª] Desde el período que empieza en 2034 rige el 5 por ciento general del art. 14, ya sin
transitoriedad, para los dos factores. -/
theorem desde_2034_rige_el_cinco_por_ciento (anio : Nat) (h : 2034 ≤ anio) :
    porcentajeDeNominas anio = 500 ∧ porcentajeDeActivosMateriales anio = 500 := by
  constructor
  · unfold porcentajeDeNominas
    split <;> first | rfl | omega
  · unfold porcentajeDeActivosMateriales
    split <;> first | rfl | omega

/-- [LIC DT2.1] El salto de la tabla está en 2030: de 2029 a 2030 baja ochenta puntos básicos, y de
2028 a 2029 sólo veinte. -/
theorem el_salto_de_la_tabla_esta_en_2030 :
    porcentajeDeNominas 2028 - porcentajeDeNominas 2029 = 20 ∧
      porcentajeDeNominas 2029 - porcentajeDeNominas 2030 = 80 := by
  decide

/-- [LIC 14.2] La exclusión de la jurisdicción es la suma de las exclusiones de sus entidades, cuando
ninguna es de inversión. -/
theorem la_exclusion_de_la_jurisdiccion_suma_las_entidades (s1 s2 : Sustancia)
    (h1 : s1.esEntidadDeInversion = false) (h2 : s2.esEntidadDeInversion = false) :
    exclusionDeLaJurisdiccion [s1, s2] = exclusionDeLaEntidad s1 + exclusionDeLaEntidad s2 := by
  simp [exclusionDeLaJurisdiccion, h1, h2]

/-- [LIC 15.1] Cuando la exclusión por sustancia iguala o supera las ganancias admisibles netas, la
base imponible es cero: el precepto pide el importe positivo. -/
theorem la_exclusion_que_cubre_las_ganancias_deja_la_base_en_cero (ganancias : Centimos)
    (entidades : List Sustancia) (opta : Bool)
    (h : ganancias ≤ exclusionDeLaJurisdiccion entidades opta) :
    baseImponibleDeLaJurisdiccion ganancias entidades opta = 0 := by
  unfold baseImponibleDeLaJurisdiccion restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-! ## 4. Exclusión *de minimis* (art. 33) -/

/-- [LIC 33.1.a] 9.999.999,99 € de ingresos medios están por debajo de los diez millones y
excluyen. -/
example : ExclusionDeMinimis (euros 10000000 - 1) 0 := by decide

/-- [LIC 33.1.a] Diez millones exactos de ingresos medios no quedan «por debajo» del umbral. -/
example : ¬ ExclusionDeMinimis (euros 10000000) 0 := by decide

/-- [LIC 33.1.b] Un resultado medio de 999.999,99 € está por debajo del millón y excluye. -/
example : ExclusionDeMinimis (euros 1000000 - 1) 99999999 := by decide

/-- [LIC 33.1.b] Un millón exacto de ganancias medias no es «inferior a un 1 millón». -/
example : ¬ ExclusionDeMinimis 0 (100000000 : Int) := by decide

/-- [LIC 33.1.b] Una pérdida media de 999.999,99 € también queda por debajo del millón. -/
example : ExclusionDeMinimis 0 (-(99999999 : Int)) := by decide

/-- [LIC 33.1.b] Una pérdida media de un millón exacto no excluye: el umbral es estricto en los dos
sentidos. -/
example : ¬ ExclusionDeMinimis 0 (-(100000000 : Int)) := by decide

/-- [LIC 33.1.b] Una pérdida media de dos millones no excluye con la lectura del valor absoluto. -/
example : ¬ ExclusionDeMinimis (euros 9000000) (-(200000000 : Int)) := by decide

/-- [LIC 33.1.b] Con la lectura literal —importe con signo— esa misma pérdida de dos millones sí
queda por debajo del millón y la jurisdicción sale excluida. -/
example : ExclusionDeMinimis (euros 9000000) (-(200000000 : Int))
    { deMinimisPorValorAbsoluto := false } := by decide

/-- [LIC 33.1.b] Con beneficio, las dos lecturas coinciden: medio millón excluye en ambas. -/
example : ExclusionDeMinimis (euros 9000000) 50000000 { deMinimisPorValorAbsoluto := false } := by
  decide

/-- [LIC 33.1] Los dos requisitos han de concurrir: ingresos por debajo del umbral y resultado por
encima del millón no excluyen. -/
example : ¬ ExclusionDeMinimis (euros 1000000) 200000000 := by decide

/-- [LIC 33.1] Y al revés: resultado por debajo del millón con ingresos por encima tampoco. -/
example : ¬ ExclusionDeMinimis (euros 50000000) 0 := by decide

/-- [LIC 33.2] Tres períodos con 20, 5 y 5 millones de ingresos dan una media de exactamente diez
millones, que ya no queda por debajo del umbral. -/
example : mediaDeMinimis [some (euros 20000000), some (euros 5000000), some (euros 5000000)] =
    euros 10000000 := by decide

/-- [LIC 33.1] Y por eso ese grupo no queda excluido aunque sus ganancias medias sean nulas. -/
example : ¬ ExclusionDeMinimis
    (mediaDeMinimis [some (euros 20000000), some (euros 5000000), some (euros 5000000)]) 0 := by
  decide

/-- [LIC 33.2] Doce, nueve y seis millones de ingresos dan una media de nueve millones, que excluye. -/
example : mediaDeMinimis [some (euros 12000000), some (euros 9000000), some (euros 6000000)] =
    euros 9000000 := by decide

/-- [LIC 33.2] Los períodos sin entidades en la jurisdicción no entran en el denominador. -/
example : mediaDeMinimis [some (euros 10000001), none, none] = euros 10000001 := by decide

/-- [LIC 33.2] Sin ningún período computable la media es cero. -/
example : mediaDeMinimis [none, none, none] = 0 := by decide

/-- [LIC 33.1] [LIC 33.2] La media de cero ingresos y cero resultado pasa el doble requisito: es el
caso de una jurisdicción sin entidades computables, que el modelo trata como excluida. -/
example : ExclusionDeMinimis (mediaDeMinimis [none, none, none]) 0 := by decide

/-- [LIC 33.3] Los ingresos admisibles de la jurisdicción son la suma de los de sus entidades. -/
example : ingresosAdmisiblesDeLaJurisdiccion [euros 4000000, euros 5000000] = euros 9000000 := by
  decide

/-- [LIC 33.1] Cumplida la exclusión, el impuesto complementario del período es cero. -/
example : impuestoTrasDeMinimis (euros 9752000) true = 0 := by decide

/-- [LIC 33.1] No cumplida, la exclusión no rebaja nada: el impuesto queda como estaba. -/
example : impuestoTrasDeMinimis (euros 9752000) false = euros 9752000 := by decide

/-- [LIC 33.5] Una entidad radicada en la jurisdicción, ni sin residencia ni de inversión, computa
para la exclusión. -/
example : ComputaParaDeMinimis {} := by decide

/-- [LIC 33.5] La entidad sin residencia no computa para la media de la jurisdicción. -/
example : ¬ ComputaParaDeMinimis { sinResidencia := true } := by decide

/-- [LIC 33.5] La entidad de inversión tampoco computa. -/
example : ¬ ComputaParaDeMinimis { esEntidadDeInversion := true } := by decide

/-- [LIC 33.1.a] La exclusión exige que los ingresos medios queden por debajo de los diez millones,
sea cual sea el resultado. -/
theorem de_minimis_exige_ingresos_por_debajo_del_umbral (ingresosMedios : Centimos)
    (resultadoMedio : Int) (c : Criterios) (h : ExclusionDeMinimis ingresosMedios resultadoMedio c) :
    ingresosMedios < umbralDeIngresosDeMinimis := h.1

/-- [LIC 33.1.a] Con ingresos medios en el umbral o por encima no hay exclusión de minimis. -/
theorem en_el_umbral_de_ingresos_no_hay_de_minimis (ingresosMedios : Centimos)
    (resultadoMedio : Int) (c : Criterios) (h : umbralDeIngresosDeMinimis ≤ ingresosMedios) :
    ¬ ExclusionDeMinimis ingresosMedios resultadoMedio c := by
  intro hcontra
  exact Nat.lt_irrefl ingresosMedios (Nat.lt_of_lt_of_le hcontra.1 h)

/-- [LIC 33.1.b] El millón exacto de resultado medio no excluye con ninguna de las dos lecturas del
criterio. -/
theorem el_millon_exacto_no_queda_excluido (c : Criterios) :
    ¬ ExclusionDeMinimis 0 (umbralDeGananciasDeMinimis : Int) c := by
  unfold ExclusionDeMinimis
  cases c with
  | mk valorAbsoluto => cases valorAbsoluto <;> decide

/-- [LIC 33.2] Con un solo período computable la media es su importe. -/
theorem la_media_de_un_solo_periodo_es_su_importe (ingresos : Centimos) :
    mediaDeMinimis [some ingresos] = ingresos := by
  simp [mediaDeMinimis, suma]

/-! ## 5. Modalidades nacional, primaria y secundaria (arts. 6, 24 a 29 y DT 6.ª) -/

/-- [LIC 1.2] Las modalidades son exactamente las tres del precepto. -/
example : Modalidades = [.nacional, .primario, .secundario] := by decide

/-- [LIC 5] Punto 25: un grupo con entidades fuera de la jurisdicción de la matriz es multinacional. -/
example : claseDeGrupoSegunRadicacion true = .multinacional := by decide

/-- [LIC 5] Punto 26: si todas las entidades radican en España, el grupo es nacional de gran
magnitud. -/
example : claseDeGrupoSegunRadicacion false = .nacionalDeGranMagnitud := by decide

/-- [LIC 6.2] Con un tipo efectivo en España de 1499 puntos básicos el sujeto pasivo es contribuyente
del nacional. -/
example : EsContribuyenteDelNacional { radicaEnEspana := true } periodosEnAmbito 1499 := by decide

/-- [LIC 6.2] Con el 15 por ciento exacto deja de serlo. -/
example : ¬ EsContribuyenteDelNacional { radicaEnEspana := true } periodosEnAmbito 1500 := by decide

/-- [LIC 6.1] Una entidad que no radica en España no es sujeto pasivo ni, por tanto, contribuyente
del nacional. -/
example : ¬ EsContribuyenteDelNacional { radicaEnEspana := false } periodosEnAmbito 1000 := by decide

/-- [LIC 6.1] [LIC 7] Una entidad excluida tampoco es sujeto pasivo. -/
example : ¬ EsContribuyenteDelNacional { radicaEnEspana := true, esEntidadExcluida := true }
    periodosEnAmbito 1000 := by decide

/-- [LIC 6.1] Sin el umbral no hay contribuyente del nacional, por bajo que sea el tipo efectivo. -/
example : ¬ EsContribuyenteDelNacional { radicaEnEspana := true }
    (cuatroPeriodos (euros 700000000) (euros 700000000) (euros 700000000) (euros 700000000)) 0 := by
  decide

/-- [LIC 6.3.i] La matriz última es contribuyente del primario por las rentas de bajo nivel ajenas. -/
example : EsContribuyenteDelPrimario matrizUltimaEnEspana periodosEnAmbito
    primarioConRentasBajoNivel := by decide

/-- [LIC 6.3] Sin rentas de bajo nivel en otras jurisdicciones no hay primario que exigir. -/
example : ¬ EsContribuyenteDelPrimario matrizUltimaEnEspana periodosEnAmbito {} := by decide

/-- [LIC 6.3.ii] La matriz intermedia no es contribuyente si otra matriz intermedia con participación
de control aplica una regla de inclusión admisible en su jurisdicción. -/
example : ¬ EsContribuyenteDelPrimario matrizIntermediaEnEspana periodosEnAmbito
    { hayRentasDeBajoNivelEnOtrasJurisdicciones := true,
      otraMatrizIntermediaAplicaUnaReglaDeInclusionAdmisible := true } := by decide

/-- [LIC 6.3.iii] La matriz parcialmente participada sí es contribuyente cuando la otra no ostenta
toda la participación con regla admisible. -/
example : EsContribuyenteDelPrimario parcialmenteParticipadaEnEspana periodosEnAmbito
    primarioConRentasBajoNivel := by decide

/-- [LIC 6.4] La entidad radicada en España es contribuyente del secundario cuando la matriz última
está en una jurisdicción con nivel impositivo bajo. -/
example : EsContribuyenteDelSecundario { radicaEnEspana := true } periodosEnAmbito
    [.matrizUltimaEnJurisdiccionDeBajoNivel] := by decide

/-- [LIC 6.4] Los cuatro motivos del apartado 4 sirven para sujetar al secundario: la sujeción no
distingue cuál de ellos concurre. -/
example : EsContribuyenteDelSecundario { radicaEnEspana := true } periodosEnAmbito
    [.matrizUltimaSinReglaAdmisible, .matrizUltimaEnJurisdiccionDeBajoNivel,
     .matrizUltimaEsEntidadExcluida, .matrizUltimaEnEstadoMiembroConOpcionDiferida] := by decide

/-- [LIC 6.4] Sin ninguno de los motivos no hay sujeción al secundario. -/
example : ¬ EsContribuyenteDelSecundario { radicaEnEspana := true } periodosEnAmbito [] := by decide

/-- [LIC 29.2] El importe total del secundario es la suma de los impuestos de las entidades de bajo
nivel. -/
example : importeTotalDelSecundario [euros 1000000, euros 500000, euros 250000] = euros 1750000 := by
  decide

/-- [LIC 29.5] El reparto 50/50: una cuarta parte de la plantilla y la mitad de los activos dan el
3,75 por ciento (2500 y 5000 puntos básicos, promediados). -/
example : porcentajeDeBeneficiosInsuficientementeGravados 250 1000 200 400 = 3750 := by decide

/-- [LIC 29.5] Un tercio de la plantilla sin activos en España da 3333 y 0 puntos básicos: el promedio
exacto de 1666,5 se trunca a 1666, medio punto básico por debajo. -/
example : porcentajeDeBeneficiosInsuficientementeGravados 1 3 0 400 = 1666 := by decide

/-- [LIC 29.5] Toda la plantilla en España y ningún activo dan exactamente la mitad del importe. -/
example : porcentajeDeBeneficiosInsuficientementeGravados 1000 1000 0 400 = 5000 := by decide

/-- [LIC 29.1] Con el 3,75 por ciento, el secundario atribuido a España sobre 1.750.000 € son
656.250 €. -/
example : impuestoSecundarioAtribuidoAEspana (euros 1750000) 250 1000 200 400 = euros 656250 := by
  decide

/-- [LIC 29.10] El reparto entre entidades de España: 800.000 € con el 65 por ciento de la entidad
—200 de sus 250 trabajadores y 100 de los 200 activos, promediados— son 520.000 €. -/
example : secundarioDeLaEntidad (euros 800000) 200 250 100 200 = euros 520000 := by decide

/-- [LIC 26.2] Una entidad con 800.000 € de ganancias y 200.000 € atribuibles a otros titulares deja
el 75 por ciento a la matriz. -/
example : proporcionAtribuibleALaMatriz (euros 800000) (euros 200000) = 7500 := by decide

/-- [LIC 26.1] El primario de esa entidad, con 120.000 € de impuesto, es de 90.000 €. -/
example : impuestoComplementarioPrimarioDeLaEntidad (euros 120000) (euros 800000) (euros 200000) =
    euros 90000 := by decide

/-- [LIC 27] La compensación con la parte atribuible a la intermedia reduce el primario deudor. -/
example : primarioTrasCompensacion (euros 90000) (euros 30000) = euros 60000 := by decide

/-- [LIC 27] Si la parte atribuible supera el primario, la compensación lo deja en cero. -/
example : primarioTrasCompensacion (euros 90000) (euros 120000) = 0 := by decide

/-- [LIC 29.4] La reducción por la parte ya gravada con una regla admisible minora el secundario. -/
example : secundarioTrasReduccion (euros 656250) (euros 156250) = euros 500000 := by decide

/-- [LIC 24.8] La cuota del territorio español suma el impuesto nacional y el secundario atribuido. -/
example : cuotaDelTerritorioEspanol (euros 5000000) (euros 656250) = euros 5656250 := by decide

/-- [LIC 24.1] La cuota del impuesto complementario agrupa las tres modalidades. -/
example : cuotaDelImpuestoComplementario (euros 5000000) (euros 90000) (euros 656250) =
    euros 5746250 := by decide

/-- [LIC DT6] Un período de un mes que empieza en 2024 y acaba en 2024, con tipo nominal de la matriz
del 30 por ciento, no soporta el secundario. -/
example : SecundarioNoExigible 1 2024 2024 3000 := by decide

/-- [LIC DT6] Un período de doce meses que empieza y acaba en 2025, con el 20 por ciento exacto,
tampoco. -/
example : SecundarioNoExigible 12 2025 2025 2000 := by decide

/-- [LIC DT6] Con un tipo nominal de 1999 puntos básicos el secundario vuelve a ser exigible. -/
example : ¬ SecundarioNoExigible 12 2025 2025 1999 := by decide

/-- [LIC DT6] Un período de dieciocho meses deja el secundario exigible aunque empiece en 2025. -/
example : ¬ SecundarioNoExigible 18 2025 2025 2500 := by decide

/-- [LIC DT6] Un período que acaba en 2027 deja el secundario exigible. -/
example : ¬ SecundarioNoExigible 12 2025 2027 2500 := by decide

/-- [LIC 24.1] La cuota sólo es nula si lo son las tres modalidades. -/
theorem la_cuota_es_nula_solo_si_lo_son_las_tres_modalidades (nacional primario secundario : Centimos) :
    cuotaDelImpuestoComplementario nacional primario secundario = 0 ↔
      nacional = 0 ∧ primario = 0 ∧ secundario = 0 := by
  unfold cuotaDelImpuestoComplementario
  rw [Nat.add_eq_zero_iff, Nat.add_eq_zero_iff]
  constructor
  · rintro ⟨⟨hn, hp⟩, hs⟩
    exact ⟨hn, hp, hs⟩
  · rintro ⟨hn, hp, hs⟩
    exact ⟨⟨hn, hp⟩, hs⟩

/-- [LIC 6.1] [LIC 6.2] [LIC 6.3] [LIC 6.4] Las tres modalidades exigen la condición de sujeto pasivo:
una entidad que no radica en España no es contribuyente de ninguna. -/
theorem las_tres_modalidades_exigen_la_condicion_de_sujeto_pasivo (e : Entidad)
    (periodos : List PeriodoPrevio) (tipoEfectivo : PuntosBasicos) (d : DatosDelPrimario)
    (motivos : List MotivoDelSecundario) (h : e.radicaEnEspana = false) :
    ¬ EsContribuyenteDelNacional e periodos tipoEfectivo ∧
      ¬ EsContribuyenteDelPrimario e periodos d ∧
      ¬ EsContribuyenteDelSecundario e periodos motivos := by
  have hnoSujeto : ∀ hsp : EsSujetoPasivo e periodos, False := by
    intro hsp
    exact absurd hsp.1 (by rw [h]; decide)
  refine ⟨fun hc => hnoSujeto hc.1, ?_, fun hc => hnoSujeto hc.1⟩
  intro hc
  rcases hc with hc | hc | hc
  · exact hnoSujeto hc.1
  · exact hnoSujeto hc.1
  · exact hnoSujeto hc.1

/-- [LIC 6.3] Sin rentas de bajo nivel en otras jurisdicciones no hay contribuyente del primario por
ninguno de los tres incisos del apartado 3. -/
theorem sin_rentas_de_bajo_nivel_no_hay_primario (e : Entidad) (periodos : List PeriodoPrevio)
    (d : DatosDelPrimario) (h : d.hayRentasDeBajoNivelEnOtrasJurisdicciones = false) :
    ¬ EsContribuyenteDelPrimario e periodos d := by
  intro hc
  rcases hc with ⟨-, -, hrentas⟩ | ⟨-, -, hrentas, -⟩ | ⟨-, -, hrentas, -⟩ <;>
    exact absurd hrentas (by rw [h]; decide)

/-- [LIC 29.5] La fórmula del secundario reparte por mitades: toda la plantilla en España y ningún
activo dan la mitad del importe. -/
theorem la_formula_del_secundario_reparte_por_mitades (trabajadores activos : Nat)
    (h1 : 0 < trabajadores) (h2 : 0 < activos) :
    porcentajeDeBeneficiosInsuficientementeGravados trabajadores trabajadores 0 activos = 5000 := by
  unfold porcentajeDeBeneficiosInsuficientementeGravados cocienteEnPuntosBasicos
  rw [ite_eq_right (c := trabajadores = 0) (Nat.pos_iff_ne_zero.mp h1)]
  rw [Nat.mul_div_right 10000 h1]
  rw [ite_eq_right (c := activos = 0) (Nat.pos_iff_ne_zero.mp h2)]
  simp

/-- [LIC DT6] La no exigibilidad temporal del secundario exige un período de doce meses o menos. -/
theorem el_secundario_no_exigible_exige_un_periodo_de_doce_meses (meses anioDeInicio anioDeFin : Nat)
    (tipoNominalDeLaMatriz : PuntosBasicos)
    (h : SecundarioNoExigible meses anioDeInicio anioDeFin tipoNominalDeLaMatriz) : meses ≤ 12 :=
  h.1

/-! ## 6. Plazos de la DT 5.ª: dieciocho meses más veinticinco días (arts. 47.6 y 50.1 y DT 5.ª) -/

/-- [LIC 47.6] El plazo ordinario de la declaración informativa es de quince meses. -/
example : mesesDeLaDeclaracionInformativa = 15 := by decide

/-- [LIC DT5.1] En el período de transición se alarga a dieciocho meses. -/
example : mesesDeLaDeclaracionInformativaDeTransicion = 18 := by decide

/-- [LIC DT5.2] La declaración tributaria del período de transición se presenta tras el decimoctavo
mes. -/
example : mesesAntesDeLaDeclaracionTributariaDeTransicion = 18 := by decide

/-- [LIC 50.1] La declaración tributaria ordinaria se presenta tras el decimoquinto mes. -/
example : mesesAntesDeLaDeclaracionTributaria = 15 := by decide

/-- [LIC 50.1] Los veinticinco días naturales que el precepto añade al mes decimoquinto. -/
example : diasNaturalesDeLaDeclaracionTributaria = 25 := by decide

/-- [LIC DT5.1] Dieciocho meses son quinientos cuarenta días en el calendario de treinta días. -/
example : diasNaturalesHastaElVencimientoDeLaInformativa true = 540 := by decide

/-- [LIC DT5.1] [LIC DT5.2] Dieciocho meses más los veinticinco días: quinientos sesenta y cinco. -/
example : diasNaturalesHastaElVencimientoDeLaTributaria true = 565 := by decide

/-- [LIC 47.6] Quince meses son cuatrocientos cincuenta días. -/
example : diasNaturalesHastaElVencimientoDeLaInformativa false = 450 := by decide

/-- [LIC 50.1] Quince meses más veinticinco días: cuatrocientos setenta y cinco. -/
example : diasNaturalesHastaElVencimientoDeLaTributaria false = 475 := by decide

/-- [LIC DT5.2] La diferencia entre los dos vencimientos del período de transición son los
veinticinco días naturales del art. 50.1. -/
example : diasNaturalesHastaElVencimientoDeLaTributaria true -
    diasNaturalesHastaElVencimientoDeLaInformativa true = 25 := by decide

/-- [LIC 50.1] Y la misma diferencia en el período ordinario. -/
example : diasNaturalesHastaElVencimientoDeLaTributaria false -
    diasNaturalesHastaElVencimientoDeLaInformativa false = 25 := by decide

/-- [LIC DT5.1] La transición alarga la informativa en noventa días: tres meses. -/
example : diasNaturalesHastaElVencimientoDeLaInformativa true -
    diasNaturalesHastaElVencimientoDeLaInformativa false = 90 := by decide

/-- [LIC DT5.2] Y la tributaria en otros noventa. -/
example : diasNaturalesHastaElVencimientoDeLaTributaria true -
    diasNaturalesHastaElVencimientoDeLaTributaria false = 90 := by decide

/-- [LIC 47.6] [LIC DT5.1] Los dos plazos no coinciden: el de transición es más largo. -/
example : plazoDeLaDeclaracionInformativa true ≠ plazoDeLaDeclaracionInformativa false := by decide

/-- [LIC 48.1] Cinco datos omitidos con una cifra de negocios de dos mil millones se sancionan con
50.000 €: el límite del 1 por ciento no aprieta. -/
example : sancionPorDatos 5 (euros 2000000000) = euros 50000 := by decide

/-- [LIC 48.1] Con una cifra de quinientos mil euros el 1 por ciento limita la multa a 5.000 €: el
límite sí aprieta. -/
example : sancionPorDatos 1 (euros 500000) = euros 5000 := by decide

/-- [LIC 48.1] Presentada fuera de plazo sin requerimiento, la sanción se reduce a la mitad. -/
example : sancionPorDatosSinRequerimiento 5 (euros 2000000000) = euros 25000 := by decide

/-- [LIC DT5.1] [LIC DT5.2] Los dieciocho meses más los veinticinco días del período de transición,
en la aritmética del precepto. -/
theorem la_transicion_son_dieciocho_meses_y_veinticinco_dias :
    diasNaturalesHastaElVencimientoDeLaTributaria true = 18 * 30 + 25 := by
  decide

/-- [LIC 50.1] El período ordinario son quince meses más veinticinco días. -/
theorem el_periodo_ordinario_son_quince_meses_y_veinticinco_dias :
    diasNaturalesHastaElVencimientoDeLaTributaria false = 15 * 30 + 25 := by
  decide

/-- [LIC DT5.1] [LIC DT5.2] La transición añade tres meses a cada una de las dos declaraciones. -/
theorem la_transicion_anade_tres_meses_a_las_dos_declaraciones :
    diasNaturalesHastaElVencimientoDeLaInformativa true =
        diasNaturalesHastaElVencimientoDeLaInformativa false + 3 * 30 ∧
      diasNaturalesHastaElVencimientoDeLaTributaria true =
        diasNaturalesHastaElVencimientoDeLaTributaria false + 3 * 30 := by
  decide

/-- [LIC 50.1] [LIC DT5.2] La declaración tributaria vence siempre veinticinco días naturales después
de la informativa, tanto en el período ordinario como en el de transición. -/
theorem las_dos_declaraciones_estan_separadas_por_veinticinco_dias (esTransicion : Bool) :
    diasNaturalesHastaElVencimientoDeLaTributaria esTransicion -
      diasNaturalesHastaElVencimientoDeLaInformativa esTransicion =
        diasNaturalesDeLaDeclaracionTributaria := by
  cases esTransicion <;> decide

/-- [LIC 47.6] [LIC DT5.1] Ninguno de los dos plazos de la declaración informativa supera los
dieciocho meses del período de transición, que es el mayor que la ley prevé. -/
theorem el_plazo_de_transicion_es_el_mayor (esTransicion : Bool) :
    plazoDeLaDeclaracionInformativa esTransicion ≤ 18 := by
  cases esTransicion <;> decide

end LeyEspanola.Pruebas.AdversarialesPilar2
