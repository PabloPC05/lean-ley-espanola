import LeyEspanola.ISD.Tipos

open LeyEspanola.ISD

/-!
# Impuesto sobre Sucesiones y Donaciones (Ley 29/1987)

Formaliza la **Ley 29/1987, de 18 de diciembre, del Impuesto sobre Sucesiones y Donaciones** (LISD),
texto consolidado del `BOE-A-1987-28141` a 28/12/2022. Todos los importes y porcentajes están
tomados de ese texto, no de memoria: la tabla de la tarifa es la del art. 21.2, la de coeficientes
la del art. 22.2 y las cuantías de las reducciones las del art. 20.

Se formaliza:
* la naturaleza y el objeto ([LISD 1]), el ámbito territorial ([LISD 2.1]) y la cesión
  ([LISD 2.2]);
* el hecho imponible ([LISD 3.1]), la exclusión de las personas jurídicas ([LISD 3.2]) y las
  presunciones ([LISD 4.1], [LISD 4.2], [LISD 4.3]);
* los sujetos pasivos ([LISD 5]), la obligación personal ([LISD 6.1], [LISD 6.2], [LISD 6.3]) y la
  real ([LISD 7]), y los responsables subsidiarios ([LISD 8.1], [LISD 8.2]);
* la base imponible: valoración del art. 9 en su redacción de la Ley 11/2021 ([LISD 9.1],
  [LISD 9.2], [LISD 9.3], [LISD 9.4], [LISD 9.5]), método de determinación ([LISD 10]), adición de
  bienes ([LISD 11.1], [LISD 11.2], [LISD 11.3], [LISD 11.4], [LISD 11.5]), cargas ([LISD 12],
  [LISD 16]), deudas ([LISD 13.1], [LISD 13.2], [LISD 17]), gastos ([LISD 14.a], [LISD 14.b]), ajuar
  doméstico ([LISD 15]) y comprobación de valores ([LISD 18.1], [LISD 18.2], [LISD 18.3],
  [LISD 18.4]);
* la base liquidable: orden de las reducciones ([LISD 20.1]), reducciones estatales mortis causa
  ([LISD 20.2.a], [LISD 20.2.b], [LISD 20.2.c]), transmisiones sucesivas ([LISD 20.3]), obligación
  real ([LISD 20.4]), donaciones ([LISD 20.5]), empresa familiar donada ([LISD 20.6]) y Patrimonio
  Histórico ([LISD 20.7]);
* la tarifa estatal con sus dieciséis tramos ([LISD 21.2]) y su aplicación ([LISD 21.1],
  [LISD 21.3]);
* la cuota tributaria: coeficientes multiplicadores ([LISD 22.1], [LISD 22.2]), reglas del
  patrimonio preexistente ([LISD 22.3]) y obligación real ([LISD 22.4]);
* la deducción por doble imposición ([LISD 23.1], [LISD 23.2]), la bonificación de Ceuta y Melilla
  ([LISD 23 bis.1], [LISD 23 bis.2], [LISD 23 bis.3], [LISD 23 bis.4]), el devengo ([LISD 24.1],
  [LISD 24.2], [LISD 24.3]) y la prescripción ([LISD 25.1], [LISD 25.2]);
* las normas especiales: usufructo, nuda propiedad y demás instituciones ([LISD 26.a], [LISD 26.b],
  [LISD 26.c], [LISD 26.d], [LISD 26.e], [LISD 26.f]), partición y excesos de adjudicación
  ([LISD 27.1], [LISD 27.2], [LISD 27.3]), repudiación y renuncia ([LISD 28.1], [LISD 28.2],
  [LISD 28.3]), donaciones con causa onerosa ([LISD 29]) y acumulación de donaciones ([LISD 30.1],
  [LISD 30.2], [LISD 30.3]);
* las obligaciones formales y la gestión: declaración ([LISD 31.1], [LISD 31.2]), deberes de
  información ([LISD 32.1] a [LISD 32.7]), efectos de la falta de presentación ([LISD 33]),
  competencia y autoliquidación ([LISD 34.1], [LISD 34.2], [LISD 34.3], [LISD 34.4]),
  liquidaciones parciales ([LISD 35.1], [LISD 35.2], [LISD 35.3]), pago ([LISD 36.1], [LISD 36.3]),
  aplazamiento y fraccionamiento ([LISD 38.1], [LISD 38.2], [LISD 38.3], [LISD 39.1], [LISD 39.2],
  [LISD 39.3], [LISD 39.4]) y régimen sancionador ([LISD 40.1], [LISD 40.2]);
* la cesión del rendimiento ([LISD DA1]) y la adecuación a la doctrina del TJUE
  ([LISD DA2.Uno.1], [LISD DA2.Uno.2], [LISD DA2.Uno.3], [LISD DA2.Dos]).

Simplificaciones:
* Los importes son `Centimos` y los tipos `PuntosBasicos` (`LeyEspanola.ISD.Tipos`), de modo que
  toda la aritmética es entera y decidible; los porcentajes se truncan al céntimo inferior.
  Caso: el 7,65 % de 7.993,46 € da 611,49 € por truncamiento y la tabla del BOE publica 611,50 €,
  redondeado al céntimo; la diferencia es de un céntimo y se documenta en
  `cuotasAcumuladasCoherentes`.
  Fuente: LISD art. 21.2 (BOE-A-1987-28141), que publica cuotas acumuladas ya redondeadas.
* Los grados de parentesco se modelan con el grupo del art. 20.2.a) y no con la relación familiar:
  el grupo determina a la vez la reducción ([LISD 20.2.a]), el coeficiente ([LISD 22.2]) y la
  bonificación de Ceuta y Melilla ([LISD 23 bis.1]).
  Caso: un nieto de 30 años es Grupo II y un sobrino es Grupo III, sin que el modelo necesite el
  árbol genealógico.
  Fuente: LISD arts. 20.2.a) y 22.2.
* Las liquidaciones no se modelan: se formalizan las magnitudes que la ley manda calcular (base
  imponible, base liquidable, cuota íntegra, cuota tributaria y deuda) y no el procedimiento
  administrativo de giro.
  Caso: el art. 34.1 atribuye la competencia a las Delegaciones de Hacienda y se modela como
  predicado, no como expediente.
  Fuente: LISD art. 34.1.
* Los plazos de presentación ([LISD 31.1]) no se fijan como cifras: la ley los remite «a los plazos
  y a la forma que reglamentariamente se fijen» y el Reglamento del Impuesto (Real Decreto
  1629/1991) no forma parte del texto consolidado de esta ley que se maneja aquí, de modo que son
  un parámetro (`PlazoPresentacion`).
  Caso: con un reglamento que fije seis meses, la presentación al séptimo mes está fuera de plazo;
  con uno que fije ocho, está en plazo.
  Fuente: LISD art. 31.1 («en los plazos y en la forma que reglamentariamente se fijen»).

No formalizado:
- [LISD 19] no formalizado: derogado por la disposición derogatoria única.f) de la Ley 25/1998, de
  13 de julio, de modo que no queda regla que formalizar (el precepto figura como «(Derogado)» en el
  texto consolidado).
- [LISD 36.2] no formalizado: declarado inconstitucional y nulo por la STC 111/2006, de 5 de abril,
  que el texto consolidado recoge como «(Anulado)»; no hay regla vigente que formalizar.
- [LISD 37] no formalizado: se limita a remitir el aplazamiento y el fraccionamiento a las normas
  del Reglamento General de Recaudación, sin regla propia; lo que la ley sí fija se formaliza en
  [LISD 38.1], [LISD 38.2] y [LISD 39.1].
- Las disposiciones transitorias primera a sexta y las disposiciones finales primera a cuarta quedan
  fuera del ámbito de este módulo, que cubre los arts. 1 a 40 y las disposiciones adicionales
  primera y segunda.
-/

namespace LeyEspanola.ISD.SucesionesYDonaciones

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 26.a): el usufructo vitalicio vale el 70 % «cuando el usufructuario cuente menos de veinte
  años», «minorando [...] en la proporción de un 1 por 100 menos por cada año más». `true` = a los
  veinte años ya se descuenta el primer punto, de modo que el valor es `89 - edad` (lectura
  adoptada, que es la de la práctica administrativa); `false` = los veinte años todavía valen el
  70 % y el primer descuento llega a los veintiuno, de modo que el valor es `90 - edad` (lectura
  literal).
  Caso: usufructuario vitalicio de 20 años sobre bienes de 100.000 €: con `true` el usufructo vale
  69.000 € y la nuda propiedad 31.000 €; con `false`, 70.000 € y 30.000 €.
  Fuente: LISD art. 26.a) (BOE-A-1987-28141), que no precisa si el año vigésimo es ya «año más». -/
  usufructoVitalicioDesdeVeinte : Bool := true
  /-- Art. 20.2.c), párrafo tercero: la reducción del 95 % de la vivienda habitual tiene «el límite de
  122.606,47 euros para cada sujeto pasivo». `true` = el límite se aplica a la reducción resultante
  (lectura adoptada: el límite acompaña a «la reducción»); `false` = se aplica al valor sobre el que
  se calcula, de modo que la reducción máxima sería el 95 % de 122.606,47 €.
  Caso: vivienda habitual valorada en 200.000 €: con `true` la reducción es 122.606,47 €; con
  `false`, el 95 % de 122.606,47 €, 116.476,14 €.
  Fuente: LISD art. 20.2.c) (BOE-A-1987-28141). -/
  limiteViviendaSobreReduccion : Bool := true
  /-- Art. 15: base sobre la que se aplica el 3 % del ajuar doméstico. `true` = el porcentaje se aplica al
  «importe del caudal relicto del causante» entero (lectura adoptada, literal); `false` = se aplica al caudal
  relicto una vez excluidos los bienes que no son susceptibles de ajuar doméstico (inmuebles, dinero y
  valores), de modo que el ajuar solo alcanza a los bienes muebles de la casa.
  Caso: caudal relicto de 300.000 € que consiste en la vivienda habitual y cuentas bancarias: con `true` el
  ajuar es el 3 % de 300.000 €, 9.000 €; con `false` no queda base susceptible de ajuar y el ajuar es 0 €.
  Fuente: [LISD 15] (LISD art. 15, BOE-A-1987-28141), que aplica el porcentaje al «importe del caudal
  relicto» sin excluir bienes. -/
  ajuarSobreTodoElCaudalRelicto : Bool := true

/-! ## Naturaleza y ámbito territorial (arts. 1 y 2) -/

/-- Un incremento patrimonial a los efectos del art. 1. -/
structure IncrementoPatrimonial where
  /-- El incremento se obtiene a título lucrativo. -/
  lucrativo : Bool := true
  /-- El titular del incremento es una persona física. -/
  titularPersonaFisica : Bool := true
  deriving DecidableEq, Repr

/-- [LISD 1] El impuesto, «de naturaleza directa y subjetiva, grava los incrementos patrimoniales
obtenidos a título lucrativo por personas físicas». Naturaleza y objeto no añaden regla propia más
allá de estos dos requisitos, que se comprueban en `Sujeto` ([LISD 3]). -/
def IncrementoPatrimonial.Gravado (i : IncrementoPatrimonial) : Prop :=
  i.lucrativo = true ∧ i.titularPersonaFisica = true

instance (i : IncrementoPatrimonial) : Decidable i.Gravado := by
  unfold IncrementoPatrimonial.Gravado; infer_instance

example : IncrementoPatrimonial.Gravado ⟨true, true⟩ := by decide
example : ¬ IncrementoPatrimonial.Gravado ⟨false, true⟩ := by decide
example : ¬ IncrementoPatrimonial.Gravado ⟨true, false⟩ := by decide

/-- Territorio a efectos del art. 2.1. -/
inductive Territorio where
  /-- Territorio español de régimen común. -/
  | comun
  /-- Territorios Históricos del País Vasco, con Concierto Económico. -/
  | foralPaisVasco
  /-- Comunidad Foral de Navarra, con Convenio Económico. -/
  | foralNavarra
  /-- Fuera del territorio español. -/
  | extranjero
  deriving DecidableEq, Repr

/-- [LISD 2.1] El impuesto «se exigirá en todo el territorio español, sin perjuicio de lo dispuesto en
los regímenes tributarios forales de Concierto y Convenio Económico vigentes en los Territorios
Históricos del País Vasco y la Comunidad Foral de Navarra, respectivamente, y de lo dispuesto en los
Tratados o Convenios internacionales que hayan pasado a formar parte del ordenamiento interno». El
tratado se recibe como dato: si se aplica, desplaza la exacción por este impuesto. -/
def ExigibleEn (t : Territorio) (tratadoInternacionalAplicable : Bool) : Prop :=
  t = .comun ∧ tratadoInternacionalAplicable = false

instance (t : Territorio) (tratado : Bool) : Decidable (ExigibleEn t tratado) := by
  unfold ExigibleEn; infer_instance

example : ExigibleEn .comun false := by decide
example : ¬ ExigibleEn .foralNavarra false := by decide
example : ¬ ExigibleEn .foralPaisVasco false := by decide
example : ¬ ExigibleEn .extranjero false := by decide
example : ¬ ExigibleEn .comun true := by decide

/-- [LISD 2.2] Datos de la cesión del impuesto a las Comunidades Autónomas: la cesión se rige por las
normas reguladoras de la Cesión de Tributos del Estado y tiene «el alcance y condiciones que para
cada una de ellas establezca su específica Ley de Cesión». De ahí que la normativa autonómica solo
desplace a la estatal cuando la Comunidad ha regulado y la norma le resulta aplicable. -/
structure NormaAutonomica where
  /-- La Comunidad Autónoma ha aprobado sus propias reducciones, escala o coeficientes. -/
  regula : Bool := false
  /-- La normativa propia resulta aplicable a este sujeto pasivo por los puntos de conexión. -/
  aplicable : Bool := true
  deriving DecidableEq, Repr

/-- [LISD 2.2] [LISD 20.1] [LISD 21.1] [LISD 22.1] La normativa propia de la Comunidad se aplica solo
si la Comunidad ha regulado y la norma le resulta aplicable al sujeto pasivo. -/
def NormaAutonomica.SeAplica (n : NormaAutonomica) : Prop :=
  n.regula = true ∧ n.aplicable = true

instance (n : NormaAutonomica) : Decidable n.SeAplica := by
  unfold NormaAutonomica.SeAplica; infer_instance

example : NormaAutonomica.SeAplica ⟨true, true⟩ := by decide
/-- Una Comunidad que no ha regulado nada no desplaza la norma estatal ([LISD 20.2]). -/
example : ¬ NormaAutonomica.SeAplica ⟨false, true⟩ := by decide
/-- Una norma autonómica que no resulta aplicable tampoco desplaza la estatal: es la segunda
condición del art. 20.2 («o no resultase aplicable a los sujetos pasivos la normativa propia de la
Comunidad»). -/
example : ¬ NormaAutonomica.SeAplica ⟨true, false⟩ := by decide

/-! ## Hecho imponible (arts. 3 y 4) -/

/-- [LISD 3.1] Modalidades del hecho imponible. -/
inductive HechoImponible where
  /-- [LISD 3.1.a] Adquisición de bienes y derechos por herencia, legado o cualquier otro título
  sucesorio. -/
  | herencia
  /-- [LISD 3.1.b] Adquisición de bienes y derechos por donación o cualquier otro negocio jurídico a
  título gratuito, «inter vivos». -/
  | donacion
  /-- [LISD 3.1.c] Percepción de cantidades por los beneficiarios de contratos de seguros sobre la
  vida, cuando el contratante sea persona distinta del beneficiario. -/
  | seguroVida
  deriving DecidableEq, Repr

/-- Datos de una adquisición a efectos del hecho imponible. -/
structure Hecho where
  via : HechoImponible
  /-- [LISD 3.1.c] El contratante del seguro es persona distinta del beneficiario. -/
  contratanteDistintoDelBeneficiario : Bool := true
  /-- [LISD 3.1.c] El supuesto está «expresamente regulado en el artículo 16.2, a), de la Ley del
  Impuesto sobre la Renta de las Personas Físicas», que la ley exceptúa. -/
  exceptuadoIRPF : Bool := false
  /-- [LISD 3.2] El adquirente es persona jurídica. -/
  adquirentePersonaJuridica : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 3.1] [LISD 3.2] Sujeción al impuesto: los incrementos lucrativos de las personas físicas
por los tres títulos del art. 3.1, con la salvedad del seguro en que el contratante es el propio
beneficiario o en que la LIRPF exceptúa el supuesto. Los incrementos «obtenidos por personas
jurídicas, no están sujetos a este impuesto y se someterán al Impuesto sobre Sociedades». -/
def Sujeto (h : Hecho) : Prop :=
  h.adquirentePersonaJuridica = false ∧
    (h.via ≠ .seguroVida ∨
      (h.contratanteDistintoDelBeneficiario = true ∧ h.exceptuadoIRPF = false))

instance (h : Hecho) : Decidable (Sujeto h) := by
  unfold Sujeto; infer_instance

example : Sujeto { via := .herencia } := by decide
example : Sujeto { via := .donacion } := by decide
/-- Un seguro sobre la vida con contratante distinto del beneficiario está sujeto ([LISD 3.1.c]). -/
example : Sujeto ⟨.seguroVida, true, false, false⟩ := by decide
/-- Si el contratante es el propio beneficiario no hay hecho imponible: el art. 3.1.c) exige que
«el contratante sea persona distinta del beneficiario». -/
example : ¬ Sujeto ⟨.seguroVida, false, false, false⟩ := by decide
/-- El supuesto expresamente regulado en la LIRPF queda fuera ([LISD 3.1.c]). -/
example : ¬ Sujeto ⟨.seguroVida, true, true, false⟩ := by decide
/-- Una donación a una persona jurídica no está sujeta: tributa por el Impuesto sobre Sociedades
([LISD 3.2]). -/
example : ¬ Sujeto ⟨.donacion, true, false, true⟩ := by decide

/-- [LISD 4.1] Datos de la presunción de transmisión lucrativa: de los registros fiscales o de los
datos de la Administración resulta la disminución del patrimonio de una persona y, «simultáneamente o
con posterioridad, pero siempre dentro del plazo de prescripción del artículo 25», el incremento
patrimonial correspondiente en el cónyuge, descendientes, herederos o legatarios. -/
structure PresuncionTransmision where
  disminucionDelPatrimonio : Bool := false
  incrementoEnConyugeDescendienteHerederoOLegatario : Bool := false
  dentroDelPlazoDePrescripcion : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 4.1] Se presume la transmisión lucrativa si concurren las tres circunstancias. -/
def PresuncionTransmision.SePresume (p : PresuncionTransmision) : Prop :=
  p.disminucionDelPatrimonio = true ∧
    p.incrementoEnConyugeDescendienteHerederoOLegatario = true ∧
      p.dentroDelPlazoDePrescripcion = true

instance (p : PresuncionTransmision) : Decidable p.SePresume := by
  unfold PresuncionTransmision.SePresume; infer_instance

example : PresuncionTransmision.SePresume ⟨true, true, true⟩ := by decide
/-- Fuera del plazo de prescripción del art. 25 no hay presunción ([LISD 4.1]). -/
example : ¬ PresuncionTransmision.SePresume ⟨true, true, false⟩ := by decide
/-- Un incremento en un extraño no entra en la presunción: la ley enumera cónyuge, descendientes,
herederos o legatarios. -/
example : ¬ PresuncionTransmision.SePresume ⟨true, false, true⟩ := by decide

/-- [LISD 4.2] Compra hecha por los ascendientes como representantes de descendientes menores de edad. -/
structure CompraPorAscendiente where
  descendienteMenorDeEdad : Bool := true
  /-- Se prueba «la previa existencia de bienes o medios suficientes del menor para realizarla y su
  aplicación a este fin». -/
  bienesDelMenorSuficientesYAplicados : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 4.2] Se presume transmisión lucrativa a favor del menor «por el valor de los bienes o
derechos transmitidos, a menos que se pruebe» la suficiencia y aplicación de bienes del menor. -/
def CompraPorAscendiente.SePresume (c : CompraPorAscendiente) : Prop :=
  c.descendienteMenorDeEdad = true ∧ c.bienesDelMenorSuficientesYAplicados = false

instance (c : CompraPorAscendiente) : Decidable c.SePresume := by
  unfold CompraPorAscendiente.SePresume; infer_instance

example : CompraPorAscendiente.SePresume ⟨true, false⟩ := by decide
/-- Si se prueba que el menor tenía bienes y los aplicó a la compra, no hay presunción ([LISD 4.2]). -/
example : ¬ CompraPorAscendiente.SePresume ⟨true, true⟩ := by decide
/-- La presunción del art. 4.2 es para descendientes menores de edad. -/
example : ¬ CompraPorAscendiente.SePresume ⟨false, false⟩ := by decide

/-- [LISD 4.3] Tramitación de una presunción: las del art. 4 «se pondrán en conocimiento de los
interesados para que puedan formular cuantas alegaciones y pruebas estimen convenientes a su derecho,
antes de girar las liquidaciones correspondientes». -/
structure TramitacionPresuncion where
  puestaEnConocimientoDelInteresado : Bool := false
  liquidacionGirada : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 4.3] La liquidación solo puede girarse después de haber puesto la presunción en conocimiento
del interesado. -/
def TramitacionPresuncion.Conforme (t : TramitacionPresuncion) : Prop :=
  t.liquidacionGirada = false ∨ t.puestaEnConocimientoDelInteresado = true

instance (t : TramitacionPresuncion) : Decidable t.Conforme := by
  unfold TramitacionPresuncion.Conforme; infer_instance

example : TramitacionPresuncion.Conforme ⟨true, true⟩ := by decide
example : TramitacionPresuncion.Conforme ⟨false, false⟩ := by decide
/-- Girar la liquidación sin comunicar la presunción no es conforme al art. 4.3. -/
example : ¬ TramitacionPresuncion.Conforme ⟨false, true⟩ := by decide

/-- [LISD 4.3] Una liquidación girada sin comunicación previa no es conforme, cualquiera que sea el
número de presunciones apreciadas. -/
theorem liquidacion_sin_comunicacion_no_es_conforme (t : TramitacionPresuncion)
    (hgirada : t.liquidacionGirada = true)
    (hsinComunicar : t.puestaEnConocimientoDelInteresado = false) : ¬ t.Conforme := by
  unfold TramitacionPresuncion.Conforme
  rw [hgirada, hsinComunicar]
  simp

/-! ## Sujetos pasivos y responsables (arts. 5 a 8) -/

/-- [LISD 5] Contribuyente que corresponde a cada modalidad. -/
inductive Contribuyente where
  /-- [LISD 5.a] En las adquisiciones «mortis causa», los causahabientes. -/
  | causahabiente
  /-- [LISD 5.b] En las donaciones y demás transmisiones lucrativas «inter vivos» equiparables, el
  donatario o el favorecido por ellas. -/
  | donatario
  /-- [LISD 5.c] En los seguros sobre la vida, los beneficiarios. -/
  | beneficiarioDelSeguro
  deriving DecidableEq, Repr

/-- [LISD 5] Contribuyente de cada hecho imponible. -/
def contribuyente : HechoImponible → Contribuyente
  | .herencia => .causahabiente
  | .donacion => .donatario
  | .seguroVida => .beneficiarioDelSeguro

/-- [LISD 5] La ley llama a tributar «a título de contribuyentes, cuando sean personas físicas». -/
def EsContribuyente (personaFisica : Bool) : Prop := personaFisica = true

instance (b : Bool) : Decidable (EsContribuyente b) := by
  unfold EsContribuyente; infer_instance

example : EsContribuyente true := by decide
example : ¬ EsContribuyente false := by decide

/-- [LISD 5] En el seguro sobre la vida el contribuyente es el beneficiario y no el contratante ni el
asegurado: el art. 3.1.c) grava «la percepción de cantidades por los beneficiarios». -/
theorem el_contribuyente_del_seguro_es_el_beneficiario :
    contribuyente .seguroVida = .beneficiarioDelSeguro ∧
      contribuyente .herencia = .causahabiente := by
  decide

/-- Situación del contribuyente a efectos de los arts. 6 y 7. -/
structure SituacionContribuyente where
  /-- [LISD 6.1] Tiene su residencia habitual en España. -/
  residenciaHabitualEnEspana : Bool := false
  /-- [LISD 6.3] Es representante o funcionario del Estado español en el extranjero. -/
  representanteOFuncionarioEnElExtranjero : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 6] [LISD 7] Modalidad de sujeción. -/
inductive Obligacion where
  /-- [LISD 6.1] Obligación personal. -/
  | personal
  /-- [LISD 7] Obligación real. -/
  | real
  deriving DecidableEq, Repr

/-- [LISD 6.1] [LISD 6.2] [LISD 6.3] [LISD 7] Hay obligación personal si el contribuyente tiene su
residencia habitual en España o si es representante o funcionario del Estado español en el extranjero, a
los que el art. 6.3 somete «por obligación personal, atendiendo a idénticas circunstancias y condiciones
que las establecidas para tales sujetos pasivos en las normas del Impuesto sobre la Renta de las Personas
Físicas»; en los demás casos, obligación real. El art. 6.2 remite la determinación de la residencia
habitual a las normas de la LIRPF, que aquí se recibe como dato en `residenciaHabitualEnEspana`. -/
def Obligacion.de (s : SituacionContribuyente) : Obligacion :=
  if s.residenciaHabitualEnEspana || s.representanteOFuncionarioEnElExtranjero then .personal else .real

example : Obligacion.de ⟨true, false⟩ = .personal := by decide
/-- El representante del Estado en el extranjero queda sujeto por obligación personal aunque no tenga
residencia habitual en España ([LISD 6.3]). -/
example : Obligacion.de ⟨false, true⟩ = .personal := by decide
example : Obligacion.de ⟨false, false⟩ = .real := by decide

/-- Adquisición con los datos de situación y de localización de los bienes. -/
structure Adquisicion where
  situacion : SituacionContribuyente
  /-- [LISD 7] Los bienes o derechos «estuvieran situados, pudieran ejercitarse o hubieran de
  cumplirse en territorio español». -/
  bienSituadoOEjercitableEnEspana : Bool := false
  /-- [LISD 7] El contrato de seguro se realizó con entidades aseguradoras españolas o se celebró en
  España con entidades extranjeras que operen en ella. -/
  seguroConEntidadEspanolaOCelebradoEnEspana : Bool := true
  deriving DecidableEq, Repr

/-- [LISD 6.1] Con obligación personal el impuesto se exige «con independencia de dónde se encuentren
situados los bienes o derechos que integren el incremento de patrimonio gravado». -/
def Adquisicion.Sujeta (a : Adquisicion) : Prop :=
  Obligacion.de a.situacion = .personal ∨
    (Obligacion.de a.situacion = .real ∧
      (a.bienSituadoOEjercitableEnEspana = true ∨
        a.seguroConEntidadEspanolaOCelebradoEnEspana = true))

instance (a : Adquisicion) : Decidable a.Sujeta := by
  unfold Adquisicion.Sujeta; infer_instance

/-- [LISD 6.1] Por obligación personal se grava también el bien situado en el extranjero. -/
example : Adquisicion.Sujeta ⟨⟨true, false⟩, false, false⟩ := by decide
/-- [LISD 7] Por obligación real no se grava un bien que no está situado, ni puede ejercitarse ni ha
de cumplirse en España. -/
example : ¬ Adquisicion.Sujeta ⟨⟨false, false⟩, false, false⟩ := by decide
example : Adquisicion.Sujeta ⟨⟨false, false⟩, true, false⟩ := by decide
/-- [LISD 7] Por obligación real también se grava la percepción de un seguro contratado con entidad
aseguradora española, aunque el bien no esté en España. -/
example : Adquisicion.Sujeta ⟨⟨false, false⟩, false, true⟩ := by decide

/-- [LISD 6.1] La obligación personal no depende de la localización del bien: se grava igual con el
bien dentro y fuera de España. -/
theorem obligacion_personal_ignora_la_localizacion (s : SituacionContribuyente)
    (h : Obligacion.de s = .personal) (b : Bool) :
    Adquisicion.Sujeta ⟨s, b, false⟩ := by
  unfold Adquisicion.Sujeta
  rw [h]
  exact Or.inl rfl

