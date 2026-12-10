import LeyEspanola.LGT.Tipos

/-!
# LGT: normas comunes sobre actuaciones y procedimientos tributarios (arts. 83 a 116)

Ley 58/2003, de 17 de diciembre, General Tributaria. Se formalizan el Título III, Capítulo I
(arts. 83 a 96) y el Capítulo II (arts. 97 a 116) sobre el texto consolidado de
`fuentes/es/BOE-A-2003-23186.md` (BOE-A-2003-23186, última actualización 25/11/2026).

Se formaliza:
* el ámbito de la aplicación de los tributos, con la asistencia mutua dentro de él ([LGT 83.1]), la
  separación entre aplicar los tributos y resolver las reclamaciones económico-administrativas
  ([LGT 83.2]), los procedimientos a través de los que se desarrolla ([LGT 83.3]) y la estructura
  propia de cada Administración ([LGT 83.4]);
* la competencia territorial por disposición publicada o, en su defecto, por el domicilio fiscal
  ([LGT 84]);
* el deber de información y asistencia y sus instrumentos ([LGT 85.1], [LGT 85.2]), la difusión
  durante el primer trimestre ([LGT 86.1]), el convenio de publicación en lenguas cooficiales
  ([LGT 86.3]), la gratuidad del acceso por internet ([LGT 86.4]) y las actuaciones de información
  con supresión de los datos identificativos ([LGT 87.1], [LGT 87.2], [LGT 87.3]);
* las consultas tributarias escritas: quién puede formularlas y con qué alcance ([LGT 88.1],
  [LGT 88.3]), la exigencia de formularlas antes de terminar el plazo ([LGT 88.2]), el archivo de
  las que no reúnen requisitos ([LGT 88.4]), la competencia para contestarlas ([LGT 88.5]) y el
  plazo de seis meses con la regla de que el silencio no implica aceptación ([LGT 88.6]);
* los efectos vinculantes de la contestación, con las condiciones de vigencia, identidad de hechos y
  exclusión de los procedimientos ya iniciados ([LGT 89.1], [LGT 89.2]), la no interrupción de
  plazos ([LGT 89.3]) y la irrecurribilidad de la contestación ([LGT 89.4]);
* la información previa sobre valoración de inmuebles, vinculante tres meses, y su falta de
  contestación, que no acepta el valor propuesto ([LGT 90.1], [LGT 90.2], [LGT 90.3]);
* los acuerdos previos de valoración: admisión, comprobación de los hechos, forma del acuerdo, la
  aceptación por silencio, la vigencia máxima de tres años y la irrecurribilidad ([LGT 91.1] a
  [LGT 91.6]);
* la colaboración social: sujetos, aspectos que exigen autorización previa del obligado y
  habilitación de medios electrónicos ([LGT 92.1] a [LGT 92.4]);
* el deber de información y su ejecución por requerimiento individualizado, con el secreto bancario
  excluido como excusa, la autorización previa para movimientos de cuentas y los límites del
  artículo ([LGT 93.1] a [LGT 93.5]);
* las autoridades y entidades sometidas al deber de informar y colaborar, con los juzgados y el
  secreto sumarial, y la cesión de datos sin consentimiento del afectado ([LGT 94.1] a [LGT 94.5]);
* el carácter reservado de los datos con trascendencia tributaria: usos permitidos, las quince
  finalidades de cesión, la preferencia de medios electrónicos, la falta disciplinaria muy grave,
  la excepción de publicidad de la Unión Europea, el régimen de retenedores y la asistencia mutua
  ([LGT 95.1] a [LGT 95.6]);
* la publicidad de situaciones de incumplimiento relevante: umbral de 600.000 euros, deudas no
  pagadas en voluntario ni aplazadas o suspendidas, plazo del art. 62.2 para responsables
  solidarios, contenido del listado, fecha de referencia, propuesta y alegaciones de 10 días,
  exclusión por pago íntegro, publicación en el primer semestre y durante tres meses, órgano
  competente, fecha de referencia congelada, no interrupción de la prescripción y fin de la vía
  administrativa ([LGT 95bis.1] a [LGT 95bis.7]);
* la utilización de medios electrónicos: relación con la Administración, identificación de órganos
  en actuaciones automatizadas, aprobación previa de programas y validez del documento electrónico
  ([LGT 96.2] a [LGT 96.5]);
* el orden de fuentes de los procedimientos tributarios ([LGT 97]);
* la iniciación y sus documentos, con el contenido mínimo y los modelos normalizados ([LGT 98.1] a
  [LGT 98.4]);
* el desarrollo de las actuaciones: rechazo de documentos, certificaciones, copias del expediente,
  acceso a expedientes concluidos, prueba sin período específico, clases de documentos y la
  prohibición de propuestas de liquidación en diligencias, y el trámite de alegaciones de 10 a 15
  días ([LGT 99.1] a [LGT 99.9]);
* las causas de terminación y la resolución automatizada ([LGT 100.1], [LGT 100.2]);
* las liquidaciones: concepto, no sujeción a los datos del obligado, carácter provisional o
  definitivo y los supuestos de liquidación provisional en el procedimiento inspector ([LGT 101.1]
  a [LGT 101.4]);
* el contenido de la notificación de la liquidación y la motivación exigible, la notificación
  colectiva por edictos y la dispensa de notificación expresa ([LGT 102.1] a [LGT 102.4]);
* la obligación de resolver con sus excepciones y la motivación de los actos ([LGT 103.1] a
  [LGT 103.3]);
* los plazos de resolución: máximo de seis meses con las excepciones legales y comunitarias, el
  cómputo, la exclusión del apremio, el intento de notificación suficiente, las dilaciones e
  interrupciones, el silencio en procedimientos a instancia y de oficio, la advertencia de
  caducidad por paralización de tres meses y la caducidad que no prescribe ni interrumpe pero cuyas
  pruebas conservan valor ([LGT 104.1] a [LGT 104.5]);
* la carga de la prueba y la designación de pruebas en poder de la Administración ([LGT 105.1],
  [LGT 105.2]), los medios y su valoración, la factura como prueba no privilegiada y los requisitos
  formales de deducibilidad ([LGT 106.1] a [LGT 106.4]), el valor probatorio de las diligencias
  ([LGT 107.1], [LGT 107.2]) y las presunciones, con la titularidad registral, los datos de
  terceros y la distribución lineal ([LGT 108.1] a [LGT 108.5]);
* las notificaciones: régimen, lugar, personas legitimadas, rechazo y notificación por
  comparecencia con sus dos intentos, publicación en el «Boletín Oficial del Estado» y plazo de 15
  días naturales ([LGT 109], [LGT 110.1], [LGT 110.2], [LGT 111.1], [LGT 111.2], [LGT 112.1] a
  [LGT 112.3]);
* la entrada en el domicilio constitucionalmente protegido, con consentimiento o autorización
  judicial motivada en finalidad, necesidad y proporcionalidad ([LGT 113]);
* la denuncia pública, su archivo y la falta de legitimación del denunciante ([LGT 114.1] a
  [LGT 114.3]);
* las potestades de comprobación e investigación, su alcance sobre ejercicios prescritos, la
  calificación independiente y el carácter provisional de los beneficios condicionados
  ([LGT 115.1] a [LGT 115.3]);
* el Plan de control tributario, reservado pero con criterios generales publicables ([LGT 116]).

No formalizado:
- [LGT 86.2] no formalizado: manda difundir «periódicamente» las contestaciones y resoluciones «de
  mayor trascendencia»; la ley no fija periodicidad, y la trascendencia queda a la apreciación de la
  Administración, de modo que no hay regla comprobable.
- [LGT 88.7] no formalizado: remite la tramitación y contestación de las consultas al reglamento,
  sin fijar ningún requisito material en la ley.
- [LGT 88.8] no formalizado: remite las consultas sobre normativa aduanera comunitaria al Código
  Aduanero Comunitario, norma que no forma parte de este texto.
- [LGT 96.1] no formalizado: manda «promover» el uso de medios electrónicos, un mandato de medios
  sin regla de conducta comprobable.

Simplificaciones:
* Los plazos se cuentan en la unidad que el precepto emplea (meses o días) sin convertir meses en
  días: el texto no da equivalencia, y convertirla habría inventado una cifra.
  Caso: el plazo de seis meses del art. 88.6 se comprueba con el número de meses transcurridos
  (5 meses está en plazo y 7 no), sin decidir si son 180 o 182 días.
  Fuente: LGT arts. 88.6, 90.2, 91.5 y 104.1, que fijan los plazos en meses, y Ley 39/2015, de 1
  de octubre, art. 30 (cómputo de plazos: los señalados por meses se cuentan de fecha a fecha, sin
  equivalencia en días).
* El módulo no distingue el sentido de los días (hábiles o naturales) en el trámite de alegaciones
  del art. 99.8, porque solo comprueba su número.
  Caso: un trámite de 12 días de alegaciones está dentro del margen de 10 a 15 con cualquiera de las
  dos lecturas, y uno de 9 días queda fuera también con las dos.
  Fuente: LGT 99.8 (no califica los días) y Ley 39/2015, de 1 de octubre, art. 30 (cómputo de
  plazos por días).
* La remisión del art. 94.5 a la Ley Orgánica 15/1999, de protección de datos, se registra como
  regla de no exigencia de consentimiento sin modelar la norma de protección de datos, derogada y
  sustituida por la Ley Orgánica 3/2018.
  Caso: una cesión de datos amparada en el art. 94.1 es válida sin consentimiento del afectado,
  igual antes y después de la entrada en vigor de la Ley Orgánica 3/2018.
  Fuente: LGT 94.5; Ley Orgánica 3/2018, disposición derogatoria única.

Interpretaciones:
* El art. 84 exige que la disposición organizativa se publique en el boletín oficial; una
  disposición no publicada no atribuye competencia y se aplica la regla del domicilio fiscal.
  Caso: la Administración dicta la disposición de reparto y no la publica: el órgano competente es
  el del domicilio fiscal del obligado.
  Fuente: LGT 84, párrafo primero («deberá ser objeto de publicación en el boletín oficial
  correspondiente») y párrafo segundo («en defecto de disposición expresa»).
* La falta de contestación a una consulta no impide que la contestación tardía vincule, porque el
  art. 89.1 condiciona la vinculación a que la consulta se hubiera formulado en plazo, no a que se
  contestara en plazo.
  Caso: la Administración contesta a los ocho meses una consulta formulada antes de presentar la
  autoliquidación: la contestación vincula en sus términos.
  Fuente: LGT 89.1, párrafo segundo, y LGT 88.6 (que no anuda la vinculación al plazo de
  contestación).
-/

namespace LeyEspanola.LGT.NormasComunesProcedimientos

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 101.3.b frente al art. 101.4.c: cuando la normativa del tributo otorga carácter
  definitivo a una liquidación dictada al amparo del art. 250.2, el «en todo caso tendrán el
  carácter de provisionales» del art. 101.4.c prevalece (`true`, lectura adoptada) o cede ante la
  regla general del art. 101.3.b (`false`).
  Caso: una liquidación dictada en el procedimiento inspector con comprobación de la totalidad de
  los elementos y al amparo del art. 250.2: con `true` es provisional; con `false`, definitiva.
  Fuente: LGT 101.3.b («las demás a las que la normativa tributaria otorgue tal carácter»), 101.4.c
  («en todo caso tendrán el carácter de provisionales las liquidaciones dictadas al amparo de lo
  dispuesto en el artículo 250.2») y 250.2. -/
  liquidacionDel250SiempreProvisional : Bool := true
  /-- Art. 99.7: la diligencia que contiene una propuesta de liquidación es nula; se discute si la
  nulidad alcanza a todo el procedimiento (`true`) o solo a la propuesta insertada (`false`,
  lectura adoptada).
  Caso: el inspector extiende una diligencia en la que anuncia la cuota que va a proponer: con
  `false` decae la propuesta y el procedimiento sigue; con `true` se pierde el procedimiento entero.
  Fuente: LGT 99.7 («las diligencias no podrán contener propuestas de liquidaciones tributarias») y
  107.1 (la diligencia hace prueba de los hechos que motivan su formalización, no de propuestas). -/
  propuestaEnDiligenciaAnulaElProcedimiento : Bool := false

/-! ## Título III, Capítulo I. Principios generales (arts. 83 a 96) -/

/-! ### Sección 1.ª Procedimientos tributarios (arts. 83 y 84) -/

/-- Administraciones tributarias que el Título III menciona como titulares de competencias. -/
inductive Administracion where
  | estado
  | comunidadAutonoma
  | entidadLocal
  deriving Repr, DecidableEq

/-- Actividades que el art. 83.1 incluye en la aplicación de los tributos. -/
inductive ActividadAplicacion where
  | informacionYAsistencia
  | gestion
  | inspeccion
  | recaudacion
  | actuacionDelObligado
  | asistenciaMutua
  deriving Repr, DecidableEq

/-- [LGT 83.1] Todas las actividades enumeradas forman parte de la aplicación de los tributos y
ninguna queda fuera; las del párrafo segundo realizadas en el marco de la asistencia mutua también
se consideran aplicación de los tributos. -/
def EnElAmbitoDeAplicacion (a : ActividadAplicacion) : Bool :=
  match a with
  | .informacionYAsistencia => true
  | .gestion => true
  | .inspeccion => true
  | .recaudacion => true
  | .actuacionDelObligado => true
  | .asistenciaMutua => true

theorem asistencia_mutua_es_aplicacion_de_los_tributos :
    EnElAmbitoDeAplicacion .asistenciaMutua = true := by decide

theorem la_actuacion_del_obligado_esta_en_el_ambito :
    EnElAmbitoDeAplicacion .actuacionDelObligado = true := by decide

/-- Funciones que el art. 83.2 quiere separadas. -/
inductive Funcion where
  | aplicacionDeLosTributos
  | resolucionDeReclamaciones
  deriving Repr, DecidableEq

/-- [LGT 83.2] Las funciones de aplicación de los tributos se ejercen de forma separada de la
resolución de las reclamaciones económico-administrativas, de modo que un mismo órgano solo puede
acumular funciones iguales. -/
def Acumulables (f g : Funcion) : Prop := f = g

instance (f g : Funcion) : Decidable (Acumulables f g) := by
  unfold Acumulables
  infer_instance

theorem aplicar_y_revisar_no_se_acumulan :
    ¬ Acumulables .aplicacionDeLosTributos .resolucionDeReclamaciones := by decide

theorem dos_veces_aplicar_si_se_acumula :
    Acumulables .aplicacionDeLosTributos .aplicacionDeLosTributos := by decide

/-- Procedimientos a través de los que se desarrolla la aplicación de los tributos. -/
inductive ProcedimientoAplicacion where
  | gestion
  | inspeccion
  | recaudacion
  | otros
  deriving Repr, DecidableEq

/-- [LGT 83.3] La aplicación de los tributos se desarrolla a través de estos procedimientos, sin
que la enumeración deje ninguno fuera. -/
def ProcedimientosDelTitulo : List ProcedimientoAplicacion :=
  [.gestion, .inspeccion, .recaudacion, .otros]

theorem todo_procedimiento_del_titulo_esta_en_la_lista (p : ProcedimientoAplicacion) :
    p ∈ ProcedimientosDelTitulo := by
  cases p <;> decide

/-- [LGT 83.4] Corresponde a cada Administración tributaria determinar su propia estructura
administrativa para el ejercicio de la aplicación de los tributos; ninguna puede determinar la de
otra. -/
def PuedeDeterminarEstructura (quien de : Administracion) : Prop := quien = de

instance (quien de : Administracion) : Decidable (PuedeDeterminarEstructura quien de) := by
  unfold PuedeDeterminarEstructura
  infer_instance

theorem cada_administracion_determina_su_estructura (a : Administracion) :
    PuedeDeterminarEstructura a a := by
  cases a <;> decide

theorem el_estado_no_determina_la_estructura_de_una_comunidad :
    ¬ PuedeDeterminarEstructura .estado .comunidadAutonoma := by decide

/-- Criterios de atribución de la competencia territorial del art. 84. -/
inductive CriterioCompetenciaTerritorial where
  | disposicionOrganizativa
  | domicilioFiscal
  deriving Repr, DecidableEq

/-- Datos que el art. 84 exige para atribuir la competencia territorial por disposición. -/
structure RepartoCompetencial where
  /-- La Administración tributaria ha dictado, en desarrollo de sus facultades de organización, una
  disposición que atribuye la competencia en el orden territorial. -/
  hayDisposicionExpresa : Bool := false
  /-- La disposición se ha publicado en el boletín oficial correspondiente. -/
  publicadaEnElBoletinOficial : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 84] La competencia territorial se atribuye por la disposición organizativa publicada; en
defecto de disposición expresa rige el órgano funcional inferior en cuyo ámbito territorial radica el
domicilio fiscal del obligado.

Interpretación: una disposición dictada y no publicada no es «disposición expresa» a estos efectos,
porque el propio precepto exige la publicación en el boletín oficial.
Caso: la Administración aprueba el reparto y no lo publica: la competencia se atribuye por el
domicilio fiscal del obligado.
Fuente: LGT 84, párrafo primero («mediante disposición que deberá ser objeto de publicación en el
boletín oficial correspondiente») y párrafo segundo («en defecto de disposición expresa»). -/
def CriterioTerritorial (r : RepartoCompetencial) : CriterioCompetenciaTerritorial :=
  if (r.hayDisposicionExpresa = true && r.publicadaEnElBoletinOficial = true) then
    .disposicionOrganizativa
  else
    .domicilioFiscal

theorem sin_disposicion_rige_el_domicilio_fiscal :
    CriterioTerritorial {} = .domicilioFiscal := by decide

theorem una_disposicion_sin_publicar_no_atribuye_competencia :
    CriterioTerritorial { hayDisposicionExpresa := true } = .domicilioFiscal := by decide

theorem la_disposicion_publicada_atribuye_competencia (r : RepartoCompetencial)
    (h : r.hayDisposicionExpresa = true) (hp : r.publicadaEnElBoletinOficial = true) :
    CriterioTerritorial r = .disposicionOrganizativa := by
  unfold CriterioTerritorial
  exact ite_eq_left (by rw [h, hp]; decide)

/-- [LGT 84] Una disposición que no se publica deja paso al domicilio fiscal. -/
theorem la_disposicion_sin_publicar_no_atribuye (r : RepartoCompetencial)
    (hp : r.publicadaEnElBoletinOficial = false) : CriterioTerritorial r = .domicilioFiscal := by
  unfold CriterioTerritorial
  exact ite_eq_right (by rw [hp]; cases r.hayDisposicionExpresa <;> decide)

/-! ### Sección 2.ª Información y asistencia (arts. 85 a 87) -/

/-- Instrumentos de la información y asistencia del art. 85.2. -/
inductive InstrumentoAsistencia where
  | publicacionDeTextosActualizados
  | comunicacionesYActuacionesDeInformacion
  | contestacionAConsultasEscritas
  | actuacionesPreviasDeValoracion
  | asistenciaEnDeclaracionesYAutoliquidaciones
  /-- El art. 85.2 abre la lista con «entre otras». -/
  | otroInstrumento
  deriving Repr, DecidableEq

/-- [LGT 85.2] Todos los instrumentos enumerados sirven para prestar la información y asistencia del
apartado 1. La lista es abierta («entre otras»), de modo que `otroInstrumento` también cuenta. -/
def EsInstrumentoDeAsistencia (i : InstrumentoAsistencia) : Bool :=
  match i with
  | .publicacionDeTextosActualizados => true
  | .comunicacionesYActuacionesDeInformacion => true
  | .contestacionAConsultasEscritas => true
  | .actuacionesPreviasDeValoracion => true
  | .asistenciaEnDeclaracionesYAutoliquidaciones => true
  | .otroInstrumento => true

/-- [LGT 85.1] El deber de prestar la necesaria información y asistencia acerca de derechos y
obligaciones alcanza a todos los instrumentos del apartado 2. -/
def AlcanceDelDeberDeAsistencia (i : InstrumentoAsistencia) : Prop :=
  EsInstrumentoDeAsistencia i = true

instance (i : InstrumentoAsistencia) : Decidable (AlcanceDelDeberDeAsistencia i) := by
  unfold AlcanceDelDeberDeAsistencia
  infer_instance

theorem el_deber_alcanza_a_la_contestacion_de_consultas :
    AlcanceDelDeberDeAsistencia .contestacionAConsultasEscritas := by decide

theorem la_lista_del_85_2_es_abierta : AlcanceDelDeberDeAsistencia .otroInstrumento := by decide

/-- [LGT 86.1] Los textos actualizados y la relación de disposiciones se difunden durante el primer
trimestre del año. -/
def DentroDelPrimerTrimestre (mes : Nat) : Prop := 1 ≤ mes ∧ mes ≤ 3

instance (mes : Nat) : Decidable (DentroDelPrimerTrimestre mes) := by
  unfold DentroDelPrimerTrimestre
  infer_instance

example : DentroDelPrimerTrimestre 1 := by decide
example : DentroDelPrimerTrimestre 3 := by decide
example : ¬ DentroDelPrimerTrimestre 0 := by decide
example : ¬ DentroDelPrimerTrimestre 4 := by decide

/-- [LGT 86.3] La publicación en las lenguas oficiales de las comunidades autónomas exige convenio
entre la Administración tributaria del Estado y la de la comunidad. -/
def CabePublicacionEnLenguaCooficial (convenioEntreAdministraciones : Bool) : Prop :=
  convenioEntreAdministraciones = true

instance (convenioEntreAdministraciones : Bool) :
    Decidable (CabePublicacionEnLenguaCooficial convenioEntreAdministraciones) := by
  unfold CabePublicacionEnLenguaCooficial
  infer_instance

example : ¬ CabePublicacionEnLenguaCooficial false := by decide
example : CabePublicacionEnLenguaCooficial true := by decide

/-- Una publicación del art. 86: acceso por internet y precio de acceso. -/
structure Publicacion where
  /-- El acceso a la publicación se presta a través de internet. -/
  porInternet : Bool := true
  /-- Precio exigido por el acceso, en céntimos de euro. -/
  precio : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 86.4] El acceso a través de internet a las publicaciones del artículo y a la información del
art. 87 es en todo caso gratuito. -/
def AccesoPorInternetGratuito (p : Publicacion) : Prop :=
  p.porInternet = false ∨ p.precio = 0

instance (p : Publicacion) : Decidable (AccesoPorInternetGratuito p) := by
  unfold AccesoPorInternetGratuito
  infer_instance

example : AccesoPorInternetGratuito {} := by decide
example : ¬ AccesoPorInternetGratuito { precio := euros 3 } := by decide
example : AccesoPorInternetGratuito { porInternet := false, precio := euros 3 } := by decide

/-- [LGT 87.1] La Administración informa de los criterios administrativos existentes y facilita la
consulta de las bases informatizadas; las comunicaciones sobre sectores, actividades o fuentes de
renta son potestativas, y todas estas actuaciones pueden practicarse por medios electrónicos
([LGT 87.3]). -/
def InformacionDeCriteriosDebida : Bool := true

/-- [LGT 87.1] El envío de comunicaciones sobre la tributación de sectores o fuentes de renta es una
facultad, no un deber. -/
def ComunicacionesSectorialesPotestativas : Bool := true

/-- [LGT 87.3] Las actuaciones de información pueden efectuarse mediante técnicas y medios
electrónicos, informáticos y telemáticos. -/
def ActuacionDeInformacionPorMediosElectronicosAdmitida : Bool := true

theorem informar_de_los_criterios_no_es_potestativo : InformacionDeCriteriosDebida = true := rfl
theorem las_comunicaciones_sectoriales_son_potestativas :
    ComunicacionesSectorialesPotestativas = true := rfl
theorem la_informacion_puede_ser_electronica :
    ActuacionDeInformacionPorMediosElectronicosAdmitida = true := rfl

/-- [LGT 87.2] La Administración suministra, a petición de los interesados, el texto íntegro de
consultas o resoluciones suprimiendo toda referencia a los datos que permitan identificar a las
personas afectadas. -/
def TextoSuministrable (conDatosIdentificativos : Bool) : Prop := conDatosIdentificativos = false

instance (conDatosIdentificativos : Bool) : Decidable (TextoSuministrable conDatosIdentificativos) := by
  unfold TextoSuministrable
  infer_instance

example : TextoSuministrable false := by decide
example : ¬ TextoSuministrable true := by decide

/-- [LGT 87.2] con [LGT 95.1]: suministrar el texto con datos identificativos está vedado por el
carácter reservado de los datos con trascendencia tributaria, de modo que el deber del art. 87.2 solo
se cumple con el texto anonimizado. -/
theorem suministrar_con_datos_identificativos_contraviene_la_reserva :
    ¬ TextoSuministrable true := by decide

