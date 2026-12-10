import LeyEspanola.OtrosTributos.Mecenazgo

/-!
# Pruebas adversariales del régimen de las entidades sin fines lucrativos y del mecenazgo

Casos límite y propiedades sobre `LeyEspanola/OtrosTributos/Mecenazgo.lean` (Ley 49/2002, de 23 de
diciembre), escritos contra el texto consolidado de `fuentes/es/BOE-A-2002-25039.md` y no contra los
`example` del módulo probado: se busca la frontera exacta del porcentaje, la entidad y el donante que
quedan justo dentro y los que quedan justo fuera, y la propiedad que debe valer para todo dato.

Se prueban los cuatro bloques que deciden el resultado económico de la ley:

1. **El destino del 70 % de las rentas** ([LMec 3.2]), con las dos partidas que quedan fuera de la
   base —la transmisión onerosa de un inmueble afecto reinvertida ([LMec 3.2.b]) y las aportaciones
   o donaciones recibidas en concepto de dotación patrimonial ([LMec 3.2.c])— y el plazo de los
   cuatro años siguientes al cierre del ejercicio.
2. **Los requisitos del número 5.º** ([LMec 3.5]): gratuidad de los cargos de patrono, representante
   estatutario y miembro del órgano de gobierno, dietas dentro del límite del Impuesto sobre la Renta
   de las Personas Físicas, reintegro de la retribución de los administradores que representan a la
   entidad en sociedades mercantiles, prohibición de participar en los resultados económicos y
   alcance de la exención de la letra e) del artículo 2.
3. **El tipo del 10 por 100** de la base imponible de las rentas de explotaciones no exentas
   ([LMec 10]).
4. **Las deducciones del donante**: la del Impuesto sobre la Renta de las Personas Físicas
   ([LMec 19.1]), con el 80 % de los primeros 250 euros, el 40 % del resto y el 45 % en favor de las
   entidades fidelizadas, y el límite de su base ([LMec 19.2]); y la del Impuesto sobre Sociedades
   ([LMec 20.1]), con el 40 % general, el 50 % por fidelización y el límite del 15 % de la base
   imponible con arrastre del excedente ([LMec 20.2]).

Los importes van en céntimos (`euros n` = `n * 100`) y los porcentajes en puntos básicos
(`1 % = 100`), como en `LeyEspanola.OtrosTributos.Tipos`.

Criterio de las fronteras: el artículo 3.2 pide «al menos el 70 por ciento», de modo que el 70 %
exacto está dentro y un céntimo menos está fuera; el artículo 3.3 dice «no excede» y el 20.2 «no
podrá exceder», con la misma lectura del límite dentro. El plazo del artículo 3.2 son «los cuatro
años siguientes» al cierre del ejercicio en que se obtuvo la renta: el año 4 cuenta y el 5 no.

Las pruebas del 70 % se hacen por el criterio del conjunto, que es el que el módulo adopta por
defecto; la lectura clase por clase (`Criterios.setentaPorCientoPorClase`) se comprueba solo en los
casos en que cambia el resultado.
-/

namespace LeyEspanola.Pruebas.AdversarialesMecenazgo

open LeyEspanola.OtrosTributos LeyEspanola.OtrosTributos.Mecenazgo

/-! ## Lemas aritméticos que sostienen las pruebas -/

/-- Un porcentaje en puntos básicos nunca devuelve más que el importe sobre el que se aplica. -/
theorem porcentaje_no_supera_el_importe (importe pb : Centimos) (h : pb ≤ 10000) :
    aplicarPuntosBasicos importe pb ≤ importe := by
  unfold aplicarPuntosBasicos
  exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left importe h))
    (Nat.le_of_eq (Nat.mul_div_cancel importe (by decide : 0 < 10000)))

/-- El mínimo por un tope no disminuye al crecer el importe. -/
theorem min_monotono (b1 b2 tope : Centimos) (h : b1 ≤ b2) : min b1 tope ≤ min b2 tope := by
  rcases Nat.le_total b2 tope with h2 | h2
  · rw [Nat.min_eq_left h2]
    exact Nat.le_trans (Nat.min_le_left _ _) h
  · rw [Nat.min_eq_right h2]
    exact Nat.min_le_right _ _

/-- El exceso sobre el tope no disminuye al crecer el importe: es lo que permite probar que la
deducción no baja al aumentar la base. -/
theorem resto_monotono (b1 b2 tope : Centimos) (h : b1 ≤ b2) :
    b1 - min b1 tope ≤ b2 - min b2 tope := by
  rcases Nat.le_total b2 tope with h2 | h2
  · rw [Nat.min_eq_left (Nat.le_trans h h2), Nat.min_eq_left h2]
    simp
  · rcases Nat.le_total b1 tope with h1 | h1
    · rw [Nat.min_eq_left h1, Nat.min_eq_right h2]
      simp
    · rw [Nat.min_eq_right h1, Nat.min_eq_right h2]
      exact Nat.sub_le_sub_right h tope

/-! ## El destino del 70 % de las rentas (art. 3.2) -/

/-- [LMec 3.2] Una entidad sin rentas ni ingresos cumple el 70 % por vacío: cero alcanza el 70 % de
cero. -/
example : CumpleDestinoDeRentas {} [] = true := by decide

/-- [LMec 3.2] Con 1.000 € de rentas y nada aplicado a los fines no se cumple. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 } [] = false := by decide

/-- [LMec 3.2] Frontera superior: 700 € de 1.000 € son exactamente el 70 % y cumplen, porque el
precepto dice «al menos». -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 } [{ importe := euros 700 }] =
    true := by decide

/-- [LMec 3.2] Frontera inferior: 699 € de 1.000 € son el 69,9 % y no llegan. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 } [{ importe := euros 699 }] =
    false := by decide

/-- [LMec 3.2] Un céntimo decide la frontera: con 1.001 céntimos de renta hacen falta 701 céntimos
destinados y 700 no bastan. -/
example : CumpleDestinoDeRentas { deExplotaciones := 1001 } [{ importe := 700 }] = false := by
  decide

/-- [LMec 3.2] Con la misma renta de 1.001 céntimos, 701 céntimos sí alcanzan el 70 %. -/
example : CumpleDestinoDeRentas { deExplotaciones := 1001 } [{ importe := 701 }] = true := by
  decide

/-- [LMec 3.2] Con tres céntimos de renta, dos destinados no llegan al 70 % (son el 66,6 %). -/
example : CumpleDestinoDeRentas { deExplotaciones := 3 } [{ importe := 2 }] = false := by decide