/-- [LISD 8] Supuestos de responsabilidad subsidiaria del art. 8. -/
inductive CasoResponsabilidad where
  /-- [LISD 8.1.a] En las transmisiones «mortis causa» de depósitos, garantías o cuentas corrientes,
  los intermediarios financieros y las demás entidades o personas que hubieren entregado el metálico y
  valores depositados o devuelto las garantías constituidas. -/
  | intermediarioFinanciero
  /-- [LISD 8.1.b] En las entregas de cantidades a quienes resulten beneficiarios como herederos o
  designados en los contratos, las entidades de seguros que las verifiquen. -/
  | entidadDeSeguros
  /-- [LISD 8.1.c] Los mediadores en la transmisión de títulos valores que formen parte de la
  herencia. -/
  | mediadorEnTitulosValores
  /-- [LISD 8.2] El funcionario que autorizase el cambio de sujeto pasivo de cualquier tributo o
  exacción y no hubiere exigido previamente la justificación del pago del impuesto. -/
  | funcionarioQueAutorizaElCambioDeSujetoPasivo
  deriving DecidableEq, Repr

/-- Entrega o acto del art. 8. -/
structure ActoDeEntrega where
  caso : CasoResponsabilidad
  /-- [LISD 8.1] Resultan de aplicación las normas sobre responsabilidad solidaria de la Ley General
  Tributaria. -/
  responsabilidadSolidariaLGT : Bool := false
  /-- [LISD 8.1] La entrega se hace con un cheque bancario expedido a nombre de la Administración
  acreedora y «tenga como exclusivo fin el pago del propio Impuesto sobre Sucesiones y Donaciones». -/
  pagoExclusivoDelImpuestoConChequeALaAdministracion : Bool := false
  /-- [LISD 8.2] Se exigió previamente la justificación del pago del impuesto. -/
  justificacionDelPagoExigida : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 8.1] [LISD 8.2] Hay responsabilidad subsidiaria en los casos del art. 8.1.a) a c) «salvo que
resultaren de aplicación las normas sobre responsabilidad solidaria de la Ley General Tributaria» y
salvo el libramiento de cheque con el exclusivo fin de pagar el propio impuesto a nombre de la
Administración acreedora; y, en el caso del art. 8.2, cuando el funcionario no exigió previamente la
justificación del pago. -/
def ActoDeEntrega.ResponsableSubsidiario (e : ActoDeEntrega) : Prop :=
  (e.caso = .funcionarioQueAutorizaElCambioDeSujetoPasivo ∧ e.justificacionDelPagoExigida = false) ∨
    (e.caso ≠ .funcionarioQueAutorizaElCambioDeSujetoPasivo ∧ e.responsabilidadSolidariaLGT = false ∧
      e.pagoExclusivoDelImpuestoConChequeALaAdministracion = false)

instance (e : ActoDeEntrega) : Decidable e.ResponsableSubsidiario := by
  unfold ActoDeEntrega.ResponsableSubsidiario; infer_instance

example : ActoDeEntrega.ResponsableSubsidiario ⟨.intermediarioFinanciero, false, false, false⟩ := by decide
/-- El libramiento de cheque para pagar el propio impuesto excluye la responsabilidad del
intermediario ([LISD 8.1.a]). -/
example : ¬ ActoDeEntrega.ResponsableSubsidiario ⟨.intermediarioFinanciero, false, true, false⟩ := by decide
/-- Si se aplican las normas de responsabilidad solidaria de la LGT, no entra la subsidiaria del
art. 8.1. -/
example : ¬ ActoDeEntrega.ResponsableSubsidiario ⟨.entidadDeSeguros, true, false, false⟩ := by decide
example : ActoDeEntrega.ResponsableSubsidiario ⟨.funcionarioQueAutorizaElCambioDeSujetoPasivo, false, false, false⟩ := by decide
/-- El funcionario que exigió la justificación previa del pago no responde ([LISD 8.2]). -/
example : ¬ ActoDeEntrega.ResponsableSubsidiario ⟨.funcionarioQueAutorizaElCambioDeSujetoPasivo, false, false, true⟩ := by decide

/-- [LISD 8.1] La excepción del cheque vale para los tres supuestos de entrega del art. 8.1, y solo
para ellos: el funcionario del art. 8.2 no deja de responder por el hecho de que se libre un cheque. -/
theorem el_cheque_solo_exime_a_las_entregas_del_art_8_1 (e : ActoDeEntrega)
    (hPago : e.pagoExclusivoDelImpuestoConChequeALaAdministracion = true)
    (hCaso : e.caso ≠ .funcionarioQueAutorizaElCambioDeSujetoPasivo) :
    ¬ e.ResponsableSubsidiario := by
  unfold ActoDeEntrega.ResponsableSubsidiario
  rw [hPago]
  intro h
  rcases h with ⟨hc, _⟩ | ⟨_, _, hpagoFalso⟩
  · exact hCaso hc
  · exact absurd hpagoFalso (by decide)

/-! ## Base imponible: valoración y determinación (arts. 9 y 10) -/

/-- Máximo de dos importes en céntimos: `a` si no es menor que `b`, `b` en otro caso. -/
theorem le_maxCentimos_izq (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · next h => exact h
  · exact Nat.le_refl a

theorem le_maxCentimos_der (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

/-- Si `b` no supera a `a`, el máximo de los dos es `a`. -/
theorem maxCentimos_eq_izq (a b : Centimos) (h : b ≤ a) : maxCentimos a b = a := by
  unfold maxCentimos
  split
  · next hle => exact Nat.le_antisymm h hle
  · rfl

/-- Si `a` no supera a `b`, el mínimo de los dos es `a`. -/
theorem minCentimos_eq_izq (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  split
  · rfl
  · next hle => exact absurd h hle

/-- Si `b` no supera a `a`, el mínimo de los dos es `b`. -/
theorem minCentimos_eq_der (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · next hle => exact Nat.le_antisymm hle h
  · rfl

/-- [LISD 9.2] [LISD 9.3] Clase de bien a efectos de valoración. -/
inductive ClaseBien where
  /-- [LISD 9.3] Bien inmueble: se valora por el valor de referencia del catastro. -/
  | inmueble
  /-- [LISD 9.2] Cualquier otro bien o derecho: se valora por su valor de mercado. -/
  | otroBienDerecho
  deriving DecidableEq, Repr

/-- Datos de valoración de un bien o derecho. -/
structure Valoracion where
  clase : ClaseBien
  /-- [LISD 9.2] [LISD 9.3] Valor declarado por los interesados. -/
  declarado : Centimos := 0
  /-- [LISD 9.2] «Se entenderá por valor de mercado el precio más probable por el cual podría venderse,
  entre partes independientes, un bien libre de cargas». -/
  mercado : Centimos := 0
  /-- [LISD 9.3] Valor de referencia «previsto en la normativa reguladora del catastro inmobiliario, a
  la fecha de devengo del impuesto», cuando exista y pueda ser certificado. -/
  valorDeReferencia : Option Centimos := none
  deriving DecidableEq, Repr

/-- [LISD 9.2] [LISD 9.3] Valor del bien: el de mercado en los demás bienes y derechos y el de
referencia catastral en los inmuebles; en ambos casos, «si el valor [...] declarado por los interesados
es superior», se toma el declarado. Cuando no existe valor de referencia, el inmueble se valora por «la
mayor de las siguientes magnitudes: el valor declarado por los interesados o el valor de mercado». -/
def valorBien (v : Valoracion) : Centimos :=
  match v.clase with
  | .otroBienDerecho => maxCentimos v.declarado v.mercado
  | .inmueble =>
    match v.valorDeReferencia with
    | some referencia => maxCentimos v.declarado referencia
    | none => maxCentimos v.declarado v.mercado

/-- [LISD 9.2] [LISD 9.3] El valor declarado por los interesados nunca se rebaja: si es superior, es la
base imponible. -/
theorem declarado_nunca_se_rebaja (v : Valoracion) : v.declarado ≤ valorBien v := by
  unfold valorBien
  split
  · exact le_maxCentimos_izq _ _
  · split
    · exact le_maxCentimos_izq _ _
    · exact le_maxCentimos_izq _ _

/-- [LISD 9.3] Sin valor de referencia, el inmueble se valora igual que los demás bienes y derechos: por
la mayor del valor declarado y el de mercado. -/
theorem inmueble_sin_valor_de_referencia_como_los_demas (declarado mercado : Centimos) :
    valorBien { clase := .inmueble, declarado := declarado, mercado := mercado,
                valorDeReferencia := none } =
      valorBien { clase := .otroBienDerecho, declarado := declarado, mercado := mercado } := rfl

/-- [LISD 9.3] Con valor de referencia catastral, el de mercado no entra en la valoración: lo que decide
es la mayor entre el declarado y el de referencia. -/
example : valorBien { clase := .inmueble, declarado := euros 200000, mercado := euros 900000,
                      valorDeReferencia := some (euros 250000) } = euros 250000 := by decide
/-- En los demás bienes y derechos sí decide el valor de mercado ([LISD 9.2]). -/
example : valorBien { clase := .otroBienDerecho, declarado := euros 200000,
                      mercado := euros 900000 } = euros 900000 := by decide
/-- Un valor declarado superior al de referencia es la base imponible ([LISD 9.3], párrafo segundo). -/
example : valorBien { clase := .inmueble, declarado := euros 300000, mercado := euros 250000,
                      valorDeReferencia := some (euros 250000) } = euros 300000 := by decide

/-- [LISD 9.4] [LISD 9.5] El valor de referencia solo se puede impugnar con ocasión del recurso contra
la liquidación o de la solicitud de rectificación de la autoliquidación, y la Administración resuelve
«previo informe preceptivo y vinculante de la Dirección General del Catastro». -/
structure ImpugnacionDelValorDeReferencia where
  /-- Se impugna con ocasión del recurso o de la solicitud de rectificación de la autoliquidación. -/
  conOcasiónDeLaLiquidacionOLaAutoliquidacion : Bool := false
  /-- [LISD 9.5] Informe preceptivo y vinculante de la Dirección General del Catastro. -/
  informeDeLaDireccionGeneralDelCatastro : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 9.4] [LISD 9.5] La impugnación es admisible si se plantea por la vía del art. 9.4 y la
Administración resuelve con el informe preceptivo y vinculante del art. 9.5. -/
def ImpugnacionDelValorDeReferencia.Admisible (i : ImpugnacionDelValorDeReferencia) : Prop :=
  i.conOcasiónDeLaLiquidacionOLaAutoliquidacion = true ∧
    i.informeDeLaDireccionGeneralDelCatastro = true

instance (i : ImpugnacionDelValorDeReferencia) : Decidable i.Admisible := by
  unfold ImpugnacionDelValorDeReferencia.Admisible; infer_instance

example : ImpugnacionDelValorDeReferencia.Admisible ⟨true, true⟩ := by decide
/-- El valor de referencia no se impugna por una vía ajena a la liquidación o a la autoliquidación
([LISD 9.4]). -/
example : ¬ ImpugnacionDelValorDeReferencia.Admisible ⟨false, true⟩ := by decide
/-- Sin el informe de la Dirección General del Catastro la impugnación no es admisible ([LISD 9.5]). -/
example : ¬ ImpugnacionDelValorDeReferencia.Admisible ⟨true, false⟩ := by decide

/-- [LISD 9.1] Base imponible: «el valor neto de la adquisición individual de cada causahabiente,
entendiéndose como tal el valor de los bienes y derechos minorado por las cargas y deudas que fueren
deducibles»; la misma regla rige en las donaciones y transmisiones lucrativas «inter vivos» equiparables. -/
def baseImponible (valorDeLosBienes cargasYDeudasDeducibles : Centimos) : Centimos :=
  restarTruncado valorDeLosBienes cargasYDeudasDeducibles

example : baseImponible (euros 100000) (euros 30000) = euros 70000 := by decide
/-- [LISD 9.1] Si las cargas y deudas superan el valor, la base imponible se queda en cero. -/
example : baseImponible (euros 30000) (euros 100000) = 0 := by decide

/-- [LISD 9.1] La base imponible nunca supera el valor de los bienes y derechos adquiridos. -/
theorem la_base_imponible_no_supera_el_valor (valor deducciones : Centimos) :
    baseImponible valor deducciones ≤ valor := by
  unfold baseImponible restarTruncado
  exact Nat.sub_le _ _

/-- [LISD 10] Método de determinación de la base imponible. -/
inductive MetodoDeDeterminacion where
  /-- [LISD 10] Régimen de estimación directa, que es el general. -/
  | estimacionDirecta
  /-- [LISD 10] Régimen de estimación indirecta, solo en las excepciones de la ley. -/
  | estimacionIndirecta
  deriving DecidableEq, Repr

/-- [LISD 10] «Con carácter general, la base imponible se determinará por la Administración Tributaria en
régimen de estimación directa sin más excepciones que las determinadas en esta Ley y en las normas
reguladoras del régimen de estimación indirecta de bases imponibles». -/
def metodoDeDeterminacion : Bool → MetodoDeDeterminacion
  | true => .estimacionIndirecta
  | false => .estimacionDirecta

/-- [LISD 10] Sin excepción prevista, la base se determina en estimación directa. -/
example : metodoDeDeterminacion false = .estimacionDirecta := rfl
example : metodoDeDeterminacion true = .estimacionIndirecta := rfl

/-! ## Adición de bienes al caudal hereditario (art. 11) -/

/-- [LISD 11.1] Presunciones de adición de bienes al caudal hereditario. -/
inductive TipoAdicion where
  /-- [LISD 11.1.a] Bienes de todas clases que hubiesen pertenecido al causante hasta un año antes de su
  fallecimiento. -/
  | bienesDelCausante
  /-- [LISD 11.1.b] Bienes y derechos adquiridos a título oneroso en usufructo por el causante y en nuda
  propiedad por un heredero, legatario, pariente dentro del tercer grado o cónyuge durante los tres años
  anteriores. -/
  | usufructoYNudaPropiedad
  /-- [LISD 11.1.c] Bienes transmitidos por el causante durante los cuatro años anteriores reservándose el
  usufructo o cualquier otro derecho vitalicio. -/
  | transmisionConReserva
  /-- [LISD 11.1.d] Valores y efectos depositados cuyos resguardos se hubieren endosado, y valores
  nominativos endosados, cuando el endoso no constaba antes del fallecimiento. -/
  | valoresEndosados
  deriving DecidableEq, Repr

/-- [LISD 11.1.a] [LISD 11.1.b] [LISD 11.1.c] Años de retroceso de cada presunción: uno, tres y cuatro.
La letra d) no tiene plazo propio, porque depende de si el endoso constaba antes del fallecimiento. -/
def aniosDeRetroceso : TipoAdicion → Nat
  | .bienesDelCausante => 1
  | .usufructoYNudaPropiedad => 3
  | .transmisionConReserva => 4
  | .valoresEndosados => 0

/-- Datos de una adición al caudal hereditario. -/
structure Adicion where
  tipo : TipoAdicion
  /-- Años transcurridos entre la transmisión y el fallecimiento. -/
  aniosAntesDelFallecimiento : Nat := 0
  /-- [LISD 11.1] Prueba fehaciente en contrario: que los bienes fueron transmitidos y están en poder de
  persona distinta de las enumeradas, o que en el caudal figuran el metálico u otros bienes subrogados. -/
  pruebaEnContra : Bool := false
  /-- [LISD 11.1.d] Se retiraron los valores o se tomó razón del endoso antes del fallecimiento. -/
  retiradoOTomadoRazonAntesDelFallecimiento : Bool := true
  deriving DecidableEq, Repr

/-- [LISD 11.1] Se presume que el bien forma parte del caudal hereditario si la transmisión cae dentro
del plazo de retroceso de la presunción y no hay prueba fehaciente en contrario; en la letra d), si el
endoso no constaba antes del fallecimiento. -/
def Adicion.SePresume (a : Adicion) : Prop :=
  a.pruebaEnContra = false ∧
    ((a.tipo = .valoresEndosados ∧ a.retiradoOTomadoRazonAntesDelFallecimiento = false) ∨
      (a.tipo ≠ .valoresEndosados ∧ a.aniosAntesDelFallecimiento ≤ aniosDeRetroceso a.tipo))

instance (a : Adicion) : Decidable a.SePresume := by
  unfold Adicion.SePresume; infer_instance

/-- [LISD 11.1.a] Un bien transmitido a los seis meses del fallecimiento se presume del caudal. -/
example : Adicion.SePresume { tipo := .bienesDelCausante, aniosAntesDelFallecimiento := 0 } := by decide
/-- [LISD 11.1.a] A los dos años ya no se presume: el plazo es de un año. -/
example : ¬ Adicion.SePresume { tipo := .bienesDelCausante, aniosAntesDelFallecimiento := 2 } := by decide
/-- [LISD 11.1.b] El usufructo con nuda propiedad del heredero retrocede tres años, no dos. -/
example : Adicion.SePresume { tipo := .usufructoYNudaPropiedad, aniosAntesDelFallecimiento := 3 } := by decide
example : ¬ Adicion.SePresume { tipo := .usufructoYNudaPropiedad, aniosAntesDelFallecimiento := 4 } := by decide
/-- [LISD 11.1.c] La transmisión con reserva de usufructo retrocede cuatro años. -/
example : Adicion.SePresume { tipo := .transmisionConReserva, aniosAntesDelFallecimiento := 4 } := by decide
example : ¬ Adicion.SePresume { tipo := .transmisionConReserva, aniosAntesDelFallecimiento := 5 } := by decide
/-- La prueba fehaciente en contrario desvirtúa la presunción ([LISD 11.1]). -/
example : ¬ Adicion.SePresume { tipo := .bienesDelCausante, aniosAntesDelFallecimiento := 1,
                                pruebaEnContra := true } := by decide
/-- [LISD 11.1.d] Si el endoso constaba antes del fallecimiento, no se presume. -/
example : ¬ Adicion.SePresume { tipo := .valoresEndosados,
                                retiradoOTomadoRazonAntesDelFallecimiento := true } := by decide
example : Adicion.SePresume { tipo := .valoresEndosados,
                              retiradoOTomadoRazonAntesDelFallecimiento := false } := by decide

/-- [LISD 11.1.a] El plazo de un año es el más corto de las tres presunciones temporales. -/
theorem bienes_del_causante_plazo_mas_corto :
    aniosDeRetroceso .bienesDelCausante = 1 ∧
      aniosDeRetroceso .usufructoYNudaPropiedad = 3 ∧
        aniosDeRetroceso .transmisionConReserva = 4 := by decide

/-- [LISD 11.2] El adquirente de la letra c) y los endosatarios de la letra d) «serán considerados como
legatarios si fuesen personas distintas del heredero». -/
def Adicion.CondicionDeLegatario (a : Adicion) (esHeredero : Bool) : Prop :=
  (a.tipo = .transmisionConReserva ∨ a.tipo = .valoresEndosados) ∧ esHeredero = false

instance (a : Adicion) (h : Bool) : Decidable (a.CondicionDeLegatario h) := by
  unfold Adicion.CondicionDeLegatario; infer_instance

example : Adicion.CondicionDeLegatario { tipo := .transmisionConReserva } false := by decide
/-- Quien ya es heredero no se convierte en legatario por la adición: el art. 11.2 lo dice solo «si
fuesen personas distintas del heredero». -/
example : ¬ Adicion.CondicionDeLegatario { tipo := .transmisionConReserva } true := by decide
/-- La consideración de legatario no alcanza a las letras a) y b) de la que remite el art. 11.2. -/
example : ¬ Adicion.CondicionDeLegatario { tipo := .bienesDelCausante } false := by decide

/-- [LISD 11.3] Cuando por la adición resulte una cuota del Impuesto sobre Sucesiones y Donaciones
superior a la que se hubiere obtenido en el Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados, «lo satisfecho por este último se deducirá de lo que corresponda satisfacer por aquél». -/
def cuotaConDeduccionDeITPyAJD (cuotaISD cuotaITPyAJD : Centimos) : Centimos :=
  if cuotaITPyAJD < cuotaISD then restarTruncado cuotaISD cuotaITPyAJD else cuotaISD

/-- [LISD 11.3] Si la cuota del Impuesto sobre Transmisiones no es inferior, no hay nada que deducir de la
del Impuesto sobre Sucesiones. -/
theorem sin_cuota_superior_no_hay_deduccion (cuotaISD cuotaITPyAJD : Centimos)
    (h : cuotaISD ≤ cuotaITPyAJD) : cuotaConDeduccionDeITPyAJD cuotaISD cuotaITPyAJD = cuotaISD := by
  unfold cuotaConDeduccionDeITPyAJD
  rw [ite_eq_right (Nat.not_lt.mpr h)]

example : cuotaConDeduccionDeITPyAJD (euros 1000) (euros 300) = euros 700 := by decide

/-- [LISD 11.4] Si los interesados rechazan la incorporación, «se excluirá el valor de éstos de la base
imponible, hasta la resolución definitiva en vía administrativa de la cuestión suscitada». -/
def baseConBienesRechazados (base valorDeLosBienesRechazados : Centimos) (rechazados : Bool) : Centimos :=
  if rechazados then restarTruncado base valorDeLosBienesRechazados else base

example : baseConBienesRechazados (euros 10000) (euros 4000) true = euros 6000 := by decide
example : baseConBienesRechazados (euros 10000) (euros 4000) false = euros 10000 := by decide

/-- [LISD 11.5] «Serán de aplicación, en su caso, las presunciones de titularidad o cotitularidad contenidas en
la Ley General Tributaria y en la Ley del Impuesto sobre el Patrimonio Neto»: su contenido está en esas otras
leyes y el módulo lo recibe como dato. -/
def aplicaPresuncionDeTitularidad (presuncionAlegada : Bool) : Prop := presuncionAlegada = true

instance (b : Bool) : Decidable (aplicaPresuncionDeTitularidad b) := by
  unfold aplicaPresuncionDeTitularidad; infer_instance

example : aplicaPresuncionDeTitularidad true := by decide
example : ¬ aplicaPresuncionDeTitularidad false := by decide

/-! ## Cargas, deudas y gastos deducibles (arts. 12, 13, 14, 16 y 17) -/

/-- [LISD 12] Cargas o gravámenes que pueden aparecer establecidos sobre los bienes transmitidos. -/
inductive Carga where
  /-- [LISD 12] Censo: carga de naturaleza perpetua, temporal o redimible establecida directamente sobre
  los bienes. -/
  | censo
  /-- [LISD 12] Pensión: carga de la misma naturaleza que el censo. -/
  | pension
  /-- [LISD 12] Carga que constituye obligación personal del adquirente. -/
  | obligacionPersonalDelAdquirente
  /-- [LISD 12] Hipoteca. -/
  | hipoteca
  /-- [LISD 12] Prenda. -/
  | prenda
  deriving DecidableEq, Repr

/-- [LISD 12] [LISD 16] «Del valor de los bienes, únicamente serán deducibles las cargas o gravámenes de
naturaleza perpetua, temporal o redimibles que aparezcan directamente establecidos sobre los mismos y
disminuyan realmente su capital o valor, como los censos y las pensiones, sin que merezcan tal
consideración las cargas que constituyan obligación personal del adquirente ni las que, como las
hipotecas y las prendas, no suponen disminución del valor de lo transmitido». -/
def Carga.Deducible : Carga → Bool
  | .censo => true
  | .pension => true
  | .obligacionPersonalDelAdquirente => false
  | .hipoteca => false
  | .prenda => false

/-- [LISD 12] Las hipotecas y las prendas no se deducen como cargas, «sin perjuicio [...] de que las
deudas que garanticen puedan ser deducidas si concurren los requisitos establecidos en el artículo
siguiente». -/
def Carga.PuedeAmpararDeudaDeducible : Carga → Bool
  | .hipoteca => true
  | .prenda => true
  | _ => false

/-- [LISD 12] Ninguna carga que ampare una deuda deducible del art. 13 es deducible como carga: hipoteca
y prenda se deducen por la deuda, no por el gravamen. -/
theorem hipoteca_y_prenda_no_son_carga_deducible :
    Carga.Deducible .hipoteca = false ∧ Carga.Deducible .prenda = false ∧
      Carga.PuedeAmpararDeudaDeducible .hipoteca = true ∧
        Carga.PuedeAmpararDeudaDeducible .prenda = true := by decide

/-- [LISD 16] En las donaciones y demás transmisiones lucrativas «inter vivos» equiparables se deducen
«las cargas que reúnan los requisitos establecidos en el artículo 12». -/
def cargasDeduciblesEnDonacion (c : Carga) : Prop := c.Deducible = true

instance (c : Carga) : Decidable (cargasDeduciblesEnDonacion c) := by
  unfold cargasDeduciblesEnDonacion; infer_instance

example : cargasDeduciblesEnDonacion .censo := by decide
example : ¬ cargasDeduciblesEnDonacion .hipoteca := by decide

/-- [LISD 13.1] Deuda dejada contraída por el causante. -/
structure DeudaDelCausante where
  /-- [LISD 13.1] «Su existencia se acredite por documento público o por documento privado que reúna los
  requisitos del artículo 1.227 del Código Civil o se justifique de otro modo la existencia de aquélla». -/
  acreditadaDocumentalmente : Bool := false
  /-- [LISD 13.1] La deuda es a favor de los herederos o de los legatarios de parte alícuota. -/
  aFavorDeHerederoOLegatarioDeParteAlícuota : Bool := false
  /-- [LISD 13.1] La deuda es a favor de los cónyuges, ascendientes, descendientes o hermanos de aquéllos,
  «aunque renuncien a la herencia». -/
  aFavorDeConyugeAscendienteDescendienteOHermanoDeAquellos : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 13.1] Son deducibles las deudas del causante acreditadas documentalmente, salvo las que lo sean
a favor de los herederos o legatarios de parte alícuota y de sus cónyuges, ascendientes, descendientes o
hermanos. -/
def DeudaDelCausante.Deducible (d : DeudaDelCausante) : Prop :=
  d.acreditadaDocumentalmente = true ∧ d.aFavorDeHerederoOLegatarioDeParteAlícuota = false ∧
    d.aFavorDeConyugeAscendienteDescendienteOHermanoDeAquellos = false

instance (d : DeudaDelCausante) : Decidable d.Deducible := by
  unfold DeudaDelCausante.Deducible; infer_instance

example : DeudaDelCausante.Deducible ⟨true, false, false⟩ := by decide
/-- Sin acreditación documental la deuda no se deduce ([LISD 13.1]). -/
example : ¬ DeudaDelCausante.Deducible ⟨false, false, false⟩ := by decide
/-- Una deuda a favor del propio heredero no se deduce ([LISD 13.1]). -/
example : ¬ DeudaDelCausante.Deducible ⟨true, true, false⟩ := by decide
/-- Tampoco la que está a favor del hermano del heredero ([LISD 13.1]). -/
example : ¬ DeudaDelCausante.Deducible ⟨true, false, true⟩ := by decide

/-- [LISD 13.1] La exclusión alcanza aunque el favorecido renuncie a la herencia: la ley lo dice
expresamente. -/
theorem la_exclusion_no_depende_de_la_renuncia (renuncia : Bool) :
    ¬ DeudaDelCausante.Deducible
        { acreditadaDocumentalmente := true, aFavorDeHerederoOLegatarioDeParteAlícuota := true,
          aFavorDeConyugeAscendienteDescendienteOHermanoDeAquellos := renuncia } := by
  intro h
  have hp : (true : Bool) = false := h.2.1
  exact absurd hp (by decide)

/-- [LISD 13.2] Deuda por tributos del Estado, Comunidades Autónomas o Corporaciones Locales, o por deudas
de la Seguridad Social. -/
structure DeudaPorTributosOSeguridadSocial where
  /-- [LISD 13.2] «Se satisfagan por los herederos, albaceas o administradores del caudal hereditario». -/
  satisfechaPorHerederosAlbaceasOAdministradores : Bool := false
  /-- [LISD 13.2] La liquidación se giró después del fallecimiento. -/
  liquidadaDespuesDelFallecimiento : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 13.2] Estas deudas son deducibles en todo caso cuando las satisfacen los herederos, albaceas o
