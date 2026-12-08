import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

/-!
# Título I. Capítulo segundo. Derechos y libertades (arts. 14-38)

Los derechos no se formalizan como «se cumple la justicia». Se formaliza su estructura —qué derecho,
de quién, dónde está y si es derecho o deber— y las reglas que el capítulo fija con datos: cuántas
horas puede durar una detención, qué títulos permiten entrar en un domicilio o intervenir un teléfono,
cuándo cabe prohibir una manifestación o secuestrar una publicación, cuándo una asociación es ilegal y
quién puede disolverla, cuándo la expropiación es conforme, o qué apartados del art. 22 rigen para las
fundaciones.

Se formaliza:
* el catálogo de los derechos y deberes del capítulo con su titular, su clase y su ubicación, y la
  regla del art. 14 sobre los motivos de discriminación ([CE 14]);
* la abolición de la pena de muerte con su única excepción y la prohibición absoluta de la tortura
  ([CE 15]);
* los límites de la libertad ideológica, religiosa y de culto, la prohibición de obligar a declarar
  sobre creencias y la prohibición de confesiones estatales ([CE 16.1], [CE 16.2], [CE 16.3]);
* la privación de libertad, la detención de setenta y dos horas como máximo, la información al
  detenido y el plazo de la prisión provisional ([CE 17.1], [CE 17.2], [CE 17.3], [CE 17.4]);
* los tres títulos que permiten entrar y registrar un domicilio, el único que permite intervenir
  comunicaciones y la reserva del honor y la intimidad ([CE 18.1], [CE 18.2], [CE 18.3]);
* la libertad de residencia y circulación y la prohibición de limitar la salida por motivos políticos
  o ideológicos ([CE 19]);
* las libertades del art. 20: prohibición de censura previa, límites tasados y secuestro sólo
  judicial ([CE 20.1], [CE 20.2], [CE 20.4], [CE 20.5]);
* reunión pacífica y sin armas, sin autorización previa, y los requisitos para prohibir
  manifestaciones ([CE 21.1], [CE 21.2]);
* ilegalidad y prohibición de asociaciones, inscripción a los solos efectos de publicidad y
  disolución sólo judicial ([CE 22.1], [CE 22.2], [CE 22.3], [CE 22.4], [CE 22.5]);
* elecciones libres, periódicas y por sufragio universal y acceso en igualdad a cargos públicos
  ([CE 23.1], [CE 23.2]);
* tutela judicial efectiva, las garantías del proceso y la exención de declarar ([CE 24.1],
  [CE 24.2]);
* legalidad sancionadora, orientación de las penas, límites a los derechos del condenado y
  prohibición de sanciones administrativas con privación de libertad ([CE 25.1], [CE 25.2],
  [CE 25.3]);
* prohibición de Tribunales de Honor en la Administración civil y en las organizaciones profesionales
  ([CE 26]);
* enseñanza básica obligatoria y gratuita, fines de la educación y libertad de creación de centros
  ([CE 27.1], [CE 27.2], [CE 27.3], [CE 27.4], [CE 27.6], [CE 27.10]);
* libertad sindical, límites para los cuerpos armados, prohibición de afiliación obligatoria y
  garantías de los servicios esenciales en la huelga ([CE 28.1], [CE 28.2]);
* petición por escrito, individual o colectiva, y la restricción de las Fuerzas Armadas ([CE 29.1],
  [CE 29.2]);
* defensa de España, servicio militar y deberes en la emergencia ([CE 30.1], [CE 30.2], [CE 30.4]);
* sistema tributario justo, gasto público y reserva de ley para prestaciones públicas ([CE 31.1],
  [CE 31.2], [CE 31.3]);
* igualdad jurídica de los cónyuges ([CE 32.1]);
* propiedad, función social y requisitos de la privación de bienes ([CE 33.1], [CE 33.2], [CE 33.3]);
* fundaciones y remisión a los apartados 2 y 4 del art. 22 ([CE 34.1], [CE 34.2]);
* remuneración suficiente y no discriminatoria ([CE 35.1]);
* estructura democrática de los Colegios Profesionales ([CE 36]);
* negociación colectiva con convenios vinculantes y conflicto colectivo ([CE 37.1], [CE 37.2]);
* libertad de empresa ([CE 38]).

No formalizado:
- [CE 18.4] no formalizado: manda a la ley limitar el uso de la informática para garantizar el honor y la intimidad; no fija contenido ni límite comprobable.
- [CE 20.3] no formalizado: manda al legislador organizar y controlar parlamentariamente los medios públicos y dar acceso a los grupos significativos; no fija regla comprobable.
- [CE 27.5] no formalizado: manda a los poderes públicos garantizar la educación mediante programación general, participación de los sectores afectados y creación de centros; es un mandato organizativo sin dato.
- [CE 27.7] no formalizado: remite a la ley la intervención de profesores, padres y alumnos en el control y gestión de los centros sostenidos con fondos públicos.
- [CE 27.8] no formalizado: manda inspeccionar y homologar el sistema educativo, sin fijar regla comprobable.
- [CE 27.9] no formalizado: manda ayudar a los centros que reúnan los requisitos que la ley establezca; la ayuda y los requisitos quedan a la ley.
- [CE 30.3] no formalizado: sólo habilita al legislador a establecer un servicio civil; no impone ni prohíbe nada comprobable.
- [CE 32.2] no formalizado: manda a la ley regular las formas del matrimonio, la edad y capacidad, los derechos y deberes de los cónyuges y las causas de separación y disolución; no fija contenido.
- [CE 35.2] no formalizado: manda a la ley regular un estatuto de los trabajadores; no fija contenido material.

Simplificaciones:
* El contenido prestacional de los derechos (cuantía de las pensiones, número de centros, salario
  mínimo) no se modela: el catálogo registra el derecho, su titular y su ubicación, y las reglas
  modeladas son las que el texto fija como condición.
* El derecho de asilo, los términos de la ley de huelga y el plazo máximo de la prisión provisional
  dependen de leyes de desarrollo: se dejan como parámetros o campos, y el modelo comprueba sólo lo
  que la Constitución fija.
* «Tutela efectiva» e «indefensión» se reducen a dos condiciones booleanas de un supuesto; el
  capítulo no las define.
* Los derechos de los arts. 18.1, 23.1, 30.1, 33.1 y 38 se formalizan en el catálogo, y no con reglas
  propias, porque el texto enuncia el derecho sin fijar condiciones sobre datos.

Interpretación:
* «Todos» y «toda persona» se leen como titularidad de españoles y extranjeros; el régimen de
  ejercicio de los extranjeros es el del art. 13.1 (`TituloI.Capitulo1`), que este módulo no duplica.
* El art. 14 dice «los españoles son iguales ante la ley»: el catálogo lo registra así, literalmente,
  aunque el principio opere también frente a extranjeros en el ejercicio de los derechos del Título.
* El art. 14 prohíbe la «discriminación»: el modelo la identifica con el trato distinto apoyado en un
  motivo del precepto y no modela la distinción objetivamente justificada, que no es discriminación.
* El art. 20.4 se modela como lista cerrada de motivos de límite; la remisión a «las leyes que lo
  desarrollen» se recoge como uno de esos motivos.
* El art. 21.2 se modela como potestad de prohibición: se prohíbe sólo con razones fundadas de
  alteración del orden público y peligro para personas o bienes, haya habido o no comunicación previa.
  El texto exige la comunicación para las reuniones en lugares de tránsito público, y aquí se recoge
  como requisito del supuesto, no como autorización.
* La enumeración del art. 24.2 se toma como mínimo: el proceso debe reunir todas las garantías que el
  apartado nombra.
* El art. 26 prohíbe los Tribunales de Honor sólo en la Administración civil y en las organizaciones
  profesionales; el modelo no extiende la prohibición al ámbito militar, sobre el que el texto calla.
* El art. 32.1 atribuye el derecho al hombre y a la mujer y no exige que el matrimonio se celebre
  entre personas de distinto sexo; el modelo no lo restringe y sólo modela la igualdad jurídica plena.
* El art. 33.2 «de acuerdo con las leyes» se modela como exigencia de ley para delimitar el contenido
  por la función social.
-/

namespace LeyEspanola.CE.TituloI.Capitulo2

open LeyEspanola

/-! ## Catálogo de derechos y deberes -/

/-- Clase de posición jurídica que el capítulo reconoce. -/
inductive Clase where
  /-- Un derecho. -/
  | derecho
  /-- Un deber. -/
  | deber
  /-- Un derecho y un deber a la vez (arts. 30.1 y 35.1). -/
  | derechoYDeber
  deriving Repr, DecidableEq

/-- Titular de la posición jurídica, tal como lo nombra el precepto. -/
inductive Titular where
  /-- «Todos», «toda persona», «nadie». -/
  | todos
  /-- «Los españoles», «los ciudadanos». -/
  | espanoles
  /-- «Los trabajadores». -/
  | trabajadores
  /-- «Los trabajadores y empresarios» (art. 37.2). -/
  | trabajadoresYEmpresarios
  /-- «Los padres» (art. 27.3). -/
  | padres
  /-- «Las personas físicas y jurídicas» (art. 27.6). -/
  | personasFisicasYJuridicas
  /-- «Las Universidades» (art. 27.10). -/
  | universidades
  deriving Repr, DecidableEq

/-- Una entrada del catálogo: qué derecho o deber, dónde está y de quién es. -/
structure Derecho where
  nombre : String
  articulo : Articulo
  apartado : Option Nat := none
  clase : Clase
  titular : Titular
  deriving Repr, DecidableEq

/-- ¿Está el derecho en la Sección 1.ª del Capítulo segundo (arts. 15-29)? Es el bloque cuya reforma
exige el procedimiento agravado del art. 168.1 (ENLACE: CE art. 168.1, `CE.TituloX`). -/
def Derecho.enSeccionPrimera (d : Derecho) : Bool :=
  d.articulo.enSeccion .i 2 1

/-- ¿Alcanza el derecho a los extranjeros? `none` cuando el titular no es una persona (las
Universidades del art. 27.10). -/
def Derecho.alcanzaExtranjeros (d : Derecho) : Option Bool :=
  match d.titular with
  | .universidades => none
  | .espanoles => some false
  | _ => some true

/-! ## Art. 14. Igualdad ante la ley -/

/-- [CE 14] Motivos por los que el precepto prohíbe que prevalezca discriminación. La última entrada
recoge la cláusula abierta («cualquier otra condición o circunstancia personal o social»). -/
inductive Motivo where
  | nacimiento
  | raza
  | sexo
  | religion
  | opinion
  | otraCondicion
  /-- Criterio que no atiende a ninguna condición personal o social, p. ej. un requisito técnico. -/
  | criterioObjetivo
  deriving Repr, DecidableEq

/-- [CE 14] Un trato jurídico distinto es conforme con el art. 14 si no se apoya en ninguno de los
motivos prohibidos. -/
def Motivo.admiteTratoDistinto : Motivo → Prop
  | .criterioObjetivo => True
  | _ => False

instance : DecidablePred Motivo.admiteTratoDistinto := fun m => by
  cases m <;> simp only [Motivo.admiteTratoDistinto] <;> infer_instance

example : Motivo.admiteTratoDistinto .criterioObjetivo := by decide
example : ¬ Motivo.admiteTratoDistinto .sexo := by decide
example : ¬ Motivo.admiteTratoDistinto .religion := by decide
example : ¬ Motivo.admiteTratoDistinto .otraCondicion := by decide

/-- Ninguno de los motivos que el art. 14 enumera admite un trato distinto. -/
theorem motivos_prohibidos (m : Motivo) (h : m ≠ .criterioObjetivo) :
    ¬ m.admiteTratoDistinto := by
  cases m <;> simp_all [Motivo.admiteTratoDistinto]

/-- [CE 14] Igualdad ante la ley. -/
def igualdad : Derecho :=
  { nombre := "Igualdad ante la ley", articulo := 14, clase := .derecho, titular := .espanoles }

/-- El art. 14 está en el Capítulo segundo pero fuera de su Sección 1.ª: reformarlo no exige el
procedimiento agravado del art. 168.1 (ENLACE: `CE.TituloX`). -/
theorem art14_fuera_de_la_seccion_primera : Articulo.enSeccion 14 .i 2 1 = false := by decide

/-! ## Art. 15. Vida e integridad -/

/-- [CE 15] Pena de muerte: el precepto la abole salvo lo que puedan disponer las leyes penales
militares para tiempos de guerra. -/
structure PenaDeMuerte where
  /-- La impone una ley penal militar. -/
  leyPenalMilitar : Bool
  /-- Se aplica en tiempo de guerra. -/
  tiempoDeGuerra : Bool
  deriving Repr, DecidableEq

