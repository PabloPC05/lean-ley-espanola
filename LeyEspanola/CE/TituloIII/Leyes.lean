import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloX

/-!
# Título III. Capítulo segundo. De la elaboración de las leyes (arts. 81-92)

Se formaliza:
* qué materias reserva la Constitución a ley orgánica ([CE 81.1]) y con qué mayoría se aprueban,
  modifican o derogan ([CE 81.2]);
* la delegación legislativa: materias excluidas ([CE 82.1]), ley de bases o de refundición
  ([CE 82.2]), forma, plazo y agotamiento ([CE 82.3]), contenido de las leyes de bases ([CE 82.4]),
  alcance del refundido ([CE 82.5]) y controles adicionales ([CE 82.6]);
* los límites de las leyes de bases ([CE 83]) y la oposición del Gobierno a las iniciativas
  contrarias a una delegación en vigor ([CE 84]);
* el nombre de la legislación delegada ([CE 85]);
* el decreto-ley: presupuesto habilitante y materias vedadas ([CE 86.1]); los treinta días, la
  convalidación o derogación y el modo de sometimiento al Congreso ([CE 86.2]) —también su vigencia
  provisional, que depende del plazo y no del pronunciamiento—; la tramitación como proyecto de ley
  ([CE 86.3]);
* la iniciativa legislativa ([CE 87.1], [CE 87.2], [CE 87.3]), con las 500.000 firmas y las
  materias excluidas de la iniciativa popular;
* los proyectos de ley del Gobierno ([CE 88]) y la tramitación de las proposiciones ([CE 89.1],
  [CE 89.2]);
* el paso por el Senado: orden, plazos, veto, enmiendas y levantamiento del veto ([CE 90.1],
  [CE 90.2], [CE 90.3]);
* la sanción, promulgación y publicación en quince días ([CE 91]);
* el referéndum consultivo ([CE 92.1], [CE 92.2], [CE 92.3]).

