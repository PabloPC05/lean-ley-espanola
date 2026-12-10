import LeyEspanola.OtrosTributos.CatastroYTasas

/-!
# Pruebas adversariales del Catastro Inmobiliario y de las tasas y precios públicos

Casos límite y propiedades de seguridad sobre `LeyEspanola/OtrosTributos/CatastroYTasas.lean`, el
módulo que formaliza el texto refundido de la Ley del Catastro Inmobiliario (Real Decreto Legislativo
1/2004, `BOE-A-2004-4163`) y la Ley 8/1989, de Tasas y Precios Públicos (`BOE-A-1989-8508`). En las
citas, [TRLCI …] para la ley del catastro y [LTPP …] para la de tasas y precios públicos.

Los casos se escriben contra el texto del BOE y no copiando los `example` del módulo probado: se busca
la frontera exacta —el inmueble que paga 60 euros y el que no llega a ser objeto del procedimiento, el
año de efectividad del procedimiento simplificado que se ancla al instrumento urbanístico y el que se
ancla al acuerdo de inicio, el metro cuadrado que deja la rectificación en el diez por ciento exacto y
el que lo supera, la finca con usufructuario y nudo propietario, el concepto de tasa que suma más que
su coste— y la propiedad que debe valer para todo dato.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los porcentajes en puntos básicos
(`1 % = 100`), como en `LeyEspanola/OtrosTributos/Tipos.lean`.

Criterio de las fronteras. La cuantía de la tasa de regularización no tiene tramos: el texto dice «60
euros por inmueble objeto del procedimiento» ([TRLCI DA3.8.d)]), de modo que el importe es múltiplo
exacto de 6.000 céntimos y no hay banda que se agote. El umbral del diez por ciento del artículo 18.4
deja fuera su valor exacto —«rectificaciones que superen el diez por ciento»—, de modo que una finca
de 100 m² que pasa a 110 m² no obliga a notificar y una que pasa a 111 m² sí, tanto al alza como a la
baja. La efectividad del procedimiento simplificado es siempre el 1 de enero ([TRLCI 30.3]), sea el
del año siguiente al del instrumento o, en el supuesto de la letra d) del apartado 2, el del año en que
se inicia el procedimiento, que no suma un año más.

Los nombres se citan sin cualificar porque este fichero importa un solo módulo sustantivo.

Cobertura: comprobaciones `example … := by decide` y teoremas de regresión en seis bloques:

1. **Tasa de regularización catastral** ([TRLCI DA3.1] a [TRLCI DA3.8]): la cuantía de 60 euros por
   inmueble y su aritmética (0, 1, 2, 3, 100 y 1.000 inmuebles, la suma por inmuebles), el sujeto
   pasivo del artículo DA3.8.b) —persona física o jurídica o ente del artículo 35.4 de la Ley 58/2003
   que sea sujeto pasivo del Impuesto sobre Bienes Inmuebles **en el ejercicio en que se inicia el
   procedimiento**, y no en el de la liquidación—, el hecho imponible, el devengo con el inicio, la
   gestión de la Dirección General del Catastro y la exclusión del bien inmueble de características
   especiales.
2. **Efectividad y caducidad del procedimiento simplificado** ([TRLCI 30.2.d)], [TRLCI 30.3]): el año
   siguiente al instrumento de ordenación o gestión urbanística frente al año de inicio del
   procedimiento, la independencia del momento de la notificación, la efectividad que nunca cae en el
   año del instrumento fuera del supuesto de la letra d) y la caducidad que alcanza a la actuación
   sobre el inmueble no notificado sin arrastrar el procedimiento.
3. **El umbral del diez por ciento** ([TRLCI 18.4]): los quince días de exposición pública, la
   diferencia de superficie sin signo, las fronteras exactas del umbral (100→110, 100→111, 110→100,
   111→100, 2.000→2.200, 2.000→2.201, 10→11, 10→9, 1→0, 0→1), la misma diferencia de 11 m² sobre
   fincas de 100 y de 200 m², y las dos lecturas del criterio sobre la superficie inscrita o la
   resultante.
4. **Titulares catastrales** ([TRLCI 9]): los cinco derechos en cuatro letras, la letra a) con dos
   derechos, el número de titulares con la lectura literal y con la de la prelación, la obligación de
   designar representante, las cuotas de la comunidad y del cónyuge, la prevalencia del Registro de la
   Propiedad, el orden de designación del representante y la representación indistinta de los cónyuges.
5. **Tasas** ([LTPP 6] a [LTPP 21]): la calificación de tasa o precio público en las salidas posibles,
   la exclusión mutua de las dos figuras, las dos referencias del dominio público, el tope del coste
   en su conjunto y concepto a concepto, el coste real o previsible y su defecto, los conceptos
   computables, las tres formas de la cuota, la reserva de ley y la habilitación reglamentaria, las
   fuentes, los catorce supuestos del hecho imponible, el devengo, los sujetos pasivos, los
   responsables y la nulidad por falta de memoria económico-financiera.
6. **Precios públicos** ([LTPP 24] a [LTPP 27]): los dos parámetros alternativos de la cuantía, la
   excepción del apartado 2 del artículo 25 con sus dos condiciones, la validez del precio que cubre el
   coste y del que solo iguala la utilidad derivada, las dos vías de establecimiento, la memoria del
   artículo 26.2, la exigibilidad desde el inicio de la prestación, los medios de pago, el depósito
   previo, la devolución y el canje y la vía de apremio.

## Observaciones

* El modelo cuenta **entradas de la lista** de derechos y no personas: `titularesCatastrales` devuelve
  la longitud de `derechosOstentados` y la estructura no identifica a quien ostenta cada derecho, de
  modo que una misma persona con usufructo y con derecho de superficie sobre el mismo inmueble aparece
  como dos titulares catastrales y obliga a designar representante. El [TRLCI 9.1] atribuye la
  condición a «quienes ostenten» alguno de los derechos y el [TRLCI 9.5.a)] llama a la representación
  cuando «un mismo inmueble […] sea objeto de varios derechos», sin exigir que los titulares sean
  personas distintas.
  Caso: una sociedad que ostenta el derecho real de superficie y, además, el usufructo sobre el mismo
  inmueble: con el modelo son dos titulares catastrales y hacen falta representante y designación;
  siendo una sola persona, el artículo no tiene a quién representar.
  Fuente: [TRLCI 9.1], [TRLCI 9.5.a)]; el docstring del módulo declara que la lista lleva «uno por
  cada titular que los ostenta».
* La cuantía de la tasa de regularización es plana: no depende del número de ejercicios regularizados,
  ni de la clase catastral, ni de la superficie, ni del valor catastral resultante. El texto solo dice
  «60 euros por inmueble objeto del procedimiento» ([TRLCI DA3.8.d)]), y el modelo lo respeta, pero
  conviene tenerlo a la vista: 1.000 inmuebles en un procedimiento de dos ejercicios cuestan lo mismo
  que 1.000 inmuebles de un solo ejercicio.
  Caso: 3 inmuebles en un procedimiento que abarca 2023 y 2024: 180 euros, no 360, porque la tasa se
  cuenta por inmueble y no por ejercicio.
  Fuente: [TRLCI DA3.8.d)].
* El umbral del diez por ciento se computa sobre la superficie anteriormente inscrita, que es la que se
  rectifica ([TRLCI 18.4]: «rectificaciones que superen el diez por ciento de la superficie de los
  inmuebles»). La elección no es inocua: a la baja, la superficie resultante es menor y el mismo número
  de metros supera su diez por ciento antes.
  Caso: una finca inscrita con 100 m² que se rectifica a 90 m²: la diferencia de 10 m² es exactamente
  el diez por ciento sobre 100 m² y no obliga a notificar, pero es más del diez por ciento sobre los 90
  m² resultantes, de modo que con la otra lectura sí habría notificación individual.
  Fuente: [TRLCI 18.4]; el criterio y su alternativa están en `Criterios.umbralSobreLaSuperficieInscrita`.
* En el supuesto de la letra d) del artículo 30.2 la efectividad no se ancla al instrumento urbanístico
  sino al año en que se inicia el procedimiento, y el texto no añade un año más: «tendrá eficacia el 1
  de enero del año en que se inicie el procedimiento» ([TRLCI 30.3]). El modelo no comprueba que el
  procedimiento se inicie después de aprobarse el instrumento, de modo que admite un dato imposible.
  Caso: instrumento aprobado en 2024 y procedimiento iniciado en 2020: el modelo da efectividad en
  2020, anterior al propio instrumento; en la realidad el procedimiento solo puede iniciarse después.
  Fuente: [TRLCI 30.2.d)], [TRLCI 30.3]; el precepto no ordena esas dos fechas.
* Con el criterio adoptado para el [LTPP 6], la ocupación del dominio público es siempre tasa: la
  condición de que el servicio no sea de solicitud voluntaria o no lo preste el sector privado se
  predica de «los servicios o actividades» y no de la utilización privativa del dominio público, que
  además no tiene sustituto privativo. La consecuencia es que una ocupación que no afecte de modo
  particular al obligado sigue siendo tasa en el modelo, porque el afecto particular se exige en la
  segunda rama del precepto y no en la primera.
  Caso: la instalación de una terraza de veladores en la vía pública con el criterio adoptado es tasa
  aunque el modelo reciba `afectaDeModoParticular := false`; con la lectura alternativa podría no ser
  ni tasa ni precio público.
  Fuente: [LTPP 6], [LTPP 24]; el criterio y su alternativa están en `Criterios.dominioPublicoSiempreTasa`.
* `CubreLaUtilidadDerivada` devuelve `false` cuando no hay utilidad cuantificada, de modo que sin ese
  dato el único parámetro del artículo 25.1 que puede sostener el precio es el coste y la única salida
  por debajo de él es la excepción del artículo 25.2. El texto permite determinar el precio «a un nivel
  que resulte equivalente a la utilidad derivada», pero el modelo no puede comparar contra una utilidad
  que no se le da.
  Caso: un precio público de 70 euros sobre un coste de 100 euros sin utilidad cuantificada es inválido
  en el modelo, aunque el órgano que lo fija podría justificarlo con la utilidad derivada si la
  cuantificara; con `utilidadDerivada := some (euros 70)` el mismo precio sí es válido.
  Fuente: [LTPP 25.1], [LTPP 25.2].
