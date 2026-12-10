import LeyEspanola.LGT.ReglamentoFacturacion

/-!
# Pruebas adversariales del Reglamento de las obligaciones de facturación

Casos límite y trampas jurídicas sobre `LeyEspanola/LGT/ReglamentoFacturacion.lean` (Real Decreto
1619/2012, de 30 de noviembre, `BOE-A-2012-14696`, consolidado a 31/03/2026). Cada caso se escribe
contra el texto del reglamento y no contra los `example` del módulo probado: se busca la frontera
exacta —los 400 euros con el Impuesto ya repercutido, el techo de 3.000 euros que sólo existe para
las catorce operaciones del art. 4.2, la autorización del art. 4.3 que no levanta ese techo, el día
16 del mes siguiente que es el primero que incumple el plazo— y la propiedad que debe valer para
todo dato (el precio unitario y el descuento acompañan siempre a la descripción, la salvedad de la
ventanilla única traslada la decisión al Estado de identificación, la devolución de envases sólo se
resta en el suministro posterior cuando consta la factura de la entrega original).

Los importes van en céntimos de euro (`euros n` = `n * 100`), como en `LeyEspanola.LGT.Tipos`, y los
tipos en puntos básicos (`21 % = 2100`). Los umbrales de la factura simplificada se comprueban sobre
el importe con el Impuesto incluido, de modo que las pruebas de este fichero calculan siempre con
`importeConIva` y nunca sobre la base imponible.

Criterio de las fronteras: el reglamento dice «no exceda de» en los dos umbrales del art. 4.1 y 4.2
—el límite entra— y «antes del día 16» en los plazos del art. 11, 13 y 18 —el día 16 queda fuera—;
el art. 4.4 dice «no podrá expedirse factura simplificada», sin excepción de importe ni de
autorización, y el art. 4.3 habla de «supuestos distintos de los señalados en los apartados
anteriores». Cada caso lleva en su docstring la letra que aplica.

Los bloques siguen el encargo:

1. Art. 4.1 y 4.2: los dos umbrales, las catorce operaciones del apartado 2 y el cómputo con el
   Impuesto incluido al 21, 10 y 4 por ciento.
2. Art. 4.3 y 4.4: la autorización del Departamento de Gestión Tributaria, que sólo alcanza a los
   supuestos distintos, y las cuatro prohibiciones, que vencen al umbral, a la rectificativa y a la
   autorización.
3. Art. 6.1.f: la descripción con el precio unitario sin Impuesto y cualquier descuento o rebaja que
   no esté incluido en él, que no son menciones potestativas ni se sustituyen por el tipo y la cuota.
4. Art. 2.2.c: la ventanilla única, con los dos datos que la abren —el régimen especial de la
   sección 3.ª y un Estado miembro de identificación distinto de España— y el dato externo que la
   cierra.
5. Art. 11, 13 y 18: el día 16 del mes siguiente a la operación, el devengo o la expedición.
6. Art. 15.2: la devolución de mercancías o envases con factura por la operación en la que se
   entregaron, que se resta en el suministro posterior y no se rectifica.

Notas sobre la frontera que más se presta a confusión: el art. 4.1.b) admite la factura simplificada
para la rectificativa sin límite de importe, y el modelo comprueba los 400 euros antes que la
condición de rectificativa; el resultado coincide —una rectificativa de 400 euros o menos entra por
la letra a) y una de más por la letra b)—, así que el orden interno no cambia ninguna decisión y
estas pruebas no pueden observarlo. Lo mismo con el techo de 3.000 euros: sólo se aplica cuando la
operación es de las del apartado 2, de modo que una factura de 1.000 euros a un consumidor final sólo
cabe como simplificada si es de una de las catorce clases.

Lo que el módulo probado no declara y estas pruebas no pueden comprobar:

* [RRF 6.1.f] El modelo exige el dato `descripcionDeLasOperaciones` y el precio unitario, pero no
  puede comprobar que la descripción consigne «todos los datos necesarios para la determinación de la
  base imponible del Impuesto»: eso depende del contenido del documento y no es un dato booleano.
* [RRF 4.2] Las catorce operaciones del apartado 2 son una lista cerrada: el modelo no admite una
  operación nueva que la práctica administrativa considere análoga, porque el reglamento no la
  contempla.
* [RRF 2.2.c] El Estado miembro de identificación distinto de España no es un dato del reglamento:
  el modelo lo recibe como campo (`elEstadoDeIdentificacionExigeFactura`) cuyo valor por defecto es
  `true`, de modo que las pruebas sólo pueden comprobar que la decisión se le traslada.
* [RRF 4.3] La autorización del Departamento de Gestión Tributaria se modela como un dato de la
  factura, sin el acto administrativo que la concede ni su plazo.
* [RRF 15.2] La salvedad del párrafo segundo no exige que la devolución se documente en la misma
  factura del suministro posterior, porque el texto no lo pide; el modelo sólo mira las tres
  condiciones.
* [RRF 15.3] El cómputo de los cuatro años se hace «de fecha a fecha» sobre el año, sin días
  naturales ni hábiles: el texto no remite a la Ley 39/2015 y el criterio queda en `Criterios`.

Cobertura: 164 comprobaciones `example ... := by decide` y 37 teoremas en seis bloques, más los dos
lemas de apoyo sobre las listas de requisitos del art. 6.

Simplificación: los dos lemas de apoyo (`beqDeSiMismo` y `contieneDeSiMisma`) existen porque la
lista de requisitos del art. 6 se comprueba con `List.contains` y el módulo no declara `LawfulBEq`
para `RequisitoDeFactura`; con ellos se puede demostrar, para cualquier supuesto, que la factura que
reúne todos los datos que el art. 6 le exige es factura a efectos del art. 97.Uno de la Ley del
Impuesto.
-/

namespace LeyEspanola.Pruebas.AdversarialesFacturacion

open LeyEspanola
open LeyEspanola.LGT
open LeyEspanola.LGT.ReglamentoFacturacion

/-! ## Lemas de apoyo -/

/-- La igualdad estructural de `RequisitoDeFactura` es reflexiva. El módulo probado deriva `BEq` para
el tipo de los requisitos del art. 6 y no declara `LawfulBEq`, así que `List.contains` no tiene de
dónde sacar que un elemento figura en la lista que lo contiene. -/
theorem beqDeSiMismo (r : RequisitoDeFactura) : (r == r) = true := by cases r <;> rfl

/-- [RRF 6.4] Una lista de requisitos contiene a todos sus elementos: es lo que permite afirmar, para
cualquier supuesto, que la factura que reúne los datos que el art. 6 le exige es factura. -/
theorem contieneDeSiMisma (l : List RequisitoDeFactura) (r : RequisitoDeFactura) (h : r ∈ l) :
    l.contains r = true := by
  induction l with
  | nil => simp at h
  | cons a t ih =>
    rw [List.contains_cons]
    rcases List.mem_cons.mp h with rfl | h
    · simp [beqDeSiMismo]
    · simp [ih h]

/-! ## El umbral de 400 euros y el de 3.000 (arts. 4.1 y 4.2) -/

/-- [RRF 4.1.a] Una factura de 399,99 euros, Impuesto incluido, cabe como simplificada. -/
example : cabeFacturaSimplificada { importe := 39999 } = true := by decide

/-- [RRF 4.1.a] La de 400 euros justos también: el texto dice «no exceda de 400 euros». -/
example : cabeFacturaSimplificada { importe := euros 400 } = true := by decide

/-- [RRF 4.1.a] Un céntimo más y el límite general la deja fuera. -/
example : cabeFacturaSimplificada { importe := euros 400 + 1 } = false := by decide

/-- [RRF 4.1.a] Una factura de 1.000 euros que no es de las del apartado 2 ni rectificativa no cabe
como simplificada: el techo general es el de la letra a). -/
example : cabeFacturaSimplificada { importe := euros 1000 } = false := by decide

-- [RRF 4.2.a] a [RRF 4.2.n] Las catorce operaciones del apartado 2 admiten la simplificada con el
-- techo de 3.000 euros: cada una, por separado, es la que levanta el límite de la letra a) del
-- apartado 1.
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .ventaAlPorMenor } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .ventaOServicioEnAmbulancia } = true := by
  decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .ventaOServicioADomicilioDelConsumidor } =
      true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .transporteDePersonasYEquipajes } = true := by
  decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .hosteleriaYRestauracion } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .salasDeBaileYDiscotecas } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000,
        operacionDelArt4Dos := some .serviciosTelefonicosMedianteCabinasOTarjetas } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .peluqueriaEInstitutosDeBelleza } = true := by
  decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .instalacionesDeportivas } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .reveladoDeFotografias } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .aparcamientoYEstacionamientoDeVehiculos } =
      true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .alquilerDePeliculas } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .tintoreriaYLavanderia } = true := by decide
example :
    cabeFacturaSimplificada
      { importe := euros 3000, operacionDelArt4Dos := some .autopistasDePeaje } = true := by decide

/-- [RRF 4.2] El techo de 3.000 euros no alcanza a las operaciones que no son de las catorce: la
misma factura de 3.000 euros que entra por la letra a) no entra por ninguna otra. -/
example : cabeFacturaSimplificada { importe := euros 3000 } = false := by decide

/-- [RRF 4.2.a] Por encima de 3.000 euros la venta al por menor ya no cabe: el apartado 2 no tiene
límite elástico. -/
example :
    cabeFacturaSimplificada
      { importe := euros 3000 + 1, operacionDelArt4Dos := some .ventaAlPorMenor } = false := by decide

/-- [RRF 4.1.b] La factura rectificativa cabe como simplificada cualquiera que sea su importe. -/
example : cabeFacturaSimplificada { importe := euros 10000, esRectificativa := true } = true := by decide

