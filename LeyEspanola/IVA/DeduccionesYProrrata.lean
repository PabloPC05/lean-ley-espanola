import LeyEspanola.IVA.Tipos

/-!
# LIVA: Título VIII. Deducciones y devoluciones (arts. 92 a 119 bis)

Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido (LIVA). Texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (BOE-A-1992-28740), última actualización de 25 de noviembre de 2026,
líneas 4029-4786: el Título VIII completo (capítulos I, II y III).

El Título VIII del texto consolidado termina en el art. 119 bis: no existen arts. 119 ter ni 119
quater, de modo que lo que aquí se formaliza es el Título entero.

Se formaliza:
* los requisitos de la deducción: cuotas deducibles por su origen y por el uso de los bienes
  ([LIVA 92.Uno], [LIVA 92.Dos]); requisitos subjetivos —empresario o profesional con inicio de la
  actividad habitual, entregas ocasionales de medios de transporte nuevos, intención de afectación y
  mezcla de operaciones sujetas con las no sujetas del art. 7.8.º— ([LIVA 93.Uno], [LIVA 93.Dos],
  [LIVA 93.Cuatro], [LIVA 93.Cinco]); operaciones que originan el derecho, con el límite de los
  sujetos pasivos ocasionales y la prohibición de deducir por encima de la cuota legalmente
  correspondiente o antes del devengo ([LIVA 94.Uno], [LIVA 94.Dos], [LIVA 94.Tres]);
* las limitaciones del art. 95: afectación directa y exclusiva, los cinco supuestos del apartado dos
  con la excepción del alojamiento del personal de vigilancia y de los servicios económicos y
  socio-culturales, la afectación de los bienes de inversión con la **presunción del 50 % para
  automóviles de turismo, remolques, ciclomotores, motocicletas, vehículos mixtos y todo terreno y
  del 100 % en los seis supuestos de las letras a) a f)**, la regularización por grado de utilización
  y las cuotas de los bienes relacionados ([LIVA 95.Uno], [LIVA 95.Dos], [LIVA 95.Tres],
  [LIVA 95.Cuatro]);
* las exclusiones del art. 96: joyas y alhajas, alimentos, bebidas y tabaco, espectáculos, atenciones
  a clientes, asalariados o terceros —con las muestras gratuitas y los objetos publicitarios de
  escaso valor y los bienes destinados a entrega o cesión de uso— y los servicios de desplazamiento,
  hostelería y restauración, con las excepciones del apartado dos y la sujeción a la prorrata del
  apartado tres ([LIVA 96.Uno], [LIVA 96.Dos], [LIVA 96.Tres]);
* los requisitos formales del art. 97: los cinco documentos justificativos, la exigencia de todos los
  requisitos legales y reglamentarios —con la rectificación—, el límite de la cuota expresa y
  separadamente consignada y las adquisiciones en común ([LIVA 97.Uno], [LIVA 97.Dos], [LIVA 97.Tres],
  [LIVA 97.Cuatro]);
* el nacimiento y el ejercicio del derecho: los cuatro supuestos de nacimiento del art. 98, la
  deducción global por período de liquidación, el destino previsible con su rectificación y la
  excepción de la destrucción o pérdida justificada, el **plazo de caducidad de cuatro años** del
  art. 99.Tres, el momento en que las cuotas se entienden soportadas y la compensación del exceso con
  su opción por la devolución ([LIVA 98], [LIVA 99.Uno], [LIVA 99.Dos], [LIVA 99.Tres],
  [LIVA 99.Cuatro], [LIVA 99.Cinco]) y la caducidad del art. 100, incluida la regla de la
  controversia en vía administrativa o jurisdiccional ([LIVA 100]);
* los sectores diferenciados del art. 101 —grupo distinto de la CNAE y diferencia de **más de 50
  puntos porcentuales**, actividad accesoria del 15 %, uso común de adquisiciones, la regla del 50 %
  o un tercio para el régimen simplificado y la autorización de régimen común con su umbral del
  20 %— ([LIVA 101.Uno], [LIVA 101.Dos]);
* la regla de prorrata: cuándo procede y la deducción íntegra de los autoconsumos del art. 9.1.º.c) y
  d) ([LIVA 102.Uno], [LIVA 102.Dos]); las dos modalidades y la prorrata especial del art. 103 —por
  opción o cuando la general exceda en un 10 % o más ([LIVA 103.Uno], [LIVA 103.Dos]); la prorrata
  general del art. 104, con el cociente «operaciones con derecho / total operaciones», las seis
  exclusiones del apartado tres, el **redondeo por exceso a la unidad superior** del apartado dos y
  las reglas de importe de los apartados cuatro y cinco ([LIVA 104.Uno], [LIVA 104.Dos],
  [LIVA 104.Tres], [LIVA 104.Cuatro], [LIVA 104.Cinco]); el procedimiento del art. 105 —porcentaje
  provisional, prorrata definitiva y regularización en la última autoliquidación, interrupción de la
  actividad e imputación temporal— ([LIVA 104.Seis], [LIVA 105.Uno], [LIVA 105.Dos], [LIVA 105.Tres],
  [LIVA 105.Cuatro], [LIVA 105.Cinco], [LIVA 105.Seis]); y la prorrata especial del art. 106
  ([LIVA 106.Uno], [LIVA 106.Dos]);
* la regularización de bienes de inversión: los **cuatro años siguientes (cinco en total) para
  muebles y los nueve siguientes (diez en total) para terrenos y edificaciones**, el umbral de
  **más de diez puntos porcentuales**, la regla de la exclusividad en el año de adquisición, la
  subrogación del art. 7.1.º, la pérdida o inutilización definitiva y la liquidación en la última
  autoliquidación ([LIVA 107.Uno], [LIVA 107.Dos], [LIVA 107.Tres], [LIVA 107.Cuatro],
  [LIVA 107.Cinco], [LIVA 107.Seis], [LIVA 107.Siete]); el concepto de bien de inversión y sus cinco
  exclusiones, con el umbral de **quinientas mil pesetas (3.005,06 €)** ([LIVA 108.Uno],
  [LIVA 108.Dos]); la fórmula del art. 109 —deducción procedente, deducción efectuada y división por
  cinco o por diez— ([LIVA 109]); y la regularización única por entrega durante el período
  ([LIVA 110.Uno], [LIVA 110.Dos], [LIVA 110.Tres], [LIVA 110.Cuatro]);
* las deducciones anteriores al inicio de la actividad: los requisitos y el porcentaje propuesto,
  la devolución del art. 115, la exclusión del recargo de equivalencia, la renuncia sobrevenida al
  régimen especial agrario y la regla del 1 de julio ([LIVA 111.Uno], [LIVA 111.Dos], [LIVA 111.Tres],
  [LIVA 111.Cuatro], [LIVA 111.Cinco], [LIVA 111.Seis]); su regularización por el porcentaje
  definitivo de los cuatro primeros años ([LIVA 112.Uno], [LIVA 112.Dos], [LIVA 112.Tres]); la de los
  bienes de inversión adquiridos antes del inicio ([LIVA 113.Uno], [LIVA 113.Tres]); y la
  rectificación de deducciones ([LIVA 114.Uno], [LIVA 114.Dos]);
* las devoluciones: la devolución general con el saldo a 31 de diciembre y el plazo de seis meses de
  la Administración ([LIVA 115.Uno], [LIVA 115.Dos], [LIVA 115.Tres]); la devolución al término de
  cada período de liquidación con período mensual ([LIVA 116.Uno], [LIVA 116.Dos]); el régimen de
  viajeros ([LIVA 117.Uno], [LIVA 117.Dos], [LIVA 117.Tres]); la solicitud electrónica en la
  Comunidad ([LIVA 117 bis]); las garantías ([LIVA 118]); el régimen de devoluciones a empresarios no
  establecidos en el territorio de aplicación del impuesto —condiciones del apartado dos, umbral del
  apartado cuatro y períodos del apartado cinco— ([LIVA 119.Uno], [LIVA 119.Dos], [LIVA 119.Tres],
  [LIVA 119.Cuatro], [LIVA 119.Cinco], [LIVA 119.Seis], [LIVA 119.Siete]) y el de los establecidos
  fuera de la Comunidad, Canarias, Ceuta y Melilla, con representante y reciprocidad
  ([LIVA 119 bis.Uno], [LIVA 119 bis.Dos]).

No formalizado:
- [LIVA 93.Tres] no formalizado: remite el ejercicio del derecho a las normas de cada régimen
  especial del Título IX (arts. 120 a 163 bis), fuera del Título VIII que se formaliza aquí.
- [LIVA 96.Uno.2.º] no formalizado: el número 2.º está suprimido por el art. 6.8 de la Ley 55/1999 y
  el texto consolidado solo conserva la rúbrica «(Suprimido)», sin regla que formalizar.
- [LIVA 97.Uno.1.º] no formalizado en su parte reglamentaria: los requisitos de la factura son «los
  que se establezcan reglamentariamente» (RD 1619/2012), de modo que se modela el requisito de
  factura completa como condición booleana del documento.
- [LIVA 98.Dos] no formalizado: el apartado 2 está derogado por la disposición final 7.2 de la
  Ley 51/2007 y el texto consolidado solo conserva la rúbrica «(Derogado)».
- [LIVA 99.Tres] no formalizado en su parte concursal: los párrafos sobre la declaración de concurso
  y la administración concursal se remiten al art. 86.3 de la Ley Concursal; se formaliza el plazo de
  cuatro años, que es la regla general.
- [LIVA 104.Tres.2.º] no formalizado: excluye del cómputo «las cuotas del Impuesto sobre el Valor
  Añadido que hayan gravado directamente» las operaciones de los establecimientos permanentes del
  número 1.º; es una exclusión de cuotas, no de importes de operaciones, y no altera el cociente que
  se calcula con las operaciones del art. 104.Cuatro.
- [LIVA 105.Dos] no formalizado: la solicitud de un porcentaje provisional distinto se deja a la
  concurrencia de «circunstancias susceptibles de alterarlo significativamente», sin cifra ni
  procedimiento en la ley; se modela el porcentaje provisional como dato.
- [LIVA 106.Uno.3.ª] no formalizado en su última frase: la remisión al «procedimiento establecido en
  el artículo 105» se formaliza como la aplicación del porcentaje del art. 104 con su regularización,
  que es lo que la ley determina.
- [LIVA 107.Cuatro] no formalizado en su segunda regla: la ley manda regularizar las cuotas soportadas
  después de la adquisición «con referencia a la fecha en que se hubieran producido las circunstancias
  indicadas y por cada uno de los años transcurridos desde entonces», de modo que hay que repetir la
  regularización del art. 109 en cada uno de los años naturales transcurridos desde esa fecha; el
  número de años depende de la fecha de adquisición o de inicio de la utilización, y el texto no fija
  el porcentaje con que se regulariza cada uno de esos años intermedios —el del art. 109.2.º es el que
  «prevaleció en el año en que tuvo lugar la repercusión», que aquí es anterior a las cuotas—. Se
  formaliza la liquidación en que se practica, que es la del mismo año en que se soportan las cuotas
  ([LIVA 107.Siete]), y no la repetición por cada año transcurrido.
- [LIVA 111.Dos] no formalizado en su parte procedimental: el porcentaje lo propone el empresario y
  la Administración puede fijar otro «en atención a las características» de la actividad; se modela
  como dato y se formaliza el carácter provisional de la deducción.
- [LIVA 114.Dos.2.º] no formalizado en su parte sancionadora: el recargo y los intereses de demora se
  remiten a los arts. 26 y 27 de la Ley 58/2003, General Tributaria; se formaliza el deber de
  rectificar mediante declaración-liquidación rectificativa.
- [LIVA 115.Tres] no formalizado en su parte procedimental: el procedimiento de devolución se remite
  a los arts. 124 a 127 de la Ley 58/2003 y a su normativa de desarrollo; se formaliza el plazo de
  seis meses y la devolución de oficio si no hay liquidación provisional.
- [LIVA 116.Uno] no formalizado en su parte reglamentaria: las «condiciones, términos, requisitos y
  procedimiento» del régimen de devolución mensual (REDEME) se establecen reglamentariamente; se
  formaliza la opción, el período mensual y el saldo al término de cada período.
- [LIVA 117.Uno] no formalizado en su parte reglamentaria: el régimen de viajeros del art. 21.2.º se
  ajusta a «los requisitos y procedimiento que se establezcan reglamentariamente»; se formaliza la
  procedencia de la devolución y las dos extensiones de los apartados dos y tres.
- [LIVA 117 bis] no formalizado en su parte procedimental: la solicitud por vía electrónica y su
  tramitación se remiten al portal de la Agencia Estatal de Administración Tributaria y al
  procedimiento reglamentario; se formaliza el ámbito objetivo de la solicitud.
- [LIVA 118] no formalizado: faculta a la Administración para exigir «garantías suficientes» sin
  fijar cuantía, clase ni procedimiento; se modela como facultad y no como regla de cuantía.
- [LIVA 119.Siete] no formalizado en su parte procedimental: la información adicional, la
  tramitación, la recuperación de lo indebidamente devuelto y las medidas cautelares se remiten a la
  normativa comunitaria y a la Ley 58/2003; se formalizan las condiciones y los períodos.
- [LIVA 119 bis.Dos] no formalizado: la tramitación se remite a la normativa comunitaria, con
  aplicación exclusiva de los trámites en ella regulados.

Simplificaciones:
* Los importes se llevan en céntimos de euro con aritmética entera y truncada (ver
  `LeyEspanola.IVA.Tipos`), salvo la prorrata del art. 104.Dos, que se redondea por exceso con
  `porcentajeRedondeadoArriba`.
  Caso: una prorrata de 1.000 € de operaciones con derecho sobre 3.000 € de operaciones totales da
  33,33 %, que el art. 104.Dos redondea a 34 % y no a 33 %.
  Fuente: LIVA art. 104.Dos, último párrafo («La prorrata de deducción resultante de la aplicación de
  los criterios anteriores se redondeará en la unidad superior»).
* Los plazos se computan de fecha a fecha sobre el calendario natural, sin días inhábiles ni
  festivos.
  Caso: una cuota soportada el 15 de junio de 2026 puede deducirse hasta el 15 de junio de 2030
  inclusive, y ya no el 16 de junio de 2030.
  Fuente: LIVA art. 99.Tres («no hubiera transcurrido el plazo de cuatro años, contados a partir del
  nacimiento del mencionado derecho»).
* El umbral de «quinientas mil pesetas» del art. 108.Dos.5.º se maneja en céntimos de euro a la
  paridad irrevocable de 1 € = 166,386 pesetas, que da 3.005,06 €.
  Caso: un bien de 3.005,05 € no es bien de inversión y uno de 3.005,06 € sí lo es.
  Fuente: LIVA art. 108.Dos.5.º y Ley 46/1998, de 17 de diciembre, sobre introducción del euro
  (paridad 1 € = 166,386 pesetas).

Interpretaciones:
* [LIVA 103.Dos.2.º] ¿el umbral del 10 % se alcanza con un 10 % exacto? El texto consolidado dice
  «exceda en un 10 por ciento o más», de modo que sí; la lectura contraria (más de un 10 % exacto)
  queda disponible en `Criterios.prorrataEspecialConDiezExacto`.
  Caso: con 110 € deducibles por la prorrata general y 100 € por la especial, la diferencia es
  exactamente del 10 %: con la lectura del texto la prorrata especial es obligatoria, y con la
  estricta no lo sería.
  Fuente: LIVA art. 103.Dos.2.º (redactado por el art. 1.26 de la Ley 28/2014, de 27 de noviembre).
* [LIVA 107.Uno] cuando la utilización efectiva o la entrada en funcionamiento se inician después de
  la adquisición, la ley manda comparar el porcentaje de cada año con «el que prevaleció en el año en
  que se soportó la repercusión», sin decir si es el provisional que se aplicó o el definitivo que
  resultó; se toma el definitivo, porque el art. 105.Cuatro obliga a regularizar la prorrata
  provisional en la última autoliquidación del año, de modo que lo que acaba prevaleciendo es la
  definitiva. La otra lectura queda en `Criterios.porcentajeQuePrevalecioEsElDefinitivo`.
  Caso: en el año de adquisición se aplicó un 50 % provisional y la prorrata definitiva fue del 42 %;
  el año considerado da un 53 %: con el definitivo la diferencia es de 11 puntos y hay regularización,
  y con el provisional es de 3 puntos y no la hay.
  Fuente: LIVA arts. 105.Cuatro y 107.Uno.
-/

namespace LeyEspanola.IVA.DeduccionesYProrrata

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 103.Dos.2.º: ¿basta un 10 % exacto de exceso de las cuotas deducibles por prorrata general
  sobre las de la prorrata especial para que esta sea obligatoria? `true` = sí, porque el texto dice
  «exceda en un 10 por ciento o más» (lectura adoptada); `false` = hace falta más de un 10 % exacto.
  Caso: 110 € por la general frente a 100 € por la especial: con `true` la prorrata especial es
  obligatoria y con `false` no lo es.
  Fuente: LIVA art. 103.Dos.2.º (redactado por el art. 1.26 de la Ley 28/2014, de 27 de noviembre). -/
  prorrataEspecialConDiezExacto : Bool := true
  /-- Art. 107.Uno: cuando la utilización efectiva o la entrada en funcionamiento se inician después
  de la adquisición, el porcentaje «que prevaleció en el año en que se soportó la repercusión» es el
  definitivo de ese año (`true`, lectura adoptada, porque el art. 105.Cuatro lo regulariza en la
  última autoliquidación) o el provisional que se venía aplicando (`false`).
  Caso: provisional del 50 % y definitivo del 42 % en el año de adquisición, y 53 % en el año
  considerado: con `true` hay 11 puntos de diferencia y procede regularizar; con `false` hay 3 y no
  procede.
  Fuente: LIVA arts. 105.Cuatro y 107.Uno. -/
  porcentajeQuePrevalecioEsElDefinitivo : Bool := true

/-! ## Artículo 92. Cuotas tributarias deducibles -/

/-- [LIVA 92.Uno] Origen de las cuotas del Impuesto sobre el Valor Añadido que el sujeto pasivo puede
deducir de las devengadas por las operaciones gravadas realizadas en el interior del país. -/
inductive OrigenCuota where
  /-- 1.º Las entregas de bienes y prestaciones de servicios efectuadas por otro sujeto pasivo. -/
  | entregasDeOtroSujetoPasivo
  /-- 2.º Las importaciones de bienes. -/
  | importacionesDeBienes
  /-- 3.º Las operaciones de los arts. 9.1.º.c) y d), 84.Uno.2.º y 4.º y 140 quinque. -/
  | operacionesAsimiladas
  /-- 4.º Las adquisiciones intracomunitarias de bienes de los arts. 13.1.º y 16. -/
  | adquisicionesIntracomunitarias
  /-- Cuota que no procede de ninguna de las cuatro operaciones del art. 92.Uno. -/
  | otroOrigen
  deriving Repr, DecidableEq

/-- [LIVA 92.Uno] Los cuatro orígenes que habilitan la deducción; cualquier otro no. -/
def OrigenCuota.comprendidoEnEl92 : OrigenCuota → Bool
  | .otroOrigen => false
  | _ => true

example : OrigenCuota.entregasDeOtroSujetoPasivo.comprendidoEnEl92 = true := by decide
example : OrigenCuota.importacionesDeBienes.comprendidoEnEl92 = true := by decide
example : OrigenCuota.operacionesAsimiladas.comprendidoEnEl92 = true := by decide
example : OrigenCuota.adquisicionesIntracomunitarias.comprendidoEnEl92 = true := by decide
example : OrigenCuota.otroOrigen.comprendidoEnEl92 = false := by decide

/-- [LIVA 92.Uno] Una cuota soportada por el sujeto pasivo, con los dos datos que el apartado uno
exige: que se haya devengado en el mismo territorio y que proceda de repercusión directa o de una de
las cuatro operaciones. -/
structure CuotaSoportada where
  origen : OrigenCuota := .entregasDeOtroSujetoPasivo
  /-- «devengadas en el mismo territorio»: el territorio de aplicación del impuesto. -/
  devengadaEnElTerritorio : Bool := true
  /-- «hayan soportado por repercusión directa»: cuota repercutida por otro sujeto pasivo. -/
  porRepercusionDirecta : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 92.Uno] Una cuota sólo entra en el art. 92 si se devengó en el territorio de aplicación del
impuesto y procede de la repercusión directa o de una de las cuatro operaciones del apartado uno. -/
def CuotaSoportada.comprendidaEnEl92 (c : CuotaSoportada) : Bool :=
  c.devengadaEnElTerritorio && (c.porRepercusionDirecta || c.origen.comprendidoEnEl92)

/-- Cuota repercutida por otro sujeto pasivo en el territorio de aplicación. -/
def cuotaRepercutida : CuotaSoportada := {}

/-- Importación sin repercusión directa, que el art. 92.Uno.2.º admite igualmente. -/
def cuotaDeImportacion : CuotaSoportada :=
  { origen := .importacionesDeBienes, porRepercusionDirecta := false }

/-- Cuota que no procede de las operaciones del art. 92.Uno y que, además, no se repercutió
directamente. -/
def cuotaSinOrigen : CuotaSoportada :=
  { origen := .otroOrigen, porRepercusionDirecta := false }

example : CuotaSoportada.comprendidaEnEl92 cuotaRepercutida = true := by decide
example : CuotaSoportada.comprendidaEnEl92 cuotaDeImportacion = true := by decide
example : CuotaSoportada.comprendidaEnEl92 cuotaSinOrigen = false := by decide
example : CuotaSoportada.comprendidaEnEl92 { devengadaEnElTerritorio := false } = false := by decide

/-! ## Artículo 93. Requisitos subjetivos de la deducción -/

/-- [LIVA 93.Uno] [LIVA 93.Dos] [LIVA 93.Cuatro] Situación del sujeto pasivo a efectos de los
requisitos subjetivos de la deducción. -/
structure SujetoPasivoIVA where
  /-- Art. 93.Uno: tiene la condición de empresario o profesional del art. 5. -/
  empresarioOProfesional : Bool := true
  /-- Art. 93.Uno: ha iniciado la realización habitual de entregas de bienes o prestaciones de
  servicios de su actividad. -/
  inicioDeLaActividadHabitual : Bool := true
  /-- Art. 93.Dos: realiza con carácter ocasional entregas de medios de transporte nuevos de los
  apartados uno y dos del art. 25. -/
  entregaOcasionalDeMediosDeTransporteNuevos : Bool := false
  /-- Art. 93.Cuatro: adquirió los bienes o servicios con la intención de utilizarlos en la
  realización de actividades empresariales o profesionales. -/
  intencionDeAfectacion : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 93.Uno] [LIVA 93.Dos] Pueden usar el derecho a deducir los empresarios o profesionales que
hayan iniciado la actividad habitual y, además, quienes realicen con carácter ocasional las entregas
de medios de transporte nuevos del art. 25. -/
def SujetoPasivoIVA.puedeDeducir (s : SujetoPasivoIVA) : Bool :=
  s.empresarioOProfesional && (s.inicioDeLaActividadHabitual ||
    s.entregaOcasionalDeMediosDeTransporteNuevos)

/-- [LIVA 93.Cuatro] Sin la intención de utilizar los bienes en la actividad, no hay deducción «en
ninguna medida ni cuantía», aunque ulteriormente se afecten total o parcialmente. -/
def SujetoPasivoIVA.deduccionPosible (s : SujetoPasivoIVA) : Bool :=
  s.puedeDeducir && s.intencionDeAfectacion

example : SujetoPasivoIVA.deduccionPosible {} = true := by decide
example : (SujetoPasivoIVA.deduccionPosible { inicioDeLaActividadHabitual := false }) = false := by
  decide
example : (SujetoPasivoIVA.deduccionPosible
    { inicioDeLaActividadHabitual := false,
      entregaOcasionalDeMediosDeTransporteNuevos := true }) = true := by decide
example : (SujetoPasivoIVA.deduccionPosible { intencionDeAfectacion := false }) = false := by decide
example : (SujetoPasivoIVA.deduccionPosible { empresarioOProfesional := false }) = false := by decide

/-- [LIVA 93.Cuatro] La falta de intención de afectación cierra la deducción aunque el sujeto pasivo
cumpla los requisitos del apartado uno y el bien se afecte después. -/
theorem sin_intencion_no_hay_deduccion (s : SujetoPasivoIVA) (h : s.intencionDeAfectacion = false) :
    s.deduccionPosible = false := by
  simp [SujetoPasivoIVA.deduccionPosible, h]

/-- [LIVA 93.Cuatro] Quien no puede deducir tampoco puede deducir aunque tenga intención de
afectación: las dos condiciones son necesarias. -/
theorem deduccionPosible_exige_puedeDeducir (s : SujetoPasivoIVA)
    (h : s.deduccionPosible = true) : s.puedeDeducir = true := by
  simp [SujetoPasivoIVA.deduccionPosible] at h
  exact h.1

/-- [LIVA 93.Cinco] Mezcla de operaciones sujetas al impuesto y no sujetas por el art. 7.8.º: las
cuotas de los bienes destinados simultáneamente a unas y otras se imputan con un criterio razonable y
homogéneo, que puede ser la proporción de ingresos, calculada provisionalmente con los datos del año
precedente. -/
structure MezclaSujetasYNoSujetas where
  /-- Importe de las entregas y prestaciones sujetas (art. 93.Cinco, párrafo 2.º). -/
  ingresosSujetos : Centimos := 0
  /-- Total de ingresos de la actividad en el año natural. -/
  ingresosTotales : Centimos := 0
  /-- Art. 93.Cinco, último párrafo: los bienes se destinan exclusivamente a las operaciones no
  sujetas del art. 7.8.º -/
  destinadoExclusivamenteALasNoSujetas : Bool := false
  /-- Art. 93.Cinco, último párrafo: la actividad es de gestión de servicios públicos en las
  condiciones del art. 78.Dos.3.º.a), a la que no se aplica este apartado. -/
  esGestionDeServiciosPublicos : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 93.Cinco] Porcentaje de imputación por la proporción de ingresos, con el mismo redondeo por
exceso del art. 104.Dos. -/
def MezclaSujetasYNoSujetas.porcentaje (m : MezclaSujetasYNoSujetas) : Nat :=
  porcentajeRedondeadoArriba m.ingresosSujetos m.ingresosTotales

/-- [LIVA 93.Cinco] La deducción procede salvo que los bienes se destinen exclusivamente a las
operaciones no sujetas del art. 7.8.º o que se trate de las actividades de gestión de servicios
públicos excluidas por el último párrafo. -/
def MezclaSujetasYNoSujetas.deduccionProcede (m : MezclaSujetasYNoSujetas) : Bool :=
  !m.destinadoExclusivamenteALasNoSujetas && !m.esGestionDeServiciosPublicos

example : MezclaSujetasYNoSujetas.deduccionProcede {} = true := by decide
example : MezclaSujetasYNoSujetas.porcentaje { ingresosSujetos := 1000, ingresosTotales := 3000 } =
    34 := by decide
