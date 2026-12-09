import LeyEspanola.IS.BaseImponibleYGastos
import LeyEspanola.IS.GestionYRetenciones

/-!
# Reglamento del Impuesto sobre Sociedades

Real Decreto 634/2015, de 10 de julio, por el que se aprueba el **Reglamento del Impuesto sobre
Sociedades** (RIS), texto consolidado de `fuentes/es/BOE-A-2015-7771.md` (BOE-A-2015-7771, última
actualización 2026-05-29). Se formalizan los cuatro bloques del reglamento que tienen reglas
comprobables:

* **Amortizaciones** (título I, capítulo II, arts. 3 a 7): los métodos del art. 12.1 de la Ley del
  Impuesto cuya aplicación hace efectiva la depreciación ([RIS 3.1]); el importe amortizable con la
  exclusión del valor residual y del valor del suelo de las edificaciones, el prorrateo por valores
  catastrales y el criterio del valor normal de mercado probado ([RIS 3.2]); el inicio de la
  amortización y la vida útil ([RIS 3.3]); el coeficiente de imputación de las renovaciones,
  ampliaciones y mejoras, su tope del 100 por ciento y la continuidad del método, también en las
  revalorizaciones contables ([RIS 3.4], [RIS 3.5]) y en las fusiones, escisiones y aportaciones
  ([RIS 3.6]); el intervalo de coeficientes de la tabla y la imputación del exceso al período anterior
  ([RIS 4.1]); el coeficiente por turnos y la amortización de los elementos usados con el tope del
  doble y la antigüedad de diez años de los edificios ([RIS 4.2], [RIS 4.3]); el porcentaje constante
  con el barrido del último año y su exclusión de edificios, mobiliario y enseres ([RIS 5.1],
  [RIS 5.2], [RIS 5.3]); los números dígitos en sus dos órdenes de asignación y su exclusión
  ([RIS 6.1], [RIS 6.2], [RIS 6.3]); y el procedimiento de los planes de amortización, con los cinco
  datos de la solicitud, los quince días de alegaciones, los tres meses de resolución, el silencio
  positivo, el período en que surte efecto, la modificación y la extensión a otros elementos
  ([RIS 7.1] a [RIS 7.10]);

* **Operaciones vinculadas** (título I, capítulos V y VI, arts. 13 a 20): la información país por país,
  con quién está obligado a presentarla, las tres circunstancias de las letras a), b) y c) y las
  excepciones por designación o subrogación ([RIS 13.1]), su umbral de 750 millones de euros y sus
  nueve datos en euros ([RIS 14.1], [RIS 14.2], [RIS 14.3]) y el plazo de doce meses y la comunicación
  previa ([RIS 13.1]); la documentación específica, con la del grupo y la del contribuyente
  ([RIS 13.2]), los supuestos excluidos —grupo de consolidación fiscal, agrupaciones y uniones
  temporales, ofertas públicas y operaciones que no superan 250.000 euros— ([RIS 13.3]), el deber de
  informar en la declaración ([RIS 13.4]), los bloques de la documentación del grupo y su exclusión por
  debajo de 45 millones de euros ([RIS 15.1], [RIS 15.2]) con la clasificación de sus piezas en
  conjuntos de datos y datos ([RIS 15.3]), los bloques y el contenido simplificado de la del
  contribuyente —que dispensa de los comparables a las entidades del art. 101 de la Ley— ([RIS 16.1],
  [RIS 16.2], [RIS 16.3], [RIS 16.4]), las cinco operaciones que no admiten el contenido simplificado y
  la dispensa del análisis de comparabilidad ([RIS 16.5]) y la clasificación de sus piezas ([RIS 16.6]);
  el análisis de comparabilidad, con las cinco circunstancias, el análisis en conjunto, la
  equiparación por ausencia de diferencias o por ajustes, los factores de elección del método y las
  medidas estadísticas ([RIS 17.1] a [RIS 17.7]); los acuerdos de reparto de costes ([RIS 18]); la
  comprobación con acta distinta y liquidación provisional, la personación de las demás vinculadas y la
  regularización de oficio ([RIS 19.1], [RIS 19.2], [RIS 19.3]); y la restitución patrimonial
  ([RIS 20.1], [RIS 20.2]);

* **Retenciones e ingresos a cuenta** (título IV, capítulo II, arts. 60 a 68): las siete rentas sujetas
  ([RIS 60.1]), los contratos mixtos y las rentas en especie ([RIS 60.2], [RIS 60.3]); los veintisiete
  supuestos de excepción de las letras a) a z) y las reglas que desplazan la excepción —entidades de
  crédito con contratos de cuenta, intereses y rendimientos de los títulos de la cartera de valores de
  esas entidades, premios de hasta 300 euros, los cuatro supuestos numerados del arrendamiento de
  inmuebles urbanos, entidades exentas y dividendos del art. 21 de la Ley— ([RIS 61]); los sujetos obligados,
  la simple mediación de pago, los premios y el retenedor en cada supuesto de activos financieros
  ([RIS 62.1] a [RIS 62.8]) y la subsistencia del deber de ingreso ([RIS 62.9]); la calificación de los
  activos financieros y los requisitos de acreditación, certificación por triplicado, abstención,
  depósito judicial, duplicado y subrogación ([RIS 63.1] a [RIS 63.9]); las bases de cálculo, con el
  Impuesto sobre el Valor Añadido excluido del arrendamiento, la diferencia de los activos financieros,
  el criterio de antigüedad de las instituciones de inversión colectiva, el 20 por ciento del valor de
  mercado en especie, la contraprestación imputable, el ajuste secundario y la cuantía del art. 17.6 de
  la Ley ([RIS 64.1] a [RIS 64.8]); el nacimiento de la obligación ([RIS 65.1] a [RIS 65.3]); los
  porcentajes del 19, 9,5 de Ceuta y Melilla, 24 y 20 por ciento ([RIS 66.a), RIS 66.b), RIS 66.c)]), el
  importe ([RIS 67]) y los plazos y obligaciones formales del retenedor ([RIS 68.1] a [RIS 68.4]);

* **Gestión censal y regímenes especiales** (título III, capítulos I a III, arts. 46 a 49, y título IV,
  capítulo I, arts. 57 a 59 bis): la relación de socios de las agrupaciones de interés económico con sus
  ocho conceptos, la notificación individual, las menciones de la memoria con las tres reservas, su
  subsistencia mientras existan y su extensión a las entidades sucesivas y a las uniones temporales
  ([RIS 46.1] a [RIS 46.6]); la comunicación de la opción por la consolidación fiscal y el número de
  grupo ([RIS 47.1], [RIS 47.2]); la comunicación de las operaciones de reestructuración, con quién la
  efectúa, el plazo de tres meses y su destino ([RIS 48.1], [RIS 48.2], [RIS 48.3]) y su contenido
  ([RIS 49]); el índice de entidades, el destino de las modificaciones censales y la rehabilitación con
  cancelación de la nota marginal ([RIS 57.1], [RIS 57.2], [RIS 57.3]); la devolución por transferencia
  ([RIS 58]); la colaboración social y sus cinco aspectos ([RIS 59.1], [RIS 59.2]); y la autoliquidación
  rectificativa, con su vía según el motivo, el plazo de presentación, el régimen de cada resultado, el
  plazo de seis meses para devolver, la exclusión de lo ya regularizado y las rectificativas
  individuales de los grupos fiscales ([RIS 59bis.1] a [RIS 59bis.6]).

El art. 59 bis se cita como `[RIS 59bis.N]`.

Criterios interpretativos: el módulo define `Criterios` con las cuatro bifurcaciones que el texto no
resuelve —el coeficiente de la mejora del art. 3.4, el alcance del umbral de 45 millones en el art. 16.4,
la exclusión operación por operación del contenido simplificado en el art. 16.5 y el alcance de la
excepción de los premios de 300 euros sobre el ingreso a cuenta del art. 60.3—, cada una con su caso y su
fuente. Las definiciones afectadas los reciben con un valor por defecto.

Simplificaciones:
* Se reutiliza el vocabulario de los módulos de la Ley del Impuesto (`IS/Tipos` para importes en céntimos,
  puntos básicos y fechas, `IS/BaseImponibleYGastos` para las vías del art. 12.1, el porcentaje constante
  y la suma de dígitos, e `IS/GestionYRetenciones` para la aritmética de calendario): el reglamento
  desarrolla esas mismas magnitudes y no las redefine.
* Los importes se llevan en céntimos y los porcentajes en puntos básicos, de modo que las comprobaciones
  se hacen con aritmética entera exacta y truncamiento al céntimo inferior.
  Caso: una retención del 19 por ciento sobre 10.000 euros da 1.900 euros exactos; sobre 10.001 euros da
  1.900,19 euros.
  Fuente: art. 67 RIS, que ordena aplicar el porcentaje a la base de cálculo.
* Los artículos del reglamento que fijan una competencia orgánica se dejan fuera de la formalización: la
  estructura de la Agencia Estatal de Administración Tributaria no está en el texto.

No formalizado:
- [RIS 7.11] no formalizado: el órgano competente para instruir y resolver el expediente del plan es el de
  la Agencia Estatal de Administración Tributaria que corresponda según sus normas de estructura orgánica,
  que el reglamento no reproduce; no hay regla comprobable sobre datos del contribuyente.
- [RIS 47.3] no formalizado: la competencia para la comprobación e investigación de las entidades de los
  grupos fiscales se remite igualmente a la estructura orgánica de la Agencia.
- [RIS 59.3] no formalizado: el deber de proporcionar la asistencia técnica necesaria para la colaboración
  social es un mandato de medios sin condición ni resultado comprobable.
- [RIS 59.4] no formalizado: los supuestos y condiciones en que las entidades con acuerdo pueden presentar
  declaraciones telemáticas en representación de terceros se establecen por Orden del Ministro, que aquí
  no se reproduce.
- [RIS 68.5] no formalizado: los modelos de declaración, los datos exigibles y la forma y lugar del ingreso
  los determina el Ministro de Hacienda; el reglamento no los fija.
- [RIS 68.6] no formalizado: la forma, el lugar y el plazo del ingreso del pago a cuenta del art. 62.6.e)
  se remiten al Ministro de Hacienda.
- [RIS 1] no formalizado: la aprobación de criterios de imputación temporal distintos del devengo exige
  solicitud y autorización caso por caso, sin umbral ni plazo legal que comprobar.
- [RIS 2] no formalizado: designa el órgano competente para autorizar esos criterios; es una regla
  orgánica.
- [RIS 8] [RIS 9] [RIS 10] [RIS 11] [RIS 12] no formalizados: el reglamento desarrolla con fórmulas
  contables (cobertura del riesgo de crédito, planes de gastos medioambientales y de las comunidades de
  montes vecinales) que remiten a la contabilidad de las entidades y a los planes que se aprueban en cada
  procedimiento; el art. 12 designa, además, el órgano competente.
- [RIS 20] no formalizado en parte: se formaliza el efecto de la restitución patrimonial; el tratamiento
  fiscal de las rentas puestas de manifiesto es el del art. 18.11 de la Ley del Impuesto.
- [RIS 21] a [RIS 45] no formalizados: los acuerdos previos de valoración, la valoración de gastos de
  investigación y de intangibles, los límites de las ayudas y las reglas de los regímenes especiales de
  los arts. 45 y siguientes son procedimientos con plazos y órganos propios; quedan fuera del encargo.
- [RIS 50] a [RIS 56] no formalizados: las comunicaciones del régimen de arrendamiento financiero, de las
  entidades de tenencia de valores extranjeros, del régimen de entidades navieras y de los partidos
  políticos siguen el mismo esquema de comunicación y se remiten a los modelos y a la estructura de la
  Agencia.
- [RIS 69] no formalizado: regula el procedimiento de compensación y abono de los créditos exigibles por
  activos por impuesto diferido, con plazos y órganos propios que el módulo no cubre.
- [RIS DA] [RIS DT1] a [RIS DT5] [RIS DF1] [RIS DF2] no formalizadas: la disposición adicional contiene la
  habilitación para el desarrollo reglamentario, las transitorias el derecho transitorio de las entidades
  acogidas a regímenes anteriores y las finales primeras la modificación del Reglamento de Procedimientos
  amistosos y el título competencial; ninguna fija un umbral o un plazo propio de este reglamento. La
  disposición final tercera se formaliza al final del módulo ([RIS DF3]).
- [RIS 60.1.g)] [RIS 62.6] [RIS 62.7] no formalizados en parte: se formaliza el supuesto y el sujeto
  obligado; el importe de la reducción de capital y de la prima de emisión se remite al art. 17.6 de la Ley
  del Impuesto y se toma como dato ([RIS 64.8]).

/-! ## Propuestas para el núcleo -/

La aritmética de calendario que usa este módulo (`diasDelMes`, `diaSiguiente`, `sumarDias`, `sumarMeses` y
`sumarAnios`) vive en `IS/GestionYRetenciones.lean` y también la necesitan los módulos del Impuesto sobre
la Renta de las Personas Físicas y del Impuesto sobre la Renta de no Residentes: proponemos moverla a
`Nucleo/Calendario.lean` (o a `IS/Tipos`) y que la importen los módulos que hoy la repiten. Los importes,
los puntos básicos y las fechas de `IS/Tipos` ya se comparten con esos módulos.
-/


namespace LeyEspanola.RIS

open LeyEspanola.IS

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 3.4: el coeficiente de la renovación, ampliación o mejora resulta de dividir la
  amortización contabilizada del elemento en cada período impositivo, en la medida en que corresponda
  a depreciación efectiva, entre su valor contable al inicio de ese período. `true` = se toma el
  coeficiente del período impositivo en que se realizó la inversión y se aplica durante los períodos
  que resten (adoptado); `false` = se recalcula el coeficiente en cada período restante.
  Caso: un elemento con un coeficiente del 25 por ciento en el año de la mejora y del 10 por ciento
  en el siguiente; una mejora de 10.000 euros se imputa a 2.500 euros en el primer caso y a 2.500 más
  1.000 en el segundo.
  Fuente: art. 3.4 RIS (BOE-A-2015-7771): «se imputará a cada período impositivo el resultado de
  aplicar al importe de las renovaciones, ampliaciones o mejoras el coeficiente resultante de dividir
  la amortización contabilizada del elemento patrimonial practicada en cada período impositivo (...)
  entre el valor contable que dicho elemento patrimonial tenía al inicio del período impositivo en el
  que se realizaron las operaciones». -/
  elCoeficienteDeLaMejoraSeFijaEnElPeriodoDeLaInversion : Bool := true
  /-- Art. 16.4: la documentación específica simplificada se reserva a «personas o entidades
  vinculadas cuyo importe neto de la cifra de negocios (...) sea inferior a 45 millones de euros».
  `true` = el umbral se exige a las dos partes de la operación (adoptado); `false` = basta con que
  esté por debajo el contribuyente que documenta.
  Caso: un contribuyente con 30 millones de euros de cifra de negocios opera con una vinculada de 200
  millones: con `true` la documentación es la general; con `false`, la simplificada.
  Fuente: art. 16.4 RIS, que usa el plural «personas o entidades vinculadas» y remite al art. 101 de
  la Ley del Impuesto para definir la cifra de negocios. -/
  elUmbralDe45MillonesSeExigeALasDosPartes : Bool := true
  /-- Art. 16.5: el contenido simplificado «no resultará de aplicación» a las operaciones de las
  letras a) a e). `true` = la exclusión opera operación por operación, de modo que el resto se
  documenta de forma simplificada (adoptado); `false` = si el contribuyente realiza alguna de esas
  operaciones, toda su documentación específica ha de ser la general.
  Caso: un contribuyente con 10 millones de euros de cifra de negocios que transmite un inmueble y
  presta servicios a la misma vinculada: con `true` documenta la transmisión con el contenido general
  y los servicios de forma simplificada; con `false`, las dos con el contenido general.
  Fuente: art. 16.5 RIS, que enumera «las siguientes operaciones» y no el supuesto de la entidad. -/
  laExclusionDelContenidoSimplificadoEsPorOperacion : Bool := true
  /-- Art. 61.r) exime de retención los premios que no superen 300 euros, mientras que el art. 60.3
  obliga al ingreso a cuenta cuando las rentas se satisfacen en especie. `true` = la excepción
  alcanza también al ingreso a cuenta (adoptado); `false` = solo a la retención dineraria.
  Caso: un premio en especie de 200 euros: con `true` no hay ingreso a cuenta; con `false`, el pagador
  ingresa el 19 por ciento de su valor de mercado.
  Fuente: art. 61 RIS, cuyo encabezado es «No existirá obligación de retener ni de ingresar a
  cuenta», y art. 60.3 RIS. -/
  laExcepcionDeLosPremiosDe300EurosAlcanzaAlIngresoACuenta : Bool := true
  deriving Repr, DecidableEq

/-! ## Título I, capítulo II. Amortizaciones (arts. 3 a 7) -/

/-! Los métodos del apartado 1 del artículo 12 de la Ley del Impuesto que hacen efectiva la
depreciación del inmovilizado material, intangible y de las inversiones inmobiliarias. El tipo de esas
vías ya está formalizado en el módulo de la Ley (`IS/BaseImponibleYGastos`), que se abre aquí para no
repetirlo. -/

section ViaDeLaLey

open LeyEspanola.IS.BaseImponibleYGastos

/-- [RIS 3.1] Vías del apartado 1 del artículo 12 de la Ley: la tabla lineal, el porcentaje constante,
los números dígitos, el plan aceptado por la Administración y el importe justificado por el
contribuyente. -/
def metodosDelArticulo12 : List DepreciacionEfectiva :=
  [.tablaLineal, .porcentajeConstante, .numerosDigitos, .planAceptado, .justificacionDelImporte]

/-- [RIS 3.1] La depreciación es efectiva cuando resulta de aplicar alguno de los métodos del apartado
1 del artículo 12 de la Ley del Impuesto. -/
def depreciacionEsEfectiva (via : DepreciacionEfectiva) : Bool :=
  decide (via ∈ metodosDelArticulo12)

example : depreciacionEsEfectiva .tablaLineal = true := by decide
example : depreciacionEsEfectiva .numerosDigitos = true := by decide
example : depreciacionEsEfectiva .planAceptado = true := by decide
example : depreciacionEsEfectiva .justificacionDelImporte = true := by decide

/-- [RIS 3.1] Los cinco métodos del apartado 1 del artículo 12 de la Ley hacen efectiva la
depreciación: la enumeración del reglamento no deja fuera ninguno. -/
theorem todoMetodoDelArticulo12HaceEfectivaLaDepreciacion (via : DepreciacionEfectiva) :
    depreciacionEsEfectiva via = true := by
  cases via <;> decide

end ViaDeLaLey

/-- [RIS 3.1] Métodos de amortización que el reglamento desarrolla: la tabla del art. 4, el porcentaje
constante del art. 5, los números dígitos del art. 6 y los planes del art. 7. -/
inductive MetodoDeAmortizacion where
  /-- [RIS 4] Coeficientes de la tabla de amortización de la Ley del Impuesto. -/
  | tablaLineal
  /-- [RIS 5] Porcentaje constante sobre el valor pendiente de amortización. -/
  | porcentajeConstante
  /-- [RIS 6] Números dígitos. -/
  | numerosDigitos
  /-- [RIS 7] Plan de amortización propuesto por el contribuyente. -/
  | planEspecial
  deriving Repr, DecidableEq

/-- [RIS 3.1] La tabla del art. 4 es la letra a) del art. 12.1 de la Ley, que hace efectiva la
depreciación. -/
def MetodoDeAmortizacion.esMetodoDeLaLey : MetodoDeAmortizacion → Bool
  | .tablaLineal => true
  | .porcentajeConstante => true
  | .numerosDigitos => true
  | .planEspecial => true

example : MetodoDeAmortizacion.tablaLineal.esMetodoDeLaLey = true := by decide
example : MetodoDeAmortizacion.planEspecial.esMetodoDeLaLey = true := by decide

/-- [RIS 3.1] Cualquier método que desarrolla el reglamento es una de las vías del art. 12.1 de la
Ley del Impuesto y, por tanto, hace efectiva la depreciación. -/
theorem todoMetodoDelReglamentoHaceEfectivaLaDepreciacion (m : MetodoDeAmortizacion) :
    m.esMetodoDeLaLey = true := by
  cases m <;> decide

/-- [RIS 3.2] Importe amortizable de un elemento: el precio de adquisición o coste de producción,
excluido el valor residual. -/
def importeAmortizable (precio valorResidual : Centimos) : Centimos :=
  precio - valorResidual

example : importeAmortizable (euros 10000) (euros 1000) = euros 9000 := by decide
example : importeAmortizable (euros 10000) 0 = euros 10000 := by decide
example : importeAmortizable (euros 1000) (euros 2000) = 0 := by decide

/-- [RIS 3.2] El importe amortizable nunca excede del precio de adquisición. -/
theorem elImporteAmortizableNoExcedeElPrecio (precio valorResidual : Centimos) :
    importeAmortizable precio valorResidual ≤ precio :=
  Nat.sub_le precio valorResidual

/-- [RIS 3.2] Parte del precio de adquisición de una edificación que corresponde al suelo por
prorrateo entre los valores catastrales del suelo y de la construcción en el año de adquisición. Si
los dos valores catastrales son cero no hay prorrateo posible y el suelo no se minora. -/
def valorDelSueloPorProrrateo (precio valorCatastralSuelo valorCatastralConstruccion : Centimos) :
    Centimos :=
  if valorCatastralSuelo + valorCatastralConstruccion = 0 then 0
  else precio * valorCatastralSuelo / (valorCatastralSuelo + valorCatastralConstruccion)

/-- [RIS 3.2] Parte amortizable de una edificación: el precio de adquisición menos el valor del suelo,
excluidos los costes de rehabilitación, y menos el valor residual. -/
def importeAmortizableDeUnaEdificacion (precio valorSuelo valorResidual : Centimos) : Centimos :=
  precio - valorSuelo - valorResidual

example : valorDelSueloPorProrrateo (euros 300000) (euros 100000) (euros 200000) = euros 100000 := by
  decide
example : valorDelSueloPorProrrateo (euros 300000) (euros 100000) (euros 100000) = euros 150000 := by
  decide
example : valorDelSueloPorProrrateo (euros 300000) 0 0 = 0 := by decide
example : importeAmortizableDeUnaEdificacion (euros 300000) (euros 100000) (euros 20000) =
    euros 180000 := by decide

/-- [RIS 3.2] La parte del precio que se prorratea al suelo no excede del precio de adquisición. -/
theorem elSueloProrrateadoNoExcedeElPrecio (precio valorCatastralSuelo valorCatastralConstruccion :
    Centimos) :
    valorDelSueloPorProrrateo precio valorCatastralSuelo valorCatastralConstruccion ≤ precio := by
  unfold valorDelSueloPorProrrateo
  split
  · exact Nat.zero_le precio
  · next h =>
    exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm precio valorCatastralSuelo]
      exact Nat.mul_le_mul_right precio (Nat.le_add_right _ _))

/-- [RIS 3.2] Criterio con el que se determina la parte del precio de adquisición de una edificación
que corresponde al suelo. -/
inductive CriterioDelSuelo where
  /-- Se conoce el valor del suelo. -/
  | valorConocido
  /-- No se conoce: se prorratea el precio entre los valores catastrales del suelo y de la
  construcción en el año de adquisición. -/
  | prorrateoCatastral
  /-- El contribuyente usa un criterio distinto, probando que se funda en el valor normal de mercado
  del suelo y de la construcción en el año de adquisición. -/
  | valorNormalDeMercadoProbado
  deriving Repr, DecidableEq

/-- [RIS 3.2] Valor del suelo que se resta del precio de adquisición: el conocido, el prorrateado por
valores catastrales cuando no se conoce, o el que resulte del criterio probado por el contribuyente. -/
def valorDelSuelo (criterio : CriterioDelSuelo) (valorConocido valorProrrateado
    valorDeMercadoProbado : Centimos) : Centimos :=
  match criterio with
  | .valorConocido => valorConocido
  | .prorrateoCatastral => valorProrrateado
  | .valorNormalDeMercadoProbado => valorDeMercadoProbado

example : valorDelSuelo .valorConocido (euros 100000) 0 0 = euros 100000 := by decide
example : valorDelSuelo .prorrateoCatastral 0 (euros 120000) 0 = euros 120000 := by decide
example : valorDelSuelo .valorNormalDeMercadoProbado 0 0 (euros 130000) = euros 130000 := by decide

/-- [RIS 3.2] El criterio del valor normal de mercado sólo puede usarse si el contribuyente lo prueba;
en tal caso sustituye al prorrateo catastral. -/
theorem elValorDeMercadoProbadoSustituyeAlProrrateo (a b c : Centimos) :
    valorDelSuelo .valorNormalDeMercadoProbado a b c = c := rfl

/-- [RIS 3.3] Momento en que empieza a amortizarse cada elemento. -/
inductive InicioDeLaAmortizacion where
  /-- Los elementos del inmovilizado material y las inversiones inmobiliarias, desde su puesta en
  condiciones de funcionamiento. -/
  | puestaEnCondicionesDeFuncionamiento
  /-- Los del inmovilizado intangible, desde el momento en que están en condiciones de producir
  ingresos. -/
  | enCondicionesDeProducirIngresos
  deriving Repr, DecidableEq

/-- [RIS 3.3] El inmovilizado intangible empieza a amortizarse cuando está en condiciones de producir
ingresos; el material y las inversiones inmobiliarias, cuando se ponen en condiciones de
funcionamiento. -/
def inicioDeLaAmortizacion (esIntangible : Bool) : InicioDeLaAmortizacion :=
  if esIntangible then .enCondicionesDeProducirIngresos else .puestaEnCondicionesDeFuncionamiento

example : inicioDeLaAmortizacion true = .enCondicionesDeProducirIngresos := by decide
example : inicioDeLaAmortizacion false = .puestaEnCondicionesDeFuncionamiento := by decide

/-- [RIS 3.3] Un elemento material no empieza a amortizarse por estar en condiciones de producir
ingresos: su hito es la puesta en condiciones de funcionamiento. -/
theorem elMaterialSeAmortizaDesdeSuPuestaEnFuncionamiento :
    inicioDeLaAmortizacion false ≠ .enCondicionesDeProducirIngresos := by
  decide

/-- [RIS 3.3] El elemento se amortiza dentro del período de su vida útil. -/
def seAmortizaDentroDeLaVidaUtil (anios vidaUtil : Nat) : Bool :=
  anios ≤ vidaUtil

example : seAmortizaDentroDeLaVidaUtil 10 10 = true := by decide
example : seAmortizaDentroDeLaVidaUtil 11 10 = false := by decide

/-- [RIS 3.3] Una amortización que se prolonga más allá de la vida útil no se hace dentro del período
de vida útil del elemento. -/
theorem laAmortizacionNoExcedeLaVidaUtil (anios vidaUtil : Nat) (h : vidaUtil < anios) :
    seAmortizaDentroDeLaVidaUtil anios vidaUtil = false :=
  decide_eq_false (Nat.not_le.mpr h)

/-- [RIS 3.4] Coeficiente de imputación de las renovaciones, ampliaciones o mejoras, en puntos básicos:
la amortización contabilizada del elemento en el período impositivo, en la medida en que corresponda a
depreciación efectiva, dividida entre el valor contable del elemento al inicio de ese período. -/
def coeficienteDeLaMejora (amortizacionContabilizada valorContableAlInicio : Centimos) :
    PuntosBasicos :=
  if valorContableAlInicio = 0 then 0
  else amortizacionContabilizada * 10000 / valorContableAlInicio

/-- [RIS 3.4] Importe de la mejora que se imputa a cada período impositivo que reste: el coeficiente
por el importe de la renovación, ampliación o mejora. -/
def importeDeLaMejoraAImputar (importe : Centimos) (coeficiente : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos importe coeficiente

example : coeficienteDeLaMejora (euros 25000) (euros 100000) = 2500 := by decide
example : coeficienteDeLaMejora (euros 100000) (euros 100000) = 10000 := by decide
example : coeficienteDeLaMejora (euros 1000) 0 = 0 := by decide
example : importeDeLaMejoraAImputar (euros 10000) 2500 = euros 2500 := by decide
example : importeDeLaMejoraAImputar (euros 10000) 10000 = euros 10000 := by decide

/-- [RIS 3.4] El coeficiente de la mejora no excede del 100 por ciento: la amortización contabilizada
que corresponde a depreciación efectiva no puede superar el valor contable del elemento. -/
theorem elCoeficienteDeLaMejoraNoExcedeDelCien (amortizacionContabilizada valorContableAlInicio :
    Centimos) (h : amortizacionContabilizada ≤ valorContableAlInicio) :
    coeficienteDeLaMejora amortizacionContabilizada valorContableAlInicio ≤ 10000 := by
  unfold coeficienteDeLaMejora
  split
  · exact Nat.zero_le 10000
  · next hv =>
    have hv0 : 0 < valorContableAlInicio := Nat.pos_of_ne_zero hv
    have h1 : amortizacionContabilizada * 10000 ≤ valorContableAlInicio * 10000 :=
      Nat.mul_le_mul_right 10000 h
    have h2 : amortizacionContabilizada * 10000 / valorContableAlInicio ≤
        valorContableAlInicio * 10000 / valorContableAlInicio := Nat.div_le_div_right h1
    have h3 : valorContableAlInicio * 10000 / valorContableAlInicio = 10000 := by
      rw [Nat.mul_comm]
      exact Nat.mul_div_cancel 10000 hv0
    rw [h3] at h2
    exact h2

/-- [RIS 3.4] [Criterios] Coeficiente que se aplica a la mejora en cada uno de los períodos impositivos que
restan de vida útil: con la lectura adoptada es siempre el del período en que se realizó la inversión, y con la
alternativa se recalcula con el de cada período restante. -/
def coeficienteDeLaMejoraEnCadaPeriodo (delPeriodoDeLaInversion delPeriodoQueResta : PuntosBasicos)
    (c : Criterios := {}) : PuntosBasicos :=
  if c.elCoeficienteDeLaMejoraSeFijaEnElPeriodoDeLaInversion then delPeriodoDeLaInversion
  else delPeriodoQueResta

example : coeficienteDeLaMejoraEnCadaPeriodo 2500 1000 = 2500 := by decide
example : coeficienteDeLaMejoraEnCadaPeriodo 2500 1000
    { elCoeficienteDeLaMejoraSeFijaEnElPeriodoDeLaInversion := false } = 1000 := by decide

/-- [RIS 3.4] La lectura adoptada imputa la mejora con el mismo coeficiente en todos los períodos que restan, sea
cual sea el de esos períodos. -/
theorem conLaLecturaAdoptadaElCoeficienteEsElDeLaInversion (a b : PuntosBasicos) :
    coeficienteDeLaMejoraEnCadaPeriodo a b = a := by
  simp [coeficienteDeLaMejoraEnCadaPeriodo]

/-- [RIS 3.4] La mejora nunca se imputa por más de su propio importe. -/
theorem laMejoraNoSeImputaPorMasDeSuImporte (importe amortizacionContabilizada
    valorContableAlInicio : Centimos) (h : amortizacionContabilizada ≤ valorContableAlInicio) :
    importeDeLaMejoraAImputar importe
        (coeficienteDeLaMejora amortizacionContabilizada valorContableAlInicio) ≤ importe :=
  aplicarPuntosBasicos_le_importe importe _
    (elCoeficienteDeLaMejoraNoExcedeDelCien amortizacionContabilizada valorContableAlInicio h)

/-- [RIS 3.4] [RIS 3.5] El elemento objeto de la mejora sigue amortizándose según el método que venía
aplicando, también cuando la operación consiste en una revalorización contable exigida por normas
legales o reglamentarias que obliguen a incluir su importe en el resultado contable. -/
def metodoTrasLaMejora (m : MetodoDeAmortizacion) : MetodoDeAmortizacion :=
  m

example : metodoTrasLaMejora .tablaLineal = .tablaLineal := by decide
example : metodoTrasLaMejora .numerosDigitos = .numerosDigitos := by decide

/-- [RIS 3.4] [RIS 3.5] Ni la mejora ni la revalorización contable alteran el método de amortización
del elemento: se sigue el que se venía aplicando. -/
theorem elMetodoNoCambiaPorLaMejora (m : MetodoDeAmortizacion) : metodoTrasLaMejora m = m := rfl

/-- [RIS 3.6] Método que se prosigue para cada elemento patrimonial adquirido en una fusión, escisión,
total o parcial, o aportación: el que estaba sujeto, salvo que el contribuyente prefiera aplicar el
suyo. -/
def metodoQueSeProsigue (elDelElemento elPropio : MetodoDeAmortizacion) (prefiereElPropio : Bool) :
    MetodoDeAmortizacion :=
  if prefiereElPropio then elPropio else elDelElemento

example : metodoQueSeProsigue .tablaLineal .numerosDigitos false = .tablaLineal := by decide
example : metodoQueSeProsigue .tablaLineal .numerosDigitos true = .numerosDigitos := by decide

/-- [RIS 3.6] Quien no opta por su propio método prosigue el del elemento adquirido. -/
theorem sinOpcionSeProsigueElMetodoDelElemento (a b : MetodoDeAmortizacion) :
    metodoQueSeProsigue a b false = a := by
  simp [metodoQueSeProsigue]

/-- [RIS 3.6] Quien opta por su propio método se aparta del que estaba sujeto el elemento adquirido. -/
theorem conOpcionSeAplicaElMetodoPropio (a b : MetodoDeAmortizacion) (h : a ≠ b) :
    metodoQueSeProsigue a b true ≠ a := by
  rw [show metodoQueSeProsigue a b true = b from by simp [metodoQueSeProsigue]]
  exact fun h' => h h'.symm

/-! ### Art. 4 — amortización según la tabla de amortización de la Ley del Impuesto -/

/-- [RIS 4.1] Coeficiente lineal, en puntos básicos, que se deriva del período máximo de amortización
de la tabla: cien partido por el período máximo. Es la letra b) del art. 4.1; el coeficiente lineal
máximo de la letra a) lo da la propia tabla y llega como dato. -/
def coeficienteDelPeriodoMaximo (periodoMaximo : Nat) : PuntosBasicos :=
  if periodoMaximo = 0 then 0 else 10000 / periodoMaximo