-/

namespace LeyEspanola.Pruebas.AdversarialesCatastroYTasas

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.CatastroYTasas

/-! ## 1. Tasa de regularización catastral ([TRLCI DA3.1] a [TRLCI DA3.8]) -/

/-- [TRLCI DA3.8.d)] La cuantía es de 60 euros, es decir, 6.000 céntimos. -/
example : CuantiaDeLaTasaDeRegularizacion = euros 60 := by decide

/-- [TRLCI DA3.8.d)] Un procedimiento sin inmuebles no devenga cuantía alguna. -/
example : ImporteDeLaTasaDeRegularizacion 0 = 0 := by decide

/-- [TRLCI DA3.8.d)] Un inmueble: 60 euros. -/
example : ImporteDeLaTasaDeRegularizacion 1 = euros 60 := by decide

/-- [TRLCI DA3.8.d)] Dos inmuebles: 120 euros, sin descuento por volumen. -/
example : ImporteDeLaTasaDeRegularizacion 2 = euros 120 := by decide

/-- [TRLCI DA3.8.d)] Tres inmuebles: 180 euros. -/
example : ImporteDeLaTasaDeRegularizacion 3 = euros 180 := by decide

/-- [TRLCI DA3.8.d)] Cien inmuebles: 6.000 euros. -/
example : ImporteDeLaTasaDeRegularizacion 100 = euros 6000 := by decide

/-- [TRLCI DA3.8.d)] Mil inmuebles: 60.000 euros. -/
example : ImporteDeLaTasaDeRegularizacion 1000 = euros 60000 := by decide

/-- [TRLCI DA3.8.d)] Con un solo inmueble el importe coincide con la cuantía: no hay mínimo ni gastos
de gestión que se sumen. -/
example : ImporteDeLaTasaDeRegularizacion 1 = CuantiaDeLaTasaDeRegularizacion := by decide

/-- [TRLCI DA3.8.d)] La tasa no es un porcentaje del valor: el importe de un inmueble son 6.000
céntimos, sin superficie ni valor catastral que lo module. -/
example : ImporteDeLaTasaDeRegularizacion 1 = 6000 := by decide

/-- [TRLCI DA3.8.a)] Se regulariza la descripción: hay hecho imponible. -/
example : ConstituyeElHechoImponibleDeLaTasa true = true := by decide

/-- [TRLCI DA3.8.a)] Sin regularización de la descripción no hay tasa. -/
example : ConstituyeElHechoImponibleDeLaTasa false = false := by decide

/-- [TRLCI DA3.8.c)] La tasa se devenga con el inicio del procedimiento. -/
example : SeDevengaLaTasa true = true := by decide

/-- [TRLCI DA3.8.c)] Un procedimiento que no se inicia no devenga la tasa. -/
example : SeDevengaLaTasa false = false := by decide

/-- [TRLCI DA3.8.e)] La gestión corresponde a la Dirección General del Catastro. -/
example : GestionDeLaTasaDeRegularizacion = .direccionGeneralDelCatastro := by decide

/-- [TRLCI DA3.8.e)] Ningún otro órgano gestiona la tasa. -/
example : GestionDeLaTasaDeRegularizacion ≠ .otroOrgano := by decide

/-- [TRLCI DA3.8.b)] Persona física que es sujeto pasivo del Impuesto sobre Bienes Inmuebles en el
ejercicio de inicio: es sujeto pasivo de la tasa aunque la liquidación sea de dos años después. -/
example : EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true
      ejerciciosComoSujetoPasivoDelIbi := [2025]
      ejercicioDeInicio := 2025
      ejercicioDeLaLiquidacion := 2027 } := by decide

/-- [TRLCI DA3.8.b)] La condición se toma del ejercicio de inicio y no de los inmediatamente
anteriores: quien fue sujeto pasivo del Impuesto sobre Bienes Inmuebles en 2024 y 2025 y no lo es en
2026, cuando se inicia el procedimiento, no responde de la tasa. -/
example : ¬ EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true
      ejerciciosComoSujetoPasivoDelIbi := [2024, 2025]
      ejercicioDeInicio := 2026 } := by decide

/-- [TRLCI DA3.8.b)] Ser sujeto pasivo del Impuesto sobre Bienes Inmuebles en el ejercicio de la
liquidación no basta si no se es en el de inicio. -/
example : ¬ EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true
      ejerciciosComoSujetoPasivoDelIbi := [2025]
      ejercicioDeInicio := 2024
      ejercicioDeLaLiquidacion := 2025 } := by decide

/-- [TRLCI DA3.8.b)] Quien no es persona física o jurídica ni ente del artículo 35.4 de la Ley 58/2003
no es sujeto pasivo, aunque figure como sujeto pasivo del Impuesto sobre Bienes Inmuebles. -/
example : ¬ EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := false
      ejerciciosComoSujetoPasivoDelIbi := [2025]
      ejercicioDeInicio := 2025 } := by decide

/-- [TRLCI DA3.8.b)] Sin ningún ejercicio acreditado como sujeto pasivo del Impuesto sobre Bienes
Inmuebles, el sujeto por defecto no lo es. -/
example : ¬ EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true } := by decide

/-- [TRLCI DA3.8.b)] Un ente del artículo 35.4 de la Ley 58/2003 sin personalidad jurídica es sujeto
pasivo si es sujeto pasivo del Impuesto sobre Bienes Inmuebles en el ejercicio de inicio. -/
example : EsSujetoPasivoDeLaTasaDeRegularizacion
    { esPersonaFisicaOJuridicaOEnteDel354 := true
      ejerciciosComoSujetoPasivoDelIbi := [2024, 2025, 2026]
      ejercicioDeInicio := 2026
      ejercicioDeLaLiquidacion := 2026 } := by decide

/-- [TRLCI DA3.1] El bien inmueble urbano es regularizable aunque no tenga construcción. -/
example : EsRegularizable .urbano false = true := by decide

/-- [TRLCI DA3.1] El bien inmueble rústico lo es solo con construcción. -/
example : EsRegularizable .rustico false = false := by decide

/-- [TRLCI DA3.1] El rústico con construcción entra en la regularización. -/
example : EsRegularizable .rustico true = true := by decide

/-- [TRLCI DA3.1] El bien inmueble de características especiales no es regularizable ni con
construcción. -/
example : EsRegularizable .caracteristicasEspeciales true = false := by decide

/-- [TRLCI DA3.2] Durante el período de regularización una declaración presentada fuera de plazo no se
tramita por el procedimiento del artículo 13. -/
example : SeTramitaPorElProcedimientoDeDeclaraciones true false = false := by decide

/-- [TRLCI DA3.2] Fuera del período de regularización la declaración extemporánea sí se tramita. -/
example : SeTramitaPorElProcedimientoDeDeclaraciones false false = true := by decide

/-- [TRLCI DA3.5] La regularización excluye la sanción por no declarar. -/
example : SeExcluyenLasSancionesPorNoDeclarar true = true := by decide

/-- [TRLCI DA3.5] Sin regularización no hay exclusión que aplicar. -/
example : SeExcluyenLasSancionesPorNoDeclarar false = false := by decide

/-- [TRLCI DA3.3.a)] Quince días de alegaciones en el procedimiento de regularización. -/
example : diasDeAlegacionesEnLaRegularizacion = 15 := by decide

/-- [TRLCI DA3.3.c)] Seis meses para notificar la resolución. -/
example : mesesParaResolverLaRegularizacion = 6 := by decide

/-- [TRLCI DA3.3.a)] El último día de los quince de alegaciones está dentro del plazo. -/
example : DentroDeDias 100 115 15 = true := by decide

/-- [TRLCI DA3.3.a)] El día dieciséis se sale del plazo de alegaciones. -/
example : DentroDeDias 100 116 15 = false := by decide

/-- [TRLCI DA3.8.d)] El importe es la cuantía unitaria por el número de inmuebles. -/
theorem la_cuantia_por_inmueble_es_fija (n : Nat) :
    ImporteDeLaTasaDeRegularizacion n = 6000 * n := by
  simp [ImporteDeLaTasaDeRegularizacion, CuantiaDeLaTasaDeRegularizacion, euros]

/-- [TRLCI DA3.8.d)] La tasa se reparte por inmuebles: el importe de un procedimiento de `a + b`
inmuebles es la suma de los dos importes, sin reducción por acumulación. -/
theorem la_tasa_se_reparte_por_inmuebles (a b : Nat) :
    ImporteDeLaTasaDeRegularizacion (a + b) =
      ImporteDeLaTasaDeRegularizacion a + ImporteDeLaTasaDeRegularizacion b := by
  simp [ImporteDeLaTasaDeRegularizacion, CuantiaDeLaTasaDeRegularizacion, euros, Nat.mul_add]

/-- [TRLCI DA3.8.d)] Cada inmueble añade la cuantía entera: no hay tarifa decreciente. -/
theorem cada_inmueble_mas_suma_sesenta_euros (n : Nat) :
    ImporteDeLaTasaDeRegularizacion (n + 1) = ImporteDeLaTasaDeRegularizacion n + euros 60 := by
  simp [ImporteDeLaTasaDeRegularizacion, CuantiaDeLaTasaDeRegularizacion, euros, Nat.mul_succ]

/-- [TRLCI DA3.8.d)] Sin inmuebles objeto del procedimiento el importe es cero. -/
theorem sin_inmuebles_no_hay_importe : ImporteDeLaTasaDeRegularizacion 0 = 0 :=
  Nat.mul_zero _

/-- [TRLCI DA3.8.d)] La tasa crece con el número de inmuebles. -/
theorem la_tasa_crece_con_los_inmuebles (a b : Nat) (h : a ≤ b) :
    ImporteDeLaTasaDeRegularizacion a ≤ ImporteDeLaTasaDeRegularizacion b := by
  rw [la_cuantia_por_inmueble_es_fija, la_cuantia_por_inmueble_es_fija]
  exact Nat.mul_le_mul_left 6000 h

/-- [TRLCI DA3.8.d)] Con algún inmueble la tasa es positiva: no hay supuesto de cuota cero. -/
theorem con_algun_inmueble_la_tasa_es_positiva (n : Nat) (h : 0 < n) :
    0 < ImporteDeLaTasaDeRegularizacion n := by
  rw [la_cuantia_por_inmueble_es_fija]
  exact Nat.mul_pos (by decide) h