example : (MezclaSujetasYNoSujetas.deduccionProcede
    { destinadoExclusivamenteALasNoSujetas := true }) = false := by decide
example : (MezclaSujetasYNoSujetas.deduccionProcede { esGestionDeServiciosPublicos := true }) =
    false := by decide

/-- [LIVA 93.Cinco] Lo destinado exclusivamente a las operaciones no sujetas del art. 7.8.º no es
deducible en proporción alguna. -/
theorem destinado_a_no_sujetas_no_deduce (m : MezclaSujetasYNoSujetas)
    (h : m.destinadoExclusivamenteALasNoSujetas = true) : m.deduccionProcede = false := by
  simp [MezclaSujetasYNoSujetas.deduccionProcede, h]

/-! ## Artículo 94. Operaciones cuya realización origina el derecho a la deducción -/

/-- [LIVA 94.Uno] Operaciones en las que se han de utilizar los bienes o servicios adquiridos para
que su cuota sea deducible. -/
inductive UsoOperacion where
  /-- 1.º.a) Entregas de bienes y prestaciones de servicios sujetas y no exentas. -/
  | interiorSujetaYNoExenta
  /-- 1.º.b) Prestaciones de servicios cuyo valor está en la base imponible de las importaciones. -/
  | servicioEnLaBaseDeLaImportacion
  /-- 1.º.c) Operaciones exentas de los arts. 20 bis, 21, 22, 23, 24 y 25 y las demás exportaciones
  definitivas fuera de la Comunidad. -/
  | exportacionOExentaAsimilada
  /-- 1.º.d) Servicios de agencias de viajes exentos por el art. 143. -/
  | agenciaDeViajesExenta
  /-- 2.º Operaciones realizadas fuera del territorio de aplicación que originarían el derecho si se
  hubieran efectuado dentro. -/
  | fueraDelTerritorioDeAplicacion
  /-- 3.º Operaciones de seguro, reaseguro, capitalización y bancarias o financieras exentas por el
  art. 20.Uno.16.º y 18.º con destinatario establecido fuera de la Comunidad o ligadas a
  exportaciones. -/
  | seguroOFinancieraLigadaALaExportacion
  /-- Operación exenta del art. 20 no comprendida en la letra c) del número 1.º: no origina derecho. -/
  | interiorExentaNoComprendida
  /-- Operación no sujeta por el art. 7: no origina derecho (art. 104.Tres.5.º). -/
  | noSujeta
  deriving Repr, DecidableEq

/-- [LIVA 94.Uno] ¿Origina el uso el derecho a la deducción? Las operaciones interiores exentas no
comprendidas en la letra c) y las no sujetas no lo originan. -/
def UsoOperacion.originaDerecho : UsoOperacion → Bool
  | .interiorExentaNoComprendida => false
  | .noSujeta => false
  | _ => true

example : UsoOperacion.interiorSujetaYNoExenta.originaDerecho = true := by decide
example : UsoOperacion.exportacionOExentaAsimilada.originaDerecho = true := by decide
example : UsoOperacion.fueraDelTerritorioDeAplicacion.originaDerecho = true := by decide
example : UsoOperacion.interiorExentaNoComprendida.originaDerecho = false := by decide
example : UsoOperacion.noSujeta.originaDerecho = false := by decide

/-- [LIVA 92.Dos] Porcentaje deducible según el uso: 100 % si todos los usos originan derecho, 0 % si
ninguno lo origina y, cuando se mezclan, el de la prorrata (arts. 102 y siguientes). -/
def porcentajePorUso : List UsoOperacion → Nat → Nat
  | [], _ => 0
  | usos, porcentajeDeProrrata =>
      if usos.all UsoOperacion.originaDerecho then 100
      else if usos.any UsoOperacion.originaDerecho then porcentajeDeProrrata
      else 0

example : porcentajePorUso [.interiorSujetaYNoExenta] 80 = 100 := by decide
example : porcentajePorUso [.noSujeta] 80 = 0 := by decide
example : porcentajePorUso [.interiorSujetaYNoExenta, .interiorExentaNoComprendida] 80 = 80 := by
  decide
example : porcentajePorUso [] 80 = 0 := by decide

/-- [LIVA 92.Dos] Si todos los usos originan derecho, la cuota se deduce íntegra y no pasa por la
prorrata. -/
theorem uso_exclusivo_con_derecho_deduce_integro (u : UsoOperacion) (resto : List UsoOperacion)
    (h : (u :: resto).all UsoOperacion.originaDerecho = true) (porcentajeDeProrrata : Nat) :
    porcentajePorUso (u :: resto) porcentajeDeProrrata = 100 := by
  simp [porcentajePorUso, h]

/-- [LIVA 92.Dos] Si ningún uso origina derecho, no hay deducción alguna, ni siquiera parcial. -/
theorem uso_sin_derecho_no_deduce (u : UsoOperacion) (resto : List UsoOperacion)
    (h : (u :: resto).all UsoOperacion.originaDerecho = false)
    (h2 : (u :: resto).any UsoOperacion.originaDerecho = false) (porcentajeDeProrrata : Nat) :
    porcentajePorUso (u :: resto) porcentajeDeProrrata = 0 := by
  simp [porcentajePorUso, h, h2]

/-- [LIVA 94.Dos] Los sujetos pasivos del art. 93.Dos (entregas ocasionales de medios de transporte
nuevos) sólo deducen hasta la cuantía de la cuota que procedería repercutir si la entrega no estuviera
exenta. -/
def deduccionDelSujetoOcasional (cuotaSoportada cuotaQueSeRepercutiria : Centimos) : Centimos :=
  minCentimos cuotaSoportada cuotaQueSeRepercutiria

example : deduccionDelSujetoOcasional (euros 1000) (euros 800) = euros 800 := by decide
example : deduccionDelSujetoOcasional (euros 800) (euros 1000) = euros 800 := by decide

/-- [LIVA 94.Tres] En ningún caso procede la deducción en cuantía superior a la que legalmente
corresponda ni antes de que las cuotas se hubieran devengado con arreglo a derecho. -/
def deduccionPermitida (cuotaSoportada cuotaLegalmenteDeducible : Centimos)
    (devengadaConArregloADerecho : Bool) : Centimos :=
  if devengadaConArregloADerecho then minCentimos cuotaSoportada cuotaLegalmenteDeducible else 0

example : deduccionPermitida (euros 500) (euros 500) true = euros 500 := by decide
example : deduccionPermitida (euros 500) (euros 400) true = euros 400 := by decide
example : deduccionPermitida (euros 500) (euros 500) false = 0 := by decide

/-- [LIVA 94.Tres] La deducción permitida nunca supera la cuantía legalmente deducible. -/
theorem deduccionPermitida_acotada (a b : Centimos) (h : Bool) :
    deduccionPermitida a b h ≤ b := by
  unfold deduccionPermitida
  split
  · exact minCentimos_le_derecha a b
  · exact Nat.zero_le b

/-- [LIVA 94.Tres] Antes del devengo no hay deducción alguna. -/
theorem sin_devengo_no_hay_deduccion (a b : Centimos) :
    deduccionPermitida a b false = 0 := by
  simp [deduccionPermitida]

/-! ## Artículo 95. Limitaciones del derecho a deducir -/

/-- [LIVA 95.Dos] Supuestos en los que los bienes o servicios no se entienden afectos directa y
exclusivamente a la actividad empresarial o profesional. -/
inductive SupuestoNoAfecto where
  /-- 1.º Bienes destinados habitualmente a la actividad y a otras de naturaleza no empresarial ni
  profesional por períodos de tiempo alternativos. -/
  | usoAlternativoConOtrasActividades
  /-- 2.º Bienes o servicios utilizados simultáneamente para la actividad y para necesidades
  privadas. -/
  | usoSimultaneoParaNecesidadesPrivadas
  /-- 3.º Bienes o derechos que no figuran en la contabilidad o registros oficiales de la actividad. -/
  | noFiguraEnLosRegistrosOficiales
  /-- 4.º Bienes y derechos adquiridos que no se integran en el patrimonio empresarial o profesional. -/
  | noIntegradoEnElPatrimonioEmpresarial
  /-- 5.º Bienes destinados a necesidades personales o particulares del empresario, de sus familiares o
  del personal dependiente, con las excepciones de la propia letra. -/
  | necesidadesPersonales
  deriving Repr, DecidableEq

/-- [LIVA 95.Dos.1.º y 2.º] Los dos primeros supuestos son los de uso alternativo o simultáneo con
otras actividades o con necesidades privadas. -/
def SupuestoNoAfecto.esUsoMixto : SupuestoNoAfecto → Bool
  | .usoAlternativoConOtrasActividades => true
  | .usoSimultaneoParaNecesidadesPrivadas => true
  | _ => false

/-- [LIVA 95.Tres.5.ª] Los bienes de los números 3.º y 4.º del apartado dos no se entienden afectos en
ninguna proporción, ni siquiera como bienes de inversión. -/
def SupuestoNoAfecto.anulaTodaAfectacion : SupuestoNoAfecto → Bool
  | .noFiguraEnLosRegistrosOficiales => true
  | .noIntegradoEnElPatrimonioEmpresarial => true
  | _ => false

example : SupuestoNoAfecto.necesidadesPersonales.anulaTodaAfectacion = false := by decide
example : SupuestoNoAfecto.noFiguraEnLosRegistrosOficiales.anulaTodaAfectacion = true := by decide
example : SupuestoNoAfecto.noIntegradoEnElPatrimonioEmpresarial.anulaTodaAfectacion = true := by
  decide

/-- [LIVA 95.Tres.2.ª] Clases de vehículos a los que se aplica la presunción de la regla 2.ª: los
definidos como automóviles de turismo, remolques, ciclomotores y motocicletas en el anexo del Real
Decreto Legislativo 339/1990, los definidos como vehículos mixtos en dicho anexo y, en todo caso, los
denominados vehículos todo terreno o tipo «jeep». -/
inductive ClaseVehiculo where
  | automovilDeTurismo
  | remolque
  | ciclomotor
  | motocicleta
  | vehiculoMixto
  | todoTerreno
  /-- Vehículo que no está en la regla 2.ª (por ejemplo, un camión): se rige por la regla 1.ª. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIVA 95.Tres.2.ª] ¿Está la clase entre las de la presunción de la regla 2.ª? -/
def ClaseVehiculo.enLaRegla2 : ClaseVehiculo → Bool
  | .otro => false
  | _ => true

example : ClaseVehiculo.automovilDeTurismo.enLaRegla2 = true := by decide
example : ClaseVehiculo.vehiculoMixto.enLaRegla2 = true := by decide
example : ClaseVehiculo.todoTerreno.enLaRegla2 = true := by decide
example : ClaseVehiculo.otro.enLaRegla2 = false := by decide

/-- [LIVA 95.Tres.2.ª, letras a) a f)] Usos que elevan la presunción de afectación al 100 por 100. -/
inductive UsoVehiculo where
  /-- a) Vehículos mixtos utilizados en el transporte de mercancías. -/
  | transporteDeMercancias
  /-- b) Vehículos utilizados en la prestación de servicios de transporte de viajeros mediante
  contraprestación. -/
  | transporteDeViajerosConContraprestacion
  /-- c) Vehículos utilizados en la prestación de servicios de enseñanza de conductores o pilotos
  mediante contraprestación. -/
  | ensenanzaDeConductoresOPilotosConContraprestacion
  /-- d) Vehículos utilizados por sus fabricantes en pruebas, ensayos, demostraciones o en la
  promoción de ventas. -/
  | pruebasOEnsayosDelFabricante
  /-- e) Vehículos utilizados en los desplazamientos profesionales de representantes o agentes
  comerciales. -/
  | desplazamientosDeRepresentantesOAgentesComerciales
  /-- f) Vehículos utilizados en servicios de vigilancia. -/
  | serviciosDeVigilancia
  deriving Repr, DecidableEq

/-- [LIVA 95.Tres.2.ª.a)] La letra a) exige que el vehículo sea **mixto**: la presunción del 100 por
100 por transporte de mercancías sólo alcanza a los vehículos mixtos. -/
def UsoVehiculo.aplicaALaClase : UsoVehiculo → ClaseVehiculo → Bool
  | .transporteDeMercancias, clase => clase == .vehiculoMixto
  | _, _ => true

example : UsoVehiculo.transporteDeMercancias.aplicaALaClase .vehiculoMixto = true := by decide
example : UsoVehiculo.transporteDeMercancias.aplicaALaClase .automovilDeTurismo = false := by decide
example : UsoVehiculo.serviciosDeVigilancia.aplicaALaClase .automovilDeTurismo = true := by decide

/-- [LIVA 95.Tres.2.ª] Vehículo de los de la regla 2.ª con los usos en que se emplea y el grado de
utilización que el sujeto pasivo acredite. -/
structure Vehiculo where
  clase : ClaseVehiculo := .automovilDeTurismo
  /-- Usos de las letras a) a f) en los que se emplea el vehículo. -/
  usos : List UsoVehiculo := []
  /-- [LIVA 95.Tres.4.ª] Grado de utilización acreditado por cualquier medio de prueba admitido en
  derecho, que desvirtúa la presunción. -/
  gradoAcreditado : Option Nat := none
  deriving Repr, DecidableEq

/-- [LIVA 95.Tres.2.ª] Porcentaje de afectación presunta: el 50 por 100 con carácter general y el 100
por 100 en los supuestos de las letras a) a f). `none` si el vehículo no es de los de la regla 2.ª, en
cuyo caso rige la regla 1.ª y hay que acreditar el grado. -/
def Vehiculo.porcentajePresunto (v : Vehiculo) : Option Nat :=
  if v.clase.enLaRegla2 then
    some (if v.usos.any (fun u => u.aplicaALaClase v.clase) then 100 else 50)
  else none

/-- [LIVA 95.Tres.2.ª] [LIVA 95.Tres.4.ª] Porcentaje aplicable al vehículo: la presunción, desvirtuada
por el grado acreditado. Sin presunción (regla 1.ª) y sin prueba, no hay porcentaje que aplicar. -/
def Vehiculo.porcentaje (v : Vehiculo) : Nat :=
  match v.gradoAcreditado with
  | some p => p
  | none => v.porcentajePresunto.getD 0

/-- Un automóvil de turismo sin otros usos: presunción del 50 por 100. -/
def turismo : Vehiculo := { clase := .automovilDeTurismo }

/-- Un vehículo mixto dedicado al transporte de mercancías: presunción del 100 por 100. -/
def mixtoDeMercancias : Vehiculo :=
  { clase := .vehiculoMixto, usos := [.transporteDeMercancias] }

/-- Un vehículo mixto sin transporte de mercancías: presunción del 50 por 100. -/
def mixtoSinMercancias : Vehiculo := { clase := .vehiculoMixto }

/-- Un vehículo todo terreno, que la regla 2.ª incluye «en todo caso». -/
def todoTerreno : Vehiculo := { clase := .todoTerreno }

/-- Un taxi: transporte de viajeros mediante contraprestación. -/
def taxi : Vehiculo := { clase := .automovilDeTurismo, usos := [.transporteDeViajerosConContraprestacion] }

/-- Un vehículo de autoescuela. -/
def autoescuela : Vehiculo :=
  { clase := .automovilDeTurismo, usos := [.ensenanzaDeConductoresOPilotosConContraprestacion] }

/-- Un vehículo de un representante comercial. -/
def deRepresentante : Vehiculo :=
  { clase := .automovilDeTurismo, usos := [.desplazamientosDeRepresentantesOAgentesComerciales] }

/-- Un vehículo de vigilancia. -/
def deVigilancia : Vehiculo :=
  { clase := .automovilDeTurismo, usos := [.serviciosDeVigilancia] }

/-- Un camión, que no está en la regla 2.ª. -/
def camion : Vehiculo := { clase := .otro }

example : Vehiculo.porcentajePresunto turismo = some 50 := by decide
example : Vehiculo.porcentajePresunto mixtoDeMercancias = some 100 := by decide
example : Vehiculo.porcentajePresunto mixtoSinMercancias = some 50 := by decide
example : Vehiculo.porcentajePresunto todoTerreno = some 50 := by decide
example : Vehiculo.porcentajePresunto taxi = some 100 := by decide
example : Vehiculo.porcentajePresunto autoescuela = some 100 := by decide
example : Vehiculo.porcentajePresunto deRepresentante = some 100 := by decide
example : Vehiculo.porcentajePresunto deVigilancia = some 100 := by decide
example : Vehiculo.porcentajePresunto camion = none := by decide
example : (Vehiculo.porcentajePresunto
    { clase := .vehiculoMixto, usos := [.pruebasOEnsayosDelFabricante] }) = some 100 := by decide

/-- La presunción del 50 por 100 del automóvil de turismo es la regla general de la regla 2.ª y no
depende de que el sujeto pasivo acredite nada. -/
theorem turismo_presuncion_del_cincuenta :
    Vehiculo.porcentajePresunto turismo = some 50 ∧
      Vehiculo.porcentajePresunto mixtoSinMercancias = some 50 := by decide

/-- Un automóvil de turismo empleado en transporte de mercancías. -/
def turismoDeMercancias : Vehiculo :=
  { clase := .automovilDeTurismo, usos := [.transporteDeMercancias] }

/-- [LIVA 95.Tres.2.ª, letra a)] El transporte de mercancías sólo eleva la presunción al 100 por 100
si el vehículo es mixto: un automóvil de turismo empleado en transporte de mercancías sigue en el 50
por 100. -/
theorem mercancias_solo_si_es_mixto :
    Vehiculo.porcentajePresunto turismoDeMercancias = some 50 ∧
      Vehiculo.porcentajePresunto mixtoDeMercancias = some 100 := by decide

/-- Un todo terreno empleado en servicios de vigilancia. -/
def todoTerrenoDeVigilancia : Vehiculo :=
  { clase := .todoTerreno, usos := [.serviciosDeVigilancia] }

/-- [LIVA 95.Tres.2.ª] Los supuestos de las letras b) a f) elevan la presunción al 100 por 100 en
cualquier clase de la regla 2.ª. -/
theorem supuestos_del_cien_por_cien :
    Vehiculo.porcentajePresunto taxi = some 100 ∧
      Vehiculo.porcentajePresunto autoescuela = some 100 ∧
        Vehiculo.porcentajePresunto deRepresentante = some 100 ∧
          Vehiculo.porcentajePresunto deVigilancia = some 100 ∧
            Vehiculo.porcentajePresunto todoTerrenoDeVigilancia = some 100 := by decide

/-- Un automóvil de turismo con el 80 por 100 de uso acreditado. -/
def turismoAcreditado80 : Vehiculo := { clase := .automovilDeTurismo, gradoAcreditado := some 80 }

/-- [LIVA 95.Tres.4.ª] El grado de utilización acreditado desvirtúa la presunción: un automóvil de
turismo con el 80 por 100 de uso en la actividad se deduce al 80 por 100. -/
theorem grado_acreditado_desvirtua_la_presuncion : Vehiculo.porcentaje turismoAcreditado80 = 80 := by
  decide

/-- [LIVA 95.Tres.1.ª] Un vehículo que no está en la regla 2.ª no tiene presunción: sin grado
acreditado no hay porcentaje que aplicar. -/
theorem fuera_de_la_regla2_sin_prueba_no_deduce :
    Vehiculo.porcentaje camion = 0 := by decide

/-- [LIVA 95.Uno] [LIVA 95.Dos] [LIVA 95.Tres] Datos de la adquisición a efectos de las limitaciones
del derecho a deducir. -/
structure Adquisicion where
  /-- ¿Es un bien de inversión del art. 108? -/
  esBienDeInversion : Bool := false
  /-- [LIVA 95.Dos] Supuesto por el que el bien no se entiende afecto, si concurre. -/
  supuesto : Option SupuestoNoAfecto := none
  /-- [LIVA 95.Dos.5.º] Bien destinado al alojamiento gratuito en los locales de la empresa del
  personal encargado de la vigilancia y seguridad de los mismos. -/
  alojamientoDelPersonalDeVigilancia : Bool := false
  /-- [LIVA 95.Dos.5.º] Bien destinado a los servicios económicos y socio-culturales del personal al
  servicio de la actividad. -/
  serviciosEconomicosYSocioCulturales : Bool := false
  /-- [LIVA 95.Tres.1.ª] Grado de utilización previsible en la actividad, acreditado con criterios
  fundados. -/
  gradoAcreditado : Nat := 100
  /-- [LIVA 95.Tres.2.ª] Vehículo de la regla 2.ª, si la adquisición lo es. -/
  vehiculo : Option Vehiculo := none
  deriving Repr, DecidableEq

/-- [LIVA 95.Tres.5.ª] Los bienes de los números 3.º y 4.º del apartado dos no se entienden afectos en
ninguna proporción. -/
def Adquisicion.anulaTodaAfectacion (a : Adquisicion) : Bool :=
  match a.supuesto with
  | some s => s.anulaTodaAfectacion
  | none => false

/-- [LIVA 95.Uno] [LIVA 95.Dos] Afectación directa y exclusiva a la actividad: no concurre ningún
supuesto del apartado dos o, si concurre el del número 5.º, se trata de alguna de sus excepciones. -/
def Adquisicion.afectoDirectaYExclusivamente (a : Adquisicion) : Bool :=
  match a.supuesto with
  | none => true
  | some .necesidadesPersonales =>
      a.alojamientoDelPersonalDeVigilancia || a.serviciosEconomicosYSocioCulturales
  | some _ => false

/-- [LIVA 95] Porcentaje de la cuota soportada que resulta deducible: 0 si el bien está en los números
3.º o 4.º del apartado dos; 100 si la afectación es directa y exclusiva; para el resto, si el bien es
de inversión, la presunción del vehículo o el grado acreditado, y 0 si no lo es, porque los bienes y
servicios que no son de inversión exigen afectación exclusiva (art. 95.Uno), también cuando el bien es
un vehículo de la regla 2.ª del apartado tres. -/
def Adquisicion.porcentaje (a : Adquisicion) : Nat :=
  if a.anulaTodaAfectacion then 0
  else if a.afectoDirectaYExclusivamente then 100
  else if a.esBienDeInversion then
    match a.vehiculo with
    | some v => v.porcentaje
    | none => a.gradoAcreditado
  else 0

/-- [LIVA 95] Cuota soportada que resulta deducible con las limitaciones del art. 95. -/
def Adquisicion.cuotaDeducible (a : Adquisicion) (cuota : Centimos) : Centimos :=
  aplicarPorcentaje cuota a.porcentaje

/-- Una adquisición afecta por completo a la actividad. -/
def adquisicionAfecta : Adquisicion := {}

/-- Un servicio utilizado también para necesidades privadas (art. 95.Dos.2.º). -/
def adquisicionUsoPrivado : Adquisicion :=
  { supuesto := some .usoSimultaneoParaNecesidadesPrivadas }

/-- Un ordenador de uso mixto, que es bien de inversión: se deduce en el grado acreditado. -/
def ordenadorDeUsoMixto : Adquisicion :=
  { esBienDeInversion := true,
    supuesto := some .usoSimultaneoParaNecesidadesPrivadas,
    gradoAcreditado := 40 }

/-- Un bien de inversión que no figura en los registros oficiales (art. 95.Dos.3.º). -/
def bienSinRegistro : Adquisicion :=
  { esBienDeInversion := true, supuesto := some .noFiguraEnLosRegistrosOficiales }

/-- Un automóvil de turismo utilizado en parte para la actividad. -/
def adquisicionDeTurismo : Adquisicion :=
  { esBienDeInversion := true,
    supuesto := some .usoSimultaneoParaNecesidadesPrivadas,
    vehiculo := some turismo }

/-- Un vehículo mixto de transporte de mercancías utilizado en parte para la actividad. -/
def adquisicionDeMixtoDeMercancias : Adquisicion :=
  { esBienDeInversion := true,
    supuesto := some .usoSimultaneoParaNecesidadesPrivadas,
    vehiculo := some mixtoDeMercancias }

/-- Un coche de vigilancia utilizado en parte para la actividad. -/
def adquisicionDeVigilancia : Adquisicion :=
  { esBienDeInversion := true,
    supuesto := some .usoSimultaneoParaNecesidadesPrivadas,
    vehiculo := some deVigilancia }

example : Adquisicion.porcentaje adquisicionAfecta = 100 := by decide
example : Adquisicion.porcentaje adquisicionUsoPrivado = 0 := by decide
example : Adquisicion.porcentaje ordenadorDeUsoMixto = 40 := by decide
example : Adquisicion.porcentaje bienSinRegistro = 0 := by decide
example : Adquisicion.porcentaje adquisicionDeTurismo = 50 := by decide
example : Adquisicion.porcentaje adquisicionDeMixtoDeMercancias = 100 := by decide
example : Adquisicion.porcentaje adquisicionDeVigilancia = 100 := by decide
example : Adquisicion.porcentaje
    { esBienDeInversion := false, supuesto := some .usoSimultaneoParaNecesidadesPrivadas,
      vehiculo := some turismo } = 0 := by
  decide
example : Adquisicion.porcentaje
    { supuesto := some .necesidadesPersonales, alojamientoDelPersonalDeVigilancia := true } = 100 := by
  decide
example : Adquisicion.porcentaje { supuesto := some .necesidadesPersonales } = 0 := by decide
example : Adquisicion.porcentaje
    { esBienDeInversion := true, supuesto := some .usoAlternativoConOtrasActividades,
      gradoAcreditado := 70 } = 70 := by decide

/-- [LIVA 95.Uno] Un bien o servicio que no es de inversión y no se afecta directa y exclusivamente no
se deduce en absoluto, aunque se acredite un grado de utilización. -/
theorem no_inversion_exige_afectacion_exclusiva (grado : Nat) :
    Adquisicion.porcentaje
      { supuesto := some .usoSimultaneoParaNecesidadesPrivadas, gradoAcreditado := grado } = 0 := by
  cases grado <;> rfl

/-- [LIVA 95.Tres.5.ª] Estar fuera de los registros oficiales anula toda afectación, también la de los
bienes de inversión: no hay porcentaje posible. -/
theorem sin_registro_no_hay_porcentaje (a : Adquisicion)
    (h : a.supuesto = some .noFiguraEnLosRegistrosOficiales) : a.porcentaje = 0 := by
  simp [Adquisicion.porcentaje, Adquisicion.anulaTodaAfectacion, h, SupuestoNoAfecto.anulaTodaAfectacion]

/-- [LIVA 95.Dos.5.º] El alojamiento gratuito del personal de vigilancia es la excepción a la
exclusión de los bienes destinados a necesidades personales. -/
theorem alojamiento_de_vigilancia_no_limita :
    Adquisicion.porcentaje
      { supuesto := some .necesidadesPersonales, alojamientoDelPersonalDeVigilancia := true } = 100 ∧
      Adquisicion.porcentaje { supuesto := some .necesidadesPersonales } = 0 := by decide

/-- [LIVA 95.Tres.2.ª] La cuota de un automóvil de turismo de uso mixto se deduce a la mitad: 10.000 €
de cuota dan 5.000 €. -/
theorem turismo_deduce_la_mitad :
    Adquisicion.cuotaDeducible adquisicionDeTurismo (euros 10000) = euros 5000 := by decide

