import LeyEspanola.LGT.Tipos

/-!
# Reglamento General de Recaudación (Real Decreto 939/2005, de 29 de julio)

Formaliza los bloques del Reglamento General de Recaudación (en adelante RGR) que la Ley 58/2003 deja
a su desarrollo, sobre el texto consolidado de `fuentes/es/BOE-A-2005-14803.md`.

Se formaliza:
* las formas de extinción de la deuda y, dentro del pago, sus clases (efectivo, efectos timbrados y
  especie) y los medios del pago en efectivo, con la exigencia de norma tributaria expresa para la
  tarjeta, la transferencia y la domiciliación ([RGR 32], [RGR 33.3], [RGR 33.4], [RGR 34.1],
  [RGR 34.2]) y el momento en que cada medio libera al deudor ([RGR 34.4], [RGR 35.1], [RGR 37],
  [RGR 38.2]) frente a la orden de pago, que no libera ([RGR 34.3], [RGR 34.5]);
* los requisitos del cheque ([RGR 35.1]), el límite del pago con tarjeta y su no simultaneidad
  ([RGR 36.2]), la transferencia ([RGR 37]), la domiciliación y el reparto de responsabilidad por la
  demora de la entidad ([RGR 38.1], [RGR 38.3]) y las clases de efectos timbrados ([RGR 39.1]);
* el pago en especie: requisitos de la solicitud ([RGR 40.1]), causas de inadmisión ([RGR 40.2]),
  plazo de subsanación ([RGR 40.3]), plazo y silencio de la resolución ([RGR 40.4]), efectos
  extintivos desde la solicitud y devengo de intereses ([RGR 40.1], [RGR 40.6]) y efectos de la falta
  de entrega ([RGR 40.8]);
* el derecho al justificante, sus clases y su contenido mínimo ([RGR 41.1] a [RGR 41.7]), la extinción
  del tributo incompatible ([RGR 42.1], [RGR 42.2]) y la consignación con sus dos efectos ([RGR 43.1],
  [RGR 43.2]);
* el aplazamiento y el fraccionamiento: deudas aplazables ([RGR 44.2]), plazos de la solicitud
  ([RGR 46.1]), contenido y documentos ([RGR 46.2] a [RGR 46.5]), subsanación ([RGR 46.6]) e
  inadmisión ([RGR 47]);
* las garantías: dispensa para las Administraciones públicas ([RGR 48.1]), importe de la cobertura con
  el 25 % en periodo voluntario y el 5 % en ejecutivo ([RGR 48.2], [RGR 48.3]), suficiencia y
  complemento ([RGR 48.4]), vigencia de seis meses más allá del plazo garantizado ([RGR 48.5]),
  formalización en dos meses y sus consecuencias ([RGR 48.6], [RGR 48.7]) y liberación ([RGR 48.9]);
* las medidas cautelares en sustitución de la garantía y su denegación cuando cabe el embargo
  ([RGR 49.1]), la dispensa y la obligación de comunicar variaciones ([RGR 50.1] a [RGR 50.3]), la
  tramitación y el calendario provisional de pagos ([RGR 51.1] a [RGR 51.3]), la resolución con
  vencimientos en los días 5 y 20, la no acumulación de periodos y el silencio desestimatorio a los
  seis meses ([RGR 52.1] a [RGR 52.6]);
* el cálculo de intereses del aplazamiento y de cada fracción, con la exclusión del recargo del
  periodo ejecutivo de la base ([RGR 53.1], [RGR 53.2]) y los de la denegación ([RGR 53.3]);
* la falta de pago: el aplazamiento ([RGR 54.1]), el fraccionamiento con dispensa total o garantía
  sobre el conjunto de las fracciones ([RGR 54.2]) y con garantías parciales e independientes
  ([RGR 54.3]), la ejecución de la garantía y el destino del líquido ([RGR 54.4]) y la insuficiencia
  sobrevenida ([RGR 54.5]);
* la compensación: deudas compensables ([RGR 55]), a instancia de parte con su solicitud, su
  subsanación y su silencio ([RGR 56.1] a [RGR 56.7]), de oficio de entidades públicas ([RGR 57.1]) y
  de los demás acreedores, con las excepciones que se compensan en periodo voluntario ([RGR 58.1],
  [RGR 58.2]), y los efectos sobre la cantidad concurrente ([RGR 59]);
* el deudor fallido y el crédito incobrable ([RGR 61.1]), el paso de la acción frente a principales,
  solidarios y subsidiarios ([RGR 61.2]), los efectos de la baja provisional ([RGR 62]) y la
  rehabilitación ([RGR 63]);
* el procedimiento de apremio: inicio ([RGR 69.2]), pago parcial ([RGR 69.3]), contenido y
  notificación de la providencia de apremio con los recargos del 10 % y del 20 % ([RGR 70.2],
  [RGR 70.4], [RGR 71]), interés de demora del periodo ejecutivo con la base sin recargo y el mínimo
  de liquidación ([RGR 72.1], [RGR 72.2], [RGR 72.5]), suspensión ([RGR 73.2]) y ejecución de
  garantías por clases ([RGR 74]);
* los embargos: diligencias y acumulación ([RGR 75]), práctica y notificaciones ([RGR 76]), concurrencia
  y preferencia por la fecha ([RGR 77]), dinero en efectivo ([RGR 78]), cuentas con retención en cinco
  días e ingreso a los veinte ([RGR 79]), valores ([RGR 80]), créditos y derechos a corto plazo
  ([RGR 81]), sueldos y pensiones con la escala de la Ley 1/2000 ([RGR 82]), inmuebles y su deslinde
  ([RGR 83]), anotación preventiva y mandamientos ([RGR 84] a [RGR 88]), rentas y frutos ([RGR 89]),
  establecimientos mercantiles e industriales ([RGR 90]), metales preciosos ([RGR 91]), restantes
  muebles y vehículos ([RGR 92]), créditos a largo plazo ([RGR 93]) y el depósito con las funciones y
  deberes del depositario ([RGR 94] a [RGR 96]);
* la enajenación: valoración y discrepancia del 20 % ([RGR 97.3], [RGR 97.4]), títulos de propiedad
  ([RGR 98]), clases y orden legal de enajenación ([RGR 99.4]), formas de enajenación ([RGR 100]),
  acuerdo y anuncio con sus plazos ([RGR 101]), subastas agrupadas ([RGR 102]), licitadores excluidos
  ([RGR 103]), depósito obligatorio del 10 % o del 5 % ([RGR 103 bis]), mesa de subasta
  ([RGR 103 ter]), desarrollo con veinte días naturales de pujas y puja mínima del 10 % ([RGR 104]),
  adjudicación con el umbral del 50 % y el pago de la diferencia ([RGR 104 bis]), subasta por empresas
  especializadas sin depósito ([RGR 105]), concurso ([RGR 106]) y adjudicación directa ([RGR 107]);
* la declaración de responsabilidad con audiencia de quince días y resolución en seis meses
  ([RGR 124.1], [RGR 124.2]), la certificación por adquisición de explotaciones ([RGR 125]), el
  certificado de contratistas con su eficacia de doce meses ([RGR 126.4]) y el procedimiento frente a
  los sucesores con el recargo que corresponde a cada momento ([RGR 127]).

Simplificaciones:
* Los días se cuentan como un número natural desde un origen común y los plazos se cuentan en días
  naturales, como el propio reglamento los fija.
  Caso: la traba presentada el día 100 obliga a ingresar el día 121, porque los 20 días naturales se
  cuentan desde el día siguiente.
  Fuente: art. 79.6 RGR (BOE-A-2005-14803): «una vez transcurridos 20 días naturales desde el día
  siguiente a la fecha de la traba».
* Los importes van en céntimos de euro y las divisiones truncan, como en `LeyEspanola.LGT.Tipos`.
  Caso: el 10 % de un tipo de subasta de 333 céntimos da 33 céntimos.
  Fuente: art. 104.3 RGR (BOE-A-2005-14803): «será el 10 por ciento del tipo de subasta».
* El tipo del interés de demora se recibe como parámetro en puntos básicos anuales: el reglamento fija
  el periodo de devengo, no el tipo.
  Caso: un interés de 1.000 € durante 365 días al 10 % anual da 100 €.
  Fuente: art. 53.1 RGR, que fija el tiempo del devengo, y art. 72.3 RGR (BOE-A-2005-14803): «El tipo
  de interés se aplicará de acuerdo con lo establecido en la normativa tributaria o presupuestaria».
* La escala de la Ley 1/2000 a la que remite el embargo de sueldos entra como función parámetro, que
  da la parte inembargable de una suma de percepciones.
  Caso: con una parte inembargable de 1.000 € y dos percepciones de 600 €, la acumulación hace
  embargables 200 € cuando por separado no lo sería ninguna.
  Fuente: art. 82.2 RGR (BOE-A-2005-14803): «se acumularán para deducir sobre la suma de todas ellas
  la parte inembargable», con la remisión del art. 82.1 a la Ley 1/2000, de 7 de enero.
* El plazo del art. 62.5 de la Ley 58/2003 no se computa: se toma como referencia ya conocida, porque
  su cómputo está en la ley y el reglamento sólo lo cita.
  Caso: el interés del periodo ejecutivo no se exige si el pago se produce antes de que concluya ese
  plazo y no ha habido suspensión, aplazamiento ni fraccionamiento.
  Fuente: art. 72.1 RGR (BOE-A-2005-14803): «antes de que concluya el plazo establecido en el artículo
  62.5 de la Ley 58/2003».

Interpretaciones:
* La inadmisión del art. 47 no abre el plazo de ingreso que el art. 52.4.a) anuda a la denegación: la
  solicitud se tiene por no presentada y el procedimiento sigue como estaba.
  Caso: una solicitud inadmitida por falta de autoliquidación no da al obligado un nuevo plazo de
  ingreso; una denegada sí.
  Fuente: art. 47.3 RGR (BOE-A-2005-14803), «La inadmisión implicará que la solicitud de aplazamiento o
  fraccionamiento se tenga por no presentada a todos los efectos», frente al art. 52.4.a), que anuda el
  plazo del art. 62.2 de la Ley 58/2003 a la notificación del acuerdo denegatorio.
* El art. 104.3 exime de la puja mínima del 10 % cuando la carga alcanza el 25 % de la valoración, pero
  no fija el importe de salida en ese caso: se recibe como parámetro y queda anotado como laguna.
  Caso: un lote con tipo de 100.000 € y una carga del 30 % de su valoración no se rige por el 10 %, y
  el reglamento no dice si la puja mínima es el tipo, la diferencia entre tipo y carga o cero.
  Fuente: art. 104.3 RGR (BOE-A-2005-14803): «salvo que estos bienes o lotes tengan una carga superior
  o igual al 25 por ciento del importe de valoración», sin indicar el importe sustituto.

No formalizado:
* [RGR 1] no formalizado: ámbito de aplicación, que remite al art. 1 de la Ley 58/2003 sin regla
  propia.
* [RGR 2] no formalizado salvo la distinción de periodos: el concepto de gestión recaudatoria es una
  definición, no una regla comprobable.
* [RGR 3] a [RGR 31] no formalizados: reparto de la recaudación entre Administraciones, entidades que
  prestan el servicio de caja, entidades colaboradoras e ingresos en el Tesoro; no están en los bloques
  encomendados y su contenido son habilitaciones y procedimientos contables.
* [RGR 39.4] a [RGR 39.6] no formalizados: grabado de efectos timbrados por la Fábrica Nacional de
  Moneda y Timbre y canje de efectos retirados, que son reglas de fabricación y de canje sin
  consecuencia en la extinción.
* [RGR 40.5] no formalizado: remisión de copia de los acuerdos al ministerio competente y a la
  Dirección General del Patrimonio del Estado, que es un deber de traslado interno.
* [RGR 41.4] no formalizado: posibilidad de expresar las circunstancias del justificante en clave o
  abreviatura cuando se extiendan por medios mecánicos.
* [RGR 45] no formalizado: competencia para tramitar y resolver según la Administración que recaude,
  que es una regla de atribución de órganos.
* [RGR 46.7] no formalizado: requerimiento de información complementaria durante la tramitación.
* [RGR 46.8] no formalizado: el apartado está anulado por la Sentencia del Tribunal Supremo de 12 de
  junio de 2019.
* [RGR 49.2] no formalizado: medidas cautelares del art. 81.1 de la Ley 58/2003, que son las de esa ley.
* [RGR 60] no formalizado: extinción por deducciones sobre transferencias, fuera de los bloques
  encomendados; su regla de procedimiento es un trámite de alegaciones de quince días.
* [RGR 64] a [RGR 68] no formalizados: derecho de prelación, hipoteca legal tácita, afección y
  retención de bienes y terminación del periodo voluntario, fuera de los bloques encomendados.
* [RGR 72 bis] no formalizado: intereses en el ámbito de la asistencia mutua, que reproduce las reglas
  del art. 72.
* [RGR 86] a [RGR 88] no formalizados en detalle: presentación de mandamientos por triplicado, prórroga
  de anotaciones y contestaciones de los registradores, que son reglas de coordinación registral.
* [RGR 108] a [RGR 123] no formalizados: adjudicación de bienes a la Hacienda pública, inscripción y
  cancelación de cargas, costas del procedimiento y tercerías, fuera de los bloques encomendados.
* [RGR 124 bis] no formalizado: especialidades de la responsabilidad asociada a liquidación vinculada a
  delito, que remiten a los arts. 255, 256 y 258.3 de la Ley 58/2003.
* [RGR 128] y [RGR 129] no formalizados: exacción de la responsabilidad civil y multa por delito
  contra la Hacienda pública e impugnación de actos asociados a un proceso penal.
-/

namespace LeyEspanola.LGT.ReglamentoRecaudacion

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 101.2 y 101.3: ¿los quince días mínimos para celebrar la subasta electrónica se cuentan sólo
  desde la última notificación o hay que esperar además a que transcurran 24 horas desde la publicación
  del anuncio en el Boletín Oficial del Estado? `true` = hay que cumplir los dos mínimos, de modo que la
  subasta se abre cuando ha vencido el más tardío (lectura adoptada, que es la que respeta los dos
  plazos); `false` = basta el plazo de quince días.
  Caso: última notificación el día 0 y anuncio publicado el día 40. Con `true` la subasta se abre el día
  41; con `false`, el día 15.
  Fuente: art. 101.2 RGR (BOE-A-2005-14803): «Practicadas las notificaciones ... para la celebración de
  la subasta electrónica transcurrirán 15 días como mínimo», y art. 101.3: «se abrirá transcurridas al
  menos 24 horas desde la publicación del anuncio». -/
  plazoSubastaSeCuentaDesdeElAnuncio : Bool := true
  /-- Art. 48.5: la vigencia de la garantía debe exceder «al menos en seis meses al vencimiento del plazo
  o plazos garantizados»; ¿la referencia es el último de los plazos garantizados o el primero? `true` =
  el último (lectura adoptada: la garantía se constituye para responder del acuerdo entero); `false` =
  cada plazo, de modo que la vigencia se mide por el primero.
  Caso: un fraccionamiento con vencimientos al mes 12 y al mes 24. Con `true` la garantía debe vivir
  hasta el mes 30; con `false`, hasta el mes 18.
  Fuente: art. 48.5 RGR (BOE-A-2005-14803): «deberá exceder al menos en seis meses al vencimiento del
  plazo o plazos garantizados». -/
  vigenciaGarantiaSeMideRespectoDelUltimoPlazo : Bool := true

/-! ## Tipos y lemas de apoyo -/

/-- [RGR 2] Períodos en que puede realizarse la gestión recaudatoria. -/
inductive PeriodoDeIngreso where
  /-- Período voluntario de ingreso. -/
  | voluntario
  /-- Período ejecutivo. -/
  | ejecutivo
  deriving Repr, DecidableEq

/-- [RGR 2] La gestión recaudatoria se realiza en periodo voluntario o en periodo ejecutivo. -/
def PeriodoDeIngreso.esEjecutivo : PeriodoDeIngreso → Bool
  | .voluntario => false
  | .ejecutivo => true

/-- Suma de una lista de importes en céntimos. -/
def sumaCentimos (l : List Centimos) : Centimos :=
  l.foldr (fun a b => a + b) 0

/-- Suma de dos importes en una lista de dos elementos. -/
theorem sumaDos (a b : Centimos) : sumaCentimos [a, b] = a + b := by
  simp [sumaCentimos]

/-- [RGR 53.1] [RGR 72.1] Interés de demora por días: base por tipo (en puntos básicos anuales) por días
de devengo, dividido por los días del año. -/
def interesDemora (base : Centimos) (tipo : PuntosBasicos) (dias : Nat) : Centimos :=
  (base * tipo * dias) / (10000 * 365)

/-- [RGR 53.1] Sin días de devengo no hay interés. -/
theorem interesDemora_ceroDias (base : Centimos) (tipo : PuntosBasicos) :
    interesDemora base tipo 0 = 0 := by
  simp [interesDemora]

/-- [RGR 53.1] Con tipo cero no hay interés. -/
theorem interesDemora_ceroTipo (base : Centimos) (dias : Nat) :
    interesDemora base 0 dias = 0 := by
  simp [interesDemora]

/-- [RGR 53.1] Sobre base cero no hay interés. -/
theorem interesDemora_ceroBase (tipo : PuntosBasicos) (dias : Nat) :
    interesDemora 0 tipo dias = 0 := by
  simp [interesDemora]

/-- [RGR 53.1] El interés crece con los días de devengo. -/
theorem interesDemora_monoDias (base : Centimos) (tipo : PuntosBasicos) {d1 d2 : Nat}
    (h : d1 ≤ d2) : interesDemora base tipo d1 ≤ interesDemora base tipo d2 := by
  unfold interesDemora
  exact Nat.div_le_div_right (Nat.mul_le_mul_left (base * tipo) h)

/-- [RGR 53.1] Un interés de 1.000 € al 10 % anual durante 365 días son 100 €. -/
example : interesDemora (euros 1000) 1000 365 = euros 100 := by decide
/-- [RGR 53.1] El mismo principal devenga en proporción a los días: un día son 27 céntimos. -/
example : interesDemora (euros 1000) 1000 1 = 27 := by decide
/-- [RGR 53.1] Al doble de tipo, el doble de interés. -/
example : interesDemora (euros 1000) 2000 365 = euros 200 := by decide

/-! ## Título II, capítulo I — extinción de la deuda y formas de pago (arts. 32 a 39) -/

/-- [RGR 32] Formas de extinción de las deudas. -/
inductive FormaExtincion where
  /-- [RGR 32] El pago. -/
  | pago
  /-- [RGR 32] La prescripción. -/
  | prescripcion
  /-- [RGR 32] La compensación. -/
  | compensacion
  /-- [RGR 32] La deducción sobre transferencias. -/
  | deduccionSobreTransferencias
  /-- [RGR 32] La condonación. -/
  | condonacion
  /-- [RGR 32] Los medios previstos en la normativa aduanera. -/
  | mediosNormativaAduanera
  /-- [RGR 32] Los demás medios previstos en las leyes. -/
  | otrosMediosPrevistosEnLasLeyes
  deriving Repr, DecidableEq

/-- [RGR 32] El pago es una de las formas de extinción, pero no la única. -/
def FormaExtincion.esPago : FormaExtincion → Bool
  | .pago => true
  | _ => false

/-- [RGR 32] Las formas de extinción que el reglamento enumera. -/
def formasDeExtincion : List FormaExtincion :=
  [.pago, .prescripcion, .compensacion, .deduccionSobreTransferencias, .condonacion,
    .mediosNormativaAduanera, .otrosMediosPrevistosEnLasLeyes]

/-- [RGR 32] El pago extingue la deuda. -/
theorem el_pago_extingue : FormaExtincion.pago.esPago = true := rfl

/-- [RGR 32] La condonación extingue la deuda sin ser pago: son formas distintas. -/
theorem la_condonacion_no_es_pago : FormaExtincion.condonacion.esPago = false := rfl

/-- [RGR 32] El reglamento enumera siete formas de extinción. -/
theorem hay_siete_formas_de_extincion : formasDeExtincion.length = 7 := rfl

/-- [RGR 32] La compensación está entre las formas de extinción. -/
theorem la_compensacion_esta_entre_las_formas :
    FormaExtincion.compensacion ∈ formasDeExtincion := by decide

/-- [RGR 32] La condonación está entre las formas de extinción. -/
theorem la_condonacion_esta_entre_las_formas :
    FormaExtincion.condonacion ∈ formasDeExtincion := by decide

/-- [RGR 33.4] Formas del pago de las deudas. -/
inductive FormaDePago where
  /-- [RGR 33.4] En efectivo. -/
  | efectivo
  /-- [RGR 33.4] Mediante efectos timbrados. -/
  | efectosTimbrados
  /-- [RGR 33.4] En especie. -/
  | especie
  deriving Repr, DecidableEq

/-- [RGR 33.1] Cualquier persona puede pagar, tenga o no interés en el cumplimiento. -/
def pagoPorTerceroEsAdmisible : Bool := true

/-- [RGR 33.1] El tercero que paga no queda legitimado para ejercitar los derechos del obligado. -/
def elTerceroQuePagaAdquiereLosDerechosDelObligado : Bool := false

/-- [RGR 33.1] Cualquiera puede pagar, pero el tercero no adquiere los derechos del obligado: los dos
extremos del precepto van juntos. -/
theorem el_tercero_paga_pero_no_adquiere_los_derechos :
    pagoPorTerceroEsAdmisible = true ∧ elTerceroQuePagaAdquiereLosDerechosDelObligado = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 33.3] El pago sólo libera si se realiza en las cajas de los órganos competentes, en las
entidades que presten el servicio de caja, en las entidades colaboradoras o en las demás personas
autorizadas. -/
def pagoLibera (destinatarioCompetenteOAutorizado : Bool) : Bool :=
  destinatarioCompetenteOAutorizado

/-- [RGR 33.3] El pago a un órgano no competente no libera al deudor. -/
theorem el_pago_a_organo_incompetente_no_libera : pagoLibera false = false := rfl

/-- [RGR 33.3] El pago al órgano competente libera. -/
theorem el_pago_al_organo_competente_libera : pagoLibera true = true := rfl

/-- [RGR 34.1] Medios del pago en efectivo. -/
inductive MedioEnEfectivo where
  /-- [RGR 34.1] Dinero de curso legal. -/
  | dineroDeCursoLegal
  /-- [RGR 34.1.a)] Cheque. -/
  | cheque
  /-- [RGR 34.1.b)] Tarjeta de crédito y débito. -/
  | tarjeta
  /-- [RGR 34.1.c)] Transferencia bancaria. -/
  | transferencia
  /-- [RGR 34.1.d)] Domiciliación bancaria. -/
  | domiciliacion
  /-- [RGR 34.1.e)] Cualesquiera otros que se autoricen por el Ministerio de Economía y Hacienda. -/
  | otrosDelMinisterio
  deriving Repr, DecidableEq

/-- [RGR 34.1] [RGR 34.2] Los medios de las letras b), c) y d) —tarjeta, transferencia y domiciliación—
sólo son admisibles cuando una norma tributaria o una regulación expresa lo establezca. -/
def MedioEnEfectivo.requiereNormaExpresa : MedioEnEfectivo → Bool
  | .tarjeta => true
  | .transferencia => true
  | .domiciliacion => true
  | _ => false

/-- [RGR 34.1] [RGR 34.2] Admisibilidad del medio de pago en efectivo según que una norma tributaria
(deudas tributarias) o su propia normativa (deudas no tributarias) lo prevea expresamente. -/
def medioAdmisible (m : MedioEnEfectivo) (normaExpresa : Bool) : Bool :=
  !m.requiereNormaExpresa || normaExpresa

/-- [RGR 34.1] El pago en dinero de curso legal es siempre admisible. -/
theorem el_dinero_de_curso_legal_es_siempre_admisible (norma : Bool) :
    medioAdmisible .dineroDeCursoLegal norma = true := by
  cases norma <;> decide

/-- [RGR 34.1.a)] El cheque no requiere norma expresa. -/
theorem el_cheque_no_requiere_norma_expresa : medioAdmisible .cheque false = true := by decide

/-- [RGR 34.1.b)] La tarjeta sin norma expresa no es medio admisible. -/
theorem la_tarjeta_sin_norma_expresa_no_es_admisible :
    medioAdmisible .tarjeta false = false := by decide

/-- [RGR 34.1.b)] La tarjeta con norma expresa sí es medio admisible. -/
theorem la_tarjeta_con_norma_expresa_es_admisible :
    medioAdmisible .tarjeta true = true := by decide

/-- [RGR 34.1.c)] y d)] La transferencia y la domiciliación comparten el régimen de la tarjeta. -/
theorem transferencia_y_domiciliacion_siguen_a_la_tarjeta :
    medioAdmisible .transferencia false = false ∧
      medioAdmisible .domiciliacion false = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 34.1.e)] Los medios autorizados por el Ministerio no necesitan norma tributaria expresa: los
autoriza la orden. -/
theorem los_medios_del_ministerio_no_requieren_norma :
    medioAdmisible .otrosDelMinisterio false = true := by decide

/-- [RGR 34.4] [RGR 35.1] [RGR 37] [RGR 38.2] Momento desde el que cada medio de pago libera al deudor. -/
inductive MomentoLiberacion where
  /-- [RGR 34.4] La fecha que se consigna en el justificante de ingreso validado. -/
  | fechaDelJustificante
  /-- [RGR 35.1] La fecha de entrega del cheque en la entidad, siempre que se haga efectivo. -/
  | fechaDeEntregaDelCheque
  /-- [RGR 37] La fecha de entrada del importe en la entidad que preste el servicio de caja. -/
  | fechaDeEntradaEnLaEntidad
  /-- [RGR 38.2] La fecha del cargo en cuenta de la domiciliación. -/
  | fechaDeCargoEnCuenta
  deriving Repr, DecidableEq

/-- [RGR 34.4] [RGR 35.1] [RGR 37] [RGR 38.2] Momento de la liberación según el medio empleado. -/
def MedioEnEfectivo.momentoDeLiberacion : MedioEnEfectivo → MomentoLiberacion
  | .cheque => .fechaDeEntregaDelCheque
  | .transferencia => .fechaDeEntradaEnLaEntidad
  | .domiciliacion => .fechaDeCargoEnCuenta
  | _ => .fechaDelJustificante

/-- [RGR 37] La transferencia libera desde la entrada del importe en la entidad, no desde la orden. -/
theorem la_transferencia_libera_al_entrar_el_importe :
    MedioEnEfectivo.transferencia.momentoDeLiberacion = .fechaDeEntradaEnLaEntidad := rfl

/-- [RGR 38.2] La domiciliación libera en la fecha del cargo en cuenta. -/
theorem la_domiciliacion_libera_en_el_cargo :
    MedioEnEfectivo.domiciliacion.momentoDeLiberacion = .fechaDeCargoEnCuenta := rfl

/-- [RGR 35.1] La entrega del cheque libera en la fecha de entrega, que no es la del justificante
validado. -/
theorem el_cheque_no_libera_en_la_fecha_del_justificante :
    MedioEnEfectivo.cheque.momentoDeLiberacion ≠ .fechaDelJustificante := by decide

/-- [RGR 34.5] La orden de pago dada por el deudor a la entidad no surte por sí sola efectos frente a la
Hacienda pública. -/
def liberaPorLaOrdenDePago : Bool := false

/-- [RGR 34.5] La orden de pago no libera mientras no se produzca el ingreso. -/
theorem la_orden_de_pago_no_libera : liberaPorLaOrdenDePago = false := rfl

/-- [RGR 34.3] Se entiende pagada la deuda cuando se ha realizado el ingreso en las cajas de los órganos
competentes, entidades colaboradoras o entidades que presten el servicio de caja. -/
def seEntiendePagada (ingresoRealizado : Bool) : Bool :=
  ingresoRealizado

/-- [RGR 34.3] Sin ingreso no hay pago en efectivo. -/
theorem sin_ingreso_no_hay_pago_en_efectivo : seEntiendePagada false = false := rfl

/-- [RGR 34.3] Con el ingreso realizado la deuda se entiende pagada. -/
theorem con_ingreso_la_deuda_se_entiende_pagada : seEntiendePagada true = true := rfl

/-- [RGR 35.1] Requisitos del cheque para pagar en las entidades de crédito que presten el servicio de
caja. -/
structure Cheque where
  /-- [RGR 35.1.a)] Nominativo a favor del Tesoro público. -/
  nominativoAlTesoro : Bool
  /-- [RGR 35.1.a)] Cruzado. -/
  cruzado : Bool
  /-- [RGR 35.1.b)] Conformado o certificado por la entidad librada, en fecha y forma. -/
  conformadoOCertificado : Bool
  deriving Repr, DecidableEq

/-- [RGR 35.1] El cheque es válido si reúne los tres requisitos. -/
def Cheque.esValido (c : Cheque) : Bool :=
  c.nominativoAlTesoro && c.cruzado && c.conformadoOCertificado

/-- [RGR 35.1] Un cheque con los tres requisitos es válido. -/
theorem el_cheque_con_los_tres_requisitos_es_valido :
    ({ nominativoAlTesoro := true, cruzado := true, conformadoOCertificado := true } :
      Cheque).esValido = true := by decide

/-- [RGR 35.1.b)] Un cheque sin conformar o certificar no es válido. -/
theorem el_cheque_sin_conformar_no_es_valido :
    ({ nominativoAlTesoro := true, cruzado := true, conformadoOCertificado := false } :
      Cheque).esValido = false := by decide

/-- [RGR 35.1.a)] Un cheque no cruzado no es válido. -/
theorem el_cheque_sin_cruzar_no_es_valido :
    ({ nominativoAlTesoro := true, cruzado := false, conformadoOCertificado := true } :
      Cheque).esValido = false := by decide

/-- [RGR 35.1.a)] Un cheque no nominativo al Tesoro no es válido. -/
theorem el_cheque_no_nominativo_no_es_valido :
    ({ nominativoAlTesoro := false, cruzado := true, conformadoOCertificado := true } :
      Cheque).esValido = false := by decide

/-- [RGR 35.1] Cuando un cheque válidamente conformado no puede hacerse efectivo, el pago se exige a la
entidad que lo conformó o certificó. -/
def seExigeElPagoALaEntidad (c : Cheque) (hechoEfectivo : Bool) : Bool :=
  c.esValido && !hechoEfectivo

/-- [RGR 35.1] Un cheque conformado que no se hace efectivo se reclama a la entidad. -/
theorem el_cheque_conformado_impagado_se_reclama_a_la_entidad :
    seExigeElPagoALaEntidad
      { nominativoAlTesoro := true, cruzado := true, conformadoOCertificado := true } false = true := by
  decide

/-- [RGR 35.1] Un cheque no conformado que no se hace efectivo no se reclama a la entidad. -/
theorem el_cheque_no_conformado_impagado_no_se_reclama :
    seExigeElPagoALaEntidad
        { nominativoAlTesoro := true, cruzado := true, conformadoOCertificado := false } false =
      false := by
  decide

/-- [RGR 35.1] El cheque que se hace efectivo no genera reclamación a la entidad: ya liberó al deudor. -/
theorem el_cheque_efectivo_no_genera_reclamacion_a_la_entidad :
    seExigeElPagoALaEntidad
      { nominativoAlTesoro := true, cruzado := true, conformadoOCertificado := true } true = false := by
  decide

/-- [RGR 36.2] El límite del pago con tarjeta es el menor entre el asignado a la tarjeta y el de la orden
ministerial por cada documento de ingreso. -/
def importeMaximoPorTarjeta (limiteDeLaTarjeta limiteDeLaOrden : Centimos) : Centimos :=
  minCentimos limiteDeLaTarjeta limiteDeLaOrden

/-- [RGR 36.2] El pago con tarjeta nunca excede del límite de la orden ministerial. -/
theorem el_limite_de_la_orden_acota_el_pago_con_tarjeta (limiteDeLaTarjeta limiteDeLaOrden : Centimos) :
    importeMaximoPorTarjeta limiteDeLaTarjeta limiteDeLaOrden ≤ limiteDeLaOrden :=
  minCentimos_le_derecha limiteDeLaTarjeta limiteDeLaOrden

/-- [RGR 36.2] El pago con tarjeta nunca excede del límite asignado a la tarjeta. -/
theorem el_limite_de_la_tarjeta_acota_el_pago (limiteDeLaTarjeta limiteDeLaOrden : Centimos) :
    importeMaximoPorTarjeta limiteDeLaTarjeta limiteDeLaOrden ≤ limiteDeLaTarjeta :=
  minCentimos_le_izquierda limiteDeLaTarjeta limiteDeLaOrden

/-- [RGR 36.2] Con una tarjeta de 3.000 € y una orden ministerial de 1.000 €, el pago máximo es 1.000 €. -/
example : importeMaximoPorTarjeta (euros 3000) (euros 1000) = euros 1000 := by decide

/-- [RGR 36.2] La tarjeta no puede simultanearse con otro medio de pago para un mismo documento de
ingreso. -/
def admiteSimultaneidad (m : MedioEnEfectivo) : Bool :=
  m != .tarjeta

/-- [RGR 36.2] La tarjeta no admite simultaneidad con otro medio. -/
theorem la_tarjeta_no_admite_simultaneidad : admiteSimultaneidad .tarjeta = false := by decide

/-- [RGR 36.2] El cheque sí admite simultanearse con otros medios del mismo documento. -/
theorem el_cheque_admite_simultaneidad : admiteSimultaneidad .cheque = true := by decide

/-- [RGR 38.1] Requisitos de la domiciliación bancaria. -/
structure Domiciliacion where
  /-- [RGR 38.1.a)] La cuenta está abierta en una entidad de crédito. -/
  enEntidadDeCredito : Bool
  /-- [RGR 38.1.a)] El obligado es titular de la cuenta. -/
  titularEsElObligado : Bool
  /-- [RGR 38.1.a), párrafo 2.º] El titular de la cuenta autoriza la domiciliación. -/
  autorizaElTitular : Bool
  deriving Repr, DecidableEq

/-- [RGR 38.1.a)] La domiciliación es válida si la cuenta está en una entidad de crédito y es del
obligado o, siendo de un tercero, este la autoriza. -/
def Domiciliacion.esValida (d : Domiciliacion) : Bool :=
  d.enEntidadDeCredito && (d.titularEsElObligado || d.autorizaElTitular)

/-- [RGR 38.1.a)] La domiciliación en cuenta propia cumple el requisito. -/
theorem la_domiciliacion_en_cuenta_propia_es_valida :
    ({ enEntidadDeCredito := true, titularEsElObligado := true, autorizaElTitular := false } :
      Domiciliacion).esValida = true := by decide

/-- [RGR 38.1.a), párrafo 2.º] La domiciliación en cuenta de un tercero que autoriza es válida. -/
theorem la_domiciliacion_en_cuenta_de_tercero_autorizada_es_valida :
    ({ enEntidadDeCredito := true, titularEsElObligado := false, autorizaElTitular := true } :
      Domiciliacion).esValida = true := by decide

/-- [RGR 38.1.a), párrafo 2.º] La domiciliación en cuenta de un tercero que no autoriza no es válida. -/
theorem la_domiciliacion_en_cuenta_de_tercero_sin_autorizar_no_es_valida :
    ({ enEntidadDeCredito := true, titularEsElObligado := false, autorizaElTitular := false } :
      Domiciliacion).esValida = false := by decide

/-- [RGR 38.1.a)] La cuenta ha de estar en una entidad de crédito. -/
theorem la_domiciliacion_fuera_de_entidad_de_credito_no_es_valida :
    ({ enEntidadDeCredito := false, titularEsElObligado := true, autorizaElTitular := true } :
      Domiciliacion).esValida = false := by decide

/-- [RGR 38.3] Si el cargo en cuenta no se realiza o se realiza fuera de plazo por causa no imputable al
obligado, a este no se le exigen recargos, intereses ni sanciones. -/
def seExigenRecargosInteresesYSanciones (cargoNoRealizadoOExtemporaneo : Bool)
    (porCausaImputableAlObligado : Bool) : Bool :=
  cargoNoRealizadoOExtemporaneo && porCausaImputableAlObligado

/-- [RGR 38.3] La demora no imputable al obligado no se le exige a él. -/
theorem la_demora_no_imputable_no_se_exige_al_obligado :
    seExigenRecargosInteresesYSanciones true false = false := by decide

/-- [RGR 38.3] La falta de cargo imputable al obligado sí se le exige. -/
theorem la_falta_de_cargo_imputable_se_exige_al_obligado :
    seExigenRecargosInteresesYSanciones true true = true := by decide

/-- [RGR 38.3] Los intereses de demora por la demora de la entidad se liquidan a la entidad responsable. -/
def seExigenInteresesALaEntidad (cargoNoRealizadoOExtemporaneo : Bool)
    (porCausaImputableAlObligado : Bool) : Bool :=
  cargoNoRealizadoOExtemporaneo && !porCausaImputableAlObligado

/-- [RGR 38.3] La demora no imputable al obligado se traslada a la entidad y no al obligado: las dos
reglas son complementarias. -/
theorem la_demora_se_traslada_a_la_entidad :
    seExigenInteresesALaEntidad true false = true ∧
      seExigenRecargosInteresesYSanciones true false = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 39.1] Clases de efectos timbrados. -/
inductive ClaseEfectoTimbrado where
  /-- [RGR 39.1.a)] El papel timbrado común. -/
  | papelTimbradoComun
  /-- [RGR 39.1.b)] El papel timbrado de pagos al Estado. -/
  | papelTimbradoDePagosAlEstado
  /-- [RGR 39.1.c)] Los documentos timbrados especiales. -/
  | documentosTimbradosEspeciales
  /-- [RGR 39.1.d)] Los timbres móviles. -/
  | timbresMoviles
  /-- [RGR 39.1.e)] Los aprobados por orden del Ministro de Economía y Hacienda. -/
  | aprobadosPorOrdenDelMinisterio
  deriving Repr, DecidableEq

/-- [RGR 39.1] Las clases de efectos timbrados. -/
def clasesDeEfectosTimbrados : List ClaseEfectoTimbrado :=
  [.papelTimbradoComun, .papelTimbradoDePagosAlEstado, .documentosTimbradosEspeciales,
    .timbresMoviles, .aprobadosPorOrdenDelMinisterio]

/-- [RGR 39.1] El reglamento enumera cinco clases de efectos timbrados. -/
theorem hay_cinco_clases_de_efectos_timbrados : clasesDeEfectosTimbrados.length = 5 := rfl

/-- [RGR 39.1.d)] Los timbres móviles son efectos timbrados. -/
theorem los_timbres_moviles_estan_entre_las_clases :
    ClaseEfectoTimbrado.timbresMoviles ∈ clasesDeEfectosTimbrados := by decide
/-! ### Pago en especie (art. 40) -/