Simplificaciones:
* [CE 81.2] Las mayorías se cuentan sobre miembros de derecho (`Núcleo/Votacion`). De la ley
  orgánica se modela la votación final del Congreso sobre el conjunto; el levantamiento del veto del
  Senado exige mayoría absoluta por el Reglamento del Congreso, y se modela aparte, en
  `VetoLevantadoEnLeyOrganica`.
  Caso: un proyecto de ley orgánica vetado por el Senado y ratificado con 170 votos a favor y 150 en
  contra de 350 no levanta el veto, aunque el art. 90.2 lo daría por levantado pasados dos meses.
  Fuente: RC art. 132.1.ª y Sinopsis del art. 81
  (https://constitucion.congreso.es/detalle-articulo?numero=81): la mayoría absoluta bloquea la vía
  de la mayoría simple del art. 90.2.
* [CE 90.2] [CE 90.3] Los plazos en meses dependen del calendario: la conversión de dos meses a
  días entra como parámetro (`dosMeses`), con un `Calendario` para quien trabaje con fechas
  (`IntervencionSenado.EnPlazoEntre`), y el plazo urgente se cuenta en veinte días naturales, como
  dice el texto.
  Caso: un proyecto recibido el 15 de junio no agota sus dos meses el 15 de agosto contados por días
  corridos: según RS art. 106.2 solo corren los días de junio y el resto sigue en septiembre.
  Fuente: RC arts. 90.1 y 90.2 (días hábiles y meses de fecha a fecha); RS arts. 106.2, 133 y 134.
* [CE 86.2] [CE 86.3] Los treinta días del decreto-ley y los del art. 86.3 son el mismo plazo y se
  computan los dos con el mismo `Calendario`. `plazoDelDecretoLey`, el que rige cuando no se indica
  otro, cuenta en días naturales: el plazo del art. 86.2 lo fija la Constitución, y la regla de los
  días hábiles del art. 90.1 RC alcanza a los plazos del Reglamento, no a los constitucionales. El
  cómputo parlamentario en días hábiles (`Calendario.conFinesDeSemana`, RC arts. 90.1 y 151.1) sigue
  disponible como parámetro explícito, y los festivos y los períodos sin sesiones llegan como dato.
  Caso: un decreto-ley promulgado un lunes y convalidado el día 31 está fuera de plazo contado en
  naturales, que es el cómputo por defecto, y dentro con `Calendario.conFinesDeSemana`, que da
  veintitrés días hábiles; el día 42 solo cabe con el cómputo parlamentario.
  Fuente: CE 86.2 («en el plazo de los treinta días siguientes a su promulgación») y RC arts. 90.1 y
  151.1. Los días naturales son una lectura y no un dato de la Sinopsis del art. 86
  (https://constitucion.congreso.es/detalle-articulo?numero=86): la Sinopsis describe la práctica
  contraria —días hábiles contados desde la publicación en el BOE—, que es la que reproduce el
  parámetro `Calendario.conFinesDeSemana`.
* [CE 82.2] El art. 82.2 no tiene hueco en `Nucleo/Normas.lean`, que no conoce la ley de bases: la
  delegación se modela con el tipo local `VehiculoDeLaDelegacion`.
  Caso: una delegación para refundir hecha por ley de bases no es la modalidad del art. 82.5, que
  pide ley ordinaria; el tipo local permite distinguirlas.
  Fuente: Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): las
  dos modalidades son la ley de bases para textos articulados y la ley ordinaria para refundir, con
  la STC 1/1982 («las leyes de bases no tienen aplicación directa; son un mandato al Gobierno»).
* [CE 87.3] [CE 92.3] Lo que la Constitución deja a los Reglamentos de las Cámaras o a una ley
  orgánica de desarrollo se modela como parámetro o comprobando solo lo que fija la Constitución.
  Caso: una iniciativa popular sobre los Presupuestos no está excluida por el art. 87.3, que no la
  nombra, pero sí por la LO 3/1984, que el modelo no aplica. La exclusión no la inventa la ley
  orgánica: tiene su origen en los arts. 134.1 y 131 CE —los Presupuestos Generales del Estado y la
  planificación económica—, y el art. 2.5 de la LO 3/1984 se limita a recogerla.
  Fuente: LO 3/1984, art. 2.5 (https://www.boe.es/buscar/act.php?id=BOE-A-1984-7249), que excluye
  «las mencionadas en los artículos 131 y 134.1 de la Constitución»: la exclusión es remisión a la
  Constitución, no invención de la ley orgánica; Sinopsis del art. 87
  (https://constitucion.congreso.es/detalle-articulo?numero=87): la LO 3/1984 excluye más materias
  que el art. 87.3 y añade requisitos propios (exposición de motivos, plazo de nueve meses ampliable
  a tres).
* [CE 81.1] [CE 82.3] El procedimiento interno de las Cámaras (mesa, ponencia, comisión, pleno) no
  está en la Constitución y no se modela.
  Caso: un proyecto sin ponencia constituida no se distingue de otro con ella; para la validez
  constitucional da igual.
  Fuente: CE 81.1 y 82.3, que no regulan el procedimiento interno; RC arts. 113 y 114 (la Comisión
  nombra una Ponencia y el debate en Comisión se hace artículo por artículo).
* [CE 92.1] El referéndum del art. 92 es consultivo: la Constitución no liga consecuencia jurídica
  alguna a su resultado, de modo que se comprueba quién puede convocarlo y en qué orden, no qué se
  hace con el resultado. La iniciativa es solo del Presidente del Gobierno
  (`propuestaDelPresidente`), y por eso quedan fuera las consultas autonómicas: la autorización de
  consultas populares por vía de referéndum es competencia exclusiva del Estado.
  Caso: un parlamento autonómico convoca una «consulta popular» al cuerpo electoral sobre una
  decisión política propia; no encaja en `ConvocatoriaReferendum`, porque no hay propuesta del
  Presidente del Gobierno ni autorización del Congreso, y tampoco vale modelarla añadiéndole un
  convocante autonómico: el sujeto consultado es el cuerpo electoral y la competencia es del Estado.
  Fuente: CE 92.1 («referéndum consultivo») y 92.2; LO 2/1980 art. 2.1 (la autorización para la
  convocatoria de consultas populares por vía de referéndum, en cualquiera de sus modalidades, es
  competencia exclusiva del Estado); STC 103/2008, de 11 de septiembre, FJ 2 (la consulta al cuerpo
  electoral por vía de referéndum queda en la reserva del art. 149.1.32 CE); Sinopsis del art. 92
  (https://constitucion.congreso.es/detalle-articulo?numero=92).

Interpretación: el «régimen de las Comunidades Autónomas» ([CE 86.1]) es la alteración directa y
positiva del régimen competencial autonómico —el objeto de las leyes delimitadoras de competencias y
de armonización—, no la sola mención de un precepto del Título VIII, y «la extraordinaria y urgente
necesidad» es un presupuesto que la Constitución no define. Por eso el ámbito se modela con los
artículos afectados más los datos (`regimenAutonomico`, `institucionesBasicas`) que aporta quien
aplica la norma.

Caso: un decreto-ley que fija directamente el reparto de competencias entre el Estado y las
Comunidades sobre una materia afecta al régimen autonómico; uno que se limita a mencionar el art. 140
o el art. 142, o que solo incide de rebote en competencias autonómicas, no.
Fuente: SSTC 18/2016, de 4 de febrero, FJ 6 b), y 81/2015, de 30 de abril, FJ 6 b): el límite «no
podría nunca llegar a comprender cualquier medida que de algún modo pudiese afectar a las Comunidades
Autónomas»; el juicio de urgencia es político y el control del Tribunal Constitucional es externo
(STC 29/1982), con justificación explícita y razonada (STC 110/2021).

Interpretación: la «ley de bases» del art. 82.2 no recibe nombre propio de ley orgánica; se exige
solo que la delegación se otorgue por ley de las Cortes, y para refundir, expresamente por ley
ordinaria, como dice el texto.

Caso: una ley de bases aprobada como ley ordinaria es una delegación válida; el modelo no pide que
sea orgánica.
Fuente: Sinopsis del art. 82 (https://constitucion.congreso.es/detalle-articulo?numero=82): «no hay
base alguna en el art. 82» para exigir que la ley de bases sea orgánica.

Criterios interpretativos: en `Criterios` van las bifurcaciones que el texto no resuelve y que
cambian resultados —el alcance de los «derechos, deberes y libertades» del Título I ([CE 86.1])—.
Las definiciones afectadas reciben los criterios con valor por defecto y los teoremas que no dependen
de la lectura se enuncian `∀ c : Criterios`.

No queda ningún artículo de este capítulo sin regla: los arts. 81 a 92 se formalizan todos, y lo
que la Constitución deja abierto se modela como dato, parámetro o criterio y se explica en la
declaración correspondiente.
-/

namespace LeyEspanola.CE.TituloIII.Leyes

open LeyEspanola

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 86.1: «los derechos, deberes y libertades de los ciudadanos regulados en el Título I».
  `true` = cualquier artículo del Título I, con la intensidad que el art. 53 da a cada uno (lectura
  adoptada por defecto); `false` = los Capítulos I y II del Título I (arts. 11 a 38), que son los
  que regulan derechos, deberes y libertades, sin los principios rectores del Capítulo III.
  Caso: un decreto-ley que regula con carácter general el régimen del derecho a la protección de la
  salud (art. 43, Capítulo III) está vedado con la lectura por defecto y no lo está con la
  restringida.
  Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): el
  límite alcanza «un ámbito más amplio» que el art. 81 (STC 111/1983) y la afectación se mide por la
  configuración constitucional del derecho (SSTC 182/1997 y 137/2003), no por capítulos; Sinopsis del
  art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), con la STC 7/2024, FJ 5:
  los derechos tienen «mayor o menor rigor protector a tenor del art. 53 CE». -/
  tituloIEnteroEnElDecretoLey : Bool := true

/-! ## Art. 81. Las leyes orgánicas -/

/-- [CE 81.2] Votación final del Congreso sobre el conjunto del proyecto de ley orgánica. -/
structure VotacionLeyOrganica where
  /-- Votación del Congreso. -/
  votacion : Votacion
  /-- ¿Se votó el conjunto del proyecto y no solo partes sueltas? -/
  sobreElConjunto : Bool
  deriving Repr, DecidableEq

/-- [CE 81.2] La aprobación, modificación o derogación de una ley orgánica exige mayoría absoluta
del Congreso en una votación final sobre el conjunto del proyecto. -/
def AprobadaLeyOrganica (v : VotacionLeyOrganica) : Prop :=
  v.sobreElConjunto = true ∧ Mayoria.absoluta.Alcanza v.votacion

instance (v : VotacionLeyOrganica) : Decidable (AprobadaLeyOrganica v) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con 350 diputados, 176 votos a favor bastan para la mayoría absoluta del art. 81.2. -/
example : AprobadaLeyOrganica ⟨{ miembros := 350, aFavor := 176, enContra := 174 }, true⟩ := by decide

/-- 175 de 350 no es mayoría absoluta. -/
example : ¬ AprobadaLeyOrganica ⟨{ miembros := 350, aFavor := 175, enContra := 175 }, true⟩ := by decide

/-- La mayoría absoluta sobre partes sueltas no aprueba la ley orgánica: hace falta la votación
final sobre el conjunto. -/
example : ¬ AprobadaLeyOrganica ⟨{ miembros := 350, aFavor := 300, enContra := 50 }, false⟩ := by decide

/-- [CE 81.2] Sin mayoría absoluta del Congreso no hay ley orgánica, aunque la votación sea sobre el
conjunto. -/
theorem sin_mayoria_absoluta_no_hay_ley_organica (v : VotacionLeyOrganica)
    (h : ¬ Mayoria.absoluta.Alcanza v.votacion) : ¬ AprobadaLeyOrganica v := by
  intro hv
  exact h hv.2

/-- [CE 81.2] La mayoría absoluta del art. 81.2 implica mayoría simple, de modo que una ley orgánica
aprobada también habría superado el umbral ordinario de una votación.

La coherencia de la votación no se pide: va incluida en `Mayoria.absoluta.Alcanza`, que ya la exige en
sus tres ramas. El parámetro se conserva, sin usar, porque `CE/Flujos.lean` pasa la coherencia que ya
ha comprobado al escenario de la ley orgánica. -/
theorem ley_organica_supera_la_mayoria_simple (v : VotacionLeyOrganica)
    (_hc : v.votacion.Coherente) (h : AprobadaLeyOrganica v) :
    Mayoria.simple.Alcanza v.votacion :=
  Mayoria.absoluta_simple h.2

/-- [CE 81.2] Levantamiento del veto del Senado a un proyecto o proposición de ley orgánica: la
ratificación del texto inicial exige en todo caso la mayoría absoluta del Congreso, sin la vía de la
mayoría simple que el art. 90.2 abre pasados dos meses. La regla no está en la Constitución, sino en
el Reglamento del Congreso.

Caso: un proyecto de ley orgánica vetado por el Senado y ratificado pasados dos meses con 170 votos
a favor y 150 en contra de 350 no levanta el veto: hacen falta 176.
Fuente: RC art. 132.1.ª y Sinopsis del art. 81
(https://constitucion.congreso.es/detalle-articulo?numero=81). -/
def VetoLevantadoEnLeyOrganica (v : Votacion) : Prop :=
  Mayoria.absoluta.Alcanza v

instance (v : Votacion) : Decidable (VetoLevantadoEnLeyOrganica v) :=
  inferInstanceAs (Decidable (Mayoria.absoluta.Alcanza v))

/-- [CE 81.2] Con 176 votos a favor de 350 el veto queda levantado; con 170, no. -/
example : VetoLevantadoEnLeyOrganica { miembros := 350, aFavor := 176, enContra := 150 } := by decide
example : ¬ VetoLevantadoEnLeyOrganica { miembros := 350, aFavor := 170, enContra := 150 } := by
  decide

/-- [CE 81.2] Corolario: el veto de una ley orgánica no se levanta por mayoría simple ni pasados dos
meses, a diferencia de lo que el art. 90.2 permite para las leyes ordinarias. -/
theorem el_veto_de_una_ley_organica_no_se_levanta_por_mayoria_simple :
    ¬ VetoLevantadoEnLeyOrganica { miembros := 350, aFavor := 170, enContra := 150 } ∧
      Mayoria.simple.Alcanza { miembros := 350, aFavor := 170, enContra := 150 } := by
  decide

/-! ## Art. 82. La delegación legislativa -/

/-- [CE 82.2] Modalidad de la delegación: ley de bases para formar textos articulados o ley
ordinaria para refundir varios textos legales en uno solo. -/
inductive ClaseDelegacion where
  /-- [CE 82.2] Formación de textos articulados (ley de bases). -/
  | textosArticulados
  /-- [CE 82.2] Refundición de varios textos legales en uno solo (ley ordinaria). -/
  | refundido
  deriving Repr, DecidableEq

/-- [CE 82.2] Vehículo de la delegación legislativa: el texto solo admite dos, la ley de bases para
los textos articulados y la ley ordinaria para el refundido. `Nucleo/Normas.lean` no tiene
constructor de ley de bases, así que se declara aquí.
Simplificación: el tipo es local porque `Nucleo/Normas.lean` no conoce la ley de bases; se prefiere
esto a añadir un `TipoNorma.leyDeBases` al núcleo, que obligaría a revisar todas las coincidencias
exhaustivas sobre `TipoNorma` de los demás títulos.
Caso: una delegación para refundir hecha por ley de bases no es la modalidad del art. 82.5, que pide
ley ordinaria; el tipo local permite distinguirlas sin tocar el vocabulario común.
Fuente: CE art. 82.2 y Sinopsis del art. 82
(https://constitucion.congreso.es/detalle-articulo?numero=82): las dos modalidades son la ley de
bases, para textos articulados, y la ley ordinaria, para refundir. -/
inductive VehiculoDeLaDelegacion where
  /-- [CE 82.2] [CE 82.4] [CE 83] Ley de bases. -/
  | leyDeBases
  /-- [CE 82.2] [CE 82.5] Ley ordinaria. -/
  | leyOrdinaria
  deriving Repr, DecidableEq

/-- [CE 82.2] [CE 83] Ley de bases: la ley de delegación cuyo objeto es la formación de textos
articulados. El art. 83 le prohíbe dos cosas, que recoge `Conforme`. -/
structure LeyDeBases where
  /-- [CE 83.a] ¿Autoriza la modificación de la propia ley de bases? -/
  autorizaModificarLaPropiaLeyDeBases : Bool := false
  /-- [CE 83.b] ¿Faculta para dictar normas con carácter retroactivo? -/
  facultaNormasRetroactivas : Bool := false
  deriving Repr, DecidableEq

/-- [CE 83] Las leyes de bases no pueden autorizar la modificación de sí mismas ni facultar para
dictar normas con carácter retroactivo.
Interpretación: las dos prohibiciones se comprueban solo cuando el objeto es formar textos
articulados, porque su sujeto son las leyes de bases: una ley ordinaria de refundición no es ley de
bases y no puede incurrir en ellas, de modo que a la modalidad del art. 82.5 no se le exige
`Conforme`.
Caso: una delegación para refundir con `alcance := some .soloTextoUnico` sigue siendo válida aunque
su campo `leyDeBases` se rellenara con `autorizaModificarLaPropiaLeyDeBases := true`: el art. 83 no
habla de esa ley, sino de la ley de bases.
Fuente: CE art. 83 («Las leyes de bases no podrán en ningún caso…»); Sinopsis del art. 83
(https://constitucion.congreso.es/detalle-articulo?numero=83) y del art. 85
(https://constitucion.congreso.es/detalle-articulo?numero=85), que dice que las dos normas del art.
83 «atañen específicamente a la delegación mediante Ley de bases». -/
def LeyDeBases.Conforme (l : LeyDeBases) : Prop :=
  l.autorizaModificarLaPropiaLeyDeBases = false ∧ l.facultaNormasRetroactivas = false

instance (l : LeyDeBases) : Decidable l.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 82.5] Alcance de la autorización para refundir: mera formulación de un texto único, o
también regularizar, aclarar y armonizar los textos legales refundidos. -/
inductive AlcanceRefundido where
  /-- [CE 82.5] Mera formulación de un texto único. -/
  | soloTextoUnico
  /-- [CE 82.5] Incluye regularizar, aclarar y armonizar. -/
  | regularizarAclararYArmonizar
  deriving Repr, DecidableEq

/-- Delegación legislativa de las Cortes Generales al Gobierno (art. 82). -/
structure Delegacion where
  /-- [CE 82.2] Ley que la otorga: ley de bases o ley ordinaria. -/
  ley : VehiculoDeLaDelegacion
  /-- [CE 82.2] Textos articulados o refundido. -/
  clase : ClaseDelegacion
  /-- [CE 83] Si es una ley de bases, con sus dos prohibiciones comprobables. -/
  leyDeBases : LeyDeBases := {}
  /-- [CE 82.1] Materia delegada, que no puede ser de las del art. 81. -/
  materia : Materia
  /-- [CE 82.3] La materia es concreta: el sector queda delimitado, sin que la ley de delegación deje
  al Gobierno un campo abierto.
  Interpretación: «materia concreta» no pide una materia mínima ni un artículo por cada extremo, sino
  un sector identificable sobre el que el Gobierno pueda ejercer la potestad: el Tribunal
  Constitucional admite delegaciones amplias si el sector está delimitado, y rechaza las que no
  permiten saber qué se delega.
  Caso: una ley de bases que habilita al Gobierno para «reformar la Administración» sin más sector
  delimitado no es válida; una que lo hace para reordenar el régimen de las cajas de ahorros, sí.
  Fuente: CE art. 82.1 («materias determinadas») y 82.3 («para materia concreta»); Sinopsis del art. 82
  (https://constitucion.congreso.es/detalle-articulo?numero=82); STC 205/1993, de 16 de junio, FJ 4. -/
  materiaConcreta : Bool := true
  /-- [CE 82.3] Destinatario: solo el Gobierno. -/
  destinatario : Organo
  /-- [CE 82.3] Otorgada de forma expresa y no implícita. -/
  expresa : Bool
  /-- [CE 82.3] Plazo para su ejercicio; `none` sería por tiempo indeterminado. -/
  plazo : Option Plazo
  /-- [CE 82.3] ¿Permite subdelegar en autoridades distintas del Gobierno? -/
  subdelega : Bool
  /-- [CE 82.3] ¿Se ha agotado por la publicación de la norma correspondiente? -/
  agotada : Bool
  /-- [CE 82.4] Delimita con precisión el objeto y alcance de la delegación. -/
  delimitaObjetoYAlcance : Bool
  /-- [CE 82.4] Fija los principios y criterios que han de seguirse. -/
  fijaPrincipiosYCriterios : Bool
  /-- [CE 82.5] ¿Determina el ámbito normativo de la delegación? -/
  determinaAmbitoNormativo : Bool
  /-- [CE 82.5] Alcance de la autorización, solo para el refundido. -/
  alcance : Option AlcanceRefundido
  /-- [CE 82.6] Fórmulas adicionales de control que establece la ley de delegación. -/
  controlesAdicionales : List String
  deriving Repr

/-- [CE 82.3] ¿Fija la delegación un plazo para su ejercicio?
Interpretación: un plazo de cero no cumple el «con fijación del plazo para su ejercicio», porque una
duración nula equivale a la delegación por tiempo indeterminado que el mismo apartado prohíbe.
Caso: una delegación con `plazo := some (Plazo.dias 0)` no es válida; con `some (Plazo.dias 1)`, sí.
Fuente: CE art. 82.3 («con fijación del plazo para su ejercicio»; «No podrá entenderse concedida de
modo implícito o por tiempo indeterminado»); Sinopsis del art. 82
(https://constitucion.congreso.es/detalle-articulo?numero=82): el plazo excluye «tanto la delegación
sin plazo como la fijación de plazos tan dilatados que conviertan en inoperante este requisito». -/
def Delegacion.PlazoFijado (d : Delegacion) : Prop :=
  match d.plazo with
  | none => False
  | some p => 0 < p.cantidad

instance (d : Delegacion) : Decidable d.PlazoFijado := by
  cases d with
  | mk ley clase leyDeBases materia materiaConcreta destinatario expresa plazo subdelega agotada
       delimitaObjetoYAlcance fijaPrincipiosYCriterios determinaAmbitoNormativo alcance
       controlesAdicionales =>
    cases plazo with
    | none => exact isFalse (by simp [Delegacion.PlazoFijado])
    | some p => exact inferInstanceAs (Decidable (0 < p.cantidad))

/-- [CE 82.1] [CE 82.2] [CE 82.3] [CE 82.4] [CE 82.5] [CE 83] Delegación válida: la otorga una
ley de las Cortes para una materia concreta no reservada a ley orgánica, al Gobierno, de forma
expresa, con plazo y sin subdelegación. Si su objeto es formar textos articulados, ha de ser ley de
bases, que ha de delimitar el objeto y el alcance y fijar los principios y criterios ([CE 82.4]) y
no incurrir en las prohibiciones del art. 83; si es refundir, ha de ser ley ordinaria, determinar el
ámbito normativo y fijar el alcance ([CE 82.5]). -/
def Delegacion.Valida (d : Delegacion) : Prop :=
  ¬ d.materia.ReservadaALeyOrganica ∧
  d.materiaConcreta = true ∧
  d.destinatario = .gobierno ∧
  d.expresa = true ∧
  d.PlazoFijado ∧
  d.subdelega = false ∧
  (d.clase = .textosArticulados →
    d.ley = .leyDeBases ∧ d.delimitaObjetoYAlcance = true ∧
      d.fijaPrincipiosYCriterios = true ∧ d.leyDeBases.Conforme) ∧
  (d.clase = .refundido →
    d.ley = .leyOrdinaria ∧ d.determinaAmbitoNormativo = true ∧ d.alcance ≠ none)

instance (d : Delegacion) : Decidable d.Valida := by
  unfold Delegacion.Valida
  infer_instance

/-- Delegación típica: ley de bases para un texto articulado, al Gobierno, expresa, con plazo,
delimitada y sin las prohibiciones del art. 83. -/
def delegacionTipica : Delegacion :=
  { ley := .leyDeBases
    clase := .textosArticulados
    materia := .ordinaria
    destinatario := .gobierno
    expresa := true
    plazo := some (Plazo.meses 6)
    subdelega := false
    agotada := false
    delimitaObjetoYAlcance := true
    fijaPrincipiosYCriterios := true
    determinaAmbitoNormativo := true
    alcance := none
    controlesAdicionales := [] }

/-- [CE 82.2] [CE 82.3] La ley de bases típica es una delegación válida. -/
example : delegacionTipica.Valida := by decide

/-- La delegación no puede hacerse a una Cámara: se otorga al Gobierno. -/
example : ¬ ({ delegacionTipica with destinatario := .camara .congreso } : Delegacion).Valida := by
  decide

/-- No hay delegación por tiempo indeterminado. -/
example : ¬ ({ delegacionTipica with plazo := none } : Delegacion).Valida := by decide

/-- No hay delegación implícita. -/
example : ¬ ({ delegacionTipica with expresa := false } : Delegacion).Valida := by decide

/-- No cabe subdelegar en autoridades distintas del Gobierno. -/
example : ¬ ({ delegacionTipica with subdelega := true } : Delegacion).Valida := by decide

/-- [CE 82.3] La delegación ha de ser para materia concreta: un cheque en blanco al Gobierno sobre un
sector sin delimitar no es la delegación que el texto prevé. -/
example : ¬ ({ delegacionTipica with materiaConcreta := false } : Delegacion).Valida := by decide

/-- [CE 82.4] Una ley de bases que no fija los principios y criterios no vale como delegación. -/
example : ¬ ({ delegacionTipica with fijaPrincipiosYCriterios := false } : Delegacion).Valida := by
  decide

/-- [CE 82.3] Un plazo de cero días no es plazo: la delegación lo exige fijado. -/
example : ¬ ({ delegacionTipica with plazo := some (Plazo.dias 0) } : Delegacion).Valida := by
  decide
example : ({ delegacionTipica with plazo := some (Plazo.dias 1) } : Delegacion).Valida := by decide

/-- [CE 82.2] Formar textos articulados por ley ordinaria no es la vía que el texto prevé: hace
falta ley de bases. -/
example : ¬ ({ delegacionTipica with ley := .leyOrdinaria } : Delegacion).Valida := by decide

/-- [CE 83.a] Una ley de bases que autoriza modificarse a sí misma no sirve de vehículo: el
art. 83 lo prohíbe. -/
example : ¬ ({ delegacionTipica with
      leyDeBases := ⟨true, false⟩ } : Delegacion).Valida := by decide

/-- [CE 83.b] Ni una que faculte para dictar normas retroactivas. -/
example : ¬ ({ delegacionTipica with
      leyDeBases := ⟨false, true⟩ } : Delegacion).Valida := by decide

/-- [CE 82.5] Una delegación para refundir requiere ley ordinaria, ámbito normativo y alcance
fijado. -/
example : ¬ ({ delegacionTipica with
      ley := .leyOrdinaria
      clase := .refundido
      alcance := none } : Delegacion).Valida := by decide
example : ({ delegacionTipica with
      ley := .leyOrdinaria
      clase := .refundido
      alcance := some .soloTextoUnico } : Delegacion).Valida := by decide

/-- [CE 82.1] No se delega la potestad de dictar normas con rango de ley sobre las materias del
art. 81: la ley orgánica no es objeto de delegación. -/
theorem no_se_delega_materia_de_ley_organica (d : Delegacion)
    (h : d.materia.ReservadaALeyOrganica) : ¬ d.Valida := by
  intro hv
  exact hv.1 h

/-- [CE 83] Una delegación a la que se le añade una prohibición del art. 83 deja de ser válida. -/
theorem el_art_83_condiciona_la_delegacion (d : Delegacion) (h : d.Valida)
    (hc : d.clase = .textosArticulados) : d.leyDeBases.Conforme := (h.2.2.2.2.2.2.1 hc).2.2.2

/-- [CE 82.1] Corolario: la aprobación de los Estatutos de Autonomía no puede delegarse. -/
theorem los_estatutos_no_se_delegan : ¬ ({ delegacionTipica with
    materia := .organica .estatutosDeAutonomia } : Delegacion).Valida := by
  decide

/-- [CE 82.3] La delegación se agota por el uso que de ella haga el Gobierno con la publicación de
la norma: agotada, ya no habilita para dictar otra.
Interpretación: el agotamiento no invalida la delegación —sigue siendo un título válido para la
norma ya publicada— sino que le quita la habilitación para dictar otra; por eso `PuedeDictar` es
`Valida ∧ agotada = false` y no una condición de validez.
Caso: una ley de bases usada para publicar el texto articulado sigue siendo una delegación válida,
pero el Gobierno no puede dictar con ella un segundo texto articulado.
Fuente: CE art. 82.3 («La delegación se agota por el uso que de ella haga el Gobierno mediante la
publicación de la norma correspondiente»); Sinopsis del art. 82
(https://constitucion.congreso.es/detalle-articulo?numero=82), requisitos objetivos del apartado 3. -/
def Delegacion.PuedeDictar (d : Delegacion) : Prop := d.Valida ∧ d.agotada = false

instance (d : Delegacion) : Decidable d.PuedeDictar :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 82.3] Una delegación agotada no permite dictar más normas con rango de ley. -/
theorem delegacion_agotada_no_habilita (d : Delegacion) (h : d.agotada = true) :
    ¬ d.PuedeDictar := by
  simp [Delegacion.PuedeDictar, h]

/-- [CE 82.3] Tampoco permite dictar nada una delegación que no sea válida. -/
theorem sin_delegacion_valida_no_hay_norma_delegada (d : Delegacion) (h : ¬ d.Valida) :
    ¬ d.PuedeDictar := fun hd => h hd.1

/-- [CE 82.2] Si el objeto es refundir, la delegación se otorga por ley ordinaria. -/
theorem el_refundido_va_por_ley_ordinaria (d : Delegacion) (h : d.Valida)
    (hc : d.clase = .refundido) : d.ley = .leyOrdinaria :=
  (h.2.2.2.2.2.2.2 hc).1

/-- [CE 82.2] Y si el objeto es formar textos articulados, la delegación se otorga por ley de
bases. -/
theorem los_textos_articulados_van_por_ley_de_bases (d : Delegacion) (h : d.Valida)
    (hc : d.clase = .textosArticulados) : d.ley = .leyDeBases :=
  (h.2.2.2.2.2.2.1 hc).1

/-- [CE 82.6] Las fórmulas adicionales de control que la ley de delegación puede establecer no
condicionan su validez.
Simplificación: queda fuera la cláusula «sin perjuicio de la competencia propia de los Tribunales»,
que ancla el control judicial del exceso de delegación (*ultra vires*). El modelo no tiene
jurisdicción ni formaliza el Título VI, así que `controlesAdicionales` solo recoge las fórmulas de
control que la ley añade, y dar por buena la delegación no dice nada del acierto del decreto
legislativo que la ejercita.
Caso: una ley de bases que se excediera del mandato recibido sigue siendo aquí una delegación
válida; que el decreto legislativo se haya salido del mandato se corrige ante los Tribunales, no
cambiando el resultado de `Valida`.
Fuente: CE art. 82.6 y Sinopsis del art. 82
(https://constitucion.congreso.es/detalle-articulo?numero=82): del precepto se derivan dos controles
*ex post*, el jurisdiccional y el parlamentario (RC arts. 152 y 153). -/
theorem los_controles_adicionales_no_invalidan (d : Delegacion) (c : List String)
    (h : d.Valida) : ({ d with controlesAdicionales := c } : Delegacion).Valida := h

/-! ## Art. 83. Límites de las leyes de bases

`LeyDeBases` y su `Conforme` están declarados en el bloque del art. 82.2, porque la ley de bases es
el vehículo de la delegación y su conformidad forma parte de la validez de ésta. -/

/-- [CE 83] Una ley de bases conforme y los dos defectos que el art. 83 prohíbe. -/
example : LeyDeBases.Conforme ⟨false, false⟩ := by decide
example : ¬ LeyDeBases.Conforme ⟨true, false⟩ := by decide
example : ¬ LeyDeBases.Conforme ⟨false, true⟩ := by decide

/-- [CE 83.b] Una ley de bases no puede habilitar al Gobierno para dictar normas retroactivas. -/
theorem una_ley_de_bases_no_es_retroactiva (l : LeyDeBases)
    (h : l.facultaNormasRetroactivas = true) : ¬ l.Conforme := by
  simp [LeyDeBases.Conforme, h]

/-- [CE 83.a] Tampoco puede autorizar que se modifique ella misma: la delegación no se
autorregula. -/
theorem una_ley_de_bases_no_se_modifica_a_si_misma (l : LeyDeBases)
    (h : l.autorizaModificarLaPropiaLeyDeBases = true) : ¬ l.Conforme := by
  simp [LeyDeBases.Conforme, h]

/-! ## Art. 84. Oposición del Gobierno e iniciativas contrarias a una delegación -/

/-- Proposición de ley o enmienda en tramitación ([CE 84]). -/
structure PropuestaEnTramite where
  /-- ¿Es contraria a una delegación legislativa en vigor? -/
  contrariaADelegacionEnVigor : Bool
  /-- ¿El Gobierno ejerce la facultad de oponerse a su tramitación? -/
  gobiernoSeOpone : Bool
  deriving Repr, DecidableEq

/-- [CE 84] El Gobierno está facultado para oponerse a la tramitación de una proposición de ley o
enmienda contraria a una delegación legislativa en vigor. -/
def PropuestaEnTramite.OposicionProcedente (p : PropuestaEnTramite) : Prop :=
  p.contrariaADelegacionEnVigor = true

instance (p : PropuestaEnTramite) : Decidable p.OposicionProcedente :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 84] Con oposición procedente, la iniciativa no sigue su tramitación. -/
def PropuestaEnTramite.SigueTramitacion (p : PropuestaEnTramite) : Prop :=
  ¬ (p.OposicionProcedente ∧ p.gobiernoSeOpone = true)

instance (p : PropuestaEnTramite) : Decidable p.SigueTramitacion :=
  inferInstanceAs (Decidable (¬ _))

example : ¬ PropuestaEnTramite.SigueTramitacion ⟨true, true⟩ := by decide
example : PropuestaEnTramite.SigueTramitacion ⟨true, false⟩ := by decide

/-- Contra una iniciativa que no es contraria a la delegación, la facultad de oposición no
procede. -/
example : ¬ PropuestaEnTramite.OposicionProcedente ⟨false, true⟩ := by decide

/-- [CE 84] Lo que no puede el Gobierno es paralizar una iniciativa conforme con la delegación en
vigor: su facultad de oposición solo alcanza a las contrarias. -/
theorem el_gobierno_no_para_una_iniciativa_conforme (p : PropuestaEnTramite)
    (h : p.contrariaADelegacionEnVigor = false) : p.SigueTramitacion := by
  simp [PropuestaEnTramite.SigueTramitacion, PropuestaEnTramite.OposicionProcedente, h]

/-- [CE 84] Alcance de la proposición de ley de derogación que cabe presentar. -/
inductive AlcanceDerogacion where
  /-- Derogación total de la ley de delegación. -/
  | total
  /-- Derogación parcial de la ley de delegación. -/
  | parcial
  deriving Repr, DecidableEq

/-- [CE 84] En tal supuesto —iniciativa contraria a la delegación en vigor y oposición del Gobierno a
su tramitación— cabe presentar una proposición de ley para la derogación total o parcial de la ley de
delegación. La vía de la derogación no se abre con la sola contrariedad: pide el supuesto entero, es
decir, que el Gobierno se haya opuesto; fuera de él, la iniciativa sigue su tramitación ordinaria.
Interpretación: «en tal supuesto» remite al párrafo anterior completo, que exige la facultad de
oposición y su ejercicio, no solo el hecho de que la iniciativa sea contraria.
Caso: una proposición de ley contraria a una delegación en vigor que el Gobierno deja tramitar sin
oponerse no abre la vía de la derogación del art. 84: se tramita como cualquier proposición.
Fuente: CE art. 84 («Cuando una proposición de ley o una enmienda fuere contraria a una delegación
legislativa en vigor, el Gobierno está facultado para oponerse a su tramitación. En tal supuesto,
podrá presentarse una proposición de ley para la derogación total o parcial de la ley de
delegación»); Sinopsis del art. 84
(https://constitucion.congreso.es/detalle-articulo?numero=84). -/
def PropuestaEnTramite.AdmiteDerogacion (p : PropuestaEnTramite) (_ : AlcanceDerogacion) : Prop :=
  p.OposicionProcedente ∧ p.gobiernoSeOpone = true

instance (p : PropuestaEnTramite) (a : AlcanceDerogacion) : Decidable (p.AdmiteDerogacion a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PropuestaEnTramite.AdmiteDerogacion ⟨true, true⟩ .total := by decide
example : PropuestaEnTramite.AdmiteDerogacion ⟨true, true⟩ .parcial := by decide
example : ¬ PropuestaEnTramite.AdmiteDerogacion ⟨false, true⟩ .total := by decide

/-- [CE 84] Sin oposición del Gobierno, la iniciativa contraria no abre la derogación de la ley de
delegación. -/
example : ¬ PropuestaEnTramite.AdmiteDerogacion ⟨true, false⟩ .total := by decide

/-- [CE 84] La vía de la derogación exige el supuesto entero: la iniciativa contraria a la delegación
en vigor y la oposición del Gobierno a su tramitación. -/
theorem la_derogacion_exige_la_oposicion_del_gobierno (p : PropuestaEnTramite)
    (a : AlcanceDerogacion) (h : p.AdmiteDerogacion a) :
    p.contrariaADelegacionEnVigor = true ∧ p.gobiernoSeOpone = true := h

/-! ## Art. 85. El nombre de la legislación delegada -/

/-- [CE 85] Las disposiciones del Gobierno que contienen legislación delegada reciben el título de
Decretos Legislativos.

Interpretación: solo se modela la dirección que dice el texto —con legislación delegada, el título es
Decreto Legislativo—; la conversa, que una disposición del Gobierno sin legislación delegada no sea
Decreto Legislativo, no está en la fuente, que dice que el precepto «carece de contenido jurídico
propio», y se añade para que el título sea único.
Caso: una disposición del Gobierno con rango de ley no delegada (un decreto-ley) no es Decreto
Legislativo: el modelo devuelve `none`.
Fuente: Sinopsis del art. 85 (https://constitucion.congreso.es/detalle-articulo?numero=85): los
artículos 83, 84 y «especialmente» el 85 «carecen de contenido jurídico propio y sólo se entienden en
relación con el artículo 82», de donde se sigue que el título se pega a la legislación delegada y no
al revés; CE art. 85. -/
def TituloQueCorresponde (contieneLegislacionDelegada : Bool) : Option TipoNorma :=
  if contieneLegislacionDelegada then some .decretoLegislativo else none

example : TituloQueCorresponde true = some .decretoLegislativo := by decide
example : TituloQueCorresponde false ≠ some .decretoLegislativo := by decide

/-- [CE 85] Una disposición del Gobierno con legislación delegada es un Decreto Legislativo. -/
theorem la_legislacion_delegada_es_decreto_legislativo :
    TituloQueCorresponde true = some .decretoLegislativo := rfl

/-- [CE 85] Y un decreto legislativo solo lo es si contiene legislación delegada. -/
theorem solo_hay_decreto_legislativo_con_delegacion (c : Bool)
    (h : TituloQueCorresponde c = some .decretoLegislativo) : c = true := by
  cases c with
  | true => rfl
  | false => exact absurd h (by decide)

/-! ## Art. 86. Decretos-leyes -/

/-- [CE 86.1] Ámbito material de una disposición del Gobierno: los preceptos constitucionales que
afecta y las materias que el texto nombra sin número de artículo. -/
structure Ambito where
  /-- Artículos de la Constitución afectados. -/
  articulos : List Articulo := []
  /-- [CE 86.1] ¿Afecta al ordenamiento de las instituciones básicas del Estado? -/
  institucionesBasicas : Bool := false
  /-- [CE 86.1] ¿Altera de modo directo y positivo el régimen competencial de las Comunidades
  Autónomas: regula el objeto de las leyes delimitadoras de competencias o de armonización? No basta
  que la disposición mencione un precepto del Título VIII ni que incida de rebote en competencias
  autonómicas. -/
  regimenAutonomico : Bool := false
  /-- [CE 86.1] ¿Afecta al Derecho electoral general? -/
  derechoElectoralGeneral : Bool := false
  /-- [CE 86.1] De los derechos del Título I que la disposición toca, ¿regula el régimen general o el
  contenido esencial de alguno, o solo incide en ellos con un aspecto parcial y concreto? Solo lo
  primero está vedado al decreto-ley. -/
  regimenGeneralDeUnDerechoDelTituloI : Bool := false
  deriving Repr, DecidableEq

/-- [CE 86.1] ¿Afecta la disposición a los derechos, deberes y libertades regulados en el Título I?
La bifurcación va en el criterio: con `tituloIEnteroEnElDecretoLey` (valor por defecto) cuenta
cualquier artículo del Título I, con la intensidad que el art. 53 da a cada derecho; con la lectura
restringida, solo los de sus Capítulos I y II —los que regulan derechos, deberes y libertades—, de
modo que los principios rectores del Capítulo III no entran por este supuesto.

Caso: el art. 43 (protección de la salud, Capítulo III) cuenta como Título I por defecto y no con la
lectura restringida.
Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86): la
afectación se decide por la configuración constitucional de cada derecho y por la naturaleza y
alcance de la concreta regulación (SSTC 182/1997 y 137/2003), no por capítulos. -/
def Ambito.AfectaDerechosDelTituloI (a : Ambito) (c : Criterios := {}) : Prop :=
  match c.tituloIEnteroEnElDecretoLey with
  | true => AfectaTitulo a.articulos .i = true
  | false => a.articulos.any (fun art => art.enCapitulo .i 1 || art.enCapitulo .i 2) = true

instance (a : Ambito) (c : Criterios) : Decidable (a.AfectaDerechosDelTituloI c) := by
  cases c with
  | mk tituloI =>
    cases tituloI <;> unfold Ambito.AfectaDerechosDelTituloI <;> infer_instance

/-- [CE 86.1] ¿Afecta al régimen de las Comunidades Autónomas? Solo si la disposición altera de modo
directo y positivo el régimen competencial autonómico, que es lo que declara `regimenAutonomico`;
mencionar un precepto del Título VIII no lo afecta por sí solo.

Interpretación: el límite no es la sola mención de un artículo del Título VIII ni cualquier
incidencia en competencias autonómicas, sino la alteración directa y positiva de ese régimen. Por eso
no es un criterio del módulo, sino un dato: como bifurcación interpretativa vetaba un decreto-ley
que se limitaba a citar un precepto autonómico.
Caso: un decreto-ley que fija las competencias de las Comunidades sobre una materia afecta al régimen
autonómico; uno que solo menciona el art. 140 (autonomía local, Título VIII) sin alterar competencia
alguna, no.
Fuente: SSTC 18/2016, de 4 de febrero, FJ 6 b), y 81/2015, de 30 de abril, FJ 6 b): el límite «no
podría nunca llegar a comprender cualquier medida que de algún modo pudiese afectar a las Comunidades
Autónomas». -/
def Ambito.AfectaAlRegimenAutonomico (a : Ambito) : Prop := a.regimenAutonomico = true

instance (a : Ambito) : Decidable a.AfectaAlRegimenAutonomico :=
  inferInstanceAs (Decidable (_ = true))

/-- [CE 86.1] Materias que un decreto-ley no puede afectar: el ordenamiento de las instituciones
básicas del Estado, los derechos, deberes y libertades del Título I, el régimen de las Comunidades
Autónomas y el Derecho electoral general. Los dos supuestos que el texto enuncia sin número de
artículo se comprueban con datos: el de los derechos del Título I, con `Estructura.lean` y el
criterio del módulo, y el del régimen autonómico, con `regimenAutonomico`.

Interpretación: «afectar» a los derechos del Título I no es tocar cualquier artículo suyo. El
Tribunal Constitucional excluyó que baste la incidencia —el RDL 2/1983, que expropió el grupo Rumasa
incidiendo en el art. 33, no fue declarado inconstitucional por el art. 86.1— y exige que la
disposición regule su régimen general o su contenido esencial. Por eso el veto pide las dos cosas: que
la disposición toque un derecho del Título I (`AfectaDerechosDelTituloI`) y que, además, declare que
regula el régimen general o el contenido esencial de alguno
(`regimenGeneralDeUnDerechoDelTituloI`). Un decreto-ley que solo incide en un derecho —o en un tributo
del art. 31— no está vedado por este supuesto.
Caso: un decreto-ley que expropia un grupo industrial y toca el art. 33 sin regular el régimen general
de la propiedad no está vedado por el art. 86.1; uno que regula con carácter general el régimen del
derecho a la tutela judicial efectiva del art. 24, sí.
Fuente: STC 111/1983, de 2 de diciembre, FJ 8 (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826):
«afectar» «no excluye toda incidencia»; Sinopsis del art. 86
(https://constitucion.congreso.es/detalle-articulo?numero=86): el decreto-ley no puede «realizar una
regulación general ni sentar las líneas esenciales», pero sí tratar aspectos parciales y concretos
(SSTC 182/1997 y 137/2003). -/
def Ambito.Vedado (a : Ambito) (c : Criterios := {}) : Prop :=
  a.institucionesBasicas = true ∨
    (a.AfectaDerechosDelTituloI c ∧ a.regimenGeneralDeUnDerechoDelTituloI = true) ∨
    a.AfectaAlRegimenAutonomico ∨ a.derechoElectoralGeneral = true

instance (a : Ambito) (c : Criterios) : Decidable (a.Vedado c) := by
  unfold Ambito.Vedado
  infer_instance

/-- [CE 86.1] Mencionar el art. 140 (autonomía local, Título VIII) no veda por sí solo el
decreto-ley: lo que el límite prohíbe es la alteración directa y positiva del régimen competencial,
que aquí no concurre y que el dato `regimenAutonomico` declara. -/
example : ¬ ({ articulos := [140] } : Ambito).AfectaAlRegimenAutonomico := by decide
example : ¬ ({ articulos := [140] } : Ambito).Vedado := by decide
example : ({ regimenAutonomico := true } : Ambito).Vedado := by decide

/-- [CE 86.2] Lo que el Congreso acuerda sobre el decreto-ley: convalidarlo o derogarlo. -/
inductive Pronunciamiento where
  /-- [CE 86.2] Convalidación. -/
  | convalidacion
  /-- [CE 86.2] Derogación. -/
  | derogacion
  deriving Repr, DecidableEq

/-- Disposición legislativa provisional del Gobierno en caso de extraordinaria y urgente necesidad
(art. 86). -/
structure DecretoLey where
  /-- [CE 86.1] Concurre la extraordinaria y urgente necesidad. -/
  urgenteNecesidad : Bool
  /-- [CE 86.1] Materias que afecta. -/
  ambito : Ambito := {}
  /-- [CE 86.2] Días desde la promulgación hasta el debate y votación de totalidad. -/
  dias : Nat
  /-- [CE 86.2] ¿Está reunido el Congreso de los Diputados? -/
  congresoReunido : Bool := false
  /-- [CE 86.2] ¿Se le ha convocado al efecto, por no estar reunido? -/
  congresoConvocadoAlEfecto : Bool := false
  /-- [CE 86.2] Pronunciamiento expreso del Congreso; `none` si no lo hubo. -/
  pronunciamiento : Option Pronunciamiento := none
  deriving Repr

/-- [CE 86.1] Un decreto-ley solo cabe con extraordinaria y urgente necesidad y fuera de las
materias vedadas. -/
def DecretoLey.Permitido (d : DecretoLey) (c : Criterios := {}) : Prop :=
  d.urgenteNecesidad = true ∧ ¬ d.ambito.Vedado c

instance (d : DecretoLey) (c : Criterios) : Decidable (d.Permitido c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 86.2] Calendario con el que se computan los treinta días del art. 86.2 cuando no se indica
otro: días naturales, en los que todos los días cuentan. Quien quiera contrastar la práctica del
Congreso pasa `Calendario.conFinesDeSemana` —sin sábados ni domingos, con los festivos y los períodos
sin sesiones como dato—, que es el cómputo en días hábiles de los arts. 90.1 y 151.1 RC.

Interpretación: el plazo de los treinta días del art. 86.2 se cuenta en días naturales. Es un plazo
que fija la Constitución y no el Reglamento, y la regla del art. 90.1 RC —«los plazos señalados por
días en este Reglamento»— solo desplaza el cómputo de los plazos reglamentarios; el art. 151.1 RC no
lo convierte en hábil, solo ordena que la convalidación se vea antes de que transcurra. Contar en
hábiles un plazo constitucional lo alarga más allá de lo que el texto concede. El cómputo en hábiles
se conserva como parámetro porque es el que aplica el Congreso, pero se usa a propósito, no por
defecto.
Caso: un decreto-ley promulgado un lunes y convalidado el día 31 está fuera de plazo contado en
naturales, que es el cómputo por defecto, y dentro con `Calendario.conFinesDeSemana`, que da
veintitrés días hábiles.
Fuente: CE art. 86.2 y RC arts. 90.1 y 151.1. La Sinopsis del art. 86
(https://constitucion.congreso.es/detalle-articulo?numero=86) describe la práctica contraria —días
hábiles desde la publicación en el BOE—, así que no respalda el cómputo natural: solo prueba que el
Congreso cuenta en hábiles, que es lo que hace `Calendario.conFinesDeSemana`. -/
def plazoDelDecretoLey : Calendario := Calendario.naturales

/-- [CE 86.2] El Congreso ha de debatirlo y votarlo de totalidad en los treinta días siguientes a la
promulgación. `dias` es el día del pronunciamiento contado desde la promulgación (día 0) y el cómputo se
hace con el `Calendario` recibido, que por defecto cuenta días naturales.

Interpretación: los treinta días del art. 86.2 son naturales. El plazo lo fija la Constitución, no el
Reglamento, así que el art. 90.1 RC —que computa en hábiles «los plazos señalados por días en este
Reglamento»— no lo rige; el art. 151.1 RC se limita a ordenar que la convalidación se debata «antes de
transcurrir los treinta días siguientes a su promulgación, de conformidad con lo establecido en el
artículo 86.2», sin cambiar cómo se cuentan. Contarlos en hábiles daba por abierto un plazo que el
texto ya había cerrado. El cómputo en días hábiles parlamentarios (`Calendario.conFinesDeSemana`, RC
arts. 90.1 y 151.1) se conserva como parámetro explícito para contrastar la práctica del Congreso.
Caso: un decreto-ley promulgado un lunes (día 0) y convalidado el día 31 está fuera de plazo con el
cómputo natural, que es el de por defecto, y dentro con el de días hábiles —veintitrés—; el día 42 solo
cabe con el de hábiles, y el 43 no cabe con ninguno.

Simplificación: `dias` se cuenta desde la promulgación, como dice el texto, y el modelo no distingue
ese momento del de la publicación en el BOE: los supone el mismo. Cuando la publicación llega después,
el plazo se abre antes de que el decreto-ley sea conocido y el Congreso dispone de menos días de los
treinta.
Caso: un decreto-ley promulgado el día 1 y publicado en el BOE el día 3 deja al Congreso veintiocho
días desde que lo conoce; el modelo le cuenta los treinta desde la promulgación.
Fuente: CE art. 86.2 y RC arts. 90.1 y 151.1; la Sinopsis del art. 86
(https://constitucion.congreso.es/detalle-articulo?numero=86) describe la práctica contraria —hábiles
desde la publicación en el BOE— y por eso no se cita como fuente del cómputo natural. -/
def DecretoLey.DentroDelPlazo (d : DecretoLey)
    (cal : Calendario := plazoDelDecretoLey) : Prop :=
  cal.DentroDeHabiles 0 d.dias 30

instance (d : DecretoLey) (cal : Calendario) : Decidable (d.DentroDelPlazo cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 86.2] El Congreso ha de pronunciarse expresamente sobre la convalidación o la derogación. -/
def DecretoLey.SePronuncia (d : DecretoLey) : Prop :=
  d.pronunciamiento = some .convalidacion ∨ d.pronunciamiento = some .derogacion

instance (d : DecretoLey) : Decidable d.SePronuncia :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 86.2] El decreto-ley se somete al Congreso «convocado al efecto si no estuviere reunido»: la
convocatoria especial solo hace falta cuando la Cámara no está reunida, y con el Congreso reunido no
hay convocatoria ninguna. -/
def DecretoLey.SometidoAlCongreso (d : DecretoLey) : Prop :=
  d.congresoReunido = true ∨ d.congresoConvocadoAlEfecto = true

instance (d : DecretoLey) : Decidable d.SometidoAlCongreso :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 86.2] Sometimiento inmediato: dentro de los treinta días, al Congreso en alguna de las dos
formas del apartado y con pronunciamiento expreso sobre convalidación o derogación. -/
def DecretoLey.Tramitado (d : DecretoLey) (cal : Calendario := plazoDelDecretoLey) : Prop :=
  d.DentroDelPlazo cal ∧ d.SometidoAlCongreso ∧ d.SePronuncia

instance (d : DecretoLey) (cal : Calendario) : Decidable (d.Tramitado cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 86.1] [CE 86.2] Decreto-ley convalidado: el presupuesto habilitante y las materias permitidas
del apartado 1 y, dentro de los treinta días, el pronunciamiento del Congreso por la convalidación.
Es el trámite cumplido, no la vigencia. -/
def DecretoLey.Convalidado (d : DecretoLey) (c : Criterios := {})
    (cal : Calendario := plazoDelDecretoLey) : Prop :=
  d.Permitido c ∧ d.Tramitado cal ∧ d.pronunciamiento = some .convalidacion

instance (d : DecretoLey) (c : Criterios) (cal : Calendario) : Decidable (d.Convalidado c cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 86.1] [CE 86.2] Un decreto-ley es una disposición legislativa provisional: está vigente desde
que se dicta —también mientras el Congreso no se ha pronunciado— hasta que el Congreso lo deroga o
hasta que transcurren los treinta días sin que la convalidación llegue dentro de ellos. Lo que la
convalidación asegura es la permanencia, no la entrada en vigor.

Interpretación: el plazo del art. 86.2 es de caducidad, y la convalidación extemporánea no devuelve la
vigencia a lo que ya la había perdido. El Congreso «habrá de pronunciarse expresamente dentro de dicho
plazo», de modo que la convalidación obtenida el día 40 no tiene por vigente la disposición en los días
31 a 40: la vigencia se comprueba con el plazo y no con el pronunciamiento. Por eso `Vigente` no
pregunta si hubo convalidación, sino si el día de la comprobación está dentro de los treinta; el día 0
—el de la promulgación— está vigente aunque `DentroDelPlazo` no lo alcance, porque el plazo corre «en
los treinta días siguientes» a él.
Caso: un decreto-ley convalidado el día 40 no está vigente el día 35 ni el 40, y no lo estuvo entre el
31 y la convalidación; otro convalidado el día 20 sí lo está desde que se dictó. El día de la
promulgación lo está siempre: la disposición nace en vigor.
Fuente: STC 16/2021, de 28 de enero, FJ 2; RC art. 151.1, que ordena debatir y votar la convalidación
«antes de transcurrir los treinta días siguientes a su promulgación, de conformidad con lo establecido
en el artículo 86.2» de la Constitución; CE art. 86.2. -/
def DecretoLey.Vigente (d : DecretoLey) (c : Criterios := {})
    (cal : Calendario := plazoDelDecretoLey) : Prop :=
  d.Permitido c ∧ d.pronunciamiento ≠ some .derogacion ∧ (d.dias = 0 ∨ d.DentroDelPlazo cal)

instance (d : DecretoLey) (c : Criterios) (cal : Calendario) : Decidable (d.Vigente c cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Decreto-ley de urgencia ordinaria, convalidado en plazo. -/
example : DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97, 103] }, dias := 20
      congresoReunido := true, pronunciamiento := some .convalidacion } := by decide

/-- [CE 86.2] Un decreto-ley recién dictado, el día 10, sin pronunciamiento todavía, está vigente:
es una disposición provisional en vigor. -/
example : DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 10
      congresoReunido := true } := by decide

/-- [CE 86.2] El día de la promulgación la disposición ya está vigente, aunque el plazo de los treinta
días «siguientes» todavía no haya corrido un solo día. -/
def decretoLeyRecienDictado : DecretoLey :=
  { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 0, congresoReunido := true }

example : decretoLeyRecienDictado.Vigente := by decide
example : ¬ decretoLeyRecienDictado.DentroDelPlazo := by decide

/-- [CE 86.2] Con el Congreso reunido no hace falta convocatoria especial: el decreto-ley está
tramitado y, si se convalida, vigente. -/
example : DecretoLey.Convalidado
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 10
      congresoReunido := true, pronunciamiento := some .convalidacion } := by decide

/-- [CE 86.2] Vencidos los treinta días, el decreto-ley deja de estar vigente: el día 30 es el último
del plazo y el 31 —natural, que es el cómputo por defecto— ya no; el 43 tampoco con ningún
calendario. -/
example : DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 30
      congresoReunido := true } := by decide
example : ¬ DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 31
      congresoReunido := true } := by decide
example : ¬ DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 43
      congresoReunido := true } := by decide