/-- [LIVA 95.Tres.3.ª] La deducción practicada con el grado inicial se regulariza cuando se acredita un
grado efectivo distinto, con el procedimiento de los bienes de inversión. -/
def procedeRegularizarPorGradoEfectivo (gradoAplicado gradoEfectivo : Nat) : Bool :=
  gradoAplicado != gradoEfectivo

example : procedeRegularizarPorGradoEfectivo 50 50 = false := by decide
example : procedeRegularizarPorGradoEfectivo 50 49 = true := by decide
example : procedeRegularizarPorGradoEfectivo 50 51 = true := by decide

/-- [LIVA 95.Tres.4.ª] Medios de prueba del grado de utilización: cualquiera admitido en derecho, pero
ni la declaración-liquidación ni la contabilización o inclusión en los registros oficiales bastan por
sí solas. -/
structure PruebaDelGrado where
  /-- Se aporta un medio de prueba admitido en derecho. -/
  medioDePruebaAdmitido : Bool := true
  /-- El único apoyo es la declaración-liquidación presentada por el sujeto pasivo. -/
  soloLaDeclaracionLiquidacion : Bool := false
  /-- El único apoyo es la contabilización o inclusión del bien en los registros oficiales. -/
  soloLosRegistrosOficiales : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 95.Tres.4.ª] ¿Es suficiente la prueba aportada? -/
def PruebaDelGrado.esSuficiente (p : PruebaDelGrado) : Bool :=
  p.medioDePruebaAdmitido && !p.soloLaDeclaracionLiquidacion && !p.soloLosRegistrosOficiales

example : PruebaDelGrado.esSuficiente {} = true := by decide
example : (PruebaDelGrado.esSuficiente { soloLaDeclaracionLiquidacion := true }) = false := by decide
example : (PruebaDelGrado.esSuficiente { soloLosRegistrosOficiales := true }) = false := by decide

/-- [LIVA 95.Tres.4.ª] La declaración-liquidación no es medio de prueba suficiente del grado de
utilización. -/
theorem la_autoliquidacion_no_prueba_el_grado (p : PruebaDelGrado)
    (h : p.soloLaDeclaracionLiquidacion = true) : p.esSuficiente = false := by
  simp [PruebaDelGrado.esSuficiente, h]

/-- [LIVA 95.Cuatro] Bienes y servicios directamente relacionados con los bienes de inversión del
apartado tres, a los que se aplican las mismas reglas. -/
inductive BienRelacionado where
  /-- 1.º Accesorios y piezas de recambio. -/
  | accesoriosYPiezasDeRecambio
  /-- 2.º Combustibles, carburantes, lubrificantes y productos energéticos. -/
  | combustiblesYCarburantes
  /-- 3.º Servicios de aparcamiento y utilización de vías de peaje. -/
  | aparcamientoYViasDePeaje
  /-- 4.º Rehabilitación, renovación y reparación. -/
  | rehabilitacionRenovacionYReparacion
  deriving Repr, DecidableEq

/-- [LIVA 95.Cuatro] La cuota de un bien o servicio relacionado se deduce con el mismo porcentaje que
el bien de inversión al que sirve. -/
def cuotaDeducibleRelacionada (a : Adquisicion) (cuota : Centimos) : Centimos :=
  a.cuotaDeducible cuota

/-- [LIVA 95.Cuatro] El combustible de un automóvil de turismo de uso mixto se deduce al mismo 50 por
100 que el vehículo. -/
theorem combustible_de_turismo_al_cincuenta :
    cuotaDeducibleRelacionada adquisicionDeTurismo (euros 1000) = euros 500 ∧
      cuotaDeducibleRelacionada adquisicionDeVigilancia (euros 1000) = euros 1000 := by decide

/-! ## Artículo 96. Exclusiones y restricciones del derecho a deducir -/

/-- [LIVA 96.Uno] Bienes y servicios cuyas cuotas soportadas no son deducibles en ninguna proporción.
El número 2.º está suprimido y no tiene constructor. -/
inductive BienExcluido where
  /-- 1.º Joyas, alhajas, piedras preciosas, perlas naturales o cultivadas y objetos elaborados total
  o parcialmente con oro o platino. -/
  | joyasYAlhajas
  /-- 3.º Alimentos, bebidas y tabaco. -/
  | alimentosBebidasYTabaco
  /-- 4.º Espectáculos y servicios de carácter recreativo. -/
  | espectaculosYServiciosRecreativos
  /-- 5.º Bienes o servicios destinados a atenciones a clientes, asalariados o terceras personas. -/
  | atencionesAClientesAsalariadosOTerceros
  /-- 6.º Servicios de desplazamiento o viajes, hostelería y restauración. -/
  | desplazamientoHosteleriaYRestauracion
  /-- Gasto no comprendido en ninguna de las exclusiones del art. 96.Uno. -/
  | noExcluido
  deriving Repr, DecidableEq

/-- [LIVA 96.Uno.1.º, párrafo 2.º] Piedras preciosas a efectos del impuesto: el diamante, el rubí, el
zafiro, la esmeralda, el aguamarina, el ópalo y la turquesa. La lista del párrafo 2.º es cerrada, de
modo que cualquier otra piedra no es piedra preciosa por este concepto. -/
inductive PiedraPreciosa where
  | diamante
  | rubi
  | zafiro
  | esmeralda
  | aguamarina
  | opalo
  | turquesa
  /-- Piedra que no es ninguna de las siete del párrafo 2.º. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIVA 96.Uno.1.º] Las siete piedras preciosas de la ley están excluidas; cualquier otra no lo está
por este concepto. -/
def PiedraPreciosa.esPiedraPreciosaDel96 : PiedraPreciosa → Bool
  | .diamante | .rubi | .zafiro | .esmeralda | .aguamarina | .opalo | .turquesa => true
  | .otra => false

example : PiedraPreciosa.diamante.esPiedraPreciosaDel96 = true := by decide
example : PiedraPreciosa.turquesa.esPiedraPreciosaDel96 = true := by decide
example : PiedraPreciosa.otra.esPiedraPreciosaDel96 = false := by decide

/-- [LIVA 96.Uno.1.º, párrafo 2.º] La enumeración del precepto es cerrada: las siete piedras están
excluidas y cualquier otra no lo está por este concepto. -/
theorem las_siete_piedras_del_96_y_ninguna_mas :
    PiedraPreciosa.diamante.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.rubi.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.zafiro.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.esmeralda.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.aguamarina.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.opalo.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.turquesa.esPiedraPreciosaDel96 = true ∧
      PiedraPreciosa.otra.esPiedraPreciosaDel96 = false := by
  decide

/-- [LIVA 96.Dos.1.º a 3.º] Excepciones del apartado dos: bienes de exclusiva aplicación industrial,
comercial, agraria, clínica o científica, bienes destinados exclusivamente a entrega o cesión de uso a
título oneroso por profesionales habituales y servicios recibidos para ser prestados como tales a
título oneroso por esos mismos profesionales. -/
structure Excepcion96Dos where
  /-- 1.º Bienes que objetivamente considerados son de exclusiva aplicación industrial, comercial,
  agraria, clínica o científica. -/
  aplicacionExclusivaIndustrialComercialAgrariaClinicaOCientifica : Bool := false
  /-- 2.º Bienes destinados exclusivamente a ser objeto de entrega o cesión de uso a título oneroso,
  directamente o mediante transformación, por empresarios o profesionales dedicados con habitualidad a
  tales operaciones. -/
  entregaOCesionDeUsoPorProfesionalHabitual : Bool := false
  /-- 3.º Servicios recibidos para ser prestados como tales a título oneroso por empresarios o
  profesionales dedicados con habitualidad a dichas operaciones. -/
  servicioParaPrestarloPorProfesionalHabitual : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 96.Dos] ¿Concurre alguna de las tres excepciones del apartado dos? -/
def Excepcion96Dos.aplica (e : Excepcion96Dos) : Bool :=
  e.aplicacionExclusivaIndustrialComercialAgrariaClinicaOCientifica ||
    e.entregaOCesionDeUsoPorProfesionalHabitual || e.servicioParaPrestarloPorProfesionalHabitual

example : (Excepcion96Dos.aplica {}) = false := by decide
example : (Excepcion96Dos.aplica { entregaOCesionDeUsoPorProfesionalHabitual := true }) = true := by
  decide
example : (Excepcion96Dos.aplica
    { servicioParaPrestarloPorProfesionalHabitual := true }) = true := by decide

/-- [LIVA 96.Uno] Una cuota soportada por los bienes y servicios de las exclusiones del apartado uno,
con las matizaciones que cada número hace. -/
structure Gasto96 where
  clase : BienExcluido := .noExcluido
  /-- [LIVA 96.Dos] Excepciones del apartado dos. -/
  excepcion : Excepcion96Dos := {}
  /-- [LIVA 96.Uno.5.º.a)] Muestras gratuitas y objetos publicitarios de escaso valor de los números
  2.º y 4.º del art. 7. -/
  muestraGratuitaUObjetoPublicitario : Bool := false
  /-- [LIVA 96.Uno.5.º.b)] Bienes destinados exclusivamente a ser objeto de entrega o cesión de uso a
  título oneroso que después se destinan a atenciones a clientes, asalariados o terceros. -/
  destinadoPrimeroAEntregaOCesionDeUso : Bool := false
  /-- [LIVA 96.Uno.6.º] El importe tiene la consideración de gasto fiscalmente deducible a efectos del
  Impuesto sobre la Renta de las Personas Físicas o del Impuesto sobre Sociedades. -/
  gastoFiscalmenteDeducible : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 96.Uno] ¿Está excluida la cuota del gasto, es decir, no es deducible en ninguna proporción?
Las excepciones del apartado dos levantan la exclusión de todos los números del apartado uno, y el
número 5.º tiene además las suyas propias en las letras a) y b), y el 6.º la del gasto fiscalmente
deducible. -/
def Gasto96.excluido (g : Gasto96) : Bool :=
  if g.excepcion.aplica then false
  else match g.clase with
    | .noExcluido => false
    | .joyasYAlhajas => true
    | .alimentosBebidasYTabaco => true
    | .espectaculosYServiciosRecreativos => true
    | .atencionesAClientesAsalariadosOTerceros =>
        !(g.muestraGratuitaUObjetoPublicitario || g.destinadoPrimeroAEntregaOCesionDeUso)
    | .desplazamientoHosteleriaYRestauracion => !g.gastoFiscalmenteDeducible

/-- [LIVA 96] Cuota deducible de un gasto del art. 96: ninguna si está excluido. -/
def Gasto96.cuotaDeducible (g : Gasto96) (cuota : Centimos) : Centimos :=
  if g.excluido then 0 else cuota

/-- Una joya adquirida para la actividad. -/
def joya : Gasto96 := { clase := .joyasYAlhajas }

/-- Un alimento adquirido para la actividad. -/
def alimento : Gasto96 := { clase := .alimentosBebidasYTabaco }

/-- Una cena de empresa ofrecida a clientes. -/
def atencionAClientes : Gasto96 := { clase := .atencionesAClientesAsalariadosOTerceros }

/-- Un objeto publicitario de escaso valor entregado a clientes. -/
def objetoPublicitario : Gasto96 :=
  { clase := .atencionesAClientesAsalariadosOTerceros, muestraGratuitaUObjetoPublicitario := true }

/-- Un viaje de negocios cuyo importe es gasto fiscalmente deducible en el IRPF o en el Impuesto sobre
Sociedades. -/
def viajeDeducible : Gasto96 :=
  { clase := .desplazamientoHosteleriaYRestauracion, gastoFiscalmenteDeducible := true }

/-- Un viaje cuyo importe no es gasto fiscalmente deducible. -/
def viajeNoDeducible : Gasto96 := { clase := .desplazamientoHosteleriaYRestauracion }

example : Gasto96.excluido joya = true := by decide
example : Gasto96.excluido alimento = true := by decide
example : Gasto96.excluido atencionAClientes = true := by decide
example : Gasto96.excluido objetoPublicitario = false := by decide
example : Gasto96.excluido viajeDeducible = false := by decide
example : Gasto96.excluido viajeNoDeducible = true := by decide
example : Gasto96.excluido { clase := .espectaculosYServiciosRecreativos } = true := by decide
example : Gasto96.excluido {} = false := by decide
example : Gasto96.cuotaDeducible joya (euros 2100) = 0 := by decide
example : Gasto96.cuotaDeducible objetoPublicitario (euros 2100) = euros 2100 := by decide

/-- Una joya de exclusiva aplicación industrial. -/
def joyaIndustrial : Gasto96 :=
  { clase := .joyasYAlhajas,
    excepcion := { aplicacionExclusivaIndustrialComercialAgrariaClinicaOCientifica := true } }

/-- [LIVA 96.Dos] Las joyas de exclusiva aplicación industrial, comercial, agraria, clínica o
científica —o destinadas a la entrega por un profesional habitual— sí se deducen: la excepción del
apartado dos levanta la exclusión del número 1.º del apartado uno. -/
theorem joyas_de_aplicacion_exclusiva_se_deducen : Gasto96.excluido joyaIndustrial = false := by
  decide

/-- [LIVA 96.Dos] Cualquier excepción del apartado dos levanta la exclusión de cualquiera de los
números del apartado uno. -/
theorem la_excepcion_del_dos_levanta_la_exclusion (g : Gasto96)
    (h : g.excepcion.aplica = true) : g.excluido = false := by
  cases g with
  | mk clase excepcion muestra entrega deducible =>
    cases clase <;> simp [Gasto96.excluido, h]

/-- [LIVA 96.Uno.6.º] El servicio de restauración no excluido es el que tiene la consideración de gasto
fiscalmente deducible en el IRPF o en el Impuesto sobre Sociedades. -/
theorem restauracion_solo_si_es_gasto_deducible :
    Gasto96.excluido viajeDeducible = false ∧ Gasto96.excluido viajeNoDeducible = true := by decide

/-- [LIVA 96.Uno.5.º.a)] Las muestras gratuitas y los objetos publicitarios de escaso valor no son
atenciones a clientes y se deducen íntegramente. -/
theorem muestras_y_publicidad_no_son_atenciones :
    Gasto96.cuotaDeducible objetoPublicitario (euros 300) = euros 300 ∧
      Gasto96.cuotaDeducible atencionAClientes (euros 300) = 0 := by decide

/-- [LIVA 96.Tres] Las deducciones del art. 96 y del art. 95 se ajustan también a los requisitos del
capítulo I y, en particular, a la regla de prorrata: la exclusión del art. 96 se aplica antes del
porcentaje de prorrata. -/
def cuotaDeducibleTras95y96 (cuota : Centimos) (porcentaje95 : Nat) (porcentajeProrrata : Nat) :
    Centimos :=
  aplicarPorcentaje (aplicarPorcentaje cuota porcentaje95) porcentajeProrrata

example : cuotaDeducibleTras95y96 (euros 1000) 100 80 = euros 800 := by decide
example : cuotaDeducibleTras95y96 (euros 1000) 50 80 = euros 400 := by decide
example : cuotaDeducibleTras95y96 (euros 1000) 0 80 = 0 := by decide

/-! ## Artículo 97. Requisitos formales de la deducción -/

/-- [LIVA 97.Uno] Documentos que se consideran justificativos del derecho a la deducción. -/
inductive DocumentoJustificativo where
  /-- 1.º La factura original expedida por quien realice la entrega o preste el servicio, o en su
  nombre y por su cuenta por su cliente o por un tercero. -/
  | facturaOriginal
  /-- 2.º La factura original de una entrega que dé lugar a una adquisición intracomunitaria sujeta. -/
  | facturaDeAdquisicionIntracomunitaria
  /-- 3.º En las importaciones, el documento en el que conste la liquidación practicada por la
  Administración. -/
  | documentoDeLiquidacionDeLaImportacion
  /-- 3.º, segunda parte: en las operaciones asimiladas a las importaciones, la autoliquidación. -/
  | autoliquidacionDeLaOperacionAsimilada
  /-- 4.º La factura original o el justificante contable de las operaciones de los números 2.º, 3.º y
  4.º del art. 84.Uno y del art. 140 quinque. -/
  | facturaOJustificanteContableDeLaInversionDelSujetoPasivo
  /-- 5.º El recibo original firmado por el titular de la explotación agrícola, forestal, ganadera o
  pesquera del art. 134.Tres. -/
  | reciboDelTitularDeLaExplotacion
  /-- Ningún documento justificativo. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIVA 97.Uno.2.º y 4.º] Los documentos de la adquisición intracomunitaria y de la inversión del
sujeto pasivo exigen que la operación esté consignada en la declaración-liquidación del art.
164.Uno.6.º -/
def DocumentoJustificativo.exigeConsignacionEnLaAutoliquidacion : DocumentoJustificativo → Bool
  | .facturaDeAdquisicionIntracomunitaria => true
  | .facturaOJustificanteContableDeLaInversionDelSujetoPasivo => true
  | _ => false

/-- [LIVA 97] Documento aportado por el sujeto pasivo. -/
structure Documento where
  clase : DocumentoJustificativo := .ninguno
  /-- [LIVA 97.Dos] Cumple todos y cada uno de los requisitos establecidos legal y
  reglamentariamente. -/
  cumpleTodosLosRequisitos : Bool := true
  /-- [LIVA 97.Dos] Se ha producido la correspondiente rectificación del documento. -/
  rectificado : Bool := false
  /-- [LIVA 97.Uno.2.º y 4.º] La operación está consignada en la declaración-liquidación. -/
  consignadaEnLaAutoliquidacion : Bool := false
  /-- [LIVA 97.Tres] Cuota tributaria expresa y separadamente consignada en el documento. -/
  cuotaConsignada : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 97.Dos] ¿Justifica el documento el derecho a la deducción? Sólo si es uno de los del
apartado uno, cumple todos los requisitos —o se ha rectificado— y, cuando el número lo exige, la
operación está consignada en la autoliquidación. -/
def Documento.justifica (d : Documento) : Bool :=
  d.clase != .ninguno && (d.cumpleTodosLosRequisitos || d.rectificado) &&
    (!d.clase.exigeConsignacionEnLaAutoliquidacion || d.consignadaEnLaAutoliquidacion)

/-- [LIVA 97.Tres] Cuota deducible con un documento: ninguna si no justifica y, si justifica, sin
superar la cuota expresa y separadamente consignada. -/
def Documento.deduccionAdmisible (d : Documento) (cuotaSoportada : Centimos) : Centimos :=
  if d.justifica then minCentimos cuotaSoportada d.cuotaConsignada else 0

/-- Una factura completa por 2.100 € de cuota. -/
def facturaCompleta : Documento := { clase := .facturaOriginal, cuotaConsignada := euros 2100 }

/-- Una factura a la que le falta algún requisito y que no se ha rectificado. -/
def facturaIncompleta : Documento :=
  { clase := .facturaOriginal, cumpleTodosLosRequisitos := false, cuotaConsignada := euros 2100 }

/-- La misma factura incompleta, ya rectificada. -/
def facturaRectificada : Documento :=
  { clase := .facturaOriginal, cumpleTodosLosRequisitos := false, rectificado := true,
    cuotaConsignada := euros 2100 }

/-- El documento de una importación, con la liquidación de la Administración. -/
def documentoDeImportacion : Documento :=
  { clase := .documentoDeLiquidacionDeLaImportacion, cuotaConsignada := euros 1200 }

/-- La factura de una adquisición intracomunitaria no consignada en la autoliquidación. -/
def facturaIntracomunitariaSinConsignar : Documento :=
  { clase := .facturaDeAdquisicionIntracomunitaria, cuotaConsignada := euros 1200 }

/-- La misma factura intracomunitaria, ya consignada en la autoliquidación. -/
def facturaIntracomunitariaConsignada : Documento :=
  { clase := .facturaDeAdquisicionIntracomunitaria, consignadaEnLaAutoliquidacion := true,
    cuotaConsignada := euros 1200 }

example : Documento.justifica facturaCompleta = true := by decide
example : Documento.justifica facturaIncompleta = false := by decide
example : Documento.justifica facturaRectificada = true := by decide
example : Documento.justifica documentoDeImportacion = true := by decide
example : Documento.justifica facturaIntracomunitariaSinConsignar = false := by decide
example : Documento.justifica facturaIntracomunitariaConsignada = true := by decide
example : Documento.justifica {} = false := by decide
example : Documento.deduccionAdmisible facturaCompleta (euros 2100) = euros 2100 := by decide
example : Documento.deduccionAdmisible facturaCompleta (euros 2500) = euros 2100 := by decide
example : Documento.deduccionAdmisible facturaIncompleta (euros 2100) = 0 := by decide

/-- [LIVA 97.Dos] Un documento que no cumple todos y cada uno de los requisitos no justifica el
derecho a la deducción salvo rectificación. -/
theorem sin_requisitos_ni_rectificacion_no_justifica (d : Documento)
    (h : d.cumpleTodosLosRequisitos = false) (hr : d.rectificado = false) : d.justifica = false := by
  simp [Documento.justifica, h, hr]

/-- [LIVA 97.Tres] La deducción nunca supera la cuota expresa y separadamente consignada en el
documento justificativo. -/
theorem deduccion_admisible_acotada (d : Documento) (cuota : Centimos) :
    Documento.deduccionAdmisible d cuota ≤ d.cuotaConsignada := by
  unfold Documento.deduccionAdmisible
  split
  · exact minCentimos_le_derecha cuota d.cuotaConsignada
  · exact Nat.zero_le d.cuotaConsignada

/-- [LIVA 97.Cuatro] Bienes o servicios adquiridos en común por varias personas: cada adquirente
deduce su parte si en el original y en cada duplicado consta, de forma distinta y separada, la porción
de base imponible y cuota repercutida a cada destinatario. -/
structure AdquisicionEnComun where
  /-- Cuota repercutida a cada destinatario, en el orden de los adquirentes. -/
  cuotas : List Centimos := []
  /-- En el original y en cada uno de los ejemplares duplicados consta, en forma distinta y separada,
  la porción de base imponible y cuota de cada destinatario. -/
  constaSeparadamenteEnLaFactura : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 97.Cuatro] Cuota que puede deducir el adquirente que ocupa la posición `i`. -/
def AdquisicionEnComun.cuotaDe (a : AdquisicionEnComun) (i : Nat) : Centimos :=
  if a.constaSeparadamenteEnLaFactura then a.cuotas.getD i 0 else 0

example : AdquisicionEnComun.cuotaDe
    { cuotas := [euros 100, euros 200], constaSeparadamenteEnLaFactura := true } 1 = euros 200 := by
  decide
example : AdquisicionEnComun.cuotaDe { cuotas := [euros 100], constaSeparadamenteEnLaFactura := true }
    3 = 0 := by decide
example : AdquisicionEnComun.cuotaDe { cuotas := [euros 100] } 0 = 0 := by decide

/-- [LIVA 97.Cuatro] Sin la constancia separada de la porción de cada destinatario, ninguno de los
adquirentes en común puede deducir. -/
theorem adquisicion_en_comun_sin_constancia_no_deduce (a : AdquisicionEnComun) (i : Nat)
    (h : a.constaSeparadamenteEnLaFactura = false) : a.cuotaDe i = 0 := by
  simp [AdquisicionEnComun.cuotaDe, h]

/-- [LIVA 97.Dos] El derecho a la deducción de las cuotas justificadas con un documento rectificativo sólo
puede ejercerse en el período impositivo en que se recibe dicho documento o en los siguientes, siempre que
no haya transcurrido el plazo de cuatro años del art. 100. -/
def admisibleLaDeduccionConDocumentoRectificativo (anioDeNacimiento anioDeRecepcionDelDocumento
    anioDeEjercicio : Nat) : Bool :=
  anioDeRecepcionDelDocumento ≤ anioDeEjercicio && anioDeEjercicio ≤ anioDeNacimiento + 4

example : admisibleLaDeduccionConDocumentoRectificativo 2026 2027 2029 = true := by decide
example : admisibleLaDeduccionConDocumentoRectificativo 2026 2027 2031 = false := by decide
example : admisibleLaDeduccionConDocumentoRectificativo 2026 2027 2026 = false := by decide
example : admisibleLaDeduccionConDocumentoRectificativo 2026 2027 2030 = true := by decide

/-- [LIVA 97.Dos] La deducción con documento rectificativo no puede adelantarse al período en que se recibe
el documento. -/
theorem la_rectificacion_no_se_adelanta (nacimiento recepcion ejercicio : Nat)
    (h : ejercicio < recepcion) :
    admisibleLaDeduccionConDocumentoRectificativo nacimiento recepcion ejercicio = false := by
  unfold admisibleLaDeduccionConDocumentoRectificativo
  rw [Bool.and_eq_false_iff]
  exact Or.inl (by simp [Nat.not_le.mpr h])

/-! ## Artículo 98. Nacimiento del derecho a deducir -/

/-- [LIVA 98] Supuestos de nacimiento del derecho a la deducción. El apartado 2 está derogado y no
tiene constructor. -/
inductive SupuestoDeNacimiento where
  /-- 98.Uno: el derecho nace cuando se devengan las cuotas deducibles. -/
  | alDevengarseLasCuotas
  /-- 98.Tres: en las entregas de medios de transporte nuevos realizadas ocasionalmente por las
  personas del art. 5.Uno.e), el derecho nace al efectuar la entrega. -/
  | entregaOcasionalDeMedioDeTransporteNuevo
  /-- 98.Cuatro: en los objetos de arte, antigüedades y objetos de colección del art. 135.Dos, el
  derecho nace al devengarse el impuesto de las entregas de dichos bienes. -/
  | entregaDeObjetosDeArteAntiguedadesYColeccion
  /-- 98.Cinco: en los bienes y servicios del art. 146 que redundan en beneficio del viajero y se
  destinan a una operación no sometida al régimen especial de las agencias de viajes (art. 147), el
  derecho nace al devengarse el impuesto de dicha operación. -/
  | operacionDeAgenciaDeViajesNoSometidaAlRegimenEspecial
  deriving Repr, DecidableEq

/-- [LIVA 98.Uno] El derecho nace con el devengo de las cuotas deducibles, salvo en los supuestos de
los apartados tres a cinco. -/
def SupuestoDeNacimiento.naceConElDevengo : SupuestoDeNacimiento → Bool
  | .alDevengarseLasCuotas => true
  | _ => false

example : SupuestoDeNacimiento.alDevengarseLasCuotas.naceConElDevengo = true := by decide
example : SupuestoDeNacimiento.entregaOcasionalDeMedioDeTransporteNuevo.naceConElDevengo = false := by
  decide
example : SupuestoDeNacimiento.operacionDeAgenciaDeViajesNoSometidaAlRegimenEspecial.naceConElDevengo =
    false := by decide

/-- [LIVA 98] Fecha de nacimiento del derecho: la del devengo, salvo en los supuestos de los apartados
tres a cinco, en que es la del hecho que cada uno señala. -/
def fechaDeNacimiento (supuesto : SupuestoDeNacimiento) (devengo hecho : Fecha) : Fecha :=
  if supuesto.naceConElDevengo then devengo else hecho

