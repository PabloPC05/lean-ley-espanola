import LeyEspanola.ITPAJD

/-!
# Pruebas adversariales del ITP y AJD (RDLeg 1/1993)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/ITPAJD/TransmisionesYActosJuridicos.lean`. Cada caso se escribe contra el texto oficial del
BOE (`BOE-A-1993-25359`, fuente actualizada a 26/11/2026), no contra los `example` del módulo probado: se
busca la frontera exacta —el acto que queda justo dentro y el que queda justo fuera— y la propiedad que
debe valer para todo dato (la base que nunca baja del valor de referencia, el exceso de adjudicación que
solo aparece pasado el 50 por 100, la rehabilitación que grava una sola vez).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`6 % = 600`, `1 % = 100`, `0,50 % = 50`), como en `LeyEspanola.ITPAJD.Tipos`.

Criterio de las fronteras: la Ley dice «exceda del 50 por 100», «no exceda», «superior a», «hasta»,
«más de», «por plazo no superior a dieciocho meses». El límite entra en el efecto cuando el texto usa
«hasta», «no exceda» o «igual o superior», y queda fuera cuando usa «exceda de», «superior a» o «más
de». Cada caso lleva en el comentario la lectura que aplica.

Cobertura: 156 comprobaciones `example ... := by decide` y 23 teoremas de regresión en nueve bloques:

1. `Incompatibilidad`: el par prohibido del art. 1.2 y la indiferencia del documento notarial.
2. `DelimitaciónIVAyTPO`: el art. 7.5 en la redacción de la Ley 11/2021, con la excepción de las
   entregas y arrendamientos de inmuebles exentos del IVA y la de los inmuebles transmitidos dentro de
   un patrimonio empresarial no sujeto, y la consecuencia del art. 18.1 sobre el reparto entre IVA y AJD.
3. `ValorDeReferencia`: la base del art. 10.2 (`max VR (max declarado precio)`) y la desaparición del
   valor de mercado cuando hay valor de referencia.
4. `ExcesoDeAdjudicacion`: el umbral del 50 por 100 del art. 7.2.B, la salvedad del Impuesto sobre el
   Patrimonio y la bifurcación sobre el valor del título.
5. `TiposYEscalas`: los tres tipos supletorios del art. 11.1, el acto mixto del art. 11.2 y los tramos
   de la escala de arrendamientos del art. 12.1.
6. `OperacionesSocietarias`: la exención del art. 45.I.B.11, el 1 por 100 del art. 26, el sujeto pasivo
   socio del art. 23.b) y las no sujeciones de los arts. 19.2, 20.2 y 21.
7. `ActosJuridicosDocumentados`: el prestamista del art. 29 tras el RDL 17/2018, los cuatro requisitos
   y las dos exclusiones de la cuota gradual del art. 31.2, la escala de las letras del art. 37.1, la
   rehabilitación de grandezas y títulos del art. 43 y el 0,50 por 100 de las anotaciones del art. 44.
8. `Exenciones`: los arts. 45.I.B.25, 45.I.B.26 y 45.II con las dos lecturas de la exención del número
   25, y la bonificación del 50 por 100 de Ceuta y Melilla del art. 57 bis.
9. `Gestion`: los arts. 52 a 58 con las fronteras de presentación, plazo, competencia y devolución.

Lo que las pruebas no alcanzan, por no estar declarado en el módulo probado: el art. 15.1 se prueba solo
por `ConceptosLiquidables` (una sola liquidación, la del préstamo) y no por su cuota, porque el módulo no
declara ninguna cuota propia de la garantía del préstamo; el art. 38 queda fuera porque el módulo lo
registra como no formalizado, y los arts. 46 a 48 solo en sus fronteras de comprobación y plazo, no en la
tasación pericial contradictoria, que el módulo no desarrolla.

Lo que las pruebas dejan a la vista en el módulo probado, sin corregirlo aquí porque no se edita el módulo
bajo prueba:

* `CuotaDeLaLetraDeCambio` y `CuotaDeTransmisionDeValores` liquidan la fila del exceso **en lugar de**
  sumarla al último tramo fijo de la escala: al pasar de 192.323,87 € la letra cae de 538,51 € a 0,01 €, y
  al pasar de 12.020,24 € la transmisión de valores cae de 14,42 € a 0,06 €. Los arts. 37.1 y 12.3 miden
  el exceso sobre el límite del último tramo («por lo que exceda de 192.323,87 euros, a 0,018 euros por
  cada 6,01 o fracción», «exceso: 0,066111 euros por cada 60,10 o fracción»), pero no suprimen el importe
  fijo de ese tramo: la propia escala de arrendamientos del art. 12.1 lo confirma, porque su última fila
  aplicada a la base entera reproduce prácticamente los 30,77 € del tramo anterior (3.079 céntimos frente
  a 3.077), que es lo que la hace continua. Las dos caídas se prueban en el bloque 5 (valores) y en el
  bloque 7 (letras).
-/

namespace LeyEspanola.Pruebas.AdversarialesITPAJD

open LeyEspanola.ITPAJD LeyEspanola.ITPAJD.TransmisionesYActosJuridicos

/-! ## 1. Incompatibilidad de modalidades y documento notarial (arts. 1.1 y 1.2) -/

/-- [LITPAJD 1.2] Un mismo acto no puede liquidarse a la vez por transmisiones patrimoniales onerosas y
por operaciones societarias. -/
example : ¬ Compatible { tpo := true, os := true } := by
  decide

/-- [LITPAJD 1.2] La aportación de un inmueble a una sociedad que se constituye no se liquida dos veces:
acumular la transmisión (TPO) y la operación societaria (OS) está prohibido. -/
example : ¬ Compatible { tpo := true, os := true, ajd := false } := by
  decide

/-- [LITPAJD 1.2] Con una sola de las dos modalidades en conflicto el acto es compatible, aunque sea
además un documento notarial sujeto a actos jurídicos documentados. -/
example : Compatible { tpo := true, os := false, ajd := true } := by
  decide

/-- [LITPAJD 1.2] La escritura de una operación societaria soporta la cuota gradual del art. 31.2 sin
romper el art. 1.2: la incompatibilidad no alcanza a los actos jurídicos documentados. -/
example : Compatible { tpo := false, os := true, ajd := true } := by
  decide

/-- [LITPAJD 1.2] Solo por actos jurídicos documentados no hay nada que incompatibilizar. -/
example : Compatible { tpo := false, os := false, ajd := true } := by
  decide

/-- [LITPAJD 1.2] Las tres modalidades a la vez siguen siendo incompatibles, porque basta el par
prohibido. -/
example : ¬ Compatible { tpo := true, os := true, ajd := true } := by
  decide

/-- [LITPAJD 1.1] Sin ningún concepto no hay incompatibilidad que apreciar. -/
example : Compatible { tpo := false, os := false, ajd := false } := by
  decide

/-- [LITPAJD 1.2] La compatibilidad no depende de la modalidad documental: el mismo par TPO/OS que es
incompatible sigue siéndolo con y sin documento notarial. -/
example : Compatible { tpo := true, os := false, ajd := false } := by
  decide

/-- [LITPAJD 1.2] La modalidad de actos jurídicos documentados es indiferente a la incompatibilidad: el
documento notarial no la crea ni la borra, que se decide solo en el par TPO/OS. -/
theorem el_ajd_no_altera_la_incompatibilidad (t o : Bool) :
    Compatible { tpo := t, os := o, ajd := true } ↔ Compatible { tpo := t, os := o, ajd := false } := by
  unfold Compatible
  cases t <;> cases o <;> decide

/-- [LITPAJD 1.2] Si un acto es compatible, al menos una de las dos modalidades en conflicto está ausente:
el precepto no admite que se liquide por las dos a la vez. -/
theorem transmisiones_y_operaciones_societarias_se_excluyen (c : Conceptos) (h : Compatible c) :
    c.tpo = false ∨ c.os = false := by
  rcases c with ⟨t, o, a⟩
  cases t <;> cases o
  · exact Or.inl rfl
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact absurd ⟨rfl, rfl⟩ h

