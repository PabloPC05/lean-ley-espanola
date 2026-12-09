import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.Listas
import LeyEspanola.Nucleo.Personas
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.Nucleo.Quorum
import LeyEspanola.Nucleo.Sufragio
import LeyEspanola.Nucleo.TribunalConstitucional
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloPreliminar
import LeyEspanola.CE.TituloI.Capitulo1
import LeyEspanola.CE.TituloI.Capitulo2
import LeyEspanola.CE.TituloI.Capitulo3
import LeyEspanola.CE.TituloI.Capitulo4
import LeyEspanola.CE.TituloI.Capitulo5
import LeyEspanola.CE.TituloII
import LeyEspanola.CE.TituloIII.Camaras
import LeyEspanola.CE.TituloIII.Leyes
import LeyEspanola.CE.TituloIII.Tratados
import LeyEspanola.CE.TituloX

/-!
# Pruebas adversariales A (Título preliminar, Título I, Título II, Título III y Título X)

Casos escritos de forma independiente de los `example` de cada módulo: el resultado esperado sale del
texto oficial (`scripts/norma.py`), de las leyes de desarrollo de `fuentes/es/`, de la Sinopsis del
Congreso o de un hecho público que se cita en el comentario de cada caso. Aquí solo van los casos
que el modelo resuelve bien; los que resuelve mal están en `revision/adversariales-A.md`.

Contiene: umbrales exactos de mayorías (175/176, 3/5 de 265, 2/3 de 350), plazos exactos (15 días de
la sanción, 20 días urgentes, 25 y 30-60 días electorales), listas vacías y cero miembros, los
límites de sección (art. 14/15, 29/30, 30.1/30.2), las reformas de 1992, 2011 y 2024, el
referéndum de 1986, la STC 148/2021 (el estado de alarma no suspende derechos), el voto de los
extranjeros en las municipales (13.2 con la LOREG), el orden de sucesión a la Corona, el ejemplo
práctico de la LOREG (art. 163.1) y propiedades generales como teoremas.
-/

namespace LeyEspanola.Pruebas.AdversarialesA


namespace A1

open LeyEspanola
open LeyEspanola.CE.TituloX

-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : ¬ Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 175, enContra := 175 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 176, enContra := 174 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : ¬ Mayoria.absoluta.Alcanza { miembros := 265, aFavor := 132, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : Mayoria.absoluta.Alcanza { miembros := 265, aFavor := 133, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : Mayoria.tresQuintos.Alcanza { miembros := 265, aFavor := 159, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : ¬ Mayoria.tresQuintos.Alcanza { miembros := 265, aFavor := 158, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : Mayoria.tresQuintos.Alcanza { miembros := 266, aFavor := 160, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : ¬ Mayoria.tresQuintos.Alcanza { miembros := 266, aFavor := 159, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : Mayoria.dosTercios.Alcanza { miembros := 265, aFavor := 177, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : ¬ Mayoria.dosTercios.Alcanza { miembros := 265, aFavor := 176, enContra := 0 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : ¬ Mayoria.simple.Alcanza { miembros := 350, aFavor := 100, enContra := 100 } := by decide
-- CE 79.2 y 167: absoluta = más de la mitad de los miembros (176 de 350, 133 de 265); tres quintos y dos tercios con redondeo hacia arriba (3/5 de 265 = 159; 2/3 de 350 = 233,33 y de 265 = 176,67)
example : Mayoria.simple.Alcanza { miembros := 350, aFavor := 1, enContra := 0, abstenciones := 300 } := by decide
-- CE 79.2: sin miembros no puede haber mayoría absoluta; la absoluta exige más de la mitad
example : ¬ Mayoria.absoluta.Alcanza { miembros := 0, aFavor := 0, enContra := 0 } := by decide
-- CE 79.1 y RC art. 79.1: quórum = mayoría de los miembros; no puede haber más presentes que miembros
example : ¬ { miembros := 350, aFavor := 175, enContra := 0 : Votacion }.ConQuorum := by decide
-- CE 79.1 y RC art. 79.1: quórum = mayoría de los miembros; no puede haber más presentes que miembros
example : { miembros := 350, aFavor := 176, enContra := 0 : Votacion }.ConQuorum := by decide
-- CE 79.1 y RC art. 79.1: quórum = mayoría de los miembros; no puede haber más presentes que miembros
example : ¬ { miembros := 350, aFavor := 400, enContra := 0 : Votacion }.ConQuorum := by decide

def prop (l : List Nat) : Propuesta := { articulos := l }
-- Reforma de 1992 (art. 13.2) por el art. 167 (DTC 1/1992; es.wikipedia.org Reforma constitucional española de 1992)
example : procedimiento (prop [13]) = .ordinario := by decide
-- Reforma de 2011 (art. 135) por el art. 167 (es.wikipedia.org Reforma constitucional española de 2011)
example : procedimiento (prop [135]) = .ordinario := by decide
-- Reforma de 2024 (art. 49) por el art. 167 (es.wikipedia.org Reforma constitucional española de 2024)
example : procedimiento (prop [49]) = .ordinario := by decide
-- CE 168.1: el art. 14 está en el Cap. II pero fuera de la Sección 1.ª (arts. 15-29)
example : procedimiento (prop [14]) = .ordinario := by decide
-- CE 168.1: arts. 15 a 29 = Sección 1.ª del Cap. II
example : procedimiento (prop [15]) = .agravado := by decide
-- CE 168.1: arts. 15 a 29 = Sección 1.ª del Cap. II
example : procedimiento (prop [29]) = .agravado := by decide
-- CE 168.1: el art. 30 abre la Sección 2.ª
example : procedimiento (prop [30]) = .ordinario := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [10]) = .ordinario := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [1]) = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [9]) = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [56]) = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [65]) = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [66]) = .ordinario := by decide
-- CE 168.1: el Título X no figura entre las partes protegidas (lectura literal)
example : procedimiento (prop [168]) = .ordinario := by decide
-- CE 168.1: el Título X no figura entre las partes protegidas (lectura literal)
example : procedimiento (prop [167]) = .ordinario := by decide
-- CE 168.1: el Título X no figura entre las partes protegidas (lectura literal)
example : procedimiento (prop [169]) = .ordinario := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento ({ total := true } : Propuesta) = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop []) = .ordinario := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [13, 135, 15]) = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [13, 135, 14]) = .ordinario := by decide
-- CE 168.1: el Título X no figura entre las partes protegidas (lectura literal)
example : procedimiento (prop [168]) { reformaDel168PorEl168 := true } = .agravado := by decide
-- CE 168.1 (Título preliminar, Cap. II Sec. 1.ª del Título I y Título II) y CE 167 (resto); scripts/norma.py articulo 168
example : procedimiento (prop [200]) = .ordinario := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : PuedeIniciar .asambleaAutonomica := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : ¬ PuedeIniciar .popular := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : PuedeIniciar .senado := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : ¬ PuedeIniciarseEn { guerra := false, estado := some .alarma } := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : ¬ PuedeIniciarseEn { guerra := true } := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : PuedeIniciarseEn {} := by decide
-- CE 166 (iniciativa conforme al art. 87.1 y 87.2, no la popular) y CE 169 (guerra o cualquier estado del art. 116)
example : ¬ PuedeIniciarseEn { estado := some .sitio } := by decide
def vc (m a c : Nat) : Votacion := { miembros := m, aFavor := a, enContra := c }
-- CE 167.1: tres quintos de 350 = 210
example : AprobadaOrdinaria ⟨vc 350 210 140, vc 265 159 106⟩ := by decide
-- CE 167.1: tres quintos de 350 = 210
example : ¬ AprobadaOrdinaria ⟨vc 350 209 141, vc 265 159 106⟩ := by decide
-- CE 167.1: tres quintos de 350 = 210
example : ¬ AprobadaOrdinaria ⟨vc 350 210 140, vc 265 158 107⟩ := by decide
-- CE 167.1 y 167.2: tres quintos de cada Cámara o, en su defecto, absoluta del Senado y dos tercios del Congreso
example : AprobadaOrdinaria ⟨vc 350 234 116, vc 265 133 132⟩ := by decide
-- CE 167.1 y 167.2: tres quintos de cada Cámara o, en su defecto, absoluta del Senado y dos tercios del Congreso
example : ¬ AprobadaOrdinaria ⟨vc 350 233 117, vc 265 133 132⟩ := by decide
-- CE 167.1 y 167.2: tres quintos de cada Cámara o, en su defecto, absoluta del Senado y dos tercios del Congreso
example : ¬ AprobadaOrdinaria ⟨vc 350 234 116, vc 265 132 133⟩ := by decide
-- Reforma de 2011: Congreso 316 a favor y 5 en contra de 321 votantes; Senado 233 y 3 de 236 (es.wikipedia.org Reforma constitucional española de 2011); miembros: 350 y 266 de ejemplo
example : AprobadaOrdinaria ⟨vc 350 316 5, vc 266 233 3⟩ := by decide
-- Reforma de 1992: Congreso 332-0 (22-7-1992), Senado 236 a favor, 1 en contra y 1 abstención (es.wikipedia.org Reforma constitucional española de 1992); 255 senadores = 153 votos de 3/5
example : AprobadaOrdinaria ⟨vc 350 332 0, vc 255 236 1⟩ := by decide
-- Reforma de 2024: Congreso 312 a favor (18-1-2024); Senado 254 a favor y 3 en contra (25-1-2024) (es.wikipedia.org Reforma constitucional española de 2024)
example : AprobadaOrdinaria ⟨vc 350 312 0, vc 265 254 3⟩ := by decide
def sol (cam : Camara) (s m d : Nat) : SolicitudReferendum := { camara := cam, solicitantes := s, miembros := m, dias := d }
-- CE 167.3 y RS art. 157: una décima parte de los miembros de cualquiera de las Cámaras en quince días (10 % de 350 = 35; de 265 = 26,5, luego 27)
example : (sol .congreso 35 350 15).Valida := by decide
-- CE 167.3 y RS art. 157: una décima parte de los miembros de cualquiera de las Cámaras en quince días (10 % de 350 = 35; de 265 = 26,5, luego 27)
example : ¬ (sol .congreso 34 350 15).Valida := by decide
-- CE 167.3 y RS art. 157: una décima parte de los miembros de cualquiera de las Cámaras en quince días (10 % de 350 = 35; de 265 = 26,5, luego 27)
example : ¬ (sol .congreso 35 350 16).Valida := by decide
-- CE 167.3 y RS art. 157: una décima parte de los miembros de cualquiera de las Cámaras en quince días (10 % de 350 = 35; de 265 = 26,5, luego 27)
example : (sol .senado 27 265 0).Valida := by decide
-- CE 167.3 y RS art. 157: una décima parte de los miembros de cualquiera de las Cámaras en quince días (10 % de 350 = 35; de 265 = 26,5, luego 27)
example : ¬ (sol .senado 26 265 0).Valida := by decide
-- CE 167.3 y RS art. 157: una décima parte de los miembros de cualquiera de las Cámaras en quince días (10 % de 350 = 35; de 265 = 26,5, luego 27)
example : (sol .senado 27 265 15).Valida := by decide
def tramA (fs : Nat) (disol ref : Bool) : TramiteAgravado :=
  { principio := ⟨vc 350 234 116, vc 265 177 88⟩, disolucion := disol,
    ratificacionCongreso := vc 350 140 100, ratificacionSenado := vc 265 fs (265 - fs),
    texto := ⟨vc 350 234 116, vc 265 177 88⟩, referendum := ref }
-- CE 168.1-168.3: ratificación (RS art. 159: absoluta del Senado de 265 = 133), disolución y referéndum obligatorios
example : (tramA 133 true true).Aprobada := by decide
-- CE 168.1-168.3: ratificación (RS art. 159: absoluta del Senado de 265 = 133), disolución y referéndum obligatorios
example : ¬ (tramA 132 true true).Aprobada := by decide
-- CE 168.1-168.3: ratificación (RS art. 159: absoluta del Senado de 265 = 133), disolución y referéndum obligatorios
example : ¬ (tramA 133 false true).Aprobada := by decide
-- CE 168.1-168.3: ratificación (RS art. 159: absoluta del Senado de 265 = 133), disolución y referéndum obligatorios
example : ¬ (tramA 133 true false).Aprobada := by decide
-- CE 168.1-168.3: ratificación (RS art. 159: absoluta del Senado de 265 = 133), disolución y referéndum obligatorios
example : (tramA 133 true false).AprobadaPorCortes := by decide


end A1


namespace A2

open LeyEspanola
open LeyEspanola.CE.TituloIII.Camaras

def vc (m a c : Nat) : Votacion := { miembros := m, aFavor := a, enContra := c }

