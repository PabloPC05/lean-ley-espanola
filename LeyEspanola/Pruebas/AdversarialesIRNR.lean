import LeyEspanola.IRNR

/-!
# Pruebas adversariales del IRNR (RDLeg 5/2004)

Casos límite, trampas jurídicas y propiedades de seguridad sobre el módulo
`LeyEspanola/IRNR/NoResidentes.lean`, que formaliza el texto refundido de la Ley del Impuesto sobre la
Renta de no Residentes (BOE-A-2004-4527). Cada caso se escribe contra el texto oficial del BOE, no
contra los `example` del módulo probado: se busca la frontera exacta —el no residente que queda justo
dentro del beneficio y el que queda justo fuera— y la propiedad que debe valer para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.IRNR.Tipos`.

Criterio de las fronteras: el texto usa «más de seis meses», «no exceda de», «al menos», «inferior a»,
«más del 50 por ciento» y «el importe que resulte menor». El límite superior queda dentro del beneficio
cuando el texto dice «al menos» o «no exceda» y fuera cuando dice «más de» o «inferior a». Cada caso
lleva en el comentario la lectura que aplica.

A diferencia de `AdversarialesLGT.lean` y `AdversarialesIRPF.lean`, aquí no hace falta cualificar los
nombres por módulo: el TRLIRNR se formaliza en un único módulo (`NoResidentes`), que se abre entero.

Cobertura: 170 comprobaciones `example ... := by decide` y 21 teoremas de regresión en 12 bloques:

1. Hecho imponible y establecimiento permanente (arts. 12 y 13.1.a): la obra de seis meses exactos frente
   a la de siete, el agente dependiente que basta por sí solo y las instalaciones que no son EP.
2. Rentas exentas (art. 14): matriz-filial del 5 % con el año de mantenimiento y la cláusula antiabuso
   (14.1.h), aeronaves con el 50 % de la distancia en trayectos internacionales (14.1.g), intereses y
   ganancias de bienes muebles de residentes en la Unión Europea y el Espacio Económico Europeo con
   intercambio (14.1.c) y cánones entre sociedades asociadas (14.1.m).
3. Establecimiento permanente: base con compensación de rentas y la imposición complementaria del 19 %
   sobre las cuantías transferidas al extranjero, con las exenciones de la Unión Europea y del convenio
   con reciprocidad (arts. 18, 19.2 y 19.3).
4. Rentas sin establecimiento permanente: la base íntegra del art. 24.1 frente a la deducción de gastos
   del art. 24.6, reservada a los residentes en la Unión Europea y el Espacio Económico Europeo con
   efectivo intercambio y sujeta a acreditación.
5. Tipos de gravamen del art. 25.1: el 24 % general y el 19 % de esos residentes, y la escala de las
   pensiones del 8, 30 y 40 % en sus tres límites.
6. Las dos liquidaciones de extremo a extremo del bloque 6: el mismo rendimiento de 50.000 € liquidado como
   residente en Francia (19 %, base con gastos) y como residente en los Estados Unidos (24 %, base
   íntegra).
7. Retención del 3 % por transmisión de inmuebles sin establecimiento permanente (art. 25.2), los dos
   supuestos en que no procede, la afección del inmueble por el importe menor y la declaración del
   art. 28.3 que esa retención no dispensa.
8. Sujetos obligados a retener (art. 31.1) y rentas sin retención (arts. 30 y 31.4).
9. Gravamen especial del 3 % sobre los inmuebles de entidades no residentes en paraísos fiscales
   (arts. 40 a 45).
10. Opción de tributar por el IRPF para residentes en la Unión Europea y el Espacio Económico Europeo
    (art. 46): el 75 % del trabajo y de las actividades económicas y el 90 % del mínimo personal y
    familiar, ambos con la frontera estricta.
11. Disposición adicional quinta: premios, retención del 20 % y devolución del exceso que resulte del
    convenio.
12. Disposición adicional séptima: reinversión en vivienda habitual sin que decaiga la retención del
    art. 25.2 ni la declaración del art. 28.1.

Lecturas que las pruebas hacen visibles y que no se corrigen aquí, porque exigirían editar el módulo
probado:

* El campo `DatosDeclaracion28.sePracticoRetencionOIngresoACuenta` se refiere, como dice su docstring, a
  la retención del art. 31, y el art. 28.3 sólo dispensa de declarar por esa retención («a que se refiere
  el artículo 31»). La retención del 3 % del art. 25.2 es un pago a cuenta distinto y no dispensa: por eso
  el caso de la venta de 300.000 € se escribe con ese dato en `false`. El módulo no modela la retención
  del art. 25.2 como un dato de la declaración, de modo que la dispensa se aplica a cualquier renta
  marcada, y es el comentario del campo, no una comprobación, lo que distingue una retención de otra.
* El art. 31.1.b) exige que la persona física que satisface la renta «realice actividades económicas». El
  módulo lo resuelve en el nombre del constructor (`personaFisicaResidenteConActividadEconomica`), sin un
  dato que compruebe la actividad: el particular que alquila una vivienda no es sujeto obligado porque no
  hay constructor que lo represente, y eso no es una proposición demostrable sobre el tipo, sino una
  lectura de la enumeración. El teorema `solo_las_misiones_no_retienen` prueba, eso sí, que la obligación
  no tiene más excepción que la de las misiones diplomáticas y oficinas consulares.
* `DatosExencion.perceptorPersonaFisica` no interviene en la letra c) del art. 14.1: el texto no distingue
  entre personas físicas y entidades, y las pruebas lo confirman con las dos formas.
-/

namespace LeyEspanola.Pruebas.AdversarialesIRNR

open LeyEspanola IRNR
open LeyEspanola.IRNR.NoResidentes

/-! ## Bloque 1: hecho imponible y establecimiento permanente (arts. 12 y 13.1.a) -/

/-- [TRLIRNR 13.1.a] Una obra de construcción, instalación o montaje de seis meses exactos **no** es
establecimiento permanente: el precepto exige que su duración «exceda de seis meses», de modo que el límite
queda fuera del supuesto. -/
example :
    constituyeEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 6 = false := by decide

/-- [TRLIRNR 13.1.a] Con siete meses ya se excede el plazo y la obra sí es establecimiento permanente.
Frontera inferior. -/
example :
    constituyeEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 7 = true := by decide

/-- [TRLIRNR 13.1.a] Una obra de duración cero no es establecimiento permanente: el plazo no se alcanza
nunca por defecto, sólo por exceso. -/
example :
    constituyeEstablecimientoPermanente .obraDeConstruccionInstalacionOMontaje 0 = false := by decide

/-- [TRLIRNR 13.1.a] El plazo de seis meses sólo se exige a las obras: una oficina lo es desde el primer
día, sin duración mínima. -/
example : constituyeEstablecimientoPermanente .oficina 0 = true := by decide

/-- [TRLIRNR 13.1.a] La obra de construcción, instalación o montaje es el único lugar de trabajo sujeto al
plazo de seis meses. -/
example : requierePlazoDeSeisMeses .obraDeConstruccionInstalacionOMontaje = true := by decide

/-- [TRLIRNR 13.1.a] Un pozo de petróleo o de gas no está sujeto al plazo de seis meses. -/
example : requierePlazoDeSeisMeses .pozoDePetroleoOGas = false := by decide

/-- [TRLIRNR 13.1.a] El plazo del texto son seis meses. -/
example : plazoDeLaObraEnMeses = 6 := by decide

/-- [TRLIRNR 13.1.a] Con instalaciones de forma continuada, la obra de seis meses exactos no llega a ser
establecimiento permanente: el plazo se cuenta en meses completos y el día 183 de la obra de medio año no
añade nada. -/
example :
    ¬ TieneEstablecimientoPermanente
      { instalacionesDeFormaContinuadaOHabitual := true,
        lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := 6 } := by
  decide

/-- [TRLIRNR 13.1.a] La misma obra de siete meses sí lo es. -/
example :
    TieneEstablecimientoPermanente
      { instalacionesDeFormaContinuadaOHabitual := true,
        lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := 7 } := by
  decide

/-- [TRLIRNR 13.1.a] El agente autorizado para contratar con habitualidad es establecimiento permanente
por sí solo, sin instalaciones y sin obra. -/
example :
    TieneEstablecimientoPermanente { agenteAutorizadoParaContratarConHabitualidad := true } := by
  decide

/-- [TRLIRNR 13.1.a] Una sucursal sin instalaciones ni lugares de trabajo usados de forma continuada o
habitual no es establecimiento permanente: el precepto exige disponer de ellos de forma continuada o
habitual, y el título de sucursal no basta. -/
example : ¬ TieneEstablecimientoPermanente { lugar := .sucursal } := by decide

/-- [TRLIRNR 13.1.a] Una mina con instalaciones de forma continuada es establecimiento permanente aunque no
haya duración declarada: no está sujeta al plazo de seis meses. -/
example :
    TieneEstablecimientoPermanente
      { instalacionesDeFormaContinuadaOHabitual := true, lugar := .mina,
        duracionDeLaObraEnMeses := 0 } := by
  decide

/-- [TRLIRNR 12.3] La renta sujeta al Impuesto sobre Sucesiones y Donaciones no está sujeta a este
impuesto. -/
example : ¬ Sujeta { sujetaAlImpuestoSobreSucesionesYDonaciones := true } := by decide

/-! ## Bloque 2: rentas exentas (art. 14) -/

/-- [TRLIRNR 14.1.h] La matriz alemana con exactamente el 5 % del capital, mantenido el año anterior, sobre
una filial que no se liquida: exención completa. -/
def matrizFilialAlemana : DatosExencion where
  clase := .dividendoMatrizFilial
  estado := { zona := .unionEuropea }
  sujetasYNoExentas := true
  formaDelAnexo := true
  participacion := 500
  mantenimientoDuranteUnAnio := true

example : Exenta matrizFilialAlemana := by decide

/-- [TRLIRNR 14.1.h] El 4,99 % no alcanza el 5 % exigido: la exención se pierde por un punto básico. -/
example : ¬ Exenta { matrizFilialAlemana with participacion := 499 } := by decide

/-- [TRLIRNR 14.1.h] El 100 % sí lo alcanza: el texto dice «al menos el 5 por ciento», no exactamente. -/
example : Exenta { matrizFilialAlemana with participacion := 10000 } := by decide

/-- [TRLIRNR 14.1.h].1.ª] Sin el año de mantenimiento no hay exención, aunque la participación sea plena. -/
example : ¬ Exenta { matrizFilialAlemana with mantenimientoDuranteUnAnio := false } := by decide

/-- [TRLIRNR 14.1.h] Cláusula antiabuso: si la mayoría de los derechos de voto está en manos de residentes
fuera de la Unión Europea y del Espacio Económico Europeo, la exención se pierde. -/
example :
    ¬ Exenta { matrizFilialAlemana with mayoriaDeDerechosDeVotoFueraDeLaUEOEEE := true } := by
  decide

/-- [TRLIRNR 14.1.h] Pero la misma estructura se salva si responde a motivos económicos válidos y razones
empresariales sustantivas. -/
example :
    Exenta
      { matrizFilialAlemana with
          mayoriaDeDerechosDeVotoFueraDeLaUEOEEE := true,
          motivosEconomicosValidos := true } := by
  decide

/-- [TRLIRNR 14.1.h] párrafo final, [TRLIRNR 14.1.c] párrafo segundo: el Espacio Económico Europeo entra
sólo con efectivo intercambio de información tributaria. -/
example :
    Exenta
      { matrizFilialAlemana with
        estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } := by
  decide

/-- [TRLIRNR 14.1.h] Sin ese intercambio efectivo, el mismo dividendo noruego no está exento. -/
example :
    ¬ Exenta { matrizFilialAlemana with estado := { zona := .espacioEconomicoEuropeo } } := by
  decide

/-- [TRLIRNR 14.1.h] Un residente en los Estados Unidos no goza de la exención matriz-filial. -/
example : ¬ Exenta { matrizFilialAlemana with estado := { zona := .tercerEstado } } := by decide

/-- [TRLIRNR 14.1.h].2.º] La distribución acordada en la liquidación de la filial nunca está exenta. -/
example :
    ¬ Exenta { matrizFilialAlemana with esConsecuenciaDeLaLiquidacionDeLaFilial := true } := by
  decide

/-- [TRLIRNR 14.2] Ni cuando la matriz está situada en un paraíso fiscal. -/
example :
    ¬ Exenta { matrizFilialAlemana with matrizOEstablecimientoEnParaisoFiscal := true } := by
  decide

/-- [TRLIRNR 14.1.h] La exención exige que ambas sociedades estén sujetas y no exentas por alguno de los
tributos de la Directiva 2011/96/UE. -/
example : ¬ Exenta { matrizFilialAlemana with sujetasYNoExentas := false } := by decide

/-- [TRLIRNR 14.1.h].3.º] Y que revistan una forma del anexo de la Directiva. -/
example : ¬ Exenta { matrizFilialAlemana with formaDelAnexo := false } := by decide

/-- [TRLIRNR 14.1.g] Una aeronave con el 50,01 % de la distancia recorrida en trayectos internacionales
está exenta aunque el arrendatario no la dedique a la navegación aérea internacional. -/
example :
    Exenta
      { clase := .contenedoresBuquesYAeronavesACascoDesnudo, esAeronave := true,
        utilizadoEnNavegacionInternacional := false,
        utilizacionInternacionalDeLaAeronave := 5001 } := by
  decide

/-- [TRLIRNR 14.1.g] Con exactamente el 50 % no hay exención: el texto dice «más del 50 por ciento» de la
distancia total. -/
example :
    ¬ Exenta
      { clase := .contenedoresBuquesYAeronavesACascoDesnudo, esAeronave := true,
        utilizadoEnNavegacionInternacional := false,
        utilizacionInternacionalDeLaAeronave := 5000 } := by
  decide

/-- [TRLIRNR 14.1.g] El umbral del 50 % es sólo de las aeronaves: un buque dedicado a la navegación
internacional está exento aunque su utilización «internacional» sea mínima. -/
example :
    Exenta
      { clase := .contenedoresBuquesYAeronavesACascoDesnudo, esAeronave := false,
        utilizadoEnNavegacionInternacional := true,
        utilizacionInternacionalDeLaAeronave := 1000 } := by
  decide

/-- [TRLIRNR 14.1.g] La cesión tiene que ser a casco desnudo: con tripulación y equipo no hay exención. -/
example :
    ¬ Exenta
      { clase := .contenedoresBuquesYAeronavesACascoDesnudo, aCascoDesnudo := false,
        utilizadoEnNavegacionInternacional := true } := by
  decide

/-- [TRLIRNR 14.1.c] Los intereses percibidos por un residente en otro Estado miembro están exentos. -/
example : Exenta { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea } } := by
  decide

/-- [TRLIRNR 14.1.c] Los mismos intereses cobrados por un residente en los Estados Unidos no lo están. -/
example : ¬ Exenta { clase := .interesesDelArt252LIRPF, estado := { zona := .tercerEstado } } := by
  decide

/-- [TRLIRNR 14.1.c] Ni los de un residente en Islandia, que es del Espacio Económico Europeo pero sin
efectivo intercambio de información en el dato. -/
example :
    ¬ Exenta { clase := .interesesDelArt252LIRPF, estado := { zona := .espacioEconomicoEuropeo } } := by
  decide

/-- [TRLIRNR 14.1.c] Con ese intercambio efectivo, los intereses islandeses sí están exentos. -/
example :
    Exenta
      { clase := .interesesDelArt252LIRPF,
        estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } := by
  decide

/-- [TRLIRNR 14.2] La exención de la letra c) nunca ampara los intereses obtenidos a través de un paraíso
fiscal, aunque el perceptor resida en la Unión Europea. -/
example :
    ¬ Exenta
      { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea },
        aTravesDeParaisoFiscal := true } := by
  decide

/-- [TRLIRNR 14.1.c] [TRLIRNR 15.1] Los intereses imputables a un establecimiento permanente en España no
gozan de la exención: tributan por el capítulo III. -/
example :
    ¬ Exenta
      { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea },
        sinEstablecimientoPermanente := false } := by
  decide

/-- [TRLIRNR 14.1.c] La ganancia patrimonial de un bien mueble de una persona física residente en la Unión
Europea está exenta. -/
example :
    Exenta
      { clase := .gananciaDeBienMueble, estado := { zona := .unionEuropea },
        perceptorPersonaFisica := true } := by
  decide

/-- [TRLIRNR 14.1.c] párrafo segundo: una entidad no residente en España sí goza de la exención por una
ganancia de bien mueble cuando la transmisión cumple los requisitos del art. 21 del texto refundido del
Impuesto sobre Sociedades. -/
example :
    Exenta
      { clase := .gananciaDeBienMueble, estado := { zona := .unionEuropea },
        cumpleRequisitosDelArt21LIS := true } := by
  decide

/-- [TRLIRNR 14.1.c] párrafo segundo: la exención no alcanza a las acciones de una entidad cuyo activo sea
principalmente inmobiliario en España. -/
example :
    ¬ Exenta
      { clase := .gananciaDeBienMueble, estado := { zona := .unionEuropea },
        activoPrincipalmenteInmueblesEspanoles := true } := by
  decide

/-- [TRLIRNR 14.1.c] párrafo segundo: tampoco a la persona física que participó al menos en el 25 % en los
doce meses anteriores. -/
example :
    ¬ Exenta
      { clase := .gananciaDeBienMueble, estado := { zona := .unionEuropea },
        perceptorPersonaFisica := true, participoAlMenosElVeinticincoPorCiento := true } := by
  decide

/-- [TRLIRNR 14.1.c] párrafo segundo: ni a la entidad cuya transmisión no cumple el art. 21 del texto
refundido del Impuesto sobre Sociedades. -/
example :
    ¬ Exenta
      { clase := .gananciaDeBienMueble, estado := { zona := .unionEuropea },
        perceptorPersonaFisica := false, cumpleRequisitosDelArt21LIS := false } := by
  decide

/-- [TRLIRNR 14.1.d] La Deuda Pública está exenta sin exigir residencia en la Unión Europea: también para un
residente en los Estados Unidos. -/
example : Exenta { clase := .deudaPublica, estado := { zona := .tercerEstado } } := by decide

/-- [TRLIRNR 14.1.m] Los cánones entre sociedades asociadas con exactamente el 25 % del capital, del mismo
Estado miembro y percibidos en propio beneficio: exentos. -/
def canonesAsociadas : DatosExencion where
  clase := .canonesEntreSociedadesAsociadas
  sociedadesAsociadas := true
  participacion := 2500
  mantenimientoDuranteUnAnio := true
  sujetasYNoExentas := true
  formaDelAnexo := true
  residentesFiscalesEnLaUEYNoDeUnTercerEstado := true
  recibeEnPropioBeneficio := true

example : Exenta canonesAsociadas := by decide

/-- [TRLIRNR 14.1.m].4.º] El 24,99 % no llega al 25 % de participación exigido entre sociedades asociadas. -/
example : ¬ Exenta { canonesAsociadas with participacion := 2499 } := by decide

/-! ## Bloque 3: establecimiento permanente y la imposición complementaria del 19 % (arts. 18 y 19) -/

/-- [TRLIRNR 15.1] Con establecimiento permanente las rentas se suman con signo: 100.000 € de beneficio y
30.000 € de pérdida dan una base de 70.000 €. -/
example :
    baseImponibleConEP [(euros 100000 : Saldo), -(euros 30000 : Saldo)] =
      (euros 70000 : Saldo) := by
  decide

/-- [TRLIRNR 19.1] Al establecimiento permanente se le aplica el tipo del Impuesto sobre Sociedades: con el
25 % y una base de 100.000 €, la cuota íntegra son 25.000 €. -/
example : cuotaIntegraDelEP (euros 100000) 2500 = euros 25000 := by decide

/-- [TRLIRNR 19.2] El tipo de la imposición complementaria es el 19 por ciento. -/
example : tipoDeLaImposicionComplementaria = 1900 := by decide

/-- [TRLIRNR 19.2] Una sociedad estadounidense transfiere 100.000 € a su casa central: 19.000 € de
imposición complementaria. -/
example : imposicionComplementariaAOIngresar { cuantiasTransferidas := euros 100000 } = euros 19000 := by
  decide

/-- [TRLIRNR 19.3.a] La entidad residente en otro Estado miembro de la Unión Europea no la soporta. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 100000, estado := { zona := .unionEuropea } } = 0 := by
  decide

/-- [TRLIRNR 19.3.a] Salvo que resida en un paraíso fiscal: entonces vuelve a ser exigible. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 100000,
        estado := { zona := .unionEuropea, paraisoFiscal := true } } = euros 19000 := by
  decide

/-- [TRLIRNR 19.3.b] Con convenio para evitar la doble imposición y tratamiento recíproco, no se exige. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 100000,
        estado := { convenioDobleImposicion := true, tratamientoReciproco := true } } = 0 := by
  decide

/-- [TRLIRNR 19.3.b] El convenio no basta sin tratamiento recíproco: sin él, los 100.000 € soportan los
19.000 €. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 100000,
        estado := { convenioDobleImposicion := true, tratamientoReciproco := false } } =
      euros 19000 := by
  decide

/-- [TRLIRNR 19.3.b] Ni si el propio convenio establece otra cosa. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 100000,
        estado :=
          { convenioDobleImposicion := true, tratamientoReciproco := true,
            elConvenioEstableceOtraCosa := true } } = euros 19000 := by
  decide

/-- [TRLIRNR 19.2] La lectura literal suma a las cuantías transferidas los pagos del art. 18.1.a) no
deducibles: 400.000 € transferidos más 100.000 € de cánones no deducibles son 500.000 € y 95.000 € de
cuota. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 400000, pagosDelArt181aNoDeducibles := euros 100000 } =
      euros 95000 := by
  decide

/-- [TRLIRNR 19.2] La lectura restrictiva grava sólo esos pagos no deducibles: 100.000 € y 19.000 € de
cuota. -/
example :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := euros 400000, pagosDelArt181aNoDeducibles := euros 100000 }
      { soloPagosNoDeducibles := true } = euros 19000 := by
  decide

/-- [TRLIRNR 19.2] Los pagos del art. 18.1.a) no deducibles tributan por sí solos cuando no hubo
transferencias. -/
example :
    cuotaDeLaImposicionComplementaria { pagosDelArt181aNoDeducibles := euros 100000 } =
      euros 19000 := by
  decide

/-- [TRLIRNR 19.4] Las deducciones no se trasladan de un establecimiento permanente a otro. -/
example : sonTrasladablesLasDeduccionesEntreEstablecimientos = false := by decide

/-- [TRLIRNR 19.4] Cuota líquida: 25.000 € menos 5.000 € de bonificaciones y 3.000 € de deducciones. -/
example : cuotaLiquidaDelEP (euros 25000) (euros 5000) (euros 3000) = euros 17000 := by decide

/-- [TRLIRNR 19.4] La cuota líquida no puede ser negativa: bonificaciones y deducciones superiores a la
cuota íntegra dan cero, no un saldo a devolver por esa vía. -/
example : cuotaLiquidaDelEP (euros 25000) (euros 30000) (euros 3000) = 0 := by decide

/-! ## Bloque 4: base imponible de las rentas sin establecimiento permanente (art. 24) -/

/-- [TRLIRNR 24.1] Con carácter general la base es el importe íntegro: 50.000 € de rendimiento con 10.000 €
de gastos de personal y 5.000 € de otros gastos siguen dando 50.000 €. -/
example :
    baseImponibleIntegra
      { importeIntegro := euros 50000, gastosDePersonal := euros 10000,
        otrosGastos := euros 5000 } = euros 50000 := by
  decide

/-- [TRLIRNR 24.2] En las obras y servicios sólo se restan los tres gastos de la letra: 100.000 € menos
20.000 de personal, 5.000 de materiales y 3.000 de suministros dan 72.000 €; los 9.000 € de otros gastos
no se deducen. -/
example :
    baseImponibleDeServiciosYObras
      { importeIntegro := euros 100000, gastosDePersonal := euros 20000,
        aprovisionamientoDeMateriales := euros 5000, suministros := euros 3000,
        otrosGastos := euros 9000 } = euros 72000 := by
  decide

/-- [TRLIRNR 24.3] En el reaseguro la base son las primas cedidas al reasegurador no residente. -/
example :
    baseImponibleDelReaseguro { importeIntegro := euros 100000, primasCedidas := euros 30000 } =
      euros 30000 := by
  decide

/-- [TRLIRNR 24.6] El residente en otro Estado miembro que acredita la relación directa de sus gastos de
personal deduce los 3.000 € del IRPF. -/
example :
    gastosDeduciblesDel246
      { estado := { zona := .unionEuropea }, gastosAcreditadosComoDirectamenteRelacionados := true,
        gastosDelIRPF := euros 3000 } = euros 3000 := by
  decide

/-- [TRLIRNR 24.1] El residente en los Estados Unidos no deduce nada, ni acreditando los gastos: la regla
del art. 24.6 es sólo para la Unión Europea y el Espacio Económico Europeo con intercambio. -/
example :
    gastosDeduciblesDel246
      { estado := { zona := .tercerEstado }, gastosAcreditadosComoDirectamenteRelacionados := true,
        gastosDelIRPF := euros 3000 } = 0 := by
  decide

/-- [TRLIRNR 24.6].1.ª] El residente europeo tampoco deduce si no acredita el vínculo económico directo e
indisociable con la actividad realizada en España. -/
example :
    gastosDeduciblesDel246
      { estado := { zona := .unionEuropea }, gastosAcreditadosComoDirectamenteRelacionados := false,
        gastosDelIRPF := euros 3000 } = 0 := by
  decide

/-- [TRLIRNR 24.6] El residente en el Espacio Económico Europeo con efectivo intercambio sí deduce. -/
example :
    gastosDeduciblesDel246
      { estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true },
        gastosAcreditadosComoDirectamenteRelacionados := true, gastosDelIRPF := euros 3000 } =
      euros 3000 := by
  decide

/-- [TRLIRNR 24.6].1.ª.b)] Si el perceptor es una entidad, los gastos son los de la Ley del Impuesto sobre
Sociedades, no los del IRPF. -/
example :
    gastosDeduciblesDel246
      { estado := { zona := .unionEuropea }, gastosAcreditadosComoDirectamenteRelacionados := true,
        perceptorPersonaFisica := false, gastosDelIRPF := euros 3000,
        gastosDelImpuestoSobreSociedades := euros 7000 } = euros 7000 := by
  decide

/-- [TRLIRNR 24.6] La base del residente europeo que acredita 3.000 € de gastos es 47.000 €. -/
example :
    baseImponibleConDeduccionDeGastos
      { importeIntegro := euros 50000, estado := { zona := .unionEuropea },
        gastosAcreditadosComoDirectamenteRelacionados := true, gastosDelIRPF := euros 3000 } =
      (euros 47000 : Saldo) := by
  decide

/-- [TRLIRNR 24.1] La del residente en los Estados Unidos, con los mismos gastos, sigue siendo 50.000 €. -/
example :
    baseImponibleConDeduccionDeGastos
      { importeIntegro := euros 50000, estado := { zona := .tercerEstado },
        gastosAcreditadosComoDirectamenteRelacionados := true, gastosDelIRPF := euros 3000 } =
      (euros 50000 : Saldo) := by
  decide

/-- [TRLIRNR 24.4] La ganancia patrimonial es la diferencia entre transmisión y adquisición: 200.000 €
menos 150.000 €. -/
example :
    baseImponibleDeLaGananciaPatrimonial
      { valorDeTransmision := euros 200000, valorDeAdquisicion := euros 150000 } =
      (euros 50000 : Saldo) := by
  decide

/-- [TRLIRNR 24.5] La renta imputada entra por el importe que resulte del art. 87 del texto refundido del
IRPF, sin más. -/
example :
    baseImponibleDeLaRentaImputada { rentaImputadaSegunElArt87LIRPF := euros 2000 } = euros 2000 := by
  decide

/-! ## Bloque 5: tipos de gravamen de las rentas sin establecimiento permanente (art. 25.1) -/

/-- [TRLIRNR 25.1.a] El tipo general es el 24 por ciento. -/
example : tipoDeGravamen {} = some 2400 := by decide

/-- [TRLIRNR 25.1.a] El 19 por ciento para el residente en otro Estado miembro de la Unión Europea. -/
example : tipoDeGravamen { estado := { zona := .unionEuropea } } = some 1900 := by decide

/-- [TRLIRNR 25.1.a] Un residente en el Espacio Económico Europeo sin efectivo intercambio tributario
soporta el tipo general. -/
example : tipoDeGravamen { estado := { zona := .espacioEconomicoEuropeo } } = some 2400 := by decide

/-- [TRLIRNR 25.1.a] Con ese intercambio, el tipo reducido. -/
example :
    tipoDeGravamen { estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } } =
      some 1900 := by
  decide

/-- [TRLIRNR 25.1.a] 100.000 € al 24 % son 24.000 €. -/
example : cuotaSinEstablecimientoPermanente {} (euros 100000) = euros 24000 := by decide

/-- [TRLIRNR 25.1.a] Los mismos 100.000 € al 19 % son 19.000 €. -/
example :
    cuotaSinEstablecimientoPermanente { estado := { zona := .unionEuropea } } (euros 100000) =
      euros 19000 := by
  decide

/-- [TRLIRNR 25.1.b] La escala de las pensiones arranca al 8 %: 10.000 € dan 800 €. -/
example : cuotaDeLaPension (euros 10000) = euros 800 := by decide

/-- [TRLIRNR 25.1.b] El primer límite de la tabla: 12.000 € dan 960 €. -/
example : cuotaDeLaPension (euros 12000) = euros 960 := by decide

/-- [TRLIRNR 25.1.b] Entre 12.000 y 18.700 € se aplica el 30 % al exceso: 15.000 € dan 960 + 900. -/
example : cuotaDeLaPension (euros 15000) = euros 1860 := by decide

/-- [TRLIRNR 25.1.b] El segundo límite de la tabla: 18.700 € dan 2.970 €. -/
example : cuotaDeLaPension (euros 18700) = euros 2970 := by decide

/-- [TRLIRNR 25.1.b] Una pensión de 20.000 € tributa 3.490 €: 2.970 más el 40 % de los 1.300 restantes. -/
example : cuotaDeLaPension (euros 20000) = euros 3490 := by decide

/-- [TRLIRNR 25.1.b] Y una de 25.000 €, 2.970 más el 40 % de 6.300 = 5.490 €. -/
example : cuotaDeLaPension (euros 25000) = euros 5490 := by decide

/-- [TRLIRNR 25.1.b] Las pensiones se gravan por escala: no tienen un tipo único. -/
example : tipoDeGravamen { clase := .pension } = none := by decide

/-- [TRLIRNR 25.1.b] La cuota de la pensión de 20.000 € sale por la escala, no por un tipo plano. -/
example :
    cuotaSinEstablecimientoPermanente { clase := .pension } (euros 20000) = euros 3490 := by
  decide

/-- [TRLIRNR 25.1.a] y b)] Con el criterio adoptado por defecto, la residencia en la Unión Europea no
desplaza la escala de las pensiones: el pensionista francés tributa igual que el estadounidense. -/
example :
    cuotaSinEstablecimientoPermanente { clase := .pension, estado := { zona := .unionEuropea } }
      (euros 20000) = euros 3490 := by
  decide

/-- [TRLIRNR 25.1.f] Dividendos, intereses y ganancias patrimoniales tributan al 19 %. -/
example :
    cuotaSinEstablecimientoPermanente { clase := .dividendosInteresesYGanancias } (euros 10000) =
      euros 1900 := by
  decide

/-- [TRLIRNR 25.1.g] El trabajo de temporada de personas físicas no residentes, al 2 %. -/
example :
    cuotaSinEstablecimientoPermanente { clase := .trabajoDeTemporada } (euros 10000) = euros 200 := by
  decide

/-- [TRLIRNR 25.1.d] El reaseguro, al 1,5 por ciento. -/
example : cuotaSinEstablecimientoPermanente { clase := .reaseguro } (euros 10000) = euros 150 := by
  decide

/-! ## Bloque 6: la misma renta en manos de un residente europeo y de un residente estadounidense -/

/-- [TRLIRNR 24.6] [TRLIRNR 25.1.a] Extremo a extremo europeo: 50.000 € de rendimiento, 3.000 € de gastos
acreditados y residencia en Francia dan una base de 47.000 € y una cuota de 8.930 € al 19 %. -/
example :
    cuotaSinEstablecimientoPermanente { estado := { zona := .unionEuropea } }
        ((baseImponibleConDeduccionDeGastos
            { importeIntegro := euros 50000, estado := { zona := .unionEuropea },
              gastosAcreditadosComoDirectamenteRelacionados := true,
              gastosDelIRPF := euros 3000 }).toNat) =
      euros 8930 := by
  decide

/-- [TRLIRNR 24.1] [TRLIRNR 25.1.a] Extremo a extremo del tercer Estado: los mismos 50.000 € y los mismos
3.000 € de gastos, con residencia en los Estados Unidos, dan una base íntegra de 50.000 € y una cuota de
12.000 € al 24 %. Misma renta, 3.070 € más de impuesto. -/
example :
    cuotaSinEstablecimientoPermanente { estado := { zona := .tercerEstado } }
        ((baseImponibleConDeduccionDeGastos
            { importeIntegro := euros 50000, estado := { zona := .tercerEstado },
              gastosAcreditadosComoDirectamenteRelacionados := true,
              gastosDelIRPF := euros 3000 }).toNat) =
      euros 12000 := by
  decide

/-! ## Bloque 7: retención del 3 % en la transmisión de inmuebles (arts. 25.2 y 28.3) -/

/-- [TRLIRNR 25.2] El adquirente de un inmueble de 300.000 € vendido por un no residente sin
establecimiento permanente retiene 9.000 €. -/
example : retencionPorTransmisionDeInmueble (euros 300000) false = euros 9000 := by decide

/-- [TRLIRNR 25.2] párrafo segundo: no procede el ingreso a cuenta en la aportación de inmuebles a la
constitución o aumento de capitales de sociedades residentes. -/
example : retencionPorTransmisionDeInmueble (euros 300000) true = 0 := by decide

/-- [TRLIRNR 25.2] párrafo primero: con establecimiento permanente no hay retención, sea cual sea la
contraprestación. -/
example : retencionPorTransmisionDeInmueble (euros 300000) false false = 0 := by decide

/-- [TRLIRNR 25.2] Sobre 50.000 € la retención son 1.500 €. -/
example : retencionPorTransmisionDeInmueble (euros 50000) false = euros 1500 := by decide

/-- [TRLIRNR 25.2] El tipo de la retención es el 3 por ciento. -/
example : tipoDeRetencionPorTransmisionDeInmueble = 300 := by decide

/-- [TRLIRNR 25.2] párrafo tercero: si la retención de 9.000 € no se ingresa y el impuesto correspondiente
es de 12.000 €, el inmueble queda afecto por 9.000 €. -/
example : importeAfectoAlPago (euros 9000) (euros 12000) = euros 9000 := by decide

/-- [TRLIRNR 25.2] Si el impuesto es de 5.000 €, la afección baja a 5.000 €: es el importe **menor**. -/
example : importeAfectoAlPago (euros 9000) (euros 5000) = euros 5000 := by decide

/-- [TRLIRNR 25.2] Con importes iguales, la afección es ese importe. -/
example : importeAfectoAlPago (euros 9000) (euros 9000) = euros 9000 := by decide

/-- [TRLIRNR 28.1] Sin retención del art. 31 hay que declarar, aunque se haya soportado la retención del
3 % del art. 25.2. -/
example : debePresentarDeclaracion { sePracticoRetencionOIngresoACuenta := false } = true := by
  decide

/-- [TRLIRNR 28.3] Con la retención del art. 31 practicada no se declara. -/
example : debePresentarDeclaracion { sePracticoRetencionOIngresoACuenta := true } = false := by decide

/-- [TRLIRNR 28.3] La única excepción: el reembolso de participaciones en fondos de inversión con retención
inferior a la cuota. -/
example :
    debePresentarDeclaracion
      { sePracticoRetencionOIngresoACuenta := true,
        esReembolsoDeParticipacionesEnFondosDeInversion := true,
        laRetencionFueInferiorALaCuota := true } = true := by
  decide

/-- [TRLIRNR 31.6] La retención del art. 31 no sustituye a la del art. 25.2: ambas conviven sobre la misma
transmisión. -/
example : laRetencionDel31SustituyeALaDel252 = false := by decide

/-! ## Bloque 8: obligados a retener y rentas sin retención (arts. 30 y 31) -/

/-- [TRLIRNR 31.1.a] Las entidades residentes en España retienen. -/
example : obligadoARetenerEIngresarACuenta .entidadResidente = true := by decide

/-- [TRLIRNR 31.1.b] La persona física residente que realiza actividades económicas también, pero sólo por
las rentas que satisface en el ejercicio de aquéllas. -/
example : obligadoARetenerEIngresarACuenta .personaFisicaResidenteConActividadEconomica = true := by
  decide

/-- [TRLIRNR 31.1.c] El contribuyente con establecimiento permanente retiene por las rentas que satisface. -/
example : obligadoARetenerEIngresarACuenta .contribuyenteConEstablecimientoPermanente = true := by
  decide

/-- [TRLIRNR 31.1] «En ningún caso» retienen las misiones diplomáticas y oficinas consulares en España de
Estados extranjeros. -/
example : obligadoARetenerEIngresarACuenta .misionDiplomaticaUOficinaConsular = false := by decide

/-- [TRLIRNR 31.1.e] Las aseguradoras del Espacio Económico Europeo en libre prestación sí retienen por las
operaciones realizadas en España. -/
example : obligadoARetenerEIngresarACuenta .aseguradoraEEELibrePrestacion = true := by decide

/-- [TRLIRNR 30] El contribuyente sin establecimiento permanente retiene por los rendimientos del trabajo que
satisface. -/
example : debeRetenerComoContribuyenteSinEP .rendimientosDelTrabajo = true := by decide

/-- [TRLIRNR 30] Y por los demás rendimientos sometidos a retención que sean gasto deducible de las rentas
del art. 24.2. -/
example : debeRetenerComoContribuyenteSinEP .otrosRendimientosGastoDeducibleDel242 = true := by decide

/-- [TRLIRNR 30] Pero no por cualquier otro rendimiento. -/
example : debeRetenerComoContribuyenteSinEP .otro = false := by decide

/-- [TRLIRNR 31.2] La retención se calcula con las reglas generales. -/
example : seAplicaEnLaRetencion .reglasGenerales = true := by decide

/-- [TRLIRNR 31.2] Pero «sin tener en consideración lo dispuesto en los artículos 24.2, 24.6, 26 y 44»: los
gastos que el residente europeo deduce en su declaración no juegan en la retención que le practican. -/
example : seAplicaEnLaRetencion .art246 = false := by decide

/-- [TRLIRNR 31.4.a] No procede retención sobre las rentas exentas del art. 14. -/
example : noProcedeRetencion .exentaDelArt14 = true := by decide

/-- [TRLIRNR 31.4.a] párrafo segundo: los dividendos de los fondos de pensiones del art. 14.1.k) sí soportan
retención aunque estén exentos. -/
example : noProcedeRetencion .dividendoDeFondoDePensionesDel14_1k = false := by decide

/-- [TRLIRNR 31.3] El incumplimiento de la obligación de retener no excusa del ingreso en el Tesoro. -/
example : elIncumplimientoExcusaElIngreso = false := by decide

/-! ## Bloque 9: gravamen especial del 3 % sobre bienes inmuebles (arts. 40 a 45) -/

/-- [TRLIRNR 40] La entidad residente en un paraíso fiscal con inmuebles en España está sujeta. -/
example :
    sujetoAlGravamenEspecial
      { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true } = true := by
  decide

/-- [TRLIRNR 40] Una sociedad alemana con los mismos inmuebles no está sujeta: el gravamen es sólo de las
entidades residentes en paraísos fiscales. -/
example : sujetoAlGravamenEspecial { propietariaOPoseedoraDeInmuebles := true } = false := by decide

/-- [TRLIRNR 40] Basta poseer derechos reales de goce o disfrute, sin ser propietario. -/
example :
    sujetoAlGravamenEspecial
      { residenteEnParaisoFiscal := true, poseeDerechosRealesDeGoce := true } = true := by
  decide

/-- [TRLIRNR 42] La exención de los Estados e instituciones públicas extranjeras y organismos
internacionales. -/
example :
    exigibleElGravamenEspecial
      { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true,
        esEstadoInstitucionPublicaUOrganismoInternacional := true } = false := by
  decide

/-- [TRLIRNR 42] La de las entidades que desarrollan en España explotaciones económicas diferenciables de la
simple tenencia o arrendamiento. -/
example :
    exigibleElGravamenEspecial
      { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true,
        explotacionDiferenciableDeLaSimpleTenencia := true } = false := by
  decide

/-- [TRLIRNR 42] La de las sociedades que cotizan en mercados secundarios de valores oficialmente
reconocidos. -/
example :
    exigibleElGravamenEspecial
      { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true,
        cotizaEnMercadosSecundariosOficiales := true } = false := by
  decide

/-- [TRLIRNR 41.1] Sin exención, el gravamen se exige. -/
example :
    exigibleElGravamenEspecial
      { residenteEnParaisoFiscal := true, propietariaOPoseedoraDeInmuebles := true } = true := by
  decide

/-- [TRLIRNR 41.1] La base es el valor catastral: 100.000 €. -/
example : baseImponibleDelGravamenEspecial { valorCatastral := euros 100000 } = euros 100000 := by
  decide

/-- [TRLIRNR 41.2] Si no existe valor catastral, la base es el valor determinado conforme al Impuesto sobre
el Patrimonio: 120.000 €, y no los 100.000 € catastrales que no existen. -/
example :
    baseImponibleDelGravamenEspecial
      { existeValorCatastral := false, valorCatastral := euros 100000,
        valorSegunElImpuestoSobreElPatrimonio := euros 120000 } = euros 120000 := by
  decide

/-- [TRLIRNR 41.2] Cuando la titularidad es compartida, la base es la parte que corresponde a la entidad: el
50 % de 100.000 € son 50.000 €. -/
example :
    baseImponibleDelGravamenEspecial
      { valorCatastral := euros 100000, parteEnLaTitularidad := 5000 } = euros 50000 := by
  decide

/-- [TRLIRNR 43] El 3 % de un valor catastral de 500.000 € son 15.000 € al año. -/
example : cuotaDelGravamenEspecial { valorCatastral := euros 500000 } = euros 15000 := by decide

/-- [TRLIRNR 43] El tipo del gravamen especial es el 3 por ciento. -/
example : tipoDelGravamenEspecial = 300 := by decide

/-- [TRLIRNR 45.1] Se devenga el 31 de diciembre de cada año. -/
example : fechaDeDevengoDelGravamenEspecial 2024 = ⟨2024, 12, 31⟩ := by decide

/-- [TRLIRNR 45.1] Y se declara e ingresa en el mes de enero siguiente. -/
example : mesDeDeclaracionDelGravamenEspecial = 1 := by decide

/-- [TRLIRNR 45.2] La falta de autoliquidación en plazo permite exigirlo por apremio sobre los propios
inmuebles. -/
example : seExigePorApremioSobreLosBienesInmuebles true = true := by decide

/-- [TRLIRNR 45.3] Los inmuebles transmitidos quedan afectos al pago del gravamen. -/
example : bienesAfectosAlPagoDelGravamenEspecial = true := by decide

/-! ## Bloque 10: opción de tributar por el IRPF (art. 46) -/

/-- [TRLIRNR 46.1.a] Con 100.000 € de renta mundial y exactamente 75.000 € de rendimientos del trabajo
obtenidos en España se alcanza el umbral del 75 por ciento. -/
example :
    PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.1.a] Con 74.999 € no se alcanza: el umbral es «como mínimo el 75 por ciento». -/
example :
    ¬ PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 74999,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.1] El residente en los Estados Unidos no tiene la opción, por mucha renta del trabajo
española que obtenga. -/
example :
    ¬ PuedeOptar
      { estado := { zona := .tercerEstado }, domicilioAcreditado := true,
        rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.9] La opción se extiende al residente en el Espacio Económico Europeo con efectivo
intercambio de información. -/
example :
    puedeOptar
      { estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true },
        domicilioAcreditado := true, rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := true } = true := by
  decide

/-- [TRLIRNR 46.9] Sin ese intercambio efectivo, no. -/
example :
    puedeOptar
      { estado := { zona := .espacioEconomicoEuropeo }, domicilioAcreditado := true,
        rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := true } = false := by
  decide

/-- [TRLIRNR 46.7] El residente en un paraíso fiscal no puede optar, aunque su Estado sea de la Unión
Europea a efectos de zona y cumpla el umbral. -/
example :
    puedeOptar
      { estado := { zona := .unionEuropea, paraisoFiscal := true }, domicilioAcreditado := true,
        rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := true } = false := by
  decide

/-- [TRLIRNR 46.1] La opción es de las personas físicas: una entidad residente en Francia no puede optar por
tributar por el IRPF. -/
example :
    puedeOptar { opcionFrancesaCompleta with esPersonaFisica := false } = false := by decide

/-- [TRLIRNR 46.1] Sin acreditar el domicilio o la residencia habitual en el Estado miembro tampoco. -/
example : puedeOptar { opcionFrancesaCompleta with domicilioAcreditado := false } = false := by
  decide

/-- [TRLIRNR 46.1.a] Hace falta además que las rentas hayan tributado efectivamente por este impuesto. -/
example :
    cumpleLaLetraADel461
      { rentaTotalMundial := euros 100000,
        rentaDelTrabajoYActividadesEnEspana := euros 75000,
        tributaronEfectivamentePorEsteImpuesto := false } = false := by
  decide

/-- [TRLIRNR 46.1.b] Letra b): 1.000 € en España —muy por debajo del 90 % de un mínimo de 12.000 €— y
4.000 € fuera, también por debajo del mínimo, abren la opción. -/
example :
    PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 20000, rentaEnEspana := euros 1000,
        rentaFueraDeEspana := euros 4000, minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.1.b] Con 10.800 € en España, exactamente el 90 % del mínimo de 12.000 €, ya no se cumple:
el texto exige una renta «inferior». -/
example :
    ¬ PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 20000, rentaEnEspana := euros 10800,
        rentaFueraDeEspana := euros 4000, minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.1.b] Con 10.799 € en España sí se cumple: un euro de menos vuelve a abrir la opción. -/
example :
    PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 20000, rentaEnEspana := euros 10799,
        rentaFueraDeEspana := euros 4000, minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.1.b] La renta obtenida fuera de España también ha de ser inferior al mínimo: con 12.000 €
fuera, iguales al mínimo, no basta aunque la de España sea mínima. -/
example :
    ¬ PuedeOptar
      { estado := { zona := .unionEuropea }, domicilioAcreditado := true,
        rentaTotalMundial := euros 20000, rentaEnEspana := euros 1000,
        rentaFueraDeEspana := euros 12000, minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } := by
  decide

/-- [TRLIRNR 46.3] El tipo medio se expresa con dos decimales: 3.000 € de cuota sobre 20.000 € de renta
mundial dan el 15,00 por ciento, esto es, 1.500 puntos básicos. -/
example : tipoMedioDeGravamen (euros 3000) (euros 20000) = 1500 := by decide

/-- [TRLIRNR 46.4] La cuota es el tipo medio aplicado a la base liquidable de las rentas obtenidas en
España: el 15 % de 20.000 € son 3.000 €. -/
example : cuotaDeLaOpcion 1500 (euros 20000) = euros 3000 := by decide

/-- [TRLIRNR 46.6] Acogerse a la opción no hace perder la condición de contribuyente por este impuesto. -/
example : laOpcionHacePerderLaCondicionDeContribuyente = false := by decide

/-- [TRLIRNR 46.8] Quien forma parte de una unidad familiar puede solicitar la tributación conjunta. -/
example : puedeSolicitarTributacionConjunta true = true := by decide

/-- [TRLIRNR 46.10] El régimen opcional se desarrolla reglamentariamente. -/
example : rinjenPorElIRPFElPeriodoYElDevengo = true := by decide

/-! ## Bloque 11: disposición adicional quinta (premios y devolución del exceso) -/

/-- [TRLIRNR DA5.1] El premio obtenido sin mediación de establecimiento permanente entra en el gravamen
especial. -/
example : premioSujetoAlGravamenEspecial true true = true := by decide

/-- [TRLIRNR DA5.1] Con establecimiento permanente queda fuera del gravamen especial. -/
example : premioSujetoAlGravamenEspecial true false = false := by decide

/-- [TRLIRNR DA5.2] La retención sobre el premio es del 20 por ciento: 10.000 € de premio, 2.000 € de
retención. -/
example : retencionDelGravamenSobrePremios (euros 10000) = euros 2000 := by decide

/-- [TRLIRNR DA5.2] El tipo de esa retención son 2.000 puntos básicos. -/
example : tipoDeRetencionDeLosPremios = 2000 := by decide

/-- [TRLIRNR DA5.3] El premio inferior al importe exento no se declara. -/
example : debeDeclararseElPremio true false = false := by decide

/-- [TRLIRNR DA5.3] Ni el premio sobre el que se practicó retención. -/
example : debeDeclararseElPremio false true = false := by decide

/-- [TRLIRNR DA5.3] Un premio superior al exento y sin retención sí se declara. -/
example : debeDeclararseElPremio false false = true := by decide

/-- [TRLIRNR DA5.4] Con 2.000 € ingresados y 1.500 € de cuota según el convenio, se devuelven 500 €. -/
example : devolucionDelExcesoPorElConvenio (euros 2000) (euros 1500) true = euros 500 := by decide

/-- [TRLIRNR DA5.4] Si el convenio no reduce la cuota, no hay exceso ni devolución: el saldo no puede ser
negativo. -/
example : devolucionDelExcesoPorElConvenio (euros 2000) (euros 2500) true = 0 := by decide

/-- [TRLIRNR DA5.4] Sin convenio aplicable no hay devolución aunque se haya ingresado de más. -/
example : devolucionDelExcesoPorElConvenio (euros 2000) (euros 1500) false = 0 := by decide

/-! ## Bloque 12: disposición adicional séptima (reinversión en vivienda habitual) -/

/-- [TRLIRNR DA7.1] Reinvertir los 200.000 € íntegros deja exenta la ganancia de 20.000 €. -/
example :
    gananciaExcluidaPorReinversion (euros 20000) (euros 200000) (euros 200000) = euros 20000 := by
  decide

/-- [TRLIRNR DA7.1] Reinvertir la mitad excluye la mitad de la ganancia: 10.000 €. -/
example :
    gananciaExcluidaPorReinversion (euros 20000) (euros 200000) (euros 100000) = euros 10000 := by
  decide

/-- [TRLIRNR DA7.1] Sin reinversión no hay exclusión alguna. -/
example : gananciaExcluidaPorReinversion (euros 20000) (euros 200000) 0 = 0 := by decide

/-- [TRLIRNR DA7.1] Si no se percibió nada —una donación o una permuta sin contraprestación dineraria— la
proporción no se puede calcular y la exclusión es cero, sin división por cero. -/
example : gananciaExcluidaPorReinversion (euros 20000) 0 (euros 50000) = 0 := by decide

/-- [TRLIRNR DA7.3] La exención por reinversión no excluye la retención del art. 25.2 ni la declaración del
art. 28.1. -/
example : subsistenLaRetencionYLaDeclaracionEnLaReinversion = true := by decide

/-- [TRLIRNR DA7.3] La reinversión anterior a la declaración se computa en la deuda. -/
example : laReinversionSeComputaEnLaDeuda true = true := by decide

/-- [TRLIRNR DA7.3] La posterior no. -/
example : laReinversionSeComputaEnLaDeuda false = false := by decide

/-- [TRLIRNR DA7.4] La reinversión procede también para el residente en otro Estado miembro. -/
example : aplicaLaExencionPorReinversion { zona := .unionEuropea } = true := by decide

/-- [TRLIRNR DA7.4] No para el residente en un tercer Estado. -/
example : aplicaLaExencionPorReinversion { zona := .tercerEstado } = false := by decide

/-- [TRLIRNR DA8] Las referencias al Espacio Económico Europeo se entienden con efectivo intercambio de
información tributaria. -/
example : referenciaAlEspacioEconomicoEuropeo true = true := by decide

/-! ## Teoremas de regresión -/

/-- Toda obra de construcción, instalación o montaje que exceda de seis meses es establecimiento permanente
cuando se realizan en ella instalaciones de forma continuada ([TRLIRNR 13.1.a]). -/
theorem obra_de_mas_de_seis_meses_es_ep (meses : Nat) (h : 6 < meses) :
    operaMedianteEstablecimientoPermanente
      { instalacionesDeFormaContinuadaOHabitual := true,
        lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := meses } =
        true := by
  simp [operaMedianteEstablecimientoPermanente, constituyeEstablecimientoPermanente,
    requierePlazoDeSeisMeses, plazoDeLaObraEnMeses, h]

/-- Y ninguna obra de seis meses o menos lo es, sea cual sea la duración declarada ([TRLIRNR 13.1.a]). -/
theorem obra_de_seis_meses_o_menos_no_es_ep (meses : Nat) (h : meses ≤ 6) :
    operaMedianteEstablecimientoPermanente
      { instalacionesDeFormaContinuadaOHabitual := true,
        lugar := .obraDeConstruccionInstalacionOMontaje, duracionDeLaObraEnMeses := meses } =
        false := by
  simp [operaMedianteEstablecimientoPermanente, constituyeEstablecimientoPermanente,
    requierePlazoDeSeisMeses, plazoDeLaObraEnMeses, Nat.not_lt.mpr h]

/-- Sin instalaciones de forma continuada ni agente dependiente no hay establecimiento permanente, sea cual
sea el lugar de trabajo y su duración ([TRLIRNR 13.1.a]). -/
theorem ep_exige_instalaciones_o_agente (d : DatosEP)
    (h : operaMedianteEstablecimientoPermanente d = true) :
    d.instalacionesDeFormaContinuadaOHabitual = true ∨
      d.agenteAutorizadoParaContratarConHabitualidad = true := by
  cases d with
  | mk instalaciones lugar duracion agente =>
    cases instalaciones <;> cases agente <;> simp_all [operaMedianteEstablecimientoPermanente]

/-- La cláusula antiabuso del art. 14.1.h) no se presume: con la mayoría de los derechos de voto fuera de la
Unión Europea y del Espacio Económico Europeo y sin motivos económicos válidos, el dividendo no está exento
([TRLIRNR 14.1.h]). -/
theorem matriz_filial_exige_la_clausula_antiabuso (d : DatosExencion)
    (h : d.mayoriaDeDerechosDeVotoFueraDeLaUEOEEE = true)
    (hv : d.motivosEconomicosValidos = false) :
    exenta { d with clase := .dividendoMatrizFilial } = false := by
  cases d with
  | mk clase pf sinEP estado paraiso matriz inmuebles veinticinco lis valores titular pago casco
      navegacion aeronave utilizacion sujetas liquidacion forma participacion mantenimiento
      mayoria motivos asociadas residentes deducibles beneficio pagador beca mercado fondo
      institucion =>
    simp_all [exenta, excluidaPorElApartado2DelArt14, respetaLaClausulaAntiabuso,
      ResidenteUEOEEEConIntercambio]

/-- El umbral del 50 por ciento de la letra g) es de las aeronaves y es estricto: con la mitad o menos de la
distancia total en trayectos internacionales no hay exención si el arrendatario no la dedica a la navegación
aérea internacional ([TRLIRNR 14.1.g]). -/
theorem aeronave_con_la_mitad_o_menos_no_exenta (u : PuntosBasicos) (h : u ≤ 5000) :
    exenta
      { clase := .contenedoresBuquesYAeronavesACascoDesnudo, esAeronave := true,
        utilizadoEnNavegacionInternacional := false,
        utilizacionInternacionalDeLaAeronave := u } = false := by
  simp [exenta, excluidaPorElApartado2DelArt14, utilizacionInternacionalQueAmpliaLaExencion,
    Nat.not_lt.mpr h]

/-- La exención de los intereses del art. 14.1.c) no distingue entre personas físicas y entidades: no mira al
perceptor, sólo a la residencia ([TRLIRNR 14.1.c]). -/
theorem intereses_ue_exentos_sin_mirar_al_perceptor (pf : Bool) :
    exenta
      { clase := .interesesDelArt252LIRPF, estado := { zona := .unionEuropea },
        perceptorPersonaFisica := pf } = true := by
  cases pf <;> decide

/-- La entidad residente en otro Estado miembro de la Unión Europea que no es paraíso fiscal no soporta la
imposición complementaria al repatriar sus rentas, sea cual sea la cuantía transferida ([TRLIRNR
19.3.a]). -/
theorem la_ue_sin_paraiso_no_soporta_la_imposicion (c : Centimos) :
    imposicionComplementariaAOIngresar
      { cuantiasTransferidas := c, estado := { zona := .unionEuropea } } = 0 := by
  simp [imposicionComplementariaAOIngresar, imposicionComplementariaExigible]

/-- El residente en un tercer Estado nunca deduce gastos: la base del art. 24.1 es el importe íntegro
([TRLIRNR 24.1] frente a [TRLIRNR 24.6]). -/
theorem tercer_estado_no_deduce_gastos (d : DatosBaseSinEP) (h : d.estado.zona = .tercerEstado) :
    gastosDeduciblesDel246 d = 0 := by
  cases d with
  | mk clase integro personal materiales suministros otros primas transmision adquisicion lucrativo
      mercado cambio imputada fisica gastosIRPF gastosLIS acreditados estado =>
    cases estado with
    | mk zona intercambio paraiso convenio clausula otra reciproco =>
      simp_all [gastosDeduciblesDel246, ResidenteUEOEEEConIntercambio]

/-- Y por tanto su base imponible coincide con la del art. 24.1, sin deducción alguna ([TRLIRNR 24.1]). -/
theorem el_tercer_estado_tributa_por_la_base_integra (d : DatosBaseSinEP)
    (h : d.estado.zona = .tercerEstado) :
    baseImponibleConDeduccionDeGastos d = baseImponibleSinEstablecimientoPermanente d := by
  unfold baseImponibleConDeduccionDeGastos
  rw [tercer_estado_no_deduce_gastos d h]
  simp

/-- La deducción de gastos del art. 24.6 nunca aumenta la base: la cuota del residente europeo no puede ser
mayor que la que resultaría de la base íntegra ([TRLIRNR 24.6]). -/
theorem la_deduccion_de_gastos_no_aumenta_la_base (d : DatosBaseSinEP) :
    baseImponibleConDeduccionDeGastos d ≤ baseImponibleSinEstablecimientoPermanente d := by
  unfold baseImponibleConDeduccionDeGastos
  exact Int.sub_le_self _ (Int.natCast_nonneg _)

/-- La afección del inmueble del art. 25.2 es el importe menor entre la retención y el impuesto: cuando la
retención no supera al impuesto, la afección es exactamente la retención ([TRLIRNR 25.2]). -/
theorem la_afeccion_es_el_menor (retencion impuesto : Centimos) (h : retencion ≤ impuesto) :
    importeAfectoAlPago retencion impuesto = retencion := by
  simp [importeAfectoAlPago, minCentimos, h]

/-- La aportación de inmuebles a la constitución o aumento de capitales de sociedades residentes nunca genera
ingreso a cuenta del 3 por ciento, sea cual sea la contraprestación ([TRLIRNR 25.2] párrafo segundo). -/
theorem la_aportacion_no_genera_ingreso_a_cuenta (c : Centimos) :
    retencionPorTransmisionDeInmueble c true = 0 := by
  simp [retencionPorTransmisionDeInmueble]

/-- La retención del art. 25.2 sobre la venta de 300.000 € es de 9.000 €, el inmueble queda afecto por lo que
resulte menor y esa retención no dispensa de declarar: la dispensa del art. 28.3 alcanza sólo a la retención del
art. 31 y el art. 31.6 no sustituye una por otra ([TRLIRNR 25.2], [TRLIRNR 28.3] y [TRLIRNR 31.6]). -/
theorem la_retencion_del_252_no_dispensa_de_declarar :
    retencionPorTransmisionDeInmueble (euros 300000) false = euros 9000 ∧
      debePresentarDeclaracion { sePracticoRetencionOIngresoACuenta := false } = true ∧
        laRetencionDel31SustituyeALaDel252 = false := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- De todos los sujetos del art. 31.1, sólo las misiones diplomáticas y oficinas consulares en España de
Estados extranjeros quedan fuera de la obligación de retener ([TRLIRNR 31.1]). -/
theorem solo_las_misiones_no_retienen (s : SujetoObligadoARetener) :
    obligadoARetenerEIngresarACuenta s = true ↔ s ≠ SujetoObligadoARetener.misionDiplomaticaUOficinaConsular :=
  by
  cases s <;> decide

/-- La persona física retiene por las rentas que satisface en el ejercicio de sus actividades económicas, y
el particular que alquila una vivienda no es sujeto obligado: el art. 31.1.b) no lo contempla ([TRLIRNR
31.1.b]). -/
theorem la_persona_fisica_retiene_por_su_actividad_economica :
    obligadoARetenerEIngresarACuenta .personaFisicaResidenteConActividadEconomica = true ∧
      obligadoARetenerEIngresarACuenta .contribuyenteConEstablecimientoPermanente = true ∧
        obligadoARetenerEIngresarACuenta .misionDiplomaticaUOficinaConsular = false := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- La explotación económica diferenciable de la simple tenencia o arrendamiento del inmueble exime del
gravamen especial del 3 por ciento ([TRLIRNR 42]). -/
theorem la_explotacion_diferenciable_exime_del_gravamen (d : DatosGravamenEspecial)
    (h : d.explotacionDiferenciableDeLaSimpleTenencia = true) :
    exigibleElGravamenEspecial d = false := by
  cases d with
  | mk paraiso inmuebles derechos estado explotacion cotiza existe catastral patrimonio parte =>
    simp_all [exigibleElGravamenEspecial, exentoDelGravamenEspecial]

/-- Sin domicilio acreditado en el Estado miembro no hay opción por el IRPF ([TRLIRNR 46.1]). -/
theorem la_opcion_exige_domicilio_acreditado (d : DatosOpcion46)
    (h : d.domicilioAcreditado = false) : puedeOptar d = false := by
  simp [puedeOptar, h]

/-- El umbral de la letra a) del art. 46.1 es el 75 por ciento de la renta mundial: por debajo no hay opción
([TRLIRNR 46.1.a]). -/
theorem el_setenta_y_cinco_por_ciento_es_el_umbral (r : Centimos)
    (h : r * 100 < euros 100000 * 75) :
    cumpleLaLetraADel461
      { rentaTotalMundial := euros 100000, rentaDelTrabajoYActividadesEnEspana := r,
        tributaronEfectivamentePorEsteImpuesto := true } = false := by
  simp [cumpleLaLetraADel461, Nat.not_le.mpr h]

/-- La letra b) del art. 46.1 compara con el 90 por ciento del mínimo personal y familiar y exige una renta
«inferior»: exactamente el 90 por ciento ya no cumple ([TRLIRNR 46.1.b]). -/
theorem el_noventa_por_ciento_del_minimo_no_se_alcanza :
    cumpleLaLetraBDel461
      { rentaEnEspana := euros 10800, rentaFueraDeEspana := euros 4000,
        minimoPersonalYFamiliar := euros 12000,
        tributaronEfectivamentePorEsteImpuesto := true } = false := by
  decide

/-- El premio obtenido con establecimiento permanente queda fuera del gravamen especial de la disposición
adicional quinta ([TRLIRNR DA5.1]). -/
theorem premio_con_establecimiento_permanente_fuera_del_gravamen (p : Bool) :
    premioSujetoAlGravamenEspecial p false = false := by
  cases p <;> rfl

/-- La reinversión parcial de la disposición adicional séptima excluye la parte proporcional de la ganancia,
pero no la retención del 3 por ciento ni la declaración de la transmisión ([TRLIRNR DA7.1] y [TRLIRNR
DA7.3]). -/
theorem la_reinversion_parcial_no_exime_de_la_retencion :
    gananciaExcluidaPorReinversion (euros 20000) (euros 300000) (euros 150000) = euros 10000 ∧
      retencionPorTransmisionDeInmueble (euros 300000) false = euros 9000 ∧
        subsistenLaRetencionYLaDeclaracionEnLaReinversion = true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

end LeyEspanola.Pruebas.AdversarialesIRNR