/-- [LMec 3.2] Con tres céntimos de renta hay que destinar los tres. -/
example : CumpleDestinoDeRentas { deExplotaciones := 3 } [{ importe := 3 }] = true := by decide

/-- [LMec 3.2] El destino aplicado en el cuarto año siguiente al cierre cuenta: 1.000 € destinados
en el año 4 cumplen. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 }
    [{ importe := euros 1000, anio := 4 }] = true := by decide

/-- [LMec 3.2] El mismo destino en el año 5 queda fuera del plazo y no cuenta. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 }
    [{ importe := euros 1000, anio := 5 }] = false := by decide

/-- [LMec 3.2] Un destino dentro del plazo basta aunque otro, del mismo importe, se haya aplicado
fuera: 700 € en el año 4 cumplen y los 300 € del año 5 no se suman. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 }
    [{ importe := euros 700, anio := 4 }, { importe := euros 300, anio := 5 }] = true := by decide

/-- [LMec 3.2] El 70 % se mide sobre el conjunto de las tres clases: 140 € de 200 € cumplen aunque
recaigan en una sola clase. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ importe := euros 140 }] = true := by decide

/-- [LMec 3.2] Y 139 € de 200 € no cumplen. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ importe := euros 139 }] = false := by decide

/-- [LMec 3.2] El destino cuenta por su importe, no por la clase a la que se imputa: 700 € aplicados
desde rentas de transmisiones cubren el 70 % de 1.000 € de rentas de explotación. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000 }
    [{ clase := .transmisiones, importe := euros 700 }] = true := by decide

/-- [LMec 3.2] Con la lectura clase por clase, 69 € de 100 € de rentas de explotación y 100 € de 100
€ de otros ingresos no cumplen: las explotaciones se quedan en el 69 %. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ clase := .explotaciones, importe := euros 69 },
      { clase := .otrosIngresos, importe := euros 100 }]
    { setentaPorCientoPorClase := true } = false := by decide

/-- [LMec 3.2] Los mismos importes con el criterio del conjunto sí cumplen: 169 € sobre 200 € son el
84,5 %. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ clase := .explotaciones, importe := euros 69 },
      { clase := .otrosIngresos, importe := euros 100 }] = true := by decide

/-- [LMec 3.2] La lectura clase por clase no exige el 70 % de una clase que no tiene rentas: 70 € de
100 € en cada una de las dos clases con renta cumplen. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 100, deOtrosIngresos := euros 100 }
    [{ clase := .explotaciones, importe := euros 70 },
      { clase := .otrosIngresos, importe := euros 70 }]
    { setentaPorCientoPorClase := true } = true := by decide

/-- [LMec 3.2] Con un millón de euros de rentas el 70 % son 700.000 € y cumplen exactos. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000000 }
    [{ importe := euros 700000 }] = true := by decide

/-- [LMec 3.2] Un euro menos sobre el millón no alcanza el 70 %. -/
example : CumpleDestinoDeRentas { deExplotaciones := euros 1000000 }
    [{ importe := euros 699999 }] = false := by decide

/-- [LMec 3.2] Con el criterio por defecto, el resultado del requisito es el del porcentaje sobre el
total depurado: es lo que permite razonar sobre `destinadoTotal` y `Rentas.total`. -/
theorem cumple_destino_del_conjunto (r : Rentas) (destinos : List Destino) :
    CumpleDestinoDeRentas r destinos = AlcanzaElPorcentaje (destinadoTotal destinos) r.total 7000 :=
  rfl

/-- [LMec 3.2] Una aplicación fuera del plazo no suma a lo destinado: el total de lo aplicado a los
fines no cambia al añadirla. -/
theorem el_destino_fuera_de_plazo_no_cuenta (d : Destino) (destinos : List Destino)
    (h : 4 < d.anio) : destinadoTotal (d :: destinos) = destinadoTotal destinos := by
  unfold destinadoTotal DentroDelPlazo ultimoAnioDelPlazo
  simp [Nat.not_le.mpr h]

/-- [LMec 3.2] Una aplicación dentro del plazo suma su importe a lo destinado. -/
theorem el_destino_en_plazo_suma (d : Destino) (destinos : List Destino) (h : d.anio ≤ 4) :
    destinadoTotal (d :: destinos) = d.importe + destinadoTotal destinos := by
  unfold destinadoTotal DentroDelPlazo ultimoAnioDelPlazo
  simp [h, List.sum_cons]

/-- [LMec 3.2] Añadir una aplicación fuera del plazo no altera el resultado del requisito, porque su
importe no entra en el cómputo. -/
theorem el_destino_fuera_de_plazo_no_altera_el_resultado (r : Rentas) (d : Destino)
    (destinos : List Destino) (h : 4 < d.anio) :
    CumpleDestinoDeRentas r (d :: destinos) = CumpleDestinoDeRentas r destinos := by
  rw [cumple_destino_del_conjunto, cumple_destino_del_conjunto,
    el_destino_fuera_de_plazo_no_cuenta d destinos h]

/-- Aplicar más importe a los fines dentro del plazo nunca hace perder el requisito del 70 %: quien ya
lo cumplía lo sigue cumpliendo. -/
theorem el_destino_en_plazo_no_perjudica (r : Rentas) (d : Destino) (destinos : List Destino)
    (h : d.anio ≤ 4) (hd : CumpleDestinoDeRentas r destinos = true) :
    CumpleDestinoDeRentas r (d :: destinos) = true := by
  rw [cumple_destino_del_conjunto] at hd ⊢
  rw [el_destino_en_plazo_suma d destinos h]
  unfold AlcanzaElPorcentaje at *
  rw [decide_eq_true_eq] at *
  exact Nat.le_trans hd
    (Nat.mul_le_mul_right 10000 (Nat.le_add_left (destinadoTotal destinos) d.importe))

/-- [LMec 3.2] Ninguna de las tres clases de renta, ya depurada de las exclusiones, supera por sí
sola el total sobre el que se calcula el 70 %. -/
theorem cada_clase_no_supera_el_total (r : Rentas) (clase : ClaseDeRenta) :
    r.importe clase ≤ r.total := by
  cases clase
  · exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)
  · exact Nat.le_trans (Nat.le_add_left _ _) (Nat.le_add_right _ _)
  · exact Nat.le_add_left _ _

/-! ## Exclusiones de la base del 70 % (art. 3.2.b y 3.2.c) -/

/-- [LMec 3.2] Sin rentas de ninguna clase la base del 70 % es cero. -/
example : Rentas.total {} = 0 := by decide