/-- [CE 15] La única pena de muerte admisible: la que prevé una ley penal militar para tiempo de
guerra. -/
def PenaDeMuerte.admisible (p : PenaDeMuerte) : Prop :=
  p.leyPenalMilitar = true ∧ p.tiempoDeGuerra = true

instance (p : PenaDeMuerte) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PenaDeMuerte.admisible ⟨true, true⟩ := by decide
example : ¬ PenaDeMuerte.admisible ⟨false, true⟩ := by decide
example : ¬ PenaDeMuerte.admisible ⟨true, false⟩ := by decide
example : ¬ PenaDeMuerte.admisible ⟨false, false⟩ := by decide

/-- La pena de muerte queda abolida fuera de la ley penal militar, aunque haya guerra. -/
theorem pena_de_muerte_abolida (p : PenaDeMuerte) (h : p.leyPenalMilitar = false) :
    ¬ p.admisible := by
  simp [PenaDeMuerte.admisible, h]

/-- La pena de muerte militar queda abolida en tiempo de paz. -/
theorem pena_de_muerte_militar_en_paz (p : PenaDeMuerte) (h : p.tiempoDeGuerra = false) :
    ¬ p.admisible := by
  simp [PenaDeMuerte.admisible, h]

/-- [CE 15] Trato infligido a una persona. -/
structure Trato where
  /-- Es tortura. -/
  tortura : Bool
  /-- Es pena o trato inhumano o degradante. -/
  inhumanoODegradante : Bool
  deriving Repr, DecidableEq

/-- [CE 15] La prohibición de la tortura y de las penas o tratos inhumanos o degradantes es absoluta:
«en ningún caso». -/
def Trato.admisible (t : Trato) : Prop :=
  t.tortura = false ∧ t.inhumanoODegradante = false

instance (t : Trato) : Decidable t.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Trato.admisible ⟨false, false⟩ := by decide
example : ¬ Trato.admisible ⟨true, false⟩ := by decide
example : ¬ Trato.admisible ⟨false, true⟩ := by decide

/-- La tortura no admite excepción ni ponderación: no hay supuesto en que sea admisible. -/
theorem tortura_nunca_admisible (t : Trato) (h : t.tortura = true) : ¬ t.admisible := by
  simp [Trato.admisible, h]

/-- [CE 15] Derecho a la vida y a la integridad física y moral. -/
def vidaEIntegridad : Derecho :=
  { nombre := "Vida e integridad física y moral", articulo := 15, clase := .derecho, titular := .todos }

/-! ## Art. 16. Libertad ideológica, religiosa y de culto -/

/-- [CE 16.1] Limitación de las manifestaciones de la libertad ideológica, religiosa y de culto: sólo
la que sea necesaria para el mantenimiento del orden público protegido por la ley. -/
structure LimitacionDeCreencias where
  /-- La prevé una ley. -/
  previstaEnLey : Bool
  /-- Su fin es el mantenimiento del orden público. -/
  finOrdenPublico : Bool
  /-- Es la necesaria para ese mantenimiento. -/
  necesaria : Bool
  deriving Repr, DecidableEq

/-- [CE 16.1] La limitación ha de estar prevista por la ley, perseguir el orden público y ser la
necesaria para mantenerlo. -/
def LimitacionDeCreencias.admisible (l : LimitacionDeCreencias) : Prop :=
  l.previstaEnLey = true ∧ l.finOrdenPublico = true ∧ l.necesaria = true

instance (l : LimitacionDeCreencias) : Decidable l.admisible := by
  unfold LimitacionDeCreencias.admisible; infer_instance

example : LimitacionDeCreencias.admisible ⟨true, true, true⟩ := by decide
example : ¬ LimitacionDeCreencias.admisible ⟨true, true, false⟩ := by decide
example : ¬ LimitacionDeCreencias.admisible ⟨true, false, true⟩ := by decide
example : ¬ LimitacionDeCreencias.admisible ⟨false, true, true⟩ := by decide

/-- Ninguna limitación de las creencias que no persiga el orden público está amparada por el
art. 16.1. -/
theorem sin_orden_publico_no_hay_limite (l : LimitacionDeCreencias)
    (h : l.finOrdenPublico = false) : ¬ l.admisible := by
  simp [LimitacionDeCreencias.admisible, h]

/-- Una limitación legal y dirigida al orden público que no sea la necesaria tampoco está amparada:
el precepto no admite «más limitación» que la necesaria. -/
theorem limite_no_necesario (l : LimitacionDeCreencias) (h : l.necesaria = false) :
    ¬ l.admisible := by
  simp [LimitacionDeCreencias.admisible, h]

/-- [CE 16.2] Materias sobre las que nadie puede ser obligado a declarar. -/
inductive TemaDeDeclaracion where
  | ideologia
  | religion
  | creencias
  /-- Cualquier otro hecho. -/
  | otrosHechos
  deriving Repr, DecidableEq

/-- [CE 16.2] Nadie podrá ser obligado a declarar sobre su ideología, religión o creencias. -/
def TemaDeDeclaracion.puedeObligarse : TemaDeDeclaracion → Prop
  | .ideologia | .religion | .creencias => False
  | .otrosHechos => True

instance : DecidablePred TemaDeDeclaracion.puedeObligarse := fun t => by
  cases t <;> simp only [TemaDeDeclaracion.puedeObligarse] <;> infer_instance

example : ¬ TemaDeDeclaracion.puedeObligarse .ideologia := by decide
example : ¬ TemaDeDeclaracion.puedeObligarse .religion := by decide
example : ¬ TemaDeDeclaracion.puedeObligarse .creencias := by decide
example : TemaDeDeclaracion.puedeObligarse .otrosHechos := by decide

/-- Las tres materias del art. 16.2 son indisponibles: sobre ninguna de ellas cabe obligar a
declarar. -/
theorem nadie_obligado_a_declarar_creencias (t : TemaDeDeclaracion)
    (h : t ≠ .otrosHechos) : ¬ t.puedeObligarse := by
  cases t <;> simp_all [TemaDeDeclaracion.puedeObligarse]

/-- [CE 16.3] Carácter estatal de una confesión: el precepto lo prohíbe. -/
def CaracterEstatalAdmisible (estatal : Bool) : Prop := estatal = false

instance (e : Bool) : Decidable (CaracterEstatalAdmisible e) :=
  inferInstanceAs (Decidable (_ = _))

example : CaracterEstatalAdmisible false := by decide
example : ¬ CaracterEstatalAdmisible true := by decide

/-- Ninguna confesión puede tener carácter estatal. -/
theorem ninguna_confesion_estatal (e : Bool) (h : CaracterEstatalAdmisible e) : e = false := h

/-- [CE 16.1] Libertad ideológica, religiosa y de culto. -/
def libertadIdeologica : Derecho :=
  { nombre := "Libertad ideológica, religiosa y de culto", articulo := 16, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 16.2] Derecho a no declarar sobre la propia ideología, religión o creencias. -/
def noDeclararSobreCreencias : Derecho :=
  { nombre := "No declarar sobre ideología, religión o creencias", articulo := 16, apartado := some 2,
    clase := .derecho, titular := .todos }

/-! ## Art. 17. Libertad y seguridad -/

/-- [CE 17.1] Privación de libertad: sólo en los casos y en la forma previstos en la ley y con
observancia de lo establecido en el artículo. -/
structure PrivacionDeLibertad where
  /-- La ley prevé el caso y la forma. -/
  previstaEnLey : Bool
  /-- Se observa lo establecido en el art. 17. -/
  conformeAlArticulo : Bool
  deriving Repr, DecidableEq

/-- [CE 17.1] -/
def PrivacionDeLibertad.admisible (p : PrivacionDeLibertad) : Prop :=
  p.previstaEnLey = true ∧ p.conformeAlArticulo = true

instance (p : PrivacionDeLibertad) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PrivacionDeLibertad.admisible ⟨true, true⟩ := by decide
example : ¬ PrivacionDeLibertad.admisible ⟨false, true⟩ := by decide
example : ¬ PrivacionDeLibertad.admisible ⟨true, false⟩ := by decide

/-- Sin previsión legal no hay privación de libertad constitucional, ni siquiera si se observan los
demás requisitos. -/
theorem privacion_sin_ley (p : PrivacionDeLibertad) (h : p.previstaEnLey = false) :
    ¬ p.admisible := by
  simp [PrivacionDeLibertad.admisible, h]

/-- [CE 17.2] Situación en que queda el detenido al vencer el plazo. -/
inductive SituacionDelDetenido where
  | enLibertad
  | aDisposicionDeLaAutoridadJudicial
  /-- Sigue retenido sin libertad ni decisión judicial. -/
  | retenido
  deriving Repr, DecidableEq

/-- [CE 17.2] Detención preventiva: duración y situación al final. -/
structure Detencion where
  horas : Nat
  situacion : SituacionDelDetenido
  deriving Repr, DecidableEq

/-- [CE 17.2] La detención preventiva no puede durar más de setenta y dos horas, y al final el
detenido debe quedar en libertad o a disposición de la autoridad judicial. -/
def Detencion.conforme (d : Detencion) : Prop :=
  d.horas ≤ 72 ∧ d.situacion ≠ .retenido

instance (d : Detencion) : Decidable d.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Detencion.conforme ⟨72, .aDisposicionDeLaAutoridadJudicial⟩ := by decide
example : Detencion.conforme ⟨72, .enLibertad⟩ := by decide
example : Detencion.conforme ⟨5, .enLibertad⟩ := by decide
example : ¬ Detencion.conforme ⟨73, .aDisposicionDeLaAutoridadJudicial⟩ := by decide
example : ¬ Detencion.conforme ⟨5, .retenido⟩ := by decide

/-- Una detención que pasa de setenta y dos horas es contraria al art. 17.2, aunque el detenido acabe
a disposición del juez. -/
theorem detencion_mas_de_setenta_y_dos_horas (d : Detencion) (h : 72 < d.horas) :
    ¬ d.conforme := by
  intro hd
  simp only [Detencion.conforme] at hd
  omega

/-- Una detención que termina sin libertad ni juez es contraria al art. 17.2, aunque dure minutos. -/
theorem detencion_sin_salida (d : Detencion) (h : d.situacion = .retenido) : ¬ d.conforme := by
  intro hd
  exact hd.2 h

/-- [CE 17.3] Información que debe recibir el detenido: inmediata y comprensible, sobre sus derechos
y sobre las razones de la detención. Queda fuera el resto del apartado —la asistencia de abogado en las
diligencias policiales y judiciales y la prohibición de obligar al detenido a declarar—, que el
precepto garantiza sin fijar condiciones sobre datos. -/
structure InformacionAlDetenido where
  inmediata : Bool
  comprensible : Bool
  sobreSusDerechos : Bool
  sobreLasRazonesDeLaDetencion : Bool
  deriving Repr, DecidableEq

/-- [CE 17.3] -/
def InformacionAlDetenido.completa (i : InformacionAlDetenido) : Prop :=
  i.inmediata = true ∧ i.comprensible = true ∧ i.sobreSusDerechos = true ∧
  i.sobreLasRazonesDeLaDetencion = true

instance (i : InformacionAlDetenido) : Decidable i.completa := by
  unfold InformacionAlDetenido.completa; infer_instance

example : InformacionAlDetenido.completa ⟨true, true, true, true⟩ := by decide
example : ¬ InformacionAlDetenido.completa ⟨true, true, true, false⟩ := by decide
example : ¬ InformacionAlDetenido.completa ⟨true, false, true, true⟩ := by decide
example : ¬ InformacionAlDetenido.completa ⟨false, true, true, true⟩ := by decide

/-- Informar de los derechos pero no de las razones de la detención no cumple el art. 17.3. -/
theorem informar_sin_razones (i : InformacionAlDetenido)
    (h : i.sobreLasRazonesDeLaDetencion = false) : ¬ i.completa := by
  intro hi
  unfold InformacionAlDetenido.completa at hi
  rw [h] at hi
  exact absurd hi.2.2.2 (by decide)

/-- [CE 17.4] La Constitución no fija el plazo máximo de la prisión provisional: manda que lo
determine la ley. El modelo lo recibe como parámetro y comprueba que una prisión provisional que lo
exceda es contraria al precepto. Queda fuera el procedimiento de «habeas corpus», que el apartado manda
regular por ley: el modelo no lo convierte en dato. -/
def prisionProvisionalConforme (plazoMaximoEnDias : Nat) (diasEnPrision : Nat) : Prop :=
  diasEnPrision ≤ plazoMaximoEnDias

instance (p d : Nat) : Decidable (prisionProvisionalConforme p d) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Con un plazo legal de dos años (730 días). -/
example : prisionProvisionalConforme 730 365 := by decide
example : prisionProvisionalConforme 730 730 := by decide
example : ¬ prisionProvisionalConforme 730 731 := by decide

