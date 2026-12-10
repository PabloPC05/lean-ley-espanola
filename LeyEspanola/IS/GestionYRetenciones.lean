import LeyEspanola.IS.Tipos

/-!
# Impuesto sobre Sociedades — gestión del Impuesto, retenciones y orden jurisdiccional

Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades (LIS), texto consolidado de
`fuentes/es/BOE-A-2014-12328.md` (BOE-A-2014-12328, última actualización 21/11/2026). Se cubren el
Título VIII completo (arts. 118 a 131), con sus siete capítulos, y el Título IX (art. 132).

Se formaliza:
* el índice de entidades: quién se inscribe en el de cada Delegación y quién no ([LIS 118.1]), la
  reserva reglamentaria de los tres trámites ([LIS 118.2]), las dos causas del acuerdo de baja
  provisional —fallido por insolvencia total y falta de declaración en 3 períodos impositivos
  consecutivos— con la audiencia previa ([LIS 119.1]), la nota marginal y el cierre registral
  ([LIS 119.2]) y la subsistencia de las obligaciones tributarias ([LIS 119.3]);
* las obligaciones contables y las facultades de comprobación, con el deber de separar rentas exentas
  y no exentas de las entidades del capítulo XIV del título VII ([LIS 120.1]), el alcance del examen
  de la contabilidad con los programas y los soportes magnéticos, las facultades de analizar, tomar
  nota y obtener copia «a su cargo» y la regularización de partidas de operaciones de períodos
  prescritos ([LIS 120.2]) y el deber de las dominantes de facilitar las cuentas del grupo a
  requerimiento de la Inspección ([LIS 120.3]);
* la presunción de rentas por bienes y derechos no contabilizados: presunción de adquisición con
  renta no declarada y de titularidad por la posesión ([LIS 121.1], [LIS 121.2]), el importe de la
  renta —valor de adquisición menos deudas efectivas no contabilizadas, nunca negativo, con el valor
  de adquisición probado por los justificantes o, en su defecto, por las reglas de la Ley General
  Tributaria— ([LIS 121.3]), las deudas inexistentes ([LIS 121.4]), la imputación al período más
  antiguo no prescrito salvo prueba ([LIS 121.5]) y la validez fiscal del valor incorporado ([LIS
  121.6]);
* las revalorizaciones contables voluntarias: menciones de la memoria y su reiteración anual ([LIS
  122.1]) y la infracción grave con multa del 5 por ciento, una sola vez, que no incorpora el importe
  al valor fiscal ([LIS 122.2]);
* la presunción de retribución por valor de mercado en el método de estimación indirecta ([LIS 123]);
* la declaración: plazo de 25 días naturales siguientes a los 6 meses posteriores a la conclusión del
  período impositivo, con el doble plazo del párrafo tercero ([LIS 124.1]); la exención total de
  declarar del art. 9.1 ([LIS 124.2]); el deber de declarar la totalidad de las rentas de los
  contribuyentes del art. 9.2, 9.3 y 9.4 y la excepción de los del 9.3 con los umbrales de 75.000 y
  2.000 euros y la retención de todas sus rentas no exentas ([LIS 124.3]); la autoliquidación y el
  ingreso ([LIS 125.1]), el pago en bienes del Patrimonio Histórico Español ([LIS 125.2]), la
  condición de los beneficios fiscales y su regularización ([LIS 125.3]) y la liquidación provisional
  ([LIS 126]);
* la devolución de oficio: el plazo de 6 meses desde el fin del plazo de declaración o desde la
  presentación extemporánea ([LIS 127.1]), el exceso sobre la cuota ([LIS 127.2]), la devolución
  cuando no hay liquidación provisional ([LIS 127.3]), los intereses de demora ([LIS 127.4]) y el
  procedimiento de la Ley General Tributaria ([LIS 127.5]);
* las retenciones e ingresos a cuenta: los sujetos obligados ([LIS 128.1]), las declaraciones
  ([LIS 128.2]), la certificación ([LIS 128.3]), los seis supuestos en que no se practica retención
  ([LIS 128.4]), la retención sobre la cantidad íntegra cuando media resolución ([LIS 128.5]) y los
  porcentajes del 19, 9,5 (Ceuta y Melilla), 24 y 20 por ciento ([LIS 128.6]);
* las obligaciones sobre activos financieros: quién retiene en las instituciones de inversión
  colectiva y el límite del 20 por ciento del pago a cuenta del transmitente ([LIS 129.1]), el
  retenedor de los rendimientos implícitos ([LIS 129.2]), la acreditación previa y el depósito
  judicial ([LIS 129.3]), la información de las operaciones ([LIS 129.4]), la de los certificados de
  metales y objetos preciosos, timbres y piezas numismáticas ([LIS 129.5]) y la extensión de los
  apartados 2 y 3 a los activos de rendimiento explícito ([LIS 129.6]);
* la conversión de activos por impuesto diferido en crédito exigible: los activos convertibles y el
  límite de la cuota líquida positiva con el exceso imputable a otros períodos ([LIS 130.1]), las dos
  circunstancias —pérdidas contables y liquidación o insolvencia judicial, con el prorrateo por
  pérdidas sobre capital y reservas— ([LIS 130.2]), el momento de la conversión ([LIS 130.3]), el
  abono o la compensación ([LIS 130.4]), el canje por Deuda Pública a los 18 años ([LIS 130.5]) y la
  información de la declaración ([LIS 130.6]);
* la prestación patrimonial por conversión de activos por impuesto diferido del 1,5 por ciento de la
  disposición adicional decimotercera ([LIS DA13.2], [LIS DA13.3]);
* las facultades de la Administración para determinar la base imponible y comprobar la conversión
  ([LIS 131]) y el orden jurisdiccional contencioso-administrativo, previa la vía
  económico-administrativa, como única competente ([LIS 132]).

Simplificaciones:
* Los porcentajes de retención del art. 128.6 se modelan como constantes legales: 1.900 puntos básicos
  el general, 2.400 el de la cesión del derecho a la imagen y 2.000 el de los premios de loterías, y el
  de Ceuta y Melilla se deriva del general dividiéndolo por dos —950—, como pide el texto. El último
  párrafo del apartado permite modificarlos reglamentariamente: por eso las definiciones de retención
  admiten un porcentaje reglamentario opcional y los teoremas sobre el tipo legal lo excluyen con su
  hipótesis.
  Caso: una renta de 10.000 euros sujeta al tipo general deja 1.900 euros retenidos; si un reglamento
  fija el 20 por ciento, la retención sería 2.000 euros.
  Fuente: art. 128.6 LIS, último párrafo: «Reglamentariamente podrán modificarse los porcentajes de
  retención e ingreso a cuenta previstos en este apartado».
* La fecha del período impositivo se reduce a su último día. El plazo se calcula con aritmética de
  calendario gregoriano de días y meses de fecha a fecha (meses con el día ajustado al último del mes
  de destino, años bisiestos incluidos).
  Caso: un período impositivo que concluye el 31 de diciembre de 2026 tiene el plazo del 1 al 25 de
  julio de 2027; si concluyera el 29 de febrero de 2024, los seis meses vencerían el 29 de agosto y el
  plazo sería del 30 de agosto al 23 de septiembre de 2024.
  Fuente: art. 124.1, párrafo segundo, LIS: «en el plazo de los 25 días naturales siguientes a los 6
  meses posteriores a la conclusión del período impositivo».
* El plazo del art. 124.1 se computa de día en día y no se traslada al día hábil siguiente cuando el
  vigésimo quinto día natural cae en sábado, domingo o festivo.
  Simplificación: el art. 124.1 LIS fija el plazo en días naturales y no dice nada del traslado; la
  regla de que el plazo que vence en día inhábil se entiende prorrogado hasta el día hábil siguiente
  pertenece a la normativa administrativa general de plazos y no a esta ley, de modo que aquí no se
  aplica y el vencimiento se queda en el día natural del calendario.
  Caso: un período impositivo que concluye el 30 de junio de 2026 tiene los seis meses el 30 de
  diciembre de 2026 y el plazo del 31 de diciembre de 2026 al 24 de enero de 2027, que es domingo; el
  modelo tiene por presentada en plazo la declaración de ese domingo y no la retrasa al lunes 25.
  Fuente: [LIS 124.1], párrafo segundo: «La declaración se presentará en el plazo de los 25 días
  naturales siguientes a los 6 meses posteriores a la conclusión del período impositivo».
* Los importes se llevan en céntimos y los porcentajes en puntos básicos, como en `IS/Tipos`. Los
  textos remitidos a la ley de desarrollo (Código de Comercio, Ley 58/2003, Ley 16/1985, Reglamento
  General de Recaudación) se modelan como parámetros o como reserva reglamentaria, no como reglas
  propias.
  Caso: la base de retención del art. 128.1 se «determina reglamentariamente» y aquí llega como dato;
  el modelo comprueba el porcentaje y el sujeto obligado, no la base.
  Fuente: art. 128.1 LIS y art. 120.1 LIS, que se remiten a la norma reglamentaria y al Código de
  Comercio.
* El módulo solo importa `IS/Tipos`, como los demás del título, de modo que reitera el vocabulario
  mínimo del art. 9 (clases de exención) con la marca `-- ENLACE: LIS art. 9` y sin cuantificar la
  parte exenta.
  Caso: una entidad parcialmente exenta del art. 9.3 que ingresa 60.000 euros queda fuera del índice
  de entidades y, en cambio, la del art. 9.1 no se inscribe aunque tribute por rentas no exentas.
  Fuente: art. 118.1 LIS, que excluye del índice a «las entidades a que se refiere el apartado 1 del
  artículo 9».

Interpretaciones:
* El art. 128.1 tiene dos redacciones en el texto consolidado: la que obliga a la aseguradora
  domiciliada en otro Estado miembro del Espacio Económico Europeo y la que obliga a su representante
  designado. Se adopta la «redacción vigente» que reproduce el propio BOE —el representante— y la
  otra queda en `Criterios.laAseguradoraDelEEEesLaObligada`.
  Caso: una aseguradora irlandesa que opera en España en libre prestación de servicios paga una renta
  sujeta: con la lectura adoptada retiene su representante designado; con la anterior, la propia
  aseguradora.
  Fuente: art. 128.1 LIS, párrafo tercero, y la nota del BOE a la disposición final 13 de la Ley
  20/2015, de 14 de julio, con entrada en vigor el 1 de enero de 2016 según su disposición final 21.1.
* El art. 130.2.a) no dice qué ocurre si las pérdidas contables superan la suma de capital y reservas:
  el porcentaje pasaría del 100 por ciento. Se adopta el tope del 100 por ciento y la otra lectura
  queda en `Criterios.porcentajeDePerdidasSeLimitaAl100`.
  Caso: una entidad con 100 de activos por impuesto diferido, 300 de pérdidas y 200 de capital y
  reservas: con el tope se convierten 100 (todo); sin él, 150, más que los propios activos.
  Fuente: art. 130.2.a) LIS: «el porcentaje que representen las pérdidas contables del ejercicio
  respecto de la suma de capital y reservas».

No formalizado:
- [LIS 118.2] no formalizado en parte: se formaliza la reserva reglamentaria de los tres trámites; el
  contenido de los procedimientos de alta, inscripción y baja no está en la ley, que se remite al
  reglamento.
- [LIS 120.1] no formalizado en parte: se formaliza el deber de llevar contabilidad y de separar
  rentas exentas y no exentas; las normas contables son las del Código de Comercio y las que rigen a
  determinadas entidades, que la ley no reproduce.
- [LIS 120.2] no formalizado en parte: se formaliza el alcance del examen y la regularización de
  partidas de períodos prescritos; el procedimiento de comprobación es el de la Ley 58/2003.
- [LIS 122.2] no formalizado en parte: se formaliza la multa del 5 por ciento; la reducción se remite
  al art. 188.3 de la Ley 58/2003 y aquí llega como parámetro.
- [LIS 125.2] no formalizado en parte: se formaliza la exigencia de inscripción en el Inventario
  general de bienes muebles o en el Registro general de bienes de interés cultural; el procedimiento
  de la entrega es el del art. 73 de la Ley 16/1985.
- [LIS 126] no formalizado en parte: se formaliza qué órgano puede girar la liquidación provisional y
  que no cierra la comprobación; las reglas de la liquidación son las de los arts. 133 y 139 de la
  Ley 58/2003.
- [LIS 127.5] no formalizado en parte: se formaliza la remisión a los arts. 124 a 127 de la Ley
  58/2003; su contenido no se reproduce.
- [LIS 128.2] no formalizado en parte: se formalizan la declaración de las cantidades retenidas, la
  declaración negativa y el resumen anual; los modelos de declaración los aprueba el Ministro de Hacienda
  y Administraciones Públicas y no se reproducen aquí.
- [LIS 129.4] no formalizado en parte: se formaliza qué sujetos están obligados a comunicar y con qué
  contenido mínimo; los plazos y el modelo los fija el Ministro de Hacienda y Administraciones
  Públicas.
- [LIS 130.4] no formalizado en parte: se formaliza la opción entre abono y compensación y qué deudas
  son compensables; el procedimiento y el plazo son reglamentarios.
- [LIS 130.5] no formalizado en parte: se formaliza el plazo de 18 años y el canje; el procedimiento
  y el plazo del canje son reglamentarios.
- [LIS 132] no formalizado en parte: se formaliza el orden competente y el presupuesto de la vía
  económico-administrativa; las reglas del proceso son las de la Ley 29/1998.
- [LIS DA13.4] no formalizado en parte: se formaliza que la prestación se ingresa con la autoliquidación
  del Impuesto; el lugar y la forma concretos del ingreso los determina una Orden del Ministro de
  Hacienda y Administraciones Públicas, que aquí llega como dato y no se reproduce.
- [LIS DA13.5] no formalizado en parte: se formalizan la prestación y su importe, pero no la competencia
  para su exacción —que la disposición atribuye a la Agencia Estatal de Administración Tributaria— ni
  su gestión, comprobación y recaudación, que se rigen por la Ley 58/2003, de 17 de diciembre, General
  Tributaria, y su normativa de desarrollo.
- [LIS DA13.6] no formalizado en parte: se formalizan la prestación y su importe, pero no los recursos y
  reclamaciones contra los actos de la Agencia Estatal de Administración Tributaria, que son los del
  capítulo III, las subsecciones 1.ª y 2.ª de la sección 2.ª y la sección 3.ª del capítulo IV del
  título V de la Ley 58/2003, de 17 de diciembre, General Tributaria.
- [LIS DA13.7] no formalizado en parte: se formaliza el importe de la prestación, pero no la afectación
  de su rendimiento, que se incluye en los ingresos públicos del Estado: es una regla de imputación
  presupuestaria sin mandato comprobable en el modelo.
- [LIS DA13.8] no formalizado en parte: se formalizan la prestación y su importe, pero no las consultas
  que los obligados a su pago pueden dirigir a la Administración tributaria, que se rigen por los
  arts. 88 y 89 de la Ley 58/2003, de 17 de diciembre, General Tributaria, y aquí no se reproducen.

Nota: el texto consolidado de la Ley termina en el art. 132: el Título IX («Orden jurisdiccional»)
tiene un solo artículo. `scripts/norma.py apartados` no devuelve ningún precepto entre el 133 y el
136, de modo que el rango 118-136 de este encargo se agota en el 132 y no hay apartados sin citar.
-/

open LeyEspanola.IS

namespace LeyEspanola.IS.GestionYRetenciones

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 121.5: la renta presunta «se imputará al período impositivo más antiguo de entre los no
  prescritos, excepto que el contribuyente pruebe que corresponde a otro u otros». ¿Cabe probar que
  corresponde a un período ya prescrito? `true` = sí, y entonces no hay renta que regularizar en
  período no prescrito (lectura literal, adoptada); `false` = la prueba solo elige entre los períodos
  no prescritos y, si señala uno prescrito, la renta vuelve al más antiguo no prescrito.
  Caso: descubiertos en 2026 unos bienes no contabilizados, el contribuyente prueba que los adquirió
  en 2014, período prescrito: con `true` no se regulariza nada; con `false` se imputan al período no
  prescrito más antiguo, 2022.
  Fuente: art. 121.5 LIS (BOE-A-2014-12328): «se imputará al período impositivo más antiguo de entre
  los no prescritos, excepto que el contribuyente pruebe que corresponde a otro u otros». -/
  pruebaQueSenialaUnPeriodoPrescritoDesplazaLaImputacion : Bool := true
  /-- Art. 130.2.a): el importe de los activos por impuesto diferido objeto de conversión es el
  resultado de aplicar al total «el porcentaje que representen las pérdidas contables del ejercicio
  respecto de la suma de capital y reservas». Si las pérdidas superan el capital y las reservas, el
  porcentaje pasa del 100 por ciento. `true` = se corta en el 100 por ciento (adoptado); `false` = se
  aplica el porcentaje resultante sin tope.
  Caso: 100 de activos, 300 de pérdidas y 200 de capital y reservas: con `true` se convierten 100;
  con `false`, 150.
  Fuente: art. 130.2.a) LIS (BOE-A-2014-12328), que no prevé tope ni excluye que el porcentaje exceda
  del 100 por ciento. -/
  porcentajeDePerdidasSeLimitaAl100 : Bool := true
  /-- Art. 128.1, párrafo tercero: el texto consolidado recoge dos redacciones. `true` = la obligada a
  retener es la aseguradora domiciliada en otro Estado miembro del Espacio Económico Europeo que
  opera en España en libre prestación de servicios; `false` = lo es su representante designado
  (redacción vigente según el BOE, adoptada).
  Caso: una aseguradora portuguesa que opera en España en libre prestación de servicios satisface una
  renta sujeta: con `false` retiene el representante designado; con `true`, la aseguradora.
  Fuente: art. 128.1 LIS y la nota del BOE a la disposición final 13 de la Ley 20/2015, de 14 de
  julio, que reproduce la «Redacción vigente» con el representante designado y fija su entrada en
  vigor el 1 de enero de 2016 (disposición final 21.1 de la misma ley). -/
  laAseguradoraDelEEEesLaObligada : Bool := false
  deriving Repr, DecidableEq

/-! ## Calendario gregoriano y plazos

El texto fija plazos en días naturales y en meses y años de fecha a fecha; para comprobarlos hace
falta aritmética de calendario propia, que no está en `IS/Tipos`. -/

/-- Año bisiesto del calendario gregoriano: múltiplo de 4, salvo los múltiplos de 100 que no lo son
de 400. -/
def bisiesto (a : Nat) : Bool :=
  a % 4 == 0 && (a % 100 != 0 || a % 400 == 0)

/-- Días del mes indicado; 0 si el mes no está entre 1 y 12. -/
def diasDelMes (a m : Nat) : Nat :=
  match m with
  | 1 => 31
  | 2 => if bisiesto a then 29 else 28
  | 3 => 31
  | 4 => 30
  | 5 => 31
  | 6 => 30
  | 7 => 31
  | 8 => 31
  | 9 => 30
  | 10 => 31
  | 11 => 30
  | 12 => 31
  | _ => 0

example : diasDelMes 2026 2 = 28 := by decide
example : diasDelMes 2024 2 = 29 := by decide
example : diasDelMes 2000 2 = 29 := by decide
example : diasDelMes 1900 2 = 28 := by decide
example : diasDelMes 2026 6 = 30 := by decide
example : diasDelMes 2026 7 = 31 := by decide

/-- Día siguiente del calendario. -/
def diaSiguiente (f : Fecha) : Fecha :=
  if f.dia < diasDelMes f.anio f.mes then { f with dia := f.dia + 1 }
  else if f.mes < 12 then { f with mes := f.mes + 1, dia := 1 }
  else { anio := f.anio + 1, mes := 1, dia := 1 }

/-- Suma `n` días naturales a una fecha. -/
def sumarDias (f : Fecha) : Nat → Fecha
  | 0 => f
  | n + 1 => sumarDias (diaSiguiente f) n

/-- Suma `n` meses de fecha a fecha, con el día ajustado al último del mes de destino. -/
def sumarMeses (f : Fecha) (n : Nat) : Fecha :=
  let total := f.anio * 12 + (f.mes - 1) + n
  let anio := total / 12
  let mes := total % 12 + 1
  { anio := anio, mes := mes, dia := min f.dia (diasDelMes anio mes) }

/-- Suma `n` años de fecha a fecha, con el día ajustado al último del mes de destino (29 de febrero en
un año no bisiesto pasa al 28). -/
def sumarAnios (f : Fecha) (n : Nat) : Fecha :=
  let anio := f.anio + n
  { anio := anio, mes := f.mes, dia := min f.dia (diasDelMes anio f.mes) }

example : sumarDias ⟨2027, 6, 30⟩ 1 = ⟨2027, 7, 1⟩ := by decide
example : sumarDias ⟨2027, 6, 30⟩ 25 = ⟨2027, 7, 25⟩ := by decide
example : sumarDias ⟨2026, 12, 31⟩ 1 = ⟨2027, 1, 1⟩ := by decide
example : sumarDias ⟨2024, 2, 28⟩ 1 = ⟨2024, 2, 29⟩ := by decide
example : sumarDias ⟨2026, 2, 28⟩ 1 = ⟨2026, 3, 1⟩ := by decide
example : sumarMeses ⟨2026, 12, 31⟩ 6 = ⟨2027, 6, 30⟩ := by decide
example : sumarMeses ⟨2027, 7, 25⟩ 6 = ⟨2028, 1, 25⟩ := by decide
example : sumarMeses ⟨2026, 8, 31⟩ 1 = ⟨2026, 9, 30⟩ := by decide
example : sumarAnios ⟨2024, 2, 29⟩ 18 = ⟨2042, 2, 28⟩ := by decide
example : sumarAnios ⟨2025, 3, 15⟩ 18 = ⟨2043, 3, 15⟩ := by decide

theorem diaSiguiente_delUltimoDiaDelMes (f : Fecha) (h1 : f.dia = diasDelMes f.anio f.mes)
    (h2 : f.mes < 12) : diaSiguiente f = { f with mes := f.mes + 1, dia := 1 } := by
  unfold diaSiguiente
  rw [ite_eq_right (by rw [h1]; exact Nat.lt_irrefl _), ite_eq_left h2]

