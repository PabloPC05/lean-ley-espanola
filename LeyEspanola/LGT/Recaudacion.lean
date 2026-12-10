import LeyEspanola.LGT.Tipos

/-!
# Título III, capítulos V y VI de la LGT: recaudación y asistencia mutua (arts. 160 a 177 quaterdecies)

Formaliza el capítulo V (actuaciones y procedimiento de recaudación, arts. 160 a 177) y el capítulo
VI (asistencia mutua, arts. 177 bis a 177 quaterdecies) del título III de la Ley 58/2003, de 17 de
diciembre, General Tributaria, sobre el texto consolidado de `fuentes/es/BOE-A-2003-23186.md`
(última actualización de 25/11/2026).

Se formaliza:
* la recaudación como ejercicio de funciones administrativas conducentes al cobro ([LGT 160.1]) y sus
  dos períodos con sus tres vías ([LGT 160.2]);
* el inicio del período ejecutivo en las deudas liquidadas por la Administración ([LGT 161.1.a]) y en
  las autoliquidaciones presentadas sin ingreso ([LGT 161.1.b]);
* el efecto suspensivo de las solicitudes de aplazamiento, fraccionamiento y compensación en período
  voluntario ([LGT 161.2]), su excepción por denegación previa con apertura de otro plazo de ingreso
  incumplido ([LGT 161.2]), el del recurso o reclamación contra una sanción ([LGT 161.2]) y el de la
  declaración de concurso sobre el plazo voluntario ([LGT 161.2]);
* las consecuencias del inicio del período ejecutivo: recaudación por apremio ([LGT 161.3]) e
  intereses de demora, recargos y costas ([LGT 161.4]), con los intereses de demora exigibles ya desde
  la finalización del plazo voluntario ([LGT 26.2.a)]);
* las facultades de la recaudación ([LGT 162.1]) y la ejecución subsidiaria previo apercibimiento
  ([LGT 162.2]);
* el carácter administrativo del apremio ([LGT 163.1]), su no acumulación y las únicas suspensiones
  por concurrencia ([LGT 163.2]) y su impulso de oficio ([LGT 163.3]);
* la concurrencia de procedimientos: preferencia por la antigüedad del embargo frente a los
  singulares ([LGT 164.1]) y frente a los concursales ([LGT 164.1]), el apremio en el concurso de
  acreedores ([LGT 164.2]), el deber de colaboración ([LGT 164.3]) y el derecho de abstención
  ([LGT 164.4]);
* la suspensión del apremio por los recursos ([LGT 165.1]), la automática y sin garantía por error
  material, aritmético o de hecho, ingreso, condonación, compensación, aplazamiento, suspensión o
  prescripción ([LGT 165.2]) y las tercerías ([LGT 165.3], [LGT 165.4], [LGT 165.5]);
* la conservación de actuaciones ([LGT 166.1], [LGT 166.2]);
* la providencia de apremio: contenido y notificación ([LGT 167.1]), fuerza ejecutiva ([LGT 167.2]),
  los motivos tasados de oposición de las letras a) a e) ([LGT 167.3]) y la advertencia de embargo
  ([LGT 167.4]);
* la ejecución de la garantía ([LGT 168]), y el recurso al embargo de otros bienes cuando aquélla no
  es proporcionada o el obligado lo solicita;
* el embargo: cuantía y proporcionalidad ([LGT 169.1]), orden legal de las nueve clases de bienes
  ([LGT 169.2]), el criterio de los seis meses ([LGT 169.3]), el embargo sucesivo, la entrada en el
  domicilio y la alteración a solicitud del obligado ([LGT 169.4]) y los bienes excluidos
  ([LGT 169.5]);
* la diligencia de embargo y sus destinatarios ([LGT 170.1]) y la anotación preventiva ([LGT 170.2]),
  los motivos tasados de oposición de las letras a) a d) ([LGT 170.3]) —cuya letra a) admite la
  extinción parcial que el art. 167.3.a) no admite contra la providencia de apremio—, el depósito
  ([LGT 170.4]), el interventor ([LGT 170.5]) y la prohibición de disponer ([LGT 170.6]);
* el embargo en entidades de crédito o de depósito, su extensión y la concreción ([LGT 171.1]), la
  presunción de partes iguales ([LGT 171.2]) y los límites de la Ley 1/2000 ([LGT 171.3]);
* la enajenación: formas e impugnación ([LGT 172.1]), adjudicación a la Hacienda Pública con el tope
  del 75 % ([LGT 172.2]), la firmeza previa y sus excepciones ([LGT 172.3]) y la liberación de bienes
  ([LGT 172.4]);
* la terminación del apremio ([LGT 173.1]) y su reanudación ([LGT 173.2]);
* la declaración de responsabilidad: momento ([LGT 174.1]), competencia ([LGT 174.2]), trámite de
  audiencia ([LGT 174.3]), contenido de la notificación ([LGT 174.4]), objeto de la impugnación
  ([LGT 174.5]) y plazo de pago ([LGT 174.6]);
* el procedimiento de responsabilidad solidaria ([LGT 175.1]) y el certificado de sucesión de
  actividad con su plazo de tres meses y sus efectos ([LGT 175.2]);
* el procedimiento de responsabilidad subsidiaria ([LGT 176]);
* el procedimiento frente a sucesores: herederos, legatarios, derecho a deliberar y herencia yacente
  ([LGT 177.1]) y socios, partícipes, cotitulares y destinatarios de fundaciones ([LGT 177.2]);
* la asistencia mutua: fines, consideración como aplicación de los tributos y régimen ([LGT 177 bis.1],
  [LGT 177 bis.2], [LGT 177 bis.3], [LGT 177 bis.4]); el intercambio de información y su reserva
  ([LGT 177 ter.1], [LGT 177 ter.2]); la presencia de funcionarios y los controles simultáneos
  ([LGT 177 quater.1], [LGT 177 quater.2], [LGT 177 quater.3]); las inspecciones conjuntas
  ([LGT 177 quinquies.1], [LGT 177 quinquies.2], [LGT 177 quinquies.3], [LGT 177 quinquies.4]); la
  asistencia en la notificación ([LGT 177 sexies.1], [LGT 177 sexies.2]); los medios de comunicación
  ([LGT 177 septies]); la recaudación ([LGT 177 octies]); el instrumento de ejecución
  ([LGT 177 nonies.1], [LGT 177 nonies.2], [LGT 177 nonies.3], [LGT 177 nonies.4]); los motivos de
  oposición contra el instrumento ([LGT 177 decies]) y contra las diligencias de embargo y el resto de
  actuaciones ([LGT 177 undecies.1], [LGT 177 undecies.2]); la competencia para la revisión
  ([LGT 177 duodecies.1], [LGT 177 duodecies.2]); la suspensión ([LGT 177 terdecies.1],
  [LGT 177 terdecies.2], [LGT 177 terdecies.3]) y la terminación ([LGT 177 quaterdecies]).

El texto consolidado consultado sitúa la suspensión automática y sin garantía en el art. 165.2 y las
tercerías en los apartados 3 a 5 del mismo artículo; las citas de este módulo siguen esa numeración.

Simplificaciones:
* Los días se cuentan como un número natural desde un origen común (`Dia`), de modo que «el día
  siguiente» es `+ 1` y la comparación de fechas es la comparación de naturales; no se modela el
  calendario civil.
  Caso: con vencimiento del plazo voluntario en el día 100, el período ejecutivo arranca en el 101,
  tanto si la deuda se liquidó por la Administración como si la autoliquidación se presentó el día 90.
  Fuente: art. 161.1.a) y b) LGT (BOE-A-2003-23186): «el día siguiente al del vencimiento del plazo»
  y «el día siguiente de la finalización del plazo».
* Los meses son meses completos (`Nat`) y no días hábiles, porque el art. 169.3 fija el criterio en
  «un plazo no superior a seis meses».
  Caso: un crédito realizable en 6 meses es de corto plazo y se embarga antes que los inmuebles; el
  realizable en 7 meses es de largo plazo y se embarga el último.
  Fuente: art. 169.2.b) y 169.2.i) con el art. 169.3 LGT (BOE-A-2003-23186).
* Los importes van en céntimos de euro y las divisiones truncan, como en `LeyEspanola.LGT.Tipos`.
  Caso: 150 céntimos en una cuenta con dos titulares dan 75 céntimos embargables.
  Fuente: art. 171.2 LGT (BOE-A-2003-23186): «el saldo se presumirá dividido en partes iguales».
* La escala de la Ley 1/2000, de 7 de enero, de Enjuiciamiento Civil a la que remite el art. 171.3 se
  recibe como parámetro (`limiteLEC`), porque sus tramos están en esa ley y no en la LGT.
  Caso: con un límite legal de 900 € sobre un sueldo de 2.000 €, lo embargable es 900 €; con un
  límite de 2.500 €, lo embargable no puede exceder del sueldo y es 2.000 €.
  Fuente: art. 171.3 LGT (BOE-A-2003-23186): «deberán respetarse las limitaciones establecidas en la
  Ley 1/2000, de 7 de enero, de Enjuiciamiento Civil».
* El plazo de audiencia y el de resolución del procedimiento de declaración de responsabilidad se
  reciben como parámetros (`PlazosResponsables`), porque el art. 174 de la LGT no fija ninguno: los 15
  días de audiencia y los 6 meses de resolución son cifras reglamentarias del Reglamento general de
  recaudación.
  Caso: con 15 días de audiencia y 6 meses de resolución, una declaración notificada al séptimo mes
  ha caducado; notificada al sexto, no.
  Fuente: art. 174 LGT (BOE-A-2003-23186), cuyo apartado 3 se limita a mencionar el «trámite de
  audiencia» sin plazo y cuyo apartado 5 no fija plazo de resolución ni caducidad; el desarrollo
  reglamentario de la ley es el Reglamento general de recaudación, aprobado por el Real Decreto
  939/2005, de 29 de julio (BOE-A-2005-14803), según la referencia que el propio BOE hace constar en
  el encabezamiento de la Ley 58/2003.

Interpretaciones:
* El art. 161.2, párrafo segundo, exige a la vez la denegación previa de otra solicitud y la apertura
  de otro plazo de ingreso que no se haya cumplido; la bifurcación queda en
  `Criterios.excepcion1612ExigeNuevoPlazoDeIngreso`.
  Caso: se deniega un aplazamiento y la Administración abre un nuevo plazo que el obligado desatiende:
  con la lectura adoptada el nuevo aplazamiento ya no impide el período ejecutivo; con la otra lectura
  tampoco lo impediría aunque no se hubiera abierto ningún plazo nuevo.
  Fuente: art. 161.2, párrafo 2.º LGT (BOE-A-2003-23186): «cuando anteriormente se hubiera denegado
  ... otra solicitud previa ... habiéndose abierto otro plazo de ingreso sin que se hubiera producido
  el mismo».
* El art. 169.2 sólo permite acudir al orden legal de las letras a) a i) si los criterios de «mayor
  facilidad de enajenación» y «menor onerosidad» son «de imposible o muy difícil aplicación»; la
  bifurcación queda en `Criterios.ordenLegalSubsidiario`.
  Caso: un obligado con un inmueble fácil de vender y participaciones en un fondo bloqueado. Con la
  lectura adoptada se embarga primero el inmueble por facilidad; con la otra, la Administración puede
  aplicar el orden legal y embargar antes las participaciones (letra b) que el inmueble (letra d).
  Fuente: art. 169.2 LGT (BOE-A-2003-23186): «Si los criterios establecidos en el párrafo anterior
  fueran de imposible o muy difícil aplicación, los bienes se embargarán por el siguiente orden».
* El art. 174.5 no aclara si en los supuestos del art. 42.2 el «alcance global de la responsabilidad»
  permite discutir también la cuantía de la deuda derivada; la bifurcación queda en
  `Criterios.alcanceGlobalComprendeLaCuantia`.
  Caso: se deriva a un adquirente de explotación una deuda de 100.000 € y la declaración fija el
  alcance en 60.000 €: con la lectura adoptada puede discutir los 100.000 €; con la otra, sólo los
  60.000 € del alcance declarado.
  Fuente: art. 174.5 LGT (BOE-A-2003-23186): «en los supuestos previstos en el apartado 2 del
  artículo 42 de esta Ley no podrán impugnarse las liquidaciones a las que alcanza dicho presupuesto,
  sino el alcance global de la responsabilidad».
* El art. 170.3 no enumera entre los motivos contra la diligencia de embargo la solicitud de
  aplazamiento, fraccionamiento o compensación en período voluntario que el art. 167.3.b) sí admite
  contra la providencia de apremio; la bifurcación queda en
  `Criterios.solicitudEnVoluntarioValeContraLaDiligencia`.
  Caso: un obligado que ya solicitó el fraccionamiento en período voluntario recibe una diligencia de
  embargo: con la lectura adoptada no puede oponer la solicitud contra la diligencia; con la otra, sí.
  Fuente: art. 167.3.b) LGT (BOE-A-2003-23186): «Solicitud de aplazamiento, fraccionamiento o
  compensación en período voluntario y otras causas de suspensión del procedimiento de recaudación»,
  frente a las letras a) a d) del art. 170.3, que no la mencionan.

Lagunas:
* Laguna: el art. 174 de la LGT no fija plazo para el trámite de audiencia ni para resolver el
  procedimiento de declaración de responsabilidad, ni regula la caducidad de éste; el módulo los deja
  como parámetros (`PlazosResponsables`) en lugar de inventar cifras.
* Laguna: el art. 170.3 no dice qué ocurre si la diligencia de embargo se notifica después de
  practicado el embargo sin la providencia de apremio previa; el módulo se limita a constatar que la
  falta de notificación de la providencia es motivo tasado de oposición.
* Fricción: el art. 167.3.b) llama «otras causas de suspensión» a lo que el art. 170.3.d) denomina
  «suspensión del procedimiento de recaudación»; el módulo usa un solo motivo para ambos y deja en
  `Criterios.solicitudEnVoluntarioValeContraLaDiligencia` si la solicitud en período voluntario del
  art. 167.3.b) se cuenta entre los motivos contra la diligencia de embargo, cuyas letras a) a d) no la
  mencionan.

No formalizado:
* [LGT 160.1] no formalizado en parte: se formaliza que la recaudación es función administrativa
  dirigida al cobro; la organización concreta de los órganos que la ejercen no está en este artículo.
* [LGT 162.1] no formalizado en parte: las facultades del art. 142 y las medidas cautelares del
  art. 146 se reciben como datos, porque sus requisitos están en esos preceptos.
* [LGT 164.2] no formalizado en parte: la remisión a la Ley 22/2003, de 9 de julio, Concursal y a la
  Ley 47/2003, de 26 de noviembre, General Presupuestaria se recibe como dato.
* [LGT 168] no formalizado en parte: se formaliza el orden de ejecución (garantía primero) y la
  reducción de la garantía por lo embargado; el procedimiento administrativo de realización de la
  garantía se remite al reglamento.
* [LGT 170.4] no formalizado: la forma del depósito de los bienes muebles se determina
  reglamentariamente, sin regla material que formalizar.
* [LGT 171.1] no formalizado en parte: se formaliza la extensión del embargo y cuándo hay que
  concretar los bienes trabados; el ámbito territorial de la jurisdicción de cada Administración se
  recibe como dato.
* [LGT 172.1] no formalizado en parte: se formalizan las tres formas de enajenación y la impugnación
  del acuerdo; los casos y condiciones de cada forma se fijan reglamentariamente.
* [LGT 174.2] no formalizado en parte: se formaliza que la competencia es del órgano de recaudación;
  su identificación concreta depende de la organización administrativa.
* [LGT 175.2] no formalizado en parte: se formaliza el plazo de tres meses y los tres efectos
  (limitación, exención por omisión y exención por silencio); la «conformidad del titular actual» se
  recibe como dato.
* [LGT 177 quinquies.2] no formalizado en parte: la remisión a las disposiciones del capítulo IV del
  título III se recibe como dato.
* [LGT 177 octies] no formalizado en parte: los plazos de ingreso de los arts. 62.6 y 65.6 pertenecen
  a esos preceptos.
* [LGT 177 ter.2] no formalizado en parte: el procedimiento de cesión a terceros se desarrolla
  reglamentariamente.

Criterios:
* Cuatro bifurcaciones del texto quedan parametrizadas en `Criterios` (excepción del art. 161.2,
  carácter subsidiario del orden legal del art. 169.2, alcance global del art. 174.5 y solicitud en
  período voluntario contra la diligencia de embargo), cada una con su caso y su fuente en la definición
  de la estructura.
-/

namespace LeyEspanola.LGT.Recaudacion

open LeyEspanola.LGT

/-! ## Capítulo V, sección 1.ª — la recaudación tributaria (art. 160) -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 161.2, párrafo 2.º: ¿la excepción al efecto suspensivo exige que se haya abierto otro plazo
  de ingreso sin cumplirlo? `true` = sí, exige las dos cosas (lectura adoptada, que es la literal);
  `false` = basta la denegación previa de otra solicitud sobre la misma deuda.
  Caso: se deniega un aplazamiento y se abre un nuevo plazo de ingreso que el obligado desatiende.
  Con `true` un nuevo aplazamiento ya no impide el inicio del período ejecutivo; con `false` tampoco lo
  impediría aunque no se hubiera abierto ningún plazo nuevo.
  Fuente: art. 161.2, párrafo 2.º LGT (BOE-A-2003-23186): «cuando anteriormente se hubiera denegado,
  respecto de la misma deuda tributaria, otra solicitud previa ... habiéndose abierto otro plazo de
  ingreso sin que se hubiera producido el mismo». -/
  excepcion1612ExigeNuevoPlazoDeIngreso : Bool := true
  /-- Art. 169.2: ¿el orden legal de las letras a) a i) sólo rige cuando los criterios de mayor
  facilidad de enajenación y menor onerosidad son de imposible o muy difícil aplicación? `true` = sí
  (lectura adoptada, que es la literal); `false` = la Administración puede acudir libremente a ese
  orden.
  Caso: un obligado con un inmueble fácil de vender y participaciones en un fondo bloqueado. Con
  `true` se embarga primero el inmueble (letra d) por facilidad; con `false` cabe embargar antes las
  participaciones (letra b) por el orden legal.
  Fuente: art. 169.2 LGT (BOE-A-2003-23186): «Si los criterios establecidos en el párrafo anterior
  fueran de imposible o muy difícil aplicación, los bienes se embargarán por el siguiente orden». -/
  ordenLegalSubsidiario : Bool := true
  /-- Art. 174.5: en los supuestos del art. 42.2, ¿el «alcance global de la responsabilidad» permite
  discutir también la cuantía de la deuda derivada? `true` = sí (lectura adoptada); `false` = sólo la
  extensión declarada.
  Caso: derivación de una deuda de 100.000 € a un adquirente de explotación, con alcance declarado de
  60.000 €. Con `true` discute los 100.000 €; con `false`, 60.000 €.
  Fuente: art. 174.5 LGT (BOE-A-2003-23186): «no podrán impugnarse las liquidaciones a las que alcanza
  dicho presupuesto, sino el alcance global de la responsabilidad». -/
  alcanceGlobalComprendeLaCuantia : Bool := true
  /-- Art. 167.3.b) frente al art. 170.3: ¿la solicitud de aplazamiento, fraccionamiento o compensación
  en período voluntario, que el art. 167.3.b) admite contra la providencia de apremio, se admite también
  contra la diligencia de embargo? `false` = no (lectura adoptada: el art. 170.3 enumera sólo sus cuatro
  letras y no la incluye); `true` = sí, como causa de suspensión del procedimiento de recaudación de la
  letra d) del art. 170.3.
  Caso: un obligado que solicitó el fraccionamiento en período voluntario recibe una diligencia de
  embargo. Con `false` no puede oponer la solicitud a la diligencia, aunque sí a la providencia de
  apremio; con `true` se opone a las dos.
  Fuente: art. 167.3.b) LGT (BOE-A-2003-23186): «Solicitud de aplazamiento, fraccionamiento o
  compensación en período voluntario y otras causas de suspensión del procedimiento de recaudación»,
  frente al art. 170.3, cuyas letras a) a d) no mencionan esa solicitud. -/
  solicitudEnVoluntarioValeContraLaDiligencia : Bool := false

/-- Día del calendario de recaudación, contado en días desde un origen común. -/
abbrev Dia := Nat

/-- [LGT 160.2] Períodos de recaudación de las deudas tributarias. -/
inductive Periodo where
  | voluntario
  | ejecutivo
  deriving Repr, DecidableEq

/-- [LGT 160.2] Vías por las que puede realizarse la recaudación: pago o cumplimiento en período
voluntario, pago o cumplimiento espontáneo en período ejecutivo y, en su defecto, procedimiento
administrativo de apremio. -/
inductive ViaRecaudacion where
  | voluntario
  | ejecutivoEspontaneo
  | apremio
  deriving Repr, DecidableEq

/-- [LGT 160.2] Período al que pertenece cada vía. -/
def ViaRecaudacion.periodo : ViaRecaudacion → Periodo
  | .voluntario => .voluntario
  | .ejecutivoEspontaneo => .ejecutivo
  | .apremio => .ejecutivo

/-- [LGT 160.2] Sólo la vía de apremio es el procedimiento administrativo de apremio; en las otras dos
el obligado paga o cumple. -/
def ViaRecaudacion.esApremio : ViaRecaudacion → Bool
  | .voluntario => false
  | .ejecutivoEspontaneo => false
  | .apremio => true