-- CE 68.1: mínimo de 300 y máximo de 400 Diputados
example : ¬ ComposicionCongreso 299 := by decide
-- CE 68.1: mínimo de 300 y máximo de 400 Diputados
example : ComposicionCongreso 300 := by decide
-- CE 68.1: mínimo de 300 y máximo de 400 Diputados
example : ComposicionCongreso 400 := by decide
-- CE 68.1: mínimo de 300 y máximo de 400 Diputados
example : ¬ ComposicionCongreso 401 := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ¬ ({ finMandato := 0, elecciones := 29, convocatoria := 40 } : CalendarioElectoral).EleccionesEnPlazo := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ({ finMandato := 0, elecciones := 30, convocatoria := 40 } : CalendarioElectoral).EleccionesEnPlazo := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ({ finMandato := 0, elecciones := 60, convocatoria := 70 } : CalendarioElectoral).EleccionesEnPlazo := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ¬ ({ finMandato := 0, elecciones := 61, convocatoria := 70 } : CalendarioElectoral).EleccionesEnPlazo := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ({ finMandato := 0, elecciones := 30, convocatoria := 55 } : CalendarioElectoral).ConvocatoriaEnPlazo := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ¬ ({ finMandato := 0, elecciones := 30, convocatoria := 56 } : CalendarioElectoral).ConvocatoriaEnPlazo := by decide
-- CE 68.6: elecciones entre los 30 y los 60 días desde el fin del mandato; Congreso convocado dentro de los 25 días siguientes
example : ¬ ({ finMandato := 0, elecciones := 30, convocatoria := 29 } : CalendarioElectoral).ConvocatoriaEnPlazo := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresElectos 47 false = 208 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresElectos 47 true = 209 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresQueElige .provincia = 4 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresQueElige (.islaMayor .tenerife) = 3 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresQueElige (.islaMenor .laGomera) = 1 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresQueElige .ceuta = 2 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 999999 = 1 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 1000000 = 2 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 0 = 1 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 2000000 = 3 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 6700000 = 7 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 6700000 { fraccionDeMillonCuentaComoMillon := true } = 8 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 1000000 { fraccionDeMillonCuentaComoMillon := true } = 2 := by decide
-- CE 69.2-69.5 y LOREG art. 165: 208 senadores electos (47 provincias peninsulares x 4 + 9 + 7 + 4); uno más por cada millón de habitantes
example : senadoresAutonomicos 1000001 { fraccionDeMillonCuentaComoMillon := true } = 3 := by decide
-- CE art. 67 (texto oficial: scripts/norma.py articulo 67)
example : ¬ ({ diputado := true, senador := true } : Cargos).Compatible := by decide
-- CE art. 67 (texto oficial: scripts/norma.py articulo 67)
example : ¬ ({ diputado := true, parlamentarioAutonomico := true } : Cargos).Compatible := by decide
-- CE art. 67 (texto oficial: scripts/norma.py articulo 67)
example : ({ senador := true, parlamentarioAutonomico := true } : Cargos).Compatible := by decide
-- CE art. 67 (texto oficial: scripts/norma.py articulo 67)
example : ({ diputado := true } : Cargos).Compatible := by decide
-- CE art. 70 (texto oficial: scripts/norma.py articulo 70)
example : esInelegible .altoCargoDeLaAdministracion false := by decide
-- CE art. 70 (texto oficial: scripts/norma.py articulo 70)
example : ¬ esInelegible .altoCargoDeLaAdministracion true := by decide
-- CE art. 70 (texto oficial: scripts/norma.py articulo 70)
example : esInelegible .juezOFiscalEnActivo true := by decide
-- CE art. 70 (texto oficial: scripts/norma.py articulo 70)
example : LeyElectoralConforme causasNecesarias := by decide
-- CE art. 70 (texto oficial: scripts/norma.py articulo 70)
example : ¬ LeyElectoralConforme [.tribunalConstitucional, .defensorDelPueblo] := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ¬ ({ esOpinion := true, enEjercicioDeSusFunciones := true } : Actuacion).Perseguible := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ({ esOpinion := true, enEjercicioDeSusFunciones := false } : Actuacion).Perseguible := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ({ esOpinion := false, enEjercicioDeSusFunciones := true } : Actuacion).Perseguible := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ({ medida := .detencion, flagranteDelito := true } : Inmunidad).Conforme := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ¬ ({ medida := .detencion, flagranteDelito := false, autorizadaPorLaCamara := true } : Inmunidad).Conforme := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ¬ ({ medida := .procesamiento, flagranteDelito := true, autorizadaPorLaCamara := false } : Inmunidad).Conforme := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ({ medida := .procesamiento, autorizadaPorLaCamara := true } : Inmunidad).Conforme := by decide
-- CE art. 71 (texto oficial: scripts/norma.py articulo 71)
example : ({ medida := .procesamiento, enPeriodoDeMandato := false } : Inmunidad).Conforme := by decide
-- CE art. 72 (texto oficial: scripts/norma.py articulo 72)
example : ¬ ({ votacion := vc 350 175 175 } : AprobacionReglamento).Valida := by decide
-- CE art. 72 (texto oficial: scripts/norma.py articulo 72)
example : ({ votacion := vc 350 176 174 } : AprobacionReglamento).Valida := by decide
-- CE art. 72 (texto oficial: scripts/norma.py articulo 72)
example : ¬ ({ votacion := vc 350 200 0, votacionFinalSobreLaTotalidad := false } : AprobacionReglamento).Valida := by decide
-- CE 73.2: mayoría absoluta de los miembros de cualquiera de las Cámaras (176 de 350; 133 de 265)
example : ¬ ({ solicitante := .mayoriaAbsolutaDeUnaCamara .congreso, firmantes := 175, miembrosDeLaCamara := 350 } : PeticionSesion).Valida := by decide
-- CE 73.2: mayoría absoluta de los miembros de cualquiera de las Cámaras (176 de 350; 133 de 265)
example : ({ solicitante := .mayoriaAbsolutaDeUnaCamara .congreso, firmantes := 176, miembrosDeLaCamara := 350 } : PeticionSesion).Valida := by decide
-- CE 73.2: mayoría absoluta de los miembros de cualquiera de las Cámaras (176 de 350; 133 de 265)
example : ¬ ({ solicitante := .mayoriaAbsolutaDeUnaCamara .senado, firmantes := 132, miembrosDeLaCamara := 265 } : PeticionSesion).Valida := by decide
-- CE 73.2: mayoría absoluta de los miembros de cualquiera de las Cámaras (176 de 350; 133 de 265)
example : ({ solicitante := .mayoriaAbsolutaDeUnaCamara .senado, firmantes := 133, miembrosDeLaCamara := 265 } : PeticionSesion).Valida := by decide
-- CE 73.2: mayoría absoluta de los miembros de cualquiera de las Cámaras (176 de 350; 133 de 265)
example : ¬ ({ solicitante := .mayoriaAbsolutaDeUnaCamara .senado, firmantes := 0, miembrosDeLaCamara := 0 } : PeticionSesion).Valida := by decide
-- CE 73.2: mayoría absoluta de los miembros de cualquiera de las Cámaras (176 de 350; 133 de 265)
example : ({ solicitante := .gobierno } : PeticionSesion).Valida := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .enero = false := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .febrero = true := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .junio = true := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .julio = false := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .agosto = false := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .septiembre = true := by decide
-- CE 73.1: períodos de septiembre a diciembre y de febrero a junio
example : enPeriodoOrdinario .diciembre = true := by decide
-- CE art. 74 (texto oficial: scripts/norma.py articulo 74)
example : requiereSesionConjunta (.corona .sucesionEnLaCorona) = true := by decide
-- CE art. 74 (texto oficial: scripts/norma.py articulo 74)
-- La decisión del art. 94.1 no es una competencia de la Corona: va por separado, sin sesión conjunta.
example : requiereSesionConjunta (.acuerdoEntreCamaras .tratados) = false := by decide
-- CE art. 74 (texto oficial: scripts/norma.py articulo 74)
example : requiereSesionConjunta .legislativo = false := by decide
-- CE art. 74 (texto oficial: scripts/norma.py articulo 74)
example : camaraQueInicia .tratados = .congreso := by decide
-- CE art. 74 (texto oficial: scripts/norma.py articulo 74)
example : camaraQueInicia .fondoDeCompensacion = .senado := by decide
-- CE art. 75 (texto oficial: scripts/norma.py articulo 75)
example : exceptuadoDeDelegacion .leyOrganica = true := by decide
-- CE art. 75 (texto oficial: scripts/norma.py articulo 75)
example : exceptuadoDeDelegacion .leyOrdinaria = false := by decide
-- CE art. 75 (texto oficial: scripts/norma.py articulo 75)
example : ¬ ({ texto := .presupuestosGeneralesDelEstado } : Delegacion).AprobablePorComision := by decide
-- CE art. 75 (texto oficial: scripts/norma.py articulo 75)
example : ({ texto := .leyOrdinaria } : Delegacion).AprobablePorComision := by decide
-- CE art. 75 (texto oficial: scripts/norma.py articulo 75)
example : ¬ ({ texto := .leyOrdinaria, recabadoPorElPleno := true } : Delegacion).AprobablePorComision := by decide
-- CE art. 76 (texto oficial: scripts/norma.py articulo 76)
example : ¬ ComisionInvestigacion.PuedeAdoptar {} .vincularATribunales := by decide
-- CE 78.1: mínimo de veintiún miembros en proporción a la importancia numérica de los grupos
example : ({ miembros := 21, repartoPorGrupos := [(130, 12), (100, 9)] } : DiputacionPermanente).ComposicionValida := by decide
-- CE 78.1: mínimo de veintiún miembros en proporción a la importancia numérica de los grupos
example : ¬ ({ miembros := 20, repartoPorGrupos := [(130, 11), (100, 9)] } : DiputacionPermanente).ComposicionValida := by decide
-- CE 78.1: mínimo de veintiún miembros en proporción a la importancia numérica de los grupos
example : ¬ ({ miembros := 21, repartoPorGrupos := [(130, 9), (100, 12)] } : DiputacionPermanente).ComposicionValida := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ({ votacion := vc 350 176 0 } : Acuerdo).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ¬ ({ votacion := vc 350 100 0 } : Acuerdo).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ¬ ({ votacion := vc 350 176 0, reunidaReglamentariamente := false } : Acuerdo).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ({ votacion := vc 350 176 0, mayoriaEspecial := some .absoluta } : Acuerdo).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ¬ ({ votacion := { miembros := 350, aFavor := 100, enContra := 80, abstenciones := 0 }, mayoriaEspecial := some .tresQuintos } : Acuerdo).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ¬ ({ votacion := { miembros := 350, aFavor := 1, enContra := 0 } } : Acuerdo).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ¬ ({ titular := 1, emisor := 2 } : VotoEmitido).Valido := by decide
-- CE 79.1-79.3 y RC art. 79: reunión reglamentaria, quórum, mayoría simple de los presentes, voto personal e indelegable
example : ({ titular := 1, emisor := 1 } : VotoEmitido).Valido := by decide
-- CE 80: sesiones públicas salvo acuerdo por mayoría absoluta o conforme al Reglamento
example : ({ publica := false, acuerdoDeSesionSecreta := vc 350 176 0 } : SesionPlenaria).Conforme := by decide
-- CE 80: sesiones públicas salvo acuerdo por mayoría absoluta o conforme al Reglamento
example : ¬ ({ publica := false, acuerdoDeSesionSecreta := vc 350 175 0 } : SesionPlenaria).Conforme := by decide
-- RC art. 79.1 y Sinopsis del art. 79: mayoría simple de los presentes, sin contar abstenciones
example : mayoriaDeLosPresentes (vc 350 90 0) := by decide
-- CE 74.2: mayoría de cada una de las Cámaras
example : ({ votacion := ⟨vc 350 100 80, vc 265 100 80⟩ } : TramiteAcuerdo).Aprobado := by decide
-- CE 74.2: mayoría de cada una de las Cámaras
example : ¬ ({ votacion := ⟨vc 350 100 80, vc 265 80 100⟩ } : TramiteAcuerdo).Aprobado := by decide
-- CE 68.4 y 69.6: cuatro años desde la elección o hasta el día de la disolución
example : (MandatoCamara.fin 365 { eleccion := 0 }) = 1460 := by decide
-- CE 68.4 y 69.6: cuatro años desde la elección o hasta el día de la disolución
example : (MandatoCamara.fin 365 { eleccion := 0, disuelta := true, disolucion := 100 }) = 100 := by decide
-- CE 68.4 y 69.6: cuatro años desde la elección o hasta el día de la disolución
example : (MandatoCamara.fin 365 { eleccion := 0, disuelta := true, disolucion := 2000 }) = 1460 := by decide
-- CE 68.5: electores y elegibles los españoles en pleno uso de sus derechos políticos
example : ¬ ({ espanol := false } : Persona).PuedeVotar := by decide
-- CE 68.5: electores y elegibles los españoles en pleno uso de sus derechos políticos
example : ¬ ({ espanol := true, plenoUsoDerechosPoliticos := false } : Persona).PuedeVotar := by decide
-- CE 68.5: electores y elegibles los españoles en pleno uso de sus derechos políticos
example : ({ espanol := true, resideEnElExtranjero := true } : Persona).PuedeVotar := by decide


end A2


namespace A3

open LeyEspanola
open LeyEspanola.CE.TituloIII.Leyes

def vc (m a c : Nat) : Votacion := { miembros := m, aFavor := a, enContra := c }