theorem diaSiguiente_noEsElUltimoDiaDelMes (f : Fecha) (h : f.dia < diasDelMes f.anio f.mes) :
    diaSiguiente f = { f with dia := f.dia + 1 } := by
  unfold diaSiguiente
  rw [ite_eq_left h]

theorem sumarDias_cero (f : Fecha) : sumarDias f 0 = f := rfl

/-! ## Capítulo I. El índice de entidades (arts. 118 y 119) -/

/-- [LIS 118.1] Delegación de la Agencia Estatal de Administración Tributaria, identificada por un
número; su ámbito territorial se da por supuesto. -/
abbrev Delegacion := Nat

/-- [LIS 118.1] Clase de sujeción de la entidad a efectos de las exenciones del art. 9.

`-- ENLACE: LIS art. 9 (HechoImponibleYContribuyentes)`. Este módulo solo importa `IS/Tipos`, de modo
que reitera aquí el mínimo del art. 9 que necesitan los arts. 118.1, 124.2 y 124.3: qué apartado
ampara a la entidad, sin cuantificar la parte exenta. -/
inductive ClaseDeExencion where
  /-- [LIS 9.1] Totalmente exenta. -/
  | totalmenteExenta
  /-- [LIS 9.2] Parcialmente exenta en los términos del título II de la Ley 49/2002. -/
  | parcialLey49_2002
  /-- [LIS 9.3] Parcialmente exenta en los términos del capítulo XIV del título VII. -/
  | parcialCapituloXIV
  /-- [LIS 9.4] Parcialmente exenta en los términos de la Ley Orgánica 8/2007. -/
  | parcialLeyOrganica8_2007
  /-- Sin exención del art. 9. -/
  | sinExencion
  deriving Repr, DecidableEq

/-- [LIS 118.1] Entidad a efectos del índice: dónde tiene su domicilio fiscal y qué exención le
alcanza. -/
structure Entidad where
  /-- Delegación en cuyo ámbito territorial está el domicilio fiscal. -/
  domicilioFiscal : Delegacion
  /-- Clase de exención del art. 9. -/
  clase : ClaseDeExencion
  deriving Repr, DecidableEq

/-- [LIS 118.1] Se inscribe en el índice de la Delegación toda entidad con domicilio fiscal en su
ámbito, excepto las del apartado 1 del art. 9. -/
def seInscribeEnElIndice (e : Entidad) : Bool :=
  match e.clase with
  | .totalmenteExenta => false
  | _ => true

/-- [LIS 118.1] Índice de entidades de una Delegación: las domiciliadas en ella y no exceptuadas. -/
def indiceDeEntidades (d : Delegacion) (es : List Entidad) : List Entidad :=
  es.filter (fun e => e.domicilioFiscal == d && seInscribeEnElIndice e)

/-- [LIS 118.1] La excepción del art. 9.1 se debe al apartado, no a la Delegación: alcanza a toda
entidad totalmente exenta. -/
theorem laEntidadDelArt9_1_noSeInscribe (e : Entidad) (h : e.clase = .totalmenteExenta) :
    seInscribeEnElIndice e = false := by
  simp [seInscribeEnElIndice, h]

/-- [LIS 118.1] Una entidad totalmente exenta no figura en el índice de ninguna Delegación, ni
siquiera en la de su domicilio fiscal. -/
theorem laEntidadDelArt9_1_noFiguraEnElIndice (d : Delegacion) (e : Entidad) (es : List Entidad)
    (h : e.clase = .totalmenteExenta) : e ∉ indiceDeEntidades d (e :: es) := by
  intro hmem
  simp only [indiceDeEntidades, List.mem_filter] at hmem
  rw [laEntidadDelArt9_1_noSeInscribe e h] at hmem
  exact Bool.false_ne_true (by simpa using hmem.2)

/-- [LIS 118.1] La entidad domiciliada fuera del ámbito territorial de la Delegación no figura en su
índice, aunque esté sujeta y no exenta. -/
theorem laEntidadDeOtraDelegacion_noFigura (d : Delegacion) (e : Entidad) (es : List Entidad)
    (h : e.domicilioFiscal ≠ d) : e ∉ indiceDeEntidades d (e :: es) := by
  intro hmem
  simp only [indiceDeEntidades, List.mem_filter] at hmem
  have hbeq : (e.domicilioFiscal == d) = false := by
    simp [h]
  rw [hbeq] at hmem
  exact Bool.false_ne_true (by simpa using hmem.2)

/-- [LIS 118.1] La entidad sujeta no exenta domiciliada en la Delegación sí figura en su índice. -/
theorem laEntidadSujetaDomiciliadaAqui_figura (d : Delegacion) (e : Entidad) (hdom : e.domicilioFiscal = d)
    (hclase : e.clase = .sinExencion) : e ∈ indiceDeEntidades d [e] := by
  simp [indiceDeEntidades, hdom, hclase, seInscribeEnElIndice]

/-- [LIS 118.1] La Delegación de las Palmas (35) lleva índice; una entidad sin exención domiciliada en
Madrid (28) no está en él. -/
example : (⟨28, .sinExencion⟩ : Entidad) ∉ indiceDeEntidades 35 [⟨28, .sinExencion⟩] := by decide

/-- [LIS 118.1] Una entidad sin exención domiciliada en la Delegación de Madrid figura en el índice de
esa Delegación. -/
example : (⟨28, .sinExencion⟩ : Entidad) ∈ indiceDeEntidades 28 [⟨28, .sinExencion⟩] := by decide

/-- [LIS 118.1] Una entidad totalmente exenta domiciliada en Madrid no figura en el índice de Madrid. -/
example : (⟨28, .totalmenteExenta⟩ : Entidad) ∉ indiceDeEntidades 28 [⟨28, .totalmenteExenta⟩] := by
  decide

/-- [LIS 118.2] Trámites del índice de entidades. -/
inductive TramiteDelIndice where
  /-- Alta. -/
  | alta
  /-- Inscripción. -/
  | inscripcion
  /-- Baja. -/
  | baja
  deriving Repr, DecidableEq

/-- [LIS 118.2] Los tres trámites del índice, en el orden del apartado. -/
def tramitesDelIndice : List TramiteDelIndice := [.alta, .inscripcion, .baja]

/-- [LIS 118.2] El procedimiento de los tres trámites se establece reglamentariamente: la ley no fija
ninguno de ellos, de modo que la reserva alcanza a todos. -/
def seFijaPorReglamento : TramiteDelIndice → Bool := fun _ => true

/-- [LIS 118.2] La reserva reglamentaria cubre los tres trámites y no deja ninguno a la ley. -/
theorem losTresTramitesSonReglamentarios (t : TramiteDelIndice) :
    t ∈ tramitesDelIndice ∧ seFijaPorReglamento t = true := by
  cases t <;> exact ⟨by decide, rfl⟩

/-- [LIS 119.1] Causas del acuerdo de baja provisional del apartado 1. -/
inductive CausaDeBajaProvisional where
  /-- [LIS 119.1.a)] Declaración de fallido por insolvencia total respecto de débitos tributarios
  para con la Hacienda Pública del Estado, conforme al Reglamento General de Recaudación. -/
  | fallidoPorInsolvenciaTotal
  /-- [LIS 119.1.b)] No haber presentado la declaración por este Impuesto en 3 períodos impositivos
  consecutivos. -/
  | tresPeriodosImpositivosConsecutivosSinDeclarar
  deriving Repr, DecidableEq

/-- [LIS 119.1] Cómputo de la racha: períodos consecutivos sin declarar, con la racha mayor vista
hasta el momento en el acumulador. -/
def rachaSinDeclararAux (enRacha maxima : Nat) : List Bool → Nat
  | [] => max enRacha maxima
  | b :: bs =>
    if b then rachaSinDeclararAux 0 (max enRacha maxima) bs
    else rachaSinDeclararAux (enRacha + 1) maxima bs

/-- [LIS 119.1.b)] Racha más larga de períodos impositivos consecutivos sin presentar la declaración.
`true` = presentó, `false` = no presentó. -/
def rachaSinDeclarar (presentaciones : List Bool) : Nat := rachaSinDeclararAux 0 0 presentaciones

/-- [LIS 119.1.b)] Concurre la causa de la letra b) cuando hay 3 períodos consecutivos sin declarar;
el precepto exige la consecutividad, no la suma de ausencias. -/
def concurreLaCausaDeLaLetraB (presentaciones : List Bool) : Bool :=
  decide (3 ≤ rachaSinDeclarar presentaciones)

/-- [LIS 119.1] Causas que concurren con los datos del caso. -/
def causasQueConcurren (fallidoPorInsolvenciaTotal : Bool) (presentaciones : List Bool) :
    List CausaDeBajaProvisional :=
  (if fallidoPorInsolvenciaTotal then [.fallidoPorInsolvenciaTotal] else []) ++
    (if concurreLaCausaDeLaLetraB presentaciones then
      [.tresPeriodosImpositivosConsecutivosSinDeclarar] else [])

/-- [LIS 119.1] El acuerdo de baja provisional exige la audiencia previa de los interesados y alguna de
las causas del apartado 1; sin causa no hay acuerdo, y sin audiencia tampoco. -/
def procedeLaBajaProvisional (audienciaPrevia : Bool) (causas : List CausaDeBajaProvisional) : Bool :=
  audienciaPrevia && !causas.isEmpty

/-- [LIS 119.1] Acuerdo de baja provisional de la Agencia Estatal de Administración Tributaria. -/
def acuerdoDeBajaProvisional (audienciaPrevia : Bool) (fallidoPorInsolvenciaTotal : Bool)
    (presentaciones : List Bool) : Bool :=
  procedeLaBajaProvisional audienciaPrevia (causasQueConcurren fallidoPorInsolvenciaTotal presentaciones)

example : acuerdoDeBajaProvisional true true [] = true := by decide
example : acuerdoDeBajaProvisional true false [false, false, false] = true := by decide
example : acuerdoDeBajaProvisional false true [] = false := by decide
example : acuerdoDeBajaProvisional true false [false, false, true, false, false] = false := by decide
example : acuerdoDeBajaProvisional true false [] = false := by decide

/-- [LIS 119.1] Sin audiencia previa de los interesados no hay acuerdo de baja provisional, por muchas
causas que concurran. -/
theorem sinAudienciaNoHayAcuerdo (fallidoPorInsolvenciaTotal : Bool) (presentaciones : List Bool) :
    acuerdoDeBajaProvisional false fallidoPorInsolvenciaTotal presentaciones = false := by
  simp [acuerdoDeBajaProvisional, procedeLaBajaProvisional]

/-- [LIS 119.1.a)] La declaración de fallido por insolvencia total basta, con audiencia previa, para el
acuerdo de baja provisional, aunque se hayan presentado todas las declaraciones. -/
theorem elFallidoBastaConAudiencia (presentaciones : List Bool) :
    acuerdoDeBajaProvisional true true presentaciones = true := by
  simp [acuerdoDeBajaProvisional, procedeLaBajaProvisional, causasQueConcurren]

/-- [LIS 119.1.b)] Tres períodos consecutivos sin declarar bastan, con audiencia previa, para el
acuerdo. -/
theorem tresPeriodosConsecutivosBastan :
    acuerdoDeBajaProvisional true false [false, false, false] = true := by decide

/-- [LIS 119.1.b)] Tres ausencias que no son consecutivas no bastan: el precepto exige períodos
impositivos consecutivos. -/
theorem tresAusenciasNoConsecutivasNoBastan :
    acuerdoDeBajaProvisional true false [false, false, true, false] = false := by decide

/-- [LIS 119.1.b)] La racha se interrumpe con una declaración presentada: cuatro ausencias separadas de
dos en dos no llegan a tres consecutivas. -/
theorem laRachaSeInterrumpeAlDeclarar :
    rachaSinDeclarar [false, false, true, false, false] = 2 := by decide

/-- [LIS 119.1.b)] Cuatro períodos consecutivos sin declarar también son causa: el precepto pide 3 y la
definición no exige que sean exactamente 3. -/
theorem cuatroPeriodosConsecutivosBastan :
    acuerdoDeBajaProvisional true false [false, false, false, false] = true := by decide

/-- [LIS 119.2] Nota marginal en la hoja registral de la entidad. Mientras consta, el registro público
no puede practicar ninguna inscripción que a aquélla concierna sin certificación de alta en el índice
de entidades. -/
def seAdmiteInscripcionRegistral (constaLaNotaMarginal hayCertificacionDeAlta : Bool) : Bool :=
  !constaLaNotaMarginal || hayCertificacionDeAlta

example : seAdmiteInscripcionRegistral true false = false := by decide
example : seAdmiteInscripcionRegistral true true = true := by decide
example : seAdmiteInscripcionRegistral false false = true := by decide

/-- [LIS 119.2] Con la nota marginal extendida, la inscripción registral exige certificación de alta en
el índice de entidades. -/
theorem conNotaMarginalNoHayInscripcionSinCertificado :
    seAdmiteInscripcionRegistral true false = false := by decide

/-- [LIS 119.2] Sin nota marginal —esto es, sin acuerdo de baja provisional notificado—, el registro no
puede exigir la certificación de alta por esta vía. -/
theorem sinNotaMarginalNoSeExigeElCertificado (hayCertificacionDeAlta : Bool) :
    seAdmiteInscripcionRegistral false hayCertificacionDeAlta = true := by
  simp [seAdmiteInscripcionRegistral]

/-- [LIS 119.3] El acuerdo de baja provisional no exime de ninguna de las obligaciones tributarias que
pudieran incumbir a la entidad: por ninguna de las dos causas. -/
def laBajaProvisionalEximeDeObligaciones : CausaDeBajaProvisional → Bool := fun _ => false

/-- [LIS 119.3] Ninguna causa de baja provisional extingue las obligaciones tributarias de la entidad. -/
theorem laBajaProvisionalNoExtingueObligaciones (c : CausaDeBajaProvisional) :
    laBajaProvisionalEximeDeObligaciones c = false := by
  cases c <;> rfl

/-! ## Capítulo II. Obligaciones contables, bienes y derechos no contabilizados, revalorizaciones
voluntarias y estimación indirecta (arts. 120 a 123) -/

/-- [LIS 120.1] Datos de la contabilidad del contribuyente. -/
structure Contabilidad where
  /-- Se lleva de acuerdo con el Código de Comercio o con las normas por las que se rige la entidad. -/
  conformeAlCodigoDeComercio : Bool
  /-- Permite identificar los ingresos y gastos de las rentas exentas y de las no exentas. -/
  identificaRentasExentasYNoExentas : Bool
  deriving Repr, DecidableEq

/-- Contabilidad conforme al Código de Comercio que no separa las rentas exentas de las no exentas. -/
def contabilidadConformeSinSeparar : Contabilidad :=
  { conformeAlCodigoDeComercio := true, identificaRentasExentasYNoExentas := false }

/-- Contabilidad que separa las rentas exentas y no exentas pero no es conforme al Código de Comercio. -/
def contabilidadDisconformeConSeparacion : Contabilidad :=
  { conformeAlCodigoDeComercio := false, identificaRentasExentasYNoExentas := true }

/-- [LIS 120.1] Las entidades del capítulo XIV del título VII —las parcialmente exentas del art. 9.3—
llevan su contabilidad de modo que permita identificar los ingresos y gastos de las rentas exentas y
no exentas. -/
def esDelCapituloXIV (clase : ClaseDeExencion) : Bool :=
  match clase with
  | .parcialCapituloXIV => true
  | _ => false

/-- [LIS 120.1] Deber de contabilidad: para todas las entidades, conforme al Código de Comercio; además,
las del capítulo XIV separan las rentas exentas de las no exentas. -/
def cumpleElDeberDeContabilidad (clase : ClaseDeExencion) (c : Contabilidad) : Bool :=
  c.conformeAlCodigoDeComercio &&
    (if esDelCapituloXIV clase then c.identificaRentasExentasYNoExentas else true)

example : cumpleElDeberDeContabilidad .sinExencion contabilidadConformeSinSeparar = true := by decide
example : cumpleElDeberDeContabilidad .parcialCapituloXIV contabilidadConformeSinSeparar = false := by
  decide
example : cumpleElDeberDeContabilidad .parcialCapituloXIV contabilidadDisconformeConSeparacion = false := by
  decide

/-- [LIS 120.1] La entidad del capítulo XIV que no separa las rentas exentas de las no exentas incumple
el deber de contabilidad aunque la lleve conforme al Código de Comercio. -/
theorem laEntidadDelCapituloXIVDebeSepararLasRentas {clase : ClaseDeExencion}
    (hclase : clase = .parcialCapituloXIV) {c : Contabilidad} (hconforme : c.conformeAlCodigoDeComercio = true)
    (hsep : c.identificaRentasExentasYNoExentas = false) :
    cumpleElDeberDeContabilidad clase c = false := by
  simp [cumpleElDeberDeContabilidad, esDelCapituloXIV, hclase, hconforme, hsep]

/-- [LIS 120.1] Fuera del capítulo XIV la separación no es exigencia de este apartado: la entidad no
exenta que no separa no incumple por ello. -/
theorem fueraDelCapituloXIVNoSeExigeSeparar {clase : ClaseDeExencion}
    (hclase : clase = .sinExencion) (c : Contabilidad) :
    cumpleElDeberDeContabilidad clase c = c.conformeAlCodigoDeComercio := by
  simp [cumpleElDeberDeContabilidad, esDelCapituloXIV, hclase]

/-- [LIS 120.2] Elementos que la Administración tributaria puede examinar en la comprobación e
investigación. -/
inductive SoporteDeLaComprobacion where
  /-- La contabilidad. -/
  | contabilidad
  /-- Los libros. -/
  | libros
  /-- La correspondencia. -/
  | correspondencia
  /-- La documentación y los justificantes concernientes a los negocios. -/
  | documentacionYJustificantes
  /-- Los programas de contabilidad. -/
  | programasDeContabilidad
  /-- Los archivos y soportes magnéticos. -/
  | archivosYSoportesMagneticos
  deriving Repr, DecidableEq

/-- [LIS 120.2] Los seis elementos del primer párrafo, en su orden. -/
def soportesExaminables : List SoporteDeLaComprobacion :=
  [.contabilidad, .libros, .correspondencia, .documentacionYJustificantes, .programasDeContabilidad,
   .archivosYSoportesMagneticos]

/-- [LIS 120.2] El examen alcanza a todos los elementos enumerados, sin excepción: también a los
programas de contabilidad y a los archivos y soportes magnéticos. -/
def alcanzaElExamen : SoporteDeLaComprobacion → Bool := fun _ => true

/-- [LIS 120.2] Todos los elementos enumerados quedan dentro del examen. -/
theorem elExamenAlcanzaTodosLosSoportes (s : SoporteDeLaComprobacion) :
    s ∈ soportesExaminables ∧ alcanzaElExamen s = true := by
  cases s <;> exact ⟨by decide, rfl⟩

/-- [LIS 120.2, párrafo segundo] Facultades que el precepto atribuye a la Administración durante el
examen: analizar directamente la documentación, tomar nota de los apuntes contables que estime precisos y
obtener copia de los datos o documentos. -/
structure FacultadesDelExamen where
  /-- Analiza directamente la documentación y los demás elementos. -/
  analizaDirectamenteLaDocumentacion : Bool
  /-- Toma nota, por medio de sus agentes, de los apuntes contables que estime precisos. -/
  tomaNotaDeLosApuntesContables : Bool
  /-- Obtiene copia, incluso en soportes magnéticos, de los datos o documentos. -/
  obtieneCopiaInclusoEnSoportesMagneticos : Bool
  /-- La copia se obtiene a cargo de la Administración, no del contribuyente. -/
  laCopiaEsACargoDeLaAdministracion : Bool
  deriving Repr, DecidableEq

/-- Facultades del examen tal como las reconoce el precepto. -/
def facultadesDelExamen : FacultadesDelExamen :=
  { analizaDirectamenteLaDocumentacion := true, tomaNotaDeLosApuntesContables := true,
    obtieneCopiaInclusoEnSoportesMagneticos := true, laCopiaEsACargoDeLaAdministracion := true }

example : facultadesDelExamen.obtieneCopiaInclusoEnSoportesMagneticos = true := by decide
example : facultadesDelExamen.laCopiaEsACargoDeLaAdministracion = true := by decide
example : { facultadesDelExamen with laCopiaEsACargoDeLaAdministracion := false } ≠ facultadesDelExamen := by
  decide

/-- [LIS 120.2] La copia que obtiene la Administración es «a su cargo»: no se repercute al contribuyente. -/
theorem laCopiaEsACargoDeLaAdministracion : facultadesDelExamen.laCopiaEsACargoDeLaAdministracion = true := by
  decide

/-- [LIS 120.2, párrafo segundo] Tomar nota de los apuntes contables no es un requerimiento al
contribuyente: lo hacen los propios agentes. -/
theorem losAgentesTomanNotaDeLosApuntes : facultadesDelExamen.tomaNotaDeLosApuntesContables = true := by
  decide

/-- [LIS 120.2] Partida integrada en la base imponible del período objeto de comprobación. -/
structure PartidaComprobada where
  /-- Se integra en la base imponible del período impositivo objeto de comprobación. -/
  seIntegraEnLaBaseImponibleDelPeriodoComprobado : Bool
  /-- Deriva de una operación realizada en un período impositivo ya prescrito. -/
  derivaDeOperacionDePeriodoPrescrito : Bool
  deriving Repr, DecidableEq

/-- [LIS 120.2] La Administración puede regularizar las partidas que se integran en la base imponible de
los períodos objeto de comprobación aunque deriven de operaciones de períodos prescritos: el criterio
es la integración en la base, no la antigüedad de la operación. -/
def esRegularizable (p : PartidaComprobada) : Bool :=
  p.seIntegraEnLaBaseImponibleDelPeriodoComprobado

/-- [LIS 120.2] La partida integrada en la base imponible del período comprobado es regularizable. -/
theorem laPartidaIntegradaSeRegulariza (p : PartidaComprobada)
    (h : p.seIntegraEnLaBaseImponibleDelPeriodoComprobado = true) : esRegularizable p = true := by
  simp [esRegularizable, h]

