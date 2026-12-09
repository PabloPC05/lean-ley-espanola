/-
  GENERADO por `scripts/remisiones.py lean --ley IRPF` a partir de `fuentes/remisiones/IRPF.tsv`
  (registro revisado). No editar a mano: se corrige el TSV y se regenera.
-/

/-!
# Remisiones y menciones del IRPF a normas externas

Proyección tipada de `fuentes/remisiones/IRPF.tsv`: las citas de la Ley 35/2006 a normas distintas
de ella misma, con el precepto que las hace, el tipo de norma, la clase y el fragmento del texto.

La columna `clase` separa dos cosas que el texto mezcla: la remisión —la norma citada aporta la
regla que el precepto aplica, sea el desarrollo reglamentario, el régimen, el límite, el
procedimiento o la definición legal de la que se parte— y la mención —la cita solo nombra una
ayuda, una entidad, un instrumento o una condición de hecho, o la norma resulta modificada,
derogada o excluida sin que el precepto le encomiende regla alguna—. Toda mención lleva su motivo.

Las listas son datos comprobables con `decide`: qué artículos remiten al reglamento, cuántas citas
son remisiones y cuántas menciones, por qué se menciona cada norma que solo se menciona.
-/

namespace LeyEspanola.IRPF.Remisiones

-- La lista del registro es larga: el `decide` de los teoremas del mapa necesita más recursión.
set_option maxRecDepth 100000

/-- Tipo de norma a la que remite o que menciona un precepto. -/
inductive Tipo where
  | ley
  | leyOrganica
  | leyTributaria
  | textoRefundido
  | leyPresupuestos
  | leyAutonomica
  | reglamentoEjecutivo
  | tratado
  | normaComunitaria
  | normaConcreta
  | constitucion
  deriving Repr, DecidableEq

/-- Qué hace el precepto con la norma citada. -/
inductive Clase where
  /-- La norma citada aporta la regla que el precepto aplica. -/
  | remision
  /-- La cita solo nombra o identifica algo, o la norma se modifica, deroga o excluye. -/
  | mencion
  deriving Repr, DecidableEq

/-- Por qué se menciona una norma que no aporta ninguna regla. -/
inductive Motivo where
  /-- Identifica la ayuda, la exención o el beneficio. -/
  | ayuda
  /-- Identifica el sujeto o la entidad. -/
  | sujeto
  /-- Identifica el instrumento o el producto. -/
  | instrumento
  /-- Es una condición de hecho (un convenio suscrito, un visado, una zona declarada). -/
  | condicionDeHecho
  /-- La disposición modifica o deroga la otra ley. -/
  | modificaOtraLey
  /-- Fija un plazo o una fecha por referencia a la entrada en vigor de otra ley. -/
  | plazoDeOtraLey
  /-- Excluye la aplicación de otra norma. -/
  | excluyeOtraNorma
  /-- Identifica la habilitación o el reparto competencial. -/
  | habilitacion
  /-- Nombra otra ley de paso, sin regla. -/
  | mencionDePaso
  deriving Repr, DecidableEq

/-- Tipo de disposición de la parte final de la ley. -/
inductive TipoDisposicion where
  /-- Disposición adicional. -/
  | adicional
  /-- Disposición transitoria. -/
  | transitoria
  /-- Disposición derogatoria. -/
  | derogatoria
  /-- Disposición final. -/
  | final
  deriving Repr, DecidableEq

/-- Lugar citable: un artículo («5», «81bis») o una disposición (DA 1.ª, DT 4.ª, DD 2.ª, DF 5.ª). -/
inductive Lugar where
  | articulo (clave : String)
  | disposicion (tipo : TipoDisposicion) (n : Nat)
  deriving Repr, DecidableEq

/-- ¿Es el lugar una disposición derogatoria? -/
def Lugar.esDerogatoria : Lugar → Bool
  | .disposicion .derogatoria _ => true
  | _ => false

/-- Apartado citable. -/
structure Cita where
  lugar : Lugar
  apartado : Option Nat
  deriving Repr, DecidableEq

/-- Una cita de la ley a una norma externa, con la clase que le da el registro revisado. -/
structure Remision where
  precepto : Cita
  tipo : Tipo
  clase : Clase
  /-- Motivo de la mención; `none` en las remisiones. -/
  motivo : Option Motivo
  /-- Palabras del texto que contienen la cita. -/
  fragmento : String
  /-- Identificador BOE de la norma que hoy la desarrolla, si está en `fuentes/es/`. -/
  vigente : Option String
  /-- Aclaración del registro; en las menciones, el motivo por escrito. -/
  nota : String
  deriving Repr