/-- [LGT 160.2] La vía de apremio es la única del período ejecutivo que no es pago voluntario. -/
theorem apremio_es_del_periodo_ejecutivo (v : ViaRecaudacion) (h : v.esApremio = true) :
    v.periodo = .ejecutivo := by
  cases v with
  | voluntario => rw [ViaRecaudacion.esApremio] at h; exact absurd h (by decide)
  | ejecutivoEspontaneo => rw [ViaRecaudacion.esApremio] at h; exact absurd h (by decide)
  | apremio => rfl

/-- [LGT 160.2] El pago en período voluntario no es apremio y el espontáneo del período ejecutivo
tampoco: sólo la vía de apremio lo es. -/
theorem el_apremio_no_es_pago_espontaneo :
    ViaRecaudacion.apremio.esApremio = true ∧
      ViaRecaudacion.ejecutivoEspontaneo.esApremio = false ∧
        ViaRecaudacion.voluntario.periodo = .voluntario := by
  refine ⟨rfl, rfl, rfl⟩

/-- [LGT 160.1] La recaudación tributaria es el ejercicio de funciones administrativas conducentes al
cobro de las deudas tributarias. -/
structure FuncionRecaudacion where
  /-- La ejerce la Administración tributaria. -/
  laEjerceLaAdministracion : Bool := true
  /-- Conduce al cobro de una deuda tributaria. -/
  conduceAlCobro : Bool := true
  deriving Repr

/-- [LGT 160.1] Una actuación es recaudación si la ejerce la Administración y conduce al cobro: no lo
es el pago del obligado, que es cumplimiento, ni la actuación administrativa ajena al cobro. -/
def FuncionRecaudacion.esRecaudacion (f : FuncionRecaudacion) : Prop :=
  f.laEjerceLaAdministracion = true ∧ f.conduceAlCobro = true

instance (f : FuncionRecaudacion) : Decidable f.esRecaudacion :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ laEjerceLaAdministracion := true, conduceAlCobro := true } : FuncionRecaudacion).esRecaudacion :=
  by decide
example : ¬ ({ laEjerceLaAdministracion := true, conduceAlCobro := false } : FuncionRecaudacion).esRecaudacion :=
  by decide

/-! ## Inicio del período ejecutivo (art. 161.1) -/

/-- [LGT 161.1] Clases de deuda a efectos del inicio del período ejecutivo. -/
inductive ClaseDeuda where
  | liquidadaPorLaAdministracion
  | autoliquidada
  deriving Repr, DecidableEq

/-- [LGT 161.1.a)] Deuda liquidada por la Administración: el período ejecutivo se inicia el día
siguiente al del vencimiento del plazo de ingreso del art. 62. -/
def inicioEjecutivoLiquidada (vencimiento : Dia) : Dia :=
  vencimiento + 1

/-- [LGT 161.1.b)] Autoliquidación presentada sin realizar el ingreso: el período ejecutivo se inicia
el día siguiente a la finalización del plazo del tributo o, si éste ya hubiere concluido, el día
siguiente a la presentación. -/
def inicioEjecutivoAutoliquidada (finDelPlazo presentacion : Dia) : Dia :=
  if finDelPlazo < presentacion then presentacion + 1 else finDelPlazo + 1

/-- [LGT 161.1.b)] El inicio es el día siguiente al mayor de los dos hitos: si la presentación es
extemporánea manda la presentación y, si es tempestiva, el fin del plazo. -/
theorem inicioEjecutivoAutoliquidada_es_el_dia_siguiente_al_mayor (finDelPlazo presentacion : Dia) :
    inicioEjecutivoAutoliquidada finDelPlazo presentacion = max finDelPlazo presentacion + 1 := by
  unfold inicioEjecutivoAutoliquidada
  by_cases h : finDelPlazo < presentacion
  · rw [ite_eq_left h, Nat.max_eq_right (Nat.le_of_lt h)]
  · rw [ite_eq_right h, Nat.max_eq_left (Nat.le_of_not_lt h)]

/-- [LGT 161.1.a)] El período ejecutivo empieza después del vencimiento, nunca el mismo día. -/
theorem inicioEjecutivoLiquidada_es_posterior (vencimiento : Dia) :
    vencimiento < inicioEjecutivoLiquidada vencimiento := by
  unfold inicioEjecutivoLiquidada
  exact Nat.lt_succ_self vencimiento

/-- [LGT 161.1.b)] Una autoliquidación presentada el mismo día en que vencía el plazo inicia el
período ejecutivo al día siguiente, igual que una presentada antes. -/
theorem presentacion_el_ultimo_dia_no_adelanta_el_ejecutivo :
    inicioEjecutivoAutoliquidada 100 100 = 101 := by decide

/-- [LGT 161.1.b)] Una autoliquidación extemporánea presentada sin ingreso inicia el período ejecutivo
al día siguiente de su presentación, no al del vencimiento. -/
theorem presentacion_extemporanea_manda :
    inicioEjecutivoAutoliquidada 100 130 = 131 := by decide

/-- [LGT 161.1] Con vencimiento del plazo voluntario en el día 100, la deuda liquidada por la
Administración inicia el período ejecutivo en el 101. -/
example : inicioEjecutivoLiquidada 100 = 101 := by decide
/-- [LGT 161.1.b)] Autoliquidación presentada el día 90 con plazo que vencía el 100: el período
ejecutivo arranca el 101. -/
example : inicioEjecutivoAutoliquidada 100 90 = 101 := by decide

/-! ## Efecto de las solicitudes en período voluntario (art. 161.2) -/

/-- [LGT 161.2] Clases de solicitud que el artículo toma en consideración. -/
inductive ClaseSolicitud where
  | aplazamiento
  | fraccionamiento
  | compensacion
  | suspension
  | pagoEnEspecie
  deriving Repr, DecidableEq

/-- [LGT 161.2] Las tres solicitudes del párrafo primero impiden por sí solas el inicio del período
ejecutivo durante su tramitación; las de suspensión y pago en especie sólo aparecen en la excepción
del párrafo segundo. -/
def ClaseSolicitud.impidePorSiSola : ClaseSolicitud → Bool
  | .aplazamiento => true
  | .fraccionamiento => true
  | .compensacion => true
  | .suspension => false
  | .pagoEnEspecie => false

/-- [LGT 161.2] Expediente abierto sobre una deuda tributaria en período voluntario. -/
structure Expediente where
  clase : ClaseSolicitud
  /-- Se presentó en período voluntario. -/
  enPeriodoVoluntario : Bool := true
  /-- Sigue en tramitación. -/
  enTramitacion : Bool := true
  /-- [LGT 161.2, párrafo 2.º] Antes se había denegado otra solicitud sobre la misma deuda. -/
  denegacionPreviaDeOtraSolicitud : Bool := false
  /-- A raíz de aquella denegación se abrió otro plazo de ingreso. -/
  nuevoPlazoDeIngresoAbierto : Bool := false
  /-- El nuevo plazo de ingreso se cumplió. -/
  ingresoEnElNuevoPlazo : Bool := true
  deriving Repr

/-- [LGT 161.2, párrafo 2.º] La excepción: denegación previa de otra solicitud sobre la misma deuda
con apertura de otro plazo de ingreso que no se produjo. El criterio decide si basta la denegación. -/
def excepcion1612 (c : Criterios) (e : Expediente) : Bool :=
  e.denegacionPreviaDeOtraSolicitud &&
    (e.nuevoPlazoDeIngresoAbierto && !e.ingresoEnElNuevoPlazo || !c.excepcion1612ExigeNuevoPlazoDeIngreso)

/-- [LGT 161.2] La presentación en período voluntario de un aplazamiento, un fraccionamiento o una
compensación impide el inicio del período ejecutivo durante la tramitación del expediente, salvo la
excepción del párrafo segundo. -/
def impideInicioPeriodoEjecutivo (c : Criterios) (e : Expediente) : Bool :=
  e.enPeriodoVoluntario && e.enTramitacion && e.clase.impidePorSiSola && !excepcion1612 c e

/-- [LGT 161.2] Si el expediente impide el inicio, su solicitud es una de las tres del párrafo
primero. -/
theorem impide_solo_con_solicitud_del_parrafo_primero (c : Criterios) (e : Expediente)
    (h : impideInicioPeriodoEjecutivo c e = true) : e.clase.impidePorSiSola = true := by
  cases hk : e.clase.impidePorSiSola with
  | false =>
    rw [impideInicioPeriodoEjecutivo, hk] at h
    simp at h
  | true => rfl

/-- [LGT 161.2] Una solicitud de suspensión no impide el inicio del período ejecutivo: el párrafo
primero no la menciona. -/
theorem la_suspension_no_impide_el_inicio (c : Criterios) (e : Expediente)
    (h : e.clase = .suspension) : impideInicioPeriodoEjecutivo c e = false := by
  cases hb : impideInicioPeriodoEjecutivo c e with
  | false => rfl
  | true =>
    have hs := impide_solo_con_solicitud_del_parrafo_primero c e hb
    rw [h] at hs
    exact absurd hs (by decide)

/-- [LGT 161.2] Una solicitud de pago en especie no impide el inicio del período ejecutivo. -/
theorem el_pago_en_especie_no_impide_el_inicio (c : Criterios) (e : Expediente)
    (h : e.clase = .pagoEnEspecie) : impideInicioPeriodoEjecutivo c e = false := by
  cases hb : impideInicioPeriodoEjecutivo c e with
  | false => rfl
  | true =>
    have hs := impide_solo_con_solicitud_del_parrafo_primero c e hb
    rw [h] at hs
    exact absurd hs (by decide)

/-- [LGT 161.2, párrafo 2.º] La denegación previa con apertura de otro plazo de ingreso incumplido
activa la excepción y, con ella, la solicitud deja de impedir el inicio del período ejecutivo. -/
theorem denegacion_previa_con_plazo_incumplido_activa_la_excepcion (e : Expediente)
    (hd : e.denegacionPreviaDeOtraSolicitud = true) (ha : e.nuevoPlazoDeIngresoAbierto = true)
    (hi : e.ingresoEnElNuevoPlazo = false) : excepcion1612 {} e = true := by
  unfold excepcion1612
  rw [hd, ha, hi]
  rfl

/-- [LGT 161.2] Un aplazamiento en tramitación impide el inicio del período ejecutivo. -/
example : impideInicioPeriodoEjecutivo {} { clase := .aplazamiento } = true := by decide
/-- [LGT 161.2] Un aplazamiento ya resuelto no lo impide: el efecto dura «durante la tramitación». -/
example : impideInicioPeriodoEjecutivo {} { clase := .aplazamiento, enTramitacion := false } = false := by decide
/-- [LGT 161.2] Una solicitud presentada fuera del período voluntario no lo impide. -/
example : impideInicioPeriodoEjecutivo {} { clase := .compensacion, enPeriodoVoluntario := false } = false := by decide
/-- [LGT 161.2, párrafo 2.º] Con la denegación previa y el nuevo plazo incumplido, el fraccionamiento
tampoco lo impide. -/
example : impideInicioPeriodoEjecutivo {}
      { clase := .fraccionamiento, denegacionPreviaDeOtraSolicitud := true
        nuevoPlazoDeIngresoAbierto := true, ingresoEnElNuevoPlazo := false } = false := by
  decide
/-- [LGT 161.2, párrafo 2.º] Si el nuevo plazo se cumplió, el fraccionamiento vuelve a impedirlo. -/
example : impideInicioPeriodoEjecutivo {}
      { clase := .fraccionamiento, denegacionPreviaDeOtraSolicitud := true
        nuevoPlazoDeIngresoAbierto := true, ingresoEnElNuevoPlazo := true } = true := by
  decide

/-- [LGT 161.2, párrafo 2.º] La excepción depende del criterio: con la lectura laxa basta la
denegación previa. -/
theorem la_excepcion_depende_del_criterio (e : Expediente)
    (hd : e.denegacionPreviaDeOtraSolicitud = true) (ha : e.nuevoPlazoDeIngresoAbierto = false) :
    excepcion1612 {} e = false ∧ excepcion1612 { excepcion1612ExigeNuevoPlazoDeIngreso := false } e = true := by
  refine ⟨?_, ?_⟩
  · unfold excepcion1612
    rw [hd, ha]
    cases e.ingresoEnElNuevoPlazo <;> rfl
  · unfold excepcion1612
    rw [hd]
    cases e.nuevoPlazoDeIngresoAbierto <;> cases e.ingresoEnElNuevoPlazo <;> rfl

/-! ## Recurso contra una sanción y declaración de concurso (art. 161.2) -/

/-- [LGT 161.2, párrafo 3.º] Recurso o reclamación en tiempo y forma contra una sanción. -/
structure RecursoContraSancion where
  enTiempoYForma : Bool
  firmeEnViaAdministrativa : Bool := false
  /-- Ha finalizado el plazo para el ingreso voluntario del pago. -/
  plazoDeIngresoVoluntarioFinalizado : Bool := false
  deriving Repr

/-- [LGT 161.2, párrafo 3.º] El recurso o reclamación en tiempo y forma contra una sanción impide el
inicio del período ejecutivo hasta que la sanción sea firme en vía administrativa y haya finalizado el
plazo para el ingreso voluntario. -/
def RecursoContraSancion.impideInicio (r : RecursoContraSancion) : Bool :=
  r.enTiempoYForma && !(r.firmeEnViaAdministrativa && r.plazoDeIngresoVoluntarioFinalizado)

/-- [LGT 161.2, párrafo 3.º] Con la sanción firme y el plazo de ingreso agotado, el recurso ya no
impide el inicio del período ejecutivo. -/
theorem sancion_firme_y_plazo_agotado_ya_no_impide (r : RecursoContraSancion)
    (hf : r.firmeEnViaAdministrativa = true) (hp : r.plazoDeIngresoVoluntarioFinalizado = true) :
    r.impideInicio = false := by
  unfold RecursoContraSancion.impideInicio
  rw [hf, hp]
  cases r.enTiempoYForma <;> rfl

/-- [LGT 161.2, párrafo 3.º] Mientras la sanción no sea firme, el recurso en tiempo y forma impide el
inicio del período ejecutivo. -/
theorem recurso_tempestivo_contra_sancion_impide (r : RecursoContraSancion)
    (ht : r.enTiempoYForma = true) (hf : r.firmeEnViaAdministrativa = false) :
    r.impideInicio = true := by
  unfold RecursoContraSancion.impideInicio
  rw [ht, hf]
  rfl

example : (RecursoContraSancion.mk true true true).impideInicio = false := by decide
example : (RecursoContraSancion.mk false false false).impideInicio = false := by decide
example : (RecursoContraSancion.mk true false true).impideInicio = true := by decide

/-- [LGT 161.2, párrafo 4.º] Efecto de la declaración de concurso sobre el plazo voluntario de pago. -/
structure EfectoConcurso where
  /-- La deuda tiene la calificación de concursal conforme al texto refundido de la Ley Concursal. -/
  deudaConcursal : Bool
  /-- Efecto suspensivo que, en su caso, acuerde la legislación concursal para las demás deudas. -/
  suspendeLasNoConcursales : Bool := false
  deriving Repr

/-- [LGT 161.2, párrafo 4.º] La declaración de concurso no suspende el plazo voluntario de las deudas
concursales; sólo puede hacerlo respecto de las demás, si la legislación concursal lo prevé. -/
def EfectoConcurso.suspendeElPlazoVoluntario (e : EfectoConcurso) : Bool :=
  e.suspendeLasNoConcursales && !e.deudaConcursal

/-- [LGT 161.2, párrafo 4.º] Si la deuda es concursal, el concurso no suspende el plazo voluntario. -/
theorem concurso_no_suspende_el_plazo_de_las_deudas_concursales (e : EfectoConcurso)
    (h : e.deudaConcursal = true) : e.suspendeElPlazoVoluntario = false := by
  unfold EfectoConcurso.suspendeElPlazoVoluntario
  rw [h]
  cases e.suspendeLasNoConcursales <;> rfl

example : (EfectoConcurso.mk true false).suspendeElPlazoVoluntario = false := by decide
example : (EfectoConcurso.mk true true).suspendeElPlazoVoluntario = false := by decide
example : (EfectoConcurso.mk false true).suspendeElPlazoVoluntario = true := by decide

/-! ## Consecuencias del inicio del período ejecutivo (arts. 161.3 y 161.4) -/

/-- [LGT 161.3] Iniciado el período ejecutivo, la recaudación se efectúa por el procedimiento de
apremio sobre el patrimonio del obligado al pago. -/
def viaIniciadoElPeriodoEjecutivo : ViaRecaudacion :=
  .apremio

/-- [LGT 161.4] Cargas que genera el inicio del período ejecutivo: intereses de demora del art. 26,
recargos de los arts. 27 y 28 y, en su caso, costas del procedimiento de apremio. -/
structure CargasEjecutivas where
  /-- [LGT 26] Intereses de demora, que se devengan desde que finaliza el plazo de pago voluntario. -/
  interesesDeDemora : Centimos := 0
  /-- [LGT 27] [LGT 28] Recargos del período ejecutivo. -/
  recargosDelPeriodoEjecutivo : Centimos := 0
  /-- [LGT 161.4] Costas del procedimiento de apremio, en su caso. -/
  costasDelApremio : Centimos := 0
  deriving Repr

/-- [LGT 161.4] Total de las cargas del período ejecutivo: intereses, recargos y costas. -/
def CargasEjecutivas.total (c : CargasEjecutivas) : Centimos :=
  c.interesesDeDemora + c.recargosDelPeriodoEjecutivo + c.costasDelApremio

/-- [LGT 161.4] Cargas exigibles: los intereses de demora se devengan por el solo transcurso del plazo
voluntario sin ingreso ([LGT 26.2.a)]) y se exigen aunque el período ejecutivo no se haya iniciado;
sólo los recargos del período ejecutivo y las costas del apremio requieren su inicio. -/
def cargasExigibles (iniciadoElPeriodoEjecutivo : Bool) (c : CargasEjecutivas) : Centimos :=
  c.interesesDeDemora +
    (if iniciadoElPeriodoEjecutivo then c.recargosDelPeriodoEjecutivo + c.costasDelApremio else 0)

/-- [LGT 161.4] [LGT 26.2.a)] [LGT 26.3] [LGT 26.4, párrafo 2.º] Sin período ejecutivo subsisten los
intereses de demora: el interés se exige desde que finaliza el plazo de pago en período voluntario sin
que el ingreso se hubiera efectuado, se calcula sobre el importe no ingresado durante todo el tiempo de
retraso y no se excluye por el incumplimiento del plazo para resolver los aplazamientos y
fraccionamientos. La providencia de apremio y sus recargos son otra cosa que el interés ya devengado. -/
theorem sin_periodo_ejecutivo_subsisten_los_intereses_de_demora (c : CargasEjecutivas) :
    cargasExigibles false c = c.interesesDeDemora := by
  unfold cargasExigibles
  rw [ite_eq_right (by decide), Nat.add_zero]

/-- [LGT 161.4] Con el período ejecutivo iniciado se exige el total de las cargas. -/
theorem con_periodo_ejecutivo_se_exige_el_total (c : CargasEjecutivas) :
    cargasExigibles true c = c.total := by
  unfold cargasExigibles CargasEjecutivas.total
  rw [ite_eq_left (by decide), Nat.add_assoc]

/-- [LGT 161.4] Con el período ejecutivo iniciado, 1 € de intereses, 5 € de recargo y 0,60 € de costas
dan 6,60 € exigibles. -/
example : cargasExigibles true ⟨100, 500, 60⟩ = 660 := by decide
/-- [LGT 161.4] [LGT 26.2.a)] Sin período ejecutivo sólo se exigen los 100 céntimos de intereses: ni el
recargo de 500 ni las costas de 60. -/
example : cargasExigibles false ⟨100, 500, 60⟩ = 100 := by decide

/-- [LGT 161.3] La vía del período ejecutivo es el apremio. -/
theorem iniciado_el_ejecutivo_la_via_es_el_apremio :
    viaIniciadoElPeriodoEjecutivo.esApremio = true := rfl

/-! ## Facultades de la recaudación (art. 162) -/

/-- [LGT 162.1] Facultades de los funcionarios que desarrollan funciones de recaudación. -/
structure FacultadesRecaudacion where
  /-- Comprobar e investigar la existencia y situación de los bienes o derechos. -/
  comprobarEInvestigarBienes : Bool := true
  /-- Facultades del art. 142, con los requisitos allí establecidos. -/
  facultadesDelArt142 : Bool := true
  /-- Medidas cautelares en los términos del art. 146. -/
  medidasCautelaresDelArt146 : Bool := true
  /-- Requerir la relación de bienes y derechos del párrafo segundo. -/
  requerirRelacionDeBienes : Bool := true
  deriving Repr

/-- [LGT 162.1] El requerimiento de relación de bienes exige una relación en cuantía suficiente para
cubrir la deuda, con el criterio del art. 169.2. -/
def relacionDeBienesSuficiente (valorRelacionado deuda : Centimos) : Bool :=
  deuda ≤ valorRelacionado

/-- [LGT 162.2] La ejecución subsidiaria de las resoluciones o requerimientos incumplidos exige previo
apercibimiento. -/
def procedeEjecucionSubsidiaria (incumplimiento apercibimiento : Bool) : Bool :=
  incumplimiento && apercibimiento

/-- [LGT 162.2] Sin apercibimiento previo no hay ejecución subsidiaria, aunque haya incumplimiento. -/
theorem sin_apercibimiento_no_hay_ejecucion_subsidiaria :
    procedeEjecucionSubsidiaria true false = false := by decide