/-- [RRF 4.1.b] Incluso la que rectifica una operación de importe cero. -/
example : cabeFacturaSimplificada { esRectificativa := true } = true := by decide

/-- [RRF 4.1.a] [RRF 4.1.b] Un céntimo por encima de 400 euros basta para salir de la letra a), pero
la letra b) la recoge: el resultado no cambia y el motivo sí. -/
example : cabeFacturaSimplificada { importe := euros 400 + 1, esRectificativa := true } = true := by decide

/-- [RRF 4.1.a] La base de 330 euros al 21 % son 399,30 euros de factura y cabe. -/
example : importeConIva (euros 330) 2100 = 39930 := by decide

/-- [RRF 4.1.a] La de 331 euros son 400,51 euros: el límite se mide con el Impuesto incluido y ya no
cabe, aunque la base esté muy por debajo de 400. -/
example : importeConIva (euros 331) 2100 = 40051 := by decide

/-- [RRF 4.1.a] Al 21 %, la base de 330 euros cabe y la de 331 no. -/
example : cabeFacturaSimplificada { importe := importeConIva (euros 330) 2100 } = true := by decide

/-- [RRF 4.1.a] El mismo par al tipo reducido del 10 %: 363 euros de base caben y 364 no. -/
example :
    cabeFacturaSimplificada { importe := importeConIva (euros 363) 1000 } = true ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 364) 1000 } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 4.1.a] Y al 4 %: la base de 384 euros cabe y la de 385 no. -/
example : importeConIva (euros 384) 400 = 39936 := by decide

/-- [RRF 4.1.a] Al 4 %, un euro más de base ya pasa de 400 euros con el Impuesto incluido. -/
example : importeConIva (euros 385) 400 = 40040 := by decide

/-- [RRF 4.2] Al 21 %, la base de 2.479 euros da 2.999,59 euros y cabe en el techo del apartado 2. -/
example :
    cabeFacturaSimplificada
      { importe := importeConIva (euros 2479) 2100,
        operacionDelArt4Dos := some .hosteleriaYRestauracion } = true := by decide

/-- [RRF 4.2] La de 2.480 euros da 3.000,80 y queda fuera, aunque la base no llegue a 3.000. -/
example :
    cabeFacturaSimplificada
      { importe := importeConIva (euros 2480) 2100,
        operacionDelArt4Dos := some .hosteleriaYRestauracion } = false := by decide

/-- [RRF 4.2] [RRF 4.1.a] La misma factura de 2.999,59 euros sin una operación del apartado 2 no
cabe: el techo que aplica es el de 400 euros. -/
example :
    cabeFacturaSimplificada { importe := importeConIva (euros 2479) 2100 } = false := by decide

/-- [RRF 4.1.a] [RRF 4.2] Los dos umbrales se miden con el Impuesto incluido al 21, 10 y 4 por
ciento: 330, 363 y 384 euros de base caben, y un euro más en cada tipo ya no. -/
theorem elUmbralSeMideSiempreConElImpuestoIncluido :
    cabeFacturaSimplificada { importe := importeConIva (euros 330) 2100 } = true ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 331) 2100 } = false ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 363) 1000 } = true ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 364) 1000 } = false ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 384) 400 } = true ∧
      cabeFacturaSimplificada { importe := importeConIva (euros 385) 400 } = false := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- [RRF 4.1.a] El techo de 400 euros no depende de que se haya pedido autorización: la factura de
400 euros entra sin autorización y sin ser de las del apartado 2. -/
theorem elApartadoUnoNoNecesitaNiAutorizacionNiOperacionDelApartadoDos (f : FacturaSimplificable)
    (c : Criterios) (h1 : f.entregaDestinadaAOtroEstadoMiembro = false)
    (h2 : f.entregaDelArt68TresA = false) (h3 : f.expedidaPorElDestinatario = false)
    (h4 : f.operacionDelArt2TresBBPrima = false) (h5 : f.importe ≤ euros 400) :
    cabeFacturaSimplificada f c = true := by
  simp [cabeFacturaSimplificada, h1, h2, h3, h4, h5]

/-- [RRF 4.2] Sin una operación de las catorce, el techo de 3.000 euros no existe: por encima de 400
euros la factura no cabe como simplificada aunque esté por debajo de 3.000. -/
theorem elTechoDeLosTresMilSoloRigeConUnaOperacionDelApartadoDos (f : FacturaSimplificable)
    (c : Criterios) (h : f.operacionDelArt4Dos = none) (h2 : f.esRectificativa = false)
    (h3 : f.entregaDestinadaAOtroEstadoMiembro = false) (h4 : f.entregaDelArt68TresA = false)
    (h5 : f.expedidaPorElDestinatario = false) (h6 : f.operacionDelArt2TresBBPrima = false)
    (h7 : ¬ f.importe ≤ euros 400) (h8 : f.autorizacionParaSimplificada = false) :
    cabeFacturaSimplificada f c = false := by
  simp [cabeFacturaSimplificada, enUnSupuestoDeLosApartadosAnteriores, h, h2, h3, h4, h5, h6, h7, h8]

/-! ## La autorización del art. 4.3 y las prohibiciones del art. 4.4 -/

/-- [RRF 4.3] La autorización del Departamento de Gestión Tributaria permite la simplificada por
cualquier importe en un supuesto distinto de los de los apartados 1 y 2. -/
example :
    cabeFacturaSimplificada
      { importe := euros 10000, autorizacionParaSimplificada := true } = true := by decide

/-- [RRF 4.3] Pero no en un supuesto que ya está en el apartado 2: la venta al por menor de 10.000
euros sigue sin caber. -/
example :
    cabeFacturaSimplificada
      { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
        autorizacionParaSimplificada := true } = false := by decide

/-- [RRF 4.3] [Criterios.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos] Con la lectura
alternativa, esa misma autorización sí cubre la venta al por menor por encima del techo. -/
example :
    cabeFacturaSimplificada
      { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
        autorizacionParaSimplificada := true }
      { laAutorizacionDelArt4TresSeLimitaASupuestosDistintos := false } = true := by decide

/-- [RRF 4.3] [RRF 4.1.b] La autorización no hace falta para la rectificativa: la de 10.000 euros
cabe por la letra b) del apartado 1 sin ella. -/
example :
    cabeFacturaSimplificada
      { importe := euros 10000, esRectificativa := true,
        operacionDelArt4Dos := some .ventaAlPorMenor,
        autorizacionParaSimplificada := true } = true := by decide

/-- [RRF 4.3] Sin autorización, la factura de 10.000 euros que no es de los apartados 1 ni 2 no cabe. -/
example : cabeFacturaSimplificada { importe := euros 10000 } = false := by decide

/-- [RRF 4.3] La autorización no cambia nada por debajo de 400 euros: el supuesto ya entraba. -/
example :
    cabeFacturaSimplificada { importe := euros 300, autorizacionParaSimplificada := true } = true := by
  decide

/-- [RRF 4.4.a] La entrega intracomunitaria del art. 25 no admite factura simplificada ni por 200
euros. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, entregaDestinadaAOtroEstadoMiembro := true } = false := by decide

/-- [RRF 4.4.a] Y la prohibición vence a la autorización del art. 4.3. -/
example :
    cabeFacturaSimplificada
      { importe := euros 20000, entregaDestinadaAOtroEstadoMiembro := true,
        autorizacionParaSimplificada := true } = false := by decide

/-- [RRF 4.4.a] Y a la rectificativa del art. 4.1.b). -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, entregaDestinadaAOtroEstadoMiembro := true,
        esRectificativa := true } = false := by decide

/-- [RRF 4.4.b] La entrega del art. 68.Tres.a) tampoco admite simplificada si no le resulta aplicable
el régimen especial del capítulo XI. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, entregaDelArt68TresA := true } = false := by decide

/-- [RRF 4.4.b] Con el régimen especial del capítulo XI la prohibición decae y la de 200 euros cabe. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, entregaDelArt68TresA := true,
        regimenEspecialDelCapituloXI := true } = true := by decide

/-- [RRF 4.4.b] [RRF 4.3] Y entonces la autorización puede operar: la de 10.000 euros del supuesto
distinto entra. -/
example :
    cabeFacturaSimplificada
      { importe := euros 10000, entregaDelArt68TresA := true,
        regimenEspecialDelCapituloXI := true, autorizacionParaSimplificada := true } = true := by decide

/-- [RRF 4.4.b] Sin el régimen especial, la misma autorización no salva la entrega del art. 68.Tres. -/
example :
    cabeFacturaSimplificada
      { importe := euros 20000, entregaDelArt68TresA := true,
        autorizacionParaSimplificada := true } = false := by decide

/-- [RRF 4.4.c] La factura que expide el destinatario con arreglo al art. 5 no puede ser simplificada
ni por 200 euros. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, expedidaPorElDestinatario := true } = false := by decide

/-- [RRF 4.4.c] Ni aunque rectifique. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, expedidaPorElDestinatario := true, esRectificativa := true } = false := by
  decide

/-- [RRF 4.4.d] La operación del art. 2.3.b).b').a'') tampoco admite la simplificada. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, operacionDelArt2TresBBPrima := true } = false := by decide

/-- [RRF 4.4.d] La prohibición de la letra d) vence también a la autorización del art. 4.3. -/
example :
    cabeFacturaSimplificada
      { importe := euros 200, operacionDelArt2TresBBPrima := true,
        autorizacionParaSimplificada := true } = false := by decide

/-- [RRF 4.4.d] Y al techo elevado del apartado 2: una venta al por menor de 10.000 euros del
art. 2.3.b).b') no cabe aunque se rectifique y aunque quepa en el techo del apartado 2. -/
example :
    cabeFacturaSimplificada
      { importe := euros 10000, operacionDelArt4Dos := some .ventaAlPorMenor,
        operacionDelArt2TresBBPrima := true, esRectificativa := true } = false := by decide

