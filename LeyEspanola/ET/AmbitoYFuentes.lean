import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.Nucleo.Listas
import LeyEspanola.Nucleo.Personas

/-!
# Estatuto de los Trabajadores, Título I, Capítulo I: ámbito y fuentes (arts. 1-3)

Texto oficial: RDL 2/2015, texto refundido de la Ley del Estatuto de los Trabajadores, texto
consolidado (`fuentes/es/BOE-A-2015-11430.md`).

Se formaliza:
* los cuatro presupuestos sustantivos de la relación laboral común ([ET 1.1]);
* quién es empresario, incluida la empresa de trabajo temporal que cede ([ET 1.2]);
* todas las exclusiones del ámbito ([ET 1.3]): relación de servicio de funcionarios y personal
  estatutario al amparo de una ley (letra a), prestaciones personales obligatorias (b), el mero
  desempeño del cargo de consejero (c), los trabajos de amistad, benevolencia o buena vecindad (d),
  el trabajo familiar hasta el segundo grado con convivencia mientras no se demuestre la condición de
  asalariado (e), la agencia mercantil con riesgo y ventura (f), la relación distinta de la del
  apartado 1 (g) y el transporte con autorización administrativa y vehículo propio (g, párrafo 2.º);
* el trabajo de españoles contratados en España por empresas españolas en el extranjero, con su
  garantía de derechos económicos ([ET 1.4]);
* el centro de trabajo y la regla del buque ([ET 1.5]);
* el catálogo de relaciones laborales de carácter especial ([ET 2.1]) y la exigencia de que su
  regulación respete los derechos básicos de la Constitución ([ET 2.2]);
* la jerarquía de fuentes de la relación laboral ([ET 3.1]) y el principio de jerarquía normativa
  ([ET 3.2]);
* la norma más favorable apreciada en su conjunto y en cómputo anual ([ET 3.3]);
* los usos y costumbres locales y profesionales y su carácter supletorio ([ET 3.4]);
* la indisponibilidad de los derechos de derecho necesario y de los declarados indisponibles por
  convenio ([ET 3.5]).

No formalizado:
- [ET 1.3] letra g), primera frase («todo trabajo que se efectúe en desarrollo de relación distinta
  de la que define el apartado 1») no formalizado como regla propia: es un cierre del sistema, que
  el modelo recoge como el hecho `relacionDistintaDeLaDelApartado1` del supuesto y no como criterio
  que el propio módulo pueda decidir.

Simplificaciones:
* Las marcas de laboralidad del art. 1.1 y los hechos de las exclusiones del art. 1.3 se reciben como
  hechos del caso (`Bool`), no se deducen de datos económicos como la titularidad de los medios de
  producción, la forma de retribución o el horario.
  Caso: un repartidor que aporta su propia moto y cobra por servicio, pero sigue el cuadrante y las
  instrucciones de la empresa, se decide con las marcas que el caso declare; el modelo no las infiere.
  Fuente: ET 1.1 y 1.3 (fuentes/es/BOE-A-2015-11430.md), que enuncian los presupuestos y las
  exclusiones como requisitos y no dan reglas de inferencia.
* El art. 2.1 se formaliza con sus once letras vigentes: la letra h) (estibadores portuarios) está
  derogada en el texto consolidado.
  Caso: la relación de los estibadores portuarios no se declara hoy especial por el art. 2.1.h),
  porque el texto consolidado dice «(Derogada)» en esa letra.
  Fuente: ET 2.1.h) «(Derogada)», derogada por la disposición derogatoria única.b) del Real
  Decreto-ley 8/2017, de 12 de mayo (nota del BOE en fuentes/es/BOE-A-2015-11430.md).

Interpretaciones:
* El art. 1.3.c) excluye el mero desempeño del cargo de consejero «siempre que su actividad en la
  empresa solo comporte la realización de cometidos inherentes a tal cargo»; el modelo toma esa
  condición como requisito de la exclusión, de modo que quien además ejerce funciones de dirección
  no queda excluido y cae en la letra a) del art. 2.1.
  Caso: un consejero delegado que dirige la sociedad es personal de alta dirección (art. 2.1.a); un
  vocal del consejo que solo asiste a las sesiones queda excluido por el art. 1.3.c).
  Fuente: ET 1.3.c) y 2.1.a) (fuentes/es/BOE-A-2015-11430.md): la letra a) del art. 2.1 remite
  expresamente al personal de alta dirección «no incluido en el artículo 1.3.c)».
* El art. 1.4 se lee literalmente como una condición triple —trabajadores españoles, contratados en
  España, al servicio de empresas españolas— y la cláusula «sin perjuicio de las normas de orden
  público aplicables en el lugar de trabajo» como suma de normativa, no como desplazamiento de la
  española.
  Caso: un trabajador español contratado en España por una sociedad española para prestar servicios
  en Argelia conserva la aplicación de la legislación laboral española y, además, las normas de orden
  público argelinas del lugar de trabajo.
  Fuente: ET 1.4 (fuentes/es/BOE-A-2015-11430.md), que usa «sin perjuicio de» y no «no obstante».
* El art. 1.1 no dice qué persona es el empresario cuando la prestación la recibe una empresa usuaria
  y quien contrata es una empresa de trabajo temporal; el art. 1.2 resuelve el caso de la ETT y deja
  el de la usuaria a lo que disponga el art. 43 sobre cesión.
  Caso: la usuaria que da instrucciones diarias a un trabajador cedido por una ETT legalmente
  constituida no es, por el art. 1.2, el empresario de ese trabajador; sí lo es la ETT.
  Fuente: ET 1.2 y 43.1 (fuentes/es/BOE-A-2015-11430.md): la cesión temporal solo puede hacerse «a
  través de empresas de trabajo temporal debidamente autorizadas».
-/

namespace LeyEspanola.ET.AmbitoYFuentes

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 1.5: ¿el buque ha de estar dado de alta como centro de trabajo? El primer párrafo exige el
  alta para el centro de trabajo y el segundo dice, sin repetirla, que en el trabajo en el mar «se
  considerará como centro de trabajo el buque». `false` = el buque es centro de trabajo por la regla
  especial, aunque no conste alta (lectura adoptada); `true` = se le exige también el alta.
  Caso: un buque con puerto base en Cádiz que faena desde Vigo, sin alta como centro: con `false` su
  centro de trabajo está en Cádiz y con `true` el buque no sería centro de trabajo en absoluto.
  Fuente: ET 1.5, párrafos 1 y 2 (fuentes/es/BOE-A-2015-11430.md), que no repiten el alta en el
  párrafo del trabajo en el mar. -/
  elBuquePrecisaAltaComoCentro : Bool := false
  /-- Art. 3.3: la comparación de normas «apreciad[a] en su conjunto, y en cómputo anual, respecto de
  los conceptos cuantificables» no dice si las condiciones no cuantificables (descansos, categoría,
  horario) entran en el juicio de conjunto. `false` = solo se comparan los importes anuales (lectura
  adoptada); `true` = se exige además que la norma elegida no empeore las condiciones no
  cuantificables, medidas con el parámetro `mejorasCualitativas`.
  Caso: la norma A paga 1.000 € más al año y suprime cinco días de vacaciones; con `false` se aplica A
  entera y el trabajador pierde los días, y con `true` A no es «más favorable en su conjunto».
  Fuente: ET 3.3 (fuentes/es/BOE-A-2015-11430.md), que limita el cómputo anual a «los conceptos
  cuantificables» sin decir qué peso tienen los demás. -/
  laComparacionDel33IncluyeLoNoCuantificable : Bool := false

/-! ## Artículo 1. Ámbito de aplicación -/

/-! ### 1.1 La relación laboral común -/

/-- [ET 1.1] Marcas de una prestación de servicios a efectos del ámbito de la ley: voluntaria,
retribuida, por cuenta ajena y dentro del ámbito de organización y dirección de otra persona. -/
structure Prestacion where
  /-- Se presta voluntariamente. -/
  voluntaria : Bool
  /-- Se presta a cambio de una retribución. -/
  retribuida : Bool
  /-- Se presta por cuenta ajena. -/
  porCuentaAjena : Bool
  /-- Se presta dentro del ámbito de organización y dirección del empleador. -/
  bajoDireccionAjena : Bool
  deriving Repr, DecidableEq

/-- [ET 1.1] La prestación es una relación laboral común: concurren las cuatro marcas. -/
def Prestacion.EsRelacionLaboral (p : Prestacion) : Prop :=
  p.voluntaria = true ∧ p.retribuida = true ∧ p.porCuentaAjena = true ∧
    p.bajoDireccionAjena = true

instance (p : Prestacion) : Decidable p.EsRelacionLaboral :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [ET 1.1] Un trabajo por cuenta ajena, retribuido, voluntario y bajo dirección ajena es relación
laboral. -/
example : Prestacion.EsRelacionLaboral ⟨true, true, true, true⟩ := by decide

/-- [ET 1.1] Cada una de las cuatro marcas es necesaria: sin retribución no hay relación laboral
(voluntariado), sin ajenidad tampoco (trabajo por cuenta propia) y sin dirección ajena tampoco. -/
example : ¬ Prestacion.EsRelacionLaboral ⟨true, false, true, true⟩ := by decide
example : ¬ Prestacion.EsRelacionLaboral ⟨true, true, false, true⟩ := by decide
example : ¬ Prestacion.EsRelacionLaboral ⟨true, true, true, false⟩ := by decide
example : ¬ Prestacion.EsRelacionLaboral ⟨false, true, true, true⟩ := by decide