/-- [LMec 3.2.b] La transmisión onerosa de un inmueble afecto reinvertida queda fuera del cómputo:
200.000 € de transmisiones reinvertidos dejan solo los 100 € de explotación. -/
example : Rentas.total
    { deExplotaciones := euros 100
      deTransmisiones := euros 200
      transmisionDeInmuebleAfectoReinvertida := euros 200 } = euros 100 := by decide

/-- [LMec 3.2.b] La base del 70 % de ese caso es de 100.000 €, de modo que 70.000 € destinados
cumplen exactamente. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000
      deTransmisiones := euros 200000
      transmisionDeInmuebleAfectoReinvertida := euros 200000 }
    [{ importe := euros 70000 }] = true := by decide

/-- [LMec 3.2.b] Un céntimo menos no llega al 70 % de la base depurada. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000
      deTransmisiones := euros 200000
      transmisionDeInmuebleAfectoReinvertida := euros 200000 }
    [{ importe := euros 69999 }] = false := by decide

/-- [LMec 3.2.b] Sin reinversión la misma transmisión sí computa: la base son 300.000 € y el 70 %
son 210.000 €, que destinados cumplen. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000, deTransmisiones := euros 200000 }
    [{ importe := euros 210000 }] = true := by decide

/-- [LMec 3.2.b] Los 70.000 € del caso reinvertido no alcanzan el 70 % de los 300.000 € cuando no hay
reinversión. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000, deTransmisiones := euros 200000 }
    [{ importe := euros 70000 }] = false := by decide

/-- [LMec 3.2.c] La dotación patrimonial sale de los demás ingresos: 50.000 € de explotaciones y
150.000 € de otros ingresos de los que 100.000 € son dotación dejan una base de 100.000 €. -/
example : Rentas.total
    { deExplotaciones := euros 50000
      deOtrosIngresos := euros 150000
      dotacionPatrimonial := euros 100000 } = euros 100000 := by decide

/-- [LMec 3.2.c] Con esa base, 70.000 € destinados cumplen el 70 %. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 50000
      deOtrosIngresos := euros 150000
      dotacionPatrimonial := euros 100000 }
    [{ importe := euros 70000 }] = true := by decide

/-- [LMec 3.2.c] Un céntimo por debajo de los 70.000 € no cumple. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 50000
      deOtrosIngresos := euros 150000
      dotacionPatrimonial := euros 100000 }
    [{ importe := euros 69999 }] = false := by decide

/-- [LMec 3.2.c] Sin la dotación patrimonial la base son 200.000 € y los mismos 70.000 € no llegan:
el 70 % son 140.000 €. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 50000, deOtrosIngresos := euros 150000 }
    [{ importe := euros 70000 }] = false := by decide

/-- [LMec 3.2] Las dos exclusiones se acumulan: 100.000 € de explotaciones, una transmisión de
200.000 € reinvertida y 50.000 € de otros ingresos que son dotación dejan la base en 100.000 €. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000
      deTransmisiones := euros 200000
      transmisionDeInmuebleAfectoReinvertida := euros 200000
      deOtrosIngresos := euros 50000
      dotacionPatrimonial := euros 50000 }
    [{ importe := euros 70000 }] = true := by decide

/-- [LMec 3.2.c] La resta trunca en cero: una dotación de 300 € sobre 100 € de otros ingresos deja la
clase en cero y no en un negativo que compensaría otras rentas. -/
example : Rentas.importe { deOtrosIngresos := euros 100, dotacionPatrimonial := euros 300 }
    .otrosIngresos = 0 := by decide

/-- [LMec 3.2.c] Ese truncamiento no rebaja la base de las demás clases: 300.000 € de explotaciones
siguen siendo 300.000 € aunque la dotación exceda los demás ingresos. -/
example : Rentas.total
    { deExplotaciones := euros 300000
      deOtrosIngresos := euros 100
      dotacionPatrimonial := euros 300 } = euros 300000 := by decide

/-- [LMec 3.2.b] La exclusión de la transmisión reinvertida no puede vaciar la base de las demás
clases: 100.000 € de rentas de explotación son la base aunque la reinversión sea de un millón. -/
example : CumpleDestinoDeRentas
    { deExplotaciones := euros 100000
      deTransmisiones := euros 1000
      transmisionDeInmuebleAfectoReinvertida := euros 1000000 }
    [{ importe := euros 70000 }] = true := by decide

/-- [LMec 3.2.c] La dotación patrimonial, recibida en el momento de la constitución o después, no
aumenta la base del 70 %: si la renta y la donación crecen en el mismo importe, la base no se mueve.
-/
theorem la_dotacion_patrimonial_no_entra_en_la_base (r : Rentas) (x : Centimos) :
    (Rentas.mk r.deExplotaciones r.deTransmisiones (r.deOtrosIngresos + x)
        r.transmisionDeInmuebleAfectoReinvertida (r.dotacionPatrimonial + x)).total = r.total := by
  simp [Rentas.total, Rentas.importe, Nat.add_sub_add_right]

/-- [LMec 3.2.b] Lo mismo con la transmisión onerosa de un inmueble afecto cuyo importe se reinvierte:
no aumenta la base del 70 % por mucho que crezca junto con la reinversión. -/
theorem la_transmision_reinvertida_no_entra_en_la_base (r : Rentas) (x : Centimos) :
    (Rentas.mk r.deExplotaciones (r.deTransmisiones + x) r.deOtrosIngresos
        (r.transmisionDeInmuebleAfectoReinvertida + x) r.dotacionPatrimonial).total = r.total := by
  simp [Rentas.total, Rentas.importe, Nat.add_sub_add_right]

/-- [LMec 3.2] El importe computable de una clase nunca supera la renta de esa clase: la exclusión
solo resta. -/
theorem el_importe_no_supera_la_renta (renta exclusion : Centimos) :
    (Rentas.mk 0 renta 0 exclusion 0).importe .transmisiones ≤ renta :=
  Nat.sub_le _ _

/-- [LMec 3.2] Cuando la partida excluida cubre toda la renta de su clase, la clase queda en cero y
el exceso no se traslada a las demás. -/
theorem la_exclusion_se_trunca_en_cero (renta exclusion : Centimos) (h : renta ≤ exclusion) :
    (Rentas.mk 0 renta 0 exclusion 0).importe .transmisiones = 0 := by
  simp [Rentas.importe, Nat.sub_eq_zero_of_le h]

/-! ## Requisitos del número 5.º (art. 3.5) -/