/-- [RGR 40.1] Contenido y documentos de la solicitud de pago en especie. -/
structure SolicitudPagoEnEspecie where
  /-- [RGR 40.1.a)] Nombre, identificación fiscal y domicilio fiscal del obligado. -/
  datosDelObligado : Bool
  /-- [RGR 40.1.b)] Identificación de la deuda con su importe, concepto y fecha de fin del plazo. -/
  identificacionDeLaDeuda : Bool
  /-- [RGR 40.1.c)] Lugar, fecha y firma del solicitante. -/
  lugarFechaYFirma : Bool
  /-- [RGR 40.1] Valoración de los bienes e informe del órgano competente en materia de cultura. -/
  valoracionEInforme : Bool
  /-- [RGR 40.1] En defecto de los informes, justificante de haberlos solicitado. -/
  justificanteDeHaberlosSolicitado : Bool
  /-- [RGR 40.1] La deuda se determinó mediante autoliquidación. -/
  deudaDeterminadaPorAutoliquidacion : Bool
  /-- [RGR 40.1] Se adjunta el modelo oficial de la autoliquidación. -/
  autoliquidacionAdjunta : Bool
  deriving Repr, DecidableEq

/-- [RGR 40.1] La solicitud está completa si reúne los datos, acompaña la valoración y el informe —o el
justificante de haberlos solicitado— y, cuando la deuda se autoliquidó, el modelo oficial. -/
def SolicitudPagoEnEspecie.esCompleta (s : SolicitudPagoEnEspecie) : Bool :=
  s.datosDelObligado && s.identificacionDeLaDeuda && s.lugarFechaYFirma &&
    (s.valoracionEInforme || s.justificanteDeHaberlosSolicitado) &&
      (!s.deudaDeterminadaPorAutoliquidacion || s.autoliquidacionAdjunta)

/-- [RGR 40.1] Una solicitud con todos los requisitos está completa. -/
theorem la_solicitud_de_especie_completa :
    ({ datosDelObligado := true, identificacionDeLaDeuda := true, lugarFechaYFirma := true,
        valoracionEInforme := true, justificanteDeHaberlosSolicitado := false,
        deudaDeterminadaPorAutoliquidacion := false,
        autoliquidacionAdjunta := false } : SolicitudPagoEnEspecie).esCompleta = true := by decide

/-- [RGR 40.1] Basta el justificante de haber solicitado los informes para tener por completa la
solicitud. -/
theorem el_justificante_de_los_informes_basta :
    ({ datosDelObligado := true, identificacionDeLaDeuda := true, lugarFechaYFirma := true,
        valoracionEInforme := false, justificanteDeHaberlosSolicitado := true,
        deudaDeterminadaPorAutoliquidacion := false,
        autoliquidacionAdjunta := false } : SolicitudPagoEnEspecie).esCompleta = true := by decide

/-- [RGR 40.1] Sin la valoración, sin el informe y sin el justificante de haberlos pedido, la solicitud
está incompleta. -/
theorem la_solicitud_de_especie_sin_valoracion_esta_incompleta :
    ({ datosDelObligado := true, identificacionDeLaDeuda := true, lugarFechaYFirma := true,
        valoracionEInforme := false, justificanteDeHaberlosSolicitado := false,
        deudaDeterminadaPorAutoliquidacion := false,
        autoliquidacionAdjunta := false } : SolicitudPagoEnEspecie).esCompleta = false := by decide

/-- [RGR 40.1] Sin el modelo oficial de la autoliquidación, la solicitud no está completa. -/
theorem la_solicitud_de_especie_sin_autoliquidacion_esta_incompleta :
    ({ datosDelObligado := true, identificacionDeLaDeuda := true, lugarFechaYFirma := true,
        valoracionEInforme := true, justificanteDeHaberlosSolicitado := true,
        deudaDeterminadaPorAutoliquidacion := true,
        autoliquidacionAdjunta := false } : SolicitudPagoEnEspecie).esCompleta = false := by decide

/-- [RGR 40.2] Causas de inadmisión de la solicitud de pago en especie. -/
inductive CausaInadmisionEspecie where
  /-- [RGR 40.2.a)] El bien no está inscrito ni comporta las características básicas del patrimonio
  histórico: la solicitud es manifiestamente carente de fundamento. -/
  | carenciaDeFundamento
  /-- [RGR 40.2.b)] La deuda debía declararse por autoliquidación y no se presentó. -/
  | faltaLaAutoliquidacion
  /-- [RGR 40.2.c)] Autoliquidación presentada tras una inspección suspendida con remisión de
  conocimiento a la jurisdicción o al Ministerio Fiscal. -/
  | autoliquidacionTrasRemisionAlFiscal
  /-- [RGR 40.2.d)] Solicitud reiterativa de otra denegada, sin modificación sustancial. -/
  | reiterativaSinModificacionSustancial
  deriving Repr, DecidableEq

/-- [RGR 40.2] Hechos que deciden la inadmisión de la solicitud de pago en especie. -/
structure HechosEspecie where
  /-- [RGR 40.2.a)] El bien no está inscrito ni tiene las características básicas del patrimonio. -/
  carenciaDeFundamento : Bool := false
  /-- [RGR 40.2.b)] Falta la autoliquidación que debía presentarse. -/
  faltaLaAutoliquidacion : Bool := false
  /-- [RGR 40.2.c)] La autoliquidación siguió a una inspección suspendida con remisión al Fiscal. -/
  autoliquidacionTrasRemisionAlFiscal : Bool := false
  /-- [RGR 40.2.d)] Solicitud reiterativa sin modificación sustancial. -/
  reiterativa : Bool := false
  deriving Repr, DecidableEq

/-- [RGR 40.2] Procede la inadmisión si concurre cualquiera de las cuatro causas. -/
def procedeInadmisionEspecie (h : HechosEspecie) : Bool :=
  h.carenciaDeFundamento || h.faltaLaAutoliquidacion ||
    h.autoliquidacionTrasRemisionAlFiscal || h.reiterativa

/-- [RGR 40.2] Sin causa no hay inadmisión. -/
theorem sin_causa_no_hay_inadmision_de_especie :
    procedeInadmisionEspecie {} = false := by decide

/-- [RGR 40.2.d)] La reiteración sin modificación sustancial basta por sí sola para la inadmisión. -/
theorem la_reiteracion_basta_para_la_inadmision :
    procedeInadmisionEspecie { reiterativa := true } = true := by decide

/-- [RGR 40.2.a)] La carencia de fundamento basta por sí sola para la inadmisión. -/
theorem la_carencia_de_fundamento_basta :
    procedeInadmisionEspecie { carenciaDeFundamento := true } = true := by decide

/-- [RGR 40.2.d)] Ofrecer los mismos bienes que en solicitudes anteriores se considera, en todo caso,
hecho con la finalidad de dilatar, dificultar o impedir la gestión recaudatoria. -/
def laSolicitudEsDilatoria (mismosBienesQueEnLaSolicitudAnterior : Bool) : Bool :=
  mismosBienesQueEnLaSolicitudAnterior

/-- [RGR 40.2.d)] Ofrecer los mismos bienes es, en todo caso, solicitud dilatoria. -/
theorem los_mismos_bienes_son_solicitud_dilatoria :
    laSolicitudEsDilatoria true = true := rfl

/-- [RGR 40.3] Plazo para subsanar los defectos de la solicitud de pago en especie, en días. -/
def diasSubsanacionEspecie : Nat := 10

/-- [RGR 40.3] Si falta la autoliquidación no procede la subsanación: se inadmite. -/
def procedeSubsanacionEspecie (faltaLaAutoliquidacion : Bool) : Bool :=
  !faltaLaAutoliquidacion

/-- [RGR 40.3] Sin la autoliquidación no hay subsanación. -/
theorem sin_autoliquidacion_no_hay_subsanacion :
    procedeSubsanacionEspecie true = false := by decide

/-- [RGR 40.3] Con la autoliquidación aportada sí cabe subsanar otros defectos. -/
theorem con_autoliquidacion_cabe_la_subsanacion :
    procedeSubsanacionEspecie false = true := by decide

/-- [RGR 40.3] El plazo de subsanación es de diez días. -/
theorem la_subsanacion_de_especie_tiene_diez_dias : diasSubsanacionEspecie = 10 := rfl

/-- [RGR 40.4] Plazo para notificar la resolución del pago en especie, en meses. -/
def mesesResolucionEspecie : Nat := 6

/-- [RGR 40.4] Transcurrido el plazo sin resolución, el interesado puede tener la solicitud por
desestimada (silencio negativo) o esperar la resolución expresa. -/
def silencioDelPagoEnEspecieEsDesestimatorio (mesesTranscurridos : Nat) : Bool :=
  decide (mesesResolucionEspecie < mesesTranscurridos)

/-- [RGR 40.4] La resolución notificada a los seis meses está en plazo. -/
theorem la_resolucion_de_especie_en_seis_meses_esta_en_plazo :
    ¬ silencioDelPagoEnEspecieEsDesestimatorio 6 := by decide

/-- [RGR 40.4] Al séptimo mes la solicitud puede tenerse por desestimada. -/
theorem al_septimo_mes_hay_silencio_en_especie :
    silencioDelPagoEnEspecieEsDesestimatorio 7 = true := by decide

/-- [RGR 40.6] [RGR 40.8] Efectos del acuerdo de aceptación del pago en especie. -/
inductive EfectoDelPagoEnEspecie where
  /-- [RGR 40.6] Extinción de la deuda con efectos desde la fecha de la solicitud. -/
  | extincionDesdeLaSolicitud
  /-- [RGR 40.8.a)] Queda sin efecto el acuerdo y se inicia el periodo ejecutivo. -/
  | sinEfectoConInicioDelPeriodoEjecutivo
  /-- [RGR 40.8.b)] Se continúa el procedimiento de apremio ya iniciado. -/
  | seContinuaElApremio
  deriving Repr, DecidableEq

/-- [RGR 40.6] [RGR 40.8] Efectos según se entreguen o no los bienes en el plazo de diez días y según el
período en que se presentó la solicitud. -/
def efectosDelPagoEnEspecie : PeriodoDeIngreso → Bool → EfectoDelPagoEnEspecie
  | _, true => .extincionDesdeLaSolicitud
  | .voluntario, false => .sinEfectoConInicioDelPeriodoEjecutivo
  | .ejecutivo, false => .seContinuaElApremio

/-- [RGR 40.6] La entrega en plazo extingue la deuda con efectos desde la solicitud, en cualquiera de los
dos períodos. -/
theorem la_entrega_en_plazo_extingue_desde_la_solicitud (p : PeriodoDeIngreso) :
    efectosDelPagoEnEspecie p true = .extincionDesdeLaSolicitud := by
  cases p <;> rfl

/-- [RGR 40.8.a)] La falta de entrega en periodo voluntario hace perder el acuerdo y abre el periodo
ejecutivo. -/
theorem la_falta_de_entrega_en_voluntario_abre_el_apremio :
    efectosDelPagoEnEspecie .voluntario false = .sinEfectoConInicioDelPeriodoEjecutivo := rfl

/-- [RGR 40.8.b)] La falta de entrega en periodo ejecutivo no abre nada nuevo: continúa el apremio. -/
theorem la_falta_de_entrega_en_ejecutivo_continua_el_apremio :
    efectosDelPagoEnEspecie .ejecutivo false = .seContinuaElApremio := rfl

/-- [RGR 40.8] Los dos períodos no se comportan igual ante la falta de entrega. -/
theorem la_falta_de_entrega_no_se_tramita_igual_en_los_dos_periodos :
    efectosDelPagoEnEspecie .voluntario false ≠ efectosDelPagoEnEspecie .ejecutivo false := by decide

/-- [RGR 40.8] Plazo para entregar o poner a disposición los bienes aceptados, en días. -/
def diasEntregaDeLosBienes : Nat := 10

/-- [RGR 40.8] Los bienes se entregan en diez días, los mismos que se dan para subsanar. -/
theorem la_entrega_tiene_los_mismos_dias_que_la_subsanacion :
    diasEntregaDeLosBienes = diasSubsanacionEspecie := rfl

/-- [RGR 40.1] La solicitud de pago en especie presentada en periodo voluntario impide el inicio del
periodo ejecutivo, pero no el devengo del interés de demora. -/
def impideElInicioDelPeriodoEjecutivo : PeriodoDeIngreso → Bool
  | .voluntario => true
  | .ejecutivo => false

/-- [RGR 40.1] El pago en especie devenga interés de demora en los dos períodos. -/
def devengaInteresDeDemora : PeriodoDeIngreso → Bool
  | _ => true

/-- [RGR 40.1] En periodo voluntario la solicitud de pago en especie impide el apremio y, a la vez,
devenga intereses: los dos efectos no son alternativos. -/
theorem la_solicitud_en_voluntario_impide_el_apremio_pero_devenga_intereses :
    impideElInicioDelPeriodoEjecutivo .voluntario = true ∧
      devengaInteresDeDemora .voluntario = true := by
  refine ⟨rfl, rfl⟩

/-- [RGR 40.1] En periodo ejecutivo la solicitud no tiene efectos suspensivos. -/
theorem la_solicitud_en_ejecutivo_no_suspende :
    impideElInicioDelPeriodoEjecutivo .ejecutivo = false := rfl

/-- [RGR 40.1] La solicitud en periodo ejecutivo sólo cabe hasta la notificación del acuerdo de
enajenación. -/
def laSolicitudEnEjecutivoEsAdmisible (notificadoElAcuerdoDeEnajenacion : Bool) : Bool :=
  !notificadoElAcuerdoDeEnajenacion

/-- [RGR 40.1] Notificado el acuerdo de enajenación, ya no cabe la solicitud de pago en especie. -/
theorem tras_el_acuerdo_de_enajenacion_no_cabe_el_pago_en_especie :
    laSolicitudEnEjecutivoEsAdmisible true = false := by decide

/-! ### Justificantes del pago, tributos incompatibles y consignación (arts. 41 a 43) -/

/-- [RGR 41.2] [RGR 41.5] [RGR 41.6] Clases de justificante del pago. -/
inductive ClaseJustificante where
  /-- [RGR 41.2.a)] Los recibos. -/
  | recibo
  /-- [RGR 41.2.b)] Las cartas de pago suscritas o validadas. -/
  | cartaDePago
  /-- [RGR 41.2.c)] Las certificaciones acreditativas del ingreso. -/
  | certificacionDeIngreso
  /-- [RGR 41.2.d)] Cualquier otro documento al que se otorgue ese carácter. -/
  | otroDocumentoAutorizado
  /-- [RGR 41.5] Los propios efectos timbrados debidamente inutilizados. -/
  | efectoTimbradoInutilizado
  /-- [RGR 41.6] La certificación de la entrega o puesta a disposición de los bienes en el pago en
  especie. -/
  | certificacionDeEntregaEnEspecie
  deriving Repr, DecidableEq

/-- [RGR 41.5] Cuando se emplean efectos timbrados, el justificante son los propios efectos inutilizados. -/
theorem con_efectos_timbrados_el_justificante_es_el_efecto :
    ClaseJustificante.efectoTimbradoInutilizado ≠ ClaseJustificante.recibo := by decide

/-- [RGR 41.3] Circunstancias que debe indicar todo justificante del pago en efectivo. -/
structure ContenidoJustificante where
  /-- [RGR 41.3.a)] Nombre, identificación fiscal y domicilio del deudor. -/
  datosDelDeudor : Bool
  /-- [RGR 41.3.b)] Concepto, importe de la deuda y periodo a que se refiere. -/
  conceptoEImporte : Bool
  /-- [RGR 41.3.c)] Fecha de pago. -/
  fechaDePago : Bool
  /-- [RGR 41.3.d)] Órgano, persona o entidad que lo expide. -/
  organoQueLoExpide : Bool
  deriving Repr, DecidableEq

/-- [RGR 41.3] El justificante que reúne las cuatro circunstancias es completo. -/
def ContenidoJustificante.esCompleto (c : ContenidoJustificante) : Bool :=
  c.datosDelDeudor && c.conceptoEImporte && c.fechaDePago && c.organoQueLoExpide

/-- [RGR 41.3.b)] y c)] Un justificante sin importe no es completo, aunque lleve la fecha. -/
theorem el_justificante_sin_importe_no_es_completo :
    ({ datosDelDeudor := true, conceptoEImporte := false, fechaDePago := true,
        organoQueLoExpide := true } : ContenidoJustificante).esCompleto = false := by decide

/-- [RGR 41.3.c)] Un justificante sin fecha de pago no es completo. -/
theorem el_justificante_sin_fecha_no_es_completo :
    ({ datosDelDeudor := true, conceptoEImporte := true, fechaDePago := false,
        organoQueLoExpide := true } : ContenidoJustificante).esCompleto = false := by decide

/-- [RGR 41.3] El justificante con las cuatro circunstancias es completo. -/
theorem el_justificante_con_las_cuatro_circunstancias_es_completo :
    ({ datosDelDeudor := true, conceptoEImporte := true, fechaDePago := true,
        organoQueLoExpide := true } : ContenidoJustificante).esCompleto = true := by decide

/-- [RGR 41.7] Quien paga puede pedir certificación acreditativa del pago, y la Administración queda
obligada a expedirla. -/
def procedeLaExpedicionDeLaCertificacion (solicitadaPorElDeudor : Bool) : Bool :=
  solicitadaPorElDeudor

/-- [RGR 41.7] Solicitada la certificación, se expide. -/
theorem la_certificacion_del_pago_se_expide :
    procedeLaExpedicionDeLaCertificacion true = true := rfl

/-- [RGR 41.7] Sin solicitud no nace el deber de expedirla. -/
theorem sin_solicitud_no_hay_deber_de_certificar :
    procedeLaExpedicionDeLaCertificacion false = false := rfl

/-- [RGR 42.1] Supuestos de extinción del tributo incompatible. -/
inductive TributoIncompatible where
  /-- [RGR 42.1.a)] Es procedente el tributo liquidado en primer lugar. -/
  | procedeElPrimero
  /-- [RGR 42.1.b)] Es procedente el tributo liquidado en segundo lugar. -/
  | procedeElSegundo
  deriving Repr, DecidableEq

/-- [RGR 42.1] Actuación que corresponde según cuál sea el tributo procedente. -/
inductive ActuacionPorTributoIncompatible where
  /-- [RGR 42.1.a)] Se anula la segunda liquidación y se devuelve lo ingresado por ella. -/
  | anulacionDeLaSegundaLiquidacion
  /-- [RGR 42.1.b)] Se declara extinguida la deuda en la parte concurrente, previa transferencia. -/
  | extincionEnLaParteConcurrente
  deriving Repr, DecidableEq

/-- [RGR 42.1] La actuación depende del tributo que se declare procedente. -/
def actuacionPorTributoIncompatible : TributoIncompatible → ActuacionPorTributoIncompatible
  | .procedeElPrimero => .anulacionDeLaSegundaLiquidacion
  | .procedeElSegundo => .extincionEnLaParteConcurrente

/-- [RGR 42.1.a)] Si procede el primero, se anula el segundo. -/
theorem con_el_tributo_procedente_en_primer_lugar_se_anula_el_segundo :
    actuacionPorTributoIncompatible .procedeElPrimero = .anulacionDeLaSegundaLiquidacion := rfl

/-- [RGR 42.1.b)] La extinción por tributo incompatible exige que el procedente sea el segundo. -/
theorem la_extincion_por_tributo_incompatible_exige_el_segundo :
    actuacionPorTributoIncompatible .procedeElSegundo = .extincionEnLaParteConcurrente ∧
      actuacionPorTributoIncompatible .procedeElPrimero ≠ .extincionEnLaParteConcurrente := by
  refine ⟨rfl, by decide⟩

/-- [RGR 42.2] La extinción exige que la Administración del tributo improcedente transfiera a la del
procedente la cuantía necesaria. -/
def procedeLaExtincionPorTributoIncompatible (transferenciaRealizada : Bool) : Bool :=
  transferenciaRealizada

/-- [RGR 42.2] Sin la transferencia previa no se declara la extinción. -/
theorem sin_transferencia_no_hay_extincion_por_tributo_incompatible :
    procedeLaExtincionPorTributoIncompatible false = false := rfl

/-- [RGR 42.1.b).1.º] La extinción no se produce cuando el obligado que soportó la repercusión tiene
derecho a la deducción total del importe soportado. -/
def seProduceLaExtincionPeseAlDerechoADeduccion (tieneDerechoALaDeduccionTotal : Bool) : Bool :=
  !tieneDerechoALaDeduccionTotal

/-- [RGR 42.1.b).1.º] Con derecho a la deducción total no hay extinción. -/
theorem con_derecho_a_la_deduccion_total_no_hay_extincion :
    seProduceLaExtincionPeseAlDerechoADeduccion true = false := by decide

/-- [RGR 43.1] Causas de la consignación. -/
inductive CausaConsignacion where
  /-- [RGR 43.1.a)] Cuando se interponen las reclamaciones o recursos procedentes. -/
  | interposicionDeReclamacionORecurso
  /-- [RGR 43.1.b)] Cuando la caja o la entidad autorizada no admite el pago debiendo hacerlo, o no
  puede admitirlo por fuerza mayor. -/
  | noAdmisionDelPago
  deriving Repr, DecidableEq

/-- [RGR 43.2] Efecto de la consignación. -/
inductive EfectoConsignacion where
  /-- [RGR 43.2.a)] Suspende la ejecución del acto impugnado desde la fecha de la consignación. -/
  | suspendeLaEjecucion
  /-- [RGR 43.2.b)] Tiene los efectos liberatorios del pago. -/
  | liberaComoElPago
  /-- [RGR 43.2.b)] Sin comunicación al órgano de recaudación no libera. -/
  | noLiberaPorFaltaDeComunicacion
  deriving Repr, DecidableEq

/-- [RGR 43.2] La consignación por reclamación suspende; la que suple a una caja que no admite el pago
libera, y sólo si se comunica al órgano de recaudación. -/
def efectoDeLaConsignacion : CausaConsignacion → Bool → EfectoConsignacion
  | .interposicionDeReclamacionORecurso, _ => .suspendeLaEjecucion
  | .noAdmisionDelPago, true => .liberaComoElPago
  | .noAdmisionDelPago, false => .noLiberaPorFaltaDeComunicacion

/-- [RGR 43.2.a)] La consignación por reclamación suspende la ejecución, se comunique o no. -/
theorem la_consignacion_por_reclamacion_suspende (comunicada : Bool) :
    efectoDeLaConsignacion .interposicionDeReclamacionORecurso comunicada = .suspendeLaEjecucion := by
  cases comunicada <;> rfl

/-- [RGR 43.2.b)] La consignación por no admisión del pago libera si se comunica al órgano de
recaudación. -/
theorem la_consignacion_por_no_admision_libera_si_se_comunica :
    efectoDeLaConsignacion .noAdmisionDelPago true = .liberaComoElPago := rfl

/-- [RGR 43.2.b)] Sin comunicación, la consignación por no admisión del pago no libera. -/
theorem la_consignacion_sin_comunicacion_no_libera :
    efectoDeLaConsignacion .noAdmisionDelPago false = .noLiberaPorFaltaDeComunicacion := rfl

/-- [RGR 43.2] Las dos causas de consignación no producen el mismo efecto. -/
theorem las_dos_consignaciones_no_producen_el_mismo_efecto :
    efectoDeLaConsignacion .noAdmisionDelPago true ≠
      efectoDeLaConsignacion .interposicionDeReclamacionORecurso true := by
  decide

/-! ## Título II, capítulo I, sección 2.ª — aplazamiento y fraccionamiento (arts. 44 a 54) -/

/-- [RGR 44] Clases de solicitud de pago diferido. -/
inductive ClaseSolicitud where
  /-- [RGR 44.1] Aplazamiento. -/
  | aplazamiento
  /-- [RGR 44.1] Fraccionamiento. -/
  | fraccionamiento
  deriving Repr, DecidableEq

/-- [RGR 44.2] Son aplazables o fraccionables todas las deudas tributarias y las demás de naturaleza
pública de titularidad de la Hacienda pública, salvo las excepciones previstas en las leyes. -/
def esAplazable (titularidadDeLaHaciendaPublica : Bool) (excepcionLegal : Bool) : Bool :=
  titularidadDeLaHaciendaPublica && !excepcionLegal

/-- [RGR 44.2] Una deuda de la Hacienda pública sin excepción legal es aplazable. -/
theorem la_deuda_sin_excepcion_es_aplazable : esAplazable true false = true := by decide

/-- [RGR 44.2] Una deuda excluida por la ley no es aplazable. -/
theorem la_deuda_con_excepcion_legal_no_es_aplazable : esAplazable true true = false := by decide

/-- [RGR 44.2] Una deuda que no es de titularidad de la Hacienda pública no se rige por este reglamento. -/
theorem la_deuda_ajena_a_la_hacienda_no_es_aplazable :
    esAplazable false false = false := by decide

/-- [RGR 46.1] Plazo para presentar la solicitud: en periodo voluntario, el del ingreso o el de
presentación de la autoliquidación; en periodo ejecutivo, en cualquier momento anterior a la
notificación del acuerdo de enajenación de los bienes. -/
def solicitudEnPlazo : PeriodoDeIngreso → Bool → Bool
  | .voluntario, _ => true
  | .ejecutivo, notificadoElAcuerdoDeEnajenacion => !notificadoElAcuerdoDeEnajenacion

/-- [RGR 46.1.b)] En periodo ejecutivo la solicitud presentada después de notificado el acuerdo de
enajenación es extemporánea. -/
theorem en_ejecutivo_la_solicitud_tras_el_acuerdo_es_extemporanea :
    solicitudEnPlazo .ejecutivo true = false := rfl

/-- [RGR 46.1.b)] Antes del acuerdo de enajenación la solicitud en periodo ejecutivo está en plazo. -/
theorem en_ejecutivo_la_solicitud_antes_del_acuerdo_esta_en_plazo :
    solicitudEnPlazo .ejecutivo false = true := rfl

/-- [RGR 46.1.a)] En periodo voluntario la solicitud está en plazo dentro del plazo de ingreso, sea cual
sea el estado de la enajenación. -/
theorem en_voluntario_la_solicitud_esta_en_plazo (notificado : Bool) :
    solicitudEnPlazo .voluntario notificado = true := by
  cases notificado <;> rfl

/-- [RGR 46.1.a)] Una autoliquidación presentada fuera de plazo sólo deja la solicitud en periodo
voluntario si se presenta junto con ella. -/
def autoliquidacionExtemporaneaEstaEnVoluntario (presentadaJuntoConLaSolicitud : Bool) : Bool :=
  presentadaJuntoConLaSolicitud

/-- [RGR 46.1.a)] La autoliquidación extemporánea presentada antes que la solicitud no la deja en periodo
voluntario. -/
theorem la_autoliquidacion_extemporanea_separada_no_es_voluntario :
    autoliquidacionExtemporaneaEstaEnVoluntario false = false := rfl

/-- [RGR 46.2] Datos que necesariamente ha de contener la solicitud de aplazamiento o fraccionamiento. -/
structure DatosSolicitud where
  /-- [RGR 46.2.a)] Nombre, identificación fiscal y domicilio fiscal del obligado. -/
  datosDelObligado : Bool
  /-- [RGR 46.2.b)] Identificación de la deuda con importe, concepto y fin del plazo voluntario. -/
  identificacionDeLaDeuda : Bool
  /-- [RGR 46.2.c)] Causas que motivan la solicitud. -/
  causas : Bool
  /-- [RGR 46.2.d)] Plazos y demás condiciones que se solicitan. -/
  plazosYCondiciones : Bool
  /-- [RGR 46.2.e)] Garantía que se ofrece. -/
  garantiaOfrecida : Bool
  /-- [RGR 46.2.f)] Orden de domiciliación, cuando la Administración la exige como obligatoria. -/
  ordenDeDomiciliacion : Bool
  /-- [RGR 46.2.g)] Lugar, fecha y firma. -/
  lugarFechaYFirma : Bool
  /-- [RGR 46.2.h)] Indicación de que la deuda no es crédito contra la masa en el concurso. -/
  noEsCreditoContraLaMasa : Bool
  deriving Repr, DecidableEq

/-- [RGR 46.2] La solicitud contiene los datos necesarios si están todos los del apartado 2, con la orden
de domiciliación sólo cuando la Administración competente para resolver ha establecido esa forma de pago
como obligatoria (46.2.f) y la indicación sobre el crédito contra la masa sólo cuando el solicitante está
en proceso concursal (46.2.h). -/
def DatosSolicitud.esCompleta (d : DatosSolicitud) (exigeDomiciliacion : Bool) (enConcurso : Bool) :
    Bool :=
  d.datosDelObligado && d.identificacionDeLaDeuda && d.causas && d.plazosYCondiciones &&
    d.garantiaOfrecida && (!exigeDomiciliacion || d.ordenDeDomiciliacion) && d.lugarFechaYFirma &&
      (!enConcurso || d.noEsCreditoContraLaMasa)

/-- [RGR 46.2] Solicitud con todos los datos del apartado 2. -/
def datosCompletosDeLaSolicitud : DatosSolicitud :=
  { datosDelObligado := true, identificacionDeLaDeuda := true, causas := true,
    plazosYCondiciones := true, garantiaOfrecida := true, ordenDeDomiciliacion := true,
    lugarFechaYFirma := true, noEsCreditoContraLaMasa := true }

/-- [RGR 46.2] La solicitud con todos los datos está completa. -/
theorem la_solicitud_con_todos_los_datos_esta_completa :
    datosCompletosDeLaSolicitud.esCompleta true true = true := by decide

/-- [RGR 46.2.c)] Sin las causas que la motivan, la solicitud no está completa. -/
theorem la_solicitud_sin_causas_esta_incompleta :
    ({ datosCompletosDeLaSolicitud with causas := false }).esCompleta true true = false := by decide

/-- [RGR 46.2.e)] Sin la garantía ofrecida, la solicitud no está completa. -/
theorem la_solicitud_sin_garantia_esta_incompleta :
    ({ datosCompletosDeLaSolicitud with garantiaOfrecida := false }).esCompleta true true = false := by
  decide

/-- [RGR 46.2.f)] Si la Administración ha hecho obligatoria la domiciliación, la solicitud sin la orden de
domiciliación no está completa. -/
theorem la_solicitud_sin_domiciliacion_obligatoria_esta_incompleta :
    ({ datosCompletosDeLaSolicitud with ordenDeDomiciliacion := false }).esCompleta true false =
      false := by
  decide

/-- [RGR 46.2.f)] Sin domiciliación obligatoria, el obligado no tiene que aportar la orden de
domiciliación: su solicitud está completa aunque falte. -/
theorem sin_domiciliacion_obligatoria_la_solicitud_sigue_completa :
    ({ datosCompletosDeLaSolicitud with ordenDeDomiciliacion := false }).esCompleta false false =
      true := by
  decide

/-- [RGR 46.2.h)] Sin la indicación sobre el crédito contra la masa, la solicitud de un obligado en
concurso no está completa. -/
theorem la_solicitud_sin_la_indicacion_concursal_esta_incompleta :
    ({ datosCompletosDeLaSolicitud with noEsCreditoContraLaMasa := false }).esCompleta false true =
      false := by
  decide

/-- [RGR 46.2.h)] Fuera del concurso no hay que indicar nada sobre el crédito contra la masa: la
solicitud está completa sin esa indicación. -/
theorem fuera_del_concurso_la_solicitud_sigue_completa :
    ({ datosCompletosDeLaSolicitud with noEsCreditoContraLaMasa := false }).esCompleta false false =
      true := by
  decide

/-- [RGR 46.3] [RGR 46.4] [RGR 46.5] Garantía que se ofrece con la solicitud. -/
inductive GarantiaOfrecida where
  /-- [RGR 46.3.a)] Aval solidario de entidad de crédito o sociedad de garantía recíproca. -/
  | avalSolidario
  /-- [RGR 46.3.a)] Certificado de seguro de caución. -/
  | seguroDeCaucion
  /-- [RGR 46.4] Otra garantía sobre bienes. -/
  | otrosBienes
  /-- [RGR 46.5] Dispensa total o parcial de garantía. -/
  | dispensa
  deriving Repr, DecidableEq

/-- [RGR 46.4] Documentación que acompaña a la garantía que no sea aval ni seguro de caución. -/
structure DocumentacionGarantia where
  /-- [RGR 46.4.a)] Declaración responsable de la imposibilidad de obtener aval o seguro. -/
  declaracionDeImposibilidad : Bool
  /-- [RGR 46.4.b)] Valoración por empresas o profesionales especializados e independientes. -/
  valoracionIndependiente : Bool
  /-- [RGR 46.4.c)] Balance y cuenta de resultados del último ejercicio cerrado. -/
  balanceDelUltimoEjercicio : Bool
  deriving Repr, DecidableEq

/-- [RGR 46.4] La documentación de la garantía sobre bienes exige los tres extremos si el solicitante está
obligado a llevar contabilidad; en otro caso, los dos primeros. -/
def DocumentacionGarantia.esSuficiente (d : DocumentacionGarantia)
    (obligadoALlevarContabilidad : Bool) : Bool :=
  d.declaracionDeImposibilidad && d.valoracionIndependiente &&
    (!obligadoALlevarContabilidad || d.balanceDelUltimoEjercicio)

/-- [RGR 46.3] El aval solidario y el seguro de caución no exigen la documentación del art. 46.4. -/
def exigeDocumentacionDeBienes : GarantiaOfrecida → Bool
  | .avalSolidario => false
  | .seguroDeCaucion => false
  | .otrosBienes => true
  | .dispensa => false

/-- [RGR 46.4] La garantía sobre bienes exige documentación y el aval no. -/
theorem la_garantia_sobre_bienes_exige_mas_documentacion :
    exigeDocumentacionDeBienes .otrosBienes = true ∧
      exigeDocumentacionDeBienes .avalSolidario = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 46.3.a)] El seguro de caución se rige como el aval: no exige la documentación del art. 46.4. -/
theorem el_seguro_de_caucion_como_el_aval :
    exigeDocumentacionDeBienes .seguroDeCaucion = exigeDocumentacionDeBienes .avalSolidario := rfl

/-- [RGR 46.4] Con toda la documentación, la garantía sobre bienes de un obligado a llevar contabilidad es
suficiente. -/
theorem la_documentacion_completa_basta :
    ({ declaracionDeImposibilidad := true, valoracionIndependiente := true,
        balanceDelUltimoEjercicio := true } : DocumentacionGarantia).esSuficiente true = true := by
  decide

/-- [RGR 46.4.a)] Sin la declaración de imposibilidad de obtener aval, la documentación no basta. -/
theorem sin_declaracion_de_imposibilidad_no_basta :
    ({ declaracionDeImposibilidad := false, valoracionIndependiente := true,
        balanceDelUltimoEjercicio := true } : DocumentacionGarantia).esSuficiente true = false := by
  decide

/-- [RGR 46.4.c)] Sin el balance, el obligado a llevar contabilidad no acredita la documentación. -/
theorem sin_balance_no_basta_al_obligado_contable :
    ({ declaracionDeImposibilidad := true, valoracionIndependiente := true,
        balanceDelUltimoEjercicio := false } : DocumentacionGarantia).esSuficiente true = false := by
  decide

/-- [RGR 46.4.c)] Al obligado que no lleva contabilidad no se le exige el balance. -/
theorem al_no_obligado_contable_no_se_le_exige_el_balance :
    ({ declaracionDeImposibilidad := true, valoracionIndependiente := true,
        balanceDelUltimoEjercicio := false } : DocumentacionGarantia).esSuficiente false = true := by
  decide

/-- [RGR 46.5] Documentación que acompaña a la solicitud de dispensa total o parcial de garantía. -/
structure DocumentacionDispensa where
  /-- [RGR 46.5.a)] Declaración de carecer de bienes o de no poseer otros que los ofrecidos. -/
  declaracionDeCarenciaDeBienes : Bool
  /-- [RGR 46.5.b)] Justificación de la imposibilidad de obtener aval o seguro de caución. -/
  imposibilidadDeObtenerAval : Bool
  /-- [RGR 46.5.c)] Balance y cuenta de resultados de los tres últimos años. -/
  balanceDeLosTresUltimosAnios : Bool
  /-- [RGR 46.5.d)] Plan de viabilidad. -/
  planDeViabilidad : Bool
  deriving Repr, DecidableEq

/-- [RGR 46.5] La dispensa exige los cuatro extremos. -/
def DocumentacionDispensa.esSuficiente (d : DocumentacionDispensa) : Bool :=
  d.declaracionDeCarenciaDeBienes && d.imposibilidadDeObtenerAval &&
    d.balanceDeLosTresUltimosAnios && d.planDeViabilidad

/-- [RGR 46.5.d)] Sin plan de viabilidad la dispensa no se acredita. -/
theorem la_dispensa_sin_plan_de_viabilidad_no_se_acredita :
    ({ declaracionDeCarenciaDeBienes := true, imposibilidadDeObtenerAval := true,
        balanceDeLosTresUltimosAnios := true, planDeViabilidad := false } :
      DocumentacionDispensa).esSuficiente = false := by decide

/-- [RGR 46.5] Con los cuatro extremos la dispensa se acredita. -/
theorem la_dispensa_con_los_cuatro_extremos_se_acredita :
    ({ declaracionDeCarenciaDeBienes := true, imposibilidadDeObtenerAval := true,
        balanceDeLosTresUltimosAnios := true, planDeViabilidad := true } :
      DocumentacionDispensa).esSuficiente = true := by decide

/-- [RGR 46.4.c)] y 46.5.c)] Ejercicios de balance que exige cada modalidad: uno para la garantía sobre
bienes, tres para la dispensa y ninguno para el aval. -/
def aniosDeBalanceExigidos : GarantiaOfrecida → Nat
  | .otrosBienes => 1
  | .dispensa => 3
  | _ => 0

/-- [RGR 46.4.c)] y 46.5.c)] La dispensa exige tres ejercicios y la garantía sobre bienes uno. -/
theorem la_dispensa_exige_mas_ejercicios_de_balance :
    aniosDeBalanceExigidos .dispensa = 3 ∧ aniosDeBalanceExigidos .otrosBienes = 1 ∧
      aniosDeBalanceExigidos .avalSolidario = 0 := by
  refine ⟨rfl, rfl, rfl⟩

/-- [RGR 46.6] Plazo para subsanar los defectos de la solicitud, en días. -/
def diasSubsanacionSolicitud : Nat := 10

/-- [RGR 46.6] Si la solicitud en periodo voluntario no se subsana y el plazo de subsanación termina
después del de ingreso, se inicia el apremio con la providencia. -/
def seIniciaElApremioTrasLaSubsanacionNoAtendida (periodo : PeriodoDeIngreso)
    (elPlazoDeSubsanacionTerminaDespuesDelDeIngreso : Bool) (atendido : Bool) : Bool :=
  periodo.esEjecutivo || (!atendido && elPlazoDeSubsanacionTerminaDespuesDelDeIngreso)

/-- [RGR 46.6] La solicitud en periodo voluntario, no atendida y con el plazo de subsanación posterior al
de ingreso, lleva al apremio. -/
theorem la_subsanacion_no_atendida_lleva_al_apremio :
    seIniciaElApremioTrasLaSubsanacionNoAtendida .voluntario true false = true := by decide

/-- [RGR 46.6] Atendida la subsanación en plazo, no hay apremio por ese motivo. -/
theorem la_subsanacion_atendida_no_lleva_al_apremio :
    seIniciaElApremioTrasLaSubsanacionNoAtendida .voluntario true true = false := by decide