/-- [CE 86.2] La convalidación extemporánea no devuelve la vigencia: convalidado el día 40, el
decreto-ley no está vigente ese día. -/
example : ¬ DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 40
      congresoReunido := true, pronunciamiento := some .convalidacion } := by decide

/-- [CE 86.2] El caso del informe adversarial: un decreto-ley promulgado un lunes y convalidado el día
42 —seis semanas, treinta días hábiles— solo está en plazo con el cómputo parlamentario; contado en
días naturales, que es el cómputo por defecto, el día 42 ya está fuera. -/
def decretoLeyConvalidadoElDiaCuarentaYDos : DecretoLey :=
  { urgenteNecesidad := true, dias := 42, congresoReunido := true,
    pronunciamiento := some .convalidacion }

example : decretoLeyConvalidadoElDiaCuarentaYDos.DentroDelPlazo .conFinesDeSemana := by decide
example : ¬ decretoLeyConvalidadoElDiaCuarentaYDos.DentroDelPlazo := by decide
example : decretoLeyConvalidadoElDiaCuarentaYDos.Convalidado {} .conFinesDeSemana := by decide
example : ¬ decretoLeyConvalidadoElDiaCuarentaYDos.Convalidado := by decide
example : decretoLeyConvalidadoElDiaCuarentaYDos.Vigente {} .conFinesDeSemana := by decide
example : ¬ decretoLeyConvalidadoElDiaCuarentaYDos.Vigente := by decide
example : Calendario.conFinesDeSemana.DentroDeHabiles 0 42 30 := by decide