/-- Un devengo del 10 de enero de 2026. -/
def devengoDeEnero : Fecha := { anio := 2026, mes := 1, dia := 10 }

/-- Una entrega ocasional de un medio de transporte nuevo el 20 de marzo de 2026. -/
def entregaDeMarzo : Fecha := { anio := 2026, mes := 3, dia := 20 }

example : fechaDeNacimiento .alDevengarseLasCuotas devengoDeEnero entregaDeMarzo =
    devengoDeEnero := by decide
example : fechaDeNacimiento .entregaOcasionalDeMedioDeTransporteNuevo devengoDeEnero entregaDeMarzo =
    entregaDeMarzo := by decide

/-- [LIVA 98.Tres] En las entregas ocasionales de medios de transporte nuevos el derecho no nace con
el devengo, sino al efectuar la entrega. -/
theorem la_entrega_ocasional_desplaza_el_nacimiento (devengo hecho : Fecha) :
    fechaDeNacimiento .entregaOcasionalDeMedioDeTransporteNuevo devengo hecho = hecho := by
  simp [fechaDeNacimiento, SupuestoDeNacimiento.naceConElDevengo]

/-- [LIVA 98.Uno] En la regla general el derecho nace en la fecha del devengo. -/
theorem la_regla_general_nace_con_el_devengo (devengo hecho : Fecha) :
    fechaDeNacimiento .alDevengarseLasCuotas devengo hecho = devengo := by
  simp [fechaDeNacimiento, SupuestoDeNacimiento.naceConElDevengo]

/-! ## Artículo 99. Ejercicio del derecho a la deducción -/

/-- [LIVA 99.Uno] Diferencia del período de liquidación entre el montante total de las cuotas
deducibles soportadas y el importe total de las cuotas devengadas en el mismo período, con signo:
positiva si hay saldo a favor del sujeto pasivo y negativa si queda cuota a ingresar. -/
def cuotaDiferencialDelPeriodo (deducibles devengadas : Centimos) : Saldo :=
  if deducibles < devengadas then -((devengadas - deducibles : Centimos) : Saldo)
  else ((deducibles - devengadas : Centimos) : Saldo)

example : cuotaDiferencialDelPeriodo (euros 1000) (euros 1200) = -20000 := by decide
example : cuotaDiferencialDelPeriodo (euros 1500) (euros 1200) = 30000 := by decide
example : cuotaDiferencialDelPeriodo (euros 1000) (euros 1000) = 0 := by decide

/-- [LIVA 99.Uno] Si las cuotas deducibles no superan las devengadas, la cuota diferencial del período
no es positiva. -/
theorem cuota_diferencial_no_positiva (a b : Centimos) (h : a ≤ b) :
    cuotaDiferencialDelPeriodo a b ≤ 0 := by
  unfold cuotaDiferencialDelPeriodo
  rcases Nat.lt_or_eq_of_le h with hlt | heq
  · rw [ite_eq_left hlt]
    exact Int.neg_nonpos_of_nonneg (Int.natCast_nonneg _)
  · subst heq
    rw [ite_eq_right (Nat.lt_irrefl _), Nat.sub_self]
    exact Int.le_refl 0

/-- [LIVA 99.Uno] Cuando las cuotas deducibles superan a las devengadas hay saldo a favor del sujeto
pasivo, que es lo que el art. 99.Cinco compensa o devuelve. -/
theorem saldo_a_favor_si_deducibles_superan (a b : Centimos) (h : b < a) :
    0 < cuotaDiferencialDelPeriodo a b := by
  unfold cuotaDiferencialDelPeriodo
  rw [ite_eq_right (Nat.not_lt.mpr (Nat.le_of_lt h))]
  exact Int.natCast_pos.mpr (Nat.sub_pos_of_lt h)

/-- [LIVA 99.Dos] Destino previsible de los bienes y servicios adquiridos y destino real posterior. -/
structure DestinoPrevisible where
  /-- Destino previsible al tiempo de la deducción. -/
  previsible : UsoOperacion := .interiorSujetaYNoExenta
  /-- Destino real posterior. -/
  real : UsoOperacion := .interiorSujetaYNoExenta
  /-- [LIVA 99.Dos, párrafo 2.º] Destrucción o pérdida de los bienes adquiridos o importados por causa
  no imputable al sujeto pasivo debidamente justificada. -/
  destruccionOPerdidaJustificada : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 99.Dos] La deducción se rectifica si el destino real es distinto del previsible, salvo en
los supuestos de destrucción o pérdida justificadas. -/
def DestinoPrevisible.requiereRectificacion (d : DestinoPrevisible) : Bool :=
  !(d.real == d.previsible) && !d.destruccionOPerdidaJustificada

/-- Un bien destinado a operaciones con derecho que acaba en operaciones exentas no comprendidas. -/
def destinoAlterado : DestinoPrevisible := { real := .interiorExentaNoComprendida }

/-- El mismo bien, destruido por causa justificada antes de cambiar de destino. -/
def destinoAlteradoYDestruido : DestinoPrevisible :=
  { real := .interiorExentaNoComprendida, destruccionOPerdidaJustificada := true }

example : DestinoPrevisible.requiereRectificacion {} = false := by decide
example : DestinoPrevisible.requiereRectificacion destinoAlterado = true := by decide
example : DestinoPrevisible.requiereRectificacion destinoAlteradoYDestruido = false := by decide

/-- [LIVA 99.Dos] La destrucción o pérdida justificada de los bienes no obliga a rectificar la
deducción practicada según el destino previsible. -/
theorem destruccion_justificada_no_obliga_a_rectificar (d : DestinoPrevisible)
    (h : d.destruccionOPerdidaJustificada = true) : d.requiereRectificacion = false := by
  simp [DestinoPrevisible.requiereRectificacion, h]

/-- [LIVA 99.Dos] Un destino real distinto del previsible obliga a rectificar la deducción. -/
theorem destino_distinto_obliga_a_rectificar (d : DestinoPrevisible) (h : d.real ≠ d.previsible)
    (hd : d.destruccionOPerdidaJustificada = false) : d.requiereRectificacion = true := by
  simp [DestinoPrevisible.requiereRectificacion, h, hd]

/-- [LIVA 99.Tres] Vencimiento del plazo de cuatro años contado a partir del nacimiento del derecho: el
mismo día y mes, cuatro años después. -/
def vencimientoDelPlazoDeCuatroAnios (nacimiento : Fecha) : Fecha :=
  { anio := nacimiento.anio + 4, mes := nacimiento.mes, dia := nacimiento.dia }

/-- [LIVA 99.Tres] ¿Puede ejercitarse el derecho en la fecha de la declaración-liquidación? Se admite el
propio día del vencimiento, porque el plazo todavía no ha transcurrido cuando empieza ese día. -/
def dentroDelPlazoDeCuatroAnios (nacimiento ejercicio : Fecha) : Bool :=
  ejercicio.le (vencimientoDelPlazoDeCuatroAnios nacimiento)

/-- Una cuota soportada el 15 de junio de 2026: el plazo vence el 15 de junio de 2030. -/
def nacimientoDeJunio2026 : Fecha := { anio := 2026, mes := 6, dia := 15 }

example : dentroDelPlazoDeCuatroAnios nacimientoDeJunio2026 { anio := 2030, mes := 6, dia := 15 } =
    true := by decide
example : dentroDelPlazoDeCuatroAnios nacimientoDeJunio2026 { anio := 2030, mes := 6, dia := 16 } =
    false := by decide
example : dentroDelPlazoDeCuatroAnios nacimientoDeJunio2026 { anio := 2030, mes := 6, dia := 14 } =
    true := by decide
example : dentroDelPlazoDeCuatroAnios nacimientoDeJunio2026 { anio := 2031, mes := 1, dia := 1 } =
    false := by decide
example : dentroDelPlazoDeCuatroAnios nacimientoDeJunio2026 nacimientoDeJunio2026 = true := by decide

/-- [LIVA 99.Tres] El propio día del vencimiento del plazo de cuatro años todavía permite ejercitar el
derecho. -/
theorem el_dia_del_vencimiento_esta_en_plazo (nacimiento : Fecha) :
    dentroDelPlazoDeCuatroAnios nacimiento (vencimientoDelPlazoDeCuatroAnios nacimiento) = true := by
  unfold dentroDelPlazoDeCuatroAnios
  cases nacimiento with
  | mk a m d => unfold Fecha.le; simp

/-- [LIVA 99.Tres] La declaración-liquidación del período en que nace el derecho está siempre en plazo. -/
theorem el_periodo_del_nacimiento_esta_en_plazo (nacimiento : Fecha) :
    dentroDelPlazoDeCuatroAnios nacimiento nacimiento = true := by
  unfold dentroDelPlazoDeCuatroAnios vencimientoDelPlazoDeCuatroAnios
  cases nacimiento with
  | mk a m d => unfold Fecha.le; simp

/-- [LIVA 99.Tres] En las ventas ocasionales del art. 5.Uno.e) el derecho sólo puede ejercitarse en la
declaración del período en que se realiza la entrega. -/
def esElPeriodoDeLaEntregaOcasional (periodoDeLaEntrega periodoDeEjercicio : Nat) : Bool :=
  periodoDeEjercicio == periodoDeLaEntrega

example : esElPeriodoDeLaEntregaOcasional 3 3 = true := by decide
example : esElPeriodoDeLaEntregaOcasional 3 4 = false := by decide

/-- [LIVA 99.Cuatro] Momento en que las cuotas deducibles se entienden soportadas. -/
inductive MomentoDeSoporte where
  /-- 99.Cuatro, párrafo 1.º: cuando el empresario recibe la factura o demás documentos
  justificativos. -/
  | alRecibirLaFactura
  /-- 99.Cuatro, párrafo 2.º: si el devengo es posterior a la recepción, cuando se devenga. -/
  | alDevengarseElImpuesto
  /-- 99.Cuatro, párrafo 3.º: en el supuesto del art. 98.Cuatro, cuando nace el derecho. -/
  | alNacerElDerecho
  deriving Repr, DecidableEq

/-- [LIVA 99.Cuatro] Fecha en que las cuotas se entienden soportadas. -/
def fechaDeSoporte (devengoPosteriorALaRecepcion esObjetoDeArteDel98Cuatro : Bool)
    (recepcion devengo nacimiento : Fecha) : Fecha :=
  if esObjetoDeArteDel98Cuatro then nacimiento
  else if devengoPosteriorALaRecepcion then devengo
  else recepcion

/-- Una factura recibida el 5 de febrero de 2026. -/
def recepcionDeFebrero : Fecha := { anio := 2026, mes := 2, dia := 5 }

example : fechaDeSoporte false false recepcionDeFebrero devengoDeEnero recepcionDeFebrero =
    recepcionDeFebrero := by decide
example : fechaDeSoporte true false recepcionDeFebrero devengoDeEnero recepcionDeFebrero =
    devengoDeEnero := by decide
example : fechaDeSoporte true true recepcionDeFebrero devengoDeEnero entregaDeMarzo =
    entregaDeMarzo := by decide

/-- [LIVA 99.Cuatro] Si el devengo es posterior a la recepción de la factura, las cuotas se entienden
soportadas cuando se devengan. -/
theorem el_devengo_posterior_manda (recepcion devengo nacimiento : Fecha) :
    fechaDeSoporte true false recepcion devengo nacimiento = devengo := by
  simp [fechaDeSoporte]

/-- [LIVA 99.Cinco] Exceso de las deducciones procedentes sobre las cuotas devengadas en un período de
liquidación y su compensación en declaraciones posteriores. -/
structure ExcesoAFavor where
  /-- Saldo a favor originado en el período. -/
  importe : Centimos := 0
  /-- Año de la declaración-liquidación en que se origina el exceso. -/
  anioDeOrigen : Nat := 0
  /-- Año de la declaración-liquidación en que se pretende compensar. -/
  anioDeCompensacion : Nat := 0
  /-- 99.Cinco, párrafo 2.º: el sujeto pasivo opta por la devolución del saldo del capítulo II. -/
  optaPorLaDevolucion : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 99.Cinco] El exceso puede compensarse en las declaraciones posteriores siempre que no hayan
transcurrido cuatro años desde la presentación de la declaración en que se originó, y no puede
compensarse si se ha optado por la devolución. -/
def ExcesoAFavor.compensable (e : ExcesoAFavor) : Bool :=
  !e.optaPorLaDevolucion && e.anioDeCompensacion ≤ e.anioDeOrigen + 4

/-- Un exceso originado en 2026 que se compensa en 2030. -/
def excesoDe2026 : ExcesoAFavor := { importe := euros 3000, anioDeOrigen := 2026, anioDeCompensacion := 2030 }

example : ExcesoAFavor.compensable excesoDe2026 = true := by decide
example : ExcesoAFavor.compensable { anioDeOrigen := 2026, anioDeCompensacion := 2031 } = false := by
  decide
/-- El mismo exceso, con opción por la devolución del saldo. -/
def excesoQueOptaPorLaDevolucion : ExcesoAFavor :=
  { anioDeOrigen := 2026, anioDeCompensacion := 2027, optaPorLaDevolucion := true }

example : ExcesoAFavor.compensable excesoQueOptaPorLaDevolucion = false := by decide

/-- [LIVA 99.Cinco] Optar por la devolución impide compensar el exceso en declaraciones posteriores. -/
theorem la_opcion_por_la_devolucion_excluye_la_compensacion (e : ExcesoAFavor)
    (h : e.optaPorLaDevolucion = true) : e.compensable = false := by
  simp [ExcesoAFavor.compensable, h]

/-- [LIVA 99.Cinco] La compensación cabe dentro de los cuatro años siguientes a la declaración en que se
originó el exceso. -/
theorem compensacion_dentro_de_cuatro_anios (e : ExcesoAFavor) (h : e.anioDeCompensacion ≤ e.anioDeOrigen + 4)
    (hd : e.optaPorLaDevolucion = false) : e.compensable = true := by
  simp [ExcesoAFavor.compensable, h, hd]

/-- [LIVA 99.Cinco] Fuera de los cuatro años el exceso ya no puede compensarse. -/
theorem compensacion_fuera_de_plazo (e : ExcesoAFavor)
    (h : e.anioDeOrigen + 4 < e.anioDeCompensacion) : e.compensable = false := by
  have hle : ¬ e.anioDeCompensacion ≤ e.anioDeOrigen + 4 := Nat.not_le.mpr h
  simp [ExcesoAFavor.compensable, hle]

/-! ## Artículo 100. Caducidad del derecho a la deducción -/

/-- [LIVA 100] Caducidad del derecho a la deducción: caduca si no se ejercita en los plazos y cuantías
del art. 99, salvo que la procedencia o la cuantía estén pendientes de una controversia en vía
administrativa o jurisdiccional, en cuyo caso el plazo corre desde que la resolución o sentencia son
firmes. -/
structure Caducidad where
  /-- Fecha de nacimiento del derecho (art. 98). -/
  nacimiento : Fecha := { anio := 2026, mes := 1, dia := 1 }
  /-- Fecha de la declaración-liquidación en que se pretende ejercitar. -/
  ejercicio : Fecha := { anio := 2026, mes := 1, dia := 1 }
  /-- 100, párrafo 2.º: la procedencia del derecho o su cuantía están pendientes de una controversia en
  vía administrativa o jurisdiccional. -/
  controversiaPendiente : Bool := false
  /-- Fecha en que la resolución o la sentencia son firmes. -/
  firmeza : Fecha := { anio := 2026, mes := 1, dia := 1 }
  deriving Repr, DecidableEq

/-- [LIVA 100] ¿Ha caducado el derecho? Sin controversia, a los cuatro años del nacimiento; con
controversia, a los cuatro años desde la firmeza. -/
def Caducidad.caducado (c : Caducidad) : Bool :=
  if c.controversiaPendiente then !(dentroDelPlazoDeCuatroAnios c.firmeza c.ejercicio)
  else !(dentroDelPlazoDeCuatroAnios c.nacimiento c.ejercicio)

/-- Un derecho nacido en 2026 que se pretende ejercitar en 2030. -/
def caducidadEnPlazo : Caducidad :=
  { nacimiento := nacimientoDeJunio2026, ejercicio := { anio := 2030, mes := 6, dia := 15 } }

/-- El mismo derecho ejercitado un día después del vencimiento. -/
def caducidadFueraDePlazo : Caducidad :=
  { nacimiento := nacimientoDeJunio2026, ejercicio := { anio := 2030, mes := 6, dia := 16 } }

/-- Una controversia pendiente que quedó firme en 2031 y se ejercita en 2035. -/
def caducidadConControversia : Caducidad :=
  { nacimiento := nacimientoDeJunio2026, controversiaPendiente := true,
    firmeza := { anio := 2031, mes := 3, dia := 1 }, ejercicio := { anio := 2035, mes := 1, dia := 1 } }

example : Caducidad.caducado caducidadEnPlazo = false := by decide
example : Caducidad.caducado caducidadFueraDePlazo = true := by decide
example : Caducidad.caducado caducidadConControversia = false := by decide
/-- La misma controversia, con el derecho ejercitado fuera del plazo contado desde el nacimiento. -/
def caducidadConControversiaFueraDePlazo : Caducidad :=
  { caducidadConControversia with ejercicio := { anio := 2030, mes := 6, dia := 16 } }

example : Caducidad.caducado caducidadConControversiaFueraDePlazo = false := by decide

/-- [LIVA 100] Sin controversia, el derecho caduca cuando se ejercita fuera del plazo de cuatro años
del art. 99. -/
theorem caduca_fuera_del_plazo_de_cuatro_anios (c : Caducidad)
    (h : c.controversiaPendiente = false)
    (hplazo : dentroDelPlazoDeCuatroAnios c.nacimiento c.ejercicio = false) : c.caducado = true := by
  simp [Caducidad.caducado, h, hplazo]

/-- [LIVA 100] Con controversia pendiente, el plazo se cuenta desde la firmeza de la resolución o
sentencia: ejercitar en 2035 un derecho nacido en 2026 no ha caducado si la firmeza es de 2031. -/
theorem la_controversia_desplaza_el_plazo :
    Caducidad.caducado caducidadConControversia = false ∧
      Caducidad.caducado caducidadFueraDePlazo = true := by decide

/-- [LIVA 100] Si el derecho se ejercita dentro del plazo, no ha caducado. -/
theorem no_caduca_dentro_del_plazo (c : Caducidad) (h : c.controversiaPendiente = false)
    (hplazo : dentroDelPlazoDeCuatroAnios c.nacimiento c.ejercicio = true) : c.caducado = false := by
  simp [Caducidad.caducado, h, hplazo]

/-! ## Artículo 101. Régimen de deducciones en sectores diferenciados de la actividad -/

/-- [LIVA 101.Uno] Actividad económica con su grupo de la Clasificación Nacional de Actividades
Económicas, su porcentaje de deducción del art. 104 y su volumen de operaciones. -/
structure Actividad where
  /-- Grupo de la Clasificación Nacional de Actividades Económicas (art. 9.1.º.c).a')). -/
  grupoCNAE : Nat := 0
  /-- Porcentaje de deducción del art. 104, ya redondeado por exceso. -/
  porcentajeDeduccion : Nat := 0
  /-- Volumen de operaciones del año precedente, para la regla de la actividad accesoria. -/
  volumenOperaciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 9.1.º.c).a')] [LIVA 101.Uno] Diferencia en puntos porcentuales entre dos porcentajes de
deducción. -/
def diferenciaDePuntos (a b : Nat) : Nat :=
  if a ≤ b then b - a else a - b

example : diferenciaDePuntos 80 30 = 50 := by decide
example : diferenciaDePuntos 30 80 = 50 := by decide
example : diferenciaDePuntos 80 29 = 51 := by decide
example : diferenciaDePuntos 42 42 = 0 := by decide

/-- [LIVA 9.1.º.c).a')] Los regímenes de deducción se consideran distintos si los porcentajes difieren
en **más de 50 puntos porcentuales**; con 50 exactos no lo son. -/
def regimenesDeDeduccionDistintos (p q : Nat) : Bool :=
  diferenciaDePuntos p q > 50

example : regimenesDeDeduccionDistintos 80 30 = false := by decide
example : regimenesDeDeduccionDistintos 80 29 = true := by decide
example : regimenesDeDeduccionDistintos 100 0 = true := by decide
example : regimenesDeDeduccionDistintos 0 100 = true := by decide

/-- [LIVA 9.1.º.c).a')] Actividad accesoria: la que en el año precedente no excedió del 15 por 100 del
volumen de operaciones de la principal y además contribuye a su realización. Sigue el mismo régimen que
la principal. -/
def esActividadAccesoria (volumenAccesoria volumenPrincipal : Centimos) (contribuye : Bool) : Bool :=
  contribuye && 100 * volumenAccesoria ≤ 15 * volumenPrincipal

example : esActividadAccesoria (euros 15000) (euros 100000) true = true := by decide
example : esActividadAccesoria (euros 15001) (euros 100000) true = false := by decide
example : esActividadAccesoria (euros 1000) (euros 100000) false = false := by decide

/-- [LIVA 101.Uno] ¿Forma la actividad `otra` un sector diferenciado respecto de la principal? Se exige
que tenga asignado un grupo distinto de la CNAE y que los regímenes de deducción sean distintos, es
decir, más de 50 puntos porcentuales de diferencia. -/
def sectorDiferenciado (principal otra : Actividad) : Bool :=
  otra.grupoCNAE != principal.grupoCNAE &&
    regimenesDeDeduccionDistintos principal.porcentajeDeduccion otra.porcentajeDeduccion

/-- Una tienda con prorrata del 80 por 100 (grupo 47 de la CNAE). -/
def actividadComercial : Actividad := { grupoCNAE := 47, porcentajeDeduccion := 80 }

/-- Una actividad financiera del mismo sujeto pasivo, con prorrata del 30 por 100 (grupo 64). -/
def actividadFinanciera : Actividad := { grupoCNAE := 64, porcentajeDeduccion := 30 }

/-- Otra actividad del grupo 64 con prorrata del 29 por 100. -/
def actividadFinancieraMuyExenta : Actividad := { grupoCNAE := 64, porcentajeDeduccion := 29 }

/-- Otra tienda del grupo 47, con prorrata del 10 por 100. -/
def actividadComercialConProrrataBaja : Actividad := { grupoCNAE := 47, porcentajeDeduccion := 10 }

example : sectorDiferenciado actividadComercial actividadFinanciera = false := by decide
example : sectorDiferenciado actividadComercial actividadFinancieraMuyExenta = true := by decide
example : sectorDiferenciado actividadComercial actividadComercialConProrrataBaja = false := by decide

/-- [LIVA 101.Uno] Con grupos distintos pero exactamente 50 puntos de diferencia, la actividad no
constituye un sector diferenciado: la ley exige «más de 50». -/
theorem cincuenta_puntos_exactos_no_diferencian :
    sectorDiferenciado actividadComercial actividadFinanciera = false := by decide

/-- [LIVA 101.Uno] Con 51 puntos de diferencia y grupo distinto, la actividad sí constituye un sector
diferenciado. -/
theorem cincuenta_y_un_puntos_diferencian :
    sectorDiferenciado actividadComercial actividadFinancieraMuyExenta = true := by decide

/-- [LIVA 101.Uno] El mismo grupo de la CNAE nunca constituye un sector diferenciado, aunque los
porcentajes difieran en más de 50 puntos. -/
theorem mismo_grupo_nunca_es_sector_diferenciado (p q : Nat) :
    sectorDiferenciado { grupoCNAE := 47, porcentajeDeduccion := p }
      { grupoCNAE := 47, porcentajeDeduccion := q } = false := by
  simp [sectorDiferenciado]

/-- [LIVA 101.Uno] Operaciones de los sectores diferenciados según el régimen al que están acogidas, a
efectos del porcentaje aplicable a las adquisiciones de uso común. -/
inductive RegimenDeLaOperacion where
  /-- Actividad en el régimen general. -/
  | regimenGeneral
  /-- Régimen especial de la agricultura, ganadería y pesca. -/
  | agriculturaGanaderiaYPesca
  /-- Régimen especial del recargo de equivalencia. -/
  | recargoDeEquivalencia
  /-- Sector diferenciado de grupo de entidades, que no se tiene en cuenta. -/
  | grupoDeEntidades
  deriving Repr, DecidableEq

/-- [LIVA 101.Uno] A efectos del porcentaje de las adquisiciones de uso común, no originan el derecho a
deducir las operaciones del régimen especial de la agricultura, ganadería y pesca ni las del recargo de
equivalencia, y no se tienen en cuenta las del sector de grupo de entidades. -/
def RegimenDeLaOperacion.computaEnElPorcentajeComun : RegimenDeLaOperacion → Bool
  | .regimenGeneral => true
  | _ => false

example : RegimenDeLaOperacion.regimenGeneral.computaEnElPorcentajeComun = true := by decide
example : RegimenDeLaOperacion.agriculturaGanaderiaYPesca.computaEnElPorcentajeComun = false := by
  decide
example : RegimenDeLaOperacion.recargoDeEquivalencia.computaEnElPorcentajeComun = false := by decide
example : RegimenDeLaOperacion.grupoDeEntidades.computaEnElPorcentajeComun = false := by decide

/-- [LIVA 101.Uno] Adquisiciones destinadas simultáneamente al régimen especial simplificado y al de la
agricultura, ganadería y pesca o al recargo de equivalencia: el porcentaje a efectos del régimen
simplificado es del 50 por 100 si la afectación se produce respecto de dos de los citados regímenes
especiales, y de un tercio en otro caso.

Simplificación: el tercio se aplica dividiendo la cuota entre tres, porque el texto no fija el redondeo
de esa fracción —el del art. 104.Dos es sólo para la prorrata—.
Caso: una cuota de 300 € da 150 € si la afectación es a dos regímenes especiales y 100 € si es a uno
solo.
Fuente: LIVA art. 101.Uno, párrafo quinto. -/
def deduccionParaElRegimenSimplificado (cuota : Centimos) (dosRegimenesEspeciales : Bool) : Centimos :=
  if dosRegimenesEspeciales then aplicarPorcentaje cuota 50 else cuota / 3

example : deduccionParaElRegimenSimplificado (euros 300) true = euros 150 := by decide
example : deduccionParaElRegimenSimplificado (euros 300) false = euros 100 := by decide

/-- [LIVA 101.Dos] El montante total de las cuotas deducibles por el régimen de deducción común excede
en un 20 por 100 al que resultaría de aplicar con independencia el régimen de cada sector diferenciado.

Interpretación: el umbral se alcanza cuando el exceso llega al 20 por 100 exacto, porque la ley no añade
«más de» ni «o más» a la cifra.
Caso: con 12.000 € por el régimen común frente a 10.000 € aplicando cada sector por separado la
autorización deja de surtir efectos, y con 11.999 € no.
Fuente: LIVA art. 101.Dos, párrafo segundo. -/
def excedeEnVeintePorCiento (porElRegimenComun conIndependenciaPorSector : Centimos) : Bool :=
  100 * porElRegimenComun ≥ 120 * conIndependenciaPorSector

