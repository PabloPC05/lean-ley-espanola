import LeyEspanola.HaciendasLocales.TributosLocales
import LeyEspanola.HaciendasLocales.TasasYContribuciones

/-!
# Pruebas adversariales de las Haciendas Locales (RDL 2/2004, TRLRHL)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/HaciendasLocales/TributosLocales.lean` (IBI, IAE, IVTM, ICIO e IIVTNU: arts. 59 a 110)
y `LeyEspanola/HaciendasLocales/TasasYContribuciones.lean` (título preliminar y título I: arts. 1 a 58).

Cada caso se escribe contra el texto refundido del BOE (`BOE-A-2004-4214`, texto consolidado a
07/10/2026), no contra los `example` de los módulos probados: se busca la frontera exacta —el
municipio que llega y el que no llega, el escalón que entra en el tramo y el que se queda fuera— y
la propiedad que debe valer para todo dato (la base liquidable que nunca crece, el aval que nunca
cubre más de lo que cubriría la financiación directa, la subvención que se agota entre compensación
y exceso).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los porcentajes en puntos básicos
(`1 % = 100`), como en `LeyEspanola.HaciendasLocales.Tipos`. Los tipos reducidos del art. 72.5 van en
milésimas de punto porcentual (0,075 % = 75) y los coeficientes de ponderación del IAE en la misma
escala que los porcentajes (1,29 = 12900).

Criterio de las fronteras: el texto dice «no inferior al 30 por ciento», «más de dos años», «no
exceda del 4 por cien», «antes del 1 de julio», «supere los 750 kilogramos», «inferior a 1.000.000
de euros», «más de nueve plazas», «tres o más años». El límite entra en el efecto cuando la ley usa
«o más», «no inferior», «no exceda», «igual o superior» o «hasta», y queda fuera cuando usa «más
de», «supere», «inferior a», «menor de» o «antes de». Cada caso lleva en su comentario la lectura
que aplica.

Cobertura: 673 comprobaciones `example` —671 cerradas con `decide` y 2 que despliegan antes una
definición para que el decisor pueda reducir— y 24 teoremas de invariantes, en treinta y cuatro
bloques: diecinueve para los impuestos municipales (arts. 59 a 110), once para las tasas, las
contribuciones especiales y las operaciones de crédito (arts. 1 a 58) y cuatro finales de
invariantes.

Las bifurcaciones interpretativas de los módulos se prueban por los dos lados:
`Criterios.prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio` (0,16 × meses / 12 frente al 0,17 de
la fila del período inferior al año), `Criterios.recargoDesocupadosAcumulaLosCincuentaPuntos` (150 %
frente a 100 %), `Criterios.prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion` (tres trimestres
frente a dos), `Criterios.diasEnHabiles` en los plazos que la ley no llama hábiles y
`Criterios.modulosDeRepartoAbiertos` en las contribuciones especiales.

Lo que las pruebas dejan a la vista en los módulos probados, sin corregirlo aquí:

* `coeficienteReductorDelAnioDeReduccion` resta sin proteger el orden: con 10 devuelve 0 y no un
  número negativo, porque la resta de `Nat` trunca. El noveno año ya vale 0, así que la reducción del
  art. 68.3 desaparece un año antes de lo que el índice sugiere y los índices 9 y 10 son
  indistinguibles.
* `trimestresQueRestanDelAlta` y `cuotaProrrateadaIAE` no acotan el trimestre de comienzo: con
  trimestre 0 el alta prorratea cinco trimestres y la cuota prorrateada supera la anual. El módulo
  recibe el trimestre como dato y no lo valida.
* `DiferenciaSuficiente` mide la distancia hacia arriba con la resta truncada: con las categorías
  invertidas la diferencia es 0 y la propiedad falla aunque las dos estén dentro de la escala. La
  comparación solo tiene sentido si el primer coeficiente es el de la categoría inferior.
* `ObraOServicioLocal.conservaElCaracterLocal` ignora `ejecutadaPorMedioPropioOConcesionario`: vale
  exactamente lo que `esLocal`, de modo que el supuesto del art. 29.2 —la obra ejecutada por un
  medio propio no pierde el carácter local— no añade condición alguna al cálculo.
* `AprobadoEnPlazoTiposIBI` solo compara el mes cuando los meses coinciden: `{ mes := 7, dia := 0 }`
  entra en plazo porque el día 0 es anterior al 1. El modelo no valida que el día exista.
* `coeficienteInferiorAUnAnio` con cero meses completos devuelve coeficiente 0 y no el 0,17 de la
  fila «inferior a un año»: un período de generación de cero meses deja la base objetiva en cero.
* `BonificacionObligatoriaAdmisible .viviendaDeProteccionOficial` admite el 0 %, porque el art. 73.2
  solo pone techo; el suelo del 50 % lo tiene únicamente la bonificación de promotoras.
* `enVigor` no comprueba la exposición pública: una ordenanza publicada sin exposición figura en
  vigor, y solo `tramitacionCompleta` recupera ese requisito del art. 17.1.
-/

namespace LeyEspanola.Pruebas.AdversarialesHHLL

open LeyEspanola.HaciendasLocales

/-! ## Impuestos municipales (TRLRHL arts. 59 a 110) -/

namespace Impuestos

open LeyEspanola.HaciendasLocales.TributosLocales

/-! ### 1. Arts. 59 a 61: los cinco impuestos, su naturaleza y el hecho imponible del IBI -/

/-- [TRLRHL 59.1] El IBI es de exacción obligatoria: el ayuntamiento no puede dejar de exigirlo. -/
example : Obligatorio .ibi := by decide

/-- [TRLRHL 59.2] El IIVTNU es potestativo: sin acuerdo de establecimiento no se exige. -/
example : ¬ Obligatorio .iivtnu := by decide

/-- [TRLRHL 59.2] [TRLRHL 15.1] El ICIO, potestativo, exige acuerdo de imposición y ordenanza. -/
example : RequiereAcuerdoDeEstablecimiento .icio = true := by decide

/-- [TRLRHL 59.1] El IVTM, obligatorio, no exige acuerdo de establecimiento. -/
example : RequiereAcuerdoDeEstablecimiento .ivtm = false := by decide

/-- [TRLRHL 100.1] El ICIO es el único tributo indirecto de los cinco. -/
example : Directo .icio = false := by decide

/-- [TRLRHL 104.1] El IIVTNU es directo aunque sea potestativo: indirecto y potestativo no se
confunden. -/
example : Directo .iivtnu = true := by decide

/-- [TRLRHL 60] [TRLRHL 78.1] El texto solo predica el carácter real del IBI y del IAE. -/
example : CaracterReal .iae = some true := by decide

/-- [TRLRHL 92.1] Del IVTM el texto no dice que sea real: el modelo no afirma lo que la ley calla. -/
example : CaracterReal .ivtm = none := by decide

/-- [TRLRHL 59] El IIVTNU se regula del artículo 104 al 110. -/
example : primerArticulo .iivtnu = 104 ∧ ultimoArticulo .iivtnu = 110 := by decide

/-- [TRLRHL 59.1] [TRLRHL 59.2] Tres impuestos obligatorios y dos potestativos: cinco en total. -/
example : obligatorios.length + potestativos.length = 5 := by decide

/-- [TRLRHL 59.2] El orden de los potestativos es el del precepto: primero el ICIO, luego el
IIVTNU. -/
example : potestativos = [.icio, .iivtnu] := by decide

/-- [TRLRHL 61.1] El orden de prelación de derechos es el de la enumeración del precepto. -/
example : prelacionDerechos =
    [.concesionAdministrativa, .derechoRealDeSuperficie, .derechoRealDeUsufructo,
      .derechoDePropiedad] := by decide

/-- [TRLRHL 61.1] La concesión administrativa es el derecho preferente. -/
example : rangoDerecho .concesionAdministrativa = 1 := by decide

/-- [TRLRHL 61.2] Sin ningún derecho de los del apartado 1 no hay hecho imponible. -/
example : ¬ SujetoIBI {} := by decide

/-- [TRLRHL 61.2] Frontera: con la sola propiedad el inmueble ya está sujeto. -/
example : SujetoIBI { derechoDePropiedad := true } := by decide

/-- [TRLRHL 61.2] El usufructo desplaza a la propiedad desnuda: tributa el usufructuario. -/
example : DerechoGravado { derechoDePropiedad := true, derechoRealDeUsufructo := true } =
    some .derechoRealDeUsufructo := by decide

/-- [TRLRHL 61.2] La concesión desplaza a los tres derechos restantes. -/
example : DerechoGravado { concesionAdministrativa := true, derechoRealDeSuperficie := true } =
    some .concesionAdministrativa := by decide

/-- [TRLRHL 61.2] En los urbanos grava un solo derecho aunque concurran la concesión y la
propiedad. -/
example : DerechosGravados .urbano
    { concesionAdministrativa := true, concesionNoAgotaLaSuperficie := true,
      derechoDePropiedad := true } = [.concesionAdministrativa] := by decide

/-- [TRLRHL 61.2] Salvedad de los bienes de características especiales: si la concesión no agota la
superficie, gravan también la propiedad de la parte no afectada. -/
example : DerechosGravados .caracteristicasEspeciales
    { concesionAdministrativa := true, concesionNoAgotaLaSuperficie := true,
      derechoDePropiedad := true } = [.concesionAdministrativa, .derechoDePropiedad] := by decide

/-- [TRLRHL 61.2] La misma salvedad no juega si la concesión agota la superficie. -/
example : DerechosGravados .caracteristicasEspeciales
    { concesionAdministrativa := true, derechoDePropiedad := true } =
    [.concesionAdministrativa] := by decide

/-- [TRLRHL 61.2] Sin derecho del apartado 1 la lista de gravados está vacía. -/
example : DerechosGravados .caracteristicasEspeciales {} = [] := by decide

/-- [TRLRHL 61.5.a)] El vial de aprovechamiento público y gratuito no está sujeto. -/
example : NoSujetoPorViaTerrestre true := by decide

/-- [TRLRHL 61.5.a)] Frontera: si el aprovechamiento no es gratuito, el vial queda sujeto. -/
example : ¬ NoSujetoPorViaTerrestre false := by decide

/-- [TRLRHL 61.5.b)] El bien patrimonial del municipio no está sujeto mientras no se ceda. -/
example : NoSujetoBienMunicipal .patrimonial false := by decide

/-- [TRLRHL 61.5.b)] La cesión a terceros mediante contraprestación devuelve el bien a la
sujeción. -/
example : ¬ NoSujetoBienMunicipal .dominioPublicoAfectoAUsoPublico true := by decide

/-! ### 2. Art. 62: exenciones del IBI, rogadas y de oficio -/

/-- [TRLRHL 62.1.d)] La Cruz Roja está exenta de oficio: no hace falta solicitud. -/
example : ExentoIBI (some .cruzRoja) false := by decide

/-- [TRLRHL 62.2.a)] La enseñanza concertada está exenta solo «previa solicitud». -/
example : ¬ ExentoIBI (some .ensenanzaConcertada) false := by decide

/-- [TRLRHL 62.2.a)] Con solicitud, la enseñanza concertada queda exenta. -/
example : ExentoIBI (some .ensenanzaConcertada) true := by decide

/-- [TRLRHL 62.1] [TRLRHL 62.2] Sin supuesto de exención la solicitud es irrelevante. -/
example : ¬ ExentoIBI none true := by decide

/-- [TRLRHL 62.2] Las tres exenciones rogadas son las del apartado 2. -/
example : ExencionRogadaIBI .ensenanzaConcertada = true ∧
    ExencionRogadaIBI .bienInteresCultural = true ∧
      ExencionRogadaIBI .repoblacionForestal = true := by decide

/-- [TRLRHL 62.1.b)] Los bienes comunales son de oficio. -/
example : ExencionRogadaIBI .bienesComunales = false := by decide

/-- [TRLRHL 62.2, párrafo final] Un bien de interés cultural sin afectación económica está
exento. -/
example : BienInteresCulturalExento {} := by decide

/-- [TRLRHL 62.2, párrafo final] Afecto a explotación económica y sin salvedad, pierde la
exención. -/
example : ¬ BienInteresCulturalExento { afectoAExplotacionEconomica := true } := by decide

/-- [TRLRHL 62.2, párrafo final] Primera salvedad: le alcanza la exención de la Ley 49/2002. -/
example : BienInteresCulturalExento
    { afectoAExplotacionEconomica := true, exencionLey492002 := true } := by decide

/-- [TRLRHL 62.2, párrafo final] Segunda salvedad: la sujeción recae sobre una Administración
pública. -/
example : BienInteresCulturalExento
    { afectoAExplotacionEconomica := true, contribuyentePublico := true } := by decide

/-- [TRLRHL 62.3] [TRLRHL 62.4] La ordenanza puede crear sus propias exenciones. -/
example : ExentoPorLaOrdenanza (some .cuotaLiquidaInferiorALaDelimitada) := by decide

/-- [TRLRHL 62.3] Sin acuerdo de la ordenanza no hay exención potestativa. -/
example : ¬ ExentoPorLaOrdenanza none := by decide

/-! ### 3. Arts. 63 y 64: concesionarios de BICE, repercusión y cotitulares -/

/-- [TRLRHL 63.1, párrafo 3.º] El sustituto del IBI no puede repercutir; el del ICIO sí. -/
example : PuedeRepercutir .ibi = false ∧ PuedeRepercutir .icio = true := by decide

/-- [TRLRHL 63.1, párrafo 2.º] Cuota del concesionario que ocupa el 30 % de un BICE cuya cuota es
de 1.000 €: 300 €. -/
example : cuotaDelConcesionario (euros 1000) (euros 60000) (euros 200000) = euros 300 := by decide

/-- [TRLRHL 63.1] Con valor catastral total cero la proporción es cero —la división de `Nat` por
cero da cero— y la cuota del concesionario también. -/
example : cuotaDelConcesionario (euros 1000) 0 0 = 0 := by decide

/-- [TRLRHL 64.2] El cotitular inscrito responde en proporción a su participación. -/
example : ResponsabilidadCotitular { inscritoEnElCatastro := true, participacion := 2500 }
    (euros 1000) 4 = euros 250 := by decide

/-- [TRLRHL 64.2] El cotitular no inscrito responde por partes iguales. -/
example : ResponsabilidadCotitular {} (euros 1000) 4 = euros 250 := by decide

/-- [TRLRHL 64.2] La misma cuota y cuatro cotitulares: con el 40 % inscrito se responde por 400 €
y no por los 250 € de las partes iguales. -/
example : ResponsabilidadCotitular { inscritoEnElCatastro := true, participacion := 4000 }
    (euros 1000) 4 = euros 400 := by decide

/-- [TRLRHL 64.2] El reparto por partes iguales trunca al céntimo: un tercio de 1.000 € son
333,33 €. -/
example : ResponsabilidadCotitular {} (euros 1000) 3 = 33333 := by decide

/-! ### 4. Arts. 65 a 70: base imponible, reducción de la ponencia y valor base -/

/-- [TRLRHL 65] La base imponible del IBI es el valor catastral, sin más. -/
example : baseImponibleIBI (euros 50000) = euros 50000 := by decide

/-- [TRLRHL 66.1] La reducción no puede dejar la base liquidable en negativo: se trunca a cero. -/
example : baseLiquidableIBI (euros 1000) (euros 1500) = 0 := by decide

/-- [TRLRHL 66.1] Con reducción menor que el valor catastral, la base liquidable es la
diferencia. -/
example : baseLiquidableIBI (euros 1000) (euros 400) = euros 600 := by decide

/-- [TRLRHL 68.3] El primer año de reducción el coeficiente es 0,9. -/
example : coeficienteReductorDelAnioDeReduccion 0 = 9000 := by decide

/-- [TRLRHL 68.3] El noveno año, 0,1. -/
example : coeficienteReductorDelAnioDeReduccion 8 = 1000 := by decide

/-- [TRLRHL 68.3] Agotados los nueve años, el coeficiente es 0. -/
example : coeficienteReductorDelAnioDeReduccion 9 = 0 := by decide

/-- [TRLRHL 68.3] Frontera de la aritmética: con índice 10 el coeficiente también es 0 y no un
número negativo, porque la resta de `Nat` trunca. -/
example : coeficienteReductorDelAnioDeReduccion 10 = 0 := by decide

/-- [TRLRHL 68.1] La reducción dura nueve años. -/
example : duracionReduccionIBI = 9 := by decide

/-- [TRLRHL 68.4] El componente individual es la diferencia positiva con el valor base. -/
example : componenteIndividualIBI (euros 100000) (euros 20000) = euros 80000 := by decide

/-- [TRLRHL 68.4] Sin diferencia positiva el componente es cero. -/
example : componenteIndividualIBI (euros 10000) (euros 20000) = 0 := by decide

/-- [TRLRHL 68.4, párrafo 3.º] En los BICE el componente se mide contra el doble del valor
base. -/
example : componenteIndividualBICE (euros 100000) (euros 40000) = euros 20000 := by decide

/-- [TRLRHL 68.4, párrafo 3.º] Frontera: si el nuevo valor no supera el doble del valor base, el
componente del BICE es cero aunque el valor haya subido. -/
example : componenteIndividualBICE (euros 100000) (euros 60000) = 0 := by decide

/-- [TRLRHL 68.2] Primer año de reducción sobre un valor nuevo de 100.000 € y un valor base de
20.000 €: 80.000 € al 0,9 son 72.000 €. -/
example : reduccionIBI 0 (euros 100000) (euros 20000) = euros 72000 := by decide

/-- [TRLRHL 68.2] Noveno año: los mismos 80.000 € al 0,1 son 8.000 €. -/
example : reduccionIBI 8 (euros 100000) (euros 20000) = euros 8000 := by decide

/-- [TRLRHL 68.3] Agotado el período, no hay reducción. -/
example : reduccionIBI 9 (euros 100000) (euros 20000) = 0 := by decide

/-- [TRLRHL 69] El valor base es la base liquidable del ejercicio anterior a los nuevos valores. -/
example : valorBaseIBI (euros 1234) = euros 1234 := by decide

/-- [TRLRHL 67.2] En los BICE la reducción solo procede si el nuevo valor supera el doble del
previo: con 100.000 € frente a 50.000 € previos no procede. -/
example : ¬ ProcedeReduccionBICE (euros 100000) (euros 50000) := by decide

/-- [TRLRHL 67.2] Frontera: con un valor previo dos céntimos menor ya procede. -/
example : ProcedeReduccionBICE (euros 100000) (eurosC 49999 99) := by decide

/-- [TRLRHL 67.2] A falta de valor previo se toma el 40 % del nuevo como valor previo. -/
example : valorPrevioPorDefectoBICE (euros 100000) = euros 40000 := by decide

/-! ### 5. Arts. 71 y 72: cuota, tipos, incrementos, tipos reducidos y plazo de aprobación -/

/-- [TRLRHL 71.1] Un valor catastral de 100.000 € al 0,4 % tributa 400 €. -/
example : cuotaIntegraIBI (euros 100000) 40 = euros 400 := by decide

/-- [TRLRHL 71.2] Una bonificación mayor que la cuota íntegra deja la cuota líquida en cero. -/
example : cuotaLiquidaIBI (euros 400) (euros 500) = 0 := by decide

/-- [TRLRHL 72.2] El tipo mínimo de los rústicos es el 0,3 %. -/
example : tipoMinimoIBI .rustico = 30 := by decide

/-- [TRLRHL 72.2] El tipo máximo de los bienes de características especiales es el 1,30 %. -/
example : tipoMaximoIBI .caracteristicasEspeciales = 130 := by decide