/-- [ET 1.1] Las cuatro marcas del apartado 1 son conjuntamente necesarias. -/
theorem las_cuatro_marcas_son_necesarias {p : Prestacion} (h : p.EsRelacionLaboral) :
    p.voluntaria = true ∧ p.retribuida = true ∧ p.porCuentaAjena = true ∧
      p.bajoDireccionAjena = true :=
  h

/-- [ET 1.1] Basta con que falte una marca para que la prestación no sea la relación laboral común:
aquí, la falta de voluntariedad. -/
theorem sin_voluntad_no_hay_relacion (p : Prestacion) (h : p.voluntaria = false) :
    ¬ p.EsRelacionLaboral := by
  simp [Prestacion.EsRelacionLaboral, h]

/-- [ET 1.1] Tampoco hay relación laboral común sin retribución. -/
theorem sin_retribucion_no_hay_relacion (p : Prestacion) (h : p.retribuida = false) :
    ¬ p.EsRelacionLaboral := by
  simp [Prestacion.EsRelacionLaboral, h]

/-- [ET 1.1] Ni sin ajenidad. -/
theorem sin_ajenidad_no_hay_relacion (p : Prestacion) (h : p.porCuentaAjena = false) :
    ¬ p.EsRelacionLaboral := by
  simp [Prestacion.EsRelacionLaboral, h]

/-- [ET 1.1] Ni fuera del ámbito de organización y dirección de otro. -/
theorem sin_direccion_ajena_no_hay_relacion (p : Prestacion) (h : p.bajoDireccionAjena = false) :
    ¬ p.EsRelacionLaboral := by
  simp [Prestacion.EsRelacionLaboral, h]

/-! ### 1.2 Empresario -/

/-- [ET 1.2] Quién puede ser empresario: persona física, persona jurídica, comunidad de bienes y
empresa de trabajo temporal. -/
inductive Empresario where
  /-- Persona física. -/
  | personaFisica
  /-- Persona jurídica. -/
  | personaJuridica
  /-- Comunidad de bienes. -/
  | comunidadDeBienes
  /-- Empresa de trabajo temporal, respecto de las personas contratadas para cederlas. -/
  | empresaDeTrabajoTemporal
  deriving Repr, DecidableEq

/-- [ET 1.2] Recepción de la prestación: quién la recibe y si la persona trabajadora fue contratada
para ser cedida a una empresa usuaria por una empresa de trabajo temporal legalmente constituida. -/
structure Recepcion where
  /-- Quien recibe la prestación. -/
  receptor : Empresario
  /-- La persona contratada se cede a una empresa usuaria (segundo inciso del apartado 2). -/
  cedidaAUsuaria : Bool := false
  /-- La empresa de trabajo temporal está legalmente constituida. -/
  ettLegalmenteConstituida : Bool := true
  deriving Repr, DecidableEq

/-- [ET 1.2] Es empresario quien recibe la prestación y, en la cesión, la empresa de trabajo temporal
legalmente constituida: sin constitución legal no hay empresario por este apartado.
Caso: una sociedad que recibe servicios de un trabajador no cedido es empresaria; una ETT no
constituida legalmente que cede a un trabajador no lo es por el art. 1.2.
Fuente: ET 1.2 y 43.1 (fuentes/es/BOE-A-2015-11430.md): la cesión temporal solo puede hacerse «a
través de empresas de trabajo temporal debidamente autorizadas». -/
def Recepcion.EsEmpresario (r : Recepcion) : Prop :=
  r.cedidaAUsuaria = false ∨ r.ettLegalmenteConstituida = true

instance (r : Recepcion) : Decidable r.EsEmpresario := inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 1.2] La comunidad de bienes que recibe la prestación es empresaria. -/
example : Recepcion.EsEmpresario { receptor := .comunidadDeBienes } := by decide

/-- [ET 1.2] Una ETT no constituida legalmente no es empresaria de la persona que cede. -/
example : ¬ Recepcion.EsEmpresario ⟨.empresaDeTrabajoTemporal, true, false⟩ := by decide

/-- [ET 1.2] Una ETT legalmente constituida sí es empresaria de la persona que cede a la usuaria. -/
example : Recepcion.EsEmpresario ⟨.empresaDeTrabajoTemporal, true, true⟩ := by decide

/-- [ET 1.2] La falta de constitución legal de la empresa de trabajo temporal la deja fuera del
apartado 2: no hay empresario por la cesión. -/
theorem ett_ilegal_no_es_empresaria (r : Recepcion) (hc : r.cedidaAUsuaria = true)
    (he : r.ettLegalmenteConstituida = false) : ¬ r.EsEmpresario := by
  simp [Recepcion.EsEmpresario, hc, he]

/-- [ET 1.2] Quien recibe la prestación sin que medie cesión es empresario, sea cual sea la forma que
adopte. -/
theorem receptor_directo_es_empresario (e : Empresario) :
    Recepcion.EsEmpresario ⟨e, false, false⟩ := by
  simp [Recepcion.EsEmpresario]

/-! ### 1.3 Exclusiones del ámbito -/

/-- [ET 1.3.e] Parentesco con el empresario. El texto toma el cónyuge, los descendientes, ascendientes
y demás parientes por consanguinidad o afinidad hasta el segundo grado inclusive y, en su caso, por
adopción: el modelo lo reduce al grado, sin distinguir la clase.
Interpretación: el modelo no separa consanguinidad, afinidad y adopción porque el precepto las somete
al mismo límite de grado.
Caso: el cuñado (afín de segundo grado) que convive cuenta como familiar; el primo hermano
(consanguíneo de cuarto grado) no, aunque conviva.
Fuente: ET 1.3.e) (fuentes/es/BOE-A-2015-11430.md): «por consanguinidad o afinidad, hasta el segundo
grado inclusive y, en su caso, por adopción». -/
inductive Parentesco where
  /-- Cónyuge. -/
  | conyuge
  /-- Pariente por consanguinidad, afinidad o adopción, con su grado. -/
  | pariente (grado : Nat)
  deriving Repr, DecidableEq

/-- [ET 1.3.e] El parentesco llega al segundo grado inclusive. -/
def Parentesco.dentroDelSegundoGrado : Parentesco → Bool
  | .conyuge => true
  | .pariente grado => grado ≤ 2

/-- [ET 1.3.e] El hermano (segundo grado) está dentro y el primo hermano (cuarto) fuera. -/
example : (Parentesco.pariente 2).dentroDelSegundoGrado = true := by decide
example : (Parentesco.pariente 3).dentroDelSegundoGrado = false := by decide
example : Parentesco.conyuge.dentroDelSegundoGrado = true := by decide

/-- [ET 1.3.e] El grado es el criterio: todo pariente de grado superior al segundo queda fuera del
supuesto de trabajo familiar del precepto. -/
theorem grado_superior_al_segundo_fuera (g : Nat) (h : 3 ≤ g) :
    (Parentesco.pariente g).dentroDelSegundoGrado = false := by
  simp [Parentesco.dentroDelSegundoGrado]
  omega

/-- [ET 1.3.e] Hechos del trabajo familiar: parentesco, convivencia con el empresario y prueba de la
condición de asalariado de quien lo lleva a cabo. -/
structure TrabajoFamiliar where
  /-- Parentesco con el empresario. -/
  parentesco : Parentesco
  /-- Convive con el empresario. -/
  convive : Bool
  /-- Se ha demostrado la condición de asalariado. -/
  probadoAsalariado : Bool
  deriving Repr, DecidableEq

/-- [ET 1.3.e] El trabajo familiar queda excluido si el parentesco llega al segundo grado, hay
convivencia y no se ha demostrado la condición de asalariado. -/
def TrabajoFamiliar.excluido (t : TrabajoFamiliar) : Bool :=
  t.parentesco.dentroDelSegundoGrado && t.convive && !t.probadoAsalariado

/-- [ET 1.3.e] El trabajo familiar está excluido del ámbito. -/
def TrabajoFamiliar.Excluido (t : TrabajoFamiliar) : Prop := t.excluido = true

instance (t : TrabajoFamiliar) : Decidable t.Excluido := inferInstanceAs (Decidable (_ = true))

/-- [ET 1.3.e] El hijo que convive y trabaja sin prueba de salario está excluido. -/
example : TrabajoFamiliar.Excluido ⟨.pariente 1, true, false⟩ := by decide

/-- [ET 1.3.e] Si se demuestra la condición de asalariado, el trabajo familiar no está excluido. -/
example : ¬ TrabajoFamiliar.Excluido ⟨.pariente 1, true, true⟩ := by decide

/-- [ET 1.3.e] Sin convivencia no hay trabajo familiar excluido, aunque el parentesco sea de primer
grado. -/
example : ¬ TrabajoFamiliar.Excluido ⟨.pariente 1, false, false⟩ := by decide

/-- [ET 1.3.e] Con parentesco más allá del segundo grado tampoco, aunque conviva. -/
example : ¬ TrabajoFamiliar.Excluido ⟨.pariente 3, true, false⟩ := by decide