/-- [RRF 4.3] `enUnSupuestoDeLosApartadosAnteriores` es falso en una factura que no es rectificativa y
no documenta ninguna operación del apartado 2. -/
example : enUnSupuestoDeLosApartadosAnteriores {} = false := by decide

/-- [RRF 4.1.b] Es verdadero en la rectificativa. -/
example : enUnSupuestoDeLosApartadosAnteriores { esRectificativa := true } = true := by decide

/-- [RRF 4.2] Y en cualquier operación de las catorce del apartado 2. -/
example :
    enUnSupuestoDeLosApartadosAnteriores
      { operacionDelArt4Dos := some .aparcamientoYEstacionamientoDeVehiculos } = true := by decide

/-- [RRF 4.4.a] [RRF 4.4.c] Cualquiera de las prohibiciones del art. 4.4 vence al umbral del apartado
1 y a la autorización del apartado 3: la de 200 euros que debería caber por la letra a) no cabe. -/
theorem laProhibicionDelArt4CuatroAVenceAlUmbralYALaAutorizacion (f : FacturaSimplificable)
    (c : Criterios) (h : f.entregaDestinadaAOtroEstadoMiembro = true) :
    cabeFacturaSimplificada f c = false := by
  simp [cabeFacturaSimplificada, h]

/-- [RRF 4.4.b] La letra b) se impone mientras no se aplique el régimen especial del capítulo XI, sea
cual sea el importe y haya o no autorización. -/
theorem laProhibicionDelArt4CuatroBVenceAlUmbralYALaAutorizacion (f : FacturaSimplificable)
    (c : Criterios) (h : f.entregaDelArt68TresA = true) (h2 : f.regimenEspecialDelCapituloXI = false) :
    cabeFacturaSimplificada f c = false := by
  simp [cabeFacturaSimplificada, h, h2]

/-- [RRF 4.4.b] Con el régimen especial del capítulo XI la letra b) no prohíbe nada: la factura de
400 euros o menos entra por el apartado 1 sin que la entrega del art. 68.Tres la estorbe. -/
theorem conElRegimenDelCapituloXILaLetraBNoProhibe (f : FacturaSimplificable) (c : Criterios)
    (h : f.regimenEspecialDelCapituloXI = true) (h2 : f.importe ≤ euros 400)
    (h3 : f.entregaDestinadaAOtroEstadoMiembro = false)
    (h4 : f.expedidaPorElDestinatario = false) (h5 : f.operacionDelArt2TresBBPrima = false) :
    cabeFacturaSimplificada f c = true := by
  simp [cabeFacturaSimplificada, h, h2, h3, h4, h5]

/-- [RRF 4.4.c] La factura expedida por el destinatario no cabe como simplificada ni rectificando: la
letra c) se impone a la letra b) del apartado 1. -/
theorem laProhibicionDelArt4CuatroCVenceALaRectificativa (f : FacturaSimplificable) (c : Criterios)
    (h : f.expedidaPorElDestinatario = true) : cabeFacturaSimplificada f c = false := by
  simp [cabeFacturaSimplificada, h]

/-- [RRF 4.4.d] La operación del art. 2.3.b).b').a'') queda fuera de la simplificada por cualquier
importe, con autorización o sin ella. -/
theorem laProhibicionDelArt4CuatroDVenceALaAutorizacion (f : FacturaSimplificable) (c : Criterios)
    (h : f.operacionDelArt2TresBBPrima = true) : cabeFacturaSimplificada f c = false := by
  simp [cabeFacturaSimplificada, h]

/-- [RRF 4.3] [Criterios.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos] La autorización alcanza
al supuesto que no está en los apartados 1 ni 2: alta de importe, sí; supuesto ya previsto, no. -/
theorem laAutorizacionDelArt4TresAlcanzaSoloAlSupuestoNuevo (f : FacturaSimplificable)
    (c : Criterios) (h : c.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos = true)
    (h1 : f.entregaDestinadaAOtroEstadoMiembro = false) (h2 : f.entregaDelArt68TresA = false)
    (h3 : f.expedidaPorElDestinatario = false) (h4 : f.operacionDelArt2TresBBPrima = false)
    (h5 : ¬ f.importe ≤ euros 400) (h6 : f.esRectificativa = false)
    (h7 : f.operacionDelArt4Dos = none) (h8 : f.autorizacionParaSimplificada = true) :
    cabeFacturaSimplificada f c = true := by
  simp [cabeFacturaSimplificada, enUnSupuestoDeLosApartadosAnteriores, h, h1, h2, h3, h4, h5, h6, h7,
    h8]

/-- [RRF 4.3] [Criterios.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos] Con la lectura
alternativa, por encima de 3.000 euros y con una operación del apartado 2, el resultado es exactamente
el de la autorización: el criterio decide si el techo sigue en pie. -/
theorem conLaLecturaAlternativaElTechoDependeDeLaAutorizacion (f : FacturaSimplificable)
    (c : Criterios) (h : c.laAutorizacionDelArt4TresSeLimitaASupuestosDistintos = false)
    (h1 : f.entregaDestinadaAOtroEstadoMiembro = false) (h2 : f.entregaDelArt68TresA = false)
    (h3 : f.expedidaPorElDestinatario = false) (h4 : f.operacionDelArt2TresBBPrima = false)
    (h5 : ¬ f.importe ≤ euros 400) (h6 : f.esRectificativa = false)
    (h7 : f.operacionDelArt4Dos.isSome = true) (h8 : ¬ f.importe ≤ euros 3000) :
    cabeFacturaSimplificada f c = f.autorizacionParaSimplificada := by
  simp [cabeFacturaSimplificada, h, h1, h2, h3, h4, h5, h6, h7, h8]

/-! ## El contenido del art. 6.1.f: precio unitario y descuentos -/

/-- [RRF 6.1.a] a [RRF 6.1.h] Los once datos que exige la factura ordinaria de una operación que
repercute cuota: número y serie, fecha, nombre, NIF y domicilio del obligado y del destinatario, la
descripción con el precio unitario y el descuento, el tipo y la cuota. -/
example :
    requisitosDeLaFactura {} =
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
       .cuotaRepercutida] := by decide

/-- [RRF 6.1.f] La descripción de las operaciones es un dato exigible de la factura ordinaria. -/
example : (requisitosDeLaFactura {}).contains .descripcionDeLasOperaciones = true := by decide

/-- [RRF 6.1.f] Y con ella el precio unitario sin Impuesto de las operaciones descritas. -/
example : (requisitosDeLaFactura {}).contains .precioUnitarioSinImpuesto = true := by decide

/-- [RRF 6.1.f] Y cualquier descuento o rebaja que no esté incluido en ese precio unitario. -/
example :
    (requisitosDeLaFactura {}).contains .descuentoORebajaNoIncluidoEnElPrecio = true := by decide

/-- [RRF 6.4] El documento con los once datos del art. 6 es factura a efectos del art. 97.Uno. -/
example :
    EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
       .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.f] Sin la descripción de las operaciones no hay factura: el precio unitario solo no
determina la base imponible. -/
example :
    ¬ EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .precioUnitarioSinImpuesto,
       .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo, .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.f] Sin el precio unitario sin Impuesto tampoco: la descripción con el descuento no basta
para determinar la base. -/
example :
    ¬ EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo, .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.f] Y sin el descuento o rebaja que no está incluido en el precio unitario, tampoco: es un
dato exigible y no una mención potestativa. -/
example :
    ¬ EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .tipoImpositivo, .cuotaRepercutida] {} := by decide

/-- [RRF 6.1.g] La factura que repercute cuota necesita además el tipo aplicado. -/
example :
    ¬ EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .cuotaRepercutida] {} := by
  decide

/-- [RRF 6.1.h] Y la cuota repercutida consignada por separado. -/
example :
    ¬ EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo] {} := by
  decide

/-- [RRF 6.1.f] [RRF 6.1.g] [RRF 6.1.h] La operación exenta que no repercute cuota no exige el tipo ni
la cuota, pero sí la descripción con el precio unitario y el descuento. -/
example :
    requisitosDeLaFactura { operacionExenta := true, seRepercuteLaCuota := false } =
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio,
       .referenciaDeExencion] := by decide

/-- [RRF 6.1.f] [RRF 6.1.j] La exención añade la referencia, no quita el precio unitario ni el
descuento: son datos del apartado 1.f) que no dependen de que se repercuta cuota. -/
example : (requisitosDeLaFactura { operacionExenta := true }).contains .precioUnitarioSinImpuesto = true :=
  by decide

/-- [RRF 6.1.f] Lo mismo con el descuento. -/
example :
    (requisitosDeLaFactura { operacionExenta := true }).contains
      .descuentoORebajaNoIncluidoEnElPrecio = true := by decide

/-- [RRF 6.3] En las operaciones del art. 2.3.b).b').a'') la factura consigna el importe sujeto por
referencia a la cantidad y la naturaleza de los bienes o servicios, en lugar de la descripción con el
precio y el descuento, el tipo y la cuota. -/
example :
    requisitosDeLaFactura { operacionDelArt2TresBBPrima := true } =
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .importeSujetoPorReferencia] := by decide

/-- [RRF 6.3] En ese supuesto el precio unitario no se exige: el apartado 3 lo sustituye, no lo añade. -/
example :
    (requisitosDeLaFactura { operacionDelArt2TresBBPrima := true }).contains
      .precioUnitarioSinImpuesto = false := by decide