/-! ### Consultas tributarias escritas (arts. 88 y 89) -/

/-- Quién puede formular consultas según los apartados 1 y 3 del art. 88. -/
inductive Solicitante where
  | obligadoTributario
  | colegioProfesional
  | camaraOficial
  | organizacionPatronal
  | sindicato
  | asociacionDeConsumidores
  | asociacionDePersonasConDiscapacidad
  | asociacionEmpresarial
  | organizacionProfesional
  | federacionDeEntidades
  /-- Cualquier otro interesado que no sea obligado tributario ni entidad representativa. -/
  | otroInteresado
  deriving Repr, DecidableEq

/-- [LGT 88.1] [LGT 88.3] Pueden formular consultas los obligados tributarios y las entidades
representativas enumeradas en el apartado 3, incluidas las federaciones que las agrupan. -/
def PuedeFormularConsulta (s : Solicitante) : Bool :=
  match s with
  | .obligadoTributario => true
  | .colegioProfesional => true
  | .camaraOficial => true
  | .organizacionPatronal => true
  | .sindicato => true
  | .asociacionDeConsumidores => true
  | .asociacionDePersonasConDiscapacidad => true
  | .asociacionEmpresarial => true
  | .organizacionProfesional => true
  | .federacionDeEntidades => true
  | .otroInteresado => false

/-- [LGT 88.3] Las entidades representativas solo pueden consultar sobre cuestiones que afecten a la
generalidad de sus miembros o asociados. -/
def EsEntidadRepresentativa (s : Solicitante) : Bool :=
  !(s == .obligadoTributario) && !(s == .otroInteresado)

/-- [LGT 88.1] [LGT 88.3] Admisión de la consulta: hace falta legitimación y, si quien consulta es
una entidad representativa, que la cuestión afecte a la generalidad de sus miembros. -/
def ConsultaAdmisible (s : Solicitante) (afectaALaGeneralidadDeSusMiembros : Bool) : Prop :=
  PuedeFormularConsulta s = true ∧
    (EsEntidadRepresentativa s = false ∨ afectaALaGeneralidadDeSusMiembros = true)

instance (s : Solicitante) (afectaALaGeneralidadDeSusMiembros : Bool) :
    Decidable (ConsultaAdmisible s afectaALaGeneralidadDeSusMiembros) := by
  unfold ConsultaAdmisible EsEntidadRepresentativa PuedeFormularConsulta
  infer_instance

example : ConsultaAdmisible .obligadoTributario false := by decide
example : ConsultaAdmisible .sindicato true := by decide
example : ¬ ConsultaAdmisible .sindicato false := by decide
example : ¬ ConsultaAdmisible .otroInteresado true := by decide
example : ConsultaAdmisible .federacionDeEntidades true := by decide

/-- [LGT 88.1] El obligado tributario no necesita que la consulta afecte a la generalidad de nadie:
consulta por su propio régimen, clasificación o calificación. -/
theorem el_obligado_no_necesita_generalidad :
    ConsultaAdmisible .obligadoTributario false := by decide

/-- [LGT 88.3] El sindicato que consulta sobre una cuestión que afecta solo a un afiliado no está
legitimado. -/
theorem la_entidad_representativa_necesita_generalidad :
    ¬ ConsultaAdmisible .sindicato false := by decide

/-- Objetos de la consulta del art. 88.1. -/
inductive ObjetoConsulta where
  | regimenTributario
  | clasificacionTributaria
  | calificacionTributaria
  deriving Repr, DecidableEq

/-- [LGT 88.1] Los tres objetos del precepto son admisibles. -/
def ObjetoDeConsultaAdmisible (o : ObjetoConsulta) : Prop :=
  o = .regimenTributario ∨ o = .clasificacionTributaria ∨ o = .calificacionTributaria

instance (o : ObjetoConsulta) : Decidable (ObjetoDeConsultaAdmisible o) := by
  unfold ObjetoDeConsultaAdmisible
  infer_instance

theorem las_tres_materias_del_88_1_son_consultables :
    ObjetoDeConsultaAdmisible .regimenTributario ∧
      ObjetoDeConsultaAdmisible .clasificacionTributaria ∧
        ObjetoDeConsultaAdmisible .calificacionTributaria := by decide

/-- Una consulta tributaria escrita con los datos que el módulo necesita. -/
structure Consulta where
  /-- Quién la formula. -/
  solicitante : Solicitante := .obligadoTributario
  /-- La cuestión afecta a la generalidad de los miembros de la entidad que consulta. -/
  afectaALaGeneralidad : Bool := true
  /-- Materia sobre la que se consulta. -/
  objeto : ObjetoConsulta := .regimenTributario
  /-- Se formula mediante escrito dirigido al órgano competente para contestarla. -/
  porEscritoAlOrganoCompetente : Bool := true
  /-- Se formula antes de la finalización del plazo para ejercer el derecho, presentar la declaración
  o cumplir la obligación ([LGT 88.2]). -/
  antesDeLaFinalizacionDelPlazo : Bool := true
  /-- Reúne los requisitos establecidos en virtud del apartado 2. -/
  reuneLosRequisitos : Bool := true
  /-- Ha sido subsanada a requerimiento de la Administración. -/
  subsanada : Bool := false
  /-- La Administración ha contestado por escrito. -/
  contestada : Bool := true
  /-- Meses transcurridos desde su presentación hasta la contestación. -/
  mesesHastaLaContestacion : Nat := 3
  /-- Plantea cuestiones relacionadas con el objeto o tramitación de un procedimiento, recurso o
  reclamación iniciado con anterioridad ([LGT 89.2]). -/
  procedimientoIniciadoAntes : Bool := false
  /-- Se ha modificado la legislación aplicable al caso ([LGT 89.1]). -/
  legislacionModificada : Bool := false
  /-- Se ha modificado la jurisprudencia aplicable al caso ([LGT 89.1]). -/
  jurisprudenciaModificada : Bool := false
  /-- Se han alterado las circunstancias, antecedentes y demás datos del escrito ([LGT 89.1]). -/
  circunstanciasAlteradas : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 88.2] La consulta se formula antes de la finalización del plazo para ejercer el derecho,
presentar la declaración o autoliquidación o cumplir la obligación. -/
def FormuladaEnPlazo (c : Consulta) : Prop := c.antesDeLaFinalizacionDelPlazo = true

instance (c : Consulta) : Decidable (FormuladaEnPlazo c) := by
  unfold FormuladaEnPlazo
  infer_instance

/-- [LGT 88.4] La Administración archiva, con notificación al interesado, las consultas que no reúnen
los requisitos y no se subsanan a su requerimiento. -/
def SeArchiva (c : Consulta) : Prop := c.reuneLosRequisitos = false ∧ c.subsanada = false

instance (c : Consulta) : Decidable (SeArchiva c) := by
  unfold SeArchiva
  infer_instance

example : SeArchiva { reuneLosRequisitos := false } := by decide
example : ¬ SeArchiva { reuneLosRequisitos := false, subsanada := true } := by decide
example : ¬ SeArchiva {} := by decide

/-- [LGT 88.4] Una consulta defectuosa que se subsana a requerimiento de la Administración no se
archiva. -/
theorem la_subsanacion_evita_el_archivo : ¬ SeArchiva { reuneLosRequisitos := false, subsanada := true } :=
  by decide

/-- [LGT 88.5] La competencia para contestar corresponde a los órganos que tienen atribuida la
iniciativa para la elaboración de disposiciones en el orden tributario, su propuesta o su
interpretación. -/
def CompetenteParaContestar (tieneIniciativaNormativa : Bool) : Prop :=
  tieneIniciativaNormativa = true

instance (tieneIniciativaNormativa : Bool) : Decidable (CompetenteParaContestar tieneIniciativaNormativa) := by
  unfold CompetenteParaContestar
  infer_instance

example : CompetenteParaContestar true := by decide
example : ¬ CompetenteParaContestar false := by decide

/-- [LGT 88.6] Plazo máximo de contestación: seis meses desde la presentación de la consulta. -/
def PlazoDeContestacionMeses : Nat := 6

/-- [LGT 88.6] La Administración debe contestar en el plazo de seis meses desde la presentación. -/
def ContestadaEnPlazo (c : Consulta) : Prop := c.mesesHastaLaContestacion ≤ PlazoDeContestacionMeses

instance (c : Consulta) : Decidable (ContestadaEnPlazo c) := by
  unfold ContestadaEnPlazo
  infer_instance

example : ContestadaEnPlazo { mesesHastaLaContestacion := 6 } := by decide
example : ¬ ContestadaEnPlazo { mesesHastaLaContestacion := 7 } := by decide

/-- [LGT 88.6] La falta de contestación en el plazo de seis meses no implica la aceptación de los
criterios expresados en el escrito de la consulta. -/
def FaltaDeContestacionImplicaAceptacion88 : Bool := false

theorem el_silencio_en_las_consultas_no_es_aceptacion :
    FaltaDeContestacionImplicaAceptacion88 = false := rfl

/-- [LGT 88.6] Agotado el plazo de seis meses desde la presentación, es decir, transcurridos más de
esos seis meses sin contestación, la falta de contestación no convierte en aceptados los criterios
del escrito: el silencio de la Administración no tiene aquí efecto estimatorio. -/
theorem agotado_el_plazo_no_hay_aceptacion_presunta (c : Consulta)
    (h : ¬ ContestadaEnPlazo c) :
    PlazoDeContestacionMeses < c.mesesHastaLaContestacion ∧
      FaltaDeContestacionImplicaAceptacion88 = false := by
  refine ⟨?_, rfl⟩
  unfold ContestadaEnPlazo at h
  exact Nat.lt_of_not_le h

/-- [LGT 89.1] La contestación vincula a los órganos y entidades encargados de la aplicación de los
tributos en su relación con el consultante mientras no se modifique la legislación o la jurisprudencia
aplicable al caso, siempre que la consulta se haya formulado en plazo, no se hayan alterado las
circunstancias del escrito y no plantee cuestiones de un procedimiento ya iniciado ([LGT 89.2]). -/
def EfectoVinculante (c : Consulta) : Prop :=
  c.contestada = true ∧
    c.antesDeLaFinalizacionDelPlazo = true ∧
    c.procedimientoIniciadoAntes = false ∧
    c.legislacionModificada = false ∧
    c.jurisprudenciaModificada = false ∧
    c.circunstanciasAlteradas = false

instance (c : Consulta) : Decidable (EfectoVinculante c) := by
  unfold EfectoVinculante
  infer_instance

example : EfectoVinculante {} := by decide
example : ¬ EfectoVinculante { legislacionModificada := true } := by decide
example : ¬ EfectoVinculante { jurisprudenciaModificada := true } := by decide
example : ¬ EfectoVinculante { antesDeLaFinalizacionDelPlazo := false } := by decide
example : ¬ EfectoVinculante { procedimientoIniciadoAntes := true } := by decide
example : ¬ EfectoVinculante { circunstanciasAlteradas := true } := by decide

/-- [LGT 89.1] Una modificación legislativa posterior deja sin efecto la vinculación de la
contestación. -/
theorem la_modificacion_legislativa_rompe_la_vinculacion (c : Consulta)
    (h : c.legislacionModificada = true) : ¬ EfectoVinculante c := by
  unfold EfectoVinculante
  simp [h]

/-- [LGT 89.1] Una modificación jurisprudencial posterior deja sin efecto la vinculación. -/
theorem la_modificacion_jurisprudencial_rompe_la_vinculacion (c : Consulta)
    (h : c.jurisprudenciaModificada = true) : ¬ EfectoVinculante c := by
  unfold EfectoVinculante
  simp [h]

/-- [LGT 89.1] Una consulta formulada fuera del plazo del art. 88.2 no vincula aunque se conteste. -/
theorem la_consulta_fuera_de_plazo_no_vincula (c : Consulta)
    (h : c.antesDeLaFinalizacionDelPlazo = false) : ¬ EfectoVinculante c := by
  unfold EfectoVinculante
  simp [h]

/-- [LGT 89.2] No vincula la contestación a una consulta que plantea cuestiones relacionadas con el
objeto o tramitación de un procedimiento, recurso o reclamación iniciado con anterioridad. -/
def ConsultaDeProcedimientoIniciado (c : Consulta) : Prop := c.procedimientoIniciadoAntes = true

instance (c : Consulta) : Decidable (ConsultaDeProcedimientoIniciado c) := by
  unfold ConsultaDeProcedimientoIniciado
  infer_instance

theorem la_consulta_sobre_procedimiento_iniciado_no_vincula (c : Consulta)
    (h : ConsultaDeProcedimientoIniciado c) : ¬ EfectoVinculante c := by
  unfold ConsultaDeProcedimientoIniciado at h
  unfold EfectoVinculante
  simp [h]

/-- [LGT 89.1] Una contestación tardía sigue vinculando: el precepto condiciona la vinculación a que la
consulta se formulara en plazo, no a que la contestación se diera dentro de los seis meses.

Interpretación: el art. 89.1 no exige que la contestación respete el plazo del art. 88.6 para que vincule;
lo que exige es que la consulta se haya formulado en plazo.
Caso: la Administración contesta a los ocho meses una consulta formulada antes de presentar la
autoliquidación y sin cambios posteriores: la contestación está fuera del plazo del art. 88.6 y aun así
vincula.
Fuente: LGT 89.1, párrafo segundo («siempre y cuando la consulta se hubiese formulado en el plazo al que se
refiere el apartado 2 del artículo anterior»), frente a LGT 88.6, que fija el plazo de la Administración sin
anudarle la pérdida de efectos. -/
theorem la_contestacion_tardia_sigue_vinculando (c : Consulta) (h : EfectoVinculante c)
    (ht : PlazoDeContestacionMeses < c.mesesHastaLaContestacion) :
    ¬ ContestadaEnPlazo c ∧ EfectoVinculante c := by
  refine ⟨?_, h⟩
  unfold ContestadaEnPlazo
  omega

/-- [LGT 89.1] Los criterios de la contestación se aplican a cualquier obligado siempre que exista
identidad entre sus hechos y circunstancias y los de la contestación. -/
def CriterioAplicableATercero (c : Consulta) (hayIdentidadDeHechos : Bool) : Prop :=
  EfectoVinculante c ∧ hayIdentidadDeHechos = true

instance (c : Consulta) (hayIdentidadDeHechos : Bool) :
    Decidable (CriterioAplicableATercero c hayIdentidadDeHechos) := by
  unfold CriterioAplicableATercero
  infer_instance

example : CriterioAplicableATercero {} true := by decide
example : ¬ CriterioAplicableATercero {} false := by decide
example : ¬ CriterioAplicableATercero { legislacionModificada := true } true := by decide

/-- Hechos del art. 89.3: la presentación de la consulta y su contestación. -/
inductive HechoDeLaConsulta where
  | presentacion
  | contestacion
  deriving Repr, DecidableEq

/-- [LGT 89.3] Ni la presentación ni la contestación de la consulta interrumpen los plazos
establecidos en las normas tributarias para el cumplimiento de las obligaciones. -/
def InterrumpeLosPlazos (h : HechoDeLaConsulta) : Bool :=
  match h with
  | .presentacion => false
  | .contestacion => false

theorem la_consulta_no_interrumpe_los_plazos (h : HechoDeLaConsulta) :
    InterrumpeLosPlazos h = false := by
  cases h <;> rfl

/-- Datos de una declaración tributaria a efectos del art. 89.3. -/
structure Declaracion where
  /-- Se presenta dentro del plazo que fija la norma del tributo. -/
  presentadaEnPlazo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 89.3] La declaración está en plazo si se presentó dentro del plazo de la norma del tributo,
sin que la consulta pendiente lo alargue. -/
def DeclaracionEnPlazo (_d : Declaracion) (_consultaPendiente : Bool) : Prop :=
  _d.presentadaEnPlazo = true

instance (d : Declaracion) (consultaPendiente : Bool) :
    Decidable (DeclaracionEnPlazo d consultaPendiente) := by
  unfold DeclaracionEnPlazo
  infer_instance

/-- [LGT 89.3] Una consulta pendiente no convierte en tempestiva una declaración presentada fuera de
plazo. -/
theorem la_consulta_pendiente_no_salva_el_plazo :
    ¬ DeclaracionEnPlazo { presentadaEnPlazo := false } true := by decide

/-- Actos frente a los que el Título III discute la procedencia de recurso. -/
inductive ActoImpugnable where
  /-- Contestación a una consulta tributaria escrita ([LGT 89.4]). -/
  | contestacionAConsulta
  /-- Información sobre valoración de inmuebles ([LGT 90.3]). -/
  | informacionDeValoracionDeInmuebles
  /-- Acuerdo previo de valoración ([LGT 91.6]). -/
  | acuerdoPrevioDeValoracion
  /-- Acto posterior dictado en aplicación de los criterios o valores anteriores. -/
  | actoAplicativoPosterior
  deriving Repr, DecidableEq

/-- [LGT 89.4] [LGT 90.3] [LGT 91.6] No cabe recurso contra la contestación a la consulta, contra la
información previa de valoración ni contra el acuerdo previo de valoración; sí contra el acto o actos
que se dicten después aplicando sus criterios o valores. -/
def CabeRecurso (a : ActoImpugnable) : Bool :=
  match a with
  | .contestacionAConsulta => false
  | .informacionDeValoracionDeInmuebles => false
  | .acuerdoPrevioDeValoracion => false
  | .actoAplicativoPosterior => true

theorem la_contestacion_no_es_recurrible : CabeRecurso .contestacionAConsulta = false := by decide
theorem el_informe_de_valoracion_no_es_recurrible :
    CabeRecurso .informacionDeValoracionDeInmuebles = false := by decide
theorem el_acuerdo_previo_no_es_recurrible : CabeRecurso .acuerdoPrevioDeValoracion = false := by
  decide

/-- [LGT 89.4] El acto posterior que aplica los criterios de la contestación sí es recurrible. -/
theorem el_acto_posterior_si_es_recurrible : CabeRecurso .actoAplicativoPosterior = true := by decide

/-! ### Información previa sobre valoración de inmuebles (art. 90) -/

/-- [LGT 90.2] Plazo de vinculación de la información previa: tres meses desde la notificación. -/
def PlazoDeVinculacionDelInformeMeses : Nat := 3

/-- Datos del informe previo de valoración de inmuebles del art. 90. -/
structure InformeDeValoracion where
  /-- Se solicita por el interesado ([LGT 90.1]). -/
  solicitadoPorElInteresado : Bool := true
  /-- El inmueble está situado en el territorio de competencia de la Administración. -/
  enElTerritorioDeLaAdministracion : Bool := true
  /-- Se solicita antes de la finalización del plazo para presentar la autoliquidación o declaración. -/
  solicitadoAntesDeFinalizarElPlazo : Bool := true
  /-- Se han proporcionado datos verdaderos y suficientes. -/
  datosVerdaderosYSuficientes : Bool := true
  /-- Meses transcurridos desde la notificación al interesado. -/
  mesesDesdeLaNotificacion : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 90.2] La información vincula durante tres meses desde su notificación, siempre que la
solicitud se haya formulado antes de la finalización del plazo para presentar la autoliquidación o
declaración y se hayan proporcionado datos verdaderos y suficientes. -/
def InformacionVinculante (i : InformeDeValoracion) : Prop :=
  i.solicitadoPorElInteresado = true ∧
    i.enElTerritorioDeLaAdministracion = true ∧
    i.solicitadoAntesDeFinalizarElPlazo = true ∧
    i.datosVerdaderosYSuficientes = true ∧
    i.mesesDesdeLaNotificacion ≤ PlazoDeVinculacionDelInformeMeses

instance (i : InformeDeValoracion) : Decidable (InformacionVinculante i) := by
  unfold InformacionVinculante
  infer_instance

example : InformacionVinculante {} := by decide
example : InformacionVinculante { mesesDesdeLaNotificacion := 3 } := by decide
example : ¬ InformacionVinculante { mesesDesdeLaNotificacion := 4 } := by decide
example : ¬ InformacionVinculante { datosVerdaderosYSuficientes := false } := by decide
example : ¬ InformacionVinculante { solicitadoAntesDeFinalizarElPlazo := false } := by decide

/-- [LGT 90.2] Al cuarto mes la información deja de vincular. -/
theorem la_informacion_deja_de_vincular_al_cuarto_mes (i : InformeDeValoracion)
    (h : i.mesesDesdeLaNotificacion = 4) : ¬ InformacionVinculante i := by
  intro hi
  have hle : i.mesesDesdeLaNotificacion ≤ PlazoDeVinculacionDelInformeMeses := hi.2.2.2.2
  rw [h] at hle
  exact absurd hle (by decide)

/-- [LGT 90.2] Unos datos falsos o insuficientes impiden la vinculación aunque la solicitud sea
tempestiva. -/
theorem los_datos_falsos_impiden_la_vinculacion (i : InformeDeValoracion)
    (h : i.datosVerdaderosYSuficientes = false) : ¬ InformacionVinculante i := by
  intro hi
  have h2 : i.datosVerdaderosYSuficientes = true := hi.2.2.2.1
  rw [h] at h2
  exact Bool.false_ne_true h2

/-- [LGT 90.2] La información previa no impide la posterior comprobación administrativa de los
elementos de hecho y circunstancias manifestados. -/
def ImpideLaComprobacionPosterior90 : Bool := false

theorem la_informacion_previa_no_impide_comprobar : ImpideLaComprobacionPosterior90 = false := rfl

/-- [LGT 90.3] La falta de contestación no implica la aceptación del valor incluido en la solicitud del
interesado. -/
def FaltaDeContestacionAceptaElValor90 : Bool := false

theorem el_silencio_en_el_90_no_acepta_el_valor : FaltaDeContestacionAceptaElValor90 = false := rfl

/-! ### Acuerdos previos de valoración (art. 91) -/

/-- Datos del acuerdo previo de valoración del art. 91. -/
structure AcuerdoPrevio where
  /-- Las leyes o reglamentos propios del tributo prevén el acuerdo ([LGT 91.1]). -/
  previstoEnLaNormativaDelTributo : Bool := true
  /-- La solicitud se presenta por escrito ([LGT 91.2]). -/
  solicitadoPorEscrito : Bool := true
  /-- La solicitud se presenta antes de la realización del hecho imponible ([LGT 91.2]). -/
  antesDeLaRealizacionDelHechoImponible : Bool := true
  /-- Se acompaña la propuesta de valoración del obligado ([LGT 91.2]). -/
  conPropuestaDeValoracion : Bool := true
  /-- La Administración ha contestado por escrito dentro de plazo ([LGT 91.4]). -/
  contestadoEnPlazo : Bool := true
  /-- Se ha modificado la legislación aplicable ([LGT 91.5]). -/
  legislacionModificada : Bool := false
  /-- Han variado significativamente las circunstancias económicas que fundamentaron la valoración. -/
  circunstanciasEconomicasVariadas : Bool := false
  /-- Años transcurridos desde el acuerdo. -/
  aniosDeVigencia : Nat := 0
  /-- Plazo de vigencia que, en su caso, prevé la normativa del tributo ([LGT 91.5]). -/
  vigenciaPrevistaPorLaNormativa : Option Nat := none
  deriving Repr, DecidableEq

/-- [LGT 91.5] El acuerdo tiene un plazo máximo de vigencia de tres años, excepto que la normativa que
lo establezca prevea otro distinto. -/
def VigenciaMaximaEnAnios (a : AcuerdoPrevio) : Nat :=
  a.vigenciaPrevistaPorLaNormativa.getD 3

/-- [LGT 91.1] [LGT 91.2] Admisión del acuerdo: exige previsión en la normativa del tributo, solicitud
escrita y presentación antes del hecho imponible. -/
def AcuerdoAdmisible (a : AcuerdoPrevio) : Prop :=
  a.previstoEnLaNormativaDelTributo = true ∧
    a.solicitadoPorEscrito = true ∧
      a.antesDeLaRealizacionDelHechoImponible = true

instance (a : AcuerdoPrevio) : Decidable (AcuerdoAdmisible a) := by
  unfold AcuerdoAdmisible
  infer_instance

/-- [LGT 91.5] La Administración que dictó el acuerdo está obligada a aplicar sus valores mientras no se
modifique la legislación ni varíen significativamente las circunstancias económicas, y dentro del plazo
máximo de vigencia. -/
def ValoresVinculantes (a : AcuerdoPrevio) : Prop :=
  AcuerdoAdmisible a ∧
    a.contestadoEnPlazo = true ∧
      a.legislacionModificada = false ∧
        a.circunstanciasEconomicasVariadas = false ∧
          a.aniosDeVigencia ≤ VigenciaMaximaEnAnios a

