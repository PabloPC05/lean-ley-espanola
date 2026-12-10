import LeyEspanola.OtrosTributos.Tipos

/-!
# Impuesto sobre Determinados Servicios Digitales e Impuesto sobre las Transacciones Financieras

Se formalizan íntegramente las dos leyes estatales breves que crearon los tributos sobre servicios
digitales y sobre transacciones financieras, sobre el texto consolidado de `fuentes/`:

* **Ley 4/2020, de 15 de octubre, del Impuesto sobre Determinados Servicios Digitales** (en las citas,
  [IDSD]): `fuentes/es/BOE-A-2020-12355.md`, arts. 1 a 16, disposición transitoria única y
  disposiciones finales primera a sexta.
* **Ley 5/2020, de 15 de octubre, del Impuesto sobre las Transacciones Financieras** (en las citas,
  [ITF]): `fuentes/es/BOE-A-2020-12356.md`, arts. 1 a 9, disposición transitoria única y
  disposiciones finales primera a quinta.

## Qué se formaliza

IDSD:
* los tres servicios digitales gravados y las doce definiciones del art. 4 ([IDSD 4.1] a
  [IDSD 4.12]);
* el hecho imponible ([IDSD 1], [IDSD 5]) y las seis letras de no sujeción del art. 6, que cubren
  siete supuestos materiales porque la letra b) enumera dos ([IDSD 6]);
* la localización en el lugar del dispositivo del usuario, con presunción de la dirección IP
  ([IDSD 7.1] a [IDSD 7.5]);
* los dos umbrales acumulativos del art. 8, las reglas de grupo, la conversión de moneda y la
  elevación al año ([IDSD 8.1], [IDSD 8.2], [IDSD 8.3]);
* el devengo operación a operación y por el cobro anticipado ([IDSD 9]);
* la base imponible: ingresos sin IVA, reparto proporcional por apariciones o por usuarios, valor
  normal de mercado intragrupo, fijación provisional, rectificación y estimación directa
  ([IDSD 10.1] a [IDSD 10.5]);
* el tipo del 3 por ciento y la cuota íntegra ([IDSD 11], [IDSD 12]);
* las ocho obligaciones formales nominadas y la liquidación trimestral ([IDSD 13.1], [IDSD 14]);
* la infracción del art. 13.1.h) con multa del 0,5 por ciento del INCN, mínimo 15.000 € y máximo
  400.000 €, y su reducción ([IDSD 15.1] a [IDSD 15.3]);
* la vía de impugnación ([IDSD 16]);
* la determinación de umbrales del primer periodo ([IDSD DT]) y las disposiciones finales tercera a
  sexta ([IDSD DF3], [IDSD DF4], [IDSD DF5], [IDSD DF6]).

ITF:
* el hecho imponible del art. 2, con el umbral de capitalización bursátil de 1.000 millones de euros
  a 1 de diciembre, los certificados de depósito y las adquisiciones por ejecución o liquidación de
  convertibles y derivados ([ITF 2.1], [ITF 2.2], [ITF 2.3]);
* las trece letras de exención del art. 3.1, los objetivos del programa de recompra y las
  comunicaciones del art. 3.2, con el identificador de entidad jurídica ([ITF 3.1], [ITF 3.2]);
* el devengo en la anotación registral ([ITF 4]);
* la base imponible: contraprestación sin gastos, valor de cierre, reglas de conversión y de
  ejercicio de derivados, y la regla intradía del saldo neto ([ITF 5.1], [ITF 5.2], [ITF 5.3]);
* contribuyente, sujeto pasivo y sustituto, y responsable solidario con su alcance ([ITF 6.1],
  [ITF 6.2], [ITF 6.3]);
* el tipo del 0,2 por ciento ([ITF 7]);
* la declaración e ingreso, la vía del depositario central de valores, el periodo mensual, la
  prohibición de aplazar y la reserva de la información ([ITF 8.1] a [ITF 8.5]);