example : excedeEnVeintePorCiento (euros 12000) (euros 10000) = true := by decide
example : excedeEnVeintePorCiento (euros 11999) (euros 10000) = false := by decide
example : excedeEnVeintePorCiento (euros 10000) (euros 10000) = false := by decide

/-- [LIVA 101.Dos] La autorización de régimen común no surtirá efectos en el año en que el régimen común
exceda en un 20 por 100 al cálculo independiente por sectores. -/
theorem la_autorizacion_decae_con_el_veinte_por_ciento :
    excedeEnVeintePorCiento (euros 13000) (euros 10000) = true ∧
      excedeEnVeintePorCiento (euros 11900) (euros 10000) = false := by decide

/-! ## Artículo 102. Regla de prorrata -/

/-- [LIVA 102.Uno] La regla de prorrata se aplica cuando el sujeto pasivo realiza conjuntamente
operaciones que originan el derecho a la deducción y otras de análoga naturaleza que no lo habilitan. -/
def procedeLaProrrata (usos : List UsoOperacion) : Bool :=
  usos.any UsoOperacion.originaDerecho && usos.any (fun u => !u.originaDerecho)

example : procedeLaProrrata [.interiorSujetaYNoExenta] = false := by decide
example : procedeLaProrrata [.interiorExentaNoComprendida] = false := by decide
example : procedeLaProrrata [.interiorSujetaYNoExenta, .interiorExentaNoComprendida] = true := by decide
example : procedeLaProrrata [] = false := by decide

/-- [LIVA 102.Uno] Sin operaciones que no originen el derecho, la prorrata no procede: hace falta que
concurran las dos clases de operaciones. -/
theorem sin_operaciones_sin_derecho_no_hay_prorrata (usos : List UsoOperacion)
    (h : usos.any (fun u => !u.originaDerecho) = false) : procedeLaProrrata usos = false := by
  simp [procedeLaProrrata, h]

/-- [LIVA 102.Uno] Sin operaciones que originen el derecho, tampoco procede la prorrata. -/
theorem sin_operaciones_con_derecho_no_hay_prorrata (usos : List UsoOperacion)
    (h : usos.any UsoOperacion.originaDerecho = false) : procedeLaProrrata usos = false := by
  simp [procedeLaProrrata, h]

/-- [LIVA 102.Dos] Los autoconsumos del art. 9.1.º.c) que tienen por objeto bienes constitutivos de las
existencias y los del art. 9.1.º.d) se deducen íntegramente, sin pasar por la prorrata. -/
def porcentajeDelAutoconsumo (esAutoconsumoDeExistenciasDel9UnoC : Bool) (porcentajeDeProrrata : Nat) :
    Nat :=
  if esAutoconsumoDeExistenciasDel9UnoC then 100 else porcentajeDeProrrata

/-- Una cuota soportada para bienes de existencias que se autoconsumen. -/
def autoconsumoDeExistencias : Bool := true

example : porcentajeDelAutoconsumo autoconsumoDeExistencias 40 = 100 := by decide
example : porcentajeDelAutoconsumo false 40 = 40 := by decide

/-- [LIVA 102.Dos] El autoconsumo de existencias del art. 9.1.º.c) se deduce al 100 por 100 aunque la
prorrata del sujeto pasivo sea muy baja. -/
theorem el_autoconsumo_de_existencias_se_deduce_integro (porcentajeDeProrrata : Nat) :
    porcentajeDelAutoconsumo autoconsumoDeExistencias porcentajeDeProrrata = 100 := by
  simp [porcentajeDelAutoconsumo, autoconsumoDeExistencias]

/-! ## Artículo 103. Clases de prorrata y criterios de aplicación -/

/-- [LIVA 103.Uno] Modalidades de la regla de prorrata: general y especial. -/
inductive ClaseDeProrrata where
  /-- 103.Uno, párrafo 2.º: se aplica cuando no concurren las circunstancias del apartado dos. -/
  | general
  /-- 103.Dos: por opción del sujeto pasivo o por exceso del 10 por 100 de la general. -/
  | especial
  deriving Repr, DecidableEq

/-- [LIVA 103.Dos.2.º] ¿El montante total de las cuotas deducibles por la prorrata general excede en un
10 por 100 o más del que resultaría por la prorrata especial? El criterio
`prorrataEspecialConDiezExacto` decide si un 10 por 100 exacto basta (`true`, lectura del texto) o no. -/
def excedeEnDiezPorCiento (c : Criterios) (porLaGeneral porLaEspecial : Centimos) : Bool :=
  if c.prorrataEspecialConDiezExacto then 100 * porLaGeneral ≥ 110 * porLaEspecial
  else 100 * porLaGeneral > 110 * porLaEspecial

/-- [LIVA 103.Dos] La prorrata especial es aplicable si el sujeto pasivo opta por ella o si la general
excede en un 10 por 100 o más a la especial. -/
def procedeLaProrrataEspecial (c : Criterios) (optaPorLaEspecial : Bool)
    (porLaGeneral porLaEspecial : Centimos) : Bool :=
  optaPorLaEspecial || excedeEnDiezPorCiento c porLaGeneral porLaEspecial

/-- [LIVA 103.Uno] [LIVA 103.Dos] Modalidad de prorrata aplicable al sujeto pasivo. -/
def claseDeProrrata (c : Criterios) (optaPorLaEspecial : Bool)
    (porLaGeneral porLaEspecial : Centimos) : ClaseDeProrrata :=
  if procedeLaProrrataEspecial c optaPorLaEspecial porLaGeneral porLaEspecial then .especial
  else .general

example : excedeEnDiezPorCiento {} (euros 110) (euros 100) = true := by decide
example : excedeEnDiezPorCiento {} (euros 109) (euros 100) = false := by decide
example : excedeEnDiezPorCiento {} (euros 130) (euros 100) = true := by decide
example : excedeEnDiezPorCiento { prorrataEspecialConDiezExacto := false } (euros 110) (euros 100) =
    false := by decide
example : excedeEnDiezPorCiento { prorrataEspecialConDiezExacto := false } (euros 111) (euros 100) =
    true := by decide
example : excedeEnDiezPorCiento {} (euros 100) (euros 100) = false := by decide

example : claseDeProrrata {} false (euros 110) (euros 100) = .especial := by decide
example : claseDeProrrata {} false (euros 109) (euros 100) = .general := by decide
example : claseDeProrrata {} true (euros 0) (euros 0) = .especial := by decide
example : claseDeProrrata { prorrataEspecialConDiezExacto := false } false (euros 110) (euros 100) =
    .general := by decide

/-- [LIVA 103.Dos.1.º] La opción por la prorrata especial la hace aplicable aunque la general no exceda
a la especial en nada. -/
theorem la_opcion_basta_para_la_especial (c : Criterios) (g e : Centimos) :
    procedeLaProrrataEspecial c true g e = true := by
  simp [procedeLaProrrataEspecial]

/-- [LIVA 103.Dos.2.º] Un exceso del 10 por 100 exacto hace obligatoria la prorrata especial con la
lectura del texto; con la lectura estricta no. -/
theorem el_diez_por_ciento_exacto_depende_del_criterio :
    excedeEnDiezPorCiento { prorrataEspecialConDiezExacto := true } (euros 110) (euros 100) = true ∧
      excedeEnDiezPorCiento { prorrataEspecialConDiezExacto := false } (euros 110) (euros 100) = false := by
  decide

/-- [LIVA 103.Dos.2.º] Con un exceso superior al 10 por 100 la prorrata especial es obligatoria en las dos
lecturas del umbral. -/
theorem por_encima_del_diez_por_ciento_siempre_es_especial (diezExacto : Bool) :
    excedeEnDiezPorCiento { prorrataEspecialConDiezExacto := diezExacto }
      (euros 120) (euros 100) = true := by
  cases diezExacto <;> decide

/-! ## Artículo 104. La prorrata general -/

/-- [LIVA 104.Tres] Motivos por los que una operación no se computa en ninguno de los dos términos de la
prorrata general. -/
inductive ExclusionDelComputo where
  /-- 1.º Operaciones realizadas desde establecimientos permanentes situados fuera del territorio de
  aplicación del impuesto. -/
  | establecimientoPermanenteFueraDelTerritorio
  /-- 3.º Entregas y exportaciones de bienes de inversión utilizados en la actividad. -/
  | entregaDeBienDeInversion
  /-- 4.º Operaciones inmobiliarias o financieras que no constituyen actividad habitual. -/
  | inmobiliariaOFinancieraNoHabitual
  /-- 5.º Operaciones no sujetas al impuesto por el art. 7. -/
  | noSujetaAlImpuesto
  /-- 6.º Operaciones del art. 9.1.º.d) (autoconsumos de servicios). -/
  | autoconsumoDeServiciosDelArt9UnoD
  deriving Repr, DecidableEq

/-- [LIVA 104.Dos] [LIVA 104.Tres] Operación del año natural a efectos de la prorrata general. -/
structure OperacionDeProrrata where
  /-- ¿Origina el derecho a la deducción (art. 94.Uno)? -/
  conDerecho : Bool := true
  /-- Importe de la operación (art. 104.Cuatro). -/
  importe : Centimos := 0
  /-- [LIVA 104.Tres] Motivo por el que no se computa, si procede. -/
  exclusion : Option ExclusionDelComputo := none
  deriving Repr, DecidableEq

/-- [LIVA 104.Tres] ¿Se computa la operación en alguno de los dos términos? -/
def OperacionDeProrrata.computa (o : OperacionDeProrrata) : Bool :=
  o.exclusion.isNone

/-- [LIVA 104.Dos.1.º] ¿Se computa la operación en el numerador? Sólo si origina el derecho. -/
def OperacionDeProrrata.computaEnElNumerador (o : OperacionDeProrrata) : Bool :=
  o.computa && o.conDerecho

/-- [LIVA 104.Dos.1.º] Importe total del numerador: las entregas de bienes y prestaciones de servicios que
originan el derecho a la deducción. -/
def importeDelNumerador : List OperacionDeProrrata → Centimos
  | [] => 0
  | o :: os => (if o.computaEnElNumerador then o.importe else 0) + importeDelNumerador os

/-- [LIVA 104.Dos.2.º] Importe total del denominador: todas las entregas de bienes y prestaciones de
servicios, incluidas las que no originan el derecho a deducir. -/
def importeDelDenominador : List OperacionDeProrrata → Centimos
  | [] => 0
  | o :: os => (if o.computa then o.importe else 0) + importeDelDenominador os

/-- [LIVA 104.Dos] Porcentaje de deducción de la prorrata general: cien veces el cociente entre las
operaciones que originan el derecho y el total de operaciones, **redondeado en la unidad superior**. -/
def porcentajeDeLaProrrataGeneral (operaciones : List OperacionDeProrrata) : Nat :=
  porcentajeRedondeadoArriba (importeDelNumerador operaciones) (importeDelDenominador operaciones)

/-- Un año con 8.000 € de operaciones con derecho y 2.000 € sin derecho. -/
def anioOchentaPorCiento : List OperacionDeProrrata :=
  [{ importe := euros 8000 }, { conDerecho := false, importe := euros 2000 }]

/-- Un año con 1.000 € de operaciones con derecho y 2.000 € sin derecho: 33,33 %. -/
def anioTresMil : List OperacionDeProrrata :=
  [{ importe := euros 1000 }, { conDerecho := false, importe := euros 2000 }]

/-- El mismo año del 80 por 100, con una operación inmobiliaria no habitual de 5.000 € que no se computa. -/
def anioOchentaPorCientoConInmobiliaria : List OperacionDeProrrata :=
  [{ importe := euros 8000 }, { conDerecho := false, importe := euros 2000 },
    { importe := euros 5000, exclusion := some .inmobiliariaOFinancieraNoHabitual }]

/-- Un año con todas las operaciones exentas: no hay derecho a deducir. -/
def anioSinDerecho : List OperacionDeProrrata := [{ conDerecho := false, importe := euros 5000 }]

/-- Un año con todas las operaciones sujetas y no exentas. -/
def anioTodoConDerecho : List OperacionDeProrrata := [{ importe := euros 5000 }]

example : porcentajeDeLaProrrataGeneral anioOchentaPorCiento = 80 := by decide
example : porcentajeDeLaProrrataGeneral anioTresMil = 34 := by decide
example : porcentajeDeLaProrrataGeneral anioOchentaPorCientoConInmobiliaria = 80 := by decide
example : porcentajeDeLaProrrataGeneral anioSinDerecho = 0 := by decide
example : porcentajeDeLaProrrataGeneral anioTodoConDerecho = 100 := by decide
example : porcentajeDeLaProrrataGeneral [] = 0 := by decide

/-- [LIVA 104.Dos] El 33,33 por 100 se redondea por exceso a la unidad superior: la prorrata es del 34 por
100 y no del 33 por 100. -/
theorem el_redondeo_es_por_exceso : porcentajeDeLaProrrataGeneral anioTresMil = 34 := by decide

/-- [LIVA 104.Dos] Una prorrata exacta no se altera con el redondeo: el 80 por 100 sigue siendo 80. -/
theorem la_prorrata_exacta_no_se_redondea : porcentajeDeLaProrrataGeneral anioOchentaPorCiento = 80 := by
  decide

/-- [LIVA 104.Tres.4.º] Las operaciones inmobiliarias o financieras que no son actividad habitual no se
computan en ninguno de los dos términos: la prorrata no cambia. -/
theorem la_inmobiliaria_no_habitual_no_altera_la_prorrata :
    porcentajeDeLaProrrataGeneral anioOchentaPorCientoConInmobiliaria =
      porcentajeDeLaProrrataGeneral anioOchentaPorCiento := by decide

/-- [LIVA 104.Dos] El numerador nunca supera al denominador, así que la prorrata no pasa del 100 por 100
cuando las operaciones están bien clasificadas. -/
theorem el_numerador_no_supera_al_denominador (operaciones : List OperacionDeProrrata) :
    importeDelNumerador operaciones ≤ importeDelDenominador operaciones := by
  induction operaciones with
  | nil => exact Nat.le_refl 0
  | cons o os ih =>
      unfold importeDelNumerador importeDelDenominador
      by_cases h : o.computaEnElNumerador = true
      · have hc : o.computa = true := by
          cases hcomp : o.computa with
          | false => simp [OperacionDeProrrata.computaEnElNumerador, hcomp] at h
          | true => rfl
        rw [ite_eq_left h, ite_eq_left hc]
        exact Nat.add_le_add_left ih o.importe
      · have hcero : (if o.computaEnElNumerador = true then o.importe else 0) = 0 := by simp [h]
        rw [hcero, Nat.zero_add]
        exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- [LIVA 104.Dos] El importe que no se computa no entra en el denominador. -/
theorem lo_excluido_no_entra_en_el_denominador (o : OperacionDeProrrata) (resto : List OperacionDeProrrata)
    (h : o.computa = false) :
    importeDelDenominador (o :: resto) = importeDelDenominador resto := by
  simp [importeDelDenominador, h]

/-- [LIVA 104.Cuatro] Importe de una operación a efectos de la prorrata: la contraprestación determinada
según los arts. 78 y 79, incluso en las operaciones exentas o no sujetas, y la base imponible cuando la
contraprestación sea inferior a ella. En las entregas a otros Estados miembros y exportaciones
definitivas sin contraprestación se toma el valor de mercado en el territorio de aplicación. -/
structure ImporteDeLaOperacion where
  contraprestacion : Centimos := 0
  baseImponible : Centimos := 0
  /-- Entrega con destino a otro Estado miembro o exportación definitiva sin contraprestación. -/
  sinContraprestacionEnUnaExportacion : Bool := false
  valorDeMercadoEnElTerritorio : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 104.Cuatro] Importe que se computa en la prorrata. -/
def ImporteDeLaOperacion.importe (i : ImporteDeLaOperacion) : Centimos :=
  if i.sinContraprestacionEnUnaExportacion then i.valorDeMercadoEnElTerritorio
  else maxCentimos i.contraprestacion i.baseImponible

example : ImporteDeLaOperacion.importe { contraprestacion := euros 90, baseImponible := euros 100 } =
    euros 100 := by decide
example : ImporteDeLaOperacion.importe { contraprestacion := euros 120, baseImponible := euros 100 } =
    euros 120 := by decide
/-- Una exportación definitiva sin contraprestación, con 500 € de valor de mercado. -/
def exportacionSinContraprestacion : ImporteDeLaOperacion :=
  { sinContraprestacionEnUnaExportacion := true, valorDeMercadoEnElTerritorio := euros 500 }

example : ImporteDeLaOperacion.importe exportacionSinContraprestacion = euros 500 := by decide

/-- [LIVA 104.Cuatro] Cuando la contraprestación es inferior a la base imponible se computa la base
imponible. -/
theorem contraprestacion_inferior_se_computa_la_base (c b : Centimos) (h : c < b) :
    ImporteDeLaOperacion.importe { contraprestacion := c, baseImponible := b } = b := by
  unfold ImporteDeLaOperacion.importe maxCentimos
  rw [ite_eq_right (by simp), ite_eq_left (Nat.le_of_lt h)]

/-- [LIVA 104.Cuatro] En una operación interior, que no es una exportación sin contraprestación, el importe
que se computa es la contraprestación y, cuando es inferior, la base imponible: la rama del `if` que
comprueba la exportación es la falsa. -/
theorem la_operacion_interior_computa_la_contraprestacion (c b : Centimos) :
    ImporteDeLaOperacion.importe { contraprestacion := c, baseImponible := b } = maxCentimos c b := by
  unfold ImporteDeLaOperacion.importe
  simp only [Bool.false_eq_true, ite_false]

/-- [LIVA 104.Cuatro] En una exportación definitiva sin contraprestación se computa el valor de mercado de
los bienes en el territorio de aplicación: la rama del `if` es la verdadera. -/
theorem la_exportacion_computa_el_valor_de_mercado (v : Centimos) :
    ImporteDeLaOperacion.importe
      { sinContraprestacionEnUnaExportacion := true, valorDeMercadoEnElTerritorio := v } = v := by
  unfold ImporteDeLaOperacion.importe
  simp only [ite_true]

/-- [LIVA 104.Dos, párrafo 3.º] Cesión de divisas, billetes de banco y monedas que sean medios legales de
pago: en el denominador se computa la contraprestación de la reventa, incrementada en las comisiones
percibidas y minorada en el precio de adquisición. -/
structure CesionDeMediosDePago where
  contraprestacionDeLaReventa : Centimos := 0
  comisionesPercibidas : Centimos := 0
  precioDeAdquisicion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 104.Dos, párrafo 3.º] Importe que se computa en el denominador (la resta se trunca en cero). -/
def CesionDeMediosDePago.importeEnElDenominador (c : CesionDeMediosDePago) : Centimos :=
  c.contraprestacionDeLaReventa + c.comisionesPercibidas - c.precioDeAdquisicion

/-- Una reventa de divisas por 1.000 €, con 20 € de comisiones y 900 € de precio de adquisición. -/
def cesionDeDivisas : CesionDeMediosDePago :=
  { contraprestacionDeLaReventa := euros 1000, comisionesPercibidas := euros 20,
    precioDeAdquisicion := euros 900 }

/-- Una reventa de divisas cuyo precio de adquisición supera la contraprestación. -/
def cesionDeDivisasConPerdida : CesionDeMediosDePago :=
  { contraprestacionDeLaReventa := euros 1000, precioDeAdquisicion := euros 1500 }

example : CesionDeMediosDePago.importeEnElDenominador cesionDeDivisas = euros 120 := by decide
example : CesionDeMediosDePago.importeEnElDenominador cesionDeDivisasConPerdida = 0 := by decide

/-- [LIVA 104.Dos, párrafo 3.º] El importe computado no supera la contraprestación de la reventa más las
comisiones. -/
theorem la_cesion_no_supera_reventa_mas_comisiones (c : CesionDeMediosDePago) :
    c.importeEnElDenominador ≤ c.contraprestacionDeLaReventa + c.comisionesPercibidas := by
  unfold CesionDeMediosDePago.importeEnElDenominador
  exact Nat.sub_le _ _

/-- [LIVA 104.Dos, párrafo 4.º] Cesión de pagarés y valores: en los no integrados en la cartera de las
entidades financieras se computa la contraprestación de la reventa más los intereses y comisiones
exigibles y menos el precio de adquisición; en los integrados en la cartera, los intereses exigibles del
período y las plusvalías de la transmisión. -/
structure CesionDePagaresYValores where
  contraprestacionDeLaReventa : Centimos := 0
  interesesYComisionesExigibles : Centimos := 0
  precioDeAdquisicion : Centimos := 0
  integradoEnLaCarteraDeUnaEntidadFinanciera : Bool := false
  interesesExigiblesEnElPeriodo : Centimos := 0
  plusvaliaDeLaTransmision : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 104.Dos, párrafos 4.º y 5.º] Importe que se computa en el denominador. -/
def CesionDePagaresYValores.importeEnElDenominador (c : CesionDePagaresYValores) : Centimos :=
  if c.integradoEnLaCarteraDeUnaEntidadFinanciera then
    c.interesesExigiblesEnElPeriodo + c.plusvaliaDeLaTransmision
  else c.contraprestacionDeLaReventa + c.interesesYComisionesExigibles - c.precioDeAdquisicion

/-- Una cesión de pagarés no integrados en la cartera de una entidad financiera. -/
def cesionDePagares : CesionDePagaresYValores :=
  { contraprestacionDeLaReventa := euros 1000, interesesYComisionesExigibles := euros 50,
    precioDeAdquisicion := euros 950 }

/-- Una cesión de valores integrados en la cartera de una entidad financiera. -/
def cesionDeValoresEnCartera : CesionDePagaresYValores :=
  { integradoEnLaCarteraDeUnaEntidadFinanciera := true,
    interesesExigiblesEnElPeriodo := euros 30, plusvaliaDeLaTransmision := euros 70 }

example : CesionDePagaresYValores.importeEnElDenominador cesionDePagares = euros 100 := by decide
example : CesionDePagaresYValores.importeEnElDenominador cesionDeValoresEnCartera = euros 100 := by
  decide

/-- [LIVA 104.Cinco] Ejecuciones de obras y prestaciones de servicios realizadas fuera del territorio de
aplicación: se toma como importe la contraprestación total multiplicada por el coeficiente entre el coste
soportado en el territorio y el coste total de la operación, sin computar los gastos de personal
dependiente de la empresa. -/
structure ObraFueraDelTerritorio where
  contraprestacionTotal : Centimos := 0
  costeSoportadoEnElTerritorio : Centimos := 0
  costeTotal : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 104.Cinco] Importe que se computa en la prorrata. -/
def ObraFueraDelTerritorio.importe (o : ObraFueraDelTerritorio) : Centimos :=
  if o.costeTotal = 0 then 0
  else o.contraprestacionTotal * o.costeSoportadoEnElTerritorio / o.costeTotal

example : ObraFueraDelTerritorio.importe
    { contraprestacionTotal := euros 10000, costeSoportadoEnElTerritorio := euros 3000,
      costeTotal := euros 6000 } = euros 5000 := by decide
example : ObraFueraDelTerritorio.importe { contraprestacionTotal := euros 10000 } = 0 := by decide

/-- [LIVA 104.Cinco] El importe de la obra ejecutada fuera no supera la contraprestación total, porque el
coeficiente de coste no pasa de la unidad. -/
theorem la_obra_fuera_no_supera_la_contraprestacion (o : ObraFueraDelTerritorio)
    (h : o.costeSoportadoEnElTerritorio ≤ o.costeTotal) : o.importe ≤ o.contraprestacionTotal := by
  unfold ObraFueraDelTerritorio.importe
  by_cases hz : o.costeTotal = 0
  · rw [ite_eq_left hz]
    exact Nat.zero_le _
  · rw [ite_eq_right hz]
    calc
      o.contraprestacionTotal * o.costeSoportadoEnElTerritorio / o.costeTotal
          ≤ o.contraprestacionTotal * o.costeTotal / o.costeTotal :=
            Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
      _ = o.contraprestacionTotal := Nat.mul_div_left _ (Nat.pos_of_ne_zero hz)

/-- [LIVA 104.Seis] Imputación temporal de las operaciones que se computan en la prorrata. -/
inductive MomentoDeImputacion where
  /-- Regla general: las normas sobre el devengo del Título IV. -/
  | alDevengarseElImpuesto
  /-- Exportaciones exentas del art. 21 y demás exportaciones definitivas de bienes: cuando la Aduana admite
  la solicitud de salida. -/
  | alAdmitirLaAduanaLaSolicitudDeSalida
  deriving Repr, DecidableEq

/-- [LIVA 104.Seis] Momento en que se entiende realizada la operación a efectos de la prorrata. -/
def momentoDeImputacion (esExportacionDefinitiva : Bool) : MomentoDeImputacion :=
  if esExportacionDefinitiva then .alAdmitirLaAduanaLaSolicitudDeSalida else .alDevengarseElImpuesto

example : momentoDeImputacion false = .alDevengarseElImpuesto := by decide
example : momentoDeImputacion true = .alAdmitirLaAduanaLaSolicitudDeSalida := by decide

/-- [LIVA 104.Seis] Las exportaciones definitivas se imputan a la admisión de la solicitud de salida por la
Aduana y no al devengo del impuesto. -/
theorem las_exportaciones_se_imputan_a_la_aduana :
    momentoDeImputacion true = .alAdmitirLaAduanaLaSolicitudDeSalida ∧
      momentoDeImputacion false = .alDevengarseElImpuesto := by decide

/-! ## Artículo 105. Procedimiento de la prorrata general -/

/-- [LIVA 105.Uno] El porcentaje provisionalmente aplicable cada año natural es el fijado como definitivo
para el año precedente. -/
def porcentajeProvisional (definitivoDelAnioPrecedente : Nat) : Nat :=
  definitivoDelAnioPrecedente

/-- [LIVA 105.Tres] Al inicio de actividades, o de una actividad que constituya sector diferenciado, el
porcentaje provisional es el del art. 111.Dos. -/
def porcentajeProvisionalAlInicio (porcentajeDelArt111Dos : Nat) : Nat :=
  porcentajeDelArt111Dos

/-- [LIVA 105.Cinco] Interrupción de la actividad durante uno o más años naturales: el porcentaje es el
que globalmente corresponde al conjunto de los tres últimos años naturales en que se realizaron
operaciones. -/
def porcentajeTrasLaInterrupcion (conDerecho sinDerecho : Centimos) : Nat :=
  porcentajeRedondeadoArriba conDerecho (conDerecho + sinDerecho)

/-- [LIVA 105.Cuatro] Prorrata definitiva del año natural, calculada con las operaciones del propio año. -/
def prorrataDefinitiva (operaciones : List OperacionDeProrrata) : Nat :=
  porcentajeDeLaProrrataGeneral operaciones

/-- [LIVA 105.Seis] El porcentaje se aplica a la suma de las cuotas soportadas durante el año natural,
excluidas las que no son deducibles por los arts. 95 y 96. -/
def deduccionAnualConLaProrrata (cuotasSoportadasDeducibles : Centimos) (porcentaje : Nat) : Centimos :=
  aplicarPorcentaje cuotasSoportadasDeducibles porcentaje

