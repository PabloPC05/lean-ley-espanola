import LeyEspanola.IS.Tipos

/-!
# Impuesto sobre Sociedades: reducciones en la base imponible y compensación de bases imponibles
negativas (arts. 23 a 28 LIS)

Formaliza el capítulo V del título IV y el título V de la **Ley 27/2014, de 27 de noviembre, del
Impuesto sobre Sociedades**, junto con la disposición adicional decimoquinta, sobre el texto
consolidado de `fuentes/es/BOE-A-2014-12328.md` (BOE-A-2014-12328, texto consolidado a 21/11/2026).

Se formaliza:
* la reducción de las rentas procedentes de determinados activos intangibles —el coeficiente de nexo
  del 60 %— ([LIS 23.1]): el catálogo de activos que la abren y el de los que la cierran ([LIS 23.5]),
  el numerador con su recargo del 30 % y su tope en el denominador ([LIS 23.1.a]), el denominador con
  la subcontratación vinculada y la adquisición del activo ([LIS 23.1.b]), la extensión a la
  transmisión entre entidades no vinculadas ([LIS 23.1]); la renta positiva susceptible de reducción
  como exceso sobre la suma de tres gastos ([LIS 23.2]) y la reducción de las rentas negativas
  posteriores ([LIS 23.2]); los cuatro requisitos ([LIS 23.3.a] a [LIS 23.3.d]); su repercusión en la
  cuota íntegra del art. 31.1.b) ([LIS 23.4]); y los acuerdos previos de valoración y de calificación
  ([LIS 23.6], [LIS 23.7]);
* la obra benéfico-social de las cajas de ahorro y fundaciones bancarias: la deducibilidad de las
  cantidades destinadas ([LIS 24.1]), la aplicación mínima del 50 % ([LIS 24.2]), las partidas que no
  se integran en la base imponible ([LIS 24.3.a], [LIS 24.3.b]) y la reducción que la dotación de la
  fundación bancaria traslada a la entidad de crédito participada ([LIS 24.4]);
* la reserva de capitalización ([LIS 25.1]): los porcentajes del 20 % y de los tramos incrementados
  del 23 %, 26,5 % y 30 % según el incremento de la plantilla media, su mantenimiento durante 3 años,
  los requisitos de mantenimiento del incremento de fondos propios y de dotación de una reserva
  indisponible durante 3 años, y el tope del 20 % —o del 25 % con un importe neto de la cifra de
  negocios inferior a 1 millón de euros— de la base imponible positiva previa; el arrastre de las
  cantidades pendientes a los 2 años inmediatos y sucesivos ([LIS 25.1]); el cálculo del incremento de
  fondos propios y las siete partidas que no se computan ([LIS 25.2.a] a [LIS 25.2.g]); la
  incompatibilidad con el factor de agotamiento ([LIS 25.3]); y la regularización del art. 125.3
  ([LIS 25.4]);
* la compensación de bases imponibles negativas: el límite del 70 % de la base imponible previa a la
  reserva de capitalización y a la compensación, con el millón de euros compensable «en todo caso»
  ([LIS 26.1]), su prorrateo en los períodos inferiores al año ([LIS 26.2]), la exclusión de las rentas
  de quitas y esperas de un acuerdo con los acreedores y la del período de extinción salvo
  reestructuración ([LIS 26.1]), la exclusión de las entidades de nueva creación ([LIS 26.3]), la
  prohibición de compensar de las sociedades inactivas adquiridas, que no cede ante las excepciones al
  límite porque el apartado 4 prohíbe compensar y no levanta el límite ([LIS 26.4.a] a [LIS 26.4.c]) y la
  prescripción a los 10 años ([LIS 26.5]); con los límites reforzados de la **disposición adicional decimoquinta** —50 % a partir
  de 20 millones de euros de cifra de negocios y 25 % a partir de 60 millones— ([LIS DA15]) y el 60 %
  transitorio de los períodos impositivos iniciados en 2016 ([LIS DT36]);
* el período impositivo, su coincidencia con el ejercicio económico, su duración máxima de 12 meses y
  las cuatro causas de conclusión anticipada con sus dos efectos ([LIS 27.1], [LIS 27.2.a] a
  [LIS 27.2.d], [LIS 27.3]); y el devengo el último día del período impositivo ([LIS 28]).

El orden de las secciones sigue el de los artículos. Los datos que la Ley remite a otras normas llegan
como campos de estructuras, no como axiomas.

La disposición adicional decimoquinta que se formaliza es la que el texto consolidado recoge como
versión vigente: la añadida por la disposición final 8.5 de la Ley 7/2024, con efectos para los períodos
impositivos iniciados a partir del 1 de enero de 2024 que no hubieran concluido a su entrada en vigor. El
mismo texto conserva, como notas de las versiones anteriores, la anulación del Real Decreto-ley 2/2016 por
la STC 78/2020 y la del Real Decreto-ley 3/2016 por la STC 11/2024; por eso no se formalizan los límites
de esas redacciones, sino los del texto vigente. La disposición transitoria trigésima sexta se formaliza
como regla del año 2016 y no se aplica a los períodos posteriores.

No formalizado:
- [LIS 23.1] no formalizado en parte: el párrafo 5.º remite el «régimen de protección legal» a «la
  normativa española, de la Unión Europea e internacional en materia de propiedad industrial e
  intelectual que resulte aplicable en territorio español», que no se formaliza; llega como campo
  (`protegidoSegunLaNormativaDePropiedadIndustrialEIntelectual`).
- [LIS 23.1] no formalizado en parte: el importe de los gastos incurridos, de los ingresos y de las
  rentas se recibe como dato; el módulo no lleva la contabilidad de la entidad.
- [LIS 23.4] no formalizado en parte: la remisión al art. 31.1.b) se modela dando la cuota íntegra que
  correspondería pagar por las rentas ya netas de la reducción; el resto del art. 31 —la menor de las
  dos cantidades y los convenios— queda fuera de este módulo.
- [LIS 23.6] y [LIS 23.7] no formalizados en parte: el procedimiento de los acuerdos previos se fija
  «reglamentariamente» y no se formaliza; se modelan la solicitud, la propuesta de valoración y el
  sentido del silencio.
- [LIS 24.1] no formalizado en parte: las «normas por las que se rigen» las cajas de ahorro y las
  fundaciones bancarias son la Ley 26/2013 y las normas autonómicas, que no se formalizan; llegan como
  campo (`seRigePorLasNormasDeSuObraBeneficoSocial`).
- [LIS 25.1] no formalizado en parte: el mantenimiento del incremento de fondos propios y del
  incremento de plantilla durante los 3 años siguientes al cierre es una condición que se verifica
  después; llega como campo, y su incumplimiento se reconduce por el apartado 4.
- [LIS 25.1] no formalizado en parte: los tipos de gravamen del art. 29 se reciben como condición
  booleana sobre los apartados 1 y 6; el cálculo de la cuota de los arts. 29, 30 y 30 bis no se
  formaliza aquí.
- [LIS 26.4.c).2.º] no formalizado en parte: la comparación de la actividad con la Clasificación
  Nacional de Actividades Económicas y el cálculo del importe medio de la cifra de negocios de los 2
  años anteriores se reciben como dato
  (`actividadDiferenteOAdicionalQueSuperaLaMitadDeLaCifraDeNegociosAnterior`).
- [LIS 26.4.c).3.º] no formalizado en parte: la condición de entidad patrimonial se remite al art. 5.2,
  que se formaliza en `LeyEspanola.IS.HechoImponibleYContribuyentes`; aquí llega como dato.
- [LIS 27.1] no formalizado en parte: el «ejercicio económico de la entidad» lo fija el derecho
  mercantil y la escritura social; llega como dato (`coincideConElEjercicioEconomico` y las fechas del
  período).
- [LIS 27.2.d)] no formalizado en parte: la «prueba en contrario» de la generación lineal de la renta
  llega como campo, y el tipo y régimen originarios no se calculan aquí.

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, como en
  `LeyEspanola.IS.Tipos`: el 60 % del art. 23.1 son 6000 puntos básicos y el 26,5 % del art. 25.1 son
  2650 puntos básicos.
  Caso: una renta de 100 000 euros de un activo cuyo coeficiente de nexo es 1 da una reducción de
  60 000 euros, y el 26,5 % de un incremento de fondos propios de 100 000 euros son 26 500 euros.
  Fuente: arts. 23.1 y 25.1 LIS (BOE-A-2014-12328): «multiplicar por un 60 por ciento el resultado del
  siguiente coeficiente» y «una reducción en la base imponible del 26,5 por ciento».
* La división entre el numerador y el denominador del art. 23.1 se trunca al punto básico inferior, como
  `aplicarPuntosBasicos` trunca al céntimo, y el coeficiente no se calcula como número racional.
  `GastosDelActivo.coeficienteDeNexo` trunca el cociente al punto básico;
  `GastosDelActivo.porcentajeDeReduccion` no parte de ese coeficiente ya truncado, sino que calcula
  `n * 6000 / d`, de modo que el truncamiento es uno solo y la reducción puede valer un punto básico más
  que el 60 % del coeficiente truncado.
  Caso: unos gastos con numerador de 100 euros y denominador de 300 dan un coeficiente de 3333 puntos
  básicos (33,33 %) y no de 33,3333…, y sobre la misma pareja el porcentaje es de 2000 puntos básicos —el
  60 % exacto de 3333,33…— y no de 1999, que es el 60 % truncado de 3333.
  Fuente: art. 23.1 LIS, que no fija regla de redondeo del coeficiente ni la del porcentaje.
* La plantilla media total se mide en centésimas de persona (100 = una persona con jornada completa), de
  modo que el incremento porcentual se obtiene sin coma flotante.
  Caso: una plantilla media de 10,00 personas que pasa a 10,30 tiene un incremento del 3 % (300 puntos
  básicos) y abre el tramo del 23 %.
  Fuente: art. 25.1 LIS: «la plantilla media total del contribuyente, en el período impositivo, se haya
  incrementado, respecto de la plantilla media total del período impositivo inmediato anterior en un
  mínimo de un 2 por ciento».
* El incremento de fondos propios del art. 25.2 se obtiene restando de los fondos propios «sin incluir
  los resultados» las siete partidas excluidas, y truncando la diferencia a cero: el modelo supone que
  cada partida excluida está comprendida en los fondos propios de su fecha.
  Caso: unos fondos propios al inicio de 1000 y al cierre de 2500, con 400 de aportaciones de socios
  solo al cierre, dan un incremento de 1100 y no de 1500.
  Fuente: art. 25.2, párrafo 2.º, LIS: las partidas «no se tendrán en cuenta como fondos propios al
  inicio y al final del período impositivo».
* El tope del millón de euros del art. 26.1 se prorratea por días sobre un año de 365 días, que es la
  proporción que el art. 26.2 manda aplicar entre «la duración del período impositivo» y el año.
  Caso: un período impositivo de 73 días permite compensar en todo caso 200 000 euros (1 000 000 × 73 /
  365).
  Fuente: art. 26.2 LIS: «el resultado de multiplicar 1 millón de euros por la proporción existente
  entre la duración del período impositivo respecto del año».
* La duración del período impositivo se recibe en meses ([LIS 27.3]: «no excederá de 12 meses») y en
  días cuando sirve para prorratear el tope del art. 26.2; no se computan los meses de fecha a fecha.
  Caso: un período impositivo del 1 de enero al 31 de diciembre son 12 meses y no excede del máximo; uno
  del 1 de enero al 31 de diciembre del año siguiente son 24 meses y sí lo excede.
  Fuente: art. 27.3 LIS.

Interpretaciones:
* El art. 26.1 dice que «en todo caso, se podrán compensar en el período impositivo bases imponibles
  negativas hasta el importe de 1 millón de euros». Se lee como un mínimo garantizado —el límite es el
  mayor entre el porcentaje sobre la base previa y ese millón—, no como un segundo tope que se sume al
  porcentual ni como un tope absoluto del 100 % de la base.
  Caso: con una base imponible previa de 500 000 euros y 900 000 euros de bases negativas pendientes, el
  70 % son 350 000 euros; como el millón garantizado no cabe en la base, se compensan los 500 000 euros
  de base y no 350 000.
  Fuente: art. 26.1, párrafo 2.º, LIS (BOE-A-2014-12328): «En todo caso, se podrán compensar en el
  período impositivo bases imponibles negativas hasta el importe de 1 millón de euros»; y párrafo 3.º,
  que descuenta del millón las bases compensadas con quitas y esperas, lo que solo tiene sentido si el
  millón es un mínimo garantizado.
* El art. 26.1, párrafo 3.º, ordena aplicar primero las bases negativas contra las rentas de quitas y
  esperas —que quedan fuera del límite y no consumen el millón— y después el resto contra las demás
  rentas, ya con el límite. El texto no fija el orden, pero el resultado total no cambia si se invierte
  y el reparto sí, de modo que se adopta el que impide que la renta excepcional consuma el margen
  limitado.
  Caso: con una base previa de 100 000 euros y 500 000 de bases negativas, de los cuales 50 000 de
  quitas, se compensan sin límite 50 000 euros y con el límite los 50 000 restantes de base; el millón
  garantizado queda intacto.
  Fuente: art. 26.1, párrafos 1.º y 3.º, LIS.
* El art. 25.1 exige para el tramo del 23 % un incremento de plantilla «en un mínimo de un 2 por ciento
  sin superar un 5 por ciento» y para el del 26,5 % que «se encuentre entre un 5 y un 10 por ciento»; el
  texto no dice en cuál de los dos cae el 5 % exacto. Queda en
  `Criterios.elCincoPorCientoCierraElTramoDel23`.
  Caso: un incremento del 5 % exacto da el 23 % con la lectura adoptada y el 26,5 % con la contraria.
  Fuente: art. 25.1, párrafo 3.º, LIS.
* El art. 23.1.a) dice que los gastos del numerador —«incluidos los derivados de la subcontratación con
  terceros no vinculados»— «se incrementarán en un 30 por ciento». Queda en
  `Criterios.elRecargoDel30AlcanzaALaSubcontratacionNoVinculada` si el recargo alcanza también a esa
  subcontratación o solo a los gastos propios.
  Caso: con 100 de gastos propios y 100 de subcontratación no vinculada, el numerador es 260 con la
  lectura adoptada y 230 con la contraria.
  Fuente: art. 23.1.a) LIS: «En el numerador, los gastos incurridos por la entidad cedente directamente
  relacionados con la creación del activo, incluidos los derivados de la subcontratación con terceros no
  vinculados con aquella. Estos gastos se incrementarán en un 30 por ciento».
* El art. 25.1.b) no entiende dispuesta la reserva en tres supuestos —separación del socio, eliminación
  por operaciones del capítulo VII del título VII y obligación legal—; se modelan como un solo campo
  porque el efecto es el mismo: la disposición no incumple la indisponibilidad.
  Caso: una reserva eliminada por una escisión acogida al capítulo VII no obliga a regularizar.
  Fuente: art. 25.1.b), párrafos 2.º y 3.º, LIS.
* El art. 25.1 no fija el orden en que se aplican las cantidades pendientes de los 2 años inmediatos y
  sucesivos cuando el tope no las cubre todas. Se aplican por orden de antigüedad, para que caduque
  primero lo que antes vence; el importe total aplicado no depende del orden.
  Caso: con un tope de 100, 60 pendientes de dos períodos antes y 60 del período anterior, se aplican 60
  de los más antiguos y 40 de los siguientes.
  Fuente: art. 25.1, párrafo 6.º, LIS, que solo fija el plazo de 2 años y el límite.

Criterios:
* Tres bifurcaciones del texto quedan parametrizadas en `Criterios`, cada una con su caso y su fuente en
  el docstring del campo: el 5 % exacto del art. 25.1, el alcance del recargo del 30 % del art. 23.1.a) y
  la exigencia de la innovación tecnológica además de la investigación y el desarrollo en el art. 23.1.

Laguna:
* El art. 23.1 no dice qué coeficiente resulta cuando el denominador es cero —una entidad que cede un
  activo cuyos gastos de creación no constan—. El modelo devuelve 0 y la reducción es nula.
  Caso: un activo adquirido íntegramente a un tercero no vinculado sin gastos propios tiene denominador
  positivo y coeficiente, pero uno sin ningún gasto declarado no abre reducción.
  Fuente: art. 23.1 LIS, que define el coeficiente como cociente sin prever el denominador nulo.
* El art. 25.1 no dice qué plantilla media tiene una entidad que en el período anterior no tenía ninguna.
  El modelo devuelve un incremento de 0 puntos básicos y, por tanto, el 20 % general.
  Caso: una entidad constituida el año anterior con plantilla media 0 que en este período emplea a 5
  personas no accede a los tramos incrementados.
  Fuente: art. 25.1, párrafo 3.º, LIS, que compara con «la plantilla media total del período impositivo
  inmediato anterior» sin prever que sea nula.