/-- [RGR 46.6] Si el plazo de subsanación termina antes del de ingreso, la falta de atención no abre el
apremio por esa vía. -/
theorem la_subsanacion_sin_trascurso_del_ingreso_no_abre_el_apremio :
    seIniciaElApremioTrasLaSubsanacionNoAtendida .voluntario false false = false := by decide

/-- [RGR 46.6] La solicitud en periodo ejecutivo no necesita esta regla: el apremio ya está abierto. -/
theorem en_ejecutivo_el_apremio_ya_esta_abierto (p a : Bool) :
    seIniciaElApremioTrasLaSubsanacionNoAtendida .ejecutivo p a = true := by
  cases p <;> cases a <;> rfl

/-- [RGR 47.1] [RGR 47.2] Causas de inadmisión de la solicitud. -/
inductive CausaInadmisionSolicitud where
  /-- [RGR 47.1.a)] La deuda debía declararse por autoliquidación y no se presentó. -/
  | faltaLaAutoliquidacion
  /-- [RGR 47.1.b)] Autoliquidación presentada tras una inspección suspendida con remisión de
  conocimiento a la jurisdicción o al Ministerio Fiscal. -/
  | autoliquidacionTrasRemisionAlFiscal
  /-- [RGR 47.2] Solicitud reiterativa de otra denegada, sin modificación sustancial. -/
  | reiterativaSinModificacionSustancial
  deriving Repr, DecidableEq

/-- [RGR 47.1] [RGR 47.2] Hechos que deciden la inadmisión de la solicitud de aplazamiento. -/
structure HechosSolicitud where
  /-- [RGR 47.1.a)] Falta la autoliquidación. -/
  faltaLaAutoliquidacion : Bool := false
  /-- [RGR 47.1.b)] La autoliquidación siguió a una inspección suspendida con remisión al Fiscal. -/
  autoliquidacionTrasRemisionAlFiscal : Bool := false
  /-- [RGR 47.2] Solicitud reiterativa sin modificación sustancial. -/
  reiterativaSinModificacionSustancial : Bool := false
  deriving Repr, DecidableEq

/-- [RGR 47.1] [RGR 47.2] Procede la inadmisión si concurre cualquiera de las tres causas. -/
def procedeInadmisionSolicitud (h : HechosSolicitud) : Bool :=
  h.faltaLaAutoliquidacion || h.autoliquidacionTrasRemisionAlFiscal ||
    h.reiterativaSinModificacionSustancial

/-- [RGR 47.1.a)] La falta de autoliquidación obliga a inadmitir. -/
theorem la_falta_de_autoliquidacion_obliga_a_inadmitir :
    procedeInadmisionSolicitud { faltaLaAutoliquidacion := true } = true := by decide

/-- [RGR 47.2] Sin causa no hay inadmisión. -/
theorem sin_causa_no_hay_inadmision_de_la_solicitud :
    procedeInadmisionSolicitud {} = false := by decide

/-- [RGR 47.2] Una reiteración con modificación sustancial no se inadmite por ese motivo. -/
theorem la_reiteracion_con_modificacion_no_se_inadmite :
    procedeInadmisionSolicitud { reiterativaSinModificacionSustancial := false } = false := by decide

/-- [RGR 47] Resultado de una solicitud de aplazamiento o fraccionamiento. -/
inductive ResultadoDeLaSolicitud where
  /-- [RGR 52.1] Concedida. -/
  | concedida
  /-- [RGR 52.4] Denegada. -/
  | denegada
  /-- [RGR 47] Inadmitida. -/
  | inadmitida
  deriving Repr, DecidableEq

/-- [RGR 47.3] La inadmisión tiene la solicitud por no presentada a todos los efectos y no abre el plazo
de ingreso del art. 62.2 de la Ley 58/2003, que el art. 52.4.a) anuda sólo a la denegación.
Interpretación: se lee el art. 47.3 con el art. 52.4.a).
Caso: una solicitud inadmitida no da nuevo plazo de ingreso al obligado; una denegada sí.
Fuente: art. 47.3 RGR (BOE-A-2005-14803): «se tenga por no presentada a todos los efectos». -/
def abreElPlazoDeIngresoDel62_2 : ResultadoDeLaSolicitud → Bool
  | .concedida => false
  | .denegada => true
  | .inadmitida => false

/-- [RGR 47.3] [RGR 52.4.a)] Sólo la denegación abre el plazo de ingreso del art. 62.2 de la Ley 58/2003;
la inadmisión deja la solicitud por no presentada. -/
theorem solo_la_denegacion_abre_plazo_de_ingreso :
    abreElPlazoDeIngresoDel62_2 .denegada = true ∧
      abreElPlazoDeIngresoDel62_2 .inadmitida = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 47.4] Contra la inadmisión cabe recurso o reclamación económico-administrativa. -/
def admiteRecurso (r : ResultadoDeLaSolicitud) : Bool :=
  r != .concedida

/-- [RGR 47.4] La inadmisión admite recurso, igual que la denegación, y la concesión no. -/
theorem la_inadmision_admite_recurso :
    admiteRecurso .inadmitida = true ∧ admiteRecurso .denegada = true ∧
      admiteRecurso .concedida = false := by
  refine ⟨by decide, by decide, by decide⟩

/-! ### Garantías (arts. 48 a 50) -/

/-- [RGR 48.1] Cuando el solicitante es una Administración pública no se exige garantía. -/
def exigeGarantia (solicitanteEsAdministracionPublica : Bool) : Bool :=
  !solicitanteEsAdministracionPublica

/-- [RGR 48.1] A la Administración pública no se le exige garantía. -/
theorem a_la_administracion_no_se_le_exige_garantia : exigeGarantia true = false := by decide

/-- [RGR 48.1] Al solicitante que no es Administración pública sí se le exige. -/
theorem al_particular_se_le_exige_garantia : exigeGarantia false = true := by decide

/-- [RGR 48.2] Garantía en periodo voluntario: el importe de la deuda más los intereses de demora más un
25 % de la suma de ambas partidas. -/
def garantiaEnPeriodoVoluntario (deuda intereses : Centimos) : Centimos :=
  let suma := deuda + intereses
  suma + aplicarPorcentaje suma 25

/-- [RGR 48.2] Garantía en periodo ejecutivo: el importe aplazado con el recargo del periodo ejecutivo más
los intereses de demora más un 5 % de la suma de ambas partidas. -/
def garantiaEnPeriodoEjecutivo (importeAplazadoConRecargo intereses : Centimos) : Centimos :=
  let suma := importeAplazadoConRecargo + intereses
  suma + aplicarPorcentaje suma 5

/-- [RGR 48.2] Importe de la garantía según el periodo en que se solicita: en ejecutivo el importe
aplazado incluye el recargo del periodo ejecutivo. -/
def importeDeLaGarantia (periodo : PeriodoDeIngreso) (principal recargo intereses : Centimos) :
    Centimos :=
  match periodo with
  | .voluntario => garantiaEnPeriodoVoluntario principal intereses
  | .ejecutivo => garantiaEnPeriodoEjecutivo (principal + recargo) intereses

/-- [RGR 48.2] La garantía del periodo voluntario cubre la deuda y los intereses. -/
theorem la_garantia_del_voluntario_cubre_la_deuda_y_los_intereses (deuda intereses : Centimos) :
    deuda + intereses ≤ garantiaEnPeriodoVoluntario deuda intereses := by
  unfold garantiaEnPeriodoVoluntario
  exact Nat.le_add_right (deuda + intereses) (aplicarPorcentaje (deuda + intereses) 25)

/-- [RGR 48.2] La garantía del periodo ejecutivo cubre el importe aplazado con el recargo y los
intereses. -/
theorem la_garantia_del_ejecutivo_cubre_el_importe_y_los_intereses
    (importeAplazadoConRecargo intereses : Centimos) :
    importeAplazadoConRecargo + intereses ≤ garantiaEnPeriodoEjecutivo importeAplazadoConRecargo intereses := by
  unfold garantiaEnPeriodoEjecutivo
  exact Nat.le_add_right (importeAplazadoConRecargo + intereses)
    (aplicarPorcentaje (importeAplazadoConRecargo + intereses) 5)

/-- [RGR 48.2] Con la misma base, la garantía del periodo voluntario nunca es menor que la del ejecutivo:
el 25 % supera al 5 %. -/
theorem la_garantia_del_voluntario_no_es_menor_que_la_del_ejecutivo (base intereses : Centimos) :
    garantiaEnPeriodoEjecutivo base intereses ≤ garantiaEnPeriodoVoluntario base intereses := by
  unfold garantiaEnPeriodoEjecutivo garantiaEnPeriodoVoluntario
  exact Nat.add_le_add_left
    (Nat.div_le_div_right (Nat.mul_le_mul_left (base + intereses) (by decide : 5 ≤ 25)))
    (base + intereses)

/-- [RGR 48.2] La garantía crece con el importe aplazado, de modo que el recargo del periodo ejecutivo
nunca la reduce. -/
theorem la_garantia_crece_con_el_importe_aplazado {a b intereses : Centimos} (h : a ≤ b) :
    garantiaEnPeriodoEjecutivo a intereses ≤ garantiaEnPeriodoEjecutivo b intereses := by
  unfold garantiaEnPeriodoEjecutivo
  refine Nat.add_le_add (Nat.add_le_add h (Nat.le_refl intereses)) ?_
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 5 (Nat.add_le_add h (Nat.le_refl intereses)))

/-- [RGR 48.2] El recargo del periodo ejecutivo no reduce la garantía: entra en su base. -/
theorem el_recargo_no_reduce_la_garantia (principal recargo intereses : Centimos) :
    garantiaEnPeriodoEjecutivo principal intereses ≤
      garantiaEnPeriodoEjecutivo (principal + recargo) intereses :=
  la_garantia_crece_con_el_importe_aplazado (Nat.le_add_right principal recargo)

/-- [RGR 48.2] Sobre una deuda de 1.000 € y 100 € de intereses, la garantía en periodo voluntario es
1.375 €. -/
theorem la_garantia_del_voluntario_sobre_mil_euros :
    garantiaEnPeriodoVoluntario (euros 1000) (euros 100) = euros 1375 := by decide

/-- [RGR 48.2] Sobre un importe aplazado de 1.200 € y 100 € de intereses, la garantía en periodo
ejecutivo es 1.365 €. -/
theorem la_garantia_del_ejecutivo_sobre_mil_doscientos_euros :
    garantiaEnPeriodoEjecutivo (euros 1200) (euros 100) = euros 1365 := by decide

/-- [RGR 48.2] Para el mismo importe e intereses, la garantía del voluntario supera a la del ejecutivo. -/
theorem la_garantia_del_voluntario_supera_a_la_del_ejecutivo :
    garantiaEnPeriodoEjecutivo (euros 1000) (euros 100) <
      garantiaEnPeriodoVoluntario (euros 1000) (euros 100) := by decide

/-- [RGR 48.2] El mismo principal en periodo ejecutivo, con su recargo, exige más garantía que sin él. -/
theorem el_recargo_encarece_la_garantia :
    garantiaEnPeriodoEjecutivo (euros 1000) 0 < garantiaEnPeriodoEjecutivo (euros 1200) 0 := by decide

/-- [RGR 48.2] La garantía del periodo voluntario sobre una deuda de 1.000 € sin intereses es 1.250 €. -/
theorem la_garantia_sin_intereses :
    garantiaEnPeriodoVoluntario (euros 1000) 0 = euros 1250 := by decide

/-- [RGR 48.3] Modalidades de garantía en los fraccionamientos. -/
inductive ModalidadGarantia where
  /-- [RGR 48.3] Una única garantía para la totalidad de las fracciones. -/
  | unicaParaTodas
  /-- [RGR 48.3] Garantías parciales e independientes para una o varias fracciones. -/
  | parcialesEIndependientes
  deriving Repr, DecidableEq

/-- [RGR 48.3] La garantía única responde de todas las fracciones; la parcial e independiente, sólo de las
suyas. -/
def alcanzaTodasLasFracciones : ModalidadGarantia → Bool
  | .unicaParaTodas => true
  | .parcialesEIndependientes => false

/-- [RGR 48.3] La garantía única responde de todas las fracciones y la parcial no. -/
theorem la_garantia_unica_alcanza_todas_las_fracciones :
    alcanzaTodasLasFracciones .unicaParaTodas = true ∧
      alcanzaTodasLasFracciones .parcialesEIndependientes = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 48.5] Vigencia mínima de la garantía, en meses: el vencimiento del plazo o plazos garantizados más
seis meses, con la bifurcación de `Criterios`. -/
def vigenciaMinimaDeLaGarantia (c : Criterios) (primerPlazo ultimoPlazo : Nat) : Nat :=
  if c.vigenciaGarantiaSeMideRespectoDelUltimoPlazo then ultimoPlazo + 6 else primerPlazo + 6

/-- [RGR 48.5] La garantía debe vivir siempre al menos seis meses más allá de un plazo. -/
theorem la_garantia_excede_al_menos_seis_meses (c : Criterios) (primerPlazo ultimoPlazo : Nat) :
    6 ≤ vigenciaMinimaDeLaGarantia c primerPlazo ultimoPlazo := by
  unfold vigenciaMinimaDeLaGarantia
  split <;> exact Nat.le_add_left 6 _

/-- [RGR 48.5] Con plazos al mes 12 y al mes 24, la lectura adoptada exige vigencia hasta el mes 30. -/
theorem la_garantia_se_mide_por_el_ultimo_plazo :
    vigenciaMinimaDeLaGarantia {} 12 24 = 30 := by decide

/-- [RGR 48.5] Con la otra lectura bastaría el mes 18. -/
theorem con_la_otra_lectura_bastaria_el_primer_plazo :
    vigenciaMinimaDeLaGarantia { vigenciaGarantiaSeMideRespectoDelUltimoPlazo := false } 12 24 = 18 := by
  decide

/-- [RGR 48.5] Las dos lecturas del criterio no exigen la misma vigencia. -/
theorem las_dos_lecturas_de_la_vigencia_discrepan :
    vigenciaMinimaDeLaGarantia {} 12 24 ≠
      vigenciaMinimaDeLaGarantia { vigenciaGarantiaSeMideRespectoDelUltimoPlazo := false } 12 24 := by
  decide

/-- [RGR 48.5] Con un solo plazo las dos lecturas coinciden. -/
theorem con_un_solo_plazo_las_dos_lecturas_coinciden (p : Nat) :
    vigenciaMinimaDeLaGarantia {} p p =
      vigenciaMinimaDeLaGarantia { vigenciaGarantiaSeMideRespectoDelUltimoPlazo := false } p p := by
  unfold vigenciaMinimaDeLaGarantia
  simp

/-- [RGR 48.4] Plazo para aportar garantías complementarias, en días. -/
def diasComplementoDeGarantia : Nat := 10

/-- [RGR 48.4] Si la valoración del bien es insuficiente y no se trata de un supuesto de dispensa, se
requiere al solicitante para que complemente la garantía o acredite la imposibilidad. -/
def procedeRequerirComplemento (valoracionInsuficiente esSupuestoDeDispensa : Bool) : Bool :=
  valoracionInsuficiente && !esSupuestoDeDispensa

/-- [RGR 48.4] La insuficiencia de la garantía obliga a requerir el complemento. -/
theorem la_insuficiencia_obliga_a_requerir_complemento :
    procedeRequerirComplemento true false = true := by decide

/-- [RGR 48.4] En los supuestos de dispensa no se requiere complemento por esa vía. -/
theorem en_la_dispensa_no_se_requiere_complemento :
    procedeRequerirComplemento true true = false := by decide

/-- [RGR 48.4] Con garantía suficiente no hay requerimiento. -/
theorem con_garantia_suficiente_no_hay_requerimiento :
    procedeRequerirComplemento false false = false := by decide

/-- [RGR 48.6] Plazo para formalizar la garantía, en meses, desde el día siguiente a la notificación del
acuerdo de concesión. -/
def mesesFormalizacionGarantia : Nat := 2

/-- [RGR 48.6] La eficacia de la concesión queda condicionada a la formalización de la garantía. -/
def laConcesionEsEficaz (garantiaFormalizada : Bool) : Bool :=
  garantiaFormalizada

/-- [RGR 48.6] Sin formalizar la garantía la concesión no es eficaz. -/
theorem sin_formalizacion_no_hay_eficacia : laConcesionEsEficaz false = false := rfl

/-- [RGR 48.6] Formalizada la garantía, la concesión despliega sus efectos. -/
theorem con_formalizacion_hay_eficacia : laConcesionEsEficaz true = true := rfl

/-- [RGR 48.7] Consecuencias de no formalizar la garantía en dos meses. -/
inductive ConsecuenciaNoFormalizar where
  /-- [RGR 48.7.a)] Se inicia el periodo ejecutivo al día siguiente y se exigen principal y recargo. -/
  | periodoEjecutivoYRecargo
  /-- [RGR 48.7.b)] Continúa el procedimiento de apremio ya iniciado. -/
  | continuaElApremio
  deriving Repr, DecidableEq

/-- [RGR 48.7] La falta de formalización se resuelve según el periodo de la solicitud. -/
def consecuenciaDeNoFormalizar : PeriodoDeIngreso → ConsecuenciaNoFormalizar
  | .voluntario => .periodoEjecutivoYRecargo
  | .ejecutivo => .continuaElApremio

/-- [RGR 48.7.a)] En periodo voluntario, la falta de formalización abre el periodo ejecutivo. -/
theorem la_falta_de_formalizacion_en_voluntario_abre_el_apremio :
    consecuenciaDeNoFormalizar .voluntario = .periodoEjecutivoYRecargo := rfl

/-- [RGR 48.7.b)] En periodo ejecutivo no se abre nada nuevo: continúa el apremio. -/
theorem la_falta_de_formalizacion_en_ejecutivo_continua_el_apremio :
    consecuenciaDeNoFormalizar .ejecutivo = .continuaElApremio := rfl

/-- [RGR 48.9] Las garantías se liberan de inmediato con el pago total de la deuda garantizada, incluidos
recargos, intereses y costas. -/
def procedeLiberarLaGarantia (pagadaLaDeudaGarantizadaConRecargosInteresesYCostas : Bool) : Bool :=
  pagadaLaDeudaGarantizadaConRecargosInteresesYCostas

/-- [RGR 48.9] Pagada la deuda garantizada con sus recargos, intereses y costas, la garantía se libera. -/
theorem pagada_la_deuda_se_libera_la_garantia :
    procedeLiberarLaGarantia true = true := rfl

/-- [RGR 48.9] Con garantías parciales e independientes, la liberación se hace por cada una cuando se
satisfacen los plazos que garantiza. -/
def seLiberaTodaLaGarantiaAlPagar : ModalidadGarantia → Bool
  | .unicaParaTodas => true
  | .parcialesEIndependientes => false

/-- [RGR 48.9] Con garantías parciales no se libera todo el conjunto al pagar una fracción. -/
theorem con_garantias_parciales_no_se_libera_todo :
    seLiberaTodaLaGarantiaAlPagar .parcialesEIndependientes = false := rfl

/-- [RGR 49.1] Procede la medida cautelar en sustitución de la garantía si su constitución es excesivamente
onerosa, salvo que sea posible el embargo de los bienes conforme a los arts. 75 a 93; y si los bienes son
inscribibles en un registro público, la concesión exige la inscripción previa. -/
def procedeMedidaCautelarEnSustitucion (posibleEmbargoPorLosArts75a93 : Bool)
    (bienInscribibleEnRegistroPublico previamenteInscrito : Bool) : Bool :=
  !posibleEmbargoPorLosArts75a93 && (!bienInscribibleEnRegistroPublico || previamenteInscrito)

/-- [RGR 49.1] Si cabe el embargo conforme a los arts. 75 a 93, la medida cautelar se deniega. -/
theorem con_embargo_posible_se_deniega_la_medida_cautelar :
    procedeMedidaCautelarEnSustitucion true false false = false := by decide

/-- [RGR 49.1] Si el bien es inscribible y no está inscrito, la medida cautelar no se concede. -/
theorem sin_inscripcion_previa_no_hay_medida_cautelar :
    procedeMedidaCautelarEnSustitucion false true false = false := by decide

/-- [RGR 49.1] Inscrito el bien, la medida cautelar procede. -/
theorem con_inscripcion_previa_procede_la_medida_cautelar :
    procedeMedidaCautelarEnSustitucion false true true = true := by decide

/-- [RGR 49.1] Sobre bienes no inscribibles y sin embargo posible, la medida cautelar procede sin más. -/
theorem sobre_bienes_no_inscribibles_procede_la_medida_cautelar :
    procedeMedidaCautelarEnSustitucion false false false = true := by decide

/-- [RGR 49.1] Antes de ejecutar la garantía, la medida cautelar debe convertirse en definitiva en el
procedimiento de apremio. -/
def exigeConversionEnDefinitiva (hayMedidaCautelar : Bool) : Bool :=
  hayMedidaCautelar

/-- [RGR 49.1] Con medida cautelar hay que convertirla antes de ejecutar. -/
theorem con_medida_cautelar_hay_que_convertirla :
    exigeConversionEnDefinitiva true = true := rfl

/-- [RGR 50.1] La dispensa exige que el órgano competente investigue la existencia de bienes o derechos
susceptibles de garantizar la deuda; si aparecen, se requiere al solicitante para que los aporte. -/
def procedeRequerirBienesTrasLaInvestigacion (aparecenBienes : Bool) : Bool :=
  aparecenBienes

/-- [RGR 50.1] Sin bienes conocidos no hay requerimiento de aportación. -/
theorem sin_bienes_no_hay_requerimiento_de_aportacion :
    procedeRequerirBienesTrasLaInvestigacion false = false := rfl

/-- [RGR 50.2] Plazo de alegaciones cuando la Administración conoce de oficio la modificación de las
circunstancias, en días. -/
def diasAlegacionesDispensa : Nat := 15

/-- [RGR 50.2] Concedida la dispensa, el solicitante debe comunicar cualquier variación económica o
patrimonial que permita garantizar la deuda. -/
def debeComunicarVariaciones (dispensaConcedida : Bool) : Bool :=
  dispensaConcedida

/-- [RGR 50.2] Sin dispensa no hay deber de comunicar variaciones. -/
theorem sin_dispensa_no_hay_deber_de_comunicar :
    debeComunicarVariaciones false = false := rfl

/-- [RGR 50.2] Si durante la vigencia se reparten beneficios, antes del reparto debe constituirse la
garantía de las obligaciones pendientes. -/
def exigeGarantiaAntesDelRepartoDeBeneficios (hayRepartoDeBeneficios : Bool) : Bool :=
  hayRepartoDeBeneficios

/-- [RGR 50.2] El reparto de beneficios obliga a constituir garantía previamente. -/
theorem el_reparto_de_beneficios_exige_garantia_previa :
    exigeGarantiaAntesDelRepartoDeBeneficios true = true := rfl

/-- [RGR 50.2] El incumplimiento del deber de constituir garantía tiene las mismas consecuencias que la
falta de formalización de la garantía del art. 48. -/
theorem el_incumplimiento_de_la_dispensa_se_rige_por_el_48 :
    consecuenciaDeNoFormalizar .voluntario = .periodoEjecutivoYRecargo := rfl

/-- [RGR 50.3] En los fraccionamientos con dispensa parcial, la garantía parcial queda afecta a la totalidad
de las fracciones incorporadas al acuerdo y su impago se rige por el art. 54.2. -/
def laGarantiaParcialAlcanzaTodasLasFracciones (dispensaParcial : Bool) : Bool :=
  dispensaParcial

/-- [RGR 50.3] Con dispensa parcial la garantía parcial responde de todas las fracciones del acuerdo. -/
theorem la_dispensa_parcial_extiende_la_garantia_a_todas_las_fracciones :
    laGarantiaParcialAlcanzaTodasLasFracciones true = true := rfl

/-- [RGR 50.3] La dispensa parcial convierte en única, a efectos del art. 54.2, la garantía que el
solicitante ofrece. -/
theorem la_dispensa_parcial_equipara_las_modalidades :
    laGarantiaParcialAlcanzaTodasLasFracciones true =
      alcanzaTodasLasFracciones .unicaParaTodas := rfl

/-! ### Tramitación, resolución e intereses (arts. 51 a 53) -/

/-- [RGR 51.1] La tramitación examina la falta de liquidez, la capacidad de generar recursos y la
suficiencia e idoneidad de las garantías, o verifica las condiciones de la dispensa, y formula propuesta
de resolución. -/
structure Tramitacion where
  /-- [RGR 51.1] Se examinó la falta de liquidez y la capacidad para generar recursos. -/
  examenDeLiquidezYCapacidad : Bool
  /-- [RGR 51.1] Se valoró la suficiencia e idoneidad de la garantía, o las condiciones de la dispensa. -/
  valoracionDeLaGarantia : Bool
  /-- [RGR 51.1] Se formuló propuesta de resolución. -/
  propuestaDeResolucion : Bool
  deriving Repr, DecidableEq

/-- [RGR 51.1] La tramitación está completa con los tres trámites. -/
def Tramitacion.esCompleta (t : Tramitacion) : Bool :=
  t.examenDeLiquidezYCapacidad && t.valoracionDeLaGarantia && t.propuestaDeResolucion

/-- [RGR 51.1] Sin propuesta de resolución la tramitación no está completa. -/
theorem sin_propuesta_la_tramitacion_esta_incompleta :
    ({ examenDeLiquidezYCapacidad := true, valoracionDeLaGarantia := true,
        propuestaDeResolucion := false } : Tramitacion).esCompleta = false := by decide

/-- [RGR 51.1] Con los tres trámites la tramitación está completa. -/
theorem la_tramitacion_con_los_tres_tramites_esta_completa :
    ({ examenDeLiquidezYCapacidad := true, valoracionDeLaGarantia := true,
        propuestaDeResolucion := true } : Tramitacion).esCompleta = true := by decide

/-- [RGR 51.2] Durante la tramitación el deudor debe pagar el plazo o fracción propuestos, y el
incumplimiento de cualquiera de esos pagos permite denegar la solicitud por dificultades
económico-financieras de carácter estructural. -/
def permiteDenegarPorDificultadesEstructurales (incumplidoAlgunPagoPropuesto : Bool) : Bool :=
  incumplidoAlgunPagoPropuesto

/-- [RGR 51.2] El impago de los plazos propuestos permite denegar por dificultades estructurales. -/
theorem el_impago_propuesto_permite_denegar :
    permiteDenegarPorDificultadesEstructurales true = true := rfl

/-- [RGR 51.2] Pagados los plazos propuestos no hay motivo de denegación por esa causa. -/
theorem pagados_los_plazos_no_hay_motivo_de_denegacion :
    permiteDenegarPorDificultadesEstructurales false = false := rfl

/-- [RGR 51.3] Si durante la tramitación el interesado ingresa la deuda, se liquidan intereses de demora
desde el día siguiente al vencimiento del plazo voluntario hasta la fecha del ingreso. -/
def diasDeInteresPorIngresoDuranteLaTramitacion (diaFinDelPlazoVoluntario diaDelIngreso : Nat) : Nat :=
  diaDelIngreso - diaFinDelPlazoVoluntario

/-- [RGR 51.3] Ingresada la deuda 30 días después del vencimiento voluntario, se liquidan 30 días de
intereses. -/
theorem los_dias_de_interes_del_ingreso_en_tramitacion (dia : Nat) :
    diasDeInteresPorIngresoDuranteLaTramitacion dia (dia + 30) = 30 := by
  unfold diasDeInteresPorIngresoDuranteLaTramitacion
  exact Nat.add_sub_cancel_left dia 30

/-- [RGR 51.3] El ingreso simultáneo al vencimiento voluntario no devenga intereses. -/
theorem el_ingreso_al_vencimiento_no_devenga_intereses (dia : Nat) :
    diasDeInteresPorIngresoDuranteLaTramitacion dia dia = 0 := by
  unfold diasDeInteresPorIngresoDuranteLaTramitacion
  exact Nat.sub_self dia

/-- [RGR 51.3] Cada pago del calendario provisional se imputa a la cancelación del principal de la deuda
aplazada. -/
def imputacionDelPagoDelCalendario (importeDelPago principalPendiente : Centimos) : Centimos :=
  restarSinNegativo principalPendiente importeDelPago

/-- [RGR 51.3] Un pago de 100 € sobre 1.000 € de principal deja 900 € pendientes. -/
theorem la_imputacion_al_principal :
    imputacionDelPagoDelCalendario (euros 100) (euros 1000) = euros 900 := by decide

/-- [RGR 51.3] El pago mayor que el principal pendiente no deja saldo negativo. -/
theorem la_imputacion_no_deja_saldo_negativo (p : Centimos) :
    imputacionDelPagoDelCalendario (p + 1) p = 0 := by
  unfold imputacionDelPagoDelCalendario restarSinNegativo
  exact Nat.sub_eq_zero_of_le (Nat.le_succ p)

/-- [RGR 51.3] El pago se imputa al principal, no a los intereses: pagados 100 €, el principal baja 100 €. -/
theorem el_pago_reduce_el_principal (p importe : Centimos) (h : importe ≤ p) :
    p - imputacionDelPagoDelCalendario importe p = importe := by
  unfold imputacionDelPagoDelCalendario restarSinNegativo
  exact Nat.sub_sub_self h

/-- [RGR 52.1] Los vencimientos de los plazos deben coincidir con los días 5 o 20 del mes. -/
def esDiaDeVencimiento (dia : Nat) : Bool :=
  dia == 5 || dia == 20

/-- [RGR 52.1] El día 5 es día de vencimiento. -/
theorem el_dia_cinco_es_vencimiento : esDiaDeVencimiento 5 = true := by decide

/-- [RGR 52.1] El día 20 es día de vencimiento. -/
theorem el_dia_veinte_es_vencimiento : esDiaDeVencimiento 20 = true := by decide

/-- [RGR 52.1] El día 6 no es día de vencimiento. -/
theorem el_dia_seis_no_es_vencimiento : esDiaDeVencimiento 6 = false := by decide

/-- [RGR 52.1] El día 19, víspera del 20, tampoco es día de vencimiento. -/
theorem el_dia_diecinueve_no_es_vencimiento : esDiaDeVencimiento 19 = false := by decide

/-- [RGR 52.2] El acuerdo no puede acumular en una misma fracción deudas que estuviesen en distinto periodo
de ingreso al presentarse la solicitud. -/
def sePuedenAcumularEnLaMismaFraccion (hayDeudasEnVoluntarioYEnEjecutivo : Bool) : Bool :=
  !hayDeudasEnVoluntarioYEnEjecutivo

/-- [RGR 52.2] No se acumulan en la misma fracción deudas de distinto periodo. -/
theorem no_se_acumulan_deudas_de_distinto_periodo :
    sePuedenAcumularEnLaMismaFraccion true = false := by decide

/-- [RGR 52.2] Deudas del mismo periodo sí se acumulan en una fracción. -/
theorem las_deudas_del_mismo_periodo_si_se_acumulan :
    sePuedenAcumularEnLaMismaFraccion false = true := by decide

/-- [RGR 52.2] Primero se satisfacen las fracciones que incluyan deudas ya en periodo ejecutivo. -/
def ordenDeLasFracciones : PeriodoDeIngreso → Nat
  | .ejecutivo => 1
  | .voluntario => 2

/-- [RGR 52.2] Las fracciones con deudas del periodo ejecutivo se pagan antes. -/
theorem primero_las_fracciones_del_ejecutivo :
    ordenDeLasFracciones .ejecutivo < ordenDeLasFracciones .voluntario := by decide

/-- [RGR 52.6] Plazo para notificar la resolución, en meses. -/
def mesesResolucionSolicitud : Nat := 6

/-- [RGR 52.6] Transcurridos los seis meses sin notificación, la solicitud puede tenerse por desestimada
(silencio negativo). -/
def silencioDeLaSolicitudEsDesestimatorio (mesesTranscurridos : Nat) : Bool :=
  decide (mesesResolucionSolicitud < mesesTranscurridos)

/-- [RGR 52.6] Notificada la resolución a los seis meses, no hay silencio negativo. -/
theorem a_los_seis_meses_no_hay_silencio :
    silencioDeLaSolicitudEsDesestimatorio 6 = false := by decide

/-- [RGR 52.6] Al séptimo mes la solicitud se entiende desestimada. -/
theorem al_septimo_mes_la_solicitud_se_entiende_desestimada :
    silencioDeLaSolicitudEsDesestimatorio 7 = true := by decide

/-- [RGR 52.6] El silencio del art. 52.6 es negativo: no concede lo pedido. -/
def elSilencioConcedeLaSolicitud : Bool := false

/-- [RGR 52.6] El silencio no concede: sólo permite recurrir o esperar la resolución expresa. -/
theorem el_silencio_no_concede_la_solicitud : elSilencioConcedeLaSolicitud = false := rfl

/-- [RGR 52.4] Consecuencias de la denegación. -/
inductive ConsecuenciaDenegacion where
  /-- [RGR 52.4.a)] Se abre el plazo del art. 62.2 y, de no ingresarse, el periodo ejecutivo. -/
  | plazoDeIngreso62_2YDespuesApremio
  /-- [RGR 52.4.b)] Se inicia el apremio —o se continúa— sin nuevo plazo. -/
  | seIniciaOContinuaElApremio
  deriving Repr, DecidableEq

/-- [RGR 52.4.a)] Denegada la solicitud presentada en periodo voluntario, con la notificación se abre el
plazo de ingreso del art. 62.2 de la Ley 58/2003 y, si no se ingresa, comienza el periodo ejecutivo. -/
def consecuenciaDeLaDenegacion : PeriodoDeIngreso → ConsecuenciaDenegacion
  | .voluntario => .plazoDeIngreso62_2YDespuesApremio
  | .ejecutivo => .seIniciaOContinuaElApremio

/-- [RGR 52.4.a)] En periodo voluntario la denegación abre un nuevo plazo de ingreso. -/
theorem la_denegacion_en_voluntario_abre_plazo_de_ingreso :
    consecuenciaDeLaDenegacion .voluntario = .plazoDeIngreso62_2YDespuesApremio := rfl

/-- [RGR 52.4] La denegación no se tramita igual en los dos periodos. -/
theorem la_denegacion_no_se_tramita_igual_en_los_dos_periodos :
    consecuenciaDeLaDenegacion .voluntario ≠ consecuenciaDeLaDenegacion .ejecutivo := by decide

/-- [RGR 52.3] La notificación de la concesión advierte de los efectos de no constituir la garantía y de la
falta de pago, e incorpora el cálculo de intereses de cada plazo. -/
structure NotificacionDeLaConcesion where
  /-- [RGR 52.3] Advierte de los efectos del art. 48 (no formalizar la garantía). -/
  advertenciaDel48 : Bool
  /-- [RGR 52.3] Advierte de los efectos del art. 54 (falta de pago). -/
  advertenciaDel54 : Bool
  /-- [RGR 52.3] Incorpora el cálculo de intereses de demora de cada plazo. -/
  calculoDeIntereses : Bool
  deriving Repr, DecidableEq

/-- [RGR 52.3] La notificación de la concesión está completa con las dos advertencias y el cálculo. -/
def NotificacionDeLaConcesion.esCompleta (n : NotificacionDeLaConcesion) : Bool :=
  n.advertenciaDel48 && n.advertenciaDel54 && n.calculoDeIntereses

/-- [RGR 52.3] Sin el cálculo de intereses la notificación de la concesión está incompleta. -/
theorem la_notificacion_de_la_concesion_sin_intereses_esta_incompleta :
    ({ advertenciaDel48 := true, advertenciaDel54 := true, calculoDeIntereses := false } :
      NotificacionDeLaConcesion).esCompleta = false := by decide

/-- [RGR 52.3] La notificación con los tres extremos está completa. -/
theorem la_notificacion_de_la_concesion_completa :
    ({ advertenciaDel48 := true, advertenciaDel54 := true, calculoDeIntereses := true } :
      NotificacionDeLaConcesion).esCompleta = true := by decide

/-- [RGR 52.3] La modificación de las condiciones de un acuerdo ya concedido no tiene efectos suspensivos. -/
def laModificacionTieneEfectosSuspensivos : Bool :=
  false

/-- [RGR 52.3] Pedir la modificación de las condiciones no suspende el acuerdo. -/
theorem la_modificacion_no_suspende : laModificacionTieneEfectosSuspensivos = false := rfl

/-- [RGR 53.1] [RGR 53.2] Base de los intereses del aplazamiento o fraccionamiento: el importe aplazado sin
el recargo del periodo ejecutivo, aunque la solicitud se presentara en periodo ejecutivo. -/
def baseDeLosIntereses : PeriodoDeIngreso → Centimos → Centimos → Centimos
  | .voluntario, principal, _ => principal
  | .ejecutivo, principal, _ => principal

/-- [RGR 53.1] En periodo ejecutivo la base de los intereses no incluye el recargo. -/
theorem la_base_de_los_intereses_excluye_el_recargo (principal recargo : Centimos) :
    baseDeLosIntereses .ejecutivo principal recargo = principal := rfl

/-- [RGR 53.1] Si se incluyera el recargo, la base sería mayor: la exclusión tiene efecto económico. -/
theorem incluir_el_recargo_agrandaria_la_base (principal recargo : Centimos) (h : 0 < recargo) :
    baseDeLosIntereses .ejecutivo principal recargo < principal + recargo := by
  rw [la_base_de_los_intereses_excluye_el_recargo]
  exact Nat.lt_add_of_pos_right h

/-- [RGR 53.1] Días de devengo de los intereses del aplazamiento: desde el día siguiente al vencimiento del
plazo voluntario hasta el vencimiento del plazo concedido. -/
def diasDeInteresDelAplazamiento (diaFinDelPlazoVoluntario diaVencimientoConcedido : Nat) : Nat :=
  diaVencimientoConcedido - diaFinDelPlazoVoluntario

/-- [RGR 53.1] Un aplazamiento que vence 200 días después del fin del plazo voluntario devenga 200 días de
interés. -/
theorem los_dias_de_interes_del_aplazamiento :
    diasDeInteresDelAplazamiento 100 300 = 200 := by decide

/-- [RGR 53.1] Un plazo concedido que vence antes devenga menos intereses: el aplazamiento se calcula hasta
el vencimiento concedido y no más allá. -/
theorem menos_plazo_concedido_menos_intereses (base : Centimos) (tipo : PuntosBasicos) :
    interesDemora (baseDeLosIntereses .voluntario base 0) tipo
        (diasDeInteresDelAplazamiento 100 150) ≤
      interesDemora (baseDeLosIntereses .voluntario base 0) tipo
        (diasDeInteresDelAplazamiento 100 200) := by
  apply interesDemora_monoDias
  unfold diasDeInteresDelAplazamiento
  exact Nat.sub_le_sub_right (by decide : 150 ≤ 200) 100