/-- [LIVA 105.Cuatro] Regularización de las deducciones provisionales en la última autoliquidación del
año: positiva si se dedujo de más con la prorrata provisional (ingreso) y negativa si se dedujo de menos
(deducción complementaria). -/
def regularizacionDeLaProrrata (cuotasSoportadasDeducibles : Centimos) (porcentajeProvisional
    porcentajeDefinitivo : Nat) : Saldo :=
  cuotaDiferencialDelPeriodo (aplicarPorcentaje cuotasSoportadasDeducibles porcentajeProvisional)
    (aplicarPorcentaje cuotasSoportadasDeducibles porcentajeDefinitivo)

example : regularizacionDeLaProrrata (euros 10000) 80 75 = euros 500 := by decide
example : regularizacionDeLaProrrata (euros 10000) 70 75 = -euros 500 := by decide
example : regularizacionDeLaProrrata (euros 10000) 75 75 = 0 := by decide

/-- [LIVA 105.Seis] Subir el porcentaje de deducción nunca reduce la cuota deducible. -/
theorem aplicarPorcentaje_monoPorcentaje (base : Centimos) {p q : Nat} (h : p ≤ q) :
    aplicarPorcentaje base p ≤ aplicarPorcentaje base q := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [LIVA 105.Uno] Si la prorrata definitiva coincide con la provisional, la regularización es nula. -/
theorem sin_cambio_de_prorrata_no_hay_regularizacion (cuotas : Centimos) (porcentaje : Nat) :
    regularizacionDeLaProrrata cuotas porcentaje porcentaje = 0 := by
  unfold regularizacionDeLaProrrata cuotaDiferencialDelPeriodo
  rw [ite_eq_right (Nat.lt_irrefl _), Nat.sub_self]
  exact Int.natCast_zero

/-- [LIVA 105.Cuatro] Si con la prorrata definitiva resulta menos cuota deducible que con la provisional,
la regularización de la última autoliquidación es un ingreso a favor de la Hacienda. -/
theorem regularizacion_es_ingreso_si_la_definitiva_deduce_menos (cuotas : Centimos) {p d : Nat}
    (h : aplicarPorcentaje cuotas d < aplicarPorcentaje cuotas p) :
    0 < regularizacionDeLaProrrata cuotas p d := by
  unfold regularizacionDeLaProrrata
  exact saldo_a_favor_si_deducibles_superan _ _ h

/-- [LIVA 105.Cuatro] Y si la definitiva deduce lo mismo o más, la regularización no es un ingreso: es
cero o una deducción complementaria. -/
theorem regularizacion_no_es_ingreso_si_la_definitiva_deduce_mas (cuotas : Centimos) {p d : Nat}
    (h : aplicarPorcentaje cuotas p ≤ aplicarPorcentaje cuotas d) :
    regularizacionDeLaProrrata cuotas p d ≤ 0 := by
  unfold regularizacionDeLaProrrata
  exact cuota_diferencial_no_positiva _ _ h

/-- [LIVA 105.Cinco] Tras la interrupción, el porcentaje se calcula con las operaciones de los tres
últimos años con actividad, no con las del año de la reanudación. -/
theorem la_interrupcion_usa_el_conjunto_de_tres_anios :
    porcentajeTrasLaInterrupcion (euros 24000) (euros 6000) = 80 := by decide

/-! ## Artículo 106. La prorrata especial -/

/-- [LIVA 106.Uno] Grado de utilización del bien o servicio adquirido en operaciones que originan el
derecho a la deducción. -/
inductive UsoEnLaProrrataEspecial where
  /-- 1.ª Utilización exclusiva en operaciones que originan el derecho. -/
  | exclusivamenteConDerecho
  /-- 2.ª Utilización exclusiva en operaciones que no originan el derecho. -/
  | exclusivamenteSinDerecho
  /-- 3.ª Utilización sólo en parte en operaciones que originan el derecho. -/
  | soloEnParteConDerecho
  deriving Repr, DecidableEq

/-- [LIVA 106.Uno] Deducción en la prorrata especial: íntegra si el uso es exclusivo con derecho, nula
si es exclusivo sin derecho y con el porcentaje del art. 104 si el uso es parcial. -/
def deduccionEnLaProrrataEspecial (uso : UsoEnLaProrrataEspecial) (cuota : Centimos)
    (porcentaje : Nat) : Centimos :=
  match uso with
  | .exclusivamenteConDerecho => cuota
  | .exclusivamenteSinDerecho => 0
  | .soloEnParteConDerecho => aplicarPorcentaje cuota porcentaje

/-- [LIVA 106.Dos] En ningún caso son deducibles las cuotas no deducibles por los arts. 95 y 96, tampoco
en la prorrata especial. -/
def deduccionEnLaProrrataEspecialConLimites (uso : UsoEnLaProrrataEspecial) (cuota : Centimos)
    (porcentaje : Nat) (noDeduciblePorLosArts95y96 : Bool) : Centimos :=
  if noDeduciblePorLosArts95y96 then 0 else deduccionEnLaProrrataEspecial uso cuota porcentaje

example : deduccionEnLaProrrataEspecial .exclusivamenteConDerecho (euros 1000) 30 = euros 1000 := by
  decide
example : deduccionEnLaProrrataEspecial .exclusivamenteSinDerecho (euros 1000) 30 = 0 := by decide
example : deduccionEnLaProrrataEspecial .soloEnParteConDerecho (euros 1000) 30 = euros 300 := by decide
example : deduccionEnLaProrrataEspecialConLimites .exclusivamenteConDerecho (euros 1000) 30 true = 0 := by
  decide

/-- [LIVA 106.Uno.1.ª] El uso exclusivo en operaciones con derecho permite deducir la cuota íntegra. -/
theorem uso_exclusivo_con_derecho_deduce_todo (cuota : Centimos) (porcentaje : Nat) :
    deduccionEnLaProrrataEspecial .exclusivamenteConDerecho cuota porcentaje = cuota := rfl

/-- [LIVA 106.Uno.2.ª] El uso exclusivo en operaciones sin derecho no permite deducir nada. -/
theorem uso_exclusivo_sin_derecho_no_deduce_nada (cuota : Centimos) (porcentaje : Nat) :
    deduccionEnLaProrrataEspecial .exclusivamenteSinDerecho cuota porcentaje = 0 := rfl

/-- [LIVA 106.Uno.3.ª] En el uso parcial, la deducción no supera la cuota soportada. -/
theorem el_uso_parcial_no_supera_la_cuota (cuota : Centimos) {porcentaje : Nat} (h : porcentaje ≤ 100) :
    deduccionEnLaProrrataEspecial .soloEnParteConDerecho cuota porcentaje ≤ cuota :=
  aplicarPorcentaje_le_self cuota porcentaje h

/-- [LIVA 106.Dos] Lo que no es deducible por los arts. 95 y 96 no lo es tampoco en la prorrata especial. -/
theorem los_limites_del_95_y_96_mandan_en_la_especial (uso : UsoEnLaProrrataEspecial) (cuota : Centimos)
    (porcentaje : Nat) :
    deduccionEnLaProrrataEspecialConLimites uso cuota porcentaje true = 0 := by
  simp [deduccionEnLaProrrataEspecialConLimites]

/-! ## Artículos 107 y 108. Regularización de deducciones por bienes de inversión y concepto de bien de
inversión

El concepto y el umbral del art. 108 se formalizan antes que la regularización del art. 107 porque son los
que fijan qué bienes se regularizan y durante cuántos años. -/

/-- [LIVA 108.Uno] Clases de bienes de inversión, que determinan el período de regularización del
art. 107: los muebles y semovientes, y los inmuebles —terrenos o edificaciones—. -/
inductive ClaseBienDeInversion where
  | mueble
  | inmueble
  deriving Repr, DecidableEq

/-- [LIVA 108.Dos] Bienes que no tienen la consideración de bienes de inversión. -/
inductive ExclusionBienDeInversion where
  /-- 1.º Accesorios y piezas de recambio adquiridos para la reparación de bienes de inversión. -/
  | accesoriosYPiezasDeRecambio
  /-- 2.º Ejecuciones de obra para la reparación de otros bienes de inversión. -/
  | ejecucionDeObraDeReparacion
  /-- 3.º Envases y embalajes, aunque sean susceptibles de reutilización. -/
  | envasesYEmbalajes
  /-- 4.º Ropas utilizadas para el trabajo por los sujetos pasivos o el personal dependiente. -/
  | ropasDeTrabajo
  /-- Bien no comprendido en ninguna de las exclusiones del art. 108.Dos. -/
  | noExcluido
  deriving Repr, DecidableEq

/-- [LIVA 108.Dos.5.º] Umbral del bien de inversión: quinientas mil pesetas. -/
def umbralEnPesetas : Nat := 500000

/-- [LIVA 108.Dos.5.º] El mismo umbral en céntimos de euro: 500.000 pesetas son 3.005,06 € a la paridad
irrevocable de 1 € = 166,386 pesetas. -/
def umbralBienDeInversion : Centimos := 300506

/-- [LIVA 108.Dos.5.º] La conversión del umbral: 500.000 pesetas son 3.005,06 € (300.506 céntimos). -/
theorem el_umbral_son_tres_mil_cinco_con_seis :
    umbralEnPesetas * 100000 / 166386 = umbralBienDeInversion := by decide

/-- [LIVA 108.Uno] [LIVA 108.Dos] Bien de inversión: bien corporal, mueble, semoviente o inmueble
normalmente destinado a ser utilizado más de un año como instrumento de trabajo o medio de explotación y
cuyo valor de adquisición alcanza el umbral de las quinientas mil pesetas. -/
structure BienDeInversion where
  clase : ClaseBienDeInversion := .mueble
  valorDeAdquisicion : Centimos := 0
  /-- [LIVA 108.Uno] Por su naturaleza y función está normalmente destinado a ser utilizado por un
  período superior a un año como instrumento de trabajo o medio de explotación. -/
  esInstrumentoDeTrabajo : Bool := true
  /-- [LIVA 108.Dos] Motivo de exclusión, si procede. -/
  exclusion : ExclusionBienDeInversion := .noExcluido
  deriving Repr, DecidableEq

/-- [LIVA 108] ¿Tiene el bien la consideración de bien de inversión? -/
def BienDeInversion.esBienDeInversion (b : BienDeInversion) : Bool :=
  b.esInstrumentoDeTrabajo && b.exclusion == .noExcluido &&
    b.valorDeAdquisicion ≥ umbralBienDeInversion

/-- Una máquina de 10.000 €. -/
def maquina : BienDeInversion := { clase := .mueble, valorDeAdquisicion := euros 10000 }

/-- Un local de 200.000 €. -/
def localComercial : BienDeInversion := { clase := .inmueble, valorDeAdquisicion := euros 200000 }

/-- Una herramienta de 3.005,05 €, justo por debajo del umbral. -/
def herramientaBajoUmbral : BienDeInversion :=
  { clase := .mueble, valorDeAdquisicion := 300505 }

/-- Una herramienta de 3.005,06 €, justo en el umbral. -/
def herramientaEnElUmbral : BienDeInversion :=
  { clase := .mueble, valorDeAdquisicion := 300506 }

/-- Un envase reutilizable de 5.000 €. -/
def envaseReutilizable : BienDeInversion :=
  { clase := .mueble, valorDeAdquisicion := euros 5000, exclusion := .envasesYEmbalajes }

example : BienDeInversion.esBienDeInversion maquina = true := by decide
example : BienDeInversion.esBienDeInversion localComercial = true := by decide
example : BienDeInversion.esBienDeInversion herramientaBajoUmbral = false := by decide
example : BienDeInversion.esBienDeInversion herramientaEnElUmbral = true := by decide
example : BienDeInversion.esBienDeInversion envaseReutilizable = false := by decide
example : BienDeInversion.esBienDeInversion
    { valorDeAdquisicion := euros 10000, esInstrumentoDeTrabajo := false } = false := by decide

/-- [LIVA 108.Dos.5.º] El umbral es exactamente 3.005,06 €: por debajo no hay bien de inversión y en el
umbral sí lo hay. -/
theorem el_umbral_es_exacto :
    BienDeInversion.esBienDeInversion herramientaBajoUmbral = false ∧
      BienDeInversion.esBienDeInversion herramientaEnElUmbral = true := by decide

/-- [LIVA 108.Dos.3.º] Los envases y embalajes no son bienes de inversión ni aunque se puedan reutilizar
y valgan más de 3.005,06 €. -/
theorem los_envases_nunca_son_bien_de_inversion (valor : Centimos) :
    BienDeInversion.esBienDeInversion
      { valorDeAdquisicion := valor + umbralBienDeInversion, exclusion := .envasesYEmbalajes } =
      false := by
  simp [BienDeInversion.esBienDeInversion]

/-- [LIVA 107.Uno] [LIVA 107.Tres] Años naturales **siguientes** al de la adquisición durante los que se
regulariza: cuatro en los bienes muebles y nueve en los terrenos o edificaciones. -/
def aniosDeRegularizacion : ClaseBienDeInversion → Nat
  | .mueble => 4
  | .inmueble => 9

/-- [LIVA 107.Uno] [LIVA 107.Tres] [LIVA 109.3.º] Período de regularización completo, que es también el
divisor de la cuantía: cinco años en los bienes muebles (el de adquisición y los cuatro siguientes) y
diez en terrenos y edificaciones. -/
def periodoDeRegularizacion (clase : ClaseBienDeInversion) : Nat :=
  aniosDeRegularizacion clase + 1

example : aniosDeRegularizacion .mueble = 4 := by decide
example : aniosDeRegularizacion .inmueble = 9 := by decide
example : periodoDeRegularizacion .mueble = 5 := by decide
example : periodoDeRegularizacion .inmueble = 10 := by decide

/-- [LIVA 107.Tres] Los terrenos y edificaciones se regularizan durante un período más largo que los
bienes muebles: nueve años siguientes frente a cuatro. -/
theorem los_inmuebles_regularizan_mas_tiempo :
    aniosDeRegularizacion .inmueble = 2 * aniosDeRegularizacion .mueble + 1 := by decide

/-- [LIVA 107.Uno] La regularización sólo se practica cuando entre el porcentaje de deducción definitivo
del año considerado y el que prevaleció en el año en que se soportó la repercusión existe una diferencia
**superior a diez puntos**. -/
def ProcedeLaRegularizacion (porcentajeQuePrevalecio porcentajeDelAnioConsiderado : Nat) : Prop :=
  diferenciaDePuntos porcentajeQuePrevalecio porcentajeDelAnioConsiderado > 10

instance (p q : Nat) : Decidable (ProcedeLaRegularizacion p q) :=
  inferInstanceAs (Decidable (_ > _))

example : ProcedeLaRegularizacion 50 61 := by decide
example : ¬ ProcedeLaRegularizacion 50 60 := by decide
example : ¬ ProcedeLaRegularizacion 60 50 := by decide
example : ProcedeLaRegularizacion 60 49 := by decide
example : ¬ ProcedeLaRegularizacion 50 50 := by decide

/-- [LIVA 107.Uno] Con una diferencia de diez puntos exactos no hay regularización: la ley exige que sea
superior a diez. -/
theorem diez_puntos_exactos_no_regularizan :
    ¬ ProcedeLaRegularizacion 50 60 ∧ ¬ ProcedeLaRegularizacion 60 50 := by decide

/-- [LIVA 107.Uno] Con once puntos de diferencia la regularización procede en los dos sentidos. -/
theorem once_puntos_regularizan : ProcedeLaRegularizacion 50 61 ∧ ProcedeLaRegularizacion 61 50 := by
  decide

/-- [LIVA 107.Uno] El porcentaje que prevaleció en el año en que se soportó la repercusión: el definitivo
de ese año (`true`) o el provisional que se venía aplicando (`false`). -/
def porcentajeQuePrevalecio (c : Criterios) (provisionalDelAnio definitivoDelAnio : Nat) : Nat :=
  if c.porcentajeQuePrevalecioEsElDefinitivo then definitivoDelAnio else provisionalDelAnio

example : porcentajeQuePrevalecio {} 50 42 = 42 := by decide
example : porcentajeQuePrevalecio { porcentajeQuePrevalecioEsElDefinitivo := false } 50 42 = 50 := by
  decide

/-- [LIVA 107.Uno] ¿Procede regularizar el año considerado, con el porcentaje que prevaleció en el año de
la repercusión según el criterio? -/
def procedeLaRegularizacion (c : Criterios) (provisionalDelAnioDeAdquisicion
    definitivoDelAnioDeAdquisicion porcentajeDelAnioConsiderado : Nat) : Bool :=
  diferenciaDePuntos (porcentajeQuePrevalecio c provisionalDelAnioDeAdquisicion
    definitivoDelAnioDeAdquisicion) porcentajeDelAnioConsiderado > 10

example : procedeLaRegularizacion {} 50 42 53 = true := by decide
example : procedeLaRegularizacion { porcentajeQuePrevalecioEsElDefinitivo := false } 50 42 53 =
    false := by decide
example : procedeLaRegularizacion {} 50 42 52 = false := by decide

/-- [LIVA 107.Uno] La elección entre el porcentaje provisional y el definitivo del año de adquisición
puede cambiar si procede o no la regularización. -/
theorem el_porcentaje_de_referencia_decide :
    procedeLaRegularizacion {} 50 42 53 = true ∧
      procedeLaRegularizacion { porcentajeQuePrevalecioEsElDefinitivo := false } 50 42 53 = false := by
  decide

/-- [LIVA 107.Dos] Cuando en el año de adquisición se realizaron exclusivamente operaciones que originan
el derecho a la deducción o exclusivamente operaciones que no lo originan, el porcentaje que prevaleció
es el 100 por 100 o el 0 por 100. -/
def porcentajeDeUnAnioExclusivo (todoConDerecho : Bool) : Nat :=
  if todoConDerecho then 100 else 0

example : porcentajeDeUnAnioExclusivo true = 100 := by decide
example : porcentajeDeUnAnioExclusivo false = 0 := by decide

/-- [LIVA 107.Dos] Con un año de adquisición en el que sólo hubo operaciones con derecho, la
regularización procede en cuanto la prorrata del año considerado baja de 90 por 100 —más de diez puntos—
y no con 90 exactos. -/
theorem el_anio_exclusivo_regulariza_bajo_noventa :
    procedeLaRegularizacion {} 100 100 89 = true ∧
      procedeLaRegularizacion {} 100 100 90 = false := by decide

/-- [LIVA 107.Uno, párrafo 2.º] Año en que comienza la regularización: el de la adquisición o, si la
utilización efectiva o la entrada en funcionamiento son posteriores, el de esas circunstancias. -/
def anioInicialDeLaRegularizacion (anioDeAdquisicion : Nat) (anioDeUtilizacion : Option Nat) : Nat :=
  match anioDeUtilizacion with
  | some anio => anio
  | none => anioDeAdquisicion

example : anioInicialDeLaRegularizacion 2026 none = 2026 := by decide
example : anioInicialDeLaRegularizacion 2026 (some 2028) = 2028 := by decide

/-- [LIVA 107.Uno, párrafo 2.º] Si la entrada en funcionamiento es posterior, el período de regularización
se desplaza con ella: el año de la utilización y los cuatro —o nueve— siguientes. -/
theorem el_retraso_desplaza_el_periodo (anioDeAdquisicion anioDeUtilizacion : Nat) :
    anioInicialDeLaRegularizacion anioDeAdquisicion (some anioDeUtilizacion) = anioDeUtilizacion := by
  simp [anioInicialDeLaRegularizacion]

/-- [LIVA 107.Cinco] ¿Se aplica la regularización? No en las operaciones del art. 7.1.º, en las que el
adquirente queda automáticamente subrogado en la posición del transmitente. -/
def seAplicaLaRegularizacion (esOperacionDelArt7Uno : Bool) : Bool :=
  !esOperacionDelArt7Uno

example : seAplicaLaRegularizacion false = true := by decide
example : seAplicaLaRegularizacion true = false := by decide

/-- [LIVA 107.Cinco] Años del período de regularización que le quedan al adquirente subrogado. -/
def aniosQueQuedanTrasLaSubrogacion (clase : ClaseBienDeInversion) (aniosTranscurridos : Nat) : Nat :=
  periodoDeRegularizacion clase - aniosTranscurridos

example : aniosQueQuedanTrasLaSubrogacion .mueble 2 = 3 := by decide
example : aniosQueQuedanTrasLaSubrogacion .inmueble 2 = 8 := by decide

/-- [LIVA 107.Cinco] La subrogación conserva el período: los años transcurridos más los que quedan son el
período completo. -/
theorem la_subrogacion_conserva_el_periodo (clase : ClaseBienDeInversion) (transcurridos : Nat)
    (h : transcurridos ≤ periodoDeRegularizacion clase) :
    transcurridos + aniosQueQuedanTrasLaSubrogacion clase transcurridos = periodoDeRegularizacion clase := by
  unfold aniosQueQuedanTrasLaSubrogacion
  omega

/-- [LIVA 107.Seis] En los supuestos de pérdida o inutilización definitiva de los bienes de inversión, por
causa no imputable al sujeto pasivo debidamente justificada, no procede regularización alguna en los años
posteriores. -/
def procedeRegularizarElAnio (perdidaOInutilizacionDefinitivaJustificada : Bool) : Bool :=
  !perdidaOInutilizacionDefinitivaJustificada

example : procedeRegularizarElAnio false = true := by decide
example : procedeRegularizarElAnio true = false := by decide

/-- [LIVA 107.Seis] Tras la pérdida o inutilización definitiva justificada no hay regularización en los
años posteriores, pero el sujeto pasivo no pierde la deducción ya practicada. -/
theorem la_perdida_definitiva_cierra_la_regularizacion :
    procedeRegularizarElAnio true = false ∧
      procedeRegularizarElAnio false = true := by decide

/-- [LIVA 107.Siete] Declaración-liquidación en la que se efectúan los ingresos o deducciones
complementarias de la regularización. -/
inductive LiquidacionDeLaRegularizacion where
  /-- Regla general: la correspondiente al último período de liquidación del año natural a que se
  refieran. -/
  | ultimoPeriodoDelAnioNatural
  /-- Art. 107.Cuatro: cuando las cuotas se soportan después de la adquisición, la del mismo año en que
  se soportan. -/
  | periodoEnQueSeSoportanLasCuotas
  deriving Repr, DecidableEq

/-- [LIVA 107.Siete] Liquidación en que se practica la regularización. -/
def liquidacionDeLaRegularizacion (cuotasSoportadasDespuesDeLaAdquisicion : Bool) :
    LiquidacionDeLaRegularizacion :=
  if cuotasSoportadasDespuesDeLaAdquisicion then .periodoEnQueSeSoportanLasCuotas
  else .ultimoPeriodoDelAnioNatural

example : liquidacionDeLaRegularizacion false = .ultimoPeriodoDelAnioNatural := by decide
example : liquidacionDeLaRegularizacion true = .periodoEnQueSeSoportanLasCuotas := by decide

/-- [LIVA 107.Cuatro] Las cuotas soportadas después de la adquisición o del inicio de la utilización se
regularizan al finalizar el año en que se soportan. -/
theorem las_cuotas_posteriores_se_regularizan_ese_anio :
    liquidacionDeLaRegularizacion true = .periodoEnQueSeSoportanLasCuotas := by decide

/-! ## Artículo 109. Procedimiento para practicar la regularización de deducciones -/

/-- [LIVA 109.1.º] Deducción que procedería si la repercusión de las cuotas se hubiese soportado en el año
que se considere, con el porcentaje de deducción definitivamente aplicable en él. -/
def deduccionQueProcederia (cuota : Centimos) (porcentajeDelAnioConsiderado : Nat) : Centimos :=
  aplicarPorcentaje cuota porcentajeDelAnioConsiderado

/-- [LIVA 109.2.º] Deducción efectuada en el año en que tuvo lugar la repercusión, con el porcentaje que
prevaleció. -/
def deduccionEfectuada (cuota : Centimos) (porcentajeQuePrevalecio : Nat) : Centimos :=
  aplicarPorcentaje cuota porcentajeQuePrevalecio

/-- [LIVA 109.3.º] Cuantía de la regularización en valor absoluto: la diferencia, positiva o negativa,
entre la deducción efectuada y la que procedería, dividida por cinco o por diez. -/
def cuantiaDeLaRegularizacion (clase : ClaseBienDeInversion) (cuota : Centimos)
    (porcentajeQuePrevalecio porcentajeDelAnioConsiderado : Nat) : Centimos :=
  (maxCentimos (deduccionEfectuada cuota porcentajeQuePrevalecio)
      (deduccionQueProcederia cuota porcentajeDelAnioConsiderado) -
    minCentimos (deduccionEfectuada cuota porcentajeQuePrevalecio)
      (deduccionQueProcederia cuota porcentajeDelAnioConsiderado)) /
    periodoDeRegularizacion clase

/-- [LIVA 109.3.º] La regularización es un ingreso a favor de la Hacienda cuando se dedujo de más, es
decir, cuando la deducción efectuada supera a la que procedía; en otro caso es una deducción
complementaria. -/
def regularizacionEsIngreso (cuota : Centimos) (porcentajeQuePrevalecio porcentajeDelAnioConsiderado :
    Nat) : Bool :=
  deduccionQueProcederia cuota porcentajeDelAnioConsiderado <
    deduccionEfectuada cuota porcentajeQuePrevalecio

/-- [LIVA 109.3.º] Cuantía con signo de la regularización: positiva si es ingreso y negativa si es
deducción complementaria. -/
def regularizacionConSigno (clase : ClaseBienDeInversion) (cuota : Centimos)
    (porcentajeQuePrevalecio porcentajeDelAnioConsiderado : Nat) : Saldo :=
  if regularizacionEsIngreso cuota porcentajeQuePrevalecio porcentajeDelAnioConsiderado then
    (cuantiaDeLaRegularizacion clase cuota porcentajeQuePrevalecio porcentajeDelAnioConsiderado : Saldo)
  else -(cuantiaDeLaRegularizacion clase cuota porcentajeQuePrevalecio porcentajeDelAnioConsiderado : Saldo)

example : cuantiaDeLaRegularizacion .mueble (euros 10000) 50 40 = euros 200 := by decide
example : cuantiaDeLaRegularizacion .inmueble (euros 10000) 50 40 = euros 100 := by decide
example : cuantiaDeLaRegularizacion .mueble (euros 10000) 40 50 = euros 200 := by decide
example : cuantiaDeLaRegularizacion .mueble (euros 10000) 50 50 = 0 := by decide
example : regularizacionConSigno .mueble (euros 10000) 50 40 = euros 200 := by decide
example : regularizacionConSigno .mueble (euros 10000) 40 50 = -euros 200 := by decide
example : regularizacionConSigno .mueble (euros 10000) 50 50 = 0 := by decide

/-- [LIVA 109.3.º] Si el porcentaje no cambia, la regularización es nula. -/
theorem sin_cambio_de_porcentaje_no_hay_cuantia (clase : ClaseBienDeInversion) (cuota : Centimos)
    (porcentaje : Nat) : cuantiaDeLaRegularizacion clase cuota porcentaje porcentaje = 0 := by
  unfold cuantiaDeLaRegularizacion deduccionEfectuada deduccionQueProcederia maxCentimos minCentimos
  simp

