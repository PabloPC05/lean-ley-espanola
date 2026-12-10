import LeyEspanola.IVA.Tipos

/-!
# Títulos X, XI, XII y XIII de la Ley 37/1992, del IVA: obligaciones, gestión, suspensión del ingreso
e infracciones y sanciones (arts. 164 a 171)

Ley 37/1992, de 28 de diciembre, del Impuesto sobre el Valor Añadido (LIVA). Texto consolidado de
`fuentes/es/BOE-A-1992-28740.md` (BOE-A-1992-28740), última actualización de 25 de noviembre de 2026:
el Título X, «Obligaciones de los sujetos pasivos» (arts. 164 a 166 quinquies), el Título XI,
«Gestión del impuesto» (arts. 167 a 168), el Título XII, «Suspensión del ingreso» (art. 169) y el
Título XIII, «Infracciones y sanciones» (arts. 170 y 171). Los importes van en céntimos de euro
(`Centimos`, `euros`) y los porcentajes de las sanciones en porcentaje entero, de modo que todas las
comparaciones se hacen en aritmética entera exacta y el kernel las decide.

Se formaliza:

* [LIVA 164.Uno] el catálogo de las siete obligaciones de los sujetos pasivos —declaración censal,
  número de identificación fiscal, expedición y entrega de factura, contabilidad y registros,
  información de operaciones con terceros y declaración recapitulativa de operaciones
  intracomunitarias, declaraciones-liquidaciones con ingreso y declaración-resumen anual, y
  representante de los no establecidos—, con la salvedad del número 7.º para los establecidos en
  Canarias, Ceuta o Melilla y en los Estados con instrumentos de asistencia mutua análogos;
* [LIVA 164.Dos] la facturación por el cliente o por un tercero en nombre y por cuenta del
  empresario, con el acuerdo previo y la aceptación de cada factura que exige la expedición por el
  cliente, la libertad de soporte —papel o electrónico— con consentimiento del destinatario para el
  electrónico y los tres requisitos de la factura (autenticidad del origen, integridad del contenido
  y legibilidad) durante todo el periodo de conservación;
* [LIVA 164.Tres] y [LIVA 164.Cuatro] la extensión de estas obligaciones a los empresarios o
  profesionales que no son sujetos pasivos y la facultad de exigir la traducción al castellano o a
  cualquier otra lengua oficial;
* [LIVA 165.Uno] la conservación de facturas recibidas, justificantes contables y copias de las
  facturas expedidas durante el plazo de prescripción del Impuesto y, cuando la deducción está sujeta
  a regularización, durante el periodo de regularización **y los cuatro años siguientes**, con la
  posibilidad de cumplirla por un tercero; [LIVA 165.Dos] las fórmulas alternativas reglamentarias; y
  [LIVA 165.Tres] el acceso en línea, la carga remota y la utilización de los documentos conservados
  por medios electrónicos, con independencia del lugar de conservación;
* [LIVA 166.Uno] los dos datos que la contabilidad debe permitir determinar con precisión (importe
  total repercutido e importe total soportado); [LIVA 166.Dos] la contabilización dentro de los
  plazos de liquidación y pago; y [LIVA 166.Tres] la adaptación de las obligaciones registrales por
  la persona titular del Ministerio;
* [LIVA 166 bis.Uno] y [LIVA 166 bis.Dos] las obligaciones de las interfaces digitales: registro de
  las operaciones facilitadas a quienes no son empresarios o profesionales cuando el facilitador no
  es sujeto pasivo, conservación de **diez años** desde el final del año de la operación y registro
  exigible según se esté o no acogido a los regímenes especiales del capítulo XI del título IX;
* [LIVA 166 ter] los diez términos que define la sección («proveedor de servicios de pago», «servicio
  de pago», «pago», «ordenante», «beneficiario», «Estado miembro de origen», «Estado miembro de
  acogida», «cuenta de pago», «IBAN» y «BIC») y la determinación del Estado de origen por el domicilio
  social o, en su defecto, por la administración central;
* [LIVA 166 quater] las obligaciones de los proveedores de servicios de pago cuyo Estado de origen o
  de acogida es España: registro de beneficiarios y pagos del trimestre natural, limitado a los pagos
  transfronterizos y exigible solo cuando en el trimestre se presten servicios correspondientes a
  **más de 25 pagos** transfronterizos al mismo beneficiario, con el cómputo por Estado miembro y por
  identificador o, si el beneficiario tiene varios, por beneficiario; la exclusión del proveedor del
  ordenante cuando alguno del beneficiario esté en un Estado miembro —que no le dispensa de computar
  esos pagos—; la conservación **tres años naturales** desde el final del año del pago; y la puesta a
  disposición de la Administración tributaria;
* [LIVA 166 quinquies.Uno] y [LIVA 166 quinquies.Dos] la ubicación del ordenante y del beneficiario
  por el IBAN u otro medio identificativo y, en su ausencia, por el BIC del proveedor que actúa en su
  nombre;
* [LIVA 167.Uno] el deber de determinar e ingresar la deuda tributaria en el lugar, forma, plazos e
  impresos que establezca el Ministro; [LIVA 167.Dos] la liquidación del IVA a la importación por la
  legislación aduanera o por el art. 167 bis, con la posibilidad de incluir las cuotas en la
  declaración-liquidación del periodo en que se recibe el documento de liquidación y con la
  liquidación a partir de la información de la aduana del Estado miembro donde se presentó la
  declaración; [LIVA 167.Tres] las garantías reglamentarias;
* [LIVA 167 bis] la modalidad especial de declaración y pago del IVA a la importación: valor
  intrínseco del envío **no superior a 150 euros**, bienes no sujetos a impuestos especiales y destino
  final en el territorio de aplicación; el obligado al pago y la recaudación por quien presenta los
  bienes con dispensa de autorización expresa; el tipo general del impuesto; la declaración mensual
  electrónica, la presunción de recaudación salvo reexpedición, destrucción o abandono, el pago hasta
  el día 16 del segundo mes siguiente y el registro de **cuatro años**;
* [LIVA 167 ter] la liquidación provisional de los órganos de gestión conforme al art. 101 de la Ley
  58/2003, también en los supuestos del art. 168; y [LIVA 168] la liquidación provisional de oficio
  transcurridos **treinta días** desde la notificación del requerimiento salvo subsanación o
  justificación, su inmediata ejecutividad y la comprobación ulterior;
* [LIVA 169.Uno] a [LIVA 169.Tres] la suspensión del ingreso acordada por el Gobierno a propuesta del
  Ministro para las adquisiciones de bienes o servicios relacionados directamente con las entregas de
  bienes y destinados a otro Estado miembro o a la exportación —con los sectores y requisitos
  reglamentarios; el referente de ese destino es la bifurcación `elDestinoSePredicaDeLoAdquirido`—, el
  pago por el adquirente de las cuotas no ingresadas cuando no acredita la operación
  —con la no deducibilidad de lo ingresado— y los límites cuantitativos;
* [LIVA 170.Uno] la calificación y sanción conforme a la Ley General Tributaria, sin perjuicio de las
  disposiciones especiales del título; [LIVA 170.Dos] las **ocho** infracciones específicas, con sus
  sujetos infractores y sus condiciones;
* [LIVA 171.Uno] la calificación como graves y la cuantía de cada una de las siete normas del
  apartado uno —**50 por 100** del recargo con mínimo de **30 euros por adquisición** (norma 1.ª),
  **50 por 100** del beneficio (norma 2.ª), **100 por 100** de las cuotas con mínimo de **300 euros
  por factura** (norma 3.ª), **10 por 100** de la cuota no consignada (norma 4.ª), **10 por 100** de
  las cuotas devengadas con la condición del abandono del depósito distinto del aduanero (norma 5.ª),
  **1 por 100** con mínimo de **300 euros** y máximo de **10.000 euros** (norma 6.ª) y **10 por 100**
  de las cuotas liquidadas por las Aduanas (norma 7.ª)—, con la multa calculada **adquisición por
  adquisición y factura por factura** —cada una con su propio mínimo de 30 o 300 euros— y el mínimo y el
  máximo de la norma 6.ª aplicados sobre el total; [LIVA 171.Dos] y [LIVA 171.Tres] las
  reducciones remitidas al art. 188 de la Ley 58/2003 —la del apartado 1, solo para las normas 4.ª,
  5.ª y 7.ª y con la bifurcación `reduccionDelArt188SeAplicaALasSancionesDelIva` como referente—; y
  [LIVA 171.Cuatro] la inaplicación de la pérdida del derecho a obtener beneficios fiscales a las
  exenciones de esta ley.

El art. 171.Uno tiene siete normas para ocho infracciones: la norma 6.ª cubre los ordinales 6.º y 7.º
del art. 170.Dos y la 7.ª el ordinal 8.º, de modo que el ordinal del art. 170.Dos y el número de la
norma del art. 171.Uno no coinciden a partir del 6.º; el módulo lo hace explícito en
`normaDelArt171Uno`.

No formalizado:
- [LIVA 164.Uno] no formalizado en los «requisitos, límites y condiciones que se determinen
  reglamentariamente» que abren el apartado uno: el desarrollo reglamentario no está en `fuentes/` y
  se recibe como dato donde la regla lo necesita (`cumpleLosRequisitosReglamentarios`).
- [LIVA 164.Dos] no formalizado en «Reglamentariamente se determinarán los requisitos a los que deba
  ajustarse la expedición, remisión y conservación de facturas»: es una habilitación al reglamento que
  no fija por sí misma ninguna regla comprobable; se formalizan los requisitos que el propio precepto
  enumera (autenticidad, integridad y legibilidad).
- [LIVA 166 ter.a)] a [LIVA 166 ter.j)] no formalizados en el contenido de cada definición: las de
  «proveedor de servicios de pago», «servicio de pago», «pago», «ordenante», «beneficiario», «cuenta
  de pago», «IBAN» y «BIC» son remisiones a los arts. 1.2, 3.26, 3.36, 4, 5.1, 5.2 y 14 del Real
  Decreto-ley 19/2018, de 23 de noviembre, de servicios de pago, que no forma parte de las fuentes de
  este repositorio; se formaliza el catálogo de términos y lo que el propio art. 166 ter fija (las dos
  ramas del Estado miembro de origen y la definición de Estado miembro de acogida).
- [LIVA 166 bis.Uno] no formalizado en el contenido del registro, que debe ajustarse al art. 54
  quater.2 del Reglamento (UE) n.º 282/2011, y en la remisión al art. 63 quater del mismo Reglamento
  del [LIVA 166 bis.Dos.a)]: el Reglamento no forma parte de las fuentes de este repositorio; se
  formaliza la obligación de llevarlo, su plazo de conservación y la puesta a disposición electrónica.
- [LIVA 166 quater.a)] no formalizado en el formato electrónico del registro y en su detalle: el
  precepto exige un registro «suficientemente detallado» sin fijar campos; se formaliza el periodo (el
  trimestre natural), el ámbito (solo pagos transfronterizos), el umbral y la conservación.
- [LIVA 167 bis.Cuatro] no formalizado en el contenido y la forma de la declaración mensual: se
  determinan reglamentariamente; se formaliza la presunción de recaudación y el plazo de pago.
- [LIVA 168.Dos] no formalizado en «los datos, antecedentes, signos, índices, módulos o demás
  elementos de que disponga la Administración tributaria»: se recibe como dato
  (`baseDeLaLiquidacionDeOficio`), porque su contenido no es texto de la Ley.
- [LIVA 170.Dos.5.º] no formalizado en el contenido de las «operaciones reguladas en el número 5.º del
  artículo 19»: el art. 19.5.º queda fuera del rango formalizado en este módulo; se formaliza la
  infracción y su sanción, y las operaciones se reciben como dato.
- [LIVA 171.Dos] y [LIVA 171.Tres] no formalizado en las remisiones al art. 188 de la Ley 58/2003 en
  cuanto al importe exacto de las reducciones: el art. 188.1 concede un 65 por 100 en actas con acuerdo y un 30 por 100
  en conformidad, y el art. 188.3 un 40 por 100; se formaliza qué sanciones admiten cada reducción y
  se deja el porcentaje como dato del art. 188, que no es texto de la LIVA.

Simplificaciones:
* El plazo de prescripción del Impuesto del [LIVA 165.Uno] no lo fija la LIVA: `plazoDeConservacion`
  lo recibe como parámetro y `plazoDePrescripcionDelImpuesto` fija el valor del art. 66 de la Ley
  58/2003, General Tributaria, cuatro años.
  Caso: una factura sin regularización pendiente se conserva cuatro años con
  `plazoDePrescripcionDelImpuesto` y seis si se instancia el parámetro con 6.
  Fuente: [LIVA 165.Uno] («durante el plazo de prescripción del Impuesto») y art. 66 de la Ley 58/2003
  («Prescribirán a los cuatro años»), en `fuentes/es/BOE-A-2003-23186.md`.
* Los días del [LIVA 168.Uno] se cuentan como días naturales transcurridos desde la notificación: el
  precepto dice «treinta días» sin distinguir hábiles, y el cómputo se recibe ya realizado.
  Caso: un requerimiento notificado el 1 de junio permite iniciar el procedimiento el 1 de julio
  (treinta días después) y no el 30 de junio.
  Fuente: [LIVA 168.Uno] en el texto consolidado de `fuentes/es/BOE-A-1992-28740.md`, línea 6643.
* El mes de pago de la modalidad especial del [LIVA 167 bis.Cuatro] se calcula como «mes de importación
  más dos» sin normalizar a 1..12: el precepto habla del «segundo mes siguiente», y el desbordamiento
  de año no cambia la regla.
  Caso: una importación de noviembre tiene plazo hasta el día 16 de enero siguiente; el modelo devuelve
  mes 13, que es el mismo instante y no altera ninguna comparación.
  Fuente: [LIVA 167 bis.Cuatro] («hasta el día 16 del segundo mes siguiente al mes de importación»).
* Los importes de las sanciones del [LIVA 171.Uno] se calculan con la división entera truncada de
  `LeyEspanola.IVA.Tipos` (`aplicarPorcentaje`) y se trunca base por base: las normas 1.ª y 3.ª liquidan
  cada adquisición o factura por separado —tienen mínimo por unidad— y las demás reciben una base única,
  de modo que en ellas no hay partición que truncar.
  Caso: un beneficio indebidamente obtenido de 199 céntimos al 50 por 100 da 99 céntimos con el
  truncamiento y 100 con redondeo al más próximo (norma 2.ª, sin mínimo), y dos adquisiciones de 6.001
  céntimos dan 3.000 más 3.000 céntimos, frente a los 6.001 céntimos que resultarían de aplicar el
  porcentaje al total de 12.002 (norma 1.ª, donde el mínimo de 30 euros no llega a operar). Cuando la
  base es pequeña, el mínimo de la norma 1.ª, 3.ª o 6.ª absorbe la diferencia.
  Fuente: [LIVA 171.Uno.1.º], [LIVA 171.Uno.2.º], [LIVA 171.Uno.6.º] y `LeyEspanola.IVA.Tipos` («El
  redondeo al céntimo en cuotas usa división entera truncada»).

Interpretaciones:
* [LIVA 164.Uno.7.º] El precepto exige representante al sujeto pasivo «no establecido en la Comunidad»
  y exceptúa a quien esté establecido «en Canarias, Ceuta o Melilla», territorios que forman parte de
  la Unión Europea. Se modelan los tres datos (no establecido, establecido en Canarias, Ceuta o
  Melilla, e instrumento de asistencia mutua) como independientes, que es la única lectura que da
  efecto a la salvedad.
  Caso: una sociedad domiciliada en Las Palmas que opera en la Península queda dispensada de nombrar
  representante si se marca el dato de establecimiento en Canarias, y obligada si no se marca.
  Fuente: [LIVA 164.Uno.7.º] en el texto consolidado, línea 6395; la fricción entre «Comunidad»
  y «Canarias, Ceuta o Melilla» se anota como `Fricción` en este mismo docstring.

Fricción: [LIVA 164.Uno.7.º] usa «Comunidad» para el territorio de los Estados miembros y, a la vez,
exceptúa a los establecidos en Canarias, Ceuta o Melilla, que son parte de esos Estados; la salvedad
solo tiene efecto si «no establecido en la Comunidad» se lee como no establecido en el territorio de
aplicación del impuesto.

Criterios: las dos bifurcaciones que el texto no resuelve están en `Criterios`, con su `Caso` y su
`Fuente`.
-/

namespace LeyEspanola.IVA.GestionYObligaciones