administradores, «aunque correspondan a liquidaciones giradas después del fallecimiento». -/
def DeudaPorTributosOSeguridadSocial.Deducible (d : DeudaPorTributosOSeguridadSocial) : Prop :=
  d.satisfechaPorHerederosAlbaceasOAdministradores = true

instance (d : DeudaPorTributosOSeguridadSocial) : Decidable d.Deducible := by
  unfold DeudaPorTributosOSeguridadSocial.Deducible; infer_instance

example : DeudaPorTributosOSeguridadSocial.Deducible ⟨true, false⟩ := by decide
/-- La liquidación girada después del fallecimiento no impide la deducción ([LISD 13.2]). -/
example : DeudaPorTributosOSeguridadSocial.Deducible ⟨true, true⟩ := by decide
example : ¬ DeudaPorTributosOSeguridadSocial.Deducible ⟨false, true⟩ := by decide

/-- [LISD 14] Gastos deducibles en las adquisiciones por causa de muerte. -/
inductive Gasto where
  /-- [LISD 14.a] Gastos del litigio que adquiere carácter litigioso, «en interés común de todos los
  herederos por la representación legítima de dichas testamentarías o abintestatos». -/
  | litigioDeLaTestamentaria
  /-- [LISD 14.a] Gastos de administración del caudal relicto, que la ley exceptúa. -/
  | administracionDelCaudalRelicto
  /-- [LISD 14.b] Gastos de última enfermedad. -/
  | ultimaEnfermedad
  /-- [LISD 14.b] Gastos de entierro y funeral, que además han de guardar «la debida proporción con el
  caudal hereditario, conforme a los usos y costumbres de la localidad». -/
  | entierroYFuneral
  deriving DecidableEq, Repr

/-- Gasto con su justificación. -/
structure GastoDeducible where
  tipo : Gasto
  /-- [LISD 14.a] «Siempre que resulten aquéllos cumplidamente justificados con testimonio de los autos»;
  [LISD 14.b] «en cuanto se justifiquen». -/
  justificado : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 14.a] [LISD 14.b] Son deducibles los gastos de litigio, última enfermedad y entierro justificados,
y no los de administración del caudal relicto, que el art. 14.a) exceptúa expresamente. -/
def GastoDeducible.Deducible (g : GastoDeducible) : Prop :=
  g.justificado = true ∧ g.tipo ≠ .administracionDelCaudalRelicto

instance (g : GastoDeducible) : Decidable g.Deducible := by
  unfold GastoDeducible.Deducible; infer_instance

example : GastoDeducible.Deducible ⟨.ultimaEnfermedad, true⟩ := by decide
example : GastoDeducible.Deducible ⟨.litigioDeLaTestamentaria, true⟩ := by decide
/-- Los gastos de administración del caudal relicto quedan fuera del art. 14.a). -/
example : ¬ GastoDeducible.Deducible ⟨.administracionDelCaudalRelicto, true⟩ := by decide
/-- Sin justificación no hay gasto deducible ([LISD 14.a], [LISD 14.b]). -/
example : ¬ GastoDeducible.Deducible ⟨.entierroYFuneral, false⟩ := by decide

/-- [LISD 13.1] [LISD 17] Las deudas del causante y las de las donaciones son regímenes distintos: en la
donación la deuda solo se deduce si está garantizada con derecho real sobre los bienes transmitidos y el
adquirente asumió fehacientemente la obligación. -/
structure DeudaEnDonacion where
  /-- [LISD 17] La deuda está garantizada con derechos reales que recaen sobre los mismos bienes
  transmitidos. -/
  garantizadaConDerechoRealSobreLosBienes : Bool := false
  /-- [LISD 17] El adquirente asumió fehacientemente la obligación de pagar la deuda garantizada. -/
  obligacionAsumidaFehacientemente : Bool := false
  /-- [LISD 17] Acredita fehacientemente el pago de la deuda por su cuenta dentro del plazo de
  prescripción del impuesto. -/
  pagadaPorElAdquirenteDentroDelPlazoDePrescripcion : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 17] Son deducibles las deudas garantizadas con derecho real sobre los bienes transmitidos cuando
el adquirente asumió fehacientemente la obligación de pagarlas. -/
def DeudaEnDonacion.Deducible (d : DeudaEnDonacion) : Prop :=
  d.garantizadaConDerechoRealSobreLosBienes = true ∧ d.obligacionAsumidaFehacientemente = true

instance (d : DeudaEnDonacion) : Decidable d.Deducible := by
  unfold DeudaEnDonacion.Deducible; infer_instance

/-- [LISD 17] Si no asume la obligación no hay deducción, pero conserva el derecho a la devolución de la
porción de cuota si acredita el pago dentro del plazo de prescripción. -/
def DeudaEnDonacion.DerechoADevolucion (d : DeudaEnDonacion) : Prop :=
  d.obligacionAsumidaFehacientemente = false ∧
    d.pagadaPorElAdquirenteDentroDelPlazoDePrescripcion = true

instance (d : DeudaEnDonacion) : Decidable d.DerechoADevolucion := by
  unfold DeudaEnDonacion.DerechoADevolucion; infer_instance

example : DeudaEnDonacion.Deducible ⟨true, true, false⟩ := by decide
/-- Sin asunción fehaciente de la obligación no se deduce ([LISD 17]). -/
example : ¬ DeudaEnDonacion.Deducible ⟨true, false, true⟩ := by decide
/-- Una deuda no garantizada con derecho real sobre los bienes donados no se deduce ([LISD 17]). -/
example : ¬ DeudaEnDonacion.Deducible ⟨false, true, false⟩ := by decide
example : DeudaEnDonacion.DerechoADevolucion ⟨true, false, true⟩ := by decide
example : ¬ DeudaEnDonacion.DerechoADevolucion ⟨true, true, true⟩ := by decide

/-- [LISD 17] La deducción y el derecho a la devolución son alternativos: una misma deuda no se deduce y
además se devuelve. -/
theorem deduccion_y_devolucion_son_alternativas (d : DeudaEnDonacion) :
    ¬ (d.Deducible ∧ d.DerechoADevolucion) := by
  intro h
  have hAsume : d.obligacionAsumidaFehacientemente = true := h.1.2
  rw [h.2.1] at hAsume
  exact absurd hAsume (by decide)

/-! ## Ajuar doméstico (art. 15) -/

/-- [LISD 15] Manifestación de los interesados sobre el ajuar doméstico. -/
inductive ValorDelAjuar where
  /-- Sin manifestación: se aplica el 3 % del caudal relicto. -/
  | sinManifestacion
  /-- [LISD 15] «Salvo que los interesados asignen a este ajuar un valor superior». -/
  | asignadoSuperior (importe : Centimos)
  /-- [LISD 15] «O prueben fehacientemente [...] que su valor es inferior al que resulte de la aplicación
  del referido porcentaje». -/
  | probadoInferior (importe : Centimos)
  /-- [LISD 15] «O prueben fehacientemente su inexistencia». -/
  | probadaInexistencia
  deriving DecidableEq, Repr

/-- [LISD 15] Base del 3 % del ajuar: el caudal relicto entero o, si `ajuarSobreTodoElCaudalRelicto` es
`false`, el caudal relicto sin los bienes que no son susceptibles de ajuar doméstico (inmuebles, dinero y
valores), de modo que el ajuar solo alcanza a los bienes muebles de la casa. -/
def baseDelAjuar (caudalRelicto caudalNoSusceptibleDeAjuar : Centimos)
    (c : Criterios := {}) : Centimos :=
  if c.ajuarSobreTodoElCaudalRelicto then caudalRelicto
  else restarTruncado caudalRelicto caudalNoSusceptibleDeAjuar

/-- [LISD 15] «El ajuar doméstico formará parte de la masa hereditaria y se valorará en el tres por ciento
del importe del caudal relicto del causante». El porcentaje se aplica a la base que fija `baseDelAjuar`, de
modo que la lectura del criterio `ajuarSobreTodoElCaudalRelicto` decide si el ajuar alcanza a los bienes que
no son susceptibles de ajuar. -/
def ajuarDomestico (caudalRelicto caudalNoSusceptibleDeAjuar : Centimos) (v : ValorDelAjuar)
    (c : Criterios := {}) : Centimos :=
  match v with
  | .sinManifestacion =>
    aplicarPuntosBasicos (baseDelAjuar caudalRelicto caudalNoSusceptibleDeAjuar c) 300
  | .asignadoSuperior importe =>
    maxCentimos (aplicarPuntosBasicos (baseDelAjuar caudalRelicto caudalNoSusceptibleDeAjuar c) 300) importe
  | .probadoInferior importe => importe
  | .probadaInexistencia => 0

/-- [LISD 15] El ajuar por defecto es el 3 % del caudal relicto. -/
example : ajuarDomestico (euros 100000) 0 .sinManifestacion = euros 3000 := by decide
/-- [LISD 15] Un caudal de 300.000 € en vivienda y cuentas bancarias da 9.000 € de ajuar si el 3 % se aplica
al caudal relicto entero. -/
example : ajuarDomestico (euros 300000) (euros 300000) .sinManifestacion = euros 9000 := by decide
/-- [LISD 15] Si el 3 % solo alcanza a los bienes susceptibles de ajuar y todo el caudal son inmuebles y
cuentas bancarias, no hay base: el ajuar es cero. -/
example : ajuarDomestico (euros 300000) (euros 300000) .sinManifestacion
    { ajuarSobreTodoElCaudalRelicto := false } = 0 := by decide
/-- [LISD 15] La inexistencia probada deja el ajuar en cero. -/
example : ajuarDomestico (euros 100000) 0 .probadaInexistencia = 0 := by decide
/-- [LISD 15] Un valor superior asignado por los interesados sustituye al 3 %. -/
example : ajuarDomestico (euros 100000) 0 (.asignadoSuperior (euros 5000)) = euros 5000 := by decide

/-- [LISD 15] Sin prueba, manifestar un valor inferior al 3 % no rebaja el ajuar: la ley solo admite el
valor superior que los interesados asignen y, para bajar del porcentaje, exige probar la inexistencia o
el valor inferior. -/
theorem valor_inferior_manifestado_no_rebaja_el_ajuar (caudal noSusceptible importe : Centimos)
    (c : Criterios) (h : importe ≤ aplicarPuntosBasicos (baseDelAjuar caudal noSusceptible c) 300) :
    ajuarDomestico caudal noSusceptible (.asignadoSuperior importe) c =
      aplicarPuntosBasicos (baseDelAjuar caudal noSusceptible c) 300 := by
  unfold ajuarDomestico
  exact maxCentimos_eq_izq _ importe h

/-- [LISD 15] El 3 % nunca supera el caudal relicto, porque el 3 % es menos del 100 % y la base del ajuar no
excede el caudal relicto. -/
theorem ajuar_por_defecto_no_supera_el_caudal (caudal noSusceptible : Centimos) (c : Criterios) :
    ajuarDomestico caudal noSusceptible .sinManifestacion c ≤ caudal := by
  unfold ajuarDomestico
  refine Nat.le_trans (aplicarPuntosBasicos_le_importe (baseDelAjuar caudal noSusceptible c) 300 (by decide)) ?_
  unfold baseDelAjuar
  split
  · exact Nat.le_refl caudal
  · exact Nat.sub_le _ _

/-! ## Comprobación de valores (art. 18) -/

/-- [LISD 18] Comprobación administrativa del valor declarado. -/
structure Comprobacion where
  esInmueble : Bool := false
  /-- [LISD 18.1] En los inmuebles, la base imponible es su valor de referencia o el declarado por ser
  superior, conforme al art. 9. -/
  baseEsValorDeReferenciaODeclaradoSuperior : Bool := false
  valorDeclarado : Centimos := 0
  /-- Valor obtenido por los medios de comprobación del art. 57 de la Ley General Tributaria. -/
  valorComprobado : Centimos := 0
  /-- [LISD 18.4] El sujeto pasivo se ajustó en su declaración a las reglas de valoración del Impuesto
  sobre el Patrimonio. -/
  seAjustoALasReglasDelImpuestoSobreElPatrimonio : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 18.1] La Administración puede comprobar el valor «salvo que, en el caso de inmuebles, la base
imponible sea su valor de referencia o el valor declarado por ser superior». -/
def Comprobacion.Admisible (c : Comprobacion) : Prop :=
  c.esInmueble = false ∨ c.baseEsValorDeReferenciaODeclaradoSuperior = false

instance (c : Comprobacion) : Decidable c.Admisible := by
  unfold Comprobacion.Admisible; infer_instance

example : Comprobacion.Admisible { esInmueble := true } := by decide
/-- En un inmueble cuya base ya es el valor de referencia no cabe la comprobación ([LISD 18.1]). -/
example : ¬ Comprobacion.Admisible { esInmueble := true,
                                     baseEsValorDeReferenciaODeclaradoSuperior := true } := by decide

/-- [LISD 18.2] «Este valor prevalecerá sobre el comprobado si fuese superior»: el mayor de los dos. -/
def valorQuePrevalece (c : Comprobacion) : Centimos := maxCentimos c.valorDeclarado c.valorComprobado

/-- [LISD 18.2] El valor comprobado nunca rebaja el declarado. -/
theorem el_declarado_prevalce_si_es_superior (c : Comprobacion) :
    c.valorDeclarado ≤ valorQuePrevalece c := le_maxCentimos_izq _ _

/-- [LISD 18.3] «Si el nuevo valor así obtenido fuese superior al que resultase de la aplicación de la
correspondiente regla del Impuesto sobre el Patrimonio surtirá efecto en relación con las liquidaciones a
practicar a cargo del adquirente por dicho Impuesto por la anualidad corriente y las siguientes». -/
def afectaAlImpuestoSobreElPatrimonio (valorComprobado valorSegunElImpuestoPatrimonio : Centimos) : Prop :=
  valorSegunElImpuestoPatrimonio < valorComprobado

instance (a b : Centimos) : Decidable (afectaAlImpuestoSobreElPatrimonio a b) := by
  unfold afectaAlImpuestoSobreElPatrimonio; infer_instance

example : afectaAlImpuestoSobreElPatrimonio (euros 300000) (euros 250000) := by decide
/-- [LISD 18.3] Si el valor comprobado no supera el de las reglas del Impuesto sobre el Patrimonio, no hay efecto
sobre las liquidaciones de este último. -/
example : ¬ afectaAlImpuestoSobreElPatrimonio (euros 250000) (euros 300000) := by decide
example : ¬ afectaAlImpuestoSobreElPatrimonio (euros 300000) (euros 300000) := by decide

/-- [LISD 18.4] «No se aplicará sanción sobre la parte de cuota que corresponda al mayor valor obtenido de
la comprobación sobre el declarado cuando el sujeto pasivo se hubiese ajustado en su declaración a las
reglas de valoración establecidas en el Impuesto sobre el Patrimonio Neto». -/
def mayorValorSancionable (c : Comprobacion) : Centimos :=
  if c.seAjustoALasReglasDelImpuestoSobreElPatrimonio then 0
  else restarTruncado c.valorComprobado c.valorDeclarado

example : mayorValorSancionable { valorDeclarado := euros 100000, valorComprobado := euros 150000,
                                  seAjustoALasReglasDelImpuestoSobreElPatrimonio := true } = 0 := by decide
example : mayorValorSancionable { valorDeclarado := euros 100000, valorComprobado := euros 150000 } =
  euros 50000 := by decide

/-- [LISD 18.2] Si el valor declarado no se hubiera comunicado, «se les concederá un plazo de diez días para
que subsanen la omisión». -/
def diasParaSubsanarLaOmisionDelValor : Nat := 10

/-- [LISD 18.4] Si el sujeto pasivo se ajustó a las reglas del Impuesto sobre el Patrimonio no hay parte
sancionable, aunque el valor comprobado sea muy superior. -/
theorem sin_sancion_si_se_ajusto_al_patrimonio (valorDeclarado valorComprobado : Centimos) :
    mayorValorSancionable { valorDeclarado := valorDeclarado, valorComprobado := valorComprobado,
                            seAjustoALasReglasDelImpuestoSobreElPatrimonio := true } = 0 := by
  unfold mayorValorSancionable
  rfl

/-! ## Base liquidable (art. 20) -/

/-- [LISD 20.2.a] Grupos de parentesco del impuesto. El grupo arrastra el parentesco a las reducciones
([LISD 20.2.a]), a los coeficientes multiplicadores ([LISD 22.2]) y a la bonificación de Ceuta y Melilla
([LISD 23 bis.1]). -/
inductive GrupoParentesco where
  /-- [LISD 20.2.a] Grupo I: descendientes y adoptados menores de veintiún años. -/
  | i
  /-- [LISD 20.2.a] Grupo II: descendientes y adoptados de veintiuno o más años, cónyuges, ascendientes y
  adoptantes. -/
  | ii
  /-- [LISD 20.2.a] Grupo III: colaterales de segundo y tercer grado, ascendientes y descendientes por
  afinidad. -/
  | iii
  /-- [LISD 20.2.a] Grupo IV: colaterales de cuarto grado, grados más distantes y extraños. -/
  | iv
  deriving DecidableEq, Repr, Inhabited

/-- Posición del grupo en la escala del art. 20.2.a): el Grupo I es el más próximo al causante y el IV el
más lejano. -/
def GrupoParentesco.orden : GrupoParentesco → Nat
  | .i => 1
  | .ii => 2
  | .iii => 3
  | .iv => 4

/-- [LISD 20.1] La base liquidable se obtiene aplicando en la base imponible las reducciones, «que se
practicarán por el siguiente orden: en primer lugar, las del Estado y, a continuación, las de las
Comunidades Autónomas». -/
def baseLiquidable (baseImponible reduccionDelEstado reduccionDeLaComunidad : Centimos) : Centimos :=
  restarTruncado (restarTruncado baseImponible reduccionDelEstado) reduccionDeLaComunidad

/-- [LISD 20.1] El orden que impone el art. 20.1 no altera la base liquidable: las dos reducciones se
calculan sobre la base imponible y la resta truncada al cero es conmutativa. -/
theorem el_orden_de_las_reducciones_no_altera_la_base (base reduccionDelEstado reduccionDeLaComunidad :
    Centimos) :
    baseLiquidable base reduccionDelEstado reduccionDeLaComunidad =
      baseLiquidable base reduccionDeLaComunidad reduccionDelEstado := by
  unfold baseLiquidable restarTruncado
  rw [Nat.sub_sub, Nat.sub_sub, Nat.add_comm]

/-- [LISD 20.2] Las reducciones estatales del apartado 2 se aplican «si la Comunidad Autónoma no hubiese
regulado las reducciones a que se refiere el apartado anterior o no resultase aplicable a los sujetos
pasivos la normativa propia de la Comunidad». -/
def reduccionesEstatalesAplicables (n : NormaAutonomica) : Prop := ¬ n.SeAplica

instance (n : NormaAutonomica) : Decidable (reduccionesEstatalesAplicables n) :=
  inferInstanceAs (Decidable (¬ n.SeAplica))

example : reduccionesEstatalesAplicables ⟨false, true⟩ := by decide
example : reduccionesEstatalesAplicables ⟨true, false⟩ := by decide
example : ¬ reduccionesEstatalesAplicables ⟨true, true⟩ := by decide

/-- [LISD 20.2] Si la Comunidad ha regulado y su norma es aplicable, las reducciones estatales del
apartado 2 quedan desplazadas. -/
theorem la_norma_autonomica_desplaza_la_estatal (n : NormaAutonomica) (h : n.SeAplica) :
    ¬ reduccionesEstatalesAplicables n := fun hf => hf h

/-- [LISD 20.2.a] Grupo I: «15.956,87 euros, más 3.990,72 euros por cada año menos de veintiuno que tenga
el causahabiente, sin que la reducción pueda exceder de 47.858,59 euros». -/
def reduccionGrupoI (edad : Nat) : Centimos :=
  minCentimos (eurosC 15956 87 + eurosC 3990 72 * (21 - edad)) (eurosC 47858 59)

/-- [LISD 20.2.a] La reducción del Grupo I nunca excede el tope de 47.858,59 €. -/
theorem reduccionGrupoI_no_supera_el_tope (edad : Nat) :
    reduccionGrupoI edad ≤ eurosC 47858 59 := minCentimos_le_der _ _

/-- [LISD 20.2.a] La reducción del Grupo I nunca baja de los 15.956,87 € del Grupo II: el añadido por
minoración de edad es un sumando positivo. -/
theorem reduccionGrupoI_no_baja_del_grupo_ii (edad : Nat) :
    eurosC 15956 87 ≤ reduccionGrupoI edad := by
  unfold reduccionGrupoI minCentimos
  split
  · exact Nat.le_add_right _ _
  · decide

/-- [LISD 20.2.a] El tope del Grupo I se alcanza a los trece años: a los doce, a los trece y a los cero
años la reducción es la misma. -/
theorem el_tope_del_grupo_i_se_alcanza_a_los_trece_anios :
    reduccionGrupoI 13 = eurosC 47858 59 ∧ reduccionGrupoI 12 = eurosC 47858 59 ∧
      reduccionGrupoI 0 = eurosC 47858 59 := by decide

/-- [LISD 20.2.a] Por debajo del tope la reducción crece un año de edad cada vez. -/
theorem el_grupo_i_crece_al_disminuir_la_edad :
    reduccionGrupoI 20 = eurosC 15956 87 + eurosC 3990 72 ∧
      reduccionGrupoI 19 = eurosC 15956 87 + eurosC 3990 72 * 2 ∧
        reduccionGrupoI 14 = eurosC 15956 87 + eurosC 3990 72 * 7 := by decide

/-- [LISD 20.2.a] Reducción por grupos de parentesco. Solo el Grupo I depende de la edad; el Grupo IV no
tiene reducción. -/
def reduccionPorParentesco : GrupoParentesco → Nat → Centimos
  | .i, edad => reduccionGrupoI edad
  | .ii, _ => eurosC 15956 87
  | .iii, _ => eurosC 7993 46
  | .iv, _ => 0

/-- [LISD 20.2.a] «En las adquisiciones por colaterales de cuarto grado, grados más distantes y extraños, no
habrá lugar a reducción». -/
theorem el_grupo_iv_no_tiene_reduccion (edad : Nat) : reduccionPorParentesco .iv edad = 0 := rfl

/-- [LISD 20.2.a] La reducción del Grupo II es la base del Grupo I: 15.956,87 €. -/
theorem grupo_ii_y_grupo_iii :
    reduccionPorParentesco .ii 30 = eurosC 15956 87 ∧
      reduccionPorParentesco .iii 40 = eurosC 7993 46 := by decide

/-- [LISD 20.2.a] Reducción por discapacidad, que se aplica «además de las que pudieran corresponder en
función del grado de parentesco»: 47.858,59 € con un grado igual o superior al 33 por 100 e inferior al 65
por 100, y 150.253,03 € con un grado igual o superior al 65 por 100. -/
def reduccionPorDiscapacidad (gradoDeDiscapacidad : Nat) : Centimos :=
  if gradoDeDiscapacidad < 33 then 0
  else if gradoDeDiscapacidad < 65 then eurosC 47858 59
  else eurosC 150253 03

example : reduccionPorDiscapacidad 32 = 0 := by decide
example : reduccionPorDiscapacidad 33 = eurosC 47858 59 := by decide
example : reduccionPorDiscapacidad 64 = eurosC 47858 59 := by decide
example : reduccionPorDiscapacidad 65 = eurosC 150253 03 := by decide

/-- [LISD 20.2.a] Un grado de discapacidad del 33 por 100 o superior da derecho, como mínimo, a los
47.858,59 € del tramo bajo. -/
theorem con_discapacidad_del_33_por_100_hay_reduccion (grado : Nat) (h : 33 ≤ grado) :
    eurosC 47858 59 ≤ reduccionPorDiscapacidad grado := by
  unfold reduccionPorDiscapacidad
  rw [ite_eq_right (Nat.not_lt.mpr h)]
  split
  · exact Nat.le_refl _
  · exact Nat.le_add_left _ _

/-- [LISD 20.2.b] Reducción del 100 % de las cantidades percibidas por los beneficiarios de contratos de
seguros sobre la vida, «con un límite de 9.195,49 euros», cuando el parentesco con el contratante fallecido
sea de cónyuge, ascendiente, descendiente, adoptante o adoptado. -/
def reduccionSeguroVida (parentescoComputable : Bool) (cantidad : Centimos) : Centimos :=
  if parentescoComputable then minCentimos cantidad (eurosC 9195 49) else 0

/-- [LISD 20.2.b] «La reducción será única por sujeto pasivo cualquiera que fuese el número de contratos de
seguros de vida de los que sea beneficiario»: se aplica al conjunto de las cantidades percibidas. -/
def reduccionSeguroVidaUnica (parentescoComputable : Bool) (cantidades : List Centimos) : Centimos :=
  reduccionSeguroVida parentescoComputable (sumaCentimos cantidades)

example : reduccionSeguroVida true (euros 6000) = euros 6000 := by decide
example : reduccionSeguroVida true (euros 20000) = eurosC 9195 49 := by decide
/-- [LISD 20.2.b] Sin parentesco computable no hay reducción por el seguro de vida. -/
example : reduccionSeguroVida false (euros 6000) = 0 := by decide
/-- [LISD 20.2.b] Dos seguros de 6.000 € dan una sola reducción: 9.195,49 € y no 12.000 €. -/
example : reduccionSeguroVidaUnica true [euros 6000, euros 6000] = eurosC 9195 49 := by decide
/-- [LISD 20.2.b] El límite de 9.195,49 € no se supera por muchos contratos que se acumulen. -/
theorem el_limite_del_seguro_de_vida_no_se_supera (cantidades : List Centimos)
    (h : eurosC 9195 49 ≤ sumaCentimos cantidades) :
    reduccionSeguroVidaUnica true cantidades = eurosC 9195 49 := by
  unfold reduccionSeguroVidaUnica reduccionSeguroVida
  exact minCentimos_eq_der _ _ h

/-- [LISD 20.2.b] Párrafo tercero: la misma reducción se aplica en todo caso a los seguros que traigan causa
en actos de terrorismo o en servicios prestados en misiones internacionales humanitarias o de paz de
carácter público, «sin estar sometida al límite cuantitativo». -/
def reduccionSeguroVidaPorTerrorismoOMisionHumanitaria (cantidad : Centimos) : Centimos := cantidad

/-- [LISD 20.2.b] En el seguro por terrorismo o misión humanitaria la reducción es del 100 % sin límite: nunca
es inferior a la del párrafo primero. -/
theorem el_seguro_por_terrorismo_no_tiene_limite (cantidad : Centimos) :
    reduccionSeguroVida true cantidad ≤
      reduccionSeguroVidaPorTerrorismoOMisionHumanitaria cantidad := by
  unfold reduccionSeguroVida reduccionSeguroVidaPorTerrorismoOMisionHumanitaria
  rw [ite_eq_left rfl]
  exact minCentimos_le_izq _ _

/-- [LISD 20.2.b] Con una cantidad superior al límite, el seguro ordinario se queda en 9.195,49 € mientras el
del párrafo tercero llega al total percibido. -/
example : reduccionSeguroVida true (euros 50000) <
    reduccionSeguroVidaPorTerrorismoOMisionHumanitaria (euros 50000) := by decide

/-- [LISD 20.2.c] [LISD 20.6] [LISD 20.7] Requisito de permanencia de la adquisición: «siempre que la
adquisición se mantenga, durante los diez años siguientes al fallecimiento del causante, salvo que
falleciera el adquirente dentro de ese plazo». -/
structure Permanencia where
  aniosMantenidos : Nat := 0
  falleceElAdquirenteDentroDelPlazo : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 20.2.c] [LISD 20.6.c] La permanencia se cumple si la adquisición se mantuvo diez años o si el
adquirente falleció dentro del plazo. -/
def Permanencia.Cumplida (p : Permanencia) : Prop :=
  10 ≤ p.aniosMantenidos ∨ p.falleceElAdquirenteDentroDelPlazo = true

