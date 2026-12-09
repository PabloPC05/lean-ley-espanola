/-!
# Tipos de norma

Las clases de normas del ordenamiento que la Constitución menciona en varios sitios.
-/

namespace LeyEspanola

/-- Clase de norma jurídica. -/
inductive TipoNorma where
  | constitucion
  | leyOrganica
  | leyOrdinaria
  | decretoLey
  | decretoLegislativo
  | estatutoAutonomia
  | leyAutonomica
  /-- El decreto con que el Gobierno declara el estado de alarma o el de excepción del art. 116, y el
  acto del Congreso que autoriza la prórroga o declara el estado de sitio. -/
  | decretoDeEstadoExcepcional
  | tratadoInternacional
  | reglamentoParlamentario
  /-- El Reglamento de la Asamblea legislativa de una Comunidad Autónoma. -/
  | reglamentoDeAsambleaAutonomica
  | reglamento
  deriving Repr, DecidableEq

/-- Normas con rango de ley (las que puede enjuiciar el Tribunal Constitucional por la vía del
recurso y la cuestión de inconstitucionalidad, art. 161.1.a y 163).

El decreto de declaración de un estado del art. 116 entra aquí aunque su forma sea la de un real
decreto: el Tribunal Constitucional le reconoce «rango o valor de ley».
Interpretación: el rango de ley de los actos del art. 116 se toma de la doctrina del Tribunal
Constitucional y no de su forma, porque el texto constitucional no califica el decreto de alarma.
Caso: el recurso de inconstitucionalidad de 52 diputados contra el Real Decreto 463/2020, de 14 de
marzo, que el Tribunal admitió y resolvió por la STC 148/2021, no cabría si el decreto de alarma no
tuviera valor de ley, porque la Orden ministerial que lo desarrollaba se declaró inadmisible por no
tenerlo.
Fuente: Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116), que
cita el ATC 7/2012 y la STC 83/2016: «aunque formalizada mediante decreto del Consejo de Ministros,
la decisión de declarar el estado de alarma [...] debe entenderse que queda configurada en nuestro
ordenamiento como una decisión o disposición con rango o valor de ley [...] En otras palabras, son
actos objeto de control de constitucionalidad»; STC 148/2021 y STC 183/2021, que resolvieron sendos
recursos de inconstitucionalidad contra decretos de alarma. -/
def TipoNorma.rangoDeLey : TipoNorma → Bool
  | .leyOrganica | .leyOrdinaria | .decretoLey | .decretoLegislativo
  | .estatutoAutonomia | .leyAutonomica | .decretoDeEstadoExcepcional => true
  | .constitucion | .tratadoInternacional | .reglamentoParlamentario
  | .reglamentoDeAsambleaAutonomica | .reglamento => false

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure CriteriosNormas where
  /-- Art. 116 y reservas de ley (arts. 11.1, 53.1…): ¿puede el decreto con que se declara el estado de
  alarma o de excepción cumplir una reserva de ley? `false` = no: tiene «rango o valor de ley» a
  efectos de su control y de su fuerza frente a las leyes, pero no es la fuente con la que el Gobierno
  regula con carácter general una materia reservada (lectura adoptada por defecto, por cautela: ninguna
  fuente admitida dice que pueda); `true` = sí, porque la doctrina lo equipara a la ley.
  Caso: un real decreto de declaración del estado de alarma limita con carácter general el ejercicio de
  un derecho del Capítulo segundo (art. 53.1, «sólo por ley»): con `false` no cumple la reserva; con
  `true` sí la cumple, aunque la STC 148/2021 le impida suspender derechos fundamentales.
  Fuente: Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116): el ATC
  7/2012 y la STC 83/2016 lo configuran como «una decisión o disposición con rango o valor de ley», de
  «valor normativo equiparable, por su contenido y efectos, al de las leyes y normas asimilables»
  «cuya aplicación puede excepcionar, suspender o modificar durante el estado de alarma»; la STC
  148/2021 impide con él «la suspensión de la vigencia de un concreto derecho fundamental». La
  Sinopsis no dice si puede regular una materia reservada a la ley: la cuestión queda abierta. LO
  4/1981, arts. 1 y 6 (fuentes/es/BOE-A-1981-12774.md), acotan su contenido a la situación excepcional. -/
  decretoDeEstadoSatisfaceReserva : Bool := false
  deriving Repr, DecidableEq

/-- ¿Puede esta norma cumplir una reserva de ley («sólo por ley», «la ley regulará», «mediante
ley»)? Las de rango de ley y, según `CriteriosNormas.decretoDeEstadoSatisfaceReserva`, el decreto con
que se declara un estado del art. 116 (por defecto, no).
`rangoDeLey` (objeto del control del art. 161.1.a) y esta función (fuente apta para una reserva) se
separan porque el Tribunal Constitucional da al decreto «rango o valor de ley» y la Sinopsis no dice si
basta para una reserva; la decisión es un criterio, no un hecho del texto.
Caso: un decreto-ley sí cuenta como ley, con los límites del art. 86.1; un real decreto de declaración
del estado de alarma cuenta o no según el criterio. -/
def TipoNorma.satisfaceReservaDeLey (t : TipoNorma) (c : CriteriosNormas := {}) : Bool :=
  t.rangoDeLey && (t != .decretoDeEstadoExcepcional || c.decretoDeEstadoSatisfaceReserva)

example : TipoNorma.decretoDeEstadoExcepcional.rangoDeLey = true := by decide
example : TipoNorma.decretoDeEstadoExcepcional.satisfaceReservaDeLey = false := by decide
/-- Con la lectura que equipara el decreto de estado a la ley, sí la cumple. -/
example : TipoNorma.decretoDeEstadoExcepcional.satisfaceReservaDeLey
    { decretoDeEstadoSatisfaceReserva := true } = true := by decide
example : TipoNorma.decretoLey.satisfaceReservaDeLey = true := by decide
example : TipoNorma.reglamento.satisfaceReservaDeLey = false := by decide

/-- Lo que cumple una reserva de ley tiene rango de ley, sea cual sea el criterio. -/
theorem TipoNorma.rangoDeLey_de_satisfaceReserva {t : TipoNorma} {c : CriteriosNormas}
    (h : t.satisfaceReservaDeLey c = true) :
    t.rangoDeLey = true := by
  cases t <;> simp_all [TipoNorma.satisfaceReservaDeLey, TipoNorma.rangoDeLey]

/-- El decreto de estado cumple una reserva de ley exactamente si se adopta la lectura que lo equipara
a la ley: el resultado depende del criterio y de nada más. -/
theorem TipoNorma.decretoDeEstado_satisfaceReserva_sii (c : CriteriosNormas) :
    TipoNorma.decretoDeEstadoExcepcional.satisfaceReservaDeLey c = true ↔
      c.decretoDeEstadoSatisfaceReserva = true := by
  simp [TipoNorma.satisfaceReservaDeLey, TipoNorma.rangoDeLey]

end LeyEspanola