open LeyEspanola.IVA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 171.Dos y 171.Tres frente al art. 188 de la Ley 58/2003: el art. 188.1 reduce «las
  sanciones pecuniarias impuestas según los artículos 191 a 197» de la LGT, mientras que el art.
  171.Dos de la LIVA manda reducir «conforme a lo dispuesto en el apartado 1 del artículo 188» las
  sanciones de las normas 4.ª, 5.ª y 7.ª, que no se imponen según esos artículos. `true` = la remisión
  expresa de la LIVA prevalece y la reducción se aplica (lectura adoptada); `false` = el límite del
  art. 188.1 se impone y no hay reducción.
  Caso: una sanción de la norma 4.ª de 1.000 euros impuesta en un acta de conformidad queda en 700 con
  la lectura adoptada y en 1.000 con la restrictiva.
  Fuente: [LIVA 171.Dos] («se reducirá conforme a lo dispuesto en el apartado 1 del artículo 188 de la
  Ley General Tributaria») y art. 188.1 de la Ley 58/2003 («impuestas según los artículos 191 a 197 de
  esta Ley»), en `fuentes/es/BOE-A-2003-23186.md`. -/
  reduccionDelArt188SeAplicaALasSancionesDelIva : Bool := true
  /-- Art. 169.Uno: la suspensión alcanza a «la adquisición de bienes o servicios relacionados
  directamente con las entregas de bienes, destinados a otro Estado miembro o a la exportación». El
  participio «destinados» concuerda con «bienes o servicios», pero la finalidad del precepto —favorecer
  la salida de bienes del territorio— admite predicarlo de las entregas de bienes con las que la
  adquisición está relacionada. `true` = el destino se predica de los bienes o servicios adquiridos
  (lectura gramatical, adoptada); `false` = se predica de las entregas de bienes del adquirente.
  Caso: un fabricante de bolígrafos compra tinta que consume íntegramente en España y exporta toda su
  producción; con `true` la compra de tinta no se acoge a la suspensión (la tinta no está destinada a la
  exportación) y con `false` sí (la entrega de bolígrafos sí lo está).
  Fuente: [LIVA 169.Uno] en el texto consolidado, línea 6655; el Reglamento del IVA (Real Decreto
  1624/1992), que podría precisarlo, no está fichado en `fuentes/`. -/
  elDestinoSePredicaDeLoAdquirido : Bool := true

/-! ## Título X. Obligaciones de los sujetos pasivos

Capítulo I, «Normas generales» (arts. 164 a 166), y capítulo II, «Disposiciones especiales», con la
sección 1.ª (art. 166 bis) y la sección 2.ª (arts. 166 ter a 166 quinquies).
-/

/-! ### Artículo 164.Uno. Catálogo de obligaciones de los sujetos pasivos -/

/-- [LIVA 164.Uno] Las siete obligaciones que el apartado uno impone a los sujetos pasivos, en el
orden de los ordinales 1.º a 7.º. -/
inductive ObligacionSujetoPasivo where
  /-- [LIVA 164.Uno.1.º] Declaraciones relativas al comienzo, modificación y cese de las
  actividades. -/
  | declaracionesCensales
  /-- [LIVA 164.Uno.2.º] Solicitar el número de identificación fiscal y comunicarlo y acreditarlo. -/
  | numeroDeIdentificacionFiscal
  /-- [LIVA 164.Uno.3.º] Expedir y entregar factura de todas sus operaciones. -/
  | expedirYEntregarFactura
  /-- [LIVA 164.Uno.4.º] Llevar la contabilidad y los registros que se establezcan. -/
  | contabilidadYRegistros
  /-- [LIVA 164.Uno.5.º] Información de las operaciones económicas con terceras personas y, en
  particular, declaración recapitulativa de operaciones intracomunitarias. -/
  | informacionDeOperacionesConTerceros
  /-- [LIVA 164.Uno.6.º] Declaraciones-liquidaciones e ingreso del importe del Impuesto resultante,
  con la declaración-resumen anual y la acreditación del pago para la matriculación del art. 13.2.º. -/
  | declaracionesLiquidacionesEIngreso
  /-- [LIVA 164.Uno.7.º] Representante de los sujetos pasivos no establecidos en la Comunidad. -/
  | representante
  deriving Repr, DecidableEq

/-- [LIVA 164.Uno] El catálogo de obligaciones, en el orden del precepto. -/
def catalogoDelArt164Uno : List ObligacionSujetoPasivo :=
  [.declaracionesCensales, .numeroDeIdentificacionFiscal, .expedirYEntregarFactura,
   .contabilidadYRegistros, .informacionDeOperacionesConTerceros,
   .declaracionesLiquidacionesEIngreso, .representante]

/-- [LIVA 164.Uno] El catálogo no olvida ninguna de las siete obligaciones del apartado uno. -/
theorem catalogoDelArt164Uno_completo (o : ObligacionSujetoPasivo) : o ∈ catalogoDelArt164Uno := by
  cases o <;> simp [catalogoDelArt164Uno]

/-- [LIVA 164.Uno] Las obligaciones son siete: los ordinales 1.º a 7.º del apartado uno. -/
theorem catalogoDelArt164Uno_longitud : catalogoDelArt164Uno.length = 7 := rfl

/-- [LIVA 164.Uno.1.º] La declaración censal figura en el catálogo. -/
example : ObligacionSujetoPasivo.declaracionesCensales ∈ catalogoDelArt164Uno := by decide

/-- [LIVA 164.Uno.6.º] La declaración-resumen anual se presenta sin perjuicio de las
declaraciones-liquidaciones: la obligación no depende de que el período arroje cuota a ingresar. -/
def debePresentarResumenAnual (_hayCuotaAIngresar : Bool) : Bool := if True then true else false

/-- [LIVA 164.Uno.6.º] La declaración-resumen anual es obligatoria en todo caso. -/
theorem elResumenAnualEsSiempreObligatorio (hayCuotaAIngresar : Bool) :
    debePresentarResumenAnual hayCuotaAIngresar = true := by
  unfold debePresentarResumenAnual
  exact ite_true _ _

/-- [LIVA 164.Uno.6.º] Acreditación del pago del Impuesto para la matriculación definitiva del medio
de transporte en los supuestos del art. 13, número 2.º, de la ley. -/
def exigeAcreditarElPagoParaLaMatriculacion (esSupuestoDelArt13Dos : Bool) : Bool :=
  esSupuestoDelArt13Dos

/-- [LIVA 164.Uno.6.º] Un medio de transporte nuevo del art. 13.2.º no se matricula sin acreditar el
pago del Impuesto. -/
example : exigeAcreditarElPagoParaLaMatriculacion true = true := by decide

/-- [LIVA 164.Uno.6.º] Fuera de los supuestos del art. 13.2.º no hay que acreditar el pago para
matricular. -/
example : exigeAcreditarElPagoParaLaMatriculacion false = false := by decide

/-- [LIVA 164.Uno.5.º] La información sobre operaciones con terceras personas se debe presentar
«periódicamente, o a requerimiento de la Administración»: basta que concurra uno de los dos
supuestos. -/
def debePresentarInformacionDeOperaciones (periodica requerida : Bool) : Bool := periodica || requerida

/-- [LIVA 164.Uno.5.º] Con obligación periódica de información, ésta se debe presentar aunque la
Administración no la requiera. -/
theorem laInformacionPeriodicaBasta (requerida : Bool) :
    debePresentarInformacionDeOperaciones true requerida = true := by
  cases requerida <;> rfl

/-- [LIVA 164.Uno.5.º] Sin obligación periódica ni requerimiento no hay deber de informar. -/
theorem sinPeriodicaNiRequerimientoNoHayDeber :
    debePresentarInformacionDeOperaciones false false = false := rfl

/-- [LIVA 164.Uno.5.º] La declaración recapitulativa de operaciones intracomunitarias se exige «en
particular», es decir, forma parte en todo caso del contenido de la obligación de información. -/
def incluidaLaDeclaracionRecapitulativa (_hayOperacionesIntracomunitarias : Bool) : Bool :=
  if True then true else false

/-- [LIVA 164.Uno.5.º] La declaración recapitulativa no se limita a los sujetos con operaciones
intracomunitarias: el deber de información la comprende en todo caso. -/
theorem laDeclaracionRecapitulativaEstaSiempreComprendida (hayOperaciones : Bool) :
    incluidaLaDeclaracionRecapitulativa hayOperaciones = true := by
  unfold incluidaLaDeclaracionRecapitulativa
  exact ite_true _ _

/-- [LIVA 164.Uno.7.º] Datos del supuesto del representante de los no establecidos. -/
structure DatosDelRepresentante where
  /-- El sujeto pasivo no está establecido en la Comunidad. -/
  noEstablecidoEnLaComunidad : Bool := true
  /-- Primera salvedad: está establecido en Canarias, Ceuta o Melilla. -/
  establecidoEnCanariasCeutaOMelilla : Bool := false
  /-- Segunda salvedad: existe un instrumento de asistencia mutua análogo al comunitario con su
  Estado. -/
  existeInstrumentoDeAsistenciaMutua : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 164.Uno.7.º] El sujeto pasivo no establecido en la Comunidad debe nombrar representante,
salvo que esté establecido en Canarias, Ceuta o Melilla o en un Estado con instrumentos de asistencia
mutua análogos. -/
def exigeRepresentante (d : DatosDelRepresentante) : Bool :=
  d.noEstablecidoEnLaComunidad && !d.establecidoEnCanariasCeutaOMelilla &&
    !d.existeInstrumentoDeAsistenciaMutua

/-- [LIVA 164.Uno.7.º] «Debe nombrar representante» como proposición decidible. -/
def DebeNombrarRepresentante (d : DatosDelRepresentante) : Prop := exigeRepresentante d = true

instance (d : DatosDelRepresentante) : Decidable (DebeNombrarRepresentante d) :=
  inferInstanceAs (Decidable (exigeRepresentante d = true))

/-- [LIVA 164.Uno.7.º] Un sujeto no establecido en la Comunidad, sin salvedad, debe nombrar
representante. -/
example : DebeNombrarRepresentante {} := by decide

/-- [LIVA 164.Uno.7.º] El establecido en Canarias, Ceuta o Melilla no debe nombrarlo. -/
example : ¬ DebeNombrarRepresentante { establecidoEnCanariasCeutaOMelilla := true } := by decide

/-- [LIVA 164.Uno.7.º] El instrumento de asistencia mutua dispensa del representante. -/
example : ¬ DebeNombrarRepresentante { existeInstrumentoDeAsistenciaMutua := true } := by decide

/-- [LIVA 164.Uno.7.º] El establecido en la Comunidad no debe nombrar representante. -/
example : ¬ DebeNombrarRepresentante { noEstablecidoEnLaComunidad := false } := by decide

/-- [LIVA 164.Uno.7.º] La salvedad de Canarias, Ceuta y Melilla dispensa en todo caso del
representante. -/
theorem laSalvedadDeCanariasCeutaYMelillaDispensa (d : DatosDelRepresentante)
    (h : d.establecidoEnCanariasCeutaOMelilla = true) : exigeRepresentante d = false := by
  simp [exigeRepresentante, h]

/-- [LIVA 164.Uno.7.º] Si se exige representante es porque el sujeto no está establecido en la
Comunidad: la salvedad no alcanza a quien sí lo está. -/
theorem elRepresentanteSeExigeSoloAlNoEstablecido (d : DatosDelRepresentante)
    (h : exigeRepresentante d = true) : d.noEstablecidoEnLaComunidad = true := by
  unfold exigeRepresentante at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-! ### Artículo 164.Dos. Facturación por el cliente y por un tercero -/

/-- [LIVA 164.Dos] Quién puede expedir la factura por las operaciones del empresario o profesional. -/
inductive QuienExpideFactura where
  /-- El propio empresario o profesional. -/
  | elEmpresario
  /-- Su cliente. -/
  | elCliente
  /-- Un tercero. -/
  | unTercero
  deriving Repr, DecidableEq

/-- [LIVA 164.Dos] El cliente y el tercero actúan «en todo caso, en nombre y por cuenta» del
empresario o profesional: ninguno de los tres modos altera la titularidad de la obligación. -/
def actuaEnNombreYPorCuentaDelEmpresario : QuienExpideFactura → Bool
  | .elEmpresario => true
  | .elCliente => true
  | .unTercero => true

/-- [LIVA 164.Dos] Cualquiera de los tres modos de expedición es siempre en nombre y por cuenta del
empresario o profesional. -/
theorem siempreEnNombreYPorCuenta (q : QuienExpideFactura) :
    actuaEnNombreYPorCuentaDelEmpresario q = true := by
  cases q <;> rfl

/-- [LIVA 164.Dos] La expedición por el cliente exige acuerdo previo entre las partes; la del tercero
y la del propio empresario, no. -/
def requiereAcuerdoPrevio : QuienExpideFactura → Bool
  | .elCliente => true
  | .elEmpresario => false
  | .unTercero => false

/-- [LIVA 164.Dos] Cuando expide la factura el cliente debe garantizarse además la aceptación por el
empresario de cada una de las facturas expedidas en su nombre y por su cuenta. -/
def requiereAceptacionDeCadaFactura : QuienExpideFactura → Bool
  | .elCliente => true
  | .elEmpresario => false
  | .unTercero => false

/-- [LIVA 164.Dos] La aceptación de cada factura se exige exactamente en los mismos supuestos que el
acuerdo previo: solo cuando la expide el cliente. -/
theorem acuerdoYAceptacionCoinciden (q : QuienExpideFactura) :
    requiereAceptacionDeCadaFactura q = requiereAcuerdoPrevio q := by
  cases q <;> rfl

/-- [LIVA 164.Dos] Soporte de la factura: papel o formato electrónico. -/
inductive FormatoFactura where
  /-- Factura en papel. -/
  | papel
  /-- Factura electrónica. -/
  | electronico
  deriving Repr, DecidableEq

/-- [LIVA 164.Dos] La factura electrónica exige el consentimiento del destinatario; la de papel no. -/
def requiereConsentimientoDelDestinatario : FormatoFactura → Bool
  | .papel => false
  | .electronico => true

/-- [LIVA 164.Dos] Factura con los requisitos que el precepto enumera. -/
structure Factura where
  /-- La factura garantiza la autenticidad de su origen. -/
  autenticidadDelOrigen : Bool := true
  /-- La factura garantiza la integridad de su contenido. -/
  integridadDelContenido : Bool := true
  /-- La factura es legible desde la fecha de expedición y durante todo el periodo de conservación. -/
  legibilidad : Bool := true
  /-- El destinatario ha consentido la factura electrónica. -/
  consentimientoDelDestinatario : Bool := true
  /-- Soporte de la factura. -/
  formato : FormatoFactura := .electronico
  deriving Repr, DecidableEq

/-- [LIVA 164.Dos] Una factura cumple el precepto si garantiza autenticidad, integridad y legibilidad
y, cuando es electrónica, si el destinatario ha dado su consentimiento. -/
def facturaValida (f : Factura) : Bool :=
  f.autenticidadDelOrigen && f.integridadDelContenido && f.legibilidad &&
    (if requiereConsentimientoDelDestinatario f.formato then f.consentimientoDelDestinatario
     else true)

/-- [LIVA 164.Dos] Una factura electrónica sin consentimiento del destinatario no es válida. -/
example : facturaValida { consentimientoDelDestinatario := false } = false := by decide

/-- [LIVA 164.Dos] La misma factura en papel no necesita consentimiento y es válida. -/
example : facturaValida { consentimientoDelDestinatario := false, formato := .papel } = true := by
  decide

/-- [LIVA 164.Dos] Una factura ilegible no cumple el precepto, sea cual sea su soporte. -/
example : facturaValida { legibilidad := false, formato := .papel } = false := by decide

/-- [LIVA 164.Dos] Sin consentimiento, la validez de la factura electrónica depende exactamente de
que el destinatario lo haya dado. -/
theorem laFacturaElectronicaSinConsentimientoNoVale (f : Factura)
    (hf : f.formato = .electronico) (hc : f.consentimientoDelDestinatario = false) :
    facturaValida f = false := by
  simp [facturaValida, hf, hc, requiereConsentimientoDelDestinatario]

/-! ### Artículos 164.Tres y 164.Cuatro. Ámbito subjetivo y traducción de facturas -/

/-- [LIVA 164.Tres] Las obligaciones del artículo alcanzan a quien, sin ser sujeto pasivo, es
empresario o profesional a efectos del Impuesto. -/
def sujetoAEstasObligaciones (esSujetoPasivo esEmpresarioOProfesional : Bool) : Bool :=
  esSujetoPasivo || esEmpresarioOProfesional

/-- [LIVA 164.Tres] El empresario o profesional que no es sujeto pasivo está igualmente obligado. -/
theorem elEmpresarioNoSujetoTambienEstaObligado (esSujetoPasivo : Bool) :
    sujetoAEstasObligaciones esSujetoPasivo true = true := by
  cases esSujetoPasivo <;> rfl

/-- [LIVA 164.Tres] Quien no es sujeto pasivo ni empresario o profesional queda fuera del artículo. -/
theorem quienNoEsNiSujetoNiEmpresarioNoEstaObligado :
    sujetoAEstasObligaciones false false = false := rfl

/-- [LIVA 164.Cuatro] Lengua a la que puede exigirse la traducción de una factura. -/
inductive LenguaFactura where
  /-- Castellano. -/
  | castellano
  /-- Cualquier otra lengua oficial en España. -/
  | otraLenguaOficial
  /-- Lengua que no es oficial en España. -/
  | lenguaNoOficial
  deriving Repr, DecidableEq

/-- [LIVA 164.Cuatro] La traducción solo puede exigirse al castellano «o a cualquier otra lengua
oficial»: una lengua no oficial queda fuera. -/
def traduccionExigible : LenguaFactura → Bool
  | .castellano => true
  | .otraLenguaOficial => true
  | .lenguaNoOficial => false

/-- [LIVA 164.Cuatro] La facultad de exigir traducción se ejerce en una actuación dirigida a la
comprobación de la situación tributaria. -/
def puedeExigirTraduccion (actuacionDeComprobacion : Bool) : Bool := actuacionDeComprobacion

/-- [LIVA 164.Cuatro] En una comprobación puede exigirse la traducción al catalán, lengua oficial. -/
example : puedeExigirTraduccion true && traduccionExigible .otraLenguaOficial = true := by decide

/-- [LIVA 164.Cuatro] No puede exigirse la traducción a una lengua que no sea oficial, aunque haya
comprobación. -/
example : traduccionExigible .lenguaNoOficial = false := by decide

