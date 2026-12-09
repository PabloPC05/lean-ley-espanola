import LeyEspanola.LGT.Tipos

/-!
# Título I de la Ley 58/2003, General Tributaria: principios y fuentes (arts. 1-16)

Formaliza el título I de la Ley 58/2003, de 17 de diciembre, General Tributaria, sobre el texto
consolidado de `fuentes/es/BOE-A-2003-23186.md` (BOE-A-2003-23186, última actualización del BOE de 25
de noviembre de 2026, líneas 220-421). El vocabulario común de importes, fechas y clases de tributo
está en `LeyEspanola.LGT.Tipos`. Todos los predicados son funciones `Bool`, de modo que cada caso se
comprueba con `decide`, y las lecturas proposicionales de las tres reglas más discutidas llevan su
instancia `Decidable`.

Se formaliza:

* [LGT 1.1] el ámbito de aplicación de la ley a todas las Administraciones tributarias, los títulos del
  art. 149.1 de la Constitución a que responde (1.ª, 8.ª, 14.ª y 18.ª) y el respeto a las leyes del
  Convenio y del Concierto Económico de la Comunidad Foral de Navarra y de los Territorios Históricos
  del País Vasco;
* [LGT 1.2] la asistencia mutua: sus cuatro clases de acciones (asistencia, colaboración, cooperación y
  otras de naturaleza análoga), sus tres sentidos (prestar, recibir, desarrollar), sus tres contrapartes
  (Unión Europea, entidades internacionales o supranacionales y otros Estados) y su título competencial
  propio del art. 149.1.3.ª de la Constitución, distinto del de la ley;
* [LGT 2.1] el concepto de tributo por sus cuatro notas (ingreso público, prestación pecuniaria, exigida
  por una Administración pública y consecuencia del supuesto de hecho al que la ley vincula el deber de
  contribuir) y sus tres fines, con la obtención de ingresos como fin primordial;
* [LGT 2.2] la clasificación en tasas [LGT 2.2.a], contribuciones especiales [LGT 2.2.b] e impuestos
  [LGT 2.2.c], con los requisitos que el artículo exige a cada hecho imponible y la regla de que la clase
  no depende de la denominación;
* [LGT 3.1] los siete principios de la ordenación del sistema y la prohibición de cualquier instrumento
  extraordinario de regularización fiscal que minore la deuda tributaria devengada;
* [LGT 3.2] los cuatro principios de la aplicación del sistema tributario;
* [LGT 4.1] la potestad originaria, exclusiva del Estado y mediante ley; [LGT 4.2] la potestad derivada
  de las comunidades autónomas y de las entidades locales y [LGT 4.3] la de las demás entidades de
  derecho público, que solo pueden exigir tributos cuando una ley lo determine;
* [LGT 5.1] la integración de la Administración tributaria por los órganos y entidades que desarrollan
  funciones de los títulos III a VII; [LGT 5.2] la atribución al Ministerio de Economía y Hacienda —salvo lo
  que una ley encomiende expresamente a otro órgano o entidad— y a la Agencia Estatal de Administración
  Tributaria, con las dos excepciones del art. 217 y del capítulo IV del título V; [LGT 5.3] las competencias
  de las comunidades autónomas y de las entidades locales y, en su párrafo segundo, la atribución a la
  Agencia Estatal de Administración Tributaria de las competencias en materia de aplicación de los tributos
  derivadas o atribuidas por la normativa sobre asistencia mutua;
  [LGT 5.4] los acuerdos de colaboración entre el Estado, las comunidades autónomas y las ciudades con
  Estatuto de Autonomía y [LGT 5.5] las fórmulas de colaboración entre entidades locales y de estas con
  el Estado o las comunidades autónomas;
* [LGT 6] el carácter reglado y la doble impugnabilidad, administrativa y jurisdiccional, de la potestad
  reglamentaria y de los actos de aplicación de los tributos y de imposición de sanciones;
* [LGT 7.1] las cinco letras del catálogo de fuentes, su orden de prelación y los requisitos de la orden
  ministerial de desarrollo, con la exigencia de que la propia ley autorice su desarrollo directo;
  [LGT 7.2] el carácter supletorio de las disposiciones generales del derecho administrativo y de los
  preceptos del derecho común;
* [LGT 8] el catálogo completo de materias reservadas a ley, letra por letra: [LGT 8.a] delimitación del
  hecho imponible, del devengo, de las bases y del tipo y demás elementos determinantes de la cuantía, y
  presunciones que no admiten prueba en contrario; [LGT 8.b] pagos a cuenta y su importe máximo;
  [LGT 8.c] obligados tributarios del art. 35.2 y responsables; [LGT 8.d] exenciones, reducciones,
  bonificaciones, deducciones y demás beneficios o incentivos; [LGT 8.e] recargos e intereses de demora;
  [LGT 8.f] plazos de prescripción y caducidad y causas de interrupción de la prescripción;
  [LGT 8.g] infracciones y sanciones; [LGT 8.h] declaraciones y autoliquidaciones; [LGT 8.i]
  consecuencias del incumplimiento sobre la eficacia de los actos o negocios; [LGT 8.j] obligaciones
  entre particulares; [LGT 8.k] condonación, moratorias y quitas; [LGT 8.l] actos reclamables en vía
  económico-administrativa y [LGT 8.m] intervenciones tributarias permanentes;
* [LGT 9.1] la identificación expresa de las normas tributarias en el título y en la rúbrica y
  [LGT 9.2] la relación completa de normas derogadas y la nueva redacción de las modificadas;
* [LGT 10.1] la entrada en vigor a los veinte días naturales de la completa publicación si no se dispone
  otra cosa y la vigencia por plazo indefinido salvo plazo determinado; [LGT 10.2] la irretroactividad
  salvo que la propia norma disponga lo contrario, la aplicación a los tributos sin período impositivo
  devengados a partir de la entrada en vigor y a los demás cuyo período se inicie desde ese momento, y la
  retroactividad de las normas sobre infracciones, sanciones y recargos respecto de los actos no firmes
  cuando resulten más favorables;
* [LGT 11] los criterios de sujeción: el que establezca la ley y, en su defecto, la residencia para los
  tributos de carácter personal y la territorialidad para los demás;
* [LGT 12.1] la remisión a los criterios del art. 3.1 del Código Civil; [LGT 12.2] el sentido jurídico,
  técnico o usual de los términos no definidos por la normativa tributaria; [LGT 12.3] los órganos que
  dictan disposiciones interpretativas, el alcance de unas y otras, la publicación y la información
  pública previa;
* [LGT 13] la calificación por la naturaleza jurídica del hecho, acto o negocio, con independencia de la
  forma o denominación y de los defectos de validez;
* [LGT 14] la prohibición de la analogía para extender el hecho imponible, las exenciones y los demás
  beneficios o incentivos fiscales;
* [LGT 15.1] el conflicto en la aplicación de la norma tributaria, con sus dos circunstancias —actos
  notoriamente artificiosos o impropios, individualmente o en su conjunto, y ausencia de efectos
  jurídicos o económicos relevantes distintos del ahorro fiscal y de los usuales o propios—, [LGT 15.2]
  el informe previo y favorable de la Comisión consultiva y [LGT 15.3] la exigencia del tributo por la
  norma que hubiera correspondido o eliminando las ventajas y la liquidación de intereses de demora, sin
  sanción salvo el supuesto del art. 206 bis;
* [LGT 16.1] el hecho imponible efectivamente realizado en caso de simulación, [LGT 16.2] la declaración
  en el acto de liquidación sin otros efectos que los tributarios y [LGT 16.3] los intereses de demora y,
  en su caso, la sanción.

No formalizado: ningún apartado del título I queda fuera. Los principios del art. 3 no son reglas
aplicables a un caso, y el módulo los registra como catálogo cerrado, formalizando de ellos lo único
comprobable: la prohibición del párrafo segundo del art. 3.1 y los cuatro principios de la aplicación
del art. 3.2.

Simplificaciones:

* El art. 8 enumera trece letras, pero las letras a) y f) agrupan materias distintas (la delimitación del
  hecho imponible, del devengo, de las bases, del tipo y de las presunciones, y los plazos de prescripción
  y caducidad frente a las causas de interrupción del cómputo). El modelo las separa en diecinueve
  materias para que cada una se pueda comprobar por separado, sin alterar el catálogo.
  Caso: una norma reglamentaria que fijara solo las causas de interrupción de la prescripción está
  reservada a ley por la letra f) aunque no toque los plazos; el modelo la rechaza por la materia
  `causasDeInterrupcionDelComputoDeLaPrescripcion` y no por `plazosDePrescripcionYCaducidad`.
  Fuente: art. 8, letras a) y f), de la Ley 58/2003 en el texto consolidado del BOE
  (`fuentes/es/BOE-A-2003-23186.md`).
* El art. 5.2 habla del «Ministerio de Economía y Hacienda» y el art. 12.3 del «Ministro de Hacienda y
  Administraciones Públicas»: el texto consolidado conserva dos denominaciones de departamentos distintos
  para el mismo órgano. El modelo lo trata como un solo órgano que dicta las disposiciones interpretativas
  y ejerce las competencias del art. 5.2.
  Caso: una orden ministerial interpretativa dictada por el titular del departamento se tiene por dictada
  por el órgano del art. 5.2, sin que la diferencia de rúbrica la invalide.
  Fuente: arts. 5.2 y 12.3 de la Ley 58/2003 en el texto consolidado del BOE
  (`fuentes/es/BOE-A-2003-23186.md`), que nombra dos departamentos distintos.
* Los criterios del art. 3.1 del Código Civil a los que remite el art. 12.1 se registran como catálogo
  cerrado de cinco criterios, sin desarrollar su contenido, que es materia de la ciencia jurídica.
  Caso: una operación se interpreta atendiendo al sentido propio de las palabras y a la realidad social del
  tiempo, ambos criterios del modelo; el peso de cada uno no lo fija el texto.
  Fuente: art. 12.1 de la Ley 58/2003, que remite al art. 3.1 del Código Civil (BOE-A-1889-4763).
* Las condiciones del art. 4.2 («de acuerdo con la Constitución y las leyes»), del art. 15.1
  («notoriamente artificiosos o impropios») y del art. 10.2 («actos que no sean firmes») se reciben como
  datos booleanos del caso, no como umbrales inventados.
  Caso: un acto notoriamente artificioso entra en el conflicto del art. 15.1 y uno que se limita a
  aprovechar una opción legal, no.
  Fuente: arts. 4.2, 10.2 y 15.1 de la Ley 58/2003 en el texto consolidado del BOE
  (`fuentes/es/BOE-A-2003-23186.md`), que no fijan umbral cuantitativo.

Interpretaciones:

* El art. 4.2 no dice con qué instrumento pueden las comunidades autónomas y las entidades locales
  «establecer y exigir» tributos. El modelo exige ley, porque crear un tributo obliga a delimitar el hecho
  imponible y a fijar el tipo, materias reservadas a ley por el art. 8.a.
  Caso: una comunidad autónoma crea un recargo por decreto: con esta lectura es contrario al art. 4.2 en
  relación con el art. 8.a; el art. 4.2 por sí solo no lo diría.
  Fuente: arts. 4.1 («mediante ley»), 4.2 y 8.a de la Ley 58/2003, y arts. 133.1 y 133.2 de la Constitución
  (BOE-A-1978-31229).
* El art. 2.2.a condiciona la tasa, en la modalidad de prestación de servicios o realización de
  actividades, a que no sean de solicitud o recepción voluntaria o no se presten o realicen por el sector
  privado; esa condición no alcanza a la utilización privativa o el aprovechamiento especial del dominio
  público, que es tasa por sí sola. El art. 2 no define, además, las prestaciones patrimoniales no
  tributarias: el modelo solo califica las que son ingreso público exigido por una Administración pública y
  no son tributo, que son las «prestaciones patrimoniales de carácter público» del art. 31.3 de la
  Constitución.
  Caso: la ocupación de la vía pública con un quiosco es tasa aunque la licencia se solicite voluntariamente
  y la explote una concesionaria privada, porque la condición de la letra solo se refiere a los servicios;
  el acceso a una piscina municipal explotada por una empresa privada, de solicitud voluntaria, no es tasa;
  y la indemnización que un particular paga a otro no es prestación patrimonial no tributaria, porque no es
  ingreso público, aunque tampoco sea tributo.
  Fuente: art. 2.2.a de la Ley 58/2003 y art. 31.3 de la Constitución (BOE-A-1978-31229, línea 321).
-/

namespace LeyEspanola.LGT.PrincipiosYFuentes

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 10.1: ¿la norma rige desde el día que cumple los veinte días naturales, contados desde el
  siguiente al de la publicación (`true`, lectura literal adoptada), o solo desde el día siguiente a aquel
  en que se cumplen (`false`)?
  Caso: una ley publicada el 1 de marzo rige desde el 21 de marzo con `true` —un acto del 21 de marzo ya se
  rige por ella— y desde el 22 de marzo con `false` —el acto del 21 de marzo se rige por la anterior—.
  Fuente: art. 10.1 de la Ley 58/2003 («entrarán en vigor a los veinte días naturales de su completa
  publicación»), con la misma fórmula del art. 2.1 del Código Civil (BOE-A-1889-4763) y el cómputo de los
  plazos por días del art. 5.1 del mismo Código, que excluye el día inicial: el texto no dice en qué día se
  entiende producida la entrada en vigor. -/
  aplicaDesdeElDiaEnQueSeCumplen : Bool := true

/-! ## Ámbito de aplicación (art. 1) -/

/-- [LGT 1.1] Territorios con régimen foral propio cuyo sistema de fuentes la ley respeta: la Comunidad
Foral de Navarra y los Territorios Históricos del País Vasco. -/
inductive TerritorioForal where
  | navarra
  | paisVasco
  deriving Repr, DecidableEq

/-- [LGT 1.1] Destinatario de la ley: una Administración y, en su caso, el territorio foral en que
actúa. -/
structure Administracion where
  esAdministracionTributaria : Bool
  territorioForal : Option TerritorioForal := none
  deriving Repr, DecidableEq

/-- [LGT 1.1] La ley «será de aplicación a todas las Administraciones tributarias»: el ámbito subjetivo
alcanza a todas ellas, y solo a ellas. -/
def Administracion.EnElAmbito (a : Administracion) : Bool :=
  a.esAdministracionTributaria

/-- [LGT 1.1, párrafo segundo] Lo establecido en la ley «se entenderá sin perjuicio de lo dispuesto en las
leyes que aprueban el Convenio y el Concierto Económico»: donde hay régimen foral, sus leyes prevalecen y
la ley general no lo desplaza. -/
def Administracion.RigeNormativaForal (a : Administracion) : Bool :=
  a.territorioForal.isSome

/-- Una Administración tributaria de Navarra está dentro del ámbito de la ley y sometida a su régimen
foral. -/
example : (⟨true, some .navarra⟩ : Administracion).EnElAmbito = true := by decide

/-- Una Administración tributaria del País Vasco queda sujeta al Concierto Económico. -/
example : (⟨true, some .paisVasco⟩ : Administracion).RigeNormativaForal = true := by decide

/-- Una Administración estatal no tiene régimen foral que la desplace. -/
example : (⟨true, none⟩ : Administracion).RigeNormativaForal = false := by decide

/-- Un órgano que no es Administración tributaria queda fuera del ámbito del art. 1.1. -/
example : (⟨false, none⟩ : Administracion).EnElAmbito = false := by decide

/-- [LGT 1.1] Donde no hay régimen foral, la ley general no se ve desplazada. -/
theorem sin_regimen_foral_no_hay_desplazamiento (a : Administracion)
    (h : a.territorioForal = none) : a.RigeNormativaForal = false := by
  simp [Administracion.RigeNormativaForal, h]

/-- [LGT 1.1] Títulos del art. 149.1 de la Constitución en que la ley se ampara: 1.ª, 8.ª, 14.ª y 18.ª. -/
def titulosCompetencialesDeLaLey : List Nat := [1, 8, 14, 18]

/-- [LGT 1.2] La asistencia mutua «participa de la naturaleza jurídica de las relaciones internacionales»
del art. 149.1.3.ª de la Constitución. -/
def titulosCompetencialesDeLaAsistenciaMutua : List Nat := [3]

/-- La asistencia mutua se ampara en un título competencial distinto del de la propia ley, como dice el
art. 1.2 al calificarla de relación internacional ([LGT 1.2]). -/
theorem asistencia_mutua_con_titulo_propio :
    titulosCompetencialesDeLaLey.contains 3 = false := by
  decide

/-- [LGT 1.2] Clases de acciones que integran la asistencia mutua. -/
inductive ClaseDeAccion where
  | asistencia
  | colaboracion
  | cooperacion
  | otraDeNaturalezaAnaloga
  deriving Repr, DecidableEq

/-- [LGT 1.2] El Estado español presta, recibe o desarrolla la acción. -/
inductive Sentido where
  | presta
  | recibe
  | desarrolla
  deriving Repr, DecidableEq

/-- [LGT 1.2] Contraparte con la que se desarrolla la asistencia mutua. -/
inductive Contraparte where
  | unionEuropea
  | entidadInternacionalOSupranacional
  | otroEstado
  deriving Repr, DecidableEq