/-- [RGR 53.2] Intereses del fraccionamiento: se calculan fracción a fracción, cada una desde el día
siguiente al vencimiento del plazo voluntario hasta el vencimiento de esa fracción. -/
def interesDeLaFraccion (base : Centimos) (tipo : PuntosBasicos) (diaFinDelPlazoVoluntario
    diaVencimientoDeLaFraccion : Nat) : Centimos :=
  interesDemora base tipo
    (diasDeInteresDelAplazamiento diaFinDelPlazoVoluntario diaVencimientoDeLaFraccion)

/-- [RGR 53.2] Una fracción de 1.000 € que vence el día 200 devenga los intereses de 100 días. -/
theorem el_interes_de_la_fraccion :
    interesDeLaFraccion (euros 1000) 1000 100 200 = 2739 := by decide

/-- [RGR 53.2] La fracción que vence antes devenga menos intereses que la que vence después, con la misma
base. -/
theorem la_fraccion_que_vence_antes_devenga_menos (base : Centimos) (tipo : PuntosBasicos)
    (diaFinDelPlazoVoluntario primera segunda : Nat) (h : primera ≤ segunda) :
    interesDeLaFraccion base tipo diaFinDelPlazoVoluntario primera ≤
      interesDeLaFraccion base tipo diaFinDelPlazoVoluntario segunda := by
  unfold interesDeLaFraccion diasDeInteresDelAplazamiento
  exact interesDemora_monoDias base tipo (Nat.sub_le_sub_right h diaFinDelPlazoVoluntario)

/-- [RGR 53.2] Intereses devengados por el conjunto de las fracciones, sumados uno a uno. -/
def interesesDeLasFracciones (fracciones : List (Centimos × Nat)) (tipo : PuntosBasicos)
    (diaFinDelPlazoVoluntario : Nat) : Centimos :=
  sumaCentimos (fracciones.map fun f =>
    interesDeLaFraccion f.1 tipo diaFinDelPlazoVoluntario f.2)

/-- [RGR 53.2] Dos fracciones de 500 € que vencen a los 200 y 300 días devengan menos intereses que si
ambas vencieran a los 300. -/
theorem el_fraccionamiento_abarata_los_intereses :
    interesesDeLasFracciones [(euros 500, 200), (euros 500, 300)] 1000 100 <
      interesesDeLasFracciones [(euros 500, 300), (euros 500, 300)] 1000 100 := by decide

/-- [RGR 53.2] Los intereses de cada fracción se pagan junto con ella y no al final del acuerdo. -/
def sePaganLosInteresesConLaFraccion : Bool := true

/-- [RGR 53.2] Los intereses de la fracción se ingresan con la fracción. -/
theorem los_intereses_se_pagan_con_la_fraccion : sePaganLosInteresesConLaFraccion = true := rfl

/-- [RGR 53.3.a)] Denegado el aplazamiento pedido en periodo voluntario, los intereses se liquidan conforme
al art. 52.4: desde el día siguiente al vencimiento voluntario hasta el ingreso. -/
theorem los_intereses_de_la_denegacion_en_voluntario_se_liquidan :
    diasDeInteresPorIngresoDuranteLaTramitacion 100 150 = 50 := by decide

/-- [RGR 53.3.b)] Denegado el aplazamiento pedido en periodo ejecutivo, los intereses se liquidan una vez
realizado el pago, conforme al art. 72: los días se cuentan desde el inicio del periodo ejecutivo. -/
theorem los_intereses_de_la_denegacion_en_ejecutivo_se_cuentan_hasta_el_pago (inicio ingreso : Nat) :
    diasDeInteresPorIngresoDuranteLaTramitacion inicio ingreso = ingreso - inicio := rfl

/-! ### Falta de pago en aplazamientos y fraccionamientos (art. 54) -/

/-- [RGR 54.1.a)] Cuando el aplazamiento se concedió en periodo voluntario y no se paga, se exige el
principal, los intereses hasta el vencimiento concedido y el recargo del periodo ejecutivo sobre la suma de
ambos conceptos. -/
def recargoDel54SobrePrincipalEIntereses (principal intereses : Centimos) (pb : PuntosBasicos) : Centimos :=
  aplicarPB (principal + intereses) pb

/-- [RGR 54.1.a)] El recargo del art. 54.1.a) se calcula sobre principal más intereses: nunca es menor que
el que resultaría de tomarlos por separado. -/
theorem el_recargo_del_54_no_es_menor_que_el_del_principal (principal intereses : Centimos)
    (pb : PuntosBasicos) :
    aplicarPB principal pb ≤ recargoDel54SobrePrincipalEIntereses principal intereses pb := by
  unfold recargoDel54SobrePrincipalEIntereses
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb (Nat.le_add_right principal intereses))

/-- [RGR 54.1.a)] Con 1.000 € de principal, 100 € de intereses y un recargo del 20 %, el recargo son 220 €,
no 200 €. -/
theorem el_recargo_del_54_sobre_principal_e_intereses :
    recargoDel54SobrePrincipalEIntereses (euros 1000) (euros 100) 2000 = euros 220 := by
  decide

/-- [RGR 54.1] Efecto de la falta de pago de un aplazamiento o de una fracción. -/
inductive EfectoDelImpago where
  /-- [RGR 54.1.a)] Se inicia el periodo ejecutivo, se exige principal, intereses y recargo y se inicia el
  apremio. -/
  | periodoEjecutivoConPrincipalInteresesYRecargo
  /-- [RGR 54.1.b)] Continúa el procedimiento de apremio ya iniciado. -/
  | continuaElApremio
  /-- [RGR 54.2.a).2.º] Se inicia el periodo ejecutivo al día siguiente del vencimiento de la fracción
  incumplida. -/
  | periodoEjecutivoAlVencimientoDeLaFraccion
  deriving Repr, DecidableEq

/-- [RGR 54.1] Falta de pago de un aplazamiento: un solo plazo, sin fracciones que vencer. -/
def efectoDelImpagoDeUnAplazamiento : PeriodoDeIngreso → EfectoDelImpago
  | .voluntario => .periodoEjecutivoConPrincipalInteresesYRecargo
  | .ejecutivo => .continuaElApremio

/-- [RGR 54.1.a)] El impago de un aplazamiento concedido en periodo voluntario exige principal, intereses y
recargo. -/
theorem el_impago_del_aplazamiento_en_voluntario_exige_todo :
    efectoDelImpagoDeUnAplazamiento .voluntario =
      .periodoEjecutivoConPrincipalInteresesYRecargo := rfl

/-- [RGR 54.1.b)] El impago de un aplazamiento concedido en periodo ejecutivo sólo continúa el apremio. -/
theorem el_impago_del_aplazamiento_en_ejecutivo_continua_el_apremio :
    efectoDelImpagoDeUnAplazamiento .ejecutivo = .continuaElApremio := rfl

/-- [RGR 54.1] El aplazamiento sólo tiene un plazo: el impago no puede arrastrar otras fracciones. -/
theorem el_aplazamiento_no_tiene_fracciones_que_vencer :
    efectoDelImpagoDeUnAplazamiento .voluntario ≠ efectoDelImpagoDeUnAplazamiento .ejecutivo := by
  decide

/-- [RGR 54.2] [RGR 54.3] Alcance del impago de una fracción según la garantía constituida y el periodo de
las deudas que incluye. -/
inductive AlcanceDelImpago where
  /-- [RGR 54.2.a)] [RGR 54.2.b), párrafo 2.º] Con dispensa total o garantía sobre el conjunto, el
  incumplimiento arrastra el acuerdo entero: las restantes fracciones quedan exigibles. -/
  | vencenLasRestantesFracciones
  /-- [RGR 54.2.b), párrafo 1.º] Sin ese impago, sólo se apremia la fracción incumplida. -/
  | soloLaFraccionIncumplida
  /-- [RGR 54.3.a)] Con garantía parcial e independiente, se vencen las fracciones a las que alcanza esa
  garantía. -/
  | vencenLasFraccionesDeLaGarantiaParcial
  /-- [RGR 54.3, último párrafo] Las demás fracciones siguen vigentes. -/
  | soloLaFraccionIncumplidaYLasDeSuGarantia
  deriving Repr, DecidableEq

/-- [RGR 54.2] [RGR 54.3] Alcance del impago de una fracción: depende de si la garantía es única o parcial e
independiente, del periodo en que estaban las deudas de la fracción incumplida al presentarse la solicitud
y de si el obligado ingresó lo exigido por ella. -/
def alcanceDelImpagoDeUnaFraccion :
    ModalidadGarantia → PeriodoDeIngreso → Bool → AlcanceDelImpago
  | .unicaParaTodas, .ejecutivo, _ => .vencenLasRestantesFracciones
  | .unicaParaTodas, .voluntario, true => .soloLaFraccionIncumplida
  | .unicaParaTodas, .voluntario, false => .vencenLasRestantesFracciones
  | .parcialesEIndependientes, .ejecutivo, _ => .vencenLasFraccionesDeLaGarantiaParcial
  | .parcialesEIndependientes, .voluntario, true => .soloLaFraccionIncumplidaYLasDeSuGarantia
  | .parcialesEIndependientes, .voluntario, false => .vencenLasFraccionesDeLaGarantiaParcial

/-- [RGR 54.2.a).1.º] Si la fracción incumplida incluye deudas que ya estaban en periodo ejecutivo, todo el
acuerdo se cae: se continúa el apremio de las de esas deudas y las que estaban en voluntario entran en
ejecutivo al día siguiente del vencimiento de la fracción. -/
theorem con_la_fraccion_en_ejecutivo_se_cae_el_acuerdo :
    alcanceDelImpagoDeUnaFraccion .unicaParaTodas .ejecutivo true = .vencenLasRestantesFracciones := rfl

/-- [RGR 54.2.b)] Con garantía sobre el conjunto de las fracciones, no ingresar lo exigido vence el resto
del acuerdo. -/
theorem con_garantia_unica_el_impago_vence_el_resto :
    alcanceDelImpagoDeUnaFraccion .unicaParaTodas .voluntario false = .vencenLasRestantesFracciones := rfl

/-- [RGR 54.3] Con garantías parciales e independientes, el impago no alcanza a las fracciones que no cubre
esa garantía: el acuerdo permanece vigente para ellas. -/
theorem con_garantias_parciales_el_impago_no_alcanza_a_las_demas :
    alcanceDelImpagoDeUnaFraccion .parcialesEIndependientes .voluntario false =
        .vencenLasFraccionesDeLaGarantiaParcial ∧
      alcanceDelImpagoDeUnaFraccion .parcialesEIndependientes .voluntario false ≠
        .vencenLasRestantesFracciones := by
  refine ⟨rfl, by decide⟩

/-- [RGR 54.3.a)] Con garantía parcial e independiente, la fracción con deudas en ejecutivo sólo vence las
fracciones a las que alcanza esa garantía. -/
theorem con_garantia_parcial_y_deudas_en_ejecutivo_vencen_solo_las_garantizadas :
    alcanceDelImpagoDeUnaFraccion .parcialesEIndependientes .ejecutivo false =
      .vencenLasFraccionesDeLaGarantiaParcial := rfl

/-- [RGR 54.2.b)] Ingresado lo exigido, sólo se apremia la fracción incumplida. -/
theorem ingresado_lo_exigido_solo_se_apremia_la_fraccion :
    alcanceDelImpagoDeUnaFraccion .unicaParaTodas .voluntario true = .soloLaFraccionIncumplida := rfl

/-- [RGR 54.3] Con garantía parcial e independiente el impago afecta sólo a las fracciones garantizadas,
también cuando el obligado no ingresa lo exigido. -/
theorem la_garantia_parcial_limita_el_vencimiento :
    alcanceDelImpagoDeUnaFraccion .parcialesEIndependientes .voluntario false ≠
      alcanceDelImpagoDeUnaFraccion .unicaParaTodas .voluntario false := by
  decide

/-- [RGR 54.2.a).1.º] Si la fracción incumplida incluye deudas que ya estaban en periodo ejecutivo, para
todas las de ese periodo se continúa el apremio. -/
def consecuenciaParaLasDeudasEnEjecutivo : EfectoDelImpago :=
  .continuaElApremio

/-- [RGR 54.2.a).1.º] Las deudas ya en periodo ejecutivo continúan su apremio. -/
theorem las_deudas_en_ejecutivo_continuan_su_apremio :
    consecuenciaParaLasDeudasEnEjecutivo = .continuaElApremio := rfl

/-- [RGR 54.2.a).2.º] Para las deudas que estaban en periodo voluntario, el periodo ejecutivo arranca al día
siguiente del vencimiento de la fracción incumplida. -/
def consecuenciaParaLasDeudasEnVoluntario : EfectoDelImpago :=
  .periodoEjecutivoAlVencimientoDeLaFraccion

/-- [RGR 54.2.a).2.º] Las deudas en voluntario pasan al ejecutivo al día siguiente del vencimiento. -/
theorem las_deudas_en_voluntario_pasan_al_ejecutivo :
    consecuenciaParaLasDeudasEnVoluntario = .periodoEjecutivoAlVencimientoDeLaFraccion := rfl

/-- [RGR 54.2.a)] Una misma fracción incumplida produce dos efectos distintos según el periodo en que
estuvieran las deudas que incluye. -/
theorem una_fraccion_incumplida_produce_dos_efectos :
    consecuenciaParaLasDeudasEnEjecutivo ≠ consecuenciaParaLasDeudasEnVoluntario := by decide

/-- [RGR 54.4] Aplicación del líquido obtenido de la ejecución de la garantía: se aplica a la deuda
pendiente, incluidas costas, recargos e intereses, y el sobrante se pone a disposición del garante. -/
structure AplicacionDelLiquido where
  /-- Importe líquido obtenido de la ejecución. -/
  liquido : Centimos
  /-- Deuda pendiente, incluidas costas, recargos e intereses. -/
  deudaPendiente : Centimos
  /-- Lo que se aplica a la deuda. -/
  aplicadoADeuda : Centimos := 0
  /-- Lo que sobra y se pone a disposición del garante. -/
  sobrante : Centimos := 0
  deriving Repr, DecidableEq

/-- [RGR 54.4] Se aplica lo que hay hasta cubrir la deuda pendiente y el sobrante queda para el garante. -/
def aplicarLiquido (liquido deudaPendiente : Centimos) : AplicacionDelLiquido :=
  { liquido := liquido, deudaPendiente := deudaPendiente,
    aplicadoADeuda := minCentimos liquido deudaPendiente,
    sobrante := restarSinNegativo liquido (minCentimos liquido deudaPendiente) }

/-- [RGR 54.4] Con 2.000 € de líquido y 1.500 € de deuda pendiente, se aplican 1.500 € y sobran 500 €. -/
theorem el_sobrante_del_liquido_va_al_garante :
    (aplicarLiquido (euros 2000) (euros 1500)).aplicadoADeuda = euros 1500 ∧
      (aplicarLiquido (euros 2000) (euros 1500)).sobrante = euros 500 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 54.4] Si el líquido no alcanza, se aplica todo y no hay sobrante. -/
theorem sin_liquido_suficiente_no_hay_sobrante (liquido deudaPendiente : Centimos)
    (h : liquido ≤ deudaPendiente) : (aplicarLiquido liquido deudaPendiente).sobrante = 0 := by
  unfold aplicarLiquido minCentimos restarSinNegativo
  dsimp only
  rw [ite_eq_left h, Nat.sub_self]

/-- [RGR 54.4] El líquido aplicado a la deuda nunca excede de la deuda pendiente. -/
theorem el_liquido_aplicado_no_excede_la_deuda (liquido deudaPendiente : Centimos) :
    (aplicarLiquido liquido deudaPendiente).aplicadoADeuda ≤ deudaPendiente :=
  minCentimos_le_derecha liquido deudaPendiente

/-- [RGR 54.4] Lo aplicado más lo sobrante es el líquido obtenido: nada se pierde en la aplicación. -/
theorem el_liquido_se_reparte_entre_deuda_y_sobrante (liquido deudaPendiente : Centimos) :
    (aplicarLiquido liquido deudaPendiente).aplicadoADeuda +
        (aplicarLiquido liquido deudaPendiente).sobrante = liquido := by
  unfold aplicarLiquido restarSinNegativo
  dsimp only
  rw [Nat.add_comm, Nat.sub_add_cancel (minCentimos_le_izquierda liquido deudaPendiente)]

/-- [RGR 54.5] Con dispensa parcial o insuficiencia sobrevenida de las garantías no es necesario esperar a
su ejecución para proseguir el apremio. -/
def hayQueEsperarALaEjecucionDeLaGarantia (dispensaParcialOInsuficienciaSobrevenida : Bool) : Bool :=
  !dispensaParcialOInsuficienciaSobrevenida

/-- [RGR 54.5] Con insuficiencia sobrevenida no se espera a la ejecución de la garantía. -/
theorem con_insuficiencia_sobrevenida_no_se_espera :
    hayQueEsperarALaEjecucionDeLaGarantia true = false := by decide

/-- [RGR 54.5] Con garantía suficiente y sin dispensa, el apremio espera a la ejecución. -/
theorem con_garantia_suficiente_se_espera_la_ejecucion :
    hayQueEsperarALaEjecucionDeLaGarantia false = true := by decide

/-! ## Título II, capítulo I, sección 2.ª — compensación (arts. 55 a 59) -/

/-- [RGR 55] Deudas compensables: las de naturaleza pública a favor de la Hacienda pública, en periodo
voluntario o ejecutivo, con los créditos reconocidos por ella a favor del deudor en virtud de un acto
administrativo. -/
def esDeudaCompensable : PeriodoDeIngreso → Bool → Bool
  | _, creditoReconocidoPorActoAdministrativo => creditoReconocidoPorActoAdministrativo

/-- [RGR 55] La deuda en periodo ejecutivo también es compensable. -/
theorem la_deuda_en_ejecutivo_es_compensable :
    esDeudaCompensable .ejecutivo true = true := rfl

/-- [RGR 55] La deuda en periodo voluntario también es compensable: los dos periodos se rigen igual. -/
theorem la_deuda_en_voluntario_es_compensable :
    esDeudaCompensable .voluntario true = esDeudaCompensable .ejecutivo true := rfl

/-- [RGR 55] Sin acto administrativo de reconocimiento no hay crédito compensable. -/
theorem sin_reconocimiento_no_hay_compensacion :
    esDeudaCompensable .voluntario false = false := rfl

/-- [RGR 56.1] Datos de la solicitud de compensación a instancia del obligado. -/
structure DatosSolicitudCompensacion where
  /-- [RGR 56.1.a)] Nombre, identificación fiscal y domicilio fiscal del obligado. -/
  datosDelObligado : Bool
  /-- [RGR 56.1.b)] Identificación de la deuda con importe, concepto y vencimiento del plazo. -/
  identificacionDeLaDeuda : Bool
  /-- [RGR 56.1.c)] Identificación del crédito ofrecido con importe, concepto y órgano gestor. -/
  identificacionDelCredito : Bool
  /-- [RGR 56.1.d)] Lugar, fecha y firma. -/
  lugarFechaYFirma : Bool
  deriving Repr, DecidableEq

/-- [RGR 56.1] La solicitud de compensación está completa con los cuatro datos. -/
def DatosSolicitudCompensacion.esCompleta (d : DatosSolicitudCompensacion) : Bool :=
  d.datosDelObligado && d.identificacionDeLaDeuda && d.identificacionDelCredito && d.lugarFechaYFirma

/-- [RGR 56.1.c)] Sin la identificación del crédito ofrecido la solicitud no está completa. -/
theorem la_solicitud_de_compensacion_sin_credito_esta_incompleta :
    ({ datosDelObligado := true, identificacionDeLaDeuda := true, identificacionDelCredito := false,
        lugarFechaYFirma := true } : DatosSolicitudCompensacion).esCompleta = false := by decide

/-- [RGR 56.1] Con los cuatro datos la solicitud de compensación está completa. -/
theorem la_solicitud_de_compensacion_completa :
    ({ datosDelObligado := true, identificacionDeLaDeuda := true, identificacionDelCredito := true,
        lugarFechaYFirma := true } : DatosSolicitudCompensacion).esCompleta = true := by decide

/-- [RGR 56.3] Plazo para subsanar la solicitud de compensación, en días. -/
def diasSubsanacionCompensacion : Nat := 10

/-- [RGR 56.3] El requerimiento de subsanación no se efectúa cuando queda acreditada la inexistencia del
crédito ofrecido o de su solicitud: en ese caso se tiene por no presentada. -/
def seRequiereSubsanacion (acreditadaLaInexistenciaDelCredito : Bool) : Bool :=
  !acreditadaLaInexistenciaDelCredito

/-- [RGR 56.3] Si no existe el crédito, se archiva sin requerir subsanación. -/
theorem sin_credito_no_se_requiere_subsanacion :
    seRequiereSubsanacion true = false := by decide

/-- [RGR 56.3] Acreditada la existencia del crédito, cabe requerir la subsanación de otros defectos. -/
theorem con_credito_cabe_requerir_subsanacion :
    seRequiereSubsanacion false = true := by decide

/-- [RGR 56.6] La solicitud de compensación no impide solicitar el aplazamiento o fraccionamiento de la
deuda restante. -/
def laCompensacionImpideElAplazamientoDeLaRestante : Bool :=
  false

/-- [RGR 56.6] Pedir la compensación no cierra el aplazamiento de la deuda restante. -/
theorem la_compensacion_no_impide_el_aplazamiento :
    laCompensacionImpideElAplazamientoDeLaRestante = false := rfl

/-- [RGR 56.7] Plazo para notificar la resolución de la compensación, en meses. -/
def mesesResolucionCompensacion : Nat := 6

/-- [RGR 56.7] Resuelta y notificada a los seis meses, no hay silencio desestimatorio. -/
theorem la_compensacion_resuelta_en_seis_meses_no_tiene_silencio :
    decide (mesesResolucionCompensacion < 6) = false := by decide

/-- [RGR 56.7] Al séptimo mes el interesado puede tener la solicitud por desestimada. -/
theorem la_compensacion_al_septimo_mes_se_entiende_desestimada :
    decide (mesesResolucionCompensacion < 7) = true := by decide

/-- [RGR 56.5] Denegada la compensación pedida en periodo voluntario, se abre el plazo del art. 62.2 de la
Ley 58/2003; pedida en periodo ejecutivo, se inicia o continúa el apremio. -/
def consecuenciaDeLaDenegacionDeLaCompensacion : PeriodoDeIngreso → ConsecuenciaDenegacion
  | .voluntario => .plazoDeIngreso62_2YDespuesApremio
  | .ejecutivo => .seIniciaOContinuaElApremio

/-- [RGR 56.5.a)] La denegación en periodo voluntario abre el plazo de ingreso del art. 62.2. -/
theorem la_denegacion_de_la_compensacion_en_voluntario_abre_plazo :
    consecuenciaDeLaDenegacionDeLaCompensacion .voluntario = .plazoDeIngreso62_2YDespuesApremio := rfl

/-- [RGR 56.5] La compensación denegada se rige como el aplazamiento denegado: los dos periodos no se
confunden. -/
theorem la_denegacion_de_la_compensacion_no_se_tramita_igual :
    consecuenciaDeLaDenegacionDeLaCompensacion .voluntario ≠
      consecuenciaDeLaDenegacionDeLaCompensacion .ejecutivo := by decide

/-- [RGR 57.1] La compensación de oficio de las deudas de entidades públicas procede una vez transcurrido el
plazo de ingreso en periodo voluntario, con los créditos reconocidos a su favor. -/
def procedeCompensacionDeOficio57 (transcurridoElPlazoVoluntario : Bool)
    (creditoReconocidoALaEntidad : Bool) : Bool :=
  transcurridoElPlazoVoluntario && creditoReconocidoALaEntidad

/-- [RGR 57.1] Antes del vencimiento del plazo voluntario no hay compensación de oficio de entidades
públicas. -/
theorem sin_transcurso_del_plazo_voluntario_no_hay_compensacion_de_oficio :
    procedeCompensacionDeOficio57 false true = false := by decide

/-- [RGR 57.1] Transcurrido el plazo voluntario y con crédito reconocido, procede la compensación de
oficio. -/
theorem con_credito_transcurrido_el_plazo_procede_la_compensacion :
    procedeCompensacionDeOficio57 true true = true := by decide

/-- [RGR 57.1] Sin crédito reconocido a favor de la entidad no hay nada que compensar. -/
theorem sin_credito_no_hay_compensacion_de_oficio :
    procedeCompensacionDeOficio57 true false = false := by decide

/-- [RGR 58.2] Supuestos que se compensan de oficio incluso durante el plazo de ingreso en periodo
voluntario. -/
inductive Supuesto58_2 where
  /-- [RGR 58.2.a)] Cantidades a ingresar y a devolver de un mismo procedimiento de comprobación limitada o
  inspección. -/
  | cantidadesDeUnMismoProcedimiento
  /-- [RGR 58.2.b)] Cantidades de una nueva liquidación que sustituye a otra anulada. -/
  | nuevaLiquidacionTrasAnulacion
  /-- [RGR 58.2.c)] Cantidades de obligaciones conexas tras la resolución económico-administrativa. -/
  | obligacionesConexasTrasResolucion
  deriving Repr, DecidableEq

/-- [RGR 58.2] Los tres supuestos del apartado 2 se compensan de oficio durante el plazo voluntario. -/
def seCompensaEnPeriodoVoluntario : Supuesto58_2 → Bool
  | _ => true

/-- [RGR 58.2] El saldo de un mismo procedimiento se compensa en periodo voluntario. -/
theorem el_saldo_del_mismo_procedimiento_se_compensa_en_voluntario :
    seCompensaEnPeriodoVoluntario .cantidadesDeUnMismoProcedimiento = true := rfl

/-- [RGR 58.2.b)] La nueva liquidación tras la anulación también se compensa en periodo voluntario. -/
theorem la_nueva_liquidacion_se_compensa_en_voluntario :
    seCompensaEnPeriodoVoluntario .nuevaLiquidacionTrasAnulacion = true := rfl

/-- [RGR 58.1] Fuera de los supuestos del apartado 2, la compensación de oficio espera a que transcurra el
periodo voluntario y alcanza a la deuda y a los recargos del periodo ejecutivo. -/
def seCompensaDeOficioEnEjecutivo (transcurridoElPeriodoVoluntario : Bool) : Bool :=
  transcurridoElPeriodoVoluntario

/-- [RGR 58.1] Sin transcurso del periodo voluntario no hay compensación de oficio del apartado 1. -/
theorem sin_periodo_voluntario_no_hay_compensacion_de_oficio :
    seCompensaDeOficioEnEjecutivo false = false := rfl

/-- [RGR 58.1] Transcurrido el periodo voluntario, la compensación de oficio alcanza a la deuda y a los
recargos. -/
theorem con_periodo_voluntario_hay_compensacion_de_oficio :
    seCompensaDeOficioEnEjecutivo true = true := rfl

/-- [RGR 59] Efectos de la compensación sobre la cantidad concurrente. -/
structure EfectoDeLaCompensacion where
  /-- [RGR 59.1] Deuda declarada extinguida. -/
  deudaExtinguida : Centimos
  /-- [RGR 59.2] Deuda que sigue su régimen ordinario. -/
  deudaPendiente : Centimos
  /-- [RGR 59.3] Diferencia que se abona al interesado. -/
  aAbonar : Centimos
  deriving Repr, DecidableEq

/-- [RGR 59.1] [RGR 59.2] [RGR 59.3] Compensación: se extingue la cantidad concurrente; la deuda que
exceda sigue su régimen y, si el crédito excede, se abona la diferencia. -/
def efectosDeLaCompensacion (deuda credito : Centimos) : EfectoDeLaCompensacion :=
  { deudaExtinguida := minCentimos deuda credito,
    deudaPendiente := restarSinNegativo deuda (minCentimos deuda credito),
    aAbonar := restarSinNegativo credito (minCentimos deuda credito) }

/-- [RGR 59.2] Compensado un crédito de 600 € contra una deuda de 1.000 €, quedan 400 € pendientes y no hay
nada que abonar. -/
theorem con_credito_menor_que_la_deuda_queda_deuda_pendiente :
    (efectosDeLaCompensacion (euros 1000) (euros 600)).deudaExtinguida = euros 600 ∧
      (efectosDeLaCompensacion (euros 1000) (euros 600)).deudaPendiente = euros 400 ∧
        (efectosDeLaCompensacion (euros 1000) (euros 600)).aAbonar = 0 := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 59.3] Compensado un crédito de 1.500 € contra una deuda de 1.000 €, se extinguen 1.000 € y se
abonan 500 €. -/
theorem con_credito_mayor_que_la_deuda_se_abona_la_diferencia :
    (efectosDeLaCompensacion (euros 1000) (euros 1500)).deudaExtinguida = euros 1000 ∧
      (efectosDeLaCompensacion (euros 1000) (euros 1500)).aAbonar = euros 500 ∧
        (efectosDeLaCompensacion (euros 1000) (euros 1500)).deudaPendiente = 0 := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 59.1] La deuda extinguida más la pendiente es siempre la deuda: nada se pierde en la
compensación. -/
theorem la_compensacion_reparte_la_deuda (deuda credito : Centimos) :
    (efectosDeLaCompensacion deuda credito).deudaExtinguida +
        (efectosDeLaCompensacion deuda credito).deudaPendiente = deuda := by
  unfold efectosDeLaCompensacion restarSinNegativo
  dsimp only
  rw [Nat.add_comm, Nat.sub_add_cancel (minCentimos_le_izquierda deuda credito)]

/-- [RGR 59.1] La cantidad extinguida más lo abonado es siempre el crédito. -/
theorem la_compensacion_reparte_el_credito (deuda credito : Centimos) :
    (efectosDeLaCompensacion deuda credito).deudaExtinguida +
        (efectosDeLaCompensacion deuda credito).aAbonar = credito := by
  unfold efectosDeLaCompensacion restarSinNegativo
  dsimp only
  rw [Nat.add_comm, Nat.sub_add_cancel (minCentimos_le_derecha deuda credito)]

/-- [RGR 59.1] La compensación nunca extingue más que la deuda. -/
theorem la_compensacion_no_extingue_mas_que_la_deuda (deuda credito : Centimos) :
    (efectosDeLaCompensacion deuda credito).deudaExtinguida ≤ deuda :=
  minCentimos_le_izquierda deuda credito

/-- [RGR 59.3] La compensación nunca abona más que el crédito. -/
theorem la_compensacion_no_abona_mas_que_el_credito (deuda credito : Centimos) :
    (efectosDeLaCompensacion deuda credito).aAbonar ≤ credito := by
  unfold efectosDeLaCompensacion restarSinNegativo
  exact Nat.sub_le credito (minCentimos deuda credito)

/-- [RGR 59.1] Con crédito igual a la deuda se extingue todo y nada queda pendiente. -/
theorem con_credito_igual_a_la_deuda_se_extingue_todo :
    (efectosDeLaCompensacion (euros 1000) (euros 1000)).deudaPendiente = 0 ∧
      (efectosDeLaCompensacion (euros 1000) (euros 1000)).aAbonar = 0 := by
  refine ⟨by decide, by decide⟩

/-! ## Título II, capítulo I, sección 3.ª — baja provisional por insolvencia (arts. 61 a 63) -/

/-- [RGR 61.1] Situación del obligado al pago según los bienes o derechos embargables o realizables que se
le conocen. -/
inductive SituacionDelObligado where
  /-- [RGR 61.1] Se le conocen bienes bastantes para cubrir la deuda. -/
  | solvente
  /-- [RGR 61.1] Su patrimonio conocido sólo cubre una parte de la deuda. -/
  | fallidoParcial
  /-- [RGR 61.1] Se ignora la existencia de bienes o derechos embargables. -/
  | fallidoTotal
  deriving Repr, DecidableEq

/-- [RGR 61.1] Situación según el patrimonio conocido: fallido total sin bienes, parcial si no alcanza y
solvente si cubre la deuda. -/
def situacionDelObligado (deuda bienesConocidos : Centimos) : SituacionDelObligado :=
  if bienesConocidos = 0 then .fallidoTotal
  else if bienesConocidos < deuda then .fallidoParcial
  else .solvente

/-- [RGR 61.1] Sin bienes conocidos el obligado es fallido total. -/
theorem sin_bienes_el_obligado_es_fallido_total (deuda : Centimos) :
    situacionDelObligado deuda 0 = .fallidoTotal := by
  unfold situacionDelObligado
  simp

/-- [RGR 61.1] Con bienes que cubren la deuda el obligado no es fallido. -/
theorem con_bienes_suficientes_no_es_fallido :
    situacionDelObligado (euros 1000) (euros 1000) = .solvente := by decide

/-- [RGR 61.1] Con bienes que cubren sólo parte de la deuda el obligado es fallido parcial. -/
theorem con_bienes_parciales_es_fallido_parcial :
    situacionDelObligado (euros 1000) (euros 999) = .fallidoParcial := by decide

/-- [RGR 61.1] Un céntimo separa la solvencia de la insolvencia parcial. -/
theorem un_centimo_decide_la_insolvencia_parcial :
    situacionDelObligado 1000 999 = .fallidoParcial ∧
      situacionDelObligado 1000 1000 = .solvente := by
  refine ⟨by decide, by decide⟩

/-- [RGR 61.1] La declaración de fallido se predica de los obligados al pago, sea total o parcial. -/
def seDeclaraFallido : SituacionDelObligado → Bool
  | .fallidoParcial => true
  | .fallidoTotal => true
  | .solvente => false

/-- [RGR 61.1] Sólo el obligado fallido, total o parcial, se declara fallido. -/
theorem el_solvente_no_se_declara_fallido :
    seDeclaraFallido .solvente = false := rfl

/-- [RGR 61.1] La declaración de fallido puede ser parcial. -/
theorem la_declaracion_de_fallido_puede_ser_parcial :
    seDeclaraFallido .fallidoParcial = true := rfl

/-- [RGR 61.1] El concepto de incobrable se aplica a los créditos y el de fallido a los obligados al pago:
por eso el crédito sólo se declara incobrable cuando el obligado es fallido. -/
def seDeclaraIncobrable (situacion : SituacionDelObligado) (hayResponsablesNoFallidos : Bool) : Bool :=
  seDeclaraFallido situacion && !hayResponsablesNoFallidos

/-- [RGR 61.1] Con un obligado solvente no hay crédito incobrable. -/
theorem con_obligado_solvente_no_hay_credito_incobrable :
    seDeclaraIncobrable .solvente false = false := by decide

/-- [RGR 61.2] Paso de la acción de cobro una vez declarados fallidos los deudores principales y los
responsables solidarios. -/
inductive PasoDelCobro where
  /-- [RGR 61.2] La acción se dirige frente al responsable subsidiario. -/
  | frenteAlSubsidiario
  /-- [RGR 61.2] El crédito se declara incobrable por el órgano de recaudación. -/
  | declaracionDeIncobrable
  deriving Repr, DecidableEq

/-- [RGR 61.2] Sin responsables subsidiarios, o siéndolo y resultando fallidos, el crédito se declara
incobrable; en otro caso, la acción se dirige frente a ellos. -/
def pasoDelCobro61_2 : Bool → Bool → PasoDelCobro
  | true, false => .frenteAlSubsidiario
  | true, true => .declaracionDeIncobrable
  | false, _ => .declaracionDeIncobrable

/-- [RGR 61.2] Sin responsables subsidiarios el crédito se declara incobrable. -/
theorem sin_subsidiarios_el_credito_es_incobrable :
    pasoDelCobro61_2 false false = .declaracionDeIncobrable := rfl

/-- [RGR 61.2] Con subsidiarios solventes la acción se dirige frente a ellos. -/
theorem con_subsidiarios_solventes_se_dirige_frente_a_ellos :
    pasoDelCobro61_2 true false = .frenteAlSubsidiario := rfl

/-- [RGR 61.2] Si los subsidiarios resultan fallidos, el crédito se declara incobrable. -/
theorem con_subsidiarios_fallidos_el_credito_es_incobrable :
    pasoDelCobro61_2 true true = .declaracionDeIncobrable := rfl

/-- [RGR 61.2] El incobrable sólo se declara después de agotar a los subsidiarios: no se declara habiendo
subsidiarios solventes. -/
theorem no_se_declara_incobrable_habiendo_subsidiarios :
    pasoDelCobro61_2 true false ≠ .declaracionDeIncobrable := by decide

/-- [RGR 62.1] La declaración total o parcial de crédito incobrable determina la baja en cuentas del crédito
por la cuantía declarada. -/
def bajaEnCuentas (importeDeclarado : Centimos) : Centimos :=
  importeDeclarado

/-- [RGR 62.1] La baja alcanza exactamente la cuantía declarada. -/
theorem la_baja_es_la_cuantia_declarada (importe : Centimos) : bajaEnCuentas importe = importe := rfl

/-- [RGR 62.1] La declaración parcial sólo da de baja la parte declarada incobrable, no toda la deuda. -/
theorem la_baja_parcial_no_alcanza_toda_la_deuda (deuda parteIncobrable : Centimos)
    (h : parteIncobrable < deuda) : bajaEnCuentas parteIncobrable < deuda := h

/-- [RGR 62.2] La declaración no impide el ejercicio de acciones mientras no haya prescrito el derecho a
exigir el pago. -/
def admiteAccionesDeCobro (prescritoElDerecho : Bool) : Bool :=
  !prescritoElDerecho

/-- [RGR 62.2] Declarado incobrable y no prescrito, la Hacienda puede accionar. -/
theorem con_credito_incobrable_no_prescrito_se_puede_accionar :
    admiteAccionesDeCobro false = true := by decide

/-- [RGR 62.2] Prescrito el derecho, la baja es definitiva. -/
theorem prescrito_el_derecho_no_hay_acciones :
    admiteAccionesDeCobro true = false := by decide

/-- [RGR 62.4] Declarado fallido un obligado, las deudas de vencimiento posterior se consideran vencidas y
pueden darse de baja por referencia, si no existen otros obligados al pago. -/
def seConsideraVencidaPorLaDeclaracion (vencimientoPosterior : Bool)
    (existenOtrosObligadosAlPago : Bool) : Bool :=
  vencimientoPosterior && !existenOtrosObligadosAlPago

/-- [RGR 62.4] Con otros obligados al pago la deuda posterior no se tiene por vencida por la declaración. -/
theorem con_otros_obligados_no_se_considera_vencida :
    seConsideraVencidaPorLaDeclaracion true true = false := by decide

/-- [RGR 62.4] Sin otros obligados, la deuda de vencimiento posterior se considera vencida. -/
theorem sin_otros_obligados_se_considera_vencida :
    seConsideraVencidaPorLaDeclaracion true false = true := by decide

/-- [RGR 62.4] La deuda ya vencida no necesita la ficción de vencimiento. -/
theorem la_deuda_ya_vencida_no_necesita_la_ficcion :
    seConsideraVencidaPorLaDeclaracion false false = false := by decide

/-- [RGR 62.3] La declaración de fallido de personas inscritas en el Registro Mercantil se anota en él por
mandamiento del órgano de recaudación. -/
def seAnotaEnElRegistroMercantil (inscritaEnElRegistroMercantil : Bool) : Bool :=
  inscritaEnElRegistroMercantil