/-- [LMec 3.5] Una entidad con cargos gratuitos, dietas dentro del límite del IRPF y sin retribuir a
administradores en sociedades mercantiles cumple la gratuidad. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos {} = true := by decide

/-- [LMec 3.5] Retribuir los cargos de patrono, representante estatutario o miembro del órgano de
gobierno rompe la gratuidad. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos { cargosGratuitos := false } = false := by decide

/-- [LMec 3.5] Las cantidades percibidas como reembolso de gastos no pueden exceder de los límites del
IRPF para las dietas exceptuadas de gravamen. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos { dietasDentroDelLimiteDelIRPF := false } =
    false := by decide

/-- [LMec 3.5] El administrador que representa a la entidad en una sociedad mercantil puede percibir
retribución por esa condición, pero solo si la reintegra a la entidad representada. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { retribuyeAAdministradoresEnMercantiles := true } = false := by decide

/-- [LMec 3.5] Con el reintegro a la entidad representada la gratuidad se conserva. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { retribuyeAAdministradoresEnMercantiles := true
      losAdministradoresReintegranLaRetribucion := true } = true := by decide

/-- [LMec 3.5] El reintegro no estorba cuando no hay nada que reintegrar. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { losAdministradoresReintegranLaRetribucion := true } = true := by decide

/-- [LMec 3.5] La exención de la letra e) del artículo 2 alcanza a la gratuidad: una federación con
cargos retribuidos cumple el número. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { exenciones := { esFederacionOAsociacion := true }
      cargosGratuitos := false } = true := by decide

/-- [LMec 3.5] Y también al límite de las dietas. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { exenciones := { esFederacionOAsociacion := true }
      dietasDentroDelLimiteDelIRPF := false } = true := by decide

/-- [LMec 3.5] La exención no alcanza a las demás entidades del párrafo primero: una fundación de
investigación con cargos retribuidos no cumple. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { exenciones := { investigacionODesarrollo := true }
      cargosGratuitos := false } = false := by decide

/-- [LMec 3.4] Tampoco alcanza a las fundaciones de conservación del patrimonio histórico, exentas del
número 4.º pero no del 5.º. -/
example : DatosEntidad.CumpleGratuidadDeLosCargos
    { exenciones := { fundacionDePatrimonioHistorico := true }
      cargosGratuitos := false } = false := by decide

/-- [LMec 3.5] La exención del número 5.º solo la da la letra e) del artículo 2. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5 { esFederacionOAsociacion := true } = true := by
  decide

/-- [LMec 3.5] Una entidad de investigación científica no queda exenta de la gratuidad. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5 { investigacionODesarrollo := true } =
    false := by decide

/-- [LMec 3.5] Ni una de asistencia social. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5 { asistenciaSocial := true } = false := by
  decide

/-- [LMec 3.5] Ni una deportiva. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5 { deportiva := true } = false := by decide

/-- [LMec 3.5] Ni una fundación de patrimonio histórico. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5 { fundacionDePatrimonioHistorico := true } =
    false := by decide

/-- [LMec 3.4] Las cinco excepciones del párrafo primero sí eximen del número 4.º: la investigación
científica y el desarrollo tecnológico. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 { investigacionODesarrollo := true } = true := by
  decide

/-- [LMec 3.4] La asistencia social. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 { asistenciaSocial := true } = true := by decide

/-- [LMec 3.4] Las actividades deportivas del artículo 20.Uno.13.º del IVA. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 { deportiva := true } = true := by decide

/-- [LMec 3.4] Las fundaciones de conservación y restauración del patrimonio histórico. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 { fundacionDePatrimonioHistorico := true } =
    true := by decide

/-- [LMec 3.4] Las entidades de la letra e) del artículo 2. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 { esFederacionOAsociacion := true } = true := by
  decide

/-- [LMec 3.4] Una entidad corriente no está exenta de ninguno de los dos números. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero4 {} = false := by decide

/-- [LMec 3.5] Ni tampoco del número 5.º. -/
example : ExencionesDeLosNumeros4Y5.EximeDelNumero5 {} = false := by decide

/-- [LMec 3.5] Quien participa en los resultados económicos de la entidad incumple el número 5.º
aunque los cargos sean gratuitos. -/
example : DatosEntidad.NoParticipaEnLosResultadosEconomicos
    { participaEnLosResultadosEconomicos := true } = false := by decide

/-- [LMec 3.5] Y sin participar en ellos la prohibición se cumple. -/
example : DatosEntidad.NoParticipaEnLosResultadosEconomicos {} = true := by decide

/-- [LMec 3.5] La exención de la letra e) no alcanza a la prohibición de participar en los resultados
económicos, que la federación incumple igual que cualquier otra entidad. -/
example : DatosEntidad.NoParticipaEnLosResultadosEconomicos
    { participaEnLosResultadosEconomicos := true
      exenciones := { esFederacionOAsociacion := true } } = false := by decide

/-- [LMec 3.5] La entidad con cargos gratuitos y sin participación en los resultados cumple el
artículo 3 entero. -/
example : CumpleLosRequisitos {} = true := by decide

/-- [LMec 3.5] Con cargos retribuidos no lo cumple. -/
example : CumpleLosRequisitos { cargosGratuitos := false } = false := by decide

/-- [LMec 3.5] Con dietas fuera del límite del IRPF tampoco. -/
example : CumpleLosRequisitos { dietasDentroDelLimiteDelIRPF := false } = false := by decide

/-- [LMec 3.5] Ni con la retribución de los administradores en sociedades mercantiles sin reintegro. -/
example : CumpleLosRequisitos { retribuyeAAdministradoresEnMercantiles := true } = false := by
  decide

/-- [LMec 3.5] Con el reintegro sí lo cumple. -/
example : CumpleLosRequisitos
    { retribuyeAAdministradoresEnMercantiles := true
      losAdministradoresReintegranLaRetribucion := true } = true := by decide

/-- [LMec 3.5] Un patrono que participa en los resultados económicos rompe el artículo 3 aunque todo
lo demás se cumpla. -/
example : CumpleLosRequisitos { participaEnLosResultadosEconomicos := true } = false := by decide

/-- [LMec 3.5] La federación exenta de la gratuidad cumple el artículo 3 con cargos retribuidos. -/
example : CumpleLosRequisitos
    { exenciones := { esFederacionOAsociacion := true }
      cargosGratuitos := false } = true := by decide

/-- [LMec 3.5] La misma federación no lo cumple si sus patronos participan en los resultados
económicos: la exención no llega al párrafo cuarto. -/
example : CumpleLosRequisitos
    { exenciones := { esFederacionOAsociacion := true }
      cargosGratuitos := false
      participaEnLosResultadosEconomicos := true } = false := by decide