/-- [LGT 162.2] Con incumplimiento y apercibimiento procede la ejecución subsidiaria. -/
theorem con_apercibimiento_procede_la_ejecucion_subsidiaria :
    procedeEjecucionSubsidiaria true true = true := by decide
/-- [LGT 162.2] Sin incumplimiento no hay nada que ejecutar. -/
theorem sin_incumplimiento_no_hay_ejecucion_subsidiaria :
    procedeEjecucionSubsidiaria false true = false := by decide

/-- [LGT 162.1] Una relación que cubre la deuda es suficiente; una que no la cubre, no. -/
theorem la_relacion_ha_de_cubrir_la_deuda :
    relacionDeBienesSuficiente (euros 1000) (euros 1000) = true ∧
      relacionDeBienesSuficiente (euros 999) (euros 1000) = false := by
  refine ⟨by decide, by decide⟩

/-! ## Carácter del procedimiento de apremio (art. 163) -/

/-- [LGT 163.1] Órganos que pueden entender del procedimiento de apremio y resolver sus incidencias. -/
inductive OrganoApremio where
  | administracionTributaria
  | juez
  deriving Repr, DecidableEq

/-- [LGT 163.1] La competencia corresponde únicamente a la Administración tributaria. -/
def OrganoApremio.esCompetente : OrganoApremio → Bool
  | .administracionTributaria => true
  | .juez => false

/-- [LGT 163.1] El apremio es exclusivamente administrativo: ningún juez entiende de él ni resuelve
sus incidencias. -/
theorem el_apremio_es_exclusivamente_administrativo :
    OrganoApremio.administracionTributaria.esCompetente = true ∧
      OrganoApremio.juez.esCompetente = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 163.2] Causas que, pese a la regla general, permiten suspender el apremio por la iniciación
de otro procedimiento de ejecución. -/
inductive CausaSuspensionConcurrencia where
  | conflictoJurisdiccional
  | reglasDelArt164
  deriving Repr, DecidableEq

/-- [LGT 163.2] La iniciación de otro procedimiento de ejecución no suspende el apremio salvo en los
dos supuestos legales. -/
def suspendePorConcurrencia : Option CausaSuspensionConcurrencia → Bool
  | none => false
  | some _ => true

/-- [LGT 163.2] El procedimiento de apremio no es acumulable a los judiciales ni a otros
procedimientos de ejecución. -/
def acumulableAOtroProcedimiento : Bool :=
  false

/-- [LGT 163.2] La iniciación de otro procedimiento de ejecución, por sí sola, no suspende el apremio. -/
theorem otro_procedimiento_no_suspende_el_apremio : suspendePorConcurrencia none = false := by decide
/-- [LGT 163.2] El conflicto jurisdiccional sí lo suspende. -/
theorem el_conflicto_jurisdiccional_suspende :
    suspendePorConcurrencia (some .conflictoJurisdiccional) = true := by decide
/-- [LGT 163.2] Las reglas del art. 164 también. -/
theorem las_reglas_del_164_suspenden : suspendePorConcurrencia (some .reglasDelArt164) = true := by decide
/-- [LGT 163.2] El apremio no se acumula nunca a otro procedimiento de ejecución. -/
theorem el_apremio_no_se_acumula : acumulableAOtroProcedimiento = false := rfl

/-- [LGT 163.3] El procedimiento de apremio se inicia e impulsa de oficio en todos sus trámites y, una
vez iniciado, sólo se suspende en los casos y en la forma previstos en la normativa tributaria. -/
def seSuspendeEnLosCasosYFormaPrevistos (elCasoYLaFormaEstanPrevistos : Bool) : Bool :=
  elCasoYLaFormaEstanPrevistos

/-- [LGT 163.3] El apremio no se suspende fuera de los casos y la forma previstos en la normativa. -/
theorem el_apremio_solo_se_suspende_en_los_casos_previstos :
    seSuspendeEnLosCasosYFormaPrevistos false = false := by decide
/-- [LGT 163.3] Dentro de ellos, sí. -/
theorem el_apremio_se_suspende_en_los_casos_previstos :
    seSuspendeEnLosCasosYFormaPrevistos true = true := by decide

/-! ## Concurrencia de procedimientos (art. 164) -/

/-- [LGT 164.1] Clases de procedimiento que concurren con el de apremio. -/
inductive ClaseConcurrente where
  | singular
  | universal
  deriving Repr, DecidableEq

/-- [LGT 164.1] Concurrencia del procedimiento de apremio con otro procedimiento de ejecución. -/
structure Concurrencia where
  clase : ClaseConcurrente
  /-- Fecha de la diligencia de embargo del bien o derecho en el apremio. -/
  fechaEmbargoApremio : Dia
  /-- Fecha del embargo del mismo bien en el otro procedimiento singular. -/
  fechaEmbargoOtro : Dia := 0
  /-- Fecha de declaración del concurso, en los procedimientos universales. -/
  fechaDeclaracionDelConcurso : Dia := 0
  deriving Repr

/-- [LGT 164.1] El apremio es preferente si su embargo es el más antiguo frente a los procesos
singulares (regla 1.ª) y si es anterior a la declaración del concurso frente a los universales
(regla 2.ª). Se está a la fecha de la diligencia de embargo del bien o derecho. -/
def Concurrencia.apremioPreferente (k : Concurrencia) : Bool :=
  match k.clase with
  | .singular => decide (k.fechaEmbargoApremio < k.fechaEmbargoOtro)
  | .universal => decide (k.fechaEmbargoApremio < k.fechaDeclaracionDelConcurso)

/-- [LGT 164.1] Frente a un proceso singular, el apremio es preferente si su embargo es el más
antiguo. -/
example : Concurrencia.apremioPreferente { clase := .singular, fechaEmbargoApremio := 10, fechaEmbargoOtro := 20 } = true := by decide
/-- [LGT 164.1] Si el embargo del otro proceso es anterior, el apremio no es preferente. -/
example : Concurrencia.apremioPreferente { clase := .singular, fechaEmbargoApremio := 20, fechaEmbargoOtro := 10 } = false := by decide
/-- [LGT 164.1, regla 2.ª] Frente a un procedimiento universal, basta con que el embargo sea anterior
a la declaración del concurso. -/
example : Concurrencia.apremioPreferente { clase := .universal, fechaEmbargoApremio := 10, fechaDeclaracionDelConcurso := 11 } = true := by decide
/-- [LGT 164.1, regla 2.ª] Un embargo posterior a la declaración del concurso no es preferente. -/
example : Concurrencia.apremioPreferente { clase := .universal, fechaEmbargoApremio := 11, fechaDeclaracionDelConcurso := 10 } = false := by decide

/-- [LGT 164.1] Dos embargos del mismo día no hacen preferente al del apremio: la regla exige que sea
«el más antiguo». -/
theorem embargo_simultaneo_no_es_preferente :
    Concurrencia.apremioPreferente { clase := .singular, fechaEmbargoApremio := 10, fechaEmbargoOtro := 10 } = false := by decide

/-- [LGT 164.1, regla 2.ª] La fecha de declaración del concurso no influye frente a los procesos
singulares, que se resuelven sólo por la antigüedad del embargo. -/
theorem la_fecha_del_concurso_no_decide_frente_a_los_singulares
    (fechaEmbargo fechaOtro fechaConcurso : Dia) :
    Concurrencia.apremioPreferente
        { clase := .singular, fechaEmbargoApremio := fechaEmbargo, fechaEmbargoOtro := fechaOtro
          fechaDeclaracionDelConcurso := fechaConcurso } =
      decide (fechaEmbargo < fechaOtro) := by
  rfl

/-- [LGT 164.2] En el concurso de acreedores se dicta providencia de apremio y se devengan los
recargos del período ejecutivo si las condiciones se dieron antes de la declaración del concurso o si
se trata de créditos contra la masa. -/
def procedeApremioEnConcurso (condicionesAntesDelConcurso creditoContraLaMasa : Bool) : Bool :=
  condicionesAntesDelConcurso || creditoContraLaMasa

/-- [LGT 164.2] Un crédito contra la masa permite el apremio aunque las condiciones no se dieran antes
del concurso. -/
theorem el_credito_contra_la_masa_permite_el_apremio :
    procedeApremioEnConcurso false true = true := by decide
/-- [LGT 164.2] Sin condiciones previas ni crédito contra la masa no procede el apremio. -/
theorem sin_condiciones_previas_no_procede_el_apremio :
    procedeApremioEnConcurso false false = false := by decide

/-- [LGT 164.3] Deben colaborar con los órganos de recaudación los jueces y tribunales y los órganos
administrativos con competencia para tramitar procedimientos de ejecución. -/
def debeColaborar (tramitaProcedimientosDeEjecucion : Bool) : Bool :=
  tramitaProcedimientosDeEjecucion

/-- [LGT 164.4] El carácter privilegiado de los créditos tributarios otorga a la Hacienda Pública el
derecho de abstención en los procesos concursales. -/
def derechoDeAbstencion (caracterPrivilegiado : Bool) : Bool :=
  caracterPrivilegiado

/-- [LGT 164.4] Las condiciones singulares de pago no pueden ser más favorables para el deudor que las
del convenio o acuerdo que ponga fin al proceso judicial. -/
def condicionesSingularesAdmisibles (importeSingular importeConvenio : Centimos) : Bool :=
  importeConvenio ≤ importeSingular

/-- [LGT 164.4] Una condición singular que rebaja lo que el deudor pagaría con el convenio es más
favorable y no es admisible. -/
theorem condiciones_mas_favorables_no_admisibles :
    condicionesSingularesAdmisibles (euros 900) (euros 1000) = false := by decide
/-- [LGT 164.4] Una condición igual o más gravosa sí es admisible. -/
theorem condiciones_iguales_o_mas_gravosas_admisibles :
    condicionesSingularesAdmisibles (euros 1000) (euros 1000) = true := by decide

/-! ## Suspensión del procedimiento de apremio (art. 165) -/

/-- [LGT 165.1] [LGT 165.2] [LGT 165.4] [LGT 165.5] Formas de suspensión del procedimiento de
apremio, incluida la tercería de mejor derecho, que no llega a suspenderlo (art. 165.5). -/
inductive FormaSuspension where
  | recursosYReclamaciones
  | automatica
  | terceriaDeDominio
  | terceriaDeMejorDerecho
  deriving Repr, DecidableEq

/-- [LGT 165.1] [LGT 165.2] ¿Exige garantía la suspensión? El art. 165.2 exime expresamente de
prestarla para la suspensión automática; para la de los recursos y reclamaciones el artículo se remite a
la forma y a los requisitos de su normativa, que este módulo no fija y por eso devuelve `none`. -/
def FormaSuspension.exigeGarantia : FormaSuspension → Option Bool
  | .recursosYReclamaciones => none
  | .automatica => some false
  | .terceriaDeDominio => none
  | .terceriaDeMejorDerecho => none

/-- [LGT 165.2] Supuestos que suspenden de forma automática el procedimiento de apremio. -/
inductive MotivoSuspensionAutomatica where
  | errorMaterial
  | errorAritmetico
  | errorDeHecho
  | ingreso
  | condonacion
  | compensacion
  | aplazamiento
  | suspension
  | prescripcion
  deriving Repr, DecidableEq

/-- [LGT 165.2] ¿Es el supuesto un error en la determinación de la deuda? -/
def MotivoSuspensionAutomatica.esErrorEnLaDeterminacion : MotivoSuspensionAutomatica → Bool
  | .errorMaterial => true
  | .errorAritmetico => true
  | .errorDeHecho => true
  | .ingreso => false
  | .condonacion => false
  | .compensacion => false
  | .aplazamiento => false
  | .suspension => false
  | .prescripcion => false

/-- [LGT 165.2] ¿Es el supuesto una causa de extinción o de suspensión de la deuda ya acordada? -/
def MotivoSuspensionAutomatica.esCausaDeExtincionOSuspension : MotivoSuspensionAutomatica → Bool
  | .ingreso => true
  | .condonacion => true
  | .compensacion => true
  | .aplazamiento => true
  | .suspension => true
  | .prescripcion => false
  | .errorMaterial => false
  | .errorAritmetico => false
  | .errorDeHecho => false

/-- [LGT 165.2] Cada uno de los nueve supuestos es un error en la determinación, una causa de extinción
o suspensión ya acordada, o la prescripción del derecho a exigir el pago. -/
theorem los_nueve_supuestos_son_error_extincion_o_prescripcion (m : MotivoSuspensionAutomatica) :
    m.esErrorEnLaDeterminacion = true ∨ m.esCausaDeExtincionOSuspension = true ∨ m = .prescripcion := by
  cases m <;> decide

/-- [LGT 165.2] La suspensión automática exige que el interesado demuestre el supuesto y opera sin
necesidad de prestar garantía. -/
def suspensionAutomatica (demostrado : Bool) (_m : MotivoSuspensionAutomatica) : Bool :=
  demostrado

/-- [LGT 165.2] Basta con demostrar el supuesto: no se añade ninguna garantía. -/
theorem la_suspension_automatica_no_exige_garantia :
    FormaSuspension.automatica.exigeGarantia = some false ∧
      suspensionAutomatica true .prescripcion = true := by
  refine ⟨rfl, rfl⟩

/-- [LGT 165.1] La suspensión por recursos y reclamaciones no fija aquí sus requisitos: se remite a la
normativa de los recursos y reclamaciones económico-administrativas. -/
theorem la_suspension_por_recursos_se_remite_a_su_normativa :
    FormaSuspension.recursosYReclamaciones.exigeGarantia = none := rfl

/-- [LGT 165.2] Sin demostrar el supuesto no hay suspensión automática. -/
theorem sin_demostracion_no_hay_suspension_automatica (m : MotivoSuspensionAutomatica) :
    suspensionAutomatica false m = false := by
  cases m <;> rfl

/-- [LGT 165.3] [LGT 165.4] [LGT 165.5] Clases de tercería. -/
inductive Terceria where
  | dominio
  | mejorDerecho
  deriving Repr, DecidableEq

/-- [LGT 165.3] Pretensiones del tercero que dan lugar a tercería. -/
inductive PretensionTercero where
  | dominioOTitularidad
  | reintegroConPreferencia
  | otraPretension
  deriving Repr, DecidableEq

/-- [LGT 165.3] La tercería de dominio la formula quien entiende que le pertenece el dominio o la
titularidad de los bienes; la de mejor derecho, quien considera que tiene derecho a ser reintegrado de
su crédito con preferencia a la Hacienda Pública. Otra pretensión no da lugar a tercería. -/
def PretensionTercero.terceria : PretensionTercero → Option Terceria
  | .dominioOTitularidad => some .dominio
  | .reintegroConPreferencia => some .mejorDerecho
  | .otraPretension => none

/-- [LGT 165.4] La tercería de dominio suspende el apremio respecto de los bienes y derechos
controvertidos, una vez adoptadas las medidas de aseguramiento que procedan. -/
def suspendeApremioLaTerceria (t : Terceria) (medidasDeAseguramiento : Bool) : Bool :=
  match t with
  | .dominio => medidasDeAseguramiento
  | .mejorDerecho => false

/-- [LGT 165.5] La tercería de mejor derecho no suspende el procedimiento, que prosigue hasta la
realización de los bienes, y el producto se consigna en depósito a resultas de su resolución. -/
def consignaElProductoEnDeposito : Terceria → Bool
  | .dominio => false
  | .mejorDerecho => true

/-- [LGT 165.3] Una pretensión distinta del dominio o del mejor derecho no da lugar a tercería. -/
theorem otra_pretension_no_es_terceria : PretensionTercero.otraPretension.terceria = none := rfl
/-- [LGT 165.3] El dominio da lugar a tercería de dominio y el mejor derecho a la de mejor derecho. -/
theorem cada_pretension_tiene_su_terceria :
    PretensionTercero.dominioOTitularidad.terceria = some .dominio ∧
      PretensionTercero.reintegroConPreferencia.terceria = some .mejorDerecho := by
  refine ⟨rfl, rfl⟩

/-- [LGT 165.4] La tercería de dominio suspende el apremio sobre los bienes controvertidos. -/
example : suspendeApremioLaTerceria .dominio true = true := by decide
/-- [LGT 165.4] Sin medidas de aseguramiento, la tercería de dominio no suspende. -/
example : suspendeApremioLaTerceria .dominio false = false := by decide
/-- [LGT 165.5] La tercería de mejor derecho nunca suspende el procedimiento. -/
theorem la_terceria_de_mejor_derecho_no_suspende (m : Bool) :
    suspendeApremioLaTerceria .mejorDerecho m = false := by
  cases m <;> rfl

/-- [LGT 165.5] Sólo la tercería de mejor derecho consigna el producto en depósito. -/
theorem solo_la_terceria_de_mejor_derecho_consigna :
    consignaElProductoEnDeposito .mejorDerecho = true ∧
      consignaElProductoEnDeposito .dominio = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 165.3] La tercería da lugar a la suspensión automática sin garantía, pero puede no
suspender: no toda tercería paraliza el procedimiento. -/
theorem la_terceria_no_siempre_suspende :
    suspendeApremioLaTerceria .mejorDerecho true = false := by decide

/-! ## Conservación de actuaciones (art. 166) -/

/-- [LGT 166.1] Se conservan las actuaciones no afectadas por la causa de la nulidad. -/
def seConservaTrasLaNulidad (afectadaPorLaCausaDeNulidad : Bool) : Bool :=
  !afectadaPorLaCausaDeNulidad

/-- [LGT 166.1] Una actuación afectada por la nulidad no se conserva; una no afectada, sí. -/
theorem se_conserva_lo_no_afectado :
    seConservaTrasLaNulidad false = true ∧ seConservaTrasLaNulidad true = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 166.2] Efecto de la anulación de un componente de la deuda sobre las actuaciones relativas a
los componentes no anulados. -/
inductive EfectoAnulacion where
  /-- Las actuaciones conservan su validez. -/
  | conserva
  /-- El precepto no regula el supuesto. -/
  | noRegulado
  deriving Repr, DecidableEq

/-- [LGT 166.2] La anulación de los recargos u otros componentes de la deuda distintos de la cuota o
de las sanciones no afecta a la validez de las actuaciones respecto de los componentes no anulados. El
precepto no regula la anulación de la cuota o de una sanción. -/
def efectoDeLaAnulacion (elComponenteAnuladoEsCuotaOSancion : Bool) : EfectoAnulacion :=
  if elComponenteAnuladoEsCuotaOSancion then .noRegulado else .conserva

/-- [LGT 166.2] Anular un recargo conserva la validez de las actuaciones sobre los demás componentes. -/
theorem anular_un_recargo_conserva_las_actuaciones :
    efectoDeLaAnulacion false = .conserva := by
  unfold efectoDeLaAnulacion
  rw [ite_eq_right (by decide)]
/-- [LGT 166.2] La anulación de la cuota o de una sanción no está regulada en el apartado 2. -/
theorem anular_la_cuota_no_esta_regulado :
    efectoDeLaAnulacion true = .noRegulado := by
  unfold efectoDeLaAnulacion
  rw [ite_eq_left (by decide)]

/-! ## Iniciación del procedimiento de apremio (art. 167) -/

/-- [LGT 167.1] Contenido de la providencia de apremio y requisito de notificación. -/
structure ProvidenciaApremio where
  /-- [LGT 167.1] Identificación de la deuda pendiente. -/
  deudaPendienteIdentificada : Bool := true
  /-- [LGT 167.1] Liquidación de los recargos del art. 28. -/
  recargosDelArt28Liquidados : Bool := true
  /-- [LGT 167.1] Requerimiento para que se efectúe el pago. -/
  requerimientoDePago : Bool := true
  /-- [LGT 167.1] Notificación al obligado tributario. -/
  notificada : Bool := true
  /-- [LGT 167.4] Advertencia de que se procederá al embargo si no se paga. -/
  advierteElEmbargo : Bool := true
  deriving Repr

/-- [LGT 167.1] [LGT 167.4] La providencia es válida si identifica la deuda, liquida los recargos,
requiere el pago, se notifica y advierte del embargo. -/
def ProvidenciaApremio.completa (p : ProvidenciaApremio) : Prop :=
  p.deudaPendienteIdentificada = true ∧ p.recargosDelArt28Liquidados = true ∧
    p.requerimientoDePago = true ∧ p.notificada = true ∧ p.advierteElEmbargo = true

instance (p : ProvidenciaApremio) : Decidable p.completa := by
  unfold ProvidenciaApremio.completa
  infer_instance

example : ({} : ProvidenciaApremio).completa := by decide
example : ¬ ({ notificada := false } : ProvidenciaApremio).completa := by decide
example : ¬ ({ advierteElEmbargo := false } : ProvidenciaApremio).completa := by decide

/-- [LGT 167.2] [LGT 177 nonies.2] Títulos con fuerza ejecutiva para proceder contra los bienes y
derechos de los obligados. -/
inductive TituloEjecutivo where
  | sentenciaJudicial
  | providenciaDeApremio
  | instrumentoDeEjecucion
  deriving Repr, DecidableEq

/-- [LGT 167.2] La providencia de apremio es título suficiente y tiene la misma fuerza ejecutiva que la
sentencia judicial; [LGT 177 nonies.2] el instrumento de ejecución se asimila a ella. -/
def TituloEjecutivo.fuerzaDeSentencia : TituloEjecutivo → Bool
  | .sentenciaJudicial => true
  | .providenciaDeApremio => true
  | .instrumentoDeEjecucion => true