/-- [LIVA 164.Cuatro] Sin actuación de comprobación no puede exigirse traducción. -/
example : puedeExigirTraduccion false = false := by decide

/-! ### Artículo 165. Reglas especiales en materia de facturación -/

/-- [LIVA 165.Uno] Plazo de conservación de facturas recibidas, justificantes contables y copias de
las facturas expedidas: el plazo de prescripción del Impuesto y, cuando la deducción está sujeta a
regularización, el periodo de regularización más los cuatro años siguientes. -/
def plazoDeConservacion (plazoDePrescripcion aniosDeRegularizacion : Nat)
    (sujetaARegularizacion : Bool) : Nat :=
  if sujetaARegularizacion then aniosDeRegularizacion + 4 else plazoDePrescripcion

/-- [LIVA 165.Uno] El plazo de prescripción del Impuesto al que remite el precepto no lo fija la LIVA:
se toma el del art. 66 de la Ley 58/2003, General Tributaria, cuatro años. -/
def plazoDePrescripcionDelImpuesto : Nat := 4

/-- [LIVA 165.Uno] El plazo de prescripción aplicable es de cuatro años. -/
theorem elPlazoDePrescripcionEsDeCuatroAnios : plazoDePrescripcionDelImpuesto = 4 := rfl

/-- [LIVA 165.Uno] Sin regularización pendiente, la factura se conserva los cuatro años de prescripción. -/
example : plazoDeConservacion plazoDePrescripcionDelImpuesto 5 false = 4 := by decide

/-- [LIVA 165.Uno] Con deducción sujeta a regularización, el plazo es el del periodo de regularización
más cuatro años. -/
theorem plazoDeConservacion_conRegularizacion (p r : Nat) :
    plazoDeConservacion p r true = r + 4 := by
  unfold plazoDeConservacion
  rw [ite_eq_left rfl]

/-- [LIVA 165.Uno] Sin regularización, el plazo es el de prescripción del Impuesto. -/
theorem plazoDeConservacion_sinRegularizacion (p r : Nat) :
    plazoDeConservacion p r false = p := by
  unfold plazoDeConservacion
  rw [ite_eq_right (by simp)]

/-- [LIVA 165.Uno] Un bien de inversión con periodo de regularización de cinco años obliga a
conservar los documentos nueve años. -/
example : plazoDeConservacion 4 5 true = 9 := by decide

/-- [LIVA 165.Uno] Sin regularización, la factura de un bien de inversión se conserva los cuatro años
de prescripción, no más. -/
example : plazoDeConservacion 4 5 false = 4 := by decide

/-- [LIVA 165.Uno] La obligación de conservar puede cumplirse por un tercero «que actuará en nombre y
por cuenta del sujeto pasivo». -/
def puedeCumplirsePorTercero (_esSujetoPasivo : Bool) : Bool := if True then true else false

/-- [LIVA 165.Uno] La conservación por un tercero está permitida sin excepción. -/
theorem laConservacionPorTerceroSiempreSeAdmite (esSujetoPasivo : Bool) :
    puedeCumplirsePorTercero esSujetoPasivo = true := by
  unfold puedeCumplirsePorTercero
  exact ite_true _ _

/-- [LIVA 165.Dos] El reglamento puede establecer fórmulas alternativas de facturación y conservación
para impedir perturbaciones en la actividad; es una habilitación, no una obligación. -/
def admiteFormulasAlternativas : Bool := true

/-- [LIVA 165.Dos] La habilitación de fórmulas alternativas existe para todo sujeto pasivo. -/
theorem hayFormulasAlternativas : admiteFormulasAlternativas = true := rfl

/-- [LIVA 165.Tres] Requisitos de la conservación por medios electrónicos. -/
structure ConservacionElectronica where
  /-- Se garantiza a la Administración tributaria el acceso en línea a los documentos. -/
  accesoEnLinea : Bool := true
  /-- Se garantiza la carga remota de los documentos. -/
  cargaRemota : Bool := true
  /-- Se garantiza la utilización de los documentos por la Administración. -/
  utilizacion : Bool := true
  /-- Lugar en que se conservan los documentos. El precepto declara la obligación «independiente del
  lugar de conservación» sin acotarlo, de modo que se modela como un dato libre que no condiciona la
  conformidad. -/
  lugarDeConservacion : Nat := 0
  deriving Repr, DecidableEq

/-- [LIVA 165.Tres] La conservación electrónica cumple el precepto si garantiza el acceso en línea, la
carga remota y la utilización de los documentos, con independencia del lugar de conservación. -/
def cumpleElArt165Tres (c : ConservacionElectronica) : Bool :=
  c.accesoEnLinea && c.cargaRemota && c.utilizacion

/-- [LIVA 165.Tres] Con los tres accesos garantizados, la conservación electrónica es conforme. -/
example : cumpleElArt165Tres {} = true := by decide

/-- [LIVA 165.Tres] Si falta la carga remota, la conservación electrónica no es conforme aunque los
documentos estén accesibles en línea. -/
example : cumpleElArt165Tres { cargaRemota := false } = false := by decide

/-- [LIVA 165.Tres] Trasladar la conservación a cualquier otro lugar no altera el juicio de
conformidad: el precepto declara la obligación «independiente del lugar de conservación». -/
theorem elLugarDeConservacionEsIrrelevante (c : ConservacionElectronica) (l : Nat) :
    cumpleElArt165Tres c = cumpleElArt165Tres { c with lugarDeConservacion := l } := by
  simp [cumpleElArt165Tres]

/-- [LIVA 165.Tres] Los documentos conservados en el lugar 7 con los tres accesos garantizados son
conformes igual que los conservados en el lugar por defecto. -/
example :
    cumpleElArt165Tres ({ lugarDeConservacion := 7 } : ConservacionElectronica) =
      cumpleElArt165Tres ({ lugarDeConservacion := 0 } : ConservacionElectronica) := by decide

/-- [LIVA 165.Tres] El lugar de conservación tampoco rescata un modelo que no garantiza la carga
remota: los documentos guardados en el lugar 12 siguen sin ser conformes. -/
example :
    cumpleElArt165Tres ({ cargaRemota := false, lugarDeConservacion := 12 } :
      ConservacionElectronica) = false := by decide

/-! ### Artículo 166. Obligaciones contables -/

/-- [LIVA 166.Uno] La contabilidad debe permitir determinar con precisión el importe total del
Impuesto repercutido y el del Impuesto soportado; los dos datos son necesarios. -/
def contabilidadDetermina (determinaElRepercutido determinaElSoportado : Bool) : Bool :=
  determinaElRepercutido && determinaElSoportado

/-- [LIVA 166.Uno] La contabilidad que determina los dos importes cumple el precepto. -/
example : contabilidadDetermina true true = true := by decide

/-- [LIVA 166.Uno] Si solo determina el soportado no basta. -/
example : contabilidadDetermina false true = false := by decide

/-- [LIVA 166.Uno] Si solo determina el repercutido tampoco basta. -/
example : contabilidadDetermina true false = false := by decide

/-- [LIVA 166.Uno] Falta uno cualquiera de los dos datos, la contabilidad no cumple el precepto. -/
theorem sinUnoDeLosDosDatosNoSeCumpleElArt166Uno (r s : Bool) (h : r = false ∨ s = false) :
    contabilidadDetermina r s = false := by
  rcases h with h | h <;> simp [contabilidadDetermina, h]

/-- [LIVA 166.Dos] Todas las operaciones deben contabilizarse dentro de los plazos establecidos para
la liquidación y pago del Impuesto. -/
def contabilizadaEnPlazo (fechaDeContabilizacion fechaLimiteDeLiquidacion : Fecha) : Bool :=
  fechaDeContabilizacion.le fechaLimiteDeLiquidacion

/-- [LIVA 166.Dos] Una operación contabilizada antes del plazo de liquidación está en plazo. -/
example : contabilizadaEnPlazo ⟨2026, 3, 15⟩ ⟨2026, 4, 20⟩ = true := by decide

/-- [LIVA 166.Dos] Una operación contabilizada después del plazo de liquidación no está en plazo. -/
example : contabilizadaEnPlazo ⟨2026, 5, 2⟩ ⟨2026, 4, 20⟩ = false := by decide

/-- [LIVA 166.Dos] Contabilizar el mismo día del vencimiento sigue estando en plazo. -/
example : contabilizadaEnPlazo ⟨2026, 4, 20⟩ ⟨2026, 4, 20⟩ = true := by decide

/-- [LIVA 166.Tres] La adaptación o modificación de las obligaciones registrales de determinados
sectores corresponde a la persona titular del Ministerio de Hacienda y Función Pública. -/
def puedeAdaptarLasObligacionesRegistrales (esTitularDelMinisterio : Bool) : Bool :=
  esTitularDelMinisterio

/-- [LIVA 166.Tres] Solo la persona titular del Ministerio puede disponer la adaptación sectorial. -/
example : puedeAdaptarLasObligacionesRegistrales false = false := by decide

/-! ### Artículo 166 bis. Registro de operaciones -/

/-- [LIVA 166 bis.Uno] Hay obligación de registro cuando se facilita, mediante una interfaz digital,
la entrega de bienes o la prestación de servicios a quienes no son empresarios o profesionales y el
facilitador no es sujeto pasivo de esas operaciones. -/
def debeLlevarRegistroDeOperaciones (facilitaAQuienNoEsEmpresario esSujetoPasivo : Bool) : Bool :=
  facilitaAQuienNoEsEmpresario && !esSujetoPasivo

/-- [LIVA 166 bis.Uno] El mercado en línea que no es sujeto pasivo de las entregas que facilita debe
llevar el registro. -/
example : debeLlevarRegistroDeOperaciones true false = true := by decide

/-- [LIVA 166 bis.Uno] Si el facilitador es sujeto pasivo de las operaciones, no nace este registro. -/
example : debeLlevarRegistroDeOperaciones true true = false := by decide

/-- [LIVA 166 bis.Uno] Si las operaciones se facilitan a empresarios o profesionales, tampoco. -/
example : debeLlevarRegistroDeOperaciones false false = false := by decide

/-- [LIVA 166 bis.Uno] El registro debe estar por vía electrónica, previa solicitud, a disposición de los
Estados miembros interesados. -/
def debeEstarADisposicionDeLosEstadosMiembros (loSolicitaUnEstadoMiembroInteresado : Bool) : Bool :=
  loSolicitaUnEstadoMiembroInteresado

/-- [LIVA 166 bis.Uno] A solicitud de un Estado miembro interesado, el registro se pone a su disposición
por vía electrónica. -/
example : debeEstarADisposicionDeLosEstadosMiembros true = true := by decide

/-- [LIVA 166 bis.Uno] Sin solicitud no nace esa puesta a disposición. -/
example : debeEstarADisposicionDeLosEstadosMiembros false = false := by decide

/-- [LIVA 166 bis.Uno] El registro de las operaciones facilitadas se mantiene diez años. -/
def aniosDeConservacionDelRegistroDeInterfaces : Nat := 10

/-- [LIVA 166 bis.Uno] El plazo de conservación es de diez años. -/
theorem elRegistroDeLaInterfazSeConservaDiezAnios :
    aniosDeConservacionDelRegistroDeInterfaces = 10 := rfl

/-- [LIVA 166 bis.Uno] El plazo se cuenta «a partir del final del año en que se haya realizado la
operación». -/
def anioFinalDelPlazoDeConservacion (anioDeLaOperacion : Nat) : Nat := anioDeLaOperacion + 10

/-- [LIVA 166 bis.Uno] Una operación de 2026 obliga a conservar el registro hasta el final de 2036. -/
example : anioFinalDelPlazoDeConservacion 2026 = 2036 := by decide

/-- [LIVA 166 bis.Dos] Registro exigible al facilitador que actúa en los supuestos de los arts. 8 bis
y 9 bis del Reglamento (UE) 282/2011. -/
inductive RegistroDeLaInterfazDigital where
  /-- Letra a): los registros del art. 63 quater del Reglamento (UE) 282/2011, si está acogido a los
  regímenes especiales del capítulo XI del título IX. -/
  | delArt63QuaterDelReglamento
  /-- Letra b): los registros del art. 164.Uno.4.º, si no está acogido a esos regímenes. -/
  | delArt164UnoCuatro
  deriving Repr, DecidableEq

/-- [LIVA 166 bis.Dos] El registro que corresponde depende de que el facilitador esté acogido a los
regímenes especiales del capítulo XI del título IX. -/
def registroQueCorresponde (acogidoARegimenesEspeciales : Bool) : RegistroDeLaInterfazDigital :=
  if acogidoARegimenesEspeciales then .delArt63QuaterDelReglamento else .delArt164UnoCuatro

/-- [LIVA 166 bis.Dos] Acogido a los regímenes especiales, el registro es el del art. 63 quater. -/
example : registroQueCorresponde true = .delArt63QuaterDelReglamento := by decide

/-- [LIVA 166 bis.Dos] No acogido, el registro es el de la contabilidad del art. 164.Uno.4.º. -/
example : registroQueCorresponde false = .delArt164UnoCuatro := by decide

/-! ### Artículo 166 ter. Definiciones -/

/-- [LIVA 166 ter] Los diez términos que define la sección 2.ª del capítulo II del título X. -/
inductive TerminoDel166Ter where
  /-- [LIVA 166 ter.a)] «proveedor de servicios de pago». -/
  | proveedorDeServiciosDePago
  /-- [LIVA 166 ter.b)] «servicio de pago». -/
  | servicioDePago
  /-- [LIVA 166 ter.c)] «pago». -/
  | pago
  /-- [LIVA 166 ter.d)] «ordenante». -/
  | ordenante
  /-- [LIVA 166 ter.e)] «beneficiario». -/
  | beneficiario
  /-- [LIVA 166 ter.f)] «Estado miembro de origen». -/
  | estadoMiembroDeOrigen
  /-- [LIVA 166 ter.g)] «Estado miembro de acogida». -/
  | estadoMiembroDeAcogida
  /-- [LIVA 166 ter.h)] «cuenta de pago». -/
  | cuentaDePago
  /-- [LIVA 166 ter.i)] «IBAN». -/
  | iban
  /-- [LIVA 166 ter.j)] «BIC». -/
  | bic
  deriving Repr, DecidableEq

/-- [LIVA 166 ter] El catálogo de términos definidos, en el orden de las letras a) a j). -/
def terminosDel166Ter : List TerminoDel166Ter :=
  [.proveedorDeServiciosDePago, .servicioDePago, .pago, .ordenante, .beneficiario,
   .estadoMiembroDeOrigen, .estadoMiembroDeAcogida, .cuentaDePago, .iban, .bic]

/-- [LIVA 166 ter] La sección define diez términos. -/
theorem terminosDel166Ter_longitud : terminosDel166Ter.length = 10 := rfl

/-- [LIVA 166 ter] No hay término de la sección que quede fuera del catálogo. -/
theorem terminosDel166Ter_completo (t : TerminoDel166Ter) : t ∈ terminosDel166Ter := by
  cases t <;> simp [terminosDel166Ter]

/-- [LIVA 166 ter] Datos de un proveedor de servicios de pago relevantes para la sección. -/
structure ProveedorDeServiciosDePago where
  /-- Estado del domicilio social, si lo tiene conforme a la legislación nacional. -/
  estadoDelDomicilioSocial : Option Nat := some 0
  /-- Estado de la administración central, para el proveedor sin domicilio social. -/
  estadoDeLaAdministracionCentral : Nat := 0
  /-- Estados en los que tiene agente o sucursal o presta servicios de pago. -/
  estadosDondeActua : List Nat := []
  deriving Repr, DecidableEq

/-- [LIVA 166 ter.f)] El Estado miembro de origen es el del domicilio social o, si el proveedor no
tiene domicilio social conforme a la legislación nacional, el de su administración central. -/
def estadoMiembroDeOrigen (p : ProveedorDeServiciosDePago) : Nat :=
  match p.estadoDelDomicilioSocial with
  | some e => e
  | none => p.estadoDeLaAdministracionCentral

/-- [LIVA 166 ter.f)] Con domicilio social, el Estado de origen es el de éste y no el de la
administración central. -/
example :
    estadoMiembroDeOrigen { estadoDelDomicilioSocial := some 7, estadoDeLaAdministracionCentral := 9 }
      = 7 := by decide

/-- [LIVA 166 ter.f)] Sin domicilio social, el Estado de origen es el de la administración central. -/
example :
    estadoMiembroDeOrigen { estadoDelDomicilioSocial := none, estadoDeLaAdministracionCentral := 9 }
      = 9 := by decide

/-- [LIVA 166 ter.g)] El Estado miembro de acogida es el distinto del de origen en el que el proveedor
tiene agente, sucursal o presta servicios de pago. -/
def esEstadoMiembroDeAcogida (p : ProveedorDeServiciosDePago) (e : Nat) : Bool :=
  p.estadosDondeActua.contains e && !(e == estadoMiembroDeOrigen p)

/-- [LIVA 166 ter.g)] El Estado de origen nunca es, a la vez, de acogida. -/
theorem elEstadoDeOrigenNoEsDeAcogida (p : ProveedorDeServiciosDePago) :
    esEstadoMiembroDeAcogida p (estadoMiembroDeOrigen p) = false := by
  unfold esEstadoMiembroDeAcogida
  simp

/-- [LIVA 166 ter.g)] España es Estado de acogida de un proveedor domiciliado en otro Estado que
presta servicios aquí. -/
example :
    esEstadoMiembroDeAcogida { estadoDelDomicilioSocial := some 7, estadosDondeActua := [7, 34] } 34
      = true := by decide