/-- El plazo lo pone la ley, no la Constitución: cualquier límite legal sirve, pero fijado el límite,
lo que lo exceda es inconstitucional. -/
theorem plazo_de_prision_provisional {plazo dias : Nat} (h : plazo < dias) :
    ¬ prisionProvisionalConforme plazo dias := by
  intro hp
  unfold prisionProvisionalConforme at hp
  omega

/-- [CE 17.1] Derecho a la libertad y a la seguridad. -/
def libertadYSeguridad : Derecho :=
  { nombre := "Libertad y seguridad", articulo := 17, apartado := some 1, clase := .derecho,
    titular := .todos }

/-! ## Art. 18. Honor, intimidad, domicilio y comunicaciones -/

/-- [CE 18.1] Derecho al honor, a la intimidad personal y familiar y a la propia imagen. -/
def honorIntimidadEImagen : Derecho :=
  { nombre := "Honor, intimidad personal y familiar y propia imagen", articulo := 18, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 18.2] Títulos con los que se pretende entrar o registrar un domicilio. La última entrada
recoge cualquier otro título, como una orden administrativa. -/
inductive TituloDeEntrada where
  | consentimientoDelTitular
  | resolucionJudicial
  | flagranteDelito
  | otroTitulo
  deriving Repr, DecidableEq

/-- [CE 18.2] El domicilio es inviolable: la entrada o registro sólo cabe por estos tres títulos. -/
def TituloDeEntrada.admiteEntrada : TituloDeEntrada → Prop
  | .consentimientoDelTitular | .resolucionJudicial | .flagranteDelito => True
  | .otroTitulo => False

instance : DecidablePred TituloDeEntrada.admiteEntrada := fun t => by
  cases t <;> simp only [TituloDeEntrada.admiteEntrada] <;> infer_instance

example : TituloDeEntrada.admiteEntrada .consentimientoDelTitular := by decide
example : TituloDeEntrada.admiteEntrada .resolucionJudicial := by decide
example : TituloDeEntrada.admiteEntrada .flagranteDelito := by decide
example : ¬ TituloDeEntrada.admiteEntrada .otroTitulo := by decide

/-- La lista del art. 18.2 es cerrada: sin consentimiento, sin juez y sin flagrante delito no se entra
en un domicilio. -/
theorem entrada_sin_titulo_prohibida (t : TituloDeEntrada) (h : t = .otroTitulo) :
    ¬ t.admiteEntrada := by
  rw [h]; decide

/-- [CE 18.2] Inviolabilidad del domicilio. -/
def inviolabilidadDelDomicilio : Derecho :=
  { nombre := "Inviolabilidad del domicilio", articulo := 18, apartado := some 2, clase := .derecho,
    titular := .todos }

/-- [CE 18.3] Título con el que se pretende interceptar una comunicación. -/
inductive TituloDeIntervencion where
  | resolucionJudicial
  /-- Flagrante delito, que el apartado 2 sí admite para entrar en el domicilio. -/
  | flagranteDelito
  /-- Orden de la policía. -/
  | ordenPolicial
  /-- Orden de una autoridad administrativa. -/
  | ordenAdministrativa
  deriving Repr, DecidableEq

/-- [CE 18.3] El secreto de las comunicaciones sólo cede ante resolución judicial: no hay aquí la
excepción de flagrante delito que el apartado 2 admite para el domicilio. -/
def TituloDeIntervencion.admiteIntervencion : TituloDeIntervencion → Prop
  | .resolucionJudicial => True
  | .flagranteDelito | .ordenPolicial | .ordenAdministrativa => False

instance : DecidablePred TituloDeIntervencion.admiteIntervencion := fun t => by
  cases t <;> simp only [TituloDeIntervencion.admiteIntervencion] <;> infer_instance

example : TituloDeIntervencion.admiteIntervencion .resolucionJudicial := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .flagranteDelito := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .ordenPolicial := by decide
example : ¬ TituloDeIntervencion.admiteIntervencion .ordenAdministrativa := by decide

/-- La orden policial no basta para intervenir comunicaciones: hace falta el juez. -/
theorem intervencion_requiere_juez (t : TituloDeIntervencion) (h : t ≠ .resolucionJudicial) :
    ¬ t.admiteIntervencion := by
  cases t <;> simp_all [TituloDeIntervencion.admiteIntervencion]

/-- El domicilio y las comunicaciones no tienen las mismas excepciones: el flagrante delito abre el
domicilio (art. 18.2), pero no la intervención de comunicaciones (art. 18.3). -/
theorem flagrante_delito_no_basta_para_intervenir :
    ¬ TituloDeIntervencion.admiteIntervencion .flagranteDelito := by decide

/-- [CE 18.3] Secreto de las comunicaciones. -/
def secretoDeLasComunicaciones : Derecho :=
  { nombre := "Secreto de las comunicaciones", articulo := 18, apartado := some 3, clase := .derecho,
    titular := .todos }

/-! ## Art. 19. Residencia, circulación y salida -/

/-- [CE 19] Limitación de la libertad de entrar y salir de España. El segundo párrafo la remite a la
ley pero le prohíbe un motivo: los políticos o ideológicos. -/
structure LimitacionDeSalida where
  previstaEnLey : Bool
  porMotivoPoliticoOIdeologico : Bool
  deriving Repr, DecidableEq

/-- [CE 19] -/
def LimitacionDeSalida.admisible (l : LimitacionDeSalida) : Prop :=
  l.previstaEnLey = true ∧ l.porMotivoPoliticoOIdeologico = false

instance (l : LimitacionDeSalida) : Decidable l.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : LimitacionDeSalida.admisible ⟨true, false⟩ := by decide
example : ¬ LimitacionDeSalida.admisible ⟨true, true⟩ := by decide
example : ¬ LimitacionDeSalida.admisible ⟨false, false⟩ := by decide

/-- El art. 19 prohíbe expresamente limitar la salida por motivos políticos o ideológicos. -/
theorem salida_no_limitable_por_ideas (l : LimitacionDeSalida)
    (h : l.porMotivoPoliticoOIdeologico = true) : ¬ l.admisible := by
  simp [LimitacionDeSalida.admisible, h]

/-- [CE 19] Derecho a elegir residencia y circular por el territorio nacional. -/
def residenciaYCirculacion : Derecho :=
  { nombre := "Residencia y circulación por el territorio nacional", articulo := 19, clase := .derecho,
    titular := .espanoles }

/-! ## Art. 20. Libertades de expresión e información -/

/-- [CE 20.1] Libertad de expresar y difundir pensamientos, ideas y opiniones. -/
def libertadDeExpresion : Derecho :=
  { nombre := "Expresión y difusión de pensamientos, ideas y opiniones", articulo := 20, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 20.1] Producción y creación literaria, artística, científica y técnica. -/
def libertadDeCreacion : Derecho :=
  { nombre := "Producción y creación literaria, artística, científica y técnica", articulo := 20,
    apartado := some 1, clase := .derecho, titular := .todos }

/-- [CE 20.1] Libertad de cátedra. -/
def libertadDeCatedra : Derecho :=
  { nombre := "Libertad de cátedra", articulo := 20, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 20.1] Comunicar y recibir libremente información veraz. Queda fuera el mandato del mismo
apartado de regular la cláusula de conciencia y el secreto profesional en el ejercicio de estas
libertades. -/
def libertadDeInformacion : Derecho :=
  { nombre := "Comunicar y recibir libremente información veraz", articulo := 20, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 20.2] El ejercicio de las libertades del art. 20 no puede restringirse mediante censura
previa. -/
def AdmiteCensuraPrevia (censuraPrevia : Bool) : Prop := censuraPrevia = false

instance (c : Bool) : Decidable (AdmiteCensuraPrevia c) :=
  inferInstanceAs (Decidable (_ = _))

example : AdmiteCensuraPrevia false := by decide
example : ¬ AdmiteCensuraPrevia true := by decide

/-- No hay censura previa constitucional: cualquier régimen de censura previa contradice el art.
20.2. -/
theorem censura_previa_prohibida (c : Bool) (h : AdmiteCensuraPrevia c) : c = false := h

/-- [CE 20.4] Motivos que pueden limitar las libertades del art. 20. -/
inductive MotivoDeLimite where
  /-- El respeto a los derechos reconocidos en el Título I. -/
  | derechosDelTituloI
  /-- Los preceptos de las leyes que desarrollan el Título. -/
  | leyesDeDesarrollo
  | honor
  | intimidad
  | propiaImagen
  | proteccionDeLaJuventudYDeLaInfancia
  /-- Cualquier otro motivo, como la conveniencia política. -/
  | otroMotivo
  deriving Repr, DecidableEq

/-- [CE 20.4] Los límites del precepto son tasados: se enumeran los que la Constitución admite. -/
def MotivoDeLimite.admiteLimite : MotivoDeLimite → Prop
  | .otroMotivo => False
  | _ => True

instance : DecidablePred MotivoDeLimite.admiteLimite := fun m => by
  cases m <;> simp only [MotivoDeLimite.admiteLimite] <;> infer_instance

example : MotivoDeLimite.admiteLimite .honor := by decide
example : MotivoDeLimite.admiteLimite .leyesDeDesarrollo := by decide
example : ¬ MotivoDeLimite.admiteLimite .otroMotivo := by decide

/-- Un límite a la libertad de expresión que no sea alguno de los del art. 20.4 no está amparado por
la Constitución. -/
theorem limite_tasado (m : MotivoDeLimite) (h : m ≠ .otroMotivo) : m.admiteLimite := by
  cases m <;> simp_all [MotivoDeLimite.admiteLimite]

/-- [CE 20.5] Título con el que se acuerda el secuestro de publicaciones, grabaciones y otros medios
de información. -/
inductive TituloDeSecuestro where
  | resolucionJudicial
  /-- Acuerdo de la autoridad gubernativa. -/
  | autoridadGubernativa
  /-- Orden de la Administración. -/
  | ordenAdministrativa
  deriving Repr, DecidableEq

/-- [CE 20.5] Sólo la resolución judicial permite el secuestro. -/
def TituloDeSecuestro.admiteSecuestro : TituloDeSecuestro → Prop
  | .resolucionJudicial => True
  | .autoridadGubernativa | .ordenAdministrativa => False

instance : DecidablePred TituloDeSecuestro.admiteSecuestro := fun t => by
  cases t <;> simp only [TituloDeSecuestro.admiteSecuestro] <;> infer_instance

example : TituloDeSecuestro.admiteSecuestro .resolucionJudicial := by decide
example : ¬ TituloDeSecuestro.admiteSecuestro .autoridadGubernativa := by decide
example : ¬ TituloDeSecuestro.admiteSecuestro .ordenAdministrativa := by decide

/-- El gobierno no puede secuestrar publicaciones: el art. 20.5 exige juez. -/
theorem secuestro_requiere_juez (t : TituloDeSecuestro) (h : t ≠ .resolucionJudicial) :
    ¬ t.admiteSecuestro := by
  cases t <;> simp_all [TituloDeSecuestro.admiteSecuestro]

/-! ## Art. 21. Reunión y manifestación -/

/-- [CE 21.1] Reunión: pacífica y sin armas. -/
structure Reunion where
  pacifica : Bool
  conArmas : Bool
  deriving Repr, DecidableEq

/-- [CE 21.1] El derecho de reunión protege la reunión pacífica y sin armas. -/
def Reunion.protegida (r : Reunion) : Prop := r.pacifica = true ∧ r.conArmas = false

instance (r : Reunion) : Decidable r.protegida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 21.1] El ejercicio de este derecho no necesita autorización previa. -/
def requiereAutorizacionPrevia : Bool := false

theorem reunion_sin_autorizacion_previa : requiereAutorizacionPrevia = false := rfl

example : Reunion.protegida ⟨true, false⟩ := by decide
example : ¬ Reunion.protegida ⟨true, true⟩ := by decide
example : ¬ Reunion.protegida ⟨false, false⟩ := by decide

/-- Una reunión con armas no está protegida por el art. 21.1, sea pacífica o no. -/
theorem reunion_con_armas (r : Reunion) (h : r.conArmas = true) : ¬ r.protegida := by
  simp [Reunion.protegida, h]

/-- [CE 21.2] Reunión en lugar de tránsito público o manifestación: comunicación previa y razones que
permiten prohibirla. -/
structure Manifestacion where
  enLugarDeTransitoPublico : Bool
  comunicacionPrevia : Bool
  razonesFundadasDeAlteracionDelOrdenPublico : Bool
  peligroParaPersonasOBienes : Bool
  deriving Repr, DecidableEq

/-- [CE 21.2] La autoridad sólo puede prohibirla cuando existan razones fundadas de alteración del
orden público, con peligro para personas o bienes. -/
def Manifestacion.puedeProhibirse (m : Manifestacion) : Prop :=
  m.razonesFundadasDeAlteracionDelOrdenPublico = true ∧ m.peligroParaPersonasOBienes = true