-- CE 81.2: mayoría absoluta del Congreso en una votación final sobre el conjunto
example : AprobadaLeyOrganica ⟨vc 350 176 174, true⟩ := by decide
-- CE 81.2: mayoría absoluta del Congreso en una votación final sobre el conjunto
example : ¬ AprobadaLeyOrganica ⟨vc 350 175 0, true⟩ := by decide
-- CE 81.2: mayoría absoluta del Congreso en una votación final sobre el conjunto
example : ¬ AprobadaLeyOrganica ⟨vc 350 300 0, false⟩ := by decide
-- CE 81.2: mayoría absoluta del Congreso en una votación final sobre el conjunto
example : ¬ VetoLevantadoEnLeyOrganica (vc 350 175 0) := by decide
-- CE 81.2: mayoría absoluta del Congreso en una votación final sobre el conjunto
example : VetoLevantadoEnLeyOrganica (vc 350 176 0) := by decide
-- CE art. 83 (texto oficial: scripts/norma.py articulo 83)
example : ¬ ({ autorizaModificarLaPropiaLeyDeBases := true } : LeyDeBases).Conforme := by decide
-- CE art. 83 (texto oficial: scripts/norma.py articulo 83)
example : ¬ ({ facultaNormasRetroactivas := true } : LeyDeBases).Conforme := by decide
-- CE art. 83 (texto oficial: scripts/norma.py articulo 83)
example : ({} : LeyDeBases).Conforme := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : delegacionTipica.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with destinatario := .consejoEstado }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with expresa := false }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with plazo := none }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with plazo := some (Plazo.dias 0) }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with subdelega := true }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with materia := .organica .regimenElectoralGeneral }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with ley := .leyOrdinaria }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with leyDeBases := { facultaNormasRetroactivas := true } }.Valida := by decide
-- CE art. 82 (texto oficial: scripts/norma.py articulo 82)
example : ¬ { delegacionTipica with agotada := true }.PuedeDictar := by decide
-- CE art. 85 (texto oficial: scripts/norma.py articulo 85)
example : TituloQueCorresponde true = some .decretoLegislativo := by decide
-- CE art. 85 (texto oficial: scripts/norma.py articulo 85)
example : TituloQueCorresponde false = none := by decide
def dl (arts : List Nat) : DecretoLey :=
  { urgenteNecesidad := true, dias := 0,
    ambito := { articulos := arts, regimenGeneralDeUnDerechoDelTituloI := true } }
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : (dl [135]).Permitido := by decide   -- Titulo VII
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : ¬ (dl [23]).Permitido := by decide
-- CE 86.1: mencionar un precepto del Título VIII (art. 148) no veda el decreto-ley; el límite pide alterar de modo directo y positivo el régimen competencial (SSTC 18/2016, FJ 6 b, y 81/2015, FJ 6 b)
example : (dl [148]).Permitido := by decide
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : (dl [86]).Permitido := by decide
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : ¬ ({ dl [] with urgenteNecesidad := false } : DecretoLey).Permitido := by decide
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : ¬ ({ dl [] with ambito := { institucionesBasicas := true } } : DecretoLey).Permitido := by decide
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : ¬ ({ dl [] with ambito := { derechoElectoralGeneral := true } } : DecretoLey).Permitido := by decide
-- CE 86.1: extraordinaria y urgente necesidad; materias vedadas (instituciones básicas, Título I, régimen autonómico, Derecho electoral general)
example : ¬ ({ dl [] with ambito := { regimenAutonomico := true } } : DecretoLey).Permitido := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ({ dl [] with dias := 30 } : DecretoLey).DentroDelPlazo := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ ({ dl [] with dias := 43 } : DecretoLey).DentroDelPlazo := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ ({ dl [] with dias := 0 } : DecretoLey).DentroDelPlazo := by decide
-- CE 86.2 y 86.3: el plazo por defecto es de días naturales, así que el día 31 ya está fuera
example : ¬ ({ dl [] with dias := 31 } : DecretoLey).DentroDelPlazo := by decide
-- CE 86.2 y 86.3: el mismo día 31 entra con el cómputo en días hábiles del Congreso (RC art. 90.1)
example : ({ dl [] with dias := 31 } : DecretoLey).DentroDelPlazo Calendario.conFinesDeSemana := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ({ dl [] with dias := 30, congresoReunido := true, pronunciamiento := some .convalidacion } : DecretoLey).Convalidado := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ ({ dl [] with dias := 43, congresoReunido := true, pronunciamiento := some .convalidacion } : DecretoLey).Convalidado := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ ({ dl [] with dias := 30, pronunciamiento := some .convalidacion } : DecretoLey).Convalidado := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ({ dl [] with dias := 30, congresoConvocadoAlEfecto := true, pronunciamiento := some .convalidacion } : DecretoLey).Convalidado := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ ({ dl [] with dias := 30, congresoReunido := true, pronunciamiento := some .derogacion } : DecretoLey).Vigente := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ({ dl [] with dias := 30, congresoReunido := true, pronunciamiento := none } : DecretoLey).Vigente := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ ({ dl [] with dias := 43, congresoReunido := true, pronunciamiento := none } : DecretoLey).Vigente := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : CabeTramitacionComoProyecto 30 := by decide
-- CE 86.2 y 86.3: treinta días siguientes a la promulgación
example : ¬ CabeTramitacionComoProyecto 43 := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : IniciativaSinRequisitos .gobierno := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ IniciativaSinRequisitos .asambleaAutonomica := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ IniciativaSinRequisitos .popular := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ({ via := .proposicionDeLey, delegados := 3 } : IniciativaAutonomica).Conforme := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ ({ via := .proposicionDeLey, delegados := 4 } : IniciativaAutonomica).Conforme := by decide
-- CE art. 87.2 y RC art. 127 (fuentes/es/BOE-A-1982-5196.md): los tres miembros se delegan para defender ante el Congreso la proposición de ley; la solicitud de proyecto al Gobierno no lleva delegación ni, por tanto, tope
example : ({ via := .solicitudDeProyecto, delegados := 5 } : IniciativaAutonomica).Conforme := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ({ firmas := 500000, materia := .ordinaria } : IniciativaPopular).CumpleMinimosConstitucionales := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ ({ firmas := 499999, materia := .ordinaria } : IniciativaPopular).CumpleMinimosConstitucionales := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ ({ firmas := 600000, materia := .tributaria } : IniciativaPopular).CumpleMinimosConstitucionales := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ ({ firmas := 600000, materia := .prerrogativaDeGracia } : IniciativaPopular).CumpleMinimosConstitucionales := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ ({ firmas := 600000, materia := .deCaracterInternacional } : IniciativaPopular).CumpleMinimosConstitucionales := by decide
-- CE art. 87 (texto oficial: scripts/norma.py articulo 87): 500.000 firmas; máximo tres delegados; materias excluidas de la iniciativa popular
example : ¬ ({ firmas := 600000, materia := .organica .estatutosDeAutonomia } : IniciativaPopular).CumpleMinimosConstitucionales := by decide
-- CE art. 88 (texto oficial: scripts/norma.py articulo 88)
example : ¬ ({ aprobadoEnConsejoDeMinistros := true, exposicionDeMotivos := true, antecedentes := true, camara := .senado } : ProyectoDeLey).Conforme := by decide
-- CE art. 88 (texto oficial: scripts/norma.py articulo 88)
example : ({ aprobadoEnConsejoDeMinistros := true, exposicionDeMotivos := true, antecedentes := true, camara := .congreso } : ProyectoDeLey).Conforme := by decide
-- CE art. 88 (texto oficial: scripts/norma.py articulo 88)
example : ¬ ({ aprobadoEnConsejoDeMinistros := true, exposicionDeMotivos := false, antecedentes := true, camara := .congreso } : ProyectoDeLey).Conforme := by decide
-- CE art. 89 (texto oficial: scripts/norma.py articulo 89)
example : ({ consideradaPor := .senado, tramitadaEn := .congreso } : ProposicionDeLey).SeRemiteAlCongreso := by decide
-- CE art. 89 (texto oficial: scripts/norma.py articulo 89)
example : ¬ ({ consideradaPor := .senado, tramitadaEn := .senado } : ProposicionDeLey).SeRemiteAlCongreso := by decide
def is (dias : Nat) (urg : Bool) (ac : AcuerdoDelSenado) : IntervencionSenado := { dias := dias, urgente := urg, acuerdo := ac }
-- CE 90.2 y 90.3: dos meses (61 días de ejemplo) o veinte días naturales si es urgente; veto por mayoría absoluta; levantamiento por absoluta o por simple pasados dos meses
example : (is 20 true .nada).EnPlazo 61 := by decide
-- CE 90.2 y 90.3: dos meses (61 días de ejemplo) o veinte días naturales si es urgente; veto por mayoría absoluta; levantamiento por absoluta o por simple pasados dos meses
example : ¬ (is 21 true .nada).EnPlazo 61 := by decide
-- CE 90.2 y 90.3: dos meses (61 días de ejemplo) o veinte días naturales si es urgente; veto por mayoría absoluta; levantamiento por absoluta o por simple pasados dos meses
example : (is 61 false .nada).EnPlazo 61 := by decide
-- CE 90.2 y 90.3: dos meses (61 días de ejemplo) o veinte días naturales si es urgente; veto por mayoría absoluta; levantamiento por absoluta o por simple pasados dos meses
example : ¬ (is 62 false .nada).EnPlazo 61 := by decide
-- CE 90.3: veinte días naturales si el proyecto es urgente
example : ¬ (is 21 true .nada).EnPlazo 100 := by decide
-- CE 90.3: veinte días naturales si el proyecto es urgente
example : (is 62 false .nada).Supera 61 := by decide
-- CE 90.3: veinte días naturales si el proyecto es urgente
example : ¬ (is 30 false .nada).Supera 61 := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 133 100, votacionCongreso := vc 350 176 100 } : IntervencionSenado).VetoLevantado 61 := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ¬ ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 133 100, votacionCongreso := vc 350 175 100, diasDesdeElVeto := 60 } : IntervencionSenado).VetoLevantado 61 := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 133 100, votacionCongreso := vc 350 175 100, diasDesdeElVeto := 61 } : IntervencionSenado).VetoLevantado 61 := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ¬ ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 133 100, votacionCongreso := vc 350 100 100, diasDesdeElVeto := 61 } : IntervencionSenado).VetoLevantado 61 := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 133 100 } : IntervencionSenado).HayVeto := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ¬ ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 132 100 } : IntervencionSenado).HayVeto := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ¬ ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 133 100, votacionCongreso := vc 350 100 100 } : IntervencionSenado).Supera 61 := by decide
-- CE 90.2: veto por mayoría absoluta del Senado (133 de 265); el Congreso lo levanta por absoluta (176 de 350) o por simple tras dos meses
example : ({ dias := 10, acuerdo := .veto, votacionVeto := vc 265 132 100, votacionCongreso := vc 350 100 100 } : IntervencionSenado).Supera 61 := by decide
-- CE 90.2: el Congreso se pronuncia sobre las enmiendas por mayoría simple
example : ({ dias := 10, acuerdo := .enmiendas, votacionEnmiendas := vc 350 100 99, resultadoSobreEnmiendas := .aceptadas } : IntervencionSenado).Supera 61 := by decide
-- CE 90.2: el Congreso se pronuncia sobre las enmiendas por mayoría simple
example : ¬ ({ dias := 10, acuerdo := .enmiendas, votacionEnmiendas := vc 350 100 100, resultadoSobreEnmiendas := .aceptadas } : IntervencionSenado).Supera 61 := by decide
-- CE 90.2, RC 123 y RC 88.1: el empate deja las enmiendas sin incorporar al texto —no las aprueba—,
-- pero tampoco bloquea la ley: lo que no obtiene la mayoría simple se entiende desechado y el
-- proyecto va al Rey.
example : ({ dias := 10, acuerdo := .enmiendas, votacionEnmiendas := vc 350 100 100, resultadoSobreEnmiendas := .rechazadas } : IntervencionSenado).Supera 61 := by decide
-- CE 90.3: veinte días naturales (Calendario.naturales)
example : (is 0 true .nada).EnPlazoEntre Calendario.naturales 100 120 := by decide
-- CE 90.3: veinte días naturales (Calendario.naturales)
example : ¬ (is 0 true .nada).EnPlazoEntre Calendario.naturales 100 121 := by decide
-- CE 91: el Rey sanciona en quince días, promulga y ordena la publicación
example : ({ dias := 15, sancionada := true, promulgada := true, ordenaPublicacion := true } : Sancion).Valida := by decide
-- CE 91: el Rey sanciona en quince días, promulga y ordena la publicación
example : ¬ ({ dias := 16, sancionada := true, promulgada := true, ordenaPublicacion := true } : Sancion).Valida := by decide
-- CE 91: el Rey sanciona en quince días, promulga y ordena la publicación
example : ¬ ({ dias := 3, sancionada := true, promulgada := false, ordenaPublicacion := true } : Sancion).Valida := by decide
-- CE 91: el Rey sanciona en quince días, promulga y ordena la publicación
example : ¬ ({ dias := 3, sancionada := false, promulgada := true, ordenaPublicacion := true } : Sancion).Valida := by decide
def conv (a : Votacion) (d1 d2 d3 : Nat) : ConvocatoriaReferendum :=
  { especialTrascendencia := true, propuestaDelPresidente := true, autorizacionDelCongreso := a, convocadoPorElRey := true,
    diaAutorizacion := d1, diaPropuesta := d2, diaConvocatoria := d3 }
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : (conv (vc 350 176 0) 36 37 37).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ (conv (vc 350 175 0) 36 37 37).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ (conv (vc 350 200 0) 38 37 37).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ (conv (vc 350 200 0) 36 38 37).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ ({ conv (vc 350 200 0) 36 37 37 with especialTrascendencia := false } : ConvocatoriaReferendum).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ ({ conv (vc 350 200 0) 36 37 37 with convocadoPorElRey := false } : ConvocatoriaReferendum).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ ({ conv (vc 350 200 0) 36 37 37 with propuestaDelPresidente := false } : ConvocatoriaReferendum).Procede := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : RegulacionDelReferendumConforme .leyOrganica := by decide
-- Referéndum de la OTAN: autorización del Congreso el 5-2-1986, RD 214/1986 de 6-2-1986, consulta el 12-3-1986 (es.wikipedia.org; BOE 7-2-1986); el recuento de votos es un mínimo ilustrativo
example : ¬ RegulacionDelReferendumConforme .leyOrdinaria := by decide


end A3


namespace A4

open LeyEspanola
open LeyEspanola.CE