/-- [LGT 167.2] La providencia de apremio tiene la misma fuerza ejecutiva que la sentencia judicial. -/
theorem la_providencia_tiene_fuerza_de_sentencia :
    TituloEjecutivo.providenciaDeApremio.fuerzaDeSentencia =
      TituloEjecutivo.sentenciaJudicial.fuerzaDeSentencia := by
  rfl

/-- Motivos de oposición de los arts. 167.3 (providencia de apremio) y 170.3 (diligencia de embargo).
Los dos catálogos no coinciden, y por eso se enumera aquí el conjunto de todos ellos. -/
inductive MotivoOposicion where
  /-- [LGT 167.3.a)] [LGT 170.3.a)] Extinción total de la deuda. -/
  | extincionTotalDeLaDeuda
  /-- [LGT 170.3.a)] Extinción parcial de la deuda, que el art. 167.3.a) no admite contra la providencia
  de apremio porque exige que la extinción sea «total».

  Interpretación: la extinción parcial no opone la diligencia de embargo por la deuda que subsiste, sino
  sólo en cuanto el embargo exceda de ella.
  Caso: deuda de 10.000 € embargada y 4.000 € extinguidos por compensación: la diligencia se opone por
  esos 4.000 € y no alcanza a los 6.000 € que restan.
  Fuente: art. 170.3.a) LGT (BOE-A-2003-23186): «Extinción de la deuda o prescripción del derecho a
  exigir el pago», frente al art. 167.3.a): «Extinción total de la deuda o prescripción del derecho a
  exigir el pago». -/
  | extincionParcialDeLaDeuda
  /-- [LGT 167.3.a)] [LGT 170.3.a)] Prescripción del derecho a exigir el pago. -/
  | prescripcionDelDerecho
  /-- [LGT 167.3.b)] Solicitud de aplazamiento, fraccionamiento o compensación en período voluntario. -/
  | solicitudEnPeriodoVoluntario
  /-- [LGT 167.3.b)] [LGT 170.3.d)] Otras causas de suspensión del procedimiento de recaudación. -/
  | causasDeSuspension
  /-- [LGT 167.3.c)] Falta de notificación de la liquidación. -/
  | faltaDeNotificacionDeLaLiquidacion
  /-- [LGT 167.3.d)] Anulación de la liquidación. -/
  | anulacionDeLaLiquidacion
  /-- [LGT 167.3.e)] Error u omisión que impida identificar al deudor o la deuda apremiada. -/
  | errorDeIdentificacion
  /-- [LGT 170.3.b)] Falta de notificación de la providencia de apremio. -/
  | faltaDeNotificacionDeLaProvidencia
  /-- [LGT 170.3.c)] Incumplimiento de las normas reguladoras del embargo de esta ley. -/
  | incumplimientoDeLasNormasDeEmbargo
  deriving Repr, DecidableEq

/-- [LGT 167.3] Sólo son admisibles contra la providencia de apremio los motivos de sus cinco letras:
a) la extinción total de la deuda o la prescripción del derecho a exigir el pago, b) la solicitud en
período voluntario y las demás causas de suspensión del procedimiento de recaudación, c) la falta de
notificación de la liquidación, d) su anulación y e) el error u omisión que impida identificar al deudor
o la deuda apremiada. Son, por tanto, cinco letras y siete motivos. -/
def MotivoOposicion.admisibleContraLaProvidencia : MotivoOposicion → Bool
  | .extincionTotalDeLaDeuda => true
  | .extincionParcialDeLaDeuda => false
  | .prescripcionDelDerecho => true
  | .solicitudEnPeriodoVoluntario => true
  | .causasDeSuspension => true
  | .faltaDeNotificacionDeLaLiquidacion => true
  | .anulacionDeLaLiquidacion => true
  | .errorDeIdentificacion => true
  | .faltaDeNotificacionDeLaProvidencia => false
  | .incumplimientoDeLasNormasDeEmbargo => false

/-- [LGT 167.3.a)] La extinción total de la deuda es motivo de oposición contra la providencia. -/
example : MotivoOposicion.extincionTotalDeLaDeuda.admisibleContraLaProvidencia = true := by decide
/-- [LGT 167.3.a)] La extinción parcial no lo es: la letra a) del art. 167.3 exige que la extinción sea
«total» (frente a la letra a) del art. 170.3, que no lo exige). -/
example : MotivoOposicion.extincionParcialDeLaDeuda.admisibleContraLaProvidencia = false := by decide
/-- [LGT 167.3] La falta de notificación de la providencia no es motivo contra la propia providencia:
lo es contra la diligencia de embargo ([LGT 170.3.b)]). -/
example : MotivoOposicion.faltaDeNotificacionDeLaProvidencia.admisibleContraLaProvidencia = false := by
  decide
/-- [LGT 167.3] El incumplimiento de las normas del embargo no está en el catálogo del art. 167.3. -/
example : MotivoOposicion.incumplimientoDeLasNormasDeEmbargo.admisibleContraLaProvidencia = false := by
  decide

/-- [LGT 167.3] Las cinco letras del art. 167.3 se despliegan en siete motivos, que son exactamente los
admisibles contra la providencia de apremio. -/
theorem el_catalogo_del_167_3_tiene_siete_motivos :
    [MotivoOposicion.extincionTotalDeLaDeuda, MotivoOposicion.prescripcionDelDerecho,
      MotivoOposicion.solicitudEnPeriodoVoluntario, MotivoOposicion.causasDeSuspension,
      MotivoOposicion.faltaDeNotificacionDeLaLiquidacion, MotivoOposicion.anulacionDeLaLiquidacion,
      MotivoOposicion.errorDeIdentificacion].all
        (fun m => m.admisibleContraLaProvidencia) = true := by
  decide

/-- [LGT 167.3] Un motivo que no está en el catálogo no es admisible contra la providencia: la lista es
cerrada («sólo serán admisibles los siguientes motivos de oposición»). -/
theorem el_catalogo_del_167_3_es_cerrado : MotivoOposicion.faltaDeNotificacionDeLaProvidencia.admisibleContraLaProvidencia = false ∧
    MotivoOposicion.incumplimientoDeLasNormasDeEmbargo.admisibleContraLaProvidencia = false := by
  refine ⟨rfl, rfl⟩

/-! ## Ejecución de garantías (art. 168) -/

/-- [LGT 168] Objeto sobre el que se ejecuta cuando la deuda está garantizada. -/
inductive ObjetoEjecucion where
  | garantia
  | otrosBienes
  deriving Repr, DecidableEq

/-- [LGT 168] Si la deuda está garantizada se ejecuta primero la garantía; sólo se acude al embargo y
enajenación de otros bienes si la garantía no es proporcionada a la deuda garantizada o si el obligado
lo solicita señalando bienes suficientes. -/
def objetoDeLaEjecucion (deudaGarantizada garantiaNoProporcionada loSolicitaElObligado : Bool) :
    ObjetoEjecucion :=
  if deudaGarantizada && !(garantiaNoProporcionada || loSolicitaElObligado) then .garantia
  else .otrosBienes

/-- [LGT 168] Con garantía proporcionada y sin solicitud del obligado se ejecuta primero la garantía. -/
theorem se_ejecuta_primero_la_garantia :
    objetoDeLaEjecucion true false false = .garantia := by
  unfold objetoDeLaEjecucion
  rw [ite_eq_left (by decide)]

/-- [LGT 168] Si la garantía no es proporcionada, se puede acudir antes a otros bienes. -/
theorem garantia_desproporcionada_permite_otros_bienes :
    objetoDeLaEjecucion true true false = .otrosBienes := by
  unfold objetoDeLaEjecucion
  rw [ite_eq_right (by decide)]

/-- [LGT 168] Si el obligado lo solicita señalando bienes suficientes, también. -/
theorem solicitud_del_obligado_permite_otros_bienes :
    objetoDeLaEjecucion true false true = .otrosBienes := by
  unfold objetoDeLaEjecucion
  rw [ite_eq_right (by decide)]

/-- [LGT 168] Sin garantía no hay nada que ejecutar en primer lugar. -/
theorem sin_garantia_no_se_ejecuta_garantia :
    objetoDeLaEjecucion false false false = .otrosBienes := by decide

/-- [LGT 168] La garantía prestada queda sin efecto en la parte asegurada por los embargos. -/
def garantiaSubsistente (importeGarantia importeEmbargado : Centimos) : Centimos :=
  importeGarantia - minCentimos importeGarantia importeEmbargado

/-- [LGT 168] Si lo embargado cubre la garantía, ésta queda sin efecto. -/
theorem la_garantia_queda_sin_efecto_si_lo_embargado_la_cubre :
    garantiaSubsistente (euros 500) (euros 500) = 0 := by decide
/-- [LGT 168] Si lo embargado es menor, la garantía subsiste por la diferencia. -/
theorem la_garantia_subsiste_por_la_diferencia :
    garantiaSubsistente (euros 500) (euros 200) = euros 300 := by decide

/-! ## Práctica del embargo de bienes y derechos (art. 169) -/

/-- [LGT 169.1] Importes que el embargo ha de cubrir, con respeto al principio de proporcionalidad. -/
structure CoberturaEmbargo where
  /-- [LGT 169.1.a)] Importe de la deuda no ingresada. -/
  deudaNoIngresada : Centimos := 0
  /-- [LGT 169.1.b)] Intereses devengados o que se devenguen hasta el ingreso en el Tesoro. -/
  intereses : Centimos := 0
  /-- [LGT 169.1.c)] Recargos del período ejecutivo. -/
  recargos : Centimos := 0
  /-- [LGT 169.1.d)] Costas del procedimiento de apremio. -/
  costas : Centimos := 0
  deriving Repr

/-- [LGT 169.1] Total que el embargo debe cubrir. -/
def CoberturaEmbargo.total (c : CoberturaEmbargo) : Centimos :=
  c.deudaNoIngresada + c.intereses + c.recargos + c.costas

/-- [LGT 169.1] Se embarga en cuantía suficiente para cubrir el total, sin exceder del valor del bien. -/
def cuantiaDelEmbargo (c : CoberturaEmbargo) (valorDelBien : Centimos) : Centimos :=
  minCentimos valorDelBien c.total

/-- [LGT 169.1] El embargo no excede de lo que ha de cubrir. -/
theorem el_embargo_no_excede_de_la_deuda (c : CoberturaEmbargo) (valorDelBien : Centimos) :
    cuantiaDelEmbargo c valorDelBien ≤ c.total :=
  minCentimos_le_derecha valorDelBien c.total

/-- [LGT 169.1] Ni del valor del bien sobre el que se practica. -/
theorem el_embargo_no_excede_del_valor_del_bien (c : CoberturaEmbargo) (valorDelBien : Centimos) :
    cuantiaDelEmbargo c valorDelBien ≤ valorDelBien :=
  minCentimos_le_izquierda valorDelBien c.total

/-- [LGT 169.1] Caso concreto: deuda de 1.000 €, 100 € de intereses, 200 € de recargos y 60 € de costas. -/
theorem la_cuantia_del_embargo_cubre_los_cuatro_conceptos :
    (CoberturaEmbargo.mk (euros 1000) (euros 100) (euros 200) (euros 60)).total = euros 1360 := by
  decide

/-- [LGT 169.2] Clases de bienes en el orden legal de embargo. -/
inductive ClaseBien where
  /-- [LGT 169.2.a)] Dinero efectivo o en cuentas abiertas en entidades de crédito. -/
  | dinero
  /-- [LGT 169.2.b)] Créditos, efectos, valores y derechos realizables en el acto o a corto plazo. -/
  | creditosCortoPlazo
  /-- [LGT 169.2.c)] Sueldos, salarios y pensiones. -/
  | sueldosSalariosPensiones
  /-- [LGT 169.2.d)] Bienes inmuebles. -/
  | inmuebles
  /-- [LGT 169.2.e)] Intereses, rentas y frutos de toda especie. -/
  | interesesRentasFrutos
  /-- [LGT 169.2.f)] Establecimientos mercantiles o industriales. -/
  | establecimientosMercantiles
  /-- [LGT 169.2.g)] Metales preciosos, piedras finas, joyería, orfebrería y antigüedades. -/
  | metalesPreciosos
  /-- [LGT 169.2.h)] Bienes muebles y semovientes. -/
  | bienesMuebles
  /-- [LGT 169.2.i)] Créditos, efectos, valores y derechos realizables a largo plazo. -/
  | creditosLargoPlazo
  deriving Repr, DecidableEq

/-- [LGT 169.2] Posición de cada clase en el orden legal, de 1 a 9. -/
def ClaseBien.orden : ClaseBien → Nat
  | .dinero => 1
  | .creditosCortoPlazo => 2
  | .sueldosSalariosPensiones => 3
  | .inmuebles => 4
  | .interesesRentasFrutos => 5
  | .establecimientosMercantiles => 6
  | .metalesPreciosos => 7
  | .bienesMuebles => 8
  | .creditosLargoPlazo => 9

/-- [LGT 169.2] Cada clase ocupa una posición entre la primera y la novena. -/
theorem el_orden_legal_va_de_uno_a_nueve (c : ClaseBien) : 0 < c.orden ∧ c.orden ≤ 9 := by
  cases c <;> decide

/-- [LGT 169.2] El orden legal no repite posiciones: dos clases con la misma son la misma clase. -/
theorem el_orden_legal_no_se_repite (a b : ClaseBien) (h : a.orden = b.orden) : a = b := by
  cases a <;> cases b <;> first | rfl | exact absurd h (by decide)

/-- [LGT 169.2] Orden de embargo aplicable: el de la mayor facilidad de enajenación y la menor
onerosidad de ésta para el obligado, o el orden legal de las letras a) a i). -/
inductive OrdenDeEmbargo where
  /-- El de la mayor facilidad de enajenación y menor onerosidad de ésta para el obligado. -/
  | porFacilidadYMenorOnerosidad
  /-- El orden legal de las letras a) a i). -/
  | elOrdenLegal
  deriving Repr, DecidableEq

/-- [LGT 169.2] Con los criterios de facilidad y onerosidad aplicables rige ése; el orden legal sólo
entra cuando son de imposible o muy difícil aplicación, salvo que el criterio `ordenLegalSubsidiario`
adopte la otra lectura. -/
def ordenDeEmbargoAplicable (c : Criterios) (criteriosDeImposibleOMuyDificilAplicacion : Bool) :
    OrdenDeEmbargo :=
  if criteriosDeImposibleOMuyDificilAplicacion || !c.ordenLegalSubsidiario then .elOrdenLegal
  else .porFacilidadYMenorOnerosidad

/-- [LGT 169.2] Si los criterios de facilidad y onerosidad son de imposible o muy difícil aplicación,
rige el orden legal de las letras a) a i). -/
theorem con_criterios_inviables_rige_el_orden_legal :
    ordenDeEmbargoAplicable {} true = .elOrdenLegal := by decide
/-- [LGT 169.2] Con los criterios aplicables rige la facilidad de enajenación. -/
theorem con_criterios_viables_rige_la_facilidad :
    ordenDeEmbargoAplicable {} false = .porFacilidadYMenorOnerosidad := by decide
/-- [LGT 169.2] Con la otra lectura del criterio, la Administración puede acudir directamente al orden
legal aunque los criterios de facilidad y onerosidad sean aplicables. -/
theorem el_orden_legal_puede_ser_directo_con_la_otra_lectura :
    ordenDeEmbargoAplicable { ordenLegalSubsidiario := false } false = .elOrdenLegal := by decide
/-- [LGT 169.2] Las dos lecturas discrepan en el mismo supuesto de hecho. -/
theorem las_dos_lecturas_del_orden_discrepan :
    ordenDeEmbargoAplicable {} false ≠
      ordenDeEmbargoAplicable { ordenLegalSubsidiario := false } false := by decide

/-- [LGT 169.2] [LGT 169.4] Bien embargable con los datos que deciden su prelación. -/
structure BienEmbargable where
  clase : ClaseBien
  /-- Valor del bien o derecho. -/
  valor : Centimos := 0
  /-- Su traba exige la entrada en el domicilio del obligado tributario. -/
  exigeEntradaEnElDomicilio : Bool := false
  /-- El obligado lo señala y garantiza el cobro con la misma eficacia y prontitud. -/
  senaladoPorElObligado : Bool := false
  /-- Su traba causa perjuicio a terceros. -/
  perjudicaATerceros : Bool := false
  deriving Repr

/-- [LGT 169.2] [LGT 169.4] Orden entre dos bienes: primero los que no exigen entrada en el domicilio
y, dentro de cada grupo, el orden legal de las clases. -/
def embargaAntes (a b : BienEmbargable) : Bool :=
  if a.exigeEntradaEnElDomicilio != b.exigeEntradaEnElDomicilio then !a.exigeEntradaEnElDomicilio
  else decide (a.clase.orden < b.clase.orden)

/-- [LGT 169.2.a)] y d)] El dinero se embarga antes que los inmuebles. -/
theorem el_dinero_antes_que_los_inmuebles :
    embargaAntes { clase := .dinero } { clase := .inmuebles } = true := by decide
/-- [LGT 169.2.b)] y i)] Los créditos a corto plazo van antes que los de largo plazo. -/
theorem los_creditos_cortos_antes_que_los_largos :
    embargaAntes { clase := .creditosCortoPlazo } { clase := .creditosLargoPlazo } = true := by decide
/-- [LGT 169.2.c)] Los sueldos van antes que los inmuebles. -/
theorem los_sueldos_antes_que_los_inmuebles :
    embargaAntes { clase := .sueldosSalariosPensiones } { clase := .inmuebles } = true := by decide
/-- [LGT 169.2.i)] Los créditos a largo plazo son la última clase. -/
theorem los_creditos_largos_son_los_ultimos :
    embargaAntes { clase := .bienesMuebles } { clase := .creditosLargoPlazo } = true := by decide

/-- [LGT 169.4] Los bienes cuya traba exige entrar en el domicilio se embargan en último lugar, sea cual
sea su clase: el dinero en casa del obligado va después de los créditos a largo plazo. -/
theorem la_entrada_en_el_domicilio_va_en_ultimo_lugar :
    embargaAntes { clase := .creditosLargoPlazo }
      { clase := .dinero, exigeEntradaEnElDomicilio := true } = true := by decide

/-- [LGT 169.4] Entre dos bienes que exigen entrada en el domicilio vuelve a regir el orden legal. -/
theorem entre_dos_con_entrada_en_el_domicilio_rige_el_orden_legal :
    embargaAntes { clase := .dinero, exigeEntradaEnElDomicilio := true }
      { clase := .inmuebles, exigeEntradaEnElDomicilio := true } = true := by decide

/-- [LGT 169.3] Un crédito, efecto, valor o derecho es realizable a corto plazo cuando puede realizarse
en un plazo no superior a seis meses; los demás, a largo plazo. -/
def esRealizableACortoPlazo (meses : Nat) : Bool :=
  meses ≤ 6

/-- [LGT 169.3] Seis meses es corto plazo y siete ya es largo plazo. -/
theorem seis_meses_es_corto_plazo_y_siete_largo :
    esRealizableACortoPlazo 6 = true ∧ esRealizableACortoPlazo 7 = false := by
  refine ⟨by decide, by decide⟩

/-- [LGT 169.3] Clase del crédito según su plazo de realización. -/
def clasePorPlazo (meses : Nat) : ClaseBien :=
  if esRealizableACortoPlazo meses then .creditosCortoPlazo else .creditosLargoPlazo

/-- [LGT 169.3] El plazo decide la clase: seis meses se embarga antes que los inmuebles y siete meses
después de los muebles. -/
theorem el_plazo_decide_la_clase_del_credito :
    embargaAntes { clase := clasePorPlazo 6 } { clase := .inmuebles } = true ∧
      embargaAntes { clase := .bienesMuebles } { clase := clasePorPlazo 7 } = true := by
  refine ⟨by decide, by decide⟩

/-- [LGT 169.4] Se embargan sucesivamente los bienes conocidos hasta que se presuma cubierta la deuda:
`none` cuando ya está cubierta y, si no, lo que falta por cubrir. -/
def embargoSucesivo (totalEmbargado valorDelSiguiente deuda : Centimos) : Option Centimos :=
  if deuda ≤ totalEmbargado then none
  else some (minCentimos valorDelSiguiente (deuda - totalEmbargado))

/-- [LGT 169.4] Con la deuda ya cubierta no se embargan más bienes. -/
theorem el_embargo_cesa_cuando_la_deuda_esta_cubierta (valorDelSiguiente deuda : Centimos) :
    embargoSucesivo deuda valorDelSiguiente deuda = none := by
  unfold embargoSucesivo
  rw [ite_eq_left (Nat.le_refl deuda)]

/-- [LGT 169.4] Si aún no está cubierta, se embarga lo que falta, sin exceder del valor del bien. -/
theorem se_embarga_lo_que_falta (totalEmbargado valorDelSiguiente deuda : Centimos)
    (h : ¬ deuda ≤ totalEmbargado) :
    embargoSucesivo totalEmbargado valorDelSiguiente deuda =
      some (minCentimos valorDelSiguiente (deuda - totalEmbargado)) := by
  unfold embargoSucesivo
  rw [ite_eq_right h]

/-- [LGT 169.4] A solicitud del obligado se puede alterar el orden si los bienes que señala garantizan el
cobro con la misma eficacia y prontitud y no se causa perjuicio a terceros. -/
def procedeAlterarElOrden (b : BienEmbargable) : Bool :=
  b.senaladoPorElObligado && !b.perjudicaATerceros

/-- [LGT 169.4] Sin solicitud del obligado no se altera el orden legal. -/
theorem sin_solicitud_no_se_altera_el_orden :
    procedeAlterarElOrden { clase := .inmuebles } = false := by decide