instance (m : Manifestacion) : Decidable m.puedeProhibirse :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 21.2] Las reuniones en lugares de tránsito público y las manifestaciones exigen comunicación
previa a la autoridad. -/
def Manifestacion.exigeComunicacionPrevia (m : Manifestacion) : Prop :=
  m.enLugarDeTransitoPublico = true

instance (m : Manifestacion) : Decidable m.exigeComunicacionPrevia :=
  inferInstanceAs (Decidable (_ = _))

example : Manifestacion.puedeProhibirse ⟨true, true, true, true⟩ := by decide
example : ¬ Manifestacion.puedeProhibirse ⟨true, true, true, false⟩ := by decide
example : ¬ Manifestacion.puedeProhibirse ⟨true, false, false, false⟩ := by decide

/-- Con alteración del orden público pero sin peligro para personas o bienes no cabe prohibir la
manifestación (art. 21.2). -/
theorem sin_peligro_no_hay_prohibicion (m : Manifestacion)
    (h : m.peligroParaPersonasOBienes = false) : ¬ m.puedeProhibirse := by
  simp [Manifestacion.puedeProhibirse, h]

/-- La comunicación previa no es una autorización: prohibir exige las dos razones del art. 21.2, tanto
si hubo comunicación como si no. -/
example : ¬ (Manifestacion.mk true false true false).puedeProhibirse := by decide
example : ¬ (Manifestacion.mk true true false true).puedeProhibirse := by decide

/-- [CE 21.1] Derecho de reunión pacífica y sin armas. -/
def derechoDeReunion : Derecho :=
  { nombre := "Reunión pacífica y sin armas", articulo := 21, apartado := some 1, clase := .derecho,
    titular := .todos }

/-! ## Art. 22. Asociación -/

/-- [CE 22.2] [CE 22.5] Circunstancias que hacen ilícita una asociación. -/
structure Asociacion where
  /-- Persigue fines tipificados como delito. -/
  finesDelictivos : Bool
  /-- Utiliza medios tipificados como delito. -/
  mediosDelictivos : Bool
  /-- Es secreta. -/
  secreta : Bool
  /-- Es de carácter paramilitar. -/
  paramilitar : Bool
  deriving Repr, DecidableEq

/-- [CE 22.2] Son ilegales las asociaciones que persigan fines o utilicen medios tipificados como
delito. -/
def Asociacion.ilicitaPorFinesOMedios (a : Asociacion) : Prop :=
  a.finesDelictivos = true ∨ a.mediosDelictivos = true

instance (a : Asociacion) : Decidable a.ilicitaPorFinesOMedios :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 22.5] Se prohíben las asociaciones secretas y las de carácter paramilitar. -/
def Asociacion.prohibidaPorSuCaracter (a : Asociacion) : Prop :=
  a.secreta = true ∨ a.paramilitar = true

instance (a : Asociacion) : Decidable a.prohibidaPorSuCaracter :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 22.2] [CE 22.5] Una asociación es ilícita por cualquiera de las cuatro razones del artículo:
fines delictivos, medios delictivos, secreta o paramilitar. -/
def Asociacion.ilicita (a : Asociacion) : Prop :=
  a.ilicitaPorFinesOMedios ∨ a.prohibidaPorSuCaracter

instance (a : Asociacion) : Decidable a.ilicita :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ¬ Asociacion.ilicita ⟨false, false, false, false⟩ := by decide
example : Asociacion.ilicita ⟨true, false, false, false⟩ := by decide
example : Asociacion.ilicita ⟨false, true, false, false⟩ := by decide
example : Asociacion.ilicita ⟨false, false, true, false⟩ := by decide
example : Asociacion.ilicita ⟨false, false, false, true⟩ := by decide

/-- Perseguir fines tipificados como delito basta para que la asociación sea ilegal (art. 22.2). -/
theorem fines_delictivos_ilegal (a : Asociacion) (h : a.finesDelictivos = true) : a.ilicita :=
  Or.inl (Or.inl h)

/-- El carácter paramilitar basta para que la asociación esté prohibida (art. 22.5). -/
theorem paramilitar_prohibida (a : Asociacion) (h : a.paramilitar = true) : a.ilicita :=
  Or.inr (Or.inr h)

/-- [CE 22.3] Efecto que se atribuye a la inscripción en el registro de asociaciones. -/
inductive EfectoDeLaInscripcion where
  /-- Publicidad. -/
  | publicidad
  /-- Constituir la personalidad jurídica. -/
  | constitutivo
  /-- Condicionar la licitud de la asociación (autorización previa). -/
  | autorizacion
  deriving Repr, DecidableEq

/-- [CE 22.3] Las asociaciones se inscriben «a los solos efectos de publicidad»: la inscripción no
puede ser constitutiva ni autorizatoria. -/
def EfectoDeLaInscripcion.conforme : EfectoDeLaInscripcion → Prop
  | .publicidad => True
  | .constitutivo | .autorizacion => False

instance : DecidablePred EfectoDeLaInscripcion.conforme := fun e => by
  cases e <;> simp only [EfectoDeLaInscripcion.conforme] <;> infer_instance

example : EfectoDeLaInscripcion.conforme .publicidad := by decide
example : ¬ EfectoDeLaInscripcion.conforme .constitutivo := by decide
example : ¬ EfectoDeLaInscripcion.conforme .autorizacion := by decide

/-- Una ley que haga depender la existencia de la asociación de la inscripción contradice el art.
22.3. -/
theorem inscripcion_solo_publicidad (e : EfectoDeLaInscripcion) (h : e ≠ .publicidad) :
    ¬ e.conforme := by
  cases e <;> simp_all [EfectoDeLaInscripcion.conforme]

/-- [CE 22.4] Autoridad que disuelve o suspende una asociación. -/
inductive AutoridadDeDisolucion where
  /-- Juez, con resolución motivada. -/
  | juezConResolucionMotivada
  /-- La Administración. -/
  | administracion
  /-- La autoridad gubernativa. -/
  | autoridadGubernativa
  deriving Repr, DecidableEq

/-- [CE 22.4] Las asociaciones sólo pueden ser disueltas o suspendidas en virtud de resolución
judicial motivada. -/
def AutoridadDeDisolucion.puedeDisolver : AutoridadDeDisolucion → Prop
  | .juezConResolucionMotivada => True
  | .administracion | .autoridadGubernativa => False

instance : DecidablePred AutoridadDeDisolucion.puedeDisolver := fun a => by
  cases a <;> simp only [AutoridadDeDisolucion.puedeDisolver] <;> infer_instance

example : AutoridadDeDisolucion.puedeDisolver .juezConResolucionMotivada := by decide
example : ¬ AutoridadDeDisolucion.puedeDisolver .administracion := by decide
example : ¬ AutoridadDeDisolucion.puedeDisolver .autoridadGubernativa := by decide

/-- La Administración no puede disolver una asociación (art. 22.4). -/
theorem disolucion_solo_por_juez (a : AutoridadDeDisolucion) (h : a ≠ .juezConResolucionMotivada) :
    ¬ a.puedeDisolver := by
  cases a <;> simp_all [AutoridadDeDisolucion.puedeDisolver]

/-- [CE 22.1] Derecho de asociación. -/
def derechoDeAsociacion : Derecho :=
  { nombre := "Asociación", articulo := 22, apartado := some 1, clase := .derecho, titular := .todos }

/-! ## Art. 23. Participación en los asuntos públicos -/

/-- [CE 23.1] Elección de los representantes: libres, periódicas y por sufragio universal. -/
structure EleccionDeRepresentantes where
  libre : Bool
  periodica : Bool
  sufragioUniversal : Bool
  deriving Repr, DecidableEq

/-- [CE 23.1] Los representantes tienen que ser libremente elegidos en elecciones periódicas por
sufragio universal. -/
def EleccionDeRepresentantes.conforme (e : EleccionDeRepresentantes) : Prop :=
  e.libre = true ∧ e.periodica = true ∧ e.sufragioUniversal = true

instance (e : EleccionDeRepresentantes) : Decidable e.conforme := by
  unfold EleccionDeRepresentantes.conforme; infer_instance

example : EleccionDeRepresentantes.conforme ⟨true, true, true⟩ := by decide
example : ¬ EleccionDeRepresentantes.conforme ⟨true, true, false⟩ := by decide
example : ¬ EleccionDeRepresentantes.conforme ⟨true, false, true⟩ := by decide

/-- Un sufragio censitario no es «sufragio universal»: contradice el art. 23.1. -/
theorem sufragio_censitario (e : EleccionDeRepresentantes) (h : e.sufragioUniversal = false) :
    ¬ e.conforme := by
  intro he
  unfold EleccionDeRepresentantes.conforme at he
  rw [h] at he
  exact absurd he.2.2 (by decide)

/-- [CE 23.2] Acceso a funciones y cargos públicos: en condiciones de igualdad y con los requisitos
que señalen las leyes. -/
structure AccesoAFuncionesPublicas where
  enCondicionesDeIgualdad : Bool
  requisitosSenaladosPorLey : Bool
  deriving Repr, DecidableEq

/-- [CE 23.2] -/
def AccesoAFuncionesPublicas.conforme (a : AccesoAFuncionesPublicas) : Prop :=
  a.enCondicionesDeIgualdad = true ∧ a.requisitosSenaladosPorLey = true

instance (a : AccesoAFuncionesPublicas) : Decidable a.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : AccesoAFuncionesPublicas.conforme ⟨true, true⟩ := by decide
example : ¬ AccesoAFuncionesPublicas.conforme ⟨false, true⟩ := by decide
example : ¬ AccesoAFuncionesPublicas.conforme ⟨true, false⟩ := by decide

/-- Un requisito de acceso a cargos públicos que no venga de la ley incumple el art. 23.2. -/
theorem requisito_sin_ley (a : AccesoAFuncionesPublicas) (h : a.requisitosSenaladosPorLey = false) :
    ¬ a.conforme := by
  simp [AccesoAFuncionesPublicas.conforme, h]

/-- [CE 23.1] Derecho a participar en los asuntos públicos. El art. 13.2 reserva este derecho a los
españoles salvo el sufragio municipal (ENLACE: CE art. 13.2, `TituloI.Capitulo1`). -/
def participacionEnAsuntosPublicos : Derecho :=
  { nombre := "Participación en los asuntos públicos", articulo := 23, apartado := some 1,
    clase := .derecho, titular := .espanoles }

/-- [CE 23.2] Derecho a acceder en condiciones de igualdad a funciones y cargos públicos. -/
def accesoAFuncionesYcargosPublicos : Derecho :=
  { nombre := "Acceso a funciones y cargos públicos", articulo := 23, apartado := some 2,
    clase := .derecho, titular := .espanoles }

/-! ## Art. 24. Tutela judicial -/

/-- [CE 24.1] Supuesto de tutela judicial: acceso a los jueces y tribunales y ausencia de
indefensión. -/
structure TutelaJudicial where
  accesoAJuecesYTribunales : Bool
  indefension : Bool
  deriving Repr, DecidableEq

/-- [CE 24.1] La tutela es efectiva si hay acceso a los jueces y tribunales y no se produce
indefensión. -/
def TutelaJudicial.efectiva (t : TutelaJudicial) : Prop :=
  t.accesoAJuecesYTribunales = true ∧ t.indefension = false

instance (t : TutelaJudicial) : Decidable t.efectiva :=
  inferInstanceAs (Decidable (_ ∧ _))

example : TutelaJudicial.efectiva ⟨true, false⟩ := by decide
example : ¬ TutelaJudicial.efectiva ⟨true, true⟩ := by decide
example : ¬ TutelaJudicial.efectiva ⟨false, false⟩ := by decide

/-- El art. 24.1 no admite la indefensión «en ningún caso»: con indefensión no hay tutela
efectiva. -/
theorem con_indefension_no_hay_tutela (t : TutelaJudicial) (h : t.indefension = true) :
    ¬ t.efectiva := by
  simp [TutelaJudicial.efectiva, h]

/-- [CE 24.2] Garantías que enumera el primer párrafo del precepto. -/
inductive GarantiaProcesal where
  | juezOrdinarioPredeterminadoPorLaLey
  | defensaYAsistenciaDeLetrado
  | informacionDeLaAcusacion
  | procesoPublico
  | procesoSinDilacionesIndebidas
  | todasLasGarantias
  | mediosDePruebaPertinentes
  | noDeclararContraSiMismo
  | noConfesarseCulpable
  | presuncionDeInocencia
  deriving Repr, DecidableEq

/-- [CE 24.2] Todas las garantías que el precepto enumera. -/
def garantiasDelProceso : List GarantiaProcesal :=
  [ .juezOrdinarioPredeterminadoPorLaLey, .defensaYAsistenciaDeLetrado, .informacionDeLaAcusacion,
    .procesoPublico, .procesoSinDilacionesIndebidas, .todasLasGarantias, .mediosDePruebaPertinentes,
    .noDeclararContraSiMismo, .noConfesarseCulpable, .presuncionDeInocencia ]