/-- [CE 86.2] Los dos cómputos, al lado: el día 43 está fuera de plazo con los dos calendarios y el 31
solo está dentro con el de días hábiles. -/
example : ¬ ({ urgenteNecesidad := true, dias := 43 } : DecretoLey).DentroDelPlazo := by decide
example : ¬ ({ urgenteNecesidad := true, dias := 43 } : DecretoLey).DentroDelPlazo .conFinesDeSemana := by
  decide
example : ({ urgenteNecesidad := true, dias := 31 } : DecretoLey).DentroDelPlazo .conFinesDeSemana := by
  decide

/-- [CE 86.1] Un decreto-ley que regula el régimen general de un derecho de los Capítulos I o II del
Título I no cabe aunque se convalide. -/
example : ¬ DecretoLey.Vigente
    { urgenteNecesidad := true, dias := 20, congresoReunido := true,
      ambito := { articulos := [24], regimenGeneralDeUnDerechoDelTituloI := true },
      pronunciamiento := some .convalidacion } := by decide

/-- [CE 86.2] Un decreto-ley derogado por el Congreso no está vigente, aunque esté dentro del plazo.
-/
example : ¬ DecretoLey.Vigente
    { urgenteNecesidad := true, ambito := { articulos := [97] }, dias := 10
      congresoReunido := true, pronunciamiento := some .derogacion } := by decide

/-- [CE 86.1] Un decreto-ley no puede regular el régimen electoral general. -/
theorem decreto_ley_no_regula_el_regimen_electoral (d : DecretoLey) (c : Criterios)
    (h : d.ambito.derechoElectoralGeneral = true) : ¬ d.Permitido c := by
  intro hd
  exact hd.2 (Or.inr (Or.inr (Or.inr h)))

/-- [CE 86.1] Un decreto-ley no puede regular el régimen general de un derecho, deber o libertad del
Título I. Tocar un artículo del Título I no basta: lo que el precepto veda es la regulación general o
de las líneas esenciales, no toda incidencia. -/
theorem decreto_ley_no_regula_el_titulo_i (d : DecretoLey) (c : Criterios)
    (h : d.ambito.AfectaDerechosDelTituloI c) (hg : d.ambito.regimenGeneralDeUnDerechoDelTituloI = true) :
    ¬ d.Permitido c := by
  intro hd
  exact hd.2 (Or.inr (Or.inl ⟨h, hg⟩))

/-- [CE 86.1] Un decreto-ley no puede afectar al régimen de las Comunidades Autónomas. -/
theorem decreto_ley_no_afecta_a_las_comunidades_autonomas (d : DecretoLey) (c : Criterios)
    (h : d.ambito.AfectaAlRegimenAutonomico) : ¬ d.Permitido c := by
  intro hd
  exact hd.2 (Or.inr (Or.inr (Or.inl h)))