/-- [LMec 3.5] La participación a través de persona o entidad interpuesta incumple igual: el módulo la
recibe ya afirmada en el dato, sea cual sea la exención invocada. -/
example : CumpleLosRequisitos
    { participaEnLosResultadosEconomicos := true
      exenciones := { investigacionODesarrollo := true } } = false := by decide

/-- [LMec 3.5] Sin la exención de la letra e), la gratuidad exige las tres condiciones del párrafo
primero a la vez. -/
theorem la_gratuidad_exige_las_tres_condiciones (e : DatosEntidad)
    (h : e.exenciones.EximeDelNumero5 = false) :
    (DatosEntidad.CumpleGratuidadDeLosCargos e = true ↔
      e.cargosGratuitos = true ∧ e.dietasDentroDelLimiteDelIRPF = true ∧
        (!e.retribuyeAAdministradoresEnMercantiles ||
          e.losAdministradoresReintegranLaRetribucion) = true) := by
  unfold DatosEntidad.CumpleGratuidadDeLosCargos
  simp [h, Bool.and_eq_true, and_assoc]

/-- [LMec 3.5] Ninguna entidad que participe en los resultados económicos cumple el artículo 3, sea
cual sea su clase y su grado de cumplimiento de los demás números. -/
theorem la_participacion_en_los_resultados_rompe_el_articulo (e : DatosEntidad) (c : Criterios)
    (h : e.participaEnLosResultadosEconomicos = true) : CumpleLosRequisitos e c = false := by
  simp [CumpleLosRequisitos, DatosEntidad.NoParticipaEnLosResultadosEconomicos, h]

/-- [LMec 3.5] La única entidad exenta de la gratuidad es la de la letra e), que lo está también del
requisito de destinatarios principales del número 4.º: la exención del 5.º nunca es más amplia. -/
theorem la_exencion_del_quinto_implica_la_del_cuarto (e : ExencionesDeLosNumeros4Y5)
    (h : e.EximeDelNumero5 = true) : e.EximeDelNumero4 = true := by
  unfold ExencionesDeLosNumeros4Y5.EximeDelNumero4 ExencionesDeLosNumeros4Y5.EximeDelNumero5 at *
  simp_all

/-- [LMec 3.5] La exención del párrafo segundo no toca la prohibición de participar en los resultados:
alcanza solo a la gratuidad y al reembolso de gastos, de modo que la federación sigue sujeta a ella. -/
theorem la_letra_e_no_toca_los_resultados (e : DatosEntidad) :
    DatosEntidad.NoParticipaEnLosResultadosEconomicos
        { e with exenciones := { esFederacionOAsociacion := true } } =
      DatosEntidad.NoParticipaEnLosResultadosEconomicos e := rfl

/-! ## Tipo del 10 por 100 en el Impuesto sobre Sociedades (art. 10) -/

/-- [LMec 10] El tipo de gravamen del artículo es el 10 por 100. -/
example : tipoImpositivo = 1000 := rfl

/-- [LMec 10] Una base de 1.000 € tributa 100 €. -/
example : cuotaIntegra (euros 1000) = euros 100 := by decide

/-- [LMec 10] Una base de 100.000 € tributa 10.000 €. -/
example : cuotaIntegra (euros 100000) = euros 10000 := by decide

/-- [LMec 10] La base cero no genera cuota. -/
example : cuotaIntegra 0 = 0 := by decide

/-- [LMec 10] La cuota se trunca al céntimo: nueve céntimos de base no llegan a un céntimo de cuota. -/
example : cuotaIntegra 9 = 0 := by decide

/-- [LMec 10] Diez céntimos de base dan un céntimo de cuota. -/
example : cuotaIntegra 10 = 1 := by decide

/-- [LMec 10] Un euro de base tributa diez céntimos. -/
example : cuotaIntegra (euros 1) = 10 := by decide

/-- [LMec 10] Quince euros de base tributan 1,50 €. -/
example : cuotaIntegra (euros 15) = 150 := by decide

/-- [LMec 8.1] Solo las rentas de explotaciones no exentas entran en la base imponible: de 100 €
exentos y 200 € no exentos la base son 200 €. -/
example : BaseImponible [(euros 100, true), (euros 200, false)] = euros 200 := by decide

/-- [LMec 8.1] Si todas las rentas son exentas la base es cero. -/
example : BaseImponible [(euros 100, true), (euros 200, true)] = 0 := by decide

/-- [LMec 8.1] Sin rentas, base cero. -/
example : BaseImponible [] = 0 := by decide

/-- [LMec 8.1] [LMec 10] La cuota íntegra del régimen es el 10 % de la base imponible de las rentas no
exentas: 200 € de base dejan 20 € de cuota. -/
example : cuotaIntegra (BaseImponible [(euros 100, true), (euros 200, false)]) = euros 20 := by
  decide

/-- [LMec 10] El tipo del 10 por 100 hace que la cuota sea la décima parte de cada euro de base. -/
theorem el_tipo_es_la_decima_parte_de_cada_euro (n : Nat) : cuotaIntegra (euros n) = n * 10 := by
  unfold cuotaIntegra tipoImpositivo aplicarPuntosBasicos euros
  rw [Nat.mul_assoc n 100 1000, show 100 * 1000 = 10 * 10000 by decide,
    ← Nat.mul_assoc n 10 10000, Nat.mul_div_cancel (n * 10) (by decide : 0 < 10000)]

/-- [LMec 10] El tipo del 10 por 100 nunca puede generar una cuota superior a la base: el gravamen no
confisca. -/
theorem la_cuota_no_supera_la_base (base : Centimos) : cuotaIntegra base ≤ base :=
  porcentaje_no_supera_el_importe base tipoImpositivo (by decide)

/-! ## Deducción en el Impuesto sobre la Renta de las Personas Físicas (art. 19) -/

/-- [LMec 19.1] El primer tramo de la escala son 250 euros. -/
example : tramoInicialDelIRPF = euros 250 := rfl

/-- [LMec 19.1] El porcentaje del primer tramo es el 80 por 100. -/
example : tipoDelTramoInicial = 8000 := rfl

/-- [LMec 19.1] El resto de la base va al 40 por 100. -/
example : tipoDelResto = 4000 := rfl

/-- [LMec 19.1] En favor de una entidad fidelizada el resto va al 45 por 100. -/
example : tipoDelRestoConFidelizacion = 4500 := rfl