/-- [TRLCI DA3.8.b)] El sujeto pasivo se determina por el ejercicio en que se inicia el procedimiento:
cambiar el ejercicio de la liquidación no altera la condición. -/
theorem el_ejercicio_de_la_liquidacion_no_altera_el_sujeto_pasivo
    (s : SujetoDeLaTasaDeRegularizacion) (liquidacion : Nat) :
    EsSujetoPasivoDeLaTasaDeRegularizacion s ↔
      EsSujetoPasivoDeLaTasaDeRegularizacion { s with ejercicioDeLaLiquidacion := liquidacion } := by
  unfold EsSujetoPasivoDeLaTasaDeRegularizacion
  simp

/-- [TRLCI DA3.8.b)] Los dos requisitos del precepto son copulativos: sin la condición subjetiva no hay
sujeto pasivo aunque se acredite el Impuesto sobre Bienes Inmuebles del ejercicio de inicio. -/
theorem el_sujeto_pasivo_exige_la_condicion_subjetiva (s : SujetoDeLaTasaDeRegularizacion)
    (h : s.esPersonaFisicaOJuridicaOEnteDel354 = false) :
    ¬ EsSujetoPasivoDeLaTasaDeRegularizacion s := by
  unfold EsSujetoPasivoDeLaTasaDeRegularizacion
  simp [h]

/-- [TRLCI DA3.8.b)] Quien no es sujeto pasivo del Impuesto sobre Bienes Inmuebles en el ejercicio de
inicio no lo es de la tasa, sea cual sea su condición subjetiva. -/
theorem el_ibi_del_ejercicio_de_inicio_es_necesario (s : SujetoDeLaTasaDeRegularizacion)
    (h : s.ejercicioDeInicio ∉ s.ejerciciosComoSujetoPasivoDelIbi) :
    ¬ EsSujetoPasivoDeLaTasaDeRegularizacion s := by
  unfold EsSujetoPasivoDeLaTasaDeRegularizacion
  simp [h]

/-- [TRLCI DA3.8.a)] [TRLCI DA3.8.c)] La misma regularización que no genera sanción genera tasa y la
devenga al iniciarse: la exclusión del artículo DA3.5 no exime del tributo. -/
theorem la_regularizacion_exime_de_la_sancion_y_devenga_la_tasa (h : Bool)
    (hh : SeExcluyenLasSancionesPorNoDeclarar h = true) :
    ConstituyeElHechoImponibleDeLaTasa h = true ∧ SeDevengaLaTasa h = true := by
  unfold SeExcluyenLasSancionesPorNoDeclarar at hh
  unfold ConstituyeElHechoImponibleDeLaTasa SeDevengaLaTasa
  exact ⟨hh, hh⟩

/-- [TRLCI DA3.8.e)] La gestión es de un solo órgano: no hay gestión compartida que permita exigir la
tasa desde otra Administración. -/
theorem la_tasa_solo_la_gestiona_el_catastro :
    GestionDeLaTasaDeRegularizacion = .direccionGeneralDelCatastro ∧
      GestionDeLaTasaDeRegularizacion ≠ .otroOrgano := by
  decide

/-- [TRLCI DA3.1] El bien inmueble de características especiales queda fuera del procedimiento sea cual
sea el destino del inmueble: no llega a ser objeto de la regularización y no hay cuantía que exigirle. -/
theorem el_bice_nunca_es_regularizable (tieneConstruccion : Bool) :
    EsRegularizable .caracteristicasEspeciales tieneConstruccion = false := by
  cases tieneConstruccion <;> rfl

/-- [TRLCI DA3.1] El suelo rústico sin construcción tampoco entra, mientras que el urbano sin
construcción sí: la regularización solo pide la construcción en el rústico. -/
theorem sin_construccion_el_urbano_entra_y_el_rustico_no :
    EsRegularizable .rustico false = false ∧ EsRegularizable .urbano false = true := by
  decide

/-! ## 2. Efectividad y caducidad del procedimiento simplificado ([TRLCI 30.3]) -/

/-- [TRLCI 30.3] Fuera del supuesto de la letra d), la efectividad es el año siguiente al del
instrumento: un instrumento de 2025 da valores efectivos en 2026. -/
example : (CasoDeValoracionSimplificada.mk false 2025 2024).anioDeEfectividad = 2026 := by decide

/-- [TRLCI 30.3] El año de la notificación no entra en el cálculo: notificar en 2024 un acuerdo que trae
causa de un instrumento de 2024 da efectividad en 2025. -/
example : (CasoDeValoracionSimplificada.mk false 2024 2024).anioDeEfectividad = 2025 := by decide

/-- [TRLCI 30.3] En el supuesto de la letra d) la efectividad es el año en que se inicia el
procedimiento, sin sumarle uno: iniciado en 2024, es de 2024. -/
example : (CasoDeValoracionSimplificada.mk true 2025 2024).anioDeEfectividad = 2024 := by decide

/-- [TRLCI 30.3] En el supuesto de la letra d) el año del instrumento no manda: uno de 2024 con
procedimiento iniciado en 2026 da efectividad en 2026. -/
example : (CasoDeValoracionSimplificada.mk true 2024 2026).anioDeEfectividad = 2026 := by decide

/-- [TRLCI 30.3] El supuesto de la letra d) admite en el modelo un inicio anterior al instrumento, de
modo que la efectividad queda antes de la aprobación: el dato es imposible en la realidad y el modelo
no lo rechaza. -/
example : (CasoDeValoracionSimplificada.mk true 2024 2020).anioDeEfectividad = 2020 := by decide

/-- [TRLCI 29.5] La regla general de efectividad no depende de la clase de valoración: un año de
referencia de 1999 da efectividad en 2000. -/
example : AnioDeEfectividad 1999 = 2000 := by decide

/-- [TRLCI 29.5] La efectividad nunca cae en el año de referencia. -/
example : AnioDeEfectividad 2024 ≠ 2024 := by decide

/-- [TRLCI 30.3] El mismo instrumento de 2024 da 2025 fuera de la letra d) y 2024 en ella: el supuesto
decide el año de efectividad. -/
example : (CasoDeValoracionSimplificada.mk false 2024 2024).anioDeEfectividad ≠
    (CasoDeValoracionSimplificada.mk true 2024 2024).anioDeEfectividad := by decide

/-- [TRLCI 30.3] El inmueble no notificado en plazo no puede quedar amparado por la actuación. -/
example : CaducaLaActuacionSobreElInmueble { notificadoEnPlazo := false } = true := by decide

/-- [TRLCI 30.3] El inmueble notificado en plazo conserva su valor. -/
example : CaducaLaActuacionSobreElInmueble { notificadoEnPlazo := true } = false := by decide

/-- [TRLCI 30.3] La caducidad de la actuación no arrastra al procedimiento simplificado. -/
example : CaducaElProcedimientoSimplificado { notificadoEnPlazo := false } = false := by decide

/-- [TRLCI 30.3] Seis meses para notificar la resolución desde la publicación del acuerdo de inicio. -/
example : mesesParaResolverLaSimplificada = 6 := by decide

/-- [TRLCI 30.3] Fuera del supuesto de la letra d), la efectividad del acuerdo simplificado se ancla al
instrumento de ordenación o gestión urbanística y no al año de inicio del procedimiento. -/
theorem la_efectividad_simplificada_se_ancla_al_instrumento (c : CasoDeValoracionSimplificada)
    (h : c.esElSupuestoDeLaLetraD = false) :
    c.anioDeEfectividad = AnioDeEfectividad c.anioDelInstrumento :=
  la_efectividad_de_la_simplificada_se_ancla_al_instrumento c h

/-- [TRLCI 30.3] El año de efectividad del procedimiento simplificado se decide con tres datos y ninguno
más: dos casos que coinciden en el supuesto y en los dos años dan la misma efectividad, notifíquense
cuando se notifiquen. -/
theorem dos_casos_con_los_mismos_datos_dan_la_misma_efectividad
    (c d : CasoDeValoracionSimplificada)
    (h1 : c.esElSupuestoDeLaLetraD = d.esElSupuestoDeLaLetraD)
    (h2 : c.anioDelInstrumento = d.anioDelInstrumento)
    (h3 : c.anioDeInicioDelProcedimiento = d.anioDeInicioDelProcedimiento) :
    c.anioDeEfectividad = d.anioDeEfectividad := by
  unfold CasoDeValoracionSimplificada.anioDeEfectividad
  rw [h1, h2, h3]

/-- [TRLCI 30.3] Fuera del supuesto de la letra d) la efectividad no cae nunca en el año del
instrumento: los valores no son efectivos el mismo año en que se aprueba el instrumento. -/
theorem la_efectividad_no_cae_en_el_anio_del_instrumento (c : CasoDeValoracionSimplificada)
    (h : c.esElSupuestoDeLaLetraD = false) : c.anioDeEfectividad ≠ c.anioDelInstrumento := by
  rw [la_efectividad_simplificada_se_ancla_al_instrumento c h]
  exact la_efectividad_no_es_el_mismo_anio c.anioDelInstrumento

/-- [TRLCI 30.3] En el supuesto de la letra d) la efectividad puede situarse antes del año del
instrumento: el precepto la ata al inicio del procedimiento y no a la aprobación del instrumento. -/
theorem la_letra_d_puede_situar_la_efectividad_antes_del_instrumento
    (c : CasoDeValoracionSimplificada) (h : c.esElSupuestoDeLaLetraD = true)
    (hi : c.anioDeInicioDelProcedimiento < c.anioDelInstrumento) :
    c.anioDeEfectividad < c.anioDelInstrumento := by
  rw [la_letra_d_se_ancla_al_anio_de_inicio c h]
  exact hi

/-- [TRLCI 30.3] La caducidad es de la actuación y no del procedimiento: el inmueble no notificado en
plazo pierde la valoración y los demás la conservan. -/
theorem la_caducidad_parcial_no_arrastra_el_procedimiento (i : InmuebleAfectado)
    (h : i.notificadoEnPlazo = false) :
    CaducaLaActuacionSobreElInmueble i = true ∧ CaducaElProcedimientoSimplificado i = false := by
  constructor
  · simp [CaducaLaActuacionSobreElInmueble, h]
  · exact la_caducidad_no_alcanza_al_procedimiento i