/-- [LGT 1.2] Una actuación de asistencia mutua. -/
structure ActuacionAsistenciaMutua where
  clase : ClaseDeAccion
  sentido : Sentido
  contraparte : Contraparte
  /-- Se realiza en virtud de la normativa sobre asistencia mutua, no del derecho interno. -/
  enVirtudDeNormativaDeAsistenciaMutua : Bool
  /-- La actuación se dirige a obligados tributarios, lo que la asistencia mutua «podrá comprender». -/
  anteObligadosTributarios : Bool
  deriving Repr, DecidableEq

/-- [LGT 1.2] Es asistencia mutua toda actuación de esas clases, en cualquiera de los tres sentidos y con
cualquiera de las tres contrapartes, realizada en virtud de la normativa sobre asistencia mutua. -/
def ActuacionAsistenciaMutua.EsAsistenciaMutua (a : ActuacionAsistenciaMutua) : Bool :=
  a.enVirtudDeNormativaDeAsistenciaMutua

/-- [LGT 1.2] Las doce combinaciones de clase y sentido con la Unión Europea son asistencia mutua si se
amparan en esa normativa: la ley no distingue entre ellas. -/
theorem clases_y_sentidos_son_asistencia_mutua (c : ClaseDeAccion) (s : Sentido) :
    (⟨c, s, .unionEuropea, true, false⟩ : ActuacionAsistenciaMutua).EsAsistenciaMutua = true := by
  cases c <;> cases s <;> rfl

/-- [LGT 1.2] Una actuación amparada solo en el derecho interno no es asistencia mutua, aunque la
desarrolle con otro Estado. -/
example :
    (⟨.cooperacion, .desarrolla, .otroEstado, false, true⟩ : ActuacionAsistenciaMutua).EsAsistenciaMutua
      = false := by
  decide

/-- [LGT 1.2] La asistencia mutua puede comprender actuaciones ante obligados tributarios, sin que por
ello deje de ser asistencia mutua. -/
theorem actuacion_ante_obligados_sigue_siendo_asistencia :
    (⟨.asistencia, .presta, .entidadInternacionalOSupranacional, true, true⟩ :
        ActuacionAsistenciaMutua).EsAsistenciaMutua = true := by
  decide

/-! ## Concepto, fines y clases de tributos (art. 2) -/

/-- [LGT 2.1] Las cuatro notas del concepto de tributo: ingreso público, prestación pecuniaria, exigida por
una Administración pública y como consecuencia de la realización del supuesto de hecho al que la ley
vincula el deber de contribuir. -/
structure Prestacion where
  esIngresoPublico : Bool
  esPecuniaria : Bool
  exigidaPorUnaAdministracionPublica : Bool
  /-- La ley vincula el supuesto de hecho al deber de contribuir. -/
  vinculadaPorLeyAlDeberDeContribuir : Bool
  deriving Repr, DecidableEq

/-- [LGT 2.1] Es tributo la prestación que reúne las cuatro notas. -/
def Prestacion.EsTributo (p : Prestacion) : Bool :=
  p.esIngresoPublico && p.esPecuniaria && p.exigidaPorUnaAdministracionPublica &&
    p.vinculadaPorLeyAlDeberDeContribuir

/-- [LGT 2.1] Prestación patrimonial de carácter público del art. 31.3 de la Constitución que no es tributo:
un ingreso público exigido por una Administración pública que no reúne las cuatro notas del concepto de
tributo.

Interpretación: el art. 2.1 define el tributo, no las prestaciones patrimoniales no tributarias; el modelo no
las obtiene por la simple negación del tributo —lo que no es tributo puede no ser una prestación
patrimonial—, sino exigiendo las dos notas que el precepto sí nombra (ingreso público y exigido por una
Administración pública) y la ausencia de tributo.
Caso: la indemnización que un particular paga a otro no es tributo y, con la negación simple, pasaría por
prestación patrimonial no tributaria; el modelo la rechaza porque no es ingreso público.
Fuente: art. 2.1 de la Ley 58/2003 en el texto consolidado del BOE (`fuentes/es/BOE-A-2003-23186.md`) y art.
31.3 de la Constitución (BOE-A-1978-31229). -/
def Prestacion.EsPrestacionPatrimonialNoTributaria (p : Prestacion) : Bool :=
  p.esIngresoPublico && p.exigidaPorUnaAdministracionPublica && !p.EsTributo

/-- Una tasa por ocupación de la vía pública: ingreso público, pecuniario, exigido por una Administración y
ligado por ley al deber de contribuir. -/
def tasaPorOcupacionDeViaPublica : Prestacion where
  esIngresoPublico := true
  esPecuniaria := true
  exigidaPorUnaAdministracionPublica := true
  vinculadaPorLeyAlDeberDeContribuir := true

/-- Un precio por un servicio que el particular solicita voluntariamente y que no responde a un supuesto de
hecho que la ley ligue al deber de contribuir. -/
def precioPorServicioVoluntario : Prestacion where
  esIngresoPublico := true
  esPecuniaria := true
  exigidaPorUnaAdministracionPublica := true
  vinculadaPorLeyAlDeberDeContribuir := false

/-- [LGT 2.1] La tasa por ocupación de la vía pública es un tributo. -/
example : tasaPorOcupacionDeViaPublica.EsTributo = true := by decide

/-- [LGT 2.1] El precio del servicio voluntario no es un tributo: le falta el vínculo legal con el deber
de contribuir. -/
example : precioPorServicioVoluntario.EsTributo = false := by decide

/-- [LGT 2.1] Es ingreso público exigido por una Administración y no es tributo, así que es una prestación
patrimonial no tributaria. -/
example : precioPorServicioVoluntario.EsPrestacionPatrimonialNoTributaria = true := by decide

/-- [LGT 2.1] Ser ingreso público y estar exigida por una Administración no basta: la tasa por ocupación de
la vía pública reúne esas dos notas y es tributo, de modo que no es prestación patrimonial no tributaria. -/
example : tasaPorOcupacionDeViaPublica.EsPrestacionPatrimonialNoTributaria = false := by decide

/-- [LGT 2.1] Lo que no es ingreso público no es prestación patrimonial de carácter público, aunque no sea
tributo: la indemnización que un particular paga a otro. -/
example : (⟨false, true, true, false⟩ : Prestacion).EsPrestacionPatrimonialNoTributaria = false := by decide

/-- [LGT 2.1] Toda prestación patrimonial no tributaria es un ingreso público exigido por una Administración
pública: la calificación no se extiende a lo que no es ingreso público. -/
theorem la_prestacion_no_tributaria_es_ingreso_publico (p : Prestacion)
    (h : p.EsPrestacionPatrimonialNoTributaria = true) :
    p.esIngresoPublico = true ∧ p.exigidaPorUnaAdministracionPublica = true := by
  unfold Prestacion.EsPrestacionPatrimonialNoTributaria at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2⟩

/-- [LGT 2.1] Una prestación que no es ingreso público queda fuera del concepto de tributo, aunque sea
pecuniaria y la exija una Administración. -/
example : (⟨false, true, true, true⟩ : Prestacion).EsTributo = false := by decide

/-- [LGT 2.1] Sin la nota del vínculo legal con el deber de contribuir no hay tributo, sean cuales sean las
demás. -/
theorem sin_vinculo_legal_no_hay_tributo (p : Prestacion)
    (h : p.vinculadaPorLeyAlDeberDeContribuir = false) : p.EsTributo = false := by
  simp [Prestacion.EsTributo, h]

/-- [LGT 2.1] Las dos categorías se excluyen: ninguna prestación es a la vez tributo y prestación
patrimonial no tributaria. -/
theorem tributo_y_no_tributaria_se_excluyen (p : Prestacion) (h : p.EsTributo = true) :
    p.EsPrestacionPatrimonialNoTributaria = false := by
  simp [Prestacion.EsPrestacionPatrimonialNoTributaria, h]

/-- [LGT 2.1] Fines del tributo. -/
inductive FinTributario where
  | sostenimientoDeLosGastosPublicos
  | instrumentoDePoliticaEconomicaGeneral
  | principiosYFinesConstitucionales
  deriving Repr, DecidableEq

/-- [LGT 2.1] Obtener los ingresos necesarios para el sostenimiento de los gastos públicos es el fin
primordial; la política económica y los fines constitucionales son fines adicionales. -/
def FinTributario.EsPrimordial : FinTributario → Bool
  | .sostenimientoDeLosGastosPublicos => true
  | .instrumentoDePoliticaEconomicaGeneral => false
  | .principiosYFinesConstitucionales => false

/-- [LGT 2.1] Los tres fines son admisibles: la ley permite que el tributo sirva además a la política
económica general y a los principios y fines constitucionales. -/
def FinTributario.Admitido (_ : FinTributario) : Bool := true

/-- [LGT 2.1] La extrafiscalidad es admisible. -/
example : FinTributario.Admitido .instrumentoDePoliticaEconomicaGeneral = true := by decide

/-- [LGT 2.1] Pero no es el fin primordial. -/
example : FinTributario.EsPrimordial .instrumentoDePoliticaEconomicaGeneral = false := by decide

/-- [LGT 2.1] Solo el sostenimiento de los gastos públicos es fin primordial, y los tres fines son
admisibles a la vez. -/
theorem un_solo_fin_primordial :
    FinTributario.EsPrimordial .sostenimientoDeLosGastosPublicos = true ∧
      FinTributario.EsPrimordial .instrumentoDePoliticaEconomicaGeneral = false ∧
        FinTributario.EsPrimordial .principiosYFinesConstitucionales = false ∧
          FinTributario.Admitido .principiosYFinesConstitucionales = true := by
  decide

/-- [LGT 2.2] Contenido del hecho imponible del que depende la clase de tributo. -/
inductive ContenidoDelHechoImponible where
  /-- Utilización privativa o aprovechamiento especial del dominio público, prestación de servicios o
  realización de actividades en régimen de derecho público. -/
  | dominioPublicoOServicioPublico
  /-- Beneficio o aumento de valor de los bienes por obras públicas o establecimiento o ampliación de
  servicios públicos. -/
  | obraOServicioPublicoConBeneficio
  /-- Negocios, actos o hechos que ponen de manifiesto la capacidad económica del contribuyente. -/
  | manifestacionDeCapacidadEconomica
  deriving Repr, DecidableEq

/-- [LGT 2.2] Los tributos se clasifican en tasas, contribuciones especiales e impuestos según su hecho
imponible. -/
def claseDeTributo : ContenidoDelHechoImponible → ClaseTributo
  | .dominioPublicoOServicioPublico => .tasa
  | .obraOServicioPublicoConBeneficio => .contribucionEspecial
  | .manifestacionDeCapacidadEconomica => .impuesto

/-- [LGT 2.2] Cada contenido del hecho imponible da una clase distinta de tributo. -/
example : claseDeTributo .dominioPublicoOServicioPublico = .tasa := by decide

/-- [LGT 2.2.b] El beneficio por una obra pública da una contribución especial, no una tasa. -/
example : claseDeTributo .obraOServicioPublicoConBeneficio ≠ .tasa := by decide

/-- [LGT 2.2.c] La capacidad económica da un impuesto, no una tasa ni una contribución especial. -/
example : claseDeTributo .manifestacionDeCapacidadEconomica = .impuesto := by decide

/-- [LGT 2.2] La clasificación es inyectiva: a cada clase llega un solo contenido del hecho imponible, de
modo que las tres clases no se solapan. -/
theorem clases_de_tributo_no_se_solapan (c d : ContenidoDelHechoImponible)
    (h : claseDeTributo c = claseDeTributo d) : c = d := by
  cases c <;> cases d <;> first | rfl | exact absurd h (by decide)

/-- [LGT 2.2] «Cualquiera que sea su denominación»: un tributo con el nombre que se le haya dado. -/
structure TributoConDenominacion where
  contenido : ContenidoDelHechoImponible
  denominacion : String
  deriving Repr, DecidableEq

/-- [LGT 2.2] La clase depende del hecho imponible, no del nombre que se le dé. -/
def TributoConDenominacion.Clase (t : TributoConDenominacion) : ClaseTributo :=
  claseDeTributo t.contenido

/-- [LGT 2.2] Una exacción llamada «tasa» cuyo hecho imponible es una manifestación de capacidad económica
es un impuesto. -/
example :
    (⟨.manifestacionDeCapacidadEconomica, "tasa de grandes establecimientos"⟩ :
        TributoConDenominacion).Clase = .impuesto := by
  decide

/-- [LGT 2.2] Y una llamada «impuesto» cuyo hecho imponible es el aprovechamiento especial del dominio
público es una tasa. -/
example :
    (⟨.dominioPublicoOServicioPublico, "impuesto de ocupación"⟩ :
        TributoConDenominacion).Clase = .tasa := by
  decide

/-- [LGT 2.2] La denominación no altera la clase: dos tributos con el mismo hecho imponible y distinto
nombre se clasifican igual. -/
theorem la_denominacion_no_cambia_la_clase (c : ContenidoDelHechoImponible) (d e : String) :
    (⟨c, d⟩ : TributoConDenominacion).Clase = (⟨c, e⟩ : TributoConDenominacion).Clase :=
  rfl

/-- [LGT 2.2.a] Elementos que el artículo exige al hecho imponible de la tasa. -/
structure SupuestoTasa where
  utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico : Bool
  prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico : Bool
  /-- Se refieren, afectan o benefician de modo particular al obligado tributario. -/
  seRefiereAfectaOBeneficiaDeModoParticular : Bool
  /-- Es de solicitud o recepción voluntaria para los obligados tributarios. -/
  voluntaria : Bool
  /-- El servicio o la actividad se presta o realiza por el sector privado. -/
  porElSectorPrivado : Bool
  deriving Repr, DecidableEq

/-- [LGT 2.2.a] Es tasa el tributo cuyo hecho imponible consiste en la utilización privativa o el
aprovechamiento especial del dominio público, o en la prestación de servicios o la realización de
actividades en régimen de derecho público que se refieran, afecten o beneficien de modo particular al
obligado tributario.

La condición de la letra —«cuando los servicios o actividades no sean de solicitud o recepción voluntaria
para los obligados tributarios o no se presten o realicen por el sector privado»— califica solo a la
prestación de servicios y a la realización de actividades, no a la utilización privativa ni al
aprovechamiento especial del dominio público.
Interpretación: el texto pospone la condición a las tres modalidades, pero la refiere expresamente a «los
servicios o actividades»; el modelo no la extiende al dominio público, que es tasa por sí solo.
Caso: la ocupación de la vía pública con un quiosco es tasa aunque su titular solicite la licencia
voluntariamente y la explote una concesionaria privada; el acceso a una piscina municipal explotada por una
empresa privada, de solicitud voluntaria, no es tasa, porque la condición sí alcanza al servicio.
Fuente: art. 2.2.a de la Ley 58/2003 en el texto consolidado del BOE (`fuentes/es/BOE-A-2003-23186.md`). -/
def SupuestoTasa.EsTasa (s : SupuestoTasa) : Bool :=
  s.seRefiereAfectaOBeneficiaDeModoParticular &&
    (s.utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico ||
      (s.prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico &&
        (!s.voluntaria || !s.porElSectorPrivado)))

/-- [LGT 2.2.a] La licencia de ocupación de la vía pública es tasa: no es voluntaria. -/
example : (⟨true, false, true, false, false⟩ : SupuestoTasa).EsTasa = true := by decide

/-- [LGT 2.2.a] Y lo es aunque se solicite voluntariamente y quien la explote sea el sector privado: la
condición de la letra no alcanza a la utilización privativa del dominio público. -/
example : (⟨true, false, true, true, true⟩ : SupuestoTasa).EsTasa = true := by decide

/-- [LGT 2.2.a] El servicio que presta el sector privado y se solicita voluntariamente no es tasa. -/
example : (⟨false, true, true, true, true⟩ : SupuestoTasa).EsTasa = false := by decide

/-- [LGT 2.2.a] Un servicio de derecho público que se presta por el sector privado sigue siendo tasa si no
es voluntario para el obligado. -/
example : (⟨false, true, true, false, true⟩ : SupuestoTasa).EsTasa = true := by decide

/-- [LGT 2.2.a] Lo que no se refiere de modo particular al obligado no es tasa, aunque se utilice el
dominio público. -/
example : (⟨true, false, false, false, false⟩ : SupuestoTasa).EsTasa = false := by decide

/-- [LGT 2.2.a] El hecho imponible de la tasa exige alguna de las dos modalidades de la letra. -/
theorem sin_hecho_imponible_de_la_letra_no_hay_tasa (s : SupuestoTasa)
    (h1 : s.utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico = false)
    (h2 : s.prestacionDeServiciosOActividadesEnRegimenDeDerechoPublico = false) :
    s.EsTasa = false := by
  simp [SupuestoTasa.EsTasa, h1, h2]

/-- [LGT 2.2.a] La doble condición de la letra: el servicio de derecho público que es voluntario y que
presta el sector privado no es tasa. -/
theorem voluntaria_y_privada_no_es_tasa (s : SupuestoTasa)
    (h0 : s.utilizacionPrivativaOAprovechamientoEspecialDelDominioPublico = false)
    (h1 : s.voluntaria = true) (h2 : s.porElSectorPrivado = true) : s.EsTasa = false := by
  simp [SupuestoTasa.EsTasa, h0, h1, h2]