/-- [LIVA 109.3.º] Con la misma diferencia de deducciones, el inmueble reparte entre diez años lo que el
mueble reparte entre cinco, de modo que su cuantía anual es menor o igual. -/
theorem el_inmueble_regulariza_menos (cuota : Centimos) (p0 pi : Nat) :
    cuantiaDeLaRegularizacion .inmueble cuota p0 pi ≤
      cuantiaDeLaRegularizacion .mueble cuota p0 pi := by
  unfold cuantiaDeLaRegularizacion periodoDeRegularizacion aniosDeRegularizacion
  exact Nat.div_le_div_left (by decide : 5 ≤ 10) (by decide : 0 < 5)

/-- [LIVA 109.3.º] Cuando la deducción efectuada supera a la que procedía, la regularización es un
ingreso; cuando es al contrario, es una deducción complementaria. -/
theorem el_signo_de_la_regularizacion :
    regularizacionEsIngreso (euros 10000) 50 40 = true ∧
      regularizacionEsIngreso (euros 10000) 40 50 = false := by decide

/-- [LIVA 107.Uno] [LIVA 109] La regularización de un bien que no es de inversión no procede: si el bien
está excluido o no alcanza el umbral, no hay cuantía que practicar. -/
def cuantiaDeLaRegularizacionDelBien (b : BienDeInversion) (cuota : Centimos)
    (porcentajeQuePrevalecio porcentajeDelAnioConsiderado : Nat) : Centimos :=
  if b.esBienDeInversion then
    cuantiaDeLaRegularizacion b.clase cuota porcentajeQuePrevalecio porcentajeDelAnioConsiderado
  else 0

example : cuantiaDeLaRegularizacionDelBien herramientaBajoUmbral (euros 10000) 80 20 = 0 := by decide
example : cuantiaDeLaRegularizacionDelBien herramientaEnElUmbral (euros 10000) 80 20 = euros 1200 := by
  decide

/-- [LIVA 107.Uno] Un bien que no alcanza las quinientas mil pesetas no se regulariza, por mucha que sea
la diferencia de porcentajes. -/
theorem el_bien_bajo_umbral_no_se_regulariza (cuota : Centimos) (p0 pi : Nat) :
    cuantiaDeLaRegularizacionDelBien herramientaBajoUmbral cuota p0 pi = 0 := by
  simp [cuantiaDeLaRegularizacionDelBien, BienDeInversion.esBienDeInversion, herramientaBajoUmbral,
    umbralBienDeInversion]

/-! ## Artículo 110. Entregas de bienes de inversión durante el período de regularización -/

/-- [LIVA 110.Uno] Entrega de un bien de inversión durante el período de regularización. -/
structure EntregaDeBienDeInversion where
  clase : ClaseBienDeInversion := .mueble
  anioDeAdquisicion : Nat := 0
  anioDeLaEntrega : Nat := 0
  /-- [LIVA 110.Uno.1.º] La entrega está sujeta al impuesto y no exenta. -/
  sujetaYNoExenta : Bool := true
  /-- [LIVA 110.Uno.2.º, párrafo 3.º] La entrega está exenta o no sujeta pero origina el derecho a la
  deducción. -/
  exentaONoSujetaQueOriginaDerecho : Bool := false
  /-- [LIVA 110.Uno.1.º, párrafo 2.º] Cuota devengada por la entrega del bien. -/
  cuotaDevengadaPorLaEntrega : Centimos := 0
  /-- [LIVA 110.Uno.2.º, párrafo 3.º] Cuota que resultaría de aplicar el tipo impositivo vigente a las
  entregas de bienes de la misma naturaleza sobre el valor interior de los bienes exportados o enviados a
  otro Estado miembro. -/
  cuotaDelTipoVigenteSobreElValorInterior : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 110.Uno] Años del período de regularización que quedan por transcurrir, contando el de la
entrega. -/
def aniosQueQuedanDelPeriodo (e : EntregaDeBienDeInversion) : Nat :=
  periodoDeRegularizacion e.clase - (e.anioDeLaEntrega - e.anioDeAdquisicion)

/-- [LIVA 110.Uno.1.º y 2.º] Porcentaje con el que se considera empleado el bien desde la entrega: el 100
por 100 si la entrega está sujeta y no exenta o si, estando exenta o no sujeta, origina el derecho a
deducir; el 0 por 100 en los demás casos —entre ellos los de destino a fines de los arts. 95 y 96—. -/
def porcentajeTrasLaEntrega (e : EntregaDeBienDeInversion) : Nat :=
  if e.sujetaYNoExenta || e.exentaONoSujetaQueOriginaDerecho then 100 else 0

/-- [LIVA 110.Uno] Regularización única por el tiempo que quede por transcurrir del período: la cuantía
anual del art. 109 multiplicada por los años que quedan. -/
def regularizacionUnicaPorLaEntrega (e : EntregaDeBienDeInversion) (cuota : Centimos)
    (porcentajeQuePrevalecio : Nat) : Centimos :=
  cuantiaDeLaRegularizacion e.clase cuota porcentajeQuePrevalecio (porcentajeTrasLaEntrega e) *
    aniosQueQuedanDelPeriodo e

/-- [LIVA 110.Uno] Límite de la deducción complementaria por la entrega: la cuota devengada por la entrega
en la regla 1.ª y la cuota del tipo vigente sobre el valor interior en las entregas exentas o no sujetas
que originan el derecho. -/
def limiteDeLaDeduccion (e : EntregaDeBienDeInversion) (magnitud : Centimos) : Centimos :=
  if e.sujetaYNoExenta then minCentimos magnitud e.cuotaDevengadaPorLaEntrega
  else if e.exentaONoSujetaQueOriginaDerecho then
    minCentimos magnitud e.cuotaDelTipoVigenteSobreElValorInterior
  else magnitud

/-- [LIVA 110.Uno] Cuantía con signo de la regularización única por la entrega: positiva si resulta un
ingreso a favor de la Hacienda —entrega exenta o no sujeta que no origina el derecho— y negativa si es una
deducción complementaria, con el límite de la cuota que corresponda. -/
def regularizacionPorLaEntrega (e : EntregaDeBienDeInversion) (cuota : Centimos)
    (porcentajeQuePrevalecio : Nat) : Saldo :=
  if regularizacionEsIngreso cuota porcentajeQuePrevalecio (porcentajeTrasLaEntrega e) then
    (regularizacionUnicaPorLaEntrega e cuota porcentajeQuePrevalecio : Saldo)
  else
    -((limiteDeLaDeduccion e
        (regularizacionUnicaPorLaEntrega e cuota porcentajeQuePrevalecio) : Centimos) : Saldo)

/-- Una máquina adquirida en 2026 y vendida en 2029, sujeta y no exenta, con 2.100 € de cuota. -/
def ventaDeMaquina : EntregaDeBienDeInversion :=
  { clase := .mueble, anioDeAdquisicion := 2026, anioDeLaEntrega := 2029,
    cuotaDevengadaPorLaEntrega := euros 2100 }

/-- La misma máquina vendida con una entrega exenta que no origina derecho a deducir. -/
def ventaExentaDeMaquina : EntregaDeBienDeInversion :=
  { ventaDeMaquina with sujetaYNoExenta := false }

/-- Un local adquirido en 2026 y vendido en 2029, exento pero con derecho a deducir. -/
def ventaExentaDeLocalConDerecho : EntregaDeBienDeInversion :=
  { clase := .inmueble, anioDeAdquisicion := 2026, anioDeLaEntrega := 2029, sujetaYNoExenta := false,
    exentaONoSujetaQueOriginaDerecho := true, cuotaDevengadaPorLaEntrega := euros 5000,
    cuotaDelTipoVigenteSobreElValorInterior := euros 5000 }

example : aniosQueQuedanDelPeriodo ventaDeMaquina = 2 := by decide
example : aniosQueQuedanDelPeriodo ventaExentaDeLocalConDerecho = 7 := by decide
example : porcentajeTrasLaEntrega ventaDeMaquina = 100 := by decide
example : porcentajeTrasLaEntrega ventaExentaDeMaquina = 0 := by decide
example : porcentajeTrasLaEntrega ventaExentaDeLocalConDerecho = 100 := by decide
example : regularizacionUnicaPorLaEntrega ventaDeMaquina (euros 10000) 50 = euros 2000 := by decide
example : regularizacionPorLaEntrega ventaDeMaquina (euros 10000) 50 = -euros 2000 := by decide
example : regularizacionPorLaEntrega ventaDeMaquina (euros 100000) 50 = -euros 2100 := by decide
example : regularizacionPorLaEntrega ventaExentaDeMaquina (euros 10000) 50 = euros 2000 := by decide
example : regularizacionPorLaEntrega ventaExentaDeLocalConDerecho (euros 100000) 20 = -euros 5000 := by
  decide

/-- [LIVA 110.Uno.1.º] La entrega sujeta y no exenta hace que el bien se considere empleado al 100 por 100
en operaciones con derecho durante el resto del período. -/
theorem la_entrega_sujeta_computa_como_cien : porcentajeTrasLaEntrega ventaDeMaquina = 100 := by decide

/-- [LIVA 110.Uno.2.º] La entrega exenta o no sujeta hace que el bien se considere empleado al 0 por 100
durante el resto del período. -/
theorem la_entrega_exenta_computa_como_cero : porcentajeTrasLaEntrega ventaExentaDeMaquina = 0 := by
  decide

/-- [LIVA 110.Uno.1.º, párrafo 2.º] En la entrega sujeta y no exenta el límite de la deducción es la cuota
devengada por la entrega. -/
theorem la_deduccion_por_la_entrega_esta_acotada (e : EntregaDeBienDeInversion) (cuota : Centimos)
    (h : e.sujetaYNoExenta = true) :
    limiteDeLaDeduccion e cuota ≤ e.cuotaDevengadaPorLaEntrega := by
  unfold limiteDeLaDeduccion
  rw [ite_eq_left h]
  exact minCentimos_le_derecha _ _

/-- [LIVA 110.Uno.1.º] La entrega sujeta y no exenta de un bien que se había deducido a un porcentaje menor
produce una deducción complementaria, no un ingreso: la casilla tiene signo negativo. -/
theorem la_entrega_sujeta_genera_deduccion_complementaria :
    regularizacionPorLaEntrega ventaDeMaquina (euros 10000) 50 = -euros 2000 := by decide

/-- [LIVA 110.Uno.2.º] La entrega exenta que no origina el derecho produce un ingreso: el bien se considera
empleado en operaciones sin derecho durante el resto del período y hay que devolver lo deducido de más. -/
theorem la_entrega_exenta_genera_ingreso :
    regularizacionPorLaEntrega ventaExentaDeMaquina (euros 10000) 50 = euros 2000 := by decide

/-- [LIVA 110.Uno] La regularización por la entrega se hace una sola vez y comprende sólo el tiempo del
período de regularización que queda por transcurrir. -/
theorem la_regularizacion_por_la_entrega_es_unica (e : EntregaDeBienDeInversion)
    (h : e.anioDeLaEntrega - e.anioDeAdquisicion ≤ periodoDeRegularizacion e.clase) :
    (e.anioDeLaEntrega - e.anioDeAdquisicion) + aniosQueQuedanDelPeriodo e =
      periodoDeRegularizacion e.clase := by
  unfold aniosQueQuedanDelPeriodo
  omega

/-- [LIVA 110.Dos] [LIVA 110.Tres] [LIVA 110.Cuatro] Circunstancias de la entrega que el artículo precisa:
la regularización se practica aunque en los años anteriores no hubiera sido de aplicación la regla de
prorrata y aunque el bien se transmita antes de su utilización, pero no en las operaciones del art.
7.1.º -/
structure Supuesto110 where
  /-- 110.Dos: en los años anteriores no fue de aplicación la regla de prorrata. -/
  sinProrrataEnLosAniosAnteriores : Bool := false
  /-- 110.Tres: el bien se transmite antes de su utilización por el sujeto pasivo. -/
  transmitidoAntesDeSuUtilizacion : Bool := false
  /-- 110.Cuatro: la transmisión es una operación del art. 7.1.º, a la que no se aplica el artículo. -/
  operacionDelArt7Uno : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 110.Dos] [LIVA 110.Tres] [LIVA 110.Cuatro] ¿Procede la regularización única por la entrega? -/
def Supuesto110.procede (s : Supuesto110) : Bool :=
  !s.operacionDelArt7Uno

example : Supuesto110.procede {} = true := by decide
example : Supuesto110.procede { sinProrrataEnLosAniosAnteriores := true } = true := by decide
example : Supuesto110.procede { transmitidoAntesDeSuUtilizacion := true } = true := by decide
example : Supuesto110.procede { operacionDelArt7Uno := true } = false := by decide

/-- [LIVA 110.Dos] La regularización por la entrega se practica aunque en los años anteriores no hubiera
sido de aplicación la regla de prorrata. -/
theorem sin_prorrata_previa_tambien_se_regulariza :
    Supuesto110.procede { sinProrrataEnLosAniosAnteriores := true } = true := by decide

/-- [LIVA 110.Cuatro] Las operaciones del art. 7.1.º quedan fuera de la regularización por entrega. -/
theorem la_operacion_del_7_uno_queda_fuera :
    Supuesto110.procede { operacionDelArt7Uno := true } = false := by
  decide

/-! ## Artículo 111. Deducciones anteriores al inicio de la actividad -/

/-- [LIVA 111.Uno] [LIVA 111.Cuatro] [LIVA 111.Cinco] Situación del sujeto pasivo que quiere deducir las
cuotas soportadas antes de iniciar la realización habitual de entregas de bienes o prestaciones de
servicios. -/
structure InicioDeActividad where
  /-- 111.Uno: la intención de destinar los bienes a la actividad está confirmada por elementos
  objetivos. -/
  intencionConfirmadaPorElementosObjetivos : Bool := true
  /-- 111.Uno, párrafo 2.º: se inicia una actividad que constituye un sector diferenciado respecto de las
  que ya se venían desarrollando. -/
  nuevaActividadEsSectorDiferenciado : Bool := false
  /-- 111.Cuatro: el empresario debe quedar sometido al régimen especial del recargo de equivalencia desde
  el inicio de su actividad comercial. -/
  sometidoAlRecargoDeEquivalencia : Bool := false
  /-- 111.Cinco: pretende acogerse al régimen especial de la agricultura, ganadería y pesca. -/
  pretendeAcogerseALaAgriculturaGanaderiaYPesca : Bool := false
  /-- Años naturales transcurridos de realización de entregas de bienes o prestaciones de servicios. -/
  aniosDeActividad : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 111.Uno] [LIVA 111.Cuatro] Pueden deducirse las cuotas soportadas antes del inicio si la
intención está confirmada por elementos objetivos, salvo que el sujeto pasivo deba quedar sometido al
recargo de equivalencia y se trate de actividades incluidas en ese régimen. -/
def InicioDeActividad.puedeDeducir (i : InicioDeActividad) : Bool :=
  i.intencionConfirmadaPorElementosObjetivos && !i.sometidoAlRecargoDeEquivalencia

example : InicioDeActividad.puedeDeducir {} = true := by decide
example : InicioDeActividad.puedeDeducir
    { intencionConfirmadaPorElementosObjetivos := false } = false := by decide
example : InicioDeActividad.puedeDeducir { sometidoAlRecargoDeEquivalencia := true } = false := by decide

/-- [LIVA 111.Uno] Sin la intención confirmada por elementos objetivos no hay deducción anterior al
inicio. -/
theorem sin_intencion_objetiva_no_hay_deduccion_previa (i : InicioDeActividad)
    (h : i.intencionConfirmadaPorElementosObjetivos = false) : i.puedeDeducir = false := by
  simp [InicioDeActividad.puedeDeducir, h]

/-- [LIVA 111.Cuatro] El sometido al recargo de equivalencia desde el inicio de su actividad comercial no
puede deducir las cuotas de las actividades incluidas en ese régimen. -/
theorem el_recargo_de_equivalencia_cierra_la_deduccion (i : InicioDeActividad)
    (h : i.sometidoAlRecargoDeEquivalencia = true) : i.puedeDeducir = false := by
  simp [InicioDeActividad.puedeDeducir, h]

/-- [LIVA 111.Cinco] Quien practicó estas deducciones no puede acogerse al régimen especial de la
agricultura, ganadería y pesca hasta que finalice el tercer año natural de realización de las entregas. -/
def puedeAcogerseAlRegimenAgrario (practicoDeduccionesAntesDelInicio : Bool) (aniosDeActividad : Nat) :
    Bool :=
  !practicoDeduccionesAntesDelInicio || 3 ≤ aniosDeActividad

example : puedeAcogerseAlRegimenAgrario true 2 = false := by decide
example : puedeAcogerseAlRegimenAgrario true 3 = true := by decide
example : puedeAcogerseAlRegimenAgrario false 0 = true := by decide

/-- [LIVA 111.Cinco] El tercer año natural es el primero en que cabe acogerse al régimen agrario tras
haber deducido antes del inicio. -/
theorem el_regimen_agrario_espera_al_tercer_anio :
    puedeAcogerseAlRegimenAgrario true 3 = true ∧ puedeAcogerseAlRegimenAgrario true 2 = false := by
  decide

/-- [LIVA 111.Dos] Deducciones practicadas con el porcentaje que propone el empresario, salvo que la
Administración fije uno diferente, y que tienen carácter provisional. -/
structure DeduccionProvisional111 where
  /-- Cuotas soportadas antes del inicio. -/
  cuotasSoportadas : Centimos := 0
  /-- Porcentaje que propone el empresario o profesional. -/
  porcentajePropuesto : Nat := 0
  /-- Porcentaje que fija la Administración, si lo fija. -/
  porcentajeFijadoPorLaAdministracion : Option Nat := none
  deriving Repr, DecidableEq

/-- [LIVA 111.Dos] Porcentaje aplicable: el propuesto, salvo que la Administración haya fijado otro. -/
def DeduccionProvisional111.porcentaje (d : DeduccionProvisional111) : Nat :=
  d.porcentajeFijadoPorLaAdministracion.getD d.porcentajePropuesto

/-- [LIVA 111.Dos] Deducción provisional practicada. -/
def DeduccionProvisional111.importe (d : DeduccionProvisional111) : Centimos :=
  aplicarPorcentaje d.cuotasSoportadas d.porcentaje

example : DeduccionProvisional111.porcentaje { porcentajePropuesto := 60 } = 60 := by decide
example : DeduccionProvisional111.porcentaje
    { porcentajePropuesto := 60, porcentajeFijadoPorLaAdministracion := some 45 } = 45 := by decide
example : DeduccionProvisional111.importe
    { cuotasSoportadas := euros 10000, porcentajePropuesto := 60 } = euros 6000 := by decide

/-- [LIVA 111.Dos] Cuando la Administración fija un porcentaje distinto, prevalece el suyo sobre el
propuesto por el empresario. -/
theorem el_porcentaje_de_la_administracion_prevalece (d : DeduccionProvisional111) (p : Nat)
    (h : d.porcentajeFijadoPorLaAdministracion = some p) : d.porcentaje = p := by
  simp [DeduccionProvisional111.porcentaje, h]

/-- [LIVA 111.Sexto] Primer año de realización de entregas de bienes o prestaciones de servicios: aquel
en que se inicia la actividad habitual si el inicio es antes del 1 de julio y, en otro caso, el año
siguiente. -/
def primerAnioDeActividad (anioDeInicio mesDeInicio : Nat) : Nat :=
  if mesDeInicio < 7 then anioDeInicio else anioDeInicio + 1

example : primerAnioDeActividad 2026 6 = 2026 := by decide
example : primerAnioDeActividad 2026 7 = 2027 := by decide
example : primerAnioDeActividad 2026 1 = 2026 := by decide
example : primerAnioDeActividad 2026 12 = 2027 := by decide

/-- [LIVA 111.Sexto] El inicio el 1 de julio ya no cuenta como primer año: la ley exige que sea «antes
del día 1 de julio». -/
theorem el_primero_de_julio_traslada_el_anio :
    primerAnioDeActividad 2026 6 = 2026 ∧ primerAnioDeActividad 2026 7 = 2027 := by decide

/-- [LIVA 111.Sexto] Si el inicio es en el segundo semestre, el primer año de actividad es el siguiente. -/
theorem inicio_en_el_segundo_semestre (anio mes : Nat) (h : 7 ≤ mes) :
    primerAnioDeActividad anio mes = anio + 1 := by
  unfold primerAnioDeActividad
  rw [ite_eq_right (by omega : ¬ mes < 7)]

/-! ## Artículo 112. Regularización de las deducciones anteriores al inicio -/

/-- [LIVA 112.Uno] [LIVA 112.Dos] Porcentaje definitivo de las deducciones anteriores al inicio: el que
globalmente corresponde a los cuatro primeros años naturales, calculado según el art. 104 con el conjunto
de las operaciones de esos años. -/
def porcentajeDefinitivoDelInicio (conDerecho sinDerecho : Centimos) : Nat :=
  porcentajeRedondeadoArriba conDerecho (conDerecho + sinDerecho)

example : porcentajeDefinitivoDelInicio (euros 40000) (euros 10000) = 80 := by decide
example : porcentajeDefinitivoDelInicio (euros 1000) (euros 2000) = 34 := by decide

/-- [LIVA 112.Tres] Cuantía del ingreso o de la deducción complementaria: la diferencia entre la suma de
las deducciones provisionales y la deducción que procedería con el porcentaje definitivo. -/
def regularizacionDelInicio (sumaDeDeduccionesProvisionales cuotasSoportadas : Centimos)
    (porcentajeDefinitivo : Nat) : Saldo :=
  cuotaDiferencialDelPeriodo sumaDeDeduccionesProvisionales
    (aplicarPorcentaje cuotasSoportadas porcentajeDefinitivo)

example : regularizacionDelInicio (euros 6000) (euros 10000) 50 = euros 1000 := by decide
example : regularizacionDelInicio (euros 6000) (euros 10000) 70 = -euros 1000 := by decide

/-- [LIVA 112.Tres] Si las deducciones provisionales coinciden con las que proceden según el porcentaje
definitivo, la regularización es nula. -/
theorem la_regularizacion_del_inicio_es_nula_si_coincide (cuotas : Centimos) (porcentaje : Nat) :
    regularizacionDelInicio (aplicarPorcentaje cuotas porcentaje) cuotas porcentaje = 0 := by
  unfold regularizacionDelInicio cuotaDiferencialDelPeriodo
  rw [ite_eq_right (Nat.lt_irrefl _), Nat.sub_self]
  exact Int.natCast_zero

/-- [LIVA 112.Dos] El porcentaje definitivo se calcula con el mismo redondeo por exceso del art. 104: un
33,33 por 100 se convierte en el 34 por 100. -/
theorem el_porcentaje_del_inicio_se_redondea_por_exceso :
    porcentajeDefinitivoDelInicio (euros 1000) (euros 2000) = 34 := by decide

/-! ## Artículo 113. Regularización de los bienes de inversión adquiridos antes del inicio -/

/-- [LIVA 113.Uno] Años del período de regularización del art. 107 que quedan por transcurrir para los
bienes de inversión adquiridos antes del inicio, una vez regularizadas las deducciones por el art. 112. -/
def aniosQueQuedanDelPeriodo113 (clase : ClaseBienDeInversion) (aniosTranscurridos : Nat) : Nat :=
  periodoDeRegularizacion clase - aniosTranscurridos

example : aniosQueQuedanDelPeriodo113 .mueble 0 = 5 := by decide
example : aniosQueQuedanDelPeriodo113 .inmueble 3 = 7 := by decide

/-- [LIVA 113.Dos] Se considera deducción efectuada en el año de la repercusión la que resulte del
porcentaje definitivo del art. 112.Uno. -/
def deduccionEfectuada113 (cuotasSoportadas : Centimos) (porcentajeDefinitivoDel112 : Nat) : Centimos :=
  aplicarPorcentaje cuotasSoportadas porcentajeDefinitivoDel112

example : deduccionEfectuada113 (euros 10000) 80 = euros 8000 := by decide

/-- [LIVA 113.Uno] Los años que quedan nunca superan el período de regularización del bien. -/
theorem el_113_no_pasa_del_periodo (clase : ClaseBienDeInversion) (transcurridos : Nat) :
    aniosQueQuedanDelPeriodo113 clase transcurridos ≤ periodoDeRegularizacion clase :=
  Nat.sub_le _ _

/-- [LIVA 113.Dos] La deducción efectuada a efectos del art. 113 se calcula con el porcentaje definitivo
del art. 112, de modo que coincide con la que resulta de la regularización del inicio. -/
theorem la_deduccion_del_113_es_la_del_112 (cuotas : Centimos) (porcentaje : Nat) :
    deduccionEfectuada113 cuotas porcentaje = aplicarPorcentaje cuotas porcentaje := rfl

/-! ## Artículo 114. Rectificación de deducciones -/

/-- [LIVA 114.Uno] Rectificación de las deducciones practicadas. -/
structure Rectificacion where
  /-- Ha mediado requerimiento previo de la Administración. -/
  requerimientoPrevio : Bool := false
  /-- El importe de las deducciones se determinó incorrectamente o el de las cuotas soportadas se
  rectificó conforme al art. 89. -/
  hayErrorOSeRectificaronLasCuotas : Bool := true
  /-- La rectificación implica una minoración del importe inicialmente deducido. -/
  minoraLoDeducido : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 114.Uno] La rectificación es posible cuando no ha mediado requerimiento previo y concurre un
error o una rectificación de las cuotas. -/
def Rectificacion.esPosible (r : Rectificacion) : Bool :=
  !r.requerimientoPrevio && r.hayErrorOSeRectificaronLasCuotas

/-- [LIVA 114.Uno, párrafo 2.º] La rectificación es obligatoria cuando implica una minoración del importe
inicialmente deducido. -/
def Rectificacion.esObligatoria (r : Rectificacion) : Bool :=
  r.minoraLoDeducido

example : Rectificacion.esPosible {} = true := by decide
example : Rectificacion.esPosible { requerimientoPrevio := true } = false := by decide
example : Rectificacion.esObligatoria {} = false := by decide
example : Rectificacion.esObligatoria { minoraLoDeducido := true } = true := by decide

/-- [LIVA 114.Uno] Tras un requerimiento previo de la Administración ya no cabe la rectificación
voluntaria. -/
theorem con_requerimiento_no_hay_rectificacion (r : Rectificacion)
    (h : r.requerimientoPrevio = true) : r.esPosible = false := by
  simp [Rectificacion.esPosible, h]

/-- [LIVA 114.Uno] La rectificación que minora lo deducido es obligatoria aunque no haya requerimiento. -/
theorem la_minoracion_es_obligatoria (r : Rectificacion) (h : r.minoraLoDeducido = true) :
    r.esObligatoria = true := by
  simp [Rectificacion.esObligatoria, h]