/-- [TRLRHL 72.2] El supletorio de los BICE es el 0,6 %, que no coincide con el mínimo. -/
example : tipoSupletorioIBI .caracteristicasEspeciales = 60 := by decide

/-- [TRLRHL 72.1] Frontera del tipo de los urbanos: 0,39 % no llega al mínimo. -/
example : ¬ TipoValido .urbano 39 := by decide

/-- [TRLRHL 72.1] Frontera: el 0,40 % justo entra. -/
example : TipoValido .urbano 40 := by decide

/-- [TRLRHL 72.1] Frontera: 1,11 % supera el máximo. -/
example : ¬ TipoValido .urbano 111 := by decide

/-- [TRLRHL 72.2] El 0,90 % justo entra en los rústicos. -/
example : TipoValido .rustico 90 := by decide

/-- [TRLRHL 72.2] El 0,39 % no llega al mínimo de los BICE, que es el 0,40 %. -/
example : ¬ TipoValido .caracteristicasEspeciales 39 := by decide

/-- [TRLRHL 72.3] Los bienes de características especiales no tienen incrementos por
circunstancias: ni capitalidad ni transporte público. -/
example : incrementoArt723 .caracteristicasEspeciales
    { capitalDeProvinciaOComunidadAutonoma := true, transportePublicoColectivoDeSuperficie := true,
      masServiciosQueLosObligatorios := true, rusticoMasDelOchentaPorCiento := true } = 0 := by decide

/-- [TRLRHL 72.3] La capitalidad añade 0,07 puntos a los urbanos. -/
example : incrementoArt723 .urbano { capitalDeProvinciaOComunidadAutonoma := true } = 7 := by decide

/-- [TRLRHL 72.3] El suelo rústico de más del 80 % añade 0,15 puntos a los rústicos. -/
example : incrementoArt723 .rustico { rusticoMasDelOchentaPorCiento := true } = 15 := by decide

/-- [TRLRHL 72.3] El máximo rústico con todas las circunstancias es el 1,22 %: 0,90 más 0,06, 0,05,
0,06 y 0,15. -/
example : tipoMaximoConIncrementos .rustico
    { capitalDeProvinciaOComunidadAutonoma := true, transportePublicoColectivoDeSuperficie := true,
      masServiciosQueLosObligatorios := true, rusticoMasDelOchentaPorCiento := true } = 122 := by decide

/-- [TRLRHL 72.4] Frontera de los tipos diferenciados por uso: el 10 % justo del total cabe. -/
example : DentroDelDiezPorCiento 100 1000 := by decide

/-- [TRLRHL 72.4] Un inmueble más y se supera el 10 %. -/
example : ¬ DentroDelDiezPorCiento 101 1000 := by decide

/-- [TRLRHL 72.5] Los BICE no tienen tipo reducido: el mínimo no existe. -/
example : tipoReducidoMinimoEnMilesimas .caracteristicasEspeciales = none := by decide

/-- [TRLRHL 72.5] El mínimo rústico es 0,075 %, que en milésimas son 75. -/
example : tipoReducidoMinimoEnMilesimas .rustico = some 75 := by decide

/-- [TRLRHL 72.5] El 0,1 % justo de los urbanos entra. -/
example : TipoReducidoValido .urbano 100 := by decide

/-- [TRLRHL 72.5] El 0,099 % no llega. -/
example : ¬ TipoReducidoValido .urbano 99 := by decide

/-- [TRLRHL 72.5] Ningún tipo reducido es válido para los BICE, por alto que sea. -/
example : ¬ TipoReducidoValido .caracteristicasEspeciales 100 := by decide

/-- [TRLRHL 72.5] Los tipos reducidos duran como máximo seis años. -/
example : duracionMaximaTiposReducidos = 6 := by decide

/-- [TRLRHL 72.6] El 30 de junio entra en plazo: es anterior al 1 de julio. -/
example : AprobadoEnPlazoTiposIBI { mes := 6, dia := 30 } := by decide

/-- [TRLRHL 72.6] Frontera: el 1 de julio ya no es «antes del 1 de julio». -/
example : ¬ AprobadoEnPlazoTiposIBI { mes := 7, dia := 1 } := by decide

/-- [TRLRHL 72.6] Solo cuenta el mes: el 31 de enero entra aunque el día no exista en febrero. -/
example : AprobadoEnPlazoTiposIBI { mes := 1, dia := 31 } := by decide

/-- [TRLRHL 72.6] Y con el mismo mes la comparación es por días: el día 0 del mes de julio es
anterior al día 1 y entra en plazo. -/
example : AprobadoEnPlazoTiposIBI { mes := 7, dia := 0 } := by decide

/-- [TRLRHL 72.7] Sin acuerdo del nuevo ayuntamiento se mantiene el tipo del municipio de
origen. -/
example : tipoAplicableAlInmuebleRecibido 40 none = 40 := by decide

/-- [TRLRHL 72.7] Con acuerdo se aplica el tipo del nuevo ayuntamiento. -/
example : tipoAplicableAlInmuebleRecibido 40 (some 60) = 60 := by decide

/-! ### 6. Arts. 72.4 bis, 72.4 ter, 73 a 75: recargos, bonificaciones y devengo -/

/-- [TRLRHL 72.4 bis] Desocupación de más de dos años y cuatro inmuebles: es desocupación
permanente aunque el municipio no sea zona tensionada. -/
example : DesocupadoPermanente false 3 4 := by decide

/-- [TRLRHL 72.4 bis] Frontera: con tres inmuebles no hay desocupación permanente fuera de las
zonas tensionadas. -/
example : ¬ DesocupadoPermanente false 3 3 := by decide

/-- [TRLRHL 72.4 bis] En zona tensionada basta la desocupación con un solo inmueble. -/
example : DesocupadoPermanente true 3 1 := by decide

/-- [TRLRHL 72.4 bis] Frontera de los años: dos años justos no son «más de dos años». -/
example : ¬ DesocupadoPermanente true 2 10 := by decide

/-- [TRLRHL 72.4 bis] Recargo máximo fuera de zona tensionada: más de tres años y varios inmuebles
suman el 150 %. -/
example : recargoDesocupacion {} { aniosDeDesocupacion := 4, inmueblesDesocupadosDelTitular := 4 } =
    15000 := by decide

/-- [TRLRHL 72.4 bis] Sin pasar de tres años el recargo del primer tramo es el 50 %, que con los
cincuenta puntos adicionales de los varios inmuebles llega al 100 %. -/
example : recargoDesocupacion {} { aniosDeDesocupacion := 2, inmueblesDesocupadosDelTitular := 4 } =
    10000 := by decide

/-- [TRLRHL 72.4 bis] Con un solo inmueble desocupado no hay puntos adicionales. -/
example : recargoDesocupacion {} { aniosDeDesocupacion := 4, inmueblesDesocupadosDelTitular := 1 } =
    10000 := by decide

/-- [TRLRHL 72.4 bis] Con la lectura que no acumula los cincuenta puntos, el máximo se queda en el
100 %. -/
example : recargoDesocupacion { recargoDesocupadosAcumulaLosCincuentaPuntos := false }
    { aniosDeDesocupacion := 4, inmueblesDesocupadosDelTitular := 4 } = 10000 := by decide

/-- [TRLRHL 72.4 bis] En zona tensionada el 100 % exige cuatro inmuebles y no depende de los
años. -/
example : recargoDesocupacion {}
    { zonaDeMercadoResidencialTensionado := true, aniosDeDesocupacion := 0,
      inmueblesDesocupadosDelTitular := 4 } = 10000 := by decide

/-- [TRLRHL 72.4 bis] En zona tensionada, con cuatro inmuebles y más de tres años se llega al
150 %. -/
example : recargoDesocupacion {}
    { zonaDeMercadoResidencialTensionado := true, aniosDeDesocupacion := 4,
      inmueblesDesocupadosDelTitular := 4 } = 15000 := by decide

/-- [TRLRHL 72.4 bis] En zona tensionada con tres inmuebles y muchos años el recargo se queda en el
50 %. -/
example : recargoDesocupacion {}
    { zonaDeMercadoResidencialTensionado := true, aniosDeDesocupacion := 4,
      inmueblesDesocupadosDelTitular := 3 } = 5000 := by decide

/-- [TRLRHL 72.4 ter] Un solo inmueble de uso turístico: 50 %. -/
example : recargoAlojamientoTuristico 1 = 5000 := by decide

/-- [TRLRHL 72.4 ter] Dos inmuebles: 100 %. -/
example : recargoAlojamientoTuristico 2 = 10000 := by decide

/-- [TRLRHL 72.4 ter] Cuatro inmuebles: 150 %. -/
example : recargoAlojamientoTuristico 4 = 15000 := by decide

/-- [TRLRHL 72.4 bis] El recargo se devenga el 31 de diciembre y no el 1 de enero del impuesto. -/
example : devengoRecargoDesocupacion = { mes := 12, dia := 31 } := by decide

/-- [TRLRHL 75.1] El IBI se devenga el 1 de enero. -/
example : fechaDevengoIBI = { mes := 1, dia := 1 } := by decide

/-- [TRLRHL 73.3] La bonificación de las cooperativas agrarias es la mayor de las obligatorias. -/
example : bonificacionMaximaObligatoria .cooperativaAgraria = 9500 := by decide

/-- [TRLRHL 73.1] Frontera del suelo de promotoras: el 49,99 % no es admisible. -/
example : ¬ BonificacionObligatoriaAdmisible .promotoras 4999 := by decide

/-- [TRLRHL 73.1] El 50 % justo sí lo es. -/
example : BonificacionObligatoriaAdmisible .promotoras 5000 := by decide

/-- [TRLRHL 73.1] El 90 % es el techo de las promotoras. -/
example : BonificacionObligatoriaAdmisible .promotoras 9000 := by decide

/-- [TRLRHL 73.1] Frontera: el 90,01 % se pasa del techo. -/
example : ¬ BonificacionObligatoriaAdmisible .promotoras 9001 := by decide

/-- [TRLRHL 73.2] La bonificación de las viviendas de protección oficial no tiene suelo legal: el
0 % es admisible porque el precepto solo pone techo. -/
example : BonificacionObligatoriaAdmisible .viviendaDeProteccionOficial 0 := by decide

/-- [TRLRHL 73.2] Frontera del techo de las viviendas de protección oficial: el 50,01 % no. -/
example : ¬ BonificacionObligatoriaAdmisible .viviendaDeProteccionOficial 5001 := by decide

/-- [TRLRHL 73.1] En defecto de acuerdo se aplica la bonificación máxima de promotoras. -/
example : bonificacionPromotorasEnDefectoDeAcuerdo = 9000 := by decide

/-- [TRLRHL 73.1] La promotora que solicita antes de las obras y ejecuta obras efectivas tiene
derecho. -/
example : TieneDerechoBonificacionPromotoras
    { solicitaAntesDeLasObras := true, obrasDeUrbanizacionOConstruccionEfectiva := true } := by decide

/-- [TRLRHL 73.1] Si el inmueble figura en el inmovilizado, no hay bonificación aunque se solicite
en plazo. -/
example : ¬ TieneDerechoBonificacionPromotoras
    { solicitaAntesDeLasObras := true, obrasDeUrbanizacionOConstruccionEfectiva := true,
      figuraEnElInmovilizado := true } := by decide

/-- [TRLRHL 73.1] Sin solicitud previa al inicio de las obras no hay derecho. -/
example : ¬ TieneDerechoBonificacionPromotoras
    { obrasDeUrbanizacionOConstruccionEfectiva := true } := by decide

/-- [TRLRHL 74.2] La bonificación del límite de incremento no es un porcentaje: no tiene tope. -/
example : maximoBonificacionPotestativa .limiteIncrementoCuotaLiquida = none := by decide

/-- [TRLRHL 74.5] La bonificación por energía solar tiene un tope del 50 %. -/
example : maximoBonificacionPotestativa .energiaSolar = some 5000 := by decide

/-- [TRLRHL 74.2] Por eso ningún porcentaje es admisible en la bonificación del límite de
incremento, ni el 0 %. -/
example : ¬ BonificacionPotestativaAdmisible .limiteIncrementoCuotaLiquida 0 := by decide

/-- [TRLRHL 74.5] El 50 % justo de energía solar entra. -/
example : BonificacionPotestativaAdmisible .energiaSolar 5000 := by decide

/-- [TRLRHL 74.5] Un punto básico más se pasa. -/
example : ¬ BonificacionPotestativaAdmisible .energiaSolar 5001 := by decide

/-- [TRLRHL 74.2] Una cuota íntegra de 1.100 € frente a una cuota líquida anterior de 1.000 € y un
coeficiente del 5 % da una bonificación de 50 €. -/
example : bonificacionLimiteIncremento (euros 1100) (euros 1000) 500 = euros 50 := by decide

/-- [TRLRHL 74.2] Si la cuota no sube por encima del coeficiente, la bonificación es cero y no
negativa. -/
example : bonificacionLimiteIncremento (euros 1000) (euros 1000) 500 = 0 := by decide

/-- [TRLRHL 74.2] La bonificación del límite dura tres períodos como máximo. -/
example : periodosMaximosBonificacionLimite = 3 := by decide

/-- [TRLRHL 75.1] [TRLRHL 102.4] [TRLRHL 109.1] Cada impuesto tiene su momento de devengo y los
anuales coinciden. -/
example : momentoDevengo .ibi = .primeroDeEnero ∧ momentoDevengo .ivtm = .primeroDeEnero ∧
    momentoDevengo .icio = .inicioDeLaObra ∧ momentoDevengo .iivtnu = .fechaDeLaTransmision := by decide

/-- [TRLRHL 75.3] Los efectos catastrales despliegan en el devengo inmediatamente posterior. -/
example : ejercicioDeEfectividad 2026 = 2027 := by decide

/-- [TRLRHL 75.2] El período impositivo del IBI es anual. -/
example : periodosImpositivosPorAnioIBI = 1 := by decide

/-! ### 7. Arts. 78 a 81: hecho imponible y no sujeciones del IAE -/

/-- [TRLRHL 78.1] El ejercicio de una actividad comercial constituye el hecho imponible. -/
example : SujetaIAE .comercial := by decide

/-- [TRLRHL 78.2] Las actividades agrícolas no constituyen el hecho imponible. -/
example : ¬ SujetaIAE .agricola := by decide

/-- [TRLRHL 78.2] La ganadería dependiente tampoco. -/
example : ¬ SujetaIAE .ganaderaDependiente := by decide

/-- [TRLRHL 78.2] Frontera: la ganadería independiente sí. -/
example : SujetaIAE .ganaderaIndependiente := by decide

/-- [TRLRHL 78.2] La actividad profesional no es empresarial a efectos de este apartado. -/
example : EsEmpresarial .profesional = false := by decide

/-- [TRLRHL 78.2.b)] Basta uno de los cuatro casos: la ganadería estabulada fuera de las fincas
rústicas es independiente. -/
example : GanaderiaIndependiente { estabuladaFueraDeLasFincasRusticas := true } := by decide

/-- [TRLRHL 78.2] Sin ninguno de los cuatro casos la ganadería es dependiente. -/
example : ¬ GanaderiaIndependiente {} := by decide

/-- [TRLRHL 81.1] Frontera: con tres años inventariado, la enajenación del activo fijo no está
sujeta. -/
example : NoSujetoActivoFijo { aniosInventariado := 3 } := by decide

/-- [TRLRHL 81.1] Con dos años justos no basta: la ley pide «más de dos años». -/
example : ¬ NoSujetoActivoFijo { aniosInventariado := 2 } := by decide

/-- [TRLRHL 81.3] La exposición con fin exclusivamente decorativo no está sujeta. -/
example : NoSujetoPorExposicionOVentaAislada { finExclusivamenteDecorativo := true } := by decide

/-- [TRLRHL 81.4] Una exposición para la venta sí está sujeta. -/
example : ¬ NoSujetoPorExposicionOVentaAislada {} := by decide

/-- [TRLRHL 83] Es sujeto pasivo quien realiza la actividad sujeta. -/
example : EsSujetoPasivoIAE true := by decide

/-- [TRLRHL 83] Quien no la realiza no lo es. -/
example : ¬ EsSujetoPasivoIAE false := by decide

/-! ### 8. Art. 82: exenciones del IAE y el umbral del millón de euros -/

/-- [TRLRHL 82.1.c)] Las personas físicas están exentas por su sola clase. -/
example : ExentoPorClase .personaFisica = true := by decide

/-- [TRLRHL 82.1.c)] Las sociedades del art. 35.4 de la LGT no lo están por clase: dependen de la
cifra de negocios. -/
example : ExentoPorClase .sociedadCivilOEntidad354 = false := by decide

/-- [TRLRHL 82.4] La exención de los centros de enseñanza es rogada. -/
example : ExencionRogadaIAE .centroDeEnsenanza = true := by decide

/-- [TRLRHL 82.4] La de la Cruz Roja no. -/
example : ExencionRogadaIAE .cruzRoja = false := by decide

/-- [TRLRHL 82.2] La Cruz Roja no está obligada a presentar declaración de alta. -/
example : ObligadoADeclaracionDeAlta .cruzRoja = false := by decide

/-- [TRLRHL 82.2] Los organismos públicos de investigación sí lo están, aunque su exención sea
rogada. -/
example : ObligadoADeclaracionDeAlta .organismoPublicoDeInvestigacion = true := by decide

/-- [TRLRHL 82.1.b)] Dos primeros períodos impositivos: con uno, la exención de inicio juega. -/
example : ExentoPorInicioDeActividad { periodosDeActividad := 1 } := by decide

/-- [TRLRHL 82.1.b)] Frontera: con dos períodos ya desarrollados se acaba. -/
example : ¬ ExentoPorInicioDeActividad { periodosDeActividad := 2 } := by decide

/-- [TRLRHL 82.1.b)] El inicio bajo otra titularidad cierra la exención desde el primer día. -/
example : ¬ ExentoPorInicioDeActividad
    { periodosDeActividad := 0, inicioBajoOtraTitularidad := true } := by decide

/-- [TRLRHL 82.1.c)] Frontera del umbral: 999.999 € de cifra de negocios deja exenta a la
sociedad. -/
example : ExentoPorCifraDeNegocios
    { clase := .sociedadCivilOEntidad354, incn := euros 999999 } := by decide

/-- [TRLRHL 82.1.c)] Con 1.000.000 € justos se pierde la exención: la ley dice «inferior a». -/
example : ¬ ExentoPorCifraDeNegocios
    { clase := .sociedadCivilOEntidad354, incn := euros 1000000 } := by decide

/-- [TRLRHL 82.1.c), tercer párrafo] El no residente que no opera mediante establecimiento
permanente no entra en la exención de la cifra. -/
example : ¬ ExentoPorCifraDeNegocios
    { clase := .noResidenteConEstablecimientoPermanente, incn := euros 100,
      operaMedianteEstablecimientoPermanente := false } := by decide

/-- [TRLRHL 82.1.c), tercer párrafo] El que sí opera mediante establecimiento permanente, sí. -/
example : ExentoPorCifraDeNegocios
    { clase := .noResidenteConEstablecimientoPermanente, incn := euros 100,
      operaMedianteEstablecimientoPermanente := true } := by decide

/-- [TRLRHL 82.1.c)] La persona física no depende de la cifra: ni siquiera figura en el
supuesto. -/
example : ¬ ExentoPorCifraDeNegocios { clase := .personaFisica, incn := 0 } := by decide

/-- [TRLRHL 82.1.c)] Una persona física con 50 millones de euros de cifra sigue exenta. -/
example : ExentoIAE
    { clase := .personaFisica, incn := euros 50000000, periodosDeActividad := 9 } := by decide