/-- [LGT 2.2.b] Elementos que el artículo exige a la contribución especial. -/
structure SupuestoContribucionEspecial where
  /-- El obligado obtiene un beneficio o un aumento de valor de sus bienes. -/
  beneficioOAumentoDeValorDeLosBienes : Bool
  /-- Como consecuencia de obras públicas o del establecimiento o ampliación de servicios públicos. -/
  obraOServicioPublicoQueLoCausa : Bool
  deriving Repr, DecidableEq

/-- [LGT 2.2.b] Es contribución especial el tributo cuyo hecho imponible es la obtención de un beneficio o
de un aumento de valor de los bienes como consecuencia de obras públicas o del establecimiento o ampliación
de servicios públicos. -/
def SupuestoContribucionEspecial.EsContribucionEspecial
    (s : SupuestoContribucionEspecial) : Bool :=
  s.beneficioOAumentoDeValorDeLosBienes && s.obraOServicioPublicoQueLoCausa

/-- [LGT 2.2.b] El asfaltado de una calle que revaloriza los locales es contribución especial. -/
example : (⟨true, true⟩ : SupuestoContribucionEspecial).EsContribucionEspecial = true := by decide

/-- [LGT 2.2.b] Un beneficio sin obra ni servicio público que lo cause no es contribución especial. -/
example : (⟨true, false⟩ : SupuestoContribucionEspecial).EsContribucionEspecial = false := by decide

/-- [LGT 2.2.b] La contribución especial exige las dos notas a la vez. -/
theorem contribucion_especial_exige_beneficio_y_obra (s : SupuestoContribucionEspecial)
    (h : s.obraOServicioPublicoQueLoCausa = false) : s.EsContribucionEspecial = false := by
  simp [SupuestoContribucionEspecial.EsContribucionEspecial, h]

/-- [LGT 2.2.c] Elementos que el artículo exige al impuesto. -/
structure SupuestoImpuesto where
  /-- Se exige sin contraprestación. -/
  exigidoSinContraprestacion : Bool
  /-- Su hecho imponible pone de manifiesto la capacidad económica del contribuyente. -/
  poneDeManifiestoLaCapacidadEconomica : Bool
  deriving Repr, DecidableEq

/-- [LGT 2.2.c] Son impuestos los tributos exigidos sin contraprestación cuyo hecho imponible está
constituido por negocios, actos o hechos que ponen de manifiesto la capacidad económica. -/
def SupuestoImpuesto.EsImpuesto (s : SupuestoImpuesto) : Bool :=
  s.exigidoSinContraprestacion && s.poneDeManifiestoLaCapacidadEconomica

/-- [LGT 2.2.c] Un impuesto sobre la renta se exige sin contraprestación y grava capacidad económica. -/
example : (⟨true, true⟩ : SupuestoImpuesto).EsImpuesto = true := by decide

/-- [LGT 2.2.c] Un tributo con contraprestación no es impuesto: es tasa o contribución especial. -/
example : (⟨false, true⟩ : SupuestoImpuesto).EsImpuesto = false := by decide

/-- [LGT 2.2.c] Un tributo con contraprestación no puede ser impuesto, sea cual sea su hecho
imponible. -/
theorem con_contraprestacion_no_hay_impuesto (s : SupuestoImpuesto)
    (h : s.exigidoSinContraprestacion = false) : s.EsImpuesto = false := by
  simp [SupuestoImpuesto.EsImpuesto, h]

/-- [LGT 2.2.c] La capacidad económica es nota necesaria del impuesto: sin ella no lo hay. -/
theorem sin_capacidad_economica_no_hay_impuesto (s : SupuestoImpuesto)
    (h : s.poneDeManifiestoLaCapacidadEconomica = false) : s.EsImpuesto = false := by
  simp [SupuestoImpuesto.EsImpuesto, h]

/-! ## Principios de la ordenación y aplicación del sistema (art. 3) -/

/-- [LGT 3.1] Principios en que se basa la ordenación del sistema tributario. -/
inductive PrincipioDeOrdenacion where
  | capacidadEconomica
  | justicia
  | generalidad
  | igualdad
  | progresividad
  | distribucionEquitativaDeLaCargaTributaria
  | noConfiscatoriedad
  deriving Repr, DecidableEq

/-- [LGT 3.1] Los siete principios se enuncian, sin que el texto los jerarquice entre sí. -/
def PrincipioDeOrdenacion.Enunciado (_ : PrincipioDeOrdenacion) : Bool := true

/-- [LGT 3.2] Principios en que se basa la aplicación del sistema tributario. -/
inductive PrincipioDeAplicacion where
  | proporcionalidad
  | eficacia
  | limitacionDeCostesIndirectos
  | respetoDeDerechosYGarantias
  deriving Repr, DecidableEq

/-- [LGT 3.2] Los cuatro principios de la aplicación se enuncian. -/
def PrincipioDeAplicacion.Enunciado (_ : PrincipioDeAplicacion) : Bool := true

/-- [LGT 3.1] Todos los principios de la ordenación están enunciados. -/
theorem principios_de_ordenacion_enunciados (p : PrincipioDeOrdenacion) : p.Enunciado = true := by
  cases p <;> rfl

/-- [LGT 3.2] Todos los principios de la aplicación están enunciados. -/
theorem principios_de_aplicacion_enunciados (p : PrincipioDeAplicacion) : p.Enunciado = true := by
  cases p <;> rfl

/-- [LGT 3.1, párrafo segundo] Un instrumento de regularización fiscal. -/
structure InstrumentoDeRegularizacionFiscal where
  /-- Es un instrumento extraordinario, ajeno a la normativa vigente. -/
  extraordinario : Bool
  /-- Minora la deuda tributaria devengada de acuerdo con la normativa vigente. -/
  minoraLaDeudaTributariaDevengada : Bool
  deriving Repr, DecidableEq

/-- [LGT 3.1, párrafo segundo] «Se prohíbe el establecimiento de cualquier instrumento extraordinario de
regularización fiscal que pueda suponer una minoración de la deuda tributaria devengada». -/
def InstrumentoDeRegularizacionFiscal.Prohibido (i : InstrumentoDeRegularizacionFiscal) : Bool :=
  i.extraordinario && i.minoraLaDeudaTributariaDevengada

/-- [LGT 3.1] Una amnistía fiscal que condona parte de la deuda devengada es un instrumento prohibido. -/
example : (⟨true, true⟩ : InstrumentoDeRegularizacionFiscal).Prohibido = true := by decide

/-- [LGT 3.1] Una regularización ordinaria prevista en la normativa vigente no lo es, aunque minore la
deuda. -/
example : (⟨false, true⟩ : InstrumentoDeRegularizacionFiscal).Prohibido = false := by decide

/-- [LGT 3.1] Ni un instrumento extraordinario que no minore deuda alguna. -/
example : (⟨true, false⟩ : InstrumentoDeRegularizacionFiscal).Prohibido = false := by decide

/-- [LGT 3.1] Todo instrumento prohibido minora la deuda devengada: la prohibición no alcanza a los
extraordinarios que no minoran nada, sino solo a los que además reducen la deuda. -/
theorem prohibido_implica_minoracion (i : InstrumentoDeRegularizacionFiscal)
    (h : i.Prohibido = true) : i.minoraLaDeudaTributariaDevengada = true := by
  unfold InstrumentoDeRegularizacionFiscal.Prohibido at h
  cases hm : i.minoraLaDeudaTributariaDevengada with
  | false => simp [hm] at h
  | true => rfl

/-- [LGT 3.1] Un instrumento que no minora la deuda devengada no queda alcanzado por la prohibición, sea
extraordinario o no. -/
theorem sin_minoracion_no_hay_prohibicion (i : InstrumentoDeRegularizacionFiscal)
    (h : i.minoraLaDeudaTributariaDevengada = false) : i.Prohibido = false := by
  simp [InstrumentoDeRegularizacionFiscal.Prohibido, h]

/-- [LGT 3.1] La prohibición exige también el carácter extraordinario: una medida ordinaria de
regularización no está prohibida por este párrafo. -/
theorem medida_ordinaria_no_prohibida (i : InstrumentoDeRegularizacionFiscal)
    (h : i.extraordinario = false) : i.Prohibido = false := by
  simp [InstrumentoDeRegularizacionFiscal.Prohibido, h]

/-! ## Potestad tributaria (art. 4) -/

/-- [LGT 4] Sujetos a los que el artículo atribuye potestad tributaria. -/
inductive SujetoConPotestadTributaria where
  | estado
  | comunidadAutonoma
  | entidadLocal
  | otraEntidadDeDerechoPublico
  deriving Repr, DecidableEq

/-- [LGT 4] Instrumento normativo con el que se establece un tributo. -/
inductive Instrumento where
  | ley
  | reglamento
  deriving Repr, DecidableEq

/-- [LGT 4.1] «La potestad originaria para establecer tributos corresponde exclusivamente al Estado». -/
def PotestadOriginaria : SujetoConPotestadTributaria → Bool
  | .estado => true
  | .comunidadAutonoma => false
  | .entidadLocal => false
  | .otraEntidadDeDerechoPublico => false

/-- [LGT 4.1] [LGT 4.2] [LGT 4.3] Establecer tributos: el Estado mediante ley [LGT 4.1], las comunidades
autónomas y las entidades locales de acuerdo con la Constitución y las leyes [LGT 4.2] y las demás
entidades de derecho público no pueden [LGT 4.3].

Interpretación: el art. 4.2 no dice con qué instrumento se establecen los tributos de las comunidades
autónomas y de las entidades locales; el modelo exige ley porque establecer un tributo obliga a delimitar
el hecho imponible y a fijar el tipo de gravamen, materias reservadas a ley por el art. 8.a.
Caso: un recargo autonómico creado por decreto: con esta lectura contraviene el art. 4.2 en relación con el
art. 8.a; sin ella el art. 4.2 no lo impediría.
Fuente: arts. 4.1 («mediante ley»), 4.2 y 8.a de la Ley 58/2003, y arts. 133.1 y 133.2 de la Constitución
(BOE-A-1978-31229). -/
def PuedeEstablecer (s : SujetoConPotestadTributaria) (i : Instrumento)
    (conformeConLaConstitucionYLasLeyes : Bool) : Bool :=
  match s, i with
  | .estado, .ley => true
  | .estado, .reglamento => false
  | .comunidadAutonoma, .ley => conformeConLaConstitucionYLasLeyes
  | .comunidadAutonoma, .reglamento => false
  | .entidadLocal, .ley => conformeConLaConstitucionYLasLeyes
  | .entidadLocal, .reglamento => false
  | .otraEntidadDeDerechoPublico, _ => false

/-- [LGT 4.3] «Las demás entidades de derecho público podrán exigir tributos cuando una ley así lo
determine»: exigir no es establecer, y la habilitación ha de ser legal. -/
def PuedeExigir (s : SujetoConPotestadTributaria) (leyLoDetermina : Bool) : Bool :=
  match s with
  | .estado => true
  | .comunidadAutonoma => true
  | .entidadLocal => true
  | .otraEntidadDeDerechoPublico => leyLoDetermina

/-- [LGT 4.1] El Estado establece tributos por ley. -/
example : PuedeEstablecer .estado .ley true = true := by decide

/-- [LGT 4.1] Y no puede establecerlos por reglamento. -/
example : PuedeEstablecer .estado .reglamento true = false := by decide

/-- [LGT 4.2] Una comunidad autónoma establece tributos de acuerdo con la Constitución y las leyes. -/
example : PuedeEstablecer .comunidadAutonoma .ley true = true := by decide

/-- [LGT 4.2] No puede hacerlo al margen de ellas. -/
example : PuedeEstablecer .comunidadAutonoma .ley false = false := by decide

/-- [LGT 4.3] Una entidad pública distinta no puede establecer tributos en ningún caso. -/
example : PuedeEstablecer .otraEntidadDeDerechoPublico .ley true = false := by decide

/-- [LGT 4.3] Pero sí exigirlos si una ley lo determina. -/
example : PuedeExigir .otraEntidadDeDerechoPublico true = true := by decide

/-- [LGT 4.3] Y no si no hay ley que lo determine. -/
example : PuedeExigir .otraEntidadDeDerechoPublico false = false := by decide

/-- [LGT 4.1] Solo el Estado tiene potestad originaria. -/
theorem originaria_solo_en_el_estado (s : SujetoConPotestadTributaria)
    (h : PotestadOriginaria s = true) : s = .estado := by
  cases s <;> first | rfl | exact absurd h (by decide)

/-- [LGT 4.1] La potestad de los demás sujetos es derivada: ninguno de ellos la tiene originaria. -/
theorem los_demas_no_tienen_potestad_originaria (s : SujetoConPotestadTributaria)
    (h : s ≠ .estado) : PotestadOriginaria s = false := by
  cases s <;> first | exact absurd rfl h | rfl

/-- [LGT 4.1] [LGT 4.2] [LGT 4.3] Establecer un tributo exige ley: no hay sujeto que pueda hacerlo por
reglamento, ni entidad pública distinta del Estado, las comunidades autónomas y las entidades locales que
pueda hacerlo. -/
theorem establecer_exige_ley (s : SujetoConPotestadTributaria) (i : Instrumento) (c : Bool)
    (h : PuedeEstablecer s i c = true) : i = .ley := by
  cases s <;> cases i <;> first | rfl | exact absurd h (by simp [PuedeEstablecer])

/-- [LGT 4.3] La habilitación legal que el art. 4.3 exige no se suple con nada: sin ley, la entidad pública
distinta no puede exigir. -/
theorem entidad_publica_sin_ley_no_exige (s : SujetoConPotestadTributaria) (h : s ≠ .estado)
    (h2 : s ≠ .comunidadAutonoma) (h3 : s ≠ .entidadLocal) (b : Bool) :
    PuedeExigir s b = b := by
  cases s <;> first | exact absurd rfl h | exact absurd rfl h2 | exact absurd rfl h3 | rfl

/-! ## La Administración tributaria (art. 5) -/

/-- [LGT 5.1] Títulos de la ley cuyas funciones integran la Administración tributaria: III, IV, V, VI y
VII. -/
def titulosDeLaAdministracionTributaria : List Nat := [3, 4, 5, 6, 7]

/-- [LGT 5.1] Órgano o entidad de derecho público, con los títulos de la ley cuyas funciones desarrolla. -/
structure EntidadDeDerechoPublico where
  titulosCuyasFuncionesDesarrolla : List Nat
  deriving Repr, DecidableEq

/-- [LGT 5.1] Integra la Administración tributaria el órgano o entidad que desarrolla funciones de los
títulos III, IV, V, VI y VII. -/
def EntidadDeDerechoPublico.IntegraLaAdministracionTributaria
    (e : EntidadDeDerechoPublico) : Bool :=
  e.titulosCuyasFuncionesDesarrolla.any
    (fun t => titulosDeLaAdministracionTributaria.contains t)

/-- [LGT 5.1] Un órgano que aplica los tributos (título III) integra la Administración tributaria. -/
example : (⟨[3]⟩ : EntidadDeDerechoPublico).IntegraLaAdministracionTributaria = true := by decide

/-- [LGT 5.1] Un órgano que solo desarrolla funciones del título I no la integra. -/
example : (⟨[1]⟩ : EntidadDeDerechoPublico).IntegraLaAdministracionTributaria = false := by decide

/-- [LGT 5.1] Ni uno que no desarrolle ninguna función de la ley. -/
example : (⟨[]⟩ : EntidadDeDerechoPublico).IntegraLaAdministracionTributaria = false := by decide

/-- [LGT 5.1] Cualquiera de los cinco títulos basta por sí solo para integrar la Administración
tributaria. -/
theorem cualquier_titulo_de_los_cinco_integra (n : Nat)
    (h : titulosDeLaAdministracionTributaria.contains n = true) :
    (⟨[n]⟩ : EntidadDeDerechoPublico).IntegraLaAdministracionTributaria = true := by
  have h' : n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 := by
    simpa [titulosDeLaAdministracionTributaria] using h
  rcases h' with rfl | rfl | rfl | rfl | rfl <;> decide

/-- [LGT 5.2] [LGT 5.3] Funciones de la Administración tributaria. -/
inductive FuncionDeLaAdministracionTributaria where
  | aplicacionDeLosTributos
  | potestadSancionadora
  | revisionEnViaAdministrativa
  /-- [LGT 5.2] Declaración de nulidad de pleno derecho del art. 217: excluida de la Agencia. -/
  | declaracionDeNulidadDePlenoDerecho
  /-- [LGT 5.2] Reclamaciones económico-administrativas del capítulo IV del título V: excluidas de la
  Agencia. -/
  | reclamacionEconomicoAdministrativa
  deriving Repr, DecidableEq

/-- [LGT 5.2] En el ámbito de competencias del Estado, la aplicación de los tributos, la potestad
sancionadora y la función revisora corresponden al Ministerio de Economía y Hacienda en tanto no hayan sido
expresamente encomendadas por ley a otro órgano o entidad de derecho público; `encomendada` dice, función por
función, si una ley las ha encomendado a otro. -/
def CompetenciaDelMinisterio (encomendada : FuncionDeLaAdministracionTributaria → Bool) :
    FuncionDeLaAdministracionTributaria → Bool
  | .aplicacionDeLosTributos => !encomendada .aplicacionDeLosTributos
  | .potestadSancionadora => !encomendada .potestadSancionadora
  | .revisionEnViaAdministrativa => !encomendada .revisionEnViaAdministrativa
  | .declaracionDeNulidadDePlenoDerecho => false
  | .reclamacionEconomicoAdministrativa => false