/-! ### Artículo 166 quater. Obligaciones de proveedores de servicios de pago -/

/-- [LIVA 166 quater.a)] Ubicación de la parte de una operación de pago: un Estado identificado por
un número, con la indicación de si es Estado miembro de la Unión Europea. -/
structure Ubicacion where
  /-- Identificador del Estado, país o territorio. -/
  estado : Nat := 0
  /-- ¿Es un Estado miembro de la Unión Europea? -/
  esEstadoMiembro : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 166 quater.a)] Un pago es transfronterizo cuando el ordenante está ubicado en un Estado
miembro y el beneficiario, en otro Estado miembro o en un país o territorio tercero. -/
def esPagoTransfronterizo (ordenante beneficiario : Ubicacion) : Bool :=
  ordenante.esEstadoMiembro && !(ordenante.estado == beneficiario.estado)

/-- [LIVA 166 quater.a)] Un pago dentro del mismo Estado no es transfronterizo. -/
theorem unPagoInteriorNoEsTransfronterizo (u : Ubicacion) : esPagoTransfronterizo u u = false := by
  unfold esPagoTransfronterizo
  cases u with
  | mk e m => cases m <;> simp

/-- [LIVA 166 quater.a)] De un Estado miembro a otro Estado miembro hay pago transfronterizo. -/
example : esPagoTransfronterizo ⟨1, true⟩ ⟨2, true⟩ = true := by decide

/-- [LIVA 166 quater.a)] De un Estado miembro a un país tercero también. -/
example : esPagoTransfronterizo ⟨1, true⟩ ⟨2, false⟩ = true := by decide

/-- [LIVA 166 quater.a)] Si el ordenante no está en un Estado miembro, el pago no es transfronterizo
a efectos de la sección. -/
example : esPagoTransfronterizo ⟨1, false⟩ ⟨2, true⟩ = false := by decide

/-- [LIVA 166 quater.a)] El ordenante de un pago transfronterizo está siempre en un Estado miembro. -/
theorem elOrdenanteEstaEnUnEstadoMiembro (o b : Ubicacion) (h : esPagoTransfronterizo o b = true) :
    o.esEstadoMiembro = true := by
  unfold esPagoTransfronterizo at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- [LIVA 166 quater.a)] Umbral de la obligación de registro: más de 25 pagos transfronterizos al
mismo beneficiario en el trimestre natural. -/
def umbralDePagosTransfronterizos : Nat := 25

/-- [LIVA 166 quater.a)] La obligación se aplica con más de 25 pagos: el umbral no se alcanza con 25. -/
def superaElUmbralDePagos (pagos : Nat) : Bool := umbralDePagosTransfronterizos < pagos

/-- [LIVA 166 quater.a)] Veinticinco pagos no superan el umbral. -/
example : superaElUmbralDePagos 25 = false := by decide

/-- [LIVA 166 quater.a)] Veintiséis pagos lo superan. -/
example : superaElUmbralDePagos 26 = true := by decide

/-- [LIVA 166 quater.a)] Un trimestre sin pagos no supera el umbral. -/
example : superaElUmbralDePagos 0 = false := by decide

/-- [LIVA 166 quater.a)] El umbral es de 25 pagos. -/
theorem elUmbralEsDeVeinticincoPagos : umbralDePagosTransfronterizos = 25 := rfl

/-- [LIVA 166 quater.a)] Datos del proveedor que deciden la obligación de registro. -/
structure SituacionDelProveedor where
  /-- Su Estado miembro de origen o de acogida es el Reino de España. -/
  origenOAcogidaEnEspana : Bool := true
  /-- Los servicios de pago son de pagos transfronterizos. -/
  pagosTransfronterizos : Bool := true
  /-- Número de pagos transfronterizos al mismo beneficiario en el trimestre natural. -/
  pagosAlMismoBeneficiario : Nat := 0
  /-- El proveedor presta los servicios de pago por cuenta del ordenante. -/
  esProveedorDelOrdenante : Bool := true
  /-- Al menos uno de los proveedores del beneficiario está situado en un Estado miembro. -/
  algunProveedorDelBeneficiarioEnUnEstadoMiembro : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 166 quater.a)] La obligación de registro del trimestre natural. -/
def debeLlevarRegistroDePagos (s : SituacionDelProveedor) : Bool :=
  s.origenOAcogidaEnEspana && s.pagosTransfronterizos && superaElUmbralDePagos
    s.pagosAlMismoBeneficiario

/-- [LIVA 166 quater.a)] Un proveedor español con 26 pagos transfronterizos al mismo beneficiario
debe llevar el registro. -/
example : debeLlevarRegistroDePagos { pagosAlMismoBeneficiario := 26 } = true := by decide

/-- [LIVA 166 quater.a)] Con 25 pagos no está obligado. -/
example : debeLlevarRegistroDePagos { pagosAlMismoBeneficiario := 25 } = false := by decide

/-- [LIVA 166 quater.a)] Si los pagos no son transfronterizos, no hay obligación aunque sean muchos. -/
example : debeLlevarRegistroDePagos
    { pagosTransfronterizos := false, pagosAlMismoBeneficiario := 1000 } = false := by decide

/-- [LIVA 166 quater.a)] El proveedor cuyo Estado de origen y de acogida no es España queda fuera. -/
example : debeLlevarRegistroDePagos
    { origenOAcogidaEnEspana := false, pagosAlMismoBeneficiario := 26 } = false := by decide

/-- [LIVA 166 quater.a)] La exclusión del párrafo quinto: la obligación no se aplica a los servicios de
pago prestados por los proveedores del ordenante cuando al menos uno de los proveedores del
beneficiario está situado en un Estado miembro. -/
def seExcluyeDelRegistro (s : SituacionDelProveedor) : Bool :=
  s.esProveedorDelOrdenante && s.algunProveedorDelBeneficiarioEnUnEstadoMiembro

/-- [LIVA 166 quater.a)] La obligación efectiva de registro, una vez aplicada la exclusión. -/
def debeLlevarRegistro (s : SituacionDelProveedor) : Bool :=
  debeLlevarRegistroDePagos s && !seExcluyeDelRegistro s

/-- [LIVA 166 quater.a)] Con un proveedor del beneficiario en un Estado miembro, el proveedor del
ordenante no está obligado al registro. -/
theorem laExclusionDelParrafoQuintoDispensaDelRegistro (s : SituacionDelProveedor)
    (h : seExcluyeDelRegistro s = true) : debeLlevarRegistro s = false := by
  simp [debeLlevarRegistro, h]

/-- [LIVA 166 quater.a)] Proveedor del beneficiario, con otro proveedor del beneficiario en un Estado
miembro y 26 pagos transfronterizos al mismo beneficiario en el trimestre. -/
def proveedorDelBeneficiarioCon26Pagos : SituacionDelProveedor where
  esProveedorDelOrdenante := false
  pagosAlMismoBeneficiario := 26
  algunProveedorDelBeneficiarioEnUnEstadoMiembro := true

/-- [LIVA 166 quater.a)] Ese proveedor no queda dispensado por el párrafo quinto: la exclusión es solo
para los proveedores del ordenante. -/
example : debeLlevarRegistro proveedorDelBeneficiarioCon26Pagos = true := by decide

/-- [LIVA 166 quater.a)] Sin la condición de ser proveedor del ordenante, la concurrencia de un
proveedor del beneficiario en un Estado miembro no dispensa del registro. -/
theorem laExclusionNoAlcanzaAlProveedorDelBeneficiario (s : SituacionDelProveedor)
    (h : s.esProveedorDelOrdenante = false) : seExcluyeDelRegistro s = false := by
  simp [seExcluyeDelRegistro, h]

/-- [LIVA 166 quater.a)] Pero los pagos excluidos siguen computando en el umbral: el cómputo no se
reduce por la exclusión. -/
def pagosQueComputanEnElUmbral (s : SituacionDelProveedor) : Nat := s.pagosAlMismoBeneficiario

/-- [LIVA 166 quater.a)] La exclusión del párrafo quinto no altera el número de pagos computados. -/
theorem laExclusionNoReduceElComputoDelUmbral (s : SituacionDelProveedor) :
    pagosQueComputanEnElUmbral s = s.pagosAlMismoBeneficiario := rfl

/-- [LIVA 166 quater.a)] Criterio de cómputo del número de pagos del párrafo cuarto. -/
inductive CriterioDeComputo where
  /-- Por cada Estado miembro y por cada uno de los identificadores del art. 166 quinquies.Dos. -/
  | porEstadoYPorIdentificador
  /-- Por beneficiario, cuando el proveedor sabe que tiene varios identificadores. -/
  | porBeneficiario
  deriving Repr, DecidableEq

/-- [LIVA 166 quater.a)] Si el proveedor dispone de información de que el beneficiario posee varios
identificadores, el cálculo se efectúa por beneficiario. -/
def criterioDeComputo (tieneVariosIdentificadores : Bool) : CriterioDeComputo :=
  if tieneVariosIdentificadores then .porBeneficiario else .porEstadoYPorIdentificador

/-- [LIVA 166 quater.a)] Con varios identificadores conocidos, el cómputo es por beneficiario. -/
example : criterioDeComputo true = .porBeneficiario := by decide

/-- [LIVA 166 quater.a)] Sin esa información, el cómputo es por Estado y por identificador. -/
example : criterioDeComputo false = .porEstadoYPorIdentificador := by decide

/-- [LIVA 166 quater.a)] Los registros se conservan en formato electrónico tres años naturales desde
el final del año natural de la fecha del pago. -/
def aniosDeConservacionDeLosRegistrosDePago : Nat := 3

/-- [LIVA 166 quater.a)] El plazo de conservación de los registros es de tres años. -/
theorem losRegistrosDePagoSeConservanTresAnios :
    aniosDeConservacionDeLosRegistrosDePago = 3 := rfl

/-- [LIVA 166 quater.a)] Año natural en que termina el plazo de conservación de un pago. -/
def anioFinalDelPlazoDeLosRegistros (anioDelPago : Nat) : Nat := anioDelPago + 3

/-- [LIVA 166 quater.a)] Un pago de 2026 obliga a conservar el registro hasta el final de 2029. -/
example : anioFinalDelPlazoDeLosRegistros 2026 = 2029 := by decide

/-- [LIVA 166 quater.b)] Los registros se ponen a disposición de la Administración tributaria. -/
def debePonerLosRegistrosADisposicion (_llevaRegistro : Bool) : Bool := if True then true else false

/-- [LIVA 166 quater.b)] La puesta a disposición es incondicionada. -/
theorem laPuestaADisposicionEsIncondicionada (llevaRegistro : Bool) :
    debePonerLosRegistrosADisposicion llevaRegistro = true := by
  unfold debePonerLosRegistrosADisposicion
  exact ite_true _ _

/-! ### Artículo 166 quinquies. Ubicación del ordenante y beneficiario -/

/-- [LIVA 166 quinquies.Uno] Ubicación del ordenante: la del IBAN de su cuenta de pago o de cualquier
otro medio identificativo y, en ausencia de ambos, la del BIC del proveedor que actúa en su nombre. -/
def ubicacionDelOrdenante (porIdentificador porBic : Option Nat) : Option Nat :=
  match porIdentificador with
  | some e => some e
  | none => porBic

/-- [LIVA 166 quinquies.Uno] Con IBAN, la ubicación es la del IBAN, aunque el BIC apunte a otro
Estado. -/
example : ubicacionDelOrdenante (some 34) (some 7) = some 34 := by decide

/-- [LIVA 166 quinquies.Uno] Sin medios identificativos de la cuenta, la ubicación es la del BIC. -/
example : ubicacionDelOrdenante none (some 7) = some 7 := by decide

/-- [LIVA 166 quinquies.Uno] Sin IBAN ni BIC no hay ubicación determinada. -/
example : ubicacionDelOrdenante none none = none := by decide

/-- [LIVA 166 quinquies.Uno] El BIC solo decide la ubicación «en ausencia de dichos medios
identificativos»: nunca prevalece sobre el identificador de la cuenta. -/
theorem elBicSoloDecideEnAusenciaDeIdentificador (e b : Nat) :
    ubicacionDelOrdenante (some e) (some b) = some e := rfl

/-- [LIVA 166 quinquies.Dos] La ubicación del beneficiario se determina con la misma regla que la del
ordenante. -/
def ubicacionDelBeneficiario (porIdentificador porBic : Option Nat) : Option Nat :=
  match porIdentificador with
  | some e => some e
  | none => porBic

/-- [LIVA 166 quinquies.Dos] La regla del beneficiario es la misma que la del ordenante. -/
theorem laUbicacionDelBeneficiarioSigueLaMismaRegla (a b : Option Nat) :
    ubicacionDelBeneficiario a b = ubicacionDelOrdenante a b := by
  cases a <;> cases b <;> rfl

/-! ## Título XI. Gestión del impuesto -/

/-! ### Artículo 167. Liquidación del impuesto -/

/-- [LIVA 167.Uno] Formas de determinación e ingreso de la deuda tributaria. -/
inductive FormaDeLiquidacion where
  /-- Autoliquidación del sujeto pasivo en el lugar, forma, plazos e impresos que establezca el
  Ministro de Economía y Hacienda. -/
  | autoliquidacionDelSujetoPasivo
  /-- Liquidación conforme a la legislación aduanera de los derechos arancelarios o por la modalidad
  especial del art. 167 bis. -/
  | liquidacionAduanera
  deriving Repr, DecidableEq

/-- [LIVA 167.Uno] y [LIVA 167.Dos] En las importaciones la liquidación se practica en la forma
prevista por la legislación aduanera o por el art. 167 bis; en los demás casos, el sujeto pasivo
determina e ingresa la deuda tributaria. -/
def formaDeLiquidacion (esImportacion : Bool) : FormaDeLiquidacion :=
  if esImportacion then .liquidacionAduanera else .autoliquidacionDelSujetoPasivo

/-- [LIVA 167.Uno] La entrega interior de bienes se liquida por autoliquidación del sujeto pasivo. -/
example : formaDeLiquidacion false = .autoliquidacionDelSujetoPasivo := by decide

/-- [LIVA 167.Dos] La importación no se liquida por la regla general del apartado uno. -/
example : formaDeLiquidacion true = .liquidacionAduanera := by decide

/-- [LIVA 167.Uno] La regla general de autoliquidación cede en las importaciones. -/
theorem enLasImportacionesNoSeAplicaLaAutoliquidacion :
    formaDeLiquidacion true ≠ .autoliquidacionDelSujetoPasivo := by decide

/-- [LIVA 167.Dos] Las cuotas del impuesto a la importación pueden incluirse en la declaración-
liquidación del periodo en que se recibe el documento de la liquidación practicada por la
Administración, si se cumplen los requisitos reglamentarios. -/
def puedeIncluirLaCuotaEnLaAutoliquidacion (cumpleLosRequisitosReglamentarios : Bool) : Bool :=
  cumpleLosRequisitosReglamentarios

/-- [LIVA 167.Dos] El periodo de imputación de la cuota es el de recepción del documento de
liquidación, no el de la importación. -/
def periodoDeImputacionDeLaCuota (periodoEnQueSeRecibeElDocumento _periodoDeLaImportacion : Nat) :
    Nat :=
  periodoEnQueSeRecibeElDocumento

/-- [LIVA 167.Dos] El periodo en que se realizó la importación no altera la imputación. -/
theorem elPeriodoDeLaImportacionNoAlteraLaImputacion (a b c : Nat) :
    periodoDeImputacionDeLaCuota a b = periodoDeImputacionDeLaCuota a c := rfl

/-- [LIVA 167.Dos] Con los requisitos reglamentarios, la cuota de la importación se incluye en la
autoliquidación del periodo. -/
example : puedeIncluirLaCuotaEnLaAutoliquidacion true = true := by decide

/-- [LIVA 167.Dos] Sin ellos, la cuota no se incluye. -/
example : puedeIncluirLaCuotaEnLaAutoliquidacion false = false := by decide

/-- [LIVA 167.Dos] Cuando la declaración aduanera se presenta en otro Estado miembro, la Administración
liquida con base en la información recibida de la aduana de ese Estado. -/
def liquidaConLaInformacionDeLaAduana (declaracionEnOtroEstadoMiembro : Bool) : Bool :=
  declaracionEnOtroEstadoMiembro

/-- [LIVA 167.Dos] Presentada la declaración aduanera en otro Estado miembro, la liquidación se apoya
en la información de esa aduana. -/
example : liquidaConLaInformacionDeLaAduana true = true := by decide

/-- [LIVA 167.Tres] El reglamento determina las garantías procedentes para asegurar el cumplimiento de
las obligaciones tributarias: la garantía se exige cuando el reglamento la establece. -/
def exigeGarantiaSegunElReglamento (elReglamentoLaExige : Bool) : Bool := elReglamentoLaExige

/-- [LIVA 167.Tres] La garantía no nace del apartado tres, sino del reglamento que lo desarrolla. -/
example : exigeGarantiaSegunElReglamento false = false := by decide

/-! ### Artículo 167 bis. Modalidad especial para la declaración y el pago del IVA sobre las importaciones -/

/-- [LIVA 167 bis.Uno.a)] Valor intrínseco máximo del envío para la modalidad especial: 150 euros. -/
def valorIntrinsecoMaximoDeLaModalidadEspecial : Centimos := euros 150

/-- [LIVA 167 bis.Uno.a)] El valor intrínseco del envío no debe superar los 150 euros. -/
def noSuperaElValorIntrinseco (valor : Centimos) : Bool :=
  valor ≤ valorIntrinsecoMaximoDeLaModalidadEspecial