/-- [ET 1.3.e] La prueba de la condición de asalariado levanta la exclusión: es la única de las tres
condiciones que el precepto deja en manos de la prueba. -/
theorem la_prueba_de_asalariado_levanta_la_exclusion (t : TrabajoFamiliar)
    (h : t.probadoAsalariado = true) : ¬ t.Excluido := by
  simp [TrabajoFamiliar.Excluido, TrabajoFamiliar.excluido, h]

/-- [ET 1.3.e] El cónyuge que convive sin prueba de salario queda excluido, igual que el pariente. -/
theorem el_conyuge_que_convive_queda_excluido (t : TrabajoFamiliar)
    (hp : t.parentesco = .conyuge) (hc : t.convive = true) (ha : t.probadoAsalariado = false) :
    t.Excluido := by
  simp [TrabajoFamiliar.Excluido, TrabajoFamiliar.excluido, Parentesco.dentroDelSegundoGrado, hp,
    hc, ha]

/-- Supuesto de hecho sobre el que se pregunta si entra en el ámbito de la ley: las marcas del art.
1.1 y los hechos de cada exclusión del art. 1.3. -/
structure Supuesto where
  /-- [ET 1.1] Marcas de la prestación. -/
  prestacion : Prestacion
  /-- [ET 1.3] letra a): relación de servicio de funcionario público. -/
  funcionarioPublico : Bool := false
  /-- [ET 1.3] letra a), segundo inciso: personal al servicio de las Administraciones y demás entes
  del sector público cuya relación se regula por normas administrativas o estatutarias al amparo de
  una ley. -/
  personalEstatutarioAlAmparoDeLey : Bool := false
  /-- [ET 1.3] letra b): prestación personal obligatoria. -/
  prestacionPersonalObligatoria : Bool := false
  /-- [ET 1.3] letra c): actividad limitada al mero desempeño del cargo de consejero o miembro de los
  órganos de administración de una sociedad. -/
  meroCargoDeConsejero : Bool := false
  /-- [ET 1.3] letra d): trabajo a título de amistad, benevolencia o buena vecindad. -/
  amistadBenevolenciaOVecindad : Bool := false
  /-- [ET 1.3] letra e): trabajo familiar, si lo hay. -/
  familiar : Option TrabajoFamiliar := none
  /-- [ET 1.3] letra f): intervención en operaciones mercantiles asumiendo el riesgo y ventura. -/
  agenteConRiesgoYVentura : Bool := false
  /-- [ET 1.3] párrafo 2.º de la letra g): el transportista es titular de la autorización
  administrativa. -/
  autorizacionAdministrativa : Bool := false
  /-- [ET 1.3] párrafo 2.º de la letra g): el transportista tiene la propiedad o el poder directo de
  disposición del vehículo comercial de servicio público. -/
  vehiculoPropio : Bool := false
  /-- [ET 1.3] letra g): el trabajo se efectúa en desarrollo de una relación distinta de la del
  apartado 1. -/
  relacionDistintaDeLaDelApartado1 : Bool := false
  deriving Repr, DecidableEq

/-- [ET 1.3] letra g), párrafo 2.º: el transporte queda excluido si concurren la autorización
administrativa de la que el transportista es titular y un vehículo comercial de servicio público de
su propiedad o bajo su poder directo de disposición. -/
def Supuesto.excluidoPorTransporte (s : Supuesto) : Bool :=
  s.autorizacionAdministrativa && s.vehiculoPropio

/-- [ET 1.3] Alguna de las exclusiones del apartado 3 alcanza al supuesto. -/
def Supuesto.excluido (s : Supuesto) : Bool :=
  s.funcionarioPublico || s.personalEstatutarioAlAmparoDeLey || s.prestacionPersonalObligatoria ||
    s.meroCargoDeConsejero || s.amistadBenevolenciaOVecindad ||
    (match s.familiar with
     | some t => t.excluido
     | none => false) ||
    s.agenteConRiesgoYVentura || s.excluidoPorTransporte || s.relacionDistintaDeLaDelApartado1

/-- [ET 1.3] El supuesto está excluido del ámbito regulado por la ley. -/
def Supuesto.Excluido (s : Supuesto) : Prop := s.excluido = true

instance (s : Supuesto) : Decidable s.Excluido := inferInstanceAs (Decidable (_ = true))

/-- [ET 1.3] No estar excluido y reunir las marcas del art. 1.1 deja la prestación dentro del ámbito
de la ley. -/
def Supuesto.DentroDelAmbito (s : Supuesto) : Prop :=
  s.prestacion.EsRelacionLaboral ∧ ¬ s.Excluido

instance (s : Supuesto) : Decidable s.DentroDelAmbito :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 1.1] Un supuesto limpio, con las cuatro marcas del art. 1.1 y sin exclusiones. -/
def prestacionLaboral : Prestacion := ⟨true, true, true, true⟩

/-- [ET 1.3] letra a): el funcionario público queda fuera del ámbito. -/
theorem excluido_por_funcionario (s : Supuesto) (h : s.funcionarioPublico = true) : s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra a), segundo inciso: el personal de la Administración cuya relación se rige por
normas administrativas o estatutarias al amparo de una ley queda fuera. -/
theorem excluido_por_personal_estatutario (s : Supuesto)
    (h : s.personalEstatutarioAlAmparoDeLey = true) : s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra b): las prestaciones personales obligatorias quedan fuera. -/
theorem excluido_por_prestacion_personal_obligatoria (s : Supuesto)
    (h : s.prestacionPersonalObligatoria = true) : s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra c): el mero desempeño del cargo de consejero queda fuera. -/
theorem excluido_por_mero_cargo_de_consejero (s : Supuesto) (h : s.meroCargoDeConsejero = true) :
    s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra d): los trabajos de amistad, benevolencia o buena vecindad quedan fuera. -/
theorem excluido_por_amistad (s : Supuesto) (h : s.amistadBenevolenciaOVecindad = true) :
    s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra e): el trabajo familiar excluido excluye el supuesto. -/
theorem excluido_por_trabajo_familiar (s : Supuesto) (t : TrabajoFamiliar)
    (hf : s.familiar = some t) (h : t.Excluido) : s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, hf, TrabajoFamiliar.Excluido, h]

/-- [ET 1.3] letra f): quien interviene en operaciones mercantiles asumiendo el riesgo y ventura queda
fuera. -/
theorem excluido_por_agencia_con_riesgo (s : Supuesto) (h : s.agenteConRiesgoYVentura = true) :
    s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra g), párrafo 2.º: el transportista con autorización administrativa y vehículo
propio queda fuera. -/
theorem excluido_por_transporte (s : Supuesto) (ha : s.autorizacionAdministrativa = true)
    (hv : s.vehiculoPropio = true) : s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, Supuesto.excluidoPorTransporte, ha, hv]

/-- [ET 1.3] letra g): la relación distinta de la del apartado 1 queda fuera. -/
theorem excluido_por_relacion_distinta (s : Supuesto)
    (h : s.relacionDistintaDeLaDelApartado1 = true) : s.Excluido := by
  simp [Supuesto.Excluido, Supuesto.excluido, h]

/-- [ET 1.3] letra g), párrafo 2.º: sin autorización administrativa no hay exclusión por el transporte,
aunque el vehículo sea propio; el hecho que el precepto exige es la titularidad de la autorización. -/
theorem sin_autorizacion_no_hay_exclusion_por_transporte (s : Supuesto)
    (h : s.autorizacionAdministrativa = false) : s.excluidoPorTransporte = false := by
  simp [Supuesto.excluidoPorTransporte, h]

/-- [ET 1.3] Un supuesto familiar con parentesco dentro del segundo grado, convivencia y sin prueba de
salario: el resultado depende solo de la prueba. -/
def supuestoFamiliar (probado : Bool) : Supuesto where
  prestacion := prestacionLaboral
  familiar := some { parentesco := .pariente 1, convive := true, probadoAsalariado := probado }

/-- [ET 1.3] letra e): el mismo trabajo familiar entra o queda fuera según se demuestre o no la
condición de asalariado; solo el segundo queda excluido del ámbito por el apartado 3. -/
theorem la_prueba_decide_el_ambito :
    ¬ (supuestoFamiliar false).DentroDelAmbito ∧ (supuestoFamiliar true).DentroDelAmbito := by
  decide

/-- [ET 1.3] letra e): la exclusión del trabajo familiar exige convivencia; sin ella, un pariente de
primer grado con las marcas del art. 1.1 está dentro del ámbito. -/
theorem sin_convivencia_no_hay_trabajo_familiar :
    ({ prestacion := prestacionLaboral,
       familiar :=
         some { parentesco := .pariente 1, convive := false, probadoAsalariado := false } } :
        Supuesto).DentroDelAmbito := by
  decide

/-- [ET 1.3] letra a): el personal laboral de la Administración no queda excluido por esta letra, que
solo alcanza a la relación de servicio de funcionarios y a la que una ley regula por normas
administrativas o estatutarias. -/
theorem personal_laboral_de_la_administracion_dentro_del_ambito :
    ({ prestacion := prestacionLaboral } : Supuesto).DentroDelAmbito := by
  decide

/-! ### 1.4 Trabajo en el extranjero -/

/-- Norma que resulta aplicable al trabajo prestado en el extranjero por un trabajador contratado en
España. -/
inductive NormaAplicable where
  /-- [ET 1.4] Legislación laboral española. -/
  | legislacionEspanola
  /-- [ET 1.4] Normas de orden público aplicables en el lugar de trabajo. -/
  | ordenPublicoDelLugarDeTrabajo
  deriving Repr, DecidableEq