/-- [TRLRHL 82.1.c)] La sociedad que llega al millón y ya lleva cinco períodos no está exenta por
ninguna de las tres vías. -/
example : ¬ ExentoIAE
    { clase := .sociedadCivilOEntidad354, incn := euros 1000000,
      periodosDeActividad := 5 } := by decide

/-- [TRLRHL 82.1.c)] La misma sociedad con un céntimo menos de cifra sí está exenta. -/
example : ExentoIAE
    { clase := .sociedadCivilOEntidad354, incn := eurosC 999999 99,
      periodosDeActividad := 5 } := by decide

/-- [TRLRHL 82.4] El centro de enseñanza que no insta la exención rogada no está exento. -/
example : ¬ ExentoIAE { clase := .centroDeEnsenanza, periodosDeActividad := 5 } := by decide

/-- [TRLRHL 82.4] Instándola, sí. -/
example : ExentoIAE
    { clase := .centroDeEnsenanza, periodosDeActividad := 5, solicitada := true } := by decide

/-- [TRLRHL 82.1.g)] La Cruz Roja está exenta de oficio, sin solicitud y sin límite de cifra. -/
example : ExentoIAE { clase := .cruzRoja, periodosDeActividad := 5 } := by decide

/-! ### 9. Arts. 84 a 88: cuota, coeficientes y bonificaciones del IAE -/

/-- [TRLRHL 84] [TRLRHL 86] Una cuota de tarifa de 1.000 € con coeficiente 1,29 y situación
neutra da 1.290 €. -/
example : cuotaTributariaIAE (euros 1000) 12900 10000 = euros 1290 := by decide

/-- [TRLRHL 86] Frontera del primer tramo: 5.000.000 € siguen en el 1,29. -/
example : coeficienteDePonderacion (euros 5000000) = 12900 := by decide

/-- [TRLRHL 86] Un euro más ya aplica el 1,30. -/
example : coeficienteDePonderacion (euros 5000001) = 13000 := by decide

/-- [TRLRHL 86] Frontera del cuarto tramo: 100.000.000 € aún al 1,33. -/
example : coeficienteDePonderacion (euros 100000000) = 13300 := by decide

/-- [TRLRHL 86] Por encima de 100 millones, el 1,35. -/
example : coeficienteDePonderacion (euros 100000001) = 13500 := by decide

/-- [TRLRHL 86] Sin cifra de negocios el coeficiente de la tabla es el más bajo, el 1,29. -/
example : coeficienteDePonderacion 0 = 12900 := by decide

/-- [TRLRHL 86] Pero quien no tiene cifra neta de negocio aplica el 1,31, no el 1,29. -/
example : coeficienteAplicableIAE true 0 = 13100 := by decide

/-- [TRLRHL 86] Con cifra de negocios cero pero declarada, se aplica la tabla. -/
example : coeficienteAplicableIAE false 0 = 12900 := by decide

/-- [TRLRHL 87.1] Los coeficientes de situación caben entre 0,4 y 3,8. -/
example : escalaDeSituacionValida [4000, 20000, 38000] = true := by decide

/-- [TRLRHL 87.2] Frontera inferior: 0,399 no cabe en la escala. -/
example : escalaDeSituacionValida [3999] = false := by decide

/-- [TRLRHL 87.2] Frontera superior: 3,801 tampoco. -/
example : escalaDeSituacionValida [38001] = false := by decide

/-- [TRLRHL 87.1] La escala vacía es válida por vacuidad: el modelo no exige categorías. -/
example : escalaDeSituacionValida [] = true := by decide

/-- [TRLRHL 87.2] El 0,4 justo es un coeficiente de situación válido. -/
example : CoeficienteDeSituacionValido 4000 := by decide

/-- [TRLRHL 87.2] El 0,399 no. -/
example : ¬ CoeficienteDeSituacionValido 3999 := by decide

/-- [TRLRHL 87.2] El 3,801 tampoco. -/
example : ¬ CoeficienteDeSituacionValido 38001 := by decide

/-- [TRLRHL 87.3] Dos categorías de calle son el mínimo legal. -/
example : CategoriasDeCalleValidas 2 := by decide

/-- [TRLRHL 87.3] Una sola categoría no cabe. -/
example : ¬ CategoriasDeCalleValidas 1 := by decide

/-- [TRLRHL 87.3] Nueve categorías son el máximo legal. -/
example : CategoriasDeCalleValidas 9 := by decide

/-- [TRLRHL 87.3] Diez ya no. -/
example : ¬ CategoriasDeCalleValidas 10 := by decide

/-- [TRLRHL 87.5] Una distancia de 0,10 justa entre categorías contiguas basta. -/
example : DiferenciaSuficiente 5000 6000 := by decide

/-- [TRLRHL 87.5] Frontera: 0,099 no basta. -/
example : ¬ DiferenciaSuficiente 5000 5999 := by decide

/-- [TRLRHL 87.5] Con las categorías invertidas la distancia se trunca a cero: la propiedad solo
tiene sentido en el orden de la escala. -/
example : ¬ DiferenciaSuficiente 6000 5000 := by decide

/-- [TRLRHL 88.1] La bonificación de las cooperativas es obligatoria. -/
example : BonificacionObligatoriaIAE .cooperativas = true := by decide

/-- [TRLRHL 88.2.f)] La de los puntos de recarga no lo es. -/
example : BonificacionObligatoriaIAE .puntosDeRecarga = false := by decide

/-- [TRLRHL 88.1.a)] La bonificación de las cooperativas se remite a la Ley 20/1990: no tiene tope
propio. -/
example : maximoBonificacionIAE .cooperativas = none := by decide

/-- [TRLRHL 88.1.a)] Por eso ningún porcentaje es admisible en ella, ni el más pequeño. -/
example : ¬ BonificacionIAEAdmisible .cooperativas 0 := by decide

/-- [TRLRHL 88.2.e)] El 95 % justo de la bonificación por interés municipal entra. -/
example : BonificacionIAEAdmisible .actividadDeInteresMunicipal 9500 := by decide

/-- [TRLRHL 88.2.b)] La bonificación por creación de empleo no pasa del 50 %. -/
example : ¬ BonificacionIAEAdmisible .creacionDeEmpleo 5001 := by decide

/-- [TRLRHL 88.1.b)] La bonificación por inicio de actividad dura cinco años. -/
example : aniosBonificacionPorInicioIAE = 5 := by decide

/-- [TRLRHL 86] Los cinco coeficientes de la tabla están entre 1,29 y 1,35. -/
example : CoeficientesDePonderacionEnElRango coeficientesDePonderacion = true := by decide

/-! ### 10. Arts. 89, 90 y 134.2: período impositivo, prorrateo y recargo provincial del IAE -/

/-- [TRLRHL 89.2] El alta en el primer trimestre prorratea cuatro trimestres, con el de comienzo
incluido. -/
example : trimestresQueRestanDelAlta 1 = 4 := by decide

/-- [TRLRHL 89.2] El alta en el cuarto trimestre prorratea uno. -/
example : trimestresQueRestanDelAlta 4 = 1 := by decide

/-- [TRLRHL 89.2] El alta en el quinto trimestre no prorratea nada. -/
example : trimestresQueRestanDelAlta 5 = 0 := by decide

/-- [TRLRHL 89.2] La baja en el primer trimestre excluye el del cese: cero trimestres. -/
example : trimestresHastaLaBaja 1 = 0 := by decide

/-- [TRLRHL 89.2] La baja en el cuarto trimestre prorratea tres. -/
example : trimestresHastaLaBaja 4 = 3 := by decide

/-- [TRLRHL 89.2] El trimestre de comienzo no se valida: con cinco trimestres la cuota prorrateada
supera la anual. -/
example : cuotaProrrateadaIAE (euros 100) 5 = euros 125 := by decide

/-- [TRLRHL 89.2] Dos trimestres de una cuota anual de 100 € son 50 €. -/
example : cuotaProrrateadaIAE (euros 100) 2 = euros 50 := by decide

/-- [TRLRHL 85.3] Solo las cuotas municipales soportan el coeficiente de situación y el recargo
provincial. -/
example : SoportaCoeficienteYRecargo .municipal = true ∧
    SoportaCoeficienteYRecargo .provincial = false ∧
      SoportaCoeficienteYRecargo .nacional = false := by decide

/-- [TRLRHL 134.2] La base del recargo es la cuota de tarifa ponderada, sin el coeficiente de
situación. -/
example : baseDelRecargoProvincial (euros 1000) 13000 = euros 1300 := by decide

/-- [TRLRHL 134.2] Con el recargo máximo del 40 %, 1.300 € se giran por 1.820 €. -/
example : cuotaConRecargoProvincial (euros 1300) 4000 = euros 1820 := by decide

/-- [TRLRHL 134.2] El recargo provincial no puede pasar del 40 %. -/
example : RecargoProvincialValido 4000 := by decide

/-- [TRLRHL 134.2] Frontera: 40,01 % no es admisible. -/
example : ¬ RecargoProvincialValido 4001 := by decide

/-! ### 11. Arts. 92 y 93: hecho imponible, no sujeciones y exenciones del IVTM -/

/-- [TRLRHL 92.2] El vehículo matriculado y no dado de baja es apto para circular. -/
example : AptoParaCircular { matriculado := true } := by decide

/-- [TRLRHL 92.2] El vehículo no matriculado no lo es. -/
example : ¬ AptoParaCircular {} := by decide

/-- [TRLRHL 92.2] Los permisos temporales y la matrícula turística bastan por sí solos. -/
example : AptoParaCircular { permisoTemporalOMatriculaTuristica := true } := by decide

/-- [TRLRHL 92.2] El vehículo dado de baja no es apto aunque figure matriculado. -/
example : ¬ AptoParaCircular { matriculado := true, bajaEnElRegistro := true } := by decide

/-- [TRLRHL 92.2] Salvo que tenga permiso temporal: entonces vuelve a ser apto. -/
example : AptoParaCircular
    { matriculado := true, bajaEnElRegistro := true,
      permisoTemporalOMatriculaTuristica := true } := by decide

/-- [TRLRHL 92.3.a)] La baja por antigüedad del modelo es no sujeción si el vehículo puede
autorizarse para exhibiciones. -/
example : NoSujetoPorExhibicion
    { bajaEnElRegistro := true, bajaPorAntiguedadDelModelo := true } := by decide

/-- [TRLRHL 92.3.a)] La antigüedad del modelo sin baja en el registro no es no sujeción. -/
example : ¬ NoSujetoPorExhibicion { bajaPorAntiguedadDelModelo := true } := by decide

/-- [TRLRHL 92.3.b)] Frontera del remolque: 750 kg de carga útil no están sujetos. -/
example : NoSujetoRemolqueLigero .remolque 750 := by decide

/-- [TRLRHL 92.3.b)] 751 kg ya superan el límite y quedan sujetos. -/
example : ¬ NoSujetoRemolqueLigero .remolque 751 := by decide

/-- [TRLRHL 92.3.b)] La no sujeción es del remolque y no de la carga: un camión de 750 kg no la
tiene. -/
example : ¬ NoSujetoRemolqueLigero .camion 750 := by decide

/-- [TRLRHL 92.1] Un turismo matriculado está sujeto. -/
example : SujetoIVTM { matriculado := true } := by decide

/-- [TRLRHL 92.1] [TRLRHL 92.3.b)] El remolque ligero queda fuera aunque esté matriculado. -/
example : ¬ SujetoIVTM { matriculado := true, clase := .remolque, cargaUtilKg := 750 } := by decide

/-- [TRLRHL 92.3.b)] El remolque de 751 kg entra. -/
example : SujetoIVTM { matriculado := true, clase := .remolque, cargaUtilKg := 751 } := by decide

/-- [TRLRHL 92.3.a)] El vehículo histórico dado de baja y en condiciones de exhibición no está
sujeto. -/
example : ¬ SujetoIVTM
    { matriculado := true, bajaEnElRegistro := true, bajaPorAntiguedadDelModelo := true } := by decide

/-- [TRLRHL 93.1.e)] El grado de discapacidad del 33 % es suficiente. -/
example : GradoDeDiscapacidadSuficiente (some 33) = true := by decide

/-- [TRLRHL 93.1.e)] El 32 % no llega. -/
example : GradoDeDiscapacidadSuficiente (some 32) = false := by decide

/-- [TRLRHL 93.1.e)] Sin grado reconocido no hay exención. -/
example : GradoDeDiscapacidadSuficiente none = false := by decide

/-- [TRLRHL 93.1.e)] [TRLRHL 93.2] Con el 33 % y la solicitud, la exención por movilidad reducida
procede. -/
example : ExentoIVTM
    { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 33, solicitada := true } := by
  decide

/-- [TRLRHL 93.2] Sin solicitud no procede, porque es rogada. -/
example : ¬ ExentoIVTM
    { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 33 } := by decide

/-- [TRLRHL 93.1.e)] Con el 32 % tampoco, aunque se solicite. -/
example : ¬ ExentoIVTM
    { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 32,
      solicitada := true } := by decide

/-- [TRLRHL 93.1.e)] La exención solo alcanza a un vehículo por titular. -/
example : ¬ ExentoIVTM
    { exencion := some .movilidadReducida, gradoDeDiscapacidad := some 33,
      vehiculosYaExentosDelTitular := 1, solicitada := true } := by decide

/-- [TRLRHL 93.1.f)] El transporte público urbano exige más de nueve plazas: diez entran. -/
example : ExentoIVTM { exencion := some .transportePublicoUrbano, plazas := 10 } := by decide

/-- [TRLRHL 93.1.f)] Frontera: nueve plazas, incluida la del conductor, no bastan. -/
example : ¬ ExentoIVTM { exencion := some .transportePublicoUrbano, plazas := 9 } := by decide

/-- [TRLRHL 93.1.g)] La exención agrícola exige la Cartilla de Inspección Agrícola. -/
example : ¬ ExentoIVTM { exencion := some .agricola, solicitada := true } := by decide

/-- [TRLRHL 93.1.g)] Con la cartilla y la solicitud, procede. -/
example : ExentoIVTM
    { exencion := some .agricola, cartillaDeInspeccionAgricola := true, solicitada := true } := by
  decide

/-- [TRLRHL 93.1.d)] La ambulancia está exenta de oficio. -/
example : ExentoIVTM { exencion := some .ambulancia } := by decide

/-- [TRLRHL 93.1] Sin invocar exención no hay exención. -/
example : ¬ ExentoIVTM {} := by decide

/-- [TRLRHL 94] Es sujeto pasivo quien consta en el permiso de circulación. -/
example : EsSujetoPasivoIVTM true := by decide

/-- [TRLRHL 96.1] Solo la primera adquisición hace empezar el período el día de la compra. -/
example : ¬ ElPeriodoEmpiezaElDiaDeLaAdquisicion false := by decide

/-- [TRLRHL 98.1] El IVTM admite autoliquidación. -/
example : AdmiteAutoliquidacion .ivtm = true := by decide

/-- [TRLRHL 77] [TRLRHL 103.4] El IBI no admite autoliquidación, a diferencia del ICIO. -/
example : AdmiteAutoliquidacion .ibi = false ∧ AdmiteAutoliquidacion .icio = true := by decide

/-! ### 12. Arts. 95 y 96: tarifas, coeficiente municipal y prorrateo del IVTM -/

/-- [TRLRHL 95.1] Frontera de los turismos: 7,99 caballos fiscales tributan 12,62 €. -/
example : tarifaIVTM .turismo 799 = 1262 := by decide

/-- [TRLRHL 95.1] 8,00 caballos fiscales ya tributan 34,08 €. -/
example : tarifaIVTM .turismo 800 = 3408 := by decide

/-- [TRLRHL 95.1] Hasta 11,99 caballos fiscales se mantiene el tramo. -/
example : tarifaIVTM .turismo 1199 = 3408 := by decide

/-- [TRLRHL 95.1] 12,00 caballos fiscales saltan a 71,94 €. -/
example : tarifaIVTM .turismo 1200 = 7194 := by decide

/-- [TRLRHL 95.1] Hasta 19,99 caballos fiscales, 89,61 €. -/
example : tarifaIVTM .turismo 1999 = 8961 := by decide

/-- [TRLRHL 95.1] El turismo de 20,00 caballos fiscales o más tributa 112 €. -/
example : tarifaIVTM .turismo 2000 = 11200 := by decide

/-- [TRLRHL 95.1] Frontera de los autobuses: 21 plazas ya pagan 118,64 €. -/
example : tarifaIVTM .autobus 21 = 11864 := by decide

/-- [TRLRHL 95.1] Más de 50 plazas: 148,30 €. -/
example : tarifaIVTM .autobus 51 = 14830 := by decide

/-- [TRLRHL 95.1] Frontera de los camiones: 1.000 kg de carga útil pagan 83,30 €. -/
example : tarifaIVTM .camion 1000 = 8330 := by decide

/-- [TRLRHL 95.1] A partir de 10.000 kg, 148,30 €. -/
example : tarifaIVTM .camion 10000 = 14830 := by decide

/-- [TRLRHL 95.1] Frontera de los tractores: 25,00 caballos fiscales aún pagan 27,77 €. -/
example : tarifaIVTM .tractor 2500 = 2777 := by decide

/-- [TRLRHL 95.1] 25,01 ya pagan 83,30 €. -/
example : tarifaIVTM .tractor 2501 = 8330 := by decide

/-- [TRLRHL 95.1] Los remolques de 1.000 kg ya no están en el tramo de 17,67 €. -/
example : tarifaIVTM .remolque 1000 = 2777 := by decide

/-- [TRLRHL 95.1] El ciclomotor paga una cuota fija de 4,42 €. -/
example : tarifaIVTM .ciclomotor 5000 = 442 := by decide

/-- [TRLRHL 95.1] Frontera de las motocicletas: hasta 125 cc, 4,42 €. -/
example : tarifaIVTM .motocicleta 125 = 442 := by decide

/-- [TRLRHL 95.1] 126 cc ya pagan 7,57 €. -/
example : tarifaIVTM .motocicleta 126 = 757 := by decide

/-- [TRLRHL 95.1] Por encima de 1.000 cc, 60,58 €. -/
example : tarifaIVTM .motocicleta 1001 = 6058 := by decide

/-- [TRLRHL 95.4] El coeficiente municipal del IVTM no puede pasar de 2. -/
example : CoeficienteIVTMValido coeficienteIVTMMaximo := by decide

/-- [TRLRHL 95.4] Frontera: 2,0001 ya no es admisible. -/
example : ¬ CoeficienteIVTMValido 20001 := by decide

/-- [TRLRHL 95.4] El coeficiente máximo duplica exactamente la tarifa. -/
example : cuotaIVTMConCoeficiente 1262 20000 = 2524 := by decide

/-- [TRLRHL 95.6.c)] La bonificación del vehículo histórico puede llegar al 100 %. -/
example : maximoBonificacionIVTM .vehiculoHistorico = 10000 := by decide

/-- [TRLRHL 95.6.a)] La bonificación por carburante se queda en el 75 %. -/
example : BonificacionIVTMAdmisible .porClaseDeCarburante 7500 := by decide

/-- [TRLRHL 95.6.a)] Frontera: 75,01 % ya no es admisible. -/
example : ¬ BonificacionIVTMAdmisible .porClaseDeCarburante 7501 := by decide

/-- [TRLRHL 95.6.c)] Con veinticinco años el vehículo es histórico. -/
example : EsVehiculoHistorico antiguedadMinimaVehiculoHistorico := by decide

/-- [TRLRHL 95.6.c)] Frontera: con veinticuatro años todavía no. -/
example : ¬ EsVehiculoHistorico 24 := by decide