open LeyEspanola.CE.TituloIII.Tratados in
section
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ leyDeAutorizacion := .leyOrganica, garante := .gobierno } : AtribucionDeCompetencias).Valida := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ leyDeAutorizacion := .leyOrganica, garante := .cortesGenerales } : AtribucionDeCompetencias).Valida := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ leyDeAutorizacion := .leyOrdinaria, garante := .gobierno } : AtribucionDeCompetencias).Valida := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ leyDeAutorizacion := .leyOrganica, garante := .rey } : AtribucionDeCompetencias).Valida := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ leyDeAutorizacion := .leyOrganica, garante := .tribunalConstitucional } : AtribucionDeCompetencias).Valida := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ politico := true } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ militar := true } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ integridadTerritorial := true } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ obligacionesFinancieras := true } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ modificaOExigeLey := true } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({} : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({} : Tratado).SoloRequiereInformacion := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ articulos := [18] } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ articulos := [15] } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ articulos := [66] } : Tratado).RequiereAutorizacionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ articulos := [43] } : Tratado).RequiereAutorizacionPrevia { tituloIEnteroEnLaAutorizacionPrevia := true } := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ contrarioALaConstitucion := true } : Tratado).ExigeRevisionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({} : Tratado).ExigeRevisionPrevia := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ tratado := { contrarioALaConstitucion := true }, autorizadoPorLasCortes := true, camarasInformadas := true } : Consentimiento).Admisible := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ tratado := { contrarioALaConstitucion := true }, autorizadoPorLasCortes := true, camarasInformadas := true, revisionPreviaHecha := true } : Consentimiento).Admisible := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ tratado := { politico := true }, autorizadoPorLasCortes := false, camarasInformadas := true } : Consentimiento).Conforme := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ tratado := { politico := true }, autorizadoPorLasCortes := true, camarasInformadas := false } : Consentimiento).Conforme := by decide
-- CE 94.2 y Ley 25/2014, arts. 17.1 y 18: de los tratados que no exigen autorización, el
-- consentimiento es conforme sin ella y sin informar: la información a las Cámaras es un deber aparte
-- del Gobierno, no una condición del consentimiento.
example : ({ tratado := {}, autorizadoPorLasCortes := true, camarasInformadas := false } : Consentimiento).Conforme := by decide
-- CE 94.2: lo que queda pendiente en ese mismo supuesto es la información a las Cámaras.
example : ¬ ({ tratado := {}, autorizadoPorLasCortes := true, camarasInformadas := false } : Consentimiento).InformacionCumplida := by decide
-- CE 94.2: con las Cámaras informadas, el deber está cumplido.
example : ({ tratado := {}, autorizadoPorLasCortes := true, camarasInformadas := true } : Consentimiento).InformacionCumplida := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ tratado := {}, autorizadoPorLasCortes := false, camarasInformadas := true } : Consentimiento).Conforme := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : PuedeRequerir .gobierno := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : PuedeRequerir (.camara .senado) := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ PuedeRequerir .defensorPueblo := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ PuedeRequerir .rey := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ PuedeRequerir .cortesGenerales := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ({ valido := true, publicado := true } : Tratado).ParteDelOrdenamientoInterno := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ valido := true, publicado := false } : Tratado).ParteDelOrdenamientoInterno := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ModoDeModificacion.Admisible .leyInterna := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ModoDeModificacion.Admisible .propioTratado := by decide
-- CE 93-96 (scripts/norma.py articulo 94)
example : ¬ ({ tratado := { politico := true }, autorizadoPorLasCortes := false, camarasInformadas := true } : Denuncia).Conforme := by decide
end

open LeyEspanola.CE.TituloII in
section
def lista (l : List (String × Sexo × Nat × List Nat)) : List Descendiente :=
  l.map fun (n, s, e, r) => descendiente n s e r
def nombres (l : List Descendiente) : List String := l.map (·.persona.nombre)

def jcFamilia : List Descendiente :=
  [premuerto "Felipe VI" .varon 58 [0],
   descendiente "Leonor" .mujer 21 [0, 0], descendiente "Sofia" .mujer 19 [0, 1],
   descendiente "Elena" .mujer 63 [1], descendiente "Froilan" .varon 27 [1, 0], descendiente "Victoria" .mujer 25 [1, 1],
   descendiente "Cristina" .mujer 61 [2], descendiente "Juan" .varon 27 [2, 0], descendiente "Pablo" .varon 25 [2, 1],
   descendiente "Miguel" .varon 20 [2, 2], descendiente "Irene" .mujer 18 [2, 3]]
-- CE 57.1 y orden de sucesión publicado por la Casa Real: Leonor, Sofía, Elena, Froilán, Victoria, Cristina, Juan, Pablo, Miguel, Irene (es.wikipedia.org Línea de sucesión al trono de España)
example : nombres (sucesion jcFamilia) = ["Leonor", "Sofia", "Elena", "Froilan", "Victoria", "Cristina", "Juan", "Pablo", "Miguel", "Irene"] := by decide
-- CE 57.1 y orden de sucesión publicado por la Casa Real: Leonor, Sofía, Elena, Froilán, Victoria, Cristina, Juan, Pablo, Miguel, Irene (es.wikipedia.org Línea de sucesión al trono de España)
example : heredero jcFamilia = some (descendiente "Leonor" .mujer 21 [0, 0]).persona := by decide
-- CE 57.1 y orden de sucesión publicado por la Casa Real: Leonor, Sofía, Elena, Froilán, Victoria, Cristina, Juan, Pablo, Miguel, Irene (es.wikipedia.org Línea de sucesión al trono de España)
example : RutasConformes jcFamilia := by decide
def jc1978 : List Descendiente :=
  [descendiente "Felipe" .varon 10 [0], descendiente "Elena" .mujer 15 [1], descendiente "Cristina" .mujer 13 [2]]
-- CE 57.1: en el mismo grado se prefiere al varón a la mujer (Felipe, varón menor, precede a sus hermanas mayores)
example : nombres (sucesion jc1978) = ["Felipe", "Elena", "Cristina"] := by decide
-- CE 57.1: en el mismo grado se prefiere al varón a la mujer (Felipe, varón menor, precede a sus hermanas mayores)
example : RutasConformes jc1978 := by decide
def jcMal : List Descendiente :=
  [descendiente "Elena" .mujer 15 [0], descendiente "Felipe" .varon 10 [1]]
-- CE 57.1: varón antes que mujer en el mismo grado
example : ¬ RutasConformes jcMal := by decide
-- CE 57.1: orden regular de primogenitura y representación, línea anterior antes que las posteriores
example : nombres (sucesion casoRepresentacion) = ["A1a", "A2", "B"] := by decide
def rep2 : List Descendiente :=
  [premuerto "A" .varon 60 [0], descendiente "A1" .mujer 30 [0, 0], descendiente "B" .mujer 55 [1]]