/-- [CE 86.1] Un decreto-ley no puede tocar el ordenamiento de las instituciones básicas del
Estado. -/
theorem decreto_ley_no_afecta_a_las_instituciones_basicas (d : DecretoLey) (c : Criterios)
    (h : d.ambito.institucionesBasicas = true) : ¬ d.Permitido c := by
  intro hd
  exact hd.2 (Or.inl h)

/-- [CE 86.1] Sin extraordinaria y urgente necesidad no hay decreto-ley. -/
theorem sin_urgente_necesidad_no_hay_decreto_ley (d : DecretoLey) (c : Criterios)
    (h : d.urgenteNecesidad = false) : ¬ d.Permitido c := by
  simp [DecretoLey.Permitido, h]

/-- [CE 86.1] El art. 43 (protección de la salud, Capítulo III) es Título I con la lectura por
defecto y no lo es con la lectura restringida a los Capítulos I y II. -/
example : ({ articulos := [43] } : Ambito).AfectaDerechosDelTituloI := by decide
example : ¬ ({ articulos := [43] } : Ambito).AfectaDerechosDelTituloI
    { tituloIEnteroEnElDecretoLey := false } := by decide
/-- [CE 86.1] Y el decreto-ley que lo regula no está permitido con la lectura por defecto. -/
example : ¬ DecretoLey.Permitido
    { urgenteNecesidad := true, dias := 10, congresoReunido := true,
      ambito := { articulos := [43], regimenGeneralDeUnDerechoDelTituloI := true } } := by decide

/-- [CE 86.1] La lectura del Título I cambia el resultado con los principios rectores: el art. 47
(vivienda) entra en el Título I con la lectura amplia y no con la de los Capítulos I y II. -/
theorem el_articulo_47_depende_de_la_lectura :
    ({ articulos := [47] } : Ambito).AfectaDerechosDelTituloI ∧
      ¬ ({ articulos := [47] } : Ambito).AfectaDerechosDelTituloI
        { tituloIEnteroEnElDecretoLey := false } := by
  constructor <;> decide

/-- [CE 86.1] El caso Rumasa: un decreto-ley que expropia un grupo industrial toca el art. 33 —la
propiedad— pero no regula su régimen general, y la STC 111/1983 no lo declaró inconstitucional por el
art. 86.1. Está permitido. -/
example : DecretoLey.Permitido
    { urgenteNecesidad := true, ambito := { articulos := [33] }, dias := 0 } := by decide
/-- [CE 86.1] Y el decreto-ley que incide en un tributo del art. 31 sin regular el régimen general del
deber de contribuir tampoco está vedado por este supuesto (SSTC 182/1997 y 137/2003). -/
example : DecretoLey.Permitido
    { urgenteNecesidad := true, ambito := { articulos := [31] }, dias := 0 } := by decide
/-- [CE 86.1] Lo que sí está vedado es regular el régimen general del derecho: el mismo art. 33 entra en
el veto si el decreto-ley reordena con carácter general el derecho de propiedad. -/
example : ¬ DecretoLey.Permitido
    { urgenteNecesidad := true, dias := 0,
      ambito := { articulos := [33], regimenGeneralDeUnDerechoDelTituloI := true } } := by decide

/-- [CE 86.1] Con el art. 24 (tutela judicial, Capítulo II) no hay duda: lo veta cualquiera de las
dos lecturas del Título I. -/
theorem el_articulo_24_esta_vedado_en_las_dos_lecturas (b : Bool) :
    ({ articulos := [24] } : Ambito).AfectaDerechosDelTituloI
      { tituloIEnteroEnElDecretoLey := b } := by
  cases b <;> decide

/-- [CE 86.2] Vencido el plazo de los treinta días, el decreto-ley deja de estar vigente, se haya
pronunciado el Congreso o no: la convalidación extemporánea no lo mantiene en vigor, y el día de la
promulgación queda siempre dentro. -/
theorem vencido_el_plazo_no_hay_vigencia (d : DecretoLey) (c : Criterios) (cal : Calendario)
    (hd : d.dias ≠ 0) (h : ¬ d.DentroDelPlazo cal) : ¬ d.Vigente c cal := by
  rintro ⟨-, -, h0 | hplazo⟩
  · exact hd h0
  · exact h hplazo

/-- [CE 86.2] Un decreto-ley derogado por el Congreso no está vigente, ni siquiera el día de su
promulgación. -/
theorem la_derogacion_acaba_con_la_vigencia (d : DecretoLey) (c : Criterios)
    (h : d.pronunciamiento = some .derogacion) : ¬ d.Vigente c := by
  rintro ⟨-, hder, -⟩
  exact hder h
/-- [CE 86.3] Durante los treinta días del art. 86.2 las Cortes pueden tramitar el decreto-ley como
proyecto de ley por el procedimiento de urgencia. Es el mismo plazo, así que se computa con el mismo
`Calendario` y no con dos convenciones distintas: natural por defecto, en días hábiles si se pasa
`Calendario.conFinesDeSemana`. -/
def CabeTramitacionComoProyecto (dia : Dia) (cal : Calendario := plazoDelDecretoLey) : Prop :=
  cal.DentroDeHabiles 0 dia 30

instance (dia : Dia) (cal : Calendario) : Decidable (CabeTramitacionComoProyecto dia cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con el cómputo por defecto —días naturales— el último día del plazo es el 30 y el 31 ya no; con el
cómputo parlamentario en días hábiles el último es el 42 y el 43 ya no. -/
example : CabeTramitacionComoProyecto 30 := by decide
example : ¬ CabeTramitacionComoProyecto 31 := by decide
example : CabeTramitacionComoProyecto 42 .conFinesDeSemana := by decide
example : ¬ CabeTramitacionComoProyecto 43 .conFinesDeSemana := by decide

/-- [CE 86.3] Pasado el plazo del art. 86.2 ya no cabe la tramitación como proyecto de ley por esta
vía, se cuente en naturales o en días hábiles: lo que no cabe es pasarse de los treinta días de su
calendario. -/
theorem fuera_de_plazo_no_hay_tramitacion_como_proyecto (dia : Dia) (cal : Calendario)
    (h : 30 < cal.habilesEntre 0 dia) : ¬ CabeTramitacionComoProyecto dia cal := by
  intro hd
  exact Nat.not_le.mpr h hd.2.1

/-! ## Art. 87. La iniciativa legislativa -/

/-- [CE 87.1] Los sujetos de la iniciativa legislativa del art. 87.1: el Gobierno, el Congreso y el
Senado. La Constitución remite su ejercicio a los Reglamentos de las Cámaras, que aquí no se
modelan. -/
def IniciativaSinRequisitos : SujetoIniciativa → Prop
  | .gobierno | .congreso | .senado => True
  | _ => False

instance : (s : SujetoIniciativa) → Decidable (IniciativaSinRequisitos s)
  | .gobierno => isTrue trivial
  | .congreso => isTrue trivial
  | .senado => isTrue trivial
  | .asambleaAutonomica => isFalse (by simp [IniciativaSinRequisitos])
  | .popular => isFalse (by simp [IniciativaSinRequisitos])

/-- [CE 87.1] [CE 87.2] [CE 166] Quien puede iniciar una reforma constitucional por el art. 166 está
en la lista de la iniciativa legislativa del art. 87: el art. 166 se remite a sus apartados 1 y 2 y
deja fuera la iniciativa popular. -/
theorem la_iniciativa_de_reforma_cabe_en_el_art87 (s : SujetoIniciativa)
    (h : LeyEspanola.CE.TituloX.PuedeIniciar s) :
    IniciativaSinRequisitos s ∨ s = .asambleaAutonomica := by
  cases s <;> simp_all [IniciativaSinRequisitos, LeyEspanola.CE.TituloX.PuedeIniciar]

/-- [CE 87.1] [CE 87.3] El Gobierno está en la lista del art. 87.1; la iniciativa popular no, tiene
su propio régimen. -/
example : IniciativaSinRequisitos .gobierno := by decide
example : ¬ IniciativaSinRequisitos .popular := by decide

/-- [CE 87.1] El Gobierno, el Congreso y el Senado pueden iniciar leyes; la iniciativa popular y la
autonómica tienen sus propios requisitos ([CE 87.2], [CE 87.3]). -/
theorem el_gobierno_y_las_camaras_inician_leyes :
    IniciativaSinRequisitos .gobierno ∧ IniciativaSinRequisitos .congreso ∧
    IniciativaSinRequisitos .senado := by decide

/-- [CE 87.2] Vías de la iniciativa de las Asambleas de las Comunidades Autónomas. -/
inductive ViaAutonomica where
  /-- [CE 87.2] Solicitar del Gobierno la adopción de un proyecto de ley. -/
  | solicitudDeProyecto
  /-- [CE 87.2] Remitir a la Mesa del Congreso una proposición de ley. -/
  | proposicionDeLey
  deriving Repr, DecidableEq

/-- [CE 87.2] Iniciativa de una Asamblea de Comunidad Autónoma. -/
structure IniciativaAutonomica where
  /-- Vía elegida. -/
  via : ViaAutonomica
  /-- Miembros de la Asamblea delegados para su defensa ante el Congreso. -/
  delegados : Nat
  deriving Repr, DecidableEq

/-- [CE 87.2] El tope de tres miembros delegados rige solo para la proposición de ley que la
Asamblea remite a la Mesa del Congreso. La solicitud al Gobierno de que adopte un proyecto de ley no
lleva delegación ante la Cámara, así que no tiene tope.
Interpretación: el «delegando ante dicha Cámara un máximo de tres miembros de la Asamblea
encargados de su defensa» del art. 87.2 cae sobre el segundo término de la disyuntiva —la remisión
de una proposición de ley a la Mesa del Congreso—, no sobre los dos: la delegación sirve para
defender ante el Congreso lo que se le remite, y lo que se solicita al Gobierno no se defiende ante
la Cámara.
Caso: una Asamblea solicita del Gobierno la adopción de un proyecto de ley y designa cinco miembros
para su defensa ante el Congreso: la iniciativa es conforme, porque la solicitud no lleva
delegación; cinco delegados de una proposición de ley, en cambio, no caben.
Fuente: CE 87.2; RC art. 127 (fuentes/es/BOE-A-1982-5196.md), que da la defensa de la proposición
en el trámite de toma en consideración a «la Delegación de aquélla» y solo para las proposiciones de
ley de las Comunidades Autónomas; Sinopsis del art. 87
(https://constitucion.congreso.es/detalle-articulo?numero=87). -/
def IniciativaAutonomica.Conforme (i : IniciativaAutonomica) : Prop :=
  i.via = .proposicionDeLey → i.delegados ≤ 3

instance (i : IniciativaAutonomica) : Decidable i.Conforme :=
  inferInstanceAs (Decidable (_ → _))

/-- [CE 87.2] Tres delegados caben en una proposición de ley; cuatro no. -/
example : IniciativaAutonomica.Conforme ⟨.proposicionDeLey, 3⟩ := by decide
example : ¬ IniciativaAutonomica.Conforme ⟨.proposicionDeLey, 4⟩ := by decide

/-- [CE 87.2] La solicitud de proyecto al Gobierno no lleva tope de delegados: cinco caben. -/
example : IniciativaAutonomica.Conforme ⟨.solicitudDeProyecto, 5⟩ := by decide

/-- [CE 87.2] Cuatro miembros delegados exceden el máximo de tres que fija el texto para la
proposición de ley. -/
theorem no_caben_mas_de_tres_delegados (i : IniciativaAutonomica)
    (hv : i.via = .proposicionDeLey) (h : 3 < i.delegados) : ¬ i.Conforme := by
  intro hi
  exact absurd (hi hv) (Nat.not_le.mpr h)

/-- [CE 87.3] Materias en las que no procede la iniciativa popular: las propias de ley orgánica, las
tributarias, las de carácter internacional y lo relativo a la prerrogativa de gracia. -/
def AdmiteIniciativaPopular : Materia → Prop
  | .ordinaria => True
  | .organica _ => False
  | .tributaria => False
  | .deCaracterInternacional => False
  | .prerrogativaDeGracia => False

instance (m : Materia) : Decidable (AdmiteIniciativaPopular m) := by
  cases m with
  | organica _ => exact isFalse (by simp [AdmiteIniciativaPopular])
  | ordinaria => exact isTrue trivial
  | tributaria => exact isFalse (by simp [AdmiteIniciativaPopular])
  | deCaracterInternacional => exact isFalse (by simp [AdmiteIniciativaPopular])
  | prerrogativaDeGracia => exact isFalse (by simp [AdmiteIniciativaPopular])

/-- [CE 87.3] Iniciativa popular: proposición de ley presentada por los ciudadanos. -/
structure IniciativaPopular where
  /-- Firmas acreditadas. -/
  firmas : Nat
  /-- Materia de la proposición. -/
  materia : Materia
  deriving Repr, DecidableEq

/-- [CE 87.3] Mínimos constitucionales de la iniciativa popular: no menos de 500.000 firmas
acreditadas y ninguna de las materias excluidas. No son la condición bastante para que proceda —la
ley orgánica regula las demás formas y requisitos—, sino los que la Constitución exige en todo
caso. -/
def IniciativaPopular.CumpleMinimosConstitucionales (i : IniciativaPopular) : Prop :=
  i.firmas ≥ 500000 ∧ AdmiteIniciativaPopular i.materia

instance (i : IniciativaPopular) : Decidable i.CumpleMinimosConstitucionales :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 87.3] 500.000 firmas justas cumplen; 499.999 no. -/
example : IniciativaPopular.CumpleMinimosConstitucionales ⟨500000, .ordinaria⟩ := by decide
example : ¬ IniciativaPopular.CumpleMinimosConstitucionales ⟨499999, .ordinaria⟩ := by decide
example : ¬ IniciativaPopular.CumpleMinimosConstitucionales ⟨600000, .tributaria⟩ := by decide
example : ¬ IniciativaPopular.CumpleMinimosConstitucionales
    ⟨600000, .organica .regimenElectoralGeneral⟩ := by decide
example : ¬ IniciativaPopular.CumpleMinimosConstitucionales
    ⟨600000, .prerrogativaDeGracia⟩ := by decide

/-- [CE 87.3] Por debajo de 500.000 firmas acreditadas no hay iniciativa popular. -/
theorem la_iniciativa_popular_exige_500000_firmas (i : IniciativaPopular)
    (h : i.firmas < 500000) : ¬ i.CumpleMinimosConstitucionales := by
  intro hp
  simp only [IniciativaPopular.CumpleMinimosConstitucionales] at hp
  omega

/-- [CE 87.3] La iniciativa popular no procede en materias propias de ley orgánica. -/
theorem la_iniciativa_popular_no_procede_en_materia_organica (firmas : Nat) (m : MateriaOrganica) :
    ¬ (IniciativaPopular.CumpleMinimosConstitucionales ⟨firmas, .organica m⟩) := by
  intro hp
  exact hp.2

/-- [CE 87.3] Corolario del art. 81.1 y del art. 87.3: el régimen electoral general, reservado a ley
orgánica, no admite iniciativa popular. -/
theorem el_regimen_electoral_no_admite_iniciativa_popular :
    ¬ (IniciativaPopular.CumpleMinimosConstitucionales ⟨1000000, .organica .regimenElectoralGeneral⟩) :=
  by decide

/-! ## Art. 88. Proyectos de ley del Gobierno -/

/-- [CE 88] Proyecto de ley que el Gobierno somete a las Cortes. -/
structure ProyectoDeLey where
  /-- Aprobado en Consejo de Ministros. -/
  aprobadoEnConsejoDeMinistros : Bool
  /-- Va acompañado de una exposición de motivos. -/
  exposicionDeMotivos : Bool
  /-- Va acompañado de los antecedentes necesarios para pronunciarse. -/
  antecedentes : Bool
  /-- Cámara a la que se somete. -/
  camara : Camara
  deriving Repr, DecidableEq

/-- [CE 88] Los proyectos de ley se aprueban en Consejo de Ministros y llevan exposición de motivos
y antecedentes.

Interpretación: «en Consejo de Ministros» es el órgano colegiado, no el Presidente ni un Ministro
solo: el art. 88 usa «Consejo de Ministros» donde el art. 87.1 dice «Gobierno». El modelo toma como
dato quién aprobó y comprueba solo el hecho.
Caso: un proyecto aprobado por el Presidente del Gobierno y presentado con sus documentos no es
conforme.
Fuente: Sinopsis del art. 88 (https://constitucion.congreso.es/detalle-articulo?numero=88): «la
atribución de la iniciativa al Gobierno como órgano colegiado»; Ley 50/1997, art. 5.1.a.

Simplificación: la falta de exposición de motivos o de antecedentes se comprueba como defecto de
forma del art. 88, no como causa de invalidez de la ley resultante.
Caso: un proyecto aprobado en Consejo con exposición de motivos y sin antecedentes da `Conforme`
falso, pero la ley que salga de él no es inconstitucional por eso mientras no menoscabe el ius in
officium.
Fuente: CE 88; Reglamento del Congreso, art. 109 (fuentes/es/BOE-A-1982-5196.md), que no prevé
sanción de inadmisibilidad; Sinopsis del art. 88 y SSTC 35/1984 y 108/1986: el defecto «sólo tendría
relevancia si hubiese menoscabado los derechos de Diputados o grupos parlamentarios». -/
def ProyectoDeLey.Aprobado (p : ProyectoDeLey) : Prop :=
  p.aprobadoEnConsejoDeMinistros = true ∧ p.exposicionDeMotivos = true ∧ p.antecedentes = true

instance (p : ProyectoDeLey) : Decidable p.Aprobado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 88] El Gobierno los somete al Congreso. -/
def ProyectoDeLey.SeSometeAlCongreso (p : ProyectoDeLey) : Prop := p.camara = .congreso

instance (p : ProyectoDeLey) : Decidable p.SeSometeAlCongreso :=
  inferInstanceAs (Decidable (_ = _))

/-- [CE 88] Proyecto de ley conforme: aprobado en Consejo de Ministros con sus documentos y sometido
al Congreso. -/
def ProyectoDeLey.Conforme (p : ProyectoDeLey) : Prop := p.Aprobado ∧ p.SeSometeAlCongreso

instance (p : ProyectoDeLey) : Decidable p.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 88] Proyecto conforme y sus tres defectos típicos. -/
example : ProyectoDeLey.Conforme ⟨true, true, true, .congreso⟩ := by decide
example : ¬ ProyectoDeLey.Conforme ⟨true, true, true, .senado⟩ := by decide
example : ¬ ProyectoDeLey.Conforme ⟨true, false, true, .congreso⟩ := by decide
example : ¬ ProyectoDeLey.Conforme ⟨false, true, true, .congreso⟩ := by decide