instance (a : AcuerdoPrevio) : Decidable (ValoresVinculantes a) := by
  unfold ValoresVinculantes AcuerdoAdmisible VigenciaMaximaEnAnios
  infer_instance

example : ValoresVinculantes {} := by decide
example : ValoresVinculantes { aniosDeVigencia := 3 } := by decide
example : ¬ ValoresVinculantes { aniosDeVigencia := 4 } := by decide
example : ¬ ValoresVinculantes { previstoEnLaNormativaDelTributo := false } := by decide
example : ¬ ValoresVinculantes { antesDeLaRealizacionDelHechoImponible := false } := by decide
example : ¬ ValoresVinculantes { legislacionModificada := true } := by decide

/-- [LGT 91.5] La normativa del tributo puede fijar una vigencia distinta de los tres años. -/
theorem la_normativa_del_tributo_puede_ampliar_la_vigencia :
    VigenciaMaximaEnAnios { vigenciaPrevistaPorLaNormativa := some 7 } = 7 := by decide

/-- [LGT 91.5] Con la previsión de siete años, un acuerdo de cinco años sigue vinculando. -/
theorem cinco_anios_caben_si_la_normativa_lo_prevé :
    ValoresVinculantes { aniosDeVigencia := 5, vigenciaPrevistaPorLaNormativa := some 7 } := by
  decide

/-- [LGT 91.4] La falta de contestación en plazo implica la aceptación de los valores propuestos por el
obligado tributario. -/
def FaltaDeContestacionImplicaAceptacion91 : Bool := true

/-- [LGT 91.4] Aceptación presunta por silencio: el acuerdo callado vale por la propuesta del obligado,
siempre que la solicitud fuera admisible. -/
def AceptacionPresunta91 (a : AcuerdoPrevio) : Prop :=
  AcuerdoAdmisible a ∧ a.contestadoEnPlazo = false

instance (a : AcuerdoPrevio) : Decidable (AceptacionPresunta91 a) := by
  unfold AceptacionPresunta91 AcuerdoAdmisible
  infer_instance

example : AceptacionPresunta91 { contestadoEnPlazo := false } := by decide
example : ¬ AceptacionPresunta91 {} := by decide
example : ¬ AceptacionPresunta91 { contestadoEnPlazo := false, solicitadoPorEscrito := false } := by
  decide

/-- [LGT 88.6] [LGT 90.3] [LGT 91.4] El silencio de la Administración no vale lo mismo en los tres
preceptos: en el acuerdo previo de valoración equivale a aceptar los valores propuestos del obligado,
y en la consulta y en el informe de valoración no acepta nada. -/
theorem el_silencio_no_vale_igual_en_los_tres_preceptos :
    FaltaDeContestacionImplicaAceptacion88 = false ∧
      FaltaDeContestacionAceptaElValor90 = false ∧
        FaltaDeContestacionImplicaAceptacion91 = true := by decide

/-- [LGT 91.3] La Administración puede comprobar los elementos de hecho y las circunstancias declaradas
por el obligado aunque haya dictado el acuerdo. -/
def ImpideLaComprobacionDeLosHechos91 : Bool := false

theorem el_acuerdo_no_impide_comprobar_los_hechos : ImpideLaComprobacionDeLosHechos91 = false := rfl

/-! ### Colaboración social (art. 92) -/

/-- Sujetos con los que la Administración puede convenir la colaboración social ([LGT 92.2]). -/
inductive Colaborador where
  | otrasAdministracionesPublicas
  | entidadesPrivadas
  | institucionesRepresentativas
  | colegiosYAsociacionesDeAsesoriaFiscal
  deriving Repr, DecidableEq

/-- [LGT 92.2] La colaboración puede instrumentarse mediante acuerdos con cualquiera de los sujetos
enumerados. -/
def PuedeConvenirColaboracion (c : Colaborador) : Prop :=
  c = .otrasAdministracionesPublicas ∨ c = .entidadesPrivadas ∨
    c = .institucionesRepresentativas ∨ c = .colegiosYAsociacionesDeAsesoriaFiscal

instance (c : Colaborador) : Decidable (PuedeConvenirColaboracion c) := by
  unfold PuedeConvenirColaboracion
  infer_instance

theorem cabe_convenir_con_los_colegios_de_asesoria_fiscal :
    PuedeConvenirColaboracion .colegiosYAsociacionesDeAsesoriaFiscal := by decide

/-- Aspectos de la colaboración social del art. 92.3. -/
inductive AspectoColaboracion where
  | estudiosOInformes
  | campaniasDeInformacionYDifusion
  | simplificacionDelCumplimiento
  | asistenciaEnAutoliquidacionesYDeclaraciones
  | presentacionYRemisionDeDocumentos
  | subsanacionDeDefectos
  | informacionDelEstadoDeDevoluciones
  | solicitudYObtencionDeCertificados
  deriving Repr, DecidableEq

/-- [LGT 92.3] Los aspectos de las letras e) a h) exigen autorización previa de los obligados
tributarios; los de las letras a) a d) no. -/
def RequiereAutorizacionPrevia (a : AspectoColaboracion) : Bool :=
  match a with
  | .estudiosOInformes => false
  | .campaniasDeInformacionYDifusion => false
  | .simplificacionDelCumplimiento => false
  | .asistenciaEnAutoliquidacionesYDeclaraciones => false
  | .presentacionYRemisionDeDocumentos => true
  | .subsanacionDeDefectos => true
  | .informacionDelEstadoDeDevoluciones => true
  | .solicitudYObtencionDeCertificados => true

/-- [LGT 92.3] La colaboración en un aspecto concreto solo procede si el obligado la ha autorizado
cuando el precepto lo exige. -/
def ColaboracionProcedente (a : AspectoColaboracion) (autorizacionDelObligado : Bool) : Prop :=
  RequiereAutorizacionPrevia a = false ∨ autorizacionDelObligado = true

instance (a : AspectoColaboracion) (autorizacionDelObligado : Bool) :
    Decidable (ColaboracionProcedente a autorizacionDelObligado) := by
  unfold ColaboracionProcedente RequiereAutorizacionPrevia
  infer_instance

example : ColaboracionProcedente .presentacionYRemisionDeDocumentos true := by decide
example : ¬ ColaboracionProcedente .presentacionYRemisionDeDocumentos false := by decide
example : ColaboracionProcedente .campaniasDeInformacionYDifusion false := by decide

/-- [LGT 92.3] Sin autorización del obligado no puede presentarse en su nombre una autoliquidación ni
obtenerse un certificado, pero sí puede hacerse una campaña de difusión. -/
theorem sin_autorizacion_no_hay_presentacion_ni_certificados :
    ¬ ColaboracionProcedente .presentacionYRemisionDeDocumentos false ∧
      ¬ ColaboracionProcedente .solicitudYObtencionDeCertificados false ∧
        ColaboracionProcedente .campaniasDeInformacionYDifusion false := by decide

/-- [LGT 92.1] La colaboración social se presta en los términos y condiciones que reglamentariamente
se determinen; los interesados colaboran, no están obligados a hacerlo. -/
def ColaboracionEsVoluntaria : Bool := true

/-- [LGT 92.4] La Administración puede señalar los requisitos y condiciones para que la colaboración se
realice por medios electrónicos, informáticos y telemáticos. -/
def LaColaboracionPuedeSerElectronica : Bool := true

theorem la_colaboracion_es_voluntaria : ColaboracionEsVoluntaria = true := rfl
theorem la_colaboracion_admite_medios_electronicos : LaColaboracionPuedeSerElectronica = true := rfl

/-! ### Obligaciones de información (art. 93) -/

/-- Sujetos a los que el art. 93 impone el deber de información. -/
inductive SujetoObligadoAInformar where
  | particularOEntidadPublicaOPrivada
  | retenedorOIngresoACuenta
  | sociedadQueCobraHonorariosPorCuentaDeTerceros
  | depositarioDeDeudoresEnPeriodoEjecutivo
  | quienConoceLosBeneficiariosUltimos
  | personaJuridicaConTitularesReales
  | funcionarioPublico
  | profesionalNoFuncionario
  | entidadBancaria
  deriving Repr, DecidableEq

/-- Obligaciones específicas del art. 93.1. -/
inductive ObligacionEspecifica where
  | relacionesDePagosDeRetenedores
  | comunicacionDelCobroDeHonorariosPorCuentaDeTerceros
  | informacionDeDepositariosDeDeudoresEnPeriodoEjecutivo
  | identificacionDeBeneficiariosUltimos
  | identificacionDeTitularesReales
  deriving Repr, DecidableEq

/-- [LGT 93.1] Todas las obligaciones específicas de las letras a) a e) son exigibles. -/
def ObligacionExigible (o : ObligacionEspecifica) : Bool :=
  match o with
  | .relacionesDePagosDeRetenedores => true
  | .comunicacionDelCobroDeHonorariosPorCuentaDeTerceros => true
  | .informacionDeDepositariosDeDeudoresEnPeriodoEjecutivo => true
  | .identificacionDeBeneficiariosUltimos => true
  | .identificacionDeTitularesReales => true

theorem todas_las_obligaciones_especificas_del_93_1_son_exigibles
    (o : ObligacionEspecifica) : ObligacionExigible o = true := by
  cases o <;> rfl

/-- [LGT 93.1] El deber general de información alcanza a las personas físicas y jurídicas, públicas y
privadas, y a las entidades del art. 35.4. -/
def SujetoObligadoAInformar.Sometido : SujetoObligadoAInformar → Bool
  | .particularOEntidadPublicaOPrivada => true
  | .retenedorOIngresoACuenta => true
  | .sociedadQueCobraHonorariosPorCuentaDeTerceros => true
  | .depositarioDeDeudoresEnPeriodoEjecutivo => true
  | .quienConoceLosBeneficiariosUltimos => true
  | .personaJuridicaConTitularesReales => true
  | .funcionarioPublico => true
  | .profesionalNoFuncionario => true
  | .entidadBancaria => true

theorem el_deber_de_informar_alcanza_a_las_entidades_bancarias :
    SujetoObligadoAInformar.entidadBancaria.Sometido = true := by decide

/-- [LGT 93.2] Las obligaciones se cumplen en la forma y plazos reglamentarios o mediante
requerimiento individualizado de la Administración, que puede efectuarse en cualquier momento
posterior a la realización de las operaciones. -/
def RequerimientoIndividualizadoProcedente (posteriorALaOperacion : Bool) : Prop :=
  posteriorALaOperacion = true

instance (posteriorALaOperacion : Bool) :
    Decidable (RequerimientoIndividualizadoProcedente posteriorALaOperacion) := by
  unfold RequerimientoIndividualizadoProcedente
  infer_instance

example : RequerimientoIndividualizadoProcedente true := by decide
example : ¬ RequerimientoIndividualizadoProcedente false := by decide

/-- Motivos de secreto que el art. 93 discute. -/
inductive MotivoDeSecreto where
  | secretoBancario
  | secretoDeLaCorrespondencia
  | secretoDeLosDatosEstadisticos
  | secretoDelProtocoloNotarial
  | datosPrivadosNoPatrimoniales
  | datosConfidencialesDeClientes
  | situacionTributariaDelPropioProfesional
  deriving Repr, DecidableEq

/-- [LGT 93.3] El incumplimiento de las obligaciones de información no puede ampararse en el secreto
bancario; [LGT 93.4] los funcionarios públicos están obligados salvo el secreto de la correspondencia,
el de los datos suministrados con finalidad exclusivamente estadística y el del protocolo notarial;
[LGT 93.5] el deber de los demás profesionales no alcanza a los datos privados no patrimoniales ni a
los datos confidenciales de sus clientes, pero no pueden invocar el secreto profesional para impedir la
comprobación de su propia situación tributaria. -/
def AmparaElIncumplimiento (sujeto : SujetoObligadoAInformar) (secreto : MotivoDeSecreto) : Bool :=
  match sujeto, secreto with
  | .funcionarioPublico, .secretoDeLaCorrespondencia => true
  | .funcionarioPublico, .secretoDeLosDatosEstadisticos => true
  | .funcionarioPublico, .secretoDelProtocoloNotarial => true
  | .profesionalNoFuncionario, .datosPrivadosNoPatrimoniales => true
  | .profesionalNoFuncionario, .datosConfidencialesDeClientes => true
  | _, _ => false

/-- [LGT 93.3] El secreto bancario no ampara a ningún obligado. -/
theorem el_secreto_bancario_nunca_ampara (s : SujetoObligadoAInformar) :
    AmparaElIncumplimiento s .secretoBancario = false := by
  cases s <;> rfl

/-- [LGT 93.5] El profesional no puede invocar el secreto profesional para impedir la comprobación de su
propia situación tributaria. -/
theorem el_profesional_no_se_ampara_en_su_propia_situacion (s : SujetoObligadoAInformar) :
    AmparaElIncumplimiento s .situacionTributariaDelPropioProfesional = false := by
  cases s <;> rfl

/-- [LGT 93.4] El funcionario público sí queda cubierto por el secreto de la correspondencia. -/
theorem la_correspondencia_ampara_al_funcionario :
    AmparaElIncumplimiento .funcionarioPublico .secretoDeLaCorrespondencia = true := by decide

/-- [LGT 93.4] [LGT 93.5] Las exenciones de los apartados 4 y 5 se atribuyen por el sujeto: el
protocolo notarial ampara al funcionario público, no a la entidad bancaria requerida, que no puede
negar por esa vía los datos de una cuenta. -/
theorem el_protocolo_notarial_no_ampara_a_la_entidad_bancaria :
    AmparaElIncumplimiento .entidadBancaria .secretoDelProtocoloNotarial = false := by decide

/-- [LGT 93.3] La investigación de movimientos de cuentas puede afectar al origen y destino de los
movimientos, pero en ese caso no puede exceder de la identificación de las personas y de las cuentas. -/
def ExcedeElAlcanceLegal (afectaAlOrigenYDestino identificaSoloPersonasYCuentas : Bool) : Prop :=
  afectaAlOrigenYDestino = true ∧ identificaSoloPersonasYCuentas = false

instance (afectaAlOrigenYDestino identificaSoloPersonasYCuentas : Bool) :
    Decidable (ExcedeElAlcanceLegal afectaAlOrigenYDestino identificaSoloPersonasYCuentas) := by
  unfold ExcedeElAlcanceLegal
  infer_instance

example : ¬ ExcedeElAlcanceLegal true true := by decide
example : ExcedeElAlcanceLegal true false := by decide

/-- Requerimiento individualizado sobre movimientos de cuentas ([LGT 93.3]). -/
structure RequerimientoBancario where
  /-- Autorización previa del órgano de la Administración tributaria que reglamentariamente se
  determine. -/
  autorizadoPorElOrganoCompetente : Bool := true
  /-- Precisa los datos identificativos de los cheques u órdenes de pago, o las operaciones objeto de
  investigación. -/
  precisaLasOperaciones : Bool := true
  /-- Identifica los obligados tributarios afectados, titulares o autorizados. -/
  identificaALosObligadosAfectados : Bool := true
  /-- Delimita el período de tiempo al que se refieren. -/
  delimitaElPeriodo : Bool := true
  /-- La investigación se extiende al origen y destino de los movimientos. -/
  afectaAlOrigenYDestino : Bool := false
  /-- Se limita a identificar las personas y las cuentas de origen y destino. -/
  seLimitaAIdentificarPersonasYCuentas : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 93.3] El requerimiento individualizado sobre movimientos de cuentas es válido si está
autorizado por el órgano competente, precisa las operaciones, identifica a los obligados afectados,
delimita el período y, cuando se extiende al origen y destino, no excede de la identificación de
personas y cuentas. -/
def RequerimientoValido (r : RequerimientoBancario) : Prop :=
  r.autorizadoPorElOrganoCompetente = true ∧
    r.precisaLasOperaciones = true ∧
      r.identificaALosObligadosAfectados = true ∧
        r.delimitaElPeriodo = true ∧
          (ExcedeElAlcanceLegal r.afectaAlOrigenYDestino r.seLimitaAIdentificarPersonasYCuentas =
            false)

instance (r : RequerimientoBancario) : Decidable (RequerimientoValido r) := by
  unfold RequerimientoValido ExcedeElAlcanceLegal
  infer_instance

example : RequerimientoValido {} := by decide
example : ¬ RequerimientoValido { autorizadoPorElOrganoCompetente := false } := by decide
example : ¬ RequerimientoValido { precisaLasOperaciones := false } := by decide
example : ¬ RequerimientoValido { identificaALosObligadosAfectados := false } := by decide
example : ¬ RequerimientoValido { delimitaElPeriodo := false } := by decide
example : ¬ RequerimientoValido { afectaAlOrigenYDestino := true, seLimitaAIdentificarPersonasYCuentas := false } := by decide

/-- [LGT 93.3] Un requerimiento bancario sin autorización del órgano competente no es válido aunque
esté perfectamente delimitado. -/
theorem el_requerimiento_bancario_sin_autorizacion_no_vale (r : RequerimientoBancario)
    (h : r.autorizadoPorElOrganoCompetente = false) : ¬ RequerimientoValido r := by
  intro hv
  have h2 : r.autorizadoPorElOrganoCompetente = true := hv.1
  rw [h] at h2
  exact Bool.false_ne_true h2

/-- [LGT 93.3] Investigar el origen y destino sin limitarse a identificar personas y cuentas excede el
alcance legal. -/
theorem investigar_el_origen_sin_limitarse_excede_el_alcance :
    ¬ RequerimientoValido { afectaAlOrigenYDestino := true, seLimitaAIdentificarPersonasYCuentas := false } := by decide

/-! ### Autoridades sometidas al deber de informar y colaborar (art. 94) -/

/-- Sujetos del deber de informar y colaborar del art. 94. -/
inductive SujetoDelDeberDeInformar where
  | autoridadesYOrganosDelEstado
  | organismosAutonomosYEntidadesPublicasEmpresariales
  | camarasCorporacionesColegiosYAsociacionesProfesionales
  | mutualidadesDePrevisionSocial
  | gestorasDeLaSeguridadSocial
  | quienesEjerzanFuncionesPublicas
  | partidosPoliticos
  | sindicatos
  | asociacionesEmpresariales
  | juzgadosYTribunales
  | servicioEjecutivoDePrevencionDelBlanqueo
  | comisionDeVigilanciaDeActividadesDeFinanciacionDelTerrorismo
  /-- Los particulares no están en el art. 94: su deber es el del art. 93. -/
  | particulares
  deriving Repr, DecidableEq

/-- [LGT 94.1] [LGT 94.2] [LGT 94.3] [LGT 94.4] Están sometidos al deber del art. 94 las autoridades,
los organismos y entidades públicas, las cámaras y corporaciones, las mutualidades, quienes ejerzan
funciones públicas, los partidos políticos, sindicatos y asociaciones empresariales, los juzgados y
tribunales y las comisiones de prevención del blanqueo y de financiación del terrorismo; los
particulares quedan fuera porque su deber es el del art. 93. -/
def SometidoAlDeberDel94 (s : SujetoDelDeberDeInformar) : Bool :=
  match s with
  | .autoridadesYOrganosDelEstado => true
  | .organismosAutonomosYEntidadesPublicasEmpresariales => true
  | .camarasCorporacionesColegiosYAsociacionesProfesionales => true
  | .mutualidadesDePrevisionSocial => true
  | .gestorasDeLaSeguridadSocial => true
  | .quienesEjerzanFuncionesPublicas => true
  | .partidosPoliticos => true
  | .sindicatos => true
  | .asociacionesEmpresariales => true
  | .juzgadosYTribunales => true
  | .servicioEjecutivoDePrevencionDelBlanqueo => true
  | .comisionDeVigilanciaDeActividadesDeFinanciacionDelTerrorismo => true
  | .particulares => false

theorem los_partidos_politicos_estan_sometidos :
    SometidoAlDeberDel94 .partidosPoliticos = true := by decide

/-- [LGT 94.1] con [LGT 93.1]: el particular no responde por el art. 94 sino por el art. 93. -/
theorem los_particulares_no_estan_en_el_94 :
    SometidoAlDeberDel94 .particulares = false := by decide

/-- Entrega de datos por un juzgado o tribunal ([LGT 94.3]). -/
structure EntregaJudicial where
  /-- Los datos se desprenden de actuaciones judiciales. -/
  procedenDeActuacionesJudiciales : Bool := true
  /-- Las diligencias sumariales están bajo secreto. -/
  afectaAlSecretoDeLasDiligenciasSumariales : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 94.3] Los juzgados y tribunales facilitan los datos con trascendencia tributaria respetando,
en su caso, el secreto de las diligencias sumariales. -/
def EntregaJudicialProcedente (e : EntregaJudicial) : Prop :=
  e.procedenDeActuacionesJudiciales = true ∧ e.afectaAlSecretoDeLasDiligenciasSumariales = false

instance (e : EntregaJudicial) : Decidable (EntregaJudicialProcedente e) := by
  unfold EntregaJudicialProcedente
  infer_instance

example : EntregaJudicialProcedente {} := by decide
example : ¬ EntregaJudicialProcedente { afectaAlSecretoDeLasDiligenciasSumariales := true } := by
  decide

/-- [LGT 94.5] La cesión de datos de carácter personal a la Administración tributaria conforme al art.
93, al art. 94 o a otra norma de rango legal no requiere el consentimiento del afectado. -/
def LaCesionDeDatosRequiereConsentimiento : Bool := false

theorem ceder_datos_a_la_administracion_no_exige_consentimiento :
    LaCesionDeDatosRequiereConsentimiento = false := rfl

/-! ### Carácter reservado de los datos con trascendencia tributaria (art. 95) -/

/-- Finalidades de cesión admitidas por el art. 95.1. -/
inductive FinalidadDeCesion where
  | jurisdiccionalesYMinisterioFiscal
  | otrasAdministracionesTributarias
  | inspeccionDeTrabajoYSeguridadSocial
  | administracionesPublicasContraElFraudeYLasAyudasPublicas
  | comisionesParlamentariasDeInvestigacion
  | proteccionDeMenoresEIncapacitados
  | tribunalDeCuentas
  | ejecucionDeResolucionesJudicialesFirmes
  | servicioEjecutivoDePrevencionDelBlanqueo
  | recaudadoresDeRecursosPublicosNoTributariosYDireccionGeneralDeTrafico
  | administracionesPublicasConAutorizacionDelObligado
  | intervencionGeneralDeLaAdministracionDelEstado
  | oficinaDeRecuperacionYGestionDeActivos
  | contratosYSubvencionesDelPlanDeRecuperacion
  | oficinaEspanolaDeCambioClimatico
  /-- Cualquier finalidad distinta de las quince letras del apartado 1. -/
  | otraFinalidad
  deriving Repr, DecidableEq

/-- [LGT 95.1] Solo las quince finalidades de las letras a) a o) permiten ceder o comunicar los datos,
informes o antecedentes con trascendencia tributaria. -/
def CesionPermitida (f : FinalidadDeCesion) : Bool :=
  match f with
  | .jurisdiccionalesYMinisterioFiscal => true
  | .otrasAdministracionesTributarias => true
  | .inspeccionDeTrabajoYSeguridadSocial => true
  | .administracionesPublicasContraElFraudeYLasAyudasPublicas => true
  | .comisionesParlamentariasDeInvestigacion => true
  | .proteccionDeMenoresEIncapacitados => true
  | .tribunalDeCuentas => true
  | .ejecucionDeResolucionesJudicialesFirmes => true
  | .servicioEjecutivoDePrevencionDelBlanqueo => true
  | .recaudadoresDeRecursosPublicosNoTributariosYDireccionGeneralDeTrafico => true
  | .administracionesPublicasConAutorizacionDelObligado => true
  | .intervencionGeneralDeLaAdministracionDelEstado => true
  | .oficinaDeRecuperacionYGestionDeActivos => true
  | .contratosYSubvencionesDelPlanDeRecuperacion => true
  | .oficinaEspanolaDeCambioClimatico => true
  | .otraFinalidad => false

theorem las_quince_letras_del_95_1_permiten_ceder (f : FinalidadDeCesion) (h : f ≠ .otraFinalidad) :
    CesionPermitida f = true := by
  cases f <;> first | rfl | exact absurd rfl h

theorem una_finalidad_no_prevista_no_permite_ceder :
    CesionPermitida .otraFinalidad = false := by decide

/-- [LGT 95.1] La cesión de la letra k) exige además la autorización previa de los obligados
tributarios a que se refieran los datos. -/
def CesionValida (f : FinalidadDeCesion) (autorizacionDelObligado : Bool) : Prop :=
  CesionPermitida f = true ∧
    (f = .administracionesPublicasConAutorizacionDelObligado → autorizacionDelObligado = true)

instance (f : FinalidadDeCesion) (autorizacionDelObligado : Bool) :
    Decidable (CesionValida f autorizacionDelObligado) := by
  unfold CesionValida CesionPermitida
  infer_instance