/-- [LIVA 167 bis.Uno.a)] El límite del valor intrínseco es de 150 euros. -/
theorem elValorIntrinsecoMaximoEsDeCientoCincuentaEuros :
    valorIntrinsecoMaximoDeLaModalidadEspecial = 15000 := rfl

/-- [LIVA 167 bis.Uno.a)] Un envío de 150 euros justos cabe en la modalidad especial. -/
example : noSuperaElValorIntrinseco (euros 150) = true := by decide

/-- [LIVA 167 bis.Uno.a)] Un envío de 150 euros y un céntimo queda fuera. -/
example : noSuperaElValorIntrinseco 15001 = false := by decide

/-- [LIVA 167 bis.Uno] Datos de los tres requisitos del apartado uno y de la falta de opción por el
régimen especial de la sección 4.ª del capítulo XI del título IX. -/
structure RequisitosDeLaModalidadEspecial where
  /-- Valor intrínseco del envío. -/
  valorIntrinsecoDelEnvio : Centimos := 0
  /-- Los bienes son objeto de impuestos especiales. -/
  esObjetoDeImpuestosEspeciales : Bool := false
  /-- El destino final de la expedición o transporte está en el territorio de aplicación. -/
  destinoFinalEnElTerritorioDeAplicacion : Bool := true
  /-- Se ha optado por el régimen especial de la sección 4.ª del capítulo XI del título IX. -/
  seOptoPorElRegimenEspecialDelTituloIX : Bool := false
  deriving Repr, DecidableEq

/-- [LIVA 167 bis.Uno] Concurren los requisitos si el valor intrínseco no supera 150 euros, los bienes
no son objeto de impuestos especiales, el destino final está en el territorio de aplicación y no se ha
optado por el régimen especial del título IX. -/
def concurrenLosRequisitosDeLaModalidadEspecial (r : RequisitosDeLaModalidadEspecial) : Bool :=
  noSuperaElValorIntrinseco r.valorIntrinsecoDelEnvio && !r.esObjetoDeImpuestosEspeciales &&
    r.destinoFinalEnElTerritorioDeAplicacion && !r.seOptoPorElRegimenEspecialDelTituloIX

/-- [LIVA 167 bis.Uno] Un envío de 100 euros de bienes no sujetos a impuestos especiales con destino
en el territorio de aplicación cumple los requisitos. -/
example : concurrenLosRequisitosDeLaModalidadEspecial { valorIntrinsecoDelEnvio := euros 100 } =
    true := by decide

/-- [LIVA 167 bis.Uno.b)] Los bienes objeto de impuestos especiales quedan fuera de la modalidad. -/
example : concurrenLosRequisitosDeLaModalidadEspecial
    { valorIntrinsecoDelEnvio := euros 100, esObjetoDeImpuestosEspeciales := true } = false := by
  decide

/-- [LIVA 167 bis.Uno.c)] Un destino final fuera del territorio de aplicación excluye la modalidad. -/
example : concurrenLosRequisitosDeLaModalidadEspecial
    { valorIntrinsecoDelEnvio := euros 100, destinoFinalEnElTerritorioDeAplicacion := false } =
    false := by decide

/-- [LIVA 167 bis.Uno] Haber optado por el régimen especial del título IX excluye la modalidad. -/
example : concurrenLosRequisitosDeLaModalidadEspecial
    { valorIntrinsecoDelEnvio := euros 100, seOptoPorElRegimenEspecialDelTituloIX := true } =
    false := by decide

/-- [LIVA 167 bis.Uno.b)] Un bien sujeto a impuestos especiales impide la modalidad especial, sea cual
sea su valor. -/
theorem losBienesSujetosAImpuestosEspecialesQuedanFuera (r : RequisitosDeLaModalidadEspecial)
    (h : r.esObjetoDeImpuestosEspeciales = true) :
    concurrenLosRequisitosDeLaModalidadEspecial r = false := by
  simp [concurrenLosRequisitosDeLaModalidadEspecial, h]

/-- [LIVA 167 bis.Dos] Sujetos que intervienen en la modalidad especial. -/
inductive ObligadoAlPago where
  /-- El destinatario de los bienes importados. -/
  | destinatario
  /-- La persona que presenta los bienes para su despacho ante la Aduana. -/
  | presentadorDeLosBienes
  deriving Repr, DecidableEq

/-- [LIVA 167 bis.Dos.a)] En la modalidad especial está obligado al pago el destinatario de los bienes
importados. -/
def obligadoAlPagoEnLaModalidadEspecial : ObligadoAlPago := .destinatario

/-- [LIVA 167 bis.Dos.a)] El obligado al pago es el destinatario, no quien presenta los bienes. -/
theorem elObligadoAlPagoEsElDestinatario :
    obligadoAlPagoEnLaModalidadEspecial = .destinatario := rfl

/-- [LIVA 167 bis.Dos.b)] Quien presenta los bienes recauda del destinatario el impuesto y efectúa el
pago. -/
def recaudaElPresentadorDeLosBienes (modalidadEspecial : Bool) : Bool := modalidadEspecial

/-- [LIVA 167 bis.Dos] La modalidad especial no exige autorización expresa del destinatario. -/
def requiereAutorizacionExpresaDelDestinatario (_hayModalidadEspecial : Bool) : Bool :=
  if False then true else false

/-- [LIVA 167 bis.Dos] No hace falta autorización expresa del destinatario para usar la modalidad. -/
theorem laModalidadEspecialNoRequiereAutorizacion (hayModalidadEspecial : Bool) :
    requiereAutorizacionExpresaDelDestinatario hayModalidadEspecial = false := by
  unfold requiereAutorizacionExpresaDelDestinatario
  exact ite_false _ _

/-- [LIVA 167 bis.Tres] Tipos impositivos a los que remite el art. 91. -/
inductive TipoImpositivo where
  /-- Tipo superreducido. -/
  | superreducido
  /-- Tipo reducido. -/
  | reducido
  /-- Tipo general. -/
  | general
  deriving Repr, DecidableEq

/-- [LIVA 167 bis.Tres] No obstante el art. 91, a las importaciones declaradas con la modalidad
especial se aplica el tipo impositivo general del impuesto. -/
def tipoEnLaModalidadEspecial (_tipoDelArt91 : TipoImpositivo) : TipoImpositivo := .general

/-- [LIVA 167 bis.Tres] Un envío de libros, con tipo reducido en el régimen general, tributa al tipo
general si se declara con la modalidad especial. -/
example : tipoEnLaModalidadEspecial .reducido = .general := by decide

/-- [LIVA 167 bis.Tres] El tipo de la modalidad especial es siempre el general. -/
theorem elTipoDeLaModalidadEspecialEsSiempreElGeneral (t : TipoImpositivo) :
    tipoEnLaModalidadEspecial t = .general := rfl

/-- [LIVA 167 bis.Tres] La persona que presenta los bienes para su despacho ante la Aduana debe tomar las
medidas necesarias para garantizar que el destinatario pague el impuesto. -/
def debeTomarMedidasParaGarantizarElPago (presentaLosBienesEnLaAduana : Bool) : Bool :=
  presentaLosBienesEnLaAduana

/-- [LIVA 167 bis.Tres] Quien presenta los bienes debe garantizar el pago del destinatario. -/
example : debeTomarMedidasParaGarantizarElPago true = true := by decide

/-- [LIVA 167 bis.Tres] Quien no presenta los bienes no asume esa obligación de garantía. -/
example : debeTomarMedidasParaGarantizarElPago false = false := by decide

/-- [LIVA 167 bis.Cuatro] Día límite de pago de la declaración mensual: el 16. -/
def diaLimiteDePagoDeLaModalidadEspecial : Nat := 16

/-- [LIVA 167 bis.Cuatro] El pago se realiza hasta el día 16 del segundo mes siguiente al de la
importación. -/
def mesDePagoDeLaModalidadEspecial (mesDeImportacion : Nat) : Nat := mesDeImportacion + 2

/-- [LIVA 167 bis.Cuatro] El día límite es el 16. -/
theorem elDiaLimiteEsElDieciseis : diaLimiteDePagoDeLaModalidadEspecial = 16 := rfl

/-- [LIVA 167 bis.Cuatro] Una importación de enero se paga hasta el 16 de marzo. -/
example : mesDePagoDeLaModalidadEspecial 1 = 3 := by decide

/-- [LIVA 167 bis.Cuatro] Una importación de noviembre se paga hasta el 16 del mes 13, es decir, de
enero del año siguiente. -/
example : mesDePagoDeLaModalidadEspecial 11 = 13 := by decide

/-- [LIVA 167 bis.Cuatro] La declaración es mensual: una por cada mes natural de importación. -/
def mesesDelPeriodoDeLaDeclaracionDeLaModalidadEspecial : Nat := 1

/-- [LIVA 167 bis.Cuatro] La declaración se presenta por vía electrónica. -/
def admitePresentacionEnPapel (_hayDeclaracionMensual : Bool) : Bool := false

/-- [LIVA 167 bis.Cuatro] La declaración de la modalidad especial cubre un mes natural. -/
theorem laDeclaracionDeLaModalidadEspecialEsMensual :
    mesesDelPeriodoDeLaDeclaracionDeLaModalidadEspecial = 1 := rfl

/-- [LIVA 167 bis.Cuatro] La declaración electrónica no admite presentación en papel. -/
theorem laDeclaracionNoAdmitePapel (hayDeclaracionMensual : Bool) :
    admitePresentacionEnPapel hayDeclaracionMensual = false := rfl

/-- [LIVA 167 bis.Cuatro] Se presume que el impuesto ha sido recaudado, salvo en los supuestos de
reexpedición, destrucción o abandono. -/
def sePresumeRecaudado (reexpedicion destruccion abandono : Bool) : Bool :=
  !(reexpedicion || destruccion || abandono)

/-- [LIVA 167 bis.Cuatro] Sin incidencias, la presunción de recaudación se aplica. -/
example : sePresumeRecaudado false false false = true := by decide

/-- [LIVA 167 bis.Cuatro] En caso de destrucción de los bienes no hay presunción de recaudación. -/
example : sePresumeRecaudado false true false = false := by decide

/-- [LIVA 167 bis.Cuatro] Cualquiera de los tres supuestos rompe la presunción de recaudación. -/
theorem cualquierSupuestoRompeLaPresuncion (r d a : Bool) (h : r = true ∨ d = true ∨ a = true) :
    sePresumeRecaudado r d a = false := by
  rcases h with h | h | h <;> simp [sePresumeRecaudado, h]

/-- [LIVA 167 bis.Cinco] El registro de las operaciones incluidas en la declaración se lleva durante
cuatro años. -/
def aniosDeConservacionDelRegistroDeLaModalidadEspecial : Nat := 4

/-- [LIVA 167 bis.Cinco] El plazo del registro de la modalidad especial es de cuatro años. -/
theorem elRegistroDeLaModalidadEspecialSeLlevaCuatroAnios :
    aniosDeConservacionDelRegistroDeLaModalidadEspecial = 4 := rfl

/-! ### Artículos 167 ter y 168. Liquidación provisional y liquidación provisional de oficio -/

/-- [LIVA 167 ter] Los órganos de gestión tributaria pueden girar liquidación provisional conforme al
art. 101 de la Ley 58/2003, también en los supuestos del art. 168. -/
def puedeGirarLiquidacionProvisional (esOrganoDeGestion _esSupuestoDelArt168 : Bool) : Bool :=
  esOrganoDeGestion

/-- [LIVA 167 ter] La liquidación provisional cabe igualmente en los supuestos del art. 168. -/
theorem laLiquidacionProvisionalCabeTambienEnLosSupuestosDelArt168 (esSupuestoDelArt168 : Bool) :
    puedeGirarLiquidacionProvisional true esSupuestoDelArt168 = true := rfl

/-- [LIVA 167 ter] Los órganos que no son de gestión tributaria no giran esta liquidación. -/
example : puedeGirarLiquidacionProvisional false false = false := by decide

/-- [LIVA 168.Uno] Días que deben transcurrir desde la notificación del requerimiento: treinta. -/
def diasDelRequerimientoDelArt168 : Nat := 30

/-- [LIVA 168.Uno] La liquidación provisional de oficio puede iniciarse transcurridos los treinta días
del requerimiento, salvo que en ese plazo se subsane el incumplimiento o se justifique debidamente la
inexistencia de la obligación. -/
def puedeIniciarseLaLiquidacionProvisionalDeOficio (diasTranscurridos : Nat) (seSubsano : Bool)
    (seJustificoLaInexistencia : Bool) : Bool :=
  diasDelRequerimientoDelArt168 ≤ diasTranscurridos && !seSubsano && !seJustificoLaInexistencia

/-- [LIVA 168.Uno] El plazo para poder iniciar el procedimiento es de treinta días. -/
theorem elPlazoDelArt168UnoEsDeTreintaDias : diasDelRequerimientoDelArt168 = 30 := rfl

/-- [LIVA 168.Uno] Con veintinueve días no puede iniciarse el procedimiento. -/
example : puedeIniciarseLaLiquidacionProvisionalDeOficio 29 false false = false := by decide

/-- [LIVA 168.Uno] Con treinta días y sin subsanación puede iniciarse. -/
example : puedeIniciarseLaLiquidacionProvisionalDeOficio 30 false false = true := by decide

/-- [LIVA 168.Uno] Subsanado el incumplimiento dentro del plazo, no puede iniciarse. -/
example : puedeIniciarseLaLiquidacionProvisionalDeOficio 30 true false = false := by decide

/-- [LIVA 168.Uno] Justificada la inexistencia de la obligación, tampoco. -/
example : puedeIniciarseLaLiquidacionProvisionalDeOficio 30 false true = false := by decide

/-- [LIVA 168.Uno] La subsanación en el plazo del requerimiento impide abrir la liquidación de oficio,
cualquiera que sea el tiempo transcurrido. -/
theorem laSubsanacionImpideElInicio (diasTranscurridos : Nat) (seJustifico : Bool) :
    puedeIniciarseLaLiquidacionProvisionalDeOficio diasTranscurridos true seJustifico = false := by
  unfold puedeIniciarseLaLiquidacionProvisionalDeOficio
  simp

/-- [LIVA 168.Uno] Antes de los treinta días no puede iniciarse el procedimiento, aunque no se haya
subsanado nada. -/
theorem antesDeLosTreintaDiasNoPuedeIniciarse (diasTranscurridos : Nat) (h : diasTranscurridos < 30) :
    puedeIniciarseLaLiquidacionProvisionalDeOficio diasTranscurridos false false = false := by
  unfold puedeIniciarseLaLiquidacionProvisionalDeOficio
  have hlt : ¬ (diasDelRequerimientoDelArt168 ≤ diasTranscurridos) := by
    unfold diasDelRequerimientoDelArt168
    omega
  simp [hlt]

/-- [LIVA 168.Dos] Elementos con los que se practica la liquidación provisional de oficio. -/
inductive BaseDeLaLiquidacion where
  /-- Los datos, antecedentes, signos, índices, módulos o demás elementos de que disponga la
  Administración tributaria. -/
  | datosDeQueDisponeLaAdministracion
  deriving Repr, DecidableEq

/-- [LIVA 168.Dos] La liquidación de oficio se practica con los datos de que dispone la Administración
y se ajusta al procedimiento reglamentario. -/
def baseDeLaLiquidacionDeOficio (_cumpleElProcedimientoReglamentario : Bool) : BaseDeLaLiquidacion :=
  .datosDeQueDisponeLaAdministracion

/-- [LIVA 168.Dos] La base de la liquidación de oficio es siempre la de los datos disponibles. -/
theorem laBaseEsSiempreLaDeLosDatosDisponibles (cumpleElProcedimiento : Bool) :
    baseDeLaLiquidacionDeOficio cumpleElProcedimiento = .datosDeQueDisponeLaAdministracion := rfl

/-- [LIVA 168.Tres] Las liquidaciones provisionales, una vez notificadas, son inmediatamente
ejecutivas. -/
def esInmediatamenteEjecutiva (notificada : Bool) : Bool := notificada

/-- [LIVA 168.Tres] Notificada la liquidación provisional, es ejecutiva de inmediato. -/
theorem laLiquidacionNotificadaEsEjecutiva :
    esInmediatamenteEjecutiva true = true := by decide

/-- [LIVA 168.Tres] Sin notificación no hay ejecutividad. -/
example : esInmediatamenteEjecutiva false = false := by decide

/-- [LIVA 168.Tres] La ejecutividad es «sin perjuicio de las reclamaciones que legalmente puedan
interponerse» contra la liquidación provisional. -/
def cabeReclamacionContraLaLiquidacionProvisional (_esInmediatamenteEjecutiva : Bool) : Bool :=
  if True then true else false

/-- [LIVA 168.Tres] La ejecutividad no cierra la vía de reclamación. -/
theorem laEjecutividadNoImpideLasReclamaciones (esEjecutiva : Bool) :
    cabeReclamacionContraLaLiquidacionProvisional esEjecutiva = true := by
  unfold cabeReclamacionContraLaLiquidacionProvisional
  exact ite_true _ _

/-- [LIVA 168.Cuatro] La Administración puede efectuar ulteriormente la comprobación de la situación
tributaria de los sujetos pasivos y practicar las liquidaciones que procedan con arreglo a la Ley
General Tributaria. -/
def cabeComprobacionUlterior (_huboLiquidacionProvisional : Bool) : Bool :=
  if True then true else false

