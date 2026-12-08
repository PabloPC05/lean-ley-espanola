import LeyEspanola.IRPF.Tipos

/-!
# Pagos a cuenta: retenciones, ingresos a cuenta y pagos fraccionados (arts. 99 a 101 LIRPF)

Formaliza el capítulo II del título XI de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la
Renta de las Personas Físicas, sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md`
(líneas 3688-3916, artículos 99 a 101) y, donde la Ley remite al reglamento, sobre el Real Decreto
439/2007, de 30 de marzo, por el que se aprueba el Reglamento del Impuesto
(`fuentes/es/BOE-A-2007-6820.md`).

Se formaliza:
* las clases de pago a cuenta y su consideración de deuda tributaria en todo caso ([LIRPF 99.1]);
* los sujetos obligados a practicar retención e ingreso a cuenta, con la regla de la entidad
  vinculada en la que se prestan los servicios, las aseguradoras del Espacio Económico Europeo, los
  fondos de pensiones de la Unión Europea y la exclusión de las misiones diplomáticas y oficinas
  consulares ([LIRPF 99.2]);
* las rentas excluidas de retención: letras del Tesoro, deuda pública no sujeta antes de 1999 y
  distribución de la prima de emisión o reducción de capital ([LIRPF 99.3]);
* la autonomía de la obligación de ingresar en el Tesoro ([LIRPF 99.4]);
* la elevación al íntegro, la deducción de la retención debida, la regla del sector público y el
  íntegro presunto cuando no puede probarse la contraprestación ([LIRPF 99.5]);
* la presunción del ingreso a cuenta y la inclusión de la retribución en especie en la base
  ([LIRPF 99.6]);
* la obligación de pagos fraccionados, la excepción reglamentaria y el reparto entre los miembros de
  la entidad en régimen de atribución de rentas ([LIRPF 99.7]);
* los pagos a cuenta del Impuesto sobre la Renta de no Residentes en el cambio de residencia y el
  documento acreditativo del desplazamiento ([LIRPF 99.8]);
* la retención sobre la cantidad íntegra ordenada por resolución judicial o administrativa
  ([LIRPF 99.9]);
* el deber del contribuyente de comunicar al pagador las circunstancias del cálculo
  ([LIRPF 99.10]);
* las retenciones de la Directiva 2003/48/CE como pagos a cuenta ([LIRPF 99.11]);
* los obligados a retener en las instituciones de inversión colectiva y el límite del 20 % del pago
  a cuenta a cargo del transmitente, con la cascada depositaria, intermediario financiero y fedatario
  público en los derechos de suscripción ([LIRPF 100.1]);
* el retenedor de los rendimientos implícitos y la intervención forzosa del fedatario público en los
  casos no recogidos ([LIRPF 100.2]);
* la acreditación previa y el depósito a disposición de la autoridad judicial ([LIRPF 100.3]);
* el deber de información de fedatarios e intermediarios y el contenido de la relación nominal
  ([LIRPF 100.4]);
* la comunicación de los certificados de metales y objetos preciosos ([LIRPF 100.5]);
* la escala de retención del trabajo y las presunciones de retribuciones variables, los atrasos y la
  reducción del 60 % de Ceuta y Melilla ([LIRPF 101.1]);
* los tipos de los apartados 2 a 11 del artículo 101: administradores, cursos y conferencias, obras
  literarias, artísticas o científicas, capital mobiliario, actividades económicas, instituciones de
  inversión colectiva, premios, arrendamientos urbanos, propiedad industrial e intelectual,
  derechos de imagen y pagos fraccionados ([LIRPF 101.2], [LIRPF 101.3], [LIRPF 101.4],
  [LIRPF 101.5], [LIRPF 101.6], [LIRPF 101.7], [LIRPF 101.8], [LIRPF 101.9], [LIRPF 101.10],
  [LIRPF 101.11]);
* las condiciones que los apartados 4 y 8 del artículo 101 ponen a la reducción del 60 % de Ceuta y
  Melilla: procedencia de las sociedades de la letra h) del número 3.º del art. 68.4 en el capital
  mobiliario ([LIRPF 101.4]) y situación del inmueble arrendado en Ceuta o Melilla ([LIRPF 101.8]).

No formalizado:
* [LIRPF 99.2] no formalizado en parte: la cuantía de la retención «que se determine
  reglamentariamente» no la fija la Ley; se formaliza el nacimiento de la obligación y su contenido se
  deja como parámetro, sin inventar una cifra.
* [LIRPF 99.10] no formalizado en parte: la Ley remite a «los términos que se establezcan
  reglamentariamente» para el contenido y la forma de la comunicación; se formaliza la existencia del
  deber y su efecto sobre el tipo, no el modelo.
* [LIRPF 100.4] no formalizado en parte: los plazos y el modelo «que determine el Ministro de
  Economía y Hacienda» son una remisión administrativa sin regla propia; se formaliza el sujeto
  obligado y el contenido de la relación nominal.
* [LIRPF 101.1] no formalizado en parte: el «procedimiento que reglamentariamente se establezca»
  para calcular el tipo de retención sobre rendimientos del trabajo (arts. 82 a 89 RIRPF) queda como
  parámetro; se formalizan la escala, la presunción de retribuciones variables y el tipo de atrasos.
* [LIRPF 101.11] no formalizado en parte: la opción por el tipo medio de gravamen se ejerce «en los
  términos y con los requisitos establecidos reglamentariamente»; se formaliza la existencia de la
  opción y su umbral, no el trámite.

Simplificaciones:
* Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera
  truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: un 19 % sobre 1.234.567 céntimos da 234.567 céntimos por división truncada y 234.568 con
  redondeo al céntimo más próximo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo), y `LeyEspanola/IRPF/Tipos.lean`, donde se fija la misma convención.
* Las cifras de negocios de un período impositivo de duración inferior al año se elevan al año
  multiplicando por 12 y dividiendo por los meses de duración. La Ley y el Reglamento ordenan elevar
  al año sin fijar la fórmula.
  Caso: una cifra de negocios de 50.000 euros en seis meses se eleva a 100.000 euros y deja de dar
  derecho al 19 % del art. 101.2, que exige estar por debajo de 100.000 euros.
  Fuente: art. 80.1.3.º RIRPF (BOE-A-2007-6820): «Si dicho período impositivo hubiere tenido una
  duración inferior al año, el importe neto de la cifra de negocios se elevará al año».
* El íntegro presunto del art. 99.5, párrafo 4, se calcula con división redondeada al alza para que
  el neto resultante no quede por debajo de lo percibido; la Ley no fija el redondeo.
  Caso: 800 euros percibidos con un 19 % de retención dan un íntegro presunto de 987,66 euros
  (98.766 céntimos) frente a 987,65 euros con truncamiento; ambas cantidades cumplen la ecuación del
  precepto salvo un céntimo.
  Fuente: art. 99.5, párrafo 4, LIRPF (BOE-A-2006-20764): «podrá computar como importe íntegro una
  cantidad que, una vez restada de ella la retención procedente, arroje la efectivamente percibida».
* Las condiciones de la letra h) del número 3.º del art. 68.4 que el art. 101.4 exige para reducir el
  60 % del capital mobiliario —domicilio y objeto social exclusivo en Ceuta o Melilla, o tres años de
  operación efectiva y material con rentas bonificadas del art. 33 del texto refundido de la Ley del
  Impuesto sobre Sociedades— no se comprueban aquí: se reciben en un solo dato booleano, porque este
  módulo formaliza el tipo de retención y no los requisitos de la deducción.
  Caso: el dividendo de una sociedad domiciliada en Ceuta con objeto social exclusivo allí se marca
  como procedente de las sociedades de la letra h) y se retiene al 7,6 %; el de una sociedad que solo
  tiene un local comercial en Ceuta, al 19 %, sin que este módulo compruebe cuál de los supuestos de la
  letra h) concurre.
  Fuente: art. 101.4, párrafo segundo, y art. 68.4.3.º.h) LIRPF (BOE-A-2006-20764). -/

namespace LeyEspanola.IRPF.PagosACuenta

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 101: la reducción del 60 % de Ceuta y Melilla solo se aplica en los apartados que la
  mencionan expresamente (101.1, 101.2, 101.3, 101.4, 101.5, 101.8 y 101.11) y no en los que la
  omiten (101.6, 101.7, 101.9 y 101.10). `true` = lectura literal, adoptada; `false` = se extiende a
  todos los rendimientos con derecho a la deducción del art. 68.4.
  Caso: un premio de 10.000 euros de una combinación aleatoria satisfecho en Melilla por una entidad
  con derecho a la deducción del art. 68.4 se retiene al 19 % (1.900 euros) con la lectura literal y
  al 7,6 % (760 euros) si se extiende la reducción.
  Fuente: art. 101 LIRPF (BOE-A-2006-20764): los apartados 6, 7, 9 y 10 no contienen la cláusula de
  reducción que sí figura, con el mismo giro, en los apartados 1, 2, 3, 4, 5, 8 y 11; art. 68.4
  LIRPF para el presupuesto de la deducción. -/
  reduccionCeutaYMelillaSoloEnLosApartadosQueLaPrevén : Bool := true
  /-- Art. 99.5: cuando la retención no se practicó por causa imputable al retenedor y el pagador es
  el sector público con una retribución legalmente establecida, prevalece la regla especial del
  párrafo 3 (solo se deduce lo efectivamente retenido) sobre la regla general del párrafo 2 (se
  deduce lo que debió retenerse). `true` = prevalece la regla especial, adoptada; `false` = prevalece
  la regla general.
  Caso: una paga extraordinaria de 3.000 euros de un funcionario satisfecha sin retención por error
  de la habilitación: con `true` el perceptor deduce 0 euros y tributa por los 3.000 euros íntegros;
  con `false` deduce los 570 euros que debieron retenerse al 19 %.
  Fuente: art. 99.5, párrafos 2 y 3, LIRPF (BOE-A-2006-20764): el párrafo 3 limita la deducción a
  «las cantidades efectivamente retenidas» «en el caso de retribuciones legalmente establecidas que
  hubieran sido satisfechas por el sector público», sin excepción por la causa del defecto. -/
  elSectorPublicoDeduceSoloLoEfectivamenteRetenido : Bool := true
  /-- Art. 99.5: cuando la retención se practicó por un importe superior al debido —supuesto que el
  precepto no regula—, el perceptor deduce lo efectivamente retenido y no lo que debió retenerse.
  `true` = lo efectivamente retenido, adoptado; `false` = lo debido.
  Caso: un pagador aplica por error el 24 % en vez del 19 % sobre 10.000 euros: con `true` el
  perceptor deduce 2.400 euros; con `false`, 1.900 euros y debe reclamar los 500 restantes al
  retenedor.
  Fuente: art. 99.5, párrafo 2, LIRPF (BOE-A-2006-20764), que solo regula la retención «no practicada»
  o practicada «por un importe inferior al debido», y art. 99.1, que califica los pagos a cuenta de
  «deuda tributaria» en todo caso.
  Nota: el precepto no dice por qué cauce se recupera el exceso ni quién responde de él. La devolución
  se insta por el procedimiento del art. 221 de la Ley 58/2003, de 17 de diciembre, General Tributaria,
  cuyo apartado 1.b) comprende el supuesto de que «la cantidad pagada haya sido superior al importe a
  ingresar resultante de un acto administrativo o de una autoliquidación» y cuyo apartado 4 remite, para
  el ingreso indebido nacido de una autoliquidación, a la rectificación del art. 120.3 LGT. Este módulo
  no formaliza ese procedimiento: solo fija que el perceptor deduce lo efectivamente retenido, y la
  devolución del exceso se insta por aquel cauce.
  Caso: un pagador que retiene el 24 % en vez del 19 % sobre 10.000 euros deja al perceptor 7.600 euros;
  este deduce los 2.400 retenidos y solicita la devolución de los 500 euros de exceso por el
  procedimiento del art. 221 LGT.
  Fuente: art. 221, apartados 1.b) y 4, de la Ley 58/2003, de 17 de diciembre, General Tributaria
  (BOE-A-2003-23186). -/
  laRetencionEnExcesoSeDeducePorLoEfectivamenteRetenido : Bool := true

/-! ## Utilidades -/

/-- Importe en euros y céntimos: `eurosC 22000 0 = 2.200.000` céntimos. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Aplica la reducción del 60 % a un tipo de retención: el tipo resultante es el 40 % del original,
en puntos básicos. -/
def reducirSesentaPorCiento (tipo : PuntosBasicos) : PuntosBasicos := tipo * 4000 / 10000

/-- `aplicarPB` nunca excede la base cuando el tipo no pasa del 100 % (`10000` puntos básicos). -/
theorem aplicarPB_le_self (base : Centimos) (tipo : PuntosBasicos) (h : tipo ≤ 10000) :
    aplicarPB base tipo ≤ base := by
  unfold aplicarPB
  have hle : base * tipo ≤ base * 10000 := Nat.mul_le_mul_left base h
  have hdiv := Nat.div_le_div_right (c := 10000) hle
  rwa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] at hdiv

/-- ¿Representa `parte` más del 75 % de `todo`? Se compara sin división: `100 * parte > 75 * todo`. -/
def superaElSetentaYCincoPorCiento (parte todo : Centimos) : Bool :=
  decide (100 * parte > 75 * todo)

/-- La cifra de negocios de un período inferior al año se eleva al año. -/
def cifraDeNegociosAnualizada (cifra : Centimos) (meses : Nat) : Centimos :=
  if meses = 0 then cifra else cifra * 12 / meses

/-- [LIRPF 101.1] [LIRPF 101.2] [LIRPF 101.5] [LIRPF 101.11] La reducción del 60 % deja el tipo en
el 40 % del original y nunca lo aumenta. -/
theorem laReduccionSesentaNoAumentaElTipo (tipo : PuntosBasicos) :
    reducirSesentaPorCiento tipo ≤ tipo := by
  unfold reducirSesentaPorCiento
  exact aplicarPB_le_self tipo 4000 (by decide)

example : reducirSesentaPorCiento 1900 = 760 := by decide
example : reducirSesentaPorCiento 1500 = 600 := by decide
example : reducirSesentaPorCiento 2400 = 960 := by decide
example : superaElSetentaYCincoPorCiento (euros 10000) (euros 12000) = true := by decide
example : superaElSetentaYCincoPorCiento (euros 9000) (euros 12000) = false := by decide
example : cifraDeNegociosAnualizada (euros 50000) 6 = euros 100000 := by decide

/-- [LIRPF 101.1] [LIRPF 101.2] La elevación al año nunca rebaja la cifra observada: el importe
anualizado no es menor que el del período. -/
theorem elevarAlAnioNoRebajaLaCifra (cifra : Centimos) (meses : Nat) (h1 : 0 < meses)
    (h2 : meses ≤ 12) : cifra ≤ cifraDeNegociosAnualizada cifra meses := by
  unfold cifraDeNegociosAnualizada
  have h0 : meses ≠ 0 := Nat.pos_iff_ne_zero.mp h1
  rw [ite_eq_right (by simp [h0])]
  rw [Nat.le_div_iff_mul_le h1]
  have hle : cifra * meses ≤ cifra * 12 := Nat.mul_le_mul_left cifra h2
  exact hle

/-! ## Obligación de practicar pagos a cuenta (art. 99) -/

/-! ### Clases de pago a cuenta (art. 99.1) -/

/-- [LIRPF 99.1] Clases en que pueden consistir los pagos a cuenta del Impuesto. -/
inductive ClasePagoACuenta where
  /-- [LIRPF 99.1.a)] Retención. -/
  | retencion
  /-- [LIRPF 99.1.b)] Ingreso a cuenta. -/
  | ingresoACuenta
  /-- [LIRPF 99.1.c)] Pago fraccionado. -/
  | pagoFraccionado
  deriving Repr, DecidableEq

/-- [LIRPF 99.1] Las tres clases del apartado 1. -/
def clasesDePagoACuenta : List ClasePagoACuenta :=
  [.retencion, .ingresoACuenta, .pagoFraccionado]

/-- [LIRPF 99.1] Todas las clases de pago a cuenta «tendrán la consideración de deuda
tributaria» en todo caso: no hay ninguna clase que quede fuera. -/
def esDeudaTributaria (_ : ClasePagoACuenta) : Bool := true

/-- [LIRPF 99.1] Predicado de la consideración de deuda tributaria, decidible sobre el tipo finito. -/
def EsDeudaTributaria (c : ClasePagoACuenta) : Prop := esDeudaTributaria c = true

instance : DecidablePred EsDeudaTributaria :=
  fun c => inferInstanceAs (Decidable (esDeudaTributaria c = true))

example : clasesDePagoACuenta.length = 3 := by decide
example : ClasePagoACuenta.ingresoACuenta ∈ clasesDePagoACuenta := by decide
example : esDeudaTributaria .pagoFraccionado = true := by decide

/-- [LIRPF 99.1] Las clases de pago a cuenta son exactamente las tres del apartado 1: cualquier
clase pertenece a la lista y la lista tiene tres elementos. -/
theorem lasTresClasesAgotanLosPagosACuenta (c : ClasePagoACuenta) :
    c ∈ clasesDePagoACuenta ∧ clasesDePagoACuenta.length = 3 := by
  refine ⟨?_, by decide⟩
  cases c <;> decide

/-- [LIRPF 99.1] No hay ninguna clase de pago a cuenta que no sea deuda tributaria. -/
theorem todaClaseEsDeudaTributaria (c : ClasePagoACuenta) : EsDeudaTributaria c := by
  cases c <;> rfl

/-! ### Sujetos obligados a retener e ingresar a cuenta (art. 99.2) -/

/-- [LIRPF 99.2] Sujetos obligados a practicar retención e ingreso a cuenta. -/
inductive SujetoObligadoARetener where
  /-- [LIRPF 99.2] Entidades y personas jurídicas, incluidas las entidades en atribución de rentas,
  que satisfagan o abonen rentas sujetas al Impuesto. -/
  | entidadOtraPersonaJuridica
  /-- [LIRPF 99.2] Entidad en atribución de rentas incluida expresamente en el precepto. -/
  | entidadEnAtribucionDeRentas
  /-- [LIRPF 99.2] Contribuyentes por este Impuesto que ejerzan actividades económicas, por las rentas
  que satisfagan en el ejercicio de esas actividades. -/
  | contribuyenteConActividadesEconomicas
  /-- [LIRPF 99.2] No residentes que operen en España mediante establecimiento permanente. -/
  | noResidenteConEstablecimientoPermanente
  /-- [LIRPF 99.2] No residentes sin establecimiento permanente, por los rendimientos del trabajo y por
  los demás rendimientos del art. 24.2 del texto refundido de la Ley del Impuesto sobre la Renta de no
  Residentes. -/
  | noResidenteSinEstablecimientoPermanente
  /-- [LIRPF 99.2] Entidades aseguradoras domiciliadas en otro Estado miembro del Espacio Económico
  Europeo que operen en España en régimen de libre prestación de servicios. -/
  | aseguradoraDelEspacioEconomicoEuropeo
  /-- [LIRPF 99.2] Fondos de pensiones domiciliados en otro Estado miembro de la Unión Europea que
  desarrollen en España planes de pensiones de empleo sujetos a la legislación española, o sus
  entidades gestoras. -/
  | fondoDePensionesDeLaUnionEuropea
  /-- [LIRPF 99.2] Misiones diplomáticas u oficinas consulares en España de Estados extranjeros. -/
  | misionDiplomaticaUOficinaConsular
  deriving Repr, DecidableEq

/-- [LIRPF 99.2] Sujetos del apartado 2, en el orden en que el precepto los enumera. -/
def sujetosDelApartado2 : List SujetoObligadoARetener :=
  [.entidadOtraPersonaJuridica, .entidadEnAtribucionDeRentas,
   .contribuyenteConActividadesEconomicas, .noResidenteConEstablecimientoPermanente,
   .noResidenteSinEstablecimientoPermanente, .aseguradoraDelEspacioEconomicoEuropeo,
   .fondoDePensionesDeLaUnionEuropea, .misionDiplomaticaUOficinaConsular]

/-- [LIRPF 99.2] ¿Está este sujeto obligado a practicar retención o ingreso a cuenta? «En ningún
caso» lo están las misiones diplomáticas y las oficinas consulares; todos los demás sí. -/
def practicaRetencionOIngresoACuenta : SujetoObligadoARetener → Bool
  | .misionDiplomaticaUOficinaConsular => false
  | _ => true

/-- [LIRPF 99.2] Sujetos efectivamente obligados: los del apartado 2 salvo las misiones diplomáticas y
las oficinas consulares. -/
def sujetosObligados : List SujetoObligadoARetener :=
  sujetosDelApartado2.filter (fun s => practicaRetencionOIngresoACuenta s)

example : practicaRetencionOIngresoACuenta .entidadEnAtribucionDeRentas = true := by decide
example : practicaRetencionOIngresoACuenta .aseguradoraDelEspacioEconomicoEuropeo = true := by decide
example : practicaRetencionOIngresoACuenta .misionDiplomaticaUOficinaConsular = false := by decide
example : sujetosObligados.length = 7 := by decide
example : SujetoObligadoARetener.misionDiplomaticaUOficinaConsular ∉ sujetosObligados := by decide

/-- [LIRPF 99.2] Las misiones diplomáticas y oficinas consulares no están obligadas a retener ni a
ingresar a cuenta en ningún caso. -/
theorem lasMisionesDiplomaticasNoRetienen :
    practicaRetencionOIngresoACuenta .misionDiplomaticaUOficinaConsular = false := by decide

/-- [LIRPF 99.2] Predicado: el sujeto está obligado a practicar retención o ingreso a cuenta. Decidible
sobre el tipo finito. -/
def ObligadoARetenerOCuenta (s : SujetoObligadoARetener) : Prop :=
  practicaRetencionOIngresoACuenta s = true

instance : DecidablePred ObligadoARetenerOCuenta :=
  fun s => inferInstanceAs (Decidable (practicaRetencionOIngresoACuenta s = true))

example : ObligadoARetenerOCuenta .fondoDePensionesDeLaUnionEuropea := by decide
example : ¬ ObligadoARetenerOCuenta .misionDiplomaticaUOficinaConsular := by decide

/-- [LIRPF 99.2] Todo sujeto del apartado 2 distinto de la misión diplomática u oficina consular está
obligado a retener o ingresar a cuenta. -/
theorem todoSujetoSalvoLasMisionesRetiene (s : SujetoObligadoARetener)
    (h : s ≠ .misionDiplomaticaUOficinaConsular) : practicaRetencionOIngresoACuenta s = true := by
  cases s <;> first | rfl | (exfalso; exact h rfl)

/-- [LIRPF 99.2] Quién practica materialmente la retención cuando una entidad paga rendimientos del
trabajo a quien presta sus servicios a otra entidad vinculada o a un establecimiento permanente
radicado en España. -/
inductive QuienPracticaLaRetencion where
  /-- La entidad o establecimiento en el que el contribuyente presta sus servicios. -/
  | entidadDondeSePrestanLosServicios
  /-- La entidad que satisface o abona los rendimientos. -/
  | entidadPagadora
  deriving Repr, DecidableEq

/-- [LIRPF 99.2] Con vínculo del art. 16 del texto refundido de la Ley del Impuesto sobre Sociedades
retiene la entidad o el establecimiento donde se prestan los servicios; sin vínculo, retiene quien
paga. -/
def retenedorDeRendimientosDeVinculada (hayVinculo : Bool) : QuienPracticaLaRetencion :=
  if hayVinculo then .entidadDondeSePrestanLosServicios else .entidadPagadora

example :
    retenedorDeRendimientosDeVinculada true = .entidadDondeSePrestanLosServicios := by decide
example : retenedorDeRendimientosDeVinculada false = .entidadPagadora := by decide

/-- [LIRPF 99.2] Cuando los servicios se prestan a una entidad vinculada o a un establecimiento
permanente, la retención no la practica la entidad pagadora sino la entidad donde se prestan los
servicios. -/
theorem conVinculoNoRetieneElPagador :
    retenedorDeRendimientosDeVinculada true ≠ .entidadPagadora := by decide

/-- [LIRPF 99.2] Datos de la obligación de retener sobre una renta concreta. -/
structure ObligacionDeRetener where
  /-- La renta satisfecha o abonada está sujeta a este Impuesto. -/
  rentaSujetaAlImpuesto : Bool := true
  /-- El sujeto que la satisface es uno de los del apartado 2. -/
  elSujetoEstaEnElApartado2 : Bool := true
  /-- El sujeto es una misión diplomática u oficina consular de un Estado extranjero. -/
  esMisionDiplomaticaUOficinaConsular : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 99.2] Nace la obligación de practicar retención o ingreso a cuenta: la renta está sujeta,
el pagador es sujeto del apartado 2 y no es misión diplomática ni oficina consular. -/
def naceLaObligacionDeRetener (o : ObligacionDeRetener) : Bool :=
  o.rentaSujetaAlImpuesto && o.elSujetoEstaEnElApartado2 && !o.esMisionDiplomaticaUOficinaConsular

example : naceLaObligacionDeRetener {} = true := by decide
example : naceLaObligacionDeRetener { rentaSujetaAlImpuesto := false } = false := by decide
example : naceLaObligacionDeRetener { esMisionDiplomaticaUOficinaConsular := true } = false := by decide

/-- [LIRPF 99.2] La misión diplomática no retiene aunque la renta esté sujeta y ella misma esté
incluida en el apartado 2. -/
theorem laMisionDiplomaticaNoRetieneAunqueLaRentaEsteSujeta (o : ObligacionDeRetener)
    (h : o.esMisionDiplomaticaUOficinaConsular = true) : naceLaObligacionDeRetener o = false := by
  unfold naceLaObligacionDeRetener
  rw [h]
  simp

/-! ### Rentas excluidas de la retención (art. 99.3) -/

/-- [LIRPF 99.3] Rentas a las que la Ley niega la sujeción a retención o ingreso a cuenta. -/
inductive RentaPotencialmenteExcluida where
  /-- [LIRPF 99.3] Rendimientos derivados de las letras del Tesoro. -/
  | letrasDelTesoro
  /-- [LIRPF 99.3] Transmisión, canje o amortización de valores de deuda pública que con anterioridad
  al 1 de enero de 1999 no estaban sujetos a retención; el dato se aporta con la renta. -/
  | deudaPublica (sujetaARetencionAntesDe1999 : Bool)
  /-- [LIRPF 99.3] Rendimiento derivado de la distribución de la prima de emisión de acciones o
  participaciones, o de la reducción de capital. -/
  | primaDeEmisionOReduccionDeCapital
  deriving Repr, DecidableEq

/-- [LIRPF 99.3] ¿Está la renta excluida de la retención o del ingreso a cuenta? Las letras del Tesoro
y la deuda pública no sujeta antes de 1999 lo están siempre; la prima de emisión y la reducción de
capital solo mientras el reglamento no establezca lo contrario. -/
def excluidaDeRetencion (r : RentaPotencialmenteExcluida)
    (elReglamentoEstableceRetencion : Bool) : Bool :=
  match r with
  | .letrasDelTesoro => true
  | .deudaPublica sujetaAntesDe1999 => !sujetaAntesDe1999
  | .primaDeEmisionOReduccionDeCapital => !elReglamentoEstableceRetencion

example : excluidaDeRetencion .letrasDelTesoro false = true := by decide
example : excluidaDeRetencion (.deudaPublica true) false = false := by decide
example : excluidaDeRetencion (.deudaPublica false) false = true := by decide
example : excluidaDeRetencion .primaDeEmisionOReduccionDeCapital true = false := by decide
example : excluidaDeRetencion .primaDeEmisionOReduccionDeCapital false = true := by decide

/-- [LIRPF 99.3] Predicado: la renta no está sujeta a retención ni a ingreso a cuenta con el reglamento
vigente. Decidible sobre el tipo finito y el dato booleano. -/
def NoSujetaARetencion (reglamento : Bool) (r : RentaPotencialmenteExcluida) : Prop :=
  excluidaDeRetencion r reglamento = true

instance (reglamento : Bool) : DecidablePred (NoSujetaARetencion reglamento) :=
  fun r => inferInstanceAs (Decidable (excluidaDeRetencion r reglamento = true))

example : NoSujetaARetencion false .letrasDelTesoro := by decide
example : ¬ NoSujetaARetencion false (.deudaPublica true) := by decide

/-- [LIRPF 99.3] Las letras del Tesoro nunca se someten a retención: la exclusión no depende de que
el reglamento excepcione rentas. -/
theorem lasLetrasDelTesoroNuncaSeRetienen (reglamento : Bool) :
    excluidaDeRetencion .letrasDelTesoro reglamento = true := by
  unfold excluidaDeRetencion
  rfl

/-- [LIRPF 99.3] La deuda pública solo queda excluida si no estaba sujeta a retención antes del
1 de enero de 1999: la condición es el dato histórico, no el reglamento actual. -/
theorem laDeudaPublicaSujetaAntesDe1999SigueSujeta (reglamento : Bool) :
    excluidaDeRetencion (.deudaPublica true) reglamento = false := by
  unfold excluidaDeRetencion
  rfl

/-- [LIRPF 99.3] La prima de emisión y la reducción de capital quedan excluidas mientras el reglamento
no establezca la obligación de retener. -/
theorem laPrimaDeEmisionDependeDelReglamento :
    excluidaDeRetencion .primaDeEmisionOReduccionDeCapital false = true ∧
      excluidaDeRetencion .primaDeEmisionOReduccionDeCapital true = false := by
  decide

/-! ### Autonomía de la obligación de ingresar en el Tesoro (art. 99.4) -/

/-- [LIRPF 99.4] La obligación de ingresar en el Tesoro subsiste aunque el sujeto no haya practicado
la retención: el dato relevante es si se satisfizo la renta sujeta, no si se retuvo. -/
def debeIngresarEnElTesoro (rentaSujeta : Bool) (_seRetuvo : Bool) : Bool := rentaSujeta

example : debeIngresarEnElTesoro true false = true := by decide
example : debeIngresarEnElTesoro true true = true := by decide
example : debeIngresarEnElTesoro false true = false := by decide

/-- [LIRPF 99.4] El incumplimiento del deber de retener no excusa del deber de ingresar: con la misma
renta sujeta, la obligación de ingreso no cambia al dejar de retener. -/
theorem elIncumplimientoNoExcusaDelIngreso (rentaSujeta : Bool) :
    debeIngresarEnElTesoro rentaSujeta false = debeIngresarEnElTesoro rentaSujeta true := by
  unfold debeIngresarEnElTesoro
  rfl

/-! ### Elevación al íntegro y deducción de la retención (art. 99.5) -/

/-- [LIRPF 99.5] Datos de una renta percibida sobre la que debía practicarse retención. -/
structure Percepcion where
  /-- Contraprestación íntegra devengada. -/
  integraDevengada : Centimos := 0
  /-- Retención que debía practicarse. -/
  retencionDebida : Centimos := 0
  /-- Retención efectivamente practicada. -/
  retenidaEfectivamente : Centimos := 0
  /-- La retención no se practicó o se practicó por importe inferior por causa imputable
  exclusivamente al retenedor u obligado a ingresar a cuenta. -/
  causaImputableExclusivamenteAlRetenedor : Bool := false
  /-- La renta es una retribución legalmente establecida satisfecha por el sector público. -/
  sectorPublico : Bool := false
  /-- La retribución está legalmente establecida. -/
  retribucionLegalmenteEstablecida : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 99.5] El perceptor computa la renta por la contraprestación íntegra devengada, no por la
cantidad neta percibida. -/
def contraprestacionComputable (p : Percepcion) : Centimos := p.integraDevengada

/-- [LIRPF 99.5] La retención se practicó por un importe inferior al debido. -/
def retencionInferiorALaDebida (p : Percepcion) : Bool :=
  decide (p.retenidaEfectivamente < p.retencionDebida)

/-- [LIRPF 99.5] Retención deducible de la cuota. En el sector público, con retribuciones legalmente
establecidas, solo lo efectivamente retenido. Si la retención se practicó por encima de lo debido
—supuesto que el precepto no regula—, lo efectivamente retenido. Si el defecto es imputable
exclusivamente al retenedor, la cantidad que debió retenerse. En los demás casos, lo efectivamente
retenido. -/
def retencionDeducible (c : Criterios) (p : Percepcion) : Centimos :=
  if p.sectorPublico && p.retribucionLegalmenteEstablecida &&
      c.elSectorPublicoDeduceSoloLoEfectivamenteRetenido then
    p.retenidaEfectivamente
  else if p.retencionDebida < p.retenidaEfectivamente then
    if c.laRetencionEnExcesoSeDeducePorLoEfectivamenteRetenido then p.retenidaEfectivamente
    else p.retencionDebida
  else if p.causaImputableExclusivamenteAlRetenedor && retencionInferiorALaDebida p then
    p.retencionDebida
  else p.retenidaEfectivamente

example : retencionDeducible {} ⟨euros 1000, euros 190, 0, true, false, false⟩ = euros 190 := by decide
example : retencionDeducible {} ⟨0, euros 190, 0, false, false, false⟩ = 0 := by decide
example : retencionDeducible {} ⟨0, euros 190, euros 190, true, true, true⟩ = euros 190 := by decide
example : retencionDeducible {} ⟨0, euros 190, 0, true, true, true⟩ = 0 := by decide
example : retencionDeducible {} ⟨0, euros 190, euros 240, false, false, false⟩ = euros 240 := by decide
example : retencionDeducible { laRetencionEnExcesoSeDeducePorLoEfectivamenteRetenido := false }
    ⟨0, euros 190, euros 240, false, false, false⟩ = euros 190 := by decide
example : retencionDeducible { elSectorPublicoDeduceSoloLoEfectivamenteRetenido := false }
    ⟨0, euros 190, 0, true, true, true⟩ = euros 190 := by decide

/-- [LIRPF 99.5] Si la retención no se practicó o se practicó por importe inferior por causa imputable
exclusivamente al retenedor, y el pagador no es el sector público, el perceptor deduce la cantidad que
debió retenerse. -/
theorem elDefectoImputableAlRetenedorSeDeduceIntegro (c : Criterios) (p : Percepcion)
    (h1 : p.causaImputableExclusivamenteAlRetenedor = true)
    (h2 : p.retenidaEfectivamente < p.retencionDebida) (h3 : p.sectorPublico = false) :
    retencionDeducible c p = p.retencionDebida := by
  have hinf : retencionInferiorALaDebida p = true := decide_eq_true_eq.mpr h2
  unfold retencionDeducible
  split
  · simp [h3] at *
  · split
    · exfalso
      exact absurd ‹p.retencionDebida < p.retenidaEfectivamente›
        (Nat.not_lt.mpr (Nat.le_of_lt h2))
    · split
      · rfl
      · simp [h1, hinf] at *

/-- [LIRPF 99.5] En el sector público, con retribuciones legalmente establecidas, el perceptor solo
deduce las cantidades efectivamente retenidas, aunque la retención debida fuera mayor. -/
theorem elSectorPublicoDeduceSoloLoRetenido (p : Percepcion)
    (h1 : p.sectorPublico = true) (h2 : p.retribucionLegalmenteEstablecida = true) :
    retencionDeducible {} p = p.retenidaEfectivamente := by
  unfold retencionDeducible
  simp only [h1, h2, Bool.true_and]
  rfl

/-- [LIRPF 99.5] Si la retención se practicó por encima de lo debido —supuesto que el precepto no
regula—, el perceptor deduce lo efectivamente retenido y no lo que debió retenerse. -/
theorem elExcesoSeDeducePorLoEfectivamenteRetenido (c : Criterios) (p : Percepcion)
    (h1 : p.retencionDebida < p.retenidaEfectivamente) (h2 : p.sectorPublico = false)
    (h3 : c.laRetencionEnExcesoSeDeducePorLoEfectivamenteRetenido = true) :
    retencionDeducible c p = p.retenidaEfectivamente := by
  unfold retencionDeducible
  simp [h2, h1, h3]

/-- [LIRPF 99.5] Sin causa imputable exclusivamente al retenedor, el perceptor deduce lo efectivamente
retenido: la Ley no le permite deducir una retención que no se le practicó por causa que le sea
imputable a él en exclusiva. -/
theorem sinCausaImputableSeDeduceLoRetenido (c : Criterios) (p : Percepcion)
    (h1 : p.causaImputableExclusivamenteAlRetenedor = false)
    (h2 : ¬ (p.retencionDebida < p.retenidaEfectivamente)) :
    retencionDeducible c p = p.retenidaEfectivamente := by
  unfold retencionDeducible
  simp [h1, h2]

/-- [LIRPF 99.5] La retención deducible nunca excede la contraprestación íntegra devengada, siempre que
lo retenido no supere lo debido y lo debido no supere el íntegro. -/
theorem laRetencionDeducibleNoExcedeLaContraprestacion (c : Criterios) (p : Percepcion)
    (h1 : p.retenidaEfectivamente ≤ p.retencionDebida)
    (h2 : p.retencionDebida ≤ p.integraDevengada) :
    retencionDeducible c p ≤ p.integraDevengada := by
  unfold retencionDeducible
  split
  · exact Nat.le_trans h1 h2
  · split
    · exfalso
      exact absurd ‹p.retencionDebida < p.retenidaEfectivamente› (Nat.not_lt.mpr h1)
    · split
      · exact h2
      · exact Nat.le_trans h1 h2

/-- [LIRPF 99.5] Lo que el perceptor computa como renta es el íntegro devengado y no el neto: con
retención positiva, lo computado supera lo efectivamente cobrado. -/
theorem seComputaElIntegroYNoElNeto (p : Percepcion)
    (h : 0 < p.retenidaEfectivamente) (hle : p.retenidaEfectivamente ≤ p.integraDevengada) :
    p.integraDevengada - p.retenidaEfectivamente < contraprestacionComputable p := by
  unfold contraprestacionComputable
  exact Nat.sub_lt (Nat.lt_of_lt_of_le h hle) h

/-- [LIRPF 99.5] Íntegro presunto cuando no puede probarse la contraprestación devengada: la cantidad
que, restada la retención procedente, arroja lo efectivamente percibido. -/
def integroPresunto (percibido : Centimos) (tipo : PuntosBasicos) : Centimos :=
  if 10000 - tipo = 0 then percibido
  else (percibido * 10000 + (10000 - tipo) - 1) / (10000 - tipo)

/-- [LIRPF 99.5] Retención a cuenta deducible en el supuesto del íntegro presunto: la diferencia entre
lo realmente percibido y el importe íntegro. -/
def retencionPresuntaDeducible (percibido integro : Centimos) : Centimos := integro - percibido

example : integroPresunto (euros 810) 1900 = euros 1000 := by decide
example : integroPresunto (euros 810) 1900 - euros 810 = euros 190 := by decide
example : retencionPresuntaDeducible (euros 810) (euros 1000) = euros 190 := by decide

/-- [LIRPF 99.5] El íntegro presunto nunca rebaja lo efectivamente percibido: la Administración no
puede computar como renta una cantidad inferior a la que consta cobrada. -/
theorem elIntegroPresuntoNoRebajaLoPercibido (percibido : Centimos) (tipo : PuntosBasicos) :
    percibido ≤ integroPresunto percibido tipo := by
  unfold integroPresunto
  split
  · exact Nat.le_refl _
  · rename_i hneto
    have hpos : 0 < 10000 - tipo := Nat.pos_of_ne_zero hneto
    rw [Nat.le_div_iff_mul_le hpos]
    have hle : 10000 - tipo ≤ 10000 := Nat.sub_le _ _
    have h1 : percibido * (10000 - tipo) ≤ percibido * 10000 := Nat.mul_le_mul_left _ hle
    have h2 : percibido * 10000 ≤ percibido * 10000 + (10000 - tipo) - 1 := by
      rw [Nat.add_sub_assoc hpos]
      exact Nat.le_add_right _ _
    exact Nat.le_trans h1 h2

/-- [LIRPF 99.5] La retención procedente sobre el íntegro presunto nunca excede el propio íntegro. -/
theorem laRetencionSobreElIntegroPresuntoNoExcede (percibido : Centimos) (tipo : PuntosBasicos)
    (h : tipo ≤ 10000) :
    aplicarPB (integroPresunto percibido tipo) tipo ≤ integroPresunto percibido tipo :=
  aplicarPB_le_self _ _ h

/-- [LIRPF 99.5] En el supuesto del íntegro presunto, lo percibido más la retención deducible
reconstruye exactamente el íntegro computado. -/
theorem loPercibidoMasLaRetencionEsElIntegro (percibido integro : Centimos)
    (h : percibido ≤ integro) :
    percibido + retencionPresuntaDeducible percibido integro = integro := by
  unfold retencionPresuntaDeducible
  exact Nat.add_sub_cancel' h

/-! ### Ingreso a cuenta y retribuciones en especie (art. 99.6) -/

/-- [LIRPF 99.6] Retribución en especie satisfecha con obligación de ingresar a cuenta. -/
structure RetribucionEnEspecie where
  /-- Valoración de la retribución conforme a las normas de la Ley. -/
  valoracion : Centimos := 0
  /-- Ingreso a cuenta que corresponde practicar. -/
  ingresoACuenta : Centimos := 0
  /-- El ingreso a cuenta fue repercutido al perceptor. -/
  repercutidoAlPerceptor : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 99.6] Cuando existe obligación de ingresar a cuenta se presume efectuado: la presunción no
admite prueba en contra por el perceptor. -/
def sePresumeEfectuadoElIngresoACuenta (_ : RetribucionEnEspecie) : Bool := true

/-- [LIRPF 99.6] Importe que el contribuyente incluye en la base imponible: la valoración más el
ingreso a cuenta, salvo que le hubiera sido repercutido. -/
def importeQueSeIncluyeEnLaBase (r : RetribucionEnEspecie) : Centimos :=
  if r.repercutidoAlPerceptor then r.valoracion else r.valoracion + r.ingresoACuenta

example : importeQueSeIncluyeEnLaBase ⟨euros 1000, euros 190, false⟩ = euros 1190 := by decide
example : importeQueSeIncluyeEnLaBase ⟨euros 1000, euros 190, true⟩ = euros 1000 := by decide
example : sePresumeEfectuadoElIngresoACuenta {} = true := by decide

/-- [LIRPF 99.6] Si el ingreso a cuenta se repercutió al perceptor, se incluye solo la valoración: el
ingreso ya lo soportó él y no se suma otra vez. -/
theorem elIngresoRepercutidoNoSeSumaDosVeces (r : RetribucionEnEspecie)
    (h : r.repercutidoAlPerceptor = true) : importeQueSeIncluyeEnLaBase r = r.valoracion := by
  simp [importeQueSeIncluyeEnLaBase, h]

/-- [LIRPF 99.6] El importe incluido en la base nunca es inferior a la valoración de la retribución en
especie. -/
theorem laBaseIncluyeSiempreLaValoracion (r : RetribucionEnEspecie) :
    r.valoracion ≤ importeQueSeIncluyeEnLaBase r := by
  unfold importeQueSeIncluyeEnLaBase
  split
  · exact Nat.le_refl _
  · exact Nat.le_add_right _ _

/-! ### Pagos fraccionados de las actividades económicas (art. 99.7) -/

/-- [LIRPF 99.7] Umbral de ingresos sujetos a retención que permite exceptuar del pago fraccionado,
en puntos básicos. La Ley remite al «porcentaje que se fije al efecto»; el Reglamento fija el 70 %.

Simplificación: el art. 109.2 RIRPF no se limita al porcentaje de ingresos retenidos. Para las
actividades en estimación directa distintas de las agrícolas, ganaderas, forestales y pesqueras exige,
además, que el importe neto de la cifra de negocios del último período cuyo plazo de presentación
hubiera finalizado sea inferior a 85.000 euros anuales —elevado al año si el período fue más corto— y
que la cuota diferencial del art. 79 LIRPF de ese período fuera negativa e igual o superior en valor
absoluto a los pagos fraccionados realizados. Solo los apartados 3 y 4, para las agrícolas, ganaderas y
forestales, se quedan en el porcentaje. Este módulo no comprueba las dos condiciones adicionales del
art. 109.2: recibe la excepción ya decidida en el booleano `exceptuado`.
Caso: un arquitecto en estimación directa con 60.000 euros de cifra de negocios en el último período
cerrado y una cuota diferencial negativa de 2.000 euros, superior a los 1.350 euros de pagos
fraccionados de ese período, no está obligado a pagar fraccionados aunque el 90 % de sus ingresos no
hubiera soportado retención: concurren las letras a) y b) del art. 109.2.
Fuente: arts. 109.1, 109.2, 109.3 y 109.4 RIRPF (BOE-A-2007-6820), el apartado 2 en el texto que el
Real Decreto-ley 43/2026, de 24 de noviembre, fija con efectos desde el 1 de enero de 2027. -/
def umbralDeExcepcionDelPagoFraccionado : PuntosBasicos := 7000

/-- [LIRPF 99.7] Exceptuado reglamentariamente del pago fraccionado: al menos el umbral de los
ingresos estuvo sujeto a retención o ingreso a cuenta. -/
def exceptuadoPorRetencion (umbral tipo : PuntosBasicos) : Bool := decide (umbral ≤ tipo)

/-- [LIRPF 99.7] ¿Está obligado el contribuyente a efectuar pagos fraccionados? Solo si ejerce
actividades económicas y no está exceptuado reglamentariamente. -/
def obligadoAPracticarPagosFraccionados (ejerceActividadesEconomicas exceptuado : Bool) : Bool :=
  ejerceActividadesEconomicas && !exceptuado

example : exceptuadoPorRetencion umbralDeExcepcionDelPagoFraccionado 7000 = true := by decide
example : exceptuadoPorRetencion umbralDeExcepcionDelPagoFraccionado 6999 = false := by decide
example : obligadoAPracticarPagosFraccionados true false = true := by decide
example : obligadoAPracticarPagosFraccionados true true = false := by decide

/-- [LIRPF 99.7] Quien no ejerce actividades económicas no está obligado a pagos fraccionados, sea
cual sea la excepción reglamentaria. -/
theorem sinActividadesEconomicasNoHayPagoFraccionado (exceptuado : Bool) :
    obligadoAPracticarPagosFraccionados false exceptuado = false := by
  unfold obligadoAPracticarPagosFraccionados
  rfl

/-- [LIRPF 99.7] Pago fraccionado que corresponde a cada socio, heredero, comunero o partícipe de una
entidad en régimen de atribución de rentas, en proporción a su participación en el beneficio. -/
def pagoFraccionadoAtribuido (pagoDeLaEntidad : Centimos) (participacion : PuntosBasicos) :
    Centimos := aplicarPB pagoDeLaEntidad participacion

/-- [LIRPF 99.7] Reparto del pago fraccionado de la entidad entre sus miembros. -/
def repartoDelPagoFraccionado (pagoDeLaEntidad : Centimos) (participaciones : List PuntosBasicos) :
    List Centimos :=
  participaciones.map (fun p => pagoFraccionadoAtribuido pagoDeLaEntidad p)

example : repartoDelPagoFraccionado (euros 1000) [5000, 5000] = [euros 500, euros 500] := by decide

theorem laSumaDeDivisonesAcotada (a : Nat) (cs : List Nat) :
    (cs.map (fun c => a * c / 10000)).sum ≤ a * cs.sum / 10000 := by
  induction cs with
  | nil => simp
  | cons c rest ih =>
    rw [List.map_cons, List.sum_cons, List.sum_cons, Nat.mul_add]
    have hdos : a * c / 10000 + a * rest.sum / 10000 ≤ (a * c + a * rest.sum) / 10000 := by
      rw [Nat.le_div_iff_mul_le (by decide : 0 < 10000)]
      rw [Nat.add_mul]
      exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)
    have hle : a * c / 10000 + (rest.map (fun c => a * c / 10000)).sum ≤
        a * c / 10000 + a * rest.sum / 10000 := Nat.add_le_add_left ih _
    exact Nat.le_trans hle hdos

/-- [LIRPF 99.7] El pago fraccionado atribuido al conjunto de los miembros no excede el de la entidad
cuando las participaciones no suman más del 100 %: el reparto truncado no inventa importes. -/
theorem elRepartoNoExcedeElPagoDeLaEntidad (pago : Centimos) (participaciones : List PuntosBasicos)
    (h : participaciones.sum ≤ 10000) :
    (repartoDelPagoFraccionado pago participaciones).sum ≤ pago := by
  have h1 : (repartoDelPagoFraccionado pago participaciones).sum ≤ pago * participaciones.sum / 10000 := by
    have hdiv := laSumaDeDivisonesAcotada pago participaciones
    simpa [repartoDelPagoFraccionado, pagoFraccionadoAtribuido, aplicarPB] using hdiv
  have h2 : pago * participaciones.sum / 10000 ≤ pago := by
    have hle : pago * participaciones.sum ≤ pago * 10000 := Nat.mul_le_mul_left pago h
    have hdiv := Nat.div_le_div_right (c := 10000) hle
    rwa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] at hdiv
  exact Nat.le_trans h1 h2

/-! ### Cambio de residencia (art. 99.8) -/

/-- [LIRPF 99.8] Datos del período impositivo en que el contribuyente adquiere su condición por cambio
de residencia. -/
structure CambioDeResidencia where
  /-- Período impositivo en que se produce el cambio. -/
  anio : Nat := 0
  /-- Retenciones e ingresos a cuenta del Impuesto sobre la Renta de no Residentes practicadas en ese
  período. -/
  retencionesIRNR : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 99.8] Las retenciones e ingresos a cuenta del Impuesto sobre la Renta de no Residentes del
período del cambio tienen la consideración de pagos a cuenta de este Impuesto. -/
def pagosACuentaPorCambioDeResidencia (c : CambioDeResidencia) : Centimos := c.retencionesIRNR

example : pagosACuentaPorCambioDeResidencia { retencionesIRNR := euros 5000 } = euros 5000 := by decide

/-- [LIRPF 99.8] Circunstancias del desplazamiento a España del trabajador que todavía no es
contribuyente. -/
structure ComunicacionDeDesplazamiento where
  /-- El trabajador comunica a la Administración tributaria la circunstancia y la fecha de entrada. -/
  comunicaALaAdministracion : Bool := false
  /-- La Administración expide el documento acreditativo. -/
  laAdministracionExpideElDocumento : Bool := false
  /-- El trabajador comunica el documento al pagador de sus rendimientos del trabajo. -/
  comunicaElDocumentoAlPagador : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 99.8] El pagador practica la retención por este Impuesto y no por el de no Residentes solo
cuando se han cumplido los tres pasos del procedimiento. -/
def elPagadorRetienePorEsteImpuesto (c : ComunicacionDeDesplazamiento) : Bool :=
  c.comunicaALaAdministracion && c.laAdministracionExpideElDocumento && c.comunicaElDocumentoAlPagador

example : elPagadorRetienePorEsteImpuesto ⟨true, true, true⟩ = true := by decide
example : elPagadorRetienePorEsteImpuesto ⟨true, true, false⟩ = false := by decide

/-- [LIRPF 99.8] Sin el documento acreditativo comunicado al pagador, este sigue reteniendo por el
Impuesto sobre la Renta de no Residentes. -/
theorem sinDocumentoNoHayRetencionPorEsteImpuesto (c : ComunicacionDeDesplazamiento)
    (h : c.comunicaElDocumentoAlPagador = false) : elPagadorRetienePorEsteImpuesto c = false := by
  unfold elPagadorRetienePorEsteImpuesto
  rw [h]
  simp

/-! ### Renta satisfecha por resolución judicial o administrativa (art. 99.9) -/

/-- [LIRPF 99.9] Renta que debe satisfacerse en virtud de resolución judicial o administrativa. -/
structure RentaPorResolucion where
  /-- Cantidad íntegra que el pagador viene obligado a satisfacer. -/
  cantidadIntegraObligada : Centimos := 0
  /-- Cantidad líquida que efectivamente se entrega al perceptor. -/
  cantidadSatisfecha : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 99.9] La retención se practica sobre la cantidad íntegra que el pagador viene obligado a
satisfacer, no sobre la líquida. -/
def baseDeRetencionPorResolucion (r : RentaPorResolucion) : Centimos := r.cantidadIntegraObligada

example : baseDeRetencionPorResolucion ⟨euros 1000, euros 810⟩ = euros 1000 := by decide

/-- [LIRPF 99.9] Cuando la resolución ordena una cantidad íntegra mayor que la líquida entregada, la
base de retención es la íntegra y supera lo satisfecho. -/
theorem seRetieneSobreLaIntegraObligada (r : RentaPorResolucion)
    (h : r.cantidadSatisfecha < r.cantidadIntegraObligada) :
    r.cantidadSatisfecha < baseDeRetencionPorResolucion r := by
  unfold baseDeRetencionPorResolucion
  exact h

/-! ### Deber de comunicación al pagador (art. 99.10) -/

/-- [LIRPF 99.10] Comunicación al pagador de las circunstancias determinantes del cálculo de la
retención o del ingreso a cuenta. -/
structure ComunicacionAlPagador where
  /-- El contribuyente comunicó las circunstancias determinantes. -/
  comunicada : Bool := false
  /-- El pagador conserva la comunicación debidamente firmada. -/
  firmadaYConservada : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 99.10] [LIRPF 101.3] El pagador puede aplicar el tipo reducido que depende de circunstancias
del perceptor solo si este se las comunicó y él conserva la comunicación firmada. -/
def elPagadorPuedeAplicarElTipoQueDependeDeCircunstancias (c : ComunicacionAlPagador) : Bool :=
  c.comunicada && c.firmadaYConservada

example : elPagadorPuedeAplicarElTipoQueDependeDeCircunstancias ⟨true, true⟩ = true := by decide
example : elPagadorPuedeAplicarElTipoQueDependeDeCircunstancias ⟨true, false⟩ = false := by decide

/-- [LIRPF 99.10] Sin comunicación del contribuyente, el pagador no puede aplicar el tipo que depende
de sus circunstancias personales o de sus otros rendimientos. -/
theorem sinComunicacionNoHayTipoQueDependaDeCircunstancias (c : ComunicacionAlPagador)
    (h : c.comunicada = false) : elPagadorPuedeAplicarElTipoQueDependeDeCircunstancias c = false := by
  unfold elPagadorPuedeAplicarElTipoQueDependeDeCircunstancias
  rw [h]
  simp

/-! ### Retenciones de la Directiva 2003/48/CE (art. 99.11) -/

/-- [LIRPF 99.11] Retenciones a cuenta efectivamente practicadas en virtud del art. 11 de la Directiva
2003/48/CE: tienen la consideración de pagos a cuenta de este Impuesto. -/
def retencionesDeLaDirectivaDelAhorro (importe : Centimos) : Centimos := importe

example : retencionesDeLaDirectivaDelAhorro (euros 350) = euros 350 := by decide

/-- [LIRPF 99.11] [LIRPF 99.1] Las retenciones de la Directiva del ahorro se computan como pago a
cuenta de este Impuesto y, por tanto, como deuda tributaria del perceptor. -/
theorem lasRetencionesDeLaDirectivaSonPagoACuenta (importe : Centimos) :
    retencionesDeLaDirectivaDelAhorro importe = importe ∧
      EsDeudaTributaria .retencion := by
  exact ⟨rfl, rfl⟩

/-! ## Normas sobre pagos a cuenta de activos financieros y valores mobiliarios (art. 100) -/

/-! ### Instituciones de inversión colectiva y derechos de suscripción (art. 100.1) -/

/-- [LIRPF 100.1] Entidades obligadas a practicar retención o ingreso a cuenta en las transmisiones o
reembolsos de acciones o participaciones de instituciones de inversión colectiva. -/
inductive EntidadQueRetieneEnIIC where
  /-- Entidad gestora. -/
  | gestora
  /-- Entidad administradora. -/
  | administradora
  /-- Entidad depositaria. -/
  | depositaria
  /-- Entidad comercializadora. -/
  | comercializadora
  /-- Cualquier otra entidad encargada de las operaciones. -/
  | otraEncargada
  /-- Representante designado conforme al art. 55.7 y a la disposición adicional segunda de la
  Ley 35/2003, de 4 de noviembre, de instituciones de inversión colectiva, que actúe en nombre de la
  gestora que opere en régimen de libre prestación de servicios. -/
  | representanteDeLaGestoraEnLibrePrestacion
  deriving Repr, DecidableEq

/-- [LIRPF 100.1] Todas las entidades enumeradas están obligadas: el precepto no exceptúa ninguna. -/
def obligadaARetenerEnIIC (_ : EntidadQueRetieneEnIIC) : Bool := true

/-- [LIRPF 100.1] Entidades del apartado 1. -/
def entidadesQueRetienenEnIIC : List EntidadQueRetieneEnIIC :=
  [.gestora, .administradora, .depositaria, .comercializadora, .otraEncargada,
   .representanteDeLaGestoraEnLibrePrestacion]

example : obligadaARetenerEnIIC .representanteDeLaGestoraEnLibrePrestacion = true := by decide
example : entidadesQueRetienenEnIIC.length = 6 := by decide

/-- [LIRPF 100.1] Ninguna de las entidades del apartado 1 queda libre de la obligación de retener. -/
theorem todaEntidadDeIICRetiene (e : EntidadQueRetieneEnIIC) : obligadaARetenerEnIIC e = true := by
  cases e <;> rfl

/-- [LIRPF 100.1] Límite del pago a cuenta a cargo del transmitente de acciones o participaciones de
instituciones de inversión colectiva: el 20 % de la renta obtenida. -/
def limiteDelPagoACuentaDelTransmitente : PuntosBasicos := 2000

/-- [LIRPF 100.1] Pago a cuenta máximo a cargo del transmitente. -/
def pagoACuentaMaximoDelTransmitente (rentaObtenida : Centimos) : Centimos :=
  aplicarPB rentaObtenida limiteDelPagoACuentaDelTransmitente

example : pagoACuentaMaximoDelTransmitente (euros 1000) = euros 200 := by decide
example : pagoACuentaMaximoDelTransmitente (euros 5000) = euros 1000 := by decide

/-- [LIRPF 100.1] El pago a cuenta a cargo del transmitente se queda en el 20 % de la renta obtenida:
nunca excede ese porcentaje, porque el límite legal es exactamente el 20 %. -/
theorem elPagoACuentaDelTransmitenteSeQuedaEnElVeintePorCiento (renta : Centimos) :
    pagoACuentaMaximoDelTransmitente renta ≤ aplicarPB renta 2000 :=
  Nat.le_refl _

/-- [LIRPF 100.1] El límite del 20 % es un techo: cualquier porcentaje mayor deja igualmente el pago a
cuenta del transmitente por debajo de la renta obtenida. -/
theorem elPagoACuentaDelTransmitenteNoSuperaNingunTipoMayor (renta : Centimos)
    (tipo : PuntosBasicos) (h : 2000 ≤ tipo) :
    pagoACuentaMaximoDelTransmitente renta ≤ aplicarPB renta tipo := by
  unfold pagoACuentaMaximoDelTransmitente limiteDelPagoACuentaDelTransmitente aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left renta h)

/-- [LIRPF 100.1] Con renta positiva el pago a cuenta del transmitente no agota la renta obtenida: el
20 % deja en sus manos, al menos, el 80 % restante. -/
theorem elPagoACuentaDelTransmitenteNoAguotaLaRenta (renta : Centimos) (h : 0 < renta) :
    pagoACuentaMaximoDelTransmitente renta < renta := by
  unfold pagoACuentaMaximoDelTransmitente limiteDelPagoACuentaDelTransmitente aplicarPB
  rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 10000)]
  exact Nat.mul_lt_mul_of_pos_left (by decide : 2000 < 10000) h

/-- [LIRPF 100.1] Quién retiene en las transmisiones de derechos de suscripción: la entidad depositaria
y, en su defecto, el intermediario financiero o el fedatario público que haya intervenido. -/
inductive RetenedorDeDerechosDeSuscripcion where
  /-- La entidad depositaria. -/
  | entidadDepositaria
  /-- El intermediario financiero que haya intervenido. -/
  | intermediarioFinanciero
  /-- El fedatario público que haya intervenido. -/
  | fedatarioPublico
  deriving Repr, DecidableEq

/-- [LIRPF 100.1] Cascada del precepto: depositaria, en su defecto el intermediario financiero y, a
falta de ambos, el fedatario público. -/
def retenedorDeDerechosDeSuscripcion (hayDepositaria hayIntermediario : Bool) :
    RetenedorDeDerechosDeSuscripcion :=
  if hayDepositaria then .entidadDepositaria
  else if hayIntermediario then .intermediarioFinanciero
  else .fedatarioPublico

example : retenedorDeDerechosDeSuscripcion true true = .entidadDepositaria := by decide
example : retenedorDeDerechosDeSuscripcion false true = .intermediarioFinanciero := by decide
example : retenedorDeDerechosDeSuscripcion false false = .fedatarioPublico := by decide

/-- [LIRPF 100.1] La entidad depositaria prevalece sobre el intermediario financiero y sobre el
fedatario público. -/
theorem laDepositariaPrevalece (intermediario : Bool) :
    retenedorDeDerechosDeSuscripcion true intermediario = .entidadDepositaria := by
  unfold retenedorDeDerechosDeSuscripcion
  rfl

/-- [LIRPF 100.1] El fedatario público solo retiene cuando no hay ni depositaria ni intermediario
financiero. -/
theorem elFedatarioSoloRetieneSinDepositariaNiIntermediario
    (hayDepositaria hayIntermediario : Bool) :
    retenedorDeDerechosDeSuscripcion hayDepositaria hayIntermediario = .fedatarioPublico →
      hayDepositaria = false ∧ hayIntermediario = false := by
  intro h
  cases hayDepositaria <;> cases hayIntermediario <;>
    simp [retenedorDeDerechosDeSuscripcion] at h ⊢

/-! ### Rendimientos implícitos del capital mobiliario (art. 100.2) -/

/-- [LIRPF 100.2] Supuestos en que debe practicarse la retención sobre los rendimientos implícitos del
capital mobiliario. -/
inductive SupuestoDeRendimientoImplicito where
  /-- [LIRPF 100.2.a)] Rendimientos obtenidos en la transmisión o reembolso de activos financieros sobre
  los que reglamentariamente se hubiera establecido la obligación de retener. -/
  | activoConObligacionReglamentariaDeRetener
  /-- [LIRPF 100.2.b)] Rendimientos de transmisiones relativas a operaciones que no se documenten en
  títulos. -/
  | operacionNoDocumentadaEnTitulos
  /-- [LIRPF 100.2.b)] Rendimientos de transmisiones encargadas a una institución financiera. -/
  | transmisionEncargadaAInstitucionFinanciera
  /-- [LIRPF 100.2.c)] Casos no recogidos en los párrafos anteriores. -/
  | casosNoRecogidos
  deriving Repr, DecidableEq

/-- [LIRPF 100.2] Retenedor que corresponde en cada supuesto. -/
inductive RetenedorDeRendimientosImplicitos where
  /-- [LIRPF 100.2.a)] La entidad emisora o las instituciones financieras encargadas de la operación. -/
  | emisoraOInstitucionesFinancierasEncargadas
  /-- [LIRPF 100.2.b)] El banco, caja o entidad que actúe por cuenta del transmitente. -/
  | bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  /-- [LIRPF 100.2.c)] El fedatario público, cuya intervención es obligatoria. -/
  | fedatarioPublico
  deriving Repr, DecidableEq

/-- [LIRPF 100.2] Retenedor según el supuesto. -/
def retenedorDeRendimientosImplicitos : SupuestoDeRendimientoImplicito →
    RetenedorDeRendimientosImplicitos
  | .activoConObligacionReglamentariaDeRetener => .emisoraOInstitucionesFinancierasEncargadas
  | .operacionNoDocumentadaEnTitulos => .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  | .transmisionEncargadaAInstitucionFinanciera =>
    .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente
  | .casosNoRecogidos => .fedatarioPublico

example : retenedorDeRendimientosImplicitos .operacionNoDocumentadaEnTitulos =
    .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente := by decide
example : retenedorDeRendimientosImplicitos .casosNoRecogidos = .fedatarioPublico := by decide

/-- [LIRPF 100.2] El fedatario público solo practica la retención en los casos no recogidos en los
párrafos anteriores: en los demás hay otro retenedor. -/
theorem elFedatarioSoloIntervieneEnLosCasosNoRecogidos (s : SupuestoDeRendimientoImplicito)
    (h : retenedorDeRendimientosImplicitos s = .fedatarioPublico) : s = .casosNoRecogidos := by
  cases s <;> simp [retenedorDeRendimientosImplicitos] at h ⊢

/-- [LIRPF 100.2.c)] En los casos no recogidos «será obligatoria la intervención de fedatario público»:
la retención no puede quedar sin sujeto. -/
theorem siempreHayRetenedorDeRendimientosImplicitos (s : SupuestoDeRendimientoImplicito) :
    retenedorDeRendimientosImplicitos s = .fedatarioPublico ∨
      retenedorDeRendimientosImplicitos s = .emisoraOInstitucionesFinancierasEncargadas ∨
      retenedorDeRendimientosImplicitos s =
        .bancoCajaOEntidadQueActuaPorCuentaDelTransmitente := by
  cases s <;> decide

/-! ### Requisitos de la transmisión y depósito judicial (art. 100.3) -/

/-- [LIRPF 100.3] Datos de la enajenación o del reembolso de títulos con rendimientos implícitos sujetos
a retención. -/
structure EnajenacionDeActivoImplicito where
  /-- Se acreditó la previa adquisición con intervención de fedatarios o instituciones financieras. -/
  acreditadaLaAdquisicionPrevia : Bool := false
  /-- Se acreditó el precio al que se realizó la operación. -/
  acreditadoElPrecio : Bool := false
  /-- El emisor o la institución financiera encargada debe efectuar el reembolso al tenedor. -/
  elRetenedorDebeEfectuarElReembolso : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 100.3] Solo puede procederse a la enajenación o al reembolso acreditando la adquisición
previa y el precio. -/
def puedeEnajenarseORembolsarse (e : EnajenacionDeActivoImplicito) : Bool :=
  e.acreditadaLaAdquisicionPrevia && e.acreditadoElPrecio

/-- [LIRPF 100.3] Cuando el emisor o la institución no debe efectuar el reembolso al tenedor, debe
constituir depósito a disposición de la autoridad judicial. -/
def debeConstituirseDepositoAOrdenJudicial (e : EnajenacionDeActivoImplicito) : Bool :=
  !e.elRetenedorDebeEfectuarElReembolso

example : puedeEnajenarseORembolsarse ⟨true, true, true⟩ = true := by decide
example : puedeEnajenarseORembolsarse ⟨true, false, true⟩ = false := by decide
example : debeConstituirseDepositoAOrdenJudicial ⟨true, true, false⟩ = true := by decide
example : debeConstituirseDepositoAOrdenJudicial ⟨true, true, true⟩ = false := by decide

/-- [LIRPF 100.3] Sin acreditar la adquisición previa no cabe enajenar ni reembolsar. -/
theorem sinAcreditacionPreviaNoHayEnajenacion (e : EnajenacionDeActivoImplicito)
    (h : e.acreditadaLaAdquisicionPrevia = false) : puedeEnajenarseORembolsarse e = false := by
  unfold puedeEnajenarseORembolsarse
  rw [h]
  simp

/-- [LIRPF 100.3] Sin acreditar el precio no cabe enajenar ni reembolsar. -/
theorem sinPrecioAcreditadoNoHayEnajenacion (e : EnajenacionDeActivoImplicito)
    (h : e.acreditadoElPrecio = false) : puedeEnajenarseORembolsarse e = false := by
  unfold puedeEnajenarseORembolsarse
  rw [h]
  simp

/-- [LIRPF 100.3] Si el retenedor no debe reembolsar al tenedor, la cantidad se deposita a disposición
de la autoridad judicial. -/
theorem sinReembolsoAlTenedorHayDepositoJudicial (e : EnajenacionDeActivoImplicito)
    (h : e.elRetenedorDebeEfectuarElReembolso = false) :
    debeConstituirseDepositoAOrdenJudicial e = true := by
  unfold debeConstituirseDepositoAOrdenJudicial
  rw [h]
  rfl

/-! ### Deber de información sobre activos financieros (art. 100.4) -/

/-- [LIRPF 100.4] Sujetos con deber de comunicar a la Administración tributaria las operaciones sobre
efectos públicos, valores y otros activos financieros. -/
inductive SujetoConDeberDeInformacion where
  /-- Fedatarios públicos que intervengan o medien en las operaciones. -/
  | fedatarioPublico
  /-- Entidades y establecimientos financieros de crédito. -/
  | entidadDeCredito
  /-- Sociedades y agencias de valores. -/
  | sociedadOagenciaDeValores
  /-- Demás intermediarios financieros. -/
  | otroIntermediarioFinanciero
  /-- Cualquier persona física o jurídica que se dedique con habitualidad a la intermediación y
  colocación de efectos públicos, valores u otros títulos. -/
  | personaQueIntermediaConHabitualidad
  /-- Sociedades gestoras de instituciones de inversión colectiva. -/
  | gestoraDeIIC
  /-- Entidades comercializadoras de instituciones de inversión colectiva. -/
  | comercializadoraDeIIC
  deriving Repr, DecidableEq

/-- [LIRPF 100.4] Todos los sujetos enumerados tienen el deber de información. -/
def tieneDeberDeInformacion (_ : SujetoConDeberDeInformacion) : Bool := true

/-- [LIRPF 100.4] Ninguno de los sujetos del apartado queda libre del deber de información: el precepto
no exceptúa a ninguno. -/
theorem todosLosSujetosDelApartadoCuatroTienenDeberDeInformacion
    (s : SujetoConDeberDeInformacion) : tieneDeberDeInformacion s = true := by
  cases s <;> rfl

/-- [LIRPF 100.4] Contenido de la relación nominal de sujetos intervinientes. -/
structure RelacionNominal where
  /-- Domicilio de los sujetos intervinientes. -/
  domicilio : Bool := false
  /-- Número de identificación fiscal de los sujetos intervinientes. -/
  numeroDeIdentificacionFiscal : Bool := false
  /-- Clase y número de los efectos públicos, valores, títulos y activos. -/
  claseYnumeroDelActivo : Bool := false
  /-- Precio de la operación. -/
  precio : Bool := false
  /-- Fecha de la operación. -/
  fecha : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 100.4] La relación nominal cumple el precepto solo si contiene los cinco datos exigidos. -/
def relacionNominalCompleta (r : RelacionNominal) : Bool :=
  r.domicilio && r.numeroDeIdentificacionFiscal && r.claseYnumeroDelActivo && r.precio && r.fecha

example : relacionNominalCompleta ⟨true, true, true, true, true⟩ = true := by decide
example : relacionNominalCompleta ⟨true, true, true, true, false⟩ = false := by decide

/-- [LIRPF 100.4] Una relación nominal a la que le falta cualquiera de los cinco datos del precepto no
cumple el deber de información. -/
theorem laRelacionIncompletaNoCumple (r : RelacionNominal)
    (h : r.domicilio = false ∨ r.numeroDeIdentificacionFiscal = false ∨
      r.claseYnumeroDelActivo = false ∨ r.precio = false ∨ r.fecha = false) :
    relacionNominalCompleta r = false := by
  unfold relacionNominalCompleta
  rcases h with h | h | h | h | h <;> rw [h] <;> simp

/-- [LIRPF 100.4] ¿Basta la presentación de la relación de perceptores ajustada al modelo oficial del
resumen anual de retenciones para tener por cumplido el deber de información de este apartado? Solo
respecto de las operaciones sometidas a retención: el precepto no extiende esa equivalencia a las demás. -/
def bastaElResumenAnualDeRetenciones (operacionSometidaARetencion
    presentadaLaRelacionDePerceptores : Bool) : Bool :=
  operacionSometidaARetencion && presentadaLaRelacionDePerceptores

example : bastaElResumenAnualDeRetenciones true true = true := by decide
example : bastaElResumenAnualDeRetenciones true false = false := by decide
example : bastaElResumenAnualDeRetenciones false true = false := by decide

/-- [LIRPF 100.4] En las operaciones sometidas a retención, presentar la relación de perceptores del
resumen anual basta para entender cumplido el deber de información. -/
theorem elResumenAnualBastaEnLasOperacionesConRetencion :
    bastaElResumenAnualDeRetenciones true true = true := by decide

/-- [LIRPF 100.4] Sin la relación de perceptores el resumen anual no basta, aunque la operación esté
sometida a retención. -/
theorem sinRelacionDePerceptoresNoBastaElResumenAnual :
    bastaElResumenAnualDeRetenciones true false = false := by decide

/-- [LIRPF 100.4] La equivalencia del último párrafo solo alcanza a las operaciones sometidas a
retención: fuera de ellas el resumen anual no es el modo de cumplir el deber de información. -/
theorem elResumenAnualNoCubreLasOperacionesSinRetencion :
    bastaElResumenAnualDeRetenciones false true = false := by decide

/-! ### Certificados de metales y objetos preciosos (art. 100.5) -/

/-- [LIRPF 100.5] Objetos cuya emisión de certificados, resguardos o documentos representativos debe
comunicarse. -/
inductive ObjetoValioso where
  /-- Metales u objetos preciosos. -/
  | metalesUObjetosPreciosos
  /-- Timbres de valor filatélico. -/
  | timbresDeValorFilatelico
  /-- Piezas de valor numismático. -/
  | piezasDeValorNumismatico
  deriving Repr, DecidableEq

/-- [LIRPF 100.5] Emisión de certificados, resguardos o documentos representativos de la adquisición de
estos objetos. -/
structure EmisionDeCertificado where
  /-- Objeto a que se refiere el documento. -/
  objeto : ObjetoValioso := .metalesUObjetosPreciosos
  /-- El emisor se dedica con habitualidad a la promoción de la inversión en esos valores. -/
  emisorSeDedicaConHabitualidadALaPromocion : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 100.5] Debe comunicarse la emisión a la Administración tributaria cuando el emisor se dedica
con habitualidad a la promoción de la inversión en esos valores. -/
def hayDeberDeComunicarLaEmision (e : EmisionDeCertificado) : Bool :=
  e.emisorSeDedicaConHabitualidadALaPromocion

example : hayDeberDeComunicarLaEmision ⟨.timbresDeValorFilatelico, true⟩ = true := by decide
example : hayDeberDeComunicarLaEmision ⟨.piezasDeValorNumismatico, false⟩ = false := by decide

/-- [LIRPF 100.5] Quien emite los certificados sin dedicarse con habitualidad a la promoción de la
inversión no está sujeto al deber de comunicación. -/
theorem sinHabitualidadNoHayDeberDeComunicar (e : EmisionDeCertificado)
    (h : e.emisorSeDedicaConHabitualidadALaPromocion = false) :
    hayDeberDeComunicarLaEmision e = false := by
  unfold hayDeberDeComunicarLaEmision
  exact h

/-- [LIRPF 100.5] La regla de los apartados 2 y 3 se aplica a los activos financieros de rendimiento
explícito cuando el reglamento establezca la obligación de retener o de ingresar a cuenta. -/
def seAplicaLaReglaDeImplicitos (rendimientoExplicito conObligacionReglamentaria : Bool) : Bool :=
  !rendimientoExplicito || conObligacionReglamentaria

example : seAplicaLaReglaDeImplicitos true true = true := by decide
example : seAplicaLaReglaDeImplicitos true false = false := by decide
example : seAplicaLaReglaDeImplicitos false false = true := by decide

/-! ## Importe de los pagos a cuenta (art. 101) -/

/-! ### Reducción del 60 % de Ceuta y Melilla (art. 101) -/

/-- [LIRPF 101] [LIRPF 101.1] [LIRPF 101.2] [LIRPF 101.3] [LIRPF 101.4] [LIRPF 101.5]
[LIRPF 101.8] [LIRPF 101.11] Aplica la reducción del 60 % de Ceuta y Melilla al tipo de retención o
ingreso a cuenta: solo si el apartado del artículo que fija el tipo la prevé y si el rendimiento tiene
derecho a la deducción del art. 68.4. -/
def tipoConReduccionDeCeutaYMelilla (c : Criterios) (laPreveElApartado derechoALaDeduccion : Bool)
    (tipo : PuntosBasicos) : PuntosBasicos :=
  if c.reduccionCeutaYMelillaSoloEnLosApartadosQueLaPrevén && !laPreveElApartado then tipo
  else if derechoALaDeduccion then reducirSesentaPorCiento tipo else tipo

example : tipoConReduccionDeCeutaYMelilla {} true true 1900 = 760 := by decide
example : tipoConReduccionDeCeutaYMelilla {} true false 1900 = 1900 := by decide
example : tipoConReduccionDeCeutaYMelilla {} false true 1900 = 1900 := by decide
example : tipoConReduccionDeCeutaYMelilla { reduccionCeutaYMelillaSoloEnLosApartadosQueLaPrevén := false }
    false true 1900 = 760 := by decide
example : tipoConReduccionDeCeutaYMelilla {} true true 3500 = 1400 := by decide
example : tipoConReduccionDeCeutaYMelilla {} true true 700 = 280 := by decide

/-- [LIRPF 101] La reducción de Ceuta y Melilla nunca aumenta el tipo: en el peor caso lo deja igual. -/
theorem laReduccionDeCeutaYMelillaNuncaAumentaElTipo (c : Criterios) (laPreve derecho : Bool)
    (tipo : PuntosBasicos) : tipoConReduccionDeCeutaYMelilla c laPreve derecho tipo ≤ tipo := by
  unfold tipoConReduccionDeCeutaYMelilla
  split
  · exact Nat.le_refl _
  · split
    · exact laReduccionSesentaNoAumentaElTipo tipo
    · exact Nat.le_refl _

/-- [LIRPF 101] Sin derecho a la deducción del art. 68.4 no hay reducción, en ningún apartado del
artículo 101. -/
theorem sinDerechoALaDeduccionNoHayReduccion (c : Criterios) (laPreve : Bool)
    (tipo : PuntosBasicos) : tipoConReduccionDeCeutaYMelilla c laPreve false tipo = tipo := by
  unfold tipoConReduccionDeCeutaYMelilla
  split <;> simp

/-! ### Escala de retención del trabajo (art. 101.1) -/

/-- [LIRPF 101.1] Escala para calcular el tipo de retención e ingreso a cuenta sobre rendimientos del
trabajo, con las cuotas de retención acumuladas del texto. -/
def escalaDeRetencion : List TramoEscala :=
  [ { hasta := 0, cuotaPrevia := 0, tipoPB := 1900 },
    { hasta := euros 12450, cuotaPrevia := 236550, tipoPB := 2400 },
    { hasta := euros 20200, cuotaPrevia := 422550, tipoPB := 3000 },
    { hasta := euros 35200, cuotaPrevia := 872550, tipoPB := 3700 },
    { hasta := euros 60000, cuotaPrevia := 1790150, tipoPB := 4500 },
    { hasta := euros 300000, cuotaPrevia := 12590150, tipoPB := 4700 } ]

/-- [LIRPF 101.1] Cuota de retención que corresponde a una base para calcular el tipo de retención. -/
def cuotaDeRetencion (base : Centimos) : Centimos := aplicarEscala escalaDeRetencion base

example : cuotaDeRetencion 0 = 0 := by decide
example : cuotaDeRetencion (euros 12450) = eurosC 2365 50 := by decide
example : cuotaDeRetencion (euros 20200) = eurosC 4225 50 := by decide
example : cuotaDeRetencion (euros 35200) = eurosC 8725 50 := by decide
example : cuotaDeRetencion (euros 60000) = eurosC 17901 50 := by decide
example : cuotaDeRetencion (euros 300000) = eurosC 125901 50 := by decide
example : cuotaDeRetencion (euros 400000) = eurosC 172901 50 := by decide
example : cuotaDeRetencion (euros 10000) = euros 1900 := by decide
example : cuotaDeRetencion (euros 20000) = eurosC 4177 50 := by decide

/-- [LIRPF 101.1] Datos del procedimiento reglamentario para fijar el tipo de retención sobre
rendimientos del trabajo. -/
structure DatosDelTipoDeRetencion where
  /-- Base para calcular el tipo de retención. -/
  base : Centimos := 0
  /-- Retribuciones variables previsibles. -/
  retribucionesVariablesPrevisibles : Centimos := 0
  /-- Circunstancias personales y familiares tenidas en cuenta. -/
  circunstanciasPersonalesYFamiliares : Bool := false
  /-- Rentas del cónyuge tenidas en cuenta. -/
  rentasDelConyuge : Centimos := 0
  /-- Reducciones y deducciones tenidas en cuenta. -/
  reduccionesYDeducciones : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 101.1] Base para calcular el tipo de retención cuando el procedimiento reglamentario tiene en
cuenta las retribuciones variables previsibles. -/
def baseConVariablesPrevisibles (d : DatosDelTipoDeRetencion) (incluirVariables : Bool) : Centimos :=
  if incluirVariables then d.base + d.retribucionesVariablesPrevisibles else d.base

example : baseConVariablesPrevisibles ⟨euros 10000, euros 2000, false, 0, 0⟩ true = euros 12000 := by decide
example : baseConVariablesPrevisibles ⟨euros 10000, euros 2000, false, 0, 0⟩ false = euros 10000 := by decide

/-- [LIRPF 101.1] Tener en cuenta las retribuciones variables previsibles nunca rebaja la base para
calcular el tipo de retención: la suma no puede ser menor que la base sin ellas. -/
theorem lasVariablesPrevisiblesNoRebajanLaBase (d : DatosDelTipoDeRetencion)
    (incluir : Bool) : d.base ≤ baseConVariablesPrevisibles d incluir := by
  unfold baseConVariablesPrevisibles
  split
  · exact Nat.le_add_right _ _
  · exact Nat.le_refl _

/-- [LIRPF 101.1] Retribuciones variables previsibles: se presume, como mínimo, las obtenidas en el
año anterior, salvo que se acredite objetivamente un importe inferior. -/
def retribucionesVariablesPrevisibles (anioAnterior : Centimos) (acreditadoUnImporteInferior : Bool)
    (importeAcreditado : Centimos) : Centimos :=
  if acreditadoUnImporteInferior then importeAcreditado else anioAnterior

example : retribucionesVariablesPrevisibles (euros 3000) false (euros 1000) = euros 3000 := by decide
example : retribucionesVariablesPrevisibles (euros 3000) true (euros 1000) = euros 1000 := by decide

/-- [LIRPF 101.1] Sin prueba objetiva de un importe inferior, se presume como retribución variable
previsible la del año anterior. -/
theorem laPresuncionDeVariablesEsLaDelAnioAnterior (anioAnterior importe : Centimos) :
    retribucionesVariablesPrevisibles anioAnterior false importe = anioAnterior := by
  unfold retribucionesVariablesPrevisibles
  rfl

/-- [LIRPF 101.1] La presunción del año anterior actúa como mínimo: el importe acreditado nunca puede
ser superior al del año anterior. -/
theorem laPresuncionEsUnMinimo (anioAnterior importe : Centimos) (h : importe ≤ anioAnterior) :
    retribucionesVariablesPrevisibles anioAnterior true importe ≤ anioAnterior := by
  unfold retribucionesVariablesPrevisibles
  rw [ite_eq_left rfl]
  exact h

/-! ### Rendimientos de administradores (art. 101.2) -/

/-- [LIRPF 101.2] Retención sobre rendimientos del trabajo percibidos por la condición de
administradores y miembros de los consejos de administración, de las juntas que hagan sus veces y demás
miembros de otros órganos representativos: 35 %, y 19 % cuando la entidad tenga un importe neto de la
cifra de negocios inferior a 100.000 euros.

Interpretación: el precepto no dice de qué período se toma la cifra de negocios; el Reglamento la
refiere al último período impositivo finalizado con anterioridad al pago de los rendimientos.
Caso: un consejero cobra en marzo de 2026 de una sociedad cuyo ejercicio 2025 cerró con 90.000 euros de
cifra de negocios pero que en 2024 facturó 300.000: se retiene el 19 % porque el período a considerar
es el último cerrado, no el anterior.
Fuente: art. 80.1.3.º RIRPF (BOE-A-2007-6820): el 19 % se aplica «cuando los rendimientos procedan de
entidades cuyo importe neto de la cifra de negocios del último período impositivo finalizado con
anterioridad al pago de los rendimientos sea inferior a 100.000 euros». -/
def retencionDeAdministradores (cifraDeNegocios : Centimos) : PuntosBasicos :=
  if cifraDeNegocios < euros 100000 then 1900 else 3500

example : retencionDeAdministradores (euros 99999) = 1900 := by decide
example : retencionDeAdministradores (euros 100000) = 3500 := by decide
example : retencionDeAdministradores (euros 500000) = 3500 := by decide
example : retencionDeAdministradores 0 = 1900 := by decide

/-- [LIRPF 101.2] El tipo del 19 % exige una cifra de negocios estrictamente inferior a 100.000 euros:
con 100.000 euros ya se retiene el 35 %. -/
theorem conCienMilEurosYaSeRetieneElTreintaYCincoPorCiento :
    retencionDeAdministradores (euros 100000) = 3500 := by decide

/-! ### Cursos, conferencias y obras literarias, artísticas o científicas (art. 101.3) -/

/-- [LIRPF 101.3] Retención sobre rendimientos del trabajo derivados de impartir cursos, conferencias,
coloquios, seminarios y similares: 15 %. -/
def retencionDeCursosYConferencias : PuntosBasicos := 1500

/-- [LIRPF 101.3] Retención sobre rendimientos del trabajo derivados de la elaboración de obras
literarias, artísticas o científicas cuando se cede el derecho a su explotación: 15 %, y 7 % si el
volumen del ejercicio anterior es inferior a 15.000 euros, representa más del 75 % de la suma de los
rendimientos íntegros de actividades económicas y del trabajo y el contribuyente lo comunica al
pagador. -/
def retencionDeObras (volumenAnioAnterior sumaRendimientosIntegros : Centimos)
    (comunicadaAlPagador : Bool) : PuntosBasicos :=
  if comunicadaAlPagador && decide (volumenAnioAnterior < euros 15000) &&
      superaElSetentaYCincoPorCiento volumenAnioAnterior sumaRendimientosIntegros then 700
  else 1500

example : retencionDeObras (euros 10000) (euros 12000) true = 700 := by decide
example : retencionDeObras (euros 10000) (euros 12000) false = 1500 := by decide
example : retencionDeObras (euros 15000) (euros 16000) true = 1500 := by decide
example : retencionDeObras (euros 9000) (euros 12000) true = 1500 := by decide
example : retencionDeObras (euros 9001) (euros 12000) true = 700 := by decide
example : retencionDeObras (euros 14999) (euros 19998) true = 700 := by decide
example : retencionDeObras (euros 14999) (euros 20000) true = 1500 := by decide

/-- [LIRPF 101.1] Clase de atraso a efectos del tipo de retención e ingreso a cuenta. -/
inductive ClaseDeAtraso where
  /-- Atrasos que corresponda imputar a ejercicios anteriores y que no son de administradores ni de
  obras o cursos. -/
  | deRendimientosOrdinarios
  /-- [LIRPF 101.1] Atrasos a los que resulta de aplicación el tipo del apartado 2. -/
  | deAdministradores (cifraDeNegocios : Centimos)
  /-- [LIRPF 101.1] Atrasos a los que resulta de aplicación el tipo del apartado 3. -/
  | deCursosYConferencias
  /-- [LIRPF 101.1] Atrasos de obras literarias, artísticas o científicas con los datos del apartado 3. -/
  | deObras (volumenAnioAnterior sumaRendimientosIntegros : Centimos) (comunicada : Bool)
  deriving Repr, DecidableEq

/-- [LIRPF 101.1] El tipo de los atrasos es el 15 %, salvo que resulte de aplicación el de los
apartados 2 o 3: los atrasos de administradores van al 35 % o al 19 % y los de obras o cursos al tipo
del apartado 3. -/
def retencionDeAtrasos : ClaseDeAtraso → PuntosBasicos
  | .deRendimientosOrdinarios => 1500
  | .deAdministradores cifra => retencionDeAdministradores cifra
  | .deCursosYConferencias => 1500
  | .deObras volumen suma comunicada => retencionDeObras volumen suma comunicada

example : retencionDeAtrasos .deRendimientosOrdinarios = 1500 := by decide
example : retencionDeAtrasos (.deAdministradores (euros 50000)) = 1900 := by decide
example : retencionDeAtrasos (.deAdministradores (euros 500000)) = 3500 := by decide

/-- [LIRPF 101.1] [LIRPF 101.2] Los atrasos de administradores no se retienen al 15 %: se les aplica
el tipo del apartado 2, que es el 19 % o el 35 % según la cifra de negocios, y en ningún caso el 15 %. -/
theorem losAtrasosDeAdministradoresNoVanAlQuincePorCiento (cifra : Centimos) :
    retencionDeAtrasos (.deAdministradores cifra) ≠ 1500 := by
  unfold retencionDeAtrasos
  dsimp only
  unfold retencionDeAdministradores
  split <;> decide


/-- [LIRPF 101.3] El 7 % solo alcanza a las obras literarias, artísticas o científicas: los cursos,
conferencias, coloquios y seminarios se retienen siempre al 15 %, aunque concurran el volumen y el
porcentaje del párrafo segundo. -/
theorem elSietePorCientoNoAlcanzaALosCursosYConferencias :
    retencionDeCursosYConferencias = 1500 ∧
      retencionDeObras (euros 1000) (euros 1000) true = 700 := by
  decide

/-- [LIRPF 101.3] Sin comunicación al pagador no se aplica el 7 %: el tipo es el 15 %. -/
theorem sinComunicacionAlPagadorElTipoDeLasObrasEsElQuincePorCiento
    (volumen suma : Centimos) : retencionDeObras volumen suma false = 1500 := by
  unfold retencionDeObras
  rfl

/-- [LIRPF 101.3] El 7 % de las obras literarias, artísticas o científicas exige un volumen inferior a
15.000 euros: a partir de esa cifra el tipo es el 15 %. -/
theorem aPartirDeQuinceMilEurosElTipoDeLasObrasEsElQuincePorCiento
    (volumen suma : Centimos) (comunicada : Bool) (h : euros 15000 ≤ volumen) :
    retencionDeObras volumen suma comunicada = 1500 := by
  unfold retencionDeObras
  have hlt : decide (volumen < euros 15000) = false :=
    decide_eq_false_iff_not.mpr (Nat.not_lt.mpr h)
  rw [hlt]
  simp

/-- [LIRPF 101.3] Con el 75 % o menos de la suma de rendimientos no se aplica el 7 %: el tipo es el
15 %, aunque el volumen sea inferior a 15.000 euros. -/
theorem conElSetentaYCincoPorCientoOMenosElTipoDeLasObrasEsElQuincePorCiento
    (volumen suma : Centimos) (comunicada : Bool) (h : 100 * volumen ≤ 75 * suma) :
    retencionDeObras volumen suma comunicada = 1500 := by
  unfold retencionDeObras superaElSetentaYCincoPorCiento
  have hsup : decide (100 * volumen > 75 * suma) = false :=
    decide_eq_false_iff_not.mpr (Nat.not_lt.mpr h)
  rw [hsup]
  simp

/-! ### Rendimientos del capital mobiliario (art. 101.4) -/

/-- [LIRPF 101.4] Retención sobre rendimientos del capital mobiliario: 19 %. -/
def retencionDelCapitalMobiliario : PuntosBasicos := 1900

/-- [LIRPF 101.4] Retención sobre rendimientos del capital mobiliario procedentes de la propiedad
intelectual cuando el contribuyente no es el autor: 15 %. -/
def retencionDePropiedadIntelectualNoAutor : PuntosBasicos := 1500

example : retencionDelCapitalMobiliario = 1900 := by decide
example : retencionDePropiedadIntelectualNoAutor = 1500 := by decide

/-- [LIRPF 101.4] Los rendimientos del capital mobiliario procedentes de la propiedad intelectual se
retienen al 15 % cuando el contribuyente no es el autor y al 19 % en los demás casos. -/
def tipoDeLaPropiedadIntelectualDelCapitalMobiliario (esElAutor : Bool) : PuntosBasicos :=
  if esElAutor then retencionDelCapitalMobiliario else retencionDePropiedadIntelectualNoAutor

example : tipoDeLaPropiedadIntelectualDelCapitalMobiliario false = 1500 := by decide
example : tipoDeLaPropiedadIntelectualDelCapitalMobiliario true = 1900 := by decide

/-- [LIRPF 101.4] [LIRPF 68.4.3.º.h)] Tipo de retención sobre los rendimientos del capital mobiliario con
la reducción del 60 % de Ceuta y Melilla: el precepto la limita a los rendimientos que tengan derecho a
la deducción del art. 68.4 «procedentes de las sociedades a que se refiere la letra h) del número 3.º del
citado artículo», es decir, de sociedades que operen efectiva y materialmente en Ceuta o Melilla y cuyas
rentas hayan gozado de la bonificación del art. 33 del texto refundido de la Ley del Impuesto sobre
Sociedades. El origen del rendimiento es, por tanto, un requisito autónomo del derecho a la deducción: se
recibe en el dato `procedeDeSociedadDelArt6843h`.

Simplificación: las condiciones de la letra h) del art. 68.4.3.º —domicilio y objeto social exclusivo en
Ceuta o Melilla, o tres años de operación efectiva y material con rentas bonificadas— se reciben como un
solo dato y no se comprueban dentro de este módulo, que formaliza el tipo de retención y no la deducción.
Caso: un dividendo con derecho a la deducción del art. 68.4 procedente de una sociedad domiciliada en
Ceuta se retiene al 7,6 %; el mismo dividendo, con idéntico derecho a la deducción por otras rentas, de
una sociedad que no opera en Ceuta ni Melilla se retiene al 19 %, porque la letra h) no lo ampara.
Fuente: art. 101.4, párrafo segundo, LIRPF (BOE-A-2006-20764): «Este porcentaje se reducirá en un 60 por
ciento cuando se trate de rendimientos que tengan derecho a la deducción en la cuota prevista en el
artículo 68.4 de esta Ley procedentes de las sociedades a que se refiere la letra h) del número 3.º del
citado artículo»; art. 68.4.3.º.h) LIRPF para el supuesto de la letra. -/
def tipoDelCapitalMobiliario (c : Criterios) (procedeDeSociedadDelArt6843h derechoALaDeduccion : Bool)
    (esElAutor : Bool) : PuntosBasicos :=
  tipoConReduccionDeCeutaYMelilla c true (procedeDeSociedadDelArt6843h && derechoALaDeduccion)
    (tipoDeLaPropiedadIntelectualDelCapitalMobiliario esElAutor)

example : tipoDelCapitalMobiliario {} true true true = 760 := by decide
example : tipoDelCapitalMobiliario {} true true false = 600 := by decide
example : tipoDelCapitalMobiliario {} false true true = 1900 := by decide
example : tipoDelCapitalMobiliario {} true false true = 1900 := by decide

/-- [LIRPF 101.4] [LIRPF 68.4.3.º.h)] Un rendimiento del capital mobiliario que no procede de las
sociedades de la letra h) del art. 68.4.3.º no se reduce, aunque el contribuyente tenga derecho a la
deducción del art. 68.4 por otras rentas. -/
theorem elCapitalMobiliarioSinSociedadDelArt6843hNoSeReduce (c : Criterios)
    (derecho esElAutor : Bool) :
    tipoDelCapitalMobiliario c false derecho esElAutor =
      tipoDeLaPropiedadIntelectualDelCapitalMobiliario esElAutor := by
  simp [tipoDelCapitalMobiliario, tipoConReduccionDeCeutaYMelilla]

/-- [LIRPF 101.4] La reducción del capital mobiliario exige a la vez el derecho a la deducción del
art. 68.4 y la procedencia de las sociedades de la letra h): sin el primero tampoco hay reducción. -/
theorem elCapitalMobiliarioSinDerechoALaDeduccionNoSeReduce (c : Criterios)
    (procede esElAutor : Bool) :
    tipoDelCapitalMobiliario c procede false esElAutor =
      tipoDeLaPropiedadIntelectualDelCapitalMobiliario esElAutor := by
  simp [tipoDelCapitalMobiliario, tipoConReduccionDeCeutaYMelilla]

/-! ### Rendimientos de actividades económicas (art. 101.5) -/

/-- [LIRPF 101.5.a)] [RIRPF 95.1] Supuestos del párrafo cuarto del art. 95.1 RIRPF, letras a), b) y c),
a los que se aplica el 7 % sin umbral alguno de volumen ni de porcentaje de rendimientos.

El volumen del ejercicio anterior acompaña al supuesto en `SupuestoProfesional.sinUmbral` para dejar
constancia de que se recibe y no condiciona el tipo: es el dato que la letra d) sí exige comprobar a los
demás supuestos del 7 %.
Caso: un recaudador municipal con 40.000 euros de rendimientos íntegros el año anterior va al 7 %, y un
artista con esos mismos 40.000 euros, al 15 %.
Fuente: art. 95.1, párrafo cuarto, RIRPF (BOE-A-2007-6820): «El tipo de retención será del 7 por ciento
en el caso de rendimientos satisfechos a: a) Recaudadores municipales. b) Mediadores de seguros que
utilicen los servicios de auxiliares externos. c) Delegados comerciales de la Sociedad Estatal Loterías
y Apuestas del Estado.», sin condición alguna en estas tres letras. -/
inductive SupuestoDelSieteSinUmbral where
  /-- [RIRPF 95.1.a)] Recaudadores municipales. -/
  | recaudadorMunicipal
  /-- [RIRPF 95.1.b)] Mediadores de seguros que utilicen los servicios de auxiliares externos. -/
  | mediadorDeSegurosConAuxiliaresExternos
  /-- [RIRPF 95.1.c)] Delegados comerciales de la Sociedad Estatal Loterías y Apuestas del Estado. -/
  | delegadoComercialDeLoteriasYApuestasDelEstado
  deriving Repr, DecidableEq

/-- [LIRPF 101.5.a)] Supuestos del 7 % sobre rendimientos de actividades profesionales a que remite la
Ley cuando ordena aplicarlo a los «rendimientos de actividades profesionales que se establezcan
reglamentariamente».

Interpretación: la Ley no enumera los supuestos del 7 %; el Reglamento los fija en el art. 95.1 y son el
inicio de actividad —párrafo segundo—, los de las letras a), b) y c) del párrafo cuarto, que no llevan
umbral, y el de la letra d) —determinadas actividades artísticas y técnicas—, que solo lo obtiene con
menos de 15.000 euros de volumen y más del 75 % de la suma de rendimientos. La comunicación al pagador
que el Reglamento exige en el párrafo tercero y en la letra d) se recibe en el dato
`comunicadaAlPagador`, con valor por defecto `true`: sin ella el tipo es el 15 %.
Caso: un arquitecto que inicia la actividad en 2026 y no la ejerció en 2025 soporta el 7 % en 2026,
2027 y 2028; su cliente de 2029 ya le retiene el 15 %.
Fuente: art. 95.1 RIRPF (BOE-A-2007-6820): «en el caso de contribuyentes que inicien el ejercicio de
actividades profesionales, el tipo de retención será del 7 por ciento en el período impositivo de inicio
de actividades y en los dos siguientes»; «Para la aplicación del tipo de retención previsto en el
párrafo anterior, los contribuyentes deberán comunicar al pagador de los rendimientos la concurrencia de
dicha circunstancia»; y, en la letra d), «siempre que, en cualquiera de los supuestos previstos en esta
letra, el volumen de rendimientos íntegros del conjunto de tales actividades correspondiente al ejercicio
inmediato anterior sea inferior a 15.000 euros y represente más del 75 por ciento de la suma de los
rendimientos íntegros de actividades económicas y del trabajo obtenidos por el contribuyente en dicho
ejercicio». -/
inductive SupuestoProfesional where
  /-- Supuesto general del art. 101.5.a): 15 %. -/
  | general
  /-- [RIRPF 95.1] Inicio de la actividad profesional: 7 % en el período de inicio y en los dos
  siguientes, siempre que no se hubiera ejercido actividad profesional alguna el año anterior y el
  contribuyente comunique la circunstancia al pagador. -/
  | inicioDeActividad (anioDesdeElInicio : Nat) (ejercioLaActividadElAnioAnterior : Bool)
      (comunicadaAlPagador : Bool := true)
  /-- [RIRPF 95.1.a)] [RIRPF 95.1.b)] [RIRPF 95.1.c)] Rendimientos satisfechos a recaudadores
  municipales, mediadores de seguros con auxiliares externos o delegados comerciales de Loterías y
  Apuestas del Estado: 7 % sin umbral. El volumen del ejercicio anterior se aporta como dato y no
  condiciona el tipo. -/
  | sinUmbral (supuesto : SupuestoDelSieteSinUmbral) (volumenAnioAnterior : Centimos)
  /-- [RIRPF 95.1.d)] Actividades artísticas y técnicas de la letra d): 7 % solo por debajo de 15.000
  euros de volumen, con más del 75 % de la suma de rendimientos y con la circunstancia comunicada al
  pagador. -/
  | artistasYTecnicos (volumenAnioAnterior sumaRendimientosIntegros : Centimos)
      (comunicadaAlPagador : Bool := true)
  /-- [LIRPF 101.5.a)] Supuesto que el reglamento establezca con el tipo del 7 % sin las condiciones
  anteriores. -/
  | supuestoReglamentarioDelSiete
  deriving Repr, DecidableEq

/-- [LIRPF 101.5.a)] Retención sobre rendimientos de actividades profesionales: 15 % con carácter
general y 7 % en los supuestos reglamentarios reseñados en `SupuestoProfesional`. El 7 % de las letras
a), b) y c) del art. 95.1 RIRPF no depende del volumen ni de la suma de rendimientos; el de la letra d)
y el del inicio de actividad exigen, además, la comunicación al pagador. -/
def retencionDeActividadesProfesionales : SupuestoProfesional → PuntosBasicos
  | .general => 1500
  | .inicioDeActividad anio ejercioElAnioAnterior comunicadaAlPagador =>
    if comunicadaAlPagador && decide (anio ≤ 2) && !ejercioElAnioAnterior then 700 else 1500
  | .sinUmbral _ _ => 700
  | .artistasYTecnicos volumen suma comunicadaAlPagador =>
    if comunicadaAlPagador && decide (volumen < euros 15000) &&
        superaElSetentaYCincoPorCiento volumen suma then 700 else 1500
  | .supuestoReglamentarioDelSiete => 700

example : retencionDeActividadesProfesionales .general = 1500 := by decide
example : retencionDeActividadesProfesionales (.inicioDeActividad 0 false) = 700 := by decide
example : retencionDeActividadesProfesionales (.inicioDeActividad 2 false) = 700 := by decide
example : retencionDeActividadesProfesionales (.inicioDeActividad 3 false) = 1500 := by decide
example : retencionDeActividadesProfesionales (.inicioDeActividad 0 true) = 1500 := by decide
example : retencionDeActividadesProfesionales (.artistasYTecnicos (euros 10000) (euros 12000)) =
    700 := by decide
example : retencionDeActividadesProfesionales (.artistasYTecnicos (euros 20000) (euros 22000)) =
    1500 := by decide
example : retencionDeActividadesProfesionales (.sinUmbral .recaudadorMunicipal (euros 40000)) =
    700 := by decide
example : retencionDeActividadesProfesionales
    (.sinUmbral .mediadorDeSegurosConAuxiliaresExternos (euros 90000)) = 700 := by decide
example : retencionDeActividadesProfesionales (.artistasYTecnicos (euros 40000) (euros 50000)) =
    1500 := by decide
example : retencionDeActividadesProfesionales (.inicioDeActividad 0 false false) = 1500 := by decide
example : retencionDeActividadesProfesionales (.artistasYTecnicos (euros 10000) (euros 12000) false) =
    1500 := by decide

/-- [RIRPF 95.1.a)] [RIRPF 95.1.b)] [RIRPF 95.1.c)] Los tres supuestos de las letras a), b) y c) del
párrafo cuarto del art. 95.1 RIRPF van siempre al 7 %, sea cual sea el volumen del ejercicio anterior: el
umbral de 15.000 euros y del 75 % es solo de la letra d). -/
theorem losSupuestosDelSieteSinUmbralSiempreVanAlSietePorCiento
    (s : SupuestoDelSieteSinUmbral) (volumen : Centimos) :
    retencionDeActividadesProfesionales (.sinUmbral s volumen) = 700 := by
  cases s <;> rfl

/-- [RIRPF 95.1.a)] Con 40.000 euros de volumen el recaudador municipal se queda en el 7 % y el
contribuyente de la letra d) cae al 15 %: los dos supuestos del 7 % no comparten umbral. -/
theorem elRecaudadorMunicipalNoComparteElUmbralDeLaLetraD :
    retencionDeActividadesProfesionales (.sinUmbral .recaudadorMunicipal (euros 40000)) = 700 ∧
      retencionDeActividadesProfesionales (.artistasYTecnicos (euros 40000) (euros 50000)) = 1500 := by
  decide

/-- [LIRPF 101.5.a)] [RIRPF 95.1] El 7 % del inicio de actividad alcanza al período impositivo de
inicio y a los dos siguientes, y a ninguno más. -/
theorem elSietePorCientoDelInicioSoloAlcanzaATresAnios (anio : Nat)
    (h : 2 < anio) (ejercio comunicada : Bool) :
    retencionDeActividadesProfesionales (.inicioDeActividad anio ejercio comunicada) = 1500 := by
  unfold retencionDeActividadesProfesionales
  dsimp only
  have hlt : decide (anio ≤ 2) = false := decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)
  rw [hlt]
  simp

/-- [LIRPF 101.5.a)] Quien ejerció la actividad profesional el año anterior no tiene derecho al 7 % del
inicio, aunque sea su primer año en el ejercicio concreto. -/
theorem sinNovedadDeLaActividadNoHaySietePorCiento (anio : Nat) (comunicada : Bool) :
    retencionDeActividadesProfesionales (.inicioDeActividad anio true comunicada) = 1500 := by
  unfold retencionDeActividadesProfesionales
  dsimp only
  simp

/-- [RIRPF 95.1] Sin comunicar la circunstancia al pagador no hay 7 % del inicio de actividad: el tipo
es el 15 %. -/
theorem sinComunicacionAlPagadorElInicioDeActividadVaAlQuincePorCiento (anio : Nat)
    (ejercio : Bool) :
    retencionDeActividadesProfesionales (.inicioDeActividad anio ejercio false) = 1500 := by
  unfold retencionDeActividadesProfesionales
  dsimp only
  simp

/-- [RIRPF 95.1.d)] Sin comunicar la circunstancia al pagador tampoco hay 7 % en las actividades
artísticas y técnicas, aunque el volumen y el porcentaje lo permitan. -/
theorem sinComunicacionAlPagadorLosArtistasYTecnicosVanAlQuincePorCiento
    (volumen suma : Centimos) :
    retencionDeActividadesProfesionales (.artistasYTecnicos volumen suma false) = 1500 := by
  unfold retencionDeActividadesProfesionales
  dsimp only
  simp

/-- [LIRPF 101.5.a)] El tipo sobre actividades profesionales nunca supera el 15 %. -/
theorem elTipoDeLasActividadesProfesionalesNoSuperaElQuincePorCiento (s : SupuestoProfesional) :
    retencionDeActividadesProfesionales s ≤ 1500 := by
  cases s with
  | general => decide
  | inicioDeActividad anio ejercio comunicada =>
    unfold retencionDeActividadesProfesionales
    dsimp only
    split <;> decide
  | sinUmbral _ _ =>
    unfold retencionDeActividadesProfesionales
    dsimp only
    decide
  | artistasYTecnicos volumen suma comunicada =>
    unfold retencionDeActividadesProfesionales
    dsimp only
    split <;> decide
  | supuestoReglamentarioDelSiete => decide

/-- [LIRPF 101.5.b)] Retención sobre rendimientos de actividades agrícolas o ganaderas: 2 %, y 1 % en el
engorde de porcino y en la avicultura. -/
def retencionDeAgricolasYGanaderas (engordeDePorcinoOAvicultura : Bool) : PuntosBasicos :=
  if engordeDePorcinoOAvicultura then 100 else 200

/-- [LIRPF 101.5.c)] Retención sobre rendimientos de actividades forestales: 2 %. -/
def retencionDeActividadesForestales : PuntosBasicos := 200

/-- [LIRPF 101.5.d)] Retención sobre otras actividades empresariales que determinen su rendimiento neto
por el método de estimación objetiva: 1 %. -/
def retencionDeOtrasEmpresarialesObjetivas : PuntosBasicos := 100

/-- [LIRPF 101.5] Catálogo de los tipos del apartado: el 15 % y el 7 % de las actividades profesionales
[LIRPF 101.5.a)], el 2 % y el 1 % de las agrícolas y ganaderas [LIRPF 101.5.b)], el 2 % de las
forestales [LIRPF 101.5.c)] y el 1 % de las demás empresariales en estimación objetiva
[LIRPF 101.5.d)]. -/
def tiposDelApartadoCinco : List PuntosBasicos :=
  [retencionDeActividadesProfesionales .general,
   retencionDeActividadesProfesionales .supuestoReglamentarioDelSiete,
   retencionDeAgricolasYGanaderas false, retencionDeAgricolasYGanaderas true,
   retencionDeActividadesForestales, retencionDeOtrasEmpresarialesObjetivas]

/-- [LIRPF 101.5] Los seis tipos del apartado 5, en el orden en que los enumera la letra
correspondiente. -/
theorem losTiposDelApartadoCincoSonLosDeSusLetras :
    tiposDelApartadoCinco = [1500, 700, 200, 100, 200, 100] := by decide

example : retencionDeAgricolasYGanaderas true = 100 := by decide
example : retencionDeAgricolasYGanaderas false = 200 := by decide
example : retencionDeActividadesForestales = 200 := by decide
example : retencionDeOtrasEmpresarialesObjetivas = 100 := by decide

/-- [LIRPF 101.5.b)] El engorde de porcino y la avicultura se retienen al 1 %, la mitad que las demás
actividades agrícolas y ganaderas. -/
theorem elEngordeSeRetieneALaMitad :
    retencionDeAgricolasYGanaderas true * 2 = retencionDeAgricolasYGanaderas false := by decide

/-! ### Instituciones de inversión colectiva, aprovechamientos forestales y derechos de suscripción (art. 101.6) -/

/-- [LIRPF 101.6] Pago a cuenta sobre ganancias patrimoniales derivadas de transmisiones o reembolsos de
acciones y participaciones de instituciones de inversión colectiva: 19 %. No se aplica retención cuando
no proceda computar la ganancia patrimonial conforme al art. 94.1.a). -/
def pagoACuentaDeGananciasDeIIC (procedeComputarLaGanancia : Bool) : Option PuntosBasicos :=
  if procedeComputarLaGanancia then some 1900 else none

/-- [LIRPF 101.6] Retención sobre ganancias patrimoniales derivadas de los aprovechamientos forestales
de los vecinos en montes públicos: 19 %. -/
def retencionDeAprovechamientosForestalesDeVecinos : PuntosBasicos := 1900

/-- [LIRPF 101.6] Retención sobre ganancias patrimoniales derivadas de la transmisión de derechos de
suscripción: 19 %. -/
def retencionDeDerechosDeSuscripcion : PuntosBasicos := 1900

example : pagoACuentaDeGananciasDeIIC true = some 1900 := by decide
example : pagoACuentaDeGananciasDeIIC false = none := by decide
example : retencionDeAprovechamientosForestalesDeVecinos = 1900 := by decide
example : retencionDeDerechosDeSuscripcion = 1900 := by decide

/-- [LIRPF 101.6] Cuando no procede computar la ganancia patrimonial —el supuesto de diferimiento del
art. 94.1.a)— no hay retención en las instituciones de inversión colectiva. -/
theorem sinComputarLaGananciaNoHayRetencionDeIIC :
    pagoACuentaDeGananciasDeIIC false = none := by decide

/-- [LIRPF 101.6] Los tres tipos del apartado 6 son iguales: el 19 % de las instituciones de inversión
colectiva, de los aprovechamientos forestales de los vecinos y de los derechos de suscripción. -/
theorem losTresTiposDelApartadoSeisSonElDiecinuevePorCiento :
    pagoACuentaDeGananciasDeIIC true = some retencionDeAprovechamientosForestalesDeVecinos ∧
      retencionDeAprovechamientosForestalesDeVecinos = retencionDeDerechosDeSuscripcion := by
  decide

/-! ### Premios (art. 101.7) -/

/-- [LIRPF 101.7] Retención sobre premios entregados como consecuencia de la participación en juegos,
concursos, rifas o combinaciones aleatorias, estén o no vinculadas a la oferta, promoción o venta de
bienes, productos o servicios: 19 %. -/
def retencionDePremios (_vinculadosAOfertaPromocionOVenta : Bool) : PuntosBasicos := 1900

example : retencionDePremios true = 1900 := by decide
example : retencionDePremios false = 1900 := by decide

/-- [LIRPF 101.7] El tipo de los premios no depende de que el juego esté vinculado a la oferta, promoción
o venta de bienes o servicios: es el 19 % en ambos casos. -/
theorem elTipoDeLosPremiosNoDependeDeLaVinculacion (v : Bool) :
    retencionDePremios v = 1900 := by
  cases v <;> rfl

/-! ### Arrendamiento de inmuebles urbanos (art. 101.8) -/

/-- [LIRPF 101.8] Retención sobre rendimientos procedentes del arrendamiento o subarrendamiento de
bienes inmuebles urbanos, cualquiera que sea su calificación: 19 %. -/
def retencionDeArrendamientoDeInmueblesUrbanos : PuntosBasicos := 1900

example : retencionDeArrendamientoDeInmueblesUrbanos = 1900 := by decide

/-- [LIRPF 101.8] El tipo del arrendamiento urbano es el mismo sea arrendamiento o subarrendamiento: la
Ley no distingue («cualquiera que sea su calificación»). -/
theorem elArrendamientoYElSubarrendamientoUrbanoSeRetienenIgual (esSubarrendamiento : Bool) :
    retencionDeArrendamientoDeInmueblesUrbanos = (if esSubarrendamiento then 1900 else 1900) := by
  cases esSubarrendamiento <;> rfl

/-- [LIRPF 101.8] [LIRPF 68.4.3.º.b)] Tipo de retención sobre el arrendamiento de un inmueble urbano con
la reducción del 60 % de Ceuta y Melilla: el precepto la limita a los rendimientos en que «el inmueble
esté situado en Ceuta o Melilla en los términos previstos en el artículo 68.4», de modo que el requisito
es la ubicación del inmueble arrendado y no la residencia del arrendador ni su derecho a la deducción
por otras rentas. Se recibe en el dato `inmuebleSituadoEnCeutaOMelilla`.

Caso: un arrendador residente en Ceuta que alquila un piso en Madrid no ve reducido el 19 % de ese alquiler,
aunque tenga derecho a la deducción del art. 68.4 por las rentas de otro inmueble suyo situado en Ceuta;
el piso de Ceuta sí se retiene al 7,6 %.
Fuente: art. 101.8, párrafo segundo, LIRPF (BOE-A-2006-20764): «Este porcentaje se reducirá en un 60 por
ciento cuando el inmueble esté situado en Ceuta o Melilla en los términos previstos en el artículo 68.4
de esta Ley»; art. 68.4.3.º.b) LIRPF, que considera rentas obtenidas en Ceuta o Melilla las que procedan
de bienes inmuebles situados en dichas ciudades. -/
def tipoDelArrendamientoDeInmuebleUrbano (c : Criterios)
    (inmuebleSituadoEnCeutaOMelilla derechoALaDeduccion : Bool) : PuntosBasicos :=
  tipoConReduccionDeCeutaYMelilla c true (inmuebleSituadoEnCeutaOMelilla && derechoALaDeduccion)
    retencionDeArrendamientoDeInmueblesUrbanos

example : tipoDelArrendamientoDeInmuebleUrbano {} true true = 760 := by decide
example : tipoDelArrendamientoDeInmuebleUrbano {} false true = 1900 := by decide
example : tipoDelArrendamientoDeInmuebleUrbano {} true false = 1900 := by decide

/-- [LIRPF 101.8] El arrendamiento de un inmueble no situado en Ceuta o Melilla se retiene al 19 % aunque
el arrendador tenga derecho a la deducción del art. 68.4: la reducción sigue la ubicación del inmueble. -/
theorem elArrendamientoFueraDeCeutaYMelillaNoSeReduce (c : Criterios) (derecho : Bool) :
    tipoDelArrendamientoDeInmuebleUrbano c false derecho =
      retencionDeArrendamientoDeInmueblesUrbanos := by
  simp [tipoDelArrendamientoDeInmuebleUrbano, tipoConReduccionDeCeutaYMelilla]

/-- [LIRPF 101.8] Sin derecho a la deducción del art. 68.4 tampoco se reduce el arrendamiento de un
inmueble situado en Ceuta o Melilla: los dos requisitos son necesarios. -/
theorem elArrendamientoSinDerechoALaDeduccionNoSeReduce (c : Criterios) (situado : Bool) :
    tipoDelArrendamientoDeInmuebleUrbano c situado false =
      retencionDeArrendamientoDeInmueblesUrbanos := by
  simp [tipoDelArrendamientoDeInmuebleUrbano, tipoConReduccionDeCeutaYMelilla]

/-! ### Propiedad industrial e intelectual (art. 101.9) -/

/-- [LIRPF 101.9] Retención sobre rendimientos procedentes de la propiedad industrial, de la prestación
de asistencia técnica, del arrendamiento de bienes muebles, negocios o minas y del subarrendamiento
sobre los bienes anteriores, cualquiera que sea su calificación: 19 %. -/
def retencionDePropiedadIndustrialYAsistenciaTecnica : PuntosBasicos := 1900

/-- [LIRPF 101.9] Supuestos de la propiedad intelectual a efectos del tipo. -/
inductive SupuestoDePropiedadIntelectual where
  /-- Supuesto general: 15 %. -/
  | general
  /-- [LIRPF 101.9] Resulta de aplicación el 7 % de los apartados 3 y 5 del artículo. -/
  | resultaElSieteDeLosApartadosTresOCinco
  /-- [LIRPF 101.9] Anticipos a cuenta derivados de la cesión de la explotación de derechos de autor que
  se vayan a devengar a lo largo de varios años. -/
  | anticipoACuentaDeVariosAnios
  deriving Repr, DecidableEq

/-- [LIRPF 101.9] Retención sobre rendimientos procedentes de la propiedad intelectual, cualquiera que
sea su calificación: 15 %, salvo que resulte de aplicación el 7 % de los apartados 3 y 5, y 7 % también
para los anticipos a cuenta que se devenguen a lo largo de varios años. -/
def retencionDePropiedadIntelectual : SupuestoDePropiedadIntelectual → PuntosBasicos
  | .general => 1500
  | .resultaElSieteDeLosApartadosTresOCinco => 700
  | .anticipoACuentaDeVariosAnios => 700

example : retencionDePropiedadIntelectual .general = 1500 := by decide
example : retencionDePropiedadIntelectual .anticipoACuentaDeVariosAnios = 700 := by decide
example : retencionDePropiedadIntelectual .resultaElSieteDeLosApartadosTresOCinco = 700 := by decide

/-- [LIRPF 101.9] La propiedad intelectual solo admite dos tipos: el 15 % general y el 7 % de los
apartados 3 y 5 y de los anticipos a cuenta. -/
theorem laPropiedadIntelectualSoloTieneDosTipos (s : SupuestoDePropiedadIntelectual) :
    retencionDePropiedadIntelectual s = 1500 ∨ retencionDePropiedadIntelectual s = 700 := by
  cases s <;> decide

/-- [LIRPF 101.9] El anticipo a cuenta de derechos de autor que se devengan en varios años va al 7 %
aunque no concurran las condiciones de los apartados 3 y 5. -/
theorem elAnticipoDeVariosAniosVaAlSietePorCiento :
    retencionDePropiedadIntelectual .anticipoACuentaDeVariosAnios = 700 := by decide

/-! ### Derechos de imagen (art. 101.10) -/

/-- [LIRPF 101.10] Retención sobre rendimientos procedentes de la cesión del derecho a la explotación
del derecho de imagen, cualquiera que sea su calificación: 24 %. -/
def retencionDeDerechosDeImagen : PuntosBasicos := 2400

/-- [LIRPF 101.10] Ingreso a cuenta en el supuesto del art. 92.8: 19 %. -/
def ingresoACuentaDeDerechosDeImagen : PuntosBasicos := 1900

example : retencionDeDerechosDeImagen = 2400 := by decide
example : ingresoACuentaDeDerechosDeImagen = 1900 := by decide

/-- [LIRPF 101.10] La cesión del derecho de imagen soporta el 24 % y el ingreso a cuenta del art. 92.8 el
19 %: son dos tipos distintos para el mismo derecho, no el mismo tipo. -/
theorem losDerechosDeImagenTienenDosTiposDistintos :
    retencionDeDerechosDeImagen ≠ ingresoACuentaDeDerechosDeImagen := by decide

/-! ### Pagos fraccionados (art. 101.11) -/

/-- [LIRPF 101.11.a)] Datos del pago fraccionado de las actividades en estimación directa. -/
structure DatosDelPagoFraccionadoDirecto where
  /-- Importe neto de la cifra de negocios del período impositivo anterior, distintas de las agrícolas,
  ganaderas, forestales y pesqueras. -/
  cifraDeNegocios : Centimos := 0
  /-- En ese período se ejercieron tales actividades. -/
  seEjercieronLasActividades : Bool := true
  /-- En ese período se iniciaron tales actividades, por lo que la cifra se eleva al año. -/
  seIniciaronLasActividades : Bool := false
  /-- Meses de duración del período impositivo. -/
  meses : Nat := 12
  deriving Repr, DecidableEq

/-- [LIRPF 101.11.a)] Cifra de negocios elevada al año cuando las actividades se iniciaron en el período;
en otro caso, la cifra tal cual. -/
def cifraDelPagoFraccionadoDirecto (d : DatosDelPagoFraccionadoDirecto) : Centimos :=
  if d.seIniciaronLasActividades then cifraDeNegociosAnualizada d.cifraDeNegocios d.meses
  else d.cifraDeNegocios

/-- [LIRPF 101.11.a)] Pago fraccionado de las actividades en estimación directa: 20 %, y 19 % cuando la
cifra de negocios sea inferior a 250.000 euros anuales o cuando en el período no se hubiera ejercido
ninguna de esas actividades. -/
def pagoFraccionadoDeEstimacionDirecta (d : DatosDelPagoFraccionadoDirecto) : PuntosBasicos :=
  if !d.seEjercieronLasActividades then 1900
  else if decide (cifraDelPagoFraccionadoDirecto d < euros 250000) then 1900
  else 2000

example : pagoFraccionadoDeEstimacionDirecta ⟨euros 249999, true, false, 12⟩ = 1900 := by decide
example : pagoFraccionadoDeEstimacionDirecta ⟨euros 250000, true, false, 12⟩ = 2000 := by decide
example : pagoFraccionadoDeEstimacionDirecta ⟨0, false, false, 12⟩ = 1900 := by decide
example : pagoFraccionadoDeEstimacionDirecta ⟨euros 500000, true, false, 12⟩ = 2000 := by decide
example : pagoFraccionadoDeEstimacionDirecta ⟨euros 20000, true, true, 6⟩ = 1900 := by decide
example : pagoFraccionadoDeEstimacionDirecta ⟨euros 150000, true, true, 6⟩ = 2000 := by decide

/-- [LIRPF 101.11.a)] El tipo del pago fraccionado en estimación directa es el 20 % con carácter
general y nunca supera ese porcentaje. -/
theorem elPagoFraccionadoDirectoNoSuperaElVeintePorCiento (d : DatosDelPagoFraccionadoDirecto) :
    pagoFraccionadoDeEstimacionDirecta d ≤ 2000 := by
  unfold pagoFraccionadoDeEstimacionDirecta
  split
  · decide
  · split <;> decide

/-- [LIRPF 101.11.a)] Si en el período impositivo de referencia no se ejercieron las actividades, el
tipo es el 19 %, sin necesidad de comparar cifra alguna. -/
theorem sinActividadesEnElPeriodoElTipoEsElDiecinuevePorCiento
    (cifra meses : Centimos) :
    pagoFraccionadoDeEstimacionDirecta ⟨cifra, false, false, meses⟩ = 1900 := by
  unfold pagoFraccionadoDeEstimacionDirecta
  simp

/-- [LIRPF 101.11.a)] El 19 % exige una cifra de negocios estrictamente inferior a 250.000 euros
anuales: con 250.000 euros el tipo es el 20 %. -/
theorem conDoscientosCincuentaMilEurosElPagoFraccionadoEsElVeintePorCiento :
    pagoFraccionadoDeEstimacionDirecta ⟨euros 250000, true, false, 12⟩ = 2000 := by decide

/-- [LIRPF 101.11.a)] Opción entre el 19 % y el tipo medio de gravamen general estatal y autonómico. -/
inductive OpcionDePagoFraccionado where
  /-- El 19 % del art. 101.11.a). -/
  | diecinuevePorCiento
  /-- La suma de los tipos medios de gravamen general estatal (art. 63.2) y autonómico (art. 74.2). -/
  | tipoMedioDeGravamen
  deriving Repr, DecidableEq

/-- [LIRPF 101.11.a)] Tipo medio de gravamen general estatal y autonómico: la suma de los dos. -/
def tipoMedioDeGravamenGeneral (estatal autonomico : PuntosBasicos) : PuntosBasicos :=
  estatal + autonomico

/-- [LIRPF 101.11.a)] Porcentaje aplicable en estimación directa según la opción: el 19 % o el tipo medio
de gravamen, que solo puede elegirse en el supuesto del párrafo segundo del precepto. -/
def porcentajeDelPagoFraccionadoDirecto (cifra : Centimos) (tipoMedio : PuntosBasicos)
    (opcion : OpcionDePagoFraccionado) : PuntosBasicos :=
  match opcion with
  | .diecinuevePorCiento => if cifra < euros 250000 then 1900 else 2000
  | .tipoMedioDeGravamen => if cifra < euros 250000 then tipoMedio else 2000

example : porcentajeDelPagoFraccionadoDirecto (euros 100000) 3000 .tipoMedioDeGravamen = 3000 := by
  decide
example : porcentajeDelPagoFraccionadoDirecto (euros 100000) 3000 .diecinuevePorCiento = 1900 := by
  decide
example : porcentajeDelPagoFraccionadoDirecto (euros 300000) 3000 .tipoMedioDeGravamen = 2000 := by
  decide
example : tipoMedioDeGravamenGeneral 1900 1200 = 3100 := by decide

/-- [LIRPF 101.11.a)] La opción por el tipo medio de gravamen solo existe por debajo de 250.000 euros: a
partir de esa cifra se aplica el 20 %. -/
theorem laOpcionPorElTipoMedioSoloExisteBajoDoscientosCincuentaMil
    (tipoMedio : PuntosBasicos) :
    porcentajeDelPagoFraccionadoDirecto (euros 250000) tipoMedio .tipoMedioDeGravamen = 2000 := by
  unfold porcentajeDelPagoFraccionadoDirecto
  simp

/-- [LIRPF 101.11.b)] Pago fraccionado de las actividades en estimación objetiva: 4 %, 3 % con una sola
persona asalariada y 2 % sin personal asalariado. -/
def pagoFraccionadoDeEstimacionObjetiva (personasAsalariadas : Nat) : PuntosBasicos :=
  if personasAsalariadas = 0 then 200 else if personasAsalariadas = 1 then 300 else 400

example : pagoFraccionadoDeEstimacionObjetiva 0 = 200 := by decide
example : pagoFraccionadoDeEstimacionObjetiva 1 = 300 := by decide
example : pagoFraccionadoDeEstimacionObjetiva 2 = 400 := by decide
example : pagoFraccionadoDeEstimacionObjetiva 10 = 400 := by decide

/-- [LIRPF 101.11.b)] El pago fraccionado en estimación objetiva nunca supera el 4 %. -/
theorem elPagoFraccionadoObjetivoNoSuperaElCuatroPorCiento (n : Nat) :
    pagoFraccionadoDeEstimacionObjetiva n ≤ 400 := by
  unfold pagoFraccionadoDeEstimacionObjetiva
  split
  · decide
  · split <;> decide

/-- [LIRPF 101.11.b)] Sin personal asalariado el tipo es el más bajo del apartado: el 2 %. -/
theorem sinPersonalAsalariadoElTipoEsElDosPorCiento :
    pagoFraccionadoDeEstimacionObjetiva 0 = 200 := by decide

/-- [LIRPF 101.11.c)] Pago fraccionado de actividades agrícolas, ganaderas, forestales o pesqueras,
cualquiera que fuese el método de determinación del rendimiento neto: 2 %. -/
def pagoFraccionadoDeAgricolasGanaderasForestalesOPesqueras : PuntosBasicos := 200

example : pagoFraccionadoDeAgricolasGanaderasForestalesOPesqueras = 200 := by decide

/-- [LIRPF 101.11] El pago fraccionado de las actividades agrícolas, ganaderas, forestales o pesqueras es
el mismo cualquiera que sea el método de determinación del rendimiento neto. -/
theorem elPagoFraccionadoAgrarioNoDependeDelMetodo (esEstimacionObjetiva : Bool) :
    pagoFraccionadoDeAgricolasGanaderasForestalesOPesqueras =
      (if esEstimacionObjetiva then 200 else 200) := by
  cases esEstimacionObjetiva <;> rfl

/-- [LIRPF 101.11] Catálogo de los tipos del artículo 101, en puntos básicos: apartados 2 a 11 y los
supuestos particulares de los apartados 1, 3 y 5. -/
def tiposDelArticulo101 : List PuntosBasicos :=
  [3500, 1900, 1500, 700, 1900, 1500, 700, 1500, 700, 200, 100, 200, 100, 1900, 1900, 1900, 1900,
   1500, 2400, 1900, 2000, 1900, 400, 300, 200, 200]

/-- [LIRPF 101] Todos los tipos del artículo están entre el 1 % y el 35 %: el mínimo es el 1 % de las
demás actividades empresariales en estimación objetiva [LIRPF 101.5.d)] y el máximo el 35 % de los
administradores [LIRPF 101.2]. Las actividades forestales van al 2 % [LIRPF 101.5.c)]. -/
theorem todosLosTiposDelArticulo101EstanEntreElUnoYElTreintaYCincoPorCiento :
    tiposDelArticulo101.all (fun t => decide (100 ≤ t ∧ t ≤ 3500)) = true := by decide

example : tiposDelArticulo101.contains 3500 := by decide
example : tiposDelArticulo101.contains 100 := by decide
example : ¬ tiposDelArticulo101.contains 5000 := by decide

/-- [LIRPF 101] El 35 % de los administradores y el 1 % de las demás actividades empresariales en
estimación objetiva son los extremos del artículo: ningún tipo es menor que el 1 % ni mayor que el
35 %. -/
theorem losExtremosDelArticulo101SonElUnoYElTreintaYCinco (t : PuntosBasicos)
    (h : t ∈ tiposDelArticulo101) : 100 ≤ t ∧ t ≤ 3500 := by
  revert t
  decide

/-- [LIRPF 101.5.c)] El 1 % no es el tipo de las actividades forestales: el art. 101.5.c) las retiene
al 2 %, el doble del mínimo del artículo. -/
theorem lasForestalesVanAlDosPorCientoYNoAlUno :
    retencionDeActividadesForestales = 200 ∧ retencionDeActividadesForestales ≠ 100 := by
  decide