/-- [CE 24.2] El proceso se ajusta al precepto si reúne todas las garantías enumeradas. -/
def ProcesoConTodasLasGarantias (reunidas : List GarantiaProcesal) : Prop :=
  garantiasDelProceso.all (fun g => reunidas.contains g) = true

instance (reunidas : List GarantiaProcesal) : Decidable (ProcesoConTodasLasGarantias reunidas) :=
  inferInstanceAs (Decidable (_ = _))

example : ProcesoConTodasLasGarantias garantiasDelProceso := by decide
example : ¬ ProcesoConTodasLasGarantias
    (garantiasDelProceso.erase .presuncionDeInocencia) := by decide
example : ¬ ProcesoConTodasLasGarantias
    (garantiasDelProceso.erase .juezOrdinarioPredeterminadoPorLaLey) := by decide
example : ¬ ProcesoConTodasLasGarantias
    (garantiasDelProceso.erase .noDeclararContraSiMismo) := by decide
example : ¬ ProcesoConTodasLasGarantias [] := by decide

/-- Suprimir la presunción de inocencia basta para que el proceso no reúna las garantías del
art. 24.2. -/
theorem sin_presuncion_de_inocencia :
    ¬ ProcesoConTodasLasGarantias (garantiasDelProceso.erase .presuncionDeInocencia) := by decide

/-- [CE 24.2] Deber de declarar sobre hechos presuntamente delictivos. La exención exige que la ley
haya regulado el caso —el precepto lo remite a la ley— y que concurra el parentesco o el secreto
profesional. -/
def ObligadoADeclarar (porParentesco porSecretoProfesional reguladoPorLey : Bool) : Prop :=
  reguladoPorLey = false ∨ (porParentesco = false ∧ porSecretoProfesional = false)

instance (p s r : Bool) : Decidable (ObligadoADeclarar p s r) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : ¬ ObligadoADeclarar true false true := by decide
example : ¬ ObligadoADeclarar false true true := by decide
example : ObligadoADeclarar false false true := by decide
example : ObligadoADeclarar true false false := by decide

/-- Sin ley que regule el caso no hay exención: el art. 24.2 remite a la ley los casos en que no se
está obligado a declarar. -/
theorem sin_ley_no_hay_exencion (p s : Bool) : ObligadoADeclarar p s false := Or.inl rfl

/-- Con el caso regulado por la ley, fuera del parentesco y del secreto profesional se está obligado a
declarar. -/
theorem sin_titulo_de_exencion (p s : Bool) (hp : p = false) (hs : s = false) :
    ObligadoADeclarar p s true := Or.inr ⟨hp, hs⟩

/-- [CE 24.1] Tutela judicial efectiva. -/
def tutelaJudicialEfectiva : Derecho :=
  { nombre := "Tutela efectiva de jueces y tribunales", articulo := 24, apartado := some 1,
    clase := .derecho, titular := .todos }

/-- [CE 24.2] Garantías del proceso debido. -/
def garantiasProcesales : Derecho :=
  { nombre := "Juez ordinario y garantías del proceso", articulo := 24, apartado := some 2,
    clase := .derecho, titular := .todos }

/-! ## Art. 25. Legalidad sancionadora -/

/-- [CE 25.1] Clase de ilícito en el momento de producirse la acción u omisión. -/
inductive ClaseDeIlicito where
  | delito
  | falta
  | infraccionAdministrativa
  /-- El hecho no constituía delito, falta ni infracción administrativa entonces. -/
  | hechoNoTipificado
  deriving Repr, DecidableEq

/-- [CE 25.1] Nadie puede ser condenado o sancionado por hechos que no fueran delito, falta o
infracción administrativa en el momento de producirse: la tipificación previa es condición. -/
def PuedeSancionarse : ClaseDeIlicito → Prop
  | .hechoNoTipificado => False
  | _ => True

instance : DecidablePred PuedeSancionarse := fun c => by
  cases c <;> simp only [PuedeSancionarse] <;> infer_instance

example : PuedeSancionarse .delito := by decide
example : PuedeSancionarse .infraccionAdministrativa := by decide
example : ¬ PuedeSancionarse .hechoNoTipificado := by decide

/-- Lo que no era infracción al cometerse no puede sancionarse después: el art. 25.1 prohíbe la
retroactividad de lo desfavorable. -/
theorem hecho_no_tipificado_no_sancionable : ¬ PuedeSancionarse .hechoNoTipificado := by decide

/-- [CE 25.2] Pena privativa de libertad: orientada a la reeducación y a la reinserción social, y
nunca consistente en trabajos forzados. -/
structure PenaPrivativaDeLibertad where
  orientadaAReeducacionYReinsercionSocial : Bool
  trabajosForzados : Bool
  deriving Repr, DecidableEq

/-- [CE 25.2] -/
def PenaPrivativaDeLibertad.conforme (p : PenaPrivativaDeLibertad) : Prop :=
  p.orientadaAReeducacionYReinsercionSocial = true ∧ p.trabajosForzados = false

instance (p : PenaPrivativaDeLibertad) : Decidable p.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PenaPrivativaDeLibertad.conforme ⟨true, false⟩ := by decide
example : ¬ PenaPrivativaDeLibertad.conforme ⟨true, true⟩ := by decide
example : ¬ PenaPrivativaDeLibertad.conforme ⟨false, false⟩ := by decide

/-- El art. 25.2 prohíbe que una pena privativa de libertad consista en trabajos forzados. -/
theorem trabajos_forzados_prohibidos (p : PenaPrivativaDeLibertad) (h : p.trabajosForzados = true) :
    ¬ p.conforme := by
  simp [PenaPrivativaDeLibertad.conforme, h]

/-- [CE 25.2] Límites que el precepto admite a los derechos fundamentales del condenado que cumple
prisión. -/
inductive LimiteALosDerechosDelCondenado where
  | contenidoDelFalloCondenatorio
  | sentidoDeLaPena
  | leyPenitenciaria
  /-- Cualquier otro límite (una instrucción administrativa, una costumbre penitenciaria...). -/
  | otroLimite
  deriving Repr, DecidableEq

/-- [CE 25.2] La lista de límites es cerrada: fuera de esos tres títulos el condenado goza de los
derechos del capítulo. -/
def LimiteALosDerechosDelCondenado.admite : LimiteALosDerechosDelCondenado → Prop
  | .otroLimite => False
  | _ => True

instance : DecidablePred LimiteALosDerechosDelCondenado.admite := fun l => by
  cases l <;> simp only [LimiteALosDerechosDelCondenado.admite] <;> infer_instance

example : LimiteALosDerechosDelCondenado.admite .leyPenitenciaria := by decide
example : ¬ LimiteALosDerechosDelCondenado.admite .otroLimite := by decide

/-- Un límite a los derechos del condenado que no venga del fallo, del sentido de la pena o de la ley
penitenciaria no está amparado por el art. 25.2. -/
theorem limite_no_previsto (l : LimiteALosDerechosDelCondenado) (h : l = .otroLimite) :
    ¬ l.admite := by
  rw [h]; decide

/-- [CE 25.3] Sanción impuesta por la Administración civil. -/
structure SancionAdministrativa where
  /-- La sanción implica privación de libertad directa. -/
  privacionDeLibertad : Bool
  /-- La privación de libertad se impone subsidiariamente, por impago (arresto sustitutorio). -/
  privacionSubsidiaria : Bool
  deriving Repr, DecidableEq

/-- [CE 25.3] La Administración civil no puede imponer sanciones que, directa o subsidiariamente,
impliquen privación de libertad. Lo que el precepto prohíbe es la privación de libertad, no la
imposición subsidiaria en sí: una multa con apremio no cae bajo el apartado. -/
def SancionAdministrativa.admisible (s : SancionAdministrativa) : Prop :=
  s.privacionDeLibertad = false ∧ s.privacionSubsidiaria = false

instance (s : SancionAdministrativa) : Decidable s.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : SancionAdministrativa.admisible ⟨false, false⟩ := by decide
example : ¬ SancionAdministrativa.admisible ⟨true, false⟩ := by decide
example : ¬ SancionAdministrativa.admisible ⟨false, true⟩ := by decide

/-- La llamada «multa con arresto sustitutorio» es una sanción administrativa con privación de
libertad subsidiaria: el art. 25.3 la prohíbe. -/
theorem arresto_sustitutorio_prohibido (s : SancionAdministrativa)
    (h : s.privacionSubsidiaria = true) :
    ¬ s.admisible := by
  simp [SancionAdministrativa.admisible, h]

/-- [CE 25.1] Legalidad sancionadora: nadie es condenado por lo que no era ilícito al cometerse. -/
def legalidadSancionadora : Derecho :=
  { nombre := "Legalidad sancionadora", articulo := 25, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 25.2] Derechos del condenado a pena de prisión. -/
def derechosDelCondenado : Derecho :=
  { nombre := "Derechos del condenado a pena de prisión", articulo := 25, apartado := some 2,
    clase := .derecho, titular := .todos }

/-! ## Art. 26. Tribunales de Honor -/

/-- [CE 26] Ámbito en que se plantea la existencia de un Tribunal de Honor. -/
inductive AmbitoDelTribunalDeHonor where
  /-- Administración civil. -/
  | administracionCivil
  /-- Organizaciones profesionales. -/
  | organizacionesProfesionales
  /-- Administración militar. -/
  | administracionMilitar
  deriving Repr, DecidableEq

/-- [CE 26] ¿Prohíbe el art. 26 el Tribunal de Honor en ese ámbito? `none` cuando el precepto no se
pronuncia: el Tribunal de Honor en la Administración militar no queda ni prohibido ni autorizado por
este artículo, y del silencio no se sigue un permiso. -/
def prohibeTribunalDeHonor : AmbitoDelTribunalDeHonor → Option Bool
  | .administracionCivil => some true
  | .organizacionesProfesionales => some true
  | .administracionMilitar => none

/-- [CE 26] Un Tribunal de Honor está prohibido por el precepto cuando su ámbito es alguno de los que
el artículo nombra. -/
def AmbitoDelTribunalDeHonor.prohibido (a : AmbitoDelTribunalDeHonor) : Prop :=
  prohibeTribunalDeHonor a = some true

instance (a : AmbitoDelTribunalDeHonor) : Decidable a.prohibido :=
  inferInstanceAs (Decidable (_ = _))

example : AmbitoDelTribunalDeHonor.prohibido .administracionCivil := by decide
example : AmbitoDelTribunalDeHonor.prohibido .organizacionesProfesionales := by decide
example : ¬ AmbitoDelTribunalDeHonor.prohibido .administracionMilitar := by decide

/-- En la Administración civil no cabe Tribunal de Honor (art. 26). -/
theorem tribunales_de_honor_civiles_prohibidos :
    AmbitoDelTribunalDeHonor.prohibido .administracionCivil := by decide

/-- En las organizaciones profesionales tampoco. -/
theorem tribunales_de_honor_profesionales_prohibidos :
    AmbitoDelTribunalDeHonor.prohibido .organizacionesProfesionales := by decide

/-- El art. 26 guarda silencio sobre el ámbito militar: el modelo no le aplica la prohibición ni la
descarta, y lo registra como no pronunciado. -/
theorem el_texto_calla_sobre_lo_militar :
    prohibeTribunalDeHonor .administracionMilitar = none := by decide

/-! ## Art. 27. Educación -/

/-- [CE 27.1] Derecho a la educación. El mismo apartado reconoce la libertad de enseñanza, que no se
modela con regla propia porque el texto no le fija condiciones. -/
def educacion : Derecho :=
  { nombre := "Educación", articulo := 27, apartado := some 1, clase := .derecho, titular := .todos }

/-- [CE 27.2] Fines de la educación: pleno desarrollo de la personalidad en el respeto a los
principios democráticos de convivencia y a los derechos y libertades fundamentales. -/
structure FinesDeLaEducacion where
  plenoDesarrolloDeLaPersonalidadHumana : Bool
  respetoALosPrincipiosDemocraticosDeConvivencia : Bool
  respetoALosDerechosYLibertadesFundamentales : Bool
  deriving Repr, DecidableEq

/-- [CE 27.2] -/
def FinesDeLaEducacion.conforme (f : FinesDeLaEducacion) : Prop :=
  f.plenoDesarrolloDeLaPersonalidadHumana = true ∧
  f.respetoALosPrincipiosDemocraticosDeConvivencia = true ∧
  f.respetoALosDerechosYLibertadesFundamentales = true

instance (f : FinesDeLaEducacion) : Decidable f.conforme := by
  unfold FinesDeLaEducacion.conforme; infer_instance

example : FinesDeLaEducacion.conforme ⟨true, true, true⟩ := by decide
example : ¬ FinesDeLaEducacion.conforme ⟨true, true, false⟩ := by decide
example : ¬ FinesDeLaEducacion.conforme ⟨true, false, true⟩ := by decide