/-- [ET 1.4] Trabajo prestado en el extranjero: nacionalidad del trabajador, lugar de contratación,
nacionalidad de la empresa, existencia de normas de orden público en el lugar de trabajo y derechos
económicos anuales en el puesto y en España. -/
structure Destacamento where
  /-- Nacionalidad del trabajador. -/
  nacionalidad : Condicion
  /-- El trabajador fue contratado en España. -/
  contratadoEnEspana : Bool
  /-- La empresa es española. -/
  empresaEspanola : Bool
  /-- Hay normas de orden público en el lugar de trabajo. -/
  hayOrdenPublicoLocal : Bool := false
  /-- Derechos económicos anuales reconocidos en el puesto en el extranjero. -/
  derechosEconomicosEnElPuesto : Nat
  /-- Derechos económicos anuales que corresponderían de trabajar en España. -/
  derechosEconomicosEnEspana : Nat
  deriving Repr, DecidableEq

/-- [ET 1.4] La legislación laboral española se aplica al trabajo de los trabajadores españoles
contratados en España al servicio de empresas españolas en el extranjero. -/
def Destacamento.Aplica (d : Destacamento) : Prop :=
  d.nacionalidad.esEspanol = true ∧ d.contratadoEnEspana = true ∧ d.empresaEspanola = true

instance (d : Destacamento) : Decidable d.Aplica := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [ET 1.4] Normas aplicables: la ley española, que no se desplaza, y además las de orden público del
lugar de trabajo, «sin perjuicio» de ellas.
Caso: un trabajador español contratado en España por una sociedad española que presta servicios en
Argelia: se le aplican la legislación española y las normas de orden público argelinas.
Fuente: ET 1.4 (fuentes/es/BOE-A-2015-11430.md): «sin perjuicio de las normas de orden público
aplicables en el lugar de trabajo». -/
def Destacamento.regimen (d : Destacamento) : List NormaAplicable :=
  (if d.Aplica then [.legislacionEspanola] else []) ++
    (if d.hayOrdenPublicoLocal then [.ordenPublicoDelLugarDeTrabajo] else [])

/-- [ET 1.4] Los derechos económicos garantizados al trabajador desplazado: al menos los que le
corresponderían de trabajar en territorio español, y los del puesto si son mayores. -/
def Destacamento.derechosEconomicosExigibles (d : Destacamento) : Nat :=
  max d.derechosEconomicosEnEspana d.derechosEconomicosEnElPuesto

/-- [ET 1.4] Se aplica al español contratado en España por una empresa española. -/
example : (⟨.espanolDeOrigen, true, true, false, 30000, 28000⟩ : Destacamento).Aplica := by decide

/-- [ET 1.4] No se aplica al trabajador de una empresa extranjera, aunque sea español y se le contrate
en España. -/
example : ¬ (⟨.espanolDeOrigen, true, false, false, 30000, 28000⟩ : Destacamento).Aplica := by decide

/-- [ET 1.4] No se aplica al trabajador extranjero, aunque la empresa sea española. -/
example : ¬ (⟨.extranjero, true, true, false, 30000, 28000⟩ : Destacamento).Aplica := by decide

/-- [ET 1.4] La ley española se aplica sin que la desplace el orden público del lugar: las dos normas
concurren y la española sigue en el régimen aplicable. -/
theorem el_orden_publico_local_no_desplaza_la_ley_espanola (d : Destacamento) (h : d.Aplica) :
    d.regimen = [.legislacionEspanola] ++
        (if d.hayOrdenPublicoLocal then [.ordenPublicoDelLugarDeTrabajo] else []) := by
  simp [Destacamento.regimen, h]

/-- [ET 1.4] Cuando concurren, el régimen tiene dos normas y no una: la española y la de orden público
del lugar de trabajo. -/
theorem el_regimen_del_destacado_tiene_dos_normas :
    (⟨.espanolDeOrigen, true, true, true, 30000, 28000⟩ : Destacamento).regimen =
      [.legislacionEspanola, .ordenPublicoDelLugarDeTrabajo] := by
  decide

/-- [ET 1.4] El trabajador desplazado conserva al menos los derechos económicos que tendría en España,
aunque en el puesto se le reconozcan menos. -/
theorem el_destacado_cobra_al_menos_lo_de_espana (d : Destacamento) :
    d.derechosEconomicosEnEspana ≤ d.derechosEconomicosExigibles :=
  Nat.le_max_left _ _

/-- [ET 1.4] Si en el puesto se reconocen más derechos económicos que en España, se conservan: la
garantía es un mínimo y no un techo. -/
theorem el_destacado_conserva_lo_mejor_del_puesto (d : Destacamento) :
    d.derechosEconomicosEnElPuesto ≤ d.derechosEconomicosExigibles :=
  Nat.le_max_right _ _

/-! ### 1.5 Centro de trabajo -/

/-- [ET 1.5] Centro de trabajo: unidad productiva con organización específica dada de alta como tal
ante la autoridad laboral. -/
structure CentroDeTrabajo where
  /-- Es una unidad productiva con organización específica. -/
  unidadProductivaConOrganizacionEspecifica : Bool
  /-- Está dada de alta como centro de trabajo ante la autoridad laboral. -/
  altaAnteAutoridadLaboral : Bool
  deriving Repr, DecidableEq

/-- [ET 1.5] Es centro de trabajo si concurren la unidad productiva con organización específica y el
alta ante la autoridad laboral. -/
def CentroDeTrabajo.EsCentro (c : CentroDeTrabajo) : Prop :=
  c.unidadProductivaConOrganizacionEspecifica = true ∧ c.altaAnteAutoridadLaboral = true

instance (c : CentroDeTrabajo) : Decidable c.EsCentro := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 1.5] Una unidad productiva con organización específica dada de alta es centro de trabajo. -/
example : CentroDeTrabajo.EsCentro ⟨true, true⟩ := by decide

/-- [ET 1.5] Una unidad productiva sin alta no es centro de trabajo. -/
example : ¬ CentroDeTrabajo.EsCentro ⟨true, false⟩ := by decide

/-- [ET 1.5] El alta es requisito del centro de trabajo: sin ella, el precepto no lo reconoce como tal,
por muy organizada que esté la unidad productiva. -/
theorem sin_alta_no_es_centro (c : CentroDeTrabajo) (h : c.altaAnteAutoridadLaboral = false) :
    ¬ c.EsCentro := by
  simp [CentroDeTrabajo.EsCentro, h]

/-- [ET 1.5] Centro de trabajo en la actividad de trabajo en el mar: el buque, situado en la provincia
de su puerto base. -/
structure CentroEnElMar where
  /-- Está dado de alta como centro de trabajo ante la autoridad laboral. -/
  altaAnteAutoridadLaboral : Bool
  /-- Provincia del puerto base del buque. -/
  provinciaPuertoBase : Nat
  /-- Provincia desde la que faena el buque. -/
  provinciaDondeFaena : Nat
  deriving Repr, DecidableEq

/-- [ET 1.5] El buque es centro de trabajo; el alta solo se le exige si lo dice el criterio.
Caso: un buque con puerto base en Cádiz que faena desde Vigo: con la lectura adoptada es centro de
trabajo y está en Cádiz, aunque no conste alta.
Fuente: ET 1.5, párrafos 1 y 2 (fuentes/es/BOE-A-2015-11430.md). -/
def CentroEnElMar.EsCentro (c : CentroEnElMar) (cr : Criterios := {}) : Prop :=
  cr.elBuquePrecisaAltaComoCentro = false ∨ c.altaAnteAutoridadLaboral = true

instance (c : CentroEnElMar) (cr : Criterios) : Decidable (c.EsCentro cr) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 1.5] El centro de trabajo del buque está en la provincia de su puerto base. -/
def CentroEnElMar.provinciaDelCentro (c : CentroEnElMar) : Nat :=
  c.provinciaPuertoBase

/-- [ET 1.5] El buque es centro de trabajo aunque no conste alta, con la lectura adoptada. -/
example : (⟨false, 18, 36⟩ : CentroEnElMar).EsCentro := by decide

/-- [ET 1.5] Con la lectura que exige el alta, el mismo buque no sería centro de trabajo. -/
example : ¬ (⟨false, 18, 36⟩ : CentroEnElMar).EsCentro { elBuquePrecisaAltaComoCentro := true } :=
  by decide

/-- [ET 1.5] El criterio decide si el buque sin alta es centro de trabajo. -/
theorem el_buque_sin_alta_depende_del_criterio (cr : Criterios)
    (h : cr.elBuquePrecisaAltaComoCentro = true) :
    ¬ (⟨false, 18, 36⟩ : CentroEnElMar).EsCentro cr := by
  simp [CentroEnElMar.EsCentro, h]

/-- [ET 1.5] El centro de trabajo del buque no está donde faena, sino en la provincia de su puerto base:
faenar desde Vigo no traslada a Cádiz el centro de trabajo.
Caso: buque con puerto base en Cádiz (11) que faena desde Vigo (36): el centro de trabajo es de Cádiz.
Fuente: ET 1.5, párrafo 2 (fuentes/es/BOE-A-2015-11430.md): «se considerará como centro de trabajo el
buque, entendiéndose situado en la provincia donde radique su puerto de base». -/
theorem el_buque_no_esta_donde_faena (c : CentroEnElMar)
    (h : c.provinciaDondeFaena ≠ c.provinciaPuertoBase) :
    c.provinciaDelCentro ≠ c.provinciaDondeFaena := by
  intro hh
  exact h (by simpa [CentroEnElMar.provinciaDelCentro] using hh.symm)