/-- [TRLCI 30.3] Al inmueble notificado en plazo no le alcanza la caducidad de los demás. -/
theorem al_inmueble_notificado_no_le_alcanza_la_caducidad (i : InmuebleAfectado)
    (h : i.notificadoEnPlazo = true) : CaducaLaActuacionSobreElInmueble i = false :=
  lo_bien_notificado_no_caduca i h

/-! ## 3. El umbral del diez por ciento de superficie ([TRLCI 18.4]) -/

/-- [TRLCI 18.4] El umbral es el diez por ciento, esto es, 1.000 puntos básicos. -/
example : PorcentajeQueExigeNotificacion = 1000 := by decide

/-- [TRLCI 18.4] Quince días de exposición pública en el Ayuntamiento. -/
example : diasDeExposicionPublica = 15 := by decide

/-- [TRLCI 18.4] Sin rectificación la diferencia es cero. -/
example : DiferenciaDeSuperficie 100 100 = 0 := by decide

/-- [TRLCI 18.4] Once metros más sobre cien inscritos. -/
example : DiferenciaDeSuperficie 100 111 = 11 := by decide

/-- [TRLCI 18.4] Once metros menos: la diferencia no lleva signo. -/
example : DiferenciaDeSuperficie 111 100 = 11 := by decide

/-- [TRLCI 18.4] Una finca no inscrita que aparece con cinco metros da una diferencia de cinco. -/
example : DiferenciaDeSuperficie 0 5 = 5 := by decide

/-- [TRLCI 18.4] Una finca inscrita que desaparece da la diferencia de toda su superficie. -/
example : DiferenciaDeSuperficie 5 0 = 5 := by decide

/-- [TRLCI 18.4] El diez por ciento exacto no obliga a notificar: de 100 a 110 m². -/
example : SuperaElDiezPorCientoDeLaSuperficie 100 110 = false := by decide

/-- [TRLCI 18.4] Un metro más sí: de 100 a 111 m². -/
example : SuperaElDiezPorCientoDeLaSuperficie 100 111 = true := by decide

/-- [TRLCI 18.4] A la baja el diez por ciento exacto tampoco obliga: de 110 a 100 m². -/
example : SuperaElDiezPorCientoDeLaSuperficie 110 100 = false := by decide

/-- [TRLCI 18.4] Un metro más de diferencia sí obliga: de 100 a 89 m². -/
example : SuperaElDiezPorCientoDeLaSuperficie 100 89 = true := by decide

/-- [TRLCI 18.4] De 100 a 90 m² la diferencia de 10 m² es exactamente el diez por ciento y no hay
notificación individual. -/
example : SuperaElDiezPorCientoDeLaSuperficie 100 90 = false := by decide

/-- [TRLCI 18.4] Con el umbral sobre la superficie resultante los mismos 100 → 90 m² sí superan el diez
por ciento, porque el diez por ciento de 90 m² son 9 m². -/
example : SuperaElDiezPorCientoDeLaSuperficie 100 90
    { umbralSobreLaSuperficieInscrita := false } = true := by decide

/-- [TRLCI 18.4] De 111 a 100 m² la diferencia de 11 m² no supera el diez por ciento de los 111 m²
inscritos, que son 11,1 m². -/
example : SuperaElDiezPorCientoDeLaSuperficie 111 100 = false := by decide

/-- [TRLCI 18.4] Computado sobre los 100 m² resultantes, esos mismos 11 m² sí superan el diez por
ciento. -/
example : SuperaElDiezPorCientoDeLaSuperficie 111 100
    { umbralSobreLaSuperficieInscrita := false } = true := by decide

/-- [TRLCI 18.4] La misma diferencia de 11 m² sobre una finca de 200 m² no llega al umbral. -/
example : SuperaElDiezPorCientoDeLaSuperficie 200 211 = false := by decide

/-- [TRLCI 18.4] Sobre 2.000 m², 200 m² rectificados son el diez por ciento exacto y no obligan. -/
example : SuperaElDiezPorCientoDeLaSuperficie 2000 2200 = false := by decide

/-- [TRLCI 18.4] Un metro más sobre 2.000 m² sí supera el umbral. -/
example : SuperaElDiezPorCientoDeLaSuperficie 2000 2201 = true := by decide

/-- [TRLCI 18.4] Una finca de 10 m² que pasa a 11 m² rectifica el diez por ciento exacto: no hay
notificación. -/
example : SuperaElDiezPorCientoDeLaSuperficie 10 11 = false := by decide

/-- [TRLCI 18.4] Una finca de 10 m² que pasa a 9 m² tampoco: la misma diferencia y el mismo porcentaje
exacto. -/
example : SuperaElDiezPorCientoDeLaSuperficie 10 9 = false := by decide

/-- [TRLCI 18.4] La desaparición de una finca de un metro cuadrado rectifica el cien por ciento y obliga
a notificar. -/
example : SuperaElDiezPorCientoDeLaSuperficie 1 0 = true := by decide

/-- [TRLCI 18.4] La aparición de un metro cuadrado donde no había superficie inscrita también supera el
diez por ciento. -/
example : SuperaElDiezPorCientoDeLaSuperficie 0 1 = true := by decide

/-- [TRLCI 18.4] Dos superficies nulas no rectifican nada. -/
example : SuperaElDiezPorCientoDeLaSuperficie 0 0 = false := by decide

/-- [TRLCI 18.4] La frontera de los 1.000 m²: 1.099 m² queda dentro del umbral. -/
example : SuperaElDiezPorCientoDeLaSuperficie 1000 1099 = false := by decide

/-- [TRLCI 18.4] Y 1.101 m² lo supera. -/
example : SuperaElDiezPorCientoDeLaSuperficie 1000 1101 = true := by decide

/-- [TRLCI 18.4] La diferencia de superficie no depende del sentido de la rectificación. -/
theorem la_diferencia_no_depende_del_sentido (a n : Nat) :
    DiferenciaDeSuperficie a n = DiferenciaDeSuperficie n a := by
  unfold DiferenciaDeSuperficie
  by_cases h : a ≤ n
  · rw [ite_eq_left h]
    by_cases h2 : n ≤ a
    · rw [ite_eq_left h2]
      omega
    · rw [ite_eq_right h2]
  · rw [ite_eq_right h]
    have h2 : n ≤ a := Nat.le_of_lt (Nat.lt_of_not_le h)
    rw [ite_eq_left h2]

/-- [TRLCI 18.4] Solo hay diferencia de superficie si la superficie cambia. -/
theorem la_diferencia_es_cero_si_y_solo_si (a n : Nat) :
    DiferenciaDeSuperficie a n = 0 ↔ a = n := by
  unfold DiferenciaDeSuperficie
  by_cases h : a ≤ n
  · rw [ite_eq_left h]
    constructor
    · omega
    · intro he; omega
  · rw [ite_eq_right h]
    constructor
    · omega
    · intro he; omega

/-- [TRLCI 18.4] Una operación que no rectifica la superficie no obliga a notificar, con cualquiera de
las dos lecturas del criterio. -/
theorem sin_rectificacion_no_hay_notificacion (a : Nat) (c : Criterios) :
    SuperaElDiezPorCientoDeLaSuperficie a a c = false := by
  simp [SuperaElDiezPorCientoDeLaSuperficie, DiferenciaDeSuperficie]

/-- [TRLCI 18.4] Sobre la superficie inscrita, superar el umbral equivale a que la diferencia pase de
diez veces la superficie rectificada: la comparación en cruz evita dividir. -/
theorem el_umbral_equivale_a_diez_veces_la_diferencia (a n : Nat) :
    SuperaElDiezPorCientoDeLaSuperficie a n {} = true ↔ a < DiferenciaDeSuperficie a n * 10 := by
  rw [supera_el_diez_por_ciento_ssi_la_diferencia_lo_excede]
  simp only [reduceIte, PorcentajeQueExigeNotificacion]
  constructor <;> intro h <;> omega

/-- [TRLCI 18.4] Cuando la diferencia es exactamente el diez por ciento de la superficie inscrita no hay
notificación individual: el precepto dice «superen». -/
theorem el_diez_por_ciento_exacto_no_notifica (a n : Nat)
    (h : DiferenciaDeSuperficie a n * 10 = a) :
    SuperaElDiezPorCientoDeLaSuperficie a n {} = false := by
  unfold SuperaElDiezPorCientoDeLaSuperficie
  simp only [reduceIte, PorcentajeQueExigeNotificacion]
  exact decide_eq_false (by omega)

/-- [TRLCI 18.4] Aumentar la rectificación nunca deja de exigir la notificación: si una diferencia obliga
a notificar, otra mayor sobre la misma superficie inscrita también. -/
theorem una_rectificacion_mayor_tambien_obliga (a n m : Nat)
    (h : SuperaElDiezPorCientoDeLaSuperficie a n {} = true)
    (hm : DiferenciaDeSuperficie a n ≤ DiferenciaDeSuperficie a m) :
    SuperaElDiezPorCientoDeLaSuperficie a m {} = true := by
  have h1 : a < DiferenciaDeSuperficie a m * 10 :=
    Nat.lt_of_lt_of_le ((el_umbral_equivale_a_diez_veces_la_diferencia a n).mp h)
      (Nat.mul_le_mul_right 10 hm)
  exact (el_umbral_equivale_a_diez_veces_la_diferencia a m).mpr h1

/-- [TRLCI 18.4] Computar el umbral sobre la superficie resultante es más exigente en las
rectificaciones a la baja: la referencia es menor y el mismo número de metros la supera antes. -/
theorem la_superficie_resultante_es_mas_exigente_a_la_baja (a n : Nat) (hn : n < a)
    (h : SuperaElDiezPorCientoDeLaSuperficie a n {} = true) :
    SuperaElDiezPorCientoDeLaSuperficie a n { umbralSobreLaSuperficieInscrita := false } = true := by
  rw [supera_el_diez_por_ciento_ssi_la_diferencia_lo_excede] at h ⊢
  simp only [reduceIte, PorcentajeQueExigeNotificacion, Bool.false_eq_true] at h ⊢
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right 1000 (Nat.le_of_lt hn)) h