instance (p : Permanencia) : Decidable p.Cumplida := by
  unfold Permanencia.Cumplida; infer_instance

example : Permanencia.Cumplida ⟨10, false⟩ := by decide
/-- [LISD 20.2.c] A los nueve años la adquisición no se mantuvo el plazo. -/
example : ¬ Permanencia.Cumplida ⟨9, false⟩ := by decide
/-- [LISD 20.2.c] El fallecimiento del adquirente dentro del plazo salva la reducción. -/
example : Permanencia.Cumplida ⟨3, true⟩ := by decide

/-- [LISD 20.2.c] Datos de la reducción del 95 % del valor de la empresa individual, negocio profesional o
participaciones exentas en el Impuesto sobre el Patrimonio, o de los derechos de usufructo sobre los mismos,
en una adquisición «mortis causa». -/
structure ReduccionEmpresaFamiliar where
  /-- Valor del bien o derecho incluido en la base imponible. -/
  valor : Centimos := 0
  /-- [LISD 20.2.c] La adquisición corresponde a los cónyuges, descendientes o adoptados de la persona
  fallecida o, cuando no existan descendientes ni adoptados, a ascendientes, adoptantes y colaterales hasta el
  tercer grado; el cónyuge supérstite tiene derecho a la reducción del 95 % «en todo caso». -/
  causahabienteCualificado : Bool := false
  /-- [LISD 20.2.c] «Siempre que con motivo del fallecimiento se consolidara el pleno dominio en el cónyuge,
  descendientes o adoptados, o percibieran éstos los derechos debidos a la finalización del usufructo en forma
  de participaciones en la empresa, negocio o entidad afectada». -/
  seConsolidaElPlenoDominio : Bool := false
  /-- [LISD 20.2.c] La adquisición se mantiene «durante los diez años siguientes al fallecimiento del
  causante, salvo que falleciera el adquirente dentro de ese plazo». -/
  permanencia : Permanencia := {}
  deriving DecidableEq, Repr

/-- [LISD 20.2.c] Reducción del 95 % del valor de la empresa familiar «mortis causa», que solo procede si
concurren los tres requisitos del precepto: causahabiente cualificado, consolidación del pleno dominio con
motivo del fallecimiento y permanencia de la adquisición durante diez años. -/
def reduccionEmpresaFamiliar (r : ReduccionEmpresaFamiliar) : Centimos :=
  if r.causahabienteCualificado then
    if r.seConsolidaElPlenoDominio then
      if r.permanencia.Cumplida then aplicarPuntosBasicos r.valor 9500
      else 0
    else 0
  else 0

/-- [LISD 20.2.c] Un descendiente que consolida el pleno dominio y mantiene la adquisición diez años reduce el
95 % de los 100.000 € de la empresa familiar. -/
example : reduccionEmpresaFamiliar { valor := euros 100000, causahabienteCualificado := true,
                                     seConsolidaElPlenoDominio := true,
                                     permanencia := ⟨10, false⟩ } = euros 95000 := by decide
/-- [LISD 20.2.c] [LISD 20.2.a] Un extraño (Grupo IV) no es causahabiente cualificado: la empresa familiar no
tiene reducción del 95 %, aunque consolide el pleno dominio y mantenga la adquisición. -/
example : reduccionEmpresaFamiliar { valor := euros 100000, causahabienteCualificado := false,
                                     seConsolidaElPlenoDominio := true,
                                     permanencia := ⟨10, false⟩ } = 0 := by decide
/-- [LISD 20.2.c] Sin consolidación del pleno dominio con motivo del fallecimiento no hay reducción. -/
example : reduccionEmpresaFamiliar { valor := euros 100000, causahabienteCualificado := true,
                                     seConsolidaElPlenoDominio := false,
                                     permanencia := ⟨10, false⟩ } = 0 := by decide
/-- [LISD 20.2.c] Si la adquisición no se mantiene los diez años siguientes al fallecimiento, no hay
reducción. -/
example : reduccionEmpresaFamiliar { valor := euros 100000, causahabienteCualificado := true,
                                     seConsolidaElPlenoDominio := true,
                                     permanencia := ⟨9, false⟩ } = 0 := by decide

/-- [LISD 20.2.c] El 95 % no puede superar el valor de lo adquirido: la reducción es una parte de la
base imponible, no una cantidad añadida. -/
theorem la_empresa_familiar_no_supera_el_valor (r : ReduccionEmpresaFamiliar) :
    reduccionEmpresaFamiliar r ≤ r.valor := by
  unfold reduccionEmpresaFamiliar
  split
  · split
    · split
      · exact aplicarPuntosBasicos_le_importe r.valor 9500 (by decide)
      · exact Nat.zero_le _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- [LISD 20.2.c] Datos de la reducción del 95 % de la vivienda habitual del causante. -/
structure ReduccionViviendaHabitual where
  valorDeLaVivienda : Centimos := 0
  /-- [LISD 20.2.c] Causahabiente cónyuge, ascendiente o descendiente, o pariente colateral mayor de sesenta
  y cinco años que hubiese convivido con el causante durante los dos años anteriores al fallecimiento. -/
  causahabienteCualificado : Bool := false
  permanencia : Permanencia := {}
  deriving DecidableEq, Repr

/-- [LISD 20.2.c] Reducción del 95 % del valor de la vivienda habitual, «con el límite de 122.606,47 euros
para cada sujeto pasivo» y con el mismo requisito de permanencia de la empresa familiar. El criterio
`limiteViviendaSobreReduccion` decide si el límite recae sobre la reducción resultante (lectura adoptada) o
sobre el valor. -/
def reduccionViviendaHabitual (r : ReduccionViviendaHabitual) (c : Criterios := {}) : Centimos :=
  if r.causahabienteCualificado then
    if r.permanencia.Cumplida then
      if c.limiteViviendaSobreReduccion then
        minCentimos (aplicarPuntosBasicos r.valorDeLaVivienda 9500) (eurosC 122606 47)
      else aplicarPuntosBasicos (minCentimos r.valorDeLaVivienda (eurosC 122606 47)) 9500
    else 0
  else 0

example : reduccionViviendaHabitual { valorDeLaVivienda := euros 100000,
                                      causahabienteCualificado := true,
                                      permanencia := ⟨10, false⟩ } = euros 95000 := by decide
/-- [LISD 20.2.c] La reducción de la vivienda habitual no pasa de 122.606,47 €. -/
example : reduccionViviendaHabitual { valorDeLaVivienda := euros 400000,
                                      causahabienteCualificado := true,
                                      permanencia := ⟨10, false⟩ } = eurosC 122606 47 := by decide
/-- [LISD 20.2.c] Sin causahabiente cualificado no hay reducción de vivienda habitual. -/
example : reduccionViviendaHabitual { valorDeLaVivienda := euros 100000,
                                      causahabienteCualificado := false,
                                      permanencia := ⟨10, false⟩ } = 0 := by decide
/-- [LISD 20.2.c] La vivienda habitual tiene el mismo requisito de permanencia: si la adquisición no se
mantiene diez años, no hay reducción aunque el causahabiente sea cualificado. -/
example : reduccionViviendaHabitual { valorDeLaVivienda := euros 100000,
                                      causahabienteCualificado := true,
                                      permanencia := ⟨9, false⟩ } = 0 := by decide
/-- [LISD 20.2.c] Con la otra lectura del límite, la reducción es el 95 % de 122.606,47 €. -/
example : reduccionViviendaHabitual { valorDeLaVivienda := euros 400000,
                                      causahabienteCualificado := true,
                                      permanencia := ⟨10, false⟩ }
    { limiteViviendaSobreReduccion := false } = eurosC 116476 14 := by decide

/-- [LISD 20.2.c] La reducción de la vivienda habitual nunca supera el límite legal de 122.606,47 € por sujeto
pasivo, con independencia del valor de la vivienda. -/
theorem la_vivienda_habitual_no_supera_el_limite (r : ReduccionViviendaHabitual) :
    reduccionViviendaHabitual r { limiteViviendaSobreReduccion := true } ≤ eurosC 122606 47 := by
  unfold reduccionViviendaHabitual
  split
  · split
    · exact minCentimos_le_der _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- [LISD 20.3] «Si unos mismos bienes en un período máximo de diez años fueran objeto de dos o más
transmisiones "mortis causa" en favor de descendientes, en la segunda y ulteriores se deducirá de la base
imponible, además, el importe de lo satisfecho por el impuesto en las transmisiones precedentes». -/
def deduccionPorTransmisionesSucesivas (baseImponible impuestoDeLasTransmisionesPrecedentes : Centimos)
    (aniosEntreLasTransmisiones : Nat) (enFavorDeDescendientes : Bool) : Centimos :=
  if enFavorDeDescendientes then
    if aniosEntreLasTransmisiones ≤ 10 then
      minCentimos impuestoDeLasTransmisionesPrecedentes baseImponible
    else 0
  else 0

example : deduccionPorTransmisionesSucesivas (euros 100000) (euros 8000) 10 true = euros 8000 := by decide
/-- [LISD 20.3] A los once años la deducción por transmisiones sucesivas ya no procede. -/
example : deduccionPorTransmisionesSucesivas (euros 100000) (euros 8000) 11 true = 0 := by decide
/-- [LISD 20.3] La deducción solo juega «en favor de descendientes». -/
example : deduccionPorTransmisionesSucesivas (euros 100000) (euros 8000) 5 false = 0 := by decide
/-- [LISD 20.3] La deducción no puede dejar la base imponible por debajo de cero. -/
example : deduccionPorTransmisionesSucesivas (euros 5000) (euros 8000) 5 true = euros 5000 := by decide

/-- [LISD 20.3] El impuesto satisfecho en las transmisiones precedentes nunca se deduce dos veces: la
deducción se limita a la base imponible. -/
theorem la_deduccion_sucesiva_se_limita_a_la_base (base impuesto : Centimos) (anios : Nat) :
    deduccionPorTransmisionesSucesivas base impuesto anios true ≤ base := by
  unfold deduccionPorTransmisionesSucesivas
  split
  · split
    · exact minCentimos_le_der _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- [LISD 20.4] «En el caso de obligación real de contribuir, las reducciones aplicables serán las
establecidas en el apartado 2. Las mismas reducciones serán aplicables en el caso de obligación personal de
contribuir cuando el sujeto pasivo o el causante fuesen no residentes en territorio español». -/
def reduccionesDelApartado2Aplicables (obligacion : Obligacion)
    (sujetoPasivoOCausanteNoResidente : Bool) : Prop :=
  obligacion = .real ∨ sujetoPasivoOCausanteNoResidente = true

instance (o : Obligacion) (b : Bool) : Decidable (reduccionesDelApartado2Aplicables o b) := by
  unfold reduccionesDelApartado2Aplicables; infer_instance

example : reduccionesDelApartado2Aplicables .real false := by decide
example : reduccionesDelApartado2Aplicables .personal true := by decide
/-- [LISD 20.4] Con obligación personal y residencia en España no se aplica la regla del apartado 4. -/
example : ¬ reduccionesDelApartado2Aplicables .personal false := by decide

/-- [LISD 20.5] En las adquisiciones por donación «la base liquidable coincidirá, en todo caso, con la
imponible, salvo lo dispuesto en los siguientes apartados»: solo la reducen las del apartado 6 y el 7. -/
def baseLiquidableEnDonacion (baseImponible reduccionDeLosApartados6Y7 : Centimos) : Centimos :=
  restarTruncado baseImponible reduccionDeLosApartados6Y7

example : baseLiquidableEnDonacion (euros 100000) 0 = euros 100000 := by decide

/-- [LISD 20.6] [LISD 20.7] Condición subjetiva del donante: «que el donante tuviese sesenta y cinco o más
años o se encontrase en situación de incapacidad permanente, en grado de absoluta o gran invalidez». -/
structure Donante where
  edad : Nat := 0
  incapacidadPermanenteAbsolutaOGranInvalidez : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 20.6.a] El donante cumple la letra a) si tiene sesenta y cinco o más años o está en situación de
incapacidad permanente absoluta o gran invalidez. -/
def Donante.CumpleLaLetraA (d : Donante) : Prop :=
  65 ≤ d.edad ∨ d.incapacidadPermanenteAbsolutaOGranInvalidez = true

instance (d : Donante) : Decidable d.CumpleLaLetraA := by
  unfold Donante.CumpleLaLetraA; infer_instance

example : Donante.CumpleLaLetraA ⟨65, false⟩ := by decide
example : Donante.CumpleLaLetraA ⟨40, true⟩ := by decide
/-- [LISD 20.6.a] A los sesenta y cuatro años y sin incapacidad no se cumple la letra a). -/
example : ¬ Donante.CumpleLaLetraA ⟨64, false⟩ := by decide

/-- [LISD 20.6] Donación «inter vivos» de una empresa individual, negocio profesional o participaciones
exentas en el Impuesto sobre el Patrimonio en favor del cónyuge, descendientes o adoptados. -/
structure DonacionEmpresaFamiliar where
  valorDeAdquisicion : Centimos := 0
  donante : Donante := {}
  /-- [LISD 20.6.b] El donante venía ejerciendo funciones de dirección. -/
  veniaEjerciendoFuncionesDeDireccion : Bool := false
  /-- [LISD 20.6.b] Deja de ejercerlas y de percibir remuneraciones por ellas desde la transmisión. -/
  dejaDeEjercerYDePercibirRemuneraciones : Bool := false
  /-- [LISD 20.6.c] El donatario realizó actos de disposición u operaciones societarias que pueden minorar
  sustancialmente el valor de la adquisición. -/
  actosDeDisposicionQueMinoranElValor : Bool := false
  permanencia : Permanencia := {}
  deriving DecidableEq, Repr

/-- [LISD 20.6.b] «Si el donante viniere ejerciendo funciones de dirección, dejara de ejercer y de percibir
remuneraciones por el ejercicio de dichas funciones desde el momento de la transmisión». -/
def DonacionEmpresaFamiliar.CumpleLaLetraB (d : DonacionEmpresaFamiliar) : Prop :=
  d.veniaEjerciendoFuncionesDeDireccion = false ∨ d.dejaDeEjercerYDePercibirRemuneraciones = true

instance (d : DonacionEmpresaFamiliar) : Decidable d.CumpleLaLetraB := by
  unfold DonacionEmpresaFamiliar.CumpleLaLetraB; infer_instance

/-- [LISD 20.6] Reducción del 95 % del valor de adquisición, «siempre que concurran las condiciones
siguientes»: las letras a), b) y c) del apartado 6. -/
def reduccionDonacionEmpresaFamiliar (d : DonacionEmpresaFamiliar) : Centimos :=
  if d.donante.CumpleLaLetraA then
    if d.CumpleLaLetraB then
      if d.permanencia.Cumplida then
        if d.actosDeDisposicionQueMinoranElValor then 0
        else aplicarPuntosBasicos d.valorDeAdquisicion 9500
      else 0
    else 0
  else 0

example : reduccionDonacionEmpresaFamiliar { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
                                              permanencia := ⟨10, false⟩ } = euros 95000 := by decide
/-- [LISD 20.6.a] Un donante de 60 años sin incapacidad no tiene reducción. -/
example : reduccionDonacionEmpresaFamiliar { valorDeAdquisicion := euros 100000, donante := ⟨60, false⟩,
                                              permanencia := ⟨10, false⟩ } = 0 := by decide
/-- [LISD 20.6.b] Si venía ejerciendo funciones de dirección y no las deja, no hay reducción. -/
example : reduccionDonacionEmpresaFamiliar { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
                                              veniaEjerciendoFuncionesDeDireccion := true,
                                              dejaDeEjercerYDePercibirRemuneraciones := false,
                                              permanencia := ⟨10, false⟩ } = 0 := by decide
/-- [LISD 20.6.c] El donatario ha de mantener lo adquirido durante diez años. -/
example : reduccionDonacionEmpresaFamiliar { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
                                              permanencia := ⟨9, false⟩ } = 0 := by decide
/-- [LISD 20.6.c] Los actos de disposición que minoran el valor excluyen la reducción. -/
example : reduccionDonacionEmpresaFamiliar { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
                                              actosDeDisposicionQueMinoranElValor := true,
                                              permanencia := ⟨10, false⟩ } = 0 := by decide

/-- [LISD 20.6.b] La mera pertenencia al Consejo de Administración no es función de dirección: quien solo
está en el Consejo puede donar sin cesar en nada, de modo que la letra b) se cumple. -/
theorem el_consejo_de_administracion_no_es_direccion (d : DonacionEmpresaFamiliar)
    (h : d.veniaEjerciendoFuncionesDeDireccion = false) : d.CumpleLaLetraB := Or.inl h

/-- [LISD 20.7] Donación de bienes del Patrimonio Histórico Español o del Patrimonio Histórico o Cultural de
las Comunidades Autónomas, con las condiciones de las letras a) y c) del art. 20.6. -/
structure DonacionPatrimonioHistorico where
  valorDeAdquisicion : Centimos := 0
  donante : Donante := {}
  permanencia : Permanencia := {}
  /-- [LISD 20.7] El donatario dona los bienes, «de forma pura, simple e irrevocable», al Estado o a las demás
  Administraciones públicas territoriales o institucionales, lo que no vulnera el deber de mantenimiento. -/
  donadoAlEstadoOAdministracionPublica : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 20.7] Reducción del 95 % en la donación de bienes del Patrimonio Histórico, con las condiciones a) y
c) del apartado 6. -/
def reduccionPatrimonioHistorico (d : DonacionPatrimonioHistorico) : Centimos :=
  if d.donante.CumpleLaLetraA then
    if d.permanencia.Cumplida ∨ d.donadoAlEstadoOAdministracionPublica = true then
      aplicarPuntosBasicos d.valorDeAdquisicion 9500
    else 0
  else 0

example : reduccionPatrimonioHistorico { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
                                         permanencia := ⟨10, false⟩ } = euros 95000 := by decide
/-- [LISD 20.7] Donar los bienes al Estado no vulnera el deber de mantenimiento: la reducción se mantiene
aunque no hayan pasado los diez años. -/
example : reduccionPatrimonioHistorico { valorDeAdquisicion := euros 100000, donante := ⟨70, false⟩,
                                         permanencia := ⟨3, false⟩,
                                         donadoAlEstadoOAdministracionPublica := true } = euros 95000 := by decide
/-- [LISD 20.7] Sin cumplir la letra a) del art. 20.6 no hay reducción. -/
example : reduccionPatrimonioHistorico { valorDeAdquisicion := euros 100000, donante := ⟨60, false⟩,
                                         permanencia := ⟨10, false⟩ } = 0 := by decide

/-- [LISD 20.2] Datos de una adquisición «mortis causa» a efectos de las reducciones estatales del
apartado 2, «incluidas las de los beneficiarios de pólizas de seguros de vida». -/
structure MortisCausa where
  grupo : GrupoParentesco := .iv
  edadDelCausahabiente : Nat := 0
  gradoDeDiscapacidad : Nat := 0
  seguroConParentescoComputable : Bool := false
  cantidadesDeSeguroVida : List Centimos := []
  empresaFamiliar : ReduccionEmpresaFamiliar := {}
  viviendaHabitual : ReduccionViviendaHabitual := {}
  deriving DecidableEq, Repr

/-- [LISD 20.2] Reducciones estatales acumulables en una adquisición «mortis causa»: la del grupo de
parentesco, la adicional por discapacidad, la del seguro de vida y las del apartado 2.c), que se aplican
«con independencia de las reducciones que procedan de acuerdo con los apartados anteriores». -/
def reduccionMortisCausa (m : MortisCausa) (c : Criterios := {}) : Centimos :=
  reduccionPorParentesco m.grupo m.edadDelCausahabiente +
    reduccionPorDiscapacidad m.gradoDeDiscapacidad +
      reduccionSeguroVidaUnica m.seguroConParentescoComputable m.cantidadesDeSeguroVida +
        reduccionEmpresaFamiliar m.empresaFamiliar +
          reduccionViviendaHabitual m.viviendaHabitual c

/-- [LISD 20.2] La base liquidable es la base imponible menos las reducciones del apartado 2. -/
def baseLiquidableMortisCausa (m : MortisCausa) (baseImponible : Centimos) (c : Criterios := {}) :
    Centimos :=
  restarTruncado baseImponible (reduccionMortisCausa m c)

/-- [LISD 20.2] Un hijo de 50 años con una empresa familiar de 100.000 € reduce 95.000 € y 15.956,87 € por el
Grupo II; sin la empresa familiar, solo estos últimos. -/
example : reduccionMortisCausa { grupo := .ii, edadDelCausahabiente := 50,
                                 empresaFamiliar := { valor := euros 100000,
                                                      causahabienteCualificado := true,
                                                      seConsolidaElPlenoDominio := true,
                                                      permanencia := ⟨10, false⟩ } } =
    eurosC 15956 87 + euros 95000 := by decide
/-- [LISD 20.2.a] [LISD 20.2.c] Un sobrino (Grupo III) de 50 años no es causahabiente cualificado de la
empresa familiar: solo reduce los 7.993,46 € de su grupo. -/
example : reduccionMortisCausa { grupo := .iii, edadDelCausahabiente := 50,
                                 empresaFamiliar := { valor := euros 100000,
                                                      causahabienteCualificado := false,
                                                      seConsolidaElPlenoDominio := true,
                                                      permanencia := ⟨10, false⟩ } } =
    eurosC 7993 46 := by decide
/-- [LISD 20.2.a] Un hijo de 5 años acumula el tope del Grupo I y la reducción por discapacidad del 65 por
100. -/
example : reduccionMortisCausa { grupo := .i, edadDelCausahabiente := 5, gradoDeDiscapacidad := 65 } =
    eurosC 47858 59 + eurosC 150253 03 := by decide
/-- [LISD 20.2] Las reducciones no dejan la base liquidable por debajo de cero. -/
example : baseLiquidableMortisCausa { grupo := .ii, edadDelCausahabiente := 40 } (euros 10000) = 0 := by decide

/-- [LISD 20.2] La base liquidable nunca es negativa ni supera la base imponible: las reducciones se restan
truncando al cero. -/
theorem la_base_liquidable_no_supera_la_imponible (m : MortisCausa) (base : Centimos) (c : Criterios) :
    baseLiquidableMortisCausa m base c ≤ base := by
  unfold baseLiquidableMortisCausa restarTruncado
  exact Nat.sub_le _ _

/-! ## Tarifa (art. 21) -/

/-- [LISD 21.2] Escala estatal del impuesto, con los dieciséis tramos del BOE. En todos los tramos menos en
el último, `hasta` es el importe a partir del cual el tramo aplica `tipoRestoPB` a lo que exceda y
`cuotaAcumulada` la cuota íntegra que corresponde a ese importe; en el último, `hasta` es el umbral a partir
del cual se aplica el 34 por 100 «en adelante», sin límite superior. -/
def tramosTarifaEstatal : List Tramo :=
  [ { hasta := 0, cuotaAcumulada := 0, tipoRestoPB := 765 },
    { hasta := eurosC 7993 46, cuotaAcumulada := eurosC 611 50, tipoRestoPB := 850 },
    { hasta := eurosC 15980 91, cuotaAcumulada := eurosC 1290 43, tipoRestoPB := 935 },
    { hasta := eurosC 23968 36, cuotaAcumulada := eurosC 2037 26, tipoRestoPB := 1020 },
    { hasta := eurosC 31955 81, cuotaAcumulada := eurosC 2851 98, tipoRestoPB := 1105 },
    { hasta := eurosC 39943 26, cuotaAcumulada := eurosC 3734 59, tipoRestoPB := 1190 },
    { hasta := eurosC 47930 72, cuotaAcumulada := eurosC 4685 10, tipoRestoPB := 1275 },
    { hasta := eurosC 55918 17, cuotaAcumulada := eurosC 5703 50, tipoRestoPB := 1360 },
    { hasta := eurosC 63905 62, cuotaAcumulada := eurosC 6789 79, tipoRestoPB := 1445 },
    { hasta := eurosC 71893 07, cuotaAcumulada := eurosC 7943 98, tipoRestoPB := 1530 },
    { hasta := eurosC 79880 52, cuotaAcumulada := eurosC 9166 06, tipoRestoPB := 1615 },
    { hasta := eurosC 119757 67, cuotaAcumulada := eurosC 15606 22, tipoRestoPB := 1870 },
    { hasta := eurosC 159634 83, cuotaAcumulada := eurosC 23063 25, tipoRestoPB := 2125 },
    { hasta := eurosC 239389 13, cuotaAcumulada := eurosC 40011 04, tipoRestoPB := 2550 },
    { hasta := eurosC 398777 54, cuotaAcumulada := eurosC 80655 08, tipoRestoPB := 2975 },
    { hasta := eurosC 797555 08, cuotaAcumulada := eurosC 199291 40, tipoRestoPB := 3400 } ]

/-- [LISD 21.1] [LISD 21.2] Cuota íntegra aplicando la escala estatal a la base liquidable. -/
def cuotaIntegraEstatal (baseLiquidable : Centimos) : Centimos :=
  aplicarTarifa tramosTarifaEstatal baseLiquidable

/-- [LISD 21.2] La escala estatal tiene dieciséis tramos, del 7,65 por 100 al 34 por 100. -/
theorem la_escala_tiene_dieciseis_tramos : tramosTarifaEstatal.length = 16 := by decide

/-- [LISD 21.2] Cada umbral de la escala produce exactamente la cuota acumulada que publica el BOE. -/
theorem los_umbrales_dan_la_cuota_del_boe :
    (tramosTarifaEstatal.drop 1).all
      (fun t => decide (cuotaIntegraEstatal t.hasta = t.cuotaAcumulada)) = true := by decide

/-- [LISD 21.2] Los tipos crecen tramo a tramo: la escala es progresiva. -/
theorem los_tipos_crecen :
    (tramosTarifaEstatal.zip (tramosTarifaEstatal.drop 1)).all
      (fun p => decide (p.1.tipoRestoPB < p.2.tipoRestoPB)) = true := by decide

/-- [LISD 21.2] El tipo máximo de la escala es el 34 por 100. -/
theorem el_tipo_maximo_es_el_34_por_100 :
    (tramosTarifaEstatal.map Tramo.tipoRestoPB).all (fun pb => decide (pb ≤ 3400)) = true := by decide

/-- [LISD 21.2] La base liquidable de cero euros no paga nada. -/
example : cuotaIntegraEstatal 0 = 0 := by decide
/-- [LISD 21.2] Hasta 7.993,46 € se paga el 7,65 por 100: sobre 1.000 €, 76,50 €. -/
example : cuotaIntegraEstatal (euros 1000) = euros 76 + 50 := by decide
/-- [LISD 21.2] El primer escalón aplica el 7,65 por 100 al primer tramo y el 8,50 por 100 al resto. -/
example : cuotaIntegraEstatal (euros 10000) =
    eurosC 611 50 + aplicarPuntosBasicos (euros 10000 - eurosC 7993 46) 850 := by decide
/-- [LISD 21.2] En el último tramo el 34 por 100 se aplica «en adelante», sin escalón superior. -/
example : cuotaIntegraEstatal (euros 1000000) =
    eurosC 199291 40 + aplicarPuntosBasicos (euros 1000000 - eurosC 797555 08) 3400 := by decide

