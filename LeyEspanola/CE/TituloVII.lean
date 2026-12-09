import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloVIII
import LeyEspanola.CE.TituloVI

/-!
# Título VII. Economía y Hacienda (arts. 128-136)

Se formaliza:
* la reserva al sector público de recursos o servicios esenciales y la intervención de empresas
  ([CE 128.2]);
* la reserva de ley sobre la participación en la Seguridad Social ([CE 129.1]);
* la planificación económica: la ley que la autoriza y su elaboración por el Gobierno ([CE 131.1],
  [CE 131.2]);
* el régimen de los bienes de dominio público y comunales, los bienes de dominio público estatal y
  la reserva de ley sobre los patrimonios ([CE 132.1], [CE 132.2], [CE 132.3]);
* la potestad tributaria originaria del Estado, la de las Comunidades Autónomas y Corporaciones
  locales, los beneficios fiscales y el sometimiento del gasto a la ley ([CE 133.1], [CE 133.2],
  [CE 133.3], [CE 133.4]);
* los Presupuestos Generales del Estado: quién los elabora y aprueba, su carácter anual, el plazo
  de presentación, la prórroga automática, la facultad del Gobierno tras su aprobación, la
  conformidad del Gobierno para las enmiendas que aumenten el gasto y la prohibición de crear
  tributos ([CE 134.1] a [CE 134.7]);
* la estabilidad presupuestaria, los límites de déficit y de deuda, la prioridad absoluta del pago
  de la deuda y los supuestos excepcionales apreciados por el Congreso ([CE 135.1] a [CE 135.6]);
* el Tribunal de Cuentas: dependencia, censura de cuentas, informe anual, garantías de sus miembros
  y reserva de ley orgánica ([CE 136.1] a [CE 136.4]).

Interpretaciones:
* En el art. 132.3 la ley es la del Estado (`EsLeyEstatal`): el Patrimonio del Estado y el Patrimonio
  Nacional los regula la ley que aprueban las Cortes Generales, orgánica u ordinaria, no la ley
  autonómica ni el reglamento. Que `RegulaPatrimonios` excluya además el decreto-ley y el decreto
  legislativo es la convención de ley formal del módulo, la misma que aplica `Nucleo/Fuentes.lean`, y
  no una prohibición que el art. 132.3 diga: el precepto se limita a «por ley» y no resuelve qué
  normas del Gobierno caben en la materia, que es lo que deciden el art. 82 y el art. 86.1.
  En los arts. 133.1 y 133.3 la reserva es relativa, como la tributaria en general: la satisface la
  ley del Estado y también una norma con rango de ley —el decreto-ley y el decreto legislativo— que
  respete los límites de los arts. 86.1 y 82.4 (`SatisfaceLaReservaTributaria`). En el art. 129.1 el
  texto no atribuye la ley a un legislador concreto y vale la del Estado o la de la Comunidad, según
  el título competencial.
  Caso: un real decreto-ley que prorroga una bonificación existente sin crear el tributo ni tocar sus
  elementos esenciales satisface la reserva del art. 133.3; uno que crea un tributo nuevo, no, y una
  ley autonómica tampoco.
  Fuente: Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133): la
  reserva de ley tributaria es «de carácter relativo», de modo que el decreto-ley no queda excluido
  sin más; su uso lo limita el art. 86.1 (el deber general de contribuir del art. 31.1), con las SSTC
  189/2005 y 104/2015; para el decreto legislativo, el art. 82.4. Para el art. 132.3, Sinopsis del
  art. 132; para el art. 129.1, Sinopsis del art. 129 y STC 39/1986.