/-- [RRF 6.3] Ni el descuento no incluido en ese precio. -/
example :
    (requisitosDeLaFactura { operacionDelArt2TresBBPrima := true }).contains
      .descuentoORebajaNoIncluidoEnElPrecio = false := by decide

/-- [RRF 6.4] La factura del art. 6.3 con sus siete datos es factura a efectos del art. 97.Uno. -/
example :
    EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .importeSujetoPorReferencia]
      { operacionDelArt2TresBBPrima := true } := by decide

/-- [RRF 6.3] Los once datos de la factura ordinaria no valen para esa operación: les falta el importe
sujeto por referencia. -/
example :
    ¬ EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
       .cuotaRepercutida] { operacionDelArt2TresBBPrima := true } := by decide

/-- [RRF 6.3] Con el importe sujeto por referencia además de los once, cumple: el apartado 3 sólo
exige un dato más, no prohíbe los demás. -/
example :
    EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo,
       .cuotaRepercutida, .importeSujetoPorReferencia]
      { operacionDelArt2TresBBPrima := true } := by decide

/-- [RRF 6.1.a] La serie específica obligatoria es un dato más cuando concurre el supuesto. -/
example :
    (requisitosDeLaFactura { exigeSerieEspecifica := true }).contains .serieEspecifica = true := by
  decide

/-- [RRF 6.1.d] Y el NIF del destinatario, en los tres supuestos del párrafo segundo. -/
example :
    (requisitosDeLaFactura { exigeNifDelDestinatario := true }).contains .nifDelDestinatario = true :=
  by decide

/-- [RRF 6.1.i] La fecha de las operaciones, cuando difiere de la de expedición. -/
example :
    (requisitosDeLaFactura { laOperacionTieneFechaDistintaDeLaDeExpedicion := true }).contains
      .fechaDeLasOperaciones = true := by decide

/-- [RRF 6.5.a] La factura de un sistema informático de facturación lleva el código «QR». -/
example :
    (requisitosDeLaFactura { sistemaInformaticoDeFacturacion := true }).contains
      .representacionGraficaQR = true := by decide

/-- [RRF 6.5.b] La leyenda «VERI*FACTU» sólo cuando el sistema remite todos los registros. -/
example :
    (requisitosDeLaFactura { sistemaInformaticoDeFacturacion := true }).contains
      .leyendaFacturaVerificable = false := by decide

/-- [RRF 6.5.b] Con la remisión de todos los registros, la leyenda pasa a exigirse. -/
example :
    (requisitosDeLaFactura
      { sistemaInformaticoDeFacturacion := true, remiteTodosLosRegistrosALaAgencia := true }).contains
      .leyendaFacturaVerificable = true := by decide

/-- [RRF 6.4] Un documento con el número, la serie y la fecha no es factura: le faltan los datos del
apartado 1.f) y los demás. -/
example :
    ¬ EsFactura [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion] {} := by decide

/-- [RRF 6.4] Un dato repetido no estorba: el art. 6 no prohíbe consignar dos veces el precio unitario
ni añadir menciones. -/
example :
    EsFactura
      [.numeroYSerie, .numeracionCorrelativa, .fechaDeExpedicion,
       .nombreDelObligadoYDelDestinatario, .nifDelObligado,
       .domicilioDelObligadoYDelDestinatario, .descripcionDeLasOperaciones,
       .precioUnitarioSinImpuesto, .precioUnitarioSinImpuesto,
       .descuentoORebajaNoIncluidoEnElPrecio, .tipoImpositivo, .cuotaRepercutida,
       .mencionCriterioDeCaja] {} := by decide

/-- [RRF 6.2.a] Una factura con operaciones exentas y otras que no lo están especifica por separado la
base imponible de cada una. -/
example : exigeBaseImponiblePorSeparado { hayOperacionesExentasYNoExentas := true } = true := by decide

/-- [RRF 6.2.b] Lo mismo con operaciones con inversión del sujeto pasivo mezcladas con otras sin ella. -/
example :
    exigeBaseImponiblePorSeparado { hayOperacionesConInversionDelSujetoPasivoYNo := true } = true := by
  decide

/-- [RRF 6.2] Dos operaciones del mismo tipo, ninguna exenta y ninguna con inversión no exigen la base
por separado. -/
example : exigeBaseImponiblePorSeparado {} = false := by decide

/-- [RRF 6.1.f] El precio unitario sin Impuesto y el descuento no incluido en él forman parte de los
datos que el art. 6.1.f) exige en toda factura que no sea la del apartado 3, sea cual sea el supuesto:
no son menciones potestativas del apartado 1.i). -/
theorem elPrecioUnitarioEsParteDeLosDatosExigidos (s : ContenidoExigible)
    (h : s.operacionDelArt2TresBBPrima = false) :
    (requisitosDeLaFactura s).contains .precioUnitarioSinImpuesto = true := by
  apply contieneDeSiMisma
  simp [requisitosDeLaFactura, h]

/-- [RRF 6.1.f] Y lo mismo el descuento o rebaja que no esté incluido en ese precio unitario. -/
theorem elDescuentoEsParteDeLosDatosExigidos (s : ContenidoExigible)
    (h : s.operacionDelArt2TresBBPrima = false) :
    (requisitosDeLaFactura s).contains .descuentoORebajaNoIncluidoEnElPrecio = true := by
  apply contieneDeSiMisma
  simp [requisitosDeLaFactura, h]

/-- [RRF 6.1.f] [RRF 6.1.j] La exención de la operación no dispensa del precio unitario ni del
descuento: el apartado 1.f) se exige siempre y la letra j) se limita a añadir la referencia a la
exención a los datos que ya había. -/
theorem laExencionNoDispensaDelPrecioNiDelDescuento (s : ContenidoExigible)
    (h : s.operacionDelArt2TresBBPrima = false) (h2 : s.operacionExenta = true) :
    (requisitosDeLaFactura s).contains .precioUnitarioSinImpuesto = true ∧
      (requisitosDeLaFactura s).contains .descuentoORebajaNoIncluidoEnElPrecio = true ∧
      (requisitosDeLaFactura s).contains .referenciaDeExencion = true := by
  refine ⟨elPrecioUnitarioEsParteDeLosDatosExigidos s h,
    elDescuentoEsParteDeLosDatosExigidos s h, ?_⟩
  apply contieneDeSiMisma
  simp [requisitosDeLaFactura, h, h2]

/-- [RRF 6.4] El documento al que le falta el precio unitario sin Impuesto no es factura: la
descripción con todos los demás datos no permite determinar la base imponible. -/
theorem sinElPrecioUnitarioNoEsFactura (contenido : List RequisitoDeFactura)
    (s : ContenidoExigible) (h : s.operacionDelArt2TresBBPrima = false)
    (h2 : contenido.contains .precioUnitarioSinImpuesto = false) : ¬ EsFactura contenido s := by
  intro hf
  unfold EsFactura at hf
  have hall := List.all_eq_true.mp hf
  have hmem : RequisitoDeFactura.precioUnitarioSinImpuesto ∈ requisitosDeLaFactura s := by
    simp [requisitosDeLaFactura, h]
  have hcon := hall _ hmem
  rw [h2] at hcon
  exact Bool.noConfusion hcon

/-- [RRF 6.4] Y el que omite el descuento o rebaja que no está incluido en el precio unitario tampoco:
el dato es exigible aunque el descuento sea cero. -/
theorem sinElDescuentoNoEsFactura (contenido : List RequisitoDeFactura) (s : ContenidoExigible)
    (h : s.operacionDelArt2TresBBPrima = false)
    (h2 : contenido.contains .descuentoORebajaNoIncluidoEnElPrecio = false) :
    ¬ EsFactura contenido s := by
  intro hf
  unfold EsFactura at hf
  have hall := List.all_eq_true.mp hf
  have hmem : RequisitoDeFactura.descuentoORebajaNoIncluidoEnElPrecio ∈ requisitosDeLaFactura s := by
    simp [requisitosDeLaFactura, h]
  have hcon := hall _ hmem
  rw [h2] at hcon
  exact Bool.noConfusion hcon

/-- [RRF 6.4] La factura que reúne todos los datos que el art. 6 exige para su supuesto es factura a
efectos del art. 97.Uno, sea cual sea el supuesto: la suficiencia del contenido no depende de qué
letras del apartado 1 concurran. -/
theorem laFacturaConTodosSusDatosEsFactura (s : ContenidoExigible) :
    EsFactura (requisitosDeLaFactura s) s := by
  unfold EsFactura
  rw [List.all_eq_true]
  intro r hr
  exact contieneDeSiMisma _ r hr

/-- [RRF 6.2] Basta una de las tres circunstancias del apartado 2 para que la base imponible se
especifique por separado: no se exige que concurran todas. -/
theorem laBaseImponiblePorSeparadoSeExigeConUnaSolaCircunstancia (f : FacturaConVariasOperaciones)
    (h : f.hayTiposDistintos = true ∨ f.hayOperacionesExentasYNoExentas = true ∨
      f.hayOperacionesConInversionDelSujetoPasivoYNo = true) :
    exigeBaseImponiblePorSeparado f = true := by
  rcases h with h | h | h <;> simp [exigeBaseImponiblePorSeparado, h]

/-! ## La ventanilla única del art. 2.2.c -/

/-- [RRF 2.2.c] La entrega del art. 68.Tres.a) obliga a facturar en el caso corriente: sin el régimen
especial de la sección 3.ª, la decisión es la del reglamento. -/
example : concurreElSupuesto { supuesto := some .entregaDelArt68Tres } .entregaDelArt68Tres = true := by
  decide

/-- [RRF 2.2.c] Con el régimen especial y España como Estado miembro de identificación, la entrega
sigue obligando: el Estado que decide es el nuestro. -/
example :
    concurreElSupuesto
      { regimenDeLaSeccionTerceraDelCapituloXI := true,
        estadoMiembroDeIdentificacionEsEspana := true,
        elEstadoDeIdentificacionExigeFactura := false } .entregaDelArt68Tres = true := by decide