/-- [TRLRHL 96.3] Con la lectura adoptada, la primera adquisición en el segundo trimestre
prorratea tres trimestres. -/
example : trimestresDeLaPrimeraAdquisicion {} 2 = 3 := by decide

/-- [TRLRHL 96.3] Con la lectura alternativa prorratea dos. -/
example : trimestresDeLaPrimeraAdquisicion
    { prorrateoIVTMIncluyeElTrimestreDeLaPrimeraAdquisicion := false } 2 = 2 := by decide

/-- [TRLRHL 96.3] La baja definitiva en el primer trimestre no prorratea nada. -/
example : trimestresDeLaBajaDefinitiva 1 = 0 := by decide

/-- [TRLRHL 96.3] La baja en el cuarto trimestre prorratea tres. -/
example : trimestresDeLaBajaDefinitiva 4 = 3 := by decide

/-- [TRLRHL 96.3] Tres trimestres de una cuota anual de 100 € son 75 €. -/
example : cuotaProrrateadaIVTM (euros 100) 3 = euros 75 := by decide

/-! ### 13. Arts. 100 a 102: hecho imponible, exención, sujeto pasivo, base y tipo del ICIO -/

/-- [TRLRHL 100.1] Está sujeta la obra que exige licencia y cuya competencia es municipal. -/
example : SujetaICIO
    { exigeLicenciaODeclaracionResponsable := true, competenciaMunicipal := true } := by decide

/-- [TRLRHL 100.1] La sujeción no depende de haber obtenido la licencia. -/
example : SujetaICIO
    { exigeLicenciaODeclaracionResponsable := true, competenciaMunicipal := true,
      licenciaObtenida := false } := by decide

/-- [TRLRHL 100.1] Si la competencia no es municipal, la obra no está sujeta. -/
example : ¬ SujetaICIO { exigeLicenciaODeclaracionResponsable := true } := by decide

/-- [TRLRHL 100.2] La obra pública destinada a infraestructuras está exenta. -/
example : ExentaICIO
    { exigeLicenciaODeclaracionResponsable := true, competenciaMunicipal := true,
      titularidadPublica := true, destinadaAInfraestructuraPublica := true } := by decide

/-- [TRLRHL 100.2] La titularidad pública sin destino a infraestructura no exime. -/
example : ¬ ExentaICIO
    { exigeLicenciaODeclaracionResponsable := true, competenciaMunicipal := true,
      titularidadPublica := true } := by decide

/-- [TRLRHL 101.1] Es contribuyente quien soporta el coste de la obra. -/
example : EsContribuyenteICIO true := by decide

/-- [TRLRHL 101.2] Es sustituto quien solicita la licencia cuando la obra no la realiza el
contribuyente. -/
example : EsSustitutoICIO false true := by decide

/-- [TRLRHL 101.2] Si la obra la realiza el contribuyente no hay sustituto. -/
example : ¬ EsSustitutoICIO true true := by decide

/-- [TRLRHL 102.1] Solo el coste de ejecución material integra la base imponible. -/
example : IntegraLaBaseICIO .ejecucionMaterial := by decide

/-- [TRLRHL 102.1] El IVA no la integra. -/
example : ¬ IntegraLaBaseICIO .iva := by decide

/-- [TRLRHL 102.1] El beneficio empresarial del contratista tampoco. -/
example : ¬ IntegraLaBaseICIO .beneficioEmpresarialDelContratista := by decide

/-- [TRLRHL 102.1] Una obra de 100.000 € de ejecución material y 21.000 € de IVA tiene 100.000 € de
base imponible. -/
example : baseImponibleICIO { ejecucionMaterial := euros 100000, iva := euros 21000 } =
    euros 100000 := by decide

/-- [TRLRHL 102.1] El IVA queda fuera de la base y por eso suma entre los costes excluidos. -/
example : sumaCostesExcluidosDeLaBase { ejecucionMaterial := euros 100000, iva := euros 21000 } =
    euros 21000 := by decide

/-- [TRLRHL 102.1] El coste total de la obra suma la ejecución material y los conceptos
excluidos. -/
example : costeTotalDeLaObra
    { ejecucionMaterial := euros 100000, iva := euros 21000,
      honorariosDeProfesionales := euros 9000 } = euros 130000 := by decide

/-- [TRLRHL 102.3] El tipo del ICIO no puede exceder del 4 %. -/
example : TipoICIOValido tipoMaximoICIO := by decide

/-- [TRLRHL 102.3] Frontera: el 4,01 % ya no es admisible. -/
example : ¬ TipoICIOValido 401 := by decide

/-- [TRLRHL 102.3] El 0 % sí lo es: el precepto pone techo y no suelo. -/
example : TipoICIOValido 0 := by decide

/-- [TRLRHL 102.2] Una base de 100.000 € al 4 % da 4.000 € de cuota. -/
example : cuotaICIO (euros 100000) 400 = euros 4000 := by decide

/-- [TRLRHL 102.2] Con tipo cero la cuota es cero. -/
example : cuotaICIO (euros 100000) 0 = 0 := by decide

/-! ### 14. Art. 103: bonificaciones del ICIO y liquidación definitiva -/

/-- [TRLRHL 103.2.a)] La bonificación por interés municipal llega al 95 %. -/
example : maximoBonificacionICIO .especialInteresOUtilidadMunicipal = 9500 := by decide

/-- [TRLRHL 103.2.b)] Frontera de la bonificación por energía solar: 95,01 % no es admisible. -/
example : ¬ BonificacionICIOAdmisible .energiaSolar 9501 := by decide

/-- [TRLRHL 103.2] Una bonificación del 50 % sobre 1.000 € deja 500 €. -/
example : aplicarBonificacionICIO (euros 1000) 5000 = euros 500 := by decide

/-- [TRLRHL 103.2] Dos bonificaciones del 50 % se encadenan: cada una opera sobre la cuota
resultante de la anterior y quedan 2.500 € de 10.000. -/
example : cuotaTrasLasBonificaciones (euros 10000) [5000, 5000] = euros 2500 := by decide

/-- [TRLRHL 103.2] Sin bonificaciones la cuota no se altera. -/
example : cuotaTrasLasBonificaciones (euros 1000) [] = euros 1000 := by decide

/-- [TRLRHL 103.1] Si el coste real supera el provisional, se exige la diferencia. -/
example : resultadoDeLaLiquidacion (euros 100) (euros 200) = .seExige := by decide

/-- [TRLRHL 103.1] Si baja, se reintegra. -/
example : resultadoDeLaLiquidacion (euros 200) (euros 100) = .seReintegra := by decide

/-- [TRLRHL 103.1] Frontera: con costes iguales no hay nada que girar. -/
example : resultadoDeLaLiquidacion (euros 200) (euros 200) = .sinDiferencia := by decide

/-! ### 15. Arts. 104 a 106: hecho imponible, no sujeciones, exenciones y sujeto pasivo del IIVTNU -/

/-- [TRLRHL 104.1] El incremento de un terreno urbano puesto de manifiesto constituye el hecho
imponible. -/
example : HechoImponibleIIVTNU true true := by decide

/-- [TRLRHL 104.1] Sin incremento puesto de manifiesto no hay hecho imponible. -/
example : ¬ HechoImponibleIIVTNU false true := by decide

/-- [TRLRHL 104.2] Sobre un terreno rústico tampoco. -/
example : ¬ HechoImponibleIIVTNU true false := by decide

/-- [TRLRHL 105.1] [TRLRHL 105.2] Sin exención por el acto ni por el sujeto no hay exención. -/
example : ¬ ExentoIIVTNU none none := by decide

/-- [TRLRHL 105.1.c)] La dación en pago de la vivienda habitual está exenta. -/
example : ExentoIIVTNU (some .dacionEnPagoDeLaViviendaHabitual) none := by decide

/-- [TRLRHL 105.2.f)] La Cruz Roja está exenta por el sujeto. -/
example : ExentoIIVTNU none (some .cruzRoja) := by decide

/-- [TRLRHL 106.1] En las transmisiones lucrativas es contribuyente el adquirente. -/
example : contribuyenteIIVTNU .lucrativa = .adquirente := by decide

/-- [TRLRHL 106.1] En las onerosas, el transmitente. -/
example : contribuyenteIIVTNU .onerosa = .transmitente := by decide

/-- [TRLRHL 106.2] En la onerosa con transmitente persona física no residente, el adquirente es
sustituto. -/
example : EsSustitutoElAdquirente .onerosa true := by decide

/-- [TRLRHL 106.2] Si el transmitente reside en España, no hay sustituto. -/
example : ¬ EsSustitutoElAdquirente .onerosa false := by decide

/-- [TRLRHL 106.2] En la lucrativa el adquirente es contribuyente y nunca sustituto. -/
example : ¬ EsSustitutoElAdquirente .lucrativa true := by decide

/-- [TRLRHL 104.2] Los terrenos rústicos no están sujetos. -/
example : ¬ SujetoPorLaNaturalezaDelTerreno .rustico := by decide

/-- [TRLRHL 104.2] Los bienes de características especiales, sí. -/
example : SujetoPorLaNaturalezaDelTerreno .caracteristicasEspeciales := by decide

/-- [TRLRHL 104.3] [TRLRHL 104.4] Sin supuesto de no sujeción por el título, no hay no
sujeción. -/
example : ¬ NoSujetaPorElTitulo none := by decide

/-- [TRLRHL 104.4] La aportación a la SAREB no está sujeta. -/
example : NoSujetaPorElTitulo (some .aportacionOSAREB) := by decide

/-! ### 16. Art. 104.5: valores del terreno y proporción del suelo -/

/-- Transmisión de un inmueble con un suelo del 30 %: 200.000 € de valor de título y 210.000 €
comprobado al transmitir, 150.000 € de título y 140.000 € comprobado al adquirir. -/
def valoresTransmision : ValoresDelTerreno :=
  { valorDelTituloDeTransmision := euros 200000
    valorComprobadoDeTransmision := euros 210000
    valorDelTituloDeAdquisicion := euros 150000
    valorComprobadoDeAdquisicion := euros 140000
    valorCatastralDelTerreno := euros 60000
    valorCatastralTotal := euros 200000 }

/-- Transmisión sin incremento: el mismo valor de título al transmitir y al adquirir. -/
def valoresSinIncremento : ValoresDelTerreno :=
  { valorDelTituloDeTransmision := euros 150000
    valorDelTituloDeAdquisicion := euros 150000
    valorCatastralDelTerreno := euros 60000
    valorCatastralTotal := euros 200000 }

/-- Transmisión con un incremento real muy inferior al objetivo: 2.000 € más de valor de título. -/
def valoresConIncrementoEscaso : ValoresDelTerreno :=
  { valorDelTituloDeTransmision := euros 152000
    valorDelTituloDeAdquisicion := euros 150000
    valorCatastralDelTerreno := euros 60000
    valorCatastralTotal := euros 200000 }

/-- [TRLRHL 104.5] Se toma el mayor entre el valor del título y el comprobado. -/
example : valorDeTransmision valoresTransmision = euros 210000 := by decide

/-- [TRLRHL 104.5] También al adquirir: el comprobado de 140.000 € no desplaza al de título. -/
example : valorDeAdquisicion valoresTransmision = euros 150000 := by decide

/-- [TRLRHL 104.5] Un suelo de 60.000 € sobre 200.000 € de valor catastral total son 3.000 puntos
básicos, el 30 %. -/
example : proporcionDelTerreno valoresTransmision = 3000 := by decide

/-- [TRLRHL 104.5] El valor del suelo transmitido aplica la proporción al mayor de los valores de
transmisión. -/
example : valorDelSueloTransmitido valoresTransmision = euros 63000 := by decide

/-- [TRLRHL 104.5] El valor del suelo adquirido aplica la misma proporción. -/
example : valorDelSueloAdquirido valoresTransmision = euros 45000 := by decide

/-- [TRLRHL 104.5] El incremento real del suelo es la diferencia entre ambos. -/
example : incrementoRealDelSuelo valoresTransmision = euros 18000 := by decide

/-- [TRLRHL 104.5] Con esos valores hay incremento y por tanto sujeción. -/
example : ExisteIncremento valoresTransmision := by decide

/-- [TRLRHL 104.5] Sin valor catastral total la proporción es cero —división de `Nat` por cero— y
el incremento también. -/
example : proporcionDelTerreno {} = 0 ∧ incrementoRealDelSuelo {} = 0 := by decide

/-- [TRLRHL 104.5] Sin valores no hay incremento ni sujeción. -/
example : ¬ ExisteIncremento {} := by decide

/-- [TRLRHL 104.5] Transmitir por lo que se adquirió no genera incremento. -/
example : incrementoRealDelSuelo valoresSinIncremento = 0 := by decide

/-- [TRLRHL 104.5] [TRLRHL 108.2] Y sin incremento la cuota es cero, aunque se inste el método
real y el tipo sea el máximo. -/
example : cuotaIIVTNU {} { valores := valoresSinIncremento } 3000 0 = 0 := by decide

/-! ### 17. Art. 107.4: coeficientes máximos por período de generación -/

/-- [TRLRHL 107.1] Sin años de tenencia no hay años computables. -/
example : aniosComputables 0 = 0 := by decide

/-- [TRLRHL 107.1] Con veinticinco años de tenencia se computan veinte. -/
example : aniosComputables 25 = 20 := by decide

/-- [TRLRHL 107.4] El coeficiente del período inferior a un año es 0,17. -/
example : coeficienteMaximoPorAnios 0 = 1700 := by decide

/-- [TRLRHL 107.4] El de un año, 0,16. -/
example : coeficienteMaximoPorAnios 1 = 1600 := by decide

/-- [TRLRHL 107.4] El noveno año alcanza el máximo de la tabla, 0,25. -/
example : coeficienteMaximoPorAnios 9 = 2500 := by decide

/-- [TRLRHL 107.4] El décimo baja a 0,22. -/
example : coeficienteMaximoPorAnios 10 = 2200 := by decide

/-- [TRLRHL 107.4] El decimonoveno es el último de la tabla, 0,20. -/
example : coeficienteMaximoPorAnios 19 = 2000 := by decide

/-- [TRLRHL 107.4] A los veinte años el techo es 0,30. -/
example : coeficienteMaximoPorAnios 20 = 3000 := by decide

/-- [TRLRHL 107.4] Frontera del techo: con veinticinco años no sube del 0,30. -/
example : coeficienteMaximoPorAnios 25 = 3000 := by decide

/-- [TRLRHL 107.4, párrafo 3.º] Con siete meses completos y la lectura adoptada, el coeficiente
prorrateado es 933 puntos básicos (0,16 × 7 / 12). -/
example : coeficienteInferiorAUnAnio {} 7 = 933 := by decide

/-- [TRLRHL 107.4, párrafo 3.º] Con la lectura alternativa se aplica el 0,17 de la fila del período
inferior al año. -/
example : coeficienteInferiorAUnAnio
    { prorrateoMenosDeUnAnioSobreElCoeficienteDeUnAnio := false } 7 = 1700 := by decide

/-- [TRLRHL 107.4, párrafo 3.º] Doce meses completos agotan el coeficiente anual. -/
example : coeficienteInferiorAUnAnio {} 12 = 1600 := by decide

/-- [TRLRHL 107.4, párrafo 3.º] Cero meses de generación dan coeficiente cero y no el 0,17. -/
example : coeficienteInferiorAUnAnio {} 0 = 0 := by decide

/-- [TRLRHL 107.4] El coeficiente aplicable elige el de la tabla cuando se completa al menos un
año. -/
example : coeficienteAplicable {} 3 5 = 1700 := by decide

/-- [TRLRHL 107.4] Con veinte años completos aplica el techo. -/
example : coeficienteAplicable {} 20 0 = 3000 := by decide

/-- [TRLRHL 107.4] Sin años completos, prorratea los meses. -/
example : coeficienteAplicable {} 0 7 = 933 := by decide

/-! ### 18. Art. 107: valor del terreno en el devengo y base imponible -/

/-- [TRLRHL 107.2] Sin coeficiente reductor ni reducción, el valor del terreno es el catastral. -/
example : valorDelTerrenoEnElDevengo (euros 100000) 0 0 = euros 100000 := by decide

/-- [TRLRHL 107.2.a)] El coeficiente reductor máximo del 15 % rebaja el terreno a 85.000 €. -/
example : valorDelTerrenoEnElDevengo (euros 100000) 1500 0 = euros 85000 := by decide

/-- [TRLRHL 107.3] La reducción máxima del 60 % deja 40.000 €. -/
example : valorDelTerrenoEnElDevengo (euros 100000) 0 6000 = euros 40000 := by decide

/-- [TRLRHL 107.2] [TRLRHL 107.3] Los dos correctores se encadenan: 85.000 € con la reducción del
60 % son 34.000 €. -/
example : valorDelTerrenoEnElDevengo (euros 100000) 1500 6000 = euros 34000 := by decide

/-- [TRLRHL 107.2.a)] El coeficiente reductor de actualización no puede pasar del 15 %. -/
example : CoeficienteReductorDeActualizacionAdmisible coeficienteReductorDeActualizacionMaximo := by
  decide

/-- [TRLRHL 107.2.a)] Frontera: el 15,01 % ya no es admisible. -/
example : ¬ CoeficienteReductorDeActualizacionAdmisible 1501 := by decide

/-- [TRLRHL 107.3] La reducción por valoración colectiva no puede pasar del 60 %. -/
example : ReduccionPorValoracionColectivaAdmisible reduccionPorValoracionColectivaMaxima := by decide

/-- [TRLRHL 107.3] Frontera: el 60,01 % ya no es admisible. -/
example : ¬ ReduccionPorValoracionColectivaAdmisible 6001 := by decide

/-- [TRLRHL 107.3.a)] La reducción dura los cinco primeros años. -/
example : aniosDeLaReduccionPorValoracionColectiva = 5 := by decide

/-- [TRLRHL 107.2] El valor del terreno de los datos de la transmisión es el catastral corregido. -/
example : valorDelTerreno { valores := valoresTransmision } = euros 60000 := by decide

/-- [TRLRHL 107.1] Con diez años completos y 60.000 € de terreno, la base objetiva es el 0,22 del
valor: 13.200 €. -/
example : baseObjetiva {} { valores := valoresTransmision, aniosCompletosDeGeneracion := 10 } =
    euros 13200 := by decide

/-- [TRLRHL 107.2.a)] Con el coeficiente reductor del 15 %, la misma base baja a 11.220 €. -/
example : baseObjetiva {}
    { valores := valoresTransmision, aniosCompletosDeGeneracion := 10,
      coeficienteReductorDeActualizacion := 1500 } = euros 11220 := by decide

/-- [TRLRHL 107.5] El incremento real de esa transmisión es de 18.000 €, superior a la base objetiva
de 13.200 €: instar el método real no rebaja la base. -/
example : ¬ ProcedeLaBaseReal {}
    { valores := valoresTransmision, aniosCompletosDeGeneracion := 10, instadaLaBaseReal := true } := by
  decide

/-- [TRLRHL 107.5] Con un incremento real de 600 € sí procede el método real. -/
example : incrementoRealDelSuelo valoresConIncrementoEscaso = euros 600 := by decide

/-- [TRLRHL 107.5] Instado el método real y siendo inferior, procede. -/
example : ProcedeLaBaseReal {}
    { valores := valoresConIncrementoEscaso, aniosCompletosDeGeneracion := 10,
      instadaLaBaseReal := true } := by decide