/-- [CE 88] Un proyecto de ley se somete al Congreso, no al Senado. -/
theorem los_proyectos_se_someten_al_congreso (p : ProyectoDeLey) (h : p.Conforme) :
    p.camara = .congreso := h.2

/-- [CE 88] Un proyecto de ley sin aprobación del Consejo de Ministros no es un proyecto del
Gobierno. -/
theorem sin_consejo_de_ministros_no_hay_proyecto (p : ProyectoDeLey)
    (h : p.aprobadoEnConsejoDeMinistros = false) : ¬ p.Conforme := by
  simp [ProyectoDeLey.Conforme, ProyectoDeLey.Aprobado, h]

/-! ## Art. 89. Tramitación de las proposiciones de ley -/

/-- [CE 89.1] Reglamento de una Cámara: la Constitución le remite la tramitación de las
proposiciones de ley. -/
structure Reglamento where
  /-- ¿Impide la prioridad debida a los proyectos de ley el ejercicio de la iniciativa legislativa
  del art. 87? -/
  laPrioridadImpideLaIniciativa : Bool := false
  deriving Repr, DecidableEq

/-- [CE 89.1] El Reglamento es conforme si la prioridad debida a los proyectos de ley no impide el
ejercicio de la iniciativa legislativa. Queda fuera el resto del contenido del Reglamento, al que la
Constitución remite.

Interpretación: la prioridad es un mandato de ordenación de los trabajos dirigido a los Reglamentos
cuyo contenido exigible es negativo: no puede cerrar el paso a las proposiciones. El modelo comprueba
solo ese límite y no el lado positivo, que hoy no regula ningún Reglamento.
Caso: un Reglamento que ordena los proyectos del Gobierno antes que las proposiciones es conforme;
uno que no admite proposiciones mientras queden proyectos pendientes, no.
Fuente: Sinopsis del art. 89 (https://constitucion.congreso.es/detalle-articulo?numero=89): «ambos
Reglamentos obvian la cuestión de la prioridad», el art. 105 RS fue suprimido en la reforma de 12 de
noviembre de 2025 y «esta prioridad no podría imponerse de tal modo que se evite finalmente el debate
de las proposiciones de ley»; Reglamento del Senado, arts. 108.6 y 188 (conflicto de atribuciones por
demora injustificada del Congreso).

Simplificación: los cinco sujetos del art. 87 se reducen a un solo `Bool`, así que el modelo no
distingue un Reglamento que cierra solo la iniciativa popular.
Caso: un Reglamento que admite proposiciones de diputados y senadores pero no la iniciativa popular
da `Conforme` verdadero, y no debería.
Fuente: CE 87.1, 87.2 y 87.3. -/
def Reglamento.Conforme (r : Reglamento) : Prop := r.laPrioridadImpideLaIniciativa = false

instance (r : Reglamento) : Decidable r.Conforme :=
  inferInstanceAs (Decidable (_ = false))

example : Reglamento.Conforme {} := by decide
example : ¬ Reglamento.Conforme { laPrioridadImpideLaIniciativa := true } := by decide

/-- [CE 89.1] Un Reglamento que, con la excusa de la prioridad de los proyectos de ley, cerrara la
vía de las proposiciones no sería conforme: el apartado lo prohíbe expresamente. -/
theorem la_prioridad_no_puede_cerrar_la_iniciativa (r : Reglamento)
    (h : r.laPrioridadImpideLaIniciativa = true) : ¬ r.Conforme := by
  simp [Reglamento.Conforme, h]

/-- [CE 89.2] Proposición de ley tramitada en las Cámaras. -/
structure ProposicionDeLey where
  /-- Cámara que la toma en consideración. -/
  consideradaPor : Camara
  /-- Cámara en la que se tramita en primer trámite tras la toma en consideración. -/
  tramitadaEn : Camara
  /-- ¿La somete el Congreso a una nueva toma en consideración? El art. 89.2 y el RC art. 125 la
  excluyen. -/
  nuevaTomaEnConsideracionEnElCongreso : Bool := false
  deriving Repr, DecidableEq

/-- [CE 89.2] Las proposiciones de ley que tome en consideración el Senado se remiten al Congreso
para su trámite en éste como tal proposición, sin nueva toma en consideración.

Interpretación: `tramitadaEn` es el primer trámite de la proposición, el que se abre tras la toma en
consideración, no el paso posterior por el Senado del art. 90; por eso la condición no se escribe
como implicación desde `consideradaPor`, que absolvería a cualquier proposición que no venga del
Senado aunque se tramitara en el Senado.
Caso: una proposición tomada en consideración por el Congreso y tramitada en el Senado no es
conforme; con la implicación lo era por ser falso el antecedente.
Fuente: CE 89.2; Reglamento del Congreso, art. 125 (fuentes/es/BOE-A-1982-5196.md): «serán tramitadas
por el Congreso como tales proposiciones de ley, excluido el trámite de toma en consideración»;
Reglamento del Senado, art. 108.5 (fuentes/es/BOE-A-1994-10830.md). -/
def ProposicionDeLey.SeRemiteAlCongreso (p : ProposicionDeLey) : Prop :=
  p.tramitadaEn = .congreso ∧ p.nuevaTomaEnConsideracionEnElCongreso = false

instance (p : ProposicionDeLey) : Decidable p.SeRemiteAlCongreso :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 89.2] Tomada en consideración por el Senado, va al Congreso sin nueva toma en consideración;
tramitarla en el Senado o repetir la toma en consideración no vale. -/
example : ProposicionDeLey.SeRemiteAlCongreso ⟨.senado, .congreso, false⟩ := by decide
example : ¬ ProposicionDeLey.SeRemiteAlCongreso ⟨.senado, .senado, false⟩ := by decide
example : ¬ ProposicionDeLey.SeRemiteAlCongreso ⟨.congreso, .senado, false⟩ := by decide
example : ¬ ProposicionDeLey.SeRemiteAlCongreso ⟨.senado, .congreso, true⟩ := by decide

/-- [CE 89.2] Toda proposición tomada en consideración se tramita en primer trámite en el Congreso. -/
theorem lo_que_toma_en_consideracion_el_senado_va_al_congreso (p : ProposicionDeLey)
    (h : p.SeRemiteAlCongreso) : p.tramitadaEn = .congreso := h.1

/-! ## Arts. 90 y 91. Paso por el Senado, sanción y publicación -/

/-- [CE 90.1] Pasos de la elaboración de una ley desde su aprobación por el Congreso. -/
inductive Paso where
  /-- [CE 90.1] Aprobación del proyecto por el Congreso de los Diputados. -/
  | aprobacionPorElCongreso
  /-- [CE 90.1] Su Presidente da inmediata cuenta al Presidente del Senado. -/
  | remisionAlSenado
  /-- [CE 90.1] El Senado lo somete a deliberación. -/
  | deliberacionDelSenado
  /-- [CE 91] Sanción del Rey. -/
  | sancionRegia
  deriving Repr, DecidableEq

/-- [CE 90.1] El orden que describe el apartado: aprobación por el Congreso, cuenta al Presidente del
Senado, deliberación del Senado; después, la sanción del art. 91. -/
def pasosDelProcedimiento : List Paso :=
  [.aprobacionPorElCongreso, .remisionAlSenado, .deliberacionDelSenado, .sancionRegia]

/-- Posición de cada paso en `pasosDelProcedimiento`: el número no significa nada por sí solo, solo
ordena la lista que describe el texto. -/
def Paso.orden : Paso → Nat
  | .aprobacionPorElCongreso => 1
  | .remisionAlSenado => 2
  | .deliberacionDelSenado => 3
  | .sancionRegia => 4

/-- [CE 90.1] Los números de `Paso.orden` son exactamente el orden de la lista del procedimiento. -/
theorem el_orden_es_el_del_procedimiento :
    pasosDelProcedimiento.map Paso.orden = [1, 2, 3, 4] := by decide

/-- `a` va antes que `b` en la elaboración de la ley. -/
def Precede (a b : Paso) : Prop := a.orden < b.orden

instance (a b : Paso) : Decidable (Precede a b) :=
  inferInstanceAs (Decidable (_ < _))

/-- [CE 90.1] El Senado delibera el texto ya aprobado por el Congreso, y antes de la sanción. -/
theorem el_senado_delibera_antes_de_la_sancion :
    Precede .aprobacionPorElCongreso .deliberacionDelSenado ∧
    Precede .deliberacionDelSenado .sancionRegia := by decide

/-- [CE 90.1] La sanción no precede a la deliberación del Senado. -/
theorem la_sancion_no_precede_al_senado : ¬ Precede .sancionRegia .deliberacionDelSenado := by
  decide

/-- [CE 90.2] Lo que el Senado acuerda sobre el texto recibido. -/
inductive AcuerdoDelSenado where
  /-- No adopta acuerdo. -/
  | nada
  /-- Opone su veto, mediante mensaje motivado. -/
  | veto
  /-- Introduce enmiendas al texto. -/
  | enmiendas
  deriving Repr, DecidableEq

/-- [CE 90.2] Sentido del pronunciamiento del Congreso sobre las enmiendas del Senado: las acepta o
las rechaza. Los dos desenlaces llevan el proyecto al Rey. -/
inductive ResultadoSobreEnmiendas where
  /-- El Congreso acepta las enmiendas. -/
  | aceptadas
  /-- El Congreso las rechaza. -/
  | rechazadas
  deriving Repr, DecidableEq

/-- Intervención del Senado sobre un proyecto ya aprobado por el Congreso ([CE 90.2]). -/
structure IntervencionSenado where
  /-- [CE 90.2] Días transcurridos desde la recepción del texto. -/
  dias : Nat
  /-- [CE 90.3] Proyecto declarado urgente por el Gobierno o por el Congreso. -/
  urgente : Bool := false
  /-- [CE 90.2] Acuerdo del Senado. -/
  acuerdo : AcuerdoDelSenado := .nada
  /-- [CE 90.2] Votación del veto en el Senado. -/
  votacionVeto : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- [CE 90.2] Votación del Congreso sobre el texto inicial. -/
  votacionCongreso : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- [CE 90.2] Días transcurridos desde la interposición del veto. -/
  diasDesdeElVeto : Nat := 0
  /-- [CE 90.2] Votación del Congreso sobre las enmiendas. -/
  votacionEnmiendas : Votacion := { miembros := 0, aFavor := 0, enContra := 0 }
  /-- [CE 90.2] Días transcurridos desde el acuerdo del Senado hasta que el Congreso se pronuncia sobre
  sus enmiendas; solo cuenta si el Senado enmendó el texto, igual que `diasDesdeElVeto` solo cuenta si
  hubo veto. -/
  diasDesdeLasEnmiendas : Nat := 0
  /-- [CE 90.2] Sentido del pronunciamiento: las aceptó o las rechazó. -/
  resultadoSobreEnmiendas : ResultadoSobreEnmiendas := .rechazadas
  deriving Repr, DecidableEq

/-- [CE 90.2] [CE 90.3] Plazo del Senado en días de cómputo reglamentario: `dosMeses` es la
conversión a días de los dos meses del art. 90.2, que no es un número fijo (RC art. 90.1: «de fecha a
fecha») y se cuenta solo sobre los días del período de sesiones, con prórroga al día hábil siguiente
si acaba en inhábil (RS arts. 106.2 y 134); el plazo urgente son los veinte días naturales del
art. 90.3, que el art. 134 RS refiere también al período ordinario de sesiones —con los días del
siguiente período si acaba fuera y prórroga al día hábil siguiente—, de modo que tampoco aquí son
veinte días corridos. `dias` es, por tanto, el
número de días que el Reglamento computa desde la recepción del texto, no el de días corridos.

Caso: un proyecto recibido el 15 de junio no agota sus dos meses el 15 de agosto contados por días
corridos: julio y agosto quedan fuera del período de sesiones y el plazo continúa en septiembre.
Fuente: RC arts. 90.1 y 90.2; RS arts. 106.2, 133 y 134; CE art. 73.1 (períodos de sesiones). -/
def IntervencionSenado.diasDePlazo (i : IntervencionSenado) (dosMeses : Nat) : Nat :=
  if i.urgente then 20 else dosMeses

/-- [CE 90.2] [CE 90.3] El Senado actúa dentro de su plazo, ya computados los días: dos meses desde
la recepción del texto, o veinte días naturales si el proyecto es urgente. -/
def IntervencionSenado.EnPlazo (i : IntervencionSenado) (dosMeses : Nat) : Prop :=
  i.dias ≤ i.diasDePlazo dosMeses

instance (i : IntervencionSenado) (dosMeses : Nat) : Decidable (i.EnPlazo dosMeses) := by
  unfold IntervencionSenado.EnPlazo IntervencionSenado.diasDePlazo
  infer_instance

/-- [CE 90.3] Con dos meses de 61 días, 61 días están en plazo y 62 no. -/
example : IntervencionSenado.EnPlazo { dias := 61 } 61 := by decide
example : ¬ IntervencionSenado.EnPlazo { dias := 62 } 61 := by decide