* El art. 134.3 dice «al menos tres meses antes de la expiración» y no da una cifra en días: como el
  ejercicio económico acaba siempre el 31 de diciembre, la presentación más tardía es el 30 de
  septiembre y del 30 de septiembre al 31 de diciembre van 92 días, que es la conversión de los casos.
  La cifra entra como parámetro `diasPorTresMeses`, no como constante, porque el texto no fija la
  equivalencia; lo mismo vale para los cinco meses del art. 161.2, que se formalizan en el Título IX.
  Caso: unos Presupuestos presentados el 1 de octubre, con un ejercicio que expira el 31 de diciembre,
  quedan a 91 días: fuera de plazo con la conversión de 92 y dentro con una de 90.
  Fuente: Sinopsis del art. 134 (https://constitucion.congreso.es/detalle-articulo?numero=134): los
  Presupuestos «entrarán en vigor el 1 de enero del ejercicio siguiente», y no da regla de cómputo;
  RCD 90.1 (los plazos por meses, de fecha a fecha) y LOTC 80 (el cómputo de plazos, supletoriamente,
  por la LOPJ y la LEC). El rango «de 89 a 92 días» es genérico y no tiene fuente.
* El art. 134.7 prohíbe que la Ley de Presupuestos cree tributos y solo permite modificarlos cuando una
  ley tributaria sustantiva lo prevea; no contiene, en cambio, el límite material de contenido de esa
  ley —que no es cauce de cualquier materia—, que deriva de los arts. 66.2 y 134.1 y de la doctrina del
  Tribunal Constitucional. Ese límite no se modela aquí: el módulo comprueba la creación y la
  modificación de tributos y nada más.
  Caso: una Ley de Presupuestos que, junto a la habilitación de los gastos, regula el régimen de una
  profesión titulada no crea ni modifica tributos, así que cumple el art. 134.7 tal como aquí se
  formaliza; su tacha, si la hay, sería el límite material de los arts. 66.2 y 134.1, que este módulo
  no comprueba.
  Fuente: SSTC 27/1981 y 76/1992, sobre la función y los límites de la Ley de Presupuestos; Sinopsis del
  art. 134 (https://constitucion.congreso.es/detalle-articulo?numero=134), que trata el contenido de
  esa ley y su límite material.
* El art. 135.2 mide el déficit estructural en relación con el producto interior bruto; se modela
  como un número natural en décimas de punto del PIB, con el margen de la Unión Europea como
  `Option Nat` (el texto dice «en su caso») y el de la ley orgánica como dato. El apartado 2 solo
  rige desde 2020 según la disposición adicional única.3 de la reforma de 2011.
  Caso: con la ley orgánica en 4 décimas y la Unión Europea en 3, un déficit de 3 décimas cabe y uno
  de 5 no cabe con ninguno de los dos márgenes: aprieta el menor.
  Fuente: CE 135.2 y la nota del texto consolidado sobre la entrada en vigor en 2020; Sinopsis del
  art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135), que recoge el 0,4 % del PIB
  de la LO 2/2012 y el límite de la Unión Europea si es inferior.
* El art. 135.2 exige a las Entidades Locales «equilibrio presupuestario», concepto que la
  Constitución no define: la ley de desarrollo lo precisa como «equilibrio o superávit» y no lo
  identifica con el déficit estructural cero; se modela como un dato booleano que verifica esa ley.
  Caso: un Ayuntamiento que cierra el ejercicio con superávit del 2 % cumple el equilibrio, porque la
  ley admite el superávit; uno con déficit presupuestario no lo cumple.
  Fuente: LO 2/2012, de Estabilidad Presupuestaria y Sostenibilidad Financiera, art. 11.4
  (fuentes/es/BOE-A-2012-5730.md): «Las Corporaciones Locales deberán mantener una posición de
  equilibrio o superávit presupuestario»; es distinto del déficit estructural del art. 11.2
  («definido como déficit ajustado del ciclo, neto de medidas excepcionales y temporales»), que es la
  medida de las demás Administraciones. Sinopsis del art. 135
  (https://constitucion.congreso.es/detalle-articulo?numero=135), que remite a esa ley.
* El art. 135.1 sujeta a todas las Administraciones Públicas, pero el 135.2 solo pone límites
  numéricos al Estado, a las Comunidades Autónomas y a las Entidades Locales; la Seguridad Social
  queda sujeta al principio de estabilidad sin límite cifrado en el texto.
  Caso: una entidad de la Seguridad Social con un déficit estructural del 1 % del PIB no infringe el
  límite cifrado del 135.2, que no la alcanza, pero su actuación ha de adecuarse a la estabilidad del
  135.1.
  Fuente: CE 135.1 y 135.2; Sinopsis del art. 135
  (https://constitucion.congreso.es/detalle-articulo?numero=135): la Constitución «comienza por
  establecer un principio de actuación de todas las Administraciones Públicas» y no menciona a la
  Seguridad Social.
* El art. 135.3 prohíbe enmendar los créditos de la deuda «mientras se ajusten a las condiciones de
  la ley de emisión»; fuera de ese supuesto el precepto no prohíbe la modificación.
  Caso: una enmienda que reduce el crédito de intereses de una deuda cuyas condiciones fija la ley de
  emisión está prohibida; la que adapta un crédito que ya no se ajusta a esas condiciones no lo está.
  Fuente: CE 135.3; Sinopsis del art. 135, que no trata la modificación de esos créditos.
* El art. 132.1 no declara que los bienes de dominio público «tengan» los principios de
  inalienabilidad, imprescriptibilidad e inembargabilidad: manda a la ley reguladora que se inspire
  en ellos y que regule la desafectación. Se modela ese mandato, no una cualidad absoluta de los
  bienes, y el precepto no se pronuncia sobre los bienes patrimoniales.
  Caso: un solar municipal no afectado a ningún servicio (patrimonial) embargado por un acreedor no
  queda protegido por el art. 132.1.
  Fuente: Sinopsis del art. 132 (https://constitucion.congreso.es/detalle-articulo?numero=132): la
  inembargabilidad «solo es constitucional respecto de los bienes demaniales», según las SSTC 166/1998
  y 201/1998, de modo que los patrimoniales pueden embargarse si no están afectados a un servicio
  público.
* El art. 132.2 remite a la ley la determinación de los bienes de dominio público **estatal** y
  enumera algunos «en todo caso»; se modela como que los enumerados lo son siempre y los demás solo
  si una ley del Estado los declara (`determinadoPorLeyEstatal`). El predicado es de demanio estatal,
  no de demanialidad a secas: un bien que declare demanial una ley autonómica es demanio de la
  Comunidad y no entra en el precepto.
  Caso: una playa es de dominio público estatal sin declaración legal; una cantera propiedad del
  Estado que ninguna ley declara demanial no lo es; si la declara demanial una ley autonómica tampoco
  es dominio público estatal, aunque sí sea demanio autonómico.
  Fuente: Sinopsis del art. 132 (https://constitucion.congreso.es/detalle-articulo?numero=132): desde
  la Constitución, según la STC 149/1991, «todos los espacios enumerados en el artículo 132.2 se
  integran en el dominio público del Estado»; los demás lo son por ley formal. El resumen de la
  Sinopsis añade que la declaración legal de demanialidad no puede hacerse desproporcionadamente, en
  la línea de la STC 227/1988; la frase es del resumen y no se cita como literal de esa sentencia.

No formalizado:
- [CE 128.1] no formalizado: proclama que toda la riqueza del país está subordinada al interés general, sin regla comprobable.
- [CE 129.2] no formalizado: manda a los poderes públicos promover la participación en la empresa y fomentar las cooperativas, sin fijar una regla comprobable.
- [CE 130.1] no formalizado: manda atender a la modernización y desarrollo de los sectores económicos, sin fijar una regla comprobable.
- [CE 130.2] no formalizado: manda dispensar un tratamiento especial a las zonas de montaña, sin fijar una regla comprobable.
- [CE 136.2] no formalizado en parte: «sin perjuicio de su propia jurisdicción» reserva al Tribunal de Cuentas la función jurisdiccional de exigir responsabilidades; el modelo solo recoge el informe anual y no la enjuicia.
-/

namespace LeyEspanola.CE.TituloVII

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 135.4, tras la reforma de 2011: «catástrofes naturales, recesión económica o situaciones
  de emergencia extraordinaria que escapen al control del Estado y perjudiquen considerablemente la
  situación financiera o la sostenibilidad económica o social del Estado», apreciadas por la mayoría
  absoluta del Congreso. `false` = las dos condiciones («escapen al control del Estado» y
  «perjudiquen considerablemente») se exigen solo a las «situaciones de emergencia extraordinaria», que
  es el sustantivo al que el relativo «que» se refiere por proximidad: las catástrofes naturales y la
  recesión económica bastan por sí solas si el Congreso las aprecia por mayoría absoluta. Es la lectura
  adoptada por defecto, porque es la que sigue la redacción literal del precepto, que no extiende las
  condiciones a las tres causas. `true` = las dos condiciones se exigen a las tres causas.
  Caso: una recesión económica que el Gobierno pudo evitar (no «escapa al control del Estado») permite
  superar los límites con `false` —si el Congreso lo aprecia por mayoría absoluta— y no con `true`; una
  emergencia extraordinaria igual de controlada no los permite con ninguna de las dos lecturas. El eje
  del perjuicio se mueve igual: una catástrofe natural que no perjudica considerablemente autoriza la
  superación con `false` (`catastrofeSinPerjuicio`) y no con `true`; una emergencia extraordinaria que
  sí escapa al control del Estado pero no perjudica no la autoriza con ninguna de las dos
  (`emergenciaSinPerjuicio`).
  Fuente: CE 135.4; Sinopsis del art. 135
  (https://constitucion.congreso.es/detalle-articulo?numero=135), que ya parafraseaba la condición como
  referida a las «situaciones de emergencia extraordinaria» y no dice que alcance a las catástrofes ni
  a la recesión; la LO 2/2012, que podría zanjarlo, no está en `fuentes/es/`. -/
  condicionesDel1354ParaTodasLasCausas : Bool := false
  /-- Art. 131.2: «El Gobierno elaborará los proyectos de planificación, de acuerdo con las
  previsiones que le sean suministradas por las Comunidades Autónomas». `false` = basta con que las
  previsiones se hayan recabado al elaborar el proyecto (lectura adoptada, que es la que el texto
  permite comprobar sin decidir el contenido de la planificación); `true` = las previsiones vinculan,
  de modo que el proyecto ha de recogerlas. Ninguna de las dos ramas es una tesis sobre la corrección
  constitucional del proyecto: `Conforme` comprueba solo lo que el apartado deja ver en el expediente,
  y el art. 131.2 no impone un deber judicializable de motivación para los proyectos de ley —no
  establece cauce ni sanción para exigir que el proyecto recoja lo que las Comunidades le
  suministran—, de modo que desatenderlas no es un vicio que este predicado pueda declarar. El grado
  intermedio de ponderación política —recabar las previsiones y pesarlas sin quedar vinculado por
  ellas— no se formaliza como predicado: queda entre las dos ramas, sin llamarse conforme ni
  disconforme.
  Caso: el Gobierno recaba las previsiones de Cataluña y las descarta: satisface el `Conforme` de la
  lectura adoptada y no el de la que las hace vinculantes; que descartarlas sea reprochable en lo
  político no lo dice el modelo, que no tiene predicado para ese juicio.
  Fuente: CE 131.2; Sinopsis del art. 131
  (https://constitucion.congreso.es/detalle-articulo?numero=131), que respalda el Consejo del apartado
  2 pero no analiza qué significa «de acuerdo con las previsiones». -/
  previsionesAutonomicasVinculan : Bool := false

/-! ## «Ley» en las reservas de este título

`EsLeyEstatal`, `EsLeyAutonomica` y `TieneRangoDeLey` viven en `Nucleo/Fuentes.lean`: las reservas
de ley de los arts. 129.1, 132.3, 133.1 y 133.3 son las mismas que las del Título III (art. 81) y las
del Título VI (arts. 124.3 y 127.2), y así se declaran una sola vez. La reserva de los arts. 133.1 y
133.3, que es relativa, se modela aquí. -/

example : EsLeyEstatal .leyOrdinaria := by decide
example : EsLeyEstatal .leyOrganica := by decide
example : ¬ EsLeyEstatal .decretoLey := by decide
example : EsLeyAutonomica .leyAutonomica := by decide
example : TieneRangoDeLey .decretoLegislativo := by decide
example : ¬ TieneRangoDeLey .reglamento := by decide

/-- [CE 133.1] [CE 133.3] Una norma satisface la reserva de ley tributaria si es ley del Estado
formal o si, teniendo rango de ley, respeta los límites que el texto pone al decreto legislativo y al
decreto-ley. La reserva es relativa: ni el decreto-ley ni el decreto legislativo quedan excluidos sin
más. `respetaLosLimites` es el dato: no afectar al deber general de contribuir (art. 86.1) y no
salirse de la delegación (art. 82.4).

Caso: un real decreto-ley que prorroga una bonificación existente sin crear el tributo ni tocar sus
elementos esenciales satisface la reserva (`true`); uno que crea un tributo nuevo o cambia el hecho
imponible, no (`false`); un reglamento, nunca.
Fuente: Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133): la
reserva es «de carácter relativo», de modo que el decreto-ley no queda excluido sin más, y su uso lo
limita el art. 86.1 (el deber general de contribuir del art. 31.1), con las SSTC 189/2005 y 104/2015;
para el decreto legislativo, el art. 82.4. -/
def SatisfaceLaReservaTributaria (t : TipoNorma) (respetaLosLimites : Bool) : Prop :=
  EsLeyEstatal t ∨ ((t = .decretoLegislativo ∨ t = .decretoLey) ∧ respetaLosLimites = true)

instance (t : TipoNorma) (b : Bool) : Decidable (SatisfaceLaReservaTributaria t b) :=
  inferInstanceAs
    (Decidable (EsLeyEstatal t ∨ ((t = .decretoLegislativo ∨ t = .decretoLey) ∧ b = true)))

example : SatisfaceLaReservaTributaria .leyOrdinaria true := by decide
/-- Un decreto-ley que no toca los elementos esenciales del tributo satisface la reserva. -/
example : SatisfaceLaReservaTributaria .decretoLey true := by decide
/-- Un decreto legislativo con ley de bases precisa, también. -/
example : SatisfaceLaReservaTributaria .decretoLegislativo true := by decide
/-- Un decreto-ley que afecta al deber general de contribuir no la satisface. -/
example : ¬ SatisfaceLaReservaTributaria .decretoLey false := by decide
example : ¬ SatisfaceLaReservaTributaria .reglamento true := by decide

/-- El decreto-ley no queda excluido sin más de la reserva de ley tributaria: cabe mientras respete
el límite del art. 86.1, y no cabe cuando lo traspasa ([CE 133.1], [CE 133.3]). -/
theorem el_decreto_ley_cabe_en_la_reserva_tributaria :
    SatisfaceLaReservaTributaria .decretoLey true ∧
      ¬ SatisfaceLaReservaTributaria .decretoLey false := by
  decide

/-- La ley de la Comunidad no satisface las reservas que el texto atribuye a la ley del Estado: el
Patrimonio del Estado y el Patrimonio Nacional ([CE 132.3]) y la potestad originaria de establecer
tributos ([CE 133.1]) no se regulan por ley autonómica. -/
theorem la_ley_autonomica_no_satisface_la_reserva_estatal :
    ¬ EsLeyEstatal .leyAutonomica ∧ ¬ SatisfaceLaReservaTributaria .leyAutonomica true := by
  decide

/-! ## Iniciativa pública e intervención (art. 128.2) -/

/-- Medidas de intervención pública en la economía. -/
inductive MedidaEconomica where
  /-- Reserva al sector público de recursos o servicios esenciales. -/
  | reservaAlSectorPublico
  /-- Intervención de empresas. -/
  | intervencionDeEmpresas
  deriving Repr, DecidableEq

/-- Una decisión de intervención pública en la economía. -/
structure DecisionEconomica where
  medida : MedidaEconomica := .reservaAlSectorPublico
  /-- ¿Se adopta mediante ley? -/
  porLey : Bool := false
  /-- ¿Lo exige el interés general? (para la intervención de empresas). -/
  interesGeneral : Bool := false
  /-- ¿Recae la reserva sobre un recurso o servicio esencial? -/
  esencial : Bool := false
  deriving Repr, DecidableEq

/-- [CE 128.2] Se reconoce la iniciativa pública en la actividad económica; mediante ley se podrá
reservar al sector público recursos o servicios esenciales, especialmente en caso de monopolio, y
acordar la intervención de empresas cuando así lo exigiere el interés general.

Interpretación: «esenciales» es condición de la reserva, mientras que «especialmente en caso de
monopolio» es una orientación y no se exige; el interés general solo se exige para la intervención.
Caso: una ley que reserva al sector público el suministro de agua potable (servicio esencial) sin
monopolio ni declaración de interés general es admisible; una que interviene una empresa sin que lo
exija el interés general no lo es, y una que reserva al sector público las peluquerías tampoco.
Fuente: Sinopsis del art. 128 (https://constitucion.congreso.es/detalle-articulo?numero=128),
apartados IV a VI: la reserva «no conlleva necesaria e inexorablemente el efecto del monopolio», ha de
estar justificada, ser proporcionada y recaer solo en recursos o servicios esenciales. -/
def DecisionEconomica.Admisible (d : DecisionEconomica) : Prop :=
  d.porLey = true ∧
    (d.medida = .reservaAlSectorPublico → d.esencial = true) ∧
    (d.medida = .intervencionDeEmpresas → d.interesGeneral = true)

instance (d : DecisionEconomica) : Decidable d.Admisible := by
  unfold DecisionEconomica.Admisible
  infer_instance

example : DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, true, false, true⟩ := by decide
example : DecisionEconomica.Admisible ⟨.intervencionDeEmpresas, true, true, false⟩ := by decide
/-- La reserva de un servicio no esencial no cabe, ni siquiera con ley. -/
example : ¬ DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, true, false, false⟩ := by decide
example : ¬ DecisionEconomica.Admisible ⟨.intervencionDeEmpresas, true, false, true⟩ := by decide
example : ¬ DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, false, true, true⟩ := by decide

/-- La intervención de empresas exige ley e interés general: sin interés general no cabe aunque
haya ley ([CE 128.2]). -/
theorem intervencion_sin_interes_general_no_cabe :
    ¬ DecisionEconomica.Admisible ⟨.intervencionDeEmpresas, true, false, false⟩ := by decide

/-- Y sin ley no cabe ni la reserva de recursos o servicios esenciales ([CE 128.2]). -/
theorem reserva_al_sector_publico_exige_ley :
    ¬ DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, false, true, true⟩ := by decide

/-- La reserva ha de recaer sobre un recurso o servicio esencial: la ley que reserva al sector
público una actividad no esencial no cumple el art. 128.2 ([CE 128.2]). -/
theorem la_reserva_ha_de_ser_de_lo_esencial :
    ¬ DecisionEconomica.Admisible ⟨.reservaAlSectorPublico, true, false, false⟩ := by decide

/-! ## Participación en la Seguridad Social (art. 129.1) -/

/-- [CE 129.1] La ley establecerá las formas de participación de los interesados en la Seguridad
Social y en la actividad de los organismos públicos cuya función afecte directamente a la calidad
de la vida o al bienestar general. Se formaliza la reserva de ley; las formas concretas son datos.
El precepto no atribuye esa ley a un legislador concreto: vale la del Estado y la de la Comunidad,
según el título competencial que resulte aplicable (arts. 148.1 y 149.1), que se modela en el
Título VIII (`TituloVIII.alcance149`). -/
def RegulaParticipacionSocial (t : TipoNorma) : Prop := EsLeyEstatal t ∨ EsLeyAutonomica t

instance (t : TipoNorma) : Decidable (RegulaParticipacionSocial t) :=
  inferInstanceAs (Decidable (EsLeyEstatal t ∨ EsLeyAutonomica t))

example : RegulaParticipacionSocial .leyOrdinaria := by decide
example : RegulaParticipacionSocial .leyAutonomica := by decide
example : ¬ RegulaParticipacionSocial .reglamento := by decide

/-- [CE 129.1] [CE 149.1.17.ª] La ley autonómica basta para la participación del art. 129.1 porque en
la Seguridad Social el Estado fija la legislación básica y la Comunidad la desarrolla y ejecuta: el
título competencial es el que decide, no una reserva estatal. -/
theorem la_participacion_social_admite_ley_autonomica :
    RegulaParticipacionSocial .leyAutonomica ∧
      TituloVIII.alcance149 .legislacionBasicaDeLaSeguridadSocial =
        .basesEstatalesDesarrolloYEjecucionAutonomicos := by
  decide

/-! ## Planificación económica (art. 131) -/

/-- [CE 131.1] El Estado, mediante ley, podrá planificar la actividad económica general para
atender a las necesidades colectivas, equilibrar y armonizar el desarrollo regional y sectorial y
estimular el crecimiento de la renta y de la riqueza y su más justa distribución. La ley es la del
Estado: el precepto no llama a la Comunidad. -/
def PlanificacionAdmisible (t : TipoNorma) : Prop := EsLeyEstatal t

instance (t : TipoNorma) : Decidable (PlanificacionAdmisible t) :=
  inferInstanceAs (Decidable (EsLeyEstatal t))

example : PlanificacionAdmisible .leyOrdinaria := by decide
example : ¬ PlanificacionAdmisible .leyAutonomica := by decide
example : ¬ PlanificacionAdmisible .reglamento := by decide

/-- La planificación económica se autoriza por ley del Estado: ni la ley autonómica ni el reglamento
bastan ([CE 131.1]). -/
theorem la_planificacion_necesita_ley_del_estado :
    ¬ PlanificacionAdmisible .leyAutonomica := by decide

/-- Un proyecto de planificación económica. -/
structure ProyectoDePlanificacion where
  /-- Órgano que lo elabora. -/
  elabora : Organo := .gobierno
  /-- ¿Se han recibido las previsiones de las Comunidades Autónomas? -/
  conPrevisionesDeLasComunidades : Bool := false
  /-- ¿Recoge el proyecto esas previsiones? (solo cuenta con el criterio
  `previsionesAutonomicasVinculan`). -/
  recogeLasPrevisiones : Bool := false
  /-- ¿Se ha recabado el asesoramiento y colaboración de los sindicatos y organizaciones
  profesionales, empresariales y económicas? -/
  conAsesoramientoDeLosSindicatos : Bool := false
  deriving Repr, DecidableEq

/-- ¿Está constituido el Consejo del art. 131.2, cuya composición y funciones se desarrollan por
ley? -/
structure ConsejoDePlanificacion where
  /-- ¿Lo ha constituido el Gobierno? -/
  constituido : Bool := false
  /-- ¿Se han desarrollado por ley su composición y sus funciones? -/
  desarrolladoPorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 131.2] A tal fin se constituirá un Consejo, cuya composición y funciones se desarrollarán
por ley. Es una obligación propia, distinta de la elaboración del proyecto.
Caso: un Gobierno que planifica sin constituir el Consejo ni enviar a las Cortes el proyecto de ley
que fija su composición incumple el apartado 2, aunque haya recabado las previsiones autonómicas.
Fuente: Sinopsis del art. 131 (https://constitucion.congreso.es/detalle-articulo?numero=131): el
Consejo sirve a la planificación «pero nada más que a eso», con la duda de la STC 76/1983 sobre
funciones más allá del asesoramiento, y no hay mandato imperativo de implantar la planificación. -/
def ConsejoDePlanificacion.Conforme (c : ConsejoDePlanificacion) : Prop :=
  c.constituido = true ∧ c.desarrolladoPorLey = true

instance (c : ConsejoDePlanificacion) : Decidable c.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 131.2] El Gobierno elaborará los proyectos de planificación, de acuerdo con las previsiones
que le sean suministradas por las Comunidades Autónomas y el asesoramiento y colaboración de los
sindicatos y otras organizaciones profesionales, empresariales y económicas.

El Consejo del precepto se modela aparte, en `ConsejoDePlanificacion`, porque el texto lo quiere «a
tal fin» y no como requisito de validez del proyecto. Qué se exige de las previsiones autonómicas es
el criterio `previsionesAutonomicasVinculan`.
Caso: el Gobierno recaba las previsiones de Cataluña y las descarta: el proyecto es conforme con la
lectura por defecto y no lo es con la que las hace vinculantes.
Fuente: Sinopsis del art. 131, que no analiza qué significa «de acuerdo con las previsiones». -/
def ProyectoDePlanificacion.Conforme (c : Criterios) (p : ProyectoDePlanificacion) : Prop :=
  p.elabora = .gobierno ∧ p.conPrevisionesDeLasComunidades = true ∧
    (c.previsionesAutonomicasVinculan = true → p.recogeLasPrevisiones = true) ∧
      p.conAsesoramientoDeLosSindicatos = true

instance (c : Criterios) (p : ProyectoDePlanificacion) : Decidable (p.Conforme c) := by
  unfold ProyectoDePlanificacion.Conforme
  infer_instance

example : ProyectoDePlanificacion.Conforme {} ⟨.gobierno, true, false, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme {} ⟨.cortesGenerales, true, true, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme {} ⟨.gobierno, false, true, true⟩ := by decide
example : ¬ ProyectoDePlanificacion.Conforme {} ⟨.gobierno, true, true, false⟩ := by decide
/-- Con la lectura que hace vinculantes las previsiones, el proyecto que las descarta no es
conforme. -/
example : ¬ ProyectoDePlanificacion.Conforme { previsionesAutonomicasVinculan := true }
    ⟨.gobierno, true, false, true⟩ := by decide
example : ProyectoDePlanificacion.Conforme { previsionesAutonomicasVinculan := true }
    ⟨.gobierno, true, true, true⟩ := by decide

/-- El proyecto de planificación lo elabora el Gobierno, no las Cámaras ([CE 131.2]). -/
theorem la_planificacion_la_elabora_el_gobierno (c : Criterios) :
    ¬ ProyectoDePlanificacion.Conforme c ⟨.cortesGenerales, true, true, true⟩ := by
  intro h
  exact absurd h.1 (by decide)

/-- Sin las previsiones de las Comunidades Autónomas no hay proyecto conforme: el art. 131.2 obliga
a elaborarlo de acuerdo con ellas ([CE 131.2]). -/
theorem sin_las_previsiones_autonomicas_no_hay_proyecto_conforme (c : Criterios)
    (p : ProyectoDePlanificacion) (h : p.conPrevisionesDeLasComunidades = false) : ¬ p.Conforme c := by
  intro hc
  exact absurd hc.2.1 (by simp [h])

/-- Sin el asesoramiento y la colaboración de los sindicatos tampoco ([CE 131.2]). -/
theorem sin_el_asesoramiento_sindical_no_hay_proyecto_conforme (c : Criterios)
    (p : ProyectoDePlanificacion) (h : p.conAsesoramientoDeLosSindicatos = false) :
    ¬ p.Conforme c := by
  intro hc
  exact absurd hc.2.2.2 (by simp [h])

/-- El criterio cambia el resultado: el proyecto que recaba las previsiones y las descarta es
conforme con la lectura por defecto y no lo es con la que las hace vinculantes ([CE 131.2]). -/
theorem la_lectura_del_131_2_importa :
    ProyectoDePlanificacion.Conforme {} ⟨.gobierno, true, false, true⟩ ∧
      ¬ ProyectoDePlanificacion.Conforme { previsionesAutonomicasVinculan := true }
        ⟨.gobierno, true, false, true⟩ := by
  decide

/-- El Consejo del art. 131.2 se desarrolla por ley: sin ley que fije su composición y funciones no
está conforme ([CE 131.2]). -/
theorem el_consejo_del_131_2_se_desarrolla_por_ley (c : ConsejoDePlanificacion)
    (h : c.desarrolladoPorLey = false) : ¬ c.Conforme := by
  simp [ConsejoDePlanificacion.Conforme, h]

/-! ## Bienes de dominio público (art. 132) -/

/-- [CE 132.1] Clases de bienes a que se refiere el precepto: los de dominio público y los
comunales. El apartado no se pronuncia sobre los bienes patrimoniales. -/
inductive ClaseDeBien where
  | dominioPublico
  | comunal
  deriving Repr, DecidableEq

/-- Principios del régimen jurídico de los bienes de dominio público y comunales. -/
inductive Principio where
  | inalienabilidad
  | imprescriptibilidad
  | inembargabilidad
  deriving Repr, DecidableEq

/-- Los tres principios del art. 132.1. -/
def principiosDel132_1 : List Principio :=
  [.inalienabilidad, .imprescriptibilidad, .inembargabilidad]

/-- La ley que regula el régimen jurídico de los bienes de dominio público y comunales. -/
structure RegimenJuridicoDeBienes where
  /-- Principios en que se inspira la ley reguladora. -/
  leyInspiradaEn : List Principio := []
  /-- ¿Regula la ley la desafectación? -/
  regulaLaDesafectacion : Bool := false
  /-- Clase de bien cuyo régimen regula. -/
  clase : ClaseDeBien := .dominioPublico
  deriving Repr

/-- [CE 132.1] La ley regulará el régimen jurídico de los bienes de dominio público y de los
comunales inspirándose en los principios de inalienabilidad, imprescriptibilidad e
inembargabilidad, así como su desafectación.

Es un mandato al legislador, no una cualidad absoluta de los bienes: la inalienabilidad y la
inembargabilidad admiten las excepciones que la propia ley reguladora establece (la desafectación es
una de ellas). -/
def RegimenJuridicoDeBienes.Conforme (r : RegimenJuridicoDeBienes) : Prop :=
  principiosDel132_1.all (fun p => r.leyInspiradaEn.elem p) = true ∧
    r.regulaLaDesafectacion = true

instance (r : RegimenJuridicoDeBienes) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : (⟨principiosDel132_1, true, .dominioPublico⟩ : RegimenJuridicoDeBienes).Conforme := by
  decide
example : (⟨principiosDel132_1, true, .comunal⟩ : RegimenJuridicoDeBienes).Conforme := by decide
example : ¬ (⟨[.inalienabilidad, .imprescriptibilidad], true, .dominioPublico⟩ :
    RegimenJuridicoDeBienes).Conforme := by decide
example : ¬ (⟨principiosDel132_1, false, .dominioPublico⟩ :
    RegimenJuridicoDeBienes).Conforme := by decide

/-- Una ley que regule los bienes de dominio público sin inspirarse en la inembargabilidad no cumple
el art. 132.1, aunque se inspire en los otros dos principios y regule la desafectación. -/
theorem sin_inembargabilidad_no_cumple_el_132_1 :
    ¬ (⟨[.inalienabilidad, .imprescriptibilidad], true, .dominioPublico⟩ :
        RegimenJuridicoDeBienes).Conforme := by
  decide

/-- El precepto manda regular la desafectación: una ley que solo fije los principios no lo cumple
([CE 132.1]). -/
theorem la_ley_debe_regular_la_desafectacion (r : RegimenJuridicoDeBienes)
    (h : r.regulaLaDesafectacion = false) : ¬ r.Conforme := by
  simp [RegimenJuridicoDeBienes.Conforme, h]

/-- Bienes que el art. 132.2 declara de dominio público estatal en todo caso, y el resto. -/
inductive BienDemarcacion where
  | zonaMaritimoTerrestre
  | playas
  | marTerritorial
  | recursosZonaEconomica
  | plataformaContinental
  /-- Cualquier otro bien. -/
  | otro
  deriving Repr, DecidableEq

/-- Clasificación de un bien a efectos del art. 132.2. -/
structure ClasificacionDeBien where
  bien : BienDemarcacion := .otro
  /-- ¿Lo ha declarado una ley del Estado bien de dominio público estatal? (solo para los no
  enumerados). Una declaración de ley autonómica no cuenta: hace demanio autonómico, no estatal. -/
  determinadoPorLeyEstatal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 132.2] Son bienes de dominio público estatal los que determine la ley y, en todo caso, la
zona marítimo-terrestre, las playas, el mar territorial y los recursos naturales de la zona
económica y la plataforma continental. «La ley» es la del Estado: un bien no enumerado que una ley
autonómica declara demanial no satisface este predicado, aunque sea demanio de la Comunidad. -/
def ClasificacionDeBien.DominioPublicoEstatal (c : ClasificacionDeBien) : Prop :=
  c.bien ≠ .otro ∨ c.determinadoPorLeyEstatal = true

instance (c : ClasificacionDeBien) : Decidable c.DominioPublicoEstatal :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ClasificacionDeBien.DominioPublicoEstatal ⟨.playas, false⟩ := by decide
example : ¬ ClasificacionDeBien.DominioPublicoEstatal ⟨.otro, false⟩ := by decide
example : ClasificacionDeBien.DominioPublicoEstatal ⟨.otro, true⟩ := by decide

/-- Las playas son de dominio público estatal sin necesidad de declaración legal ([CE 132.2]). -/
theorem las_playas_son_de_dominio_publico_estatal :
    ClasificacionDeBien.DominioPublicoEstatal ⟨.playas, false⟩ := by decide

/-- Un bien no enumerado no es de dominio público estatal si una ley del Estado no lo declara
([CE 132.2]). -/
theorem un_bien_no_enumerado_necesita_ley :
    ¬ ClasificacionDeBien.DominioPublicoEstatal ⟨.otro, false⟩ := by decide

/-- [CE 132.3] Por ley se regularán el Patrimonio del Estado y el Patrimonio Nacional, su
administración, defensa y conservación. La ley es la del Estado: el precepto no llama a la ley de
la Comunidad.

Interpretación: el art. 132.3 se limita a decir «por ley» y no prohíbe el decreto-ley ni el decreto
legislativo. Que `RegulaPatrimonios` los excluya es la convención de ley formal del módulo
(`EsLeyEstatal`, `Nucleo/Fuentes.lean`), que rige las reservas de ley del texto, y no una
prohibición que el precepto lea.
Caso: el Patrimonio del Estado se regula por ley orgánica o por ley ordinaria (sí) y no por real
decreto-ley ni por decreto legislativo (no), por esa convención; por ley autonómica tampoco,
porque la reserva es estatal.
Fuente: CE 132.3 y 81.1; `EsLeyEstatal` (`Nucleo/Fuentes.lean`), cuyo docstring documenta la
convención y cita este apartado como caso. -/
def RegulaPatrimonios (t : TipoNorma) : Prop := EsLeyEstatal t

instance (t : TipoNorma) : Decidable (RegulaPatrimonios t) :=
  inferInstanceAs (Decidable (EsLeyEstatal t))

example : RegulaPatrimonios .leyOrganica := by decide
example : ¬ RegulaPatrimonios .leyAutonomica := by decide
example : ¬ RegulaPatrimonios .reglamento := by decide

/-- El Patrimonio del Estado y el Patrimonio Nacional no se regulan por ley autonómica
([CE 132.3]). -/
theorem el_patrimonio_del_estado_no_se_regula_por_ley_autonomica :
    ¬ RegulaPatrimonios .leyAutonomica := by decide

/-! ## Potestad tributaria y gasto público (art. 133) -/

/-- Sujetos con potestad tributaria. -/
inductive SujetoTributario where
  | estado
  | comunidadAutonoma
  | corporacionLocal
  deriving Repr, DecidableEq

/-- [CE 133.1] La potestad originaria para establecer los tributos corresponde exclusivamente al
Estado, mediante ley. «Mediante ley» es la reserva relativa de `SatisfaceLaReservaTributaria`: la ley
del Estado y, con rango de ley, el decreto-ley y el decreto legislativo que respeten los arts. 86.1 y
82.4.
Caso: el Estado crea un tributo por ley ordinaria (sí) y lo prorroga por un real decreto-ley que no
toca sus elementos esenciales (sí); no puede hacerlo por reglamento ni por ley de una Comunidad (no).
Fuente: Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133), la
misma de `SatisfaceLaReservaTributaria`; CE 86.1 y 82.4. -/
def PotestadOriginaria (s : SujetoTributario) (t : TipoNorma) (respetaLosLimites : Bool) : Prop :=
  s = .estado ∧ SatisfaceLaReservaTributaria t respetaLosLimites

instance (s : SujetoTributario) (t : TipoNorma) (b : Bool) : Decidable (PotestadOriginaria s t b) :=
  inferInstanceAs (Decidable (s = .estado ∧ SatisfaceLaReservaTributaria t b))

example : PotestadOriginaria .estado .leyOrdinaria true := by decide
/-- El Estado puede hacerlo por decreto-ley si no afecta al deber general de contribuir. -/
example : PotestadOriginaria .estado .decretoLey true := by decide
example : ¬ PotestadOriginaria .estado .decretoLey false := by decide
example : ¬ PotestadOriginaria .estado .reglamento true := by decide
example : ¬ PotestadOriginaria .comunidadAutonoma .leyAutonomica true := by decide

/-- La potestad originaria es del Estado y solo se ejerce mediante ley: ni las Comunidades
Autónomas ni las Corporaciones locales la tienen ([CE 133.1]). -/
theorem solo_el_estado_tiene_potestad_tributaria_originaria (s : SujetoTributario)
    (h : s ≠ .estado) (t : TipoNorma) (b : Bool) : ¬ PotestadOriginaria s t b := by
  rintro ⟨hs, _⟩
  exact h hs

/-- Un reglamento no puede establecer tributos ([CE 133.1]). -/
theorem un_reglamento_no_establece_tributos : ¬ PotestadOriginaria .estado .reglamento true := by
  decide

/-- La potestad originaria de establecer tributos no se ejerce por ley de la Comunidad ([CE 133.1]).
-/
theorem el_estado_no_establece_tributos_por_ley_autonomica :
    ¬ PotestadOriginaria .estado .leyAutonomica true := by decide

/-- [CE 133.2] Las Comunidades Autónomas y las Corporaciones locales podrán establecer y exigir
tributos, de acuerdo con la Constitución y las leyes. -/
def PotestadDerivada (s : SujetoTributario) (deAcuerdoConLaConstitucionYLasLeyes : Bool) : Prop :=
  s ≠ .estado ∧ deAcuerdoConLaConstitucionYLasLeyes = true

instance (s : SujetoTributario) (b : Bool) : Decidable (PotestadDerivada s b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PotestadDerivada .comunidadAutonoma true := by decide
example : ¬ PotestadDerivada .comunidadAutonoma false := by decide
example : ¬ PotestadDerivada .estado true := by decide

/-- Las Comunidades Autónomas y las Corporaciones locales pueden establecer tributos, pero no al
margen de la Constitución y las leyes ([CE 133.2]). -/
theorem los_entes_territoriales_no_establecen_tributos_al_margen_de_la_ley :
    ¬ PotestadDerivada .corporacionLocal false := by decide

/-- Un beneficio fiscal que afecte a los tributos del Estado. -/
structure BeneficioFiscal where
  /-- ¿Afecta a tributos del Estado? -/
  afectaATributosDelEstado : Bool := false
  /-- Norma que lo establece. -/
  establecidoPor : TipoNorma := .leyOrdinaria
  /-- ¿La norma respeta los límites de los arts. 82.4 y 86.1? -/
  respetaLosLimites : Bool := true
  deriving Repr, DecidableEq

/-- [CE 133.3] Todo beneficio fiscal que afecte a los tributos del Estado deberá establecerse en
virtud de ley: la del Estado o, por la reserva relativa de los arts. 133.1 y 133.3, una norma con
rango de ley que respete los arts. 82.4 y 86.1.
Caso: un real decreto-ley que prorroga una bonificación sobre un tributo estatal sin tocar los
elementos esenciales del impuesto la establece válidamente; un reglamento o una ley autonómica, no.
Fuente: Sinopsis del art. 133 (https://constitucion.congreso.es/detalle-articulo?numero=133), la
misma de `SatisfaceLaReservaTributaria`. -/
def BeneficioFiscal.Valido (b : BeneficioFiscal) : Prop :=
  b.afectaATributosDelEstado = false ∨
    SatisfaceLaReservaTributaria b.establecidoPor b.respetaLosLimites

instance (b : BeneficioFiscal) : Decidable b.Valido := by
  unfold BeneficioFiscal.Valido
  infer_instance

example : BeneficioFiscal.Valido ⟨true, .leyOrganica, true⟩ := by decide
/-- El real decreto-ley que no toca los elementos esenciales establece válidamente el beneficio. -/
example : BeneficioFiscal.Valido ⟨true, .decretoLey, true⟩ := by decide
example : ¬ BeneficioFiscal.Valido ⟨true, .decretoLey, false⟩ := by decide
example : ¬ BeneficioFiscal.Valido ⟨true, .reglamento, true⟩ := by decide
example : ¬ BeneficioFiscal.Valido ⟨true, .leyAutonomica, true⟩ := by decide
example : BeneficioFiscal.Valido ⟨false, .reglamento, false⟩ := by decide

/-- Un reglamento no puede establecer un beneficio fiscal que afecte a los tributos del Estado
([CE 133.3]). -/
theorem un_beneficio_fiscal_sobre_tributos_del_estado_necesita_ley :
    ¬ BeneficioFiscal.Valido ⟨true, .reglamento, true⟩ := by decide

/-- El decreto-ley tampoco queda excluido en bloque del art. 133.3: cabe si respeta el límite del
art. 86.1 ([CE 133.3]). -/
theorem el_decreto_ley_puede_establecer_beneficios_fiscales :
    BeneficioFiscal.Valido ⟨true, .decretoLey, true⟩ ∧
      ¬ BeneficioFiscal.Valido ⟨true, .decretoLey, false⟩ := by
  decide

/-- Actuación financiera de una administración pública. -/
structure ActuacionFinanciera where
  /-- ¿Contrae obligaciones financieras o realiza gastos? -/
  contraeObligacionORelizaGasto : Bool := true
  /-- ¿Se ajusta a las leyes? -/
  deAcuerdoConLasLeyes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 133.4] Las administraciones públicas sólo podrán contraer obligaciones financieras y
realizar gastos de acuerdo con las leyes. -/
def ActuacionFinanciera.Admisible (a : ActuacionFinanciera) : Prop :=
  a.deAcuerdoConLasLeyes = true

instance (a : ActuacionFinanciera) : Decidable a.Admisible :=
  inferInstanceAs (Decidable (_ = _))

example : ActuacionFinanciera.Admisible ⟨true, true⟩ := by decide
example : ¬ ActuacionFinanciera.Admisible ⟨true, false⟩ := by decide

/-- Una administración pública no puede gastar al margen de las leyes ([CE 133.4]). -/
theorem sin_ley_no_hay_gasto :
    ¬ ActuacionFinanciera.Admisible ⟨true, false⟩ := by decide

/-! ## Presupuestos Generales del Estado (art. 134) -/

/-- [CE 134.1] Corresponde al Gobierno la elaboración de los Presupuestos Generales del Estado y a
las Cortes Generales su examen, enmienda y aprobación. -/
def ElaboraLosPresupuestos : Organo → Prop
  | .gobierno => True
  | _ => False

instance : DecidablePred ElaboraLosPresupuestos := fun o => by
  cases o <;> simp only [ElaboraLosPresupuestos] <;> infer_instance

/-- [CE 134.1] Las Cortes Generales examinan, enmiendan y aprueban los Presupuestos. -/
def ExaminaYAaprueba : Organo → Prop
  | .cortesGenerales => True
  | _ => False

instance : DecidablePred ExaminaYAaprueba := fun o => by
  cases o <;> simp only [ExaminaYAaprueba] <;> infer_instance

example : ElaboraLosPresupuestos .gobierno := by decide
example : ¬ ExaminaYAaprueba .gobierno := by decide
example : ExaminaYAaprueba .cortesGenerales := by decide

/-- El Gobierno elabora los Presupuestos y las Cortes los aprueban: ninguno hace lo del otro
([CE 134.1]). -/
theorem el_gobierno_no_aprueba_los_presupuestos :
    ElaboraLosPresupuestos .gobierno ∧ ¬ ExaminaYAaprueba .gobierno := by
  decide

/-- Los Presupuestos Generales del Estado. -/
structure Presupuestos where
  /-- Periodicidad. -/
  periodicidad : Plazo := Plazo.anios 1
  /-- ¿Incluye la totalidad de los gastos del sector público estatal? -/
  incluyeTodosLosGastos : Bool := false
  /-- ¿Incluye la totalidad de los ingresos del sector público estatal? -/
  incluyeTodosLosIngresos : Bool := false
  /-- ¿Consigna el importe de los beneficios fiscales que afectan a los tributos del Estado? -/
  consignaBeneficiosFiscales : Bool := false
  deriving Repr, DecidableEq

/-- [CE 134.2] Los Presupuestos Generales del Estado tendrán carácter anual, incluirán la totalidad
de los gastos e ingresos del sector público estatal y en ellos se consignará el importe de los
beneficios fiscales que afecten a los tributos del Estado. -/
def Presupuestos.Conforme (p : Presupuestos) : Prop :=
  p.periodicidad.EsAnual ∧ p.incluyeTodosLosGastos = true ∧
    p.incluyeTodosLosIngresos = true ∧ p.consignaBeneficiosFiscales = true

instance (p : Presupuestos) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Presupuestos completos. -/
def Presupuestos.Completos : Presupuestos :=
  { periodicidad := Plazo.anios 1, incluyeTodosLosGastos := true, incluyeTodosLosIngresos := true,
    consignaBeneficiosFiscales := true }

example : Presupuestos.Completos.Conforme := by decide
/-- Unos presupuestos con periodicidad bienal. -/
def presupuestosBienales : Presupuestos :=
  { Presupuestos.Completos with periodicidad := Plazo.anios 2 }

example : ¬ presupuestosBienales.Conforme := by decide

/-- Unos presupuestos bianuales no son los del art. 134.2, que exige carácter anual. -/
theorem los_presupuestos_son_anuales : ¬ presupuestosBienales.Conforme := by decide

/-- Presentación de los Presupuestos ante el Congreso y día en que expiran los del año anterior. -/
structure Presentacion where
  /-- Cámara ante la que se presentan. -/
  ante : Camara := .congreso
  /-- Día de la presentación. -/
  diaDePresentacion : Dia := 0
  /-- Día en que expiran los Presupuestos del año anterior. -/
  diaDeExpiracion : Dia := 0
  deriving Repr, DecidableEq

/-- [CE 134.3] El Gobierno deberá presentar ante el Congreso de los Diputados los Presupuestos
Generales del Estado al menos tres meses antes de la expiración de los del año anterior.

El texto no da la duración de tres meses en días, así que la conversión entra como parámetro
`diasPorTresMeses`. Como el ejercicio económico acaba siempre el 31 de diciembre, la presentación más
tardía es el 30 de septiembre y del 30 de septiembre al 31 de diciembre van 92 días, que es la cifra
que usan los casos; el rango «de 89 a 92» es genérico y no tiene fuente.
Caso: presentarlos el 1 de octubre para un ejercicio que expira el 31 de diciembre deja 91 días: fuera
de plazo con 92 y dentro con 90.
Fuente: Sinopsis del art. 134 (https://constitucion.congreso.es/detalle-articulo?numero=134): los
Presupuestos «entrarán en vigor el 1 de enero del ejercicio siguiente», y no da regla de cómputo; RCD
90.1 (los plazos por meses, de fecha a fecha) y LOTC 80 (el cómputo de plazos, supletoriamente, por la
LOPJ y la LEC). -/
def Presentacion.EnPlazo (diasPorTresMeses : Nat) (p : Presentacion) : Prop :=
  p.ante = .congreso ∧
    AlMenosDias p.diaDePresentacion p.diaDeExpiracion diasPorTresMeses

instance (diasPorTresMeses : Nat) (p : Presentacion) :
    Decidable (p.EnPlazo diasPorTresMeses) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Presentacion.EnPlazo 92 ⟨.congreso, 0, 92⟩ := by decide
example : ¬ Presentacion.EnPlazo 92 ⟨.congreso, 0, 91⟩ := by decide
example : ¬ Presentacion.EnPlazo 92 ⟨.senado, 0, 120⟩ := by decide
/-- Con la conversión de 92 días, presentar con 90 de antelación no basta: el umbral no se fija en
90. -/
example : ¬ Presentacion.EnPlazo 92 ⟨.congreso, 0, 90⟩ := by decide

/-- Presentar los Presupuestos ante el Senado no cumple el art. 134.3, que los quiere ante el
Congreso. -/
theorem hay_que_presentarlos_ante_el_congreso :
    ¬ Presentacion.EnPlazo 92 ⟨.senado, 0, 120⟩ := by decide

/-- Presentados con menos antelación que la conversión que se adopte, los Presupuestos no cumplen el
plazo de tres meses ([CE 134.3]). -/
theorem menos_de_tres_meses_no_basta (diasPorTresMeses : Nat) (p : Presentacion)
    (h : p.diaDePresentacion + diasPorTresMeses > p.diaDeExpiracion) :
    ¬ p.EnPlazo diasPorTresMeses := by
  intro hc
  exact absurd hc.2 (Nat.not_le.mpr h)

/-- Vigencia de los Presupuestos al comenzar el ejercicio. -/
inductive Vigencia where
  /-- Se aprueban los nuevos antes del primer día del ejercicio. -/
  | nuevos
  /-- Se prorrogan automáticamente los del ejercicio anterior. -/
  | prorrogadosLosAnteriores
  deriving Repr, DecidableEq

/-- [CE 134.4] Si la Ley de Presupuestos no se aprueba antes del primer día del ejercicio económico
correspondiente, se consideran automáticamente prorrogados los Presupuestos del ejercicio anterior
hasta la aprobación de los nuevos. -/
def vigencia (aprobadaAntesDelPrimerDia : Bool) : Vigencia :=
  if aprobadaAntesDelPrimerDia then .nuevos else .prorrogadosLosAnteriores

example : vigencia true = .nuevos := by decide
example : vigencia false = .prorrogadosLosAnteriores := by decide

/-- Sin ley de presupuestos rigen los del ejercicio anterior: la prórroga es automática
([CE 134.4]). -/
theorem sin_presupuestos_nuevos_rigen_los_anteriores :
    vigencia false = .prorrogadosLosAnteriores := by decide

/-- Los Presupuestos anteriores se prorrogan solo si la Ley de Presupuestos no se aprueba antes del
primer día del ejercicio: si hay presupuestos nuevos, no hay prórroga ([CE 134.4]). -/
theorem prorrogados_solo_si_no_hay_presupuestos_nuevos (aprobadaAntesDelPrimerDia : Bool) :
    vigencia aprobadaAntesDelPrimerDia = .prorrogadosLosAnteriores ↔
      aprobadaAntesDelPrimerDia = false := by
  cases aprobadaAntesDelPrimerDia <;> decide

/-- Clases de iniciativa parlamentaria sobre el gasto y los ingresos. -/
inductive ClaseDeIniciativa where
  /-- Proyecto de ley: lo presenta el Gobierno. -/
  | proyectoDeLey
  /-- Proposición de ley. -/
  | proposicionDeLey
  /-- Enmienda a un texto en tramitación. -/
  | enmienda
  deriving Repr, DecidableEq

/-- Una iniciativa con efectos presupuestarios. -/
structure Iniciativa where
  clase : ClaseDeIniciativa := .enmienda
  /-- ¿Están aprobados los Presupuestos del ejercicio? -/
  presupuestosAprobados : Bool := false
  /-- ¿Supone aumento de los créditos? -/
  aumentaCreditos : Bool := false
  /-- ¿Supone disminución de los ingresos presupuestarios? -/
  disminuyeIngresos : Bool := false
  /-- ¿Recae el efecto sobre los créditos y los ingresos del Presupuesto en vigor, y no sobre los de
  un ejercicio posterior? -/
  afectaAlPresupuestoEnVigor : Bool := true
  /-- ¿Ha dado su conformidad el Gobierno? -/
  conformidadDelGobierno : Bool := false
  /-- ¿Recae sobre créditos ya presupuestados, y no sobre gasto nuevo que los Presupuestos no
  consignan? -/
  recaeEnCreditosPresupuestados : Bool := true
  /-- ¿La disconformidad del Gobierno está motivada? -/
  disconformidadMotivada : Bool := true
  deriving Repr, DecidableEq

/-- [CE 134.6] Toda proposición o enmienda que suponga aumento de los créditos o disminución de los
ingresos presupuestarios requiere la conformidad del Gobierno para su tramitación.

Interpretación: la exigencia mira a los créditos ya presupuestados —aumentarlos o mermar los ingresos
que los financian—, no al gasto nuevo que la iniciativa crea al margen de ellos; y la conformidad
tiene por término una disconformidad motivada del Gobierno, de modo que una negativa sin razones no
impide la tramitación. Son los campos `recaeEnCreditosPresupuestados` y `disconformidadMotivada`.
Caso: una enmienda que crea un programa nuevo con gasto que los Presupuestos no consignan
(`recaeEnCreditosPresupuestados := false`) no necesita la conformidad del Gobierno; una que sube la
dotación de un programa ya consignado, sí; y esa subida se tramita si, faltando la conformidad, la
disconformidad del Gobierno no está motivada.
Fuente: CE 134.6; STC 34/2018 (BOE-A-2018-6826) y SSTC 223/2006 y 242/2006, sobre el alcance de la
conformidad del Gobierno y de la disconformidad motivada en las iniciativas con efectos
presupuestarios. El texto no enumera los supuestos ni fija la forma de la motivación, que entra como
dato.

Interpretación: los «créditos» y los «ingresos presupuestarios» son los del Presupuesto en vigor: la
conformidad del Gobierno no se exige cuando la iniciativa no afecta al ejercicio en curso, aunque su
efecto económico en ejercicios posteriores sea cierto. Es el campo `afectaAlPresupuestoEnVigor`.
Caso: una enmienda que sube la dotación de un programa con cargo al Presupuesto ya aprobado necesita
la conformidad del Gobierno; otra que encomienda ese mismo gasto a los Presupuestos del ejercicio
siguiente, aún sin aprobar, no.
Fuente: STC 135/2025, FJ 3.c y 4.c (BOE-A-2025-14588): el Pleno levanta un veto que no se refería al
Presupuesto en vigor sino al eventual impacto sobre los objetivos plurianuales de estabilidad
presupuestaria; STC 167/2023, FJ 10.c (BOE-A-2023-25988): es indebida la aceptación del veto
gubernamental a una iniciativa que no afectaba al Presupuesto en vigor; STC 34/2018, FJ 7.b, sobre la
conexión exigible con los ingresos y gastos públicos. -/
def Iniciativa.RequiereConformidadDelGobierno (i : Iniciativa) : Prop :=
  i.clase ≠ .proyectoDeLey ∧ i.recaeEnCreditosPresupuestados = true ∧
    i.afectaAlPresupuestoEnVigor = true ∧
      (i.aumentaCreditos = true ∨ i.disminuyeIngresos = true)

instance (i : Iniciativa) : Decidable i.RequiereConformidadDelGobierno :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un proyecto de ley del Gobierno que aumenta el gasto. -/
def proyectoDeLeyDelGobierno : Iniciativa :=
  ⟨.proyectoDeLey, true, true, false, true, false, true, true⟩

example :
    (⟨.enmienda, true, true, false, true, false, true, true⟩ :
      Iniciativa).RequiereConformidadDelGobierno := by
  decide
example :
    ¬ (⟨.enmienda, true, false, false, true, false, true, true⟩ :
      Iniciativa).RequiereConformidadDelGobierno := by
  decide
example : ¬ proyectoDeLeyDelGobierno.RequiereConformidadDelGobierno := by decide
/-- Una enmienda que crea gasto nuevo sin crédito presupuestado no requiere la conformidad del
Gobierno ([CE 134.6]). -/
example :
    ¬ (⟨.enmienda, true, true, false, true, false, false, true⟩ :
      Iniciativa).RequiereConformidadDelGobierno := by
  decide
/-- Una enmienda que aumenta el gasto de un ejercicio posterior, no del Presupuesto en vigor, no
requiere la conformidad del Gobierno ([CE 134.6]). -/
example :
    ¬ (⟨.enmienda, true, true, false, false, false, true, true⟩ :
      Iniciativa).RequiereConformidadDelGobierno := by
  decide

/-- [CE 134.6] Una iniciativa es tramitable si, cuando requiere conformidad del Gobierno, la tiene o
el Gobierno no ha motivado su disconformidad.
-/
def Iniciativa.Tramitable (i : Iniciativa) : Prop :=
  i.RequiereConformidadDelGobierno →
    (i.conformidadDelGobierno = true ∨ i.disconformidadMotivada = false)

instance (i : Iniciativa) : Decidable i.Tramitable := inferInstanceAs (Decidable (_ → _))

/-- [CE 134.5] Aprobados los Presupuestos Generales del Estado, el Gobierno podrá presentar
proyectos de ley que impliquen aumento del gasto público o disminución de los ingresos
correspondientes al mismo ejercicio presupuestario.

El precepto faculta; no prohíbe presentar proyectos de ley antes ni de otro contenido, así que el
predicado se llama por lo que habilita y no por lo que excluye. -/
def Iniciativa.HabilitadaPorEl1345 (i : Iniciativa) : Prop :=
  i.clase = .proyectoDeLey ∧ i.presupuestosAprobados = true ∧
    (i.aumentaCreditos = true ∨ i.disminuyeIngresos = true)

instance (i : Iniciativa) : Decidable i.HabilitadaPorEl1345 := by
  unfold Iniciativa.HabilitadaPorEl1345
  infer_instance

example : proyectoDeLeyDelGobierno.HabilitadaPorEl1345 := by decide
example :
    ¬ (⟨.enmienda, true, true, false, true, false, true, true⟩ :
      Iniciativa).HabilitadaPorEl1345 := by
  decide
example :
    ¬ (⟨.proyectoDeLey, false, true, false, true, false, true, true⟩ :
      Iniciativa).HabilitadaPorEl1345 := by
  decide
/-- Un proyecto del Gobierno que no aumenta el gasto ni disminuye los ingresos no es de los del
art. 134.5. -/
example :
    ¬ (⟨.proyectoDeLey, true, false, false, true, false, true, true⟩ :
      Iniciativa).HabilitadaPorEl1345 := by
  decide

example : Iniciativa.Tramitable ⟨.enmienda, true, true, false, true, true, true, true⟩ := by decide
example :
    ¬ Iniciativa.Tramitable ⟨.enmienda, true, true, false, true, false, true, true⟩ := by
  decide
example :
    Iniciativa.Tramitable ⟨.proyectoDeLey, true, true, false, true, false, true, true⟩ := by
  decide
example :
    Iniciativa.Tramitable ⟨.enmienda, true, false, false, true, false, true, true⟩ := by
  decide
/-- Sin conformidad del Gobierno, la disconformidad no motivada no impide tramitar la iniciativa
([CE 134.6]). -/
example :
    Iniciativa.Tramitable ⟨.enmienda, true, true, false, true, false, true, false⟩ := by
  decide

/-- Una enmienda que aumenta el gasto sin la conformidad del Gobierno, y con la disconformidad de
éste motivada, no se puede tramitar ([CE 134.6]). -/
theorem enmienda_que_aumenta_el_gasto_sin_conformidad_no_se_tramita :
    ¬ Iniciativa.Tramitable ⟨.enmienda, true, true, false, true, false, true, true⟩ := by decide

/-- Una proposición de ley que disminuye los ingresos tampoco, sin conformidad del Gobierno y con su
disconformidad motivada ([CE 134.6]). -/
theorem proposicion_que_disminuye_ingresos_sin_conformidad_no_se_tramita :
    ¬ Iniciativa.Tramitable ⟨.proposicionDeLey, true, false, true, true, false, true, true⟩ := by
  decide

/-- El proyecto de ley del Gobierno no necesita conformidad de sí mismo: la exigencia del art.
134.6 alcanza a proposiciones y enmiendas ([CE 134.6]). -/
theorem el_proyecto_del_gobierno_no_necesita_conformidad :
    Iniciativa.Tramitable ⟨.proyectoDeLey, true, true, false, true, false, true, true⟩ := by decide

/-- Sin los Presupuestos aprobados no se da el supuesto del art. 134.5: la facultad de presentar
proyectos que aumenten el gasto del mismo ejercicio presupone que se hayan aprobado ([CE 134.5]). -/
theorem sin_presupuestos_aprobados_no_hay_facultad_del_134_5 :
    ¬ (⟨.proyectoDeLey, false, true, false, true, false, true, true⟩ :
      Iniciativa).HabilitadaPorEl1345 := by
  decide

/-- Una ley de presupuestos y sus efectos sobre los tributos. -/
structure LeyDePresupuestos where
  /-- ¿Crea tributos? -/
  creaTributos : Bool := false
  /-- ¿Modifica tributos? -/
  modificaTributos : Bool := false
  /-- ¿Una ley tributaria sustantiva lo prevé? -/
  leyTributariaSustantivaLoPreve : Bool := false
  deriving Repr, DecidableEq

/-- [CE 134.7] La Ley de Presupuestos no puede crear tributos. Podrá modificarlos cuando una ley
tributaria sustantiva así lo prevea. -/
def LeyDePresupuestos.Conforme (l : LeyDePresupuestos) : Prop :=
  l.creaTributos = false ∧ (l.modificaTributos = false ∨ l.leyTributariaSustantivaLoPreve = true)

instance (l : LeyDePresupuestos) : Decidable l.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : LeyDePresupuestos.Conforme ⟨false, true, true⟩ := by decide
example : ¬ LeyDePresupuestos.Conforme ⟨true, false, false⟩ := by decide
example : ¬ LeyDePresupuestos.Conforme ⟨false, true, false⟩ := by decide

/-- La Ley de Presupuestos no puede crear tributos ([CE 134.7]). -/
theorem la_ley_de_presupuestos_no_crea_tributos :
    ¬ LeyDePresupuestos.Conforme ⟨true, false, true⟩ := by decide

/-- Modificar tributos exige que lo prevea una ley tributaria sustantiva ([CE 134.7]). -/
theorem modificar_tributos_exige_ley_sustantiva :
    ¬ LeyDePresupuestos.Conforme ⟨false, true, false⟩ := by decide

/-! ## Estabilidad presupuestaria y deuda pública (art. 135) -/

/-- Administraciones Públicas a efectos del art. 135. -/
inductive AdministracionPublica where
  | estado
  | comunidadAutonoma
  | entidadLocal
  | seguridadSocial
  deriving Repr, DecidableEq

/-- Una actuación de una administración pública a efectos de la estabilidad presupuestaria. -/
structure ActuacionEconomica where
  administracion : AdministracionPublica := .estado
  /-- ¿Se adecúa al principio de estabilidad presupuestaria? -/
  adecuadaAEstabilidad : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.1] Todas las Administraciones Públicas adecuarán sus actuaciones al principio de
estabilidad presupuestaria. -/
def ActuacionEconomica.Conforme (a : ActuacionEconomica) : Prop :=
  a.adecuadaAEstabilidad = true

instance (a : ActuacionEconomica) : Decidable a.Conforme :=
  inferInstanceAs (Decidable (_ = _))

example : ActuacionEconomica.Conforme ⟨.entidadLocal, true⟩ := by decide
example : ¬ ActuacionEconomica.Conforme ⟨.entidadLocal, false⟩ := by decide

/-- La estabilidad presupuestaria obliga a todas las Administraciones Públicas: ninguna queda
exenta por razón de su nivel de gobierno ([CE 135.1]). -/
theorem estabilidad_obliga_a_todas_las_administraciones (a : AdministracionPublica) :
    ¬ ActuacionEconomica.Conforme ⟨a, false⟩ := by
  simp [ActuacionEconomica.Conforme]

/-- Situación presupuestaria de una administración. -/
structure SituacionPresupuestaria where
  administracion : AdministracionPublica := .estado
  /-- Déficit estructural en décimas de punto del PIB (0 = equilibrio o superávit). -/
  deficitEstructural : Nat := 0
  /-- Déficit estructural máximo permitido por la ley orgánica del art. 135.2, en las mismas
  unidades. -/
  margenDeLaLeyOrganica : Nat := 0
  /-- Margen establecido, en su caso, por la Unión Europea para sus Estados miembros, en las mismas
  unidades. `none` si la Unión no ha fijado margen. -/
  margenDeLaUnionEuropea : Option Nat := none
  /-- Norma que ha fijado el déficit estructural máximo permitido. -/
  normaQueFijaElDeficit : TipoNorma := .leyOrganica
  /-- ¿Presenta la Entidad Local equilibrio presupuestario, en el sentido de la ley de desarrollo
  (LO 2/2012, art. 11.4: «posición de equilibrio o superávit presupuestario»)? -/
  equilibrioPresupuestario : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.2] Margen de déficit aplicable cuando la ley orgánica ha fijado el máximo: ese máximo y,
si la Unión Europea ha establecido uno, el menor de los dos. -/
def SituacionPresupuestaria.margenAplicable (s : SituacionPresupuestaria) : Nat :=
  match s.margenDeLaUnionEuropea with
  | none => s.margenDeLaLeyOrganica
  | some m => min m s.margenDeLaLeyOrganica

/-- [CE 135.2] ¿Cabe el déficit estructural en el margen que la Unión Europea ha establecido, en su
caso, para sus Estados miembros? Ese margen se aplica por sí solo: no depende de que exista la ley
orgánica que fija el máximo.
Caso: sin ley orgánica que fije el máximo, un déficit de 2 décimas con un margen europeo de 3 cabe, y
con un margen europeo de 1 no cabe.
Fuente: CE 135.2 («los márgenes establecidos, en su caso, por la Unión Europea para sus Estados
miembros»); Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135). -/
def SituacionPresupuestaria.cabeEnElMargenEuropeo (s : SituacionPresupuestaria) : Bool :=
  match s.margenDeLaUnionEuropea with
  | none => true
  | some m => decide (s.deficitEstructural ≤ m)

/-- [CE 135.2] ¿Cabe el déficit en el máximo que la ley orgánica ha fijado? Si la norma que lo fija
no es orgánica, no hay máximo de la ley orgánica y este límite no opera, de modo que solo queda el
margen europeo.
Caso: con el máximo fijado por ley orgánica en 3 décimas, un déficit de 4 no es conforme por este
límite; si el máximo lo fijó una ley ordinaria, ese límite no cuenta.
Fuente: CE 135.2 («una ley orgánica fijará el déficit estructural máximo permitido al Estado y a las
Comunidades Autónomas, en relación con su producto interior bruto»). -/
def SituacionPresupuestaria.cabeEnElMaximoDeLaLeyOrganica (s : SituacionPresupuestaria) : Bool :=
  if s.normaQueFijaElDeficit = .leyOrganica then
    decide (s.deficitEstructural ≤ s.margenDeLaLeyOrganica)
  else true

/-- [CE 135.2] Una ley orgánica fija el déficit estructural máximo permitido al Estado y a las
Comunidades Autónomas. -/
def FijaElDeficitMaximo (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (FijaElDeficitMaximo t) :=
  inferInstanceAs (Decidable (_ = _))

example : FijaElDeficitMaximo .leyOrganica := by decide
example : ¬ FijaElDeficitMaximo .leyOrdinaria := by decide

/-- [CE 135.2] El Estado y las Comunidades Autónomas no podrán incurrir en un déficit estructural
que supere los márgenes establecidos, en su caso, por la Unión Europea para sus Estados miembros;
una ley orgánica fija el déficit estructural máximo permitido en relación con el producto interior
bruto. Las Entidades Locales deberán presentar equilibrio presupuestario.

El margen de la Unión Europea se aplica por sí solo; el máximo de la ley orgánica, cuando lo hay, se
suma a él. El «equilibrio presupuestario» de las Entidades Locales no se identifica con el déficit
estructural nulo —la Constitución no lo define— y se registra como dato que fija la ley de
desarrollo: «equilibrio o superávit presupuestario» (LO 2/2012, art. 11.4). El apartado 2 rige desde 2020 según la disposición adicional única.3 de la reforma de
2011.
Caso: sin ley orgánica que fije el máximo, un déficit de 2 décimas con un margen europeo de 3 es
conforme; uno de 4 con ese mismo margen no lo es.
Fuente: CE 135.2 y la nota del texto consolidado sobre 2020; LO 2/2012, art. 11.4
(fuentes/es/BOE-A-2012-5730.md); Sinopsis del art. 135
(https://constitucion.congreso.es/detalle-articulo?numero=135). -/
def SituacionPresupuestaria.Conforme (s : SituacionPresupuestaria) : Prop :=
  ((s.administracion = .estado ∨ s.administracion = .comunidadAutonoma) →
      s.cabeEnElMargenEuropeo = true ∧ s.cabeEnElMaximoDeLaLeyOrganica = true) ∧
    (s.administracion = .entidadLocal → s.equilibrioPresupuestario = true)

instance (s : SituacionPresupuestaria) : Decidable s.Conforme := by
  unfold SituacionPresupuestaria.Conforme
  infer_instance

example : SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 30, margenDeLaLeyOrganica := 30 } := by
  decide
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 31, margenDeLaLeyOrganica := 30 } := by
  decide
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 10, margenDeLaLeyOrganica := 30,
      margenDeLaUnionEuropea := some 5 } := by
  decide
example : SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 5, margenDeLaLeyOrganica := 30,
      margenDeLaUnionEuropea := some 5 } := by
  decide
/-- Sin ley orgánica que fije el máximo, el margen europeo rige igualmente: 4 décimas con un margen
de 3 no son conformes. -/
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 4, margenDeLaLeyOrganica := 0,
      margenDeLaUnionEuropea := some 3, normaQueFijaElDeficit := .leyOrdinaria } := by
  decide
