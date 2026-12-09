import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloI.Capitulo2

/-!
# Título I. Capítulo tercero. Principios rectores de la política social y económica (arts. 39-52)

Se formaliza:
* las materias que el Capítulo remite a la ley y el instrumento que admite ([CE 39.2], [CE 43.2],
  [CE 46], [CE 49.1], [CE 49.2], [CE 51.2], [CE 51.3], [CE 52]);
* el deber de los padres de prestar asistencia a los hijos ([CE 39.3]);
* el descanso mediante limitación de la jornada, vacaciones retribuidas y centros adecuados
  ([CE 40.2]);
* el carácter libre de la asistencia y prestaciones complementarias ([CE 41]);
* las sanciones y la obligación de reparar el daño por violar lo dispuesto en el art. 45.2 —la
  utilización racional de los recursos naturales— ([CE 45.3]);
* la estructura y el funcionamiento democráticos de las organizaciones profesionales ([CE 52]).

No formalizado:
- [CE 39.1] no formalizado: manda a los poderes públicos asegurar la protección social, económica y
  jurídica de la familia, sin fijar conducta, órgano ni instrumento comprobables.
- [CE 39.4] no formalizado: remite en bloque a los acuerdos internacionales que velan por los derechos
  del niño, cuyo contenido no fija la Constitución.
- [CE 40.1] no formalizado: manda promover condiciones favorables al progreso social y económico, una
  distribución de la renta más equitativa y una política de pleno empleo, sin criterio comprobable; ninguna cifra de renta ni de empleo, ni órgano que las mida (el art. 40.2 sí fija conductas y se formaliza).
- [CE 42] no formalizado: manda al Estado velar por los derechos de los trabajadores españoles en el
  extranjero y orientar su política hacia el retorno, sin regla concreta.
- [CE 43.1] no formalizado: reconoce el derecho a la protección de la salud, pero no fija su contenido
  ni su régimen: el art. 43.2 los remite a la ley.
- [CE 43.3] no formalizado: manda fomentar la educación sanitaria, la educación física y el deporte y
  facilitar el uso del ocio, sin criterio comprobable.
- [CE 44.1] no formalizado: manda promover y tutelar el acceso a la cultura, sin regla concreta.
- [CE 44.2] no formalizado: manda promover la ciencia y la investigación en beneficio del interés
  general, sin regla concreta.
- [CE 45.1] no formalizado: reconoce el derecho a disfrutar de un medio ambiente adecuado y el deber
  de conservarlo, sin fijar el contenido del derecho ni su régimen.
- [CE 45.2] no formalizado: manda velar por la utilización racional de los recursos naturales, sin
  criterio comprobable; el art. 45.3 solo tipifica la reacción frente a su violación.
- [CE 47] no formalizado: reconoce el derecho a la vivienda y manda al legislador regular el suelo e
  impedir la especulación, sin criterio; la participación de la comunidad en las plusvalías
  urbanísticas queda sin cuota, plazo ni procedimiento.
- [CE 48] no formalizado: manda promover la participación de la juventud, sin regla concreta.
- [CE 50] no formalizado: manda garantizar la suficiencia económica de la tercera edad mediante
  pensiones y promover su bienestar, sin fijar cuantía ni instrumento.
- [CE 51.1] no formalizado: manda garantizar la defensa de consumidores y usuarios con procedimientos
  eficaces, sin regla concreta; la regulación se remite a la ley por el art. 51.3.