example : CesionValida .jurisdiccionalesYMinisterioFiscal false := by decide
example : CesionValida .administracionesPublicasConAutorizacionDelObligado true := by decide
example : ¬ CesionValida .administracionesPublicasConAutorizacionDelObligado false := by decide
example : ¬ CesionValida .otraFinalidad true := by decide

/-- [LGT 95.1] La letra k) no ampara una cesión sin autorización del obligado, aunque la finalidad esté
en la lista. -/
theorem la_letra_k_exige_autorizacion_del_obligado :
    ¬ CesionValida .administracionesPublicasConAutorizacionDelObligado false := by decide

/-- [LGT 95.1] La cesión al Ministerio Fiscal y a los órganos jurisdiccionales no necesita autorización
del obligado. -/
theorem la_cesion_penal_no_exige_autorizacion :
    CesionValida .jurisdiccionalesYMinisterioFiscal false := by decide

/-- Usos que el art. 95.1 permite dar a los datos reservados. -/
inductive UsoDeLosDatos where
  | aplicacionDeLosTributosYRecursos
  | imposicionDeSanciones
  | otroUso
  deriving Repr, DecidableEq

/-- [LGT 95.1] Los datos reservados solo pueden usarse para la efectiva aplicación de los tributos o
recursos cuya gestión tenga encomendada la Administración y para imponer las sanciones que procedan. -/
def UsoPermitido (u : UsoDeLosDatos) : Prop :=
  u = .aplicacionDeLosTributosYRecursos ∨ u = .imposicionDeSanciones

instance (u : UsoDeLosDatos) : Decidable (UsoPermitido u) := by
  unfold UsoPermitido
  infer_instance

example : UsoPermitido .aplicacionDeLosTributosYRecursos := by decide
example : UsoPermitido .imposicionDeSanciones := by decide
example : ¬ UsoPermitido .otroUso := by decide

/-- [LGT 95.2] La información se suministra preferentemente por medios informáticos o telemáticos, y
cuando las Administraciones pueden disponer de ella por esos medios no pueden exigir al interesado
certificados de la Administración tributaria. -/
def SePrefierenLosMediosElectronicos : Bool := true

/-- [LGT 95.2] No puede exigirse al interesado un certificado si la Administración ya dispone del dato
por medios electrónicos. -/
def PuedeExigirseCertificado (laAdministracionDisponePorMediosElectronicos : Bool) : Bool :=
  laAdministracionDisponePorMediosElectronicos == false

theorem la_preferencia_electronica_impide_exigir_certificados :
    PuedeExigirseCertificado true = false := by decide

/-- Gravedad de las faltas disciplinarias a efectos del art. 95.3. -/
inductive GravedadFalta where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq

/-- [LGT 95.3] La infracción del deber de sigilo sobre los datos reservados se considera siempre falta
disciplinaria muy grave. -/
def CalificacionDelQuebrantoDelSigilo : GravedadFalta := .muyGrave

/-- [LGT 95.3] Solo la falta muy grave es la calificación legal del quebranto del sigilo. -/
def CalificacionAdmisibleDelQuebranto (g : GravedadFalta) : Prop :=
  g = CalificacionDelQuebrantoDelSigilo

instance (g : GravedadFalta) : Decidable (CalificacionAdmisibleDelQuebranto g) := by
  unfold CalificacionAdmisibleDelQuebranto
  infer_instance

theorem el_quebranto_del_sigilo_nunca_es_leve :
    ¬ CalificacionAdmisibleDelQuebranto .leve := by decide

theorem el_quebranto_del_sigilo_nunca_es_grave :
    ¬ CalificacionAdmisibleDelQuebranto .grave := by decide

theorem el_quebranto_del_sigilo_solo_admite_la_muy_grave (g : GravedadFalta)
    (h : g ≠ .muyGrave) : ¬ CalificacionAdmisibleDelQuebranto g := by
  intro hg
  apply h
  have hc : (CalificacionDelQuebrantoDelSigilo : GravedadFalta) = .muyGrave := rfl
  exact hg.trans hc

/-- [LGT 95.4] El carácter reservado no impide la publicidad de los datos cuando se derive de la
normativa de la Unión Europea. -/
def ImpideElCaracterReservado (laPublicidadDerivaDeNormativaDeLaUnionEuropea : Bool) : Bool :=
  laPublicidadDerivaDeNormativaDeLaUnionEuropea == false

theorem la_publicidad_de_la_union_europea_vence_la_reserva :
    ImpideElCaracterReservado true = false := by decide

/-- Usos que el art. 95.5 permite a los retenedores y obligados a ingresos a cuenta. -/
inductive UsoPorRetenedor where
  | realizacionDePagosACuenta
  | otroUso
  deriving Repr, DecidableEq

/-- [LGT 95.5] Los retenedores solo pueden usar los datos de otros obligados para el correcto
cumplimiento y efectiva aplicación de la obligación de realizar pagos a cuenta; el resto de los datos
tiene carácter reservado y les sujeta al más estricto sigilo. -/
def UsoPermitidoAlRetenedor (u : UsoPorRetenedor) : Prop := u = .realizacionDePagosACuenta

instance (u : UsoPorRetenedor) : Decidable (UsoPermitidoAlRetenedor u) := by
  unfold UsoPermitidoAlRetenedor
  infer_instance

example : UsoPermitidoAlRetenedor .realizacionDePagosACuenta := by decide
example : ¬ UsoPermitidoAlRetenedor .otroUso := by decide

/-- [LGT 95.6] La cesión de información en el ámbito de la asistencia mutua se rige por el art. 177 ter
de la ley. -/
def LaCesionEnAsistenciaMutuaSeRigePorEl177Ter : Bool := true

theorem la_asistencia_mutua_tiene_regla_propia :
    LaCesionEnAsistenciaMutuaSeRigePorEl177Ter = true := rfl

/-! ### Publicidad de situaciones de incumplimiento relevante (art. 95 bis) -/

/-- [LGT 95bis.1.a] Importe que el total de deudas y sanciones pendientes debe superar para entrar en el
listado: 600.000 euros desde la Ley 11/2021, de 9 de julio. -/
def UmbralDelListadoDeMorosos : Centimos := euros 600000

/-- Situación de un deudor a efectos del listado del art. 95 bis. -/
structure SituacionDeudora where
  /-- Deudas tributarias pendientes de ingreso. -/
  deudasPendientesDeIngreso : Centimos := 0
  /-- Sanciones tributarias pendientes de ingreso. -/
  sancionesPendientesDeIngreso : Centimos := 0
  /-- Las deudas o sanciones no se han pagado transcurrido el plazo original de ingreso en periodo
  voluntario ([LGT 95bis.1.b]). -/
  impagadaTranscurridoElPlazoVoluntario : Bool := true
  /-- La deuda o sanción está aplazada o suspendida ([LGT 95bis.1], párrafo cuarto). -/
  aplazadaOSuspendida : Bool := false
  /-- El deudor lo es por haber sido declarado responsable solidario. -/
  esResponsableSolidario : Bool := false
  /-- Ha transcurrido el plazo de pago del art. 62.2 tras la notificación del acuerdo de declaración de
  responsabilidad y, en su caso, del acuerdo de exigencia de pago. -/
  transcurridoElPlazoDel62_2 : Bool := true
  /-- El deudor ha pagado la totalidad de la cantidad adeudada a la fecha de referencia antes de
  finalizar el plazo de alegaciones ([LGT 95bis.4]). -/
  pagoIntegroAntesDeTerminarLasAlegaciones : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 95bis.1.a] Importe conjunto de las deudas y sanciones pendientes de ingreso que se tiene en
cuenta para el umbral. -/
def ImporteTotalPendiente (s : SituacionDeudora) : Centimos :=
  s.deudasPendientesDeIngreso + s.sancionesPendientesDeIngreso

/-- [LGT 95bis.1] Concurren las circunstancias del apartado 1: el importe total de deudas y sanciones
pendientes supera 600.000 euros, no se ha pagado transcurrido el plazo original de ingreso en periodo
voluntario, no está aplazada ni suspendida y, si el deudor es responsable solidario, ha transcurrido el
plazo de pago del art. 62.2. -/
def ConcurrenLosRequisitos (s : SituacionDeudora) : Prop :=
  UmbralDelListadoDeMorosos < ImporteTotalPendiente s ∧
    s.impagadaTranscurridoElPlazoVoluntario = true ∧
      s.aplazadaOSuspendida = false ∧
        (s.esResponsableSolidario = false ∨ s.transcurridoElPlazoDel62_2 = true)

instance (s : SituacionDeudora) : Decidable (ConcurrenLosRequisitos s) := by
  unfold ConcurrenLosRequisitos ImporteTotalPendiente UmbralDelListadoDeMorosos
  infer_instance

/-- [LGT 95bis.1] [LGT 95bis.4] El deudor entra en el listado si concurren los requisitos del apartado
1 y no ha pagado íntegramente la cantidad adeudada antes de finalizar el plazo de alegaciones. -/
def IncluibleEnElListado (s : SituacionDeudora) : Prop :=
  ConcurrenLosRequisitos s ∧ s.pagoIntegroAntesDeTerminarLasAlegaciones = false

instance (s : SituacionDeudora) : Decidable (IncluibleEnElListado s) := by
  unfold IncluibleEnElListado ConcurrenLosRequisitos ImporteTotalPendiente UmbralDelListadoDeMorosos
  infer_instance

example : UmbralDelListadoDeMorosos = euros 600000 := by decide
example : IncluibleEnElListado { deudasPendientesDeIngreso := euros 600001 } := by decide
example : ¬ IncluibleEnElListado { deudasPendientesDeIngreso := euros 600000 } := by decide
example : IncluibleEnElListado { deudasPendientesDeIngreso := euros 500000, sancionesPendientesDeIngreso := euros 100001 } := by decide
example : ¬ IncluibleEnElListado { deudasPendientesDeIngreso := euros 500001, sancionesPendientesDeIngreso := euros 99999 } := by decide
example : ¬ IncluibleEnElListado { deudasPendientesDeIngreso := euros 900000, aplazadaOSuspendida := true } := by decide
example : ¬ IncluibleEnElListado { deudasPendientesDeIngreso := euros 900000, impagadaTranscurridoElPlazoVoluntario := false } := by decide
example : ¬ IncluibleEnElListado { deudasPendientesDeIngreso := euros 900000, pagoIntegroAntesDeTerminarLasAlegaciones := true } := by decide
example : IncluibleEnElListado { deudasPendientesDeIngreso := euros 900000, esResponsableSolidario := true } := by decide
example : ¬ IncluibleEnElListado { deudasPendientesDeIngreso := euros 900000, esResponsableSolidario := true, transcurridoElPlazoDel62_2 := false } := by decide

/-- [LGT 95bis.1.a] El umbral es estricto: superar 600.000 euros, no alcanzarlos.

Interpretación: «supere el importe de 600.000 euros» es una desigualdad estricta, de modo que un total
exacto de 600.000 euros no entra en el listado.
Caso: un deudor con 600.000 euros exactos de deudas y sanciones pendientes no se publica; con 600.001,
sí.
Fuente: LGT 95bis.1.a («supere el importe de 600.000 euros»), en la redacción del art. 13.9 de la Ley
11/2021, de 9 de julio (BOE-A-2021-11473). -/
theorem el_umbral_del_listado_es_estricto (s : SituacionDeudora)
    (h : ImporteTotalPendiente s ≤ UmbralDelListadoDeMorosos) : ¬ IncluibleEnElListado s := by
  intro hi
  have hlt : UmbralDelListadoDeMorosos < ImporteTotalPendiente s := hi.1.1
  exact absurd hlt (Nat.not_lt.mpr h)

/-- [LGT 95bis.1.a] Las sanciones pendientes suman al umbral: con 500.000 euros de deuda y 100.001 de
sanciones se supera el umbral, y con 500.001 y 99.999 no. -/
theorem las_sanciones_cuentan_para_el_umbral :
    UmbralDelListadoDeMorosos < ImporteTotalPendiente { deudasPendientesDeIngreso := euros 500000, sancionesPendientesDeIngreso := euros 100001 } ∧
      ¬ UmbralDelListadoDeMorosos <
        ImporteTotalPendiente { deudasPendientesDeIngreso := euros 500001, sancionesPendientesDeIngreso := euros 99999 } := by decide

/-- [LGT 95bis.1] Una deuda aplazada o suspendida no se incluye en el listado. -/
theorem la_deuda_aplazada_no_se_publica (s : SituacionDeudora)
    (h : s.aplazadaOSuspendida = true) : ¬ IncluibleEnElListado s := by
  intro hi
  have h2 : s.aplazadaOSuspendida = false := hi.1.2.2.1
  rw [h] at h2
  exact Bool.false_ne_true h2.symm

/-- [LGT 95bis.4] Pagar la totalidad de la cantidad adeudada a la fecha de referencia antes de finalizar
el plazo de alegaciones excluye del listado. -/
theorem el_pago_integro_excluye_del_listado (s : SituacionDeudora)
    (h : s.pagoIntegroAntesDeTerminarLasAlegaciones = true) : ¬ IncluibleEnElListado s := by
  intro hi
  have h2 : s.pagoIntegroAntesDeTerminarLasAlegaciones = false := hi.2
  rw [h] at h2
  exact Bool.false_ne_true h2.symm

/-- [LGT 95bis.1] El responsable solidario solo se publica cuando ha transcurrido el plazo de pago del
art. 62.2 tras la notificación del acuerdo de declaración de responsabilidad. -/
theorem el_responsable_solidario_necesita_el_plazo_del_62_2 (s : SituacionDeudora)
    (hr : s.esResponsableSolidario = true) (hp : s.transcurridoElPlazoDel62_2 = false) :
    ¬ IncluibleEnElListado s := by
  intro hi
  have h2 : s.esResponsableSolidario = false ∨ s.transcurridoElPlazoDel62_2 = true := hi.1.2.2.2
  rcases h2 with h2 | h2
  · rw [hr] at h2
    exact Bool.false_ne_true h2.symm
  · rw [hp] at h2
    exact Bool.false_ne_true h2

/-- Datos de identificación que el listado incluye ([LGT 95bis.2]). -/
inductive TipoDeDeudor where
  | personaFisica
  | personaJuridicaOEntidadDel35_4
  deriving Repr, DecidableEq

/-- Una entrada del listado del art. 95 bis. -/
structure EntradaDelListado where
  /-- El deudor se identifica con su nombre y apellidos o su razón o denominación social completa. -/
  nombreORazonSocialCompleta : Bool := true
  /-- Se hace constar el número de identificación fiscal. -/
  nif : Bool := true
  /-- Se publica el importe conjunto de las deudas y sanciones pendientes tenidas en cuenta. -/
  importeConjunto : Option Centimos := some 0
  /-- Tipo de deudor, que determina qué identificación se publica. -/
  tipo : TipoDeDeudor := .personaFisica
  deriving Repr, DecidableEq

/-- [LGT 95bis.2] La entrada del listado está completa si identifica al deudor con su nombre o razón
social y su NIF y hace constar el importe conjunto de las deudas y sanciones pendientes. -/
def EntradaDelListado.Completa (e : EntradaDelListado) : Prop :=
  e.nombreORazonSocialCompleta = true ∧ e.nif = true ∧ e.importeConjunto.isSome = true

instance (e : EntradaDelListado) : Decidable e.Completa := by
  unfold EntradaDelListado.Completa
  infer_instance

example : ({} : EntradaDelListado).Completa := by decide
example : ¬ ({ nif := false } : EntradaDelListado).Completa := by decide
example : ¬ ({ importeConjunto := none } : EntradaDelListado).Completa := by decide

/-- [LGT 95bis.2] Tanto la persona física como la jurídica exigen NIF en el listado. -/
theorem el_listado_siempre_exige_nif (t : TipoDeDeudor) :
    ¬ ({ nif := false, tipo := t } : EntradaDelListado).Completa := by
  cases t <;> decide

/-- [LGT 95bis.3] En el ámbito del Estado la publicidad se refiere exclusivamente a los tributos de
titularidad estatal cuya aplicación, potestad sancionadora y revisión estén atribuidas en exclusiva a
los órganos del Estado, sin delegación a comunidades autónomas o entidades locales. -/
def AmbitoEstatalExclusivo (titularidadEstatal competenciaExclusivaSinDelegacion : Bool) : Prop :=
  titularidadEstatal = true ∧ competenciaExclusivaSinDelegacion = true

instance (titularidadEstatal competenciaExclusivaSinDelegacion : Bool) :
    Decidable (AmbitoEstatalExclusivo titularidadEstatal competenciaExclusivaSinDelegacion) := by
  unfold AmbitoEstatalExclusivo
  infer_instance

example : AmbitoEstatalExclusivo true true := by decide
example : ¬ AmbitoEstatalExclusivo true false := by decide

/-- [LGT 95bis.3] La publicidad se aplica también a los tributos que integran la deuda aduanera. -/
def SePublicaTambienLaDeudaAduanera : Bool := true

theorem la_deuda_aduanera_entra_en_el_listado :
    SePublicaTambienLaDeudaAduanera = true := rfl

/-- [LGT 95bis.4] Fecha de referencia: 31 de diciembre del año anterior al del acuerdo de publicación. -/
def EsFechaDeReferencia (referencia : Fecha) (anioDelAcuerdo : Nat) : Prop :=
  referencia.dia = 31 ∧ referencia.mes = 12 ∧ referencia.anio + 1 = anioDelAcuerdo

instance (referencia : Fecha) (anioDelAcuerdo : Nat) :
    Decidable (EsFechaDeReferencia referencia anioDelAcuerdo) := by
  unfold EsFechaDeReferencia
  infer_instance

example : EsFechaDeReferencia ⟨2025, 12, 31⟩ 2026 := by decide
example : ¬ EsFechaDeReferencia ⟨2025, 12, 30⟩ 2026 := by decide
example : ¬ EsFechaDeReferencia ⟨2026, 12, 31⟩ 2026 := by decide

/-- [LGT 95bis.4] Plazo para formular alegaciones: 10 días desde el siguiente al de recepción de la
comunicación de la propuesta de inclusión. -/
def PlazoDeAlegaciones95bisDias : Nat := 10

/-- [LGT 95bis.4] La alegación está en plazo si se formula dentro de los diez días. -/
def AlegacionEnPlazo (dias : Nat) : Prop := dias ≤ PlazoDeAlegaciones95bisDias

instance (dias : Nat) : Decidable (AlegacionEnPlazo dias) := by
  unfold AlegacionEnPlazo
  infer_instance

example : AlegacionEnPlazo 10 := by decide
example : ¬ AlegacionEnPlazo 11 := by decide

/-- [LGT 95bis.4] Motivos de alegación frente a la propuesta de inclusión. -/
inductive MotivoDeAlegacion where
  | errorMaterial
  | errorDeHecho
  | errorAritmetico
  | pagoEfectuado
  /-- Discrepancia sobre la procedencia de la deuda o la sanción. -/
  | discrepanciaSobreLaProcedenciaDeLaDeuda
  deriving Repr, DecidableEq

/-- [LGT 95bis.4] Las alegaciones han de referirse exclusivamente a errores materiales, de hecho o
aritméticos en relación con los requisitos del apartado 1 o a los pagos efectuados. -/
def MotivoAdmisible (m : MotivoDeAlegacion) : Bool :=
  match m with
  | .errorMaterial => true
  | .errorDeHecho => true
  | .errorAritmetico => true
  | .pagoEfectuado => true
  | .discrepanciaSobreLaProcedenciaDeLaDeuda => false

/-- [LGT 95bis.4] La alegación es admisible si el motivo está en la lista cerrada, se presenta en plazo
y, cuando alega un pago, se aporta justificación fehaciente del mismo. -/
def AlegacionAdmisible (m : MotivoDeAlegacion) (dias : Nat)
    (conJustificacionFehacienteDelPago : Bool) : Prop :=
  MotivoAdmisible m = true ∧ dias ≤ PlazoDeAlegaciones95bisDias ∧
    (m = .pagoEfectuado → conJustificacionFehacienteDelPago = true)

instance (m : MotivoDeAlegacion) (dias : Nat) (conJustificacionFehacienteDelPago : Bool) :
    Decidable (AlegacionAdmisible m dias conJustificacionFehacienteDelPago) := by
  unfold AlegacionAdmisible MotivoAdmisible PlazoDeAlegaciones95bisDias
  infer_instance

example : AlegacionAdmisible .errorAritmetico 10 false := by decide
example : AlegacionAdmisible .pagoEfectuado 5 true := by decide
example : ¬ AlegacionAdmisible .pagoEfectuado 5 false := by decide
example : ¬ AlegacionAdmisible .errorMaterial 11 true := by decide
example : ¬ AlegacionAdmisible .discrepanciaSobreLaProcedenciaDeLaDeuda 3 true := by decide

/-- [LGT 95bis.4] La disconformidad con la procedencia de la deuda no es motivo de alegación en este
trámite, que solo sirve para errores materiales, de hecho o aritméticos y para acreditar pagos. -/
theorem la_procedencia_de_la_deuda_no_se_aleja_aqui :
    ¬ AlegacionAdmisible .discrepanciaSobreLaProcedenciaDeLaDeuda 3 true := by decide

/-- [LGT 95bis.4] Alegar un pago sin justificación fehaciente no es una alegación admisible. -/
theorem el_pago_alegado_exige_justificacion :
    ¬ AlegacionAdmisible .pagoEfectuado 5 false := by decide

/-- [LGT 95bis.4] Una rectificación del listado procede cuando se acredita que no concurren los
requisitos del apartado 1 o cuando se ha satisfecho la totalidad de la deuda. -/
def ProcedeRectificacion (noConcurrenLosRequisitos pagoIntegro : Bool) : Prop :=
  noConcurrenLosRequisitos = true ∨ pagoIntegro = true

instance (noConcurrenLosRequisitos pagoIntegro : Bool) :
    Decidable (ProcedeRectificacion noConcurrenLosRequisitos pagoIntegro) := by
  unfold ProcedeRectificacion
  infer_instance

example : ProcedeRectificacion true false := by decide
example : ProcedeRectificacion false true := by decide
example : ¬ ProcedeRectificacion false false := by decide

/-- [LGT 95bis.4] La rectificación del listado puede acordarse también de oficio. -/
def LaRectificacionPuedeSerDeOficio : Bool := true

/-- [LGT 95bis.4] La notificación del acuerdo de publicación se entiende producida con la publicación
del acuerdo y del listado. -/
def NotificacionDelAcuerdoPorPublicacion : Bool := true

/-- [LGT 95bis.4] La publicación se produce en todo caso durante el primer semestre de cada año. -/
def PublicacionEnElPrimerSemestre (mes : Nat) : Prop := 1 ≤ mes ∧ mes ≤ 6

instance (mes : Nat) : Decidable (PublicacionEnElPrimerSemestre mes) := by
  unfold PublicacionEnElPrimerSemestre
  infer_instance

example : PublicacionEnElPrimerSemestre 6 := by decide
example : ¬ PublicacionEnElPrimerSemestre 7 := by decide
example : ¬ PublicacionEnElPrimerSemestre 0 := by decide

/-- [LGT 95bis.4] El listado deja de ser accesible una vez transcurridos tres meses desde la fecha de
publicación. -/
def MesesDeAccesibilidadDelListado : Nat := 3

/-- [LGT 95bis.4] El listado está accesible durante los tres meses siguientes a la publicación. -/
def ListadoAccesible (mesesDesdeLaPublicacion : Nat) : Prop :=
  mesesDesdeLaPublicacion ≤ MesesDeAccesibilidadDelListado

instance (mesesDesdeLaPublicacion : Nat) : Decidable (ListadoAccesible mesesDesdeLaPublicacion) := by
  unfold ListadoAccesible
  infer_instance

example : ListadoAccesible 3 := by decide
example : ¬ ListadoAccesible 4 := by decide

/-- [LGT 95bis.4] La publicación se hace por medios electrónicos y deben adoptarse las medidas necesarias
para impedir la indexación de su contenido en motores de búsqueda. -/
def PublicacionNoIndexable (indexablePorMotoresDeBusqueda : Bool) : Prop :=
  indexablePorMotoresDeBusqueda = false

instance (indexablePorMotoresDeBusqueda : Bool) :
    Decidable (PublicacionNoIndexable indexablePorMotoresDeBusqueda) := by
  unfold PublicacionNoIndexable
  infer_instance

example : PublicacionNoIndexable false := by decide
example : ¬ PublicacionNoIndexable true := by decide

/-- [LGT 95bis.4] El tratamiento de los datos se sujeta al Reglamento (UE) 2016/679 y a la Ley Orgánica
3/2018, de 5 de diciembre. -/
def TratamientoConformeAlRGPD : Bool := true