/-- Una educación que no respete los principios democráticos de convivencia no cumple el art. 27.2. -/
theorem sin_principios_democraticos (f : FinesDeLaEducacion)
    (h : f.respetoALosPrincipiosDemocraticosDeConvivencia = false) : ¬ f.conforme := by
  simp [FinesDeLaEducacion.conforme, h]

/-- [CE 27.3] Derecho de los padres a que sus hijos reciban la formación religiosa y moral que esté de
acuerdo con sus propias convicciones. -/
def formacionReligiosaYmoralDeLosHijos : Derecho :=
  { nombre := "Formación religiosa y moral de los hijos conforme a las convicciones de los padres",
    articulo := 27, apartado := some 3, clase := .derecho, titular := .padres }

/-- [CE 27.4] Enseñanza básica: obligatoria y gratuita. -/
structure EnsenanzaBasica where
  obligatoria : Bool
  gratuita : Bool
  deriving Repr, DecidableEq

/-- [CE 27.4] -/
def EnsenanzaBasica.conforme (e : EnsenanzaBasica) : Prop :=
  e.obligatoria = true ∧ e.gratuita = true

instance (e : EnsenanzaBasica) : Decidable e.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : EnsenanzaBasica.conforme ⟨true, true⟩ := by decide
example : ¬ EnsenanzaBasica.conforme ⟨true, false⟩ := by decide
example : ¬ EnsenanzaBasica.conforme ⟨false, true⟩ := by decide

/-- Una enseñanza básica obligatoria pero no gratuita incumple el art. 27.4, y también al revés. -/
theorem ensenanza_basica_no_gratuita (e : EnsenanzaBasica) (h : e.gratuita = false) :
    ¬ e.conforme := by
  simp [EnsenanzaBasica.conforme, h]

/-- [CE 27.4] La enseñanza básica es obligatoria. -/
theorem ensenanza_basica_no_obligatoria (e : EnsenanzaBasica) (h : e.obligatoria = false) :
    ¬ e.conforme := by
  simp [EnsenanzaBasica.conforme, h]

/-- [CE 27.6] Libertad de creación de centros docentes por las personas físicas y jurídicas, dentro
del respeto a los principios constitucionales. -/
structure CreacionDeCentros where
  personasFisicas : Bool
  personasJuridicas : Bool
  respetaLosPrincipiosConstitucionales : Bool
  deriving Repr, DecidableEq

/-- [CE 27.6] -/
def CreacionDeCentros.conforme (c : CreacionDeCentros) : Prop :=
  (c.personasFisicas = true ∨ c.personasJuridicas = true) ∧
  c.respetaLosPrincipiosConstitucionales = true

instance (c : CreacionDeCentros) : Decidable c.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : CreacionDeCentros.conforme ⟨true, false, true⟩ := by decide
example : CreacionDeCentros.conforme ⟨false, true, true⟩ := by decide
example : ¬ CreacionDeCentros.conforme ⟨false, false, true⟩ := by decide
example : ¬ CreacionDeCentros.conforme ⟨true, true, false⟩ := by decide

/-- La libertad de creación de centros no ampara a quien no respeta los principios constitucionales
(art. 27.6). -/
theorem centro_sin_principios (c : CreacionDeCentros)
    (h : c.respetaLosPrincipiosConstitucionales = false) : ¬ c.conforme := by
  simp [CreacionDeCentros.conforme, h]

/-- [CE 27.10] Autonomía de las Universidades, en los términos que establezca la ley. -/
def autonomiaUniversitaria : Derecho :=
  { nombre := "Autonomía universitaria", articulo := 27, apartado := some 10, clase := .derecho,
    titular := .universidades }

/-! ## Art. 28. Sindicación y huelga -/

/-- [CE 28.1] Cuerpo al que pertenece quien quiere sindicarse. -/
inductive Cuerpo where
  | fuerzasOInstitutosArmados
  | cuerposSometidosADisciplinaMilitar
  /-- Funcionarios públicos. -/
  | funcionariosPublicos
  /-- Resto de los trabajadores. -/
  | trabajadoresOrdinarios
  deriving Repr, DecidableEq

/-- [CE 28.1] La ley podrá limitar o exceptuar la libertad sindical sólo para las Fuerzas o Institutos
armados y los demás cuerpos sometidos a disciplina militar. -/
def Cuerpo.admiteLimitacionOSuspension : Cuerpo → Prop
  | .fuerzasOInstitutosArmados | .cuerposSometidosADisciplinaMilitar => True
  | _ => False

instance : DecidablePred Cuerpo.admiteLimitacionOSuspension := fun c => by
  cases c <;> simp only [Cuerpo.admiteLimitacionOSuspension] <;> infer_instance

/-- [CE 28.1] Para los funcionarios públicos la ley sólo regulará «las peculiaridades de su
ejercicio»: puede modular el ejercicio, no limitar ni exceptuar el derecho. -/
def Cuerpo.admitePeculiaridades : Cuerpo → Prop
  | .fuerzasOInstitutosArmados | .cuerposSometidosADisciplinaMilitar | .funcionariosPublicos => True
  | .trabajadoresOrdinarios => False

instance : DecidablePred Cuerpo.admitePeculiaridades := fun c => by
  cases c <;> simp only [Cuerpo.admitePeculiaridades] <;> infer_instance

example : Cuerpo.admiteLimitacionOSuspension .fuerzasOInstitutosArmados := by decide
example : Cuerpo.admiteLimitacionOSuspension .cuerposSometidosADisciplinaMilitar := by decide
example : ¬ Cuerpo.admiteLimitacionOSuspension .funcionariosPublicos := by decide
example : ¬ Cuerpo.admiteLimitacionOSuspension .trabajadoresOrdinarios := by decide
example : Cuerpo.admitePeculiaridades .funcionariosPublicos := by decide
example : ¬ Cuerpo.admitePeculiaridades .trabajadoresOrdinarios := by decide

/-- Un funcionario público conserva la libertad sindical: el art. 28.1 permite regular sus
peculiaridades, no limitar ni exceptuar el derecho. -/
theorem funcionarios_conservan_libertad_sindical :
    ¬ Cuerpo.admiteLimitacionOSuspension .funcionariosPublicos := by decide

/-- Nadie podrá ser obligado a afiliarse a un sindicato (art. 28.1). -/
def AdmiteAfiliacionObligatoria (obligatoria : Bool) : Prop := obligatoria = false

instance (o : Bool) : Decidable (AdmiteAfiliacionObligatoria o) :=
  inferInstanceAs (Decidable (_ = _))

example : AdmiteAfiliacionObligatoria false := by decide
example : ¬ AdmiteAfiliacionObligatoria true := by decide

/-- La afiliación obligatoria a un sindicato está prohibida sin excepciones (art. 28.1). -/
theorem afiliacion_obligatoria_prohibida (o : Bool) (h : AdmiteAfiliacionObligatoria o) :
    o = false := h

/-- [CE 28.2] La ley que regule la huelga debe establecer garantías para el mantenimiento de los
servicios esenciales de la comunidad. -/
structure RegulacionDeLaHuelga where
  garantizaServiciosEsencialesDeLaComunidad : Bool
  deriving Repr, DecidableEq

/-- [CE 28.2] -/
def RegulacionDeLaHuelga.conforme (r : RegulacionDeLaHuelga) : Prop :=
  r.garantizaServiciosEsencialesDeLaComunidad = true

instance (r : RegulacionDeLaHuelga) : Decidable r.conforme :=
  inferInstanceAs (Decidable (_ = _))

example : RegulacionDeLaHuelga.conforme ⟨true⟩ := by decide
example : ¬ RegulacionDeLaHuelga.conforme ⟨false⟩ := by decide

/-- Una ley de huelga sin garantías de servicios esenciales incumple el art. 28.2. -/
theorem huelga_sin_servicios_esenciales (r : RegulacionDeLaHuelga)
    (h : r.garantizaServiciosEsencialesDeLaComunidad = false) : ¬ r.conforme := by
  simp [RegulacionDeLaHuelga.conforme, h]

/-- [CE 28.1] Libertad sindical. -/
def libertadSindical : Derecho :=
  { nombre := "Libertad sindical", articulo := 28, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 28.2] Derecho de huelga, del que son titulares los trabajadores. -/
def derechoDeHuelga : Derecho :=
  { nombre := "Huelga", articulo := 28, apartado := some 2, clase := .derecho, titular := .trabajadores }

/-! ## Art. 29. Derecho de petición -/

/-- [CE 29.1] Petición: individual o colectiva, y por escrito. -/
structure Peticion where
  individual : Bool
  colectiva : Bool
  porEscrito : Bool
  deriving Repr, DecidableEq

/-- [CE 29.1] La petición se ejerce en la forma y con los efectos que determine la ley; la
Constitución fija dos cosas: que cabe individual y colectivamente y que es por escrito. -/
def Peticion.conforme (p : Peticion) : Prop :=
  (p.individual = true ∨ p.colectiva = true) ∧ p.porEscrito = true

instance (p : Peticion) : Decidable p.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Peticion.conforme ⟨true, false, true⟩ := by decide
example : Peticion.conforme ⟨false, true, true⟩ := by decide
example : Peticion.conforme ⟨true, true, true⟩ := by decide
example : ¬ Peticion.conforme ⟨true, true, false⟩ := by decide
example : ¬ Peticion.conforme ⟨false, false, true⟩ := by decide

/-- La petición verbal no es la petición del art. 29.1: el precepto la exige por escrito. -/
theorem peticion_verbal_no_conforme (p : Peticion) (h : p.porEscrito = false) : ¬ p.conforme := by
  simp [Peticion.conforme, h]

/-- [CE 29.2] Vía por la que se ejerce el derecho de petición. -/
inductive ViaDePeticion where
  | ordinaria
  | fuerzasOInstitutosArmados
  | cuerposSometidosADisciplinaMilitar
  deriving Repr, DecidableEq

/-- [CE 29.2] Los miembros de las Fuerzas o Institutos armados y de los cuerpos sometidos a disciplina
militar sólo pueden ejercer la petición individualmente. -/
def ViaDePeticion.admitePeticionColectiva : ViaDePeticion → Prop
  | .ordinaria => True
  | .fuerzasOInstitutosArmados | .cuerposSometidosADisciplinaMilitar => False

instance : DecidablePred ViaDePeticion.admitePeticionColectiva := fun v => by
  cases v <;> simp only [ViaDePeticion.admitePeticionColectiva] <;> infer_instance

example : ViaDePeticion.admitePeticionColectiva .ordinaria := by decide
example : ¬ ViaDePeticion.admitePeticionColectiva .fuerzasOInstitutosArmados := by decide
example : ¬ ViaDePeticion.admitePeticionColectiva .cuerposSometidosADisciplinaMilitar := by decide

/-- Los militares sólo pueden pedir individualmente (art. 29.2). -/
theorem militares_sin_peticion_colectiva (v : ViaDePeticion) (h : v ≠ .ordinaria) :
    ¬ v.admitePeticionColectiva := by
  cases v <;> simp_all [ViaDePeticion.admitePeticionColectiva]

/-- [CE 29.1] Derecho de petición individual y colectiva, por escrito. -/
def derechoDePeticion : Derecho :=
  { nombre := "Petición individual y colectiva, por escrito", articulo := 29, apartado := some 1,
    clase := .derecho, titular := .espanoles }

/-! ## Art. 30. Defensa de España y deberes públicos -/

/-- [CE 30.1] Derecho y deber de defender a España, del que son titulares los españoles. -/
def defensaDeEspana : Derecho :=
  { nombre := "Defensa de España", articulo := 30, apartado := some 1, clase := .derechoYDeber,
    titular := .espanoles }

/-- [CE 30.2] Obligaciones militares: las fija la ley y la ley regula la objeción de conciencia con
las debidas garantías. -/
structure ServicioMilitar where
  obligacionesFijadasPorLey : Bool
  regulaObjecionDeConcienciaConGarantias : Bool
  deriving Repr, DecidableEq

/-- [CE 30.2] -/
def ServicioMilitar.conforme (s : ServicioMilitar) : Prop :=
  s.obligacionesFijadasPorLey = true ∧ s.regulaObjecionDeConcienciaConGarantias = true

instance (s : ServicioMilitar) : Decidable s.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ServicioMilitar.conforme ⟨true, true⟩ := by decide
example : ¬ ServicioMilitar.conforme ⟨false, true⟩ := by decide
example : ¬ ServicioMilitar.conforme ⟨true, false⟩ := by decide

/-- Un servicio militar que no contemple la objeción de conciencia incumple el art. 30.2. -/
theorem servicio_militar_sin_objecion (s : ServicioMilitar)
    (h : s.regulaObjecionDeConcienciaConGarantias = false) : ¬ s.conforme := by
  simp [ServicioMilitar.conforme, h]