* las sociedades del primer año ([ITF DT.1], [ITF DT.2]) y las disposiciones finales tercera a
  quinta ([ITF DF3], [ITF DF4], [ITF DF5]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`), de modo que el 3 por ciento es 300 y el 0,2 por ciento es 20; el reparto
  proporcional y la aplicación del tipo truncan al céntimo porque la ley no fija regla de redondeo.
  Caso: una base de 1.000.000 € al 3 por ciento da 30.000 € exactos y una contraprestación de
  1.000.000 € al 0,2 por ciento da 2.000 €, sin resto.
  Fuente: [IDSD 11], [IDSD 12], [ITF 7]; `LeyEspanola/OtrosTributos/Tipos.lean`
  (`aplicarPuntosBasicos`).
* Los supuestos de no sujeción y las exenciones se modelan como hechos que constan en la operación
  (campos booleanos), no como pruebas que haya que aportar; el módulo comprueba en cambio qué
  comunicaciones al sujeto pasivo son exigibles.
  Caso: la exención de creación de mercado ([ITF 3.1.g]) no exige comunicación del adquirente y la de
  reestructuración empresarial ([ITF 3.1.i]) sí la exige.
  Fuente: [ITF 3.2], letras a) a i) del apartado 2, que nombran las exenciones con comunicación.
* Los devengos se modelan por el hecho que los determina y no por fechas: el del ITF es la anotación
  registral y el del IDSD, la prestación o el cobro anticipado.
  Caso: una adquisición ordenada el 3 de marzo y anotada el 5 de marzo devenga el 5 de marzo.
  Fuente: [ITF 4], [IDSD 9].
* Los plazos de presentación de las autoliquidaciones no se inventan: el IDSD los fija por orden de
  la persona titular del Ministerio de Hacienda ([IDSD 14]) y el ITF, reglamentariamente ([ITF 8.1]),
  de modo que el módulo formaliza el periodo de liquidación —trimestral o mensual— y deja el plazo
  como parámetro.
  Caso: el módulo dice que hay cuatro periodos de liquidación al año en el IDSD y doce en el ITF, y no
  dice qué día vence cada autoliquidación.
  Fuente: [IDSD 14], [ITF 8.1], [ITF 8.3].
* El grupo se modela con la magnitud agregada ya calculada; el módulo no consolida cuentas.
  Caso: una entidad con 100.000.000 € de INCN propio es contribuyente si su grupo supera los
  750.000.000 € y sus ingresos digitales en España superan 3.000.000 €.
  Fuente: [IDSD 8.3], [IDSD 4.3].

## Interpretaciones

* El art. 5.3 del ITF exige una «diferencia positiva» entre valores adquiridos y transmitidos el
  mismo día: si el saldo es nulo o negativo no hay base imponible, porque el precepto solo manda
  multiplicar la diferencia cuando es positiva.
  Caso: 100 valores adquiridos y 100 transmitidos el mismo día, ninguno exento, con
  contraprestaciones de 200.000 €: la base intradía es 0 y no 200.000 €.
  Fuente: [ITF 5.3], que ordena multiplicar «la diferencia positiva» por el cociente medio.
* El art. 5.3 del ITF excluye del cálculo las adquisiciones exentas y las transmisiones realizadas al
  amparo de esas exenciones, pero no dice si el divisor del cociente —«el número de valores
  adquiridos»— sigue siendo el de todos los adquiridos del día o solo el de los computables; la
  bifurcación queda en `Criterios.denominadorDelCocienteSinExentas`.
  Caso: adquisiciones de 10.000 valores —2.000 exentos— y transmisiones de 4.000 —1.000 exentas— el
  mismo día: quedan 5.000 valores netos y la base es 125.000 € con el divisor de los computables y
  100.000 € con el de todos los adquiridos.
  Fuente: [ITF 5.3], tercera oración del párrafo único; [ITF 3.1].
* El art. 8.1, párrafo 2, del IDSD manda elevar los importes al año sin fijar el factor: se eleva en
  proporción a los días de actividad y con los días del año como parámetro, 365 o 366.
  Caso: 1.800.000 € de ingresos en 219 días se elevan a 3.000.000 € con 365 días del año —el umbral no
  se supera— y a 3.008.219 € con 366, que sí lo supera.
  Fuente: [IDSD 8.1, párrafo 2], [IDSD DT].
* El art. 6.c) del IDSD habla de «la única o principal finalidad» sin cuantificarla; la bifurcación
  queda en `Criterios.finalidadPrincipalAmplia`.
  Caso: interfaz con un 40 por ciento de ingresos por contenidos, un 35 por ciento por publicidad y un
  25 por ciento por pagos: no sujeta con la lectura amplia —la finalidad de contenidos es la más
  relevante— y sujeta con la estricta, porque no supera la mitad.
  Fuente: [IDSD 6], [IDSD 4.7]; preámbulo IV de la Ley 4/2020.
* El art. 15.2 del IDSD impone la multa, con su mínimo de 15.000 € y su máximo de 400.000 €, «por cada
  año natural en el que se haya producido el incumplimiento»: la sanción suma una multa por año,
  calculada sobre la cifra de negocios del año natural anterior de cada uno.
  Caso: dos años de incumplimiento con un INCN de 1.000.000.000 € suman 800.000 €, y dos años con un
  INCN de 1.000.000 € suman 30.000 €, porque el mínimo es de cada año.
  Fuente: [IDSD 15.2], párrafo 2, donde «por cada año natural» acompaña a la multa entera, mínimo y
  máximo incluidos.

## No formalizado

- [IDSD 3] no formalizado: cláusula de prevalencia de los tratados y convenios internacionales
  incorporados conforme al art. 96 de la Constitución; no fija una regla propia del tributo.
- [IDSD DF1] no formalizado: declara el título competencial del art. 149.1.14.ª de la Constitución,
  que se formaliza en el módulo de la Constitución.
- [IDSD DF2] no formalizado: habilita al Gobierno para dictar disposiciones de desarrollo y
  ejecución, sin regla verificable.
- [ITF 9] no formalizado: remite en bloque a la Ley 58/2003, General Tributaria, sin tipificar
  infracción ni sanción propia del impuesto.
- [ITF DF1] no formalizado: título competencial del art. 149.1.14.ª de la Constitución.
- [ITF DF2] no formalizado: habilita al Gobierno para dictar disposiciones de desarrollo y
  aplicación, sin regla verificable.
-/

namespace LeyEspanola.OtrosTributos.DigitalesYFinancieras

open LeyEspanola.OtrosTributos

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [IDSD 6.c] Que «la única o principal finalidad» del servicio de intermediación sea suministrar
  contenidos digitales o prestar servicios de comunicación o de pago no viene cuantificado en el
  precepto. `true` = basta con que la finalidad del art. 6.c) más relevante pese al menos tanto como
  el resto de finalidades del servicio, aunque no llegue a la mitad (lectura adoptada); `false` =
  exige además que supere la mitad.
  Caso: una interfaz multifacética que obtiene el 40 por ciento de sus ingresos por contenidos, el 35
  por ciento por publicidad y el 25 por ciento por pagos: con `true` no está sujeta —la finalidad de
  contenidos es la más relevante del servicio— y con `false` sí lo está, porque no supera la mitad.
  Fuente: BOE-A-2020-12355, art. 6.c) y preámbulo IV, que describen la finalidad «única o principal»
  sin fijar porcentaje alguno. -/
  finalidadPrincipalAmplia : Bool := true
  /-- [ITF 5.3] El precepto excluye del cálculo las adquisiciones exentas y las transmisiones
  realizadas al amparo de esas exenciones, pero no precisa si el divisor del cociente —«el número de
  valores adquiridos»— sigue siendo el de todos los adquiridos del día o solo el de los computables.
  `true` = el divisor es el de los valores adquiridos no exentos (lectura adoptada); `false` = el de
  todos los adquiridos.
  Caso: adquisiciones del día de 10.000 valores —2.000 exentos— y transmisiones de 4.000 —1.000
  exentas—: quedan 5.000 valores netos computables, de modo que la base es 125.000 € con `true` y
  100.000 € con `false`.
  Fuente: BOE-A-2020-12356, art. 5.3, que ordena excluir esas operaciones «para realizar dicho
  cálculo». -/
  denominadorDelCocienteSinExentas : Bool := true

/-! ## Territorio de aplicación -/

/-- Territorios con régimen tributario propio a los que las dos leyes remiten. -/
inductive Territorio where
  /-- Territorio en el que rige la ley estatal sin régimen foral. -/
  | regimenComun
  /-- Territorios Históricos del País Vasco (Concierto Económico, Ley 12/2002). -/
  | paisVasco
  /-- Comunidad Foral de Navarra (Convenio Económico, Ley 28/1990). -/
  | navarra
  deriving Repr, DecidableEq

/-- [IDSD 2.1] [ITF 1.2] El impuesto se aplica en todo el territorio español. -/
def SeAplicaEn (_t : Territorio) : Bool := true

/-- [IDSD 2.2] [ITF 1.2] Los regímenes tributarios forales de Concierto y Convenio económico en
vigor quedan a salvo: la aplicación en todo el territorio se entiende sin perjuicio de ellos. -/
def TieneRegimenForal : Territorio → Bool
  | .regimenComun => false
  | .paisVasco => true
  | .navarra => true

theorem aplicacion_en_todo_el_territorio :
    [Territorio.regimenComun, .paisVasco, .navarra].all SeAplicaEn = true := by
  decide

theorem los_forales_son_paisVasco_y_navarra :
    [Territorio.paisVasco, .navarra].all TieneRegimenForal = true ∧
      TieneRegimenForal .regimenComun = false := by
  decide

/-! ## Conceptos que la Ley de Presupuestos puede tocar -/

/-- Conceptos del tributo sobre los que la Ley de Presupuestos Generales del Estado puede o no
disponer ([IDSD DF3], [ITF DF3]). -/
inductive ConceptoDelTributo where
  /-- Umbrales cuantitativos que determinan la condición de contribuyente. -/
  | umbralesCuantitativos
  /-- Tipo impositivo. -/
  | tipoImpositivo
  /-- Normas precisas para cumplir obligaciones del Derecho de la Unión Europea. -/
  | normasDeDerechoComunitario
  /-- Supuestos de no sujeción. -/
  | supuestosDeNoSujecion
  /-- Exenciones (solo en el ITF). -/
  | exenciones
  /-- Base imponible. -/
  | baseImponible
  /-- Devengo. -/
  | devengo
  deriving Repr, DecidableEq

/-! ## Plazos que las dos leyes comparten -/

/-- [IDSD DF5] [ITF DF4] Plazo para que se reúnan la Comisión Mixta del Concierto Económico con el
País Vasco y la Comisión del Convenio Económico con Navarra y acuerden la adaptación: tres meses
desde la publicación en el «Boletín Oficial del Estado». -/
def mesesParaAdaptarElRegimenForal : Nat := 3

/-- [IDSD DF6] [ITF DF5] Entrada en vigor de las dos leyes: a los tres meses de su publicación. -/
def mesesHastaLaEntradaEnVigor : Nat := 3

example : mesesParaAdaptarElRegimenForal = 3 := by decide
example : mesesHastaLaEntradaEnVigor = 3 := by decide
example : mesesParaAdaptarElRegimenForal ≠ 4 := by decide

/-! ## Impuesto sobre Determinados Servicios Digitales: conceptos del art. 4 -/

/-- [IDSD 4.5] Los servicios digitales son exclusivamente tres: publicidad en línea, intermediación
en línea y transmisión de datos. -/
inductive ServicioDigital where
  /-- [IDSD 4.6] Publicidad en línea. -/
  | publicidad
  /-- [IDSD 4.7] Intermediación en línea. -/
  | intermediacion
  /-- [IDSD 4.8] Transmisión de datos. -/
  | transmisionDatos
  deriving Repr, DecidableEq

/-- [IDSD 4.1] Contenidos digitales: datos suministrados en formato digital, distintos de los datos
representativos de la propia interfaz digital. -/
structure DatoDigital where
  /-- El dato representa la propia interfaz digital. -/
  representativoDeLaInterfaz : Bool := false

/-- [IDSD 4.1] Es contenido digital el dato que no representa la propia interfaz. -/
def DatoDigital.EsContenidoDigital (d : DatoDigital) : Prop := d.representativoDeLaInterfaz = false

instance (d : DatoDigital) : Decidable d.EsContenidoDigital :=
  inferInstanceAs (Decidable (d.representativoDeLaInterfaz = false))

example : DatoDigital.EsContenidoDigital {} := by decide
example : ¬ (DatoDigital.EsContenidoDigital { representativoDeLaInterfaz := true }) := by decide

/-- [IDSD 4.2] [IDSD 7.4] Localización del dispositivo de un usuario: se presume que está en el lugar
de su dirección de protocolo de Internet, salvo que otros medios de prueba admisibles en derecho —en
particular otros instrumentos de geolocalización— acrediten otro lugar. -/
structure Dispositivo where
  /-- [IDSD 4.2] La dirección IP sitúa el dispositivo en el territorio de aplicación. -/
  ipEnTerritorio : Bool := false
  /-- [IDSD 7.4] Otros medios de prueba acreditan que el dispositivo está fuera del territorio. -/
  pruebaDeOtroLugar : Bool := false
  deriving Repr, DecidableEq

/-- [IDSD 7.4] La presunción de la dirección IP cede ante prueba admisible en contrario. -/
def Dispositivo.EnTerritorio (d : Dispositivo) : Prop :=
  d.ipEnTerritorio = true ∧ d.pruebaDeOtroLugar = false

instance (d : Dispositivo) : Decidable d.EnTerritorio :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Dispositivo.EnTerritorio { ipEnTerritorio := true } := by decide
example : ¬ (Dispositivo.EnTerritorio { ipEnTerritorio := true, pruebaDeOtroLugar := true }) := by decide
example : ¬ (Dispositivo.EnTerritorio { ipEnTerritorio := false }) := by decide

/-- [IDSD 4.3] Grupo: conjunto de entidades en el que una ostenta o puede ostentar el control de
otras según el artículo 42 del Código de Comercio, con independencia de la residencia de las
entidades y de la obligación de formular cuentas anuales consolidadas. -/
structure Grupo where
  /-- Hay una entidad que ostenta o puede ostentar el control de otras. -/
  hayControl : Bool := false
  /-- Alguna entidad del conjunto no es residente en España. -/
  hayEntidadesNoResidentes : Bool := false
  /-- El conjunto está obligado a formular cuentas anuales consolidadas. -/
  obligadoAConsolidar : Bool := false
  deriving Repr, DecidableEq

/-- [IDSD 4.3] Es grupo el conjunto con control, sin que importen la residencia ni la consolidación. -/
def Grupo.EsGrupo (g : Grupo) : Prop := g.hayControl = true

instance (g : Grupo) : Decidable g.EsGrupo :=
  inferInstanceAs (Decidable (g.hayControl = true))

example : Grupo.EsGrupo { hayControl := true, hayEntidadesNoResidentes := true } := by decide
example : ¬ (Grupo.EsGrupo { obligadoAConsolidar := true }) := by decide

/-- [IDSD 4.4] [IDSD 4.7] Interfaz digital multifacética: programa accesible a los usuarios que
posibilita la comunicación digital y permite interactuar con distintos usuarios de forma concurrente,
bien facilitando entregas de bienes o prestaciones de servicios subyacentes entre ellos, bien
permitiéndoles localizar a otros usuarios e interactuar con ellos. -/
structure InterfazDigital where
  /-- [IDSD 4.7] Permite interactuar con distintos usuarios de forma concurrente. -/
  concurrente : Bool := true
  /-- [IDSD 4.7] Facilita entregas de bienes o prestaciones de servicios subyacentes entre usuarios. -/
  facilitaEntregasSubyacentes : Bool := false
  /-- [IDSD 4.7] Permite localizar a otros usuarios e interactuar con ellos. -/
  permiteLocalizarEInteractuar : Bool := false
  deriving Repr, DecidableEq

/-- [IDSD 4.7] Es servicio de intermediación en línea la puesta a disposición de una interfaz
multifacética que facilite entregas subyacentes o permita localizar e interactuar. -/
def InterfazDigital.PrestaIntermediacion (i : InterfazDigital) : Prop :=
  i.concurrente = true ∧
    (i.facilitaEntregasSubyacentes = true ∨ i.permiteLocalizarEInteractuar = true)

instance (i : InterfazDigital) : Decidable i.PrestaIntermediacion :=
  inferInstanceAs (Decidable (_ ∧ _))

example : InterfazDigital.PrestaIntermediacion { facilitaEntregasSubyacentes := true } := by decide
example : InterfazDigital.PrestaIntermediacion { permiteLocalizarEInteractuar := true } := by decide
example : ¬ (InterfazDigital.PrestaIntermediacion {}) := by decide
example : ¬ (InterfazDigital.PrestaIntermediacion
    { concurrente := false, permiteLocalizarEInteractuar := true }) := by decide

/-- [IDSD 4.6] Proveedor del servicio de publicidad en línea: cuando la entidad que incluye la
publicidad no es propietaria de la interfaz digital, es proveedora esa entidad y no la propietaria. -/
def EsProveedorDePublicidad (esPropietarioDeLaInterfaz esElQueIncluyeLaPublicidad : Bool) : Prop :=
  esPropietarioDeLaInterfaz = false ∧ esElQueIncluyeLaPublicidad = true

instance (p q : Bool) : Decidable (EsProveedorDePublicidad p q) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EsProveedorDePublicidad false true := by decide
example : ¬ EsProveedorDePublicidad true true := by decide
example : ¬ EsProveedorDePublicidad false false := by decide

/-- [IDSD 4.8] Transmisión de datos: la transmisión con contraprestación, incluida la venta o cesión,
de datos recopilados acerca de los usuarios generados por actividades suyas en las interfaces
digitales. -/
structure TransmisionDeDatos where
  /-- La transmisión, venta o cesión se realiza con contraprestación. -/
  conContraprestacion : Bool := false
  /-- Los datos los generaron los usuarios en las interfaces digitales. -/
  generadosPorLosUsuariosEnLaInterfaz : Bool := true
  deriving Repr, DecidableEq

/-- [IDSD 4.8] Es servicio de transmisión de datos el descrito en la letra 8.ª del art. 4. -/
def TransmisionDeDatos.EsTransmisionDeDatos (t : TransmisionDeDatos) : Prop :=
  t.conContraprestacion = true ∧ t.generadosPorLosUsuariosEnLaInterfaz = true

instance (t : TransmisionDeDatos) : Decidable t.EsTransmisionDeDatos :=
  inferInstanceAs (Decidable (_ ∧ _))

example : TransmisionDeDatos.EsTransmisionDeDatos { conContraprestacion := true } := by decide
example : ¬ (TransmisionDeDatos.EsTransmisionDeDatos {}) := by decide

/-- [IDSD 4.9] Usuario: cualquier persona o entidad que utilice una interfaz digital. -/
structure Usuario where
  /-- Utiliza la interfaz digital. -/
  utilizaLaInterfaz : Bool := false

/-- [IDSD 4.9] Es usuario quien utiliza la interfaz, sea persona o entidad. -/
def Usuario.EsUsuario (u : Usuario) : Prop := u.utilizaLaInterfaz = true

instance (u : Usuario) : Decidable u.EsUsuario :=
  inferInstanceAs (Decidable (u.utilizaLaInterfaz = true))

example : Usuario.EsUsuario { utilizaLaInterfaz := true } := by decide
example : ¬ (Usuario.EsUsuario {}) := by decide

/-- [IDSD 4.10] Publicidad dirigida: comunicación digital comercial dirigida a los usuarios de una
interfaz basada en los datos recopilados de ellos. Se considera dirigida toda publicidad salvo prueba
en contrario. -/
def EsPublicidadDirigida (pruebaEnContrario : Bool) : Prop := pruebaEnContrario = false

instance (b : Bool) : Decidable (EsPublicidadDirigida b) :=
  inferInstanceAs (Decidable (b = false))

example : EsPublicidadDirigida false := by decide
example : ¬ EsPublicidadDirigida true := by decide

/-- [IDSD 4.11] [IDSD 4.12] Servicios financieros regulados prestados por una entidad financiera
regulada: prestador sujeto a autorización, o registro, y supervisión por cualquier norma nacional o
medida de armonización de la Unión Europea, incluidos los sujetos a supervisión de normativa no de la
Unión que un acto jurídico de la Unión considere equivalente. -/
structure ServicioFinanciero where
  /-- El prestador está sujeto a autorización, o registro, y supervisión. -/
  sujetoAAutorizacionYSupervision : Bool := false
  /-- La supervisión deriva de normativa no de la Unión considerada equivalente por un acto jurídico
  de la Unión Europea. -/
  supervisionEquivalentePorActoDeLaUnion : Bool := false
  deriving Repr, DecidableEq

/-- [IDSD 4.11] [IDSD 4.12] Es servicio financiero regulado de entidad financiera regulada. -/
def ServicioFinanciero.EsReguladoYDeEntidadRegulada (s : ServicioFinanciero) : Prop :=
  s.sujetoAAutorizacionYSupervision = true

instance (s : ServicioFinanciero) : Decidable s.EsReguladoYDeEntidadRegulada :=
  inferInstanceAs (Decidable (s.sujetoAAutorizacionYSupervision = true))

example : ServicioFinanciero.EsReguladoYDeEntidadRegulada
    { sujetoAAutorizacionYSupervision := true, supervisionEquivalentePorActoDeLaUnion := true } := by
  decide
example : ¬ (ServicioFinanciero.EsReguladoYDeEntidadRegulada {}) := by decide

/-! ## Hecho imponible y supuestos de no sujeción (arts. 5 y 6) -/

/-- [IDSD 5] [IDSD 6] Prestación de un servicio digital con los hechos del art. 6 que pueden excluirla
de la sujeción. -/
structure Prestacion where
  /-- [IDSD 4.5] Servicio digital prestado. -/
  servicio : ServicioDigital := .publicidad
  /-- [IDSD 6.a] Venta de bienes o servicios contratados en línea en el sitio web del proveedor, que
  no actúa en calidad de intermediario. -/
  ventaDirectaPropia : Bool := false
  /-- [IDSD 6.b] Entrega de bienes o prestación de servicios subyacente entre los usuarios en el
  marco de un servicio de intermediación en línea. -/
  entregaSubyacente : Bool := false
  /-- [IDSD 6.c] Peso de la finalidad de suministrar contenidos digitales a los usuarios, en puntos
  básicos del total de finalidades del servicio. -/
  pesoContenidos : PuntosBasicos := 0
  /-- [IDSD 6.c] Peso de la finalidad de prestar servicios de comunicación a los usuarios. -/
  pesoComunicacion : PuntosBasicos := 0
  /-- [IDSD 6.c] Peso de la finalidad de prestar servicios de pago a los usuarios. -/
  pesoPago : PuntosBasicos := 0
  /-- [IDSD 6.c] Peso del resto de finalidades del servicio —publicidad, venta de datos—, que no son
  ninguna de las tres del art. 6.c). -/
  pesoOtrasFinalidades : PuntosBasicos := 0
  /-- [IDSD 6.d] Servicio financiero regulado prestado por una entidad financiera regulada. -/
  financieroRegulado : Bool := false
  /-- [IDSD 6.e] Servicio de transmisión de datos prestado por una entidad financiera regulada. -/
  transmisionDatosPorEntidadFinanciera : Bool := false
  /-- [IDSD 6.f] Prestación entre entidades de un grupo con participación, directa o indirecta, del
  100 por ciento. -/
  intragrupoCien : Bool := false
  deriving Repr, DecidableEq

/-- [IDSD 6.c] Peso de la finalidad del art. 6.c) más relevante del servicio —contenidos, comunicación
o pago—: la candidata a ser su «única o principal finalidad». -/
def Prestacion.pesoDeEsaFinalidad (p : Prestacion) : PuntosBasicos :=
  max p.pesoContenidos (max p.pesoComunicacion p.pesoPago)

/-- [IDSD 6.c] La finalidad del art. 6.c) es la única o principal del servicio cuando la más relevante
de las tres que enumera la letra c) no pesa menos que el resto de finalidades y, según el criterio, o
bien eso basta o bien ha de superar además la mitad del servicio. -/
def Prestacion.FinalidadCubierta (p : Prestacion) (c : Criterios := {}) : Prop :=
  0 < p.pesoDeEsaFinalidad ∧
    if c.finalidadPrincipalAmplia then p.pesoOtrasFinalidades ≤ p.pesoDeEsaFinalidad
    else 5000 < p.pesoDeEsaFinalidad

instance (p : Prestacion) (c : Criterios) : Decidable (p.FinalidadCubierta c) := by
  unfold Prestacion.FinalidadCubierta
  infer_instance

/-- [IDSD 6] No están sujetas las prestaciones del art. 6: comercio electrónico minorista, entregas
subyacentes entre usuarios, intermediación cuya finalidad sea contenidos o comunicación o pago,
servicios financieros regulados, transmisión de datos por entidades financieras reguladas y
prestaciones intragrupo al 100 por ciento. -/
def Prestacion.NoSujeta (p : Prestacion) (c : Criterios := {}) : Prop :=
  p.ventaDirectaPropia = true ∨
  p.entregaSubyacente = true ∨
  (p.servicio = .intermediacion ∧ p.FinalidadCubierta c) ∨
  p.financieroRegulado = true ∨
  (p.servicio = .transmisionDatos ∧ p.transmisionDatosPorEntidadFinanciera = true) ∨
  p.intragrupoCien = true

instance (p : Prestacion) (c : Criterios) : Decidable (p.NoSujeta c) := by
  unfold Prestacion.NoSujeta
  infer_instance

/-- [IDSD 6] Está sujeta la prestación en la que no concurre ningún supuesto de no sujeción. -/
def Prestacion.Sujeta (p : Prestacion) (c : Criterios := {}) : Prop := ¬ p.NoSujeta c

instance (p : Prestacion) (c : Criterios) : Decidable (p.Sujeta c) := by
  unfold Prestacion.Sujeta
  infer_instance

/-- Prestación de publicidad en línea sin ninguna causa de no sujeción del art. 6. -/
def publicidadGravada : Prestacion := { servicio := .publicidad }

/-- Prestación de intermediación en línea sin ninguna causa de no sujeción del art. 6. -/
def intermediacionGravada : Prestacion := { servicio := .intermediacion }

/-- Prestación de transmisión de datos sin ninguna causa de no sujeción del art. 6. -/
def transmisionGravada : Prestacion := { servicio := .transmisionDatos }

example : publicidadGravada.Sujeta := by decide
example : intermediacionGravada.Sujeta := by decide
example : transmisionGravada.Sujeta := by decide

/-- [IDSD 6.a] El comercio electrónico minorista en el sitio web del proveedor no está sujeto. -/
example : ¬ ({ publicidadGravada with ventaDirectaPropia := true }).Sujeta := by decide

/-- [IDSD 6.b] La entrega subyacente entre usuarios no está sujeta. -/
example : ¬ ({ intermediacionGravada with entregaSubyacente := true }).Sujeta := by decide

/-- [IDSD 6.d] Los servicios financieros regulados no están sujetos. -/
example : ¬ ({ publicidadGravada with financieroRegulado := true }).Sujeta := by decide

/-- [IDSD 6.e] La transmisión de datos por una entidad financiera regulada no está sujeta. -/
example : ¬ ({ transmisionGravada with transmisionDatosPorEntidadFinanciera := true }).Sujeta := by decide

/-- [IDSD 6.f] La prestación intragrupo al 100 por ciento no está sujeta. -/
example : ¬ ({ publicidadGravada with intragrupoCien := true }).Sujeta := by decide

/-- [IDSD 6.e] La letra e) solo cubre la transmisión de datos: una publicidad prestada por una
entidad financiera regulada sigue sujeta. -/
example : ({ publicidadGravada with transmisionDatosPorEntidadFinanciera := true }).Sujeta := by decide

/-- Intermediación en línea cuya finalidad de contenidos pesa lo indicado sobre un total de 10.000
puntos básicos; el resto corresponde a las demás finalidades. -/
def intermediacionConContenidos (peso : PuntosBasicos) : Prestacion :=
  { servicio := .intermediacion, pesoContenidos := peso, pesoOtrasFinalidades := 10000 - peso }

/-- Publicidad en línea cuya finalidad de contenidos pesa lo indicado sobre un total de 10.000 puntos
básicos; el resto corresponde a las demás finalidades. -/
def publicidadConContenidos (peso : PuntosBasicos) : Prestacion :=
  { servicio := .publicidad, pesoContenidos := peso, pesoOtrasFinalidades := 10000 - peso }

/-- Interfaz en línea que obtiene el 40 por ciento de sus ingresos por contenidos, el 35 por ciento por
publicidad y el 25 por ciento por pagos. -/
def interfazContenidosPublicidadPagos : Prestacion :=
  { servicio := .intermediacion
    pesoContenidos := 4000
    pesoOtrasFinalidades := 3500
    pesoPago := 2500 }

/-- Interfaz en línea que obtiene el 40 por ciento de sus ingresos por publicidad, el 35 por ciento por
contenidos y el 25 por ciento por pagos. -/
def interfazPublicidadContenidosPagos : Prestacion :=
  { servicio := .intermediacion
    pesoContenidos := 3500
    pesoOtrasFinalidades := 4000
    pesoPago := 2500 }

/-- [IDSD 6.c] Con la lectura amplia basta que la finalidad de contenidos sea la más relevante del
servicio, aunque no llegue a la mitad: el 40 por ciento supera el 35 por ciento de la publicidad. -/
example : ¬ interfazContenidosPublicidadPagos.Sujeta := by decide

/-- [IDSD 6.c] Con la lectura estricta hace falta superar la mitad del servicio: el 40 por ciento de
contenidos no basta. -/
example : interfazContenidosPublicidadPagos.Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Si la publicidad pesa más que la finalidad de contenidos, la prestación está sujeta con
las dos lecturas: el 35 por ciento de contenidos no es la finalidad principal frente al 40 por ciento
de publicidad. -/
example : interfazPublicidadContenidosPagos.Sujeta := by decide

/-- [IDSD 6.c] La prestación anterior sigue sujeta con la lectura estricta, que tampoco alcanza el 35
por ciento. -/
example : interfazPublicidadContenidosPagos.Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Con la mitad exacta del servicio la no sujeción se da con la lectura amplia y no con la
estricta, que exige superar la mitad. -/
example : ¬ (intermediacionConContenidos 5000).Sujeta := by decide

/-- [IDSD 6.c] La misma prestación con la mitad exacta está sujeta con la lectura estricta. -/
example : (intermediacionConContenidos 5000).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Superada la mitad, la no sujeción se da con las dos lecturas. -/
example : ¬ (intermediacionConContenidos 6000).Sujeta := by decide

/-- [IDSD 6.c] Superada la mitad, la lectura estricta tampoco grava. -/
example : ¬ (intermediacionConContenidos 6000).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] Una finalidad de contenidos que no es la más relevante del servicio —el 30 por ciento
frente al 70 por ciento de las demás— no ampara la no sujeción con ninguna de las dos lecturas. -/
example : (intermediacionConContenidos 3000).Sujeta := by decide

/-- [IDSD 6.c] La misma prestación con la lectura estricta sigue sujeta. -/
example : (intermediacionConContenidos 3000).Sujeta { finalidadPrincipalAmplia := false } := by decide

/-- [IDSD 6.c] La letra c) solo alcanza a la intermediación en línea. -/
example : (publicidadConContenidos 9000).Sujeta := by decide

/-- [IDSD 6.c] La no sujeción depende del criterio: con la finalidad de contenidos como la más
relevante sin llegar a la mitad, la lectura amplia no sujeta y la estricta grava. -/
theorem la_finalidad_depende_del_criterio (c : Criterios) :
    interfazContenidosPublicidadPagos.Sujeta c ↔ c.finalidadPrincipalAmplia = false := by
  cases c with
  | mk finalidad denominador =>
    cases finalidad <;> cases denominador <;> decide
/-! ## Lugar de realización de las prestaciones (art. 7) -/

/-- [IDSD 7.1] [IDSD 7.2] Hechos de localización de una prestación: los dispositivos del usuario en
el momento que el art. 7.2 considera relevante para cada servicio. -/
structure Localizacion where
  /-- [IDSD 4.5] Servicio cuya regla de localización se aplica. -/
  servicio : ServicioDigital := .publicidad
  /-- [IDSD 7.2.a] Momento en que la publicidad aparece en el dispositivo del usuario. -/
  momentoDeLaPublicidad : Dispositivo := {}
  /-- [IDSD 7.2.b, párrafo 1] Momento de conclusión de la operación subyacente. -/
  momentoDeLaConclusion : Dispositivo := {}
  /-- [IDSD 7.2.b, párrafo 2] Momento de apertura de la cuenta que da acceso a la interfaz. -/
  momentoDeLaAperturaDeLaCuenta : Dispositivo := {}
  /-- [IDSD 7.2.c] Momento de generación de los datos transmitidos. -/
  momentoDeLaGeneracionDeLosDatos : Dispositivo := {}
  /-- [IDSD 7.2.b] El servicio de intermediación facilita entregas de bienes o prestaciones de
  servicios subyacentes entre los usuarios. -/
  facilitaEntregasSubyacentes : Bool := false
  /-- [IDSD 7.1] El usuario ha satisfecho alguna contraprestación: es indiferente para localizar. -/
  usuarioSatisfaceContraprestacion : Bool := false
  /-- [IDSD 7.3.a] Lugar de la entrega subyacente: no se tiene en cuenta. -/
  lugarDeLaEntregaSubyacenteEnTerritorio : Bool := false
  /-- [IDSD 7.3.b] Lugar desde el que se realiza cualquier pago: no se tiene en cuenta. -/
  lugarDelPagoEnTerritorio : Bool := false
  deriving Repr, DecidableEq

/-- [IDSD 7.2] Momento del dispositivo que decide la localización: el de la aparición de la
publicidad, el de la conclusión de la operación o el de la apertura de la cuenta (intermediación) y
el de la generación de los datos (transmisión). -/
def Localizacion.momentoRelevante (l : Localizacion) : Dispositivo :=
  match l.servicio with
  | .publicidad => l.momentoDeLaPublicidad
  | .intermediacion =>
    if l.facilitaEntregasSubyacentes then l.momentoDeLaConclusion else l.momentoDeLaAperturaDeLaCuenta
  | .transmisionDatos => l.momentoDeLaGeneracionDeLosDatos

/-- [IDSD 7.1] [IDSD 7.2] La prestación se entiende realizada en el territorio de aplicación cuando
el dispositivo del usuario está allí en el momento que el apartado 2 fija para su servicio. -/
def Localizacion.RealizadaEnTerritorio (l : Localizacion) : Prop :=
  l.momentoRelevante.EnTerritorio

instance (l : Localizacion) : Decidable l.RealizadaEnTerritorio :=
  inferInstanceAs (Decidable l.momentoRelevante.EnTerritorio)

example : Localizacion.RealizadaEnTerritorio
    { servicio := .publicidad, momentoDeLaPublicidad := { ipEnTerritorio := true } } := by decide
example : ¬ Localizacion.RealizadaEnTerritorio
    { servicio := .publicidad, momentoDeLaPublicidad := { pruebaDeOtroLugar := true } } := by decide

/-- [IDSD 7.2.b] En la intermediación que no facilita entregas subyacentes basta con que la cuenta se
haya abierto con un dispositivo situado en el territorio. -/
example : Localizacion.RealizadaEnTerritorio
    { servicio := .intermediacion, momentoDeLaAperturaDeLaCuenta := { ipEnTerritorio := true } } := by
  decide

/-- [IDSD 7.2.b] Si la intermediación facilita entregas subyacentes, cuenta el momento de la
conclusión de la operación y no el de la apertura de la cuenta. -/
example : ¬ Localizacion.RealizadaEnTerritorio
    { servicio := .intermediacion, facilitaEntregasSubyacentes := true,
      momentoDeLaAperturaDeLaCuenta := { ipEnTerritorio := true } } := by decide

/-- [IDSD 7.2] Cada servicio tiene su propio momento: los mismos hechos localizan la publicidad y no
la transmisión de datos. -/
example : ¬ Localizacion.RealizadaEnTerritorio
    { servicio := .transmisionDatos, momentoDeLaPublicidad := { ipEnTerritorio := true } } := by decide

/-- [IDSD 7.3.a] El lugar en que se lleva a cabo la entrega subyacente no influye en la localización. -/
theorem el_lugar_de_la_entrega_subyacente_no_localiza (l : Localizacion) :
    (Localizacion.RealizadaEnTerritorio { l with lugarDeLaEntregaSubyacenteEnTerritorio := true } ↔
      Localizacion.RealizadaEnTerritorio { l with lugarDeLaEntregaSubyacenteEnTerritorio := false }) :=
  Iff.rfl

/-- [IDSD 7.3.b] El lugar desde el que se realiza el pago no influye en la localización. -/
theorem el_lugar_del_pago_no_localiza (l : Localizacion) :
    (Localizacion.RealizadaEnTerritorio { l with lugarDelPagoEnTerritorio := true } ↔
      Localizacion.RealizadaEnTerritorio { l with lugarDelPagoEnTerritorio := false }) :=
  Iff.rfl

/-- [IDSD 7.1] Que el usuario haya satisfecho una contraprestación tampoco localiza: basta con que
algún usuario esté situado en el territorio. -/
theorem la_contraprestacion_del_usuario_no_localiza (l : Localizacion) :
    (Localizacion.RealizadaEnTerritorio { l with usuarioSatisfaceContraprestacion := true } ↔
      Localizacion.RealizadaEnTerritorio l) :=
  Iff.rfl

/-- [IDSD 7.5] Datos que pueden recopilarse de los usuarios al aplicar la ley. -/
inductive Dato where
  /-- Dato que permite localizar el dispositivo del usuario en el territorio. -/
  | localizacionDelDispositivo
  /-- Cualquier otro dato del usuario. -/
  | otro
  deriving Repr, DecidableEq

/-- [IDSD 7.5] Solo pueden recopilarse los datos que permitan la localización de los dispositivos. -/
def SePuedeRecopilar : Dato → Bool
  | .localizacionDelDispositivo => true
  | .otro => false

example : SePuedeRecopilar .localizacionDelDispositivo = true := by decide

theorem los_demas_datos_no_se_recopilan : SePuedeRecopilar .otro = false := by decide

/-! ## Operación sujeta (arts. 1 y 5) -/

/-- [IDSD 1] [IDSD 5] Prestación de un servicio digital con la localización que le corresponde y el
dato de si la efectúa un contribuyente del art. 8.

Interpretación: el modelo exige que la regla de localización aplicada corresponda al mismo servicio
que la prestación; el art. 7.2 fija una regla por servicio y no prevé ninguna para un servicio
distinto.
Caso: localizar una publicidad con la regla de la transmisión de datos —los datos generados por el
usuario— no está previsto en la ley y el modelo no la considera sujeta.
Fuente: [IDSD 7.2], que enumera las reglas de localización servicio por servicio. -/
structure Operacion where
  /-- [IDSD 5] Servicio digital prestado. -/
  prestacion : Prestacion := {}
  /-- [IDSD 7.2] Hechos de localización, que han de ser los del mismo servicio. -/
  localizacion : Localizacion := {}
  /-- [IDSD 5] La prestación la efectúa un contribuyente del impuesto (art. 8). -/
  porContribuyente : Bool := true
  deriving Repr

/-- [IDSD 1] [IDSD 5] Está sujeta la prestación de un servicio digital realizada en el territorio de
aplicación por un contribuyente, cuando no concurre un supuesto de no sujeción del art. 6. -/
def Operacion.Sujeta (o : Operacion) (c : Criterios := {}) : Prop :=
  o.prestacion.servicio = o.localizacion.servicio ∧
    o.porContribuyente = true ∧
      o.localizacion.RealizadaEnTerritorio ∧ o.prestacion.Sujeta c

instance (o : Operacion) (c : Criterios) : Decidable (o.Sujeta c) := by
  unfold Operacion.Sujeta
  infer_instance

/-- Operación de publicidad en línea localizada en España por un contribuyente. -/
def publicidadEnEspana : Operacion :=
  { prestacion := publicidadGravada
    localizacion := { servicio := .publicidad, momentoDeLaPublicidad := { ipEnTerritorio := true } } }

example : publicidadEnEspana.Sujeta := by decide

/-- Operación de publicidad en línea sin ningún usuario situado en el territorio. -/
def publicidadSinUsuariosEnEspana : Operacion :=
  { prestacion := publicidadGravada, localizacion := { servicio := .publicidad } }

/-- [IDSD 7.1] Si ningún usuario está situado en el territorio, la prestación no está sujeta. -/
example : ¬ publicidadSinUsuariosEnEspana.Sujeta := by decide

/-- [IDSD 5] Sin contribuyente que efectúe la prestación no hay sujeción. -/
example : ¬ ({ publicidadEnEspana with porContribuyente := false }).Sujeta := by decide

/-- [IDSD 7.2] La localización ha de ser la del servicio prestado: los hechos de la publicidad no
localizan una transmisión de datos. -/
example : ¬ ({ publicidadEnEspana with prestacion := transmisionGravada }).Sujeta := by decide
/-! ## Base imponible (art. 10) -/

/-- [IDSD 10.1] Ingresos de una prestación, con los impuestos que se excluyen de la base. -/
structure Ingresos where
  /-- Importe cobrado por la prestación. -/
  importe : Centimos := 0
  /-- Impuesto sobre el Valor Añadido. -/
  iva : Centimos := 0
  /-- Otros impuestos equivalentes. -/
  otrosImpuestosEquivalentes : Centimos := 0
  deriving Repr

/-- [IDSD 10.1] Base: el importe de los ingresos, excluidos el Impuesto sobre el Valor Añadido y
otros impuestos equivalentes. -/
def Ingresos.Netos (i : Ingresos) : Centimos :=
  i.importe - i.iva - i.otrosImpuestosEquivalentes

example : Ingresos.Netos { importe := euros 1210000, iva := euros 210000 } = euros 1000000 := by decide
example : Ingresos.Netos { importe := euros 1000000, otrosImpuestosEquivalentes := euros 50000 } =
  euros 950000 := by decide

/-- [IDSD 10.1] En las prestaciones entre entidades de un mismo grupo la base es su valor normal de
mercado, no el precio pactado. -/
def Ingresos.BaseEntreEntidadesDelGrupo (i : Ingresos) (valorNormalDeMercado : Centimos)
    (esIntragrupo : Bool := false) : Centimos :=
  if esIntragrupo then valorNormalDeMercado else i.Netos

example : Ingresos.BaseEntreEntidadesDelGrupo { importe := euros 1000 } (euros 3000) true = euros 3000 := by
  decide
example : Ingresos.BaseEntreEntidadesDelGrupo { importe := euros 1000 } (euros 3000) = euros 1000 := by
  decide

/-- [IDSD 10.2] Datos del reparto proporcional de la base imponible. -/
structure Reparto where
  /-- [IDSD 10.2.a] Veces que la publicidad aparece en dispositivos situados en el territorio. -/
  aparicionesEnTerritorio : Nat := 0
  /-- [IDSD 10.2.a] Veces totales que la publicidad aparece en cualquier dispositivo. -/
  aparicionesTotales : Nat := 0
  /-- [IDSD 10.2.b] Usuarios que intervienen en el servicio y están situados en el territorio. -/
  usuariosEnTerritorio : Nat := 0
  /-- [IDSD 10.2.b] Usuarios totales que intervienen en el servicio. -/
  usuariosTotales : Nat := 0
  /-- [IDSD 10.2.c] Usuarios que generaron los datos y están situados en el territorio. -/
  generadoresEnTerritorio : Nat := 0
  /-- [IDSD 10.2.c] Usuarios totales que generaron los datos. -/
  generadoresTotales : Nat := 0
  /-- [IDSD 10.2.b, párrafo 2] Ingresos derivados directamente de los usuarios cuyas cuentas se
  abrieron con un dispositivo situado en el territorio. -/
  ingresosDeCuentasAbiertasEnTerritorio : Centimos := 0
  /-- [IDSD 7.2.b] El servicio de intermediación facilita entregas subyacentes entre los usuarios. -/
  facilitaEntregasSubyacentes : Bool := false
  deriving Repr

/-- [IDSD 10.1] [IDSD 10.2] Datos de la base imponible de una prestación. -/
structure DatosBase where
  /-- [IDSD 10.1] Ingresos totales obtenidos, excluidos el Impuesto sobre el Valor Añadido y otros
  impuestos equivalentes. -/
  ingresosTotales : Centimos := 0
  /-- [IDSD 10.2] Reparto por apariciones y por usuarios. -/
  reparto : Reparto := {}
  deriving Repr

/-- [IDSD 10.2] Base imponible según el servicio: se aplica a los ingresos totales la proporción de
apariciones o de usuarios situados en el territorio, salvo en los demás servicios de intermediación,
en los que la base es el importe derivado de los usuarios cuyas cuentas se abrieron con un
dispositivo situado en el territorio, sea cual sea el momento de apertura. -/
def DatosBase.base (d : DatosBase) (s : ServicioDigital) : Centimos :=
  match s with
  | .publicidad => d.ingresosTotales * d.reparto.aparicionesEnTerritorio / d.reparto.aparicionesTotales
  | .intermediacion =>
    match d.reparto.facilitaEntregasSubyacentes with
    | true => d.ingresosTotales * d.reparto.usuariosEnTerritorio / d.reparto.usuariosTotales
    | false => d.reparto.ingresosDeCuentasAbiertasEnTerritorio
  | .transmisionDatos =>
    d.ingresosTotales * d.reparto.generadoresEnTerritorio / d.reparto.generadoresTotales

/-- Datos de base con ingresos de 1.000.000 €: la publicidad aparece tres de cada cuatro veces en el
territorio, uno de cada cinco usuarios está allí y dos de cada cuatro generadores de datos. -/
def datosDeBaseDeEjemplo : DatosBase :=
  { ingresosTotales := euros 1000000
    reparto :=
      { aparicionesEnTerritorio := 3
        aparicionesTotales := 4
        usuariosEnTerritorio := 1
        usuariosTotales := 5
        generadoresEnTerritorio := 2
        generadoresTotales := 4
        ingresosDeCuentasAbiertasEnTerritorio := euros 250000 } }

example : datosDeBaseDeEjemplo.base .publicidad = euros 750000 := by decide
example : datosDeBaseDeEjemplo.base .intermediacion = euros 250000 := by decide
example : datosDeBaseDeEjemplo.base .transmisionDatos = euros 500000 := by decide

/-- [IDSD 10.2.b] En los demás servicios de intermediación la base no es proporcional a los usuarios
presentes: es el importe derivado de los usuarios cuyas cuentas se abrieron en el territorio. -/
theorem la_intermediacion_sin_entregas_no_prorratea (d : DatosBase)
    (h : d.reparto.facilitaEntregasSubyacentes = false) :
    d.base .intermediacion = d.reparto.ingresosDeCuentasAbiertasEnTerritorio := by
  simp only [DatosBase.base, h]

/-- [IDSD 10.2] El reparto proporcional nunca supera los ingresos totales. -/
theorem proporcion_no_supera_los_ingresos (ingresos : Centimos) {enTerritorio total : Nat}
    (ht : 0 < total) (h : enTerritorio ≤ total) :
    ingresos * enTerritorio / total ≤ ingresos := by
  have h1 : ingresos * enTerritorio ≤ ingresos * total := Nat.mul_le_mul_left ingresos h
  have h2 : ingresos * enTerritorio / total ≤ ingresos * total / total := Nat.div_le_div_right h1
  have h3 : ingresos * total / total = ingresos := Nat.mul_div_cancel ingresos ht
  exact Nat.le_trans h2 (Nat.le_of_eq h3)

/-- [IDSD 10.2.a] La base de la publicidad no supera los ingresos totales. -/
theorem base_de_publicidad_no_supera_los_ingresos (d : DatosBase)
    (ht : 0 < d.reparto.aparicionesTotales)
    (h : d.reparto.aparicionesEnTerritorio ≤ d.reparto.aparicionesTotales) :
    d.base .publicidad ≤ d.ingresosTotales :=
  proporcion_no_supera_los_ingresos d.ingresosTotales ht h

/-- [IDSD 10.2.c] La base de la transmisión de datos no supera los ingresos totales. -/
theorem base_de_transmision_no_supera_los_ingresos (d : DatosBase)
    (ht : 0 < d.reparto.generadoresTotales)
    (h : d.reparto.generadoresEnTerritorio ≤ d.reparto.generadoresTotales) :
    d.base .transmisionDatos ≤ d.ingresosTotales :=
  proporcion_no_supera_los_ingresos d.ingresosTotales ht h

/-- [IDSD 10.2.a] Si la publicidad aparece siempre en dispositivos del territorio, la base es el
total de los ingresos. -/
theorem base_total_si_todas_las_apariciones_estan_en_el_territorio (d : DatosBase)
    (ht : 0 < d.reparto.aparicionesTotales)
    (h : d.reparto.aparicionesEnTerritorio = d.reparto.aparicionesTotales) :
    d.base .publicidad = d.ingresosTotales := by
  simp only [DatosBase.base]
  rw [h, Nat.mul_div_cancel _ ht]

/-- [IDSD 10.2.a] Sin apariciones en el territorio la base es cero. -/
theorem base_cero_si_ninguna_aparicion_esta_en_el_territorio (d : DatosBase)
    (h : d.reparto.aparicionesEnTerritorio = 0) : d.base .publicidad = 0 := by
  simp only [DatosBase.base]
  rw [h]
  simp

/-- [IDSD 10.3] Base fijada provisionalmente mientras no se conoce su importe, con regularización
posterior mediante la autoliquidación del periodo. -/
structure BaseProvisional where
  /-- El importe de la base es conocido en el periodo de liquidación. -/
  conocida : Bool := false
  /-- Importe fijado provisionalmente con criterios fundados. -/
  provisional : Centimos := 0
  /-- Importe definitivo una vez conocido. -/
  definitiva : Centimos := 0
  deriving Repr

/-- [IDSD 10.3] Mientras la base no se conoce se aplica la provisional; después, la definitiva. -/
def BaseProvisional.aplicable (b : BaseProvisional) : Centimos :=
  if b.conocida = true then b.definitiva else b.provisional

example : BaseProvisional.aplicable { conocida := true, provisional := euros 100, definitiva := euros 200 } =
  euros 200 := by decide
example : BaseProvisional.aplicable { provisional := euros 100, definitiva := euros 200 } = euros 100 := by
  decide

/-- [IDSD 10.3] La regularización debe hacerse como máximo en los cuatro años siguientes a la fecha
de devengo del impuesto correspondiente a la operación. -/
def RegularizacionEnPlazo (aniosTranscurridos : Nat) : Prop := aniosTranscurridos ≤ 4

instance (a : Nat) : Decidable (RegularizacionEnPlazo a) :=
  inferInstanceAs (Decidable (a ≤ 4))

example : RegularizacionEnPlazo 4 := by decide
example : ¬ RegularizacionEnPlazo 5 := by decide

theorem la_regularizacion_tiene_cuatro_anios (a : Nat) (h : RegularizacionEnPlazo a) : a ≤ 4 := h

/-- [IDSD 10.5] Métodos de determinación de la base imponible. -/
inductive Metodo where
  /-- Estimación directa. -/
  | estimacionDirecta
  /-- Estimación indirecta. -/
  | estimacionIndirecta
  deriving Repr, DecidableEq

/-- [IDSD 10.4] [IDSD 10.5] Determinación de la base del periodo. -/
structure Determinacion where
  /-- [IDSD 10.5] Método aplicado: la estimación directa, sin más excepciones que la indirecta. -/
  metodo : Metodo := .estimacionDirecta
  /-- [IDSD 10.4] La base imponible se determinó incorrectamente. -/
  incorrecta : Bool := false
  /-- [IDSD 10.4] Se ha rectificado conforme a la Ley 58/2003, General Tributaria, y su normativa de
  desarrollo. -/
  rectificadaConformeALaGeneral : Bool := false
  deriving Repr

/-- [IDSD 10.5] Método propio del impuesto: la estimación directa. -/
def MetodoPreferente : Metodo := .estimacionDirecta

example : MetodoPreferente = .estimacionDirecta := by decide

/-- [IDSD 10.4] La determinación es correcta si la base no era incorrecta o si, siéndolo, se ha
rectificado conforme a la Ley General Tributaria. -/
def Determinacion.Correcta (d : Determinacion) : Prop :=
  d.incorrecta = false ∨ d.rectificadaConformeALaGeneral = true

instance (d : Determinacion) : Decidable d.Correcta :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Determinacion.Correcta {} := by decide
example : ¬ Determinacion.Correcta { incorrecta := true } := by decide
example : Determinacion.Correcta { incorrecta := true, rectificadaConformeALaGeneral := true } := by decide

/-- [IDSD 10.4] Determinada incorrectamente la base, la única salida es rectificarla conforme a la
Ley General Tributaria. -/
theorem la_base_incorrecta_obliga_a_rectificar (d : Determinacion) (h : d.incorrecta = true) :
    d.Correcta ↔ d.rectificadaConformeALaGeneral = true := by
  simp [Determinacion.Correcta, h]
/-! ## Contribuyentes y umbrales (art. 8) -/

/-- [IDSD 8.1.a] Umbral de la cifra de negocios: 750.000.000 €. -/
def umbralDeCifraDeNegocios : Centimos := euros 750000000

/-- [IDSD 8.1.b] Umbral de los ingresos por servicios digitales en España: 3.000.000 €. -/
def umbralDeIngresosDigitales : Centimos := euros 3000000

/-- [IDSD 8.1] [IDSD 8.3] Magnitudes del año natural anterior que deciden la condición de
contribuyente, con los importes del grupo cuando la entidad forma parte de uno. -/
structure Magnitudes where
  /-- [IDSD 8.1.a] Importe neto de la cifra de negocios del año natural anterior. -/
  cifraDeNegocios : Centimos := 0
  /-- [IDSD 8.1.b] Ingresos por servicios digitales sujetos, aplicadas las reglas del art. 10, del
  año natural anterior. -/
  ingresosDigitales : Centimos := 0
  /-- [IDSD 4.3] [IDSD 8.3] La entidad forma parte de un grupo. -/
  enGrupo : Bool := false
  /-- [IDSD 8.3.a] Cifra de negocios del grupo en su conjunto. -/
  cifraDeNegociosDelGrupo : Centimos := 0
  /-- [IDSD 8.3.b] Ingresos digitales del grupo, sin eliminar los intragrupo. -/
  ingresosDigitalesDelGrupo : Centimos := 0
  deriving Repr

/-- [IDSD 8.3.a] La cifra de negocios que cuenta es la del grupo si la entidad forma parte de uno. -/
def Magnitudes.cifraComputable (m : Magnitudes) : Centimos :=
  match m.enGrupo with
  | true => m.cifraDeNegociosDelGrupo
  | false => m.cifraDeNegocios

/-- [IDSD 8.3.b] Los ingresos digitales que cuentan son los del grupo, sin eliminar los intragrupo. -/
def Magnitudes.ingresosComputables (m : Magnitudes) : Centimos :=
  match m.enGrupo with
  | true => m.ingresosDigitalesDelGrupo
  | false => m.ingresosDigitales

/-- [IDSD 8.1] Son contribuyentes quienes superan los dos umbrales: el de la cifra de negocios y el de
los ingresos digitales en España, ambos en sentido estricto. -/
def Magnitudes.SuperaUmbrales (m : Magnitudes) : Prop :=
  umbralDeCifraDeNegocios < m.cifraComputable ∧ umbralDeIngresosDigitales < m.ingresosComputables

instance (m : Magnitudes) : Decidable m.SuperaUmbrales :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 750000001, ingresosDigitales := euros 3000001 } := by decide

/-- [IDSD 8.1] Alcanzar exactamente 750.000.000 € de cifra de negocios no basta: el precepto exige
superarlos. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 750000000, ingresosDigitales := euros 3000001 }) := by decide

/-- [IDSD 8.1] Alcanzar exactamente 3.000.000 € de ingresos digitales tampoco basta. -/
example : ¬ (Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 750000001, ingresosDigitales := euros 3000000 }) := by decide

/-- [IDSD 8.3] Una entidad con cifra de negocios propia de 100.000.000 € es contribuyente si su grupo
supera los umbrales. -/
example : Magnitudes.SuperaUmbrales
    { cifraDeNegocios := euros 100000000
      ingresosDigitales := euros 1000000
      enGrupo := true
      cifraDeNegociosDelGrupo := euros 800000000
      ingresosDigitalesDelGrupo := euros 4000000 } := by decide

theorem el_primer_umbral_es_indispensable (m : Magnitudes) (h : m.SuperaUmbrales) :
    umbralDeCifraDeNegocios < m.cifraComputable := h.1

theorem el_segundo_umbral_es_indispensable (m : Magnitudes) (h : m.SuperaUmbrales) :
    umbralDeIngresosDigitales < m.ingresosComputables := h.2

/-- [IDSD 8.1] Alcanzar el umbral sin superarlo excluye la condición de contribuyente. -/
theorem alcanzar_el_umbral_no_basta (m : Magnitudes)
    (h : m.cifraComputable = umbralDeCifraDeNegocios) : ¬ m.SuperaUmbrales := by
  intro hs
  unfold Magnitudes.SuperaUmbrales at hs
  rw [h] at hs
  exact Nat.lt_irrefl _ hs.1

/-- [IDSD 8.3] En las entidades de un grupo cuentan los importes del grupo en su conjunto: basta con
que el grupo supere los dos umbrales aunque la entidad no llegue a ninguno. -/
theorem en_grupo_bastan_los_importes_del_grupo (m : Magnitudes) (h : m.enGrupo = true)
    (h1 : umbralDeCifraDeNegocios < m.cifraDeNegociosDelGrupo)
    (h2 : umbralDeIngresosDigitales < m.ingresosDigitalesDelGrupo) : m.SuperaUmbrales := by
  have hc : m.cifraComputable = m.cifraDeNegociosDelGrupo := by
    simp only [Magnitudes.cifraComputable, h]
  have hi : m.ingresosComputables = m.ingresosDigitalesDelGrupo := by
    simp only [Magnitudes.ingresosComputables, h]
  unfold Magnitudes.SuperaUmbrales
  rw [hc, hi]
  exact ⟨h1, h2⟩

/-- [IDSD 8.1, párrafo 2] Si en el año inmediato anterior se inició la actividad, los importes se
elevan al año.
Interpretación: el precepto no dice con qué factor se eleva ni cuántos días tiene el año a estos
efectos; se eleva multiplicando por los días del año y dividiendo por los días de actividad —de modo
que un año completo deja el importe intacto— y los días del año se reciben como parámetro (365 o 366)
en lugar de fijarlos.
Caso: 1.800.000 € de ingresos en 219 días se elevan a 3.000.000 € con 365 días del año —el umbral del
art. 8.1.b) no se supera— y a 3.008.219 € con 366, que sí lo supera.
Fuente: [IDSD 8.1, párrafo 2] y [IDSD DT], que solo dicen «se elevarán al año»; [IDSD 8.2] emplea
«año natural» para el tipo de cambio. -/
def elevarAlAnio (importe : Centimos) (diasDeActividad diasDelAnio : Nat) : Centimos :=
  importe * diasDelAnio / diasDeActividad

/-- [IDSD 8.1, párrafo 2] Con un año completo de actividad la elevación al año no altera el importe. -/
theorem elevar_al_anio_no_cambia_el_anio_completo (importe : Centimos) (diasDelAnio : Nat)
    (h : 0 < diasDelAnio) : elevarAlAnio importe diasDelAnio diasDelAnio = importe :=
  Nat.mul_div_cancel importe h

/-- [IDSD 8.1, párrafo 2] La elevación al año no disminuye el importe de una actividad más corta. -/
theorem elevar_al_anio_es_monotona {a b : Centimos} (diasDeActividad diasDelAnio : Nat)
    (h : a ≤ b) :
    elevarAlAnio a diasDeActividad diasDelAnio ≤ elevarAlAnio b diasDeActividad diasDelAnio := by
  unfold elevarAlAnio
  exact Nat.div_le_div_right (Nat.mul_le_mul_right diasDelAnio h)

/-- [IDSD 8.1, párrafo 2] Cinco meses de actividad —146 días de un año de 365— elevan 1.000.000 € a
2.500.000 €. -/
example : elevarAlAnio (euros 1000000) 146 365 = euros 2500000 := by decide

/-- [IDSD 8.1, párrafo 2] El año bisiesto cambia el importe: los mismos 146 días sobre 366 elevan
1.000.000 € a 2.506.849,31 €. -/
example : elevarAlAnio (euros 1000000) 146 366 = 250684931 := by decide

/-- [IDSD 8.2] Tipo de cambio publicado en el Diario Oficial de la Unión Europea. -/
structure TipoDeCambio where
  /-- Unidades de la moneda extranjera por euro. -/
  unidadesPorEuro : Nat := 1
  /-- Día del año natural al que corresponde la publicación. -/
  diaDelAnio : Nat := 0
  deriving Repr, DecidableEq

/-- [IDSD 8.2] El tipo aplicable es el del último Diario Oficial de la Unión Europea disponible en el
año natural de que se trate: ninguno de los publicados ese año puede ser posterior. -/
def TipoDeCambio.EsElUltimoDelAnio (t : TipoDeCambio) (publicaciones : List TipoDeCambio) : Prop :=
  publicaciones.all (fun p => decide (p.diaDelAnio ≤ t.diaDelAnio)) = true

instance (t : TipoDeCambio) (ps : List TipoDeCambio) : Decidable (t.EsElUltimoDelAnio ps) :=
  inferInstanceAs (Decidable (_ = true))

/-- [IDSD 8.2] Conversión a euros con el tipo aplicable. -/
def TipoDeCambio.aEuros (t : TipoDeCambio) (importeEnMoneda : Centimos) : Centimos :=
  importeEnMoneda / t.unidadesPorEuro

example : TipoDeCambio.aEuros { unidadesPorEuro := 2 } (euros 1000) = euros 500 := by decide
example : (⟨1, 300⟩ : TipoDeCambio).EsElUltimoDelAnio [⟨1, 100⟩, ⟨1, 300⟩] := by decide

/-- [IDSD 8.2] Un tipo de cambio anterior a otra publicación del año no es el aplicable. -/
example : ¬ (⟨1, 200⟩ : TipoDeCambio).EsElUltimoDelAnio [⟨1, 100⟩, ⟨1, 300⟩] := by decide

/-- [IDSD 8.3, párrafo 2] Una entidad de un grupo cuyos umbrales se superan es contribuyente si
realiza el hecho imponible, con independencia de sus propios ingresos digitales. -/
def EsContribuyenteDelGrupo (elGrupoSuperaLosUmbrales realizaElHechoImponible : Bool) : Prop :=
  elGrupoSuperaLosUmbrales = true ∧ realizaElHechoImponible = true

instance (a b : Bool) : Decidable (EsContribuyenteDelGrupo a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EsContribuyenteDelGrupo true true := by decide
example : ¬ EsContribuyenteDelGrupo true false := by decide
example : ¬ EsContribuyenteDelGrupo false true := by decide

/-! ## Devengo (art. 9) -/

/-- [IDSD 9] Operación gravada con su pago, si lo hay. -/
structure OperacionConPago where
  /-- La prestación se ha prestado, ejecutado o efectuado. -/
  prestada : Bool := false
  /-- Hay un pago anticipado anterior a la realización del hecho imponible. -/
  pagoAnticipado : Bool := false
  /-- El precio anticipado se ha cobrado, total o parcialmente. -/
  cobrado : Bool := false
  /-- Importes efectivamente percibidos. -/
  percibido : Centimos := 0
  deriving Repr

/-- [IDSD 9] El impuesto se devenga cuando la operación se presta, ejecuta o efectúa. -/
def OperacionConPago.HayDevengoPorLaPrestacion (o : OperacionConPago) : Prop := o.prestada = true

instance (o : OperacionConPago) : Decidable o.HayDevengoPorLaPrestacion :=
  inferInstanceAs (Decidable (o.prestada = true))

/-- [IDSD 9] En las operaciones con pagos anticipados anteriores al hecho imponible el impuesto se
devenga en el momento del cobro total o parcial del precio. -/
def OperacionConPago.HayDevengoAnticipado (o : OperacionConPago) : Prop :=
  o.pagoAnticipado = true ∧ o.cobrado = true

instance (o : OperacionConPago) : Decidable o.HayDevengoAnticipado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [IDSD 9] Hay devengo del impuesto por cualquiera de los dos hechos. -/
def OperacionConPago.HayDevengo (o : OperacionConPago) : Prop :=
  o.HayDevengoAnticipado ∨ o.HayDevengoPorLaPrestacion

instance (o : OperacionConPago) : Decidable o.HayDevengo :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [IDSD 9] Importe que se devenga con el cobro anticipado: solo los importes efectivamente
percibidos, que pueden ser una parte del precio. -/
def OperacionConPago.devengadoAnticipado (o : OperacionConPago) : Centimos :=
  if o.pagoAnticipado = true ∧ o.cobrado = true then o.percibido else 0

/-- [IDSD 9] Cobrado el anticipo, el impuesto ya está devengado aunque la prestación no se haya
realizado todavía. -/
theorem el_cobro_anticipado_adelanta_el_devengo (o : OperacionConPago)
    (h : o.pagoAnticipado = true) (hc : o.cobrado = true) (hp : o.prestada = false) :
    o.HayDevengo ∧ ¬ o.HayDevengoPorLaPrestacion := by
  refine ⟨Or.inl ⟨h, hc⟩, ?_⟩
  unfold OperacionConPago.HayDevengoPorLaPrestacion
  rw [hp]
  decide

/-- [IDSD 9] Pactado el pago anticipado pero no cobrado, no hay devengo anticipado. -/
theorem sin_cobro_no_hay_devengo_anticipado (o : OperacionConPago) (h : o.cobrado = false) :
    ¬ o.HayDevengoAnticipado := by
  intro hd
  unfold OperacionConPago.HayDevengoAnticipado at hd
  rw [h] at hd
  exact absurd hd.2 (by decide)

/-- [IDSD 9] Sin prestación ni cobro anticipado no hay devengo. -/
theorem sin_prestacion_ni_cobro_no_hay_devengo (o : OperacionConPago) (hp : o.prestada = false)
    (hc : o.cobrado = false) : ¬ o.HayDevengo := by
  intro hd
  unfold OperacionConPago.HayDevengo at hd
  rcases hd with hd | hd
  · unfold OperacionConPago.HayDevengoAnticipado at hd
    rw [hc] at hd
    exact absurd hd.2 (by decide)
  · unfold OperacionConPago.HayDevengoPorLaPrestacion at hd
    rw [hp] at hd
    exact absurd hd (by decide)

/-- [IDSD 9] Devengado el anticipo, la base de ese devengo son los importes efectivamente percibidos. -/
theorem el_devengo_anticipado_es_lo_percibido (o : OperacionConPago)
    (h : o.pagoAnticipado = true ∧ o.cobrado = true) :
    o.devengadoAnticipado = o.percibido := by
  unfold OperacionConPago.devengadoAnticipado
  exact ite_eq_left h

example : (OperacionConPago.devengadoAnticipado
    { pagoAnticipado := true, cobrado := true, percibido := euros 500 }) = euros 500 := by decide
example : (OperacionConPago.devengadoAnticipado
    { pagoAnticipado := true, percibido := euros 500 }) = 0 := by decide
/-! ## Tipo impositivo y cuota íntegra (arts. 11 y 12) -/

/-- La aplicación de un porcentaje en puntos básicos no disminuye al crecer el importe. -/
theorem aplicarPuntosBasicos_mono {a b : Centimos} (pb : PuntosBasicos) (h : a ≤ b) :
    aplicarPuntosBasicos a pb ≤ aplicarPuntosBasicos b pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- [IDSD 11] El impuesto se exige al tipo del 3 por ciento, en puntos básicos. -/
def tipoImpositivo : PuntosBasicos := 300

/-- [IDSD 12] La cuota íntegra es la cantidad resultante de aplicar a la base imponible el tipo
impositivo. -/
def cuotaIntegra (baseImponible : Centimos) : Centimos :=
  aplicarPuntosBasicos baseImponible tipoImpositivo

theorem el_tipo_es_el_tres_por_ciento : tipoImpositivo = 300 := rfl

theorem la_cuota_de_base_cero : cuotaIntegra 0 = 0 := aplicarPuntosBasicos_cero 300

/-- [IDSD 12] La cuota íntegra crece con la base imponible. -/
theorem la_cuota_integra_es_monotona {a b : Centimos} (h : a ≤ b) : cuotaIntegra a ≤ cuotaIntegra b :=
  aplicarPuntosBasicos_mono tipoImpositivo h

example : cuotaIntegra (euros 1000000) = euros 30000 := by decide
example : cuotaIntegra (euros 3000000) = euros 90000 := by decide

/-! ## Obligaciones formales y gestión del impuesto (arts. 13 y 14) -/

/-- [IDSD 13.1] Obligaciones formales de los contribuyentes, letras a) a h). -/
inductive Obligacion where
  /-- [IDSD 13.1.a] Declaraciones de comienzo, modificación y cese de la actividad. -/
  | comienzoModificacionYCese
  /-- [IDSD 13.1.b] Número de identificación fiscal. -/
  | numeroDeIdentificacionFiscal
  /-- [IDSD 13.1.c] Registros que se establezcan reglamentariamente. -/
  | registros
  /-- [IDSD 13.1.d] Información periódica o a requerimiento sobre sus servicios digitales. -/
  | informacionSobreLosServicios
  /-- [IDSD 13.1.e] Representante, para los contribuyentes no establecidos en la Unión Europea. -/
  | representante
  /-- [IDSD 13.1.f] Conservación de justificantes durante el plazo de prescripción. -/
  | conservacionDeJustificantes
  /-- [IDSD 13.1.g] Traducción de facturas, contratos y documentos acreditativos. -/
  | traduccion
  /-- [IDSD 13.1.h] Sistemas, mecanismos o acuerdos que permitan localizar los dispositivos. -/
  | localizacionDeLosDispositivos
  deriving Repr, DecidableEq

/-- [IDSD 13.1] [IDSD 13.2] Las ocho obligaciones nominadas del art. 13.1. El apartado 2 no cierra la
lista: la normativa tributaria puede establecer otras, que el módulo no enumera. -/
def obligacionesFormales : List Obligacion :=
  [.comienzoModificacionYCese, .numeroDeIdentificacionFiscal, .registros, .informacionSobreLosServicios, .representante, .conservacionDeJustificantes, .traduccion, .localizacionDeLosDispositivos]

/-- [IDSD 13.1] Cumplimiento de las obligaciones nominadas: están todas las de la lista. -/
def CumpleLasObligaciones (cumplidas : List Obligacion) : Bool :=
  obligacionesFormales.all (fun o => cumplidas.elem o)

theorem las_obligaciones_son_ocho : obligacionesFormales.length = 8 := by decide

example : CumpleLasObligaciones obligacionesFormales = true := by decide
example : ¬ (CumpleLasObligaciones [] = true) := by decide

/-- [IDSD 13.1.e] La obligación de nombrar representante solo alcanza a los contribuyentes no
establecidos en la Unión Europea. -/
def ExigeRepresentante (establecidoEnLaUnion : Bool) : Prop := establecidoEnLaUnion = false

instance (b : Bool) : Decidable (ExigeRepresentante b) :=
  inferInstanceAs (Decidable (b = false))

example : ExigeRepresentante false := by decide
example : ¬ ExigeRepresentante true := by decide

/-- [IDSD 13.1.h] [IDSD 15.2] La obligación de localizar los dispositivos es la única cuyo
incumplimiento la ley califica de infracción grave. -/
def Obligacion.EsLaDeLocalizacion : Obligacion → Bool
  | .localizacionDeLosDispositivos => true
  | _ => false

example : Obligacion.EsLaDeLocalizacion .localizacionDeLosDispositivos = true := by decide

/-- [IDSD 15.2] Solo el incumplimiento de la letra h) del art. 13.1 tipifica la infracción grave. -/
theorem solo_la_localizacion_es_infraccion_grave (o : Obligacion)
    (h : o ≠ .localizacionDeLosDispositivos) : Obligacion.EsLaDeLocalizacion o = false := by
  cases o <;> first | rfl | exact absurd rfl h

/-- [IDSD 14] Trimestres naturales del periodo de liquidación. -/
inductive Trimestre where
  | primero
  | segundo
  | tercero
  | cuarto
  deriving Repr, DecidableEq

/-- [IDSD 14] El periodo de liquidación coincide con el trimestre natural; la presentación de las
autoliquidaciones y el ingreso se rigen por la orden de la persona titular del Ministerio de Hacienda,
de modo que los plazos concretos son parámetro y el módulo no los fija. -/
def periodosDeLiquidacion : List Trimestre := [.primero, .segundo, .tercero, .cuarto]

theorem la_liquidacion_es_trimestral : periodosDeLiquidacion.length = 4 := by decide

/-- [IDSD 14] Cuatro periodos de liquidación al año, uno por trimestre natural. -/
example : periodosDeLiquidacion = [.primero, .segundo, .tercero, .cuarto] := by decide

/-! ## Infracciones y sanciones (art. 15) -/

/-- [IDSD 15.2] Multa de un año natural: el 0,5 por ciento del importe neto de la cifra de negocios
del año anterior, con un mínimo de 15.000 € y un máximo de 400.000 €. -/
def multaPorAnio (cifraDeNegocios : Centimos) : Centimos :=
  max (euros 15000) (min (aplicarPuntosBasicos cifraDeNegocios 50) (euros 400000))

/-- [IDSD 15.1] [IDSD 15.2] Sanción por el incumplimiento del art. 13.1.h): la suma de las multas de
los años naturales en los que se produjo, cada una calculada sobre el importe neto de la cifra de
negocios del año natural anterior a cada uno; sin años de incumplimiento no hay sanción. Las demás
infracciones se califican y sancionan conforme a la Ley 58/2003, sin perjuicio de este precepto.
Interpretación: el precepto sitúa el mínimo de 15.000 € y el máximo de 400.000 € «por cada año natural
en el que se haya producido el incumplimiento», de modo que acotan la multa de cada año —que se
suman— y no el total de los años, para el que no fija tope alguno.
Caso: dos años de incumplimiento con una cifra de negocios de 1.000.000.000 € dan dos multas de
400.000 € —800.000 € en total— y dos años con una cifra de 1.000.000 € dan dos multas de 15.000 €
—30.000 €—, porque el mínimo también es de cada año.
Fuente: [IDSD 15.2], párrafo 2, donde «por cada año natural en el que se haya producido el
incumplimiento» acompaña a la multa entera, mínimo y máximo incluidos. -/
def sancion (cifrasDeNegociosDeLosAniosDeIncumplimiento : List Centimos) : Centimos :=
  (cifrasDeNegociosDeLosAniosDeIncumplimiento.map multaPorAnio).sum

/-- [IDSD 15.2] Sanción cuando el importe neto de la cifra de negocios del año natural anterior es el
mismo en todos los años de incumplimiento: la multa anual por el número de años. -/
def sancionConCifraConstante (cifraDeNegocios : Centimos) (aniosDeIncumplimiento : Nat) : Centimos :=
  aniosDeIncumplimiento * multaPorAnio cifraDeNegocios

theorem sancion_sin_anios : sancion [] = 0 := by
  simp [sancion]

/-- [IDSD 15.2] Con la misma cifra de negocios cada año la sanción es la multa anual multiplicada por
el número de años de incumplimiento. -/
theorem sancion_con_cifra_constante (cifraDeNegocios : Centimos) (aniosDeIncumplimiento : Nat) :
    sancion (List.replicate aniosDeIncumplimiento cifraDeNegocios) =
      sancionConCifraConstante cifraDeNegocios aniosDeIncumplimiento := by
  unfold sancion sancionConCifraConstante
  induction aniosDeIncumplimiento with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.map_cons, List.sum_cons, ih, Nat.succ_mul, Nat.add_comm]

/-- [IDSD 15.2] Si el 0,5 por ciento supera el máximo, la multa es el máximo. -/
theorem multa_es_el_maximo (cifraDeNegocios : Centimos)
    (h : euros 400000 ≤ aplicarPuntosBasicos cifraDeNegocios 50) :
    multaPorAnio cifraDeNegocios = euros 400000 := by
  unfold multaPorAnio
  rw [Nat.min_eq_right h]
  exact Nat.max_eq_right (by decide)

/-- [IDSD 8.1.a] [IDSD 15.2] Con una cifra de negocios superior a 750.000.000 € —lo que el art. 8.1.a)
exige a todo contribuyente— el 0,5 por ciento supera siempre el máximo de 400.000 €. -/
theorem el_medio_por_ciento_supera_el_maximo {cifraDeNegocios : Centimos}
    (h : euros 750000000 < cifraDeNegocios) :
    euros 400000 ≤ aplicarPuntosBasicos cifraDeNegocios 50 := by
  have h1 : euros 750000000 ≤ cifraDeNegocios := Nat.le_of_lt h
  have h2 : aplicarPuntosBasicos (euros 750000000) 50 ≤ aplicarPuntosBasicos cifraDeNegocios 50 :=
    aplicarPuntosBasicos_mono 50 h1
  have h3 : aplicarPuntosBasicos (euros 750000000) 50 = euros 3750000 := by decide
  have h4 : euros 400000 ≤ euros 3750000 := by decide
  rw [h3] at h2
  exact Nat.le_trans h4 h2

/-- [IDSD 15.2] Cuando el 0,5 por ciento de la cifra de negocios supera el máximo, cada año de
incumplimiento aporta los 400.000 € del máximo. -/
theorem sancion_de_cada_anio_es_el_maximo (cifraDeNegocios : Centimos) (anios : Nat)
    (h : euros 400000 ≤ aplicarPuntosBasicos cifraDeNegocios 50) :
    sancion (List.replicate anios cifraDeNegocios) = anios * euros 400000 := by
  rw [sancion_con_cifra_constante]
  unfold sancionConCifraConstante
  rw [multa_es_el_maximo cifraDeNegocios h]

/-- [IDSD 15.2] Para cualquier contribuyente del impuesto la multa de cada año es siempre la máxima: el
0,5 por ciento de una cifra de negocios superior a 750.000.000 € supera los 400.000 €. -/
theorem sancion_es_el_maximo_para_todo_contribuyente (m : Magnitudes) (h : m.SuperaUmbrales)
    (anios : Nat) : sancion (List.replicate anios m.cifraComputable) = anios * euros 400000 :=
  sancion_de_cada_anio_es_el_maximo m.cifraComputable anios
    (el_medio_por_ciento_supera_el_maximo h.1)

example : sancion [euros 1000000000] = euros 400000 := by decide
example : sancion [euros 1000000000, euros 1000000000] = euros 800000 := by decide

/-- [IDSD 15.2] El mínimo también es de cada año: dos años por debajo del 0,5 por ciento suman dos
veces los 15.000 €. -/
example : sancion [euros 1000000, euros 1000000] = euros 30000 := by decide

/-- [IDSD 15.2] Cada año se calcula sobre su propia cifra de negocios del año natural anterior. -/
example : sancion [euros 1000000, euros 10000000] = euros 65000 := by decide

/-- [IDSD 15.2] Sin años de incumplimiento no hay sanción. -/
example : sancion [] = 0 := by decide

/-- [IDSD 15.2] Por debajo del mínimo del 0,5 por ciento, la multa del año es el mínimo. -/
example : sancion [euros 1000000] = euros 15000 := by decide

/-- [IDSD 15.3] Reducción de la sanción conforme al artículo 188.3 de la Ley 58/2003, General
Tributaria: el porcentaje no lo fija esta ley y se recibe como parámetro. -/
def sancionConReduccion (cifrasDeNegociosDeLosAniosDeIncumplimiento : List Centimos)
    (reduccion : PuntosBasicos) : Centimos :=
  sancion cifrasDeNegociosDeLosAniosDeIncumplimiento -
    aplicarPuntosBasicos (sancion cifrasDeNegociosDeLosAniosDeIncumplimiento) reduccion

/-- [IDSD 15.3] La reducción nunca aumenta la sanción. -/
theorem la_reduccion_no_aumenta_la_sancion (cifrasDeNegocios : List Centimos)
    (reduccion : PuntosBasicos) :
    sancionConReduccion cifrasDeNegocios reduccion ≤ sancion cifrasDeNegocios :=
  Nat.sub_le _ _

example : sancionConReduccion [euros 1000000] 2500 = euros 11250 := by decide

/-! ## Orden jurisdiccional (art. 16) -/

/-- [IDSD 16] Vías de impugnación de las controversias entre la Administración tributaria y los
contribuyentes. -/
inductive ViaDeImpugnacion where
  /-- Vía económico-administrativa. -/
  | economicoAdministrativa
  /-- Jurisdicción contencioso-administrativa. -/
  | contenciosoAdministrativa
  deriving Repr, DecidableEq

/-- [IDSD 16] La jurisdicción contencioso-administrativa es la única competente, previo agotamiento de
la vía económico-administrativa: sin agotarla no está disponible. -/
def ViaDisponible (agotadas : List ViaDeImpugnacion) : ViaDeImpugnacion → Bool
  | .economicoAdministrativa => true
  | .contenciosoAdministrativa => agotadas.elem .economicoAdministrativa

example : ViaDisponible [] .economicoAdministrativa = true := by decide
example : ViaDisponible [] .contenciosoAdministrativa = false := by decide

/-- [IDSD 16] Sin agotar la vía económico-administrativa no se abre la contencioso-administrativa. -/
theorem sin_agotar_la_via_previa_no_cabe_la_jurisdiccional :
    ViaDisponible [] .contenciosoAdministrativa = false := by decide

/-- [IDSD 16] Agotada la vía económico-administrativa, se abre la contencioso-administrativa. -/
theorem agotada_la_via_previa_cabe_la_jurisdiccional :
    ViaDisponible [.economicoAdministrativa] .contenciosoAdministrativa = true := by decide

/-! ## Disposiciones del IDSD -/

/-- [IDSD DF3] La Ley de Presupuestos Generales del Estado podrá modificar los umbrales cuantitativos
que determinan la condición de contribuyente, el tipo impositivo, las normas precisas para cumplir las
obligaciones del Derecho de la Unión Europea y los supuestos de no sujeción. -/
def ModificablePorLaLPGE : ConceptoDelTributo → Bool
  | .umbralesCuantitativos | .tipoImpositivo | .normasDeDerechoComunitario | .supuestosDeNoSujecion =>
    true
  | _ => false

example : ModificablePorLaLPGE .tipoImpositivo = true := by decide

/-- [IDSD DF3] La Ley de Presupuestos no puede modificar la base imponible ni el devengo: no figuran en
la lista del precepto. -/
theorem la_lpg_no_puede_tocar_la_base_ni_el_devengo :
    ModificablePorLaLPGE .baseImponible = false ∧ ModificablePorLaLPGE .devengo = false := by
  decide

/-- [IDSD DF4] Durante 2020, la presentación de las autoliquidaciones del segundo y tercer trimestre y
el ingreso no se exigirán antes del 20 de diciembre. -/
def PuedeExigirseAntesDel20DeDiciembre : Trimestre → Bool
  | .segundo | .tercero => false
  | .primero | .cuarto => true

example : PuedeExigirseAntesDel20DeDiciembre .tercero = false := by decide

/-- [IDSD DF4] El segundo y el tercer trimestre de 2020 no se exigen antes del 20 de diciembre; el
primero y el cuarto sí. -/
theorem el_segundo_y_el_tercer_trimestre_de_2020_se_retrasan :
    [Trimestre.segundo, .tercero].all (fun t => PuedeExigirseAntesDel20DeDiciembre t == false) = true ∧
      [Trimestre.primero, .cuarto].all PuedeExigirseAntesDel20DeDiciembre = true := by
  decide

/-- [IDSD DT] Durante el periodo que va de la entrada en vigor al 31 de diciembre siguiente, el umbral
del art. 8.1.b) se determina con los ingresos obtenidos desde la entrada en vigor hasta el final del
plazo de liquidación, elevados al año. -/
def ingresosDelPrimerPeriodo (ingresosDesdeLaEntradaEnVigor : Centimos)
    (diasDelPeriodo diasDelAnio : Nat) : Centimos :=
  elevarAlAnio ingresosDesdeLaEntradaEnVigor diasDelPeriodo diasDelAnio

/-- [IDSD DT] Con el periodo completo la elevación al año no altera el importe. -/
theorem el_primer_periodo_completo_no_se_eleva (importe : Centimos) :
    ingresosDelPrimerPeriodo importe 365 365 = importe :=
  elevar_al_anio_no_cambia_el_anio_completo importe 365 (by decide)

/-- [IDSD DT] Un periodo de 146 días de actividad eleva 1.000.000 € de ingresos a 2.500.000 €, que
todavía no alcanza el umbral de 3.000.000 € del art. 8.1.b). -/
example : ingresosDelPrimerPeriodo (euros 1000000) 146 365 = euros 2500000 := by decide

/-- [IDSD DT] [IDSD 8.1.b] Con 219 días de actividad, 1.800.000 € de ingresos se elevan exactamente a
3.000.000 €, que no basta: el umbral exige superar esa cifra. -/
example : ¬ (umbralDeIngresosDigitales < ingresosDelPrimerPeriodo (euros 1800000) 219 365) := by decide

/-- [IDSD DT] [IDSD 8.1.b] Los mismos 219 días sobre un año de 366 elevan esos 1.800.000 € a
3.008.219 €, que sí superan el umbral: la condición de contribuyente depende de los días del año que
se tomen. -/
example : umbralDeIngresosDigitales < ingresosDelPrimerPeriodo (euros 1800000) 219 366 := by decide

/-! # Impuesto sobre las Transacciones Financieras (Ley 5/2020) -/

namespace ITF

/-! ## Hecho imponible (arts. 1 y 2) -/

/-- [ITF 2.1, párrafo 2] Modos de ejecución de la adquisición: la sujeción no depende de ellos. -/
inductive CentroDeEjecucion where
  /-- Centro de negociación en el sentido del art. 4.1.24 de la Directiva 2014/65/UE. -/
  | centroDeNegociacion
  /-- Cualquier otro mercado o sistema de contratación. -/
  | otroMercadoOSistemaDeContratacion
  /-- Internalizador sistemático. -/
  | internalizadorSistematico
  /-- Acuerdo directo entre los contratantes. -/
  | acuerdoDirecto
  deriving Repr, DecidableEq

/-- [ITF 2.2.b] Origen de la adquisición: no altera la sujeción; solo la base imponible (art. 5.2). -/
inductive OrigenDeLaAdquisicion where
  /-- Compraventa de los valores. -/
  | compraventa
  /-- Ejecución o liquidación de obligaciones o bonos convertibles o canjeables. -/
  | obligacionesConvertiblesOCanjeables
  /-- Ejecución o liquidación de instrumentos financieros derivados. -/
  | instrumentosFinancierosDerivados
  /-- Ejecución o liquidación de cualquier instrumento financiero. -/
  | otroInstrumentoFinanciero
  /-- Contratos financieros del art. 2.1, párrafo 4.º, de la Orden EHA/3537/2005. -/
  | contratoFinanciero
  deriving Repr, DecidableEq

/-- [ITF 2.1.b] Capitalización bursátil mínima: 1.000 millones de euros a 1 de diciembre del año
anterior a la adquisición. -/
def umbralDeCapitalizacion : Centimos := euros 1000000000

/-- [ITF 2.1] Adquisición de acciones representativas del capital social de una sociedad española. -/
structure Adquisicion where
  /-- [ITF 2.1] La adquisición es a título oneroso. -/
  onerosa : Bool := false
  /-- [ITF 2.1] Las acciones son representativas del capital social de una sociedad de nacionalidad
  española (art. 92 del texto refundido de la Ley de Sociedades de Capital). -/
  sociedadEspaniola : Bool := false
  /-- [ITF 2.1.a] Las acciones están admitidas a negociación en un mercado regulado o equivalente. -/
  admitidaANegociacionEnMercadoRegulado : Bool := false
  /-- [ITF 2.1.b] Valor de capitalización bursátil de la sociedad a 1 de diciembre del año anterior a
  la adquisición. -/
  capitalizacion : Centimos := 0
  /-- [ITF 2.1, párrafo 2] Lugar o modo de ejecución: irrelevante para la sujeción. -/
  ejecucion : CentroDeEjecucion := .centroDeNegociacion
  /-- [ITF 2.2.b] Origen de la adquisición: irrelevante para la sujeción. -/
  origen : OrigenDeLaAdquisicion := .compraventa
  /-- [ITF 1.2] La adquisición se efectúa fuera de España: irrelevante para la sujeción. -/
  efectuadaFueraDeEspana : Bool := false
  /-- [ITF 1.2] Quien interviene en la operación no es residente ni está establecido en España:
  irrelevante para la sujeción. -/
  intervinienteNoEstablecidoEnEspana : Bool := false
  deriving Repr

/-- [ITF 1.1] [ITF 2.1] Están sujetas las adquisiciones a título oneroso de acciones de sociedades
españolas admitidas a negociación cuya capitalización supere los 1.000 millones de euros. -/
def Adquisicion.Sujeta (a : Adquisicion) : Prop :=
  a.onerosa = true ∧ a.sociedadEspaniola = true ∧ a.admitidaANegociacionEnMercadoRegulado = true ∧
    umbralDeCapitalizacion < a.capitalizacion

instance (a : Adquisicion) : Decidable a.Sujeta :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una adquisición onerosa de acciones de una sociedad española cotizada con 1.200 millones de
capitalización. -/
def adquisicionSujeta : Adquisicion :=
  { onerosa := true
    sociedadEspaniola := true
    admitidaANegociacionEnMercadoRegulado := true
    capitalizacion := euros 1200000000 }

example : adquisicionSujeta.Sujeta := by decide

/-- [ITF 2.1.b] Exactamente 1.000 millones de capitalización no llega: el precepto exige superarlos. -/
example : ¬ (Adquisicion.Sujeta { adquisicionSujeta with capitalizacion := euros 1000000000 }) := by
  decide

/-- [ITF 2.1.a] Sin cotización en mercado regulado no hay sujeción, aunque la capitalización sea
enorme. -/
example : ¬ (Adquisicion.Sujeta
    { adquisicionSujeta with admitidaANegociacionEnMercadoRegulado := false }) := by decide

/-- [ITF 2.1] Sin precio —adquisición a título gratuito— no hay sujeción. -/
example : ¬ (Adquisicion.Sujeta { adquisicionSujeta with onerosa := false }) := by decide

/-- [ITF 2.1] Las acciones de una sociedad no española no están sujetas. -/
example : ¬ (Adquisicion.Sujeta { adquisicionSujeta with sociedadEspaniola := false }) := by decide

/-- [ITF 2.1, párrafo 2] La sujeción no depende de que la operación se ejecute en un centro de
negociación, en otro mercado o sistema, a través de un internalizador sistemático o por acuerdo
directo entre los contratantes. -/
theorem la_ejecucion_no_cambia_la_sujecion (a : Adquisicion) (c : CentroDeEjecucion) :
    (Adquisicion.Sujeta { a with ejecucion := c } ↔ a.Sujeta) :=
  Iff.rfl

/-- [ITF 2.2.b] Las adquisiciones que derivan de la ejecución o liquidación de convertibles,
derivados, otros instrumentos financieros o contratos financieros están sujetas igual que las
compraventas: el origen solo cambia la base imponible (art. 5.2). -/
theorem el_origen_no_cambia_la_sujecion (a : Adquisicion) (o : OrigenDeLaAdquisicion) :
    (Adquisicion.Sujeta { a with origen := o } ↔ a.Sujeta) :=
  Iff.rfl

/-- [ITF 1.2] El impuesto se aplica con independencia del lugar donde se efectúe la adquisición. -/
theorem el_lugar_no_cambia_la_sujecion (a : Adquisicion) :
    (Adquisicion.Sujeta { a with efectuadaFueraDeEspana := true } ↔ a.Sujeta) :=
  Iff.rfl

/-- [ITF 1.2] El impuesto se aplica cualquiera que sea la residencia o el lugar de establecimiento de
las personas o entidades que intervengan en la operación. -/
theorem la_residencia_no_cambia_la_sujecion (a : Adquisicion) :
    (Adquisicion.Sujeta { a with intervinienteNoEstablecidoEnEspana := true } ↔ a.Sujeta) :=
  Iff.rfl

/-- [ITF 2.2.a] Adquisición onerosa de certificados de depósito representativos de las acciones. -/
structure CertificadoDeDeposito where
  /-- Los certificados representan acciones sujetas al impuesto, cualquiera que sea el lugar de
  establecimiento de la entidad emisora. -/
  representaAccionesSujetas : Bool := false
  /-- La adquisición del certificado se hace a cambio de la entrega de las acciones que representa. -/
  aCambioDeLasAcciones : Bool := false
  /-- La operación cancela los certificados mediante entrega de las acciones que representan. -/
  cancelacionConEntregaDeLasAcciones : Bool := false
  deriving Repr, DecidableEq

/-- [ITF 2.2.a] Está sujeta la adquisición del certificado representativo, salvo que sea a cambio de
las acciones representadas o una cancelación con entrega de esas acciones. -/
def CertificadoDeDeposito.Sujeta (c : CertificadoDeDeposito) : Prop :=
  c.representaAccionesSujetas = true ∧ c.aCambioDeLasAcciones = false ∧
    c.cancelacionConEntregaDeLasAcciones = false

instance (c : CertificadoDeDeposito) : Decidable c.Sujeta :=
  inferInstanceAs (Decidable (_ ∧ _))

example : CertificadoDeDeposito.Sujeta { representaAccionesSujetas := true } := by decide
example : ¬ (CertificadoDeDeposito.Sujeta
    { representaAccionesSujetas := true, aCambioDeLasAcciones := true }) := by decide
example : ¬ (CertificadoDeDeposito.Sujeta
    { representaAccionesSujetas := true, cancelacionConEntregaDeLasAcciones := true }) := by decide

/-- [ITF 2.2.a, párrafo 2] No están sujetas las adquisiciones de acciones realizadas con la exclusiva
finalidad de emitir los certificados de depósito. -/
def SujetaLaAccionParaEmitirCertificados (soloParaEmitirLosCertificados : Bool) : Prop :=
  soloParaEmitirLosCertificados = false

instance (b : Bool) : Decidable (SujetaLaAccionParaEmitirCertificados b) :=
  inferInstanceAs (Decidable (b = false))

example : SujetaLaAccionParaEmitirCertificados false := by decide
example : ¬ SujetaLaAccionParaEmitirCertificados true := by decide

/-- [ITF 2.3] La relación de sociedades con capitalización superior a 1.000 millones de euros a 1 de
diciembre se publica antes del 31 de diciembre del mismo año en la Sede electrónica de la Agencia
Estatal de Administración Tributaria. -/
def PublicacionEnPlazo (diaDeDiciembre : Nat) : Prop := diaDeDiciembre < 31

instance (d : Nat) : Decidable (PublicacionEnPlazo d) :=
  inferInstanceAs (Decidable (d < 31))

example : PublicacionEnPlazo 30 := by decide
example : ¬ PublicacionEnPlazo 31 := by decide

/-! ## Exenciones (art. 3) -/

/-- [ITF 3.1] Exenciones del apartado 1 del art. 3, letras a) a m). -/
inductive Exencion where
  /-- [ITF 3.1.a] Adquisiciones derivadas de la emisión de acciones y de certificados de depósito
  representativos de acciones emitidas exclusivamente para crear esos valores. -/
  | emisionDeAcciones
  /-- [ITF 3.1.b] Adquisiciones derivadas de una oferta pública de venta en su colocación inicial. -/
  | ofertaPublicaDeVenta
  /-- [ITF 3.1.c] Adquisiciones instrumentales de los colocadores y aseguradores. -/
  | colocadoresYAseguradores
  /-- [ITF 3.1.d] Adquisiciones de estabilización de precios en una admisión a bolsa. -/
  | estabilizacionDePrecios
  /-- [ITF 3.1.e] Adquisiciones de una entidad de contrapartida central o de un depositario central de
  valores en el ejercicio de sus funciones de compensación, liquidación y registro. -/
  | entidadDeContrapartidaYDepositario
  /-- [ITF 3.1.f] Adquisiciones del proveedor de liquidez por cuenta del emisor. -/
  | proveedorDeLiquidez
  /-- [ITF 3.1.g] Adquisiciones realizadas en el marco de las actividades de creación de mercado. -/
  | creacionDeMercado
  /-- [ITF 3.1.h] Adquisiciones entre entidades del mismo grupo (art. 42 del Código de Comercio). -/
  | intragrupo
  /-- [ITF 3.1.i] Adquisiciones del régimen especial de fusiones, escisiones, aportaciones de activos
  y canje de valores, y de fusión o escisión de instituciones de inversión colectiva. -/
  | reestructuracionEmpresarial
  /-- [ITF 3.1.j] Operaciones de financiación de valores y de colateral con cambio de titularidad. -/
  | financiacionDeValores
  /-- [ITF 3.1.k] Adquisiciones derivadas de medidas de resolución. -/
  | medidasDeResolucion
  /-- [ITF 3.1.l] Adquisiciones de acciones propias en un programa de recompra con alguno de los tres
  objetivos del precepto. -/
  | recompraDeAccionesPropias
  /-- [ITF 3.1.m] Adquisiciones de fondos de pensiones de empleo y mutualidades o entidades de
  previsión social voluntaria sin ánimo de lucro. -/
  | fondosDePensionesYPrevisionSocial
  deriving Repr, DecidableEq

/-- [ITF 3.1] Las trece exenciones del art. 3.1. -/
def exenciones : List Exencion :=
  [.emisionDeAcciones, .ofertaPublicaDeVenta, .colocadoresYAseguradores, .estabilizacionDePrecios, .entidadDeContrapartidaYDepositario, .proveedorDeLiquidez, .creacionDeMercado, .intragrupo, .reestructuracionEmpresarial, .financiacionDeValores, .medidasDeResolucion, .recompraDeAccionesPropias, .fondosDePensionesYPrevisionSocial]

theorem las_exenciones_son_trece : exenciones.length = 13 := by decide

/-- [ITF 3.2] Exenciones que exigen que el adquirente comunique al sujeto pasivo que concurren los
supuestos de hecho, con la identificación que el apartado 2 detalla en sus letras a) a i). -/
def ExigeComunicacion : Exencion → Bool
  | .emisionDeAcciones | .ofertaPublicaDeVenta | .colocadoresYAseguradores => true
  | .entidadDeContrapartidaYDepositario => true
  | .proveedorDeLiquidez => true
  | .intragrupo => true
  | .reestructuracionEmpresarial => true
  | .financiacionDeValores => true
  | .medidasDeResolucion => true
  | .recompraDeAccionesPropias => true
  | .fondosDePensionesYPrevisionSocial => true
  | .estabilizacionDePrecios | .creacionDeMercado => false

/-- [ITF 3.2] Exenciones que exigen comunicación del adquirente. -/
def exencionesConComunicacion : List Exencion := exenciones.filter ExigeComunicacion

theorem once_exenciones_exigen_comunicacion : exencionesConComunicacion.length = 11 := by decide

/-- [ITF 3.2] La exención de la letra d) del apartado 1 no figura en la lista de comunicaciones del
apartado 2. -/
theorem la_estabilizacion_no_exige_comunicacion :
    ExigeComunicacion .estabilizacionDePrecios = false := by decide

/-- [ITF 3.2] La creación de mercado tampoco exige comunicación del adquirente. -/
theorem la_creacion_de_mercado_no_exige_comunicacion :
    ExigeComunicacion .creacionDeMercado = false := by decide

/-- [ITF 3.2.a] La emisión, la oferta pública de venta y la actuación de colocadores y aseguradores
exigen identificar la emisión o la oferta. -/
theorem la_emision_exige_comunicacion : ExigeComunicacion .emisionDeAcciones = true := by decide

/-- [ITF 3.1.l] Objetivos que puede perseguir el programa de recompra. -/
inductive ObjetivoDeLaRecompra where
  /-- Reducción del capital del emisor. -/
  | reduccionDelCapitalDelEmisor
  /-- Cumplimiento de las obligaciones inherentes a los instrumentos financieros de deuda convertibles
  en acciones. -/
  | obligacionesDeConvertiblesEnAcciones
  /-- Cumplimiento de las obligaciones de los programas de opciones de acciones u otras asignaciones de
  acciones para empleados o administradores. -/
  | opcionesDeAccionesParaEmpleadosYAdministradores
  deriving Repr, DecidableEq

/-- [ITF 3.1.l] Programa de recompra de acciones propias o de la sociedad dominante. -/
structure ProgramaDeRecompra where
  /-- El programa tiene como único propósito alguno de los tres objetivos del precepto. -/
  unicoPropositoAlgunoDeLosTres : Bool := false
  /-- Objetivos del programa. -/
  objetivos : List ObjetivoDeLaRecompra := []
  deriving Repr

/-- [ITF 3.1.l] La recompra está exenta si su único propósito es alguno de los tres objetivos. -/
def ProgramaDeRecompra.Exento (p : ProgramaDeRecompra) : Prop :=
  p.unicoPropositoAlgunoDeLosTres = true ∧ p.objetivos.isEmpty = false

instance (p : ProgramaDeRecompra) : Decidable p.Exento :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ProgramaDeRecompra.Exento
    { unicoPropositoAlgunoDeLosTres := true, objetivos := [.reduccionDelCapitalDelEmisor] } := by
  decide
example : ¬ (ProgramaDeRecompra.Exento { objetivos := [.reduccionDelCapitalDelEmisor] }) := by decide

/-- [ITF 3.1.l] Un programa sin objetivos de los tres del precepto no está exento. -/
example : ¬ (ProgramaDeRecompra.Exento { unicoPropositoAlgunoDeLosTres := true }) := by decide

/-- [ITF 3.2] [ITF 5.2] Comunicación del adquirente al sujeto pasivo para aplicar una exención o una
regla especial de la base imponible. -/
structure ComunicacionDeExencion where
  /-- Exención que se invoca. -/
  exencion : Exencion := .emisionDeAcciones
  /-- Se identifica la emisión, la oferta, la entidad, el grupo, la autorización, el acuerdo, el programa
  o el fondo, según la exención. -/
  identificacion : Bool := false
  /-- El identificador de entidad jurídica (LEI) es exigible para esa identificación. -/
  leiExigible : Bool := false
  /-- Se ha comunicado el identificador de entidad jurídica. -/
  leiComunicado : Bool := false
  /-- El sujeto pasivo y el adquirente conservan los justificantes a disposición de la Administración. -/
  justificantesConservados : Bool := false
  deriving Repr

/-- [ITF 3.2] La comunicación permite aplicar la exención si identifica el supuesto, aporta el
identificador de entidad jurídica cuando sea exigible y se conservan los justificantes. -/
def ComunicacionDeExencion.Suficiente (c : ComunicacionDeExencion) : Prop :=
  c.identificacion = true ∧ (c.leiExigible = false ∨ c.leiComunicado = true) ∧
    c.justificantesConservados = true

instance (c : ComunicacionDeExencion) : Decidable c.Suficiente :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ComunicacionDeExencion.Suficiente
    { identificacion := true, justificantesConservados := true } := by decide

/-- [ITF 3.2] Exigible el identificador de entidad jurídica, sin comunicarlo la exención no se aplica. -/
example : ¬ (ComunicacionDeExencion.Suficiente
    { identificacion := true, leiExigible := true, justificantesConservados := true }) := by decide

/-- [ITF 3.2] Sin identificación del supuesto tampoco basta con aportar el identificador. -/
example : ¬ (ComunicacionDeExencion.Suficiente
    { leiExigible := true, leiComunicado := true, justificantesConservados := true }) := by decide

/-! ## Devengo (art. 4) -/

/-- [ITF 4] Registro en el que se practica la anotación de los valores. -/
inductive Registro where
  /-- Cuenta o registro de una entidad que presta el servicio de custodia. -/
  | cuentaEnEntidadQuePrestaCustodia
  /-- Sistema de un depositario central de valores, o los registros de sus entidades participantes. -/
  | sistemaDeUnDepositarioCentralDeValores
  deriving Repr, DecidableEq

/-- [ITF 4] Anotación registral de los valores a favor del adquirente. -/
structure Anotacion where
  /-- La anotación se practica a favor del adquirente. -/
  aFavorDelAdquirente : Bool := false
  /-- Deriva de la liquidación de la operación o del instrumento financiero que origina la
  adquisición. -/
  derivaDeLaLiquidacion : Bool := false
  /-- Registro en el que se practica la anotación. -/
  registro : Registro := .cuentaEnEntidadQuePrestaCustodia
  deriving Repr

/-- [ITF 4] El impuesto se devenga en el momento de la anotación registral a favor del adquirente
derivada de la liquidación de la operación o del instrumento financiero. -/
def Anotacion.HayDevengo (a : Anotacion) : Prop :=
  a.aFavorDelAdquirente = true ∧ a.derivaDeLaLiquidacion = true

instance (a : Anotacion) : Decidable a.HayDevengo :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Anotacion.HayDevengo { aFavorDelAdquirente := true, derivaDeLaLiquidacion := true } := by
  decide

/-- [ITF 4] La mera orden de adquisición no devenga: hace falta la anotación a favor del adquirente. -/
example : ¬ (Anotacion.HayDevengo { derivaDeLaLiquidacion := true }) := by decide

/-- [ITF 4] Una anotación que no deriva de la liquidación de la operación o del instrumento no
devenga. -/
example : ¬ (Anotacion.HayDevengo { aFavorDelAdquirente := true }) := by decide

/-- [ITF 4] El devengo es el mismo tanto si la anotación se practica en una cuenta de una entidad que
presta el servicio de custodia como en el sistema de un depositario central de valores. -/
theorem el_devengo_no_depende_del_registro (a : Anotacion) (r : Registro) :
    (Anotacion.HayDevengo { a with registro := r } ↔ a.HayDevengo) :=
  Iff.rfl

/-- [ITF 4] Sin anotación a favor del adquirente no hay devengo. -/
theorem sin_anotacion_a_favor_no_hay_devengo (a : Anotacion) (h : a.aFavorDelAdquirente = false) :
    ¬ a.HayDevengo := by
  intro hd
  unfold Anotacion.HayDevengo at hd
  rw [h] at hd
  exact absurd hd.1 (by decide)

/-- [ITF 4] Sin liquidación de la operación o del instrumento no hay anotación que devengue. -/
theorem sin_liquidacion_no_hay_devengo (a : Anotacion) (h : a.derivaDeLaLiquidacion = false) :
    ¬ a.HayDevengo := by
  intro hd
  unfold Anotacion.HayDevengo at hd
  rw [h] at hd
  exact absurd hd.2 (by decide)

/-! ## Base imponible (art. 5) -/

/-- [ITF 5.1] Contraprestación de la operación con los gastos que no forman parte de la base. -/
structure Contraprestacion where
  /-- Importe de la contraprestación de la operación. -/
  importe : Centimos := 0
  /-- La contraprestación se ha expresado. -/
  expresada : Bool := true
  /-- Costes de transacción derivados de los precios de las infraestructuras de mercado. -/
  costesDeInfraestructuraDeMercado : Centimos := 0
  /-- Comisiones por la intermediación. -/
  comisionesDeIntermediacion : Centimos := 0
  /-- Cualquier otro gasto asociado a la operación. -/
  otrosGastos : Centimos := 0
  deriving Repr

/-- [ITF 5.1] Gastos asociados a la operación, que no forman parte de la base imponible. -/
def Contraprestacion.gastos (c : Contraprestacion) : Centimos :=
  c.costesDeInfraestructuraDeMercado + c.comisionesDeIntermediacion + c.otrosGastos

/-- [ITF 5.1] Desembolso total de la operación: contraprestación más gastos. -/
def Contraprestacion.desembolso (c : Contraprestacion) : Centimos := c.importe + c.gastos

/-- [ITF 5.1] La base es el importe de la contraprestación sin los gastos; si no se expresa, el valor
de cierre del mercado regulado más relevante por liquidez el último día de negociación anterior. -/
def Contraprestacion.BaseImponible (c : Contraprestacion) (valorDeCierre : Centimos) : Centimos :=
  if c.expresada = true then c.importe else valorDeCierre

/-- [ITF 5.1] Los gastos de la operación no engordan la base: con 10.000 € de contraprestación y 50 €
de comisión, la base son 10.000 € y no 10.050 €. -/
theorem los_gastos_no_estan_en_la_base (c : Contraprestacion) (h : c.expresada = true)
    (hg : 0 < c.gastos) : c.BaseImponible c.importe < c.desembolso := by
  have h1 : c.BaseImponible c.importe = c.importe := by
    simp [Contraprestacion.BaseImponible, h]
  rw [h1]
  unfold Contraprestacion.desembolso
  exact Nat.lt_add_of_pos_right hg

example : (Contraprestacion.BaseImponible
    { importe := euros 10000, comisionesDeIntermediacion := euros 50 } (euros 9000)) = euros 10000 := by
  decide

/-- [ITF 5.1] Sin contraprestación expresada, la base es el valor de cierre del mercado regulado más
relevante por liquidez el último día de negociación anterior. -/
example : (Contraprestacion.BaseImponible { expresada := false } (euros 9000)) = euros 9000 := by decide

/-- [ITF 5.2] Origen de la adquisición a efectos de la base imponible. -/
inductive BaseSegunElOrigen where
  /-- Contraprestación de la operación (art. 5.1). -/
  | contraprestacion
  /-- [ITF 5.2.a] Bonos u obligaciones convertibles o canjeables. -/
  | convertiblesOCanjeables
  /-- [ITF 5.2.b] Ejecución de opciones u otros derivados. -/
  | ejercicioDeOpcionesODerivados
  /-- [ITF 5.2.c] Derivado que constituya una transacción a plazo. -/
  | transaccionAPlazo
  /-- [ITF 5.2.d] Liquidación de un contrato financiero del art. 2.2.b). -/
  | liquidacionDeContratoFinanciero
  deriving Repr, DecidableEq

/-- [ITF 5.2] Importes que el precepto manda tomar en cada caso. -/
structure ImportesBase where
  /-- Importe de la contraprestación. -/
  contraprestacion : Centimos := 0
  /-- [ITF 5.2.a] Valor establecido en el documento de emisión. -/
  valorDelDocumentoDeEmision : Centimos := 0
  /-- [ITF 5.2.b] Precio de ejercicio fijado en el contrato. -/
  precioDeEjercicio : Centimos := 0
  /-- [ITF 5.2.c] Precio pactado en la transacción a plazo. -/
  precioPactado : Centimos := 0
  /-- [ITF 5.2.c] Precio de entrega al vencimiento, si el derivado se negocia en mercado regulado. -/
  precioDeEntregaAlVencimiento : Centimos := 0
  /-- [ITF 5.2.d] Valor de cierre del mercado regulado más relevante por liquidez. -/
  valorDeCierre : Centimos := 0
  /-- [ITF 5.2.c] El derivado se negocia en un mercado regulado. -/
  negociaEnMercadoRegulado : Bool := false
  deriving Repr

/-- [ITF 5.2] Base imponible según el origen de la adquisición. -/
def ImportesBase.base (i : ImportesBase) (o : BaseSegunElOrigen) : Centimos :=
  match o with
  | .contraprestacion => i.contraprestacion
  | .convertiblesOCanjeables => i.valorDelDocumentoDeEmision
  | .ejercicioDeOpcionesODerivados => i.precioDeEjercicio
  | .transaccionAPlazo =>
    match i.negociaEnMercadoRegulado with
    | true => i.precioDeEntregaAlVencimiento
    | false => i.precioPactado
  | .liquidacionDeContratoFinanciero => i.valorDeCierre

/-- [ITF 5.2] Importes de prueba: contraprestación 10.000 €, documento de emisión 8.000 €, precio de
ejercicio 7.500 €, precio pactado 9.000 € y precio de entrega 9.500 €. -/
def importesBaseDeEjemplo : ImportesBase :=
  { contraprestacion := euros 10000
    valorDelDocumentoDeEmision := euros 8000
    precioDeEjercicio := euros 7500
    precioPactado := euros 9000
    precioDeEntregaAlVencimiento := euros 9500
    valorDeCierre := euros 9800 }

example : importesBaseDeEjemplo.base .contraprestacion = euros 10000 := by decide
example : importesBaseDeEjemplo.base .convertiblesOCanjeables = euros 8000 := by decide
example : importesBaseDeEjemplo.base .ejercicioDeOpcionesODerivados = euros 7500 := by decide
example : importesBaseDeEjemplo.base .transaccionAPlazo = euros 9000 := by decide
example : importesBaseDeEjemplo.base .liquidacionDeContratoFinanciero = euros 9800 := by decide

/-- [ITF 5.2.c] Que el derivado a plazo se negocie en un mercado regulado cambia la base: pasa del
precio pactado al precio de entrega al vencimiento. -/
theorem el_plazo_negociado_cambia_la_base :
    ({ importesBaseDeEjemplo with negociaEnMercadoRegulado := true }).base .transaccionAPlazo ≠
      importesBaseDeEjemplo.base .transaccionAPlazo := by
  decide

example : ({ importesBaseDeEjemplo with negociaEnMercadoRegulado := true }).base .transaccionAPlazo =
  euros 9500 := by decide

/-- [ITF 5.2] Para aplicar las reglas especiales, el adquirente ha de comunicar al sujeto pasivo los
elementos determinantes de la cuantificación. -/
def PuedeAplicarLasReglasEspeciales (losComunicoElAdquirente : Bool) : Prop :=
  losComunicoElAdquirente = true

instance (b : Bool) : Decidable (PuedeAplicarLasReglasEspeciales b) :=
  inferInstanceAs (Decidable (b = true))

example : PuedeAplicarLasReglasEspeciales true := by decide
example : ¬ PuedeAplicarLasReglasEspeciales false := by decide

/-- [ITF 5.3] Adquisición o transmisión intradía de un mismo valor: número de valores, contraprestación
de la operación y si está exenta. -/
structure ValoresDelDia where
  /-- [ITF 5.3] Número de valores adquiridos o transmitidos. -/
  valores : Nat := 0
  /-- [ITF 5.1] Contraprestación de la operación, sin gastos ni comisiones. -/
  contraprestacion : Centimos := 0
  /-- [ITF 3.1] [ITF 5.3] La operación está exenta: la adquisición exenta o la transmisión realizada en
  el marco de aplicación de la exención. -/
  exenta : Bool := false
  deriving Repr, DecidableEq

/-- [ITF 5.3] Valores computables de una lista de operaciones del día: los de las no exentas, porque el
precepto excluye las adquisiciones exentas del art. 3 y las transmisiones realizadas al amparo de esas
exenciones. -/
def valoresComputables (operaciones : List ValoresDelDia) : Nat :=
  (operaciones.map (fun v => if v.exenta then 0 else v.valores)).sum

/-- [ITF 5.3] Número total de valores de las operaciones del día, exentas incluidas: el divisor del
cociente en la lectura que no descuenta las exenciones. -/
def valoresTotales (operaciones : List ValoresDelDia) : Nat :=
  (operaciones.map (fun v => v.valores)).sum

/-- [ITF 5.3] Suma de las contraprestaciones computables del día: las de las adquisiciones no exentas. -/
def contraprestacionesComputables (adquisiciones : List ValoresDelDia) : Centimos :=
  (adquisiciones.map (fun a => if a.exenta then 0 else a.contraprestacion)).sum

example : valoresComputables [{ valores := 100 }, { valores := 50, exenta := true }] = 100 := by decide
example : valoresComputables [{ valores := 50, exenta := true }] = 0 := by decide
example : valoresTotales [{ valores := 100 }, { valores := 50, exenta := true }] = 150 := by decide

/-- [ITF 5.3] Una lista de operaciones todas exentas no aporta valores computables. -/
theorem valoresComputables_nulos_si_todas_exentas :
    ∀ (operaciones : List ValoresDelDia), (∀ v ∈ operaciones, v.exenta = true) →
      valoresComputables operaciones = 0
  | [], _ => rfl
  | v :: vs, h => by
    have hv : v.exenta = true := h v (by simp)
    have hvs : ∀ w ∈ vs, w.exenta = true := fun w hw => h w (by simp [hw])
    have ih : (vs.map (fun w => if w.exenta then 0 else w.valores)).sum = 0 :=
      valoresComputables_nulos_si_todas_exentas vs hvs
    simp [valoresComputables, List.map_cons, List.sum_cons, hv, ih]

/-- [ITF 5.3] Saldo neto del día: la diferencia entre valores computables adquiridos y transmitidos,
que solo cuenta cuando es positiva. -/
def saldoNeto (adquisiciones transmisiones : List ValoresDelDia) : Nat :=
  valoresComputables adquisiciones - valoresComputables transmisiones

/-- [ITF 5.3] Contraprestación media de las adquisiciones computables del día: la suma de sus
contraprestaciones dividida por el número de valores adquiridos. -/
def contraprestacionMedia (sumaDeContraprestaciones : Centimos) (adquiridos : Nat) : Centimos :=
  sumaDeContraprestaciones / adquiridos

/-- [ITF 5.3] Base intradía: el saldo neto del día por la contraprestación media de las adquisiciones
computables, una vez excluidas las operaciones exentas del art. 3. La duda sobre el divisor del
cociente queda en `Criterios.denominadorDelCocienteSinExentas`. -/
def baseIntradia (adquisiciones transmisiones : List ValoresDelDia) (c : Criterios := {}) : Centimos :=
  saldoNeto adquisiciones transmisiones *
    contraprestacionMedia (contraprestacionesComputables adquisiciones)
      (if c.denominadorDelCocienteSinExentas then valoresComputables adquisiciones
       else valoresTotales adquisiciones)

/-- [ITF 5.3] Adquisiciones del día del ejemplo: 10.000 valores por 200.000 €, de los que 2.000 están
exentos. -/
def adquisicionesDelDia : List ValoresDelDia :=
  [{ valores := 8000, contraprestacion := euros 200000 }, { valores := 2000, exenta := true }]

/-- [ITF 5.3] Transmisiones del mismo día del ejemplo: 4.000 valores, de los que 1.000 están exentos. -/
def transmisionesDelDia : List ValoresDelDia :=
  [{ valores := 3000, contraprestacion := euros 60000 }, { valores := 1000, exenta := true }]

/-- [ITF 5.3] Adquisiciones de 10.000 valores —2.000 exentos— por 200.000 € y transmisiones de 4.000
—1.000 exentas—: quedan 5.000 valores netos computables a 25 € de contraprestación media computable,
de modo que la base es 125.000 €. -/
example : baseIntradia adquisicionesDelDia transmisionesDelDia = euros 125000 := by decide

/-- [ITF 5.3] Con el divisor referido a todos los valores adquiridos —10.000— la contraprestación
media baja a 20 € y la base, a 100.000 €. -/
example : baseIntradia adquisicionesDelDia transmisionesDelDia
    { denominadorDelCocienteSinExentas := false } = euros 100000 := by decide

/-- [ITF 5.3] Las contraprestaciones de las transmisiones no entran en el cálculo: las mismas 4.000
transmisiones pactadas a 60.000 € o a 600.000 € dan la misma base de 125.000 €. -/
example : baseIntradia adquisicionesDelDia
    [{ valores := 3000, contraprestacion := euros 600000 }, { valores := 1000, exenta := true }] =
      euros 125000 := by decide

/-- [ITF 5.3] Una transmisión exenta tampoco resta del saldo: transmitir 1.000 valores al amparo de una
exención del art. 3 deja el saldo en los 3.000 adquiridos. -/
example : baseIntradia [{ valores := 3000, contraprestacion := euros 75000 }]
    [{ valores := 1000, exenta := true }] = euros 75000 := by decide

/-- [ITF 5.3] Una adquisición exenta no altera ni el saldo ni la contraprestación media computable:
añadir 10.000 valores exentos a las adquisiciones del ejemplo deja la base en 125.000 €. -/
example : baseIntradia
    (adquisicionesDelDia ++ [{ valores := 10000, contraprestacion := euros 300000, exenta := true }])
    transmisionesDelDia = euros 125000 := by decide

/-- [ITF 5.3] Cien valores adquiridos y cuarenta transmitidos el mismo día, con 200.000 € de
contraprestaciones: la base son los sesenta valores netos a 2.000 € cada uno. -/
example : baseIntradia [{ valores := 100, contraprestacion := euros 200000 }]
    [{ valores := 40 }] = euros 120000 := by decide

/-- [ITF 5.3] Si se compran y se venden los mismos valores el mismo día, el saldo neto es nulo y no hay
base imponible. -/
theorem base_intradia_nula_si_no_hay_compra_neta (adquisiciones transmisiones : List ValoresDelDia)
    (c : Criterios) (h : valoresComputables adquisiciones ≤ valoresComputables transmisiones) :
    baseIntradia adquisiciones transmisiones c = 0 := by
  unfold baseIntradia saldoNeto
  rw [Nat.sub_eq_zero_of_le h]
  simp

/-- [ITF 5.3] Con más ventas que compras tampoco hay base: la diferencia negativa no se computa. -/
example : baseIntradia [{ valores := 100, contraprestacion := euros 200000 }]
    [{ valores := 150 }] = 0 := by decide

/-- [ITF 5.3] Si todas las adquisiciones del día están exentas no hay valores computables que restar y
la base es nula por mucha contraprestación que se haya pactado. -/
theorem base_intradia_nula_si_todas_las_adquisiciones_estan_exentas
    (adquisiciones transmisiones : List ValoresDelDia) (c : Criterios)
    (h : ∀ v ∈ adquisiciones, v.exenta = true) :
    baseIntradia adquisiciones transmisiones c = 0 := by
  have hz : valoresComputables adquisiciones = 0 :=
    valoresComputables_nulos_si_todas_exentas adquisiciones h
  unfold baseIntradia saldoNeto
  rw [hz]
  simp

/-- [ITF 5.3] Sin adquisiciones no hay base intradía. -/
theorem base_intradia_nula_sin_adquisiciones (transmisiones : List ValoresDelDia) (c : Criterios) :
    baseIntradia [] transmisiones c = 0 := by
  have hz : valoresComputables ([] : List ValoresDelDia) = 0 := rfl
  unfold baseIntradia saldoNeto
  rw [hz]
  simp

/-! ## Contribuyentes, sujetos pasivos y responsables (art. 6) -/

/-- [ITF 6.2] Modalidad de la adquisición que determina quién es sujeto pasivo. -/
inductive Modalidad where
  /-- [ITF 6.2.a] La adquiere por cuenta propia una empresa de servicios de inversión o una entidad de
  crédito. -/
  | porCuentaPropia
  /-- [ITF 6.2.b.1.º] Se ejecuta en un centro de negociación. -/
  | enCentroDeNegociacion
  /-- [ITF 6.2.b.2.º] Se ejecuta en el ámbito de un internalizador sistemático. -/
  | enInternalizadorSistematico
  /-- [ITF 6.2.b.3.º] Se ejecuta al margen de un centro de negociación y de un internalizador
  sistemático. -/
  | alMargenDeCentroYDeInternalizador
  /-- [ITF 6.2.b.4.º] Se ejecuta sin la intervención de ninguna de las personas o entidades
  anteriores. -/
  | sinIntervinientes
  deriving Repr, DecidableEq

/-- [ITF 6.1] [ITF 6.2] Sujeto pasivo del impuesto. -/
inductive SujetoPasivo where
  /-- [ITF 6.2.a] Empresa de servicios de inversión o entidad de crédito que adquiere por cuenta
  propia: es sujeto pasivo a título de contribuyente. -/
  | empresaOEntidadDeCreditoPorCuentaPropia
  /-- [ITF 6.2.b.1.º] Miembro del mercado que ejecuta la adquisición en un centro de negociación. -/
  | miembroDelMercado
  /-- [ITF 6.2.b.1.º y 2.º] Intermediario financiero que recibe la orden directamente del adquirente. -/
  | intermediarioQueRecibeLaOrden
  /-- [ITF 6.2.b.2.º] Internalizador sistemático. -/
  | internalizadorSistematico
  /-- [ITF 6.2.b.3.º] Intermediario que recibe la orden o realiza la entrega al margen de un centro de
  negociación y de un internalizador sistemático. -/
  | intermediarioQueRecibeLaOrdenORealizaLaEntrega
  /-- [ITF 6.2.b.4.º] Entidad que presta el servicio de depósito de los valores por cuenta del
  adquirente. -/
  | entidadQuePrestaElServicioDeDeposito
  deriving Repr, DecidableEq

/-- [ITF 6.2] Determinación del sujeto pasivo. `recibeLaOrdenUnIntermediario` = en la transmisión de la
orden interviene al menos un intermediario financiero por cuenta del adquirente. -/
def SujetoPasivoSegun (m : Modalidad) (recibeLaOrdenUnIntermediario : Bool) : SujetoPasivo :=
  match m with
  | .porCuentaPropia => .empresaOEntidadDeCreditoPorCuentaPropia
  | .enCentroDeNegociacion =>
    match recibeLaOrdenUnIntermediario with
    | true => .intermediarioQueRecibeLaOrden
    | false => .miembroDelMercado
  | .enInternalizadorSistematico =>
    match recibeLaOrdenUnIntermediario with
    | true => .intermediarioQueRecibeLaOrden
    | false => .internalizadorSistematico
  | .alMargenDeCentroYDeInternalizador => .intermediarioQueRecibeLaOrdenORealizaLaEntrega
  | .sinIntervinientes => .entidadQuePrestaElServicioDeDeposito

/-- [ITF 6.1] [ITF 6.2] El sujeto pasivo que actúa por cuenta propia es el propio contribuyente; los
demás son sustitutos del contribuyente, que es el adquirente. -/
def SujetoPasivo.EsContribuyente : SujetoPasivo → Bool
  | .empresaOEntidadDeCreditoPorCuentaPropia => true
  | _ => false

example : SujetoPasivoSegun .porCuentaPropia false = .empresaOEntidadDeCreditoPorCuentaPropia := by
  decide

/-- [ITF 6.2.b.1.º] En un centro de negociación es sujeto pasivo el miembro del mercado que ejecuta,
salvo que intervenga un intermediario que reciba la orden directamente del adquirente. -/
example : SujetoPasivoSegun .enCentroDeNegociacion false = .miembroDelMercado := by decide
example : SujetoPasivoSegun .enCentroDeNegociacion true = .intermediarioQueRecibeLaOrden := by decide

/-- [ITF 6.2.b.2.º] En el ámbito de un internalizador sistemático es sujeto pasivo el propio
internalizador, salvo que un intermediario reciba la orden directamente del adquirente. -/
example : SujetoPasivoSegun .enInternalizadorSistematico false = .internalizadorSistematico := by
  decide
example : SujetoPasivoSegun .enInternalizadorSistematico true = .intermediarioQueRecibeLaOrden := by
  decide

/-- [ITF 6.2.b.3.º] Al margen de un centro de negociación y de un internalizador sistemático es sujeto
pasivo el intermediario que recibe la orden o realiza la entrega. -/
example : SujetoPasivoSegun .alMargenDeCentroYDeInternalizador false =
  .intermediarioQueRecibeLaOrdenORealizaLaEntrega := by decide

/-- [ITF 6.2.b.4.º] Sin ningún interviniente es sujeto pasivo la entidad que presta el servicio de
depósito. -/
example : SujetoPasivoSegun .sinIntervinientes false = .entidadQuePrestaElServicioDeDeposito := by
  decide

/-- [ITF 6.2.a] Cuando la adquisición se hace por cuenta propia, el sujeto pasivo es el contribuyente. -/
theorem por_cuenta_propia_es_contribuyente (b : Bool) :
    (SujetoPasivoSegun .porCuentaPropia b).EsContribuyente = true := by
  cases b <;> rfl

/-- [ITF 6.2] En los demás supuestos el sujeto pasivo es sustituto del contribuyente, que es el
adquirente de los valores. -/
theorem en_centro_de_negociacion_es_sustituto (b : Bool) :
    (SujetoPasivoSegun .enCentroDeNegociacion b).EsContribuyente = false := by
  cases b <;> rfl

theorem al_margen_del_centro_es_sustituto (b : Bool) :
    (SujetoPasivoSegun .alMargenDeCentroYDeInternalizador b).EsContribuyente = false := by
  cases b <;> rfl

theorem sin_intervinientes_es_sustituto (b : Bool) :
    (SujetoPasivoSegun .sinIntervinientes b).EsContribuyente = false := by
  cases b <;> rfl

/-- [ITF 6.3] Comunicación del adquirente al sujeto pasivo. -/
structure Comunicacion where
  /-- El adquirente ha comunicado la información que determina la obligación de ingresar. -/
  realizada : Bool := false
  /-- La información comunicada es errónea o inexacta. -/
  erroneaOInexacta : Bool := false
  /-- La inexactitud determina la aplicación indebida de una exención del art. 3 o una menor base por
  las reglas especiales del art. 5.2. -/
  determinaAplicacionIndebidaOMenorBase : Bool := false
  deriving Repr

/-- [ITF 6.3] Es responsable solidario el adquirente que comunicó información errónea o inexacta
determinante de la aplicación indebida de una exención o de una menor base imponible. -/
def Comunicacion.ResponsableSolidario (c : Comunicacion) : Prop :=
  c.erroneaOInexacta = true ∧ c.determinaAplicacionIndebidaOMenorBase = true

instance (c : Comunicacion) : Decidable c.ResponsableSolidario :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ITF 6.3] En el supuesto del art. 6.2.b.4.º es responsable solidario el adquirente que no comunicó
al depositario las circunstancias, o las comunicó mal. -/
def Comunicacion.ResponsablePorFaltaDeComunicacion (c : Comunicacion) : Prop :=
  c.realizada = false ∨ c.erroneaOInexacta = true

instance (c : Comunicacion) : Decidable c.ResponsablePorFaltaDeComunicacion :=
  inferInstanceAs (Decidable (_ ∨ _))

example : (Comunicacion.ResponsableSolidario
    { erroneaOInexacta := true, determinaAplicacionIndebidaOMenorBase := true }) := by decide
example : ¬ (Comunicacion.ResponsableSolidario { erroneaOInexacta := true }) := by decide

/-- [ITF 6.3] Una comunicación errónea que no determina aplicación indebida ni menor base no genera
responsabilidad. -/
example : ¬ (Comunicacion.ResponsableSolidario
    { realizada := true, erroneaOInexacta := true }) := by decide

/-- [ITF 6.3] La responsabilidad alcanza solo a la deuda correspondiente a la aplicación indebida o
incorrecta, no a la totalidad de la deuda tributaria. -/
def AlcanceDeLaResponsabilidad (_deudaTotal deudaPorLaAplicacionIndebida : Centimos) : Centimos :=
  deudaPorLaAplicacionIndebida

/-- [ITF 6.3] En el supuesto del art. 6.2.b.4.º, no comunicar al depositario genera responsabilidad
solidaria, y también comunicar mal. -/
example : (Comunicacion.ResponsablePorFaltaDeComunicacion { realizada := false }) := by decide
example : (Comunicacion.ResponsablePorFaltaDeComunicacion
    { realizada := true, erroneaOInexacta := true }) := by decide

theorem comunicar_correctamente_exime_de_la_responsabilidad (c : Comunicacion)
    (h : c.realizada = true) (he : c.erroneaOInexacta = false) :
    ¬ c.ResponsablePorFaltaDeComunicacion := by
  unfold Comunicacion.ResponsablePorFaltaDeComunicacion
  rw [h, he]
  decide

theorem la_responsabilidad_no_alcanza_a_toda_la_deuda (deudaTotal deudaIndebida : Centimos)
    (h : deudaIndebida < deudaTotal) : AlcanceDeLaResponsabilidad deudaTotal deudaIndebida < deudaTotal :=
  h

example : AlcanceDeLaResponsabilidad (euros 1000) (euros 200) = euros 200 := by decide

/-! ## Tipo impositivo (art. 7) -/

/-- [ITF 7] El impuesto se exige al tipo del 0,2 por ciento, en puntos básicos. -/
def tipoImpositivo : PuntosBasicos := 20

/-- [ITF 7] Cuota de la operación: se aplica a la base imponible el tipo del 0,2 por ciento. -/
def cuotaIntegra (baseImponible : Centimos) : Centimos :=
  aplicarPuntosBasicos baseImponible tipoImpositivo

theorem el_tipo_es_el_cero_dos_por_ciento : tipoImpositivo = 20 := rfl

theorem la_cuota_de_base_cero : cuotaIntegra 0 = 0 := aplicarPuntosBasicos_cero 20

/-- [ITF 7] La cuota crece con la base imponible. -/
theorem la_cuota_es_monotona {a b : Centimos} (h : a ≤ b) : cuotaIntegra a ≤ cuotaIntegra b :=
  aplicarPuntosBasicos_mono tipoImpositivo h

example : cuotaIntegra (euros 1000000) = euros 2000 := by decide

/-- [ITF 7] Una adquisición de 10.000 € al 0,2 por ciento paga 20 €. -/
example : cuotaIntegra (euros 10000) = euros 20 := by decide

/-! ## Declaración e ingreso (art. 8) -/

/-- [ITF 8.3] Meses naturales del periodo de liquidación. -/
inductive Mes where
  | enero
  | febrero
  | marzo
  | abril
  | mayo
  | junio
  | julio
  | agosto
  | septiembre
  | octubre
  | noviembre
  | diciembre
  deriving Repr, DecidableEq

/-- [ITF 8.3] El periodo de liquidación coincide con el mes natural. -/
def periodosDeLiquidacion : List Mes :=
  [.enero, .febrero, .marzo, .abril, .mayo, .junio, .julio, .agosto, .septiembre, .octubre, .noviembre, .diciembre]

theorem la_liquidacion_es_mensual : periodosDeLiquidacion.length = 12 := by decide

/-- [ITF 8.3] La deuda tributaria de este impuesto no puede ser objeto de aplazamiento ni de
fraccionamiento. -/
def SePuedeAplazarOFraccionar : Prop := False

instance : Decidable SePuedeAplazarOFraccionar := inferInstanceAs (Decidable False)

theorem no_se_puede_aplazar_ni_fraccionar : ¬ SePuedeAplazarOFraccionar := by decide

/-- [ITF 8.1] [ITF 8.2] Vías de declaración e ingreso: la autoliquidación del sujeto pasivo o, en los
términos que se establezcan reglamentariamente, a través de un depositario central de valores
establecido en territorio español. -/
inductive ViaDeIngreso where
  | autoliquidacionDelSujetoPasivo
  | aTravesDeUnDepositarioCentralDeValores
  deriving Repr, DecidableEq

/-- [ITF 8.2] Por la vía del depositario central de valores, el sujeto pasivo le comunica la
información que debe constar en la autoliquidación y le abona la deuda; el depositario presenta en su
nombre y por cuenta una autoliquidación por cada sujeto pasivo. -/
def autoliquidacionesDelDepositario (sujetosPasivos : Nat) : Nat := sujetosPasivos

theorem una_autoliquidacion_por_cada_sujeto_pasivo (n : Nat) :
    autoliquidacionesDelDepositario n = n := rfl

example : autoliquidacionesDelDepositario 3 = 3 := by decide

/-- [ITF 8.4] La presentación e ingreso por el depositario central de valores no origina para él ni
para sus entidades participantes responsabilidad tributaria específica. -/
def HayResponsabilidadEspecificaDelDepositario : Prop := False

instance : Decidable HayResponsabilidadEspecificaDelDepositario :=
  inferInstanceAs (Decidable False)

theorem el_depositario_no_responde_por_la_presentacion :
    ¬ HayResponsabilidadEspecificaDelDepositario := by decide

/-- [ITF 8.5] Usos admitidos de la información que el sujeto pasivo comunica al depositario. -/
inductive UsoDeLaInformacion where
  /-- Presentar la autoliquidación y efectuar el ingreso. -/
  | presentarLaAutoliquidacionYEfectuarElIngreso
  /-- Comunicarla a la Administración tributaria en los casos previstos en la normativa tributaria. -/
  | comunicarlaALaAdministracionEnLosCasosPrevistos
  /-- Cualquier otro uso. -/
  | cualquierOtroUso
  deriving Repr, DecidableEq

/-- [ITF 8.5] La información comunicada por el sujeto pasivo solo puede usarse para presentar la
autoliquidación e ingresar, o para comunicarla a la Administración en los casos previstos; fuera de
esos casos tiene carácter reservado y sujeta al más estricto sigilo. -/
def UsoAdmitido : UsoDeLaInformacion → Bool
  | .presentarLaAutoliquidacionYEfectuarElIngreso => true
  | .comunicarlaALaAdministracionEnLosCasosPrevistos => true
  | .cualquierOtroUso => false

/-- [ITF 8.5] Cualquier uso distinto de los dos permitidos está vedado por la reserva de la
información. -/
theorem cualquier_otro_uso_esta_vedado (u : UsoDeLaInformacion) (h : u = .cualquierOtroUso) :
    UsoAdmitido u = false := by
  rw [h]
  decide

theorem el_uso_de_la_autoliquidacion_esta_admitido :
    UsoAdmitido .presentarLaAutoliquidacionYEfectuarElIngreso = true := by decide

/-! ## Disposiciones del ITF -/

/-- [ITF DT.1] [ITF DT.2] Primer año de aplicación: el requisito del art. 2.1.b) se refiere a las
sociedades cuyo valor de capitalización un mes antes de la entrada en vigor supere los 1.000 millones
de euros, y la relación se publica antes de la entrada en vigor. -/
def CumpleElRequisitoDelPrimerAnio (capitalizacionUnMesAntesDeLaEntradaEnVigor : Centimos) : Prop :=
  umbralDeCapitalizacion < capitalizacionUnMesAntesDeLaEntradaEnVigor

instance (c : Centimos) : Decidable (CumpleElRequisitoDelPrimerAnio c) :=
  inferInstanceAs (Decidable (umbralDeCapitalizacion < c))

example : CumpleElRequisitoDelPrimerAnio (euros 1000000001) := by decide

/-- [ITF DT.1] El umbral del primer año es el mismo del art. 2.1.b): 1.000 millones de euros, también
en sentido estricto. -/
example : ¬ CumpleElRequisitoDelPrimerAnio (euros 1000000000) := by decide

/-- [ITF DF3] La Ley de Presupuestos Generales del Estado podrá modificar el tipo impositivo y las
exenciones del impuesto. -/
def ModificablePorLaLPGE : ConceptoDelTributo → Bool
  | .tipoImpositivo | .exenciones => true
  | _ => false

example : ModificablePorLaLPGE .exenciones = true := by decide

/-- [ITF DF3] A diferencia del IDSD, la Ley de Presupuestos no puede modificar los umbrales del ITF: el
precepto no los menciona. -/
theorem la_lpg_no_puede_cambiar_los_umbrales :
    ModificablePorLaLPGE .umbralesCuantitativos = false := by decide

end ITF

/-! ## Propuestas para el núcleo

`aplicarPuntosBasicos_mono` es un lema sobre `LeyEspanola.OtrosTributos.aplicarPuntosBasicos`, que
usan todos los módulos de tributos: su sitio es `LeyEspanola/OtrosTributos/Tipos.lean`, junto a la
definición. Se deja aquí porque este módulo no puede editar `Tipos.lean`.
-/

end LeyEspanola.OtrosTributos.DigitalesYFinancieras