/-! ## 2. Delimitación con el IVA (art. 7.5, redacción de la Ley 11/2021) -/

/-- [LITPAJD 7.5] Un empresario que entrega un inmueble en una operación sujeta y no exenta al IVA no
queda sujeto por transmisiones patrimoniales onerosas. -/
example :
    NoSujetaPorIVA {
      transmitenteEmpresarioOProfesional := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = true := by
  decide

/-- [LITPAJD 7.5] Basta que la operación esté sujeta al IVA para la no sujeción, aunque no se declare la
condición de empresario del transmitente. -/
example :
    NoSujetaPorIVA {
      sujetaAlIVA := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = true := by
  decide

/-- [LITPAJD 7.5] La entrega de un inmueble exenta del IVA sí queda sujeta a transmisiones patrimoniales
onerosas: es la excepción que la Ley 11/2021 mantuvo. -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = false := by
  decide

/-- [LITPAJD 7.5] La misma excepción alcanza a la constitución o transmisión de un derecho real de uso y
disfrute sobre inmueble exento del IVA. -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      inmueble := true
      derechoDeUsoYDisfruteSobreInmueble := true } = false := by
  decide

/-- [LITPAJD 7.5] Si se renuncia a la exención del IVA, la operación vuelve a la no sujeción aunque
recaiga sobre un inmueble: ya no «goza de exención». -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      renunciaALaExencion := true
      sujetaAlIVA := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = true := by
  decide

/-- [LITPAJD 7.5] La renuncia a la exención basta por sí sola, sin declarar además la sujeción al IVA, si
el transmitente es empresario. -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      renunciaALaExencion := true
      transmitenteEmpresarioOProfesional := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = true := by
  decide

/-- [LITPAJD 7.5] Trampa: la renuncia a la exención no devuelve la operación al IVA si no consta ni la
condición de empresario ni la sujeción, de modo que la entrega del inmueble sigue sujeta al impuesto. -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      renunciaALaExencion := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true } = false := by
  decide

/-- [LITPAJD 7.5] La excepción de los inmuebles no alcanza a los bienes muebles: la entrega de un mueble
exenta del IVA no queda sujeta. -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      inmueble := false
      entregaOArrendamientoDeInmueble := true } = true := by
  decide

/-- [LITPAJD 7.5] Una operación exenta del IVA que no sea entrega ni arrendamiento de inmueble ni derecho
de uso sobre él no queda sujeta, aunque se declare que recae sobre un inmueble. -/
example :
    NoSujetaPorIVA {
      exentaEnIVA := true
      inmueble := true
      entregaOArrendamientoDeInmueble := false
      derechoDeUsoYDisfruteSobreInmueble := false } = true := by
  decide

/-- [LITPAJD 7.5] La entrega de un inmueble incluida en la transmisión de un patrimonio empresarial no
sujeta al IVA vuelve a quedar sujeta aunque el transmitente sea empresario. -/
example :
    NoSujetaPorIVA {
      transmitenteEmpresarioOProfesional := true
      inmueble := true
      entregaOArrendamientoDeInmueble := true
      patrimonioEmpresarialNoSujetoAlIVA := true } = false := by
  decide

/-- [LITPAJD 7.5] Trampa: la salvedad del patrimonio empresarial no sujeta solo alcanza a las entregas.
El derecho real de uso y disfrute incluido en ese patrimonio sigue sin quedar sujeto. -/
example :
    NoSujetaPorIVA {
      transmitenteEmpresarioOProfesional := true
      inmueble := true
      derechoDeUsoYDisfruteSobreInmueble := true
      patrimonioEmpresarialNoSujetoAlIVA := true } = true := by
  decide

/-- [LITPAJD 7.5] Sin empresario, sin sujeción al IVA y sin exención no hay regla de no sujeción que
aplicar: la operación tributa por transmisiones patrimoniales onerosas. -/
example : NoSujetaPorIVA { exentaEnIVA := false } = false := by
  decide

/-- [LITPAJD 18.1] Consecuencia de la delimitación: la transmisión empresarial de un inmueble sujeta y no
exenta al IVA no se liquida por transmisiones patrimoniales onerosas. -/
example : (LiquidacionDeLaTransmisionEmpresarial { sujetaAlIVA := true }).porTPO = false := by
  decide

/-- [LITPAJD 18.1] Pero sí queda sujeta a actos jurídicos documentados: la cuota gradual del art. 31.2 no
la excluye el art. 18.1. -/
example : (LiquidacionDeLaTransmisionEmpresarial { sujetaAlIVA := true }).porAJD = true := by
  decide

/-- [LITPAJD 18.1] Exenta del IVA y sin renuncia, la misma transmisión vuelve a liquidarse por
transmisiones patrimoniales onerosas. -/
example :
    (LiquidacionDeLaTransmisionEmpresarial { sujetaAlIVA := true, exentaEnIVA := true }).porIVA =
      false := by
  decide

/-- [LITPAJD 7.5] Fuera de las entregas y arrendamientos de inmuebles y de los derechos de uso sobre
ellos, la exención del IVA no devuelve la operación al impuesto: el mueble exento no queda sujeto. -/
theorem el_mueble_exento_de_iva_no_queda_sujeto (o : OperacionConIVA) (h : o.exentaEnIVA = true)
    (hr : o.renunciaALaExencion = false) (hi : o.inmueble = false) : NoSujetaPorIVA o = true := by
  simp [NoSujetaPorIVA, h, hr, hi]

/-- [LITPAJD 7.5] Una operación sujeta al IVA y no exenta no tributa por transmisiones patrimoniales
onerosas, aunque no se declare la condición de empresario del transmitente. -/
theorem lo_sujeto_al_iva_no_tributa_por_transmisiones (o : OperacionConIVA)
    (hx : o.exentaEnIVA = false) (hs : o.sujetaAlIVA = true)
    (hp : o.patrimonioEmpresarialNoSujetoAlIVA = false) : NoSujetaPorIVA o = true := by
  simp [NoSujetaPorIVA, hx, hs, hp]

/-- [LITPAJD 7.5] La renuncia a la exención del IVA de una entrega de inmueble devuelve la operación al
IVA: la excepción del precepto exige que la operación «goce de exención», y renunciada deja de gozar de
ella. -/
theorem la_renuncia_sobre_inmueble_deja_la_operacion_en_el_iva (o : OperacionConIVA)
    (he : o.exentaEnIVA = true) (hr : o.renunciaALaExencion = true) (hi : o.inmueble = true)
    (hent : o.entregaOArrendamientoDeInmueble = true) (hs : o.sujetaAlIVA = true)
    (hp : o.patrimonioEmpresarialNoSujetoAlIVA = false) : NoSujetaPorIVA o = true := by
  simp [NoSujetaPorIVA, he, hr, hi, hent, hs, hp]

/-! ## 3. Base imponible de los inmuebles: valor de referencia (art. 10.2) -/

/-- [LITPAJD 10.2] Con valor de referencia de 300.000 €, declarado de 250.000 € y precio de 200.000 €, la
base es el valor de referencia. -/
example :
    BaseImponibleInmueble {
      valorDeReferencia := some (euros 300000)
      valorDeclarado := euros 250000
      precioPactado := euros 200000 } = euros 300000 := by
  decide

/-- [LITPAJD 10.2] El declarado superior al valor de referencia prevalece: 500.000 € declarados sobre un
valor de referencia de 300.000 €. -/
example :
    BaseImponibleInmueble {
      valorDeReferencia := some (euros 300000)
      valorDeclarado := euros 500000
      precioPactado := euros 200000 } = euros 500000 := by
  decide

/-- [LITPAJD 10.2] El precio pactado superior al valor de referencia también prevalece. -/
example :
    BaseImponibleInmueble {
      valorDeReferencia := some (euros 300000)
      valorDeclarado := euros 200000
      precioPactado := euros 400000 } = euros 400000 := by
  decide