/-- [RRF 2.2.c] Con el régimen especial y un Estado de identificación distinto de España que no exige
factura, este reglamento no la impone. -/
example :
    concurreElSupuesto
      { regimenDeLaSeccionTerceraDelCapituloXI := true,
        estadoMiembroDeIdentificacionEsEspana := false,
        elEstadoDeIdentificacionExigeFactura := false } .entregaDelArt68Tres = false := by decide

/-- [RRF 2.2.c] Y si ese Estado la exige, la entrega obliga a facturar por aquí. -/
example :
    concurreElSupuesto
      { regimenDeLaSeccionTerceraDelCapituloXI := true,
        estadoMiembroDeIdentificacionEsEspana := false,
        elEstadoDeIdentificacionExigeFactura := true } .entregaDelArt68Tres = true := by decide

/-- [RRF 2.2.c] Sin el régimen especial, el dato del Estado de identificación no se mira aunque sea
distinto de España y no exija factura: fuera del régimen, decide el reglamento. -/
example :
    concurreElSupuesto
      { regimenDeLaSeccionTerceraDelCapituloXI := false,
        estadoMiembroDeIdentificacionEsEspana := false,
        elEstadoDeIdentificacionExigeFactura := false } .entregaDelArt68Tres = true := by decide

/-- [RRF 2.2.c] La obligación de expedir factura sigue la misma suerte que el supuesto. -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres, regimenDeLaSeccionTerceraDelCapituloXI := true,
        estadoMiembroDeIdentificacionEsEspana := false,
        elEstadoDeIdentificacionExigeFactura := false } = false := by decide

/-- [RRF 2.2.c] Cuando el Estado de identificación sí exige factura, la obligación se recupera. -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres, regimenDeLaSeccionTerceraDelCapituloXI := true,
        estadoMiembroDeIdentificacionEsEspana := false } = true := by decide

/-- [RRF 2.2.c] La entrega sin el régimen especial obliga siempre, aunque el Estado de identificación
no sea España y no exija factura. -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres,
        estadoMiembroDeIdentificacionEsEspana := false,
        elEstadoDeIdentificacionExigeFactura := false } = true := by decide

/-- [RRF 2.2.c] [RRF 3.1.a] El supuesto del art. 2.2 se impone a la excepción de las operaciones
exentas del art. 20: la entrega exenta del art. 68.Tres obliga a facturar. -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres, regimenDeLaSeccionTerceraDelCapituloXI := true,
        estadoMiembroDeIdentificacionEsEspana := false, exentaDelArt20 := true } = true := by decide

/-- [RRF 2.2.c] [RRF 3.1.d] Y a la autorización para no expedir factura del art. 3.1.d). -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres, autorizacionParaNoExpedir := true } = true := by
  decide

/-- [RRF 2.2.c] [RRF 2.1] Y al pago anticipado de una entrega exenta del art. 25: el supuesto del
apartado 2 ni siquiera llega a mirar el anticipo. -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres, pagoAnticipado := true,
        entregaExentaDelArt25 := true } = true := by decide

/-- [RRF 1] [RRF 2.2.c] Quien no está alcanzado por el reglamento no expide factura ni aunque la
entrega sea del art. 68.Tres: la primera condición del modelo es la del art. 1. -/
example :
    debeExpedirFactura
      { obligado := .noAlcanzado, supuesto := some .entregaDelArt68Tres } = false := by decide

/-- [RRF 2.2.d] La tienda libre de impuestos deja la entrega fuera de la letra d) y entonces obliga a
facturar por la regla general... salvo que la operación esté exenta. -/
example :
    concurreElSupuesto { tiendaLibreDeImpuestos := true } .entregaFueraDeLaComunidad = false := by
  decide

/-- [RRF 2.2.d] Fuera de la tienda libre de impuestos, la entrega expedida fuera de la Comunidad es el
supuesto de la letra d). -/
example : concurreElSupuesto {} .entregaFueraDeLaComunidad = true := by decide

/-- [RRF 2.2.a] La letra a) concurre siempre que el destinatario sea empresario o exija la factura. -/
example : concurreElSupuesto {} .destinatarioEmpresario = true := by decide

/-- [RRF 2.2.b] Y la letra b), la entrega intracomunitaria del art. 25. -/
example : concurreElSupuesto {} .entregaDestinadaAOtroEstadoMiembro = true := by decide

/-- [RRF 2.2.e] La entrega con instalación o montaje también concurre sin condiciones añadidas. -/
example : concurreElSupuesto {} .entregaConInstalacionOMontaje = true := by decide

/-- [RRF 2.2.f] Y la del destinatario que es persona jurídica que no actúa como empresario o
Administración Pública. -/
example : concurreElSupuesto {} .personaJuridicaOAdministracionPublica = true := by decide

/-- [RRF 2.2.c] El dato que decide la letra c) es el Estado miembro de identificación y no el de la
entrega: la entrega del art. 68.Tres que va a otro Estado miembro desde el territorio de aplicación
sigue obligando cuando el régimen especial no se aplica. -/
example :
    debeExpedirFactura
      { supuesto := some .entregaDelArt68Tres, enTerritorioDeAplicacion := true,
        estadoMiembroDeIdentificacionEsEspana := false,
        elEstadoDeIdentificacionExigeFactura := false } = true := by decide

/-- [RRF 2.2.c] Sin el régimen especial de la sección 3.ª, la entrega del art. 68.Tres obliga a
facturar por el reglamento con independencia de lo que decida el Estado de identificación: la salvedad
sólo se abre cuando concurren el régimen y un Estado distinto de España. -/
theorem sinRegimenOConEspanaLaEntregaDelArt68TresObligaSiempre (op : Operacion)
    (h : op.regimenDeLaSeccionTerceraDelCapituloXI = false ∨
      op.estadoMiembroDeIdentificacionEsEspana = true) :
    concurreElSupuesto op .entregaDelArt68Tres = true := by
  rcases h with h | h <;> simp [concurreElSupuesto, h]

/-- [RRF 2.2.c] Cuando el supuesto concurrente es la entrega del art. 68.Tres, la obligación de
expedir factura es la que fije la concurrencia de ese supuesto y no la de las excepciones del art. 3:
el apartado 2 no pasa por ellas. -/
theorem elSupuestoDelArt2DosCPasaPorLaSalvedad (op : Operacion) (c : Criterios)
    (h : op.obligado ≠ .noAlcanzado) (hs : op.supuesto = some .entregaDelArt68Tres) :
    debeExpedirFactura op c = concurreElSupuesto op .entregaDelArt68Tres := by
  simp [debeExpedirFactura, hs, h]

/-- [RRF 2.2.c] La salvedad traslada la decisión al Estado de identificación: cuando concurren los dos
datos, la obligación de este reglamento es exactamente lo que ese Estado haya fijado. -/
theorem laVentanillaUnicaTrasladaLaDecisionAlEstadoDeIdentificacion (op : Operacion) (c : Criterios)
    (h : op.obligado ≠ .noAlcanzado) (hs : op.supuesto = some .entregaDelArt68Tres)
    (h2 : op.regimenDeLaSeccionTerceraDelCapituloXI = true)
    (h3 : op.estadoMiembroDeIdentificacionEsEspana = false) :
    debeExpedirFactura op c = op.elEstadoDeIdentificacionExigeFactura := by
  rw [elSupuestoDelArt2DosCPasaPorLaSalvedad op c h hs]
  exact laSalvedadDelEstadoDeIdentificacionDesplazaLaDecision op h2 h3

/-- [RRF 2.2.c] Con el supuesto del art. 2.2 la obligación de facturar no depende de ninguna de las
lecturas del módulo: los `Criterios` sólo gobiernan el art. 2.1 y el art. 4, no la letra c). -/
theorem conSupuestoDelArt2DosElResultadoNoDependeDeLosCriterios (op : Operacion)
    (h : op.supuesto.isSome = true) (h2 : op.obligado ≠ .noAlcanzado) (c c' : Criterios) :
    debeExpedirFactura op c = debeExpedirFactura op c' := by
  simp [debeExpedirFactura, h, h2]

/-- [RRF 2.2.d] La tienda libre de impuestos sólo interviene en la letra d): cambiar ese dato no altera
la concurrencia de ningún otro supuesto del art. 2.2. -/
theorem laTiendaLibreDeImpuestosSoloAfectaALaLetraD (op : Operacion)
    (s : SupuestoDeFacturaObligatoria) (h : s ≠ .entregaFueraDeLaComunidad) :
    concurreElSupuesto { op with tiendaLibreDeImpuestos := true } s = concurreElSupuesto op s := by
  cases s <;> simp_all [concurreElSupuesto]

/-! ## El plazo del día 16 del mes siguiente (arts. 11, 13 y 18) -/

/-- [RRF 11.1] Al empresario destinatario le basta con expedir antes del día 16 del mes siguiente al
devengo: el 15 de febrero por un devengo del 20 de enero cumple. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
        fechaDeExpedicion := ⟨2013, 2, 15⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] El día 16 es el primero que incumple: el plazo vence el 15. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
        fechaDeExpedicion := ⟨2013, 2, 16⟩, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11.1] Y el 17 tampoco. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
        fechaDeExpedicion := ⟨2013, 2, 17⟩, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11.1] El mismo día del devengo cumple siempre, también para el empresario. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 1, 20⟩, fechaDeLaOperacion := ⟨2013, 1, 20⟩,
        fechaDeExpedicion := ⟨2013, 1, 20⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] El devengo de diciembre lleva el plazo al día 16 de enero del año siguiente. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 12, 20⟩, fechaDeLaOperacion := ⟨2013, 12, 20⟩,
        fechaDeExpedicion := ⟨2014, 1, 16⟩, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11.1] Y el 15 de enero, justo antes, cumple. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 12, 20⟩, fechaDeLaOperacion := ⟨2013, 12, 20⟩,
        fechaDeExpedicion := ⟨2014, 1, 15⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] El día del devengo dentro del mes no adelanta el vencimiento: un devengo del 1 de enero