/-- [LIVA 114.Dos.1.º] Rectificación que incrementa el importe de las cuotas inicialmente deducidas: cabe
en la declaración del período en que se recibe el documento rectificativo o en las siguientes, siempre que
no hayan transcurrido cuatro años desde el devengo de la operación o desde la modificación de la base
imponible. -/
def admisibleLaRectificacionAlAlza (anioDelDevengo anioDeRecepcionDelDocumento anioDeLaRectificacion :
    Nat) : Bool :=
  anioDeRecepcionDelDocumento ≤ anioDeLaRectificacion &&
    anioDeLaRectificacion ≤ anioDelDevengo + 4

example : admisibleLaRectificacionAlAlza 2026 2027 2029 = true := by decide
example : admisibleLaRectificacionAlAlza 2026 2027 2031 = false := by decide
example : admisibleLaRectificacionAlAlza 2026 2027 2026 = false := by decide

/-- [LIVA 114.Dos.1.º, párrafo 2.º] Si la rectificación de las cuotas se motivó por causa distinta de las
del art. 80, la deducción no puede rectificarse después de transcurrir un año desde la expedición del
documento. -/
def dentroDelAnioDelDocumento (anioDeExpedicionDelDocumento anioDeLaRectificacion : Nat) : Bool :=
  anioDeLaRectificacion ≤ anioDeExpedicionDelDocumento + 1

example : dentroDelAnioDelDocumento 2026 2027 = true := by decide
example : dentroDelAnioDelDocumento 2026 2028 = false := by decide

/-- [LIVA 114.Dos.1.º] Una rectificación al alza no cabe antes de recibir el documento que la justifica. -/
theorem la_rectificacion_al_alza_no_es_anticipada (devengo recepcion rectificacion : Nat)
    (h : rectificacion < recepcion) :
    admisibleLaRectificacionAlAlza devengo recepcion rectificacion = false := by
  unfold admisibleLaRectificacionAlAlza
  rw [Bool.and_eq_false_iff]
  exact Or.inl (by simp [Nat.not_le.mpr h])

/-- [LIVA 114.Dos.2.º] Supuestos de la minoración de las cuotas inicialmente deducidas, que determinan si
proceden recargos e intereses de demora. -/
inductive SupuestoDeMinoracion where
  /-- Regla general: declaración-liquidación rectificativa con el recargo y los intereses que procedan. -/
  | reglaGeneral
  /-- Art. 80.Tres: la rectificación se hace en el período en que se ejerció la deducción, sin recargos ni
  intereses. -/
  | modificacionDeLaBaseDel80Tres
  /-- Operación dejada sin efecto por una acción de reintegración concursal u otra de impugnación en el
  concurso, con el adquirente también en concurso. -/
  | operacionSinEfectoEnElConcurso
  /-- Error fundado de derecho o las restantes causas del art. 80: en el período en que se recibe el
  documento rectificativo. -/
  | errorFundadoDeDerechoOCausasDel80
  deriving Repr, DecidableEq

/-- [LIVA 114.Dos.2.º] ¿Proceden el recargo y los intereses de demora de los arts. 26 y 27 de la Ley
General Tributaria? Sólo en la regla general. -/
def SupuestoDeMinoracion.exigeRecargosEIntereses : SupuestoDeMinoracion → Bool
  | .reglaGeneral => true
  | _ => false

example : SupuestoDeMinoracion.reglaGeneral.exigeRecargosEIntereses = true := by decide
example : SupuestoDeMinoracion.modificacionDeLaBaseDel80Tres.exigeRecargosEIntereses = false := by decide
example : SupuestoDeMinoracion.operacionSinEfectoEnElConcurso.exigeRecargosEIntereses = false := by decide
example : SupuestoDeMinoracion.errorFundadoDeDerechoOCausasDel80.exigeRecargosEIntereses = false := by
  decide

/-- [LIVA 114.Dos.2.º] La minoración de la base del art. 80.Tres se rectifica sin recargos ni intereses de
demora. -/
theorem la_minoracion_del_80_tres_no_lleva_recargos :
    SupuestoDeMinoracion.modificacionDeLaBaseDel80Tres.exigeRecargosEIntereses = false := by decide

/-- [LIVA 114.Dos.2.º] Sólo la regla general de la minoración exige recargo e intereses de demora. -/
theorem solo_la_regla_general_lleva_recargos (s : SupuestoDeMinoracion)
    (h : s ≠ .reglaGeneral) : s.exigeRecargosEIntereses = false := by
  cases s <;> simp_all [SupuestoDeMinoracion.exigeRecargosEIntereses]

/-! ## Artículo 115. Supuestos generales de devolución -/

/-- [LIVA 115.Uno] [LIVA 115.Dos] Devolución del saldo a favor existente a 31 de diciembre de cada año, en
la autoliquidación del último período de liquidación, salvo para los sujetos pasivos del art. 116. -/
structure DevolucionGeneral where
  /-- Saldo a favor existente a 31 de diciembre. -/
  saldoAFavorA31DeDiciembre : Centimos := 0
  /-- El sujeto pasivo está en el supuesto del art. 116, que devuelve al término de cada período. -/
  esDelArt116 : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 115.Uno] ¿Procede la solicitud de devolución general? Hace falta un saldo a favor y no estar en
el supuesto del art. 116. -/
def DevolucionGeneral.procede (d : DevolucionGeneral) : Bool :=
  !d.esDelArt116 && 0 < d.saldoAFavorA31DeDiciembre

example : DevolucionGeneral.procede { saldoAFavorA31DeDiciembre := euros 3000 } = true := by decide
example : DevolucionGeneral.procede {} = false := by decide
example : DevolucionGeneral.procede
    { saldoAFavorA31DeDiciembre := euros 3000, esDelArt116 := true } = false := by decide

/-- [LIVA 115.Uno] Sin saldo a favor a 31 de diciembre no hay nada que devolver. -/
theorem sin_saldo_a_favor_no_hay_devolucion (d : DevolucionGeneral)
    (h : d.saldoAFavorA31DeDiciembre = 0) : d.procede = false := by
  simp [DevolucionGeneral.procede, h]

/-- [LIVA 115.Dos] Quien devuelve al término de cada período de liquidación (art. 116) no usa la
devolución general del art. 115: no espera al saldo a favor a 31 de diciembre. -/
theorem el_del_116_no_usa_la_devolucion_general (d : DevolucionGeneral) (h : d.esDelArt116 = true) :
    d.procede = false := by
  simp [DevolucionGeneral.procede, h]

/-- [LIVA 115.Tres] Plazo de seis meses para que la Administración practique la liquidación provisional. -/
def mesesDelPlazoDeLiquidacion : Nat := 6

/-- [LIVA 115.Tres] Momento desde el que se cuentan los seis meses. -/
inductive InicioDelPlazoDeLiquidacion where
  /-- Regla general: el término del plazo de presentación de la autoliquidación. -/
  | terminoDelPlazoDePresentacion
  /-- Si la autoliquidación se presentó fuera de plazo, la fecha de su presentación. -/
  | fechaDePresentacionFueraDePlazo
  deriving Repr, DecidableEq

/-- [LIVA 115.Tres] Inicio del cómputo según se haya presentado o no en plazo. -/
def inicioDelPlazoDeLiquidacion (presentadaFueraDePlazo : Bool) : InicioDelPlazoDeLiquidacion :=
  if presentadaFueraDePlazo then .fechaDePresentacionFueraDePlazo else .terminoDelPlazoDePresentacion

example : inicioDelPlazoDeLiquidacion false = .terminoDelPlazoDePresentacion := by decide
example : inicioDelPlazoDeLiquidacion true = .fechaDePresentacionFueraDePlazo := by decide
example : mesesDelPlazoDeLiquidacion = 6 := by decide

/-- [LIVA 115.Tres] Si no se practica la liquidación provisional en el plazo, la Administración devuelve de
oficio el importe total solicitado. -/
def devolucionDeOficio (huboLiquidacionProvisionalEnPlazo : Bool) : Bool :=
  !huboLiquidacionProvisionalEnPlazo

example : devolucionDeOficio false = true := by decide
example : devolucionDeOficio true = false := by decide

/-- [LIVA 115.Tres] Pasados los seis meses sin liquidación provisional, la devolución es de oficio por el
importe total solicitado. -/
theorem sin_liquidacion_provisional_hay_devolucion_de_oficio :
    devolucionDeOficio false = true := by decide

/-! ## Artículo 116. Devolución al fin de cada período de liquidación -/

/-- [LIVA 116.Uno] Opción por la devolución del saldo a favor existente al término de cada período de
liquidación, con período de liquidación mensual. -/
structure DevolucionMensual where
  /-- El sujeto pasivo opta por este procedimiento. -/
  optaPorLaDevolucionMensual : Bool := false
  /-- Saldo a favor al término del período de liquidación. -/
  saldoAFavorDelPeriodo : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIVA 116.Uno] ¿Procede la devolución al término del período? Hace falta la opción y saldo a favor. -/
def DevolucionMensual.procede (d : DevolucionMensual) : Bool :=
  d.optaPorLaDevolucionMensual && 0 < d.saldoAFavorDelPeriodo

/-- [LIVA 116.Uno] El período de liquidación de quien opta por este procedimiento es el mes natural, con
independencia de su volumen de operaciones. -/
def DevolucionMensual.mesesDelPeriodo (_ : DevolucionMensual) : Nat := 1

example : DevolucionMensual.procede
    { optaPorLaDevolucionMensual := true, saldoAFavorDelPeriodo := euros 500 } = true := by decide
example : DevolucionMensual.procede { saldoAFavorDelPeriodo := euros 500 } = false := by decide
example : DevolucionMensual.procede { optaPorLaDevolucionMensual := true } = false := by decide
example : DevolucionMensual.mesesDelPeriodo {} = 1 := by decide

/-- [LIVA 116.Uno] Sin la opción no hay devolución al término de cada período, aunque haya saldo a favor. -/
theorem sin_opcion_no_hay_devolucion_mensual (d : DevolucionMensual)
    (h : d.optaPorLaDevolucionMensual = false) : d.procede = false := by
  simp [DevolucionMensual.procede, h]

/-- [LIVA 116.Dos] Importación de bienes por la persona jurídica del art. 15.Dos: puede recuperar la cuota
del impuesto cuando acredite la expedición o transporte de los bienes a otro Estado miembro y el pago del
impuesto en dicho Estado. -/
structure ImportacionDelArt15Dos where
  acreditaLaExpedicionOTransporteAOtroEstadoMiembro : Bool := false
  acreditaElPagoDelImpuestoEnEseEstado : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 116.Dos] ¿Procede la recuperación de la cuota de la importación? Hacen falta las dos
acreditaciones. -/
def ImportacionDelArt15Dos.procedeLaRecuperacion (i : ImportacionDelArt15Dos) : Bool :=
  i.acreditaLaExpedicionOTransporteAOtroEstadoMiembro && i.acreditaElPagoDelImpuestoEnEseEstado

example : ImportacionDelArt15Dos.procedeLaRecuperacion
    { acreditaLaExpedicionOTransporteAOtroEstadoMiembro := true,
      acreditaElPagoDelImpuestoEnEseEstado := true } = true := by decide
example : ImportacionDelArt15Dos.procedeLaRecuperacion
    { acreditaLaExpedicionOTransporteAOtroEstadoMiembro := true } = false := by decide

/-- [LIVA 116.Dos] Sin la acreditación del pago en el otro Estado miembro no se recupera la cuota de la
importación. -/
theorem sin_pago_en_el_otro_estado_no_hay_recuperacion (i : ImportacionDelArt15Dos)
    (h : i.acreditaElPagoDelImpuestoEnEseEstado = false) : i.procedeLaRecuperacion = false := by
  simp [ImportacionDelArt15Dos.procedeLaRecuperacion, h]

/-! ## Artículo 117. Devoluciones a exportadores en régimen de viajeros -/

/-- [LIVA 117] Devolución de las cuotas soportadas en las adquisiciones del régimen de viajeros del
art. 21.2.º -/
structure RegimenDeViajeros where
  /-- La venta se ha hecho en el régimen de viajeros del art. 21.2.º -/
  ventaEnRegimenDeViajeros : Bool := true
  /-- 117.Dos: la venta la efectúa un sujeto pasivo a quien es aplicable el recargo de equivalencia. -/
  vendedorEnRecargoDeEquivalencia : Bool := false
  /-- 117.Tres: la devolución se practica a través de entidades colaboradoras. -/
  aTravesDeEntidadColaboradora : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 117.Uno] La devolución procede en el régimen de viajeros y se ajusta a los requisitos y al
procedimiento reglamentarios. -/
def RegimenDeViajeros.procedeLaDevolucion (r : RegimenDeViajeros) : Bool :=
  r.ventaEnRegimenDeViajeros

example : RegimenDeViajeros.procedeLaDevolucion {} = true := by decide
example : RegimenDeViajeros.procedeLaDevolucion { ventaEnRegimenDeViajeros := false } = false := by
  decide

/-- [LIVA 117.Dos] La devolución también procede cuando la venta la hace un sujeto pasivo en recargo de
equivalencia. -/
theorem el_recargo_de_equivalencia_tambien_devuelve :
    RegimenDeViajeros.procedeLaDevolucion { vendedorEnRecargoDeEquivalencia := true } = true := by decide

/-- [LIVA 117.Tres] La devolución puede practicarse a través de entidades colaboradoras. -/
theorem la_entidad_colaboradora_no_altera_el_derecho :
    RegimenDeViajeros.procedeLaDevolucion { aTravesDeEntidadColaboradora := true } = true := by decide

/-! ## Artículo 117 bis. Solicitudes de devolución de establecidos en el territorio, Canarias, Ceuta y
Melilla por cuotas soportadas en la Comunidad -/

/-- [LIVA 117 bis] Solicitud de devolución de las cuotas soportadas en operaciones efectuadas en la
Comunidad con excepción de las realizadas en el territorio de aplicación del impuesto. -/
structure Solicitud117bis where
  /-- El solicitante está establecido en el territorio de aplicación, Canarias, Ceuta o Melilla. -/
  establecidoEnElTerritorioOCanariasCeutaOMelilla : Bool := true
  /-- Las cuotas se soportaron en operaciones efectuadas en la Comunidad fuera del territorio. -/
  cuotasSoportadasEnLaComunidadFueraDelTerritorio : Bool := true
  /-- Se presenta por vía electrónica en los formularios del portal de la Agencia Estatal de Administración
  Tributaria. -/
  presentadaPorViaElectronica : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 117 bis] ¿Es admisible la solicitud? -/
def Solicitud117bis.esAdmisible (s : Solicitud117bis) : Bool :=
  s.establecidoEnElTerritorioOCanariasCeutaOMelilla &&
    s.cuotasSoportadasEnLaComunidadFueraDelTerritorio && s.presentadaPorViaElectronica

example : Solicitud117bis.esAdmisible { presentadaPorViaElectronica := true } = true := by decide
example : Solicitud117bis.esAdmisible {} = false := by decide
example : Solicitud117bis.esAdmisible
    { cuotasSoportadasEnLaComunidadFueraDelTerritorio := false,
      presentadaPorViaElectronica := true } = false := by decide

/-- [LIVA 117 bis] Las cuotas soportadas en el propio territorio de aplicación no se piden por esta vía. -/
theorem las_cuotas_del_territorio_no_van_por_el_117bis (s : Solicitud117bis)
    (h : s.cuotasSoportadasEnLaComunidadFueraDelTerritorio = false) : s.esAdmisible = false := by
  simp [Solicitud117bis.esAdmisible, h]

/-! ## Artículo 118. Garantías de las devoluciones -/

/-- [LIVA 118] Garantía que la Administración puede exigir en los supuestos de devolución del capítulo. -/
structure Garantia where
  importe : Centimos := 0
  /-- La garantía se considera suficiente. -/
  esSuficiente : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 118] La Administración tributaria puede exigir garantías suficientes; la ley no fija cuantía ni
clase, de modo que el juicio de suficiencia se modela como dato. -/
def puedeExigirseGarantia (_ : Garantia) : Bool := true

/-- [LIVA 118] Garantía suficiente aportada. -/
def Garantia.adecuada (g : Garantia) : Bool := g.esSuficiente

example : puedeExigirseGarantia {} = true := by decide
example : Garantia.adecuada { importe := euros 5000 } = false := by decide
example : Garantia.adecuada { importe := euros 5000, esSuficiente := true } = true := by decide

/-! ## Artículo 119. Devoluciones a empresarios no establecidos en el territorio -/

/-- [LIVA 119.Dos] Condiciones que debe reunir durante el período el solicitante de la devolución del
art. 119. -/
structure Condiciones119 where
  /-- 1.º Estar establecido en la Comunidad o en las Islas Canarias, Ceuta o Melilla. -/
  establecidoEnLaComunidadOCanariasCeutaOMelilla : Bool := true
  /-- 2.º No haber realizado en el territorio entregas o prestaciones sujetas distintas de las de las
  letras a) y b) del número 2.º -/
  soloLasOperacionesPermitidasEnElTerritorio : Bool := true
  /-- 3.º No ser destinatario de entregas o prestaciones en las que sea sujeto pasivo por los números 2.º
  y 4.º del art. 84.Uno. -/
  noEsSujetoPasivoPorLaInversionDelDestinatario : Bool := true
  /-- 4.º Cumplir los requisitos y limitaciones del capítulo I, en particular los arts. 95 y 96. -/
  cumpleLosRequisitosDelCapituloI : Bool := true
  /-- 5.º Destinar los bienes y servicios a operaciones que originan el derecho a deducir según la
  normativa del Estado miembro en que está establecido. -/
  destinoQueOriginaDerechoEnSuEstado : Bool := true
  /-- 6.º Presentar la solicitud por vía electrónica a través del portal del Estado miembro. -/
  solicitudElectronicaEnSuEstado : Bool := true
  /-- Art. 119.Uno, párrafo 2.º: es titular de un establecimiento permanente en el territorio y realiza
  desde él entregas o prestaciones durante el período de la solicitud. -/
  actuaDesdeUnEstablecimientoPermanenteEnElTerritorio : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 119.Uno, párrafo 2.º] ¿Se considera no establecido en el territorio? El titular de un
establecimiento permanente lo es si no realiza desde él entregas ni prestaciones durante el período. -/
def Condiciones119.seConsideraNoEstablecido (c : Condiciones119) : Bool :=
  !c.actuaDesdeUnEstablecimientoPermanenteEnElTerritorio

/-- [LIVA 119.Dos] ¿Reúne el solicitante las seis condiciones del apartado dos? -/
def Condiciones119.cumple (c : Condiciones119) : Bool :=
  c.seConsideraNoEstablecido && c.establecidoEnLaComunidadOCanariasCeutaOMelilla &&
    c.soloLasOperacionesPermitidasEnElTerritorio && c.noEsSujetoPasivoPorLaInversionDelDestinatario &&
    c.cumpleLosRequisitosDelCapituloI && c.destinoQueOriginaDerechoEnSuEstado &&
    c.solicitudElectronicaEnSuEstado

/-- Un empresario alemán sin establecimiento permanente en España que cumple todo. -/
def solicitanteAleman : Condiciones119 := {}

example : Condiciones119.cumple solicitanteAleman = true := by decide
example : Condiciones119.cumple { soloLasOperacionesPermitidasEnElTerritorio := false } = false := by
  decide
example : Condiciones119.cumple { destinoQueOriginaDerechoEnSuEstado := false } = false := by decide
example : Condiciones119.cumple { solicitudElectronicaEnSuEstado := false } = false := by decide
example : Condiciones119.cumple
    { actuaDesdeUnEstablecimientoPermanenteEnElTerritorio := true } = false := by decide

/-- [LIVA 119.Uno] El titular de un establecimiento permanente que realiza entregas desde él está
establecido y no puede usar este régimen. -/
theorem el_establecimiento_permanente_con_entregas_no_es_no_establecido :
    Condiciones119.cumple { actuaDesdeUnEstablecimientoPermanenteEnElTerritorio := true } = false := by
  decide

/-- [LIVA 119.Dos.5.º] Destinar los bienes a operaciones que no originan derecho en el Estado de
establecimiento impide la devolución. -/
theorem sin_destino_con_derecho_no_hay_devolucion (c : Condiciones119)
    (h : c.destinoQueOriginaDerechoEnSuEstado = false) : c.cumple = false := by
  simp [Condiciones119.cumple, h]

/-- [LIVA 119.Cuatro] Umbrales de la solicitud según el período de devolución. El texto remite el umbral
al desarrollo reglamentario; se toman los del Reglamento del IVA (RD 1624/1992): 400 € por período
trimestral o inferior y 50 € por período anual.

Interpretación: el umbral es un mínimo, de modo que la solicitud se admite cuando el importe global lo
alcanza, sin que la ley permita solicitudes por debajo.
Caso: una solicitud trimestral de 400 € se admite y una de 399 € no; una anual de 50 € se admite y una de
49 € no.
Fuente: LIVA art. 119.Cuatro (remisión reglamentaria) y RD 1624/1992, por el que se aprueba el Reglamento
del Impuesto sobre el Valor Añadido. -/
structure Umbrales119 where
  /-- Umbral de las solicitudes de período trimestral o inferior. -/
  trimestral : Centimos := euros 400
  /-- Umbral de las solicitudes de período anual. -/
  anual : Centimos := euros 50
  deriving Repr, DecidableEq

/-- [LIVA 119.Cuatro] ¿Se admite la solicitud por su importe global? -/
def Umbrales119.seAdmite (u : Umbrales119) (importeGlobal : Centimos) (periodoAnual : Bool) : Bool :=
  importeGlobal ≥ (if periodoAnual then u.anual else u.trimestral)

example : Umbrales119.seAdmite {} (euros 400) false = true := by decide
example : Umbrales119.seAdmite {} (euros 399) false = false := by decide
example : Umbrales119.seAdmite {} (euros 50) true = true := by decide
example : Umbrales119.seAdmite {} (euros 49) true = false := by decide

/-- [LIVA 119.Cuatro] El umbral trimestral es más alto que el anual: 400 € frente a 50 €. -/
theorem el_umbral_trimestral_es_mayor :
    Umbrales119.seAdmite {} (euros 399) true = true ∧
      Umbrales119.seAdmite {} (euros 399) false = false := by decide

/-- [LIVA 119.Cinco] Las solicitudes deben referirse a períodos no superiores al año natural ni inferiores
a tres meses; cabe un período menor cuando constituye el saldo de un año natural. -/
def periodoAdmisible (meses : Nat) (esElSaldoDeUnAnioNatural : Bool) : Bool :=
  meses ≤ 12 && (3 ≤ meses || esElSaldoDeUnAnioNatural)

example : periodoAdmisible 3 false = true := by decide
example : periodoAdmisible 2 false = false := by decide
example : periodoAdmisible 2 true = true := by decide
example : periodoAdmisible 12 false = true := by decide
example : periodoAdmisible 13 false = false := by decide
example : periodoAdmisible 1 true = true := by decide

/-- [LIVA 119.Cinco] Un período de dos meses sólo es admisible si es el saldo de un año natural. -/
theorem el_periodo_corto_solo_como_saldo :
    periodoAdmisible 2 true = true ∧ periodoAdmisible 2 false = false := by decide

/-- [LIVA 119.Cinco] Ninguna solicitud puede referirse a más de un año natural. -/
theorem mas_de_un_anio_no_es_admisible (saldo : Bool) : periodoAdmisible 13 saldo = false := by
  cases saldo <;> decide

/-! ## Artículo 119 bis. Devoluciones a empresarios no establecidos ni en el territorio ni en la
Comunidad, Canarias, Ceuta o Melilla -/

/-- [LIVA 119 bis.Uno] Condiciones añadidas para los solicitantes establecidos fuera de la Comunidad,
Canarias, Ceuta y Melilla. -/
structure Condiciones119bis where
  /-- 1.º Nombramiento previo de un representante residente en el territorio, que responde solidariamente
  en los casos de devolución improcedente. -/
  representanteResidenteEnElTerritorio : Bool := false
  /-- 2.º Estar establecido en un Estado en que exista reciprocidad de trato reconocida por resolución de la
  Dirección General de Tributos. -/
  reciprocidadReconocida : Bool := false
  /-- 3.º Supuestos exceptuados de la reciprocidad: el suministro de plantillas, moldes y equipos para
  fabricar bienes que se expiden fuera de la Comunidad y los servicios de acceso, hostelería, restauración
  y transporte vinculados a ferias, congresos y exposiciones. -/
  supuestoExceptuadoDeReciprocidad : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 119 bis.Uno] ¿Se cumple la condición añadida? Hace falta representante y reciprocidad, salvo en
los supuestos exceptuados por el número 3.º -/
def Condiciones119bis.cumple (c : Condiciones119bis) : Bool :=
  c.representanteResidenteEnElTerritorio &&
    (c.reciprocidadReconocida || c.supuestoExceptuadoDeReciprocidad)

/-- Un fabricante japonés con representante en España y reciprocidad reconocida. -/
def solicitanteJapones : Condiciones119bis :=
  { representanteResidenteEnElTerritorio := true, reciprocidadReconocida := true }

example : Condiciones119bis.cumple solicitanteJapones = true := by decide
example : Condiciones119bis.cumple { reciprocidadReconocida := true } = false := by decide
example : Condiciones119bis.cumple { representanteResidenteEnElTerritorio := true } = false := by decide
example : Condiciones119bis.cumple
    { representanteResidenteEnElTerritorio := true, supuestoExceptuadoDeReciprocidad := true } =
    true := by decide

/-- [LIVA 119 bis.Uno.1.º] Sin representante residente en el territorio no hay devolución, aunque exista
reciprocidad. -/
theorem sin_representante_no_hay_devolucion_119bis (c : Condiciones119bis)
    (h : c.representanteResidenteEnElTerritorio = false) : c.cumple = false := by
  simp [Condiciones119bis.cumple, h]

/-- [LIVA 119 bis.Uno.3.º] Los supuestos exceptuados —plantillas y moldes, y ferias, congresos y
exposiciones— no exigen reciprocidad, pero sí representante. -/
theorem las_ferias_no_exigen_reciprocidad :
    Condiciones119bis.cumple
        { representanteResidenteEnElTerritorio := true, supuestoExceptuadoDeReciprocidad := true } = true ∧
      Condiciones119bis.cumple { supuestoExceptuadoDeReciprocidad := true } = false := by decide

/-! ## Propuestas para el núcleo

Dos utilidades de este módulo las usan también los demás módulos del impuesto y podrían vivir en
`LeyEspanola/IVA/Tipos.lean`, que hoy no las tiene:

* `diferenciaDePuntos`, que es la diferencia en puntos porcentuales de dos porcentajes del art. 104 y la
  usan el art. 101 (sectores diferenciados, más de 50 puntos) y el art. 107 (regularización de bienes de
  inversión, más de 10 puntos);
* `aplicarPorcentaje_monoPorcentaje`, la monotonía de `aplicarPorcentaje` en el porcentaje, que el art. 105
  necesita para decidir el signo de la regularización de la prorrata.

Se dejan aquí, y no en `Nucleo/`, porque son vocabulario del Impuesto sobre el Valor Añadido y no de la
Constitución.
-/

end LeyEspanola.IVA.DeduccionesYProrrata