Simplificaciones:
* El Capítulo no fija plazos, órganos ni cuantías: los mandatos que no tienen regla comprobable (los
  catorce apartados de la lista anterior) se registran como no formalizados en lugar de traducirse
  palabra por palabra. Eso no significa que no tengan eficacia jurídica: la tienen, y la imponen al
  legislador, pero el modelo solo comprueba lo que tiene un dato. El art. 39.2, el art. 41 y el
  art. 49 se modelan además con un predicado mínimo, que depende de `Criterios`.
  Caso: una ley que prohíbe expresamente la investigación de la paternidad; el modelo la contrasta con
  el art. 39.2, y una ley que deroga el sistema público de Seguridad Social, con el art. 41.
  Fuente: Sinopsis del art. 39 (https://constitucion.congreso.es/detalle-articulo?numero=39), que dice
  que los principios no carecen de eficacia jurídica y que imponen obligaciones al legislador, y
  Sinopsis del art. 49 (https://constitucion.congreso.es/detalle-articulo?numero=49), que los describe
  como mandato a los poderes públicos.
* El art. 51.2 se formaliza solo en su remisión a la ley; la audiencia de las organizaciones de
  consumidores en las cuestiones que les afecten no fija por sí misma ningún procedimiento.
  Caso: dos leyes distintas con una audiencia a las asociaciones de consumidores de 10 y de 30 días:
  ambas cumplen el art. 51.2, porque la Constitución no fija el plazo.
  Fuente: Sinopsis del art. 51 (https://constitucion.congreso.es/detalle-articulo?numero=51), que lee
  la fórmula «en los términos que la ley establezca» como remisión al legislador ordinario.

Interpretaciones:
* «La ley» en este Capítulo se entiende como norma con rango de ley (`TipoNorma.rangoDeLey`). Las
  exclusiones adicionales (decreto-ley en materias del Título I, art. 86.1; ley orgánica cuando la
  materia la exige, art. 81) son reglas de esos artículos y el modelo no las duplica: aquí un
  decreto-ley cuenta como ley, y si puede regular la materia lo decide el art. 86.
  Caso: el art. 41 manda mantener prestaciones: la reforma por ley ordinaria vale, y por decreto-ley
  vale mientras no afecte al régimen general de un derecho del Título I.
  Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que
  cita la STC 111/1983 para el límite del Título I, y Sinopsis del art. 53
  (https://constitucion.congreso.es/detalle-articulo?numero=53), que reserva la ley orgánica al
  desarrollo de los derechos de la Sección 1.ª.
* Las fórmulas «la ley posibilitará», «se regulará por ley», «la ley establecerá», «en los términos
  que la ley establezca» y «la ley regulará» se tratan como la misma remisión a la ley.
  Caso: «la ley posibilitará» la investigación de la paternidad (art. 39.2): si fuera una remisión más
  débil que «la ley regulará», bastaría con no impedirla, y el modelo la trata igual que las demás.
  Fuente: Sinopsis del art. 39 (https://constitucion.congreso.es/detalle-articulo?numero=39): el
  precepto contiene un mandato dirigido al legislador, que ha de «posibilitar» la investigación de la
  paternidad, y los principios del Capítulo tercero, «aunque sometidos al régimen del artículo 53.3 CE,
  no carecen de eficacia jurídica». Por eso exigir una ley que la haga posible es lo que el texto
  pide; la Sinopsis no distingue entre las fórmulas, y la única diferencia que cabría hacer —cuánta
  eficacia tiene la remisión— la recoge `Criterios.losPrincipiosImponenObligaciones`, no la fórmula.
* Cuatro apartados se formalizan solo en parte. El art. 39.2, solo en su remisión a la ley: la
  protección integral de hijos y madres y la igualdad con independencia de la filiación son
  proclamación, salvo el trato peyorativo por el origen de la filiación, que se contrasta con el motivo
  «nacimiento» del art. 14. El art. 49.1, solo en su remisión a la ley: el ejercicio de los derechos
  del Título por las personas con discapacidad «en condiciones de libertad e igualdad reales y
  efectivas» no fija criterio. El art. 49.2, solo en su remisión a la ley: el fomento de la
  participación de las organizaciones y la atención a mujeres y menores con discapacidad quedan como
  mandato. El art. 41, con un predicado mínimo sobre el mantenimiento del régimen público de
  Seguridad Social, que es su núcleo indisponible.
  Caso: una ley que deroga el sistema público de Seguridad Social: el modelo no la tachaba y ahora la
  declara contraria al art. 41, porque el precepto impone mantener el sistema aunque la suficiencia de
  las prestaciones quede a la discrecionalidad del legislador.
  Fuente: Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que con
  la STC 91/2019 describe una obligación de establecer o mantener un sistema protector con un núcleo
  indisponible, y Sinopsis del art. 39
  (https://constitucion.congreso.es/detalle-articulo?numero=39), que considera incompatible con el
  orden constitucional cualquier trato peyorativo fundado en el origen de la filiación.
* Nada de este Capítulo vincula con arreglo al art. 53.1 ni tiene el amparo del art. 53.2: son
  principios que informan la legislación y solo se alegan según las leyes que los desarrollen
  (art. 53.3).
  Caso: una persona pide amparo ante el Tribunal Constitucional por no tener vivienda digna (art. 47):
  no tiene amparo, porque el principio rector no está en el art. 53.2.
  Fuente: Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que
  limita la alegación a la jurisdicción ordinaria y según las leyes de desarrollo, y cita la
  STC 19/1982 para decir que no son normas sin contenido.
-/

namespace LeyEspanola.CE.TituloI.Capitulo3

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 41: ¿el mantenimiento de un régimen público de Seguridad Social es un núcleo indisponible
  para el legislador?
  Interpretación: `true` = sí, la garantía institucional del precepto lo hace indisponible (lectura
  adoptada por defecto); `false` = el precepto es un mandato sin predicado y el modelo no tacha la ley
  que lo deroga.
  Caso: una ley que suprime el sistema público de Seguridad Social y deja solo seguros privados: con
  `true` es contraria al art. 41 y con `false` el modelo no la contrasta.
  Fuente: Sinopsis del art. 41 (https://constitucion.congreso.es/detalle-articulo?numero=41), que con
  la STC 91/2019, FJ 5, describe una obligación de establecer o mantener un sistema protector con un
  «núcleo o reducto indisponible» para el legislador (STC 32/1981, FJ 3) y que ha de conservarse «en
  términos recognoscibles» (SSTC 26/1987, FJ 4, y 76/1988, FJ 4). Esa es la bifurcación: que el
  régimen subsista. La suficiencia de las prestaciones es otra línea, la que el modelo deja al
  legislador (SSTC 65/1987, 77/1995, 197/2003, 51/2006, 156/2014, 91/2019 FJ 6, 74/2020 y 172/2021). -/
  el41TieneNucleoIndisponible : Bool := true
  /-- Art. 39.2: ¿los principios rectores imponen al legislador obligaciones que el modelo puede
  comprobar? El art. 41 tiene su propio criterio (`el41TieneNucleoIndisponible`) y los arts. 49 y 51
  se contrastan por su remisión a la ley (`MateriaRemitida.CumplidaPor`): este criterio solo alcanza
  al art. 39.2.
  Interpretación: `true` = sí, no son normas sin contenido y su incumplimiento se contrasta (lectura
  adoptada por defecto); `false` = se registran como mandatos sin regla y nada se les opone. Solo
  afecta al art. 39.2; los arts. 41, 49 y 51 no cambian.
  Caso: una ley que prohíbe expresamente la investigación de la paternidad: con `true` no cumple el
  art. 39.2 y con `false` queda sin contraste.
  Fuente: Sinopsis del art. 39 (https://constitucion.congreso.es/detalle-articulo?numero=39), que
  afirma que los principios no carecen de eficacia jurídica y que imponen obligaciones al legislador. -/
  losPrincipiosImponenObligaciones : Bool := true
  deriving Repr, DecidableEq

/-- [CE 39.2] La igualdad de los hijos con independencia de su filiación se contrasta con el motivo
«nacimiento» del art. 14: el trato peyorativo fundado en el origen de la filiación es una distinción
por una categoría sospechosa, sujeta al escrutinio reforzado como cualquier otra, y sin justificación
objetiva ni proporcionalidad es discriminación del art. 14, no un mandato sin regla.
Caso: una norma que reserva la pensión de orfandad a los hijos nacidos dentro del matrimonio no es
conforme: la diferencia se apoya en el origen de la filiación, que es categoría sospechosa, y no
consta justificación objetiva; la misma norma con un fin legítimo y una medida proporcionada sí
pasaría el juicio del art. 14.
Fuente: STC 200/2001, de 4 de octubre, FJ 4 (https://www.boe.es/buscar/doc.php?id=BOE-T-2001-20621),
que exige justificación objetiva y razonable a toda diferencia de trato, y Sinopsis del art. 14
(https://constitucion.congreso.es/detalle-articulo?numero=14), que califica de categorías sospechosas
los motivos del precepto. -/
theorem la_filiacion_es_el_motivo_nacimiento :
    ¬ LeyEspanola.CE.TituloI.Capitulo2.TratoDistinto.conforme
        { motivo := .nacimiento } ∧
      LeyEspanola.CE.TituloI.Capitulo2.TratoDistinto.conforme
        { motivo := .nacimiento, justificacionObjetiva := true } := by
  decide

/-! ## Materias que el Capítulo remite a la ley -/

/-- Materias del Capítulo tercero que la Constitución remite a la ley. La fórmula varía (la ley
posibilitará, se regulará por ley, la ley establecerá, en los términos que la ley establezca, la ley
regulará) y la consecuencia es la misma: la materia no se regula por reglamento. -/
inductive MateriaRemitida where
  /-- [CE 39.2] «La ley posibilitará la investigación de la paternidad.» -/
  | investigacionPaternidad
  /-- [CE 43.2] «La ley establecerá los derechos y deberes de todos al respecto.» -/
  | derechosYDeberesDeSalud
  /-- [CE 46] «La ley penal sancionará los atentados contra este patrimonio.» -/
  | proteccionDelPatrimonio
  /-- [CE 49.1] «Se regulará por ley la protección especial que sea necesaria para dicho ejercicio.» -/
  | proteccionEspecialDiscapacidad
  /-- [CE 49.2] «... fomentarán la participación de sus organizaciones, en los términos que la ley
  establezca.» -/
  | participacionOrganizacionesDiscapacidad
  /-- [CE 51.2] «... oirán a éstas en las cuestiones que puedan afectar a aquéllos, en los términos
  que la ley establezca.» -/
  | audienciaDeConsumidores
  /-- [CE 51.3] «La ley regulará el comercio interior y el régimen de autorización de productos
  comerciales.» -/
  | comercioInterior
  /-- [CE 52] «La ley regulará las organizaciones profesionales que contribuyan a la defensa de los
  intereses económicos que les sean propios.» -/
  | organizacionesProfesionales
  deriving Repr, DecidableEq

/-- Precepto que remite la materia a la ley. -/
def MateriaRemitida.precepto : MateriaRemitida → Precepto
  | .investigacionPaternidad => { articulo := 39, apartado := some 2 }
  | .derechosYDeberesDeSalud => { articulo := 43, apartado := some 2 }
  | .proteccionDelPatrimonio => { articulo := 46 }
  | .proteccionEspecialDiscapacidad => { articulo := 49, apartado := some 1 }
  | .participacionOrganizacionesDiscapacidad => { articulo := 49, apartado := some 2 }
  | .audienciaDeConsumidores => { articulo := 51, apartado := some 2 }
  | .comercioInterior => { articulo := 51, apartado := some 3 }
  | .organizacionesProfesionales => { articulo := 52 }

/-- [CE 46] De las materias remitidas a la ley, la del patrimonio histórico exige además ley penal;
las demás admiten cualquier ley. -/
def MateriaRemitida.exigeLeyPenal : MateriaRemitida → Bool
  | .proteccionDelPatrimonio => true
  | _ => false

/-- Norma con la que se atiende una remisión a la ley. -/
structure NormaDeDesarrollo where
  tipo : TipoNorma
  /-- ¿Tiene carácter penal? Lo pide el art. 46 y lo admite el art. 45.3. -/
  penal : Bool
  deriving Repr, DecidableEq

/-- [CE 39.2] [CE 43.2] [CE 46] [CE 49.1] [CE 49.2] [CE 51.2] [CE 51.3] [CE 52] La materia se
atiende con una norma de rango de ley y, cuando el texto pide ley penal, con ley penal.
Interpretación: la ley penal del art. 46 ha de ser del Estado, porque la legislación penal es
competencia exclusiva suya (art. 149.1.6): una ley autonómica no puede atender esa remisión.
Caso: una Comunidad Autónoma aprueba una ley que sanciona penalmente la destrucción de bienes
culturales: no cumple la remisión del art. 46, y el Código Penal, que es ley orgánica del Estado, sí.
Fuente: texto del art. 149.1.6 de la Constitución, que atribuye al Estado la legislación penal; la
Sinopsis del art. 46 (https://constitucion.congreso.es/detalle-articulo?numero=46) concreta la
garantía penal en los arts. 321 a 324 del Código Penal y no excluye la ley autonómica. -/
def MateriaRemitida.CumplidaPor (m : MateriaRemitida) (n : NormaDeDesarrollo) : Prop :=
  n.tipo.satisfaceReservaDeLey = true ∧
    (m.exigeLeyPenal = false ∨ (n.penal = true ∧ n.tipo ≠ .leyAutonomica))

instance (m : MateriaRemitida) (n : NormaDeDesarrollo) : Decidable (m.CumplidaPor n) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una ley ordinaria atiende la remisión del art. 51.3 sobre comercio interior. -/
example : MateriaRemitida.comercioInterior.CumplidaPor
    { tipo := .leyOrdinaria, penal := false } := by decide

/-- Un reglamento no atiende ninguna de las remisiones del Capítulo tercero, tampoco la del art.
51.3. -/
example : ¬ MateriaRemitida.comercioInterior.CumplidaPor
    { tipo := .reglamento, penal := false } := by decide

/-- Una ley orgánica no penal no atiende la remisión del art. 46: el texto pide ley penal. -/
example : ¬ MateriaRemitida.proteccionDelPatrimonio.CumplidaPor
    { tipo := .leyOrganica, penal := false } := by decide

/-- Una ley orgánica penal sí la atiende. -/
example : MateriaRemitida.proteccionDelPatrimonio.CumplidaPor
    { tipo := .leyOrganica, penal := true } := by decide

/-- Una ley autonómica penal no atiende la remisión del art. 46: la legislación penal es del Estado
(art. 149.1.6). -/
example : ¬ MateriaRemitida.proteccionDelPatrimonio.CumplidaPor
    { tipo := .leyAutonomica, penal := true } := by decide

/-- En cambio, una ley autonómica sí puede atender las demás remisiones del Capítulo. -/
example : MateriaRemitida.comercioInterior.CumplidaPor
    { tipo := .leyAutonomica, penal := false } := by decide

/-- Sin rango de ley no se atiende ninguna de las remisiones del Capítulo tercero. -/
theorem sin_rango_de_ley_no_hay_desarrollo (m : MateriaRemitida) (n : NormaDeDesarrollo)
    (h : n.tipo.rangoDeLey = false) : ¬ m.CumplidaPor n := by
  intro hc
  have hs : n.tipo.satisfaceReservaDeLey = true := by
    simp only [MateriaRemitida.CumplidaPor] at hc; exact hc.1
  exact Bool.noConfusion (h ▸ TipoNorma.rangoDeLey_de_satisfaceReserva hs)

/-- La remisión del art. 46 no se atiende con ley autonómica: la legislación penal es del Estado
(art. 149.1.6). -/
theorem la_ley_penal_del_46_no_es_autonomica (n : NormaDeDesarrollo)
    (h : n.tipo = .leyAutonomica) :
    ¬ MateriaRemitida.proteccionDelPatrimonio.CumplidaPor n := by
  simp [MateriaRemitida.CumplidaPor, MateriaRemitida.exigeLeyPenal, h]

/-- Las ocho materias remitidas están en el Capítulo tercero del Título I. -/
theorem remisiones_en_el_capitulo_tercero :
    ([.investigacionPaternidad, .derechosYDeberesDeSalud, .proteccionDelPatrimonio,
      .proteccionEspecialDiscapacidad, .participacionOrganizacionesDiscapacidad,
      .audienciaDeConsumidores, .comercioInterior, .organizacionesProfesionales] :
        List MateriaRemitida).all (fun m => m.precepto.articulo.enCapitulo .i 3) = true := by
  decide

/-! ## Deber de asistencia de los padres (art. 39.3) -/

/-- [CE 39.3] Situación de un hijo a efectos del deber de asistencia de los padres. -/
structure Hijo where
  /-- ¿Está en la minoría de edad? La Constitución no fija la edad: la fija la ley. -/
  menorDeEdad : Bool
  /-- ¿Concurre alguno de los demás casos en que legalmente proceda? -/
  casoLegal : Bool
  /-- Nacido dentro del matrimonio o fuera de él: el deber es el mismo. -/
  nacidoEnMatrimonio : Bool := true
  deriving Repr, DecidableEq

/-- [CE 39.3] Los padres deben prestar asistencia de todo orden a los hijos durante su minoría de
edad y en los demás casos en que legalmente proceda. -/
def Hijo.ExigeAsistencia (h : Hijo) : Prop := h.menorDeEdad = true ∨ h.casoLegal = true

instance (h : Hijo) : Decidable h.ExigeAsistencia := inferInstanceAs (Decidable (_ ∨ _))

/-- Un hijo menor de edad exige asistencia. -/
example : ({ menorDeEdad := true, casoLegal := false } : Hijo).ExigeAsistencia := by decide

/-- Un hijo mayor de edad, sin más, no la exige. -/
example : ¬ ({ menorDeEdad := false, casoLegal := false } : Hijo).ExigeAsistencia := by decide

/-- Pero la exige si concurre un caso de los que la ley determine. -/
example : ({ menorDeEdad := false, casoLegal := true, nacidoEnMatrimonio := false } :
    Hijo).ExigeAsistencia := by decide

/-- El deber de asistencia es el mismo para el hijo habido dentro del matrimonio y fuera de él. -/
theorem asistencia_igual_dentro_y_fuera (menor legal : Bool) :
    Hijo.ExigeAsistencia { menorDeEdad := menor, casoLegal := legal, nacidoEnMatrimonio := true } ↔
    Hijo.ExigeAsistencia { menorDeEdad := menor, casoLegal := legal, nacidoEnMatrimonio := false } := by
  cases menor <;> cases legal <;> simp [Hijo.ExigeAsistencia]

/-! ## Descanso laboral (art. 40.2)

El apartado 2 del art. 40 tiene tres mandatos: fomentar una política que garantice la formación y
readaptación profesionales, velar por la seguridad e higiene en el trabajo y garantizar el descanso
necesario. Se formaliza solo el tercero, que es el que el precepto configura con medios concretos: la
limitación de la jornada laboral, las vacaciones periódicas retribuidas y la promoción de centros
adecuados. -/

/-- [CE 40.2] Política de descanso: el texto la garantiza mediante la limitación de la jornada
laboral, las vacaciones periódicas retribuidas y la promoción de centros adecuados, que son los tres
medios que el precepto enumera.
Simplificación: de los tres mandatos del art. 40.2 solo se formaliza el descanso. La formación y
readaptación profesionales y la seguridad e higiene en el trabajo se quedan fuera del modelo: el
precepto las enuncia como objetivos («fomentarán una política que garantice», «velarán por») sin
plazo, órgano ni dato que comprobar, mientras que el descanso llega con los tres medios dichos, que
se pueden contrastar uno a uno.
Caso: una ley que fija la jornada máxima y las vacaciones retribuidas pero no promueve ningún centro
adecuado —una instalación de descanso, de ocio o de deporte— no cumple el art. 40.2 en el modelo; una
ley que no menciona la prevención de riesgos laborales sí lo cumple, porque la seguridad e higiene no
se comprueba.
Fuente: texto del art. 40.2 y Sinopsis del art. 40
(https://constitucion.congreso.es/detalle-articulo?numero=40), que describe el apartado como tres
ámbitos de intervención —formación y readaptación profesional, seguridad e higiene en el trabajo y
garantía del descanso mediante la limitación de la jornada laboral y las vacaciones—. -/
structure PoliticaDeDescanso where
  jornadaLimitada : Bool
  vacacionesRetribuidas : Bool
  /-- ¿Se promueve la existencia de centros adecuados? Es el tercer medio que nombra el precepto, sin
  más concreción: el modelo no fija qué instalaciones cuentan. -/
  centrosAdecuados : Bool
  deriving Repr, DecidableEq

/-- [CE 40.2] El descanso se garantiza con esos tres medios: jornada limitada, vacaciones periódicas
retribuidas y centros adecuados. -/
def PoliticaDeDescanso.Conforme (p : PoliticaDeDescanso) : Prop :=
  p.jornadaLimitada = true ∧ p.vacacionesRetribuidas = true ∧ p.centrosAdecuados = true

instance (p : PoliticaDeDescanso) : Decidable p.Conforme := inferInstanceAs (Decidable (_ ∧ _))

/-- Política de descanso que cumple el art. 40.2. -/
def descansoConforme : PoliticaDeDescanso where
  jornadaLimitada := true
  vacacionesRetribuidas := true
  centrosAdecuados := true

/-- Con jornada limitada, vacaciones retribuidas y centros adecuados se cumple el art. 40.2. -/
example : descansoConforme.Conforme := by decide

/-- Limitar la jornada sin vacaciones retribuidas no cumple el art. 40.2. -/
example : ¬ ({ descansoConforme with vacacionesRetribuidas := false }).Conforme := by decide

/-- Vacaciones retribuidas sin límite de jornada tampoco. -/
theorem sin_jornada_limitada_no_hay_descanso (p : PoliticaDeDescanso)
    (h : p.jornadaLimitada = false) : ¬ p.Conforme := by
  simp [PoliticaDeDescanso.Conforme, h]

/-- Tampoco basta con limitar la jornada y dar vacaciones: el precepto añade la promoción de centros
adecuados ([CE 40.2]). -/
theorem sin_centros_adecuados_no_hay_descanso (p : PoliticaDeDescanso)
    (h : p.centrosAdecuados = false) : ¬ p.Conforme := by
  simp [PoliticaDeDescanso.Conforme, h]

/-! ## Asistencia y prestaciones complementarias (art. 41) -/

/-- [CE 41] La asistencia y prestaciones complementarias del régimen público de Seguridad Social. -/
structure Complementaria where
  /-- ¿Se impone con carácter obligatorio? -/
  obligatoria : Bool
  deriving Repr, DecidableEq

/-- [CE 41] «La asistencia y prestaciones complementarias serán libres»: no pueden imponerse. -/
def Complementaria.Libre (c : Complementaria) : Prop := c.obligatoria = false

instance (c : Complementaria) : Decidable c.Libre := inferInstanceAs (Decidable (_ = false))

/-- Una prestación complementaria no obligatoria es libre. -/
example : ({ obligatoria := false } : Complementaria).Libre := by decide

/-- Una prestación complementaria obligatoria no lo es. -/
example : ¬ ({ obligatoria := true } : Complementaria).Libre := by decide

/-- Una prestación complementaria obligatoria contradice el art. 41. -/
theorem complementaria_obligatoria_no_es_libre (c : Complementaria) (h : c.obligatoria = true) :
    ¬ c.Libre := by
  simp [Complementaria.Libre, h]

/-! ## El régimen público de Seguridad Social (art. 41) -/

/-- [CE 41] Situación del régimen público de Seguridad Social tras una reforma legal. -/
structure RegimenDeSeguridadSocial where
  /-- ¿Queda un régimen público de Seguridad Social para todos los ciudadanos? -/
  regimenPublico : Bool
  /-- ¿La reforma atiende a la suficiencia de las prestaciones? Es lo que la Sinopsis deja a la
  discrecionalidad del legislador. -/
  suficienciaDePrestaciones : Bool := true
  deriving Repr, DecidableEq

/-- [CE 41] «Los poderes públicos mantendrán un régimen público de Seguridad Social para todos los
ciudadanos, que garantice la asistencia y prestaciones sociales suficientes ante situaciones de
necesidad». El núcleo que el legislador no puede suprimir es el régimen público; la suficiencia de las
prestaciones la pondera él. Criterio del módulo: `Criterios.el41TieneNucleoIndisponible`.
Simplificación: solo se comprueba que subsista un régimen público, no que se conserve «en términos
recognoscibles»: el modelo mira si hay régimen público y no contrasta su alcance, su extensión
subjetiva ni su contenido protector.
Caso: una ley que mantiene el régimen público pero deja fuera de él a los funcionarios o suprime la
cobertura de desempleo sigue cumpliendo el art. 41 en el modelo, mientras que una que deja el sistema
solo en manos de aseguradoras privadas no lo cumple.
Fuente: SSTC 26/1987, FJ 4, 76/1988, FJ 4, y 91/2019, FJ 5, que exigen que la garantía
institucional se conserve «en términos recognoscibles» (Sinopsis del art. 41,
https://constitucion.congreso.es/detalle-articulo?numero=41). -/
def RegimenDeSeguridadSocial.conforme (r : RegimenDeSeguridadSocial) (c : Criterios := {}) : Prop :=
  c.el41TieneNucleoIndisponible = false ∨ r.regimenPublico = true

instance (r : RegimenDeSeguridadSocial) (c : Criterios) : Decidable (r.conforme c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Un régimen público que no alcanza la suficiencia que uno quisiera sigue cumpliendo el art. 41: la
suficiencia es discrecional para el legislador. -/
example : RegimenDeSeguridadSocial.conforme ⟨true, false⟩ := by decide
/-- Suprimir el régimen público no lo cumple. -/
example : ¬ RegimenDeSeguridadSocial.conforme ⟨false, true⟩ := by decide
/-- Sin la garantía institucional (lectura `false` del criterio), el modelo no la contrasta. -/
example : RegimenDeSeguridadSocial.conforme ⟨false, true⟩
    { el41TieneNucleoIndisponible := false } := by decide

/-- Una ley que suprime el régimen público de Seguridad Social es contraria al art. 41 aunque aumente
las prestaciones privadas: el núcleo indisponible es el régimen público ([CE 41]). El enunciado no
vale para cualquier criterio —con `el41TieneNucleoIndisponible = false` el precepto queda sin
predicado y el modelo no contrasta la supresión—, y por eso la lectura exigida va en la hipótesis y
la prueba se sirve de ella. -/
theorem el_regimen_publico_es_indisponible (c : Criterios)
    (h : c.el41TieneNucleoIndisponible = true) :
    ¬ RegimenDeSeguridadSocial.conforme ⟨false, true⟩ c := by
  simp [RegimenDeSeguridadSocial.conforme, h]

/-- La suficiencia de las prestaciones no es lo que el modelo comprueba: el mismo régimen público
cumple con las dos valoraciones de suficiencia ([CE 41]). -/
theorem la_suficiencia_no_cambia_la_conformidad (b : Bool) :
    RegimenDeSeguridadSocial.conforme ⟨true, b⟩ := by
  cases b <;> decide

/-! ## Investigación de la paternidad (art. 39.2) -/

/-- [CE 39.2] Una ley en materia de investigación de la paternidad. -/
structure LeyDeInvestigacionDeLaPaternidad where
  /-- ¿Posibilita la investigación de la paternidad? -/
  posibilitaLaInvestigacion : Bool
  deriving Repr, DecidableEq

/-- [CE 39.2] «La ley posibilitará la investigación de la paternidad»: una ley que la impide no cumple
el precepto, porque los principios rectores imponen obligaciones al legislador. Criterio del módulo:
`Criterios.losPrincipiosImponenObligaciones`. -/
def LeyDeInvestigacionDeLaPaternidad.conforme (l : LeyDeInvestigacionDeLaPaternidad)
    (c : Criterios := {}) : Prop :=
  c.losPrincipiosImponenObligaciones = false ∨ l.posibilitaLaInvestigacion = true

instance (l : LeyDeInvestigacionDeLaPaternidad) (c : Criterios) : Decidable (l.conforme c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Una ley que posibilita la investigación de la paternidad cumple el art. 39.2. -/
example : LeyDeInvestigacionDeLaPaternidad.conforme ⟨true⟩ := by decide
/-- Una ley que la prohíbe no lo cumple. -/
example : ¬ LeyDeInvestigacionDeLaPaternidad.conforme ⟨false⟩ := by decide
/-- Sin eficacia de los principios (lectura `false` del criterio), no hay contraste. -/
example : LeyDeInvestigacionDeLaPaternidad.conforme ⟨false⟩
    { losPrincipiosImponenObligaciones := false } := by decide

/-- Una ley que prohíbe la investigación de la paternidad contradice el art. 39.2: los principios
rectores no son normas sin contenido ([CE 39.2]). -/
theorem prohibir_la_investigacion_no_cumple :
    ¬ LeyDeInvestigacionDeLaPaternidad.conforme ⟨false⟩ := by decide

/-! ## Sanciones por daño al medio ambiente (art. 45.3) -/

/-- [CE 45.3] Clase de sanción con la que se responde a quien viola lo dispuesto en el art. 45.2, es
decir, el deber de velar por la utilización racional de los recursos naturales. -/
inductive SancionMedioAmbiente where
  | penal
  | administrativa
  deriving Repr, DecidableEq

/-- [CE 45.3] Reacción frente a quien viola «lo dispuesto en el apartado anterior» —el art. 45.2—:
sanción penal o, en su caso, administrativa, en los términos que la ley fije, y obligación de reparar
el daño causado. -/
structure ReaccionPorViolacion where
  sancion : SancionMedioAmbiente
  /-- ¿La establece una ley («en los términos que la ley fije»)? -/
  porLey : Bool
  /-- ¿Impone la obligación de reparar el daño causado? -/
  reparaElDanio : Bool
  deriving Repr, DecidableEq

/-- [CE 45.3] La reacción es válida si la establece una ley e impone reparar el daño. La clase de
sanción no condiciona la validez: el precepto admite tanto la penal como, en su caso, la
administrativa. -/
def ReaccionPorViolacion.Valida (r : ReaccionPorViolacion) : Prop :=
  r.porLey = true ∧ r.reparaElDanio = true

instance (r : ReaccionPorViolacion) : Decidable r.Valida := inferInstanceAs (Decidable (_ ∧ _))

/-- Reacción frente a la violación que cumple el art. 45.3. -/
def reaccionConforme : ReaccionPorViolacion where
  sancion := .penal
  porLey := true
  reparaElDanio := true

/-- Una sanción penal con reparación del daño es válida. -/
example : reaccionConforme.Valida := by decide

/-- Una sanción administrativa sin reparación del daño no lo es: el art. 45.3 impone además la
obligación de reparar. -/
example : ¬ ({ reaccionConforme with sancion := .administrativa, reparaElDanio := false }).Valida :=
  by decide

/-- Una sanción sin ley que la establezca no vale, aunque repare el daño. -/
example : ¬ ({ reaccionConforme with porLey := false }).Valida := by decide

/-- Sin ley que la fije no hay sanción: el art. 45.3 remite a la ley. -/
theorem sin_ley_no_hay_sancion (r : ReaccionPorViolacion) (h : r.porLey = false) : ¬ r.Valida := by
  simp [ReaccionPorViolacion.Valida, h]

/-! ## Organizaciones profesionales (art. 52) -/

/-- [CE 52] Organización profesional que contribuye a la defensa de los intereses económicos que le
son propios. -/
structure OrganizacionProfesional where
  /-- ¿Contribuye a la defensa de intereses económicos propios? -/
  defiendeInteresesEconomicos : Bool
  /-- ¿Su estructura interna es democrática? -/
  estructuraDemocratica : Bool
  /-- ¿Su funcionamiento es democrático? -/
  funcionamientoDemocratico : Bool
  deriving Repr, DecidableEq

/-- [CE 52] «Su estructura interna y funcionamiento deberán ser democráticos.» -/
def OrganizacionProfesional.Democratica (o : OrganizacionProfesional) : Prop :=
  o.estructuraDemocratica = true ∧ o.funcionamientoDemocratico = true

instance (o : OrganizacionProfesional) : Decidable o.Democratica :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una organización profesional con estructura y funcionamiento democráticos. -/
def organizacionDemocratica : OrganizacionProfesional where
  defiendeInteresesEconomicos := true
  estructuraDemocratica := true
  funcionamientoDemocratico := true

/-- Una organización con estructura y funcionamiento democráticos cumple el art. 52. -/
example : organizacionDemocratica.Democratica := by decide

/-- Con estructura democrática pero funcionamiento no democrático no lo cumple: el art. 52 exige las
dos cosas. -/
example : ¬ ({ organizacionDemocratica with funcionamientoDemocratico := false }).Democratica :=
  by decide

/-- La estructura democrática, por sí sola, no basta. -/
theorem estructura_sin_funcionamiento (o : OrganizacionProfesional)
    (h : o.funcionamientoDemocratico = false) : ¬ o.Democratica := by
  simp [OrganizacionProfesional.Democratica, h]

/-! ## Propuestas para el núcleo

Pendiente, sin atender:
* `MateriaRemitida` y `NormaDeDesarrollo` describen un patrón que se repite fuera de este Capítulo: la
  Constitución remite una materia a la ley y, a veces, a una clase concreta de ley. `Nucleo/Fuentes.lean`
  tiene ya la clase de norma y la materia reservada, pero no el patrón de la remisión; unificarlo
  exige tocar los arts. 81, 86 y 122.1 a la vez, que hoy se modelan con predicados propios.
-/
end LeyEspanola.CE.TituloI.Capitulo3