/-- [LGT 5.2] La Agencia Estatal de Administración Tributaria ejerce esas competencias «salvo la
declaración de nulidad de pleno derecho regulada en el artículo 217 y las reclamaciones
económico-administrativas reguladas en el capítulo IV del título V». -/
def CompetenciaDeLaAgenciaEstatal : FuncionDeLaAdministracionTributaria → Bool
  | .aplicacionDeLosTributos => true
  | .potestadSancionadora => true
  | .revisionEnViaAdministrativa => true
  | .declaracionDeNulidadDePlenoDerecho => false
  | .reclamacionEconomicoAdministrativa => false

/-- [LGT 5.3] Las comunidades autónomas y las entidades locales ejercen las competencias relativas a la
aplicación de los tributos, la potestad sancionadora derivada de esa aplicación y la función revisora en vía
administrativa.

Simplificación: el apartado 3 las ejerce «con el alcance y en los términos previstos en la normativa que
resulte aplicable y su sistema de fuentes»; el modelo fija el catálogo de funciones y no modula ese alcance,
que depende de la normativa de cada comunidad autónoma y de cada entidad local.
Caso: una comunidad autónoma con competencias plenas sobre su tributo propio y otra que solo gestiona el
tributo estatal tienen el mismo catálogo de funciones en el modelo, aunque su alcance difiera.
Fuente: art. 5.3 de la Ley 58/2003 en el texto consolidado del BOE (`fuentes/es/BOE-A-2003-23186.md`). -/
def CompetenciaDeComunidadesYEntidadesLocales : FuncionDeLaAdministracionTributaria → Bool
  | .aplicacionDeLosTributos => true
  | .potestadSancionadora => true
  | .revisionEnViaAdministrativa => true
  | .declaracionDeNulidadDePlenoDerecho => false
  | .reclamacionEconomicoAdministrativa => false

/-- [LGT 5.3, párrafo segundo] Titular de las competencias en materia de aplicación de los tributos cuando
la actuación se enmarca en la asistencia mutua. -/
inductive TitularDeLaCompetenciaPorAsistenciaMutua where
  /-- La Agencia Estatal de Administración Tributaria. -/
  | agenciaEstatal
  /-- La comunidad autónoma o la entidad local que la ejercería al margen de la asistencia mutua. -/
  | comunidadAutonomaOEntidadLocal
  deriving Repr, DecidableEq

/-- [LGT 5.3, párrafo segundo] Actuación de aplicación de los tributos en el marco de la asistencia mutua. -/
structure SupuestoDeAsistenciaMutua where
  /-- La competencia en materia de aplicación de los tributos deriva de la normativa sobre asistencia mutua
  o le viene atribuida por ella. -/
  derivadaOAtribuidaPorLaNormativaSobreAsistenciaMutua : Bool
  /-- Titular de la competencia al margen de la asistencia mutua. -/
  titularOrdinario : TitularDeLaCompetenciaPorAsistenciaMutua := .comunidadAutonomaOEntidadLocal
  deriving Repr, DecidableEq

/-- [LGT 5.3, párrafo segundo] «Corresponden a la Agencia Estatal de Administración Tributaria las
competencias en materia de aplicación de los tributos derivadas o atribuidas por la normativa sobre
asistencia mutua»: cuando la competencia trae causa de esa normativa, la ejerce la Agencia Estatal y no la
comunidad autónoma o la entidad local que la ejercería en el tráfico interno, pese a que el párrafo primero
del mismo apartado atribuye a estas últimas la aplicación de los tributos en su ámbito. -/
def TitularDeLaCompetencia (s : SupuestoDeAsistenciaMutua) : TitularDeLaCompetenciaPorAsistenciaMutua :=
  if s.derivadaOAtribuidaPorLaNormativaSobreAsistenciaMutua then .agenciaEstatal else s.titularOrdinario

/-- [LGT 5.3, párrafo segundo] Una comprobación que deriva de un intercambio de información con otro Estado
corresponde a la Agencia. -/
example : TitularDeLaCompetencia ⟨true, .comunidadAutonomaOEntidadLocal⟩ = .agenciaEstatal := by decide

/-- [LGT 5.3, párrafo segundo] Una actuación de aplicación de los tributos que no trae causa de la
asistencia mutua sigue en manos de la comunidad autónoma o de la entidad local. -/
example :
    TitularDeLaCompetencia ⟨false, .comunidadAutonomaOEntidadLocal⟩ =
      .comunidadAutonomaOEntidadLocal := by
  decide

/-- [LGT 5.3, párrafo segundo] La competencia por asistencia mutua es siempre de la Agencia Estatal, sea cual
sea el titular ordinario de la actuación y aunque se refiera a tributos de una comunidad autónoma o de una
entidad local. -/
theorem la_agencia_ejerce_la_competencia_por_asistencia_mutua (s : SupuestoDeAsistenciaMutua)
    (t : TitularDeLaCompetenciaPorAsistenciaMutua)
    (h : s.derivadaOAtribuidaPorLaNormativaSobreAsistenciaMutua = true) :
    TitularDeLaCompetencia { s with titularOrdinario := t } = .agenciaEstatal := by
  unfold TitularDeLaCompetencia
  exact ite_eq_left h

/-- [LGT 5.3, párrafo segundo] Sin el título de la asistencia mutua, la competencia no se desplaza a la
Agencia: el párrafo segundo no altera el reparto del párrafo primero. -/
theorem sin_asistencia_mutua_la_competencia_no_se_desplaza (s : SupuestoDeAsistenciaMutua)
    (h : s.derivadaOAtribuidaPorLaNormativaSobreAsistenciaMutua = false) :
    TitularDeLaCompetencia s = s.titularOrdinario := by
  unfold TitularDeLaCompetencia
  exact ite_eq_right (by simp [h])

/-- [LGT 5.2] La Agencia no declara la nulidad de pleno derecho del art. 217. -/
example : CompetenciaDeLaAgenciaEstatal .declaracionDeNulidadDePlenoDerecho = false := by decide

/-- [LGT 5.2] Ni resuelve las reclamaciones económico-administrativas. -/
example : CompetenciaDeLaAgenciaEstatal .reclamacionEconomicoAdministrativa = false := by decide

/-- [LGT 5.2] Aplica los tributos. -/
example : CompetenciaDeLaAgenciaEstatal .aplicacionDeLosTributos = true := by decide

/-- [LGT 5.2] [LGT 5.3] Las tres administraciones tienen exactamente las mismas tres competencias: los
apartados 2 y 3 coinciden en el catálogo. -/
theorem mismos_ambitos_en_los_apartados_2_y_3 (f : FuncionDeLaAdministracionTributaria) :
    CompetenciaDeLaAgenciaEstatal f = CompetenciaDeComunidadesYEntidadesLocales f := by
  cases f <;> rfl

/-- [LGT 5.2] Las dos excepciones son las únicas: fuera de ellas, la Agencia ejerce la competencia. -/
theorem agencia_salvo_las_dos_excepciones (f : FuncionDeLaAdministracionTributaria)
    (h1 : f ≠ .declaracionDeNulidadDePlenoDerecho)
    (h2 : f ≠ .reclamacionEconomicoAdministrativa) :
    CompetenciaDeLaAgenciaEstatal f = true := by
  cases f <;> first | rfl | exact absurd rfl h1 | exact absurd rfl h2

/-- [LGT 5.2] Sin encomienda legal a otro órgano, el Ministerio es competente para las tres
funciones. -/
example : CompetenciaDelMinisterio (fun _ => false) .aplicacionDeLosTributos = true := by decide

/-- [LGT 5.2] Y deja de serlo en la función que una ley encomiende a otro órgano. -/
example :
    CompetenciaDelMinisterio (fun f => f == .aplicacionDeLosTributos) .aplicacionDeLosTributos =
      false := by
  decide

/-- [LGT 5.2] La Agencia asume, y no amplía, lo que el apartado 2 atribuye al Ministerio: donde la Agencia
es competente, el Ministerio solo deja de serlo en lo que una ley haya encomendado a otro. -/
theorem la_agencia_no_excede_al_ministerio
    (encomendada : FuncionDeLaAdministracionTributaria → Bool)
    (f : FuncionDeLaAdministracionTributaria) (h : CompetenciaDeLaAgenciaEstatal f = true) :
    CompetenciaDelMinisterio encomendada f = !encomendada f := by
  cases f <;> first | rfl | exact absurd h (by decide)

/-- [LGT 5.2] Sin encomienda legal, el Ministerio conserva las tres funciones del apartado 2. -/
theorem sin_encomienda_el_ministerio_es_competente (f : FuncionDeLaAdministracionTributaria)
    (h : f ≠ .declaracionDeNulidadDePlenoDerecho)
    (h2 : f ≠ .reclamacionEconomicoAdministrativa) :
    CompetenciaDelMinisterio (fun _ => false) f = true := by
  cases f <;> first | rfl | exact absurd rfl h | exact absurd rfl h2

/-- [LGT 5.4] [LGT 5.5] Sujetos que pueden suscribir acuerdos o fórmulas de colaboración. -/
inductive SujetoDelAcuerdo where
  | estado
  | comunidadAutonoma
  | ciudadConEstatutoDeAutonomia
  | entidadLocal
  deriving Repr, DecidableEq

/-- [LGT 5.4] [LGT 5.5] Pares cuya colaboración prevé expresamente el artículo: los del apartado 4 entre el
Estado, las comunidades autónomas y las ciudades con Estatuto de Autonomía, y los del apartado 5 entre
entidades locales y de estas con el Estado o las comunidades autónomas.

Interpretación: el artículo no menciona la colaboración entre una ciudad con Estatuto de Autonomía y una
entidad local, que el modelo no da por prevista; tampoco dice que esté prohibida, y de hecho el apartado 4
se refiere a «acuerdos de colaboración» y el 5 a «fórmulas de colaboración», sin cerrar el catálogo.
Caso: un convenio entre el Ayuntamiento de Ceuta y la Ciudad de Ceuta para el intercambio de datos
tributarios no aparece en ninguno de los dos apartados; el modelo no lo declara previsto, sin declararlo
prohibido.
Fuente: apartados 4 y 5 del art. 5 de la Ley 58/2003 en el texto consolidado del BOE
(`fuentes/es/BOE-A-2003-23186.md`). -/
def ColaboracionPrevista : SujetoDelAcuerdo → SujetoDelAcuerdo → Bool
  | .estado, .comunidadAutonoma => true
  | .comunidadAutonoma, .estado => true
  | .estado, .ciudadConEstatutoDeAutonomia => true
  | .ciudadConEstatutoDeAutonomia, .estado => true
  | .comunidadAutonoma, .ciudadConEstatutoDeAutonomia => true
  | .ciudadConEstatutoDeAutonomia, .comunidadAutonoma => true
  | .entidadLocal, .entidadLocal => true
  | .estado, .entidadLocal => true
  | .entidadLocal, .estado => true
  | .comunidadAutonoma, .entidadLocal => true
  | .entidadLocal, .comunidadAutonoma => true
  | _, _ => false

/-- [LGT 5.4] El Estado y una comunidad autónoma pueden suscribir acuerdos de colaboración. -/
example : ColaboracionPrevista .estado .comunidadAutonoma = true := by decide

/-- [LGT 5.5] Dos entidades locales pueden establecer fórmulas de colaboración. -/
example : ColaboracionPrevista .entidadLocal .entidadLocal = true := by decide

/-- [LGT 5.5] Una entidad local y el Estado, también. -/
example : ColaboracionPrevista .entidadLocal .estado = true := by decide

/-- [LGT 5.4] [LGT 5.5] La colaboración prevista es recíproca en todos los pares del artículo. -/
theorem colaboracion_simetrica (a b : SujetoDelAcuerdo) :
    ColaboracionPrevista a b = ColaboracionPrevista b a := by
  cases a <;> cases b <;> rfl

/-- [LGT 5.4] [LGT 5.5] La ciudad con Estatuto de Autonomía y la entidad local no figuran como par
previsto: el artículo no lo menciona. -/
theorem ciudad_y_entidad_local_no_previsto :
    ColaboracionPrevista .ciudadConEstatutoDeAutonomia .entidadLocal = false := by
  decide

/-! ## Impugnabilidad de los actos (art. 6) -/

/-- [LGT 6] Actuaciones a las que el artículo reconoce carácter reglado e impugnable. -/
inductive ActuacionAdministrativa where
  | potestadReglamentaria
  | actosDeAplicacionDeLosTributos
  | imposicionDeSanciones
  deriving Repr, DecidableEq

/-- [LGT 6] El ejercicio de la potestad reglamentaria y los actos de aplicación de los tributos y de
imposición de sanciones tienen carácter reglado. -/
def ActuacionAdministrativa.EsReglada (_ : ActuacionAdministrativa) : Bool := true

/-- [LGT 6] Y son impugnables en vía administrativa. -/
def ActuacionAdministrativa.ImpugnableEnViaAdministrativa (_ : ActuacionAdministrativa) : Bool := true

/-- [LGT 6] Y en vía jurisdiccional. -/
def ActuacionAdministrativa.ImpugnableEnViaJurisdiccional (_ : ActuacionAdministrativa) : Bool := true

/-- [LGT 6] El reglamento tributario es reglado. -/
example : ActuacionAdministrativa.potestadReglamentaria.EsReglada = true := by decide

/-- [LGT 6] La liquidación de un tributo es impugnable en vía administrativa. -/
example :
    ActuacionAdministrativa.actosDeAplicacionDeLosTributos.ImpugnableEnViaAdministrativa = true := by
  decide

/-- [LGT 6] La sanción es impugnable en vía jurisdiccional. -/
example : ActuacionAdministrativa.imposicionDeSanciones.ImpugnableEnViaJurisdiccional = true := by
  decide

/-- [LGT 6] Las tres actuaciones son regladas y doblemente impugnables: no hay ninguna discrecional. -/
theorem todo_es_reglado_e_impugnable (a : ActuacionAdministrativa) :
    a.EsReglada = true ∧ a.ImpugnableEnViaAdministrativa = true ∧
      a.ImpugnableEnViaJurisdiccional = true := by
  cases a <;> decide

/-- [LGT 6] Ninguna de las tres actuaciones queda fuera de la impugnación administrativa. -/
theorem no_hay_actuacion_sin_impugnacion (a : ActuacionAdministrativa) :
    a.ImpugnableEnViaAdministrativa = false → False := by
  cases a <;> decide

/-! ## Fuentes del ordenamiento tributario (art. 7) -/

/-- [LGT 7.1] Fuentes del ordenamiento tributario, en el orden de las letras a) a e). -/
inductive FuenteDelOrdenamientoTributario where
  /-- [LGT 7.1.a] La Constitución. -/
  | constitucion
  /-- [LGT 7.1.b] Tratados o convenios internacionales con cláusulas tributarias, en los términos del art.
  96 de la Constitución. -/
  | tratadoOConvenioInternacional
  /-- [LGT 7.1.c] Normas de la Unión Europea y de otros organismos internacionales o supranacionales,
  conforme al art. 93 de la Constitución. -/
  | normaDeLaUnionEuropea
  /-- [LGT 7.1.d] Esta ley, las leyes reguladoras de cada tributo y las demás leyes con disposiciones
  tributarias. -/
  | ley
  /-- [LGT 7.1.e] Disposiciones reglamentarias dictadas en desarrollo de las anteriores. -/
  | reglamento
  /-- [LGT 7.1.e] Ordenanzas fiscales en el ámbito tributario local. -/
  | ordenanzaFiscal
  deriving Repr, DecidableEq

/-- [LGT 7.1] Posición de cada fuente en la enumeración del artículo. -/
def Prelacion : FuenteDelOrdenamientoTributario → Nat
  | .constitucion => 1
  | .tratadoOConvenioInternacional => 2
  | .normaDeLaUnionEuropea => 3
  | .ley => 4
  | .reglamento => 5
  | .ordenanzaFiscal => 5

/-- [LGT 7.1] Una fuente prevalece sobre otra cuando el artículo la enumera antes.

Interpretación: el art. 7.1 enumera las fuentes que rigen los tributos, pero no dice que la enumeración sea
una jerarquía; el modelo lee esa prelación como el orden que impone la jerarquía constitucional —el
principio de jerarquía normativa del art. 9.3 de la Constitución, los tratados del art. 96 y las normas de la
Unión Europea del art. 93— y no como un orden de cita propio del precepto.
Caso: un convenio internacional publicado y una ley interna posterior que lo contradice; el modelo da
preferencia al convenio, como exige el art. 96.1 de la Constitución, y no lo deja a la sucesión de normas en
el tiempo, que el art. 7.1 no regula.
Fuente: arts. 9.3, 93 y 96 de la Constitución (BOE-A-1978-31229) y art. 7.1 de la Ley 58/2003
(`fuentes/es/BOE-A-2003-23186.md`). -/
def Prevalece (a b : FuenteDelOrdenamientoTributario) : Bool :=
  Prelacion a < Prelacion b