example : coeficienteDelPeriodoMaximo 5 = 2000 := by decide
example : coeficienteDelPeriodoMaximo 4 = 2500 := by decide
example : coeficienteDelPeriodoMaximo 18 = 555 := by decide
example : coeficienteDelPeriodoMaximo 0 = 0 := by decide

/-- [RIS 4.1] El coeficiente elegido ha de estar comprendido entre el que se deriva del período máximo
de la tabla (letra b) y el coeficiente de amortización lineal máximo (letra a), ambos inclusive, que
es lo que permite cualquier otro coeficiente comprendido entre los dos (letra c). -/
def coeficienteDeLaTablaEsValido (coeficienteMaximo coeficienteElegido periodoMaximo : Nat) : Bool :=
  coeficienteDelPeriodoMaximo periodoMaximo ≤ coeficienteElegido &&
    coeficienteElegido ≤ coeficienteMaximo

example : coeficienteDeLaTablaEsValido 2500 2000 5 = true := by decide
example : coeficienteDeLaTablaEsValido 2500 2500 5 = true := by decide
example : coeficienteDeLaTablaEsValido 2500 2250 5 = true := by decide
example : coeficienteDeLaTablaEsValido 2500 1999 5 = false := by decide
example : coeficienteDeLaTablaEsValido 2500 2501 5 = false := by decide

/-- [RIS 4.1] Cuando el coeficiente lineal máximo y el período máximo de la tabla son compatibles (cien
está por debajo de su producto), el coeficiente derivado del período máximo no supera al máximo y el
intervalo de coeficientes de la letra c) no está vacío. -/
theorem elIntervaloDeLaTablaNoEstaVacio (coeficienteMaximo periodoMaximo : Nat)
    (h : 10000 ≤ coeficienteMaximo * periodoMaximo) :
    coeficienteDelPeriodoMaximo periodoMaximo ≤ coeficienteMaximo := by
  unfold coeficienteDelPeriodoMaximo
  split
  · exact Nat.zero_le coeficienteMaximo
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact h)

/-- [RIS 4.1] Exceso de las amortizaciones contabilizadas en períodos impositivos posteriores que se
entiende imputado al período en que se amortizó por debajo del coeficiente derivado del período
máximo: lo contabilizado después menos lo que habría resultado de la letra a), topado por lo que
habría correspondido por la letra b) y no se amortizó entonces. -/
def excesoQueSeImputaAlPeriodoAnterior (amortizadoEnElPeriodo contabilizadoDespues
    porElCoeficienteMaximo porElCoeficienteDelPeriodoMaximo : Centimos) : Centimos :=
  minCentimos (contabilizadoDespues - porElCoeficienteMaximo)
    (porElCoeficienteDelPeriodoMaximo - amortizadoEnElPeriodo)

example : excesoQueSeImputaAlPeriodoAnterior (euros 1000) (euros 3000) (euros 1500) (euros 2000) =
    euros 1000 := by decide
example : excesoQueSeImputaAlPeriodoAnterior (euros 1000) (euros 2600) (euros 1500) (euros 2000) =
    euros 1000 := by decide

/-- [RIS 4.1] Lo que se imputa al período anterior nunca supera la diferencia entre lo que habría
correspondido por la letra b) y lo ya amortizado en aquel período: el exceso no sirve para amortizar
más de lo que la tabla permite. -/
theorem elExcesoImputableRespetaElLimiteDeLaLetraB (amortizadoEnElPeriodo contabilizadoDespues
    porElCoeficienteMaximo porElCoeficienteDelPeriodoMaximo : Centimos) :
    excesoQueSeImputaAlPeriodoAnterior amortizadoEnElPeriodo contabilizadoDespues
        porElCoeficienteMaximo porElCoeficienteDelPeriodoMaximo ≤
      porElCoeficienteDelPeriodoMaximo - amortizadoEnElPeriodo :=
  minCentimos_le_der _ _

/-- [RIS 4.2] Coeficiente aplicable a un elemento que se utiliza diariamente en más de un turno normal
de trabajo: el derivado del período máximo más el resultado de multiplicar la diferencia entre el
coeficiente lineal máximo y ese coeficiente por el cociente entre las horas diarias habitualmente
trabajadas y ocho horas. -/
def coeficientePorTurnos (coeficienteMaximo coeficienteDelPeriodoMaximo horasDiarias : Nat) : Nat :=
  coeficienteDelPeriodoMaximo +
    (coeficienteMaximo - coeficienteDelPeriodoMaximo) * horasDiarias / 8

example : coeficientePorTurnos 2500 2000 8 = 2500 := by decide
example : coeficientePorTurnos 2500 2000 16 = 3000 := by decide
example : coeficientePorTurnos 2500 2000 4 = 2250 := by decide

/-- [RIS 4.2] Procede el coeficiente por turnos cuando el elemento se usa diariamente en más de un
turno normal de trabajo, y no procede cuando por su naturaleza técnica debe utilizarse de forma
continuada. El dato del supuesto es el número de turnos, no la duración de la jornada: un turno único
no es «más de un turno normal de trabajo» aunque dure más de ocho horas.
Caso: una máquina que trabaja en un solo turno de diez horas diarias no aplica el coeficiente por
turnos y se amortiza con el coeficiente de la tabla; la misma máquina en dos turnos de ocho horas sí lo
aplica.
Fuente: art. 4.2 RIS (BOE-A-2015-7771): «Cuando un elemento patrimonial se utilice diariamente en más de
un turno normal de trabajo, podrá amortizarse en función del coeficiente formado por la suma de: (...)
b) el resultado de multiplicar la diferencia (...) por el cociente entre las horas diarias habitualmente
trabajadas y ocho horas». -/
def procedeElCoeficientePorTurnos (turnosDiarios : Nat)
    (debeUsarseDeFormaContinuadaPorSuNaturalezaTecnica : Bool) : Bool :=
  1 < turnosDiarios && !debeUsarseDeFormaContinuadaPorSuNaturalezaTecnica

example : procedeElCoeficientePorTurnos 2 false = true := by decide
example : procedeElCoeficientePorTurnos 1 false = false := by decide
example : procedeElCoeficientePorTurnos 3 true = false := by decide

/-- [RIS 4.2] Un turno único no activa el coeficiente por turnos, sea cual sea la naturaleza técnica del
elemento: la jornada larga de un solo turno no es el supuesto del precepto. -/
theorem unSoloTurnoNoProcedeElCoeficiente (continuada : Bool) :
    procedeElCoeficientePorTurnos 1 continuada = false := by
  cases continuada <;> decide

/-- [RIS 4.2] Con ocho horas diarias el coeficiente por turnos coincide con el coeficiente lineal
máximo de la tabla: el turno normal no permite amortizar más deprisa, sino como mucho lo que la tabla
ya autoriza. -/
theorem conOchoHorasElCoeficientePorTurnosEsElMaximo (coeficienteMaximo coeficienteDelPeriodoMaximo :
    Nat) (h : coeficienteDelPeriodoMaximo ≤ coeficienteMaximo) :
    coeficientePorTurnos coeficienteMaximo coeficienteDelPeriodoMaximo 8 = coeficienteMaximo := by
  unfold coeficientePorTurnos
  rw [Nat.mul_div_cancel _ (by decide : 0 < 8)]
  exact Nat.add_sub_of_le h

/-- [RIS 4.2] Con menos de ocho horas diarias el coeficiente por turnos no supera el máximo de la
tabla. -/
theorem conMenosDeOchoHorasNoSeSuperaElMaximo (coeficienteMaximo coeficienteDelPeriodoMaximo
    horasDiarias : Nat) (h1 : coeficienteDelPeriodoMaximo ≤ coeficienteMaximo)
    (h2 : horasDiarias ≤ 8) :
    coeficientePorTurnos coeficienteMaximo coeficienteDelPeriodoMaximo horasDiarias ≤
      coeficienteMaximo := by
  unfold coeficientePorTurnos
  have h3 : (coeficienteMaximo - coeficienteDelPeriodoMaximo) * horasDiarias / 8 ≤
      coeficienteMaximo - coeficienteDelPeriodoMaximo := by
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm (coeficienteMaximo - coeficienteDelPeriodoMaximo) horasDiarias]
    exact Nat.mul_le_mul_right (coeficienteMaximo - coeficienteDelPeriodoMaximo) h2
  calc coeficienteDelPeriodoMaximo +
        (coeficienteMaximo - coeficienteDelPeriodoMaximo) * horasDiarias / 8
      ≤ coeficienteDelPeriodoMaximo + (coeficienteMaximo - coeficienteDelPeriodoMaximo) :=
        Nat.add_le_add_left h3 _
    _ = coeficienteMaximo := Nat.add_sub_of_le h1

/-- [RIS 4.2] Con más de ocho horas diarias el coeficiente por turnos supera el máximo de la tabla, que
es lo que permite amortizar más deprisa. -/
theorem conMasDeOchoHorasSeSuperaElMaximo (coeficienteMaximo coeficienteDelPeriodoMaximo
    horasDiarias : Nat) (h1 : coeficienteDelPeriodoMaximo ≤ coeficienteMaximo)
    (h2 : 8 ≤ horasDiarias) :
    coeficienteMaximo ≤
      coeficientePorTurnos coeficienteMaximo coeficienteDelPeriodoMaximo horasDiarias := by
  unfold coeficientePorTurnos
  have h3 : coeficienteMaximo - coeficienteDelPeriodoMaximo ≤
      (coeficienteMaximo - coeficienteDelPeriodoMaximo) * horasDiarias / 8 := by
    rw [Nat.le_div_iff_mul_le (by decide : 0 < 8)]
    exact Nat.mul_le_mul_left _ h2
  calc coeficienteMaximo =
        coeficienteDelPeriodoMaximo + (coeficienteMaximo - coeficienteDelPeriodoMaximo) :=
        (Nat.add_sub_of_le h1).symm
    _ ≤ coeficienteDelPeriodoMaximo +
        (coeficienteMaximo - coeficienteDelPeriodoMaximo) * horasDiarias / 8 :=
        Nat.add_le_add_left h3 _

/-- [RIS 4.3] Amortización anual de un elemento adquirido usado: la letra a) topa la amortización sobre
el precio de adquisición en el doble de lo que resulta del coeficiente lineal máximo; conocidos los
precios originario y de adquisición, la letra b) toma el originario como base, y si la adquisición se
hizo dentro del grupo con un precio superior al originario, el límite es el coeficiente máximo sobre el
precio de adquisición. -/
def amortizacionDeElementoUsado (precioAdquisicion precioOriginario coeficienteMaximo : Centimos)
    (seConoceElPrecioOriginario enElMismoGrupo : Bool) : Centimos :=
  if seConoceElPrecioOriginario = true then
    if enElMismoGrupo = true && precioOriginario < precioAdquisicion then
      aplicarPuntosBasicos precioAdquisicion coeficienteMaximo
    else aplicarPuntosBasicos precioOriginario coeficienteMaximo
  else 2 * aplicarPuntosBasicos precioAdquisicion coeficienteMaximo

example : amortizacionDeElementoUsado (euros 10000) 0 2500 false false = euros 5000 := by decide
example : amortizacionDeElementoUsado (euros 10000) (euros 4000) 2500 true false = euros 1000 := by
  decide
example : amortizacionDeElementoUsado (euros 10000) (euros 4000) 2500 true true = euros 2500 := by
  decide

/-- [RIS 4.3] Sin conocer el precio originario, la amortización se calcula sobre el de adquisición, con
el tope del doble de la cantidad que resulta del coeficiente lineal máximo (letra a). -/
theorem conPrecioOriginarioDesconocidoSeAplicaElDoble (precioAdquisicion precioOriginario
    coeficienteMaximo : Centimos) :
    amortizacionDeElementoUsado precioAdquisicion precioOriginario coeficienteMaximo false false =
      2 * aplicarPuntosBasicos precioAdquisicion coeficienteMaximo := by
  simp [amortizacionDeElementoUsado]

/-- [RIS 4.3] Fuera del grupo, conocido el precio originario, la amortización se calcula sobre él con el
coeficiente máximo (letra b), sin depender del precio pagado. -/
theorem fueraDelGrupoSeAmortizaSobreElPrecioOriginario (precioAdquisicion precioOriginario
    coeficienteMaximo : Centimos) :
    amortizacionDeElementoUsado precioAdquisicion precioOriginario coeficienteMaximo true false =
      aplicarPuntosBasicos precioOriginario coeficienteMaximo := by
  simp [amortizacionDeElementoUsado]

/-- [RIS 4.3] Dentro del grupo, si el precio de adquisición no supera al originario, también se amortiza
sobre el originario. -/
theorem enElGrupoConPrecioQueNoSuperaElOriginario (precioAdquisicion precioOriginario
    coeficienteMaximo : Centimos) (h : precioAdquisicion ≤ precioOriginario) :
    amortizacionDeElementoUsado precioAdquisicion precioOriginario coeficienteMaximo true true =
      aplicarPuntosBasicos precioOriginario coeficienteMaximo := by
  simp [amortizacionDeElementoUsado, Nat.not_lt.mpr h]

/-- [RIS 4.3] Un edificio de antigüedad inferior a diez años no se considera elemento usado. -/
def esElementoUsado (puestoEnFuncionamientoPorPrimeraVez : Bool) (esEdificio : Bool)
    (antiguedadDelEdificio : Nat) : Bool :=
  if puestoEnFuncionamientoPorPrimeraVez = true then false
  else if esEdificio = true && antiguedadDelEdificio < 10 then false
  else true

example : esElementoUsado true false 0 = false := by decide
example : esElementoUsado false true 9 = false := by decide
example : esElementoUsado false true 10 = true := by decide
example : esElementoUsado false false 3 = true := by decide

/-- [RIS 4.3] Un edificio con menos de diez años de antigüedad nunca es elemento usado, aunque se haya
transmitido. -/
theorem elEdificioRecienteNoEsUsado (antiguedad : Nat) (h : antiguedad < 10) :
    esElementoUsado false true antiguedad = false := by
  simp [esElementoUsado, h]

/-- [RIS 4.3] Un elemento que se pone en condiciones de funcionamiento por primera vez no es usado,
cualquiera que sea su antigüedad. -/
theorem loEstrenadoNoEsUsado (esEdificio : Bool) (antiguedad : Nat) :
    esElementoUsado true esEdificio antiguedad = false := by
  cases esEdificio <;> simp [esElementoUsado]

/-! ### Art. 5 — amortización según porcentaje constante -/

/-! El porcentaje constante del art. 5.1 pondera el coeficiente de amortización lineal elegido por 1,5
si el período es inferior a 5 años, por 2 si es igual o superior a 5 e inferior a 8 y por 2,5 si es
igual o superior a 8, sin poder bajar del 11 por ciento. Es la misma regla del art. 12.1.b) de la Ley,
que el módulo de la Ley ya formaliza y aquí se reutiliza. -/

section PorcentajeConstante

open LeyEspanola.IS.BaseImponibleYGastos

/-- [RIS 5.1] Porcentaje constante del reglamento, en puntos básicos. -/
def porcentajeConstanteDelReglamento (coeficienteLineal : PuntosBasicos) (plazo : Nat) :
    PuntosBasicos :=
  porcentajeConstante coeficienteLineal plazo

/-- [RIS 5.1] Cuota anual del porcentaje constante sobre el valor pendiente de amortización. -/
def cuotaAnualPorcentajeConstante (valorPendiente : Centimos) (coeficienteLineal : PuntosBasicos)
    (plazo : Nat) : Centimos :=
  aplicarPuntosBasicos valorPendiente (porcentajeConstanteDelReglamento coeficienteLineal plazo)

example : porcentajeConstanteDelReglamento 2500 4 = 3750 := by decide
example : porcentajeConstanteDelReglamento 2500 5 = 5000 := by decide
example : porcentajeConstanteDelReglamento 1250 8 = 3125 := by decide
example : porcentajeConstanteDelReglamento 400 4 = 1100 := by decide
example : cuotaAnualPorcentajeConstante (euros 100000) 2500 4 = euros 37500 := by decide

/-- [RIS 5.1] El porcentaje constante del reglamento tampoco baja del 11 por ciento. -/
theorem elPorcentajeConstanteNoBajaDelOnce (coeficienteLineal : PuntosBasicos) (plazo : Nat) :
    1100 ≤ porcentajeConstanteDelReglamento coeficienteLineal plazo :=
  Nat.le_max_left 1100 _

/-- [RIS 5.1] Cuotas anuales del porcentaje constante con el barrido del último año: el importe
pendiente de amortizar en el período impositivo en que concluye la vida útil se amortiza en ese
período. `aniosRestantes` cuenta los períodos que quedan, de modo que con uno se agota el pendiente;
cada cuota se calcula sobre el pendiente que deja la anterior. -/
def cuotasPorcentajeConstante (valorPendiente : Centimos) (coeficienteLineal : PuntosBasicos)
    (plazo : Nat) : Nat → Centimos
  | 0 => 0
  | 1 => valorPendiente
  | n + 2 =>
      cuotaAnualPorcentajeConstante valorPendiente coeficienteLineal plazo +
        cuotasPorcentajeConstante
          (valorPendiente - cuotaAnualPorcentajeConstante valorPendiente coeficienteLineal plazo)
          coeficienteLineal plazo (n + 1)

example : cuotasPorcentajeConstante (euros 100000) 2500 4 1 = euros 100000 := by decide
example : cuotasPorcentajeConstante (euros 100000) 2500 4 2 = euros 100000 := by decide
example : cuotasPorcentajeConstante (euros 100000) 2500 4 3 = euros 100000 := by decide
example : cuotasPorcentajeConstante (euros 1000) 2500 4 0 = 0 := by decide

/-- [RIS 5.1] El porcentaje constante con barrido agota exactamente el importe pendiente: la suma de las
cuotas de los períodos que restan de vida útil es el valor pendiente de amortización, sin que sobre ni
falte nada. -/
theorem elPorcentajeConstanteAgotaElValorPendiente (coeficienteLineal : PuntosBasicos) (plazo : Nat)
    (h : porcentajeConstanteDelReglamento coeficienteLineal plazo ≤ 10000) :
    ∀ (valorPendiente : Centimos) (aniosRestantes : Nat), 0 < aniosRestantes →
      cuotasPorcentajeConstante valorPendiente coeficienteLineal plazo aniosRestantes =
        valorPendiente := by
  intro valorPendiente aniosRestantes
  induction aniosRestantes generalizing valorPendiente with
  | zero => intro h0; exact absurd h0 (Nat.lt_irrefl 0)
  | succ k ih =>
    intro _
    cases k with
    | zero => simp [cuotasPorcentajeConstante]
    | succ j =>
      have hcuota : cuotaAnualPorcentajeConstante valorPendiente coeficienteLineal plazo ≤
          valorPendiente :=
        aplicarPuntosBasicos_le_importe valorPendiente _ h
      simp only [cuotasPorcentajeConstante]
      rw [ih (valorPendiente - cuotaAnualPorcentajeConstante valorPendiente coeficienteLineal plazo)
        (Nat.succ_pos j)]
      exact Nat.add_sub_of_le hcuota

end PorcentajeConstante

/-- [RIS 5.2] El porcentaje constante no puede aplicarse a edificios, mobiliario ni enseres. -/
def admitePorcentajeConstante (m : MetodoDeAmortizacion) (esEdificio esMobiliarioYEnseres : Bool) :
    Bool :=
  m != .porcentajeConstante || !(esEdificio || esMobiliarioYEnseres)

example : admitePorcentajeConstante .porcentajeConstante false false = true := by decide
example : admitePorcentajeConstante .porcentajeConstante true false = false := by decide
example : admitePorcentajeConstante .porcentajeConstante false true = false := by decide
example : admitePorcentajeConstante .tablaLineal true true = true := by decide

/-- [RIS 5.2] Un edificio no admite el porcentaje constante, pero sí la tabla del art. 4. -/
theorem elEdificioNoAdmiteElPorcentajeConstante (esMobiliarioYEnseres : Bool) :
    admitePorcentajeConstante .porcentajeConstante true esMobiliarioYEnseres = false := by
  cases esMobiliarioYEnseres <;> decide

/-- [RIS 5.3] Los elementos patrimoniales adquiridos usados pueden amortizarse mediante el porcentaje constante,
aplicando el porcentaje del apartado 1: el carácter de usado no excluye este método, que sólo excluye a los
edificios, el mobiliario y los enseres ([RIS 5.2]). -/
def admitePorcentajeConstanteElElementoUsado (_seAdquirioUsado esEdificio esMobiliarioYEnseres : Bool) :
    Bool :=
  admitePorcentajeConstante .porcentajeConstante esEdificio esMobiliarioYEnseres

example : admitePorcentajeConstanteElElementoUsado true false false = true := by decide
example : admitePorcentajeConstanteElElementoUsado true true false = false := by decide
example : admitePorcentajeConstanteElElementoUsado false false false = true := by decide

/-- [RIS 5.3] Lo que decide si cabe el porcentaje constante es la naturaleza del elemento, no que se haya
adquirido usado: el usado de una máquina lo admite y el edificio usado no. -/
theorem elUsoNoDecideElMetodoSiElElemento :
    admitePorcentajeConstanteElElementoUsado true false false =
        admitePorcentajeConstanteElElementoUsado false false false ∧
      admitePorcentajeConstanteElElementoUsado true true false = false := by
  refine ⟨?_, ?_⟩ <;> decide

/-! ### Art. 6 — amortización según números dígitos -/

/-- [RIS 6.1.a)] Orden de asignación de los valores numéricos a los años del período de amortización. El
texto admite el mayor en el primer año, con valores sucesivamente decrecientes hasta uno, o la
asignación inversa. -/
inductive OrdenDeDigitos where
  /-- Al año en que comienza la amortización se le asigna el valor numérico mayor, y a los siguientes
  valores sucesivamente decrecientes hasta uno. -/
  | decreciente
  /-- Asignación inversa: al primer año, uno, y valores sucesivamente crecientes. -/
  | creciente
  deriving Repr, DecidableEq

/-- [RIS 6.1.a)] Valor numérico asignado al año `anio` de un período de `plazo` años; cero fuera de los
años del período, que no se amortizan por este método. -/
def valorNumerico (orden : OrdenDeDigitos) (plazo anio : Nat) : Nat :=
  if anio = 0 ∨ plazo < anio then 0
  else match orden with
    | .decreciente => plazo - anio + 1
    | .creciente => anio

/-- [RIS 6.1.a)] Suma de los valores numéricos de los años `1` a `hasta` de un período de `plazo` años. -/
def sumaParcialDeDigitos (orden : OrdenDeDigitos) (plazo : Nat) : Nat → Nat
  | 0 => 0
  | hasta + 1 => sumaParcialDeDigitos orden plazo hasta + valorNumerico orden plazo (hasta + 1)

/-- [RIS 6.1.a)] Suma de dígitos: adición de los valores numéricos asignados a los años en que se ha de
amortizar el elemento. -/
def sumaDeDigitosDelPeriodo (orden : OrdenDeDigitos) (plazo : Nat) : Nat :=
  sumaParcialDeDigitos orden plazo plazo

example : valorNumerico .decreciente 4 1 = 4 := by decide
example : valorNumerico .decreciente 4 4 = 1 := by decide
example : valorNumerico .creciente 4 1 = 1 := by decide
example : valorNumerico .creciente 4 4 = 4 := by decide
example : valorNumerico .decreciente 4 0 = 0 := by decide
example : valorNumerico .decreciente 4 5 = 0 := by decide
example : sumaDeDigitosDelPeriodo .decreciente 4 = 10 := by decide
example : sumaDeDigitosDelPeriodo .creciente 4 = 10 := by decide
example : sumaDeDigitosDelPeriodo .decreciente 18 = 171 := by decide
example : sumaDeDigitosDelPeriodo .creciente 18 = 171 := by decide

/-- [RIS 6.1.a)] Los dos órdenes de asignación suman lo mismo en un período concreto: reparten el
importe igual, sólo cambia el año al que cargan cada cuota. -/
def losDosOrdenesSumanLoMismo (plazo : Nat) : Bool :=
  sumaDeDigitosDelPeriodo .decreciente plazo == sumaDeDigitosDelPeriodo .creciente plazo

example : losDosOrdenesSumanLoMismo 4 = true := by decide
example : losDosOrdenesSumanLoMismo 10 = true := by decide
example : losDosOrdenesSumanLoMismo 18 = true := by decide
example : losDosOrdenesSumanLoMismo 0 = true := by decide

/-- [RIS 6.1.b)] Cuota por dígito: el precio de adquisición o coste de producción dividido entre la suma
de dígitos del período. -/
def cuotaPorDigito (importe : Centimos) (orden : OrdenDeDigitos) (plazo : Nat) : Centimos :=
  importe / sumaDeDigitosDelPeriodo orden plazo

/-- [RIS 6.1.c)] Cuota del período impositivo: la cuota por dígito multiplicada por el valor numérico que
corresponda al año. -/
def cuotaPorNumerosDigitos (importe : Centimos) (orden : OrdenDeDigitos) (plazo anio : Nat) :
    Centimos :=
  cuotaPorDigito importe orden plazo * valorNumerico orden plazo anio

example : cuotaPorDigito (euros 10000) .decreciente 4 = euros 1000 := by decide
example : cuotaPorNumerosDigitos (euros 10000) .decreciente 4 1 = euros 4000 := by decide
example : cuotaPorNumerosDigitos (euros 10000) .decreciente 4 4 = euros 1000 := by decide
example : cuotaPorNumerosDigitos (euros 10000) .creciente 4 1 = euros 1000 := by decide
example : cuotaPorNumerosDigitos (euros 10000) .creciente 4 4 = euros 4000 := by decide
example : cuotaPorNumerosDigitos (euros 10000) .decreciente 4 5 = 0 := by decide
example : cuotaPorNumerosDigitos (euros 10000) .decreciente 4 0 = 0 := by decide

/-- [RIS 6.1] La cuota de un año fuera del período de amortización es cero: la asignación de valores
numéricos sólo alcanza a los años en que ha de amortizarse el elemento. -/
theorem fueraDelPeriodoLaCuotaEsCero (importe : Centimos) (orden : OrdenDeDigitos) (plazo anio : Nat)
    (h : plazo < anio) : cuotaPorNumerosDigitos importe orden plazo anio = 0 := by
  simp [cuotaPorNumerosDigitos, valorNumerico, Or.inr h]

/-- [RIS 6.1] La cuota de un año nunca excede del precio de adquisición cuando su valor numérico no
supera la suma de dígitos, que es lo que ocurre en todos los años del período. -/
theorem laCuotaDeDigitosNoExcedeElImporte (importe : Centimos) (orden : OrdenDeDigitos) (plazo anio :
    Nat) (h : valorNumerico orden plazo anio ≤ sumaDeDigitosDelPeriodo orden plazo) :
    cuotaPorNumerosDigitos importe orden plazo anio ≤ importe := by
  unfold cuotaPorNumerosDigitos cuotaPorDigito
  exact Nat.le_trans (Nat.mul_le_mul_left _ h) (Nat.div_mul_le_self importe _)

/-- [RIS 6.2] Los edificios, el mobiliario y los enseres no pueden amortizarse por números dígitos. -/
def admiteNumerosDigitos (m : MetodoDeAmortizacion) (esEdificio esMobiliarioYEnseres : Bool) : Bool :=
  m != .numerosDigitos || !(esEdificio || esMobiliarioYEnseres)

example : admiteNumerosDigitos .numerosDigitos false false = true := by decide
example : admiteNumerosDigitos .numerosDigitos true false = false := by decide
example : admiteNumerosDigitos .numerosDigitos false true = false := by decide
example : admiteNumerosDigitos .tablaLineal true false = true := by decide

/-- [RIS 6.2] El mobiliario y los enseres no admiten números dígitos en ninguna de sus dos modalidades
de orden. -/
theorem elMobiliarioNoAdmiteNumerosDigitos (esEdificio : Bool) :
    admiteNumerosDigitos .numerosDigitos esEdificio true = false := by
  cases esEdificio <;> decide

/-- [RIS 6.3] Los elementos patrimoniales adquiridos usados pueden amortizarse mediante los números dígitos de
acuerdo con el apartado 1: el carácter de usado no excluye este método. -/
def admiteNumerosDigitosElElementoUsado (_seAdquirioUsado esEdificio esMobiliarioYEnseres : Bool) : Bool :=
  admiteNumerosDigitos .numerosDigitos esEdificio esMobiliarioYEnseres

example : admiteNumerosDigitosElElementoUsado true false false = true := by decide
example : admiteNumerosDigitosElElementoUsado true false true = false := by decide

/-- [RIS 6.3] Tampoco en los números dígitos el carácter de usado excluye el método: lo excluye ser edificio,
mobiliario o enseres. -/
theorem elUsoNoDecideLosNumerosDigitos :
    admiteNumerosDigitosElElementoUsado true false false =
        admiteNumerosDigitosElElementoUsado false false false ∧
      admiteNumerosDigitosElElementoUsado true false true = false := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS 6.1.a)] El período de amortización por números dígitos puede ser cualquiera de los comprendidos
entre el período máximo de la tabla y el que se deduce del coeficiente lineal máximo, ambos inclusive. -/
def periodoDeLosDigitosEsValido (periodoMaximo periodoElegido periodoDelCoeficienteMaximo : Nat) :
    Bool :=
  periodoDelCoeficienteMaximo ≤ periodoElegido && periodoElegido ≤ periodoMaximo

example : periodoDeLosDigitosEsValido 5 4 4 = true := by decide
example : periodoDeLosDigitosEsValido 5 5 4 = true := by decide
example : periodoDeLosDigitosEsValido 5 3 4 = false := by decide
example : periodoDeLosDigitosEsValido 5 6 4 = false := by decide

/-! ### Art. 7 — planes de amortización -/

/-- [RIS 7.1] Clases de elementos patrimoniales, a efectos de la posibilidad de proponer un plan de
amortización. -/
inductive ClaseDeElemento where
  /-- Inmovilizado material. -/
  | inmovilizadoMaterial
  /-- Inmovilizado intangible. -/
  | inmovilizadoIntangible
  /-- Inversiones inmobiliarias. -/
  | inversionesInmobiliarias
  /-- Existencias y demás elementos que no son inmovilizado ni inversión inmobiliaria. -/
  | existencias
  deriving Repr, DecidableEq

/-- [RIS 7.1] Los contribuyentes pueden proponer un plan para la amortización de los elementos del
inmovilizado material, intangible o inversiones inmobiliarias. -/
def admitePlanDeAmortizacion : ClaseDeElemento → Bool
  | .inmovilizadoMaterial => true
  | .inmovilizadoIntangible => true
  | .inversionesInmobiliarias => true
  | .existencias => false

example : admitePlanDeAmortizacion .inmovilizadoMaterial = true := by decide
example : admitePlanDeAmortizacion .inversionesInmobiliarias = true := by decide
example : admitePlanDeAmortizacion .existencias = false := by decide

/-- [RIS 7.1] El plan de amortización alcanza a todo el inmovilizado y a las inversiones inmobiliarias,
pero no a las existencias. -/
theorem lasExistenciasNoAdmitenPlan : admitePlanDeAmortizacion .existencias = false := rfl

/-- [RIS 7.2] Datos que debe contener la solicitud de un plan de amortización. -/
structure SolicitudDePlan where
  /-- a) Descripción de los elementos, con la actividad a la que se hallan adscritos y su ubicación. -/
  descripcionDeLosElementos : Bool
  /-- b) Método de amortización propuesto y distribución temporal de las amortizaciones. -/
  metodoYDistribucionTemporal : Bool
  /-- c) Justificación del método de amortización propuesto. -/
  justificacionDelMetodo : Bool
  /-- d) Precio de adquisición o coste de producción de los elementos. -/
  precioDeAdquisicion : Bool
  /-- e) Fecha de inicio de la amortización; en elementos en construcción, la fecha prevista. -/
  fechaDeInicioDeLaAmortizacion : Bool
  deriving Repr, DecidableEq

/-- [RIS 7.2] La solicitud está completa cuando contiene los cinco datos de las letras a) a e). -/
def SolicitudDePlan.estaCompleta (s : SolicitudDePlan) : Bool :=
  s.descripcionDeLosElementos && s.metodoYDistribucionTemporal && s.justificacionDelMetodo &&
    s.precioDeAdquisicion && s.fechaDeInicioDeLaAmortizacion

example : SolicitudDePlan.estaCompleta ⟨true, true, true, true, true⟩ = true := by decide
example : SolicitudDePlan.estaCompleta ⟨true, true, true, true, false⟩ = false := by decide
example : SolicitudDePlan.estaCompleta ⟨false, true, true, true, true⟩ = false := by decide

/-- [RIS 7.2] A una solicitud a la que le falta cualquiera de los cinco datos no se la puede tener por
completa. -/
theorem faltaUnDatoLaSolicitudNoEstaCompleta (s : SolicitudDePlan)
    (h : s.justificacionDelMetodo = false) : s.estaCompleta = false := by
  simp [SolicitudDePlan.estaCompleta, h]

