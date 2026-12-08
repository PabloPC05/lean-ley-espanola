import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.CE.TituloI.Capitulo5
import LeyEspanola.CE.TituloIII.Camaras
import LeyEspanola.CE.TituloIII.Leyes
import LeyEspanola.CE.TituloIII.Tratados
import LeyEspanola.CE.TituloIV
import LeyEspanola.CE.TituloV
import LeyEspanola.CE.TituloVIII
import LeyEspanola.CE.TituloX

/-!
# Flujos completos: procedimientos encadenados

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que cada módulo del título declara, para comprobar que la conjunción de las estructuras
no esconde contradicciones: que un paso cuyo resultado alimenta al siguiente no se da por cumplido en
uno de los dos módulos y en el otro no. Cuando un paso no se puede encadenar con la definición del
módulo que lo formaliza, se dice aquí —y no se toca el otro módulo—.

Se formalizan nueve flujos:

1. Ley ordinaria: iniciativa ([CE 87.1], [CE 87.2], [CE 87.3]), proyecto del Gobierno y tramitación
   de la proposición ([CE 88], [CE 89.1], [CE 89.2]), paso por el Senado con veto y levantamiento
   ([CE 90.1], [CE 90.2], [CE 90.3]) y sanción, promulgación y publicación ([CE 91]).
2. Ley orgánica: el mismo flujo con la votación final del [CE 81.2], la materia reservada del
   [CE 81.1] y el levantamiento del veto que corresponde a una ley orgánica.
3. Decreto-ley: dictado ([CE 86.1]), convalidación en treinta días ([CE 86.2]) y tramitación como
   proyecto ([CE 86.3]), con la variante de la derogación por falta de convalidación.
4. Reforma constitucional: iniciativa ([CE 166]) con su límite temporal ([CE 169]), aprobación
   ordinaria ([CE 167.1], [CE 167.2]) y solicitud de referéndum ([CE 167.3]); y la reforma agravada
   completa ([CE 168.1], [CE 168.2], [CE 168.3]).
5. Investidura fallida y repetición electoral: propuesta ([CE 99.1]), votaciones ([CE 99.3]),
   propuestas sucesivas ([CE 99.4]), disolución ([CE 99.5]) y elecciones ([CE 68.6], con el
   [CE 68.4] que fija cuándo termina el mandato), con el levantamiento del plazo del [CE 115.3].
6. Moción de censura: presentación ([CE 113.2]), plazos ([CE 113.3]), adopción por mayoría absoluta
   ([CE 113.1]) y efectos ([CE 114.2]), con la prohibición de disolver del [CE 115.2].
7. Estado de excepción: declaración ([CE 116.3]), suspensión de derechos ([CE 55.1]) y prohibición
   de disolver el Congreso ([CE 116.5]).
8. Tratado: requerimiento al Tribunal Constitucional ([CE 95.2]), autorización previa de las Cortes
   ([CE 94.1]) e incorporación al ordenamiento interno ([CE 96.1]), con la revisión previa del
   [CE 95.1].
9. Acceso a la autonomía: iniciativa ([CE 143.2]), proyecto de Estatuto ([CE 146]) y aprobación como
   ley orgánica ([CE 81.1], [CE 81.2], [CE 147.1]).

Cada flujo tiene un escenario concreto —350 diputados, un Senado de 265 miembros y días numerados—,
un `example` probado con `decide` que demuestra que el escenario completo es conforme y una variante
con un solo fallo que corta el flujo en el paso que falla. Los escenarios se declaran como `def` para
que la variante se obtenga con `{ … with … }` de un solo campo.