/-- [TRLCI 18.4] Y computarlo sobre la superficie inscrita es más exigente al alza, por la razón
simétrica: la superficie inscrita es la menor de las dos. -/
theorem la_superficie_inscrita_es_mas_exigente_al_alza (a n : Nat) (hn : a < n)
    (h : SuperaElDiezPorCientoDeLaSuperficie a n
      { umbralSobreLaSuperficieInscrita := false } = true) :
    SuperaElDiezPorCientoDeLaSuperficie a n {} = true := by
  rw [supera_el_diez_por_ciento_ssi_la_diferencia_lo_excede] at h ⊢
  simp only [reduceIte, PorcentajeQueExigeNotificacion, Bool.false_eq_true] at h ⊢
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right 1000 (Nat.le_of_lt hn)) h

/-! ## 4. Titulares catastrales ([TRLCI 9]) -/

/-- [TRLCI 9.1] El apartado 1 enumera cinco derechos. -/
example : derechosCatastrales.length = 5 := by decide

/-- [TRLCI 9.1] Los cinco derechos se ordenan en cuatro letras. -/
example : letrasDelArticulo9.length = 4 := by decide

/-- [TRLCI 9.1.a)] La propiedad plena está en la letra a). -/
example : DerechoCatastral.letra .propiedadPlena = .a := by decide

/-- [TRLCI 9.1.a)] La propiedad menos plena comparte letra con la plena. -/
example : DerechoCatastral.letra .propiedadMenosPlena = .a := by decide

/-- [TRLCI 9.1.b)] La concesión administrativa es la letra b). -/
example : DerechoCatastral.letra .concesionAdministrativa = .b := by decide

/-- [TRLCI 9.1.c)] El derecho real de superficie es la letra c). -/
example : DerechoCatastral.letra .derechoRealDeSuperficie = .c := by decide

/-- [TRLCI 9.1.d)] El derecho real de usufructo es la letra d). -/
example : DerechoCatastral.letra .derechoRealDeUsufructo = .d := by decide

/-- [TRLCI 9.1.a)] La letra a) es la única con dos derechos: propiedad plena y menos plena. -/
example : (derechosCatastrales.filter (fun d => d.letra == .a)).length = 2 := by decide

/-- [TRLCI 9.1.b)] La letra b) tiene un solo derecho. -/
example : (derechosCatastrales.filter (fun d => d.letra == .b)).length = 1 := by decide

/-- [TRLCI 9.1.d)] Y la letra d) también. -/
example : (derechosCatastrales.filter (fun d => d.letra == .d)).length = 1 := by decide

/-- [TRLCI 9.1] Ninguna letra se queda sin derecho: las cuatro tienen al menos uno. -/
example : letrasDelArticulo9.all
    (fun l => 0 < (derechosCatastrales.filter (fun d => d.letra == l)).length) = true := by decide

/-- [TRLCI 9.1] Un inmueble sin ningún derecho del apartado 1 no tiene titular catastral. -/
example : ({ derechosOstentados := [] } : SituacionDeTitularidad).titularesCatastrales {} = 0 := by
  decide

/-- [TRLCI 9.1] La propiedad plena sola da un titular. -/
example : ({ derechosOstentados := [.propiedadPlena] } : SituacionDeTitularidad).titularesCatastrales
    {} = 1 := by decide

/-- [TRLCI 9.1] Usufructo y nuda propiedad: dos titulares catastrales. -/
example : ({ derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } :
    SituacionDeTitularidad).titularesCatastrales {} = 2 := by decide

/-- [TRLCI 9.1] Tres derechos concurrentes dan tres titulares. -/
example : ({ derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo,
    .derechoRealDeSuperficie] } : SituacionDeTitularidad).titularesCatastrales {} = 3 := by decide

/-- [TRLCI 9.1] Dos derechos limitados sin propiedad también son dos titulares: el precepto no exige
que uno de ellos sea la propiedad. -/
example : ({ derechosOstentados := [.derechoRealDeUsufructo, .derechoRealDeSuperficie] } :
    SituacionDeTitularidad).titularesCatastrales {} = 2 := by decide

/-- [TRLCI 9.1] Con la lectura de la prelación, el mismo inmueble con usufructo y nuda propiedad deja un
único titular. -/
example : ({ derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } :
    SituacionDeTitularidad).titularesCatastrales { prelacionPorDerechoLimitado := true } = 1 := by
  decide

/-- [TRLCI 9.1] La prelación no crea titulares: sin derechos sigue sin haber titular. -/
example : ({ derechosOstentados := [] } : SituacionDeTitularidad).titularesCatastrales
    { prelacionPorDerechoLimitado := true } = 0 := by decide

/-- [TRLCI 9.5.a)] Con un solo titular no hay representación que designar. -/
example : DebeDesignarRepresentante {} { derechosOstentados := [.propiedadPlena] } = false := by
  decide

/-- [TRLCI 9.5.a)] Con dos titulares hay que designar representante. -/
example : DebeDesignarRepresentante {}
    { derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } = true := by decide

/-- [TRLCI 9.5.a)] Un inmueble sin titular no obliga a nada. -/
example : DebeDesignarRepresentante {} { derechosOstentados := [] } = false := by decide

/-- [TRLCI 9.5.a)] Con la prelación, un solo titular y sin representante que designar. -/
example : DebeDesignarRepresentante { prelacionPorDerechoLimitado := true }
    { derechosOstentados := [.propiedadPlena, .derechoRealDeUsufructo] } = false := by decide

/-- [TRLCI 9.2] Dos comuneros por mitad suman la unidad. -/
example : LasCuotasSumanLaUnidad [5000, 5000] = true := by decide

/-- [TRLCI 9.2] Tres comuneros por tercios, con la última cuota redondeada al punto básico, suman la
unidad. -/
example : LasCuotasSumanLaUnidad [3333, 3333, 3334] = true := by decide

/-- [TRLCI 9.2] Dos cuotas que no llegan a la unidad no describen la comunidad. -/
example : LasCuotasSumanLaUnidad [5000, 4999] = false := by decide

/-- [TRLCI 9.2] Una cuota por encima de la unidad tampoco. -/
example : LasCuotasSumanLaUnidad [5000, 5001] = false := by decide

/-- [TRLCI 9.2] El comunero único con el cien por cien suma la unidad. -/
example : LasCuotasSumanLaUnidad [10000] = true := by decide

/-- [TRLCI 9.2] Una cuota única de 9.999 puntos básicos se queda corta. -/
example : LasCuotasSumanLaUnidad [9999] = false := by decide

/-- [TRLCI 9.2] Una lista vacía de cuotas no suma la unidad. -/
example : LasCuotasSumanLaUnidad [] = false := by decide

/-- [TRLCI 9.3] Sin cuota justificada el cónyuge es titular por mitad. -/
example : CuotaDelConyuge none = 5000 := by decide

/-- [TRLCI 9.3] Con cuota justificada manda la cuota. -/
example : CuotaDelConyuge (some 4000) = 4000 := by decide

/-- [TRLCI 9.3] La cuota justificada puede ser la totalidad del inmueble. -/
example : CuotaDelConyuge (some 10000) = 10000 := by decide

/-- [TRLCI 9.3] Las dos mitades del artículo 9.3 suman la unidad. -/
example : LasCuotasSumanLaUnidad [CuotaDelConyuge none, CuotaDelConyuge none] = true := by decide

/-- [TRLCI 9.4] Mientras el documento catastral no sea posterior al título inscrito, prevalece el
Registro de la Propiedad. -/
example : PrevaleceElRegistro false = true := by decide

/-- [TRLCI 9.4] Si el documento catastral es posterior al título inscrito, prevalece el Catastro. -/
example : PrevaleceElRegistro true = false := by decide

/-- [TRLCI 9.5.a)] La designación expresa se impone a todo. -/
example : representanteDesignado true true true = .designadoExpresamente := by decide

/-- [TRLCI 9.5.a)] El sustituto del contribuyente gana al contribuyente del Impuesto sobre Bienes
Inmuebles. -/
example : representanteDesignado false true true = .sustitutoDelContribuyente := by decide

/-- [TRLCI 9.5.a)] Sin sustituto, representa el contribuyente del Impuesto sobre Bienes Inmuebles. -/
example : representanteDesignado false false true = .contribuyenteDelIbi := by decide

/-- [TRLCI 9.5.a)] Sin ninguno de los dos, representa cualquiera de los comuneros. -/
example : representanteDesignado false false false = .cualquieraDeLosComuneros := by decide

/-- [TRLCI 9.5.b)] La representación de los cónyuges se presume indistinta. -/
example : RepresentacionIndistintaDeLosConyuges false = true := by decide

/-- [TRLCI 9.5.b)] La manifestación expresa en contrario destruye la presunción. -/
example : RepresentacionIndistintaDeLosConyuges true = false := by decide

/-- [TRLCI 9.5.c)] Una entidad sin personalidad se rige por la Ley 58/2003 aunque concurra una regla del
artículo 9.5. -/
example : SeRigePorLaLeyGeneralTributaria true true = true := by decide

/-- [TRLCI 9.5.c)] Sin regla propia y sin entidad sin personalidad también. -/
example : SeRigePorLaLeyGeneralTributaria false false = true := by decide

/-- [TRLCI 9.5.c)] Con regla propia y sin entidad sin personalidad, no. -/
example : SeRigePorLaLeyGeneralTributaria false true = false := by decide

/-- [TRLCI 9.1] Cada derecho del apartado 1 da un titular: el número es la longitud de la lista de
derechos que concurren. -/
theorem cada_derecho_da_un_titular (s : SituacionDeTitularidad)
    (h : s.derechosOstentados.isEmpty = false) :
    SituacionDeTitularidad.titularesCatastrales {} s = s.derechosOstentados.length := by
  unfold SituacionDeTitularidad.titularesCatastrales
  rw [ite_eq_right (by rw [h]; decide)]
  rfl

/-- [TRLCI 9.1] Con la lectura de la prelación, cualquier concurrencia de derechos deja un único
titular. -/
theorem con_prelacion_cualquier_concurrencia_deja_un_titular (s : SituacionDeTitularidad)
    (h : s.derechosOstentados ≠ []) :
    SituacionDeTitularidad.titularesCatastrales { prelacionPorDerechoLimitado := true } s = 1 := by
  unfold SituacionDeTitularidad.titularesCatastrales
  by_cases he : s.derechosOstentados.isEmpty = true
  · exact absurd (List.isEmpty_iff.mp he) h
  · rw [ite_eq_right he]
    rfl