Fricción:
* El art. 25.1 llama «reducción» a lo que el art. 26.1, al calcular el límite de la compensación, trata
  como una aplicación previa a la base: la reserva de capitalización reduce la base imponible y, a la vez,
  la base previa a esa reducción sirve de magnitud de referencia para el 70 %. No es contradicción —la
  base previa es la de antes de las dos—, pero obliga a no reutilizar la base ya reducida.
  Caso: con una base previa de 100 000 euros, una reserva de 20 000 y 100 000 de bases negativas, el límite
  del 70 % son 70 000 euros sobre los 100 000 previos, no sobre los 80 000 restantes.
  Fuente: art. 26.1, párrafo 1.º, LIS: «la base imponible previa a la aplicación de la reserva de
  capitalización establecida en el artículo 25 de esta Ley y a su compensación».
-/

namespace LeyEspanola.IS.ReduccionesYCompensacionBIN

open LeyEspanola.IS

/-! ## Aritmética auxiliar sobre `Centimos` y `PuntosBasicos` -/

/-- Un tipo de gravamen aplicado sobre una base mayor da una cuota mayor o igual. -/
theorem aplicarTipo_monotono {x y : Centimos} (h : x ≤ y) (tipo : PuntosBasicos) :
    aplicarTipo x tipo ≤ aplicarTipo y tipo := by
  unfold aplicarTipo aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right tipo h)

/-- Un mismo importe con un porcentaje mayor da un resultado mayor o igual. -/
theorem aplicarPuntosBasicos_monotonoEnElPorcentaje (x : Centimos) {p q : PuntosBasicos}
    (h : p ≤ q) : aplicarPuntosBasicos x p ≤ aplicarPuntosBasicos x q := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-- Si el multiplicador no supera al divisor, el producto dividido entre el divisor no supera el
importe multiplicado. Es la razón por la que una renta generada de forma lineal hasta la transformación no
supera la renta total. -/
theorem mul_div_le_del_dividendo {a d k : Nat} (h : k ≤ d) : a * k / d ≤ a := by
  rcases Nat.eq_zero_or_pos d with hd | hd
  · simp [hd]
  · have h1 : a * k ≤ a * d := Nat.mul_le_mul_left a h
    have h2 : a * k / d ≤ a * d / d := Nat.div_le_div_right h1
    rwa [Nat.mul_div_cancel a hd] at h2

/-- Un importe es cota inferior del mínimo de dos importes si lo es de cada uno. -/
theorem le_minCentimos {a b c : Centimos} (h1 : c ≤ a) (h2 : c ≤ b) : c ≤ minCentimos a b := by
  unfold minCentimos
  split
  · exact h1
  · exact h2

/-- Si el dividendo no supera al divisor, el cociente de una división por ese divisor no supera el
multiplicador. Es la razón por la que el coeficiente de nexo no pasa del 100 %. -/
theorem mul_div_le_del_cociente {a d k : Nat} (h : a ≤ d) : a * k / d ≤ k := by
  rcases Nat.eq_zero_or_pos d with hd | hd
  · simp [hd]
  · have h1 : a * k ≤ d * k := Nat.mul_le_mul_right k h
    have h2 : a * k / d ≤ d * k / d := Nat.div_le_div_right h1
    rwa [Nat.mul_div_cancel_left k hd] at h2

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 25.1, párrafos 2.º y 3.º: el tramo del 23 % exige un incremento de la plantilla media «en un
  mínimo de un 2 por ciento sin superar un 5 por ciento» y el del 26,5 % que «se encuentre entre un 5 y
  un 10 por ciento». `true` = el 5 % exacto cierra el tramo del 23 % (lectura adoptada, porque el texto
  dice «sin superar»); `false` = el 5 % exacto abre ya el del 26,5 %, porque también «se encuentra
  entre».
  Caso: una plantilla media de 100 personas que pasa a 105 supone un incremento exacto del 5 %: con
  `true` la reducción es del 23 % del incremento de fondos propios y con `false`, del 26,5 %.
  Fuente: art. 25.1, párrafo 3.º, LIS (BOE-A-2014-12328): «se haya incrementado ... en un mínimo de un
  2 por ciento sin superar un 5 por ciento ... En el supuesto de que el incremento ... se encuentre
  entre un 5 y un 10 por ciento». -/
  elCincoPorCientoCierraElTramoDel23 : Bool := true
  /-- Art. 23.1.a): el recargo del 30 % se predica de «estos gastos», que son los incurridos por la
  entidad cedente «incluidos los derivados de la subcontratación con terceros no vinculados». `true` =
  alcanza también a esa subcontratación (lectura literal adoptada, porque el antecedente de «estos
  gastos» incluye la subcontratación); `false` = solo a los gastos propios, porque la subcontratación
  no son gastos «incurridos por la entidad cedente».
  Caso: con 100 euros de gastos propios y 100 de subcontratación con un tercero no vinculado, el
  numerador es 260 con `true` (200 × 1,3) y 230 con `false` (130 + 100).
  Fuente: art. 23.1.a) LIS (BOE-A-2014-12328): «En el numerador, los gastos incurridos por la entidad
  cedente directamente relacionados con la creación del activo, incluidos los derivados de la
  subcontratación con terceros no vinculados con aquella. Estos gastos se incrementarán en un 30 por
  ciento». -/
  elRecargoDel30AlcanzaALaSubcontratacionNoVinculada : Bool := true
  /-- Art. 23.1, párrafo 1.º: los activos han de derivar «de actividades de investigación y desarrollo e
  innovación tecnológica». `false` = lectura disyuntiva: basta con que el activo derive de investigación
  y desarrollo o de innovación tecnológica (lectura adoptada, que es la práctica del Patent Box para
  patentes derivadas de investigación y desarrollo sin una innovación tecnológica separada); `true` = la
  innovación tecnológica se exige además de la investigación y el desarrollo, de modo que el activo ha de
  derivar de las dos actividades.
  Caso: una patente derivada solo de investigación y desarrollo, sin innovación tecnológica separada, abre
  la reducción con `false` y no la abre con `true`.
  Fuente: [LIS 23.1] (BOE-A-2014-12328): «... patentes, modelos de utilidad, certificados complementarios
  de protección de medicamentos y de productos fitosanitarios, dibujos y modelos legalmente protegidos,
  que deriven de actividades de investigación y desarrollo e innovación tecnológica, y software avanzado
  registrado que derive de actividades de investigación y desarrollo». -/
  laInnovacionTecnologicaSeExigeAdemasDeLaInvestigacionYDesarrollo : Bool := false
  deriving Repr, DecidableEq

/-! ## Artículo 23. Reducción de las rentas procedentes de determinados activos intangibles -/

/-- [LIS 23.1] Activos de los que pueden proceder rentas reducidas, con los que el apartado 5 excluye.
Se enumeran por su denominación legal. -/
inductive ActivoIntangible where
  /-- [LIS 23.1] Patente. -/
  | patente
  /-- [LIS 23.1] Modelo de utilidad. -/
  | modeloDeUtilidad
  /-- [LIS 23.1] Certificado complementario de protección de medicamentos. -/
  | certificadoComplementarioDeProteccionDeMedicamentos
  /-- [LIS 23.1] Certificado complementario de protección de productos fitosanitarios. -/
  | certificadoComplementarioDeProteccionDeProductosFitosanitarios
  /-- [LIS 23.1] Dibujo o modelo legalmente protegido. -/
  | dibujoOModeloLegalmenteProtegido
  /-- [LIS 23.1] Software avanzado registrado que derive de actividades de investigación y desarrollo. -/
  | softwareAvanzadoRegistrado
  /-- [LIS 23.5] Marca. -/
  | marca
  /-- [LIS 23.5] Obra literaria, artística o científica. -/
  | obraLiterariaArtisticaOCientifica
  /-- [LIS 23.5] Película cinematográfica. -/
  | peliculaCinematografica
  /-- [LIS 23.5] Derecho personal susceptible de cesión, como el derecho de imagen. -/
  | derechoDeImagen
  /-- [LIS 23.5] Programa informático distinto del software avanzado registrado del apartado 1. -/
  | programaInformaticoDistintoDelAvanzado
  /-- [LIS 23.5] Equipo industrial, comercial o científico. -/
  | equipoIndustrialComercialOCientifico
  /-- [LIS 23.5] Plano. -/
  | plano
  /-- [LIS 23.5] Fórmula o procedimiento secreto. -/
  | formulaOProcedimientoSecreto
  /-- [LIS 23.5] Derecho sobre informaciones relativas a experiencias industriales, comerciales o
  científicas. -/
  | derechoSobreInformacionesDeExperiencias
  /-- [LIS 23.5] Cualquier otro derecho o activo distinto de los señalados en el apartado 1. -/
  | otroDerechoOActivoDistinto
  deriving Repr, DecidableEq

/-- [LIS 23.1] ¿Es el activo uno de los que enumera el párrafo primero? -/
def ActivoIntangible.esDelApartado1 : ActivoIntangible → Bool
  | .patente => true
  | .modeloDeUtilidad => true
  | .certificadoComplementarioDeProteccionDeMedicamentos => true
  | .certificadoComplementarioDeProteccionDeProductosFitosanitarios => true
  | .dibujoOModeloLegalmenteProtegido => true
  | .softwareAvanzadoRegistrado => true
  | _ => false

/-- [LIS 23.5] ¿Es el activo uno de los que el apartado 5 excluye «en ningún caso»? -/
def ActivoIntangible.esDelApartado5 (a : ActivoIntangible) : Bool :=
  !a.esDelApartado1

example : ActivoIntangible.patente.esDelApartado1 = true := by decide
example : ActivoIntangible.softwareAvanzadoRegistrado.esDelApartado1 = true := by decide
example : ActivoIntangible.marca.esDelApartado1 = false := by decide
example : ActivoIntangible.derechoDeImagen.esDelApartado5 = true := by decide

/-- [LIS 23.1] La marca no da derecho a la reducción y la patente sí: el catálogo del apartado 5 no se
solapa con el del apartado 1. -/
theorem laMarcaEstaFueraYLaPatenteDentro :
    ActivoIntangible.marca.esDelApartado5 = true ∧
      ActivoIntangible.patente.esDelApartado1 = true := by decide

/-- [LIS 23.1] Vía por la que se obtiene la renta: la cesión del derecho de uso o de explotación o la
transmisión del activo. -/
inductive ViaDeRenta where
  /-- [LIS 23.1, párrafo 1.º] Cesión del derecho de uso o de explotación. -/
  | cesionDelDerechoDeUsoOExplotacion
  /-- [LIS 23.1, párrafo 4.º] Transmisión del activo intangible. -/
  | transmisionDelActivo
  deriving Repr, DecidableEq

/-- [LIS 23.1] Datos del activo y de la operación de la que proceden las rentas: el activo, la vía, el
origen exigido, la protección legal y la vinculación con la contraparte. -/
structure DatosDelActivo where
  /-- [LIS 23.1, párrafo 1.º] Activo del que proceden las rentas. -/
  activo : ActivoIntangible := .patente
  /-- [LIS 23.1, párrafos 1.º y 4.º] Vía por la que se obtienen las rentas. -/
  via : ViaDeRenta := .cesionDelDerechoDeUsoOExplotacion
  /-- [LIS 23.1, párrafo 1.º] El activo deriva de actividades de investigación y desarrollo. -/
  derivaDeInvestigacionYDesarrollo : Bool := true
  /-- [LIS 23.1, párrafo 1.º] El activo deriva de actividades de innovación tecnológica. -/
  derivaDeInnovacionTecnologica : Bool := true
  /-- [LIS 23.1, párrafo 5.º] El régimen de protección legal es el de la normativa española, de la Unión
  Europea e internacional en materia de propiedad industrial e intelectual aplicable en territorio
  español. -/
  protegidoSegunLaNormativaDePropiedadIndustrialEIntelectual : Bool := true
  /-- [LIS 23.1, párrafo 4.º y 23.3.a)] El cesionario o adquirente es una persona o entidad vinculada en
  el sentido del art. 18. -/
  contraparteVinculada : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 23.1, párrafo 1.º] ¿Deriva el activo de las actividades que exige el párrafo primero? Los
activos del párrafo primero han de derivar de «actividades de investigación y desarrollo e innovación
tecnológica», con la lectura que fija `Criterios`; el software avanzado registrado, solo de investigación
y desarrollo. Los del apartado 5 no llegan a plantearlo. -/
def DatosDelActivo.cumpleElOrigen (d : DatosDelActivo) (c : Criterios := {}) : Bool :=
  match d.activo, c.laInnovacionTecnologicaSeExigeAdemasDeLaInvestigacionYDesarrollo with
  | .softwareAvanzadoRegistrado, _ => d.derivaDeInvestigacionYDesarrollo
  | _, false => d.derivaDeInvestigacionYDesarrollo || d.derivaDeInnovacionTecnologica
  | _, true => d.derivaDeInvestigacionYDesarrollo && d.derivaDeInnovacionTecnologica

example : ({ derivaDeInvestigacionYDesarrollo := true, derivaDeInnovacionTecnologica := false } :
    DatosDelActivo).cumpleElOrigen = true := by decide
example : ({ derivaDeInvestigacionYDesarrollo := true, derivaDeInnovacionTecnologica := false } :
    DatosDelActivo).cumpleElOrigen
      { laInnovacionTecnologicaSeExigeAdemasDeLaInvestigacionYDesarrollo := true } = false := by decide
example : ({ derivaDeInvestigacionYDesarrollo := false, derivaDeInnovacionTecnologica := true } :
    DatosDelActivo).cumpleElOrigen = true := by decide
example : ({ derivaDeInvestigacionYDesarrollo := false, derivaDeInnovacionTecnologica := true } :
    DatosDelActivo).cumpleElOrigen
      { laInnovacionTecnologicaSeExigeAdemasDeLaInvestigacionYDesarrollo := true } = false := by decide
example : ({ activo := .softwareAvanzadoRegistrado, derivaDeInvestigacionYDesarrollo := true, derivaDeInnovacionTecnologica := false } : DatosDelActivo).cumpleElOrigen { laInnovacionTecnologicaSeExigeAdemasDeLaInvestigacionYDesarrollo := true } = true := by decide

/-- [LIS 23.1, párrafo 4.º] La reducción se extiende a la transmisión solo cuando se realiza entre
entidades que no tienen la condición de vinculadas; la cesión del derecho de uso no tiene esa
condición. -/
def DatosDelActivo.laViaAbreLaReduccion (d : DatosDelActivo) : Bool :=
  match d.via with
  | .cesionDelDerechoDeUsoOExplotacion => true
  | .transmisionDelActivo => !d.contraparteVinculada

/-- [LIS 23.1 y 23.5] ¿Es la renta de un activo que puede acogerse a la reducción del apartado 1? -/
def DatosDelActivo.esReducible (d : DatosDelActivo) (c : Criterios := {}) : Bool :=
  d.activo.esDelApartado1 && d.cumpleElOrigen c &&
    d.protegidoSegunLaNormativaDePropiedadIndustrialEIntelectual && d.laViaAbreLaReduccion

example : ({} : DatosDelActivo).esReducible = true := by decide
example : ({ activo := .marca } : DatosDelActivo).esReducible = false := by decide
example : ({ activo := .softwareAvanzadoRegistrado, derivaDeInvestigacionYDesarrollo := false } :
    DatosDelActivo).esReducible = false := by decide
example : ({ via := .transmisionDelActivo, contraparteVinculada := true } :
    DatosDelActivo).esReducible = false := by decide
example : ({ via := .transmisionDelActivo, contraparteVinculada := false } :
    DatosDelActivo).esReducible = true := by decide
example : ({ derivaDeInnovacionTecnologica := false } : DatosDelActivo).esReducible = true := by decide
example : ({ derivaDeInnovacionTecnologica := false } : DatosDelActivo).esReducible
    { laInnovacionTecnologicaSeExigeAdemasDeLaInvestigacionYDesarrollo := true } = false := by decide

/-- [LIS 23.5] Una marca no abre la reducción ni aunque deriva de investigación y desarrollo y esté
protegida: la exclusión es por la clase de activo. -/
theorem unaMarcaNuncaEsReducible (d : DatosDelActivo) (c : Criterios) (h : d.activo = .marca) :
    d.esReducible c = false := by
  unfold DatosDelActivo.esReducible
  rw [h]
  rfl

/-- [LIS 23.1, párrafo 4.º] Una transmisión entre entidades vinculadas no abre la reducción, mientras
que la cesión del derecho de uso sí puede abrirla aunque la contraparte esté vinculada. -/
theorem laTransmisionEntreVinculadasNoAbreLaReduccion (d : DatosDelActivo)
    (hv : d.via = .transmisionDelActivo) (hc : d.contraparteVinculada = true) :
    d.esReducible = false := by
  unfold DatosDelActivo.esReducible DatosDelActivo.laViaAbreLaReduccion
  rw [hv, hc]
  simp

/-- [LIS 23.1] Gastos incurridos en la creación y adquisición del activo, separados por la vinculación
de la contraparte y por la vía. Quedan fuera los gastos financieros, las amortizaciones de inmuebles y
los no relacionados directamente con la creación, que el precepto excluye del coeficiente. -/
structure GastosDelActivo where
  /-- [LIS 23.1.a)] Gastos incurridos directamente por la entidad cedente en la creación del activo. -/
  propios : Centimos := 0
  /-- [LIS 23.1.a)] Gastos derivados de la subcontratación con terceros no vinculados. -/
  subcontratacionNoVinculada : Centimos := 0
  /-- [LIS 23.1.b)] Gastos derivados de la subcontratación con personas o entidades vinculadas. -/
  subcontratacionVinculada : Centimos := 0
  /-- [LIS 23.1.b)] Gastos de la adquisición del activo. -/
  adquisicionDelActivo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 23.1.b)] Denominador del coeficiente: gastos propios, subcontratación con terceros no