/-- [LGT 7.1] La Constitución prevalece sobre las leyes. -/
example : Prevalece .constitucion .ley = true := by decide

/-- [LGT 7.1] Los tratados prevalecen sobre las leyes internas. -/
example : Prevalece .tratadoOConvenioInternacional .ley = true := by decide

/-- [LGT 7.1] La ley prevalece sobre el reglamento de desarrollo. -/
example : Prevalece .ley .reglamento = true := by decide

/-- [LGT 7.1] El reglamento no prevalece sobre la ley. -/
example : Prevalece .reglamento .ley = false := by decide

/-- [LGT 7.1] Reglamento y ordenanza fiscal están en el mismo escalón: ninguno prevalece sobre el otro. -/
example :
    Prevalece .reglamento .ordenanzaFiscal = false ∧
      Prevalece .ordenanzaFiscal .reglamento = false := by
  decide

/-- [LGT 7.1] La Constitución encabeza la enumeración: prevalece sobre las demás fuentes. -/
theorem la_constitucion_prevalece (f : FuenteDelOrdenamientoTributario) (h : f ≠ .constitucion) :
    Prevalece .constitucion f = true := by
  cases f <;> first | exact absurd rfl h | rfl

/-- [LGT 7.1] Ninguna norma reglamentaria prevalece sobre una ley. -/
theorem el_reglamento_no_prevalece_sobre_la_ley (f : FuenteDelOrdenamientoTributario)
    (h : Prelacion f = 5) : Prevalece f .ley = false := by
  cases f <;> simp_all [Prevalece, Prelacion]

/-- [LGT 7.1, párrafo segundo] Orden ministerial de desarrollo en materia tributaria. -/
structure OrdenMinisterial where
  /-- La ley o el reglamento objeto de desarrollo lo dispone expresamente. -/
  habilitacionExpresa : Bool
  /-- Desarrolla directamente una norma con rango de ley. -/
  desarrollaDirectamenteUnaNormaConRangoDeLey : Bool
  /-- La propia ley que se desarrolla lo establece expresamente. -/
  laPropiaLeyLoEstablece : Bool
  deriving Repr, DecidableEq

/-- [LGT 7.1, párrafo segundo] La orden ministerial es válida si la ley o el reglamento objeto de
desarrollo lo dispone expresamente y, cuando desarrolla directamente una norma con rango de ley, si la
propia ley lo establece. -/
def OrdenMinisterial.Valida (o : OrdenMinisterial) : Bool :=
  o.habilitacionExpresa &&
    (!o.desarrollaDirectamenteUnaNormaConRangoDeLey || o.laPropiaLeyLoEstablece)

/-- [LGT 7.1] Una orden ministerial habilitada que desarrolla un reglamento es válida. -/
example : (⟨true, false, false⟩ : OrdenMinisterial).Valida = true := by decide

/-- [LGT 7.1] Sin habilitación expresa no lo es. -/
example : (⟨false, false, false⟩ : OrdenMinisterial).Valida = false := by decide

/-- [LGT 7.1] Desarrollar directamente una ley exige que la propia ley lo establezca. -/
example : (⟨true, true, false⟩ : OrdenMinisterial).Valida = false := by decide

/-- [LGT 7.1] Y con esa habilitación legal, sí. -/
example : (⟨true, true, true⟩ : OrdenMinisterial).Valida = true := by decide

/-- [LGT 7.1] El desarrollo directo de una norma con rango de ley no se ampara en el reglamento: hace falta
la habilitación de la propia ley. -/
theorem desarrollar_una_ley_exige_habilitacion_legal (o : OrdenMinisterial)
    (h : o.laPropiaLeyLoEstablece = false)
    (hd : o.desarrollaDirectamenteUnaNormaConRangoDeLey = true) : o.Valida = false := by
  simp [OrdenMinisterial.Valida, h, hd]

/-- [LGT 7.1] Sin habilitación expresa, la orden ministerial no es válida en ningún caso. -/
theorem sin_habilitacion_expresa_no_hay_orden (o : OrdenMinisterial)
    (h : o.habilitacionExpresa = false) : o.Valida = false := by
  simp [OrdenMinisterial.Valida, h]

/-- [LGT 7.2] Materias supletorias. -/
inductive MateriaSupletoria where
  | disposicionesGeneralesDelDerechoAdministrativo
  | preceptosDelDerechoComun
  deriving Repr, DecidableEq

/-- [LGT 7.2] Supuesto de aplicación del derecho supletorio.

Simplificación: el artículo atribuye carácter supletorio a esas materias sin decir cuándo se acude a
ellas; el modelo lo anuda a que no exista norma tributaria aplicable al caso, que es lo que significa
«supletorio» frente a las fuentes que «regirán» los tributos en el apartado 1.
Caso: si la ley del tributo ya fija el plazo, no se acude al Código Civil; si no lo fija, sí.
Fuente: apartados 1 y 2 del art. 7 de la Ley 58/2003, que contraponen «se regirán» y «tendrán carácter
supletorio» (`fuentes/es/BOE-A-2003-23186.md`). -/
structure AplicacionDelDerechoSupletorio where
  materia : MateriaSupletoria
  /-- Existe norma tributaria aplicable al caso. -/
  existeNormaTributariaAplicable : Bool
  deriving Repr, DecidableEq

/-- [LGT 7.2] El derecho supletorio procede cuando no hay norma tributaria aplicable. -/
def AplicacionDelDerechoSupletorio.Procede (a : AplicacionDelDerechoSupletorio) : Bool :=
  !a.existeNormaTributariaAplicable

/-- [LGT 7.2] Sin norma tributaria aplicable procede el derecho común. -/
example :
    (⟨.preceptosDelDerechoComun, false⟩ : AplicacionDelDerechoSupletorio).Procede = true := by
  decide

/-- [LGT 7.2] Con norma tributaria aplicable, no procede. -/
example :
    (⟨.disposicionesGeneralesDelDerechoAdministrativo, true⟩ :
        AplicacionDelDerechoSupletorio).Procede = false := by
  decide

/-- [LGT 7.2] Con norma tributaria aplicable no procede ninguna de las dos materias supletorias. -/
theorem con_norma_tributaria_no_hay_supletoriedad (a : AplicacionDelDerechoSupletorio)
    (h : a.existeNormaTributariaAplicable = true) : a.Procede = false := by
  simp [AplicacionDelDerechoSupletorio.Procede, h]

/-! ## Reserva de ley tributaria (art. 8) -/

/-- [LGT 8] Materias que «se regularán en todo caso por ley».

Las letras a) y f) agrupan materias distintas y el modelo las separa para poder comprobar cada una.

Interpretación: la expresión «en todo caso» fija un mínimo, no un catálogo cerrado; lo que no figura en las
letras a) a m) puede regularse por reglamento de desarrollo de la letra e) del art. 7.1.
Caso: los modelos de declaración aprobados por orden ministerial no están en el catálogo y son válidos; la
fijación del tipo de gravamen, que sí está en la letra a), no puede hacerse por orden ministerial.
Fuente: art. 8 («en todo caso por ley») y art. 7.1.e) de la Ley 58/2003 en el texto consolidado del BOE
(`fuentes/es/BOE-A-2003-23186.md`). -/
inductive MateriaReservadaALey where
  /-- [LGT 8.a] Delimitación del hecho imponible. -/
  | delimitacionDelHechoImponible
  /-- [LGT 8.a] Delimitación del devengo. -/
  | delimitacionDelDevengo
  /-- [LGT 8.a] Delimitación de la base imponible y liquidable. -/
  | delimitacionDeLaBaseImponibleYLiquidable
  /-- [LGT 8.a] Fijación del tipo de gravamen y de los demás elementos directamente determinantes de la
  cuantía de la deuda tributaria. -/
  | fijacionDelTipoYDemasElementosDeLaCuantia
  /-- [LGT 8.a] Establecimiento de presunciones que no admitan prueba en contrario. -/
  | presuncionesQueNoAdmitenPruebaEnContrario
  /-- [LGT 8.b] Supuestos que dan lugar al nacimiento de las obligaciones tributarias de realizar pagos a
  cuenta y su importe máximo. -/
  | supuestosDePagosACuentaEImporteMaximo
  /-- [LGT 8.c] Determinación de los obligados tributarios del art. 35.2 y de los responsables. -/
  | obligadosTributariosDelArticulo35_2YResponsables
  /-- [LGT 8.d] Establecimiento, modificación, supresión y prórroga de las exenciones, reducciones,
  bonificaciones, deducciones y demás beneficios o incentivos fiscales. -/
  | exencionesReduccionesBonificacionesYDeducciones
  /-- [LGT 8.e] Establecimiento y modificación de los recargos. -/
  | recargos
  /-- [LGT 8.e] Establecimiento y modificación de la obligación de abonar intereses de demora. -/
  | interesesDeDemora
  /-- [LGT 8.f] Establecimiento y modificación de los plazos de prescripción y caducidad. -/
  | plazosDePrescripcionYCaducidad
  /-- [LGT 8.f] Causas de interrupción del cómputo de los plazos de prescripción. -/
  | causasDeInterrupcionDelComputoDeLaPrescripcion
  /-- [LGT 8.g] Establecimiento y modificación de las infracciones y sanciones tributarias. -/
  | infraccionesYSancionesTributarias
  /-- [LGT 8.h] Obligación de presentar declaraciones y autoliquidaciones referidas al cumplimiento de la
  obligación tributaria principal y la de pagos a cuenta. -/
  | declaracionesYAutoliquidaciones
  /-- [LGT 8.i] Consecuencias del incumplimiento de las obligaciones tributarias respecto de la eficacia de
  los actos o negocios jurídicos. -/
  | consecuenciasDelIncumplimientoSobreLaEficacia
  /-- [LGT 8.j] Obligaciones entre particulares resultantes de los tributos. -/
  | obligacionesEntreParticulares
  /-- [LGT 8.k] Condonación de deudas y sanciones tributarias y concesión de moratorias y quitas. -/
  | condonacionDeDeudasYMoratoriasYQuitas
  /-- [LGT 8.l] Determinación de los actos susceptibles de reclamación en vía económico-administrativa. -/
  | actosSusceptiblesDeReclamacionEconomicoAdministrativa
  /-- [LGT 8.m] Supuestos en que proceda el establecimiento de las intervenciones tributarias de carácter
  permanente. -/
  | intervencionesTributariasDeCaracterPermanente
  deriving Repr, DecidableEq

/-- [LGT 8] Catálogo completo de las diecinueve materias reservadas, letra por letra. -/
def catalogoReservado : List MateriaReservadaALey :=
  [ .delimitacionDelHechoImponible
  , .delimitacionDelDevengo
  , .delimitacionDeLaBaseImponibleYLiquidable
  , .fijacionDelTipoYDemasElementosDeLaCuantia
  , .presuncionesQueNoAdmitenPruebaEnContrario
  , .supuestosDePagosACuentaEImporteMaximo
  , .obligadosTributariosDelArticulo35_2YResponsables
  , .exencionesReduccionesBonificacionesYDeducciones
  , .recargos
  , .interesesDeDemora
  , .plazosDePrescripcionYCaducidad
  , .causasDeInterrupcionDelComputoDeLaPrescripcion
  , .infraccionesYSancionesTributarias
  , .declaracionesYAutoliquidaciones
  , .consecuenciasDelIncumplimientoSobreLaEficacia
  , .obligacionesEntreParticulares
  , .condonacionDeDeudasYMoratoriasYQuitas
  , .actosSusceptiblesDeReclamacionEconomicoAdministrativa
  , .intervencionesTributariasDeCaracterPermanente
  ]

/-- [LGT 8] Toda materia del catálogo está reservada a ley. -/
def ReservadaALey (_ : MateriaReservadaALey) : Bool := true

/-- [LGT 8] El catálogo no tiene huecos: toda materia reservada figura en `catalogoReservado`. -/
theorem catalogo_reservado_completo (m : MateriaReservadaALey) :
    catalogoReservado.contains m = true := by
  cases m <;> decide

/-- [LGT 8] El catálogo tiene diecinueve materias, una por cada regla de las letras a) a m). -/
theorem catalogo_reservado_tiene_diecinueve : catalogoReservado.length = 19 := by
  decide

/-- Carácter reglamentario o no de una norma, que es lo único que la reserva necesita. -/
inductive RangoDeNorma where
  | noReglamentaria
  | reglamentaria
  deriving Repr, DecidableEq

/-- [LGT 7.1] Carácter reglamentario de cada fuente. -/
def rangoDeLaFuente : FuenteDelOrdenamientoTributario → RangoDeNorma
  | .constitucion => .noReglamentaria
  | .tratadoOConvenioInternacional => .noReglamentaria
  | .normaDeLaUnionEuropea => .noReglamentaria
  | .ley => .noReglamentaria
  | .reglamento => .reglamentaria
  | .ordenanzaFiscal => .reglamentaria

/-- [LGT 8] Una materia reservada admite norma con rango de ley y excluye toda norma reglamentaria. -/
def CabeEn (m : MateriaReservadaALey) (r : RangoDeNorma) : Bool :=
  match r with
  | .noReglamentaria => ReservadaALey m
  | .reglamentaria => false

/-- [LGT 8.a] El tipo de gravamen cabe en ley. -/
example : CabeEn .fijacionDelTipoYDemasElementosDeLaCuantia .noReglamentaria = true := by decide

/-- [LGT 8.a] Y no cabe en reglamento. -/
example : CabeEn .fijacionDelTipoYDemasElementosDeLaCuantia .reglamentaria = false := by decide

/-- [LGT 8] Lectura proposicional de la reserva: la materia solo se regula por norma no reglamentaria. -/
def SoloPorLey (m : MateriaReservadaALey) : Prop := CabeEn m .reglamentaria = false

instance (m : MateriaReservadaALey) : Decidable (SoloPorLey m) := by
  unfold SoloPorLey
  infer_instance

/-- [LGT 8.e] Los recargos solo pueden establecerse por ley. -/
example : SoloPorLey .recargos := by decide

/-- [LGT 8.g] Las sanciones tributarias, también. -/
example : SoloPorLey .infraccionesYSancionesTributarias := by decide

/-- [LGT 8] Todas las materias del catálogo solo pueden regularse por norma no reglamentaria. -/
theorem todas_las_materias_solo_por_ley (m : MateriaReservadaALey) : SoloPorLey m := by
  cases m <;> decide

/-- [LGT 8] Ninguna materia reservada cabe en norma reglamentaria, sea reglamento del Estado u ordenanza
fiscal.

Interpretación: la ordenanza fiscal es fuente del art. 7.1.e) «específicamente en el ámbito tributario
local», de modo que la reserva del art. 8 no la suprime: la aparta de la decisión de las materias reservadas
y le deja el margen de colaboración que la ley le abre, concretando lo que la ley ya ha decidido dentro de
los límites que esta fija. El modelo no mide ese margen —`CabeEn` solo distingue norma reglamentaria o no—,
de modo que la ordenanza se comprueba aquí como cualquier reglamento, sin que ello la haga invadir la reserva
mientras concrete y no decida.
Caso: la ordenanza del impuesto sobre bienes inmuebles concreta el tipo de gravamen dentro del margen que la
ley establece y no decide la materia; un reglamento estatal que fijara por sí mismo el tipo de un tributo, sin
habilitación legal, sí la invade, y el modelo lo rechaza con `CabeEn m .reglamentaria = false`.
Fuente: art. 7.1.e) («y, específicamente en el ámbito tributario local, por las correspondientes ordenanzas
fiscales») y art. 8, letra a), de la Ley 58/2003 en el texto consolidado del BOE
(`fuentes/es/BOE-A-2003-23186.md`). -/
theorem reserva_excluye_el_reglamento (m : MateriaReservadaALey) :
    CabeEn m (rangoDeLaFuente .reglamento) = false ∧
      CabeEn m (rangoDeLaFuente .ordenanzaFiscal) = false := by
  cases m <;> decide

/-- [LGT 8] Las diecinueve materias del catálogo excluyen el reglamento: la reserva no tiene
excepciones. -/
theorem ninguna_materia_del_catalogo_cabe_en_reglamento :
    catalogoReservado.all (fun m => !(CabeEn m .reglamentaria)) = true := by
  decide

/-! ## Identificación y derogación expresa (art. 9) -/

/-- [LGT 9.1] Ley o reglamento que contiene normas tributarias. -/
structure NormaConNormasTributarias where
  rango : RangoDeNorma
  /-- Se menciona expresamente en su título. -/
  mencionEnElTitulo : Bool
  /-- Se menciona en la rúbrica de los artículos correspondientes. -/
  mencionEnLaRubrica : Bool
  deriving Repr, DecidableEq

/-- [LGT 9.1] La norma está bien identificada si menciona su carácter tributario en el título y en la
rúbrica de los artículos. -/
def NormaConNormasTributarias.BienIdentificada (n : NormaConNormasTributarias) : Bool :=
  n.mencionEnElTitulo && n.mencionEnLaRubrica

/-- [LGT 9.1] Una ley que lo menciona en los dos sitios está bien identificada. -/
example : (⟨.noReglamentaria, true, true⟩ : NormaConNormasTributarias).BienIdentificada = true := by
  decide