/-- [CE 30.4] Supuestos en que la ley puede regular deberes de los ciudadanos. -/
inductive SupuestoDeEmergencia where
  | graveRiesgo
  | catastrofe
  | calamidadPublica
  /-- Cualquier otro supuesto. -/
  | otroSupuesto
  deriving Repr, DecidableEq

/-- [CE 30.4] Los deberes de los ciudadanos en la emergencia sólo caben en los supuestos que el
precepto enumera. -/
def SupuestoDeEmergencia.admiteDeberes : SupuestoDeEmergencia → Prop
  | .otroSupuesto => False
  | _ => True

instance : DecidablePred SupuestoDeEmergencia.admiteDeberes := fun s => by
  cases s <;> simp only [SupuestoDeEmergencia.admiteDeberes] <;> infer_instance

example : SupuestoDeEmergencia.admiteDeberes .graveRiesgo := by decide
example : SupuestoDeEmergencia.admiteDeberes .catastrofe := by decide
example : SupuestoDeEmergencia.admiteDeberes .calamidadPublica := by decide
example : ¬ SupuestoDeEmergencia.admiteDeberes .otroSupuesto := by decide

/-- [CE 30.4] Deberes de los ciudadanos en la emergencia: el supuesto y la norma que los impone. -/
structure DeberesDeEmergencia where
  supuesto : SupuestoDeEmergencia
  /-- Se imponen mediante ley. -/
  porLey : Bool
  deriving Repr, DecidableEq

/-- [CE 30.4] Los deberes de la emergencia se regulan «mediante ley» y en los supuestos de grave
riesgo, catástrofe o calamidad pública. -/
def DeberesDeEmergencia.admisible (d : DeberesDeEmergencia) : Prop :=
  d.supuesto.admiteDeberes ∧ d.porLey = true

instance (d : DeberesDeEmergencia) : Decidable d.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DeberesDeEmergencia.admisible ⟨.catastrofe, true⟩ := by decide
example : ¬ DeberesDeEmergencia.admisible ⟨.catastrofe, false⟩ := by decide
example : ¬ DeberesDeEmergencia.admisible ⟨.otroSupuesto, true⟩ := by decide

/-- Fuera de los tres supuestos del art. 30.4 no cabe imponer deberes de emergencia, ni siquiera por
ley. -/
theorem deberes_fuera_de_supuesto (d : DeberesDeEmergencia) (h : d.supuesto = .otroSupuesto) :
    ¬ d.admisible := by
  simp [DeberesDeEmergencia.admisible, SupuestoDeEmergencia.admiteDeberes, h]

/-- Y dentro de ellos, tampoco sin ley: el art. 30.4 exige norma con rango de ley. -/
theorem deberes_sin_ley (d : DeberesDeEmergencia) (h : d.porLey = false) : ¬ d.admisible := by
  simp [DeberesDeEmergencia.admisible, h]

/-! ## Art. 31. Tributos y gasto público -/

/-- [CE 31.1] Sistema tributario: ha de atender a la capacidad económica y estar inspirado en la
igualdad y la progresividad, sin alcance confiscatorio. -/
structure SistemaTributario where
  atiendeACapacidadEconomica : Bool
  inspiradoEnIgualdad : Bool
  progresivo : Bool
  alcanceConfiscatorio : Bool
  deriving Repr, DecidableEq

/-- [CE 31.1] -/
def SistemaTributario.conforme (s : SistemaTributario) : Prop :=
  s.atiendeACapacidadEconomica = true ∧ s.inspiradoEnIgualdad = true ∧ s.progresivo = true ∧
  s.alcanceConfiscatorio = false

instance (s : SistemaTributario) : Decidable s.conforme := by
  unfold SistemaTributario.conforme; infer_instance

example : SistemaTributario.conforme ⟨true, true, true, false⟩ := by decide
example : ¬ SistemaTributario.conforme ⟨true, true, true, true⟩ := by decide
example : ¬ SistemaTributario.conforme ⟨true, true, false, false⟩ := by decide
example : ¬ SistemaTributario.conforme ⟨false, true, true, false⟩ := by decide

/-- Un tributo confiscatorio no es constitucional, aunque sea progresivo e igualitario (art. 31.1). -/
theorem tributo_confiscatorio (s : SistemaTributario) (h : s.alcanceConfiscatorio = true) :
    ¬ s.conforme := by
  simp [SistemaTributario.conforme, h]

/-- Un sistema tributario regresivo incumple el art. 31.1. -/
theorem tributo_regresivo (s : SistemaTributario) (h : s.progresivo = false) : ¬ s.conforme := by
  simp [SistemaTributario.conforme, h]

/-- [CE 31.2] Gasto público: asignación equitativa de los recursos y sujeción a los criterios de
eficiencia y economía. -/
structure GastoPublico where
  asignacionEquitativaDeLosRecursos : Bool
  eficiencia : Bool
  economia : Bool
  deriving Repr, DecidableEq

/-- [CE 31.2] -/
def GastoPublico.conforme (g : GastoPublico) : Prop :=
  g.asignacionEquitativaDeLosRecursos = true ∧ g.eficiencia = true ∧ g.economia = true

instance (g : GastoPublico) : Decidable g.conforme := by
  unfold GastoPublico.conforme; infer_instance

example : GastoPublico.conforme ⟨true, true, true⟩ := by decide
example : ¬ GastoPublico.conforme ⟨false, true, true⟩ := by decide
example : ¬ GastoPublico.conforme ⟨true, false, true⟩ := by decide

/-- El gasto público ha de responder a los criterios de eficiencia y economía (art. 31.2). -/
theorem gasto_sin_economia (g : GastoPublico) (h : g.economia = false) : ¬ g.conforme := by
  simp [GastoPublico.conforme, h]

/-- [CE 31.3] Prestación personal o patrimonial de carácter público: sólo puede establecerse con
arreglo a la ley. -/
structure PrestacionPublica where
  caracterPublico : Bool
  arregloALaLey : Bool
  deriving Repr, DecidableEq

/-- [CE 31.3] Si la prestación es de carácter público, necesita ley; si es privada, el precepto no la
alcanza. -/
def PrestacionPublica.admisible (p : PrestacionPublica) : Prop :=
  p.caracterPublico = false ∨ p.arregloALaLey = true

instance (p : PrestacionPublica) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∨ _))

example : PrestacionPublica.admisible ⟨true, true⟩ := by decide
example : PrestacionPublica.admisible ⟨false, false⟩ := by decide
example : ¬ PrestacionPublica.admisible ⟨true, false⟩ := by decide

/-- Una prestación de carácter público sin ley no está amparada por el art. 31.3; una prestación
privada queda fuera del precepto y la falta de ley no la afecta. -/
theorem prestacion_publica_sin_ley (p : PrestacionPublica) (hc : p.caracterPublico = true)
    (h : p.arregloALaLey = false) : ¬ p.admisible := by
  simp [PrestacionPublica.admisible, hc, h]

/-- [CE 31.1] Deber de contribuir al sostenimiento de los gastos públicos. -/
def contribucionAGastosPublicos : Derecho :=
  { nombre := "Contribuir al sostenimiento de los gastos públicos", articulo := 31, apartado := some 1,
    clase := .deber, titular := .todos }

/-! ## Art. 32. Matrimonio -/

/-- [CE 32.1] El matrimonio se contrae con plena igualdad jurídica. -/
structure Matrimonio where
  igualdadJuridicaPlena : Bool
  deriving Repr, DecidableEq

/-- [CE 32.1] El hombre y la mujer tienen derecho a contraer matrimonio con plena igualdad jurídica:
un régimen que no reconozca esa igualdad no se ajusta al precepto. -/
def Matrimonio.conforme (m : Matrimonio) : Prop := m.igualdadJuridicaPlena = true

instance (m : Matrimonio) : Decidable m.conforme :=
  inferInstanceAs (Decidable (_ = _))

example : Matrimonio.conforme ⟨true⟩ := by decide
example : ¬ Matrimonio.conforme ⟨false⟩ := by decide

/-- Un régimen matrimonial con desigualdad jurídica entre los cónyuges contradice el art. 32.1. -/
theorem matrimonio_sin_igualdad (m : Matrimonio) (h : m.igualdadJuridicaPlena = false) :
    ¬ m.conforme := by
  simp [Matrimonio.conforme, h]

/-- [CE 32.1] Derecho a contraer matrimonio con plena igualdad jurídica. -/
def matrimonio : Derecho :=
  { nombre := "Matrimonio con plena igualdad jurídica", articulo := 32, apartado := some 1,
    clase := .derecho, titular := .todos }

/-! ## Art. 33. Propiedad y herencia -/

/-- [CE 33.1] Derecho a la propiedad privada y a la herencia. -/
def propiedadYHerencia : Derecho :=
  { nombre := "Propiedad privada y herencia", articulo := 33, apartado := some 1, clase := .derecho,
    titular := .todos }

/-- [CE 33.2] La función social delimita el contenido de la propiedad y de la herencia, de acuerdo con
las leyes. -/
structure DelimitacionDeLaPropiedad where
  porFuncionSocial : Bool
  porLey : Bool
  deriving Repr, DecidableEq

/-- [CE 33.2] La delimitación del contenido la hace la función social de los derechos, de acuerdo con
las leyes: hacen falta las dos cosas. -/
def DelimitacionDeLaPropiedad.conforme (d : DelimitacionDeLaPropiedad) : Prop :=
  d.porFuncionSocial = true ∧ d.porLey = true

instance (d : DelimitacionDeLaPropiedad) : Decidable d.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DelimitacionDeLaPropiedad.conforme ⟨true, true⟩ := by decide
example : ¬ DelimitacionDeLaPropiedad.conforme ⟨false, true⟩ := by decide
example : ¬ DelimitacionDeLaPropiedad.conforme ⟨true, false⟩ := by decide

/-- Limitar la propiedad por su función social exige ley (art. 33.2). -/
theorem delimitacion_sin_ley (d : DelimitacionDeLaPropiedad) (h : d.porLey = false) :
    ¬ d.conforme := by
  simp [DelimitacionDeLaPropiedad.conforme, h]

/-- [CE 33.3] Causa de la privación de bienes y derechos. -/
inductive CausaDePrivacion where
  | utilidadPublica
  | interesSocial
  /-- Cualquier otra causa. -/
  | otraCausa
  deriving Repr, DecidableEq

/-- [CE 33.3] Privación de bienes y derechos. -/
structure PrivacionDeBienes where
  causa : CausaDePrivacion
  /-- Se abona la correspondiente indemnización. -/
  indemnizacion : Bool
  conformeALasLeyes : Bool
  deriving Repr, DecidableEq

/-- [CE 33.3] Nadie podrá ser privado de sus bienes y derechos sino por causa justificada de utilidad
pública o interés social, mediante indemnización y conforme a las leyes. -/
def PrivacionDeBienes.admisible (p : PrivacionDeBienes) : Prop :=
  p.causa ≠ .otraCausa ∧ p.indemnizacion = true ∧ p.conformeALasLeyes = true

instance (p : PrivacionDeBienes) : Decidable p.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PrivacionDeBienes.admisible ⟨.utilidadPublica, true, true⟩ := by decide
example : PrivacionDeBienes.admisible ⟨.interesSocial, true, true⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.utilidadPublica, false, true⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.otraCausa, true, true⟩ := by decide
example : ¬ PrivacionDeBienes.admisible ⟨.interesSocial, true, false⟩ := by decide

/-- Sin indemnización no hay expropiación conforme al art. 33.3. -/
theorem expropiacion_sin_indemnizacion (p : PrivacionDeBienes) (h : p.indemnizacion = false) :
    ¬ p.admisible := by
  simp [PrivacionDeBienes.admisible, h]

/-- La privación por una causa distinta de la utilidad pública o el interés social está prohibida,
haya indemnización o no (art. 33.3). -/
theorem privacion_por_causa_ajena (p : PrivacionDeBienes) (h : p.causa = .otraCausa) :
    ¬ p.admisible := by
  simp [PrivacionDeBienes.admisible, h]

/-! ## Art. 34. Fundaciones -/

/-- [CE 34.1] La fundación ha de perseguir fines de interés general y se constituye con arreglo a la
ley. -/
def AdmiteFinFundacional (finDeInteresGeneral : Bool) : Prop := finDeInteresGeneral = true

instance (f : Bool) : Decidable (AdmiteFinFundacional f) :=
  inferInstanceAs (Decidable (_ = _))

example : AdmiteFinFundacional true := by decide
example : ¬ AdmiteFinFundacional false := by decide

/-- [CE 34.2] Apartados del art. 22 que rigen para las fundaciones: el 2 (ilegalidad por fines o
medios tipificados como delito) y el 4 (disolución o suspensión sólo por resolución judicial
motivada). Los demás no se remiten. -/
def apartado22AplicableAFundaciones (apartado : Nat) : Bool :=
  apartado == 2 || apartado == 4