/-- [TRLRHL 107.1] [TRLRHL 107.5] Y la base imponible es el incremento real, 600 €. -/
example : baseImponibleIIVTNU {}
    { valores := valoresConIncrementoEscaso, aniosCompletosDeGeneracion := 10,
      instadaLaBaseReal := true } = euros 600 := by decide

/-- [TRLRHL 107.1] Sin instar el método real, la base es la objetiva aunque el incremento real sea
menor. -/
example : baseImponibleIIVTNU {}
    { valores := valoresConIncrementoEscaso, aniosCompletosDeGeneracion := 10 } = euros 13200 := by
  decide

/-- [TRLRHL 107.5] La instancia sola no basta: sin incremento real menor no se toma la base real. -/
example : ¬ ProcedeLaBaseReal {}
    { valores := valoresConIncrementoEscaso, aniosCompletosDeGeneracion := 10 } := by decide

/-! ### 19. Arts. 108 a 110: tipo, cuota, bonificaciones y plazos del IIVTNU -/

/-- [TRLRHL 108.1] El tipo del IIVTNU no puede exceder del 30 %. -/
example : TipoIIVTNUValido tipoMaximoIIVTNU := by decide

/-- [TRLRHL 108.1] Frontera: el 30,01 % ya no es admisible. -/
example : ¬ TipoIIVTNUValido 3001 := by decide

/-- [TRLRHL 108.2] Una base de 13.200 € al 30 % da 3.960 € de cuota íntegra. -/
example : cuotaIntegraIIVTNU (euros 13200) 3000 = euros 3960 := by decide

/-- [TRLRHL 108.4] La bonificación mortis causa del 95 % deja la cuota en 198 €. -/
example : cuotaLiquidaIIVTNU (euros 13200) 3000 9500 = euros 198 := by decide

/-- [TRLRHL 108.3] Sin bonificación la cuota líquida es la íntegra. -/
example : cuotaLiquidaIIVTNU (euros 13200) 3000 0 = euros 3960 := by decide

/-- [TRLRHL 108.4] La bonificación mortis causa alcanza a descendientes, cónyuge y ascendientes. -/
example : BonificableMortisCausa .descendienteOAdoptado ∧ BonificableMortisCausa .conyuge ∧
    BonificableMortisCausa .ascendienteOAdoptante := by decide

/-- [TRLRHL 108.4] Y no a los hermanos ni a quien no tiene parentesco. -/
example : ¬ BonificableMortisCausa .otro := by decide

/-- [TRLRHL 108.4] [TRLRHL 108.5] Las dos bonificaciones llegan al 95 % y no al 100 %. -/
example : maximoBonificacionMortisCausa = 9500 ∧
    maximoBonificacionPorInteresMunicipal = 9500 := by decide

/-- [TRLRHL 108.2] La cuota sobre los valores de la transmisión y diez años completos es 3.960 €. -/
example : cuotaIIVTNU {}
    { valores := valoresTransmision, aniosCompletosDeGeneracion := 10 } 3000 0 = euros 3960 := by
  decide

/-- [TRLRHL 108.4] Con la bonificación mortis causa del 95 %, 198 €. -/
example : cuotaIIVTNU {}
    { valores := valoresTransmision, aniosCompletosDeGeneracion := 10 } 3000 9500 = euros 198 := by
  decide

/-- [TRLRHL 109.2] La devolución por nulidad, rescisión o resolución se reclama en cinco años. -/
example : plazoDeDevolucionIIVTNU = 5 := by decide

/-- [TRLRHL 109.3] El mutuo acuerdo es acto nuevo sujeto a tributación. -/
example : ElMutuoAcuerdoEsActoNuevoSujeto = true := by decide

/-- [TRLRHL 109.4] Con condición suspensiva no se liquida hasta que se cumpla. -/
example : SeLiquidaDesdeLuego .suspensiva = false := by decide

/-- [TRLRHL 109.4] Con condición resolutoria se exige desde luego, a reserva de la devolución. -/
example : SeLiquidaDesdeLuego .resolutoria = true := by decide

/-- [TRLRHL 110.2.a)] Los actos ínter vivos declaran en treinta días hábiles. -/
example : plazoInterVivosIIVTNU = { cantidad := 30, unidad := .diasHabiles } := by decide

/-- [TRLRHL 110.2.b)] Los actos por causa de muerte, en seis meses. -/
example : plazoMortisCausaIIVTNU = { cantidad := 6, unidad := .meses } := by decide

/-- [TRLRHL 110.2.b)] Prorrogado, el plazo mortis causa es de un año. -/
example : plazoMortisCausaProrrogadoIIVTNU = { cantidad := 12, unidad := .meses } := by decide

/-- [TRLRHL 110.2.b)] La prórroga añade seis meses a los seis del plazo ordinario. -/
example : plazoMortisCausaIIVTNU.cantidad + prorrogaMortisCausaIIVTNU.cantidad =
    plazoMortisCausaProrrogadoIIVTNU.cantidad := by decide

/-- [TRLRHL 110.2] Los dos plazos del precepto no son homogéneos: uno va en días hábiles y el otro en
meses. -/
example : plazoInterVivosIIVTNU.unidad ≠ plazoMortisCausaIIVTNU.unidad := by decide

end Impuestos

/-! ## Haciendas locales: tasas, contribuciones especiales y crédito (TRLRHL arts. 1 a 58) -/

namespace Tasas

open LeyEspanola.HaciendasLocales.TasasYContribuciones

/-! ### 20. Plazos y cómputo -/

/-- [TRLRHL 14.2.c)] Un mes son treinta días con la equivalencia por defecto. -/
example : (Plazo.meses 1).diasEquivalentes = 30 := by decide

/-- [TRLRHL 14.2.c)] La equivalencia mes/día se recibe como parámetro: con 31 son 31 días. -/
example : (Plazo.meses 1).diasEquivalentes 31 = 31 := by decide

/-- [TRLRHL 14.2.l)] Un año son doce meses de treinta días. -/
example : (Plazo.anios 1).diasEquivalentes = 360 := by decide

/-- [TRLRHL 14.2.f)] Un plazo de días no se convierte. -/
example : (Plazo.dias 5).diasEquivalentes 31 = 5 := by decide

/-- [TRLRHL 14.2.c)] Frontera: treinta días justos están dentro del mes. -/
example : DentroDelPlazo (Plazo.meses 1) 30 := by decide

/-- [TRLRHL 14.2.c)] Treinta y un días ya no. -/
example : ¬ DentroDelPlazo (Plazo.meses 1) 31 := by decide

/-- [TRLRHL 17.1] Con el criterio adoptado, los plazos que la ley no llama hábiles cuentan días
naturales. -/
example : Computo.dias { naturales := 40, habiles := 10 } (Plazo.dias 30) = 40 := by decide

/-- [TRLRHL 17.1] Con el criterio contrario contarían los hábiles. -/
example : Computo.dias { naturales := 40, habiles := 10 } (Plazo.dias 30)
    { diasEnHabiles := true } = 10 := by decide

/-- [TRLRHL 14.2.c)] Los plazos de meses se cuentan siempre por días naturales, aun con el criterio
de hábiles. -/
example : Computo.dias { naturales := 40, habiles := 10 } (Plazo.meses 1)
    { diasEnHabiles := true } = 40 := by decide

/-- [TRLRHL 17.1] Treinta días de exposición cumplen el mínimo legal. -/
example : exposicionSuficiente { naturales := 30, habiles := 22 } := by decide

/-- [TRLRHL 17.1] Veintinueve días no lo cumplen: el precepto pide treinta como mínimo. -/
example : ¬ exposicionSuficiente { naturales := 29 } := by decide

/-- [TRLRHL 17.1] Con la lectura de hábiles, treinta naturales con veintidós hábiles no bastan. -/
example : ¬ exposicionSuficiente { naturales := 30, habiles := 22 } { diasEnHabiles := true } := by
  decide

/-- [TRLRHL 17.1] El plazo de exposición pública es de treinta días. -/
example : plazoDeExposicionPublica = Plazo.dias 30 := by decide

/-! ### 21. Arts. 1 a 5: ámbito, recursos e ingresos de derecho privado -/

/-- [TRLRHL 1.1] Los apartados 2 y 3 del art. 186 no son bases del régimen jurídico financiero. -/
example : esBaseDelRegimenJuridicoFinanciero 186 2 = false ∧
    esBaseDelRegimenJuridicoFinanciero 186 3 = false := by decide

/-- [TRLRHL 1.1] Los demás apartados del art. 186 sí lo son. -/
example : esBaseDelRegimenJuridicoFinanciero 186 1 = true ∧
    esBaseDelRegimenJuridicoFinanciero 186 4 = true := by decide

/-- [TRLRHL 1.1] La excepción es del artículo 186 y no de un número de apartado cualquiera: el
art. 187 no queda fuera. -/
example : esBaseDelRegimenJuridicoFinanciero 187 2 = true := by decide

/-- [TRLRHL 1.2] La ley se aplica también en los territorios de régimen foral. -/
example : aplicacion .regimenForal = true := by decide

/-- [TRLRHL 1.2] Pero no desplaza el régimen foral: subsiste. -/
example : desplazaElRegimenForal = false := by decide

/-- [TRLRHL 1.1] El sistema tributario local se dicta al amparo del art. 133 de la Constitución. -/
example : MateriaDeLaLey.articuloCE .sistemaTributarioLocal = 133 := by decide

/-- [TRLRHL 2.1.a)] Solo los ingresos patrimoniales son de derecho privado. -/
example : Recurso.esDeDerechoPublico .patrimonioYDerechoPrivado = false := by decide

/-- [TRLRHL 2.2] Los precios públicos son ingresos de derecho público y gozan de las prerrogativas
de cobranza. -/
example : Recurso.admitePrerrogativasDeCobranza .preciosPublicos = true := by decide

/-- [TRLRHL 3.3] Nada que proceda del dominio público es ingreso de derecho privado, ni siquiera el
rendimiento del patrimonio. -/
example : esIngresoDeDerechoPrivado .rendimientoDelPatrimonio .dominioPublico = false := by decide

/-- [TRLRHL 3.1] La adquisición a título de donación de un bien patrimonial sí lo es. -/
example : esIngresoDeDerechoPrivado .donacion .patrimonial = true := by decide

/-- [TRLRHL 3.1] [TRLRHL 3.3] El legado de un bien de dominio público no. -/
example : esIngresoDeDerechoPrivado .legado .dominioPublico = false := by decide

/-- [TRLRHL 3.4] Sin legislación autonómica que prevea otra cosa, el último concesionario tiene
derecho preferente. -/
example : derechoPreferenteDelUltimoConcesionario false = true := by decide

/-- [TRLRHL 4] Los derechos sobre bienes patrimoniales se hacen efectivos por el derecho privado. -/
example : viaDeCobro .patrimonial = .derechoPrivado := by decide

/-- [TRLRHL 4] Los del dominio público, por las prerrogativas de la hacienda del Estado. -/
example : viaDeCobro .dominioPublico = .prerrogativasDeLaHaciendaDelEstado := by decide

/-- [TRLRHL 5] El producto de la enajenación no puede financiar gastos corrientes. -/
example : admiteFinanciarGastosCorrientes .enajenacion = false := by decide

/-- [TRLRHL 5] La parcela sobrante de vía pública no edificable sí. -/
example : admiteFinanciarGastosCorrientes .parcelaSobranteDeViaPublica = true := by decide

/-! ### 22. Arts. 6 a 14.1: principios, delegación, colaboración, beneficios y revisión -/

/-- [TRLRHL 6] Un tributo que no grava fuera del territorio ni obstaculiza la circulación respeta los
tres principios. -/
example : TributoLocal.respetaLosPrincipios {} = true := by decide

/-- [TRLRHL 6.c)] Basta afectar a la fijación de la residencia para incumplirlos. -/
example : TributoLocal.respetaLosPrincipios { afectaALaFijacionDeLaResidencia := true } = false := by
  decide

/-- [TRLRHL 7.2] La delegación exige acuerdo del Pleno, aceptación y publicación. -/
example : delegacionEficaz true true true = true := by decide

/-- [TRLRHL 7.2] Sin publicación no hay delegación eficaz. -/
example : delegacionEficaz true true false = false := by decide

/-- [TRLRHL 7.1] La delegación no cabe a favor de un particular. -/
example : EnteDelegatario.admiteDelegacion .particular = false := by decide

/-- [TRLRHL 7.1] Las cuatro facultades son delegables, también la de recaudación. -/
example : FacultadTributaria.esDelegable .recaudacion = true := by decide

/-- [TRLRHL 8.2.d)] Los planes conjuntos de inspección son facultad y no deber: no son
exigibles. -/
example : esExigible .prepararPlanesConjuntos = false := by decide

/-- [TRLRHL 8.2.c)] Comunicarse los hechos con trascendencia tributaria, en cambio, es deber. -/
example : esExigible .comunicarHechosConTrascendencia = true := by decide

/-- [TRLRHL 8.3] Dentro del ámbito de la comunidad autónoma actúan sus órganos. -/
example : organoQuePractica true = .comunidadAutonoma := by decide

/-- [TRLRHL 8.3] Fuera de él, los del Estado. -/
example : organoQuePractica false = .estado := by decide

/-- [TRLRHL 9.1] La ordenanza no crea beneficios fiscales por sí sola. -/
example : BeneficioFiscal.esReconocible { origen := .ordenanzaFiscal } = false := by decide

/-- [TRLRHL 9.1] Salvo en el supuesto que la ley prevea expresamente. -/
example : BeneficioFiscal.esReconocible
    { origen := .ordenanzaFiscal, supuestoPrevistoPorLaLey := true } = true := by decide

/-- [TRLRHL 9.1] Los beneficios de tratado internacional son reconocibles. -/
example : BeneficioFiscal.esReconocible { origen := .tratadoInternacional } = true := by decide

/-- [TRLRHL 9.1] La bonificación por colaboración cabe hasta el 5 % de la cuota. -/
example : BonificacionPorColaboracion.cabeEnElLimite { puntosBasicos := 500 } := by decide

/-- [TRLRHL 9.1] Frontera: 5,01 % no cabe. -/
example : ¬ BonificacionPorColaboracion.cabeEnElLimite { puntosBasicos := 501 } := by decide

/-- [TRLRHL 9.2] Los beneficios de la ordenanza no se compensan. -/
example : exigeCompensacion { origen := .ordenanzaFiscal } = false := by decide

/-- [TRLRHL 9.3] El Estado solo compensa si concede moratoria o aplazamiento. -/
example : elEstadoCompensa false = false := by decide

/-- [TRLRHL 10] Sin la excepción de la ordenanza se exige interés de demora. -/
example : Aplazamiento.seExigeInteresDeDemora {} = true := by decide

/-- [TRLRHL 10] Con las tres condiciones del precepto, no se exige. -/
example : Aplazamiento.seExigeInteresDeDemora
    { laOrdenanzaPreveLaExcepcion := true, deudaDeVencimientoPeriodicoYNotificacionColectiva := true,
      pagoTotalEnElMismoEjercicioDelDevengo := true } = false := by decide

/-- [TRLRHL 10] Faltando el pago dentro del ejercicio del devengo, el interés se exige igual. -/
example : Aplazamiento.seExigeInteresDeDemora
    { laOrdenanzaPreveLaExcepcion := true,
      deudaDeVencimientoPeriodicoYNotificacionColectiva := true } = true := by decide

/-- [TRLRHL 11] Las tres normas sancionadoras se aplican conjuntamente. -/
example : normasSancionadoras =
    [.leyGeneralTributaria, .especificacionesDeEstaLey, .ordenanzaFiscalAlAmparoDeLaLey] := by decide

/-- [TRLRHL 12.2] La adaptación que contraviene el contenido material no está permitida. -/
example : adaptacionPermitida true = false := by decide

/-- [TRLRHL 13] Evacua la consulta quien gestiona, no el Estado. -/
example : competenteParaEvacuarConsultas .entidadLocal = .entidadLocal := by decide

/-- [TRLRHL 14.1.b)] Los actos confirmados por sentencia firme no son revisables. -/
example : revisablePorProcedimientoEspecial true = false := by decide

/-! ### 23. Art. 14.2: recurso de reposición -/

/-- [TRLRHL 14.2] Contra un acto de aplicación se abre la reposición y, después, el
contencioso-administrativo. -/
example : ViasDeImpugnacion {} = [.reposicion, .contenciosoAdministrativo] := by decide

/-- [TRLRHL 14.2.a)] Si la ley prevé reclamación económico-administrativa, se intercala. -/
example : ViasDeImpugnacion { laLeyPreveReclamacionEconomicoAdministrativa := true } =
    [.reposicion, .reclamacionEconomicoAdministrativa, .contenciosoAdministrativo] := by decide

/-- [TRLRHL 14.1.b)] [TRLRHL 14.2] Confirmado por sentencia firme no queda ninguna vía. -/
example : ViasDeImpugnacion { confirmadoPorSentenciaFirme := true } = [] := by decide

/-- [TRLRHL 14.2] Contra los actos que no son de aplicación rige la alzada y no la reposición. -/
example : ViasDeImpugnacion { esActoDeAplicacion := false } = [.alzada] := by decide

/-- [TRLRHL 14.2.a)] Sin reposición previa no se abre la reclamación económico-administrativa. -/
example : reclamacionEconomicoAdministrativaAdmisible {} false = false := by decide

/-- [TRLRHL 14.2.a)] Con reposición previa y previsión legal, sí. -/
example : reclamacionEconomicoAdministrativaAdmisible
    { laLeyPreveReclamacionEconomicoAdministrativa := true } true = true := by decide

/-- [TRLRHL 14.2.b)] Resuelve el órgano que dictó el acto. -/
example : competenciaParaResolver false = false := by decide

/-- [TRLRHL 14.2.d)] El tercero sin interés no está legitimado. -/
example : Legitimado.estaLegitimado .terceroSinInteres = false := by decide

/-- [TRLRHL 14.2.d)] El obligado al ingreso sí. -/
example : Legitimado.estaLegitimado .obligadoAlIngreso = true := by decide

/-- [TRLRHL 14.2.e)] No hace falta abogado ni procurador. -/
example : exigeAbogadoOProcurador = false := by decide

/-- [TRLRHL 14.2.f)] El escrito con los cinco extremos está completo. -/
example : escritoCompleto
    [.circunstanciasPersonales, .organoAnteQuienSeFormula, .identificacionDelActo,
      .domicilioALefectosDeNotificaciones, .lugarYFechaDeInterposicion] = true := by decide

/-- [TRLRHL 14.2.f)] Faltando el lugar y la fecha, no lo está. -/
example : escritoCompleto
    [.circunstanciasPersonales, .organoAnteQuienSeFormula, .identificacionDelActo,
      .domicilioALefectosDeNotificaciones] = false := by decide

/-- [TRLRHL 14.2.g)] La puesta de manifiesto exige comparecer antes de que acabe el plazo. -/
example : procedeLaPuestaDeManifiesto true false = false := by decide

/-- [TRLRHL 14.2.h)] Los lugares de presentación son la sede del órgano y, en su defecto, las
dependencias del art. 38.4. -/
example : lugaresDePresentacion =
    [.sedeDelOrganoQueDictoElActo, .dependenciasDelArticulo384] := by decide

/-- [TRLRHL 14.2.i)] Una medida no tasada no permite la suspensión. -/
example : Garantia.esTasada .otraMedida = false := by decide

/-- [TRLRHL 14.2.i)] La fianza personal y solidaria sí es garantía tasada. -/
example : Garantia.esTasada .fianzaPersonalYSolidaria = true := by decide

/-- [TRLRHL 14.2.c)] Treinta días desde la notificación están dentro del mes de interposición. -/
example : RecursoDeReposicion.interpuestoEnPlazo { diasDesdeElHechoQueAbreElPlazo := 30 } := by decide