-- CE 57.1: la línea anterior (la de A) precede a la posterior (B), con representación del premuerto
example : nombres (sucesion rep2) = ["A1", "B"] := by decide
-- CE 57.3: extinguidas todas las líneas, proveen las Cortes Generales
example : via [] = .cortesGenerales := by decide
-- CE 57.3: extinguidas todas las líneas, proveen las Cortes Generales
example : via jcFamilia = .ordenRegular := by decide
-- CE 57.4: la exclusión por matrimonio contra la prohibición expresa del Rey y de las Cortes alcanza a sus descendientes
example : nombres (sucesion casoExclusion) = ["B"] := by decide
-- CE 57.4: la exclusión por matrimonio contra la prohibición expresa del Rey y de las Cortes alcanza a sus descendientes
example : ExcluidoPorMatrimonio { prohibicionDelRey := true, prohibicionDeLasCortes := true, contraido := true } := by decide
-- CE 57.4: la exclusión por matrimonio contra la prohibición expresa del Rey y de las Cortes alcanza a sus descendientes
example : ¬ ExcluidoPorMatrimonio { prohibicionDelRey := true, prohibicionDeLasCortes := false, contraido := true } := by decide
-- CE 57.4: la exclusión por matrimonio contra la prohibición expresa del Rey y de las Cortes alcanza a sus descendientes
example : ¬ ExcluidoPorMatrimonio { prohibicionDelRey := false, prohibicionDeLasCortes := true, contraido := true } := by decide
-- CE 57.4: la exclusión por matrimonio contra la prohibición expresa del Rey y de las Cortes alcanza a sus descendientes
example : ¬ ExcluidoPorMatrimonio { prohibicionDelRey := true, prohibicionDeLasCortes := true, contraido := false } := by decide
-- CE art. 57 (texto oficial: scripts/norma.py articulo 57)
example : NormaResolutoria .abdicacion = .leyOrganica := by decide
-- CE 59.4: para ejercer la Regencia hay que ser español y mayor de edad (18 años, CE 12)
example : PuedeEjercerLaRegencia { nombre := "x", sexo := .mujer, edad := 18 } := by decide
-- CE 59.4: para ejercer la Regencia hay que ser español y mayor de edad (18 años, CE 12)
example : ¬ PuedeEjercerLaRegencia { nombre := "x", sexo := .mujer, edad := 17 } := by decide
-- CE 59.4: para ejercer la Regencia hay que ser español y mayor de edad (18 años, CE 12)
example : ¬ PuedeEjercerLaRegencia { nombre := "x", sexo := .mujer, edad := 40, espanol := false } := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : NumeroDeRegentesValido 1 := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : ¬ NumeroDeRegentesValido 2 := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : NumeroDeRegentesValido 3 := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : ¬ NumeroDeRegentesValido 4 := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : NumeroDeRegentesValido 5 := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : ¬ NumeroDeRegentesValido 0 := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : ¬ NumeroDeRegentesValido 7 := by decide
def regentesAptos : List Persona :=
  [{ nombre := "regente primero", sexo := .varon, edad := 60 },
   { nombre := "regente segunda", sexo := .mujer, edad := 55 },
   { nombre := "regente tercero", sexo := .varon, edad := 50 }]
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : ¬ ({ hayPersonaALaQueCorresponde := true, nombradaPorLasCortes := true, regentes := regentesAptos } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas
example : ({ hayPersonaALaQueCorresponde := false, nombradaPorLasCortes := true, regentes := regentesAptos } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas (dos Regentes no valen)
example : ¬ ({ hayPersonaALaQueCorresponde := false, nombradaPorLasCortes := true, regentes := [{ nombre := "uno", sexo := .varon, edad := 60 }, { nombre := "dos", sexo := .mujer, edad := 55 }] } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.3: la Regencia de las Cortes se compone de una, tres o cinco personas (sin nombrar a nadie no hay Regencia)
example : ¬ ({ hayPersonaALaQueCorresponde := false, nombradaPorLasCortes := true } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.4: para ejercer la Regencia hay que ser español y mayor de edad (18 años, CE 12), también si la nombran las Cortes
example : ¬ ({ hayPersonaALaQueCorresponde := false, nombradaPorLasCortes := true, regentes := [{ nombre := "extranjero", sexo := .varon, edad := 60, espanol := false }, { nombre := "segunda", sexo := .mujer, edad := 55 }, { nombre := "tercero", sexo := .varon, edad := 50 }] } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.4: para ejercer la Regencia hay que ser español y mayor de edad (18 años, CE 12), también si la nombran las Cortes
example : ¬ ({ hayPersonaALaQueCorresponde := false, nombradaPorLasCortes := true, regentes := [{ nombre := "menor", sexo := .mujer, edad := 17 }, { nombre := "segunda", sexo := .mujer, edad := 55 }, { nombre := "tercero", sexo := .varon, edad := 50 }] } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.4: para ejercer la Regencia hay que ser español y mayor de edad (18 años, CE 12), también si la nombran las Cortes
example : ({ hayPersonaALaQueCorresponde := false, nombradaPorLasCortes := true, regentes := [{ nombre := "regente", sexo := .mujer, edad := 18 }] } : RegenciaPorLasCortes).Conforme := by decide
-- CE 59.1 y 59.4: el padre o la madre, si reúnen los requisitos; en su defecto el pariente mayor de edad más próximo en el orden de sucesión
example : (regentePorMinoria (some { nombre := "p", sexo := .varon, edad := 17 }) (some laMadre) []).map (·.nombre) = some "la madre" := by decide
-- CE 59.1 y 59.4: el padre o la madre, si reúnen los requisitos; en su defecto el pariente mayor de edad más próximo en el orden de sucesión
example : (regentePorMinoria none none [descendiente "tio" .varon 30 [1]]).map (·.nombre) = some "tio" := by decide
-- CE 59.1 y 59.4: el padre o la madre, si reúnen los requisitos; en su defecto el pariente mayor de edad más próximo en el orden de sucesión
example : (regentePorMinoria none none [descendiente "tio" .varon 17 [1], descendiente "tia" .mujer 40 [2]]).map (·.nombre) = some "tia" := by decide
-- CE 59.2: la Regencia por inhabilitación exige el reconocimiento de las Cortes Generales
example : (regentePorInhabilitacion false (some elPadre) (some elPadre) (some laMadre) []).isNone := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : PuedeAcumularRegenciaYTutela .padre := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : PuedeAcumularRegenciaYTutela .ascendienteDirecto := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : ¬ PuedeAcumularRegenciaYTutela .hermano := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : ¬ PuedeAcumularRegenciaYTutela .tio := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : ¬ TutorTestamentarioValido { nombre := "x", sexo := .varon, edad := 17 } := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : ¬ TutorTestamentarioValido { nombre := "x", sexo := .varon, edad := 40, espanolDeNacimiento := false } := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : TutorTestamentarioValido { nombre := "x", sexo := .varon, edad := 18 } := by decide
-- CE 60.1 y 60.2: tutor mayor de edad y español de nacimiento; sin cargo político; Regencia y tutela solo en padre, madre o ascendientes directos
example : ¬ TutelaSinCargoPolitico { nombre := "x", sexo := .varon, edad := 40, cargoPolitico := true } := by decide
-- CE 61.1 y 61.2: juramento del Rey; el Príncipe heredero y el Regente añaden el de fidelidad al Rey
example : JuramentoDelRey juramentoCompleto := by decide
-- CE 61.1 y 61.2: juramento del Rey; el Príncipe heredero y el Regente añaden el de fidelidad al Rey
example : ¬ JuramentoDelPrincipeODelRegente juramentoCompleto := by decide
-- CE 61.1 y 61.2: juramento del Rey; el Príncipe heredero y el Regente añaden el de fidelidad al Rey
example : JuramentoDelPrincipeODelRegente { juramentoCompleto with fidelidadAlRey := true } := by decide
-- CE 61.1 y 61.2: juramento del Rey; el Príncipe heredero y el Regente añaden el de fidelidad al Rey
example : ¬ MomentoDelJuramento .principeHeredero 17 false := by decide
-- CE 61.1 y 61.2: juramento del Rey; el Príncipe heredero y el Regente añaden el de fidelidad al Rey
example : MomentoDelJuramento .principeHeredero 18 false := by decide
-- CE 56.1, 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160: preceptos que atribuyen funciones al Rey
example : EsJefeDelEstado .rey := by decide
-- CE 56.1, 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160: preceptos que atribuyen funciones al Rey
example : ¬ EsJefeDelEstado .presidenteGobierno := by decide
-- CE 56.1, 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160: preceptos que atribuyen funciones al Rey
example : preceptoQueLaAtribuye .sancionarLeyes = { articulo := 62 } := by decide
-- CE 56.1, 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160: preceptos que atribuyen funciones al Rey
example : preceptoQueLaAtribuye .declararLaGuerra = { articulo := 63 } := by decide
-- CE 56.1, 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160: preceptos que atribuyen funciones al Rey
example : (preceptoQueLaAtribuye .convocarReferendum).articulo = 92 := by decide
-- CE 56.1, 62, 63, 65, 92.2, 99, 115, 122.3, 123.2, 124.4, 159.1 y 160: preceptos que atribuyen funciones al Rey
example : (preceptoQueLaAtribuye .nombrarPresidenteDelTribunalConstitucional).articulo = 160 := by decide
-- CE 62.e, 62.f, 62.g, 62.i y 63.3: propuesta del Presidente, indultos no generales, autorización de las Cortes para declarar la guerra
example : ¬ EjercicioConforme { funcion := .nombrarMinistros, requisitoCumplido := false } := by decide
-- CE 62.e, 62.f, 62.g, 62.i y 63.3: propuesta del Presidente, indultos no generales, autorización de las Cortes para declarar la guerra
example : EjercicioConforme { funcion := .nombrarMinistros, requisitoCumplido := true } := by decide
-- CE 62.e, 62.f, 62.g, 62.i y 63.3: propuesta del Presidente, indultos no generales, autorización de las Cortes para declarar la guerra
example : EjercicioConforme { funcion := .sancionarLeyes, requisitoCumplido := false } := by decide
-- CE 62.e, 62.f, 62.g, 62.i y 63.3: propuesta del Presidente, indultos no generales, autorización de las Cortes para declarar la guerra
example : ¬ EjercicioConforme { funcion := .derechoDeGracia, requisitoCumplido := true, indultoGeneral := true } := by decide
-- CE 62.e, 62.f, 62.g, 62.i y 63.3: propuesta del Presidente, indultos no generales, autorización de las Cortes para declarar la guerra
example : EjercicioConforme { funcion := .derechoDeGracia, requisitoCumplido := true, indultoGeneral := false } := by decide
-- CE 62.e, 62.f, 62.g, 62.i y 63.3: propuesta del Presidente, indultos no generales, autorización de las Cortes para declarar la guerra
example : ¬ EjercicioConforme { funcion := .declararLaGuerra, requisitoCumplido := false } := by decide
-- CE art. 56 (texto oficial: scripts/norma.py articulo 56)
example : TitulacionConforme { titulo := "Rey de España", otrosTitulosUsados := ["Rey de Navarra"] } := by decide
-- CE art. 56 (texto oficial: scripts/norma.py articulo 56)
example : ¬ TitulacionConforme { titulo := "Rey de las Españas", otrosTitulosUsados := [] } := by decide
-- CE art. 58 (texto oficial: scripts/norma.py articulo 58)
example : ¬ ConsortePuedeAsumir .refrendo true := by decide
-- CE art. 58 (texto oficial: scripts/norma.py articulo 58)
example : ConsortePuedeAsumir .regencia true := by decide
-- CE art. 58 (texto oficial: scripts/norma.py articulo 58)
example : ¬ ConsortePuedeAsumir .regencia false := by decide
end


end A4


namespace A5

open LeyEspanola
open LeyEspanola.CE

section P
open LeyEspanola.CE.TituloPreliminar
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsTitularDeLaSoberania .pueblo := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsTitularDeLaSoberania .rey := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsTitularDeLaSoberania .cortesGenerales := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsTitularDeLaSoberania .comunidadAutonoma := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ AutonomiaConforme .comunidadAutonoma := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : AutonomiaConforme .pueblo := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : formaPolitica = .monarquiaParlamentaria := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : TieneDerechoALaAutonomia .nacionalidad := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : TieneDerechoALaAutonomia .region := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ TieneDerechoALaAutonomia .provincia := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ TieneDerechoALaAutonomia .municipio := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsOficialDelEstado .castellano := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsOficialDelEstado (.otra "catalan") := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsOficialEn estatutosDeEjemplo "comunidad A" (.otra "lengua propia A") := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsOficialEn estatutosDeEjemplo "comunidad B" (.otra "lengua propia A") := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsOficialEn estatutosDeEjemplo "comunidad B" .castellano := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsBanderaDeEspana banderaDeEspana := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsBanderaDeEspana ⟨[⟨.roja, 3⟩, ⟨.amarilla, 6⟩, ⟨.roja, 3⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 1⟩, ⟨.amarilla, 1⟩, ⟨.roja, 1⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 1⟩, ⟨.amarilla, 2⟩, ⟨.roja, 2⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[⟨.amarilla, 1⟩, ⟨.roja, 2⟩, ⟨.amarilla, 1⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 0⟩, ⟨.amarilla, 0⟩, ⟨.roja, 0⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 1⟩, ⟨.amarilla, 2⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsBanderaDeEspana ⟨[⟨.roja, 1⟩, ⟨.amarilla, 2⟩, ⟨.roja, 1⟩, ⟨.roja, 1⟩]⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ UsoConforme .edificioPublicoDeLaComunidad { deEspana := false, propiaDeLaComunidad := true } := by decide
-- CE 4.2: tampoco basta con no izar ninguna de las dos en el edificio público de la Comunidad: el
-- precepto exige que la bandera de España ondee allí.
example : ¬ UsoConforme .edificioPublicoDeLaComunidad ⟨false, false⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : UsoConforme .edificioPublicoDeLaComunidad { deEspana := true, propiaDeLaComunidad := true } := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : UsoConforme .actoOficialDeLaComunidad { deEspana := true, propiaDeLaComunidad := false } := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : capitalDelEstado = "Madrid" := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : SujetaADemocraciaInterna .sindicato := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ SujetaADemocraciaInterna .asociacionComun := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ CumpleLaDemocraciaInterna ⟨.partidoPolitico, true, true, false⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : CumpleLaDemocraciaInterna ⟨.partidoPolitico, true, true, true⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ ActividadAmparada ⟨.partidoPolitico, false, true, true⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ ActividadAmparada ⟨.sindicato, true, false, true⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsFuerzaArmada .ejercitoDeTierra := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsFuerzaArmada .armada := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsFuerzaArmada .guardiaCivil := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ EsMisionDeLasFuerzasArmadas .declararLaGuerra := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : EsMisionDeLasFuerzasArmadas .defenderLaIntegridadTerritorial := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : normaDeLaOrganizacionMilitar = .leyOrganica := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ¬ ActoConforme ⟨.poderPublico, none⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ActoConforme ⟨.poderPublico, some .reglamento⟩ := by decide
-- CE 1-9 (scripts/norma.py articulo 4, 6, 8, 9)
example : ActoConforme ⟨.ciudadano, none⟩ := by decide
-- CE 9.3: irretroactividad de las disposiciones sancionadoras no favorables o restrictivas de derechos individuales
example : RetroactividadProhibida ⟨true, true, false, false⟩ := by decide
-- CE 9.3: irretroactividad de las disposiciones sancionadoras no favorables o restrictivas de derechos individuales
example : ¬ RetroactividadProhibida ⟨true, true, true, false⟩ := by decide
-- CE 9.3: irretroactividad de las disposiciones sancionadoras no favorables o restrictivas de derechos individuales
example : ¬ RetroactividadProhibida ⟨false, true, false, false⟩ := by decide
-- CE 9.3: irretroactividad de las disposiciones sancionadoras no favorables o restrictivas de derechos individuales
example : RetroactividadProhibida ⟨true, false, true, true⟩ := by decide
-- CE 9.3: irretroactividad de las disposiciones sancionadoras no favorables o restrictivas de derechos individuales
example : ¬ RetroactividadProhibida ⟨true, false, true, false⟩ := by decide
-- CE 9.3: irretroactividad de las disposiciones sancionadoras no favorables o restrictivas de derechos individuales
example : garantias.length = 7 := by decide
end P

section C1
open LeyEspanola.CE.TituloI.Capitulo1
def tit (c : Condicion) (com : Comicio) (d : DerechoDel23) (tr le re ue : Bool) : TitularidadDelSufragio :=
  { condicion := c, comicio := com, derecho := d, tratado := tr, ley := le, reciprocidad := re, esCiudadanoUE := ue }
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : (tit .extranjero .municipales .sufragioActivo false true false true).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : (tit .extranjero .municipales .sufragioPasivo false true false true).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : ¬ (tit .extranjero .generales .sufragioActivo false true false true).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : ¬ (tit .extranjero .autonomicas .sufragioActivo false true false true).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : ¬ (tit .extranjero .municipales .accesoAFuncionesYCargosPublicos false true false true).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : ¬ (tit .extranjero .municipales .sufragioActivo false false false false).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : (tit .extranjero .municipales .sufragioActivo true false true false).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : ¬ (tit .extranjero .municipales .sufragioActivo true false false false).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : ¬ (tit .apatrida .municipales .sufragioActivo false false false false).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : (tit .espanolDeOrigen .generales .sufragioActivo false false false false).EsTitular := by decide
-- CE 13.2 y LOREG arts. 176.1 y 177.1.a: voto municipal del residente de la Unión Europea y de los países con tratado de reciprocidad
example : (tit .espanolNaturalizado .autonomicas .sufragioPasivo false false false false).EsTitular := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : RegulablePorLey .leyOrganica := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : RegulablePorLey .leyOrdinaria := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : ¬ RegulablePorLey .reglamento := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : ¬ RegulablePorLey .tratadoInternacional := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : ¬ ({ condicion := .espanolDeOrigen } : PrivacionDeNacionalidad).admisible := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : ({ condicion := .espanolNaturalizado } : PrivacionDeNacionalidad).admisible := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : ¬ ({ condicion := .extranjero } : PrivacionDeNacionalidad).admisible := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : AdmiteTratadoDeDobleNacionalidad .iberoamericano := by decide
-- CE art. 11 (texto oficial: scripts/norma.py articulo 11)
example : ¬ AdmiteTratadoDeDobleNacionalidad .otro := by decide
-- CE 12: mayoría de edad a los dieciocho años
example : ¬ MayorDeEdad 17 := by decide
-- CE 12: mayoría de edad a los dieciocho años
example : MayorDeEdad 18 := by decide
-- CE art. 13 (texto oficial: scripts/norma.py articulo 13)
example : ¬ ({ porTratado := false, porLey := false } : RegimenDeExtranjeria).determinado := by decide
-- CE art. 13 (texto oficial: scripts/norma.py articulo 13)
example : ({ porTratado := false, porLey := true } : RegimenDeExtranjeria).determinado := by decide
-- CE art. 13 (texto oficial: scripts/norma.py articulo 13)
example : ¬ ({ porTratado := false, porLey := true } : RegimenDeExtranjeria).determinado { tratadoYLeyAcumulativos := true } := by decide
-- CE 13.3: extradición por tratado o ley, con reciprocidad; excluidos los delitos políticos, no los de terrorismo
example : ¬ ({ tratado := true, ley := false, reciprocidad := true, delitoPolitico := true, terrorismo := false } : Extradicion).concedible := by decide
-- CE 13.3: extradición por tratado o ley, con reciprocidad; excluidos los delitos políticos, no los de terrorismo
example : ({ tratado := true, ley := false, reciprocidad := true, delitoPolitico := true, terrorismo := true } : Extradicion).concedible := by decide
-- CE 13.3: extradición por tratado o ley, con reciprocidad; excluidos los delitos políticos, no los de terrorismo
example : ¬ ({ tratado := false, ley := false, reciprocidad := true, delitoPolitico := false, terrorismo := false } : Extradicion).concedible := by decide
-- CE 13.3: extradición por tratado o ley, con reciprocidad; excluidos los delitos políticos, no los de terrorismo
example : ¬ ({ tratado := true, ley := true, reciprocidad := false, delitoPolitico := false, terrorismo := false } : Extradicion).concedible := by decide
-- CE 13.3: extradición por tratado o ley, con reciprocidad; excluidos los delitos políticos, no los de terrorismo
example : ({ tratado := false, ley := true, reciprocidad := true, delitoPolitico := false, terrorismo := false } : Extradicion).concedible := by decide
-- CE 13.4: asilo para ciudadanos de otros países y apátridas
example : PuedeGozarDeAsilo .apatrida := by decide
-- CE 13.4: asilo para ciudadanos de otros países y apátridas
example : PuedeGozarDeAsilo .extranjero := by decide
-- CE 13.4: asilo para ciudadanos de otros países y apátridas
example : ¬ PuedeGozarDeAsilo .espanolNaturalizado := by decide
end C1

section C4
open LeyEspanola.CE.TituloI.Capitulo4
def pr (a : Nat) (ap : Option Nat := none) : Precepto := { articulo := a, apartado := ap }
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 14) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 15) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 29 (some 1)) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 29 (some 2)) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 30 (some 1)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 30 (some 2)) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 30 (some 3)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 31 (some 1)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 13 (some 2)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 10 (some 1)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 39) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : amparo (pr 53 (some 2)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : preferenteYSumario (pr 14) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : preferenteYSumario (pr 30 (some 2)) = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : preferenteYSumario (pr 29 (some 1)) = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : Vincula (pr 14) := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : Vincula (pr 38) := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ Vincula (pr 39) := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ Vincula (pr 13 (some 1)) := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 14)).vincula = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 14)).amparo = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 31 (some 1))).amparo = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 31 (some 1))).reservaDeLey = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 43 (some 1))).informa = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 43 (some 1))).vincula = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 43 (some 1))).alegableSinLeyDeDesarrollo = false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : (garantias (pr 20 (some 1))).alegableSinLeyDeDesarrollo = true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ Alegable (pr 43) false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : Alegable (pr 43) true := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : Alegable (pr 20) false := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ ({ norma := .reglamento, contenidoEsencial := true } : Regulacion).Valida := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ ({ norma := .leyOrdinaria, contenidoEsencial := false } : Regulacion).Valida := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ({ norma := .leyOrganica, contenidoEsencial := true } : Regulacion).Valida := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ ({ agotadaViaJudicial := true, diasDesdeLaNotificacion := 31, plazoMaximoEnDias := 30 } : RecursoDeAmparo).admisible := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ({ agotadaViaJudicial := true, diasDesdeLaNotificacion := 30, plazoMaximoEnDias := 30 } : RecursoDeAmparo).admisible := by decide
-- CE 53.1, 53.2 y 54 (arts. 14 y 15-29 amparables; 30.2 por la objeción de conciencia; 30.1 no)
example : ¬ ({ agotadaViaJudicial := false, diasDesdeLaNotificacion := 1, plazoMaximoEnDias := 30 } : RecursoDeAmparo).admisible := by decide
-- CE 53.2 y LOTC art. 42: el amparo contra un acuerdo de la Mesa del Congreso no exige vía judicial
-- previa; le bastan los tres meses desde que el acto parlamentario es firme.
example : ({ origen := .parlamentario, agotadaViaJudicial := false, diasDesdeLaNotificacion := 60, plazoMaximoEnDias := 90 } : RecursoDeAmparo).admisible := by decide
-- CE 53.2 y LOTC art. 43.1: frente a un acto del ejecutivo la vía judicial sí es preceptiva, aunque
-- se esté dentro del plazo de veinte días.
example : ¬ ({ origen := .ejecutivo, agotadaViaJudicial := false, diasDesdeLaNotificacion := 5, plazoMaximoEnDias := 20 } : RecursoDeAmparo).admisible := by decide
-- CE 53.2 y LOTC arts. 49.1 y 50.1.b: sin justificar la especial trascendencia constitucional, ni
-- siquiera el amparo parlamentario se admite.
example : ¬ ({ origen := .parlamentario, agotadaViaJudicial := false, diasDesdeLaNotificacion := 60, plazoMaximoEnDias := 90, especialTrascendencia := false } : RecursoDeAmparo).admisible := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : ({ congreso := { miembros := 350, aFavor := 210, enContra := 0 }, senado := { miembros := 265, aFavor := 159, enContra := 0 } } : DesignacionDelDefensor).valida := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : ¬ ({ congreso := { miembros := 350, aFavor := 210, enContra := 0 }, senado := { miembros := 265, aFavor := 158, enContra := 0 } } : DesignacionDelDefensor).valida := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : ¬ ({ congreso := { miembros := 350, aFavor := 209, enContra := 0 }, senado := { miembros := 265, aFavor := 265, enContra := 0 } } : DesignacionDelDefensor).valida := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : AlcanceDelDefensor (pr 10) := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : AlcanceDelDefensor (pr 55) := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : ¬ AlcanceDelDefensor (pr 56) := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : AlcanceDelDefensor (pr 43) := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : defensorConforme.Conforme := by decide
-- LO 3/1981 art. 2.4: tres quintos de cada Cámara; CE 54 (derechos del Título I)
example : ¬ { defensorConforme with normaReguladora := .leyOrdinaria }.Conforme := by decide
end C4