/-- [ET 1.5] El mismo buque que faena en su provincia base no plantea conflicto de situación. -/
example : (⟨true, 36, 36⟩ : CentroEnElMar).provinciaDelCentro = 36 := by decide

/-! ## Artículo 2. Relaciones laborales de carácter especial -/

/-! ### 2.1 Catálogo -/

/-- [ET 2.1] Relaciones laborales de carácter especial de las letras vigentes del apartado 1. -/
inductive RelacionEspecial where
  /-- Letra a): personal de alta dirección no incluido en el art. 1.3.c). -/
  | altaDireccion
  /-- Letra b): servicio del hogar familiar. -/
  | hogarFamiliar
  /-- Letra c): penados en las instituciones penitenciarias. -/
  | penados
  /-- Letra d): deportistas profesionales. -/
  | deportistasProfesionales
  /-- Letra e): personas artistas en las artes escénicas, audiovisuales y musicales y quienes realizan
  actividades técnicas o auxiliares necesarias para su desarrollo. -/
  | artistas
  /-- Letra f): quienes intervienen en operaciones mercantiles por cuenta de uno o más empresarios sin
  asumir el riesgo y ventura. -/
  | representantesDeComercio
  /-- Letra g): trabajadores con discapacidad en centros especiales de empleo. -/
  | discapacidadEnCentroEspecialDeEmpleo
  /-- Letra i): menores sometidos a la ejecución de medidas de internamiento por su responsabilidad
  penal. -/
  | menoresInternados
  /-- Letra j): residencia para la formación de especialistas en Ciencias de la Salud. -/
  | residenciaParaFormacionSanitaria
  /-- Letra k): abogados que prestan servicios en despachos de abogados, individuales o colectivos. -/
  | abogadosEnDespacho
  /-- Letra l): cualquier otro trabajo expresamente declarado relación laboral de carácter especial
  por una ley. -/
  | otraDeclaradaPorLey
  deriving Repr, DecidableEq

/-- [ET 2.1] Catálogo de las relaciones laborales de carácter especial vigentes, en el orden de las
letras del apartado 1. -/
def catalogoRelacionesEspeciales : List RelacionEspecial :=
  [.altaDireccion, .hogarFamiliar, .penados, .deportistasProfesionales, .artistas,
   .representantesDeComercio, .discapacidadEnCentroEspecialDeEmpleo, .menoresInternados,
   .residenciaParaFormacionSanitaria, .abogadosEnDespacho, .otraDeclaradaPorLey]

/-- [ET 2.1] Correspondencia entre las letras del texto y las relaciones especiales. La letra h)
(estibadores portuarios) no figura porque el texto consolidado la da por derogada. -/
def letrasDelCatalogo : List (Char × RelacionEspecial) :=
  [('a', .altaDireccion), ('b', .hogarFamiliar), ('c', .penados), ('d', .deportistasProfesionales),
   ('e', .artistas), ('f', .representantesDeComercio), ('g', .discapacidadEnCentroEspecialDeEmpleo),
   ('i', .menoresInternados), ('j', .residenciaParaFormacionSanitaria), ('k', .abogadosEnDespacho),
   ('l', .otraDeclaradaPorLey)]

/-- [ET 2.1] El catálogo tiene once relaciones: las letras a) a g) y h) a l) menos la h), derogada. -/
theorem el_catalogo_tiene_once_relaciones : catalogoRelacionesEspeciales.length = 11 := by decide

/-- [ET 2.1] Ninguna relación aparece dos veces en el catálogo. -/
theorem el_catalogo_no_repite_relaciones : catalogoRelacionesEspeciales.Nodup := by decide

/-- [ET 2.1] La letra h) no está en el catálogo: los estibadores portuarios no son hoy relación
especial por este artículo.
Fuente: ET 2.1.h) «(Derogada)», disposición derogatoria única.b) del Real Decreto-ley 8/2017
(fuentes/es/BOE-A-2015-11430.md). -/
theorem la_letra_h_no_figura : (letrasDelCatalogo.map Prod.fst).all (fun l => l != 'h') = true := by
  decide

/-- [ET 2.1] El alta dirección y el hogar familiar encabezan el catálogo. -/
example : RelacionEspecial.altaDireccion ∈ catalogoRelacionesEspeciales := by decide
example : RelacionEspecial.hogarFamiliar ∈ catalogoRelacionesEspeciales := by decide

/-- [ET 2.1] letra l): una relación solo es especial por esta letra si una ley la declara expresamente
como tal; un reglamento no basta. -/
structure DeclaracionLegal where
  /-- La norma que la declara es una ley. -/
  esLey : Bool
  /-- La declara expresamente relación laboral de carácter especial. -/
  esExpresa : Bool
  deriving Repr, DecidableEq

/-- [ET 2.1] letra l): declaración bastante para que el trabajo sea relación especial. -/
def DeclaracionLegal.Vigente (d : DeclaracionLegal) : Prop :=
  d.esLey = true ∧ d.esExpresa = true

instance (d : DeclaracionLegal) : Decidable d.Vigente := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 2.1] letra l): una ley que lo declara expresamente basta. -/
example : DeclaracionLegal.Vigente ⟨true, true⟩ := by decide

/-- [ET 2.1] letra l): un reglamento no puede crear una relación laboral de carácter especial. -/
example : ¬ DeclaracionLegal.Vigente ⟨false, true⟩ := by decide

/-- [ET 2.1] letra l): hace falta que la declaración sea expresa. -/
example : ¬ DeclaracionLegal.Vigente ⟨true, false⟩ := by decide

/-- [ET 2.1] letra l): la reserva es de ley, de modo que la declaración hecha por un reglamento no hace
especial la relación. -/
theorem un_reglamento_no_crea_relaciones_especiales (d : DeclaracionLegal) (h : d.esLey = false) :
    ¬ d.Vigente := by
  simp [DeclaracionLegal.Vigente, h]

/-- [ET 2.1] letra a): cargo en el consejo de administración de una sociedad, con indicación de si la
actividad se limita a los cometidos inherentes al cargo. -/
structure CargoDeConsejero where
  /-- La actividad en la empresa solo comprende cometidos inherentes al cargo. -/
  soloCometidosInherentes : Bool
  deriving Repr, DecidableEq

/-- [ET 1.3] letra c): el mero cargo de consejero queda excluido del ámbito de la ley. -/
def CargoDeConsejero.ExcluidoDelAmbito (c : CargoDeConsejero) : Prop :=
  c.soloCometidosInherentes = true

/-- [ET 2.1] letra a): quien no se limita a los cometidos del cargo es personal de alta dirección. -/
def CargoDeConsejero.EsAltaDireccion (c : CargoDeConsejero) : Prop :=
  c.soloCometidosInherentes = false

instance (c : CargoDeConsejero) : Decidable c.ExcluidoDelAmbito :=
  inferInstanceAs (Decidable (_ = true))

instance (c : CargoDeConsejero) : Decidable c.EsAltaDireccion :=
  inferInstanceAs (Decidable (_ = false))

/-- [ET 2.1] letra a) y [ET 1.3] letra c) son excluyentes: el mismo consejero no puede estar excluido
del ámbito y ser, a la vez, personal de alta dirección.
Caso: un vocal que solo asiste a los consejos está excluido; un consejero delegado con funciones
ejecutivas es alta dirección y no está excluido.
Fuente: ET 2.1.a), que remite al personal de alta dirección «no incluido en el artículo 1.3.c)»
(fuentes/es/BOE-A-2015-11430.md). -/
theorem consejero_o_alta_direccion (c : CargoDeConsejero) :
    (c.ExcluidoDelAmbito ∧ ¬ c.EsAltaDireccion) ∨ (c.EsAltaDireccion ∧ ¬ c.ExcluidoDelAmbito) := by
  cases c with
  | mk solo =>
    cases solo
    · exact Or.inr ⟨rfl, by decide⟩
    · exact Or.inl ⟨rfl, by decide⟩

/-- [ET 2.1] letra f) frente a [ET 1.3] letra f): el representante de comercio que no asume el riesgo y
ventura es relación especial; el que lo asume queda excluido del ámbito. -/
structure RepresentanteComercial where
  /-- Asume personalmente el riesgo y ventura de la operación. -/
  asumeRiesgoYVentura : Bool
  deriving Repr, DecidableEq

/-- [ET 1.3] letra f): el representante que asume el riesgo y ventura queda excluido del ámbito. -/
def RepresentanteComercial.Excluido (r : RepresentanteComercial) : Prop :=
  r.asumeRiesgoYVentura = true

/-- [ET 2.1] letra f): sin riesgo y ventura, la relación es especial. -/
def RepresentanteComercial.EsRelacionEspecial (r : RepresentanteComercial) : Prop :=
  r.asumeRiesgoYVentura = false

instance (r : RepresentanteComercial) : Decidable r.Excluido :=
  inferInstanceAs (Decidable (_ = true))

instance (r : RepresentanteComercial) : Decidable r.EsRelacionEspecial :=
  inferInstanceAs (Decidable (_ = false))