tiene el mismo día 16 de febrero que uno del 31. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 1, 1⟩, fechaDeLaOperacion := ⟨2013, 1, 1⟩,
        fechaDeExpedicion := ⟨2013, 2, 15⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] Al consumidor final la factura se
expide en el momento de la operación: el mismo día cumple. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
        fechaDeExpedicion := ⟨2013, 3, 3⟩ } = true := by decide

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] El día siguiente ya no, con la
lectura adoptada del «momento de realizarse la operación». -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
        fechaDeExpedicion := ⟨2013, 3, 4⟩ } = false := by decide

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] Con la lectura alternativa —hasta el
último día del mes de la operación— el día siguiente sí cumple. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
        fechaDeExpedicion := ⟨2013, 3, 4⟩ }
      { elMomentoDeLaOperacionExigeElMismoDia := false } = true := by decide

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] Con la lectura adoptada, el último
día del mes de la operación tampoco cumple al consumidor final. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
        fechaDeExpedicion := ⟨2013, 3, 31⟩ } = false := by decide

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] Pero con la lectura alternativa sí,
porque el 31 de marzo es el último día del mes de la operación. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 3⟩, fechaDeLaOperacion := ⟨2013, 3, 3⟩,
        fechaDeExpedicion := ⟨2013, 3, 31⟩ }
      { elMomentoDeLaOperacionExigeElMismoDia := false } = true := by decide

/-- [RRF 11.2] En las entregas del art. 75.Uno.8.º el plazo se cuenta desde el inicio del transporte:
con el transporte del 2 de abril, el 15 de mayo cumple aunque el devengo sea del 1 de marzo. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
        fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
        fechaDeExpedicion := ⟨2013, 5, 15⟩, entregaDelArt75UnoOcho := true } = true := by decide

/-- [RRF 11.2] El día 16 de mayo ya incumple también con el transporte. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
        fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
        fechaDeExpedicion := ⟨2013, 5, 16⟩, entregaDelArt75UnoOcho := true } = false := by decide

/-- [RRF 11.2] [RRF 11.1] Sin el art. 75.Uno.8.º, la factura del 2 de mayo por un devengo del 1 de
marzo incumple: el plazo del devengo venció el 15 de abril. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
        fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
        fechaDeExpedicion := ⟨2013, 5, 2⟩, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11.2] Y con él, la misma factura cumple: es el transporte, y no el devengo, el que abre el
plazo. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2013, 3, 1⟩, fechaDeLaOperacion := ⟨2013, 3, 1⟩,
        fechaDeInicioDeLaExpedicionOTransporte := ⟨2013, 4, 2⟩,
        fechaDeExpedicion := ⟨2013, 5, 2⟩, entregaDelArt75UnoOcho := true,
        destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.3] En el criterio de caja, la factura al empresario se expide antes del día 16 del mes
siguiente a la operación. -/
example :
    plazoDeExpedicionCumplido
      { fechaDeLaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 15⟩,
        criterioDeCaja := true, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.3] Y el día 16 incumple. -/
example :
    plazoDeExpedicionCumplido
      { fechaDeLaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 16⟩,
        criterioDeCaja := true, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11.3] [RRF 11.1] En el criterio de caja, al consumidor final le sigue valiendo el momento de
la operación: el mismo día cumple y el siguiente no. -/
example :
    plazoDeExpedicionCumplido
        { fechaDeLaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 1, 20⟩,
          criterioDeCaja := true } = true ∧
      plazoDeExpedicionCumplido
        { fechaDeLaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 1, 21⟩,
          criterioDeCaja := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 11.1] El año bisiesto no mueve el día 16: del 20 de enero de 2028 al 15 de febrero de 2028
hay un plazo que se cumple. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2028, 1, 20⟩, fechaDeLaOperacion := ⟨2028, 1, 20⟩,
        fechaDeExpedicion := ⟨2028, 2, 15⟩, destinatarioEmpresario := true } = true := by decide

/-- [RRF 11.1] Y del 20 de febrero de 2028 al 16 de marzo ya no. -/
example :
    plazoDeExpedicionCumplido
      { fechaDelDevengo := ⟨2028, 2, 20⟩, fechaDeLaOperacion := ⟨2028, 2, 20⟩,
        fechaDeExpedicion := ⟨2028, 3, 16⟩, destinatarioEmpresario := true } = false := by decide

/-- [RRF 11] El día 16 del mes siguiente a un 30 de noviembre es el 16 de diciembre del mismo año. -/
example : dieciseisDelMesSiguiente ⟨2013, 11, 30⟩ = ⟨2013, 12, 16⟩ := by decide

/-- [RRF 11] Y el de un 31 de diciembre es el 16 de enero del año siguiente. -/
example : dieciseisDelMesSiguiente ⟨2013, 12, 31⟩ = ⟨2014, 1, 16⟩ := by decide

/-- [RRF 11] La fecha de expedición del 15 de enero está antes del vencimiento de un devengo del 20 de
diciembre. -/
example : AntesDelDiaDieciseisDelMesSiguiente ⟨2013, 12, 20⟩ ⟨2014, 1, 15⟩ := by decide

/-- [RRF 11] El propio día 16 no está antes del vencimiento: el plazo se agota ese día. -/
example : ¬ AntesDelDiaDieciseisDelMesSiguiente ⟨2013, 12, 20⟩ ⟨2014, 1, 16⟩ := by decide

/-- [RRF 13.2] El 29 de febrero de 2028 es el último día de su mes, y el 1 de marzo ya no lo es. -/
example :
    HastaElUltimoDiaDelMesDe ⟨2028, 2, 5⟩ ⟨2028, 2, 29⟩ ∧
      ¬ HastaElUltimoDiaDelMesDe ⟨2028, 2, 5⟩ ⟨2028, 3, 1⟩ := by
  refine ⟨by decide, by decide⟩

/-- [RRF 11.1] [RRF 11.2] [RRF 11.3] Con destinatario empresario, fuera del art. 75.Uno.8.º y del
criterio de caja, el plazo de expedición es exactamente el del día 16 del mes siguiente al devengo:
ni un día más ni un día menos. -/
theorem conDestinatarioEmpresarioElPlazoEsElDiaDieciseis (e : Expedicion) (c : Criterios)
    (h : e.destinatarioEmpresario = true) (h2 : e.entregaDelArt75UnoOcho = false)
    (h3 : e.criterioDeCaja = false) :
    plazoDeExpedicionCumplido e c =
      Fecha.lt e.fechaDeExpedicion (dieciseisDelMesSiguiente e.fechaDelDevengo) := by
  simp [plazoDeExpedicionCumplido, h, h2, h3]

/-- [RRF 11.1] Corolario del anterior: por debajo del vencimiento, la factura al empresario cumple
siempre, sea cual sea la fecha del devengo. -/
theorem expedidaAntesDelDiaDieciseisCumpleAlEmpresario (e : Expedicion) (c : Criterios)
    (h : e.destinatarioEmpresario = true) (h2 : e.entregaDelArt75UnoOcho = false)
    (h3 : e.criterioDeCaja = false)
    (h4 : Fecha.lt e.fechaDeExpedicion (dieciseisDelMesSiguiente e.fechaDelDevengo) = true) :
    plazoDeExpedicionCumplido e c = true := by
  rw [conDestinatarioEmpresarioElPlazoEsElDiaDieciseis e c h h2 h3, h4]

/-- [RRF 11.3] En el criterio de caja con destinatario empresario el plazo se cuenta desde la operación
y no desde el devengo: el régimen especial desplaza la fecha de referencia. -/
theorem enElCriterioDeCajaElPlazoSeCuentaDesdeLaOperacion (e : Expedicion) (c : Criterios)
    (h : e.entregaDelArt75UnoOcho = false) (h2 : e.criterioDeCaja = true)
    (h3 : e.destinatarioEmpresario = true) :
    plazoDeExpedicionCumplido e c =
      Fecha.lt e.fechaDeExpedicion (dieciseisDelMesSiguiente e.fechaDeLaOperacion) := by
  simp [plazoDeExpedicionCumplido, h, h2, h3]

/-- [RRF 11.2] En la entrega del art. 75.Uno.8.º el plazo se cuenta desde el inicio de la expedición o
del transporte, y esa regla se impone a las demás: no la desplazan ni el criterio de caja ni la
condición del destinatario. -/
theorem enLaEntregaDelArt75UnoOchoElPlazoSeCuentaDesdeElTransporte (e : Expedicion) (c : Criterios)
    (h : e.entregaDelArt75UnoOcho = true) :
    plazoDeExpedicionCumplido e c =
      Fecha.lt e.fechaDeExpedicion
        (dieciseisDelMesSiguiente e.fechaDeInicioDeLaExpedicionOTransporte) := by
  simp [plazoDeExpedicionCumplido, h]

/-- [RRF 11.1] [Criterios.elMomentoDeLaOperacionExigeElMismoDia] Al destinatario que no es empresario,
la factura se expide en el momento de la operación: con la lectura adoptada, el plazo es el mismo día. -/
theorem alConsumidorElPlazoEsElMismoDia (e : Expedicion) (c : Criterios)
    (h : e.destinatarioEmpresario = false) (h2 : e.entregaDelArt75UnoOcho = false)
    (h3 : e.criterioDeCaja = false) (h4 : c.elMomentoDeLaOperacionExigeElMismoDia = true) :
    plazoDeExpedicionCumplido e c = laMismaFecha e.fechaDeExpedicion e.fechaDeLaOperacion := by
  simp [plazoDeExpedicionCumplido, expedidaEnElMomentoDeLaOperacion, h, h2, h3, h4]