/-- [CE 90.3] Un proyecto urgente reduce el plazo a veinte días naturales. -/
example : IntervencionSenado.EnPlazo { dias := 20, urgente := true } 61 := by decide
example : ¬ IntervencionSenado.EnPlazo { dias := 21, urgente := true } 61 := by decide

/-- [CE 90.2] [CE 90.3] Vencimiento del plazo del Senado con fechas: dos meses contados de fecha a
fecha desde la recepción del texto (RC art. 90.1) o, si el proyecto es urgente, veinte días naturales
(el propio art. 90.3; RS arts. 133 y 134). Es el `Calendario` el que fija el día de vencimiento, de
modo que el módulo no convierte el mes en un número fijo de días.

Caso: del 1 de enero al 1 de marzo hay 59 días y del 1 de julio al 1 de septiembre, 62: dos meses no
son 61 días.
Fuente: RC art. 90.1 («los señalados por meses de fecha a fecha»); RS arts. 133 y 134. -/
def IntervencionSenado.EnPlazoEntre (i : IntervencionSenado) (cal : Calendario)
    (recepcion dia : Dia) : Prop :=
  if i.urgente then cal.DentroDeHabiles recepcion dia 20
  else cal.DentroDeMeses recepcion dia 2

instance (i : IntervencionSenado) (cal : Calendario) (recepcion dia : Dia) :
    Decidable (i.EnPlazoEntre cal recepcion dia) := by
  cases i with
  | mk _ urgente _ _ _ _ _ _ =>
    cases urgente <;> unfold IntervencionSenado.EnPlazoEntre <;> infer_instance

/-- [CE 90.3] Proyecto urgente recibido el día 100: veinte días naturales, el 120 está en plazo y el
121 no. -/
example : ({ dias := 0, urgente := true } : IntervencionSenado).EnPlazoEntre
    Calendario.naturales 100 120 := by decide
example : ¬ ({ dias := 0, urgente := true } : IntervencionSenado).EnPlazoEntre
    Calendario.naturales 100 121 := by decide
/-- [CE 90.2] Dos meses de fecha a fecha: el mismo plazo dura 59 días con un calendario de meses de
59 días y 62 con uno de 62. -/
example : ({ dias := 0 } : IntervencionSenado).EnPlazoEntre
    { Calendario.naturales with masMeses := fun d _ => d + 59 } 100 159 := by decide
example : ¬ ({ dias := 0 } : IntervencionSenado).EnPlazoEntre
    { Calendario.naturales with masMeses := fun d _ => d + 59 } 100 160 := by decide
example : ({ dias := 0 } : IntervencionSenado).EnPlazoEntre
    { Calendario.naturales with masMeses := fun d _ => d + 62 } 100 162 := by decide

/-- [CE 90.2] El veto del Senado exige mayoría absoluta. -/
def IntervencionSenado.HayVeto (i : IntervencionSenado) : Prop :=
  i.acuerdo = .veto ∧ Mayoria.absoluta.Alcanza i.votacionVeto

instance (i : IntervencionSenado) : Decidable i.HayVeto :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 90.2] El Congreso levanta el veto por mayoría absoluta o, transcurridos dos meses desde su
interposición, por mayoría simple. -/
def IntervencionSenado.VetoLevantado (i : IntervencionSenado) (dosMeses : Nat) : Prop :=
  Mayoria.absoluta.Alcanza i.votacionCongreso ∨
  (i.diasDesdeElVeto ≥ dosMeses ∧ Mayoria.simple.Alcanza i.votacionCongreso)

instance (i : IntervencionSenado) (dosMeses : Nat) : Decidable (i.VetoLevantado dosMeses) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [CE 90.2] Con enmiendas, el Congreso se pronuncia «aceptándolas o no por mayoría simple».
Aceptarlas exige más votos a favor que en contra; rechazarlas, en cambio, no exige mayoría de noes:
lo que no obtiene la mayoría simple no se incorpora al texto, de modo que un empate las deja
desechadas y no bloquea la ley. Lo que sí hace falta para que haya pronunciamiento es que se haya
votado algo: con cero votos a favor y cero en contra no hay decisión.

Caso: con 100 votos a favor y 100 en contra de las enmiendas, el Congreso las ha rechazado y el
proyecto va al Rey; con 0 votos a favor y 0 en contra no hay pronunciamiento y la ley no sale.
Fuente: RC art. 123 («quedarán incorporadas al texto del Congreso las que obtengan la mayoría simple
de los votos emitidos»: la que no la obtiene no se incorpora) y art. 88.1 (en caso de empate la
votación se repite y, si persiste, «se entenderá desechado el dictamen, artículo, enmienda, voto
particular o proposición de que se trate»); Sinopsis del art. 90
(https://constitucion.congreso.es/detalle-articulo?numero=90). -/
def IntervencionSenado.SePronunciaSobreEnmiendas (i : IntervencionSenado) : Prop :=
  match i.resultadoSobreEnmiendas with
  | .aceptadas => i.votacionEnmiendas.aFavor > i.votacionEnmiendas.enContra
  | .rechazadas =>
    i.votacionEnmiendas.enContra ≥ i.votacionEnmiendas.aFavor ∧
      0 < i.votacionEnmiendas.aFavor + i.votacionEnmiendas.enContra

instance (i : IntervencionSenado) : Decidable i.SePronunciaSobreEnmiendas := by
  cases i with
  | mk dias urgente acuerdo votacionVeto votacionCongreso diasDesdeElVeto votacionEnmiendas
       diasDesdeLasEnmiendas resultado =>
    cases resultado <;> unfold IntervencionSenado.SePronunciaSobreEnmiendas <;> infer_instance

/-- [CE 90.2] Día, contado desde la recepción del texto por el Senado, en que las Cortes dan por
aprobado el texto definitivo: el del acuerdo del Senado si no hubo veto ni enmiendas, el del
levantamiento del veto si lo hubo (`diasDesdeElVeto` después del acuerdo) y el del pronunciamiento del
Congreso sobre las enmiendas si las hubo (`diasDesdeLasEnmiendas` después del acuerdo). Es el día desde
el que el [CE 91] cuenta los quince días de la sanción.

Interpretación: con enmiendas, el último acto del procedimiento es el pronunciamiento del Congreso sobre
ellas y no el acuerdo del Senado, así que el plazo del art. 91 se cuenta desde aquel.
Caso: Senado que enmienda el día 40 y Congreso que se pronuncia quince días después: las Cortes aprueban
el día 55 y no el 40, y una sanción el día 70 son quince días, justo el plazo, y no treinta.
Fuente: Reglamento del Congreso, art. 123: «Las enmiendas propuestas por el Senado serán objeto de
debate y votación y quedarán incorporadas al texto del Congreso las que obtengan la mayoría simple de
los votos emitidos», que sitúa el pronunciamiento del Congreso después del acuerdo del Senado. -/
def IntervencionSenado.diaDeAprobacionPorLasCortes (i : IntervencionSenado) : Nat :=
  if i.acuerdo = .veto then i.dias + i.diasDesdeElVeto
  else if i.acuerdo = .enmiendas then i.dias + i.diasDesdeLasEnmiendas
  else i.dias

example : ({ dias := 40, acuerdo := .enmiendas, diasDesdeLasEnmiendas := 15 } : IntervencionSenado).diaDeAprobacionPorLasCortes = 55 := by decide
example : ({ dias := 40, acuerdo := .veto, diasDesdeElVeto := 61, diasDesdeLasEnmiendas := 15 } : IntervencionSenado).diaDeAprobacionPorLasCortes = 101 := by decide
example : ¬ ({ dias := 40, acuerdo := .enmiendas, diasDesdeLasEnmiendas := 15 } : IntervencionSenado).diaDeAprobacionPorLasCortes = 40 := by decide

/-- [CE 90.2] Con enmiendas, las Cortes aprueban el texto en el día del pronunciamiento del Congreso, y
ese día no precede al acuerdo del Senado: el plazo del art. 91 no puede contarse desde el acuerdo. -/
theorem con_enmiendas_se_aprueba_tras_el_pronunciamiento_del_congreso (i : IntervencionSenado)
    (h : i.acuerdo = .enmiendas) :
    i.diaDeAprobacionPorLasCortes = i.dias + i.diasDesdeLasEnmiendas ∧
      i.dias ≤ i.diaDeAprobacionPorLasCortes ∧
        (0 < i.diasDesdeLasEnmiendas → i.dias < i.diaDeAprobacionPorLasCortes) := by
  have e : i.diaDeAprobacionPorLasCortes = i.dias + i.diasDesdeLasEnmiendas := by
    simp [IntervencionSenado.diaDeAprobacionPorLasCortes, h]
  refine ⟨e, ?_, ?_⟩ <;> omega

/-- [CE 90.2] Con veto, el día de aprobación no depende de lo que tarde el Congreso en pronunciarse
sobre unas enmiendas que no hubo. -/
theorem con_veto_los_dias_de_las_enmiendas_no_cuentan (i : IntervencionSenado) (n : Nat)
    (h : i.acuerdo = .veto) :
    ({ i with diasDesdeLasEnmiendas := n } : IntervencionSenado).diaDeAprobacionPorLasCortes =
      i.diaDeAprobacionPorLasCortes := by
  simp [IntervencionSenado.diaDeAprobacionPorLasCortes, h]

/-- [CE 90.2] El proyecto supera el paso por el Senado, y puede someterse al Rey para sanción, si:
no habiendo acuerdo del Senado, ha vencido su plazo; habiendo veto, este no alcanzó la mayoría
absoluta o el Congreso lo levantó; habiendo enmiendas, el Congreso se pronunció sobre ellas
aceptándolas o rechazándolas. Mientras el Senado está en plazo y no hay pronunciamiento del
Congreso, el proyecto no puede ir al Rey.

El acuerdo que el Senado adopta fuera de plazo no impide la sanción: vencido el plazo sin veto ni
enmiendas, el texto se entiende definitivamente aprobado.

Caso: un veto aprobado el día 62 de un plazo de 61 no impide la sanción; el proyecto va al Rey como
si el Senado no hubiera acordado nada.
Fuente: RS art. 106.1 (la Cámara dispone de dos meses para oponer su veto o introducir enmiendas) y
RS art. 126 ter.4 (si en el plazo el Senado no realiza ninguna de esas actuaciones, el texto «se
entenderá definitivamente aprobado»); Sinopsis del art. 90
(https://constitucion.congreso.es/detalle-articulo?numero=90). -/
def IntervencionSenado.Supera (i : IntervencionSenado) (dosMeses : Nat) : Prop :=
  (i.acuerdo = .nada ∧ ¬ i.EnPlazo dosMeses) ∨
  (i.acuerdo = .veto ∧ ¬ i.EnPlazo dosMeses) ∨
  (i.acuerdo = .enmiendas ∧ ¬ i.EnPlazo dosMeses) ∨
  (i.acuerdo = .veto ∧ i.EnPlazo dosMeses ∧ (¬ i.HayVeto ∨ i.VetoLevantado dosMeses)) ∨
  (i.acuerdo = .enmiendas ∧ i.EnPlazo dosMeses ∧ i.SePronunciaSobreEnmiendas)

instance (i : IntervencionSenado) (dosMeses : Nat) : Decidable (i.Supera dosMeses) := by
  unfold IntervencionSenado.Supera
  infer_instance

/-- Un Senado de 265 miembros: el veto con 130 votos no alcanza la mayoría absoluta (133) y el
texto sigue su curso. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .veto,
      votacionVeto := { miembros := 265, aFavor := 130, enContra := 135 } } 61 := by decide

/-- Con veto por mayoría absoluta del Senado y sin mayoría absoluta del Congreso, el texto no puede
ir al Rey. -/
example : ¬ IntervencionSenado.Supera
    { dias := 30, acuerdo := .veto,
      votacionVeto := { miembros := 265, aFavor := 140, enContra := 125 }
      votacionCongreso := { miembros := 350, aFavor := 170, enContra := 180 } } 61 := by decide

/-- [CE 90.2] Pasados dos meses desde la interposición del veto, al Congreso le basta la mayoría
simple para levantarlo. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .veto,
      votacionVeto := { miembros := 265, aFavor := 140, enContra := 125 }
      votacionCongreso := { miembros := 350, aFavor := 176, enContra := 174 }
      diasDesdeElVeto := 61 } 61 := by decide

/-- [CE 90.2] Un proyecto recién recibido por el Senado, sin acuerdo todavía, no ha superado el paso:
el plazo del Senado sigue abierto. -/
example : ¬ IntervencionSenado.Supera { dias := 0 } 61 := by decide

/-- [CE 90.2] Vencidos los dos meses sin acuerdo del Senado, el proyecto sigue su curso. -/
example : IntervencionSenado.Supera { dias := 62 } 61 := by decide

/-- [CE 90.2] El Congreso rechaza las enmiendas del Senado con 200 votos en contra frente a 100 a
favor y el proyecto va al Rey: rechazarlas es pronunciarse sobre ellas, sin que haga falta una mayoría
de noes. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .enmiendas, resultadoSobreEnmiendas := .rechazadas
      votacionEnmiendas := { miembros := 350, aFavor := 100, enContra := 200 } } 61 := by decide

/-- [CE 90.2] Y si las acepta por mayoría simple, también. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .enmiendas, resultadoSobreEnmiendas := .aceptadas
      votacionEnmiendas := { miembros := 350, aFavor := 200, enContra := 100 } } 61 := by decide

/-- [CE 90.2] El empate no bloquea la ley: las enmiendas que no obtienen la mayoría simple no se
incorporan al texto, de modo que el Congreso las ha rechazado y el proyecto va al Rey. -/
example : IntervencionSenado.Supera
    { dias := 30, acuerdo := .enmiendas, resultadoSobreEnmiendas := .rechazadas
      votacionEnmiendas := { miembros := 350, aFavor := 100, enContra := 100 } } 61 := by decide

/-- [CE 90.2] Pero sin ningún voto sobre las enmiendas no hay pronunciamiento, y el proyecto no puede
ir al Rey: rechazar es una decisión y el silencio no lo es. -/
example : ¬ IntervencionSenado.Supera
    { dias := 30, acuerdo := .enmiendas, resultadoSobreEnmiendas := .rechazadas
      votacionEnmiendas := { miembros := 350, aFavor := 0, enContra := 0 } } 61 := by decide

/-- [CE 90.2] Un veto que no alcanza la mayoría absoluta del Senado no impide que el texto vaya al
Rey: no hay veto. -/
theorem veto_sin_mayoria_absoluta_no_impide_la_sancion (i : IntervencionSenado) (dosMeses : Nat)
    (hac : i.acuerdo = .veto) (hen : i.EnPlazo dosMeses)
    (h : ¬ Mayoria.absoluta.Alcanza i.votacionVeto) : i.Supera dosMeses := by
  simp [IntervencionSenado.Supera, IntervencionSenado.HayVeto, hac, hen, h]

/-- [CE 90.2] Si el Senado no adopta ningún acuerdo y su plazo sigue abierto, el proyecto no puede
ir al Rey: la Cámara todavía puede vetar o enmendar. -/
theorem con_el_plazo_abierto_no_hay_sancion (i : IntervencionSenado) (dosMeses : Nat)
    (hn : i.acuerdo = .nada) (hen : i.EnPlazo dosMeses) :
    ¬ i.Supera dosMeses := by
  simp [IntervencionSenado.Supera, hn, hen]

/-- [CE 90.2] Vencido el plazo sin acuerdo del Senado, el proyecto sigue su curso y puede ir al Rey. -/
theorem sin_acuerdo_y_vencido_el_plazo_sigue_su_curso (i : IntervencionSenado) (dosMeses : Nat)
    (hn : i.acuerdo = .nada) (h : ¬ i.EnPlazo dosMeses) : i.Supera dosMeses := by
  simp [IntervencionSenado.Supera, hn, h]