/-- [ET 2.1] letra f) frente a [ET 1.3] letra f): el riesgo y ventura decide entre exclusión y relación
especial, y nunca se dan las dos a la vez.
Fricción: las dos letras f) nombran la misma actividad (intervenir en operaciones mercantiles por cuenta
de uno o más empresarios) y reparten conjuntos complementarios según el riesgo y ventura.
Caso: un comisionista que responde personalmente del buen fin de la operación está excluido por el art.
1.3.f); el que solo cobra comisión sin responder no, y es relación especial del art. 2.1.f).
Fuente: ET 1.3.f) y 2.1.f) (fuentes/es/BOE-A-2015-11430.md). -/
theorem el_riesgo_decide_entre_exclusion_y_relacion_especial (r : RepresentanteComercial) :
    (r.Excluido ∧ ¬ r.EsRelacionEspecial) ∨ (r.EsRelacionEspecial ∧ ¬ r.Excluido) := by
  cases r with
  | mk riesgo =>
    cases riesgo
    · exact Or.inr ⟨rfl, by decide⟩
    · exact Or.inl ⟨rfl, by decide⟩

/-! ### 2.2 Derechos básicos de la Constitución -/

/-- [ET 2.2] Derechos básicos de la Constitución que la regulación de las relaciones especiales ha de
respetar. La lista es una selección del modelo: el precepto no los enumera.
Interpretación: se toman los derechos que la Constitución reconoce en el ámbito del trabajo y de la
persona del trabajador (igualdad, dignidad, tutela judicial, integridad, intimidad, libertad de
expresión, libertad sindical, huelga, trabajo y libre elección de profesión, negociación colectiva).
Caso: una regulación de la relación especial de alta dirección que excluyera la libertad sindical del
art. 28.1 no sería respetuosa con el art. 2.2; una que solo ordene el régimen de disponibilidad
horaria, sí.
Fuente: CE arts. 10.1, 14, 15, 18, 20.1, 24.1, 28.1, 28.2, 35.1 y 37.1
(fuentes/es/BOE-A-1978-31229.md). -/
def derechosBasicos : List Derecho :=
  [{ articulo := 10, apartado := some 1 }, { articulo := 14 }, { articulo := 15 }, { articulo := 18 },
   { articulo := 20, apartado := some 1 }, { articulo := 24, apartado := some 1 },
   { articulo := 28, apartado := some 1 }, { articulo := 28, apartado := some 2 },
   { articulo := 35, apartado := some 1 }, { articulo := 37, apartado := some 1 }]

/-- [ET 2.2] Regulación de una relación laboral de carácter especial, con los derechos básicos que
excluye. -/
structure RegulacionEspecial where
  /-- Derechos básicos que la regulación excluye o no reconoce. -/
  excluye : List Derecho
  deriving Repr, DecidableEq

/-- [ET 2.2] La regulación respeta los derechos básicos si no excluye ninguno de ellos. -/
def RegulacionEspecial.Respetuosa (r : RegulacionEspecial) : Prop :=
  derechosBasicos.all (fun d => !(estaEn d r.excluye)) = true

instance (r : RegulacionEspecial) : Decidable r.Respetuosa :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 2.2] Una regulación que no excluye ningún derecho básico es respetuosa. -/
example : RegulacionEspecial.Respetuosa { excluye := [] } := by decide

/-- [ET 2.2] Excluir la libertad sindical del art. 28.1 hace que la regulación no sea respetuosa. -/
example : ¬ RegulacionEspecial.Respetuosa { excluye := [{ articulo := 28, apartado := some 1 }] } :=
  by decide

/-- [ET 2.2] Excluir un derecho que no está en la lista de básicos no afecta a esta comprobación. -/
example : RegulacionEspecial.Respetuosa { excluye := [{ articulo := 149, apartado := some 1 }] } :=
  by decide

/-- [ET 2.2] La regulación respeta los derechos básicos exactamente cuando no excluye ninguno. -/
theorem respetuosa_iff (r : RegulacionEspecial) :
    r.Respetuosa ↔ ∀ d ∈ derechosBasicos, estaEn d r.excluye = false := by
  unfold RegulacionEspecial.Respetuosa
  rw [List.all_eq_true]
  constructor
  · intro h d hd
    have := h d hd
    simpa using this
  · intro h d hd
    simp [h d hd]

/-- [ET 2.2] Excluir la huelga del art. 28.2 basta para que la regulación de la relación especial no sea
respetuosa: el apartado no admite una regulación que prescinda de un derecho básico. -/
theorem excluir_la_huelga_no_es_respetuoso (r : RegulacionEspecial)
    (h : estaEn { articulo := 28, apartado := some 2 } r.excluye = true) : ¬ r.Respetuosa := by
  rw [respetuosa_iff]
  intro hc
  have := hc { articulo := 28, apartado := some 2 } (by decide)
  simp [h] at this

/-- [ET 2.2] La exigencia vale para todas las relaciones especiales del catálogo: una regulación
respetuosa lo es cualquiera que sea la relación que regule. -/
theorem toda_relacion_especial_tiene_la_misma_exigencia (r : RegulacionEspecial) (h : r.Respetuosa)
    (_relacion : RelacionEspecial) : r.Respetuosa :=
  h

/-! ## Artículo 3. Fuentes de la relación laboral -/

/-! ### 3.1 Fuentes -/

/-- [ET 3.1] Fuentes de los derechos y obligaciones de la relación laboral: disposiciones legales y
reglamentarias del Estado, convenios colectivos, voluntad de las partes y usos y costumbres locales y
profesionales. -/
inductive Fuente where
  /-- Letra a): disposiciones legales y reglamentarias del Estado. -/
  | disposicionesLegalesYReglamentarias
  /-- Letra b): convenio colectivo. -/
  | convenioColectivo
  /-- Letra c): voluntad de las partes manifestada en el contrato de trabajo. -/
  | contratoDeTrabajo
  /-- Letra d): usos y costumbres locales y profesionales. -/
  | usosYCostumbres
  deriving Repr, DecidableEq

/-- [ET 3.1] Signo de una condición pactada respecto de la disposición legal o el convenio que regula
la materia. -/
inductive Signo where
  /-- Condición menos favorable o contraria a la ley o al convenio. -/
  | enPerjuicio
  /-- Condición igual a la legal o convencional. -/
  | igual
  /-- Condición más favorable para el trabajador. -/
  | masFavorable
  deriving Repr, DecidableEq

/-- [ET 3.1] letra c): la condición pactada es válida salvo que sea menos favorable o contraria a las
disposiciones legales y al convenio. -/
def Signo.Valido : Signo → Bool
  | .enPerjuicio => false
  | .igual | .masFavorable => true

/-- [ET 3.1] letra c): cláusula del contrato con su signo respecto de la ley y el convenio. -/
structure Clausula where
  /-- Signo de la condición pactada. -/
  signo : Signo
  deriving Repr, DecidableEq

/-- [ET 3.1] letra c): la cláusula es válida si no es menos favorable ni contraria. -/
def Clausula.Valida (c : Clausula) : Prop := c.signo.Valido = true

instance (c : Clausula) : Decidable c.Valida := inferInstanceAs (Decidable (_ = true))

/-- [ET 3.1] letra c): contrato de trabajo con su objeto y sus cláusulas. -/
structure Contrato where
  /-- El objeto del contrato es lícito. -/
  objetoLicito : Bool
  /-- Cláusulas del contrato. -/
  clausulas : List Clausula
  deriving Repr, DecidableEq

/-- [ET 3.1] letra c): el contrato es válido si su objeto es lícito y ninguna cláusula empeora la ley o
el convenio.
Interpretación: el precepto anula la condición menos favorable, no necesariamente el contrato entero,
que permanece válido en lo restante y se completa con los preceptos adecuados.
Caso: un contrato con una cláusula de salario inferior al del convenio conserva el resto del
articulado y se completa con el salario convencional.
Fuente: ET 3.1.c) y 9.1 (fuentes/es/BOE-A-2015-11430.md): «si resultase nula solo una parte del
contrato de trabajo, este permanecerá válido en lo restante, y se entenderá completado con los
preceptos jurídicos adecuados conforme a lo dispuesto en el artículo 3.1». -/
def Contrato.Valido (c : Contrato) : Prop :=
  c.objetoLicito = true ∧ c.clausulas.all (fun cl => cl.signo.Valido) = true

instance (c : Contrato) : Decidable c.Valido := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 3.1] letra c): un contrato con objeto lícito y una cláusula más favorable es válido: la
autonomía de la voluntad puede mejorar lo legal y lo convencional. -/
example : Contrato.Valido ⟨true, [⟨.masFavorable⟩, ⟨.igual⟩]⟩ := by decide

/-- [ET 3.1] letra c): una cláusula en perjuicio del trabajador hace inválido el contrato. -/
example : ¬ Contrato.Valido ⟨true, [⟨.igual⟩, ⟨.enPerjuicio⟩]⟩ := by decide

/-- [ET 3.1] letra c): un objeto ilícito hace inválido el contrato aunque las cláusulas mejoren la
ley. -/
example : ¬ Contrato.Valido ⟨false, [⟨.masFavorable⟩]⟩ := by decide

