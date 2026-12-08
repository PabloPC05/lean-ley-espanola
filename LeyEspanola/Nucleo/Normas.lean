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

/-- ¿Puede esta norma cumplir una reserva de ley («sólo por ley», «la ley regulará», «mediante
ley»)? Las de rango de ley, salvo el decreto con que se declara un estado del art. 116.
Interpretación: el decreto de alarma o de excepción tiene «rango o valor de ley» a efectos de su
control por el Tribunal Constitucional, pero no es una fuente con la que el Gobierno pueda
desarrollar las materias reservadas a la ley: su contenido lo acota la LO 4/1981 y se limita a la
situación excepcional. Por eso `rangoDeLey` (objeto del control del art. 161.1.a) y esta función
(fuente apta para una reserva) se separan.
Caso: un real decreto de declaración del estado de alarma no puede regular con carácter general la
adquisición de la nacionalidad (art. 11.1, «de acuerdo con lo establecido por la ley») ni el
ejercicio de un derecho del Capítulo segundo (art. 53.1); un decreto-ley sí cuenta como ley, con los
límites del art. 86.1.
Fuente: Sinopsis del art. 116 (https://constitucion.congreso.es/detalle-articulo?numero=116), que
cita el ATC 7/2012 y la STC 83/2016 para el «rango o valor de ley» del decreto de alarma «a efectos
de control»; LO 4/1981, arts. 1 y 6 (fuentes/es/BOE-A-1981-12774.md), que acotan su contenido. La
exclusión como fuente de las reservas es lectura del modelo: no encontrada en las fuentes admitidas
como regla expresa. -/
def TipoNorma.satisfaceReservaDeLey (t : TipoNorma) : Bool :=
  t.rangoDeLey && t != .decretoDeEstadoExcepcional

example : TipoNorma.decretoDeEstadoExcepcional.rangoDeLey = true := by decide
example : TipoNorma.decretoDeEstadoExcepcional.satisfaceReservaDeLey = false := by decide
example : TipoNorma.decretoLey.satisfaceReservaDeLey = true := by decide
example : TipoNorma.reglamento.satisfaceReservaDeLey = false := by decide

/-- Lo que cumple una reserva de ley tiene rango de ley. -/
theorem TipoNorma.rangoDeLey_de_satisfaceReserva {t : TipoNorma} (h : t.satisfaceReservaDeLey = true) :
    t.rangoDeLey = true := by
  cases t <;> simp_all [TipoNorma.satisfaceReservaDeLey, TipoNorma.rangoDeLey]

end LeyEspanola