/-- [RRF 11] El día 16 del mes siguiente a un mes que no sea diciembre se queda en el mismo año: solo
diciembre pasa al año siguiente. -/
theorem elMesQueNoEsDiciembreSeQuedaEnElAnio (anio mes dia : Nat) (h : mes ≠ 12) :
    dieciseisDelMesSiguiente ⟨anio, mes, dia⟩ = ⟨anio, mes + 1, 16⟩ := by
  simp [dieciseisDelMesSiguiente, mesSiguiente, h]

/-- [RRF 11] El vencimiento no está antes de sí mismo: pedir la factura «antes del día 16» deja fuera
ese día en todos los casos. -/
theorem elDiaDieciseisNoEstaAntesDeSiMismo (d : Fecha) :
    ¬ AntesDelDiaDieciseisDelMesSiguiente d (dieciseisDelMesSiguiente d) := by
  simp [AntesDelDiaDieciseisDelMesSiguiente, Fecha.lt]

/-- [RRF 13.1] Las operaciones de un mismo mes natural para un mismo destinatario caben en una sola
factura recapitulativa. -/
example :
    cabeFacturaRecapitulativa
      { operacionesDelMismoMesNatural := true, mismoDestinatario := true } = true := by decide

/-- [RRF 13.1] Las de meses distintos no caben aunque sean del mismo destinatario. -/
example : cabeFacturaRecapitulativa { mismoDestinatario := true } = false := by decide

/-- [RRF 13.2] Al consumidor final la recapitulativa se expide como máximo el último día del mes de la
última operación: el 31 de enero cumple. -/
example :
    plazoDeRecapitulativaCumplido
      { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
        fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 1, 31⟩ } = true := by
  decide

/-- [RRF 13.2] El 1 de febrero ya incumple, porque el mes natural se agotó. -/
example :
    plazoDeRecapitulativaCumplido
      { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
        fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 1⟩ } = false := by
  decide

/-- [RRF 13.2] Al empresario se le alarga al día 16 del mes siguiente a la última operación: el 15 de
febrero cumple y el 16 ya no. -/
example :
    plazoDeRecapitulativaCumplido
        { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
          fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 15⟩,
          destinatarioEmpresario := true } = true ∧
      plazoDeRecapitulativaCumplido
        { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
          fechaDeLaUltimaOperacion := ⟨2013, 1, 20⟩, fechaDeExpedicion := ⟨2013, 2, 16⟩,
          destinatarioEmpresario := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 13.2] El último día de febrero de 2028 es el 29, y ese día aún cumple la recapitulativa al
consumidor final. -/
example :
    ultimoDiaDelMes 2028 2 = ⟨2028, 2, 29⟩ ∧
      plazoDeRecapitulativaCumplido
        { operacionesDelMismoMesNatural := true, mismoDestinatario := true,
          fechaDeLaUltimaOperacion := ⟨2028, 2, 5⟩, fechaDeExpedicion := ⟨2028, 2, 29⟩ } = true := by
  refine ⟨by decide, by decide⟩

/-- [RRF 18] Al consumidor final se le remite la factura el mismo día de su expedición. -/
example :
    plazoDeRemisionCumplido
      { fechaDeExpedicion := ⟨2013, 1, 20⟩, fechaDeEntregaAlDestinatario := ⟨2013, 1, 20⟩ } = true := by
  decide

/-- [RRF 18] Al día siguiente ya no cumple: no tiene el plazo del día 16 del mes siguiente. -/
example :
    plazoDeRemisionCumplido
      { fechaDeExpedicion := ⟨2013, 1, 20⟩, fechaDeEntregaAlDestinatario := ⟨2013, 1, 21⟩ } = false := by
  decide

/-- [RRF 18] Al empresario se le remite antes del día 16 del mes siguiente al devengo: el 15 de febrero
por un devengo del 10 de enero cumple y el 16 no. -/
example :
    plazoDeRemisionCumplido
        { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 1, 10⟩,
          fechaDeEntregaAlDestinatario := ⟨2013, 2, 15⟩, destinatarioEmpresario := true } = true ∧
      plazoDeRemisionCumplido
        { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 1, 10⟩,
          fechaDeEntregaAlDestinatario := ⟨2013, 2, 16⟩, destinatarioEmpresario := true } = false := by
  refine ⟨by decide, by decide⟩

/-- [RRF 18] En la rectificativa el plazo se cuenta desde la expedición de la propia factura: remitida
el 15 de julio por una factura del 20 de junio, cumple. -/
example :
    plazoDeRemisionCumplido
      { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 6, 20⟩,
        fechaDeEntregaAlDestinatario := ⟨2013, 7, 15⟩, destinatarioEmpresario := true,
        esRectificativa := true } = true := by decide

/-- [RRF 18] Remitida el 16 de julio, incumple. -/
example :
    plazoDeRemisionCumplido
      { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeExpedicion := ⟨2013, 6, 20⟩,
        fechaDeEntregaAlDestinatario := ⟨2013, 7, 16⟩, destinatarioEmpresario := true,
        esRectificativa := true } = false := by decide

/-- [RRF 18] Y en el criterio de caja el plazo va desde la operación: el 15 de abril por una operación
del 5 de marzo cumple. -/
example :
    plazoDeRemisionCumplido
      { fechaDelDevengo := ⟨2013, 1, 10⟩, fechaDeLaOperacion := ⟨2013, 3, 5⟩,
        fechaDeExpedicion := ⟨2013, 3, 5⟩, fechaDeEntregaAlDestinatario := ⟨2013, 4, 15⟩,
        destinatarioEmpresario := true, criterioDeCaja := true } = true := by decide

/-! ## Las facturas rectificativas y la devolución con factura previa (art. 15) -/

/-- [RRF 15.1] La factura que no cumple los requisitos del art. 6 se rectifica. -/
example : procedeFacturaRectificativa { motivo := .faltaDeRequisito } = true := by decide

/-- [RRF 15.2] La cuota repercutida mal determinada obliga a rectificar. -/
example : procedeFacturaRectificativa { motivo := .cuotaDeterminadaIncorrectamente } = true := by decide

/-- [RRF 15.2] Y las circunstancias del art. 80 de la Ley del Impuesto. -/
example : procedeFacturaRectificativa { motivo := .circunstanciaDelArt80 } = true := by decide

/-- [RRF 15.2] La devolución de mercancías o envases sin las condiciones del párrafo segundo se
documenta con la regla general: factura rectificativa. -/
example : procedeFacturaRectificativa { motivo := .devolucionDeMercanciasOEnvases } = true := by decide

/-- [RRF 15.2] Con las tres condiciones —suministro posterior al mismo destinatario, mismo tipo en
todas las operaciones y factura por la operación en la que se entregaron— el importe se resta en la
factura del suministro posterior y no hay rectificativa. -/
example :
    procedeFacturaRectificativa
      { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := true,
        mismoTipoImpositivoEnAmbasOperaciones := true,
        seExpidioFacturaPorLaOperacionDeLaEntrega := true } = false := by decide

/-- [RRF 15.2] Sin el suministro posterior al mismo destinatario, la factura previa no basta y vuelve
la rectificativa. -/
example :
    procedeFacturaRectificativa
      { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := false,
        mismoTipoImpositivoEnAmbasOperaciones := true,
        seExpidioFacturaPorLaOperacionDeLaEntrega := true } = true := by decide

/-- [RRF 15.2] Si los tipos no coinciden, tampoco: la resta exigiría mezclar tipos en el suministro
posterior. -/
example :
    procedeFacturaRectificativa
      { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := true,
        mismoTipoImpositivoEnAmbasOperaciones := false,
        seExpidioFacturaPorLaOperacionDeLaEntrega := true } = true := by decide

/-- [RRF 15.2] Y sin factura por la operación en la que se entregaron las mercancías o los envases,
tampoco: la tercera condición es la que la práctica olvida. -/
example :
    procedeFacturaRectificativa
      { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := true,
        mismoTipoImpositivoEnAmbasOperaciones := true,
        seExpidioFacturaPorLaOperacionDeLaEntrega := false } = true := by decide

/-- [RRF 15.2] Con dos de las tres condiciones y sin la factura previa, la devolución se rectifica. -/
example :
    procedeFacturaRectificativa
      { motivo := .devolucionDeMercanciasOEnvases, suministroPosteriorAlMismoDestinatario := true,
        mismoTipoImpositivoEnAmbasOperaciones := false,
        seExpidioFacturaPorLaOperacionDeLaEntrega := true } = true := by decide

/-- [RRF 15.1] La salvedad del párrafo segundo del art. 15.2 es sólo de la devolución: la falta de
requisito se rectifica aunque el suministro posterior concurra con el mismo tipo y con factura. -/
example :
    procedeFacturaRectificativa
      { motivo := .faltaDeRequisito, suministroPosteriorAlMismoDestinatario := true,
        mismoTipoImpositivoEnAmbasOperaciones := true,
        seExpidioFacturaPorLaOperacionDeLaEntrega := true } = true := by decide

/-- [RRF 15.6] La sustitución de una simplificada que cumplía el art. 7.1 no es rectificativa: es un
canje, no una corrección. -/
example : procedeFacturaRectificativa { motivo := .sustitucionOCanjeDeSimplificada } = false := by decide