/-- Y 2 décimas con ese mismo margen sí lo son, aunque no haya ley orgánica. -/
example : SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 2, margenDeLaLeyOrganica := 0,
      margenDeLaUnionEuropea := some 3, normaQueFijaElDeficit := .leyOrdinaria } := by
  decide
/-- Si la ley orgánica ha fijado el máximo, pasarse de él no es conforme. -/
example : ¬ SituacionPresupuestaria.Conforme
    { administracion := .estado, deficitEstructural := 4, margenDeLaLeyOrganica := 3 } := by
  decide
example : ¬ ({ administracion := .entidadLocal, deficitEstructural := 0 } :
    SituacionPresupuestaria).Conforme := by decide
example : ({ administracion := .entidadLocal, equilibrioPresupuestario := true } :
    SituacionPresupuestaria).Conforme := by decide

/-- Una Entidad Local que no presente equilibrio presupuestario no cumple el art. 135.2. -/
theorem las_entidades_locales_necesitan_equilibrio (s : SituacionPresupuestaria)
    (h : s.administracion = .entidadLocal) (h2 : s.equilibrioPresupuestario = false) :
    ¬ s.Conforme := by
  intro hc
  have := hc.2 h
  simp [h2] at this

/-- El Estado no puede superar el margen de déficit estructural ([CE 135.2]). -/
theorem el_estado_no_supera_el_margen_de_deficit :
    ¬ SituacionPresupuestaria.Conforme
      { administracion := .estado, deficitEstructural := 31, margenDeLaLeyOrganica := 30 } := by
  decide