/-- [LGT 9.1] Un reglamento, también: el deber no distingue el rango. -/
example : (⟨.reglamentaria, true, true⟩ : NormaConNormasTributarias).BienIdentificada = true := by
  decide

/-- [LGT 9.1] Sin la mención en la rúbrica de los artículos no basta la del título. -/
example : (⟨.noReglamentaria, true, false⟩ : NormaConNormasTributarias).BienIdentificada = false := by
  decide

/-- [LGT 9.1] Ni al revés. -/
example : (⟨.reglamentaria, false, true⟩ : NormaConNormasTributarias).BienIdentificada = false := by
  decide

/-- [LGT 9.1] Las dos menciones son necesarias: el título no suple la rúbrica. -/
theorem identificacion_exige_las_dos_menciones (n : NormaConNormasTributarias)
    (h : n.BienIdentificada = true) :
    n.mencionEnElTitulo = true ∧ n.mencionEnLaRubrica = true := by
  unfold NormaConNormasTributarias.BienIdentificada at h
  cases ht : n.mencionEnElTitulo <;> cases hr : n.mencionEnLaRubrica <;>
    first | exact ⟨rfl, rfl⟩ | simp_all

/-- [LGT 9.1] Falta una mención y la norma no está bien identificada, sea ley o reglamento. -/
theorem sin_una_mencion_no_hay_identificacion (n : NormaConNormasTributarias)
    (h : n.mencionEnLaRubrica = false) : n.BienIdentificada = false := by
  simp [NormaConNormasTributarias.BienIdentificada, h]

/-- [LGT 9.2] Ley o reglamento que modifica normas tributarias. -/
structure NormaModificativa where
  /-- Contiene una relación completa de las normas derogadas. -/
  relacionCompletaDeNormasDerogadas : Bool
  /-- Contiene la nueva redacción de las normas que resultan modificadas. -/
  nuevaRedaccionDeLasModificadas : Bool
  deriving Repr, DecidableEq

/-- [LGT 9.2] La norma modificativa está bien formulada si contiene la relación de derogadas y la nueva
redacción de las modificadas. -/
def NormaModificativa.BienFormulada (n : NormaModificativa) : Bool :=
  n.relacionCompletaDeNormasDerogadas && n.nuevaRedaccionDeLasModificadas

/-- [LGT 9.2] Con las dos cosas, cumple. -/
example : (⟨true, true⟩ : NormaModificativa).BienFormulada = true := by decide

/-- [LGT 9.2] Con solo la relación de derogadas, no. -/
example : (⟨true, false⟩ : NormaModificativa).BienFormulada = false := by decide

/-- [LGT 9.2] Con solo la nueva redacción, tampoco. -/
example : (⟨false, true⟩ : NormaModificativa).BienFormulada = false := by decide

/-- [LGT 9.2] La nueva redacción no suple la relación de normas derogadas. -/
theorem la_nueva_redaccion_no_suple_la_derogacion (n : NormaModificativa)
    (h : n.relacionCompletaDeNormasDerogadas = false) : n.BienFormulada = false := by
  simp [NormaModificativa.BienFormulada, h]

/-! ## Ámbito temporal de las normas tributarias (art. 10) -/

/-- [LGT 10.1] Días naturales que median entre la completa publicación y la entrada en vigor: veinte si la
norma no dispone otra cosa. El criterio decide si la norma rige desde el día que cumple los veinte días o
desde el siguiente. -/
def diasDeVacatio (c : Criterios := {}) (disponeOtraCosa : Bool) (diasQueDispone : Nat) : Nat :=
  if disponeOtraCosa then diasQueDispone
  else if c.aplicaDesdeElDiaEnQueSeCumplen then 20 else 21

/-- [LGT 10.1] Con la lectura literal, la norma rige desde el día que cumple los veinte días naturales. -/
example : diasDeVacatio {} false 0 = 20 := by decide

/-- [LGT 10.1] Con la otra lectura, desde el día siguiente. -/
example : diasDeVacatio { aplicaDesdeElDiaEnQueSeCumplen := false } false 0 = 21 := by decide

/-- [LGT 10.1] Si la norma dispone otra cosa, se está a lo que disponga. -/
example : diasDeVacatio {} true 30 = 30 := by decide

/-- [LGT 10.1] Cuando la norma no dispone otra cosa, la cifra que traiga el caso es irrelevante: rigen los
veinte días naturales. -/
theorem la_vacatio_no_depende_de_la_cifra_si_no_se_dispone_otra_cosa (c : Criterios) (d : Nat) :
    diasDeVacatio c false d = diasDeVacatio c false 0 := by
  simp [diasDeVacatio]

/-- [LGT 10.1] Cuando sí dispone otra cosa, rige lo dispuesto. -/
theorem vacatio_cuando_se_dispone_otra_cosa (c : Criterios) (d : Nat) :
    diasDeVacatio c true d = d := by
  unfold diasDeVacatio
  exact ite_eq_left rfl

/-- [LGT 10.1] Plazo de vigencia de la norma. -/
structure Vigencia where
  /-- Plazo determinado que la norma fija, si lo fija. -/
  plazoDeterminado : Option Nat := none
  deriving Repr, DecidableEq

/-- [LGT 10.1] Las normas se aplican por plazo indefinido salvo que se fije un plazo determinado. -/
def Vigencia.EsIndefinida (v : Vigencia) : Bool :=
  v.plazoDeterminado.isNone

/-- [LGT 10.1] Sin plazo fijado, la vigencia es indefinida. -/
example : ({} : Vigencia).EsIndefinida = true := by decide

/-- [LGT 10.1] Con plazo fijado, no. -/
example : ({ plazoDeterminado := some 365 } : Vigencia).EsIndefinida = false := by decide

/-- [LGT 10.1] Un plazo determinado excluye la vigencia indefinida, sea cual sea el plazo. -/
theorem con_plazo_determinado_no_hay_vigencia_indefinida (v : Vigencia) (n : Nat)
    (h : v.plazoDeterminado = some n) : v.EsIndefinida = false := by
  simp [Vigencia.EsIndefinida, h]

/-- [LGT 10.2] Clases de normas con régimen retroactivo expreso. -/
inductive ClaseDeNorma where
  /-- Norma que regula el régimen de infracciones y sanciones tributarias. -/
  | infraccionesYSanciones
  /-- Norma que regula el régimen de los recargos. -/
  | recargos
  /-- Cualquier otra norma tributaria. -/
  | otra
  deriving Repr, DecidableEq

/-- [LGT 10.2] Supuesto de aplicación en el tiempo de una norma tributaria. -/
structure SupuestoDeAplicacion where
  clase : ClaseDeNorma
  /-- El acto administrativo es firme. -/
  actoFirme : Bool
  /-- La aplicación de la norma nueva resulta más favorable para el interesado. -/
  masFavorableParaElInteresado : Bool
  /-- La propia norma dispone expresamente su retroactividad: «salvo que se disponga lo contrario». -/
  laNormaDisponeLaRetroactividad : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 10.2] Las normas que regulan las infracciones y sanciones y las que regulan los recargos tienen
efectos retroactivos respecto de los actos que no sean firmes cuando su aplicación resulte más favorable;
las demás no son retroactivas salvo que la propia norma disponga lo contrario. -/
def EsRetroactiva (s : SupuestoDeAplicacion) : Bool :=
  match s.clase with
  | .infraccionesYSanciones => !s.actoFirme && s.masFavorableParaElInteresado
  | .recargos => !s.actoFirme && s.masFavorableParaElInteresado
  | .otra => s.laNormaDisponeLaRetroactividad

/-- [LGT 10.2] Una norma sancionadora más favorable se aplica a un acto no firme. -/
example : EsRetroactiva ⟨.infraccionesYSanciones, false, true, false⟩ = true := by decide

/-- [LGT 10.2] Una norma de recargos más favorable, también. -/
example : EsRetroactiva ⟨.recargos, false, true, false⟩ = true := by decide

/-- [LGT 10.2] Si no es más favorable, no. -/
example : EsRetroactiva ⟨.infraccionesYSanciones, false, false, false⟩ = false := by decide

/-- [LGT 10.2] Respecto de un acto firme, tampoco. -/
example : EsRetroactiva ⟨.recargos, true, true, false⟩ = false := by decide

/-- [LGT 10.2] Ninguna otra norma tributaria es retroactiva por el solo hecho de ser más favorable. -/
example : EsRetroactiva ⟨.otra, false, true, false⟩ = false := by decide

/-- [LGT 10.2] Salvo que se disponga lo contrario: una norma tributaria general que dispone expresamente su
retroactividad es retroactiva, sin necesidad de ser favorable. -/
example : EsRetroactiva ⟨.otra, false, false, true⟩ = true := by decide

/-- [LGT 10.2] Y la retroactividad así dispuesta alcanza también a los actos firmes: el límite de los actos
no firmes es propio de la retroactividad favorable del párrafo segundo. -/
example : EsRetroactiva ⟨.otra, true, false, true⟩ = true := by decide

/-- [LGT 10.2] La retroactividad favorable de las normas sancionadoras y de recargos no alcanza nunca a los
actos firmes. -/
theorem contra_acto_firme_no_hay_retroactividad (s : SupuestoDeAplicacion)
    (h : s.actoFirme = true) (hc : s.clase ≠ .otra) : EsRetroactiva s = false := by
  unfold EsRetroactiva
  cases hcl : s.clase <;> simp_all

/-- [LGT 10.2] Solo las normas sancionadoras y las de recargos son retroactivas por el párrafo segundo: las
demás no lo son aunque resulten más favorables, sino solo si ellas mismas disponen la retroactividad. -/
theorem solo_sanciones_y_recargos_son_retroactivas (s : SupuestoDeAplicacion)
    (h : s.clase = .otra) (hr : s.laNormaDisponeLaRetroactividad = false) :
    EsRetroactiva s = false := by
  simp [EsRetroactiva, h, hr]

/-- [LGT 10.2] La retroactividad expresa de una norma tributaria general no exige favorabilidad ni acto no
firme: la norma que la dispone se aplica sin esas condiciones. -/
theorem retroactividad_expresa_no_exige_favorabilidad (s : SupuestoDeAplicacion)
    (h : s.clase = .otra) (hr : s.laNormaDisponeLaRetroactividad = true) : EsRetroactiva s = true := by
  simp [EsRetroactiva, h, hr]

/-- [LGT 10.2] La retroactividad favorable exige que la norma nueva sea más favorable. -/
theorem sin_favorabilidad_no_hay_retroactividad (s : SupuestoDeAplicacion)
    (h : s.masFavorableParaElInteresado = false) (hc : s.clase ≠ .otra) :
    EsRetroactiva s = false := by
  unfold EsRetroactiva
  cases hcl : s.clase <;> simp_all

/-- [LGT 10.2] Momento al que la ley anuda la aplicación de la norma nueva: el devengo en los tributos sin
período impositivo y el inicio del período impositivo en los demás. -/
structure TributoEnElTiempo where
  conPeriodoImpositivo : Bool
  /-- Día del devengo. -/
  devengo : Nat
  /-- Día de inicio del período impositivo. -/
  inicioDelPeriodoImpositivo : Nat
  deriving Repr, DecidableEq

/-- [LGT 10.2] En los tributos con período impositivo el momento relevante es el inicio del período; en los
demás, el devengo. -/
def MomentoRelevante (t : TributoEnElTiempo) : Nat :=
  if t.conPeriodoImpositivo then t.inicioDelPeriodoImpositivo else t.devengo

/-- [LGT 10.2] La norma se aplica cuando el momento relevante no es anterior a su entrada en vigor. -/
def AplicaLaNorma (diaDeEntradaEnVigor : Nat) (t : TributoEnElTiempo) : Bool :=
  diaDeEntradaEnVigor ≤ MomentoRelevante t

/-- [LGT 10.2] En un tributo con período impositivo ya iniciado antes de la entrada en vigor, la norma nueva
no se aplica aunque el devengo sea posterior. -/
example : AplicaLaNorma 100 ⟨true, 200, 50⟩ = false := by decide

/-- [LGT 10.2] Sí se aplica si el período impositivo se inicia después de la entrada en vigor. -/
example : AplicaLaNorma 100 ⟨true, 200, 150⟩ = true := by decide

/-- [LGT 10.2] En un tributo sin período impositivo se atiende al devengo. -/
example : AplicaLaNorma 100 ⟨false, 200, 0⟩ = true := by decide

/-- [LGT 10.2] Y si el devengo es anterior, la norma no se aplica. -/
example : AplicaLaNorma 100 ⟨false, 50, 0⟩ = false := by decide

/-- [LGT 10.2] En los tributos con período impositivo se atiende al inicio del período. -/
theorem con_periodo_se_atiende_al_inicio (t : TributoEnElTiempo)
    (h : t.conPeriodoImpositivo = true) :
    MomentoRelevante t = t.inicioDelPeriodoImpositivo := by
  unfold MomentoRelevante
  exact ite_eq_left h

/-- [LGT 10.2] En los tributos sin período impositivo se atiende al devengo. -/
theorem sin_periodo_se_atiende_al_devengo (t : TributoEnElTiempo)
    (h : t.conPeriodoImpositivo = false) : MomentoRelevante t = t.devengo := by
  unfold MomentoRelevante
  exact ite_eq_right (by simp [h])

/-- [LGT 10.2] Cuando hay período impositivo, el día del devengo no altera la aplicación de la norma: lo
que cuenta es el inicio del período, de modo que un devengo posterior no atrae la norma nueva. -/
theorem el_devengo_no_altera_la_aplicacion (d a b inicio : Nat) :
    AplicaLaNorma d ⟨true, a, inicio⟩ = AplicaLaNorma d ⟨true, b, inicio⟩ := by
  simp [AplicaLaNorma, MomentoRelevante]

/-! ## Criterios de sujeción a las normas tributarias (art. 11) -/

/-- [LGT 11] Criterios de sujeción. -/
inductive CriterioDeSujecion where
  | residencia
  | territorialidad
  deriving Repr, DecidableEq

/-- [LGT 11] Datos que el artículo maneja: el criterio que establezca la ley y el carácter personal del
tributo. -/
structure SupuestoDeSujecion where
  /-- Criterio que la ley establece para el tributo. -/
  criterioLegal : Option CriterioDeSujecion := none
  /-- El tributo es de carácter personal. -/
  caracterPersonal : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 11] Los tributos se aplican conforme al criterio que establezca la ley y, en su defecto, los de
carácter personal conforme a la residencia y los demás conforme a la territorialidad. -/
def CriterioAplicable (s : SupuestoDeSujecion) : CriterioDeSujecion :=
  match s.criterioLegal with
  | some c => c
  | none => if s.caracterPersonal then .residencia else .territorialidad

/-- [LGT 11] En defecto de criterio legal, un tributo personal se exige por residencia. -/
example : CriterioAplicable ⟨none, true⟩ = .residencia := by decide

/-- [LGT 11] En defecto de criterio legal, un tributo no personal se exige por territorialidad. -/
example : CriterioAplicable ⟨none, false⟩ = .territorialidad := by decide

/-- [LGT 11] El criterio legal se impone al supletorio: un tributo personal puede exigirse por
territorialidad si la ley lo establece. -/
example : CriterioAplicable ⟨some .territorialidad, true⟩ = .territorialidad := by decide

/-- [LGT 11] Y un tributo no personal por residencia. -/
example : CriterioAplicable ⟨some .residencia, false⟩ = .residencia := by decide

/-- [LGT 11] El criterio que establezca la ley se aplica siempre. -/
theorem la_ley_manda (s : SupuestoDeSujecion) (c : CriterioDeSujecion)
    (h : s.criterioLegal = some c) : CriterioAplicable s = c := by
  simp [CriterioAplicable, h]

/-- [LGT 11] En su defecto, el tributo de carácter personal se exige por residencia. -/
theorem en_defecto_personal_por_residencia (s : SupuestoDeSujecion)
    (h : s.criterioLegal = none) (h2 : s.caracterPersonal = true) :
    CriterioAplicable s = .residencia := by
  simp [CriterioAplicable, h, h2]

/-- [LGT 11] Y el que no es personal, por territorialidad. -/
theorem en_defecto_no_personal_por_territorialidad (s : SupuestoDeSujecion)
    (h : s.criterioLegal = none) (h2 : s.caracterPersonal = false) :
    CriterioAplicable s = .territorialidad := by
  simp [CriterioAplicable, h, h2]

/-- [LGT 11] Sin criterio legal, los dos supuestos del artículo reciben criterios distintos: la residencia
no se aplica a los tributos que no son personales. -/
theorem sin_criterio_legal_los_dos_criterios_se_separan :
    CriterioAplicable ⟨none, true⟩ ≠ CriterioAplicable ⟨none, false⟩ := by
  decide

/-! ## Interpretación de las normas tributarias (art. 12) -/

/-- [LGT 12.1] Criterios de interpretación del art. 3.1 del Código Civil a los que la ley remite. -/
inductive CriterioHermeneutico where
  /-- El sentido propio de las palabras. -/
  | sentidoPropioDeLasPalabras
  /-- El contexto. -/
  | contexto
  /-- Los antecedentes históricos y legislativos. -/
  | antecedentesHistoricosYLegislativos
  /-- La realidad social del tiempo en que han de ser aplicadas. -/
  | realidadSocialDelTiempo
  /-- El espíritu y la finalidad de la norma, atendidos fundamentalmente. -/
  | espirituYFinalidad
  deriving Repr, DecidableEq