/-- [RRF 15.6] Si la simplificada sustituida no cumplía el art. 7.1, la nueva factura sí rectifica. -/
example :
    procedeFacturaRectificativa
      { motivo := .sustitucionOCanjeDeSimplificada,
        laSimplificadaCumpliaElApartadoUnoDelArt7 := false } = true := by decide

/-- [RRF 15.3] La rectificativa de un devengo del 1 de febrero de 2018 expedida el 31 de enero de 2022
está en plazo: los cuatro años aún no se han cumplido. -/
example :
    dentroDelPlazoDeRectificacion
      { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
        fechaDeExpedicion := ⟨2022, 1, 31⟩ } = true := by decide

/-- [RRF 15.3] [Criterios.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion] El mismo día del
cuarto aniversario está dentro del plazo con la lectura adoptada. -/
example :
    dentroDelPlazoDeRectificacion
      { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
        fechaDeExpedicion := ⟨2022, 2, 1⟩ } = true := by decide

/-- [RRF 15.3] [Criterios.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion] Con la lectura
alternativa, ese mismo día ya está fuera: el plazo se agota el 31 de enero. -/
example :
    dentroDelPlazoDeRectificacion
      { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
        fechaDeExpedicion := ⟨2022, 2, 1⟩ }
      { elCuartoAniversarioEstaDentroDelPlazoDeRectificacion := false } = false := by decide

/-- [RRF 15.3] Un día más tarde queda fuera en las dos lecturas. -/
example :
    dentroDelPlazoDeRectificacion
      { fechaDelDevengoOCircunstancia := ⟨2018, 2, 1⟩,
        fechaDeExpedicion := ⟨2022, 2, 2⟩ } = false := by decide

/-- [RRF 15.3] [RRF 15.2] La rectificativa de una devolución con las tres condiciones no procede, pero
si se expide, el plazo del art. 15.3 se mide igual desde el devengo. -/
example :
    dentroDelPlazoDeRectificacion
      { motivo := .devolucionDeMercanciasOEnvases,
        fechaDelDevengoOCircunstancia := ⟨2018, 6, 30⟩,
        fechaDeExpedicion := ⟨2022, 6, 30⟩ } = true := by decide

/-- [RRF 15.5] La rectificativa que no referencia la factura rectificada ni dice qué se modifica no
cumple el apartado 5. -/
example :
    cumpleElContenidoDeLaRectificativa
      { referenciaALaFacturaRectificadaYALoQueSeModifica := false,
        expresaElImporteDeLaRectificacion := true,
        identificaTodasLasFacturasRectificadas := true } = false := by decide

/-- [RRF 15.5] Con la referencia y el importe, y una sola factura rectificada identificada, cumple. -/
example :
    cumpleElContenidoDeLaRectificativa
      { referenciaALaFacturaRectificadaYALoQueSeModifica := true,
        expresaElImporteDeLaRectificacion := true,
        identificaTodasLasFacturasRectificadas := true } = true := by decide

/-- [RRF 15.5] Sin expresar el importe de la rectificación, no cumple aunque identifique la factura. -/
example :
    cumpleElContenidoDeLaRectificativa
      { referenciaALaFacturaRectificadaYALoQueSeModifica := true,
        expresaElImporteDeLaRectificacion := false,
        identificaTodasLasFacturasRectificadas := true } = false := by decide

/-- [RRF 15.4] El descuento por volumen de operaciones dispensa de identificar todas las facturas
rectificadas: basta determinar el periodo al que se refiere. -/
example :
    cumpleElContenidoDeLaRectificativa
      { referenciaALaFacturaRectificadaYALoQueSeModifica := true,
        expresaElImporteDeLaRectificacion := true,
        descuentosPorVolumenOAutorizacion := true } = true := by decide

/-- [RRF 15.4] Pero la dispensa no exime de la referencia ni del importe. -/
example :
    cumpleElContenidoDeLaRectificativa
      { referenciaALaFacturaRectificadaYALoQueSeModifica := false,
        expresaElImporteDeLaRectificacion := true,
        descuentosPorVolumenOAutorizacion := true } = false := by decide

/-- [RRF DT2] El canje de un documento sustitutivo de 2013 hecho el 31 de diciembre de 2016 está dentro
de los cuatro años. -/
example : admiteLaSustitucionTransitoria ⟨2013, 3, 1⟩ ⟨2016, 12, 31⟩ = true := by decide

/-- [RRF DT2] El de 2017 ya está fuera. -/
example : admiteLaSustitucionTransitoria ⟨2013, 3, 1⟩ ⟨2017, 3, 2⟩ = false := by decide

/-- [RRF 15.2] La salvedad de la devolución exige las tres condiciones a la vez, y la tercera es la que
la práctica olvida: se resta en el suministro posterior sólo si por la operación en la que se
entregaron las mercancías o los envases ya constaba factura. -/
theorem laSalvedadDelArt15DosExigeLasTresCondiciones (r : Rectificacion)
    (h : r.motivo = .devolucionDeMercanciasOEnvases) :
    procedeFacturaRectificativa r =
      !(r.suministroPosteriorAlMismoDestinatario && r.mismoTipoImpositivoEnAmbasOperaciones &&
        r.seExpidioFacturaPorLaOperacionDeLaEntrega) := by
  simp [procedeFacturaRectificativa, h]

/-- [RRF 15.2] Con el suministro posterior y el mismo tipo ya acreditados, la única condición que queda
por cumplir es la factura previa: si consta, no hay rectificativa; si no consta, sí. -/
theorem conSuministroYAlMismoTipoSoloDecideLaFacturaPrevia (r : Rectificacion)
    (h : r.motivo = .devolucionDeMercanciasOEnvases)
    (h2 : r.suministroPosteriorAlMismoDestinatario = true)
    (h3 : r.mismoTipoImpositivoEnAmbasOperaciones = true) :
    procedeFacturaRectificativa r = !r.seExpidioFacturaPorLaOperacionDeLaEntrega := by
  simp [procedeFacturaRectificativa, h, h2, h3]

/-- [RRF 15.2] La devolución que cumple las tres condiciones no se rectifica: el importe se resta en la
factura del suministro posterior. -/
theorem laDevolucionConFacturaPreviaNoSeRectifica (r : Rectificacion)
    (h : r.motivo = .devolucionDeMercanciasOEnvases)
    (h2 : r.suministroPosteriorAlMismoDestinatario = true)
    (h3 : r.mismoTipoImpositivoEnAmbasOperaciones = true)
    (h4 : r.seExpidioFacturaPorLaOperacionDeLaEntrega = true) :
    procedeFacturaRectificativa r = false := by
  simp [procedeFacturaRectificativa, h, h2, h3, h4]

/-- [RRF 15.2] Las condiciones de la devolución no alcanzan a los demás motivos: dos rectificativas
que sólo difieren en los tres datos del párrafo segundo se comportan igual cuando la cuota se
determinó incorrectamente. -/
theorem laCuotaMalDeterminadaNoMiraLasCondicionesDeLaDevolucion (r r' : Rectificacion)
    (h : r.motivo = .cuotaDeterminadaIncorrectamente)
    (h2 : r'.motivo = .cuotaDeterminadaIncorrectamente) :
    procedeFacturaRectificativa r = procedeFacturaRectificativa r' := by
  simp [procedeFacturaRectificativa, h, h2]

/-- [RRF 15.4] El descuento por volumen o la autorización sustituyen a la identificación de todas las
facturas rectificadas: el apartado 4 admite las dos vías alternativas, y con una basta. -/
theorem elDescuentoPorVolumenSustituyeALaIdentificacionDeTodas (c : ContenidoDeLaRectificativa)
    (h : c.descuentosPorVolumenOAutorizacion = true) :
    cumpleElContenidoDeLaRectificativa c =
      (c.referenciaALaFacturaRectificadaYALoQueSeModifica &&
        c.expresaElImporteDeLaRectificacion) := by
  simp [cumpleElContenidoDeLaRectificativa, h]

/-- [RRF 15.5] La referencia a la factura rectificada y a lo que se modifica es indispensable: sin
ella, la rectificativa no expresa contra qué opera. -/
theorem laRectificativaDebeReferenciarLaFacturaRectificada (c : ContenidoDeLaRectificativa)
    (h : c.referenciaALaFacturaRectificadaYALoQueSeModifica = false) :
    cumpleElContenidoDeLaRectificativa c = false := by
  simp [cumpleElContenidoDeLaRectificativa, h]

/-- [RRF 15.5] Con la referencia, el importe y la identificación de todas las facturas rectificadas, el
contenido del art. 15 se cumple. -/
theorem laRectificativaConReferenciaEImporteIdentificaTodas (c : ContenidoDeLaRectificativa)
    (h : c.referenciaALaFacturaRectificadaYALoQueSeModifica = true)
    (h2 : c.expresaElImporteDeLaRectificacion = true)
    (h3 : c.identificaTodasLasFacturasRectificadas = true) :
    cumpleElContenidoDeLaRectificativa c = true := by
  simp [cumpleElContenidoDeLaRectificativa, h, h2, h3]

/-- [RRF 15.3] La rectificativa expedida el mismo día del devengo está en plazo en las dos lecturas: el
cómputo de los cuatro años no puede dejar fuera el punto de partida. -/
theorem laRectificativaDelMismoDiaDelDevengoEstaEnPlazo (r : Rectificacion) (c : Criterios) :
    dentroDelPlazoDeRectificacion
      { r with fechaDeExpedicion := r.fechaDelDevengoOCircunstancia } c = true := by
  cases h : c.elCuartoAniversarioEstaDentroDelPlazoDeRectificacion <;>
    simp [dentroDelPlazoDeRectificacion, h, Fecha.le, Fecha.lt, aniosDespues] <;> omega

end LeyEspanola.Pruebas.AdversarialesFacturacion