/-- [LGT 169.4] Con la solicitud del obligado sí se altera. -/
theorem la_solicitud_del_obligado_altera_el_orden :
    procedeAlterarElOrden { clase := .inmuebles, senaladoPorElObligado := true } = true := by decide
/-- [LGT 169.4] Pero no si se causa perjuicio a terceros. -/
theorem la_solicitud_no_altera_el_orden_si_perjudica_a_terceros :
    procedeAlterarElOrden
      { clase := .inmuebles, senaladoPorElObligado := true, perjudicaATerceros := true } = false := by
  decide

/-- [LGT 169.5] No se embargan los bienes declarados inembargables por las leyes ni aquellos cuyo coste
de realización se presuma superior al importe que normalmente podría obtenerse. -/
def esEmbargable (declaradoInembargable costeSuperiorAlImporteObtenible : Bool) : Bool :=
  !(declaradoInembargable || costeSuperiorAlImporteObtenible)

/-- [LGT 169.5] Un bien declarado inembargable no se embarga. -/
theorem un_bien_inembargable_no_se_embarga : esEmbargable true false = false := by decide
/-- [LGT 169.5] Tampoco uno cuyo coste de realización exceda del importe obtenible. -/
theorem un_bien_cuyo_coste_excede_no_se_embarga : esEmbargable false true = false := by decide
/-- [LGT 169.5] Los demás sí se embargan. -/
theorem un_bien_ordinario_se_embarga : esEmbargable false false = true := by decide

/-! ## Diligencia de embargo y anotación preventiva (art. 170) -/

/-- [LGT 170.1] Destinatarios de la notificación de la diligencia, efectuado el embargo: el obligado
tributario y, en su caso, el tercero titular, poseedor o depositario, el cónyuge si los bienes son
gananciales y los condueños o cotitulares. -/
def destinatariosDeLaDiligencia (bienesGananciales hayTercero hayConduenios : Bool) : List String :=
  ["obligado tributario"] ++
    (if hayTercero then ["tercero titular, poseedor o depositario"] else []) ++
      (if bienesGananciales then ["conyuge del obligado"] else []) ++
        (if hayConduenios then ["conduenios o cotitulares"] else [])

/-- [LGT 170.1] La diligencia se notifica siempre al obligado tributario. -/
theorem la_diligencia_se_notifica_al_obligado :
    destinatariosDeLaDiligencia false false false = ["obligado tributario"] := by decide
/-- [LGT 170.1] Con bienes gananciales y un tercero depositario se notifica también a ambos. -/
theorem se_notifica_al_tercero_y_al_conyuge :
    destinatariosDeLaDiligencia true true false =
      ["obligado tributario", "tercero titular, poseedor o depositario",
        "conyuge del obligado"] := by
  decide

/-- [LGT 170.2] La anotación preventiva no altera la prelación del art. 77 si se ejercita la tercería de
mejor derecho; en caso contrario prevalece el orden registral de las anotaciones. -/
def prevaleceElOrdenRegistral (seEjercitaLaTerceriaDeMejorDerecho : Bool) : Bool :=
  !seEjercitaLaTerceriaDeMejorDerecho

/-- [LGT 170.2] Sin tercería de mejor derecho prevalece el orden registral. -/
theorem sin_terceria_prevalece_el_registro : prevaleceElOrdenRegistral false = true := by decide
/-- [LGT 170.2] Con tercería de mejor derecho, no. -/
theorem con_terceria_no_prevalece_el_registro : prevaleceElOrdenRegistral true = false := by decide

/-- [LGT 170.3] Sólo son admisibles contra la diligencia de embargo los motivos de sus cuatro letras:
a) la extinción de la deuda o la prescripción del derecho a exigir el pago, b) la falta de notificación
de la providencia de apremio, c) el incumplimiento de las normas reguladoras del embargo de esta ley y
d) la suspensión del procedimiento de recaudación. La letra a) no exige que la extinción sea total, a
diferencia de la del art. 167.3.a), de modo que la extinción parcial se opone a la diligencia por el
exceso. La solicitud en período voluntario del art. 167.3.b) no figura entre estas letras y sólo se
cuenta si el criterio `solicitudEnVoluntarioValeContraLaDiligencia` lo admite. -/
def MotivoOposicion.admisibleContraLaDiligencia (c : Criterios := {}) : MotivoOposicion → Bool
  | .extincionTotalDeLaDeuda => true
  | .extincionParcialDeLaDeuda => true
  | .prescripcionDelDerecho => true
  | .causasDeSuspension => true
  | .faltaDeNotificacionDeLaProvidencia => true
  | .incumplimientoDeLasNormasDeEmbargo => true
  | .solicitudEnPeriodoVoluntario => c.solicitudEnVoluntarioValeContraLaDiligencia
  | .faltaDeNotificacionDeLaLiquidacion => false
  | .anulacionDeLaLiquidacion => false
  | .errorDeIdentificacion => false

/-- [LGT 170.3.a)] La extinción de la deuda se opone a la diligencia. -/
example : MotivoOposicion.extincionTotalDeLaDeuda.admisibleContraLaDiligencia = true := by decide
/-- [LGT 170.3.a)] También la parcial, porque esta letra no exige que la extinción sea total. -/
example : MotivoOposicion.extincionParcialDeLaDeuda.admisibleContraLaDiligencia = true := by decide
/-- [LGT 167.3.b)] [LGT 170.3] Con el criterio adoptado, la solicitud en período voluntario no se cuenta
entre los motivos contra la diligencia de embargo. -/
example : MotivoOposicion.solicitudEnPeriodoVoluntario.admisibleContraLaDiligencia = false := by decide
/-- [LGT 170.3.c) y d)] Con la otra lectura, la solicitud en período voluntario sí se opone a la
diligencia, como causa de suspensión del procedimiento de recaudación. -/
example :
    MotivoOposicion.solicitudEnPeriodoVoluntario.admisibleContraLaDiligencia
      { solicitudEnVoluntarioValeContraLaDiligencia := true } = true := by decide
/-- [LGT 170.3] El error de identificación de la providencia no está en el catálogo del art. 170.3. -/
example : MotivoOposicion.errorDeIdentificacion.admisibleContraLaDiligencia = false := by decide

/-- [LGT 167.3.b)] [LGT 170.3.d)] La falta de notificación de la providencia sólo vale contra la
diligencia, no contra la propia providencia. -/
theorem la_falta_de_notificacion_de_la_providencia_solo_vale_contra_la_diligencia :
    MotivoOposicion.faltaDeNotificacionDeLaProvidencia.admisibleContraLaDiligencia = true ∧
      MotivoOposicion.faltaDeNotificacionDeLaProvidencia.admisibleContraLaProvidencia = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 167.3.d)] La anulación de la liquidación sólo vale contra la providencia de apremio. -/
theorem la_anulacion_de_la_liquidacion_solo_vale_contra_la_providencia :
    MotivoOposicion.anulacionDeLaLiquidacion.admisibleContraLaProvidencia = true ∧
      MotivoOposicion.anulacionDeLaLiquidacion.admisibleContraLaDiligencia = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 170.3.c)] El incumplimiento de las normas del embargo sólo vale contra la diligencia. -/
theorem el_incumplimiento_de_las_normas_del_embargo_solo_vale_contra_la_diligencia :
    MotivoOposicion.incumplimientoDeLasNormasDeEmbargo.admisibleContraLaDiligencia = true ∧
      MotivoOposicion.incumplimientoDeLasNormasDeEmbargo.admisibleContraLaProvidencia = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 167.3.a)] [LGT 170.3.a)] La extinción total de la deuda vale contra las dos actuaciones: la
letra a) del art. 167.3 la llama «extinción total» y la del art. 170.3 la admite sin más. -/
theorem la_extincion_total_vale_contra_las_dos :
    MotivoOposicion.extincionTotalDeLaDeuda.admisibleContraLaProvidencia = true ∧
      MotivoOposicion.extincionTotalDeLaDeuda.admisibleContraLaDiligencia = true := by
  refine ⟨rfl, rfl⟩

/-- [LGT 167.3.a)] [LGT 170.3.a)] La extinción parcial sólo se opone a la diligencia de embargo, y por el
exceso sobre lo que subsiste de la deuda: no es la «extinción total de la deuda» que exige el
art. 167.3.a) para oponerse a la providencia de apremio. -/
theorem la_extincion_parcial_solo_vale_contra_la_diligencia_por_el_exceso :
    MotivoOposicion.extincionParcialDeLaDeuda.admisibleContraLaDiligencia = true ∧
      MotivoOposicion.extincionParcialDeLaDeuda.admisibleContraLaProvidencia = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 167.3.b)] [LGT 170.3.c) y d)] La solicitud en período voluntario, con el criterio adoptado, no
se cuenta entre los motivos contra la diligencia de embargo: el art. 170.3 no la enumera. -/
theorem la_solicitud_en_voluntario_no_se_opone_a_la_diligencia :
    MotivoOposicion.solicitudEnPeriodoVoluntario.admisibleContraLaDiligencia = false := by decide

/-- [LGT 167.3.b)] [LGT 170.3.d)] Con la otra lectura, la solicitud en período voluntario se opone a la
diligencia como causa de suspensión del procedimiento de recaudación. -/
theorem con_el_otro_criterio_la_solicitud_se_opone_a_la_diligencia :
    MotivoOposicion.solicitudEnPeriodoVoluntario.admisibleContraLaDiligencia
      { solicitudEnVoluntarioValeContraLaDiligencia := true } = true := by decide

/-- [LGT 167.3] [LGT 170.3] Los dos catálogos de motivos no coinciden. -/
theorem los_dos_catalogos_de_motivos_no_coinciden :
    ∃ m : MotivoOposicion, m.admisibleContraLaProvidencia ≠ m.admisibleContraLaDiligencia :=
  ⟨.anulacionDeLaLiquidacion, by decide⟩

/-- [LGT 170.4] El depósito de los bienes muebles embargados procede cuando el bien es mueble y la
Administración lo dispone; la forma se determina reglamentariamente. -/
def procedeElDeposito (elBienEsMueble seDisponeElDeposito : Bool) : Bool :=
  elBienEsMueble && seDisponeElDeposito

/-- [LGT 170.4] El depósito se prevé para los bienes muebles cuando la Administración lo dispone. -/
theorem el_deposito_se_prevé_para_los_muebles :
    procedeElDeposito true true = true := by decide
/-- [LGT 170.4] Los inmuebles no se depositan. -/
theorem los_inmuebles_no_se_depositan : procedeElDeposito false true = false := by decide
/-- [LGT 170.4] Sin acuerdo de depósito tampoco, aunque el bien sea mueble. -/
theorem sin_acuerdo_no_hay_deposito : procedeElDeposito true false = false := by decide

/-- [LGT 170.5] Presupuestos del nombramiento de un funcionario que ejerza de administrador o intervenga
en la gestión del establecimiento embargado. -/
structure NombramientoDeInterventor where
  /-- Se embarga un establecimiento mercantil o industrial o los bienes de una empresa. -/
  establecimientoOEmpresa : Bool := true
  /-- Se aprecia que la continuidad de la dirección perjudicaría la solvencia del obligado. -/
  riesgoParaLaSolvencia : Bool := true
  /-- Audiencia previa del titular del negocio u órgano de administración. -/
  audienciaPreviaDelTitular : Bool := true
  deriving Repr

/-- [LGT 170.5] El nombramiento exige establecimiento o empresa, riesgo para la solvencia y audiencia
previa del titular. -/
def NombramientoDeInterventor.procede (n : NombramientoDeInterventor) : Prop :=
  n.establecimientoOEmpresa = true ∧ n.riesgoParaLaSolvencia = true ∧
    n.audienciaPreviaDelTitular = true

instance (n : NombramientoDeInterventor) : Decidable n.procede :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({} : NombramientoDeInterventor).procede := by decide
example : ¬ ({ riesgoParaLaSolvencia := false } : NombramientoDeInterventor).procede := by decide
example : ¬ ({ audienciaPreviaDelTitular := false } : NombramientoDeInterventor).procede := by decide

/-- [LGT 170.6] Presupuestos de la prohibición de disponer sobre inmuebles de una sociedad cuyas acciones
o participaciones se han embargado al obligado. -/
structure ProhibicionDeDisponer where
  /-- Se han embargado al obligado acciones o participaciones de la sociedad. -/
  accionesOParticipacionesEmbargadas : Bool := false
  /-- El obligado ejerce el control efectivo, total o parcial, directo o indirecto, sobre la sociedad. -/
  controlEfectivo : Bool := false
  deriving Repr

/-- [LGT 170.6] La prohibición exige el embargo de las participaciones y el control efectivo de la
sociedad titular de los inmuebles. -/
def ProhibicionDeDisponer.procede (p : ProhibicionDeDisponer) : Prop :=
  p.accionesOParticipacionesEmbargadas = true ∧ p.controlEfectivo = true

instance (p : ProhibicionDeDisponer) : Decidable p.procede :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ accionesOParticipacionesEmbargadas := true, controlEfectivo := true } :
    ProhibicionDeDisponer).procede := by decide
example : ¬ ({ accionesOParticipacionesEmbargadas := true } : ProhibicionDeDisponer).procede := by
  decide

/-- [LGT 170.6] El recurso contra la prohibición de disponer sólo puede fundarse en la falta de alguno de
los presupuestos de hecho que permiten adoptarla. -/
def motivoDelRecursoContraLaProhibicion (faltaAlgunPresupuestoDeHecho : Bool) : Bool :=
  faltaAlgunPresupuestoDeHecho

/-- [LGT 170.6] Sin falta de presupuesto no hay motivo de recurso contra la prohibición. -/
theorem sin_falta_de_presupuesto_no_hay_recurso :
    motivoDelRecursoContraLaProhibicion false = false := by decide
/-- [LGT 170.6] Con falta de presupuesto sí. -/
theorem con_falta_de_presupuesto_hay_recurso :
    motivoDelRecursoContraLaProhibicion true = true := by decide

/-! ## Embargo de bienes o derechos en entidades de crédito o de depósito (art. 171) -/

/-- [LGT 171.1] El embargo se extiende al resto de bienes de la entidad depositaria, sin necesidad de
identificación previa; hay que concretar los trabados si no son homogéneos o si su valor excede del
importe del art. 169.1. -/
def requiereConcretarLosBienes (sonHomogeneos : Bool) (valorExistente limiteDel169_1 : Centimos) :
    Bool :=
  !sonHomogeneos || limiteDel169_1 < valorExistente

/-- [LGT 171.1] Si los bienes no son homogéneos hay que concretar los trabados. -/
theorem si_los_bienes_no_son_homogeneos_hay_que_concretar :
    requiereConcretarLosBienes false (euros 100) (euros 1000) = true := by decide
/-- [LGT 171.1] Y también si su valor excede del importe del art. 169.1. -/
theorem si_el_valor_excede_del_limite_hay_que_concretar :
    requiereConcretarLosBienes true (euros 2000) (euros 1000) = true := by decide
/-- [LGT 171.1] Si son homogéneos y no exceden, el embargo se extiende sin concretar. -/
theorem si_son_homogeneos_y_no_exceden_no_hay_que_concretar :
    requiereConcretarLosBienes true (euros 500) (euros 1000) = false := by decide

/-- [LGT 171.2] Saldo embargable de una cuenta con varios titulares: sólo la parte del obligado, con
presunción de partes iguales salvo prueba de una titularidad material diferente. -/
def parteEmbargable (saldo numeroDeTitulares : Nat) (sePruebaTitularidadDistinta : Bool)
    (parteProbada : Centimos) : Centimos :=
  if sePruebaTitularidadDistinta then parteProbada
  else if numeroDeTitulares = 0 then 0
  else saldo / numeroDeTitulares

/-- [LGT 171.2] Sin prueba de titularidad distinta el saldo se divide en partes iguales. -/
theorem sin_prueba_se_divide_por_partes_iguales (saldo titulares : Nat) (h : titulares ≠ 0) :
    parteEmbargable saldo titulares false 0 = saldo / titulares := by
  unfold parteEmbargable
  rw [ite_eq_right (by decide), ite_eq_right h]

/-- [LGT 171.2] La prueba de una titularidad material diferente desplaza la presunción. -/
theorem la_prueba_de_titularidad_desplaza_la_presuncion (saldo titulares : Nat) (parte : Centimos) :
    parteEmbargable saldo titulares true parte = parte := by
  unfold parteEmbargable
  rw [ite_eq_left (by decide)]

/-- [LGT 171.2] Dos titulares con 150 céntimos: 75 embargables. -/
theorem dos_titulares_a_partes_iguales : parteEmbargable 150 2 false 0 = 75 := by decide
/-- [LGT 171.2] Tres titulares con 150 céntimos: 50 embargables. -/
theorem tres_titulares_a_partes_iguales : parteEmbargable 150 3 false 0 = 50 := by decide
/-- [LGT 171.2] Con titularidad material probada se embarga la parte probada. -/
theorem con_prueba_se_embarga_la_parte_probada : parteEmbargable 150 2 true 20 = 20 := by decide
/-- [LGT 171.2] Una cuenta sin titulares no da parte embargable. -/
theorem sin_titulares_no_hay_parte_embargable : parteEmbargable 150 0 false 0 = 0 := by decide

/-- [LGT 171.3] Importe sobre el que se aplican los límites de la Ley 1/2000: el ingresado en la cuenta
por sueldo, salario o pensión en el mes del embargo o, en su defecto, en el anterior. -/
def importeDeReferencia (ingresoDelMesDelEmbargo : Option Centimos)
    (ingresoDelMesAnterior : Centimos) : Centimos :=
  match ingresoDelMesDelEmbargo with
  | some importe => importe
  | none => ingresoDelMesAnterior

/-- [LGT 171.3] Manda el ingreso del mes en que se practica el embargo. -/
theorem manda_el_mes_del_embargo : importeDeReferencia (some 200000) 150000 = 200000 := by decide
/-- [LGT 171.3] Sin ingreso en ese mes manda el del mes anterior. -/
theorem sin_ingreso_en_el_mes_manda_el_anterior : importeDeReferencia none 150000 = 150000 := by
  decide

/-- [LGT 171.3] Importe embargable de un sueldo, salario o pensión: el que resulte de aplicar los límites
de la Ley 1/2000 —la escala se recibe como `limiteLEC`— sin exceder del propio importe. -/
def embargableDeSueldo (importe : Centimos) (limiteLEC : Centimos → Centimos) : Centimos :=
  minCentimos importe (limiteLEC importe)

/-- [LGT 171.3] El embargo de un sueldo no puede exceder de su importe, por alta que sea la escala legal. -/
theorem el_embargo_del_sueldo_no_excede_del_importe (importe : Centimos)
    (limiteLEC : Centimos → Centimos) : embargableDeSueldo importe limiteLEC ≤ importe :=
  minCentimos_le_izquierda importe (limiteLEC importe)

/-- [LGT 171.3] Parte inembargable de un saldo de cuenta en la que se abona habitualmente el sueldo,
salario o pensión: lo que de ese importe de referencia no resulta embargable conforme a la escala de la
Ley 1/2000 (`limiteLEC`), sin exceder del saldo existente. El resto del saldo es lo embargable. -/
def inembargableEnCuenta (saldo : Centimos) (ingresoDelMesDelEmbargo : Option Centimos)
    (ingresoDelMesAnterior : Centimos) (limiteLEC : Centimos → Centimos) : Centimos :=
  minCentimos saldo
    (importeDeReferencia ingresoDelMesDelEmbargo ingresoDelMesAnterior -
      embargableDeSueldo (importeDeReferencia ingresoDelMesDelEmbargo ingresoDelMesAnterior) limiteLEC)

/-- [LGT 171.3] La parte inembargable de la cuenta no excede nunca del saldo. -/
theorem lo_inembargable_de_la_cuenta_no_excede_del_saldo (saldo : Centimos)
    (ingresoDelMesDelEmbargo : Option Centimos) (ingresoDelMesAnterior : Centimos)
    (limiteLEC : Centimos → Centimos) :
    inembargableEnCuenta saldo ingresoDelMesDelEmbargo ingresoDelMesAnterior limiteLEC ≤ saldo :=
  minCentimos_le_izquierda _ _

/-- [LGT 171.3] Con 3.400 € en la cuenta y un sueldo de referencia de 1.134 € —el salario mínimo
interprofesional, que la Ley 1/2000 declara íntegramente inembargable—, quedan 1.134 € inembargables. -/
example :
    inembargableEnCuenta (euros 3400) (some (euros 1134)) 0 (fun _ => 0) = euros 1134 := by decide
/-- [LGT 171.3] Y 2.266 € embargables: el exceso del saldo sobre lo inembargable. -/
example :
    euros 3400 - inembargableEnCuenta (euros 3400) (some (euros 1134)) 0 (fun _ => 0) =
      euros 2266 := by decide

/-! ## Enajenación de los bienes embargados (art. 172) -/

/-- [LGT 172.1] Formas de enajenación de los bienes embargados. -/
inductive FormaEnajenacion where
  | subasta
  | concurso
  | adjudicacionDirecta
  deriving Repr, DecidableEq

/-- [LGT 172.1] El acuerdo de enajenación sólo es impugnable si las diligencias de embargo se han tenido
por notificadas (art. 112.3) y, en ese caso, sólo con los motivos del art. 170.3. -/
def impugnableElAcuerdoDeEnajenacion (diligenciasNotificadas : Bool) (m : MotivoOposicion) : Bool :=
  diligenciasNotificadas && m.admisibleContraLaDiligencia