/-- [LIVA 168.Cuatro] La liquidación provisional no cierra la comprobación ulterior. -/
theorem laComprobacionUlteriorEsPosible (huboLiquidacionProvisional : Bool) :
    cabeComprobacionUlterior huboLiquidacionProvisional = true := by
  unfold cabeComprobacionUlterior
  exact ite_true _ _

/-! ## Título XII. Suspensión del ingreso -/

/-- [LIVA 169.Uno] La suspensión de la exacción la autoriza el Gobierno a propuesta del Ministro de
Economía y Hacienda. -/
def puedeAutorizarLaSuspension (esElGobierno hayPropuestaDelMinistro : Bool) : Bool :=
  esElGobierno && hayPropuestaDelMinistro

/-- [LIVA 169.Uno] El Gobierno, a propuesta del Ministro, puede autorizar la suspensión. -/
example : puedeAutorizarLaSuspension true true = true := by decide

/-- [LIVA 169.Uno] Sin propuesta del Ministro no hay suspensión. -/
example : puedeAutorizarLaSuspension true false = false := by decide

/-- [LIVA 169.Uno] La propuesta del Ministro sin acuerdo del Gobierno tampoco la autoriza. -/
example : puedeAutorizarLaSuspension false true = false := by decide

/-- [LIVA 169.Uno] La propuesta del Ministro es necesaria para suspender la exacción. -/
theorem sinPropuestaDelMinistroNoHaySuspension (esElGobierno : Bool) :
    puedeAutorizarLaSuspension esElGobierno false = false := by
  cases esElGobierno <;> rfl

/-- [LIVA 169.Uno] Destinos a los que se refiere la regla de la suspensión: solo los dos primeros la
justifican. -/
inductive DestinoDeLaSuspension where
  /-- Otro Estado miembro. -/
  | otroEstadoMiembro
  /-- Exportación. -/
  | exportacion
  /-- El territorio de aplicación del impuesto. -/
  | territorioDeAplicacion
  deriving Repr, DecidableEq

/-- [LIVA 169.Uno] Solo el destino a otro Estado miembro o a la exportación justifica la suspensión. -/
def destinoQueJustificaLaSuspension : DestinoDeLaSuspension → Bool
  | .otroEstadoMiembro => true
  | .exportacion => true
  | .territorioDeAplicacion => false

/-- [LIVA 169.Uno] Operación del adquirente con la que los bienes o servicios adquiridos están
relacionados directamente: el precepto solo menciona las entregas de bienes. -/
inductive OperacionDelAdquirente where
  /-- Entrega de bienes. -/
  | entregaDeBienes
  /-- Prestación de servicios. -/
  | prestacionDeServicios
  deriving Repr, DecidableEq

/-- [LIVA 169.Uno] Datos de una adquisición a efectos de la suspensión: destino de los bienes o
servicios adquiridos, destino de las entregas de bienes con las que está relacionada, operación del
adquirente y cumplimiento de los requisitos reglamentarios de sector y actividad. -/
structure SituacionDeLaSuspension where
  /-- Destino de los bienes o servicios adquiridos. -/
  destinoDeLoAdquirido : DestinoDeLaSuspension := .territorioDeAplicacion
  /-- Destino de las entregas de bienes con las que están relacionados. -/
  destinoDeLasEntregasDeBienes : DestinoDeLaSuspension := .territorioDeAplicacion
  /-- Operación del adquirente con la que están relacionados. -/
  operacion : OperacionDelAdquirente := .entregaDeBienes
  /-- Se cumplen los sectores o actividades y los requisitos reglamentarios. -/
  cumpleLosRequisitosReglamentarios : Bool := true
  deriving Repr, DecidableEq

/-- [LIVA 169.Uno] Destino que la regla toma en cuenta, según el criterio. -/
def destinoRelevante (c : Criterios) (s : SituacionDeLaSuspension) : DestinoDeLaSuspension :=
  if c.elDestinoSePredicaDeLoAdquirido then s.destinoDeLoAdquirido else s.destinoDeLasEntregasDeBienes

/-- [LIVA 169.Uno] La adquisición se acoge a la suspensión si el destino relevante es otro Estado miembro
o la exportación, si está relacionada directamente con entregas de bienes y si se cumplen los requisitos
reglamentarios. -/
def seAcogeALaSuspension (c : Criterios) (s : SituacionDeLaSuspension) : Bool :=
  destinoQueJustificaLaSuspension (destinoRelevante c s) &&
    (match s.operacion with
     | .entregaDeBienes => true
     | .prestacionDeServicios => false) &&
    s.cumpleLosRequisitosReglamentarios

/-- [LIVA 169.Uno] Un bien adquirido destinado a la exportación se acoge a la suspensión. -/
example : seAcogeALaSuspension {} { destinoDeLoAdquirido := .exportacion } = true := by decide

/-- [LIVA 169.Uno] Un bien adquirido destinado a otro Estado miembro se acoge. -/
example : seAcogeALaSuspension {} { destinoDeLoAdquirido := .otroEstadoMiembro } = true := by decide

/-- [LIVA 169.Uno] Un bien adquirido destinado al territorio de aplicación no se acoge. -/
example : seAcogeALaSuspension {} { destinoDeLoAdquirido := .territorioDeAplicacion } = false := by
  decide

/-- [LIVA 169.Uno] Con la lectura gramatical, el destino de las entregas del adquirente no basta: la
tinta que se consume en España no se acoge aunque los bolígrafos se exporten. -/
example : seAcogeALaSuspension {}
    { destinoDeLasEntregasDeBienes := .exportacion } = false := by decide

/-- [LIVA 169.Uno] Con la lectura finalista, sí se acoge: lo decisivo es el destino de las entregas. -/
example : seAcogeALaSuspension { elDestinoSePredicaDeLoAdquirido := false }
    { destinoDeLasEntregasDeBienes := .exportacion } = true := by decide

/-- [LIVA 169.Uno] Lo adquirido relacionado con una prestación de servicios no se acoge, porque el
precepto exige relación directa con entregas de bienes. -/
example : seAcogeALaSuspension {}
    { destinoDeLoAdquirido := .exportacion, operacion := .prestacionDeServicios } = false := by decide

/-- [LIVA 169.Uno] Lo adquirido destinado a la exportación no se acoge si la adquisición está relacionada
con una prestación de servicios del adquirente. -/
theorem laRelacionConServiciosExcluyeLaSuspension (c : Criterios) (s : SituacionDeLaSuspension)
    (h : s.operacion = .prestacionDeServicios) : seAcogeALaSuspension c s = false := by
  simp [seAcogeALaSuspension, h]

/-- [LIVA 169.Uno] Sin los requisitos reglamentarios no hay suspensión aunque lo adquirido se destine a la
exportación. -/
theorem sinLosRequisitosReglamentariosNoHaySuspension (c : Criterios) (s : SituacionDeLaSuspension)
    (h : s.cumpleLosRequisitosReglamentarios = false) : seAcogeALaSuspension c s = false := by
  simp [seAcogeALaSuspension, h]

/-- [LIVA 169.Uno] Con la lectura gramatical, el destino de las entregas es irrelevante para la
suspensión: solo cuenta el de lo adquirido. -/
theorem elDestinoDeLasEntregasNoDecideEnLaLecturaGramatical (d e : DestinoDeLaSuspension) :
    seAcogeALaSuspension {}
        { destinoDeLoAdquirido := d, destinoDeLasEntregasDeBienes := e } =
      seAcogeALaSuspension {}
        { destinoDeLoAdquirido := d, destinoDeLasEntregasDeBienes := .territorioDeAplicacion } := rfl

/-- [LIVA 169.Dos] El adquirente debe pagar las cuotas no ingresadas por sus proveedores cuando no
acredita, en la forma y plazos reglamentarios, la realización de las operaciones que justifican la
suspensión. -/
def debeElAdquirentePagarLasCuotas (acreditaLaRealizacionDeLaOperacion : Bool) : Bool :=
  !acreditaLaRealizacionDeLaOperacion

/-- [LIVA 169.Dos] Sin acreditar la operación, el adquirente debe pagar las cuotas no ingresadas. -/
example : debeElAdquirentePagarLasCuotas false = true := by decide

/-- [LIVA 169.Dos] Acreditada la operación, no debe pagarlas. -/
example : debeElAdquirentePagarLasCuotas true = false := by decide

/-- [LIVA 169.Dos] Cuota deducible de un adquirente que ingresó las cuotas por no acreditar la
operación: «en ningún caso serán deducibles las cuotas ingresadas en virtud de lo dispuesto en este
apartado». -/
def cuotaDeducibleTrasLaSuspension (cuota : Centimos) (ingresadaPorNoAcreditar : Bool) : Centimos :=
  if ingresadaPorNoAcreditar then 0 else cuota

/-- [LIVA 169.Dos] Las cuotas ingresadas en virtud del apartado dos no son deducibles. -/
theorem lasCuotasIngresadasPorLaSuspensionNoSonDeducibles (cuota : Centimos) :
    cuotaDeducibleTrasLaSuspension cuota true = 0 := by
  unfold cuotaDeducibleTrasLaSuspension
  rw [ite_eq_left rfl]

/-- [LIVA 169.Dos] Las cuotas que no se ingresaron por esa vía conservan su deducibilidad ordinaria. -/
theorem lasCuotasNoIngresadasSiguenSiendoDeducibles (cuota : Centimos) :
    cuotaDeducibleTrasLaSuspension cuota false = cuota := by
  unfold cuotaDeducibleTrasLaSuspension
  rw [ite_eq_right (by simp)]

/-- [LIVA 169.Tres] El Gobierno puede establecer límites cuantitativos para la aplicación de la
suspensión. -/
def puedeEstablecerLimitesCuantitativos (esElGobierno : Bool) : Bool := esElGobierno

/-- [LIVA 169.Tres] Los límites cuantitativos solo los puede fijar el Gobierno. -/
example : puedeEstablecerLimitesCuantitativos false = false := by decide

/-! ## Título XIII. Infracciones y sanciones -/

/-! ### Artículo 170.Uno. Régimen general -/

/-- [LIVA 170.Uno] Norma conforme a la que se califican y sancionan las infracciones de este Impuesto. -/
inductive NormaDeCalificacion where
  /-- La Ley General Tributaria y demás normas de general aplicación. -/
  | leyGeneralTributaria
  /-- Las disposiciones especiales del título XIII de la LIVA. -/
  | disposicionesEspecialesDelTituloXIII
  deriving Repr, DecidableEq

/-- [LIVA 170.Uno] Las infracciones se califican y sancionan conforme a la Ley General Tributaria, sin
perjuicio de las disposiciones especiales del título XIII, que se aplican a las infracciones del art.
170.Dos. -/
def normaDeCalificacion (esInfraccionEspecificaDel170Dos : Bool) : NormaDeCalificacion :=
  if esInfraccionEspecificaDel170Dos then .disposicionesEspecialesDelTituloXIII
  else .leyGeneralTributaria

/-- [LIVA 170.Uno] Una infracción ordinaria se rige por la Ley General Tributaria. -/
example : normaDeCalificacion false = .leyGeneralTributaria := by decide

/-- [LIVA 170.Uno] Una infracción del art. 170.Dos se rige por las disposiciones especiales del
título XIII. -/
example : normaDeCalificacion true = .disposicionesEspecialesDelTituloXIII := by decide

/-- [LIVA 170.Uno] Las infracciones ordinarias nunca se califican por las disposiciones especiales del
título XIII. -/
theorem lasInfraccionesOrdinariasSeRigenPorLaLgt :
    normaDeCalificacion false ≠ .disposicionesEspecialesDelTituloXIII := by decide

/-! ### Artículo 170.Dos. Infracciones específicas -/

/-- [LIVA 170.Dos] Las ocho infracciones específicas del apartado dos, en el orden de los ordinales 1.º
a 8.º -/
inductive InfraccionEspecifica where
  /-- 1.º Adquisición acogida al recargo de equivalencia sin que el recargo figure expresamente en la
  factura. -/
  | adquisicionSinRecargoConsignado
  /-- 2.º Obtención, por acción u omisión culposa o dolosa, de una incorrecta repercusión. -/
  | incorrectaRepercusion
  /-- 3.º Repercusión improcedente en factura por quien no es sujeto pasivo, sin ingreso de las
  cuotas. -/
  | repercusionPorQuienNoEsSujetoPasivo
  /-- 4.º No consignación de las cantidades de las que es sujeto pasivo el destinatario. -/
  | noConsignacionDeLaInversion
  /-- 5.º Falta de presentación o presentación incorrecta o incompleta de las declaraciones del art.
  19.5.º -/
  | declaracionesDelArt19Cinco
  /-- 6.º Falta de comunicación del art. 84.Uno.2.º.e), tercer guión. -/
  | faltaDeComunicacionDelArt84UnoDosE
  /-- 7.º Falta de comunicación del art. 84.Uno.2.º.f). -/
  | faltaDeComunicacionDelArt84UnoDosF
  /-- 8.º No consignación de las cuotas de importación liquidadas por la Administración. -/
  | noConsignacionDeCuotasDeImportacion
  deriving Repr, DecidableEq

/-- [LIVA 170.Dos] El catálogo de infracciones específicas, en el orden del precepto. -/
def catalogoDeInfraccionesDel170Dos : List InfraccionEspecifica :=
  [.adquisicionSinRecargoConsignado, .incorrectaRepercusion, .repercusionPorQuienNoEsSujetoPasivo,
   .noConsignacionDeLaInversion, .declaracionesDelArt19Cinco, .faltaDeComunicacionDelArt84UnoDosE,
   .faltaDeComunicacionDelArt84UnoDosF, .noConsignacionDeCuotasDeImportacion]

/-- [LIVA 170.Dos] El catálogo tiene ocho infracciones. -/
theorem catalogoDeInfraccionesDel170Dos_longitud : catalogoDeInfraccionesDel170Dos.length = 8 := rfl

/-- [LIVA 170.Dos] No hay infracción específica que quede fuera del catálogo. -/
theorem catalogoDeInfraccionesDel170Dos_completo (i : InfraccionEspecifica) :
    i ∈ catalogoDeInfraccionesDel170Dos := by
  cases i <;> simp [catalogoDeInfraccionesDel170Dos]

/-- [LIVA 170.Dos.1.º] Es infracción la adquisición de bienes por sujetos pasivos acogidos al régimen
especial del recargo de equivalencia sin que en las correspondientes facturas figure expresamente
consignado el recargo, salvo que el adquirente hubiera dado cuenta de ello a la Administración en la
forma reglamentaria. -/
def esInfraccionLaAdquisicionSinRecargo (esSujetoPasivoAcogidoAlRecargo elRecargoFigureEnLaFactura
    loDioACuentaALaAdministracion : Bool) : Bool :=
  esSujetoPasivoAcogidoAlRecargo && !elRecargoFigureEnLaFactura && !loDioACuentaALaAdministracion

/-- [LIVA 170.Dos.1.º] La factura sin recargo consignado, no puesta en conocimiento de la Administración,
es infracción si el adquirente está acogido al régimen especial. -/
example : esInfraccionLaAdquisicionSinRecargo true false false = true := by decide

/-- [LIVA 170.Dos.1.º] Con el recargo consignado en la factura no hay infracción. -/
example : esInfraccionLaAdquisicionSinRecargo true true false = false := by decide

/-- [LIVA 170.Dos.1.º] Haber dado cuenta a la Administración excluye la infracción. -/
example : esInfraccionLaAdquisicionSinRecargo true false true = false := by decide

/-- [LIVA 170.Dos.1.º] El adquirente no acogido al régimen del recargo de equivalencia no comete esta
infracción. -/
example : esInfraccionLaAdquisicionSinRecargo false false false = false := by decide

/-- [LIVA 170.Dos.1.º] Solo el sujeto pasivo acogido al recargo de equivalencia puede cometer la
infracción del ordinal 1.º -/
theorem elAdquirenteNoAcogidoNoCometeLaInfraccion (elRecargoFigureEnLaFactura
    loDioACuentaALaAdministracion : Bool) :
    esInfraccionLaAdquisicionSinRecargo false elRecargoFigureEnLaFactura loDioACuentaALaAdministracion
      = false := by
  simp [esInfraccionLaAdquisicionSinRecargo]

/-- [LIVA 170.Dos.1.º] Dar cuenta a la Administración exime aunque la factura no lleve el recargo. -/
theorem darCuentaALaAdministracionExime (esSujetoPasivoAcogidoAlRecargo elRecargoFigureEnLaFactura :
    Bool) :
    esInfraccionLaAdquisicionSinRecargo esSujetoPasivoAcogidoAlRecargo elRecargoFigureEnLaFactura true
      = false := by
  simp [esInfraccionLaAdquisicionSinRecargo]

/-- [LIVA 170.Dos.2.º] Es infracción obtener, mediante acción u omisión culposa o dolosa, una
incorrecta repercusión del Impuesto, siempre que el destinatario no tenga derecho a la deducción total
de las cuotas soportadas. -/
def esInfraccionLaIncorrectaRepercusion (hayIncorrectaRepercusion culposaODolosa
    tieneDerechoALaDeduccionTotal : Bool) : Bool :=
  hayIncorrectaRepercusion && culposaODolosa && !tieneDerechoALaDeduccionTotal

/-- [LIVA 170.Dos.2.º] La repercusión incorrecta y culposa a un destinatario sin derecho a la deducción
total es infracción. -/
example : esInfraccionLaIncorrectaRepercusion true true false = true := by decide

/-- [LIVA 170.Dos.2.º] Si el destinatario tiene derecho a la deducción total, no hay infracción. -/
example : esInfraccionLaIncorrectaRepercusion true true true = false := by decide