/-- [RGR 62.3] La anotación registral sólo procede para las personas o entidades inscritas. -/
theorem solo_se_anota_lo_inscrito : seAnotaEnElRegistroMercantil false = false := rfl

/-- [RGR 63.1] [RGR 63.2] Rehabilitación del crédito incobrable: procede si hay solvencia sobrevenida y no
media prescripción. -/
def procedeRehabilitacion (solvenciaSobrevenida : Bool) (prescrito : Bool) : Bool :=
  solvenciaSobrevenida && !prescrito

/-- [RGR 63.2] Con solvencia sobrevenida y sin prescripción, el crédito se rehabilita. -/
theorem con_solvencia_sobrevenida_se_rehabilita :
    procedeRehabilitacion true false = true := by decide

/-- [RGR 63.2] Con prescripción no hay rehabilitación aunque haya solvencia. -/
theorem con_prescripcion_no_se_rehabilita :
    procedeRehabilitacion true true = false := by decide

/-- [RGR 63.2] Sin solvencia sobrevenida no hay nada que rehabilitar. -/
theorem sin_solvencia_no_se_rehabilita : procedeRehabilitacion false false = false := by decide

/-- [RGR 63.2] La rehabilitación reanuda el procedimiento desde la situación en que se encontraba al
declararse incobrable: no reinicia el cómputo.
Caso: un crédito rehabilitado conserva las actuaciones anteriores a la declaración de incobrable.
Fuente: art. 63.2 RGR (BOE-A-2005-14803): «reanudándose el procedimiento de recaudación partiendo de la
situación en que se encontraban en el momento de la declaración de crédito incobrable». -/
def reanudaDesdeLaDeclaracion : Bool := true

/-- [RGR 63.2] La rehabilitación reanuda y no reinicia. -/
theorem la_rehabilitacion_reanuda_y_no_reinicia : reanudaDesdeLaDeclaracion = true := rfl

/-! ## Título III — procedimiento de apremio: inicio y garantías (arts. 69 a 77) -/

/-- [RGR 69.2] El procedimiento de apremio se inicia mediante la notificación de la providencia de apremio. -/
def seIniciaElApremio (providenciaNotificada : Bool) : Bool :=
  providenciaNotificada

/-- [RGR 69.2] Sin la notificación de la providencia no hay procedimiento de apremio. -/
theorem sin_providencia_no_hay_apremio : seIniciaElApremio false = false := rfl

/-- [RGR 69.2] Con la notificación de la providencia el apremio queda iniciado. -/
theorem con_providencia_hay_apremio : seIniciaElApremio true = true := rfl

/-- [RGR 69.3] El pago parcial en periodo ejecutivo no termina el procedimiento: continúa por el resto
impagado. -/
def elPagoParcialTerminaElProcedimiento (ingresadaLaTotalidadDeLaDeudaConRecargoYCostas : Bool) :
    Bool :=
  ingresadaLaTotalidadDeLaDeudaConRecargoYCostas

/-- [RGR 69.3] El pago parcial no termina el procedimiento. -/
theorem el_pago_parcial_no_termina_el_apremio :
    elPagoParcialTerminaElProcedimiento false = false := rfl

/-- [RGR 69.1] El periodo ejecutivo se inicia sobre los importes no satisfechos en periodo voluntario. -/
def hayPeriodoEjecutivo (hayImportesNoSatisfechosEnVoluntario : Bool) : Bool :=
  hayImportesNoSatisfechosEnVoluntario

/-- [RGR 69.1] Sin importes impagados no se abre el periodo ejecutivo. -/
theorem sin_impagados_no_hay_periodo_ejecutivo :
    hayPeriodoEjecutivo false = false := rfl

/-- [RGR 70.2] Contenido que debe tener la providencia de apremio. -/
structure ContenidoProvidencia where
  /-- [RGR 70.2.a)] Datos identificativos del obligado al pago. -/
  datosDelObligado : Bool
  /-- [RGR 70.2.b)] Concepto, importe y periodo de la deuda. -/
  conceptoeImporte : Bool
  /-- [RGR 70.2.c)] Indicación de que la deuda no se satisfizo y del devengo de intereses. -/
  indicacionDeImpago : Bool
  /-- [RGR 70.2.d)] Liquidación del recargo del periodo ejecutivo. -/
  liquidacionDelRecargo : Bool
  /-- [RGR 70.2.e)] Requerimiento de pago en el plazo del art. 62.5 de la Ley 58/2003. -/
  requerimientoDePago : Bool
  /-- [RGR 70.2.f)] Advertencia del embargo con el recargo del 10 % y, en su caso, del 20 %. -/
  advertenciaDeEmbargo : Bool
  /-- [RGR 70.2.g)] Fecha de emisión. -/
  fechaDeEmision : Bool
  deriving Repr, DecidableEq

/-- [RGR 70.2] La providencia está completa con los siete extremos. -/
def ContenidoProvidencia.esCompleta (c : ContenidoProvidencia) : Bool :=
  c.datosDelObligado && c.conceptoeImporte && c.indicacionDeImpago && c.liquidacionDelRecargo &&
    c.requerimientoDePago && c.advertenciaDeEmbargo && c.fechaDeEmision

/-- [RGR 70.2] Providencia con todos los extremos. -/
def providenciaCompleta : ContenidoProvidencia :=
  { datosDelObligado := true, conceptoeImporte := true, indicacionDeImpago := true,
    liquidacionDelRecargo := true, requerimientoDePago := true, advertenciaDeEmbargo := true,
    fechaDeEmision := true }

/-- [RGR 70.2] La providencia con los siete extremos está completa. -/
theorem la_providencia_completa : providenciaCompleta.esCompleta = true := by decide

/-- [RGR 70.2.d)] Sin la liquidación del recargo la providencia está incompleta. -/
theorem sin_liquidacion_del_recargo_la_providencia_esta_incompleta :
    ({ providenciaCompleta with liquidacionDelRecargo := false }).esCompleta = false := by decide

/-- [RGR 70.2.f)] Sin la advertencia de embargo la providencia está incompleta. -/
theorem sin_advertencia_de_embargo_la_providencia_esta_incompleta :
    ({ providenciaCompleta with advertenciaDeEmbargo := false }).esCompleta = false := by decide

/-- [RGR 70.2.g)] Sin la fecha de emisión la providencia está incompleta. -/
theorem sin_fecha_la_providencia_esta_incompleta :
    ({ providenciaCompleta with fechaDeEmision := false }).esCompleta = false := by decide

/-- [RGR 70.2.f)] Recargo de apremio reducido, en puntos básicos: 10 %. -/
def recargoDeApremioReducido : PuntosBasicos := 1000

/-- [RGR 70.2.f)] Recargo de apremio ordinario, en puntos básicos: 20 %. -/
def recargoDeApremioOrdinario : PuntosBasicos := 2000

/-- [RGR 70.2.f)] El recargo reducido es el 10 % y el ordinario el 20 %. -/
theorem los_dos_recargos_de_apremio :
    recargoDeApremioReducido = 1000 ∧ recargoDeApremioOrdinario = 2000 := by
  refine ⟨rfl, rfl⟩

/-- [RGR 70.2.f)] El recargo ordinario dobla al reducido. -/
theorem el_recargo_ordinario_dobla_al_reducido :
    recargoDeApremioOrdinario = 2 * recargoDeApremioReducido := by decide

/-- [RGR 70.2.f)] Sobre una deuda de 1.000 €, el recargo reducido son 100 € y el ordinario 200 €. -/
theorem los_recargos_sobre_mil_euros :
    aplicarPB (euros 1000) recargoDeApremioReducido = euros 100 ∧
      aplicarPB (euros 1000) recargoDeApremioOrdinario = euros 200 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 70.4] Para las deudas que otras Administraciones deben a la Hacienda pública estatal puede acudirse,
además del embargo, a la compensación de oficio y a la deducción sobre transferencias. -/
def admiteEmbargoOCompensacionODeduccion (deudaDeOtraAdministracionPublica : Bool) : Bool :=
  deudaDeOtraAdministracionPublica

/-- [RGR 70.4] Frente a otra Administración pública cabe también la deducción sobre transferencias. -/
theorem frente_a_otra_administracion_cabe_la_deduccion :
    admiteEmbargoOCompensacionODeduccion true = true := rfl

/-- [RGR 70.4] Para un deudor particular la vía es el embargo, sin esas dos alternativas. -/
theorem para_el_particular_no_cabe_la_deduccion :
    admiteEmbargoOCompensacionODeduccion false = false := rfl

/-- [RGR 71] Extremos que deben hacerse constar en la notificación de la providencia de apremio. -/
structure NotificacionProvidencia where
  /-- [RGR 71.a)] Lugar de ingreso de la deuda y del recargo. -/
  lugarDeIngreso : Bool
  /-- [RGR 71.b)] Repercusión de costas del procedimiento. -/
  costas : Bool
  /-- [RGR 71.c)] Posibilidad de solicitar aplazamiento o fraccionamiento. -/
  posibilidadDeAplazamiento : Bool
  /-- [RGR 71.d)] Indicación de los supuestos de suspensión. -/
  indicacionDeSuspension : Bool
  /-- [RGR 71.e)] Recursos, órganos y plazo. -/
  recursos : Bool
  deriving Repr, DecidableEq

/-- [RGR 71] La notificación está completa con los cinco extremos. -/
def NotificacionProvidencia.esCompleta (n : NotificacionProvidencia) : Bool :=
  n.lugarDeIngreso && n.costas && n.posibilidadDeAplazamiento && n.indicacionDeSuspension &&
    n.recursos

/-- [RGR 71.e)] Sin la indicación de los recursos la notificación está incompleta. -/
theorem sin_recursos_la_notificacion_esta_incompleta :
    ({ lugarDeIngreso := true, costas := true, posibilidadDeAplazamiento := true,
        indicacionDeSuspension := true, recursos := false } : NotificacionProvidencia).esCompleta =
      false := by
  decide

/-- [RGR 71] La notificación con los cinco extremos está completa. -/
theorem la_notificacion_con_los_cinco_extremos_esta_completa :
    ({ lugarDeIngreso := true, costas := true, posibilidadDeAplazamiento := true,
        indicacionDeSuspension := true, recursos := true } : NotificacionProvidencia).esCompleta =
      true := by
  decide

/-- [RGR 71.c)] La providencia de apremio admite solicitud de aplazamiento o fraccionamiento, y la
notificación debe decirlo. -/
theorem la_providencia_admite_aplazamiento :
    ({ lugarDeIngreso := true, costas := true, posibilidadDeAplazamiento := true,
        indicacionDeSuspension := true, recursos := true } :
      NotificacionProvidencia).posibilidadDeAplazamiento = true := rfl

/-- [RGR 72.1] El interés de demora del periodo ejecutivo se devenga desde el inicio del periodo ejecutivo
hasta el ingreso, pero no se exige si la deuda se satisface totalmente antes de que concluya el plazo del
art. 62.5 de la Ley 58/2003 sin mediar suspensión, aplazamiento o fraccionamiento. -/
def seExigenLosInteresesDelPeriodoEjecutivo (pagadaAntesDelPlazo62_5 : Bool)
    (huboSuspensionAplazamientoOFraccionamiento : Bool) : Bool :=
  !(pagadaAntesDelPlazo62_5 && !huboSuspensionAplazamientoOFraccionamiento)

/-- [RGR 72.1] El pago total dentro del plazo del 62.5 sin incidencias no devenga los intereses del periodo
ejecutivo. -/
theorem el_pago_dentro_del_plazo_62_5_no_devenga_intereses :
    seExigenLosInteresesDelPeriodoEjecutivo true false = false := by decide

/-- [RGR 72.1] Con aplazamiento o suspensión, los intereses del periodo ejecutivo sí se exigen. -/
theorem con_aplazamiento_si_se_exigen_los_intereses :
    seExigenLosInteresesDelPeriodoEjecutivo true true = true := by decide

/-- [RGR 72.1] Pagada la deuda fuera del plazo del 62.5, los intereses se exigen. -/
theorem fuera_del_plazo_se_exigen_los_intereses :
    seExigenLosInteresesDelPeriodoEjecutivo false false = true := by decide

/-- [RGR 72.2] La base del interés del periodo ejecutivo no incluye el recargo de apremio. -/
def baseDelInteresDelPeriodoEjecutivo : Centimos → Centimos → Centimos
  | deuda, _ => deuda

/-- [RGR 72.2] El recargo de apremio no entra en la base del interés. -/
theorem el_recargo_de_apremio_no_entra_en_la_base (deuda recargoDeApremio : Centimos) :
    baseDelInteresDelPeriodoEjecutivo deuda recargoDeApremio = deuda := rfl

/-- [RGR 72.2] Sobre la misma deuda, el interés crece con los días y no con el recargo: la base excluye el
recargo. -/
theorem el_interes_no_crece_con_el_recargo (deuda recargoDeApremio : Centimos)
    (tipo : PuntosBasicos) (d1 d2 : Nat) (h : d1 ≤ d2) :
    interesDemora (baseDelInteresDelPeriodoEjecutivo deuda recargoDeApremio) tipo d1 ≤
      interesDemora (baseDelInteresDelPeriodoEjecutivo deuda recargoDeApremio) tipo d2 :=
  interesDemora_monoDias deuda tipo h

/-- [RGR 72.5] En el ámbito del Estado no se practica liquidación por intereses cuando su importe es inferior
al mínimo que fije la orden ministerial. -/
def sePracticaLiquidacionDeIntereses (importeCalculado minimoPorOrden : Centimos) : Bool :=
  decide (minimoPorOrden ≤ importeCalculado)

/-- [RGR 72.5] Un interés de 1 € con un mínimo de orden de 3 € no se liquida. -/
theorem el_interes_por_debajo_del_minimo_no_se_liquida :
    sePracticaLiquidacionDeIntereses (euros 1) (euros 3) = false := by decide

/-- [RGR 72.5] Alcanzado el mínimo, la liquidación se practica. -/
theorem el_interes_que_alcanza_el_minimo_se_liquida :
    sePracticaLiquidacionDeIntereses (euros 3) (euros 3) = true := by decide

/-- [RGR 73.2] Causas de suspensión del procedimiento de apremio a instancia del interesado. -/
structure CausasDeSuspension where
  /-- [RGR 73.2] Error material, aritmético o de hecho en la determinación de la deuda. -/
  errorMaterialOAritmeticoODeHecho : Bool := false
  /-- [RGR 73.2] La deuda ha sido ingresada. -/
  ingresada : Bool := false
  /-- [RGR 73.2] La deuda ha sido condonada. -/
  condonada : Bool := false
  /-- [RGR 73.2] La deuda ha sido compensada. -/
  compensada : Bool := false
  /-- [RGR 73.2] La deuda ha sido aplazada. -/
  aplazada : Bool := false
  /-- [RGR 73.2] La deuda ha sido suspendida. -/
  suspendida : Bool := false
  /-- [RGR 73.2] Ha prescrito el derecho a exigir el pago. -/
  prescrita : Bool := false
  deriving Repr, DecidableEq

/-- [RGR 73.2] Procede suspender si concurre cualquiera de las siete circunstancias. -/
def procedeLaSuspension (c : CausasDeSuspension) : Bool :=
  c.errorMaterialOAritmeticoODeHecho || c.ingresada || c.condonada || c.compensada ||
    c.aplazada || c.suspendida || c.prescrita

/-- [RGR 73.2] Sin circunstancias no hay suspensión. -/
theorem sin_causas_no_hay_suspension : procedeLaSuspension {} = false := by decide

/-- [RGR 73.2] La prescripción, por sí sola, suspende. -/
theorem la_prescripcion_suspende : procedeLaSuspension { prescrita := true } = true := by decide

/-- [RGR 73.2] El ingreso, por sí solo, suspende. -/
theorem el_ingreso_suspende : procedeLaSuspension { ingresada := true } = true := by decide

/-- [RGR 73.2] La compensación, por sí sola, suspende. -/
theorem la_compensacion_suspende : procedeLaSuspension { compensada := true } = true := by decide

/-- [RGR 74.2] [RGR 74.3] [RGR 74.4] [RGR 74.5] Clases de garantía a efectos de su ejecución. -/
inductive GarantiaEjecutable where
  /-- [RGR 74.2] Aval, fianza, certificado de seguro de caución u otra garantía personal. -/
  | garantiaPersonal
  /-- [RGR 74.3] Hipoteca, prenda u otra garantía real sobre bienes del obligado. -/
  | garantiaRealDelObligado
  /-- [RGR 74.4] Garantía constituida con bienes o derechos de un tercero. -/
  | bienesDeTercero
  /-- [RGR 74.5] Depósito en efectivo. -/
  | depositoEnEfectivo
  deriving Repr, DecidableEq

/-- [RGR 74] Modo de ejecución de cada clase de garantía. -/
inductive ModoDeEjecucion where
  /-- [RGR 74.2] Se requiere al garante el ingreso hasta el límite garantizado. -/
  | requerimientoDeIngresoAlGarante
  /-- [RGR 74.3] Se enajenan los bienes por el procedimiento de los bienes embargados. -/
  | enajenacionDeLosBienes
  /-- [RGR 74.4] Se requiere al tercero la puesta a disposición o el pago. -/
  | requerimientoDePuestaADisposicion
  /-- [RGR 74.5] Se aplica el depósito a cancelar las cantidades. -/
  | aplicacionDelDeposito
  deriving Repr, DecidableEq

/-- [RGR 74] Modo de ejecución según la clase de garantía. -/
def modoDeEjecucion : GarantiaEjecutable → ModoDeEjecucion
  | .garantiaPersonal => .requerimientoDeIngresoAlGarante
  | .garantiaRealDelObligado => .enajenacionDeLosBienes
  | .bienesDeTercero => .requerimientoDePuestaADisposicion
  | .depositoEnEfectivo => .aplicacionDelDeposito

/-- [RGR 74.2] Con garantía personal se requiere el ingreso al garante y, de no hacerlo, se procede contra
sus bienes con la misma providencia de apremio sin nueva notificación. -/
theorem con_garantia_personal_se_requiere_el_ingreso_al_garante :
    modoDeEjecucion .garantiaPersonal = .requerimientoDeIngresoAlGarante := rfl

/-- [RGR 74.3] Con garantía real sobre bienes del obligado se procede a enajenarlos. -/
theorem con_garantia_real_se_enajenan_los_bienes :
    modoDeEjecucion .garantiaRealDelObligado = .enajenacionDeLosBienes := rfl

/-- [RGR 74.4] Con bienes de un tercero se le requiere la puesta a disposición o el pago. -/
theorem con_bienes_de_tercero_se_requiere_la_puesta_a_disposicion :
    modoDeEjecucion .bienesDeTercero = .requerimientoDePuestaADisposicion := rfl

/-- [RGR 74.5] El depósito en efectivo se aplica directamente a cancelar las cantidades. -/
theorem el_deposito_se_aplica_a_cancelar :
    modoDeEjecucion .depositoEnEfectivo = .aplicacionDelDeposito := rfl

/-- [RGR 74] Las cuatro clases de garantía no se ejecutan del mismo modo. -/
theorem cada_garantia_se_ejecuta_a_su_modo :
    modoDeEjecucion .garantiaPersonal ≠ modoDeEjecucion .garantiaRealDelObligado ∧
      modoDeEjecucion .garantiaRealDelObligado ≠ modoDeEjecucion .bienesDeTercero ∧
        modoDeEjecucion .bienesDeTercero ≠ modoDeEjecucion .depositoEnEfectivo := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 74.1] En la ejecución de garantías no rige la exigencia de firmeza previa del art. 172.3 de la
Ley 58/2003. -/
def exigeFirmezaPreviaParaEnajenar (seEjecutaUnaGarantia : Bool) : Bool :=
  !seEjecutaUnaGarantia

/-- [RGR 74.1] Ejecutando una garantía no se exige la firmeza previa de la liquidación. -/
theorem la_ejecucion_de_la_garantia_no_exige_firmeza :
    exigeFirmezaPreviaParaEnajenar true = false := by decide

/-- [RGR 74.1] En la enajenación de bienes embargados sí se exige la firmeza previa. -/
theorem la_enajenacion_de_embargados_exige_firmeza :
    exigeFirmezaPreviaParaEnajenar false = true := by decide

/-- [RGR 74.7] Se puede continuar el apremio cuando la garantía ha devenido manifiestamente insuficiente,
mediante acuerdo motivado que conste en el expediente. -/
def seContinuaElApremioConGarantiaInsuficiente (garantiaInsuficiente acuerdoMotivado : Bool) : Bool :=
  garantiaInsuficiente && acuerdoMotivado

/-- [RGR 74.7] Con la garantía insuficiente y acuerdo motivado se continúa el apremio. -/
theorem con_garantia_insuficiente_se_continua_el_apremio :
    seContinuaElApremioConGarantiaInsuficiente true true = true := by decide

/-- [RGR 74.7] La insuficiencia sin acuerdo motivado no basta para continuar. -/
theorem sin_acuerdo_motivado_no_se_continua :
    seContinuaElApremioConGarantiaInsuficiente true false = false := by decide

/-- [RGR 75.1] Transcurrido el plazo del art. 62.5 de la Ley 58/2003 sin ingreso, se procede al embargo
siempre que no se haya pagado la deuda por la ejecución de la garantía o sea previsible de forma motivada
que de esa ejecución no resultará líquido suficiente. La insuficiencia previsible no impide el embargo: lo
habilita como alternativa del impago. -/
def procedeElEmbargo75_1 (transcurridoElPlazo62_5 : Bool) (pagadaPorLaEjecucionDeLaGarantia : Bool)
    (previsibleInsuficienciaDeLaGarantia : Bool) : Bool :=
  transcurridoElPlazo62_5 && (!pagadaPorLaEjecucionDeLaGarantia || previsibleInsuficienciaDeLaGarantia)

/-- [RGR 75.1] Transcurrido el plazo y sin pago, procede el embargo. -/
theorem transcurrido_el_plazo_procede_el_embargo :
    procedeElEmbargo75_1 true false false = true := by decide

/-- [RGR 75.1] Si la garantía ya pagó la deuda, no se embarga. -/
theorem si_la_garantia_pago_no_se_embarga :
    procedeElEmbargo75_1 true true false = false := by decide

/-- [RGR 75.1] La insuficiencia previsible de la garantía no impide el embargo: lo habilita. Una deuda de
12.000 € con una garantía de la que se prevé obtener 4.000 € sí se embarga. -/
theorem con_insuficiencia_previsible_procede_el_embargo :
    procedeElEmbargo75_1 true false true = true := by decide

/-- [RGR 75.1] Antes de que transcurra el plazo del 62.5 no procede el embargo. -/
theorem antes_del_plazo_no_procede_el_embargo :
    procedeElEmbargo75_1 false false false = false := by decide

/-- [RGR 75.3] Las deudas de un mismo obligado pueden acumularse en una diligencia de embargo y, cuando las
necesidades del procedimiento lo exijan, segregarse. -/
def admiteAcumulacion (mismoObligado : Bool) : Bool :=
  mismoObligado

/-- [RGR 75.3] Deudas de distinto obligado no se acumulan en una diligencia. -/
theorem deudas_de_distinto_obligado_no_se_acumulan :
    admiteAcumulacion false = false := rfl

/-- [RGR 75.3] Las deudas de un mismo obligado sí se acumulan. -/
theorem las_deudas_del_mismo_obligado_se_acumulan :
    admiteAcumulacion true = true := rfl

/-- [RGR 75.2] Cada actuación de embargo se documenta en diligencia de embargo. -/
def exigeDiligencia (sePracticaUnEmbargo : Bool) : Bool :=
  sePracticaUnEmbargo

/-- [RGR 75.2] Toda actuación de embargo exige diligencia. -/
theorem toda_actuacion_de_embargo_exige_diligencia :
    exigeDiligencia true = true := rfl

/-- [RGR 76.3] Destinatarios de la notificación de la diligencia de embargo. -/
inductive DestinatarioEmbargo where
  /-- [RGR 76.3] El obligado al pago. -/
  | obligado
  /-- [RGR 76.3] El tercero titular, poseedor o depositario de los bienes. -/
  | terceroTitularPoseedorODepositario
  /-- [RGR 76.3] El cónyuge, cuando los bienes son gananciales o se trata de la vivienda habitual. -/
  | conyuge
  /-- [RGR 76.3] Los condueños o cotitulares. -/
  | condueñosOCotitulares
  /-- [RGR 76.3, párrafo 2.º] Los titulares de cargas posteriores a la anotación y anteriores a la nota
  marginal, en los bienes inscritos en un registro público. -/
  | titularesDeCargasPosteriores
  deriving Repr, DecidableEq

/-- [RGR 76.3] Destinatarios de la notificación según las circunstancias del embargo: el obligado, el
tercero, el cónyuge, los condueños y, en los bienes inscritos en un registro público, los titulares de
cargas posteriores a la anotación y anteriores a la nota marginal (párrafo 2.º). -/
def destinatariosDeLaNotificacion (hayTercero : Bool) (ganancialesOViviendaHabitual : Bool)
    (hayCondueños : Bool) (hayTitularesDeCargasPosteriores : Bool) : List DestinatarioEmbargo :=
  [.obligado] ++
    (if hayTercero then [.terceroTitularPoseedorODepositario] else []) ++
      (if ganancialesOViviendaHabitual then [.conyuge] else []) ++
        (if hayCondueños then [.condueñosOCotitulares] else []) ++
          (if hayTitularesDeCargasPosteriores then [.titularesDeCargasPosteriores] else [])

/-- [RGR 76.3] En un embargo de bienes gananciales hay que notificar al cónyuge. -/
theorem en_los_gananciales_se_notifica_al_conyuge :
    DestinatarioEmbargo.conyuge ∈ destinatariosDeLaNotificacion false true false false := by decide

/-- [RGR 76.3] En un embargo de bienes privativos no hay que notificar al cónyuge. -/
theorem en_los_bienes_privativos_no_se_notifica_al_conyuge :
    DestinatarioEmbargo.conyuge ∉ destinatariosDeLaNotificacion false false false false := by decide

/-- [RGR 76.3] La vivienda habitual se notifica al cónyuge igual que los gananciales. -/
theorem en_la_vivienda_habitual_se_notifica_al_conyuge :
    DestinatarioEmbargo.conyuge ∈ destinatariosDeLaNotificacion false true false false := by decide

/-- [RGR 76.3] Siempre se notifica al obligado. -/
theorem siempre_se_notifica_al_obligado (t g c k : Bool) :
    DestinatarioEmbargo.obligado ∈ destinatariosDeLaNotificacion t g c k := by
  unfold destinatariosDeLaNotificacion
  simp

/-- [RGR 76.3] Sin tercero, poseedor ni depositario, no hay a quién notificar por ese concepto. -/
theorem sin_tercero_no_se_le_notifica :
    DestinatarioEmbargo.terceroTitularPoseedorODepositario ∉
      destinatariosDeLaNotificacion false false false false := by
  decide

/-- [RGR 76.3, párrafo 2.º] En los bienes inscritos en un registro público el embargo también se notifica a
los titulares de cargas posteriores a la anotación. -/
theorem en_los_bienes_inscritos_se_notifica_a_los_titulares_de_cargas :
    DestinatarioEmbargo.titularesDeCargasPosteriores ∈
      destinatariosDeLaNotificacion false false false true := by
  decide

/-- [RGR 76.3, párrafo 2.º] Sin bienes inscritos no hay titulares de cargas posteriores a quienes
notificar. -/
theorem sin_bienes_inscritos_no_hay_cargas_posteriores :
    DestinatarioEmbargo.titularesDeCargasPosteriores ∉
      destinatariosDeLaNotificacion false false false false := by
  decide

/-- [RGR 76.3] En bienes pro indiviso el embargo se limita a la cuota de participación del obligado. -/
def seEmbargaLaCuotaDeParticipacion (bienesEnProIndiviso : Bool) : Bool :=
  bienesEnProIndiviso

/-- [RGR 76.3] En pro indiviso sólo se embarga la cuota del obligado. -/
theorem en_pro_indiviso_solo_se_embarga_su_cuota :
    seEmbargaLaCuotaDeParticipacion true = true := rfl

/-- [RGR 76.4] Si tras el embargo concurren las circunstancias del art. 169.5 de la Ley 58/2003, se levanta
el embargo. -/
def seLevantaElEmbargo (concurrenLasCircunstanciasDel169_5 : Bool) : Bool :=
  concurrenLasCircunstanciasDel169_5

/-- [RGR 76.4] Concurriendo las circunstancias del art. 169.5 de la Ley 58/2003, se levanta el embargo. -/
theorem con_las_circunstancias_del_169_5_se_levanta :
    seLevantaElEmbargo true = true := rfl

/-- [RGR 77.1] El procedimiento de apremio es preferente frente a otros procesos singulares si su embargo es
el más antiguo, atendida la fecha de la diligencia de embargo del bien o derecho. -/
def esPreferenteElApremio (fechaDiligenciaDelApremio fechaDelOtroProceso : Nat) : Bool :=
  decide (fechaDiligenciaDelApremio < fechaDelOtroProceso)

/-- [RGR 77.1] Con una diligencia anterior, el apremio es preferente. -/
theorem con_diligencia_anterior_el_apremio_es_preferente :
    esPreferenteElApremio 10 11 = true := by decide

/-- [RGR 77.1] Con una diligencia posterior, el apremio no es preferente. -/
theorem con_diligencia_posterior_el_apremio_no_es_preferente :
    esPreferenteElApremio 11 10 = false := by decide

/-- [RGR 77.1] Con la misma fecha no se acredita que el embargo del apremio sea el más antiguo. -/
theorem con_la_misma_fecha_no_hay_preferencia :
    esPreferenteElApremio 10 10 = false := by decide

/-- [RGR 77.2] La Hacienda pública puede subrogarse en los derechos inscritos con anterioridad cuando sus
créditos son sustancialmente inferiores al producto previsible de la enajenación. -/
def procedeLaSubrogacion (derechosAnteriores sustancialmenteInferioresAlProductoPrevisible : Bool) : Bool :=
  derechosAnteriores && sustancialmenteInferioresAlProductoPrevisible

/-- [RGR 77.2] Con derechos anteriores de cuantía inferior al producto previsible procede la subrogación. -/
theorem con_derechos_inferiores_procede_la_subrogacion :
    procedeLaSubrogacion true true = true := by decide

/-- [RGR 77.2] Sin derechos inscritos con anterioridad no hay subrogación posible. -/
theorem sin_derechos_anteriores_no_hay_subrogacion :
    procedeLaSubrogacion false false = false := by decide

/-- [RGR 77.2] Las cantidades abonadas en la subrogación tienen la consideración de costas del
procedimiento. -/
def sonCostasDelProcedimiento (cantidadesAbonadasEnLaSubrogacion : Bool) : Bool :=
  cantidadesAbonadasEnLaSubrogacion

/-- [RGR 77.2] Lo abonado por la subrogación es costa del procedimiento. -/
theorem lo_abonado_por_la_subrogacion_es_costa :
    sonCostasDelProcedimiento true = true := rfl

/-- [RGR 77.3] En la expropiación forzosa se paralizan las actuaciones sobre los bienes afectados y se
comunica el embargo a la Administración expropiante; el embargo se considera realizado por el precio firme
del bien. -/
def seParalizaLaEjecucionPorExpropiacion (existeProcedimientoDeExpropiacion : Bool) : Bool :=
  existeProcedimientoDeExpropiacion

/-- [RGR 77.3] Con expropiación forzosa se paraliza la ejecución de los bienes afectados. -/
theorem con_expropiacion_se_paraliza_la_ejecucion :
    seParalizaLaEjecucionPorExpropiacion true = true := rfl

/-- [RGR 77.3] Sin expropiación la ejecución sigue su curso. -/
theorem sin_expropiacion_la_ejecucion_sigue :
    seParalizaLaEjecucionPorExpropiacion false = false := rfl

/-- [RGR 77.3] Cuando el precio de la expropiación no es firme, el embargo se entiende realizado por la parte
en que exista acuerdo y, de no haberlo, por el precio ofrecido por la Administración expropiante. -/
def importeDelEmbargoEnLaExpropiacion (hayPrecioFirme : Bool) (precioFirme : Centimos)
    (hayAcuerdo : Bool) (parteAcordada precioOfrecido : Centimos) : Centimos :=
  if hayPrecioFirme then precioFirme
  else if hayAcuerdo then parteAcordada
  else precioOfrecido

/-- [RGR 77.3] Con precio firme, el embargo se entiende realizado por ese precio. -/
theorem con_precio_firme_el_embargo_es_por_ese_precio :
    importeDelEmbargoEnLaExpropiacion true (euros 1000) false 0 0 = euros 1000 := by decide

/-- [RGR 77.3] Sin precio firme y con acuerdo, rige la parte acordada. -/
theorem con_acuerdo_rige_la_parte_acordada :
    importeDelEmbargoEnLaExpropiacion false 0 true (euros 600) (euros 800) = euros 600 := by decide

/-- [RGR 77.3] Sin precio firme ni acuerdo, el embargo se entiende realizado por el precio ofrecido. -/
theorem sin_precio_firme_rige_el_precio_ofrecido :
    importeDelEmbargoEnLaExpropiacion false 0 false 0 (euros 800) = euros 800 := by decide

/-! ## Embargos en particular (arts. 78 a 96) -/

/-- [RGR 78.1] El dinero en efectivo embargado se hace constar en diligencia, de la que se emite duplicado:
un ejemplar se une al expediente y otro queda en poder del obligado. -/
structure DiligenciaDeDinero where
  /-- [RGR 78.1] Se hizo constar en diligencia. -/
  constaEnDiligencia : Bool
  /-- [RGR 78.1] Se emitió duplicado. -/
  seEmiteDuplicado : Bool
  /-- [RGR 78.1] El dinero se ingresa inmediatamente en el Tesoro. -/
  seIngresaEnElTesoro : Bool
  deriving Repr, DecidableEq

/-- [RGR 78.1] El embargo de dinero en efectivo exige diligencia, duplicado e ingreso inmediato. -/
def DiligenciaDeDinero.esCorrecta (d : DiligenciaDeDinero) : Bool :=
  d.constaEnDiligencia && d.seEmiteDuplicado && d.seIngresaEnElTesoro

/-- [RGR 78.1] Sin el duplicado, el embargo de dinero en efectivo no se documenta como exige el
precepto. -/
theorem sin_duplicado_el_embargo_de_dinero_no_es_correcto :
    ({ constaEnDiligencia := true, seEmiteDuplicado := false, seIngresaEnElTesoro := true } :
      DiligenciaDeDinero).esCorrecta = false := by decide

/-- [RGR 78.1] Con diligencia, duplicado e ingreso inmediato, el embargo de dinero es correcto. -/
theorem con_duplicado_el_embargo_de_dinero_es_correcto :
    ({ constaEnDiligencia := true, seEmiteDuplicado := true, seIngresaEnElTesoro := true } :
      DiligenciaDeDinero).esCorrecta = true := by decide

/-- [RGR 78.2] En la recaudación de cajas, taquillas o similares de empresas en funcionamiento se puede
acordar que se paguen con cargo a ella las cantidades necesarias para evitar su paralización. -/
def seExceptuaLaCantidadParaNoParalizar (hayQueEvitarLaParalizacion : Bool) : Bool :=
  hayQueEvitarLaParalizacion

/-- [RGR 78.2] Para evitar la paralización de la empresa se exceptúa la cantidad necesaria. -/
theorem se_exceptua_lo_necesario_para_no_paralizar :
    seExceptuaLaCantidadParaNoParalizar true = true := rfl

/-- [RGR 79.3] Plazo máximo e improrrogable para retener los fondos cuando no hay convenio con la entidad,
en días. -/
def diasParaLaRetencionDeFondos : Nat := 5

/-- [RGR 79.6] Plazo para ingresar en el Tesoro las cantidades retenidas, en días naturales contados desde
el día siguiente a la traba. -/
def diasParaElIngresoDeLoRetenido : Nat := 20

/-- [RGR 79.3] La retención de fondos tiene un plazo máximo de cinco días. -/
theorem la_retencion_tiene_cinco_dias : diasParaLaRetencionDeFondos = 5 := rfl

/-- [RGR 79.6] El ingreso de lo retenido se produce veinte días naturales después de la traba. -/
theorem el_ingreso_se_produce_a_los_veinte_dias : diasParaElIngresoDeLoRetenido = 20 := rfl

/-- [RGR 79.3] El embargo surte efectos legales desde el día de presentación de la diligencia a la entidad
depositaria, aunque la retención material se demore. -/
def diaDeEfectosDelEmbargo (diaDePresentacionDeLaDiligencia : Nat) : Nat :=
  diaDePresentacionDeLaDiligencia

/-- [RGR 79.3] Los efectos del embargo no se retrasan por la demora en la retención material. -/
theorem los_efectos_no_se_retrasan (dia : Nat) : diaDeEfectosDelEmbargo dia = dia := rfl

/-- [RGR 79.6] Día del ingreso en el Tesoro: veinte días naturales desde el siguiente a la traba. -/
def diaDeIngresoDeLoRetenido (diaDeLaTraba : Nat) : Nat :=
  diaDeLaTraba + 1 + diasParaElIngresoDeLoRetenido

/-- [RGR 79.6] Traba el día 100, ingreso el día 121. -/
theorem el_ingreso_de_lo_retenido_tras_la_traba :
    diaDeIngresoDeLoRetenido 100 = 121 := by decide

/-- [RGR 79.6] En las cuentas a plazo el ingreso se realiza en la fecha anterior o al día siguiente del fin
del plazo, según qué fecha sea posterior. -/
def diaDeIngresoEnCuentaAPlazo (diaDeLaTraba diaDeFinDelPlazo : Nat) : Nat :=
  maxCentimos (diaDeIngresoDeLoRetenido diaDeLaTraba) (diaDeFinDelPlazo + 1)

/-- [RGR 79.6] En una cuenta a plazo que vence antes del día 121, el ingreso no se adelanta. -/
theorem la_cuenta_a_plazo_no_adelanta_el_ingreso :
    diaDeIngresoEnCuentaAPlazo 100 110 = 121 := by decide

/-- [RGR 79.6] En una cuenta que vence después, el ingreso se traslada al día siguiente del
vencimiento. -/
theorem la_cuenta_a_plazo_traslada_el_ingreso :
    diaDeIngresoEnCuentaAPlazo 100 200 = 201 := by decide

/-- [RGR 79.6] El ingreso nunca se produce antes del día siguiente al vencimiento del plazo. -/
theorem el_ingreso_de_la_cuenta_a_plazo_respeta_el_vencimiento (diaDeLaTraba diaDeFinDelPlazo : Nat) :
    diaDeFinDelPlazo + 1 ≤ diaDeIngresoEnCuentaAPlazo diaDeLaTraba diaDeFinDelPlazo :=
  maxCentimos_ge_derecha (diaDeIngresoDeLoRetenido diaDeLaTraba) (diaDeFinDelPlazo + 1)