vinculados y con vinculados, y adquisición del activo. -/
def GastosDelActivo.denominador (g : GastosDelActivo) : Centimos :=
  g.propios + g.subcontratacionNoVinculada + g.subcontratacionVinculada + g.adquisicionDelActivo

/-- [LIS 23.1.a)] Gastos a los que se aplica el recargo del 30 %, según el criterio sobre su alcance. -/
def GastosDelActivo.gastosRecargables (g : GastosDelActivo) (c : Criterios := {}) : Centimos :=
  if c.elRecargoDel30AlcanzaALaSubcontratacionNoVinculada then
    g.propios + g.subcontratacionNoVinculada
  else g.propios

/-- [LIS 23.1.a)] Numerador sin el tope del denominador: los gastos recargables incrementados en un
30 %, más la subcontratación no vinculada que no lleve el recargo. -/
def GastosDelActivo.numeradorSinAcotar (g : GastosDelActivo) (c : Criterios := {}) : Centimos :=
  g.gastosRecargables c * 130 / 100 +
    (if c.elRecargoDel30AlcanzaALaSubcontratacionNoVinculada then 0
     else g.subcontratacionNoVinculada)

/-- [LIS 23.1.a)] Numerador del coeficiente, con el tope que el precepto impone «en ningún caso»: no
puede superar el importe del denominador. -/
def GastosDelActivo.numerador (g : GastosDelActivo) (c : Criterios := {}) : Centimos :=
  minCentimos (g.numeradorSinAcotar c) g.denominador

/-- [LIS 23.1] Coeficiente de nexo en puntos básicos (10000 = 1). Un denominador nulo da coeficiente 0. -/
def GastosDelActivo.coeficienteDeNexo (g : GastosDelActivo) (c : Criterios := {}) : PuntosBasicos :=
  g.numerador c * 10000 / g.denominador

/-- [LIS 23.1] Porcentaje de reducción en puntos básicos: el 60 por ciento del coeficiente de nexo. -/
def GastosDelActivo.porcentajeDeReduccion (g : GastosDelActivo) (c : Criterios := {}) :
    PuntosBasicos :=
  g.numerador c * 6000 / g.denominador

example : (GastosDelActivo.mk 10000 0 0 0).porcentajeDeReduccion = 6000 := by decide
example : (GastosDelActivo.mk 10000 0 0 0).coeficienteDeNexo = 10000 := by decide
example : (GastosDelActivo.mk 10000 10000 0 0).numerador = 20000 := by decide
example : (GastosDelActivo.mk 100 100 0 1000).numerador = 260 := by decide
example : (GastosDelActivo.mk 100 100 0 1000).numerador
    { elRecargoDel30AlcanzaALaSubcontratacionNoVinculada := false } = 230 := by decide
example : (GastosDelActivo.mk 0 0 0 10000).porcentajeDeReduccion = 0 := by decide
example : (GastosDelActivo.mk 0 0 0 0).coeficienteDeNexo = 0 := by decide
example : (GastosDelActivo.mk 100 0 0 10000).numerador = 130 := by decide
example : (GastosDelActivo.mk 10000 10000 10000 10000).numerador = 26000 := by decide

/-- [LIS 23.1.a)] El numerador no supera nunca al denominador: es el tope que el precepto impone «en
ningún caso». -/
theorem elNumeradorNoSuperaAlDenominador (g : GastosDelActivo) (c : Criterios) :
    g.numerador c ≤ g.denominador :=
  minCentimos_le_der _ _

/-- [LIS 23.1] El coeficiente de nexo no supera el 100 %. -/
theorem elCoeficienteDeNexoNoSuperaElUno (g : GastosDelActivo) (c : Criterios) :
    g.coeficienteDeNexo c ≤ 10000 :=
  mul_div_le_del_cociente (elNumeradorNoSuperaAlDenominador g c)

/-- [LIS 23.1] La reducción no supera el 60 % de la renta, por alto que sea el numerador. -/
theorem elPorcentajeDeReduccionNoSuperaElSesentaPorCiento (g : GastosDelActivo) (c : Criterios) :
    g.porcentajeDeReduccion c ≤ 6000 :=
  mul_div_le_del_cociente (elNumeradorNoSuperaAlDenominador g c)

/-- [LIS 23.1] Aplicación del porcentaje de reducción a la renta del activo. -/
def reduccionConElCoeficiente (renta : Centimos) (g : GastosDelActivo) (c : Criterios := {}) :
    Centimos :=
  aplicarPuntosBasicos renta (g.porcentajeDeReduccion c)

/-- [LIS 23.1] La reducción del art. 23 nunca llega al 60 % de la renta: el tope del numerador en el
denominador se traslada al importe reducido. -/
theorem laReduccionConElCoeficienteNoSuperaElSesentaPorCiento (renta : Centimos) (g : GastosDelActivo)
    (c : Criterios) : reduccionConElCoeficiente renta g c ≤ aplicarPuntosBasicos renta 6000 :=
  aplicarPuntosBasicos_monotonoEnElPorcentaje renta (elPorcentajeDeReduccionNoSuperaElSesentaPorCiento g c)

example : reduccionConElCoeficiente (euros 100000) (GastosDelActivo.mk 10000 0 0 0) = euros 60000 := by
  decide
example : reduccionConElCoeficiente (euros 100000) (GastosDelActivo.mk 5000 0 0 5000) = euros 39000 := by
  decide

/-- [LIS 23.2] Ingresos y gastos de los que resulta la renta positiva susceptible de reducción. -/
structure RentasDelIntangible where
  /-- [LIS 23.2] Ingresos por la cesión del derecho de uso o de explotación y rentas positivas por la
  transmisión. -/
  ingresos : Centimos := 0
  /-- [LIS 23.2] Gastos directamente relacionados con la creación del activo que no se incorporaron a su
  valor. -/
  gastosNoIncorporadosAlValorDelActivo : Centimos := 0
  /-- [LIS 23.2] Cantidades deducidas por aplicación del art. 12.2 en relación con los activos. -/
  deduccionesDelArt12punto2 : Centimos := 0
  /-- [LIS 23.2] Gastos directamente relacionados con los activos que se integraron en la base
  imponible. -/
  gastosIntegradosEnLaBaseImponible : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 23.2] Suma que los ingresos han de superar para que haya renta positiva susceptible de
reducción. -/
def RentasDelIntangible.sumaQueLosIngresosHanDeSuperar (r : RentasDelIntangible) : Centimos :=
  r.gastosNoIncorporadosAlValorDelActivo + r.deduccionesDelArt12punto2 + r.gastosIntegradosEnLaBaseImponible

/-- [LIS 23.2] Solo el exceso de los ingresos sobre esa suma es renta positiva susceptible de
reducción. -/
def RentasDelIntangible.rentaSusceptibleDeReduccion (r : RentasDelIntangible) : Centimos :=
  r.ingresos - r.sumaQueLosIngresosHanDeSuperar

example : (RentasDelIntangible.mk 10000 1000 0 0).rentaSusceptibleDeReduccion = 9000 := by decide
example : (RentasDelIntangible.mk 1000 1000 500 0).rentaSusceptibleDeReduccion = 0 := by decide

/-- [LIS 23.2] La renta susceptible de reducción no supera los ingresos: solo se reduce el exceso. -/
theorem laRentaSusceptibleDeReduccionNoSuperaLosIngresos (r : RentasDelIntangible) :
    r.rentaSusceptibleDeReduccion ≤ r.ingresos :=
  Nat.sub_le _ _

/-- [LIS 23.2, párrafos 2.º y 3.º] Reducción de una renta negativa posterior: se reduce en el porcentaje
del apartado 1 en tanto no supere las rentas positivas que ya se integraron aplicando la reducción; el
exceso se integra en su totalidad. -/
def reduccionDeLaRentaNegativa (rentaNegativa rentasPositivasYaReducidas : Centimos)
    (pb : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos (minCentimos rentaNegativa rentasPositivasYaReducidas) pb

/-- [LIS 23.2, párrafo 3.º] El exceso de la renta negativa sobre las rentas positivas ya reducidas se
integra en su totalidad: no experimenta reducción alguna. -/
def excesoDeRentaNegativaSinReduccion (rentaNegativa rentasPositivasYaReducidas : Centimos) : Centimos :=
  rentaNegativa - minCentimos rentaNegativa rentasPositivasYaReducidas

example : reduccionDeLaRentaNegativa 1000 600 6000 = 360 := by decide
example : reduccionDeLaRentaNegativa 1000 5000 6000 = 600 := by decide
example : excesoDeRentaNegativaSinReduccion 1000 600 = 400 := by decide
example : excesoDeRentaNegativaSinReduccion 1000 5000 = 0 := by decide

/-- [LIS 23.2, párrafo 3.º] La reducción de la renta negativa no alcanza nunca a su exceso: la parte que
se integra en su totalidad queda fuera. -/
theorem laReduccionDeLaRentaNegativaSoloAlcanzaALaParteCubierta
    (rentaNegativa rentasPositivasYaReducidas : Centimos) (pb : PuntosBasicos) (hp : pb ≤ 10000) :
    reduccionDeLaRentaNegativa rentaNegativa rentasPositivasYaReducidas pb +
        excesoDeRentaNegativaSinReduccion rentaNegativa rentasPositivasYaReducidas ≤
      rentaNegativa := by
  have hm : minCentimos rentaNegativa rentasPositivasYaReducidas ≤ rentaNegativa :=
    minCentimos_le_izq _ _
  have hred : reduccionDeLaRentaNegativa rentaNegativa rentasPositivasYaReducidas pb ≤
      minCentimos rentaNegativa rentasPositivasYaReducidas :=
    aplicarPuntosBasicos_le_importe _ pb hp
  have hsum : minCentimos rentaNegativa rentasPositivasYaReducidas +
      (rentaNegativa - minCentimos rentaNegativa rentasPositivasYaReducidas) = rentaNegativa := by
    rw [Nat.add_comm]
    exact Nat.sub_add_cancel hm
  unfold excesoDeRentaNegativaSinReduccion
  exact Nat.le_trans (Nat.add_le_add hred (Nat.le_refl _)) (Nat.le_of_eq hsum)

/-- [LIS 23.3] Requisitos subjetivos, de localización y formales de la reducción. -/
structure RequisitosDelArt23 where
  /-- [LIS 23.3.a)] El cesionario utiliza los derechos de uso o de explotación en el desarrollo de una
  actividad económica. -/
  cesionarioUsaLosDerechosEnUnaActividadEconomica : Bool := true
  /-- [LIS 23.3.a)] Los resultados de esa utilización se materializan en la entrega de bienes o
  prestación de servicios por el cesionario que generan gastos fiscalmente deducibles en la entidad
  cedente. -/
  losResultadosGeneranGastosDeduciblesEnElCedenteVinculado : Bool := false
  /-- [LIS 23.3.b)] El cesionario reside en un país o territorio de nula tributación o calificado como
  paraíso fiscal. -/
  cesionarioResideEnPaisONulaTributacionOParaisoFiscal : Bool := false
  /-- [LIS 23.3.b)] El cesionario está situado en un Estado miembro de la Unión Europea. -/
  cesionarioSituadoEnUnEstadoMiembroDeLaUnionEuropea : Bool := false
  /-- [LIS 23.3.b)] El contribuyente acredita que la operativa responde a motivos económicos válidos. -/
  acreditaMotivosEconomicosValidos : Bool := false
  /-- [LIS 23.3.b)] El cesionario realiza actividades económicas. -/
  cesionarioRealizaActividadesEconomicas : Bool := false
  /-- [LIS 23.3.c)] El contrato diferencia la contraprestación de las prestaciones accesorias de bienes o
  servicios. -/
  prestacionesAccesoriasDiferenciadasEnElContrato : Bool := true
  /-- [LIS 23.3.d)] La entidad dispone de los registros contables de cada ingreso y de cada gasto directo
  correspondientes a los activos cedidos. -/
  registrosContablesPorCadaActivo : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 23.3.a)] Se cumple la letra a) si el cesionario usa los derechos en una actividad económica y,
cuando está vinculado con el cedente, si los resultados no le generan gastos fiscalmente deducibles. -/
def RequisitosDelArt23.cumpleLaLetraA (r : RequisitosDelArt23) (contraparteVinculada : Bool) : Bool :=
  r.cesionarioUsaLosDerechosEnUnaActividadEconomica &&
    (if contraparteVinculada then !r.losResultadosGeneranGastosDeduciblesEnElCedenteVinculado else true)

/-- [LIS 23.3.b)] La salvedad de la letra b): cesionario en un Estado miembro de la Unión Europea con
motivos económicos válidos acreditados y actividades económicas. -/
def RequisitosDelArt23.salvedadDeLaLetraB (r : RequisitosDelArt23) : Bool :=
  r.cesionarioSituadoEnUnEstadoMiembroDeLaUnionEuropea && r.acreditaMotivosEconomicosValidos &&
    r.cesionarioRealizaActividadesEconomicas

/-- [LIS 23.3.b)] Se cumple la letra b) si el cesionario no reside en un territorio de nula tributación,
o si concurre la salvedad de la Unión Europea. -/
def RequisitosDelArt23.cumpleLaLetraB (r : RequisitosDelArt23) : Bool :=
  !r.cesionarioResideEnPaisONulaTributacionOParaisoFiscal || r.salvedadDeLaLetraB

/-- [LIS 23.3] ¿Se cumplen los cuatro requisitos del apartado 3? -/
def RequisitosDelArt23.cumple (r : RequisitosDelArt23) (contraparteVinculada : Bool) : Bool :=
  r.cumpleLaLetraA contraparteVinculada && r.cumpleLaLetraB &&
    r.prestacionesAccesoriasDiferenciadasEnElContrato && r.registrosContablesPorCadaActivo

example : ({} : RequisitosDelArt23).cumple false = true := by decide
example : ({ cesionarioUsaLosDerechosEnUnaActividadEconomica := false } :
    RequisitosDelArt23).cumple false = false := by decide
example : ({ cesionarioResideEnPaisONulaTributacionOParaisoFiscal := true } :
    RequisitosDelArt23).cumple false = false := by decide
example : ({ cesionarioResideEnPaisONulaTributacionOParaisoFiscal := true, cesionarioSituadoEnUnEstadoMiembroDeLaUnionEuropea := true, acreditaMotivosEconomicosValidos := true, cesionarioRealizaActividadesEconomicas := true } : RequisitosDelArt23).cumple false = true := by decide
example : ({ registrosContablesPorCadaActivo := false } :
    RequisitosDelArt23).cumple false = false := by decide

/-- [LIS 23.3.a)] Con una contraparte no vinculada, la letra a) no mira qué hacen los resultados: el
límite de los gastos deducibles en el cedente solo opera entre vinculadas. -/
theorem laLetraANoSoloSeCumpleEntreVinculadas :
    ({ cesionarioUsaLosDerechosEnUnaActividadEconomica := true, losResultadosGeneranGastosDeduciblesEnElCedenteVinculado := true } : RequisitosDelArt23).cumpleLaLetraA false = true := by decide

/-- [LIS 23.3.a)] Entre vinculadas, generar gastos fiscalmente deducibles en el cedente cierra la
letra a). -/
theorem entreVinculadas_losGastosDeduciblesEnElCedenteCierranLaLetraA :
    ({ cesionarioUsaLosDerechosEnUnaActividadEconomica := true, losResultadosGeneranGastosDeduciblesEnElCedenteVinculado := true } : RequisitosDelArt23).cumpleLaLetraA true = false := by decide

/-- [LIS 23.1 y 23.3] Operación de cesión o transmisión de un activo intangible. -/
structure OperacionDelArt23 where
  /-- [LIS 23.1, 23.2 y 23.5] Activo, vía y vinculación. -/
  datos : DatosDelActivo := {}
  /-- [LIS 23.1] Gastos de creación y adquisición del activo. -/
  gastos : GastosDelActivo := {}
  /-- [LIS 23.2] Ingresos y gastos que determinan la renta susceptible de reducción. -/
  rentas : RentasDelIntangible := {}
  /-- [LIS 23.3] Requisitos de la reducción. -/
  requisitos : RequisitosDelArt23 := {}
  deriving Repr, DecidableEq

/-- [LIS 23.1, 23.3 y 23.5] ¿Nace el derecho a la reducción? -/
def OperacionDelArt23.tieneDerechoALaReduccion (o : OperacionDelArt23)
    (c : Criterios := {}) : Bool :=
  o.datos.esReducible c && o.requisitos.cumple o.datos.contraparteVinculada

/-- [LIS 23.1 y 23.2] Reducción que corresponde por la operación: cero si no nace el derecho. -/
def OperacionDelArt23.reduccion (o : OperacionDelArt23) (c : Criterios := {}) : Centimos :=
  if o.tieneDerechoALaReduccion c then
    reduccionConElCoeficiente o.rentas.rentaSusceptibleDeReduccion o.gastos c
  else 0