/-- [CE 90.2] El pronunciamiento del Congreso sobre las enmiendas lleva el proyecto al Rey tanto si
las acepta como si las rechaza, siempre que el Senado haya enmendado en plazo. -/
theorem aceptar_o_rechazar_las_enmiendas_lleva_al_rey (i : IntervencionSenado) (dosMeses : Nat)
    (ha : i.acuerdo = .enmiendas) (hen : i.EnPlazo dosMeses)
    (hp : i.SePronunciaSobreEnmiendas) : i.Supera dosMeses := by
  simp [IntervencionSenado.Supera, ha, hen, hp]

/-- [CE 90.2] Sin pronunciamiento del Congreso sobre las enmiendas el proyecto no va al Rey: aceptarlas
o rechazarlas es lo que el apartado exige, y el silencio no equivale a ninguna de las dos cosas. -/
theorem sin_pronunciamiento_sobre_las_enmiendas_no_hay_sancion (i : IntervencionSenado)
    (dosMeses : Nat) (ha : i.acuerdo = .enmiendas) (hen : i.EnPlazo dosMeses)
    (hp : ¬ i.SePronunciaSobreEnmiendas) : ¬ i.Supera dosMeses := by
  simp [IntervencionSenado.Supera, ha, hen, hp]

/-- [CE 90.2] Con el Senado fuera de plazo, el acuerdo que adopte —veto o enmiendas— no impide la
sanción: el texto se entiende definitivamente aprobado. -/
theorem el_acuerdo_extemporaneo_no_impide_la_sancion (i : IntervencionSenado) (dosMeses : Nat)
    (hext : ¬ i.EnPlazo dosMeses) (ha : i.acuerdo = .veto ∨ i.acuerdo = .enmiendas) :
    i.Supera dosMeses := by
  rcases ha with ha | ha <;> simp [IntervencionSenado.Supera, ha, hext]

/-- [CE 90.2] Antes de que pasen dos meses desde la interposición del veto, el Congreso no puede
levantarlo por mayoría simple. -/
theorem antes_de_dos_meses_no_basta_la_mayoria_simple (i : IntervencionSenado) (dosMeses : Nat)
    (h : i.diasDesdeElVeto < dosMeses)
    (hc : ¬ Mayoria.absoluta.Alcanza i.votacionCongreso) : ¬ i.VetoLevantado dosMeses := by
  intro hv
  rcases hv with hv | hv
  · exact hc hv
  · obtain ⟨hd, -⟩ := hv
    omega

/-- [CE 90.2] Un veto con mayoría absoluta del Senado que el Congreso no levanta impide la sanción
del texto: aquí el Senado está en plazo. -/
theorem veto_absoluto_sin_levantamiento_impide_la_sancion (i : IntervencionSenado)
    (dosMeses : Nat) (hen : i.EnPlazo dosMeses) (hac : i.acuerdo = .veto)
    (hv : Mayoria.absoluta.Alcanza i.votacionVeto)
    (hnl : ¬ i.VetoLevantado dosMeses) : ¬ i.Supera dosMeses := by
  simp [IntervencionSenado.Supera, IntervencionSenado.HayVeto, hac, hen, hv, hnl]

/-- [CE 91] Sanción real de las leyes aprobadas por las Cortes Generales. -/
structure Sancion where
  /-- Días transcurridos desde que el texto aprobado por las Cortes llega al Rey. -/
  dias : Nat
  /-- El Rey sanciona la ley. -/
  sancionada : Bool
  /-- La promulga. -/
  promulgada : Bool
  /-- Ordena su inmediata publicación. -/
  ordenaPublicacion : Bool
  deriving Repr, DecidableEq

/-- [CE 91] La sanción ha de producirse en el plazo de quince días.

Interpretación: los quince días corren desde que el Rey recibe el texto aprobado por las Cortes, no
desde la aprobación parlamentaria. La sanción es un acto debido sobre el texto que se le remite, y el
plazo se cuenta desde que lo tiene; el modelo no distingue la remisión de la recepción ni la aprobación
de la remisión, así que `dias` se cuenta desde el momento en que el texto queda a disposición del Rey.
Caso: una ley aprobada el día 1 y remitida al Rey el día 5: el modelo cuenta los quince días desde el
día 1 y tiene por tardía la sanción del día 20, aunque desde la recepción hayan sido quince.
Fuente: Sinopsis del art. 91 (https://constitucion.congreso.es/detalle-articulo?numero=91), que sitúa
el comienzo del plazo en la recepción del texto por el Rey; CE art. 91. -/
def Sancion.EnPlazo (s : Sancion) : Prop := s.dias ≤ 15

instance (s : Sancion) : Decidable s.EnPlazo :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [CE 91] Sanción hecha: el Rey sanciona la ley, la promulga y ordena su publicación. Es lo que el
art. 91 pide del Rey, con independencia del momento en que ocurra. -/
def Sancion.Hecha (s : Sancion) : Prop :=
  s.sancionada = true ∧ s.promulgada = true ∧ s.ordenaPublicacion = true

instance (s : Sancion) : Decidable s.Hecha :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 91] Sanción completa: hecha y dentro del plazo de los quince días. -/
def Sancion.Valida (s : Sancion) : Prop := s.Hecha ∧ s.EnPlazo

instance (s : Sancion) : Decidable s.Valida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : Sancion.Valida ⟨15, true, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨16, true, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨15, false, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨15, true, true, false⟩ := by decide

/-- [CE 91] Pasados los quince días, la sanción no cumple el plazo del art. 91: `Valida` es falso aunque
la sanción esté hecha. -/
theorem la_sancion_es_en_quince_dias (s : Sancion) (h : 15 < s.dias) : ¬ s.Valida := by
  intro hs
  simp only [Sancion.Valida, Sancion.EnPlazo] at hs
  omega

/-- [CE 91] La sanción tardía sigue siendo sanción: el día 20 con sanción, promulgación y orden de
publicación hay sanción hecha, aunque no sea la del plazo. -/
example : Sancion.Hecha ⟨20, true, true, true⟩ := by decide
example : ¬ Sancion.Valida ⟨20, true, true, true⟩ := by decide

/-- [CE 90.2] [CE 91] Una ley queda publicada si superó el paso por el Senado y el Rey la sancionó,
la promulgó y ordenó su publicación. El plazo de los quince días no entra aquí: es un mandato dirigido
al Rey y no una condición de validez de la ley, de modo que la sanción tardía sigue produciendo ley. -/
def LeyPublicada (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat) : Prop :=
  i.Supera dosMeses ∧ s.Hecha

instance (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat) :
    Decidable (LeyPublicada i s dosMeses) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 90.2] [CE 91] Sin sanción hecha no hay ley publicada. -/
theorem sin_sancion_no_hay_ley (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat)
    (h : ¬ s.Hecha) : ¬ LeyPublicada i s dosMeses := fun hl => h hl.2

/-- [CE 91] La sanción fuera de plazo no impide que la ley quede publicada: el plazo del art. 91 es
ordenador y la tardanza no deshace la sanción. -/
theorem la_sancion_tardia_no_impide_la_ley (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat)
    (hi : i.Supera dosMeses) (hh : s.Hecha) (h : 15 < s.dias) :
    LeyPublicada i s dosMeses ∧ ¬ s.Valida :=
  ⟨⟨hi, hh⟩, la_sancion_es_en_quince_dias s h⟩

/-- [CE 90.2] [CE 91] Y sin superar el Senado, tampoco: el proyecto no se somete al Rey para
sanción. -/
theorem sin_superar_el_senado_no_hay_sancion (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat)
    (h : ¬ i.Supera dosMeses) : ¬ LeyPublicada i s dosMeses := fun hl => h hl.1

/-- [CE 90.2] [CE 91] Un proyecto que el Senado todavía puede vetar o enmendar no llega al Rey: la
sanción no suple el paso por el Senado. -/
theorem la_sancion_no_suple_el_senado (i : IntervencionSenado) (s : Sancion) (dosMeses : Nat)
    (hn : i.acuerdo = .nada) (hen : i.EnPlazo dosMeses) :
    ¬ LeyPublicada i s dosMeses :=
  sin_superar_el_senado_no_hay_sancion i s dosMeses
    (con_el_plazo_abierto_no_hay_sancion i dosMeses hn hen)

/-! ## Art. 92. El referéndum consultivo -/

/-- [CE 92.2] Convocatoria de un referéndum consultivo. -/
structure ConvocatoriaReferendum where
  /-- [CE 92.1] La decisión política es de especial trascendencia. -/
  especialTrascendencia : Bool
  /-- [CE 92.2] Propuesta del Presidente del Gobierno. -/
  propuestaDelPresidente : Bool
  /-- [CE 92.2] Autorización previa del Congreso de los Diputados. La mayoría absoluta no la fija
  este apartado —solo pide la autorización previa—, sino la LO 2/1980, art. 6. -/
  autorizacionDelCongreso : Votacion
  /-- [CE 92.2] Convocatoria por el Rey. -/
  convocadoPorElRey : Bool
  /-- [CE 92.2] Día en que el Congreso autoriza. -/
  diaAutorizacion : Dia := 0
  /-- [CE 92.2] Día en que el Presidente propone el decreto al Rey. -/
  diaPropuesta : Dia := 0
  /-- [CE 92.2] Día de la convocatoria por el Rey. -/
  diaConvocatoria : Dia := 0
  deriving Repr, DecidableEq

/-- [CE 92.2] La convocatoria exige propuesta del Presidente del Gobierno, autorización previa del
Congreso por mayoría absoluta y convocatoria por el Rey; además, la autorización ha de ser anterior a
la propuesta y ésta a la convocatoria.
Interpretación: la mayoría absoluta no la pone el art. 92.2, que solo pide la «previa autorización»
del Congreso; la añade la LO 2/1980, art. 6, que la quiere «por mayoría absoluta, a solicitud del
Presidente del Gobierno», y por eso se cuenta sobre los miembros de derecho (`Mayoria.absoluta`) y no
sobre los presentes.
Caso: si el Presidente propone el decreto el día 1 y el Congreso autoriza el día 5, la convocatoria no
es conforme: la autorización había de ser previa. Y con 150 votos a favor, 140 en contra y 60
abstenciones sobre 350 no hay autorización, aunque los síes superen a los noes: hacen falta 176.
Fuente: CE art. 92.2 («previamente autorizada por el Congreso de los Diputados»); RC art. 161.1
(requiere la previa autorización del Congreso la propuesta de Decreto que eleve el Presidente al
Rey); LO 2/1980, art. 6 («requerirá la previa autorización del Congreso de los Diputados por mayoría
absoluta, a solicitud del Presidente del Gobierno»); Sinopsis del art. 92
(https://constitucion.congreso.es/detalle-articulo?numero=92). -/
def ConvocatoriaReferendum.Conforme (c : ConvocatoriaReferendum) : Prop :=
  c.propuestaDelPresidente = true ∧ Mayoria.absoluta.Alcanza c.autorizacionDelCongreso ∧
    c.convocadoPorElRey = true ∧
    c.diaAutorizacion ≤ c.diaPropuesta ∧ c.diaPropuesta ≤ c.diaConvocatoria

instance (c : ConvocatoriaReferendum) : Decidable c.Conforme :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

/-- [CE 92.1] Además ha de versar sobre una decisión política de especial trascendencia. Queda fuera
qué sea «especial trascendencia»: se recibe como dato. -/
def ConvocatoriaReferendum.Procede (c : ConvocatoriaReferendum) : Prop :=
  c.especialTrascendencia = true ∧ c.Conforme

instance (c : ConvocatoriaReferendum) : Decidable c.Procede :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 92.2] Convocatoria en orden: autorización del Congreso el día 1 con 176 votos a favor de
350, propuesta del Presidente el día 2 y convocatoria del Rey el día 3. -/
example : ConvocatoriaReferendum.Procede
    { especialTrascendencia := true, propuestaDelPresidente := true
      autorizacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 170 }
      convocadoPorElRey := true, diaAutorizacion := 1, diaPropuesta := 2
      diaConvocatoria := 3 } := by decide
/-- [CE 92.2] Sin mayoría absoluta del Congreso no hay autorización: 150 votos a favor, 140 en contra
y 60 abstenciones no bastan, aunque haya más síes que noes. -/
example : ¬ ConvocatoriaReferendum.Procede
    { especialTrascendencia := true, propuestaDelPresidente := true
      autorizacionDelCongreso :=
        { miembros := 350, aFavor := 150, enContra := 140, abstenciones := 60 }
      convocadoPorElRey := true, diaAutorizacion := 1, diaPropuesta := 2
      diaConvocatoria := 3 } := by decide
/-- [CE 92.2] El orden de los actos importa: propuesta el día 1 y autorización el día 5 no vale. -/
example : ¬ ConvocatoriaReferendum.Procede
    { especialTrascendencia := true, propuestaDelPresidente := true
      autorizacionDelCongreso := { miembros := 350, aFavor := 300, enContra := 20 }
      convocadoPorElRey := true, diaAutorizacion := 5, diaPropuesta := 1
      diaConvocatoria := 6 } := by decide
example : ¬ ConvocatoriaReferendum.Procede
    { especialTrascendencia := false, propuestaDelPresidente := true
      autorizacionDelCongreso := { miembros := 350, aFavor := 300, enContra := 20 }
      convocadoPorElRey := true } := by decide

/-- [CE 92.2] Sin la mayoría absoluta del Congreso no hay convocatoria, aunque el Rey la convoque y
el Presidente del Gobierno la proponga. -/
theorem sin_autorizacion_del_congreso_no_hay_referendum (c : ConvocatoriaReferendum)
    (h : ¬ Mayoria.absoluta.Alcanza c.autorizacionDelCongreso) : ¬ c.Procede := by
  simp [ConvocatoriaReferendum.Procede, ConvocatoriaReferendum.Conforme, h]

/-- [CE 92.2] La convocatoria es del Rey: no la convoca el Gobierno por sí solo. -/
theorem el_referendum_lo_convoca_el_rey (c : ConvocatoriaReferendum)
    (h : c.convocadoPorElRey = false) : ¬ c.Procede := by
  simp [ConvocatoriaReferendum.Procede, ConvocatoriaReferendum.Conforme, h]

/-- [CE 92.3] Las condiciones y el procedimiento de las modalidades de referéndum se regulan por ley
orgánica. -/
def RegulacionDelReferendumConforme (t : TipoNorma) : Prop := t = .leyOrganica

instance (t : TipoNorma) : Decidable (RegulacionDelReferendumConforme t) :=
  inferInstanceAs (Decidable (_ = _))

example : RegulacionDelReferendumConforme .leyOrganica := by decide
example : ¬ RegulacionDelReferendumConforme .leyOrdinaria := by decide

/-- [CE 92.3] Una ley ordinaria no regula las modalidades de referéndum. -/
theorem el_referendum_se_regula_por_ley_organica (t : TipoNorma)
    (h : RegulacionDelReferendumConforme t) : t = .leyOrganica := h

/-! ## Propuestas para el núcleo

Atendidas:
* `MateriaOrganica`, `Materia`, `Materia.esOrganica` y `Materia.ReservadaALeyOrganica` (arts. 81.1 y
  87.3) viven en `Nucleo/Fuentes.lean`.
* `AfectaTitulo` (arts. 86.1 y 94.1.c) vive en `Nucleo/Fuentes.lean`.
* La regla de la iniciativa del art. 87 se enlaza con la del art. 166 por el teorema
  `la_iniciativa_de_reforma_cabe_en_el_art87`, que usa `TituloX.PuedeIniciar`.

Pendientes:
* `VehiculoDeLaDelegacion` (art. 82.2): `TipoNorma` debería tener un constructor de ley de bases. Se
  deja aquí porque añadirlo cambia todas las coincidencias exhaustivas sobre `TipoNorma` de los demás
  módulos.
* `VotacionLeyOrganica` y la mayoría absoluta del art. 81.2 podrían vivir junto al quórum del núcleo,
  pero la votación final sobre el conjunto es del precepto y ningún otro título la repite.
* Los plazos de treinta días, dos meses y quince días (arts. 86.2, 90.2, 90.3 y 91) siguen como
  parámetros locales del módulo.
-/
end LeyEspanola.CE.TituloIII.Leyes