/-- [LMec 19.1] Sin donativos no hay deducción. -/
example : deduccionIRPF [] = 0 := by decide

/-- [LMec 19.1] Un donativo de importe cero no deduce nada. -/
example : deduccionIRPF [{ importe := 0 }] = 0 := by decide

/-- [LMec 19.1] Cien euros de donativo deducen 80 €: el 80 % del tramo inicial. -/
example : deduccionIRPF [{ importe := euros 100 }] = euros 80 := by decide

/-- [LMec 19.1] Los 250 euros exactos deducen 200 € y no hay resto que pasar al 40 %. -/
example : deduccionIRPF [{ importe := euros 250 }] = euros 200 := by decide

/-- [LMec 19.1] Con 251 € el euro que excede los 250 va al 40 %, es decir 40 céntimos. -/
example : deduccionIRPF [{ importe := euros 251 }] = euros 200 + 40 := by decide

/-- [LMec 19.1] El mismo exceso de un euro en favor de una entidad fidelizada va al 45 %: 45
céntimos. -/
example : deduccionIRPF [{ importe := euros 251, fidelizada := true }] = euros 200 + 45 := by decide

/-- [LMec 19.1] Un donativo de 1.000 € no fidelizado deduce 200 € del primer tramo y 300 € del
resto. -/
example : deduccionIRPF [{ importe := euros 1000 }] = euros 500 := by decide

/-- [LMec 19.1] El mismo donativo a una entidad fidelizada deduce 200 € y 337,50 €. -/
example : deduccionIRPF [{ importe := euros 1000, fidelizada := true }] = euros 537 + 50 := by decide

/-- [LMec 19.1] La fidelización no toca el primer tramo: 250 € deducen 200 € aunque la entidad esté
fidelizada, porque no hay exceso sobre el que aplicar el 45 %. -/
example : deduccionIRPF [{ importe := euros 250, fidelizada := true }] = euros 200 := by decide

/-- [LMec 19.1] Dos donativos de 200 € a entidades fidelizadas comparten un único tramo de 250 € al
80 % y el exceso de 150 € va al 45 %: 267,50 €. -/
example : deduccionIRPF [{ importe := euros 200, fidelizada := true },
    { importe := euros 200, fidelizada := true }] = euros 267 + 50 := by decide

/-- [LMec 19.1] Con la lectura de un tramo por entidad, los mismos 200 € + 200 € deducen 160 € cada
uno, 320 € en total. -/
example : deduccionIRPF [{ importe := euros 200, fidelizada := true },
    { importe := euros 200, fidelizada := true }] { tramoInicialPorEntidad := true } =
      euros 320 := by decide

/-- [LMec 19.1] La fidelización no se contagia: con 500 € a una entidad fidelizada y 500 € a otra que
no lo está, solo los primeros van al 45 % y la deducción es 525 €. -/
example : deduccionIRPF [{ importe := euros 500, fidelizada := true },
    { importe := euros 500 }] = euros 525 := by decide

/-- [LMec 19.1] El tramo de 250 € se aplica una sola vez al conjunto de los donativos: dos donativos
de 1.000 € deducen 200 € y el 40 % de 1.750 €. -/
example : deduccionIRPF [{ importe := euros 1000 }, { importe := euros 1000 }] = euros 900 := by
  decide

/-- [LMec 19.1] El reparto del 45 % no puede exceder del exceso del conjunto: con 200 € a una entidad
fidelizada y 800 € a otra que no lo está, el exceso es de 750 € y solo los 200 € fidelizados van al
45 %; la deducción es 200 € del primer tramo, 90 € al 45 % y 220 € al 40 %. -/
example : deduccionIRPF [{ importe := euros 200, fidelizada := true },
    { importe := euros 800 }] = euros 200 + euros 90 + euros 220 := by decide

/-- [LMec 19.1] Un donativo de un céntimo no deduce nada por truncamiento del 80 %. -/
example : deduccionIRPF [{ importe := 1 }] = 0 := by decide

/-- [LMec 19.1] La deducción de una sola entidad hasta 250 € es el 80 % de la base. -/
example : deduccionDeUnaEntidad (euros 250) false = euros 200 := by decide

/-- [LMec 19.1] Con la entidad fidelizada la deducción del tramo inicial no cambia. -/
example : deduccionDeUnaEntidad (euros 250) true = euros 200 := by decide

/-- [LMec 19.1] Un donativo de 1.000 € a una entidad no fidelizada: 200 € y 300 €. -/
example : deduccionDeUnaEntidad (euros 1000) false = euros 500 := by decide

/-- [LMec 19.1] El mismo donativo a una entidad fidelizada: 200 € y 337,50 €. -/
example : deduccionDeUnaEntidad (euros 1000) true = euros 537 + 50 := by decide

/-- [LMec 19.1] La base cero no deduce. -/
example : deduccionDeUnaEntidad 0 true = 0 := by decide

/-- [LMec 19.1] Un euro de base no fidelizada deduce 80 céntimos. -/
example : deduccionDeUnaEntidad (euros 1) false = 80 := by decide

/-- [LMec 19.1] Tres donativos iguales dejan la entidad fidelizada: la ley no exige importes
crecientes. -/
example : (Historial.mk (euros 1000) (euros 1000) (euros 1000)).Fidelizada = true := by decide

/-- [LMec 19.1] Si el donativo de este ejercicio baja respecto del anterior, no hay fidelización. -/
example : (Historial.mk (euros 500) (euros 1000) (euros 1000)).Fidelizada = false := by decide

/-- [LMec 19.1] Quien empezó a donar el año anterior no fideliza con la lectura adoptada: hacen falta
donativos en los dos períodos impositivos inmediatos anteriores. -/
example : (Historial.mk (euros 1000) (euros 1000) 0).Fidelizada = false := by decide

/-- [LMec 19.1] Con la lectura que solo compara importes, ese mismo donante sí fideliza. -/
example : (Historial.mk (euros 1000) (euros 1000) 0).Fidelizada
    { fidelizacionRequiereDosEjercicios := false } = true := by decide

/-- [LMec 19.1] La fidelización no exige donativos de importe creciente, sino igual o superior: tres
donativos iguales la producen. -/
theorem el_donativo_igual_mantiene_la_fidelizacion (importe : Centimos) (h : 0 < importe) :
    (Historial.mk importe importe importe).Fidelizada = true := by
  unfold Historial.Fidelizada
  simp [h]