section C5
open LeyEspanola.CE.TituloI.Capitulo5
def d (a : Nat) (ap : Option Nat := none) (l : Option Char := none) : Derecho := { articulo := a, apartado := ap, letra := l }
-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): el estado de alarma no consiente la suspensión de ningún derecho
example : ∀ x ∈ listaSuspendibles, suspendibleEn .alarma x = false := by decide
-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): el estado de alarma no consiente la suspensión de ningún derecho
example : suspendibleEn .alarma (d 19) = false := by decide
-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): el estado de alarma no consiente la suspensión de ningún derecho
example : suspendibleEn .alarma (d 17) = false := by decide
-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): el estado de alarma no consiente la suspensión de ningún derecho
example : suspendibleEn .alarma (d 21) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 17 (some 1)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 17 (some 2)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 17 (some 3)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 17 (some 4)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .sitio (d 17 (some 3)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 18 (some 1)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 18 (some 2)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 18 (some 3)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 18 (some 4)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 19) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 1) (some 'a')) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 1) (some 'b')) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 1) (some 'c')) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 1) (some 'd')) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 2)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 3)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 4)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 20 (some 5)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 21) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 22) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 16 (some 1)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 15) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 14) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 24 (some 1)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 28 (some 1)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 28 (some 2)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 37 (some 1)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 37 (some 2)) = true := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .excepcion (d 23 (some 1)) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .sitio (d 15) = false := by decide
-- CE 55.1: lista de derechos suspendibles (17, 18.2, 18.3, 19, 20.1.a, 20.1.d, 20.5, 21, 28.2, 37.2); el 17.3 se exceptúa en excepción
example : suspendibleEn .sitio (d 16 (some 1)) = false := by decide
-- CE 55.1: solo en estado de excepción o de sitio
example : suspendibleEnCoyuntura { estado := some .alarma } (d 19) = false := by decide
-- CE 55.1: solo en estado de excepción o de sitio
example : suspendibleEnCoyuntura { estado := none } (d 19) = false := by decide
-- CE 55.1: solo en estado de excepción o de sitio
example : suspendibleEnCoyuntura { guerra := true, estado := none } (d 19) = false := by decide
-- CE 55.1: solo en estado de excepción o de sitio
example : suspendibleEnCoyuntura { estado := some .excepcion } (d 19) = true := by decide
-- CE 55.1: solo en estado de excepción o de sitio
example : suspendibleEnCoyuntura { estado := some .excepcion } (d 17 (some 3)) = false := by decide
-- CE 55.1: solo en estado de excepción o de sitio
example : suspendibleEnCoyuntura { estado := some .sitio } (d 17 (some 3)) = true := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 17 (some 2)) = true := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 17 (some 1)) = false := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 17 (some 3)) = false := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 18 (some 2)) = true := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 18 (some 3)) = true := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 18 (some 1)) = false := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspendibleIndividualmente (Precepto.mk 19 none) = false := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : suspensionConforme.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with norma := .leyOrdinaria }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with norma := .decretoLey }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with intervencionJudicial := false }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with controlParlamentario := false }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with personaDeterminada := false }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with investigacionTerrorismo := false }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ { suspensionConforme with precepto := Precepto.mk 19 none }.Valida := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : UsoFacultades.ResponsabilidadPenal .abusivo := by decide
-- CE 55.2: ley orgánica; arts. 17.2, 18.2 y 18.3; intervención judicial y control parlamentario; bandas armadas o terroristas
example : ¬ UsoFacultades.ResponsabilidadPenal .justificado := by decide
end C5


end A5


namespace A6

open LeyEspanola
open LeyEspanola.CE.TituloIII.Camaras

def ej : Escrutinio := { votosValidos := 480000, votos := [168000, 104000, 72000, 64000, 40000, 32000], escanos := 8 }
-- LOREG art. 163.1.c, ejemplo práctico: 480.000 votos y 8 escaños; A 4, B 2, C 1, D 1
example : ej.ConformeALaLeyElectoral [4, 2, 1, 1, 0, 0] := by decide
-- LOREG art. 163.1.c, ejemplo práctico: 480.000 votos y 8 escaños; A 4, B 2, C 1, D 1
example : ¬ ej.ConformeALaLeyElectoral [3, 2, 1, 1, 1, 0] := by decide
-- LOREG art. 163.1.c, ejemplo práctico: 480.000 votos y 8 escaños; A 4, B 2, C 1, D 1
example : ¬ ej.ConformeALaLeyElectoral [4, 2, 2, 0, 0, 0] := by decide
-- LOREG art. 163.1.c, ejemplo práctico: 480.000 votos y 8 escaños; A 4, B 2, C 1, D 1
example : ¬ ej.ConformeALaLeyElectoral [4, 3, 1, 0, 0, 0] := by decide
-- LOREG art. 163.1.c, ejemplo práctico: 480.000 votos y 8 escaños; A 4, B 2, C 1, D 1
example : ¬ ej.ConformeALaLeyElectoral [4, 2, 1, 1, 0] := by decide
-- LOREG art. 163.1.c, ejemplo práctico: 480.000 votos y 8 escaños; A 4, B 2, C 1, D 1
example : ¬ ej.ConformeALaLeyElectoral [8, 0, 0, 0, 0, 0] := by decide
-- LOREG art. 163.1.a: no cuentan las candidaturas con menos del 3 % de los votos válidos
example : ({ votosValidos := 1000, votos := [], escanos := 1 } : Escrutinio).SuperaElUmbral 30 = true := by decide
-- LOREG art. 163.1.a: no cuentan las candidaturas con menos del 3 % de los votos válidos
example : ({ votosValidos := 1000, votos := [], escanos := 1 } : Escrutinio).SuperaElUmbral 29 = false := by decide
def umb : Escrutinio := { votosValidos := 1000, votos := [900, 70, 30], escanos := 3 }
-- LOREG art. 163.1.a y c (cálculo de cocientes)
example : umb.ConformeALaLeyElectoral [3, 0, 0] := by decide
def umb2 : Escrutinio := { votosValidos := 1000, votos := [500, 470, 30], escanos := 4 }
-- LOREG art. 163.1.a y c (cálculo de cocientes)
example : umb2.ConformeALaLeyElectoral [2, 2, 0] := by decide
def umb3 : Escrutinio := { votosValidos := 1000, votos := [600, 380, 20], escanos := 3 }
-- LOREG art. 163.1.a y c (cálculo de cocientes)
example : umb3.ConformeALaLeyElectoral [2, 1, 0] := by decide
-- LOREG art. 163.1.a y c (cálculo de cocientes)
example : ¬ umb3.ConformeALaLeyElectoral [1, 1, 1] := by decide
def prov : RepartoCongreso := { minimaInicial := 2, provincias := [(100, 36), (300, 105), (600, 207)] }
-- LOREG art. 162.2 y 162.3 (cuota de reparto y restos mayores); cuentas a mano: 342 x 100/1000 = 34,2; 102,6; 205,2
example : prov.DiputadosARepartir = 342 := by decide
-- LOREG art. 162.2 y 162.3 (cuota de reparto y restos mayores); cuentas a mano: 342 x 100/1000 = 34,2; 102,6; 205,2
example : prov.ConformeALaLeyElectoral := by decide
def prov2 : RepartoCongreso := { minimaInicial := 2, provincias := [(100, 37), (300, 104), (600, 207)] }
-- LOREG art. 162.2 y 162.3 (cuota de reparto y restos mayores); cuentas a mano: 342 x 100/1000 = 34,2; 102,6; 205,2
example : ¬ prov2.ConformeALaLeyElectoral := by decide
def prov3 : RepartoCongreso := { minimaInicial := 1, provincias := [(100, 36), (300, 105), (600, 207)] }
-- LOREG art. 162.2 y 162.3 (cuota de reparto y restos mayores); cuentas a mano: 342 x 100/1000 = 34,2; 102,6; 205,2
example : ¬ prov3.ConformeALaLeyElectoral := by decide
-- LOREG art. 162.2: mínimo inicial de dos Diputados por provincia
example : ¬ ({ minimaInicial := 2, provincias := [(1000, 1), (10, 2)] } : RepartoCongreso).RespetaMinimo = true := by decide
-- LOREG art. 162.2: mínimo inicial de dos Diputados por provincia
example : ¬ ({ minimaInicial := 2, provincias := [(1000, 1), (10, 2)] } : RepartoCongreso).Valido := by decide
-- LOREG art. 162.3.a y b
example : cuotaDeReparto [100, 300, 600] 342 = [(34, 200), (102, 600), (205, 200)] := by decide
-- CE 69.5: adecuada representación proporcional (mínimo: más apoyo no recibe menos puestos)
example : RepartoProporcionalAutonomico [(10, 6), (5, 3)] := by decide
-- CE 69.5: adecuada representación proporcional (mínimo: más apoyo no recibe menos puestos)
example : ¬ RepartoProporcionalAutonomico [(10, 3), (5, 6)] := by decide


end A6


namespace A7

open LeyEspanola
open LeyEspanola.CE

section Teoremas
open LeyEspanola.CE.TituloX

-- CE 79.2 y 167: más votos a favor nunca convierten una aprobación en rechazo. Hace falta que la
-- votación resultante siga siendo posible: con más votos de los miembros, `Mayoria.Alcanza` no la
-- admite.
theorem mas_votos_a_favor_no_deshacen_la_mayoria (m : Mayoria) (v : Votacion) (k : Nat)
    (h : m.Alcanza v) (hk : ({ v with aFavor := v.aFavor + k } : Votacion).Coherente) :
    m.Alcanza { v with aFavor := v.aFavor + k } := by
  cases m with
  | simple =>
    simp only [Mayoria.Alcanza] at h
    exact ⟨hk, by show v.aFavor + k > v.enContra; omega⟩
  | absoluta =>
    simp only [Mayoria.Alcanza] at h
    exact ⟨hk, by show 2 * (v.aFavor + k) > v.miembros; omega⟩
  | cualificada n d =>
    simp only [Mayoria.Alcanza] at h
    have hle : d * v.aFavor ≤ d * (v.aFavor + k) := Nat.mul_le_mul_left d (Nat.le_add_right _ _)
    exact ⟨hk, h.2.1, h.2.2.1, h.2.2.2.1,
      by show d * (v.aFavor + k) ≥ n * v.miembros; omega⟩

-- CE 167 y 168: ninguna mayoría cualificada se alcanza con cero votos a favor
theorem cualificada_no_se_alcanza_con_cero_votos (n d : Nat) (v : Votacion)
    (hn : 0 < n) (hm : 0 < v.miembros) (h0 : v.aFavor = 0) :
    ¬ (Mayoria.cualificada n d).Alcanza v := by
  simp only [Mayoria.Alcanza]
  rintro ⟨-, -, -, -, hge⟩
  rw [h0, Nat.mul_zero] at hge
  have hmul := Nat.mul_pos hn hm
  omega

-- CE 79.2: la mayoría absoluta no se alcanza con cero votos a favor
theorem absoluta_no_se_alcanza_con_cero_votos (v : Votacion) (h0 : v.aFavor = 0) :
    ¬ Mayoria.absoluta.Alcanza v := by
  simp only [Mayoria.Alcanza]
  rintro ⟨-, hgt⟩
  rw [h0, Nat.mul_zero] at hgt
  omega

set_option maxRecDepth 100000 in
-- CE 168.1: protegidos los arts. 1-9, 15-29 y 56-65 (scripts/norma.py articulo 168)
theorem la_proteccion_del_168_es_exactamente_la_del_texto :
    ∀ a, a < 200 → (Protegido a = true ↔ (1 ≤ a ∧ a ≤ 9) ∨ (15 ≤ a ∧ a ≤ 29) ∨ (56 ≤ a ∧ a ≤ 65)) := by
  decide