/-- [LGT 172.1] Sin diligencias tenidas por notificadas no cabe impugnar el acuerdo de enajenación. -/
theorem sin_notificacion_de_las_diligencias_no_hay_impugnacion :
    impugnableElAcuerdoDeEnajenacion false .extincionTotalDeLaDeuda = false := by decide
/-- [LGT 172.1] Con ellas, caben los motivos del art. 170.3. -/
theorem con_notificacion_caben_los_motivos_del_170_3 :
    impugnableElAcuerdoDeEnajenacion true .incumplimientoDeLasNormasDeEmbargo = true := by decide
/-- [LGT 172.1] Y no otros: el acuerdo no se impugna por la anulación de la liquidación. -/
theorem con_notificacion_no_caben_otros_motivos :
    impugnableElAcuerdoDeEnajenacion true .anulacionDeLaLiquidacion = false := by decide

/-- [LGT 172.2] Adjudicación a la Hacienda Pública por el importe del débito perseguido, sin rebasar el
75 % del tipo inicial fijado en el procedimiento de enajenación. -/
def importeDeLaAdjudicacion (debitoPerseguido tipoInicial : Centimos) : Centimos :=
  minCentimos debitoPerseguido (aplicarPorcentaje tipoInicial 75)

/-- [LGT 172.2] La adjudicación no rebasa el 75 % del tipo inicial. -/
theorem la_adjudicacion_no_rebasa_el_setenta_y_cinco_por_ciento (debito tipoInicial : Centimos) :
    importeDeLaAdjudicacion debito tipoInicial ≤ aplicarPorcentaje tipoInicial 75 :=
  minCentimos_le_derecha debito (aplicarPorcentaje tipoInicial 75)

/-- [LGT 172.2] Ni el débito perseguido. -/
theorem la_adjudicacion_no_excede_el_debito (debito tipoInicial : Centimos) :
    importeDeLaAdjudicacion debito tipoInicial ≤ debito :=
  minCentimos_le_izquierda debito (aplicarPorcentaje tipoInicial 75)

/-- [LGT 172.2] Con un débito de 200.000 € y un tipo inicial de 100.000 €, se adjudica por 75.000 €. -/
theorem la_adjudicacion_topa_en_el_setenta_y_cinco_por_ciento :
    importeDeLaAdjudicacion (euros 200000) (euros 100000) = euros 75000 := by decide
/-- [LGT 172.2] Con un débito menor que el tope, se adjudica por el débito. -/
theorem la_adjudicacion_por_el_debito_cuando_es_menor :
    importeDeLaAdjudicacion (euros 50000) (euros 100000) = euros 50000 := by decide

/-- [LGT 172.3] Supuestos en que se puede enajenar antes de que la liquidación sea firme. -/
inductive ExcepcionALaFirmeza where
  | fuerzaMayor
  | bienesPerecederos
  | riesgoDePerdidaInminenteDeValor
  | solicitudExpresaDelObligado
  deriving Repr, DecidableEq

/-- [LGT 172.3] No se enajena hasta que sea firme la liquidación de la deuda ejecutada, salvo en las
cuatro excepciones. -/
def procedeLaEnajenacion (liquidacionFirme : Bool) (excepcion : Option ExcepcionALaFirmeza) : Bool :=
  liquidacionFirme || excepcion.isSome

/-- [LGT 172.3] Sin firmeza y sin excepción no se enajena. -/
theorem sin_firmeza_y_sin_excepcion_no_se_enajena :
    procedeLaEnajenacion false none = false := by decide
/-- [LGT 172.3] Los bienes perecederos se enajenan sin firmeza. -/
theorem los_bienes_perecederos_se_enajenan_sin_firmeza :
    procedeLaEnajenacion false (some .bienesPerecederos) = true := by decide
/-- [LGT 172.3] Con la liquidación firme se enajena sin necesidad de excepción. -/
theorem con_liquidacion_firme_se_enajena : procedeLaEnajenacion true none = true := by decide

/-- [LGT 172.4] En cualquier momento anterior a la adjudicación, la Administración libera los bienes si el
obligado extingue la deuda y las costas del procedimiento de apremio. -/
def procedeLaLiberacion (deudaExtinguida costasExtinguidas yaAdjudicado : Bool) : Bool :=
  deudaExtinguida && costasExtinguidas && !yaAdjudicado

/-- [LGT 172.4] Con la deuda y las costas pagadas se liberan los bienes. -/
theorem con_la_deuda_y_las_costas_pagadas_se_liberan_los_bienes :
    procedeLaLiberacion true true false = true := by decide
/-- [LGT 172.4] Si no se pagan las costas, no. -/
theorem sin_pagar_las_costas_no_se_liberan :
    procedeLaLiberacion true false false = false := by decide
/-- [LGT 172.4] Y después de la adjudicación ya no hay nada que liberar. -/
theorem despues_de_la_adjudicacion_no_se_liberan :
    procedeLaLiberacion true true true = false := by decide

/-! ## Terminación del procedimiento de apremio (art. 173) -/

/-- [LGT 173.1] Causas de terminación del procedimiento de apremio. -/
inductive CausaTerminacion where
  /-- [LGT 173.1.a)] Pago de la cantidad debida del art. 169.1. -/
  | pagoDeLaCantidadDebida
  /-- [LGT 173.1.b)] Acuerdo que declara el crédito total o parcialmente incobrable. -/
  | creditoDeclaradoIncobrable
  /-- [LGT 173.1.c)] Acuerdo de haber quedado extinguida la deuda por cualquier otra causa. -/
  | extincionPorOtraCausa
  deriving Repr, DecidableEq

/-- [LGT 173.1.b)] El acuerdo de incobrable exige que se hayan declarado fallidos todos los obligados al
pago. -/
def procedeDeclararIncobrable (declaradosFallidosTodosLosObligados : Bool) : Bool :=
  declaradosFallidosTodosLosObligados

/-- [LGT 173.1.b)] Sin la declaración de fallidos de todos los obligados no se cierra por incobrable. -/
theorem sin_todos_los_fallidos_no_hay_incobrable :
    procedeDeclararIncobrable false = false := by decide

/-- [LGT 173.2] Declarado el crédito incobrable, el procedimiento se reanuda, dentro del plazo de
prescripción, cuando se tiene conocimiento de la solvencia de algún obligado al pago. -/
def procedeLaReanudacion (c : CausaTerminacion) (solvenciaConocida dentroDelPlazoDePrescripcion :
    Bool) : Bool :=
  (c == .creditoDeclaradoIncobrable) && solvenciaConocida && dentroDelPlazoDePrescripcion

/-- [LGT 173.2] El pago termina el procedimiento y no permite reanudarlo. -/
theorem el_pago_no_permite_reanudar (solvencia dentroDelPlazo : Bool) :
    procedeLaReanudacion .pagoDeLaCantidadDebida solvencia dentroDelPlazo = false := by
  cases solvencia <;> cases dentroDelPlazo <;> rfl

/-- [LGT 173.2] Conocida la solvencia dentro del plazo de prescripción, se reanuda. -/
theorem el_incobrable_reanuda_con_solvencia_y_plazo :
    procedeLaReanudacion .creditoDeclaradoIncobrable true true = true := by decide
/-- [LGT 173.2] Fuera del plazo de prescripción no se reanuda. -/
theorem fuera_del_plazo_de_prescripcion_no_reanuda :
    procedeLaReanudacion .creditoDeclaradoIncobrable true false = false := by decide
/-- [LGT 173.2] Sin conocer solvencia tampoco. -/
theorem sin_solvencia_conocida_no_reanuda :
    procedeLaReanudacion .creditoDeclaradoIncobrable false true = false := by decide

/-! ## Declaración de responsabilidad (art. 174) -/

/-- [LGT 174.1] Momento en que se pretende declarar la responsabilidad. -/
inductive MomentoDeLaLiquidacion where
  | antesDeLaLiquidacion
  | despuesDeLaLiquidacion
  deriving Repr, DecidableEq

/-- [LGT 174.1] La responsabilidad puede declararse en cualquier momento posterior a la práctica de la
liquidación o a la presentación de la autoliquidación, salvo que la ley disponga otra cosa. -/
def puedeDeclararseLaResponsabilidad (m : MomentoDeLaLiquidacion)
    (laLeyDisponeOtraCosa : Bool) : Bool :=
  (m == .despuesDeLaLiquidacion) && !laLeyDisponeOtraCosa

/-- [LGT 174.1] Antes de la liquidación no se declara la responsabilidad. -/
theorem antes_de_la_liquidacion_no_se_declara :
    puedeDeclararseLaResponsabilidad .antesDeLaLiquidacion false = false := by decide
/-- [LGT 174.1] Después de la liquidación, sí. -/
theorem despues_de_la_liquidacion_se_declara :
    puedeDeclararseLaResponsabilidad .despuesDeLaLiquidacion false = true := by decide
/-- [LGT 174.1] Salvo que la ley disponga otra cosa. -/
theorem la_excepcion_legal_impide_la_declaracion :
    puedeDeclararseLaResponsabilidad .despuesDeLaLiquidacion true = false := by decide

/-- [LGT 174.2] Órganos de la Administración tributaria a efectos de la declaración de responsabilidad. -/
inductive OrganoTributario where
  | recaudacion
  | gestion
  | inspeccion
  deriving Repr, DecidableEq

/-- [LGT 174.2] La competencia para iniciar el procedimiento y dictar el acto de declaración corresponde
al órgano de recaudación. -/
def OrganoTributario.esElCompetente : OrganoTributario → Bool
  | .recaudacion => true
  | .gestion => false
  | .inspeccion => false

/-- [LGT 174.2] Sólo el órgano de recaudación es competente para declarar la responsabilidad. -/
theorem solo_el_organo_de_recaudacion_es_competente :
    OrganoTributario.recaudacion.esElCompetente = true ∧
      OrganoTributario.gestion.esElCompetente = false ∧
        OrganoTributario.inspeccion.esElCompetente = false := by
  refine ⟨rfl, rfl, rfl⟩

/-- [LGT 174] Plazos del trámite de audiencia y de resolución del procedimiento de declaración de
responsabilidad.

Interpretación: el art. 174 no fija ninguno de los dos, de modo que se reciben como parámetros y no como
constantes de la ley (ver `Laguna` en el docstring del módulo); los 15 días de audiencia y los 6 meses de
resolución son cifras reglamentarias del Reglamento general de recaudación (Real Decreto 939/2005, de 29
de julio), no de este artículo.
Caso: con 15 días de audiencia y 6 meses de resolución, una declaración notificada al séptimo mes ha
caducado; notificada al sexto, no.
Fuente: art. 174 LGT (BOE-A-2003-23186), que se limita a mencionar el «trámite de audiencia» sin plazo, y
Reglamento general de recaudación aprobado por el Real Decreto 939/2005, de 29 de julio
(BOE-A-2005-14803), que es el desarrollo reglamentario de la ley. -/
structure PlazosResponsables where
  /-- Días del trámite de audiencia (cifra reglamentaria, no del art. 174). -/
  diasDeAudiencia : Nat
  /-- Meses para notificar la resolución (cifra reglamentaria, no del art. 174). -/
  mesesDeResolucion : Nat
  deriving Repr

/-- [LGT 174] El procedimiento ha caducado si, transcurrido el plazo de resolución, no se ha notificado
la declaración de responsabilidad. Ni el plazo ni la caducidad están en el art. 174: se reciben como
parámetros. -/
def haCaducado (p : PlazosResponsables) (mesesTranscurridos : Nat) (notificada : Bool) : Bool :=
  !notificada && p.mesesDeResolucion < mesesTranscurridos

/-- [LGT 174.3] Contenido material del trámite: el responsable tiene derecho a formular alegaciones y a
aportar la documentación que considere necesaria antes de que se le dé audiencia, de modo que la
audiencia observada exige que los días concedidos alcancen el plazo de `diasDeAudiencia`. -/
def audienciaObservada (p : PlazosResponsables) (diasConcedidos : Nat) : Bool :=
  p.diasDeAudiencia ≤ diasConcedidos

/-- [LGT 174.3] Con 15 días de audiencia, concederlos todos respeta el trámite. -/
theorem la_audiencia_de_quince_dias_se_observa :
    audienciaObservada ⟨15, 6⟩ 15 = true := by decide
/-- [LGT 174.3] Conceder sólo 10 días no lo respeta: el responsable queda privado de parte del trámite
para alegar y aportar documentación. -/
theorem conceder_menos_dias_no_observa_la_audiencia :
    audienciaObservada ⟨15, 6⟩ 10 = false := by decide

/-- [LGT 174] Notificada la declaración no hay caducidad, cualquiera que sea el tiempo transcurrido. -/
theorem notificada_no_hay_caducidad (p : PlazosResponsables) (mesesTranscurridos : Nat) :
    haCaducado p mesesTranscurridos true = false := by
  unfold haCaducado
  rfl

/-- [LGT 174] Sin notificar y pasado el plazo de resolución, el procedimiento ha caducado. -/
theorem sin_notificar_y_pasado_el_plazo_hay_caducidad :
    haCaducado ⟨15, 6⟩ 7 false = true := by decide
/-- [LGT 174] Dentro del plazo de resolución no hay caducidad. -/
theorem dentro_del_plazo_de_resolucion_no_hay_caducidad :
    haCaducado ⟨15, 6⟩ 6 false = false := by decide

/-- [LGT 174.4] Contenido de la notificación del acto de declaración de responsabilidad. -/
structure NotificacionDeResponsabilidad where
  /-- [LGT 174.4.a)] Texto íntegro del acuerdo, con el presupuesto de hecho habilitante. -/
  textoIntegroDelAcuerdo : Bool := true
  /-- [LGT 174.4.a)] Liquidaciones a las que alcanza el presupuesto de hecho. -/
  liquidacionesAlcanzadas : Bool := true
  /-- [LGT 174.4.b)] Medios de impugnación, órgano y plazo. -/
  mediosDeImpugnacion : Bool := true
  /-- [LGT 174.4.c)] Lugar, plazo y forma en que debe satisfacerse el importe. -/
  lugarPlazoYFormaDePago : Bool := true
  deriving Repr

/-- [LGT 174.4] La notificación está completa si contiene el texto íntegro con el presupuesto de hecho y
las liquidaciones, los medios de impugnación con órgano y plazo y el lugar, plazo y forma de pago. -/
def NotificacionDeResponsabilidad.completa (n : NotificacionDeResponsabilidad) : Prop :=
  n.textoIntegroDelAcuerdo = true ∧ n.liquidacionesAlcanzadas = true ∧
    n.mediosDeImpugnacion = true ∧ n.lugarPlazoYFormaDePago = true

instance (n : NotificacionDeResponsabilidad) : Decidable n.completa := by
  unfold NotificacionDeResponsabilidad.completa
  infer_instance

example : ({} : NotificacionDeResponsabilidad).completa := by decide
example : ¬ ({ mediosDeImpugnacion := false } : NotificacionDeResponsabilidad).completa := by decide
example : ¬ ({ lugarPlazoYFormaDePago := false } : NotificacionDeResponsabilidad).completa := by decide

/-- [LGT 174.5] Impugnación del acuerdo de derivación de responsabilidad. -/
structure ImpugnacionDeResponsabilidad where
  /-- La derivación se apoya en el supuesto del art. 42.2. -/
  supuestoDel42_2 : Bool := false
  /-- Alcance de la responsabilidad fijado en el acuerdo. -/
  alcanceDeclarado : Centimos := 0
  /-- Deuda derivada. -/
  deudaDerivada : Centimos := 0
  deriving Repr

/-- [LGT 174.5] Lo que puede fijar la resolución del recurso o reclamación. -/
inductive AlcanceDeLaResolucion where
  /-- Presupuesto de hecho y liquidaciones a las que alcanza, sin revisar lo firme para otros obligados. -/
  | presupuestoYLiquidaciones
  /-- En los supuestos del art. 42.2, el alcance global de la responsabilidad. -/
  | alcanceGlobal
  deriving Repr, DecidableEq

/-- [LGT 174.5] Fuera de los supuestos del art. 42.2 se impugna el presupuesto de hecho y las
liquidaciones; en ellos, el alcance global de la responsabilidad. -/
def alcanceDeLaResolucion (i : ImpugnacionDeResponsabilidad) : AlcanceDeLaResolucion :=
  if i.supuestoDel42_2 then .alcanceGlobal else .presupuestoYLiquidaciones

/-- [LGT 174.5] Fuera del art. 42.2 se impugna el presupuesto de hecho y las liquidaciones. -/
theorem fuera_del_42_2_se_impugna_el_presupuesto :
    alcanceDeLaResolucion {} = .presupuestoYLiquidaciones := by decide
/-- [LGT 174.5] En los supuestos del art. 42.2 se impugna el alcance global. -/
theorem en_el_42_2_se_impugna_el_alcance_global :
    alcanceDeLaResolucion { supuestoDel42_2 := true } = .alcanceGlobal := by decide

/-- [LGT 174.5] Alcance de la resolución sobre una liquidación: las que hubieran adquirido firmeza para
otros obligados tributarios no se revisan; las demás, sí. -/
def alcanzaLaResolucionLaLiquidacion (firmeParaOtroObligado : Bool) : Bool :=
  !firmeParaOtroObligado

/-- [LGT 174.5] Lo firme para otros obligados no se revisa en el recurso del responsable. -/
theorem la_resolucion_no_revisa_lo_firme_de_otros_obligados :
    alcanzaLaResolucionLaLiquidacion true = false := by decide
/-- [LGT 174.5] Lo que no es firme para otros obligados sí se revisa. -/
theorem la_resolucion_revisa_lo_no_firme :
    alcanzaLaResolucionLaLiquidacion false = true := by decide

/-- [LGT 174.5] Cuantía que puede discutir el responsable en los supuestos del art. 42.2 según el
criterio adoptado. -/
def cuantiaDiscutible (c : Criterios) (i : ImpugnacionDeResponsabilidad) : Centimos :=
  if c.alcanceGlobalComprendeLaCuantia then i.deudaDerivada else i.alcanceDeclarado

/-- [LGT 174.5] Derivación del art. 42.2 del ejemplo: deuda de 100.000 € derivada a un adquirente de
explotación, con alcance declarado de 60.000 €. -/
def derivacionDeSucesoresDeActividad : ImpugnacionDeResponsabilidad :=
  { supuestoDel42_2 := true, alcanceDeclarado := euros 60000, deudaDerivada := euros 100000 }

/-- [LGT 174.5] Con la lectura adoptada, el alcance global permite discutir la deuda derivada
completa: 100.000 €. -/
theorem la_cuantia_discutible_con_la_lectura_amplia :
    cuantiaDiscutible {} derivacionDeSucesoresDeActividad = euros 100000 := by
  decide

/-- [LGT 174.5] Con la otra lectura sólo se discute el alcance declarado: 60.000 €. -/
theorem la_cuantia_discutible_con_la_lectura_estrecha :
    cuantiaDiscutible { alcanceGlobalComprendeLaCuantia := false }
      derivacionDeSucesoresDeActividad = euros 60000 := by
  decide

/-- [LGT 174.6] El responsable tiene el plazo de pago del art. 62.2; si no paga, la deuda se le exige en
vía de apremio con el recargo del período ejecutivo del art. 28. -/
def seLeExigeEnViaDeApremio (pagoEnElPlazoVoluntario : Bool) : Bool :=
  !pagoEnElPlazoVoluntario

/-- [LGT 174.6] El impago del responsable abre la vía de apremio. -/
theorem el_impago_del_responsable_abre_el_apremio : seLeExigeEnViaDeApremio false = true := by decide
/-- [LGT 174.6] El pago en plazo lo cierra. -/
theorem el_pago_del_responsable_cierra_el_apremio : seLeExigeEnViaDeApremio true = false := by decide

/-! ## Procedimiento para exigir la responsabilidad solidaria (art. 175) -/

/-- [LGT 175.1] Momento en que se declaró y notificó la responsabilidad solidaria. -/
inductive MomentoDeLaDeclaracionSolidaria where
  | antesDelVencimientoDelPeriodoVoluntario
  | despuesDelVencimiento
  deriving Repr, DecidableEq

/-- [LGT 175.1] Procedimiento para exigir la responsabilidad solidaria. -/
inductive ProcedimientoSolidaria where
  /-- Basta requerir el pago una vez transcurrido el período voluntario de la deuda original. -/
  | requerimientoDePago
  /-- Se dicta y notifica acto de declaración de responsabilidad. -/
  | actoDeDeclaracion
  deriving Repr, DecidableEq

/-- [LGT 175.1] Si la responsabilidad se declaró y notificó antes del vencimiento del período voluntario
de la deuda original, basta el requerimiento; en los demás casos hace falta acto de declaración. -/
def procedimientoSolidaria : MomentoDeLaDeclaracionSolidaria → ProcedimientoSolidaria
  | .antesDelVencimientoDelPeriodoVoluntario => .requerimientoDePago
  | .despuesDelVencimiento => .actoDeDeclaracion

/-- [LGT 175.1.a)] Con la declaración anterior al vencimiento basta el requerimiento de pago. -/
theorem la_declaracion_previa_ahorra_el_acto :
    procedimientoSolidaria .antesDelVencimientoDelPeriodoVoluntario = .requerimientoDePago := rfl
/-- [LGT 175.1.b)] Sin ella hace falta el acto de declaración. -/
theorem sin_declaracion_previa_hace_falta_el_acto :
    procedimientoSolidaria .despuesDelVencimiento = .actoDeDeclaracion := rfl