example : (({} : OperacionDelArt23)).tieneDerechoALaReduccion = true := by decide
example : ({ datos := { activo := .marca } } : OperacionDelArt23).tieneDerechoALaReduccion = false := by
  decide
example : ({ requisitos := { registrosContablesPorCadaActivo := false } } :
    OperacionDelArt23).tieneDerechoALaReduccion = false := by decide
example : ({ rentas := { ingresos := euros 100000 }, gastos := { propios := 10000 } } :
    OperacionDelArt23).reduccion = euros 60000 := by decide

/-- [LIS 23.1 y 23.3] Sin derecho a la reducción no hay reducción, por mucha renta que haya. -/
theorem sinDerechoNoHayReduccion (o : OperacionDelArt23) (c : Criterios)
    (h : o.tieneDerechoALaReduccion c = false) : o.reduccion c = 0 := by
  unfold OperacionDelArt23.reduccion
  exact ite_eq_right (by simp [h])

/-- [LIS 23.5] La renta de una marca no se reduce nunca: la exclusión del apartado 5 no admite prueba
en contra. -/
theorem laRentaDeUnaMarcaNoSeReduce (o : OperacionDelArt23) (c : Criterios)
    (h : o.datos.activo = .marca) : o.reduccion c = 0 := by
  have hd : o.datos.esReducible c = false := unaMarcaNuncaEsReducible o.datos c h
  apply sinDerechoNoHayReduccion
  unfold OperacionDelArt23.tieneDerechoALaReduccion
  rw [hd]
  rfl

/-- [LIS 23.4] Cuota íntegra que correspondería pagar por las rentas del activo a efectos del art.
31.1.b): se calcula sobre la renta una vez descontada la reducción del apartado 1. -/
def cuotaIntegraDeLasRentasDelActivo (renta reduccion : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarTipo (renta - reduccion) tipo

example : cuotaIntegraDeLasRentasDelActivo (euros 100000) (euros 60000) 2500 = euros 10000 := by decide
example : cuotaIntegraDeLasRentasDelActivo (euros 100000) 0 2500 = euros 25000 := by decide

/-- [LIS 23.4] La reducción del art. 23 no puede aumentar la cuota íntegra de las rentas: al bajar la
base, baja la cuota del art. 31.1.b). -/
theorem laReduccionNoAumentaLaCuotaIntegraDeLasRentas (renta reduccion : Centimos)
    (tipo : PuntosBasicos) : cuotaIntegraDeLasRentasDelActivo renta reduccion tipo ≤
  aplicarTipo renta tipo :=
  aplicarTipo_monotono (Nat.sub_le _ _) tipo

/-- [LIS 23.4] Una reducción mayor nunca da una cuota mayor. -/
theorem unaReduccionMayorNoDaUnaCuotaMayor (renta reduccion1 reduccion2 : Centimos)
    (tipo : PuntosBasicos) (h : reduccion1 ≤ reduccion2) :
    cuotaIntegraDeLasRentasDelActivo renta reduccion2 tipo ≤
      cuotaIntegraDeLasRentasDelActivo renta reduccion1 tipo :=
  aplicarTipo_monotono (Nat.sub_le_sub_left h renta) tipo

/-- [LIS 23.6 y 23.7] Clase de acuerdo previo que puede solicitarse. -/
inductive ClaseDeAcuerdo where
  /-- [LIS 23.6] Acuerdo previo de valoración de ingresos, gastos y rentas de la transmisión. -/
  | valoracion
  /-- [LIS 23.7] Acuerdo previo de calificación del activo y de valoración. -/
  | calificacionYValoracion
  deriving Repr, DecidableEq

/-- [LIS 23.6 y 23.7] Sentido de la resolución del acuerdo previo. -/
inductive ResultadoDelAcuerdo where
  /-- [LIS 23.6] Estimación expresa de la propuesta. -/
  | estimadaExpresamente
  /-- [LIS 23.6] Desestimación expresa. -/
  | desestimadaExpresamente
  /-- [LIS 23.6] Desestimación por silencio: transcurrido el plazo de resolución. -/
  | desestimadaPorSilencio
  /-- [LIS 23.6] Plazo de resolución aún no transcurrido y sin resolución expresa. -/
  | pendiente
  deriving Repr, DecidableEq

/-- [LIS 23.6 y 23.7] Solicitud de acuerdo previo, con la propuesta de valoración y el informe de
calificación que la letra del apartado 7 exige. -/
structure SolicitudDeAcuerdo where
  /-- [LIS 23.6 y 23.7] Clase de acuerdo solicitado. -/
  clase : ClaseDeAcuerdo := .valoracion
  /-- [LIS 23.6] Se presenta con carácter previo a la realización de las operaciones. -/
  presentadaConCaracterPrevio : Bool := true
  /-- [LIS 23.6] Se acompaña de una propuesta de valoración fundamentada en el valor de mercado. -/
  propuestaFundamentadaEnElValorDeMercado : Bool := true
  /-- [LIS 23.7] Informe vinculante de la Dirección General de Tributos sobre la calificación del
  activo. -/
  informeVinculanteDeLaDireccionGeneralDeTributos : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 23.6 y 23.7] ¿Está bien formada la solicitud? El acuerdo de calificación exige además el
informe vinculante de la Dirección General de Tributos. -/
def SolicitudDeAcuerdo.estaBienFormada (s : SolicitudDeAcuerdo) : Bool :=
  s.presentadaConCaracterPrevio && s.propuestaFundamentadaEnElValorDeMercado &&
    (match s.clase with
     | .valoracion => true
     | .calificacionYValoracion => s.informeVinculanteDeLaDireccionGeneralDeTributos)

/-- [LIS 23.6 y 23.7] Sentido de la resolución según lo resuelto y el transcurso del plazo. -/
def SolicitudDeAcuerdo.resultado (s : SolicitudDeAcuerdo) (estimadaExpresamente plazoTranscurrido : Bool) :
    ResultadoDelAcuerdo :=
  if !s.estaBienFormada then .desestimadaExpresamente
  else if estimadaExpresamente then .estimadaExpresamente
  else if plazoTranscurrido then .desestimadaPorSilencio
  else .pendiente

example : ({} : SolicitudDeAcuerdo).resultado true false = .estimadaExpresamente := by decide
example : ({} : SolicitudDeAcuerdo).resultado false true = .desestimadaPorSilencio := by decide
example : ({} : SolicitudDeAcuerdo).resultado false false = .pendiente := by decide
example : ({ clase := .calificacionYValoracion } : SolicitudDeAcuerdo).resultado true true =
    .desestimadaExpresamente := by decide
example : ({ clase := .calificacionYValoracion, informeVinculanteDeLaDireccionGeneralDeTributos := true } : SolicitudDeAcuerdo).resultado true true = .estimadaExpresamente := by decide
example : ({ presentadaConCaracterPrevio := false } : SolicitudDeAcuerdo).resultado false true =
    .desestimadaExpresamente := by decide

/-- [LIS 23.6] El silencio es negativo: transcurrido el plazo sin estimación expresa, la propuesta se
entiende desestimada y no estimada. -/
theorem elSilencioEsNegativo (s : SolicitudDeAcuerdo) (h : s.estaBienFormada = true) :
    s.resultado false true = .desestimadaPorSilencio := by
  simp [SolicitudDeAcuerdo.resultado, h]

/-- [LIS 23.7] El acuerdo de calificación sin informe vinculante de la Dirección General de Tributos no
está bien formado. -/
theorem sinInformeVinculanteNoHayAcuerdoDeCalificacion (s : SolicitudDeAcuerdo)
    (hc : s.clase = .calificacionYValoracion)
    (h : s.informeVinculanteDeLaDireccionGeneralDeTributos = false) :
    s.estaBienFormada = false := by
  unfold SolicitudDeAcuerdo.estaBienFormada
  rw [hc, h]
  simp

/-! ## Artículo 24. Obra benéfico-social de las cajas de ahorro y fundaciones bancarias -/

/-- [LIS 24.1] Entidades que pueden destinar cantidades de sus resultados a la obra benéfico-social. -/
inductive EntidadConObraBeneficoSocial where
  /-- [LIS 24.1] Caja de ahorros. -/
  | cajaDeAhorros
  /-- [LIS 24.1] Fundación bancaria. -/
  | fundacionBancaria
  deriving Repr, DecidableEq

/-- [LIS 24.1] Cantidades destinadas a la obra benéfico-social y su aplicación. -/
structure ObraBeneficoSocial where
  /-- [LIS 24.1] Entidad que la realiza. -/
  entidad : EntidadConObraBeneficoSocial := .cajaDeAhorros
  /-- [LIS 24.1] Cantidades que la entidad destina de sus resultados a financiar obras
  benéfico-sociales. -/
  cantidadesDestinadas : Centimos := 0
  /-- [LIS 24.1] La entidad se rige por las normas propias de su obra benéfico-social. -/
  seRigePorLasNormasDeSuObraBeneficoSocial : Bool := true
  /-- [LIS 24.2] Cantidades aplicadas a inversiones afectas o a sufragar gastos de sostenimiento de las
  instituciones o establecimientos acogidos a la obra. -/
  cantidadesAplicadasAInversionesAfectasOGastosDeSostenimiento : Centimos := 0
  /-- [LIS 24.2] La aplicación se produce en el mismo período impositivo de la asignación o en el
  inmediato siguiente. -/
  aplicadasEnElPeriodoDeLaAsignacionOEnElInmediatoSiguiente : Bool := true
  deriving Repr, DecidableEq

/-- [LIS 24.1] ¿Es fiscalmente deducible la cantidad destinada? El precepto la condiciona a que se
destine «de conformidad con las normas por las que se rigen» las entidades. -/
def ObraBeneficoSocial.esDeducibleLaCantidadDestinada (o : ObraBeneficoSocial) : Bool :=
  o.seRigePorLasNormasDeSuObraBeneficoSocial

/-- [LIS 24.2] Porcentaje mínimo de la asignación que ha de aplicarse: el 50 por ciento. -/
def porcentajeMinimoDeAplicacionDeLaObraBeneficoSocial : PuntosBasicos := 5000

/-- [LIS 24.2] ¿Se aplica al menos el 50 % de la asignación, en el mismo período impositivo o en el
inmediato siguiente, a inversiones afectas o a gastos de sostenimiento? -/
def ObraBeneficoSocial.cumpleLaAplicacionMinima (o : ObraBeneficoSocial) : Bool :=
  o.aplicadasEnElPeriodoDeLaAsignacionOEnElInmediatoSiguiente &&
    decide (aplicarPuntosBasicos o.cantidadesDestinadas porcentajeMinimoDeAplicacionDeLaObraBeneficoSocial ≤
      o.cantidadesAplicadasAInversionesAfectasOGastosDeSostenimiento)

example : ({ cantidadesDestinadas := 100000, cantidadesAplicadasAInversionesAfectasOGastosDeSostenimiento := 50000 } : ObraBeneficoSocial).cumpleLaAplicacionMinima = true := by decide
example : ({ cantidadesDestinadas := 100000, cantidadesAplicadasAInversionesAfectasOGastosDeSostenimiento := 49999 } : ObraBeneficoSocial).cumpleLaAplicacionMinima = false := by decide
example : ({ cantidadesDestinadas := 100000, cantidadesAplicadasAInversionesAfectasOGastosDeSostenimiento := 90000, aplicadasEnElPeriodoDeLaAsignacionOEnElInmediatoSiguiente := false } : ObraBeneficoSocial).cumpleLaAplicacionMinima = false := by decide

/-- [LIS 24.1] Sin regirse por las normas de la obra benéfico-social no hay cantidad deducible. -/
theorem sinLasNormasDeLaObraNoHayDeduccion (o : ObraBeneficoSocial)
    (h : o.seRigePorLasNormasDeSuObraBeneficoSocial = false) :
    o.esDeducibleLaCantidadDestinada = false := by
  unfold ObraBeneficoSocial.esDeducibleLaCantidadDestinada
  exact h

/-- [LIS 24.2] Aplicar el 90 % de la asignación fuera del período de la asignación y del inmediato
siguiente no cumple: la letra del apartado 2 exige, además del 50 %, la proximidad temporal. -/
theorem fueraDePlazoNoSeCumpleAunqueSeApliqueTodo :
    ({ cantidadesDestinadas := 100000, cantidadesAplicadasAInversionesAfectasOGastosDeSostenimiento := 100000, aplicadasEnElPeriodoDeLaAsignacionOEnElInmediatoSiguiente := false } : ObraBeneficoSocial).cumpleLaAplicacionMinima = false := by decide

/-- [LIS 24.3] Partidas de la obra benéfico-social que el apartado 3 declara no integrables en la base
imponible. -/
inductive PartidaNoIntegrable where
  /-- [LIS 24.3.a)] Gastos de mantenimiento de la obra benéfico-social realizados con cargo al fondo de
  obra social, aun cuando excedan de las asignaciones efectuadas. -/
  | gastosDeMantenimientoConCargoAlFondoDeObraSocial
  /-- [LIS 24.3.b)] Rentas derivadas de la transmisión de inversiones afectas a la obra
  benéfico-social. -/
  | rentasDeTransmisionDeInversionesAfectas
  deriving Repr, DecidableEq

/-- [LIS 24.3] ¿Se integra en la base imponible la partida? El apartado 3 dice que no respecto de las dos
que enumera. -/
def PartidaNoIntegrable.seIntegraEnLaBaseImponible : PartidaNoIntegrable → Bool
  | _ => false

/-- [LIS 24.3.a)] ¿Es fiscalmente deducible el gasto de mantenimiento? Lo es cuando, conforme a la
normativa contable aplicable, se registra con cargo a la cuenta de pérdidas y ganancias. -/
def gastoDeMantenimientoEsFiscalmenteDeducible
    (registradoConCargoALaCuentaDePerdidasYGanancias : Bool) : Bool :=
  registradoConCargoALaCuentaDePerdidasYGanancias

example : PartidaNoIntegrable.gastosDeMantenimientoConCargoAlFondoDeObraSocial.seIntegraEnLaBaseImponible = false := by decide
example : PartidaNoIntegrable.rentasDeTransmisionDeInversionesAfectas.seIntegraEnLaBaseImponible = false := by decide
example : gastoDeMantenimientoEsFiscalmenteDeducible true = true := by decide
example : gastoDeMantenimientoEsFiscalmenteDeducible false = false := by decide

/-- [LIS 24.3.b)] Las rentas de la transmisión de inversiones afectas no se integran en la base imponible:
la renta de la venta no tributa por este Impuesto. -/
theorem lasRentasDeLaTransmisionDeInversionesAfectasNoTributan :
    PartidaNoIntegrable.rentasDeTransmisionDeInversionesAfectas.seIntegraEnLaBaseImponible = false := by
  decide

/-- [LIS 24.4] Reducción de la base imponible de la entidad de crédito participada: la dotación a la obra
benéfico-social, en la proporción que los dividendos percibidos representan sobre los ingresos totales de
la fundación bancaria, hasta el límite máximo de esos dividendos. -/
def reduccionEnLaEntidadDeCredito (dotacion dividendosPercibidos ingresosTotalesDeLaFundacionBancaria :
    Centimos) : Centimos :=
  if ingresosTotalesDeLaFundacionBancaria = 0 then 0
  else
    minCentimos (dotacion * dividendosPercibidos / ingresosTotalesDeLaFundacionBancaria)
      dividendosPercibidos

example : reduccionEnLaEntidadDeCredito 10000 5000 20000 = 2500 := by decide
example : reduccionEnLaEntidadDeCredito 10000 5000 20000 ≤ 5000 := by decide
example : reduccionEnLaEntidadDeCredito 90000 5000 10000 = 5000 := by decide
example : reduccionEnLaEntidadDeCredito 10000 5000 0 = 0 := by decide

/-- [LIS 24.4] La reducción no supera nunca los dividendos percibidos: es su límite máximo. -/
theorem laReduccionEnLaEntidadDeCreditoNoSuperaLosDividendos
    (dotacion dividendosPercibidos ingresosTotalesDeLaFundacionBancaria : Centimos) :
    reduccionEnLaEntidadDeCredito dotacion dividendosPercibidos ingresosTotalesDeLaFundacionBancaria ≤
      dividendosPercibidos := by
  unfold reduccionEnLaEntidadDeCredito
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-- [LIS 24.4] Comunicaciones de la fundación bancaria a la entidad de crédito. -/
structure ComunicacionALaEntidadDeCredito where
  /-- [LIS 24.4] Comunica el importe de la reducción así calculada y la no aplicación de esa cantidad como
  partida fiscalmente deducible en su declaración. -/
  comunicaElImporteYLaNoAplicacionComoPartidaDeducible : Bool := true
  /-- [LIS 24.4, párrafo 2.º] Comunica el incumplimiento de la finalidad de la obra benéfico-social, para
  que la entidad de crédito regularice por el art. 125.3. -/
  comunicaElIncumplimientoDeLaFinalidad : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 24.4] ¿Habilita la comunicación la reducción en la entidad de crédito? -/
def ComunicacionALaEntidadDeCredito.habilitaLaReduccion
    (c : ComunicacionALaEntidadDeCredito) : Bool :=
  c.comunicaElImporteYLaNoAplicacionComoPartidaDeducible

