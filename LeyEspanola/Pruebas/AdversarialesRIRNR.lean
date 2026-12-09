import LeyEspanola.IRNR.ReglamentoIRNR

/-!
# Pruebas adversariales del Reglamento del IRNR (RD 1776/2004)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/IRNR/ReglamentoIRNR.lean`. Los casos se escriben contra el texto consolidado del Real
Decreto 1776/2004 (`BOE-A-2004-14532`) y, cuando el Reglamento se remite a ella, contra el del texto
refundido de la Ley del Impuesto sobre la Renta de no Residentes (`BOE-A-2004-4527`), no contra los
`example` del módulo probado: se busca la frontera exacta —el céntimo y el día que quedan justo
dentro y justo fuera—, el defecto que produciría una lectura errónea del precepto y la propiedad que
debe valer para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`, `eurosC e c` = `e * 100 + c`) y los
tipos en puntos básicos (`1 % = 100`), como en `LeyEspanola.IRNR.Tipos`. El espacio de nombres del
Reglamento se abre entero; del de la Ley se abren sólo los nombres que se usan, para no confundir los
dos `Criterios` ni las definiciones homónimas de los dos módulos.

Criterio de las fronteras: el texto dice «3 por ciento» —truncado al céntimo, como todo pago a
cuenta—, «un mes» y «tres meses» de fecha a fecha, «como mínimo el 75 por ciento» —límite incluido—,
«inferior al 90 por ciento» y «asimismo inferior» —límites excluidos— y «el importe que resulte
menor». Cada caso lleva en su comentario la lectura que aplica y la cita `[RIRNR …]`.

Cobertura: 208 comprobaciones `example … := by decide` —145 con el `decide` en la misma línea que el
enunciado y 63 cerradas con `decide` en la línea siguiente— y 43 teoremas, en once bloques:

1. La retención del 3 por ciento sobre la contraprestación acordada ([RIRNR 14.1]), con el truncamiento
   al céntimo —33 céntimos de contraprestación no retienen y 34 retienen uno— y el presupuesto
   subjetivo y territorial del precepto.
2. Las dos excepciones del apartado 2: la certificación de sujeción al IRPF o al Impuesto sobre
   Sociedades y la aportación a la constitución o aumento de capital de una sociedad residente
   ([RIRNR 14.2]).
3. Los dos plazos del art. 14: el mes del adquirente y los tres meses del contribuyente contados desde
   el término de ese mes, con los días 39, 40, 120, 121 y 130 de una transmisión del día 10, y el día
   20 como caso de declaración fuera de plazo ([RIRNR 14.3], [RIRNR 14.4]).
4. La afección del inmueble por el importe menor entre la retención y el impuesto correspondiente
   ([RIRNR 14.5]).
5. La declaración del contribuyente sin establecimiento permanente: rentas con retención, el reembolso
   de fondos de inversión cuya retención no cubrió la cuota, las rentas exceptuadas del art. 10.3 y el
   juego del certificado de residencia del convenio ([RIRNR 7.1 a 7.4]).
6. La obligación de retener y las diez clases de renta del art. 10.3, el ingreso a cuenta de las rentas
   en especie y las bases de los premios y de las instituciones de inversión colectiva
   ([RIRNR 9.1], [RIRNR 9.2], [RIRNR 10], [RIRNR 13.2], [RIRNR 13.3]).
7. Los sujetos obligados a retener y quién retiene en los premios ([RIRNR 11]).
8. Los plazos del retenedor: el trimestral, el mensual, el anual y el ampliado del soporte legible por
   ordenador ([RIRNR 15]).
9. La devolución del exceso ([RIRNR 16.1]).
10. El documento acreditativo del desplazamiento al extranjero ([RIRNR 17.2 a 17.6]).
11. La opción de tributar con las normas del IRPF: el 75 por ciento del trabajo y de las actividades
    económicas, el 90 por ciento del mínimo y el mínimo de la letra b), la unidad familiar, el período
    impositivo, el tipo medio, los plazos del procedimiento y el silencio ([RIRNR 21 a 24]).

Lecturas que las pruebas hacen visibles y que no se corrigen aquí, porque exigirían editar el módulo
probado:

* El art. 14.4 cuenta los tres meses «a partir del término del plazo establecido para el ingreso de la
  retención», y el módulo lo lee como que la declaración del contribuyente **empieza** el día en que
  vence el plazo del adquirente: declarar el día 20 de una transmisión del día 10 queda fuera de
  plazo aunque el adquirente ya hubiera ingresado. Estas pruebas fijan esa lectura en los dos extremos
  de la ventana (día 40 y día 130 de una transmisión del día 10).
* `cumpleElRequisitoDeResidenciaDeLosDemasMiembros` no mira la condición de paraíso fiscal del Estado
  del cónyuge, que el módulo sí exige al contribuyente en `cumpleElRequisitoDeResidencia`. El caso
  está escrito con esa lectura a la vista.
* El art. 7 no fija plazo de declaración y el módulo no lo inventa: los casos del bloque 5 deciden
  sólo *si* hay que declarar, nunca *cuándo*.
-/

namespace LeyEspanola.Pruebas.AdversarialesRIRNR

open LeyEspanola
open LeyEspanola.IRNR
open LeyEspanola.IRNR.ReglamentoIRNR
open LeyEspanola.IRNR.NoResidentes (DatosOpcion46 Estado Zona ResidenteUEOEEEConIntercambio
  cumpleLaLetraADel461 cumpleLaLetraBDel461 tipoDeRetencionPorTransmisionDeInmueble
  importeAfectoAlPago)

/-! ## Datos de trabajo

Los casos se escriben sobre unos pocos constructores mínimos: una venta de inmueble del art. 14.1 y
dos contribuyentes del art. 21, uno residente en Francia y otro en Noruega. Así cada `example` cambia
un solo dato respecto del caso base y la frontera que se prueba es legible. -/

/-- Venta de un inmueble situado en España por un contribuyente que actúa sin establecimiento
permanente, sin certificación de sujeción y sin aportación a sociedad residente: el supuesto ordinario
del art. 14.1. -/
def ventaDe (contraprestacion : Centimos) : TransmisionDeInmueble where
  contraprestacionAcordada := contraprestacion

/-- La misma venta con la contraprestación satisfecha en especie, que convierte la retención en
ingreso a cuenta ([RIRNR 14.1], [RIRNR 9.2]). -/
def ventaEnEspecieDe (contraprestacion : Centimos) : TransmisionDeInmueble where
  contraprestacionAcordada := contraprestacion
  contraprestacionEnEspecie := true

/-- Residente en Francia con 100.000 euros de renta, de los que 80.000 son rendimientos del trabajo
obtenidos en España que tributaron efectivamente por este Impuesto ([RIRNR 21.1.a)]). -/
def residenteFrances : DatosOpcion46 where
  estado := { zona := .unionEuropea }
  domicilioAcreditado := true
  rentaTotalMundial := euros 100000
  rentaDelTrabajoYActividadesEnEspana := euros 80000
  tributaronEfectivamentePorEsteImpuesto := true

/-- El mismo contribuyente residente en Noruega, Estado del Espacio Económico Europeo con efectivo
intercambio de información ([RIRNR 21.1] frente a [TRLIRNR 46.9]). -/
def residenteNoruego : DatosOpcion46 :=
  { residenteFrances with
    estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } }

/-- Residente en Francia que no alcanza el 75 por ciento del trabajo, pero cuyas rentas española y
exterior quedan por debajo del mínimo personal y familiar ([RIRNR 21.1.b)]). -/
def residenteFrancesConRentasBajas : DatosOpcion46 where
  estado := { zona := .unionEuropea }
  domicilioAcreditado := true
  rentaTotalMundial := euros 13000
  rentaEnEspana := euros 1000
  rentaFueraDeEspana := euros 4000
  minimoPersonalYFamiliar := euros 12000
  tributaronEfectivamentePorEsteImpuesto := true

/-- Matrimonio residente en Francia cuyas rentas, sumadas, cumplen el 75 por ciento del art. 21.1.a),
con la solicitud formulada por los dos ([RIRNR 21.3]). -/
def unidadFamiliarEnFrancia : DatosDeUnidadFamiliar where
  rentasDeLaFamilia := residenteFrances
  estadoDelConyugeYDemasMiembros := { zona := .unionEuropea }
  solicitudFormuladaPorTodosLosMiembros := true
  acreditado := true

/-! ## Bloque 1: el 3 por ciento sobre la contraprestación acordada ([RIRNR 14.1]) -/

/-- [RIRNR 14.1] Una venta de 300.000 euros deja 9.000 euros de pago a cuenta: el 3 por ciento. -/
example : retencionDelAdquirente (ventaDe (euros 300000)) = euros 9000 := by decide

/-- [RIRNR 14.1] El tipo es el 3 por ciento y no el 19 ni el 24 del art. 25.1 de la Ley: 100.000 euros
de contraprestación retienen 3.000 y no 19.000 ni 24.000. -/
example : retencionDelAdquirente (ventaDe (euros 100000)) = euros 3000 := by decide

/-- [RIRNR 14.1] La retención es proporcional: 10.000 euros de contraprestación retienen 300. -/
example : retencionDelAdquirente (ventaDe (euros 10000)) = euros 300 := by decide

/-- [RIRNR 14.1] Cien euros retienen tres. -/
example : retencionDelAdquirente (ventaDe (euros 100)) = euros 3 := by decide

/-- [RIRNR 14.1] Un euro retiene tres céntimos. -/
example : retencionDelAdquirente (ventaDe (euros 1)) = 3 := by decide

/-- [RIRNR 14.1] El pago a cuenta se trunca al céntimo: 33 céntimos de contraprestación dejan la
retención en cero, porque 33 · 300 = 9.900 no llega a 10.000. -/
example : retencionDelAdquirente (ventaDe 33) = 0 := by decide

/-- [RIRNR 14.1] Un céntimo más de contraprestación ya retiene uno: 34 · 300 = 10.200. -/
example : retencionDelAdquirente (ventaDe 34) = 1 := by decide

/-- [RIRNR 14.1] Una contraprestación de un solo céntimo no retiene nada. -/
example : retencionDelAdquirente (ventaDe 1) = 0 := by decide

/-- [RIRNR 14.1] Sin contraprestación no hay retención: el 3 por ciento de cero es cero. -/
example : retencionDelAdquirente (ventaDe 0) = 0 := by decide

/-- [RIRNR 14.1] Una venta de 123.456 euros retiene 3.703 euros con 68 céntimos, sin redondeo a la
unidad. -/
example : retencionDelAdquirente (ventaDe (euros 123456)) = eurosC 3703 68 := by decide

/-- [RIRNR 14.1] Media hipoteca de por medio: 500.000 euros retienen 15.000. -/
example : retencionDelAdquirente (ventaDe (euros 500000)) = euros 15000 := by decide

/-- [RIRNR 14.1] Un inmueble de 33.333 euros retiene 999 euros con 99 céntimos. -/
example : retencionDelAdquirente (ventaDe (euros 33333)) = eurosC 999 99 := by decide

/-- [RIRNR 14.1] El supuesto ordinario está obligado a retener. -/
example : obligadoARetenerElAdquirente (ventaDe (euros 300000)) = true := by decide

/-- [RIRNR 14.1] Sin contraprestación sigue habiendo obligación de retener: la obligación no depende
del importe, sino de los presupuestos subjetivos y territoriales. -/
example : obligadoARetenerElAdquirente (ventaDe 0) = true := by decide

/-- [RIRNR 14.1] Un inmueble fuera de España no se retiene, aunque la venta sea enorme. -/
example :
    retencionDelAdquirente { ventaDe (euros 900000) with situadoEnTerritorioEspanol := false } =
      0 := by
  decide

/-- [RIRNR 14.1] El transmitente con establecimiento permanente no soporta el pago a cuenta del
adquirente: su renta se determina por los arts. 18 y 19 de la Ley. -/
example :
    retencionDelAdquirente
      { ventaDe (euros 900000) with transmitenteSinEstablecimientoPermanente := false } = 0 := by
  decide

/-- [RIRNR 14.1] El presupuesto del art. 14.1 exige las dos cosas a la vez: inmueble en España y
transmitente sin establecimiento permanente. -/
example :
    obligadoARetenerElAdquirente
      { ventaDe (euros 300000) with
        situadoEnTerritorioEspanol := false,
        transmitenteSinEstablecimientoPermanente := false } = false := by
  decide

/-- [RIRNR 14.1] [RIRNR 9.2] En especie, el adquirente ingresa los mismos 9.000 euros. -/
example : ingresoACuentaDelAdquirente (ventaEnEspecieDe (euros 300000)) = euros 9000 := by decide

/-- [RIRNR 14.1] Si la contraprestación se paga en dinero no hay ingreso a cuenta que hacer. -/
example : ingresoACuentaDelAdquirente (ventaDe (euros 300000)) = 0 := by decide

/-- [RIRNR 14.1] [RIRNR 14.2] En especie con certificación de sujeción tampoco hay ingreso a cuenta. -/
example :
    ingresoACuentaDelAdquirente
      { ventaEnEspecieDe (euros 300000) with certificacionDeSujecionAlIRPFOAlIS := true } = 0 := by
  decide

/-- [RIRNR 14.1] En especie por un inmueble fuera de España: ni retención ni ingreso a cuenta. -/
example :
    ingresoACuentaDelAdquirente
      { ventaEnEspecieDe (euros 300000) with situadoEnTerritorioEspanol := false } = 0 := by
  decide

/-- [RIRNR 14.1] El 3 por ciento no cambia de importe según la forma del pago: en especie sigue
siendo 9.000 euros y no, por ejemplo, el 19 por ciento de la base. -/
example : ingresoACuentaDelAdquirente (ventaEnEspecieDe (euros 100000)) = euros 3000 := by decide

/-- La retención del art. 14 no decrece al crecer la contraprestación: el 3 por ciento es monótono y
el truncamiento al céntimo no rompe el orden ([RIRNR 14.1]). -/
theorem la_retencion_no_decrece_al_crecer_la_contraprestacion (a b : Centimos) (h : a ≤ b) :
    retencionDelAdquirente (ventaDe a) ≤ retencionDelAdquirente (ventaDe b) := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente exentaDeRetencionLaTransmision ventaDe
    aplicarPuntosBasicos tipoDeRetencionPorTransmisionDeInmueble
  simp only [Bool.and_true, Bool.true_and]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 300 h)

/-- Con establecimiento permanente no se practica el pago a cuenta del art. 14, sea cual sea la
contraprestación: el precepto habla de contribuyentes «que actúen sin establecimiento permanente»
([RIRNR 14.1]). -/
theorem con_establecimiento_permanente_no_se_retiene (t : TransmisionDeInmueble)
    (h : t.transmitenteSinEstablecimientoPermanente = false) : retencionDelAdquirente t = 0 := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente
  simp [h]

/-- Un inmueble situado fuera de territorio español no genera retención: el precepto se refiere a
«bienes inmuebles situados en territorio español» ([RIRNR 14.1]). -/
theorem fuera_de_espana_no_hay_retencion (t : TransmisionDeInmueble)
    (h : t.situadoEnTerritorioEspanol = false) : retencionDelAdquirente t = 0 := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente
  simp [h]

/-- Cualquiera de las dos excepciones del apartado 2 deja la retención a cero, aunque la venta valga
millones ([RIRNR 14.2]). -/
theorem con_excepcion_del_apartado_2_no_se_retiene (t : TransmisionDeInmueble)
    (h : exentaDeRetencionLaTransmision t = true) : retencionDelAdquirente t = 0 := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente
  rw [h]
  simp

/-- En especie, el ingreso a cuenta es exactamente la misma cantidad que la retención: cambia la forma
de satisfacerlo, no su importe ([RIRNR 14.1], [RIRNR 9.2]). -/
theorem en_especie_el_ingreso_a_cuenta_iguala_la_retencion (t : TransmisionDeInmueble) :
    ingresoACuentaDelAdquirente { t with contraprestacionEnEspecie := true } =
      retencionDelAdquirente t := by
  unfold ingresoACuentaDelAdquirente retencionDelAdquirente obligadoARetenerElAdquirente
    exentaDeRetencionLaTransmision
  simp

/-- El ingreso a cuenta nunca supera la retención que lo justifica: o coincide con ella o es cero
([RIRNR 14.1], [RIRNR 9.2]). -/
theorem el_ingreso_a_cuenta_no_excede_la_retencion (t : TransmisionDeInmueble) :
    ingresoACuentaDelAdquirente t ≤ retencionDelAdquirente t := by
  unfold ingresoACuentaDelAdquirente
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-! ## Bloque 2: las dos excepciones del apartado 2 ([RIRNR 14.2]) -/

/-- [RIRNR 14.2.a)] La certificación de sujeción al IRPF o al Impuesto sobre Sociedades excluye la
retención, aunque el inmueble valga 900.000 euros. -/
example :
    retencionDelAdquirente
      { ventaDe (euros 900000) with certificacionDeSujecionAlIRPFOAlIS := true } = 0 := by decide

/-- [RIRNR 14.2.b)] La aportación a la constitución o al aumento de capital de una sociedad residente
tampoco se retiene. -/
example :
    retencionDelAdquirente
      { ventaDe (euros 900000) with
        aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente := true } = 0 := by
  decide

/-- [RIRNR 14.2] Las dos excepciones concurren sin sumarse: la retención sigue siendo cero. -/
example :
    retencionDelAdquirente
      { ventaDe (euros 300000) with
        certificacionDeSujecionAlIRPFOAlIS := true,
        aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente := true } = 0 := by
  decide

/-- [RIRNR 14.2] Con las dos excepciones a `false` no hay excepción y la retención vuelve. -/
example : exentaDeRetencionLaTransmision (ventaDe (euros 300000)) = false := by decide

/-- [RIRNR 14.2.a)] Basta la certificación. -/
example :
    exentaDeRetencionLaTransmision
      { ventaDe (euros 300000) with certificacionDeSujecionAlIRPFOAlIS := true } = true := by
  decide

/-- [RIRNR 14.2.b)] Basta la aportación. -/
example :
    exentaDeRetencionLaTransmision
      { ventaDe (euros 300000) with
        aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente := true } = true := by
  decide

/-- [RIRNR 14.2] La excepción es de la retención y no del inmueble: quitar la certificación devuelve
la retención del 3 por ciento sobre la misma venta. -/
example :
    retencionDelAdquirente
      { ventaDe (euros 300000) with
        certificacionDeSujecionAlIRPFOAlIS := false,
        aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente := false } = euros 9000 := by
  decide

/-- [RIRNR 14.2] Sin certificación, el ingreso a cuenta en especie vuelve a ser el 3 por ciento. -/
example :
    ingresoACuentaDelAdquirente
      { ventaEnEspecieDe (euros 300000) with certificacionDeSujecionAlIRPFOAlIS := false } =
      euros 9000 := by
  decide

/-! ## Bloque 3: el mes del adquirente y los tres meses del contribuyente ([RIRNR 14.3], [RIRNR 14.4]) -/

/-- [RIRNR 14.3] Transmitido el día 0, el mes del adquirente vence el día 30. -/
example : vencimientoDelIngresoDeLaRetencion 0 = 30 := by decide

/-- [RIRNR 14.3] Transmitido el día 10, el mes del adquirente vence el día 40. -/
example : vencimientoDelIngresoDeLaRetencion 10 = 40 := by decide

/-- [RIRNR 14.3] El mes no depende del año ni del mes civil: 365 más 30 son 395. -/
example : vencimientoDelIngresoDeLaRetencion 365 = 395 := by decide

/-- [RIRNR 14.3] El adquirente que ingresa el mismo día de la transmisión está en plazo. -/
example : dentroDelPlazoDeIngresoDeLaRetencion 10 10 := by decide

/-- [RIRNR 14.3] El día 40, término del plazo, todavía está en plazo. -/
example : dentroDelPlazoDeIngresoDeLaRetencion 10 40 := by decide

/-- [RIRNR 14.3] El día 41 ya es tarde: el mes del adquirente se agotó. -/
example : ¬ dentroDelPlazoDeIngresoDeLaRetencion 10 41 := by decide

/-- [RIRNR 14.3] Ingresar antes de transmitir no es ingresar en plazo: la ventana empieza el día de la
transmisión. -/
example : ¬ dentroDelPlazoDeIngresoDeLaRetencion 10 9 := by decide

/-- [RIRNR 14.4] Transmitido el día 0, los tres meses del contribuyente vencen el día 120. -/
example : vencimientoDeLaDeclaracionDelContribuyente 0 = 120 := by decide

/-- [RIRNR 14.4] Transmitido el día 10, vencen el día 130. -/
example : vencimientoDeLaDeclaracionDelContribuyente 10 = 130 := by decide

/-- [RIRNR 14.4] Los tres meses se suman al término del plazo del adquirente: 365 más 120 son 485. -/
example : vencimientoDeLaDeclaracionDelContribuyente 365 = 485 := by decide

/-- [RIRNR 14.4] El día 130 es el último día para declarar. -/
example : dentroDelPlazoDeDeclaracionDelContribuyente 10 130 := by decide

/-- [RIRNR 14.4] El día 131 ya es tarde. -/
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 10 131 := by decide

/-- [RIRNR 14.4] El día 40, término del plazo del adquirente, abre el plazo del contribuyente. -/
example : dentroDelPlazoDeDeclaracionDelContribuyente 10 40 := by decide

/-- [RIRNR 14.4] El día 39 —anterior al término del plazo del adquirente— queda fuera aunque falten
noventa días para el vencimiento: los tres meses se cuentan «a partir del término del plazo
establecido para el ingreso de la retención». -/
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 10 39 := by decide

/-- [RIRNR 14.4] Declarar el día 20 de una transmisión del día 10 queda fuera de plazo aunque el
adquirente ya hubiera ingresado la retención: el módulo cuenta desde el vencimiento del plazo y no
desde el ingreso efectivo. -/
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 10 20 := by decide

/-- [RIRNR 14.4] El día 100 sigue dentro de la ventana [40, 130]. -/
example : dentroDelPlazoDeDeclaracionDelContribuyente 10 100 := by decide

/-- [RIRNR 14.4] El mismo día de la transmisión no se declara: el plazo del adquirente aún no ha
vencido. -/
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 0 0 := by decide

/-- [RIRNR 14.4] Transmitido el día 0, el día 29 queda fuera. -/
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 0 29 := by decide

/-- [RIRNR 14.4] Transmitido el día 0, el día 30 ya está dentro. -/
example : dentroDelPlazoDeDeclaracionDelContribuyente 0 30 := by decide

/-- [RIRNR 14.4] Transmitido el día 0, el día 120 es el último. -/
example : dentroDelPlazoDeDeclaracionDelContribuyente 0 120 := by decide

/-- [RIRNR 14.4] Transmitido el día 0, el día 121 es tarde. -/
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 0 121 := by decide

/-- [RIRNR 14.3] Transmitido el día 0, el día 31 del adquirente es tarde. -/
example : ¬ dentroDelPlazoDeIngresoDeLaRetencion 0 31 := by decide

/-- El mes del adquirente son exactamente treinta días naturales contados desde la transmisión
([RIRNR 14.3]). -/
theorem el_plazo_del_adquirente_es_de_treinta_dias (fechaDeLaTransmision : Dia) :
    vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision - fechaDeLaTransmision = 30 := by
  rw [vencimientoDelIngresoDeLaRetencion_forma]
  exact Nat.add_sub_cancel_left _ _

/-- Del término del plazo del adquirente al vencimiento del contribuyente hay exactamente noventa
días: el art. 14.4 añade tres meses al día 30 y no a la transmisión ([RIRNR 14.4]). -/
theorem el_plazo_del_contribuyente_es_de_noventa_dias (fechaDeLaTransmision : Dia) :
    vencimientoDeLaDeclaracionDelContribuyente fechaDeLaTransmision -
        vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision = 90 := by
  rw [vencimientoDeLaDeclaracionDelContribuyente_forma, vencimientoDelIngresoDeLaRetencion_forma]
  exact Nat.add_sub_cancel_left _ _

/-- El día en que vence el plazo del adquirente es el primero del plazo del contribuyente: los tres
meses se cuentan «a partir del término del plazo establecido para el ingreso de la retención»
([RIRNR 14.4]). -/
theorem el_vencimiento_del_adquirente_abre_el_plazo_del_contribuyente (fechaDeLaTransmision : Dia) :
    dentroDelPlazoDeDeclaracionDelContribuyente fechaDeLaTransmision
      (vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision) := by
  unfold dentroDelPlazoDeDeclaracionDelContribuyente
  refine ⟨Nat.le_refl _, ?_⟩
  rw [vencimientoDeLaDeclaracionDelContribuyente_forma, vencimientoDelIngresoDeLaRetencion_forma]
  exact Nat.le_add_right _ _

/-- El último día del plazo del contribuyente se declara en plazo: el día 120 desde la transmisión
([RIRNR 14.3], [RIRNR 14.4]). -/
theorem el_ultimo_dia_del_plazo_se_declara_en_plazo (fechaDeLaTransmision : Dia) :
    dentroDelPlazoDeDeclaracionDelContribuyente fechaDeLaTransmision
      (fechaDeLaTransmision + 120) := by
  unfold dentroDelPlazoDeDeclaracionDelContribuyente
  rw [vencimientoDeLaDeclaracionDelContribuyente_forma, vencimientoDelIngresoDeLaRetencion_forma]
  refine ⟨Nat.add_le_add_left (by decide) _, ?_⟩
  rw [Nat.add_assoc]
  exact Nat.le_refl _

/-- El día 121 desde la transmisión ya es tarde: los tres meses siguientes al vencimiento del mes del
adquirente se agotan en el día 120 ([RIRNR 14.3], [RIRNR 14.4]). -/
theorem el_dia_ciento_veintiuno_ya_es_tarde (fechaDeLaTransmision : Dia) :
    ¬ dentroDelPlazoDeDeclaracionDelContribuyente fechaDeLaTransmision
        (fechaDeLaTransmision + 121) := by
  unfold dentroDelPlazoDeDeclaracionDelContribuyente
  rw [vencimientoDeLaDeclaracionDelContribuyente_forma, vencimientoDelIngresoDeLaRetencion_forma]
  rintro ⟨_, hUltimo⟩
  rw [Nat.add_assoc] at hUltimo
  exact absurd hUltimo (Nat.not_le.mpr (Nat.add_lt_add_left (by decide) _))

/-- Quien declara antes de que venza el plazo del adquirente declara fuera de plazo, aunque el
adquirente ya hubiera ingresado: los tres meses del art. 14.4 corren «a partir del término del plazo
establecido para el ingreso de la retención» ([RIRNR 14.4]). -/
theorem declarar_antes_del_vencimiento_del_adquirente_es_fuera_de_plazo
    (fechaDeLaTransmision fechaDeLaDeclaracion : Dia)
    (h : fechaDeLaDeclaracion < vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision) :
    ¬ dentroDelPlazoDeDeclaracionDelContribuyente fechaDeLaTransmision fechaDeLaDeclaracion := by
  unfold dentroDelPlazoDeDeclaracionDelContribuyente
  rintro ⟨hPrimero, _⟩
  exact absurd hPrimero (Nat.not_le.mpr h)

/-! ## Bloque 4: la afección del inmueble ([RIRNR 14.5]) -/

/-- [RIRNR 14.5] Retención de 9.000 e impuesto de 12.000: el inmueble responde de 9.000. -/
example : importeDeLaAfeccion (euros 9000) (euros 12000) = euros 9000 := by decide

/-- [RIRNR 14.5] Retención de 9.000 e impuesto de 5.000: el inmueble responde de 5.000. -/
example : importeDeLaAfeccion (euros 9000) (euros 5000) = euros 5000 := by decide

/-- [RIRNR 14.5] Si coinciden, responde de esa cifra. -/
example : importeDeLaAfeccion (euros 9000) (euros 9000) = euros 9000 := by decide

/-- [RIRNR 14.5] Sin retención no ingresada no hay nada que afectar. -/
example : importeDeLaAfeccion 0 (euros 9000) = 0 := by decide

/-- [RIRNR 14.5] Si el impuesto correspondiente es cero, la afección también. -/
example : importeDeLaAfeccion (euros 9000) 0 = 0 := by decide

/-- [RIRNR 14.5] Un céntimo frente a un céntimo: la afección es de un céntimo. -/
example : importeDeLaAfeccion 1 1 = 1 := by decide

/-- Si la retención es la cifra menor, el inmueble responde exactamente de ella: la afección se queda
en «el importe que resulte menor entre la retención o ingreso a cuenta y el impuesto correspondiente»
([RIRNR 14.5]). -/
theorem la_afeccion_se_queda_en_la_cifra_menor (retencion impuesto : Centimos)
    (h : retencion ≤ impuesto) : importeDeLaAfeccion retencion impuesto = retencion := by
  unfold importeDeLaAfeccion importeAfectoAlPago minCentimos
  simp [h]

/-! ## Bloque 5: la declaración del contribuyente sin establecimiento permanente ([RIRNR 7]) -/

/-- [RIRNR 7.1] Una renta sujeta sin retención obliga a declarar. -/
example : ObligadoAPresentarDeclaracion {} {} := by decide

/-- [RIRNR 7.1] Una renta no sujeta no se declara. -/
example : ¬ ObligadoAPresentarDeclaracion {} { rentaSujeta := false } := by decide

/-- [RIRNR 7.3] Una renta sujeta con retención no se declara. -/
example : ¬ ObligadoAPresentarDeclaracion {} { sePracticoRetencionOIngresoACuenta := true } := by
  decide

/-- [RIRNR 7.3] El reembolso de fondos de inversión cuya retención no cubrió la cuota sí se declara. -/
example :
    ObligadoAPresentarDeclaracion {}
      { sePracticoRetencionOIngresoACuenta := true,
        esGananciaPorReembolsoDeFondosDeInversionColectiva := true,
        laRetencionFueInferiorALaCuota := true } := by
  decide

/-- [RIRNR 7.3] Si la retención cubrió la cuota, el reembolso no se declara. -/
example :
    ¬ ObligadoAPresentarDeclaracion {}
      { sePracticoRetencionOIngresoACuenta := true,
        esGananciaPorReembolsoDeFondosDeInversionColectiva := true } := by
  decide

/-- [RIRNR 7.3] Sin reembolso de fondos, que la retención fuera corta no cambia nada. -/
example :
    ¬ ObligadoAPresentarDeclaracion {}
      { sePracticoRetencionOIngresoACuenta := true, laRetencionFueInferiorALaCuota := true } := by
  decide

/-- [RIRNR 7.4] Las rentas exceptuadas de retención por el art. 10.3 se declaran. -/
example : ObligadoAPresentarDeclaracion {}
    { exceptuadaDeRetencionPorElApartado3DelArt10 := true } := by decide

/-- [RIRNR 7.4] Ni siquiera una renta no sujeta se declara por estar exceptuada de retención: la
obligación del art. 7.1 se anuda a rentas sujetas. -/
example : ¬ ObligadoAPresentarDeclaracion {}
    { rentaSujeta := false, exceptuadaDeRetencionPorElApartado3DelArt10 := true } := by decide

/-- [RIRNR 7.4] La exención no dispensa de declarar la renta exceptuada de retención. -/
example : ObligadoAPresentarDeclaracion {}
    { exceptuadaDeRetencionPorElApartado3DelArt10 := true,
      exentaPorElArt14DeLaLeyOPorConvenio := true } := by decide

/-- [RIRNR 7.3] Una renta exenta sin retención se declara con la lectura literal del módulo
(`laExencionSinRetencionEximeDeDeclarar := false`). -/
example : ObligadoAPresentarDeclaracion {} { exentaPorElArt14DeLaLeyOPorConvenio := true } := by
  decide

/-- [RIRNR 7.3] Con la lectura contraria del criterio, la exención sin retención no se declara. -/
example : ¬ ObligadoAPresentarDeclaracion { laExencionSinRetencionEximeDeDeclarar := true }
    { exentaPorElArt14DeLaLeyOPorConvenio := true } := by decide

/-- [RIRNR 7.3] La renta exenta con retención no se declara en ninguna de las dos lecturas: lo impide
el inciso «sujetas a retención o ingreso a cuenta pero exentas». -/
example : ¬ ObligadoAPresentarDeclaracion { laExencionSinRetencionEximeDeDeclarar := true }
    { exentaPorElArt14DeLaLeyOPorConvenio := true,
      sePracticoRetencionOIngresoACuenta := true } := by
  decide

/-- [RIRNR 7.4] La renta exceptuada de retención se declara aunque se le hubiera practicado retención. -/
example : ObligadoAPresentarDeclaracion {}
    { exceptuadaDeRetencionPorElApartado3DelArt10 := true,
      sePracticoRetencionOIngresoACuenta := true } := by decide

/-- [RIRNR 7.1] Con convenio y certificado, el límite del convenio rebaja la cuota de 24.000 a
15.000. -/
example : deudaTributariaConConvenio (euros 24000) (euros 15000)
    { seAcojeAlConvenio := true, certificadoDeResidenciaAportado := true } = euros 15000 := by
  decide

/-- [RIRNR 7.1] Acogerse al convenio sin aportar el certificado de residencia no rebaja nada: la deuda
sigue siendo la cuota de la Ley. -/
example : deudaTributariaConConvenio (euros 24000) (euros 15000)
    { seAcojeAlConvenio := true } = euros 24000 := by
  decide

/-- [RIRNR 7.1] Aportar el certificado sin acogerse al convenio tampoco rebaja. -/
example : deudaTributariaConConvenio (euros 24000) (euros 15000)
    { certificadoDeResidenciaAportado := true } = euros 24000 := by
  decide

/-- [RIRNR 7.1] Si la cuota de la Ley es inferior al límite del convenio, se paga la cuota de la Ley:
el convenio limita, no recarga. -/
example : deudaTributariaConConvenio (euros 12000) (euros 15000)
    { seAcojeAlConvenio := true, certificadoDeResidenciaAportado := true } = euros 12000 := by
  decide

/-- [RIRNR 7.1] Un límite de convenio de cero euros deja la deuda en cero. -/
example : deudaTributariaConConvenio (euros 24000) 0
    { seAcojeAlConvenio := true, certificadoDeResidenciaAportado := true } = 0 := by
  decide

/-- [RIRNR 7.1] Sin invocar nada, la deuda es la cuota de la Ley. -/
example : deudaTributariaConConvenio (euros 24000) (euros 15000) {} = euros 24000 := by decide

/-- [RIRNR 7.2] Los responsables solidarios del art. 9 de la Ley pueden declarar. -/
example : puedeDeclararElResponsableSolidario = true := by decide

/-- La exención no dispensa de declarar la renta exceptuada de retención: el art. 7.4 la somete a la
obligación general del apartado 1 ([RIRNR 7.4]). -/
theorem la_exencion_no_dispensa_de_declarar_la_renta_exceptuada (c : Criterios) :
    obligadoAPresentarDeclaracion c
      { exceptuadaDeRetencionPorElApartado3DelArt10 := true,
        exentaPorElArt14DeLaLeyOPorConvenio := true } = true := by
  unfold obligadoAPresentarDeclaracion
  simp

/-- Con retención practicada y sin reembolso de fondos de inversión no se declara: el art. 7.3 exceptúa
las rentas con retención y sólo recupera el reembolso cuya retención no cubrió la cuota
([RIRNR 7.3]). -/
theorem con_retencion_y_sin_reembolso_no_se_declara (c : Criterios) (d : DatosDeDeclaracion)
    (hNoExceptuada : d.exceptuadaDeRetencionPorElApartado3DelArt10 = false)
    (hRetencion : d.sePracticoRetencionOIngresoACuenta = true)
    (hNoReembolso : d.esGananciaPorReembolsoDeFondosDeInversionColectiva = false) :
    obligadoAPresentarDeclaracion c d = false := by
  unfold obligadoAPresentarDeclaracion
  simp [hNoExceptuada, hRetencion, hNoReembolso]

/-- El convenio rebaja sólo si se invoca: quien aporta el certificado de residencia sin acogerse a sus
límites tributa por la cuota de la Ley ([RIRNR 7.1]). -/
theorem el_certificado_sin_acogerse_al_convenio_no_rebaja (cuota limite : Centimos)
    (a : AplicacionDelConvenio) (h : a.seAcojeAlConvenio = false) :
    deudaTributariaConConvenio cuota limite a = cuota := by
  unfold deudaTributariaConConvenio
  simp [h]

/-- La deuda con convenio acreditado nunca excede la cuota de la Ley: el art. 7.1 aplica el límite como
límite de imposición y no como recargo ([RIRNR 7.1]). -/
theorem el_convenio_acreditado_no_sube_la_cuota (cuota limite : Centimos)
    (a : AplicacionDelConvenio) : deudaTributariaConConvenio cuota limite a ≤ cuota := by
  unfold deudaTributariaConConvenio
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.le_refl _

/-- Sin renta sujeta no hay declaración que presentar, aunque la renta esté exceptuada de retención: la
obligación del art. 7.1 se anuda a rentas sujetas ([RIRNR 7.1]). -/
theorem sin_renta_sujeta_no_hay_declaracion (c : Criterios) (d : DatosDeDeclaracion)
    (h : d.rentaSujeta = false) : obligadoAPresentarDeclaracion c d = false := by
  unfold obligadoAPresentarDeclaracion
  simp [h]

/-! ## Bloque 6: obligación de retener, clases de renta y base ([RIRNR 9 a 13]) -/

/-- [RIRNR 9.1] Una renta sujeta de contribuyente sin establecimiento permanente se retiene. -/
example : obligadoARetenerEIngresarACuenta {} = true := by decide

/-- [RIRNR 9.1] Con establecimiento permanente no hay retención sobre el pago. -/
example : obligadoARetenerEIngresarACuenta { sinEstablecimientoPermanente := false } = false := by
  decide

/-- [RIRNR 9.1] Una renta no sujeta no se retiene. -/
example : obligadoARetenerEIngresarACuenta { rentaSujeta := false } = false := by decide

/-- [RIRNR 10.1] Acreditado el pago del Impuesto no se retiene. -/
example : obligadoARetenerEIngresarACuenta { pagoOExencionAcreditados := true } = false := by decide

/-- [RIRNR 10.3.a)] La ganancia patrimonial de la regla general no se retiene. -/
example : obligadoARetenerEIngresarACuenta { clase := .gananciaPatrimonial } = false := by decide

/-- [RIRNR 10.3.a).1.º] Los premios sí se retienen. -/
example :
    obligadoARetenerEIngresarACuenta
      { clase := .premioDeJuegosConcursosRifasOCombinacionesAleatorias } = true := by
  decide

/-- [RIRNR 10.3.a).2.º] La transmisión de un inmueble recupera la retención que la regla general de
las ganancias patrimoniales excluye. -/
example : obligadoARetenerEIngresarACuenta { clase := .transmisionDeBienInmueble } = true := by
  decide

/-- [RIRNR 10.3.a).3.º] La transmisión o reembolso de instituciones de inversión colectiva se retiene. -/
example :
    obligadoARetenerEIngresarACuenta
      { clase := .transmisionOReembolsoDeInstitucionesDeInversionColectiva } = true := by
  decide

/-- [RIRNR 10.3.a).3.º] Las participaciones de los fondos del art. 49 de su Reglamento, no. -/
example :
    obligadoARetenerEIngresarACuenta
      { clase :=
          .participacionEnFondosDelArticulo49DelReglamentoDeInstitucionesDeInversionColectiva } =
      false := by
  decide

/-- [RIRNR 10.3.b)] La renta exceptuada por el Reglamento del IRPF no se retiene. -/
example : obligadoARetenerEIngresarACuenta { clase := .rentaExceptuadaPorElReglamentoDelIRPF } =
    false := by
  decide

/-- [RIRNR 10.3.b)] La misma renta obtenida por un paraíso fiscal sí se retiene. -/
example :
    obligadoARetenerEIngresarACuenta
      { clase := .rentaExceptuadaPorElReglamentoDelIRPFObtidaViaParaisoFiscal } = true := by
  decide

/-- [RIRNR 10.2 bis] La reducción de capital con devolución de aportaciones se retiene. -/
example :
    obligadoARetenerEIngresarACuenta { clase := .reduccionDeCapitalConDevolucionDeAportaciones } =
      true := by
  decide

/-- [RIRNR 10.2 bis] La distribución de la prima de emisión también. -/
example :
    obligadoARetenerEIngresarACuenta { clase := .distribucionDeLaPrimaDeEmisionDeAcciones } =
      true := by
  decide

/-- [RIRNR 9.1] La clase ordinaria es la única sin excepción propia. -/
example : procedeRetencionPorLaClaseDeRenta .rentaSujetaNoExceptuada = true := by decide

/-- [RIRNR 10.3] La excepción no se hereda: a igual renta, cambia la clase y cambia la retención. -/
example : procedeRetencionPorLaClaseDeRenta .gananciaPatrimonial = false := by decide

/-- [RIRNR 9.2] La renta en especie obliga al ingreso a cuenta. -/
example : obligadoAIngresoACuenta { enEspecie := true } = true := by decide

/-- [RIRNR 9.2] En dinero no hay ingreso a cuenta, sino retención. -/
example : obligadoAIngresoACuenta {} = false := by decide

/-- [RIRNR 9.2] En especie con establecimiento permanente tampoco hay ingreso a cuenta. -/
example : obligadoAIngresoACuenta { enEspecie := true, sinEstablecimientoPermanente := false } =
    false := by decide

/-- [RIRNR 9.2] En especie, una ganancia patrimonial sigue sin retención ni ingreso a cuenta. -/
example : obligadoAIngresoACuenta { enEspecie := true, clase := .gananciaPatrimonial } = false := by
  decide

/-- [RIRNR 13.2] La base de la retención de un premio es el importe del premio. -/
example : baseDeLaRetencionDeUnPremio (euros 5000) = euros 5000 := by decide

/-- [RIRNR 13.2] Un premio de un millón de euros tiene la misma base: no hay reducción. -/
example : baseDeLaRetencionDeUnPremio (euros 1000000) = euros 1000000 := by decide

/-- [RIRNR 13.3] En instituciones de inversión colectiva la base es la diferencia entre reembolso y
adquisición: 12.000 menos 10.000. -/
example : baseDeLaRetencionEnInstitucionesDeInversionColectiva (euros 12000) (euros 10000) =
    euros 2000 := by
  decide

/-- [RIRNR 13.3] Una pérdida no genera base negativa: se queda en cero. -/
example : baseDeLaRetencionEnInstitucionesDeInversionColectiva (euros 10000) (euros 12000) = 0 := by
  decide

/-- [RIRNR 13.3] Reembolsar por lo que costó no deja base. -/
example : baseDeLaRetencionEnInstitucionesDeInversionColectiva (euros 10000) (euros 10000) = 0 := by
  decide

/-- [RIRNR 13.3] Un céntimo de ganancia deja un céntimo de base. -/
example : baseDeLaRetencionEnInstitucionesDeInversionColectiva 1 0 = 1 := by decide

/-- El ingreso a cuenta presupone la obligación de retener: el art. 9.2 lo configura como la forma que
toma la retención cuando la renta se paga en especie ([RIRNR 9.1], [RIRNR 9.2]). -/
theorem el_ingreso_a_cuenta_presupone_la_retencion (d : DatosDeRetencion)
    (h : obligadoAIngresoACuenta d = true) : obligadoARetenerEIngresarACuenta d = true := by
  unfold obligadoAIngresoACuenta at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- La acreditación del pago del Impuesto o de la exención excluye la retención y, con ella, el ingreso
a cuenta, sea cual sea la clase de renta ([RIRNR 10.1], [RIRNR 10.2]). -/
theorem acreditado_el_pago_no_hay_ni_retencion_ni_ingreso (d : DatosDeRetencion)
    (h : d.pagoOExencionAcreditados = true) :
    obligadoARetenerEIngresarACuenta d = false ∧
      obligadoAIngresoACuenta { d with enEspecie := true } = false := by
  constructor
  · unfold obligadoARetenerEIngresarACuenta
    simp [h]
  · unfold obligadoAIngresoACuenta obligadoARetenerEIngresarACuenta
    simp [h]

/-- El paraíso fiscal reintroduce la retención que la letra b) del art. 10.3 quita: las rentas del
Reglamento del IRPF no se retienen salvo que se obtengan a través de uno ([RIRNR 10.3.b)]). -/
theorem el_paraiso_fiscal_reintroduce_la_retencion :
    procedeRetencionPorLaClaseDeRenta .rentaExceptuadaPorElReglamentoDelIRPF = false ∧
      procedeRetencionPorLaClaseDeRenta
          .rentaExceptuadaPorElReglamentoDelIRPFObtidaViaParaisoFiscal = true :=
  ⟨rfl, rfl⟩

/-- La base de las instituciones de inversión colectiva no grava las pérdidas ni supera el valor de
reembolso ([RIRNR 13.3]). -/
theorem la_base_de_las_iic_no_grava_perdidas (reembolso adquisicion : Centimos) :
    baseDeLaRetencionEnInstitucionesDeInversionColectiva reembolso adquisicion ≤ reembolso :=
  Nat.sub_le _ _

/-! ## Bloque 7: sujetos obligados a retener ([RIRNR 11]) -/

/-- [RIRNR 11.1] La entidad residente retiene. -/
example : sujetoObligadoARetener .entidadResidente = true := by decide

/-- [RIRNR 11.1] La persona física residente con actividad económica retiene. -/
example : sujetoObligadoARetener .personaFisicaResidenteConActividadEconomica = true := by decide

/-- [RIRNR 11.1] El contribuyente con establecimiento permanente retiene. -/
example : sujetoObligadoARetener .contribuyenteConEstablecimientoPermanente = true := by decide

/-- [RIRNR 11.1] El contribuyente sin establecimiento permanente también, por los rendimientos del art.
30 de la Ley. -/
example :
    sujetoObligadoARetener
      .contribuyenteSinEstablecimientoPermanentePorLosRendimientosDelArticulo30 = true := by
  decide

/-- [RIRNR 11.1] La aseguradora del Espacio Económico Europeo en libre prestación retiene por lo que
paga en España. -/
example : sujetoObligadoARetener .entidadAseguradoraDelEspacioEconomicoEuropeo = true := by decide

/-- [RIRNR 11.1] La misión diplomática y la oficina consular no retienen en ningún caso. -/
example : sujetoObligadoARetener .misionDiplomaticaUOficinaConsular = false := by decide

/-- [RIRNR 11.2] En la comercialización transfronteriza retiene la gestora. -/
example : sujetoObligadoARetener .sociedadGestoraDeLaComercializacionTransfronteriza = true := by
  decide

/-- [RIRNR 11.3] Quien satisface el premio retiene sobre él. -/
example : obligadoARetenerEnPremios true = true := by decide

/-- [RIRNR 11.3] Quien no satisface el premio, no. -/
example : obligadoARetenerEnPremios false = false := by decide

/-- [RIRNR 11.4] La Administración del Estado ingresa de forma directa. -/
example : laRetencionSeEfectuaDeFormaDirecta true = true := by decide

/-- [RIRNR 11.4] Un pagador privado no ingresa por ese cauce. -/
example : laRetencionSeEfectuaDeFormaDirecta false = false := by decide

/-- [RIRNR 11.4] El incumplimiento de retener no excusa del ingreso: el art. 11.4 acumula las dos
obligaciones en el mismo sujeto. -/
theorem el_incumplimiento_de_retener_no_excusa_del_ingreso : asumeElIngresoEnElTesoro = true := rfl

/-- Las dos únicas excepciones del elenco de sujetos obligados son la misión diplomática y la oficina
consular: cualquier otro sujeto enumerado retiene ([RIRNR 11.1], [TRLIRNR 31.1]). -/
theorem solo_los_diplomaticos_estan_fuera (s : SujetoObligadoARetener)
    (h : s ≠ .misionDiplomaticaUOficinaConsular) : sujetoObligadoARetener s = true := by
  cases s with
  | entidadResidente => rfl
  | personaFisicaResidenteConActividadEconomica => rfl
  | contribuyenteConEstablecimientoPermanente => rfl
  | contribuyenteSinEstablecimientoPermanentePorLosRendimientosDelArticulo30 => rfl
  | entidadAseguradoraDelEspacioEconomicoEuropeo => rfl
  | sociedadGestoraDeLaComercializacionTransfronteriza => rfl
  | misionDiplomaticaUOficinaConsular => exact absurd rfl h

/-- Quien no satisface el premio no está obligado a retener sobre él ([RIRNR 11.3]). -/
theorem quien_no_satisface_el_premio_no_retiene (satisfaceElPremio : Bool)
    (h : satisfaceElPremio = false) : obligadoARetenerEnPremios satisfaceElPremio = false := by
  unfold obligadoARetenerEnPremios
  exact h

/-! ## Bloque 8: plazos del retenedor ([RIRNR 15]) -/

/-- [RIRNR 15.1] El día 20 de abril está en el plazo trimestral. -/
example : dentroDelPlazoTrimestral 4 20 = true := by decide

/-- [RIRNR 15.1] El día 21 de abril, no. -/
example : dentroDelPlazoTrimestral 4 21 = false := by decide

/-- [RIRNR 15.1] El día 10 de marzo no es ventana trimestral. -/
example : dentroDelPlazoTrimestral 3 10 = false := by decide

/-- [RIRNR 15.1] El día 1 de enero abre la del cuarto trimestre. -/
example : dentroDelPlazoTrimestral 1 1 = true := by decide

/-- [RIRNR 15.1] El día 0 no existe y queda fuera. -/
example : dentroDelPlazoTrimestral 4 0 = false := by decide

/-- [RIRNR 15.1] Julio también es ventana. -/
example : dentroDelPlazoTrimestral 7 20 = true := by decide

/-- [RIRNR 15.1] Octubre también. -/
example : dentroDelPlazoTrimestral 10 15 = true := by decide

/-- [RIRNR 15.1] Diciembre no lo es: la del cuarto trimestre se presenta en enero. -/
example : dentroDelPlazoTrimestral 12 15 = false := by decide

/-- [RIRNR 15.1] El plazo mensual de los retenedores del art. 71.3.1.º del Reglamento del IVA llega
hasta el día 20. -/
example : dentroDelPlazoMensual 20 = true := by decide

/-- [RIRNR 15.1] El día 21 del mes, no. -/
example : dentroDelPlazoMensual 21 = false := by decide

/-- [RIRNR 15.1] El día 0, tampoco. -/
example : dentroDelPlazoMensual 0 = false := by decide

/-- [RIRNR 15.2] La declaración anual se presenta hasta el día 20 de enero. -/
example : dentroDelPlazoAnual 20 = true := by decide

/-- [RIRNR 15.2] El día 21 de enero, no. -/
example : dentroDelPlazoAnual 21 = false := by decide

/-- [RIRNR 15.2] En soporte legible por ordenador el plazo llega al día 31. -/
example : dentroDelPlazoAnualEnSoporteLegiblePorOrdenador 31 = true := by decide

/-- [RIRNR 15.2] El día 32 no existe y queda fuera. -/
example : dentroDelPlazoAnualEnSoporteLegiblePorOrdenador 32 = false := by decide

/-- [RIRNR 15.2] El día 0 tampoco está. -/
example : dentroDelPlazoAnualEnSoporteLegiblePorOrdenador 0 = false := by decide

/-- [RIRNR 15.1] Quien satisface rentas del art. 31.4 de la Ley presenta declaración negativa. -/
example : obligadoADeclaracionNegativa true = true := by decide

/-- [RIRNR 15.1] Quien no las satisface, no. -/
example : obligadoADeclaracionNegativa false = false := by decide

/-- [RIRNR 15.3] El retenedor certifica y comunica el porcentaje. -/
example : expideCertificacionYComunicaElPorcentaje = true := by decide

/-- El plazo trimestral sólo cae en enero, abril, julio y octubre: en los demás meses no hay ventana de
presentación trimestral ([RIRNR 15.1]). -/
theorem el_plazo_trimestral_solo_cae_en_cuatro_meses (mes dia : Nat)
    (h : dentroDelPlazoTrimestral mes dia = true) : mes = 1 ∨ mes = 4 ∨ mes = 7 ∨ mes = 10 := by
  unfold dentroDelPlazoTrimestral mesesDelPlazoTrimestral at h
  simp only [List.contains_cons, List.contains_nil, Bool.or_eq_true, Bool.and_eq_true,
    beq_iff_eq] at h
  grind

/-- El plazo trimestral cabe dentro del mensual: los dos exigen que el día esté entre el 1 y el 20, de
modo que el retenedor mensual nunca tiene menos días que el trimestral ([RIRNR 15.1]). -/
theorem el_plazo_trimestral_cabe_en_el_mensual (mes dia : Nat)
    (h : dentroDelPlazoTrimestral mes dia = true) : dentroDelPlazoMensual dia = true := by
  unfold dentroDelPlazoTrimestral at h
  unfold dentroDelPlazoMensual
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-! ## Bloque 9: devolución del exceso ([RIRNR 16]) -/

/-- [RIRNR 16.1] Retenido 9.000 y debido 6.000, se devuelven 3.000. -/
example : excesoDeLoPagadoSobreLoDebido (euros 9000) (euros 6000) = euros 3000 := by decide

/-- [RIRNR 16.1] Retenido 6.000 y debido 9.000: no hay nada que devolver. -/
example : excesoDeLoPagadoSobreLoDebido (euros 6000) (euros 9000) = 0 := by decide

/-- [RIRNR 16.1] Retenido lo exacto, cero. -/
example : excesoDeLoPagadoSobreLoDebido (euros 9000) (euros 9000) = 0 := by decide

/-- [RIRNR 16.1] Un céntimo de exceso se devuelve. -/
example : excesoDeLoPagadoSobreLoDebido 1 0 = 1 := by decide

/-- Sin exceso no hay devolución, ni siquiera de un céntimo: el art. 16.1 sólo devuelve la retención
«superior a la cuota» ([RIRNR 16.1]). -/
theorem sin_exceso_no_hay_devolucion (pagado debido : Centimos) (h : pagado ≤ debido) :
    excesoDeLoPagadoSobreLoDebido pagado debido = 0 :=
  Nat.sub_eq_zero_of_le h

/-! ## Bloque 10: el documento acreditativo del desplazamiento ([RIRNR 17]) -/

/-- [RIRNR 17.2] 184 días superan el umbral de 183. -/
example : previsiblePermanenciaSuperiorAlUmbral 184 = true := by decide

/-- [RIRNR 17.2] 183 días no lo superan: el precepto dice «más de». -/
example : previsiblePermanenciaSuperiorAlUmbral 183 = false := by decide

/-- [RIRNR 17.2] Sin días de permanencia no hay previsión. -/
example : previsiblePermanenciaSuperiorAlUmbral 0 = false := by decide

/-- [RIRNR 17.2] Un año entero de permanencia sí supera el umbral. -/
example : previsiblePermanenciaSuperiorAlUmbral 365 = true := by decide

/-- [RIRNR 17.4] Desplazado en 2025 y computable ese año, el documento alcanza a 2025. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2025 true = true := by decide

/-- [RIRNR 17.4] Y también a 2026. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2026 true = true := by decide

/-- [RIRNR 17.4] Pero no a 2027. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2027 true = false := by decide

/-- [RIRNR 17.4] Si no puede computarse el año del desplazamiento, el documento no alcanza a ese año. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2025 false = false := by decide

/-- [RIRNR 17.4] Alcanza al año siguiente. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2026 false = true := by decide

/-- [RIRNR 17.4] Y al otro: dos años de efectos en total. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2027 false = true := by decide

/-- [RIRNR 17.4] Nunca a un cuarto año. -/
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2028 false = false := by decide

/-- [RIRNR 17.3] Presentada el lunes 0, la expedición cabe hasta el día 14 con fines de semana
inhábiles. -/
example : dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 14 := by decide

/-- [RIRNR 17.3] El día 15 ya no cabe. -/
example : ¬ dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 15 := by decide

/-- [RIRNR 17.3] El día de la presentación no cuenta. -/
example : ¬ dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 0 := by decide

/-- [RIRNR 17.3] Con días naturales, los diez días se cumplen el día 10. -/
example : dentroDelPlazoDeExpedicionDelDocumento Calendario.naturales 0 10 := by decide

/-- [RIRNR 17.3] Con días naturales, el día 11 es tarde. -/
example : ¬ dentroDelPlazoDeExpedicionDelDocumento Calendario.naturales 0 11 := by decide

/-- [RIRNR 17.6] La comunicación no exime de acreditar la nueva residencia fiscal. -/
example : laComunicacionEximeDeAcreditarLaNuevaResidencia = false := by decide

/-- El documento acreditativo extiende sus efectos a dos años naturales como máximo, se compute o no el
año del desplazamiento ([RIRNR 17.4]). -/
theorem los_efectos_duran_dos_anios (anioDelDesplazamiento : Nat)
    (sePuedeComputarElAnioDelDesplazamiento : Bool) :
    (aniosDeEfectosDelDocumentoAcreditativo anioDelDesplazamiento
        sePuedeComputarElAnioDelDesplazamiento).length = 2 := by
  unfold aniosDeEfectosDelDocumentoAcreditativo
  cases sePuedeComputarElAnioDelDesplazamiento <;> rfl

/-- Si no puede computarse el año del desplazamiento, el documento no alcanza a ese año: los efectos
empiezan al siguiente ([RIRNR 17.4]). -/
theorem sin_el_anio_del_desplazamiento_los_efectos_empiezan_despues
    (anioDelDesplazamiento : Nat) :
    elDocumentoAcreditativoAlcanzaElAnio anioDelDesplazamiento anioDelDesplazamiento false =
      false := by
  unfold elDocumentoAcreditativoAlcanzaElAnio aniosDeEfectosDelDocumentoAcreditativo
  simp

/-! ## Bloque 11: la opción de tributar con las normas del IRPF ([RIRNR 21 a 24]) -/

/-- [RIRNR 21.1.a)] Un residente en Francia con el 80 por ciento de rentas del trabajo en España que
tributaron por este Impuesto puede optar. -/
example : PuedeSolicitarElRegimenOpcional {} residenteFrances true := by decide

/-- [RIRNR 21.1] Sin acreditar los requisitos no hay opción. -/
example : ¬ PuedeSolicitarElRegimenOpcional {} residenteFrances false := by decide

/-- [RIRNR 21.1.a)] Con 74.999 euros de rendimientos del trabajo sobre 100.000 de renta mundial no se
llega al 75 por ciento. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrances with rentaDelTrabajoYActividadesEnEspana := euros 74999 } true := by
  decide

/-- [RIRNR 21.1.a)] Con 75.000 exactos sí: el precepto dice «como mínimo el 75 por ciento». -/
example :
    PuedeSolicitarElRegimenOpcional {}
      { residenteFrances with rentaDelTrabajoYActividadesEnEspana := euros 75000 } true := by
  decide

/-- [RIRNR 21.1.a)] El 75 por ciento del trabajo sin tributación efectiva no abre la opción. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrances with tributaronEfectivamentePorEsteImpuesto := false } true := by
  decide

/-- [RIRNR 21.1] Un residente en un tercer Estado no puede optar. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrances with estado := { zona := .tercerEstado } } true := by
  decide

/-- [RIRNR 21.1] Un residente en un paraíso fiscal tampoco, ni con el 80 por ciento del trabajo. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrances with estado := { zona := .unionEuropea, paraisoFiscal := true } } true := by
  decide

/-- [RIRNR 21.1] Sin acreditar el domicilio no hay opción. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrances with domicilioAcreditado := false } true := by
  decide

/-- [RIRNR 21.1] La opción es de personas físicas: una entidad residente en Francia no puede optar. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {} { residenteFrances with esPersonaFisica := false } true := by
  decide

/-- [RIRNR 21.1] Un residente en Noruega, Estado del Espacio Económico Europeo con intercambio
efectivo, puede optar con el mismo 80 por ciento. -/
example : PuedeSolicitarElRegimenOpcional {} residenteNoruego true := by decide

/-- [RIRNR 21.1] Con la lectura literal del Reglamento —sólo Unión Europea— el residente en Noruega no
puede optar. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional { laOpcionAlcanzaAlEspacioEconomicoEuropeo := false }
      residenteNoruego true := by
  decide

/-- [RIRNR 21.1] Un Estado del Espacio Económico Europeo sin intercambio efectivo no vale, ni con el 80
por ciento del trabajo. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteNoruego with estado := { zona := .espacioEconomicoEuropeo } } true := by
  decide

/-- [RIRNR 21.1.b)] Quien no llega al 75 por ciento del trabajo puede optar por la letra b): 1.000 euros
en España y 4.000 fuera, con un mínimo de 12.000. -/
example : PuedeSolicitarElRegimenOpcional {} residenteFrancesConRentasBajas true := by decide

/-- [RIRNR 21.1.b)] La letra b) es estricta en el 90 por ciento del mínimo: 9.000 euros de renta
española sobre un mínimo de 10.000 son exactamente el 90 por ciento y no valen. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrancesConRentasBajas with
        rentaEnEspana := euros 9000,
        minimoPersonalYFamiliar := euros 10000 } true := by
  decide

/-- [RIRNR 21.1.b)] Un euro menos de renta española ya queda por debajo del 90 por ciento. -/
example :
    PuedeSolicitarElRegimenOpcional {}
      { residenteFrancesConRentasBajas with
        rentaEnEspana := euros 8999,
        minimoPersonalYFamiliar := euros 10000 } true := by
  decide

/-- [RIRNR 21.1.b)] La renta obtenida fuera de España debe ser «asimismo inferior» al mínimo: 12.000
frente a un mínimo de 12.000 no lo son. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrancesConRentasBajas with rentaFueraDeEspana := euros 12000 } true := by
  decide

/-- [RIRNR 21.1.b)] Un euro menos de renta exterior ya es inferior al mínimo. -/
example :
    PuedeSolicitarElRegimenOpcional {}
      { residenteFrancesConRentasBajas with rentaFueraDeEspana := euros 11999 } true := by
  decide

/-- [RIRNR 21.1.b)] Con la lectura de que también la renta exterior se compara con el 90 por ciento,
11.400 euros sobre un mínimo de 12.000 ya no son inferiores a ese umbral. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional
      { noventaPorCientoTambienParaLaRentaFueraDeEspana := true }
      { residenteFrancesConRentasBajas with rentaFueraDeEspana := euros 11400 } true := by
  decide

/-- [RIRNR 21.1.b)] Con el criterio por defecto, esos mismos 11.400 euros sí son inferiores al mínimo,
porque la letra compara con el mínimo y no con su 90 por ciento. -/
example :
    PuedeSolicitarElRegimenOpcional {}
      { residenteFrancesConRentasBajas with rentaFueraDeEspana := euros 11400 } true := by
  decide

/-- [RIRNR 21.1.b)] La letra b) exige rentas españolas inferiores al 90 por ciento del mínimo: con
12.000 euros en España sobre un mínimo de 12.000 no hay opción. -/
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteFrancesConRentasBajas with rentaEnEspana := euros 12000 } true := by
  decide

/-- [RIRNR 21.3] Los dos cónyuges residentes en Francia, con la solicitud de ambos y el 80 por ciento
del trabajo, pueden pedir la tributación conjunta. -/
example : puedeSolicitarEnUnidadFamiliar {} unidadFamiliarEnFrancia = true := by decide

/-- [RIRNR 21.3.c)] Sin la solicitud de todos los miembros no hay régimen conjunto. -/
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { unidadFamiliarEnFrancia with solicitudFormuladaPorTodosLosMiembros := false } := by decide

/-- [RIRNR 21.3.a)] Un cónyuge residente en un tercer Estado cierra el régimen conjunto. -/
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { unidadFamiliarEnFrancia with
        estadoDelConyugeYDemasMiembros := { zona := .tercerEstado } } := by
  decide

/-- [RIRNR 21.3] Con el criterio que alcanza al Espacio Económico Europeo, dos cónyuges noruegos con
intercambio efectivo pueden pedir la tributación conjunta. -/
example :
    puedeSolicitarEnUnidadFamiliar {}
      { unidadFamiliarEnFrancia with
        rentasDeLaFamilia := residenteNoruego,
        estadoDelConyugeYDemasMiembros :=
          { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } = true := by
  decide

/-- [RIRNR 21.3.a)] Con la lectura literal del Reglamento, no. -/
example :
    ¬ puedeSolicitarEnUnidadFamiliar { laOpcionAlcanzaAlEspacioEconomicoEuropeo := false }
      { unidadFamiliarEnFrancia with
        rentasDeLaFamilia := residenteNoruego,
        estadoDelConyugeYDemasMiembros :=
          { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } := by
  decide

/-- [RIRNR 21.3.a)] Un cónyuge del Espacio Económico Europeo sin intercambio efectivo tampoco vale. -/
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { unidadFamiliarEnFrancia with
        rentasDeLaFamilia := residenteNoruego,
        estadoDelConyugeYDemasMiembros := { zona := .espacioEconomicoEuropeo } } := by
  decide

/-- [RIRNR 21.3.a)] El módulo no mira la condición de paraíso fiscal del Estado del cónyuge, que sí
exige al contribuyente: con un cónyuge «de paraíso» dentro de la Unión Europea la opción conjunta
pasa. -/
example :
    puedeSolicitarEnUnidadFamiliar {}
      { unidadFamiliarEnFrancia with
        estadoDelConyugeYDemasMiembros := { zona := .unionEuropea, paraisoFiscal := true } } =
      true := by
  decide

/-- [RIRNR 21.3] Si las rentas de toda la familia no llegan al 75 por ciento, no hay régimen conjunto. -/
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { unidadFamiliarEnFrancia with
        rentasDeLaFamilia :=
          { residenteFrances with rentaTotalMundial := euros 200000 } } := by
  decide

/-- [RIRNR 21.4] Sin fallecimiento, el período impositivo termina el 31 de diciembre. -/
example : diaFinalDelPeriodoImpositivo 2025 none = ⟨2025, 12, 31⟩ := by decide

/-- [RIRNR 21.4] Con fallecimiento el 30 de junio, termina ese día. -/
example : diaFinalDelPeriodoImpositivo 2025 (some ⟨2025, 6, 30⟩) = ⟨2025, 6, 30⟩ := by decide

/-- [RIRNR 21.4] Los miembros de la unidad familiar se determinan a 31 de diciembre. -/
example : seDeterminanLosMiembrosALaFecha ⟨2025, 12, 31⟩ = true := by decide

/-- [RIRNR 21.4] El 31 de diciembre de cualquier año vale. -/
example : seDeterminanLosMiembrosALaFecha ⟨1999, 12, 31⟩ = true := by decide

/-- [RIRNR 21.4] El 30 de diciembre no. -/
example : seDeterminanLosMiembrosALaFecha ⟨2025, 12, 30⟩ = false := by decide

/-- [RIRNR 22.2.c)] Una cuota líquida de 30.000 euros sobre una base de 100.000 da un tipo medio del 30
por ciento (3.000 puntos básicos). -/
example : tipoMedioDeGravamenDelRegimenOpcional (euros 30000) 0 (euros 100000) = 3000 := by decide

/-- [RIRNR 22.2.c)] Con 6.000 euros de deducciones del art. 81 del IRPF, el tipo baja al 24 por
ciento. -/
example : tipoMedioDeGravamenDelRegimenOpcional (euros 30000) (euros 6000) (euros 100000) = 2400 := by
  decide

/-- [RIRNR 22.2.c)] El tipo medio se trunca al segundo decimal: 30.000 sobre 70.000 es 42,8571 por
ciento y queda en 42,85. -/
example : tipoMedioDeGravamenDelRegimenOpcional (euros 30000) 0 (euros 70000) = 4285 := by decide

/-- [RIRNR 22.2.c)] Sin base liquidable no hay tipo medio que aplicar. -/
example : tipoMedioDeGravamenDelRegimenOpcional (euros 30000) 0 0 = 0 := by decide

/-- [RIRNR 22.2.d)] El tipo del 30 por ciento aplicado a 60.000 euros de base española deja 18.000 de
cuota. -/
example : cuotaDelRegimenOpcional (euros 30000) 0 (euros 100000) (euros 60000) = euros 18000 := by
  decide

/-- [RIRNR 22.2.d)] Truncar el tipo antes de aplicarlo cuesta dinero: el 42,85 por ciento de 70.000 son
29.995 euros y no los 30.000 que dio la cuota líquida. -/
example : cuotaDelRegimenOpcional (euros 30000) 0 (euros 70000) (euros 70000) = euros 29995 := by
  decide

/-- [RIRNR 22.2.d)] Con deducciones, la cuota sobre 60.000 euros es de 14.400. -/
example : cuotaDelRegimenOpcional (euros 30000) (euros 6000) (euros 100000) (euros 60000) =
    euros 14400 := by
  decide

/-- [RIRNR 22.2.d)] Una base española de cero deja cuota cero. -/
example : cuotaDelRegimenOpcional (euros 30000) 0 (euros 100000) 0 = 0 := by decide

/-- [RIRNR 22.3] Si la cuota del régimen opcional es 5.000 y se satisfizo 9.000, se devuelven 4.000. -/
example : devolucionDelRegimenOpcional (euros 5000) (euros 9000) = euros 4000 := by decide

/-- [RIRNR 22.3] Sin exceso no hay devolución. -/
example : devolucionDelRegimenOpcional (euros 9000) (euros 5000) = 0 := by decide

/-- [RIRNR 23.2] No aportar la documentación en el mes deja al contribuyente por desistido. -/
example : desistidoDeLaSolicitud false = true := by decide

/-- [RIRNR 23.2] Aportarla en plazo lo mantiene en la solicitud. -/
example : desistidoDeLaSolicitud true = false := by decide

/-- [RIRNR 23.2] Requerido el día 5, el mes vence el día 35. -/
example : vencimientoDelPlazoDeDocumentacion 5 = 35 := by decide

/-- [RIRNR 23.2] El día 35 está en plazo. -/
example : dentroDelPlazoDeDocumentacion 5 35 := by decide

/-- [RIRNR 23.2] El día 36, no. -/
example : ¬ dentroDelPlazoDeDocumentacion 5 36 := by decide

/-- [RIRNR 23.2] El día 4, anterior al requerimiento, tampoco. -/
example : ¬ dentroDelPlazoDeDocumentacion 5 4 := by decide

/-- [RIRNR 23.4] Solicitado el día 0, los seis meses de la Administración vencen el día 180. -/
example : vencimientoDelPlazoParaResolver 0 = 180 := by decide

/-- [RIRNR 23.4] Solicitado el día 5, vencen el 185. -/
example : vencimientoDelPlazoParaResolver 5 = 185 := by decide

/-- [RIRNR 23.4] Sin resolución en plazo, la solicitud se entiende desestimada. -/
example : solicitudDesestimadaPorSilencio false = true := by decide

/-- [RIRNR 23.4] Resuelta en plazo, no hay silencio. -/
example : solicitudDesestimadaPorSilencio true = false := by decide

/-- [RIRNR 24] La opción conserva la condición de contribuyente por este Impuesto. -/
example : laOpcionConservaLaCondicionDeContribuyente = true := by decide

/-- La opción exige ser persona física: la entidad residente en un Estado miembro de la Unión Europea no
puede acogerse al régimen del IRPF ([RIRNR 21.1]). -/
theorem la_opcion_es_de_personas_fisicas (c : Criterios) (d : DatosOpcion46)
    (h : d.esPersonaFisica = false) : cumpleElRequisitoDeResidencia c d = false := by
  unfold cumpleElRequisitoDeResidencia
  simp [h]

/-- El residente en un tercer Estado no cumple el requisito de residencia en ninguna de las dos lecturas
sobre el Espacio Económico Europeo ([RIRNR 21.1]). -/
theorem el_tercer_estado_no_cumple_nunca (c : Criterios) (d : DatosOpcion46)
    (intercambio : Bool) :
    cumpleElRequisitoDeResidencia c
      { d with estado := { zona := .tercerEstado, intercambioEfectivo := intercambio } } =
      false := by
  unfold cumpleElRequisitoDeResidencia ResidenteUEOEEEConIntercambio
  cases c.laOpcionAlcanzaAlEspacioEconomicoEuropeo <;> simp

/-- La condición de no residir en un paraíso fiscal no la sustituye ninguna acreditación: cierra la
opción del art. 21.1 en las dos lecturas ([RIRNR 21.1], [TRLIRNR 46.7]). -/
theorem el_paraiso_fiscal_cierra_la_opcion (c : Criterios) (d : DatosOpcion46)
    (h : d.estado.paraisoFiscal = true) : cumpleElRequisitoDeResidencia c d = false := by
  unfold cumpleElRequisitoDeResidencia
  simp [h]

/-- Ninguna de las dos letras del art. 21.1 se abre sin tributación efectiva por este Impuesto
([RIRNR 21.1.a)], [RIRNR 21.1.b)]). -/
theorem sin_tributacion_efectiva_no_hay_ni_letra_a_ni_letra_b (d : DatosOpcion46)
    (h : d.tributaronEfectivamentePorEsteImpuesto = false) :
    cumpleLaLetraADel461 d = false ∧ cumpleElRequisitoDelMinimo {} d = false := by
  constructor
  · unfold cumpleLaLetraADel461
    simp [h]
  · unfold cumpleElRequisitoDelMinimo
    simp [h]

/-- El 75 por ciento del art. 21.1.a) se alcanza justo en el límite y a cualquier escala: k·3 sobre k·4
de renta mundial es exactamente el 75 por ciento, porque el precepto dice «como mínimo»
([RIRNR 21.1.a)]). -/
theorem el_setenta_y_cinco_por_ciento_se_alcanza_en_el_limite (k : Nat) :
    cumpleLaLetraADel461
      { rentaTotalMundial := k * 4, rentaDelTrabajoYActividadesEnEspana := k * 3,
        tributaronEfectivamentePorEsteImpuesto := true } = true := by
  have hTotal : k * 4 * 75 = k * 300 := by rw [Nat.mul_assoc]
  have hTrabajo : k * 3 * 100 = k * 300 := by rw [Nat.mul_assoc]
  unfold cumpleLaLetraADel461
  rw [hTotal, hTrabajo]
  simp

/-- Sin acreditación no hay solicitud del régimen opcional, aunque se cumplan todos los requisitos de
renta: la acreditación es condición del art. 21.1 y no un trámite posterior ([RIRNR 21.1]). -/
theorem sin_acreditacion_no_hay_solicitud (c : Criterios) (d : DatosOpcion46) (acreditado : Bool)
    (h : acreditado = false) : puedeSolicitarElRegimenOpcional c d acreditado = false := by
  unfold puedeSolicitarElRegimenOpcional
  simp [h]

/-- La falta de domicilio acreditado cierra la opción del mismo modo ([RIRNR 21.1]). -/
theorem sin_domicilio_acreditado_no_hay_opcion (c : Criterios) (d : DatosOpcion46)
    (acreditado : Bool) (h : d.domicilioAcreditado = false) :
    puedeSolicitarElRegimenOpcional c d acreditado = false := by
  unfold puedeSolicitarElRegimenOpcional cumpleElRequisitoDeResidencia
  simp [h]

/-- La unidad familiar no puede acogerse si el cónyuge no reside en otro Estado miembro de la Unión
Europea —ni, con la lectura amplia, en el Espacio Económico Europeo con intercambio efectivo—
([RIRNR 21.3.a)]). -/
theorem la_unidad_familiar_exige_la_residencia_del_conyuge (c : Criterios)
    (d : DatosDeUnidadFamiliar)
    (h : cumpleElRequisitoDeResidenciaDeLosDemasMiembros c d.estadoDelConyugeYDemasMiembros =
      false) : puedeSolicitarEnUnidadFamiliar c d = false := by
  unfold puedeSolicitarEnUnidadFamiliar
  simp [h]

/-- En la unidad familiar la solicitud la formulan todos los miembros: la falta de uno cierra el régimen
conjunto ([RIRNR 21.3.c)]). -/
theorem sin_la_solicitud_de_todos_no_hay_opcion_conjunta (c : Criterios)
    (d : DatosDeUnidadFamiliar) (h : d.solicitudFormuladaPorTodosLosMiembros = false) :
    puedeSolicitarEnUnidadFamiliar c d = false := by
  unfold puedeSolicitarEnUnidadFamiliar
  simp [h]

/-- La cuota del régimen opcional no puede exceder de la base liquidable española cuando la cuota líquida
minorada en las deducciones del art. 81 del IRPF no supera la base liquidable, porque entonces el tipo
medio no pasa del 100 por ciento ([RIRNR 22.2.c)], [RIRNR 22.2.d)]). -/
theorem la_cuota_no_excede_la_base_espanola (cuotaLiquidaTotal deducciones baseLiquidable
    baseLiquidableEnEspana : Centimos) (h : cuotaLiquidaTotal - deducciones ≤ baseLiquidable) :
    cuotaDelRegimenOpcional cuotaLiquidaTotal deducciones baseLiquidable baseLiquidableEnEspana ≤
      baseLiquidableEnEspana := by
  unfold cuotaDelRegimenOpcional
  apply aplicarPuntosBasicos_le_importe
  unfold tipoMedioDeGravamenDelRegimenOpcional restarTruncado
  exact el_tipo_medio_no_rebasa_el_cien_por_ciento _ _ h

/-- La devolución del régimen opcional nunca supera lo satisfecho por este Impuesto, sea cual sea la
cuota que resulte ([RIRNR 22.3]). -/
theorem la_devolucion_no_excede_lo_satisfecho (cuota total : Centimos) :
    devolucionDelRegimenOpcional cuota total ≤ total := by
  unfold devolucionDelRegimenOpcional excesoDeLoPagadoSobreLoDebido restarTruncado
  exact Nat.sub_le _ _

/-- Resuelta la solicitud dentro de los seis meses, no hay silencio que interpretar en contra del
contribuyente ([RIRNR 23.4]). -/
theorem resuelta_en_plazo_no_hay_silencio (resueltaDentroDeLosSeisMeses : Bool)
    (h : resueltaDentroDeLosSeisMeses = true) :
    solicitudDesestimadaPorSilencio resueltaDentroDeLosSeisMeses = false := by
  unfold solicitudDesestimadaPorSilencio
  simp [h]

/-- Quien se acoge al régimen opcional no deja de ser contribuyente por este Impuesto: el art. 24 lo
dice expresamente ([RIRNR 24], [TRLIRNR 46.6]). -/
theorem el_regimen_opcional_no_hace_perder_la_condicion :
    laOpcionConservaLaCondicionDeContribuyente = true := rfl

end LeyEspanola.Pruebas.AdversarialesRIRNR