/-- [TRLRHL 14.2.c)] Frontera: treinta y un días ya no. -/
example : ¬ RecursoDeReposicion.interpuestoEnPlazo { diasDesdeElHechoQueAbreElPlazo := 31 } := by
  decide

/-- [TRLRHL 14.2.l)] Resuelto el día treinta desde la presentación, está en plazo. -/
example : RecursoDeReposicion.resueltoEnPlazo { diasDesdeLaPresentacion := 30 } := by decide

/-- [TRLRHL 14.2.l)] Sin resolución en plazo, el silencio desestima. -/
example : RecursoDeReposicion.desestimadoPorSilencio { diasDesdeLaPresentacion := 31 } := by decide

/-- [TRLRHL 14.2.l)] Con resolución expresa no hay silencio, aunque llegue tarde. -/
example : ¬ RecursoDeReposicion.desestimadoPorSilencio
    { resueltoExpresamente := true, diasDesdeLaPresentacion := 31 } := by decide

/-- [TRLRHL 14.2.l)] La denegación presunta no exime de resolver: el expediente sigue sin resolución
expresa. -/
example : RecursoDeReposicion.sigueSinResolucionExpresa {} := by decide

/-- [TRLRHL 14.2.i)] La interposición no suspende la ejecución. -/
example : RecursoDeReposicion.seSuspendeLaEjecucion {} = false := by decide

/-- [TRLRHL 14.2.i)] Las sanciones tributarias se suspenden de automático. -/
example : RecursoDeReposicion.seSuspendeLaEjecucion { actoSancionador := true } = true := by decide

/-- [TRLRHL 14.2.i)] Solicitar la suspensión sin garantía tasada no la consigue. -/
example : RecursoDeReposicion.seSuspendeLaEjecucion { solicitoLaSuspension := true } = false := by
  decide

/-- [TRLRHL 14.2.i)] Con solicitud y garantía tasada, sí. -/
example : RecursoDeReposicion.seSuspendeLaEjecucion
    { solicitoLaSuspension := true, aportoGarantiaTasada := true } = true := by decide

/-- [TRLRHL 14.2.n)] Diez días para notificar están en plazo. -/
example : RecursoDeReposicion.notificadaEnPlazo { diasHastaLaNotificacion := 10 } := by decide

/-- [TRLRHL 14.2.n)] Frontera: once días ya no. -/
example : ¬ RecursoDeReposicion.notificadaEnPlazo { diasHastaLaNotificacion := 11 } := by decide

/-- [TRLRHL 14.2.m)] La resolución por defecto es escrita, motivada y con las razones. -/
example : ResolucionDelRecurso.esValida {} = true := by decide

/-- [TRLRHL 14.2.m)] Sin motivación no es válida. -/
example : ResolucionDelRecurso.esValida { motivada := false } = false := by decide

/-- [TRLRHL 14.2.ñ)] No cabe un segundo recurso de reposición. -/
example : cabeSegundoRecursoDeReposicion = false := by decide

/-- [TRLRHL 14.2.ñ)] Tras la resolución solo queda el contencioso-administrativo. -/
example : viasTrasLaResolucion = [.contenciosoAdministrativo] := by decide

/-- [TRLRHL 14.2.k)] Sin audiencia no se resuelven cuestiones no planteadas. -/
example : admiteResolverCuestionesNoPlanteadas false = false := by decide

/-! ### 24. Arts. 15 a 19: ordenanzas fiscales -/

/-- [TRLRHL 15.1] Los impuestos del art. 59.1 no exigen acuerdo de imposición. -/
example : TributoPropio.exigeAcuerdoDeImposicion .impuestoDel591 = false := by decide

/-- [TRLRHL 15.2] Pero sí acuerdo de ejercicio de facultades si el ayuntamiento las usa. -/
example : TributoPropio.exigeAcuerdoDeEjercicioDeFacultades .impuestoDel591 = true := by decide

/-- [TRLRHL 15.1] La tasa exige acuerdo de imposición y no de ejercicio de facultades. -/
example : TributoPropio.exigeAcuerdoDeImposicion .tasa = true ∧
    TributoPropio.exigeAcuerdoDeEjercicioDeFacultades .tasa = false := by decide

/-- [TRLRHL 16.1] El contenido mínimo de la ordenanza tiene once elementos. -/
example : elementosMinimos.length = 11 := by decide

/-- [TRLRHL 16.1] Una ordenanza vacía no está completa. -/
example : contenidoCompleto [] = false := by decide

/-- [TRLRHL 16.1] Con todos los elementos mínimos, sí. -/
example : contenidoCompleto elementosMinimos = true := by decide

/-- [TRLRHL 16.1] Con solo dos elementos, tampoco. -/
example : contenidoCompleto [.hechoImponible, .sujetoPasivo] = false := by decide

/-- [TRLRHL 16.1] El acuerdo por defecto es simultáneo a la imposición y contiene las fechas. -/
example : AcuerdoDeLaOrdenanza.esValido {} = true := by decide

/-- [TRLRHL 16.1] Un acuerdo no simultáneo a la imposición no es válido. -/
example : AcuerdoDeLaOrdenanza.esValido { simultaneoALaImposicion := false } = false := by decide

/-- [TRLRHL 16.1] La modificación sin la nueva redacción no es válida. -/
example : AcuerdoDeLaOrdenanza.esValido
    { esModificacion := true, contieneLaNuevaRedaccion := false } = false := by decide

/-- [TRLRHL 16.1] El acuerdo de aprobación inicial no tiene que reproducir la redacción anterior. -/
example : AcuerdoDeLaOrdenanza.esValido { contieneLaNuevaRedaccion := false } = true := by decide

/-- [TRLRHL 16.2] El acuerdo del impuesto del 59.1 exige los tres requisitos. -/
example : AcuerdoDelImpuestoDel591.esValido true true true = true := by decide

/-- [TRLRHL 16.2] Sin simultaneidad a la fijación de elementos, no vale. -/
example : AcuerdoDelImpuestoDel591.esValido true true false = false := by decide

/-- [TRLRHL 17.3] Sin reclamaciones, el acuerdo provisional se entiende definitivamente
adoptado. -/
example : TramitacionDeLaOrdenanza.adoptadaDefinitivamente {} = true := by decide

/-- [TRLRHL 17.3] Con reclamaciones hace falta acuerdo plenario. -/
example : TramitacionDeLaOrdenanza.adoptadaDefinitivamente { reclamacionesPresentadas := 3 } =
    false := by decide

/-- [TRLRHL 17.4] Sin publicación no hay entrada en vigor. -/
example : TramitacionDeLaOrdenanza.enVigor {} = false := by decide

/-- [TRLRHL 17.4] Publicados el acuerdo y el texto íntegro, sí. -/
example : TramitacionDeLaOrdenanza.enVigor
    { publicadaEnElBoletin := true, textoIntegroPublicado := true } = true := by decide

/-- [TRLRHL 17.4] Frontera: publicar el acuerdo sin el texto íntegro no basta. -/
example : TramitacionDeLaOrdenanza.enVigor { publicadaEnElBoletin := true } = false := by decide

/-- [TRLRHL 17.1] [TRLRHL 17.2] La tramitación completa exige exposición mínima, anuncio y
publicación. -/
example : TramitacionDeLaOrdenanza.tramitacionCompleta
    { exposicion := { naturales := 30 }, anunciadaEnElBoletin := true,
      publicadaEnElBoletin := true, textoIntegroPublicado := true } = true := by decide

/-- [TRLRHL 17.1] Con veintinueve días de exposición, la tramitación no está completa. -/
example : TramitacionDeLaOrdenanza.tramitacionCompleta
    { exposicion := { naturales := 29 }, anunciadaEnElBoletin := true,
      publicadaEnElBoletin := true, textoIntegroPublicado := true } = false := by decide

/-- [TRLRHL 17.2] Frontera de la población: 10.000 habitantes no obligan a anuncio en diario. -/
example : exigeAnuncioEnDiario 10000 false = false := by decide

/-- [TRLRHL 17.2] 10.001 habitantes sí, porque la ley dice «más de 10.000». -/
example : exigeAnuncioEnDiario 10001 false = true := by decide

/-- [TRLRHL 17.2] La diputación o entidad supramunicipal lo exige sin mirar la población. -/
example : exigeAnuncioEnDiario 0 true = true := by decide

/-- [TRLRHL 17.5] Frontera de la edición del texto: 20.000 habitantes no obligan. -/
example : exigeEdicionDelTexto 20000 false = false := by decide

/-- [TRLRHL 17.5] 20.001 sí. -/
example : exigeEdicionDelTexto 20001 false = true := by decide

/-- [TRLRHL 17.5] Las copias, en cambio, no dependen de la población. -/
example : expideCopiasAQuienLasDemande = true := by decide

/-- [TRLRHL 18] El colegio oficial es interesado a efectos de reclamar. -/
example : Interesado.puedeReclamar .colegioCamaraOAsociacion = true := by decide

/-- [TRLRHL 18] Quien no tiene interés directo ni actúa en defensa de intereses colectivos no puede
reclamar. -/
example : Interesado.puedeReclamar .sinInteres = false := by decide

/-- [TRLRHL 19.1] Contra la ordenanza solo cabe el contencioso-administrativo. -/
example : viaDeImpugnacionDeLaOrdenanza = [.contenciosoAdministrativo] := by decide

/-- [TRLRHL 19.1] Sin publicación no se puede impugnar. -/
example : sePuedeImpugnarDesdeLaPublicacion false = false := by decide

/-- [TRLRHL 19.2] Salvo prohibición expresa, la anulación no arrastra los actos firmes. -/
example : SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes {} = true := by decide

/-- [TRLRHL 19.2] La prohibición expresa los retira. -/
example : SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes
    { prohibeMantenerLosActosFirmes := true } = false := by decide

/-- [TRLRHL 19.2] Sin notificación a la entidad no hay deber de adecuación. -/
example : ¬ SentenciaSobreLaOrdenanza.obligaAAdecuar {} := by
  unfold SentenciaSobreLaOrdenanza.obligaAAdecuar
  simp

/-! ### 25. Arts. 20 a 25: hecho imponible, sujetos y cuantificación de las tasas -/

/-- [TRLRHL 20.1.B)] Por defecto el servicio afecta de modo particular y no lo presta el sector
privado: hay tasa. -/
example : ServicioLocal.procedeTasa {} = true := by decide

/-- [TRLRHL 41] Si lo presta el sector privado y no es obligatorio, ya no hay tasa. -/
example : ServicioLocal.procedeTasa { loPrestaElSectorPrivado := true } = false := by decide

/-- [TRLRHL 41] Y en ese caso cabe precio público. -/
example : ServicioLocal.procedePrecioPublico { loPrestaElSectorPrivado := true } = true := by decide

/-- [TRLRHL 41] Frontera: si además la solicitud la impone una ley, vuelve la tasa y desaparece el
precio público. -/
example : ServicioLocal.procedePrecioPublico
    { loPrestaElSectorPrivado := true, impuestaPorLeyOReglamento := true } = false := by decide

/-- [TRLRHL 20.1] Sin afectación particular no hay ni tasa ni precio público. -/
example : ServicioLocal.procedeTasa { afectaDeModoParticular := false } = false ∧
    ServicioLocal.procedePrecioPublico { afectaDeModoParticular := false } = false := by decide

/-- [TRLRHL 24.1.c)] El régimen especial del 1,5 % alcanza a los aprovechamientos del vuelo de las
vías públicas por empresas de suministros. -/
example : AprovechamientoEspecial.regimenEspecial
    { enSueloSubsueloOVueloDeViasPublicas := true,
      empresaExplotadoraDeServiciosDeSuministro := true } = true := by decide

/-- [TRLRHL 24.1.c)] La telefonía móvil queda fuera del régimen especial. -/
example : AprovechamientoEspecial.regimenEspecial
    { enSueloSubsueloOVueloDeViasPublicas := true,
      empresaExplotadoraDeServiciosDeSuministro := true, esTelefoniaMovil := true } = false := by
  decide

/-- [TRLRHL 20.3] La enumeración de supuestos de dominio público tiene veintitrés letras. -/
example : supuestosDeDominioPublico.length = 23 := by decide

/-- [TRLRHL 20.4] La de supuestos de servicio tiene veintisiete. -/
example : supuestosDeServicio.length = 27 := by decide

/-- [TRLRHL 20.2] La actuación motivada por el sujeto pasivo implica afectación. -/
example : afectaPorActuacionesUOmisiones true = true := by decide

/-- [TRLRHL 20.5] La tasa por matrimonio civil es potestativa. -/
example : tasaPorMatrimonioCivil false = false := by decide

/-- [TRLRHL 20.6] La gestión directa por la entidad genera tasa; la indirecta, prestación
patrimonial no tributaria. -/
example : naturalezaDeLaContraprestacion .directaPorLaEntidad = .tasa ∧
    naturalezaDeLaContraprestacion .indirecta = .prestacionPatrimonialNoTributaria := by decide

/-- [TRLRHL 21.1.f)] La enseñanza obligatoria no admite tasa. -/
example : ServicioNoGravable.admiteTasa .ensenanzaObligatoria = false := by decide

/-- [TRLRHL 21.1] Los demás servicios de competencia local sí. -/
example : ServicioNoGravable.admiteTasa .otroServicio = true := by decide

/-- [TRLRHL 42] Los servicios sin precio público son los seis del art. 21. -/
example : serviciosSinPrecioPublico.length = 6 := by decide

/-- [TRLRHL 21.2] El particular nunca está exento por la exención subjetiva de las
Administraciones. -/
example : estaExento .particular true true true = false := by decide

/-- [TRLRHL 21.2] El Estado lo está cuando el aprovechamiento interesa a la seguridad ciudadana. -/
example : estaExento .estado false false true = true := by decide

/-- [TRLRHL 21.2] Y cuando es inherente a un servicio de comunicaciones que explota
directamente. -/
example : estaExento .estado true true false = true := by decide

/-- [TRLRHL 21.2] Frontera: sin ninguno de los dos títulos, la entidad local no está exenta. -/
example : estaExento .entidadLocal false false false = false := by decide

/-- [TRLRHL 22] Las tasas son compatibles con las contribuciones especiales. -/
example : compatibleConContribucionesEspeciales = true := by decide

/-- [TRLRHL 23.1] Sin disfrute del dominio ni solicitud o beneficio no hay contribuyente. -/
example : esContribuyenteDeLaTasa false false = false := by decide

/-- [TRLRHL 23.2.b)] En las licencias urbanísticas el sustituto es el constructor o contratista. -/
example : sustitutoDelContribuyente .porLicenciasUrbanisticas = .constructorOContratista := by decide

/-- [TRLRHL 23.2] En las demás tasas no hay sustituto. -/
example : sustitutoDelContribuyente .otra = .ninguno := by decide

/-- [TRLRHL 24.2] El tope del coste solo rige para las tasas por servicio, no para el dominio
público. -/
example : ReglaDeCuantificacion.aplicaElTopeDeCoste .servicioPublico = true ∧
    ReglaDeCuantificacion.aplicaElTopeDeCoste .valorDeMercado = false := by decide

/-- [TRLRHL 24.1.c)] El régimen especial es exactamente el 1,5 % de los ingresos brutos. -/
example : porcentajeDeLaTasaDeSuministros = 150 := by decide

/-- [TRLRHL 24.1.c)] Un millón de euros de facturación genera 15.000 € de tasa. -/
example : tasaDeSuministros (euros 1000000) = euros 15000 := by decide

/-- [TRLRHL 24.1.c)] Y el importe de 1.500 € sobre 100.000 € de ingresos es el legal. -/
example : esImporteLegalDeLaTasaDeSuministros (euros 100000) (euros 1500) := by
  unfold esImporteLegalDeLaTasaDeSuministros
  decide

/-- [TRLRHL 24.1.c)] Los ingresos computables son la facturación menos las partidas excluidas. -/
example : ingresosBrutosComputables (euros 1000)
    [{ naturaleza := .impuestosIndirectos, importe := euros 300 }] = euros 700 := by decide

/-- [TRLRHL 24.1.c)] Si las partidas excluidas superan la facturación, el computable se trunca a
cero. -/
example : ingresosBrutosComputables (euros 100)
    [{ naturaleza := .accesoARedesAjenas, importe := euros 300 }] = 0 := by decide

/-- [TRLRHL 24.1.c)] Solo el titular de las redes computa el acceso en sus ingresos. -/
example : computaElAccesoEnSusIngresos false = false := by decide

/-- [TRLRHL 24.1.c)] La tasa no puede repercutirse a las personas usuarias. -/
example : admiteRepercusionALasPersonasUsuarias = false := by decide

/-- [TRLRHL 24.1.c)] Y excluye las otras tasas por el mismo aprovechamiento. -/
example : excluyeOtrasTasasPorElMismoAprovechamiento = true := by decide

/-- [TRLRHL 24.2] Dos tasas de 40 € y 60 € caben en un coste de 100 €. -/
example : RespetanElTopeDeCoste [euros 40, euros 60] (euros 100) := by decide

/-- [TRLRHL 24.2] Frontera: 60 € y 60 € ya rompen el tope del conjunto. -/
example : ¬ RespetanElTopeDeCoste [euros 60, euros 60] (euros 100) := by decide

/-- [TRLRHL 24.3] Las tres formas de cuota del precepto. -/
example : formasDeCuota = [.tarifa, .cantidadFija, .tarifaYCantidadFija] := by decide

/-- [TRLRHL 24.4] La capacidad económica es criterio potestativo. -/
example : admiteCapacidadEconomica = true := by decide

/-- [TRLRHL 24.5] Sin destrucción del dominio público no hay reintegro. -/
example : DanioEnElDominioPublico.exigeReintegro {} = false := by decide

/-- [TRLRHL 24.5] Con deterioro, sí. -/
example : DanioEnElDominioPublico.exigeReintegro { hayDestruccionODeterioro := true } = true := by
  decide

/-- [TRLRHL 24.5] La indemnización es del daño irreparable y no de cualquier daño. -/
example : DanioEnElDominioPublico.exigeIndemnizacion { hayDestruccionODeterioro := true } = false ∧
    DanioEnElDominioPublico.exigeIndemnizacion { daniosIrreparables := true } = true := by decide

/-- [TRLRHL 24.5] Ni las indemnizaciones ni los reintegros son condonables. -/
example : admiteCondonacion = false := by decide

/-- [TRLRHL 24.6] La bonificación de residuos cabe hasta el 95 %. -/
example : BonificacionDeResiduos.cabeEnElLimite { puntosBasicos := 9500 } := by decide

/-- [TRLRHL 24.6] Frontera: 95,01 % no cabe. -/
example : ¬ BonificacionDeResiduos.cabeEnElLimite { puntosBasicos := 9501 } := by decide

/-- [TRLRHL 24.6] Con empresa del sector y sistema verificado, procede. -/
example : BonificacionDeResiduos.procede
    { puntosBasicos := 9500, esEmpresaDeDistribucionAlimentariaORestauracion := true,
      sistemaVerificadoPorLaEntidad := true } = true := by decide

/-- [TRLRHL 24.6] Y con un porcentaje fuera de límite, no procede aunque concurran los
requisitos. -/
example : BonificacionDeResiduos.procede
    { puntosBasicos := 9600, esEmpresaDeDistribucionAlimentariaORestauracion := true,
      sistemaVerificadoPorLaEntidad := true } = false := by decide

/-- [TRLRHL 25] El informe técnico-económico es de mercado para el dominio público y de coste para
los nuevos servicios. -/
example : contenidoDelInforme true = .valorDeMercado ∧
    contenidoDelInforme false = .coberturaDelCoste := by decide