/-- Órganos que pueden dictar el acuerdo de publicación. -/
inductive OrganoQueAcuerda where
  | directorGeneralDeLaAgenciaEstatalDeAdministracionTributaria
  | otroOrgano
  deriving Repr, DecidableEq

/-- [LGT 95bis.5] En el ámbito de competencias del Estado, el acuerdo de publicación lo dicta el
Director General de la Agencia Estatal de Administración Tributaria. -/
def CompetenteParaElAcuerdoDePublicacion (o : OrganoQueAcuerda) : Prop :=
  o = .directorGeneralDeLaAgenciaEstatalDeAdministracionTributaria

instance (o : OrganoQueAcuerda) : Decidable (CompetenteParaElAcuerdoDePublicacion o) := by
  unfold CompetenteParaElAcuerdoDePublicacion
  infer_instance

theorem el_director_general_de_la_aeat_es_el_competente :
    CompetenteParaElAcuerdoDePublicacion
      .directorGeneralDeLaAgenciaEstatalDeAdministracionTributaria := by decide

theorem otro_organo_no_puede_acordar_la_publicacion :
    ¬ CompetenteParaElAcuerdoDePublicacion .otroOrgano := by decide

/-- Actuaciones del procedimiento del art. 95 bis. -/
inductive ActuacionDel95bis where
  | propuestaDeInclusion
  | acuerdoDePublicacion
  | rectificacionDelListado
  deriving Repr, DecidableEq

/-- [LGT 95bis.6] Las actuaciones del procedimiento de publicidad no constituyen causa de interrupción de
la prescripción a los efectos del art. 68. -/
def InterrumpeLaPrescripcion (a : ActuacionDel95bis) : Bool :=
  match a with
  | .propuestaDeInclusion => false
  | .acuerdoDePublicacion => false
  | .rectificacionDelListado => false

theorem la_publicidad_del_95bis_no_interrumpe_la_prescripcion (a : ActuacionDel95bis) :
    InterrumpeLaPrescripcion a = false := by
  cases a <;> rfl

/-- [LGT 95bis.6] El listado refleja la situación existente a la fecha de referencia, sin que la
publicación resulte afectada por las actuaciones posteriores del deudor salvo el pago en los términos
del apartado 4. -/
def AdmiteActuacionesPosteriores (hayPagoIntegroEnElPlazoDeAlegaciones : Bool) : Bool :=
  hayPagoIntegroEnElPlazoDeAlegaciones == false

theorem la_publicacion_se_congela_en_la_fecha_de_referencia :
    AdmiteActuacionesPosteriores false = true := by decide

/-- [LGT 95bis.6] La publicidad no afecta al régimen de impugnación de las deudas ni a las actuaciones y
procedimientos de aplicación de los tributos posteriores. -/
def LaPublicidadAfectaAlRegimenDeImpugnacion : Bool := false
def LaPublicidadImpideActuacionesPosteriores : Bool := false

theorem la_lista_de_morosos_no_cierra_la_puerta_a_impugnar :
    LaPublicidadAfectaAlRegimenDeImpugnacion = false ∧
      LaPublicidadImpideActuacionesPosteriores = false := by decide

/-- [LGT 95bis.7] El acuerdo de publicación del listado pone fin a la vía administrativa. -/
def ElAcuerdoDePublicacionPoneFinALaViaAdministrativa : Bool := true

theorem el_acuerdo_de_publicacion_agota_la_via_administrativa :
    ElAcuerdoDePublicacionPoneFinALaViaAdministrativa = true := rfl

/-! ### Utilización de tecnologías informáticas y telemáticas (art. 96) -/

/-- [LGT 96.2] Los ciudadanos pueden relacionarse con la Administración por medios electrónicos cuando
sea compatible con los medios técnicos de que disponga, con las garantías y requisitos de cada
procedimiento. -/
def PuedeRelacionarseElectronicamente (compatibleConLosMediosTecnicos : Bool) : Prop :=
  compatibleConLosMediosTecnicos = true

instance (compatibleConLosMediosTecnicos : Bool) :
    Decidable (PuedeRelacionarseElectronicamente compatibleConLosMediosTecnicos) := by
  unfold PuedeRelacionarseElectronicamente
  infer_instance

example : PuedeRelacionarseElectronicamente true := by decide
example : ¬ PuedeRelacionarseElectronicamente false := by decide

/-- Actuación administrativa automatizada ([LGT 96.3]). -/
structure ActuacionAutomatizada where
  /-- Queda garantizada la identificación de la Administración tributaria actuante. -/
  identificaALaAdministracionActuante : Bool := true
  /-- Queda garantizada la identificación de los órganos competentes para la programación y supervisión
  del sistema de información. -/
  identificaAlOrganoDeProgramacionYSupervision : Bool := true
  /-- Queda garantizada la identificación de los órganos competentes para resolver los recursos que
  puedan interponerse. -/
  identificaAlOrganoQueResuelveLosRecursos : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 96.3] Cuando la Administración actúa de forma automatizada debe garantizar la identificación de
los órganos competentes para programar y supervisar el sistema y para resolver los recursos. -/
def IdentificacionSuficiente (a : ActuacionAutomatizada) : Prop :=
  a.identificaALaAdministracionActuante = true ∧
    a.identificaAlOrganoDeProgramacionYSupervision = true ∧
      a.identificaAlOrganoQueResuelveLosRecursos = true

instance (a : ActuacionAutomatizada) : Decidable (IdentificacionSuficiente a) := by
  unfold IdentificacionSuficiente
  infer_instance

example : IdentificacionSuficiente {} := by decide
example : ¬ IdentificacionSuficiente { identificaAlOrganoQueResuelveLosRecursos := false } := by
  decide

/-- [LGT 96.3] Sin identificar el órgano que resuelve los recursos, la actuación automatizada no cumple
las garantías del precepto. -/
theorem la_actuacion_automatizada_debe_identificar_al_que_resuelve :
    ¬ IdentificacionSuficiente { identificaAlOrganoQueResuelveLosRecursos := false } := by decide

/-- Programa o aplicación informática de la Administración ([LGT 96.4]). -/
structure ProgramaInformatico where
  /-- Ha sido previamente aprobado por la Administración tributaria en la forma reglamentaria. -/
  aprobadoPreviamente : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 96.4] Los programas y aplicaciones que la Administración vaya a utilizar para el ejercicio de
sus potestades han de ser previamente aprobados por ella. -/
def PuedeUsarseParaEjercerPotestades (p : ProgramaInformatico) : Prop :=
  p.aprobadoPreviamente = true

instance (p : ProgramaInformatico) : Decidable (PuedeUsarseParaEjercerPotestades p) := by
  unfold PuedeUsarseParaEjercerPotestades
  infer_instance

example : ¬ PuedeUsarseParaEjercerPotestades {} := by decide
example : PuedeUsarseParaEjercerPotestades { aprobadoPreviamente := true } := by decide

/-- [LGT 96.5] Los documentos electrónicos tienen la misma validez y eficacia que los originales siempre
que quede garantizada su autenticidad, integridad y conservación. -/
structure DocumentoElectronico where
  autenticidadGarantizada : Bool := true
  integridadGarantizada : Bool := true
  conservacionGarantizada : Bool := true
  /-- Recepción por el interesado, cuando proceda. -/
  recepcionGarantizada : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 96.5] La validez y eficacia del documento electrónico exige autenticidad, integridad y
conservación garantizadas. -/
def MismaValidezQueElOriginal (d : DocumentoElectronico) : Prop :=
  d.autenticidadGarantizada = true ∧ d.integridadGarantizada = true ∧
    d.conservacionGarantizada = true

instance (d : DocumentoElectronico) : Decidable (MismaValidezQueElOriginal d) := by
  unfold MismaValidezQueElOriginal
  infer_instance

example : MismaValidezQueElOriginal {} := by decide
example : ¬ MismaValidezQueElOriginal { integridadGarantizada := false } := by decide

/-- [LGT 96.5] Un documento electrónico sin integridad garantizada no vale como el original aunque se
haya recibido. -/
theorem sin_integridad_no_hay_validez : ¬ MismaValidezQueElOriginal { integridadGarantizada := false } :=
  by decide

/-! ## Título III, Capítulo II. Normas comunes sobre actuaciones y procedimientos (arts. 97 a 116) -/

/-! ### Regulación de las actuaciones y procedimientos (art. 97) -/

/-- Fuentes que ordena el art. 97. -/
inductive FuenteProcedimental where
  | normasEspecialesDelTituloIII
  | normativaReglamentariaDeDesarrollo
  | normasProcedimentalesDeOtrasLeyesTributarias
  | disposicionesGeneralesSobreProcedimientosAdministrativos
  deriving Repr, DecidableEq

/-- Grado en que cada fuente se aplica. -/
inductive GradoDeAplicacion where
  | directa
  | supletoria
  deriving Repr, DecidableEq

/-- [LGT 97] Las actuaciones y procedimientos se rigen por las normas especiales del Título III y su
reglamento y por las normas procedimentales de otras leyes tributarias y su desarrollo; las
disposiciones generales sobre procedimientos administrativos se aplican supletoriamente. -/
def GradoDeLaFuente (f : FuenteProcedimental) : GradoDeAplicacion :=
  match f with
  | .normasEspecialesDelTituloIII => .directa
  | .normativaReglamentariaDeDesarrollo => .directa
  | .normasProcedimentalesDeOtrasLeyesTributarias => .directa
  | .disposicionesGeneralesSobreProcedimientosAdministrativos => .supletoria

theorem solo_la_norma_general_es_supletoria (f : FuenteProcedimental) :
    (GradoDeLaFuente f = .supletoria) ↔
      f = .disposicionesGeneralesSobreProcedimientosAdministrativos := by
  cases f <;> decide

/-- [LGT 97.b] La norma general del procedimiento administrativo es supletoria: no desplaza a la
especial tributaria. -/
theorem la_norma_general_no_desplaza_a_la_especial (f : FuenteProcedimental)
    (h : f ≠ .disposicionesGeneralesSobreProcedimientosAdministrativos) :
    GradoDeLaFuente f = .directa := by
  cases f <;> first | rfl | exact absurd rfl h

/-! ### Iniciación de los procedimientos (art. 98) -/

/-- Formas de iniciación del art. 98.1. -/
inductive FormaDeInicio where
  | deOficio
  | autoliquidacion
  | declaracion
  | comunicacion
  | solicitud
  | otroMedioPrevistoEnLaNormativa
  deriving Repr, DecidableEq

/-- [LGT 98.1] Las actuaciones y procedimientos pueden iniciarse de oficio o a instancia del obligado
por cualquiera de los medios previstos. -/
def IniciaElProcedimiento (f : FormaDeInicio) : Bool :=
  match f with
  | .deOficio => true
  | .autoliquidacion => true
  | .declaracion => true
  | .comunicacion => true
  | .solicitud => true
  | .otroMedioPrevistoEnLaNormativa => true

theorem la_autoliquidacion_inicia_el_procedimiento : IniciaElProcedimiento .autoliquidacion = true :=
  by decide

/-- Documento de iniciación del art. 98.2. -/
structure DocumentoDeInicio where
  /-- Hace constar el nombre y apellidos o la razón social del obligado. -/
  nombreYApellidosORazonSocial : Bool := true
  /-- Hace constar el número de identificación fiscal del obligado. -/
  numeroDeIdentificacionFiscal : Bool := true
  /-- Existe representante. -/
  hayRepresentante : Bool := false
  /-- Se identifica a la persona que representa, cuando la hay. -/
  representanteIdentificado : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 98.2] El documento de iniciación debe incluir el nombre y apellidos o razón social y el NIF del
obligado y, en su caso, de la persona que lo represente. -/
def DocumentoDeInicio.Completo (d : DocumentoDeInicio) : Prop :=
  d.nombreYApellidosORazonSocial = true ∧ d.numeroDeIdentificacionFiscal = true ∧
    (d.hayRepresentante = false ∨ d.representanteIdentificado = true)

instance (d : DocumentoDeInicio) : Decidable d.Completo := by
  unfold DocumentoDeInicio.Completo
  infer_instance

example : ({} : DocumentoDeInicio).Completo := by decide
example : ¬ ({ numeroDeIdentificacionFiscal := false } : DocumentoDeInicio).Completo := by decide
example : ¬ ({ hayRepresentante := true } : DocumentoDeInicio).Completo := by decide
example : ({ hayRepresentante := true, representanteIdentificado := true } :
  DocumentoDeInicio).Completo := by decide

/-- [LGT 98.2] Con representante, el documento está incompleto si no se identifica a quien representa. -/
theorem con_representante_hay_que_identificarlo :
    ¬ ({ hayRepresentante := true } : DocumentoDeInicio).Completo := by decide

/-- [LGT 98.3] La Administración puede aprobar modelos y sistemas normalizados para los casos en que se
produzca la tramitación masiva de las actuaciones y procedimientos. -/
def ModeloNormalizadoProcedente (tramitacionMasiva : Bool) : Prop := tramitacionMasiva = true

instance (tramitacionMasiva : Bool) : Decidable (ModeloNormalizadoProcedente tramitacionMasiva) := by
  unfold ModeloNormalizadoProcedente
  infer_instance

example : ModeloNormalizadoProcedente true := by decide
example : ¬ ModeloNormalizadoProcedente false := by decide

/-- [LGT 98.4] En el ámbito de competencias del Estado, el Ministro de Hacienda puede determinar los
supuestos y condiciones en que los obligados deben presentar por medios telemáticos. -/
def PuedeExigirsePresentacionTelematica (ambitoDelEstado ministroDeHacienda : Bool) : Prop :=
  ambitoDelEstado = true ∧ ministroDeHacienda = true

instance (ambitoDelEstado ministroDeHacienda : Bool) :
    Decidable (PuedeExigirsePresentacionTelematica ambitoDelEstado ministroDeHacienda) := by
  unfold PuedeExigirsePresentacionTelematica
  infer_instance

example : PuedeExigirsePresentacionTelematica true true := by decide
example : ¬ PuedeExigirsePresentacionTelematica false true := by decide

/-! ### Desarrollo de las actuaciones y procedimientos (art. 99) -/

/-- [LGT 99.2] El obligado puede rehusar la presentación de documentos que no resulten exigibles por la
normativa tributaria y de los que ya presentó y obran en poder de la Administración actuante. -/
def PuedeRehusarLaPresentacion (exigiblePorLaNormativa yaPresentadoYEnPoderDeLaAdministracion : Bool) :
    Prop :=
  exigiblePorLaNormativa = false ∨ yaPresentadoYEnPoderDeLaAdministracion = true

instance (exigiblePorLaNormativa yaPresentadoYEnPoderDeLaAdministracion : Bool) :
    Decidable (PuedeRehusarLaPresentacion exigiblePorLaNormativa
      yaPresentadoYEnPoderDeLaAdministracion) := by
  unfold PuedeRehusarLaPresentacion
  infer_instance

example : PuedeRehusarLaPresentacion false false := by decide
example : PuedeRehusarLaPresentacion true true := by decide
example : ¬ PuedeRehusarLaPresentacion true false := by decide

/-- [LGT 99.3] El obligado tiene derecho a que se le expida certificación de las autoliquidaciones,
declaraciones y comunicaciones presentadas o de extremos concretos de las mismas. -/
def ProcedeExpedirCertificacion (solicitada : Bool) : Prop := solicitada = true

instance (solicitada : Bool) : Decidable (ProcedeExpedirCertificacion solicitada) := by
  unfold ProcedeExpedirCertificacion
  infer_instance

example : ProcedeExpedirCertificacion true := by decide
example : ¬ ProcedeExpedirCertificacion false := by decide

/-- [LGT 99.4] El obligado que sea parte puede obtener copia de los documentos del expediente, salvo que
afecten a intereses de terceros o a la intimidad de otras personas o lo disponga la normativa. -/
def ProcedeLaCopia (afectaAInteresesDeTerceros afectaALaIntimidadDeOtrasPersonas loProhibeLaNormativa :
    Bool) : Prop :=
  afectaAInteresesDeTerceros = false ∧ afectaALaIntimidadDeOtrasPersonas = false ∧
    loProhibeLaNormativa = false

instance (afectaAInteresesDeTerceros afectaALaIntimidadDeOtrasPersonas loProhibeLaNormativa : Bool) :
    Decidable (ProcedeLaCopia afectaAInteresesDeTerceros afectaALaIntimidadDeOtrasPersonas
      loProhibeLaNormativa) := by
  unfold ProcedeLaCopia
  infer_instance

example : ProcedeLaCopia false false false := by decide
example : ¬ ProcedeLaCopia true false false := by decide
example : ¬ ProcedeLaCopia false true false := by decide

/-- [LGT 99.5] El acceso a los registros y documentos de un expediente concluido solo puede solicitarlo
el obligado que haya sido parte en el procedimiento. -/
def PuedeAccederAExpedienteConcluido (fueParteEnElProcedimiento : Bool) : Prop :=
  fueParteEnElProcedimiento = true

instance (fueParteEnElProcedimiento : Bool) :
    Decidable (PuedeAccederAExpedienteConcluido fueParteEnElProcedimiento) := by
  unfold PuedeAccederAExpedienteConcluido
  infer_instance

example : PuedeAccederAExpedienteConcluido true := by decide
example : ¬ PuedeAccederAExpedienteConcluido false := by decide

/-- [LGT 99.6] Para la práctica de la prueba no es necesaria la apertura de un período específico ni la
comunicación previa de las actuaciones a los interesados. -/
def ExigePeriodoEspecificoDePrueba : Bool := false

theorem la_prueba_no_exige_periodo_propio : ExigePeriodoEspecificoDePrueba = false := rfl

/-- Documentos en que se documentan las actuaciones ([LGT 99.7]). -/
inductive ClaseDeDocumento where
  | comunicacion
  | diligencia
  | informe
  deriving Repr, DecidableEq

/-- [LGT 99.7] Las diligencias son documentos públicos que hacen constar hechos y manifestaciones, pero
no pueden contener propuestas de liquidaciones tributarias. -/
def ContieneUnaPropuestaProhibida (d : ClaseDeDocumento) (contienePropuesta : Bool) : Prop :=
  d = .diligencia ∧ contienePropuesta = true

instance (d : ClaseDeDocumento) (contienePropuesta : Bool) :
    Decidable (ContieneUnaPropuestaProhibida d contienePropuesta) := by
  unfold ContieneUnaPropuestaProhibida
  infer_instance

example : ContieneUnaPropuestaProhibida .diligencia true := by decide
example : ¬ ContieneUnaPropuestaProhibida .diligencia false := by decide
example : ¬ ContieneUnaPropuestaProhibida .informe true := by decide

/-- [LGT 99.7] Una diligencia con propuesta de liquidación es una diligencia ilegal; el informe no está
sujeto a esa prohibición. -/
theorem la_diligencia_no_admite_propuesta_de_liquidacion :
    ContieneUnaPropuestaProhibida .diligencia true ∧ ¬ ContieneUnaPropuestaProhibida .informe true := by
  decide

/-- Alcance de la nulidad de una propuesta insertada en una diligencia. -/
inductive AlcanceDeLaNulidad where
  | soloLaPropuesta
  | todoElProcedimiento
  deriving Repr, DecidableEq

/-- [LGT 99.7] Qué se lleva por delante una propuesta de liquidación insertada en una diligencia, según
el criterio del módulo. -/
def AlcanceDeLaNulidadDeLaPropuesta (c : Criterios := {}) : AlcanceDeLaNulidad :=
  if c.propuestaEnDiligenciaAnulaElProcedimiento then .todoElProcedimiento else .soloLaPropuesta

theorem la_propuesta_en_diligencia_solo_anula_la_propuesta :
    AlcanceDeLaNulidadDeLaPropuesta {} = .soloLaPropuesta := by
  unfold AlcanceDeLaNulidadDeLaPropuesta
  exact ite_eq_right (by decide)

theorem con_el_criterio_contrario_cae_el_procedimiento (c : Criterios)
    (h : c.propuestaEnDiligenciaAnulaElProcedimiento = true) :
    AlcanceDeLaNulidadDeLaPropuesta c = .todoElProcedimiento := by
  unfold AlcanceDeLaNulidadDeLaPropuesta
  exact ite_eq_left h

/-- [LGT 99.8] Duración mínima del trámite de alegaciones: diez días. -/
def DuracionMinimaDeAlegacionesDias : Nat := 10

/-- [LGT 99.8] Duración máxima del trámite de alegaciones: quince días. -/
def DuracionMaximaDeAlegacionesDias : Nat := 15

/-- [LGT 99.8] El trámite de alegaciones posterior a la propuesta de resolución no puede durar menos de
diez días ni más de quince. -/
def DuracionDeAlegacionesValida (dias : Nat) : Prop :=
  DuracionMinimaDeAlegacionesDias ≤ dias ∧ dias ≤ DuracionMaximaDeAlegacionesDias

instance (dias : Nat) : Decidable (DuracionDeAlegacionesValida dias) := by
  unfold DuracionDeAlegacionesValida DuracionMinimaDeAlegacionesDias DuracionMaximaDeAlegacionesDias
  infer_instance

example : DuracionDeAlegacionesValida 10 := by decide
example : DuracionDeAlegacionesValida 15 := by decide
example : ¬ DuracionDeAlegacionesValida 9 := by decide
example : ¬ DuracionDeAlegacionesValida 16 := by decide

/-- [LGT 99.8] Nueve días de alegaciones quedan por debajo del mínimo y dieciséis por encima del
máximo. -/
theorem el_margen_del_99_8_es_de_diez_a_quince :
    ¬ DuracionDeAlegacionesValida 9 ∧ ¬ DuracionDeAlegacionesValida 16 ∧
      DuracionDeAlegacionesValida 12 := by decide

/-- [LGT 99.8] Se puede prescindir del trámite de audiencia previo a la propuesta cuando se suscriben
actas con acuerdo o cuando la norma del procedimiento prevé un trámite de alegaciones posterior. -/
def PuedePrescindirseDeLaAudiencia (actaConAcuerdo trámiteDeAlegacionesPosterior : Bool) : Prop :=
  actaConAcuerdo = true ∨ trámiteDeAlegacionesPosterior = true

instance (actaConAcuerdo trámiteDeAlegacionesPosterior : Bool) :
    Decidable (PuedePrescindirseDeLaAudiencia actaConAcuerdo trámiteDeAlegacionesPosterior) := by
  unfold PuedePrescindirseDeLaAudiencia
  infer_instance

example : PuedePrescindirseDeLaAudiencia true false := by decide
example : PuedePrescindirseDeLaAudiencia false true := by decide
example : ¬ PuedePrescindirseDeLaAudiencia false false := by decide

/-- [LGT 99.8] Sin acta con acuerdo y sin alegaciones posteriores, la audiencia previa es obligatoria. -/
theorem sin_acta_ni_alegaciones_posteriores_hay_audiencia :
    ¬ PuedePrescindirseDeLaAudiencia false false := by decide

/-- [LGT 99.9] La actuación por videoconferencia exige que la determine la Administración y la
conformidad del obligado con su uso y con la fecha y hora. -/
def VideoconferenciaProcedente (determinadaPorLaAdministracion conformidadDelObligado : Bool) : Prop :=
  determinadaPorLaAdministracion = true ∧ conformidadDelObligado = true

instance (determinadaPorLaAdministracion conformidadDelObligado : Bool) :
    Decidable (VideoconferenciaProcedente determinadaPorLaAdministracion conformidadDelObligado) := by
  unfold VideoconferenciaProcedente
  infer_instance

example : VideoconferenciaProcedente true true := by decide
example : ¬ VideoconferenciaProcedente true false := by decide

/-- [LGT 99.9] La Administración no puede imponer la videoconferencia: necesita la conformidad del
obligado. -/
theorem sin_conformidad_no_hay_videoconferencia :
    ¬ VideoconferenciaProcedente true false := by decide

/-! ### Terminación de los procedimientos (art. 100) -/

/-- Causas de terminación del art. 100.1. -/
inductive CausaDeTerminacion where
  | resolucion
  | desistimiento
  | renunciaAlDerecho
  | imposibilidadMaterialDeContinuar
  | caducidad
  | cumplimientoDeLaObligacionRequerida
  | otraCausaPrevistaEnElOrdenamiento
  deriving Repr, DecidableEq

/-- [LGT 100.1] Cualquiera de las causas enumeradas pone fin al procedimiento tributario. -/
def PoneFinAlProcedimiento (c : CausaDeTerminacion) : Bool :=
  match c with
  | .resolucion => true
  | .desistimiento => true
  | .renunciaAlDerecho => true
  | .imposibilidadMaterialDeContinuar => true
  | .caducidad => true
  | .cumplimientoDeLaObligacionRequerida => true
  | .otraCausaPrevistaEnElOrdenamiento => true