/-- [RIS 7.3] La solicitud se presenta dentro del período de construcción o de amortización de los
elementos. -/
def sePresentaEnPlazo (fechaDeSolicitud inicioDelPeriodo finDelPeriodo : Fecha) : Bool :=
  Fecha.enRango fechaDeSolicitud inicioDelPeriodo finDelPeriodo

example : sePresentaEnPlazo ⟨2026, 6, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide
example : sePresentaEnPlazo ⟨2027, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- [RIS 7.3] Una solicitud presentada cuando el período de construcción o de amortización ya ha
terminado no está en plazo. -/
theorem laSolicitudFueraDelPeriodoNoEstaEnPlazo (f inicio fin : Fecha)
    (h : f.esAnteriorOIgual fin = false) : sePresentaEnPlazo f inicio fin = false := by
  simp [sePresentaEnPlazo, Fecha.enRango, h]

/-- [RIS 7.4] [RIS 7.5] Trámites del procedimiento: la Administración puede recabar datos, informes,
antecedentes y justificantes; el contribuyente puede alegar en cualquier momento anterior al trámite de
audiencia; y, instruido el procedimiento, se pone de manifiesto antes de redactar la propuesta de
resolución. -/
structure TramitacionDelPlan where
  /-- La Administración ha recabado los datos, informes, antecedentes y justificantes que necesitaba. -/
  recabadosLosDatos : Bool
  /-- Se ha puesto el expediente de manifiesto al contribuyente antes de la propuesta de resolución. -/
  puestaDeManifiesto : Bool
  /-- El contribuyente ha formulado alegaciones y aportado documentos. -/
  alegacionesDelContribuyente : Bool
  deriving Repr, DecidableEq

/-- [RIS 7.5] Sin poner el expediente de manifiesto no se puede redactar la propuesta de resolución. -/
def procedeRedactarLaPropuesta (t : TramitacionDelPlan) : Bool :=
  t.puestaDeManifiesto

example : procedeRedactarLaPropuesta ⟨true, true, false⟩ = true := by decide
example : procedeRedactarLaPropuesta ⟨true, false, true⟩ = false := by decide

/-- [RIS 7.5] La puesta de manifiesto es presupuesto de la propuesta de resolución: sin ella no procede
resolver, aunque el contribuyente haya alegado. -/
theorem sinPuestaDeManifiestoNoSeResuelve (t : TramitacionDelPlan)
    (h : t.puestaDeManifiesto = false) : procedeRedactarLaPropuesta t = false := by
  simp [procedeRedactarLaPropuesta, h]

/-- [RIS 7.6] Sentido de la resolución que pone fin al procedimiento del plan de amortización. -/
inductive ResolucionDelPlan where
  /-- a) Se aprueba el plan formulado por el contribuyente. -/
  | seApruebaElPlanFormulado
  /-- b) Se aprueba un plan que difiere del presentado, con la aceptación del contribuyente. -/
  | seApruebaUnPlanDistintoConAceptacion
  /-- c) Se desestima el plan formulado por el contribuyente. -/
  | seDesestimaElPlan
  deriving Repr, DecidableEq

/-- [RIS 7.6] Resolución del procedimiento, con la exigencia de que sea motivada. -/
structure Resolucion where
  /-- Sentido de la resolución. -/
  sentido : ResolucionDelPlan
  /-- La resolución está motivada, como exige el último párrafo del apartado 6. -/
  motivada : Bool
  deriving Repr, DecidableEq

/-- [RIS 7.6] Sólo la aprobación de un plan distinto del presentado exige la aceptación del
contribuyente; la aprobación del propio plan y la desestimación no la requieren. -/
def ResolucionDelPlan.exigeAceptacionDelContribuyente : ResolucionDelPlan → Bool
  | .seApruebaUnPlanDistintoConAceptacion => true
  | _ => false

example : ResolucionDelPlan.seApruebaUnPlanDistintoConAceptacion.exigeAceptacionDelContribuyente =
    true := by decide
example : ResolucionDelPlan.seApruebaElPlanFormulado.exigeAceptacionDelContribuyente = false := by
  decide
example : ResolucionDelPlan.seDesestimaElPlan.exigeAceptacionDelContribuyente = false := by decide

/-- [RIS 7.6] La resolución es válida cuando está motivada. -/
def Resolucion.esValida (r : Resolucion) : Bool :=
  r.motivada

example : Resolucion.esValida ⟨.seDesestimaElPlan, true⟩ = true := by decide
example : Resolucion.esValida ⟨.seApruebaElPlanFormulado, false⟩ = false := by decide

/-- [RIS 7.6] Una resolución sin motivación no es válida, sea cual sea el sentido que apruebe o
desestime. -/
theorem laResolucionSinMotivacionNoEsValida (sentido : ResolucionDelPlan) :
    Resolucion.esValida ⟨sentido, false⟩ = false := by
  cases sentido <;> decide

/-- [RIS 7.5] Plazo para formular alegaciones una vez instruido el procedimiento y puesto de manifiesto
el expediente, inmediatamente antes de redactar la propuesta de resolución: quince días. -/
def plazoDeAlegacionesEnDias : Nat := 15

/-- [RIS 7.6] El procedimiento debe finalizar antes de tres meses desde la entrada de la solicitud en
cualquiera de los registros del órgano competente o desde su subsanación. -/
def plazoDeResolucionEnMeses : Nat := 3

example : plazoDeAlegacionesEnDias = 15 := by decide
example : plazoDeResolucionEnMeses = 3 := by decide

/-- [RIS 7.5] Fecha límite del plazo de alegaciones tras la puesta de manifiesto. -/
def finDelPlazoDeAlegaciones (puestaDeManifiesto : Fecha) : Fecha :=
  LeyEspanola.IS.GestionYRetenciones.sumarDias puestaDeManifiesto plazoDeAlegacionesEnDias

/-- [RIS 7.6] Fecha en que termina el plazo de resolución del procedimiento. -/
def finDelPlazoDeResolucion (entradaEnElRegistro : Fecha) : Fecha :=
  LeyEspanola.IS.GestionYRetenciones.sumarMeses entradaEnElRegistro plazoDeResolucionEnMeses

example : finDelPlazoDeAlegaciones ⟨2026, 3, 1⟩ = ⟨2026, 3, 16⟩ := by decide
example : finDelPlazoDeResolucion ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ := by decide
example : finDelPlazoDeResolucion ⟨2026, 1, 15⟩ = ⟨2026, 4, 15⟩ := by decide

/-- [RIS 7.7] Transcurrido el plazo de resolución sin resolución expresa se entiende aprobado el plan
formulado por el contribuyente: el silencio es positivo. -/
def seEntiendeAprobadoPorSilencio (entradaEnElRegistro : Fecha)
    (fechaDeLaResolucion : Option Fecha) : Bool :=
  match fechaDeLaResolucion with
  | none => true
  | some f => (finDelPlazoDeResolucion entradaEnElRegistro).esAnterior f

example : seEntiendeAprobadoPorSilencio ⟨2026, 1, 15⟩ none = true := by decide
example : seEntiendeAprobadoPorSilencio ⟨2026, 1, 15⟩ (some ⟨2026, 4, 16⟩) = true := by decide
example : seEntiendeAprobadoPorSilencio ⟨2026, 1, 15⟩ (some ⟨2026, 4, 15⟩) = false := by decide
example : seEntiendeAprobadoPorSilencio ⟨2026, 1, 15⟩ (some ⟨2026, 4, 14⟩) = false := by decide

/-- [RIS 7.7] Una resolución dictada después de vencer el plazo de tres meses no impide que se entienda
aprobado el plan formulado por el contribuyente. -/
theorem laResolucionTardiaDejaOperarElSilencio (entrada f : Fecha)
    (h : (finDelPlazoDeResolucion entrada).esAnterior f = true) :
    seEntiendeAprobadoPorSilencio entrada (some f) = true := by
  simp [seEntiendeAprobadoPorSilencio, h]

/-- [RIS 7.7] Una resolución dictada dentro del plazo de tres meses es resolución expresa: no hay
silencio. -/
theorem laResolucionEnPlazoImpideElSilencio (entrada f : Fecha)
    (h : (finDelPlazoDeResolucion entrada).esAnterior f = false) :
    seEntiendeAprobadoPorSilencio entrada (some f) = false := by
  simp [seEntiendeAprobadoPorSilencio, h]

/-- [RIS 7.8] El plan aprobado surte efecto en los períodos impositivos que finalicen tras la
presentación de la solicitud, salvo que la resolución establezca expresamente una fecha distinta. -/
def surteEfectoEnElPeriodo (finDelPeriodoImpositivo fechaDePresentacion : Fecha)
    (fechaDistintaEstablecida : Option Fecha) : Bool :=
  match fechaDistintaEstablecida with
  | some f => f.enRango fechaDePresentacion finDelPeriodoImpositivo
  | none => fechaDePresentacion.esAnterior finDelPeriodoImpositivo

example : surteEfectoEnElPeriodo ⟨2026, 12, 31⟩ ⟨2026, 3, 1⟩ none = true := by decide
example : surteEfectoEnElPeriodo ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ none = false := by decide
example : surteEfectoEnElPeriodo ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 2, 1⟩) = false := by decide

/-- [RIS 7.8] Sin fecha distinta en la resolución, el plan no surte efecto en un período impositivo que
ya había terminado cuando se presentó la solicitud. -/
theorem sinFechaDistintaElPlanNoAlcanzaPeriodosAnteriores (fin fecha : Fecha)
    (h : fecha.esAnterior fin = false) : surteEfectoEnElPeriodo fin fecha none = false := by
  simp [surteEfectoEnElPeriodo, h]

/-- [RIS 7.9] La modificación del plan aprobado se solicita en el período impositivo en el cual deba
surtir efecto. -/
def laModificacionSeSolicitaEnElPeriodo (periodoDeLaSolicitud periodoDeEfecto : Nat) : Bool :=
  periodoDeLaSolicitud = periodoDeEfecto

example : laModificacionSeSolicitaEnElPeriodo 2026 2026 = true := by decide
example : laModificacionSeSolicitaEnElPeriodo 2025 2026 = false := by decide

/-- [RIS 7.10] Plazo durante el cual el plan aprobado puede aplicarse a otros elementos de idénticas
características cuya amortización vaya a comenzar: tres años desde la notificación del acuerdo. -/
def plazoDeExtensionDelPlanEnAnios : Nat := 3

/-- [RIS 7.10] La amortización del nuevo elemento ha de comenzar antes de que transcurran tres años
desde la notificación del acuerdo de aprobación, o el mismo día del transcurso. -/
def comienzaDentroDelPlazoDeExtension (notificacionDelAcuerdo comienzoDeLaAmortizacion : Fecha) : Bool :=
  !((LeyEspanola.IS.GestionYRetenciones.sumarAnios notificacionDelAcuerdo
      plazoDeExtensionDelPlanEnAnios).esAnterior comienzoDeLaAmortizacion)

example : comienzaDentroDelPlazoDeExtension ⟨2026, 1, 10⟩ ⟨2029, 1, 10⟩ = true := by decide
example : comienzaDentroDelPlazoDeExtension ⟨2026, 1, 10⟩ ⟨2029, 1, 11⟩ = false := by decide

/-- [RIS 7.10] La aplicación del plan a otros elementos exige que su amortización comience dentro de los
tres años siguientes a la notificación y que se comunique a la Agencia Estatal de Administración
Tributaria antes de la finalización del período impositivo en que deba surtir efecto. -/
def procedeLaExtensionDelPlan (notificacionDelAcuerdo comienzoDeLaAmortizacion : Fecha)
    (seComunicoAntesDelFinDelPeriodo : Bool) : Bool :=
  comienzaDentroDelPlazoDeExtension notificacionDelAcuerdo comienzoDeLaAmortizacion &&
    seComunicoAntesDelFinDelPeriodo

example : procedeLaExtensionDelPlan ⟨2026, 1, 10⟩ ⟨2028, 12, 31⟩ true = true := by decide
example : procedeLaExtensionDelPlan ⟨2026, 1, 10⟩ ⟨2029, 1, 11⟩ true = false := by decide
example : procedeLaExtensionDelPlan ⟨2026, 1, 10⟩ ⟨2028, 1, 10⟩ false = false := by decide

/-- [RIS 7.10] Un elemento cuya amortización comienza pasado el plazo de tres años no puede acogerse al
plan aprobado, aunque la aplicación se comunique en plazo. -/
theorem pasadoElPlazoNoProcedeLaExtension (n : Fecha) :
    procedeLaExtensionDelPlan n (LeyEspanola.IS.GestionYRetenciones.sumarAnios n 4) true = false := by
  unfold procedeLaExtensionDelPlan comienzaDentroDelPlazoDeExtension
  have h : (LeyEspanola.IS.GestionYRetenciones.sumarAnios n
        plazoDeExtensionDelPlanEnAnios).esAnterior
      (LeyEspanola.IS.GestionYRetenciones.sumarAnios n 4) = true := by
    unfold Fecha.esAnterior
    have hlt : (LeyEspanola.IS.GestionYRetenciones.sumarAnios n
          plazoDeExtensionDelPlanEnAnios).anio <
        (LeyEspanola.IS.GestionYRetenciones.sumarAnios n 4).anio := by
      show n.anio + 3 < n.anio + 4
      exact Nat.add_lt_add_left (by decide : 3 < 4) n.anio
    simp [hlt]
  rw [h]
  rfl

/-! ## Título I, capítulo V. Información y documentación sobre entidades y operaciones vinculadas
(arts. 13 a 18) -/

/-- [RIS 15.2] [RIS 16.4] Umbral del importe neto de la cifra de negocios del art. 101 de la Ley del
Impuesto para la documentación del grupo y para el contenido simplificado de la del contribuyente:
45 millones de euros. -/
def umbralDeLaDocumentacionSimplificada : Centimos :=
  euros 45000000

/-- [RIS 14.1] Umbral del importe neto de la cifra de negocios del conjunto del grupo para la
información país por país: 750 millones de euros. -/
def umbralDeLaInformacionPaisPorPais : Centimos :=
  euros 750000000

/-- [RIS 13.3.d)] Umbral del importe de la contraprestación del conjunto de operaciones con una misma
persona o entidad vinculada por debajo del cual no se exige documentación específica: 250.000 euros. -/
def umbralDeLasOperacionesConUnaMismaVinculada : Centimos :=
  euros 250000

example : umbralDeLaDocumentacionSimplificada = 4500000000 := by decide
example : umbralDeLaInformacionPaisPorPais = 75000000000 := by decide
example : umbralDeLasOperacionesConUnaMismaVinculada = 25000000 := by decide

/-! ### Art. 13 — información y documentación sobre entidades y operaciones vinculadas -/

/-- [RIS 13.1] Situación de una entidad residente, o de un establecimiento permanente en territorio
español, a efectos de la información país por país del art. 14. -/
structure SituacionPaisPorPais where
  /-- Es entidad dominante del grupo y no es dependiente de otra entidad, residente o no residente. -/
  esDominanteNoDependiente : Bool
  /-- Es entidad dependiente, directa o indirectamente, de una entidad no residente que no es a su vez
  dependiente de otra. -/
  esDependienteDeUnaNoResidenteNoDependiente : Bool
  /-- Es establecimiento permanente en territorio español de una entidad no residente del grupo. -/
  esEstablecimientoPermanenteEnEspana : Bool
  /-- Existe en su país o territorio de residencia fiscal una obligación de información país por país en
  términos análogos (letra a), que excluye la obligación). -/
  existeObligacionEquivalenteEnSuPais : Bool
  /-- Existe un acuerdo internacional en el sentido de la Directiva (UE) 2016/881 con el país de la
  entidad no residente. -/
  existeAcuerdoInternacionalDeIntercambio : Bool
  /-- Existe acuerdo de intercambio automático de información entre autoridades competentes (letra b),
  que excluye la obligación). -/
  existeAcuerdoDeIntercambioAutomatico : Bool
  /-- La Administración tributaria española ha comunicado un incumplimiento sistemático del acuerdo de
  intercambio (letra c). -/
  incumplimientoSistematicoComunicado : Bool
  /-- El grupo multinacional ha designado a esta entidad dependiente para presentar la información. -/
  designadaPorElGrupoParaPresentar : Bool
  /-- Otra entidad no residente del grupo, nombrada como subrogada de la matriz, ya presenta la
  información en su territorio de residencia fiscal. -/
  subrogadaDeLaMatriz : Bool
  /-- La subrogada tiene residencia fiscal en un territorio fuera de la Unión Europea, que es el único
  caso en que el precepto le exige las condiciones del anexo III. -/
  laSubrogadaResideFueraDeLaUnionEuropea : Bool
  /-- La subrogada cumple las condiciones del apartado 2 de la sección II del anexo III de la Directiva
  2011/16/UE, exigibles sólo si reside fuera de la Unión Europea. -/
  cumpleLasCondicionesDelAnexoIII : Bool
  /-- La entidad designada o nombrada no puede obtener toda la información necesaria para presentarla. -/
  laDesignadaNoPuedeObtenerLaInformacion : Bool
  deriving Repr, DecidableEq

/-- [RIS 13.1] Concurre alguna de las tres circunstancias de las letras a), b) y c) que obligan a la
entidad dependiente o al establecimiento permanente a presentar la información país por país. -/
def SituacionPaisPorPais.concurreAlgunaCircunstancia (s : SituacionPaisPorPais) : Bool :=
  !s.existeObligacionEquivalenteEnSuPais ||
    (s.existeAcuerdoInternacionalDeIntercambio && !s.existeAcuerdoDeIntercambioAutomatico) ||
      (s.existeAcuerdoDeIntercambioAutomatico && s.incumplimientoSistematicoComunicado)

/-- [RIS 13.1] El grupo ha designado a otra entidad dependiente del grupo residente en un Estado miembro
de la Unión Europea, o la información ya la presenta una entidad no residente nombrada como subrogada de
la matriz, de modo que la entidad española no está obligada. Las condiciones del anexo III se exigen sólo
a la subrogada que resida fuera de la Unión Europea.
Caso: subrogada domiciliada en Irlanda: exime aunque no acredite el anexo III; la misma subrogada en
Suiza sólo exime si lo acredita.
Fuente: art. 13.1 RIS (BOE-A-2015-7771): «En el supuesto de que se trate de una entidad subrogada con
residencia fiscal en un territorio fuera de la Unión Europea, deberá cumplir las condiciones previstas en
el apartado 2 de la sección II del anexo III de la Directiva 2011/16/UE». -/
def SituacionPaisPorPais.exentaPorDesignacion (s : SituacionPaisPorPais) : Bool :=
  !s.laDesignadaNoPuedeObtenerLaInformacion &&
    (s.designadaPorElGrupoParaPresentar ||
      (s.subrogadaDeLaMatriz &&
        (!s.laSubrogadaResideFueraDeLaUnionEuropea || s.cumpleLasCondicionesDelAnexoIII)))

/-- [RIS 13.1] La entidad está obligada a aportar la información país por país: lo está la dominante que
no es dependiente de otra, y la dependiente de una no residente o el establecimiento permanente en
territorio español cuando concurre alguna de las circunstancias de las letras a), b) y c), salvo que el
grupo haya designado a otra entidad o que la información se presente por una subrogada. -/
def SituacionPaisPorPais.esEntidadObligada (s : SituacionPaisPorPais) : Bool :=
  s.esDominanteNoDependiente ||
    ((s.esDependienteDeUnaNoResidenteNoDependiente || s.esEstablecimientoPermanenteEnEspana) &&
      s.concurreAlgunaCircunstancia && !s.exentaPorDesignacion)

/-- [RIS 13.1] [RIS 14.1] La información país por país es exigible a la entidad obligada y sólo cuando
el importe neto de la cifra de negocios del conjunto del grupo, en los doce meses anteriores al inicio
del período impositivo, sea al menos de 750 millones de euros. -/
def exigibleInformacionPaisPorPais (s : SituacionPaisPorPais) (cifraDeNegociosDelGrupo : Centimos) :
    Bool :=
  s.esEntidadObligada && umbralDeLaInformacionPaisPorPais ≤ cifraDeNegociosDelGrupo

-- Orden de los campos de `SituacionPaisPorPais`: dominante no dependiente, dependiente de una no
-- residente no dependiente, establecimiento permanente, obligación equivalente en el país, acuerdo
-- internacional, acuerdo de intercambio automático, incumplimiento sistemático, designada por el grupo,
-- subrogada de la matriz, subrogada fuera de la Unión Europea, condiciones del anexo III, la designada no
-- puede obtener la información.
example : exigibleInformacionPaisPorPais ⟨true, false, false, false, false, false, false, false, false,
    false, false, false⟩ (euros 800000000) = true := by decide
example : exigibleInformacionPaisPorPais ⟨true, false, false, false, false, false, false, false, false,
    false, false, false⟩ (euros 700000000) = false := by decide
example : exigibleInformacionPaisPorPais ⟨true, false, false, false, false, false, false, false, false,
    false, false, false⟩ (euros 750000000) = true := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, true, false, false, false, false, false,
    false, false, false⟩ (euros 800000000) = false := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, false, false,
    false, false, false⟩ (euros 800000000) = true := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, true, false,
    false, false, false⟩ (euros 800000000) = false := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, true, false,
    false, false, true⟩ (euros 800000000) = true := by decide
example : exigibleInformacionPaisPorPais ⟨false, false, true, false, false, false, false, false, false,
    false, false, false⟩ (euros 900000000) = true := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, false, true,
    false, false, false⟩ (euros 800000000) = false := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, false, true,
    true, false, false⟩ (euros 800000000) = true := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, false, true,
    true, true, false⟩ (euros 800000000) = false := by decide
example : exigibleInformacionPaisPorPais ⟨false, true, false, false, false, false, false, false, true,
    true, false, false⟩ (euros 800000000) = true := by decide

/-- [RIS 13.1] La subrogada residente en la Unión Europea exime sin acreditar el anexo III; la residente
fuera de la Unión Europea sólo exime si lo acredita. -/
theorem laSubrogadaEnLaUnionEuropeaEximeSinElAnexoIII :
    SituacionPaisPorPais.exentaPorDesignacion
        ⟨false, true, false, false, false, false, false, false, true, false, false, false⟩ = true ∧
      SituacionPaisPorPais.exentaPorDesignacion
          ⟨false, true, false, false, false, false, false, false, true, true, false, false⟩ = false := by
  refine ⟨?_, ?_⟩ <;> decide

theorem sinLos750MillonesNoHayInformacionPaisPorPais (s : SituacionPaisPorPais) (c : Centimos)
    (h : c < umbralDeLaInformacionPaisPorPais) : exigibleInformacionPaisPorPais s c = false := by
  unfold exigibleInformacionPaisPorPais
  simp [Nat.not_le.mpr h]

/-- [RIS 13.1] La dominante que no es dependiente de otra está obligada a presentar la información país
por país sin necesidad de que concurra ninguna de las circunstancias de las letras a), b) y c). -/
theorem laDominanteNoNecesitaCircunstancia (s : SituacionPaisPorPais)
    (h : s.esDominanteNoDependiente = true) (c : Centimos)
    (hc : umbralDeLaInformacionPaisPorPais ≤ c) :
    exigibleInformacionPaisPorPais s c = true := by
  simp [exigibleInformacionPaisPorPais, SituacionPaisPorPais.esEntidadObligada, h, hc]

/-- [RIS 13.1] Plazo de presentación de la información país por país: concluye transcurridos doce meses
desde la finalización del período impositivo. -/
def finDelPlazoDeLaInformacionPaisPorPais (finDelPeriodoImpositivo : Fecha) : Fecha :=
  LeyEspanola.IS.GestionYRetenciones.sumarMeses finDelPeriodoImpositivo 12

/-- [RIS 13.1] La comunicación a la Administración tributaria de la identificación y el país de
residencia de la entidad obligada a elaborar la información se hace antes de la finalización del
período impositivo al que se refiere. -/
def laComunicacionEstaEnPlazo (fechaDeComunicacion finDelPeriodoImpositivo : Fecha) : Bool :=
  fechaDeComunicacion.esAnterior finDelPeriodoImpositivo

example : finDelPlazoDeLaInformacionPaisPorPais ⟨2026, 12, 31⟩ = ⟨2027, 12, 31⟩ := by decide
example : laComunicacionEstaEnPlazo ⟨2026, 12, 30⟩ ⟨2026, 12, 31⟩ = true := by decide
example : laComunicacionEstaEnPlazo ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- [RIS 13.1] Una comunicación de la entidad obligada hecha el mismo día en que termina el período
impositivo no está en plazo: la ley exige que sea anterior a su finalización. -/
theorem laComunicacionElUltimoDiaNoEstaEnPlazo (f : Fecha) :
    laComunicacionEstaEnPlazo f f = false := by
  unfold laComunicacionEstaEnPlazo
  simp [Fecha.esAnterior]

/-- [RIS 13.2] Clase de sujeto a efectos del deber de documentar las operaciones vinculadas. -/
inductive ClaseDeSujeto where
  /-- Entidad residente en territorio español. -/
  | residente
  /-- Establecimiento permanente en territorio español de una entidad no residente. -/
  | establecimientoPermanenteDeNoResidente
  /-- Cualquier otro sujeto. -/
  | otro
  deriving Repr, DecidableEq

/-- [RIS 13.2] Están obligados a aportar la documentación específica los residentes y también los
establecimientos permanentes de entidades no residentes. -/
def ClaseDeSujeto.documentaLaEspecifica : ClaseDeSujeto → Bool
  | .residente => true
  | .establecimientoPermanenteDeNoResidente => true
  | .otro => false

example : ClaseDeSujeto.residente.documentaLaEspecifica = true := by decide
example : ClaseDeSujeto.establecimientoPermanenteDeNoResidente.documentaLaEspecifica = true := by decide
example : ClaseDeSujeto.otro.documentaLaEspecifica = false := by decide

/-- [RIS 13.2] El establecimiento permanente de una entidad no residente está tan obligado a documentar
como la entidad residente. -/
theorem elEstablecimientoPermanenteDocumentaIgualQueElResidente :
    ClaseDeSujeto.establecimientoPermanenteDeNoResidente.documentaLaEspecifica =
      ClaseDeSujeto.residente.documentaLaEspecifica := rfl

/-- [RIS 13.2] Documentación específica que justifica que las operaciones se han valorado por su valor de
mercado: la del grupo, a que se refiere el art. 15 (letra a), y la del contribuyente, a que se refiere
el art. 16 (letra b). -/
structure DocumentacionEspecifica where
  /-- a) Documentación relativa a las operaciones vinculadas del grupo. -/
  delGrupo : Bool
  /-- b) Documentación del contribuyente. -/
  delContribuyente : Bool
  deriving Repr, DecidableEq

/-- [RIS 13.2] La documentación específica sólo está completa con las dos piezas. -/
def DocumentacionEspecifica.estaCompleta (d : DocumentacionEspecifica) : Bool :=
  d.delGrupo && d.delContribuyente

example : DocumentacionEspecifica.estaCompleta ⟨true, true⟩ = true := by decide
example : DocumentacionEspecifica.estaCompleta ⟨true, false⟩ = false := by decide
example : DocumentacionEspecifica.estaCompleta ⟨false, true⟩ = false := by decide

/-- [RIS 13.2] Con sólo la documentación del grupo no se cumple el deber de documentar. -/
theorem soloLaDocumentacionDelGrupoNoBasta (d : DocumentacionEspecifica)
    (h : d.delContribuyente = false) : d.estaCompleta = false := by
  simp [DocumentacionEspecifica.estaCompleta, h]

/-- [RIS 13.2] La documentación específica ha de estar a disposición de la Administración tributaria a
partir de la finalización del plazo voluntario de declaración. -/
def estaADisposicion (finDelPlazoVoluntario fechaDePuestaADisposicion : Fecha) : Bool :=
  finDelPlazoVoluntario.esAnteriorOIgual fechaDePuestaADisposicion

example : estaADisposicion ⟨2026, 7, 25⟩ ⟨2026, 7, 25⟩ = true := by decide
example : estaADisposicion ⟨2026, 7, 25⟩ ⟨2026, 7, 24⟩ = false := by decide

/-- [RIS 13.3] Supuestos en que no se exige la documentación específica del art. 13.2. -/
inductive SupuestoExcluido where
  /-- a) Operaciones entre entidades del mismo grupo de consolidación fiscal. -/
  | mismoGrupoDeConsolidacionFiscal
  /-- b) Operaciones de las agrupaciones de interés económico con sus miembros o con otras entidades del
  grupo, y de las uniones temporales de empresas. -/
  | agrupacionDeInteresEconomicoOUnionTemporal
  /-- c) Operaciones realizadas en el ámbito de ofertas públicas de venta o de adquisición de valores. -/
  | ofertaPublicaDeValores
  /-- d) Operaciones con la misma persona o entidad vinculada cuyo conjunto no supera 250.000 euros. -/
  | contraprestacionNoSuperaElUmbral
  deriving Repr, DecidableEq

/-- [RIS 13.3] No se exige documentación específica en los supuestos de las letras a) a d). La letra b)
alcanza a las agrupaciones de interés económico de la Ley 12/1991 y a las uniones temporales de empresas
de la Ley 18/1982 inscritas en el registro especial del Ministerio, y tiene su excepción: la documentación
sí se exige a las uniones temporales y fórmulas análogas que se acojan al régimen del art. 22 de la Ley del
Impuesto. La letra d) compara con los 250.000 euros el importe de la contraprestación del conjunto de
operaciones con la misma vinculada, de acuerdo con el valor de mercado. -/
def estaExcluido (supuesto : SupuestoExcluido) (importeConLaMismaVinculada : Centimos)
    (estaInscritaEnElRegistroEspecialDelMinisterio laUnionTemporalSeAcogeAlArticulo22 : Bool) : Bool :=
  match supuesto with
  | .mismoGrupoDeConsolidacionFiscal => true
  | .agrupacionDeInteresEconomicoOUnionTemporal =>
      estaInscritaEnElRegistroEspecialDelMinisterio && !laUnionTemporalSeAcogeAlArticulo22
  | .ofertaPublicaDeValores => true
  | .contraprestacionNoSuperaElUmbral => importeConLaMismaVinculada ≤ umbralDeLasOperacionesConUnaMismaVinculada

example : estaExcluido .contraprestacionNoSuperaElUmbral (euros 250000) false false = true := by decide
example : estaExcluido .contraprestacionNoSuperaElUmbral (euros 250000 + 1) false false = false := by decide
example : estaExcluido .mismoGrupoDeConsolidacionFiscal (euros 900000) false false = true := by decide
example : estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal (euros 900000) true false = true := by
  decide
example : estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal (euros 900000) true true = false := by
  decide
example : estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal (euros 900000) false false = false := by
  decide

/-- [RIS 13.3.d)] Una operación cuyo importe supera los 250.000 euros no queda excluida por la letra d),
sea cual sea el resto de la documentación. -/
theorem porEncimaDeLos250MilNoHayExclusion (importe : Centimos) (inscrita acoge : Bool)
    (h : umbralDeLasOperacionesConUnaMismaVinculada < importe) :
    estaExcluido .contraprestacionNoSuperaElUmbral importe inscrita acoge = false :=
  decide_eq_false (Nat.not_le.mpr h)

/-- [RIS 13.3.b)] La unión temporal de empresas acogida al régimen del art. 22 de la Ley del Impuesto sí
ha de documentar sus operaciones. -/
theorem laUnionTemporalAcogidaAlArticulo22Documenta (importe : Centimos) (inscrita : Bool) :
    estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal importe inscrita true = false := by
  cases inscrita <;> rfl

/-- [RIS 13.3.b)] La unión temporal no inscrita en el registro especial del Ministerio no queda amparada
por la exclusión de la letra b), aunque no se acoja al régimen del art. 22 de la Ley. -/
theorem laUnionTemporalNoInscritaDocumenta (importe : Centimos) (acoge : Bool) :
    estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal importe false acoge = false := by
  cases acoge <;> rfl

/-- [RIS 13.4] El contribuyente ha de incluir en las declaraciones que así se prevea la información relativa a sus
operaciones vinculadas, en los términos que establezca una Orden del Ministro de Hacienda y Administraciones
Públicas; los términos y el contenido de la Orden no se reproducen aquí y llegan como parámetro. -/
def cumpleElDeberDeInformarEnLaDeclaracion (laInformacionEstaIncluidaEnLaDeclaracion : Bool) : Bool :=
  laInformacionEstaIncluidaEnLaDeclaracion

example : cumpleElDeberDeInformarEnLaDeclaracion true = true := by decide
example : cumpleElDeberDeInformarEnLaDeclaracion false = false := by decide

/-- [RIS 13.4] El deber de informar en la declaración no se cumple fuera de ella: la información de las
operaciones vinculadas ha de constar en la declaración. -/
theorem sinInformacionEnLaDeclaracionNoSeCumpleElDeber :
    cumpleElDeberDeInformarEnLaDeclaracion false = false := rfl

/-! ### Art. 14 — información país por país -/