/-- [LIS 120.2] Que la operación sea de un período prescrito no altera la regularización: la partida se
trata igual si la operación es reciente o prescrita. -/
theorem elOrigenPrescritoNoAlteraLaRegularizacion (p : PartidaComprobada) :
    esRegularizable { p with derivaDeOperacionDePeriodoPrescrito := true } =
      esRegularizable { p with derivaDeOperacionDePeriodoPrescrito := false } := rfl

/-- [LIS 120.2] La partida que no se integra en la base imponible del período comprobado queda fuera de
la regularización. -/
theorem laPartidaNoIntegradaNoSeRegulariza (p : PartidaComprobada)
    (h : p.seIntegraEnLaBaseImponibleDelPeriodoComprobado = false) : esRegularizable p = false := by
  simp [esRegularizable, h]

/-- [LIS 120.3] Entidad dominante de un grupo del art. 42 del Código de Comercio a la que la Inspección
de los Tributos requiere documentación en un procedimiento de comprobación. -/
structure EntidadDominante where
  /-- Es la entidad dominante de un grupo de sociedades del art. 42 del Código de Comercio. -/
  esDominanteDeUnGrupoDelArt42 : Bool
  /-- El requerimiento se formula en el curso de un procedimiento de comprobación. -/
  requerimientoDeLaInspeccion : Bool
  /-- Hay entidades del grupo no residentes en territorio español. -/
  hayEntidadesDelGrupoNoResidentes : Bool
  deriving Repr, DecidableEq

/-- Dominante requerida en un grupo con entidades no residentes. -/
def dominanteRequeridaConNoResidentes : EntidadDominante :=
  { esDominanteDeUnGrupoDelArt42 := true, requerimientoDeLaInspeccion := true,
    hayEntidadesDelGrupoNoResidentes := true }

/-- Dominante no requerida, con entidades no residentes en el grupo. -/
def dominanteSinRequerimiento : EntidadDominante :=
  { esDominanteDeUnGrupoDelArt42 := true, requerimientoDeLaInspeccion := false,
    hayEntidadesDelGrupoNoResidentes := true }

/-- [LIS 120.3] Deber de facilitar la cuenta de pérdidas y ganancias, el balance, el estado de cambios
en el patrimonio neto y el estado de flujos de efectivo de las entidades del grupo no residentes. -/
def debeFacilitarLasCuentasDelGrupo (e : EntidadDominante) : Bool :=
  e.esDominanteDeUnGrupoDelArt42 && e.requerimientoDeLaInspeccion && e.hayEntidadesDelGrupoNoResidentes

example : debeFacilitarLasCuentasDelGrupo dominanteRequeridaConNoResidentes = true := by decide
example : debeFacilitarLasCuentasDelGrupo dominanteSinRequerimiento = false := by decide

/-- [LIS 120.3] El deber de facilitar las cuentas del grupo nace del requerimiento de la Inspección: sin
él no hay obligación, aunque la entidad sea dominante y haya entidades no residentes. -/
theorem sinRequerimientoNoHayDeberDeFacilitar {e : EntidadDominante}
    (h : e.requerimientoDeLaInspeccion = false) : debeFacilitarLasCuentasDelGrupo e = false := by
  simp [debeFacilitarLasCuentasDelGrupo, h]

/-- [LIS 120.3] La entidad que no es dominante de un grupo del art. 42 no queda sujeta al deber, aunque
la Inspección se lo requiera. -/
theorem laNoDominanteNoQuedaSujeta {e : EntidadDominante}
    (h : e.esDominanteDeUnGrupoDelArt42 = false) : debeFacilitarLasCuentasDelGrupo e = false := by
  simp [debeFacilitarLasCuentasDelGrupo, h]

/-! ### Bienes y derechos no contabilizados (art. 121) -/

/-- [LIS 121.1] Elemento patrimonial cuya titularidad corresponde al contribuyente. -/
structure ElementoPatrimonial where
  /-- Valor de adquisición del elemento. -/
  valorDeAdquisicion : Centimos
  /-- Deudas efectivas contraídas para financiar la adquisición, asimismo no contabilizadas. -/
  deudasEfectivasNoContabilizadas : Centimos
  /-- Está registrado en los libros de contabilidad del contribuyente. -/
  registradoEnLibros : Bool
  /-- Sólo consta en libros una parte del valor de adquisición. -/
  ocultacionParcialDelValor : Bool
  /-- El contribuyente ostenta la posesión del elemento. -/
  ostentaLaPosesion : Bool
  deriving Repr, DecidableEq

/-- Bien de 60.000 euros financiado con 20.000 de deudas no contabilizadas, no registrado y poseído. -/
def pisoNoContabilizado : ElementoPatrimonial :=
  { valorDeAdquisicion := euros 60000, deudasEfectivasNoContabilizadas := euros 20000,
    registradoEnLibros := false, ocultacionParcialDelValor := false, ostentaLaPosesion := true }

/-- Bien registrado íntegramente en libros aunque el contribuyente lo posea. -/
def bienRegistradoEnLibros : ElementoPatrimonial :=
  { valorDeAdquisicion := euros 1000, deudasEfectivasNoContabilizadas := 0, registradoEnLibros := true,
    ocultacionParcialDelValor := false, ostentaLaPosesion := true }

/-- Bien registrado sólo en parte de su valor. -/
def bienConOcultacionParcial : ElementoPatrimonial :=
  { valorDeAdquisicion := euros 1000, deudasEfectivasNoContabilizadas := 0, registradoEnLibros := true,
    ocultacionParcialDelValor := true, ostentaLaPosesion := false }

/-- [LIS 121.1] La presunción de adquisición con cargo a renta no declarada procede cuando el elemento
no está registrado en los libros o cuando lo está sólo en parte de su valor. -/
def procedeLaPresuncionDeRenta (e : ElementoPatrimonial) : Bool :=
  !e.registradoEnLibros || e.ocultacionParcialDelValor

/-- [LIS 121.2] Se presume que los elementos no registrados en contabilidad son propiedad del
contribuyente cuando éste ostenta la posesión sobre ellos. -/
def sePresumeLaTitularidad (e : ElementoPatrimonial) : Bool :=
  e.ostentaLaPosesion

/-- [LIS 121.3] Importe de la renta no declarada: el valor de adquisición minorado en las deudas
efectivas no contabilizadas contraídas para financiarla. El importe neto nunca es negativo. -/
def importeDeLaRentaPresunta (e : ElementoPatrimonial) : Centimos :=
  restarTruncado e.valorDeAdquisicion e.deudasEfectivasNoContabilizadas

example : procedeLaPresuncionDeRenta bienRegistradoEnLibros = false := by decide
example : procedeLaPresuncionDeRenta bienConOcultacionParcial = true := by decide
example : procedeLaPresuncionDeRenta pisoNoContabilizado = true := by decide
example : sePresumeLaTitularidad pisoNoContabilizado = true := by decide
example : importeDeLaRentaPresunta pisoNoContabilizado = euros 40000 := by decide

/-- [LIS 121.3] El importe neto de la renta presunta nunca resulta negativo: no excede del valor de
adquisición, porque se minora en las deudas y no al revés. -/
theorem elImporteNetoNuncaEsNegativo (e : ElementoPatrimonial) :
    importeDeLaRentaPresunta e ≤ e.valorDeAdquisicion := by
  unfold importeDeLaRentaPresunta restarTruncado
  exact Nat.sub_le _ _

/-- [LIS 121.3] Con deudas iguales al valor de adquisición la renta presunta se anula. -/
theorem conDeudasIgualesAlValorLaRentaEsCero (e : ElementoPatrimonial)
    (h : e.deudasEfectivasNoContabilizadas = e.valorDeAdquisicion) : importeDeLaRentaPresunta e = 0 := by
  unfold importeDeLaRentaPresunta restarTruncado
  rw [h, Nat.sub_self]

/-- [LIS 121.3] Las deudas que superan el valor de adquisición tampoco hacen negativa la renta presunta:
el exceso no se convierte en renta negativa, sino que la deja en cero. -/
theorem elExcesoDeDeudasNoGeneraRentaNegativa (e : ElementoPatrimonial)
    (h : e.valorDeAdquisicion ≤ e.deudasEfectivasNoContabilizadas) : importeDeLaRentaPresunta e = 0 := by
  unfold importeDeLaRentaPresunta restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- [LIS 121.3, párrafo segundo] Valor de adquisición del elemento: el que resulta de los documentos
justificativos y, si no fuera posible, el que resulte de aplicar las reglas de valoración de la Ley
58/2003, General Tributaria. -/
def valorDeAdquisicionAcreditado (hayDocumentosJustificativos : Bool) (valorDeLosJustificantes
    valorSegunLaLeyGeneralTributaria : Centimos) : Centimos :=
  if hayDocumentosJustificativos then valorDeLosJustificantes else valorSegunLaLeyGeneralTributaria

example : valorDeAdquisicionAcreditado true (euros 50000) (euros 80000) = euros 50000 := by decide
example : valorDeAdquisicionAcreditado false (euros 50000) (euros 80000) = euros 80000 := by decide

/-- [LIS 121.3, párrafo segundo] Con documentos justificativos, el valor de adquisición es el que éstos
prueban; las reglas de la Ley General Tributaria son subsidiarias. -/
theorem conJustificantesRigeElValorQuePrueban (v w : Centimos) :
    valorDeAdquisicionAcreditado true v w = v := by
  simp [valorDeAdquisicionAcreditado]

/-- [LIS 121.3, párrafo segundo] Sin documentos justificativos se aplican las reglas de valoración de la
Ley 58/2003. -/
theorem sinJustificantesRigenLasReglasDeLaLeyGeneralTributaria (v w : Centimos) :
    valorDeAdquisicionAcreditado false v w = w := by
  simp [valorDeAdquisicionAcreditado]

/-- [LIS 121.4] Deudas registradas en los libros de contabilidad que no existen: su importe se presume
renta no declarada. -/
def rentaPorDeudasInexistentes (importeDeLasDeudasInexistentes : Centimos) : Centimos :=
  importeDeLasDeudasInexistentes

/-- [LIS 121.4] La deuda inexistente contabilizada genera renta presunta por su importe íntegro. -/
theorem laDeudaInexistenteGeneraRentaPorSuImporte (d : Centimos) (h : 0 < d) :
    0 < rentaPorDeudasInexistentes d := by
  simpa [rentaPorDeudasInexistentes] using h

/-- [LIS 121.5] Período impositivo con el dato de si está prescrito. -/
structure PeriodoImpositivo where
  /-- Año en que concluye el período impositivo. -/
  anio : Nat
  /-- El período impositivo está prescrito. -/
  prescrito : Bool
  deriving Repr, DecidableEq

/-- [LIS 121.5] El período impositivo no prescrito más antiguo de la lista. -/
def masAntiguoNoPrescrito (ps : List PeriodoImpositivo) : Option PeriodoImpositivo :=
  ps.foldl (fun acc p =>
    if p.prescrito then acc
    else
      match acc with
      | none => some p
      | some q => if p.anio < q.anio then some p else acc) none

/-- [LIS 121.5] Período al que se imputa la renta presunta: el más antiguo de los no prescritos, salvo
que el contribuyente pruebe que corresponde a otro. El criterio
`pruebaQueSenialaUnPeriodoPrescritoDesplazaLaImputacion` decide el caso de que el período probado esté
prescrito. -/
def periodoDeImputacion (c : Criterios) (prueba : Option PeriodoImpositivo)
    (ps : List PeriodoImpositivo) : Option PeriodoImpositivo :=
  match prueba with
  | none => masAntiguoNoPrescrito ps
  | some p =>
    if p.prescrito then
      (if c.pruebaQueSenialaUnPeriodoPrescritoDesplazaLaImputacion then some p
       else masAntiguoNoPrescrito ps)
    else some p

/-- [LIS 121.5] ¿Hay que regularizar la renta presunta? Sólo si se imputa a un período no prescrito. -/
def hayQueRegularizar (c : Criterios) (prueba : Option PeriodoImpositivo)
    (ps : List PeriodoImpositivo) : Bool :=
  match periodoDeImputacion c prueba ps with
  | none => false
  | some p => !p.prescrito

/-- [LIS 121.5] Sin prueba del contribuyente la renta se imputa al período no prescrito más antiguo. -/
theorem sinPruebaSeImputaAlMasAntiguoNoPrescrito :
    periodoDeImputacion {} none [⟨2026, false⟩, ⟨2024, true⟩, ⟨2023, false⟩] = some ⟨2023, false⟩ := by
  decide

/-- [LIS 121.5] La prueba de que la renta corresponde a un período no prescrito concreto desplaza la
imputación al más antiguo. -/
theorem laPruebaDesplazaLaImputacion :
    periodoDeImputacion {} (some ⟨2025, false⟩) [⟨2026, false⟩, ⟨2023, false⟩] = some ⟨2025, false⟩ := by
  decide

/-- [LIS 121.5] Con la lectura adoptada, si el contribuyente prueba que la renta corresponde a un
período prescrito no hay renta que regularizar. -/
theorem conLaPruebaDeUnPeriodoPrescritoNoSeRegulariza (ps : List PeriodoImpositivo) :
    hayQueRegularizar {} (some ⟨2014, true⟩) ps = false := by
  simp [hayQueRegularizar, periodoDeImputacion]

/-- [LIS 121.5] Con la otra lectura, la prueba de un período prescrito no exime: la renta vuelve al
período no prescrito más antiguo. -/
theorem sinElCriterioLaPruebaDeUnPeriodoPrescritoNoExime :
    hayQueRegularizar { pruebaQueSenialaUnPeriodoPrescritoDesplazaLaImputacion := false }
      (some ⟨2014, true⟩) [⟨2026, false⟩, ⟨2022, false⟩] = true := by
  decide

/-- [LIS 121.5] Si todos los períodos están prescritos no hay período de imputación y no hay renta que
regularizar. -/
theorem sinPeriodosNoPrescritosNoHayRegularizacion :
    hayQueRegularizar {} none [⟨2014, true⟩, ⟨2015, true⟩] = false := by decide

/-- [LIS 121.6] El valor de los elementos patrimoniales del apartado 1, en cuanto ha sido incorporado a
la base imponible, es válido a todos los efectos fiscales. -/
def valorFiscalDelElementoIncorporado (e : ElementoPatrimonial) (incorporadoALaBaseImponible : Bool) :
    Centimos :=
  if incorporadoALaBaseImponible then e.valorDeAdquisicion else 0

/-- [LIS 121.6] Incorporado el valor a la base imponible, el valor fiscal del elemento es su valor de
adquisición, sin minoración por las deudas que sirvieron para calcular la renta ([LIS 121.3]). -/
theorem elValorIncorporadoEsElValorDeAdquisicion (e : ElementoPatrimonial) :
    valorFiscalDelElementoIncorporado e true = e.valorDeAdquisicion := by
  simp [valorFiscalDelElementoIncorporado]

/-- [LIS 121.6] Mientras el valor no se ha incorporado a la base imponible no hay valor fiscal adquirido
por esta vía. -/
theorem sinIncorporacionNoHayValorFiscal (e : ElementoPatrimonial) :
    valorFiscalDelElementoIncorporado e false = 0 := by
  simp [valorFiscalDelElementoIncorporado]

/-! ### Revalorizaciones contables voluntarias (art. 122) -/

/-- [LIS 122.1] Revalorización contable voluntaria cuyo importe no se ha incluido en la base imponible. -/
structure RevalorizacionContable where
  /-- Importe de la revalorización. -/
  importe : Centimos
  /-- Período impositivo en que se practicó. -/
  periodoEnQueSePractico : Nat
  deriving Repr, DecidableEq

/-- Revalorización de 100.000 euros practicada en el período impositivo de 2020. -/
def revalorizacionDe2020 : RevalorizacionContable :=
  { importe := euros 100000, periodoEnQueSePractico := 2020 }

/-- [LIS 122.1] Memoria de un ejercicio con las tres menciones que exige el apartado. -/
structure MemoriaAnual where
  /-- Ejercicio al que corresponde la memoria. -/
  ejercicio : Nat
  /-- Menciona el importe de las revalorizaciones. -/
  mencionaElImporte : Bool
  /-- Menciona los elementos afectados. -/
  mencionaLosElementosAfectados : Bool
  /-- Menciona el período o períodos impositivos en que se practicaron. -/
  mencionaElPeriodo : Bool
  deriving Repr, DecidableEq

/-- Memoria de 2023 que omite las tres menciones. -/
def memoriaQueOmiteLasTresMenciones : MemoriaAnual :=
  { ejercicio := 2023, mencionaElImporte := false, mencionaLosElementosAfectados := false,
    mencionaElPeriodo := false }

/-- Memoria de 2023 que contiene las tres menciones. -/
def memoriaCompletaDe2023 : MemoriaAnual :=
  { ejercicio := 2023, mencionaElImporte := true, mencionaLosElementosAfectados := true,
    mencionaElPeriodo := true }

/-- Memoria de 2023 que menciona el importe y los elementos pero no el período. -/
def memoriaSinElPeriodo : MemoriaAnual :=
  { ejercicio := 2023, mencionaElImporte := true, mencionaLosElementosAfectados := true,
    mencionaElPeriodo := false }

/-- [LIS 122.1] La memoria cumple cuando contiene las tres menciones: importe, elementos afectados y
período o períodos en que se practicaron. -/
def mencionCompleta (m : MemoriaAnual) : Bool :=
  m.mencionaElImporte && m.mencionaLosElementosAfectados && m.mencionaElPeriodo

/-- [LIS 122.1] La mención se debe en todas y cada una de las memorias de los ejercicios en que los
elementos revalorizados se hallen en el patrimonio del contribuyente. -/
def laMencionEsObligatoriaEn (r : RevalorizacionContable) (m : MemoriaAnual)
    (losElementosSiguenEnElPatrimonio : Bool) : Bool :=
  decide (r.periodoEnQueSePractico ≤ m.ejercicio) && losElementosSiguenEnElPatrimonio

/-- [LIS 122.1] Incumplimiento de la obligación de mencionar en la memoria. -/
def hayIncumplimientoEnLaMemoria (r : RevalorizacionContable) (m : MemoriaAnual)
    (losElementosSiguenEnElPatrimonio : Bool) : Bool :=
  laMencionEsObligatoriaEn r m losElementosSiguenEnElPatrimonio && !mencionCompleta m

example : hayIncumplimientoEnLaMemoria revalorizacionDe2020 memoriaQueOmiteLasTresMenciones true = true := by
  decide
example : hayIncumplimientoEnLaMemoria revalorizacionDe2020 memoriaCompletaDe2023 true = false := by
  decide
example : hayIncumplimientoEnLaMemoria revalorizacionDe2020 memoriaSinElPeriodo true = true := by decide
example : hayIncumplimientoEnLaMemoria revalorizacionDe2020 memoriaQueOmiteLasTresMenciones false = false := by
  decide

/-- [LIS 122.1] La mención se reitera en los ejercicios posteriores mientras los elementos sigan en el
patrimonio: el deber no se agota en la memoria del ejercicio en que se practicó la revalorización. -/
theorem laMencionSeReiteraMientrasSigaEnElPatrimonio (r : RevalorizacionContable) (m : MemoriaAnual)
    (hperiodo : r.periodoEnQueSePractico ≤ m.ejercicio) :
    laMencionEsObligatoriaEn r m true = true := by
  simp [laMencionEsObligatoriaEn, hperiodo]

/-- [LIS 122.1] Cuando los elementos ya no están en el patrimonio del contribuyente, la mención deja de
ser obligatoria. -/
theorem sinLosElementosNoHayDeberDeMencion (r : RevalorizacionContable) (m : MemoriaAnual) :
    laMencionEsObligatoriaEn r m false = false := by
  simp [laMencionEsObligatoriaEn]

/-- [LIS 122.1] La memoria que omite una sola de las tres menciones no cumple el apartado 1. -/
theorem unaSolaMencionOmitidaIncumple (m : MemoriaAnual) (h : m.mencionaElPeriodo = false)
    (hejercicio : 2020 ≤ m.ejercicio) :
    hayIncumplimientoEnLaMemoria revalorizacionDe2020 m true = true := by
  cases himp : m.mencionaElImporte <;> cases hele : m.mencionaLosElementosAfectados <;>
    simp [hayIncumplimientoEnLaMemoria, laMencionEsObligatoriaEn, mencionCompleta, revalorizacionDe2020, h,
      hejercicio, himp, hele]

/-- [LIS 122.2] Multa pecuniaria proporcional del 5 por ciento del importe de la revalorización, que se
impone por una sola vez. -/
def sancionPorFaltaDeMencion (r : RevalorizacionContable) (hayIncumplimiento : Bool) : Centimos :=
  if hayIncumplimiento then aplicarPorcentaje r.importe 5 else 0

/-- [LIS 122.2] Sanción acumulada por un número de memorias incumplidas: la multa se impone «por una sola
vez», de modo que no se multiplica por el número de memorias. -/
def sancionTotal (r : RevalorizacionContable) (memoriasIncumplidas : Nat) : Centimos :=
  if 0 < memoriasIncumplidas then sancionPorFaltaDeMencion r true else 0

example : sancionPorFaltaDeMencion revalorizacionDe2020 true = euros 5000 := by decide
example : sancionPorFaltaDeMencion revalorizacionDe2020 false = 0 := by decide
example : sancionTotal revalorizacionDe2020 4 = euros 5000 := by decide

/-- [LIS 122.2] La multa del 5 por ciento se impone una sola vez: omitir la mención en cuatro memorias
cuesta lo mismo que omitirla en una. -/
theorem laMultaSeImponeUnaSolaVez (r : RevalorizacionContable) (n : Nat) (h : 0 < n) :
    sancionTotal r n = sancionPorFaltaDeMencion r true := by
  unfold sancionTotal
  rw [ite_eq_left h]

/-- [LIS 122.2] Sin incumplimiento no hay multa. -/
theorem sinIncumplimientoNoHayMulta (r : RevalorizacionContable) : sancionTotal r 0 = 0 := by
  simp [sancionTotal]

/-- [LIS 122.2] La multa es del 5 por ciento del importe de la revalorización: 1.000 euros se sancionan
con 50 euros. -/
theorem laMultaEsDelCincoPorCiento :
    sancionPorFaltaDeMencion { importe := euros 1000, periodoEnQueSePractico := 2021 } true = euros 50 := by
  decide