/-- [LGT 12.1] Los cinco criterios operan: la remisión es al art. 3.1 del Código Civil entero. -/
def CriterioHermeneutico.SeAplica (_ : CriterioHermeneutico) : Bool := true

/-- [LGT 12.1] Todos los criterios de interpretación se aplican. -/
theorem todos_los_criterios_se_aplican (c : CriterioHermeneutico) : c.SeAplica = true := by
  cases c <;> rfl

/-- [LGT 12.2] Sentido con que se entiende un término no definido por la normativa tributaria. -/
inductive SentidoDelTermino where
  | juridico
  | tecnico
  | usual
  deriving Repr, DecidableEq

/-- [LGT 12.2] Término empleado por una norma tributaria. -/
structure Termino where
  /-- La normativa tributaria lo define. -/
  definidoPorLaNormativaTributaria : Bool
  /-- Sentido jurídico, técnico o usual que procede. -/
  sentidoQueProcede : SentidoDelTermino := .usual
  deriving Repr, DecidableEq

/-- [LGT 12.2] Si la normativa tributaria no define el término, se entiende conforme a su sentido jurídico,
técnico o usual, según proceda. -/
def SentidoAplicable (t : Termino) : Option SentidoDelTermino :=
  if t.definidoPorLaNormativaTributaria then none else some t.sentidoQueProcede

/-- [LGT 12.2] Un término definido por la normativa tributaria se entiende en el sentido que ella le da: no
se acude al sentido usual. -/
example : SentidoAplicable ⟨true, .usual⟩ = none := by decide

/-- [LGT 12.2] Un término no definido se entiende en su sentido jurídico. -/
example : SentidoAplicable ⟨false, .juridico⟩ = some .juridico := by decide

/-- [LGT 12.2] O en su sentido técnico. -/
example : SentidoAplicable ⟨false, .tecnico⟩ = some .tecnico := by decide

/-- [LGT 12.2] Si la normativa tributaria define el término, su definición prevalece y no se acude a
ninguno de los tres sentidos. -/
theorem termino_definido_no_se_interpreta (t : Termino)
    (h : t.definidoPorLaNormativaTributaria = true) : SentidoAplicable t = none := by
  unfold SentidoAplicable
  exact ite_eq_left h

/-- [LGT 12.2] Si no lo define, se entiende en el sentido que proceda. -/
theorem termino_no_definido_se_interpreta (t : Termino)
    (h : t.definidoPorLaNormativaTributaria = false) :
    SentidoAplicable t = some t.sentidoQueProcede := by
  unfold SentidoAplicable
  exact ite_eq_right (by simp [h])

/-- [LGT 12.2] Los tres sentidos son admisibles para un término no definido. -/
theorem los_tres_sentidos_son_admisibles (s : SentidoDelTermino) :
    SentidoAplicable ⟨false, s⟩ = some s := by
  cases s <;> rfl

/-- [LGT 12.3] Órganos que, en el ámbito de competencias del Estado, dictan disposiciones interpretativas o
aclaratorias. -/
inductive OrganoQueInterpreta where
  /-- [LGT 12.3] El Ministro de Hacienda. -/
  | ministroDeHacienda
  /-- [LGT 12.3] Los órganos de la Administración tributaria del art. 88.5. -/
  | organoDelArticulo88_5
  deriving Repr, DecidableEq

/-- [LGT 12.3] Destinatario de una disposición interpretativa o aclaratoria. -/
structure DestinatarioDeLaDisposicion where
  /-- Es órgano de la Administración tributaria. -/
  esOrganoDeLaAdministracionTributaria : Bool
  /-- Está encargado de la aplicación de los tributos. -/
  encargadoDeLaAplicacionDeLosTributos : Bool
  deriving Repr, DecidableEq

/-- [LGT 12.3] Las disposiciones del Ministro son de obligado cumplimiento para todos los órganos de la
Administración tributaria; las de los órganos del art. 88.5 tienen efectos vinculantes para los órganos y
entidades encargados de la aplicación de los tributos.

Interpretación: el artículo usa dos fórmulas distintas —«todos los órganos» y «los órganos y entidades
encargados de la aplicación»— y no dice si una contiene a la otra; el modelo las toma literalmente, de modo
que cada una alcanza a un destinatario que la otra no alcanza.
Caso: un órgano de la Administración tributaria que no aplica los tributos (por ejemplo, el que resuelve las
reclamaciones) queda vinculado por la disposición del Ministro y no por la del órgano del art. 88.5; una
entidad de derecho público que aplica tributos sin ser órgano queda vinculada por la del art. 88.5 y no por
la del Ministro.
Fuente: art. 12.3, párrafos segundo y tercero, de la Ley 58/2003 en el texto consolidado del BOE
(`fuentes/es/BOE-A-2003-23186.md`). -/
def VinculadoPor (o : OrganoQueInterpreta) (d : DestinatarioDeLaDisposicion) : Bool :=
  match o with
  | .ministroDeHacienda => d.esOrganoDeLaAdministracionTributaria
  | .organoDelArticulo88_5 => d.encargadoDeLaAplicacionDeLosTributos

/-- [LGT 12.3] Las disposiciones del Ministro obligan a todos los órganos de la Administración tributaria,
apliquen o no los tributos. -/
example : VinculadoPor .ministroDeHacienda ⟨true, false⟩ = true := by decide

/-- [LGT 12.3] Las del órgano del art. 88.5 no alcanzan a ese mismo órgano si no aplica los tributos. -/
example : VinculadoPor .organoDelArticulo88_5 ⟨true, false⟩ = false := by decide

/-- [LGT 12.3] Pero sí alcanzan a una entidad que aplica los tributos sin ser órgano. -/
example : VinculadoPor .organoDelArticulo88_5 ⟨false, true⟩ = true := by decide

/-- [LGT 12.3] Las del Ministro no alcanzan a una entidad que no es órgano de la Administración
tributaria. -/
example : VinculadoPor .ministroDeHacienda ⟨false, true⟩ = false := by decide

/-- [LGT 12.3] Ninguna de las dos disposiciones alcanza a quien ni es órgano ni aplica los tributos. -/
theorem fuera_de_la_administracion_no_hay_vinculo (o : OrganoQueInterpreta) :
    VinculadoPor o ⟨false, false⟩ = false := by
  cases o <;> rfl

/-- [LGT 12.3] Las dos disposiciones se publican en el boletín oficial que corresponda. -/
def RequierePublicacion (_ : OrganoQueInterpreta) : Bool := true

/-- [LGT 12.3, párrafo quinto] La información pública previa es potestativa: las resoluciones «podrán ser
sometidas a información pública». -/
def InformacionPublicaObligatoria (_ : OrganoQueInterpreta) : Bool := false

/-- [LGT 12.3] Publicar es obligatorio para los dos órganos y la información pública no. -/
theorem publicacion_obligatoria (o : OrganoQueInterpreta) :
    RequierePublicacion o = true ∧ InformacionPublicaObligatoria o = false := by
  cases o <;> decide

/-! ## Calificación (art. 13) -/

/-- [LGT 13] Naturaleza jurídica del hecho, acto o negocio realizado. -/
inductive NaturalezaJuridica where
  | compraventa
  | donacion
  | permuta
  | arrendamiento
  | aportacionNoDineraria
  deriving Repr, DecidableEq

/-- [LGT 13] Hecho, acto o negocio con los datos que el artículo manda desatender y el que manda
atender. -/
structure NegocioJuridico where
  naturaleza : NaturalezaJuridica
  /-- Forma o denominación que le hubieran dado los interesados. -/
  denominacionDeLosInteresados : String
  /-- Tiene defectos que podrían afectar a su validez. -/
  defectosQueAfectanALaValidez : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 13] Las obligaciones tributarias se exigen con arreglo a la naturaleza jurídica del hecho, acto o
negocio, cualquiera que sea su forma o denominación y prescindiendo de los defectos de validez. -/
def NegocioJuridico.Calificacion (n : NegocioJuridico) : NaturalezaJuridica :=
  n.naturaleza

/-- [LGT 13] Una donación que las partes llaman «compraventa» se califica por su naturaleza. -/
example : (⟨.donacion, "compraventa", false⟩ : NegocioJuridico).Calificacion = .donacion := by decide

/-- [LGT 13] Un negocio con defectos de validez se califica igual. -/
example : (⟨.permuta, "permuta", true⟩ : NegocioJuridico).Calificacion = .permuta := by decide

/-- [LGT 13] La denominación de los interesados no altera la calificación. -/
theorem la_denominacion_no_altera_la_calificacion (n : NegocioJuridico) (d : String) :
    n.Calificacion = ({ n with denominacionDeLosInteresados := d } : NegocioJuridico).Calificacion :=
  rfl

/-- [LGT 13] Los defectos de validez tampoco: se califica prescindiendo de ellos. -/
theorem los_defectos_de_validez_no_alteran_la_calificacion (n : NegocioJuridico) (v : Bool) :
    n.Calificacion =
      ({ n with defectosQueAfectanALaValidez := v } : NegocioJuridico).Calificacion :=
  rfl

/-- [LGT 13] Dos negocios de la misma naturaleza se califican igual aunque los interesados les hayan dado
nombres distintos y uno de ellos tenga defectos de validez. -/
theorem misma_naturaleza_misma_calificacion (a b : NegocioJuridico)
    (h : a.naturaleza = b.naturaleza) : a.Calificacion = b.Calificacion := by
  show a.naturaleza = b.naturaleza
  exact h

/-- [LGT 13] Negocios de distinta naturaleza se califican de modo distinto. -/
theorem distinta_naturaleza_distinta_calificacion (a b : NegocioJuridico)
    (h : a.naturaleza ≠ b.naturaleza) : a.Calificacion ≠ b.Calificacion := by
  show a.naturaleza ≠ b.naturaleza
  exact h

/-! ## Prohibición de la analogía (art. 14) -/

/-- [LGT 14] Ámbitos en los que la analogía no puede extender el alcance de la norma. -/
inductive MateriaDeLaAnalogia where
  | hechoImponible
  | exenciones
  | beneficiosOIncentivosFiscales
  deriving Repr, DecidableEq

/-- [LGT 14] «No se admitirá la analogía para extender más allá de sus términos estrictos el ámbito del
hecho imponible, de las exenciones y demás beneficios o incentivos fiscales». -/
def MateriaDeLaAnalogia.AdmiteAnalogiaExtensiva (_ : MateriaDeLaAnalogia) : Bool := false

/-- [LGT 14] Supuesto de hecho que se quiere comprender en una norma. -/
structure SupuestoDeHecho where
  /-- Está comprendido en los términos estrictos de la norma. -/
  dentroDeLosTerminosEstrictos : Bool
  /-- Presenta identidad de razón con un supuesto previsto por la norma. -/
  identidadDeRazonConUnSupuestoPrevisto : Bool
  deriving Repr, DecidableEq

/-- [LGT 14] Alcance de la norma: sus términos estrictos y, solo si se admitiera la analogía, también los
supuestos que únicamente guardan identidad de razón. -/
def SupuestoDeHecho.Comprendido (s : SupuestoDeHecho) (m : MateriaDeLaAnalogia) : Bool :=
  s.dentroDeLosTerminosEstrictos ||
    (s.identidadDeRazonConUnSupuestoPrevisto && m.AdmiteAnalogiaExtensiva)

/-- [LGT 14] Lectura proposicional: el supuesto no se extiende a la materia por analogía. -/
def NoSeExtiendePorAnalogia (s : SupuestoDeHecho) (m : MateriaDeLaAnalogia) : Prop :=
  s.Comprendido m = false

instance (s : SupuestoDeHecho) (m : MateriaDeLaAnalogia) :
    Decidable (NoSeExtiendePorAnalogia s m) := by
  unfold NoSeExtiendePorAnalogia
  infer_instance

/-- [LGT 14] Un supuesto comprendido en los términos estrictos lo está. -/
example : (⟨true, false⟩ : SupuestoDeHecho).Comprendido .hechoImponible = true := by decide

/-- [LGT 14] Un supuesto no previsto, pero con identidad de razón, no queda comprendido en el hecho
imponible. -/
example : NoSeExtiendePorAnalogia ⟨false, true⟩ .hechoImponible := by decide

/-- [LGT 14] Ni en una exención. -/
example : NoSeExtiendePorAnalogia ⟨false, true⟩ .exenciones := by decide

/-- [LGT 14] Ni en un beneficio o incentivo fiscal. -/
example : NoSeExtiendePorAnalogia ⟨false, true⟩ .beneficiosOIncentivosFiscales := by decide

/-- [LGT 14] La identidad de razón no extiende el hecho imponible más allá de sus términos estrictos. -/
theorem la_analogia_no_extiende_el_hecho_imponible (s : SupuestoDeHecho)
    (h : s.dentroDeLosTerminosEstrictos = false) :
    s.Comprendido .hechoImponible = false := by
  simp [SupuestoDeHecho.Comprendido, MateriaDeLaAnalogia.AdmiteAnalogiaExtensiva, h]

/-- [LGT 14] Tampoco extiende una exención ni un beneficio fiscal: la prohibición alcanza a los tres
ámbitos. -/
theorem la_analogia_no_extiende (s : SupuestoDeHecho) (m : MateriaDeLaAnalogia)
    (h : s.dentroDeLosTerminosEstrictos = false) : s.Comprendido m = false := by
  cases m <;> simp [SupuestoDeHecho.Comprendido, MateriaDeLaAnalogia.AdmiteAnalogiaExtensiva, h]

/-- [LGT 14] La prohibición se refiere a extender, no a comprender: un supuesto que está en los términos
estrictos queda comprendido aunque no guarde identidad de razón con ningún otro. -/
theorem los_terminos_estrictos_bastan :
    (⟨true, false⟩ : SupuestoDeHecho).Comprendido .exenciones = true := by
  decide

/-! ## Conflicto en la aplicación de la norma tributaria (art. 15) -/

/-- [LGT 15.1] Acto o negocio, o conjunto de ellos, cuya regularización por conflicto se plantea. -/
structure ActoONegocio where
  /-- [LGT 15.1.a] Individualmente considerado, es notoriamente artificioso o impropio para la consecución
  del resultado obtenido. -/
  notoriamenteArtificiosoOImpropio : Bool
  /-- [LGT 15.1.a] Considerado en su conjunto, lo es. -/
  notoriamenteArtificiosoOImpropioEnSuConjunto : Bool
  /-- [LGT 15.1.b] De su utilización resultan efectos jurídicos o económicos relevantes distintos del ahorro
  fiscal y de los que se hubieran obtenido con los actos o negocios usuales o propios. -/
  efectosRelevantesDistintosDelAhorroFiscal : Bool
  /-- [LGT 15.1] Se evita total o parcialmente la realización del hecho imponible. -/
  evitaElHechoImponible : Bool
  /-- [LGT 15.1] Se minora la base o la deuda tributaria. -/
  minoraLaBaseOLaDeuda : Bool
  deriving Repr, DecidableEq

/-- [LGT 15.1] Existe conflicto cuando se evita total o parcialmente el hecho imponible o se minora la base
o la deuda mediante actos o negocios que, individualmente considerados o en su conjunto, sean notoriamente
artificiosos o impropios y de los que no resulten efectos jurídicos o económicos relevantes distintos del
ahorro fiscal y de los que se hubieran obtenido con los usuales o propios. -/
def ActoONegocio.HayConflicto (a : ActoONegocio) : Bool :=
  (a.evitaElHechoImponible || a.minoraLaBaseOLaDeuda) &&
    (a.notoriamenteArtificiosoOImpropio || a.notoriamenteArtificiosoOImpropioEnSuConjunto) &&
      !a.efectosRelevantesDistintosDelAhorroFiscal

/-- [LGT 15.1] Lectura proposicional del conflicto en la aplicación de la norma tributaria. -/
def HayConflictoEnLaAplicacion (a : ActoONegocio) : Prop := a.HayConflicto = true

instance (a : ActoONegocio) : Decidable (HayConflictoEnLaAplicacion a) := by
  unfold HayConflictoEnLaAplicacion
  infer_instance

/-- [LGT 15.1] Hay conflicto cuando concurren las dos circunstancias y se evita el hecho imponible. -/
example : HayConflictoEnLaAplicacion ⟨true, false, false, true, false⟩ := by decide

/-- [LGT 15.1.a] La artificiosidad puede apreciarse en el conjunto de los actos, no solo en cada uno. -/
example : HayConflictoEnLaAplicacion ⟨false, true, false, false, true⟩ := by decide

/-- [LGT 15.1.b] Si de la utilización resultan efectos relevantes distintos del ahorro fiscal, no hay
conflicto aunque el acto sea artificioso y ahorre impuestos. -/
example : ¬ HayConflictoEnLaAplicacion ⟨true, true, true, true, true⟩ := by decide

/-- [LGT 15.1] Sin artificiosidad no hay conflicto, aunque se evite el hecho imponible. -/
example : ¬ HayConflictoEnLaAplicacion ⟨false, false, false, true, true⟩ := by decide