/-- [ET 3.1] letra c): ninguna cláusula puede empeorar la ley o el convenio, por más que el resto del
contrato sea impecable. -/
theorem una_clausula_en_perjuicio_invalida_el_contrato (c : Contrato) (cl : Clausula)
    (h : cl ∈ c.clausulas) (hm : cl.signo = .enPerjuicio) : ¬ c.Valido := by
  intro hv
  have := hv.2
  rw [List.all_eq_true] at this
  have := this cl h
  simp [Signo.Valido, hm] at this

/-- [ET 3.1] letra c): la voluntad de las partes solo puede mejorar; una cláusula más favorable es
válida aunque la materia esté regulada por convenio. -/
theorem la_voluntad_de_las_partes_puede_mejorar (cl : Clausula) (h : cl.signo = .masFavorable) :
    cl.Valida := by
  simp [Clausula.Valida, Signo.Valido, h]

/-- [ET 3.1] letra d): los usos y costumbres locales y profesionales son fuente, pero supletorios. La
regla de aplicación está en el art. 3.4. -/
example : (Fuente.usosYCostumbres == Fuente.usosYCostumbres) = true := by decide

/-! ### 3.2 Jerarquía normativa -/

/-- [ET 3.2] Disposición reglamentaria: desarrolla los preceptos de una norma de rango superior y puede
o no establecer condiciones de trabajo distintas de las de la ley que desarrolla. -/
structure Reglamento where
  /-- Desarrolla preceptos de una norma de rango superior. -/
  desarrollaNormaDeRangoSuperior : Bool
  /-- Establece condiciones de trabajo distintas de las de la ley que desarrolla. -/
  estableceCondicionesDistintas : Bool
  deriving Repr, DecidableEq

/-- [ET 3.2] El reglamento es válido si desarrolla una norma de rango superior y no establece
condiciones de trabajo distintas de las de la ley que desarrolla. -/
def Reglamento.Valido (r : Reglamento) : Prop :=
  r.desarrollaNormaDeRangoSuperior = true ∧ r.estableceCondicionesDistintas = false

instance (r : Reglamento) : Decidable r.Valido := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 3.2] El reglamento que desarrolla la ley sin apartarse de ella es válido. -/
example : Reglamento.Valido ⟨true, false⟩ := by decide

/-- [ET 3.2] El reglamento que fija condiciones distintas de las de la ley no es válido, aunque la
desarrolle. -/
example : ¬ Reglamento.Valido ⟨true, true⟩ := by decide

/-- [ET 3.2] Sin desarrollo de la norma de rango superior tampoco hay reglamento válido. -/
example : ¬ Reglamento.Valido ⟨false, false⟩ := by decide

/-- [ET 3.2] El principio de jerarquía normativa impide al reglamento fijar condiciones de trabajo
distintas de las de la ley: la validez decae aunque el reglamento desarrolle la ley. -/
theorem el_reglamento_no_puede_cambiar_la_ley (r : Reglamento)
    (h : r.estableceCondicionesDistintas = true) : ¬ r.Valido := by
  simp [Reglamento.Valido, h]

/-- [ET 3.2] El reglamento no tiene rango de ley, de modo que tampoco puede ser la norma que fije
condiciones de trabajo distintas de las legales. -/
theorem el_reglamento_no_tiene_rango_de_ley : TipoNorma.reglamento.rangoDeLey = false := by decide

/-- [ET 3.2] Un reglamento válido se limita a desarrollar: ni deroga ni modifica la ley desarrollada. -/
theorem reglamento_valido_solo_desarrolla (r : Reglamento) (h : r.Valido) :
    r.desarrollaNormaDeRangoSuperior = true ∧ r.estableceCondicionesDistintas = false :=
  h

/-! ### 3.3 Norma más favorable -/

/-- Concepto cuantificable de una norma laboral, con su importe en cómputo anual. -/
structure Concepto where
  /-- Identificador del concepto. -/
  nombre : Nat
  /-- Importe anual del concepto. -/
  importeAnual : Nat
  deriving Repr, DecidableEq

/-- Norma laboral en conflicto con otra: sus conceptos cuantificables, sus mejoras no cuantificables y
si respeta los mínimos de derecho necesario. -/
structure NormaCuantificable where
  /-- Identificador de la norma. -/
  nombre : Nat
  /-- Conceptos cuantificables y su importe anual. -/
  conceptos : List Concepto
  /-- Mejoras no cuantificables (descansos, categoría, horario), como parámetro del caso. -/
  mejorasCualitativas : Nat := 0
  /-- Respeta en todo caso los mínimos de derecho necesario. -/
  respetaMinimos : Bool := true
  deriving Repr, DecidableEq

/-- [ET 3.3] Cómputo anual de los conceptos cuantificables de la norma. -/
def NormaCuantificable.totalAnual (n : NormaCuantificable) : Nat :=
  (n.conceptos.map Concepto.importeAnual).sum

/-- [ET 3.3] «Lo más favorable para el trabajador apreciado en su conjunto, y en cómputo anual,
respecto de los conceptos cuantificables»: la norma `a` es al menos tan favorable como `b` si su total
anual no baja del de `b` y, cuando el criterio lo exige, tampoco empeora las mejoras no
cuantificables. Las mejoras no cuantificables no se convierten en dinero: se comparan como recuento,
porque el texto no da cifras.
Caso: dos convenios, uno que paga 1.000 € más al año y otro que da cinco días más de vacaciones: con
el criterio por defecto decide el importe y con el alternativo también cuenta el descanso.
Fuente: ET 3.3 (fuentes/es/BOE-A-2015-11430.md). -/
def NormaCuantificable.masFavorable (a b : NormaCuantificable) (c : Criterios := {}) : Prop :=
  b.totalAnual ≤ a.totalAnual ∧
    (c.laComparacionDel33IncluyeLoNoCuantificable = false ∨
      b.mejorasCualitativas ≤ a.mejorasCualitativas)

instance (a b : NormaCuantificable) (c : Criterios) : Decidable (a.masFavorable b c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 3.3] La norma que se aplica: la más favorable de las dos, apreciada en su conjunto. -/
def NormaCuantificable.aplicada (a b : NormaCuantificable) (c : Criterios := {}) :
    NormaCuantificable :=
  if a.masFavorable b c then a else b

/-- [ET 3.3] Norma con dos conceptos que gana por total aunque pierda en uno de ellos. -/
def normaGanadora : NormaCuantificable :=
  { nombre := 1,
    conceptos := [{ nombre := 1, importeAnual := 50 }, { nombre := 2, importeAnual := 100 }] }

/-- [ET 3.3] Norma con el concepto primero mejor pagado pero peor total. -/
def normaDelConcepto : NormaCuantificable :=
  { nombre := 2,
    conceptos := [{ nombre := 1, importeAnual := 100 }, { nombre := 2, importeAnual := 0 }] }

/-- [ET 3.3] El cómputo es anual y por totales: la norma ganadora suma 150 y la otra 100. -/
example : normaGanadora.totalAnual = 150 ∧ normaDelConcepto.totalAnual = 100 := by decide

/-- [ET 3.3] Se aplica la norma más favorable apreciada en su conjunto, que es la del total mayor. -/
example : (normaGanadora.aplicada normaDelConcepto).nombre = 1 := by decide

/-- [ET 3.3] «Apreciado en su conjunto» no autoriza a tomar de cada norma el concepto mejor pagado: se
aplica entera la norma del total mayor, con su concepto primero peor pagado.
Caso: el trabajador cobra 50 en el concepto 1 porque la norma aplicada, apreciada en conjunto, paga
150 frente a 100, y no puede quedarse con los 100 del concepto 1 de la otra norma.
Fuente: ET 3.3 (fuentes/es/BOE-A-2015-11430.md): «se resolverán mediante la aplicación de lo más
favorable para el trabajador apreciado en su conjunto». -/
theorem no_se_puede_escoger_concepto_a_concepto :
    (normaGanadora.aplicada normaDelConcepto).conceptos = normaGanadora.conceptos := by
  decide

/-- [ET 3.3] La norma aplicada es la de mayor cómputo anual de las dos: la comparación no deja fuera a
ninguna. -/
theorem la_aplicada_es_la_del_total_mayor (a b : NormaCuantificable) (c : Criterios) :
    a.totalAnual ≤ (a.aplicada b c).totalAnual ∧ b.totalAnual ≤ (a.aplicada b c).totalAnual := by
  unfold NormaCuantificable.aplicada
  split
  · rename_i h
    exact ⟨Nat.le_refl _, h.1⟩
  · rename_i h
    have hmejor : ¬ a.masFavorable b c := h
    have hcual : c.laComparacionDel33IncluyeLoNoCuantificable = false ∨
        b.mejorasCualitativas ≤ a.mejorasCualitativas := by
      cases c with
      | mk alta incluye => cases incluye <;> simp
    have hnoLe : ¬ b.totalAnual ≤ a.totalAnual := fun hle => hmejor ⟨hle, hcual⟩
    exact ⟨by omega, Nat.le_refl _⟩

/-- [ET 3.3] Los mínimos de derecho necesario se respetan en todo caso: la norma aplicada los respeta
siempre que las dos en conflicto los respeten. -/
theorem la_aplicada_respeta_los_minimos (a b : NormaCuantificable) (c : Criterios)
    (ha : a.respetaMinimos = true) (hb : b.respetaMinimos = true) :
    (a.aplicada b c).respetaMinimos = true := by
  unfold NormaCuantificable.aplicada
  split
  · exact ha
  · exact hb