theorem toda_causa_del_100_1_termina_el_procedimiento (c : CausaDeTerminacion) :
    PoneFinAlProcedimiento c = true := by
  cases c <;> rfl

/-- [LGT 100.1] La resolución es la causa típica de terminación; el desistimiento no es una resolución. -/
def EsResolucion (c : CausaDeTerminacion) : Prop := c = .resolucion

instance (c : CausaDeTerminacion) : Decidable (EsResolucion c) := by
  unfold EsResolucion
  infer_instance

example : EsResolucion .resolucion := by decide
example : ¬ EsResolucion .desistimiento := by decide

/-- [LGT 100.2] La contestación efectuada de forma automatizada tiene consideración de resolución en los
procedimientos en que esté prevista esa forma de terminación. -/
def ResolucionAutomatizada (previstaEnElProcedimiento esAutomatizada : Bool) : Prop :=
  previstaEnElProcedimiento = true ∧ esAutomatizada = true

instance (previstaEnElProcedimiento esAutomatizada : Bool) :
    Decidable (ResolucionAutomatizada previstaEnElProcedimiento esAutomatizada) := by
  unfold ResolucionAutomatizada
  infer_instance

example : ResolucionAutomatizada true true := by decide
example : ¬ ResolucionAutomatizada false true := by decide

/-- [LGT 100.2] Donde el procedimiento no prevé la terminación automatizada, la contestación automática
no es resolución. -/
theorem sin_prevision_no_hay_resolucion_automatizada :
    ¬ ResolucionAutomatizada false true := by decide

/-! ### Liquidaciones tributarias (arts. 101 y 102) -/

/-- Carácter de la liquidación tributaria ([LGT 101.2]). -/
inductive CaracterDeLiquidacion where
  | provisional
  | definitiva
  deriving Repr, DecidableEq

/-- Datos de una liquidación a efectos del art. 101. -/
structure Liquidacion where
  /-- Se practica en el procedimiento inspector. -/
  enElProcedimientoInspector : Bool := false
  /-- Se comprueban e investigan la totalidad de los elementos de la obligación tributaria. -/
  comprobadosTodosLosElementos : Bool := false
  /-- Concurre alguno de los supuestos del apartado 4, que permiten la liquidación provisional en el
  procedimiento inspector. -/
  concurreAlgunSupuestoDelApartado4 : Bool := false
  /-- La normativa tributaria le otorga el carácter de definitiva. -/
  laNormativaLeOtorgaCaracterDefinitivo : Bool := false
  /-- Se dicta al amparo del art. 250.2. -/
  dictadaAlAmparoDel250_2 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 101.3] [LGT 101.4] Son definitivas las practicadas en el procedimiento inspector previa
comprobación e investigación de la totalidad de los elementos, salvo los supuestos del apartado 4, y las
demás a las que la normativa otorgue tal carácter; en los demás casos son provisionales.

Interpretación: el art. 101.4.c dice «en todo caso» tendrán carácter provisional las liquidaciones
dictadas al amparo del art. 250.2, de modo que esa regla prevalece sobre el carácter definitivo de la
letra b) del apartado 3. La bifurcación queda en `Criterios.liquidacionDel250SiempreProvisional`.
Caso: una liquidación dictada en el procedimiento inspector con comprobación total y al amparo del art.
250.2: con el criterio por defecto es provisional; con el criterio contrario, definitiva.
Fuente: LGT 101.3.b, 101.4.c y 250.2. -/
def CaracterDeLaLiquidacion (l : Liquidacion) (c : Criterios := {}) : CaracterDeLiquidacion :=
  if (l.dictadaAlAmparoDel250_2 = true && c.liquidacionDel250SiempreProvisional = true) then
    .provisional
  else if ((l.enElProcedimientoInspector = true && l.comprobadosTodosLosElementos = true &&
      l.concurreAlgunSupuestoDelApartado4 = false) || l.laNormativaLeOtorgaCaracterDefinitivo = true)
  then
    .definitiva
  else
    .provisional

example : CaracterDeLaLiquidacion { enElProcedimientoInspector := true, comprobadosTodosLosElementos := true } = .definitiva := by decide
example : CaracterDeLaLiquidacion { enElProcedimientoInspector := true, comprobadosTodosLosElementos := true, concurreAlgunSupuestoDelApartado4 := true } = .provisional := by
  decide
example : CaracterDeLaLiquidacion { laNormativaLeOtorgaCaracterDefinitivo := true } = .definitiva := by
  decide
example : CaracterDeLaLiquidacion {} = .provisional := by decide
example : CaracterDeLaLiquidacion { enElProcedimientoInspector := true, comprobadosTodosLosElementos := true, dictadaAlAmparoDel250_2 := true } = .provisional := by decide

/-- [LGT 101.3.a] [LGT 101.4] La comprobación de la totalidad de los elementos en el procedimiento
inspector da lugar a liquidación definitiva, pero un supuesto del apartado 4 la devuelve a provisional. -/
theorem la_comprobacion_total_cede_ante_el_apartado_4 :
    CaracterDeLaLiquidacion { enElProcedimientoInspector := true, comprobadosTodosLosElementos := true }
        = .definitiva ∧
      CaracterDeLaLiquidacion { enElProcedimientoInspector := true, comprobadosTodosLosElementos := true, concurreAlgunSupuestoDelApartado4 := true } = .provisional := by decide

/-- [LGT 101.4.c] La liquidación dictada al amparo del art. 250.2 es provisional en todo caso. -/
theorem la_liquidacion_del_250_2_es_provisional (l : Liquidacion)
    (h : l.dictadaAlAmparoDel250_2 = true) : CaracterDeLaLiquidacion l = .provisional := by
  unfold CaracterDeLaLiquidacion
  rw [ite_eq_left (by rw [h]; rfl)]

/-- [LGT 101.4.c] Con el criterio contrario, la misma liquidación del art. 250.2 puede ser definitiva si la
normativa del tributo se lo otorga. -/
theorem sin_el_criterio_del_250_2_puede_ser_definitiva :
    CaracterDeLaLiquidacion { enElProcedimientoInspector := true, comprobadosTodosLosElementos := true, dictadaAlAmparoDel250_2 := true, laNormativaLeOtorgaCaracterDefinitivo := true }
        { liquidacionDel250SiempreProvisional := false } = .definitiva := by decide

/-- [LGT 101.1] La Administración no está obligada a ajustar las liquidaciones a los datos consignados
por los obligados en las autoliquidaciones, declaraciones, comunicaciones o solicitudes. -/
def LaAdministracionDebeAjustarseALosDatosDelObligado : Bool := false

theorem la_liquidacion_puede_separarse_de_la_autoliquidacion :
    LaAdministracionDebeAjustarseALosDatosDelObligado = false := rfl

/-- Notificación de la liquidación ([LGT 102.2]). -/
structure NotificacionDeLiquidacion where
  /-- Identificación del obligado tributario. -/
  identificaAlObligado : Bool := true
  /-- Elementos determinantes de la cuantía de la deuda. -/
  elementosDeterminantesDeLaCuantia : Bool := true
  /-- La liquidación se ajusta a los datos consignados por el obligado y a su aplicación o interpretación
  de la normativa. -/
  seAjustaALosDatosYALaInterpretacionDelObligado : Bool := true
  /-- Motivación con los hechos y elementos esenciales y los fundamentos de derecho. -/
  motivacion : Bool := true
  /-- Medios de impugnación, órgano y plazo. -/
  mediosDeImpugnacionOrganoYPlazo : Bool := true
  /-- Lugar, plazo y forma de satisfacer la deuda. -/
  lugarPlazoYFormaDePago : Bool := true
  /-- Carácter provisional o definitivo. -/
  caracterProvisionalODefinitivo : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 102.2] La notificación de la liquidación expresa la identificación del obligado, los elementos
determinantes de la cuantía, la motivación cuando la liquidación no se ajusta a los datos o a la
interpretación del obligado, los medios de impugnación, el lugar, plazo y forma de pago y el carácter
provisional o definitivo. -/
def NotificacionSuficiente (n : NotificacionDeLiquidacion) : Prop :=
  n.identificaAlObligado = true ∧
    n.elementosDeterminantesDeLaCuantia = true ∧
      (n.seAjustaALosDatosYALaInterpretacionDelObligado = true ∨ n.motivacion = true) ∧
        n.mediosDeImpugnacionOrganoYPlazo = true ∧
          n.lugarPlazoYFormaDePago = true ∧ n.caracterProvisionalODefinitivo = true

instance (n : NotificacionDeLiquidacion) : Decidable (NotificacionSuficiente n) := by
  unfold NotificacionSuficiente
  infer_instance

example : NotificacionSuficiente {} := by decide
example : ¬ NotificacionSuficiente { seAjustaALosDatosYALaInterpretacionDelObligado := false, motivacion := false } := by decide
/-- [LGT 102.2.c] Si la liquidación se separa de los datos o de la interpretación del obligado, la
notificación sin motivación es insuficiente. -/
theorem sin_motivacion_la_notificacion_no_basta :
    ¬ NotificacionSuficiente { seAjustaALosDatosYALaInterpretacionDelObligado := false, motivacion := false } := by decide

/-- [LGT 102.2.c] Motivada, la notificación que se separa de los datos del obligado sí es suficiente. -/
theorem motivada_la_notificacion_basta :
    NotificacionSuficiente { seAjustaALosDatosYALaInterpretacionDelObligado := false, motivacion := true } := by decide

/-- [LGT 102.3] En los tributos de cobro periódico por recibo pueden notificarse colectivamente por
edictos las liquidaciones sucesivas, una vez notificada la del alta en el registro, padrón o matrícula. -/
def NotificacionColectivaPorEdictos (cobroPeriodicoPorRecibo altaYaNotificada : Bool) : Prop :=
  cobroPeriodicoPorRecibo = true ∧ altaYaNotificada = true

instance (cobroPeriodicoPorRecibo altaYaNotificada : Bool) :
    Decidable (NotificacionColectivaPorEdictos cobroPeriodicoPorRecibo altaYaNotificada) := by
  unfold NotificacionColectivaPorEdictos
  infer_instance

example : NotificacionColectivaPorEdictos true true := by decide
example : ¬ NotificacionColectivaPorEdictos true false := by decide

/-- [LGT 102.3] El aumento de base imponible sobre el de las declaraciones se notifica al contribuyente
con expresión concreta de los hechos, salvo que provenga de revalorizaciones generales autorizadas por
las leyes. -/
def AumentoDeBaseNotificableIndividualmente
    (provieneDeRevalorizacionesGeneralesAutorizadasPorLeyes : Bool) : Prop :=
  provieneDeRevalorizacionesGeneralesAutorizadasPorLeyes = false

instance (provieneDeRevalorizacionesGeneralesAutorizadasPorLeyes : Bool) :
    Decidable (AumentoDeBaseNotificableIndividualmente
      provieneDeRevalorizacionesGeneralesAutorizadasPorLeyes) := by
  unfold AumentoDeBaseNotificableIndividualmente
  infer_instance

example : AumentoDeBaseNotificableIndividualmente false := by decide
example : ¬ AumentoDeBaseNotificableIndividualmente true := by decide

/-- [LGT 102.4] Reglamentariamente pueden establecerse supuestos en que no es preceptiva la notificación
expresa, siempre que la Administración lo advierta por escrito al obligado o a su representante. -/
def DispensaDeNotificacionExpresa (previstaReglamentariamente advertidaPorEscrito : Bool) : Prop :=
  previstaReglamentariamente = true ∧ advertidaPorEscrito = true

instance (previstaReglamentariamente advertidaPorEscrito : Bool) :
    Decidable (DispensaDeNotificacionExpresa previstaReglamentariamente advertidaPorEscrito) := by
  unfold DispensaDeNotificacionExpresa
  infer_instance

example : DispensaDeNotificacionExpresa true true := by decide
example : ¬ DispensaDeNotificacionExpresa true false := by decide

/-- [LGT 102.4] La dispensa de notificación expresa exige la advertencia escrita previa. -/
theorem sin_advertencia_escrita_no_hay_dispensa :
    ¬ DispensaDeNotificacionExpresa true false := by decide

/-! ### Obligación de resolver (art. 103) -/

/-- Supuestos del art. 103.2 en que no existe obligación de resolver expresamente. -/
inductive SupuestoDelApartado2 where
  | soloComunicacionDeDerechos
  | caducidad
  | perdidaSobrevenidaDelObjeto
  | renuncia
  | desistimiento
  deriving Repr, DecidableEq

/-- [LGT 103.1] [LGT 103.2] La Administración está obligada a resolver expresamente todas las cuestiones
planteadas, salvo en los supuestos del apartado 2, y en ellos queda obligada a contestar si el interesado
pide expresamente que se declare la circunstancia. -/
def ExisteObligacionDeResolver (supuesto : Option SupuestoDelApartado2)
    (peticionExpresaDelInteresado : Bool) : Prop :=
  supuesto = none ∨ peticionExpresaDelInteresado = true

instance (supuesto : Option SupuestoDelApartado2) (peticionExpresaDelInteresado : Bool) :
    Decidable (ExisteObligacionDeResolver supuesto peticionExpresaDelInteresado) := by
  unfold ExisteObligacionDeResolver
  infer_instance

example : ExisteObligacionDeResolver none false := by decide
example : ExisteObligacionDeResolver (some .caducidad) true := by decide
example : ¬ ExisteObligacionDeResolver (some .caducidad) false := by decide
example : ¬ ExisteObligacionDeResolver (some .desistimiento) false := by decide

/-- [LGT 103.2] Con caducidad y sin petición del interesado no hay obligación de resolver expresamente; si
la pide, sí. -/
theorem la_caducidad_exime_de_resolver_salvo_peticion :
    ¬ ExisteObligacionDeResolver (some .caducidad) false ∧
      ExisteObligacionDeResolver (some .caducidad) true := by decide

/-- Actos que el art. 103.3 obliga a motivar. -/
inductive TipoDeActo where
  | liquidacion
  | comprobacionDeValor
  | imposicionDeUnaObligacion
  | denegacionDeUnBeneficioFiscal
  | suspensionDeLaEjecucion
  | otroActo
  deriving Repr, DecidableEq

/-- [LGT 103.3] Son motivados con referencia sucinta a los hechos y fundamentos de derecho los actos de
liquidación, los de comprobación de valor, los que impongan una obligación, los que denieguen un beneficio
fiscal o la suspensión de la ejecución y cuantos otros se dispongan en la normativa vigente. -/
def ExigeMotivacion (a : TipoDeActo) (laNormativaVigenteLoDispone : Bool) : Prop :=
  a ≠ .otroActo ∨ laNormativaVigenteLoDispone = true

instance (a : TipoDeActo) (laNormativaVigenteLoDispone : Bool) :
    Decidable (ExigeMotivacion a laNormativaVigenteLoDispone) := by
  unfold ExigeMotivacion
  infer_instance

example : ExigeMotivacion .liquidacion false := by decide
example : ExigeMotivacion .denegacionDeUnBeneficioFiscal false := by decide
example : ¬ ExigeMotivacion .otroActo false := by decide
example : ExigeMotivacion .otroActo true := by decide

/-- [LGT 103.3] Denegar un beneficio fiscal exige motivación aunque ninguna otra norma lo prevea. -/
theorem denegar_un_beneficio_exige_motivacion :
    ExigeMotivacion .denegacionDeUnBeneficioFiscal false := by decide

/-! ### Plazos de resolución y falta de resolución expresa (art. 104) -/

/-- [LGT 104.1] Plazo máximo general de resolución: seis meses. -/
def PlazoMaximoGeneralMeses : Nat := 6

/-- Datos del plazo de resolución de un procedimiento. -/
structure PlazoDeResolucion where
  /-- Meses que fija la normativa reguladora del procedimiento, si los fija. -/
  mesesQueFijaLaNormativa : Option Nat := none
  /-- El plazo está establecido por una norma con rango de ley. -/
  establecidoPorNormaConRangoDeLey : Bool := false
  /-- El plazo viene previsto en la normativa comunitaria europea. -/
  previstoEnNormativaComunitariaEuropea : Bool := false
  /-- Se trata del procedimiento de apremio, excluido del apartado 1. -/
  esProcedimientoDeApremio : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 104.1] Plazo que fija la normativa del procedimiento; si no fija ninguno, seis meses. -/
def PlazoDeLaNormativa (p : PlazoDeResolucion) : Nat :=
  p.mesesQueFijaLaNormativa.getD PlazoMaximoGeneralMeses

/-- [LGT 104.1] Excepciones a la barrera de los seis meses: norma con rango de ley o normativa comunitaria
europea. -/
def ExcepcionAlLimiteDeSeisMeses (p : PlazoDeResolucion) : Bool :=
  p.establecidoPorNormaConRangoDeLey || p.previstoEnNormativaComunitariaEuropea

/-- [LGT 104.1] El plazo máximo aplicable es el de la normativa del procedimiento, sin que pueda exceder
de seis meses salvo las excepciones legales y comunitarias; cuando la normativa no fija plazo, es de seis
meses. -/
def MesesAplicables (p : PlazoDeResolucion) : Nat :=
  if ExcepcionAlLimiteDeSeisMeses p then
    PlazoDeLaNormativa p
  else if PlazoDeLaNormativa p ≤ PlazoMaximoGeneralMeses then
    PlazoDeLaNormativa p
  else
    PlazoMaximoGeneralMeses

example : MesesAplicables {} = 6 := by decide
example : MesesAplicables { mesesQueFijaLaNormativa := some 4 } = 4 := by decide
example : MesesAplicables { mesesQueFijaLaNormativa := some 9 } = 6 := by decide
example : MesesAplicables { mesesQueFijaLaNormativa := some 9, establecidoPorNormaConRangoDeLey := true } = 9 := by decide
example : MesesAplicables { mesesQueFijaLaNormativa := some 12, previstoEnNormativaComunitariaEuropea := true } = 12 := by decide

/-- [LGT 104.1] Sin norma con rango de ley ni previsión comunitaria, el plazo máximo nunca excede de seis
meses. -/
theorem el_plazo_no_excede_de_seis_sin_excepcion (p : PlazoDeResolucion)
    (h : ExcepcionAlLimiteDeSeisMeses p = false) : MesesAplicables p ≤ 6 := by
  unfold MesesAplicables
  split
  · rename_i hexcepcion
    rw [h] at hexcepcion
    exact absurd hexcepcion (by simp)
  · split
    · assumption
    · exact Nat.le_refl 6

/-- [LGT 104.1] Cuando la normativa del procedimiento no fija plazo, el plazo máximo es el general de seis
meses. -/
theorem sin_plazo_de_la_normativa_rige_el_general :
    MesesAplicables { mesesQueFijaLaNormativa := none } = 6 := by
  unfold MesesAplicables PlazoDeLaNormativa ExcepcionAlLimiteDeSeisMeses PlazoMaximoGeneralMeses
  rw [ite_eq_right (by decide)]
  exact ite_true 6 6

/-- [LGT 104.1] Un plazo de nueve meses sin norma con rango de ley ni previsión comunitaria se recorta a
seis. -/
theorem el_plazo_de_nueve_meses_sin_ley_se_recorta_a_seis :
    MesesAplicables { mesesQueFijaLaNormativa := some 9 } = 6 := by
  unfold MesesAplicables PlazoDeLaNormativa ExcepcionAlLimiteDeSeisMeses PlazoMaximoGeneralMeses
  rw [ite_eq_right (by decide)]
  exact ite_false 9 6

/-- [LGT 104.1] Un plazo de nueve meses sin norma con rango de ley ni previsión comunitaria se recorta a
seis; con ley, se mantiene. -/
theorem un_plazo_de_nueve_meses_sin_ley_se_recorta :
    MesesAplicables { mesesQueFijaLaNormativa := some 9 } = 6 ∧
      MesesAplicables { mesesQueFijaLaNormativa := some 9, establecidoPorNormaConRangoDeLey := true } = 9 := by decide

/-- [LGT 104.1] El procedimiento de apremio queda excluido del plazo máximo: sus actuaciones pueden
extenderse hasta el plazo de prescripción del derecho de cobro. -/
def TienePlazoMaximoDeResolucion (p : PlazoDeResolucion) : Bool :=
  p.esProcedimientoDeApremio == false

theorem el_apremio_no_tiene_plazo_maximo :
    TienePlazoMaximoDeResolucion { esProcedimientoDeApremio := true } = false := by decide

/-- Forma de inicio a efectos del cómputo del art. 104.1. -/
inductive InicioDelProcedimiento where
  | deOficio
  | aInstanciaDelInteresado
  deriving Repr, DecidableEq

/-- Hito desde el que se cuenta el plazo. -/
inductive HitoDelComputo where
  | notificacionDelAcuerdoDeInicio
  | entradaEnElRegistroDelOrganoCompetente
  deriving Repr, DecidableEq

/-- [LGT 104.1] El plazo se cuenta, en los procedimientos iniciados de oficio, desde la notificación del
acuerdo de inicio, y en los iniciados a instancia del interesado, desde la entrada del documento en el
registro del órgano competente para su tramitación. -/
def HitoInicial (i : InicioDelProcedimiento) : HitoDelComputo :=
  match i with
  | .deOficio => .notificacionDelAcuerdoDeInicio
  | .aInstanciaDelInteresado => .entradaEnElRegistroDelOrganoCompetente

theorem los_dos_procedimientos_cuentan_desde_hitos_distintos :
    HitoInicial .deOficio ≠ HitoInicial .aInstanciaDelInteresado := by decide

theorem el_plazo_a_instancia_se_cuenta_desde_el_registro :
    HitoInicial .aInstanciaDelInteresado = .entradaEnElRegistroDelOrganoCompetente := rfl

theorem el_plazo_de_oficio_se_cuenta_desde_la_notificacion :
    HitoInicial .deOficio = .notificacionDelAcuerdoDeInicio := rfl

/-- [LGT 104.2] A los solos efectos de entender cumplida la obligación de notificar en plazo basta
acreditar un intento de notificación que contenga el texto íntegro de la resolución. -/
def IntentoDeNotificacionSuficiente (intentos : Nat) (conTextoIntegro : Bool) : Prop :=
  1 ≤ intentos ∧ conTextoIntegro = true

instance (intentos : Nat) (conTextoIntegro : Bool) :
    Decidable (IntentoDeNotificacionSuficiente intentos conTextoIntegro) := by
  unfold IntentoDeNotificacionSuficiente
  infer_instance

example : IntentoDeNotificacionSuficiente 1 true := by decide
example : ¬ IntentoDeNotificacionSuficiente 1 false := by decide
example : ¬ IntentoDeNotificacionSuficiente 0 true := by decide

/-- [LGT 104.2] La puesta a disposición en la sede electrónica o en la dirección electrónica habilitada
cumple la obligación de notificar en plazo para los sujetos obligados o acogidos a medios electrónicos. -/
def NotificacionElectronicaSuficiente (puestaADisposicionEnSedeElectronica : Bool) : Prop :=
  puestaADisposicionEnSedeElectronica = true

instance (puestaADisposicionEnSedeElectronica : Bool) :
    Decidable (NotificacionElectronicaSuficiente puestaADisposicionEnSedeElectronica) := by
  unfold NotificacionElectronicaSuficiente
  infer_instance

example : NotificacionElectronicaSuficiente true := by decide
example : ¬ NotificacionElectronicaSuficiente false := by decide

/-- Períodos que el art. 104.2 excluye del cómputo. -/
inductive ClaseDePeriodo where
  | interrupcionJustificada
  | dilacionNoImputableALaAdministracion
  | suspensionDelPlazo
  | periodoOrdinario
  deriving Repr, DecidableEq

/-- [LGT 104.2] Las interrupciones justificadas, las dilaciones por causa no imputable a la
Administración y las suspensiones del plazo no se incluyen en el cómputo del plazo de resolución. -/
def SeComputaEnElPlazo (c : ClaseDePeriodo) : Bool :=
  match c with
  | .interrupcionJustificada => false
  | .dilacionNoImputableALaAdministracion => false
  | .suspensionDelPlazo => false
  | .periodoOrdinario => true

theorem solo_el_periodo_ordinario_se_computa (c : ClaseDePeriodo) :
    (SeComputaEnElPlazo c = true) ↔ c = .periodoOrdinario := by
  cases c <;> decide

/-- [LGT 104.2] Una interrupción justificada no consume el plazo de resolución. -/
theorem la_interrupcion_justificada_no_consume_plazo :
    SeComputaEnElPlazo .interrupcionJustificada = false := by decide

