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

end LeyEspanola