/-- [RGR 79.6] El ingreso nunca se produce antes de los veinte días desde la traba. -/
theorem el_ingreso_de_la_cuenta_a_plazo_no_se_adelanta (diaDeLaTraba diaDeFinDelPlazo : Nat) :
    diaDeIngresoDeLoRetenido diaDeLaTraba ≤
      diaDeIngresoEnCuentaAPlazo diaDeLaTraba diaDeFinDelPlazo :=
  maxCentimos_ge_izquierda (diaDeIngresoDeLoRetenido diaDeLaTraba) (diaDeFinDelPlazo + 1)

/-- [RGR 79.1] El embargo de cuentas puede extenderse, sin identificación previa, a los demás bienes y
derechos del obligado en la entidad, hasta cubrir la deuda pendiente con recargo, intereses y costas. -/
def seExtiendeALosDemasBienesDeLaEntidad (hayAlMenosUnaCuentaConocida : Bool) : Bool :=
  hayAlMenosUnaCuentaConocida

/-- [RGR 79.1] Conocida una cuenta, el embargo alcanza a los demás bienes de la entidad. -/
theorem conocida_una_cuenta_se_extiende :
    seExtiendeALosDemasBienesDeLaEntidad true = true := rfl

/-- [RGR 79.1] Sin conocer ninguna cuenta o depósito no hay diligencia que presentar en la entidad. -/
theorem sin_cuenta_conocida_no_hay_diligencia_en_la_entidad :
    seExtiendeALosDemasBienesDeLaEntidad false = false := rfl

/-- [RGR 79.5] La entidad depositaria ejecuta el embargo en sus estrictos términos. -/
def laEntidadPuedeModificarElEmbargo : Bool := false

/-- [RGR 79.5] La entidad no puede ampliar ni reducir el embargo. -/
theorem la_entidad_no_puede_modificar_el_embargo : laEntidadPuedeModificarElEmbargo = false := rfl

/-- [RGR 80.2] Resultado de la presentación de la diligencia de embargo de valores a la entidad
depositaria. -/
inductive ResultadoDeLaPresentacion where
  /-- [RGR 80.2] Los valores coinciden con los identificados en la diligencia. -/
  | concordancia
  /-- [RGR 80.2] Hay discordancia o insuficiencia: la entidad entrega relación de valores en cinco días. -/
  | discordanciaConRelacion
  deriving Repr, DecidableEq

/-- [RGR 80.2] Resultado según la concordancia confirmada por la entidad y la suficiencia de los valores. -/
def resultadoEnLaEntidadDepositaria (confirmaConcordancia insuficienciaDeLosValoresConocidos : Bool) :
    ResultadoDeLaPresentacion :=
  if confirmaConcordancia && !insuficienciaDeLosValoresConocidos then .concordancia
  else .discordanciaConRelacion

/-- [RGR 80.2] Si la entidad confirma la concordancia y hay valores bastantes, no hay discordancia. -/
theorem con_concordancia_no_hay_discordancia :
    resultadoEnLaEntidadDepositaria true false = .concordancia := by decide

/-- [RGR 80.2] Aunque haya concordancia, si los valores son insuficientes, la entidad entrega relación. -/
theorem con_insuficiencia_hay_relacion :
    resultadoEnLaEntidadDepositaria true true = .discordanciaConRelacion := by decide

/-- [RGR 80.2] Sin concordancia, la entidad entrega relación de valores. -/
theorem sin_concordancia_hay_relacion :
    resultadoEnLaEntidadDepositaria false false = .discordanciaConRelacion := by decide

/-- [RGR 80.2] Plazo, en días, para que la entidad entregue la relación de valores en caso de
discordancia. -/
def diasParaLaRelacionDeValores : Nat := 5

/-- [RGR 80.2] Los valores se consideran trabados el día de la presentación de la diligencia. -/
def diaDeLaTrabaDeValores (diaDePresentacion : Nat) : Nat :=
  diaDePresentacion

/-- [RGR 80.2] La traba de valores no espera a la relación de la entidad. -/
theorem la_traba_de_valores_es_la_presentacion (dia : Nat) :
    diaDeLaTrabaDeValores dia = dia := rfl

/-- [RGR 81.a)] En los créditos no garantizados, la diligencia se notifica al deudor del obligado con el
apercibimiento de que el pago a este deja de ser liberatorio. -/
def elPagoAlObligadoSigueSiendoLiberatorio (notificadaLaDiligenciaAlDeudor : Bool) : Bool :=
  !notificadaLaDiligenciaAlDeudor

/-- [RGR 81.a)] Notificada la diligencia, el pago al obligado no libera al deudor. -/
theorem notificada_la_diligencia_el_pago_al_obligado_no_libera :
    elPagoAlObligadoSigueSiendoLiberatorio true = false := by decide

/-- [RGR 81.a)] Sin diligencia notificada, el pago al acreedor libera al deudor del crédito embargado. -/
theorem sin_diligencia_el_pago_libera :
    elPagoAlObligadoSigueSiendoLiberatorio false = true := by decide

/-- [RGR 81.b)] En los créditos garantizados, vencido el crédito sin pago se promueve la ejecución de la
garantía por el procedimiento del art. 74. -/
theorem el_credito_garantizado_se_ejecuta_por_el_procedimiento_del_74 :
    modoDeEjecucion .garantiaRealDelObligado = .enajenacionDeLosBienes := rfl

/-- [RGR 82.1] Escala de la Ley 1/2000 para la parte inembargable, que entra como parámetro. -/
abbrev EscalaLEC := Centimos → Centimos

/-- [RGR 82.1] [RGR 82.2] Parte embargable de un sueldo, salario o pensión: lo que excede de la parte
inembargable que fija la escala de la Ley 1/2000. -/
def embargableDelSueldo (escala : EscalaLEC) (percepcion : Centimos) : Centimos :=
  restarSinNegativo percepcion (escala percepcion)

/-- [RGR 82.1] Lo embargable de un sueldo nunca excede del propio sueldo. -/
theorem el_embargo_del_sueldo_no_excede_del_sueldo (escala : EscalaLEC) (percepcion : Centimos) :
    embargableDelSueldo escala percepcion ≤ percepcion := by
  unfold embargableDelSueldo restarSinNegativo
  exact Nat.sub_le percepcion (escala percepcion)

/-- [RGR 82.2] Parte embargable deduciendo la parte inembargable de la suma de todas las percepciones. -/
def embargableSobreLaSuma (escala : EscalaLEC) (percepciones : List Centimos) : Centimos :=
  restarSinNegativo (sumaCentimos percepciones) (escala (sumaCentimos percepciones))

/-- [RGR 82.2] Parte embargable deduciendo la parte inembargable de cada percepción por separado, que es lo
que el reglamento no permite. -/
def embargablePorPercepcion (escala : EscalaLEC) (percepciones : List Centimos) : Centimos :=
  sumaCentimos (percepciones.map fun p => restarSinNegativo p (escala p))

/-- [RGR 82.2] Con dos percepciones de 600 € y una parte inembargable de 1.000 €, la acumulación hace
embargables 200 € cuando por separado no lo sería ninguna. -/
theorem la_acumulacion_hace_embargable_lo_que_por_separado_no_lo_era :
    embargableSobreLaSuma (fun _ => 1000) [600, 600] = 200 ∧
      embargablePorPercepcion (fun _ => 1000) [600, 600] = 0 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 82.2] La acumulación es la suma de las percepciones, sea cual sea su orden. -/
theorem la_acumulacion_no_depende_del_orden (escala : EscalaLEC) (p1 p2 : Centimos) :
    embargableSobreLaSuma escala [p1, p2] = embargableSobreLaSuma escala [p2, p1] := by
  simp [embargableSobreLaSuma, sumaCentimos, Nat.add_comm]

/-- [RGR 82.2] Con una sola percepción las dos formas de calcular coinciden. -/
theorem con_una_sola_percepcion_las_dos_formas_coinciden (escala : EscalaLEC) (p : Centimos) :
    embargableSobreLaSuma escala [p] = embargableDelSueldo escala p := by
  simp [embargableSobreLaSuma, embargableDelSueldo, sumaCentimos]

/-- [RGR 82.2] La cantidad embargada puede detraerse de la percepción que fije el órgano de recaudación, y
si el obligado propone otra se le acepta cuando no obstaculiza el cobro. -/
def seAceptaLaPropuestaDelObligado (obstaculizaElCobro : Bool) : Bool :=
  !obstaculizaElCobro

/-- [RGR 82.2] La propuesta del obligado se acepta si no obstaculiza el cobro. -/
theorem se_acepta_la_propuesta_si_no_obstaculiza :
    seAceptaLaPropuestaDelObligado false = true := by decide

/-- [RGR 82.2] Si obstaculiza el cobro, no se acepta. -/
theorem no_se_acepta_si_obstaculiza : seAceptaLaPropuestaDelObligado true = false := by decide

/-- [RGR 82.3] Con percepciones futuras y otros bienes embargables, una vez cobradas las vencidas pueden
embargarse esos bienes sin esperar a los devengos sucesivos. -/
def sePuedeEmbargarOtrosBienes (hayOtrosBienes cobradasLasVencidas : Bool) : Bool :=
  hayOtrosBienes && cobradasLasVencidas

/-- [RGR 82.3] Cobradas las percepciones vencidas, se embargan los demás bienes. -/
theorem cobradas_las_vencidas_se_embargan_los_demas :
    sePuedeEmbargarOtrosBienes true true = true := by decide

/-- [RGR 82.3] Sin cobrar las vencidas no se acude a los demás bienes. -/
theorem sin_cobrar_las_vencidas_no_se_acude_a_los_demas :
    sePuedeEmbargarOtrosBienes true false = false := by decide

/-- [RGR 82.3] Sin otros bienes embargables no hay a qué acudir. -/
theorem sin_otros_bienes_no_hay_a_que_acudir :
    sePuedeEmbargarOtrosBienes false true = false := by decide

/-- [RGR 82.3] Cubierto el débito, se notifica al pagador la finalización de las retenciones. -/
def seNotificaLaFinalizacionDeLasRetenciones (debitoCubierto : Bool) : Bool :=
  debitoCubierto

/-- [RGR 82.3] Cubierto el débito se pone fin a las retenciones. -/
theorem cubierto_el_debito_cesan_las_retenciones :
    seNotificaLaFinalizacionDeLasRetenciones true = true := rfl

/-- [RGR 83.1] Circunstancias que debe especificar la diligencia de embargo de bienes inmuebles. -/
structure DiligenciaInmueble where
  /-- [RGR 83.1.a)] Datos identificativos del titular y, en su caso, del poseedor. -/
  datosDelTitularYPoseedor : Bool
  /-- [RGR 83.1.b)] y c)] Descripción de la finca rústica o urbana. -/
  descripcionDeLaFinca : Bool
  /-- [RGR 83.1.d)] Derechos del obligado sobre los inmuebles embargados. -/
  derechosDelObligado : Bool
  /-- [RGR 83.1.e)] Importe del débito y de la responsabilidad a que se afecta el inmueble. -/
  importeYResponsabilidad : Bool
  /-- [RGR 83.1.f)] Advertencia de la anotación preventiva de embargo. -/
  advertenciaDeAnotacion : Bool
  /-- [RGR 83.1.g)] Estado civil y régimen económico del matrimonio, si consta. -/
  estadoCivilYRegimen : Bool
  deriving Repr, DecidableEq

/-- [RGR 83.1] La diligencia del inmueble debe reunir las seis circunstancias. -/
def DiligenciaInmueble.esCompleta (d : DiligenciaInmueble) : Bool :=
  d.datosDelTitularYPoseedor && d.descripcionDeLaFinca && d.derechosDelObligado &&
    d.importeYResponsabilidad && d.advertenciaDeAnotacion && d.estadoCivilYRegimen

/-- [RGR 83.1.f)] Sin la advertencia de la anotación preventiva la diligencia está incompleta. -/
theorem sin_advertencia_de_anotacion_la_diligencia_esta_incompleta :
    ({ datosDelTitularYPoseedor := true, descripcionDeLaFinca := true, derechosDelObligado := true,
        importeYResponsabilidad := true, advertenciaDeAnotacion := false,
        estadoCivilYRegimen := true } : DiligenciaInmueble).esCompleta = false := by decide

/-- [RGR 83.1] La diligencia con las seis circunstancias está completa. -/
theorem la_diligencia_del_inmueble_completa :
    ({ datosDelTitularYPoseedor := true, descripcionDeLaFinca := true, derechosDelObligado := true,
        importeYResponsabilidad := true, advertenciaDeAnotacion := true,
        estadoCivilYRegimen := true } : DiligenciaInmueble).esCompleta = true := by decide

/-- [RGR 83.3] Plazo para practicar el deslinde, en días. -/
def diasParaElDeslinde : Nat := 15

/-- [RGR 83.3] El deslinde se practica en el plazo de quince días, tanto con funcionario técnico como con
empresa especializada. -/
theorem el_deslinde_tiene_quince_dias : diasParaElDeslinde = 15 := rfl

/-- [RGR 83.2] Al notificar la diligencia se requieren los títulos de propiedad a los titulares. -/
def seRequierenLosTitulosEnLaDiligencia : Bool := true

/-- [RGR 83.2] Los títulos se reclaman ya en la notificación de la diligencia del inmueble. -/
theorem se_requieren_los_titulos_con_la_diligencia :
    seRequierenLosTitulosEnLaDiligencia = true := rfl

/-- [RGR 84.1] La Administración solicita la anotación preventiva del embargo en el Registro de la
Propiedad. -/
def seSolicitaAnotacionPreventiva (bienInscribibleEnElRegistroDeLaPropiedad : Bool) : Bool :=
  bienInscribibleEnElRegistroDeLaPropiedad

/-- [RGR 84.1] El embargo de un inmueble conlleva la solicitud de anotación preventiva. -/
theorem el_inmueble_lleva_anotacion_preventiva :
    seSolicitaAnotacionPreventiva true = true := rfl

/-- [RGR 84.2] La anotación exige que se hayan practicado todas las notificaciones exigidas: en su defecto,
se practican antes. -/
def hayQueNotificarAntesDeAnotar (todasLasNotificacionesPracticadas : Bool) : Bool :=
  !todasLasNotificacionesPracticadas

/-- [RGR 84.2] Practicadas las notificaciones no hay que repetirlas. -/
theorem practicadas_las_notificaciones_no_hay_que_repetirlas :
    hayQueNotificarAntesDeAnotar true = false := by decide

/-- [RGR 84.2] Si falta alguna notificación, se practica antes de anotar. -/
theorem si_falta_alguna_notificacion_se_practica :
    hayQueNotificarAntesDeAnotar false = true := by decide

/-- [RGR 85] Requisitos del mandamiento para la anotación preventiva de embargo: las seis letras del
precepto. -/
structure MandamientoDeAnotacion where
  /-- [RGR 85.a)] Certificación de la providencia y de la diligencia de embargo. -/
  certificacionDeProvidenciaYDiligencia : Bool
  /-- [RGR 85.b)] Descripción del derecho del obligado sobre los bienes. -/
  descripcionDelDerecho : Bool
  /-- [RGR 85.c)] Nombre y apellidos o razón social del poseedor de las fincas. -/
  datosDelPoseedor : Bool
  /-- [RGR 85.d)] Importe del débito y de la responsabilidad a que se afecta el inmueble. -/
  importeYResponsabilidad : Bool
  /-- [RGR 85.e)] Que la anotación se hace a favor del acreedor. -/
  anotacionAFavorDelAcreedor : Bool
  /-- [RGR 85.f)] Expresión de que no se pueden facilitar más datos que los del mandamiento. -/
  noHayMasDatosQueLosDelMandamiento : Bool
  deriving Repr, DecidableEq

/-- [RGR 85] El mandamiento debe contener los seis extremos que se comprueban. -/
def MandamientoDeAnotacion.esCompleto (m : MandamientoDeAnotacion) : Bool :=
  m.certificacionDeProvidenciaYDiligencia && m.descripcionDelDerecho && m.datosDelPoseedor &&
    m.importeYResponsabilidad && m.anotacionAFavorDelAcreedor && m.noHayMasDatosQueLosDelMandamiento

/-- [RGR 85.a)] Sin la certificación de la providencia y de la diligencia el mandamiento no sirve. -/
theorem sin_certificacion_no_hay_mandamiento :
    ({ certificacionDeProvidenciaYDiligencia := false, descripcionDelDerecho := true,
        datosDelPoseedor := true, importeYResponsabilidad := true, anotacionAFavorDelAcreedor := true,
        noHayMasDatosQueLosDelMandamiento := true } :
      MandamientoDeAnotacion).esCompleto = false := by decide

/-- [RGR 85.e)] Sin la indicación de que la anotación se hace a favor del acreedor, el mandamiento está
incompleto. -/
theorem sin_anotacion_a_favor_del_acreedor_no_hay_mandamiento :
    ({ certificacionDeProvidenciaYDiligencia := true, descripcionDelDerecho := true,
        datosDelPoseedor := true, importeYResponsabilidad := true, anotacionAFavorDelAcreedor := false,
        noHayMasDatosQueLosDelMandamiento := true } :
      MandamientoDeAnotacion).esCompleto = false := by decide

/-- [RGR 85.c)] Sin el nombre del poseedor de las fincas el mandamiento está incompleto. -/
theorem sin_datos_del_poseedor_no_hay_mandamiento :
    ({ certificacionDeProvidenciaYDiligencia := true, descripcionDelDerecho := true,
        datosDelPoseedor := false, importeYResponsabilidad := true, anotacionAFavorDelAcreedor := true,
        noHayMasDatosQueLosDelMandamiento := true } :
      MandamientoDeAnotacion).esCompleto = false := by decide

/-- [RGR 85.f)] Sin la expresión de que no hay más datos que los del mandamiento, el mandamiento está
incompleto. -/
theorem sin_la_expresion_de_los_datos_no_hay_mandamiento :
    ({ certificacionDeProvidenciaYDiligencia := true, descripcionDelDerecho := true,
        datosDelPoseedor := true, importeYResponsabilidad := true, anotacionAFavorDelAcreedor := true,
        noHayMasDatosQueLosDelMandamiento := false } :
      MandamientoDeAnotacion).esCompleto = false := by decide

/-- [RGR 86.1] Los mandamientos se presentan por triplicado: uno se devuelve con nota de referencia, otro
con nota de la anotación y el tercero queda archivado. -/
def ejemplaresDelMandamiento : Nat := 3

/-- [RGR 86.1] El mandamiento se presenta por triplicado. -/
theorem el_mandamiento_va_por_triplicado : ejemplaresDelMandamiento = 3 := rfl

/-- [RGR 86.4] Cuando lo exigen las actuaciones se presenta mandamiento de prórroga de las anotaciones. -/
def procedeProrrogaDeLaAnotacion (loExigenLasActuaciones : Bool) : Bool :=
  loExigenLasActuaciones

/-- [RGR 86.4] La prórroga se solicita cuando lo exigen las actuaciones. -/
theorem la_prorroga_se_pide_cuando_lo_exigen_las_actuaciones :
    procedeProrrogaDeLaAnotacion true = true := rfl

/-- [RGR 87.1] Devuelto el mandamiento por defecto subsanable, se subsana en el acto o dentro del plazo de la
legislación registral. -/
def seSubsanaElDefecto (defectoSubsanable : Bool) : Bool :=
  defectoSubsanable

/-- [RGR 87.1] El defecto subsanable se subsana. -/
theorem el_defecto_subsanable_se_subsana : seSubsanaElDefecto true = true := rfl

/-- [RGR 87.1] Sin defecto subsanable no hay nada que subsanar. -/
theorem sin_defecto_no_hay_subsanacion : seSubsanaElDefecto false = false := rfl

/-- [RGR 88.1] Los registradores practican los asientos y expiden las certificaciones dentro de los plazos
de la legislación hipotecaria. -/
def elRegistradorPuedeDilatarLosAsientos : Bool :=
  false

/-- [RGR 88.1] El registrador no puede dilatar los asientos más allá de los plazos hipotecarios. -/
theorem el_registrador_no_puede_dilatar : elRegistradorPuedeDilatarLosAsientos = false := rfl

/-- [RGR 89.1] El embargo de intereses, rentas y frutos se notifica a la persona o entidad pagadora, que debe
retenerlos e ingresarlos hasta cubrir la cantidad adeudada. -/
def elPagadorRetieneLasRentas (notificadaLaDiligencia : Bool) : Bool :=
  notificadaLaDiligencia

/-- [RGR 89.1] Notificada la diligencia, el pagador retiene las rentas. -/
theorem notificada_la_diligencia_el_pagador_retiene :
    elPagadorRetieneLasRentas true = true := rfl

/-- [RGR 89.1] Sin notificación al pagador, éste no queda obligado a retener. -/
theorem sin_notificacion_el_pagador_no_retiene :
    elPagadorRetieneLasRentas false = false := rfl

/-- [RGR 89.2] Los frutos de la explotación de una obra protegida por la propiedad intelectual se consideran
salarios y se embargan conforme al art. 82. -/
theorem los_frutos_intelectuales_se_embargan_como_salarios :
    embargableDelSueldo (fun _ => 0) (euros 100) = euros 100 := by decide

/-- [RGR 89.3] En los frutos de empresas o actividades comerciales, industriales y agrícolas se puede nombrar
administrador o interventor conforme al art. 170.5 de la Ley 58/2003. -/
def sePuedeNombrarInterventorEnLosFrutos (frutosDeEmpresaOActividad : Bool) : Bool :=
  frutosDeEmpresaOActividad

/-- [RGR 89.3] En los frutos de una actividad empresarial cabe nombrar interventor. -/
theorem en_los_frutos_empresariales_cabe_interventor :
    sePuedeNombrarInterventorEnLosFrutos true = true := rfl

/-- [RGR 89.4] Si los frutos están asegurados, se notifica a la entidad aseguradora el embargo de las
indemnizaciones. -/
def seNotificaALaAseguradora (frutosAsegurados : Bool) : Bool :=
  frutosAsegurados

/-- [RGR 89.4] Con frutos asegurados se notifica a la aseguradora. -/
theorem con_frutos_asegurados_se_notifica :
    seNotificaALaAseguradora true = true := rfl

/-- [RGR 90.3] Bienes y derechos que comprende el embargo de establecimientos mercantiles e industriales. -/
inductive BienDeEstablecimiento where
  /-- [RGR 90.3.a)] Derecho de cesión del contrato de arrendamiento del local e instalaciones. -/
  | derechoDeCesionDelArrendamiento
  /-- [RGR 90.3.b)] Derechos de propiedad intelectual e industrial. -/
  | derechosDePropiedadIntelectualEIndustrial
  /-- [RGR 90.3.c)] Utillaje, máquinas, mobiliario, utensilios e instrumentos de producción. -/
  | utillajeYMaquinaria
  /-- [RGR 90.3.d)] Mercaderías y materias primas. -/
  | mercaderiasYMateriasPrimas
  /-- [RGR 90.3.e)] Posibles indemnizaciones. -/
  | posiblesIndemnizaciones
  deriving Repr, DecidableEq

/-- [RGR 90.3] Los grupos de bienes que comprende el embargo del establecimiento. -/
def bienesDelEstablecimiento : List BienDeEstablecimiento :=
  [.derechoDeCesionDelArrendamiento, .derechosDePropiedadIntelectualEIndustrial, .utillajeYMaquinaria,
    .mercaderiasYMateriasPrimas, .posiblesIndemnizaciones]

/-- [RGR 90.3] El embargo del establecimiento comprende cinco grupos de bienes. -/
theorem el_embargo_del_establecimiento_comprende_cinco_grupos :
    bienesDelEstablecimiento.length = 5 := rfl

/-- [RGR 90.3.c)] El utillaje y la maquinaria entran en el embargo del establecimiento. -/
theorem el_utillaje_entra_en_el_embargo_del_establecimiento :
    BienDeEstablecimiento.utillajeYMaquinaria ∈ bienesDelEstablecimiento := by decide

/-- [RGR 90.6] Medidas que pueden acordarse en el embargo del establecimiento. -/
inductive MedidaEnElEstablecimiento where
  /-- [RGR 90.6.a)] El precinto del local hasta la enajenación. -/
  | precintoDelLocal
  /-- [RGR 90.6.b)] El nombramiento de un funcionario administrador o interventor. -/
  | nombramientoDeAdministradorOInterventor
  deriving Repr, DecidableEq

/-- [RGR 90.6.b)] El nombramiento de administrador o interventor exige audiencia previa del titular. -/
def exigeAudienciaPrevia : MedidaEnElEstablecimiento → Bool
  | .precintoDelLocal => false
  | .nombramientoDeAdministradorOInterventor => true

/-- [RGR 90.6.b)] El interventor se nombra previa audiencia del titular; el precinto, no. -/
theorem el_interventor_exige_audiencia_y_el_precinto_no :
    exigeAudienciaPrevia .nombramientoDeAdministradorOInterventor = true ∧
      exigeAudienciaPrevia .precintoDelLocal = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 90.4] Si el inmueble está arrendado, se notifica la diligencia al arrendador. -/
def seNotificaAlArrendador (elInmuebleEstaArrendado : Bool) : Bool :=
  elInmuebleEstaArrendado

/-- [RGR 90.4] Con el local arrendado se notifica al arrendador. -/
theorem con_el_local_arrendado_se_notifica_al_arrendador :
    seNotificaAlArrendador true = true := rfl

/-- [RGR 91.1] Los metales preciosos, piedras finas, joyería, orfebrería y antigüedades se embargan mediante
su detalle en diligencia y con las precauciones para impedir su sustitución, y se depositan conforme a los
arts. 94 a 96. -/
def seDepositanLosObjetosDeValor (metalesPiedrasJoyasOAntiguedades : Bool) : Bool :=
  metalesPiedrasJoyasOAntiguedades

/-- [RGR 91.1] Los objetos de valor embargados se depositan conforme a los arts. 94 a 96. -/
theorem los_objetos_de_valor_se_depositan :
    seDepositanLosObjetosDeValor true = true := rfl

/-- [RGR 92.4] Plazo para que el obligado ponga a disposición del órgano los vehículos embargados, en
días. -/
def diasParaPonerElVehiculoADisposicion : Nat := 5

/-- [RGR 92.4] El vehículo embargado se pone a disposición en cinco días. -/
theorem el_vehiculo_se_pone_a_disposicion_en_cinco_dias :
    diasParaPonerElVehiculoADisposicion = 5 := rfl

/-- [RGR 92.4] Si el obligado no pone el vehículo a disposición ni se localiza, se ordena a las autoridades
de vigilancia de la circulación su captura, depósito y precinto. -/
def seOrdenaLaCapturaDelVehiculo (puestoADisposicion localizado : Bool) : Bool :=
  !puestoADisposicion || !localizado

/-- [RGR 92.4] Puesto a disposición y localizado, no hay captura. -/
theorem si_esta_a_disposicion_no_hay_captura :
    seOrdenaLaCapturaDelVehiculo true true = false := by decide

/-- [RGR 92.4] No puesto a disposición, se ordena la captura. -/
theorem si_no_se_pone_a_disposicion_hay_captura :
    seOrdenaLaCapturaDelVehiculo false true = true := by decide

/-- [RGR 92.4] No localizado el vehículo, se ordena su captura. -/
theorem si_no_se_localiza_hay_captura :
    seOrdenaLaCapturaDelVehiculo true false = true := by decide

/-- [RGR 92.3] Siempre que el embargo afecte a bienes inscribibles en el Registro de Bienes Muebles se
expide mandamiento de anotación preventiva. -/
def seExpideMandamientoDeBienesMuebles (bienInscribibleEnElRegistroDeBienesMuebles : Bool) : Bool :=
  bienInscribibleEnElRegistroDeBienesMuebles

/-- [RGR 92.3] El bien inscribible en el Registro de Bienes Muebles lleva mandamiento de anotación. -/
theorem el_bien_mueble_inscribible_lleva_mandamiento :
    seExpideMandamientoDeBienesMuebles true = true := rfl

/-- [RGR 93.1] Para el embargo de créditos y derechos realizables a largo plazo se sigue el procedimiento de
los arts. 80 y 81, con su mismo plazo de cinco días para la relación de valores. -/
theorem el_largo_plazo_sigue_el_plazo_de_los_valores :
    diasParaLaRelacionDeValores = diasParaLaRetencionDeFondos := rfl

/-- [RGR 93.2] El derecho a las prestaciones de un plan de pensiones es embargable, pero el embargo no se
ejecuta hasta que se causa el derecho a la prestación o se hace efectivo por enfermedad grave o desempleo de
larga duración. -/
def seEjecutaElEmbargoDelPlanDePensiones (causadoElDerechoALaPrestacion : Bool) : Bool :=
  causadoElDerechoALaPrestacion

/-- [RGR 93.2] Sin causarse el derecho a la prestación no se ejecuta el embargo del plan. -/
theorem sin_causarse_el_derecho_no_se_ejecuta :
    seEjecutaElEmbargoDelPlanDePensiones false = false := rfl

/-- [RGR 93.2] Causado el derecho a la prestación, el embargo se ejecuta. -/
theorem causado_el_derecho_se_ejecuta :
    seEjecutaElEmbargoDelPlanDePensiones true = true := rfl

/-- [RGR 93.2] Plazo para que las entidades gestoras den traslado del embargo, en días. -/
def diasParaElTrasladoDelEmbargoDelPlan : Nat := 10

/-- [RGR 93.2] Las entidades gestoras dan traslado del embargo en diez días. -/
theorem el_traslado_del_embargo_del_plan_tiene_diez_dias :
    diasParaElTrasladoDelEmbargoDelPlan = 10 := rfl

/-- [RGR 94.1] Lugar del depósito de los bienes embargados. -/
inductive LugarDeDeposito where
  /-- [RGR 94.2] En la propia entidad de crédito u otra que ofrezca garantías de seguridad y solvencia. -/
  | enLaEntidadDondeSeHallaban
  /-- [RGR 94.3.a)] En recintos o locales de la propia Administración. -/
  | enLocalesDeLaAdministracion
  /-- [RGR 94.3.b)] En locales de otros entes públicos, incluidos museos, bibliotecas o depósitos de
  vehículos. -/
  | enLocalesDeOtrosEntesPublicos
  /-- [RGR 94.3.c)] En locales de empresas dedicadas habitualmente al depósito. -/
  | enEmpresasDeDeposito
  /-- [RGR 94.3.d)] En locales de otras personas o entidades que ofrezcan garantías. -/
  | enLocalesDeTercerosConGarantias
  /-- [RGR 94.3.e)] En locales del obligado, con precinto y considerándose depósito necesario. -/
  | enLocalesDelObligado
  deriving Repr, DecidableEq

/-- [RGR 94.3.e)] El depósito en locales del obligado se considera necesario y no puede oponerse. -/
def elObligadoPuedeOponerseAlDepositoEnSusLocales : Bool :=
  false

/-- [RGR 94.3.e)] El obligado no puede oponerse al depósito en sus propios locales. -/
theorem el_obligado_no_puede_oponerse_al_deposito :
    elObligadoPuedeOponerseAlDepositoEnSusLocales = false := rfl

/-- [RGR 94.3.e)] El depósito en locales del obligado exige precinto o medidas de seguridad. -/
def elDepositoEnLocalesDelObligadoExigePrecinto : Bool :=
  true

/-- [RGR 94.3.e)] En los locales del obligado se procede al precinto. -/
theorem en_los_locales_del_obligado_se_precinta :
    elDepositoEnLocalesDelObligadoExigePrecinto = true := rfl

/-- [RGR 95.1] Deberes del depositario. -/
structure DeberesDelDepositario where
  /-- [RGR 95.1] Custodiar y conservar los bienes. -/
  custodiaYConservacion : Bool
  /-- [RGR 95.1] Devolverlos cuando sea requerido. -/
  devolucionCuandoSeLeRequiera : Bool
  /-- [RGR 95.1] Actuar con la diligencia debida. -/
  diligenciaDebida : Bool
  deriving Repr, DecidableEq

/-- [RGR 95.1] El depositario cumple si custodia, conserva, devuelve y actúa con diligencia. -/
def DeberesDelDepositario.cumple (d : DeberesDelDepositario) : Bool :=
  d.custodiaYConservacion && d.devolucionCuandoSeLeRequiera && d.diligenciaDebida

/-- [RGR 95.1] El depositario que no devuelve los bienes incumple. -/
theorem el_depositario_que_no_devuelve_incumple :
    ({ custodiaYConservacion := true, devolucionCuandoSeLeRequiera := false,
        diligenciaDebida := true } : DeberesDelDepositario).cumple = false := by decide

/-- [RGR 95.1] El depositario cumple con los tres deberes. -/
theorem el_depositario_con_los_tres_deberes_cumple :
    ({ custodiaYConservacion := true, devolucionCuandoSeLeRequiera := true,
        diligenciaDebida := true } : DeberesDelDepositario).cumple = true := by decide

/-- [RGR 95.1] Los actos que excedan de la mera custodia, conservación y devolución precisan autorización
del órgano de recaudación. -/
def precisaAutorizacion (elActoExcedeLaMeraCustodia : Bool) : Bool :=
  elActoExcedeLaMeraCustodia

/-- [RGR 95.1] La venta de bienes por el depositario excede la custodia y precisa autorización. -/
theorem la_venta_por_el_depositario_precisa_autorizacion :
    precisaAutorizacion true = true := rfl

/-- [RGR 95.1] La mera custodia no precisa autorización. -/
theorem la_mera_custodia_no_precisa_autorizacion :
    precisaAutorizacion false = false := rfl

/-- [RGR 96.1] El depositario, salvo que sea el propio obligado, tiene derecho a la retribución convenida y
al reembolso de los gastos del depósito. -/
def tieneDerechoARetribucion (elDepositarioEsElPropioObligado : Bool) : Bool :=
  !elDepositarioEsElPropioObligado

/-- [RGR 96.1] El obligado que actúa como depositario no cobra retribución. -/
theorem el_obligado_depositario_no_cobra :
    tieneDerechoARetribucion true = false := by decide

/-- [RGR 96.1] El depositario ajeno al obligado tiene derecho a retribución. -/
theorem el_depositario_ajeno_cobra : tieneDerechoARetribucion false = true := by decide

/-- [RGR 96.2] El depositario tiene el deber de rendir las cuentas que le ordene el órgano de recaudación. -/
def debeRendirCuentas (seLeOrdenaRendirlas : Bool) : Bool :=
  seLeOrdenaRendirlas

/-- [RGR 96.2] Ordenada la rendición de cuentas, el depositario debe rendirlas. -/
theorem ordenadas_las_cuentas_debe_rendirlas :
    debeRendirCuentas true = true := rfl

/-- [RGR 96.3] El depositario que incumple sus obligaciones puede ser declarado responsable solidario de la
deuda en los términos del art. 42.2 de la Ley 58/2003. -/
def puedeSerResponsableSolidario (incumplioSusObligacionesComoDepositario : Bool) : Bool :=
  incumplioSusObligacionesComoDepositario

/-- [RGR 96.3] El depositario que incumple puede responder solidariamente. -/
theorem el_depositario_incumplidor_responde :
    puedeSerResponsableSolidario true = true := rfl

/-- [RGR 96.3] El depositario que cumple no responde. -/
theorem el_depositario_cumplidor_no_responde :
    puedeSerResponsableSolidario false = false := rfl

/-! ## Título III — enajenación de los bienes embargados (arts. 97 a 107) -/

/-- [RGR 99.4] Clases de bienes del orden legal de embargo del art. 169.2 de la Ley 58/2003, con el
artículo de este reglamento que regula cada una. -/
inductive ClaseBien where
  /-- [RGR 78] Dinero en efectivo. -/
  | dineroEnEfectivo
  /-- [RGR 79] Dinero en cuentas abiertas en entidades de crédito. -/
  | dineroEnCuentas
  /-- [RGR 80] Valores. -/
  | valores
  /-- [RGR 81] Créditos, efectos y derechos realizables en el acto o a corto plazo. -/
  | creditosCortoPlazo
  /-- [RGR 82] Sueldos, salarios y pensiones. -/
  | sueldosSalariosYPensiones
  /-- [RGR 83] Bienes inmuebles. -/
  | inmuebles
  /-- [RGR 89] Intereses, rentas y frutos de toda especie. -/
  | interesesRentasYFrutos
  /-- [RGR 90] Establecimientos mercantiles o industriales. -/
  | establecimientosMercantiles
  /-- [RGR 91] Metales preciosos, piedras finas, joyería, orfebrería y antigüedades. -/
  | metalesPreciosos
  /-- [RGR 92] Bienes muebles y semovientes. -/
  | bienesMueblesYSemovientes
  /-- [RGR 93] Créditos, efectos y derechos realizables a largo plazo. -/
  | creditosLargoPlazo
  deriving Repr, DecidableEq

/-- [RGR 99.4] El artículo del reglamento que regula cada clase del orden legal de embargo. -/
def ClaseBien.articuloDelReglamento : ClaseBien → Nat
  | .dineroEnEfectivo => 78
  | .dineroEnCuentas => 79
  | .valores => 80
  | .creditosCortoPlazo => 81
  | .sueldosSalariosYPensiones => 82
  | .inmuebles => 83
  | .interesesRentasYFrutos => 89
  | .establecimientosMercantiles => 90
  | .metalesPreciosos => 91
  | .bienesMueblesYSemovientes => 92
  | .creditosLargoPlazo => 93

/-- [RGR 99.4] Escalón que cada clase ocupa en el orden legal del art. 169.2 de la Ley 58/2003, de 1 a 9: las
letras a) y b) agrupan dos clases cada una. -/
def ClaseBien.escalonLegal : ClaseBien → Nat
  | .dineroEnEfectivo => 1
  | .dineroEnCuentas => 1
  | .valores => 2
  | .creditosCortoPlazo => 2
  | .sueldosSalariosYPensiones => 3
  | .inmuebles => 4
  | .interesesRentasYFrutos => 5
  | .establecimientosMercantiles => 6
  | .metalesPreciosos => 7
  | .bienesMueblesYSemovientes => 8
  | .creditosLargoPlazo => 9

/-- [RGR 99.4] Todas las clases del orden legal se regulan entre los arts. 78 y 93 del reglamento. -/
theorem las_clases_se_regulan_entre_los_arts_78_y_93 (c : ClaseBien) :
    78 ≤ c.articuloDelReglamento ∧ c.articuloDelReglamento ≤ 93 := by
  cases c <;> decide

/-- [RGR 99.4] El orden legal tiene nueve escalones y ninguno se sale de ese rango. -/
theorem el_orden_legal_tiene_nueve_escalones (c : ClaseBien) :
    0 < c.escalonLegal ∧ c.escalonLegal ≤ 9 := by
  cases c <;> decide

/-- [RGR 99.4] Las clases con el mismo escalón son las que la ley agrupa en la misma letra: el dinero en
efectivo y en cuentas, y los valores y los créditos a corto plazo. -/
theorem las_clases_del_mismo_escalon :
    ClaseBien.dineroEnEfectivo.escalonLegal = ClaseBien.dineroEnCuentas.escalonLegal ∧
      ClaseBien.valores.escalonLegal = ClaseBien.creditosCortoPlazo.escalonLegal := by
  refine ⟨rfl, rfl⟩