/-- Clases de solicitud a efectos del silencio del art. 104.3. -/
inductive ClaseDeSolicitud where
  | derechoDePeticion
  | impugnacionDeActosYDisposiciones
  | otraSolicitud
  deriving Repr, DecidableEq

/-- Efectos del silencio. -/
inductive EfectoDelSilencio where
  | estimatorio
  | desestimatorio
  deriving Repr, DecidableEq

/-- [LGT 104.3] En los procedimientos iniciados a instancia de parte, el vencimiento del plazo sin
resolución expresa produce los efectos que establezca su normativa; en defecto de regulación, los
interesados pueden entender estimadas sus solicitudes, salvo las de ejercicio del derecho de petición del
art. 29 de la Constitución y las de impugnación de actos y disposiciones, en las que el silencio es
desestimatorio. -/
def EfectoDelSilencioAPartida (regulacionExpresa : Option EfectoDelSilencio)
    (clase : ClaseDeSolicitud) : EfectoDelSilencio :=
  match regulacionExpresa with
  | some e => e
  | none =>
    match clase with
    | .derechoDePeticion => .desestimatorio
    | .impugnacionDeActosYDisposiciones => .desestimatorio
    | .otraSolicitud => .estimatorio

theorem la_regulacion_expresa_del_silencio_se_aplica (e : EfectoDelSilencio) (c : ClaseDeSolicitud) :
    EfectoDelSilencioAPartida (some e) c = e := rfl

theorem la_solicitud_comun_se_entiende_estimada_sin_regulacion :
    EfectoDelSilencioAPartida none .otraSolicitud = .estimatorio := rfl

/-- [LGT 104.3] El silencio es desestimatorio en el derecho de petición y en la impugnación aunque no haya
regulación expresa, y estimatorio en las demás solicitudes. -/
theorem el_silencio_del_104_3_segun_la_clase :
    EfectoDelSilencioAPartida none .derechoDePeticion = .desestimatorio ∧
      EfectoDelSilencioAPartida none .impugnacionDeActosYDisposiciones = .desestimatorio ∧
        EfectoDelSilencioAPartida none .otraSolicitud = .estimatorio := by decide

/-- [LGT 104.3] Transcurridos tres meses de paralización imputable al obligado, la Administración puede
declarar la caducidad del procedimiento. -/
def MesesDeParalizacionParaAdvertirLaCaducidad : Nat := 3

/-- [LGT 104.3] La advertencia y la eventual declaración de caducidad por paralización proceden a partir
de los tres meses. -/
def ProcedeAdvertirLaCaducidad (mesesDeParalizacion : Nat) : Prop :=
  MesesDeParalizacionParaAdvertirLaCaducidad ≤ mesesDeParalizacion

instance (mesesDeParalizacion : Nat) : Decidable (ProcedeAdvertirLaCaducidad mesesDeParalizacion) := by
  unfold ProcedeAdvertirLaCaducidad
  infer_instance

example : ProcedeAdvertirLaCaducidad 3 := by decide
example : ¬ ProcedeAdvertirLaCaducidad 2 := by decide

/-- Efectos del vencimiento del plazo en los procedimientos iniciados de oficio ([LGT 104.4]). -/
inductive EfectoDelVencimiento where
  | desestimacionPresunta
  | caducidad
  deriving Repr, DecidableEq

/-- [LGT 104.4] En los procedimientos de oficio, si de ellos pudiera derivarse el reconocimiento o la
constitución de derechos, los obligados pueden entender desestimados por silencio los efectos favorables;
en los susceptibles de producir efectos desfavorables o de gravamen se produce la caducidad. -/
def EfectoDelVencimientoDeOficio (puedeDerivarseReconocimientoDeDerechos : Bool) : EfectoDelVencimiento :=
  if puedeDerivarseReconocimientoDeDerechos then .desestimacionPresunta else .caducidad

example : EfectoDelVencimientoDeOficio true = .desestimacionPresunta := by decide
example : EfectoDelVencimientoDeOficio false = .caducidad := by decide

/-- [LGT 104.4] Un procedimiento de oficio que puede reconocer derechos no caduca: se entiende desestimado
en lo favorable, y el de gravamen caduca. -/
theorem de_oficio_o_desestimacion_o_caducidad :
    EfectoDelVencimientoDeOficio true = .desestimacionPresunta ∧
      EfectoDelVencimientoDeOficio false = .caducidad := by decide

/-- [LGT 104.4] Si del procedimiento de oficio pueden derivarse derechos u otras situaciones jurídicas
individualizadas, el silencio es desestimatorio de lo favorable. -/
theorem de_oficio_con_derechos_se_entiende_desestimado (b : Bool) (h : b = true) :
    EfectoDelVencimientoDeOficio b = .desestimacionPresunta := by
  unfold EfectoDelVencimientoDeOficio
  exact ite_eq_left h

/-- [LGT 104.4] En un procedimiento de oficio de gravamen el vencimiento produce la caducidad. -/
theorem de_oficio_de_gravamen_caduca (b : Bool) (h : b = false) :
    EfectoDelVencimientoDeOficio b = .caducidad := by
  unfold EfectoDelVencimientoDeOficio
  exact ite_eq_right (by rw [h]; decide)

/-- [LGT 104.5] La caducidad no produce, por sí sola, la prescripción de los derechos de la Administración
tributaria. -/
def LaCaducidadProducePorSiSolaLaPrescripcion : Bool := false

/-- [LGT 104.5] Las actuaciones realizadas en los procedimientos caducados no interrumpen el plazo de
prescripción. -/
def LasActuacionesCaducadasInterrumpenLaPrescripcion : Bool := false

/-- [LGT 104.5] Las actuaciones de un procedimiento caducado no se consideran requerimientos
administrativos a los efectos del art. 27.1. -/
def LasActuacionesCaducadasSonRequerimientosDel27_1 : Bool := false

/-- [LGT 104.5] Procedimiento posterior, relativo al mismo obligado tributario o a otro distinto, en el
que se hacen valer las actuaciones y los elementos de prueba del procedimiento caducado. -/
structure ProcedimientoPosterior where
  /-- El procedimiento se inicia después de declarada la caducidad del anterior. -/
  iniciadoDespuesDeLaCaducidad : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 104.5] Las actuaciones realizadas en el curso de un procedimiento caducado, así como los
documentos y otros elementos de prueba obtenidos en él, conservan su validez y eficacia a efectos
probatorios en el procedimiento posterior.

Interpretación: la conservación se predica de los procedimientos iniciados con posterioridad a la
caducidad, que es el ámbito que el precepto le atribuye («que puedan iniciarse con posterioridad»);
fuera de él el precepto no despliega eficacia probatoria alguna.
Caso: el acta y los documentos de un procedimiento caducado se aportan a la comprobación de otro
obligado abierta después, y valen como prueba; invocados en un procedimiento que ya estaba en marcha
antes de la caducidad, no hay precepto que los ampare.
Fuente: LGT 104.5, párrafo tercero («conservarán su validez y eficacia a efectos probatorios en otros
procedimientos iniciados o que puedan iniciarse con posterioridad en relación con el mismo u otro
obligado tributario»). -/
def ConservanValorProbatorio (p : ProcedimientoPosterior) : Bool :=
  if p.iniciadoDespuesDeLaCaducidad then true else false

example : ConservanValorProbatorio {} = true := by decide
example : ConservanValorProbatorio { iniciadoDespuesDeLaCaducidad := false } = false := by decide

theorem la_caducidad_no_prescribe_por_si_sola :
    LaCaducidadProducePorSiSolaLaPrescripcion = false := rfl

/-- [LGT 104.5] La caducidad no prescribe por sí sola, las actuaciones caducadas no interrumpen la
prescripción ni son requerimientos del art. 27.1, y sin embargo las pruebas obtenidas siguen valiendo. -/
theorem la_caducidad_ni_prescribe_ni_interrumpe_pero_prueba :
    LaCaducidadProducePorSiSolaLaPrescripcion = false ∧
      LasActuacionesCaducadasInterrumpenLaPrescripcion = false ∧
        LasActuacionesCaducadasSonRequerimientosDel27_1 = false ∧
          ConservanValorProbatorio {} = true := by decide

/-- [LGT 104.5] En el procedimiento posterior lo actuado en el caducado sigue probando, pero la
caducidad no se trueca en interrupción de la prescripción ni en requerimiento del art. 27.1: la
eficacia probatoria y la interruptiva van por caminos distintos y la primera no rescata la segunda. -/
theorem lo_caducado_no_interrumpe_aunque_pruebe (p : ProcedimientoPosterior)
    (h : p.iniciadoDespuesDeLaCaducidad = true) :
    ConservanValorProbatorio p = true ∧
      LasActuacionesCaducadasInterrumpenLaPrescripcion = false ∧
        LasActuacionesCaducadasSonRequerimientosDel27_1 = false := by
  refine ⟨?_, rfl, rfl⟩
  unfold ConservanValorProbatorio
  exact ite_eq_left h

/-! ### Prueba (arts. 105 a 108) -/

/-- Partes que pueden hacer valer un derecho en el procedimiento. -/
inductive ParteEnElProcedimiento where
  | administracionTributaria
  | obligadoTributario
  deriving Repr, DecidableEq

/-- [LGT 105.1] [LGT 105.2] Quien haga valer su derecho debe probar los hechos constitutivos del mismo;
los obligados tributarios cumplen su deber de probar si designan de modo concreto los elementos de prueba
en poder de la Administración.

Interpretación: la regla del apartado 2 se dirige a los obligados tributarios, de modo que la
Administración no cumple su carga designando documentos que ya obran en su poder.
Caso: el obligado designa la contabilidad que ya presentó y con ello satisface su carga; la
Administración que solo invoca su propio expediente no prueba los hechos constitutivos de su derecho.
Fuente: LGT 105.1 («quien haga valer su derecho deberá probar los hechos constitutivos del mismo») y
105.2 («los obligados tributarios cumplirán su deber de probar si designan…»). -/
def CumpleElDeberDeProbar (parte : ParteEnElProcedimiento) (aportaPrueba : Bool)
    (designaPruebaEnPoderDeLaAdministracion : Bool) : Prop :=
  aportaPrueba = true ∨
    (parte = .obligadoTributario ∧ designaPruebaEnPoderDeLaAdministracion = true)

instance (parte : ParteEnElProcedimiento) (aportaPrueba : Bool)
    (designaPruebaEnPoderDeLaAdministracion : Bool) :
    Decidable (CumpleElDeberDeProbar parte aportaPrueba designaPruebaEnPoderDeLaAdministracion) := by
  unfold CumpleElDeberDeProbar
  infer_instance

example : CumpleElDeberDeProbar .obligadoTributario true false := by decide
example : CumpleElDeberDeProbar .obligadoTributario false true := by decide
example : ¬ CumpleElDeberDeProbar .obligadoTributario false false := by decide
example : ¬ CumpleElDeberDeProbar .administracionTributaria false true := by decide

/-- [LGT 105.2] El obligado cumple su carga designando de modo concreto los elementos de prueba que están
en poder de la Administración. -/
theorem el_obligado_cumple_designando_pruebas_de_la_administracion :
    CumpleElDeberDeProbar .obligadoTributario false true := by decide

/-- [LGT 105.1] [LGT 105.2] La Administración no se libera de probar designando su propio expediente. -/
theorem la_administracion_no_cumple_designando_su_expediente :
    ¬ CumpleElDeberDeProbar .administracionTributaria false true := by decide

/-- [LGT 106.1] En los procedimientos tributarios rigen las normas del Código Civil y de la Ley 1/2000, de
Enjuiciamiento Civil, sobre medios y valoración de la prueba, salvo que la ley establezca otra cosa. -/
def RigenLasNormasCivilesYDeLaLeyDeEnjuiciamientoCivil : Bool := true

/-- [LGT 106.2] Las pruebas o informaciones suministradas por otros Estados o entidades internacionales en
el marco de la asistencia mutua pueden incorporarse al procedimiento. -/
def SeIncorporanLasPruebasDeAsistenciaMutua : Bool := true

theorem la_prueba_de_asistencia_mutua_se_incorpora :
    SeIncorporanLasPruebasDeAsistenciaMutua = true := rfl

/-- [LGT 106.3] La ley propia de cada tributo puede exigir requisitos formales de deducibilidad para
determinadas operaciones. -/
def PuedeExigirRequisitosFormalesDeDeducibilidad (previstoEnLaLeyPropiaDelTributo : Bool) : Prop :=
  previstoEnLaLeyPropiaDelTributo = true

instance (previstoEnLaLeyPropiaDelTributo : Bool) :
    Decidable (PuedeExigirRequisitosFormalesDeDeducibilidad previstoEnLaLeyPropiaDelTributo) := by
  unfold PuedeExigirRequisitosFormalesDeDeducibilidad
  infer_instance

example : PuedeExigirRequisitosFormalesDeDeducibilidad true := by decide
example : ¬ PuedeExigirRequisitosFormalesDeDeducibilidad false := by decide

/-- Prueba de una operación a efectos del art. 106.4. -/
structure PruebaDeLaOperacion where
  /-- Se aporta la factura con los requisitos de la normativa tributaria. -/
  facturaConRequisitos : Bool := true
  /-- Se aportan otras pruebas sobre la realidad de la operación. -/
  otrasPruebasSobreLaRealidad : Bool := false
  /-- La Administración cuestiona fundadamente la efectividad de la factura. -/
  laAdministracionCuestionaFundadamenteLaFactura : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 106.4] La factura no es un medio de prueba privilegiado: una vez que la Administración cuestiona
fundadamente su efectividad, corresponde al obligado aportar pruebas sobre la realidad de las operaciones. -/
def LaFacturaEsPruebaPrivilegiada : Bool := false

/-- [LGT 106.4] La prueba de la operación es suficiente con otras pruebas sobre su realidad o con la
factura que cumple los requisitos formales, siempre que la Administración no haya cuestionado
fundadamente su efectividad: cuestionada, la factura deja de bastar por sí sola. -/
def PruebaSuficiente (p : PruebaDeLaOperacion) : Prop :=
  p.otrasPruebasSobreLaRealidad = true ∨
    (p.facturaConRequisitos = true ∧ p.laAdministracionCuestionaFundadamenteLaFactura = false)

instance (p : PruebaDeLaOperacion) : Decidable (PruebaSuficiente p) := by
  unfold PruebaSuficiente
  infer_instance

example : PruebaSuficiente {} := by decide
example : ¬ PruebaSuficiente { facturaConRequisitos := false } := by decide
example : PruebaSuficiente { laAdministracionCuestionaFundadamenteLaFactura := true, otrasPruebasSobreLaRealidad := true } := by decide
example : ¬ PruebaSuficiente { laAdministracionCuestionaFundadamenteLaFactura := true, otrasPruebasSobreLaRealidad := false } := by decide

/-- [LGT 106.4] Cuestionada fundadamente la factura, la carga de probar la realidad de la operación pasa al
obligado. -/
def ExigeProbarLaRealidadDeLaOperacion (p : PruebaDeLaOperacion) : Prop :=
  p.laAdministracionCuestionaFundadamenteLaFactura = true → p.otrasPruebasSobreLaRealidad = true

instance (p : PruebaDeLaOperacion) : Decidable (ExigeProbarLaRealidadDeLaOperacion p) := by
  unfold ExigeProbarLaRealidadDeLaOperacion
  infer_instance

example : ExigeProbarLaRealidadDeLaOperacion {} := by decide
example : ¬ ExigeProbarLaRealidadDeLaOperacion {
  laAdministracionCuestionaFundadamenteLaFactura := true } := by decide

/-- [LGT 106.4] Cuestionada fundadamente la factura y sin otras pruebas sobre la realidad de la
operación, el obligado no acredita la operación aunque la factura cumpla los requisitos formales,
porque el precepto no la considera un medio de prueba privilegiado. -/
theorem la_factura_cuestionada_no_acredita_la_operacion (p : PruebaDeLaOperacion)
    (hcue : p.laAdministracionCuestionaFundadamenteLaFactura = true)
    (hotras : p.otrasPruebasSobreLaRealidad = false) : ¬ PruebaSuficiente p := by
  unfold PruebaSuficiente
  rw [hcue, hotras]
  simp

/-- [LGT 107.1] Las diligencias son documentos públicos y hacen prueba de los hechos que motivan su
formalización, salvo que se acredite lo contrario. -/
structure Diligencia where
  /-- Los hechos contenidos en la diligencia han sido aceptados por el obligado tributario. -/
  hechosAceptadosPorElObligado : Bool := false
  /-- Se acredita lo contrario de los hechos que motivaron la formalización. -/
  pruebaEnContraDeLosHechos : Bool := false
  /-- El obligado prueba que incurrió en error de hecho. -/
  pruebaDeErrorDeHecho : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 107.1] La diligencia hace prueba de los hechos que motivan su formalización salvo prueba en
contrario. -/
def HacePrueba (d : Diligencia) : Prop := d.pruebaEnContraDeLosHechos = false

instance (d : Diligencia) : Decidable (HacePrueba d) := by
  unfold HacePrueba
  infer_instance

example : HacePrueba {} := by decide
example : ¬ HacePrueba { pruebaEnContraDeLosHechos := true } := by decide

/-- [LGT 107.2] Los hechos aceptados por el obligado y sus manifestaciones se presumen ciertos y solo
pueden rectificarse mediante prueba de que incurrió en error de hecho. -/
def SePresumenCiertos (d : Diligencia) : Prop :=
  d.hechosAceptadosPorElObligado = true ∧ d.pruebaDeErrorDeHecho = false

instance (d : Diligencia) : Decidable (SePresumenCiertos d) := by
  unfold SePresumenCiertos
  infer_instance

example : SePresumenCiertos { hechosAceptadosPorElObligado := true } := by decide
example : ¬ SePresumenCiertos { hechosAceptadosPorElObligado := true, pruebaDeErrorDeHecho := true } := by decide
example : ¬ SePresumenCiertos {} := by decide

/-- [LGT 107.1] La diligencia deja de hacer prueba si se acredita lo contrario de los hechos. -/
theorem la_prueba_en_contrario_derriba_la_diligencia (d : Diligencia)
    (h : d.pruebaEnContraDeLosHechos = true) : ¬ HacePrueba d := by
  intro hp
  have h2 : d.pruebaEnContraDeLosHechos = false := hp
  rw [h] at h2
  exact Bool.false_ne_true h2.symm

/-- [LGT 107.2] Los hechos aceptados no caen por prueba genérica en contrario: solo se rectifican
probando el error de hecho. -/
theorem los_hechos_aceptados_solo_caen_por_error_de_hecho (d : Diligencia)
    (h : d.hechosAceptadosPorElObligado = true) (hc : d.pruebaDeErrorDeHecho = false) :
    SePresumenCiertos d := by
  unfold SePresumenCiertos
  exact ⟨h, hc⟩

/-- Una presunción a efectos del art. 108. -/
structure Presuncion where
  /-- La presunción está establecida por una norma tributaria. -/
  establecidaPorNorma : Bool := true
  /-- Una norma con rango de ley prohíbe expresamente la prueba en contrario. -/
  prohibicionLegalExpresaDePruebaEnContra : Bool := false
  /-- Entre el hecho demostrado y el que se trata de deducir hay un enlace preciso y directo según las
  reglas del criterio humano. -/
  enlacePrecisoYDirecto : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 108.1] Las presunciones establecidas por las normas tributarias pueden destruirse mediante prueba
en contrario, excepto cuando una norma con rango de ley lo prohíbe expresamente. -/
def PresuncionDestruible (p : Presuncion) : Prop := p.prohibicionLegalExpresaDePruebaEnContra = false

instance (p : Presuncion) : Decidable (PresuncionDestruible p) := by
  unfold PresuncionDestruible
  infer_instance

example : PresuncionDestruible {} := by decide
example : ¬ PresuncionDestruible { prohibicionLegalExpresaDePruebaEnContra := true } := by decide

/-- [LGT 108.2] Las presunciones no establecidas por las normas solo son admisibles como medio de prueba si
hay un enlace preciso y directo según las reglas del criterio humano. -/
def PresuncionAdmisible (p : Presuncion) : Prop :=
  p.establecidaPorNorma = true ∨ p.enlacePrecisoYDirecto = true

instance (p : Presuncion) : Decidable (PresuncionAdmisible p) := by
  unfold PresuncionAdmisible
  infer_instance

example : PresuncionAdmisible {} := by decide
example : PresuncionAdmisible { establecidaPorNorma := false } := by decide
example : ¬ PresuncionAdmisible { establecidaPorNorma := false, enlacePrecisoYDirecto := false } := by
  decide

/-- [LGT 108.1] [LGT 108.2] La presunción legal con prohibición expresa no se destruye; la presunción no
legal sin enlace preciso no se admite. -/
theorem presuncion_legal_inmune_y_presuncion_sin_enlace_inadmisible :
    ¬ PresuncionDestruible { prohibicionLegalExpresaDePruebaEnContra := true } ∧
      ¬ PresuncionAdmisible { establecidaPorNorma := false, enlacePrecisoYDirecto := false } := by
  decide

/-- [LGT 108.3] La Administración puede considerar titular de cualquier bien, derecho, empresa, servicio,
actividad, explotación o función a quien figure como tal en un registro fiscal o en otros de carácter
público, salvo prueba en contrario. -/
def TitularidadPresunta (figuraComoTitularEnUnRegistroFiscalOPublico : Bool) : Prop :=
  figuraComoTitularEnUnRegistroFiscalOPublico = true

instance (figuraComoTitularEnUnRegistroFiscalOPublico : Bool) :
    Decidable (TitularidadPresunta figuraComoTitularEnUnRegistroFiscalOPublico) := by
  unfold TitularidadPresunta
  infer_instance

example : TitularidadPresunta true := by decide
example : ¬ TitularidadPresunta false := by decide

/-- [LGT 108.3] La presunción de titularidad registral admite prueba en contrario. -/
def LaTitularidadRegistralAdmitePruebaEnContra : Bool := true

theorem la_titularidad_del_registro_no_es_definitiva : LaTitularidadRegistralAdmitePruebaEnContra = true :=
  rfl

/-- [LGT 108.4] Los datos incluidos en declaraciones o contestaciones a requerimientos del art. 93 y 94 se
presumen ciertos, pero deben contrastarse cuando el obligado tributario alegue su inexactitud o falsedad. -/
def DatosDeTerceroUtilizables (seAlegaInexactitudOfalsedad : Bool) (seHanContrastado : Bool) : Prop :=
  seAlegaInexactitudOfalsedad = false ∨ seHanContrastado = true

instance (seAlegaInexactitudOfalsedad seHanContrastado : Bool) :
    Decidable (DatosDeTerceroUtilizables seAlegaInexactitudOfalsedad seHanContrastado) := by
  unfold DatosDeTerceroUtilizables
  infer_instance

example : DatosDeTerceroUtilizables false false := by decide
example : DatosDeTerceroUtilizables true true := by decide
example : ¬ DatosDeTerceroUtilizables true false := by decide

/-- [LGT 108.4] Si el obligado alega la inexactitud de los datos de un tercero, la Administración no puede
usarlos sin contrastarlos. -/
theorem los_datos_del_tercero_hay_que_contrastarlos :
    ¬ DatosDeTerceroUtilizables true false := by decide

/-- [LGT 108.5] Cuando la Administración no puede atribuir la cuota anual a un período de liquidación
concreto y el obligado, requerido al efecto, no justifica un reparto temporal distinto, cabe la
distribución lineal entre los períodos de liquidación. -/
def DistribucionLinealAdmisible (periodosDeLiquidacionInferioresAlAnio noSePuedeAtribuirAPeriodoConcreto
    elObligadoJustificaUnRepartoDistinto : Bool) : Prop :=
  periodosDeLiquidacionInferioresAlAnio = true ∧ noSePuedeAtribuirAPeriodoConcreto = true ∧
    elObligadoJustificaUnRepartoDistinto = false

instance (periodosDeLiquidacionInferioresAlAnio noSePuedeAtribuirAPeriodoConcreto
    elObligadoJustificaUnRepartoDistinto : Bool) :
    Decidable (DistribucionLinealAdmisible periodosDeLiquidacionInferioresAlAnio
      noSePuedeAtribuirAPeriodoConcreto elObligadoJustificaUnRepartoDistinto) := by
  unfold DistribucionLinealAdmisible
  infer_instance

example : DistribucionLinealAdmisible true true false := by decide
example : ¬ DistribucionLinealAdmisible true true true := by decide
example : ¬ DistribucionLinealAdmisible false true false := by decide

/-- [LGT 108.5] Si el obligado justifica un reparto temporal distinto, no se aplica la distribución
lineal. -/
theorem el_reparto_justificado_por_el_obligado_excluye_la_lineal :
    ¬ DistribucionLinealAdmisible true true true := by decide