-- CE 168.1: los arts. 14 y 30 no están en la Sección 1.ª
theorem el_art14_no_exige_reforma_agravada :
    procedimiento ({ articulos := [14] } : Propuesta) = .ordinario := by decide

-- CE 168.1: los arts. 14 y 30 no están en la Sección 1.ª
theorem el_art30_no_exige_reforma_agravada :
    procedimiento ({ articulos := [30] } : Propuesta) = .ordinario := by decide

-- CE 167.1 y 167.2: tres quintos y dos tercios implican la mayoría absoluta
theorem reforma_ordinaria_exige_mayoria_absoluta_en_ambas_camaras (v : VotacionCortes)
    (h : AprobadaOrdinaria v) :
    Mayoria.absoluta.Alcanza v.congreso ∧ Mayoria.absoluta.Alcanza v.senado := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨Mayoria.tresQuintos_absoluta h1, Mayoria.tresQuintos_absoluta h2⟩
  · exact ⟨Mayoria.tresQuintos_absoluta (Mayoria.dosTercios_tresQuintos h2), h1⟩

-- CE 167.3
theorem sin_solicitud_valida_no_hay_referendum (l : List SolicitudReferendum)
    (h : ∀ s ∈ l, ¬ s.Valida) : ¬ HayReferendumOrdinario l := by
  rintro ⟨s, hs, hv⟩
  exact h s hs hv

-- CE 168.1: basta una parte protegida para el procedimiento agravado
theorem el_agravado_no_se_pierde_al_anadir_articulos (p : Propuesta) (l : List Articulo)
    (h : procedimiento p = .agravado) :
    procedimiento { p with articulos := p.articulos ++ l } = .agravado := by
  unfold procedimiento at *
  simp only [Bool.false_and, Bool.or_false, List.any_append] at *
  cases ht : p.total <;> cases ha : p.articulos.any Protegido <;> cases hl : l.any Protegido <;>
    simp_all

end Teoremas

section Cap5
open LeyEspanola.CE.TituloI.Capitulo5

-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): la suspensión solo cabe en excepción o sitio; el 17.3 se exceptúa en excepción
theorem el_estado_de_alarma_no_suspende_ningun_derecho (d : Derecho) :
    suspendibleEn .alarma d = false := by simp [suspendibleEn]

-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): la suspensión solo cabe en excepción o sitio; el 17.3 se exceptúa en excepción
theorem lo_suspendible_en_excepcion_lo_es_en_sitio (d : Derecho)
    (h : suspendibleEn .excepcion d = true) : suspendibleEn .sitio d = true := by
  simp only [suspendibleEn] at *
  simp at h
  exact h.1

-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): la suspensión solo cabe en excepción o sitio; el 17.3 se exceptúa en excepción
theorem el_17_3_no_se_suspende_en_excepcion :
    suspendibleEn .excepcion { articulo := 17, apartado := some 3 } = false := by decide

-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): la suspensión solo cabe en excepción o sitio; el 17.3 se exceptúa en excepción
theorem sin_estado_no_se_suspende_nada (g : Bool) (d : Derecho) :
    suspendibleEnCoyuntura { guerra := g, estado := none } d = false := by
  simp [suspendibleEnCoyuntura]

-- CE 55.1 y STC 148/2021, FJ 3 (Sinopsis del art. 55): la suspensión solo cabe en excepción o sitio; el 17.3 se exceptúa en excepción
theorem en_alarma_no_se_suspende_nada_en_coyuntura (g : Bool) (d : Derecho) :
    suspendibleEnCoyuntura { guerra := g, estado := some .alarma } d = false := by
  simp [suspendibleEnCoyuntura]
end Cap5

section Cap4
open LeyEspanola.CE.TituloI.Capitulo4
set_option maxRecDepth 100000 in
-- CE 53.2: amparo para el art. 14 y la Sección 1.ª (arts. 15-29)
theorem el_amparo_sin_apartado_es_14_y_la_seccion_primera :
    ∀ a, a < 170 → (amparo ({ articulo := a } : Precepto) = true ↔ a = 14 ∨ (15 ≤ a ∧ a ≤ 29)) := by
  decide
end Cap4


end A7


namespace A8

open LeyEspanola
open LeyEspanola.CE

section R
open LeyEspanola.CE.TituloX
def sol (cam : Camara) (s m d : Nat) : SolicitudReferendum := { camara := cam, solicitantes := s, miembros := m, dias := d }
-- CE 167.3: sin solicitud válida no hay referéndum en el procedimiento ordinario
theorem sin_ninguna_solicitud_no_hay_referendum : ¬ HayReferendumOrdinario [] := by
  rintro ⟨s, hs, _⟩; cases hs
-- CE 167.3: décima parte (35 de 350; 27 de 265) en quince días
theorem una_solicitud_valida_del_senado_basta :
    HayReferendumOrdinario [sol .congreso 1 350 3, sol .senado 27 265 3] :=
  ⟨sol .senado 27 265 3, by simp, by decide⟩
-- CE 167.3: décima parte (35 de 350; 27 de 265) en quince días
theorem solicitudes_fuera_de_plazo_o_sin_decima_no_bastan :
    ¬ HayReferendumOrdinario [sol .congreso 34 350 3, sol .senado 27 265 16] := by
  rintro ⟨s, hs, hv⟩
  simp at hs
  rcases hs with rfl | rfl <;> revert hv <;> decide
end R

section P
open LeyEspanola.CE.TituloIII.Camaras
-- CE 68.2, 68.3 y 78.1: representación proporcional (mínimo: monotonía)
example : proporcional [(100, 5), (50, 3)] = true := by decide
-- CE 68.2, 68.3 y 78.1: representación proporcional (mínimo: monotonía)
example : proporcional [(60, 0), (40, 8)] = false := by decide
-- CE 68.2, 68.3 y 78.1: representación proporcional (mínimo: monotonía)
example : proporcional [] = true := by decide
end P

section Q
open LeyEspanola.CE.TituloI.Capitulo5
def d (a : Nat) (ap : Option Nat := none) (l : Option Char := none) : Derecho := { articulo := a, apartado := ap, letra := l }
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 17 (some 2)) = [.detencionHastaDiezDias] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 17 (some 3)) = [.suspensionDeGarantiasDelDetenido] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 18 (some 2)) = [.registrosDomiciliarios] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 18 (some 3)) = [.intervencionDeComunicaciones] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 19) = [.limitacionesALaCirculacion] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 20 (some 1) (some 'a')) = [.suspensionDePublicaciones] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 20 (some 1) (some 'd')) = [.suspensionDePublicaciones] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 20 (some 5)) = [.suspensionDePublicaciones] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 20 (some 1) (some 'b')) = [] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 20 (some 2)) = [] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 21) = [.prohibicionDeReuniones] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 28 (some 2)) = [.prohibicionDeHuelga] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 37 (some 2)) = [.prohibicionDeHuelga] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 22) = [] := by decide
-- LO 4/1981, arts. 16-23 y 32.3 (fuentes/es/BOE-A-1981-12774.md; scripts/norma.py articulo N --norma ...)
example : potestadesPorDerecho (d 15) = [] := by decide
end Q

section C2
open LeyEspanola.CE.TituloI.Capitulo2
-- CE 17.2: detención preventiva por el tiempo estrictamente necesario y, en todo caso, setenta y dos horas
example : ({ horas := 72, horasNecesarias := 100 } : Detencion).conforme := by decide
-- CE 17.2: detención preventiva por el tiempo estrictamente necesario y, en todo caso, setenta y dos horas
example : ¬ ({ horas := 73, horasNecesarias := 100 } : Detencion).conforme := by decide
-- CE 17.2: detención preventiva por el tiempo estrictamente necesario y, en todo caso, setenta y dos horas
example : ¬ ({ horas := 10, horasNecesarias := 9 } : Detencion).conforme := by decide
-- CE 17.2: detención preventiva por el tiempo estrictamente necesario y, en todo caso, setenta y dos horas
example : ({ horas := 9, horasNecesarias := 9 } : Detencion).conforme := by decide
-- CE 17.2: detención preventiva por el tiempo estrictamente necesario y, en todo caso, setenta y dos horas
example : ¬ ({ horas := 5, horasNecesarias := 9, terminada := true, destino := .sinLibertadNiJuez } : Detencion).conforme := by decide
-- CE 17.2: detención preventiva por el tiempo estrictamente necesario y, en todo caso, setenta y dos horas
example : ({ horas := 5, horasNecesarias := 9, terminada := true, destino := .aDisposicionDeLaAutoridadJudicial } : Detencion).conforme := by decide
-- CE 17.4: la ley fija el plazo máximo de la prisión provisional (parámetro)
example : prisionProvisionalConforme 30 30 := by decide
-- CE 17.4: la ley fija el plazo máximo de la prisión provisional (parámetro)
example : ¬ prisionProvisionalConforme 30 31 := by decide
-- CE 15: abolida la pena de muerte salvo las leyes penales militares en tiempo de guerra; prohibida la tortura en todo caso
example : ({ leyPenalMilitar := true, tiempoDeGuerra := true } : PenaDeMuerte).admisible := by decide
-- CE 15: abolida la pena de muerte salvo las leyes penales militares en tiempo de guerra; prohibida la tortura en todo caso
example : ¬ ({ leyPenalMilitar := true, tiempoDeGuerra := false } : PenaDeMuerte).admisible := by decide
-- CE 15: abolida la pena de muerte salvo las leyes penales militares en tiempo de guerra; prohibida la tortura en todo caso
example : ¬ ({ leyPenalMilitar := false, tiempoDeGuerra := true } : PenaDeMuerte).admisible := by decide
-- CE 15: abolida la pena de muerte salvo las leyes penales militares en tiempo de guerra; prohibida la tortura en todo caso
example : ¬ ({ tortura := true, inhumanoODegradante := false } : Trato).admisible := by decide
-- CE 15: abolida la pena de muerte salvo las leyes penales militares en tiempo de guerra; prohibida la tortura en todo caso
example : ¬ ({ tortura := false, inhumanoODegradante := true } : Trato).admisible := by decide
-- CE 15: abolida la pena de muerte salvo las leyes penales militares en tiempo de guerra; prohibida la tortura en todo caso
example : ({ tortura := false, inhumanoODegradante := false } : Trato).admisible := by decide
-- CE 18.2 y 18.3: entrada en domicilio con consentimiento, resolución judicial o flagrante delito; comunicaciones solo con resolución judicial
example : ¬ TituloDeEntrada.admiteEntrada .otroTitulo := by decide
-- CE 18.2 y 18.3: entrada en domicilio con consentimiento, resolución judicial o flagrante delito; comunicaciones solo con resolución judicial
example : TituloDeEntrada.admiteEntrada .flagranteDelito := by decide
-- CE 18.2 y 18.3: entrada en domicilio con consentimiento, resolución judicial o flagrante delito; comunicaciones solo con resolución judicial
example : ¬ TituloDeIntervencion.admiteIntervencion .flagranteDelito := by decide
-- CE 18.2 y 18.3: entrada en domicilio con consentimiento, resolución judicial o flagrante delito; comunicaciones solo con resolución judicial
example : TituloDeIntervencion.admiteIntervencion .resolucionJudicial := by decide
-- CE 20.2: la censura previa —examinar el contenido antes de difundirlo— no está amparada
example : ¬ MedidaSobreLaDifusion.admiteRestriccion .examenPrevioDelContenido := by decide
-- CE 20.2 y LO 4/1981 art. 21.2: suspender o incautar sin examinar antes el contenido no es censura previa
example : MedidaSobreLaDifusion.admiteRestriccion .suspensionOIncautacion := by decide
-- CE 20.2 y 20.4: una medida posterior a la difusión se mide por los límites del apartado 4
example : MedidaSobreLaDifusion.admiteRestriccion .posteriorALaDifusion := by decide
-- CE 20.5: sin suspensión del apartado acordada, la autoridad gubernativa no puede secuestrar
example : ¬ Secuestro.admiteSecuestro ({ titulo := .autoridadGubernativa } : Secuestro) := by decide
-- CE 20.5: el juez puede secuestrar siempre
example : Secuestro.admiteSecuestro ({ titulo := .resolucionJudicial } : Secuestro) := by decide
-- CE 20.5 y 55.1, LO 4/1981 art. 21.1: en estado de excepción, con el art. 20.5 suspendido, la autoridad gubernativa secuestra publicaciones
example : Secuestro.admiteSecuestro ({ titulo := .autoridadGubernativa, suspensionDel205Acordada := true } : Secuestro) := by decide
-- CE 20.5: ni con el apartado suspendido basta una orden administrativa
example : ¬ Secuestro.admiteSecuestro ({ titulo := .ordenAdministrativa, suspensionDel205Acordada := true } : Secuestro) := by decide
-- CE 55.1: el art. 20.5 está en la lista de derechos suspendibles, que es lo que habilita el secuestro gubernativo
example : LeyEspanola.CE.TituloI.Capitulo5.suspendible { articulo := 20, apartado := some 5 } = true := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ({ clase := .manifestacion, comunicacionPrevia := true, razonesFundadasDeAlteracionDelOrdenPublico := true, peligroParaPersonasOBienes := true } : Manifestacion).prohibicionConforme := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ clase := .manifestacion, comunicacionPrevia := true, razonesFundadasDeAlteracionDelOrdenPublico := true, peligroParaPersonasOBienes := false } : Manifestacion).prohibicionConforme := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ clase := .manifestacion, comunicacionPrevia := true, razonesFundadasDeAlteracionDelOrdenPublico := false, peligroParaPersonasOBienes := true } : Manifestacion).prohibicionConforme := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ clase := .otraReunion, comunicacionPrevia := true, razonesFundadasDeAlteracionDelOrdenPublico := true, peligroParaPersonasOBienes := true } : Manifestacion).prohibicionConforme := by decide
-- CE 21.2 y LO 9/1983 art. 10: la falta de comunicación previa no impide prohibir si concurren las dos razones; con la lectura literal, sí lo impide
example : ({ clase := .manifestacion, comunicacionPrevia := false, razonesFundadasDeAlteracionDelOrdenPublico := true, peligroParaPersonasOBienes := true } : Manifestacion).prohibicionConforme := by decide
-- CE 21.2: con la lectura literal, sin comunicación previa no cabe prohibir aunque concurran las dos razones
example : ¬ ({ clase := .manifestacion, comunicacionPrevia := false, razonesFundadasDeAlteracionDelOrdenPublico := true, peligroParaPersonasOBienes := true } : Manifestacion).prohibicionConforme { comunicacionPreviaEsPresupuestoDeLaProhibicion := true } := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ clase := .manifestacion, comunicacionPrevia := false } : Manifestacion).cumpleComunicacionPrevia := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ({ clase := .otraReunion, comunicacionPrevia := false } : Manifestacion).cumpleComunicacionPrevia := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ({ clase := .enLugarDeTransitoPublico, comunicacionPrevia := true } : Manifestacion).cumpleComunicacionPrevia := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ pacifica := true, conArmas := true } : Reunion).protegida := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ pacifica := false, conArmas := false } : Reunion).protegida := by decide
-- CE 21.1 y 21.2; LO 9/1983 art. 10: comunicación previa; prohibición solo con razones fundadas de alteración del orden público y peligro para personas o bienes
example : ¬ ({ pacifica := true, conArmas := false, autorizacionPrevia := true } : Reunion).regimenConforme := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ({ finesDelictivos := false, mediosDelictivos := false, secreta := true, paramilitar := false } : Asociacion).ilicita := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ¬ ({ finesDelictivos := false, mediosDelictivos := false, secreta := false, paramilitar := false } : Asociacion).ilicita := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ({ finesDelictivos := false, mediosDelictivos := true, secreta := false, paramilitar := false } : Asociacion).ilicita := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ¬ fundacionIlicita { finesDelictivos := false, mediosDelictivos := false, secreta := true, paramilitar := true } := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : fundacionIlicita { finesDelictivos := true, mediosDelictivos := false, secreta := false, paramilitar := false } := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ¬ AutoridadDeDisolucion.puedeDisolver .administracion := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ¬ AutoridadDeDisolucion.puedeDisolver .juezSinResolucionMotivada := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : AutoridadDeDisolucion.puedeDisolver .juezConResolucionMotivada := by decide
-- CE 22.2-22.5 y 34.2: asociaciones ilícitas; resolución judicial motivada; las fundaciones solo por los apartados 2 y 4 del art. 22
example : ¬ EfectoDeLaInscripcion.conforme .constitutivo := by decide
-- CE 24.2: todas las garantías del apartado, que son las que se exigen al proceso penal
example : ProcesoConTodasLasGarantias .penal (garantiasExigibles .penal) := by decide
-- CE 24.2: sin presunción de inocencia el proceso penal no reúne las garantías del apartado
example : ¬ ProcesoConTodasLasGarantias .penal
    ((garantiasExigibles .penal).erase .presuncionDeInocencia) := by decide