/-- El margen de la Unión Europea aprieta el de la ley orgánica: con un margen europeo de 5, un
déficit de 10 no es conforme aunque la ley orgánica permita 30 ([CE 135.2]). -/
theorem el_margen_europeo_es_un_limite (s : SituacionPresupuestaria) (m : Nat)
    (ha : s.administracion = .estado) (heu : s.margenDeLaUnionEuropea = some m)
    (h : m < s.deficitEstructural) : ¬ s.Conforme := by
  intro hc
  have hle : s.cabeEnElMargenEuropeo = true := (hc.1 (Or.inl ha)).1
  simp [SituacionPresupuestaria.cabeEnElMargenEuropeo, heu] at hle
  omega

/-- Con la ley orgánica y el margen europeo a la vez, el margen aplicable es el menor de los dos
([CE 135.2]). -/
theorem el_margen_aplicable_es_el_menor (s : SituacionPresupuestaria) (m : Nat)
    (heu : s.margenDeLaUnionEuropea = some m) :
    s.margenAplicable = min m s.margenDeLaLeyOrganica := by
  simp [SituacionPresupuestaria.margenAplicable, heu]

/-- El máximo de déficit de la ley orgánica solo vincula cuando lo ha fijado una ley orgánica: fijado
por una ley ordinaria, no hay máximo de la ley orgánica y el déficit queda sujeto solo al margen
europeo ([CE 135.2]). -/
theorem el_maximo_solo_vincula_si_lo_fija_una_ley_organica :
    SituacionPresupuestaria.Conforme
        { administracion := .estado, deficitEstructural := 10, margenDeLaLeyOrganica := 0,
          normaQueFijaElDeficit := .leyOrdinaria } ∧
      ¬ SituacionPresupuestaria.Conforme
        { administracion := .estado, deficitEstructural := 10, margenDeLaLeyOrganica := 0 } := by
  decide