/-- [LIS 122.2] Valor fiscal del elemento revalorizado según que el importe de la revalorización se
incorpore o no al valor del elemento. -/
def valorFiscalDelElementoRevalorizado (valorFiscalAntes : Centimos) (importe : Centimos)
    (seIncorporaElImporte : Bool) : Centimos :=
  if seIncorporaElImporte then valorFiscalAntes + importe else valorFiscalAntes

/-- [LIS 122.2] El pago de la multa no incorpora el importe de la revalorización al valor fiscal del
elemento: la sanción no es el precio de la incorporación. -/
theorem laMultaNoIncorporaLaRevalorizacionAlValorFiscal (v : Centimos) (r : RevalorizacionContable) :
    valorFiscalDelElementoRevalorizado v r.importe false = v := by
  simp [valorFiscalDelElementoRevalorizado]

/-- [LIS 122.2] La reducción del art. 188.3 de la Ley 58/2003 se recibe como porcentaje de reducción; sin
reducción, la multa es la del 5 por ciento. -/
def sancionConReduccion (r : RevalorizacionContable) (porcentajeDeReduccion : Porcentaje) : Centimos :=
  aplicarPorcentaje (sancionPorFaltaDeMencion r true) (100 - porcentajeDeReduccion)

/-- [LIS 122.2] Con reducción del 0 por ciento la multa coincide con la del apartado 2. -/
theorem sinReduccionLaMultaEsLaDelApartado2 (r : RevalorizacionContable) :
    sancionConReduccion r 0 = sancionPorFaltaDeMencion r true := by
  simp [sancionConReduccion, aplicarPorcentaje]

/-! ### Estimación indirecta (art. 123) -/

/-- [LIS 10.2] [LIS 123] Métodos de determinación de la base imponible. `-- ENLACE: LGT art. 50.2
(CuantificacionYDeuda)`. -/
inductive MetodoDeEstimacion where
  /-- Estimación directa. -/
  | directa
  /-- Estimación objetiva. -/
  | objetiva
  /-- Estimación indirecta. -/
  | indirecta
  deriving Repr, DecidableEq

/-- [LIS 123] Modalidades de las operaciones que se presumen retribuidas por su valor de mercado en la
estimación indirecta. -/
inductive TipoDeOperacion where
  /-- Cesión de bienes. -/
  | cesionDeBienes
  /-- Cesión de derechos. -/
  | cesionDeDerechos
  /-- Prestación de servicios. -/
  | prestacionDeServicios
  deriving Repr, DecidableEq

/-- [LIS 123] Operación con el precio declarado y el valor de mercado. -/
structure Operacion where
  /-- Precio consignado por el contribuyente. -/
  precioDeclarado : Centimos
  /-- Valor de mercado de la operación. -/
  valorDeMercado : Centimos
  deriving Repr, DecidableEq

/-- Cesión declarada en 1.000 euros con un valor de mercado de 1.500. -/
def cesionInfravalorada : Operacion :=
  { precioDeclarado := euros 1000, valorDeMercado := euros 1500 }

/-- [LIS 123] En el método de estimación indirecta las cesiones de bienes y derechos y las prestaciones
de servicios se presumen retribuidas por su valor de mercado. -/
def sePresumeRetribuidaPorSuValorDeMercado : MetodoDeEstimacion → TipoDeOperacion → Bool
  | .indirecta, _ => true
  | _, _ => false

/-- [LIS 123] Importe computable de la operación: el valor de mercado en la estimación indirecta y el
precio declarado en los demás métodos. -/
def importeComputable (m : MetodoDeEstimacion) (o : Operacion) : Centimos :=
  if m = .indirecta then o.valorDeMercado else o.precioDeclarado

example : sePresumeRetribuidaPorSuValorDeMercado .indirecta .cesionDeBienes = true := by decide
example : sePresumeRetribuidaPorSuValorDeMercado .indirecta .prestacionDeServicios = true := by decide
example : sePresumeRetribuidaPorSuValorDeMercado .directa .cesionDeDerechos = false := by decide
example : importeComputable .indirecta cesionInfravalorada = euros 1500 := by decide
example : importeComputable .directa cesionInfravalorada = euros 1000 := by decide

/-- [LIS 123] En la estimación indirecta el importe computable es el valor de mercado, prescindiendo del
precio declarado por el contribuyente. -/
theorem enLaEstimacionIndirectaComputaElValorDeMercado {m : MetodoDeEstimacion}
    (hm : m = .indirecta) (o : Operacion) : importeComputable m o = o.valorDeMercado := by
  simp [importeComputable, hm]

/-- [LIS 123] Fuera de la estimación indirecta no juega la presunción: con estimación directa computa el
precio declarado. -/
theorem fueraDeLaEstimacionIndirectaComputaElPrecioDeclarado {m : MetodoDeEstimacion}
    (hm : m = .directa) (o : Operacion) : importeComputable m o = o.precioDeclarado := by
  simp [importeComputable, hm]

/-- [LIS 123] La presunción alcanza a las tres modalidades del precepto, sin excepción. -/
theorem laPresuncionAlcanzaALasTresModalidades (t : TipoDeOperacion) :
    sePresumeRetribuidaPorSuValorDeMercado .indirecta t = true := by
  cases t <;> rfl

/-! ## Capítulo III. Declaración, autoliquidación y liquidación provisional (arts. 124 a 126) -/

/-- [LIS 124.1] Inicio del plazo de declaración: el día siguiente a los 6 meses posteriores a la
conclusión del período impositivo. -/
def inicioDelPlazoDeDeclaracion (finDelPeriodoImpositivo : Fecha) : Fecha :=
  sumarDias (sumarMeses finDelPeriodoImpositivo 6) 1

/-- [LIS 124.1] Fin del plazo de declaración: el vigésimo quinto día natural contado desde el inicio. -/
def finDelPlazoDeDeclaracion (finDelPeriodoImpositivo : Fecha) : Fecha :=
  sumarDias (sumarMeses finDelPeriodoImpositivo 6) 25

/-- [LIS 124.1] El plazo de declaración, como intervalo cerrado de fechas. -/
def plazoDeDeclaracion (finDelPeriodoImpositivo : Fecha) : Fecha × Fecha :=
  (inicioDelPlazoDeDeclaracion finDelPeriodoImpositivo, finDelPlazoDeDeclaracion finDelPeriodoImpositivo)

/-- [LIS 124.1] La declaración está dentro del plazo de los 25 días naturales siguientes a los 6 meses
posteriores a la conclusión del período impositivo. -/
def declaracionEnPlazo (finDelPeriodoImpositivo fechaDePresentacion : Fecha) : Bool :=
  Fecha.enRango fechaDePresentacion (inicioDelPlazoDeDeclaracion finDelPeriodoImpositivo)
    (finDelPlazoDeDeclaracion finDelPeriodoImpositivo)

example : inicioDelPlazoDeDeclaracion ⟨2026, 12, 31⟩ = ⟨2027, 7, 1⟩ := by decide
example : finDelPlazoDeDeclaracion ⟨2026, 12, 31⟩ = ⟨2027, 7, 25⟩ := by decide
example : declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ = true := by decide
example : declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 25⟩ = true := by decide
example : declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 26⟩ = false := by decide
example : declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = false := by decide
example : declaracionEnPlazo ⟨2026, 12, 31⟩ ⟨2027, 7, 10⟩ = true := by decide

/-- [LIS 124.1] Un período impositivo que concluye el 29 de febrero de 2024 tiene los seis meses el 29 de
agosto de 2024 y el plazo del 30 de agosto al 23 de septiembre de 2024. -/
example : inicioDelPlazoDeDeclaracion ⟨2024, 2, 29⟩ = ⟨2024, 8, 30⟩ := by decide
example : finDelPlazoDeDeclaracion ⟨2024, 2, 29⟩ = ⟨2024, 9, 23⟩ := by decide
example : declaracionEnPlazo ⟨2024, 2, 29⟩ ⟨2024, 9, 24⟩ = false := by decide

/-- [LIS 124.1] El plazo es de veinticinco días naturales: una declaración en plazo no puede ser
anterior al primer día de los veinticinco. -/
theorem elPlazoEsDeVeinticincoDiasNaturales (finDelPeriodoImpositivo presentacion : Fecha)
    (h : declaracionEnPlazo finDelPeriodoImpositivo presentacion = true) :
    Fecha.esAnteriorOIgual (inicioDelPlazoDeDeclaracion finDelPeriodoImpositivo) presentacion = true := by
  simp only [declaracionEnPlazo, Fecha.enRango, Bool.and_eq_true] at h
  exact h.1

/-- [LIS 124.1] Y tampoco puede ser posterior al vigésimo quinto día. -/
theorem elPlazoTerminaAlVigesimoQuintoDiaNatural (finDelPeriodoImpositivo presentacion : Fecha)
    (h : declaracionEnPlazo finDelPeriodoImpositivo presentacion = true) :
    Fecha.esAnteriorOIgual presentacion (finDelPlazoDeDeclaracion finDelPeriodoImpositivo) = true := by
  simp only [declaracionEnPlazo, Fecha.enRango, Bool.and_eq_true] at h
  exact h.2

/-- [LIS 124.1] Datos sobre la forma de presentar la declaración del período impositivo. -/
structure FormaDePresentacion where
  /-- Al inicio del plazo estaba determinada la forma de presentar la declaración de ese período. -/
  determinadaAlInicioDelPlazo : Bool
  /-- Fecha de entrada en vigor de la norma que la determina, cuando la determinación llega después. -/
  fechaDeEntradaEnVigorDeLaNorma : Option Fecha
  deriving Repr, DecidableEq

/-- [LIS 124.1] Forma de presentación determinada al inicio del plazo. -/
def formaYaDeterminada : FormaDePresentacion :=
  { determinadaAlInicioDelPlazo := true, fechaDeEntradaEnVigorDeLaNorma := none }

/-- [LIS 124.1] La forma se determina por una norma que entra en vigor el 1 de mayo de 2027. -/
def formaDeterminadaPorNormaDeMayoDe2027 : FormaDePresentacion :=
  { determinadaAlInicioDelPlazo := false,
    fechaDeEntradaEnVigorDeLaNorma := some ⟨2027, 5, 1⟩ }

/-- [LIS 124.1] Párrafo tercero: si al inicio del plazo no se había determinado la forma de presentar la
declaración, ésta se presenta en los 25 días naturales siguientes a la entrada en vigor de la norma que
la determine. -/
def plazoExtraordinarioDeDeclaracion (d : FormaDePresentacion) : Option (Fecha × Fecha) :=
  match d.determinadaAlInicioDelPlazo, d.fechaDeEntradaEnVigorDeLaNorma with
  | true, _ => none
  | false, none => none
  | false, some v => some (sumarDias v 1, sumarDias v 25)

/-- [LIS 124.1] ¿Cabe presentar la declaración ese día? Con la forma de presentación ya determinada al
inicio del plazo, sólo dentro del plazo general; cuando la determina una norma posterior, el
contribuyente puede optar entre los 25 días siguientes a su entrada en vigor y el plazo general. -/
def cabePresentarEl (d : FormaDePresentacion) (finDelPeriodoImpositivo fechaDePresentacion : Fecha) :
    Bool :=
  match plazoExtraordinarioDeDeclaracion d with
  | none => declaracionEnPlazo finDelPeriodoImpositivo fechaDePresentacion
  | some p =>
    Fecha.enRango fechaDePresentacion p.1 p.2 ||
      declaracionEnPlazo finDelPeriodoImpositivo fechaDePresentacion

example : plazoExtraordinarioDeDeclaracion formaYaDeterminada = none := by decide
example : plazoExtraordinarioDeDeclaracion formaDeterminadaPorNormaDeMayoDe2027 =
    some (⟨2027, 5, 2⟩, ⟨2027, 5, 26⟩) := by decide

/-- [LIS 124.1] Con la forma ya determinada al inicio del plazo no hay plazo extraordinario ni, por
tanto, opción: la declaración va al plazo general. -/
theorem sinDeterminacionTardiaNoHayOpcion (finDelPeriodoImpositivo fechaDePresentacion : Fecha) :
    cabePresentarEl formaYaDeterminada finDelPeriodoImpositivo fechaDePresentacion =
      declaracionEnPlazo finDelPeriodoImpositivo fechaDePresentacion := by
  unfold cabePresentarEl plazoExtraordinarioDeDeclaracion formaYaDeterminada
  rfl

/-- [LIS 124.1] El contribuyente puede optar por el plazo general aunque la forma se determine tarde: la
presentación dentro de los 25 días siguientes a los 6 meses es válida en todo caso. -/
theorem elPlazoGeneralSiempreEsUnaOpcion (d : FormaDePresentacion) (finDelPeriodoImpositivo f : Fecha)
    (h : declaracionEnPlazo finDelPeriodoImpositivo f = true) :
    cabePresentarEl d finDelPeriodoImpositivo f = true := by
  unfold cabePresentarEl
  split <;> simp [h]

/-- [LIS 124.1] Y también puede presentarla en los 25 días siguientes a la entrada en vigor de la norma que
determina la forma de presentación. -/
theorem tambienValeElPlazoDeLaNormaTardia (d : FormaDePresentacion) (finDelPeriodoImpositivo f : Fecha)
    (p : Fecha × Fecha) (heq : plazoExtraordinarioDeDeclaracion d = some p)
    (h : Fecha.enRango f p.1 p.2 = true) : cabePresentarEl d finDelPeriodoImpositivo f = true := by
  unfold cabePresentarEl
  rw [heq]
  simp [h]

example : cabePresentarEl formaYaDeterminada ⟨2026, 12, 31⟩ ⟨2027, 7, 10⟩ = true := by decide
example : cabePresentarEl formaDeterminadaPorNormaDeMayoDe2027 ⟨2026, 12, 31⟩ ⟨2027, 5, 10⟩ = true := by
  decide
example : cabePresentarEl formaDeterminadaPorNormaDeMayoDe2027 ⟨2026, 12, 31⟩ ⟨2027, 7, 10⟩ = true := by
  decide
example : cabePresentarEl formaDeterminadaPorNormaDeMayoDe2027 ⟨2026, 12, 31⟩ ⟨2027, 6, 10⟩ = false := by
  decide
example : cabePresentarEl formaYaDeterminada ⟨2026, 12, 31⟩ ⟨2027, 5, 10⟩ = false := by decide
example : cabePresentarEl formaYaDeterminada ⟨2026, 12, 31⟩ ⟨2027, 7, 26⟩ = false := by decide

/-- [LIS 124.2] Los contribuyentes totalmente exentos del apartado 1 del art. 9 no están obligados a
declarar. -/
def estaTotalmenteExenta (clase : ClaseDeExencion) : Bool :=
  match clase with
  | .totalmenteExenta => true
  | _ => false

/-- [LIS 124] Datos del contribuyente a efectos del deber de declarar. -/
structure ContribuyenteQueDeclara where
  /-- Clase de exención del art. 9. -/
  clase : ClaseDeExencion
  /-- Ingresos totales del período impositivo. -/
  ingresosTotales : Centimos
  /-- Ingresos correspondientes a rentas no exentas. -/
  ingresosPorRentasNoExentas : Centimos
  /-- Todas las rentas no exentas obtenidas están sometidas a retención. -/
  todasLasRentasNoExentasSometidasARetencion : Bool
  deriving Repr, DecidableEq

/-- [LIS 124.3] Requisitos para que el contribuyente del art. 9.3 no tenga obligación de presentar
declaración: ingresos totales que no superen 75.000 euros anuales, ingresos por rentas no exentas que no
superen 2.000 euros anuales y todas las rentas no exentas sometidas a retención. -/
def cumpleLosRequisitosParaNoDeclarar (d : ContribuyenteQueDeclara) : Bool :=
  d.ingresosTotales ≤ euros 75000 && d.ingresosPorRentasNoExentas ≤ euros 2000 &&
    d.todasLasRentasNoExentasSometidasARetencion

/-- [LIS 124.2] [LIS 124.3] Deber de declarar: no alcanza a los contribuyentes del art. 9.1; los del art. 9.3
quedan eximidos si cumplen los tres requisitos del apartado 3; los del 9.2 y 9.4 y los no exentos
declaran siempre. -/
def estaObligadoADeclarar (d : ContribuyenteQueDeclara) : Bool :=
  match d.clase with
  | .totalmenteExenta => false
  | .parcialCapituloXIV => !cumpleLosRequisitosParaNoDeclarar d
  | .parcialLey49_2002 => true
  | .parcialLeyOrganica8_2007 => true
  | .sinExencion => true

/-- [LIS 124.3] Alcance del deber: el contribuyente de los apartados 2, 3 y 4 del art. 9 declara la
totalidad de sus rentas, exentas y no exentas. -/
inductive AlcanceDeLaDeclaracion where
  /-- Todas las rentas, exentas y no exentas. -/
  | todasLasRentasExentasYNoExentas
  /-- Ninguna renta: no hay deber de declarar. -/
  | ningunaRenta
  deriving Repr, DecidableEq

/-- [LIS 124.3] Alcance de la declaración del contribuyente. -/
def alcanceDeLaDeclaracion (d : ContribuyenteQueDeclara) : AlcanceDeLaDeclaracion :=
  if estaObligadoADeclarar d then .todasLasRentasExentasYNoExentas else .ningunaRenta

/-- Contribuyente del art. 9.3 que no supera ninguno de los umbrales y tiene todas sus rentas no exentas
sometidas a retención. -/
def entidadDel9_3Pequenia : ContribuyenteQueDeclara :=
  { clase := .parcialCapituloXIV, ingresosTotales := euros 60000,
    ingresosPorRentasNoExentas := euros 1500, todasLasRentasNoExentasSometidasARetencion := true }

/-- Contribuyente del art. 9.2 con los mismos ingresos que el anterior. -/
def entidadDel9_2Pequenia : ContribuyenteQueDeclara :=
  { entidadDel9_3Pequenia with clase := .parcialLey49_2002 }

example : estaObligadoADeclarar entidadDel9_3Pequenia = false := by decide
example : alcanceDeLaDeclaracion entidadDel9_3Pequenia = .ningunaRenta := by decide
example : estaObligadoADeclarar entidadDel9_2Pequenia = true := by decide
example : alcanceDeLaDeclaracion entidadDel9_2Pequenia = .todasLasRentasExentasYNoExentas := by decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with ingresosTotales := eurosC 75000 1 } = true := by
  decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with ingresosTotales := euros 75000 } = false := by
  decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with ingresosPorRentasNoExentas := eurosC 2000 1 } =
    true := by decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with ingresosPorRentasNoExentas := euros 2000 } =
    false := by decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with
    todasLasRentasNoExentasSometidasARetencion := false } = true := by decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with clase := .totalmenteExenta } = false := by decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with clase := .sinExencion } = true := by decide
example : estaObligadoADeclarar { entidadDel9_3Pequenia with clase := .parcialLeyOrganica8_2007 } = true := by
  decide

/-- [LIS 124.2] El contribuyente del art. 9.1 no está obligado a declarar por ninguna renta, sea cual sea
su importe. -/
theorem elContribuyenteDelArt9_1NoDeclara {d : ContribuyenteQueDeclara}
    (h : d.clase = .totalmenteExenta) : estaObligadoADeclarar d = false := by
  simp [estaObligadoADeclarar, h]

/-- [LIS 124.3] El límite de los 75.000 euros se computa sobre los ingresos totales: superarlo en un
céntimo obliga a declarar. -/
theorem unCentimoPorEncimaDeLosSetentaYMicincoMilObligaADeclarar :
    estaObligadoADeclarar { entidadDel9_3Pequenia with ingresosTotales := eurosC 75000 1 } = true := by
  decide

/-- [LIS 124.3] Que un céntimo no supere el umbral es lo que exime: 75.000 euros exactos quedan dentro. -/
theorem losSetentaYMicincoMilExactosNoObliganADeclarar :
    estaObligadoADeclarar { entidadDel9_3Pequenia with ingresosTotales := euros 75000 } = false := by
  decide

/-- [LIS 124.3] Los tres requisitos son conjuntos: cumplir los dos primeros no exime si alguna renta no
exenta no está sometida a retención. -/
theorem sinRetencionDeTodasLasRentasNoSeExime {d : ContribuyenteQueDeclara}
    (hclase : d.clase = .parcialCapituloXIV) (hret : d.todasLasRentasNoExentasSometidasARetencion = false) :
    estaObligadoADeclarar d = true := by
  simp [estaObligadoADeclarar, cumpleLosRequisitosParaNoDeclarar, hclase, hret]

/-- [LIS 124.3] La exención de declarar del apartado 3 sólo alcanza a los contribuyentes del art. 9.3: el
del 9.2 declara aunque sus cifras queden muy por debajo de los umbrales. -/
theorem laExencionDeDeclararSoloAlcanzaAlArt9_3 {d : ContribuyenteQueDeclara}
    (hclase : d.clase = .parcialLey49_2002) (hreq : cumpleLosRequisitosParaNoDeclarar d = true) :
    estaObligadoADeclarar d = true ∧ cumpleLosRequisitosParaNoDeclarar d = true := by
  exact ⟨by simp [estaObligadoADeclarar, hclase], hreq⟩

/-- [LIS 124.3] El contribuyente del art. 9.4 tampoco se beneficia de la exención de declarar del
apartado 3. -/
theorem elPartidoPoliticoDeclaraSiempre {d : ContribuyenteQueDeclara}
    (hclase : d.clase = .parcialLeyOrganica8_2007) : estaObligadoADeclarar d = true := by
  simp [estaObligadoADeclarar, hclase]

/-- [LIS 124.3] Cuando hay deber de declarar, se declaran también las rentas exentas: la declaración
comprende la totalidad. -/
theorem cuandoHayDeberSeDeclaraLaTotalidad {d : ContribuyenteQueDeclara}
    (h : estaObligadoADeclarar d = true) : alcanceDeLaDeclaracion d = .todasLasRentasExentasYNoExentas := by
  simp [alcanceDeLaDeclaracion, h]