/-- [RGR 99.4] Los valores y los créditos a corto plazo comparten el escalón segundo pero se regulan en
artículos consecutivos: es la única letra de la ley desdoblada en dos artículos. -/
theorem los_valores_y_los_creditos_cortos_se_regulan_aparte :
    ClaseBien.valores.escalonLegal = ClaseBien.creditosCortoPlazo.escalonLegal ∧
      ClaseBien.valores.articuloDelReglamento + 1 =
        ClaseBien.creditosCortoPlazo.articuloDelReglamento := by
  refine ⟨rfl, rfl⟩

/-- [RGR 99.4] El orden de los artículos del reglamento coincide con el orden legal, salvo el par
valores/créditos a corto plazo, que la ley agrupa en la misma letra. -/
theorem el_orden_de_los_articulos_sigue_el_orden_legal :
    ClaseBien.dineroEnEfectivo.articuloDelReglamento < ClaseBien.inmuebles.articuloDelReglamento ∧
      ClaseBien.inmuebles.articuloDelReglamento <
        ClaseBien.creditosLargoPlazo.articuloDelReglamento := by
  refine ⟨by decide, by decide⟩

/-- [RGR 99.4] Bien embargable en el orden de enajenación. -/
structure BienEnOrdenLegal where
  /-- Clase del bien. -/
  clase : ClaseBien
  /-- Su traba exige la entrada en el domicilio del obligado. -/
  exigeEntradaEnElDomicilio : Bool := false
  deriving Repr, DecidableEq

/-- [RGR 99.4] Se enajena antes el bien que no exige entrar en el domicilio y, dentro de cada grupo, el de
escalón legal anterior. -/
def seEnajenaAntes (a b : BienEnOrdenLegal) : Bool :=
  if a.exigeEntradaEnElDomicilio != b.exigeEntradaEnElDomicilio then !a.exigeEntradaEnElDomicilio
  else decide (a.clase.escalonLegal < b.clase.escalonLegal)

/-- [RGR 99.4] El dinero se enajena antes que los inmuebles. -/
theorem el_dinero_antes_que_los_inmuebles :
    seEnajenaAntes { clase := .dineroEnCuentas } { clase := .inmuebles } = true := by decide

/-- [RGR 99.4] Los inmuebles se enajenan antes que los establecimientos mercantiles. -/
theorem los_inmuebles_antes_que_los_establecimientos :
    seEnajenaAntes { clase := .inmuebles } { clase := .establecimientosMercantiles } = true := by
  decide

/-- [RGR 99.4] Los créditos a largo plazo son la última clase del orden legal. -/
theorem los_creditos_largos_son_la_ultima_clase :
    seEnajenaAntes { clase := .bienesMueblesYSemovientes } { clase := .creditosLargoPlazo } = true := by
  decide

/-- [RGR 99.4] Los bienes cuya traba exige entrar en el domicilio se enajenan en último lugar, sea cual sea
su clase. -/
theorem la_entrada_en_el_domicilio_va_al_final :
    seEnajenaAntes { clase := .creditosLargoPlazo }
      { clase := .dineroEnEfectivo, exigeEntradaEnElDomicilio := true } = true := by decide

/-- [RGR 99.4] Entre dos bienes que exigen entrar en el domicilio vuelve a regir el orden legal. -/
theorem entre_dos_con_entrada_rige_el_orden_legal :
    seEnajenaAntes { clase := .dineroEnCuentas, exigeEntradaEnElDomicilio := true }
      { clase := .inmuebles, exigeEntradaEnElDomicilio := true } = true := by decide

/-- [RGR 99.4] La aparición posterior de otros bienes no afecta a la validez de las enajenaciones ya
realizadas. -/
def laAparicionPosteriorInvalidaLoEnajenado : Bool :=
  false

/-- [RGR 99.4] La enajenación ya realizada no se invalida por aparecer bienes anteriores en el orden. -/
theorem la_aparicion_posterior_no_invalida : laAparicionPosteriorInvalidaLoEnajenado = false := rfl

/-- [RGR 99.1] Los bienes trabados pueden distribuirse en lotes de análoga naturaleza. -/
def seFormanLotes (bienesDeAnalogaNaturaleza : Bool) : Bool :=
  bienesDeAnalogaNaturaleza

/-- [RGR 99.1] Los bienes de análoga naturaleza se agrupan en lotes. -/
theorem los_bienes_de_analoga_naturaleza_se_agrupan :
    seFormanLotes true = true := rfl

/-- [RGR 99.3] Puede formarse un solo lote con bienes gravados con una misma hipoteca o carga real. -/
def seFormaUnSoloLotePorCargaComun (hayUnaMismaCargaReal : Bool) : Bool :=
  hayUnaMismaCargaReal

/-- [RGR 99.3] Los bienes con una misma hipoteca forman un solo lote. -/
theorem los_bienes_con_la_misma_hipoteca_forman_un_lote :
    seFormaUnSoloLotePorCargaComun true = true := rfl

/-- [RGR 97.3] Umbral de discrepancia de la valoración: el 20 % de la menor de las dos tasaciones. -/
def umbralDeDiscrepancia (menor : Centimos) : Centimos :=
  aplicarPorcentaje menor 20

/-- [RGR 97.3] Diferencia entre las dos valoraciones. -/
def diferenciaDeValoraciones (a b : Centimos) : Centimos :=
  maxCentimos a b - minCentimos a b

/-- [RGR 97.3] ¿La diferencia excede del 20 % de la menor de las valoraciones? -/
def excedeElUmbral (a b : Centimos) : Bool :=
  decide (umbralDeDiscrepancia (minCentimos a b) < diferenciaDeValoraciones a b)

/-- [RGR 97.3] Una diferencia de 100 € sobre 1.000 € no excede del 20 %. -/
theorem una_diferencia_del_diez_por_ciento_no_excede :
    excedeElUmbral (euros 1000) (euros 1100) = false := by decide

/-- [RGR 97.3] Una diferencia de exactamente el 20 % de la menor no excede: la ley habla de «no excede del
20 por ciento». -/
theorem la_diferencia_del_veinte_por_ciento_exacto_no_excede :
    excedeElUmbral (euros 1000) (euros 1200) = false := by decide

/-- [RGR 97.3] Un céntimo más de diferencia ya excede del umbral. -/
theorem un_centimo_mas_de_diferencia_excede :
    excedeElUmbral 100000 120001 = true := by decide

/-- [RGR 97.3] El umbral de discrepancia sobre una tasación menor de 1.000 € son 200 €. -/
theorem el_umbral_sobre_mil_euros : umbralDeDiscrepancia (euros 1000) = euros 200 := by decide

/-- [RGR 97.3] La diferencia entre 1.000 € y 1.300 € es de 300 €. -/
theorem la_diferencia_entre_dos_tasaciones :
    diferenciaDeValoraciones (euros 1300) (euros 1000) = euros 300 := by decide

/-- [RGR 97.3] Si la diferencia no excede del 20 % de la menor, se estima como valor el de la tasación más
alta; si excede, el valor lo fija el acuerdo entre las partes. -/
def valorAplicable (a b : Centimos) (valorAcordado : Option Centimos) : Option Centimos :=
  if excedeElUmbral a b then valorAcordado else some (maxCentimos a b)

/-- [RGR 97.3] Sin discrepancia relevante rige la tasación más alta. -/
theorem sin_discrepancia_relevante_rige_la_mas_alta :
    valorAplicable (euros 1000) (euros 1100) none = some (euros 1100) := by decide

/-- [RGR 97.3] Con discrepancia superior al umbral y sin acuerdo no hay valor aplicable: hay que dirimir o
pedir nueva valoración. -/
theorem con_discrepancia_y_sin_acuerdo_no_hay_valor :
    valorAplicable (euros 1000) (euros 1300) none = none := by decide

/-- [RGR 97.3] Con discrepancia y acuerdo escrito, rige el valor acordado. -/
theorem con_acuerdo_rige_el_valor_acordado :
    valorAplicable (euros 1000) (euros 1300) (some (euros 1250)) = some (euros 1250) := by decide

/-- [RGR 97.3] Plazo para presentar la valoración contradictoria, en días. -/
def diasParaLaValoracionContradictoria : Nat := 15

/-- [RGR 97.4] Plazo máximo para la nueva valoración por perito, en días. -/
def diasParaLaNuevaValoracion : Nat := 15

/-- [RGR 97.3] y 97.4] La valoración contradictoria y la nueva valoración del perito tienen el mismo plazo
de quince días. -/
theorem los_dos_plazos_de_la_valoracion_son_iguales :
    diasParaLaValoracionContradictoria = diasParaLaNuevaValoracion := rfl

/-- [RGR 97.4] La nueva valoración ha de estar comprendida entre los límites de las anteriores. -/
def laNuevaValoracionEstaEntreLosLimites (nueva menor mayor : Centimos) : Bool :=
  decide (menor ≤ nueva) && decide (nueva ≤ mayor)

/-- [RGR 97.4] Una nueva valoración fuera de los límites anteriores no es aplicable. -/
theorem la_nueva_valoracion_fuera_de_limites_no_vale :
    laNuevaValoracionEstaEntreLosLimites (euros 1400) (euros 1000) (euros 1300) = false := by decide

/-- [RGR 97.4] Una nueva valoración dentro de los límites anteriores es aplicable. -/
theorem la_nueva_valoracion_dentro_de_limites_vale :
    laNuevaValoracionEstaEntreLosLimites (euros 1200) (euros 1000) (euros 1300) = true := by decide

/-- [RGR 97.4] La nueva valoración que coincide con uno de los límites anteriores es aplicable. -/
theorem la_nueva_valoracion_en_el_limite_vale :
    laNuevaValoracionEstaEntreLosLimites (euros 1300) (euros 1000) (euros 1300) = true := by decide

/-- [RGR 97.6] Tipo para la subasta: la valoración si no hay cargas; la diferencia con las cargas anteriores
si no exceden; y el menor entre débitos y costas y la valoración cuando las cargas la superan. -/
def tipoDeSubasta (valoracion cargasAnteriores debitosYCostas : Centimos) : Centimos :=
  if cargasAnteriores = 0 then valoracion
  else if cargasAnteriores ≤ valoracion then valoracion - cargasAnteriores
  else minCentimos debitosYCostas valoracion

/-- [RGR 97.6.a)] Sin cargas, el tipo es la valoración. -/
theorem el_tipo_sin_cargas_es_la_valoracion (valoracion debitosYCostas : Centimos) :
    tipoDeSubasta valoracion 0 debitosYCostas = valoracion := by
  unfold tipoDeSubasta
  simp

/-- [RGR 97.6.b).1.º] Con cargas que no exceden de la valoración, el tipo es la diferencia. -/
theorem con_cargas_que_no_exceden_el_tipo_es_la_diferencia (valoracion cargas debitosYCostas : Centimos)
    (hc : cargas ≠ 0) (hle : cargas ≤ valoracion) :
    tipoDeSubasta valoracion cargas debitosYCostas = valoracion - cargas := by
  unfold tipoDeSubasta
  rw [ite_eq_right hc, ite_eq_left hle]

/-- [RGR 97.6.b).2.º] Con cargas que exceden de la valoración, el tipo es el menor entre débitos y costas y la
valoración, y por tanto no la supera. -/
theorem con_cargas_que_exceden_el_tipo_no_supera_la_valoracion (valoracion cargas debitosYCostas : Centimos)
    (hc : cargas ≠ 0) (hle : ¬ cargas ≤ valoracion) :
    tipoDeSubasta valoracion cargas debitosYCostas ≤ valoracion := by
  unfold tipoDeSubasta
  rw [ite_eq_right hc, ite_eq_right hle]
  exact minCentimos_le_derecha debitosYCostas valoracion

/-- [RGR 97.6] El tipo de subasta nunca supera la valoración. -/
theorem el_tipo_no_supera_la_valoracion (valoracion cargas debitosYCostas : Centimos) :
    tipoDeSubasta valoracion cargas debitosYCostas ≤ valoracion := by
  unfold tipoDeSubasta
  split
  · exact Nat.le_refl valoracion
  · split
    · exact Nat.sub_le valoracion cargas
    · exact minCentimos_le_derecha debitosYCostas valoracion

/-- [RGR 97.6] Sobre una valoración de 1.000 € con 200 € de cargas anteriores, el tipo es 800 €. -/
theorem el_tipo_con_cargas_anteriores :
    tipoDeSubasta (euros 1000) (euros 200) (euros 900) = euros 800 := by decide

/-- [RGR 97.6.b).2.º] Con cargas superiores a la valoración, el tipo se queda en la valoración. -/
theorem el_tipo_con_cargas_superiores :
    tipoDeSubasta (euros 1000) (euros 1500) (euros 2000) = euros 1000 := by decide

/-- [RGR 97.7] Coeficiente corrector del valor para los bienes que quedaron sin adjudicar: 0,8 en la segunda
subasta y 0,6 en las terceras y posteriores; la primera no lleva corrección (art. 97.6). -/
def coeficienteCorrector (n : Nat) : PuntosBasicos :=
  if n = 1 then 10000 else if n = 2 then 8000 else 6000

/-- [RGR 97.7] El coeficiente corrector nunca supera la unidad. -/
theorem el_coeficiente_corrector_no_supera_la_unidad (n : Nat) : coeficienteCorrector n ≤ 10000 := by
  unfold coeficienteCorrector
  split
  · decide
  · split
    · decide
    · decide

/-- [RGR 97.7] La segunda subasta corrige el valor con 0,8. -/
theorem la_segunda_subasta_corrige_con_ocho_decimas : coeficienteCorrector 2 = 8000 := by decide

/-- [RGR 97.7] Las terceras y posteriores corrigen con 0,6. -/
theorem la_tercera_subasta_corrige_con_seis_decimas : coeficienteCorrector 3 = 6000 := by decide

/-- [RGR 97.7] La quinta subasta también corrige con 0,6. -/
theorem la_quinta_subasta_corrige_con_seis_decimas : coeficienteCorrector 5 = 6000 := by decide

/-- [RGR 97.7] La corrección rebaja el valor en cada convocatoria sucesiva. -/
theorem el_coeficiente_baja_en_cada_convocatoria :
    coeficienteCorrector 2 ≤ coeficienteCorrector 1 ∧
      coeficienteCorrector 3 ≤ coeficienteCorrector 2 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 97.7] El tipo de la segunda subasta es el 80 % de la valoración. -/
theorem el_tipo_de_la_segunda_subasta :
    aplicarPB (euros 1000) (coeficienteCorrector 2) = euros 800 := by decide

/-- [RGR 97.7.a)] Bien sin cargas que quedó sin adjudicar: el tipo es la valoración corregida. -/
def tipoDeSubastaPosterior (numeroDeSubasta valoracion : Centimos) : Centimos :=
  aplicarPB valoracion (coeficienteCorrector numeroDeSubasta)

/-- [RGR 97.7] El tipo corregido nunca supera la valoración. -/
theorem el_tipo_corregido_no_supera_la_valoracion (n valoracion : Centimos) :
    tipoDeSubastaPosterior n valoracion ≤ valoracion :=
  aplicarPB_le_self valoracion (coeficienteCorrector n) (el_coeficiente_corrector_no_supera_la_unidad n)

/-- [RGR 97.7.b).1.º] Con cargas que no exceden, el tipo es la diferencia entre la valoración corregida y las
cargas; si el resultado fuera negativo, no rige esta regla. -/
def tipoConCargasQueNoExceden (numeroDeSubasta valoracion cargas : Centimos) : Option Centimos :=
  let corregida := aplicarPB valoracion (coeficienteCorrector numeroDeSubasta)
  if corregida < cargas then none else some (corregida - cargas)

/-- [RGR 97.7.b).1.º] Con la valoración corregida por encima de las cargas hay tipo. -/
theorem con_cargas_por_debajo_del_tipo_corregido_hay_tipo :
    tipoConCargasQueNoExceden 2 (euros 1000) (euros 100) = some (euros 700) := by decide

/-- [RGR 97.7.b).1.º] Si las cargas igualan la valoración corregida, el tipo es cero. -/
theorem con_cargas_iguales_al_tipo_corregido_el_tipo_es_cero :
    tipoConCargasQueNoExceden 2 (euros 1000) (euros 800) = some 0 := by decide

/-- [RGR 97.7.b).1.º] Si las cargas superan la valoración corregida, el resultado sería negativo y no rige esa
regla. -/
theorem con_cargas_por_encima_del_tipo_corregido_no_hay_tipo :
    tipoConCargasQueNoExceden 2 (euros 1000) (euros 801) = none := by decide

/-- [RGR 98.1] Plazo para aportar los títulos de propiedad: tres días si el obligado reside en la propia
localidad y quince si reside fuera. -/
def diasParaAportarLosTitulos (resideEnLaLocalidad : Bool) : Nat :=
  if resideEnLaLocalidad then 3 else 15

/-- [RGR 98.1] Al obligado que reside en la localidad se le piden los títulos en tres días. -/
theorem los_titulos_en_tres_dias_si_reside_en_la_localidad :
    diasParaAportarLosTitulos true = 3 := by decide

/-- [RGR 98.1] Al que reside fuera se le piden en quince días. -/
theorem los_titulos_en_quince_dias_si_reside_fuera :
    diasParaAportarLosTitulos false = 15 := by decide

/-- [RGR 98.1] Los dos plazos no coinciden: la residencia cambia el plazo. -/
theorem la_residencia_cambia_el_plazo_de_los_titulos :
    diasParaAportarLosTitulos true ≠ diasParaAportarLosTitulos false := by decide

/-- [RGR 100.1] Formas de enajenación de los bienes embargados. -/
inductive FormaDeEnajenacion where
  /-- [RGR 100.1] Subasta pública. -/
  | subastaPublica
  /-- [RGR 100.1] Concurso. -/
  | concurso
  /-- [RGR 100.1] Adjudicación directa. -/
  | adjudicacionDirecta
  deriving Repr, DecidableEq

/-- [RGR 100.2] La subasta pública es el procedimiento ordinario de adjudicación. -/
def FormaDeEnajenacion.esLaOrdinaria : FormaDeEnajenacion → Bool
  | .subastaPublica => true
  | _ => false

/-- [RGR 100.2] La subasta es la forma ordinaria y el concurso no. -/
theorem la_subasta_es_la_forma_ordinaria :
    FormaDeEnajenacion.subastaPublica.esLaOrdinaria = true ∧
      FormaDeEnajenacion.concurso.esLaOrdinaria = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 100.2] La adjudicación directa no es la forma ordinaria. -/
theorem la_adjudicacion_directa_no_es_la_ordinaria :
    FormaDeEnajenacion.adjudicacionDirecta.esLaOrdinaria = false := rfl

/-- [RGR 100.2] La subasta se realiza por medios electrónicos en el Portal de Subastas del Boletín Oficial del
Estado, salvo que la ejecución material se encargue a empresas o profesionales especializados. -/
def seCelebraEnElPortalDeSubastas (ejecucionMaterialPorEmpresaEspecializada : Bool) : Bool :=
  !ejecucionMaterialPorEmpresaEspecializada

/-- [RGR 100.2] Salvo la subasta encargada a una empresa, la subasta es electrónica. -/
theorem la_subasta_es_electronica : seCelebraEnElPortalDeSubastas false = true := by decide

/-- [RGR 100.2] La subasta encargada a una empresa especializada no se celebra en el Portal. -/
theorem la_subasta_por_empresa_no_es_en_el_portal :
    seCelebraEnElPortalDeSubastas true = false := by decide

/-- [RGR 101.2] Días mínimos que deben transcurrir desde las notificaciones del acuerdo de enajenación para
celebrar la subasta electrónica. -/
def diasMinimosTrasLasNotificaciones : Nat := 15

/-- [RGR 101.3] Horas mínimas desde la publicación del anuncio hasta la apertura de la subasta. -/
def horasMinimasTrasElAnuncio : Nat := 24

/-- [RGR 101.2] [RGR 101.3] Día de apertura de la subasta según la lectura adoptada en `Criterios`: el mayor
de los dos mínimos o sólo el plazo de quince días. -/
def diaDeAperturaDeLaSubasta (c : Criterios) (diaUltimaNotificacion diaPublicacionDelAnuncio : Nat) :
    Nat :=
  if c.plazoSubastaSeCuentaDesdeElAnuncio then
    maxCentimos (diaUltimaNotificacion + diasMinimosTrasLasNotificaciones)
      (diaPublicacionDelAnuncio + 1)
  else diaUltimaNotificacion + diasMinimosTrasLasNotificaciones

/-- [RGR 101.3] La subasta no se abre antes de que transcurran 24 horas desde la publicación del anuncio: con
el anuncio tardío, la lectura adoptada abre el día 41. -/
theorem el_anuncio_tardio_retrasa_la_apertura :
    diaDeAperturaDeLaSubasta {} 0 40 = 41 := by decide

/-- [RGR 101.3] Con la otra lectura, el anuncio tardío no retrasa la apertura: se abre el día 15. -/
theorem con_la_otra_lectura_la_apertura_no_se_retrasa :
    diaDeAperturaDeLaSubasta { plazoSubastaSeCuentaDesdeElAnuncio := false } 0 40 = 15 := by decide

/-- [RGR 101.2] [RGR 101.3] Las dos lecturas discrepan cuando el anuncio es tardío. -/
theorem las_dos_lecturas_del_plazo_de_subasta_discrepan :
    diaDeAperturaDeLaSubasta {} 0 40 ≠
      diaDeAperturaDeLaSubasta { plazoSubastaSeCuentaDesdeElAnuncio := false } 0 40 := by decide

/-- [RGR 101.3] Si el anuncio se publica el mismo día de la última notificación, las dos lecturas coinciden:
manda el plazo de quince días. -/
theorem con_el_anuncio_temprano_las_dos_lecturas_coinciden :
    diaDeAperturaDeLaSubasta {} 0 0 =
      diaDeAperturaDeLaSubasta { plazoSubastaSeCuentaDesdeElAnuncio := false } 0 0 := by decide

/-- [RGR 101.2] La apertura nunca es anterior a los quince días desde la última notificación. -/
theorem la_apertura_no_se_adelanta_a_los_quince_dias (c : Criterios) (n p : Nat) :
    n + diasMinimosTrasLasNotificaciones ≤ diaDeAperturaDeLaSubasta c n p := by
  unfold diaDeAperturaDeLaSubasta
  split
  · exact maxCentimos_ge_izquierda _ _
  · exact Nat.le_refl _

/-- [RGR 101.3] Depósito obligatorio del 5 % o del 10 % del tipo según los bienes. -/
def porcentajeDelDeposito : Bool → PuntosBasicos
  | true => 500
  | false => 1000

/-- [RGR 103 bis.1.a)] Para bienes muebles el depósito es del 10 %. -/
theorem el_deposito_de_los_muebles_es_del_diez_por_ciento :
    porcentajeDelDeposito false = 1000 := rfl

/-- [RGR 103 bis.1.b)] Para bienes inmuebles, o lotes con al menos un inmueble, el depósito es del 5 %. -/
theorem el_deposito_de_los_inmuebles_es_del_cinco_por_ciento :
    porcentajeDelDeposito true = 500 := rfl

/-- [RGR 103 bis.1] Depósito obligatorio sobre el tipo de subasta: 10 % para muebles y 5 % para inmuebles. -/
def depositoObligatorio (tipoDeSubasta : Centimos) (hayInmueble : Bool) : Centimos :=
  aplicarPB tipoDeSubasta (porcentajeDelDeposito hayInmueble)

/-- [RGR 103 bis.1] Sobre un tipo de 10.000 €, el depósito de los muebles es 1.000 € y el de los inmuebles
500 €. -/
theorem el_deposito_sobre_el_mismo_tipo :
    depositoObligatorio (euros 10000) false = euros 1000 ∧
      depositoObligatorio (euros 10000) true = euros 500 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 103 bis.1] El depósito de los inmuebles nunca es mayor que el de los muebles para el mismo tipo. -/
theorem el_deposito_de_los_inmuebles_es_menor (tipo : Centimos) :
    depositoObligatorio tipo true ≤ depositoObligatorio tipo false := by
  unfold depositoObligatorio porcentajeDelDeposito
  exact Nat.div_le_div_right (Nat.mul_le_mul_left tipo (by decide : 500 ≤ 1000))

/-- [RGR 103 bis.4] El depósito del mejor postor queda reservado como garantía del pago del resto del precio
de adjudicación. -/
def quedaReservadoElDeposito (esElMejorPostor : Bool) : Bool :=
  esElMejorPostor

/-- [RGR 103 bis.4] Al mejor postor se le reserva el depósito. -/
theorem al_mejor_postor_se_le_reserva_el_deposito :
    quedaReservadoElDeposito true = true := rfl

/-- [RGR 103 bis.4] Al licitador que no es el mejor postor se le devuelve. -/
theorem a_los_demas_licitadores_se_les_devuelve :
    quedaReservadoElDeposito false = false := rfl

/-- [RGR 103 bis.2] El licitador puede declarar que su depósito quede reservado para el caso de que el mejor
postor no cumpla. -/
def seReservaVoluntariamenteElDeposito (elLicitadorLoDeclaraAlPujar : Bool) : Bool :=
  elLicitadorLoDeclaraAlPujar

/-- [RGR 103 bis.2] Declarándolo al pujar, el depósito queda reservado. -/
theorem declarandolo_el_deposito_queda_reservado :
    seReservaVoluntariamenteElDeposito true = true := rfl

/-- [RGR 103 ter.1] Composición de la mesa de subasta: presidente, secretario y uno o más vocales. -/
structure MesaDeSubasta where
  /-- [RGR 103 ter.1] Hay presidente. -/
  presidente : Bool
  /-- [RGR 103 ter.1] Hay secretario. -/
  secretario : Bool
  /-- [RGR 103 ter.1] Número de vocales. -/
  vocales : Nat
  deriving Repr, DecidableEq

/-- [RGR 103 ter.1] La mesa está válidamente constituida con presidente, secretario y al menos un vocal. -/
def MesaDeSubasta.estaConstituida (m : MesaDeSubasta) : Bool :=
  m.presidente && m.secretario && decide (0 < m.vocales)

/-- [RGR 103 ter.1] Sin vocales la mesa no está constituida. -/
theorem sin_vocales_no_hay_mesa :
    ({ presidente := true, secretario := true, vocales := 0 } : MesaDeSubasta).estaConstituida =
      false := by
  decide

/-- [RGR 103 ter.1] Con un solo vocal la mesa está constituida: la ley admite «uno o más». -/
theorem con_un_vocal_basta :
    ({ presidente := true, secretario := true, vocales := 1 } : MesaDeSubasta).estaConstituida = true := by
  decide

/-- [RGR 103 ter.1] Sin secretario tampoco hay mesa. -/
theorem sin_secretario_no_hay_mesa :
    ({ presidente := true, secretario := false, vocales := 3 } : MesaDeSubasta).estaConstituida =
      false := by
  decide

/-- [RGR 103.1] Personal que no puede licitar en la subasta. -/
structure Licitador where
  /-- [RGR 103.1] Pertenece al personal adscrito al órgano de recaudación competente. -/
  personalDelOrganoDeRecaudacion : Bool
  /-- [RGR 103.1] Es tasador. -/
  tasador : Bool
  /-- [RGR 103.1] Es depositario de los bienes. -/
  depositario : Bool
  /-- [RGR 103.1] Es funcionario directamente implicado en el procedimiento de apremio. -/
  funcionarioImplicado : Bool
  /-- [RGR 103.1] Tiene capacidad de obrar con arreglo a derecho. -/
  capacidadDeObrar : Bool
  /-- [RGR 103.1] Se identifica adecuadamente. -/
  identificadoAdecuadamente : Bool
  /-- [RGR 103.1] Tiene algún impedimento o restricción legal. -/
  impedimentoLegal : Bool
  deriving Repr, DecidableEq

/-- [RGR 103.1] El licitador es admisible si tiene capacidad de obrar, se identifica, no tiene impedimento
legal y no está entre las personas excluidas por su intervención en el procedimiento. -/
def Licitador.esAdmisible (l : Licitador) : Bool :=
  l.capacidadDeObrar && l.identificadoAdecuadamente && !l.impedimentoLegal &&
    !l.personalDelOrganoDeRecaudacion && !l.tasador && !l.depositario && !l.funcionarioImplicado

/-- [RGR 103.1] Licitador admisible: tercero con capacidad de obrar e identificado. -/
def licitadorAdmisible : Licitador :=
  { personalDelOrganoDeRecaudacion := false, tasador := false, depositario := false,
    funcionarioImplicado := false, capacidadDeObrar := true, identificadoAdecuadamente := true,
    impedimentoLegal := false }

/-- [RGR 103.1] El tercero con capacidad e identificación es admitido. -/
theorem el_tercero_capaz_es_admitido : licitadorAdmisible.esAdmisible = true := by decide

/-- [RGR 103.1] El depositario de los bienes no puede licitar. -/
theorem el_depositario_no_puede_licitar :
    ({ licitadorAdmisible with depositario := true }).esAdmisible = false := by decide

/-- [RGR 103.1] El personal del órgano de recaudación no puede licitar. -/
theorem el_personal_del_organo_no_puede_licitar :
    ({ licitadorAdmisible with personalDelOrganoDeRecaudacion := true }).esAdmisible = false := by
  decide

/-- [RGR 103.1] El tasador no puede licitar. -/
theorem el_tasador_no_puede_licitar :
    ({ licitadorAdmisible with tasador := true }).esAdmisible = false := by decide

/-- [RGR 103.1] El funcionario directamente implicado no puede licitar. -/
theorem el_funcionario_implicado_no_puede_licitar :
    ({ licitadorAdmisible with funcionarioImplicado := true }).esAdmisible = false := by decide

/-- [RGR 103.1] Sin capacidad de obrar no se puede licitar, aunque no haya exclusión por intervención. -/
theorem sin_capacidad_de_obrar_no_se_licita :
    ({ licitadorAdmisible with capacidadDeObrar := false }).esAdmisible = false := by decide

/-- [RGR 103.1] Con un impedimento legal no se puede licitar. -/
theorem con_impedimento_legal_no_se_licita :
    ({ licitadorAdmisible with impedimentoLegal := true }).esAdmisible = false := by decide

/-- [RGR 104.2] Plazo de presentación de ofertas, en días naturales desde la apertura. -/
def diasDePujas : Nat := 20

/-- [RGR 104.2] Las pujas se admiten durante veinte días naturales desde la apertura. -/
theorem las_pujas_duran_veinte_dias_naturales : diasDePujas = 20 := rfl

/-- [RGR 104.3] La subasta no se cierra hasta que haya transcurrido una hora desde la última puja. -/
def horasTrasLaUltimaPuja : Nat := 1

/-- [RGR 104.3] La ampliación del plazo inicial de pujas tiene un límite máximo de veinticuatro horas. -/
def horasMaximasDeAmpliacion : Nat := 24

/-- [RGR 104.2] [RGR 104.3] Cierre de la subasta, en horas desde la apertura (la última puja se da en la
misma escala): agotado el plazo de pujas, una hora después de la última puja y sin pasar de veinticuatro
horas más que ese plazo. -/
def cierreDeLaSubasta (horaDeLaUltimaPuja : Nat) : Nat :=
  min (max (horaDeLaUltimaPuja + horasTrasLaUltimaPuja) (diasDePujas * 24))
    (diasDePujas * 24 + horasMaximasDeAmpliacion)

/-- [RGR 104.3] La ampliación máxima sobre el plazo inicial es de veinticuatro horas. -/
theorem la_ampliacion_maxima_es_de_veinticuatro_horas : horasMaximasDeAmpliacion = 24 := rfl

/-- [RGR 104.3] Sin pujas en la última hora, la subasta cierra agotado el plazo de veinte días: 480
horas. -/
theorem sin_pujas_finales_cierra_a_los_veinte_dias :
    cierreDeLaSubasta 100 = 480 := by decide

/-- [RGR 104.3] Una puja a las 481 horas amplía el cierre una hora, hasta las 482. -/
theorem la_ultima_puja_amplia_el_cierre_una_hora : cierreDeLaSubasta 481 = 482 := by decide

/-- [RGR 104.3] La ampliación nunca pasa de veinticuatro horas sobre el plazo inicial: una puja a las 510
horas cierra a las 504. -/
theorem la_ampliacion_no_pasa_de_veinticuatro_horas : cierreDeLaSubasta 510 = 504 := by decide

/-- [RGR 104.3] Puja mínima: el 10 % del tipo de subasta. -/
def pujaMinima (tipoDeSubasta : Centimos) : Centimos :=
  aplicarPorcentaje tipoDeSubasta 10

/-- [RGR 104.3] Sobre un tipo de 10.000 €, la puja mínima es 1.000 €. -/
theorem la_puja_minima_del_diez_por_ciento :
    pujaMinima (euros 10000) = euros 1000 := by decide

/-- [RGR 104.3] ¿La carga del bien o lote alcanza el 25 % de su valoración? -/
def laCargaAlcanzaElVeinticincoPorCiento (carga valoracion : Centimos) : Bool :=
  decide (aplicarPorcentaje valoracion 25 ≤ carga)

/-- [RGR 104.3] Una carga del 25 % exacto de la valoración ya exime de la puja mínima del 10 %. -/
theorem la_carga_del_veinticinco_por_ciento_exacto_exime :
    laCargaAlcanzaElVeinticincoPorCiento (euros 250) (euros 1000) = true := by decide

/-- [RGR 104.3] Una carga por debajo del 25 % no exime. -/
theorem la_carga_por_debajo_del_veinticinco_por_ciento_no_exime :
    laCargaAlcanzaElVeinticincoPorCiento (euros 249) (euros 1000) = false := by decide

/-- [RGR 104.3] Puja mínima aplicable: el 10 % del tipo, salvo que la carga alcance el 25 % de la valoración,
en cuyo caso el reglamento no fija el importe y se recibe como parámetro.
Laguna: el precepto exime de la regla del 10 % pero no indica cuál es entonces el importe de salida.
Caso: un lote con tipo de 100.000 € y una carga del 30 % de su valoración no se rige por el 10 %, y el texto no
dice si la puja mínima es el tipo, la diferencia entre tipo y carga o cero.
Fuente: art. 104.3 RGR (BOE-A-2005-14803): «salvo que estos bienes o lotes tengan una carga superior o igual al
25 por ciento del importe de valoración». -/
def pujaMinimaAplicable (pujaMinimaConCargaAlta tipoDeSubasta : Centimos) (cargaEsAlta : Bool) :
    Centimos :=
  if cargaEsAlta then pujaMinimaConCargaAlta else pujaMinima tipoDeSubasta

/-- [RGR 104.3] Sin carga alta rige el 10 % del tipo. -/
theorem sin_carga_alta_rige_el_diez_por_ciento :
    pujaMinimaAplicable 0 (euros 10000) false = euros 1000 := by decide

/-- [RGR 104.3] Con carga alta no rige el 10 %: rige el parámetro que se recibe. -/
theorem con_carga_alta_no_rige_el_diez_por_ciento :
    pujaMinimaAplicable (euros 5000) (euros 10000) true = euros 5000 := by decide

/-- [RGR 104.3] La carga alta cambia el importe de salida de la subasta. -/
theorem la_carga_alta_cambia_el_importe_de_salida :
    pujaMinimaAplicable (euros 5000) (euros 10000) true ≠
      pujaMinimaAplicable (euros 5000) (euros 10000) false := by decide

/-- [RGR 104 bis.1.a)] Umbral de adjudicación: el 50 % del tipo de subasta. -/
def umbralDeAdjudicacion (tipoDeSubasta : Centimos) : Centimos :=
  aplicarPorcentaje tipoDeSubasta 50

/-- [RGR 104 bis.1] ¿Se adjudica la subasta? Con una oferta igual o superior al 50 % del tipo, sí; por debajo,
decide la mesa atendiendo al interés público y sin precio mínimo de adjudicación. -/
def seAdjudicaLaSubasta (tipoDeSubasta mejorOferta : Centimos) (laMesaLaConsideraSuficiente : Bool) :
    Bool :=
  if decide (umbralDeAdjudicacion tipoDeSubasta ≤ mejorOferta) then true
  else laMesaLaConsideraSuficiente

/-- [RGR 104 bis.1.a)] El 50 % exacto del tipo obliga a adjudicar. -/
theorem la_oferta_del_cincuenta_por_ciento_obliga_a_adjudicar :
    seAdjudicaLaSubasta (euros 10000) (euros 5000) false = true := by decide

/-- [RGR 104 bis.1.b)] Por debajo del 50 %, la mesa decide atendiendo al interés público. -/
theorem por_debajo_del_cincuenta_por_ciento_decide_la_mesa :
    seAdjudicaLaSubasta (euros 10000) (euros 4999) false = false ∧
      seAdjudicaLaSubasta (euros 10000) (euros 4999) true = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 104 bis.3.b)] Plazo para ingresar la diferencia entre el precio de adjudicación y el depósito, en
días. -/
def diasParaPagarLaDiferencia : Nat := 15

/-- [RGR 104 bis.3.b)] La adjudicación se paga en los quince días siguientes a la notificación. -/
theorem la_diferencia_se_paga_en_quince_dias : diasParaPagarLaDiferencia = 15 := rfl

/-- [RGR 104 bis.3.b)] Si el adjudicatario no paga en plazo, pierde el depósito, que se aplica a la
cancelación de las deudas. -/
def pierdeElDeposito (noIngresoLaDiferenciaEnPlazo : Bool) : Bool :=
  noIngresoLaDiferenciaEnPlazo

/-- [RGR 104 bis.3.b)] El impago del precio hace perder el depósito. -/
theorem el_impago_del_precio_hace_perder_el_deposito :
    pierdeElDeposito true = true := rfl

/-- [RGR 104 bis.3.b)] El pago en plazo conserva el depósito como parte del precio. -/
theorem el_pago_en_plazo_conserva_el_deposito :
    pierdeElDeposito false = false := rfl

/-- [RGR 104 bis.3.f)] Plazo para depositar el sobrante en la Caja General de Depósitos, en días. -/
def diasParaDepositarElSobrante : Nat := 10

/-- [RGR 104 bis.3.f)] El sobrante se deposita en diez días desde el pago del precio de remate. -/
theorem el_sobrante_se_deposita_en_diez_dias : diasParaDepositarElSobrante = 10 := rfl

/-- [RGR 104 bis.3.f)] Hay sobrante cuando el precio de remate supera la deuda con costas y recargos. -/
def haySobranteEnLaSubasta (precioDeRemate deudaConCostasYRecargos : Centimos) : Bool :=
  decide (deudaConCostasYRecargos < precioDeRemate)

/-- [RGR 104 bis.3.f)] Con un remate de 2.000 € y una deuda de 1.500 €, hay sobrante. -/
theorem con_remate_mayor_que_la_deuda_hay_sobrante :
    haySobranteEnLaSubasta (euros 2000) (euros 1500) = true := by decide

/-- [RGR 104 bis.3.f)] Con un remate igual a la deuda no hay sobrante que depositar. -/
theorem con_remate_igual_a_la_deuda_no_hay_sobrante :
    haySobranteEnLaSubasta (euros 1500) (euros 1500) = false := by decide