/-- [TRLCI 9.1] Las dos lecturas solo discrepan cuando concurren al menos dos derechos: con uno solo dan
el mismo titular. -/
theorem las_dos_lecturas_coinciden_con_un_solo_derecho (s : SituacionDeTitularidad)
    (h : s.derechosOstentados.length = 1) :
    SituacionDeTitularidad.titularesCatastrales {} s =
      SituacionDeTitularidad.titularesCatastrales { prelacionPorDerechoLimitado := true } s := by
  unfold SituacionDeTitularidad.titularesCatastrales
  cases hd : s.derechosOstentados with
  | nil => simp [hd] at h
  | cons d ds => cases ds <;> simp_all

/-- [TRLCI 9.5.a)] Con un solo derecho, sea cual sea, no hay representante que designar. -/
theorem un_solo_derecho_no_obliga_a_representante (d : DerechoCatastral) :
    DebeDesignarRepresentante {} { derechosOstentados := [d] } = false := by
  cases d <;> decide

/-- [TRLCI 9.5.a)] Con dos derechos concurrentes, sean cuales sean, sí hay que designar
representante. -/
theorem dos_derechos_cualesquiera_obligan_a_representante (d e : DerechoCatastral)
    (ds : List DerechoCatastral) :
    DebeDesignarRepresentante {} { derechosOstentados := d :: e :: ds } = true := by
  unfold DebeDesignarRepresentante SituacionDeTitularidad.titularesCatastrales
  simp

/-- [TRLCI 9.2] Una cuota y su complemento hasta el cien por cien suman la unidad. -/
theorem una_cuota_y_su_complemento_suman_la_unidad (q : PuntosBasicos) (h : q ≤ 10000) :
    LasCuotasSumanLaUnidad [q, 10000 - q] = true := by
  simp [LasCuotasSumanLaUnidad, Nat.add_sub_of_le h]

/-- [TRLCI 9.2] Una cuota positiva de más rompe la unidad: la comunidad no admite cuotas que sumen más
que el inmueble. -/
theorem una_cuota_de_mas_rompe_la_unidad (cuotas : List PuntosBasicos) (c : PuntosBasicos)
    (h : 0 < c) (hs : LasCuotasSumanLaUnidad cuotas = true) :
    LasCuotasSumanLaUnidad (c :: cuotas) = false := by
  unfold LasCuotasSumanLaUnidad at *
  refine decide_eq_false ?_
  intro hc
  rw [List.foldr_cons] at hc
  have hs' : cuotas.foldr (· + ·) 0 = 10000 := of_decide_eq_true hs
  rw [hs'] at hc
  exact Nat.ne_of_gt (Nat.lt_add_of_pos_left h) hc

/-- [TRLCI 9.3] Sin cuota justificada, la atribución entre cónyuges es por mitad. -/
theorem sin_cuota_justificada_la_atribucion_es_por_mitad : CuotaDelConyuge none = 5000 := rfl

/-- [TRLCI 9.4] La prevalencia se decide con una sola comparación: mientras el documento catastral no
sea posterior al título inscrito, manda el Registro. -/
theorem el_registro_manda_salvo_documento_posterior (p : Bool) :
    PrevaleceElRegistro p = true ↔ p = false := by
  cases p <;> decide

/-- [TRLCI 9.5.a)] La designación expresa no depende de que existan sustituto ni contribuyente. -/
theorem la_designacion_expresa_no_depende_de_nadie (s c : Bool) :
    representanteDesignado true s c = .designadoExpresamente := by
  cases s <;> cases c <;> rfl

/-- [TRLCI 9.5.a)] El sustituto del contribuyente no cede ante el contribuyente del Impuesto sobre
Bienes Inmuebles: con los dos presentes, representa el sustituto. -/
theorem el_sustituto_no_cede_ante_el_contribuyente (c : Bool) :
    representanteDesignado false true c ≠ .contribuyenteDelIbi := by
  cases c <;> decide

/-- [TRLCI 9.5.b)] [TRLCI 9.5.c)] Una entidad sin personalidad nunca se queda con la representación del
artículo 9.5.a): pasa siempre a la Ley 58/2003. -/
theorem la_entidad_sin_personalidad_nunca_usa_la_designacion_del_articulo_9 (h : Bool) :
    SeRigePorLaLeyGeneralTributaria true h = true := by
  simp [SeRigePorLaLeyGeneralTributaria]

/-! ## 5. Tasas: calificación, cuantía y procedimiento ([LTPP 6] a [LTPP 21]) -/

/-- [LTPP 6] Un servicio en régimen de derecho público, particular y no voluntario es tasa. -/
example : ({} : ServicioPublico).calificacion {} = .tasa := by decide

/-- [LTPP 6] [LTPP 24] El servicio voluntario que no presta el sector privado sigue siendo tasa. -/
example : ({ esDeSolicitudVoluntaria := true } : ServicioPublico).calificacion {} = .tasa := by decide

/-- [LTPP 6] [LTPP 24] El servicio obligatorio que también presta el sector privado sigue siendo
tasa. -/
example : ({ loPrestaTambienElSectorPrivado := true } : ServicioPublico).calificacion {} = .tasa := by
  decide

/-- [LTPP 24] Voluntario y prestado también por el sector privado: precio público. -/
example : (ServicioPublico.mk false true true true true).calificacion {} = .precioPublico := by decide

/-- [LTPP 2.b)] Fuera del régimen de derecho público no hay ninguna de las dos figuras. -/
example : ({ enRegimenDeDerechoPublico := false } : ServicioPublico).calificacion {} = .ninguna := by
  decide

/-- [LTPP 6] Sin afectación particular no hay figura. -/
example : ({ afectaDeModoParticular := false } : ServicioPublico).calificacion {} = .ninguna := by
  decide

/-- [LTPP 6] Con el criterio adoptado, la ocupación del dominio público es tasa aunque no afecte de modo
particular al obligado. -/
example : (ServicioPublico.mk true false false false false).calificacion {} = .tasa := by decide

/-- [LTPP 6] [LTPP 24] Con la lectura alternativa del criterio, el mismo supuesto de dominio público
voluntario y con oferta privada es precio público. -/
example : (ServicioPublico.mk true true true true true).calificacion
    { dominioPublicoSiempreTasa := false } = .precioPublico := by decide

/-- [LTPP 19.1] Las referencias del importe por dominio público son dos: valor de mercado y utilidad
derivada. -/
example : referenciasDelImportePorDominioPublico.length = 2 := by decide

/-- [LTPP 19.5] Las leyes de presupuestos generales del Estado pueden modificar la cuantía. -/
example : PuedeModificarLaCuantiaDeLaTasa true = true := by decide

/-- [LTPP 19.5] Una norma que no es ley de presupuestos no entra en la habilitación del apartado 5. -/
example : PuedeModificarLaCuantiaDeLaTasa false = false := by decide

/-- [LTPP 19.2] El importe de la tasa puede igualar el coste. -/
example : NoExcedeElCosteReal (euros 100) (euros 100) = true := by decide

/-- [LTPP 19.2] Un céntimo por encima del coste ya lo excede. -/
example : NoExcedeElCosteReal 10001 (euros 100) = false := by decide

/-- [LTPP 19.2] Cuando se conoce el coste real, manda él y no el valor de la prestación. -/
example : (CosteDelServicio.mk (some (euros 50)) (euros 100)).tope = euros 50 := by decide

/-- [LTPP 19.2] En su defecto, el tope es el valor de la prestación recibida. -/
example : (CosteDelServicio.mk none (euros 100)).tope = euros 100 := by decide

/-- [LTPP 19.3] Los cuatro conceptos computables se suman. -/
example : (CostesComputables.mk (euros 10) (euros 20) (euros 30) (euros 40)).total = euros 100 := by
  decide

/-- [LTPP 19.3] Sin conceptos computables el total es cero. -/
example : CostesComputables.total {} = 0 := by decide

/-- [LTPP 19.4] La cuota fija no depende de la base ni del tipo. -/
example : (Cuota.mk .cantidadFija (euros 12) (euros 1000) 500).importe = euros 12 := by decide

/-- [LTPP 19.4] La cuota por tipo de gravamen: el 2,5 por ciento de 2.000 euros son 50 euros. -/
example : (Cuota.mk .tipoDeGravamenSobreLaBaseImponible 0 (euros 2000) 250).importe = euros 50 := by
  decide

/-- [LTPP 19.4] La cuota mixta suma la cantidad fija y el tipo aplicado a la base. -/
example : (Cuota.mk .ambas (euros 12) (euros 1000) 500).importe = euros 62 := by decide

/-- [LTPP 19.4] Una base imponible de cero deja la cuota por tipo en cero. -/
example : (Cuota.mk .tipoDeGravamenSobreLaBaseImponible 0 0 250).importe = 0 := by decide

/-- [LTPP 19.2] Dos conceptos de 400 euros sobre un coste de 600: en su conjunto exceden el tope. -/
example : RespetaElTopeDelCoste {} [euros 400, euros 400] (euros 600) = false := by decide

/-- [LTPP 19.2] Los mismos dos conceptos respetan el tope concepto a concepto, porque ninguno de los dos
lo excede por separado. -/
example : RespetaElTopeDelCoste { topeDelCosteSobreElTotal := false } [euros 400, euros 400]
    (euros 600) = true := by decide

/-- [LTPP 19.2] Un concepto que excede el coste rompe la lectura concepto a concepto. -/
example : RespetaElTopeDelCoste { topeDelCosteSobreElTotal := false } [euros 700, euros 100]
    (euros 600) = false := by decide

/-- [LTPP 19.2] La suma de conceptos que iguala el coste respeta el tope total. -/
example : RespetaElTopeTotal [euros 300, euros 300] (euros 600) = true := by decide

/-- [LTPP 19.2] Y un céntimo más de suma no. -/
example : RespetaElTopeTotal [euros 300, 30001] (euros 600) = false := by decide

/-- [LTPP 19.2] Sin conceptos el tope total se respeta siempre. -/
example : RespetaElTopeTotal [] (euros 600) = true := by decide

/-- [LTPP 10.3] Un reglamento habilitado por ley para concretar cuantías puede hacerlo. -/
example : (NormaDeLaTasa.mk false true).PuedeConcretarLaCuantia = true := by decide