/-- [LIS 125.1] La autoliquidación se presenta al tiempo de la declaración y determina la deuda, que se
ingresa en el lugar y la forma que determine el Ministro de Hacienda y Administraciones Públicas. -/
structure Autoliquidacion where
  /-- Se presenta junto con la declaración. -/
  sePresentaConLaDeclaracion : Bool
  /-- Determina la deuda correspondiente. -/
  determinaLaDeuda : Bool
  deriving Repr, DecidableEq

/-- [LIS 125.1] Cumple el apartado 1 la autoliquidación que se presenta con la declaración y determina la
deuda. -/
def cumpleLaAutoliquidacion (a : Autoliquidacion) : Bool :=
  a.sePresentaConLaDeclaracion && a.determinaLaDeuda

example : cumpleLaAutoliquidacion { sePresentaConLaDeclaracion := true, determinaLaDeuda := true } = true := by
  decide
example : cumpleLaAutoliquidacion { sePresentaConLaDeclaracion := true, determinaLaDeuda := false } = false := by
  decide

/-- [LIS 125.1] No basta con determinar la deuda: la autoliquidación se presenta al tiempo de la
declaración. -/
theorem laAutoliquidacionSePresentaConLaDeclaracion {a : Autoliquidacion}
    (h : a.sePresentaConLaDeclaracion = false) : cumpleLaAutoliquidacion a = false := by
  simp [cumpleLaAutoliquidacion, h]

/-- [LIS 125.2] El pago puede realizarse mediante entrega de bienes integrantes del Patrimonio Histórico
Español inscritos en el Inventario general de bienes muebles o en el Registro general de bienes de
interés cultural, conforme al art. 73 de la Ley 16/1985. -/
def admiteEntregaEnPago (inscritoEnElInventarioOEnElRegistro : Bool) : Bool :=
  inscritoEnElInventarioOEnElRegistro

example : admiteEntregaEnPago true = true := by decide
example : admiteEntregaEnPago false = false := by decide

/-- [LIS 125.2] El bien no inscrito en el Inventario general de bienes muebles ni en el Registro general
de bienes de interés cultural no sirve para pagar: la inscripción es el requisito del precepto. -/
theorem elBienNoInscritoNoAdmiteElPago : admiteEntregaEnPago false = false := by decide

/-- [LIS 125.3] Beneficio fiscal aplicado en un período impositivo anterior. -/
structure BeneficioFiscalAplicado where
  /-- Cuota íntegra o cantidad deducida correspondiente al beneficio aplicado. -/
  importe : Centimos
  /-- Período impositivo en que se aplicó. -/
  periodoDeAplicacion : Nat
  deriving Repr, DecidableEq

/-- Beneficio de 10.000 euros aplicado en 2024. -/
def beneficioDe2024 : BeneficioFiscalAplicado := { importe := euros 10000, periodoDeAplicacion := 2024 }

/-- [LIS 125.3] El derecho a la exención, deducción o incentivo está condicionado al cumplimiento de los
requisitos exigidos en la normativa aplicable. -/
def conservaElDerechoAlBeneficio (cumpleLosRequisitos : Bool) : Bool :=
  cumpleLosRequisitos

example : conservaElDerechoAlBeneficio true = true := by decide
example : conservaElDerechoAlBeneficio false = false := by decide

/-- [LIS 125.3] Incumplidos los requisitos se pierde el derecho, y con él la exención, deducción o
incentivo aplicado. -/
theorem sinRequisitosNoSeConservaElDerecho : conservaElDerechoAlBeneficio false = false := by decide

/-- [LIS 125.3] Cumplidos los requisitos, el derecho se conserva. -/
theorem conRequisitosSeConservaElDerecho : conservaElDerechoAlBeneficio true = true := by decide

/-- [LIS 125.3] Perdido el derecho, se ingresa junto con la cuota del período del incumplimiento la cuota
íntegra o cantidad deducida de los períodos anteriores, además de los intereses de demora. -/
def regularizacionDelBeneficio (b : BeneficioFiscalAplicado) (interesesDeDemora : Centimos) : Centimos :=
  b.importe + interesesDeDemora

/-- [LIS 125.3] La regularización comprende la cantidad deducida y, además, los intereses de demora: no se
limita a devolver lo aplicado. -/
theorem laRegularizacionIncluyeLosIntereses (b : BeneficioFiscalAplicado) (i : Centimos) (h : 0 < i) :
    b.importe < regularizacionDelBeneficio b i := by
  unfold regularizacionDelBeneficio
  exact Nat.lt_add_of_pos_right h

/-- [LIS 125.3] Período con el que se ingresa la regularización, como par (período en que se aplicó el
beneficio, período con cuya cuota se ingresa). -/
def periodoDeIngresoDeLaRegularizacion (b : BeneficioFiscalAplicado) (periodoDelIncumplimiento : Nat) :
    Nat × Nat :=
  (b.periodoDeAplicacion, periodoDelIncumplimiento)

/-- [LIS 125.3] La regularización se ingresa con la cuota del período impositivo en que se incumplen los
requisitos: aplicado el beneficio en 2024 e incumplidos los requisitos en 2026, se ingresa con la cuota de
2026. -/
theorem seIngresaConLaCuotaDelPeriodoDelIncumplimiento (b : BeneficioFiscalAplicado) (p : Nat) :
    (periodoDeIngresoDeLaRegularizacion b p).2 = p := rfl

/-- [LIS 125.3] El período en que se aplicó el beneficio no es el período con el que se ingresa la
regularización cuando el incumplimiento es posterior. -/
theorem elPeriodoDeAplicacionNoEsElDeIngreso (b : BeneficioFiscalAplicado) (p : Nat)
    (h : p ≠ b.periodoDeAplicacion) :
    (periodoDeIngresoDeLaRegularizacion b p).1 ≠ (periodoDeIngresoDeLaRegularizacion b p).2 := by
  simpa [periodoDeIngresoDeLaRegularizacion] using h.symm

example : (periodoDeIngresoDeLaRegularizacion beneficioDe2024 2026).2 = 2026 := by decide

/-- [LIS 126] Órganos que intervienen en la liquidación del Impuesto. -/
inductive Organo where
  /-- Los órganos de gestión tributaria. -/
  | gestionTributaria
  /-- La Inspección de los Tributos. -/
  | inspeccionDeLosTributos
  deriving Repr, DecidableEq

/-- [LIS 126] La liquidación provisional la giran los órganos de gestión tributaria, conforme a los arts.
133 y 139 de la Ley 58/2003. -/
def puedeGirarLiquidacionProvisional : Organo → Bool
  | .gestionTributaria => true
  | .inspeccionDeLosTributos => false

/-- [LIS 126] La liquidación provisional se gira sin perjuicio de la posterior comprobación e
investigación de la Inspección de los Tributos: no la cierra. -/
def laLiquidacionProvisionalCierraLaComprobacion : Bool := false

example : puedeGirarLiquidacionProvisional .gestionTributaria = true := by decide
example : puedeGirarLiquidacionProvisional .inspeccionDeLosTributos = false := by decide

/-- [LIS 126] La liquidación provisional no impide la comprobación posterior de la Inspección. -/
theorem laLiquidacionProvisionalNoCierraLaComprobacion :
    laLiquidacionProvisionalCierraLaComprobacion = false := by decide

/-- [LIS 126] La Inspección no gira la liquidación provisional del art. 126: su cometido es la
comprobación e investigación posterior. -/
theorem laInspeccionNoGiraLaLiquidacionProvisional :
    puedeGirarLiquidacionProvisional .inspeccionDeLosTributos = false := by decide

/-! ## Capítulo IV. Devolución (art. 127) -/

/-- [LIS 127.1] [LIS 127.2] Cantidades a cuenta del período impositivo y cuota resultante de la
autoliquidación. -/
structure PagosACuentaDelPeriodo where
  /-- Retenciones soportadas. -/
  retenciones : Centimos
  /-- Ingresos a cuenta soportados. -/
  ingresosACuenta : Centimos
  /-- Pagos fraccionados realizados. -/
  pagosFraccionados : Centimos
  /-- Cuota resultante de la autoliquidación, o de la liquidación provisional. -/
  cuotaResultante : Centimos
  deriving Repr, DecidableEq

/-- [LIS 127.1] Suma de las retenciones, ingresos a cuenta y pagos fraccionados del Impuesto. -/
def sumaDeLosPagosACuenta (c : PagosACuentaDelPeriodo) : Centimos :=
  c.retenciones + c.ingresosACuenta + c.pagosFraccionados

/-- [LIS 127.1] La suma de las retenciones, ingresos a cuenta y pagos fraccionados es superior al importe
de la cuota resultante de la autoliquidación. -/
def hayExcesoSobreLaCuota (c : PagosACuentaDelPeriodo) : Bool :=
  c.cuotaResultante < sumaDeLosPagosACuenta c

/-- [LIS 127.2] Exceso que la Administración devuelve de oficio: la suma de los pagos a cuenta menos la
cuota. Sin exceso —cuota igual o superior— no hay devolución. -/
def excesoADevolver (c : PagosACuentaDelPeriodo) : Centimos :=
  if hayExcesoSobreLaCuota c then sumaDeLosPagosACuenta c - c.cuotaResultante else 0

/-- Sociedad con 30.000 euros de retenciones, 5.000 de ingresos a cuenta, 10.000 de pagos fraccionados y
una cuota de 35.000. -/
def sociedadConExceso : PagosACuentaDelPeriodo :=
  { retenciones := euros 30000, ingresosACuenta := euros 5000, pagosFraccionados := euros 10000,
    cuotaResultante := euros 35000 }

/-- Sociedad con los mismos pagos a cuenta y una cuota de 45.000, exactamente igual a la suma de
aquéllos: el caso límite del precepto. -/
def sociedadSinExceso : PagosACuentaDelPeriodo :=
  { sociedadConExceso with cuotaResultante := euros 45000 }

example : excesoADevolver sociedadConExceso = euros 10000 := by decide
example : excesoADevolver sociedadSinExceso = 0 := by decide
example : hayExcesoSobreLaCuota sociedadConExceso = true := by decide
example : hayExcesoSobreLaCuota sociedadSinExceso = false := by decide

/-- [LIS 127.1] [LIS 127.2] Con la cuota exactamente igual a la suma de los pagos a cuenta no hay exceso:
ni liquidación provisional por esta vía ni devolución. -/
example : hayExcesoSobreLaCuota sociedadSinExceso = false ∧ excesoADevolver sociedadSinExceso = 0 := by
  decide

/-- [LIS 127.2] Sin exceso —cuota igual o superior a los pagos a cuenta— no hay devolución de oficio. -/
theorem sinExcesoNoHayDevolucion (c : PagosACuentaDelPeriodo)
    (h : sumaDeLosPagosACuenta c ≤ c.cuotaResultante) : excesoADevolver c = 0 := by
  have hproc : hayExcesoSobreLaCuota c = false := by
    simp [hayExcesoSobreLaCuota, Nat.not_lt.mpr h]
  simp [excesoADevolver, hproc]

/-- [LIS 127.2] Con exceso, la devolución es exactamente la diferencia entre los pagos a cuenta y la
cuota: no se devuelve más ni menos. -/
theorem conExcesoSeDevuelveLaDiferencia (c : PagosACuentaDelPeriodo)
    (h : c.cuotaResultante < sumaDeLosPagosACuenta c) :
    excesoADevolver c = sumaDeLosPagosACuenta c - c.cuotaResultante := by
  have hproc : hayExcesoSobreLaCuota c = true := by
    simpa [hayExcesoSobreLaCuota] using h
  simp [excesoADevolver, hproc]

/-- [LIS 127.1] Inicio del cómputo de los 6 meses: el término del plazo de presentación de la declaración
o, si se presentó fuera de plazo, la fecha de presentación. -/
def inicioDelPlazoDeDevolucion (presentadaEnPlazo : Bool) (finDelPlazoDePresentacion fechaDePresentacion :
    Fecha) : Fecha :=
  if presentadaEnPlazo then finDelPlazoDePresentacion else fechaDePresentacion

/-- [LIS 127.1] Fin del plazo de 6 meses para practicar la liquidación provisional y ordenar la
devolución. -/
def finDelPlazoDeDevolucion (presentadaEnPlazo : Bool) (finDelPlazoDePresentacion fechaDePresentacion :
    Fecha) : Fecha :=
  sumarMeses (inicioDelPlazoDeDevolucion presentadaEnPlazo finDelPlazoDePresentacion fechaDePresentacion) 6

example : finDelPlazoDeDevolucion true ⟨2027, 7, 25⟩ ⟨2027, 11, 4⟩ = ⟨2028, 1, 25⟩ := by decide
example : finDelPlazoDeDevolucion false ⟨2027, 7, 25⟩ ⟨2027, 11, 4⟩ = ⟨2028, 5, 4⟩ := by decide

/-- [LIS 127.1] La declaración presentada en plazo hace correr los 6 meses desde el término del plazo de
presentación. -/
theorem enPlazoElPlazoCorreDesdeElFinDelPlazoDeDeclaracion (finDelPlazoDePresentacion f : Fecha) :
    inicioDelPlazoDeDevolucion true finDelPlazoDePresentacion f = finDelPlazoDePresentacion := by
  simp [inicioDelPlazoDeDevolucion]

/-- [LIS 127.1] La declaración presentada fuera de plazo hace correr los 6 meses desde la fecha de su
presentación, y no desde el término del plazo. -/
theorem laPresentacionTardiaDesplazaElComputo (finDelPlazoDePresentacion f : Fecha)
    (h : f ≠ finDelPlazoDePresentacion) :
    inicioDelPlazoDeDevolucion false finDelPlazoDePresentacion f ≠ finDelPlazoDePresentacion := by
  simp [inicioDelPlazoDeDevolucion, h]

/-- [LIS 127.1] Presentada fuera de plazo, el cómputo arranca en la fecha de presentación. -/
theorem elComputoTardioArrancaEnLaPresentacion (finDelPlazoDePresentacion f : Fecha) :
    inicioDelPlazoDeDevolucion false finDelPlazoDePresentacion f = f := by
  simp [inicioDelPlazoDeDevolucion]

/-- [LIS 127.3] Si la liquidación provisional no se practica en el plazo, la Administración devuelve de
oficio el exceso sobre la cuota autoliquidada. -/
def procedeDevolverSinLiquidacion (liquidacionProvisionalPracticada : Bool)
    (c : PagosACuentaDelPeriodo) : Bool :=
  !liquidacionProvisionalPracticada && hayExcesoSobreLaCuota c

/-- [LIS 127.3] Cuando la liquidación provisional se ha practicado en plazo, la devolución va por el
apartado 2 y no por la falta de liquidación. -/
theorem conLiquidacionPracticadaNoJuegaElApartado3 (c : PagosACuentaDelPeriodo) :
    procedeDevolverSinLiquidacion true c = false := by
  simp [procedeDevolverSinLiquidacion]

/-- [LIS 127.4] Intereses de demora sobre la cantidad pendiente de devolución: proceden cuando ha
transcurrido el plazo del apartado 1 sin ordenarse el pago por causa no imputable al contribuyente. -/
def procedenLosInteresesDeDemora (plazoTranscurrido causaImputableAlContribuyente : Bool) : Bool :=
  plazoTranscurrido && !causaImputableAlContribuyente

example : procedenLosInteresesDeDemora true false = true := by decide
example : procedenLosInteresesDeDemora true true = false := by decide
example : procedenLosInteresesDeDemora false false = false := by decide

/-- [LIS 127.4] Si la demora es imputable al contribuyente, no hay intereses de demora a su favor. -/
theorem laCausaImputableAlContribuyenteExcluyeLosIntereses (plazoTranscurrido : Bool) :
    procedenLosInteresesDeDemora plazoTranscurrido true = false := by
  simp [procedenLosInteresesDeDemora]

/-- [LIS 127.5] El procedimiento de devolución es el de los arts. 124 a 127, ambos inclusive, de la Ley
58/2003, General Tributaria. -/
def articulosDeLaDevolucionDeLaLeyGeneralTributaria : List Nat := [124, 125, 126, 127]

/-- [LIS 127.5] La remisión comprende los cuatro artículos y son consecutivos: del 124 al 127. -/
theorem laRemisionComprendeCuatroArticulosConsecutivos :
    articulosDeLaDevolucionDeLaLeyGeneralTributaria.length = 4 ∧
      articulosDeLaDevolucionDeLaLeyGeneralTributaria = [124, 125, 126, 127] := by
  exact ⟨rfl, rfl⟩

/-! ## Capítulo V. Obligación de retener e ingresar a cuenta (arts. 128 y 129) -/

/-- [LIS 128.1] Sujetos obligados a retener o a efectuar ingresos a cuenta. -/
inductive SujetoObligadoARetener where
  /-- Las entidades que satisfagan o abonen rentas sujetas, incluidas las comunidades de bienes y las de
  propietarios. -/
  | entidadQueSatisfagaRentasSujetas
  /-- Las comunidades de bienes y las comunidades de propietarios. -/
  | comunidadDeBienesODePropietarios
  /-- Las personas físicas respecto de las rentas que satisfagan en el ejercicio de sus actividades
  económicas. -/
  | personaFisicaEnActividadEconomica
  /-- Las personas físicas no residentes que operen en España mediante establecimiento permanente. -/
  | personaFisicaNoResidenteConEstablecimientoPermanente
  /-- Las personas jurídicas no residentes que operen en España mediante establecimiento permanente. -/
  | personaJuridicaNoResidenteConEstablecimientoPermanente
  /-- Las demás entidades no residentes que operen en España mediante establecimiento permanente. -/
  | entidadNoResidenteConEstablecimientoPermanente
  /-- Las entidades aseguradoras domiciliadas en otro Estado miembro del Espacio Económico Europeo que
  operen en España en régimen de libre prestación de servicios. -/
  | aseguradoraDelEEEEnLibrePrestacion
  /-- El representante designado de la aseguradora del Espacio Económico Europeo conforme al art. 86.1 del
  Texto Refundido de la Ley de ordenación y supervisión de los seguros privados. -/
  | representanteDesignadoDeLaAseguradoraDelEEE
  deriving Repr, DecidableEq

/-- [LIS 128.1] Los sujetos obligados, en el orden de los párrafos del apartado 1. -/
def sujetosObligadosARetener : List SujetoObligadoARetener :=
  [.entidadQueSatisfagaRentasSujetas, .comunidadDeBienesODePropietarios, .personaFisicaEnActividadEconomica,
   .personaFisicaNoResidenteConEstablecimientoPermanente,
   .personaJuridicaNoResidenteConEstablecimientoPermanente, .entidadNoResidenteConEstablecimientoPermanente,
   .aseguradoraDelEEEEnLibrePrestacion, .representanteDesignadoDeLaAseguradoraDelEEE]

/-- [LIS 128.1] ¿Está el sujeto obligado a retener? El párrafo tercero tiene dos redacciones en el texto
consolidado: el criterio `laAseguradoraDelEEEesLaObligada` decide si la obligada es la aseguradora del
Espacio Económico Europeo o su representante designado. -/
def estaObligadoARetener (s : SujetoObligadoARetener) (c : Criterios := {}) : Bool :=
  match s, c.laAseguradoraDelEEEesLaObligada with
  | .aseguradoraDelEEEEnLibrePrestacion, true => true
  | .aseguradoraDelEEEEnLibrePrestacion, false => false
  | .representanteDesignadoDeLaAseguradoraDelEEE, true => false
  | .representanteDesignadoDeLaAseguradoraDelEEE, false => true
  | _, _ => true

example : estaObligadoARetener .entidadQueSatisfagaRentasSujetas = true := by decide
example : estaObligadoARetener .comunidadDeBienesODePropietarios = true := by decide
example : estaObligadoARetener .personaFisicaEnActividadEconomica = true := by decide
example : estaObligadoARetener .representanteDesignadoDeLaAseguradoraDelEEE = true := by decide
example : estaObligadoARetener .aseguradoraDelEEEEnLibrePrestacion = false := by decide
example : estaObligadoARetener .aseguradoraDelEEEEnLibrePrestacion
    { laAseguradoraDelEEEesLaObligada := true } = true := by decide

/-- [LIS 128.1] Las entidades, incluidas las comunidades de bienes y de propietarios, están obligadas a
retener cualesquiera que sean los criterios interpretativos. -/
theorem laEntidadYLaComunidadSiempreRetienen (c : Criterios) :
    estaObligadoARetener .entidadQueSatisfagaRentasSujetas c = true ∧
      estaObligadoARetener .comunidadDeBienesODePropietarios c = true := by
  exact ⟨rfl, rfl⟩

/-- [LIS 128.1] La obligación de la aseguradora del Espacio Económico Europeo y la de su representante
designado son excluyentes: con la redacción vigente retiene el representante. -/
theorem laAseguradoraYSuRepresentanteSonExcluyentes (c : Criterios) :
    estaObligadoARetener .aseguradoraDelEEEEnLibrePrestacion c =
      !estaObligadoARetener .representanteDesignadoDeLaAseguradoraDelEEE c := by
  cases h : c.laAseguradoraDelEEEesLaObligada <;> simp [estaObligadoARetener, h]

/-- [LIS 128.2] [LIS 128.3] Obligaciones formales del sujeto obligado a retener. -/
structure ObligacionesFormalesDelRetenedor where
  /-- Presenta declaración de las cantidades retenidas, o negativa si no practicó ninguna. -/
  presentaDeclaracionDeLasCantidadesRetenidas : Bool
  /-- Presenta el resumen anual de retenciones. -/
  presentaResumenAnual : Bool
  /-- Expide certificación acreditativa de la retención practicada o de otros pagos a cuenta. -/
  expideCertificacionAcreditativa : Bool
  deriving Repr, DecidableEq

/-- [LIS 128.2] [LIS 128.3] Cumple el sujeto obligado que hace las tres cosas. -/
def cumpleLasObligacionesFormales (o : ObligacionesFormalesDelRetenedor) : Bool :=
  o.presentaDeclaracionDeLasCantidadesRetenidas && o.presentaResumenAnual && o.expideCertificacionAcreditativa

/-- Retenedor que presenta la declaración, el resumen anual y la certificación. -/
def retenedorQueCumpleTodo : ObligacionesFormalesDelRetenedor :=
  { presentaDeclaracionDeLasCantidadesRetenidas := true, presentaResumenAnual := true,
    expideCertificacionAcreditativa := true }