/-- [LIS 24.4, párrafo 2.º] ¿Debe comunicarse el incumplimiento? Sí, cuando el importe no se aplicó a los
fines de la obra benéfico-social. -/
def debeComunicarseElIncumplimiento (seAplicoElImporteALaObraBeneficoSocial : Bool) : Bool :=
  !seAplicoElImporteALaObraBeneficoSocial

example : ({} : ComunicacionALaEntidadDeCredito).habilitaLaReduccion = true := by decide
example : ({ comunicaElImporteYLaNoAplicacionComoPartidaDeducible := false } : ComunicacionALaEntidadDeCredito).habilitaLaReduccion = false := by decide
example : debeComunicarseElIncumplimiento false = true := by decide
example : debeComunicarseElIncumplimiento true = false := by decide

/-- [LIS 24.4] Sin la comunicación del importe y de la no deducción, la entidad de crédito no puede
practicar la reducción. -/
theorem sinComunicacionNoHayReduccionEnLaEntidadDeCredito (c : ComunicacionALaEntidadDeCredito)
    (h : c.comunicaElImporteYLaNoAplicacionComoPartidaDeducible = false) :
    c.habilitaLaReduccion = false := by
  unfold ComunicacionALaEntidadDeCredito.habilitaLaReduccion
  exact h

/-! ## Artículo 25. Reserva de capitalización -/

/-- Plantilla media total de la entidad, en centésimas de persona (100 = una persona con jornada
completa). -/
abbrev CentesimasDePersona := Nat

/-- [LIS 25.1, párrafo 3.º] Incremento de la plantilla media del período respecto de la del período
impositivo inmediato anterior, en puntos básicos (200 = 2 %). Una plantilla anterior nula da incremento
0. -/
def incrementoDePlantillaEnPuntosBasicos (anterior actual : CentesimasDePersona) : PuntosBasicos :=
  if anterior = 0 then 0 else (actual - anterior) * 10000 / anterior

example : incrementoDePlantillaEnPuntosBasicos 10000 10300 = 300 := by decide
example : incrementoDePlantillaEnPuntosBasicos 10000 11000 = 1000 := by decide
example : incrementoDePlantillaEnPuntosBasicos 10000 9000 = 0 := by decide
example : incrementoDePlantillaEnPuntosBasicos 0 500 = 0 := by decide

/-- [LIS 25.1] Tramos de la reducción según el incremento de la plantilla media. -/
inductive TramoDePlantilla where
  /-- [LIS 25.1, párrafo 1.º] Sin incremento suficiente: el 20 por ciento general. -/
  | general
  /-- [LIS 25.1, párrafo 3.º] Incremento de al menos el 2 % y sin superar el 5 %: el 23 por ciento. -/
  | del23
  /-- [LIS 25.1, párrafo 3.º] Incremento entre el 5 y el 10 por ciento: el 26,5 por ciento. -/
  | del26punto5
  /-- [LIS 25.1, párrafo 3.º] Incremento superior al 10 por ciento: el 30 por ciento. -/
  | del30
  deriving Repr, DecidableEq

/-- [LIS 25.1] Tramo que corresponde según el incremento de la plantilla media. -/
def tramoDePlantilla (pb : PuntosBasicos) (c : Criterios := {}) : TramoDePlantilla :=
  if pb < 200 then .general
  else if pb ≤ 1000 then
    (if (if c.elCincoPorCientoCierraElTramoDel23 then pb ≤ 500 else pb < 500) then .del23
     else .del26punto5)
  else .del30

/-- [LIS 25.1] Porcentaje de reducción de cada tramo, en puntos básicos. -/
def TramoDePlantilla.porcentaje : TramoDePlantilla → PuntosBasicos
  | .general => 2000
  | .del23 => 2300
  | .del26punto5 => 2650
  | .del30 => 3000

example : tramoDePlantilla 199 = .general := by decide
example : tramoDePlantilla 200 = .del23 := by decide
example : tramoDePlantilla 500 = .del23 := by decide
example : tramoDePlantilla 500 { elCincoPorCientoCierraElTramoDel23 := false } = .del26punto5 := by decide
example : tramoDePlantilla 501 = .del26punto5 := by decide
example : tramoDePlantilla 1000 = .del26punto5 := by decide
example : tramoDePlantilla 1001 = .del30 := by decide

/-- [LIS 25.1] Ningún tramo pasa del 30 por ciento del incremento de fondos propios. -/
theorem elPorcentajeDeCadaTramoNoSuperaElTreintaPorCiento (t : TramoDePlantilla) :
    t.porcentaje ≤ 3000 := by
  cases t <;> decide

/-- [LIS 25.1, párrafo 3.º] Por debajo del 2 % de incremento no hay tramo incrementado: la reducción es
el 20 por ciento general. -/
theorem sinAlcanzarElDosPorCientoElTramoEsElGeneral (pb : PuntosBasicos) (c : Criterios)
    (h : pb < 200) : tramoDePlantilla pb c = .general := by
  unfold tramoDePlantilla
  exact ite_eq_left h

/-- [LIS 25.1, párrafo 3.º] El 2 % exacto ya abre el tramo del 23 por ciento: el precepto dice «en un
mínimo de un 2 por ciento». -/
theorem elDosPorCientoExactoAbreElTramoDelVeintitres :
    tramoDePlantilla 200 = .del23 := by decide

/-- [LIS 25.1, párrafo 3.º] Un incremento superior al 10 % da siempre el tramo del 30 por ciento. -/
theorem incrementoSuperiorAlDiezPorCientoDaElTramoDelTreinta (pb : PuntosBasicos) (c : Criterios)
    (h : 1000 < pb) : tramoDePlantilla pb c = .del30 := by
  have h1 : ¬ pb < 200 :=
    Nat.not_lt.mpr (Nat.le_trans (by decide : 200 ≤ 1000) (Nat.le_of_lt h))
  have h2 : ¬ pb ≤ 1000 := Nat.not_le.mpr h
  unfold tramoDePlantilla
  rw [ite_eq_right h1, ite_eq_right h2]

/-- [LIS 25.1, párrafo 3.º] El 5 % exacto cae en un tramo u otro según el criterio: con la lectura
adoptada cierra el del 23 por ciento; con la contraria, abre el del 26,5 por ciento. Es el caso que hace
visible la bifurcación. -/
theorem elCincoPorCientoExactoDependeDelCriterio :
    (tramoDePlantilla 500 {}).porcentaje = 2300 ∧
      (tramoDePlantilla 500 { elCincoPorCientoCierraElTramoDel23 := false }).porcentaje = 2650 := by
  decide

/-- Importes de una partida que el art. 25.2 excluye, al inicio y al cierre del período impositivo. -/
structure PartidaNoComputable where
  /-- Importe de la partida en los fondos propios al inicio del período impositivo. -/
  alInicio : Centimos := 0
  /-- Importe de la partida en los fondos propios al cierre del período impositivo. -/
  alCierre : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 25.2] Fondos propios al inicio y al cierre, sin incluir los resultados, con las siete partidas que
el apartado 2 ordena no tener en cuenta «al inicio y al final del período impositivo». -/
structure FondosPropios where
  /-- [LIS 25.2] Fondos propios existentes al inicio del ejercicio sin incluir los resultados del
  ejercicio anterior. -/
  alInicioSinLosResultadosDelEjercicioAnterior : Centimos := 0
  /-- [LIS 25.2] Fondos propios existentes al cierre del ejercicio sin incluir los resultados del
  mismo. -/
  alCierreSinLosResultadosDelEjercicio : Centimos := 0
  /-- [LIS 25.2.a)] Aportaciones de los socios. -/
  aportacionesDeLosSocios : PartidaNoComputable := {}
  /-- [LIS 25.2.b)] Ampliaciones de capital o de fondos propios por compensación de créditos. -/
  ampliacionesPorCompensacionDeCreditos : PartidaNoComputable := {}
  /-- [LIS 25.2.c)] Ampliaciones de fondos propios por operaciones con acciones propias o de
  reestructuración. -/
  ampliacionesPorAccionesPropiasODeReestructuracion : PartidaNoComputable := {}
  /-- [LIS 25.2.d)] Reservas de carácter legal o estatutario. -/
  reservasDeCaracterLegalOEstatutario : PartidaNoComputable := {}
  /-- [LIS 25.2.e)] Reservas indisponibles dotadas por aplicación del art. 105 de esta Ley y del art. 27
  de la Ley 19/1994. -/
  reservasIndisponiblesDelArt105YDelArt27DeLaLey19punto1994 : PartidaNoComputable := {}
  /-- [LIS 25.2.f)] Fondos propios que correspondan a una emisión de instrumentos financieros
  compuestos. -/
  instrumentosFinancierosCompuestos : PartidaNoComputable := {}
  /-- [LIS 25.2.g)] Fondos propios que correspondan a variaciones en activos por impuesto diferido
  derivadas de una disminución o aumento del tipo de gravamen. -/
  variacionesEnActivosPorImpuestoDiferidoPorCambioDeTipo : PartidaNoComputable := {}
  deriving Repr, DecidableEq

/-- [LIS 25.2] Suma de las partidas excluidas que figuran en los fondos propios al inicio. -/
def FondosPropios.excluidasAlInicio (f : FondosPropios) : Centimos :=
  f.aportacionesDeLosSocios.alInicio + f.ampliacionesPorCompensacionDeCreditos.alInicio +
    f.ampliacionesPorAccionesPropiasODeReestructuracion.alInicio +
    f.reservasDeCaracterLegalOEstatutario.alInicio +
    f.reservasIndisponiblesDelArt105YDelArt27DeLaLey19punto1994.alInicio +
    f.instrumentosFinancierosCompuestos.alInicio +
    f.variacionesEnActivosPorImpuestoDiferidoPorCambioDeTipo.alInicio

/-- [LIS 25.2] Suma de las partidas excluidas que figuran en los fondos propios al cierre. -/
def FondosPropios.excluidasAlCierre (f : FondosPropios) : Centimos :=
  f.aportacionesDeLosSocios.alCierre + f.ampliacionesPorCompensacionDeCreditos.alCierre +
    f.ampliacionesPorAccionesPropiasODeReestructuracion.alCierre +
    f.reservasDeCaracterLegalOEstatutario.alCierre +
    f.reservasIndisponiblesDelArt105YDelArt27DeLaLey19punto1994.alCierre +
    f.instrumentosFinancierosCompuestos.alCierre +
    f.variacionesEnActivosPorImpuestoDiferidoPorCambioDeTipo.alCierre

/-- [LIS 25.2] Incremento de fondos propios: la diferencia positiva entre los fondos propios al cierre sin
los resultados del ejercicio y los del inicio sin los del ejercicio anterior, descontadas las partidas
excluidas en cada fecha. -/
def FondosPropios.incremento (f : FondosPropios) : Centimos :=
  (f.alCierreSinLosResultadosDelEjercicio - f.excluidasAlCierre) -
    (f.alInicioSinLosResultadosDelEjercicioAnterior - f.excluidasAlInicio)

example : ({ alInicioSinLosResultadosDelEjercicioAnterior := 1000, alCierreSinLosResultadosDelEjercicio := 2500, aportacionesDeLosSocios := { alCierre := 400 } } : FondosPropios).incremento = 1100 := by decide
example : ({ alInicioSinLosResultadosDelEjercicioAnterior := 1000, alCierreSinLosResultadosDelEjercicio := 2500 } : FondosPropios).incremento = 1500 := by decide
example : ({ alInicioSinLosResultadosDelEjercicioAnterior := 2500, alCierreSinLosResultadosDelEjercicio := 1000 } : FondosPropios).incremento = 0 := by decide
example : ({ alInicioSinLosResultadosDelEjercicioAnterior := 0, alCierreSinLosResultadosDelEjercicio := 10000, reservasDeCaracterLegalOEstatutario := { alCierre := 10000 } } : FondosPropios).incremento = 0 := by decide
example : ({ alInicioSinLosResultadosDelEjercicioAnterior := 0, alCierreSinLosResultadosDelEjercicio := 10000, aportacionesDeLosSocios := { alCierre := 10000 } } : FondosPropios).incremento = 0 := by decide

/-- [LIS 25.2] Si los fondos propios computables no crecen, no hay incremento: la diferencia es positiva o
no hay reserva de capitalización. -/
theorem sinIncrementoDeFondosPropiosNoHayBaseParaLaReserva (f : FondosPropios)
    (h : f.alCierreSinLosResultadosDelEjercicio - f.excluidasAlCierre ≤
      f.alInicioSinLosResultadosDelEjercicioAnterior - f.excluidasAlInicio) : f.incremento = 0 := by
  unfold FondosPropios.incremento
  exact Nat.sub_eq_zero_of_le h

/-- [LIS 25.2] Si las partidas excluidas crecen tanto como los fondos propios, no hay incremento: las
aportaciones de los socios y las ampliaciones no generan reserva de capitalización. -/
theorem siLasPartidasExcluidasCrecenIgualNoHayIncremento (f : FondosPropios)
    (h : f.alCierreSinLosResultadosDelEjercicio - f.excluidasAlCierre =
      f.alInicioSinLosResultadosDelEjercicioAnterior - f.excluidasAlInicio) : f.incremento = 0 := by
  unfold FondosPropios.incremento
  rw [h]
  exact Nat.sub_self _

/-- [LIS 25.1] Datos del período impositivo para la reserva de capitalización. -/
structure PeriodoDeReservaDeCapitalizacion where
  /-- [LIS 25.1] El contribuyente tributa al tipo de gravamen de los apartados 1 o 6 del art. 29. -/
  tributaAlTipoDeLosApartados1o6DelArt29 : Bool := true
  /-- [LIS 25.2] Fondos propios del período impositivo. -/
  fondosPropios : FondosPropios := {}
  /-- [LIS 25.1, párrafo 3.º] Plantilla media total del período impositivo. -/
  plantillaMediaDelPeriodo : CentesimasDePersona := 0
  /-- [LIS 25.1, párrafo 3.º] Plantilla media total del período impositivo inmediato anterior. -/
  plantillaMediaDelPeriodoInmediatoAnterior : CentesimasDePersona := 0
  /-- [LIS 25.1, párrafos 5.º y 6.º] Base imponible positiva del período previa a esta reducción, a la
  integración del art. 11.12 y a la compensación de bases imponibles negativas. -/
  baseImponiblePositivaPrevia : Centimos := 0
  /-- [LIS 25.1.ii)] El importe neto de la cifra de negocios es inferior a 1 millón de euros durante los
  12 meses anteriores al inicio del período impositivo. -/
  importeNetoDeLaCifraDeNegociosInferiorAUnMillon : Bool := false
  /-- [LIS 25.1.a)] El incremento de fondos propios se mantiene durante 3 años desde el cierre del período
  impositivo. -/
  incrementoDeFondosPropiosMantenidoTresAnios : Bool := true
  /-- [LIS 25.1.a)] Existen pérdidas contables en la entidad, que exceptúan el mantenimiento. -/
  hayPerdidasContables : Bool := false
  /-- [LIS 25.1.b)] Se dota una reserva por el importe de la reducción, con separación y título apropiado
  en el balance. -/
  reservaDotadaConSeparacionYTituloApropiado : Bool := true
  /-- [LIS 25.1.b)] La reserva es indisponible durante los 3 años del párrafo primero. -/
  reservaIndisponibleDuranteTresAnios : Bool := true
  /-- [LIS 25.1.b), párrafo 2.º] La disposición de la reserva se ampara en alguno de los tres supuestos en
  que no se entiende dispuesta: separación del socio, eliminación por operaciones del capítulo VII del
  título VII u obligación legal. -/
  disposicionAmparadaPorElParrafoSegundo : Bool := false
  /-- [LIS 25.1, párrafo 3.º] El incremento de plantilla se mantiene durante 3 años desde el cierre del
  período impositivo. -/
  incrementoDePlantillaMantenidoTresAnios : Bool := true
  /-- [LIS 25.3] Se aplica en el mismo período impositivo una reducción por factor de agotamiento de los
  arts. 91 o 95. -/
  aplicaFactorDeAgotamiento : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 25.1, párrafo 3.º] Incremento de la plantilla media del período respecto del anterior, en puntos
básicos. -/
def PeriodoDeReservaDeCapitalizacion.incrementoDePlantilla (p : PeriodoDeReservaDeCapitalizacion) :
    PuntosBasicos :=
  incrementoDePlantillaEnPuntosBasicos p.plantillaMediaDelPeriodoInmediatoAnterior
    p.plantillaMediaDelPeriodo

/-- [LIS 25.1] Tramo de la reducción que corresponde al período impositivo. -/
def PeriodoDeReservaDeCapitalizacion.tramo (p : PeriodoDeReservaDeCapitalizacion)
    (c : Criterios := {}) : TramoDePlantilla :=
  tramoDePlantilla p.incrementoDePlantilla c

/-- [LIS 25.1.a)] El incremento de fondos propios se mantiene 3 años desde el cierre, salvo por la
existencia de pérdidas contables. -/
def PeriodoDeReservaDeCapitalizacion.cumpleLaLetraA (p : PeriodoDeReservaDeCapitalizacion) : Bool :=
  p.incrementoDeFondosPropiosMantenidoTresAnios || p.hayPerdidasContables