/-- [LITPAJD 10.2] Frontera por abajo: un céntimo por debajo del valor de referencia no rebaja la base. -/
example :
    BaseImponibleInmueble {
      valorDeReferencia := some (euros 300000)
      valorDeclarado := eurosC 299999 99 } = euros 300000 := by
  decide

/-- [LITPAJD 10.2] Frontera por arriba: un céntimo por encima del valor de referencia sí lo supera y se
toma como base. -/
example :
    BaseImponibleInmueble {
      valorDeReferencia := some (euros 300000)
      valorDeclarado := eurosC 300000 1 } = eurosC 300000 1 := by
  decide

/-- [LITPAJD 10.2] Con valor de referencia el valor de mercado no entra en la comparación: 900.000 € de
mercado no desplazan a los 300.000 € de referencia, que es la magnitud que la Ley 11/2021 ordena tomar. -/
example :
    BaseImponibleInmueble {
      valorDeReferencia := some (euros 300000)
      valorDeMercado := euros 900000 } = euros 300000 := by
  decide

/-- [LITPAJD 10.2] Sin valor de referencia vuelven a compararse declarado, precio y mercado: manda el
precio de 250.000 € sobre 240.000 € de mercado. -/
example :
    BaseImponibleInmueble {
      valorDeclarado := euros 200000
      precioPactado := euros 250000
      valorDeMercado := euros 240000 } = euros 250000 := by
  decide

/-- [LITPAJD 10.2] Sin valor de referencia el mercado puede ser la mayor de las tres magnitudes. -/
example :
    BaseImponibleInmueble {
      valorDeclarado := euros 100000
      precioPactado := euros 90000
      valorDeMercado := euros 950000 } = euros 950000 := by
  decide

/-- [LITPAJD 10.2] Trampa: un valor de referencia certificado en cero es un valor de referencia, no su
ausencia; la base la fija entonces el declarado. -/
example :
    BaseImponibleInmueble { valorDeReferencia := some 0, valorDeclarado := euros 100000 } =
      euros 100000 := by
  decide

/-- [LITPAJD 10.2] Sin ningún dato de un inmueble la base es cero, no un valor inventado. -/
example : BaseImponibleInmueble {} = 0 := by
  decide

/-- [LITPAJD 10.2] Con valor de referencia, el valor de mercado no juega: la base es el máximo entre el
valor de referencia y el mayor de declarado y precio. -/
theorem el_valor_de_mercado_no_juega_con_valor_de_referencia (v : ValorDelInmueble) (r : Centimos)
    (h : v.valorDeReferencia = some r) :
    BaseImponibleInmueble v = maxCentimos r (maxCentimos v.valorDeclarado v.precioPactado) := by
  unfold BaseImponibleInmueble
  rw [h]
  rfl

/-- [LITPAJD 10.2] Sin valor de referencia, si el declarado alcanza al precio y al mercado, la base es lo
declarado: la comprobación no puede rebajarla. -/
theorem sin_valor_de_referencia_decide_el_declarado (v : ValorDelInmueble)
    (h : v.valorDeReferencia = none) (hd : v.precioPactado ≤ v.valorDeclarado)
    (hm : v.valorDeMercado ≤ v.valorDeclarado) : BaseImponibleInmueble v = v.valorDeclarado := by
  unfold BaseImponibleInmueble
  rw [h, Option.getD_none, maxCentimos_eq_left hd, maxCentimos_eq_right hm]

/-- [LITPAJD 10.2] Un declarado estrictamente superior al valor de referencia se toma como base, aunque lo
pactado quede por debajo. -/
theorem el_declarado_superior_al_valor_de_referencia_prevalece (v : ValorDelInmueble) (r : Centimos)
    (h : v.valorDeReferencia = some r) (hd : r < v.valorDeclarado)
    (hp : v.precioPactado ≤ v.valorDeclarado) : BaseImponibleInmueble v = v.valorDeclarado := by
  unfold BaseImponibleInmueble
  rw [h, maxCentimos_eq_left hp]
  exact maxCentimos_eq_right (Nat.le_of_lt hd)

/-! ## 4. Excesos de adjudicación (art. 7.2.B) -/

/-- [LITPAJD 7.2.B] Frontera por abajo: el umbral se mide sobre el exceso, así que lo adjudicado que solo
iguala el título más su mitad (150.000 € sobre 100.000 €) no produce exceso liquidable, porque el precepto
dice «exceda del». -/
example :
    ExcesoDeAdjudicacionLiquidable {} (euros 150000) (euros 100000) (euros 100000) false = false := by
  decide

/-- [LITPAJD 7.2.B] Frontera por arriba: un céntimo por encima del título más su mitad ya es exceso
liquidable. -/
example :
    ExcesoDeAdjudicacionLiquidable {} (eurosC 150000 1) (euros 100000) (euros 100000) false = true := by
  decide

/-- [LITPAJD 7.2.B] Una adjudicación superior al título cuyo exceso no llega a la mitad del título
(120.000 € sobre 100.000 €) no se liquida: medir el 50 por 100 sobre el título no filtraría nada. -/
example :
    ExcesoDeAdjudicacionLiquidable {} (euros 120000) (euros 100000) (euros 100000) false = false := by
  decide

/-- [LITPAJD 7.2.B] Lo adjudicado muy por encima del título produce exceso liquidable. -/
example :
    ExcesoDeAdjudicacionLiquidable {} (euros 200000) (euros 100000) (euros 100000) false = true := by
  decide

/-- [LITPAJD 7.2.B] Con el título tomado comprobado (200.000 €), una adjudicación de 160.000 € ni siquiera
alcanza el título y no hay exceso liquidable. -/
example :
    ExcesoDeAdjudicacionLiquidable {} (euros 160000) (euros 200000) (euros 100000) false = false := by
  decide

/-- [LITPAJD 7.2.B] La misma adjudicación de 160.000 € sí excede en más de la mitad del valor declarado
(100.000 €) cuando el criterio toma el título declarado: la bifurcación decide el resultado. -/
example :
    ExcesoDeAdjudicacionLiquidable
      { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false }
      (euros 160000) (euros 200000) (euros 100000) false = true := by
  decide

/-- [LITPAJD 7.2.B] Una adjudicación de 300.000 € sobre un título comprobado de 200.000 € iguala exactamente
el umbral (exceso de 100.000 €, la mitad del título) y queda fuera. -/
example :
    ExcesoDeAdjudicacionLiquidable {} (euros 300000) (euros 200000) (euros 100000) false = false := by
  decide

/-- [LITPAJD 7.2.B] La misma adjudicación de 300.000 € excede en más de la mitad del título declarado de
100.000 €: con la otra lectura sí hay exceso. -/
example :
    ExcesoDeAdjudicacionLiquidable
      { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false }
      (euros 300000) (euros 200000) (euros 100000) false = true := by
  decide

/-- [LITPAJD 7.2.B] Si los valores declarados cubren los del Impuesto sobre el Patrimonio no hay exceso
liquidable, por alta que sea la adjudicación. -/
example :
    ExcesoDeAdjudicacionLiquidable {} (euros 160000) (euros 120000) (euros 100000) true = false := by
  decide

/-- [LITPAJD 7.2.B] El valor del título es el comprobado con la lectura adoptada por defecto. -/
example : ValorDelTituloEnElExceso {} (euros 120000) (euros 100000) = euros 120000 := by
  decide

/-- [LITPAJD 7.2.B] Y el declarado con la lectura alternativa. -/
example :
    ValorDelTituloEnElExceso { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false }
      (euros 120000) (euros 100000) = euros 100000 := by
  decide

/-- [LITPAJD 7.2.B] El exceso que resulta de dar cumplimiento al art. 1.056, párrafo segundo, del Código
Civil no se liquida. -/
example : ExcesoExceptuado .articulo1056ParrafoSegundo = true := by
  decide