/-- [RIS 14.2] Datos que comprende la información país por país, de forma agregada por cada país o
jurisdicción. -/
inductive DatoPaisPorPais where
  /-- a) Ingresos brutos del grupo, distinguiendo los obtenidos con entidades vinculadas o con terceros. -/
  | ingresosBrutos
  /-- b) Resultados antes del Impuesto sobre Sociedades o impuestos de naturaleza idéntica o análoga. -/
  | resultadosAntesDeImpuestos
  /-- c) Impuestos satisfechos, incluyendo las retenciones soportadas. -/
  | impuestosSatisfechos
  /-- d) Impuestos devengados, incluyendo las retenciones. -/
  | impuestosDevengados
  /-- e) Importe del capital y otros resultados no distribuidos al concluir el período impositivo. -/
  | capitalYResultadosNoDistribuidos
  /-- f) Plantilla media. -/
  | plantillaMedia
  /-- g) Activos materiales e inversiones inmobiliarias distintos de tesorería y derechos de crédito. -/
  | activosMateriales
  /-- h) Lista de entidades residentes, con los establecimientos permanentes y sus actividades
  principales. -/
  | listaDeEntidades
  /-- i) Otra información relevante y explicación de los datos incluidos. -/
  | otraInformacionRelevante
  deriving Repr, DecidableEq

/-- [RIS 14.2] Los nueve datos del apartado 2, en el orden de sus letras. -/
def datosPaisPorPais : List DatoPaisPorPais :=
  [.ingresosBrutos, .resultadosAntesDeImpuestos, .impuestosSatisfechos, .impuestosDevengados,
   .capitalYResultadosNoDistribuidos, .plantillaMedia, .activosMateriales, .listaDeEntidades,
   .otraInformacionRelevante]

/-- [RIS 14.2] La información país por país está completa cuando constan los nueve datos del apartado
2. -/
def informacionPaisPorPaisCompleta (incluidos : List DatoPaisPorPais) : Bool :=
  datosPaisPorPais.all (fun d => incluidos.elem d)

example : informacionPaisPorPaisCompleta datosPaisPorPais = true := by decide
example : informacionPaisPorPaisCompleta datosPaisPorPais.tail = false := by decide
example : informacionPaisPorPaisCompleta [] = false := by decide

/-- [RIS 14.2] Los nueve datos del apartado 2 bastan para tener la información país por país por completa. -/
theorem laInformacionConLosNueveDatosEstaCompleta :
    informacionPaisPorPaisCompleta datosPaisPorPais = true := by decide

/-- [RIS 14.2] Basta con que falte el último de los datos para que la información país por país no esté
completa: el apartado 2 no admite prescindir de ninguna de sus letras. -/
theorem sinElUltimoDatoLaInformacionEstaIncompleta :
    informacionPaisPorPaisCompleta datosPaisPorPais.dropLast = false := by decide

/-- [RIS 14.3] Moneda de presentación de la información país por país. -/
inductive Divisa where
  /-- Euros, única moneda admitida. -/
  | euros
  /-- Cualquier otra divisa. -/
  | otra
  deriving Repr, DecidableEq

/-- [RIS 14.3] La información país por país se presenta en euros. -/
def sePresentaEnEuros : Divisa → Bool
  | .euros => true
  | .otra => false

example : sePresentaEnEuros .euros = true := by decide
example : sePresentaEnEuros .otra = false := by decide

/-- [RIS 14.3] La información país por país presentada en una divisa distinta del euro no cumple la
regla del apartado 3. -/
theorem laInformacionEnOtraDivisaNoCumple :
    sePresentaEnEuros .otra = false := rfl

/-! ### Art. 15 — documentación específica del grupo -/

/-- [RIS 15.1] Bloques de la documentación del grupo al que pertenece el contribuyente. -/
inductive BloqueDelGrupo where
  /-- a) Estructura y organización del grupo. -/
  | estructuraYOrganizacion
  /-- b) Actividades del grupo. -/
  | actividades
  /-- c) Activos intangibles del grupo. -/
  | activosIntangibles
  /-- d) Actividad financiera. -/
  | actividadFinanciera
  /-- e) Situación financiera y fiscal del grupo. -/
  | situacionFinancieraYFiscal
  deriving Repr, DecidableEq

/-- [RIS 15.1] Los cinco bloques del apartado 1. -/
def bloquesDelGrupo : List BloqueDelGrupo :=
  [.estructuraYOrganizacion, .actividades, .activosIntangibles, .actividadFinanciera,
   .situacionFinancieraYFiscal]

/-- [RIS 15.1] La documentación del grupo comprende los cinco bloques de las letras a) a e). -/
def documentacionDelGrupoCompleta (bloques : List BloqueDelGrupo) : Bool :=
  bloquesDelGrupo.all (fun b => bloques.elem b)

example : documentacionDelGrupoCompleta bloquesDelGrupo = true := by decide
example : documentacionDelGrupoCompleta [.actividades, .activosIntangibles] = false := by decide

/-- [RIS 15.2] La documentación del grupo no se exige cuando el importe neto de la cifra de negocios del
grupo, en los términos del art. 101 de la Ley del Impuesto, sea inferior a 45 millones de euros. -/
def documentacionDelGrupoExigible (cifraDeNegociosDelGrupo : Centimos) : Bool :=
  !(cifraDeNegociosDelGrupo < umbralDeLaDocumentacionSimplificada)

example : documentacionDelGrupoExigible (euros 60000000) = true := by decide
example : documentacionDelGrupoExigible (euros 45000000) = true := by decide
example : documentacionDelGrupoExigible (euros 44999999) = false := by decide

/-- [RIS 15.2] Con 44.999.999 euros de cifra de negocios no hay documentación del grupo; con 45 millones,
sí: el umbral se alcanza cuando la cifra no es inferior a 45 millones. -/
theorem elUmbralDe45MillonesSeAlcanzaEnElLimite :
    documentacionDelGrupoExigible (euros 45000000) = true ∧
      documentacionDelGrupoExigible (euros 44999999) = false := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS 15.3] Piezas de la documentación del grupo a efectos del art. 18.13 de la Ley del Impuesto: las
que constituyen un conjunto de datos y las que se consideran un dato. -/
inductive PiezaDelGrupo where
  /-- a) 1.º Descripción general de la estructura organizativa, jurídica y operativa. -/
  | a1
  /-- a) 2.º Identificación de las entidades del grupo. -/
  | a2
  /-- b) 1.º Actividades principales, mercados, fuentes de beneficios y cadena de suministro. -/
  | b1
  /-- b) 2.º Funciones, riesgos y activos de las entidades del grupo. -/
  | b2
  /-- b) 3.º Política del grupo en materia de precios de transferencia. -/
  | b3
  /-- b) 4.º Acuerdos de reparto de costes y contratos de prestación de servicios relevantes. -/
  | b4
  /-- b) 5.º Reorganizaciones y adquisiciones o cesiones de activos relevantes. -/
  | b5
  /-- c) 1.º Estrategia global sobre activos intangibles. -/
  | c1
  /-- c) 2.º Relación de activos intangibles relevantes y política de precios de transferencia. -/
  | c2
  /-- c) 3.º Contraprestaciones por uso de intangibles. -/
  | c3
  /-- c) 4.º Acuerdos entre entidades del grupo sobre intangibles. -/
  | c4
  /-- c) 5.º Transferencias relevantes de intangibles del período. -/
  | c5
  /-- d) 1.º Forma de financiación del grupo. -/
  | d1
  /-- d) 2.º Entidades que realizan las principales funciones de financiación. -/
  | d2
  /-- d) 3.º Política de precios de transferencia de los acuerdos de financiación. -/
  | d3
  /-- e) 1.º Estados financieros anuales consolidados. -/
  | e1
  /-- e) 2.º Acuerdos previos de valoración vigentes y otras decisiones con autoridades fiscales. -/
  | e2
  deriving Repr, DecidableEq

/-- [RIS 15.3] Las diecisiete piezas del apartado 1. -/
def piezasDelGrupo : List PiezaDelGrupo :=
  [.a1, .a2, .b1, .b2, .b3, .b4, .b5, .c1, .c2, .c3, .c4, .c5, .d1, .d2, .d3, .e1, .e2]

/-- [RIS 15.3] Piezas que constituyen un conjunto de datos: el número 1.º de la letra a), los números 1.º,
2.º, 3.º y 5.º de la letra b), el número 1.º de la letra c) y los números 1.º y 3.º de la letra d). Las
demás se consideran un dato. -/
def PiezaDelGrupo.esConjuntoDeDatos : PiezaDelGrupo → Bool
  | .a1 => true
  | .b1 => true
  | .b2 => true
  | .b3 => true
  | .b5 => true
  | .c1 => true
  | .d1 => true
  | .d3 => true
  | _ => false

example : PiezaDelGrupo.a1.esConjuntoDeDatos = true := by decide
example : PiezaDelGrupo.a2.esConjuntoDeDatos = false := by decide
example : PiezaDelGrupo.b4.esConjuntoDeDatos = false := by decide
example : (piezasDelGrupo.filter (fun p => p.esConjuntoDeDatos)).length = 8 := by decide
example : (piezasDelGrupo.filter (fun p => !p.esConjuntoDeDatos)).length = 9 := by decide

/-! ### Art. 16 — documentación específica del contribuyente -/

/-- [RIS 16.1] Bloques de la documentación específica del contribuyente. -/
inductive BloqueDelContribuyente where
  /-- a) Información del contribuyente: estructura de dirección, actividades, estrategia de negocio y
  principales competidores. -/
  | informacionDelContribuyente
  /-- b) Información de las operaciones vinculadas: naturaleza, importe, identificación, análisis de
  comparabilidad, método, criterios de reparto, acuerdos previos y demás información relevante. -/
  | informacionDeLasOperacionesVinculadas
  /-- c) Información económico-financiera: estados financieros, conciliación y datos de los
  comparables. -/
  | informacionEconomicoFinanciera
  deriving Repr, DecidableEq

/-- [RIS 16.1] Los tres bloques del apartado 1. -/
def bloquesDelContribuyente : List BloqueDelContribuyente :=
  [.informacionDelContribuyente, .informacionDeLasOperacionesVinculadas,
   .informacionEconomicoFinanciera]

/-- [RIS 16.1] La documentación del contribuyente está completa con los tres bloques de las letras a) a
c). -/
def documentacionDelContribuyenteCompleta (bloques : List BloqueDelContribuyente) : Bool :=
  bloquesDelContribuyente.all (fun b => bloques.elem b)

example : documentacionDelContribuyenteCompleta bloquesDelContribuyente = true := by decide
example : documentacionDelContribuyenteCompleta [.informacionDelContribuyente] = false := by decide

/-- [RIS 16.2] Cuando se utilizan métodos y técnicas de valoración distintos de los del art. 18.4 de la
Ley del Impuesto se describe el método concreto, sus razones, las magnitudes, porcentajes, ratios, tipos
de interés y tasas de actualización empleados y la razonabilidad de las hipótesis. -/
structure DescripcionDelMetodoPropio where
  /-- Se describe el método o técnica concreto y las razones de su elección. -/
  seDescribeElMetodoElegido : Bool
  /-- Se describen las magnitudes, porcentajes, ratios, tipos de interés y tasas de actualización. -/
  seDescribenLasVariables : Bool
  /-- Se justifica la razonabilidad y coherencia de las hipótesis asumidas. -/
  seJustificanLasHipotesis : Bool
  /-- Se maximiza el uso de datos observables de mercado, que quedan acreditados. -/
  seMaximizanLosDatosObservables : Bool
  deriving Repr, DecidableEq

/-- [RIS 16.2] La descripción de un método distinto de los del art. 18.4 de la Ley está completa con los
cuatro extremos del apartado 2. -/
def DescripcionDelMetodoPropio.estaCompleta (d : DescripcionDelMetodoPropio) : Bool :=
  d.seDescribeElMetodoElegido && d.seDescribenLasVariables && d.seJustificanLasHipotesis &&
    d.seMaximizanLosDatosObservables

example : DescripcionDelMetodoPropio.estaCompleta ⟨true, true, true, true⟩ = true := by decide
example : DescripcionDelMetodoPropio.estaCompleta ⟨true, true, true, false⟩ = false := by decide

/-- [RIS 16.2] Sin acreditar datos observables de mercado la descripción del método no está completa. -/
theorem sinDatosObservablesLaDescripcionEstaIncompleta (d : DescripcionDelMetodoPropio)
    (h : d.seMaximizanLosDatosObservables = false) : d.estaCompleta = false := by
  simp [DescripcionDelMetodoPropio.estaCompleta, h]

/-- [RIS 16.3] Las obligaciones documentales se refieren al período impositivo en que se realizó la
operación; cuando la documentación de un período sigue siendo válida en los posteriores no hace falta
elaborarla de nuevo, sin perjuicio de las adaptaciones necesarias. -/
def haceFaltaNuevaDocumentacion (sigueSiendoValida : Bool) : Bool :=
  !sigueSiendoValida

example : haceFaltaNuevaDocumentacion false = true := by decide
example : haceFaltaNuevaDocumentacion true = false := by decide

/-- [RIS 16.4] Contenido simplificado de la documentación específica del contribuyente. -/
inductive ParteSimplificada where
  /-- a) Descripción de la naturaleza, características e importe de las operaciones vinculadas. -/
  | descripcionDeLasOperaciones
  /-- b) Identificación del contribuyente y de las personas o entidades vinculadas. -/
  | identificacionDeLasPartes
  /-- c) Identificación del método de valoración utilizado. -/
  | metodoDeValoracion
  /-- d) Comparables obtenidos y valor o intervalos de valores derivados del método. -/
  | comparablesYValores
  deriving Repr, DecidableEq

/-- [RIS 16.4] Las cuatro partes del contenido simplificado. -/
def partesSimplificadas : List ParteSimplificada :=
  [.descripcionDeLasOperaciones, .identificacionDeLasPartes, .metodoDeValoracion, .comparablesYValores]

/-- [RIS 16.4] La documentación simplificada está completa con las cuatro partes de las letras a) a d);
las entidades del art. 101 de la Ley del Impuesto pueden cumplirla con el documento normalizado aprobado
por Orden del Ministro de Hacienda y, en tal caso, no han de aportar los comparables de la letra d). -/
def simplificadaCompleta (partes : List ParteSimplificada) (esEntidadDelArticulo101 : Bool) : Bool :=
  partesSimplificadas.all (fun p =>
    match p with
    | .comparablesYValores => partes.elem p || esEntidadDelArticulo101
    | _ => partes.elem p)

example : simplificadaCompleta partesSimplificadas false = true := by decide
example : simplificadaCompleta partesSimplificadas true = true := by decide
example : simplificadaCompleta partesSimplificadas.dropLast false = false := by decide
example : simplificadaCompleta partesSimplificadas.dropLast true = true := by decide

/-- [RIS 16.4] La entidad del art. 101 de la Ley del Impuesto que usa el documento normalizado no ha de
aportar los comparables; la que no lo es, sí. -/
theorem elDocumentoNormalizadoDispensaDeLosComparables :
    simplificadaCompleta [.descripcionDeLasOperaciones, .identificacionDeLasPartes,
      .metodoDeValoracion] true = true := by
  decide

/-- [RIS 16.4] [Criterios] El umbral de 45 millones de euros se refiere a las personas o entidades
vinculadas que intervienen en la operación. -/
def procedeElContenidoSimplificado (cifraDelContribuyente cifraDeLaVinculada : Centimos)
    (c : Criterios := {}) : Bool :=
  if c.elUmbralDe45MillonesSeExigeALasDosPartes then
    cifraDelContribuyente < umbralDeLaDocumentacionSimplificada &&
      cifraDeLaVinculada < umbralDeLaDocumentacionSimplificada
  else cifraDelContribuyente < umbralDeLaDocumentacionSimplificada

example : procedeElContenidoSimplificado (euros 30000000) (euros 200000000) = false := by decide
example : procedeElContenidoSimplificado (euros 30000000) (euros 200000000)
    { elUmbralDe45MillonesSeExigeALasDosPartes := false } = true := by decide
example : procedeElContenidoSimplificado (euros 30000000) (euros 10000000) = true := by decide

/-- [RIS 16.4] Con la lectura adoptada, dos partes por debajo de 45 millones de euros acceden al
contenido simplificado. -/
theorem losDosPorDebajoDe45MillonesAccedenAlContenidoSimplificado (a b : Centimos)
    (h1 : a < umbralDeLaDocumentacionSimplificada) (h2 : b < umbralDeLaDocumentacionSimplificada) :
    procedeElContenidoSimplificado a b = true := by
  simp [procedeElContenidoSimplificado, h1, h2]

/-- [RIS 16.5] Operaciones a las que no se aplica el contenido simplificado de la documentación. -/
inductive OperacionExcluidaDelContenidoSimplificado where
  /-- a) Operaciones de contribuyentes del Impuesto sobre la Renta de las Personas Físicas en estimación
  objetiva con entidades en las que ellos o sus familiares tienen el 25 por ciento o más. -/
  | estimacionObjetivaConParticipacionFamiliar
  /-- b) Transmisiones de negocios. -/
  | transmisionDeNegocios
  /-- c) Transmisiones de valores o participaciones no admitidos a negociación, o admitidos en mercados
  de paraísos fiscales. -/
  | transmisionDeValores
  /-- d) Transmisiones de inmuebles. -/
  | transmisionDeInmuebles
  /-- e) Operaciones sobre activos intangibles. -/
  | operacionesSobreActivosIntangibles
  deriving Repr, DecidableEq

/-- [RIS 16.5] Contenido de la documentación específica del contribuyente cuya cifra de negocios no alcanza
los 45 millones de euros. -/
inductive ContenidoDocumental where
  /-- El contenido simplificado del art. 16.4. -/
  | simplificado
  /-- El contenido general del art. 16.1 para la operación excluida, con el simplificado para las demás
  operaciones (lectura adoptada en `Criterios`). -/
  | generalParaLaOperacionExcluida
  /-- El contenido general del art. 16.1 para toda la documentación (lectura alternativa de `Criterios`). -/
  | general
  deriving Repr, DecidableEq

/-- [RIS 16.5] El contenido simplificado no se aplica a las operaciones de las letras a) a e). Si el
contribuyente realiza alguna, esa operación se documenta con el contenido general y el criterio decide si el
resto conserva el simplificado o si toda la documentación pasa a ser la general. -/
def contenidoDeLaDocumentacion (hayOperacionExcluida : Bool) (c : Criterios := {}) : ContenidoDocumental :=
  if hayOperacionExcluida = false then .simplificado
  else if c.laExclusionDelContenidoSimplificadoEsPorOperacion then .generalParaLaOperacionExcluida
  else .general

example : contenidoDeLaDocumentacion false = .simplificado := by decide
example : contenidoDeLaDocumentacion true = .generalParaLaOperacionExcluida := by decide
example : contenidoDeLaDocumentacion true { laExclusionDelContenidoSimplificadoEsPorOperacion := false } =
    .general := by decide

/-- [RIS 16.5] Sin operaciones de las letras a) a e) la documentación se hace con el contenido simplificado,
sea cual sea la lectura del criterio. -/
theorem sinOperacionesExcluidasSeDocumentaSimplificado (c : Criterios) :
    contenidoDeLaDocumentacion false c = .simplificado := by
  simp [contenidoDeLaDocumentacion]

/-- [RIS 16.5] Con una operación excluida la documentación nunca es toda simplificada: al menos esa
operación exige el contenido general. -/
theorem conOperacionExcluidaNoTodoEsSimplificado (c : Criterios) :
    contenidoDeLaDocumentacion true c ≠ .simplificado := by
  cases h : c.laExclusionDelContenidoSimplificadoEsPorOperacion <;>
    simp [contenidoDeLaDocumentacion, h]

/-- [RIS 16.5] El análisis de comparabilidad del art. 17 no se incorpora a las obligaciones documentales de
las entidades del art. 101 de la Ley del Impuesto ni de las personas físicas, salvo que la operación se
realice con residentes en países o territorios considerados paraísos fiscales. -/
def exigeElAnalisisDeComparabilidad (esEntidadDelArticulo101OPersonaFisica : Bool)
    (opereconParaisoFiscal : Bool) : Bool :=
  !esEntidadDelArticulo101OPersonaFisica || opereconParaisoFiscal

example : exigeElAnalisisDeComparabilidad true false = false := by decide
example : exigeElAnalisisDeComparabilidad true true = true := by decide
example : exigeElAnalisisDeComparabilidad false false = true := by decide

/-- [RIS 16.5] La dispensa del análisis de comparabilidad no alcanza a las operaciones con residentes en
paraísos fiscales. -/
theorem conParaisoFiscalSiempreSeExigeElAnalisis (e : Bool) :
    exigeElAnalisisDeComparabilidad e true = true := by
  cases e <;> decide

/-- [RIS 16.6] Piezas de la documentación del contribuyente a efectos del art. 18.13 de la Ley del
Impuesto: las que constituyen un conjunto de datos y las que se consideran un dato. Se identifican por la
letra del apartado 1 y el número del subapartado, o por la letra del apartado 4. -/
inductive PiezaDelContribuyente where
  /-- 1.a) 1.º Estructura de dirección, organigrama y destinatarios de los informes. -/
  | a1
  /-- 1.a) 2.º Descripción de las actividades y de la estrategia de negocio. -/
  | a2
  /-- 1.a) 3.º Principales competidores. -/
  | a3
  /-- 1.b) 1.º Descripción detallada de la naturaleza, características e importe de las operaciones. -/
  | b1
  /-- 1.b) 2.º Identificación del contribuyente y de las entidades vinculadas. -/
  | b2
  /-- 1.b) 3.º Análisis de comparabilidad detallado. -/
  | b3
  /-- 1.b) 4.º Explicación de la selección del método y del valor o intervalo de valores. -/
  | b4
  /-- 1.b) 5.º Criterios de reparto de gastos y acuerdos de reparto de costes. -/
  | b5
  /-- 1.b) 6.º Copia de los acuerdos previos de valoración vigentes. -/
  | b6
  /-- 1.b) 7.º Cualquier otra información relevante para la valoración. -/
  | b7
  /-- 1.c) 1.º Estados financieros anuales del contribuyente. -/
  | c1
  /-- 1.c) 2.º Conciliación entre los datos de los métodos y los estados financieros. -/
  | c2
  /-- 1.c) 3.º Datos financieros de los comparables y su fuente. -/
  | c3
  /-- 2. Descripción detallada de otros métodos y técnicas de valoración. -/
  | apartado2
  /-- 4.a) Descripción de la naturaleza, características e importe de las operaciones vinculadas. -/
  | sA
  /-- 4.b) Identificación del contribuyente y de las personas o entidades vinculadas. -/
  | sB
  /-- 4.c) Identificación del método de valoración utilizado. -/
  | sC
  /-- 4.d) Comparables obtenidos y valor o intervalos de valores derivados del método. -/
  | sD
  deriving Repr, DecidableEq

/-- [RIS 16.6] Las dieciocho piezas del apartado 1, del apartado 2 y del apartado 4. -/
def piezasDelContribuyente : List PiezaDelContribuyente :=
  [.a1, .a2, .a3, .b1, .b2, .b3, .b4, .b5, .b6, .b7, .c1, .c2, .c3, .apartado2, .sA, .sB, .sC, .sD]

/-- [RIS 16.6] Piezas que constituyen un conjunto de datos: los números 1.º, 2.º y 3.º de la letra a), los
números 3.º, 4.º y 7.º de la letra b) y los números 1.º, 2.º y 3.º de la letra c) del apartado 1, así como
la información del apartado 2. Se consideran un dato los números 1.º, 2.º, 5.º y 6.º de la letra b) del
apartado 1 y las letras a), b), c) y d) del apartado 4. -/
def PiezaDelContribuyente.esConjuntoDeDatos : PiezaDelContribuyente → Bool
  | .a1 => true
  | .a2 => true
  | .a3 => true
  | .b3 => true
  | .b4 => true
  | .b7 => true
  | .c1 => true
  | .c2 => true
  | .c3 => true
  | .apartado2 => true
  | _ => false

example : PiezaDelContribuyente.b3.esConjuntoDeDatos = true := by decide
example : PiezaDelContribuyente.b1.esConjuntoDeDatos = false := by decide
example : PiezaDelContribuyente.sD.esConjuntoDeDatos = false := by decide
example : (piezasDelContribuyente.filter (fun p => p.esConjuntoDeDatos)).length = 10 := by decide
example : (piezasDelContribuyente.filter (fun p => !p.esConjuntoDeDatos)).length = 8 := by decide

/-- [RIS 16.6] La clasificación del apartado 6 no deja ninguna pieza sin clasificar: las dieciocho piezas
son diez conjuntos de datos y ocho datos. -/
theorem lasPiezasDelContribuyenteSeRepartenEnConjuntosYDatos :
    (piezasDelContribuyente.filter (fun p => p.esConjuntoDeDatos)).length +
      (piezasDelContribuyente.filter (fun p => !p.esConjuntoDeDatos)).length =
        piezasDelContribuyente.length := by
  decide

/-! ### Art. 17 — análisis de comparabilidad -/

/-- [RIS 17.1] Para determinar el valor de mercado se comparan las circunstancias de las operaciones vinculadas
con las de operaciones entre personas o entidades independientes que pudieran ser equiparables, teniendo en cuenta
las relaciones entre las vinculadas y las condiciones de las operaciones a comparar, atendiendo a la naturaleza de
las operaciones y a la conducta de las partes. -/
def seComparanConOperacionesIndependientes (seComparanLasCircunstancias
    existenOperacionesIndependientesEquiparables : Bool) : Bool :=
  seComparanLasCircunstancias && existenOperacionesIndependientesEquiparables

example : seComparanConOperacionesIndependientes true true = true := by decide
example : seComparanConOperacionesIndependientes true false = false := by decide

/-- [RIS 17.1] Sin operaciones independientes equiparables con las que comparar no hay determinación del valor de
mercado por comparación. -/
theorem sinOperacionesEquiparablesNoHayComparacion (c : Bool) :
    seComparanConOperacionesIndependientes c false = false := by
  cases c <;> decide

/-- [RIS 17.2] Circunstancias que se tienen en cuenta para determinar si dos o más operaciones son
equiparables. -/
inductive CircunstanciaDeComparabilidad where
  /-- a) Características específicas de los bienes o servicios. -/
  | caracteristicasDeLosBienesOServicios
  /-- b) Funciones asumidas por las partes, riesgos asumidos y activos utilizados. -/
  | funcionesRiesgosYActivos
  /-- c) Términos contractuales, con las responsabilidades, riesgos y beneficios de cada parte. -/
  | terminosContractuales
  /-- d) Circunstancias económicas, en particular las características de los mercados. -/
  | circunstanciasEconomicas
  /-- e) Estrategias empresariales. -/
  | estrategiasEmpresariales
  deriving Repr, DecidableEq

/-- [RIS 17.2] Las cinco circunstancias de las letras a) a e). -/
def circunstanciasDeComparabilidad : List CircunstanciaDeComparabilidad :=
  [.caracteristicasDeLosBienesOServicios, .funcionesRiesgosYActivos, .terminosContractuales,
   .circunstanciasEconomicas, .estrategiasEmpresariales]

/-- [RIS 17.2] El análisis considera las cinco circunstancias, en la medida en que sean relevantes y el
contribuyente haya podido disponer razonablemente de información sobre ellas, y además cualquier otra
circunstancia relevante, como la existencia de pérdidas, la incidencia de las decisiones de los poderes
públicos, los ahorros de localización, los grupos integrados de trabajadores o las sinergias. -/
structure AnalisisDeComparabilidad where
  /-- Circunstancias de las letras a) a e) que se han tenido en cuenta. -/
  circunstanciasConsideradas : List CircunstanciaDeComparabilidad
  /-- Se han tenido en cuenta otras circunstancias relevantes. -/
  otrasCircunstanciasRelevantes : Bool
  /-- Se han indicado los elementos de comparación internos o externos. -/
  seIndicanLosElementosDeComparacion : Bool
  deriving Repr, DecidableEq

/-- [RIS 17.2] El análisis ha considerado todas las circunstancias de las letras a) a e). -/
def AnalisisDeComparabilidad.consideraTodasLasCircunstancias (a : AnalisisDeComparabilidad) : Bool :=
  circunstanciasDeComparabilidad.all (fun c => a.circunstanciasConsideradas.elem c)

example : AnalisisDeComparabilidad.consideraTodasLasCircunstancias
    ⟨circunstanciasDeComparabilidad, true, true⟩ = true := by decide
example : AnalisisDeComparabilidad.consideraTodasLasCircunstancias
    ⟨circunstanciasDeComparabilidad.dropLast, true, true⟩ = false := by decide

/-- [RIS 17.2] Un análisis que prescinde de las funciones, riesgos y activos de las partes no considera
todas las circunstancias exigidas. -/
theorem sinFuncionesNiRiesgosElAnalisisEsIncompleto (a : AnalisisDeComparabilidad)
    (h : CircunstanciaDeComparabilidad.funcionesRiesgosYActivos ∉ a.circunstanciasConsideradas) :
    a.consideraTodasLasCircunstancias = false := by
  unfold AnalisisDeComparabilidad.consideraTodasLasCircunstancias circunstanciasDeComparabilidad
  simp [h]

/-- [RIS 17.3] Cuando las operaciones están estrechamente ligadas entre sí, se realizan de forma continua o
afectan a un conjunto de productos o servicios muy similares, de manera que su valoración independiente no
resulta adecuada, el análisis se efectúa teniendo en cuenta el conjunto de las operaciones. -/
def seAnalizaElConjuntoDeOperaciones (operacionesEstrechamenteLigadas : Bool) : Bool :=
  operacionesEstrechamenteLigadas

example : seAnalizaElConjuntoDeOperaciones true = true := by decide
example : seAnalizaElConjuntoDeOperaciones false = false := by decide

/-- [RIS 17.4] Dos o más operaciones son equiparables cuando no existen entre ellas diferencias
significativas que afecten al precio o al margen, o cuando, existiendo, pueden eliminarse efectuando los
ajustes de comparabilidad necesarios. -/
structure GradoDeEquiparacion where
  /-- Existen diferencias significativas en las circunstancias del apartado 2. -/
  existenDiferenciasSignificativas : Bool
  /-- Los ajustes de comparabilidad eliminan esas diferencias. -/
  losAjustesEliminanLasDiferencias : Bool
  deriving Repr, DecidableEq

/-- [RIS 17.4] Las operaciones son equiparables si no hay diferencias significativas o si los ajustes las
eliminan. -/
def GradoDeEquiparacion.sonEquiparables (g : GradoDeEquiparacion) : Bool :=
  !g.existenDiferenciasSignificativas || g.losAjustesEliminanLasDiferencias

example : GradoDeEquiparacion.sonEquiparables ⟨false, false⟩ = true := by decide
example : GradoDeEquiparacion.sonEquiparables ⟨true, false⟩ = false := by decide
example : GradoDeEquiparacion.sonEquiparables ⟨true, true⟩ = true := by decide

/-- [RIS 17.4] Una diferencia significativa que los ajustes no eliminan impide tener las operaciones por
equiparables. -/
theorem unaDiferenciaNoAjustadaImpideLaEquiparacion (g : GradoDeEquiparacion)
    (h1 : g.existenDiferenciasSignificativas = true) (h2 : g.losAjustesEliminanLasDiferencias = false) :
    g.sonEquiparables = false := by
  simp [GradoDeEquiparacion.sonEquiparables, h1, h2]

/-- [RIS 17.5] [RIS 16.1.b).3.º] El análisis de comparabilidad forma parte de la documentación del contribuyente y
cumple la obligación del número 3.º de la letra b) del apartado 1 del art. 16: no es un análisis separado que pueda
aportarse fuera de esa documentación. -/
def elAnalisisFormaParteDeLaDocumentacionDelContribuyente (seIncluyeEnLaDocumentacion : Bool) : Bool :=
  seIncluyeEnLaDocumentacion

example : elAnalisisFormaParteDeLaDocumentacionDelContribuyente true = true := by decide
example : elAnalisisFormaParteDeLaDocumentacionDelContribuyente false = false := by decide

/-- [RIS 17.5] Un análisis de comparabilidad que no se incorpora a la documentación del contribuyente no cumple la
obligación del art. 16.1.b).3.º. -/
theorem fueraDeLaDocumentacionNoCumpleElArticulo16 :
    elAnalisisFormaParteDeLaDocumentacionDelContribuyente false = false := rfl

/-- [RIS 17.6] Factores que determinan el método de valoración más adecuado: el grado de comparabilidad, la
naturaleza de la operación y la información sobre las operaciones equiparables. -/
structure FactoresDelMetodo where
  /-- Se ha valorado el grado de comparabilidad. -/
  gradoDeComparabilidad : Bool
  /-- Se ha valorado la naturaleza de la operación. -/
  naturalezaDeLaOperacion : Bool
  /-- Se ha valorado la información disponible sobre las operaciones equiparables. -/
  informacionSobreOperacionesEquiparables : Bool
  deriving Repr, DecidableEq

/-- [RIS 17.6] El método se determina atendiendo a los tres factores del apartado 6. -/
def FactoresDelMetodo.permiteElegirElMetodo (f : FactoresDelMetodo) : Bool :=
  f.gradoDeComparabilidad && f.naturalezaDeLaOperacion && f.informacionSobreOperacionesEquiparables

example : FactoresDelMetodo.permiteElegirElMetodo ⟨true, true, true⟩ = true := by decide
example : FactoresDelMetodo.permiteElegirElMetodo ⟨true, false, true⟩ = false := by decide

/-- [RIS 17.6] Sin información sobre las operaciones equiparables no se puede fijar el método más
adecuado. -/
theorem sinComparablesNoSeDeterminaElMetodo (f : FactoresDelMetodo)
    (h : f.informacionSobreOperacionesEquiparables = false) : f.permiteElegirElMetodo = false := by
  simp [FactoresDelMetodo.permiteElegirElMetodo, h]

/-- [RIS 17.7] Cuando, a pesar de no existir datos suficientes, se ha podido determinar un rango de valores
que cumple razonablemente el principio de libre competencia, se pueden utilizar medidas estadísticas para
minimizar el riesgo de error provocado por defectos en la comparabilidad. -/
def admiteMedidasEstadisticas (datosSuficientes existeUnRangoQueCumpleElPrincipio : Bool) : Bool :=
  !datosSuficientes && existeUnRangoQueCumpleElPrincipio