/-- Retenedor que declara y certifica pero omite el resumen anual. -/
def retenedorQueOmiteElResumen : ObligacionesFormalesDelRetenedor :=
  { presentaDeclaracionDeLasCantidadesRetenidas := true, presentaResumenAnual := false,
    expideCertificacionAcreditativa := true }

/-- [LIS 128.2] Cuando no se ha practicado ninguna retención, el sujeto obligado presenta declaración
negativa: la falta de retenciones no le libera de declarar. -/
def procedeLaDeclaracionNegativa (sePracticaronRetenciones : Bool) : Bool :=
  !sePracticaronRetenciones

example : procedeLaDeclaracionNegativa false = true := by decide
example : procedeLaDeclaracionNegativa true = false := by decide
example : cumpleLasObligacionesFormales retenedorQueCumpleTodo = true := by decide
example : cumpleLasObligacionesFormales retenedorQueOmiteElResumen = false := by decide

/-- [LIS 128.2] Sin retenciones practicadas procede la declaración negativa, no la abstención. -/
theorem sinRetencionesSeDeclaraNegativamente : procedeLaDeclaracionNegativa false = true := by decide

/-- [LIS 128.3] La certificación acreditativa es una obligación propia y distinta de la declaración: quien
declara y no certifica incumple. -/
theorem laCertificacionEsUnaObligacionPropia {o : ObligacionesFormalesDelRetenedor}
    (h : o.expideCertificacionAcreditativa = false) : cumpleLasObligacionesFormales o = false := by
  simp [cumpleLasObligacionesFormales, h]

/-- [LIS 128.4] Supuestos en que no se practica retención, además de los que establezca el reglamento. -/
inductive RentaExceptuadaDeRetencion where
  /-- Letra a): rentas obtenidas por las entidades del art. 9.1. -/
  | rentaDeEntidadDelArt9_1
  /-- Letra b): dividendos o participaciones en beneficios repartidos por agrupaciones de interés económico
  y por uniones temporales de empresas que correspondan a socios que soportan la imputación. -/
  | dividendosDeAgrupacionesYUnionesTemporales
  /-- Letra c): dividendos o participaciones en beneficios, intereses y otras rentas entre sociedades de un
  grupo que tribute en el régimen de consolidación fiscal. -/
  | rentasIntragrupoEnConsolidacionFiscal
  /-- Letra d): dividendos o participaciones en beneficios a que se refiere el art. 21.1. -/
  | dividendosDelArt21_1
  /-- Letra e): rentas obtenidas por el cambio de activos en que están invertidas las provisiones de los
  seguros de vida en los que el tomador asume el riesgo de la inversión. -/
  | cambioDeActivosDeSegurosDeVidaConRiesgoDelTomador
  /-- Letra f): premios de loterías y apuestas que, por su cuantía, estén exentos del gravamen especial de
  la disposición adicional trigésima tercera de la Ley 35/2006. -/
  | premiosDeLoteriaExentos
  deriving Repr, DecidableEq

/-- [LIS 128.4] Los seis supuestos del apartado 4, en el orden de sus letras. -/
def supuestosSinRetencion : List RentaExceptuadaDeRetencion :=
  [.rentaDeEntidadDelArt9_1, .dividendosDeAgrupacionesYUnionesTemporales, .rentasIntragrupoEnConsolidacionFiscal,
   .dividendosDelArt21_1, .cambioDeActivosDeSegurosDeVidaConRiesgoDelTomador, .premiosDeLoteriaExentos]

/-- [LIS 128.4] En los seis supuestos del apartado 4 no se practica retención. -/
def noSePracticaRetencion : RentaExceptuadaDeRetencion → Bool := fun _ => true

/-- [LIS 128.4] Los seis supuestos están todos ellos excluidos de retención. -/
theorem losSeisSupuestosExcluyenLaRetencion (r : RentaExceptuadaDeRetencion) :
    r ∈ supuestosSinRetencion ∧ noSePracticaRetencion r = true := by
  cases r <;> exact ⟨by decide, rfl⟩

/-- [LIS 128.4] La lista de supuestos tiene exactamente seis entradas. -/
theorem losSupuestosSinRetencionSonSeis : supuestosSinRetencion.length = 6 := by decide

/-- [LIS 128] Renta satisfecha o abonada, con el dato de si está sujeta al Impuesto y de si concurre algún
supuesto de exclusión de la retención. -/
structure RentaSatisfecha where
  /-- La renta está sujeta al Impuesto sobre Sociedades. -/
  sujetaAlImpuesto : Bool
  /-- Supuesto de exclusión de la retención que concurre, si alguno. -/
  exclusion : Option RentaExceptuadaDeRetencion
  deriving Repr, DecidableEq

/-- [LIS 128.1] [LIS 128.4] Procede retener cuando la renta está sujeta y no concurre ningún supuesto de
exclusión. -/
def procedeRetener (r : RentaSatisfecha) : Bool :=
  r.sujetaAlImpuesto && r.exclusion.isNone

/-- Renta sujeta satisfecha a una entidad del art. 9.1. -/
def rentaAEntidadTotalmenteExenta : RentaSatisfecha :=
  { sujetaAlImpuesto := true, exclusion := some .rentaDeEntidadDelArt9_1 }

example : procedeRetener { sujetaAlImpuesto := true, exclusion := none } = true := by decide
example : procedeRetener rentaAEntidadTotalmenteExenta = false := by decide
example : procedeRetener { sujetaAlImpuesto := false, exclusion := none } = false := by decide

/-- [LIS 128.4.a)] La renta satisfecha a una entidad del art. 9.1 no soporta retención aunque esté sujeta
al Impuesto. -/
theorem laRentaDeLaEntidadDelArt9_1NoSoportaRetencion :
    procedeRetener rentaAEntidadTotalmenteExenta = false := by decide

/-- [LIS 128.4] La exclusión opera por el supuesto que concurre, no por el importe: ninguna renta sujeta
con supuesto de exclusión soporta retención. -/
theorem laExclusionImpideLaRetencion (r : RentaSatisfecha) (re : RentaExceptuadaDeRetencion)
    (h : r.exclusion = some re) : procedeRetener r = false := by
  simp [procedeRetener, h]

/-- [LIS 128.5] Renta que se debe satisfacer en virtud de resolución judicial o administrativa. -/
structure RentaSatisfechaPorResolucion where
  /-- Cantidad íntegra que el pagador viene obligado a satisfacer. -/
  cantidadIntegra : Centimos
  /-- Cantidad que efectivamente llega al perceptor tras la resolución. -/
  cantidadSatisfechaAlPerceptor : Centimos
  deriving Repr, DecidableEq

/-- [LIS 128.5] La retención se practica sobre la cantidad íntegra que el pagador viene obligado a
satisfacer, no sobre lo que llega al perceptor. -/
def baseDeRetencionPorResolucion (r : RentaSatisfechaPorResolucion) : Centimos :=
  r.cantidadIntegra

/-- [LIS 128.5] Con resolución judicial o administrativa de por medio, la base de la retención sigue siendo
la cantidad íntegra: la resolución no reduce la base. -/
theorem laResolucionNoReduceLaBaseDeRetencion (r : RentaSatisfechaPorResolucion)
    (h : r.cantidadSatisfechaAlPerceptor < r.cantidadIntegra) :
    baseDeRetencionPorResolucion r ≠ r.cantidadSatisfechaAlPerceptor := by
  simp [baseDeRetencionPorResolucion, Nat.ne_of_gt h]

/-- [LIS 128.6] Clases de renta con porcentaje de retención propio. -/
inductive ClaseDeRentaConRetencion where
  /-- [LIS 128.6.a)] Con carácter general. -/
  | general
  /-- [LIS 128.6.a), párrafo segundo] Rentas del arrendamiento o subarrendamiento de inmuebles urbanos
  situados en Ceuta, Melilla o sus dependencias, obtenidas por entidades domiciliadas allí o que operen
  mediante establecimiento o sucursal. -/
  | arrendamientoEnCeutaOMelilla
  /-- [LIS 128.6.b)] Rentas procedentes de la cesión del derecho a la explotación de la imagen o del
  consentimiento o autorización para su utilización. -/
  | cesionDelDerechoALaImagen
  /-- [LIS 128.6.c)] Premios de loterías y apuestas sujetos y no exentos del gravamen especial de la
  disposición adicional trigésima tercera de la Ley 35/2006. -/
  | premiosDeLoteriaSujetosYNoExentos
  deriving Repr, DecidableEq

/-- [LIS 128.6.a)] Porcentaje de retención o ingreso a cuenta «con carácter general»: el 19 por ciento. -/
def porcentajeGeneralDeRetencion : PuntosBasicos := 1900

/-- [LIS 128.6] Porcentaje de retención o ingreso a cuenta: el general del 19 por ciento, la mitad del
general para los arrendamientos de Ceuta y Melilla —el texto dice que «dicho porcentaje se dividirá por
dos»—, el 24 por ciento de la cesión del derecho a la imagen y el 20 por ciento de los premios de
loterías sujetos y no exentos. -/
def porcentajeDeRetencion : ClaseDeRentaConRetencion → PuntosBasicos
  | .general => porcentajeGeneralDeRetencion
  | .arrendamientoEnCeutaOMelilla => porcentajeGeneralDeRetencion / 2
  | .cesionDelDerechoALaImagen => 2400
  | .premiosDeLoteriaSujetosYNoExentos => 2000

/-- [LIS 128.6] Porcentaje aplicable cuando el reglamento lo ha modificado; sin modificación, el legal. -/
def porcentajeAplicable (clase : ClaseDeRentaConRetencion) (modificacionReglamentaria : Option PuntosBasicos) :
    PuntosBasicos :=
  modificacionReglamentaria.getD (porcentajeDeRetencion clase)

/-- [LIS 128.1] Retención a practicar sobre la base de retención determinada reglamentariamente. -/
def retencionPracticada (clase : ClaseDeRentaConRetencion) (baseDeRetencion : Centimos) : Centimos :=
  aplicarPuntosBasicos baseDeRetencion (porcentajeDeRetencion clase)

example : porcentajeDeRetencion .general = 1900 := by decide
example : porcentajeDeRetencion .arrendamientoEnCeutaOMelilla = 950 := by decide
example : porcentajeDeRetencion .cesionDelDerechoALaImagen = 2400 := by decide
example : porcentajeDeRetencion .premiosDeLoteriaSujetosYNoExentos = 2000 := by decide
example : retencionPracticada .general (euros 10000) = euros 1900 := by decide
example : retencionPracticada .cesionDelDerechoALaImagen (euros 10000) = euros 2400 := by decide
example : retencionPracticada .arrendamientoEnCeutaOMelilla (euros 10000) = euros 950 := by decide
example : retencionPracticada .premiosDeLoteriaSujetosYNoExentos (euros 10000) = euros 2000 := by decide

/-- [LIS 128.6.a)] El tipo general es del 19 por ciento. -/
theorem elTipoGeneralEsElDiecinuevePorCiento : porcentajeDeRetencion .general = 1900 := by decide

/-- [LIS 128.6.a)] En Ceuta y Melilla el porcentaje general se divide por dos: 19 entre 2 es 9,5 por
ciento. -/
theorem enCeutaYMelillaElTipoSeDividePorDos :
    2 * porcentajeDeRetencion .arrendamientoEnCeutaOMelilla = porcentajeDeRetencion .general := by decide

/-- [LIS 128.6.b)] La cesión del derecho a la explotación de la imagen soporta el 24 por ciento. -/
theorem laCesionDeImagenSoportaElVeinticuatroPorCiento :
    porcentajeDeRetencion .cesionDelDerechoALaImagen = 2400 := by decide

/-- [LIS 128.6.c)] Los premios de loterías sujetos y no exentos soportan el 20 por ciento. -/
theorem losPremiosSujetosSoportanElVeintePorCiento :
    porcentajeDeRetencion .premiosDeLoteriaSujetosYNoExentos = 2000 := by decide

/-- [LIS 128.6] Último párrafo: el reglamento puede modificar los porcentajes; sin modificación rige el
legal. -/
theorem sinModificacionReglamentariaRigeElTipoLegal (clase : ClaseDeRentaConRetencion) :
    porcentajeAplicable clase none = porcentajeDeRetencion clase := by
  simp [porcentajeAplicable]

/-- [LIS 128.6] Con modificación reglamentaria rige la del reglamento y no la legal. -/
theorem conModificacionReglamentariaNoRigeElTipoLegal (clase : ClaseDeRentaConRetencion) (pb : PuntosBasicos)
    (h : pb ≠ porcentajeDeRetencion clase) : porcentajeAplicable clase (some pb) ≠ porcentajeDeRetencion clase := by
  simp [porcentajeAplicable, h]

/-! ### Activos financieros y otros valores mobiliarios (art. 129) -/

/-- [LIS 129.1] Entidades obligadas a practicar retención o ingreso a cuenta en las transmisiones o
reembolsos de acciones o participaciones de instituciones de inversión colectiva. -/
inductive EntidadDeInversionColectiva where
  /-- La entidad gestora. -/
  | gestora
  /-- La entidad administradora. -/
  | administradora
  /-- La entidad depositaria. -/
  | depositaria
  /-- La entidad comercializadora. -/
  | comercializadora
  /-- Cualquier otra entidad encargada de las operaciones. -/
  | otraEncargadaDeLasOperaciones
  /-- El representante designado conforme al art. 55.7 y la disposición adicional segunda de la Ley 35/2003,
  que actúe en nombre de la gestora que opere en régimen de libre prestación de servicios. -/
  | representanteDesignadoDeLaGestora
  deriving Repr, DecidableEq

/-- [LIS 129.1] Las cinco clases de entidad y el representante designado, en el orden del apartado. -/
def entidadesQueRetienenEnLasInstitucionesDeInversionColectiva : List EntidadDeInversionColectiva :=
  [.gestora, .administradora, .depositaria, .comercializadora, .otraEncargadaDeLasOperaciones,
   .representanteDesignadoDeLaGestora]

/-- [LIS 129.1] Todas las entidades enumeradas están obligadas a practicar la retención o el ingreso a
cuenta, en los casos y en la forma que reglamentariamente se establezca. -/
def estaObligadaARetenerEnLasIIC : EntidadDeInversionColectiva → Bool := fun _ => true

/-- [LIS 129.1] Cualquiera de las entidades enumeradas queda obligada. -/
theorem lasEntidadesDeLasIICTodasObligadas (e : EntidadDeInversionColectiva) :
    e ∈ entidadesQueRetienenEnLasInstitucionesDeInversionColectiva ∧ estaObligadaARetenerEnLasIIC e = true := by
  cases e <;> exact ⟨by decide, rfl⟩

/-- [LIS 129.1] Pago a cuenta a cargo del transmitente de acciones o participaciones de instituciones de
inversión colectiva, con el límite del 20 por ciento de la renta obtenida. -/
def pagoACuentaDelTransmitente (rentaObtenida : Centimos) : Centimos :=
  aplicarPorcentaje rentaObtenida 20

example : pagoACuentaDelTransmitente (euros 1000) = euros 200 := by decide
example : pagoACuentaDelTransmitente 0 = 0 := by decide

/-- [LIS 129.1] El pago a cuenta a cargo del transmitente no excede de la renta obtenida: el límite del 20
por ciento lo mantiene por debajo. -/
theorem elPagoACuentaNoExcedeDeLaRenta (rentaObtenida : Centimos) :
    pagoACuentaDelTransmitente rentaObtenida ≤ rentaObtenida := by
  unfold pagoACuentaDelTransmitente
  exact aplicarPorcentaje_le_importe rentaObtenida 20 (by decide)

/-- [LIS 129.2] Casos de retención sobre los rendimientos implícitos del capital mobiliario. -/
inductive CasoDeRendimientoImplicito where
  /-- Letra a): rendimientos obtenidos en la transmisión o reembolso de activos financieros sobre los que
  reglamentariamente se hubiera establecido la obligación de retener. -/
  | activoConObligacionDeRetenerReglamentaria
  /-- Letra b): rendimientos de transmisiones relativas a operaciones no documentadas en títulos o
  encargadas a una institución financiera. -/
  | operacionNoDocumentadaOEncargadaAUnaInstitucionFinanciera
  /-- Letra c): los casos no recogidos en los párrafos anteriores. -/
  | ningunoDeLosAnteriores
  deriving Repr, DecidableEq

/-- [LIS 129.2] Quién practica la retención sobre los rendimientos implícitos. -/
inductive RetenedorDeRendimientosImplicitos where
  /-- La entidad emisora o las instituciones financieras encargadas de la operación. -/
  | entidadEmisoraOInstitucionesFinancierasEncargadas
  /-- El Banco, Caja o entidad que actúe por cuenta del transmitente. -/
  | bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  /-- El fedatario público que interviene en la operación. -/
  | fedatarioPublico
  deriving Repr, DecidableEq

/-- [LIS 129.2] Retenedor que corresponde a cada caso. La intervención del fedatario público es la solución
residual del precepto: sólo cuando no hay otro retenedor. -/
def retenedorDeLosRendimientosImplicitos :
    CasoDeRendimientoImplicito → RetenedorDeRendimientosImplicitos
  | .activoConObligacionDeRetenerReglamentaria => .entidadEmisoraOInstitucionesFinancierasEncargadas
  | .operacionNoDocumentadaOEncargadaAUnaInstitucionFinanciera =>
    .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  | .ningunoDeLosAnteriores => .fedatarioPublico

example : retenedorDeLosRendimientosImplicitos .activoConObligacionDeRetenerReglamentaria =
    .entidadEmisoraOInstitucionesFinancierasEncargadas := by decide
example : retenedorDeLosRendimientosImplicitos .operacionNoDocumentadaOEncargadaAUnaInstitucionFinanciera =
    .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente := by decide
example : retenedorDeLosRendimientosImplicitos .ningunoDeLosAnteriores = .fedatarioPublico := by decide

/-- [LIS 129.2.c)] La intervención del fedatario público es residual: cuando hay entidad emisora o
institución financiera encargada, no interviene como retenedor. -/
theorem elFedatarioSoloEsRetenedorEnElCasoResidual :
    retenedorDeLosRendimientosImplicitos .ningunoDeLosAnteriores = .fedatarioPublico ∧
      retenedorDeLosRendimientosImplicitos .activoConObligacionDeRetenerReglamentaria ≠ .fedatarioPublico := by
  exact ⟨rfl, by decide⟩

/-- [LIS 129.3] Para enajenar u obtener el reembolso de títulos con rendimientos implícitos hay que
acreditar la adquisición previa con intervención de fedatarios o instituciones financieras y el precio de
la operación. -/
def sePuedeEnajenarOReembolsar (acreditadaLaAdquisicionPrevia acreditadoElPrecio : Bool) : Bool :=
  acreditadaLaAdquisicionPrevia && acreditadoElPrecio

example : sePuedeEnajenarOReembolsar true true = true := by decide
example : sePuedeEnajenarOReembolsar true false = false := by decide

/-- [LIS 129.3] Sin acreditar la adquisición previa no se puede enajenar ni reembolsar, aunque conste el
precio. -/
theorem sinAcreditacionPreviaNoHayEnajenacion (acreditadoElPrecio : Bool) :
    sePuedeEnajenarOReembolsar false acreditadoElPrecio = false := by
  simp [sePuedeEnajenarOReembolsar]

/-- [LIS 129.3] El emisor o las instituciones financieras encargadas que no deban efectuar el reembolso al
tenedor constituyen la cantidad en depósito a disposición de la autoridad judicial. -/
def procedeElDepositoJudicial (debeEfectuarElReembolsoAlTenedor : Bool) : Bool :=
  !debeEfectuarElReembolsoAlTenedor

example : procedeElDepositoJudicial false = true := by decide
example : procedeElDepositoJudicial true = false := by decide

/-- [LIS 129.3] Cuando el reembolso corresponde al tenedor, no hay depósito judicial: los dos supuestos son
excluyentes. -/
theorem elDepositoJudicialEsElSupuestoInverso (b : Bool) : procedeElDepositoJudicial b = !b := by
  simp [procedeElDepositoJudicial]

/-- [LIS 129.4] Sujetos obligados a comunicar a la Administración tributaria las operaciones sobre efectos
públicos, valores y activos financieros. -/
inductive SujetoConObligacionDeInformar where
  /-- Los fedatarios públicos que intervengan o medien en las operaciones. -/
  | fedatarioPublico
  /-- Las entidades y establecimientos financieros de crédito. -/
  | entidadOEstablecimientoFinancieroDeCredito
  /-- Las sociedades y agencias de valores. -/
  | sociedadOAgenciaDeValores
  /-- Los demás intermediarios financieros. -/
  | otroIntermediarioFinanciero
  /-- Cualquier persona física o jurídica que se dedique con habitualidad a la intermediación y colocación
  de efectos públicos, valores u otros títulos de activos financieros, índices, futuros y opciones. -/
  | personaQueSeDedicaConHabitualidadALaIntermediacion
  /-- Las sociedades gestoras de instituciones de inversión colectiva. -/
  | sociedadGestoraDeInstitucionesDeInversionColectiva
  /-- Las entidades comercializadoras de instituciones de inversión colectiva. -/
  | entidadComercializadoraDeInstitucionesDeInversionColectiva
  deriving Repr, DecidableEq

/-- [LIS 129.4] Los siete sujetos del apartado, en el orden del precepto. -/
def sujetosQueDebenInformar : List SujetoConObligacionDeInformar :=
  [.fedatarioPublico, .entidadOEstablecimientoFinancieroDeCredito, .sociedadOAgenciaDeValores,
   .otroIntermediarioFinanciero, .personaQueSeDedicaConHabitualidadALaIntermediacion,
   .sociedadGestoraDeInstitucionesDeInversionColectiva, .entidadComercializadoraDeInstitucionesDeInversionColectiva]

/-- [LIS 129.4] Todos los sujetos enumerados están obligados a comunicar las operaciones. -/
def debeInformar : SujetoConObligacionDeInformar → Bool := fun _ => true

/-- [LIS 129.4] Los siete sujetos enumerados quedan obligados a informar. -/
theorem losSieteSujetosDebenInformar (s : SujetoConObligacionDeInformar) :
    s ∈ sujetosQueDebenInformar ∧ debeInformar s = true := by
  cases s <;> exact ⟨by decide, rfl⟩