-- CE 24.2: la lista vacía no reúne ninguna garantía
example : ¬ ProcesoConTodasLasGarantias .penal [] := by decide
-- CE 24.2 y SSTC 22/1990, FJ 4, y 2/2003, FJ 9: el expediente administrativo sancionador cumple el
-- apartado sin juez ordinario predeterminado por la ley ni proceso público, que son garantías del
-- proceso penal.
example : ProcesoConTodasLasGarantias .administrativoSancionador
    (garantiasComunes ++ garantiasSancionadoras) := by decide
-- CE 24.2: por eso esas mismas garantías no bastan al proceso penal, al que se le exigen además el
-- juez ordinario y la publicidad.
example : ¬ ProcesoConTodasLasGarantias .penal (garantiasComunes ++ garantiasSancionadoras) := by decide
-- CE 24.2: el proceso no sancionador se basta con las garantías comunes; no se le exige la presunción de inocencia
example : ProcesoConTodasLasGarantias .noSancionador garantiasComunes := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ¬ ({ alCometerse := .hechoNoTipificado, posterior := .delito } : HechoSancionable).sancionable := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ({ alCometerse := .delito, posterior := .hechoNoTipificado } : HechoSancionable).sancionable := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ¬ ({ orientadaAReeducacionYReinsercionSocial := true, trabajosForzados := true } : PenaPrivativaDeLibertad).conforme := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ¬ ({ privacionDeLibertad := true, privacionSubsidiaria := false } : SancionAdministrativa).admisible := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ({ privacionDeLibertad := true, privacionSubsidiaria := false, administracionCivil := false } : SancionAdministrativa).admisible := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ¬ ({ privacionDeLibertad := false, privacionSubsidiaria := true } : SancionAdministrativa).admisible := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ({ privacionDeLibertad := false, privacionSubsidiaria := true } : SancionAdministrativa).admisible { arrestoSustitutorioProhibido := false } := by decide
-- CE 25.1-25.3: legalidad sancionadora; sin trabajos forzados; la Administración civil no impone privación de libertad
example : ({ privacionDeLibertad := false, privacionSubsidiaria := false } : SancionAdministrativa).admisible := by decide
-- CE 26: Tribunales de Honor prohibidos en la Administración civil y en las organizaciones profesionales
example : AmbitoDelTribunalDeHonor.prohibido .administracionCivil := by decide
-- CE 26: Tribunales de Honor prohibidos en la Administración civil y en las organizaciones profesionales
example : AmbitoDelTribunalDeHonor.prohibido .organizacionesProfesionales := by decide
-- CE 26: Tribunales de Honor prohibidos en la Administración civil y en las organizaciones profesionales
example : ¬ AmbitoDelTribunalDeHonor.prohibido .administracionMilitar := by decide
-- CE 28.1 y 29.2: limitación solo para armados y cuerpos de disciplina militar; peticiones individuales de los militares
example : Cuerpo.admiteLimitacionOSuspension .cuerposSometidosADisciplinaMilitar := by decide
-- CE 28.1 y 29.2: limitación solo para armados y cuerpos de disciplina militar; peticiones individuales de los militares
example : ¬ Cuerpo.admiteLimitacionOSuspension .funcionariosPublicos := by decide
-- CE 28.1 y 29.2: limitación solo para armados y cuerpos de disciplina militar; peticiones individuales de los militares
example : Cuerpo.admitePeculiaridades .funcionariosPublicos := by decide
-- CE 28.1 y 29.2: limitación solo para armados y cuerpos de disciplina militar; peticiones individuales de los militares
example : ¬ Cuerpo.admitePeculiaridades .trabajadoresOrdinarios := by decide
-- CE 28.1 y 29.2: limitación solo para armados y cuerpos de disciplina militar; peticiones individuales de los militares
example : ¬ FacultadSindical.reconocida .afiliacionForzosa := by decide
-- CE 28.1 y 29.2: limitación solo para armados y cuerpos de disciplina militar; peticiones individuales de los militares
example : ¬ ViaDePeticion.admitePeticionColectiva .fuerzasOInstitutosArmados := by decide
-- CE 30.4: grave riesgo, catástrofe o calamidad pública
example : ¬ SupuestoDeEmergencia.admiteDeberes .otroSupuesto := by decide
-- CE 33.3: causa justificada de utilidad pública o interés social, indemnización y leyes
example : ¬ ({ causa := .otraCausa, indemnizacion := true, conformeALasLeyes := true } : PrivacionDeBienes).admisible := by decide
-- CE 33.3: causa justificada de utilidad pública o interés social, indemnización y leyes
example : ¬ ({ causa := .utilidadPublica, indemnizacion := false, conformeALasLeyes := true } : PrivacionDeBienes).admisible := by decide
-- CE 33.3: causa justificada de utilidad pública o interés social, indemnización y leyes
example : ({ causa := .interesSocial, indemnizacion := true, conformeALasLeyes := true } : PrivacionDeBienes).admisible := by decide
-- CE 31.1: sin alcance confiscatorio
example : ¬ ({ atiendeACapacidadEconomica := true, inspiradoEnIgualdad := true, progresivo := true, alcanceConfiscatorio := true } : SistemaTributario).conforme := by decide
-- CE 14: motivos enumerados; el art. 14 no es de la Sección 1.ª
example : ¬ ({ motivo := .raza } : TratoDistinto).conforme := by decide
-- CE 14: motivos enumerados; el art. 14 no es de la Sección 1.ª
-- CE 14 y STC 200/2001, FJ 4: tampoco el criterio objetivo está exento de justificar la diferencia.
example : ({ motivo := .criterioObjetivo, justificacionObjetiva := true } : TratoDistinto).conforme := by decide
-- CE 14: sin justificación objetiva y razonable, la diferencia por un criterio no sospechoso no es conforme.
example : ¬ ({ motivo := .criterioObjetivo } : TratoDistinto).conforme := by decide
-- CE 15-29 (Sección 1.ª) y 30-38; titulares tal como los nombra cada precepto
example : (registro.filter (·.enSeccionPrimera)).all (fun d => 15 ≤ d.articulo ∧ d.articulo ≤ 29) = true := by decide
-- CE 15-29 (Sección 1.ª) y 30-38; titulares tal como los nombra cada precepto
example : igualdad.enSeccionPrimera = false := by decide
-- CE 15-29 (Sección 1.ª) y 30-38; titulares tal como los nombra cada precepto
example : defensaDeEspana.enSeccionPrimera = false := by decide
-- CE 15-29 (Sección 1.ª) y 30-38; titulares tal como los nombra cada precepto
example : derechoDePeticion.enSeccionPrimera = true := by decide
-- CE 14: la igualdad alcanza a los extranjeros (STC 107/1984, FJ 2, con el art. 13.1) aunque el texto diga «los españoles»
example : igualdad.alcanzaExtranjeros = some true := by decide
-- CE 15-29 (Sección 1.ª) y 30-38; titulares tal como los nombra cada precepto
example : vidaEIntegridad.alcanzaExtranjeros = some true := by decide
-- CE 15-29 (Sección 1.ª) y 30-38; titulares tal como los nombra cada precepto
example : autonomiaUniversitaria.alcanzaExtranjeros = none := by decide
end C2

section C3
open LeyEspanola.CE.TituloI.Capitulo3
-- CE 39-52 (Capítulo tercero)
example : ¬ MateriaRemitida.CumplidaPor .proteccionDelPatrimonio { tipo := .reglamento, penal := true } := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ MateriaRemitida.CumplidaPor .proteccionDelPatrimonio { tipo := .leyAutonomica, penal := true } := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ MateriaRemitida.CumplidaPor .proteccionDelPatrimonio { tipo := .leyOrdinaria, penal := false } := by decide
-- CE 39-52 (Capítulo tercero)
example : MateriaRemitida.CumplidaPor .proteccionDelPatrimonio { tipo := .leyOrganica, penal := true } := by decide
-- CE 39-52 (Capítulo tercero)
example : MateriaRemitida.CumplidaPor .investigacionPaternidad { tipo := .leyOrdinaria, penal := false } := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ MateriaRemitida.CumplidaPor .investigacionPaternidad { tipo := .reglamento, penal := false } := by decide
-- CE 39-52 (Capítulo tercero)
example : ({ menorDeEdad := false, casoLegal := true } : Hijo).ExigeAsistencia := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ ({ menorDeEdad := false, casoLegal := false } : Hijo).ExigeAsistencia := by decide
-- CE 39-52 (Capítulo tercero)
example : ({ menorDeEdad := true, casoLegal := false, nacidoEnMatrimonio := false } : Hijo).ExigeAsistencia := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ ({ jornadaLimitada := true, vacacionesRetribuidas := false, centrosAdecuados := true } : PoliticaDeDescanso).Conforme := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ ({ obligatoria := true } : Complementaria).Libre := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ ({ regimenPublico := false } : RegimenDeSeguridadSocial).conforme := by decide
-- CE 39-52 (Capítulo tercero)
example : ({ regimenPublico := true, suficienciaDePrestaciones := false } : RegimenDeSeguridadSocial).conforme := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ ({ estructuraDemocratica := true, funcionamientoDemocratico := false, defiendeInteresesEconomicos := true } : OrganizacionProfesional).Democratica := by decide
-- CE 39-52 (Capítulo tercero)
example : ¬ ({ sancion := .penal, porLey := true, reparaElDanio := false } : ReaccionPorViolacion).Valida := by decide
-- CE 39-52 (Capítulo tercero)
example : ({ sancion := .administrativa, porLey := true, reparaElDanio := true } : ReaccionPorViolacion).Valida := by decide
end C3

section QQ
open LeyEspanola.CE.TituloIII.Camaras
def vc (m a c : Nat) : Votacion := { miembros := m, aFavor := a, enContra := c }
def tr (comD comS : Nat) (mix : Bool) (dec : Votacion) (v1 v2 : VotacionDeAmbasCamaras) : TramiteAcuerdo :=
  { votacion := v1, huboComisionMixta := mix, diputadosEnLaComision := comD, senadoresEnLaComision := comS,
    votacionTextoComision := v2, decisionDelCongreso := dec }
def malo : VotacionDeAmbasCamaras := ⟨vc 350 100 80, vc 265 80 100⟩
def malo2 : VotacionDeAmbasCamaras := ⟨vc 350 80 100, vc 265 100 80⟩
-- CE 74.2: Comisión Mixta paritaria; decide el Congreso por mayoría absoluta si no se aprueba
example : (tr 10 10 true (vc 350 176 0) malo malo2).DecideElCongreso := by decide
-- CE 74.2: Comisión Mixta paritaria; decide el Congreso por mayoría absoluta si no se aprueba
example : ¬ (tr 10 10 true (vc 350 175 0) malo malo2).DecideElCongreso := by decide
-- CE 74.2: Comisión Mixta paritaria; decide el Congreso por mayoría absoluta si no se aprueba
example : ¬ (tr 11 10 true (vc 350 176 0) malo malo2).DecideElCongreso := by decide
-- CE 74.2: Comisión Mixta paritaria; decide el Congreso por mayoría absoluta si no se aprueba
example : ¬ (tr 10 10 false (vc 350 176 0) malo malo2).DecideElCongreso := by decide
-- CE 74.2: Comisión Mixta paritaria; decide el Congreso por mayoría absoluta si no se aprueba
example : ¬ (tr 10 10 true (vc 350 176 0) ⟨vc 350 100 80, vc 265 100 80⟩ malo2).DecideElCongreso := by decide
end QQ


end A8