/-- Emisión de deuda o concertación de crédito por una administración. -/
structure EmisionDeDeuda where
  administracion : AdministracionPublica := .estado
  /-- ¿Está autorizada por ley? -/
  autorizadaPorLey : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.3] El Estado y las Comunidades Autónomas habrán de estar autorizados por ley para
emitir deuda pública o contraer crédito. -/
def EmisionDeDeuda.Autorizada (e : EmisionDeDeuda) : Prop :=
  (e.administracion = .estado ∨ e.administracion = .comunidadAutonoma) →
    e.autorizadaPorLey = true

instance (e : EmisionDeDeuda) : Decidable e.Autorizada :=
  inferInstanceAs (Decidable (_ → _))

example : EmisionDeDeuda.Autorizada ⟨.estado, true⟩ := by decide
example : ¬ EmisionDeDeuda.Autorizada ⟨.estado, false⟩ := by decide
example : ¬ EmisionDeDeuda.Autorizada ⟨.comunidadAutonoma, false⟩ := by decide

/-- Ni el Estado ni las Comunidades Autónomas emiten deuda sin autorización legal ([CE 135.3]). -/
theorem sin_ley_no_hay_deuda :
    ¬ EmisionDeDeuda.Autorizada ⟨.estado, false⟩ ∧
      ¬ EmisionDeDeuda.Autorizada ⟨.comunidadAutonoma, false⟩ := by
  decide