/-- [LMec 19.1] Quien dona lo mismo o más que en los dos ejercicios anteriores conserva la
fidelización. -/
theorem el_donativo_sostenido_mantiene_la_fidelizacion (este anterior previo : Centimos)
    (h1 : 0 < anterior) (h0 : 0 < previo) (ha : anterior ≤ este) (hp : previo ≤ anterior) :
    (Historial.mk este anterior previo).Fidelizada = true := by
  unfold Historial.Fidelizada
  simp [h1, h0, ha, hp]

/-- [LMec 19.1] La deducción de una entidad no baja al subir la base: donar más nunca reduce la
deducción. -/
theorem la_deduccion_crece_con_la_base (b1 b2 : Centimos) (fidelizada : Bool) (h : b1 ≤ b2) :
    deduccionDeUnaEntidad b1 fidelizada ≤ deduccionDeUnaEntidad b2 fidelizada := by
  unfold deduccionDeUnaEntidad
  exact Nat.add_le_add (aplicarPuntosBasicos_mono _ (min_monotono b1 b2 _ h))
    (aplicarPuntosBasicos_mono _ (resto_monotono b1 b2 _ h))

/-- [LMec 19.1] Nadie deduce en el IRPF más de lo que ha donado: la escala del 80 % y del 40 % nunca
devuelve un importe superior a la base. -/
theorem la_deduccion_no_supera_lo_donado (base : Centimos) (fidelizada : Bool) :
    deduccionDeUnaEntidad base fidelizada ≤ base := by
  have htramo : tipoDelTramoInicial ≤ 10000 := by decide
  have hresto : (if fidelizada then tipoDelRestoConFidelizacion else tipoDelResto) ≤ 10000 := by
    cases fidelizada <;> decide
  refine Nat.le_trans (Nat.add_le_add (porcentaje_no_supera_el_importe _ _ htramo)
    (porcentaje_no_supera_el_importe _ _ hresto)) ?_
  exact Nat.le_of_eq (Nat.add_sub_of_le (Nat.min_le_left _ _))

/-! ## Límite de la base de la deducción del IRPF (art. 19.2) -/

/-- [LMec 19.2] El porcentaje del límite no lo fija esta ley, que se remite al artículo 69.1 de la Ley
35/2006: el módulo lo lleva como parámetro y por defecto en el 10 por 100. -/
example : limiteBaseLiquidablePorDefecto = 1000 := rfl

/-- [LMec 19.2] Con una base liquidable de 15.000 € y el límite del 10 %, la base computable son
1.500 € aunque se hayan donado 2.000 €. -/
example : baseComputableIRPF (euros 2000) (euros 15000) limiteBaseLiquidablePorDefecto =
    euros 1500 := by decide

/-- [LMec 19.2] Si lo donado cabe en el límite, la base computable es lo donado. -/
example : baseComputableIRPF (euros 1000) (euros 15000) limiteBaseLiquidablePorDefecto =
    euros 1000 := by decide

/-- [LMec 19.2] Con 10.000 € de base liquidable el límite son 1.000 € y un donativo de 2.000 € se
recorta a la mitad. -/
example : baseComputableIRPF (euros 2000) (euros 10000) limiteBaseLiquidablePorDefecto =
    euros 1000 := by decide

/-- [LMec 19.2] Sin base liquidable no hay base computable: el límite es cero. -/
example : baseComputableIRPF (euros 2000) 0 limiteBaseLiquidablePorDefecto = 0 := by decide

/-- [LMec 19.2] Con el límite del 15 % de las actividades prioritarias, los mismos 2.000 € sobre
15.000 € caben enteros. -/
example : baseComputableIRPF (euros 2000) (euros 15000) 1500 = euros 2000 := by decide

/-- [LMec 19.2] La base computable nunca supera lo donado: el límite recorta, no amplía. -/
theorem la_base_computable_no_supera_lo_donado (base baseLiquidable : Centimos)
    (limite : PuntosBasicos) : baseComputableIRPF base baseLiquidable limite ≤ base :=
  Nat.min_le_left _ _

/-- [LMec 19.2] La base computable tampoco supera el porcentaje de la base liquidable, que es el
límite que fija la remisión al artículo 69.1 de la Ley 35/2006. -/
theorem la_base_computable_no_supera_el_limite (base baseLiquidable : Centimos)
    (limite : PuntosBasicos) :
    baseComputableIRPF base baseLiquidable limite ≤ aplicarPuntosBasicos baseLiquidable limite :=
  Nat.min_le_right _ _

/-! ## Deducción en el Impuesto sobre Sociedades (art. 20) -/

/-- [LMec 20.1] El porcentaje general de la deducción es el 40 por 100. -/
example : tipoGeneralEnElIS = 4000 := rfl

/-- [LMec 20.1] El porcentaje en favor de las entidades fidelizadas es el 50 por 100. -/
example : tipoFidelizadoEnElIS = 5000 := rfl

/-- [LMec 20.2] El límite de la base de la deducción es el 15 por 100 de la base imponible. -/
example : limiteDeLaBaseEnElIS = 1500 := rfl

/-- [LMec 20.1] 10.000 € de base sobre 100.000 € de base imponible deducen 4.000 € al 40 %. -/
example : deduccionIS (euros 10000) (euros 100000) false = euros 4000 := by decide

/-- [LMec 20.1] Los mismos 10.000 € a una entidad fidelizada deducen 5.000 € al 50 %. -/
example : deduccionIS (euros 10000) (euros 100000) true = euros 5000 := by decide

/-- [LMec 20.2] Con 20.000 € de base el límite del 15 % son 15.000 €, y el 40 % de esos 15.000 € son
6.000 €. -/
example : deduccionIS (euros 20000) (euros 100000) false = euros 6000 := by decide

/-- [LMec 20.1] [LMec 20.2] Los mismos 20.000 € con fidelización: el 50 % de 15.000 € son 7.500 €. -/
example : deduccionIS (euros 20000) (euros 100000) true = euros 7500 := by decide

/-- [LMec 20.2] La base que coincide exactamente con el 15 % de la base imponible entra entera: el
precepto dice «no podrán exceder». -/
example : deduccionIS (euros 15000) (euros 100000) false = euros 6000 := by decide

/-- [LMec 20.2] Un euro más de base ya no aumenta la deducción: el límite la congela en 6.000 €. -/
example : deduccionIS (euros 15001) (euros 100000) false = euros 6000 := by decide

/-- [LMec 20.2] La base deducible es el menor entre lo donado y el 15 % de la base imponible. -/
example : baseDeducibleEnElIS (euros 20000) (euros 100000) = euros 15000 := by decide