/-- [LTPP 10.1] Pero no establece la tasa: la reserva de ley cubre su establecimiento. -/
example : (NormaDeLaTasa.mk false true).EstableceLaTasa = false := by decide

/-- [LTPP 10.3] Sin habilitación legal el reglamento no puede fijar la cuantía. -/
example : (NormaDeLaTasa.mk false false).PuedeConcretarLaCuantia = false := by decide

/-- [LTPP 9.1] Las fuentes de las tasas son cuatro. -/
example : fuentesDeLaTasa.length = 4 := by decide

/-- [LTPP 9.2] La ley estatal se aplica supletoriamente a las tasas autonómicas y locales. -/
example : SeAplicaSupletoriamente true = true := by decide

/-- [LTPP 9.2] En las tasas estatales no hay supletoriedad que aplicar. -/
example : SeAplicaSupletoriamente false = false := by decide

/-- [LTPP 13] El hecho imponible de la tasa tiene catorce supuestos. -/
example : supuestosDeTasa.length = 14 := by decide

/-- [LTPP 15.1.b)] En la modalidad de la solicitud no se tramita sin pago. -/
example : (TasaConDevengo.mk .alPresentarseLaSolicitudQueIniciaLaActuacion true false).SeTramita =
    false := by decide

/-- [LTPP 15.1.b)] Con el pago efectuado, sí. -/
example : (TasaConDevengo.mk .alPresentarseLaSolicitudQueIniciaLaActuacion true true).SeTramita =
    true := by decide

/-- [LTPP 15.1.a)] En la modalidad de la concesión se tramita sin pago previo. -/
example :
    (TasaConDevengo.mk .alConcederseLaUtilizacionOIniciarseLaPrestacion false false).SeTramita =
      true := by decide

/-- [LTPP 16.1] Es sujeto pasivo el beneficiario o afectado por el servicio. -/
example : EsSujetoPasivo true = true := by decide

/-- [LTPP 16.1] Quien no resulta afectado no es sujeto pasivo. -/
example : EsSujetoPasivo false = false := by decide

/-- [LTPP 16.2] La entidad sin personalidad con patrimonio separado es sujeto pasivo. -/
example : EsSujetoPasivoLaEntidadSinPersonalidad true = true := by decide

/-- [LTPP 16.2] Sin unidad económica ni patrimonio separado no lo es. -/
example : EsSujetoPasivoLaEntidadSinPersonalidad false = false := by decide

/-- [LTPP 17.1] La aseguradora de los riesgos que motivan la actuación responde solidariamente. -/
example : ClaseDeResponsabilidadDeLaTasa true false = .solidaria := by decide

/-- [LTPP 17.1] [LTPP 17.2] La solidaridad de la aseguradora precede a la subsidiaridad del
propietario. -/
example : ClaseDeResponsabilidadDeLaTasa true true = .solidaria := by decide

/-- [LTPP 17.2] El propietario del inmueble responde subsidiariamente. -/
example : ClaseDeResponsabilidadDeLaTasa false true = .subsidiaria := by decide

/-- [LTPP 17.2] Sin aseguradora ni inmueble cuyos usuarios se beneficien del servicio no hay
responsabilidad. -/
example : ClaseDeResponsabilidadDeLaTasa false false = .ninguna := by decide

/-- [LTPP 20.1] Una disposición reglamentaria de cuantías sin memoria es nula de pleno derecho. -/
example : PropuestaDeTasa.EsNula { incluyeMemoriaEconomicoFinanciera := false } = true := by decide

/-- [LTPP 20.1] Con memoria, no. -/
example : PropuestaDeTasa.EsNula (PropuestaDeTasa.mk true true true) = false := by decide

/-- [LTPP 20.1] [LTPP 10.1] La ley que fija la cuantía no es nula por falta de memoria. -/
example : PropuestaDeTasa.EsNula (PropuestaDeTasa.mk true false false) = false := by decide

/-- [LTPP 20.2] El deterioro no previsto en la memoria se reintegra por su coste de reparación. -/
example : (DeterioroDelDominioPublico.mk true (euros 250)).reintegro = euros 250 := by decide

/-- [LTPP 20.2] El deterioro previsto en la memoria no genera reintegro. -/
example : (DeterioroDelDominioPublico.mk false (euros 250)).reintegro = 0 := by decide

/-- [LTPP 20.2] El reintegro se suma a la tasa y no la sustituye. -/
example : ImporteAPagarConReintegro (euros 100) (euros 250) = euros 350 := by decide

/-- [LTPP 6] [LTPP 24] Tasa y precio público se excluyen: ninguna calificación da las dos figuras. -/
theorem la_exclusion_de_las_dos_figuras_se_conserva (s : ServicioPublico) :
    ¬(s.EsTasa {} = true ∧ s.EsPrecioPublico {} = true) :=
  la_calificacion_es_excluyente {} s

/-- [LTPP 6] Con el criterio adoptado, la ocupación del dominio público es siempre tasa, sea cual sea el
resto de sus rasgos. -/
theorem el_dominio_publico_siempre_es_tasa (reg part vol priv : Bool) :
    (ServicioPublico.mk true reg part vol priv).calificacion {} = .tasa := by
  unfold ServicioPublico.calificacion ServicioPublico.EsTasa
  simp

/-- [LTPP 6] [LTPP 24] Sin dominio público, la calificación depende de las dos condiciones del artículo
24 y de la afectación particular. -/
theorem sin_dominio_publico_manda_el_doble_test (reg part vol priv : Bool) :
    (ServicioPublico.mk false reg part vol priv).calificacion {} =
      if reg && part && (!vol || !priv) then .tasa
      else if reg && part && vol && priv then .precioPublico else .ninguna := by
  unfold ServicioPublico.calificacion ServicioPublico.EsTasa ServicioPublico.EsPrecioPublico
  simp

/-- [LTPP 6] [LTPP 24] Si el servicio no es tasa y sí precio público, la calificación es precio público:
la segunda rama no queda oculta por la primera. -/
theorem el_precio_publico_gana_cuando_no_hay_tasa (c : Criterios) (s : ServicioPublico)
    (ht : s.EsTasa c = false) (hp : s.EsPrecioPublico c = true) :
    s.calificacion c = .precioPublico := by
  unfold ServicioPublico.calificacion
  rw [ht]
  simp [hp]

/-- [LTPP 19.2] El tope del coste crece con el coste: una tasa que cabe en un coste cabe en cualquiera
mayor. -/
theorem el_tope_del_coste_crece (conceptos : List Centimos) (a b : Centimos) (h : a ≤ b)
    (hv : RespetaElTopeTotal conceptos a = true) : RespetaElTopeTotal conceptos b = true := by
  unfold RespetaElTopeTotal at *
  exact decide_eq_true (Nat.le_trans (of_decide_eq_true hv) h)

/-- [LTPP 19.2] [LTPP 19.3] Un concepto que por sí solo excede el coste hace exceder el tope total: la
suma no puede quedar por debajo de uno de sus sumandos. -/
theorem un_concepto_que_excede_rompe_el_tope_total (a : Centimos) (resto : List Centimos)
    (coste : Centimos) (h : coste < a) : RespetaElTopeTotal (a :: resto) coste = false := by
  unfold RespetaElTopeTotal
  have hle : a ≤ List.foldr (fun x1 x2 => x1 + x2) 0 (a :: resto) := by
    simp
  exact decide_eq_false (Nat.not_le.mpr (Nat.lt_of_lt_of_le h hle))