/-! ### Notificaciones (arts. 109 a 112) -/

/-- [LGT 109] El régimen de notificaciones es el de las normas administrativas generales con las
especialidades de la sección 3.ª del Capítulo II del Título III: las especialidades se suman al régimen
general, no lo sustituyen. -/
def SeAplicaElRegimenGeneralDeNotificaciones : Bool := true

/-- [LGT 109] Las especialidades de la sección se aplican junto con el régimen general. -/
def SeAplicanLasEspecialidadesDeLaSeccion : Bool := true

theorem las_especialidades_se_suman_al_regimen_general :
    SeAplicaElRegimenGeneralDeNotificaciones = true ∧
      SeAplicanLasEspecialidadesDeLaSeccion = true := by decide

/-- Lugares de práctica de la notificación del art. 110. -/
inductive LugarDeNotificacion where
  | lugarSenaladoPorElObligado
  | domicilioFiscal
  | centroDeTrabajo
  | lugarDondeSeDesarrollaLaActividadEconomica
  | cualquierOtroAdecuado
  deriving Repr, DecidableEq

/-- [LGT 110.1] En los procedimientos iniciados a solicitud del interesado la notificación se practica en
el lugar señalado al efecto o, en su defecto, en el domicilio fiscal. -/
def LugaresAdmitidos : InicioDelProcedimiento → List LugarDeNotificacion
  | .aInstanciaDelInteresado => [.lugarSenaladoPorElObligado, .domicilioFiscal]
  | .deOficio =>
      [.domicilioFiscal, .centroDeTrabajo, .lugarDondeSeDesarrollaLaActividadEconomica,
        .cualquierOtroAdecuado]

/-- [LGT 110.1] [LGT 110.2] Un lugar es admisible si figura entre los del tipo de procedimiento. -/
def LugarAdmitido (i : InicioDelProcedimiento) (l : LugarDeNotificacion) : Prop :=
  l ∈ LugaresAdmitidos i

instance (i : InicioDelProcedimiento) (l : LugarDeNotificacion) : Decidable (LugarAdmitido i l) := by
  unfold LugarAdmitido
  infer_instance

example : LugarAdmitido .deOficio .centroDeTrabajo := by decide
example : ¬ LugarAdmitido .aInstanciaDelInteresado .centroDeTrabajo := by decide
example : LugarAdmitido .aInstanciaDelInteresado .domicilioFiscal := by decide

/-- [LGT 110.1] [LGT 110.2] El centro de trabajo y el lugar de la actividad económica solo son lugares de
notificación en los procedimientos iniciados de oficio. -/
theorem el_centro_de_trabajo_solo_cabe_de_oficio :
    LugarAdmitido .deOficio .centroDeTrabajo ∧
      ¬ LugarAdmitido .aInstanciaDelInteresado .centroDeTrabajo := by decide

/-- [LGT 111.1] Cuando la notificación se practica en el lugar señalado o en el domicilio fiscal y no se
halla presente el obligado, puede hacerse cargo cualquier persona que se encuentre en dicho lugar o
domicilio y haga constar su identidad, así como los empleados de la comunidad de vecinos o de propietarios.
-/
def LegitimadoParaRecibirLaNotificacion (personaQueSeEncuentraEnElLugar identificada
    empleadoDeLaComunidad : Bool) : Prop :=
  identificada = true ∧ (personaQueSeEncuentraEnElLugar = true ∨ empleadoDeLaComunidad = true)

instance (personaQueSeEncuentraEnElLugar identificada empleadoDeLaComunidad : Bool) :
    Decidable (LegitimadoParaRecibirLaNotificacion personaQueSeEncuentraEnElLugar identificada
      empleadoDeLaComunidad) := by
  unfold LegitimadoParaRecibirLaNotificacion
  infer_instance

example : LegitimadoParaRecibirLaNotificacion true true false := by decide
example : LegitimadoParaRecibirLaNotificacion false true true := by decide
example : ¬ LegitimadoParaRecibirLaNotificacion true false false := by decide

/-- [LGT 111.1] Quien no hace constar su identidad no puede hacerse cargo de la notificación. -/
theorem sin_identidad_no_se_recibe_la_notificacion :
    ¬ LegitimadoParaRecibirLaNotificacion true false false := by decide

/-- [LGT 111.2] El rechazo de la notificación por el interesado o su representante implica que se tenga por
efectuada. -/
def SeTienePorEfectuadaPorRechazo (rechazoDeLaNotificacion : Bool) : Prop :=
  rechazoDeLaNotificacion = true

instance (rechazoDeLaNotificacion : Bool) : Decidable (SeTienePorEfectuadaPorRechazo rechazoDeLaNotificacion) := by
  unfold SeTienePorEfectuadaPorRechazo
  infer_instance

example : SeTienePorEfectuadaPorRechazo true := by decide
example : ¬ SeTienePorEfectuadaPorRechazo false := by decide

/-- [LGT 112.1] Intentos de notificación necesarios en el domicilio: dos, salvo que el destinatario conste
como desconocido en dicho domicilio, en cuyo caso basta uno. -/
def IntentosNecesariosEnElDomicilio (destinatarioDesconocidoEnElDomicilio : Bool) : Nat :=
  if destinatarioDesconocidoEnElDomicilio then 1 else 2

/-- [LGT 112.1] Hay intentos suficientes si se alcanzan los que el precepto exige. -/
def IntentosSuficientes (destinatarioDesconocidoEnElDomicilio : Bool) (intentos : Nat) : Prop :=
  IntentosNecesariosEnElDomicilio destinatarioDesconocidoEnElDomicilio ≤ intentos

instance (destinatarioDesconocidoEnElDomicilio : Bool) (intentos : Nat) :
    Decidable (IntentosSuficientes destinatarioDesconocidoEnElDomicilio intentos) := by
  unfold IntentosSuficientes IntentosNecesariosEnElDomicilio
  infer_instance

example : IntentosSuficientes false 2 := by decide
example : ¬ IntentosSuficientes false 1 := by decide
example : IntentosSuficientes true 1 := by decide
example : ¬ IntentosSuficientes true 0 := by decide

/-- [LGT 104.2] [LGT 112.1] Un solo intento basta para entender cumplida la obligación de notificar en
plazo, pero la notificación por comparecencia exige dos intentos en el domicilio cuando el destinatario no
consta como desconocido. -/
theorem un_intento_basta_para_el_plazo_y_dos_para_comparecer :
    IntentoDeNotificacionSuficiente 1 true ∧ ¬ IntentosSuficientes false 1 := by decide

/-- Días de la semana en que se publica el anuncio del art. 112.1. -/
inductive DiaDeLaSemana where
  | lunes
  | martes
  | miercoles
  | jueves
  | viernes
  | sabado
  | domingo
  deriving Repr, DecidableEq

/-- [LGT 112.1] La publicación en el «Boletín Oficial del Estado» se efectúa los lunes, miércoles y viernes
de cada semana. -/
def DiaDePublicacionAdmitido (d : DiaDeLaSemana) : Prop :=
  d = .lunes ∨ d = .miercoles ∨ d = .viernes

instance (d : DiaDeLaSemana) : Decidable (DiaDePublicacionAdmitido d) := by
  unfold DiaDePublicacionAdmitido
  infer_instance

example : DiaDePublicacionAdmitido .miercoles := by decide
example : ¬ DiaDePublicacionAdmitido .martes := by decide
example : ¬ DiaDePublicacionAdmitido .sabado := by decide

/-- [LGT 112.2] Plazo de comparecencia: quince días naturales desde el siguiente al de la publicación del
anuncio. -/
def PlazoDeComparecenciaDias : Nat := 15

/-- [LGT 112.2] La comparecencia está en plazo dentro de los quince días naturales. -/
def ComparecenciaEnPlazo (dias : Nat) : Prop := dias ≤ PlazoDeComparecenciaDias

instance (dias : Nat) : Decidable (ComparecenciaEnPlazo dias) := by
  unfold ComparecenciaEnPlazo
  infer_instance

example : ComparecenciaEnPlazo 15 := by decide
example : ¬ ComparecenciaEnPlazo 16 := by decide

/-- [LGT 112.2] Transcurrido el plazo sin comparecer, la notificación se entiende producida a todos los
efectos legales el día siguiente al del vencimiento, es decir, a partir del día dieciséis. -/
def NotificacionEntendidaProducida (dias : Nat) : Prop := PlazoDeComparecenciaDias < dias

instance (dias : Nat) : Decidable (NotificacionEntendidaProducida dias) := by
  unfold NotificacionEntendidaProducida PlazoDeComparecenciaDias
  infer_instance

example : ¬ NotificacionEntendidaProducida 15 := by decide
example : NotificacionEntendidaProducida 16 := by decide

/-- [LGT 112.2] El día quince la notificación todavía no se entiende producida: se produce al día siguiente
del vencimiento. -/
theorem el_ultimo_dia_de_comparecencia_aun_no_hay_notificacion :
    ComparecenciaEnPlazo 15 ∧ ¬ NotificacionEntendidaProducida 15 := by decide

/-- Actos del procedimiento a efectos del art. 112.3. -/
inductive ActoDelProcedimiento where
  | liquidacion
  | acuerdoDeEnajenacionDeBienesEmbargados
  | otroActo
  deriving Repr, DecidableEq

/-- [LGT 112.3] Las liquidaciones y los acuerdos de enajenación de bienes embargados deben notificarse con
arreglo a la sección, aunque el inicio y los demás trámites se entiendan notificados por comparecencia. -/
def ExigeNotificacionOrdinaria (a : ActoDelProcedimiento) : Prop :=
  a = .liquidacion ∨ a = .acuerdoDeEnajenacionDeBienesEmbargados

instance (a : ActoDelProcedimiento) : Decidable (ExigeNotificacionOrdinaria a) := by
  unfold ExigeNotificacionOrdinaria
  infer_instance

example : ExigeNotificacionOrdinaria .liquidacion := by decide
example : ExigeNotificacionOrdinaria .acuerdoDeEnajenacionDeBienesEmbargados := by decide
example : ¬ ExigeNotificacionOrdinaria .otroActo := by decide

/-- [LGT 112.3] La liquidación no se tiene por notificada por el solo hecho de haberlo estado el inicio del
procedimiento. -/
theorem la_liquidacion_no_se_tiene_por_notificada_por_comparecencia :
    ExigeNotificacionOrdinaria .liquidacion := by decide

/-! ### Entrada en el domicilio constitucionalmente protegido (art. 113) -/

/-- Entrada en el domicilio de un obligado tributario a efectos del art. 113. -/
structure EntradaEnElDomicilio where
  /-- El domicilio es constitucionalmente protegido. -/
  domicilioConstitucionalmenteProtegido : Bool := true
  /-- El obligado ha prestado su consentimiento. -/
  consentimientoDelObligado : Bool := false
  /-- Se ha obtenido la oportuna autorización judicial. -/
  autorizacionJudicial : Bool := false
  /-- La solicitud motiva la finalidad de la entrada. -/
  motivaLaFinalidad : Bool := false
  /-- La solicitud motiva la necesidad de la entrada. -/
  motivaLaNecesidad : Bool := false
  /-- La solicitud motiva la proporcionalidad de la entrada. -/
  motivaLaProporcionalidad : Bool := false
  /-- El acuerdo de entrada identifica al obligado tributario. -/
  identificaAlObligadoTributario : Bool := true
  /-- El acuerdo de entrada identifica los conceptos y períodos objeto de comprobación. -/
  identificaConceptosYPeriodos : Bool := true
  /-- La solicitud y la autorización se practican con carácter previo al inicio formal del procedimiento. -/
  previaAlInicioFormalDelProcedimiento : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 113] Para entrar en el domicilio constitucionalmente protegido o practicar registros en él hace
falta el consentimiento del obligado o la oportuna autorización judicial. -/
def EntradaPermitida (e : EntradaEnElDomicilio) : Prop :=
  e.domicilioConstitucionalmenteProtegido = false ∨ e.consentimientoDelObligado = true ∨
    e.autorizacionJudicial = true

instance (e : EntradaEnElDomicilio) : Decidable (EntradaPermitida e) := by
  unfold EntradaPermitida
  infer_instance

example : ¬ EntradaPermitida {} := by decide
example : EntradaPermitida { consentimientoDelObligado := true } := by decide
example : EntradaPermitida { autorizacionJudicial := true } := by decide
example : EntradaPermitida { domicilioConstitucionalmenteProtegido := false } := by decide

/-- [LGT 113] La solicitud de autorización judicial debe estar justificada y motivar la finalidad, la
necesidad y la proporcionalidad de la entrada. -/
def SolicitudJudicialSuficiente (e : EntradaEnElDomicilio) : Prop :=
  e.motivaLaFinalidad = true ∧ e.motivaLaNecesidad = true ∧ e.motivaLaProporcionalidad = true

instance (e : EntradaEnElDomicilio) : Decidable (SolicitudJudicialSuficiente e) := by
  unfold SolicitudJudicialSuficiente
  infer_instance

example : ¬ SolicitudJudicialSuficiente {} := by decide
example : SolicitudJudicialSuficiente { motivaLaFinalidad := true, motivaLaNecesidad := true, motivaLaProporcionalidad := true } := by decide
example : ¬ SolicitudJudicialSuficiente { motivaLaFinalidad := true, motivaLaNecesidad := true } := by
  decide

/-- [LGT 113] Aun con carácter previo al inicio formal del procedimiento, el acuerdo de entrada debe
identificar al obligado y los conceptos y períodos objeto de comprobación. -/
def AdmisibleAntesDelInicioFormal (e : EntradaEnElDomicilio) : Prop :=
  e.identificaAlObligadoTributario = true ∧ e.identificaConceptosYPeriodos = true

instance (e : EntradaEnElDomicilio) : Decidable (AdmisibleAntesDelInicioFormal e) := by
  unfold AdmisibleAntesDelInicioFormal
  infer_instance

example : AdmisibleAntesDelInicioFormal {} := by decide
example : ¬ AdmisibleAntesDelInicioFormal { identificaConceptosYPeriodos := false } := by decide

/-- [LGT 113] Sin consentimiento ni autorización judicial no se entra en el domicilio constitucionalmente
protegido, y la autorización judicial exige motivar finalidad, necesidad y proporcionalidad. -/
theorem sin_consentimiento_ni_autorizacion_no_hay_entrada :
    ¬ EntradaPermitida {} ∧ ¬ SolicitudJudicialSuficiente { motivaLaFinalidad := true, motivaLaNecesidad := true } := by decide

/-- [LGT 113] La entrada previa al inicio formal del procedimiento no rebaja la exigencia de identificar al
obligado y los conceptos y períodos. -/
theorem la_entrada_previa_al_inicio_formal_igual_exige_identificacion :
    ¬ AdmisibleAntesDelInicioFormal { previaAlInicioFormalDelProcedimiento := true, identificaConceptosYPeriodos := false } := by decide

/-! ### Denuncia pública (art. 114) -/

/-- Una denuncia pública del art. 114. -/
structure Denuncia where
  /-- La denuncia se considera infundada. -/
  infundada : Bool := false
  /-- Se concretan o identifican suficientemente los hechos y las personas denunciadas. -/
  hechosYPersonasIdentificados : Bool := true
  /-- Existen indicios suficientes de veracidad en los hechos imputados. -/
  indiciosSuficientesDeVeracidad : Bool := true
  /-- Los hechos son desconocidos para la Administración tributaria. -/
  hechosDesconocidosParaLaAdministracion : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 114.2] El órgano competente acuerda el archivo de la denuncia cuando se considera infundada o
cuando no se concretan o identifican suficientemente los hechos o las personas denunciadas. -/
def SeArchivaLaDenuncia (d : Denuncia) : Bool :=
  d.infundada || (d.hechosYPersonasIdentificados == false)

/-- [LGT 114.2] Se inician las actuaciones si existen indicios suficientes de veracidad y los hechos son
desconocidos para la Administración, y no procede el archivo. -/
def SeInicianActuacionesPorDenuncia (d : Denuncia) : Bool :=
  (SeArchivaLaDenuncia d == false) && d.indiciosSuficientesDeVeracidad &&
    d.hechosDesconocidosParaLaAdministracion

theorem una_denuncia_infundada_se_archiva :
    SeArchivaLaDenuncia { infundada := true } = true := by decide

theorem una_denuncia_sin_hechos_identificados_se_archiva :
    SeArchivaLaDenuncia { hechosYPersonasIdentificados := false } = true := by decide

theorem una_denuncia_fundada_y_nueva_inicia_actuaciones :
    SeInicianActuacionesPorDenuncia {} = true := by decide

/-- [LGT 114.2] Una denuncia sobre hechos que ya conoce la Administración no abre actuaciones por esta vía,
aunque sea verosímil. -/
theorem los_hechos_ya_conocidos_no_abren_actuaciones :
    SeInicianActuacionesPorDenuncia { hechosDesconocidosParaLaAdministracion := false } = false := by
  decide

/-- [LGT 114.2] Cuando se inician actuaciones, la denuncia no forma parte del expediente administrativo. -/
def LaDenunciaFormaParteDelExpediente (_d : Denuncia) : Bool := false

theorem la_denuncia_no_entra_en_el_expediente (d : Denuncia) :
    LaDenunciaFormaParteDelExpediente d = false := rfl

/-- [LGT 114.1] La denuncia pública es independiente del deber de colaborar de los arts. 93 y 94. -/
def LaDenunciaEsIndependienteDelDeberDeColaborar : Bool := true

/-- [LGT 114.3] El denunciante no es interesado en las actuaciones, no se le informa del resultado y no está
legitimado para interponer recursos o reclamaciones. -/
def ElDenuncianteEsInteresado : Bool := false

/-- [LGT 114.3] No se informa al denunciante del resultado de las actuaciones. -/
def SeInformaAlDenuncianteDelResultado : Bool := false

/-- [LGT 114.3] El denunciante no está legitimado para recurrir los resultados de las actuaciones. -/
def ElDenuncianteEstaLegitimadoParaRecurrir : Bool := false

theorem el_denunciante_no_es_parte :
    ElDenuncianteEsInteresado = false ∧ SeInformaAlDenuncianteDelResultado = false ∧
      ElDenuncianteEstaLegitimadoParaRecurrir = false := by decide

/-! ### Potestades y funciones de comprobación e investigación (art. 115) -/

/-- Alcance de la comprobación sobre ejercicios prescritos ([LGT 115.1]). -/
structure AlcanceDeLaComprobacion where
  /-- El ejercicio o período está prescrito respecto del derecho del art. 66.a). -/
  ejercicioPrescrito : Bool := false
  /-- La comprobación resulta precisa en relación con algún derecho del art. 66 no prescrito. -/
  precisaParaUnDerechoNoPrescrito : Bool := true
  /-- Concurre el supuesto del art. 66 bis.2, con su propio límite. -/
  concurreElSupuestoDel66bis2 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 115.1] La comprobación e investigación puede alcanzar ejercicios prescritos cuando resulte precisa
en relación con algún derecho del art. 66 no prescrito, salvo en los supuestos del art. 66 bis.2. -/
def ComprobacionPermitida (a : AlcanceDeLaComprobacion) : Prop :=
  a.ejercicioPrescrito = false ∨
    (a.precisaParaUnDerechoNoPrescrito = true ∧ a.concurreElSupuestoDel66bis2 = false)

instance (a : AlcanceDeLaComprobacion) : Decidable (ComprobacionPermitida a) := by
  unfold ComprobacionPermitida
  infer_instance

example : ComprobacionPermitida {} := by decide
example : ComprobacionPermitida { ejercicioPrescrito := true } := by decide
example : ¬ ComprobacionPermitida { ejercicioPrescrito := true, precisaParaUnDerechoNoPrescrito := false } := by decide
example : ¬ ComprobacionPermitida { ejercicioPrescrito := true, concurreElSupuestoDel66bis2 := true } := by decide

/-- [LGT 115.1] Un ejercicio prescrito solo se comprueba si hace falta para un derecho no prescrito y no
concurre el supuesto del art. 66 bis.2. -/
theorem el_ejercicio_prescrito_solo_se_comprueba_por_conexion :
    ComprobacionPermitida { ejercicioPrescrito := true } ∧
      ¬ ComprobacionPermitida { ejercicioPrescrito := true, concurreElSupuestoDel66bis2 := true } := by decide

/-- [LGT 115.2] La Administración califica los hechos con independencia de la calificación previa del
obligado y del ejercicio en que la realizó. -/
def LaCalificacionPreviaDelObligadoVincula : Bool := false

/-- [LGT 115.2] La calificación administrativa extiende sus efectos a la obligación objeto del procedimiento
y a las demás respecto de las que no se haya producido la prescripción del art. 66.a). -/
def ExtiendeEfectosAObligacionesNoPrescritas (_calificacionAdministrativa : Bool) : Bool := true

theorem la_calificacion_previa_del_obligado_no_ata_a_la_administracion :
    LaCalificacionPreviaDelObligadoVincula = false := rfl

/-- Beneficio fiscal condicionado a requisitos futuros o no comprobados ([LGT 115.3]). -/
structure BeneficioFiscalCondicionado where
  /-- El reconocimiento está condicionado al cumplimiento de condiciones futuras o a requisitos no
  comprobados en el procedimiento en que se dictó. -/
  condicionadoARequisitosNoComprobados : Bool := true
  /-- Se regulariza en un procedimiento posterior sin revisar previamente el acto conforme al Título V. -/
  seRegularizaSinRevisionPrevia : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 115.3] Los actos de concesión o reconocimiento de beneficios fiscales condicionados tienen carácter
provisional y pueden comprobarse en un procedimiento posterior sin revisión previa del Título V. -/
def BeneficioProvisionalYComprobable (b : BeneficioFiscalCondicionado) : Prop :=
  b.condicionadoARequisitosNoComprobados = true ∨ b.seRegularizaSinRevisionPrevia = true

instance (b : BeneficioFiscalCondicionado) : Decidable (BeneficioProvisionalYComprobable b) := by
  unfold BeneficioProvisionalYComprobable
  infer_instance

example : BeneficioProvisionalYComprobable {} := by decide
example : ¬ BeneficioProvisionalYComprobable { condicionadoARequisitosNoComprobados := false, seRegularizaSinRevisionPrevia := false } := by decide

/-- [LGT 115.3] Los beneficios condicionados tienen carácter provisional: se comprueban después sin
necesidad de revisarlos previamente conforme al Título V. -/
theorem el_beneficio_condicionado_es_provisional :
    BeneficioProvisionalYComprobable { condicionadoARequisitosNoComprobados := true } := by decide

/-! ### Plan de control tributario (art. 116) -/

/-- [LGT 116] La Administración tributaria elabora anualmente un Plan de control tributario que tiene
carácter reservado, aunque ello no impide que se hagan públicos los criterios generales que lo informan. -/
def PlanDeControlElaboradoAnualmente : Bool := true

/-- [LGT 116] El Plan de control tiene carácter reservado. -/
def ElPlanDeControlEsReservado : Bool := true

/-- [LGT 116] La reserva del Plan no impide publicar los criterios generales que lo informan. -/
def LosCriteriosGeneralesDelPlanSonPublicables : Bool := true

theorem la_reserva_del_plan_no_impide_publicar_sus_criterios :
    ElPlanDeControlEsReservado = true ∧ LosCriteriosGeneralesDelPlanSonPublicables = true := by decide

/-! ## Comprobaciones transversales -/

/-- [LGT 89.4] [LGT 101.1] La contestación a la consulta no es un acto recurrible ni obliga a la
Administración a ajustar la liquidación a los datos del obligado: el consultante puede acabar con una
liquidación distinta de la que pretendía. -/
theorem la_consulta_no_asegura_la_liquidacion :
    CabeRecurso .contestacionAConsulta = false ∧
      LaAdministracionDebeAjustarseALosDatosDelObligado = false := by decide

/-- [LGT 95bis.6] [LGT 104.5] Ni la publicación en el listado de morosos ni la caducidad interrumpen la
prescripción: la Administración conserva su derecho de cobro pese a ambas. -/
theorem ni_el_listado_ni_la_caducidad_interrumpen :
    InterrumpeLaPrescripcion .acuerdoDePublicacion = false ∧
      LasActuacionesCaducadasInterrumpenLaPrescripcion = false := by decide

/-- [LGT 99.8] [LGT 104.1] El trámite de alegaciones (10 a 15 días) cabe dentro del plazo máximo de seis
meses del procedimiento, que no se ve reducido por aquel. -/
theorem la_alegaciones_caben_en_el_plazo_de_seis_meses :
    DuracionDeAlegacionesValida 10 ∧ DuracionDeAlegacionesValida 15 ∧ MesesAplicables {} = 6 := by
  decide

end LeyEspanola.LGT.NormasComunesProcedimientos