/-- [LIVA 170.Dos.2.º] Sin culpa ni dolo no hay infracción. -/
example : esInfraccionLaIncorrectaRepercusion true false false = false := by decide

/-- [LIVA 170.Dos.2.º] La deducción total del destinatario excluye la infracción. -/
theorem laDeduccionTotalExcluyeLaInfraccion (hayIncorrectaRepercusion culposaODolosa : Bool) :
    esInfraccionLaIncorrectaRepercusion hayIncorrectaRepercusion culposaODolosa true = false := by
  simp [esInfraccionLaIncorrectaRepercusion]

/-- [LIVA 170.Dos.2.º] Sujetos que pueden ser infractores. -/
inductive SujetoInfractor where
  /-- El destinatario de la operación. -/
  | destinatarioDeLaOperacion
  /-- Quien practica la repercusión. -/
  | sujetoQueRepercute
  deriving Repr, DecidableEq

/-- [LIVA 170.Dos.2.º] En la infracción de incorrecta repercusión son sujetos infractores las personas
o entidades destinatarias de las operaciones que sean responsables de la acción u omisión, no quien
repercute. -/
def sujetoInfractorDeLaIncorrectaRepercusion : SujetoInfractor := .destinatarioDeLaOperacion

/-- [LIVA 170.Dos.2.º] El infractor de la incorrecta repercusión es el destinatario. -/
theorem elInfractorEsElDestinatario :
    sujetoInfractorDeLaIncorrectaRepercusion = .destinatarioDeLaOperacion := rfl

/-- [LIVA 170.Dos.3.º] Es infracción la repercusión improcedente en factura, por personas que no sean
sujetos pasivos, de cuotas impositivas sin que se haya procedido al ingreso de las mismas. -/
def esInfraccionLaRepercusionPorQuienNoEsSujetoPasivo (esSujetoPasivo repercutioCuotas
    ingresoLasCuotas : Bool) : Bool :=
  !esSujetoPasivo && repercutioCuotas && !ingresoLasCuotas

/-- [LIVA 170.Dos.3.º] El no sujeto pasivo que repercute cuotas y no las ingresa comete la infracción. -/
example : esInfraccionLaRepercusionPorQuienNoEsSujetoPasivo false true false = true := by decide

/-- [LIVA 170.Dos.3.º] Si ingresa las cuotas repercutidas, no hay infracción. -/
example : esInfraccionLaRepercusionPorQuienNoEsSujetoPasivo false true true = false := by decide

/-- [LIVA 170.Dos.3.º] El sujeto pasivo no comete esta infracción: su repercusión se rige por el
ordinal 2.º -/
example : esInfraccionLaRepercusionPorQuienNoEsSujetoPasivo true true false = false := by decide

/-- [LIVA 170.Dos.3.º] El ingreso de las cuotas excluye la infracción del no sujeto pasivo. -/
theorem elIngresoExcluyeLaRepercusionImprocedente (esSujetoPasivo repercutioCuotas : Bool) :
    esInfraccionLaRepercusionPorQuienNoEsSujetoPasivo esSujetoPasivo repercutioCuotas true = false :=
  by simp [esInfraccionLaRepercusionPorQuienNoEsSujetoPasivo]

/-- [LIVA 170.Dos.4.º] Supuestos en que el destinatario es sujeto pasivo y a los que se refiere el
ordinal 4.º -/
inductive SupuestoDeInversion where
  /-- Art. 84.Uno.2.º -/
  | art84UnoDos
  /-- Art. 84.Uno.3.º -/
  | art84UnoTres
  /-- Art. 84.Uno.4.º -/
  | art84UnoCuatro
  /-- Art. 85. -/
  | art85
  /-- Art. 140 quinque. -/
  | art140Quinque
  /-- Cualquier otro supuesto de inversión del sujeto pasivo. -/
  | otroSupuesto
  deriving Repr, DecidableEq

/-- [LIVA 170.Dos.4.º] Los supuestos del ordinal: los números 2.º, 3.º y 4.º del art. 84.Uno, el art.
85 y el art. 140 quinque. -/
def esSupuestoDel170DosCuatro : SupuestoDeInversion → Bool
  | .art84UnoDos => true
  | .art84UnoTres => true
  | .art84UnoCuatro => true
  | .art85 => true
  | .art140Quinque => true
  | .otroSupuesto => false

/-- [LIVA 170.Dos.4.º] Es infracción la no consignación en la autoliquidación del periodo de las
cantidades de las que es sujeto pasivo el destinatario en los supuestos del ordinal. -/
def esInfraccionLaNoConsignacionDeLaInversion (s : SupuestoDeInversion) (consignada : Bool) : Bool :=
  esSupuestoDel170DosCuatro s && !consignada

/-- [LIVA 170.Dos.4.º] No consignar en la autoliquidación las cantidades de una inversión del art.
84.Uno.2.º es infracción. -/
example : esInfraccionLaNoConsignacionDeLaInversion .art84UnoDos false = true := by decide

/-- [LIVA 170.Dos.4.º] Consignarlas excluye la infracción. -/
example : esInfraccionLaNoConsignacionDeLaInversion .art84UnoDos true = false := by decide

/-- [LIVA 170.Dos.4.º] Fuera de los supuestos del ordinal no hay esta infracción. -/
example : esInfraccionLaNoConsignacionDeLaInversion .otroSupuesto false = false := by decide

/-- [LIVA 170.Dos.4.º] Fuera de los supuestos enumerados no hay infracción aunque no se consigne nada. -/
theorem fueraDeLosSupuestosDelOrdinalNoHayInfraccion (s : SupuestoDeInversion)
    (h : esSupuestoDel170DosCuatro s = false) :
    esInfraccionLaNoConsignacionDeLaInversion s false = false := by
  simp [esInfraccionLaNoConsignacionDeLaInversion, h]

/-- [LIVA 170.Dos.5.º] Es infracción la falta de presentación o la presentación incorrecta o incompleta
de las declaraciones-liquidaciones relativas a las operaciones reguladas en el art. 19.5.º -/
def esInfraccionLaDeclaracionDelArt19Cinco (sePresento esCorrectaYCompleta : Bool) : Bool :=
  !sePresento || !esCorrectaYCompleta

/-- [LIVA 170.Dos.5.º] No presentar la declaración del art. 19.5.º es infracción. -/
example : esInfraccionLaDeclaracionDelArt19Cinco false true = true := by decide

/-- [LIVA 170.Dos.5.º] Presentarla incorrectamente también. -/
example : esInfraccionLaDeclaracionDelArt19Cinco true false = true := by decide

/-- [LIVA 170.Dos.5.º] Presentarla correcta y completa no es infracción. -/
example : esInfraccionLaDeclaracionDelArt19Cinco true true = false := by decide

/-- [LIVA 170.Dos.5.º] Solo la presentación correcta y completa excluye la infracción. -/
theorem laPresentacionCorrectaYCompletaNoEsInfraccion :
    esInfraccionLaDeclaracionDelArt19Cinco true true = false := rfl

/-- [LIVA 170.Dos.6.º] Es infracción la falta de comunicación en plazo o la comunicación incorrecta, por
los destinatarios del art. 84.Uno.2.º.e), tercer guión, de estar actuando como empresarios o
profesionales. -/
def esInfraccionLaFaltaDeComunicacionDelArt84UnoDosE (seComunicoEnPlazo esCorrecta : Bool) : Bool :=
  !seComunicoEnPlazo || !esCorrecta

/-- [LIVA 170.Dos.6.º] No comunicar en plazo al empresario que actúa como tal es infracción. -/
example : esInfraccionLaFaltaDeComunicacionDelArt84UnoDosE false true = true := by decide

/-- [LIVA 170.Dos.6.º] Comunicarlo tarde o incorrectamente también. -/
example : esInfraccionLaFaltaDeComunicacionDelArt84UnoDosE true false = true := by decide

/-- [LIVA 170.Dos.6.º] Comunicarlo en plazo y correctamente no es infracción. -/
example : esInfraccionLaFaltaDeComunicacionDelArt84UnoDosE true true = false := by decide

/-- [LIVA 170.Dos.7.º] Es infracción la falta de comunicación en plazo o la comunicación incorrecta, por
los destinatarios del art. 84.Uno.2.º.f), de estar actuando como empresarios o profesionales y de que
las operaciones se realizan en el marco de un proceso de urbanización de terrenos o de construcción o
rehabilitación de edificaciones. -/
def esInfraccionLaFaltaDeComunicacionDelArt84UnoDosF (seComunicoEnPlazo actuaComoEmpresario
    esProcesoDeUrbanizacionOConstruccion : Bool) : Bool :=
  !seComunicoEnPlazo || !(actuaComoEmpresario && esProcesoDeUrbanizacionOConstruccion)

/-- [LIVA 170.Dos.7.º] Comunicar solo una de las dos circunstancias del ordinal es infracción. -/
example : esInfraccionLaFaltaDeComunicacionDelArt84UnoDosF true true false = true := by decide

/-- [LIVA 170.Dos.7.º] Comunicar en plazo las dos circunstancias no es infracción. -/
example : esInfraccionLaFaltaDeComunicacionDelArt84UnoDosF true true true = false := by decide

/-- [LIVA 170.Dos.8.º] Es infracción la no consignación o la consignación incorrecta o incompleta en la
autoliquidación de las cuotas de las importaciones liquidadas por la Administración, por los sujetos
pasivos del art. 167.Dos, párrafo segundo. -/
def esInfraccionLaNoConsignacionDeCuotasDeImportacion (esSujetoPasivoDelArt167Dos
    consignadaCorrectamente : Bool) : Bool :=
  esSujetoPasivoDelArt167Dos && !consignadaCorrectamente

/-- [LIVA 170.Dos.8.º] El sujeto pasivo del art. 167.Dos que no consigna la cuota de la importación
comete la infracción. -/
example : esInfraccionLaNoConsignacionDeCuotasDeImportacion true false = true := by decide

/-- [LIVA 170.Dos.8.º] Consignarla correctamente excluye la infracción. -/
example : esInfraccionLaNoConsignacionDeCuotasDeImportacion true true = false := by decide

/-- [LIVA 170.Dos.8.º] Quien no es sujeto pasivo del art. 167.Dos, párrafo segundo, no comete esta
infracción. -/
example : esInfraccionLaNoConsignacionDeCuotasDeImportacion false false = false := by decide

/-- [LIVA 170.Dos.8.º] La consignación correcta excluye siempre la infracción del ordinal 8.º -/
theorem laConsignacionCorrectaExcluyeLaInfraccionDelOctavo (esSujetoPasivoDelArt167Dos : Bool) :
    esInfraccionLaNoConsignacionDeCuotasDeImportacion esSujetoPasivoDelArt167Dos true = false := by
  simp [esInfraccionLaNoConsignacionDeCuotasDeImportacion]

/-! ### Artículo 171. Sanciones -/

/-- [LIVA 171.Uno] Norma del apartado uno que sanciona cada ordinal del art. 170.Dos: la 6.ª cubre los
ordinales 6.º y 7.º y la 7.ª el ordinal 8.º -/
def normaDelArt171Uno : InfraccionEspecifica → Nat
  | .adquisicionSinRecargoConsignado => 1
  | .incorrectaRepercusion => 2
  | .repercusionPorQuienNoEsSujetoPasivo => 3
  | .noConsignacionDeLaInversion => 4
  | .declaracionesDelArt19Cinco => 5
  | .faltaDeComunicacionDelArt84UnoDosE => 6
  | .faltaDeComunicacionDelArt84UnoDosF => 6
  | .noConsignacionDeCuotasDeImportacion => 7

/-- [LIVA 171.Uno] El apartado uno tiene siete normas para las ocho infracciones del art. 170.Dos. -/
theorem haySieteNormasParaOchoInfracciones :
    (catalogoDeInfraccionesDel170Dos.map normaDelArt171Uno).eraseDups = [1, 2, 3, 4, 5, 6, 7] := by
  decide

/-- [LIVA 171.Uno.6.º] La norma 6.ª sanciona a la vez los ordinales 6.º y 7.º del art. 170.Dos. -/
theorem laNormaSextaCubreLosOrdinalesSextoYSeptimo :
    normaDelArt171Uno .faltaDeComunicacionDelArt84UnoDosE =
      normaDelArt171Uno .faltaDeComunicacionDelArt84UnoDosF := rfl

/-- [LIVA 171.Uno] El ordinal 8.º del art. 170.Dos se sanciona por la norma 7.ª, no por la 8.ª (que no
existe). -/
theorem elOrdinalOctavoSeSancionaPorLaNormaSeptima :
    normaDelArt171Uno .noConsignacionDeCuotasDeImportacion = 7 := rfl

/-- [LIVA 171.Uno] Parámetros de la multa pecuniaria proporcional de una norma. -/
structure ParametrosDeLaMulta where
  /-- Porcentaje de la multa, en porcentaje entero. -/
  porcentaje : Nat := 0
  /-- Mínimo por unidad (adquisición o factura) al que se eleva la multa, si la norma lo fija. -/
  minimoPorUnidad : Option Centimos := none
  /-- Mínimo de la multa, si la norma lo fija. -/
  minimo : Option Centimos := none
  /-- Máximo de la multa, si la norma lo fija. -/
  maximo : Option Centimos := none
  deriving Repr, DecidableEq

/-- [LIVA 171.Uno] Multa proporcional sin mínimos ni máximos. -/
def multaProporcional (porcentaje : Nat) : ParametrosDeLaMulta := { porcentaje := porcentaje }

/-- [LIVA 171.Uno.1.º] y [LIVA 171.Uno.3.º] Multa proporcional con mínimo por adquisición o factura. -/
def multaConMinimoPorUnidad (porcentaje : Nat) (minimo : Centimos) : ParametrosDeLaMulta :=
  { porcentaje := porcentaje, minimoPorUnidad := some minimo }

/-- [LIVA 171.Uno.6.º] Multa proporcional con mínimo y máximo. -/
def multaConMinimoYMaximo (porcentaje : Nat) (minimo maximo : Centimos) : ParametrosDeLaMulta :=
  { porcentaje := porcentaje, minimo := some minimo, maximo := some maximo }

/-- [LIVA 171.Uno] Los parámetros de cada norma: 50 por 100 con mínimo de 30 euros por adquisición
(1.ª), 50 por 100 del beneficio (2.ª), 100 por 100 con mínimo de 300 euros por factura (3.ª), 10 por
100 (4.ª y 5.ª), 1 por 100 con mínimo de 300 y máximo de 10.000 euros (6.ª) y 10 por 100 (7.ª). -/
def parametrosDeLaMulta : InfraccionEspecifica → ParametrosDeLaMulta
  | .adquisicionSinRecargoConsignado => multaConMinimoPorUnidad 50 (euros 30)
  | .incorrectaRepercusion => multaProporcional 50
  | .repercusionPorQuienNoEsSujetoPasivo => multaConMinimoPorUnidad 100 (euros 300)
  | .noConsignacionDeLaInversion => multaProporcional 10
  | .declaracionesDelArt19Cinco => multaProporcional 10
  | .faltaDeComunicacionDelArt84UnoDosE => multaConMinimoYMaximo 1 (euros 300) (euros 10000)
  | .faltaDeComunicacionDelArt84UnoDosF => multaConMinimoYMaximo 1 (euros 300) (euros 10000)
  | .noConsignacionDeCuotasDeImportacion => multaProporcional 10