example : admiteMedidasEstadisticas false true = true := by decide
example : admiteMedidasEstadisticas true true = false := by decide
example : admiteMedidasEstadisticas false false = false := by decide

/-- [RIS 17.7] Las medidas estadísticas del apartado 7 sólo proceden cuando faltan datos suficientes y, aun
así, se ha determinado un rango de valores que cumple el principio de libre competencia. -/
theorem sinRangoNoHayMedidasEstadisticas (d : Bool) :
    admiteMedidasEstadisticas d false = false := by
  cases d <;> decide

/-! ### Art. 18 — acuerdos de reparto de costes -/

/-- [RIS 18] Elementos que han de incluir los acuerdos de reparto de costes de bienes y servicios suscritos
por el contribuyente. -/
structure AcuerdoDeRepartoDeCostes where
  /-- Identificación de las demás personas o entidades participantes. -/
  identificacionDeLosParticipantes : Bool
  /-- Ámbito de las actividades y proyectos específicos cubiertos. -/
  ambitoDeLasActividades : Bool
  /-- Duración del acuerdo. -/
  duracion : Bool
  /-- Criterios para cuantificar el reparto de los beneficios esperados entre los partícipes. -/
  criteriosDeRepartoDeBeneficios : Bool
  /-- Forma de cálculo de las respectivas aportaciones. -/
  formaDeCalculoDeLasAportaciones : Bool
  /-- Especificación de las tareas y responsabilidades de los partícipes. -/
  tareasYResponsabilidades : Bool
  /-- Consecuencias de la adhesión o retirada de los partícipes. -/
  consecuenciasDeAdhesionORetiro : Bool
  /-- Disposiciones para adaptar el acuerdo a una modificación de las circunstancias económicas. -/
  adaptacionALasCircunstanciasEconomicas : Bool
  deriving Repr, DecidableEq

/-- [RIS 18] El acuerdo cumple el art. 18 cuando contiene los ocho elementos que enumera. -/
def AcuerdoDeRepartoDeCostes.estaCompleto (a : AcuerdoDeRepartoDeCostes) : Bool :=
  a.identificacionDeLosParticipantes && a.ambitoDeLasActividades && a.duracion &&
    a.criteriosDeRepartoDeBeneficios && a.formaDeCalculoDeLasAportaciones &&
      a.tareasYResponsabilidades && a.consecuenciasDeAdhesionORetiro &&
        a.adaptacionALasCircunstanciasEconomicas

example : AcuerdoDeRepartoDeCostes.estaCompleto
    ⟨true, true, true, true, true, true, true, true⟩ = true := by decide
example : AcuerdoDeRepartoDeCostes.estaCompleto
    ⟨true, true, true, true, true, true, true, false⟩ = false := by decide

/-- [RIS 18] Un acuerdo de reparto de costes que no prevé cómo adaptarse a una modificación de las
circunstancias económicas no cumple el art. 18. -/
theorem sinClausulaDeAdaptacionElAcuerdoNoCumple (a : AcuerdoDeRepartoDeCostes)
    (h : a.adaptacionALasCircunstanciasEconomicas = false) : a.estaCompleto = false := by
  simp [AcuerdoDeRepartoDeCostes.estaCompleto, h]

/-! ## Título I, capítulo VI. Reglas de valoración y procedimiento de comprobación (arts. 19 y 20) -/

/-- [RIS 19.1] Cuando la comprobación de las operaciones vinculadas no es el objeto único de la
regularización, la propuesta de liquidación se documenta en un acta distinta, en la que se justifica la
regularización por aplicación del art. 18 de la Ley del Impuesto, y la liquidación derivada de esa acta
tiene carácter provisional conforme al art. 101.4.b) de la Ley 58/2003. -/
def seDocumentaEnActaDistintaYProvisional (laComprobacionEsElObjetoUnico : Bool) : Bool :=
  !laComprobacionEsElObjetoUnico

example : seDocumentaEnActaDistintaYProvisional false = true := by decide
example : seDocumentaEnActaDistintaYProvisional true = false := by decide

/-- [RIS 19.1] Si la comprobación de las operaciones vinculadas es el objeto único de la regularización no
hay acta distinta ni, por tanto, liquidación provisional por esta causa. -/
theorem conObjetoUnicoNoHayActaDistinta :
    seDocumentaEnActaDistintaYProvisional true = false := rfl

/-- [RIS 19.2] Vía que se abre a las demás personas o entidades vinculadas afectadas, según haya recurrido o
no el contribuyente contra la liquidación provisional. -/
inductive ViaDeLasDemasVinculadas where
  /-- Si el contribuyente interpone recurso o reclamación, se les notifica la liquidación y el procedimiento
  revisor para que puedan personarse en él. -/
  | personarseEnElProcedimientoRevisor
  /-- Si el contribuyente no recurre, se les notifica la liquidación para que puedan optar de forma conjunta
  por el recurso de reposición o la reclamación económico-administrativa. -/
  | optarConjuntamentePorElRecursoOReclamacion
  deriving Repr, DecidableEq

/-- [RIS 19.2] En los dos casos se notifica a las demás vinculadas afectadas: cambia el objeto de la
notificación, no su procedencia. -/
def viaDeLasDemasVinculadas (seInterpusoRecursoOReclamacion : Bool) : ViaDeLasDemasVinculadas :=
  if seInterpusoRecursoOReclamacion then .personarseEnElProcedimientoRevisor
  else .optarConjuntamentePorElRecursoOReclamacion

example : viaDeLasDemasVinculadas true = .personarseEnElProcedimientoRevisor := by decide
example : viaDeLasDemasVinculadas false = .optarConjuntamentePorElRecursoOReclamacion := by decide

/-- [RIS 19.2] Las dos vías son excluyentes: la que se abre depende de si el contribuyente ha recurrido o
no. -/
theorem lasDosViasDeLasVinculadasSonDistintas (b : Bool) :
    viaDeLasDemasVinculadas b = .personarseEnElProcedimientoRevisor →
      viaDeLasDemasVinculadas b ≠ .optarConjuntamentePorElRecursoOReclamacion := by
  cases b <;> decide

/-- [RIS 19.3] Una vez firme la liquidación practicada al contribuyente, la Administración regulariza de
oficio la situación de las demás personas o entidades vinculadas, salvo que ya lo hubieran hecho con
carácter previo. -/
def procedeLaRegularizacionDeOficio (laLiquidacionEsFirme yaSeRegularizaron : Bool) : Bool :=
  laLiquidacionEsFirme && !yaSeRegularizaron

example : procedeLaRegularizacionDeOficio true false = true := by decide
example : procedeLaRegularizacionDeOficio true true = false := by decide
example : procedeLaRegularizacionDeOficio false false = false := by decide

/-- [RIS 19.3] Sin firmeza de la liquidación no procede regularizar de oficio a las demás vinculadas, por
mucho que no se hayan regularizado. -/
theorem sinFirmezaNoHayRegularizacionDeOficio (ya : Bool) :
    procedeLaRegularizacionDeOficio false ya = false := by
  cases ya <;> decide

/-- [RIS 20.1] [RIS 20.2] La diferencia entre el valor convenido y el valor de mercado tiene el
tratamiento fiscal que corresponda a la naturaleza de las rentas puestas de manifiesto, salvo que se
proceda a la restitución patrimonial entre las personas o entidades vinculadas, que el contribuyente ha de
justificar antes de que se dicte la liquidación que aplique ese tratamiento. -/
def seAplicaElTratamientoDeLaDiferencia (seJustificoLaRestitucionAntesDeLaLiquidacion : Bool) : Bool :=
  !seJustificoLaRestitucionAntesDeLaLiquidacion

example : seAplicaElTratamientoDeLaDiferencia false = true := by decide
example : seAplicaElTratamientoDeLaDiferencia true = false := by decide

/-- [RIS 20.2] La restitución patrimonial justificada antes de la liquidación excluye el tratamiento fiscal
de la diferencia entre valor convenido y valor de mercado. -/
theorem laRestitucionJustificadaExcluyeElTratamiento :
    seAplicaElTratamientoDeLaDiferencia true = false := rfl

/-! ## Título IV, capítulo II. Obligación de retener e ingresar a cuenta (arts. 60 a 68) -/

/-! ### Art. 60 — rentas sujetas a retención o ingreso a cuenta -/

/-- [RIS 60.1] Rentas respecto de las que debe practicarse retención como pago a cuenta del Impuesto sobre
Sociedades del perceptor. -/
inductive RentaSujetaARetencion where
  /-- a) Rentas derivadas de la participación en fondos propios, de la cesión a terceros de capitales propios
  y las restantes del art. 25 de la Ley 35/2006. -/
  | rendimientosDeCapitalYCesionDeCapitalesPropios
  /-- b) Premios derivados de la participación en juegos, concursos, rifas o combinaciones aleatorias. -/
  | premiosDeJuegosConcursosRifasOCombinacionesAleatorias
  /-- c) Contraprestaciones por la atribución de cargos de administrador o consejero en otras sociedades. -/
  | contraprestacionesPorCargosDeAdministradorOConsejero
  /-- d) Rentas procedentes de la cesión del derecho a la explotación de la imagen. -/
  | cesionDelDerechoALaExplotacionDeLaImagen
  /-- e) Rentas del arrendamiento o subarrendamiento de inmuebles urbanos. -/
  | arrendamientoOSubarrendamientoDeInmueblesUrbanos
  /-- f) Rentas de la transmisión o reembolso de acciones o participaciones de instituciones de inversión
  colectiva. -/
  | transmisionOReembolsoDeInstitucionesDeInversionColectiva
  /-- g) Rentas de la reducción de capital con devolución de aportaciones y de la distribución de la prima de
  emisión de sociedades de inversión de capital variable no sometidas al tipo general. -/
  | reduccionDeCapitalYPrimaDeEmisionDeSociedadesDeInversion
  deriving Repr, DecidableEq

/-- [RIS 60.1] Las siete rentas del apartado 1. -/
def rentasSujetasARetencion : List RentaSujetaARetencion :=
  [.rendimientosDeCapitalYCesionDeCapitalesPropios, .premiosDeJuegosConcursosRifasOCombinacionesAleatorias,
   .contraprestacionesPorCargosDeAdministradorOConsejero, .cesionDelDerechoALaExplotacionDeLaImagen,
   .arrendamientoOSubarrendamientoDeInmueblesUrbanos, .transmisionOReembolsoDeInstitucionesDeInversionColectiva,
   .reduccionDeCapitalYPrimaDeEmisionDeSociedadesDeInversion]

/-- [RIS 60.1] La renta es de las sujetas a retención cuando está entre las siete letras del apartado 1. -/
def estaSujetaARetencion (renta : RentaSujetaARetencion) : Bool :=
  rentasSujetasARetencion.elem renta

example : estaSujetaARetencion .cesionDelDerechoALaExplotacionDeLaImagen = true := by decide
example : estaSujetaARetencion .arrendamientoOSubarrendamientoDeInmueblesUrbanos = true := by decide

/-- [RIS 60.1] Todas las rentas de las letras a) a g) están sujetas a retención. -/
theorem todasLasRentasDelApartado1EstanSujetas (renta : RentaSujetaARetencion) :
    estaSujetaARetencion renta = true := by
  cases renta <;> decide

/-- [RIS 60.2] Cuando un mismo contrato comprende prestaciones de servicios o la cesión de bienes inmuebles
junto con la cesión de bienes y derechos del art. 25.4 de la Ley 35/2006, la retención se practica sobre el
importe total. -/
def seRetieneSobreElImporteTotal (comprendeServiciosOCesionDeInmuebles comprendeBienesDelArticulo25_4 :
    Bool) : Bool :=
  comprendeServiciosOCesionDeInmuebles && comprendeBienesDelArticulo25_4

example : seRetieneSobreElImporteTotal true true = true := by decide
example : seRetieneSobreElImporteTotal true false = false := by decide

/-- [RIS 60.2] Cuando un mismo contrato comprende el arriendo, subarriendo o cesión de fincas rústicas junto
con otros bienes muebles, no se practica retención, excepto si se trata del arrendamiento o cesión de negocios
o minas. -/
def seRetieneEnElArriendoDeFincasRusticas (esArrendamientoOCesionDeNegociosOMinas : Bool) : Bool :=
  esArrendamientoOCesionDeNegociosOMinas

example : seRetieneEnElArriendoDeFincasRusticas false = false := by decide
example : seRetieneEnElArriendoDeFincasRusticas true = true := by decide

/-- [RIS 60.2] Con un contrato mixto de servicios o inmuebles y bienes del art. 25.4 de la Ley 35/2006, la
retención alcanza al importe total, no sólo a la parte de los bienes del apartado 4. -/
theorem elContratoMixtoSeRetieneSobreElTotal :
    seRetieneSobreElImporteTotal true true = true := rfl

/-- [RIS 60.3] Cuando las rentas sujetas se satisfacen o abonan en especie, procede un ingreso a cuenta. -/
def procedeElIngresoACuenta (seSatisfaceEnEspecie : Bool) : Bool :=
  seSatisfaceEnEspecie

example : procedeElIngresoACuenta true = true := by decide
example : procedeElIngresoACuenta false = false := by decide

/-- [RIS 60.3] La satisfacción en especie de una renta sujeta determina siempre ingreso a cuenta. -/
theorem laRentaEnEspecieDeterminaIngresoACuenta :
    procedeElIngresoACuenta true = true := rfl

/-! ### Art. 61 — excepciones a la obligación de retener y de ingresar a cuenta -/

/-- [RIS 61] Supuestos en que no existe obligación de retener ni de ingresar a cuenta, en el orden de las
letras del precepto. -/
inductive ExcepcionDeRetener where
  /-- a) Rendimientos de valores del Banco de España que sean instrumento regulador de intervención en el
  mercado monetario y rendimientos de las Letras del Tesoro. -/
  | letrasDelTesoroYValoresDelBancoDeEspana
  /-- b) Intereses que constituyan derecho a favor del Tesoro como contraprestación de préstamos al crédito
  oficial. -/
  | interesesAFavorDelTesoro
  /-- c) Intereses y comisiones de préstamos que sean ingreso de entidades de crédito y establecimientos
  financieros de crédito inscritos en los registros especiales del Banco de España. -/
  | interesesYComisionesDeEntidadesDeCredito
  /-- d) Intereses de operaciones de préstamo, crédito o anticipo de la Sociedad Estatal de Participaciones
  Industriales con sociedades de participación mayoritaria. -/
  | interesesDeLaSEPI
  /-- e) Intereses percibidos por sociedades de valores, empresas de servicios de inversión, entidades de
  contrapartida central y entidades gestoras de sistemas de pagos respecto de determinadas garantías. -/
  | interesesDeSociedadesDeValoresYEntidadesDeContrapartida
  /-- f) Primas de conversión de obligaciones en acciones. -/
  | primasDeConversionDeObligaciones
  /-- g) Rentas de la distribución de la prima de emisión por entidades distintas de las de la letra g) del
  art. 60.1. -/
  | primaDeEmisionDeOtrasEntidades
  /-- h) Beneficios percibidos por una sociedad matriz residente de sus filiales residentes en otros Estados
  miembros, con los requisitos del art. 14.1.h) del texto refundido de la Ley del Impuesto sobre la Renta de no
  Residentes. -/
  | beneficiosDeFilialesEnOtrosEstadosMiembros
  /-- i) Rendimientos del arrendamiento y subarrendamiento de inmuebles urbanos en los cuatro supuestos
  numerados, entre ellos la renta que no supera 900 euros anuales. -/
  | arrendamientoDeInmueblesUrbanos
  /-- j) Rendimientos exigibles entre una agrupación de interés económico y sus socios o entre una unión
  temporal y sus empresas miembros. -/
  | rendimientosEntreAgrupacionesYUnionesTemporales
  /-- k) Rendimientos de participaciones hipotecarias, préstamos u otros derechos de crédito que sean ingreso de
  fondos de titulización. -/
  | rendimientosDeFondosDeTitulizacion
  /-- l) Rendimientos de cuentas en el exterior satisfechos por establecimientos permanentes en el extranjero
  de entidades de crédito y establecimientos financieros residentes. -/
  | cuentasEnElExterior
  /-- m) Rendimientos satisfechos a entidades que gocen de exención por el Impuesto en virtud de un tratado
  internacional suscrito por España. -/
  | entidadesExentasPorTratadoInternacional
  /-- n) Dividendos, intereses y demás rendimientos satisfechos entre sociedades de un grupo que tribute en el
  régimen de consolidación fiscal. -/
  | grupoDeConsolidacionFiscal
  /-- ñ) Dividendos repartidos por agrupaciones de interés económico y uniones temporales que correspondan a
  socios que soportan la imputación y procedan de períodos en que la entidad tributó en el régimen especial. -/
  | enieDividendosDeAgrupacionesYUnionesTemporales
  /-- o) Rentas obtenidas por las entidades exentas del art. 9.1 de la Ley del Impuesto. -/
  | entidadesExentasDelArticulo9
  /-- p) Dividendos o participaciones en beneficios a que se refiere el art. 21.1 de la Ley del Impuesto. -/
  | dividendosDelArticulo21
  /-- q) Rentas de activos financieros representados mediante anotaciones en cuenta y negociados en un mercado
  secundario oficial español o en el Mercado Alternativo de Renta Fija. -/
  | activosFinancierosAnotadosEnCuentaYNegociados
  /-- r) Premios del art. 60.1.b) que no superen 300 euros y premios de loterías y apuestas exentos del
  gravamen especial de la disposición adicional trigésima tercera de la Ley 35/2006. -/
  | premiosHastaTrescientosEuros
  /-- s) Rentas de Deuda emitida por Administraciones públicas de países de la OCDE y activos financieros
  negociados en mercados organizados de dichos países. -/
  | deudaDeLaOCDE
  /-- t) Rentas de la transmisión o reembolso de instituciones de inversión colectiva obtenidas por las
  instituciones de los párrafos 1.º y 2.º, con la categoría de la Comisión Nacional del Mercado de Valores. -/
  | institucionesDeInversionColectivaDeInversionMinima
  /-- u) Cantidades satisfechas por entidades aseguradoras a fondos de pensiones por el aseguramiento de planes
  de pensiones y por los fondos de pensiones abiertos por reintegro o movilización de participaciones. -/
  | cantidadesDeAseguradorasYFondosDePensiones
  /-- v) Rentas obtenidas por el cambio de activos en que están invertidas las provisiones de los seguros de
  vida en los que el tomador asume el riesgo de la inversión. -/
  | segurosDeVidaConRiesgoDelTomador
  /-- w) Rentas del ejercicio de funciones de liquidación de entidades aseguradoras y de procesos concursales
  obtenidas por el Consorcio de Compensación de Seguros. -/
  | rentasDelConsorcioDeCompensacionDeSeguros
  /-- x) Renta puesta de manifiesto por la variación de compromisos por pensiones instrumentados en un seguro
  colectivo con plan de financiación. -/
  | compromisosPorPensionesConPlanDeFinanciacion
  /-- y) Rentas del reembolso o transmisión de participaciones de fondos cotizados y de instituciones de
  inversión colectiva extranjeras análogas. -/
  | fondosCotizadosEInstitucionesAnalogas
  /-- z) Remuneraciones y compensaciones por derechos económicos que perciban las entidades de contrapartida
  central por operaciones de préstamo de valores. -/
  | entidadesDeContrapartidaCentralPorPrestamoDeValores
  deriving Repr, DecidableEq

/-- [RIS 61] Los veintisiete supuestos de excepción de las letras a) a z), en el orden del precepto. -/
def excepcionesDeRetener : List ExcepcionDeRetener :=
  [.letrasDelTesoroYValoresDelBancoDeEspana, .interesesAFavorDelTesoro, .interesesYComisionesDeEntidadesDeCredito,
   .interesesDeLaSEPI, .interesesDeSociedadesDeValoresYEntidadesDeContrapartida, .primasDeConversionDeObligaciones,
   .primaDeEmisionDeOtrasEntidades, .beneficiosDeFilialesEnOtrosEstadosMiembros, .arrendamientoDeInmueblesUrbanos,
   .rendimientosEntreAgrupacionesYUnionesTemporales, .rendimientosDeFondosDeTitulizacion, .cuentasEnElExterior,
   .entidadesExentasPorTratadoInternacional, .grupoDeConsolidacionFiscal, .enieDividendosDeAgrupacionesYUnionesTemporales,
   .entidadesExentasDelArticulo9, .dividendosDelArticulo21, .activosFinancierosAnotadosEnCuentaYNegociados,
   .premiosHastaTrescientosEuros, .deudaDeLaOCDE, .institucionesDeInversionColectivaDeInversionMinima,
   .cantidadesDeAseguradorasYFondosDePensiones, .segurosDeVidaConRiesgoDelTomador,
   .rentasDelConsorcioDeCompensacionDeSeguros, .compromisosPorPensionesConPlanDeFinanciacion,
   .fondosCotizadosEInstitucionesAnalogas, .entidadesDeContrapartidaCentralPorPrestamoDeValores]

-- Las letras de la a) a la z) son veintisiete: el recuento queda fijado por el kernel.
example : excepcionesDeRetener.length = 27 := by decide

/-- [RIS 61.r)] Importe del premio por debajo del cual no se practica retención: 300 euros. -/
def umbralDelPremioSinRetencion : Centimos :=
  euros 300

/-- [RIS 61.i).2.º] Renta anual por debajo de la cual el arrendamiento de inmueble urbano a un mismo
arrendador no soporta retención: 900 euros. -/
def umbralDeLaRentaDeArrendamientoSinRetencion : Centimos :=
  euros 900

example : umbralDelPremioSinRetencion = 30000 := by decide
example : umbralDeLaRentaDeArrendamientoSinRetencion = 90000 := by decide

/-- [RIS 61.i)] Los cuatro supuestos numerados en que el arrendamiento o subarrendamiento de bienes
inmuebles urbanos no soporta retención ni ingreso a cuenta. La excepción de la letra i) no es una sola
regla con un umbral: son cuatro supuestos independientes, de modo que basta con que concurra el que se
invoca. -/
inductive SupuestoDeLaLetraI where
  /-- 1.º Arrendamiento de vivienda por empresas para sus empleados. -/
  | viviendaDeLaEmpresaParaSusEmpleados
  /-- 2.º Renta satisfecha por el arrendatario a un mismo arrendador que no supera 900 euros anuales. -/
  | rentaQueNoSuperaLosNovecientosEuros
  /-- 3.º Arrendador clasificado en el grupo 861 (u otro epígrafe que faculte el arrendamiento) cuya cuota,
  calculada sobre el valor catastral con las reglas del grupo 861, no sea cero; el arrendador ha de
  acreditarlo frente al arrendatario. -/
  | arrendadorDelGrupo861ConCuotaDistintaDeCero
  /-- 4.º Rendimientos de los contratos de arrendamiento financiero del art. 106 de la Ley del Impuesto que
  tengan por objeto bienes inmuebles urbanos. -/
  | arrendamientoFinancieroDeInmueblesUrbanos
  /-- Ninguno de los cuatro: la excepción de la letra i) no concurre y se practica retención. -/
  | ningunoDeLosCuatro
  deriving Repr, DecidableEq

/-- [RIS 61] Datos del supuesto de hecho a efectos de las excepciones del art. 61. -/
structure SupuestoDeExcepcion where
  /-- Excepción que se invoca. -/
  excepcion : ExcepcionDeRetener
  /-- Entidad de crédito o financiera que formaliza con sus clientes contratos de cuentas basados en los
  activos de las letras a), q) y s). -/
  entidadDeCreditoConContratoDeCuenta : Bool
  /-- Los intereses o rendimientos proceden de obligaciones, bonos u otros títulos emitidos por entidades
  públicas o privadas, nacionales o extranjeras, que integran la cartera de valores de la entidad de
  crédito: el último párrafo de la letra c) desplaza la excepción. -/
  laRentaProcedeDeTitulosDeLaCarteraDeValores : Bool
  /-- Importe del premio, para la letra r). -/
  importeDelPremio : Centimos
  /-- Supuesto numerado de la letra i) que se invoca. -/
  supuestoDeLaLetraI : SupuestoDeLaLetraI
  /-- Renta anual satisfecha por el arrendatario a un mismo arrendador, para el número 2.º de la letra i). -/
  rentaAnualDelArrendamiento : Centimos
  /-- La entidad perceptora es una entidad exenta del art. 9.1 de la Ley del Impuesto, para la letra o). -/
  laPerceptoraEsEntidadExenta : Bool
  /-- La entidad perceptora ha comunicado que concurren los requisitos del art. 21 de la Ley, para la letra
  p). -/
  laPerceptoraComunicoLosRequisitos : Bool
  deriving Repr, DecidableEq

/-- [RIS 61] Existe obligación de retener o de ingresar a cuenta en el supuesto: en las letras a), q) y s) la
excepción no alcanza a las entidades de crédito y financieras que formalizan contratos de cuenta con sus
clientes; en la letra c) no alcanza a los intereses y rendimientos de los títulos que integran la cartera de
valores de esas entidades; en la letra r) sólo quedan exentos los premios que no superan 300 euros; en la
letra i) hay retención salvo que concurra alguno de los cuatro supuestos numerados, y el número 2.º exige
además que la renta no supere 900 euros anuales; y en las letras o) y p) la excepción exige la condición de
entidad exenta y la comunicación de la perceptora, respectivamente. -/
def existeObligacionDeRetener (s : SupuestoDeExcepcion) : Bool :=
  match s.excepcion with
  | .letrasDelTesoroYValoresDelBancoDeEspana => s.entidadDeCreditoConContratoDeCuenta
  | .interesesYComisionesDeEntidadesDeCredito => s.laRentaProcedeDeTitulosDeLaCarteraDeValores
  | .activosFinancierosAnotadosEnCuentaYNegociados => s.entidadDeCreditoConContratoDeCuenta
  | .deudaDeLaOCDE => s.entidadDeCreditoConContratoDeCuenta
  | .premiosHastaTrescientosEuros => umbralDelPremioSinRetencion < s.importeDelPremio
  | .arrendamientoDeInmueblesUrbanos =>
      match s.supuestoDeLaLetraI with
      | .viviendaDeLaEmpresaParaSusEmpleados => false
      | .rentaQueNoSuperaLosNovecientosEuros =>
          umbralDeLaRentaDeArrendamientoSinRetencion < s.rentaAnualDelArrendamiento
      | .arrendadorDelGrupo861ConCuotaDistintaDeCero => false
      | .arrendamientoFinancieroDeInmueblesUrbanos => false
      | .ningunoDeLosCuatro => true
  | .entidadesExentasDelArticulo9 => !s.laPerceptoraEsEntidadExenta
  | .dividendosDelArticulo21 => !s.laPerceptoraComunicoLosRequisitos
  | _ => false

/-- [RIS 61] Supuesto de excepción sin ninguno de los datos especiales del precepto. -/
def SupuestoDeExcepcion.de (excepcion : ExcepcionDeRetener) : SupuestoDeExcepcion :=
  { excepcion := excepcion
    entidadDeCreditoConContratoDeCuenta := false
    laRentaProcedeDeTitulosDeLaCarteraDeValores := false
    importeDelPremio := 0
    supuestoDeLaLetraI := .ningunoDeLosCuatro
    rentaAnualDelArrendamiento := 0
    laPerceptoraEsEntidadExenta := false
    laPerceptoraComunicoLosRequisitos := false }

/-- [RIS 61.i)] Supuesto de la letra i) en que concurre el número 2.º, con la renta anual satisfecha. -/
def SupuestoDeExcepcion.deRentaDeArrendamiento (rentaAnual : Centimos) : SupuestoDeExcepcion :=
  { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
    supuestoDeLaLetraI := .rentaQueNoSuperaLosNovecientosEuros
    rentaAnualDelArrendamiento := rentaAnual }

example : existeObligacionDeRetener (SupuestoDeExcepcion.de .grupoDeConsolidacionFiscal) = false := by
  decide
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .primasDeConversionDeObligaciones) = false := by
  decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
    importeDelPremio := euros 300 } = false := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
    importeDelPremio := euros 301 } = true := by decide
example : existeObligacionDeRetener (SupuestoDeExcepcion.deRentaDeArrendamiento (euros 900)) = false := by
  decide
example : existeObligacionDeRetener (SupuestoDeExcepcion.deRentaDeArrendamiento (euros 901)) = true := by
  decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
    supuestoDeLaLetraI := .viviendaDeLaEmpresaParaSusEmpleados
    rentaAnualDelArrendamiento := euros 5000 } = false := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
    supuestoDeLaLetraI := .arrendadorDelGrupo861ConCuotaDistintaDeCero
    rentaAnualDelArrendamiento := euros 5000 } = false := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
    supuestoDeLaLetraI := .arrendamientoFinancieroDeInmueblesUrbanos
    rentaAnualDelArrendamiento := euros 5000 } = false := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
    supuestoDeLaLetraI := .ningunoDeLosCuatro
    rentaAnualDelArrendamiento := euros 5000 } = true := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .letrasDelTesoroYValoresDelBancoDeEspana with
    entidadDeCreditoConContratoDeCuenta := true } = true := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .interesesYComisionesDeEntidadesDeCredito with
    laRentaProcedeDeTitulosDeLaCarteraDeValores := true } = true := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .interesesYComisionesDeEntidadesDeCredito with
    laRentaProcedeDeTitulosDeLaCarteraDeValores := false } = false := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .entidadesExentasDelArticulo9 with
    laPerceptoraEsEntidadExenta := true } = false := by decide
example : existeObligacionDeRetener { SupuestoDeExcepcion.de .dividendosDelArticulo21 with
    laPerceptoraComunicoLosRequisitos := false } = true := by decide

/-- [RIS 61.r)] Un premio superior a 300 euros no queda amparado por la excepción de la letra r) y soporta
retención. -/
theorem elPremioQueSuperaLosTrescientosSoportaRetencion (importe : Centimos)
    (h : umbralDelPremioSinRetencion < importe) :
    existeObligacionDeRetener { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
      importeDelPremio := importe } = true :=
  decide_eq_true h

/-- [RIS 61.r)] [RIS 60.3] [Criterios] Excepción del premio de hasta 300 euros cuando el premio se satisface en
especie, que es el supuesto del ingreso a cuenta: con la lectura adoptada la excepción alcanza también al ingreso y
con la alternativa no lo alcanza, de modo que siempre hay obligación de ingresar. -/
def excepcionDelPremioEnEspecie (importeDelPremio : Centimos) (c : Criterios := {}) : Bool :=
  c.laExcepcionDeLosPremiosDe300EurosAlcanzaAlIngresoACuenta &&
    !(umbralDelPremioSinRetencion < importeDelPremio)

example : excepcionDelPremioEnEspecie (euros 200) = true := by decide
example : excepcionDelPremioEnEspecie (euros 200)
    { laExcepcionDeLosPremiosDe300EurosAlcanzaAlIngresoACuenta := false } = false := by decide
example : excepcionDelPremioEnEspecie (euros 400) = false := by decide

/-- [RIS 61.r)] [RIS 60.3] Con la lectura adoptada, un premio en especie de 300 euros o menos no soporta ingreso a
cuenta; con la alternativa, sí. -/
theorem elPremioEnEspeciePequenioNoSoportaIngresoACuenta (importe : Centimos)
    (h : importe ≤ umbralDelPremioSinRetencion) :
    excepcionDelPremioEnEspecie importe = true ∧
      excepcionDelPremioEnEspecie importe
        { laExcepcionDeLosPremiosDe300EurosAlcanzaAlIngresoACuenta := false } = false := by
  have h' : ¬ umbralDelPremioSinRetencion < importe := Nat.not_lt.mpr h
  refine ⟨?_, ?_⟩ <;> simp [excepcionDelPremioEnEspecie, h']

/-- [RIS 61.a), q), s)] La excepción de las letras a), q) y s) no alcanza a las entidades de crédito y demás
entidades financieras que formalizan con sus clientes contratos de cuentas basadas en esos activos. -/
theorem laEntidadConContratoDeCuentaRetieneSobreLasLetras :
    existeObligacionDeRetener { SupuestoDeExcepcion.de .letrasDelTesoroYValoresDelBancoDeEspana with
      entidadDeCreditoConContratoDeCuenta := true } = true := rfl

/-! ### Art. 62 — sujetos obligados a retener o a efectuar un ingreso a cuenta -/

/-- [RIS 62.1] Personas y entidades obligadas a retener o a ingresar a cuenta cuando satisfacen rentas de las
del art. 60. -/
inductive SujetoObligado where
  /-- a) Las personas jurídicas y demás entidades, incluidas las comunidades de bienes y de propietarios y las
  entidades en régimen de atribución de rentas. -/
  | personaJuridicaODemasEntidades
  /-- b) Los contribuyentes del Impuesto sobre la Renta de las Personas Físicas que ejerzan actividades
  económicas, cuando satisfagan rentas en el ejercicio de sus actividades. -/
  | personaFisicaEnActividadEconomica
  /-- c) Las personas físicas, jurídicas y demás entidades no residentes que operen en España mediante
  establecimiento permanente. -/
  | noResidenteConEstablecimientoPermanente
  /-- El que se limita a efectuar una simple mediación de pago (art. 62.2), que no se considera que satisface
  la renta. -/
  | simpleMediacionDePago
  deriving Repr, DecidableEq