/-- Comprueba tramo a tramo que la cuota acumulada del BOE es la del tramo anterior más su tipo aplicado al
resto de base, con un margen de un céntimo por el redondeo al céntimo de la tabla publicada. -/
def cuotasAcumuladasCoherentes : List Tramo → Bool
  | [] => true
  | [_] => true
  | t :: t' :: resto =>
    decide (t'.cuotaAcumulada ≤
        t.cuotaAcumulada + aplicarPuntosBasicos (t'.hasta - t.hasta) t.tipoRestoPB + 1) &&
      decide (t.cuotaAcumulada + aplicarPuntosBasicos (t'.hasta - t.hasta) t.tipoRestoPB ≤
        t'.cuotaAcumulada + 1) &&
        cuotasAcumuladasCoherentes (t' :: resto)

/-- [LISD 21.2] Las cuotas acumuladas del BOE son coherentes tramo a tramo: reproducen la cuota del tramo
anterior más su tipo aplicado al resto de base, salvo el redondeo al céntimo de la tabla publicada. -/
theorem tarifa_del_boe_coherente : cuotasAcumuladasCoherentes tramosTarifaEstatal = true := by decide

/-- [LISD 21.1] La escala estatal se aplica «si la Comunidad Autónoma no hubiese aprobado la escala [...], o
si aquélla no hubiese asumido competencias normativas en materia de Impuesto sobre Sucesiones y Donaciones o
no resultase aplicable a los sujetos pasivos la normativa propia de la Comunidad». -/
def escalaEstatalAplicable (n : NormaAutonomica) : Prop := ¬ n.SeAplica

instance (n : NormaAutonomica) : Decidable (escalaEstatalAplicable n) :=
  inferInstanceAs (Decidable (¬ n.SeAplica))

example : escalaEstatalAplicable ⟨false, true⟩ := by decide
example : ¬ escalaEstatalAplicable ⟨true, true⟩ := by decide

/-- [LISD 21.3] «En el caso de obligación real de contribuir, la tarifa aplicable será la establecida en el
apartado anterior. La misma tarifa será aplicable, en el supuesto de obligación personal de contribuir, en los
casos de donación de bienes inmuebles situados en el extranjero o cuando el sujeto pasivo o el causante fuesen
no residentes en territorio español». -/
def tarifaEstatalObligatoria (obligacion : Obligacion) (donacionDeInmuebleEnElExtranjero : Bool)
    (sujetoPasivoOCausanteNoResidente : Bool) : Prop :=
  obligacion = .real ∨ donacionDeInmuebleEnElExtranjero = true ∨
    sujetoPasivoOCausanteNoResidente = true

instance (o : Obligacion) (b1 b2 : Bool) : Decidable (tarifaEstatalObligatoria o b1 b2) := by
  unfold tarifaEstatalObligatoria; infer_instance

example : tarifaEstatalObligatoria .real false false := by decide
example : tarifaEstatalObligatoria .personal true false := by decide
/-- [LISD 21.3] Con obligación personal, residencia en España y bienes en España rige la escala autonómica si
la hay; no la estatal. -/
example : ¬ tarifaEstatalObligatoria .personal false false := by decide

/-! ## Cuota tributaria (art. 22) -/

/-- [LISD 22.2] Tramos de patrimonio preexistente del contribuyente. -/
inductive TramoPatrimonio where
  /-- [LISD 22.2] «De 0 a 402.678,11». -/
  | hasta402678
  /-- [LISD 22.2] «De más de 402.678,11 a 2.007.380,43». -/
  | hasta2007380
  /-- [LISD 22.2] «De más de 2.007.380,43 a 4.020.770,98». -/
  | hasta4020770
  /-- [LISD 22.2] «Más de 4.020.770,98». -/
  | masDe4020770
  deriving DecidableEq, Repr, Inhabited

/-- [LISD 22.2] Tramo de patrimonio preexistente en que cae cada importe. -/
def tramoPatrimonio (patrimonioPreexistente : Centimos) : TramoPatrimonio :=
  if patrimonioPreexistente ≤ eurosC 402678 11 then .hasta402678
  else if patrimonioPreexistente ≤ eurosC 2007380 43 then .hasta2007380
  else if patrimonioPreexistente ≤ eurosC 4020770 98 then .hasta4020770
  else .masDe4020770

/-- [LISD 22.2] Tabla de coeficientes multiplicadores: por tramo de patrimonio preexistente y por grupo de
parentesco del art. 20. Los grupos I y II comparten coeficiente; el III y el IV tienen los suyos. -/
def coeficienteEstatal (t : TramoPatrimonio) (g : GrupoParentesco) : Diezmilesimas :=
  match t, g with
  | .hasta402678, .i => 10000
  | .hasta402678, .ii => 10000
  | .hasta402678, .iii => 15882
  | .hasta402678, .iv => 20000
  | .hasta2007380, .i => 10500
  | .hasta2007380, .ii => 10500
  | .hasta2007380, .iii => 16676
  | .hasta2007380, .iv => 21000
  | .hasta4020770, .i => 11000
  | .hasta4020770, .ii => 11000
  | .hasta4020770, .iii => 17471
  | .hasta4020770, .iv => 22000
  | .masDe4020770, .i => 12000
  | .masDe4020770, .ii => 12000
  | .masDe4020770, .iii => 19059
  | .masDe4020770, .iv => 24000

/-- [LISD 22.2] Los coeficientes crecen con el patrimonio preexistente del contribuyente. -/
theorem los_coeficientes_crecen_con_el_patrimonio (g : GrupoParentesco) :
    coeficienteEstatal .hasta402678 g ≤ coeficienteEstatal .hasta2007380 g ∧
      coeficienteEstatal .hasta2007380 g ≤ coeficienteEstatal .hasta4020770 g ∧
        coeficienteEstatal .hasta4020770 g ≤ coeficienteEstatal .masDe4020770 g := by
  cases g <;> decide

/-- [LISD 22.2] Para un mismo patrimonio, el coeficiente nunca baja al alejarse el parentesco: el Grupo IV
siempre paga al menos que el III, y el III al menos que los grupos I y II. -/
theorem el_parentesco_lejano_nunca_reduce_el_coeficiente (t : TramoPatrimonio) :
    coeficienteEstatal t .i ≤ coeficienteEstatal t .iii ∧
      coeficienteEstatal t .iii ≤ coeficienteEstatal t .iv := by
  cases t <;> decide

/-- [LISD 22.1] [LISD 22.2] Cuota tributaria: la cuota íntegra multiplicada por el coeficiente que corresponda
al tramo de patrimonio preexistente y al grupo de parentesco. -/
def cuotaTributaria (cuotaIntegra patrimonioPreexistente : Centimos)
    (g : GrupoParentesco) : Centimos :=
  aplicarCoeficiente cuotaIntegra (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g)

example : tramoPatrimonio (eurosC 402678 11) = .hasta402678 := by decide
example : tramoPatrimonio (eurosC 402678 12) = .hasta2007380 := by decide
/-- [LISD 22.2] Los umbrales del art. 22.2 son los de la tabla: 2.007.380,43 y 4.020.770,98. -/
example : tramoPatrimonio (eurosC 2007380 44) = .hasta4020770 := by decide
example : tramoPatrimonio (eurosC 4020770 99) = .masDe4020770 := by decide
/-- [LISD 22.2] Un cónyuge de 5.000 € de cuota íntegra con 100.000 € de patrimonio preexistente no sufre
incremento: coeficiente 1,0000. -/
example : cuotaTributaria (euros 5000) (euros 100000) .ii = euros 5000 := by decide
/-- [LISD 22.2] El mismo cónyuge con más de 4.020.770,98 € de patrimonio preexistente paga un 20 por 100 más. -/
example : cuotaTributaria (euros 5000) (euros 5000000) .ii = euros 6000 := by decide
/-- [LISD 22.2] Un extraño (Grupo IV) duplica la cuota desde el primer tramo. -/
example : cuotaTributaria (euros 5000) (euros 100000) .iv = euros 10000 := by decide

/-- [LISD 22.3] Reglas de valoración del patrimonio preexistente del contribuyente. -/
structure PatrimonioPreexistente where
  /-- [LISD 22.3.a] La valoración se realiza conforme a las reglas del Impuesto sobre el Patrimonio. -/
  valoradoSegunElImpuestoSobreElPatrimonio : Bool := true
  /-- [LISD 22.3.b] Valor de los bienes y derechos por cuya adquisición se satisfizo el impuesto como consecuencia
  de una donación anterior realizada por el causante, que se excluye. -/
  valorDeBienesYaGravadosPorDonacionAnterior : Centimos := 0
  /-- [LISD 22.3.c] Valor de los bienes y derechos que el cónyuge que hereda percibe como consecuencia de la
  disolución de la sociedad conyugal, que se incluye. -/
  valorPercibidoPorDisolucionDeLaSociedadConyugal : Centimos := 0
  deriving DecidableEq, Repr

/-- [LISD 22.3.b] [LISD 22.3.c] Patrimonio preexistente a efectos del coeficiente: se excluye lo ya gravado por
una donación anterior del causante y se incluye lo percibido por la disolución de la sociedad conyugal. -/
def PatrimonioPreexistente.valor (p : PatrimonioPreexistente) (valorSegunElPatrimonio : Centimos) : Centimos :=
  restarTruncado (valorSegunElPatrimonio + p.valorPercibidoPorDisolucionDeLaSociedadConyugal)
    p.valorDeBienesYaGravadosPorDonacionAnterior

/-- [LISD 22.3] La exclusión de lo ya gravado impide que el patrimonio preexistente crezca con el bien heredado que
se adquirió antes por donación. -/
theorem lo_ya_gravado_no_aumenta_el_patrimonio (p : PatrimonioPreexistente) (valor : Centimos) :
    p.valor valor ≤ valor + p.valorPercibidoPorDisolucionDeLaSociedadConyugal := by
  unfold PatrimonioPreexistente.valor restarTruncado
  exact Nat.sub_le _ _

/-- [LISD 22.3.b] Sin donación anterior el patrimonio preexistente no se reduce. -/
example : PatrimonioPreexistente.valor {} (euros 100000) = euros 100000 := by decide
/-- [LISD 22.3.b] Lo ya gravado por una donación anterior del causante se excluye del patrimonio preexistente. -/
example : PatrimonioPreexistente.valor { valorDeBienesYaGravadosPorDonacionAnterior := euros 400000 }
    (euros 500000) = euros 100000 := by decide
/-- [LISD 22.3.c] Lo percibido por la disolución de la sociedad conyugal se incluye. -/
example : PatrimonioPreexistente.valor { valorPercibidoPorDisolucionDeLaSociedadConyugal := euros 400000 }
    (euros 500000) = euros 900000 := by decide

/-- [LISD 22.4] «En el caso de obligación real de contribuir, el coeficiente multiplicador será el establecido en
el apartado 2. El mismo coeficiente multiplicador será aplicable en el supuesto de obligación personal de
contribuir, en los casos de donación de bienes inmuebles situados en el extranjero o cuando el sujeto pasivo o el
causante fuesen no residentes en territorio español». -/
def coeficienteEstatalObligatorio (obligacion : Obligacion) (donacionDeInmuebleEnElExtranjero : Bool)
    (sujetoPasivoOCausanteNoResidente : Bool) : Prop :=
  obligacion = .real ∨ donacionDeInmuebleEnElExtranjero = true ∨
    sujetoPasivoOCausanteNoResidente = true

instance (o : Obligacion) (b1 b2 : Bool) : Decidable (coeficienteEstatalObligatorio o b1 b2) := by
  unfold coeficienteEstatalObligatorio; infer_instance

example : coeficienteEstatalObligatorio .real false false := by decide
example : coeficienteEstatalObligatorio .personal true false := by decide
/-- [LISD 22.4] Con obligación personal, residencia en España y bienes en España no rige la tabla estatal por este
apartado. -/
example : ¬ coeficienteEstatalObligatorio .personal false false := by decide

/-- [LISD 22.2] Coeficiente multiplicador inmediato inferior al del tramo. -/
def tramoInmediatoInferior : TramoPatrimonio → Option TramoPatrimonio
  | .hasta402678 => none
  | .hasta2007380 => some .hasta402678
  | .hasta4020770 => some .hasta2007380
  | .masDe4020770 => some .hasta4020770

/-- [LISD 22.2] «El importe máximo del tramo de patrimonio preexistente que motivaría la aplicación del citado
coeficiente multiplicador inferior». -/
def limiteSuperiorDelTramoInferior : TramoPatrimonio → Option Centimos
  | .hasta402678 => none
  | .hasta2007380 => some (eurosC 402678 11)
  | .hasta4020770 => some (eurosC 2007380 43)
  | .masDe4020770 => some (eurosC 4020770 98)

/-- [LISD 22.2] «La diferencia entre la cuota tributaria obtenida por la aplicación del coeficiente
multiplicador que corresponda y la que resultaría de aplicar a la misma cuota íntegra el coeficiente
multiplicador inmediato inferior». -/
def incrementoDeCuotaPorCambioDeTramo (cuotaIntegra : Centimos) (g : GrupoParentesco)
    (t : TramoPatrimonio) : Centimos :=
  match tramoInmediatoInferior t with
  | none => 0
  | some inferior =>
    aplicarCoeficiente cuotaIntegra (coeficienteEstatal t g) -
      aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g)

/-- [LISD 22.2] Corrección del error de salto: «cuando la diferencia entre la cuota tributaria obtenida por la
aplicación del coeficiente multiplicador que corresponda y la que resultaría de aplicar a la misma cuota
íntegra el coeficiente multiplicador inmediato inferior sea mayor que la que exista entre el importe del
patrimonio preexistente tenido en cuenta para la liquidación y el importe máximo del tramo de patrimonio
preexistente que motivaría la aplicación del citado coeficiente multiplicador inferior, aquélla se reducirá en
el importe del exceso». -/
def reduccionPorErrorDeSalto (cuotaIntegra patrimonioPreexistente : Centimos)
    (g : GrupoParentesco) : Centimos :=
  match limiteSuperiorDelTramoInferior (tramoPatrimonio patrimonioPreexistente) with
  | none => 0
  | some maximoDelTramoInferior =>
    let incrementoDeCuota :=
      incrementoDeCuotaPorCambioDeTramo cuotaIntegra g (tramoPatrimonio patrimonioPreexistente)
    let incrementoDePatrimonio := patrimonioPreexistente - maximoDelTramoInferior
    if incrementoDeCuota ≤ incrementoDePatrimonio then 0
    else incrementoDeCuota - incrementoDePatrimonio

/-- [LISD 22.2] Cuota tributaria con la corrección del error de salto. -/
def cuotaTributariaCorregida (cuotaIntegra patrimonioPreexistente : Centimos)
    (g : GrupoParentesco) : Centimos :=
  cuotaTributaria cuotaIntegra patrimonioPreexistente g -
    reduccionPorErrorDeSalto cuotaIntegra patrimonioPreexistente g

/-- [LISD 22.2] En el primer tramo de patrimonio preexistente no hay coeficiente inmediato inferior y, por
tanto, no hay error de salto que corregir. -/
example : reduccionPorErrorDeSalto (euros 1000) (euros 100000) .iv = 0 := by decide
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402678 11) .iv = 0 := by decide
/-- [LISD 22.2] Con una cuota íntegra de 1.000 € y un patrimonio de 402.753,11 €, el Grupo IV pasa de un
coeficiente 2,0000 a un 2,1000: 100 € más de cuota por 75 € más de patrimonio, y el exceso de 25 € se reduce. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402753 11) .iv = euros 25 := by decide
/-- [LISD 22.2] El mismo caso con el Grupo I no produce error de salto: el coeficiente pasa de 1,0000 a
1,0500, esto es 50 € de cuota por 75 € de patrimonio. -/
example : reduccionPorErrorDeSalto (euros 1000) (eurosC 402753 11) .i = 0 := by decide
/-- [LISD 22.2] La cuota corregida es la que resulta de reducir el exceso. -/
example : cuotaTributariaCorregida (euros 1000) (eurosC 402753 11) .iv = euros 2075 := by decide
example : cuotaTributariaCorregida (euros 1000) (eurosC 402753 11) .i = euros 1050 := by decide

/-- [LISD 22.2] La corrección del error de salto nunca aumenta la cuota tributaria. -/
theorem el_error_de_salto_solo_reduce_la_cuota (cuotaIntegra patrimonioPreexistente : Centimos)
    (g : GrupoParentesco) :
    cuotaTributariaCorregida cuotaIntegra patrimonioPreexistente g ≤
      cuotaTributaria cuotaIntegra patrimonioPreexistente g := by
  unfold cuotaTributariaCorregida
  exact Nat.sub_le _ _

/-- Restar a `a` el exceso de `b` sobre `c` y sumar después `c` es restar `b`: la identidad que sostiene la
corrección del error de salto del art. 22.2. -/
theorem restaDeUnExceso (a b c : Nat) (hcb : c ≤ b) (hba : b ≤ a) : a - (b - c) = a - b + c := by
  omega

/-- [LISD 22.2] El error de salto se corrige mientras el incremento de patrimonio sea menor que el de cuota, y
solo hasta igualarlos: la cuota corregida es el mínimo entre la cuota tributaria y la del coeficiente inmediato
inferior más el incremento de patrimonio que provoca el cambio de tramo. En un tramo alcanzado de verdad, el
patrimonio preexistente supera siempre el máximo del tramo inferior, de modo que la resta no trunca. -/
theorem la_correccion_del_error_de_salto_es_el_minimo (cuotaIntegra patrimonioPreexistente : Centimos)
    (g : GrupoParentesco) (inferior : TramoPatrimonio) (maximoDelTramoInferior : Centimos)
    (hInferior : tramoInmediatoInferior (tramoPatrimonio patrimonioPreexistente) = some inferior)
    (hLimite : limiteSuperiorDelTramoInferior (tramoPatrimonio patrimonioPreexistente) =
      some maximoDelTramoInferior)
    (hCoeficiente : coeficienteEstatal inferior g ≤
      coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) :
    cuotaTributariaCorregida cuotaIntegra patrimonioPreexistente g =
      minCentimos (cuotaTributaria cuotaIntegra patrimonioPreexistente g)
        (aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) +
          (patrimonioPreexistente - maximoDelTramoInferior)) := by
  have hincremental : aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) ≤
      aplicarCoeficiente cuotaIntegra (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) := by
    unfold aplicarCoeficiente
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ hCoeficiente)
  cases hOpt : limiteSuperiorDelTramoInferior (tramoPatrimonio patrimonioPreexistente) with
  | none => rw [hOpt] at hLimite; exact absurd hLimite (by simp)
  | some maximo =>
    rw [hOpt] at hLimite
    have hm : maximo = maximoDelTramoInferior := Option.some.inj hLimite
    subst maximo
    unfold cuotaTributariaCorregida reduccionPorErrorDeSalto incrementoDeCuotaPorCambioDeTramo
      cuotaTributaria
    rw [hInferior, hOpt]
    dsimp only
    split
    · next hexceso =>
      have hmenor : aplicarCoeficiente cuotaIntegra
          (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) ≤
          aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) +
            (patrimonioPreexistente - maximoDelTramoInferior) := by
        rw [Nat.add_comm]
        exact Nat.le_add_of_sub_le hexceso
      rw [Nat.sub_zero, minCentimos_eq_izq _ _ hmenor]
    · next hexceso =>
      have hmenor : (patrimonioPreexistente - maximoDelTramoInferior) ≤
          aplicarCoeficiente cuotaIntegra
              (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) -
            aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) :=
        Nat.le_of_lt (Nat.lt_of_not_ge hexceso)
      have hidentidad :
          aplicarCoeficiente cuotaIntegra
                (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) -
              (aplicarCoeficiente cuotaIntegra
                    (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) -
                  aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) -
                (patrimonioPreexistente - maximoDelTramoInferior)) =
            aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) +
              (patrimonioPreexistente - maximoDelTramoInferior) := by
        rw [restaDeUnExceso _ _ _ hmenor (Nat.sub_le _ _), Nat.sub_sub_self hincremental]
      have hminimo : aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) +
          (patrimonioPreexistente - maximoDelTramoInferior) ≤
          aplicarCoeficiente cuotaIntegra (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) := by
        have hsucesor : (patrimonioPreexistente - maximoDelTramoInferior) + 1 ≤
            aplicarCoeficiente cuotaIntegra
                (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) -
              aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) :=
          Nat.succ_le_of_lt (Nat.lt_of_not_ge hexceso)
        have hcancelar : (aplicarCoeficiente cuotaIntegra
                (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) -
              aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g)) +
            aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) =
            aplicarCoeficiente cuotaIntegra
              (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) :=
          Nat.sub_add_cancel hincremental
        calc aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) +
              (patrimonioPreexistente - maximoDelTramoInferior)
            ≤ aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g) +
                (aplicarCoeficiente cuotaIntegra
                    (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) -
                  aplicarCoeficiente cuotaIntegra (coeficienteEstatal inferior g)) :=
              Nat.add_le_add_left (Nat.le_of_succ_le hsucesor) _
          _ = aplicarCoeficiente cuotaIntegra
                (coeficienteEstatal (tramoPatrimonio patrimonioPreexistente) g) := by
              rw [Nat.add_comm]
              exact hcancelar
      rw [hidentidad, minCentimos_eq_der _ _ hminimo]

/-! ## Deducciones y bonificaciones (arts. 23 y 23 bis) -/

/-- [LISD 23.1] Deducción por doble imposición internacional: la menor de «el importe efectivo de lo
satisfecho en el extranjero por razón de impuesto similar» y «el resultado de aplicar el tipo medio efectivo
de este impuesto al incremento patrimonial correspondiente a bienes que radiquen o derechos que puedan ser
ejercitados fuera de España». -/
def deduccionDobleImposicion (satisfechoEnElExtranjero : Centimos) (tipoMedioEfectivo : PuntosBasicos)
    (incrementoGravadoFueraDeEspana : Centimos) : Centimos :=
  minCentimos satisfechoEnElExtranjero
    (aplicarPuntosBasicos incrementoGravadoFueraDeEspana tipoMedioEfectivo)

/-- [LISD 23.1] La deducción por doble imposición internacional «solo procede cuando la sujeción al impuesto se
produzca por obligación personal». -/
def deduccionDobleImposicionProcede (obligacion : Obligacion) : Prop := obligacion = .personal

instance (o : Obligacion) : Decidable (deduccionDobleImposicionProcede o) := by
  unfold deduccionDobleImposicionProcede; infer_instance

example : deduccionDobleImposicionProcede .personal := by decide
/-- [LISD 23.1] Con obligación real no hay deducción por doble imposición internacional. -/
example : ¬ deduccionDobleImposicionProcede .real := by decide

/-- [LISD 23.1] La deducción nunca supera lo efectivamente satisfecho en el extranjero. -/
theorem la_deduccion_internacional_no_supera_lo_pagado (satisfecho : Centimos)
    (tipo : PuntosBasicos) (incremento : Centimos) :
    deduccionDobleImposicion satisfecho tipo incremento ≤ satisfecho :=
  minCentimos_le_izq _ _

/-- [LISD 23.1] Con un tipo medio del 20 por 100 y un incremento exterior de 50.000 €, el límite es 10.000 €:
si en el extranjero se pagaron 8.000 € se deducen 8.000 € y si se pagaron 15.000 € se deducen 10.000 €. -/
theorem la_deduccion_internacional_toma_la_menor :
    deduccionDobleImposicion (euros 8000) 2000 (euros 50000) = euros 8000 ∧
      deduccionDobleImposicion (euros 15000) 2000 (euros 50000) = euros 10000 := by decide

/-- [LISD 23.2] Deducciones y bonificaciones que las Comunidades Autónomas «podrán aprobar»; en todo caso
resultan «compatibles con las deducciones y bonificaciones establecidas en la normativa estatal» y se aplican
«con posterioridad a las reguladas por la normativa del Estado». -/
structure DeduccionAutonomica where
  importe : Centimos := 0
  aprobadaPorLaComunidad : Bool := false
  compatibleConLasEstatales : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 23.2] La deducción autonómica es aplicable si la aprueba la Comunidad y es compatible con las
estatales. -/
def DeduccionAutonomica.Aplicable (d : DeduccionAutonomica) : Prop :=
  d.aprobadaPorLaComunidad = true ∧ d.compatibleConLasEstatales = true

instance (d : DeduccionAutonomica) : Decidable d.Aplicable := by
  unfold DeduccionAutonomica.Aplicable; infer_instance

example : DeduccionAutonomica.Aplicable ⟨100, true, true⟩ := by decide
/-- [LISD 23.2] Una deducción autonómica que modifica las estatales no es compatible y no se aplica. -/
example : ¬ DeduccionAutonomica.Aplicable ⟨100, true, false⟩ := by decide
example : ¬ DeduccionAutonomica.Aplicable ⟨100, false, true⟩ := by decide

/-- [LISD 23 bis.1] Porcentaje de la bonificación de Ceuta y Melilla: 50 por 100 y, «no obstante, la
bonificación [...] se elevará al 99 por ciento para los causahabientes comprendidos [...] en los grupos I y II
señalados en el artículo 20». -/
def porcentajeBonificacionCeutaYMelilla : GrupoParentesco → PuntosBasicos
  | .i => 9900
  | .ii => 9900
  | .iii => 5000
  | .iv => 5000

/-- [LISD 23 bis.1] Bonificación de la cuota en Ceuta y Melilla. -/
def bonificacionCeutaYMelilla (cuota : Centimos) (g : GrupoParentesco) : Centimos :=
  aplicarPuntosBasicos cuota (porcentajeBonificacionCeutaYMelilla g)

/-- [LISD 23 bis.1] [LISD 23 bis.2] [LISD 23 bis.3] Requisitos de la bonificación de Ceuta y Melilla. -/
structure RequisitosCeutaYMelilla where
  /-- [LISD 23 bis.1] Adquisición «mortis causa» o cantidad percibida por un beneficiario de seguro sobre la
  vida que se acumula al resto de bienes y derechos de la porción hereditaria. -/
  mortisCausaOSeguroAcumulado : Bool := false
  /-- [LISD 23 bis.1] «El causante hubiera tenido su residencia habitual a la fecha del devengo en Ceuta o
  Melilla y durante los cinco años anteriores, contados fecha a fecha, que finalicen el día anterior al del
  devengo». -/
  residenciaDelCausanteEnCeutaOMelilla : Bool := false
  /-- [LISD 23 bis.2] [LISD 23 bis.3] Los inmuebles están situados en Ceuta o Melilla, o el adquirente tiene
  allí su residencia habitual. -/
  inmueblesOAdquirenteEnCeutaOMelilla : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 23 bis.1] [LISD 23 bis.2] [LISD 23 bis.3] La bonificación procede en las adquisiciones «mortis causa»
si el causante tenía la residencia habitual exigida, y en las «inter vivos» si los inmuebles o el adquirente
están en Ceuta o Melilla. -/
def RequisitosCeutaYMelilla.Procede (r : RequisitosCeutaYMelilla) : Prop :=
  (r.mortisCausaOSeguroAcumulado = true ∧ r.residenciaDelCausanteEnCeutaOMelilla = true) ∨
    (r.mortisCausaOSeguroAcumulado = false ∧ r.inmueblesOAdquirenteEnCeutaOMelilla = true)

instance (r : RequisitosCeutaYMelilla) : Decidable r.Procede := by
  unfold RequisitosCeutaYMelilla.Procede; infer_instance

example : RequisitosCeutaYMelilla.Procede ⟨true, true, false⟩ := by decide
example : RequisitosCeutaYMelilla.Procede ⟨false, false, true⟩ := by decide
/-- [LISD 23 bis.1] Sin la residencia del causante no hay bonificación en la adquisición «mortis causa». -/
example : ¬ RequisitosCeutaYMelilla.Procede ⟨true, false, true⟩ := by decide
/-- [LISD 23 bis.3] En las adquisiciones «inter vivos» la residencia del causante no basta: cuenta la del
adquirente o la situación de los inmuebles. -/
example : ¬ RequisitosCeutaYMelilla.Procede ⟨false, true, false⟩ := by decide

/-- [LISD 23 bis.1] [LISD 23 bis.2] [LISD 23 bis.3] Bonificación aplicable: cero si no concurren los
requisitos. -/
def bonificacionSiProcede (cuota : Centimos) (g : GrupoParentesco)
    (r : RequisitosCeutaYMelilla) : Centimos :=
  if r.Procede then bonificacionCeutaYMelilla cuota g else 0

example : bonificacionSiProcede (euros 10000) .iv ⟨true, true, false⟩ = euros 5000 := by decide
/-- [LISD 23 bis.1] Para los grupos I y II la bonificación se eleva al 99 por 100. -/
example : bonificacionSiProcede (euros 10000) .i ⟨true, true, false⟩ = euros 9900 := by decide
example : ¬ RequisitosCeutaYMelilla.Procede ⟨true, false, true⟩ := by decide
example : bonificacionSiProcede (euros 10000) .ii ⟨true, false, false⟩ = 0 := by decide