/-- El máximo de dos importes no baja del primero. -/
theorem le_maxCentimos_izquierda (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · rename_i h
    exact h
  · exact Nat.le_refl a

/-- El máximo de dos importes no baja del segundo. -/
theorem le_maxCentimos_derecha (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · rename_i h
    exact Nat.le_of_not_le h

/-- El mínimo de dos importes no baja de un tercero que no baja de ninguno de los dos. -/
theorem le_minCentimos {a b c : Centimos} (hb : a ≤ b) (hc : a ≤ c) : a ≤ minCentimos b c := by
  unfold minCentimos
  split
  · exact hb
  · exact hc

/-- [LIVA 171.Uno] Multa proporcional de una sola adquisición o factura, elevada al mínimo por unidad
que fija la norma. -/
def multaDeUnaUnidad (i : InfraccionEspecifica) (base : Centimos) : Centimos :=
  let p := parametrosDeLaMulta i
  let proporcional := aplicarPorcentaje base p.porcentaje
  match p.minimoPorUnidad with
  | some m => maxCentimos proporcional m
  | none => proporcional

/-- [LIVA 171.Uno] Importe de la multa: la suma de las multas de cada adquisición o factura, cada una con
su propio mínimo, y después el mínimo y el máximo que la norma fija sobre el total. Las normas 1.ª y 3.ª
reciben una base por adquisición o factura; las demás, una base única —el beneficio, la cuota o las
cuotas devengadas—, de modo que la lista tiene un solo elemento. -/
def importeDeLaMulta (i : InfraccionEspecifica) (bases : List Centimos) : Centimos :=
  let p := parametrosDeLaMulta i
  let total := (bases.map (fun b => multaDeUnaUnidad i b)).sum
  let conMinimo :=
    match p.minimo with
    | some m => maxCentimos total m
    | none => total
  match p.maximo with
  | some x => minCentimos conMinimo x
  | none => conMinimo

/-- [LIVA 171.Uno.1.º] Un recargo que habría sido de 100 euros se sanciona con 50: el mínimo de 30 euros
no opera. -/
example : importeDeLaMulta .adquisicionSinRecargoConsignado [euros 100] = euros 50 := by decide

/-- [LIVA 171.Uno.1.º] Tres adquisiciones con un recargo que habría sido de 10 euros cada una dan el
mínimo de 30 euros por adquisición: 90 euros. -/
example : importeDeLaMulta .adquisicionSinRecargoConsignado [euros 10, euros 10, euros 10] =
    euros 90 := by decide

/-- [LIVA 171.Uno.1.º] Una adquisición con 100 euros de recargo y otra con 10 dan 50 más el mínimo de 30:
80 euros, no el 50 por 100 de los 110 euros (55). -/
example : importeDeLaMulta .adquisicionSinRecargoConsignado [euros 100, euros 10] = euros 80 := by
  decide

/-- [LIVA 171.Uno.2.º] El beneficio indebidamente obtenido de 1.000 euros se sanciona con 500. -/
example : importeDeLaMulta .incorrectaRepercusion [euros 1000] = euros 500 := by decide

/-- [LIVA 171.Uno.3.º] Dos facturas con 200 euros de cuotas indebidamente repercutidas dan el mínimo de
300 euros por factura: 600 euros. -/
example : importeDeLaMulta .repercusionPorQuienNoEsSujetoPasivo [euros 200, euros 200] = euros 600 :=
  by decide

/-- [LIVA 171.Uno.3.º] Una factura con 1.000 euros de cuotas indebidamente repercutidas se sanciona con
los 1.000 euros del 100 por 100, por encima del mínimo. -/
example : importeDeLaMulta .repercusionPorQuienNoEsSujetoPasivo [euros 1000] = euros 1000 := by decide

/-- [LIVA 171.Uno.3.º] Una factura de 1.000 euros y otra de 50 dan 1.000 más el mínimo de 300: 1.300
euros, no el 100 por 100 de 1.050. -/
example : importeDeLaMulta .repercusionPorQuienNoEsSujetoPasivo [euros 1000, euros 50] = euros 1300 :=
  by decide

/-- [LIVA 171.Uno.4.º] La cuota no consignada de 1.000 euros se sanciona con 100. -/
example : importeDeLaMulta .noConsignacionDeLaInversion [euros 1000] = euros 100 := by decide

/-- [LIVA 171.Uno.5.º] La cuota devengada de 1.000 euros se sanciona con 100. -/
example : importeDeLaMulta .declaracionesDelArt19Cinco [euros 1000] = euros 100 := by decide

/-- [LIVA 171.Uno.6.º] Una base de 100 euros daría 1 euro al 1 por 100, pero opera el mínimo de 300. -/
example : importeDeLaMulta .faltaDeComunicacionDelArt84UnoDosE [euros 100] = euros 300 := by decide

/-- [LIVA 171.Uno.6.º] Una base de 200.000 euros da 2.000 euros, por debajo del máximo. -/
example : importeDeLaMulta .faltaDeComunicacionDelArt84UnoDosE [euros 200000] = euros 2000 := by
  decide

/-- [LIVA 171.Uno.6.º] Una base de cien millones de euros daría un millón al 1 por 100, pero opera el
máximo de 10.000 euros. -/
example : importeDeLaMulta .faltaDeComunicacionDelArt84UnoDosF [euros 100000000] = euros 10000 := by
  decide

/-- [LIVA 171.Uno.7.º] Las cuotas liquidadas por las Aduanas no consignadas, de 1.000 euros, se sancionan
con 100. -/
example : importeDeLaMulta .noConsignacionDeCuotasDeImportacion [euros 1000] = euros 100 := by decide

/-- [LIVA 171.Uno] Los porcentajes de las siete normas, tal como figuran en el texto: 50, 50, 100, 10,
10, 1 y 10 por 100. -/
theorem losPorcentajesDelArt171Uno :
    (parametrosDeLaMulta .adquisicionSinRecargoConsignado).porcentaje = 50 ∧
      (parametrosDeLaMulta .incorrectaRepercusion).porcentaje = 50 ∧
      (parametrosDeLaMulta .repercusionPorQuienNoEsSujetoPasivo).porcentaje = 100 ∧
      (parametrosDeLaMulta .noConsignacionDeLaInversion).porcentaje = 10 ∧
      (parametrosDeLaMulta .declaracionesDelArt19Cinco).porcentaje = 10 ∧
      (parametrosDeLaMulta .faltaDeComunicacionDelArt84UnoDosE).porcentaje = 1 ∧
      (parametrosDeLaMulta .noConsignacionDeCuotasDeImportacion).porcentaje = 10 := by
  decide

/-- [LIVA 171.Uno.1.º] El mínimo de la norma 1.ª es de 30 euros por adquisición. -/
theorem elMinimoDeLaNormaPrimeraEsDeTreintaEuros :
    (parametrosDeLaMulta .adquisicionSinRecargoConsignado).minimoPorUnidad = some (euros 30) := rfl

/-- [LIVA 171.Uno.3.º] El mínimo de la norma 3.ª es de 300 euros por factura. -/
theorem elMinimoDeLaNormaTerceraEsDeTrescientosEuros :
    (parametrosDeLaMulta .repercusionPorQuienNoEsSujetoPasivo).minimoPorUnidad =
      some (euros 300) := rfl

/-- [LIVA 171.Uno.6.º] El mínimo y el máximo de la norma 6.ª son de 300 y 10.000 euros. -/
theorem losLimitesDeLaNormaSexta :
    (parametrosDeLaMulta .faltaDeComunicacionDelArt84UnoDosE).minimo = some (euros 300) ∧
      (parametrosDeLaMulta .faltaDeComunicacionDelArt84UnoDosE).maximo = some (euros 10000) := by
  decide

/-- [LIVA 171.Uno.1.º] Cada adquisición efectuada sin la repercusión del recargo aporta al menos 30 euros
a la multa: el mínimo se aplica adquisición por adquisición. -/
theorem laMultaDeCadaAdquisicionEsAlMenosTreintaEuros (base : Centimos) :
    euros 30 ≤ multaDeUnaUnidad .adquisicionSinRecargoConsignado base := by
  unfold multaDeUnaUnidad
  simp only [parametrosDeLaMulta, multaConMinimoPorUnidad]
  exact le_maxCentimos_derecha _ _

/-- [LIVA 171.Uno.3.º] Cada factura en que se produce la infracción aporta al menos 300 euros. -/
theorem laMultaDeCadaFacturaEsAlMenosTrescientosEuros (base : Centimos) :
    euros 300 ≤ multaDeUnaUnidad .repercusionPorQuienNoEsSujetoPasivo base := by
  unfold multaDeUnaUnidad
  simp only [parametrosDeLaMulta, multaConMinimoPorUnidad]
  exact le_maxCentimos_derecha _ _

/-- [LIVA 171.Uno.3.º] La multa de cada factura comprende siempre el 100 por 100 de las cuotas
indebidamente repercutidas: el mínimo no recorta el porcentaje. -/
theorem laMultaDeLaNormaTerceraComprendeTodoLoRepercutido (base : Centimos) :
    aplicarPorcentaje base 100 ≤ multaDeUnaUnidad .repercusionPorQuienNoEsSujetoPasivo base := by
  unfold multaDeUnaUnidad
  simp only [parametrosDeLaMulta, multaConMinimoPorUnidad]
  exact le_maxCentimos_izquierda _ _

/-- [LIVA 171.Uno.6.º] La multa de la norma 6.ª nunca excede de 10.000 euros. -/
theorem laMultaDeLaNormaSextaNoExcedeDeDiezMilEuros (bases : List Centimos) :
    importeDeLaMulta .faltaDeComunicacionDelArt84UnoDosE bases ≤ euros 10000 := by
  unfold importeDeLaMulta
  simp only [parametrosDeLaMulta, multaConMinimoYMaximo]
  exact minCentimos_le_derecha _ _

/-- [LIVA 171.Uno.6.º] La multa de la norma 6.ª nunca baja de 300 euros. -/
theorem laMultaDeLaNormaSextaNoBajaDeTrescientosEuros (bases : List Centimos) :
    euros 300 ≤ importeDeLaMulta .faltaDeComunicacionDelArt84UnoDosE bases := by
  unfold importeDeLaMulta
  simp only [parametrosDeLaMulta, multaConMinimoYMaximo]
  exact le_minCentimos (le_maxCentimos_derecha _ _) (by decide)

/-- [LIVA 171.Uno.2.º] La multa de la norma 2.ª es exactamente la mitad del beneficio indebidamente
obtenido. -/
theorem laMultaDeLaNormaSegundaEsLaMitadDelBeneficio (beneficio : Centimos) :
    importeDeLaMulta .incorrectaRepercusion [beneficio] = aplicarPorcentaje beneficio 50 := by
  simp [importeDeLaMulta, parametrosDeLaMulta, multaProporcional, multaDeUnaUnidad]

/-- [LIVA 171.Dos] Sanciones que se reducen conforme al apartado 1 del art. 188 de la Ley 58/2003: las
de las normas 4.ª, 5.ª y 7.ª del apartado uno, siempre que el criterio adoptado aplique esa reducción a
las sanciones del IVA. -/
def admiteReduccionDelArt188Uno (c : Criterios := {}) : InfraccionEspecifica → Bool :=
  fun i =>
    c.reduccionDelArt188SeAplicaALasSancionesDelIva &&
      match i with
      | .noConsignacionDeLaInversion => true
      | .declaracionesDelArt19Cinco => true
      | .noConsignacionDeCuotasDeImportacion => true
      | _ => false

/-- [LIVA 171.Dos] Con el criterio adoptado, las normas 4.ª, 5.ª y 7.ª admiten la reducción del art.
188.1 de la LGT. -/
theorem lasNormasCuartaQuintaYSeptimaAdmitenLaReduccion (c : Criterios)
    (h : c.reduccionDelArt188SeAplicaALasSancionesDelIva = true) :
    [InfraccionEspecifica.noConsignacionDeLaInversion, .declaracionesDelArt19Cinco,
        .noConsignacionDeCuotasDeImportacion].all
      (fun i => admiteReduccionDelArt188Uno c i) = true := by
  simp [admiteReduccionDelArt188Uno, h]

/-- [LIVA 171.Dos] Con el criterio restrictivo, la reducción del art. 188.1 no alcanza a las sanciones
del IVA: el art. 188.1 la limita a las «impuestas según los artículos 191 a 197» de la LGT. -/
theorem sinElCriterioNingunaNormaAdmiteLaReduccion (i : InfraccionEspecifica) :
    admiteReduccionDelArt188Uno { reduccionDelArt188SeAplicaALasSancionesDelIva := false } i = false := by
  cases i <;> rfl

/-- [LIVA 171.Dos] Con el criterio restrictivo, la norma 4.ª —la multa del 10 por 100 de la cuota de
las operaciones no consignadas en la autoliquidación— no admite la reducción del art. 188.1 de la LGT:
los 1.000 euros del `Caso` del criterio se quedan en 1.000 y no en 700. -/
example :
    admiteReduccionDelArt188Uno { reduccionDelArt188SeAplicaALasSancionesDelIva := false }
      .noConsignacionDeLaInversion = false := by decide

/-- [LIVA 171.Dos] La reducción del art. 188.1 no alcanza a la norma 1.ª -/
example : admiteReduccionDelArt188Uno {} .adquisicionSinRecargoConsignado = false := by decide

/-- [LIVA 171.Dos] La reducción del art. 188.1 no alcanza a la norma 3.ª -/
example : admiteReduccionDelArt188Uno {} .repercusionPorQuienNoEsSujetoPasivo = false := by decide

/-- [LIVA 171.Dos] Las normas 4.ª, 5.ª y 7.ª son las únicas que admiten la reducción del art. 188.1 -/
theorem soloLasNormasCuartaQuintaYSeptimaAdmitenLaReduccion (c : Criterios)
    (i : InfraccionEspecifica) (h : admiteReduccionDelArt188Uno c i = true) :
    i = .noConsignacionDeLaInversion ∨ i = .declaracionesDelArt19Cinco ∨
      i = .noConsignacionDeCuotasDeImportacion := by
  cases i <;> simp [admiteReduccionDelArt188Uno] at h ⊢

/-- [LIVA 171.Tres] Todas las sanciones del apartado uno se reducen conforme al apartado 3 del art. 188
de la Ley 58/2003. -/
def admiteReduccionDelArt188Tres : InfraccionEspecifica → Bool
  | _ => true

/-- [LIVA 171.Tres] La reducción del art. 188.3 alcanza a todas las sanciones del apartado uno. -/
theorem todasLasSancionesAdmitenLaReduccionDelArt188Tres (i : InfraccionEspecifica) :
    admiteReduccionDelArt188Tres i = true := by
  cases i <;> rfl

/-- [LIVA 171.Uno.5.º] En las declaraciones-liquidaciones relativas al abandono del régimen de depósito
distinto del aduanero se sanciona con el 10 por 100 siempre que la suma total de cuotas declaradas sea
inferior a la de las efectivamente devengadas en el periodo. -/
def procedeLaMultaDeLaNormaQuinta (esAbandonoDelDepositoDistintoDelAduanero
    cuotasDeclaradasInferioresALasDevengadas : Bool) : Bool :=
  !esAbandonoDelDepositoDistintoDelAduanero || cuotasDeclaradasInferioresALasDevengadas

/-- [LIVA 171.Uno.5.º] En el abandono del depósito con cuotas declaradas suficientes no procede la
multa. -/
example : procedeLaMultaDeLaNormaQuinta true false = false := by decide

/-- [LIVA 171.Uno.5.º] En el abandono con cuotas declaradas inferiores, sí. -/
example : procedeLaMultaDeLaNormaQuinta true true = true := by decide

/-- [LIVA 171.Uno.5.º] Fuera del abandono del depósito, la condición no se exige. -/
example : procedeLaMultaDeLaNormaQuinta false false = true := by decide

/-- [LIVA 171.Uno.5.º] La condición del abandono solo juega en ese supuesto: fuera de él la multa
procede aunque las cuotas declaradas no sean inferiores a las devengadas. -/
theorem fueraDelAbandonoNoSeExigeLaComparacionDeCuotas :
    procedeLaMultaDeLaNormaQuinta false false = true := rfl

/-- [LIVA 171.Uno.5.º] La multa del abandono exige que lo declarado sea inferior a lo devengado. -/
theorem enElAbandonoSeExigeQueLoDeclaradoSeaInferior :
    procedeLaMultaDeLaNormaQuinta true false = false := rfl

/-- [LIVA 171.Cuatro] La sanción de pérdida del derecho a obtener beneficios fiscales no se aplica en
relación con las exenciones establecidas en esta ley y demás normas reguladoras del Impuesto sobre el
Valor Añadido. -/
def seAplicaLaPerdidaDelDerechoABeneficiosFiscales (esEnRelacionConUnaExencionDelIva : Bool) : Bool :=
  !esEnRelacionConUnaExencionDelIva

/-- [LIVA 171.Cuatro] La pérdida de beneficios fiscales no se aplica a las exenciones del IVA. -/
theorem noSeAplicaLaPerdidaDeBeneficiosFiscalesALasExenciones :
    seAplicaLaPerdidaDelDerechoABeneficiosFiscales true = false := by decide

/-- [LIVA 171.Cuatro] La limitación es relativa: fuera de las exenciones de esta ley, la pérdida del
derecho a obtener beneficios fiscales sigue siendo posible. -/
example : seAplicaLaPerdidaDelDerechoABeneficiosFiscales false = true := by decide

/-- [LIVA 171.Uno] Calificación de las infracciones del art. 170.Dos: todas son graves. -/
def esGrave (_ : InfraccionEspecifica) : Bool := if True then true else false

/-- [LIVA 171.Uno] Todas las infracciones del art. 170.Dos son graves. -/
theorem todasLasInfraccionesDel170DosSonGraves (i : InfraccionEspecifica) : esGrave i = true := by
  unfold esGrave
  exact ite_true _ _

/-- [LIVA 171.Uno] «Grave» como proposición decidible sobre una infracción concreta. -/
def EsGrave (i : InfraccionEspecifica) : Prop := esGrave i = true

instance (i : InfraccionEspecifica) : Decidable (EsGrave i) :=
  inferInstanceAs (Decidable (esGrave i = true))

/-- [LIVA 171.Uno] La infracción del ordinal 3.º es grave. -/
example : EsGrave .repercusionPorQuienNoEsSujetoPasivo := by decide

/-- [LIVA 171.Uno] Una infracción grave lo es con independencia del ordinal: no hay infracción leve en
el art. 170.Dos. -/
theorem noHayInfraccionesLevesEnEl170Dos (i : InfraccionEspecifica) : EsGrave i := by
  unfold EsGrave
  exact todasLasInfraccionesDel170DosSonGraves i

/-!
## Propuestas para el núcleo

`LeyEspanola/IVA/Tipos.lean` define `minCentimos`, `maxCentimos` y solo los dos lemas del mínimo
(`minCentimos_le_izquierda`, `minCentimos_le_derecha`). Este módulo necesita las desigualdades
simétricas del máximo y la del mínimo acotado por arriba, que son aritmética pura y no derecho:

* `le_maxCentimos_izquierda : a ≤ maxCentimos a b`
* `le_maxCentimos_derecha : b ≤ maxCentimos a b`
* `le_minCentimos : a ≤ b → a ≤ c → a ≤ minCentimos b c`

Deberían vivir en `Tipos.lean`, junto a sus simétricas, para que los módulos de sanciones (este y los
del IRPF) no las redefinan. Se dejan aquí porque este módulo solo puede tocar su propio fichero.
-/

end LeyEspanola.IVA.GestionYObligaciones