/-- [LMec 20.2] Si lo donado cabe, la base deducible es lo donado. -/
example : baseDeducibleEnElIS (euros 10000) (euros 100000) = euros 10000 := by decide

/-- [LMec 20.2] Con base imponible cero no hay base deducible: el 15 % de cero es cero. -/
example : baseDeducibleEnElIS (euros 10000) 0 = 0 := by decide

/-- [LMec 20.2] Sin base de deducción no hay deducción. -/
example : deduccionIS 0 (euros 100000) false = 0 := by decide

/-- [LMec 20.2] El excedente que no cabe en el límite es lo arrastrable: 20.000 € donados sobre
100.000 € de base imponible dejan 5.000 € para los diez años siguientes. -/
example : excedenteArrastrable (euros 20000) (euros 100000) = euros 5000 := by decide

/-- [LMec 20.2] Si lo donado cabe en el límite no hay nada que arrastrar. -/
example : excedenteArrastrable (euros 10000) (euros 100000) = 0 := by decide

/-- [LMec 20.1] 100 € de donativo sobre 100.000 € de base imponible deducen 40 € al 40 %. -/
example : deduccionIS (euros 100) (euros 100000) false = euros 40 := by decide

/-- [LMec 20.1] Los mismos 100 € con fidelización deducen 50 €. -/
example : deduccionIS (euros 100) (euros 100000) true = euros 50 := by decide

/-- [LMec 20.2] Con 50.000 € de base imponible el límite son 7.500 €, de modo que 10.000 € donados
deducen el 40 % de 7.500 €. -/
example : deduccionIS (euros 10000) (euros 50000) false = euros 3000 := by decide

/-- [LMec 20.1] [LMec 20.2] Con la fidelización, los mismos 10.000 € sobre 50.000 € deducen el 50 % de
7.500 €. -/
example : deduccionIS (euros 10000) (euros 50000) true = euros 3750 := by decide

/-- [LMec 20.2] El excedente es aplicable en el período siguiente. -/
example : AplicableEnElAnio 1 = true := by decide

/-- [LMec 20.2] El décimo año todavía entra en el arrastre. -/
example : AplicableEnElAnio 10 = true := by decide

/-- [LMec 20.2] El undécimo ya no. -/
example : AplicableEnElAnio 11 = false := by decide

/-- [LMec 20.2] El período en que se generó no se cuenta como arrastre. -/
example : AplicableEnElAnio 0 = false := by decide

/-- [LMec 20.2] Lo que no cabe en el límite más lo que sí cabe agota la base de la deducción: nada se
pierde por el camino salvo el plazo. -/
theorem el_excedente_y_la_base_suman_la_base_de_la_deduccion (base baseImponible : Centimos) :
    excedenteArrastrable base baseImponible + baseDeducibleEnElIS base baseImponible = base :=
  Nat.sub_add_cancel (Nat.min_le_left _ _)

/-- [LMec 20.2] La deducción del Impuesto sobre Sociedades nunca supera la base de la deducción: el
40 % y el 50 % son ambos menores que la unidad. -/
theorem la_deduccion_del_is_no_supera_la_base (base baseImponible : Centimos)
    (fidelizada : Bool) : deduccionIS base baseImponible fidelizada ≤ base := by
  unfold deduccionIS tipoFidelizadoEnElIS tipoGeneralEnElIS
  refine Nat.le_trans (porcentaje_no_supera_el_importe _ _ ?_) (Nat.min_le_left _ _)
  cases fidelizada <;> decide

/-- [LMec 20.2] La deducción del Impuesto sobre Sociedades queda acotada por el 50 % del 15 % de la
base imponible: ni el 40 % general ni el 50 % por fidelización pueden superar ese techo. -/
theorem la_deduccion_del_is_no_supera_el_quince (base baseImponible : Centimos)
    (fidelizada : Bool) :
    deduccionIS base baseImponible fidelizada ≤
      aplicarPuntosBasicos (aplicarPuntosBasicos baseImponible limiteDeLaBaseEnElIS)
        tipoFidelizadoEnElIS := by
  unfold deduccionIS tipoFidelizadoEnElIS tipoGeneralEnElIS
  refine Nat.le_trans (aplicarPuntosBasicos_mono _ (Nat.min_le_right _ _)) ?_
  cases fidelizada <;> exact aplicarPuntosBasicos_mono_pb (by decide)

/-- [LMec 20.2] Pasados los diez años el excedente ya no se aplica en ningún caso. -/
theorem el_excedente_caduca_a_los_diez_anios (anios : Nat) (h : 10 < anios) :
    AplicableEnElAnio anios = false := by
  unfold AplicableEnElAnio aniosDeArrastre
  exact decide_eq_false (by omega)

/-! ## Integración del artículo 10 con las deducciones del donante -/

/-- [LMec 21.1] El contribuyente del IRNR sin establecimiento permanente aplica la escala del artículo
19 sobre una base limitada al 15 % de la base imponible: 15.000 € de base computable sobre 100.000 €
deducen 200 € y el 40 % de 14.750 €. -/
example : deduccionIRNR false (euros 40000) (euros 100000) false = euros 6100 := by decide

/-- [LMec 21.2] Con establecimiento permanente se aplica la deducción del artículo 20 y el resultado
coincide con el del Impuesto sobre Sociedades. -/
example : deduccionIRNR true (euros 10000) (euros 100000) false = euros 4000 := by decide

/-- [LMec 20.1] [LMec 21.2] La misma base con fidelización da el 50 % también en el IRNR con
establecimiento permanente. -/
example : deduccionIRNR true (euros 10000) (euros 100000) true = euros 5000 := by decide

/-- [LMec 10] [LMec 20.2] Una entidad que tributa por el 10 % de 100.000 € de rentas no exentas paga
10.000 € y esos mismos 100.000 € le permiten deducir por mecenazgo hasta el 15 %. -/
example : cuotaIntegra (euros 100000) = euros 10000 ∧
    baseDeducibleEnElIS (euros 20000) (euros 100000) = euros 15000 := by decide

/-- [LMec 22] Las actividades prioritarias elevan el tipo en cinco puntos como máximo, de modo que el
40 % del artículo 20.1 puede llegar al 45 %. -/
example : tipoConActividadPrioritaria tipoGeneralEnElIS true 500 = 4500 := by decide

/-- [LMec 22] La elevación no se aplica cuando la actividad no es prioritaria. -/
example : tipoConActividadPrioritaria tipoGeneralEnElIS false 500 = 4000 := by decide

end LeyEspanola.Pruebas.AdversarialesMecenazgo