/-- [RIS 62.1] [RIS 62.2] Está obligado a retener el que satisface la renta; no lo está el que se limita a una
simple mediación de pago, salvo que sea entidad depositaria de valores extranjeros de residentes o gestione su
cobro y las rentas no hayan soportado retención previa en España. -/
def SujetoObligado.estaObligado (s : SujetoObligado) (esDepositariaDeValoresExtranjeros
    soportoRetencionPreviaEnEspana : Bool) : Bool :=
  match s with
  | .simpleMediacionDePago => esDepositariaDeValoresExtranjeros && !soportoRetencionPreviaEnEspana
  | _ => true

example : SujetoObligado.personaJuridicaODemasEntidades.estaObligado false false = true := by decide
example : SujetoObligado.personaFisicaEnActividadEconomica.estaObligado false false = true := by decide
example : SujetoObligado.simpleMediacionDePago.estaObligado false false = false := by decide
example : SujetoObligado.simpleMediacionDePago.estaObligado true false = true := by decide
example : SujetoObligado.simpleMediacionDePago.estaObligado true true = false := by decide

/-- [RIS 62.2] La simple mediación de pago no obliga a retener salvo que la depositaria de valores extranjeros
opere sobre rentas que no han soportado retención previa en España. -/
theorem laDepositariaSoloRetieneSinRetencionPrevia :
    SujetoObligado.simpleMediacionDePago.estaObligado true true = false ∧
      SujetoObligado.simpleMediacionDePago.estaObligado true false = true := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS 62.3] En el caso de premios está obligado a retener o a ingresar a cuenta la persona o entidad que los
satisface. -/
def esElObligadoEnLosPremios (esQuienSatisfaceElPremio : Bool) : Bool :=
  esQuienSatisfaceElPremio

example : esElObligadoEnLosPremios true = true := by decide
example : esElObligadoEnLosPremios false = false := by decide

/-- [RIS 62.3] En los premios la obligación no recae en quien media en el pago, sino en quien satisface el premio. -/
theorem enLosPremiosRetieneQuienLosSatisface :
    esElObligadoEnLosPremios true = true := rfl

/-- [RIS 62.4] [RIS 62.5] [RIS 62.6] [RIS 62.7] [RIS 62.8] Supuesto de hecho de la retención sobre activos
financieros, participaciones e instituciones de inversión colectiva. -/
inductive SupuestoDeRetencionSobreActivos where
  /-- 62.4.a) Rendimientos obtenidos en la amortización o reembolso de activos financieros. -/
  | amortizacionOReembolsoDeActivoFinanciero
  /-- 62.4.a) Amortización en la que se encomienda a una entidad financiera la materialización de la operación. -/
  | amortizacionEncomendadaAUnaEntidadFinanciera
  /-- 62.4.a) Instrumentos de giro convertidos en activos financieros, a su vencimiento. -/
  | instrumentoDeGiroConvertidoAlVencimiento
  /-- 62.4.b) Rendimientos de la transmisión canalizada por una o varias instituciones financieras. -/
  | transmisionCanalizadaPorUnaEntidadFinanciera
  /-- 62.4.c) Supuestos no recogidos en los anteriores. -/
  | supuestoNoRecogidoEnLosAnteriores
  /-- 62.5 Transmisiones de valores de la Deuda del Estado. -/
  | transmisionDeDeudaDelEstado
  /-- 62.6.a) Reembolso de participaciones de fondos de inversión. -/
  | reembolsoDeParticipacionesDeFondosDeInversion
  /-- 62.6.b) Recompra de acciones por una sociedad de inversión de capital variable no cotizada. -/
  | recompraDeAccionesPorUnaSociedadDeInversion
  /-- 62.6.c) Instituciones de inversión colectiva domiciliadas en el extranjero. -/
  | institucionDeInversionColectivaExtranjera
  /-- 62.6.d) Gestoras que operan en régimen de libre prestación de servicios. -/
  | gestoraEnLibrePrestacionDeServicios
  /-- 62.6.e) Supuestos en que no procede la práctica de retención: paga a cuenta el socio o partícipe. -/
  | sinRetencionPracticable
  /-- 62.7 Reducción de capital con devolución de aportaciones y distribución de la prima de emisión por
  sociedades de inversión de capital variable no sometidas al tipo general. -/
  | reduccionDeCapitalOPrimaDeEmisionPorSicav
  /-- 62.7 Instituciones de inversión colectiva de la Directiva 2009/65/CE. -/
  | institucionDeLaDirectiva2009_65
  /-- 62.7 Organismos de inversión colectiva equivalentes registrados en otro Estado. -/
  | organismoEquivalenteRegistradoEnOtroEstado
  /-- 62.7 Último párrafo: supuestos en que no procede retención y paga a cuenta el socio o partícipe. -/
  | sinRetencionPracticableEnLaReduccionDeCapital
  /-- 62.8 Operaciones en España de entidades aseguradoras domiciliadas en otro Estado miembro del Espacio
  Económico Europeo que operan en libre prestación de servicios. -/
  | aseguradoraDelEEEEnLibrePrestacionDeServicios
  deriving Repr, DecidableEq

/-- [RIS 62.4] [RIS 62.5] [RIS 62.6] [RIS 62.7] [RIS 62.8] Persona o entidad obligada a retener en cada
supuesto. -/
inductive Retenedor where
  /-- La persona o entidad emisora. -/
  | laEntidadEmisora
  /-- La entidad financiera encargada de la materialización de la operación. -/
  | laEntidadFinancieraEncargadaDeLaOperacion
  /-- El fedatario público o la institución financiera que interviene en la presentación al cobro. -/
  | elFedatarioOInstitucionFinancieraQueIntervieneAlCobro
  /-- El banco, caja o entidad financiera que actúa por cuenta del transmitente. -/
  | laEntidadFinancieraQueActuaPorCuentaDelTransmitente
  /-- El fedatario público que obligatoriamente debe intervenir en la operación. -/
  | elFedatarioPublicoQueDebeIntervenir
  /-- La entidad gestora del Mercado de Deuda Pública en Anotaciones. -/
  | laEntidadGestoraDelMercadoDeDeudaPublica
  /-- La sociedad gestora del fondo. -/
  | laSociedadGestora
  /-- La entidad comercializadora. -/
  | laEntidadComercializadora
  /-- La propia sociedad de inversión de capital variable. -/
  | laPropiaSociedadDeInversion
  /-- El representante designado conforme al art. 55.7 y la disposición adicional segunda de la Ley 35/2003. -/
  | elRepresentanteDesignado
  /-- La propia sociedad. -/
  | laPropiaSociedad
  /-- La entidad depositaria de los valores o que tiene encargada la gestión de cobro. -/
  | laEntidadDepositaria
  /-- La entidad aseguradora domiciliada en otro Estado miembro del Espacio Económico Europeo. -/
  | laEntidadAseguradora
  /-- El socio o partícipe, que efectúa el pago a cuenta cuando no procede la retención. -/
  | elSocioOParticipe
  deriving Repr, DecidableEq

/-- [RIS 62.4] [RIS 62.5] [RIS 62.6] [RIS 62.7] [RIS 62.8] Obligado a retener en cada supuesto, según las
letras de los apartados 4 a 8. -/
def retenedorDe : SupuestoDeRetencionSobreActivos → Retenedor
  | .amortizacionOReembolsoDeActivoFinanciero => .laEntidadEmisora
  | .amortizacionEncomendadaAUnaEntidadFinanciera => .laEntidadFinancieraEncargadaDeLaOperacion
  | .instrumentoDeGiroConvertidoAlVencimiento => .elFedatarioOInstitucionFinancieraQueIntervieneAlCobro
  | .transmisionCanalizadaPorUnaEntidadFinanciera => .laEntidadFinancieraQueActuaPorCuentaDelTransmitente
  | .supuestoNoRecogidoEnLosAnteriores => .elFedatarioPublicoQueDebeIntervenir
  | .transmisionDeDeudaDelEstado => .laEntidadGestoraDelMercadoDeDeudaPublica
  | .reembolsoDeParticipacionesDeFondosDeInversion => .laSociedadGestora
  | .recompraDeAccionesPorUnaSociedadDeInversion => .laPropiaSociedadDeInversion
  | .institucionDeInversionColectivaExtranjera => .laEntidadComercializadora
  | .gestoraEnLibrePrestacionDeServicios => .elRepresentanteDesignado
  | .sinRetencionPracticable => .elSocioOParticipe
  | .reduccionDeCapitalOPrimaDeEmisionPorSicav => .laPropiaSociedad
  | .institucionDeLaDirectiva2009_65 => .laEntidadComercializadora
  | .organismoEquivalenteRegistradoEnOtroEstado => .laEntidadDepositaria
  | .sinRetencionPracticableEnLaReduccionDeCapital => .elSocioOParticipe
  | .aseguradoraDelEEEEnLibrePrestacionDeServicios => .laEntidadAseguradora

example : retenedorDe .amortizacionOReembolsoDeActivoFinanciero = .laEntidadEmisora := by decide
example : retenedorDe .transmisionCanalizadaPorUnaEntidadFinanciera =
    .laEntidadFinancieraQueActuaPorCuentaDelTransmitente := by decide
example : retenedorDe .transmisionDeDeudaDelEstado = .laEntidadGestoraDelMercadoDeDeudaPublica := by decide
example : retenedorDe .sinRetencionPracticable = .elSocioOParticipe := by decide

/-- [RIS 62.6.e)] [RIS 62.7] Cuando no procede la práctica de retención, el obligado a efectuar el pago a
cuenta es el socio o partícipe, no la entidad que interviene en la operación. -/
theorem sinRetencionPagaACuentaElSocioOParticipe :
    retenedorDe .sinRetencionPracticable = .elSocioOParticipe ∧
      retenedorDe .sinRetencionPracticableEnLaReduccionDeCapital = .elSocioOParticipe := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS 62.9] Obligaciones que asume el sujeto obligado a retener. -/
inductive ObligacionDelRetenedor where
  /-- Practicar la retención. -/
  | retener
  /-- Efectuar el ingreso en el Tesoro. -/
  | ingresarEnElTesoro
  deriving Repr, DecidableEq

/-- [RIS 62.9] Subsiste la obligación correspondiente: el incumplimiento de la obligación de retener no excusa
de la de ingresar en el Tesoro. -/
def subsisteLaObligacion (obligacion : ObligacionDelRetenedor) (sePracticoLaRetencion : Bool) : Bool :=
  match obligacion with
  | .retener => sePracticoLaRetencion
  | .ingresarEnElTesoro => true

example : subsisteLaObligacion .ingresarEnElTesoro false = true := by decide
example : subsisteLaObligacion .retener false = false := by decide

/-- [RIS 62.9] Aunque no se haya practicado la retención, el sujeto obligado sigue debiendo ingresar en el
Tesoro. -/
theorem elIncumplimientoDeLaRetencionNoExcusaDelIngreso :
    subsisteLaObligacion .ingresarEnElTesoro false = true := rfl

/-! ### Art. 63 — activos financieros y requisitos de acreditación -/

/-- [RIS 63.1] Es activo financiero con rendimiento implícito el que genera el rendimiento mediante la
diferencia entre el importe satisfecho en la emisión, primera colocación o endoso y el comprometido a reembolsar
al vencimiento, incluidas las primas de emisión, amortización o reembolso y excluidas las bonificaciones o primas
de colocación giradas sobre el precio de emisión que sean ingreso íntegro del mediador. -/
def esRendimientoImplicito (seGeneraPorDiferenciaEntreEmisionYReembolso
    esBonificacionOPrimaDeColocacionDelMediador : Bool) : Bool :=
  seGeneraPorDiferenciaEntreEmisionYReembolso && !esBonificacionOPrimaDeColocacionDelMediador

example : esRendimientoImplicito true false = true := by decide
example : esRendimientoImplicito true true = false := by decide
example : esRendimientoImplicito false false = false := by decide

/-- [RIS 63.2] Es activo financiero con rendimiento explícito el que genera intereses y cualquier otra forma de
retribución pactada como contraprestación a la cesión a terceros de capitales propios que no sea rendimiento
implícito. -/
def esRendimientoExplicito (generaInteresesOCesionDeCapitales esImplicito : Bool) : Bool :=
  generaInteresesOCesionDeCapitales && !esImplicito

example : esRendimientoExplicito true false = true := by decide
example : esRendimientoExplicito true true = false := by decide

/-- [RIS 63.1] [RIS 63.2] Un activo no puede tener a la vez rendimiento implícito y explícito por el mismo
concepto: el explícito excluye lo que ya es implícito. -/
theorem loImplicitoNoEsTambienExplicito (g : Bool) : esRendimientoExplicito g true = false := by
  cases g <;> decide

/-- [RIS 63.3] Activo financiero con rendimiento mixto: sigue el régimen del explícito cuando el efectivo anual
que produzca de esta naturaleza sea igual o superior al tipo de referencia vigente en el momento de la emisión. -/
def sigueElRegimenDelExplicito (efectivoAnualExplicito tipoDeReferenciaVigente : PuntosBasicos) : Bool :=
  tipoDeReferenciaVigente ≤ efectivoAnualExplicito

example : sigueElRegimenDelExplicito 400 300 = true := by decide
example : sigueElRegimenDelExplicito 300 300 = true := by decide
example : sigueElRegimenDelExplicito 299 300 = false := by decide

/-- [RIS 63.3] Porcentaje del tipo efectivo correspondiente al precio medio ponderado de la última subasta del
trimestre precedente que sirve de tipo de referencia: el 80 por ciento con carácter general y el 40 por ciento
en la deuda pública con rendimiento mixto cuyos cupones e importe de amortización se calculan con referencia a un
índice de precios. -/
def porcentajeDelTipoDeReferencia (esDeudaPublicaIndexadaALosPrecios : Bool) : Porcentaje :=
  if esDeudaPublicaIndexadaALosPrecios then 40 else 80

example : porcentajeDelTipoDeReferencia false = 80 := by decide
example : porcentajeDelTipoDeReferencia true = 40 := by decide

/-- [RIS 63.3] La deuda pública indexada a los precios reduce a la mitad el porcentaje del tipo de referencia:
40 por ciento frente al 80 por ciento general. -/
theorem laDeudaIndexadaReduceElPorcentajeALaMitad :
    porcentajeDelTipoDeReferencia true = porcentajeDelTipoDeReferencia false / 2 := by
  decide

/-- [RIS 63.4] Para enajenar u obtener el reembolso de los activos financieros con rendimiento implícito y de los
explícitos sujetos a retención ha de acreditarse la adquisición previa con intervención de los fedatarios o
instituciones financieras obligados a retener y el precio al que se realizó la operación. -/
def seAcreditaLaAdquisicionPrevia (intervinoElFedatarioOEntidadFinanciera constaElPrecioDeLaOperacion : Bool) :
    Bool :=
  intervinoElFedatarioOEntidadFinanciera && constaElPrecioDeLaOperacion

example : seAcreditaLaAdquisicionPrevia true true = true := by decide
example : seAcreditaLaAdquisicionPrevia true false = false := by decide
example : seAcreditaLaAdquisicionPrevia false true = false := by decide

/-- [RIS 63.4] La acreditación exige las dos cosas: la intervención del fedatario o entidad financiera y el precio
de la operación. -/
theorem sinPrecioNoHayAcreditacion (i : Bool) : seAcreditaLaAdquisicionPrevia i false = false := by
  cases i <;> decide

/-- [RIS 63.5] Extremos de la certificación acreditativa de la adquisición de un activo financiero, que se
extiende por triplicado entregándose dos ejemplares al adquirente. -/
structure CertificacionDeAdquisicion where
  /-- a) Fecha de la operación e identificación del activo. -/
  fechaEIdentificacionDelActivo : Bool
  /-- b) Denominación del adquirente. -/
  denominacionDelAdquirente : Bool
  /-- c) Número de identificación fiscal del adquirente o depositante. -/
  numeroDeIdentificacionFiscal : Bool
  /-- d) Precio de adquisición. -/
  precioDeAdquisicion : Bool
  deriving Repr, DecidableEq

/-- [RIS 63.5] La certificación está completa con los cuatro extremos de las letras a) a d). -/
def CertificacionDeAdquisicion.estaCompleta (c : CertificacionDeAdquisicion) : Bool :=
  c.fechaEIdentificacionDelActivo && c.denominacionDelAdquirente && c.numeroDeIdentificacionFiscal &&
    c.precioDeAdquisicion

example : CertificacionDeAdquisicion.estaCompleta ⟨true, true, true, true⟩ = true := by decide
example : CertificacionDeAdquisicion.estaCompleta ⟨true, true, true, false⟩ = false := by decide

/-- [RIS 63.5] Sin el precio de adquisición la certificación no acredita la adquisición del activo. -/
theorem sinPrecioLaCertificacionNoAcredita (c : CertificacionDeAdquisicion)
    (h : c.precioDeAdquisicion = false) : c.estaCompleta = false := by
  simp [CertificacionDeAdquisicion.estaCompleta, h]

/-- [RIS 63.6] Las instituciones financieras y los fedatarios públicos se abstienen de mediar o intervenir en la
transmisión cuando el transmitente no justifica su adquisición conforme al art. 63. -/
def seAbstieneDeIntervenir (elTransmitenteJustificaLaAdquisicion : Bool) : Bool :=
  !elTransmitenteJustificaLaAdquisicion

example : seAbstieneDeIntervenir false = true := by decide
example : seAbstieneDeIntervenir true = false := by decide

/-- [RIS 63.7] El emisor no puede reembolsar el activo cuando el tenedor no acredita su adquisición previa
mediante la certificación, y la cantidad se constituye en depósito a disposición de la autoridad judicial. -/
def procedeElReembolso (elTenedorAcreditaLaAdquisicion : Bool) : Bool :=
  elTenedorAcreditaLaAdquisicion

example : procedeElReembolso false = false := by decide
example : procedeElReembolso true = true := by decide

/-- [RIS 63.7] La falta de acreditación impide el reembolso y obliga a constituir depósito judicial: el emisor
no puede liberarse entregando el importe al tenedor. -/
theorem sinAcreditacionNoHayReembolsoNiEntregaAlTenedor :
    procedeElReembolso false = false := rfl

/-- [RIS 63.8] En caso de extravío del certificado justificativo, el tenedor puede solicitar un duplicado a quien
lo emitió, que hará constar su carácter de duplicado y su fecha de expedición. -/
def procedeElDuplicado (seExtravioElCertificado : Bool) : Bool :=
  seExtravioElCertificado

example : procedeElDuplicado true = true := by decide
example : procedeElDuplicado false = false := by decide

/-- [RIS 63.9] En las transmisiones lucrativas el adquirente se subroga en el valor de adquisición del
transmitente en tanto medie justificación suficiente de ese coste. -/
def seSubrogaEnElValorDeAdquisicion (esTransmisionLucrativa justificacionSuficienteDelCoste : Bool) : Bool :=
  esTransmisionLucrativa && justificacionSuficienteDelCoste

example : seSubrogaEnElValorDeAdquisicion true true = true := by decide
example : seSubrogaEnElValorDeAdquisicion true false = false := by decide
example : seSubrogaEnElValorDeAdquisicion false true = false := by decide

/-- [RIS 63.9] Sin justificación suficiente del coste no hay subrogación en el valor de adquisición del
transmitente. -/
theorem sinJustificacionDelCosteNoHaySubrogacion (t : Bool) :
    seSubrogaEnElValorDeAdquisicion t false = false := by
  cases t <;> decide

/-! ### Art. 64 — base para el cálculo de la obligación de retener e ingresar a cuenta -/

/-- [RIS 64.1] Con carácter general, la base de la retención es la contraprestación íntegra exigible o
satisfecha. -/
def baseDeLaRetencion (contraprestacionIntegra : Centimos) : Centimos :=
  contraprestacionIntegra

example : baseDeLaRetencion (euros 10000) = euros 10000 := by decide

/-- [RIS 64.1] En el arrendamiento o subarrendamiento de inmuebles urbanos la base está constituida por todos
los conceptos que se satisfagan al arrendador, excluido el Impuesto sobre el Valor Añadido. -/
def baseDeLaRetencionPorArrendamiento (conceptosSatisfechosAlArrendador ivaRepercutido : Centimos) : Centimos :=
  conceptosSatisfechosAlArrendador - ivaRepercutido

example : baseDeLaRetencionPorArrendamiento (euros 12100) (euros 2100) = euros 10000 := by decide
example : baseDeLaRetencionPorArrendamiento (euros 10000) 0 = euros 10000 := by decide

/-- [RIS 64.1] El Impuesto sobre el Valor Añadido repercutido no forma parte de la base de la retención del
arrendamiento: la base nunca lo incluye. -/
theorem elIvaNoFormaParteDeLaBaseDelArrendamiento (conceptos iva : Centimos) :
    baseDeLaRetencionPorArrendamiento conceptos iva = conceptos - iva := rfl

/-- [RIS 64.2] En la amortización, reembolso o transmisión de activos financieros la base es la diferencia
positiva entre el valor de amortización, reembolso o transmisión y el de adquisición o suscripción, sin minorar
los gastos accesorios a la operación. -/
def baseDeActivosFinancieros (valorDeAmortizacionReembolsoOTransmision valorDeAdquisicionOSuscripcion :
    Centimos) : Centimos :=
  valorDeAmortizacionReembolsoOTransmision - valorDeAdquisicionOSuscripcion

example : baseDeActivosFinancieros (euros 10500) (euros 10000) = euros 500 := by decide
example : baseDeActivosFinancieros (euros 9500) (euros 10000) = 0 := by decide

/-- [RIS 64.2] Si el valor de reembolso no supera el de adquisición la base es cero: no hay rendimiento
positivo que someter a retención. -/
theorem sinGananciaNoHayBaseEnLosActivosFinancieros (valor valorAdquisicion : Centimos)
    (h : valor ≤ valorAdquisicion) : baseDeActivosFinancieros valor valorAdquisicion = 0 := by
  unfold baseDeActivosFinancieros
  exact Nat.sub_eq_zero_of_le h

/-- [RIS 64.3] Cuando la retención deriva de premios, la base es el importe del premio. -/
def baseDeLosPremios (importeDelPremio : Centimos) : Centimos :=
  importeDelPremio

example : baseDeLosPremios (euros 5000) = euros 5000 := by decide

/-- [RIS 64.4] En las instituciones de inversión colectiva la base es la diferencia entre el valor de
transmisión o reembolso y el de adquisición, entendiendo que los valores transmitidos o reembolsados son los
adquiridos en primer lugar. -/
def costeDeLosValoresTransmitidos : List (Centimos × Nat) → Nat → Centimos
  | [], _ => 0
  | (precio, unidades) :: resto, transmitidas =>
      if transmitidas ≤ unidades then precio * transmitidas
      else precio * unidades + costeDeLosValoresTransmitidos resto (transmitidas - unidades)

example : costeDeLosValoresTransmitidos [(euros 10, 100)] 40 = euros 400 := by decide
example : costeDeLosValoresTransmitidos [(euros 10, 100), (euros 20, 100)] 150 =
    euros 1000 + euros 1000 := by decide
example : costeDeLosValoresTransmitidos [(euros 10, 0), (euros 20, 100)] 50 = euros 1000 := by decide
example : costeDeLosValoresTransmitidos [] 50 = 0 := by decide

/-- [RIS 64.4] Sin unidades transmitidas no hay coste de adquisición que oponer al valor de reembolso. -/
theorem sinUnidadesTransmitidasNoHayCoste (lotes : List (Centimos × Nat)) :
    costeDeLosValoresTransmitidos lotes 0 = 0 := by
  induction lotes with
  | nil => rfl
  | cons lote resto ih =>
    obtain ⟨precio, unidades⟩ := lote
    simp [costeDeLosValoresTransmitidos]

/-- [RIS 64.4] La base en las instituciones de inversión colectiva, con el criterio de antigüedad: valor de
transmisión o reembolso menos el coste de los valores adquiridos en primer lugar. -/
def baseDeInstitucionesDeInversionColectiva (valorDeTransmisionOReembolso : Centimos)
    (lotes : List (Centimos × Nat)) (unidadesTransmitidas : Nat) : Centimos :=
  valorDeTransmisionOReembolso - costeDeLosValoresTransmitidos lotes unidadesTransmitidas

example : baseDeInstitucionesDeInversionColectiva (euros 1300) [(euros 10, 100)] 40 = euros 900 := by decide

/-- [RIS 64.5] Cuando el ingreso a cuenta deriva de rentas en especie, la base es el valor de mercado del bien,
que se obtiene incrementando en un 20 por ciento el valor de adquisición o coste para el pagador. -/
def valorDeMercadoDeLaRentaEnEspecie (valorDeAdquisicionOCosteParaElPagador : Centimos) : Centimos :=
  valorDeAdquisicionOCosteParaElPagador * 120 / 100

example : valorDeMercadoDeLaRentaEnEspecie (euros 1000) = euros 1200 := by decide
example : valorDeMercadoDeLaRentaEnEspecie 0 = 0 := by decide

/-- [RIS 64.5] El valor de mercado de la renta en especie es al menos el coste para el pagador: el incremento
del 20 por ciento nunca reduce la base. -/
theorem elValorDeMercadoEnEspecieNoBajaDelCoste (coste : Centimos) :
    coste ≤ valorDeMercadoDeLaRentaEnEspecie coste := by
  unfold valorDeMercadoDeLaRentaEnEspecie
  calc coste = coste * 100 / 100 := (Nat.mul_div_cancel coste (by decide : 0 < 100)).symm
    _ ≤ coste * 120 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_left coste (by decide : 100 ≤ 120))

/-- [RIS 64.6] Cuando no puede probarse la contraprestación íntegra, la Administración puede computar como tal
una cantidad que, restada la retención procedente, arroje la efectivamente percibida. -/
def contraprestacionImputable (cantidadEfectivamentePercibida : Centimos) (porcentaje : PuntosBasicos) :
    Centimos :=
  cantidadEfectivamentePercibida * 10000 / (10000 - porcentaje)

example : contraprestacionImputable (euros 8100) 1900 = euros 10000 := by decide
example : contraprestacionImputable (euros 10000) 0 = euros 10000 := by decide

/-- [RIS 64.6] La contraprestación así calculada nunca es inferior a la cantidad percibida. -/
theorem laContraprestacionImputableNoBajaDeLoPercibido (cantidad : Centimos) (pb : PuntosBasicos)
    (h : pb < 10000) : cantidad ≤ contraprestacionImputable cantidad pb := by
  unfold contraprestacionImputable
  rw [Nat.le_div_iff_mul_le (Nat.sub_pos_of_lt h)]
  exact Nat.mul_le_mul_left cantidad (Nat.sub_le 10000 pb)

/-- [RIS 64.7] Cuando la obligación deriva del ajuste secundario del art. 18.11 de la Ley del Impuesto, la base
es la diferencia entre el valor convenido y el valor de mercado. -/
def baseDelAjusteSecundario (valorConvenido valorDeMercado : Centimos) : Centimos :=
  valorConvenido - valorDeMercado

example : baseDelAjusteSecundario (euros 12000) (euros 10000) = euros 2000 := by decide

/-- [RIS 64.7] Si el valor convenido no supera el de mercado no hay ajuste secundario que someter a retención. -/
theorem sinExcesoDelValorConvenidoNoHayAjusteSecundario (convenido mercado : Centimos)
    (h : convenido ≤ mercado) : baseDelAjusteSecundario convenido mercado = 0 := by
  unfold baseDelAjusteSecundario
  exact Nat.sub_eq_zero_of_le h

/-- [RIS 64.8] En las rentas de la letra g) del art. 60.1 la base de la retención es la cuantía a integrar en la
base imponible calculada según el art. 17.6 de la Ley del Impuesto, que llega aquí como dato. -/
def baseDeLaReduccionDeCapitalYPrimaDeEmision (cuantiaSegunElArticulo17_6 : Centimos) : Centimos :=
  cuantiaSegunElArticulo17_6

example : baseDeLaReduccionDeCapitalYPrimaDeEmision (euros 5000) = euros 5000 := by decide

/-- [RIS 64.8] En la reducción de capital y en la prima de emisión la base no es el importe entregado al socio, sino
la cuantía que resulta del art. 17.6 de la Ley del Impuesto. -/
theorem laBaseDeLaReduccionEsLaDelArticulo17_6 (importeEntregado cuantia : Centimos) (h : cuantia ≠ importeEntregado) :
    baseDeLaReduccionDeCapitalYPrimaDeEmision cuantia ≠ importeEntregado := by
  simp [baseDeLaReduccionDeCapitalYPrimaDeEmision, h]

/-! ### Art. 65 — nacimiento de la obligación de retener y de ingresar a cuenta -/

/-- [RIS 65.1] La obligación nace en el momento de la exigibilidad de la renta o en el del pago o entrega si es
anterior. -/
def fechaDeNacimiento (fechaDeExigibilidad fechaDePago : Fecha) : Fecha :=
  if fechaDePago.esAnterior fechaDeExigibilidad then fechaDePago else fechaDeExigibilidad

example : fechaDeNacimiento ⟨2026, 6, 30⟩ ⟨2026, 3, 15⟩ = ⟨2026, 3, 15⟩ := by decide
example : fechaDeNacimiento ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ = ⟨2026, 6, 30⟩ := by decide

/-- [RIS 65.1] Si el pago es anterior a la exigibilidad, la obligación nace con el pago. -/
theorem elPagoAnteriorAdelantaElNacimiento (exigibilidad pago : Fecha)
    (h : pago.esAnterior exigibilidad = true) : fechaDeNacimiento exigibilidad pago = pago := by
  simp [fechaDeNacimiento, h]

/-- [RIS 65.1] Si el pago no es anterior, la obligación nace con la exigibilidad de la renta. -/
theorem sinPagoAnteriorNaceConLaExigibilidad (exigibilidad pago : Fecha)
    (h : pago.esAnterior exigibilidad = false) : fechaDeNacimiento exigibilidad pago = exigibilidad := by
  simp [fechaDeNacimiento, h]

/-- [RIS 65.1] Los dividendos son exigibles en la fecha establecida en el acuerdo de distribución o, a falta de
ella, a partir del día siguiente al de su adopción. -/
def fechaDeExigibilidadDeLosDividendos (fechaDelAcuerdo : Option Fecha)
    (fechaDeAdopcionDelAcuerdo : Fecha) : Fecha :=
  match fechaDelAcuerdo with
  | some f => f
  | none => LeyEspanola.IS.GestionYRetenciones.diaSiguiente fechaDeAdopcionDelAcuerdo

example : fechaDeExigibilidadDeLosDividendos (some ⟨2026, 7, 1⟩) ⟨2026, 6, 20⟩ = ⟨2026, 7, 1⟩ := by decide
example : fechaDeExigibilidadDeLosDividendos none ⟨2026, 6, 20⟩ = ⟨2026, 6, 21⟩ := by decide
example : fechaDeExigibilidadDeLosDividendos none ⟨2026, 6, 30⟩ = ⟨2026, 7, 1⟩ := by decide

/-- [RIS 65.1] A falta de fecha en el acuerdo de distribución, los dividendos son exigibles al día siguiente de
su adopción: el vencimiento pasa al día 1 del mes siguiente al final de mes y al año siguiente al 31 de
diciembre. -/
theorem sinFechaEnElAcuerdoLosDividendosVencenAlDiaSiguiente :
    fechaDeExigibilidadDeLosDividendos none ⟨2026, 6, 30⟩ = ⟨2026, 7, 1⟩ ∧
      fechaDeExigibilidadDeLosDividendos none ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS 65.2] [RIS 65.3] En los rendimientos de la amortización, reembolso o transmisión de activos financieros
y en las transmisiones o reembolsos de instituciones de inversión colectiva, la obligación nace cuando se
formaliza la operación, cualesquiera que sean las condiciones de cobro pactadas. -/
inductive MomentoDeNacimiento where
  /-- Exigibilidad de la renta o pago anterior (apartado 1). -/
  | exigibilidadOPagoAnterior
  /-- Formalización de la operación (apartados 2 y 3). -/
  | formalizacionDeLaOperacion
  deriving Repr, DecidableEq

/-- [RIS 65.2] [RIS 65.3] Momento del nacimiento según la renta de que se trate. -/
def momentoDeNacimiento (esActivoFinancieroOInstitucionDeInversionColectiva : Bool) : MomentoDeNacimiento :=
  if esActivoFinancieroOInstitucionDeInversionColectiva then .formalizacionDeLaOperacion
  else .exigibilidadOPagoAnterior

example : momentoDeNacimiento true = .formalizacionDeLaOperacion := by decide
example : momentoDeNacimiento false = .exigibilidadOPagoAnterior := by decide

/-- [RIS 65.2] [RIS 65.3] En los activos financieros y en las instituciones de inversión colectiva no rige la
regla del pago anterior: la obligación nace con la formalización de la operación. -/
theorem enLosActivosFinancierosNaceConLaFormalizacion :
    momentoDeNacimiento true ≠ .exigibilidadOPagoAnterior := by decide

/-! ### Art. 66 — porcentaje de retención e ingreso a cuenta -/

/-- [RIS 66.a)] Porcentaje general de retención o ingreso a cuenta: el 19 por ciento. -/
def porcentajeGeneralDeRetencion : PuntosBasicos :=
  1900

/-- [RIS 66.b)] Porcentaje aplicable a las rentas de la cesión del derecho a la explotación de la imagen: el 24
por ciento. -/
def porcentajeDeRetencionDeLaImagen : PuntosBasicos :=
  2400

/-- [RIS 66.c)] Porcentaje aplicable a los premios de loterías y apuestas sujetos y no exentos del gravamen
especial de la disposición adicional trigésima tercera de la Ley 35/2006: el 20 por ciento. -/
def porcentajeDeRetencionDePremiosDeLoterias : PuntosBasicos :=
  2000