/-- Todas las citas del registro revisado, en el orden del texto. -/
def todas : List Remision := [
  -- cita LIRPF 3.1
  { precepto := ⟨.articulo "3", some 1⟩, tipo := .leyOrganica,
    clase := .remision, motivo := none,
    fragmento := "El Impuesto sobre la Renta de las Personas Físicas es un impuesto cedido parcialmente, en los términos establecidos en la Ley Orgánica 8/1980, de 22 de septiembre, de Financiación de las Comunidades Autónomas, y en las normas reguladoras de la cesión de tributos del Estado a las Comunidades Autónomas.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 3.2
  { precepto := ⟨.articulo "3", some 2⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "El alcance de las competencias normativas de las Comunidades Autónomas en el Impuesto sobre la Renta de las Personas Físicas será el previsto en el artículo 46 de la Ley 22/2009, por la que se regula el sistema de financiación de las Comunidades Autónomas de régimen común y Ciudades con Estatuto de Autonomía.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 5 la Constitución, art. 96 (tratados) o art. 134.7 (escala y tipos por ley)
  { precepto := ⟨.articulo "5", none⟩, tipo := .constitucion,
    clase := .remision, motivo := none,
    fragmento := "o establecido en esta Ley se entenderá sin perjuicio de lo dispuesto en los tratados y convenios internacionales que hayan pasado a formar parte del ordenamiento interno, de conformidad con el artículo 96 de la Constitución Española.",
    vigente := none,
    nota := "la Constitución, art. 96 (tratados) o art. 134.7 (escala y tipos por ley)" },
  -- cita LIRPF 7 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "7", none⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "Se considerará cumplido este requisito cuando el país o territorio en el que se realicen los trabajos tenga suscrito con España un convenio para evitar la doble imposición internacional que contenga cláusula de intercambio de información.",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "en la que preste sus servicios, deberán cumplirse los requisitos previstos en el apartado 5 del artículo 16 del texto refundido de la Ley del Impuesto sobre Sociedades, aprobado por el Real Decreto Legislativo 4/2004, de 5 de marzo. 2.º Que en el",
    vigente := none,
    nota := "" },
  -- cita LIRPF 7 Mención: identifica la ayuda, la exención o el beneficio.
  { precepto := ⟨.articulo "7", none⟩, tipo := .leyOrganica,
    clase := .mencion, motivo := some .ayuda,
    fragmento := "el acogimiento en la ejecución de la medida judicial de convivencia del menor con persona o familia previsto en la Ley Orgánica 5/2000, de 12 de enero, reguladora de la responsabilidad penal de los menores. Igualmente estarán exentas las ayudas",
    vigente := none,
    nota := "Mención: identifica la ayuda, la exención o el beneficio." },
  -- cita LIRPF 7 Mención: identifica la ayuda, la exención o el beneficio.
  { precepto := ⟨.articulo "7", none⟩, tipo := .leyOrganica,
    clase := .mencion, motivo := some .ayuda,
    fragmento := "de ayudas y asistencia a las víctimas de delitos violentos y contra la libertad sexual, y las ayudas previstas en la Ley Orgánica 1/2004, de 28 de diciembre, de Medidas de Protección Integral contra la Violencia de Género, y demás ayudas públicas",
    vigente := none,
    nota := "Mención: identifica la ayuda, la exención o el beneficio." },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "tanto en España como en el extranjero, en todos los niveles y grados del sistema educativo, en los términos que reglamentariamente se establezcan. Asimismo estarán exentas, en los términos que reglamentariamente se establezcan, las becas públicas y",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "educativo, en los términos que reglamentariamente se establezcan. Asimismo estarán exentas, en los términos que reglamentariamente se establezcan, las becas públicas y las concedidas por las entidades sin fines lucrativos y fundaciones bancarias",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "l) Los premios literarios, artísticos o científicos relevantes, con las condiciones que reglamentariamente se determinen, así como los premios «Príncipe de Asturias», en sus distintas modalidades, otorgados por la Fundación Príncipe de Asturias.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "m) Las ayudas de contenido económico a los deportistas de alto nivel ajustadas a los programas de preparación establecidos por el Consejo Superior de Deportes con las federaciones deportivas españolas o con el Comité Olímpico Español, en las condiciones que se determinen reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "o) Las gratificaciones extraordinarias satisfechas por el Estado español por la participación en misiones internacionales de paz o humanitarias, en los términos que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "o entidad no residente en España o un establecimiento permanente radicado en el extranjero en las condiciones que reglamentariamente se establezcan. En particular, cuando la entidad destinataria de los trabajos esté vinculada con la entidad empleadora",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá establecerse el procedimiento para calcular el importe diario exento.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Esta exención será incompatible, para los contribuyentes destinados en el extranjero, con el régimen de excesos excluidos de tributación previsto en el reglamento de este impuesto, cualquiera que sea su importe.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 7
  { precepto := ⟨.articulo "7", none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de acuerdo con los procedimientos previstos en el Real Decreto 429/1993, de 26 de marzo, por el que se regula el Reglamento de los procedimientos de las Administraciones públicas en materia de responsabilidad patrimonial. r) Las prestaciones",
    vigente := none,
    nota := "" },
  -- cita LIRPF 8.3 Mención: identifica el sujeto o la entidad. la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "8", some 3⟩, tipo := .leyTributaria,
    clase := .mencion, motivo := some .sujeto,
    fragmento := "No tendrán la consideración de contribuyente las sociedades civiles no sujetas al Impuesto sobre Sociedades, herencias yacentes, comunidades de bienes y demás entidades a que se refiere el artículo 35.4 de la Ley 58/2003, de 17 de diciembre, General Tributaria.",
    vigente := none,
    nota := "Mención: identifica el sujeto o la entidad. la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 9.2 un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "9", some 2⟩, tipo := .tratado,
    clase := .remision, motivo := none,
    fragmento := "en el apartado 1 del artículo 10 de esta Ley y no proceda la aplicación de normas específicas derivadas de los tratados internacionales en los que España sea",
    vigente := none,
    nota := "un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 14.1
  { precepto := ⟨.articulo "14", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "b) Los rendimientos de actividades económicas se imputarán conforme a lo dispuesto en la normativa reguladora del Impuesto sobre Sociedades, sin perjuicio de las especialidades que reglamentariamente puedan establecerse.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 14.2
  { precepto := ⟨.articulo "14", some 2⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "2.º Que, encontrándose el deudor en situación de concurso, adquiera eficacia el convenio en el que se acuerde una quita en el importe del crédito conforme a lo dispuesto en el artículo 133 de la Ley 22/2003, de 9 de julio, Concursal, en cuyo caso la pérdida se computará por la cuantía de la quita.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 14.3
  { precepto := ⟨.articulo "14", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "correspondiente al último período impositivo que deba declararse por este impuesto, en las condiciones que se fijen reglamentariamente, practicándose, en su caso, autoliquidación complementaria, sin sanción ni intereses de demora ni recargo alguno.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 16.2
  { precepto := ⟨.articulo "16", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "b) Estimación objetiva de rendimientos para determinadas actividades económicas, en los términos que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 16.3 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "16", some 3⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "El método de estimación indirecta se aplicará de conformidad con lo dispuesto en la Ley 58/2003, de 17 de diciembre, General Tributaria.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 17.1 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "17", some 1⟩, tipo := .textoRefundido,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "e) Las contribuciones o aportaciones satisfechas por los promotores de planes de pensiones previstos en el texto refundido de la Ley de regulación de los planes y fondos de pensiones, aprobado por el Real Decreto Legislativo 1/2002, de 29 de",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 17.1
  { precepto := ⟨.articulo "17", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "para hacer frente a los compromisos por pensiones en los términos previstos por la disposición adicional primera del texto refundido de la Ley de regulación de los planes y fondos de pensiones, y en su normativa de desarrollo, cuando aquellas sean imputadas a",
    vigente := none,
    nota := "" },
  -- cita LIRPF 17.1 Mención: identifica el sujeto o la entidad.
  { precepto := ⟨.articulo "17", some 1⟩, tipo := .normaComunitaria,
    clase := .mencion, motivo := some .sujeto,
    fragmento := "aprobado por el Real Decreto Legislativo 1/2002, de 29 de noviembre, o por las empresas promotoras previstas en la Directiva 2003/41/CE del Parlamento Europeo y del Consejo, de 3 de junio de 2003, relativa a las actividades y la supervisión de",
    vigente := none,
    nota := "Mención: identifica el sujeto o la entidad." },
  -- cita LIRPF 17.1
  { precepto := ⟨.articulo "17", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) Las dietas y asignaciones para gastos de viaje, excepto los de locomoción y los normales de manutención y estancia en establecimientos de hostelería con los límites que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 17.2
  { precepto := ⟨.articulo "17", some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "compromisos por pensiones asumidos por las empresas, en los términos previstos en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, y en su normativa de desarrollo, en la medida en que su cuantía",
    vigente := none,
    nota := "" },
  -- cita LIRPF 18.2
  { precepto := ⟨.articulo "18", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "a) de esta Ley que tengan un período de generación superior a dos años, así como aquellos que se califiquen reglamentariamente como obtenidos de forma notoriamente irregular en el tiempo, cuando, en ambos casos, sin perjuicio de lo dispuesto en el párrafo siguiente, se imputen en un único período impositivo.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 18.2
  { precepto := ⟨.articulo "18", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En caso de que estos rendimientos se cobren de forma fraccionada, el cómputo del período de generación deberá tener en cuenta el número de años de fraccionamiento, en los términos que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 19.2
  { precepto := ⟨.articulo "19", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) Las cuotas satisfechas a sindicatos y colegios profesionales, cuando la colegiación tenga carácter obligatorio, en la parte que corresponda a los fines esenciales de estas instituciones, y con el límite que reglamentariamente se establezca.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 19.2
  { precepto := ⟨.articulo "19", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "un puesto de trabajo que exija el traslado de su residencia habitual a un nuevo municipio, en las condiciones que reglamentariamente se determinen, se incrementará dicha cuantía, en el periodo impositivo en el que se produzca el cambio de residencia y",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 23.1
  { precepto := ⟨.articulo "23", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "3.º Los saldos de dudoso cobro en las condiciones que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 23.1
  { precepto := ⟨.articulo "23", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "b) Las cantidades destinadas a la amortización del inmueble y de los demás bienes cedidos con éste, siempre que respondan a su depreciación efectiva, en las condiciones que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 23.1
  { precepto := ⟨.articulo "23", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En el supuesto de rendimientos derivados de la titularidad de un derecho o facultad de uso o disfrute, será igualmente deducible en concepto de depreciación, con el límite de los rendimientos íntegros, la parte proporcional del valor de adquisición satisfecho, en las condiciones que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 23.2 Mención: condición de hecho.
  { precepto := ⟨.articulo "23", some 2⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "de la vivienda arrendada y del edificio en que se ubique previsto en la disposición adicional segunda del Real Decreto-ley 7/2019, de 1 de marzo, de medidas urgentes en materia de vivienda y alquiler o valor aplicable, todo ello de acuerdo con la",
    vigente := none,
    nota := "Mención: condición de hecho." },
  -- cita LIRPF 23.2
  { precepto := ⟨.articulo "23", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) En un 60 por ciento cuando la vivienda hubiera sido objeto de una actuación de rehabilitación en los términos previstos en el apartado 1 del artículo 41 del Reglamento del Impuesto que hubiera finalizado en los dos años anteriores a la fecha de la celebración del contrato de arrendamiento.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 23.3
  { precepto := ⟨.articulo "23", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los rendimientos netos con un período de generación superior a dos años, así como los que se califiquen reglamentariamente como obtenidos de forma notoriamente irregular en el tiempo, se reducirán en un 30 por ciento, cuando, en ambos casos, se imputen en un único período impositivo.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 25.3
  { precepto := ⟨.articulo "25", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "2.º) y 3.º) anteriores, incrementado en la rentabilidad obtenida hasta la constitución de la renta, en la forma que reglamentariamente se determine. Cuando las rentas hayan sido adquiridas por donación o cualquier otro negocio jurídico a título gratuito",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 25.3
  { precepto := ⟨.articulo "25", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No obstante lo previsto en el párrafo anterior, en los términos que reglamentariamente se establezcan, las prestaciones por jubilación e invalidez percibidas en forma de renta por los beneficiarios de contratos de seguro de vida o invalidez, distintos de los establecidos en el artículo 17.2.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 26.1 Mención: identifica el sujeto o la entidad.
  { precepto := ⟨.articulo "26", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .sujeto,
    fragmento := "las empresas de servicios de inversión, entidades de crédito u otras entidades financieras que, de acuerdo con la Ley 24/1988, de 28 de julio, del Mercado de Valores, tengan por finalidad retribuir la prestación derivada de la realización por",
    vigente := none,
    nota := "Mención: identifica el sujeto o la entidad." },
  -- cita LIRPF 26.2
  { precepto := ⟨.articulo "26", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "en el apartado 4 del artículo 25 de esta Ley con un período de generación superior a dos años o que se califiquen reglamentariamente como obtenidos de forma notoriamente irregular en el tiempo, se reducirán en un 30 por ciento, cuando, en ambos casos,",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 27.1
  { precepto := ⟨.articulo "27", some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "como alternativa al citado régimen especial conforme a lo previsto en la disposición adicional decimoquinta de la Ley 30/1995, de 8 de noviembre, de ordenación y supervisión de los seguros",
    vigente := none,
    nota := "" },
  -- cita LIRPF 28.1
  { precepto := ⟨.articulo "28", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "A efectos de lo dispuesto en el artículo 108 del texto refundido de la Ley del Impuesto sobre Sociedades, para determinar el importe neto de la cifra de negocios se tendrá en cuenta el conjunto de actividades económicas ejercidas por el contribuyente.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 29.2
  { precepto := ⟨.articulo "29", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se determinarán las condiciones en que, no obstante su utilización para necesidades privadas de forma accesoria y notoriamente irrelevante, determinados elementos patrimoniales puedan considerarse afectos a una actividad económica.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 30.1
  { precepto := ⟨.articulo "30", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "no supere los 600.000 euros en el año inmediato anterior, salvo que renuncie a su aplicación, en los términos que reglamentariamente se establezcan. En los supuestos de renuncia o exclusión de la modalidad simplificada del método de estimación",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 30.1
  { precepto := ⟨.articulo "30", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En los supuestos de renuncia o exclusión de la modalidad simplificada del método de estimación directa, el contribuyente determinará el rendimiento neto de todas sus actividades económicas por la modalidad normal de este método durante los tres años siguientes, en las condiciones que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 30.2 Mención: nombra otra ley de pasada.
  { precepto := ⟨.articulo "30", some 2⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .mencionDePaso,
    fragmento := "cuando, a efectos de dar cumplimiento a la obligación prevista en la disposición adicional decimoquinta de la Ley 30/1995, de 8 de noviembre, de ordenación y supervisión de los seguros privados, actúen como alternativas al régimen especial",
    vigente := none,
    nota := "Mención: nombra otra ley de pasada." },
  -- cita LIRPF 30.2
  { precepto := ⟨.articulo "30", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "4.ª Reglamentariamente podrán establecerse reglas especiales para la cuantificación de determinados gastos deducibles en el caso de empresarios y profesionales en estimación directa simplificada, incluidos los de difícil justificación.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 30.2
  { precepto := ⟨.articulo "30", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "y hostelería y se abonen utilizando cualquier medio electrónico de pago, con los límites cuantitativos establecidos reglamentariamente para las dietas y asignaciones para gastos normales de manutención de los",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de estimación objetiva de rendimientos para determinadas actividades económicas se aplicará, en los términos que reglamentariamente se establezcan, con arreglo a las siguientes normas: 1.ª Los contribuyentes que reúnan las circunstancias previstas en",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "este método determinarán sus rendimientos conforme al mismo, salvo que renuncien a su aplicación, en los términos que reglamentariamente se establezcan. 2.ª El método de estimación objetiva se aplicará conjuntamente con los regímenes especiales",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "2.ª El método de estimación objetiva se aplicará conjuntamente con los regímenes especiales establecidos en el Impuesto sobre el Valor Añadido o en el Impuesto General Indirecto Canario, cuando así se determine reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "3.ª Este método no podrá aplicarse por los contribuyentes cuando concurra cualquiera de las siguientes circunstancias, en las condiciones que se establezcan reglamentariamente: a) Que determinen el rendimiento neto de alguna actividad económica por el método de estimación directa.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "A estos efectos se computará la totalidad de las operaciones con independencia de que exista o no obligación de expedir factura de acuerdo con lo dispuesto en el Reglamento por el que se regulan las obligaciones de facturación, aprobado por el Real Decreto 1619/2012, de 30 de noviembre.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de las compras, la superficie de las explotaciones o los activos fijos utilizados, con los límites que se determinen reglamentariamente para el conjunto de actividades desarrolladas por el contribuyente y, en su caso, por el cónyuge, descendientes y",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 31.1
  { precepto := ⟨.articulo "31", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "5.ª En los supuestos de renuncia o exclusión de la estimación objetiva, el contribuyente determinará el rendimiento neto de todas sus actividades económicas por el método de estimación directa durante los tres años siguientes, en las condiciones que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 32.1
  { precepto := ⟨.articulo "32", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los rendimientos netos con un período de generación superior a dos años, así como aquéllos que se califiquen reglamentariamente como obtenidos de forma notoriamente irregular en el tiempo, se reducirán en un 30 por ciento, cuando, en ambos casos, se imputen en un único período impositivo.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 32.2
  { precepto := ⟨.articulo "32", some 2⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "servicios deben efectuarse a una única persona, física o jurídica, no vinculada en los términos del artículo 18 de la Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades, o que el contribuyente tenga la consideración de trabajador",
    vigente := none,
    nota := "" },
  -- cita LIRPF 32.2
  { precepto := ⟨.articulo "32", some 2⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "de trabajador autónomo económicamente dependiente conforme a lo dispuesto en el Capítulo III del Título II de la Ley 20/2007, de 11 de julio, del Estatuto del trabajo autónomo y el cliente del que dependa económicamente no sea una entidad",
    vigente := none,
    nota := "" },
  -- cita LIRPF 32.2
  { precepto := ⟨.articulo "32", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "2.º Para la aplicación de la reducción prevista en el número 1.º de este apartado será necesario el cumplimiento de los requisitos que se establezcan reglamentariamente, y en particular los siguientes: a) El rendimiento neto de la actividad económica deberá determinarse con arreglo al método de estimación directa.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 32.2
  { precepto := ⟨.articulo "32", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) Deberán cumplirse durante el período impositivo todas las obligaciones formales y de información, control y verificación que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 35.1
  { precepto := ⟨.articulo "35", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En las condiciones que reglamentariamente se determinen, este valor se minorará en el importe de las amortizaciones.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 37.1 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "37", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "y, en particular, en sistemas multilaterales de negociación de valores previstos en el Capítulo I del Título X de la Ley 24/1988, de 28 de julio, del Mercado de Valores, en la fecha de la transmisión. A los efectos de determinar el valor de",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 37.1
  { precepto := ⟨.articulo "37", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "n) En las transmisiones de elementos patrimoniales afectos a actividades económicas, se considerará como valor de adquisición el valor contable, sin perjuicio de las especialidades que reglamentariamente puedan establecerse respecto a las amortizaciones que minoren dicho valor.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 38.1
  { precepto := ⟨.articulo "38", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Podrán excluirse de gravamen las ganancias patrimoniales obtenidas por la transmisión de la vivienda habitual del contribuyente, siempre que el importe total obtenido por la transmisión se reinvierta en la adquisición de una nueva vivienda habitual en las condiciones que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 38.2
  { precepto := ⟨.articulo "38", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "mismas se reinvierta en la adquisición de acciones o participaciones de las citadas entidades en las condiciones que reglamentariamente se determinen. Cuando el importe reinvertido sea inferior al total percibido en la transmisión, únicamente se excluirá",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 38.3
  { precepto := ⟨.articulo "38", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "se destine en el plazo de seis meses a constituir una renta vitalicia asegurada a su favor, en las condiciones que reglamentariamente se determinen. La cantidad máxima total que a tal efecto podrá destinarse a constituir rentas vitalicias será de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 41
  { precepto := ⟨.articulo "41", none⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "a valoración de las operaciones entre personas o entidades vinculadas se realizará por su valor normal de mercado, en los términos previstos en el artículo 16 del texto refundido de la Ley del Impuesto sobre Sociedades.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 42.3
  { precepto := ⟨.articulo "42", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "en comedores de empresa las fórmulas indirectas de prestación del servicio cuya cuantía no supere la cantidad que reglamentariamente se determine, con independencia de que el servicio se preste en el propio local del establecimiento de hostelería o",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 42.3
  { precepto := ⟨.articulo "42", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "la contratación, directa o indirectamente, de este servicio con terceros debidamente autorizados, en los términos que reglamentariamente se establezcan. c) Las primas o cuotas satisfechas a entidades aseguradoras para la cobertura de enfermedad, cuando se",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 42.3
  { precepto := ⟨.articulo "42", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "También tendrán la consideración de cantidades satisfechas a las entidades encargadas de prestar el citado servicio público, las fórmulas indirectas de pago que cumplan las condiciones que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 42.3
  { precepto := ⟨.articulo "42", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "fórmulas indirectas de pago que cumplan las condiciones que se establezcan reglamentariamente. f) En los términos que reglamentariamente se establezcan, la entrega a los trabajadores en activo, de forma gratuita o por precio inferior al normal de mercado,",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 43.1
  { precepto := ⟨.articulo "43", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "para hacer frente a los compromisos por pensiones en los términos previstos por la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones y su normativa de desarrollo. Igualmente por su importe, las",
    vigente := none,
    nota := "" },
  -- cita LIRPF 43.1
  { precepto := ⟨.articulo "43", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Se considerará precio ofertado al público el previsto en el artículo 60 del texto refundido de la Ley General para la Defensa de los Consumidores y Usuarios y otras leyes complementarias, aprobado por el Real Decreto Legislativo 1/2007, de 16 de noviembre, deduciendo los descuentos ordinarios o comunes.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 43.1
  { precepto := ⟨.articulo "43", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "La valoración resultante de lo previsto en el párrafo anterior se podrá reducir hasta en un 30 por ciento cuando se trate de vehículos considerados eficientes energéticamente, en los términos y condiciones que se determinen reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 43.1
  { precepto := ⟨.articulo "43", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En el caso de cesión del uso de vehículos considerados eficientes energéticamente, la valoración resultante se podrá reducir hasta en un 30 por ciento, en los términos y condiciones que se determinen reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 51.1
  { precepto := ⟨.articulo "51", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "d) Las contingencias cubiertas deberán ser las previstas en el artículo 8.6 del texto refundido de la Ley de regulación de los planes y fondos de pensiones, aprobado por el Real Decreto Legislativo 1/2002, de 29 de noviembre.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.2
  { precepto := ⟨.articulo "51", some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "mutualidades, en la parte que tenga por objeto la cobertura de las contingencias previstas en el artículo 8.6 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones siempre que no hayan tenido la consideración de gasto deducible para",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.2
  { precepto := ⟨.articulo "51", some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "mutualidades, en la parte que tenga por objeto la cobertura de las contingencias previstas en el artículo 8.6 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones. 3.º Las cantidades abonadas en virtud de contratos de seguro",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.2
  { precepto := ⟨.articulo "51", some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "de rendimientos del trabajo, cuando se efectúen de acuerdo con lo previsto en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, con inclusión del desempleo para los citados socios trabajadores.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.3
  { precepto := ⟨.articulo "51", some 3⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "No obstante, en el caso de fallecimiento, podrá generar derecho a prestaciones en los términos previstos en el texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por el Real Decreto Legislativo 1/2002, de 29 de noviembre.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.3
  { precepto := ⟨.articulo "51", some 3⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "b) Las contingencias cubiertas deberán ser, únicamente, las previstas en el artículo 8.6 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por el Real Decreto Legislativo 1/2002, de 29 de noviembre, y deberán tener como cobertura principal la de jubilación.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.3 Mención: excluye la aplicación de otra norma.
  { precepto := ⟨.articulo "51", some 3⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .excluyeOtraNorma,
    fragmento := "En dichos contratos no será de aplicación lo dispuesto en los artículos 97 y 99 de la Ley 50/1980, de 8 de octubre, de Contrato de Seguro.",
    vigente := none,
    nota := "Mención: excluye la aplicación de otra norma." },
  -- cita LIRPF 51.3
  { precepto := ⟨.articulo "51", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "e) Reglamentariamente se establecerán los requisitos y condiciones para la movilización de la provisión matemática a otro plan de previsión asegurado.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 51.4
  { precepto := ⟨.articulo "51", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "el número 1 del artículo 5 del Texto Refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por Real Decreto Legislativo 1/2002, de 29 de noviembre. b) La póliza dispondrá las primas que, en cumplimiento del plan de previsión",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.4
  { precepto := ⟨.articulo "51", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) Reglamentariamente se establecerán los requisitos y condiciones para la movilización de la provisión matemática a otro plan de previsión social empresarial.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 51.5
  { precepto := ⟨.articulo "51", some 5⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "de seguros colectivos de dependencia efectuados de acuerdo con lo previsto en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por el Real Decreto Legislativo 1/2002, de 29 de",
    vigente := none,
    nota := "" },
  -- cita LIRPF 51.5
  { precepto := ⟨.articulo "51", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se desarrollará lo previsto en este apartado.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 51.6
  { precepto := ⟨.articulo "51", some 6⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "que hubiesen sido imputadas por los promotores, no podrá exceder de las cantidades previstas en el artículo 5.3 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones. Las prestaciones percibidas tributarán en su integridad sin que en",
    vigente := none,
    nota := "" },
  -- cita LIRPF 52.1 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "52", some 1⟩, tipo := .textoRefundido,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "de aportaciones a los planes de pensiones sectoriales previstos en la letra a) del apartado 1 del artículo 67 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, realizadas por trabajadores por cuenta propia o autónomos que se",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 52.1 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "52", some 1⟩, tipo := .textoRefundido,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "de trabajadores por cuenta propia o autónomos previstos en la letra c) del apartado 1 del artículo 67 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones; o de aportaciones propias que el empresario individual o el",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 54.3
  { precepto := ⟨.articulo "54", some 3⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "Tratándose de aportaciones no dinerarias se tomará como importe de la aportación el que resulte de lo previsto en el artículo 18 de la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los incentivos fiscales al mecenazgo.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 54.5 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "54", some 5⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "La sanción impuesta de acuerdo con lo previsto en este apartado se reducirá conforme a lo dispuesto en el apartado 3 del artículo 188 de la Ley 58/2003, de 17 de diciembre, General Tributaria.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 54.5
  { precepto := ⟨.articulo "54", some 5⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "c) A los efectos de lo dispuesto en el apartado 5 del artículo 43 del texto refundido de la Ley del Impuesto sobre Sociedades, el trabajador titular del patrimonio protegido deberá comunicar al empleador que efectuó las aportaciones, las disposiciones que se hayan realizado en el período impositivo.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 56.3
  { precepto := ⟨.articulo "56", some 3⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "o disminuidos a efectos de cálculo del gravamen autonómico en los importes que, de acuerdo con lo establecido en la Ley 22/2009, por el que se regula el sistema de financiación de las Comunidades Autónomas de régimen común y Ciudades con Estatuto",
    vigente := none,
    nota := "" },
  -- cita LIRPF 60.3
  { precepto := ⟨.articulo "60", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "A los efectos de este Impuesto, tendrán la consideración de personas con discapacidad los contribuyentes que acrediten, en las condiciones que reglamentariamente se establezcan, un grado de discapacidad igual o superior al 33 por ciento.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 68.1
  { precepto := ⟨.articulo "68", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Limitada, Sociedad Anónima Laboral o Sociedad de Responsabilidad Limitada Laboral, en los términos previstos en el texto refundido de la Ley de Sociedades de Capital, aprobado por el Real Decreto Legislativo 1/2010, de 2 de julio, y en la Ley 44/2015, de 14",
    vigente := none,
    nota := "" },
  -- cita LIRPF 68.1 Mención: identifica la habilitación o el reparto competencial.
  { precepto := ⟨.articulo "68", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .habilitacion,
    fragmento := "practique una deducción establecida por la Comunidad Autónoma en el ejercicio de las competencias previstas en la Ley 22/2009, de 18 de diciembre, por la que se regula el sistema de financiación de las Comunidades Autónomas de régimen común y",
    vigente := none,
    nota := "Mención: identifica la habilitación o el reparto competencial." },
  -- cita LIRPF 68.1
  { precepto := ⟨.articulo "68", some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "Limitada Laboral, en los términos previstos en el texto refundido de la Ley de Sociedades de Capital, aprobado por el Real Decreto Legislativo 1/2010, de 2 de julio, y en la Ley 44/2015, de 14 de octubre, de Sociedades Laborales y Participadas, y no estar admitida a",
    vigente := none,
    nota := "" },
  -- cita LIRPF 68.2
  { precepto := ⟨.articulo "68", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "objetiva sólo les serán de aplicación los incentivos a que se refiere este apartado 2 cuando así se establezca reglamentariamente teniendo en cuenta las características y obligaciones formales del citado",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 68.3
  { precepto := ⟨.articulo "68", some 3⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "Los contribuyentes podrán aplicar, en este concepto: a) Las deducciones previstas en la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los incentivos fiscales al mecenazgo.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 68.3 Mención: nombra otra ley de pasada.
  { precepto := ⟨.articulo "68", some 3⟩, tipo := .leyOrganica,
    clase := .mencion, motivo := some .mencionDePaso,
    fragmento := "La base máxima de esta deducción será de 600 euros anuales y estará constituida por las cuotas de afiliación y aportaciones previstas en la letra a) del apartado Dos del artículo 2 de la Ley Orgánica 8/2007, de 4 de julio, sobre financiación de los partidos políticos.",
    vigente := none,
    nota := "Mención: nombra otra ley de pasada." },
  -- cita LIRPF 68.4
  { precepto := ⟨.articulo "68", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En ningún caso se aplicará esta deducción a las rentas siguientes: – Las procedentes de Instituciones de Inversión Colectiva, salvo cuando la totalidad de sus activos esté invertida en Ceuta o Melilla, en las condiciones que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 68.4
  { precepto := ⟨.articulo "68", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "c) Las que procedan del ejercicio de actividades económicas efectivamente realizadas, en las condiciones que reglamentariamente se determinen, en Ceuta o Melilla.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 68.4
  { precepto := ⟨.articulo "68", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "g) Los rendimientos del capital mobiliario procedentes del arrendamiento de bienes muebles, negocios o minas, en las condiciones que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 68.4
  { precepto := ⟨.articulo "68", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "A estos efectos deberán identificarse, en los términos que reglamentariamente se establezcan, las reservas procedentes de rentas a las que hubieran resultado de aplicación la bonificación establecida en el artículo 33 de la Ley del Impuesto sobre Sociedades.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 74.1 Mención: identifica la habilitación o el reparto competencial.
  { precepto := ⟨.articulo "74", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .habilitacion,
    fragmento := "liquidable general se le aplicarán los tipos de la escala autonómica del Impuesto que, conforme a lo previsto en la Ley 22/2009, por el que se regula el sistema de financiación de las Comunidades Autónomas de régimen común y Ciudades con Estatuto",
    vigente := none,
    nota := "Mención: identifica la habilitación o el reparto competencial." },
  -- cita LIRPF 77.1 Mención: identifica la habilitación o el reparto competencial.
  { precepto := ⟨.articulo "77", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .habilitacion,
    fragmento := "importe de las deducciones establecidas por la Comunidad Autónoma en el ejercicio de las competencias previstas en la Ley 22/2009, de 18 de diciembre, por la que se regula el sistema de financiación de las Comunidades Autónomas de régimen común y",
    vigente := none,
    nota := "Mención: identifica la habilitación o el reparto competencial." },
  -- cita LIRPF 81.3 Mención: identifica la ayuda, la exención o el beneficio.
  { precepto := ⟨.articulo "81", some 3⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .ayuda,
    fragmento := "ninguno de los progenitores en relación con dicho descendiente el complemento de ayuda para la infancia previsto en la Ley 19/2021, de 20 de diciembre, por la que se establece el ingreso mínimo vital. Cuando tenga derecho a la deducción en relación",
    vigente := none,
    nota := "Mención: identifica la ayuda, la exención o el beneficio." },
  -- cita LIRPF 81.5
  { precepto := ⟨.articulo "81", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se regularán el procedimiento y las condiciones para tener derecho a la práctica de esta deducción, los supuestos en que se pueda solicitar de forma anticipada su abono y las obligaciones de información a cumplir por las guarderías o centros infantiles.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 81bis.1 Mención: condición de hecho.
  { precepto := ⟨.articulo "81bis", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "Por ser un ascendiente, o un hermano huérfano de padre y madre, que forme parte de una familia numerosa conforme a la Ley 40/2003, de 18 de noviembre, de Protección a las Familias Numerosas, o por ser un ascendiente separado legalmente, o sin",
    vigente := none,
    nota := "Mención: condición de hecho." },
  -- cita LIRPF 81bis.4
  { precepto := ⟨.articulo "81bis", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se regularán el procedimiento y las condiciones para tener derecho a la práctica de estas deducciones, así como los supuestos en que se pueda solicitar de forma anticipada su abono.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 81bis.4
  { precepto := ⟨.articulo "81bis", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Asimismo, reglamentariamente se podrán determinar los supuestos de cesión del derecho a la deducción a otro contribuyente que tenga derecho a su aplicación respecto de un mismo descendiente, ascendiente o familia numerosa.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 89.1 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "89", some 1⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "de rentas obtenga rentas de fuente extranjera que procedan de un país con el que España no tenga suscrito un convenio para evitar la doble imposición con cláusula de intercambio de información, no se computarán las rentas negativas que excedan de las positivas",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 89.1
  { precepto := ⟨.articulo "89", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "la Renta de no Residentes sin establecimiento permanente se efectuará de acuerdo con lo previsto en el capítulo IV del texto refundido de la Ley del Impuesto sobre la Renta de no Residentes, aprobado por el Real Decreto Legislativo 5/2004, de 5 de marzo. c) Para",
    vigente := none,
    nota := "" },
  -- cita LIRPF 90.1
  { precepto := ⟨.articulo "90", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Las entidades en régimen de atribución de rentas deberán presentar una declaración informativa, con el contenido que reglamentariamente se establezca, relativa a las rentas a atribuir a sus socios, herederos, comuneros o partícipes, residentes o no en territorio español.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 90.2 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "90", some 2⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "representante de la entidad en régimen de atribución de rentas, de acuerdo con lo previsto en el artículo 45.3 de la Ley 58/2003, de 17 de diciembre, General Tributaria, o por sus miembros contribuyentes por este Impuesto o sujetos pasivos por el",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 90.3
  { precepto := ⟨.articulo "90", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Las entidades en régimen de atribución de rentas deberán notificar a sus socios, herederos, comuneros o partícipes, la renta total de la entidad y la renta atribuible a cada uno de ellos en los términos que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 91.9 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "91", some 9⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "en el extranjero por razón de la distribución de los dividendos o participaciones en beneficios, sea conforme a un convenio para evitar la doble imposición o de acuerdo con la legislación interna del país o territorio de que se trate, en la parte que corresponda a la renta",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 92.1
  { precepto := ⟨.articulo "92", some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "la relación laboral, o cualquier otra persona o entidad vinculada con ellas en los términos del artículo 16 del texto refundido de la Ley del Impuesto sobre Sociedades, haya obtenido, mediante actos concertados con personas o entidades residentes o no",
    vigente := none,
    nota := "" },
  -- cita LIRPF 92.4 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "92", some 4⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "de los dividendos o participaciones en beneficios distribuidos por la primera cesionaria, sea conforme a un convenio para evitar la doble imposición o de acuerdo con la legislación interna del país o territorio de que se trate, en la parte que corresponda a la",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 92.8
  { precepto := ⟨.articulo "92", some 8⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se regulará el tipo de ingreso a cuenta.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 93.1 Mención: condición de hecho.
  { precepto := ⟨.articulo "93", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "En particular, se entenderá cumplida esta circunstancia en el caso de trabajadores por cuenta ajena que cuenten con el visado para teletrabajo de carácter internacional previsto en la Ley 14/2013, de 27 de septiembre, de apoyo a los emprendedores y su internacionalización.",
    vigente := none,
    nota := "Mención: condición de hecho." },
  -- cita LIRPF 93.1
  { precepto := ⟨.articulo "93", some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "dicha entidad que determine su consideración como entidad vinculada en los términos previstos en el artículo 18 de la Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades. 3.º Como consecuencia de la realización en España de una actividad",
    vigente := none,
    nota := "" },
  -- cita LIRPF 93.1
  { precepto := ⟨.articulo "93", some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "3.º Como consecuencia de la realización en España de una actividad económica calificada como actividad emprendedora, de acuerdo con el procedimiento descrito en el artículo 70 de la Ley 14/2013, de 27 de septiembre, en los términos establecidos reglamentariamente.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 93.1
  { precepto := ⟨.articulo "93", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "cambio de residencia y durante los cinco períodos impositivos siguientes, cuando, en los términos que se establezcan reglamentariamente, se cumplan las siguientes condiciones: a) Que no hayan sido residentes en España durante los cinco períodos",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 93.1
  { precepto := ⟨.articulo "93", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "3.º Como consecuencia de la realización en España de una actividad económica calificada como actividad emprendedora, de acuerdo con el procedimiento descrito en el artículo 70 de la Ley 14/2013, de 27 de septiembre, en los términos establecidos reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 93.1
  { precepto := ⟨.articulo "93", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se determinará la forma de acreditar la condición de profesional altamente cualificado, así como la determinación de los requisitos para calificar las actividades como de formación, investigación, desarrollo e innovación.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 93.2
  { precepto := ⟨.articulo "93", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "La aplicación de este régimen especial implicará, en los términos que se establezcan reglamentariamente, la determinación de la deuda tributaria del Impuesto sobre la Renta de las Personas Físicas con arreglo a las normas",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 93.2
  { precepto := ⟨.articulo "93", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "e ingresos a cuenta en concepto de pagos a cuenta del impuesto se practicarán, en los términos que se establezcan reglamentariamente, de acuerdo con la normativa del Impuesto sobre la Renta de no Residentes. No obstante, el porcentaje de retención o",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 93.3
  { precepto := ⟨.articulo "93", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se establecerán los términos y condiciones para la aplicación del presente régimen especial.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 94.1 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "94", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "acciones de las sociedades del mismo tipo conforme a lo previsto en el artículo 79 del Reglamento de desarrollo de la Ley 35/2003, de 4 de noviembre, de instituciones de inversión colectiva, aprobado por el Real Decreto 1082/2012, de 13 de julio.",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 94.1
  { precepto := ⟨.articulo "94", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de participaciones o acciones en instituciones de inversión colectiva se destine, de acuerdo con el procedimiento que reglamentariamente se establezca, a la adquisición o suscripción de otras acciones o participaciones en instituciones de inversión",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 94.2 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "94", some 2⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "de inversión cotizados o sociedades del mismo tipo previstos en el artículo 79 del Reglamento de desarrollo de la Ley 35/2003, cualquiera que sea el mercado regulado o el sistema multilateral de negociación en el que coticen y la composición",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 94.3
  { precepto := ⟨.articulo "94", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "La determinación del número de socios y del porcentaje máximo de participación en el capital de las instituciones de inversión colectiva se realizará de acuerdo con el procedimiento que reglamentariamente se establezca.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 95bis.2
  { precepto := ⟨.articulo "95bis", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Ley y se imputarán al último período impositivo que deba declararse por este Impuesto, en las condiciones que se fijen reglamentariamente, practicándose, en su caso, autoliquidación complementaria, sin sanción ni intereses de demora ni recargo",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 95bis.4 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "95bis", some 4⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "En dicho aplazamiento resultará de aplicación lo dispuesto en la Ley 58/2003, de 17 de diciembre, General Tributaria, y su normativa de desarrollo, y específicamente en lo relativo al devengo de intereses y a la constitución de garantías para dicho aplazamiento.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 95bis.4 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "95bis", some 4⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "que en este caso el desplazamiento temporal se produzca a un país o territorio que tenga suscrito con España un convenio para evitar la doble imposición internacional que contenga cláusula de intercambio de información, previa solicitud del contribuyente, se aplazará por",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 95bis.4
  { precepto := ⟨.articulo "95bis", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En las condiciones que se establezcan reglamentariamente, cuando el cambio de residencia se produzca como consecuencia de un desplazamiento temporal por motivos laborales a un",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 95bis.5 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "95bis", some 5⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "este artículo. La devolución a que se refiere el párrafo anterior se regirá por lo dispuesto en el artículo 31 de la Ley 58/2003, de 17 de diciembre, General Tributaria, salvo en lo concerniente al abono de los intereses de demora, que se",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 95bis.6
  { precepto := ⟨.articulo "95bis", some 6⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "de información tributaria, en los términos previstos en el apartado 4 de la disposición adicional primera de la Ley 36/2006, de 29 de noviembre, de medidas para la prevención del fraude fiscal, el contribuyente podrá optar por aplicar a las",
    vigente := none,
    nota := "" },
  -- cita LIRPF 95bis.6
  { precepto := ⟨.articulo "95bis", some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "la Renta de no Residentes. c) El contribuyente deberá comunicar a la Administración tributaria, en los términos que reglamentariamente se establezcan, la opción por la aplicación de las especialidades previstas en este apartado, la ganancia patrimonial",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 95ter.1
  { precepto := ⟨.articulo "95ter", some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "La movilización deberá efectuarse por la totalidad de los activos y el efectivo integrados en la cuenta y en los términos establecidos en el artículo 347 de la Ley 6/2023, de 17 de marzo.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 95ter.1 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.articulo "95ter", some 1⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "e) Únicamente podrán integrarse en la Cuenta de Ahorro e Inversión Financia Europa los activos elegibles previstos en el artículo 348 de la Ley 6/2023, de 17 de marzo, sin perjuicio del tratamiento aplicable a la pérdida sobrevenida de elegibilidad de los activos previsto en el artículo 349 de la misma ley.",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF 95ter.10
  { precepto := ⟨.articulo "95ter", some 10⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "operaciones efectuadas y rentas vinculadas a las mismas, con el contenido y en los términos que se establezcan",
    vigente := none,
    nota := "" },
  -- cita LIRPF 96.1
  { precepto := ⟨.articulo "96", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los contribuyentes estarán obligados a presentar y suscribir declaración por este Impuesto, con los límites y condiciones que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 96.2
  { precepto := ⟨.articulo "96", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de instituciones de inversión colectiva en las que la base de retención, conforme a lo que se establezca reglamentariamente, no proceda determinarla por la cuantía a integrar en la base imponible. c) Rentas inmobiliarias imputadas en virtud",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 96.3
  { precepto := ⟨.articulo "96", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "2.º Cuando se trate de contribuyentes cuyos únicos rendimientos del trabajo consistan en las prestaciones pasivas a que se refiere el artículo 17.2.a) de esta Ley y la determinación del tipo de retención aplicable se hubiera realizado de acuerdo con el procedimiento especial que reglamentariamente se establezca.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 96.3
  { precepto := ⟨.articulo "96", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "c) Cuando el pagador de los rendimientos del trabajo no esté obligado a retener de acuerdo con lo previsto reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 96.4
  { precepto := ⟨.articulo "96", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "social empresarial y seguros de dependencia que reduzcan la base imponible, en las condiciones que se establezcan",
    vigente := none,
    nota := "" },
  -- cita LIRPF 96.7 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "96", some 7⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "Los sucesores del causante quedarán obligados a cumplir las obligaciones tributarias pendientes por este Impuesto, con exclusión de las sanciones, de conformidad con el artículo 39.1 de la Ley 58/2003, de 17 de diciembre, General Tributaria.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 96.9 la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.articulo "96", some 9⟩, tipo := .leyPresupuestos,
    clase := .remision, motivo := none,
    fragmento := "La Ley de Presupuestos Generales del Estado podrá modificar lo previsto en los apartados anteriores.",
    vigente := none,
    nota := "la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF 97.2
  { precepto := ⟨.articulo "97", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El ingreso del importe resultante de la autoliquidación sólo se podrá fraccionar en la forma que se determine en el reglamento de desarrollo de esta Ley.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 97.3
  { precepto := ⟨.articulo "97", some 3⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "Muebles o en el Registro General de Bienes de Interés Cultural, de acuerdo con lo dispuesto en el artículo 73 de la Ley 16/1985, de 25 de junio, del Patrimonio Histórico",
    vigente := none,
    nota := "" },
  -- cita LIRPF 97.4 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "97", some 4⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "Los sucesores del causante quedarán obligados a cumplir las obligaciones tributarias pendientes por este impuesto, con exclusión de las sanciones, de conformidad con el artículo 39.1 de la Ley 58/2003, de 17 de diciembre, General Tributaria.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 97.5
  { precepto := ⟨.articulo "97", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "en caso de que aquél no se hubiese producido con el límite máximo de cuatro años en las condiciones que se determinen",
    vigente := none,
    nota := "" },
  -- cita LIRPF 97.6
  { precepto := ⟨.articulo "97", some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá regularse el procedimiento a que se refiere este apartado",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 98.2 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.articulo "98", some 2⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "No podrán suscribir ni confirmar el borrador de declaración los contribuyentes que se encuentren en alguna de las situaciones siguientes: a) Los contribuyentes que hubieran obtenido rentas exentas con progresividad en virtud de convenios para evitar la doble imposición suscritos por España.",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF 98.5
  { precepto := ⟨.articulo "98", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No obstante, en los supuestos que se determinen reglamentariamente, podrá instar la rectificación del borrador.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.2
  { precepto := ⟨.articulo "99", some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "presten sus servicios a una entidad residente vinculada con aquélla en los términos previstos en el artículo 16 del texto refundido de la Ley del Impuesto sobre Sociedades o a un establecimiento permanente radicado en territorio español, la entidad o el",
    vigente := none,
    nota := "" },
  -- cita LIRPF 99.2
  { precepto := ⟨.articulo "99", some 2⟩, tipo := .normaComunitaria,
    clase := .remision, motivo := none,
    fragmento := "desarrollen en España planes de pensiones de empleo sujetos a la legislación española, conforme a lo previsto en la Directiva 2003/41/CE del Parlamento Europeo y del Consejo, de 3 de junio de 2003, relativa a las actividades y la supervisión de",
    vigente := none,
    nota := "" },
  -- cita LIRPF 99.2
  { precepto := ⟨.articulo "99", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "del Impuesto sobre la Renta de las Personas Físicas correspondiente al perceptor, en la cantidad que se determine reglamentariamente y a ingresar su importe en el Tesoro en los casos y en la forma que se establezcan. Estarán sujetos a las mismas",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.3
  { precepto := ⟨.articulo "99", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán excepcionarse de la retención o del ingreso a cuenta determinadas rentas.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.3
  { precepto := ⟨.articulo "99", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá establecerse la obligación de practicar retención o ingreso a cuenta en estos supuestos.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.7
  { precepto := ⟨.articulo "99", some 7⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los contribuyentes que ejerzan actividades económicas estarán obligados a efectuar pagos fraccionados a cuenta del Impuesto sobre la Renta de las Personas Físicas, autoliquidando e ingresando su importe en las condiciones que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.7
  { precepto := ⟨.articulo "99", some 7⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se podrá exceptuar de esta obligación a aquellos contribuyentes cuyos ingresos hayan estado sujetos a retención o ingreso a cuenta en el porcentaje que se fije al efecto.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.8
  { precepto := ⟨.articulo "99", some 8⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "los rendimientos del trabajo les considere como contribuyentes por este Impuesto. De acuerdo con el procedimiento que reglamentariamente se establezca, la Administración tributaria expedirá un documento acreditativo a los trabajadores por cuenta ajena que",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.10
  { precepto := ⟨.articulo "99", some 10⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los contribuyentes deberán comunicar, al pagador de rendimientos sometidos a retención o ingreso a cuenta de los que sean perceptores, las circunstancias determinantes para el cálculo de la retención o ingreso a cuenta procedente, en los términos que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 99.11
  { precepto := ⟨.articulo "99", some 11⟩, tipo := .normaComunitaria,
    clase := .remision, motivo := none,
    fragmento := "Tendrán la consideración de pagos a cuenta de este Impuesto las retenciones a cuenta efectivamente practicadas en virtud de lo dispuesto en el artículo 11 de la Directiva 2003/48/CE del Consejo, de 3 de junio de 2003, en materia de fiscalidad de los rendimientos del ahorro en forma de pago de intereses.",
    vigente := none,
    nota := "" },
  -- cita LIRPF 100.1
  { precepto := ⟨.articulo "100", some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "el representante designado de acuerdo con lo dispuesto en el artículo 55.7 y la disposición adicional segunda de la Ley 35/2003, de 4 de noviembre, de instituciones de inversión colectiva, que actúe en nombre de la gestora que opere en régimen de",
    vigente := none,
    nota := "" },
  -- cita LIRPF 100.1
  { precepto := ⟨.articulo "100", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "colectiva estarán obligadas a practicar retención o ingreso a cuenta por este Impuesto, en los casos y en la forma que reglamentariamente se establezca, las entidades gestoras, administradoras, depositarias, comercializadoras o cualquier otra encargada de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 100.1
  { precepto := ⟨.articulo "100", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá establecerse la obligación de efectuar pagos a cuenta a cargo del transmitente de acciones y participaciones de instituciones de inversión colectiva, con el límite del 20 por ciento de la renta obtenida en las citadas transmisiones.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 100.2
  { precepto := ⟨.articulo "100", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "o entidades: a) En los rendimientos obtenidos en la transmisión o reembolso de los activos financieros sobre los que reglamentariamente se hubiera establecido la obligación de retener, el retenedor será la entidad emisora o las instituciones financieras",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 100.5
  { precepto := ⟨.articulo "100", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Lo dispuesto en los apartados 2 y 3 anteriores resultará aplicable en relación con la obligación de retener o de ingresar a cuenta que se establezca reglamentariamente respecto a las transmisiones de activos financieros de rendimiento explícito.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.1
  { precepto := ⟨.articulo "101", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El porcentaje de retención e ingreso a cuenta sobre los rendimientos del trabajo derivados de relaciones laborales o estatutarias y de pensiones y haberes pasivos se determinará con arreglo al procedimiento que reglamentariamente se establezca.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.1
  { precepto := ⟨.articulo "101", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "del cónyuge y las reducciones y deducciones, así como las retribuciones variables previsibles, en los términos que reglamentariamente se establezcan, y se aplicará la siguiente escala: | Base para calcular el tipo de retención – Hasta euros | Cuota de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.2
  { precepto := ⟨.articulo "101", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No obstante, en los términos que reglamentariamente se establezcan, cuando los rendimientos procedan de entidades con un importe neto de la cifra de negocios inferior a 100.000 euros, el porcentaje de retención e ingreso a cuenta será del 19 por ciento.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.5
  { precepto := ⟨.articulo "101", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No obstante, se aplicará el porcentaje del 7 por ciento sobre los rendimientos de actividades profesionales que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.5
  { precepto := ⟨.articulo "101", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) El 1 por ciento para otras actividades empresariales que determinen su rendimiento neto por el método de estimación objetiva, en los supuestos y condiciones que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.6
  { precepto := ⟨.articulo "101", some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El porcentaje de retención e ingreso a cuenta sobre las ganancias patrimoniales derivadas de los aprovechamientos forestales de los vecinos en montes públicos que reglamentariamente se establezcan, será del 19 por 100.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 101.11
  { precepto := ⟨.articulo "101", some 11⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "la cuantía del importe neto de cifra de negocios se elevará al año. En los términos y con los requisitos establecidos reglamentariamente, el contribuyente podrá optar por la aplicación del porcentaje del 19 por ciento señalado anteriormente o el",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 102 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "102", none⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "a Administración tributaria podrá dictar la liquidación provisional que proceda de conformidad con lo dispuesto en el artículo 101 de la Ley 58/2003, de 17 de diciembre, General Tributaria.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 103.4 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "103", some 4⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "cantidad pendiente de devolución el interés de demora en la cuantía y forma prevista en los artículos 26.6 y 31 de la Ley 58/2003, de 17 de diciembre, General",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 103.5 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "103", some 5⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "El procedimiento de devolución será el previsto en los artículos 124 a 127, ambos inclusive, de la Ley 58/2003, de 17 de diciembre, General Tributaria, y en su normativa de desarrollo.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF 104.2
  { precepto := ⟨.articulo "104", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No obstante, reglamentariamente se podrá exceptuar de esta obligación a los contribuyentes cuya actividad empresarial no tenga carácter mercantil de acuerdo con el Código de Comercio, y a aquellos contribuyentes que determinen su rendimiento neto por la modalidad simplificada del método de estimación directa.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 104.3
  { precepto := ⟨.articulo "104", some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Asimismo, los contribuyentes de este impuesto estarán obligados a llevar los libros o registros que reglamentariamente se establezcan.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 104.4
  { precepto := ⟨.articulo "104", some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse obligaciones específicas de información de carácter patrimonial, simultáneas a la presentación de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 104.5
  { precepto := ⟨.articulo "104", some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "el gasto de dinero y el consumo de bienes fungibles integrados en el patrimonio protegido, en los términos que reglamentariamente se",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 105.1
  { precepto := ⟨.articulo "105", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El sujeto obligado a retener y practicar ingresos a cuenta deberá presentar, en los plazos, forma y lugares que se establezcan reglamentariamente, declaración de las cantidades retenidas o pagos a cuenta realizados, o declaración negativa cuando no hubiera procedido la práctica de los mismos.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 105.1
  { precepto := ⟨.articulo "105", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Asimismo, presentará una declaración anual de retenciones e ingresos a cuenta con el contenido que se determine reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 105.1
  { precepto := ⟨.articulo "105", some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El sujeto obligado a retener y practicar ingresos a cuenta estará obligado a conservar la documentación correspondiente y a expedir, en las condiciones que reglamentariamente se determinen, certificación acreditativa de las retenciones o ingresos a cuenta efectuados.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 105.2
  { precepto := ⟨.articulo "105", some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse obligaciones de suministro de información para las personas y entidades que desarrollen o se encuentren en las siguientes operaciones o situaciones: a) Para las entidades prestamistas, en relación con los préstamos hipotecarios concedidos para la adquisición de viviendas.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF 107 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.articulo "107", none⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "as infracciones tributarias en este Impuesto se calificarán y sancionarán con arreglo a lo dispuesto en la Ley 58/2003, de 17 de diciembre, General Tributaria, sin perjuicio de las especialidades previstas en esta Ley.",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF DA1
  { precepto := ⟨.disposicion .adicional 1, none⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "que instrumenten compromisos por pensiones, en los términos previstos en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, no estará sujeta al Impuesto sobre la Renta de las Personas Físicas",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA1
  { precepto := ⟨.disposicion .adicional 1, none⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "seguro que instrumenten compromisos por pensiones de acuerdo con lo previsto en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones cuando dicha participación en beneficios se destine al aumento de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA3
  { precepto := ⟨.disposicion .adicional 3, none⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "los seguros colectivos que instrumentan compromisos por pensiones conforme a la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, ni los instrumentos de previsión social que reducen la base",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA3
  { precepto := ⟨.disposicion .adicional 3, none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán desarrollarse las condiciones para la movilización de los derechos económicos.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA5.5 Mención: condición de hecho.
  { precepto := ⟨.disposicion .adicional 5, some 5⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "previamente la zona como afectada gravemente por una emergencia de protección civil en los términos previstos en la Ley 17/2015, de 9 de julio, del Sistema Nacional de Protección",
    vigente := none,
    nota := "Mención: condición de hecho." },
  -- cita LIRPF DA6 Mención: condición de hecho.
  { precepto := ⟨.disposicion .adicional 6, none⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "como titulares de una explotación prioritaria, realizada al amparo de lo previsto en el capítulo IV del título I de la Ley 19/1995, de 4 de julio, de modernización de las explotaciones agrarias, siempre que acrediten la realización de un plan de",
    vigente := none,
    nota := "Mención: condición de hecho." },
  -- cita LIRPF DA9
  { precepto := ⟨.disposicion .adicional 9, none⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "que sólo permita cobrar las prestaciones cuando concurran las contingencias previstas en el artículo 8.6 del texto refundido de la Ley de Regulación de los Planes y Fondos de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA10.2
  { precepto := ⟨.disposicion .adicional 10, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Como límite máximo de las aportaciones, a efectos de lo previsto en el artículo 5.3 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, se aplicarán las siguientes cuantías: a) Las aportaciones anuales",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA10.2
  { precepto := ⟨.disposicion .adicional 10, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Ello sin perjuicio de las aportaciones que pueda realizar a su propio plan de pensiones, de acuerdo con el límite previsto en el artículo 5.3 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA10.2 Mención: identifica la ayuda, la exención o el beneficio.
  { precepto := ⟨.disposicion .adicional 10, some 2⟩, tipo := .textoRefundido,
    clase := .mencion, motivo := some .ayuda,
    fragmento := "La inobservancia de estos límites de aportación será objeto de la sanción prevista en el artículo 36.4 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones.",
    vigente := none,
    nota := "Mención: identifica la ayuda, la exención o el beneficio." },
  -- cita LIRPF DA10.2
  { precepto := ⟨.disposicion .adicional 10, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "euros anuales, tendrá la consideración de infracción muy grave, en los términos previstos en el artículo 35.3.n) del texto refundido de la Ley de Regulación de los Planes y Fondos de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA10.4
  { precepto := ⟨.disposicion .adicional 10, some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse especificaciones en relación con las contingencias por las que pueden satisfacerse las prestaciones, a las que se refiere el artículo 8.6 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA10.5
  { precepto := ⟨.disposicion .adicional 10, some 5⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se determinarán los supuestos en los que podrán hacerse efectivos los derechos consolidados en el plan de pensiones por parte de las personas con discapacidad, de acuerdo con lo previsto en el artículo 8.8 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA10.5
  { precepto := ⟨.disposicion .adicional 10, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se determinarán los supuestos en los que podrán hacerse efectivos los derechos consolidados en el plan de pensiones por parte de las personas con discapacidad, de acuerdo con lo previsto en el artículo 8.8 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA10.6
  { precepto := ⟨.disposicion .adicional 10, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de personas con discapacidad que cumplan los requisitos previstos en los anteriores apartados y los que se establezcan reglamentariamente. Los límites establecidos serán conjuntos para todos los sistemas de previsión social previstos en esta",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA11.2
  { precepto := ⟨.disposicion .adicional 11, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "del trabajo cuando se efectúen estas últimas de acuerdo con lo previsto en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones. No se admitirán aportaciones una vez que finalice la vida laboral",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA11.2
  { precepto := ⟨.disposicion .adicional 11, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No se admitirán aportaciones una vez que finalice la vida laboral como deportista profesional o se produzca la pérdida de la condición de deportista de alto nivel en los términos y condiciones que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA11.4
  { precepto := ⟨.disposicion .adicional 11, some 4⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "consolidados de los mutualistas sólo podrán hacerse efectivos en los supuestos previstos en el artículo 8.8 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, y, adicionalmente, una vez transcurrido un año desde que finalice",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA11.5
  { precepto := ⟨.disposicion .adicional 11, some 5⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Tales aportaciones podrán ser objeto de reducción en la base imponible del Impuesto sobre la Renta de las Personas Físicas en la parte que tenga por objeto la cobertura de las contingencias previstas en el artículo 8.6 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA13.1
  { precepto := ⟨.disposicion .adicional 13, some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "y al representante designado de acuerdo con lo dispuesto en el artículo 55.7 y la disposición adicional segunda de la Ley 35/2003, de 4 de noviembre, de Instituciones de Inversión Colectiva, que actúe en nombre de la gestora que opere en régimen de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA13.1
  { precepto := ⟨.disposicion .adicional 13, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse obligaciones de suministro de información a las sociedades gestoras de instituciones de inversión",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA13.2
  { precepto := ⟨.disposicion .adicional 13, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Renta de las Personas Físicas o por el Impuesto sobre Sociedades deberán suministrar información, en los términos que reglamentariamente se establezcan, en relación con las operaciones, situaciones, cobros y pagos que efectúen o se deriven de la tenencia",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA13.3
  { precepto := ⟨.disposicion .adicional 13, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse obligaciones de suministro de información en los siguientes supuestos: a) A las entidades aseguradoras, respecto de los planes de previsión asegurados, planes de previsión social empresarial y seguros de dependencia que comercialicen, a que se refiere el artículo 51 de esta ley.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA13.4
  { precepto := ⟨.disposicion .adicional 13, some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "personas físicas o jurídicas se dediquen al tráfico bancario o crediticio, vendrán obligadas, en las condiciones que reglamentariamente se establezcan, a suministrar a la Administración tributaria la identificación de la totalidad de las cuentas abiertas",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA13.5
  { precepto := ⟨.disposicion .adicional 13, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "a los patrimonios protegidos, deberán presentar una declaración sobre las citadas aportaciones en los términos que reglamentariamente se establezcan. La declaración se efectuará en el lugar, forma y plazo que establezca el Ministro de Economía y",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA13.6
  { precepto := ⟨.disposicion .adicional 13, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "o en conexión con otra actividad, vendrán obligadas a suministrar a la Administración Tributaria, en los términos que reglamentariamente se establezcan, información sobre la totalidad de las monedas virtuales que mantengan custodiadas. Este suministro",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA13.7
  { precepto := ⟨.disposicion .adicional 13, some 7⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "en nombre de terceros, para mantener, almacenar y transferir monedas virtuales, vendrán obligados, en los términos que reglamentariamente se establezcan, a comunicar a la Administración Tributaria las operaciones de adquisición, transmisión, permuta y",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA16 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .adicional 16, none⟩, tipo := .textoRefundido,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "de aportaciones a los planes de pensiones sectoriales previstos en la letra a) del apartado 1 del artículo 67 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, realizadas por trabajadores por cuenta propia o autónomos que se",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DA16 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .adicional 16, none⟩, tipo := .textoRefundido,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "de trabajadores por cuenta propia o autónomos previstos en la letra c) del apartado 1 del artículo 67 del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones; o de aportaciones propias que el empresario individual o el",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DA19.4 Mención: identifica la ayuda, la exención o el beneficio.
  { precepto := ⟨.disposicion .adicional 19, some 4⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .ayuda,
    fragmento := "Estarán exentas de este impuesto, las indemnizaciones previstas en la disposición adicional vigésima de la Ley 20/2022, de 19 de octubre, de Memoria Democrática.",
    vigente := none,
    nota := "Mención: identifica la ayuda, la exención o el beneficio." },
  -- cita LIRPF DA22
  { precepto := ⟨.disposicion .adicional 22, none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "que se refieren los artículos 51 y 53 de esta Ley, podrán realizar movilizaciones de derechos económicos entre ellos. Reglamentariamente se establecerán las condiciones bajo las cuales podrán efectuarse movilizaciones, sin consecuencias tributarias, de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA24
  { precepto := ⟨.disposicion .adicional 24, none⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "eglamentariamente podrán determinarse especialidades para determinar las retenciones e ingresos a cuenta a practicar sobre los rendimientos del trabajo que se satisfagan o abonen durante el mes de enero de 2015.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA25.1
  { precepto := ⟨.disposicion .adicional 25, some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "Impuesto sobre Sociedades: dichos gastos e inversiones darán derecho a la aplicación de la deducción prevista en el artículo 40 del Texto Refundido de la Ley del Impuesto sobre Sociedades, aprobado por el Real Decreto Legislativo 4/2004.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA26.3
  { precepto := ⟨.disposicion .adicional 26, some 3⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "los fondos de inversión cotizados, que cumplan los requisitos previstos en el capítulo II del título XI de la Ley 6/2023, de 17 de marzo, con excepción de las Sociedades de Inversión de Capital Variable reguladas en la Ley 35/2003, de 4 de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA26.3
  { precepto := ⟨.disposicion .adicional 26, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán desarrollarse los requisitos que deben cumplir los activos financieros a que se refieren las letras a), b) y c).",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA26.3
  { precepto := ⟨.disposicion .adicional 26, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá establecerse un plazo distinto en atención a la naturaleza del incumplimiento.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA26.4
  { precepto := ⟨.disposicion .adicional 26, some 4⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "1 del artículo segundo de la Orden EHA/3537/2005, de 10 de noviembre, por la que se desarrolla el artículo 27.4 de la Ley 24/1988, de 28 de julio, del Mercado de Valores, en cuyas condiciones se prevea que tanto la aportación como la liquidación al",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA26.6
  { precepto := ⟨.disposicion .adicional 26, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se desarrollarán las condiciones para la movilización íntegra de los derechos económicos del Seguro Individual de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA30.1
  { precepto := ⟨.disposicion .adicional 30, some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "12/2012, de 30 de marzo, la libertad de amortización prevista en la disposición transitoria trigésimo séptima del texto refundido de la Ley del Impuesto sobre Sociedades, con el límite del rendimiento neto positivo de la actividad económica a la que se",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA31.2
  { precepto := ⟨.disposicion .adicional 31, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "12 de julio a los que resulte de aplicación el procedimiento general de retención a que se refiere el artículo 82 del Reglamento del Impuesto sobre la Renta de las Personas Físicas, la escala de retención a que se refiere el apartado 1 del artículo 101 de esta",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA31.2
  { precepto := ⟨.disposicion .adicional 31, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "primeros rendimientos del trabajo que se satisfagan o abonen a partir de 12 de julio, de acuerdo con lo señalado en el Reglamento del Impuesto sobre la Renta de las Personas Físicas. No obstante, la regularización a que se refiere el párrafo",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA35.2
  { precepto := ⟨.disposicion .adicional 35, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "impositivos 2012, 2013 y 2014, la cuota de retención a que se refieren los apartados 1 y 2 del artículo 85 del Reglamento del Impuesto sobre la Renta de las Personas Físicas, se incrementará en el importe resultante de aplicar a la base para calcular el",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA35.2
  { precepto := ⟨.disposicion .adicional 35, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "al importe del mínimo personal y familiar para calcular el tipo de retención a que se refiere el artículo 84 del Reglamento del Impuesto, la escala prevista en este apartado, sin que el resultado de esta minoración pueda resultar negativo. Cuando el",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA35.2
  { precepto := ⟨.disposicion .adicional 35, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán modificarse las cuantías y porcentajes previstos en éste apartado.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA35.3
  { precepto := ⟨.disposicion .adicional 35, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "los que resulte de aplicación el procedimiento general de retención a que se refieren los artículos 80.1.1.º y 82 del Reglamento del Impuesto sobre la Renta de las Personas Físicas, deberán realizarse sin tomar en consideración lo dispuesto en el apartado 2",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA35.3
  { precepto := ⟨.disposicion .adicional 35, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "en el apartado 2 anterior, practicándose la regularización del mismo, si procede, de acuerdo con lo señalado en el Reglamento del Impuesto sobre la Renta de las Personas Físicas, en los primeros rendimientos del trabajo que se satisfaga o",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA38.3
  { precepto := ⟨.disposicion .adicional 38, some 3⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "La deducción prevista en el artículo 37 del texto refundido de la Ley del Impuesto sobre Sociedades a que se refiere el artículo 68.2 de esta Ley, sólo resultará de aplicación respecto de los rendimientos netos de actividades económicas obtenidos a partir de 1 de enero de 2013.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA42.1
  { precepto := ⟨.disposicion .adicional 42, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "reguladas en dicho apartado y percibirlas de forma anticipada en los términos previstos en el artículo 60 bis del Reglamento del Impuesto sobre la Renta de las Personas Físicas, con las siguientes especialidades: a) A efectos del cómputo del número de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA42.1
  { precepto := ⟨.disposicion .adicional 42, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "c) No resultará de aplicación el límite previsto en el apartado 1 del artículo 60 bis del Reglamento del Impuesto ni, en el caso de que se hubiera cedido a su favor el derecho a la deducción, lo dispuesto en la letra c) del apartado 5 del artículo 60 bis del Reglamento del Impuesto.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA42.4
  { precepto := ⟨.disposicion .adicional 42, some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Lo establecido en los apartados 1 y 3 de esta disposición adicional, así como el plazo, contenido y formato de la declaración informativa a que se refiere el apartado 2 de esta disposición adicional, podrán ser modificados reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA43
  { precepto := ⟨.disposicion .adicional 43, none⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "daciones en pago de deudas, establecidas en un convenio aprobado judicialmente conforme al procedimiento fijado en la Ley 22/2003, de 9 de julio, Concursal, en un acuerdo de refinanciación judicialmente homologado a que se refiere el artículo 71",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA45.2
  { precepto := ⟨.disposicion .adicional 45, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "para determinar la deuda tributaria mediante la oportuna liquidación, en los términos previstos en el artículo 59 del Reglamento del Impuesto sobre la Renta de las Personas Físicas, aprobado por el Real Decreto 439/2007, de 30 de marzo, sin inclusión de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA47.1 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .adicional 47, some 1⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "En el período impositivo 2018, cuando el impuesto se hubiera devengado con anterioridad a la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, la reducción por obtención de rendimientos del trabajo a que se refiere el artículo 20 de esta Ley",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DA47.1 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .adicional 47, some 1⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "el impuesto correspondiente al período impositivo 2018 se hubiera devengado a partir de la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, la reducción por obtención de rendimientos del trabajo a que se refiere el artículo 20 de esta Ley",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DA47.2 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "En el período impositivo 2018, para determinar el tipo de retención o ingreso a cuenta a practicar sobre los rendimientos del trabajo satisfechos con anterioridad a la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, se aplicará la normativa vigente a 31 de diciembre de 2017.",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DA47.2 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "para el año 2018, se aplicará la normativa vigente a 31 de diciembre de 2017. A partir de la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, para calcular el tipo de retención o ingreso a cuenta a practicar sobre los rendimientos que se",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DA47.2 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "si procede, en los primeros rendimientos del trabajo que se satisfagan o abonen a partir de la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, de acuerdo con lo señalado en el Reglamento del Impuesto sobre la Renta de las Personas Físicas. No",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DA47.2 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "primeros rendimientos del trabajo que se satisfagan o abonen a partir del mes siguiente a la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, en cuyo caso, el tipo de retención o ingreso a cuenta a practicar sobre los rendimientos del trabajo",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DA47.2
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El cuadro con los límites cuantitativos excluyentes de la obligación de retener a que se refiere el artículo 81.1 del Reglamento del Impuesto sobre la Renta de las Personas Físicas a tomar en consideración, salvo cuando se trate de pensiones o haberes pasivos",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA47.2
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "La reducción por obtención de rendimientos del trabajo a que se refiere la letra d) del apartado 3 del artículo 83 del Reglamento del Impuesto sobre la Renta de las Personas Físicas a tomar en consideración será la prevista en el segundo párrafo del apartado 1",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA47.2 Mención: fija un plazo o una fecha por referencia a otra ley.
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "de la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, de acuerdo con lo señalado en el Reglamento del Impuesto sobre la Renta de las Personas Físicas. No obstante, la regularización a que se refiere el párrafo",
    vigente := some "BOE-A-2007-6820",
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley." },
  -- cita LIRPF DA47.2
  { precepto := ⟨.disposicion .adicional 47, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán modificarse las cuantías previstas en este apartado.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA47.3
  { precepto := ⟨.disposicion .adicional 47, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "los que resulte de aplicación el procedimiento general de retención a que se refieren los artículos 80.1.1.º y 82 del Reglamento del Impuesto sobre la Renta de las Personas Físicas, deberán realizarse con arreglo a la normativa vigente a 31 de diciembre de",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA47.3
  { precepto := ⟨.disposicion .adicional 47, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "a partir de 1 de enero de 2023, practicándose la regularización del mismo, si procede, de acuerdo con lo señalado en el Reglamento del Impuesto sobre la Renta de las Personas Físicas, en los primeros rendimientos del trabajo que satisfaga o",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA48.1
  { precepto := ⟨.disposicion .adicional 48, some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "de información tributaria, en los términos previstos en el apartado 4 de la disposición adicional primera de la Ley 36/2006, de 29 de noviembre, de medidas para la prevención del fraude fiscal, los contribuyentes por este Impuesto podrán",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA48.2
  { precepto := ⟨.disposicion .adicional 48, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "familiar hubiera optado por tributar con arreglo a lo dispuesto en el artículo 93 de esta Ley o en el artículo 46 del Texto Refundido de la Ley del Impuesto sobre la Renta de no Residentes o no disponga del número de identificación",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA49 Mención: identifica el sujeto o la entidad.
  { precepto := ⟨.disposicion .adicional 49, none⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .sujeto,
    fragmento := "arrendadores distintos de los previstos en el apartado 1 del artículo 1 del Real Decreto-ley 35/2020, de 22 de diciembre, de medidas urgentes de apoyo al sector turístico, la hostelería y el comercio y en materia",
    vigente := none,
    nota := "Mención: identifica el sujeto o la entidad." },
  -- cita LIRPF DA49
  { precepto := ⟨.disposicion .adicional 49, none⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "un contrato de arrendamiento para uso distinto del de vivienda, de conformidad con lo previsto en el artículo 3 de la Ley 29/1994, de 24 de noviembre, de Arrendamientos Urbanos, o de industria, con un arrendatario que destine el inmueble al",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA52 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .adicional 52, none⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "los productos paneuropeos de pensiones individuales regulados en el Reglamento (UE) 2019/1238 del Parlamento Europeo y del Consejo, de 20 de junio de 2019, relativo a un producto paneuropeo de pensiones individuales, les será de aplicación en este Impuesto el tratamiento que corresponda a los planes de pensiones.",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DA53.2 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .adicional 53, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "2.º Fondos de capital riesgo europeos regulados en el Reglamento (UE) n.º 345/2013, del Parlamento Europeo y del Consejo, de 17 de abril de 2013, sobre los fondos de capital riesgo europeos.",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DA53.2 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .adicional 53, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "abril de 2013, sobre los fondos de capital riesgo europeos. 3.º Fondos de emprendimiento social europeos regulados en el Reglamento (UE) n.º 346/2013 del Parlamento Europeo y del Consejo, de 17 de abril de 2013, sobre los fondos de emprendimiento",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DA53.2 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .adicional 53, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "sobre los fondos de emprendimiento social europeos, y 4.º Fondos de inversión a largo plazo europeos regulados en el Reglamento (UE) 2015/760 del Parlamento Europeo y del Consejo, de 29 de abril de 2015, sobre los fondos de inversión a largo",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DA53.3 la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación
  { precepto := ⟨.disposicion .adicional 53, some 3⟩, tipo := .leyTributaria,
    clase := .remision, motivo := none,
    fragmento := "normativa sobre asistencia mutua en materia de intercambio de información tributaria en los términos previstos en la Ley 58/2003, de 17 de diciembre, General Tributaria, que sea de",
    vigente := none,
    nota := "la Ley 58/2003, General Tributaria, que rige la gestión y la recaudación" },
  -- cita LIRPF DA53.3 Mención: identifica el instrumento o el producto: no es una norma: es el reglamento o estatuto de la propia entidad.
  { precepto := ⟨.disposicion .adicional 53, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "inversores en la entidad a la que se refiere el apartado 2 anterior, obtengan una rentabilidad mínima definida en el reglamento o estatuto de la misma. b) Las participaciones, acciones o derechos se mantengan durante un período mínimo de cinco",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto: no es una norma: es el reglamento o estatuto de la propia entidad." },
  -- cita LIRPF DA56.1
  { precepto := ⟨.disposicion .adicional 56, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El porcentaje de deducción para el conjunto de las provisiones deducibles y los gastos de difícil justificación a que se refiere el artículo 30 del Reglamento del Impuesto sobre la Renta de las Personas Físicas será, durante el período impositivo 2023, del 7 por ciento.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA56.2
  { precepto := ⟨.disposicion .adicional 56, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "El porcentaje establecido en el apartado 1 anterior podrá ser modificado reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA57.2
  { precepto := ⟨.disposicion .adicional 57, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "del trabajo a los que resulte de aplicación el procedimiento general de retención a que se refiere el artículo 82 del Reglamento del Impuesto, que se satisfagan o abonen en 2024, 2025 y 2026 a partir de dichas fechas, respectivamente, se tendrá en cuenta lo",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA58.6
  { precepto := ⟨.disposicion .adicional 58, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se regularán las obligaciones de información a cumplir por los concesionarios o vendedores de los vehículos.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA59.1
  { precepto := ⟨.disposicion .adicional 59, some 1⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "La libertad de amortización prevista en la disposición adicional decimoctava de la Ley 27/2014, de 27 de noviembre, del Impuesto sobre Sociedades, resultará de aplicación a los contribuyentes de este impuesto que",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA62.3 Mención: condición de hecho.
  { precepto := ⟨.disposicion .adicional 62, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "en la legislación vigente, y en particular con el Certificado de Instalaciones Eléctricas (CIE) de acuerdo con el Reglamento Electrotécnico de Baja Tensión, de conformidad con lo establecido en el Real Decreto 244/2019, de 5 de",
    vigente := none,
    nota := "Mención: condición de hecho." },
  -- cita LIRPF DA64.1
  { precepto := ⟨.disposicion .adicional 64, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "el conjunto de las provisiones deducibles y los gastos de difícil justificación a que se refiere el artículo 30 del Reglamento del Impuesto sobre la Renta de las Personas Físicas aplicable por los contribuyentes que determinen el rendimiento neto de sus",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DA66.3
  { precepto := ⟨.disposicion .adicional 66, some 3⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "La movilización deberá efectuarse por la totalidad de los activos y el efectivo integrados en la cuenta y en los términos establecidos en el artículo 347 de la Ley 6/2023, de 17 de marzo.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DA67.1
  { precepto := ⟨.disposicion .adicional 67, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los porcentajes de deducción establecidos para el ejercicio 2026 a que se refieren el artículo 30 del Reglamento del Impuesto sobre la Renta de las Personas Físicas, aplicable por los contribuyentes que determinen el rendimiento neto de sus",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DT7.4
  { precepto := ⟨.disposicion .transitoria 7, some 4⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "79 de esta Ley, en el plazo que le reste a 31 de diciembre de 2006 de acuerdo con lo dispuesto en el artículo 81.3 del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, según redacción vigente a dicha",
    vigente := none,
    nota := "" },
  -- cita LIRPF DT12.1
  { precepto := ⟨.disposicion .transitoria 12, some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "beneficiarios podrán aplicar el régimen financiero y, en su caso, aplicar la reducción prevista en el artículo 17 del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas vigente a 31 de diciembre de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DT12.2
  { precepto := ⟨.disposicion .transitoria 12, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "beneficiarios podrán aplicar el régimen financiero y, en su caso, aplicar la reducción prevista en el artículo 17 del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas vigente a 31 de diciembre de",
    vigente := none,
    nota := "" },
  -- cita LIRPF DT14.2
  { precepto := ⟨.disposicion .transitoria 14, some 2⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "los seguros colectivos que instrumenten compromisos por pensiones conforme a la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, ni los instrumentos de previsión social que reducen la base",
    vigente := none,
    nota := "" },
  -- cita LIRPF DT16 Mención: identifica la habilitación o el reparto competencial.
  { precepto := ⟨.disposicion .transitoria 16, none⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .habilitacion,
    fragmento := "en el territorio de una Comunidad Autónoma al que no le resulte de aplicación el modelo de financiación previsto en la Ley 22/2009, por el que se regula el sistema de financiación de las Comunidades Autónomas de régimen común y Ciudades con Estatuto",
    vigente := none,
    nota := "Mención: identifica la habilitación o el reparto competencial." },
  -- cita LIRPF DT18.2 Mención: identifica la habilitación o el reparto competencial.
  { precepto := ⟨.disposicion .transitoria 18, some 2⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .habilitacion,
    fragmento := "en vigor a 31 de diciembre de 2012, sin perjuicio de los porcentajes de deducción que conforme a lo dispuesto en la Ley 22/2009 hayan sido aprobados por la Comunidad",
    vigente := none,
    nota := "Mención: identifica la habilitación o el reparto competencial." },
  -- cita LIRPF DT19.1
  { precepto := ⟨.disposicion .transitoria 19, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se establecerán los requisitos formales exigidos para la aplicación de lo dispuesto en la presente disposición.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DT33 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .transitoria 33, none⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "determinará tomando en consideración exclusivamente los meses iniciados con posterioridad a la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DT34 Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .transitoria 34, none⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "uando el impuesto correspondiente al período impositivo 2018 se hubiera devengado a partir de la entrada en vigor de la Ley de Presupuestos Generales del Estado para el año 2018, el límite de 14.000 euros establecido en el primer párrafo del apartado 3 del artículo 96 de esta Ley será de 12.643 euros.",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DT37 Mención: identifica la ayuda, la exención o el beneficio.
  { precepto := ⟨.disposicion .transitoria 37, none⟩, tipo := .normaConcreta,
    clase := .mencion, motivo := some .ayuda,
    fragmento := "2022 se hubiera tenido derecho a la deducción por maternidad y al complemento de ayuda para la infancia previsto en la Ley 19/2021 en relación con el mismo descendiente, se podrá seguir practicando la deducción por maternidad a partir de 1 de enero",
    vigente := none,
    nota := "Mención: identifica la ayuda, la exención o el beneficio." },
  -- cita LIRPF DD2.1 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .derogatoria 2, some 1⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "Con efectos para los períodos impositivos que se inicien a partir de 1 de enero de 2007 quedan derogados el artículo 23 y el Capítulo VI del Título VII del texto refundido de la Ley del Impuesto sobre Sociedades, aprobado por Real Decreto Legislativo 4/2004, de 5 de marzo.",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DD2.4 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .derogatoria 2, some 4⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "Con efectos para los períodos impositivos que se inicien a partir de 1 de enero de 2014 quedan derogados el apartado 1 del artículo 34 y los apartados 1, 3 y 7 del artículo 38 del texto refundido de la Ley del Impuesto sobre Sociedades, aprobado por Real Decreto Legislativo 4/2004, de 5 de marzo.",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DF2.2
  { precepto := ⟨.disposicion .final 2, some 2⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "c) Tratándose de aportaciones no dinerarias se tomará como importe de la aportación el que resulte de lo previsto en el artículo 18 de la Ley 49/2002, de 23 de diciembre, de régimen fiscal de las entidades sin fines lucrativos y de los incentivos fiscales al mecenazgo.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.4 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.disposicion .final 2, some 4⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "requisitos para ser considerada como dominante y residan en un país o territorio con el que España tenga suscrito un convenio para evitar la doble imposición internacional que contenga cláusula de intercambio de",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF DF2.5
  { precepto := ⟨.disposicion .final 2, some 5⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "la gestión de un patrimonio mobiliario o inmobiliario en los términos previstos en el artículo 4.Ocho.Dos de la Ley 19/1991, de 6 de junio, del Impuesto sobre el Patrimonio y no cumpla los demás requisitos establecidos en el cuarto párrafo",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.6
  { precepto := ⟨.disposicion .final 2, some 6⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "la gestión de un patrimonio mobiliario o inmobiliario en los términos previstos en el artículo 4.Ocho.Dos de la Ley 19/1991, de 6 de junio, del Impuesto sobre el Patrimonio, el valor de transmisión a computar será como mínimo, el teórico",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.7
  { precepto := ⟨.disposicion .final 2, some 7⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "la gestión de un patrimonio mobiliario o inmobiliario en los términos previstos en el artículo 4.Ocho.Dos de la Ley 19/1991, de 6 de junio, del Impuesto sobre el Patrimonio, siempre que en el mismo tiempo de al menos 90 días del ejercicio",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.10
  { precepto := ⟨.disposicion .final 2, some 10⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán modificarse los porcentajes de retención e ingreso a cuenta previstos en este apartado.»",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF2.11 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .final 2, some 11⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "2007, se añade una disposición adicional octava al texto refundido de la Ley del Impuesto sobre Sociedades, aprobado por Real Decreto Legislativo 4/2004, de 5 de marzo, que quedará redactada de la siguiente manera: «Disposición adicional octava. Tipo",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DF2.18
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "se haya iniciado dentro de 2006 y concluya en el año 2007 se determinará, en su caso, aplicando las normas del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo,",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.18
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "c) Cuando el perceptor sea un contribuyente del Impuesto sobre la Renta de no Residentes sin establecimiento permanente, los beneficios percibidos tendrán el tratamiento que les corresponda de acuerdo con lo establecido en el texto refundido de la Ley del Impuesto sobre no Residentes para estos contribuyentes.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.18
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "a efectos de la determinación de la ganancia o pérdida patrimonial se aplicará lo dispuesto en el artículo 35.1.c) del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo,",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.18
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "c) Cuando el transmitente sea un contribuyente del Impuesto sobre la Renta de no Residentes sin establecimiento permanente tendrá el tratamiento que le corresponda de acuerdo con lo establecido para estos contribuyentes en el texto refundido de la Ley del Impuesto sobre la Renta de no Residentes.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.18 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "caso, aplicando las normas del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo, según redacción vigente a 31 de diciembre de 2006. 2. La integración de las rentas",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DF2.18 Mención: nombra otra ley de pasada.
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .mencionDePaso,
    fragmento := "se refiere el artículo 81 del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo, generadas en períodos impositivos en los que haya sido de aplicación el régimen de",
    vigente := none,
    nota := "Mención: nombra otra ley de pasada." },
  -- cita LIRPF DF2.18 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "en el artículo 35.1.c) del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo, vigente al 31 de diciembre de 2006. b) Cuando el transmitente sea una entidad",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DF2.18
  { precepto := ⟨.disposicion .final 2, some 18⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Las sociedades que tributaron en este régimen especial deberán seguir cumpliendo las obligaciones de información en los términos establecidos en el artículo 47 del Reglamento del Impuesto sobre Sociedades, aprobado por el Real Decreto 1777/2004, de 30 de julio.»",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF2.21
  { precepto := ⟨.disposicion .final 2, some 21⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "en el capital de la sociedad que se disuelve, determinado de acuerdo con lo establecido en el artículo 35.1.c) del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo, se",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.21 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .final 2, some 21⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "en el artículo 35.1.c) del texto refundido de la Ley del Impuesto sobre la Renta de las Personas Físicas, aprobado por Real Decreto Legislativo 3/2004, de 5 de marzo, se aumentará en el importe de las deudas adjudicadas y se disminuirá en el de los",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DF2.22
  { precepto := ⟨.disposicion .final 2, some 22⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "d) Sean representativos de entidades que tengan como actividad principal la gestión de un patrimonio mobiliario o inmobiliario en los términos previstos en el artículo 4.Ocho.Dos de la Ley 19/1991, de 6 de junio, del Impuesto sobre el Patrimonio.",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF2.22
  { precepto := ⟨.disposicion .final 2, some 22⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se establecerá el procedimiento para la presentación y aprobación de los planes especiales de reinversión.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF3.2 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.disposicion .final 3, some 2⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "La residencia se determinará con arreglo a la legislación del Estado miembro que corresponda, sin perjuicio de lo establecido en los convenios para evitar la doble imposición.",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF DF3.2 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.disposicion .final 3, some 2⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "de establecimiento permanente en territorio español, que sean residentes en un Estado que tenga suscrito con España un convenio para evitar la doble imposición con cláusula de intercambio de información. j) Los dividendos y participaciones en beneficios a que se refieren los",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF DF3.2 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .final 3, some 2⟩, tipo := .normaComunitaria,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "3.º Que ambas sociedades revistan alguna de las formas previstas en el anexo de la Directiva 90/435/CEE del Consejo, de 23 de julio de 1990, relativa al régimen aplicable a las sociedades matrices y filiales de Estados miembros diferentes, modificada por la Directiva 2003/123/CE del Consejo, de 22 de diciembre de 2003.",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DF3.2 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .final 3, some 2⟩, tipo := .normaComunitaria,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "de aplicación a las sociedades filiales que revistan una forma jurídica diferente de las previstas en el anexo de la directiva y a los dividendos distribuidos a una sociedad matriz que posea en el capital de una sociedad filial residente en",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DF3.2
  { precepto := ⟨.disposicion .final 3, some 2⟩, tipo := .normaConcreta,
    clase := .remision, motivo := none,
    fragmento := "de información tributaria de acuerdo con lo dispuesto en el apartado 3 de la disposición adicional primera de la Ley 36/2006, de Medidas para la Prevención del Fraude Fiscal, con el límite de 1.000 euros, que será aplicable sobre la totalidad",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF3.2
  { precepto := ⟨.disposicion .final 3, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En ningún caso será de aplicación lo dispuesto en las letras c), d), i) y j) del apartado anterior a los rendimientos y ganancias patrimoniales obtenidos a través de los países o territorios calificados reglamentariamente como paraísos fiscales.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF3.4 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.disposicion .final 3, some 4⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "consulares de España en el extranjero, cuando no proceda la aplicación de normas específicas derivadas de los tratados internacionales en los que España sea parte, se gravarán al 8 por ciento. d) Cuando se trate de rendimientos derivados de operaciones",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF DF3.4 Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.disposicion .final 3, some 4⟩, tipo := .tratado,
    clase := .mencion, motivo := some .condicionDeHecho,
    fragmento := "3.º Que ambas sociedades sean residentes fiscales en la Unión Europea y que, a efectos de un convenio para evitar la doble imposición sobre la renta concluido con un tercer Estado, no se consideren residentes de ese tercer Estado.",
    vigente := none,
    nota := "Mención: condición de hecho. un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF DF3.4 Mención: identifica el instrumento o el producto.
  { precepto := ⟨.disposicion .final 3, some 4⟩, tipo := .normaComunitaria,
    clase := .mencion, motivo := some .instrumento,
    fragmento := "2.º Que ambas sociedades revistan alguna de las formas previstas en el anexo de la Directiva 2003/49/CE.",
    vigente := none,
    nota := "Mención: identifica el instrumento o el producto." },
  -- cita LIRPF DF3.5 un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)
  { precepto := ⟨.disposicion .final 3, some 5⟩, tipo := .tratado,
    clase := .remision, motivo := none,
    fragmento := "No procederá practicar retención o ingreso a cuenta respecto de: a) Las rentas que estén exentas en virtud de lo dispuesto en el artículo 14 o en un convenio para evitar la doble imposición que resulte aplicable, sin perjuicio de la obligación de declarar prevista en el apartado 5 de este artículo.",
    vigente := none,
    nota := "un convenio para evitar la doble imposición, que prevalece (art. 5 y art. 89.1)" },
  -- cita LIRPF DF3.5
  { precepto := ⟨.disposicion .final 3, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá establecerse la obligación de practicar retención o ingreso a cuenta en estos supuestos.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF3.5
  { precepto := ⟨.disposicion .final 3, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "e) Las rentas que se establezcan reglamentariamente.»",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF3.6
  { precepto := ⟨.disposicion .final 3, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Los activos representativos de la participación en fondos propios de una entidad sólo se considerarán elementos patrimoniales afectos al establecimiento permanente cuando éste sea una sucursal registrada en el Registro mercantil y se cumplan los requisitos establecidos reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF4.1
  { precepto := ⟨.disposicion .final 4, some 1⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "compromisos por pensiones asumidos por las empresas, en los términos previstos en la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, y en su normativa de desarrollo, así como los derivados de las",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF5.2
  { precepto := ⟨.disposicion .final 5, some 2⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Las fechas y modalidades de percepción de las prestaciones serán fijadas libremente por partícipe o por el beneficiario, en los términos que reglamentariamente se determinen, y con las limitaciones que, en su caso, se establezcan en las especificaciones de los planes.»",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.3
  { precepto := ⟨.disposicion .final 5, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "No obstante, podrá anticiparse la percepción de la prestación correspondiente a partir de los sesenta años de edad, en los términos que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.3
  { precepto := ⟨.disposicion .final 5, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse condiciones para el mantenimiento o reanudación de las aportaciones a planes de pensiones en este supuesto.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.3
  { precepto := ⟨.disposicion .final 5, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse las condiciones bajo las cuales podrán reanudarse las aportaciones para jubilación con motivo del alta posterior en un Régimen de Seguridad Social por ejercicio o reanudación de actividad.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.3
  { precepto := ⟨.disposicion .final 5, some 3⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrá regularse el destino de las aportaciones para contingencias susceptibles de acaecer en las personas incursas en dichas situaciones.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.5
  { precepto := ⟨.disposicion .final 5, some 5⟩, tipo := .textoRefundido,
    clase := .remision, motivo := none,
    fragmento := "pensiones asumidos constituirá infracción en materia laboral de carácter muy grave, en los términos prevenidos en el Texto Refundido de la Ley sobre Infracciones y Sanciones en el Orden Social, aprobado por el Real Decreto Legislativo 5/2000, de 4 de agosto. En",
    vigente := none,
    nota := "" },
  -- cita LIRPF DF5.5
  { precepto := ⟨.disposicion .final 5, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "d) Deberán individualizarse las inversiones correspondientes a cada póliza en los términos que se establezcan reglamentariamente.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.5
  { precepto := ⟨.disposicion .final 5, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Si existiese déficit en la cobertura de dichas provisiones, tal déficit no será repercutible en el derecho de rescate, salvo en los casos que reglamentariamente se determinen.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.5
  { precepto := ⟨.disposicion .final 5, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se fijarán las condiciones que han de cumplir los contratos de seguro a los que se refiere esta disposición, incluidos los instrumentados entre las mutualidades de previsión social y sus mutualistas en su condición de tomadores del seguro o asegurados.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.5
  { precepto := ⟨.disposicion .final 5, some 5⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "En todo caso, las condiciones que se establezcan reglamentariamente, deberán ser homogéneas, actuarial y financieramente con las normas aplicables a los compromisos por pensiones formalizados mediante planes de pensiones.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.6
  { precepto := ⟨.disposicion .final 5, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Las prestaciones del plan de pensiones deberán ser en forma de renta, salvo que, por circunstancias excepcionales, y en los términos y condiciones que reglamentariamente se establezcan, puedan percibirse en forma de capital.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.6
  { precepto := ⟨.disposicion .final 5, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente podrán establecerse especificaciones en relación con las contingencias por las que pueden satisfacerse las prestaciones, a las que se refiere el apartado 6 del artículo 8 de esta Ley.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.6
  { precepto := ⟨.disposicion .final 5, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "Reglamentariamente se determinarán los supuestos en los que podrán hacerse efectivos los derechos consolidados en el plan de pensiones por parte de las personas con discapacidad, de acuerdo con lo previsto en el apartado 8 del artículo 8 de la presente Ley.",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.6
  { precepto := ⟨.disposicion .final 5, some 6⟩, tipo := .reglamentoEjecutivo,
    clase := .remision, motivo := none,
    fragmento := "de personas con discapacidad que cumplan los requisitos previstos en los anteriores apartados y los que se establezcan reglamentariamente. Los límites establecidos serán conjuntos para todos los sistemas de previsión social en esta disposición de las",
    vigente := some "BOE-A-2007-6820",
    nota := "" },
  -- cita LIRPF DF5.8 Mención: modifica o deroga otra ley.
  { precepto := ⟨.disposicion .final 5, some 8⟩, tipo := .reglamentoEjecutivo,
    clase := .mencion, motivo := some .modificaOtraLey,
    fragmento := "la disposición final segunda del Texto Refundido de la Ley de Regulación de los Planes y Fondos de Pensiones, aprobado por Real Decreto Legislativo 1/2002, de 29 de noviembre, con la siguiente redacción: «Las Cortes Generales y las Asambleas Legislativas",
    vigente := none,
    nota := "Mención: modifica o deroga otra ley." },
  -- cita LIRPF DF6 la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .final 6, none⟩, tipo := .leyPresupuestos,
    clase := .remision, motivo := none,
    fragmento := "a Ley de Presupuestos Generales del Estado podrá modificar, de conformidad con lo previsto en el apartado 7 del artículo 134 de la Constitución Española: a) La escala y los tipos del impuesto y las deducciones en la cuota.",
    vigente := none,
    nota := "la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" },
  -- cita LIRPF DF6 la Constitución, art. 96 (tratados) o art. 134.7 (escala y tipos por ley)
  { precepto := ⟨.disposicion .final 6, none⟩, tipo := .constitucion,
    clase := .remision, motivo := none,
    fragmento := "a Ley de Presupuestos Generales del Estado podrá modificar, de conformidad con lo previsto en el apartado 7 del artículo 134 de la Constitución Española: a) La escala y los tipos del impuesto y las deducciones en la cuota.",
    vigente := none,
    nota := "la Constitución, art. 96 (tratados) o art. 134.7 (escala y tipos por ley)" },
  -- cita LIRPF DF8.1 Mención: fija un plazo o una fecha por referencia a otra ley: la entrada en vigor de la habilitación no es una remisión a una regla. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos
  { precepto := ⟨.disposicion .final 8, some 1⟩, tipo := .leyPresupuestos,
    clase := .mencion, motivo := some .plazoDeOtraLey,
    fragmento := "No obstante, las habilitaciones a la Ley de Presupuestos Generales del Estado y la disposición final primera de esta Ley entrarán en vigor el día siguiente al de la publicación de esta Ley en el «Boletín Oficial del Estado».",
    vigente := none,
    nota := "Mención: fija un plazo o una fecha por referencia a otra ley: la entrada en vigor de la habilitación no es una remisión a una regla. la Ley de Presupuestos Generales del Estado, que puede modificar los preceptos" }
]

/-- Citas de un artículo (por su clave tal y como la escribe el texto: «5», «81bis»). -/
def deArticulo (clave : String) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .articulo clave)

/-- Citas de una disposición, por su tipo y su número (DA 1.ª, DT 4.ª...). -/
def deDisposicion (tipo : TipoDisposicion) (n : Nat) : List Remision :=
  todas.filter (fun r => r.precepto.lugar == .disposicion tipo n)

/-- Las citas que son remisión. -/
def remisiones : List Remision := todas.filter (·.clase == .remision)

/-- Las citas que son simple mención. -/
def menciones : List Remision := todas.filter (·.clase == .mencion)

/-- Artículos que remiten a un tipo de norma (sin repetir), en el orden del texto. -/
def articulosQueRemitenA (t : Tipo) : List String :=
  (todas.filterMap (fun r => match r.precepto.lugar with
    | .articulo c => if r.tipo == t && r.clase == .remision then some c else none
    | _ => none)).eraseDups

/-- Preceptos con alguna remisión (artículos y disposiciones, sin repetir). -/
def preceptosQueRemiten : List Lugar := (remisiones.map (·.precepto.lugar)).eraseDups

/-- ¿Remite el artículo `clave` a una norma del tipo `t`? -/
def Remite (clave : String) (t : Tipo) : Prop := (deArticulo clave).any (·.tipo == t) = true

instance (clave : String) (t : Tipo) : Decidable (Remite clave t) :=
  inferInstanceAs (Decidable (_ = true))

/-- ¿Menciona el artículo `clave` una norma del tipo `t`? -/
def Menciona (clave : String) (t : Tipo) : Prop :=
  (deArticulo clave).any (fun r => r.tipo == t && r.clase == .mencion) = true

instance (clave : String) (t : Tipo) : Decidable (Menciona clave t) :=
  inferInstanceAs (Decidable (_ = true))

/-- Normas vigentes (identificador BOE) que desarrollan el artículo `clave`. -/
def vigentesDe (clave : String) : List String :=
  ((deArticulo clave).filterMap (·.vigente)).eraseDups

/-- Título de cada norma vigente del registro. -/
def tituloDeNorma : String → Option String
  | "BOE-A-2007-6820" => some "Real Decreto 439/2007, de 30 de marzo, por el que se aprueba el Reglamento del Impuesto sobre la Renta de las Personas Físicas y se modifica el Reglamento de Planes y Fondos de Pensiones, aprobado por Real Decreto 304/2004, de 20 de febrero"
  | _ => none

/-! ## Comprobaciones -/

/-- El art. 5 remite a la Constitución: los tratados prevalecen por el art. 96 CE. -/
example : Remite "5" .constitucion = true := by decide

/-- El art. 5 no remite a ninguna ley orgánica. -/
example : Remite "5" .leyOrganica = false := by decide

/-- El art. 7 menciona un convenio para evitar la doble imposición como condición de hecho. -/
example : Menciona "7" .tratado = true := by decide

/-- El art. 7 sí remite al reglamento del impuesto, que es el que desarrolla sus exenciones. -/
example : Remite "7" .reglamentoEjecutivo = true := by decide

/-- La DA 1.ª remite al texto refundido de los planes y fondos de pensiones. -/
example : (deDisposicion .adicional 1).any (·.tipo == .textoRefundido) = true := by decide

/-- La disposición derogatoria 2.ª solo menciona lo que deroga. -/
example : (deDisposicion .derogatoria 2).all (·.clase == .mencion) = true := by decide

/-- El registro tiene 340 citas externas. Si cambia, el TSV se ha tocado: revisa este mapa. -/
theorem total_citas : todas.length = 340 := by decide

/-- De las 340 citas, 270 son remisiones y 70 menciones. -/
theorem reparto_de_clases : remisiones.length = 270 ∧ menciones.length = 70 := by
  decide

/-- Toda cita está en una de las dos clases: no hay ninguna sin clasificar. -/
theorem las_dos_clases_agotan_el_registro :
    remisiones.length + menciones.length = todas.length := by decide

/-- Toda mención dice su motivo; sin él, la fila del TSV no se acepta. -/
theorem toda_mencion_dice_su_motivo :
    todas.all (fun r => r.clase != .mencion || r.motivo.isSome) = true := by decide

/-- Ninguna remisión lleva motivo de mención: las clases no se solapan. -/
theorem solo_las_menciones_llevan_motivo :
    todas.all (fun r => r.motivo.isNone || r.clase == .mencion) = true := by decide

/-- Las 174 remisiones al reglamento son el grueso del registro: el IRPF se desarrolla
por el Reglamento del impuesto (RD 439/2007). -/
theorem el_reglamento_es_el_desarrollo_de_la_ley :
    (todas.filter (fun r => r.tipo == .reglamentoEjecutivo && r.clase == .remision)).length
      = 174 := by decide

/-- Los convenios de doble imposición se citan casi siempre como condición de hecho
(11 menciones frente a 2 remisiones): la ley no los desarrolla, los presupone. -/
theorem los_convenios_se_mencionan_mas_de_lo_que_se_remiten :
    (todas.filter (fun r => r.tipo == .tratado && r.clase == .mencion)).length
      > (todas.filter (fun r => r.tipo == .tratado && r.clase == .remision)).length := by decide

/-- Las disposiciones derogatorias solo mencionan lo que derogan: DD2 no
remiten a norma ninguna. -/
theorem las_derogatorias_no_remiten :
    (todas.filter (fun r => r.precepto.lugar.esDerogatoria)).all (·.clase == .mencion) = true := by
  decide

/-- Artículos que remiten al reglamento del impuesto, en el orden del texto. -/
theorem articulos_que_remiten_al_reglamento :
    articulosQueRemitenA .reglamentoEjecutivo = ["7", "14", "16", "17", "18", "19", "23", "25", "26", "29", "30", "31", "32", "35", "37", "38", "42", "43", "51", "60", "68", "81", "81bis", "90", "92", "93", "94", "95bis", "95ter", "96", "97", "98", "99", "100", "101", "104", "105"] := by decide

/-- Preceptos con alguna remisión (no con meras menciones), en el orden del texto. -/
theorem preceptos_con_remision : preceptosQueRemiten = [.articulo "3", .articulo "5", .articulo "7", .articulo "9", .articulo "14", .articulo "16", .articulo "17", .articulo "18", .articulo "19", .articulo "23", .articulo "25", .articulo "26", .articulo "27", .articulo "28", .articulo "29", .articulo "30", .articulo "31", .articulo "32", .articulo "35", .articulo "37", .articulo "38", .articulo "41", .articulo "42", .articulo "43", .articulo "51", .articulo "54", .articulo "56", .articulo "60", .articulo "68", .articulo "81", .articulo "81bis", .articulo "89", .articulo "90", .articulo "92", .articulo "93", .articulo "94", .articulo "95bis", .articulo "95ter", .articulo "96", .articulo "97", .articulo "98", .articulo "99", .articulo "100", .articulo "101", .articulo "102", .articulo "103", .articulo "104", .articulo "105", .articulo "107", .disposicion .adicional 1, .disposicion .adicional 3, .disposicion .adicional 9, .disposicion .adicional 10, .disposicion .adicional 11, .disposicion .adicional 13, .disposicion .adicional 22, .disposicion .adicional 24, .disposicion .adicional 25, .disposicion .adicional 26, .disposicion .adicional 30, .disposicion .adicional 31, .disposicion .adicional 35, .disposicion .adicional 38, .disposicion .adicional 42, .disposicion .adicional 43, .disposicion .adicional 45, .disposicion .adicional 47, .disposicion .adicional 48, .disposicion .adicional 49, .disposicion .adicional 53, .disposicion .adicional 56, .disposicion .adicional 57, .disposicion .adicional 58, .disposicion .adicional 59, .disposicion .adicional 64, .disposicion .adicional 66, .disposicion .adicional 67, .disposicion .transitoria 7, .disposicion .transitoria 12, .disposicion .transitoria 14, .disposicion .transitoria 19, .disposicion .final 2, .disposicion .final 3, .disposicion .final 4, .disposicion .final 5, .disposicion .final 6] := by decide

/-- Toda norma vigente citada en el registro tiene título conocido (está en `fuentes/es/`). -/
theorem vigentes_conocidas : todas.all (fun r => match r.vigente with
    | some v => (tituloDeNorma v).isSome
    | none => true) = true := by decide

end LeyEspanola.IRPF.Remisiones