/-- [LITPAJD 7.2.B] La disposición de Derecho Foral del mismo fundamento también excluye el exceso. -/
example : ExcesoExceptuado .derechoForalDelMismoFundamento = true := by
  decide

/-- [LITPAJD 7.2.B] Fuera de los preceptos exceptuados el exceso sí se liquida. -/
example : ExcesoExceptuado .ninguno = false := by
  decide

/-- [LITPAJD 7.2.B y 8.a)] El exceso de adjudicación lo paga el adquirente, como toda transmisión. -/
example : SujetoPasivoDeSupuesto72 .excesoDeAdjudicacion = SujetoTPO.adquirente := by
  decide

/-- [LITPAJD 7.2.B] El exceso de adjudicación crece con lo adjudicado: superado el umbral con una
adjudicación, también se supera con cualquier adjudicación mayor. -/
theorem el_exceso_crece_con_lo_adjudicado (c : Criterios) (t d v v' : Centimos) (cubren : Bool)
    (hv : v ≤ v') (h : ExcesoDeAdjudicacionLiquidable c v t d cubren = true) :
    ExcesoDeAdjudicacionLiquidable c v' t d cubren = true := by
  unfold ExcesoDeAdjudicacionLiquidable SuperaElCincuentaPorCienDelTitulo at h ⊢
  rw [Bool.and_eq_true_iff] at h ⊢
  obtain ⟨hc, hv1⟩ := h
  refine ⟨hc, ?_⟩
  rw [decide_eq_true_iff] at hv1 ⊢
  exact Nat.lt_of_lt_of_le hv1 (Nat.mul_le_mul_right 100 hv)

/-- [LITPAJD 7.2.B] La bifurcación sobre el valor del título decide la frontera: cuando lo adjudicado
excede en más del 50 por 100 del declarado pero no del comprobado, con el título declarado hay
exceso liquidable y con el comprobado no. -/
theorem el_criterio_del_titulo_decide_la_frontera (v tComprobado tDeclarado : Centimos)
    (hDeclarado : tDeclarado * 150 < v * 100) (hComprobado : ¬ (tComprobado * 150 < v * 100)) :
    ExcesoDeAdjudicacionLiquidable
        { elValorDelTituloEnElExcesoDeAdjudicacionSeTomaComprobado := false }
        v tComprobado tDeclarado false = true ∧
      ExcesoDeAdjudicacionLiquidable {} v tComprobado tDeclarado false = false := by
  constructor
  · simp only [ExcesoDeAdjudicacionLiquidable, ValorDelTituloEnElExceso,
      SuperaElCincuentaPorCienDelTitulo, Bool.not_false, Bool.true_and]
    exact decide_eq_true hDeclarado
  · simp only [ExcesoDeAdjudicacionLiquidable, ValorDelTituloEnElExceso,
      SuperaElCincuentaPorCienDelTitulo, Bool.not_false, Bool.true_and]
    exact decide_eq_false hComprobado

/-! ## 5. Tipos supletorios y escalas (arts. 11 y 12) -/

/-- [LITPAJD 11.1.a)] El tipo supletorio de los inmuebles es el 6 por 100. -/
example : TipoEstatalSupletorio .inmueble = 600 := by
  decide

/-- [LITPAJD 11.1.a)] El tipo supletorio de los bienes muebles y semovientes es el 4 por 100. -/
example : TipoEstatalSupletorio .bienMuebleOSemoviente = 400 := by
  decide

/-- [LITPAJD 11.1.a)] Los demás actos sujetos no comprendidos en las otras letras tributan también al
4 por 100. -/
example : TipoEstatalSupletorio .otroActoSujeto = 400 := by
  decide

/-- [LITPAJD 11.1.b)] Los derechos reales de garantía tributan al 1 por 100. -/
example : TipoEstatalSupletorio .derechoRealDeGarantia = 100 := by
  decide

/-- [LITPAJD 11.1.b)] Las pensiones tributan al 1 por 100. -/
example : TipoEstatalSupletorio .pension = 100 := by
  decide

/-- [LITPAJD 11.1.b)] Las fianzas tributan al 1 por 100. -/
example : TipoEstatalSupletorio .fianza = 100 := by
  decide

/-- [LITPAJD 11.1.b)] Los préstamos, incluso los representados por obligaciones, tributan al 1 por 100. -/
example : TipoEstatalSupletorio .prestamo = 100 := by
  decide

/-- [LITPAJD 11.1.b)] La cesión de créditos de cualquier naturaleza tributa al 1 por 100. -/
example : TipoEstatalSupletorio .cesionDeCreditos = 100 := by
  decide

/-- [LITPAJD 11.1.a), párrafo final] La transmisión de valores no usa tipo porcentual: el art. 11.1 la
remite a la escala del art. 12.3. -/
example : TipoEstatalSupletorio .valores = 0 := by
  decide

/-- [LITPAJD 11.1.a)] Un inmueble de 300.000 € soporta 18.000 € del 6 por 100 supletorio. -/
example : CuotaTPO (euros 300000) .inmueble none = euros 18000 := by
  decide

/-- [LITPAJD 11.1.a)] Un mueble de 50.000 € soporta 2.000 € del 4 por 100. -/
example : CuotaTPO (euros 50000) .bienMuebleOSemoviente none = euros 2000 := by
  decide

/-- [LITPAJD 11.1.b)] Una pensión de 100.000 € soporta 1.000 € del 1 por 100. -/
example : CuotaTPO (euros 100000) .pension none = euros 1000 := by
  decide

/-- [LITPAJD 11.1.b)] Una cesión de créditos de 100.000 € soporta 1.000 € del 1 por 100. -/
example : CuotaTPO (euros 100000) .cesionDeCreditos none = euros 1000 := by
  decide

/-- [LITPAJD 11.1.b)] Una fianza de 100.000 € soporta 1.000 € del 1 por 100. -/
example : CuotaTPO (euros 100000) .fianza none = euros 1000 := by
  decide

/-- [LITPAJD 11.1] El tipo aprobado por la comunidad autónoma desplaza al supletorio: el 4 por 100 sobre
200.000 € son 8.000 € y no los 12.000 € del 6 por 100 estatal. -/
example : CuotaTPO (euros 200000) .inmueble (some 400) = euros 8000 := by
  decide

/-- [LITPAJD 11.2] Sin especificar la parte de valor, un acto con 200.000 € de inmuebles y 50.000 € de
muebles tributa al tipo de los inmuebles sobre los 250.000 €: 15.000 €. -/
example :
    CuotaDelActoConMueblesEInmuebles false (euros 200000) (euros 50000) 600 400 = euros 15000 := by
  decide

/-- [LITPAJD 11.2] Especificada la parte, cada porción tributa a su tipo: 12.000 € por los inmuebles más
2.000 € por los muebles, 14.000 €. -/
example :
    CuotaDelActoConMueblesEInmuebles true (euros 200000) (euros 50000) 600 400 = euros 14000 := by
  decide

/-- [LITPAJD 11.1] Sin tipo autonómico el tipo aplicable es el estatal supletorio. -/
example : TipoAplicable .inmueble none = 600 := by
  decide

/-- [LITPAJD 12.1] El primer tramo de la escala de arrendamientos llega hasta 30,05 € y asigna 9 céntimos:
una base de 30,04 € ya soporta esa cuota fija. -/
example : CuotaDeArrendamientoEscala {} 3004 = 9 := by
  decide

/-- [LITPAJD 12.1] Un céntimo más, 30,05 €, sigue en el primer tramo. -/
example : CuotaDeArrendamientoEscala {} 3005 = 9 := by
  decide

/-- [LITPAJD 12.1] El tramo de 60,10 € asigna 18 céntimos, el doble que el primero: la escala es de cuota
fija por tramos, no de tipo. -/
example : CuotaDeArrendamientoEscala {} 6010 = 18 := by
  decide

/-- [LITPAJD 12.1] El tramo de 120,20 € asigna 39 céntimos. -/
example : CuotaDeArrendamientoEscala {} 12020 = 39 := by
  decide