/-- [LGT 15.1] Sin evitación del hecho imponible ni minoración de la base o de la deuda tampoco, aunque el
acto sea artificioso. -/
example : ¬ HayConflictoEnLaAplicacion ⟨true, true, false, false, false⟩ := by decide

/-- [LGT 15.1.b] El ahorro fiscal por sí solo no basta: si hay efectos relevantes distintos, no hay
conflicto. -/
theorem el_ahorro_fiscal_por_si_solo_no_basta (a : ActoONegocio)
    (h : a.efectosRelevantesDistintosDelAhorroFiscal = true) : a.HayConflicto = false := by
  simp [ActoONegocio.HayConflicto, h]

/-- [LGT 15.1.a] Sin artificiosidad, individual o en conjunto, no hay conflicto. -/
theorem sin_artificiosidad_no_hay_conflicto (a : ActoONegocio)
    (h1 : a.notoriamenteArtificiosoOImpropio = false)
    (h2 : a.notoriamenteArtificiosoOImpropioEnSuConjunto = false) : a.HayConflicto = false := by
  simp [ActoONegocio.HayConflicto, h1, h2]

/-- [LGT 15.1] Sin evitación del hecho imponible ni minoración de la base o de la deuda no hay conflicto. -/
theorem sin_evitacion_ni_minoracion_no_hay_conflicto (a : ActoONegocio)
    (h1 : a.evitaElHechoImponible = false) (h2 : a.minoraLaBaseOLaDeuda = false) :
    a.HayConflicto = false := by
  simp [ActoONegocio.HayConflicto, h1, h2]

/-- [LGT 15.2] Declaración del conflicto por la Administración tributaria. -/
structure DeclaracionDeConflicto where
  /-- Informe previo y favorable de la Comisión consultiva del art. 159. -/
  informePrevioYFavorableDeLaComisionConsultiva : Bool
  deriving Repr, DecidableEq

/-- [LGT 15.2] Para declarar el conflicto es necesario el previo informe favorable de la Comisión
consultiva del art. 159. -/
def DeclaracionDeConflicto.PuedeDeclararse (d : DeclaracionDeConflicto) : Bool :=
  d.informePrevioYFavorableDeLaComisionConsultiva

/-- [LGT 15.2] Con informe favorable se puede declarar. -/
example : (⟨true⟩ : DeclaracionDeConflicto).PuedeDeclararse = true := by decide

/-- [LGT 15.2] Sin él, no. -/
example : (⟨false⟩ : DeclaracionDeConflicto).PuedeDeclararse = false := by decide

/-- [LGT 15.2] El informe favorable es condición necesaria de la declaración. -/
theorem sin_informe_no_se_declara (d : DeclaracionDeConflicto)
    (h : d.informePrevioYFavorableDeLaComisionConsultiva = false) :
    d.PuedeDeclararse = false := by
  simp [DeclaracionDeConflicto.PuedeDeclararse, h]

/-- [LGT 15.3] Métodos alternativos de regularización. -/
inductive MetodoDeRegularizacion where
  /-- Aplicar la norma que hubiera correspondido a los actos o negocios usuales o propios. -/
  | aplicarLaNormaDeLosActosUsualesOPropios
  /-- Eliminar las ventajas fiscales obtenidas. -/
  | eliminarLasVentajasFiscalesObtenidas
  deriving Repr, DecidableEq

/-- [LGT 15.3] Liquidación que resulta de la declaración del conflicto. -/
structure LiquidacionPorConflicto where
  metodo : MetodoDeRegularizacion
  /-- [LGT 206 bis] Concurre la igualdad sustancial con un criterio administrativo publicado que el art. 206
  bis exige para sancionar. -/
  concurreElSupuestoDelArticulo206bis : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 15.3] En la liquidación se exige el tributo aplicando la norma que hubiera correspondido a los
actos usuales o propios o eliminando las ventajas fiscales obtenidas. -/
def LiquidacionPorConflicto.ExigeElTributo (_ : LiquidacionPorConflicto) : Bool := true

/-- [LGT 15.3] Y se liquidan intereses de demora. -/
def LiquidacionPorConflicto.LiquidaInteresesDeDemora (_ : LiquidacionPorConflicto) : Bool := true

/-- [LGT 15.3] El artículo no impone sanción por la regularización: solo procede cuando concurre el supuesto
del art. 206 bis, que exige acreditar la igualdad sustancial con un criterio administrativo publicado antes
del inicio del plazo de declaración. -/
def LiquidacionPorConflicto.ExigeSancion (l : LiquidacionPorConflicto) : Bool :=
  l.concurreElSupuestoDelArticulo206bis

/-- [LGT 15.3] El tributo se exige con cualquiera de los dos métodos. -/
example : (⟨.aplicarLaNormaDeLosActosUsualesOPropios, false⟩ : LiquidacionPorConflicto).ExigeElTributo = true :=
  by decide

/-- [LGT 15.3] Y con el otro. -/
example : (⟨.eliminarLasVentajasFiscalesObtenidas, false⟩ : LiquidacionPorConflicto).ExigeElTributo = true :=
  by decide

/-- [LGT 15.3] Sin el supuesto del art. 206 bis no hay sanción. -/
example : (⟨.eliminarLasVentajasFiscalesObtenidas, false⟩ : LiquidacionPorConflicto).ExigeSancion =
    false := by
  decide

/-- [LGT 206 bis] Con él, sí. -/
example : (⟨.eliminarLasVentajasFiscalesObtenidas, true⟩ : LiquidacionPorConflicto).ExigeSancion =
    true := by
  decide

/-- [LGT 15.3] [LGT 206 bis] Con el supuesto del art. 206 bis, la regularización por conflicto lleva
sanción: la sanción sigue al supuesto y no a la declaración del conflicto. -/
theorem con_206bis_si_hay_sancion (l : LiquidacionPorConflicto)
    (h : l.concurreElSupuestoDelArticulo206bis = true) : l.ExigeSancion = true := by
  simp [LiquidacionPorConflicto.ExigeSancion, h]

/-- [LGT 15.3] [LGT 206 bis] Sin el supuesto del art. 206 bis, la declaración del conflicto no lleva
sanción: el art. 15.3 solo impone el tributo y los intereses de demora. -/
theorem sin_206bis_no_hay_sancion (l : LiquidacionPorConflicto)
    (h : l.concurreElSupuestoDelArticulo206bis = false) : l.ExigeSancion = false := by
  simp [LiquidacionPorConflicto.ExigeSancion, h]

/-- [LGT 15.3] [LGT 206 bis] La sanción no depende del método de regularización elegido: si la liquidación
sanciona con uno de los dos métodos, sanciona igual con el otro, porque lo que la decide es el supuesto del
art. 206 bis. -/
theorem la_sancion_no_depende_del_metodo (m n : MetodoDeRegularizacion) (b : Bool)
    (h : (⟨m, b⟩ : LiquidacionPorConflicto).ExigeSancion = true) :
    (⟨n, b⟩ : LiquidacionPorConflicto).ExigeSancion = true := by
  simpa [LiquidacionPorConflicto.ExigeSancion] using h

/-! ## Simulación (art. 16) -/

/-- [LGT 16.1] Acto o negocio en el que puede existir simulación. -/
structure ActoConSimulacion where
  /-- Hecho imponible que las partes declaran. -/
  hechoDeclarado : NaturalezaJuridica
  /-- Hecho imponible efectivamente realizado por las partes. -/
  hechoEfectivamenteRealizado : NaturalezaJuridica
  haySimulacion : Bool
  deriving Repr, DecidableEq

/-- [LGT 16.1] En los actos o negocios en los que exista simulación, el hecho imponible gravado es el
efectivamente realizado por las partes. -/
def ActoConSimulacion.HechoImponibleGravado (a : ActoConSimulacion) : NaturalezaJuridica :=
  if a.haySimulacion then a.hechoEfectivamenteRealizado else a.hechoDeclarado

/-- [LGT 16.1] Una donación encubierta bajo apariencia de compraventa se grava como donación. -/
example : (⟨.compraventa, .donacion, true⟩ : ActoConSimulacion).HechoImponibleGravado = .donacion := by
  decide

/-- [LGT 16.1] Sin simulación se grava el hecho declarado. -/
example :
    (⟨.compraventa, .donacion, false⟩ : ActoConSimulacion).HechoImponibleGravado = .compraventa := by
  decide

/-- [LGT 16.1] Hay simulación y el hecho imponible gravado es el efectivamente realizado por las partes. -/
theorem con_simulacion_se_grava_el_hecho_efectivo (a : ActoConSimulacion)
    (h : a.haySimulacion = true) : a.HechoImponibleGravado = a.hechoEfectivamenteRealizado := by
  unfold ActoConSimulacion.HechoImponibleGravado
  exact ite_eq_left h

/-- [LGT 16.1] Sin simulación se grava el hecho declarado. -/
theorem sin_simulacion_se_grava_el_declarado (a : ActoConSimulacion)
    (h : a.haySimulacion = false) : a.HechoImponibleGravado = a.hechoDeclarado := by
  unfold ActoConSimulacion.HechoImponibleGravado
  exact ite_eq_right (by simp [h])

/-- [LGT 16.1] La calificación por simulación prescinde de lo declarado: dos actos con el mismo hecho
efectivamente realizado pero distinta apariencia se gravan igual. -/
theorem la_apariencia_no_cambia_el_hecho_gravado (efectivo apariencia1 apariencia2 : NaturalezaJuridica) :
    (⟨apariencia1, efectivo, true⟩ : ActoConSimulacion).HechoImponibleGravado =
      (⟨apariencia2, efectivo, true⟩ : ActoConSimulacion).HechoImponibleGravado := by
  rw [con_simulacion_se_grava_el_hecho_efectivo ⟨apariencia1, efectivo, true⟩ rfl,
    con_simulacion_se_grava_el_hecho_efectivo ⟨apariencia2, efectivo, true⟩ rfl]

/-- [LGT 16.2] Declaración de la simulación por la Administración tributaria. -/
structure DeclaracionDeSimulacion where
  /-- Se declara en el correspondiente acto de liquidación. -/
  enElActoDeLiquidacion : Bool
  /-- La calificación produce otros efectos que los exclusivamente tributarios. -/
  produceEfectosNoTributarios : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 16.2] La simulación se declara en el acto de liquidación y sin que la calificación produzca más
efectos que los exclusivamente tributarios. -/
def DeclaracionDeSimulacion.Valida (d : DeclaracionDeSimulacion) : Bool :=
  d.enElActoDeLiquidacion && !d.produceEfectosNoTributarios

/-- [LGT 16.2] Declarada en la liquidación y sin efectos civiles, es válida. -/
example : (⟨true, false⟩ : DeclaracionDeSimulacion).Valida = true := by decide

/-- [LGT 16.2] Declarada fuera de la liquidación, no. -/
example : (⟨false, false⟩ : DeclaracionDeSimulacion).Valida = false := by decide

/-- [LGT 16.2] Y con efectos no tributarios, tampoco. -/
example : (⟨true, true⟩ : DeclaracionDeSimulacion).Valida = false := by decide

/-- [LGT 16.2] La calificación no produce otros efectos que los tributarios. -/
theorem la_simulacion_no_produce_efectos_no_tributarios (d : DeclaracionDeSimulacion)
    (h : d.produceEfectosNoTributarios = true) : d.Valida = false := by
  simp [DeclaracionDeSimulacion.Valida, h]

/-- [LGT 16.2] Y ha de hacerse en el acto de liquidación. -/
theorem la_simulacion_se_declara_en_la_liquidacion (d : DeclaracionDeSimulacion)
    (h : d.enElActoDeLiquidacion = false) : d.Valida = false := by
  simp [DeclaracionDeSimulacion.Valida, h]

/-- [LGT 16.3] Regularización que procede como consecuencia de la simulación. -/
structure RegularizacionPorSimulacion where
  /-- El incumplimiento es sancionable. -/
  procedeSancion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 16.3] En la regularización se exigen los intereses de demora. -/
def RegularizacionPorSimulacion.ExigeInteresesDeDemora (_ : RegularizacionPorSimulacion) : Bool := true

/-- [LGT 16.3] Y, en su caso, la sanción pertinente. -/
def RegularizacionPorSimulacion.ExigeSancion (r : RegularizacionPorSimulacion) : Bool :=
  r.procedeSancion

/-- [LGT 16.3] Los intereses de demora se exigen siempre. -/
example : ({} : RegularizacionPorSimulacion).ExigeInteresesDeDemora = true := by decide

/-- [LGT 16.3] La sanción, solo en su caso. -/
example : ({ procedeSancion := true } : RegularizacionPorSimulacion).ExigeSancion = true := by decide

/-- [LGT 16.3] Sin incumplimiento sancionable no hay sanción, pero los intereses se liquidan igual. -/
theorem sin_sancion_pero_con_intereses (r : RegularizacionPorSimulacion)
    (h : r.procedeSancion = false) :
    r.ExigeSancion = false ∧ r.ExigeInteresesDeDemora = true := by
  constructor
  · simp [RegularizacionPorSimulacion.ExigeSancion, h]
  · rfl

/-- [LGT 16.3] Los intereses de demora no dependen de que la sanción proceda. -/
theorem los_intereses_no_dependen_de_la_sancion (a b : Bool) :
    ({ procedeSancion := a } : RegularizacionPorSimulacion).ExigeInteresesDeDemora =
      ({ procedeSancion := b } : RegularizacionPorSimulacion).ExigeInteresesDeDemora :=
  rfl

/-! ## Comprobaciones de conjunto -/

/-- [LGT 4.1] [LGT 8] La reserva de ley y la potestad originaria coinciden en exigir ley: ninguna materia
del catálogo cabe en norma reglamentaria y el Estado no establece tributos por reglamento. -/
theorem reserva_y_potestad_exigen_ley (m : MateriaReservadaALey) :
    CabeEn m .reglamentaria = false ∧ PuedeEstablecer .estado .reglamento true = false := by
  constructor
  · rfl
  · decide

/-- [LGT 7.1] [LGT 8] La reserva de ley del art. 8 excluye las fuentes reglamentarias del art. 7.1.e),
tanto el reglamento como la ordenanza fiscal. -/
theorem la_reserva_alcanza_a_las_fuentes_reglamentarias (f : FuenteDelOrdenamientoTributario)
    (h : rangoDeLaFuente f = .reglamentaria) (m : MateriaReservadaALey) :
    CabeEn m (rangoDeLaFuente f) = false := by
  cases f <;> first | rfl | exact absurd h (by decide)

/-- [LGT 7.1] [LGT 8] Ninguna de las diecinueve materias reservadas puede regularse por las dos fuentes
reglamentarias del art. 7.1.e): ni el reglamento ni la ordenanza fiscal deciden la materia reservada, que a
la ordenanza solo le queda en el margen de concreción que la ley le deja (v. `reserva_excluye_el_reglamento`,
donde está la interpretación con su caso y su fuente). -/
theorem reserva_frente_a_reglamento_y_ordenanza :
    catalogoReservado.all
      (fun m => !(CabeEn m (rangoDeLaFuente .reglamento)) &&
        !(CabeEn m (rangoDeLaFuente .ordenanzaFiscal))) = true := by
  decide

/-- [LGT 2.2] [LGT 8.a] La clase de tributo depende del hecho imponible, y la delimitación de este está
reservada a ley: la clasificación del art. 2.2 no puede fijarse por reglamento. -/
theorem la_clase_de_tributo_no_se_fija_por_reglamento :
    CabeEn .delimitacionDelHechoImponible .reglamentaria = false ∧
      claseDeTributo .dominioPublicoOServicioPublico = .tasa := by
  constructor
  · rfl
  · decide

/-- [LGT 15.1] [LGT 16.1] El conflicto y la simulación son instituciones distintas: el conflicto depura
actos artificiosos sin efectos distintos del ahorro y lleva siempre el tributo y los intereses; la
simulación grava el hecho efectivamente realizado y puede llevar sanción. -/
theorem conflicto_y_simulacion_son_distintos :
    (⟨true, false, false, true, false⟩ : ActoONegocio).HayConflicto = true ∧
      (⟨.compraventa, .donacion, true⟩ : ActoConSimulacion).HechoImponibleGravado = .donacion ∧
        (⟨.aplicarLaNormaDeLosActosUsualesOPropios, false⟩ :
            LiquidacionPorConflicto).ExigeSancion = false ∧
          (⟨.compraventa, .donacion, false⟩ : ActoConSimulacion).HechoImponibleGravado =
            .compraventa := by
  decide

/-- [LGT 10.2] [LGT 16.3] La retroactividad favorable del art. 10.2 alcanza a las normas sancionadoras y de
recargos respecto de actos no firmes, y a las demás solo si disponen ellas mismas la retroactividad; y la
sanción de la simulación del art. 16.3 solo procede cuando el incumplimiento es sancionable. -/
theorem retroactividad_y_sancion_son_cuestiones_distintas :
    EsRetroactiva ⟨.infraccionesYSanciones, false, true, false⟩ = true ∧
      EsRetroactiva ⟨.otra, false, true, false⟩ = false ∧
        ({ procedeSancion := true } : RegularizacionPorSimulacion).ExigeSancion = true := by
  decide

end LeyEspanola.LGT.PrincipiosYFuentes