/-- Clases de crédito presupuestario a efectos de la deuda. -/
inductive ClaseDeCredito where
  /-- Créditos para satisfacer los intereses y el capital de la deuda pública. -/
  | interesesYCapitalDeDeuda
  /-- Cualquier otro gasto. -/
  | otrosGastos
  deriving Repr, DecidableEq

/-- Un crédito presupuestario. -/
structure Credito where
  clase : ClaseDeCredito := .otrosGastos
  /-- ¿Se ajusta a las condiciones de la ley de emisión? -/
  ajustadoALaLeyDeEmision : Bool := true
  deriving Repr, DecidableEq

/-- Partidas del estado de gastos de los presupuestos. -/
abbrev EstadoDeGastos := List ClaseDeCredito

/-- [CE 135.3] Los créditos para satisfacer los intereses y el capital de la deuda pública se
entienden siempre incluidos en el estado de gastos de los presupuestos: un estado de gastos que los
omita no es conforme. -/
def incluyeElCreditoDeLaDeuda (e : EstadoDeGastos) : Prop :=
  e.elem .interesesYCapitalDeDeuda = true

instance (e : EstadoDeGastos) : Decidable (incluyeElCreditoDeLaDeuda e) :=
  inferInstanceAs (Decidable (_ = true))

example : incluyeElCreditoDeLaDeuda [.otrosGastos, .interesesYCapitalDeDeuda] := by decide
example : ¬ incluyeElCreditoDeLaDeuda [.otrosGastos] := by decide

/-- Un estado de gastos que omita los intereses y el capital de la deuda no cumple el art. 135.3,
por muchas otras partidas que incluya. -/
theorem sin_el_credito_de_la_deuda_no_hay_estado_de_gastos_conforme :
    ¬ incluyeElCreditoDeLaDeuda [.otrosGastos, .otrosGastos] := by decide

/-- [CE 135.3] Los créditos para satisfacer los intereses y el capital de la deuda pública no podrán
ser objeto de enmienda o modificación mientras se ajusten a las condiciones de la ley de emisión.
Interpretación: fuera de ese supuesto el precepto no prohíbe la modificación.
Caso: una enmienda al crédito de intereses de una deuda cuyas condiciones fija la ley de emisión está
prohibida mientras el crédito se ajuste a ellas; la que adapta un crédito que ya no se ajusta no lo
está.
Fuente: CE 135.3; Sinopsis del art. 135 (https://constitucion.congreso.es/detalle-articulo?numero=135),
que no analiza la modificación de esos créditos. -/
def Credito.AdmiteEnmienda (c : Credito) : Prop :=
  c.clase = .otrosGastos ∨ c.ajustadoALaLeyDeEmision = false

instance (c : Credito) : Decidable c.AdmiteEnmienda :=
  inferInstanceAs (Decidable (_ ∨ _))

example : Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, false⟩ := by decide
example : ¬ Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, true⟩ := by decide

/-- El crédito de la deuda no se puede enmendar mientras se ajuste a la ley de emisión
([CE 135.3]). -/
theorem el_credito_de_la_deuda_no_se_enmienda (c : Credito)
    (hc : c.clase = .interesesYCapitalDeDeuda) (ha : c.ajustadoALaLeyDeEmision = true) :
    ¬ c.AdmiteEnmienda := by
  simp [Credito.AdmiteEnmienda, hc, ha]

/-- Orden de pago de los créditos presupuestarios. -/
inductive OrdenDePago where
  /-- Intereses y capital de la deuda pública. -/
  | deudaPublica
  /-- Cualquier otro gasto. -/
  | cualquierOtroGasto
  deriving Repr, DecidableEq

/-- [CE 135.3] El pago de los créditos de la deuda pública goza de prioridad absoluta. -/
def GozaDePrioridadAbsoluta : OrdenDePago → Prop
  | .deudaPublica => True
  | .cualquierOtroGasto => False

instance : DecidablePred GozaDePrioridadAbsoluta := fun o => by
  cases o <;> simp only [GozaDePrioridadAbsoluta] <;> infer_instance

example : GozaDePrioridadAbsoluta .deudaPublica := by decide
example : ¬ GozaDePrioridadAbsoluta .cualquierOtroGasto := by decide

/-- Ningún gasto distinto de la deuda goza de la prioridad absoluta del art. 135.3: la prioridad
alcanza solo al pago de los créditos de la deuda pública ([CE 135.3]). -/
theorem ningun_otro_gasto_tiene_prioridad_absoluta (o : OrdenDePago) (h : o ≠ .deudaPublica) :
    ¬ GozaDePrioridadAbsoluta o := by
  cases o <;> simp_all [GozaDePrioridadAbsoluta]

/-- Volumen de deuda pública del conjunto de las Administraciones Públicas. -/
structure VolumenDeDeuda where
  /-- Deuda pública en relación con el PIB, en décimas de punto. -/
  deudaSobreElPIB : Nat := 0
  /-- Valor de referencia establecido en el Tratado de Funcionamiento de la Unión Europea, en las
  mismas unidades. -/
  valorDeReferenciaDelTFUE : Nat := 0
  deriving Repr, DecidableEq

/-- [CE 135.3] El volumen de deuda pública del conjunto de las Administraciones Públicas en
relación con el producto interior bruto del Estado no podrá superar el valor de referencia
establecido en el Tratado de Funcionamiento de la Unión Europea. -/
def VolumenDeDeuda.DentroDelLimite (v : VolumenDeDeuda) : Prop :=
  v.deudaSobreElPIB ≤ v.valorDeReferenciaDelTFUE

instance (v : VolumenDeDeuda) : Decidable v.DentroDelLimite :=
  inferInstanceAs (Decidable (_ ≤ _))

example : VolumenDeDeuda.DentroDelLimite ⟨600, 600⟩ := by decide
example : ¬ VolumenDeDeuda.DentroDelLimite ⟨601, 600⟩ := by decide

/-- La deuda pública no puede pasar del valor de referencia del TFUE ([CE 135.3]). -/
theorem la_deuda_no_supera_el_valor_de_referencia :
    ¬ VolumenDeDeuda.DentroDelLimite ⟨601, 600⟩ := by decide

/-- Causas que permiten superar los límites del art. 135. -/
inductive CausaExcepcional where
  | catastrofeNatural
  | recesionEconomica
  | emergenciaExtraordinaria
  deriving Repr, DecidableEq

/-- Superación de los límites de déficit o de deuda. -/
structure SuperacionDeLimites where
  causa : Option CausaExcepcional := none
  /-- ¿La situación escapa al control del Estado? -/
  escapaAlControlDelEstado : Bool := false
  /-- ¿Perjudica considerablemente la situación financiera o la sostenibilidad económica o social
  del Estado? -/
  perjuicioConsiderable : Bool := false
  /-- Votación de apreciación en el Congreso de los Diputados. -/
  apreciacionDelCongreso : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  deriving Repr, DecidableEq

/-- ¿Exige el criterio adoptado las condiciones «escapen al control del Estado y perjudiquen
considerablemente» para la causa de esta superación? -/
def SuperacionDeLimites.exigeLasCondiciones (c : Criterios) (s : SuperacionDeLimites) : Bool :=
  match c.condicionesDel1354ParaTodasLasCausas, s.causa with
  | true, _ => true
  | false, some .emergenciaExtraordinaria => true
  | false, _ => false

/-- [CE 135.4] Los límites de déficit estructural y de volumen de deuda pública solo podrán
superarse en caso de catástrofes naturales, recesión económica o situaciones de emergencia
extraordinaria que escapen al control del Estado y perjudiquen considerablemente la situación
financiera o la sostenibilidad económica o social del Estado, apreciadas por la mayoría absoluta de
los miembros del Congreso de los Diputados.

La apreciación ha de ser una votación coherente: no se aprecia con más votos que miembros tiene la
Cámara. -/
def SuperacionDeLimites.Autorizada (c : Criterios) (s : SuperacionDeLimites) : Prop :=
  s.causa.isSome ∧
    (s.exigeLasCondiciones c = true →
      s.escapaAlControlDelEstado = true ∧ s.perjuicioConsiderable = true) ∧
    Mayoria.absoluta.Alcanza s.apreciacionDelCongreso ∧ s.apreciacionDelCongreso.Coherente

instance (c : Criterios) (s : SuperacionDeLimites) : Decidable (s.Autorizada c) := by
  unfold SuperacionDeLimites.Autorizada
  infer_instance

/-- Superación con catástrofe natural, fuera de control del Estado y con perjuicio considerable. -/
def catastrofeApreciada (aFavor : Nat) : SuperacionDeLimites :=
  { causa := some .catastrofeNatural, escapaAlControlDelEstado := true,
    perjuicioConsiderable := true,
    apreciacionDelCongreso := { miembros := 350, aFavor := aFavor, enContra := 350 - aFavor } }

example : SuperacionDeLimites.Autorizada {} (catastrofeApreciada 176) := by decide
example : ¬ SuperacionDeLimites.Autorizada {} (catastrofeApreciada 175) := by decide
/-- Superación sin ninguna causa excepcional. -/
def superacionSinCausa : SuperacionDeLimites := { catastrofeApreciada 176 with causa := none }

/-- Superación cuya causa no escapa al control del Estado. -/
def superacionBajoControl : SuperacionDeLimites :=
  { catastrofeApreciada 176 with escapaAlControlDelEstado := false }

example : ¬ (superacionSinCausa.Autorizada {}) := by decide
/-- [CE 135.4] Con la lectura adoptada, las condiciones del precepto solo se exigen a la emergencia
extraordinaria: la catástrofe natural autoriza la superación aunque no escape al control del Estado. -/
example : superacionBajoControl.Autorizada {} := by decide
/-- [CE 135.4] Y con la otra lectura la misma catástrofe no autoriza nada. -/
example : ¬ superacionBajoControl.Autorizada { condicionesDel1354ParaTodasLasCausas := true } := by
  decide

/-- Superación por emergencia extraordinaria que no escapa al control del Estado: es la causa a la que
el art. 135.4 sí le exige las dos condiciones. -/
def emergenciaBajoControl : SuperacionDeLimites :=
  { causa := some .emergenciaExtraordinaria, escapaAlControlDelEstado := false,
    perjuicioConsiderable := true,
    apreciacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 } }