/-! ### 26. Arts. 26 y 27: devengo, devoluciones y gestión de las tasas -/

/-- [TRLRHL 26.1] Cabe exigir depósito previo. -/
example : admiteDepositoPrevio = true := by decide

/-- [TRLRHL 26.2] Sin inicio ni cese no hay prorrateo. -/
example : hayProrrateo false = false := by decide

/-- [TRLRHL 26.3] Solo procede la devolución si la causa no es imputable al sujeto pasivo. -/
example : procedeDevolucion false = false := by decide

/-- [TRLRHL 27.1] Las tasas admiten autoliquidación. -/
example : admiteAutoliquidacion = true := by decide

/-- [TRLRHL 27.2] Y convenios de colaboración. -/
example : admiteConveniosDeColaboracion = true := by decide

/-! ### 27. Arts. 28 a 37: contribuciones especiales -/

/-- [TRLRHL 29.1] Sin ninguno de los tres títulos del apartado 1 la obra no es local. -/
example : ObraOServicioLocal.esLocal {} = false := by decide

/-- [TRLRHL 29.1.a)] La obra realizada por la entidad en sus competencias sí lo es. -/
example : ObraOServicioLocal.esLocal { realizadaPorLaEntidadEnSusCompetencias := true } = true := by
  decide

/-- [TRLRHL 29.1.a)] La que se ejecuta a título de dueño de bienes patrimoniales queda fuera. -/
example : ObraOServicioLocal.esLocal
    { realizadaPorLaEntidadEnSusCompetencias := true, aTituloDeDuenoDeBienesPatrimoniales := true } =
    false := by decide

/-- [TRLRHL 29.2] El carácter local no lo da el ejecutor: `conservaElCaracterLocal` vale exactamente
lo que `esLocal`. -/
example : ObraOServicioLocal.conservaElCaracterLocal
    { ejecutadaPorMedioPropioOConcesionario := true } = false := by decide

/-- [TRLRHL 29.2] Con la obra local, el medio propio la conserva. -/
example : ObraOServicioLocal.conservaElCaracterLocal
    { ejecutadaPorMedioPropioOConcesionario := true,
      realizadaPorLaEntidadEnSusCompetencias := true } = true := by decide

/-- [TRLRHL 29.3] No cabe destino distinto del de la obra que motivó la contribución. -/
example : admiteDestinoDistintoDeLaObra true = false := by decide

/-- [TRLRHL 28] El hecho imponible exige beneficio o aumento de valor y obra o servicio local: sin
uno de los dos no hay hecho imponible. -/
example : hayHechoImponible true false = false ∧ hayHechoImponible false true = false := by decide

/-- [TRLRHL 30.1] Es sujeto pasivo quien está especialmente beneficiado. -/
example : esSujetoPasivoDeLaContribucion true false = false := by decide

/-- [TRLRHL 30.2.c)] En la contribución por extinción de incendios son beneficiarios especiales los
propietarios y las aseguradoras. -/
example : beneficiariosEspeciales .porExtincionDeIncendios =
    [.propietarioDeInmueble, .companiaDeSeguros] := by decide

/-- [TRLRHL 31.1] La base no puede pasar del 90 % del coste soportado. -/
example : porcentajeMaximoDeLaBase = 9000 := by decide

/-- [TRLRHL 31.1] Un coste de 1.000 € deja una base máxima de 900 €. -/
example : baseMaxima (euros 1000) = euros 900 := by decide

/-- [TRLRHL 31.2] Los cinco conceptos que integran el coste. -/
example : conceptosDelCoste.length = 5 := by decide

/-- [TRLRHL 31.5] Si la subvención supera el coste, el soportado se trunca a cero. -/
example : costeSoportado (euros 1000) (euros 1500) = 0 := by decide

/-- [TRLRHL 31.5] Y si no lo supera, es la diferencia. -/
example : costeSoportado (euros 1000) (euros 400) = euros 600 := by decide

/-- [TRLRHL 31.3] Con desviación se toma el coste real. -/
example : costeQueSeToma (euros 100) (euros 120) true = euros 120 := by decide

/-- [TRLRHL 31.3] Sin desviación, el previsto. -/
example : costeQueSeToma (euros 100) (euros 120) false = euros 100 := by decide

/-- [TRLRHL 31.4] La base sobre aportaciones respeta el 90 %. -/
example : baseEnAportaciones (euros 1000) = euros 900 := by decide

/-- [TRLRHL 31.6] La subvención otorgada por un sujeto pasivo compensa primero su cuota. -/
example : compensacionDeLaSubvencion (euros 1000) (euros 1500) = euros 1000 := by decide

/-- [TRLRHL 31.6] Y el exceso es lo que resta. -/
example : excesoDeLaSubvencion (euros 1000) (euros 1500) = euros 500 := by decide

/-- [TRLRHL 31.6] Si la subvención no llega a la cuota, no hay exceso. -/
example : excesoDeLaSubvencion (euros 1500) (euros 1000) = 0 := by decide

/-- [TRLRHL 32.1.a)] El módulo «otro» no es admisible con la lectura cerrada de la enumeración. -/
example : moduloAdmisible .otroModulo = false := by decide

/-- [TRLRHL 32.1.a)] Los módulos del precepto sí lo son. -/
example : moduloAdmisible .valorCatastral = true := by decide

/-- [TRLRHL 32.1.a)] Y con la lectura abierta, el módulo «otro» también. -/
example : moduloAdmisible .otroModulo { modulosDeRepartoAbiertos := true } = true := by decide

/-- [TRLRHL 32.1.b)] El tope de la cuota por extinción de incendios es el 5 % de las primas. -/
example : topeDeLaCuotaSobrePrimas (euros 10000) = euros 500 := by decide

/-- [TRLRHL 32.1.b)] El exceso sobre ese tope se traslada a los ejercicios siguientes. -/
example : excesoATrasladar (euros 600) (euros 10000) = euros 100 := by decide

/-- [TRLRHL 32.1.b)] Si la cuota no llega al tope, no hay nada que trasladar. -/
example : excesoATrasladar (euros 400) (euros 10000) = 0 := by decide

/-- [TRLRHL 32.2] Los beneficios fiscales no se reparten entre los demás contribuyentes. -/
example : seReparteEntreLosDemas true = false := by decide

/-- [TRLRHL 32.3] El fraccionamiento puede llegar a cinco años. -/
example : plazoMaximoDeFraccionamiento = Plazo.anios 5 := by decide

/-- [TRLRHL 32.3] Frontera: cinco años caben. -/
example : admiteFraccionamiento 5 := by decide

/-- [TRLRHL 32.3] Seis ya no. -/
example : ¬ admiteFraccionamiento 6 := by decide

/-- [TRLRHL 33.1] Sin ejecución de la obra no hay devengo. -/
example : EjecucionDeLaObra.hayDevengo {} = false := by decide

/-- [TRLRHL 33.1] En las obras fraccionables hace falta el tramo del sujeto pasivo. -/
example : EjecucionDeLaObra.hayDevengo { obrasFraccionables := true } = false := by decide

/-- [TRLRHL 33.1] Con su tramo ejecutado, sí. -/
example : EjecucionDeLaObra.hayDevengo
    { obrasFraccionables := true, tramoDelSujetoPasivoEjecutado := true } = true := by decide

/-- [TRLRHL 33.1] En las no fraccionables basta la ejecución de la obra. -/
example : EjecucionDeLaObra.hayDevengo { obraEjecutadaOServicioIniciado := true } = true := by decide

/-- [TRLRHL 33.2] Sin acuerdo de ordenación no se puede exigir el anticipo. -/
example : AnticipoDeContribuciones.exigible {} = false := by decide

/-- [TRLRHL 33.2] Con el acuerdo y las obras anteriores ejecutadas, sí. -/
example : AnticipoDeContribuciones.exigible { acuerdoDeOrdenacionAprobado := true } = true := by
  decide

/-- [TRLRHL 33.2] Sin ejecutar las obras del anticipo anterior, no. -/
example : AnticipoDeContribuciones.exigible
    { acuerdoDeOrdenacionAprobado := true, obrasDelAnticipoAnteriorEjecutadas := false } = false := by
  decide

/-- [TRLRHL 33.3] La transmisión se comunica en el plazo de un mes. -/
example : plazoDeComunicacionDeLaTransmision = Plazo.meses 1 := by decide

/-- [TRLRHL 33.3] Quien comunica no responde del cobro. -/
example : respondeQuienFigurabaEnElExpediente true = false := by decide

/-- [TRLRHL 33.4] Los anticipos se compensan como entrega a cuenta. -/
example : cuotaAPagar (euros 1000) (euros 300) = euros 700 := by decide

/-- [TRLRHL 33.4] Si superan la cuota, nada que pagar. -/
example : cuotaAPagar (euros 300) (euros 1000) = 0 := by decide

/-- [TRLRHL 33.5] Y el exceso se devuelve de oficio. -/
example : devolucionDeOficio (euros 1000) (euros 1500) = euros 500 := by decide

/-- [TRLRHL 33.5] Sin exceso no hay devolución. -/
example : devolucionDeOficio (euros 1500) (euros 1000) = 0 := by decide

/-- [TRLRHL 34.3] La ordenación de la contribución exige los tres contenidos. -/
example : AcuerdoDeContribuciones.ordenacionCompleta {} = false := by decide

/-- [TRLRHL 34.3] Con acuerdo y los tres contenidos, está completa. -/
example : AcuerdoDeContribuciones.ordenacionCompleta
    { hayAcuerdoDeOrdenacion := true, contieneElCostePrevisto := true,
      contieneLaCantidadARepartir := true, contieneLosCriteriosDeReparto := true } = true := by decide

/-- [TRLRHL 34.2] Sin ordenación aprobada no se puede ejecutar la obra. -/
example : AcuerdoDeContribuciones.puedeEjecutarseLaObra {} = false := by decide

/-- [TRLRHL 34.4] Las tres materias del recurso contra la cuota. -/
example : materiasDelRecursoDeLaCuota =
    [.procedenciaDeLaContribucion, .porcentajeDelCoste, .cuotaAsignada] := by decide

/-- [TRLRHL 35.1] Gestiona la entidad que ejecuta. -/
example : gestionaLaEntidadQueEjecuta = true := by decide

/-- [TRLRHL 35.2] Sin esa aprobación no queda sin efecto la unidad de actuación. -/
example : quedaSinEfectoLaUnidadDeActuacion false = false := by decide

/-- [TRLRHL 37] Frontera de la mayoría absoluta: 51 de 100 afectados. -/
example : ConstitucionDeAsociacion.mayoriaAbsoluta { votosAFavor := 51, totalAfectados := 100 } := by
  decide

/-- [TRLRHL 37] La mitad justa no es mayoría absoluta. -/
example : ¬ ConstitucionDeAsociacion.mayoriaAbsoluta { votosAFavor := 50, totalAfectados := 100 } := by
  decide

/-- [TRLRHL 37] Frontera de los dos tercios de las cuotas: 200 de 300. -/
example : ConstitucionDeAsociacion.dosTerciosDeLasCuotas
    { cuotasAFavor := 200, cuotasTotales := 300 } := by decide

/-- [TRLRHL 37] Un céntimo menos no llega. -/
example : ¬ ConstitucionDeAsociacion.dosTerciosDeLasCuotas
    { cuotasAFavor := 199, cuotasTotales := 300 } := by decide

/-- [TRLRHL 37] Las dos condiciones se exigen a la vez. -/
example : ConstitucionDeAsociacion.constituida
    { votosAFavor := 60, totalAfectados := 100, cuotasAFavor := 200, cuotasTotales := 300 } := by
  decide

/-- [TRLRHL 37] Con la mayoría de votos pero sin los dos tercios de las cuotas, no se constituye. -/
example : ¬ ConstitucionDeAsociacion.constituida
    { votosAFavor := 60, totalAfectados := 100, cuotasAFavor := 100, cuotasTotales := 300 } := by
  decide

/-- [TRLRHL 36.1] Sin asociación constituida no se promueve la obra. -/
example : puedePromoverLaObra false = false := by decide

/-- [TRLRHL 36.2] Sin exposición pública del acuerdo no cabe constituirse. -/
example : puedeConstituirseEnLaExposicion false = false := by decide

/-! ### 28. Arts. 38 a 47: impuestos, participaciones, subvenciones y precios públicos -/

/-- [TRLRHL 38.1] Los impuestos previstos en la ley se exigen sin acuerdo de imposición. -/
example : seExigeSinAcuerdoDeImposicion true false = true := by decide

/-- [TRLRHL 38.1] Si la ley exige acuerdo, no basta con la previsión. -/
example : seExigeSinAcuerdoDeImposicion true true = false := by decide

/-- [TRLRHL 38.2] Sin ley autonómica que lo prevea no cabe recargo sobre impuestos autonómicos. -/
example : admiteRecargo true false = false := by decide

/-- [TRLRHL 39.2] La participación en tributos autonómicos se rige por la ley del Parlamento
autonómico. -/
example : normaQueRegula .tributosDeLaComunidadAutonoma = .leyDelParlamentoAutonomico := by decide

/-- [TRLRHL 40.1] La subvención aplicada a fines distintos se reintegra. -/
example : Subvencion.exigeReintegro { aplicadaAAtencionDistinta := true } = true := by decide

/-- [TRLRHL 40.1] Salvo que sea sobrante no reintegrable no previsto. -/
example : Subvencion.exigeReintegro
    { aplicadaAAtencionDistinta := true, sobranteNoReintegrableNoPrevisto := true } = false := by
  decide

/-- [TRLRHL 40.1] Sin sobrante no reintegrable no cabe aplicar libremente. -/
example : Subvencion.admiteLibreAplicacion {} = false := by decide

/-- [TRLRHL 40.2] La entidad puede verificar el destino de la subvención. -/
example : admiteVerificacionDelDestino = true := by decide

/-- [TRLRHL 44.1] Frontera del precio público: cubrir exactamente el coste basta. -/
example : alcanzaElCoste (euros 100) (euros 100) := by decide

/-- [TRLRHL 44.1] Un euro por debajo no llega. -/
example : ¬ alcanzaElCoste (euros 99) (euros 100) := by decide

/-- [TRLRHL 44.1] El precio público que cubre el coste cubre el coste. -/
example : PrecioPublico.cubreElCoste { importe := euros 100, coste := euros 100 } = true := by decide

/-- [TRLRHL 44.2] Por debajo del coste y sin la excepción, el precio público no es válido. -/
example : PrecioPublico.esValido { importe := euros 50, coste := euros 100 } = false := by decide

/-- [TRLRHL 44.2] Las razones sociales sin dotación presupuestaria tampoco lo salvan. -/
example : PrecioPublico.esValido
    { importe := euros 50, coste := euros 100,
      razonesSocialesBeneficasCulturalesODeInteresPublico := true } = false := by decide

/-- [TRLRHL 44.2] Con razones y dotación, sí. -/
example : PrecioPublico.esValido
    { importe := euros 50, coste := euros 100,
      razonesSocialesBeneficasCulturalesODeInteresPublico := true,
      dotacionPresupuestaria := true } = true := by decide

/-- [TRLRHL 41] [TRLRHL 42] Cabe precio público si el servicio no está en la lista del art. 21 y no
concurre circunstancia del 20.1.B). -/
example : ServicioConPrecioPublico.procede {} = true := by decide

/-- [TRLRHL 42] Si el servicio está en la lista del art. 21, no cabe. -/
example : ServicioConPrecioPublico.procede { esServicioDelArticulo21 := true } = false := by decide

/-- [TRLRHL 43] Está obligado quien se beneficia del servicio. -/
example : obligadoAlPago false = false := by decide

/-- [TRLRHL 46.1] La obligación nace al iniciarse la prestación. -/
example : naceLaObligacion true = true := by decide

/-- [TRLRHL 46.1] Cabe depósito previo del precio. -/
example : admiteDepositoPrevioDelPrecio = true := by decide

/-- [TRLRHL 46.2] Sin causa imputable al obligado no hay devolución. -/
example : procedeDevolucionDelPrecio false = false := by decide

/-- [TRLRHL 46.3] Los precios públicos son exigibles por apremio. -/
example : exigiblePorApremio = true := by decide

/-- [TRLRHL 45] Y admiten autoliquidación. -/
example : precioPublicoEnAutoliquidacion = true := by decide

/-- [TRLRHL 47.2] El organismo autónomo solo puede fijar precios que cubran el coste. -/
example : puedeAtribuirseAOrganismoAutonomo false = false := by decide

/-- [TRLRHL 47.1] El establecimiento de precios públicos corresponde al Pleno. -/
example : correspondeAlPleno = true := by decide

/-- [TRLRHL 47.1] Que puede delegar en la Comisión de Gobierno. -/
example : admiteDelegacionEnLaComisionDeGobierno = true := by decide

/-! ### 29. Arts. 48 a 55: operaciones de crédito y avales -/

/-- [TRLRHL 48] Las tres modalidades de crédito y cobertura se pueden concertar. -/
example : ModalidadDeCredito.admiteConcertacion .cortoPlazo = true ∧
    ModalidadDeCredito.admiteConcertacion .largoPlazo = true ∧
      ModalidadDeCredito.admiteConcertacion .coberturaDeRiesgo = true := by decide

/-- [TRLRHL 48 bis.1] Toda operación financiera está sujeta al principio de prudencia. -/
example : sujetaAlPrincipioDePrudenciaFinanciera = true := by decide

/-- [TRLRHL 48 bis.3] Los pasivos se ajustan a la resolución del Tesoro y los activos a la de
Coordinación Autónoma y Local. -/
example : resolucionAplicable .pasivoFinanciero = .secretariaGeneralDelTesoro ∧
    resolucionAplicable .activoFinanciero = .secretariaGeneralDeCoordinacionAutonomicaYLocal := by
  decide

/-- [TRLRHL 48 bis.2.c)] [TRLRHL 48 bis.3] Los avales se ajustan a la resolución de Coordinación
Autónoma y Local. -/
example : resolucionAplicable .avalOGarantiaPublica =
    .secretariaGeneralDeCoordinacionAutonomicaYLocal := by decide

/-- [TRLRHL 48 bis.4] La prudencia se vela en todo el sector público. -/
example : velaPorLaPrudenciaEnTodoSuSectorPublico = true := by decide

/-- [TRLRHL 48 bis.5] El aval que no se ajusta al principio de prudencia precisa autorización. -/
example : precisaAutorizacion true false = true := by decide

/-- [TRLRHL 48 bis.5] Si se ajusta, no. -/
example : precisaAutorizacion true true = false := by decide

/-- [TRLRHL 48 bis.5] Y una operación que no es aval tampoco la precisa. -/
example : precisaAutorizacion false false = false := by decide

/-- [TRLRHL 49.1] Se puede acudir al crédito para inversiones si no se financia con ingresos de
mercado. -/
example : puedeAcudirAlCredito true false = true := by decide

/-- [TRLRHL 49.1] Si se financia mayoritariamente con ingresos de mercado, no. -/
example : puedeAcudirAlCredito true true = false := by decide

/-- [TRLRHL 49.3] La deuda local se iguala a la del Estado. -/
example : mismaCondicionQueLaDeudaDelEstado = true := by decide

/-- [TRLRHL 49.4] En los casos excepcionales no cabe emitir deuda pública. -/
example : admisibleEnLosCasosExcepcionales .emisionDeDeudaPublica = false := by decide

/-- [TRLRHL 49.6] El aval a contratistas y concesionarios está previsto. -/
example : admiteAvalAContratistasYConcesionarios = true := by decide