/-- [LISD 23 bis.4] «Para la aplicación de estas bonificaciones, se tendrán en cuenta las normas establecidas
sobre residencia habitual y puntos de conexión en la Ley 21/2001»: la residencia que exige el art. 23 bis se
acredita con esas normas, que el módulo recibe como dato. -/
def residenciaAcreditadaSegunLaLeyDeFinanciacion (residenciaAcreditada : Bool) : Prop :=
  residenciaAcreditada = true

instance (b : Bool) : Decidable (residenciaAcreditadaSegunLaLeyDeFinanciacion b) := by
  unfold residenciaAcreditadaSegunLaLeyDeFinanciacion; infer_instance

example : residenciaAcreditadaSegunLaLeyDeFinanciacion true := by decide
/-- [LISD 23 bis.4] Sin acreditar la residencia por las normas de la Ley 21/2001 no hay bonificación. -/
example : ¬ residenciaAcreditadaSegunLaLeyDeFinanciacion false := by decide

/-- [LISD 23 bis.1] La bonificación de Ceuta y Melilla no puede superar la cuota bonificada. -/
theorem la_bonificacion_no_supera_la_cuota (cuota : Centimos) (g : GrupoParentesco) :
    bonificacionCeutaYMelilla cuota g ≤ cuota := by
  unfold bonificacionCeutaYMelilla
  exact aplicarPuntosBasicos_le_importe cuota _ (by cases g <;> decide)

/-- [LISD 23 bis.1] La bonificación de los grupos I y II es mayor que la de los grupos III y IV para cualquier
cuota. -/
theorem los_grupos_i_y_ii_bonifican_mas (cuota : Centimos) :
    bonificacionCeutaYMelilla cuota .iii ≤ bonificacionCeutaYMelilla cuota .i := by
  unfold bonificacionCeutaYMelilla porcentajeBonificacionCeutaYMelilla
  exact Nat.div_le_div_right (Nat.mul_le_mul_left cuota (by decide))

/-! ## Devengo y prescripción (arts. 24 y 25) -/

/-- [LISD 24] Momento del devengo. -/
inductive MomentoDevengo where
  /-- [LISD 24.1] El día del fallecimiento del causante o del asegurado. -/
  | fallecimientoDelCausante
  /-- [LISD 24.1] Cuando adquiera firmeza la declaración de fallecimiento del ausente, conforme al art. 196 del
  Código Civil. -/
  | firmezaDeLaDeclaracionDeFallecimiento
  /-- [LISD 24.1] En las adquisiciones producidas en vida del causante por contratos y pactos sucesorios, el día
  en que se cause o celebre el acuerdo. -/
  | acuerdoEnContratoOPactoSucesorio
  /-- [LISD 24.2] En las transmisiones lucrativas «inter vivos», el día en que se cause o celebre el acto o
  contrato. -/
  | celebracionDelActoOContrato
  /-- [LISD 24.3] Cuando desaparecen la condición, el término, el fideicomiso u otra limitación que suspendían la
  efectividad de la adquisición. -/
  | desaparicionDeLaLimitacion
  deriving DecidableEq, Repr

/-- Datos de la adquisición a efectos del devengo. -/
structure AdquisicionConDevengo where
  via : HechoImponible
  /-- [LISD 24.1] Adquisición producida en vida del causante como consecuencia de contratos y pactos
  sucesorios. -/
  enVidaPorContratoOPactoSucesorio : Bool := false
  /-- [LISD 24.1] Declaración de fallecimiento del ausente que ha adquirido firmeza. -/
  declaracionDeFallecimientoFirme : Bool := false
  /-- [LISD 24.3] La efectividad de la adquisición está suspendida por condición, término, fideicomiso u otra
  limitación. -/
  efectividadSuspendida : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 24.1] [LISD 24.2] [LISD 24.3] Momento del devengo: la limitación del art. 24.3 pospone la adquisición
en todo caso; después, el fallecimiento o la firmeza de la declaración de fallecimiento en las adquisiciones
«mortis causa» y en los seguros, el acuerdo en los pactos sucesorios y la celebración del acto o contrato en las
transmisiones «inter vivos». -/
def AdquisicionConDevengo.Momento (a : AdquisicionConDevengo) : MomentoDevengo :=
  if a.efectividadSuspendida then .desaparicionDeLaLimitacion
  else
    match a.via with
    | .herencia =>
      if a.enVidaPorContratoOPactoSucesorio then .acuerdoEnContratoOPactoSucesorio
      else if a.declaracionDeFallecimientoFirme then .firmezaDeLaDeclaracionDeFallecimiento
      else .fallecimientoDelCausante
    | .seguroVida =>
      if a.declaracionDeFallecimientoFirme then .firmezaDeLaDeclaracionDeFallecimiento
      else .fallecimientoDelCausante
    | .donacion => .celebracionDelActoOContrato

example : AdquisicionConDevengo.Momento { via := .herencia } = .fallecimientoDelCausante := by decide
/-- [LISD 24.2] La donación devenga el día del acto o contrato. -/
example : AdquisicionConDevengo.Momento { via := .donacion } = .celebracionDelActoOContrato := by decide
/-- [LISD 24.1] Un pacto sucesorio devenga el día en que se causa o celebra el acuerdo, no el del fallecimiento. -/
example : AdquisicionConDevengo.Momento { via := .herencia, enVidaPorContratoOPactoSucesorio := true } =
    .acuerdoEnContratoOPactoSucesorio := by decide
/-- [LISD 24.3] Una adquisición sometida a condición devenga cuando la condición desaparece. -/
example : AdquisicionConDevengo.Momento { via := .herencia, efectividadSuspendida := true } =
    .desaparicionDeLaLimitacion := by decide

/-- [LISD 24.3] La limitación pospone el devengo sea cual sea el título de la adquisición: el art. 24.3 se aplica
a «toda adquisición de bienes cuya efectividad se halle suspendida». -/
theorem la_limitacion_pospone_el_devengo (a : AdquisicionConDevengo)
    (h : a.efectividadSuspendida = true) : a.Momento = .desaparicionDeLaLimitacion := by
  unfold AdquisicionConDevengo.Momento
  rw [h]
  rfl

/-- [LISD 25.1] El plazo de prescripción es el de la Ley General Tributaria, cuyo art. 66 lo fija en cuatro años
(«prescribirán a los cuatro años», `BOE-A-2003-23186`); el art. 25.1 no repite la cifra. -/
def plazoDePrescripcionEnAnios : Nat := 4

/-- [LISD 25.1] Ha prescrito el derecho cuando han transcurrido los años del art. 66 de la Ley General
Tributaria, a los que remite el art. 25.1. -/
def prescrito (aniosTranscurridos : Nat) : Prop := plazoDePrescripcionEnAnios ≤ aniosTranscurridos

instance (n : Nat) : Decidable (prescrito n) := by unfold prescrito; infer_instance

example : prescrito 4 := by decide
example : prescrito 7 := by decide
/-- [LISD 25.1] A los tres años no ha prescrito: el plazo es de cuatro. -/
example : ¬ prescrito 3 := by decide

/-- [LISD 25.2] «En el supuesto de escrituras autorizadas por funcionarios extranjeros, el plazo de prescripción
se computará desde la fecha de su presentación ante cualquier Administración española, salvo que un Tratado,
Convenio o Acuerdo Internacional, suscrito por España, fije otra fecha para el inicio de dicho plazo». -/
def inicioDeLaPrescripcion (fechaDePresentacion : Nat) (fechaDelTratado : Option Nat) : Nat :=
  match fechaDelTratado with
  | some fecha => fecha
  | none => fechaDePresentacion

/-- [LISD 25.2] Con tratado, el plazo corre desde la fecha que fija el tratado. -/
theorem el_tratado_desplaza_la_fecha_de_presentacion (presentacion tratado : Nat) :
    inicioDeLaPrescripcion presentacion (some tratado) = tratado := rfl

/-- [LISD 25.2] Sin tratado, el plazo corre desde la presentación ante la Administración española. -/
theorem sin_tratado_corre_la_presentacion (presentacion : Nat) :
    inicioDeLaPrescripcion presentacion none = presentacion := rfl

/-! ## Usufructo y otras instituciones (art. 26)

[LISD 26] manda aplicar estas reglas «a la tributación del derecho de usufructo, tanto a la constitución como a
la extinción, de las sustituciones, reservas, fideicomisos e instituciones sucesorias forales»; las reservas y los
fideicomisos no tienen regla de valoración propia y se resuelven con las del usufructo y la nuda propiedad, que es
lo que formalizan los apartados a) a f).

-/

/-- [LISD 26.a] Usufructo temporal: «se reputará proporcional al valor total de los bienes, en razón del 2 por 100
por cada período de un año, sin exceder del 70 por 100». -/
def usufructoTemporal (anios valorTotal : Centimos) : Centimos :=
  minCentimos (aplicarPuntosBasicos valorTotal (200 * anios)) (aplicarPuntosBasicos valorTotal 7000)

example : usufructoTemporal 10 (euros 100000) = euros 20000 := by decide
example : usufructoTemporal 0 (euros 100000) = 0 := by decide
/-- [LISD 26.a] A los treinta y cinco años el 2 % anual llega justo al 70 por 100. -/
example : usufructoTemporal 35 (euros 100000) = euros 70000 := by decide
/-- [LISD 26.a] A los cuarenta años el 2 % anual pasaría del 70 por 100 y la ley lo corta. -/
example : usufructoTemporal 40 (euros 100000) = euros 70000 := by decide

/-- [LISD 26.a] El usufructo temporal nunca pasa del 70 por 100 del valor total. -/
theorem el_usufructo_temporal_no_pasa_del_setenta (anios valor : Centimos) :
    usufructoTemporal anios valor ≤ aplicarPuntosBasicos valor 7000 := minCentimos_le_der _ _

/-- [LISD 26.a] El usufructo temporal nunca supera el valor de los bienes. -/
theorem el_usufructo_temporal_no_supera_el_valor (anios valor : Centimos) :
    usufructoTemporal anios valor ≤ valor :=
  Nat.le_trans (minCentimos_le_der _ _) (aplicarPuntosBasicos_le_importe valor 7000 (by decide))

/-- Años que se descuentan del 70 por 100 inicial del usufructo vitalicio ([LISD 26.a]), según la lectura que
adopte `Criterios.usufructoVitalicioDesdeVeinte`. -/
def restaDelUsufructoVitalicio (edad : Nat) (c : Criterios := {}) : Nat :=
  if c.usufructoVitalicioDesdeVeinte then edad - 19 else edad - 20

/-- [LISD 26.a] Porcentaje del usufructo vitalicio: 70 por 100 «cuando el usufructuario cuente menos de veinte
años, minorando a medida que aumenta la edad, en la proporción de un 1 por 100 menos por cada año más, con el
límite mínimo del 10 por 100 del valor total». -/
def porcentajeUsufructoVitalicio (edad : Nat) (c : Criterios := {}) : PuntosBasicos :=
  if edad < 20 then 7000
  else if restaDelUsufructoVitalicio edad c ≤ 60 then 7000 - 100 * restaDelUsufructoVitalicio edad c
  else 1000

example : porcentajeUsufructoVitalicio 19 = 7000 := by decide
/-- [LISD 26.a] Con la lectura adoptada, a los veinte años el usufructo vale el 69 por 100. -/
example : porcentajeUsufructoVitalicio 20 = 6900 := by decide
/-- [LISD 26.a] Con la lectura literal, a los veinte años todavía vale el 70 por 100. -/
example : porcentajeUsufructoVitalicio 20 { usufructoVitalicioDesdeVeinte := false } = 7000 := by decide
/-- [LISD 26.a] A los diecinueve años ambas lecturas coinciden en el 70 por 100. -/
example : porcentajeUsufructoVitalicio 19 =
    porcentajeUsufructoVitalicio 19 { usufructoVitalicioDesdeVeinte := false } := by decide
/-- [LISD 26.a] A los veintiún años las lecturas ya difieren: 68 por 100 frente a 69 por 100. -/
example : porcentajeUsufructoVitalicio 21 = 6800 ∧
    porcentajeUsufructoVitalicio 21 { usufructoVitalicioDesdeVeinte := false } = 6900 := by decide
/-- [LISD 26.a] El mínimo del 10 por 100 se alcanza a los setenta y nueve años y se mantiene. -/
example : porcentajeUsufructoVitalicio 79 = 1000 := by decide
example : porcentajeUsufructoVitalicio 90 = 1000 := by decide

/-- [LISD 26.a] El porcentaje del usufructo vitalicio nunca supera el 70 por 100. -/
theorem el_porcentaje_vitalicio_no_supera_el_setenta (edad : Nat) (c : Criterios) :
    porcentajeUsufructoVitalicio edad c ≤ 7000 := by
  unfold porcentajeUsufructoVitalicio
  split
  · decide
  · split
    · exact Nat.sub_le _ _
    · decide

/-- [LISD 26.a] El porcentaje del usufructo vitalicio nunca baja del 10 por 100. -/
theorem el_porcentaje_vitalicio_no_baja_del_diez (edad : Nat) (c : Criterios) :
    1000 ≤ porcentajeUsufructoVitalicio edad c := by
  unfold porcentajeUsufructoVitalicio
  split
  · decide
  · split
    · next hle =>
      have hproducto : 100 * restaDelUsufructoVitalicio edad c ≤ 6000 :=
        Nat.le_trans (Nat.mul_le_mul_left 100 hle) (by decide)
      exact Nat.le_sub_of_add_le (by omega)
    · decide

/-- [LISD 26.a] Valor del usufructo vitalicio. -/
def usufructoVitalicio (edad valorTotal : Centimos) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos valorTotal (porcentajeUsufructoVitalicio edad c)

/-- [LISD 26.a] Nuda propiedad: «se computará por la diferencia entre el valor del usufructo y el valor total de
los bienes». -/
def nudaPropiedad (valorTotal usufructo : Centimos) : Centimos := valorTotal - usufructo

/-- [LISD 26.a] Usufructo y nuda propiedad suman el valor total de los bienes. -/
theorem usufructo_mas_nuda_propiedad (valorTotal usufructo : Centimos) (h : usufructo ≤ valorTotal) :
    nudaPropiedad valorTotal usufructo + usufructo = valorTotal := by
  unfold nudaPropiedad
  exact Nat.sub_add_cancel h

/-- [LISD 26.a] La nuda propiedad nunca supera el valor total de los bienes. -/
theorem la_nuda_propiedad_no_supera_el_valor (valorTotal usufructo : Centimos) :
    nudaPropiedad valorTotal usufructo ≤ valorTotal := Nat.sub_le _ _

/-- [LISD 26.a] «En los usufructos vitalicios que, a su vez, sean temporales, la nuda propiedad se valorará
aplicando, de las reglas anteriores, aquella que le atribuya menor valor»: se toma el mayor de los dos
usufructos y se resta del valor total. -/
def usufructoVitalicioYTemporal (anios edad valorTotal : Centimos) (c : Criterios := {}) : Centimos :=
  maxCentimos (usufructoTemporal anios valorTotal) (usufructoVitalicio edad valorTotal c)

/-- [LISD 26.a] Nuda propiedad en el usufructo vitalicio que a la vez es temporal. -/
def nudaPropiedadVitaliciaYTemporal (anios edad valorTotal : Centimos) (c : Criterios := {}) : Centimos :=
  nudaPropiedad valorTotal (usufructoVitalicioYTemporal anios edad valorTotal c)

/-- [LISD 26.a] La nuda propiedad del usufructo vitalicio y temporal a la vez no supera la que resultaría de
aplicar por separado la regla temporal ni la vitalicia: se queda con la que da menor valor. -/
theorem la_nuda_propiedad_mixta_toma_la_menor (anios edad valorTotal : Centimos) (c : Criterios) :
    nudaPropiedadVitaliciaYTemporal anios edad valorTotal c ≤
        nudaPropiedad valorTotal (usufructoTemporal anios valorTotal) ∧
      nudaPropiedadVitaliciaYTemporal anios edad valorTotal c ≤
        nudaPropiedad valorTotal (usufructoVitalicio edad valorTotal c) := by
  constructor
  · unfold nudaPropiedadVitaliciaYTemporal nudaPropiedad usufructoVitalicioYTemporal
    exact Nat.sub_le_sub_left (le_maxCentimos_izq _ _) valorTotal
  · unfold nudaPropiedadVitaliciaYTemporal nudaPropiedad usufructoVitalicioYTemporal
    exact Nat.sub_le_sub_left (le_maxCentimos_der _ _) valorTotal

/-- [LISD 26.b] Uso y habitación: «el valor [...] será el que resulte de aplicar al 75 por 100 del valor de los
bienes sobre los que fueron impuestos las reglas correspondientes a la valoración de los usufructos temporales o
vitalicios, según los casos». -/
def usoYTemporal (anios valorTotal : Centimos) : Centimos :=
  usufructoTemporal anios (aplicarPuntosBasicos valorTotal 7500)

/-- [LISD 26.b] Uso y habitación vitalicio. -/
def usoYVitalicio (edad valorTotal : Centimos) (c : Criterios := {}) : Centimos :=
  usufructoVitalicio edad (aplicarPuntosBasicos valorTotal 7500) c

example : usoYTemporal 10 (euros 100000) = euros 15000 := by decide

/-- [LISD 26.b] El derecho de uso y habitación nunca supera el valor de los bienes sobre los que se impone. -/
theorem el_uso_y_habitacion_no_supera_el_valor (anios valor : Centimos) :
    usoYTemporal anios valor ≤ valor :=
  Nat.le_trans (el_usufructo_temporal_no_supera_el_valor anios _)
    (aplicarPuntosBasicos_le_importe valor 7500 (by decide))

/-- [LISD 26.a] [LISD 26.c] [LISD 30.1] Tipo medio efectivo de gravamen: la cuota de referencia dividida por su
base y aplicada a la base que corresponda. Se usa al liquidar la nuda propiedad con el tipo medio del valor
íntegro ([LISD 26.a]), al extinguirse el usufructo ([LISD 26.c]) y al acumular donaciones ([LISD 30.1]). -/
def cuotaAlTipoMedioEfectivo (baseDeReferencia cuotaDeReferencia baseAGravar : Centimos) : Centimos :=
  if baseDeReferencia = 0 then 0 else baseAGravar * cuotaDeReferencia / baseDeReferencia

/-- [LISD 26.a] El tipo medio aplicado a su propia base devuelve la cuota de referencia. -/
theorem el_tipo_medio_aplicado_a_su_base (base cuota : Centimos) (h : 0 < base) :
    cuotaAlTipoMedioEfectivo base cuota base = cuota := by
  unfold cuotaAlTipoMedioEfectivo
  rw [ite_eq_right (Nat.ne_of_gt h)]
  exact Nat.mul_div_cancel_left cuota h

/-- [LISD 26.a] Sin base de referencia no hay tipo medio que aplicar. -/
theorem sin_base_no_hay_tipo_medio (cuota baseAGravar : Centimos) :
    cuotaAlTipoMedioEfectivo 0 cuota baseAGravar = 0 := rfl

/-- [LISD 26.d] «Siempre que el adquirente tenga facultad de disponer de los bienes, el impuesto se liquidará en
pleno dominio, sin perjuicio de la devolución que, en su caso, proceda». -/
def baseDelDerechoLimitado (plenoDominio valorDelDerecho : Centimos)
    (facultadDeDisponer : Bool) : Centimos :=
  if facultadDeDisponer then plenoDominio else valorDelDerecho

example : baseDelDerechoLimitado (euros 100000) (euros 30000) true = euros 100000 := by decide
example : baseDelDerechoLimitado (euros 100000) (euros 30000) false = euros 30000 := by decide

/-- [LISD 26.d] Con facultad de disponer se liquida el pleno dominio, no el derecho limitado, cualquiera que sea
el valor del derecho. -/
theorem con_facultad_de_disponer_se_liquida_el_pleno_dominio (pleno valor : Centimos) :
    baseDelDerechoLimitado pleno valor true = pleno := by
  unfold baseDelDerechoLimitado
  rw [ite_eq_left rfl]

/-- [LISD 26.e] «La atribución del derecho a disfrutar de todo o parte de los bienes de la herencia, temporal o
vitaliciamente, tendrá a efectos fiscales la consideración de usufructo, y se valorará conforme a las reglas
anteriores». -/
def valorDeLaAtribucionDelDisfrute (temporal : Bool) (anios edad valorTotal : Centimos)
    (c : Criterios := {}) : Centimos :=
  if temporal then usufructoTemporal anios valorTotal else usufructoVitalicio edad valorTotal c

example : valorDeLaAtribucionDelDisfrute true 10 0 (euros 100000) = euros 20000 := by decide
example : valorDeLaAtribucionDelDisfrute false 0 20 (euros 100000) = euros 69000 := by decide

/-- [LISD 26.f] Sustituciones hereditarias. -/
inductive Sustitucion where
  /-- [LISD 26.f] Sustitución vulgar. -/
  | vulgar
  /-- [LISD 26.f] Sustitución pupilar. -/
  | pupilar
  /-- [LISD 26.f] Sustitución ejemplar. -/
  | ejemplar
  deriving DecidableEq, Repr

/-- [LISD 26.f] «En la sustitución vulgar se entenderá que el sustituto hereda al causante y en las
sustituciones pupilar y ejemplar que hereda al sustituido». -/
def Sustitucion.HeredaAlCausante : Sustitucion → Bool
  | .vulgar => true
  | .pupilar => false
  | .ejemplar => false

/-- [LISD 26.f] Solo en la sustitución vulgar el sustituto hereda al causante; en la pupilar y en la ejemplar
hereda al sustituido, de modo que el parentesco que cuenta es otro. -/
theorem solo_la_vulgar_hereda_al_causante :
    Sustitucion.HeredaAlCausante .vulgar = true ∧
      Sustitucion.HeredaAlCausante .pupilar = false ∧
        Sustitucion.HeredaAlCausante .ejemplar = false := by decide

/-! ## Partición y excesos de adjudicación (art. 27) -/

/-- [LISD 27.1] «Los aumentos que en la comprobación de valores resulten se prorratearán entre los distintos
adquirentes o herederos», porque la partición se considera hecha «con estricta igualdad y con arreglo a las
normas reguladoras de la sucesión». -/
def prorrateoDelAumento (aumento : Centimos) (numeroDeAdquirentes : Nat) : Centimos :=
  if numeroDeAdquirentes = 0 then 0 else aumento / numeroDeAdquirentes

example : prorrateoDelAumento (euros 30000) 3 = euros 10000 := by decide
example : prorrateoDelAumento (euros 30000) 0 = 0 := by decide

/-- [LISD 27.1] El prorrateo nunca reparte más valor del aumentado. -/
theorem el_prorrateo_no_supera_el_aumento (aumento : Centimos) (n : Nat) :
    prorrateoDelAumento aumento n ≤ aumento := by
  unfold prorrateoDelAumento
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_self _ _

/-- [LISD 27.2] «Si los bienes en cuya comprobación resultare aumento de valores [...] fuesen atribuidos
específicamente por el testador a persona determinada o adjudicados en concepto distinto del de herencia, los
aumentos o disminuciones afectarán sólo al que adquiera dichos bienes»: en ese caso no hay prorrateo. -/
def prorrateoDelAumentoSegunLaAtribucion (aumento : Centimos) (numeroDeAdquirentes : Nat)
    (atribuidoEspecificamenteAlAdquirente : Bool) : Centimos :=
  if atribuidoEspecificamenteAlAdquirente then aumento
  else prorrateoDelAumento aumento numeroDeAdquirentes

example : prorrateoDelAumentoSegunLaAtribucion (euros 30000) 3 true = euros 30000 := by decide
example : prorrateoDelAumentoSegunLaAtribucion (euros 30000) 3 false = euros 10000 := by decide

/-- [LISD 27.2] Al adquirente a quien el testador atribuyó específicamente los bienes le afecta todo el aumento,
sin prorrateo. -/
theorem la_atribucion_especifica_concentra_el_aumento (aumento : Centimos) (n : Nat) :
    prorrateoDelAumentoSegunLaAtribucion aumento n true = aumento := by
  unfold prorrateoDelAumentoSegunLaAtribucion
  rw [ite_eq_left rfl]

/-- [LISD 27.3] Hay exceso de adjudicación cuando «el valor comprobado de lo adjudicado a uno de los herederos o
legatarios exceda del 50 por 100 del valor que le correspondería en virtud de su título».

Interpretación: «exceda del 50 por 100 del valor» se lee como exceder en más del 50 por 100 de lo que le
corresponde, es decir, superar una vez y media su cuota hereditaria (2 × adjudicado > 3 × título). La lectura
literal alternativa —bastaría con superar la mitad del valor— convertiría en exceso casi cualquier adjudicación
y no encaja con el sentido de «exceso» como desviación de la partición.
Caso: a quien le corresponden 100.000 € se le adjudican 160.000 €: hay exceso; con 150.000 € justos, no.
Fuente: LISD art. 27.3 (BOE-A-1987-28141). -/
def hayExcesoDeAdjudicacion (valorAdjudicado valorSegunElTitulo : Centimos) : Prop :=
  2 * valorAdjudicado > 3 * valorSegunElTitulo

instance (a b : Centimos) : Decidable (hayExcesoDeAdjudicacion a b) := by
  unfold hayExcesoDeAdjudicacion; infer_instance

example : hayExcesoDeAdjudicacion (euros 160000) (euros 100000) := by decide
example : hayExcesoDeAdjudicacion (euros 250000) (euros 100000) := by decide
/-- [LISD 27.3] Justo el 150 por 100 no es exceso: la ley exige que se «exceda». -/
example : ¬ hayExcesoDeAdjudicacion (euros 150000) (euros 100000) := by decide
example : ¬ hayExcesoDeAdjudicacion (euros 140000) (euros 100000) := by decide

/-- [LISD 27.3] La comprobación solo genera exceso por encima del 150 por 100 de la cuota hereditaria: una
adjudicación que no llega a esa cota no lo produce. -/
theorem por_debajo_del_150_por_100_no_hay_exceso (valorAdjudicado valorSegunElTitulo : Centimos)
    (h : 2 * valorAdjudicado ≤ 3 * valorSegunElTitulo) :
    ¬ hayExcesoDeAdjudicacion valorAdjudicado valorSegunElTitulo := by
  unfold hayExcesoDeAdjudicacion
  exact Nat.not_lt.mpr h

/-! ## Repudiación y renuncia (art. 28) -/

/-- [LISD 28] Modalidades de renuncia a la herencia o legado. -/
inductive Renuncia where
  /-- [LISD 28.1] Repudiación o renuncia pura, simple y gratuita. -/
  | puraSimpleYGratuita
  /-- [LISD 28.2] Renuncia en favor de persona determinada. -/
  | enFavorDePersonaDeterminada
  deriving DecidableEq, Repr

/-- [LISD 28] Quién tributa por la renuncia. -/
inductive Tributa where
  /-- [LISD 28.1] Los beneficiarios de la parte repudiada o renunciada. -/
  | elBeneficiarioDeLaParteRepudiada
  /-- [LISD 28.2] El renunciante, sin perjuicio de lo que deba liquidarse por la cesión o donación. -/
  | elRenunciante
  /-- [LISD 28.3] La renuncia se reputa donación. -/
  | comoDonacion
  deriving DecidableEq, Repr

/-- [LISD 28.1] [LISD 28.2] [LISD 28.3] Sujeto que tributa: si la renuncia se hace «después de prescrito el
impuesto correspondiente a la herencia o legado», se reputa donación; en otro caso, tributan los beneficiarios de
la parte repudiada si la renuncia es pura, simple y gratuita, y el renunciante si es en favor de persona
determinada. -/
def tributaPorLaRenuncia (tipo : Renuncia) (impuestoDeLaHerenciaYaPrescrito : Bool) : Tributa :=
  if impuestoDeLaHerenciaYaPrescrito then .comoDonacion
  else
    match tipo with
    | .puraSimpleYGratuita => .elBeneficiarioDeLaParteRepudiada
    | .enFavorDePersonaDeterminada => .elRenunciante