/-- [RGR 104 bis.3.a)] Si existen titulares de un derecho de tanteo o de adquisición preferente, la
adjudicación se comunica y queda en suspenso durante el plazo para ejercerlo. -/
def quedaEnSuspensoPorDerechoDeAdquisicion (hayTitularesDeTanteo : Bool) : Bool :=
  hayTitularesDeTanteo

/-- [RGR 104 bis.3.a)] Con titulares de tanteo, la adjudicación queda en suspenso. -/
theorem con_titulares_de_tanteo_queda_en_suspenso :
    quedaEnSuspensoPorDerechoDeAdquisicion true = true := rfl

/-- [RGR 104 bis.1.c)] Cuando se subastan varios bienes del mismo deudor y no hace falta adjudicarlos todos,
el orden de adjudicación es el del art. 99. -/
theorem el_orden_de_adjudicacion_es_el_del_art_99 :
    seEnajenaAntes { clase := .dineroEnCuentas } { clase := .inmuebles } = true := by decide

/-- [RGR 105.2.b)] En las subastas encargadas a empresas o profesionales especializados no se exige depósito
previo. -/
def exigeDepositoPrevisto (ejecucionMaterialPorEmpresaEspecializada : Bool) : Bool :=
  !ejecucionMaterialPorEmpresaEspecializada

/-- [RGR 105.2.b)] La subasta por empresa especializada no exige depósito. -/
theorem la_subasta_por_empresa_no_exige_deposito :
    exigeDepositoPrevisto true = false := by decide

/-- [RGR 103 bis.1] En la subasta ordinaria el depósito es obligatorio. -/
theorem la_subasta_ordinaria_exige_deposito :
    exigeDepositoPrevisto false = true := by decide

/-- [RGR 105.2.e)] Si en el acto de la subasta se pagan las cantidades del art. 169.1 de la Ley 58/2003, el
representante de la mesa suspende la licitación de los bienes correspondientes. -/
def seSuspendeLaLicitacion (sePaganLasCantidadesDel169uno : Bool) : Bool :=
  sePaganLasCantidadesDel169uno

/-- [RGR 105.2.e)] Pagadas las cantidades, se suspende la licitación de esos bienes. -/
theorem pagadas_las_cantidades_se_suspende_la_licitacion :
    seSuspendeLaLicitacion true = true := rfl

/-- [RGR 106.1] Supuestos en que la enajenación puede celebrarse por concurso. -/
inductive SupuestoDeConcurso where
  /-- [RGR 106.1.a)] La subasta podría producir perturbaciones nocivas en el mercado. -/
  | perturbacionDelMercado
  /-- [RGR 106.1.b)] Existen otras razones de interés público debidamente justificadas. -/
  | interesPublico
  deriving Repr, DecidableEq

/-- [RGR 106.2] El concurso debe estar autorizado por el órgano competente. -/
def procedeElConcurso (supuesto : Option SupuestoDeConcurso) (autorizadoPorElOrganoCompetente : Bool) :
    Bool :=
  supuesto.isSome && autorizadoPorElOrganoCompetente

/-- [RGR 106.2] Sin autorización del órgano competente no hay concurso. -/
theorem sin_autorizacion_no_hay_concurso :
    procedeElConcurso (some .interesPublico) false = false := by decide

/-- [RGR 106.1] Sin ninguno de los dos supuestos no cabe el concurso. -/
theorem sin_supuesto_no_hay_concurso : procedeElConcurso none true = false := by decide

/-- [RGR 106.2] Con supuesto y autorización, el concurso procede. -/
theorem con_supuesto_y_autorizacion_hay_concurso :
    procedeElConcurso (some .perturbacionDelMercado) true = true := by decide

/-- [RGR 106.3] Plazo para adjudicar el concurso o declararlo desierto, en días. -/
def diasParaResolverElConcurso : Nat := 5

/-- [RGR 106.3] El concurso se resuelve en cinco días. -/
theorem el_concurso_se_resuelve_en_cinco_dias : diasParaResolverElConcurso = 5 := rfl

/-- [RGR 106.3] Declarado desierto el concurso, puede procederse a la adjudicación directa. -/
def trasElConcursoDesiertoProcedeLaAdjudicacionDirecta (declaradoDesierto : Bool) : Bool :=
  declaradoDesierto

/-- [RGR 106.3] Con el concurso desierto cabe la adjudicación directa. -/
theorem con_el_concurso_desierto_cabe_la_directa :
    trasElConcursoDesiertoProcedeLaAdjudicacionDirecta true = true := rfl

/-- [RGR 107.1] Supuestos en que procede la adjudicación directa. -/
inductive SupuestoDeAdjudicacionDirecta where
  /-- [RGR 107.1.a)] Después del concurso quedan bienes sin adjudicar. -/
  | trasConcursoSinAdjudicar
  /-- [RGR 107.1.b)] Productos perecederos u otras razones de urgencia justificadas en el expediente. -/
  | urgencia
  /-- [RGR 107.1.c)] Otras razones justificadas en el expediente que impiden o desaconsejan la
  concurrencia. -/
  | razonesJustificadas
  deriving Repr, DecidableEq

/-- [RGR 107.1] Procede la adjudicación directa en los tres supuestos del apartado 1. -/
def procedeLaAdjudicacionDirecta : SupuestoDeAdjudicacionDirecta → Bool
  | _ => true

/-- [RGR 107.1.a)] Los bienes que quedan sin adjudicar tras el concurso se pueden adjudicar directamente. -/
theorem tras_el_concurso_cabe_la_adjudicacion_directa :
    procedeLaAdjudicacionDirecta .trasConcursoSinAdjudicar = true := rfl

/-- [RGR 107.1.b)] Los productos perecederos se adjudican directamente. -/
theorem los_productos_perecederos_se_adjudican_directamente :
    procedeLaAdjudicacionDirecta .urgencia = true := rfl

/-- [RGR 107.5] Precio mínimo de la adjudicación directa: el tipo del concurso si lo hubo y, en los demás
supuestos, la valoración con referencia a precios de mercado. -/
def precioMinimoDeLaAdjudicacionDirecta (previaConcurso : Bool) (tipoDelConcurso valoracion : Centimos) :
    Centimos :=
  if previaConcurso then tipoDelConcurso else valoracion

/-- [RGR 107.5.a)] Tras el concurso, el precio mínimo es el tipo del concurso. -/
theorem tras_el_concurso_el_minimo_es_su_tipo :
    precioMinimoDeLaAdjudicacionDirecta true (euros 900) (euros 1000) = euros 900 := by decide

/-- [RGR 107.5.b)] Sin concurso previo, el mínimo es la valoración de mercado. -/
theorem sin_concurso_el_minimo_es_la_valoracion :
    precioMinimoDeLaAdjudicacionDirecta false (euros 900) (euros 1000) = euros 1000 := by decide

/-- [RGR 107.5] Si las ofertas no alcanzan los valores señalados, los bienes pueden adjudicarse sin precio
mínimo. -/
def sePuedeAdjudicarSinPrecioMinimo (lasOfertasNoAlcanzanElValorSenalado : Bool) : Bool :=
  lasOfertasNoAlcanzanElValorSenalado

/-- [RGR 107.5] Sin ofertas suficientes se adjudica sin precio mínimo. -/
theorem sin_ofertas_suficientes_no_hay_precio_minimo :
    sePuedeAdjudicarSinPrecioMinimo true = true := rfl

/-- [RGR 107.5] Con ofertas que alcanzan el mínimo, el precio mínimo se respeta. -/
theorem con_ofertas_suficientes_se_respeta_el_minimo :
    sePuedeAdjudicarSinPrecioMinimo false = false := rfl

/-- [RGR 107.3] Plazo, en meses, para realizar las gestiones de la adjudicación directa desde la notificación
del acuerdo. -/
def mesesParaLasGestionesDeLaAdjudicacionDirecta : Nat := 1

/-- [RGR 107.3] Las gestiones de la adjudicación directa se hacen en el plazo de un mes. -/
theorem las_gestiones_duran_un_mes : mesesParaLasGestionesDeLaAdjudicacionDirecta = 1 := rfl

/-- [RGR 107.6] Transcurrido el plazo del apartado 3 sin acuerdo de adjudicación, se da por concluido el
trámite. -/
def seDaPorConcluidoElTramite (transcurridoElPlazoDeUnMes : Bool) : Bool :=
  transcurridoElPlazoDeUnMes

/-- [RGR 107.6] Pasado el mes sin acuerdo, el trámite se tiene por concluido. -/
theorem pasado_el_mes_el_tramite_se_da_por_concluido :
    seDaPorConcluidoElTramite true = true := rfl

/-- [RGR 107.10] Transcurrido el trámite de adjudicación directa, se adjudica a cualquier interesado que
satisfaga el importe del tipo del concurso antes de que se acuerde la adjudicación a la Hacienda pública. -/
def seAdjudicaAUnTerceroQuePaga (pagaElTipoDelConcurso antesDeLaAdjudicacionALaHacienda : Bool) : Bool :=
  pagaElTipoDelConcurso && antesDeLaAdjudicacionALaHacienda

/-- [RGR 107.10] El tercero que paga el tipo antes de la adjudicación a la Hacienda pública se lleva el
bien. -/
theorem el_tercero_que_paga_se_lleva_el_bien :
    seAdjudicaAUnTerceroQuePaga true true = true := by decide

/-- [RGR 107.10] Si la adjudicación a la Hacienda pública ya se acordó, el tercero llega tarde. -/
theorem tras_la_adjudicacion_a_la_hacienda_ya_no :
    seAdjudicaAUnTerceroQuePaga true false = false := by decide

/-- [RGR 107.8] Los bienes se entregan al adjudicatario una vez hecho efectivo el importe procedente. -/
def seEntreganLosBienes (hechoEfectivoElImporte : Bool) : Bool :=
  hechoEfectivoElImporte

/-- [RGR 107.8] Sin el pago no hay entrega de los bienes. -/
theorem sin_pago_no_hay_entrega : seEntreganLosBienes false = false := rfl

/-! ## Título IV — declaración de responsabilidad y sucesores (arts. 124 a 127) -/

/-- [RGR 124.1] Plazo del trámite de audiencia al responsable, en días. -/
def diasDeAudienciaDelResponsable : Nat := 15

/-- [RGR 124.1] Plazo máximo para notificar la resolución del procedimiento de responsabilidad, en meses. -/
def mesesParaNotificarLaResponsabilidad : Nat := 6

/-- [RGR 124.1] El trámite de audiencia es de quince días y la resolución se notifica en seis meses. -/
theorem los_plazos_del_procedimiento_de_responsabilidad :
    diasDeAudienciaDelResponsable = 15 ∧ mesesParaNotificarLaResponsabilidad = 6 := by
  refine ⟨rfl, rfl⟩

/-- [RGR 124.1] La resolución notificada dentro de los seis meses está en plazo. -/
theorem la_resolucion_de_responsabilidad_en_plazo :
    ¬ (mesesParaNotificarLaResponsabilidad < mesesParaNotificarLaResponsabilidad) := by decide

/-- [RGR 124.1] Una resolución notificada al séptimo mes está fuera del plazo máximo. -/
theorem al_septimo_mes_la_resolucion_esta_fuera_de_plazo :
    ¬ (7 ≤ mesesParaNotificarLaResponsabilidad) := by decide

/-- [RGR 124.1] El procedimiento se inicia por acuerdo notificado al interesado. -/
def seIniciaPorAcuerdoNotificado (acuerdoNotificadoAlInteresado : Bool) : Bool :=
  acuerdoNotificadoAlInteresado

/-- [RGR 124.1] Sin la notificación del acuerdo no hay inicio del procedimiento de responsabilidad. -/
theorem sin_acuerdo_notificado_no_hay_inicio :
    seIniciaPorAcuerdoNotificado false = false := rfl

/-- [RGR 124.2] Las solicitudes de aplazamiento o de suspensión de un responsable no afectan al procedimiento
seguido frente a los demás responsables. -/
def afectaAlProcedimientoDeLosDemasResponsables : Bool :=
  false

/-- [RGR 124.2] La solicitud de un responsable no paraliza a los demás. -/
theorem la_solicitud_de_un_responsable_no_paraliza_a_los_demas :
    afectaAlProcedimientoDeLosDemasResponsables = false := rfl

/-- [RGR 124.1] El trámite de audiencia del responsable tiene los mismos quince días que el de alegaciones de
la dispensa de garantías. -/
theorem la_audiencia_del_responsable_tiene_los_mismos_dias_que_la_dispensa :
    diasDeAudienciaDelResponsable = diasAlegacionesDispensa := rfl

/-- [RGR 124.4] [RGR 124.5] Insolvencia parcial del deudor principal o del responsable solidario: se declaran
fallidos y, tras la declaración de fallido por insolvencia total, se deriva el resto a los subsidiarios. -/
def sePuedeDerivarALosSubsidiarios (insolvenciaParcialDeterminada : Bool)
    (declaracionDeFallidoPorInsolvenciaTotal : Bool) : Bool :=
  insolvenciaParcialDeterminada && declaracionDeFallidoPorInsolvenciaTotal

/-- [RGR 124.5] Sin la declaración de fallido por insolvencia total no se deriva el resto. -/
theorem sin_declaracion_de_fallido_no_hay_derivacion :
    sePuedeDerivarALosSubsidiarios true false = false := by decide

/-- [RGR 124.5] Con insolvencia parcial y declaración de fallido total se deriva a los subsidiarios. -/
theorem con_insolvencia_y_declaracion_hay_derivacion :
    sePuedeDerivarALosSubsidiarios true true = true := by decide

/-- [RGR 124.4] Sin insolvencia parcial determinada no hay declaración de fallido por esa vía. -/
theorem sin_insolvencia_parcial_no_hay_derivacion :
    sePuedeDerivarALosSubsidiarios false true = false := by decide

/-- [RGR 125.2] La certificación por adquisición de explotaciones no produce efecto si la solicitud se
presentó después de la adquisición. -/
def produceEfectoLaCertificacion (solicitudAnteriorALaAdquisicion : Bool) : Bool :=
  solicitudAnteriorALaAdquisicion

/-- [RGR 125.2] Solicitada después de adquirir, la certificación no produce efecto. -/
theorem la_certificacion_posterior_no_produce_efecto :
    produceEfectoLaCertificacion false = false := rfl

/-- [RGR 125.2] Solicitada antes de adquirir, la certificación produce efecto. -/
theorem la_certificacion_anterior_produce_efecto :
    produceEfectoLaCertificacion true = true := rfl

/-- [RGR 125.3] La exención o limitación derivada de la certificación sólo alcanza a las deudas cuya
liquidación competa a la Administración que la expide. -/
def alcanzaLaExencion (deudaDeLaAdministracionQueCertifica : Bool) : Bool :=
  deudaDeLaAdministracionQueCertifica

/-- [RGR 125.3] La certificación de una Administración no cubre las deudas de otra. -/
theorem la_certificacion_no_cubre_otras_administraciones :
    alcanzaLaExencion false = false := rfl

/-- [RGR 125.1] La certificación contiene una relación detallada de las deudas, sanciones y responsabilidades
liquidadas a la fecha de su expedición. -/
structure ContenidoCertificacion where
  /-- [RGR 125.1] Nombre y datos del obligado titular de la explotación o actividad. -/
  datosDelTitular : Bool
  /-- [RGR 125.1] Relación detallada de las deudas, sanciones y responsabilidades liquidadas. -/
  relacionalDeDeudasLiquidadas : Bool
  /-- [RGR 125.1] No se incluyen obligaciones no liquidadas. -/
  sinObligacionesNoLiquidadas : Bool
  deriving Repr, DecidableEq

/-- [RGR 125.1] La certificación está bien formada si identifica al titular, relaciona lo liquidado y no
incluye obligaciones no liquidadas. -/
def ContenidoCertificacion.esCorrecta (c : ContenidoCertificacion) : Bool :=
  c.datosDelTitular && c.relacionalDeDeudasLiquidadas && c.sinObligacionesNoLiquidadas

/-- [RGR 125.1] La certificación que incluye obligaciones no liquidadas no es correcta. -/
theorem la_certificacion_con_obligaciones_no_liquidadas_no_es_correcta :
    ({ datosDelTitular := true, relacionalDeDeudasLiquidadas := true,
        sinObligacionesNoLiquidadas := false } : ContenidoCertificacion).esCorrecta = false := by
  decide

/-- [RGR 125.1] La certificación correcta identifica al titular, relaciona lo liquidado y no incluye lo no
liquidado. -/
theorem la_certificacion_correcta :
    ({ datosDelTitular := true, relacionalDeDeudasLiquidadas := true,
        sinObligacionesNoLiquidadas := true } : ContenidoCertificacion).esCorrecta = true := by decide

/-- [RGR 126.4] Plazos del certificado de contratistas según el supuesto. -/
inductive SupuestoDelCertificadoDeContratistas where
  /-- [RGR 126.4] Supuesto general del art. 43.1.f) de la Ley 58/2003. -/
  | general
  /-- [RGR 126.4] Solicitado con ocasión de la presentación telemática del IRPF o del Impuesto sobre
  Sociedades. -/
  | conDeclaracionTelematica
  /-- [RGR 126.4] Solicitado con ocasión de esas declaraciones presentadas por otros medios. -/
  | conDeclaracionPorOtrosMedios
  deriving Repr, DecidableEq

/-- [RGR 126.4] Días para poner el certificado a disposición del interesado según el supuesto: tres días en el
general, un mes con declaración telemática y seis meses con declaración por otros medios.
Simplificación: los plazos de un mes y de seis meses se expresan en días (30 y 180) para poder compararlos,
como el resto de los plazos de este módulo.
Caso: un certificado general vence a los tres días y el de la declaración por otros medios a los 180.
Fuente: art. 126.4 RGR (BOE-A-2005-14803): «en el plazo de tres días. Dicho plazo será de un mes cuando se
solicite con ocasión de la presentación telemática ... Cuando dichas declaraciones se presenten por otros
medios, el plazo será de seis meses». -/
def diasDelCertificadoDeContratistas : SupuestoDelCertificadoDeContratistas → Nat
  | .general => 3
  | .conDeclaracionTelematica => 30
  | .conDeclaracionPorOtrosMedios => 180

/-- [RGR 126.4] El certificado general se expide en tres días. -/
theorem el_certificado_general_en_tres_dias :
    diasDelCertificadoDeContratistas .general = 3 := rfl

/-- [RGR 126.4] El plazo de la declaración telemática es de un mes. -/
theorem el_certificado_con_declaracion_telematica_en_un_mes :
    diasDelCertificadoDeContratistas .conDeclaracionTelematica = 30 := rfl

/-- [RGR 126.4] El plazo mayor es el de la declaración por otros medios. -/
theorem el_plazo_mayor_es_el_de_la_declaracion_no_telematica :
    diasDelCertificadoDeContratistas .general <
        diasDelCertificadoDeContratistas .conDeclaracionTelematica ∧
      diasDelCertificadoDeContratistas .conDeclaracionTelematica <
        diasDelCertificadoDeContratistas .conDeclaracionPorOtrosMedios := by
  refine ⟨by decide, by decide⟩

/-- [RGR 126.4] La exoneración de responsabilidad del pagador se extiende a los pagos realizados durante los
doce meses siguientes a la fecha en que el certificado se entiende emitido. -/
def mesesDeEficaciaDeLaExoneracion : Nat := 12

/-- [RGR 126.4] La exoneración dura doce meses. -/
theorem la_exoneracion_dura_doce_meses : mesesDeEficaciaDeLaExoneracion = 12 := rfl

/-- [RGR 126.4] ¿Está exonerado el pago realizado en un mes determinado desde que el certificado se entiende
emitido? -/
def estaExoneradoElPago (mesesDesdeQueSeEntiendeEmitido : Nat) : Bool :=
  decide (mesesDesdeQueSeEntiendeEmitido ≤ mesesDeEficaciaDeLaExoneracion)

/-- [RGR 126.4] Un pago al duodécimo mes está exonerado. -/
theorem el_pago_en_el_mes_doce_esta_exonerado : estaExoneradoElPago 12 = true := by decide

/-- [RGR 126.4] Un pago al mes trece ya no lo está. -/
theorem el_pago_en_el_mes_trece_no_esta_exonerado : estaExoneradoElPago 13 = false := by decide

/-- [RGR 126.4] Sin la comunicación acreditativa de la falta de emisión no hay exoneración. -/
def seAcreditaLaFaltaDeEmision (seComunicaLaFaltaDeEmision : Bool) : Bool :=
  seComunicaLaFaltaDeEmision

/-- [RGR 126.4] La falta de emisión sólo exonera si se acredita con la comunicación de la Administración. -/
theorem la_falta_de_emision_acreditada_exonera :
    seAcreditaLaFaltaDeEmision true = true := rfl

/-- [RGR 127.1] [RGR 127.4] Momento en que se produce el fallecimiento del obligado o la extinción de la
personalidad jurídica, a efectos del recargo exigible al sucesor. -/
inductive MomentoDelSucesor where
  /-- [RGR 127.1.a)] Dentro del periodo voluntario. -/
  | dentroDelPeriodoVoluntario
  /-- [RGR 127.1.b)] Antes de la notificación de la providencia de apremio. -/
  | antesDeLaProvidenciaDeApremio
  /-- [RGR 127.1.c)] Notificada la providencia y antes de la finalización del plazo del art. 62.5 de la
  Ley 58/2003. -/
  | notificadaLaProvidenciaYDentroDelPlazo62_5
  /-- [RGR 127.1.d)] Después de la finalización de ese plazo. -/
  | despuesDelPlazo62_5
  deriving Repr, DecidableEq

/-- [RGR 127.1] Recargo exigible al sucesor. -/
inductive RecargoExigibleAlSucesor where
  /-- [RGR 127.1.a)] Se requiere el pago en el plazo del art. 62.2 de la Ley 58/2003, sin recargo de
  apremio. -/
  | ningunRecargoDeApremio
  /-- [RGR 127.1.b)] Se notifica al sucesor la providencia de apremio y, si paga antes, se le exige el recargo
  ejecutivo. -/
  | recargoEjecutivo
  /-- [RGR 127.1.c)] Recargo de apremio reducido del 10 %. -/
  | recargoDeApremioReducido
  /-- [RGR 127.1.d)] Recargo de apremio ordinario. -/
  | recargoDeApremioOrdinario
  deriving Repr, DecidableEq

/-- [RGR 127.1] Recargo que corresponde al sucesor según el momento en que se produjo el fallecimiento o la
extinción. -/
def recargoAlSucesor : MomentoDelSucesor → RecargoExigibleAlSucesor
  | .dentroDelPeriodoVoluntario => .ningunRecargoDeApremio
  | .antesDeLaProvidenciaDeApremio => .recargoEjecutivo
  | .notificadaLaProvidenciaYDentroDelPlazo62_5 => .recargoDeApremioReducido
  | .despuesDelPlazo62_5 => .recargoDeApremioOrdinario

/-- [RGR 127.1.a)] Fallecido el obligado en periodo voluntario, al sucesor no se le exige recargo de
apremio. -/
theorem en_el_periodo_voluntario_no_hay_recargo_de_apremio :
    recargoAlSucesor .dentroDelPeriodoVoluntario = .ningunRecargoDeApremio := rfl

/-- [RGR 127.1.b)] Si el fallecimiento es anterior a la providencia, se le notifica y, pagando antes, soporta
el recargo ejecutivo. -/
theorem antes_de_la_providencia_el_recargo_es_el_ejecutivo :
    recargoAlSucesor .antesDeLaProvidenciaDeApremio = .recargoEjecutivo := rfl

/-- [RGR 127.1.c)] Si la providencia ya se notificó y no ha vencido el plazo del 62.5, el sucesor soporta el
recargo reducido del 10 %. -/
theorem notificada_la_providencia_el_recargo_es_el_reducido :
    recargoAlSucesor .notificadaLaProvidenciaYDentroDelPlazo62_5 = .recargoDeApremioReducido := rfl

/-- [RGR 127.1.d)] Pasado el plazo del 62.5, el sucesor soporta el recargo ordinario. -/
theorem pasado_el_plazo_el_recargo_es_el_ordinario :
    recargoAlSucesor .despuesDelPlazo62_5 = .recargoDeApremioOrdinario := rfl

/-- [RGR 127.1] Los cuatro momentos dan recargos distintos: el momento decide el recargo. -/
theorem los_cuatro_momentos_dan_recargos_distintos :
    recargoAlSucesor .dentroDelPeriodoVoluntario ≠ recargoAlSucesor .antesDeLaProvidenciaDeApremio ∧
      recargoAlSucesor .antesDeLaProvidenciaDeApremio ≠
          recargoAlSucesor .notificadaLaProvidenciaYDentroDelPlazo62_5 ∧
        recargoAlSucesor .notificadaLaProvidenciaYDentroDelPlazo62_5 ≠
          recargoAlSucesor .despuesDelPlazo62_5 := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 127.1] El recargo de apremio reducido del sucesor es el 10 % y el ordinario el 20 %. -/
theorem los_recargos_del_sucesor_son_los_del_apremio :
    recargoDeApremioReducido = 1000 ∧ recargoDeApremioOrdinario = 2000 := by
  refine ⟨rfl, rfl⟩

/-- [RGR 127.1] Sobre una deuda de 1.000 €, el sucesor que llega en el momento del apartado c) soporta 100 €
de recargo; en el del d), 200 €. -/
theorem el_recargo_del_sucesor_sobre_mil_euros :
    aplicarPB (euros 1000) recargoDeApremioReducido = euros 100 ∧
      aplicarPB (euros 1000) recargoDeApremioOrdinario = euros 200 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 127.1] El heredero que alega el derecho a deliberar: se espera a que transcurra el plazo concedido. -/
def seEsperaElPlazoParaDeliberar (herederoAlegaDerechoADeliberar : Bool) : Bool :=
  herederoAlegaDerechoADeliberar

/-- [RGR 127.1] Con derecho a deliberar se espera el plazo. -/
theorem con_derecho_a_deliberar_se_espera :
    seEsperaElPlazoParaDeliberar true = true := rfl

/-- [RGR 127.1] Sin alegar el derecho a deliberar no hay espera. -/
theorem sin_derecho_a_deliberar_no_se_espera :
    seEsperaElPlazoParaDeliberar false = false := rfl

/-- [RGR 127.2] Mientras la herencia está yacente, el procedimiento de recaudación puede dirigirse o continuar
contra sus bienes y derechos, con quien ostente su administración o representación. -/
def seDirigeContraLosBienesDeLaHerenciaYacente (herenciaYacente : Bool) : Bool :=
  herenciaYacente

/-- [RGR 127.2] Con herencia yacente se actúa contra los bienes de la herencia. -/
theorem con_herencia_yacente_se_actua_contra_sus_bienes :
    seDirigeContraLosBienesDeLaHerenciaYacente true = true := rfl

/-- [RGR 127.2] La suspensión por el derecho a deliberar no afecta a las actuaciones frente a la herencia
yacente. -/
def laSuspensionPorDeliberarAlcanzaALaHerenciaYacente : Bool :=
  false

/-- [RGR 127.2] La suspensión por deliberar no paraliza las actuaciones sobre la herencia yacente. -/
theorem la_suspension_por_deliberar_no_alcanza_a_la_yacente :
    laSuspensionPorDeliberarAlcanzaALaHerenciaYacente = false := rfl

/-- [RGR 127.3] Desde que conste que no existen herederos conocidos o que han renunciado, se da traslado al
órgano con funciones de asesoramiento jurídico para que se solicite la declaración de heredero que proceda,
sin perjuicio de continuar contra los bienes de la herencia. -/
def seDaTrasladoParaLaDeclaracionDeHeredero (noHayHerederosConocidosORenunciaron : Bool) : Bool :=
  noHayHerederosConocidosORenunciaron

/-- [RGR 127.3] Sin herederos conocidos se insta la declaración de heredero. -/
theorem sin_herederos_conocidos_se_insta_la_declaracion :
    seDaTrasladoParaLaDeclaracionDeHeredero true = true := rfl

/-- [RGR 127.4] Disuelta una sociedad, entidad o fundación, el procedimiento continúa con sus socios,
partícipes, cotitulares o destinatarios, subrogados en la misma posición, con los mismos plazos que para los
herederos. -/
def continuaConLosSocios (disueltaLaPersonaJuridica : Bool) : Bool :=
  disueltaLaPersonaJuridica

/-- [RGR 127.4] Disuelta la sociedad, el procedimiento sigue con los socios. -/
theorem disuelta_la_sociedad_sigue_con_los_socios :
    continuaConLosSocios true = true := rfl

/-- [RGR 127.4] Los socios se rigen por los mismos cuatro momentos que los herederos: el recargo depende del
momento de la extinción. -/
theorem los_socios_siguen_los_mismos_momentos :
    recargoAlSucesor .despuesDelPlazo62_5 = .recargoDeApremioOrdinario := rfl

/-- [RGR 127.5] En las entidades sin personalidad jurídica se está al momento de disolución para aplicar las
mismas reglas. -/
def elMomentoEsLaDisolucion (entidadSinPersonalidadJuridica : Bool) : Bool :=
  entidadSinPersonalidadJuridica

/-- [RGR 127.5] En las entidades sin personalidad jurídica el momento es el de disolución. -/
theorem en_las_entidades_sin_personalidad_rige_la_disolucion :
    elMomentoEsLaDisolucion true = true := rfl

/-- [RGR 127.6] El límite del art. 40.5 de la Ley 58/2003 no se aplica a los supuestos de disolución sin
liquidación. -/
def seAplicaElLimiteDel40_5 (disolucionSinLiquidacion : Bool) : Bool :=
  !disolucionSinLiquidacion

/-- [RGR 127.6] En la disolución sin liquidación no rige el límite del art. 40.5. -/
theorem en_la_disolucion_sin_liquidacion_no_hay_limite :
    seAplicaElLimiteDel40_5 true = false := by decide

/-- [RGR 127.6] En los demás supuestos de disolución el límite se aplica. -/
theorem fuera_de_la_disolucion_sin_liquidacion_hay_limite :
    seAplicaElLimiteDel40_5 false = true := by decide

/-- [RGR 127.1] El sucesor se subroga en la misma posición en que se encontraba el causante en el momento del
fallecimiento: no se le exigen más recargos que los de ese momento. -/
theorem el_sucesor_se_subroga_en_la_misma_posicion :
    recargoAlSucesor .dentroDelPeriodoVoluntario ≠
      recargoAlSucesor .notificadaLaProvidenciaYDentroDelPlazo62_5 := by
  decide

/-! ## Comprobaciones de frontera -/

/-! Casos concretos, uno a cada lado del límite, de las reglas que este módulo formaliza. -/

/-- [RGR 48.2] Deuda de 1.000 € sin intereses: la garantía del periodo voluntario es 1.250 € y la del
ejecutivo con 200 € de recargo, 1.260 €. -/
example : garantiaEnPeriodoVoluntario (euros 1000) 0 = euros 1250 ∧
    garantiaEnPeriodoEjecutivo (euros 1200) 0 = euros 1260 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 48.2] Sobre el mismo importe y los mismos intereses, el 25 % del periodo voluntario pide más
garantía que el 5 % del ejecutivo: 1.375 € frente a 1.155 €. -/
example : garantiaEnPeriodoEjecutivo (euros 1000) (euros 100) = euros 1155 ∧
    garantiaEnPeriodoVoluntario (euros 1000) (euros 100) = euros 1375 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 52.1] El día 5 vence y el 6 no. -/
example : esDiaDeVencimiento 5 = true ∧ esDiaDeVencimiento 6 = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 52.6] Notificar a los seis meses está en plazo; al séptimo, hay silencio negativo. -/
example : silencioDeLaSolicitudEsDesestimatorio 6 = false ∧
    silencioDeLaSolicitudEsDesestimatorio 7 = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 54.2.a)] Fracción incumplida con deudas en ejecutivo: se cae todo el acuerdo. -/
example : alcanceDelImpagoDeUnaFraccion .unicaParaTodas .ejecutivo true =
    .vencenLasRestantesFracciones := by
  decide

/-- [RGR 54.2.b)] Con garantía sobre el conjunto, no ingresar lo exigido vence el resto de las fracciones. -/
example : alcanceDelImpagoDeUnaFraccion .unicaParaTodas .voluntario false =
    .vencenLasRestantesFracciones := by
  decide

/-- [RGR 54.3] Con garantías parciales e independientes, el impago no alcanza a las demás fracciones. -/
example : alcanceDelImpagoDeUnaFraccion .parcialesEIndependientes .voluntario false =
    .vencenLasFraccionesDeLaGarantiaParcial := by
  decide

/-- [RGR 61.1] Sin bienes, fallido total; con bienes que no cubren, parcial; con bienes que cubren,
solvente. -/
example : situacionDelObligado (euros 1000) 0 = .fallidoTotal ∧
    situacionDelObligado (euros 1000) (euros 500) = .fallidoParcial ∧
      situacionDelObligado (euros 1000) (euros 1000) = .solvente := by
  refine ⟨by decide, by decide, by decide⟩

/-- [RGR 79.6] Traba el día 100: ingreso el 121. En cuenta a plazo que vence el 110 sigue siendo el
121. -/
example : diaDeIngresoDeLoRetenido 100 = 121 ∧
    diaDeIngresoEnCuentaAPlazo 100 110 = 121 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 82.2] Con parte inembargable de 1.000 € y dos percepciones de 600 €, la acumulación da 200 €
embargables y el cálculo por separado, 0 €. -/
example : embargableSobreLaSuma (fun _ => 1000) [600, 600] = 200 ∧
    embargablePorPercepcion (fun _ => 1000) [600, 600] = 0 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 97.3] Una diferencia del 20 % exacto de la menor no excede; un céntimo más, sí. -/
example : excedeElUmbral 100000 120000 = false ∧ excedeElUmbral 100000 120001 = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 97.6.a)] Sin cargas, el tipo es la valoración; con 200 € de cargas anteriores, 800 €. -/
example : tipoDeSubasta (euros 1000) 0 (euros 900) = euros 1000 ∧
    tipoDeSubasta (euros 1000) (euros 200) (euros 900) = euros 800 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 97.7] La segunda subasta corrige con 0,8 y la tercera con 0,6. -/
example : coeficienteCorrector 2 = 8000 ∧ coeficienteCorrector 3 = 6000 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 103 bis.1] Sobre un tipo de 10.000 €, el depósito de los muebles es 1.000 € y el de los inmuebles
500 €. -/
example : depositoObligatorio (euros 10000) false = euros 1000 ∧
    depositoObligatorio (euros 10000) true = euros 500 := by
  refine ⟨by decide, by decide⟩

/-- [RGR 104.3] Una carga del 25 % exacto de la valoración exime del 10 %; una del 24,9 %, no. -/
example : laCargaAlcanzaElVeinticincoPorCiento (euros 250) (euros 1000) = true ∧
    laCargaAlcanzaElVeinticincoPorCiento (euros 249) (euros 1000) = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 104.3] La puja mínima del 10 % sobre un tipo de 10.000 € son 1.000 €. -/
example : pujaMinima (euros 10000) = euros 1000 := by decide

/-- [RGR 104 bis.1.a)] El 50 % exacto obliga a adjudicar; por debajo, decide la mesa. -/
example : seAdjudicaLaSubasta (euros 10000) (euros 5000) false = true ∧
    seAdjudicaLaSubasta (euros 10000) (euros 5000) true = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 104 bis.1.b)] Con una oferta del 49,99 %, la mesa decide: sin su conformidad, no hay
adjudicación. -/
example : seAdjudicaLaSubasta (euros 10000) (euros 4999) false = false := by decide

/-- [RGR 106.3] El concurso se resuelve en cinco días. -/
example : diasParaResolverElConcurso = 5 := by decide

/-- [RGR 107.3] Las gestiones de la adjudicación directa duran un mes. -/
example : mesesParaLasGestionesDeLaAdjudicacionDirecta = 1 := by decide

/-- [RGR 125.2] La certificación pedida antes de adquirir produce efecto; la pedida después, no. -/
example : produceEfectoLaCertificacion true = true ∧ produceEfectoLaCertificacion false = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 126.4] El pago al mes 12 está exonerado y el del mes 13, no. -/
example : estaExoneradoElPago 12 = true ∧ estaExoneradoElPago 13 = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 127.1] Si la providencia ya se notificó y no ha vencido el plazo del 62.5, el recargo es el
reducido del 10 %; pasado el plazo, el ordinario del 20 %. -/
example : recargoAlSucesor .notificadaLaProvidenciaYDentroDelPlazo62_5 = .recargoDeApremioReducido ∧
    recargoAlSucesor .despuesDelPlazo62_5 = .recargoDeApremioOrdinario := by
  refine ⟨rfl, rfl⟩

/-- [RGR 127.6] En la disolución sin liquidación no rige el límite del art. 40.5 de la Ley 58/2003. -/
example : seAplicaElLimiteDel40_5 true = false ∧ seAplicaElLimiteDel40_5 false = true := by
  refine ⟨by decide, by decide⟩

/-- [RGR 43.2] La consignación por reclamación suspende; la que suple a una caja que no admite el pago
libera, y sin comunicación no libera. -/
example : efectoDeLaConsignacion .interposicionDeReclamacionORecurso true = .suspendeLaEjecucion ∧
    efectoDeLaConsignacion .noAdmisionDelPago true = .liberaComoElPago ∧
      efectoDeLaConsignacion .noAdmisionDelPago false = .noLiberaPorFaltaDeComunicacion := by
  refine ⟨rfl, rfl, rfl⟩

/-- [RGR 33.3] El pago al órgano competente libera y el realizado a un órgano incompetente, no. -/
example : pagoLibera true = true ∧ pagoLibera false = false := by
  refine ⟨rfl, rfl⟩

/-- [RGR 35.1] El cheque con los tres requisitos es válido; sin el cruce, no. -/
example : ({ nominativoAlTesoro := true, cruzado := true, conformadoOCertificado := true } :
      Cheque).esValido = true ∧
    ({ nominativoAlTesoro := true, cruzado := false, conformadoOCertificado := true } :
      Cheque).esValido = false := by
  refine ⟨by decide, by decide⟩

/-- [RGR 47.3] Sólo la denegación abre el plazo de ingreso del art. 62.2 de la Ley 58/2003. -/
example : abreElPlazoDeIngresoDel62_2 .denegada = true ∧
    abreElPlazoDeIngresoDel62_2 .inadmitida = false := by
  refine ⟨rfl, rfl⟩

/-! ## Propuestas para el núcleo -/

/-!
`sumaCentimos` (suma de una lista de importes) e `interesDemora` (interés de demora por días) son vocabulario
común a varios módulos de la ley: el interés de demora aparece en los arts. 26 y 27 de la Ley 58/2003 y en los
arts. 53 y 72 de este reglamento. Convendría moverlos a `LeyEspanola/Nucleo/` —junto a `Centimos`,
`PuntosBasicos` y `aplicarPB`, de los que dependen— para que `LeyEspanola.LGT.Prescripcion`,
`LeyEspanola.LGT.ObligacionesYRecargos` y este módulo compartan una sola definición. No los he movido porque
el encargo de este módulo es sólo su fichero.
-/

end LeyEspanola.LGT.ReglamentoRecaudacion