/-- [CE 135.4] La emergencia extraordinaria que no escapa al control del Estado no se aprecia ni con la
lectura por defecto. -/
example : ¬ emergenciaBajoControl.Autorizada {} := by decide
/-- [CE 135.4] La misma emergencia sí se aprecia en cuanto escapa al control del Estado y el Congreso lo
acuerda por mayoría absoluta. -/
example : ({ emergenciaBajoControl with escapaAlControlDelEstado := true }).Autorizada {} := by decide

/-- Superación por catástrofe natural que no perjudica considerablemente la situación financiera o la
sostenibilidad económica o social del Estado. -/
def catastrofeSinPerjuicio : SuperacionDeLimites :=
  { catastrofeApreciada 176 with perjuicioConsiderable := false }

/-- [CE 135.4] Con la lectura adoptada el perjuicio tampoco se exige a la catástrofe natural: basta el
hecho y la apreciación por mayoría absoluta. -/
example : catastrofeSinPerjuicio.Autorizada {} := by decide
/-- [CE 135.4] Con la lectura que exige las dos condiciones a las tres causas, la catástrofe que no
perjudica considerablemente no autoriza la superación. -/
example : ¬ catastrofeSinPerjuicio.Autorizada { condicionesDel1354ParaTodasLasCausas := true } := by
  decide

/-- Superación por emergencia extraordinaria que escapa al control del Estado pero no perjudica
considerablemente. -/
def emergenciaSinPerjuicio : SuperacionDeLimites :=
  { causa := some .emergenciaExtraordinaria, escapaAlControlDelEstado := true,
    perjuicioConsiderable := false,
    apreciacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 } }

/-- [CE 135.4] El perjuicio considerable sí se exige a la emergencia extraordinaria en las dos lecturas:
sin él no se aprecia aunque el hecho escape al control del Estado y haya mayoría absoluta. -/
example : ¬ emergenciaSinPerjuicio.Autorizada {} := by decide

/-- Votación del Congreso con más votos que diputados: no es una apreciación válida. -/
def apreciacionIncoherente : SuperacionDeLimites :=
  { catastrofeApreciada 140 with
    apreciacionDelCongreso := { miembros := 265, aFavor := 140, enContra := 200 } }

example : ¬ (apreciacionIncoherente.Autorizada {}) := by decide

/-- Sin mayoría absoluta del Congreso no se pueden superar los límites aunque haya catástrofe
([CE 135.4]). -/
theorem sin_mayoria_absoluta_no_se_superan_los_limites (c : Criterios) :
    ¬ (catastrofeApreciada 175).Autorizada c := by
  cases c with
  | mk cond previsiones =>
    cases cond <;> cases previsiones <;> decide

/-- Tampoco basta la mayoría absoluta sin una causa de las del precepto ([CE 135.4]). -/
theorem sin_causa_excepcional_no_se_superan_los_limites (c : Criterios) :
    ¬ ({ catastrofeApreciada 350 with causa := none } : SuperacionDeLimites).Autorizada c := by
  intro h
  simp [SuperacionDeLimites.Autorizada] at h

/-- Una votación del Congreso con más votos que diputados no aprecia nada, aunque la mayoría
aritmética salga: no se puede apreciar con votos que no existen ([CE 135.4]). -/
theorem una_apreciacion_incoherente_no_sirve (c : Criterios) :
    ¬ apreciacionIncoherente.Autorizada c := by
  intro h
  simp [SuperacionDeLimites.Autorizada, apreciacionIncoherente, catastrofeApreciada,
    Votacion.Coherente] at h

/-- El criterio cambia el resultado con las catástrofes y la recesión: con
`condicionesDel1354ParaTodasLasCausas := true` la catástrofe natural no basta si el hecho no escapa al
control del Estado; con la lectura adoptada por defecto (`false`), las condiciones solo se exigen a la
emergencia extraordinaria ([CE 135.4]). -/
theorem la_lectura_del_135_4_importa :
    ¬ (superacionBajoControl.Autorizada { condicionesDel1354ParaTodasLasCausas := true }) ∧
      (superacionBajoControl.Autorizada { condicionesDel1354ParaTodasLasCausas := false }) := by
  constructor
  · decide
  · decide

/-- La apreciación es del Congreso de los Diputados: con 175 votos de 350 no hay apreciación
([CE 135.4]). -/
theorem la_apreciacion_es_de_la_mayoria_absoluta_del_congreso :
    Mayoria.absoluta.Alcanza (catastrofeApreciada 176).apreciacionDelCongreso ∧
      ¬ Mayoria.absoluta.Alcanza (catastrofeApreciada 175).apreciacionDelCongreso := by
  decide

/-- Contenido de la ley orgánica de desarrollo del art. 135. -/
structure DesarrolloOrganico135 where
  /-- Distribución de los límites de déficit y de deuda entre las Administraciones. -/
  repartoDeLimites : Bool := false
  /-- Supuestos excepcionales de superación de los límites. -/
  supuestosExcepcionales : Bool := false
  /-- Forma y plazo de corrección de las desviaciones. -/
  formaYPlazoDeCorreccion : Bool := false
  /-- Metodología y procedimiento para el cálculo del déficit estructural. -/
  metodologiaDelDeficit : Bool := false
  /-- Responsabilidad de cada Administración en caso de incumplimiento. -/
  responsabilidadPorIncumplimiento : Bool := false
  /-- Participación de los órganos de coordinación institucional en materia fiscal y financiera. -/
  participacionDeLosOrganosDeCoordinacion : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.5] Una ley orgánica desarrollará los principios de este artículo y la participación de
los órganos de coordinación institucional entre las Administraciones Públicas en materia de
política fiscal y financiera. En todo caso regulará la distribución de los límites de déficit y de
deuda y los supuestos excepcionales de superación, la forma y plazo de corrección de las
desviaciones, la metodología y el procedimiento para el cálculo del déficit estructural y la
responsabilidad de cada Administración en caso de incumplimiento. -/
def DesarrolloOrganico135.Completo (d : DesarrolloOrganico135) : Prop :=
  d.repartoDeLimites = true ∧ d.supuestosExcepcionales = true ∧
    d.formaYPlazoDeCorreccion = true ∧ d.metodologiaDelDeficit = true ∧
    d.responsabilidadPorIncumplimiento = true ∧ d.participacionDeLosOrganosDeCoordinacion = true

instance (d : DesarrolloOrganico135) : Decidable d.Completo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Desarrollo completo del art. 135. -/
def DesarrolloCompleto : DesarrolloOrganico135 :=
  { repartoDeLimites := true, supuestosExcepcionales := true, formaYPlazoDeCorreccion := true,
    metodologiaDelDeficit := true, responsabilidadPorIncumplimiento := true,
    participacionDeLosOrganosDeCoordinacion := true }

/-- [CE 135.5] La ley de desarrollo del art. 135 es orgánica. -/
def NormaDeDesarrollo135 (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (NormaDeDesarrollo135 t) :=
  inferInstanceAs (Decidable (_ = _))

example : DesarrolloCompleto.Completo := by decide
example : ¬ ({ DesarrolloCompleto with metodologiaDelDeficit := false } :
    DesarrolloOrganico135).Completo := by decide
example : NormaDeDesarrollo135 .leyOrganica := by decide
example : ¬ NormaDeDesarrollo135 .leyOrdinaria := by decide

/-- Una ley orgánica que no fije la metodología del déficit estructural no cumple el art. 135.5
([CE 135.5]). -/
theorem la_ley_organica_del_135_debe_fijar_la_metodologia :
    ¬ ({ DesarrolloCompleto with metodologiaDelDeficit := false } :
        DesarrolloOrganico135).Completo := by
  decide

/-- Disposición autonómica de aplicación de la estabilidad presupuestaria. -/
structure DisposicionAutonomica where
  /-- ¿Se adopta de acuerdo con el Estatuto de la Comunidad? -/
  deAcuerdoConSuEstatuto : Bool := false
  /-- ¿Se mantiene dentro de los límites del art. 135? -/
  dentroDeLosLimitesDelArticulo : Bool := false
  deriving Repr, DecidableEq

/-- [CE 135.6] Las Comunidades Autónomas, de acuerdo con sus respectivos Estatutos y dentro de los
límites a que se refiere este artículo, adoptarán las disposiciones que procedan para la aplicación
efectiva del principio de estabilidad en sus normas y decisiones presupuestarias. -/
def DisposicionAutonomica.Admisible (d : DisposicionAutonomica) : Prop :=
  d.deAcuerdoConSuEstatuto = true ∧ d.dentroDeLosLimitesDelArticulo = true

instance (d : DisposicionAutonomica) : Decidable d.Admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DisposicionAutonomica.Admisible ⟨true, true⟩ := by decide
example : ¬ DisposicionAutonomica.Admisible ⟨true, false⟩ := by decide

/-- Las Comunidades Autónomas aplican la estabilidad dentro de los límites del art. 135
([CE 135.6]). -/
theorem la_comunidad_aplica_la_estabilidad_dentro_de_los_limites :
    ¬ DisposicionAutonomica.Admisible ⟨true, false⟩ := by decide

/-! ## Tribunal de Cuentas (art. 136) -/

/-- [CE 136.1] El Tribunal de Cuentas es el supremo órgano fiscalizador de las cuentas y de la
gestión económica del Estado, así como del sector público.

Interpretación: «supremo» atribuye la fiscalización superior, no la exclusividad; los entes de
control externo autonómicos no están en el tipo `Organo` y el módulo no los enjuicia.
Caso: la Cámara de Cuentas de una Comunidad Autónoma fiscaliza su sector público autonómico sin
infringir el art. 136.1; leído como «único», el modelo la declararía incompatible.
Fuente: Sinopsis del art. 136, apartado 6 (STC 187/1988 y STC 18/1991, art. 153.d CE). -/
def EsElSupremoFiscalizador : Organo → Prop
  | .tribunalCuentas => True
  | _ => False

instance : DecidablePred EsElSupremoFiscalizador := fun o => by
  cases o <;> simp only [EsElSupremoFiscalizador] <;> infer_instance

/-- [CE 136.1] El Tribunal de Cuentas dependerá directamente de las Cortes Generales. -/
def DependeDeLasCortes : Organo → Prop
  | .tribunalCuentas => True
  | _ => False

instance : DecidablePred DependeDeLasCortes := fun o => by
  cases o <;> simp only [DependeDeLasCortes] <;> infer_instance

/-- Ejercicio del examen y comprobación de la Cuenta General del Estado. -/
structure ExamenDeLaCuentaGeneral where
  /-- ¿Lo ejerce el Tribunal de Cuentas? -/
  loEjerceElTribunal : Bool := false
  /-- ¿Lo ejerce por delegación de las Cortes Generales? -/
  porDelegacionDeLasCortes : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.1] El Tribunal de Cuentas ejerce por delegación de las Cortes Generales el examen y