/-- [LIS 25.1.b)] La reserva se dota separada y con título apropiado y es indisponible durante 3 años; la
disposición amparada por el párrafo 2.º no la incumple. -/
def PeriodoDeReservaDeCapitalizacion.cumpleLaLetraB (p : PeriodoDeReservaDeCapitalizacion) : Bool :=
  p.reservaDotadaConSeparacionYTituloApropiado &&
    (p.reservaIndisponibleDuranteTresAnios || p.disposicionAmparadaPorElParrafoSegundo)

/-- [LIS 25.1, párrafo 3.º] El incremento de plantilla que da lugar a un tramo incrementado ha de
mantenerse 3 años desde el cierre del período impositivo. -/
def PeriodoDeReservaDeCapitalizacion.cumpleElMantenimientoDeLaPlantilla
    (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios := {}) : Bool :=
  match p.tramo c with
  | .general => true
  | _ => p.incrementoDePlantillaMantenidoTresAnios

/-- [LIS 25.1] ¿Se cumplen los requisitos del apartado 1? -/
def PeriodoDeReservaDeCapitalizacion.cumpleLosRequisitos (p : PeriodoDeReservaDeCapitalizacion)
    (c : Criterios := {}) : Bool :=
  p.cumpleLaLetraA && p.cumpleLaLetraB && p.cumpleElMantenimientoDeLaPlantilla c

/-- [LIS 25.1 y 25.3] ¿Nace el derecho a la reducción? Se exige tributar al tipo de los apartados 1 o 6
del art. 29 y no aplicar el factor de agotamiento en el mismo período impositivo. -/
def PeriodoDeReservaDeCapitalizacion.tieneDerecho (p : PeriodoDeReservaDeCapitalizacion)
    (c : Criterios := {}) : Bool :=
  p.tributaAlTipoDeLosApartados1o6DelArt29 && p.cumpleLosRequisitos c &&
    !p.aplicaFactorDeAgotamiento

/-- [LIS 25.1, párrafos 5.º y 6.º] Tope de la reducción: el 20 por ciento de la base imponible positiva
previa, o el 25 por ciento si el importe neto de la cifra de negocios es inferior a 1 millón de euros. -/
def PeriodoDeReservaDeCapitalizacion.limite (p : PeriodoDeReservaDeCapitalizacion) : Centimos :=
  if p.importeNetoDeLaCifraDeNegociosInferiorAUnMillon then
    aplicarPuntosBasicos p.baseImponiblePositivaPrevia 2500
  else aplicarPuntosBasicos p.baseImponiblePositivaPrevia 2000

/-- [LIS 25.1] Reducción del período impositivo: el porcentaje del tramo sobre el incremento de fondos
propios, acotado por el tope del párrafo 5.º. -/
def PeriodoDeReservaDeCapitalizacion.reduccion (p : PeriodoDeReservaDeCapitalizacion)
    (c : Criterios := {}) : Centimos :=
  if p.tieneDerecho c then
    minCentimos (aplicarPuntosBasicos p.fondosPropios.incremento (p.tramo c).porcentaje) p.limite
  else 0

example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, baseImponiblePositivaPrevia := euros 1000000 } : PeriodoDeReservaDeCapitalizacion).reduccion = euros 20000 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 10500, baseImponiblePositivaPrevia := euros 1000000 } : PeriodoDeReservaDeCapitalizacion).reduccion = euros 23000 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 10500, baseImponiblePositivaPrevia := euros 1000000 } : PeriodoDeReservaDeCapitalizacion).reduccion { elCincoPorCientoCierraElTramoDel23 := false } = euros 26500 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, plantillaMediaDelPeriodoInmediatoAnterior := 10000, plantillaMediaDelPeriodo := 11500, baseImponiblePositivaPrevia := euros 1000000 } : PeriodoDeReservaDeCapitalizacion).reduccion = euros 30000 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, baseImponiblePositivaPrevia := euros 50000 } : PeriodoDeReservaDeCapitalizacion).reduccion = euros 10000 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, baseImponiblePositivaPrevia := euros 50000, importeNetoDeLaCifraDeNegociosInferiorAUnMillon := true } : PeriodoDeReservaDeCapitalizacion).reduccion = euros 12500 := by decide
example : ({ aplicaFactorDeAgotamiento := true } : PeriodoDeReservaDeCapitalizacion).reduccion = 0 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, incrementoDeFondosPropiosMantenidoTresAnios := false, baseImponiblePositivaPrevia := euros 1000000 } : PeriodoDeReservaDeCapitalizacion).reduccion = 0 := by decide
example : ({ fondosPropios := { alInicioSinLosResultadosDelEjercicioAnterior := euros 100000, alCierreSinLosResultadosDelEjercicio := euros 200000 }, incrementoDeFondosPropiosMantenidoTresAnios := false, hayPerdidasContables := true, baseImponiblePositivaPrevia := euros 1000000 } : PeriodoDeReservaDeCapitalizacion).reduccion = euros 20000 := by decide

/-- [LIS 25.1, párrafo 5.º] La reducción no supera nunca el tope del 20 % —o del 25 %— de la base
imponible positiva previa. -/
theorem laReduccionNoSuperaElTope (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios) :
    p.reduccion c ≤ p.limite := by
  unfold PeriodoDeReservaDeCapitalizacion.reduccion
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-- [LIS 25.1] La reducción no supera el 30 por ciento del incremento de fondos propios: el tope del
párrafo 5.º recorta, pero el porcentaje máximo del párrafo 3.º también. -/
theorem laReduccionNoSuperaElTreintaPorCientoDelIncremento
    (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios) :
    p.reduccion c ≤ aplicarPuntosBasicos p.fondosPropios.incremento 3000 := by
  unfold PeriodoDeReservaDeCapitalizacion.reduccion
  split
  · exact Nat.le_trans (minCentimos_le_izq _ _)
      (aplicarPuntosBasicos_monotonoEnElPorcentaje _
        (elPorcentajeDeCadaTramoNoSuperaElTreintaPorCiento (p.tramo c)))
  · exact Nat.zero_le _

/-- [LIS 25.1 y 25.3] Sin derecho a la reducción no hay reducción. -/
theorem sinDerechoNoHayReserva (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios)
    (h : p.tieneDerecho c = false) : p.reduccion c = 0 := by
  unfold PeriodoDeReservaDeCapitalizacion.reduccion
  exact ite_eq_right (by simp [h])

/-- [LIS 25.3] La incompatibilidad con el factor de agotamiento se impone aunque se cumplan todos los
demás requisitos. -/
theorem elFactorDeAgotamientoAnulaLaReserva (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios)
    (h : p.aplicaFactorDeAgotamiento = true) : p.reduccion c = 0 := by
  apply sinDerechoNoHayReserva
  unfold PeriodoDeReservaDeCapitalizacion.tieneDerecho
  rw [h]
  simp

/-- [LIS 25.1.a)] Las pérdidas contables exceptúan el mantenimiento del incremento de fondos propios. -/
theorem lasPerdidasContablesExceptuanElMantenimiento (p : PeriodoDeReservaDeCapitalizacion)
    (h : p.hayPerdidasContables = true) : p.cumpleLaLetraA = true := by
  unfold PeriodoDeReservaDeCapitalizacion.cumpleLaLetraA
  rw [h]
  simp

/-- [LIS 25.4] ¿Procede la regularización de las cantidades indebidamente reducidas, con los intereses de
demora, por el cauce del art. 125.3? -/
def procedeLaRegularizacion (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios)
    (reduccionAplicada : Centimos) : Bool :=
  !p.cumpleLosRequisitos c && decide (0 < reduccionAplicada)

example : procedeLaRegularizacion {} {} 1000 = false := by decide
example : procedeLaRegularizacion { incrementoDeFondosPropiosMantenidoTresAnios := false } {} 1000 = true := by decide
example : procedeLaRegularizacion { incrementoDeFondosPropiosMantenidoTresAnios := false } {} 0 = false := by decide

/-- [LIS 25.4] El incumplimiento de los requisitos sobre una reducción ya practicada obliga a
regularizar. -/
theorem elIncumplimientoObligaARegularizar (p : PeriodoDeReservaDeCapitalizacion) (c : Criterios)
    (reduccionAplicada : Centimos) (h : p.cumpleLosRequisitos c = false)
    (hpos : 0 < reduccionAplicada) : procedeLaRegularizacion p c reduccionAplicada = true := by
  have hd : decide (0 < reduccionAplicada) = true := decide_eq_true hpos
  unfold procedeLaRegularizacion
  rw [h, hd]
  rfl

/-- [LIS 25.1, párrafo 6.º] Cantidades pendientes de aplicar por insuficiencia de base imponible, por
antigüedad: las del período en curso, las del inmediato anterior y las de dos períodos antes, que son las
últimas que caben en los «2 años inmediatos y sucesivos». -/
structure PendientesDeReserva where
  /-- [LIS 25.1] Cantidad generada en el período impositivo en curso. -/
  delPeriodoEnCurso : Centimos := 0
  /-- [LIS 25.1] Cantidad generada en el período impositivo inmediato anterior. -/
  delPeriodoInmediatoAnterior : Centimos := 0
  /-- [LIS 25.1] Cantidad generada dos períodos impositivos antes: último año en que puede aplicarse. -/
  deDosPeriodosAntes : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIS 25.1, párrafo 6.º] Total de cantidades pendientes aplicables en el período. -/
def PendientesDeReserva.total (p : PendientesDeReserva) : Centimos :=
  p.deDosPeriodosAntes + p.delPeriodoInmediatoAnterior + p.delPeriodoEnCurso

/-- [LIS 25.1, párrafo 6.º] Cantidad que se aplica en el período, con el tope de las letras i) y ii). -/
def PendientesDeReserva.aplicado (p : PendientesDeReserva) (limite : Centimos) : Centimos :=
  minCentimos p.total limite

/-- [LIS 25.1, párrafo 6.º] Lo que queda pendiente tras aplicar el tope, por orden de antigüedad. -/
def PendientesDeReserva.restante (p : PendientesDeReserva) (limite : Centimos) : PendientesDeReserva :=
  let resto := limite - p.deDosPeriodosAntes
  let resto2 := resto - p.delPeriodoInmediatoAnterior
  { deDosPeriodosAntes := p.deDosPeriodosAntes - limite
  , delPeriodoInmediatoAnterior := p.delPeriodoInmediatoAnterior - resto
  , delPeriodoEnCurso := p.delPeriodoEnCurso - resto2 }

/-- [LIS 25.1, párrafo 6.º] Cierre del período impositivo: lo generado dos períodos antes ya no cabe en
los «2 años inmediatos y sucesivos» y deja de ser aplicable. -/
def PendientesDeReserva.trasElCierre (p : PendientesDeReserva) : PendientesDeReserva :=
  { deDosPeriodosAntes := p.delPeriodoInmediatoAnterior
  , delPeriodoInmediatoAnterior := p.delPeriodoEnCurso
  , delPeriodoEnCurso := 0 }

example : (PendientesDeReserva.mk 100 200 300).total = 600 := by decide
example : (PendientesDeReserva.mk 100 200 300).aplicado 250 = 250 := by decide
example : (PendientesDeReserva.mk 100 200 300).restante 250 = PendientesDeReserva.mk 100 200 50 := by decide
example : (PendientesDeReserva.mk 100 200 300).restante 550 = PendientesDeReserva.mk 50 0 0 := by decide
example : (PendientesDeReserva.mk 100 200 300).restante 50 = PendientesDeReserva.mk 100 200 250 := by decide
example : (PendientesDeReserva.mk 100 200 300).trasElCierre = PendientesDeReserva.mk 0 100 200 := by decide

/-- [LIS 25.1, párrafo 6.º] Lo pendiente por orden de antigüedad se aplica hasta el tope: el importe
aplicado es el total pendiente si cabe y el tope si no. -/
theorem loAplicadoEsElTotalOElTope (p : PendientesDeReserva) (limite : Centimos) :
    p.aplicado limite = p.total ∨ p.aplicado limite = limite := by
  unfold PendientesDeReserva.aplicado minCentimos
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- [LIS 25.1, párrafo 6.º] Lo que queda de dos períodos antes caduca al cerrar el período impositivo: solo
caben 2 años inmediatos y sucesivos. -/
theorem loQueQuedaDeDosPeriodosAntesCaducaTrasElCierre (p : PendientesDeReserva) :
    (p.trasElCierre).total + p.deDosPeriodosAntes = p.total := by
  simp only [PendientesDeReserva.trasElCierre, PendientesDeReserva.total]
  ac_rfl

/-- [LIS 25.1, párrafo 6.º] Una cantidad pendiente de dos períodos antes que no se aplicó ya no vuelve: al
cerrar el período impositivo el total pendiente baja en ese importe. -/
theorem laCantidadDeDosPeriodosAntesSePierdeSiNoSeAplica (p : PendientesDeReserva)
    (h : 0 < p.deDosPeriodosAntes) : (p.trasElCierre).total < p.total := by
  have hsum := loQueQuedaDeDosPeriodosAntesCaducaTrasElCierre p
  have hlt : (p.trasElCierre).total < (p.trasElCierre).total + p.deDosPeriodosAntes :=
    Nat.lt_add_of_pos_right h
  rw [hsum] at hlt
  exact hlt

/-! ## Artículo 26 y disposición adicional decimoquinta. Compensación de bases imponibles negativas -/

/-- [LIS 26.1 y LIS DA15] Porcentaje del límite de la compensación según el importe neto de la cifra de
negocios de los 12 meses anteriores: el 70 por ciento general, el 50 por ciento a partir de 20 millones de
euros y el 25 por ciento a partir de 60 millones. -/
def porcentajeDelLimiteDeCompensacion (importeNetoDeLaCifraDeNegocios : Centimos) : PuntosBasicos :=
  if importeNetoDeLaCifraDeNegocios < euros 20000000 then 7000
  else if importeNetoDeLaCifraDeNegocios < euros 60000000 then 5000
  else 2500

example : porcentajeDelLimiteDeCompensacion (euros 19999999) = 7000 := by decide
example : porcentajeDelLimiteDeCompensacion (euros 20000000) = 5000 := by decide
example : porcentajeDelLimiteDeCompensacion (euros 59999999) = 5000 := by decide
example : porcentajeDelLimiteDeCompensacion (euros 60000000) = 2500 := by decide
example : porcentajeDelLimiteDeCompensacion 0 = 7000 := by decide

/-- [LIS 26.1] Por debajo de 20 millones de euros de cifra de negocios rige el límite general del 70 por
ciento. -/
theorem conCifraDeNegociosMenorDeVeinteMillonesElLimiteEsElSetentaPorCiento (incn : Centimos)
    (h : incn < euros 20000000) : porcentajeDelLimiteDeCompensacion incn = 7000 := by
  unfold porcentajeDelLimiteDeCompensacion
  exact ite_eq_left h

/-- [LIS DA15] A partir de 20 millones de euros de cifra de negocios el límite se reduce al 50 por ciento
para los períodos impositivos iniciados a partir del 1 de enero de 2024. -/
theorem conCifraDeNegociosDeVeinteMillonesElLimiteEsElCincuentaPorCiento (incn : Centimos)
    (h1 : euros 20000000 ≤ incn) (h2 : incn < euros 60000000) :
    porcentajeDelLimiteDeCompensacion incn = 5000 := by
  have h0 : ¬ incn < euros 20000000 := Nat.not_lt.mpr h1
  unfold porcentajeDelLimiteDeCompensacion
  rw [ite_eq_right h0]
  exact ite_eq_left h2

/-- [LIS DA15] A partir de 60 millones de euros de cifra de negocios el límite se reduce al 25 por ciento. -/
theorem conCifraDeNegociosDeSesentaMillonesElLimiteEsElVeinticincoPorCiento (incn : Centimos)
    (h : euros 60000000 ≤ incn) : porcentajeDelLimiteDeCompensacion incn = 2500 := by
  have h1 : ¬ incn < euros 20000000 :=
    Nat.not_lt.mpr (Nat.le_trans (by decide : euros 20000000 ≤ euros 60000000) h)
  have h2 : ¬ incn < euros 60000000 := Nat.not_lt.mpr h
  unfold porcentajeDelLimiteDeCompensacion
  rw [ite_eq_right h1, ite_eq_right h2]

/-- [LIS 26.1 y LIS DA15] Ningún límite baja del 25 por ciento. -/
theorem elLimiteDeCompensacionNoBajaDelVeinticincoPorCiento (incn : Centimos) :
    2500 ≤ porcentajeDelLimiteDeCompensacion incn := by
  unfold porcentajeDelLimiteDeCompensacion
  split
  · decide
  · split
    · decide
    · decide

/-- [LIS 26.1 y LIS DA15] Ningún límite supera el 70 por ciento general. -/
theorem elLimiteDeCompensacionNoSuperaElSetentaPorCiento (incn : Centimos) :
    porcentajeDelLimiteDeCompensacion incn ≤ 7000 := by
  unfold porcentajeDelLimiteDeCompensacion
  split
  · decide
  · split
    · decide
    · decide