/-- [LITPAJD 12.1] El tramo de 480,81 € asigna 168 céntimos. -/
example : CuotaDeArrendamientoEscala {} 48081 = 168 := by
  decide

/-- [LITPAJD 12.1] El tramo de 961,62 € asigna 337 céntimos. -/
example : CuotaDeArrendamientoEscala {} 96162 = 337 := by
  decide

/-- [LITPAJD 12.1] El tramo de 1.923,24 € asigna 721 céntimos. -/
example : CuotaDeArrendamientoEscala {} 192324 = 721 := by
  decide

/-- [LITPAJD 12.1] El tramo de 3.846,48 € asigna 1.442 céntimos. -/
example : CuotaDeArrendamientoEscala {} 384648 = 1442 := by
  decide

/-- [LITPAJD 12.1] El último tramo con cuota fija, 7.692,95 €, asigna 3.077 céntimos. -/
example : CuotaDeArrendamientoEscala {} 769295 = 3077 := by
  decide

/-- [LITPAJD 12.1] Pasado el último tramo entra la fila de 0,024040 € por cada 6,01 € o fracción: 7.692,96 €
soportan 3.079 céntimos con la lectura adoptada. -/
example : CuotaDeArrendamientoEscala {} 769296 = 3079 := by
  decide

/-- [LITPAJD 12.1] Con la lectura alternativa, el módulo de 6,01 € se aplica solo al exceso de un céntimo
y la cuota cae a 2 céntimos: la bifurcación mueve la cuota en más de treinta euros. -/
example :
    CuotaDeArrendamientoEscala
      { laUltimaFilaDeLaEscalaDeArrendamientosSeAplicaALaBaseEntera := false } 769296 = 2 := by
  decide

/-- [LITPAJD 12.1] Hasta el último tramo de cuota fija la escala no depende del criterio. -/
example : CuotaDeArrendamientoEscala {} 12020 = CuotaDeArrendamientoEscala
    { laUltimaFilaDeLaEscalaDeArrendamientosSeAplicaALaBaseEntera := false } 12020 := by
  decide

/-- [LITPAJD 12.3] Lo que la prueba deja a la vista: la fila del exceso de la escala de valores sustituye
al último tramo fijo en lugar de sumarse a él, de modo que un céntimo más de base hace caer la cuota de
14,42 € a 0,06 €. El texto dice «exceso: 0,066111 euros por cada 60,10 o fracción» sobre el límite del
último tramo, no que el importe de ese tramo desaparezca. -/
example :
    CuotaDeTransmisionDeValores 1202024 = 1442 ∧ CuotaDeTransmisionDeValores 1202025 = 6 := by
  decide

/-- [LITPAJD 11.1.b)] Los cuatro objetos que el precepto grava al 1 por 100 soportan la misma cuota: no
hay diferencia entre préstamo y derecho real de garantía para una misma base. -/
theorem el_uno_por_cien_iguala_prestamo_y_garantia (b : Centimos) :
    CuotaTPO b .prestamo none = CuotaTPO b .derechoRealDeGarantia none := rfl
/-- [LITPAJD 11.2] Sin bienes muebles en el acto, especificar o no la parte de valor es indiferente: la
regla del tipo único de los inmuebles y la de cada porción a su tipo dan la misma cuota. -/
theorem sin_bienes_muebles_la_especificacion_es_indiferente (bi : Centimos) (ti tm : PuntosBasicos) :
    CuotaDelActoConMueblesEInmuebles true bi 0 ti tm =
      CuotaDelActoConMueblesEInmuebles false bi 0 ti tm := by
  simp [CuotaDelActoConMueblesEInmuebles, aplicarPuntosBasicos]

/-- [LITPAJD 12.1] La cuota del último tramo de la escala de arrendamientos crece con la base: cada
fracción de 6,01 € de más nunca rebaja lo que ya se debía. -/
theorem la_ultima_fila_crece_con_la_base (b b' : Centimos) (h : b ≤ b') :
    CuotaDelUltimoTramoDeArrendamientos {} b ≤ CuotaDelUltimoTramoDeArrendamientos {} b' := by
  unfold CuotaDelUltimoTramoDeArrendamientos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 2404 (fraccionesDe_mono b b' 601 h))

/-! ## 6. Operaciones societarias (arts. 19 a 26 y 45.I.B.11) -/

/-- [LITPAJD 19.1.1.º] La constitución de sociedades está sujeta por operaciones societarias. -/
example : SujetaOperacionSocietaria .constitucionDeSociedad = true := by
  decide

/-- [LITPAJD 19.1.1.º] La disminución de capital está sujeta. -/
example : SujetaOperacionSocietaria .disminucionDeCapital = true := by
  decide

/-- [LITPAJD 19.1.1.º] La disolución de sociedades está sujeta. -/
example : SujetaOperacionSocietaria .disolucionDeSociedad = true := by
  decide

/-- [LITPAJD 19.2.1.º y 21] Las operaciones de reestructuración no están sujetas. -/
example : NoSujetaLaOperacion .operacionDeReestructuracion = true := by
  decide

/-- [LITPAJD 19.2.2.º] El traslado de sede o domicilio de un Estado miembro a otro no está sujeto. -/
example : NoSujetaLaOperacion .trasladoEntreEstadosMiembros = true := by
  decide

/-- [LITPAJD 19.2.4.º] La ampliación de capital con cargo a la reserva por prima de emisión no está
sujeta. -/
example : NoSujetaLaOperacion .ampliacionConCargoALaReservaPorPrimaDeEmision = true := by
  decide

/-- [LITPAJD 19.2.3.º] La modificación de la escritura o de los estatutos no está sujeta. -/
example : NoSujetaLaOperacion .modificacionDeLaEscrituraOLosEstatutos = true := by
  decide

/-- [LITPAJD 45.I.B.11] La disminución de capital no está exenta: queda gravada al 1 por 100. -/
example : ExentaPorElNumero11 .disminucionDeCapital = false := by
  decide

/-- [LITPAJD 45.I.B.11] La disolución tampoco está exenta. -/
example : ExentaPorElNumero11 .disolucionDeSociedad = false := by
  decide

/-- [LITPAJD 23.b)] En la disolución el sujeto pasivo es el socio que recibe los bienes. -/
example : SujetoPasivoOS .disolucionDeSociedad = SujetoOS.losSocios := by
  decide

/-- [LITPAJD 23.b)] En la reducción de capital también paga el socio. -/
example : SujetoPasivoOS .disminucionDeCapital = SujetoOS.losSocios := by
  decide

/-- [LITPAJD 23.a)] En el traslado a España de la sede el sujeto pasivo es la sociedad. -/
example : SujetoPasivoOS .trasladoASpanaDeSedeODomicilioDesdeFueraDeLaUnion = SujetoOS.laSociedad := by
  decide

/-- [LITPAJD 26] Una base de 1.000.000 € soporta 10.000 € del 1 por 100. -/
example : CuotaOS (euros 1000000) = euros 10000 := by
  decide

/-- [LITPAJD 26] La cuota se trunca al céntimo: 0,50 € de base no soportan todavía la cuota del 1 por 100. -/
example : CuotaOS 50 = 0 := by
  decide

/-- [LITPAJD 26] 1,99 € de base soportan un céntimo de cuota. -/
example : CuotaOS 199 = 1 := by
  decide

/-- [LITPAJD 25.4] En la disolución la base es lo entregado a los socios, sin deducir las cargas y gastos
que en la aportación sí se deducen. -/
example :
    BaseImponibleOS .limitaLaResponsabilidad .disolucionDeSociedad
      { valorDeLosBienesEntregadosALosSocios := euros 500000, cargasYGastosDeducibles := euros 30000 } =
      euros 500000 := by
  decide

/-- [LITPAJD 25.4] En la reducción de capital tampoco se deducen las deudas que queden a cargo de la
sociedad. -/
example :
    BaseImponibleOS .limitaLaResponsabilidad .disminucionDeCapital
      { valorDeLosBienesEntregadosALosSocios := euros 100000
        deudasQueQuedanACargoDeLaSociedad := euros 20000 } = euros 100000 := by
  decide