example : porcentajeGeneralDeRetencion = 1900 := by decide
example : porcentajeDeRetencionDeLaImagen = 2400 := by decide
example : porcentajeDeRetencionDePremiosDeLoterias = 2000 := by decide

/-- [RIS 66] Rentas a efectos del porcentaje de retención del art. 66. -/
inductive TipoDeRentaARetener where
  /-- Renta sujeta al porcentaje general. -/
  | general
  /-- Rentas de la cesión del derecho a la explotación de la imagen. -/
  | imagen
  /-- Premios de loterías y apuestas sujetos y no exentos. -/
  | premiosDeLoteriasYApuestas
  /-- Rentas del arrendamiento o subarrendamiento de inmuebles urbanos. -/
  | arrendamientoDeInmueblesUrbanos
  deriving Repr, DecidableEq

/-- [RIS 66] Porcentaje de retención o ingreso a cuenta: el general del 19 por ciento, que se divide por dos en
las rentas del arrendamiento o subarrendamiento de inmuebles urbanos situados en Ceuta, Melilla o sus
dependencias obtenidas por entidades domiciliadas en esos territorios o que operen en ellos mediante
establecimiento o sucursal; el 24 por ciento de la imagen y el 20 por ciento de los premios de loterías y
apuestas. -/
def porcentajeDeRetencion (tipo : TipoDeRentaARetener)
    (esArrendamientoUrbanoDeCeutaOMelillaPorEntidadAlliDomiciliadaOConEstablecimiento : Bool) :
    PuntosBasicos :=
  match tipo with
  | .general => porcentajeGeneralDeRetencion
  | .imagen => porcentajeDeRetencionDeLaImagen
  | .premiosDeLoteriasYApuestas => porcentajeDeRetencionDePremiosDeLoterias
  | .arrendamientoDeInmueblesUrbanos =>
      if esArrendamientoUrbanoDeCeutaOMelillaPorEntidadAlliDomiciliadaOConEstablecimiento then
        porcentajeGeneralDeRetencion / 2
      else porcentajeGeneralDeRetencion

example : porcentajeDeRetencion .general false = 1900 := by decide
example : porcentajeDeRetencion .arrendamientoDeInmueblesUrbanos false = 1900 := by decide
example : porcentajeDeRetencion .arrendamientoDeInmueblesUrbanos true = 950 := by decide
example : porcentajeDeRetencion .imagen false = 2400 := by decide
example : porcentajeDeRetencion .premiosDeLoteriasYApuestas false = 2000 := by decide

/-- [RIS 66.a)] En Ceuta y Melilla el porcentaje del arrendamiento urbano se divide por dos: 950 puntos básicos
frente a los 1.900 del resto del territorio. -/
theorem enCeutaYMelillaElPorcentajeSeDividePorDos :
    porcentajeDeRetencion .arrendamientoDeInmueblesUrbanos true =
      porcentajeDeRetencion .arrendamientoDeInmueblesUrbanos false / 2 := by
  decide

/-- [RIS 66.a)] El porcentaje de Ceuta y Melilla no alcanza a las rentas de la imagen, que soportan el 24 por
ciento con independencia del territorio. -/
theorem laImagenNoSeReduceEnCeutaYMelilla (c : Bool) :
    porcentajeDeRetencion .imagen c = porcentajeGeneralDeRetencion + 500 := by
  cases c <;> decide

/-- [RIS 66] Ningún porcentaje de retención del art. 66 excede del 100 por ciento. -/
theorem ningunPorcentajeExcedeDelCien (tipo : TipoDeRentaARetener) (c : Bool) :
    porcentajeDeRetencion tipo c ≤ 10000 := by
  cases tipo <;> cases c <;> decide

/-! ### Art. 67 — importe de la retención o del ingreso a cuenta -/

/-- [RIS 67] El importe de la retención o del ingreso a cuenta se determina aplicando el porcentaje a la base de
cálculo. -/
def importeDeLaRetencion (base : Centimos) (tipo : TipoDeRentaARetener)
    (esArrendamientoUrbanoDeCeutaOMelilla : Bool) : Centimos :=
  aplicarPuntosBasicos base (porcentajeDeRetencion tipo esArrendamientoUrbanoDeCeutaOMelilla)

example : importeDeLaRetencion (euros 10000) .general false = euros 1900 := by decide
example : importeDeLaRetencion (euros 10000) .imagen false = euros 2400 := by decide
example : importeDeLaRetencion (euros 10000) .premiosDeLoteriasYApuestas false = euros 2000 := by decide
example : importeDeLaRetencion (euros 10000) .arrendamientoDeInmueblesUrbanos true = euros 950 := by decide

/-- [RIS 67] La retención nunca excede de la base a la que se aplica. -/
theorem laRetencionNoExcedeLaBase (base : Centimos) (tipo : TipoDeRentaARetener) (c : Bool) :
    importeDeLaRetencion base tipo c ≤ base :=
  aplicarPuntosBasicos_le_importe base _ (ningunPorcentajeExcedeDelCien tipo c)

/-! ### Art. 68 — obligaciones del retenedor y del obligado a ingresar a cuenta -/

/-- [RIS 68.1] Meses en que se presenta la declaración trimestral: abril, julio, octubre y enero, por el
trimestre natural inmediato anterior. -/
def esMesDeLaDeclaracionTrimestral (mes : Nat) : Bool :=
  mes = 4 || mes = 7 || mes = 10 || mes = 1

/-- [RIS 68.1] Día del mes dentro de los primeros veinte días naturales. -/
def estaEnLosPrimerosVeinteDiasNaturales (dia : Nat) : Bool :=
  1 ≤ dia && dia ≤ 20

example : esMesDeLaDeclaracionTrimestral 4 = true := by decide
example : esMesDeLaDeclaracionTrimestral 1 = true := by decide
example : esMesDeLaDeclaracionTrimestral 2 = false := by decide
example : estaEnLosPrimerosVeinteDiasNaturales 20 = true := by decide
example : estaEnLosPrimerosVeinteDiasNaturales 21 = false := by decide
example : estaEnLosPrimerosVeinteDiasNaturales 0 = false := by decide

/-- [RIS 68.1] Plazo de la declaración e ingreso trimestral: los primeros veinte días naturales de los meses de
abril, julio, octubre y enero. -/
def estaEnElPlazoTrimestral (fecha : Fecha) : Bool :=
  esMesDeLaDeclaracionTrimestral fecha.mes && estaEnLosPrimerosVeinteDiasNaturales fecha.dia

/-- [RIS 68.1] Cuando el retenedor está en las circunstancias del art. 71.3.1.º del Reglamento del Impuesto
sobre el Valor Añadido, la declaración e ingreso se efectúan en los veinte primeros días naturales de cada mes,
por el mes inmediato anterior. -/
def estaEnElPlazoMensual (fecha : Fecha) : Bool :=
  estaEnLosPrimerosVeinteDiasNaturales fecha.dia

/-- [RIS 68.1] Plazo aplicable según el retenedor sea o no de los del art. 71.3.1.º del Reglamento del Impuesto
sobre el Valor Añadido. -/
def estaEnElPlazoDeDeclaracion (fecha : Fecha) (esDelArticulo71_3_1DelReglamentoDelIVA : Bool) : Bool :=
  if esDelArticulo71_3_1DelReglamentoDelIVA then estaEnElPlazoMensual fecha
  else estaEnElPlazoTrimestral fecha

example : estaEnElPlazoDeDeclaracion ⟨2026, 4, 20⟩ false = true := by decide
example : estaEnElPlazoDeDeclaracion ⟨2026, 4, 21⟩ false = false := by decide
example : estaEnElPlazoDeDeclaracion ⟨2026, 5, 20⟩ false = false := by decide
example : estaEnElPlazoDeDeclaracion ⟨2026, 5, 20⟩ true = true := by decide

/-- [RIS 68.1] El plazo trimestral sólo se abre en los cuatro meses del precepto: el día 20 de mayo no está en
plazo, aunque esté entre los veinte primeros días. -/
theorem mayoNoEsMesDeDeclaracionTrimestral :
    estaEnElPlazoTrimestral ⟨2026, 5, 20⟩ = false := by decide

/-- [RIS 68.1] No procede presentar declaración negativa cuando en el período de la declaración no se han
satisfecho rentas sometidas a retención o ingreso a cuenta. -/
def hayQuePresentarDeclaracion (seSatisfacieronRentasSujetas : Bool) : Bool :=
  seSatisfacieronRentasSujetas

example : hayQuePresentarDeclaracion false = false := by decide
example : hayQuePresentarDeclaracion true = true := by decide

/-- [RIS 68.1] Sin rentas sometidas a retención en el período no hay declaración que presentar: la negativa no
procede. -/
theorem sinRentasSujetasNoHayDeclaracionNegativa :
    hayQuePresentarDeclaracion false = false := rfl

/-- [RIS 68.2] Plazo de la declaración anual de retenciones e ingresos a cuenta: los primeros veinte días
naturales de enero y, si se presenta en soporte directamente legible por ordenador o generado con los módulos de
impresión de la Administración, del 1 al 31 de enero del año siguiente. -/
def estaEnElPlazoDeLaDeclaracionAnual (fecha : Fecha) (enSoporteLegiblePorOrdenador : Bool) : Bool :=
  if enSoporteLegiblePorOrdenador then
    fecha.mes = 1 && 1 ≤ fecha.dia && fecha.dia ≤ 31
  else fecha.mes = 1 && estaEnLosPrimerosVeinteDiasNaturales fecha.dia

example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 20⟩ false = true := by decide
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 21⟩ false = false := by decide
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 21⟩ true = true := by decide
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 31⟩ true = true := by decide
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 2, 1⟩ true = false := by decide

/-- [RIS 68.2] La presentación en soporte legible por ordenador amplía el plazo anual hasta el 31 de enero,
pero no alcanza a febrero. -/
theorem elSoporteInformaticoNoAlcanzaFebrero :
    estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 2, 1⟩ true = false := rfl

/-- [RIS 68.2] Datos de la relación nominativa de perceptores que puede exigirse en la declaración anual. -/
inductive DatoDelPerceptor where
  /-- a) Denominación de la entidad. -/
  | denominacionDeLaEntidad
  /-- b) Número de identificación fiscal. -/
  | numeroDeIdentificacionFiscal
  /-- c) Renta obtenida, con identificación, descripción y naturaleza de los conceptos y ejercicio de
  devengo. -/
  | rentaObtenidaYEjercicio
  /-- d) Retención practicada o ingreso a cuenta efectuado. -/
  | retencionPracticadaOIngresoACuenta
  deriving Repr, DecidableEq

/-- [RIS 68.2] Los cuatro datos de la relación nominativa de perceptores. -/
def datosDelPerceptor : List DatoDelPerceptor :=
  [.denominacionDeLaEntidad, .numeroDeIdentificacionFiscal, .rentaObtenidaYEjercicio,
   .retencionPracticadaOIngresoACuenta]

/-- [RIS 68.2] La relación nominativa está completa con los cuatro datos de las letras a) a d). -/
def relacionNominativaCompleta (datos : List DatoDelPerceptor) : Bool :=
  datosDelPerceptor.all (fun d => datos.elem d)

example : relacionNominativaCompleta datosDelPerceptor = true := by decide
example : relacionNominativaCompleta datosDelPerceptor.tail = false := by decide

/-- [RIS 68.3] La certificación acreditativa de las retenciones e ingresos a cuenta se pone a disposición del
contribuyente con anterioridad al inicio del plazo de declaración del Impuesto. -/
def laCertificacionEstaEnPlazo (fechaDePuestaADisposicion inicioDelPlazoDeDeclaracion : Fecha) : Bool :=
  fechaDePuestaADisposicion.esAnterior inicioDelPlazoDeDeclaracion

example : laCertificacionEstaEnPlazo ⟨2026, 7, 1⟩ ⟨2026, 7, 25⟩ = true := by decide
example : laCertificacionEstaEnPlazo ⟨2026, 7, 25⟩ ⟨2026, 7, 25⟩ = false := by decide

/-- [RIS 68.3] Una certificación puesta a disposición el mismo día en que se abre el plazo de declaración llega
tarde: ha de ser anterior. -/
theorem laCertificacionElPrimerDiaLlegaTarde (f : Fecha) :
    laCertificacionEstaEnPlazo f f = false := by
  unfold laCertificacionEstaEnPlazo
  simp [Fecha.esAnterior]

/-- [RIS 68.4] Los pagadores han de comunicar al contribuyente la retención o ingreso a cuenta practicados en el
momento en que satisfagan las rentas, indicando el porcentaje aplicado. -/
structure ComunicacionAlContribuyente where
  /-- Se comunica en el momento del pago de la renta. -/
  enElMomentoDelPago : Bool
  /-- Se indica el porcentaje aplicado. -/
  constaElPorcentajeAplicado : Bool
  deriving Repr, DecidableEq

/-- [RIS 68.4] La comunicación cumple el apartado 4 con sus dos extremos. -/
def ComunicacionAlContribuyente.estaCompleta (c : ComunicacionAlContribuyente) : Bool :=
  c.enElMomentoDelPago && c.constaElPorcentajeAplicado

example : ComunicacionAlContribuyente.estaCompleta ⟨true, true⟩ = true := by decide
example : ComunicacionAlContribuyente.estaCompleta ⟨true, false⟩ = false := by decide
example : ComunicacionAlContribuyente.estaCompleta ⟨false, true⟩ = false := by decide

/-- [RIS 68.4] Una comunicación que no indica el porcentaje aplicado no cumple el apartado 4. -/
theorem sinPorcentajeLaComunicacionNoCumple (c : ComunicacionAlContribuyente)
    (h : c.constaElPorcentajeAplicado = false) : c.estaCompleta = false := by
  simp [ComunicacionAlContribuyente.estaCompleta, h]

/-! ## Título III, capítulos I a III. Reglas de aplicación de determinados regímenes especiales
(arts. 46 a 49) -/

/-! ### Art. 46 — obligaciones de las agrupaciones de interés económico y de las uniones temporales -/

/-- [RIS 46.1.b)] Conceptos cuyo importe total han de imputar las agrupaciones de interés económico a las
personas o entidades que ostentan los derechos inherentes o la cualidad de socio o empresa miembro residentes en
territorio español o no residentes con establecimiento permanente. -/
inductive ConceptoAImputar where
  /-- 1.º Resultado contable. -/
  | resultadoContable
  /-- 2.º Gastos financieros netos no deducidos por la entidad. -/
  | gastosFinancierosNetosNoDeducidos
  /-- 3.º Reserva de capitalización no aplicada por la entidad. -/
  | reservaDeCapitalizacionNoAplicada
  /-- 4.º Base imponible, minorada o incrementada por la reserva de nivelación. -/
  | baseImponibleConReservaDeNivelacion
  /-- 5.º Base de las deducciones para evitar la doble imposición internacional y porcentaje de participación. -/
  | baseDeLaDobleImposicionInternacional
  /-- 6.º Base de las bonificaciones. -/
  | baseDeLasBonificaciones
  /-- 7.º Base de las deducciones para incentivar determinadas actividades y por inversiones en inmovilizado
  material nuevo. -/
  | baseDeLasDeduccionesParaIncentivarActividades
  /-- 8.º Retenciones e ingresos a cuenta correspondientes a la agrupación. -/
  | retencionesEIngresosACuenta
  deriving Repr, DecidableEq

/-- [RIS 46.1.b)] Los ocho conceptos del apartado 1.b). -/
def conceptosAImputar : List ConceptoAImputar :=
  [.resultadoContable, .gastosFinancierosNetosNoDeducidos, .reservaDeCapitalizacionNoAplicada,
   .baseImponibleConReservaDeNivelacion, .baseDeLaDobleImposicionInternacional, .baseDeLasBonificaciones,
   .baseDeLasDeduccionesParaIncentivarActividades, .retencionesEIngresosACuenta]

/-- [RIS 46.1] Relación de las personas o entidades que ostentan los derechos inherentes o la cualidad de socio o
empresa miembro el último día del período impositivo, que se presenta conjuntamente con la declaración. -/
structure RelacionDeSocios where
  /-- a) Identificación, domicilio fiscal y porcentaje de participación de los socios. -/
  identificacionDomicilioYPorcentaje : Bool
  /-- b) Importe total de las cantidades a imputar por los ocho conceptos. -/
  conceptosImputados : List ConceptoAImputar
  /-- c) Dividendos y participaciones distribuidos con cargo a reservas, distinguiendo los que corresponden a
  ejercicios en que no se aplicó el régimen especial. -/
  dividendosConCargoAReservas : Bool
  deriving Repr, DecidableEq

/-- [RIS 46.1] La relación está completa con la identificación de los socios, los ocho conceptos de la letra b) y
la información de la letra c). -/
def RelacionDeSocios.estaCompleta (r : RelacionDeSocios) : Bool :=
  r.identificacionDomicilioYPorcentaje && conceptosAImputar.all (fun c => r.conceptosImputados.elem c) &&
    r.dividendosConCargoAReservas

example : RelacionDeSocios.estaCompleta ⟨true, conceptosAImputar, true⟩ = true := by decide
example : RelacionDeSocios.estaCompleta ⟨true, conceptosAImputar.dropLast, true⟩ = false := by decide
example : RelacionDeSocios.estaCompleta ⟨false, conceptosAImputar, true⟩ = false := by decide

/-- [RIS 46.1.b)] Si falta cualquiera de los ocho conceptos, la relación de socios no está completa. -/
theorem sinTodosLosConceptosLaRelacionNoEstaCompleta :
    RelacionDeSocios.estaCompleta ⟨true, conceptosAImputar.dropLast, true⟩ = false := by decide

/-- [RIS 46.2] La agrupación ha de notificar a los socios las cantidades totales a imputar y la imputación
individual realizada con los conceptos del apartado 1.b). -/
def seNotificaLaImputacionIndividual (notificadasLasCantidadesTotales notificadaLaImputacionIndividual : Bool) :
    Bool :=
  notificadasLasCantidadesTotales && notificadaLaImputacionIndividual

example : seNotificaLaImputacionIndividual true true = true := by decide
example : seNotificaLaImputacionIndividual true false = false := by decide

/-- [RIS 46.2] La notificación de las cantidades totales no basta: ha de alcanzar también la imputación
individual de cada concepto. -/
theorem laNotificacionDebeSerIndividual :
    seNotificaLaImputacionIndividual true false = false := rfl

/-- [RIS 46.3] Reservas cuya información ha de constar en la memoria de las cuentas anuales a efectos de la no
tributación de los dividendos del art. 43.3 de la Ley del Impuesto. -/
inductive ReservaDeLaMemoria where
  /-- a) Beneficios aplicados a reservas de períodos en que tributaron en régimen general. -/
  | dePeriodosEnRegimenGeneral
  /-- b) Beneficios aplicados a reservas de períodos en que tributaron en el régimen especial, distinguiendo los
  de socios residentes de los de socios no residentes. -/
  | dePeriodosEnRegimenEspecialDeSociosResidentes
  /-- b) La misma reserva, en la parte de socios no residentes. -/
  | dePeriodosEnRegimenEspecialDeSociosNoResidentes
  /-- c) Designación de la reserva aplicada cuando se distribuyan dividendos con cargo a reservas. -/
  | designacionDeLaReservaAplicada
  deriving Repr, DecidableEq

/-- [RIS 46.3] Las cuatro informaciones de las letras a) a c). -/
def reservasDeLaMemoria : List ReservaDeLaMemoria :=
  [.dePeriodosEnRegimenGeneral, .dePeriodosEnRegimenEspecialDeSociosResidentes,
   .dePeriodosEnRegimenEspecialDeSociosNoResidentes, .designacionDeLaReservaAplicada]

/-- [RIS 46.3] La memoria contiene las cuatro informaciones y, en la letra b), la distinción entre socios
residentes y no residentes. -/
def laMemoriaInformaDeLasReservas (informadas : List ReservaDeLaMemoria) : Bool :=
  reservasDeLaMemoria.all (fun r => informadas.elem r)

example : laMemoriaInformaDeLasReservas reservasDeLaMemoria = true := by decide
example : laMemoriaInformaDeLasReservas
    [.dePeriodosEnRegimenGeneral, .dePeriodosEnRegimenEspecialDeSociosResidentes] = false := by decide

/-- [RIS 46.3.b)] La memoria ha de distinguir los beneficios de socios residentes de los de socios no residentes:
una sola mención del régimen especial no basta. -/
theorem hayQueDistinguirSociosResidentesYNoResidentes :
    laMemoriaInformaDeLasReservas [.dePeriodosEnRegimenGeneral,
      .dePeriodosEnRegimenEspecialDeSociosResidentes] = false := rfl

/-- [RIS 46.4] Las menciones en la memoria han de mantenerse mientras existan reservas de las referidas en la
letra b) del apartado 3, aun cuando la entidad no tribute en el régimen especial. -/
def seMantieneLaMencionEnLaMemoria (existenReservasDelRegimenEspecial : Bool)
    (_tributaActualmenteEnElRegimenEspecial : Bool) : Bool :=
  existenReservasDelRegimenEspecial

example : seMantieneLaMencionEnLaMemoria true false = true := by decide
example : seMantieneLaMencionEnLaMemoria false true = false := by decide

/-- [RIS 46.4] La mención en la memoria no depende de que la entidad siga tributando en el régimen especial:
basta con que subsistan las reservas. -/
theorem laMencionNoDependeDelRegimenActual (t : Bool) :
    seMantieneLaMencionEnLaMemoria true t = true := by
  cases t <;> decide

/-- [RIS 46.5] Las obligaciones de información de los apartados 3 y 4 alcanzan también a las sucesivas entidades
que ostenten la titularidad de las reservas del régimen especial. -/
def alcanzaALaEntidadSucesiva (esEntidadSucesivaTitularDeLasReservas : Bool) : Bool :=
  esEntidadSucesivaTitularDeLasReservas

example : alcanzaALaEntidadSucesiva true = true := by decide
example : alcanzaALaEntidadSucesiva false = false := by decide

/-- [RIS 46.5] La entidad que sucede en la titularidad de las reservas queda sujeta a las mismas menciones en la
memoria. -/
theorem laEntidadSucesivaAsumeLaObligacion :
    alcanzaALaEntidadSucesiva true = true := rfl

/-- [RIS 46.6] Entidades del capítulo II del título VII de la Ley del Impuesto a las que alcanzan las
obligaciones del art. 46. -/
inductive EntidadDelCapituloII where
  /-- Agrupación de interés económico, española o europea. -/
  | agrupacionDeInteresEconomico
  /-- Unión temporal de empresas. -/
  | unionTemporalDeEmpresas
  deriving Repr, DecidableEq

/-- [RIS 46.1] [RIS 46.6] Las obligaciones del art. 46 alcanzan a las agrupaciones de interés económico a las
que resulte de aplicación el régimen especial del capítulo II del título VII de la Ley del Impuesto y, en la
medida en que también les resulte de aplicación, a las uniones temporales, respecto de sus empresas miembros
residentes el último día del período impositivo. La aplicación del régimen especial es, por tanto, requisito
de la obligación y no un presupuesto que el modelo pueda dar por supuesto.
Caso: una agrupación de interés económico que no aplica el régimen especial del capítulo II no presenta la
relación de socios del art. 46.1.
Fuente: art. 46.1 RIS (BOE-A-2015-7771): «Las agrupaciones de interés económico, españolas y europeas, a las
que resulte de aplicación el régimen especial previsto en el capítulo II del título VII de la Ley del
Impuesto, deberán presentar (...) una relación de las personas o entidades que ostenten los derechos
inherentes o la cualidad de socio o empresa miembro el último día del período impositivo»; y art. 46.6:
«obligará a las uniones temporales de empresas sujetas al régimen especial previsto en el capítulo II del
título VII de la Ley del Impuesto». -/
def EntidadDelCapituloII.tieneLasObligacionesDelArticulo46
    (leResultaDeAplicacionElRegimenEspecialDelCapituloII : Bool) : EntidadDelCapituloII → Bool
  | .agrupacionDeInteresEconomico => leResultaDeAplicacionElRegimenEspecialDelCapituloII
  | .unionTemporalDeEmpresas => leResultaDeAplicacionElRegimenEspecialDelCapituloII

example : EntidadDelCapituloII.agrupacionDeInteresEconomico.tieneLasObligacionesDelArticulo46 true = true := by
  decide
example : EntidadDelCapituloII.unionTemporalDeEmpresas.tieneLasObligacionesDelArticulo46 true = true := by
  decide
example : EntidadDelCapituloII.agrupacionDeInteresEconomico.tieneLasObligacionesDelArticulo46 false =
    false := by decide

/-- [RIS 46.6] Las uniones temporales de empresas están sujetas a las obligaciones del art. 46 igual que las
agrupaciones de interés económico. -/
theorem laUnionTemporalTieneLasMismasObligaciones (regimen : Bool) :
    EntidadDelCapituloII.unionTemporalDeEmpresas.tieneLasObligacionesDelArticulo46 regimen =
      EntidadDelCapituloII.agrupacionDeInteresEconomico.tieneLasObligacionesDelArticulo46 regimen := rfl

/-- [RIS 46.1] Sin que resulte de aplicación el régimen especial del capítulo II del título VII de la Ley no
hay obligación de presentar la relación de socios, sea la entidad una agrupación o una unión temporal. -/
theorem sinElRegimenEspecialNoHayRelacionDeSocios (e : EntidadDelCapituloII) :
    e.tieneLasObligacionesDelArticulo46 false = false := by
  cases e <;> rfl

/-! ### Art. 47 — aplicación y obligaciones de información del régimen de consolidación fiscal -/

/-- [RIS 47.1] Destinatario de la comunicación del ejercicio de la opción por el régimen de consolidación fiscal
y de las modificaciones censales del art. 57.2. -/
inductive DestinatarioAdministrativo where
  /-- La Delegación de la Agencia Estatal de Administración Tributaria del domicilio fiscal. -/
  | delegacionDelDomicilioFiscal
  /-- La Delegación Especial correspondiente al domicilio fiscal. -/
  | delegacionEspecialDelDomicilioFiscal
  /-- Las Dependencias Regionales de Inspección. -/
  | dependenciasRegionalesDeInspeccion
  /-- La Delegación Central de Grandes Contribuyentes. -/
  | delegacionCentralDeGrandesContribuyentes
  deriving Repr, DecidableEq

/-- [RIS 47.1] [RIS 48.3] [RIS 57.2] Adscripción del contribuyente, que determina el órgano al que se dirigen
la comunicación de la opción por el régimen de consolidación fiscal, la de las operaciones de
reestructuración y las modificaciones censales y solicitudes de baja del índice de entidades. -/
inductive Adscripcion where
  /-- Adscrito a una Dependencia Regional de Inspección. -/
  | dependenciaRegionalDeInspeccion
  /-- Adscrito a la Delegación Central de Grandes Contribuyentes. -/
  | delegacionCentralDeGrandesContribuyentes
  /-- Adscrito a una Delegación ordinaria. -/
  | delegacionOrdinaria
  deriving Repr, DecidableEq

/-- [RIS 47.1] La comunicación se dirige a la Delegación del domicilio fiscal de la entidad representante y, si
la representante está adscrita a ellas, a las Dependencias Regionales de Inspección o a la Delegación Central
de Grandes Contribuyentes. Las dos adscripciones son destinos distintos y no se confunden entre sí.
Caso: una entidad representante adscrita a la Delegación Central de Grandes Contribuyentes dirige la
comunicación de la opción a esa Delegación Central, no a las Dependencias Regionales de Inspección.
Fuente: art. 47.1 RIS (BOE-A-2015-7771): «El ejercicio de la opción por el régimen de consolidación fiscal se
comunicará a la Delegación de la Agencia Estatal de Administración Tributaria del domicilio fiscal de la
entidad representante o a las Dependencias Regionales de Inspección o a la Delegación Central de Grandes
Contribuyentes cuando la entidad representante se halle adscrita a ellas». -/
def destinatarioDeLaComunicacionDeLaOpcion : Adscripcion → DestinatarioAdministrativo
  | .delegacionOrdinaria => .delegacionDelDomicilioFiscal
  | .dependenciaRegionalDeInspeccion => .dependenciasRegionalesDeInspeccion
  | .delegacionCentralDeGrandesContribuyentes => .delegacionCentralDeGrandesContribuyentes

example : destinatarioDeLaComunicacionDeLaOpcion .delegacionOrdinaria =
    .delegacionDelDomicilioFiscal := by decide
example : destinatarioDeLaComunicacionDeLaOpcion .dependenciaRegionalDeInspeccion =
    .dependenciasRegionalesDeInspeccion := by decide
example : destinatarioDeLaComunicacionDeLaOpcion .delegacionCentralDeGrandesContribuyentes =
    .delegacionCentralDeGrandesContribuyentes := by decide

/-- [RIS 47.1] La representante adscrita a la Delegación Central de Grandes Contribuyentes no dirige la
comunicación de la opción a las Dependencias Regionales de Inspección. -/
theorem laRepresentanteDeLaCentralNoSeDirigeALasRegionales :
    destinatarioDeLaComunicacionDeLaOpcion .delegacionCentralDeGrandesContribuyentes ≠
      .dependenciasRegionalesDeInspeccion := by decide

/-- [RIS 47.1] Datos que ha de contener la comunicación del ejercicio de la opción por el régimen de
consolidación fiscal. -/
structure ComunicacionDeLaOpcion where
  /-- a) Identificación de las entidades que integran el grupo fiscal. -/
  identificacionDeLasEntidadesDelGrupo : Bool
  /-- a) Identificación adicional de la entidad dominante, cuando es no residente. -/
  identificacionDeLaDominanteNoResidente : Bool
  /-- a) Identificación adicional de la entidad no residente a la que pertenecen los establecimientos
  permanentes. -/
  identificacionDeLaEntidadNoResidenteDeLosEstablecimientosPermanentes : Bool
  /-- b) Copia de los acuerdos de opción y, si la dominante es no residente, documento de designación de la
  entidad representante. -/
  copiaDeLosAcuerdosYDesignacion : Bool
  /-- c) Relación de los porcentajes de participación directa o indirecta, de los derechos de voto y de las
  fechas de adquisición. -/
  relacionDePorcentajesDerechosYFechas : Bool
  /-- Manifestación de la entidad representante de que se cumplen los requisitos del art. 58 de la Ley del
  Impuesto. -/
  manifestacionDeCumplirElArticulo58 : Bool
  deriving Repr, DecidableEq

/-- [RIS 47.1] La comunicación está completa con los datos de las letras a) a c) y la manifestación exigida. -/
def ComunicacionDeLaOpcion.estaCompleta (c : ComunicacionDeLaOpcion) : Bool :=
  c.identificacionDeLasEntidadesDelGrupo && c.copiaDeLosAcuerdosYDesignacion &&
    c.relacionDePorcentajesDerechosYFechas && c.manifestacionDeCumplirElArticulo58

example : ComunicacionDeLaOpcion.estaCompleta ⟨true, false, false, true, true, true⟩ = true := by decide
example : ComunicacionDeLaOpcion.estaCompleta ⟨true, false, false, true, false, true⟩ = false := by decide
example : ComunicacionDeLaOpcion.estaCompleta ⟨true, false, false, true, true, false⟩ = false := by decide

/-- [RIS 47.1] Sin la manifestación de que se cumplen los requisitos del art. 58 de la Ley del Impuesto la
comunicación de la opción no está completa. -/
theorem sinManifestacionDelArticulo58NoSeCompletaLaOpcion (c : ComunicacionDeLaOpcion)
    (h : c.manifestacionDeCumplirElArticulo58 = false) : c.estaCompleta = false := by
  simp [ComunicacionDeLaOpcion.estaCompleta, h]

/-- [RIS 47.2] Los órganos administrativos que reciben la comunicación comunican a la entidad representante el
número del grupo fiscal otorgado. -/
def seOtorgaNumeroDeGrupoFiscal (recibidaLaComunicacion : Bool) : Bool :=
  recibidaLaComunicacion

example : seOtorgaNumeroDeGrupoFiscal true = true := by decide
example : seOtorgaNumeroDeGrupoFiscal false = false := by decide

/-- [RIS 47.2] El número de grupo fiscal se otorga una vez recibida la comunicación de la opción. -/
theorem sinComunicacionNoHayNumeroDeGrupo :
    seOtorgaNumeroDeGrupoFiscal false = false := rfl

/-! ### Art. 48 — comunicación de las operaciones de reestructuración -/

/-- [RIS 48.1] Sujetos de la operación del capítulo VII del título VII de la Ley del Impuesto. -/
structure SujetosDeLaOperacion where
  /-- La entidad adquirente es residente en territorio español. -/
  laAdquirenteEsResidente : Bool
  /-- La entidad transmitente es residente en territorio español. -/
  laTransmitenteEsResidente : Bool
  /-- Hay socios de la entidad transmitente residentes en territorio español. -/
  haySociosDeLaTransmitenteResidentes : Bool
  deriving Repr, DecidableEq

/-- [RIS 48.1] Quién ha de efectuar la comunicación de la operación. -/
inductive ObligadoAComunicar where
  /-- La entidad adquirente. -/
  | laEntidadAdquirente
  /-- La entidad transmitente. -/
  | laEntidadTransmitente
  /-- Los socios de la entidad transmitente residentes en territorio español. -/
  | losSociosDeLaEntidadTransmitente
  deriving Repr, DecidableEq