/-- [LTPP 19.4] La cuota mixta crece con el tipo de gravamen. -/
theorem la_cuota_mixta_crece_con_el_tipo (f b : Centimos) (t t' : PuntosBasicos) (h : t ≤ t') :
    (Cuota.mk .ambas f b t).importe ≤ (Cuota.mk .ambas f b t').importe := by
  simp only [Cuota.importe]
  exact Nat.add_le_add_left (aplicarPuntosBasicos_crece_con_el_porcentaje b t t' h) f

/-- [LTPP 19.4] La cuota fija no depende de la base imponible ni del tipo. -/
theorem la_cuota_fija_no_depende_de_la_base (f b b' : Centimos) (t t' : PuntosBasicos) :
    (Cuota.mk .cantidadFija f b t).importe = (Cuota.mk .cantidadFija f b' t').importe := rfl

/-- [LTPP 19.5] [LTPP 10.1] La cuantía la mueve una ley: un reglamento sin habilitación ni siquiera
puede concretarla. -/
theorem sin_habilitacion_la_cuantia_no_se_mueve (n : NormaDeLaTasa) (h1 : n.esLey = false)
    (h2 : n.laLeyAutorizaYFijaLosCriteriosDeCuantificacion = false) :
    n.EstableceLaTasa = false ∧ n.PuedeConcretarLaCuantia = false :=
  la_cuantia_la_mueve_una_ley n h1 h2

/-- [LTPP 10.1] [LTPP 26.1] La reserva de ley separa las dos figuras: la tasa la exige y el precio
público no. -/
theorem la_reserva_de_ley_separa_tasa_y_precio_publico :
    ExigeLeyParaSuEstablecimiento true = true ∧
      ExigeLeyParaSuEstablecimiento false = false := by
  decide

/-- [LTPP 17.1] [LTPP 17.2] La solidaridad no alcanza nunca al propietario del inmueble: solo a la
aseguradora. -/
theorem el_propietario_nunca_responde_solidariamente (b : Bool) :
    ClaseDeResponsabilidadDeLaTasa false b ≠ .solidaria := by
  cases b <;> decide

/-- [LTPP 20.1] La nulidad por falta de memoria exige norma reglamentaria y cuantía nueva o modificada:
sin alguno de los dos presupuestos no hay nulidad. -/
theorem sin_memoria_no_hay_nulidad_sin_reglamento_ni_cuantia (p : PropuestaDeTasa)
    (h : p.esNuevaOmodificaCuantias = false ∨ p.esNormaReglamentaria = false) : p.EsNula = false := by
  unfold PropuestaDeTasa.EsNula
  rcases h with h | h <;> simp [h]

/-- [LTPP 20.2] El reintegro por deterioro no descuenta la tasa: se paga además de ella. -/
theorem el_reintegro_se_suma_a_la_tasa (t r : Centimos) : t ≤ ImporteAPagarConReintegro t r :=
  el_reintegro_no_descuenta_la_tasa t r

/-! ## 6. Precios públicos ([LTPP 24] a [LTPP 27]) -/

/-- [LTPP 25.1] Un precio igual al coste cubre el parámetro del coste. -/
example : CubreElCoste (euros 100) (euros 100) = true := by decide

/-- [LTPP 25.1] Uno por debajo no lo cubre. -/
example : CubreElCoste 9999 (euros 100) = false := by decide

/-- [LTPP 25.1] Un precio muy por encima del coste también lo cubre: el precepto habla de mínimo. -/
example : CubreElCoste (euros 500) (euros 100) = true := by decide

/-- [LTPP 25.1] Un precio igual a la utilidad derivada alcanza el segundo parámetro. -/
example : CubreLaUtilidadDerivada (euros 100) (some (euros 100)) = true := by decide

/-- [LTPP 25.1] Un precio por debajo de la utilidad derivada no la alcanza. -/
example : CubreLaUtilidadDerivada 9999 (some (euros 100)) = false := by decide

/-- [LTPP 25.1] Sin utilidad cuantificada no hay parámetro que comparar. -/
example : CubreLaUtilidadDerivada (euros 100) none = false := by decide

/-- [LTPP 25.1] Un precio público que cubre el coste es válido. -/
example : PrecioPublico.EsValido { importe := euros 100, coste := euros 100 } = true := by decide

/-- [LTPP 25.1] Un precio por debajo del coste, sin utilidad ni excepción, no es válido. -/
example : PrecioPublico.EsValido { importe := 9999, coste := euros 100 } = false := by decide

/-- [LTPP 25.2] La excepción completa sostiene el precio por debajo del coste. -/
example : PrecioPublico.EsValido
    { importe := 9999, coste := euros 100, excepcion := excepcionCompleta } = true := by decide

/-- [LTPP 25.2] Con solo las razones sociales, sin previsión presupuestaria, no procede. -/
example : PrecioPublico.EsValido
    { importe := 9999, coste := euros 100
      excepcion := ExcepcionDeLaCuantiaMinima.mk true false } = false := by decide

/-- [LTPP 25.2] Con solo la previsión presupuestaria, tampoco. -/
example : PrecioPublico.EsValido
    { importe := 9999, coste := euros 100
      excepcion := ExcepcionDeLaCuantiaMinima.mk false true } = false := by decide

/-- [LTPP 25.1] Un precio por debajo del coste que iguala la utilidad derivada es válido con la lectura
adoptada. -/
example : PrecioPublico.EsValido
    { importe := 7000, coste := euros 100, utilidadDerivada := some 7000 } = true := by decide

/-- [LTPP 25.1] Y no lo es con la lectura que exige siempre el coste. -/
example : PrecioPublico.EsValido
    { importe := 7000, coste := euros 100, utilidadDerivada := some 7000 }
    { precioPublicoSeMideSoloPorElCoste := true } = false := by decide

/-- [LTPP 25.1] Si el precio queda por debajo de la utilidad derivada, ninguna de las dos lecturas lo
sostiene sin la excepción del apartado 2. -/
example : PrecioPublico.EsValido
    { importe := 6000, coste := euros 100, utilidadDerivada := some 7000 } = false := by decide

/-- [LTPP 25.2] La excepción exige la concurrencia de razones y de previsión presupuestaria. -/
example : (ExcepcionDeLaCuantiaMinima.mk true true).Procede = true := by decide

/-- [LTPP 25.2] Sin razones que la aconsejen, la previsión presupuestaria sola no basta. -/
example : (ExcepcionDeLaCuantiaMinima.mk false true).Procede = false := by decide

/-- [LTPP 26.1] Las formas de establecimiento del precio público son dos. -/
example : formasDeEstablecerElPrecioPublico.length = 2 := by decide

/-- [LTPP 26.2] La memoria que justifica las dos cosas es suficiente. -/
example : (MemoriaEconomicoFinanciera.mk true true).EsSuficiente = true := by decide

/-- [LTPP 26.2] Sin justificar el grado de cobertura de los costes no es suficiente. -/
example : (MemoriaEconomicoFinanciera.mk true false).EsSuficiente = false := by decide

/-- [LTPP 27.2] El precio público se exige desde el inicio de la prestación. -/
example : momentoDeExigibilidadDelPrecioPublico = .desdeElInicioDeLaPrestacion := by decide

/-- [LTPP 21] [LTPP 27.3] Los medios de pago de la tasa y del precio público coinciden. -/
example : mediosDePagoDelPrecioPublico = mediosDePagoDeLaTasa := by decide

/-- [LTPP 27.4] El depósito parcial es admisible. -/
example : (DepositoDelPrecioPublico.mk true (euros 100) (euros 50)).EsAdmisible = true := by decide

/-- [LTPP 27.4] El depósito no puede pasar del importe total del precio público. -/
example : (DepositoDelPrecioPublico.mk true (euros 100) 10001).EsAdmisible = false := by decide

/-- [LTPP 27.4] Si no se exige depósito, no hay importe que limitar. -/
example : (DepositoDelPrecioPublico.mk false (euros 100) 10001).EsAdmisible = true := by decide

/-- [LTPP 27.5] En un espectáculo suspendido sin causa imputable y con canje posible, procede el
canje. -/
example : (DevolucionDelPrecioPublico.mk true true true).ProcedeElCanje = true := by decide

/-- [LTPP 27.5] Sin canje posible, procede la devolución del importe. -/
example : (DevolucionDelPrecioPublico.mk true true false).ProcedeLaDevolucion = true := by decide

/-- [LTPP 27.5] Si la causa es imputable al obligado, no hay canje ni devolución. -/
example : (DevolucionDelPrecioPublico.mk false true true).ProcedeLaDevolucion = false := by decide

/-- [LTPP 27.6] La deuda firme y no pagada se exige por el procedimiento de apremio. -/
example : SeExigePorViaDeApremio true = true := by decide

/-- [LTPP 27.6] La deuda ya pagada no va a apremio. -/
example : SeExigePorViaDeApremio false = false := by decide

/-- [LTPP 27.1] Quien percibe el precio público lo administra y cobra. -/
example : AdministraYCobraElPrecioPublico true = true := by decide

/-- [LTPP 27.7] La remisión a la Ley General Presupuestaria es general. -/
example : RemiteALaLeyGeneralPresupuestaria false = true := by decide

/-- [LTPP 25.1] Por debajo del coste, la validez del precio público se reduce a la utilidad derivada
—cuando la hay— o a la excepción del apartado 2: no queda ningún otro parámetro. -/
theorem por_debajo_del_coste_solo_cabe_la_utilidad_o_la_excepcion (importe coste : Centimos)
    (utilidad : Option Centimos) (exc : ExcepcionDeLaCuantiaMinima) (h : importe < coste) :
    PrecioPublico.EsValido
        { importe := importe, coste := coste, utilidadDerivada := utilidad, excepcion := exc } =
      (CubreLaUtilidadDerivada importe utilidad || ExcepcionDeLaCuantiaMinima.Procede exc) := by
  unfold PrecioPublico.EsValido CubreElCoste
  rw [decide_eq_false (Nat.not_le.mpr h)]
  rfl

/-- [LTPP 25.1] Cubrir el coste basta para que el precio público sea válido, sin utilidad derivada y sin
excepción. -/
theorem cubrir_el_coste_basta (importe coste : Centimos) (c : Criterios) (h : coste ≤ importe) :
    PrecioPublico.EsValido { importe := importe, coste := coste } c = true := by
  simp [PrecioPublico.EsValido, CubreElCoste, decide_eq_true h]

/-- [LTPP 25.2] Sin las dos condiciones del apartado 2 no hay precio rebajado: la excepción incompleta
deja el precio por debajo del coste sin cobertura. -/
theorem la_excepcion_incompleta_no_sostiene_el_precio (importe coste : Centimos)
    (razones prevision : Bool) (h : importe < coste) (hi : (razones && prevision) = false) :
    PrecioPublico.EsValido
        { importe := importe, coste := coste
          excepcion := ExcepcionDeLaCuantiaMinima.mk razones prevision } = false := by
  unfold PrecioPublico.EsValido CubreElCoste ExcepcionDeLaCuantiaMinima.Procede
    CubreLaUtilidadDerivada
  rw [decide_eq_false (Nat.not_le.mpr h)]
  simp [hi]

/-- [LTPP 27.4] Un depósito admisible y exigido nunca excede el importe total del precio público. -/
theorem el_deposito_exigido_no_excede_el_importe (d : DepositoDelPrecioPublico)
    (h1 : d.seExige = true) (h2 : d.EsAdmisible = true) :
    d.importeDepositado ≤ d.importeTotal := by
  unfold DepositoDelPrecioPublico.EsAdmisible at h2
  rw [h1] at h2
  simpa using of_decide_eq_true h2

/-- [LTPP 27.4] Sin depósito exigido no hay límite que comprobar: el importe depositado puede ser
cualquiera sin que la exigencia sea inadmisible. -/
theorem sin_deposito_exigido_no_hay_limite (total depositado : Centimos) :
    (DepositoDelPrecioPublico.mk false total depositado).EsAdmisible = true := by
  unfold DepositoDelPrecioPublico.EsAdmisible
  rfl

/-- [LTPP 27.5] El canje exige que la falta de prestación no sea imputable al obligado al pago. -/
theorem sin_causa_no_imputable_no_hay_canje (e c : Bool) :
    (DevolucionDelPrecioPublico.mk false e c).ProcedeElCanje = false := by
  simp [DevolucionDelPrecioPublico.ProcedeElCanje]

/-- [LTPP 27.5] La devolución no depende de que se trate de un espectáculo: el canje es la alternativa
del espectáculo y no su condición. -/
theorem la_devolucion_no_depende_del_espectaculo (e c : Bool) :
    (DevolucionDelPrecioPublico.mk true e c).ProcedeLaDevolucion = true := rfl

/-- [LTPP 26.1] Las dos vías de establecimiento del precio público no pasan por la ley: ninguna exige
reserva de ley. -/
theorem el_precio_publico_no_exige_ley :
    ExigeLeyParaSuEstablecimiento false = false := rfl

end LeyEspanola.Pruebas.AdversarialesCatastroYTasas