/-- [LITPAJD 20.2] Una sucursal con domicilio social en otro Estado miembro no está sujeta, aunque su
sede de dirección efectiva radique en un tercer Estado y no grave con impuesto similar. -/
example :
    NoSujetaLaSucursal {
      domicilioSocial := .estadoMiembro false
      sedeDeDireccionEfectiva := .tercerEstado
      operaEnEspanaMedianteSucursal := true } = true := by
  decide

/-- [LITPAJD 22.5.º] Una comunidad «mortis causa» en indivisión por tres años exactos no se equipara a
sociedad: el precepto exige más de tres años. -/
example : ComunidadMortisCausaSujeta 3 = false := by
  decide

/-- [LITPAJD 22.5.º] Con cuatro años ya se equipara. -/
example : ComunidadMortisCausaSujeta 4 = true := by
  decide

/-- [LITPAJD 45.I.B.10] Las operaciones societarias no sujetas de los arts. 19.2 y 20.2 son beneficio
fiscal respecto de las otras dos modalidades. -/
example : ExentoObjetivo .operacionesSocietariasNoSujetas = true := by
  decide

/-- [LITPAJD 45.I.B.11] La constitución, el aumento y las aportaciones son el beneficio del número 11. -/
example : ExentoObjetivo .constitucionAumentoYAportaciones = true := by
  decide

/-- [LITPAJD 23.a) y 45.I.B.11] Si una operación societaria tiene como sujeto pasivo a la sociedad, está
exenta: la exención del número 11 alcanza exactamente a las operaciones que pagaría ella. -/
theorem la_exencion_quita_del_gravamen_a_la_sociedad (o : OperacionSocietaria)
    (h : SujetoPasivoOS o = SujetoOS.laSociedad) : ExentaPorElNumero11 o = true := by
  cases o <;> simp_all [SujetoPasivoOS, ExentaPorElNumero11]

/-- [LITPAJD 25.4] En la disolución la base no depende de la clase de sociedad: el valor de lo entregado a
los socios se toma igual en las sociedades que limitan la responsabilidad y en las que no. -/
theorem la_disolucion_usa_la_misma_base_en_toda_sociedad (d : DatosDeLaBaseOS) :
    BaseImponibleOS .limitaLaResponsabilidad .disolucionDeSociedad d =
      BaseImponibleOS .noLimitaLaResponsabilidad .disolucionDeSociedad d := rfl

/-- [LITPAJD 23.b), 25.4 y 45.I.B.11] Lo que la exención deja gravado lo paga quien recibe: en las dos
operaciones que quedan sujetas el sujeto pasivo es el socio y la base es el valor de los bienes que
recibe. -/
theorem lo_que_queda_gravado_lo_paga_quien_recibe (o : OperacionSocietaria) (d : DatosDeLaBaseOS)
    (c : ClaseDeSociedad) (h : ExentaPorElNumero11 o = false) :
    SujetoPasivoOS o = SujetoOS.losSocios ∧
      BaseImponibleOS c o d = d.valorDeLosBienesEntregadosALosSocios := by
  rcases solo_quedan_gravadas_la_disminucion_y_la_disolucion o h with h' | h'
  · subst h'
    exact ⟨rfl, rfl⟩
  · subst h'
    exact ⟨rfl, rfl⟩

/-! ## 7. Actos jurídicos documentados (arts. 29, 31.2, 37.1 y 43) -/

/-- [LITPAJD 29, párrafo segundo] En la escritura de préstamo con garantía hipotecaria el sujeto pasivo es
el prestamista, aunque haya adquirente del bien o derecho. -/
example :
    SujetoPasivoAJD {
      prestamoConGarantiaHipotecaria := true
      hayAdquirenteDelBienODerecho := true } = SujetoAJD.prestamista := by
  decide

/-- [LITPAJD 29, párrafo primero] Sin adquirente y sin garantía hipotecaria, paga quien insta el documento
o en cuyo interés se expide. -/
example :
    SujetoPasivoAJD {
      prestamoConGarantiaHipotecaria := false
      hayAdquirenteDelBienODerecho := false } = SujetoAJD.personaQueLoInstaOEnCuyoInteresSeExpide := by
  decide

/-- [LITPAJD 29, párrafo primero] Si no es préstamo hipotecario, el adquirente del bien o derecho es el
sujeto pasivo. -/
example :
    SujetoPasivoAJD { prestamoConGarantiaHipotecaria := false, hayAdquirenteDelBienODerecho := true } =
      SujetoAJD.adquirente := by
  decide

/-- [LITPAJD 31.2] La primera copia de escritura con objeto valuable e inscribible tributa por la cuota
gradual. -/
example :
    SujetaACuotaVariable {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true } = true := by
  decide

/-- [LITPAJD 31.2] Sin objeto valuable no hay cuota gradual, por muchas otras condiciones que se cumplan. -/
example :
    SujetaACuotaVariable {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := false
      inscribibleEnAlgunoDeEsosRegistros := true } = false := by
  decide

/-- [LITPAJD 31.2] Sin inscripción en ninguno de los cuatro Registros tampoco. -/
example :
    SujetaACuotaVariable {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := false } = false := by
  decide

/-- [LITPAJD 31.2] La sujeción al Impuesto sobre Sucesiones y Donaciones excluye la cuota gradual. -/
example :
    SujetaACuotaVariable {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true
      sujetaAlImpuestoSobreSucesionesYDonaciones := true } = false := by
  decide

/-- [LITPAJD 31.2] La sujeción a transmisiones patrimoniales onerosas u operaciones societarias también la
excluye. -/
example :
    SujetaACuotaVariable {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true
      sujetaAAlgunaDeLasDosPrimerasModalidades := true } = false := by
  decide

/-- [LITPAJD 31.2] La cuota gradual de 300.000 € al 0,50 por 100 supletorio son 1.500 €. -/
example :
    CuotaVariableAJD {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true } (euros 300000) none = euros 1500 := by
  decide

/-- [LITPAJD 31.2] El tipo se trunca al céntimo: el 0,50 por 100 de 199 € son 99 céntimos y no 100. -/
example :
    CuotaVariableAJD {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true } (euros 199) none = 99 := by
  decide

/-- [LITPAJD 31.2] El tipo autonómico del 2 por 100 sobre 300.000 € son 6.000 €, el cuádruple del
supletorio. -/
example :
    CuotaVariableAJD {
      primeraCopiaDeEscrituraOActa := true
      objetoValuable := true
      inscribibleEnAlgunoDeEsosRegistros := true } (euros 300000) (some 200) = euros 6000 := by
  decide

/-- [LITPAJD 31.2] Sin tipo autonómico la cuota gradual es el 0,50 por 100. -/
example : TipoDeLaCuotaVariable none = 50 := by
  decide

/-- [LITPAJD 31.2] Un tipo autonómico del 0,50 por 100 coincide con el supletorio: no hay dos reglas
distintas para el mismo porcentaje. -/
example : TipoDeLaCuotaVariable (some 50) = 50 := by
  decide

/-- [LITPAJD 37.1] El primer tramo de la escala de las letras llega hasta 24,04 € y asigna 6 céntimos. -/
example : CuotaDeLaLetraDeCambio 2403 = 6 := by
  decide

/-- [LITPAJD 37.1] El tramo de 48,08 € asigna 12 céntimos. -/
example : CuotaDeLaLetraDeCambio 4808 = 12 := by
  decide

/-- [LITPAJD 37.1] El tramo de 6.010,12 € asigna 1.683 céntimos. -/
example : CuotaDeLaLetraDeCambio 601012 = 1683 := by
  decide

/-- [LITPAJD 37.1] El tramo de 24.040,48 € asigna 6.731 céntimos. -/
example : CuotaDeLaLetraDeCambio 2404048 = 6731 := by
  decide