example : tributaPorLaRenuncia .puraSimpleYGratuita false = .elBeneficiarioDeLaParteRepudiada := by decide
example : tributaPorLaRenuncia .enFavorDePersonaDeterminada false = .elRenunciante := by decide
/-- [LISD 28.3] La renuncia posterior a la prescripción se reputa donación, sea pura o en favor de persona
determinada. -/
example : tributaPorLaRenuncia .puraSimpleYGratuita true = .comoDonacion := by decide
example : tributaPorLaRenuncia .enFavorDePersonaDeterminada true = .comoDonacion := by decide

/-- [LISD 28.3] La renuncia hecha después de prescrito el impuesto se liquida como donación, cualquiera que sea
su forma. -/
theorem la_renuncia_posterior_a_la_prescripcion_es_donacion (tipo : Renuncia) :
    tributaPorLaRenuncia tipo true = .comoDonacion := by
  unfold tributaPorLaRenuncia
  rw [ite_eq_left rfl]

/-- [LISD 28.1] «En cuanto al parentesco con el causante, se tendrá en cuenta el del renunciante o el del que
repudia cuando tenga señalado uno superior al que correspondería al beneficiario»: se toma el grupo más lejano de
los dos. -/
def grupoAplicableEnLaRenuncia (grupoDelRenunciante grupoDelBeneficiario : GrupoParentesco) :
    GrupoParentesco :=
  if grupoDelRenunciante.orden ≤ grupoDelBeneficiario.orden then grupoDelBeneficiario
  else grupoDelRenunciante

example : grupoAplicableEnLaRenuncia .i .iii = .iii := by decide
example : grupoAplicableEnLaRenuncia .iv .ii = .iv := by decide
example : grupoAplicableEnLaRenuncia .ii .ii = .ii := by decide

/-- [LISD 28.1] El grupo que se aplica en la renuncia nunca es más favorable que el del renunciante ni que el del
beneficiario. -/
theorem el_grupo_de_la_renuncia_es_el_mas_lejano (renunciante beneficiario : GrupoParentesco) :
    renunciante.orden ≤ (grupoAplicableEnLaRenuncia renunciante beneficiario).orden ∧
      beneficiario.orden ≤ (grupoAplicableEnLaRenuncia renunciante beneficiario).orden := by
  cases renunciante <;> cases beneficiario <;> decide

/-! ## Donaciones con causa onerosa (art. 29) -/

/-- [LISD 29] «Las donaciones con causa onerosa y las remuneratorias tributarán por tal concepto y por su total
importe. Si existieran recíprocas prestaciones o se impusiera algún gravamen al donatario, tributarán por el mismo
concepto solamente por la diferencia». -/
def baseDeLaDonacionOnerosa (importeTotal prestacionesReciprocasOGravamen : Centimos) : Centimos :=
  restarTruncado importeTotal prestacionesReciprocasOGravamen

example : baseDeLaDonacionOnerosa (euros 50000) 0 = euros 50000 := by decide
example : baseDeLaDonacionOnerosa (euros 50000) (euros 20000) = euros 30000 := by decide
/-- [LISD 29] Si las prestaciones superan el importe, la base se queda en cero y no en negativo. -/
example : baseDeLaDonacionOnerosa (euros 20000) (euros 50000) = 0 := by decide

/-- [LISD 29] La donación con causa onerosa tributa por su total importe: la base nunca supera ese importe. -/
theorem la_donacion_onerosa_no_supera_su_importe (importe prestaciones : Centimos) :
    baseDeLaDonacionOnerosa importe prestaciones ≤ importe := by
  unfold baseDeLaDonacionOnerosa restarTruncado
  exact Nat.sub_le _ _

/-! ## Acumulación de donaciones (art. 30) -/

/-- La suma de una lista vacía de importes es cero. -/
theorem sumaCentimos_nil : sumaCentimos [] = 0 := rfl

/-- [LISD 30.3] «Se entenderá por base liquidable teórica del total de las adquisiciones acumuladas la suma de las
bases liquidables de las donaciones y demás transmisiones inter vivos equiparables anteriores, de las herencias,
legados o cualesquier otros títulos sucesorios y la de la adquisición actual». -/
def baseLiquidableTeorica (adquisicionesAnteriores : List Centimos)
    (adquisicionActual : Centimos) : Centimos :=
  sumaCentimos adquisicionesAnteriores + adquisicionActual

/-- [LISD 30.1] «Para determinar la cuota tributaria se aplicará, a la base liquidable de la actual adquisición,
el tipo medio correspondiente a la base liquidable teórica del total de las adquisiciones acumuladas». -/
def cuotaPorAcumulacion (tarifa : List Tramo) (adquisicionesAnteriores : List Centimos)
    (adquisicionActual : Centimos) : Centimos :=
  cuotaAlTipoMedioEfectivo (baseLiquidableTeorica adquisicionesAnteriores adquisicionActual)
    (aplicarTarifa tarifa (baseLiquidableTeorica adquisicionesAnteriores adquisicionActual))
    adquisicionActual

/-- [LISD 30.1] Sin adquisiciones anteriores no hay acumulación que aplicar: la cuota es la de la tarifa sobre la
base actual. -/
theorem sin_adquisiciones_anteriores_no_hay_acumulacion (tarifa : List Tramo) (actual : Centimos)
    (h : 0 < actual) :
    cuotaPorAcumulacion tarifa [] actual = aplicarTarifa tarifa actual := by
  unfold cuotaPorAcumulacion baseLiquidableTeorica
  rw [sumaCentimos_nil, Nat.zero_add]
  exact el_tipo_medio_aplicado_a_su_base actual (aplicarTarifa tarifa actual) h

/-- [LISD 30] Fecha de calendario (año, mes 1..12, día 1..31) para computar los plazos del art. 30, que corren
«de fecha a fecha» y no por años enteros. -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving DecidableEq, Repr

/-- [LISD 30] Clave de orden cronológico de una fecha: para fechas de calendario válidas, comparar claves es
comparar fechas, año por año, mes por mes y día por día. -/
def Fecha.Clave (f : Fecha) : Nat := f.anio * 10000 + f.mes * 100 + f.dia

/-- [LISD 30] Una fecha es anterior o igual a otra cuando lo es su clave de orden. -/
def Fecha.AnteriorOIgual (a b : Fecha) : Prop := a.Clave ≤ b.Clave

instance (a b : Fecha) : Decidable (Fecha.AnteriorOIgual a b) := by
  unfold Fecha.AnteriorOIgual; infer_instance

/-- [LISD 30] Fecha que cierra el plazo de `n` años contados «de fecha a fecha» desde `f`: el mismo día y mes,
`n` años después. -/
def Fecha.dentroDeAnios (f : Fecha) (n : Nat) : Fecha := ⟨f.anio + n, f.mes, f.dia⟩

/-- [LISD 30.1] Donaciones acumulables entre sí: las otorgadas «por un mismo donante a un mismo donatario, así
como las adquisiciones producidas en vida del causante como consecuencia de contratos y pactos sucesorios
formalizados entre las mismas personas, todas ellas dentro del plazo de tres años, a contar desde la fecha de cada
una». El plazo es de fecha a fecha: la donación posterior tiene que caer dentro de los tres años siguientes a la
anterior. -/
def esAcumulableEntreDonaciones (anterior actual : Fecha) : Prop :=
  Fecha.AnteriorOIgual actual (Fecha.dentroDeAnios anterior 3)

/-- [LISD 30.2] Donaciones acumulables a la sucesión: «siempre que el plazo que medie entre ésta y aquéllas no
exceda de cuatro años», contados también de fecha a fecha desde la donación. -/
def esAcumulableALaSucesion (donacion sucesion : Fecha) : Prop :=
  Fecha.AnteriorOIgual sucesion (Fecha.dentroDeAnios donacion 4)

instance (anterior actual : Fecha) : Decidable (esAcumulableEntreDonaciones anterior actual) := by
  unfold esAcumulableEntreDonaciones; infer_instance

instance (donacion sucesion : Fecha) : Decidable (esAcumulableALaSucesion donacion sucesion) := by
  unfold esAcumulableALaSucesion; infer_instance

/-- [LISD 30.1] Una donación de 01/03/2023 y otra de 01/03/2026 están a tres años justos: se acumulan. -/
example : esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ := by decide
/-- [LISD 30.1] De 01/03/2023 a 01/05/2026 hay tres años y dos meses: fuera del plazo de tres años, no se
acumulan entre sí aunque solo disten tres años de calendario. -/
example : ¬ esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 5, 1⟩ := by decide
/-- [LISD 30.1] A 02/03/2026, un día después del tercer aniversario, la donación anterior ya no se acumula. -/
example : ¬ esAcumulableEntreDonaciones ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ := by decide
/-- [LISD 30.2] De 01/03/2023 a 01/06/2026 hay tres años y tres meses: no se acumulan entre donaciones, pero sí
a la sucesión, porque el plazo de cuatro años es más ancho. -/
example : esAcumulableALaSucesion ⟨2023, 3, 1⟩ ⟨2026, 6, 1⟩ := by decide
/-- [LISD 30.2] A 02/03/2027, un día después del cuarto aniversario, la donación ya no se acumula a la
sucesión. -/
example : ¬ esAcumulableALaSucesion ⟨2023, 3, 1⟩ ⟨2027, 3, 2⟩ := by decide

/-- [LISD 30] El plazo de `n` años corre de fecha a fecha: cuanto más ancho es el plazo, más tarde cierra, con
independencia de cuál sea el día de partida. -/
theorem el_plazo_corre_de_fecha_a_fecha (f : Fecha) (n m : Nat) (h : n ≤ m) :
    Fecha.AnteriorOIgual (Fecha.dentroDeAnios f n) (Fecha.dentroDeAnios f m) :=
  Nat.add_le_add_right
    (Nat.add_le_add_right (Nat.mul_le_mul_right 10000 (Nat.add_le_add_left h f.anio)) (f.mes * 100))
    f.dia

/-- [LISD 30.1] [LISD 30.2] Los dos plazos no son iguales: lo que se acumula entre donaciones por el plazo de tres
años se acumula también a la sucesión, porque el de cuatro años es más ancho; y hay donaciones a tres años y tres
meses de la sucesión que ya no se acumulan entre sí. -/
theorem lo_acumulable_entre_donaciones_lo_es_a_la_sucesion (anterior actual : Fecha)
    (h : esAcumulableEntreDonaciones anterior actual) : esAcumulableALaSucesion anterior actual :=
  Nat.le_trans h (el_plazo_corre_de_fecha_a_fecha anterior 3 4 (by decide))

/-! ## Declaración y plazos (arts. 31 a 33) -/

/-- [LISD 31.1] Forma de cumplir la obligación tributaria. -/
inductive FormaDeCumplir where
  /-- [LISD 31.1] Presentar una declaración tributaria «en los plazos y en la forma que reglamentariamente se
  fijen». -/
  | declaracion
  /-- [LISD 31.1] «Podrán optar por presentar una autoliquidación». -/
  | autoliquidacion
  deriving DecidableEq, Repr

/-- [LISD 31.1] [LISD 31.2] Forma de cumplir: la autoliquidación si el régimen es obligatorio en la Comunidad
([LISD 34.4]) o si el sujeto pasivo opta por ella; en otro caso, declaración. -/
def formaDeCumplir (autoliquidacionObligatoriaPorLaComunidad opcionPorAutoliquidar : Bool) :
    FormaDeCumplir :=
  if autoliquidacionObligatoriaPorLaComunidad || opcionPorAutoliquidar then .autoliquidacion else .declaracion

example : formaDeCumplir false false = .declaracion := by decide
example : formaDeCumplir false true = .autoliquidacion := by decide
/-- [LISD 31.2] Donde el régimen es obligatorio no hay opción de declarar: la autoliquidación se impone. -/
example : formaDeCumplir true false = .autoliquidacion := by decide

/-- Plazos de presentación que fija el reglamento y no la ley: el art. 31.1 los remite a «los plazos y a la forma
que reglamentariamente se fijen», de modo que aquí son un parámetro y no una cifra legal. -/
structure PlazoPresentacion where
  /-- Meses desde el devengo en las adquisiciones «mortis causa», según el reglamento. -/
  mesesMortisCausa : Nat
  /-- Meses de prórroga que el reglamento permite solicitar. -/
  mesesDeProrroga : Nat
  /-- Días hábiles desde el devengo en las transmisiones «inter vivos», según el reglamento. -/
  diasHabilesInterVivos : Nat
  deriving DecidableEq, Repr

/-- [LISD 31.1] Está en plazo la presentación «mortis causa» si no han transcurrido más meses que los que fija el
reglamento, con la prórroga si se solicitó. -/
def PlazoPresentacion.EnPlazoMortisCausa (p : PlazoPresentacion) (mesesTranscurridos : Nat)
    (prorrogaSolicitada : Bool) : Prop :=
  mesesTranscurridos ≤ p.mesesMortisCausa ∨
    (prorrogaSolicitada = true ∧ mesesTranscurridos ≤ p.mesesMortisCausa + p.mesesDeProrroga)

/-- [LISD 31.1] Está en plazo la presentación «inter vivos» si no han transcurrido más días hábiles que los que fija
el reglamento. -/
def PlazoPresentacion.EnPlazoInterVivos (p : PlazoPresentacion) (diasHabilesTranscurridos : Nat) : Prop :=
  diasHabilesTranscurridos ≤ p.diasHabilesInterVivos

instance (p : PlazoPresentacion) (n : Nat) (b : Bool) : Decidable (p.EnPlazoMortisCausa n b) := by
  unfold PlazoPresentacion.EnPlazoMortisCausa; infer_instance

instance (p : PlazoPresentacion) (n : Nat) : Decidable (p.EnPlazoInterVivos n) := by
  unfold PlazoPresentacion.EnPlazoInterVivos; infer_instance

/-- Reglamento de ejemplo: seis meses prorrogables por otros seis y treinta días hábiles. No es una cifra de la ley
—que no las fija—, sino una instancia del parámetro para comprobar el modelo. -/
def reglamentoDeEjemplo : PlazoPresentacion :=
  { mesesMortisCausa := 6, mesesDeProrroga := 6, diasHabilesInterVivos := 30 }

example : reglamentoDeEjemplo.EnPlazoMortisCausa 6 false := by decide
/-- Sin prórroga, la presentación al séptimo mes está fuera de plazo. -/
example : ¬ reglamentoDeEjemplo.EnPlazoMortisCausa 7 false := by decide
/-- Con prórroga solicitada, el mismo reglamento admite doce meses. -/
example : reglamentoDeEjemplo.EnPlazoMortisCausa 12 true := by decide
example : ¬ reglamentoDeEjemplo.EnPlazoMortisCausa 13 true := by decide
example : reglamentoDeEjemplo.EnPlazoInterVivos 30 := by decide
/-- Con treinta días hábiles reglamentarios, el día treinta y uno está fuera de plazo. -/
example : ¬ reglamentoDeEjemplo.EnPlazoInterVivos 31 := by decide

/-- [LISD 31.1] La prórroga solo se aprovecha si se solicita: con los mismos meses transcurridos, la presentación
está en plazo con prórroga y fuera de plazo sin ella. -/
theorem la_prorroga_hay_que_solicitarla (p : PlazoPresentacion) (meses : Nat)
    (hPlazo : p.mesesMortisCausa < meses) (hProrroga : meses ≤ p.mesesMortisCausa + p.mesesDeProrroga) :
    p.EnPlazoMortisCausa meses true ∧ ¬ p.EnPlazoMortisCausa meses false := by
  constructor
  · exact Or.inr ⟨rfl, hProrroga⟩
  · intro h
    rcases h with h | ⟨hno, _⟩
    · exact absurd hPlazo (Nat.not_lt.mpr h)
    · exact absurd hno (by decide)

/-- [LISD 32] Deberes de información de las autoridades, funcionarios y particulares. -/
inductive DeberDeInformacion where
  /-- [LISD 32.1] Los órganos judiciales remiten relación mensual de los fallos ejecutoriados o firmes. -/
  | organosJudiciales
  /-- [LISD 32.2] Los encargados del Registro Civil remiten, en la primera quincena de cada mes, relación nominal de
  los fallecidos en el mes anterior y su domicilio. -/
  | encargadosDelRegistroCivil
  /-- [LISD 32.3] Los notarios facilitan los datos que se les reclamen y expiden gratuitamente las copias en el plazo
  de quince días. -/
  | notariosDatosYCopias
  /-- [LISD 32.3] Los notarios remiten, en la primera quincena de cada trimestre, relación de los documentos
  autorizados en el trimestre anterior. -/
  | notariosRelacionTrimestral
  /-- [LISD 32.4] Nadie entrega bienes a persona distinta de su titular sin que se acredite el pago del impuesto o
  su exención. -/
  | entregaDeBienes
  /-- [LISD 32.5] Las entidades de seguros no liquidan ni pagan los seguros sobre la vida sin justificar la
  presentación a liquidación o el ingreso de la autoliquidación. -/
  | entidadesDeSeguros
  deriving DecidableEq, Repr

/-- [LISD 32] Periodicidad que la ley impone a cada deber de información. -/
inductive Periodicidad where
  /-- [LISD 32.1] Relación mensual. -/
  | mensual
  /-- [LISD 32.2] Dentro de la primera quincena de cada mes. -/
  | primeraQuincenaDeCadaMes
  /-- [LISD 32.3] Dentro de la primera quincena de cada trimestre. -/
  | primeraQuincenaDeCadaTrimestre
  /-- [LISD 32.3] Quince días para expedir las copias. -/
  | quinceDias
  /-- [LISD 32.4] [LISD 32.5] El deber se cumple acto por acto, antes de la entrega. -/
  | porActo
  deriving DecidableEq, Repr

/-- [LISD 32.1] [LISD 32.2] [LISD 32.3] [LISD 32.4] [LISD 32.5] Periodicidad de cada deber de información. -/
def periodicidadDelDeber : DeberDeInformacion → Periodicidad
  | .organosJudiciales => .mensual
  | .encargadosDelRegistroCivil => .primeraQuincenaDeCadaMes
  | .notariosDatosYCopias => .quinceDias
  | .notariosRelacionTrimestral => .primeraQuincenaDeCadaTrimestre
  | .entregaDeBienes => .porActo
  | .entidadesDeSeguros => .porActo

/-- [LISD 32.6] «Se exceptúan de lo dispuesto en los dos números anteriores los supuestos a los que se refiere el
número 1 del artículo 8 de esta Ley»: el libramiento de cheque para pagar el propio impuesto no incumple los deberes
de entrega ni el de las aseguradoras. -/
def DeberDeInformacion.Exceptuado (d : DeberDeInformacion) (supuestoDelArt8_1 : Bool) : Prop :=
  supuestoDelArt8_1 = true ∧ (d = .entregaDeBienes ∨ d = .entidadesDeSeguros)

instance (d : DeberDeInformacion) (b : Bool) : Decidable (d.Exceptuado b) := by
  unfold DeberDeInformacion.Exceptuado; infer_instance

example : DeberDeInformacion.Exceptuado .entregaDeBienes true := by decide
/-- [LISD 32.6] La excepción solo alcanza a los dos deberes que enumera. -/
example : ¬ DeberDeInformacion.Exceptuado .organosJudiciales true := by decide
example : ¬ DeberDeInformacion.Exceptuado .entregaDeBienes false := by decide

/-- [LISD 32.7] «El incumplimiento de las obligaciones establecidas en los números 1 al 5 anteriores se sancionará
de acuerdo con lo dispuesto en el artículo 40 de esta Ley»: todos los deberes de información del art. 32 quedan
sujetos al régimen sancionador del art. 40. -/
def incumplimientoDelDeberSancionable (_d : DeberDeInformacion) (incumplido : Bool) : Prop :=
  incumplido = true

instance (d : DeberDeInformacion) (b : Bool) : Decidable (incumplimientoDelDeberSancionable d b) := by
  unfold incumplimientoDelDeberSancionable; infer_instance

example : incumplimientoDelDeberSancionable .organosJudiciales true := by decide
/-- [LISD 32.7] Si el deber se cumplió no hay incumplimiento sancionable. -/
example : ¬ incumplimientoDelDeberSancionable .entidadesDeSeguros false := by decide

/-- [LISD 33] Los documentos que contengan actos o contratos sujetos «no se admitirán ni surtirán efecto en oficinas
o registros públicos sin que conste la presentación del documento ante los órganos competentes para su liquidación,
salvo lo previsto en la legislación hipotecaria o autorización expresa de la Administración». -/
def admisibleEnRegistroPublico (presentado autorizacionExpresa legislacionHipotecaria : Bool) : Prop :=
  presentado = true ∨ autorizacionExpresa = true ∨ legislacionHipotecaria = true

instance (a b c : Bool) : Decidable (admisibleEnRegistroPublico a b c) := by
  unfold admisibleEnRegistroPublico; infer_instance

example : admisibleEnRegistroPublico true false false := by decide
example : admisibleEnRegistroPublico false true false := by decide
/-- [LISD 33] Sin presentación, ni autorización expresa ni excepción hipotecaria, el documento no surte efecto en
registro público. -/
example : ¬ admisibleEnRegistroPublico false false false := by decide

/-- [LISD 33] La falta de presentación impide el efecto en oficinas y registros públicos, pero no cuando concurre
alguno de los dos supuestos que la ley exceptúa. -/
theorem sin_presentacion_hace_falta_la_excepcion (autorizacionExpresa legislacionHipotecaria : Bool)
    (h : ¬ admisibleEnRegistroPublico false autorizacionExpresa legislacionHipotecaria) :
    autorizacionExpresa = false ∧ legislacionHipotecaria = false := by
  unfold admisibleEnRegistroPublico at h
  constructor
  · by_cases ha : autorizacionExpresa = true
    · exact absurd (Or.inr (Or.inl ha)) h
    · simpa using ha
  · by_cases hl : legislacionHipotecaria = true
    · exact absurd (Or.inr (Or.inr hl)) h
    · simpa using hl

/-! ## Gestión y liquidación (arts. 34 a 37) -/

/-- [LISD 34.1] [LISD 34.2] [LISD 34.3] [LISD 34.4] Comunidades Autónomas. Las de régimen foral se enumeran para
poder distinguirlas de las que tienen cedida la gestión del tributo. -/
inductive ComunidadAutonoma where
  | andalucia
  | aragon
  | asturias
  | illesBalears
  | canarias
  | cantabria
  | castillaLaMancha
  | castillaYLeon
  | cataluna
  | galicia
  | murcia
  | laRioja
  | madrid
  | valenciana
  | extremadura
  | paisVasco
  | navarra
  deriving DecidableEq, Repr

/-- [LISD 34.4] Comunidades en las que «se establece el régimen de autoliquidación del impuesto con carácter
obligatorio», en la redacción de la disposición final 2 de la Ley 38/2022. -/
def comunidadesConAutoliquidacionObligatoria : List ComunidadAutonoma :=
  [ .andalucia, .aragon, .asturias, .illesBalears, .canarias, .cantabria, .castillaLaMancha,
    .castillaYLeon, .cataluna, .galicia, .murcia, .laRioja, .madrid, .valenciana ]

/-- [LISD 34.4] El régimen de autoliquidación obligatorio alcanza a las catorce Comunidades que enumera el
apartado 4, reformado por la Ley 38/2022. -/
theorem la_autoliquidacion_obligatoria_alcanza_a_catorce_comunidades :
    comunidadesConAutoliquidacionObligatoria.length = 14 := by decide

/-- [LISD 31.2] [LISD 34.4] En esas Comunidades el sujeto pasivo ha de autoliquidar. -/
def autoliquidacionObligatoriaEn (c : ComunidadAutonoma) : Prop :=
  comunidadesConAutoliquidacionObligatoria.elem c = true

instance (c : ComunidadAutonoma) : Decidable (autoliquidacionObligatoriaEn c) :=
  inferInstanceAs (Decidable (_ = true))

example : autoliquidacionObligatoriaEn .madrid := by decide
example : autoliquidacionObligatoriaEn .cataluna := by decide
/-- [LISD 34.4] Extremadura no figura en la lista del apartado 4. -/
example : ¬ autoliquidacionObligatoriaEn .extremadura := by decide
example : ¬ autoliquidacionObligatoriaEn .navarra := by decide

/-- [LISD 34.1] [LISD 34.2] Datos de la competencia para la gestión y liquidación. -/
structure Competencia where
  /-- [LISD 34.1] La Comunidad tiene cedida la gestión del tributo. -/
  gestionCedidaALaComunidad : Bool := false
  /-- [LISD 34.2] La Comunidad ha regulado los aspectos de gestión y liquidación. -/
  laComunidadHaReguladoLaGestion : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 34.1] [LISD 34.2] La Comunidad ejerce la competencia de gestión y liquidación si tiene cedida la gestión y
ha regulado esos aspectos; «cuando la Comunidad Autónoma no hubiese regulado dichos aspectos, se aplicarán las
normas establecidas en esta Ley». -/
def Competencia.EjerceLaComunidad (c : Competencia) : Prop :=
  c.gestionCedidaALaComunidad = true ∧ c.laComunidadHaReguladoLaGestion = true

instance (c : Competencia) : Decidable c.EjerceLaComunidad := by
  unfold Competencia.EjerceLaComunidad; infer_instance

example : Competencia.EjerceLaComunidad ⟨true, true⟩ := by decide
example : ¬ Competencia.EjerceLaComunidad ⟨true, false⟩ := by decide
example : ¬ Competencia.EjerceLaComunidad ⟨false, true⟩ := by decide

/-- [LISD 34.3] «La competencia para establecer como obligatorio el régimen de autoliquidación del Impuesto
corresponde al Estado», que es quien introduce en la ley las Comunidades en que se establece. -/
def elEstadoFijaLaAutoliquidacionObligatoria : Bool := true

/-- [LISD 34.3] La Comunidad no puede imponer por sí misma el régimen de autoliquidación obligatorio: lo fija el
Estado en la ley. -/
theorem la_comunidad_no_fija_la_autoliquidacion (c : Competencia) :
    elEstadoFijaLaAutoliquidacionObligatoria = true ∧
      ¬ (c.EjerceLaComunidad ∧ comunidadesConAutoliquidacionObligatoria.length = 0) := by
  constructor
  · rfl
  · intro h
    rw [la_autoliquidacion_obligatoria_alcanza_a_catorce_comunidades] at h
    exact absurd h.2 (by decide)

/-- [LISD 35.1] Supuestos en que los interesados pueden pedir una liquidación parcial a cuenta. -/
inductive SupuestoDeLiquidacionParcial where
  | cobroDeSegurosSobreLaVida
  | cobroDeCreditosDelCausante
  | haberesDevengadosYNoPercibidos
  | retiradaDeBienesValoresEfectosODineroEnDeposito
  | supuestoAnalogo
  deriving DecidableEq, Repr

/-- [LISD 35.1] La liquidación parcial se practica «a los solos efectos» del supuesto que la motiva. -/
def procedeLaLiquidacionParcial (_s : SupuestoDeLiquidacionParcial) (solicitada : Bool) : Prop :=
  solicitada = true

instance (s : SupuestoDeLiquidacionParcial) (b : Bool) : Decidable (procedeLaLiquidacionParcial s b) := by
  unfold procedeLaLiquidacionParcial; infer_instance

example : procedeLaLiquidacionParcial .cobroDeSegurosSobreLaVida true := by decide
/-- [LISD 35.1] Sin solicitud de los interesados no hay liquidación parcial. -/
example : ¬ procedeLaLiquidacionParcial .cobroDeCreditosDelCausante false := by decide

/-- [LISD 35.2] En las liquidaciones parciales para el cobro de seguros sobre la vida «se tendrán en cuenta las
reducciones previstas en el artículo 20». -/
def baseDeLaLiquidacionParcialPorSeguro (cantidad reduccion : Centimos) : Centimos :=
  restarTruncado cantidad reduccion

/-- [LISD 35.3] «Las liquidaciones parciales tendrán el carácter de ingresos a cuenta de la liquidación definitiva»:
lo ingresado se descuenta de la cuota definitiva. -/
def cuotaPendienteTrasLaLiquidacionParcial (cuotaDefinitiva ingresadoAPluzCuenta : Centimos) : Centimos :=
  restarTruncado cuotaDefinitiva ingresadoAPluzCuenta