/-- [LIS 129.4] Contenido mínimo de la comunicación: relación nominal de los sujetos intervinientes con
domicilio y número de identificación fiscal, clase y número de los efectos, precio y fecha. -/
structure ComunicacionDeLaOperacion where
  /-- Relación nominal de los sujetos intervinientes. -/
  relacionNominalDeSujetos : Bool
  /-- Domicilio de los intervinientes. -/
  domicilio : Bool
  /-- Número de identificación fiscal de los intervinientes. -/
  numeroDeIdentificacionFiscal : Bool
  /-- Clase y número de los efectos públicos, valores, títulos o activos. -/
  claseYNumero : Bool
  /-- Precio de la operación. -/
  precio : Bool
  /-- Fecha de la operación. -/
  fecha : Bool
  deriving Repr, DecidableEq

/-- [LIS 129.4] La comunicación es completa cuando reúne los seis datos del apartado. -/
def comunicacionCompleta (c : ComunicacionDeLaOperacion) : Bool :=
  c.relacionNominalDeSujetos && c.domicilio && c.numeroDeIdentificacionFiscal && c.claseYNumero &&
    c.precio && c.fecha

/-- Comunicación con todos los datos del apartado. -/
def comunicacionCompletaDelApartado4 : ComunicacionDeLaOperacion :=
  { relacionNominalDeSujetos := true, domicilio := true, numeroDeIdentificacionFiscal := true,
    claseYNumero := true, precio := true, fecha := true }

example : comunicacionCompleta comunicacionCompletaDelApartado4 = true := by decide
example : comunicacionCompleta { comunicacionCompletaDelApartado4 with precio := false } = false := by decide
example : comunicacionCompleta { comunicacionCompletaDelApartado4 with fecha := false } = false := by decide

/-- [LIS 129.4] La comunicación que omite la fecha de la operación es incompleta. -/
theorem sinFechaLaComunicacionEsIncompleta {c : ComunicacionDeLaOperacion} (h : c.fecha = false) :
    comunicacionCompleta c = false := by
  simp [comunicacionCompleta, h]

/-- [LIS 129.4] Las obligaciones de información del apartado se entienden cumplidas, respecto de las
operaciones sometidas a retención, con la presentación de la relación de perceptores ajustada al modelo
oficial del resumen anual de retenciones. -/
def seEntiendeCumplidaConLaRelacionDePerceptores (sometidaARetencion : Bool) : Bool :=
  sometidaARetencion

example : seEntiendeCumplidaConLaRelacionDePerceptores true = true := by decide
example : seEntiendeCumplidaConLaRelacionDePerceptores false = false := by decide

/-- [LIS 129.4] Fuera de las operaciones sometidas a retención la relación de perceptores no sustituye la
comunicación: la facilidad del último párrafo se limita a aquéllas. -/
theorem laRelacionDePerceptoresNoSustituyeFueraDeLasRetenciones :
    seEntiendeCumplidaConLaRelacionDePerceptores false = false := by decide

/-- [LIS 129.5] Objetos cuya emisión de certificados, resguardos o documentos representativos debe
comunicarse. -/
inductive ObjetoDeLaCertificacion where
  /-- Metales u objetos preciosos. -/
  | metalesUObjetosPreciosos
  /-- Timbres de valor filatélico. -/
  | timbresDeValorFilatelico
  /-- Piezas de valor numismático. -/
  | piezasDeValorNumismatico
  deriving Repr, DecidableEq

/-- [LIS 129.5] Debe comunicarse la emisión de certificados, resguardos o documentos representativos de los
tres objetos, siempre que quien los emite se dedique con habitualidad a la promoción de la inversión en
dichos valores. -/
def debeComunicarseLaEmision (o : ObjetoDeLaCertificacion)
    (seDedicaConHabitualidadALaPromocion : Bool) : Bool :=
  match o with
  | _ => seDedicaConHabitualidadALaPromocion

example : debeComunicarseLaEmision .metalesUObjetosPreciosos true = true := by decide
example : debeComunicarseLaEmision .piezasDeValorNumismatico true = true := by decide
example : debeComunicarseLaEmision .timbresDeValorFilatelico false = false := by decide

/-- [LIS 129.5] El hecho de dedicarse con habitualidad a la promoción es lo que activa el deber: el objeto
es indiferente entre los tres. -/
theorem laDedicacionHabitualActivaElDeber (o : ObjetoDeLaCertificacion) :
    debeComunicarseLaEmision o true = true := by
  cases o <;> rfl

/-- [LIS 129.6] Lo dispuesto en los apartados 2 y 3 se aplica también a la obligación de retener o ingresar
a cuenta que se establezca reglamentariamente respecto de las transmisiones de activos financieros de
rendimiento explícito. -/
def seAplicaALosActivosDeRendimientoExplicito (obligacionEstablecidaReglamentariamente : Bool) : Bool :=
  obligacionEstablecidaReglamentariamente

example : seAplicaALosActivosDeRendimientoExplicito true = true := by decide
example : seAplicaALosActivosDeRendimientoExplicito false = false := by decide

/-- [LIS 129.6] La extensión depende de que el reglamento establezca la obligación de retener: sin ella no
hay nada que aplicar. -/
theorem sinObligacionReglamentariaNoHayExtension :
    seAplicaALosActivosDeRendimientoExplicito false = false := by decide

/-! ## Capítulo VI. Conversión de activos por impuesto diferido en crédito exigible frente a la
Administración tributaria (art. 130 y disposición adicional decimotercera) -/

/-- [LIS 130.1] [LIS 130.2] Clases de activo por impuesto diferido a que se refiere el artículo. -/
inductive ClaseDeActivoPorImpuestoDiferido where
  /-- [LIS 130.1] Activos por impuesto diferido correspondientes a dotaciones por deterioro de los créditos
  u otros activos derivadas de las posibles insolvencias de los deudores no vinculados, no adeudados con
  entidades de derecho público y cuya deducibilidad no se produzca por aplicación del art. 13.1.a). -/
  | deterioroDeCreditosPorPosiblesInsolvencias
  /-- [LIS 130.1] Activos derivados de la aplicación de los apartados 1 y 2 del art. 14, correspondientes a
  dotaciones o aportaciones a sistemas de previsión social y, en su caso, prejubilación. -/
  | previsionSocialYPrejubilacion
  /-- [LIS 130.2, párrafo tercero] Activos por el derecho a compensar bases imponibles negativas en
  ejercicios posteriores. -/
  | baseImponibleNegativa
  deriving Repr, DecidableEq

/-- [LIS 130.1] Activo por impuesto diferido con los datos de que depende su conversión. -/
structure ActivoPorImpuestoDiferido where
  /-- Clase de activo. -/
  clase : ClaseDeActivoPorImpuestoDiferido
  /-- Importe del activo. -/
  importe : Centimos
  /-- El deudor está vinculado con el contribuyente. -/
  deudorVinculadoConElContribuyente : Bool
  /-- La deuda está adeudada con entidades de derecho público. -/
  adeudadaConEntidadesDeDerechoPublico : Bool
  /-- La deducibilidad se produce por aplicación del art. 13.1.a). -/
  deduciblePorElArt13_1a : Bool
  /-- El activo es consecuencia de integrar en la base imponible las dotaciones por deterioro o las
  aportaciones a sistemas de previsión social. -/
  consecuenciaDeIntegrarDotaciones : Bool
  deriving Repr, DecidableEq

/-- [LIS 130.1] [LIS 130.2] ¿Es convertible el activo? El deterioro de créditos exige que el deudor no esté
vinculado, que la deuda no sea con entidades de derecho público y que no sea deducible por el art. 13.1.a);
la base imponible negativa sólo se convierte si es consecuencia de integrar las dotaciones. -/
def esConvertible (a : ActivoPorImpuestoDiferido) : Bool :=
  match a.clase with
  | .deterioroDeCreditosPorPosiblesInsolvencias =>
    !a.deudorVinculadoConElContribuyente && !a.adeudadaConEntidadesDeDerechoPublico &&
      !a.deduciblePorElArt13_1a
  | .previsionSocialYPrejubilacion => true
  | .baseImponibleNegativa => a.consecuenciaDeIntegrarDotaciones

/-- Deterioro de un crédito frente a un deudor no vinculado, no adeudado con entidades de derecho público y
no deducible por el art. 13.1.a): es convertible. -/
def deterioroConvertibleDeDiezMil : ActivoPorImpuestoDiferido :=
  { clase := .deterioroDeCreditosPorPosiblesInsolvencias, importe := euros 10000,
    deudorVinculadoConElContribuyente := false, adeudadaConEntidadesDeDerechoPublico := false,
    deduciblePorElArt13_1a := false, consecuenciaDeIntegrarDotaciones := false }

/-- Activo por base imponible negativa que es consecuencia de integrar las dotaciones. -/
def binConsecuenciaDeDotaciones : ActivoPorImpuestoDiferido :=
  { deterioroConvertibleDeDiezMil with
    clase := .baseImponibleNegativa
    consecuenciaDeIntegrarDotaciones := true }

/-- Deterioro del mismo importe frente a un deudor vinculado. -/
def deterioroDeDeudorVinculado : ActivoPorImpuestoDiferido :=
  { deterioroConvertibleDeDiezMil with deudorVinculadoConElContribuyente := true }

example : esConvertible deterioroConvertibleDeDiezMil = true := by decide
example : esConvertible deterioroDeDeudorVinculado = false := by decide
example : esConvertible { deterioroConvertibleDeDiezMil with adeudadaConEntidadesDeDerechoPublico := true } =
    false := by decide
example : esConvertible { deterioroConvertibleDeDiezMil with deduciblePorElArt13_1a := true } = false := by
  decide
example : esConvertible { deterioroConvertibleDeDiezMil with clase := .previsionSocialYPrejubilacion } =
    true := by decide
example : esConvertible { deterioroConvertibleDeDiezMil with clase := .baseImponibleNegativa } = false := by
  decide
example : esConvertible binConsecuenciaDeDotaciones = true := by decide

/-- [LIS 130.1] La conversión del deterioro exige que el deudor no esté vinculado con el contribuyente. -/
theorem elDeterioroDeDeudorVinculadoNoSeConvierte {a : ActivoPorImpuestoDiferido}
    (hclase : a.clase = .deterioroDeCreditosPorPosiblesInsolvencias)
    (h : a.deudorVinculadoConElContribuyente = true) : esConvertible a = false := by
  simp [esConvertible, hclase, h]

/-- [LIS 130.1] La conversión del deterioro exige que no se trate de una deuda con entidades de derecho
público. -/
theorem elDeterioroFrenteAlSectorPublicoNoSeConvierte {a : ActivoPorImpuestoDiferido}
    (hclase : a.clase = .deterioroDeCreditosPorPosiblesInsolvencias)
    (h : a.adeudadaConEntidadesDeDerechoPublico = true) : esConvertible a = false := by
  simp [esConvertible, hclase, h]

/-- [LIS 130.1] La conversión del deterioro exige que la deducibilidad no venga del art. 13.1.a). -/
theorem elDeterioroDeduciblePorElArt13_1aNoSeConvierte {a : ActivoPorImpuestoDiferido}
    (hclase : a.clase = .deterioroDeCreditosPorPosiblesInsolvencias) (h : a.deduciblePorElArt13_1a = true) :
    esConvertible a = false := by
  simp [esConvertible, hclase, h]

/-- [LIS 130.2, párrafo tercero] La base imponible negativa se convierte cuando es consecuencia de integrar
en la base las dotaciones por deterioro o las aportaciones a sistemas de previsión social. -/
theorem laBaseImponibleNegativaSeConvierteSiVienedeLasDotaciones {a : ActivoPorImpuestoDiferido}
    (hclase : a.clase = .baseImponibleNegativa) (h : a.consecuenciaDeIntegrarDotaciones = true) :
    esConvertible a = true := by
  simp [esConvertible, hclase, h]

/-- [LIS 130.1] Importe de los activos convertibles de una lista. -/
def importeDeLosActivosConvertibles (activos : List ActivoPorImpuestoDiferido) : Centimos :=
  sumaCentimos ((activos.filter esConvertible).map (fun a => a.importe))

example : importeDeLosActivosConvertibles [deterioroConvertibleDeDiezMil, deterioroDeDeudorVinculado] =
    euros 10000 := by decide

/-- [LIS 130.1] Los activos no convertibles no suman: sólo cuentan los que cumplen las condiciones del
apartado 1. -/
theorem losNoConvertiblesNoSuman (activos : List ActivoPorImpuestoDiferido)
    (a : ActivoPorImpuestoDiferido) (h : esConvertible a = false) :
    importeDeLosActivosConvertibles (a :: activos) = importeDeLosActivosConvertibles activos := by
  simp [importeDeLosActivosConvertibles, h]

/-- [LIS 130.1] Importe del crédito exigible: la cuota líquida positiva del período de generación, sin
superar el importe de los activos por impuesto diferido que pueden convertirse. -/
def importeDelCredito (cuotaLiquidaPositiva activosDelPeriodo activosDeOtrosPeriodos : Centimos) : Centimos :=
  minCentimos cuotaLiquidaPositiva (activosDelPeriodo + activosDeOtrosPeriodos)

/-- [LIS 130.1] El crédito no puede exceder de la cuota líquida positiva del período de generación. -/
theorem elCreditoNoExcedeDeLaCuotaLiquidaPositiva (cuotaLiquidaPositiva activosDelPeriodo
    activosDeOtrosPeriodos : Centimos) : importeDelCredito cuotaLiquidaPositiva activosDelPeriodo
      activosDeOtrosPeriodos ≤ cuotaLiquidaPositiva := by
  unfold importeDelCredito
  exact minCentimos_le_izq _ _

/-- El mínimo de un importe con cero es cero. -/
theorem minCentimos_cero_izquierda (x : Centimos) : minCentimos 0 x = 0 := by
  unfold minCentimos
  rw [ite_eq_left (Nat.zero_le x)]

/-- El mínimo de un importe con cero es cero, también cuando el cero va a la derecha. -/
theorem minCentimos_cero_derecha (x : Centimos) : minCentimos x 0 = 0 := by
  unfold minCentimos
  split
  · next h => exact Nat.le_zero.mp h
  · rfl

/-- [LIS 130.1] Sin cuota líquida positiva no hay crédito exigible, por muchos activos que haya. -/
theorem sinCuotaLiquidaPositivaNoHayCredito (activosDelPeriodo activosDeOtrosPeriodos : Centimos) :
    importeDelCredito 0 activosDelPeriodo activosDeOtrosPeriodos = 0 := by
  unfold importeDelCredito
  exact minCentimos_cero_izquierda _

/-- [LIS 130.1] Tampoco hay crédito si no hay activos que convertir, aunque la cuota líquida sea positiva. -/
theorem sinActivosNoHayCredito (cuotaLiquidaPositiva : Centimos) :
    importeDelCredito cuotaLiquidaPositiva 0 0 = 0 := by
  unfold importeDelCredito
  rw [Nat.add_zero]
  exact minCentimos_cero_derecha _

/-- [LIS 130.1, párrafo segundo] Exceso de la cuota líquida positiva sobre los activos generados en el mismo
período, que puede hacerse valer respecto de activos de la misma naturaleza generados en períodos
anteriores o en los dos períodos impositivos posteriores. -/
def importeDelExceso (cuotaLiquidaPositiva activosDelPeriodo activosDeOtrosPeriodos : Centimos) : Centimos :=
  minCentimos (restarTruncado cuotaLiquidaPositiva activosDelPeriodo) activosDeOtrosPeriodos

/-- [LIS 130.1, párrafo segundo] El exceso no puede superar lo que queda de la cuota líquida positiva una vez
descontados los activos del propio período. -/
theorem elExcesoNoExcedeDeLoQueQuedaDeLaCuota (cuotaLiquidaPositiva activosDelPeriodo
    activosDeOtrosPeriodos : Centimos) :
    importeDelExceso cuotaLiquidaPositiva activosDelPeriodo activosDeOtrosPeriodos ≤
      restarTruncado cuotaLiquidaPositiva activosDelPeriodo := by
  unfold importeDelExceso
  exact minCentimos_le_izq _ _

/-- [LIS 130.1, párrafo segundo] Si la cuota líquida positiva no supera los activos generados en el mismo
período, no hay exceso que hacer valer sobre otros períodos. -/
theorem sinExcesoNoHayDerechoSobreOtrosPeriodos (activosDelPeriodo activosDeOtrosPeriodos : Centimos) :
    importeDelExceso activosDelPeriodo activosDelPeriodo activosDeOtrosPeriodos = 0 := by
  unfold importeDelExceso restarTruncado
  rw [Nat.sub_self]
  exact minCentimos_cero_izquierda _

/-- [LIS 130.1, párrafo segundo] Los dos períodos impositivos posteriores en que pueden haberse generado los
activos a que se extiende el derecho. -/
def periodosPosterioresDelExceso : Nat := 2

/-- [LIS 130.1, párrafo segundo] ¿Cae el período de conversión dentro de los dos períodos impositivos
posteriores al de generación del activo? -/
def dentroDeLosDosPeriodosPosteriores (periodoDeGeneracion periodoDeConversion : Nat) : Bool :=
  decide (periodoDeGeneracion < periodoDeConversion ∧
    periodoDeConversion ≤ periodoDeGeneracion + periodosPosterioresDelExceso)

example : dentroDeLosDosPeriodosPosteriores 2024 2025 = true := by decide
example : dentroDeLosDosPeriodosPosteriores 2024 2026 = true := by decide
example : dentroDeLosDosPeriodosPosteriores 2024 2027 = false := by decide
example : dentroDeLosDosPeriodosPosteriores 2024 2024 = false := by decide

/-- [LIS 130.1, párrafo segundo] Al tercer período impositivo posterior ya no alcanza el derecho sobre los
activos generados antes. -/
theorem alTercerPeriodoPosteriorYaNoAlcanza :
    dentroDeLosDosPeriodosPosteriores 2024 2027 = false := by decide

/-- [LIS 130.2] Circunstancias que hacen surgir el derecho a la conversión. -/
inductive CircunstanciaDelApartado2 where
  /-- [LIS 130.2.a)] Que el contribuyente registre pérdidas contables en sus cuentas anuales, auditadas y
  aprobadas por el órgano correspondiente. -/
  | perdidasContables
  /-- [LIS 130.2.b)] Que la entidad sea objeto de liquidación o insolvencia judicialmente declarada. -/
  | liquidacionOInsolvenciaJudicialmenteDeclarada
  deriving Repr, DecidableEq

/-- [LIS 130.1] [LIS 130.2] El derecho nace con cualquiera de las circunstancias del apartado 2: el precepto las
enumera como alternativas. -/
def hayDerechoALaConversion (circunstancias : List CircunstanciaDelApartado2) : Bool :=
  !circunstancias.isEmpty

example : hayDerechoALaConversion [.perdidasContables] = true := by decide
example : hayDerechoALaConversion [.liquidacionOInsolvenciaJudicialmenteDeclarada] = true := by decide
example : hayDerechoALaConversion [] = false := by decide

/-- [LIS 130.2] Sin ninguna de las dos circunstancias no hay derecho a la conversión, por muchos activos por
impuesto diferido que haya. -/
theorem sinCircunstanciaNoHayDerecho : hayDerechoALaConversion [] = false := by decide

/-- [LIS 130.2.a)] Porcentaje de los activos objeto de conversión cuando hay pérdidas contables: el que
representan las pérdidas del ejercicio respecto de la suma de capital y reservas. Si no hay capital ni
reservas no hay porcentaje que aplicar. -/
def porcentajeDeConversion (perdidasContables capitalYReservas : Centimos) (c : Criterios := {}) :
    PuntosBasicos :=
  if capitalYReservas = 0 then 0
  else
    let pb := perdidasContables * 10000 / capitalYReservas
    if c.porcentajeDePerdidasSeLimitaAl100 then (if 10000 < pb then 10000 else pb) else pb

/-- [LIS 130.2.a)] Importe de los activos por impuesto diferido objeto de conversión en el supuesto de
pérdidas contables: el total de aquéllos por el porcentaje que representan las pérdidas sobre capital y
reservas. -/
def importeObjetoDeConversion (totalDeActivos perdidasContables capitalYReservas : Centimos)
    (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos totalDeActivos (porcentajeDeConversion perdidasContables capitalYReservas c)

/-- [LIS 130.2] Importe de los activos que se convierten según la circunstancia que concurra: por el
porcentaje de pérdidas en el supuesto de la letra a) y por el total en el de la letra b). -/
def importeConvertibleSegunLaCircunstancia (circunstancia : CircunstanciaDelApartado2)
    (totalDeActivos perdidasContables capitalYReservas : Centimos) (c : Criterios := {}) : Centimos :=
  match circunstancia with
  | .perdidasContables => importeObjetoDeConversion totalDeActivos perdidasContables capitalYReservas c
  | .liquidacionOInsolvenciaJudicialmenteDeclarada => totalDeActivos

example : porcentajeDeConversion 50 200 = 2500 := by decide
example : importeObjetoDeConversion 100 50 200 = 25 := by decide
example : importeConvertibleSegunLaCircunstancia .liquidacionOInsolvenciaJudicialmenteDeclarada 100 50 200 =
    100 := by decide
example : porcentajeDeConversion 300 200 = 10000 := by decide
example : importeObjetoDeConversion 100 300 200 = 100 := by decide
example : importeObjetoDeConversion 100 300 200 { porcentajeDePerdidasSeLimitaAl100 := false } = 150 := by
  decide
example : porcentajeDeConversion 50 0 = 0 := by decide

/-- [LIS 130.2.a)] Con el tope adoptado, las pérdidas que superan el capital y las reservas no convierten
más activos que los existentes. -/
theorem conElTopeNoSeConvierteMasDeLoQueHay :
    importeObjetoDeConversion 100 300 200 ≤ 100 := by decide

/-- [LIS 130.2.a)] Sin el tope, las pérdidas que superan el capital y las reservas convierten más activos que
los que existen. -/
theorem sinElTopeSeConvierteMasDeLoQueHay :
    100 < importeObjetoDeConversion 100 300 200 { porcentajeDePerdidasSeLimitaAl100 := false } := by decide