Los plazos se cuentan con `calendarioDeLosFlujos`, que se declara en este módulo y no en el núcleo:
día 0 es lunes, sábados y domingos no son hábiles (los mismos que `Calendario.conFinesDeSemana`) y
los meses van de fecha a fecha. Donde el módulo del paso no recibe un `Calendario` sino el número de
días ya computado (`IntervencionSenado.dias`, `dosMeses`), el flujo le pasa el número que ese
calendario produce, y lo dice en cada caso. `SolicitudReferendum.dias` es también un número ya
computado, pero de días hábiles y con los sábados por hábiles: el flujo lo cuenta con
`calendarioDel167_3.habilesEntre`, que es el cómputo del Reglamento del Senado (arts. 157 y 69.2).

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: la declaración del Tribunal Constitucional del [CE 95.2] y el dato «contiene
estipulaciones contrarias a la Constitución» del [CE 95.1] son campos independientes en
`TituloIII.Tratados`: nada obliga a que `Requerimiento.declaracion` y
`Tratado.contrarioALaConstitucion` digan lo mismo, de modo que un tratado declarado contrario por el
Tribunal podría prestar su consentimiento si el dato se deja en `false`. Este módulo lo ata con
`EscenarioTratado.DeclaracionCoherente`; la comprobación debería vivir en el módulo del título.
Caso: el Tribunal declara que hay contradicción (`declaracion := some true`) y el tratado lleva
`contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo la comprobación de
coherencia del flujo lo detiene.
Fuente: texto de los arts. 95.1 y 95.2, que hacen de la declaración del Tribunal el presupuesto de la
celebración.

Desajuste del modelo: la disolución del [CE 99.5] y el calendario electoral del [CE 68.6] no están
conectados en ningún módulo. `TituloIII.Camaras.CalendarioElectoral` cuenta los treinta a sesenta días
desde `finMandato` y el [CE 68.4] hace terminar el mandato «el día de la disolución de la Cámara»,
pero no hay ninguna función que lleve del decreto de disolución de `TituloV` a `finMandato`; el flujo
lo fija a mano en `EscenarioInvestidura.elecciones`, con `finMandato := diaDisolucion`.
Caso: disolución decretada el día 60 y elecciones el día 105: el flujo comprueba los cuarenta y cinco
días del art. 68.6, pero lo que hace de «fin del mandato» es un dato del escenario y no el resultado
del art. 99.5.
Fuente: texto de los arts. 68.4, 68.6 y 99.5.

Fricción: el [CE 90.2] levanta el veto del Senado por mayoría simple transcurridos dos meses,
cualquiera que sea la clase de ley, mientras que el [CE 81.2] exige la mayoría absoluta del Congreso en
una votación final sobre el conjunto del proyecto de ley orgánica y el Reglamento del Congreso
(art. 132.1.ª) no deja bajar de ella para levantar el veto de una ley orgánica. Son dos preceptos que
fijan mayorías distintas para el mismo paso: `IntervencionSenado.Supera` aplicado solo a una ley
orgánica daría por superado el Senado con la mayoría simple que el art. 81.2 no consiente.
Caso: veto de 140 senadores de 265 y ratificación del Congreso con 170 votos a favor y 165 en contra
pasados sesenta y un días: `Supera` es verdadero y `SuperaComoOrganica` es falso.
Fuente: CE arts. 81.2 y 90.2; Reglamento del Congreso, art. 132.1.ª; Sinopsis del art. 81
(https://constitucion.congreso.es/detalle-articulo?numero=81).

Laguna: el [CE 91] manda al Rey sancionar «en el plazo de quince días» las leyes aprobadas por las
Cortes, pero no dice qué ocurre si el plazo pasa sin sanción ni si esos quince días son naturales o
hábiles. El modelo separa la sanción hecha —`Sancion.Hecha`, los tres actos que el precepto pide del
Rey— del plazo en que ha de hacerse, y hace de la sanción hecha, y no del plazo, la condición de
`LeyPublicada`: el plazo es un mandato dirigido al Rey, que además responde de su cumplimiento ante las
Cámaras, y no una condición de validez de la ley. El flujo, en cambio, sí exige que el escenario cumpla
el plazo, porque su tarea es comprobar el encadenamiento de todos los pasos; lo que no puede es deducir
de ahí que la ley sancionada tarde no sea ley.
Caso: sanción el día vigésimo desde la aprobación por las Cortes: el escenario deja de ser conforme
—incumple el art. 91— y, sin embargo, `LeyPublicada` sigue siendo verdadero, porque la sanción tardía
está hecha y el texto no la priva de eficacia.
Fuente: texto del art. 91; CE arts. 56.3 y 64.1 (los actos del Rey van refrendados y la responsabilidad
es de quien los refrenda, no del plazo); Reglamento del Congreso, art. 90.1, que cuenta en días hábiles
solo «los plazos señalados por días en este Reglamento».

Laguna: el [CE 116.5] prohíbe disolver el Congreso mientras esté declarado un estado del art. 116, pero
no dice qué pasa si la disolución ya está decretada —y las elecciones convocadas— cuando el estado se
declara. El modelo evalúa `Disolucion.PermitidaPorEstado` en el momento del decreto y no tiene un
segundo control sobre un decreto anterior.
Caso: decreto de disolución el día 5 con elecciones el día 50 y estado de excepción declarado el día
10: la disolución era procedente cuando se decretó y el modelo no puede decir si las elecciones siguen
adelante.
Fuente: texto del art. 116.5, que no distingue la disolución decretada de la que se pretende decretar.

Interpretación: los quince días del [CE 167.3] son hábiles, contados desde el día siguiente al de la
aprobación y con los sábados como hábiles. El Reglamento del Congreso cuenta en días hábiles solo los
plazos «señalados por días en este Reglamento» (art. 90.1) y el de la Constitución no es uno de ellos,
pero el del Senado —que es el que desarrolla la solicitud de referéndum— computa en hábiles todos los
días salvo previsión en contra y tiene por tales los sábados (art. 69.2, con el art. 157 para el plazo
del 167.3).
Caso: la reforma del art. 49 se aprobó por el Senado el 25 de enero de 2024 y el plazo se cerró el 12
de febrero —quince días hábiles— y no el 9 de febrero, que es lo que darían quince días naturales.
Fuente: Reglamento del Senado, arts. 157 y 69.2; Sinopsis del art. 167
(https://constitucion.congreso.es/detalle-articulo?numero=167), que data el cierre de los plazos del
167.3 el 19 de agosto de 1992, el 12 de febrero de 2024 y el 12 de mayo de 2026.

Simplificación: los dos meses de `calendarioDeLosFlujos` son sesenta días, salvo contados desde el 1 de
enero —día 0—, que son cincuenta y nueve, para que el cómputo de fecha a fecha no sea siempre el mismo
número de días; los meses reales dependen del calendario y por eso los módulos reciben el plazo como
parámetro.
Caso: dos meses desde el día 0 vencen el día 59 y desde el día 10, el 70.
Fuente: Reglamento del Congreso, art. 90.1 («los señalados por meses de fecha a fecha»); Reglamento del
Senado, arts. 106.2 y 134.
-/

namespace LeyEspanola.CE.Flujos

open LeyEspanola
open LeyEspanola.CE

/-! ## El calendario de los flujos y utilidades de encadenamiento -/

/-- Calendario con que se cuentan los plazos de todos los flujos: día 0 es lunes, sábados y domingos
no son hábiles (los de `Calendario.conFinesDeSemana`) y los meses van de fecha a fecha, con dos meses
de cincuenta y nueve días desde el 1 de enero y de sesenta desde las demás fechas.
Simplificación: los meses no tienen treinta días exactos, pero el calendario los cuenta así para que la
distinción de fecha a fecha no desaparezca.
Caso: dos meses desde el día 0 vencen el día 59; desde el día 10, el 70.
Fuente: Reglamento del Congreso, art. 90.1; Reglamento del Senado, arts. 106.2, 133 y 134. -/
def calendarioDeLosFlujos : Calendario where
  habil := Calendario.conFinesDeSemana.habil
  masMeses d m := if m = 2 ∧ d = 0 then 59 else d + 30 * m

-- Viernes día 4: los dos días hábiles siguientes son el lunes 7 y el martes 8, y cinco días hábiles se
-- cumplen el viernes 11.
example : calendarioDeLosFlujos.DentroDeHabiles 4 8 2 := by decide
example : ¬ calendarioDeLosFlujos.DentroDeHabiles 4 9 2 := by decide
example : calendarioDeLosFlujos.TranscurridosHabiles 4 11 5 := by decide
example : ¬ calendarioDeLosFlujos.TranscurridosHabiles 4 10 5 := by decide

/-- Dos meses de fecha a fecha: cincuenta y nueve días desde el 1 de enero y sesenta desde el 1 de
julio (día 181). -/
example : calendarioDeLosFlujos.masMeses 0 2 = 59 ∧ calendarioDeLosFlujos.masMeses 181 2 = 241 := by
  decide

/-- [CE 90.2] Día en que las Cortes aprueban definitivamente el texto que sale del Senado: el del
acuerdo del Senado si se dejó pasar el plazo sin acuerdo, el de la ratificación del Congreso si hubo veto
y el del pronunciamiento del Congreso sobre las enmiendas si las hubo, que es el último acto del
procedimiento y no el acuerdo del Senado. Es el día desde el que el [CE 91] cuenta los quince días de la
sanción.
Desajuste del modelo: con enmiendas, el Congreso se pronuncia después de que el Senado las remita y
`IntervencionSenado` no tiene el dato de cuántos días pasan hasta entonces —solo `diasDesdeElVeto`—, de
modo que el número entra aquí como parámetro y cada escenario lo pone. Debería vivir en el módulo del
Título III, junto al del veto.
Caso: Senado que enmienda el día 40 y Congreso que se pronuncia el día 55: la aprobación es el día 55 y
no el 40, así que la sanción del 70 son quince días —justo el plazo— y no treinta.
Fuente: texto de los arts. 90.2 y 91; Reglamento del Congreso, art. 123 (el Congreso se pronuncia sobre
las enmiendas «aceptándolas o no»), que sitúa ese acto después del acuerdo del Senado. -/
def diaDeAprobacionPorLasCortes (i : TituloIII.Leyes.IntervencionSenado) (diasDesdeLasEnmiendas : Dia) :
    Dia :=
  if i.acuerdo = .veto then i.dias + i.diasDesdeElVeto
  else if i.acuerdo = .enmiendas then i.dias + diasDesdeLasEnmiendas
  else i.dias

/-- [CE 91] La sanción que sigue al paso por el Senado: los días del art. 91 se cuentan desde la
aprobación por las Cortes, que es el resultado del paso anterior.
Simplificación: los tres actos del art. 91 —sancionar, promulgar y ordenar la publicación— se dan por
hechos, porque lo que el flujo comprueba es el plazo y el encadenamiento; el escenario pone el día de la
sanción y la resta da los días transcurridos. Y el viaje del texto aprobado hasta el Rey no se modela:
el art. 91 cuenta desde que el Rey lo recibe y el flujo supone que lo recibe el mismo día en que las
Cortes lo aprueban, de modo que la sanción del día 16 de un texto que tardó un día en llegar sería
conforme en la realidad y no aquí.
Caso: texto aprobado por las Cortes el día 60 y sancionado el 70: diez días, dentro de los quince.
Fuente: texto del art. 91; Sinopsis del art. 91
(https://constitucion.congreso.es/detalle-articulo?numero=91), que cuenta el plazo desde la recepción
del texto por el Rey. -/
def sancionDesde (i : TituloIII.Leyes.IntervencionSenado) (diasDesdeLasEnmiendas : Dia)
    (diaSancion : Dia) : TituloIII.Leyes.Sancion :=
  { dias := diaSancion - diaDeAprobacionPorLasCortes i diasDesdeLasEnmiendas
    sancionada := true
    promulgada := true
    ordenaPublicacion := true }

/-! ## La iniciativa legislativa ([CE 87.1], [CE 87.2], [CE 87.3])

La usan el flujo de la ley ordinaria y el de la ley orgánica. Es un dato del escenario y no una
definición del título, porque los tres sujetos tienen requisitos propios en preceptos distintos. -/

/-- Iniciativa legislativa con los datos que cada sujeto necesita: los de la iniciativa popular
([CE 87.3]) y los delegados de la Asamblea autonómica ([CE 87.2]). -/
structure Iniciativa where
  /-- [CE 87.1] [CE 87.2] [CE 87.3] Sujeto que la ejerce. -/
  sujeto : SujetoIniciativa
  /-- [CE 87.3] Firmas y materia, cuando la ejerce la iniciativa popular. -/
  popular : TituloIII.Leyes.IniciativaPopular := ⟨0, .ordinaria⟩
  /-- [CE 87.2] Miembros de la Asamblea delegados para defender la proposición ante el Congreso. -/
  delegados : Nat := 0
  deriving Repr

/-- [CE 87.1] [CE 87.2] [CE 87.3] La iniciativa es conforme si el sujeto puede ejercerla con sus
requisitos: el Gobierno, el Congreso y el Senado sin ninguno más ([CE 87.1]); la Asamblea autonómica
con tres delegados como máximo ([CE 87.2]); y la popular con los mínimos del art. 87.3, que dejan fuera
las materias propias de ley orgánica, las tributarias, las internacionales y la prerrogativa de gracia.
-/
def Iniciativa.Conforme : Iniciativa → Prop
  | ⟨.popular, p, _⟩ => p.CumpleMinimosConstitucionales
  | ⟨.asambleaAutonomica, _, d⟩ => d ≤ 3
  | _ => True

instance : DecidablePred Iniciativa.Conforme := fun i => by
  obtain ⟨s, p, d⟩ := i
  cases s <;> simp only [Iniciativa.Conforme] <;> infer_instance

example : Iniciativa.Conforme { sujeto := .gobierno } := by decide
example : ¬ Iniciativa.Conforme { sujeto := .popular } := by decide
example : Iniciativa.Conforme { sujeto := .popular, popular := ⟨500000, .ordinaria⟩ } := by decide
example : Iniciativa.Conforme { sujeto := .asambleaAutonomica, delegados := 3 } := by decide
example : ¬ Iniciativa.Conforme { sujeto := .asambleaAutonomica, delegados := 4 } := by decide

/-- [CE 87.1] [CE 87.2] [CE 166] El sujeto de la iniciativa legislativa es el mismo del art. 166,
salvo la iniciativa popular, que el art. 166 deja fuera y cuyos mínimos no cubren la reforma. -/
theorem la_iniciativa_popular_no_inicia_una_reforma
    (p : TituloIII.Leyes.IniciativaPopular) (hp : ¬ p.CumpleMinimosConstitucionales) :
    ¬ Iniciativa.Conforme { sujeto := .popular, popular := p } ∧
      ¬ TituloX.PuedeIniciar .popular := by
  refine ⟨fun hc => hp hc, ?_⟩
  exact nofun

/-! ## Flujo 1. Ley ordinaria: [CE 87] → [CE 88] → [CE 90] → [CE 91] -/

/-- Escenario completo de una ley ordinaria: la iniciativa, el proyecto del Gobierno, la tramitación de
la proposición, el paso por el Senado con su plazo y el día en que el Rey sanciona. Los días se cuentan
desde la remisión del texto al Senado, que es el hito del art. 90.2. -/
structure EscenarioLeyOrdinaria where
  /-- [CE 87.1] [CE 87.2] [CE 87.3] Cómo se ejerció la iniciativa. -/
  iniciativa : Iniciativa
  /-- [CE 88] El proyecto que el Gobierno somete al Congreso. -/
  proyecto : TituloIII.Leyes.ProyectoDeLey
  /-- [CE 89.1] El Reglamento de la Cámara por el que se tramita. -/
  reglamento : TituloIII.Leyes.Reglamento := {}
  /-- [CE 89.2] La proposición, cuando la iniciativa no es del Gobierno. -/
  proposicion : TituloIII.Leyes.ProposicionDeLey := ⟨.congreso, .congreso, false⟩
  /-- [CE 90.1] [CE 90.2] Lo que el Senado hace con el texto recibido. -/
  senado : TituloIII.Leyes.IntervencionSenado
  /-- [CE 90.2] Los dos meses del Senado, ya computados en días de este calendario. -/
  dosMeses : Nat
  /-- [CE 90.2] Días desde el acuerdo del Senado hasta que el Congreso se pronuncia sobre sus enmiendas;
  solo cuenta si el Senado enmendó el texto. -/
  diasDesdeLasEnmiendas : Dia := 0
  /-- [CE 91] Día de la sanción, contado desde la remisión del texto al Senado. -/
  diaSancion : Dia
  deriving Repr

namespace EscenarioLeyOrdinaria

/-- [CE 90.2] El día en que las Cortes aprueban el texto definitivo, que alimenta el plazo del
art. 91. -/
def diaAprobacion (e : EscenarioLeyOrdinaria) : Dia :=
  diaDeAprobacionPorLasCortes e.senado e.diasDesdeLasEnmiendas

/-- [CE 91] La sanción de ese texto, con los días contados desde la aprobación por las Cortes. -/
def sancion (e : EscenarioLeyOrdinaria) : TituloIII.Leyes.Sancion :=
  sancionDesde e.senado e.diasDesdeLasEnmiendas e.diaSancion

/-- [CE 87.1] [CE 88] [CE 89.1] [CE 89.2] [CE 90.2] [CE 91] El escenario es conforme si la iniciativa
puede ejercerse, el proyecto cumple el art. 88, el Reglamento no cierra la iniciativa del art. 87, la
proposición que el Senado tome en consideración va al Congreso, el texto supera el paso por el Senado,
las Cortes lo aprueban antes de la sanción y la sanción cabe en los quince días del art. 91. La
conjunción no admite ningún paso saltado: cada campo se evalúa con la definición del módulo que lo
formaliza. -/
def Conforme (e : EscenarioLeyOrdinaria) : Prop :=
  e.iniciativa.Conforme ∧ e.proyecto.Conforme ∧ e.reglamento.Conforme ∧
    e.proposicion.SeRemiteAlCongreso ∧ e.senado.Supera e.dosMeses ∧
      e.diaAprobacion ≤ e.diaSancion ∧ e.sancion.Valida

instance (e : EscenarioLeyOrdinaria) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioLeyOrdinaria

/-- [CE 87.1] [CE 88] [CE 90.2] [CE 91] Una ley ordinaria del Gobierno de extremo a extremo: el
proyecto se aprueba en Consejo de Ministros con exposición de motivos y antecedentes y se somete al
Congreso; el Senado, que lo recibe el día 0, opone su veto el día 40 con 140 votos de 265 —mayoría
absoluta, luego hay veto—; el Congreso ratifica el texto inicial el día 60 con 180 votos de 350
—mayoría absoluta— y el Rey sanciona el día 70. -/
def leyOrdinariaDelGobierno : EscenarioLeyOrdinaria where
  iniciativa := { sujeto := .gobierno }
  proyecto :=
    { aprobadoEnConsejoDeMinistros := true
      exposicionDeMotivos := true
      antecedentes := true
      camara := .congreso }
  senado :=
    { dias := 40
      acuerdo := .veto
      votacionVeto := { miembros := 265, aFavor := 140, enContra := 120, abstenciones := 5 }
      votacionCongreso := { miembros := 350, aFavor := 180, enContra := 165, abstenciones := 5 }
      diasDesdeElVeto := 20 }
  dosMeses := 61
  diaSancion := 70

example : leyOrdinariaDelGobierno.Conforme := by decide

/-- [CE 91] La misma ley con la sanción el día 90: veinte días desde la aprobación por las Cortes, más
de los quince del art. 91. -/
example : ¬ ({ leyOrdinariaDelGobierno with diaSancion := 90 } : EscenarioLeyOrdinaria).Conforme := by
  decide

/-- [CE 91] La sanción tardía no deshace la ley: el mismo escenario, que no cumple el plazo de los quince
días, tiene la sanción hecha y la ley publicada, porque lo que publica la ley es `Sancion.Hecha` y no
`Sancion.EnPlazo`. -/
example :
    ({ leyOrdinariaDelGobierno with diaSancion := 90 } : EscenarioLeyOrdinaria).sancion.Hecha ∧
      TituloIII.Leyes.LeyPublicada
        ({ leyOrdinariaDelGobierno with diaSancion := 90 } : EscenarioLeyOrdinaria).senado
        ({ leyOrdinariaDelGobierno with diaSancion := 90 } : EscenarioLeyOrdinaria).sancion 61 := by
  decide

/-- [CE 90.2] Variante con un solo fallo: el Congreso ratifica el texto inicial con 170 votos a favor y
165 en contra —mayoría simple— el día 20 desde la interposición del veto, cuando todavía no han pasado
dos meses. La mayoría simple solo levanta el veto pasado ese plazo, así que el veto sigue en pie y el
proyecto no llega al Rey. -/
def leyOrdinariaConVetoNoLevantado : EscenarioLeyOrdinaria :=
  { leyOrdinariaDelGobierno with
    senado :=
      { leyOrdinariaDelGobierno.senado with
        votacionCongreso := { miembros := 350, aFavor := 170, enContra := 165, abstenciones := 15 } } }

/-- [CE 90.2] La iniciativa, el proyecto y el plazo del Senado se cumplen; el paso que corta el flujo es
el del art. 90.2: antes de dos meses la mayoría simple no levanta el veto. -/
example :
    leyOrdinariaConVetoNoLevantado.iniciativa.Conforme ∧
      leyOrdinariaConVetoNoLevantado.proyecto.Conforme ∧
        ¬ leyOrdinariaConVetoNoLevantado.senado.Supera leyOrdinariaConVetoNoLevantado.dosMeses ∧
          ¬ leyOrdinariaConVetoNoLevantado.Conforme := by
  decide

/-- [CE 90.2] La misma ratificación, sesenta y un días después de la interposición, sí levanta el veto:
es la mayoría simple que el apartado permite pasados los dos meses. -/
example :
    ({ leyOrdinariaConVetoNoLevantado with
        senado := { leyOrdinariaConVetoNoLevantado.senado with diasDesdeElVeto := 61 } } :
        EscenarioLeyOrdinaria).senado.Supera 61 := by
  decide

/-- [CE 88] [CE 90.2] [CE 91] Un escenario conforme publica la ley del art. 91: la conjunción de los
pasos no deja ninguna vía en la que la ley se publique sin haber pasado por el Senado. Lo que hace la
ley es la sanción hecha —sancionar, promulgar y ordenar la publicación— y no el plazo: el `Conforme`
del flujo comprueba además los quince días, pero `LeyPublicada` se cumple con `Sancion.Hecha`. -/
theorem el_escenario_publica_la_ley (e : EscenarioLeyOrdinaria) (h : e.Conforme) :
    TituloIII.Leyes.LeyPublicada e.senado e.sancion e.dosMeses := by
  obtain ⟨-, -, -, -, hsenado, -, hsancion⟩ := h
  exact ⟨hsenado, hsancion.1⟩

/-- [CE 89.1] [CE 89.2] Variante con un solo fallo en la tramitación: el Senado toma en consideración la
proposición y el Reglamento pretende tramitarla en el propio Senado. El art. 89.2 la manda al Congreso y
el flujo se corta antes del paso por el Senado del art. 90. -/
example :
    ¬ ({ leyOrdinariaDelGobierno with
          proposicion := ⟨.senado, .senado, false⟩ } : EscenarioLeyOrdinaria).proposicion.SeRemiteAlCongreso ∧
      ¬ ({ leyOrdinariaDelGobierno with
            proposicion := ⟨.senado, .senado, false⟩ } : EscenarioLeyOrdinaria).Conforme := by
  decide

/-- [CE 89.1] Un Reglamento que, con la excusa de la prioridad de los proyectos de ley, cerrara la
iniciativa del art. 87 no sirve de cauce a la tramitación. -/
example :
    ¬ ({ leyOrdinariaDelGobierno with
          reglamento := { laPrioridadImpideLaIniciativa := true } } :
        EscenarioLeyOrdinaria).Conforme := by
  decide

/-- [CE 91] Sin sanción hecha no hay ley publicada, aunque el escenario tenga todos los demás pasos: la
comprobación del art. 91 no se puede sustituir por la del art. 90, y el plazo no entra en ella. -/
theorem sin_la_sancion_no_hay_ley (e : EscenarioLeyOrdinaria)
    (h : ¬ e.sancion.Hecha) : ¬ TituloIII.Leyes.LeyPublicada e.senado e.sancion e.dosMeses :=
  TituloIII.Leyes.sin_sancion_no_hay_ley e.senado e.sancion e.dosMeses h

/-! ## Flujo 2. Ley orgánica: [CE 81] con el mismo recorrido del [CE 90] -/

/-- [CE 81.2] [CE 90.2] El paso por el Senado de un proyecto de ley orgánica: la misma votación final
sobre el conjunto del art. 81.2 es la ratificación del art. 90.2, de modo que una sola `Votacion`
alimenta los dos preceptos. -/
def senadoDeLeyOrganica (v : Votacion) (i : TituloIII.Leyes.IntervencionSenado) :
    TituloIII.Leyes.IntervencionSenado :=
  { i with votacionCongreso := v }

/-- [CE 81.2] [CE 90.2] El veto de una ley orgánica solo se levanta con la mayoría absoluta del
art. 81.2, también pasados dos meses: el art. 90.2 abre la mayoría simple a cualquier ley y el
Reglamento del Congreso (art. 132.1.ª) no la deja bajar para las orgánicas. Es la fricción entre los dos
preceptos que este módulo documenta. -/
def SuperaComoOrganica (v : Votacion) (i : TituloIII.Leyes.IntervencionSenado) (dosMeses : Nat) :
    Prop :=
  (senadoDeLeyOrganica v i).Supera dosMeses ∧
    (i.acuerdo = .veto → TituloIII.Leyes.VetoLevantadoEnLeyOrganica v)

instance (v : Votacion) (i : TituloIII.Leyes.IntervencionSenado) (dosMeses : Nat) :
    Decidable (SuperaComoOrganica v i dosMeses) := by
  unfold SuperaComoOrganica
  infer_instance

/-- Escenario de una ley orgánica: el mismo recorrido del flujo 1 con la votación final del art. 81.2,
que es también la ratificación del veto, y la materia reservada del art. 81.1. -/
structure EscenarioLeyOrganica where
  /-- [CE 87.1] [CE 87.2] [CE 87.3] Cómo se ejerció la iniciativa. -/
  iniciativa : Iniciativa
  /-- [CE 81.1] Materia sobre la que versa el proyecto. -/
  materia : Materia
  /-- [CE 88] El proyecto que el Gobierno somete al Congreso. -/
  proyecto : TituloIII.Leyes.ProyectoDeLey
  /-- [CE 81.2] [CE 90.2] Votación final del Congreso sobre el conjunto del proyecto. -/
  votacionFinal : Votacion
  /-- [CE 81.2] ¿Recayó sobre el conjunto del proyecto y no sobre partes sueltas? -/
  sobreElConjunto : Bool
  /-- [CE 90.2] Lo que el Senado hace; el voto del Congreso es `votacionFinal`. -/
  senado : TituloIII.Leyes.IntervencionSenado
  /-- [CE 90.2] Los dos meses del Senado, ya computados. -/
  dosMeses : Nat
  /-- [CE 90.2] Días desde el acuerdo del Senado hasta que el Congreso se pronuncia sobre sus enmiendas;
  solo cuenta si el Senado enmendó el texto. -/
  diasDesdeLasEnmiendas : Dia := 0
  /-- [CE 91] Día de la sanción, contado desde la remisión del texto al Senado. -/
  diaSancion : Dia
  deriving Repr

namespace EscenarioLeyOrganica

/-- [CE 81.2] [CE 90.2] El Senado con la votación final del Congreso en lugar de la suya. -/
def senadoConLaVotacion (e : EscenarioLeyOrganica) : TituloIII.Leyes.IntervencionSenado :=
  senadoDeLeyOrganica e.votacionFinal e.senado

/-- [CE 91] La sanción, con los días contados desde la aprobación por las Cortes. -/
def sancion (e : EscenarioLeyOrganica) : TituloIII.Leyes.Sancion :=
  sancionDesde e.senadoConLaVotacion e.diasDesdeLasEnmiendas e.diaSancion

/-- [CE 81.1] [CE 81.2] [CE 88] [CE 90.2] [CE 91] El escenario es conforme si la iniciativa puede
ejercerse, la materia está reservada a ley orgánica, el proyecto cumple el art. 88, la votación final
sobre el conjunto alcanza la mayoría absoluta del art. 81.2, el Senado se supera con la mayoría que
corresponde a una ley orgánica y la sanción cabe en los quince días del art. 91. -/
def Conforme (e : EscenarioLeyOrganica) : Prop :=
  e.iniciativa.Conforme ∧ e.materia.ReservadaALeyOrganica ∧ e.proyecto.Conforme ∧
    TituloIII.Leyes.AprobadaLeyOrganica ⟨e.votacionFinal, e.sobreElConjunto⟩ ∧
      SuperaComoOrganica e.votacionFinal e.senado e.dosMeses ∧
        diaDeAprobacionPorLasCortes e.senadoConLaVotacion e.diasDesdeLasEnmiendas ≤ e.diaSancion ∧
          e.sancion.Valida

instance (e : EscenarioLeyOrganica) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioLeyOrganica

/-- [CE 81.1] [CE 81.2] [CE 90.2] [CE 91] Una ley orgánica de desarrollo de los derechos
fundamentales: el Congreso aprueba el conjunto con 180 votos de 350 —mayoría absoluta—, el Senado opone
su veto con 140 de 265 y el Congreso lo levanta con la misma votación final el día 101, y el Rey
sanciona el día 110. -/
def leyOrganicaDeDerechos : EscenarioLeyOrganica where
  iniciativa := { sujeto := .gobierno }
  materia := .organica .desarrolloDerechosFundamentales
  proyecto :=
    { aprobadoEnConsejoDeMinistros := true
      exposicionDeMotivos := true
      antecedentes := true
      camara := .congreso }
  votacionFinal := { miembros := 350, aFavor := 180, enContra := 165, abstenciones := 5 }
  sobreElConjunto := true
  senado :=
    { dias := 40
      acuerdo := .veto
      votacionVeto := { miembros := 265, aFavor := 140, enContra := 120, abstenciones := 5 }
      diasDesdeElVeto := 61 }
  dosMeses := 61
  diaSancion := 110

example : leyOrganicaDeDerechos.Conforme := by decide

/-- [CE 81.2] Variante con un solo fallo: el Congreso vota por partes y no sobre el conjunto del
proyecto, aunque la mayoría absoluta sea holgada. La iniciativa, la materia, el proyecto, el Senado y la
sanción se cumplen; el paso que corta el flujo es la votación final del art. 81.2. -/
def leyOrganicaVotadaPorPartes : EscenarioLeyOrganica :=
  { leyOrganicaDeDerechos with sobreElConjunto := false }

/-- [CE 81.2] La mayoría absoluta sobre partes sueltas no aprueba la ley orgánica: el flujo se corta en
la votación final. -/
example :
    leyOrganicaVotadaPorPartes.iniciativa.Conforme ∧
      leyOrganicaVotadaPorPartes.materia.ReservadaALeyOrganica ∧
        leyOrganicaVotadaPorPartes.senadoConLaVotacion.Supera leyOrganicaVotadaPorPartes.dosMeses ∧
          ¬ TituloIII.Leyes.AprobadaLeyOrganica
              ⟨leyOrganicaVotadaPorPartes.votacionFinal, false⟩ ∧
            ¬ leyOrganicaVotadaPorPartes.Conforme := by
  decide

/-- [CE 81.2] [CE 90.2] La fricción entre los dos preceptos, en un solo enunciado: con 170 votos de 350
y sesenta y un días desde el veto, `Supera` da por superado el Senado —mayoría simple pasados dos
meses— y `SuperaComoOrganica` no, porque falta la mayoría absoluta del art. 81.2. -/
theorem la_mayoria_simple_no_levanta_el_veto_de_una_ley_organica :
    (senadoDeLeyOrganica { miembros := 350, aFavor := 170, enContra := 165 }
        { dias := 40, acuerdo := .veto
          votacionVeto := { miembros := 265, aFavor := 140, enContra := 120 }
          diasDesdeElVeto := 61 }).Supera 61 ∧
      ¬ SuperaComoOrganica { miembros := 350, aFavor := 170, enContra := 165 }
          { dias := 40, acuerdo := .veto
            votacionVeto := { miembros := 265, aFavor := 140, enContra := 120 }
            diasDesdeElVeto := 61 } 61 := by
  decide

/-- [CE 81.2] Una ley orgánica aprobada también habría superado la mayoría simple de una votación
ordinaria: el art. 81.2 añade la mayoría absoluta, no la sustituye. -/
theorem la_ley_organica_supera_la_mayoria_simple (e : EscenarioLeyOrganica)
    (hc : e.votacionFinal.Coherente) (h : e.Conforme) :
    Mayoria.simple.Alcanza e.votacionFinal :=
  TituloIII.Leyes.ley_organica_supera_la_mayoria_simple ⟨e.votacionFinal, e.sobreElConjunto⟩ hc
    h.2.2.2.1

/-! ## Flujo 3. Decreto-ley: [CE 86.1] → [CE 86.2] → [CE 86.3] -/

/-- Escenario de un decreto-ley que se convalida y se tramita como proyecto: el decreto con su plazo y
su pronunciamiento, el día en que las Cortes acuerdan tramitarlo y el resto del recorrido de una ley.
Los días del decreto y el día de la tramitación se cuentan desde la promulgación. -/
structure EscenarioDecretoLey where
  /-- [CE 86.1] [CE 86.2] El decreto-ley: presupuesto habilitante, materias, plazo y pronunciamiento. -/
  decreto : TituloIII.Leyes.DecretoLey
  /-- [CE 86.3] Día, desde la promulgación, en que las Cortes acuerdan tramitarlo como proyecto. -/
  diaTramitacion : Dia
  /-- [CE 88] El proyecto de ley en que se convierte. -/
  proyecto : TituloIII.Leyes.ProyectoDeLey
  /-- [CE 90.2] [CE 90.3] Lo que el Senado hace con él; la tramitación es urgente. -/
  senado : TituloIII.Leyes.IntervencionSenado
  /-- [CE 90.2] Los dos meses del Senado, ya computados. -/
  dosMeses : Nat
  /-- [CE 90.2] Días desde el acuerdo del Senado hasta que el Congreso se pronuncia sobre sus enmiendas;
  solo cuenta si el Senado enmendó el texto. -/
  diasDesdeLasEnmiendas : Dia := 0
  /-- [CE 91] Día de la sanción, contado desde la remisión del texto al Senado. -/
  diaSancion : Dia
  deriving Repr

namespace EscenarioDecretoLey

/-- [CE 91] La sanción del proyecto en que se convirtió el decreto-ley. -/
def sancion (e : EscenarioDecretoLey) : TituloIII.Leyes.Sancion :=
  sancionDesde e.senado e.diasDesdeLasEnmiendas e.diaSancion

/-- [CE 86.1] [CE 86.2] [CE 86.3] [CE 88] [CE 90.2] [CE 91] El escenario es conforme si el
decreto-ley se convalida dentro de los treinta días, las Cortes acuerdan tramitarlo como proyecto dentro
de ese mismo plazo, el proyecto cumple el art. 88, el Senado se supera y la sanción cabe en los quince
días. -/
def Conforme (e : EscenarioDecretoLey) : Prop :=
  e.decreto.Convalidado ∧ TituloIII.Leyes.CabeTramitacionComoProyecto e.diaTramitacion ∧
    e.proyecto.Conforme ∧ e.senado.Supera e.dosMeses ∧
      diaDeAprobacionPorLasCortes e.senado e.diasDesdeLasEnmiendas ≤ e.diaSancion ∧ e.sancion.Valida

instance (e : EscenarioDecretoLey) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioDecretoLey

/-- [CE 86.1] [CE 86.2] [CE 86.3] Un decreto-ley de urgencia ordinaria convalidado el día 20, tramitado
como proyecto el 25 —dentro de los treinta días—, aprobado por las Cortes tras un Senado que deja pasar
los veinte días naturales del procedimiento de urgencia y sancionado el día 30. -/
def decretoLeyConvalidado : EscenarioDecretoLey where
  decreto :=
    { urgenteNecesidad := true
      ambito := { articulos := [97, 103] }
      dias := 20
      congresoReunido := true
      pronunciamiento := some .convalidacion }
  diaTramitacion := 25
  proyecto :=
    { aprobadoEnConsejoDeMinistros := true
      exposicionDeMotivos := true
      antecedentes := true
      camara := .congreso }
  senado := { dias := 21, urgente := true }
  dosMeses := 61
  diaSancion := 30

example : decretoLeyConvalidado.Conforme := by decide

/-- [CE 86.2] Variante con un solo fallo: el Congreso debate el decreto-ley el día 43 —pasado el plazo
de los treinta días, se cuente en naturales o en días hábiles— y no se pronuncia. Falta la convalidación
y con ella la vigencia de la disposición y la posibilidad de tramitarla como proyecto del art. 86.3. -/
def decretoLeySinConvalidar : EscenarioDecretoLey :=
  { decretoLeyConvalidado with
    decreto := { decretoLeyConvalidado.decreto with dias := 43, pronunciamiento := none }
    diaTramitacion := 45 }

/-- [CE 86.2] [CE 86.3] El flujo se corta en la convalidación: sin pronunciamiento dentro de los treinta
días el decreto-ley no está convalidado ni vigente, y el día 45 ya no cabe tramitarlo como proyecto. -/
example :
    ¬ decretoLeySinConvalidar.decreto.Convalidado ∧
      ¬ decretoLeySinConvalidar.decreto.Vigente ∧
        ¬ TituloIII.Leyes.CabeTramitacionComoProyecto 45 ∧
          ¬ decretoLeySinConvalidar.Conforme := by
  decide

/-- [CE 86.3] La tramitación como proyecto solo cabe dentro de los treinta días del art. 86.2: agotados
los treinta días de su calendario —naturales por defecto—, ya no. -/
theorem el_decreto_ley_no_se_tramita_pasado_el_plazo (cal : Calendario) (d : Dia)
    (h : 30 < cal.habilesEntre 0 d) : ¬ TituloIII.Leyes.CabeTramitacionComoProyecto d cal :=
  TituloIII.Leyes.fuera_de_plazo_no_hay_tramitacion_como_proyecto d cal h

/-- [CE 86.1] Un decreto-ley que afecta a una materia vedada del apartado 1 no se convalida, por mucho
que el Congreso lo vote. -/
theorem el_decreto_ley_vedado_no_se_convalida (d : TituloIII.Leyes.DecretoLey)
    (h : d.ambito.Vedado) : ¬ d.Convalidado := by
  intro hc
  exact hc.1.2 h

/-! ## Flujo 4. Reforma constitucional: [CE 166], [CE 169], [CE 167] y [CE 168] -/

/-- Calendario con que se cuenta el plazo del [CE 167.3]: los sábados son hábiles y los domingos no, que
es el cómputo del Reglamento del Senado —los plazos por días se cuentan en hábiles salvo previsión en
contra y los sábados son hábiles (arts. 69.2 y 157)— y el que el modelo del art. 167.3 adopta para las
dos Cámaras. Los meses van de fecha a fecha como en `calendarioDeLosFlujos`.
Simplificación: el calendario no tiene festivos, de modo que un festivo en medio retrasaría el cierre
del plazo un día y aquí no se ve; los quince días se cuentan desde el día siguiente a la aprobación,
como todos los plazos por días.
Caso: aprobación el día 100 —lunes— y solicitud el 119 —también lunes—: diecinueve días de fecha a fecha
pero dieciséis hábiles, porque los domingos 104, 111 y 118 no cuentan; el sábado 117 sí cuenta.
Fuente: Reglamento del Senado, arts. 69.2 y 157; CE art. 167.3. -/
def calendarioDel167_3 : Calendario where
  habil d := d % 7 ≠ 6
  masMeses := calendarioDeLosFlujos.masMeses

/-- Escenario de una reforma constitucional por el procedimiento ordinario: la coyuntura, el sujeto que
la inicia, los artículos que revisa, la votación final de cada Cámara y las dos fechas del referéndum
del art. 167.3. -/
structure EscenarioReformaOrdinaria where
  /-- [CE 169] Coyuntura en que se inicia. -/
  coyuntura : Coyuntura
  /-- [CE 166] Quién la inicia. -/
  sujeto : SujetoIniciativa
  /-- [CE 167.1] [CE 168.1] Propuesta: revisión total o artículos afectados. -/
  propuesta : TituloX.Propuesta
  /-- [CE 167.1] [CE 167.2] Votación final de cada Cámara sobre el mismo texto. -/
  votacion : TituloX.VotacionCortes
  /-- [CE 167.3] Día de la aprobación por las Cortes: desde el día siguiente corren los quince días
  hábiles del plazo para pedir el referéndum. -/
  diaAprobacion : Dia
  /-- [CE 167.3] Día de la solicitud de referéndum: los días hábiles que lo separan de la aprobación
  son el `dias` que recibe `SolicitudReferendum`. -/
  diaSolicitud : Dia
  /-- [CE 167.3] Diputados que la solicitan. -/
  solicitantesCongreso : Nat
  /-- [CE 167.3] Senadores que la solicitan. -/
  solicitantesSenado : Nat
  deriving Repr

namespace EscenarioReformaOrdinaria

/-- [CE 167.3] Las dos solicitudes posibles, del Congreso y del Senado, con los días hábiles que han
pasado desde la aprobación: el plazo del art. 167.3 se mide con esas dos fechas y el calendario del
precepto, que tiene los sábados por hábiles.
Simplificación: el cómputo salta solo los domingos, porque el calendario no tiene festivos, y trunca en
cero, de modo que una solicitud anterior a la aprobación contaría cero días y pasaría el plazo; el
escenario pone siempre la solicitud después de la aprobación.
Caso: aprobación el día 100 y solicitud el 110: nueve días hábiles —el domingo 104 no cuenta—, dentro de
los quince; la del 119 son dieciséis —los domingos 104, 111 y 118 no cuentan— y queda fuera.
Fuente: CE art. 167.3; Reglamento del Senado, arts. 157 y 69.2, que computan el plazo del 167.3 en días
hábiles y tienen por hábiles los sábados. -/
def solicitudes (e : EscenarioReformaOrdinaria) : List TituloX.SolicitudReferendum :=
  [ { camara := .congreso
      solicitantes := e.solicitantesCongreso
      miembros := 350
      dias := calendarioDel167_3.habilesEntre e.diaAprobacion e.diaSolicitud },
    { camara := .senado
      solicitantes := e.solicitantesSenado
      miembros := 265
      dias := calendarioDel167_3.habilesEntre e.diaAprobacion e.diaSolicitud } ]

/-- [CE 166] [CE 167.1] [CE 167.2] [CE 169] La reforma queda aprobada si puede iniciarse en esa
coyuntura, el procedimiento que le corresponde es el ordinario del art. 167 y las Cámaras la aprueban
con las mayorías del apartado 1 o del apartado 2. -/
def Aprobada (e : EscenarioReformaOrdinaria) : Prop :=
  TituloX.PuedeIniciar e.sujeto ∧ TituloX.PuedeIniciarseEn e.coyuntura ∧
    TituloX.procedimiento e.propuesta = .ordinario ∧ TituloX.AprobadaOrdinaria e.votacion

instance (e : EscenarioReformaOrdinaria) : Decidable e.Aprobada := by
  unfold Aprobada
  infer_instance

/-- [CE 167.3] El escenario es conforme si la reforma queda aprobada y alguien pide el referéndum en los
quince días hábiles siguientes. -/
def Conforme (e : EscenarioReformaOrdinaria) : Prop :=
  e.Aprobada ∧ TituloX.HayReferendumOrdinario e.solicitudes

instance (e : EscenarioReformaOrdinaria) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioReformaOrdinaria

/-- [CE 166] [CE 167.1] [CE 167.3] La reforma del art. 49 por el procedimiento ordinario —no está en las
partes protegidas del art. 168.1—: tres quintos de cada Cámara (240 de 350 y 160 de 265), y treinta y
cinco diputados piden el referéndum el día 110, nueve días hábiles después de la aprobación. -/
def reformaDel49 : EscenarioReformaOrdinaria where
  coyuntura := Coyuntura.normal
  sujeto := .gobierno
  propuesta := { articulos := [49] }
  votacion :=
    { congreso := { miembros := 350, aFavor := 240, enContra := 100, abstenciones := 10 }
      senado := { miembros := 265, aFavor := 160, enContra := 100, abstenciones := 5 } }
  diaAprobacion := 100
  diaSolicitud := 110
  solicitantesCongreso := 35
  solicitantesSenado := 26

example : reformaDel49.Conforme := by decide

/-- [CE 167.3] El sábado cuenta en el plazo del art. 167.3: del lunes 100 al sábado 117 hay quince días
hábiles con el calendario del precepto y doce si se dejan fuera los sábados, y del 100 al lunes 119,
dieciséis y trece. El 119 la solicitud está fuera de plazo con el cómputo del Reglamento y dentro con el
de los días de oficina. -/
example :
    calendarioDel167_3.habilesEntre 100 117 = 15 ∧
      calendarioDeLosFlujos.habilesEntre 100 117 = 12 ∧
        calendarioDel167_3.habilesEntre 100 119 = 16 ∧
          calendarioDeLosFlujos.habilesEntre 100 119 = 13 := by
  decide

/-- [CE 167.3] Variante con un solo fallo: la solicitud llega el día 119, dieciséis días hábiles después
de la aprobación. La reforma está aprobada, pero el referéndum ya no es obligatorio y el flujo se corta
en el último paso. -/
def reformaConSolicitudExtemporanea : EscenarioReformaOrdinaria :=
  { reformaDel49 with diaSolicitud := 119 }

/-- [CE 167.3] Los quince días son un plazo y no una formalidad: pasados, la solicitud no vale y no hay
referéndum. -/
example :
    reformaConSolicitudExtemporanea.Aprobada ∧
      ¬ TituloX.HayReferendumOrdinario reformaConSolicitudExtemporanea.solicitudes ∧
        ¬ reformaConSolicitudExtemporanea.Conforme := by
  decide

/-- [CE 169] Con un estado excepcional en vigor no puede iniciarse la reforma: el flujo no llega a
aprobarse aunque las Cámaras la voten. -/
example :
    ¬ ({ reformaDel49 with coyuntura := { estado := some .alarma } } :
        EscenarioReformaOrdinaria).Aprobada := by
  decide

/-- [CE 167.3] La reforma aprobada solo va a referéndum si lo pide una décima parte de una Cámara:
dieciocho diputados de 350 no bastan y treinta y cinco sí. -/
theorem la_decima_parte_pide_el_referendum :
    ¬ TituloX.SolicitudReferendum.Valida ⟨.congreso, 18, 350, 10⟩ ∧
      TituloX.SolicitudReferendum.Valida ⟨.congreso, 35, 350, 15⟩ := by
  decide

/-- Escenario de la reforma agravada: la coyuntura, el sujeto, la propuesta protegida y el trámite
completo del art. 168. -/
structure EscenarioReformaAgravada where
  /-- [CE 169] Coyuntura en que se inicia. -/
  coyuntura : Coyuntura
  /-- [CE 166] Quién la inicia. -/
  sujeto : SujetoIniciativa
  /-- [CE 168.1] La propuesta, que ha de tocar una parte protegida o ser total. -/
  propuesta : TituloX.Propuesta
  /-- [CE 168.1] [CE 168.2] [CE 168.3] El trámite: principio, disolución, ratificación, texto y
  referéndum. -/
  tramite : TituloX.TramiteAgravado
  deriving Repr

namespace EscenarioReformaAgravada

/-- [CE 166] [CE 168.1] [CE 168.3] [CE 169] La reforma agravada es conforme si puede iniciarse, el
procedimiento que le corresponde es el del art. 168 y el trámite completo —dos tercios del principio,
disolución, ratificación, dos tercios del texto y referéndum— se cumple. -/
def Conforme (e : EscenarioReformaAgravada) : Prop :=
  TituloX.PuedeIniciar e.sujeto ∧ TituloX.PuedeIniciarseEn e.coyuntura ∧
    TituloX.procedimiento e.propuesta = .agravado ∧ e.tramite.Aprobada

instance (e : EscenarioReformaAgravada) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioReformaAgravada

/-- [CE 168.1] [CE 168.2] [CE 168.3] La reforma agravada completa del Título II: el principio obtiene
dos tercios de las dos Cámaras, las Cortes se disuelven, las nuevas ratifican la decisión —el Congreso
con 140 votos y 110 abstenciones, el Senado con 133 de 265—, aprueban el texto por dos tercios y el
referéndum lo ratifica. -/
def reformaDelTituloII : EscenarioReformaAgravada where
  coyuntura := Coyuntura.normal
  sujeto := .congreso
  propuesta := { articulos := [57] }
  tramite := TituloX.tramiteAgravado 133

example : reformaDelTituloII.Conforme := by decide

/-- [CE 168.2] Variante con un solo fallo: el Senado elegido ratifica la decisión con 130 votos de 265,
sin llegar a la mayoría absoluta. El principio, la disolución, la ratificación del Congreso y el texto
por dos tercios se cumplen; el paso que corta el flujo es la ratificación del Senado. -/
def reformaAgravadaSinRatificacionDelSenado : EscenarioReformaAgravada :=
  { reformaDelTituloII with
    tramite :=
      { TituloX.tramiteAgravado 133 with
        ratificacionSenado := { miembros := 265, aFavor := 130, enContra := 135 } } }

/-- [CE 168.2] Sin la mayoría absoluta del Senado no hay ratificación y la reforma agravada no sigue,
aunque el texto se aprobara después por dos tercios. -/
example :
    Mayoria.dosTercios.Alcanza reformaAgravadaSinRatificacionDelSenado.tramite.principio.congreso ∧
      reformaAgravadaSinRatificacionDelSenado.tramite.disolucion = true ∧
        ¬ reformaAgravadaSinRatificacionDelSenado.tramite.AprobadaPorCortes ∧
          ¬ reformaAgravadaSinRatificacionDelSenado.Conforme := by
  decide

/-- [CE 168.3] El referéndum de la reforma agravada es obligatorio: aprobado todo por las Cortes, sin
referéndum favorable no hay reforma. -/
example :
    ({ reformaDelTituloII with
        tramite := { TituloX.tramiteAgravado 133 with referendum := false } } :
        EscenarioReformaAgravada).tramite.AprobadaPorCortes ∧
      ¬ ({ reformaDelTituloII with
            tramite := { TituloX.tramiteAgravado 133 with referendum := false } } :
            EscenarioReformaAgravada).Conforme := by
  decide

/-- [CE 168.1] La reforma del Título II no cabe por el procedimiento ordinario: el flujo agravado exige
que el art. 168.1 la mande por ahí. -/
theorem el_titulo_ii_no_va_por_el_167 (e : EscenarioReformaAgravada)
    (h : TituloX.procedimiento e.propuesta = .ordinario) : ¬ e.Conforme := by
  intro hc
  have hproc := hc.2.2.1
  rw [h] at hproc
  exact absurd hproc (by decide)

/-! ## Flujo 5. Investidura fallida y repetición electoral: [CE 99] → [CE 115.3] → [CE 68.6] -/

/-- Escenario de una investidura que se agota: el proceso del Título IV con sus propuestas sucesivas, el
día en que se aprecia el vencimiento, la disolución que se decreta y los días de las elecciones. -/
structure EscenarioInvestidura where
  /-- [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] El proceso de investidura completo. -/
  proceso : TituloIV.Proceso
  /-- [CE 99.5] Día en que se aprecia que el plazo de dos meses ha transcurrido. -/
  hoy : Dia
  /-- [CE 99.5] [CE 115.1] Día del decreto de disolución. -/
  diaDisolucion : Dia
  /-- [CE 68.6] Día de las elecciones. -/
  diaElecciones : Dia
  /-- [CE 68.6] Día de convocatoria del Congreso electo. -/
  diaConvocatoria : Dia
  /-- [CE 115.1] [CE 99.5] La disolución decretada. -/
  disolucion : TituloV.Disolucion
  deriving Repr

namespace EscenarioInvestidura

/-- [CE 99.5] [CE 115.3] El contexto del art. 115 que produce el agotamiento del plazo de investidura:
el dato sale de `Proceso.ProcedeDisolucion` y no de un indicador suelto. -/
def contexto (e : EscenarioInvestidura) : TituloV.Contexto :=
  TituloV.Contexto.porAgotamiento {} e.proceso calendarioDeLosFlujos e.hoy

/-- [CE 68.6] El calendario electoral que sigue a la disolución: el mandato termina el día de la
disolución ([CE 68.4]) y desde ahí se cuentan los treinta a sesenta días de las elecciones.
Interpretación: la disolución anticipada hace terminar el mandato el día del decreto, que es lo que dice
el art. 68.4; los módulos no traen la función que lleva del decreto al calendario, así que el flujo fija
`finMandato` con el día de la disolución.
Caso: decreto de disolución el día 60 y elecciones el 105: cuarenta y cinco días, dentro del plazo; con
el día 125 serían sesenta y cinco y no cabrían.
Fuente: CE arts. 68.4 y 68.6. -/
def elecciones (e : EscenarioInvestidura) : TituloIII.Camaras.CalendarioElectoral :=
  { finMandato := e.diaDisolucion, elecciones := e.diaElecciones, convocatoria := e.diaConvocatoria }

/-- [CE 99.1] [CE 99.4] [CE 99.5] [CE 115.1] [CE 115.3] El escenario es conforme si las propuestas se
suceden en la forma del art. 99.4, el plazo de dos meses se agota sin investidura, la disolución que
procede se decreta conforme al art. 99.5 y al art. 115, y las elecciones caen entre los treinta y los
sesenta días del art. 68.6 con convocatoria dentro de los veinticinco. -/
def Conforme (e : EscenarioInvestidura) : Prop :=
  e.proceso.PropuestasSucesivas {} ∧
    e.proceso.ProcedeDisolucion {} calendarioDeLosFlujos e.hoy ∧
      e.proceso.DisolucionConforme ∧
        e.disolucion.causa = .porAgotamientoDelPlazo ∧
          e.disolucion.Posible e.contexto 365 ∧
            e.elecciones.EleccionesEnPlazo ∧ e.elecciones.ConvocatoriaEnPlazo

instance (e : EscenarioInvestidura) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioInvestidura

/-- [CE 99.1] [CE 99.3] [CE 99.4] [CE 99.5] [CE 68.6] Una investidura fallida de extremo a extremo: la
primera propuesta cae en las dos votaciones de los días 0 y 2, la segunda en las de los días 40 y 42 y la
tercera en las de los días 55 y 57; el plazo de dos meses vence el día 59, el Rey disuelve el 60 con el
refrendo del Presidente del Congreso, las elecciones se celebran el 105 —cuarenta y cinco días después— y
el Congreso electo se convoca el 125. -/
def investiduraFallida : EscenarioInvestidura where
  proceso :=
    { primera :=
        { candidato := 0
          primera := ⟨0, .primera, 0, { miembros := 350, aFavor := 130, enContra := 220 }⟩
          segunda := [⟨0, .segunda, 2, { miembros := 350, aFavor := 160, enContra := 190 }⟩] }
      sucesivas :=
        [{ candidato := 1
           primera := ⟨1, .primera, 40, { miembros := 350, aFavor := 120, enContra := 230 }⟩
           segunda := [⟨1, .segunda, 42, { miembros := 350, aFavor := 130, enContra := 220 }⟩] },
         { candidato := 2
           primera := ⟨2, .primera, 55, { miembros := 350, aFavor := 140, enContra := 210 }⟩
           segunda := [⟨2, .segunda, 57, { miembros := 350, aFavor := 150, enContra := 200 }⟩] }]
      disolucion := true
      convocatoria := true
      refrendo := true }
  hoy := 60
  diaDisolucion := 60
  diaElecciones := 105
  diaConvocatoria := 125
  disolucion :=
    { objeto := .cortesGenerales
      causa := .porAgotamientoDelPlazo
      quienPropone := .rey
      deliberacionConsejo := false
      fechaEleccionesFijada := true
      refrendoPresidenteCongreso := true }

example : investiduraFallida.Conforme := by decide

/-- [CE 99.3] [CE 99.5] Variante con un solo fallo: la segunda votación de la tercera propuesta obtiene
la confianza el día 57 —antes del vencimiento del día 59—, de modo que el plazo no se agota y no procede
la disolución. El flujo se corta en el art. 99.5 y no llega a las elecciones. -/
def investiduraResueltaEnPlazo : EscenarioInvestidura :=
  { investiduraFallida with
    proceso :=
      { investiduraFallida.proceso with
        sucesivas :=
          [{ candidato := 1
             primera := ⟨1, .primera, 40, { miembros := 350, aFavor := 120, enContra := 230 }⟩
             segunda := [⟨1, .segunda, 42, { miembros := 350, aFavor := 130, enContra := 220 }⟩] },
           { candidato := 2
             primera := ⟨2, .primera, 55, { miembros := 350, aFavor := 140, enContra := 210 }⟩
             segunda := [⟨2, .segunda, 57, { miembros := 350, aFavor := 180, enContra := 165 }⟩] }] } }

/-- [CE 99.5] Con investidura dentro de los dos meses no procede disolver: el flujo se corta en el
art. 99.5 aunque la disolución decretada cumpla los demás requisitos. -/
example :
    investiduraResueltaEnPlazo.proceso.PropuestasSucesivas {} ∧
      ¬ investiduraResueltaEnPlazo.proceso.ProcedeDisolucion {} calendarioDeLosFlujos 60 ∧
        ¬ investiduraResueltaEnPlazo.Conforme := by
  decide

/-- [CE 68.6] Variante con un solo fallo en el último paso: agotado el plazo y decretada la disolución,
las elecciones se convocan para el día 125, sesenta y cinco días después del decreto. Todo lo anterior se
cumple y el flujo se corta en el plazo del art. 68.6. -/
def eleccionesFueraDePlazo : EscenarioInvestidura :=
  { investiduraFallida with diaElecciones := 125, diaConvocatoria := 145 }

/-- [CE 68.6] Sesenta y cinco días no caben entre los treinta y los sesenta del art. 68.6. -/
example :
    ¬ eleccionesFueraDePlazo.elecciones.EleccionesEnPlazo ∧
      eleccionesFueraDePlazo.proceso.ProcedeDisolucion {} calendarioDeLosFlujos 60 ∧
        ¬ eleccionesFueraDePlazo.Conforme := by
  decide

/-- [CE 99.5] [CE 68.6] Sin agotamiento del plazo de investidura no hay disolución por esa causa ni
elecciones: el encadenamiento del art. 99.5 con el art. 68.6 no se puede saltar. -/
theorem sin_agotamiento_no_hay_elecciones (e : EscenarioInvestidura)
    (h : ¬ e.proceso.ProcedeDisolucion {} calendarioDeLosFlujos e.hoy) : ¬ e.Conforme := by
  intro hc
  exact h hc.2.1

/-- [CE 99.5] [CE 115.3] El agotamiento del plazo del art. 99.5 es lo que levanta el plazo del año del
art. 115.3: con la misma disolución, sin agotamiento la propuesta del Gobierno sería la única vía y el
contexto del art. 115 lo refleja. -/
theorem el_99_5_levanta_el_plazo_del_anio (e : EscenarioInvestidura)
    (h : e.proceso.ProcedeDisolucion {} calendarioDeLosFlujos e.hoy) :
    e.contexto.agotamientoArt99_5 = true := by
  simp only [EscenarioInvestidura.contexto, TituloV.Contexto.porAgotamiento]
  exact decide_eq_true h

/-! ## Flujo 6. Moción de censura: [CE 113] → [CE 114.2] → [CE 115.2] -/

/-- Escenario de una moción de censura: la moción que se vota, la primera del registro —desde la que
corren los cinco días del art. 113.3—, el día de la votación y sus votos. -/
structure EscenarioCensura where
  /-- [CE 113.2] La moción que se vota, con su candidato y sus firmantes. -/
  mocion : TituloV.Mocion
  /-- [CE 113.3] La primera moción presentada en el registro, desde la que se cuentan los cinco días. -/
  primera : TituloV.Mocion
  /-- [CE 113.3] Día de la votación, contado con el calendario de los flujos. -/
  diaVotacion : Dia
  /-- [CE 113.1] Votos de la moción. -/
  votos : Votacion
  deriving Repr

namespace EscenarioCensura

/-- [CE 113.1] [CE 113.2] [CE 113.3] [CE 113.4] La fase en que queda el procedimiento tras votar: la que
produce `transicion` con las comprobaciones de la décima parte, de la admisibilidad —ninguna moción
rechazada en el mismo período de sesiones con los mismos firmantes, que el escenario no tiene— y del
plazo de cinco días. -/
def fase (e : EscenarioCensura) : Option TituloV.Fase :=
  TituloV.transicion calendarioDeLosFlujos e.primera [] e.mocion .presentada
    (.votar e.diaVotacion e.votos)

/-- [CE 114.2] El nombramiento que produce la votación: el candidato de la moción si se adopta. -/
def nombramiento (e : EscenarioCensura) : Option TituloV.Nombramiento :=
  TituloV.nombramientoTrasVotar calendarioDeLosFlujos e.primera [] e.mocion e.diaVotacion e.votos

/-- [CE 115.2] ¿Está la moción en trámite —presentada y todavía sin votar—? Es el dato que el art. 115.2
usa para impedir la disolución. -/
def enTramite (e : EscenarioCensura) : Bool :=
  match e.fase with
  | some .presentada => true
  | _ => false

/-- [CE 115.2] El contexto del art. 115 que produce la moción: mientras esté en trámite, la disolución no
cabe. -/
def contexto (e : EscenarioCensura) : TituloV.Contexto :=
  { censuraEnTramite := e.enTramite, coyuntura := Coyuntura.normal }

/-- [CE 113.2] [CE 113.3] [CE 113.1] [CE 114.2] El escenario es conforme si la moción está bien
propuesta —la décima parte de los diputados y un candidato que ha aceptado—, se vota pasados los cinco
días, la transición la adopta y la votación nombra Presidente a su candidato. -/
def Conforme (e : EscenarioCensura) : Prop :=
  e.mocion.BienPropuesta ∧ e.primera.BienPropuesta ∧
    TituloV.votacionProcede calendarioDeLosFlujos e.primera e.diaVotacion ∧
      e.fase = some .aprobada ∧
        e.nombramiento = some (TituloV.nombramientoDeLaCensura e.mocion)

instance (e : EscenarioCensura) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioCensura

/-- [CE 113.2] [CE 113.3] [CE 114.2] Moción de censura de extremo a extremo: presentada el viernes día 4
con treinta y cinco diputados de 350 y un candidato que acepta, votada el día 12 —cinco días hábiles
después— con 180 votos de 350, que es mayoría absoluta. -/
def mocionDeCensuraAprobada : EscenarioCensura where
  mocion :=
    { candidato := 7, firmantes := List.range 35, diputados := 350, presentacion := 4, sesion := 1 }
  primera :=
    { candidato := 7, firmantes := List.range 35, diputados := 350, presentacion := 4, sesion := 1 }
  diaVotacion := 12
  votos := { miembros := 350, aFavor := 180, enContra := 165, abstenciones := 5 }

example : mocionDeCensuraAprobada.Conforme := by decide

/-- [CE 114.2] El candidato de la moción adoptada es el que se nombra Presidente. -/
example :
    mocionDeCensuraAprobada.nombramiento =
      some (TituloV.nombramientoDeLaCensura mocionDeCensuraAprobada.mocion) := by
  decide

/-- [CE 113.3] Variante con un solo fallo: la moción, bien propuesta, se vota el día 8. Entre el viernes
4 y el día 8 solo hay dos días hábiles, así que la votación no procede y el flujo se corta antes de la
adopción, sin nombramiento. -/
def mocionVotadaAntesDePlazo : EscenarioCensura :=
  { mocionDeCensuraAprobada with diaVotacion := 8 }

/-- [CE 113.3] [CE 114.2] Sin los cinco días hábiles no hay votación, ni fase de aprobación, ni
nombramiento, aunque los votos alcancen la mayoría absoluta. -/
example :
    mocionVotadaAntesDePlazo.mocion.BienPropuesta ∧
      ¬ TituloV.votacionProcede calendarioDeLosFlujos mocionVotadaAntesDePlazo.primera
          mocionVotadaAntesDePlazo.diaVotacion ∧
        mocionVotadaAntesDePlazo.fase = none ∧ mocionVotadaAntesDePlazo.nombramiento = none ∧
          ¬ mocionVotadaAntesDePlazo.Conforme := by
  decide

/-- [CE 113.2] Variante con un solo fallo en la presentación: treinta y cuatro firmantes distintos de 350
no llegan a la décima parte, de modo que la moción ni se somete a votación. -/
def mocionSinDecimaParte : EscenarioCensura :=
  { mocionDeCensuraAprobada with
    mocion := { mocionDeCensuraAprobada.mocion with firmantes := List.range 34 } }

/-- [CE 113.2] [CE 113.3] Con treinta y cuatro firmantes la transición no arranca aunque hayan pasado los
cinco días. -/
example :
    ¬ mocionSinDecimaParte.mocion.BienPropuesta ∧ mocionSinDecimaParte.fase = none ∧
      ¬ mocionSinDecimaParte.Conforme := by
  decide

/-- [CE 115.2] Presentada la moción y pendiente la votación, no cabe disolver el Congreso: la fase que
produce el art. 113.3 alimenta el contexto del art. 115.2. -/
theorem censura_presentada_cierra_la_disolucion (e : EscenarioCensura)
    (h : e.fase = some .presentada) (d : TituloV.Disolucion) :
    ¬ d.Posible e.contexto 365 := by
  intro hd
  have hen : e.enTramite = true := by simp [EscenarioCensura.enTramite, h]
  have hperm := hd.2.1
  have hctx : e.contexto.censuraEnTramite = true := hen
  rw [hctx, TituloV.Disolucion.PermitidaPorCensura] at hperm
  exact Bool.noConfusion hperm

/-- [CE 114.2] Adoptada la moción, el Gobierno dimite y el candidato queda investido: el nombramiento no
pasa por la votación de investidura del art. 99. -/
theorem la_censura_no_pasa_por_la_investidura (e : EscenarioCensura) (h : e.Conforme) :
    ∃ n, e.nombramiento = some n ∧ n.candidato = e.mocion.candidato ∧ n.via = .mocionDeCensura := by
  obtain ⟨-, -, -, -, hn⟩ := h
  exact ⟨TituloV.nombramientoDeLaCensura e.mocion, hn, rfl, rfl⟩

/-! ## Flujo 7. Estado de excepción: [CE 116.3] → [CE 55.1] → [CE 116.5] -/

/-- Escenario del estado de excepción: la declaración, el derecho que se pretende suspender y la
situación del Congreso mientras el estado dure. -/
structure EscenarioExcepcion where
  /-- [CE 116.3] La declaración del estado. -/
  declaracion : TituloV.Excepcion
  /-- [CE 55.1] El derecho cuya suspensión se pretende. -/
  derecho : Derecho
  /-- [CE 116.5] ¿Estaba el Congreso en período de sesiones? -/
  enPeriodoSesiones : Bool := true
  /-- [CE 116.5] ¿Se disolvió el Congreso? -/
  disuelto : Bool := false
  /-- [CE 116.5] ¿Quedaron automáticamente convocadas las Cámaras? -/
  convocadas : Bool := true
  /-- [CE 116.5] ¿Se interrumpió el funcionamiento del Congreso? -/
  interrumpido : Bool := false
  deriving Repr

namespace EscenarioExcepcion

/-- [CE 116.3] La coyuntura que produce la declaración: si es conforme, el estado de excepción entra en
vigor y con él el presupuesto de la suspensión del art. 55.1. -/
def coyuntura (e : EscenarioExcepcion) : Coyuntura :=
  if e.declaracion.Conforme then { estado := some .excepcion } else Coyuntura.normal

/-- [CE 116.5] La situación del Congreso, con el estado que declara la coyuntura. -/
def congreso (e : EscenarioExcepcion) : TituloV.CongresoBajoEstado :=
  { estado := e.coyuntura.estado
    enPeriodoSesiones := e.enPeriodoSesiones
    disuelto := e.disuelto
    convocadas := e.convocadas
    interrumpido := e.interrumpido }

/-- [CE 116.3] [CE 55.1] [CE 116.5] El escenario es conforme si la declaración cumple el art. 116.3, el
derecho queda efectivamente suspendido con ella y el Congreso sigue en las condiciones del art. 116.5. -/
def Conforme (e : EscenarioExcepcion) : Prop :=
  e.declaracion.Conforme ∧
    TituloI.Capitulo5.suspendibleEnCoyuntura e.coyuntura e.derecho = true ∧ e.congreso.Conforme

instance (e : EscenarioExcepcion) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioExcepcion

/-- [CE 116.3] [CE 55.1] [CE 116.5] Estado de excepción de treinta días acordado en Consejo de Ministros
con la autorización previa del Congreso, con los efectos y el ámbito determinados: suspende la
inviolabilidad del domicilio (art. 18.2) y el Congreso, que no estaba en período de sesiones, queda
convocado y no se disuelve. -/
def estadoDeExcepcion : EscenarioExcepcion where
  declaracion :=
    { acuerdoConsejo := true
      autorizacionPreviaCongreso := true
      efectosDeterminados := true
      ambitoDeterminado := true
      duracion := 30 }
  derecho := { articulo := 18, apartado := some 2 }
  enPeriodoSesiones := false

example : estadoDeExcepcion.Conforme := by decide

/-- [CE 55.1] Variante con un solo fallo: la declaración y la situación del Congreso se cumplen, pero el
derecho que se pretende suspender es la tutela judicial efectiva (art. 24.1), que no está en la lista
cerrada del art. 55.1. El flujo se corta en la suspensión. -/
def excepcionSinDerechoSuspendible : EscenarioExcepcion :=
  { estadoDeExcepcion with derecho := { articulo := 24, apartado := some 1 } }

/-- [CE 55.1] La declaración cumple el art. 116.3 y el Congreso el art. 116.5, y aun así no se suspende el
art. 24.1: la lista del art. 55.1 es cerrada. -/
example :
    excepcionSinDerechoSuspendible.declaracion.Conforme ∧
      excepcionSinDerechoSuspendible.congreso.Conforme ∧
        TituloI.Capitulo5.suspendibleEnCoyuntura excepcionSinDerechoSuspendible.coyuntura
            excepcionSinDerechoSuspendible.derecho =
          false ∧
          ¬ excepcionSinDerechoSuspendible.Conforme := by
  decide

/-- [CE 55.1] La excepción del art. 17.3 vale solo para el estado de excepción: en el mismo estado de
excepción que suspende el domicilio, la información al detenido no cede. -/
example :
    TituloI.Capitulo5.suspendibleEnCoyuntura estadoDeExcepcion.coyuntura
        { articulo := 17, apartado := some 3 } =
      false := by
  decide

/-- [CE 116.5] Declarado el estado, el Congreso no puede disolverse: la coyuntura que produce la
declaración alimenta el límite del art. 115.1. -/
theorem con_estado_no_se_disuelve (e : EscenarioExcepcion) (h : e.declaracion.Conforme)
    (d : TituloV.Disolucion) (hd : d.objeto = .congreso) :
    ¬ d.PermitidaPorEstado e.coyuntura := by
  simp [EscenarioExcepcion.coyuntura, h, TituloV.Disolucion.PermitidaPorEstado, hd]

/-- [CE 116.5] Un estado declarado con el Congreso disuelto no es conforme, por bien hecha que esté la
declaración. -/
theorem con_el_congreso_disuelto_el_estado_no_es_conforme (e : EscenarioExcepcion)
    (h : e.declaracion.Conforme) (hd : e.disuelto = true) : ¬ e.Conforme := by
  intro hc
  have hestado : e.congreso.estado = some .excepcion := by
    simp [EscenarioExcepcion.congreso, EscenarioExcepcion.coyuntura, h]
  have hconf : e.congreso.Conforme := hc.2.2
  rw [TituloV.CongresoBajoEstado.Conforme] at hconf
  obtain ⟨hdisuelto, -, -⟩ := hconf
  rw [hestado] at hdisuelto
  simp only [reduceCtorEq, false_or] at hdisuelto
  have hno : e.disuelto = false := by simpa [EscenarioExcepcion.congreso] using hdisuelto
  rw [hd] at hno
  exact Bool.noConfusion hno

/-! ## Flujo 8. Tratado: [CE 95.2] → [CE 94.1] → [CE 96.1] -/

/-- Escenario de un tratado: el tratado, el requerimiento al Tribunal Constitucional del art. 95.2, la
autorización de las Cortes del art. 94.1 y los datos que el consentimiento necesita.
Simplificación: el requerimiento del art. 95.2 es potestativo —«puede requerir»— y solo tiene sentido si
hay duda de contradicción; el flujo lo exige porque es el primer paso del encadenamiento y sin él no hay
nada que encadenar.
Caso: un tratado comercial que no roza la Constitución puede celebrarse sin requerir al Tribunal; el
escenario lo pide en todo caso y ese tratado no sería conforme al flujo.
Fuente: texto del art. 95.2; LOTC, art. 78. -/
structure EscenarioTratado where
  /-- [CE 94.1] [CE 95.1] [CE 96.1] El tratado y sus datos. -/
  tratado : TituloIII.Tratados.Tratado
  /-- [CE 95.2] El requerimiento al Tribunal Constitucional con su resultado. -/
  requerimiento : TituloIII.Tratados.Requerimiento
  /-- [CE 94.1] ¿Autorizaron las Cortes Generales la prestación del consentimiento? -/
  autorizadoPorLasCortes : Bool := false
  /-- [CE 94.2] ¿Se informó a las Cámaras de los tratados que no exigen autorización? -/
  camarasInformadas : Bool := false
  /-- [CE 95.1] ¿Se hizo la revisión constitucional previa? -/
  revisionPreviaHecha : Bool := false
  deriving Repr

namespace EscenarioTratado

/-- [CE 94.1] [CE 95.1] La prestación del consentimiento, con el tratado y los datos del escenario. -/
def consentimiento (e : EscenarioTratado) : TituloIII.Tratados.Consentimiento :=
  { tratado := e.tratado
    autorizadoPorLasCortes := e.autorizadoPorLasCortes
    camarasInformadas := e.camarasInformadas
    revisionPreviaHecha := e.revisionPreviaHecha }

/-- [CE 95.1] [CE 95.2] El resultado del requerimiento y el dato del tratado han de decir lo mismo:
ninguna de las dos estructuras del título lo comprueba, porque son campos independientes.
Desajuste del modelo: `Requerimiento.declaracion` y `Tratado.contrarioALaConstitucion` no están
conectados en `TituloIII.Tratados`, de modo que un tratado que el Tribunal declara contrario podría
prestar su consentimiento con el dato en `false`. Esta comprobación debería estar en el módulo del título;
aquí se declara para que el flujo no pase por alto la contradicción.
Caso: el Tribunal declara la contradicción (`declaracion := some true`) y el tratado lleva
`contrarioALaConstitucion := false`: `Consentimiento.Admisible` es verdadero y solo esta comprobación lo
detiene.
Fuente: texto de los arts. 95.1 y 95.2. -/
def DeclaracionCoherente (e : EscenarioTratado) : Prop :=
  e.requerimiento.declaracion = none ∨
    e.requerimiento.declaracion = some e.tratado.contrarioALaConstitucion

instance (e : EscenarioTratado) : Decidable e.DeclaracionCoherente := by
  unfold DeclaracionCoherente
  infer_instance

/-- [CE 94.1] [CE 94.2] [CE 95.1] [CE 95.2] [CE 96.1] El escenario es conforme si el requerimiento lo
plantea quien puede, lo que declara el Tribunal cuadra con el tratado, el consentimiento es admisible
—con la revisión previa hecha si el tratado contradice la Constitución— y conforme al art. 94.1, las
Cámaras quedan informadas cuando el tratado solo exige información ([CE 94.2]) y el tratado forma parte
del ordenamiento interno por estar válidamente celebrado y publicado. La información es un paso propio y
no una condición del consentimiento: son dos predicados distintos y el flujo comprueba los dos. -/
def Conforme (e : EscenarioTratado) : Prop :=
  e.requerimiento.Admisible ∧ e.DeclaracionCoherente ∧ e.consentimiento.Admisible ∧
    e.consentimiento.Conforme ∧ e.consentimiento.InformacionCumplida ∧
      e.tratado.ParteDelOrdenamientoInterno

instance (e : EscenarioTratado) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioTratado

/-- [CE 94.1] [CE 95.2] [CE 96.1] Un tratado político que afecta a la tutela judicial (art. 24) de
extremo a extremo: el Congreso requiere al Tribunal Constitucional y este declara que no hay
contradicción; las Cortes autorizan la prestación del consentimiento; el tratado se celebra válidamente y
se publica, y forma parte del ordenamiento interno. -/
def tratadoPoliticoDeDerechos : EscenarioTratado where
  tratado := { politico := true, articulos := [24], valido := true, publicado := true }
  requerimiento := { requirente := .camara .congreso, declaracion := some false }
  autorizadoPorLasCortes := true

example : tratadoPoliticoDeDerechos.Conforme := by decide

/-- [CE 95.1] Variante con un solo fallo: el Tribunal declara que el tratado contradice la Constitución y
no se ha hecho la revisión previa. El requerimiento es admisible y la declaración es coherente, pero el
consentimiento no lo es y el flujo se corta en el art. 95.1. -/
def tratadoContrarioSinRevision : EscenarioTratado :=
  { tratado :=
      { politico := true, articulos := [24], valido := true, publicado := true
        contrarioALaConstitucion := true }
    requerimiento := { requirente := .gobierno, declaracion := some true }
    autorizadoPorLasCortes := true }

/-- [CE 95.1] Con estipulaciones contrarias a la Constitución y sin revisión previa no hay consentimiento,
autorícenlo las Cortes o no. -/
example :
    tratadoContrarioSinRevision.requerimiento.Admisible ∧
      tratadoContrarioSinRevision.DeclaracionCoherente ∧
        ¬ tratadoContrarioSinRevision.consentimiento.Admisible ∧
          ¬ tratadoContrarioSinRevision.Conforme := by
  decide

/-- [CE 95.1] [CE 95.2] El desajuste del modelo, en un solo enunciado: el mismo tratado obtiene el mismo
veredicto de `Consentimiento.Admisible` tanto si el Tribunal declara la contradicción como si no, porque
esa definición no mira la declaración; solo la comprobación de coherencia del flujo distingue los dos
casos. -/
theorem la_declaracion_del_tribunal_no_llega_al_consentimiento :
    (tratadoContrarioSinRevision.consentimiento.Admisible ↔
        ({ tratadoContrarioSinRevision with
            requerimiento := { requirente := .gobierno, declaracion := some false } } :
            EscenarioTratado).consentimiento.Admisible) ∧
      tratadoContrarioSinRevision.DeclaracionCoherente ∧
        ¬ ({ tratadoContrarioSinRevision with
              requerimiento := { requirente := .gobierno, declaracion := some false } } :
              EscenarioTratado).DeclaracionCoherente := by
  decide

/-- [CE 94.2] Tratado que no exige autorización previa —no es político ni militar, no afecta a derechos
del Título I, no obliga financieramente ni modifica ley alguna— y del que solo consta el requerimiento al
Tribunal: de su conclusión no se informó a las Cámaras. -/
def tratadoSinInformarALasCamaras : EscenarioTratado where
  tratado := { articulos := [149], valido := true, publicado := true }
  requerimiento := { requirente := .camara .senado, declaracion := some false }

/-- [CE 94.2] De los tratados que no exigen autorización previa basta informar a las Cámaras, y son dos
cosas distintas: el consentimiento es conforme —no había autorización que pedir— y lo que falta es la
información del apartado 2, de modo que el flujo se corta en ese paso y no en el consentimiento. -/
example :
    tratadoSinInformarALasCamaras.consentimiento.Conforme ∧
      ¬ tratadoSinInformarALasCamaras.consentimiento.InformacionCumplida ∧
        ¬ tratadoSinInformarALasCamaras.Conforme := by
  decide

/-- [CE 96.1] Un tratado válidamente celebrado que aún no se ha publicado no forma parte del ordenamiento
interno: el último paso del flujo no se puede adelantar. -/
theorem sin_publicacion_no_se_incorpora (e : EscenarioTratado)
    (h : e.tratado.publicado = false) : ¬ e.Conforme := by
  intro hc
  exact TituloIII.Tratados.sin_publicacion_no_hay_derecho_interno e.tratado h hc.2.2.2.2.2

/-! ## Flujo 9. Acceso a la autonomía: [CE 143.2] → [CE 146] → [CE 81.1] -/

/-- Escenario del acceso a la autonomía: la iniciativa del art. 143.2 con sus seis meses, los datos de la
asamblea del art. 146, la elevación a las Cortes, la votación final y la norma aprobada. -/
structure EscenarioAutonomia where
  /-- [CE 143.2] La iniciativa de las Diputaciones y de los municipios. -/
  iniciativa : TituloVIII.Iniciativa143
  /-- [CE 143.2] Los seis meses del art. 143.2, ya computados en días. -/
  diasPorSeisMeses : Nat
  /-- [CE 146] Diputados y Senadores elegidos en las provincias afectadas que se sientan en la asamblea.
  -/
  diputadosYSenadores : Nat
  /-- [CE 146] Miembros de la asamblea ajenos a las Diputaciones y a los Diputados y Senadores. -/
  ajenos : Nat
  /-- [CE 146] La elevación del proyecto a las Cortes. -/
  elevacion : TituloVIII.ElevacionALasCortes
  /-- [CE 81.2] Votación final del Congreso sobre el conjunto del proyecto de Estatuto. -/
  votacionFinal : Votacion
  /-- [CE 81.2] ¿Recayó sobre el conjunto del proyecto? -/
  sobreElConjunto : Bool
  /-- [CE 147.1] La norma que resulta. -/
  normaAprobada : TipoNorma
  deriving Repr

namespace EscenarioAutonomia

/-- [CE 146] La asamblea que elabora el proyecto de Estatuto: los miembros de la Diputación de las
provincias de la iniciativa —veinte por provincia, cifra que la Constitución no fija— y los Diputados y
Senadores elegidos en ellas, sin nadie ajeno.
Simplificación: el número de miembros que aporta cada Diputación es un dato del escenario, porque el
art. 146 no lo fija; lo que se comprueba es la composición y no el tamaño.
Caso: una provincia con veinte miembros de Diputación y doce Diputados y Senadores compone la asamblea;
con tres miembros ajenos, no.
Fuente: texto del art. 146. -/
def asamblea (e : EscenarioAutonomia) : TituloVIII.AsambleaDelEstatuto :=
  { miembrosDeLasDiputaciones := 20 * e.iniciativa.provincias.length
    diputadosYSenadores := e.diputadosYSenadores
    ajenos := e.ajenos }

/-- [CE 81.1] [CE 81.2] [CE 143.2] [CE 146] [CE 147.1] El escenario es conforme si la iniciativa del
art. 143.2 es válida dentro de sus seis meses, la asamblea está bien compuesta, el proyecto se eleva a las
Cortes para tramitarlo como ley, el Congreso lo aprueba por mayoría absoluta en votación final sobre el
conjunto y la norma que resulta es la norma institucional básica de la Comunidad. -/
def Conforme (e : EscenarioAutonomia) : Prop :=
  e.iniciativa.Valida e.diasPorSeisMeses ∧ e.asamblea.BienCompuesta ∧ e.elevacion.Conforme ∧
    TituloIII.Leyes.AprobadaLeyOrganica ⟨e.votacionFinal, e.sobreElConjunto⟩ ∧
      TituloVIII.EsNormaInstitucionalBasica e.normaAprobada

instance (e : EscenarioAutonomia) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioAutonomia

/-- [CE 143.2] Una provincia con cien municipios de la que acuerdan la iniciativa sesenta y siete —las
dos terceras partes— con el sesenta por ciento del censo electoral. -/
def provinciaConDosTercios : TituloVIII.Provincia143 :=
  { municipios := 100
    municipiosQueAcuerdan := 67
    censoElectoralDeLosMunicipiosQueAcuerdan := 600
    censoElectoral := 1000 }

/-- [CE 143.2] [CE 146] [CE 81.1] [CE 147.1] Acceso a la autonomía de una provincia de extremo a extremo:
la Diputación y los dos tercios de los municipios acuerdan la iniciativa dentro de los seis meses, la
asamblea —veinte miembros de la Diputación y doce Diputados y Senadores— elabora el proyecto, se eleva a
las Cortes y el Congreso lo aprueba con 200 votos de 350, mayoría absoluta, como Estatuto. -/
def estatutoDeUnaProvincia : EscenarioAutonomia where
  iniciativa :=
    { diputacionesInteresadas := 1
      diputacionesQueAcuerdan := 1
      provincias := [provinciaConDosTercios]
      diaPrimerAcuerdo := 0
      diaCumplimiento := 150 }
  diasPorSeisMeses := 183
  diputadosYSenadores := 12
  ajenos := 0
  elevacion := { organoQueRecibe := .cortesGenerales, seTramitaComoLey := true }
  votacionFinal := { miembros := 350, aFavor := 200, enContra := 140, abstenciones := 10 }
  sobreElConjunto := true
  normaAprobada := .estatutoAutonomia

example : estatutoDeUnaProvincia.Conforme := by decide

/-- [CE 146] Variante con un solo fallo: la iniciativa y la votación son las mismas, pero la asamblea
tiene tres miembros ajenos a las Diputaciones y a los Diputados y Senadores. El flujo se corta en la
composición del art. 146. -/
def estatutoConAsambleaAjena : EscenarioAutonomia :=
  { estatutoDeUnaProvincia with ajenos := 3 }

/-- [CE 146] [CE 81.2] Con miembros ajenos la asamblea no puede elaborar el proyecto, y sin proyecto no
hay votación que valga: el flujo se corta antes del art. 81.2. -/
example :
    estatutoConAsambleaAjena.iniciativa.Valida estatutoConAsambleaAjena.diasPorSeisMeses ∧
      ¬ estatutoConAsambleaAjena.asamblea.BienCompuesta ∧
        ¬ estatutoConAsambleaAjena.Conforme := by
  decide

/-- [CE 143.2] Variante con un solo fallo en el primer paso: con sesenta y seis municipios de cien no se
llegan a las dos terceras partes y la iniciativa no vale. -/
def estatutoConIniciativaInsuficiente : EscenarioAutonomia :=
  { estatutoDeUnaProvincia with
    iniciativa :=
      { estatutoDeUnaProvincia.iniciativa with
        provincias := [{ provinciaConDosTercios with municipiosQueAcuerdan := 66 }] } }

/-- [CE 143.2] Sin las dos terceras partes de los municipios no hay iniciativa: el flujo no arranca
aunque la asamblea y la votación estén preparadas. -/
example :
    ¬ estatutoConIniciativaInsuficiente.iniciativa.Valida
        estatutoConIniciativaInsuficiente.diasPorSeisMeses ∧
      estatutoConIniciativaInsuficiente.asamblea.BienCompuesta ∧
        ¬ estatutoConIniciativaInsuficiente.Conforme := by
  decide

/-- [CE 143.2] La iniciativa caduca si los requisitos no se cumplen en los seis meses: con el último
acuerdo el día 200, fuera de los 183 días, no vale. -/
example :
    ¬ ({ estatutoDeUnaProvincia with
          iniciativa := { estatutoDeUnaProvincia.iniciativa with diaCumplimiento := 200 } } :
        EscenarioAutonomia).iniciativa.Valida 183 := by
  decide

/-- [CE 81.1] [CE 147.1] El Estatuto se aprueba por ley orgánica y es la norma institucional básica de la
Comunidad: el paso final del flujo no cabe con otra clase de norma. -/
theorem el_estatuto_necesita_ley_organica :
    (Materia.organica .estatutosDeAutonomia).ReservadaALeyOrganica ∧
      ReservaOrganica .leyOrganica ∧ TituloVIII.EsNormaInstitucionalBasica .estatutoAutonomia ∧
        ¬ TituloVIII.EsNormaInstitucionalBasica .leyAutonomica := by
  decide

/-! ## Propuestas a los módulos de origen

Los flujos han encontrado tres cosas que no caben en este fichero y que sus módulos deberían tener.
Ninguna se ha escrito allí: este módulo no edita los demás.

* `TituloIII.Leyes`: el dato de los días que el Congreso tarda en pronunciarse sobre las enmiendas del
  [CE 90.2], que `IntervencionSenado` no tiene —solo `diasDesdeElVeto`— y que aquí entra como parámetro
  de `diaDeAprobacionPorLasCortes`, con el que se cuenta el plazo del [CE 91].
* `TituloIII.Tratados`: una comprobación que ate `Requerimiento.declaracion` del [CE 95.2] con
  `Tratado.contrarioALaConstitucion` del [CE 95.1]; aquí se llama
  `EscenarioTratado.DeclaracionCoherente`.
* `TituloV` y `TituloIII.Camaras`: la función que lleva del decreto de disolución del [CE 99.5] al
  `finMandato` de `CalendarioElectoral` del [CE 68.6], que hoy el escenario fija a mano.
-/

end LeyEspanola.CE.Flujos