/-- [RIS 48.1] La comunicación la efectúa la entidad adquirente y, si no es residente, la transmitente; cuando
ninguna de las dos es residente, la efectúan los socios de la transmitente residentes y, si no los hay, la propia
transmitente. -/
def obligadoAComunicar (s : SujetosDeLaOperacion) : ObligadoAComunicar :=
  if s.laAdquirenteEsResidente then .laEntidadAdquirente
  else if s.laTransmitenteEsResidente then .laEntidadTransmitente
  else if s.haySociosDeLaTransmitenteResidentes then .losSociosDeLaEntidadTransmitente
  else .laEntidadTransmitente

example : obligadoAComunicar ⟨true, true, true⟩ = .laEntidadAdquirente := by decide
example : obligadoAComunicar ⟨false, true, true⟩ = .laEntidadTransmitente := by decide
example : obligadoAComunicar ⟨false, false, true⟩ = .losSociosDeLaEntidadTransmitente := by decide
example : obligadoAComunicar ⟨false, false, false⟩ = .laEntidadTransmitente := by decide

/-- [RIS 48.1] La comunicación no la hace en primer lugar la entidad transmitente, sino la adquirente, cuando
aquélla es residente. -/
theorem laComunicacionLaHaceLaAdquirenteResidente (s : SujetosDeLaOperacion)
    (h : s.laAdquirenteEsResidente = true) : obligadoAComunicar s = .laEntidadAdquirente := by
  simp [obligadoAComunicar, h]

/-- [RIS 48.2] Plazo de la comunicación: tres meses siguientes a la fecha de inscripción de la escritura pública
en que se documenta la operación o, si la inscripción no es necesaria, tres meses desde su otorgamiento. -/
def finDelPlazoDeComunicacionDeLaOperacion (fechaDeInscripcionODeOtorgamiento : Fecha) : Fecha :=
  LeyEspanola.IS.GestionYRetenciones.sumarMeses fechaDeInscripcionODeOtorgamiento 3

/-- [RIS 48.2] La comunicación está en plazo cuando se presenta dentro de los tres meses siguientes. -/
def laComunicacionDeLaOperacionEstaEnPlazo (fechaDeInscripcionODeOtorgamiento fechaDeComunicacion : Fecha) :
    Bool :=
  !((finDelPlazoDeComunicacionDeLaOperacion fechaDeInscripcionODeOtorgamiento).esAnterior fechaDeComunicacion)

example : finDelPlazoDeComunicacionDeLaOperacion ⟨2026, 1, 31⟩ = ⟨2026, 4, 30⟩ := by decide
example : laComunicacionDeLaOperacionEstaEnPlazo ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ = true := by decide
example : laComunicacionDeLaOperacionEstaEnPlazo ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ = false := by decide

/-- [RIS 48.2] El último día de los tres meses la comunicación está en plazo y el siguiente ya no. -/
theorem elUltimoDiaDeLosTresMesesEstaEnPlazoYElSiguienteNo :
    laComunicacionDeLaOperacionEstaEnPlazo ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ = true ∧
      laComunicacionDeLaOperacionEstaEnPlazo ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ = false := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS 48.3] La comunicación se dirige a la Delegación de la Agencia Estatal de Administración Tributaria del
domicilio fiscal de la entidad obligada y, tratándose de contribuyentes adscritos a ellas, a las Dependencias
Regionales de Inspección o a la Delegación Central de Grandes Contribuyentes. -/
def destinatarioDeLaComunicacionDeLaOperacion : Adscripcion → DestinatarioAdministrativo
  | .delegacionOrdinaria => .delegacionDelDomicilioFiscal
  | .dependenciaRegionalDeInspeccion => .dependenciasRegionalesDeInspeccion
  | .delegacionCentralDeGrandesContribuyentes => .delegacionCentralDeGrandesContribuyentes

example : destinatarioDeLaComunicacionDeLaOperacion .delegacionOrdinaria =
    .delegacionDelDomicilioFiscal := by decide
example : destinatarioDeLaComunicacionDeLaOperacion .dependenciaRegionalDeInspeccion =
    .dependenciasRegionalesDeInspeccion := by decide
example : destinatarioDeLaComunicacionDeLaOperacion .delegacionCentralDeGrandesContribuyentes =
    .delegacionCentralDeGrandesContribuyentes := by decide

/-! ### Art. 49 — contenido de la comunicación -/

/-- [RIS 49] Contenido de la comunicación de las operaciones de reestructuración. -/
structure ContenidoDeLaComunicacion where
  /-- a) Identificación de las entidades participantes y descripción de la operación. -/
  identificacionYDescripcion : Bool
  /-- b) Copia de la escritura pública o documento equivalente. -/
  copiaDeLaEscritura : Bool
  /-- La operación se realizó mediante una oferta pública de adquisición de acciones. -/
  esOfertaPublicaDeAdquisicion : Bool
  /-- c) Copia del folleto informativo, exigible sólo en la oferta pública de adquisición. -/
  copiaDelFolletoInformativo : Bool
  /-- d) Indicación, en su caso, de la no aplicación del régimen fiscal especial. -/
  seIndicaLaNoAplicacionDelRegimen : Bool
  deriving Repr, DecidableEq

/-- [RIS 49] La comunicación está completa con la identificación y descripción de la operación y la copia de la
escritura y, tratándose de una oferta pública de adquisición, con la copia del folleto informativo. La indicación
de la no aplicación del régimen especial es potestativa («en su caso») y no condiciona la compleción. -/
def ContenidoDeLaComunicacion.estaCompleta (c : ContenidoDeLaComunicacion) : Bool :=
  c.identificacionYDescripcion && c.copiaDeLaEscritura &&
    (!c.esOfertaPublicaDeAdquisicion || c.copiaDelFolletoInformativo)

example : ContenidoDeLaComunicacion.estaCompleta ⟨true, true, false, false, false⟩ = true := by decide
example : ContenidoDeLaComunicacion.estaCompleta ⟨true, true, true, false, false⟩ = false := by decide
example : ContenidoDeLaComunicacion.estaCompleta ⟨true, true, true, true, false⟩ = true := by decide
example : ContenidoDeLaComunicacion.estaCompleta ⟨false, true, false, false, true⟩ = false := by decide

/-- [RIS 49.c)] En la oferta pública de adquisición de acciones la comunicación ha de acompañar el folleto
informativo; sin él no está completa. -/
theorem laOfertaPublicaExigeElFolleto (c : ContenidoDeLaComunicacion)
    (h1 : c.esOfertaPublicaDeAdquisicion = true) (h2 : c.copiaDelFolletoInformativo = false) :
    c.estaCompleta = false := by
  simp [ContenidoDeLaComunicacion.estaCompleta, h1, h2]

/-- [RIS 49.d)] La indicación de la no aplicación del régimen fiscal especial es potestativa: su ausencia no
impide tener la comunicación por completa. -/
theorem laIndicacionDeNoAplicacionEsPotestativa :
    ContenidoDeLaComunicacion.estaCompleta ⟨true, true, false, false, false⟩ = true := rfl

/-! ## Título IV, capítulo I. Índice de entidades, devolución y obligaciones de colaboración
(arts. 57 a 59 bis) -/

/-- [RIS 57.1] El índice de entidades del art. 118 de la Ley del Impuesto se lleva en cada una de las
Delegaciones a través del censo de Empresarios, Profesionales y Retenedores del art. 9 del Reglamento General de
las actuaciones y los procedimientos de gestión e inspección tributaria. -/
def seLlevaUnIndiceEnCadaDelegacion (hayDelegacion : Bool) : Bool :=
  hayDelegacion

example : seLlevaUnIndiceEnCadaDelegacion true = true := by decide
example : seLlevaUnIndiceEnCadaDelegacion false = false := by decide

/-- [RIS 57.1] Cada Delegación lleva su propio índice de entidades, alimentado por el censo de Empresarios,
Profesionales y Retenedores. -/
theorem cadaDelegacionLlevaSuIndice : seLlevaUnIndiceEnCadaDelegacion true = true := rfl

/-- [RIS 57.2] Las modificaciones censales y solicitudes de baja se dirigen a la Delegación Especial
correspondiente al domicilio fiscal si el contribuyente está adscrito a una Dependencia Regional de Inspección, y
a la Delegación Central de Grandes Contribuyentes si lo está a ella. -/
def destinoDeLaModificacionCensal : Adscripcion → DestinatarioAdministrativo
  | .dependenciaRegionalDeInspeccion => .delegacionEspecialDelDomicilioFiscal
  | .delegacionCentralDeGrandesContribuyentes => .delegacionCentralDeGrandesContribuyentes
  | .delegacionOrdinaria => .delegacionDelDomicilioFiscal

example : destinoDeLaModificacionCensal .dependenciaRegionalDeInspeccion =
    .delegacionEspecialDelDomicilioFiscal := by decide
example : destinoDeLaModificacionCensal .delegacionCentralDeGrandesContribuyentes =
    .delegacionCentralDeGrandesContribuyentes := by decide
example : destinoDeLaModificacionCensal .delegacionOrdinaria = .delegacionDelDomicilioFiscal := by decide

/-- [RIS 57.2] El adscrito a la Delegación Central de Grandes Contribuyentes no dirige sus modificaciones
censales a la Delegación Especial de su domicilio, sino a la propia Delegación Central. -/
theorem elGranContribuyenteSeDirigeALaDelegacionCentral :
    destinoDeLaModificacionCensal .delegacionCentralDeGrandesContribuyentes ≠
      .delegacionEspecialDelDomicilioFiscal := by decide

/-- [RIS 57.3] Rehabilitación de la inscripción en el índice cuando, dictado el acuerdo de baja provisional por la
falta de declaración del art. 119.1.b) de la Ley del Impuesto, la entidad presenta después las declaraciones
omitidas. -/
def procedeLaRehabilitacion (laBajaFuePorFaltaDeDeclaracion sePresentaronDespuesLasDeclaracionesOmitidas :
    Bool) : Bool :=
  laBajaFuePorFaltaDeDeclaracion && sePresentaronDespuesLasDeclaracionesOmitidas

example : procedeLaRehabilitacion true true = true := by decide
example : procedeLaRehabilitacion true false = false := by decide
example : procedeLaRehabilitacion false true = false := by decide

/-- [RIS 57.3] La presentación de las declaraciones omitidas sólo rehabilita si la baja provisional se había
acordado por esa causa. -/
theorem sinBajaPorFaltaDeDeclaracionNoHayRehabilitacion (presento : Bool) :
    procedeLaRehabilitacion false presento = false := by
  cases presento <;> decide

/-- [RIS 57.3] El acuerdo de rehabilitación se remite al Registro Público en el que se extendió la nota marginal,
para su cancelación. -/
def seCancelaLaNotaMarginal (procedeRehabilitarLaInscripcion : Bool) : Bool :=
  procedeRehabilitarLaInscripcion

example : seCancelaLaNotaMarginal true = true := by decide
example : seCancelaLaNotaMarginal false = false := by decide

/-- [RIS 57.3] La cancelación de la nota marginal acompaña a la rehabilitación de la inscripción: no se cancela
sin aquélla. -/
theorem sinRehabilitacionNoSeCancelaLaNotaMarginal :
    seCancelaLaNotaMarginal false = false := rfl

/-- [RIS 58] Medio por el que se realizan las devoluciones del art. 127 de la Ley del Impuesto. -/
inductive MedioDeDevolucion where
  /-- Transferencia bancaria, medio ordinario. -/
  | transferenciaBancaria
  /-- Cheque cruzado, cuando lo autoriza el Ministro de Hacienda por concurrir circunstancias que lo justifiquen. -/
  | chequeCruzado
  deriving Repr, DecidableEq

/-- [RIS 58] Las devoluciones se realizan por transferencia bancaria; el Ministro de Hacienda puede autorizar el
cheque cruzado cuando concurran circunstancias que lo justifiquen. -/
def medioDeDevolucion (autorizoElMinistroElChequeCruzado : Bool) : MedioDeDevolucion :=
  if autorizoElMinistroElChequeCruzado then .chequeCruzado else .transferenciaBancaria

example : medioDeDevolucion false = .transferenciaBancaria := by decide
example : medioDeDevolucion true = .chequeCruzado := by decide

/-- [RIS 58] Sin autorización ministerial la devolución se hace por transferencia: el cheque cruzado es la
excepción. -/
theorem sinAutorizacionLaDevolucionEsPorTransferencia :
    medioDeDevolucion false = .transferenciaBancaria := rfl

/-- [RIS 59.1] Clases de entidades con las que la Administración tributaria puede concertar acuerdos para hacer
efectiva la colaboración social en la presentación de declaraciones por el Impuesto. -/
inductive EntidadConAcuerdoDeColaboracion where
  /-- Las Comunidades Autónomas. -/
  | comunidadAutonoma
  /-- Las demás Administraciones Públicas. -/
  | otraAdministracionPublica
  /-- Las entidades, instituciones y organismos representativos de sectores o intereses sociales, laborales,
  empresariales o profesionales. -/
  | entidadRepresentativaDeSectoresOIntereses
  deriving Repr, DecidableEq

/-- [RIS 59.1] La colaboración social se hace efectiva mediante acuerdos con las tres clases de entidades del
apartado 1. -/
def admiteAcuerdoDeColaboracion : EntidadConAcuerdoDeColaboracion → Bool
  | .comunidadAutonoma => true
  | .otraAdministracionPublica => true
  | .entidadRepresentativaDeSectoresOIntereses => true

example : admiteAcuerdoDeColaboracion .comunidadAutonoma = true := by decide
example : admiteAcuerdoDeColaboracion .entidadRepresentativaDeSectoresOIntereses = true := by decide

/-- [RIS 59.1] No hay clase de entidad excluida: las tres del apartado 1 pueden suscribir el acuerdo de
colaboración. -/
theorem lasTresClasesAdmitenAcuerdo (e : EntidadConAcuerdoDeColaboracion) :
    admiteAcuerdoDeColaboracion e = true := by
  cases e <;> decide

/-- [RIS 59.2] Aspectos a los que pueden referirse los acuerdos de colaboración social en la presentación de
declaraciones por el Impuesto. -/
inductive AspectoDeLaColaboracionSocial where
  /-- a) Campañas de información y difusión. -/
  | campaniasDeInformacionYDifusion
  /-- b) Asistencia en la realización de declaraciones y en su cumplimentación correcta y veraz. -/
  | asistenciaEnLaRealizacionDeDeclaraciones
  /-- c) Remisión de declaraciones a la Administración tributaria. -/
  | remisionDeDeclaraciones
  /-- d) Subsanación de defectos, previa autorización de los contribuyentes. -/
  | subsanacionDeDefectos
  /-- e) Información del estado de tramitación de las devoluciones, previa autorización de los contribuyentes. -/
  | informacionDelEstadoDeLasDevoluciones
  deriving Repr, DecidableEq

/-- [RIS 59.2] Los cinco aspectos de las letras a) a e). -/
def aspectosDeLaColaboracionSocial : List AspectoDeLaColaboracionSocial :=
  [.campaniasDeInformacionYDifusion, .asistenciaEnLaRealizacionDeDeclaraciones, .remisionDeDeclaraciones,
   .subsanacionDeDefectos, .informacionDelEstadoDeLasDevoluciones]

/-- [RIS 59.2] La colaboración social puede cubrir los cinco aspectos de las letras a) a e). -/
def cubreLosAspectosDeLaColaboracionSocial (aspectos : List AspectoDeLaColaboracionSocial) : Bool :=
  aspectosDeLaColaboracionSocial.all (fun a => aspectos.elem a)

example : cubreLosAspectosDeLaColaboracionSocial aspectosDeLaColaboracionSocial = true := by decide
example : cubreLosAspectosDeLaColaboracionSocial
    [.campaniasDeInformacionYDifusion, .remisionDeDeclaraciones] = false := by decide

/-- [RIS 59.2.d)] [RIS 59.2.e)] La subsanación de defectos y la información del estado de las devoluciones
exigen autorización previa del contribuyente. -/
def exigeAutorizacionPreviaDelContribuyente : AspectoDeLaColaboracionSocial → Bool
  | .subsanacionDeDefectos => true
  | .informacionDelEstadoDeLasDevoluciones => true
  | _ => false

example : exigeAutorizacionPreviaDelContribuyente .subsanacionDeDefectos = true := by decide
example : exigeAutorizacionPreviaDelContribuyente .remisionDeDeclaraciones = false := by decide

/-- [RIS 59.2.d)] [RIS 59.2.e)] De los cinco aspectos de la colaboración social, sólo los dos que tratan datos
del contribuyente exigen su autorización previa. -/
theorem soloDosAspectosExigenAutorizacionPrevia :
    (aspectosDeLaColaboracionSocial.filter (fun a => exigeAutorizacionPreviaDelContribuyente a)).length = 2 := by
  decide

/-- [RIS 59bis.1] Motivo de la rectificación de la autoliquidación. -/
inductive MotivoDeLaRectificacion where
  /-- El motivo es exclusivamente la alegación razonada de una eventual vulneración, por la norma aplicada en la
  autoliquidación previa, de preceptos de otra norma de rango superior legal, constitucional, de Derecho de la
  Unión Europea o de un tratado o convenio internacional. -/
  | soloAlegacionDeVulneracionDeNormaSuperior
  /-- El motivo es otro, o concurre con el anterior. -/
  | otroMotivoOConcurrenteConLaAlegacion
  deriving Repr, DecidableEq

/-- [RIS 59bis.1] Vía de rectificación de la autoliquidación. -/
inductive ViaDeRectificacion where
  /-- El procedimiento del art. 120.3 de la Ley 58/2003, desarrollado por los arts. 126 a 128 de su Reglamento
  General. -/
  | procedimientoDelArticulo120_3DeLaLeyGeneralTributaria
  /-- La autoliquidación rectificativa del modelo aprobado por el Ministro de Hacienda. -/
  | autoliquidacionRectificativa
  deriving Repr, DecidableEq

/-- [RIS 59bis.1] Cuando el único motivo es la alegación razonada de vulneración de una norma de rango superior se
acude al procedimiento del art. 120.3 de la Ley General Tributaria; si el motivo concurre con otros, por estos
últimos se presenta autoliquidación rectificativa. -/
def viaDeRectificacion : MotivoDeLaRectificacion → ViaDeRectificacion
  | .soloAlegacionDeVulneracionDeNormaSuperior =>
      .procedimientoDelArticulo120_3DeLaLeyGeneralTributaria
  | .otroMotivoOConcurrenteConLaAlegacion => .autoliquidacionRectificativa

example : viaDeRectificacion .soloAlegacionDeVulneracionDeNormaSuperior =
    .procedimientoDelArticulo120_3DeLaLeyGeneralTributaria := by decide
example : viaDeRectificacion .otroMotivoOConcurrenteConLaAlegacion = .autoliquidacionRectificativa := by
  decide

/-- [RIS 59bis.1] La concurrencia con otros motivos aparta del procedimiento del art. 120.3 de la Ley General
Tributaria: por esos otros motivos hay autoliquidación rectificativa. -/
theorem laConcurrenciaDeMotivosExigeAutoliquidacionRectificativa :
    viaDeRectificacion .otroMotivoOConcurrenteConLaAlegacion ≠
      .procedimientoDelArticulo120_3DeLaLeyGeneralTributaria := by decide

/-- [RIS 59bis.2] La autoliquidación rectificativa puede presentarse antes de que haya prescrito el derecho de la
Administración a determinar la deuda tributaria mediante liquidación o el derecho a solicitar la devolución. -/
def sePresentaAntesDeLaPrescripcion (haPrescritoElDerecho : Bool) : Bool :=
  !haPrescritoElDerecho

example : sePresentaAntesDeLaPrescripcion false = true := by decide
example : sePresentaAntesDeLaPrescripcion true = false := by decide

/-- [RIS 59bis.2] Presentada fuera del plazo de declaración, la autoliquidación rectificativa tiene carácter de
extemporánea. -/
def esExtemporanea (sePresentaFueraDelPlazoDeDeclaracion : Bool) : Bool :=
  sePresentaFueraDelPlazoDeDeclaracion

example : esExtemporanea true = true := by decide
example : esExtemporanea false = false := by decide

/-- [RIS 59bis.2] La autoliquidación rectificativa presentada una vez prescrito el derecho no es admisible. -/
theorem conDerechoPrescritoNoCabeRectificativa :
    sePresentaAntesDeLaPrescripcion true = false := rfl

/-- [RIS 59bis.3] Contenido de la autoliquidación rectificativa. -/
structure ContenidoDeLaRectificativa where
  /-- Consta expresamente el carácter de rectificativa de la autoliquidación. -/
  constaElCaracterDeRectificativa : Bool
  /-- Consta la obligación tributaria y el período a que se refiere. -/
  constaLaObligacionYElPeriodo : Bool
  /-- Se incorporan los datos de la autoliquidación anterior que no son objeto de modificación. -/
  constanLosDatosNoModificados : Bool
  /-- Se incorporan los datos que son objeto de modificación. -/
  constanLosDatosModificados : Bool
  /-- Se incorporan los datos de nueva inclusión. -/
  constanLosDatosDeNuevaInclusion : Bool
  deriving Repr, DecidableEq

/-- [RIS 59bis.3] La autoliquidación rectificativa está completa cuando constan su carácter, la obligación y el
período y los tres grupos de datos: los no modificados, los modificados y los de nueva inclusión. -/
def ContenidoDeLaRectificativa.estaCompleta (c : ContenidoDeLaRectificativa) : Bool :=
  c.constaElCaracterDeRectificativa && c.constaLaObligacionYElPeriodo && c.constanLosDatosNoModificados &&
    c.constanLosDatosModificados && c.constanLosDatosDeNuevaInclusion

example : ContenidoDeLaRectificativa.estaCompleta ⟨true, true, true, true, true⟩ = true := by decide
example : ContenidoDeLaRectificativa.estaCompleta ⟨false, true, true, true, true⟩ = false := by decide
example : ContenidoDeLaRectificativa.estaCompleta ⟨true, true, true, false, true⟩ = false := by decide

/-- [RIS 59bis.3] La autoliquidación rectificativa no se limita a los datos modificados: ha de incorporar también
los no modificados y los de nueva inclusión. -/
theorem laRectificativaIncorporaTambienLoNoModificado (c : ContenidoDeLaRectificativa)
    (h : c.constanLosDatosNoModificados = false) : c.estaCompleta = false := by
  simp [ContenidoDeLaRectificativa.estaCompleta, h]

/-- [RIS 59bis.3] Sin hacer constar expresamente el carácter de rectificativa, la autoliquidación no cumple el
apartado 3. -/
theorem sinCaracterDeRectificativaNoSeCumpleElApartado3 :
    ContenidoDeLaRectificativa.estaCompleta ⟨false, true, true, true, true⟩ = false := rfl

/-- [RIS 59bis.4] Resultado del cálculo de la autoliquidación rectificativa. -/
inductive ResultadoDeLaRectificativa where
  /-- Un importe a ingresar superior al de la autoliquidación anterior, o una cantidad a devolver inferior. -/
  | importeAIngresarSuperiorODevolucionInferior
  /-- Una cantidad a devolver. -/
  | cantidadADevolver
  /-- Una minoración del importe a ingresar sin cantidad a devolver. -/
  | minoracionSinDevolucion
  deriving Repr, DecidableEq

/-- [RIS 59bis.4] Régimen aplicable según el resultado de la rectificación. -/
inductive RegimenDeLaRectificativa where
  /-- El régimen de las autoliquidaciones complementarias del art. 122.2 de la Ley General Tributaria. -/
  | complementariaDelArticulo122_2
  /-- Se entiende solicitada la devolución, que se tramita por los arts. 124 a 127 de la Ley General Tributaria. -/
  | solicitudDeDevolucion
  /-- Se mantiene la obligación de pago hasta el límite del importe a ingresar resultante de la rectificativa. -/
  | seMantieneLaObligacionDePagoHastaElLimite
  deriving Repr, DecidableEq

/-- [RIS 59bis.4] Régimen que corresponde a cada resultado de la rectificación, según las letras a), b) y c) del
apartado 4. -/
def regimenDeLaRectificativa : ResultadoDeLaRectificativa → RegimenDeLaRectificativa
  | .importeAIngresarSuperiorODevolucionInferior => .complementariaDelArticulo122_2
  | .cantidadADevolver => .solicitudDeDevolucion
  | .minoracionSinDevolucion => .seMantieneLaObligacionDePagoHastaElLimite

example : regimenDeLaRectificativa .importeAIngresarSuperiorODevolucionInferior =
    .complementariaDelArticulo122_2 := by decide
example : regimenDeLaRectificativa .cantidadADevolver = .solicitudDeDevolucion := by decide
example : regimenDeLaRectificativa .minoracionSinDevolucion =
    .seMantieneLaObligacionDePagoHastaElLimite := by decide

/-- [RIS 59bis.4.b)] Plazo para efectuar la devolución: seis meses desde la finalización del plazo reglamentario
para presentar la autoliquidación o, si éste hubiese concluido, desde la presentación de la rectificativa. -/
def finDelPlazoDeDevolucionDeLaRectificativa (finDelPlazoReglamentarioOPresentacion : Fecha) : Fecha :=
  LeyEspanola.IS.GestionYRetenciones.sumarMeses finDelPlazoReglamentarioOPresentacion 6

example : finDelPlazoDeDevolucionDeLaRectificativa ⟨2026, 7, 25⟩ = ⟨2027, 1, 25⟩ := by decide
example : finDelPlazoDeDevolucionDeLaRectificativa ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ := by decide

/-- [RIS 59bis.4.b)] El plazo de devolución de la autoliquidación rectificativa es de seis meses, no de los tres
meses del art. 7.6 de este Reglamento ni de otro plazo. -/
theorem elPlazoDeDevolucionEsDeSeisMeses (f : Fecha) :
    finDelPlazoDeDevolucionDeLaRectificativa f =
      LeyEspanola.IS.GestionYRetenciones.sumarMeses f 6 := rfl

/-- [RIS 59bis.5] La autoliquidación rectificativa no produce efectos respecto de los elementos que hayan sido
regularizados mediante liquidación definitiva o provisional. -/
def produceEfectosLaRectificativa (elElementoFueRegularizadoPorLiquidacion : Bool) : Bool :=
  !elElementoFueRegularizadoPorLiquidacion

example : produceEfectosLaRectificativa false = true := by decide
example : produceEfectosLaRectificativa true = false := by decide

/-- [RIS 59bis.5] Lo ya regularizado por liquidación definitiva o provisional queda fuera de la autoliquidación
rectificativa. -/
theorem loRegularizadoPorLiquidacionQuedaFuera :
    produceEfectosLaRectificativa true = false := rfl

/-- [RIS 59bis.6] En los grupos fiscales del régimen de consolidación fiscal han de presentarse tanto la
autoliquidación rectificativa del grupo como las individuales de las entidades que den lugar a ella. -/
def exigeLasRectificativasIndividuales (esGrupoFiscal : Bool) : Bool :=
  esGrupoFiscal

example : exigeLasRectificativasIndividuales true = true := by decide
example : exigeLasRectificativasIndividuales false = false := by decide

/-- [RIS 59bis.6] La rectificativa del grupo fiscal no sustituye a las individuales de sus entidades. -/
theorem laRectificativaDelGrupoNoSustituyeALasIndividuales :
    exigeLasRectificativasIndividuales true = true := rfl

/-! ## Disposición final tercera. Entrada en vigor -/

/-- [RIS DF3] El real decreto entró en vigor el día siguiente al de su publicación en el «Boletín Oficial del
Estado», que fue el 11 de julio de 2015. -/
def fechaDeEntradaEnVigorDelRealDecreto : Fecha :=
  ⟨2015, 7, 12⟩

/-- [RIS DF3] Primer día del período impositivo a partir del cual se aplica el reglamento. -/
def inicioDeLaAplicacionDelReglamento : Fecha :=
  ⟨2015, 1, 1⟩

/-- [RIS DF3] Primer día del período impositivo a partir del cual se aplica la información país por país. -/
def inicioDeLaAplicacionDeLaInformacionPaisPorPais : Fecha :=
  ⟨2016, 1, 1⟩

/-- [RIS DF3] El reglamento se aplica a los períodos impositivos iniciados a partir del 1 de enero de 2015,
excepto su art. 14 —la información país por país—, que se aplica a los iniciados a partir del 1 de enero de 2016. -/
def seAplicaElReglamento (inicioDelPeriodoImpositivo : Fecha) (seTrataDelArticulo14 : Bool) : Bool :=
  if seTrataDelArticulo14 then
    inicioDeLaAplicacionDeLaInformacionPaisPorPais.esAnteriorOIgual inicioDelPeriodoImpositivo
  else inicioDeLaAplicacionDelReglamento.esAnteriorOIgual inicioDelPeriodoImpositivo

example : fechaDeEntradaEnVigorDelRealDecreto = ⟨2015, 7, 12⟩ := by decide
example : seAplicaElReglamento ⟨2015, 1, 1⟩ false = true := by decide
example : seAplicaElReglamento ⟨2015, 1, 1⟩ true = false := by decide
example : seAplicaElReglamento ⟨2016, 1, 1⟩ true = true := by decide
example : seAplicaElReglamento ⟨2014, 12, 31⟩ false = false := by decide
example : seAplicaElReglamento ⟨2015, 6, 30⟩ false = true := by decide

/-- [RIS DF3] En los períodos impositivos iniciados en 2015 no se aplica todavía la información país por país del
art. 14, aunque sí el resto del reglamento. -/
theorem en2015NoSeAplicaElArticulo14 :
    seAplicaElReglamento ⟨2015, 6, 30⟩ true = false ∧
      seAplicaElReglamento ⟨2015, 6, 30⟩ false = true := by
  refine ⟨?_, ?_⟩ <;> decide

/-- [RIS DF3] Desde los períodos iniciados el 1 de enero de 2016 se aplica el reglamento entero, sin excepción. -/
theorem desde2016SeAplicaTodoElReglamento (esDelArticulo14 : Bool) :
    seAplicaElReglamento ⟨2016, 1, 1⟩ esDelArticulo14 = true := by
  cases esDelArticulo14 <;> decide

/-- [RIS DF3] Umbral de cifra de negocios del párrafo tercero de la disposición final tercera, definida en
los términos del art. 101 de la Ley 27/2014: 45 millones de euros. -/
def umbralDeLaCifraDeNegociosDelParrafoTercero : Centimos :=
  euros 45000000

/-- [RIS DF3] Primer día del período impositivo a partir del cual la información y documentación específicas
de los arts. 15 y 16 se aplican a las personas o entidades de al menos 45 millones de euros. -/
def inicioDeLaAplicacionDeLaDocumentacionDeLosArticulos15Y16 : Fecha :=
  ⟨2016, 1, 1⟩

/-- [RIS DF3] La información y documentación específicas de los arts. 15 y 16 se aplican a las personas o
entidades cuya cifra de negocios, definida en los términos del art. 101 de la Ley, sea igual o superior a 45
millones de euros, pero sólo desde los períodos impositivos iniciados el 1 de enero de 2016; por debajo de
ese umbral el párrafo tercero no añade regla y rige el párrafo segundo. -/
def seAplicaLaDocumentacionDeLosArticulos15Y16 (inicioDelPeriodoImpositivo : Fecha)
    (cifraDeNegocios : Centimos) : Bool :=
  !(umbralDeLaCifraDeNegociosDelParrafoTercero ≤ cifraDeNegocios) ||
    inicioDeLaAplicacionDeLaDocumentacionDeLosArticulos15Y16.esAnteriorOIgual inicioDelPeriodoImpositivo

/-- [RIS DF3] En los períodos impositivos que se inicien en 2015, las personas o entidades de al menos 45
millones de euros quedan sometidas a las obligaciones de documentación de los arts. 18, 19 y 20 del
Reglamento del Impuesto sobre Sociedades aprobado por el Real Decreto 1777/2004, en lugar de a las de los
arts. 15 y 16 de este reglamento. -/
def seAplicaLaDocumentacionDelReglamentoDe2004 (inicioDelPeriodoImpositivo : Fecha)
    (cifraDeNegocios : Centimos) : Bool :=
  umbralDeLaCifraDeNegociosDelParrafoTercero ≤ cifraDeNegocios &&
    !inicioDeLaAplicacionDeLaDocumentacionDeLosArticulos15Y16.esAnteriorOIgual inicioDelPeriodoImpositivo

example : umbralDeLaCifraDeNegociosDelParrafoTercero = 4500000000 := by decide
example : seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2015, 1, 1⟩ (euros 45000000) = false := by decide
example : seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2015, 6, 30⟩ (euros 60000000) = false := by decide
example : seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2016, 1, 1⟩ (euros 45000000) = true := by decide
example : seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2015, 1, 1⟩ (euros 44000000) = true := by decide
example : seAplicaLaDocumentacionDelReglamentoDe2004 ⟨2015, 1, 1⟩ (euros 50000000) = true := by decide
example : seAplicaLaDocumentacionDelReglamentoDe2004 ⟨2016, 1, 1⟩ (euros 50000000) = false := by decide
example : seAplicaLaDocumentacionDelReglamentoDe2004 ⟨2015, 1, 1⟩ (euros 10000000) = false := by decide

/-- [RIS DF3] Una entidad de 50 millones de euros documenta en 2015 con los arts. 18, 19 y 20 del reglamento
de 2004 y desde 2016 con los arts. 15 y 16; una de 10 millones documenta ya en 2015 con los arts. 15 y 16. -/
theorem elUmbralDe45MillonesDecideElReglamentoDeDocumentacion :
    seAplicaLaDocumentacionDelReglamentoDe2004 ⟨2015, 12, 31⟩ (euros 50000000) = true ∧
      seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2016, 1, 1⟩ (euros 50000000) = true ∧
        seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2015, 12, 31⟩ (euros 10000000) = true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

end LeyEspanola.RIS