/-- [LIS 130.2.b)] La liquidación o insolvencia judicialmente declarada convierte el total de los activos, sin
prorrateo por pérdidas. -/
theorem laLiquidacionConvierteElTotal (total perdidas capitalYReservas : Centimos) :
    importeConvertibleSegunLaCircunstancia .liquidacionOInsolvenciaJudicialmenteDeclarada total perdidas
      capitalYReservas = total := by
  simp [importeConvertibleSegunLaCircunstancia]

/-- [LIS 130.2.a)] Sin pérdidas contables no hay porcentaje que aplicar: no se convierte nada por esta vía. -/
theorem sinPerdidasNoSeConvierteNada (capitalYReservas : Centimos) :
    importeObjetoDeConversion 100 0 capitalYReservas = 0 := by
  simp [importeObjetoDeConversion, porcentajeDeConversion, aplicarPuntosBasicos]

/-- [LIS 130.3] Presentación de la autoliquidación del Impuesto sobre Sociedades. -/
structure PresentacionDeLaAutoliquidacion where
  /-- Período impositivo al que corresponde. -/
  periodoImpositivo : Nat
  /-- La presentación es una autoliquidación del Impuesto. -/
  esAutoliquidacionDelImpuesto : Bool
  deriving Repr, DecidableEq

/-- [LIS 130.3] La conversión se produce en el momento de presentar la autoliquidación del período impositivo
en que se han producido las circunstancias del apartado 2. -/
def presentacionEnQueSeProduceLaConversion (periodoDelasCircunstancias : Nat) :
    PresentacionDeLaAutoliquidacion :=
  { periodoImpositivo := periodoDelasCircunstancias, esAutoliquidacionDelImpuesto := true }

/-- [LIS 130.3] La conversión se anuda a la autoliquidación del mismo período en que concurre la
circunstancia. -/
theorem laConversionVaConLaAutoliquidacionDeSuPeriodo (p : Nat) :
    (presentacionEnQueSeProduceLaConversion p).periodoImpositivo = p := rfl

/-- [LIS 130.4] Destinos posibles del crédito exigible. -/
inductive DestinoDelCredito where
  /-- Solicitar su abono a la Administración tributaria. -/
  | solicitarElAbono
  /-- Compensarlo con otras deudas de naturaleza tributaria de carácter estatal. -/
  | compensarConOtrasDeudasTributariasEstatales
  deriving Repr, DecidableEq

/-- [LIS 130.4] Las dos opciones del contribuyente, en el orden del apartado. -/
def opcionesDelCredito : List DestinoDelCredito :=
  [.solicitarElAbono, .compensarConOtrasDeudasTributariasEstatales]

/-- [LIS 130.4] Deuda con la que puede compensarse el crédito. -/
structure DeudaTributaria where
  /-- Es de naturaleza tributaria. -/
  naturalezaTributaria : Bool
  /-- Es de carácter estatal. -/
  caracterEstatal : Bool
  /-- La genera el propio contribuyente a partir del momento de la conversión. -/
  generadaAPartirDeLaConversion : Bool
  deriving Repr, DecidableEq

/-- [LIS 130.4] El crédito se compensa con deudas tributarias estatales que el contribuyente genere a partir
del momento de la conversión. -/
def esCompensableConElCredito (d : DeudaTributaria) : Bool :=
  d.naturalezaTributaria && d.caracterEstatal && d.generadaAPartirDeLaConversion

/-- Deuda estatal, tributaria y posterior a la conversión. -/
def deudaCompensable : DeudaTributaria :=
  { naturalezaTributaria := true, caracterEstatal := true, generadaAPartirDeLaConversion := true }

example : esCompensableConElCredito deudaCompensable = true := by decide
example : esCompensableConElCredito { deudaCompensable with caracterEstatal := false } = false := by decide
example : esCompensableConElCredito { deudaCompensable with naturalezaTributaria := false } = false := by decide
example : esCompensableConElCredito { deudaCompensable with generadaAPartirDeLaConversion := false } = false := by
  decide

/-- [LIS 130.4] Una deuda de otro carácter no sirve para compensar el crédito, aunque sea estatal y
posterior a la conversión. -/
theorem laDeudaNoTributariaNoSeCompensa {d : DeudaTributaria} (h : d.naturalezaTributaria = false) :
    esCompensableConElCredito d = false := by
  simp [esCompensableConElCredito, h]

/-- [LIS 130.4] Tampoco se compensa con deudas anteriores a la conversión. -/
theorem laDeudaAnteriorALaConversionNoSeCompensa {d : DeudaTributaria}
    (h : d.generadaAPartirDeLaConversion = false) : esCompensableConElCredito d = false := by
  simp [esCompensableConElCredito, h]

/-- [LIS 130.5] Último día del plazo de 18 años para canjear los activos por valores de Deuda Pública,
computado desde el último día del período impositivo en que se produce el registro contable. -/
def finDelPlazoDeCanje (ultimoDiaDelPeriodoDeRegistro : Fecha) : Fecha :=
  sumarAnios ultimoDiaDelPeriodoDeRegistro 18

/-- [LIS 130.5] ¿Ha transcurrido el plazo de 18 años para el canje por Deuda Pública? -/
def haTranscurridoElPlazoDeCanje (fechaDeSolicitud ultimoDiaDelPeriodoDeRegistro : Fecha) : Bool :=
  Fecha.esAnterior (finDelPlazoDeCanje ultimoDiaDelPeriodoDeRegistro) fechaDeSolicitud

example : finDelPlazoDeCanje ⟨2018, 12, 31⟩ = ⟨2036, 12, 31⟩ := by decide
example : haTranscurridoElPlazoDeCanje ⟨2036, 12, 31⟩ ⟨2018, 12, 31⟩ = false := by decide
example : haTranscurridoElPlazoDeCanje ⟨2037, 1, 1⟩ ⟨2018, 12, 31⟩ = true := by decide
example : finDelPlazoDeCanje ⟨2024, 2, 29⟩ = ⟨2042, 2, 28⟩ := by decide
example : haTranscurridoElPlazoDeCanje ⟨2042, 2, 28⟩ ⟨2024, 2, 29⟩ = false := by decide

/-- [LIS 130.5] El canje no cabe el mismo día en que se cumplen los 18 años: el plazo ha de estar
transcurrido. -/
theorem elCanjeNoCabeElMismoDiaDelVencimiento (registro : Fecha) :
    haTranscurridoElPlazoDeCanje (finDelPlazoDeCanje registro) registro = false := by
  simp [haTranscurridoElPlazoDeCanje, Fecha.esAnterior]

/-- [LIS 130.6] Información que debe incluirse en la declaración por este Impuesto cuando se aplica el
artículo. -/
structure InformacionDeActivosPorImpuestoDiferido where
  /-- Letra a): importe total de los activos de las clases del apartado 1. -/
  importeTotalDeLosActivosDelApartado1 : Bool
  /-- Letra b): importe total y año de generación de aquéllos respecto de los que se tiene el derecho,
  especificando los del segundo párrafo del apartado 1. -/
  importeYAnioDeLosQueTienenDerecho : Bool
  /-- Letra c): importe total y año de generación de aquéllos respecto de los que no se tiene el derecho. -/
  importeYAnioDeLosQueNoTienenDerecho : Bool
  deriving Repr, DecidableEq

/-- [LIS 130.6] La información es completa cuando incluye las tres letras. -/
def informacionCompleta (i : InformacionDeActivosPorImpuestoDiferido) : Bool :=
  i.importeTotalDeLosActivosDelApartado1 && i.importeYAnioDeLosQueTienenDerecho &&
    i.importeYAnioDeLosQueNoTienenDerecho

/-- Información con las tres letras del apartado 6. -/
def informacionCompletaDelApartado6 : InformacionDeActivosPorImpuestoDiferido :=
  { importeTotalDeLosActivosDelApartado1 := true, importeYAnioDeLosQueTienenDerecho := true,
    importeYAnioDeLosQueNoTienenDerecho := true }

example : informacionCompleta informacionCompletaDelApartado6 = true := by decide
example : informacionCompleta { informacionCompletaDelApartado6 with
    importeYAnioDeLosQueNoTienenDerecho := false } = false := by decide

/-- [LIS 130.6.c)] Omitir el importe y año de los activos respecto de los que no se tiene derecho hace
incompleta la información. -/
theorem sinLosActivosSinDerechoLaInformacionEsIncompleta {i : InformacionDeActivosPorImpuestoDiferido}
    (h : i.importeYAnioDeLosQueNoTienenDerecho = false) : informacionCompleta i = false := by
  simp [informacionCompleta, h]

/-- [LIS DA13.1] [LIS DA13.2] Activos por impuesto diferido a que se refiere el apartado 2 de la disposición
transitoria trigésima tercera, con los que se pretende tener el derecho del art. 130. -/
structure ActivoDeLaDisposicionTransitoriaTrigesimaTercera where
  /-- Importe total de dichos activos existente el último día del período impositivo. -/
  importeElUltimoDiaDelPeriodoImpositivo : Centimos
  /-- El contribuyente pretende tener el derecho del art. 130 respecto de dichos activos. -/
  pretendeElDerechoDelArt130 : Bool
  deriving Repr, DecidableEq

/-- [LIS DA13.1] La prestación patrimonial se debe cuando el contribuyente pretende el derecho del art. 130
respecto de los activos de la disposición transitoria trigésima tercera. -/
def sujetoALaPrestacionPatrimonial (a : ActivoDeLaDisposicionTransitoriaTrigesimaTercera) : Bool :=
  a.pretendeElDerechoDelArt130

/-- [LIS DA13.2] La prestación es el resultado de aplicar el 1,5 por ciento al importe total de dichos
activos existente el último día del período impositivo. -/
def prestacionPatrimonialPorConversion (importeElUltimoDiaDelPeriodoImpositivo : Centimos) : Centimos :=
  aplicarPuntosBasicos importeElUltimoDiaDelPeriodoImpositivo 150

/-- [LIS DA13.1] [LIS DA13.2] Prestación patrimonial debida: el 1,5 por ciento del importe de los activos si se
pretende el derecho y nada si no se pretende. -/
def prestacionPatrimonialDebida (a : ActivoDeLaDisposicionTransitoriaTrigesimaTercera) : Centimos :=
  if sujetoALaPrestacionPatrimonial a then
    prestacionPatrimonialPorConversion a.importeElUltimoDiaDelPeriodoImpositivo
  else 0

/-- Activos de la disposición transitoria trigésima tercera por 1.000.000 de euros respecto de los que se
pretende el derecho del art. 130. -/
def activosTransitoriosConDerecho : ActivoDeLaDisposicionTransitoriaTrigesimaTercera :=
  { importeElUltimoDiaDelPeriodoImpositivo := euros 1000000, pretendeElDerechoDelArt130 := true }

example : prestacionPatrimonialDebida activosTransitoriosConDerecho = euros 15000 := by decide
example : prestacionPatrimonialDebida { activosTransitoriosConDerecho with pretendeElDerechoDelArt130 := false } =
    0 := by decide

/-- [LIS DA13.2] La prestación es del 1,5 por ciento: un millón de euros de activos devenga 15.000 euros. -/
theorem laPrestacionEsDelUnoComaCincoPorCiento :
    prestacionPatrimonialDebida activosTransitoriosConDerecho = euros 15000 := by decide

/-- [LIS DA13.1] Sin pretender el derecho del art. 130 no se debe prestación patrimonial alguna. -/
theorem sinPretenderElDerechoNoHayPrestacion (a : ActivoDeLaDisposicionTransitoriaTrigesimaTercera)
    (h : a.pretendeElDerechoDelArt130 = false) : prestacionPatrimonialDebida a = 0 := by
  simp [prestacionPatrimonialDebida, sujetoALaPrestacionPatrimonial, h]

/-- [LIS DA13.3] La prestación se devenga el día de inicio del plazo voluntario de declaración por este
Impuesto, de modo que coincide con el comienzo del plazo del art. 124.1. -/
def devengoDeLaPrestacion (finDelPeriodoImpositivo : Fecha) : Fecha :=
  inicioDelPlazoDeDeclaracion finDelPeriodoImpositivo

/-- [LIS DA13.3] El devengo de la prestación coincide con el inicio del plazo voluntario de declaración. -/
theorem elDevengoCoincideConElInicioDelPlazo (finDelPeriodoImpositivo : Fecha) :
    devengoDeLaPrestacion finDelPeriodoImpositivo = inicioDelPlazoDeDeclaracion finDelPeriodoImpositivo := rfl

example : devengoDeLaPrestacion ⟨2026, 12, 31⟩ = ⟨2027, 7, 1⟩ := by decide
example : devengoDeLaPrestacion ⟨2026, 12, 31⟩ ≠ ⟨2027, 7, 25⟩ := by decide

/-- [LIS DA13.3] El plazo de ingreso de la prestación es el establecido para la autoliquidación e ingreso
del Impuesto: el mismo intervalo cerrado de fechas del art. 124.1. -/
def plazoDeIngresoDeLaPrestacion (finDelPeriodoImpositivo : Fecha) : Fecha × Fecha :=
  plazoDeDeclaracion finDelPeriodoImpositivo

/-- [LIS DA13.3] El plazo de ingreso de la prestación coincide, día a día, con el plazo de declaración del
Impuesto. -/
theorem elPlazoDeIngresoEsElDeLaAutoliquidacion (finDelPeriodoImpositivo : Fecha) :
    plazoDeIngresoDeLaPrestacion finDelPeriodoImpositivo = plazoDeDeclaracion finDelPeriodoImpositivo :=
  rfl

/-- [LIS DA13.3] La prestación se ingresa con la autoliquidación del Impuesto, no en un plazo propio: un
período impositivo que concluye el 31 de diciembre de 2026 da el mismo par de fechas, del 1 al 25 de
julio de 2027, para la declaración y para el ingreso de la prestación. -/
example : plazoDeIngresoDeLaPrestacion ⟨2026, 12, 31⟩ = (⟨2027, 7, 1⟩, ⟨2027, 7, 25⟩) := by decide

/-- [LIS DA13.3] El ingreso de la prestación está en plazo exactamente cuando lo está la declaración del
Impuesto: la prestación no tiene plazo propio. -/
theorem elIngresoDeLaPrestacionEstaEnPlazoCuandoLoEstaLaDeclaracion
    (finDelPeriodoImpositivo fechaDeIngreso : Fecha) :
    Fecha.enRango fechaDeIngreso (plazoDeIngresoDeLaPrestacion finDelPeriodoImpositivo).1
        (plazoDeIngresoDeLaPrestacion finDelPeriodoImpositivo).2
      = declaracionEnPlazo finDelPeriodoImpositivo fechaDeIngreso := by
  simp [plazoDeIngresoDeLaPrestacion, plazoDeDeclaracion, declaracionEnPlazo]

/-! ## Capítulo VII y Título IX. Facultades de la Administración y orden jurisdiccional (arts. 131 y 132) -/

/-- [LIS 131] Normas que la Administración tributaria aplica para determinar la base imponible: las del
art. 10.3. -/
inductive NormaDeValoracion where
  /-- Las normas previstas en el Código de Comercio. -/
  | codigoDeComercio
  /-- Las demás leyes relativas a la determinación del resultado contable. -/
  | demasLeyesRelativasAlResultadoContable
  /-- Las disposiciones que se dicten en desarrollo de las citadas normas. -/
  | disposicionesDeDesarrollo
  deriving Repr, DecidableEq

/-- [LIS 131] Las tres normas del art. 10.3, en su orden. -/
def normasDelApartado3DelArt10 : List NormaDeValoracion :=
  [.codigoDeComercio, .demasLeyesRelativasAlResultadoContable, .disposicionesDeDesarrollo]

/-- [LIS 131] Para determinar la base imponible se aplican las normas del art. 10.3 y sólo ésas. -/
def aplicaLaNorma (n : NormaDeValoracion) : Bool :=
  decide (n ∈ normasDelApartado3DelArt10)

/-- [LIS 131] Las tres normas del art. 10.3 son las que aplica la Administración. -/
theorem laAdministracionAplicaLasNormasDelArt10_3 (n : NormaDeValoracion) :
    aplicaLaNorma n = true := by
  cases n <;> rfl

/-- [LIS 131] Elementos que la Administración puede comprobar. -/
inductive ElementoComprobable where
  /-- La base imponible. -/
  | baseImponible
  /-- Las pérdidas contables determinantes de la conversión de activos por impuesto diferido. -/
  | perdidasContablesDeLaConversion
  /-- Las demás circunstancias determinantes de la conversión. -/
  | circunstanciasDeLaConversion
  /-- Los requisitos de las exenciones, deducciones e incentivos fiscales. -/
  | requisitosDeLosBeneficiosFiscales
  deriving Repr, DecidableEq

/-- [LIS 131] La Administración puede comprobar cualquiera de las circunstancias determinantes de la
conversión de activos por impuesto diferido, en particular las pérdidas contables. -/
def esComprobable : ElementoComprobable → Bool := fun _ => true

/-- [LIS 131] Todos los elementos enumerados son comprobables. -/
theorem todoElementoEsComprobable (e : ElementoComprobable) : esComprobable e = true := by
  cases e <;> rfl

/-- [LIS 131] Las pérdidas contables de la conversión se comprueban aunque las cuentas estén auditadas y
aprobadas: el art. 130.2.a) exige ese requisito y el art. 131 faculta expresamente la comprobación. -/
theorem lasPerdidasContablesSeCompruebanAunqueEstanAuditadas :
    esComprobable .perdidasContablesDeLaConversion = true := by decide

/-- [LIS 132] Vías de impugnación a las que puede acudirse frente a los actos de la Administración
tributaria en las cuestiones de esta Ley. -/
inductive ViaDeImpugnacion where
  /-- La vía económico-administrativa. -/
  | economicoAdministrativa
  /-- La jurisdicción contencioso-administrativa. -/
  | contenciosoAdministrativa
  /-- La jurisdicción civil. -/
  | civil
  /-- La jurisdicción penal. -/
  | penal
  deriving Repr, DecidableEq

/-- [LIS 132] La jurisdicción contencioso-administrativa es la única competente para dirimir las controversias
de hecho y derecho entre la Administración tributaria y los contribuyentes. -/
def esLaUnicaCompetente : ViaDeImpugnacion → Bool
  | .contenciosoAdministrativa => true
  | _ => false

/-- [LIS 132] La vía económico-administrativa es presupuesto de la contencioso-administrativa: hay que
agotarla antes. -/
def esViaPreviaObligatoria : ViaDeImpugnacion → Bool
  | .economicoAdministrativa => true
  | _ => false

/-- [LIS 132] ¿Cabe acudir a esa vía? La contencioso-administrativa, sólo agotada la
económico-administrativa; la económico-administrativa, siempre como paso previo; la civil y la penal, nunca. -/
def esViaAdmisible (via : ViaDeImpugnacion) (viaEconomicoAdministrativaAgotada : Bool) : Bool :=
  match via with
  | .contenciosoAdministrativa => viaEconomicoAdministrativaAgotada
  | .economicoAdministrativa => true
  | .civil => false
  | .penal => false

example : esLaUnicaCompetente .contenciosoAdministrativa = true := by decide
example : esLaUnicaCompetente .civil = false := by decide
example : esLaUnicaCompetente .penal = false := by decide
example : esLaUnicaCompetente .economicoAdministrativa = false := by decide
example : esViaAdmisible .contenciosoAdministrativa true = true := by decide
example : esViaAdmisible .contenciosoAdministrativa false = false := by decide
example : esViaAdmisible .civil true = false := by decide
example : esViaAdmisible .penal true = false := by decide

/-- [LIS 132] Agotada la vía económico-administrativa, la contencioso-administrativa es la única que puede
conocer del asunto. -/
theorem conLaViaAgotadaEsCompetenteYUnica :
    esViaAdmisible .contenciosoAdministrativa true = true ∧
      esLaUnicaCompetente .contenciosoAdministrativa = true := by
  exact ⟨rfl, rfl⟩

/-- [LIS 132] Sin agotar la vía económico-administrativa no cabe acudir a la jurisdicción
contencioso-administrativa. -/
theorem sinAgotarLaViaPreviaNoCabeLaContenciosa :
    esViaAdmisible .contenciosoAdministrativa false = false := by decide

/-- [LIS 132] La jurisdicción civil y la penal no son competentes en ninguna circunstancia: no basta con
agotar la vía económico-administrativa. -/
theorem lasJurisdiccionesCivilYPenalNuncaSonCompetentes (agotada : Bool) :
    esViaAdmisible .civil agotada = false ∧ esViaAdmisible .penal agotada = false := by
  exact ⟨rfl, rfl⟩

/-- [LIS 132] La vía económico-administrativa no es una jurisdicción: es el presupuesto previo de la
contencioso-administrativa. -/
theorem laViaEconomicoAdministrativaNoEsJurisdiccion :
    esLaUnicaCompetente .economicoAdministrativa = false ∧
      esViaPreviaObligatoria .economicoAdministrativa = true := by
  exact ⟨rfl, rfl⟩

/-! ## Propuestas para el núcleo -/

/-!
Tres vocabularios de este módulo los comparten varios títulos y deberían vivir fuera de él:

* `MetodoDeEstimacion` (arts. 10.2 y 123 LIS) es el `MetodoDeterminacion` del art. 50.2 de la Ley 58/2003,
  ya formalizado en `LGT/CuantificacionYDeuda`. Si un módulo futuro necesitara los dos a la vez, el sitio es
  `Nucleo/`.
* La aritmética de calendario (`bisiesto`, `diasDelMes`, `diaSiguiente`, `sumarDias`, `sumarMeses`,
  `sumarAnios`) completa la de `IS/Tipos` y es la misma que necesitan los plazos de la LGT; su sitio natural
  es `Nucleo/Calendario`, junto a `DentroDeMeses`.
* `ClaseDeExencion` repite el `ClaseDeExencion` y el `Sujeto` de `HechoImponibleYContribuyentes`. Este módulo
  sólo importa `IS/Tipos`, de modo que la reitera con la marca `-- ENLACE`; si se admite la dependencia entre
  módulos del título, basta con importar aquél y borrar la copia.
-/