comprobación de la Cuenta General del Estado: no la ejerce desligada de las Cortes.

Interpretación: la delegación es la fórmula literal de vinculación institucional, no una
delegación revocable: la función es del Tribunal y las Cortes no pueden avocarla.
Caso: unas Cortes que acordaran asumir directamente el examen no lo convierten en conforme.
Fuente: Sinopsis del art. 136, apartados 1 y 5; art. 1.2 LO 2/1982 (LOTCu). -/
def ExamenDeLaCuentaGeneral.Conforme (e : ExamenDeLaCuentaGeneral) : Prop :=
  e.loEjerceElTribunal = true ∧ e.porDelegacionDeLasCortes = true

instance (e : ExamenDeLaCuentaGeneral) : Decidable e.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EsElSupremoFiscalizador .tribunalCuentas := by decide
example : ¬ EsElSupremoFiscalizador .tribunalConstitucional := by decide
example : DependeDeLasCortes .tribunalCuentas := by decide
example : ¬ DependeDeLasCortes .gobierno := by decide
example : (⟨true, true⟩ : ExamenDeLaCuentaGeneral).Conforme := by decide
/-- Un examen de la Cuenta General desligado de la delegación de las Cortes no cumple el 136.1. -/
example : ¬ (⟨true, false⟩ : ExamenDeLaCuentaGeneral).Conforme := by decide
example : ¬ (⟨false, true⟩ : ExamenDeLaCuentaGeneral).Conforme := by decide

/-- El Tribunal de Cuentas depende directamente de las Cortes y el Gobierno no ([CE 136.1]). -/
theorem el_tribunal_de_cuentas_depende_de_las_cortes_y_no_del_gobierno :
    DependeDeLasCortes .tribunalCuentas ∧ ¬ DependeDeLasCortes .gobierno := by
  decide

/-- El examen de la Cuenta General requiere ejercer la función por delegación de las Cortes
([CE 136.1]). -/
theorem el_examen_de_la_cuenta_general_es_por_delegacion (e : ExamenDeLaCuentaGeneral)
    (h : e.porDelegacionDeLasCortes = false) : ¬ e.Conforme := by
  simp [ExamenDeLaCuentaGeneral.Conforme, h]

/-- Rendición de cuentas ante el Tribunal de Cuentas. -/
structure RendicionDeCuentas where
  /-- ¿Se rinden las cuentas del Estado y del sector público estatal al Tribunal de Cuentas? -/
  seRindenAlTribunal : Bool := false
  /-- ¿Las censura el Tribunal? -/
  censuradasPorElTribunal : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.2] Las cuentas del Estado y del sector público estatal se rendirán al Tribunal de
Cuentas y serán censuradas por éste. -/
def RendicionDeCuentas.Valida (r : RendicionDeCuentas) : Prop :=
  r.seRindenAlTribunal = true ∧ r.censuradasPorElTribunal = true

instance (r : RendicionDeCuentas) : Decidable r.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : RendicionDeCuentas.Valida ⟨true, true⟩ := by decide
example : ¬ RendicionDeCuentas.Valida ⟨true, false⟩ := by decide

/-- Informe anual del Tribunal de Cuentas. -/
structure InformeAnual where
  /-- Plazo con que se remite: el texto lo fija anual. -/
  periodicidad : Plazo := ⟨1, .anios⟩
  /-- Órgano al que se remite. -/
  destinatario : Organo := .cortesGenerales
  /-- ¿Hay, a juicio del Tribunal, infracciones o responsabilidades en que se hubiere incurrido? -/
  hayInfracciones : Bool := false
  /-- ¿Las comunica el informe? -/
  comunicaInfracciones : Bool := false
  deriving Repr, DecidableEq

/-- [CE 136.2] El Tribunal de Cuentas, sin perjuicio de su propia jurisdicción, remitirá a las
Cortes Generales un informe anual en el que, cuando proceda, comunicará las infracciones o
responsabilidades en que, a su juicio, se hubiere incurrido. -/
def InformeAnual.Valido (i : InformeAnual) : Prop :=
  i.periodicidad.EsAnual ∧
    i.destinatario = .cortesGenerales ∧
      (i.hayInfracciones = true → i.comunicaInfracciones = true)

instance (i : InformeAnual) : Decidable i.Valido :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : InformeAnual.Valido { comunicaInfracciones := false } := by decide
example : ¬ InformeAnual.Valido { destinatario := .gobierno } := by decide
/-- Un informe con periodicidad bienal no cumple el carácter anual del art. 136.2. -/
example : ¬ InformeAnual.Valido { periodicidad := ⟨2, .anios⟩ } := by decide
/-- Un informe que aprecia infracciones y no las comunica no cumple el art. 136.2. -/
example : ¬ InformeAnual.Valido { hayInfracciones := true, comunicaInfracciones := false } := by
  decide
example : InformeAnual.Valido { hayInfracciones := true, comunicaInfracciones := true } := by decide

/-- El informe anual va a las Cortes, no al Gobierno ([CE 136.2]). -/
theorem el_informe_anual_va_a_las_cortes :
    ¬ InformeAnual.Valido { destinatario := .gobierno } := by decide

/-- Cuando el Tribunal aprecia infracciones o responsabilidades ha de comunicarlas en el informe:
callarlas no cumple el art. 136.2. -/
theorem las_infracciones_se_comunican (i : InformeAnual) (h : i.hayInfracciones = true)
    (h2 : i.comunicaInfracciones = false) : ¬ i.Valido := by
  simp [InformeAnual.Valido, h, h2]

/-- Garantías de independencia, inamovilidad y régimen de incompatibilidades. -/
structure Garantias where
  independencia : Bool
  inamovilidad : Bool
  incompatibilidades : Bool
  deriving Repr, DecidableEq

/-- Garantías de los Jueces: independencia, inamovilidad y régimen de incompatibilidades. Las fija el
Título VI, no este precepto: la inamovilidad es la del art. 117.2 (`TituloVI.MedidaJudicial.Admisible`),
y la independencia y las incompatibilidades, las del régimen del art. 127.2
(`TituloVI.RegimenDeIncompatibilidades.Valido`). El Título VI las formaliza como reglas y no como un
conjunto de marcas, así que aquí se toman las tres como reconocidas a los Jueces y los teoremas
`garantiasDeLosJueces_son_las_del_titulo_vi` comprueban que cada una tiene su regla en ese título. -/
def garantiasDeLosJueces : Garantias := ⟨true, true, true⟩

/-- [CE 136.3] [CE 117.2] [CE 127.2] Las tres garantías que este módulo atribuye a los Jueces están
respaldadas por el Título VI: la inamovilidad por la que ninguna medida sobre un Juez vale sin causa y
garantías legales, y la independencia y las incompatibilidades por un régimen de incompatibilidades
válido, que ha de establecer la ley orgánica y asegurar la independencia. -/
theorem garantiasDeLosJueces_son_las_del_titulo_vi :
    garantiasDeLosJueces = ⟨true, true, true⟩ ∧
      (∀ m : TituloVI.MedidaJudicial, m.causaPrevistaEnLey = false → ¬ m.Admisible) ∧
      TituloVI.RegimenDeIncompatibilidades.Valido ⟨.leyOrganica, true⟩ ∧
      ¬ TituloVI.RegimenDeIncompatibilidades.Valido ⟨.leyOrganica, false⟩ :=
  ⟨rfl, TituloVI.ninguna_medida_sin_causa_legal, by decide,
    TituloVI.regimen_que_no_asegura_la_independencia_no_vale⟩

/-- ¿Cubre el régimen `a` todas las garantías que reconoce el régimen `b`? -/
def Garantias.Cubre (a b : Garantias) : Prop :=
  (b.independencia = true → a.independencia = true) ∧
    (b.inamovilidad = true → a.inamovilidad = true) ∧
      (b.incompatibilidades = true → a.incompatibilidades = true)

instance (a b : Garantias) : Decidable (a.Cubre b) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Régimen de garantías de los miembros del Tribunal de Cuentas. -/
structure GarantiasDeLosMiembros where
  garantias : Garantias := ⟨true, true, true⟩
  deriving Repr, DecidableEq

/-- [CE 136.3] Los miembros del Tribunal de Cuentas gozarán de la misma independencia e
inamovilidad y estarán sometidos a las mismas incompatibilidades que los Jueces.

Interpretación: «las mismas» opera como suelo de garantías, no como identidad cerrada: caben
incompatibilidades adicionales, pero nunca menos independencia, inamovilidad o
incompatibilidades que los Jueces.
Caso: una ley orgánica que añadiera una incompatibilidad adicional a los Consejeros cumple; una
que permitiera al Consejero ser consejero de una sociedad participada por el Estado, no.
Fuente: Sinopsis del art. 136, apartado 2 (art. 33.1 LO 2/1982, LOTCu, remite a la LOPJ en
incompatibilidades). -/
def GarantiasDeLosMiembros.Conforme (m : GarantiasDeLosMiembros) : Prop :=
  m.garantias.Cubre garantiasDeLosJueces

instance (m : GarantiasDeLosMiembros) : Decidable m.Conforme :=
  inferInstanceAs (Decidable (Garantias.Cubre _ _))

example : (GarantiasDeLosMiembros.mk ⟨true, true, true⟩).Conforme := by decide
/-- Un miembro del Tribunal de Cuentas sin la independencia de los Jueces no cumple el 136.3. -/
example : ¬ (GarantiasDeLosMiembros.mk ⟨false, true, true⟩).Conforme := by decide
example : ¬ (GarantiasDeLosMiembros.mk ⟨true, false, true⟩).Conforme := by decide
example : ¬ (GarantiasDeLosMiembros.mk ⟨true, true, false⟩).Conforme := by decide

/-- Sin la independencia de los Jueces el régimen de los miembros del Tribunal de Cuentas no
cumple el art. 136.3 ([CE 136.3]). -/
theorem sin_independencia_no_hay_conformidad (m : GarantiasDeLosMiembros)
    (h : m.garantias.independencia = false) : ¬ m.Conforme := by
  simp [GarantiasDeLosMiembros.Conforme, Garantias.Cubre, garantiasDeLosJueces, h]

/-- Sin la inamovilidad de los Jueces el régimen no cumple el art. 136.3 ([CE 136.3]). -/
theorem sin_inamovilidad_no_hay_conformidad (m : GarantiasDeLosMiembros)
    (h : m.garantias.inamovilidad = false) : ¬ m.Conforme := by
  simp [GarantiasDeLosMiembros.Conforme, Garantias.Cubre, garantiasDeLosJueces, h]

/-- Sin el régimen de incompatibilidades de los Jueces no se cumple el art. 136.3 ([CE 136.3]). -/
theorem sin_incompatibilidades_no_hay_conformidad (m : GarantiasDeLosMiembros)
    (h : m.garantias.incompatibilidades = false) : ¬ m.Conforme := by
  simp [GarantiasDeLosMiembros.Conforme, Garantias.Cubre, garantiasDeLosJueces, h]

/-- Regulación del Tribunal de Cuentas. -/
structure RegulacionDelTribunal where
  /-- Tipo de norma que regula el Tribunal de Cuentas. -/
  norma : TipoNorma := .leyOrganica
  /-- ¿Regula su composición? -/
  composicion : Bool := true
  /-- ¿Regula su organización? -/
  organizacion : Bool := true
  /-- ¿Regula sus funciones? -/
  funciones : Bool := true
  deriving Repr, DecidableEq

/-- [CE 136.4] Una ley orgánica regulará la composición, organización y funciones del Tribunal de
Cuentas. -/
def RegulacionDelTribunal.Conforme (r : RegulacionDelTribunal) : Prop :=
  r.norma = .leyOrganica ∧
    r.composicion = true ∧ r.organizacion = true ∧ r.funciones = true

instance (r : RegulacionDelTribunal) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

example : RegulacionDelTribunal.Conforme {} := by decide
example : ¬ RegulacionDelTribunal.Conforme { norma := .leyOrdinaria } := by decide
example : ¬ RegulacionDelTribunal.Conforme { funciones := false } := by decide

/-- La composición, organización y funciones del Tribunal de Cuentas requieren ley orgánica
([CE 136.4]). -/
theorem el_tribunal_de_cuentas_se_regula_por_ley_organica (r : RegulacionDelTribunal)
    (h : r.norma ≠ .leyOrganica) : ¬ r.Conforme := by
  simp [RegulacionDelTribunal.Conforme, h]

/-! ## Propuestas para el núcleo

Atendidas:
* `EsLeyEstatal`, `EsLeyAutonomica` y `TieneRangoDeLey` viven en `Nucleo/Fuentes.lean`.
* `Plazo.EsAnual` (art. 134.2) está en `Nucleo/Tiempo.lean`, con `AlMenosDias`, que usa el art. 134.3.

Pendientes:
* `AdministracionPublica` (Estado, Comunidad Autónoma, Entidad Local, Seguridad Social): la usan los
  arts. 133.4, 135 y el Título VIII; no se ha subido porque el Título VIII no la nombra con un tipo
  propio con el que unificarla.
* La conversión de meses en días de los arts. 134.3 y 161.2 sigue como parámetro
  (`diasPorTresMeses`): una estructura común cambiaría el enunciado de los teoremas que lo reciben.
-/
end LeyEspanola.CE.TituloVII