/-- [LITPAJD 37.1] El tramo de 48.080,97 € asigna 13.463 céntimos. -/
example : CuotaDeLaLetraDeCambio 4808097 = 13463 := by
  decide

/-- [LITPAJD 37.1] El último tramo fijo de la escala, hasta 192.323,87 €, asigna 538,51 €. -/
example : CuotaDeLaLetraDeCambio 19232387 = 53851 := by
  decide

/-- [LITPAJD 37.1] Lo que la prueba deja a la vista: la fila «por lo que exceda de 192.323,87 euros, a 0,018
euros por cada 6,01 o fracción» se aplica en el módulo en lugar de sumarse al tramo fijo que la precede, de
modo que un céntimo más de base hace caer la cuota de 538,51 € a 0,01 €. -/
example : CuotaDeLaLetraDeCambio 19232388 = 1 := by
  decide

/-- [LITPAJD 37.2] Los documentos que realizan función de giro se liquidan mediante timbre móvil, no con
efecto timbrado de la clase que corresponda. -/
example :
    ModoDeExaccionDe .documentoQueRealizaFuncionDeGiroOSupleALaLetra = ModoDeExaccion.timbreMovil := by
  decide

/-- [LITPAJD 33.1] Un título en serie que representa capitales ajenos pero cuya contraprestación no se fija
por diferencia no está sujeto, aunque el plazo no supere los dieciocho meses. -/
example :
    SujetaElTituloEnSerie {
      plazoMeses := 18
      representativoDeCapitalesAjenos := true
      contraprestacionPorDiferencia := false } = false := by
  decide

/-- [LITPAJD 37.4] Sin capital a reembolsar no hay milenar de peseta que liquidar. -/
example : CuotaDelTituloEnSerie 0 = 0 := by
  decide

/-- [LITPAJD 37.4] Un título en serie de 12,02 € comprende dos milenares de peseta y soporta 3 céntimos. -/
example : CuotaDelTituloEnSerie 1202 = 3 := by
  decide

/-- [LITPAJD 43] Sin interrupción en la posesión no se devenga cuota de rehabilitación de una grandeza sin
título. -/
example : CuotaDeLaRehabilitacion 0 .grandezaSinTitulo = 0 := by
  decide

/-- [LITPAJD 43] Tampoco de un título sin grandeza. -/
example : CuotaDeLaRehabilitacion 0 .tituloSinGrandeza = 0 := by
  decide

/-- [LITPAJD 43] Con interrupción, un título sin grandeza rehabilitado soporta 5.027 €. -/
example : CuotaDeLaRehabilitacion 2 .tituloSinGrandeza = euros 5027 := by
  decide

/-- [LITPAJD 43] La transmisión transversal de un título sin grandeza soporta 2.089 €, el mismo importe que
la rehabilitación de una grandeza sin título por vía directa. -/
example : CuotaDeLasGrandezasYTitulos .tituloSinGrandeza .transversal = euros 2089 := by
  decide

/-- [LITPAJD 43] Entre personas no comprendidas en el párrafo primero la transmisión no es directa, aunque
el título haya sido usado por los padres. -/
example : EsTransmisionDirecta .otro true = false := by
  decide

/-- [LITPAJD 15.1] Una fianza constituida en garantía de un préstamo tributa exclusivamente por el
concepto de préstamo: no se liquida además como fianza. -/
example : ConceptosLiquidables { tipo := .fianza, garantizaUnPrestamo := true } = [ActoTPO.prestamo] := by
  decide

/-- [LITPAJD 44] La anotación preventiva sobre un derecho de 200.000 € tributa al 0,50 por 100: 1.000 €. -/
example : CuotaDeLaAnotacionPreventiva (euros 200000) = euros 1000 := by
  decide

/-- [LITPAJD 29, párrafo segundo, y 9.1.a)] El mismo prestamista responde dos veces: subsidiariamente por
el préstamo si percibió sin exigir la justificación del pago y como sujeto pasivo de la cuota gradual de
la escritura de préstamo hipotecario. -/
theorem el_prestamista_responde_y_tributa (p : PresupuestoDeResponsabilidad)
    (hp : p.percibioSinExigirJustificacion = true) :
    RespondeSubsidiariamente .prestamista p = true ∧
      SujetoPasivoAJD { prestamoConGarantiaHipotecaria := true } = SujetoAJD.prestamista :=
  ⟨by simp [RespondeSubsidiariamente, hp], rfl⟩

/-- [LITPAJD 31.2] La cuota gradual exige exactamente las cuatro condiciones del apartado 2 y ninguna otra:
primera copia, objeto valuable, inscribible en alguno de los cuatro Registros, y ni sucesiones ni las dos
primeras modalidades. -/
theorem la_cuota_gradual_exige_los_cuatro_requisitos (d : DocumentoParaLaCuotaVariable) :
    SujetaACuotaVariable d = true ↔
      (d.primeraCopiaDeEscrituraOActa = true ∧ d.objetoValuable = true ∧
        d.inscribibleEnAlgunoDeEsosRegistros = true ∧
          d.sujetaAlImpuestoSobreSucesionesYDonaciones = false ∧
            d.sujetaAAlgunaDeLasDosPrimerasModalidades = false) := by
  rcases d with ⟨a, b, c, s, p⟩
  cases a <;> cases b <;> cases c <;> cases s <;> cases p <;> simp [SujetaACuotaVariable]

/-- [LITPAJD 43] Cualquier número de interrupciones en la posesión devenga la misma cuota: el precepto
impide liquidar en cada supuesto más que un solo derecho al sujeto pasivo. -/
theorem la_rehabilitacion_grava_una_sola_vez (n m : Nat) (c : ClaseDeTitulo) (h : 0 < n) (h' : 0 < m) :
    CuotaDeLaRehabilitacion n c = CuotaDeLaRehabilitacion m c := by
  cases n with
  | zero => exact absurd h (Nat.lt_irrefl 0)
  | succ k =>
    cases m with
    | zero => exact absurd h' (Nat.lt_irrefl 0)
    | succ j => rfl

/-- [LITPAJD 37.1] La última fila de la escala de las letras crece con la cantidad girada: cada fracción de
6,01 € de más nunca rebaja la cuota ya devengada. -/
theorem la_ultima_fila_de_las_letras_crece (b b' : Centimos) (h : b ≤ b') :
    FraccionesDe (b - 19232387) 601 * 18 / 10 ≤ FraccionesDe (b' - 19232387) 601 * 18 / 10 := by
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 18
    (fraccionesDe_mono (b - 19232387) (b' - 19232387) 601 (Nat.sub_le_sub_right h 19232387)))

/-! ## 8. Exenciones del art. 45 y bonificación de Ceuta y Melilla -/

/-- [LITPAJD 45.I.A.a)] El Estado y las Administraciones públicas están exentos subjetivamente. -/
example : ExentoSubjetivo .estadoYAdministracionesPublicas = true := by
  decide

/-- [LITPAJD 45.I.A.g)] La Cruz Roja Española y la ONCE están exentas. -/
example : ExentoSubjetivo .cruzRojaYOnce = true := by
  decide

/-- [LITPAJD 45.I.A.h)] La Obra Pía de los Santos Lugares está exenta. -/
example : ExentoSubjetivo .obraPiaDeLosSantosLugares = true := by
  decide

/-- [LITPAJD 45.I.B.25] Las escrituras de préstamo hipotecario de prestatario exento son beneficio fiscal. -/
example : ExentoObjetivo .prestamosHipotecariosDePrestatarioExento = true := by
  decide

/-- [LITPAJD 45.I.B.26] Los arrendamientos de vivienda para uso estable y permanente son beneficio
fiscal. -/
example : ExentoObjetivo .arrendamientoDeViviendaParaUsoEstable = true := by
  decide

/-- [LITPAJD 45.I.B.15] Los depósitos en efectivo y los préstamos, en cualquier forma de instrumentación,
son beneficio fiscal. -/
example : ExentoObjetivo .depositosYPrestamos = true := by
  decide

/-- [LITPAJD 45.I.B.25 y 45.II] Con la lectura adoptada, la exención del número 25 se aplica aunque el
sujeto pasivo sea el prestamista del art. 29: es la dispensa expresa que el párrafo segundo admite. -/
example :
    AplicableElBeneficio {} {
      esBeneficioSubjetivoEnLaCuotaVariable := true
      sujetoPasivoPorElParrafoSegundoDelArt29 := true
      esLaExencionDelNumero25 := true
      seDisponeExpresamenteOtraCosa := false } = true := by
  decide

/-- [LITPAJD 45.II] Con la lectura alternativa la misma exención queda sin efecto: el banco prestamista
soporta la cuota gradual. -/
example :
    AplicableElBeneficio
      { laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista := false } {
      esBeneficioSubjetivoEnLaCuotaVariable := true
      sujetoPasivoPorElParrafoSegundoDelArt29 := true
      esLaExencionDelNumero25 := true
      seDisponeExpresamenteOtraCosa := false } = false := by
  decide

/-- [LITPAJD 45.II] Trampa: la exclusión del párrafo segundo alcanza solo a los beneficios y exenciones
subjetivas de la cuota variable. Una exención objetiva se aplica aunque el sujeto pasivo sea el
prestamista. -/
example : AplicableElBeneficio {} { sujetoPasivoPorElParrafoSegundoDelArt29 := true } = true := by
  decide

/-- [LITPAJD 45.II] La dispensa expresa del propio texto («salvo que se dispusiese expresamente otra
cosa») salva el beneficio subjetivo aunque el sujeto pasivo sea el prestamista. -/
example :
    AplicableElBeneficio {} {
      esBeneficioSubjetivoEnLaCuotaVariable := true
      sujetoPasivoPorElParrafoSegundoDelArt29 := true
      seDisponeExpresamenteOtraCosa := true } = true := by
  decide

/-- [LITPAJD 45.II] El «en ningún caso» del precepto es absoluto: ningún beneficio alcanza a las letras de
cambio ni a la exención del número 25 pretendida sobre ellas. -/
example :
    AplicableElBeneficio {} { esLetraDeCambioOFuncionDeGiro := true, esLaExencionDelNumero25 := true } =
      false := by
  decide

/-- [LITPAJD 57 bis.3.a)] La transmisión de un inmueble sito en Ceuta o Melilla se bonifica. -/
example : BonificaLaCuotaDeTPO .inmueblesSitosEnCeutaOMelilla = true := by
  decide