example : apartado22AplicableAFundaciones 2 := by decide
example : apartado22AplicableAFundaciones 4 := by decide
example : apartado22AplicableAFundaciones 3 = false := by decide
example : apartado22AplicableAFundaciones 5 = false := by decide

/-- Las fundaciones quedan sujetas a la ilegalidad por fines o medios delictivos del art. 22.2. -/
theorem fundaciones_sujetas_a_22_2 : apartado22AplicableAFundaciones 2 := by decide

/-- Y a la disolución o suspensión sólo por resolución judicial motivada del art. 22.4. -/
theorem fundaciones_sujetas_a_22_4 : apartado22AplicableAFundaciones 4 := by decide

/-- En cambio no se les aplican la inscripción del art. 22.3 ni la prohibición de asociaciones
secretas o paramilitares del 22.5, porque el art. 34.2 no las remite. -/
theorem fundaciones_no_sujetas_a_22_3_ni_22_5 :
    apartado22AplicableAFundaciones 3 = false ∧ apartado22AplicableAFundaciones 5 = false := by
  decide


/-- [CE 34.1] Derecho de fundación para fines de interés general, con arreglo a la ley. -/
def derechoDeFundacion : Derecho :=
  { nombre := "Fundación para fines de interés general", articulo := 34, apartado := some 1,
    clase := .derecho, titular := .personasFisicasYJuridicas }

/-! ## Art. 35. Trabajo -/

/-- [CE 35.1] Remuneración del trabajo: suficiente para satisfacer las necesidades y sin discriminación
por razón de sexo. -/
structure Remuneracion where
  suficienteParaLasNecesidades : Bool
  discriminaPorSexo : Bool
  deriving Repr, DecidableEq

/-- [CE 35.1] -/
def Remuneracion.conforme (r : Remuneracion) : Prop :=
  r.suficienteParaLasNecesidades = true ∧ r.discriminaPorSexo = false

instance (r : Remuneracion) : Decidable r.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Remuneracion.conforme ⟨true, false⟩ := by decide
example : ¬ Remuneracion.conforme ⟨false, false⟩ := by decide
example : ¬ Remuneracion.conforme ⟨true, true⟩ := by decide

/-- La discriminación retributiva por razón de sexo está prohibida «en ningún caso» por el art. 35.1. -/
theorem discriminacion_retributiva (r : Remuneracion) (h : r.discriminaPorSexo = true) :
    ¬ r.conforme := by
  simp [Remuneracion.conforme, h]

/-- Una remuneración insuficiente no cumple el art. 35.1. -/
theorem remuneracion_insuficiente (r : Remuneracion) (h : r.suficienteParaLasNecesidades = false) :
    ¬ r.conforme := by
  simp [Remuneracion.conforme, h]

/-- [CE 35.1] Deber de trabajar y derecho al trabajo, a la libre elección de profesión y a la
promoción a través del trabajo. -/
def trabajo : Derecho :=
  { nombre := "Deber de trabajar y derecho al trabajo", articulo := 35, apartado := some 1,
    clase := .derechoYDeber, titular := .espanoles }

/-! ## Art. 36. Colegios Profesionales -/

/-- [CE 36] Colegio Profesional: la Constitución exige que su estructura interna y su funcionamiento
sean democráticos. -/
structure ColegioProfesional where
  estructuraInternaDemocratica : Bool
  funcionamientoDemocratico : Bool
  deriving Repr, DecidableEq

/-- [CE 36] -/
def ColegioProfesional.conforme (c : ColegioProfesional) : Prop :=
  c.estructuraInternaDemocratica = true ∧ c.funcionamientoDemocratico = true

instance (c : ColegioProfesional) : Decidable c.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ColegioProfesional.conforme ⟨true, true⟩ := by decide
example : ¬ ColegioProfesional.conforme ⟨true, false⟩ := by decide
example : ¬ ColegioProfesional.conforme ⟨false, true⟩ := by decide

/-- Un Colegio Profesional con funcionamiento no democrático contradice el art. 36. -/
theorem colegio_no_democratico (c : ColegioProfesional) (h : c.funcionamientoDemocratico = false) :
    ¬ c.conforme := by
  simp [ColegioProfesional.conforme, h]

/-! ## Art. 37. Negociación colectiva y conflicto colectivo -/

/-- [CE 37.1] Negociación colectiva entre representantes de los trabajadores y de los empresarios, con
convenios de fuerza vinculante. -/
structure NegociacionColectiva where
  entreRepresentantesDeTrabajadoresYEmpresarios : Bool
  conveniosConFuerzaVinculante : Bool
  deriving Repr, DecidableEq

/-- [CE 37.1] -/
def NegociacionColectiva.conforme (n : NegociacionColectiva) : Prop :=
  n.entreRepresentantesDeTrabajadoresYEmpresarios = true ∧ n.conveniosConFuerzaVinculante = true

instance (n : NegociacionColectiva) : Decidable n.conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

example : NegociacionColectiva.conforme ⟨true, true⟩ := by decide
example : ¬ NegociacionColectiva.conforme ⟨false, true⟩ := by decide
example : ¬ NegociacionColectiva.conforme ⟨true, false⟩ := by decide

/-- Un convenio sin fuerza vinculante no es el convenio del art. 37.1. -/
theorem convenio_sin_fuerza_vinculante (n : NegociacionColectiva)
    (h : n.conveniosConFuerzaVinculante = false) : ¬ n.conforme := by
  simp [NegociacionColectiva.conforme, h]

/-- [CE 37.2] La ley que regule el conflicto colectivo incluirá garantías para el funcionamiento de
los servicios esenciales de la comunidad. -/
structure RegulacionDelConflictoColectivo where
  garantizaServiciosEsencialesDeLaComunidad : Bool
  deriving Repr, DecidableEq

/-- [CE 37.2] -/
def RegulacionDelConflictoColectivo.conforme (r : RegulacionDelConflictoColectivo) : Prop :=
  r.garantizaServiciosEsencialesDeLaComunidad = true

instance (r : RegulacionDelConflictoColectivo) : Decidable r.conforme :=
  inferInstanceAs (Decidable (_ = _))

example : RegulacionDelConflictoColectivo.conforme ⟨true⟩ := by decide
example : ¬ RegulacionDelConflictoColectivo.conforme ⟨false⟩ := by decide

/-- Las dos leyes que la Constitución manda dictar sobre el conflicto laboral —la de la huelga
(art. 28.2) y la del conflicto colectivo (art. 37.2)— tienen que garantizar los servicios esenciales de
la comunidad. -/
theorem servicios_esenciales_en_ambas_leyes (h : RegulacionDeLaHuelga)
    (c : RegulacionDelConflictoColectivo) (hh : h.conforme) (hc : c.conforme) :
    h.garantizaServiciosEsencialesDeLaComunidad = true ∧
    c.garantizaServiciosEsencialesDeLaComunidad = true :=
  ⟨hh, hc⟩

/-- [CE 37.1] Derecho a la negociación colectiva laboral. -/
def negociacionColectivaLaboral : Derecho :=
  { nombre := "Negociación colectiva", articulo := 37, apartado := some 1, clase := .derecho,
    titular := .trabajadoresYEmpresarios }

/-- [CE 37.2] Derecho a adoptar medidas de conflicto colectivo. -/
def medidasDeConflictoColectivo : Derecho :=
  { nombre := "Medidas de conflicto colectivo", articulo := 37, apartado := some 2, clase := .derecho,
    titular := .trabajadoresYEmpresarios }

/-! ## Art. 38. Libertad de empresa -/

/-- [CE 38] Libertad de empresa en el marco de la economía de mercado. El precepto no fija condiciones
comprobables: remite su ejercicio a las exigencias de la economía general y, en su caso, a la
planificación. -/
def libertadDeEmpresa : Derecho :=
  { nombre := "Libertad de empresa", articulo := 38, clase := .derecho, titular := .todos }

/-! ## El catálogo completo -/

/-- Catálogo de los derechos y deberes del Capítulo segundo: cada entrada con su artículo, su
apartado, su clase y su titular. -/
def registro : List Derecho :=
  [ igualdad, vidaEIntegridad, libertadIdeologica, noDeclararSobreCreencias, libertadYSeguridad,
    honorIntimidadEImagen, inviolabilidadDelDomicilio, secretoDeLasComunicaciones,
    residenciaYCirculacion, libertadDeExpresion, libertadDeCreacion, libertadDeCatedra,
    libertadDeInformacion, derechoDeReunion, derechoDeAsociacion, participacionEnAsuntosPublicos,
    accesoAFuncionesYcargosPublicos, tutelaJudicialEfectiva, garantiasProcesales,
    legalidadSancionadora, derechosDelCondenado, educacion, formacionReligiosaYmoralDeLosHijos,
    autonomiaUniversitaria, libertadSindical, derechoDeHuelga, derechoDePeticion, defensaDeEspana,
    contribucionAGastosPublicos, matrimonio, propiedadYHerencia, derechoDeFundacion, trabajo,
    negociacionColectivaLaboral, medidasDeConflictoColectivo, libertadDeEmpresa ]

/-- Todas las entradas del catálogo son artículos del Título I. -/
theorem registro_en_el_titulo_i : registro.all (fun d => d.articulo.enTitulo .i) := by decide

/-- Todas las entradas apuntan a un artículo que existe en la Constitución. -/
theorem registro_ubicado : registro.all (fun d => (ubicacion d.articulo).isSome) := by decide

/-- El catálogo tiene las 36 entradas previstas. -/
theorem registro_completo : registro.length = 36 := by decide

/-- El art. 20.1 reconoce cuatro derechos distintos, y el catálogo los registra los cuatro. -/
theorem libertades_del_art20 :
    (registro.filter (fun d => d.articulo == 20)).length = 4 := by decide

/-- Los únicos preceptos del capítulo que imponen a la vez un derecho y un deber son el art. 30.1
(defender España) y el art. 35.1 (trabajar). -/
theorem derechos_y_deberes :
    (registro.filter (fun d => d.clase == .derechoYDeber)).map (fun d => d.articulo) =
      [30, 35] := by decide

/-- Los derechos que el capítulo reserva literalmente a los españoles, en el orden del catálogo: el 14
(igualdad), el 19 (residencia), los dos del 23 (participación y acceso a cargos), el 29 (petición), el
30 (defensa) y el 35 (trabajo). El art. 13.2 explica la reserva del 23. -/
theorem derechos_reservados_a_espanoles :
    (registro.filter (fun d => d.alcanzaExtranjeros == some false)).map (fun d => d.articulo) =
      [14, 19, 23, 23, 29, 30, 35] := by decide

/-- Las Universidades son titulares de su autonomía (art. 27.10), pero no son personas: la pregunta por
el alcance frente a extranjeros no se plantea y el catálogo la deja abierta. -/
theorem universidades_no_son_personas :
    autonomiaUniversitaria.alcanzaExtranjeros = none := by decide

/-- El bloque de artículos 15 a 29 es exactamente la Sección 1.ª del Capítulo segundo, la que el
art. 168.1 protege con el procedimiento agravado de reforma (ENLACE: CE art. 168.1, `CE.TituloX`). -/
theorem bloque15_29_es_la_seccion_primera :
    ((List.range 15).map (fun i => i + 15)).all (fun a => Articulo.enSeccion a .i 2 1) := by
  decide

/-- El art. 30 abre la Sección 2.ª: la protección agravada del art. 168.1 no alcanza a los arts. 30
a 38. -/
theorem art30_fuera_de_la_seccion_primera : Articulo.enSeccion 30 .i 2 1 = false := by decide

/-- El catálogo sitúa 26 de sus entradas en la Sección 1.ª (arts. 15 a 29), que es el bloque de
protección reforzada. -/
theorem seccion_primera_del_catalogo :
    (registro.filter (fun d => d.enSeccionPrimera)).length = 26 := by decide

/-! ## Propuestas para el núcleo -/

/-
`Clase`, `Titular` y `Derecho`, con `Derecho.enSeccionPrimera` y `Derecho.alcanzaExtranjeros`, son
vocabulario que van a necesitar el Título II (Corona y sucesión), el Título III (participación
política y sufragio), el Título VI (jueces) y la Sección 2.ª del Título I. Deberían subir a
`LeyEspanola/Nucleo/`, junto a `Condicion` del Capítulo primero, para registrarlos una sola vez.

La idea de «título que habilita» (entrada en domicilio, intervención de comunicaciones, secuestro,
disolución de asociaciones) se repite cuatro veces aquí con la misma forma: un tipo inductivo con la
lista cerrada de títulos y un predicado de admisión. Merece un `Nucleo/Titulos.lean` genérico.
-/

end LeyEspanola.CE.TituloI.Capitulo2