/-- [LIS DT36] Límite del primer párrafo del art. 26.1 en los períodos impositivos iniciados en el año 2016:
el 60 por ciento para los contribuyentes a los que no resulte aplicable la disposición adicional
decimoquinta. Se formaliza como regla de ese año y no alcanza a los períodos posteriores. -/
def porcentajeDelLimiteDeCompensacionEnElAnio2016 (importeNetoDeLaCifraDeNegocios : Centimos)
    (seAplicaLaDisposicionAdicionalDecimoquinta : Bool) : PuntosBasicos :=
  if seAplicaLaDisposicionAdicionalDecimoquinta then
    porcentajeDelLimiteDeCompensacion importeNetoDeLaCifraDeNegocios
  else 6000

example : porcentajeDelLimiteDeCompensacionEnElAnio2016 (euros 1000000) false = 6000 := by decide
example : porcentajeDelLimiteDeCompensacionEnElAnio2016 (euros 1000000) true = 7000 := by decide
example : porcentajeDelLimiteDeCompensacionEnElAnio2016 (euros 60000000) true = 2500 := by decide

/-- [LIS DT36] En 2016 el límite general es el 60 por ciento, una décima parte menos que el 70 por ciento
del art. 26.1: la diferencia entre los dos porcentajes es de 1000 puntos básicos. -/
theorem enElAnio2016ElLimiteBajaDiezPuntos (importeNetoDeLaCifraDeNegocios : Centimos)
    (h : importeNetoDeLaCifraDeNegocios < euros 20000000) :
    porcentajeDelLimiteDeCompensacionEnElAnio2016 importeNetoDeLaCifraDeNegocios false + 1000 =
      porcentajeDelLimiteDeCompensacion importeNetoDeLaCifraDeNegocios := by
  rw [conCifraDeNegociosMenorDeVeinteMillonesElLimiteEsElSetentaPorCiento _ h]
  rfl

/-- [LIS 26.1, párrafo 2.º] Millón de euros que en todo caso puede compensarse en el período impositivo. -/
def topeMinimoDeCompensacion : Centimos := euros 1000000

/-- [LIS 26.2] Prorrateo del tope cuando el período impositivo dura menos de un año: el millón de euros
multiplicado por la proporción entre la duración del período y el año. -/
def topeMinimoDeCompensacionProrrateado (diasDelPeriodoImpositivo : Nat) : Centimos :=
  topeMinimoDeCompensacion * diasDelPeriodoImpositivo / 365

example : topeMinimoDeCompensacionProrrateado 365 = euros 1000000 := by decide
example : topeMinimoDeCompensacionProrrateado 73 = euros 200000 := by decide
example : topeMinimoDeCompensacionProrrateado 0 = 0 := by decide

/-- [LIS 26.2] El tope prorrateado no supera nunca el millón de euros de un período de un año. -/
theorem elTopeProrrateadoNoSuperaElMillon (diasDelPeriodoImpositivo : Nat)
    (h : diasDelPeriodoImpositivo ≤ 365) :
    topeMinimoDeCompensacionProrrateado diasDelPeriodoImpositivo ≤ topeMinimoDeCompensacion := by
  have h1 : topeMinimoDeCompensacion * diasDelPeriodoImpositivo ≤ topeMinimoDeCompensacion * 365 :=
    Nat.mul_le_mul_left _ h
  have h2 : topeMinimoDeCompensacion * diasDelPeriodoImpositivo / 365 ≤
      topeMinimoDeCompensacion * 365 / 365 :=
    Nat.div_le_div_right h1
  rwa [Nat.mul_div_cancel _ (by decide : 0 < 365)] at h2

/-- [LIS 26.4] Circunstancias cuya concurrencia impide compensar las bases imponibles negativas. -/
structure CircunstanciasDelArt26punto4 where
  /-- [LIS 26.4.a)] La mayoría del capital social o de los derechos a participar en los resultados fue
  adquirida por una persona o entidad, o por un conjunto de personas o entidades vinculadas, con
  posterioridad a la conclusión del período impositivo al que corresponde la base imponible negativa. -/
  adquisicionDeLaMayoriaConPosterioridadAlPeriodo : Bool := false
  /-- [LIS 26.4.b)] Quienes adquirieron tenían una participación inferior al 25 por ciento en el momento
  de la conclusión de ese período impositivo. -/
  participacionPreviaInferiorAlVeinticincoPorCiento : Bool := false
  /-- [LIS 26.4.c).1.º] La entidad adquirida no venía realizando actividad económica alguna dentro de los
  3 meses anteriores a la adquisición. -/
  sinActividadEconomicaEnLosTresMesesAnteriores : Bool := false
  /-- [LIS 26.4.c).2.º] La entidad realiza en los 2 años posteriores una actividad económica diferente o
  adicional que determina por sí misma un importe neto de la cifra de negocios superior al 50 por ciento
  del importe medio de los 2 años anteriores. -/
  actividadDiferenteOAdicionalQueSuperaLaMitadDeLaCifraDeNegociosAnterior : Bool := false
  /-- [LIS 26.4.c).3.º] La entidad adquirida es patrimonial en los términos del art. 5.2. -/
  esEntidadPatrimonialDelArt5punto2 : Bool := false
  /-- [LIS 26.4.c).4.º] La entidad ha sido dada de baja en el índice de entidades por la letra b) del
  apartado 1 del art. 119. -/
  dadaDeBajaEnElIndiceDeEntidades : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 26.4.c)] ¿Concurre alguna de las cuatro circunstancias de la letra c)? El precepto las ofrece como
alternativas: «se encuentre en alguna de las siguientes circunstancias». -/
def CircunstanciasDelArt26punto4.concurreAlgunaDeLaLetraC
    (c : CircunstanciasDelArt26punto4) : Bool :=
  c.sinActividadEconomicaEnLosTresMesesAnteriores ||
    c.actividadDiferenteOAdicionalQueSuperaLaMitadDeLaCifraDeNegociosAnterior ||
    c.esEntidadPatrimonialDelArt5punto2 || c.dadaDeBajaEnElIndiceDeEntidades

/-- [LIS 26.4] ¿Impiden estas circunstancias compensar las bases imponibles negativas? El precepto exige que
concurran las tres letras: «cuando concurran las siguientes circunstancias». -/
def CircunstanciasDelArt26punto4.impidenLaCompensacion
    (c : CircunstanciasDelArt26punto4) : Bool :=
  c.adquisicionDeLaMayoriaConPosterioridadAlPeriodo &&
    c.participacionPreviaInferiorAlVeinticincoPorCiento && c.concurreAlgunaDeLaLetraC

example : ({} : CircunstanciasDelArt26punto4).impidenLaCompensacion = false := by decide
example : ({ adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true } : CircunstanciasDelArt26punto4).impidenLaCompensacion = false := by decide
example : ({ adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true, participacionPreviaInferiorAlVeinticincoPorCiento := true } : CircunstanciasDelArt26punto4).impidenLaCompensacion = false := by decide
example : ({ adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true, participacionPreviaInferiorAlVeinticincoPorCiento := true, esEntidadPatrimonialDelArt5punto2 := true } : CircunstanciasDelArt26punto4).impidenLaCompensacion = true := by decide
example : ({ adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true, participacionPreviaInferiorAlVeinticincoPorCiento := true, dadaDeBajaEnElIndiceDeEntidades := true } : CircunstanciasDelArt26punto4).impidenLaCompensacion = true := by decide

/-- [LIS 26.4.c)] Basta una de las cuatro circunstancias de la letra c): no hace falta que la entidad sea
inactiva, patrimonial y esté de baja a la vez. -/
theorem bastaUnaDeLasCuatroCircunstanciasDeLaLetraC :
    ({ sinActividadEconomicaEnLosTresMesesAnteriores := true } : CircunstanciasDelArt26punto4).concurreAlgunaDeLaLetraC = true ∧
      ({ esEntidadPatrimonialDelArt5punto2 := true } : CircunstanciasDelArt26punto4).concurreAlgunaDeLaLetraC = true ∧
        ({ dadaDeBajaEnElIndiceDeEntidades := true } : CircunstanciasDelArt26punto4).concurreAlgunaDeLaLetraC = true := by
  decide

/-- [LIS 26.4] Sin la adquisición de la mayoría del capital no se impide la compensación, por muy inactiva
que fuera la entidad. -/
theorem sinAdquisicionDeLaMayoriaNoSeImpideLaCompensacion
    (c : CircunstanciasDelArt26punto4)
    (h : c.adquisicionDeLaMayoriaConPosterioridadAlPeriodo = false) :
    c.impidenLaCompensacion = false := by
  unfold CircunstanciasDelArt26punto4.impidenLaCompensacion
  rw [h]
  rfl

/-- [LIS 26.4] Con una participación previa del 25 por ciento o más no se impide la compensación. -/
theorem conParticipacionPreviaSuficienteNoSeImpideLaCompensacion
    (c : CircunstanciasDelArt26punto4)
    (h : c.participacionPreviaInferiorAlVeinticincoPorCiento = false) :
    c.impidenLaCompensacion = false := by
  unfold CircunstanciasDelArt26punto4.impidenLaCompensacion
  rw [h]
  simp

/-- [LIS 26.1 a 26.4 y LIS DA15] Datos del período impositivo para la compensación de bases imponibles
negativas. -/
structure PeriodoDeCompensacion where
  /-- [LIS 26.1] Base imponible positiva del período previa a la aplicación de la reserva de capitalización
  del art. 25 y a la compensación. -/
  baseImponiblePositivaPrevia : Centimos := 0
  /-- [LIS 26.1] Bases imponibles negativas de períodos anteriores pendientes de compensación. -/
  basesImponiblesNegativasPendientes : Centimos := 0
  /-- [LIS 26.1, párrafo 3.º] Rentas del período correspondientes a quitas o esperas consecuencia de un
  acuerdo con los acreedores del contribuyente. -/
  rentasPorQuitasOEsperasDeAcuerdoConLosAcreedores : Centimos := 0
  /-- [LIS 26.1 y LIS DA15] Importe neto de la cifra de negocios de los 12 meses anteriores al inicio del
  período impositivo. -/
  importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores : Centimos := 0
  /-- [LIS 26.2] Duración del período impositivo en días (365 = un año). -/
  diasDelPeriodoImpositivo : Nat := 365
  /-- [LIS 26.1, párrafo 4.º] La entidad se extingue en el período impositivo. -/
  seExtingueLaEntidad : Bool := false
  /-- [LIS 26.1, párrafo 4.º] La extinción es consecuencia de una operación de reestructuración a la que
  se aplica el régimen especial del capítulo VII del título VII. -/
  extincionPorReestructuracionDelCapituloVII : Bool := false
  /-- [LIS 26.3] Entidad de nueva creación del art. 29.1 en uno de los 3 primeros períodos impositivos en
  que se genera base imponible positiva previa a su compensación. -/
  nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva : Bool := false
  /-- [LIS 26.4] Circunstancias de la entidad adquirida que impiden la compensación. -/
  circunstanciasDelApartado4 : CircunstanciasDelArt26punto4 := {}
  deriving Repr, DecidableEq

/-- [LIS 26.1, párrafo 4.º y 26.3] Supuestos en que la limitación a la compensación no se aplica: la
extinción de la entidad —salvo que sea consecuencia de una reestructuración del capítulo VII del título
VII— y los 3 primeros períodos de una entidad de nueva creación con base imponible positiva. -/
def PeriodoDeCompensacion.laLimitacionNoSeAplica (p : PeriodoDeCompensacion) : Bool :=
  (p.seExtingueLaEntidad && !p.extincionPorReestructuracionDelCapituloVII) ||
    p.nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva

/-- [LIS 26.1 y LIS DA15] Límite porcentual de la compensación sobre la base imponible previa. -/
def PeriodoDeCompensacion.limitePorcentual (p : PeriodoDeCompensacion) (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base
    (porcentajeDelLimiteDeCompensacion p.importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores)

/-- [LIS 26.1 y 26.2] Máximo compensable con el resto de rentas: el mayor entre el límite porcentual y el
tope del millón de euros prorrateado, que se garantiza «en todo caso». -/
def PeriodoDeCompensacion.limiteAplicable (p : PeriodoDeCompensacion)
    (baseSujetaAlLimite : Centimos) : Centimos :=
  maxCentimos (p.limitePorcentual baseSujetaAlLimite)
    (topeMinimoDeCompensacionProrrateado p.diasDelPeriodoImpositivo)

/-- [LIS 26.1, párrafo 3.º] Bases imponibles negativas compensables con las rentas de quitas o esperas de un
acuerdo con los acreedores: no les alcanza la limitación. -/
def PeriodoDeCompensacion.compensacionPorQuitasOEsperas (p : PeriodoDeCompensacion) : Centimos :=
  minCentimos
    (minCentimos p.rentasPorQuitasOEsperasDeAcuerdoConLosAcreedores p.baseImponiblePositivaPrevia)
    p.basesImponiblesNegativasPendientes

/-- [LIS 26.1 a 26.4] Bases imponibles negativas compensables con el resto de rentas, con el límite general o
reforzado y el tope garantizado. Las circunstancias del apartado 4 se evalúan antes que las excepciones al
límite del apartado 1, párrafo 4.º, y del apartado 3: el art. 26.4 no levanta el límite sino que prohíbe
compensar, de modo que alcanza también a las entidades de nueva creación y a las que se extinguen. -/
def PeriodoDeCompensacion.compensacionSujetaAlLimite (p : PeriodoDeCompensacion) : Centimos :=
  let rentasRestantes := p.baseImponiblePositivaPrevia - p.compensacionPorQuitasOEsperas
  let pendientesRestantes := p.basesImponiblesNegativasPendientes - p.compensacionPorQuitasOEsperas
  if p.circunstanciasDelApartado4.impidenLaCompensacion then 0
  else if p.laLimitacionNoSeAplica then minCentimos rentasRestantes pendientesRestantes
  else minCentimos (minCentimos (p.limiteAplicable rentasRestantes) rentasRestantes) pendientesRestantes

/-- [LIS 26.1 a 26.4] Total de bases imponibles negativas compensables en el período impositivo. -/
def PeriodoDeCompensacion.compensacion (p : PeriodoDeCompensacion) : Centimos :=
  p.compensacionPorQuitasOEsperas + p.compensacionSujetaAlLimite

example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000 } : PeriodoDeCompensacion).compensacion = euros 1400000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores := euros 20000000 } : PeriodoDeCompensacion).compensacion = euros 1000000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores := euros 60000000 } : PeriodoDeCompensacion).compensacion = euros 1000000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, importeNetoDeLaCifraDeNegociosDeLosDoceMesesAnteriores := euros 60000000, diasDelPeriodoImpositivo := 365 } : PeriodoDeCompensacion).compensacion = euros 1000000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 500000, basesImponiblesNegativasPendientes := euros 900000 } : PeriodoDeCompensacion).compensacion = euros 500000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, seExtingueLaEntidad := true } : PeriodoDeCompensacion).compensacion = euros 2000000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, seExtingueLaEntidad := true, extincionPorReestructuracionDelCapituloVII := true } : PeriodoDeCompensacion).compensacion = euros 1400000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva := true } : PeriodoDeCompensacion).compensacion = euros 2000000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, circunstanciasDelApartado4 := { adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true, participacionPreviaInferiorAlVeinticincoPorCiento := true, esEntidadPatrimonialDelArt5punto2 := true } } : PeriodoDeCompensacion).compensacion = 0 := by decide
example : ({ baseImponiblePositivaPrevia := euros 2000000, basesImponiblesNegativasPendientes := euros 5000000, nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva := true, circunstanciasDelApartado4 := { adquisicionDeLaMayoriaConPosterioridadAlPeriodo := true, participacionPreviaInferiorAlVeinticincoPorCiento := true, sinActividadEconomicaEnLosTresMesesAnteriores := true } } : PeriodoDeCompensacion).compensacion = 0 := by decide
example : ({ baseImponiblePositivaPrevia := euros 100000, basesImponiblesNegativasPendientes := euros 500000, rentasPorQuitasOEsperasDeAcuerdoConLosAcreedores := euros 50000 } : PeriodoDeCompensacion).compensacion = euros 100000 := by decide
example : ({ baseImponiblePositivaPrevia := euros 100000, basesImponiblesNegativasPendientes := euros 30000, rentasPorQuitasOEsperasDeAcuerdoConLosAcreedores := euros 50000 } : PeriodoDeCompensacion).compensacion = euros 30000 := by decide

/-- [LIS 26.1 y 26.2] La compensación no supera nunca la base imponible positiva previa: la base disponible
acota también el millón de euros garantizado. -/
theorem laCompensacionNoSuperaLaBaseImponiblePrevia (p : PeriodoDeCompensacion) :
    p.compensacion ≤ p.baseImponiblePositivaPrevia := by
  have hq : p.compensacionPorQuitasOEsperas ≤ p.baseImponiblePositivaPrevia :=
    Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_der _ _)
  have hc : p.compensacionSujetaAlLimite ≤
      p.baseImponiblePositivaPrevia - p.compensacionPorQuitasOEsperas := by
    unfold PeriodoDeCompensacion.compensacionSujetaAlLimite
    dsimp only
    split
    · exact Nat.zero_le _
    · split
      · exact minCentimos_le_izq _ _
      · exact Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_der _ _)
  unfold PeriodoDeCompensacion.compensacion
  calc p.compensacionPorQuitasOEsperas + p.compensacionSujetaAlLimite
      ≤ p.compensacionPorQuitasOEsperas +
          (p.baseImponiblePositivaPrevia - p.compensacionPorQuitasOEsperas) :=
        Nat.add_le_add_left hc _
    _ = p.baseImponiblePositivaPrevia := by
        rw [Nat.add_comm]
        exact Nat.sub_add_cancel hq