/-- [ET 3.3] Norma que paga más al año y no mejora las condiciones no cuantificables. -/
def normaConMasImporte : NormaCuantificable :=
  { nombre := 3, conceptos := [{ nombre := 1, importeAnual := 200 }], mejorasCualitativas := 0 }

/-- [ET 3.3] Norma que paga menos al año y mejora las condiciones no cuantificables. -/
def normaConMasDescanso : NormaCuantificable :=
  { nombre := 4, conceptos := [{ nombre := 1, importeAnual := 100 }], mejorasCualitativas := 5 }

/-- [ET 3.3] Con la lectura por defecto manda el cómputo anual: la norma que paga más es la más
favorable, aunque empeore las condiciones no cuantificables. -/
example : normaConMasImporte.masFavorable normaConMasDescanso := by decide

/-- [ET 3.3] Con la lectura que mete en el juicio de conjunto lo no cuantificable, una norma que paga
más pero empeora las condiciones no es «más favorable». -/
example : ¬ normaConMasImporte.masFavorable normaConMasDescanso
    { laComparacionDel33IncluyeLoNoCuantificable := true } := by
  decide

/-- [ET 3.3] El criterio cambia el resultado de la comparación para el mismo par de normas: eso es lo
que el texto deja abierto al limitar el cómputo anual a «los conceptos cuantificables». -/
theorem el_criterio_cambia_el_resultado (c : Criterios) :
    (c.laComparacionDel33IncluyeLoNoCuantificable = false →
        normaConMasImporte.masFavorable normaConMasDescanso c) ∧
      (c.laComparacionDel33IncluyeLoNoCuantificable = true →
        ¬ normaConMasImporte.masFavorable normaConMasDescanso c) := by
  cases c with
  | mk alta incluye => cases incluye <;> decide

/-! ### 3.4 Usos y costumbres -/

/-- [ET 3.4] Uso o costumbre: local o profesional, con disposición legal, convencional o contractual
que regule la materia y con recepción o remisión expresa. -/
structure UsoYCostumbre where
  /-- El uso es local o profesional. -/
  localOProfesional : Bool
  /-- Hay disposición legal, convencional o contractual que regula la materia. -/
  hayDisposicionLegalConvencionalOContractual : Bool
  /-- El uso cuenta con recepción o remisión expresa. -/
  recepcionORemisionExpresa : Bool := false
  deriving Repr, DecidableEq

/-- [ET 3.4] El uso se aplica si es local o profesional y, o bien cuenta con recepción o remisión
expresa, o bien no hay disposición legal, convencional o contractual que regule la materia. -/
def UsoYCostumbre.Aplicable (u : UsoYCostumbre) : Prop :=
  u.localOProfesional = true ∧
    (u.recepcionORemisionExpresa = true ∨ u.hayDisposicionLegalConvencionalOContractual = false)

instance (u : UsoYCostumbre) : Decidable u.Aplicable := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 3.4] El uso local que cubre una materia sin disposición que la regule se aplica. -/
example : UsoYCostumbre.Aplicable ⟨true, false, false⟩ := by decide

/-- [ET 3.4] El uso que choca con un convenio no se aplica mientras no haya recepción o remisión
expresa. -/
example : ¬ UsoYCostumbre.Aplicable ⟨true, true, false⟩ := by decide

/-- [ET 3.4] Con recepción o remisión expresa, el uso se aplica aunque haya convenio. -/
example : UsoYCostumbre.Aplicable ⟨true, true, true⟩ := by decide

/-- [ET 3.1] letra d): un uso que no es local ni profesional no es fuente de la relación laboral. -/
example : ¬ UsoYCostumbre.Aplicable ⟨false, false, true⟩ := by decide

/-- [ET 3.4] Los usos y costumbres son supletorios: sin recepción o remisión expresa, no desplazan a
la disposición legal, convencional o contractual. -/
theorem el_uso_no_deroga_el_convenio (u : UsoYCostumbre)
    (hd : u.hayDisposicionLegalConvencionalOContractual = true)
    (hr : u.recepcionORemisionExpresa = false) : ¬ u.Aplicable := by
  simp [UsoYCostumbre.Aplicable, hd, hr]

/-- [ET 3.4] La recepción o remisión expresa hace aplicable el uso aunque exista convenio. -/
theorem la_remision_expresa_hace_aplicable_el_uso (u : UsoYCostumbre)
    (hl : u.localOProfesional = true) (hr : u.recepcionORemisionExpresa = true) : u.Aplicable := by
  simp [UsoYCostumbre.Aplicable, hl, hr]

/-- [ET 3.4] Sin recepción ni remisión, el uso solo entra donde no hay norma legal, convencional ni
contractual: es la regla de supletoriedad y no una preferencia del uso. -/
theorem el_uso_solo_entra_sin_disposicion (u : UsoYCostumbre) (hl : u.localOProfesional = true)
    (hd : u.hayDisposicionLegalConvencionalOContractual = true) : u.Aplicable ↔
      u.recepcionORemisionExpresa = true := by
  simp [UsoYCostumbre.Aplicable, hl, hd]

/-! ### 3.5 Indisponibilidad de derechos -/

/-- [ET 3.5] Origen del derecho del trabajador, a efectos de su disponibilidad. -/
inductive OrigenDelDerecho where
  /-- Reconocido por una disposición legal de derecho necesario. -/
  | deLeyDeDerechoNecesario
  /-- Reconocido como indisponible por convenio colectivo. -/
  | deConvenioIndisponible
  /-- Reconocido por convenio colectivo sin declaración de indisponibilidad. -/
  | deConvenioDisponible
  /-- Reconocido por el contrato. -/
  | deContrato
  deriving Repr, DecidableEq

/-- [ET 3.5] El derecho es indisponible si lo reconoce una disposición legal de derecho necesario o si
el convenio colectivo lo declara indisponible. -/
def OrigenDelDerecho.indisponible : OrigenDelDerecho → Bool
  | .deLeyDeDerechoNecesario | .deConvenioIndisponible => true
  | .deConvenioDisponible | .deContrato => false

/-- [ET 3.5] Acto de disposición del trabajador sobre un derecho, antes o después de adquirirlo. -/
structure Disposicion where
  /-- Origen del derecho sobre el que se dispone. -/
  origen : OrigenDelDerecho
  /-- La disposición se hace antes de adquirir el derecho. -/
  antesDeAdquirirlo : Bool
  deriving Repr, DecidableEq

/-- [ET 3.5] La disposición es válida solo si el derecho es disponible. -/
def Disposicion.Valida (d : Disposicion) : Prop := d.origen.indisponible = false

instance (d : Disposicion) : Decidable d.Valida := inferInstanceAs (Decidable (_ = false))

/-- [ET 3.5] No se puede disponer válidamente de un derecho de derecho necesario, ni antes ni después de
adquirirlo: el momento es indiferente. -/
example : ¬ Disposicion.Valida ⟨.deLeyDeDerechoNecesario, true⟩ := by decide
example : ¬ Disposicion.Valida ⟨.deLeyDeDerechoNecesario, false⟩ := by decide

/-- [ET 3.5] Tampoco de un derecho que el convenio declara indisponible, aunque no sea de ley. -/
example : ¬ Disposicion.Valida ⟨.deConvenioIndisponible, false⟩ := by decide

/-- [ET 3.5] El trabajador sí puede disponer de un derecho que solo reconoce el contrato. -/
example : Disposicion.Valida ⟨.deContrato, false⟩ := by decide

/-- [ET 3.5] La prohibición de disponer no depende del momento: el acto es inválido antes y después de
la adquisición del derecho indisponible. -/
theorem indisponible_antes_y_despues (o : OrigenDelDerecho) (h : o.indisponible = true) :
    ¬ Disposicion.Valida ⟨o, true⟩ ∧ ¬ Disposicion.Valida ⟨o, false⟩ := by
  constructor <;> simp [Disposicion.Valida, h]

/-- [ET 3.5] La segunda frase es autónoma: el convenio colectivo puede declarar indisponible un derecho
que la ley deja disponible, y desde entonces el trabajador no puede disponer de él. -/
theorem el_convenio_puede_anadir_indisponibilidad :
    Disposicion.Valida ⟨.deConvenioDisponible, false⟩ ∧
      ¬ Disposicion.Valida ⟨.deConvenioIndisponible, false⟩ := by
  decide

/-- [ET 3.5] La renuncia a un derecho disponible no la prohíbe el precepto: la indisponibilidad es la
excepción y se ciñe a los derechos de derecho necesario y a los que el convenio declara
indisponibles. -/
theorem la_renuncia_de_un_derecho_disponible_es_valida (o : OrigenDelDerecho)
    (h : o.indisponible = false) : Disposicion.Valida ⟨o, false⟩ := by
  simpa [Disposicion.Valida] using h

/-! ## Propuestas para el núcleo -/

/-!
`Parentesco` (grados de consanguinidad, afinidad y adopción), `OrigenDelDerecho` como origen de la
disponibilidad del art. 3.5 y `NormaCuantificable` (comparación de normas por total anual) los usa hoy
solo este módulo, por lo que viven aquí. Si los títulos siguientes del Estatuto los necesitan —el art.
4.2.c) y el 17 sobre no discriminación, el 33 sobre garantías salariales y el 82 sobre contenido de los
convenios trabajan con la misma noción de norma en conflicto—, procede subirlos a `Nucleo/` con estas
mismas definiciones.
-/