/-- [LGT 175.2] Plazo de expedición del certificado de deudas, sanciones y responsabilidades del titular
de la explotación o actividad que se pretende adquirir: tres meses desde la solicitud. -/
def plazoDelCertificadoEnMeses : Nat :=
  3

/-- [LGT 175.2] El plazo del certificado es de tres meses. -/
theorem el_plazo_del_certificado_es_de_tres_meses : plazoDelCertificadoEnMeses = 3 := rfl

/-- [LGT 175.2] Solicitud del certificado que limita o excluye la responsabilidad del adquirente del
supuesto del art. 42.1.c). -/
structure SolicitudDeCertificado where
  /-- Conformidad del titular actual de la explotación o actividad. -/
  conformidadDelTitularActual : Bool := true
  mesesTranscurridosDesdeLaSolicitud : Nat := 0
  expedida : Bool := true
  mencionaDeudasSancionesOResponsabilidades : Bool := true
  deriving Repr

/-- [LGT 175.2] Efecto del certificado sobre la responsabilidad del adquirente. -/
inductive EfectoDelCertificado where
  /-- La responsabilidad queda limitada a lo certificado. -/
  | limitaALoCertificado
  /-- El solicitante queda exento de la responsabilidad. -/
  | exento
  /-- No se solicitó con la conformidad del titular actual. -/
  | sinEfecto
  deriving Repr, DecidableEq

/-- [LGT 175.2] Expedida en plazo y con mención de deudas, sanciones o responsabilidades, la
responsabilidad queda limitada a lo certificado; expedida sin mencionarlas, o no facilitada en el plazo
de tres meses, el solicitante queda exento. -/
def efectoDelCertificado (s : SolicitudDeCertificado) : EfectoDelCertificado :=
  if !s.conformidadDelTitularActual then .sinEfecto
  else if s.expedida && s.mencionaDeudasSancionesOResponsabilidades &&
      s.mesesTranscurridosDesdeLaSolicitud ≤ plazoDelCertificadoEnMeses then .limitaALoCertificado
  else .exento

/-- [LGT 175.2] El certificado completo y en plazo limita la responsabilidad a su contenido. -/
theorem el_certificado_completo_y_en_plazo_limita_la_responsabilidad :
    efectoDelCertificado {} = .limitaALoCertificado := by decide
/-- [LGT 175.2] El certificado que no menciona deudas, sanciones o responsabilidades exime. -/
theorem el_certificado_sin_mencionar_deudas_exime :
    efectoDelCertificado { mencionaDeudasSancionesOResponsabilidades := false } = .exento := by decide
/-- [LGT 175.2] El certificado no facilitado en el plazo de tres meses exime. -/
theorem el_certificado_fuera_de_plazo_exime :
    efectoDelCertificado { mesesTranscurridosDesdeLaSolicitud := 4 } = .exento := by decide
/-- [LGT 175.2] En el tercer mes todavía está en plazo y limita la responsabilidad. -/
theorem el_certificado_en_el_tercer_mes_todavia_limita :
    efectoDelCertificado { mesesTranscurridosDesdeLaSolicitud := 3 } = .limitaALoCertificado := by
  decide
/-- [LGT 175.2] Sin la conformidad del titular actual no hay certificado con efectos. -/
theorem sin_conformidad_del_titular_no_hay_certificado :
    efectoDelCertificado { conformidadDelTitularActual := false } = .sinEfecto := by decide

/-! ## Procedimiento para exigir la responsabilidad subsidiaria (art. 176) -/

/-- [LGT 176] La responsabilidad subsidiaria exige la declaración previa de fallidos del deudor principal
y, en su caso, de los responsables solidarios. -/
def procedeLaSubsidiaria (fallidoElDeudorPrincipal hayResponsablesSolidarios
    fallidosLosResponsablesSolidarios : Bool) : Bool :=
  fallidoElDeudorPrincipal && (!hayResponsablesSolidarios || fallidosLosResponsablesSolidarios)

/-- [LGT 176] Sin la declaración de fallido del deudor principal no hay responsabilidad subsidiaria. -/
theorem sin_fallido_del_principal_no_hay_subsidiaria :
    procedeLaSubsidiaria false false true = false := by decide
/-- [LGT 176] Con el principal fallido y sin solidarios, procede. -/
theorem con_el_principal_fallido_procede : procedeLaSubsidiaria true false false = true := by decide
/-- [LGT 176] Si hay solidarios, hacen falta también sus declaraciones de fallido. -/
theorem con_solidarios_hacen_falta_sus_fallidos :
    procedeLaSubsidiaria true true false = false := by decide
/-- [LGT 176] Con todos fallidos, procede. -/
theorem con_todos_fallidos_procede : procedeLaSubsidiaria true true true = true := by decide

/-! ## Procedimiento de recaudación frente a los sucesores (art. 177) -/

/-- [LGT 177.1] [LGT 177.2] Sucesores a los que se dirige el procedimiento de recaudación. -/
inductive Sucesor where
  | heredero
  | legatario
  | socio
  | participe
  | cotitular
  | destinatarioDeFundacion
  deriving Repr, DecidableEq

/-- [LGT 177.1] Continuación del procedimiento frente a herederos y legatarios. -/
structure ContinuacionFrenteASucesores where
  /-- Constancia del fallecimiento del obligado al pago. -/
  constanciaDelFallecimiento : Bool := true
  /-- Notificación a los sucesores con requerimiento del pago de la deuda y costas pendientes. -/
  notificacionConRequerimientoDePago : Bool := true
  /-- El heredero alega haber hecho uso del derecho a deliberar. -/
  alegaDerechoADeliberar : Bool := false
  /-- Ha transcurrido el plazo concedido para deliberar. -/
  transcurridoElPlazoParaDeliberar : Bool := true
  /-- La herencia se encuentra yacente. -/
  herenciaYacente : Bool := false
  /-- Quien ostenta la administración o representación de la herencia yacente. -/
  hayAdministracionORepresentacion : Bool := true
  deriving Repr

/-- [LGT 177.1] El procedimiento continúa sin más requisitos que la constancia del fallecimiento y la
notificación con requerimiento de pago; se suspende mientras transcurre el plazo para deliberar si el
heredero alega haber hecho uso de ese derecho. -/
def procedeContinuar (c : ContinuacionFrenteASucesores) : Bool :=
  c.constanciaDelFallecimiento && c.notificacionConRequerimientoDePago &&
    !(c.alegaDerechoADeliberar && !c.transcurridoElPlazoParaDeliberar)

/-- [LGT 177.1] Mientras la herencia está yacente, las actuaciones se entienden con quien ostente su
administración o representación. -/
def interlocutorValido (c : ContinuacionFrenteASucesores) : Bool :=
  !c.herenciaYacente || c.hayAdministracionORepresentacion

/-- [LGT 177.1] Sin constancia del fallecimiento no se continúa frente a los herederos. -/
theorem sin_constancia_del_fallecimiento_no_se_continua :
    procedeContinuar { constanciaDelFallecimiento := false } = false := by decide
/-- [LGT 177.1] Con constancia y notificación con requerimiento, se continúa. -/
theorem con_constancia_y_notificacion_se_continua : procedeContinuar {} = true := by decide
/-- [LGT 177.1] El derecho a deliberar suspende el procedimiento mientras corre su plazo. -/
theorem el_derecho_a_deliberar_suspende :
    procedeContinuar { alegaDerechoADeliberar := true, transcurridoElPlazoParaDeliberar := false } =
      false := by
  decide
/-- [LGT 177.1] Transcurrido el plazo para deliberar, el procedimiento continúa. -/
theorem transcurrido_el_plazo_de_deliberar_se_continua :
    procedeContinuar { alegaDerechoADeliberar := true, transcurridoElPlazoParaDeliberar := true } =
      true := by
  decide
/-- [LGT 177.1] Con la herencia yacente y sin administración ni representación no hay interlocutor
válido. -/
theorem la_herencia_yacente_exige_administracion :
    interlocutorValido
      { herenciaYacente := true, hayAdministracionORepresentacion := false } = false := by decide
/-- [LGT 177.1] Con administración o representación, la herencia yacente no impide actuar. -/
theorem la_herencia_yacente_con_administracion_permite_actuar :
    interlocutorValido
      { herenciaYacente := true, hayAdministracionORepresentacion := true } = true := by decide

/-- [LGT 177.2] El procedimiento sigue con los socios, partícipes o cotitulares una vez constatada la
extinción de la personalidad jurídica de la sociedad disuelta y liquidada. -/
def procedeContraLosSocios (disueltaYLiquidada extintaLaPersonalidadJuridica : Bool) : Bool :=
  disueltaYLiquidada && extintaLaPersonalidadJuridica

/-- [LGT 177.2] Sin constatar la extinción de la personalidad jurídica no se dirige contra los socios. -/
theorem sin_extincion_de_la_personalidad_no_se_dirige_a_los_socios :
    procedeContraLosSocios true false = false := by decide
/-- [LGT 177.2] Constatada la extinción, sí. -/
theorem con_extincion_se_dirige_a_los_socios : procedeContraLosSocios true true = true := by decide

/-- [LGT 177.2] Sujetos frente a los que continúa el procedimiento según la clase de entidad cuya
personalidad jurídica se ha extinguido: los destinatarios de sus bienes y derechos si es una fundación,
y los socios, partícipes o cotitulares si es una sociedad o entidad disuelta y liquidada. El heredero y el
legatario no suceden a la entidad, sino al causante ([LGT 177.1]). -/
def esSucesorDeLaEntidad (esFundacion : Bool) : Sucesor → Bool
  | .destinatarioDeFundacion => esFundacion
  | .socio => !esFundacion
  | .participe => !esFundacion
  | .cotitular => !esFundacion
  | .heredero => false
  | .legatario => false

/-- [LGT 177.2] La Administración puede dirigirse contra cualquiera de los socios, partícipes, cotitulares
o destinatarios, o contra todos simultánea o sucesivamente: es reclamable cualquier número de ellos entre
uno y el total, sin orden preceptivo entre los sucesores. -/
def sucesoresReclamables (numeroDeSucesores reclamados : Nat) : Bool :=
  0 < reclamados && reclamados ≤ numeroDeSucesores

/-- [LGT 177.2] La reclamación puede dirigirse contra uno solo de los sucesores. -/
theorem la_reclamacion_puede_dirigirse_a_uno_solo : sucesoresReclamables 3 1 = true := by decide
/-- [LGT 177.2] Y contra todos ellos simultáneamente: no hay orden preceptivo. -/
theorem la_reclamacion_a_los_sucesores_puede_ser_simultanea : sucesoresReclamables 3 3 = true := by
  decide
/-- [LGT 177.2] No cabe reclamar a más sujetos de los que son sucesores ni a ninguno de ellos. -/
theorem no_se_reclama_a_quien_no_es_sucesor :
    sucesoresReclamables 3 4 = false ∧ sucesoresReclamables 3 0 = false := by decide

/-- [LGT 177.2] El sucesor de una fundación es el destinatario de sus bienes. -/
theorem el_sucesor_de_la_fundacion :
    esSucesorDeLaEntidad true .destinatarioDeFundacion = true := by decide
/-- [LGT 177.2] El socio responde de la sociedad disuelta y liquidada, no de la fundación. -/
theorem el_socio_responde_de_la_sociedad_no_de_la_fundacion :
    esSucesorDeLaEntidad false .socio = true ∧ esSucesorDeLaEntidad true .socio = false := by decide

/-- [LGT 177.1] [LGT 177.2] Cada clase de sucesor tiene su propio requisito: la extinción de la
personalidad para los socios y la constancia del fallecimiento para los herederos. -/
theorem cada_sucesor_tiene_su_requisito :
    procedeContraLosSocios true false = false ∧
      procedeContinuar { constanciaDelFallecimiento := true } = true := by
  refine ⟨by decide, by decide⟩

/-! ## Capítulo VI — asistencia mutua (arts. 177 bis a 177 quaterdecies) -/

/-- [LGT 177 bis.1] Fines de la asistencia mutua. -/
inductive FinDeLaAsistenciaMutua where
  | intercambioDeInformacion
  | recaudacionDeCreditos
  | otrosFinesDeLaNormativa
  deriving Repr, DecidableEq

/-- [LGT 177 bis.2] Ámbito en que se realiza la actuación. -/
inductive AmbitoDeLaActuacion where
  | interno
  | asistenciaMutua
  deriving Repr, DecidableEq

/-- [LGT 177 bis.2] Las actuaciones realizadas en el ámbito de la normativa sobre asistencia mutua son
aplicación de los tributos del art. 83.1. -/
def esAplicacionDeLosTributos : AmbitoDeLaActuacion → Bool
  | .interno => true
  | .asistenciaMutua => true

/-- [LGT 177 bis.2] Las actuaciones de asistencia mutua son aplicación de los tributos. -/
theorem la_asistencia_mutua_es_aplicacion_de_los_tributos :
    esAplicacionDeLosTributos .asistenciaMutua = true := rfl

/-- [LGT 177 bis.3] Regla aplicable a las actuaciones que la Administración realiza como consecuencia de
solicitudes de asistencia recibidas: las de los capítulos anteriores, con las especialidades de este
capítulo. -/
inductive ReglaAplicable where
  | capitulosAnteriores
  | especialidadDelCapituloVI
  deriving Repr, DecidableEq

/-- [LGT 177 bis.3] La especialidad del capítulo VI desplaza a la regla general de los capítulos
anteriores del título III. -/
def reglaAplicable (hayEspecialidadEnElCapituloVI : Bool) : ReglaAplicable :=
  if hayEspecialidadEnElCapituloVI then .especialidadDelCapituloVI else .capitulosAnteriores

/-- [LGT 177 bis.3] Sin especialidad rige la regla general del capítulo V. -/
theorem sin_especialidad_rige_la_regla_general :
    reglaAplicable false = .capitulosAnteriores := by decide
/-- [LGT 177 bis.3] Con especialidad rige la del capítulo VI. -/
theorem con_especialidad_rige_el_capitulo_VI :
    reglaAplicable true = .especialidadDelCapituloVI := by decide

/-- [LGT 177 bis.4] La asistencia que se presta a otros Estados o a entidades internacionales o
supranacionales está sometida a las limitaciones de la normativa sobre asistencia mutua. -/
def sujetaALasLimitacionesDeLaNormativa (esAsistenciaPrestada : Bool) : Bool :=
  esAsistenciaPrestada

/-- [LGT 177 bis.4] La asistencia prestada está sujeta a esas limitaciones. -/
theorem la_asistencia_prestada_esta_limitada :
    sujetaALasLimitacionesDeLaNormativa true = true := by decide

/-- [LGT 177 ter.1] ¿Puede transmitirse a un tercer Estado o entidad la información facilitada conforme
al apartado 1? Sólo si la Administración lo autoriza expresamente; en otro caso puede oponerse. -/
def transmisibleATercero (autorizacionExpresa : Bool) : Bool :=
  autorizacionExpresa

/-- [LGT 177 ter.1] Sin autorización expresa no hay transmisión a un tercer Estado. -/
theorem sin_autorizacion_expresa_no_hay_transmision :
    transmisibleATercero false = false := by decide

/-- [LGT 177 ter.2] La información recibida tiene carácter reservado del art. 95.1; la cesión a terceros
exige que la normativa del Estado o entidad que la facilitó permita su utilización para fines similares,
salvo que la normativa sobre asistencia disponga otra cosa. -/
def cesibleATerceros (laNormativaDelQueLaFacilitoPermiteFinesSimilares
    laNormativaSobreAsistenciaDisponeOtraCosa : Bool) : Bool :=
  laNormativaDelQueLaFacilitoPermiteFinesSimilares || laNormativaSobreAsistenciaDisponeOtraCosa

/-- [LGT 177 ter.2] Sin permiso del Estado de origen ni previsión de la normativa de asistencia, no hay
cesión a terceros. -/
theorem sin_permiso_del_estado_de_origen_no_hay_cesion :
    cesibleATerceros false false = false := by decide
/-- [LGT 177 ter.2] El permiso del Estado de origen basta. -/
theorem el_permiso_del_estado_de_origen_basta : cesibleATerceros true false = true := by decide

/-- [LGT 177 quáter.1] Presencia de funcionarios del Estado requirente en España. -/
structure PresenciaDeFuncionarios where
  /-- Autorización de la autoridad competente española. -/
  autorizacionDeLaAutoridadEspanola : Bool := false
  /-- Acuerdo entre los Estados. -/
  acuerdoEntreLosEstados : Bool := false
  /-- La actuación se realiza conforme a la normativa española. -/
  conformeALaNormativaEspanola : Bool := true
  deriving Repr

/-- [LGT 177 quáter.1] Los funcionarios del Estado requirente pueden estar presentes previa autorización
de la autoridad competente española o previo acuerdo entre los Estados, actuando conforme a la normativa
española. -/
def PresenciaDeFuncionarios.procede (p : PresenciaDeFuncionarios) : Prop :=
  (p.autorizacionDeLaAutoridadEspanola = true ∨ p.acuerdoEntreLosEstados = true) ∧
    p.conformeALaNormativaEspanola = true

instance (p : PresenciaDeFuncionarios) : Decidable p.procede :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ autorizacionDeLaAutoridadEspanola := true } : PresenciaDeFuncionarios).procede := by
  decide
example : ¬ ({} : PresenciaDeFuncionarios).procede := by decide
example : ¬ ({ acuerdoEntreLosEstados := true, conformeALaNormativaEspanola := false } :
    PresenciaDeFuncionarios).procede := by
  decide

/-- [LGT 177 quáter.2] Presencia de funcionarios españoles en otros Estados. -/
structure PresenciaDeFuncionariosEspanoles where
  /-- En el marco de una petición de asistencia efectuada por la Agencia Estatal de Administración
  Tributaria. -/
  peticionDeLaAgenciaEstatal : Bool := true
  /-- Actuando en los términos establecidos en la normativa sobre asistencia mutua. -/
  enLosTerminosDeLaNormativaDeAsistencia : Bool := true
  deriving Repr

/-- [LGT 177 quáter.2] Los funcionarios designados por la autoridad competente española pueden estar
presentes en otros Estados o participar por medios electrónicos en el marco de las peticiones de
asistencia efectuadas por la Agencia Estatal de Administración Tributaria, en los términos de la
normativa sobre asistencia mutua. -/
def PresenciaDeFuncionariosEspanoles.procede (p : PresenciaDeFuncionariosEspanoles) : Prop :=
  p.peticionDeLaAgenciaEstatal = true ∧ p.enLosTerminosDeLaNormativaDeAsistencia = true

instance (p : PresenciaDeFuncionariosEspanoles) : Decidable p.procede :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({} : PresenciaDeFuncionariosEspanoles).procede := by decide
example : ¬ ({ peticionDeLaAgenciaEstatal := false } : PresenciaDeFuncionariosEspanoles).procede := by
  decide
example : ¬ ({ enLosTerminosDeLaNormativaDeAsistencia := false } :
    PresenciaDeFuncionariosEspanoles).procede := by
  decide

/-- [LGT 177 quáter.1] [LGT 177 quáter.2] La presencia de funcionarios es recíproca: la del requirente en
España con autorización o acuerdo y conforme a la normativa española, y la del español en el extranjero en
los términos de la normativa de asistencia mutua. -/
theorem la_presencia_de_funcionarios_es_reciproca :
    ({ autorizacionDeLaAutoridadEspanola := true } : PresenciaDeFuncionarios).procede ∧
      ({} : PresenciaDeFuncionariosEspanoles).procede := by
  refine ⟨by decide, by decide⟩

/-- [LGT 177 quáter.3] Un control simultáneo exige actuaciones realizadas de acuerdo con otro u otros
Estados y que su objeto sea intercambiar información sobre personas o entidades de interés común o
complementario. -/
def esControlSimultaneo (deAcuerdoConOtrosEstados interesComunOComplementario : Bool) : Bool :=
  deAcuerdoConOtrosEstados && interesComunOComplementario

/-- [LGT 177 quáter.3] Una actuación aislada no es un control simultáneo. -/
theorem el_control_aislado_no_es_simultaneo : esControlSimultaneo false true = false := by decide
/-- [LGT 177 quáter.3] Actuando con otros Estados sobre un interés común, sí. -/
theorem el_control_conjunto_sobre_interes_comun_es_simultaneo :
    esControlSimultaneo true true = true := by decide

/-- [LGT 177 quinquies.1] Una inspección conjunta exige actuación conjunta con otro u otros Estados y
sobre personas o entidades de interés común o complementario. -/
def esInspeccionConjunta (conOtrosEstados interesComunOComplementario : Bool) : Bool :=
  conOtrosEstados && interesComunOComplementario

/-- [LGT 177 quinquies.1] Sin actuación conjunta no hay inspección conjunta. -/
theorem sin_actuacion_conjunta_no_hay_inspeccion : esInspeccionConjunta false false = false := by
  decide

/-- [LGT 177 quinquies.2] Los funcionarios españoles no pueden ejercer en el extranjero competencia alguna
que exceda de la que les confiere la legislación española. -/
def puedeEjercerCompetencia (excedeDeLaLegislacionEspanola : Bool) : Bool :=
  !excedeDeLaLegislacionEspanola

/-- [LGT 177 quinquies.2] Fuera de la competencia que la ley española les confiere, no pueden actuar. -/
theorem no_pueden_exceder_de_la_competencia_espanola :
    puedeEjercerCompetencia true = false := by decide
/-- [LGT 177 quinquies.2] Dentro de ella, sí. -/
theorem pueden_actuar_dentro_de_su_competencia : puedeEjercerCompetencia false = true := by decide