/-- [LIS 26.1 y 26.2] La compensación no supera las bases imponibles negativas pendientes. -/
theorem laCompensacionNoSuperaLasBasesPendientes (p : PeriodoDeCompensacion) :
    p.compensacion ≤ p.basesImponiblesNegativasPendientes := by
  have hq : p.compensacionPorQuitasOEsperas ≤ p.basesImponiblesNegativasPendientes :=
    minCentimos_le_der _ _
  have hc : p.compensacionSujetaAlLimite ≤
      p.basesImponiblesNegativasPendientes - p.compensacionPorQuitasOEsperas := by
    unfold PeriodoDeCompensacion.compensacionSujetaAlLimite
    dsimp only
    split
    · exact Nat.zero_le _
    · split
      · exact minCentimos_le_der _ _
      · exact minCentimos_le_der _ _
  unfold PeriodoDeCompensacion.compensacion
  calc p.compensacionPorQuitasOEsperas + p.compensacionSujetaAlLimite
      ≤ p.compensacionPorQuitasOEsperas +
          (p.basesImponiblesNegativasPendientes - p.compensacionPorQuitasOEsperas) :=
        Nat.add_le_add_left hc _
    _ = p.basesImponiblesNegativasPendientes := by
        rw [Nat.add_comm]
        exact Nat.sub_add_cancel hq

/-- [LIS 26.1, párrafo 2.º] El millón de euros —prorrateado, en su caso— se puede compensar en todo caso: el
tope garantizado es cota inferior del límite aplicable. -/
theorem elTopeDelMillonSeGarantizaEnTodoCaso (p : PeriodoDeCompensacion)
    (baseSujetaAlLimite : Centimos) :
    topeMinimoDeCompensacionProrrateado p.diasDelPeriodoImpositivo ≤
      p.limiteAplicable baseSujetaAlLimite :=
  le_maxCentimos_der _ _

/-- [LIS 26.3] Una entidad de nueva creación en los 3 primeros períodos con base positiva compensa sin
límite: la limitación no se le aplica. -/
theorem laNuevaCreacionCompensaSinLimite (p : PeriodoDeCompensacion)
    (h : p.nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva = true) :
    p.laLimitacionNoSeAplica = true := by
  unfold PeriodoDeCompensacion.laLimitacionNoSeAplica
  rw [h]
  simp

/-- [LIS 26.1, párrafo 4.º] La extinción de la entidad alivia del límite; la extinción por una reestructuración
del capítulo VII del título VII no, y el régimen del apartado 4 del art. 26 vuelve a aplicarse. -/
theorem laExtincionPorReestructuracionMantieneElLimite (p : PeriodoDeCompensacion)
    (h : p.seExtingueLaEntidad = true) (hr : p.extincionPorReestructuracionDelCapituloVII = true)
    (hn : p.nuevaCreacionEnLosTresPrimerosPeriodosConBasePositiva = false) :
    p.laLimitacionNoSeAplica = false := by
  unfold PeriodoDeCompensacion.laLimitacionNoSeAplica
  rw [h, hr, hn]
  simp

/-- [LIS 26.4] Las circunstancias del apartado 4 cierran la compensación entera, también la de las bases
negativas que cabrían en el millón de euros y la de las entidades a las que no se aplica el límite: el
apartado 4 prohíbe compensar y no levanta el límite, de modo que no cede ante las excepciones de los
apartados 1, párrafo 4.º, y 3. -/
theorem lasCircunstanciasDelApartado4CierranLaCompensacionSujetaAlLimite
    (p : PeriodoDeCompensacion)
    (hc : p.circunstanciasDelApartado4.impidenLaCompensacion = true) :
    p.compensacionSujetaAlLimite = 0 := by
  unfold PeriodoDeCompensacion.compensacionSujetaAlLimite
  dsimp only
  exact ite_eq_left (by simp [hc])

/-- [LIS 26.5] Plazo de prescripción del derecho de la Administración a comprobar las bases imponibles
negativas compensadas o pendientes de compensación: 10 años desde el día siguiente al fin del plazo de
declaración del período en que se generó el derecho. -/
def plazoDeComprobacionDeBasesImponiblesNegativas : Nat := 10

/-- [LIS 26.5] ¿Ha prescrito el derecho a comprobar las bases imponibles negativas? -/
def prescritaLaComprobacionDeBasesImponiblesNegativas (aniosTranscurridos : Nat) : Bool :=
  decide (plazoDeComprobacionDeBasesImponiblesNegativas ≤ aniosTranscurridos)

/-- [LIS 26.5, párrafo 2.º] Transcurrido el plazo, el contribuyente ha de acreditar las bases negativas
mediante la exhibición de la liquidación o autoliquidación y la contabilidad, con acreditación de su
depósito en el Registro Mercantil durante ese plazo. -/
def debeAcreditarLasBasesConLaLiquidacionYLaContabilidad (aniosTranscurridos : Nat) : Bool :=
  prescritaLaComprobacionDeBasesImponiblesNegativas aniosTranscurridos

example : prescritaLaComprobacionDeBasesImponiblesNegativas 9 = false := by decide
example : prescritaLaComprobacionDeBasesImponiblesNegativas 10 = true := by decide
example : debeAcreditarLasBasesConLaLiquidacionYLaContabilidad 11 = true := by decide
example : debeAcreditarLasBasesConLaLiquidacionYLaContabilidad 3 = false := by decide

/-- [LIS 26.5] Antes de los 10 años el derecho a comprobar no ha prescrito, y el contribuyente no está
obligado a la acreditación del párrafo 2.º. -/
theorem antesDeDiezAniosNoHaPrescrito (aniosTranscurridos : Nat) (h : aniosTranscurridos < 10) :
    prescritaLaComprobacionDeBasesImponiblesNegativas aniosTranscurridos = false := by
  have h10 : ¬ plazoDeComprobacionDeBasesImponiblesNegativas ≤ aniosTranscurridos :=
    Nat.not_le.mpr h
  unfold prescritaLaComprobacionDeBasesImponiblesNegativas
  exact decide_eq_false_iff_not.mpr h10

/-- [LIS 26.5 y LIS 66 bis LGT] A los 10 años prescribe la comprobación de las bases negativas, el mismo plazo
que la LGT fija para las bases o cuotas compensables o pendientes de aplicar. -/
theorem aLosDiezAniosPrescribeLaComprobacion :
    prescritaLaComprobacionDeBasesImponiblesNegativas 10 = true ∧
      debeAcreditarLasBasesConLaLiquidacionYLaContabilidad 10 = true := by
  decide

/-! ## Artículos 27 y 28. Período impositivo y devengo del impuesto -/

/-- [LIS 27.2] Causa de conclusión del período impositivo antes del cierre del ejercicio económico. -/
inductive CausaDeConclusion where
  /-- [LIS 27.1] Ninguna: el período impositivo coincide con el ejercicio económico. -/
  | ninguna
  /-- [LIS 27.2.a)] Extinción de la entidad. -/
  | extincion
  /-- [LIS 27.2.b)] Cambio de residencia de la entidad residente en territorio español al extranjero. -/
  | cambioDeResidenciaAlExtranjero
  /-- [LIS 27.2.c)] Transformación de la forma jurídica de la entidad que determina la no sujeción a este
  Impuesto de la entidad resultante. -/
  | transformacionDeLaFormaJuridicaQueDeterminaLaNoSujecion
  /-- [LIS 27.2.d)] Transformación de la forma societaria, o modificación del estatuto o del régimen
  jurídico, que determina la modificación del tipo de gravamen o la aplicación de un régimen tributario
  distinto. -/
  | transformacionOModificacionQueCambiaElTipoOElRegimen
  deriving Repr, DecidableEq

/-- [LIS 27] Período impositivo de la entidad. -/
structure PeriodoImpositivoDelImpuesto where
  /-- [LIS 27.1] El período impositivo coincide con el ejercicio económico de la entidad. -/
  coincideConElEjercicioEconomico : Bool := true
  /-- [LIS 27.2] Causa de conclusión que concurre, si alguna. -/
  causaDeConclusion : CausaDeConclusion := .ninguna
  /-- [LIS 27.3] Duración del período impositivo en meses. -/
  mesesDeDuracion : Nat := 12
  /-- [LIS 27.1 y 28] Primer día del período impositivo. -/
  inicio : Fecha := ⟨2026, 1, 1⟩
  /-- [LIS 27.2 y 28] Último día del período impositivo. -/
  fin : Fecha := ⟨2026, 12, 31⟩
  /-- [LIS 27.2.d)] Renta derivada de la transmisión posterior de los elementos patrimoniales existentes
  en el momento de la transformación o modificación. -/
  rentaDeLaTransmisionPosterior : Centimos := 0
  /-- [LIS 27.2.d)] Meses de tenencia del elemento transmitido hasta la transformación o modificación. -/
  mesesDeTenenciaHastaLaTransformacion : Nat := 0
  /-- [LIS 27.2.d)] Meses de tenencia total del elemento transmitido. -/
  mesesDeTenenciaTotal : Nat := 0
  deriving Repr, DecidableEq

/-- [LIS 27.2] ¿Concluye el período impositivo antes del cierre del ejercicio económico? -/
def PeriodoImpositivoDelImpuesto.concluyeAnticipadamente
    (p : PeriodoImpositivoDelImpuesto) : Bool :=
  match p.causaDeConclusion with
  | .ninguna => false
  | _ => true

/-- [LIS 27.3] El período impositivo no excede de 12 meses. -/
def PeriodoImpositivoDelImpuesto.cumpleLaDuracionMaxima
    (p : PeriodoImpositivoDelImpuesto) : Bool :=
  decide (p.mesesDeDuracion ≤ 12)

/-- [LIS 27.2.c)] Con la transformación de la forma jurídica que determina la no sujeción, se entiende que la
entidad se ha disuelto con los efectos del art. 17.5. -/
def PeriodoImpositivoDelImpuesto.seEntiendeDisueltaConLosEfectosDelArt17punto5
    (p : PeriodoImpositivoDelImpuesto) : Bool :=
  match p.causaDeConclusion with
  | .transformacionDeLaFormaJuridicaQueDeterminaLaNoSujecion => true
  | _ => false

/-- [LIS 27.2.d)] Renta generada de forma lineal, salvo prueba en contrario, durante todo el tiempo de
tenencia; la parte generada hasta la transformación o modificación se grava al tipo y régimen que hubieran
correspondido de haberse conservado la forma, estatuto o régimen originarios. -/
def rentaGeneradaHastaLaTransformacion (renta : Centimos) (mesesDeTenencia
    mesesHastaLaTransformacion : Nat) : Centimos :=
  if mesesDeTenencia = 0 then 0 else renta * mesesHastaLaTransformacion / mesesDeTenencia

example : rentaGeneradaHastaLaTransformacion 12000 24 12 = 6000 := by decide
example : rentaGeneradaHastaLaTransformacion 12000 0 12 = 0 := by decide
example : rentaGeneradaHastaLaTransformacion 12000 24 24 = 12000 := by decide

/-- [LIS 27.2.d)] La parte de la renta generada hasta la transformación no supera la renta total de la
transmisión: el reparto lineal no inventa renta. -/
theorem laRentaHastaLaTransformacionNoSuperaLaRenta (renta : Centimos) (mesesDeTenencia
    mesesHastaLaTransformacion : Nat) (h : mesesHastaLaTransformacion ≤ mesesDeTenencia) :
    rentaGeneradaHastaLaTransformacion renta mesesDeTenencia mesesHastaLaTransformacion ≤ renta := by
  unfold rentaGeneradaHastaLaTransformacion
  split
  · exact Nat.zero_le _
  · exact mul_div_le_del_dividendo h

/-- [LIS 27.2] Cualquiera de las cuatro causas del apartado 2 concluye el período impositivo antes del
ejercicio económico. -/
theorem unaCausaDistintaDeNingunaConcluyeElPeriodo (p : PeriodoImpositivoDelImpuesto)
    (h : p.causaDeConclusion = .cambioDeResidenciaAlExtranjero) :
    p.concluyeAnticipadamente = true := by
  simp [PeriodoImpositivoDelImpuesto.concluyeAnticipadamente, h]

/-- [LIS 27.1] Sin causa de conclusión, el período impositivo coincide con el ejercicio económico. -/
theorem sinCausaDeConclusionNoConcluyeAntes (p : PeriodoImpositivoDelImpuesto)
    (h : p.causaDeConclusion = .ninguna) : p.concluyeAnticipadamente = false := by
  simp [PeriodoImpositivoDelImpuesto.concluyeAnticipadamente, h]

/-- [LIS 27.2.c) y 27.2.d)] Los efectos del art. 17.5 solo se anudan a la transformación que determina la no
sujeción, no a la que solo cambia el tipo de gravamen o el régimen. -/
theorem soloLaNoSujecionAnudaLosEfectosDelArt17punto5 (p : PeriodoImpositivoDelImpuesto)
    (h : p.causaDeConclusion = .transformacionOModificacionQueCambiaElTipoOElRegimen) :
    p.seEntiendeDisueltaConLosEfectosDelArt17punto5 = false := by
  simp [PeriodoImpositivoDelImpuesto.seEntiendeDisueltaConLosEfectosDelArt17punto5, h]

/-- [LIS 27.2.c)] La transformación que determina la no sujeción sí anuda los efectos del art. 17.5: la base
imponible se determina como si la entidad se hubiera disuelto. -/
theorem laTransformacionSinSujecionDisuelveLaEntidad (p : PeriodoImpositivoDelImpuesto)
    (h : p.causaDeConclusion = .transformacionDeLaFormaJuridicaQueDeterminaLaNoSujecion) :
    p.seEntiendeDisueltaConLosEfectosDelArt17punto5 = true := by
  simp [PeriodoImpositivoDelImpuesto.seEntiendeDisueltaConLosEfectosDelArt17punto5, h]

/-- [LIS 27.3] Un período impositivo de más de 12 meses incumple la duración máxima. -/
theorem unPeriodoDeMasDeDoceMesesIncumpleLaDuracionMaxima (p : PeriodoImpositivoDelImpuesto)
    (h : 12 < p.mesesDeDuracion) : p.cumpleLaDuracionMaxima = false := by
  unfold PeriodoImpositivoDelImpuesto.cumpleLaDuracionMaxima
  exact decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)

/-- [LIS 27.3] Un período impositivo de 12 meses o menos respeta la duración máxima. -/
theorem unPeriodoDeDoceMesesCumpleLaDuracionMaxima (p : PeriodoImpositivoDelImpuesto)
    (h : p.mesesDeDuracion = 12) : p.cumpleLaDuracionMaxima = true := by
  unfold PeriodoImpositivoDelImpuesto.cumpleLaDuracionMaxima
  rw [h]
  rfl

/-- [LIS 28] El impuesto se devenga el último día del período impositivo. -/
def PeriodoImpositivoDelImpuesto.fechaDeDevengo (p : PeriodoImpositivoDelImpuesto) : Fecha :=
  p.fin

example : ({} : PeriodoImpositivoDelImpuesto).fechaDeDevengo = ⟨2026, 12, 31⟩ := by decide
example : ({ fin := ⟨2026, 6, 30⟩, causaDeConclusion := .extincion, mesesDeDuracion := 6 } : PeriodoImpositivoDelImpuesto).fechaDeDevengo = ⟨2026, 6, 30⟩ := by rfl

/-- [LIS 28] El devengo es el último día del período impositivo, sea el del cierre del ejercicio económico o
el de la causa de conclusión anticipada. -/
theorem elDevengoEsElUltimoDiaDelPeriodo (p : PeriodoImpositivoDelImpuesto) :
    p.fechaDeDevengo = p.fin := rfl

/-- [LIS 27.2 y 28] Si la entidad se extingue antes del cierre del año natural, el devengo se adelanta al día
de la extinción y no espera al 31 de diciembre. -/
theorem laConclusionAnticipadaAdelantaElDevengo (p : PeriodoImpositivoDelImpuesto)
    (h : p.causaDeConclusion = .extincion) (hf : Fecha.esAnterior p.fin ⟨2026, 12, 31⟩ = true) :
    p.concluyeAnticipadamente = true ∧ Fecha.esAnterior p.fechaDeDevengo ⟨2026, 12, 31⟩ = true := by
  constructor
  · simp [PeriodoImpositivoDelImpuesto.concluyeAnticipadamente, h]
  · unfold PeriodoImpositivoDelImpuesto.fechaDeDevengo
    exact hf

/-- [LIS 26.2, 27.3 y 28] El período que concluye antes de los 12 meses devenga antes y prorratea el tope del
millón de euros: 73 días de período dejan el tope en 200 000 euros. -/
theorem unPeriodoDeSetentaYTresDiasProrrateaElTopeDelMillon :
    topeMinimoDeCompensacionProrrateado 73 = euros 200000 := by decide

end LeyEspanola.IS.ReduccionesYCompensacionBIN