/-- [LITPAJD 57 bis.1] La cuota gradual solo se bonifica si el Registro radica en Ceuta o Melilla. -/
example : BonificaLaCuotaGradualNotarial false = false := by
  decide

/-- [LITPAJD 57 bis] La bonificación del 50 por 100 sobre 100,01 € son 50 €: se aplica sobre la cuota y se
trunca al céntimo. -/
example : CuotaBonificada (eurosC 100 1) true = 5000 := by
  decide

/-- [LITPAJD 57 bis] Sin bonificación la cuota no se toca. -/
example : CuotaBonificada (euros 12000) false = euros 12000 := by
  decide

/-- [LITPAJD 45.I.B.25 y 45.II] La exención del número 25 sobrevive al art. 45.II con la lectura adoptada y
queda vacía con la alternativa: es la única lectura en que el precepto sirve para algo, porque tras el
RDL 17/2018 el sujeto pasivo de esas escrituras es siempre el prestamista. -/
theorem la_exencion_del_25_sobrevive_a_la_cuota_variable (b : BeneficioFiscal)
    (h25 : b.esLaExencionDelNumero25 = true) (hsub : b.esBeneficioSubjetivoEnLaCuotaVariable = true)
    (hp : b.sujetoPasivoPorElParrafoSegundoDelArt29 = true) (hsd : b.seDisponeExpresamenteOtraCosa = false)
    (hl : b.esLetraDeCambioOFuncionDeGiro = false) (ht : b.esDocumentoNotarialGravadoPorElArt311 = false) :
    AplicableElBeneficio {} b = true ∧
      AplicableElBeneficio
        { laExencionDelNumero25SeAplicaAunqueElSujetoPasivoSeaElPrestamista := false } b = false := by
  constructor
  · simp [AplicableElBeneficio, SeDisponeExpresamenteOtraCosa, h25, hsub, hp, hl, ht]
  · simp [AplicableElBeneficio, SeDisponeExpresamenteOtraCosa, h25, hsub, hp, hsd, hl, ht]

/-- [LITPAJD 7.1.B, 8.f) y 45.I.B.26] El arrendamiento de vivienda no es una no sujeción: está sujeto como
arrendamiento y lo que hace el número 26 es declararlo exento. -/
theorem el_arrendamiento_de_vivienda_esta_sujeto_y_exento :
    SujetaActoTPO .arrendamiento = true ∧ ExentoObjetivo .arrendamientoDeViviendaParaUsoEstable = true :=
  ⟨rfl, rfl⟩

/-! ## 9. Gestión, presentación y devolución (arts. 52 a 58) -/

/-- [LITPAJD 56.1] Con la gestión cedida, la competencia es de la comunidad autónoma. -/
example : AdministracionCompetente true = AdministracionTributaria.comunidadAutonoma := by
  decide

/-- [LITPAJD 56.4] La potestad sancionadora sigue el mismo criterio que la gestión: sin cesión, la Agencia
Estatal. -/
example : AdministracionConPotestadSancionadora false = AdministracionTributaria.agenciaEstatal := by
  decide

/-- [LITPAJD 56.2] Sin regulación autonómica se aplican las normas de la ley. -/
example : SeAplicanLasNormasDeLaLey false = true := by
  decide

/-- [LITPAJD 52] La relación que remiten los órganos judiciales es mensual; la de los notarios, trimestral. -/
example : PeriodicidadDeLaRelacionJudicial = PeriodicidadDeLaRelacion.mensual := by
  decide

/-- [LITPAJD 56.5] El nombramiento de representante del contribuyente no residente se comunica en dos
meses. -/
example : PlazoParaComunicarElNombramientoEnMeses = 2 := by
  decide

/-- [LITPAJD 56.5] Sin representante comunicado, el domicilio fiscal es el inmueble transmitido. -/
example :
    DomicilioFiscalDelNoResidente false = DomicilioFiscal.elInmuebleObjetoDeLaTransmision := by
  decide

/-- [LITPAJD 57 bis.3 y 58] Las deducciones se restan de la cuota sin dejar saldo negativo: 1.000 € de
cuota menos 2.000 € de deducciones estatales y 500 € autonómicas no devuelven nada. -/
example : CuotaTrasLasDeducciones (euros 1000) (euros 2000) (euros 500) = 0 := by
  decide

/-- [LITPAJD 53] La entrega a persona distinta del titular se acuerda si la Administración lo autoriza,
aunque no se acredite el pago. -/
example : SeAcuerdaLaEntregaDeBienes true false true = true := by
  decide

/-- [LITPAJD 55] Cambiar el sujeto pasivo de otro tributo exige justificar el pago cuando supone una
transmisión gravada. -/
example : SePuedeCambiarElSujetoPasivo true false = false := by
  decide

/-- [LITPAJD 57.6] La retrocesión ejercitada en la compraventa con pacto de retro no da derecho a
devolución, aunque se declare por resolución firme. -/
example :
    ProcedeLaDevolucion { seDeclaroPorResolucionFirme := true, esRetrocesion := true } = false := by
  decide

/-- [LITPAJD 54.1] Sin justificación del pago ni exención declarada, el documento solo se admite en el
Registro si se acredita su presentación: la presentación es la llave, y sin ella no se abre. -/
theorem el_cierre_registral_cede_con_la_presentacion (j e : Bool) :
    SeAdmiteEnOficinaORegistroPublico j e false = (j || e) := by
  unfold SeAdmiteEnOficinaORegistroPublico
  cases j <;> cases e <;> rfl

end LeyEspanola.Pruebas.AdversarialesITPAJD