/-- [LGT 177 quinquies.3] La inspección conjunta se lleva a cabo de forma previamente acordada y
coordinada, y la Administración española nombra en todo caso un representante encargado de las relaciones
con los otros Estados. -/
structure InspeccionConjunta where
  previamenteAcordadaYCoordinada : Bool := true
  /-- Representante español encargado de las relaciones con los otros Estados. -/
  representanteNombrado : Bool := true
  /-- Las actividades se desarrollan en España. -/
  seDesarrollaEnEspana : Bool := false
  deriving Repr

/-- [LGT 177 quinquies.3] La inspección conjunta exige acuerdo y coordinación previos y el nombramiento de
representante, que en todo caso es obligatorio. -/
def InspeccionConjunta.valida (i : InspeccionConjunta) : Prop :=
  i.previamenteAcordadaYCoordinada = true ∧ i.representanteNombrado = true

instance (i : InspeccionConjunta) : Decidable i.valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({} : InspeccionConjunta).valida := by decide
example : ¬ ({ representanteNombrado := false } : InspeccionConjunta).valida := by decide
example : ¬ ({ previamenteAcordadaYCoordinada := false } : InspeccionConjunta).valida := by decide

/-- [LGT 177 quinquies.4] El informe final de la inspección conjunta se notifica a los obligados
tributarios en el plazo de 60 días naturales desde su emisión. -/
def seNotificaEnPlazoElInforme (diasNaturalesDesdeLaEmision : Nat) : Bool :=
  diasNaturalesDesdeLaEmision ≤ 60

/-- [LGT 177 quinquies.4] Sesenta días naturales es el plazo; al sexagésimo primero se ha agotado. -/
theorem el_informe_final_se_notifica_en_sesenta_dias :
    seNotificaEnPlazoElInforme 60 = true ∧ seNotificaEnPlazoElInforme 61 = false := by
  refine ⟨by decide, by decide⟩

/-- [LGT 177 sexies.1] Agotados dos meses desde el envío de la solicitud de notificación al otro Estado
sin notificación ni respuesta sobre su fecha, la Administración puede notificar por comparecencia
(art. 112). -/
def procedeLaComparecencia (mesesDesdeElEnvio : Nat) (hayNotificacionORespuesta : Bool) : Bool :=
  !hayNotificacionORespuesta && 2 ≤ mesesDesdeElEnvio

/-- [LGT 177 sexies.1] Antes de los dos meses no cabe la comparecencia. -/
theorem antes_de_dos_meses_no_hay_comparecencia : procedeLaComparecencia 1 false = false := by decide
/-- [LGT 177 sexies.1] A los dos meses sin notificación ni respuesta, sí. -/
theorem a_los_dos_meses_sin_respuesta_hay_comparecencia :
    procedeLaComparecencia 2 false = true := by decide
/-- [LGT 177 sexies.1] Con respuesta de la autoridad requerida, no. -/
theorem con_respuesta_no_hay_comparecencia : procedeLaComparecencia 2 true = false := by decide

/-- [LGT 177 sexies.1] Producida una doble notificación, se considera fecha de notificación la de la
efectuada en primer lugar, que es la primera de la lista de comunicaciones recibidas. -/
def fechaDeLaDobleNotificacion (fechasDeLasNotificaciones : List Nat) : Option Nat :=
  fechasDeLasNotificaciones.head?

/-- [LGT 177 sexies.1] Con dos notificaciones vale la primera fecha, no la menor. -/
theorem la_doble_notificacion_toma_la_primera :
    fechaDeLaDobleNotificacion [10, 20] = some 10 ∧
      fechaDeLaDobleNotificacion [20, 10] = some 20 := by
  refine ⟨by decide, by decide⟩

/-- [LGT 177 sexies.2] Notificación en España de documentos de otro Estado o de entidades internacionales
en el marco de la asistencia mutua. -/
structure NotificacionRecibida where
  /-- Se intentó en el domicilio fiscal o en el lugar señalado por la autoridad extranjera. -/
  intentadaEnDomicilioFiscalOEnElLugarSenalado : Bool := true
  /-- La imposibilidad de notificar es imputable a la Administración tributaria. -/
  imposiblePorCausaImputableALaAdministracion : Bool := false
  deriving Repr

/-- [LGT 177 sexies.2] Si no es posible la notificación al interesado por causas no imputables a la
Administración e intentada en el domicilio fiscal o en el lugar señalado por la autoridad extranjera, se
aplica el art. 112. -/
def procedeElArticulo112 (n : NotificacionRecibida) : Prop :=
  n.intentadaEnDomicilioFiscalOEnElLugarSenalado = true ∧
    n.imposiblePorCausaImputableALaAdministracion = false

instance (n : NotificacionRecibida) : Decidable (procedeElArticulo112 n) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : procedeElArticulo112 {} := by decide
example : ¬ procedeElArticulo112 { intentadaEnDomicilioFiscalOEnElLugarSenalado := false } := by decide

/-- [LGT 177 sexies.2] [LGT 177 nonies.3] Los documentos objeto de notificación y los que acompañan al
instrumento de ejecución se remiten al destinatario en la lengua en que los recibe la Administración
tributaria, salvo que la normativa sobre asistencia mutua establezca otra cosa. -/
def seRemiteEnLaLenguaDeRecepcion (laNormativaSobreAsistenciaEstableceOtraCosa : Bool) : Bool :=
  !laNormativaSobreAsistenciaEstableceOtraCosa

/-- [LGT 177 sexies.2] Sin previsión en contrario, los documentos se remiten en la lengua recibida. -/
theorem los_documentos_se_remiten_en_la_lengua_recibida :
    seRemiteEnLaLenguaDeRecepcion false = true := by decide

/-- [LGT 177 septies] Medio de comunicación preferente: en defecto de regulación específica, los medios
electrónicos, informáticos y telemáticos. -/
inductive MedioDeComunicacion where
  | electronico
  | papel
  deriving Repr, DecidableEq

/-- [LGT 177 septies] Sin regulación específica, el medio preferente es el electrónico. -/
def medioPreferente (hayRegulacionEspecifica : Bool) : Option MedioDeComunicacion :=
  if hayRegulacionEspecifica then none else some .electronico

/-- [LGT 177 septies] En defecto de regulación específica se usan preferentemente medios electrónicos. -/
theorem en_defecto_de_regulacion_se_usa_el_electronico :
    medioPreferente false = some .electronico := by decide
/-- [LGT 177 septies] Con regulación específica, rige la que regule la asistencia en cada caso. -/
theorem con_regulacion_especifica_rige_esa_regulacion :
    medioPreferente true = none := by decide

/-- [LGT 177 octies] Vías de recaudación de las deudas en el ámbito de la asistencia mutua: el pago en
los términos de los arts. 62.6 y 65.6 y, en su caso, las normas del procedimiento de apremio. -/
inductive ViaAsistenciaMutua where
  | pagoEnLosTerminosDeLosArts62_6Y65_6
  | procedimientoDeApremio
  deriving Repr, DecidableEq

/-- [LGT 177 octies] Vías disponibles en la asistencia mutua. -/
def viasDeRecaudacionEnAsistenciaMutua : List ViaAsistenciaMutua :=
  [.pagoEnLosTerminosDeLosArts62_6Y65_6, .procedimientoDeApremio]

/-- [LGT 177 octies] La asistencia mutua recauda también por el procedimiento de apremio. -/
theorem la_asistencia_mutua_recauda_por_apremio :
    viasDeRecaudacionEnAsistenciaMutua.any (· == .procedimientoDeApremio) = true := by decide
/-- [LGT 177 octies] Y mediante el pago en los términos de los arts. 62.6 y 65.6. -/
theorem la_asistencia_mutua_recauda_por_pago :
    viasDeRecaudacionEnAsistenciaMutua.any (· == .pagoEnLosTerminosDeLosArts62_6Y65_6) = true := by
  decide

/-- [LGT 177 nonies.1] Es instrumento de ejecución el que, en virtud de las normas de asistencia mutua,
habilita para el ejercicio de las actuaciones recaudatorias del capítulo V. -/
def esInstrumentoDeEjecucion (habilitaParaLasActuacionesRecaudatorias : Bool) : Bool :=
  habilitaParaLasActuacionesRecaudatorias

/-- [LGT 177 nonies.2] El instrumento de ejecución se asimila a la providencia de apremio y tiene su misma
fuerza ejecutiva. -/
theorem el_instrumento_se_asimila_a_la_providencia :
    TituloEjecutivo.instrumentoDeEjecucion.fuerzaDeSentencia =
      TituloEjecutivo.providenciaDeApremio.fuerzaDeSentencia := rfl

/-- [LGT 177 nonies.4] Ni el instrumento de ejecución ni los documentos que lo acompañan están sujetos a
acto alguno de reconocimiento, adición o sustitución, salvo que la normativa sobre asistencia mutua
establezca otra cosa. -/
def sujetoAReconocimiento (laNormativaSobreAsistenciaEstableceOtraCosa : Bool) : Bool :=
  laNormativaSobreAsistenciaEstableceOtraCosa

/-- [LGT 177 nonies.4] «En ningún caso» se reconoce, añade o sustituye el instrumento recibido. -/
theorem en_ningun_caso_se_reconoce_el_instrumento :
    sujetoAReconocimiento false = false := by decide
/-- [LGT 177 nonies.4] Sólo si la propia normativa de asistencia lo prevé. -/
theorem solo_si_la_normativa_lo_prevé_se_reconoce :
    sujetoAReconocimiento true = true := by decide

/-- [LGT 177 decies] [LGT 177 undecies] Actuaciones de la Administración española en el ámbito de la
asistencia mutua susceptibles de oposición y de revisión. -/
inductive ActuacionDeAsistencia where
  | instrumentoDeEjecucion
  | diligenciaDeEmbargo
  | otrasActuaciones
  deriving Repr, DecidableEq

/-- [LGT 177 decies] Contra el instrumento de ejecución no son admisibles los motivos del art. 167.3, ni
siquiera los que valdrían contra una providencia de apremio española; [LGT 177 undecies.1] contra las
diligencias de embargo sólo los del art. 170.3; [LGT 177 undecies.2] contra el resto de actuaciones, los
motivos que deriven de la LGT y su normativa de desarrollo. -/
def admisibleLaOposicion (a : ActuacionDeAsistencia) (m : MotivoOposicion) : Bool :=
  match a with
  | .instrumentoDeEjecucion => false
  | .diligenciaDeEmbargo => m.admisibleContraLaDiligencia
  | .otrasActuaciones => true

/-- [LGT 177 decies] Contra el instrumento de ejecución no cabe ninguno de los motivos del art. 167.3. -/
theorem contra_el_instrumento_no_cabe_ningun_motivo_del_167_3 (m : MotivoOposicion) :
    admisibleLaOposicion .instrumentoDeEjecucion m = false := by
  cases m <;> rfl

/-- [LGT 177 decies] La prescripción del derecho a exigir el pago, que se opone a la providencia de
apremio española, no se opone al instrumento de ejecución. -/
theorem la_prescripcion_no_se_opone_al_instrumento :
    MotivoOposicion.prescripcionDelDerecho.admisibleContraLaProvidencia = true ∧
      admisibleLaOposicion .instrumentoDeEjecucion MotivoOposicion.prescripcionDelDerecho = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 177 undecies.1] Contra las diligencias de embargo dictadas al amparo de la asistencia mutua valen
exactamente los motivos del art. 170.3. -/
theorem contra_las_diligencias_valen_los_mismos_motivos (m : MotivoOposicion) :
    admisibleLaOposicion .diligenciaDeEmbargo m = m.admisibleContraLaDiligencia := by
  rfl

/-- [LGT 177 undecies.2] Contra el resto de actuaciones derivadas de una solicitud de cobro recibida son
oponibles los motivos que deriven de la LGT y su normativa de desarrollo. -/
theorem contra_el_resto_caben_los_motivos_de_la_ley (m : MotivoOposicion) :
    admisibleLaOposicion .otrasActuaciones m = true := by
  cases m <;> rfl

/-- [LGT 177 duodecies.1] [LGT 177 duodecies.2] Quién revisa cada actuación. -/
inductive RevisorCompetente where
  /-- El Estado o entidad internacional o supranacional requirente. -/
  | estadoRequirente
  /-- Los órganos revisores establecidos en la LGT y su normativa de desarrollo. -/
  | organosRevisoresEspanoles
  deriving Repr, DecidableEq

/-- [LGT 177 duodecies.1] El instrumento de ejecución lo revisa el Estado requirente, salvo que las normas
de asistencia establezcan otra cosa; [LGT 177 duodecies.2] las diligencias de embargo y las demás
actuaciones derivadas de una solicitud de cobro, los órganos revisores españoles. -/
def revisorDeLaActuacion : ActuacionDeAsistencia → RevisorCompetente
  | .instrumentoDeEjecucion => .estadoRequirente
  | .diligenciaDeEmbargo => .organosRevisoresEspanoles
  | .otrasActuaciones => .organosRevisoresEspanoles

/-- [LGT 177 duodecies.1] El instrumento de ejecución se revisa ante el Estado requirente. -/
theorem el_instrumento_lo_revisa_el_estado_requirente :
    revisorDeLaActuacion .instrumentoDeEjecucion = .estadoRequirente := rfl
/-- [LGT 177 duodecies.2] Las diligencias de embargo se revisan ante los órganos españoles. -/
theorem las_diligencias_las_revisan_los_organos_espanoles :
    revisorDeLaActuacion .diligenciaDeEmbargo = .organosRevisoresEspanoles := rfl

/-- [LGT 177 decies] [LGT 177 duodecies.1] Lo que no se puede oponer en España es justamente lo que revisa
el Estado requirente: la defensa contra el instrumento se plantea ante quien lo dictó. -/
theorem lo_no_oponible_en_espana_lo_revisa_el_requirente :
    admisibleLaOposicion .instrumentoDeEjecucion MotivoOposicion.extincionTotalDeLaDeuda = false ∧
      revisorDeLaActuacion .instrumentoDeEjecucion = .estadoRequirente := by
  refine ⟨rfl, rfl⟩

/-- [LGT 177 terdecies] Circunstancias del litigio o del procedimiento amistoso que pueden suspender el
procedimiento de recaudación instado al amparo de la asistencia mutua. -/
structure LitigioEnAsistenciaMutua where
  /-- El Estado requirente comunica el litigio, o el interesado lo comunica y lo acredita
  fehacientemente. -/
  comunicadoYAcreditado : Bool := true
  /-- El litigio puede afectar al crédito respecto del cual se solicitó la asistencia. -/
  puedeAfectarAlCredito : Bool := true
  /-- El Estado requirente manifiesta su voluntad a favor de la ejecución. -/
  manifiestaSuVoluntadDeEjecutar : Bool := false
  /-- Alguno de los Estados intervinientes ha iniciado un procedimiento amistoso. -/
  procedimientoAmistosoIniciado : Bool := false
  /-- Existen indicios racionales de que el cobro se verá frustrado o gravemente dificultado. -/
  indiciosDeFrustracionDelCobro : Bool := false
  /-- [LGT 177 terdecies.3] La normativa sobre asistencia mutua establece otra cosa, que prevalece sobre
  la suspensión por procedimiento amistoso. -/
  normativaAsistenciaMutuaEstableceOtraCosa : Bool := false
  deriving Repr

/-- [LGT 177 terdecies.1] La suspensión por litigio se acuerda de oficio, pero no se acuerda o queda sin
efecto si el Estado requirente manifiesta su voluntad a favor de la ejecución. -/
def suspendePorLitigio (l : LitigioEnAsistenciaMutua) : Bool :=
  l.comunicadoYAcreditado && l.puedeAfectarAlCredito && !l.manifiestaSuVoluntadDeEjecutar

/-- [LGT 177 terdecies.3] El procedimiento amistoso suspende la recaudación cuando alguno de los Estados o
entidades intervinientes lo ha iniciado y su resultado puede afectar al crédito, salvo que la normativa
sobre asistencia mutua establezca otra cosa; la suspensión dura hasta su conclusión, salvo que existan
indicios racionales de frustración del cobro, en cuyo caso se continúa la ejecución. -/
def suspendePorProcedimientoAmistoso (l : LitigioEnAsistenciaMutua) : Bool :=
  !l.normativaAsistenciaMutuaEstableceOtraCosa && l.procedimientoAmistosoIniciado &&
    l.puedeAfectarAlCredito && !l.indiciosDeFrustracionDelCobro

/-- [LGT 177 terdecies.2] Cuando el litigio se refiere sólo a una parte de la solicitud, la suspensión se
entiende producida sólo respecto de la parte afectada. -/
def seSuspendeSoloLaParteAfectada (elLitigioEsParcial : Bool) : Bool :=
  elLitigioEsParcial

/-- [LGT 177 terdecies.1] Un litigio comunicado que puede afectar al crédito suspende el procedimiento. -/
theorem el_litigio_sobre_el_credito_suspende : suspendePorLitigio {} = true := by decide
/-- [LGT 177 terdecies.1] La voluntad de ejecutar del requirente levanta la suspensión. -/
theorem la_voluntad_de_ejecutar_del_requirente_levanta_la_suspension :
    suspendePorLitigio { manifiestaSuVoluntadDeEjecutar := true } = false := by decide
/-- [LGT 177 terdecies.1] Sin comunicación ni acreditación del litigio no hay suspensión de oficio. -/
theorem sin_litigio_comunicado_no_hay_suspension :
    suspendePorLitigio { comunicadoYAcreditado := false } = false := by decide
/-- [LGT 177 terdecies.3] El procedimiento amistoso iniciado que puede afectar al crédito suspende el
procedimiento de recaudación. -/
theorem el_procedimiento_amistoso_suspende :
    suspendePorProcedimientoAmistoso { procedimientoAmistosoIniciado := true } = true := by decide
/-- [LGT 177 terdecies.3] Si el resultado del procedimiento amistoso no puede afectar al crédito, no hay
suspensión. -/
theorem sin_afeccion_al_credito_no_suspende_el_procedimiento_amistoso :
    suspendePorProcedimientoAmistoso
      { procedimientoAmistosoIniciado := true, puedeAfectarAlCredito := false } = false := by decide
/-- [LGT 177 terdecies.3] «Salvo que la normativa sobre asistencia mutua establezca otra cosa»: esa norma
desplaza la suspensión. -/
theorem la_normativa_de_asistencia_mutua_desplaza_la_suspension :
    suspendePorProcedimientoAmistoso
      { procedimientoAmistosoIniciado := true, normativaAsistenciaMutuaEstableceOtraCosa := true } =
        false := by decide
/-- [LGT 177 terdecies.3] Los indicios de frustración del cobro permiten continuar la ejecución. -/
theorem los_indicios_de_frustracion_permiten_continuar :
    suspendePorProcedimientoAmistoso
      { procedimientoAmistosoIniciado := true, indiciosDeFrustracionDelCobro := true } = false := by
  decide
/-- [LGT 177 terdecies.2] Con un litigio parcial la suspensión alcanza sólo a la parte afectada y se
continúa con la ejecución de la no afectada. -/
theorem el_litigio_parcial_suspende_solo_su_parte :
    seSuspendeSoloLaParteAfectada true = true ∧ seSuspendeSoloLaParteAfectada false = false := by
  refine ⟨rfl, rfl⟩

/-- [LGT 177 quaterdecies] Causas de terminación de los procedimientos de recaudación tramitados al amparo
de la asistencia mutua: las del art. 173 y, además, la modificación o la retirada de la petición de cobro
por el Estado o entidad requirente. -/
inductive CausaTerminacionEnAsistenciaMutua where
  | pagoDeLaCantidadDebida
  | creditoDeclaradoIncobrable
  | extincionPorOtraCausa
  | modificacionDeLaPeticionDeCobro
  | retiradaDeLaPeticionDeCobro
  deriving Repr, DecidableEq

/-- [LGT 177 quaterdecies] Las dos causas propias de la asistencia mutua. -/
def CausaTerminacionEnAsistenciaMutua.esPropiaDeLaAsistenciaMutua :
    CausaTerminacionEnAsistenciaMutua → Bool
  | .modificacionDeLaPeticionDeCobro => true
  | .retiradaDeLaPeticionDeCobro => true
  | .pagoDeLaCantidadDebida => false
  | .creditoDeclaradoIncobrable => false
  | .extincionPorOtraCausa => false

/-- [LGT 177 quaterdecies] La retirada de la petición de cobro termina el procedimiento. -/
theorem la_retirada_de_la_peticion_termina_el_procedimiento :
    CausaTerminacionEnAsistenciaMutua.retiradaDeLaPeticionDeCobro.esPropiaDeLaAsistenciaMutua =
      true := rfl
/-- [LGT 173] [LGT 177 quaterdecies] Las tres causas del art. 173 siguen valiendo en la asistencia mutua y
se les añaden las dos propias. -/
theorem las_causas_de_terminacion_se_acumulan :
    [CausaTerminacionEnAsistenciaMutua.pagoDeLaCantidadDebida,
        CausaTerminacionEnAsistenciaMutua.creditoDeclaradoIncobrable,
        CausaTerminacionEnAsistenciaMutua.extincionPorOtraCausa].all
        (fun c => !c.esPropiaDeLaAsistenciaMutua) = true ∧
      [CausaTerminacionEnAsistenciaMutua.modificacionDeLaPeticionDeCobro,
        CausaTerminacionEnAsistenciaMutua.retiradaDeLaPeticionDeCobro].all
        CausaTerminacionEnAsistenciaMutua.esPropiaDeLaAsistenciaMutua = true := by
  refine ⟨by decide, by decide⟩

end LeyEspanola.LGT.Recaudacion
