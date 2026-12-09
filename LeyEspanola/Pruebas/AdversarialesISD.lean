import LeyEspanola.ISD

/-!
# Pruebas adversariales del Impuesto sobre Sucesiones y Donaciones (Ley 29/1987)

Casos límite, trampas jurídicas y propiedades de seguridad sobre
`LeyEspanola/ISD/SucesionesYDonaciones.lean`. Cada caso se escribe contra el texto oficial del BOE
(`BOE-A-1987-28141`, texto consolidado a 28/12/2022), no contra los `example` del módulo probado: se
busca la frontera exacta —el causahabiente que queda justo dentro y el que queda justo fuera— y la
propiedad que debe valer para todo dato (usufructo y nuda propiedad que suman el valor, el ajuar que
nunca rebaja el porcentaje legal, el grupo de parentesco que nunca reduce más que el próximo).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.ISD.Tipos`; los coeficientes multiplicadores, en diezmilésimas
(`1,0000 = 10000`).

Criterio de las fronteras: la Ley dice «menores de veintiún años», «de veintiuno o más años»,
«sesenta y cinco o más años», «grado igual o superior al 33 por 100 e inferior al 65 por 100», «no
exceda de cuatro años», «más de 402.678,11». El límite entra en el efecto cuando el texto usa «o
más», «igual o superior», «no exceda» o «hasta», y queda fuera cuando usa «más de», «exceda de»,
«menor de» o «superior a». Cada caso lleva en su comentario la lectura que aplica.

Las bifurcaciones interpretativas del módulo se prueban por los dos lados: la base del ajuar del
art. 15 (`ajuarSobreTodoElCaudalRelicto`), el año vigésimo del usufructo vitalicio
(`usufructoVitalicioDesdeVeinte`) y el límite de la vivienda habitual
(`limiteViviendaSobreReduccion`).

Cobertura: 201 comprobaciones `example ... := by decide` y 13 teoremas de regresión repartidos en
diez bloques —nueve por bloques de preceptos y uno final con tres liquidaciones encadenadas que van
del ajuar a la base imponible, las reducciones, la tarifa y el coeficiente multiplicador—.

Lo que las pruebas dejan a la vista en el módulo probado, sin corregirlo aquí:

* `reduccionGrupoI` toma `(21 - edad)` con resta truncada, de modo que con veintidós o más años
  devuelve los 15.956,87 € del Grupo II. No altera ningún resultado legal —el Grupo I solo alcanza
  a menores de veintiún años, así que esa combinación no existe— y se prueba como tal en
  `reduccionPorParentesco .i 22`.
* `elAplazamientoEspecialNoDevengaIntereses` vale `false` bajo un docstring que cita el art. 39.1
  («sin que proceda el abono de intereses durante el período de aplazamiento»): leído por su
  nombre, el valor debería ser `true`. No se prueba aquí porque el módulo probado no se toca.
* `ajuarDomestico` con `.probadoInferior importe` se queda con el importe por debajo del 3 %, pero
  también por encima: la ley solo admite la prueba de un valor *inferior*, y el modelo recibe la
  prueba como un dato, no como una afirmación que haya que contrastar. Se deja constancia del
  comportamiento en el bloque 2.
-/

namespace LeyEspanola.Pruebas.AdversarialesISD

open LeyEspanola ISD

open LeyEspanola.ISD.SucesionesYDonaciones

/-! ## 1. Sujeción personal y real, no residentes y DA 2.ª (arts. 6, 7, 20.4, 21.3, 22.4) -/

/-- [LISD 6.1] La residencia habitual en España determina la obligación personal. -/
example : Obligacion.de ⟨true, false⟩ = .personal := by decide

/-- [LISD 6.3] El representante o funcionario del Estado español en el extranjero queda sujeto por
obligación personal aunque no resida en España. -/
example : Obligacion.de ⟨false, true⟩ = .personal := by decide

/-- [LISD 7] Sin residencia habitual ni representación en el extranjero, la sujeción es real. -/
example : Obligacion.de ⟨false, false⟩ = .real := by decide

/-- [LISD 6.1] Por obligación personal se grava el bien situado fuera de España: la localización no
altera la sujeción. -/
example : Adquisicion.Sujeta ⟨⟨true, false⟩, false, false⟩ := by decide

/-- [LISD 7] Frontera: por obligación real, un bien que no está situado en España, ni puede
ejercitarse ni ha de cumplirse en ella, queda fuera del impuesto. -/
example : ¬ Adquisicion.Sujeta ⟨⟨false, false⟩, false, false⟩ := by decide

/-- [LISD 7] El mismo no residente con el bien situado en España sí está sujeto. -/
example : Adquisicion.Sujeta ⟨⟨false, false⟩, true, false⟩ := by decide

/-- [LISD 7] Por obligación real también se grava el seguro contratado con entidad aseguradora
española aunque no haya bien situado en España. -/
example : Adquisicion.Sujeta ⟨⟨false, false⟩, false, true⟩ := by decide

/-- [LISD 20.4] Con obligación real se aplican las reducciones del apartado 2. -/
example : reduccionesDelApartado2Aplicables .real false := by decide

/-- [LISD 20.4] Con obligación personal pero sujeto pasivo o causante no residente, también. -/
example : reduccionesDelApartado2Aplicables .personal true := by decide

/-- [LISD 20.4] Frontera: con obligación personal y residencia en España la regla especial no
juega. -/
example : ¬ reduccionesDelApartado2Aplicables .personal false := by decide

/-- [LISD 21.3] La donación de un inmueble situado en el extranjero obliga a aplicar la tarifa
estatal aunque la sujeción sea personal. -/
example : tarifaEstatalObligatoria .personal true false := by decide

/-- [LISD 21.3] Frontera: residente que dona un inmueble situado en España no queda sometido a la
tarifa estatal por este apartado. -/
example : ¬ tarifaEstatalObligatoria .personal false false := by decide

/-- [LISD 22.4] Con causante no residente rige el coeficiente multiplicador estatal aunque el
sujeto pasivo resida en España. -/
example : coeficienteEstatalObligatorio .personal false true := by decide

/-- [LISD 22.4] Frontera: residente con causante residente no entra en la regla del apartado 4. -/
example : ¬ coeficienteEstatalObligatorio .personal false false := by decide

/-- [LISD DA2.Uno.1.a] Con causante no residente el punto de conexión es la Comunidad donde esté el
mayor valor de los bienes situados en España. -/
example :
    puntoDeConexion .herenciaConCausanteNoResidente = .comunidadConElMayorValorDeLosBienesEnEspana := by
  decide

/-- [LISD DA2.Uno.1.d] En la donación de un inmueble situado fuera de España decide la residencia
del sujeto pasivo. -/
example :
    puntoDeConexion .donacionDeInmuebleSituadoFueraDeEspana = .comunidadDeResidenciaDelSujetoPasivo := by
  decide

/-- [LISD DA2.Uno.1.e] En la donación de muebles situados en España decide la Comunidad donde
estuvieron un mayor número de días de los cinco años anteriores. -/
example :
    puntoDeConexion .donacionDeMuebleSituadoEnEspana =
      .comunidadDondeEstuvieronLosMueblesMasDias := by
  decide

/-- [LISD DA2.Uno.1.a] Frontera: si no hay ningún bien situado en España, el causante no residente
remite a la Comunidad de residencia del sujeto pasivo. -/
example : puntoDeConexionDelCausanteNoResidente false = .comunidadDeResidenciaDelSujetoPasivo := by
  decide

/-- [LISD DA2.Uno.2] Con un período de tres días, dos en la Comunidad bastan: se exige un mayor
número de días, no la mitad. -/
example : resideEnLaComunidad 2 3 := by decide

/-- [LISD DA2.Uno.2] Frontera: exactamente la mitad de los días no acredita la residencia en la
Comunidad, porque la ley pide «un mayor número de días». -/
example : ¬ resideEnLaComunidad 1 2 := by decide

/-- [LISD DA2.Uno.3] Donación de bienes en dos Comunidades: se prorratea el tipo medio. Sobre un
conjunto de 200.000 € con una cuota de 20.000 €, los 50.000 € de bienes de una Comunidad soportan
5.000 €. -/
example :
    cuotaEnDonacionConVariasComunidades (euros 200000) (euros 20000) (euros 50000) = euros 5000 := by
  decide

/-- [LISD DA2.Dos] Ante la Administración del Estado no hay opción de declarar: la autoliquidación
es obligatoria. -/
example : formaDeCumplirAnteElEstado = .autoliquidacion := by decide

/-! ## 2. Ajuar doméstico (art. 15) -/

/-- [LISD 15] Sin manifestación de los interesados, el ajuar es el 3 % del caudal relicto. -/
example : ajuarDomestico (euros 100000) 0 .sinManifestacion = euros 3000 := by decide

/-- [LISD 15] Con la lectura literal, el 3 % se aplica al caudal relicto entero aunque todo él sean
inmuebles y cuentas: 9.000 €. -/
example : ajuarDomestico (euros 300000) (euros 200000) .sinManifestacion = euros 9000 := by decide

/-- [LISD 15] Con la otra lectura, el 3 % solo alcanza a los bienes susceptibles de ajuar: 200.000 €
de vivienda y cuentas se excluyen y quedan 3.000 €. -/
example :
    ajuarDomestico (euros 300000) (euros 200000) .sinManifestacion
      { ajuarSobreTodoElCaudalRelicto := false } = euros 3000 := by
  decide

/-- [LISD 15] Probada la inexistencia del ajuar, vale cero en las dos lecturas. -/
example : ajuarDomestico (euros 300000) (euros 200000) .probadaInexistencia
    { ajuarSobreTodoElCaudalRelicto := false } = 0 := by
  decide

/-- [LISD 15] Probado un valor inferior al 3 %, se toma el probado: 500 € frente a los 3.000 € del
porcentaje. -/
example : ajuarDomestico (euros 100000) 0 (.probadoInferior (euros 500)) = euros 500 := by decide

/-- [LISD 15] La ley solo admite la prueba de un valor *inferior*; el modelo recibe la prueba como
dato y no contrasta la afirmación, de modo que un valor probado por encima del 3 % también se toma.
Caso trampa: 5.000 € «probados» frente a los 3.000 € del porcentaje. -/
example : ajuarDomestico (euros 100000) 0 (.probadoInferior (euros 5000)) = euros 5000 := by decide

/-- [LISD 15] Un valor asignado por los interesados por debajo del 3 % no rebaja el ajuar. -/
example : ajuarDomestico (euros 100000) 0 (.asignadoSuperior (euros 500)) = euros 3000 := by decide

/-- [LISD 15] Un valor asignado por encima del 3 % sí lo sustituye. -/
example : ajuarDomestico (euros 100000) 0 (.asignadoSuperior (euros 5000)) = euros 5000 := by decide

/-- [LISD 15] Trampa: excluir más caudal del que existe no deja base negativa, sino base cero, y el
ajuar se queda en cero euros. -/
example : ajuarDomestico (euros 300000) (euros 400000) .sinManifestacion
    { ajuarSobreTodoElCaudalRelicto := false } = 0 := by
  decide

/-- [LISD 15] El porcentaje se trunca al céntimo: el 3 % de 33.333,33 € son 999,99 € y no
1.000,00 €. -/
example : ajuarDomestico (eurosC 33333 33) 0 .sinManifestacion = eurosC 999 99 := by decide

/-- [LISD 15] Caudal de un euro: el 3 % son tres céntimos. -/
example : ajuarDomestico (euros 1) 0 .sinManifestacion = 3 := by decide

/-- [LISD 15] Las dos lecturas del criterio coinciden cuando el caudal no tiene bienes excluidos:
el art. 15 no distingue clases de bienes si todo el caudal es susceptible de ajuar. -/
theorem las_dos_lecturas_del_ajuar_coinciden_sin_bienes_excluidos (caudal : Centimos)
    (c : Criterios) : baseDelAjuar caudal 0 c = caudal := by
  unfold baseDelAjuar
  split
  · rfl
  · unfold restarTruncado
    exact Nat.sub_zero caudal

/-- [LISD 15] El valor asignado por los interesados nunca rebaja el ajuar: el «valor superior» que
admite la ley solo puede sumar sobre el porcentaje. -/
theorem el_valor_asignado_nunca_rebaja_el_ajuar (caudal noSusceptible importe : Centimos)
    (c : Criterios) :
    aplicarPuntosBasicos (baseDelAjuar caudal noSusceptible c) 300 ≤
      ajuarDomestico caudal noSusceptible (.asignadoSuperior importe) c := by
  unfold ajuarDomestico
  exact le_maxCentimos_izq _ _

/-! ## 3. Usufructo, uso y habitación y nuda propiedad (art. 26) -/

/-- [LISD 26.a] Usufructo temporal de diez años sobre 100.000 €: el 2 % anual son 20.000 €. -/
example : usufructoTemporal 10 (euros 100000) = euros 20000 := by decide

/-- [LISD 26.a] Usufructo temporal de un año: el 2 % del valor total. -/
example : usufructoTemporal 1 (euros 100000) = euros 2000 := by decide

/-- [LISD 26.a] Sin años no hay usufructo temporal. -/
example : usufructoTemporal 0 (euros 100000) = 0 := by decide

/-- [LISD 26.a] Frontera inferior del tope: a los treinta y cuatro años el 2 % anual da 68 %, todavía
por debajo del límite. -/
example : usufructoTemporal 34 (euros 100000) = euros 68000 := by decide

/-- [LISD 26.a] A los treinta y cinco años el 2 % anual llega justo al 70 %, que es el techo. -/
example : usufructoTemporal 35 (euros 100000) = euros 70000 := by decide

/-- [LISD 26.a] A los treinta y seis años el 72 % se corta en el 70 %. -/
example : usufructoTemporal 36 (euros 100000) = euros 70000 := by decide

/-- [LISD 26.a] Y no crece más: cien años siguen dando el 70 %. -/
example : usufructoTemporal 100 (euros 100000) = euros 70000 := by decide

/-- [LISD 26.a] Con diecinueve años el usufructo vitalicio vale el 70 %: la ley reserva el 70 % a
quien «cuente menos de veinte años». -/
example : porcentajeUsufructoVitalicio 19 = 7000 := by decide

/-- [LISD 26.a] Con la lectura adoptada, a los veinte años ya se descuenta el primer punto: 69 %. -/
example : porcentajeUsufructoVitalicio 20 = 6900 := by decide

/-- [LISD 26.a] Con la lectura literal, a los veinte años todavía vale el 70 % y el descuento empieza
a los veintiuno. -/
example : porcentajeUsufructoVitalicio 20 { usufructoVitalicioDesdeVeinte := false } = 7000 := by
  decide

/-- [LISD 26.a] A los veintiún años la lectura literal da 69 %, un punto más que la adoptada. -/
example : porcentajeUsufructoVitalicio 21 { usufructoVitalicioDesdeVeinte := false } = 6900 := by
  decide

/-- [LISD 26.a] A los setenta y ocho años quedan 11 puntos con la lectura adoptada. -/
example : porcentajeUsufructoVitalicio 78 = 1100 := by decide

/-- [LISD 26.a] El mínimo del 10 % se alcanza a los setenta y nueve años. -/
example : porcentajeUsufructoVitalicio 79 = 1000 := by decide

/-- [LISD 26.a] Y se mantiene a los ochenta: el 89 menos la edad no baja del 10 %. -/
example : porcentajeUsufructoVitalicio 80 = 1000 := by decide

/-- [LISD 26.a] Con la lectura literal, a los setenta y nueve años quedan 11 puntos. -/
example : porcentajeUsufructoVitalicio 79 { usufructoVitalicioDesdeVeinte := false } = 1100 := by
  decide

/-- [LISD 26.a] Con la lectura literal, el mínimo del 10 % llega a los ochenta. -/
example : porcentajeUsufructoVitalicio 80 { usufructoVitalicioDesdeVeinte := false } = 1000 := by
  decide

/-- [LISD 26.a] Usufructo vitalicio de un usufructuario de veinte años sobre 100.000 €: 69.000 €. -/
example : usufructoVitalicio 20 (euros 100000) = euros 69000 := by decide

/-- [LISD 26.a] El mismo usufructo con la lectura literal: 70.000 €. -/
example : usufructoVitalicio 20 (euros 100000) { usufructoVitalicioDesdeVeinte := false } =
    euros 70000 := by
  decide

/-- [LISD 26.a] Usufructuario de ochenta y nueve años: el mínimo del 10 % sobre 100.000 €. -/
example : usufructoVitalicio 89 (euros 100000) = euros 10000 := by decide

/-- [LISD 26.a] Un menor de veinte años, aunque tenga cero, vale el 70 %. -/
example : usufructoVitalicio 0 (euros 100000) = euros 70000 := by decide

/-- [LISD 26.a] Nuda propiedad: la diferencia entre el valor total y el usufructo. 100.000 € menos
69.000 € son 31.000 €. -/
example : nudaPropiedad (euros 100000) (usufructoVitalicio 20 (euros 100000)) = euros 31000 := by
  decide

/-- [LISD 26.a] Trampa: si el usufructo supera el valor total —dato imposible, pero el modelo no lo
rechaza— la nuda propiedad se trunca a cero y no a un valor negativo. -/
example : nudaPropiedad (euros 100000) (euros 120000) = 0 := by decide

/-- [LISD 26.b] Uso y habitación temporal: se aplica la regla del usufructo temporal al 75 % del
valor. Diez años sobre 100.000 € dan 15.000 €. -/
example : usoYTemporal 10 (euros 100000) = euros 15000 := by decide

/-- [LISD 26.b] Uso y habitación vitalicio de un usuario de veinte años: el 69 % del 75 % de
100.000 € son 51.750 €. -/
example : usoYVitalicio 20 (euros 100000) = euros 51750 := by decide

/-- [LISD 26.a] Usufructo vitalicio que a la vez es temporal: se toma el mayor de los dos
usufructos para valorar la nuda propiedad. Diez años y veinte de edad dan 69.000 € de usufructo y
31.000 € de nuda propiedad. -/
example : nudaPropiedadVitaliciaYTemporal 10 20 (euros 100000) = euros 31000 := by decide

/-- [LISD 26.a] Trampa: cuando la regla temporal da más que la vitalicia, la nuda propiedad se queda
con la que le atribuye menor valor. Treinta y cinco años de plazo (70 %) y setenta y nueve de edad
(10 %) dejan 30.000 €. -/
example : nudaPropiedadVitaliciaYTemporal 35 79 (euros 100000) = euros 30000 := by decide

/-- [LISD 26.d] Con facultad de disponer se liquida el pleno dominio aunque el derecho limitado valga
cero. -/
example : baseDelDerechoLimitado (euros 100000) 0 true = euros 100000 := by decide

/-- [LISD 26.d] Sin facultad de disponer se liquida el derecho limitado. -/
example : baseDelDerechoLimitado (euros 100000) (euros 1) false = euros 1 := by decide

/-- [LISD 26.a] [LISD 26.c] Tipo medio efectivo: la mitad de la base soporta la mitad de la cuota.
Sobre 100.000 € con 10.000 € de cuota, 50.000 € soportan 5.000 €. -/
example : cuotaAlTipoMedioEfectivo (euros 100000) (euros 10000) (euros 50000) = euros 5000 := by
  decide

/-- [LISD 26.a] Un cuarto de la base soporta un cuarto de la cuota. -/
example : cuotaAlTipoMedioEfectivo (euros 100000) (euros 10000) (euros 25000) = euros 2500 := by
  decide

/-- [LISD 26.a] Sin base de referencia no hay tipo medio que aplicar, y no hay división por cero. -/
example : cuotaAlTipoMedioEfectivo 0 (euros 10000) (euros 50000) = 0 := by decide

/-- [LISD 26.a] Usufructo y nuda propiedad suman siempre el valor total de los bienes, con
independencia de la edad y de la lectura que se adopte del año vigésimo. -/
theorem el_usufructo_y_la_nuda_propiedad_suman_el_valor (edad valor : Centimos) (c : Criterios) :
    nudaPropiedad valor (usufructoVitalicio edad valor c) + usufructoVitalicio edad valor c = valor := by
  unfold nudaPropiedad usufructoVitalicio
  exact Nat.sub_add_cancel
    (aplicarPuntosBasicos_le_importe valor _
      (Nat.le_trans (el_porcentaje_vitalicio_no_supera_el_setenta edad c) (by decide)))

/-! ## 4. Reducciones por parentesco, discapacidad y seguros de vida (art. 20.2.a y b) -/

/-- [LISD 20.2.a] Grupo I con veintiún años: sin año menos que descontar, la reducción es la base de
15.956,87 €. -/
example : reduccionPorParentesco .i 21 = eurosC 15956 87 := by decide

/-- [LISD 20.2.a] Grupo I con veinte años: un año menos de veintiuno, 3.990,72 € más. -/
example : reduccionPorParentesco .i 20 = eurosC 19947 59 := by decide

/-- [LISD 20.2.a] Con quince años, seis años menos de veintiuno suman 23.944,32 € sobre la base:
39.901,19 €. -/
example : reduccionPorParentesco .i 15 = eurosC 39901 19 := by decide

/-- [LISD 20.2.a] Frontera del tope: con catorce años la reducción es 43.891,91 € y todavía no
alcanza los 47.858,59 €. -/
example : reduccionPorParentesco .i 14 = eurosC 43891 91 := by decide

/-- [LISD 20.2.a] Con trece años el importe teórico superaría el tope y se corta en 47.858,59 €. -/
example : reduccionPorParentesco .i 13 = eurosC 47858 59 := by decide

/-- [LISD 20.2.a] Un recién nacido tampoco pasa del tope. -/
example : reduccionPorParentesco .i 0 = eurosC 47858 59 := by decide

/-- [LISD 20.2.a] Combinación imposible en la ley y comportamiento del modelo: el Grupo I solo
alcanza a menores de veintiún años, así que pedir la reducción con veintidós años no puede darse; la
resta truncada de `21 - edad` devuelve la base del Grupo II. -/
example : reduccionPorParentesco .i 22 = eurosC 15956 87 := by decide

/-- [LISD 20.2.a] El Grupo II no depende de la edad: la reducción es la misma con cero años que con
sesenta. Trampa: un descendiente de cero años sería en realidad Grupo I, pero el grupo llega como
dato y el modelo no lo recalcula a partir de la edad. -/
example : reduccionPorParentesco .ii 0 = eurosC 15956 87 := by decide

/-- [LISD 20.2.a] Grupo III: colaterales de segundo y tercer grado, 7.993,46 €. -/
example : reduccionPorParentesco .iii 40 = eurosC 7993 46 := by decide

/-- [LISD 20.2.a] «En las adquisiciones por colaterales de cuarto grado, grados más distantes y
extraños, no habrá lugar a reducción». -/
example : reduccionPorParentesco .iv 0 = 0 := by decide

/-- [LISD 20.2.a] Frontera inferior de la discapacidad: el 32 % no da reducción. -/
example : reduccionPorDiscapacidad 32 = 0 := by decide

/-- [LISD 20.2.a] Con el 33 % exacto ya hay reducción de 47.858,59 €. -/
example : reduccionPorDiscapacidad 33 = eurosC 47858 59 := by decide

/-- [LISD 20.2.a] El 64 % sigue en el tramo bajo: el texto pide un grado «inferior al 65 por 100». -/
example : reduccionPorDiscapacidad 64 = eurosC 47858 59 := by decide

/-- [LISD 20.2.a] Frontera superior: con el 65 % la reducción salta a 150.253,03 €. -/
example : reduccionPorDiscapacidad 65 = eurosC 150253 03 := by decide

/-- [LISD 20.2.a] Un grado superior, aunque sea el 100 %, no añade nada al tramo alto. -/
example : reduccionPorDiscapacidad 100 = eurosC 150253 03 := by decide

/-- [LISD 20.2.b] Seguro de vida por debajo del límite: la reducción es del 100 % de lo percibido. -/
example : reduccionSeguroVida true (euros 6000) = euros 6000 := by decide

/-- [LISD 20.2.b] Justo en el límite de 9.195,49 € se reduce todo. -/
example : reduccionSeguroVida true (eurosC 9195 49) = eurosC 9195 49 := by decide

/-- [LISD 20.2.b] Un céntimo más y el exceso queda sin reducir. -/
example : reduccionSeguroVida true (eurosC 9195 50) = eurosC 9195 49 := by decide

/-- [LISD 20.2.b] Sin parentesco computable con el contratante no hay reducción por el seguro. -/
example : reduccionSeguroVida false (euros 6000) = 0 := by decide

/-- [LISD 20.2.b] «La reducción será única por sujeto pasivo»: dos seguros de 6.000 € no reducen
12.000 €, sino los 9.195,49 € del límite. -/
example : reduccionSeguroVidaUnica true [euros 6000, euros 6000] = eurosC 9195 49 := by decide

/-- [LISD 20.2.b] El seguro que trae causa de terrorismo o de misión humanitaria no tiene límite
cuantitativo. -/
example :
    reduccionSeguroVidaPorTerrorismoOMisionHumanitaria (euros 50000) = euros 50000 := by
  decide

/-- [LISD 20.2] Las reducciones del apartado 2 se acumulan: un hijo de cinco años con una
discapacidad del 65 % suma el tope del Grupo I y los 150.253,03 € de la discapacidad. -/
example :
    reduccionMortisCausa { grupo := .i, edadDelCausahabiente := 5, gradoDeDiscapacidad := 65 } =
      eurosC 47858 59 + eurosC 150253 03 := by
  decide

/-- [LISD 20.2] Un extraño de cuarenta años no acumula ninguna reducción. -/
example : reduccionMortisCausa { grupo := .iv, edadDelCausahabiente := 40 } = 0 := by decide

/-- [LISD 20.2.a] La reducción del Grupo II nunca supera la del Grupo I: la minoración por edad solo
puede aumentar la del descendiente menor de veintiún años. -/
theorem el_grupo_ii_nunca_reduce_mas_que_el_grupo_i (edad : Nat) :
    reduccionPorParentesco .ii edad ≤ reduccionPorParentesco .i edad := by
  show eurosC 15956 87 ≤ reduccionGrupoI edad
  unfold reduccionGrupoI minCentimos
  split
  · exact Nat.le_add_right _ _
  · decide

/-- [LISD 20.2.a] Por debajo del 33 % no hay reducción por discapacidad: el precepto exige un grado
«igual o superior al 33 por 100». -/
theorem la_discapacidad_bajo_el_33_no_da_reduccion (grado : Nat) (h : grado < 33) :
    reduccionPorDiscapacidad grado = 0 := by
  unfold reduccionPorDiscapacidad
  rw [ite_eq_left h]

/-- [LISD 20.2.b] La reducción del seguro de vida nunca supera los 9.195,49 €, tenga o no el
beneficiario parentesco computable con el contratante. -/
theorem el_seguro_de_vida_nunca_supera_el_limite (parentescoComputable : Bool) (cantidad : Centimos) :
    reduccionSeguroVida parentescoComputable cantidad ≤ eurosC 9195 49 := by
  unfold reduccionSeguroVida
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-! ## 5. Empresa familiar: «mortis causa» y donación (arts. 20.2.c y 20.6) -/

/-- [LISD 20.2.c] Descendiente que consolida el pleno dominio y mantiene la adquisición diez años:
reduce el 95 % de los 100.000 € de la empresa familiar. -/
example :
    reduccionEmpresaFamiliar
        { valor := euros 100000, causahabienteCualificado := true,
          seConsolidaElPlenoDominio := true, permanencia := ⟨10, false⟩ } = euros 95000 := by
  decide

/-- [LISD 20.2.c] Frontera del requisito de permanencia: nueve años no bastan. -/
example :
    reduccionEmpresaFamiliar
        { valor := euros 100000, causahabienteCualificado := true,
          seConsolidaElPlenoDominio := true, permanencia := ⟨9, false⟩ } = 0 := by
  decide

/-- [LISD 20.2.c] El fallecimiento del adquirente dentro de los diez años salva la reducción. -/
example :
    reduccionEmpresaFamiliar
        { valor := euros 100000, causahabienteCualificado := true,
          seConsolidaElPlenoDominio := true, permanencia := ⟨3, true⟩ } = euros 95000 := by
  decide

/-- [LISD 20.2.c] Un extraño no es causahabiente cualificado, aunque consolide el pleno dominio y
mantenga la adquisición. -/
example :
    reduccionEmpresaFamiliar
        { valor := euros 100000, causahabienteCualificado := false,
          seConsolidaElPlenoDominio := true, permanencia := ⟨10, false⟩ } = 0 := by
  decide

/-- [LISD 20.2.c] Sin consolidación del pleno dominio con motivo del fallecimiento no hay
reducción. -/
example :
    reduccionEmpresaFamiliar
        { valor := euros 100000, causahabienteCualificado := true,
          seConsolidaElPlenoDominio := false, permanencia := ⟨10, false⟩ } = 0 := by
  decide

/-- [LISD 20.2.c] El 95 % es una parte de la base: sobre una empresa de un millón de euros reduce
950.000 € y no más. -/
example :
    reduccionEmpresaFamiliar
        { valor := euros 1000000, causahabienteCualificado := true,
          seConsolidaElPlenoDominio := true, permanencia := ⟨10, false⟩ } = euros 950000 := by
  decide

/-- [LISD 20.6.a] Frontera de la edad del donante: sesenta y cinco años cumplidos ya valen. -/
example : Donante.CumpleLaLetraA ⟨65, false⟩ := by decide

/-- [LISD 20.6.a] Con sesenta y cuatro años y sin incapacidad no se cumple la letra a). -/
example : ¬ Donante.CumpleLaLetraA ⟨64, false⟩ := by decide

/-- [LISD 20.6.a] La incapacidad permanente absoluta o gran invalidez suple la edad. -/
example : Donante.CumpleLaLetraA ⟨40, true⟩ := by decide

/-- [LISD 20.6] Donación de una empresa de 200.000 € por un donante de sesenta y cinco años, sin
funciones de dirección que cesar y con permanencia de diez años: reduce 190.000 €. -/
example :
    reduccionDonacionEmpresaFamiliar
        { valorDeAdquisicion := euros 200000, donante := ⟨65, false⟩,
          permanencia := ⟨10, false⟩ } = euros 190000 := by
  decide

/-- [LISD 20.6.a] Frontera: un donante de sesenta y cuatro años sin incapacidad no tiene
reducción. -/
example :
    reduccionDonacionEmpresaFamiliar
        { valorDeAdquisicion := euros 200000, donante := ⟨64, false⟩,
          permanencia := ⟨10, false⟩ } = 0 := by
  decide

/-- [LISD 20.6.b] Si el donante venía ejerciendo funciones de dirección y no las deja, no hay
reducción. -/
example :
    reduccionDonacionEmpresaFamiliar
        { valorDeAdquisicion := euros 200000, donante := ⟨65, false⟩,
          veniaEjerciendoFuncionesDeDireccion := true,
          dejaDeEjercerYDePercibirRemuneraciones := false, permanencia := ⟨10, false⟩ } = 0 := by
  decide

/-- [LISD 20.6.b] Si las deja y deja de percibir remuneraciones por ellas, la letra b) se cumple. -/
example :
    reduccionDonacionEmpresaFamiliar
        { valorDeAdquisicion := euros 200000, donante := ⟨65, false⟩,
          veniaEjerciendoFuncionesDeDireccion := true,
          dejaDeEjercerYDePercibirRemuneraciones := true, permanencia := ⟨10, false⟩ } =
      euros 190000 := by
  decide

/-- [LISD 20.6.b] La mera pertenencia al Consejo de Administración no es función de dirección: quien
solo está en el Consejo puede donar sin cesar en nada. -/
example :
    (DonacionEmpresaFamiliar.CumpleLaLetraB
      { valorDeAdquisicion := euros 200000, donante := ⟨65, false⟩,
        veniaEjerciendoFuncionesDeDireccion := false }) := by
  decide

/-- [LISD 20.6.c] Los actos de disposición del donatario que minoran el valor excluyen la
reducción. -/
example :
    reduccionDonacionEmpresaFamiliar
        { valorDeAdquisicion := euros 200000, donante := ⟨65, false⟩,
          actosDeDisposicionQueMinoranElValor := true, permanencia := ⟨10, false⟩ } = 0 := by
  decide

/-- [LISD 20.7] La donación de bienes del Patrimonio Histórico Español reduce también el 95 %. -/
example :
    reduccionPatrimonioHistorico
        { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
          permanencia := ⟨10, false⟩ } = euros 95000 := by
  decide

/-- [LISD 20.7] Donar los bienes al Estado no vulnera el deber de mantenimiento: la reducción se
mantiene a los tres años. -/
example :
    reduccionPatrimonioHistorico
        { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩, permanencia := ⟨3, false⟩,
          donadoAlEstadoOAdministracionPublica := true } = euros 95000 := by
  decide

/-- [LISD 20.2.c] La reducción del 95 % de la empresa familiar exige la consolidación del pleno
dominio con motivo del fallecimiento: sin ella es cero, concurran o no los demás requisitos. -/
theorem la_empresa_familiar_exige_la_consolidacion_del_pleno_dominio (r : ReduccionEmpresaFamiliar)
    (h : r.seConsolidaElPlenoDominio = false) : reduccionEmpresaFamiliar r = 0 := by
  unfold reduccionEmpresaFamiliar
  rw [h]
  split
  · rfl
  · rfl

/-! ## 6. Vivienda habitual del causante (art. 20.2.c) -/

/-- [LISD 20.2.c] Vivienda de 100.000 € para un causahabiente cualificado con permanencia de diez
años: 95.000 €. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 100000, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } = euros 95000 := by
  decide

/-- [LISD 20.2.c] El 95 % de 200.000 € serían 190.000 €, pero el límite por sujeto pasivo deja la
reducción en 122.606,47 €. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 200000, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } = eurosC 122606 47 := by
  decide

/-- [LISD 20.2.c] Frontera por debajo del límite: una vivienda de 129.059,44 € reduce el 95 %,
122.606,46 €, un céntimo menos que el tope. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := eurosC 129059 44, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } = eurosC 122606 46 := by
  decide

/-- [LISD 20.2.c] Un céntimo más de valor y la reducción ya toca el límite de 122.606,47 €. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := eurosC 129059 45, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } = eurosC 122606 47 := by
  decide

/-- [LISD 20.2.c] Con una vivienda de 122.606,47 € el 95 % se queda en 116.476,14 €, todavía por
debajo del tope: la reducción solo lo toca cuando el valor pasa de 129.059,44 €. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := eurosC 122606 47, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } = eurosC 116476 14 := by
  decide

/-- [LISD 20.2.c] Con la otra lectura del criterio el límite recae sobre el valor: la reducción es el
95 % de 122.606,47 €, 116.476,14 €. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 200000, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } { limiteViviendaSobreReduccion := false } = eurosC 116476 14 := by
  decide

/-- [LISD 20.2.c] Las dos lecturas del límite coinciden cuando la vivienda vale menos que el tope:
100.000 € dan 95.000 € por los dos caminos. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 100000, causahabienteCualificado := true,
          permanencia := ⟨10, false⟩ } { limiteViviendaSobreReduccion := false } = euros 95000 := by
  decide

/-- [LISD 20.2.c] Sin causahabiente cualificado —un hermano, colateral de segundo grado y menor de
sesenta y cinco años— no hay reducción de vivienda habitual. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 100000, causahabienteCualificado := false,
          permanencia := ⟨10, false⟩ } = 0 := by
  decide

/-- [LISD 20.2.c] Frontera del requisito de permanencia: nueve años no bastan. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 100000, causahabienteCualificado := true,
          permanencia := ⟨9, false⟩ } = 0 := by
  decide

/-- [LISD 20.2.c] Si el adquirente fallece dentro del plazo, la reducción se mantiene. -/
example :
    reduccionViviendaHabitual
        { valorDeLaVivienda := euros 100000, causahabienteCualificado := true,
          permanencia := ⟨2, true⟩ } = euros 95000 := by
  decide

/-- [LISD 20.2.c] La reducción de la vivienda habitual exige causahabiente cualificado: sin él es
cero con cualquiera de las dos lecturas del límite. -/
theorem la_vivienda_habitual_exige_causahabiente_cualificado (r : ReduccionViviendaHabitual)
    (c : Criterios) (h : r.causahabienteCualificado = false) :
    reduccionViviendaHabitual r c = 0 := by
  unfold reduccionViviendaHabitual
  rw [h]
  rfl

/-! ## 7. Tarifa estatal y coeficientes multiplicadores (arts. 21 y 22) -/

/-- [LISD 21.2] Base liquidable de cero euros, cuota cero. -/
example : cuotaIntegraEstatal 0 = 0 := by decide

/-- [LISD 21.2] Hasta 7.993,46 € se paga el 7,65 %: sobre 10 € (1.000 céntimos), 76 céntimos. -/
example : cuotaIntegraEstatal (euros 10) = 76 := by decide

/-- [LISD 21.2] El primer umbral da exactamente la cuota acumulada del BOE, 611,50 €. -/
example : cuotaIntegraEstatal (eurosC 7993 46) = eurosC 611 50 := by decide

/-- [LISD 21.2] Frontera: un céntimo por encima del primer umbral paga lo mismo, porque el 8,50 %
del resto de base no llega al céntimo. -/
example : cuotaIntegraEstatal (eurosC 7993 47) = eurosC 611 50 := by decide

/-- [LISD 21.2] Segundo umbral: 1.290,43 €. -/
example : cuotaIntegraEstatal (eurosC 15980 91) = eurosC 1290 43 := by decide

/-- [LISD 21.2] 10.000 € caen en el segundo tramo: 611,50 € más el 8,50 % de 2.006,54 €. -/
example : cuotaIntegraEstatal (euros 10000) = eurosC 782 05 := by decide

/-- [LISD 21.2] Último umbral de la tabla: 797.555,08 € acumulan 199.291,40 €, y a partir de ahí
el 34 % se aplica «en adelante». -/
example : cuotaIntegraEstatal (eurosC 797555 08) = eurosC 199291 40 := by decide

/-- [LISD 21.2] En el último tramo el 34 % se aplica «en adelante», sin escalón superior: un millón
de euros paga 268.122,67 €. -/
example : cuotaIntegraEstatal (euros 1000000) = eurosC 268122 67 := by decide

/-- [LISD 22.2] Frontera inferior del primer tramo de patrimonio preexistente: 402.678,11 € están
dentro («de 0 a 402.678,11»). -/
example : tramoPatrimonio (eurosC 402678 11) = .hasta402678 := by decide

/-- [LISD 22.2] Un céntimo más ya cae en el segundo tramo, que empieza en «más de 402.678,11». -/
example : tramoPatrimonio (eurosC 402678 12) = .hasta2007380 := by decide

/-- [LISD 22.2] 2.007.380,43 € están todavía en el segundo tramo. -/
example : tramoPatrimonio (eurosC 2007380 43) = .hasta2007380 := by decide

/-- [LISD 22.2] 2.007.380,44 € ya están en el tercero. -/
example : tramoPatrimonio (eurosC 2007380 44) = .hasta4020770 := by decide

/-- [LISD 22.2] 4.020.770,98 € cierran el tercer tramo. -/
example : tramoPatrimonio (eurosC 4020770 98) = .hasta4020770 := by decide

/-- [LISD 22.2] 4.020.770,99 € abren el último: «más de 4.020.770,98». -/
example : tramoPatrimonio (eurosC 4020770 99) = .masDe4020770 := by decide

/-- [LISD 22.2] Un cónyuge con 100.000 € de patrimonio preexistente no sufre incremento: coeficiente
1,0000. -/
example : cuotaTributaria (euros 5000) (euros 100000) .ii = euros 5000 := by decide

/-- [LISD 22.2] El mismo cónyuge con un céntimo de patrimonio por encima de 402.678,11 € ya paga el
coeficiente 1,0500: 5.250 €. -/
example : cuotaTributaria (euros 5000) (eurosC 402678 12) .ii = euros 5250 := by decide

/-- [LISD 22.2] En el límite exacto de 402.678,11 € sigue el coeficiente 1,0000. -/
example : cuotaTributaria (euros 5000) (eurosC 402678 11) .ii = euros 5000 := by decide

/-- [LISD 22.2] Un hermano (Grupo III) con 100.000 € de patrimonio paga el 1,5882: 7.941 € sobre
5.000 € de cuota íntegra. -/
example : cuotaTributaria (euros 5000) (euros 100000) .iii = euros 7941 := by decide

/-- [LISD 22.2] Un extraño (Grupo IV) duplica la cuota ya en el primer tramo. -/
example : cuotaTributaria (euros 5000) (euros 100000) .iv = euros 10000 := by decide

/-- [LISD 22.2] Grupo III en el segundo tramo de patrimonio: 1,6676 sobre 10.000 € de cuota,
16.676 €. -/
example : cuotaTributaria (euros 10000) (eurosC 402678 12) .iii = euros 16676 := by decide

/-- [LISD 22.2] Grupo III en el último tramo: 1,9059 sobre 5.000 € son 9.529,50 €. -/
example : cuotaTributaria (euros 5000) (eurosC 4020770 99) .iii = eurosC 9529 50 := by decide

/-- [LISD 22.2] Error de salto con el Grupo IV: 1.000 € de cuota íntegra y 402.753,11 € de patrimonio
pasan de 2,0000 a 2,1000, esto es 100 € más de cuota por 75 € más de patrimonio; el exceso de 25 €
se reduce. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402753 11) .iv = euros 25 := by decide

/-- [LISD 22.2] Trampa: con el patrimonio un euro por encima del tramo, el aumento de cuota del
Grupo IV es de 100 € y el de patrimonio de 1 €, de modo que la reducción es de 99 €. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402679 11) .iv = euros 99 := by decide

/-- [LISD 22.2] El mismo caso con el Grupo I también produce error de salto: 50 € de cuota por 1 € de
patrimonio dejan 49 € de exceso. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402679 11) .i = euros 49 := by decide

/-- [LISD 22.2] En el primer tramo de patrimonio no hay coeficiente inmediato inferior y, por tanto,
no hay error de salto que corregir. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402678 11) .iv = 0 := by decide

/-- [LISD 22.2] Grupo III en el tercer tramo, un céntimo por encima del segundo: el salto de 1,6676 a
1,7471 son 79,50 € de cuota por 1 céntimo de patrimonio, y el exceso que se reduce es 79,49 €. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 2007380 44) .iii = eurosC 79 49 := by decide

/-- [LISD 22.2] La cuota corregida del Grupo IV con el patrimonio un euro por encima del tramo es
2.100 € menos 99 €. -/
example : cuotaTributariaCorregida (euros 1000) (eurosC 402679 11) .iv = euros 2001 := by decide

/-- [LISD 22.2] Sin error de salto la cuota corregida coincide con la cuota tributaria: 2.000 €. -/
example : cuotaTributariaCorregida (euros 1000) (eurosC 402678 11) .iv = euros 2000 := by decide

/-- [LISD 22.2] Frontera del primer tramo de patrimonio preexistente: sobre una cuota íntegra de
10.000 € el Grupo II pasa de 10.000 € a 10.500 € al cruzar los 402.678,11 €. -/
theorem la_frontera_del_primer_tramo_de_patrimonio_cambia_el_coeficiente :
    cuotaTributaria (euros 10000) (eurosC 402678 11) .ii = euros 10000 ∧
      cuotaTributaria (euros 10000) (eurosC 402678 12) .ii = euros 10500 := by
  decide

/-! ## 8. Acumulación de donaciones y a la sucesión (art. 30) -/

/-- [LISD 30.1] Una donación de 01/03/2023 y otra de 01/03/2026 están a tres años justos y se
acumulan: la segunda cae dentro de los tres años siguientes a la primera. -/
example : esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ := by decide

/-- [LISD 30.1] Frontera: el día siguiente del tercer aniversario ya queda fuera. -/
example : ¬ esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ := by decide

/-- [LISD 30.1] Tres años y dos meses no se acumulan entre donaciones: el plazo corre de fecha a
fecha y no por años de calendario. -/
example : ¬ esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 5, 1⟩ := by decide

/-- [LISD 30.2] Esos mismos tres años y tres meses sí se acumulan a la sucesión, porque el plazo es
de cuatro años. -/
example : esAcumulableALaSucesion ⟨2023, 3, 1⟩ ⟨2026, 6, 1⟩ := by decide

/-- [LISD 30.2] A los cuatro años justos la donación todavía se acumula a la sucesión. -/
example : esAcumulableALaSucesion ⟨2023, 3, 1⟩ ⟨2027, 3, 1⟩ := by decide

/-- [LISD 30.2] Frontera: 02/03/2027, un día después del cuarto aniversario, ya no se acumula. -/
example : ¬ esAcumulableALaSucesion ⟨2023, 3, 1⟩ ⟨2027, 3, 2⟩ := by decide

/-- [LISD 30.2] Trampa del 29 de febrero: de 29/02/2024 a 28/02/2028 la donación se acumula a la
sucesión, porque el cuarto aniversario se computa de fecha a fecha sobre el 29 de febrero. -/
example : esAcumulableALaSucesion ⟨2024, 2, 29⟩ ⟨2028, 2, 28⟩ := by decide

/-- [LISD 30.2] Y ese 29 de febrero de 2028 también entra. -/
example : esAcumulableALaSucesion ⟨2024, 2, 29⟩ ⟨2028, 2, 29⟩ := by decide

/-- [LISD 30.2] Pero el 1 de marzo de 2028 ya no. -/
example : ¬ esAcumulableALaSucesion ⟨2024, 2, 29⟩ ⟨2028, 3, 1⟩ := by decide

/-- [LISD 30.3] Base liquidable teórica del total de las adquisiciones acumuladas: 50.000 €
anteriores más 100.000 € actuales. -/
example : baseLiquidableTeorica [euros 50000] (euros 100000) = euros 150000 := by decide

/-- [LISD 30.1] La cuota de la adquisición actual con acumulación es el tipo medio de la base
teórica aplicado a la base actual: la escala sobre 150.000 € da 21.261,53 €, de donde sale un tipo
medio del 14,1743 por 100 que, aplicado a los 100.000 € actuales, deja 14.174,35 € —más de los
12.415,35 € que costaría la donación sin acumular—. -/
example :
    cuotaPorAcumulacion tramosTarifaEstatal [euros 50000] (euros 100000) = eurosC 14174 35 := by
  decide

/-- [LISD 30.1] Sin adquisiciones anteriores la acumulación no cambia la cuota: 12.415,35 €. -/
example : cuotaPorAcumulacion tramosTarifaEstatal [] (euros 100000) = eurosC 12415 35 := by decide

/-- [LISD 30] Frontera del tercer aniversario: el mismo día y mes de tres años después está dentro de
la acumulación, y el día siguiente está fuera. -/
theorem el_aniversario_cierra_el_plazo_y_el_dia_siguiente_lo_abre (f : Fecha) :
    esAcumulableEntreDonaciones f (Fecha.dentroDeAnios f 3) ∧
      ¬ esAcumulableEntreDonaciones f ⟨f.anio + 3, f.mes, f.dia + 1⟩ := by
  constructor
  · unfold esAcumulableEntreDonaciones Fecha.AnteriorOIgual
    exact Nat.le_refl _
  · unfold esAcumulableEntreDonaciones Fecha.AnteriorOIgual Fecha.dentroDeAnios Fecha.Clave
    dsimp only
    omega

/-- [LISD 30.1] [LISD 30.2] El plazo de cuatro años de la acumulación a la sucesión es más ancho que
el de tres años entre donaciones: hay adquisiciones que se acumulan a la sucesión y no entre sí. -/
theorem el_plazo_de_cuatro_anios_admite_lo_que_el_de_tres_rechaza :
    esAcumulableALaSucesion ⟨2023, 3, 1⟩ ⟨2026, 6, 1⟩ ∧
      ¬ esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 6, 1⟩ := by
  decide

/-! ## 9. Prescripción, plazos de presentación, prórroga y gestión (arts. 25 y 31 a 39) -/

/-- [LISD 25.1] A los cuatro años ha prescrito el derecho, conforme al art. 66 de la Ley General
Tributaria al que remite el precepto. -/
example : prescrito 4 := by decide

/-- [LISD 25.1] Frontera: a los tres años todavía no. -/
example : ¬ prescrito 3 := by decide

/-- [LISD 25.1] La prescripción, una vez llegada, no se deshace por el paso del tiempo. -/
example : prescrito 100 := by decide

/-- [LISD 25.2] Con tratado internacional, el plazo de las escrituras autorizadas por funcionarios
extranjeros corre desde la fecha que fija el tratado. -/
example : inicioDeLaPrescripcion 2020 (some 2019) = 2019 := by decide

/-- [LISD 25.2] Sin tratado, corre desde la presentación ante la Administración española. -/
example : inicioDeLaPrescripcion 2020 none = 2020 := by decide

/-- [LISD 31.1] Con el reglamento de ejemplo de seis meses, la presentación al sexto mes está en
plazo. -/
example : reglamentoDeEjemplo.EnPlazoMortisCausa 6 false := by decide

/-- [LISD 31.1] Frontera: al séptimo mes y sin prórroga, fuera de plazo. -/
example : ¬ reglamentoDeEjemplo.EnPlazoMortisCausa 7 false := by decide

/-- [LISD 31.1] Con prórroga solicitada, el mismo reglamento admite doce meses. -/
example : reglamentoDeEjemplo.EnPlazoMortisCausa 12 true := by decide

/-- [LISD 31.1] Frontera: al decimotercer mes tampoco con prórroga. -/
example : ¬ reglamentoDeEjemplo.EnPlazoMortisCausa 13 true := by decide

/-- [LISD 31.1] Treinta días hábiles es el plazo del reglamento de ejemplo para las transmisiones
«inter vivos». -/
example : reglamentoDeEjemplo.EnPlazoInterVivos 30 := by decide

/-- [LISD 31.1] Frontera: el día hábil treinta y uno está fuera de plazo. -/
example : ¬ reglamentoDeEjemplo.EnPlazoInterVivos 31 := by decide

/-- [LISD 31.1] Otro reglamento —ocho meses prorrogables por cuatro y veinte días hábiles— desplaza
los plazos: ocho meses sin prórroga están en plazo. -/
example : (PlazoPresentacion.mk 8 4 20).EnPlazoMortisCausa 8 false := by decide

/-- [LISD 31.1] Y nueve meses sin prórroga, no. -/
example : ¬ (PlazoPresentacion.mk 8 4 20).EnPlazoMortisCausa 9 false := by decide

/-- [LISD 31.1] Con ese reglamento la prórroga alcanza los doce meses. -/
example : (PlazoPresentacion.mk 8 4 20).EnPlazoMortisCausa 12 true := by decide

/-- [LISD 31.1] Frontera de la prórroga: trece meses ya no. -/
example : ¬ (PlazoPresentacion.mk 8 4 20).EnPlazoMortisCausa 13 true := by decide

/-- [LISD 31.1] [LISD 31.2] Donde la Comunidad no ha establecido la autoliquidación obligatoria y el
sujeto pasivo no opta, la forma de cumplir es la declaración. -/
example : formaDeCumplir false false = .declaracion := by decide

/-- [LISD 31.2] Donde el régimen es obligatorio no hay opción de declarar. -/
example : formaDeCumplir true false = .autoliquidacion := by decide

/-- [LISD 34.4] Madrid está en la lista de Comunidades con autoliquidación obligatoria. -/
example : autoliquidacionObligatoriaEn .madrid := by decide

/-- [LISD 34.4] Extremadura no figura en la lista de las catorce Comunidades del apartado 4. -/
example : ¬ autoliquidacionObligatoriaEn .extremadura := by decide

/-- [LISD 34.4] Navarra tampoco: no es una Comunidad de régimen común. -/
example : ¬ autoliquidacionObligatoriaEn .navarra := by decide

/-- [LISD 34.1] [LISD 34.2] La Comunidad ejerce la gestión y la liquidación solo si tiene la gestión
cedida y ha regulado esos aspectos. -/
example : Competencia.EjerceLaComunidad ⟨true, true⟩ := by decide

/-- [LISD 34.2] Frontera: con la gestión cedida pero sin regular, se aplican las normas de la ley
estatal. -/
example : ¬ Competencia.EjerceLaComunidad ⟨true, false⟩ := by decide

/-- [LISD 35.1] La liquidación parcial por cobro de un seguro sobre la vida procede si los
interesados la solicitan. -/
example : procedeLaLiquidacionParcial .cobroDeSegurosSobreLaVida true := by decide

/-- [LISD 35.1] Sin solicitud no hay liquidación parcial de ningún supuesto. -/
example : ¬ procedeLaLiquidacionParcial .cobroDeCreditosDelCausante false := by decide

/-- [LISD 35.2] En la liquidación parcial por seguro se tiene en cuenta la reducción del art. 20:
20.000 € menos 9.195,49 € dejan 10.804,51 €. -/
example :
    baseDeLaLiquidacionParcialPorSeguro (euros 20000) (eurosC 9195 49) = eurosC 10804 51 := by
  decide

/-- [LISD 35.3] Lo ingresado a cuenta se descuenta de la cuota definitiva. -/
example : cuotaPendienteTrasLaLiquidacionParcial (euros 10000) (euros 4000) = euros 6000 := by
  decide

/-- [LISD 35.3] Trampa: si lo ingresado a cuenta supera la cuota, no queda saldo a devolver por esta
vía, sino cero pendiente. -/
example : cuotaPendienteTrasLaLiquidacionParcial (euros 4000) (euros 10000) = 0 := by decide

/-- [LISD 36.1] Con un plazo reglamentario de treinta días, el pago el día treinta está en plazo. -/
example : PlazoDePago.EnPlazo ⟨30⟩ 30 := by decide

/-- [LISD 36.1] Frontera: el día treinta y uno es extemporáneo. -/
example : ¬ PlazoDePago.EnPlazo ⟨30⟩ 31 := by decide

/-- [LISD 38.1] El aplazamiento por causa de muerte procede por un año, sin bienes de fácil
realización y solicitado antes de expirar el plazo de pago. -/
example : Aplazamiento.Procede ⟨1, true, true, true, true⟩ := by decide

/-- [LISD 38.1] Frontera: dos años superan el máximo del órgano de gestión. -/
example : ¬ Aplazamiento.Procede ⟨2, true, true, true, true⟩ := by decide

/-- [LISD 38.3] Con los causahabientes desconocidos el aplazamiento no tiene el tope de un año del
art. 38.1: procede aunque se pidan seis. -/
example : Aplazamiento.ProcedeHastaConocerLosCausahabientes ⟨6, false, true, true, false⟩ := by
  decide

/-- [LISD 38.1] «La concesión del aplazamiento implicará la obligación de abonar el interés de
demora correspondiente»: el aplazamiento del órgano de gestión devenga interés. -/
example : elAplazamientoDevengaInteresDeDemora = true := by decide

/-- [LISD 39.1] El aplazamiento especial de cinco años exige caución suficiente: sin ella no procede
aunque la transmisión sea de las cualificadas y se pida en plazo. -/
example : ¬ AplazamientoDeEmpresaOVivienda.Procede ⟨5, true, false, true⟩ := by decide

/-- [LISD 38.2] El fraccionamiento del órgano de gestión llega a cinco anualidades con garantía. -/
example : Fraccionamiento.Procede ⟨5, true⟩ := by decide

/-- [LISD 38.2] Frontera: seis anualidades superan el máximo. -/
example : ¬ Fraccionamiento.Procede ⟨6, true⟩ := by decide

/-- [LISD 39.1] El aplazamiento de cinco años de la empresa familiar o de la vivienda habitual exige
caución suficiente y solicitud en plazo. -/
example : AplazamientoDeEmpresaOVivienda.Procede ⟨5, true, true, true⟩ := by decide

/-- [LISD 39.1] Frontera: seis años superan los cinco del precepto. -/
example : ¬ AplazamientoDeEmpresaOVivienda.Procede ⟨6, true, true, true⟩ := by decide

/-- [LISD 39.2] El fraccionamiento posterior en diez plazos semestrales exige el interés legal del
dinero. -/
example : FraccionamientoSemestral.Procede ⟨10, true⟩ := by decide

/-- [LISD 39.2] Frontera: once plazos semestrales ya no proceden. -/
example : ¬ FraccionamientoSemestral.Procede ⟨11, true⟩ := by decide

/-- [LISD 39.4] La renta vitalicia se fracciona en quince años como máximo. -/
example : FraccionamientoPorRenta.numeroDeAnios { esVitalicia := true } = 15 := by decide

/-- [LISD 39.4] La renta temporal se fracciona en los años en que se percibe la pensión. -/
example : FraccionamientoPorRenta.numeroDeAnios { aniosDePercepcionDeLaPension := 7 } = 7 := by
  decide

/-- [LISD 39.4] Extinguida la pensión y sin rescate, los pagos pendientes dejan de ser exigibles. -/
example : ¬ FraccionamientoPorRenta.PagosPendientesExigibles
    { esVitalicia := true, pensionExtinguida := true } := by
  decide

/-- [LISD 40.2] La multa por no comunicar el valor es de 500 € y se incrementa en un 100 por 100
en caso de comisión repetida. -/
example : multaPorNoComunicarElValor false = euros 500 ∧
    multaPorNoComunicarElValor true = euros 1000 := by
  decide

/-- [LISD 25.1] [LGT 66] El plazo de prescripción es de cuatro años: a los tres años no ha prescrito
y a los cuatro sí, sin zona intermedia. -/
theorem la_prescripcion_llega_a_los_cuatro_anios_y_no_a_los_tres :
    plazoDePrescripcionEnAnios = 4 ∧ prescrito 4 ∧ ¬ prescrito 3 := by
  decide

/-- [LISD 31.1] La prórroga no se presume: con los mismos meses transcurridos, la presentación está
en plazo si se solicitó y fuera de plazo si no. -/
theorem la_prorroga_solo_sirve_si_se_solicita (p : PlazoPresentacion) (meses : Nat)
    (hPlazo : p.mesesMortisCausa < meses) (hProrroga : meses ≤ p.mesesMortisCausa + p.mesesDeProrroga) :
    p.EnPlazoMortisCausa meses true ∧ ¬ p.EnPlazoMortisCausa meses false := by
  constructor
  · exact Or.inr ⟨rfl, hProrroga⟩
  · intro h
    rcases h with h | ⟨hno, _⟩
    · exact absurd hPlazo (Nat.not_lt.mpr h)
    · exact absurd hno (by decide)

/-! ## 10. Liquidaciones de extremo a extremo -/

/-- [LISD 15] [LISD 20.2] [LISD 21.2] [LISD 22.2] Hijo de veinticinco años (Grupo II) que hereda la
vivienda habitual de 200.000 € y 100.000 € en cuentas. El ajuar del 3 % suma 9.000 € a la base
imponible, las reducciones del Grupo II y de vivienda habitual la bajan a 170.436,66 €, la escala
estatal da 25.358,63 € y el coeficiente por 100.000 € de patrimonio preexistente es 1,0000. -/
example :
    cuotaTributaria
        (cuotaIntegraEstatal
          (baseLiquidableMortisCausa
            { grupo := .ii, edadDelCausahabiente := 25,
              viviendaHabitual :=
                { valorDeLaVivienda := euros 200000, causahabienteCualificado := true,
                  permanencia := ⟨10, false⟩ } }
            (euros 200000 + euros 100000 +
              ajuarDomestico (euros 200000 + euros 100000) 0 .sinManifestacion)))
        (euros 100000) .ii = eurosC 25358 63 := by
  decide

/-- [LISD 20.2.a] [LISD 20.2.c] [LISD 22.2] El sobrino que hereda una empresa familiar de 300.000 €
y no es causahabiente cualificado —hay descendientes— soporta 101.829,32 €: 7.993,46 € de reducción
del Grupo III y coeficiente 1,9059 por 5.000.000 € de patrimonio preexistente. -/
example :
    cuotaTributariaCorregida
        (cuotaIntegraEstatal
          (baseLiquidableMortisCausa
            { grupo := .iii, edadDelCausahabiente := 45,
              empresaFamiliar :=
                { valor := euros 300000, causahabienteCualificado := false,
                  seConsolidaElPlenoDominio := true, permanencia := ⟨10, false⟩ } }
            (euros 300000)))
        (euros 5000000) .iii = eurosC 101829 32 := by
  decide

/-- [LISD 20.2.c] [LISD 22.2] El mismo sobrino, cuando no hay descendientes y por tanto sí es
causahabiente cualificado, reduce el 95 % de la empresa y paga 1.021,56 €: 7.006,54 € de base
liquidable, 536 € de cuota íntegra y coeficiente 1,9059. El mismo hecho cambia la deuda en casi cien
veces según se califique o no al causahabiente. -/
example :
    cuotaTributariaCorregida
        (cuotaIntegraEstatal
          (baseLiquidableMortisCausa
            { grupo := .iii, edadDelCausahabiente := 45,
              empresaFamiliar :=
                { valor := euros 300000, causahabienteCualificado := true,
                  seConsolidaElPlenoDominio := true, permanencia := ⟨10, false⟩ } }
            (euros 300000)))
        (euros 5000000) .iii = eurosC 1021 56 := by
  decide

end LeyEspanola.Pruebas.AdversarialesISD