/-- [TRLRHL 49.7] Frontera de la participación: el 29,99 % no permite avalar. -/
example : puedeAvalarSociedadParticipada 2999 = false := by decide

/-- [TRLRHL 49.7] El 30 % justo sí. -/
example : puedeAvalarSociedadParticipada 3000 = true := by decide

/-- [TRLRHL 49.7] El porcentaje máximo garantizado es la participación: con el 30 % no se avala el
100 % del crédito. -/
example : porcentajeMaximoGarantizado 3000 = 3000 := by decide

/-- [TRLRHL 49.8] Frontera del aval: garantizar justo la financiación directa cabe. -/
example : respetaElLimiteDelAval (euros 1000) (euros 1000) = true := by decide

/-- [TRLRHL 49.8] Un euro más ya no. -/
example : respetaElLimiteDelAval (euros 1001) (euros 1000) = false := by decide

/-- [TRLRHL 50] Sin presupuesto prorrogado, el presupuesto está aprobado. -/
example : requierePresupuestoAprobado false = true := by decide

/-- [TRLRHL 50] En prórroga solo caben las modalidades excepcionales. -/
example : admiteConcertacionConPresupuesto false true = true := by decide

/-- [TRLRHL 50] Y no las demás. -/
example : admiteConcertacionConPresupuesto false false = false := by decide

/-- [TRLRHL 50] Los dos supuestos de prórroga son excepcionales y tasados. -/
example : SupuestoDeProrroga.esExcepcionalDelPrecepto .operacionDeTesoreria = true ∧
    SupuestoDeProrroga.esExcepcionalDelPrecepto .creditoParaInversionesVinculadas = true := by decide

/-- [TRLRHL 51] El crédito a corto plazo no puede pasar de un año. -/
example : plazoMaximoDelCreditoACortoPlazo = Plazo.anios 1 := by decide

/-- [TRLRHL 51] Las modalidades del precepto son a corto plazo. -/
example : ModalidadACortoPlazo.esCortoPlazo .anticipoAPlazonDeLaRecaudacion = true ∧
    ModalidadACortoPlazo.esCortoPlazo .emisionDeDeudaHastaUnAnio = true := by decide

/-- [TRLRHL 51] El tope del corto plazo es el 30 % de los ingresos corrientes liquidados. -/
example : limiteDelCreditoACortoPlazo (euros 1000) = euros 300 := by decide

/-- [TRLRHL 51] Frontera: 300 € sobre 1.000 € de ingresos caben. -/
example : respetaElLimiteDelCreditoACortoPlazo (euros 300) (euros 1000) := by decide

/-- [TRLRHL 51] Un euro más no. -/
example : ¬ respetaElLimiteDelCreditoACortoPlazo (euros 301) (euros 1000) := by decide

/-- [TRLRHL 52.2] El tope del presidente en largo plazo es el 10 % de los recursos ordinarios. -/
example : limiteDelPresidenteEnLargoPlazo (euros 1000) = euros 100 := by decide

/-- [TRLRHL 52.2] Y en corto plazo, el 15 % de los recursos corrientes liquidados. -/
example : limiteDelPresidenteEnCortoPlazo (euros 1000) = euros 150 := by decide

/-- [TRLRHL 52.2] Frontera: justo en el tope concierta el presidente. -/
example : competeAlPresidente (euros 100) (euros 100) = true ∧
    competeAlPleno (euros 100) (euros 100) = false := by decide

/-- [TRLRHL 52.2] Pasado el tope, aprueba el Pleno. -/
example : competeAlPleno (euros 101) (euros 100) = true := by decide

/-- [TRLRHL 53.1] Un ahorro neto de −1 céntimo ya es negativo; uno de 0 no. -/
example : ahorroNetoNegativo (-1) = true ∧ ahorroNetoNegativo 0 = false := by decide

/-- [TRLRHL 53.1] Con ahorro neto negativo hace falta autorización. -/
example : precisaAutorizacionPorAhorroNeto (-1) = true := by decide

/-- [TRLRHL 53.1] Y plan de saneamiento, que dura tres años. -/
example : exigePlanDeSaneamiento (-5) = true ∧ plazoDelPlanDeSaneamiento = Plazo.anios 3 := by decide

/-- [TRLRHL 53.2] El capital vivo no puede pasar del 110 % de los ingresos corrientes. -/
example : limiteDelCapitalVivo (euros 1000) = euros 1100 := by decide

/-- [TRLRHL 53.2] Un euro por encima del límite ya excede. -/
example : excedeElLimiteDelCapitalVivo (euros 1101) (euros 1000) := by decide

/-- [TRLRHL 53.2] Frontera: justo en el límite no se excede. -/
example : ¬ excedeElLimiteDelCapitalVivo (euros 1100) (euros 1000) := by decide

/-- [TRLRHL 53.4] Frontera de la población: 200.000 habitantes no permiten sustituir las
autorizaciones por el escenario de consolidación. -/
example : puedeSustituirPorEscenarioDeConsolidacion 200000 = false := by decide

/-- [TRLRHL 53.4] 200.001 sí. -/
example : puedeSustituirPorEscenarioDeConsolidacion 200001 = true := by decide

/-- [TRLRHL 53.5] La financiación en el exterior es exterior. -/
example : esFinanciacionExterior true false = true := by decide

/-- [TRLRHL 53.5] Salvo que se denomine en euros y se realice en la Unión Europea con entidades
residentes. -/
example : esFinanciacionExterior true true = false := by decide

/-- [TRLRHL 53.5] La emisión de deuda precisa autorización del Ministerio aunque no sea exterior. -/
example : precisaAutorizacionDelMinisterio false true = true := by decide

/-- [TRLRHL 53.5] Y sin ninguno de los dos títulos, no. -/
example : precisaAutorizacionDelMinisterio false false = false := by decide

/-- [TRLRHL 53.9] Las Leyes de Presupuestos pueden fijar límites anuales de acceso al crédito. -/
example : admiteLimitesAnualesDeAccesoAlCredito = true := by decide

/-- [TRLRHL 54] Los organismos autónomos y las sociedades dependientes precisan autorización del
Pleno. -/
example : precisaAutorizacionDelPleno true = true := by decide

/-- [TRLRHL 54] El informe de la Intervención es en todo caso exigible. -/
example : exigeInformeDeLaIntervencion = true := by decide

/-- [TRLRHL 55.4] Las corporaciones locales informan de su endeudamiento. -/
example : SujetoObligadoAInformar.debeInformar .corporacionesLocales = true := by decide

/-! ### 30. Arts. 56 a 58: recursos de los municipios y remisión -/

/-- [TRLRHL 56] La hacienda municipal se compone de los ocho recursos del art. 2.1. -/
example : recursosDeLosMunicipios.length = 8 := by decide

/-- [TRLRHL 57] Las tasas municipales se rigen por la sección 3.ª. -/
example : seccionDeLasTasasMunicipales = 3 := by decide

/-- [TRLRHL 58] Y las contribuciones especiales por la sección 4.ª. -/
example : seccionDeLasContribucionesEspecialesMunicipales = 4 := by decide

/-- [TRLRHL 57] [TRLRHL 58] La habilitación no permite apartarse del régimen general. -/
example : puedeElAyuntamientoApartarseDelRegimenGeneral = false := by decide

end Tasas

namespace Impuestos

open LeyEspanola.HaciendasLocales.TributosLocales

/-! ## Teoremas de invariantes -/

/-! Los enunciados siguientes no fijan un dato: dicen lo que debe valer para todo importe, todo
inmueble o todo plazo, y por eso no se pueden cerrar con `decide`. -/

/-! ### 31. Invariantes del IBI -/

/-- [TRLRHL 61.1] La prelación de derechos del IBI es total: todo derecho tiene un puesto entre el
primero y el cuarto. -/
theorem la_prelacion_cubre_los_cuatro_derechos (d : DerechoTitularidad) :
    1 ≤ rangoDerecho d ∧ rangoDerecho d ≤ 4 := by
  cases d <;> decide

/-- [TRLRHL 66.1] La base liquidable nunca crece respecto de la base imponible, sea cual sea la
reducción que se practique. -/
theorem la_base_liquidable_del_ibi_no_crece (valorCatastral reduccion : Centimos) :
    baseLiquidableIBI valorCatastral reduccion ≤ valorCatastral :=
  Nat.sub_le valorCatastral reduccion

/-- [TRLRHL 71.2] La cuota líquida del IBI nunca supera la cuota íntegra, por grande que sea la
bonificación declarada. -/
theorem la_cuota_liquida_del_ibi_no_crece (cuotaIntegra bonificaciones : Centimos) :
    cuotaLiquidaIBI cuotaIntegra bonificaciones ≤ cuotaIntegra :=
  Nat.sub_le cuotaIntegra bonificaciones

/-- [TRLRHL 68.3] El coeficiente reductor del IBI es decreciente con los años de reducción: cuanto más
tarde, menor coeficiente y por tanto menor reducción. -/
theorem el_coeficiente_reductor_del_ibi_baja (a b : Nat) (h : a ≤ b) :
    coeficienteReductorDelAnioDeReduccion b ≤ coeficienteReductorDelAnioDeReduccion a := by
  unfold coeficienteReductorDelAnioDeReduccion
  have hab : a + 1 ≤ b + 1 := by omega
  have hmul : 1000 * (a + 1) ≤ 1000 * (b + 1) := Nat.mul_le_mul_left 1000 hab
  exact Nat.sub_le_sub_left hmul 10000

/-- [TRLRHL 68.3] Agotado el período de nueve años, la reducción es exactamente cero: el índice 9
—el décimo año— ya no deja reducción que practicar. -/
theorem la_reduccion_del_ibi_desaparece_en_el_decimo_anio (valorCatastralNuevo valorBase : Centimos) :
    reduccionIBI 9 valorCatastralNuevo valorBase = 0 := by
  unfold reduccionIBI componenteIndividualIBI coeficienteReductorDelAnioDeReduccion
  have h : (10000 : Nat) - 1000 * (9 + 1) = 0 := by decide
  simp only [aplicarPuntosBasicos, h, Nat.mul_zero, Nat.zero_div]

/-- [TRLRHL 72.1] [TRLRHL 72.2] El tipo supletorio de cada clase de inmueble está dentro de los
límites legales: si el ayuntamiento no acuerda tipo, el que se aplica es válido. -/
theorem el_tipo_supletorio_del_ibi_es_valido (clase : ClaseInmueble) :
    TipoValido clase (tipoSupletorioIBI clase) := by
  cases clase <;> decide

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Ninguna bonificación obligatoria del IBI llega al
100 %: el techo legal es el 95 % de las cooperativas agrarias. -/
theorem ninguna_bonificacion_obligatoria_del_ibi_llega_al_cien (b : BonificacionObligatoriaIBI) :
    bonificacionMaximaObligatoria b ≤ 9500 := by
  cases b <;> decide

/-! ### 32. Invariantes del IAE y del IVTM -/

/-- [TRLRHL 89.2] Los trimestres que prorratea el alta más los que prorratea la baja suman los cuatro
del año: cualquier trimestre de comienzo y de cese reparten el mismo total. -/
theorem el_alta_y_la_baja_del_iae_suman_cuatro_trimestres (trimestre : Nat) (h1 : 1 ≤ trimestre)
    (h2 : trimestre ≤ 4) :
    trimestresQueRestanDelAlta trimestre + trimestresHastaLaBaja trimestre = 4 := by
  unfold trimestresQueRestanDelAlta trimestresHastaLaBaja
  omega

/-- [TRLRHL 86] Ningún coeficiente de ponderación baja de 1,29: el tramo más bajo es el suelo de la
tabla. -/
theorem el_coeficiente_de_ponderacion_no_baja_de_uno_coma_veintinueve (incn : Centimos) :
    12900 ≤ coeficienteDePonderacion incn := by
  unfold coeficienteDePonderacion
  split <;> (try split) <;> (try split) <;> (try split) <;> decide

/-- [TRLRHL 82.1] La exención de oficio del IAE no depende de la cifra de negocios: con una clase
exenta por su naturaleza y sin carácter rogado, cualquier importe neto de cifra de negocios y
cualquier número de períodos deja al sujeto exento. -/
theorem la_exencion_de_oficio_no_depende_de_la_cifra (clase : ClaseSujetoIAE)
    (h1 : ExentoPorClase clase = true) (h2 : ExencionRogadaIAE clase = false) (incn : Centimos)
    (periodos : Nat) (inicio opera solicitada : Bool) :
    ExentoIAE ⟨clase, incn, periodos, inicio, opera, solicitada⟩ := by
  simp [ExentoIAE, h1, h2]

/-- [TRLRHL 95.6] Ninguna bonificación del IVTM pasa del 100 % de la cuota: el tope del carburante y
del motor es el 75 % y el del vehículo histórico, el 100 %. -/
theorem el_tope_de_la_bonificacion_del_ivtm_no_pasa_del_cien (b : BonificacionIVTM) :
    maximoBonificacionIVTM b ≤ 10000 := by
  cases b <;> decide

/-! ### 33. Invariantes del ICIO y del IIVTNU -/

/-- [TRLRHL 102.1] La base imponible del ICIO es el coste de ejecución material y nada más: el IVA,
las tasas, los honorarios y el beneficio industrial no la tocan. -/
theorem la_base_del_icio_es_el_coste_de_ejecucion (c : CosteObra) :
    baseImponibleICIO c = c.ejecucionMaterial := rfl

/-- [TRLRHL 103.1] La liquidación definitiva del ICIO siempre tiene uno de los tres resultados
posibles: exigir la diferencia, reintegrarla o no girar nada. -/
theorem la_liquidacion_definitiva_del_icio_tiene_un_resultado
    (baseProvisional baseDefinitiva : Centimos) :
    resultadoDeLaLiquidacion baseProvisional baseDefinitiva = .seExige ∨
      resultadoDeLaLiquidacion baseProvisional baseDefinitiva = .seReintegra ∨
        resultadoDeLaLiquidacion baseProvisional baseDefinitiva = .sinDiferencia := by
  unfold resultadoDeLaLiquidacion
  split <;> (try split) <;> simp

/-- [TRLRHL 104.5] Sin valor catastral total la proporción del suelo es cero: la división entera de
`Nat` por cero no rompe el cálculo. -/
theorem la_proporcion_del_suelo_es_cero_sin_valor_catastral (v : ValoresDelTerreno)
    (h : v.valorCatastralTotal = 0) : proporcionDelTerreno v = 0 := by
  unfold proporcionDelTerreno
  simp [h]

/-- [TRLRHL 104.5] El incremento real del suelo nunca supera el valor del suelo transmitido: la
diferencia se trunca a cero y no hay magnitudes negativas. -/
theorem el_incremento_real_no_supera_el_valor_transmitido (v : ValoresDelTerreno) :
    incrementoRealDelSuelo v ≤ valorDelSueloTransmitido v :=
  Nat.sub_le (valorDelSueloTransmitido v) (valorDelSueloAdquirido v)

/-- [TRLRHL 108.1] Todo tipo admisible del IIVTNU respeta el techo del 30 %: la validez implica el
límite. -/
theorem el_tipo_del_iivtnu_admisible_no_pasa_del_treinta (tipo : PuntosBasicos)
    (h : TipoIIVTNUValido tipo) : tipo ≤ 3000 :=
  h

end Impuestos

namespace Tasas

open LeyEspanola.HaciendasLocales.TasasYContribuciones

/-! ### 34. Invariantes de las tasas y de las contribuciones especiales -/

/-- [TRLRHL 31.1] La base de la contribución especial nunca pasa del 90 % del coste soportado: el
porcentaje máximo es el techo del reparto. -/
theorem la_base_de_la_contribucion_no_pasa_del_noventa_por_cien (coste : Centimos) :
    baseMaxima coste ≤ coste :=
  LeyEspanola.HaciendasLocales.TributosLocales.aplicarPuntosBasicos_le_base coste 9000 (by decide)

/-- [TRLRHL 32.1.b)] El tope de la cuota por extinción de incendios nunca pasa del 5 % de las primas:
el exceso empieza exactamente donde acaba el tope. -/
theorem el_tope_de_la_cuota_sobre_primas_es_el_cinco_por_ciento (primas : Centimos) :
    topeDeLaCuotaSobrePrimas primas ≤ primas :=
  LeyEspanola.HaciendasLocales.TributosLocales.aplicarPuntosBasicos_le_base primas 500 (by decide)

/-- [TRLRHL 31.6] La compensación y el exceso de la subvención agotan la subvención: no sobra ni falta
un céntimo entre la parte que compensa la cuota del sujeto que la otorgó y la que reduce las cuotas
de los demás. -/
theorem la_compensacion_y_el_exceso_agotan_la_subvencion (cuota subvencion : Centimos) :
    compensacionDeLaSubvencion cuota subvencion + excesoDeLaSubvencion cuota subvencion =
      subvencion := by
  unfold compensacionDeLaSubvencion excesoDeLaSubvencion minCentimos restarTruncado
  by_cases h : cuota ≤ subvencion
  · rw [ite_eq_left (by simp [h]), Nat.add_comm]
    exact Nat.sub_add_cancel h
  · rw [ite_eq_right (by simp [h]), Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.lt_of_not_ge h))]
    exact Nat.add_zero subvencion

/-- [TRLRHL 33.4] La cuota a pagar tras los anticipos nunca supera la cuota definitiva: la
compensación es una entrega a cuenta y no un recargo. -/
theorem el_anticipo_no_hace_crecer_la_cuota_definitiva (cuotaDefinitiva anticipos : Centimos) :
    cuotaAPagar cuotaDefinitiva anticipos ≤ cuotaDefinitiva :=
  Nat.sub_le cuotaDefinitiva anticipos

/-- [TRLRHL 33.5] La devolución de oficio nunca supera lo anticipado. -/
theorem la_devolucion_de_oficio_no_supera_los_anticipos (cuotaDefinitiva anticipos : Centimos) :
    devolucionDeOficio cuotaDefinitiva anticipos ≤ anticipos :=
  Nat.sub_le anticipos cuotaDefinitiva

/-- [TRLRHL 17.1] Treinta días naturales de exposición pública cumplen el mínimo legal, con
independencia de cuántos de ellos sean hábiles. -/
theorem la_exposicion_de_treinta_dias_naturales_es_suficiente (c : Computo) (h : 30 ≤ c.naturales) :
    exposicionSuficiente c := by
  unfold exposicionSuficiente Computo.alcanzaElMinimo Computo.dias plazoDeExposicionPublica
    Plazo.diasEquivalentes Plazo.dias
  simpa using h

/-- [TRLRHL 44.1] El precio público que alcanza el coste es válido, sin necesidad de acudir a la
excepción del apartado 2. -/
theorem el_precio_publico_que_cubre_el_coste_es_valido (p : PrecioPublico)
    (h : p.coste ≤ p.importe) : p.esValido = true := by
  unfold PrecioPublico.esValido PrecioPublico.cubreElCoste PrecioPublico.excepcionDelApartado2
  simp [alcanzaElCoste, h]

/-- [TRLRHL 52.2] Dentro del tope del art. 52.2 la competencia es del presidente y no del Pleno: las
dos reglas son complementarias y nunca coinciden. -/
theorem dentro_del_tope_compete_al_presidente_y_no_al_pleno (importeAcumulado limite : Centimos)
    (h : importeAcumulado ≤ limite) :
    competeAlPresidente importeAcumulado limite = true ∧
      competeAlPleno importeAcumulado limite = false := by
  simp [competeAlPresidente, competeAlPleno, h]

end Tasas

end LeyEspanola.Pruebas.AdversarialesHHLL