example : cuotaPendienteTrasLaLiquidacionParcial (euros 10000) (euros 4000) = euros 6000 := by decide
/-- [LISD 35.3] Si lo ingresado a cuenta supera la cuota, nada queda por ingresar. -/
example : cuotaPendienteTrasLaLiquidacionParcial (euros 4000) (euros 10000) = 0 := by decide

/-- [LISD 35.3] Lo que queda por pagar tras la liquidación parcial nunca supera la cuota definitiva. -/
theorem la_liquidacion_parcial_no_aumenta_lo_pendiente (cuota ingresado : Centimos) :
    cuotaPendienteTrasLaLiquidacionParcial cuota ingresado ≤ cuota := by
  unfold cuotaPendienteTrasLaLiquidacionParcial restarTruncado
  exact Nat.sub_le _ _

/-- [LISD 36.1] Plazos de pago: «excepción hecha de los supuestos de autoliquidación, que se regirán por sus
normas específicas, el pago de las liquidaciones practicadas por la Administración [...] deberá realizarse en los
plazos señalados en el Reglamento General de Recaudación», que el módulo recibe como parámetro y no como cifra
legal. -/
structure PlazoDePago where
  /-- Días que fija el Reglamento General de Recaudación. -/
  diasDelReglamentoGeneralDeRecaudacion : Nat
  deriving DecidableEq, Repr

/-- [LISD 36.1] El pago está en plazo si no han transcurrido más días que los que fija el Reglamento General de
Recaudación. -/
def PlazoDePago.EnPlazo (p : PlazoDePago) (diasTranscurridos : Nat) : Prop :=
  diasTranscurridos ≤ p.diasDelReglamentoGeneralDeRecaudacion

instance (p : PlazoDePago) (n : Nat) : Decidable (p.EnPlazo n) := by
  unfold PlazoDePago.EnPlazo; infer_instance

example : PlazoDePago.EnPlazo ⟨30⟩ 30 := by decide
/-- [LISD 36.1] Con un plazo reglamentario de treinta días, el día treinta y uno es extemporáneo. -/
example : ¬ PlazoDePago.EnPlazo ⟨30⟩ 31 := by decide

/-- [LISD 36.3] Medios de pago de la deuda tributaria. -/
inductive MedioDePago where
  | efectivo
  /-- [LISD 36.3] Entrega de bienes integrantes del Patrimonio Histórico Español inscritos en el Inventario General
  de Bienes Muebles o en el Registro General de Bienes de Interés Cultural, conforme al art. 69.2 de la Ley 16/1985. -/
  | bienesDelPatrimonioHistorico
  deriving DecidableEq, Repr

/-- [LISD 36.3] Entrega de bienes en pago de la deuda. -/
structure EntregaEnPago where
  medio : MedioDePago
  /-- [LISD 36.3] Los bienes están inscritos en el Inventario General de Bienes Muebles o en el Registro General de
  Bienes de Interés Cultural. -/
  inscritoEnElInventarioOLosRegistros : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 36.3] El pago en bienes exige que estén inscritos en el Inventario General de Bienes Muebles o en el
Registro General de Bienes de Interés Cultural. -/
def EntregaEnPago.Admisible (e : EntregaEnPago) : Prop :=
  e.medio = .efectivo ∨ e.inscritoEnElInventarioOLosRegistros = true

instance (e : EntregaEnPago) : Decidable e.Admisible := by
  unfold EntregaEnPago.Admisible; infer_instance

example : EntregaEnPago.Admisible ⟨.efectivo, false⟩ := by decide
example : EntregaEnPago.Admisible ⟨.bienesDelPatrimonioHistorico, true⟩ := by decide
/-- [LISD 36.3] Un bien del Patrimonio Histórico no inscrito en el Inventario o en el Registro no sirve para pagar. -/
example : ¬ EntregaEnPago.Admisible ⟨.bienesDelPatrimonioHistorico, false⟩ := by decide

/-- [LISD 38.1] Aplazamiento acordado por los órganos de gestión: «por término de hasta un año, del pago de las
liquidaciones practicadas por causa de muerte, siempre que no exista inventariado efectivo o bienes de fácil
realización suficientes para el abono de las cuotas liquidadas y se solicite antes de expirar el plazo reglamentario
de pago». -/
structure Aplazamiento where
  aniosSolicitados : Nat := 0
  /-- [LISD 38.1] Las liquidaciones se practicaron por causa de muerte. -/
  porCausaDeMuerte : Bool := false
  /-- [LISD 38.1] No existe inventariado efectivo ni bienes de fácil realización suficientes. -/
  sinInventariadoNiBienesDeFacilRealizacionSuficientes : Bool := false
  /-- [LISD 38.1] Se solicita antes de expirar el plazo reglamentario de pago. -/
  solicitadoAntesDeExpirarElPlazoReglamentario : Bool := false
  /-- [LISD 38.3] Los causahabientes son conocidos. -/
  causahabientesConocidos : Bool := true
  deriving DecidableEq, Repr

/-- [LISD 38.1] El aplazamiento procede por causa de muerte, sin bienes de fácil realización, solicitado en plazo y
por no más de un año. -/
def Aplazamiento.Procede (a : Aplazamiento) : Prop :=
  a.porCausaDeMuerte = true ∧ a.sinInventariadoNiBienesDeFacilRealizacionSuficientes = true ∧
    a.solicitadoAntesDeExpirarElPlazoReglamentario = true ∧ a.aniosSolicitados ≤ 1

instance (a : Aplazamiento) : Decidable a.Procede := by
  unfold Aplazamiento.Procede; infer_instance

example : Aplazamiento.Procede ⟨1, true, true, true, true⟩ := by decide
/-- [LISD 38.1] El aplazamiento del órgano de gestión es de hasta un año: dos años no proceden. -/
example : ¬ Aplazamiento.Procede ⟨2, true, true, true, true⟩ := by decide
/-- [LISD 38.1] Si hay bienes de fácil realización suficientes no hay aplazamiento. -/
example : ¬ Aplazamiento.Procede ⟨1, true, false, true, true⟩ := by decide
/-- [LISD 38.1] El aplazamiento ha de pedirse antes de expirar el plazo reglamentario de pago. -/
example : ¬ Aplazamiento.Procede ⟨1, true, true, false, true⟩ := by decide

/-- [LISD 38.1] «La concesión del aplazamiento implicará la obligación de abonar el interés de demora
correspondiente». -/
def elAplazamientoDevengaInteresDeDemora : Bool := true

/-- [LISD 38.3] «Podrá acordarse el aplazamiento del pago [...] hasta que fuesen conocidos los causahabientes en una
sucesión», sin el límite de un año y con las mismas condiciones. -/
def Aplazamiento.ProcedeHastaConocerLosCausahabientes (a : Aplazamiento) : Prop :=
  a.causahabientesConocidos = false ∧
    a.sinInventariadoNiBienesDeFacilRealizacionSuficientes = true ∧
      a.solicitadoAntesDeExpirarElPlazoReglamentario = true

instance (a : Aplazamiento) : Decidable a.ProcedeHastaConocerLosCausahabientes := by
  unfold Aplazamiento.ProcedeHastaConocerLosCausahabientes; infer_instance

/-- [LISD 38.3] Con los causahabientes desconocidos el aplazamiento no tiene el tope de un año: procede aunque se
pidan seis. -/
example : Aplazamiento.ProcedeHastaConocerLosCausahabientes ⟨6, false, true, true, false⟩ := by decide
example : ¬ Aplazamiento.ProcedeHastaConocerLosCausahabientes ⟨1, false, true, true, true⟩ := by decide

/-- [LISD 38.2] Fraccionamiento acordado por los órganos de gestión: «en cinco anualidades como máximo, siempre que
se garantice el pago en la forma que reglamentariamente se determine». -/
structure Fraccionamiento where
  numeroDeAnualidades : Nat := 0
  garantiaConstituida : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 38.2] El fraccionamiento del órgano de gestión llega como máximo a cinco anualidades y exige garantía. -/
def Fraccionamiento.Procede (f : Fraccionamiento) : Prop :=
  f.numeroDeAnualidades ≤ 5 ∧ f.garantiaConstituida = true

instance (f : Fraccionamiento) : Decidable f.Procede := by
  unfold Fraccionamiento.Procede; infer_instance

example : Fraccionamiento.Procede ⟨5, true⟩ := by decide
/-- [LISD 38.2] Seis anualidades superan el máximo del fraccionamiento. -/
example : ¬ Fraccionamiento.Procede ⟨6, true⟩ := by decide
/-- [LISD 38.2] Sin garantía no hay fraccionamiento. -/
example : ¬ Fraccionamiento.Procede ⟨5, false⟩ := by decide

/-! ## Aplazamiento y fraccionamiento especiales (art. 39) -/

/-- [LISD 39.1] [LISD 39.3] Aplazamiento de cinco años para la transmisión por herencia, legado o donación de una
empresa individual o de participaciones exentas, y para la transmisión hereditaria de la vivienda habitual. -/
structure AplazamientoDeEmpresaOVivienda where
  aniosSolicitados : Nat := 0
  /-- [LISD 39.1] Caución suficiente constituida. -/
  caucionSuficienteConstituida : Bool := false
  /-- [LISD 39.1] «A petición del sujeto pasivo deducida antes de expirar el plazo reglamentario de pago o, en su
  caso, el de presentación de la autoliquidación». -/
  solicitadoEnPlazo : Bool := false
  /-- [LISD 39.1] [LISD 39.3] La transmisión es de una empresa individual, de un negocio profesional, de
  participaciones exentas o de la vivienda habitual con causahabiente cónyuge, ascendiente, descendiente o pariente
  colateral mayor de sesenta y cinco años que hubiese convivido con el causante los dos años anteriores. -/
  transmisionCualificada : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 39.1] [LISD 39.3] El aplazamiento especial procede si la transmisión es de las cualificadas, por no más de
cinco años, con caución suficiente y solicitado en plazo. -/
def AplazamientoDeEmpresaOVivienda.Procede (a : AplazamientoDeEmpresaOVivienda) : Prop :=
  a.transmisionCualificada = true ∧ a.aniosSolicitados ≤ 5 ∧
    a.caucionSuficienteConstituida = true ∧ a.solicitadoEnPlazo = true

instance (a : AplazamientoDeEmpresaOVivienda) : Decidable a.Procede := by
  unfold AplazamientoDeEmpresaOVivienda.Procede; infer_instance

example : AplazamientoDeEmpresaOVivienda.Procede ⟨5, true, true, true⟩ := by decide
/-- [LISD 39.1] El aplazamiento de la empresa familiar llega a cinco años, no a seis. -/
example : ¬ AplazamientoDeEmpresaOVivienda.Procede ⟨6, true, true, true⟩ := by decide
/-- [LISD 39.1] Sin caución suficiente no hay aplazamiento de los cinco años. -/
example : ¬ AplazamientoDeEmpresaOVivienda.Procede ⟨5, false, true, true⟩ := by decide
/-- [LISD 39.3] Una transmisión que no es de empresa ni de vivienda habitual con causahabiente cualificado no entra
en el art. 39. -/
example : ¬ AplazamientoDeEmpresaOVivienda.Procede ⟨5, true, true, false⟩ := by decide

/-- [LISD 39.1] Durante el aplazamiento «no procede el abono de intereses». -/
def elAplazamientoEspecialNoDevengaIntereses : Bool := false

/-- [LISD 39.2] «Terminado el plazo de cinco años podrá, con las mismas condiciones y requisitos, fraccionarse el pago
en diez plazos semestrales, con el correspondiente abono del interés legal del dinero durante el tiempo de
fraccionamiento». -/
structure FraccionamientoSemestral where
  numeroDePlazos : Nat := 0
  interesLegalDelDineroSatisfecho : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 39.2] El fraccionamiento posterior llega a diez plazos semestrales y exige el interés legal del dinero. -/
def FraccionamientoSemestral.Procede (f : FraccionamientoSemestral) : Prop :=
  f.numeroDePlazos ≤ 10 ∧ f.interesLegalDelDineroSatisfecho = true

instance (f : FraccionamientoSemestral) : Decidable f.Procede := by
  unfold FraccionamientoSemestral.Procede; infer_instance

example : FraccionamientoSemestral.Procede ⟨10, true⟩ := by decide
/-- [LISD 39.2] Once plazos semestrales superan los diez de la ley. -/
example : ¬ FraccionamientoSemestral.Procede ⟨11, true⟩ := by decide
/-- [LISD 39.2] A diferencia del aplazamiento del art. 39.1, el fraccionamiento devenga el interés legal. -/
example : ¬ FraccionamientoSemestral.Procede ⟨10, false⟩ := by decide

/-- [LISD 39.4] Fraccionamiento de los seguros sobre la vida percibidos en forma de renta: «en el número de años en
los que perciba la pensión, si la renta fuera temporal, o en un número máximo de quince años si fuere vitalicia,
mientras no se ejercite el derecho de rescate». -/
structure FraccionamientoPorRenta where
  esVitalicia : Bool := false
  aniosDePercepcionDeLaPension : Nat := 0
  /-- [LISD 39.4] Se ejercita el derecho de rescate. -/
  seEjercitaElDerechoDeRescate : Bool := false
  /-- [LISD 39.4] La pensión se ha extinguido. -/
  pensionExtinguida : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 39.4] Número de años en que se fracciona el pago. -/
def FraccionamientoPorRenta.numeroDeAnios (f : FraccionamientoPorRenta) : Nat :=
  if f.esVitalicia then 15 else f.aniosDePercepcionDeLaPension

/-- [LISD 39.4] La renta vitalicia se fracciona en quince años como máximo. -/
theorem la_renta_vitalicia_se_fracciona_en_quince_anios (f : FraccionamientoPorRenta)
    (h : f.esVitalicia = true) : f.numeroDeAnios = 15 := by
  unfold FraccionamientoPorRenta.numeroDeAnios
  rw [h]
  rfl

/-- [LISD 39.4] La renta temporal se fracciona en los años en que se percibe la pensión, sean los que sean. -/
theorem la_renta_temporal_se_fracciona_en_sus_anios (f : FraccionamientoPorRenta)
    (h : f.esVitalicia = false) : f.numeroDeAnios = f.aniosDePercepcionDeLaPension := by
  unfold FraccionamientoPorRenta.numeroDeAnios
  rw [h]
  rfl

/-- [LISD 39.4] «El aplazamiento no exigirá la constitución de ningún tipo de caución sin que devengue tampoco
ningún tipo de interés». -/
def elFraccionamientoPorRentaExigeCaucion : Bool := false

/-- [LISD 39.4] El fraccionamiento de la renta no devenga intereses. -/
def elFraccionamientoPorRentaDevengaIntereses : Bool := false

/-- [LISD 39.4] «Por la extinción de la pensión dejarán de ser exigibles los pagos fraccionados pendientes que, no
obstante, lo serán en caso de ejercitarse el derecho de rescate». -/
def FraccionamientoPorRenta.PagosPendientesExigibles (f : FraccionamientoPorRenta) : Prop :=
  f.pensionExtinguida = false ∨ f.seEjercitaElDerechoDeRescate = true

instance (f : FraccionamientoPorRenta) : Decidable f.PagosPendientesExigibles := by
  unfold FraccionamientoPorRenta.PagosPendientesExigibles; infer_instance

example : FraccionamientoPorRenta.PagosPendientesExigibles ⟨true, 0, false, false⟩ := by decide
example : FraccionamientoPorRenta.PagosPendientesExigibles ⟨true, 0, true, true⟩ := by decide
/-- [LISD 39.4] Extinguida la pensión sin rescate, los pagos pendientes dejan de ser exigibles. -/
example : ¬ FraccionamientoPorRenta.PagosPendientesExigibles ⟨true, 0, false, true⟩ := by decide

/-! ## Régimen sancionador (art. 40) -/

/-- [LISD 40.1] Datos del régimen sancionador: las infracciones del impuesto «serán calificadas y sancionadas
con arreglo a lo dispuesto en la Ley General Tributaria, sin perjuicio de las especialidades previstas en esta
ley». -/
structure RegimenSancionador where
  /-- La conducta es infracción conforme a la Ley General Tributaria. -/
  infraccionSegunLaLeyGeneralTributaria : Bool := false
  /-- Concurre la especialidad de esta ley: el incumplimiento del art. 18.2 ([LISD 40.2]). -/
  especialidadDelArt40_2 : Bool := false
  deriving DecidableEq, Repr

/-- [LISD 40.1] [LISD 40.2] Hay sanción si la conducta es infracción según la Ley General Tributaria o si concurre
la especialidad del art. 40.2. -/
def RegimenSancionador.Sancionable (r : RegimenSancionador) : Prop :=
  r.infraccionSegunLaLeyGeneralTributaria = true ∨ r.especialidadDelArt40_2 = true

instance (r : RegimenSancionador) : Decidable r.Sancionable := by
  unfold RegimenSancionador.Sancionable; infer_instance

example : RegimenSancionador.Sancionable ⟨true, false⟩ := by decide
example : RegimenSancionador.Sancionable ⟨false, true⟩ := by decide
/-- [LISD 40.1] Sin infracción ni especialidad no hay sanción. -/
example : ¬ RegimenSancionador.Sancionable ⟨false, false⟩ := by decide

/-- [LISD 40.1] [LISD 40.2] La especialidad del art. 40.2 sanciona por sí sola: el incumplimiento del art. 18.2 no
necesita además la calificación de la Ley General Tributaria. -/
theorem la_especialidad_sanciona_por_si_sola (r : RegimenSancionador)
    (h : r.especialidadDelArt40_2 = true) : r.Sancionable := Or.inr h

/-- [LISD 40.2] «El incumplimiento de la obligación a que se refiere el apartado 2 del artículo 18 de esta ley se
considerará infracción grave y la sanción consistirá en multa pecuniaria fija de 500 euros», graduada
«incrementando la cuantía resultante en un 100 por ciento si se produce la comisión repetida de infracciones
tributarias». -/
def multaPorNoComunicarElValor (reincidencia : Bool) : Centimos :=
  if reincidencia then euros 500 + aplicarPuntosBasicos (euros 500) 10000 else euros 500

example : multaPorNoComunicarElValor false = euros 500 := by decide
/-- [LISD 40.2] Con reincidencia, la multa se incrementa en un 100 por 100: 1.000 €. -/
example : multaPorNoComunicarElValor true = euros 1000 := by decide

/-- [LISD 40.2] La multa por no comunicar el valor nunca baja de los 500 euros fijos. -/
theorem la_multa_por_no_comunicar_el_valor_no_baja_de_quinientos (reincidencia : Bool) :
    euros 500 ≤ multaPorNoComunicarElValor reincidencia := by
  unfold multaPorNoComunicarElValor
  split
  · exact Nat.le_add_right _ _
  · exact Nat.le_refl _

/-- [LISD 40.2] Con reincidencia la multa es exactamente el doble de la ordinaria: el incremento es del 100 por
100 sobre la cuantía resultante. -/
theorem la_reincidencia_duplica_la_multa :
    multaPorNoComunicarElValor true = multaPorNoComunicarElValor false +
      multaPorNoComunicarElValor false := by
  unfold multaPorNoComunicarElValor aplicarPuntosBasicos euros
  rw [ite_eq_left rfl]
  rfl

/-! ## Cesión del rendimiento (disposición adicional primera) -/

/-- [LISD DA1] Datos de la cesión: «la cesión del rendimiento del Impuesto a las Comunidades Autónomas se regirá por
lo dispuesto en la correspondiente Ley de Cesión», la misma remisión del art. 2.2. -/
structure CesionDelRendimiento where
  /-- La Ley de Cesión está aprobada para esa Comunidad. -/
  leyDeCesionAprobada : Bool := false
  /-- La Comunidad ha asumido la gestión y la liquidación del tributo. -/
  laComunidadHaAsumidoLaGestion : Bool := false
  deriving DecidableEq, Repr

/-- [LISD DA1] Sin ley de cesión y sin asunción de la gestión, la Comunidad no puede aplicar normativa propia. -/
def CesionDelRendimiento.Habilita (c : CesionDelRendimiento) : Prop :=
  c.leyDeCesionAprobada = true ∧ c.laComunidadHaAsumidoLaGestion = true

instance (c : CesionDelRendimiento) : Decidable c.Habilita := by
  unfold CesionDelRendimiento.Habilita; infer_instance

example : CesionDelRendimiento.Habilita ⟨true, true⟩ := by decide
example : ¬ CesionDelRendimiento.Habilita ⟨true, false⟩ := by decide
example : ¬ CesionDelRendimiento.Habilita ⟨false, true⟩ := by decide

/-- [LISD DA1] Sin ley de cesión la Comunidad no queda habilitada para aplicar su normativa, por mucha que haya
regulado. -/
theorem sin_ley_de_cesion_no_hay_norma_autonomica (c : CesionDelRendimiento)
    (h : c.leyDeCesionAprobada = false) : ¬ c.Habilita := by
  intro hh
  unfold CesionDelRendimiento.Habilita at hh
  rw [h] at hh
  exact absurd hh.1 (by decide)

/-! ## Adecuación a la doctrina del Tribunal de Justicia de la Unión Europea (disposición adicional segunda) -/

/-- [LISD DA2.Uno.1] Supuestos de la disposición adicional segunda, en la redacción de la Ley 11/2021. -/
inductive SupuestoDA2 where
  /-- [LISD DA2.Uno.1.a] Herencia, legado u otro título sucesorio con causante no residente en España. -/
  | herenciaConCausanteNoResidente
  /-- [LISD DA2.Uno.1.b] Herencia, legado u otro título sucesorio con causante residente en una Comunidad y
  contribuyente no residente. -/
  | herenciaConCausanteResidenteEnUnaComunidad
  /-- [LISD DA2.Uno.1.c] Donación de bienes inmuebles situados en España a contribuyente no residente. -/
  | donacionDeInmuebleSituadoEnEspana
  /-- [LISD DA2.Uno.1.d] Donación de bienes inmuebles situados fuera de España a contribuyente residente. -/
  | donacionDeInmuebleSituadoFueraDeEspana
  /-- [LISD DA2.Uno.1.e] Donación de bienes muebles situados en España a contribuyente no residente. -/
  | donacionDeMuebleSituadoEnEspana
  deriving DecidableEq, Repr

/-- [LISD DA2.Uno.1] Punto de conexión que decide la normativa autonómica aplicable. -/
inductive PuntoDeConexion where
  /-- [LISD DA2.Uno.1.a] Comunidad donde se encuentre el mayor valor de los bienes y derechos del caudal relicto
  situados en España. -/
  | comunidadConElMayorValorDeLosBienesEnEspana
  /-- [LISD DA2.Uno.1.a] [LISD DA2.Uno.1.d] Comunidad en que reside el sujeto pasivo. -/
  | comunidadDeResidenciaDelSujetoPasivo
  /-- [LISD DA2.Uno.1.b] Comunidad en que residía el causante. -/
  | comunidadDelCausante
  /-- [LISD DA2.Uno.1.c] Comunidad donde radican los inmuebles donados. -/
  | comunidadDondeRadicanLosInmuebles
  /-- [LISD DA2.Uno.1.e] Comunidad donde estuvieron situados los bienes muebles un mayor número de días de los cinco
  años inmediatos anteriores. -/
  | comunidadDondeEstuvieronLosMueblesMasDias
  deriving DecidableEq, Repr

/-- [LISD DA2.Uno.1] Punto de conexión de cada supuesto: la ley da a los contribuyentes «derecho a la aplicación de
la normativa propia aprobada por la Comunidad Autónoma» que resulte de cada uno. La redacción vigente no distingue
entre residentes en la Unión Europea y en terceros países. -/
def puntoDeConexion : SupuestoDA2 → PuntoDeConexion
  | .herenciaConCausanteNoResidente => .comunidadConElMayorValorDeLosBienesEnEspana
  | .herenciaConCausanteResidenteEnUnaComunidad => .comunidadDelCausante
  | .donacionDeInmuebleSituadoEnEspana => .comunidadDondeRadicanLosInmuebles
  | .donacionDeInmuebleSituadoFueraDeEspana => .comunidadDeResidenciaDelSujetoPasivo
  | .donacionDeMuebleSituadoEnEspana => .comunidadDondeEstuvieronLosMueblesMasDias

/-- [LISD DA2.Uno.1.a] «Si no hubiera ningún bien o derecho situado en España, se aplicará a cada sujeto pasivo la
normativa de la Comunidad Autónoma en que resida». -/
def puntoDeConexionDelCausanteNoResidente (hayBienesEnEspana : Bool) : PuntoDeConexion :=
  if hayBienesEnEspana then .comunidadConElMayorValorDeLosBienesEnEspana
  else .comunidadDeResidenciaDelSujetoPasivo

theorem el_causante_no_residente_sin_bienes_remite_a_la_residencia :
    puntoDeConexionDelCausanteNoResidente false = .comunidadDeResidenciaDelSujetoPasivo := rfl

theorem el_causante_no_residente_con_bienes_remite_al_mayor_valor :
    puntoDeConexionDelCausanteNoResidente true = .comunidadConElMayorValorDeLosBienesEnEspana := rfl

/-- [LISD DA2.Uno.2] «Se considerará que las personas físicas residentes en territorio español lo son en el territorio
de una Comunidad Autónoma cuando permanezcan en su territorio un mayor número de días del período de los cinco años
inmediatos anteriores, contados de fecha a fecha, que finalice el día anterior al de devengo»: hace falta una
mayoría estricta de los días del período. -/
def resideEnLaComunidad (diasEnLaComunidad diasDelPeriodo : Nat) : Prop :=
  2 * diasEnLaComunidad > diasDelPeriodo

instance (a b : Nat) : Decidable (resideEnLaComunidad a b) := by
  unfold resideEnLaComunidad; infer_instance

/-- [LISD DA2.Uno.2] En un período de 1.826 días (cinco años), 914 días en la Comunidad bastan y 913 no. -/
example : resideEnLaComunidad 914 1826 := by decide
example : ¬ resideEnLaComunidad 913 1826 := by decide
/-- [LISD DA2.Uno.2] Exactamente la mitad de los días no basta: la ley exige «un mayor número de días». -/
example : ¬ resideEnLaComunidad 913 1826 := by decide

/-- [LISD DA2.Uno.3] «Cuando en un solo documento se donen por un mismo donante a favor de un mismo donatario
distintos bienes o derechos y por aplicación de las reglas expuestas [...] resulte aplicable la normativa de
distintas Comunidades Autónomas», se calcula el tipo medio de la normativa de cada una sobre el conjunto y se aplica
al valor de los bienes situados en ella. -/
def cuotaEnDonacionConVariasComunidades (valorDelConjunto cuotaSegunLaNorma valorDeLosBienesDeLaComunidad :
    Centimos) : Centimos :=
  cuotaAlTipoMedioEfectivo valorDelConjunto cuotaSegunLaNorma valorDeLosBienesDeLaComunidad

/-- [LISD DA2.Uno.3] Si todos los bienes donados están en la misma Comunidad, el tipo medio aplicado al conjunto
devuelve la cuota de esa normativa. -/
theorem una_sola_comunidad_no_necesita_prorrateo (valor cuota : Centimos) (h : 0 < valor) :
    cuotaEnDonacionConVariasComunidades valor cuota valor = cuota :=
  el_tipo_medio_aplicado_a_su_base valor cuota h

/-- [LISD DA2.Dos] Los contribuyentes que deban cumplir sus obligaciones ante la Administración Tributaria del Estado
«vendrán obligados a presentar una autoliquidación». -/
def formaDeCumplirAnteElEstado : FormaDeCumplir := .autoliquidacion

/-- [LISD DA2.Dos] Ante la Administración Tributaria del Estado no hay opción de declarar: la autoliquidación es
obligatoria. -/
theorem ante_el_estado_no_hay_opcion_de_declarar :
    formaDeCumplirAnteElEstado = .autoliquidacion := rfl

end LeyEspanola.ISD.SucesionesYDonaciones
