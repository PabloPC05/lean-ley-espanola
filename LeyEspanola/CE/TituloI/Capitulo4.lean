import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloIX

/-!
# Título I. Capítulo cuarto. Garantías de las libertades y derechos fundamentales (arts. 53-54)

Se formaliza:
* qué preceptos del Título I vinculan a los poderes públicos ([CE 53.1]);
* la reserva de ley y el respeto al contenido esencial de los derechos del Capítulo segundo
  ([CE 53.1]);
* la tutela de esos derechos por el recurso de inconstitucionalidad del art. 161.1.a ([CE 53.1]);
* qué preceptos tienen procedimiento preferente y sumario y cuáles recurso de amparo ([CE 53.2]);
* cuándo puede alegarse un principio rector ante la jurisdicción ordinaria ([CE 53.3]);
* la institución del Defensor del Pueblo y el ámbito de su defensa ([CE 54]).

Simplificaciones:
* El art. 53.1 remite al art. 161.1.a, que se formaliza con el Título IX y cuyo módulo se importa:
  aquí solo se registra a qué preceptos alcanza ese enjuiciamiento y con qué objeto, no la
  legitimación ni el procedimiento. El objeto lo fija la LOTC (art. 27.2) y lo recoge
  `TituloIX.ObjetoDelRecursoDeInconstitucionalidad`, de modo que `TuteladoPorRecurso` exige además
  que la norma sea impugnable por esa vía.
  Caso: una ley que lesiona un derecho del Capítulo segundo se enjuicia por recurso de
  inconstitucionalidad; un reglamento que lo restringe, no: se impugna ante la jurisdicción
  contencioso-administrativa.
  Fuente: texto del art. 53.1, que se remite expresamente al art. 161.1.a; LOTC, art. 27.2
  (fuentes/es/BOE-A-1979-23709.md); STC 148/2021, de 14 de julio, FJ 2, que declara inadmisible el
  recurso contra la Orden SND/298/2020 por ser una disposición de carácter reglamentario.
* El art. 54 se formaliza con los datos que el precepto nombra —norma reguladora, designación por las
  Cortes, condición de alto comisionado, supervisión de la Administración y deber de dar cuenta—; son
  datos del caso, no órganos del modelo, y `Defensor.Conforme` comprueba su conjunción.
  Caso: un Defensor designado por el Gobierno, aunque lo regule una ley orgánica, no es conforme con
  el art. 54.
  Fuente: Sinopsis del art. 54 (https://constitucion.congreso.es/detalle-articulo?numero=54), que
  describe la institución como encargada de supervisar la actuación administrativa y obligada a dar
  cuenta a las Cortes mediante informe anual.
* El art. 53.2 deja a la ley el procedimiento preferente y sumario y el recurso de amparo: se
  formaliza a qué preceptos alcanzan y con qué requisitos de admisión, no cómo se tramitan. El «en su
  caso» del precepto —que el amparo exige agotar la vía judicial previa— lo concreta la ley que lo
  regula, y se modela tal como ella lo fija: `RecursoDeAmparo.origen` separa el acto parlamentario,
  el del ejecutivo y la resolución judicial, porque la LOTC ata el agotamiento de la vía judicial a
  los dos últimos (arts. 43.1 y 44.1.a) y da tres meses, desde la firmeza y sin vía judicial previa,
  para el primero (art. 42); los plazos llegan como parámetro, porque los pone la ley (veinte días
  para el amparo contra actos del ejecutivo, art. 43.2, y treinta para el dirigido contra
  resoluciones judiciales, art. 44.2). `RecursoDeAmparo.especialTrascendencia` recoge el requisito de
  que la demanda justifique la especial trascendencia constitucional del recurso (arts. 49.1 y
  50.1.b).
  Caso: un ciudadano a quien se deniega una manifestación acude directamente al Tribunal
  Constitucional sin haber recurrido antes ante los tribunales: el amparo no es admisible. Un
  diputado que impugna el acuerdo de la Mesa del Congreso que le deniega un recurso sí puede acudir
  sin vía judicial previa, dentro de los tres meses del art. 42.
  Fuente: LOTC, arts. 42, 43.1, 43.2, 44.1.a, 44.2, 49.1 y 50.1.b
  (fuentes/es/BOE-A-1979-23709.md); STC 201/2014, FJ 2, sobre el requisito de la especial
  trascendencia constitucional de la demanda; Sinopsis del art. 53
  (https://constitucion.congreso.es/detalle-articulo?numero=53), que describe el amparo como recurso
  complementario que requiere el agotamiento de la vía judicial previa.
* El art. 54 no fija la mayoría con la que las Cortes designan al Defensor del Pueblo: la fijan los
  arts. 2.4 y 2.5 de la ley orgánica que lo desarrolla, y el modelo las recibe como parámetros
  (`mayoriaDeDesignacion`, tres quintos de cada Cámara en la primera votación; y
  `mayoriaDeSegundaVuelta`, mayoría absoluta del Senado cuando la primera no prospera).
  Caso: con 210 diputados y 133 senadores de 265 no queda designado en la primera votación y sí en la
  segunda; con 190 diputados no queda designado en ninguna.
  Fuente: LO 3/1981, del Defensor del Pueblo, arts. 2.4 y 2.5 (fuentes/es/BOE-A-1981-10325.md): la
  primera votación exige «una votación favorable de las tres quintas partes de los miembros del
  Congreso» ratificada «por esta misma mayoría del Senado», y, «caso de no alcanzarse las mencionadas
  mayorías», «una vez conseguida la mayoría de los tres quintos en el Congreso, la designación quedará
  realizada al alcanzarse la mayoría absoluta del Senado»; la Sinopsis del art. 54
  (https://constitucion.congreso.es/detalle-articulo?numero=54) resume solo la primera votación.

Interpretaciones:
* «Sólo por ley» (art. 53.1) lo satisface cualquier norma con rango de ley: la orgánica y la ordinaria
  del Estado —lo que `Nucleo/Fuentes.lean` llama `EsLeyEstatal`—, el decreto legislativo, la ley
  autonómica en su ámbito competencial y el decreto-ley, y este último solo en aspectos parciales. La
  ley orgánica que la Sección 1.ª exige además la pone el art. 81.1, y la comprueba `CE/Integracion.lean`.
  Interpretación: el texto dice «sólo por ley» sin decir qué normas cuentan, y no excluye de la reserva
  ni al decreto legislativo ni a la ley autonómica: el art. 82.1 llama «normas con rango de ley» a lo
  que produce la delegación, y el art. 161.1.a enjuicia por la vía de la ley las «disposiciones
  normativas con fuerza de ley», de las Comunidades Autónomas incluidas ([CE 153.a]). El art. 149.1.1
  no recorta esta reserva: reserva al Estado las condiciones básicas que garanticen la igualdad en el
  ejercicio de los derechos, que no es el régimen general de cada derecho, y lo que de esa competencia
  se siga lo decide el Título VIII, no el art. 53.1. El único límite que el texto pone es el del
  decreto-ley: el art. 86.1 le veda los derechos del Título I, y el Tribunal Constitucional solo lo
  admite respecto de ellos cuando regula aspectos parciales y concretos, sin tocar el régimen general
  ni sentar sus líneas esenciales (STC 111/1983); por eso `aspectoParcial` solo se exige al decreto-ley.
  Caso: el texto refundido de la Ley del Suelo (RDLeg 7/2015), decreto legislativo, regula válidamente la
  propiedad del art. 33, y una ley autonómica que ordena el ejercicio de un derecho en su territorio,
  también; un decreto-ley que cambia el procedimiento de un recurso para un supuesto concreto regula
  válidamente —aspecto parcial—, y otro que reordena con carácter general el derecho a la tutela
  judicial efectiva no.
  Fuente: Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que
  remite al art. 86.1 para el decreto-ley y exige ley orgánica para el desarrollo de los derechos
  fundamentales; CE 53.1, 81.1, 82.1, 86.1, 153.a y 161.1.a; STC 111/1983, de 2 de diciembre, FJ 8
  (https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826).
* El art. 53.2 atribuye el procedimiento preferente y sumario al art. 14 y a la Sección 1.ª del
  Capítulo segundo. «Este último recurso» se lee como el recurso de amparo solo: la objeción de
  conciencia del art. 30.2 tiene amparo pero no el procedimiento preferente y sumario.
  Caso: un objetor de conciencia puede acudir al amparo, pero no tiene el procedimiento preferente y
  sumario del art. 53.2.
  Fuente: LOTC, art. 41.1 (fuentes/es/BOE-A-1979-23709.md), que extiende el amparo a los arts. 14 a
  29 y a la objeción de conciencia del art. 30, y Sinopsis del art. 53
  (https://constitucion.congreso.es/detalle-articulo?numero=53).
-/

namespace LeyEspanola.CE.TituloI.Capitulo4

open LeyEspanola

/-! ## Dónde está cada precepto

El art. 53 no enumera artículos: remite a partes del Título I, que se localizan con
`Estructura.ubicacion`, `Articulo.enCapitulo` y `Articulo.enSeccion`. -/

/-- El precepto está en el Capítulo primero del Título I (arts. 10 a 13). -/
def enCapituloPrimero (p : Precepto) : Bool := p.articulo.enCapitulo .i 1

/-- El precepto está en el Capítulo segundo del Título I (arts. 14 a 38). -/
def enCapituloSegundo (p : Precepto) : Bool := p.articulo.enCapitulo .i 2

/-- El precepto está en el Capítulo tercero del Título I (arts. 39 a 52). -/
def enCapituloTercero (p : Precepto) : Bool := p.articulo.enCapitulo .i 3

/-- El precepto está en la Sección 1.ª del Capítulo segundo (arts. 15 a 29). -/
def enSeccionPrimera (p : Precepto) : Bool := p.articulo.enSeccion .i 2 1

/-! ## Vinculación de los poderes públicos (art. 53.1) -/

/-- [CE 53.1] Los derechos y libertades del Capítulo segundo vinculan a todos los poderes públicos.
El art. 14 (igualdad) está en el Capítulo segundo aunque fuera de la Sección 1.ª, y vincula igual. -/
def Vincula (p : Precepto) : Prop := enCapituloSegundo p = true

instance (p : Precepto) : Decidable (Vincula p) := inferInstanceAs (Decidable (_ = true))

/-- El Capítulo segundo entero (arts. 14 a 38) vincula a los poderes públicos. -/
theorem capitulo2_vincula :
    ((List.range 25).flatMap (fun i => preceptosDe (i + 14))).all
      (fun p => decide (Vincula p)) = true := by
  decide

/-- Los principios rectores (Capítulo tercero) no vinculan en el sentido del art. 53.1: el art. 53.3
dice solo que informan la legislación, la práctica judicial y la actuación de los poderes
públicos. -/
theorem capitulo3_no_vincula :
    ((List.range 14).flatMap (fun i => preceptosDe (i + 39))).all
      (fun p => decide (¬ Vincula p)) = true := by
  decide

/-! ## Reserva de ley y contenido esencial (art. 53.1) -/

/-- Una regulación del ejercicio de un derecho del Capítulo segundo. -/
structure Regulacion where
  /-- Norma que la establece. -/
  norma : TipoNorma
  /-- ¿Respeta el contenido esencial del derecho? -/
  contenidoEsencial : Bool
  /-- ¿Regula el régimen general del derecho, o solo un aspecto parcial y concreto de su ejercicio?
  Solo se mira para el decreto-ley ([CE 86.1]). -/
  aspectoParcial : Bool := false
  deriving Repr, DecidableEq

/-- [CE 53.1] El ejercicio de los derechos y libertades del Capítulo segundo solo puede regularse
por ley, que en todo caso deberá respetar su contenido esencial.

Interpretación: la reserva la cumple cualquier norma con rango de ley —la orgánica y la ordinaria del
Estado, el decreto legislativo y la ley autonómica en su ámbito competencial— sin más condición que
el contenido esencial; solo el decreto-ley queda limitado a un aspecto parcial. El art. 53.1 no dice
«ley estatal» ni distingue la ley de las Cortes de la ley de la Asamblea: la Constitución dota a las
disposiciones normativas autonómicas de fuerza de ley ([CE 153.a], [CE 161.1.a]) y llama «normas con
rango de ley» a las que produce la delegación del art. 82.1. El art. 149.1.1 no es un límite de esta
reserva: reserva al Estado las condiciones básicas que garanticen la igualdad en el ejercicio de los
derechos, que no se confunden con el régimen general del derecho, y lo que de esa competencia se
siga lo resuelve el Título VIII, que este modelo no formaliza. Queda el decreto-ley, al que el art.
86.1 veda los derechos del Título I y que el Tribunal Constitucional solo admite para aspectos
parciales y concretos, sin regular el régimen general ni las líneas esenciales del derecho (STC
111/1983); por eso `aspectoParcial` no se exige más que ahí. La ley orgánica que la Sección 1.ª
requiere además la pone el art. 81.1, y la comprueba `CE/Integracion.lean`. Un reglamento no la
cumple nunca: la reserva es de materia.
Caso: el texto refundido de la Ley del Suelo (RDLeg 7/2015), que regula la propiedad del art. 33, es
una regulación válida; una ley autonómica que ordena el ejercicio del derecho de reunión en su
territorio, también; un decreto-ley que fija el importe de una indemnización concreta, también, y otro
que reordena el conjunto del derecho a la tutela judicial efectiva, no.
Fuente: Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53); CE 53.1,
81.1, 82.1, 86.1, 149.1.1, 153.a y 161.1.a; STC 111/1983, de 2 de diciembre, FJ 8
(https://www.boe.es/buscar/doc.php?id=BOE-T-1983-32826); `Nucleo/Fuentes.lean` (`EsLeyEstatal`). -/
def Regulacion.Valida (r : Regulacion) : Prop :=
  r.contenidoEsencial = true ∧
    (EsLeyEstatal r.norma ∨
      (r.norma.satisfaceReservaDeLey = true ∧ (r.norma ≠ .decretoLey ∨ r.aspectoParcial = true)))

instance (r : Regulacion) : Decidable r.Valida := by
  unfold Regulacion.Valida
  infer_instance

/-- Una ley orgánica que respeta el contenido esencial regula válidamente el ejercicio. -/
example : ({ norma := .leyOrganica, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- Y una ley ordinaria del Estado también: el art. 53.1 no pide más que la ley y el contenido
esencial. -/
example : ({ norma := .leyOrdinaria, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- Un reglamento no puede regular el ejercicio de esos derechos, aunque no restrinja nada: la
reserva de ley del art. 53.1 es de materia y no admite desarrollo reglamentario «en defecto» de
ley. -/
example : ¬ ({ norma := .reglamento, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- Una ley que vacía el contenido esencial del derecho tampoco vale. -/
example : ¬ ({ norma := .leyOrdinaria, contenidoEsencial := false } : Regulacion).Valida := by decide

/-- [CE 53.1] Una ley autonómica que respeta el contenido esencial regula válidamente el ejercicio: la
reserva del art. 53.1 es de norma con rango de ley, no de ley estatal. -/
example : ({ norma := .leyAutonomica, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- [CE 53.1] [CE 82.1] Y un decreto legislativo también: la delegación del art. 82 produce normas con
rango de ley. Caso: el texto refundido de la Ley del Suelo (RDLeg 7/2015), que regula la propiedad del
art. 33. -/
example : ({ norma := .decretoLegislativo, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- Una ley autonómica que vacía el contenido esencial del derecho no vale, aunque tenga rango de
ley. -/
example : ¬ ({ norma := .leyAutonomica, contenidoEsencial := false } : Regulacion).Valida := by decide

/-- [CE 53.1] [CE 86.1] Un decreto-ley que regula el régimen general del derecho —`aspectoParcial` a
`false`— no se salva por respetar el contenido esencial. Es el caso del informe adversarial. -/
example : ¬ ({ norma := .decretoLey, contenidoEsencial := true, aspectoParcial := false } :
    Regulacion).Valida := by decide
/-- [CE 53.1] [CE 86.1] Con un aspecto parcial y concreto, el decreto-ley sí regula el ejercicio: es
lo que la STC 111/1983 admite para los derechos del Título I. -/
example : ({ norma := .decretoLey, contenidoEsencial := true, aspectoParcial := true } :
    Regulacion).Valida := by decide

/-- Toda ley estatal tiene rango de ley: son la orgánica y la ordinaria ([CE 81.1]). -/
theorem esLeyEstatal_imp_rango {t : TipoNorma} (h : EsLeyEstatal t) : t.rangoDeLey = true := by
  cases t <;> simp_all [EsLeyEstatal, TipoNorma.rangoDeLey]

/-- El decreto de declaración del estado de alarma tiene rango de ley a efectos de control, pero no
cumple la reserva del art. 53.1 ni para un aspecto parcial (`TipoNorma.satisfaceReservaDeLey`). -/
example : ¬ (⟨.decretoDeEstadoExcepcional, true, true⟩ : Regulacion).Valida := by decide

/-- Sin rango de ley no hay regulación válida del ejercicio, sea cual sea el contenido. -/
theorem sin_rango_de_ley_no_hay_regulacion (r : Regulacion) (h : r.norma.rangoDeLey = false) :
    ¬ r.Valida := by
  rintro ⟨-, hs | ⟨hr, -⟩⟩
  · exact Bool.noConfusion (h ▸ esLeyEstatal_imp_rango hs)
  · exact Bool.noConfusion (h ▸ TipoNorma.rangoDeLey_de_satisfaceReserva hr)

/-- [CE 53.1] Los derechos del Capítulo segundo se tutelan de acuerdo con lo previsto en el art.
161.1.a: una norma que los regule sin respetar el contenido esencial queda sujeta a ese
enjuiciamiento, siempre que sea objeto del recurso. El objeto lo determina el Título IX
(`TituloIX.ObjetoDelRecursoDeInconstitucionalidad`, LOTC art. 27.2): las leyes y disposiciones con
fuerza de ley, los tratados internacionales y los reglamentos de las Cámaras y de las Asambleas
autonómicas. Un reglamento del Gobierno no está en esa lista.
Caso: un real decreto que restringe el derecho de reunión sin respetar su contenido esencial no abre
la vía del art. 161.1.a; la Orden ministerial que desarrollaba el decreto de alarma del COVID se
declaró inadmisible por ser disposición reglamentaria.
Fuente: LOTC, art. 27.2 (fuentes/es/BOE-A-1979-23709.md); STC 148/2021, de 14 de julio, FJ 2, que
excluye del enjuiciamiento la Orden SND/298/2020 por ser una disposición de carácter reglamentario. -/
def TuteladoPorRecurso (p : Precepto) (r : Regulacion) : Prop :=
  Vincula p ∧ ¬ r.Valida ∧ TituloIX.ObjetoDelRecursoDeInconstitucionalidad r.norma

instance (p : Precepto) (r : Regulacion) : Decidable (TuteladoPorRecurso p r) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Una ley que no respeta el contenido esencial del art. 15 queda sujeta al recurso de
inconstitucionalidad del art. 161.1.a. -/
example : TuteladoPorRecurso { articulo := 15 }
    { norma := .leyOrdinaria, contenidoEsencial := false } := by decide

/-- Un principio rector del Capítulo tercero no entra por esa vía, porque no vincula según el art.
53.1. -/
example : ¬ TuteladoPorRecurso { articulo := 45 }
    { norma := .leyOrdinaria, contenidoEsencial := false } := by decide

/-- [CE 53.1] [CE 161.1.a] Un reglamento que restringe el contenido esencial de un derecho del
Capítulo segundo no queda tutelado por el recurso de inconstitucionalidad: no es objeto del recurso
(LOTC, art. 27.2; STC 148/2021, FJ 2), se impugna ante la jurisdicción contencioso-administrativa. -/
example : ¬ TuteladoPorRecurso { articulo := 15 }
    { norma := .reglamento, contenidoEsencial := false } := by decide

/-- [CE 53.1] Y un decreto-ley que no respeta el contenido esencial sí queda sujeto al recurso, que
es donde el Tribunal Constitucional examina el límite del art. 86.1. -/
example : TuteladoPorRecurso { articulo := 24, apartado := some 1 }
    { norma := .decretoLey, contenidoEsencial := false } := by decide

/-- [CE 53.1] [CE 161.1.a] El enjuiciamiento al que remite el art. 53.1 solo alcanza a las normas con
rango de ley: un reglamento que regule el ejercicio de un derecho del Capítulo segundo no entra por la
vía del art. 161.1.a. -/
theorem el_reglamento_no_es_objeto_del_recurso :
    ¬ LeyEspanola.CE.TituloIX.ObjetoDelRecursoDeInconstitucionalidad .reglamento ∧
      LeyEspanola.CE.TituloIX.ObjetoDelRecursoDeInconstitucionalidad .leyOrdinaria := by
  decide

/-! ## Procedimiento preferente y sumario y recurso de amparo (art. 53.2) -/

-- [CE 53.2] `preferenteYSumario` y `amparo` se declaran en `Nucleo/Derechos.lean`, porque el Título
-- IX (art. 161.1.b) delimita con ellos el recurso de amparo.

/-- El art. 14 tiene el procedimiento preferente y sumario y el amparo, aunque no esté en la Sección
1.ª. -/
example : amparo { articulo := 14 } = true := by decide

/-- Los derechos de la Sección 1.ª (arts. 15 a 29) tienen las dos tutelas del art. 53.2. -/
theorem seccion1_tutela_y_amparo :
    ((List.range 15).flatMap (fun i => preceptosDe (i + 15))).all
      (fun p => preferenteYSumario p && amparo p) = true := by
  decide

/-- En la Sección 2.ª (arts. 30 a 38) solo tiene amparo la objeción de conciencia del art. 30.2, y
ningún precepto tiene el procedimiento preferente y sumario. -/
theorem seccion2_solo_objecion :
    ((List.range 9).flatMap (fun i => preceptosDe (i + 30))).all
      (fun p => (amparo p == (p == { articulo := 30, apartado := some 2 })) &&
        !(preferenteYSumario p)) = true := by
  decide

/-- La objeción de conciencia tiene amparo. -/
theorem objecion_conciencia_amparo : amparo { articulo := 30, apartado := some 2 } = true := by
  decide

/-- La objeción de conciencia no tiene el procedimiento preferente y sumario: el art. 53.2 lo
reserva al art. 14 y a la Sección 1.ª, y para el art. 30 habla solo del recurso de amparo. -/
theorem objecion_conciencia_sin_preferente :
    preferenteYSumario { articulo := 30, apartado := some 2 } = false := by
  decide

/-- Ningún precepto del Capítulo tercero tiene procedimiento preferente ni amparo. -/
theorem capitulo3_sin_tutela_ni_amparo :
    ((List.range 14).flatMap (fun i => preceptosDe (i + 39))).all
      (fun p => (preferenteYSumario p || amparo p) = false) = true := by
  decide

/-- El derecho a la tutela judicial efectiva del art. 24.1 tiene las dos tutelas del art. 53.2. -/
example : amparo { articulo := 24, apartado := some 1 } = true := by decide

/-- El derecho a la negociación colectiva del art. 37.2 no la tiene: está en la Sección 2.ª. -/
example : amparo { articulo := 37, apartado := some 2 } = false := by decide

/-- [CE 53.2] De dónde procede el acto impugnado en amparo: la vía y el plazo dependen de ello
(LOTC, arts. 42, 43 y 44). -/
inductive OrigenDelAmparo where
  /-- Acto o decisión sin valor de ley de las Cortes, de cualquiera de sus órganos, o de las
  Asambleas legislativas de las Comunidades Autónomas o de sus órganos (LOTC, art. 42). -/
  | parlamentario
  /-- Acto del Gobierno o de la Administración y de sus autoridades o funcionarios (LOTC, art. 43). -/
  | ejecutivo
  /-- Acto u omisión de un órgano judicial (LOTC, art. 44). -/
  | judicial
  deriving Repr, DecidableEq

/-- [CE 53.2] Supuesto de recurso de amparo, con lo que la ley que lo regula exige para admitirlo. -/
structure RecursoDeAmparo where
  /-- De dónde procede el acto impugnado. Por defecto, la resolución judicial, que es el amparo
  ordinario y el que exige la vía judicial agotada. -/
  origen : OrigenDelAmparo := .judicial
  /-- ¿Se ha agotado la vía judicial previa? Es el «en su caso» del precepto, que desarrolla la LOTC
  para los actos del ejecutivo (art. 43.1) y para los judiciales (art. 44.1.a), no para los
  parlamentarios (art. 42). -/
  agotadaViaJudicial : Bool
  /-- Días transcurridos desde la notificación de la resolución (arts. 43.2 y 44.2) o desde que el
  acto parlamentario es firme (art. 42). -/
  diasDesdeLaNotificacion : Nat
  /-- Plazo máximo en días que fija la ley para interponerlo: tres meses en el amparo parlamentario
  (art. 42), veinte días contra actos del ejecutivo (art. 43.2) y treinta contra resoluciones
  judiciales (art. 44.2). Es un parámetro, porque lo pone la ley. -/
  plazoMaximoEnDias : Nat
  /-- ¿La demanda justifica la especial trascendencia constitucional del recurso? Es una carga del
  recurrente (LOTC, arts. 49.1 y 50.1.b). Por defecto `true`: el supuesto no afirma que falte.
  -/
  especialTrascendencia : Bool := true
  deriving Repr, DecidableEq

/-- [CE 53.2] La subsidiariedad y el plazo que la ley fija, que dependen del origen del acto: el amparo
parlamentario no exige vía judicial previa (LOTC, art. 42) y los otros dos sí (arts. 43.1 y 44.1.a).
El plazo llega como parámetro del supuesto. -/
def cumplePlazoYSubsidiariedad (r : RecursoDeAmparo) : Prop :=
  (r.origen = .parlamentario ∨ r.agotadaViaJudicial = true) ∧
    r.diasDesdeLaNotificacion ≤ r.plazoMaximoEnDias

instance (r : RecursoDeAmparo) : Decidable (cumplePlazoYSubsidiariedad r) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 53.2] El amparo es subsidiario —exige haber agotado la vía judicial procedente, salvo frente a
los actos parlamentarios—, ha de presentarse dentro del plazo que la ley fija y la demanda ha de
justificar la especial trascendencia constitucional del recurso. Artículos aplicados: LOTC, arts. 42,
43.1, 43.2, 44.1.a, 44.2, 49.1 y 50.1.b. -/
def RecursoDeAmparo.admisible (r : RecursoDeAmparo) : Prop :=
  cumplePlazoYSubsidiariedad r ∧ r.especialTrascendencia = true

instance (r : RecursoDeAmparo) : Decidable r.admisible :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con la vía agotada y dentro de plazo, el amparo es admisible. -/
example : RecursoDeAmparo.admisible
    { agotadaViaJudicial := true, diasDesdeLaNotificacion := 20, plazoMaximoEnDias := 20 } := by
  decide
/-- Acudir directamente al Tribunal Constitucional sin recurrir antes a los tribunales no lo es. -/
example : ¬ RecursoDeAmparo.admisible
    { agotadaViaJudicial := false, diasDesdeLaNotificacion := 5, plazoMaximoEnDias := 20 } := by
  decide
/-- [CE 53.2] El amparo contra un acuerdo de la Mesa del Congreso no exige vía judicial previa: la
LOTC le da tres meses desde la firmeza (art. 42). -/
example : RecursoDeAmparo.admisible
    { origen := .parlamentario, agotadaViaJudicial := false, diasDesdeLaNotificacion := 60,
      plazoMaximoEnDias := 90 } := by decide
/-- [CE 53.2] Frente a un acto del ejecutivo sí la exige (LOTC, art. 43.1), aunque esté dentro del
plazo. -/
example : ¬ RecursoDeAmparo.admisible
    { origen := .ejecutivo, agotadaViaJudicial := false, diasDesdeLaNotificacion := 5,
      plazoMaximoEnDias := 20 } := by decide
/-- Fuera del plazo de la ley, tampoco. -/
example : ¬ RecursoDeAmparo.admisible
    { agotadaViaJudicial := true, diasDesdeLaNotificacion := 31, plazoMaximoEnDias := 30 } := by
  decide
/-- [CE 53.2] Y sin justificar la especial trascendencia constitucional, la demanda no se admite
(LOTC, arts. 49.1 y 50.1.b). -/
example : ¬ RecursoDeAmparo.admisible
    { agotadaViaJudicial := true, diasDesdeLaNotificacion := 20, plazoMaximoEnDias := 20,
      especialTrascendencia := false } := by decide

/-- Sin agotar la vía judicial previa el amparo contra el ejecutivo o contra un órgano judicial no es
admisible: es la subsidiariedad que el «en su caso» del art. 53.2 desarrolla la LOTC ([CE 53.2],
arts. 43.1 y 44.1.a). -/
theorem sin_agotar_la_via_no_hay_amparo (r : RecursoDeAmparo) (ho : r.origen ≠ .parlamentario)
    (h : r.agotadaViaJudicial = false) : ¬ r.admisible := by
  rintro ⟨⟨hp | hv, -⟩, -⟩
  · exact ho hp
  · rw [h] at hv
    exact Bool.noConfusion hv

/-- [CE 53.2] El amparo parlamentario no exige vía judicial previa: la LOTC solo la pide para los actos
del ejecutivo y las resoluciones judiciales (arts. 43.1 y 44.1.a), y para el acto de la Cámara fija el
plazo de tres meses desde la firmeza (art. 42). -/
theorem el_acto_parlamentario_no_exige_via_judicial (r : RecursoDeAmparo)
    (ho : r.origen = .parlamentario) (_h : r.agotadaViaJudicial = false)
    (hp : r.diasDesdeLaNotificacion ≤ r.plazoMaximoEnDias) : cumplePlazoYSubsidiariedad r :=
  ⟨Or.inl ho, hp⟩

/-- Presentado fuera del plazo que fija la ley, el amparo tampoco es admisible ([CE 53.2]). -/
theorem fuera_de_plazo_no_hay_amparo (r : RecursoDeAmparo)
    (h : r.plazoMaximoEnDias < r.diasDesdeLaNotificacion) : ¬ r.admisible := by
  rintro ⟨⟨-, hd⟩, -⟩
  omega

/-- [CE 53.2] Sin justificar la especial trascendencia constitucional del recurso no hay admisión,
aunque concurran la subsidiariedad y el plazo (LOTC, arts. 49.1 y 50.1.b). -/
theorem sin_especial_trascendencia_no_hay_amparo (r : RecursoDeAmparo)
    (h : r.especialTrascendencia = false) : ¬ r.admisible := by
  rintro ⟨-, he⟩
  rw [h] at he
  exact Bool.noConfusion he

/-! ## Alegación de los principios rectores (art. 53.3) -/

/-- [CE 53.3] El reconocimiento, el respeto y la protección de los principios del Capítulo tercero
informan la legislación positiva, la práctica judicial y la actuación de los poderes públicos. -/
def informa (p : Precepto) : Bool := enCapituloTercero p

/-- [CE 53.3] Los principios del Capítulo tercero solo pueden alegarse ante la jurisdicción ordinaria
de acuerdo con lo que dispongan las leyes que los desarrollen. Los derechos del Capítulo segundo se
alegan sin ley de desarrollo, y también los del Capítulo primero (arts. 11 a 13), que no son
principios rectores: la limitación del art. 53.3 alcanza solo a los principios de ese Capítulo
tercero. El art. 10 queda fuera porque la estructura de la Constitución no lo sitúa en ningún
capítulo del Título I y no reconoce un derecho alegable. `hayLeyQueDesarrolla` registra si concurre
esa ley.
Interpretación: la alegación del art. 53.3 no es el recurso de amparo. Que el amparo no alcance a los
arts. 11 a 13 (LOTC, art. 41.1) no impide invocarlos ante el juez ordinario: la Constitución vincula a
los ciudadanos y a los poderes públicos (art. 9.1) y los jueces han de interpretar y aplicar las
leyes y los reglamentos según los preceptos y principios constitucionales (LOPJ, art. 5.1). Lo que el
art. 53.3 somete a la ley de desarrollo es la alegación de los principios rectores, no la del
Capítulo primero.
Caso: un extranjero a quien la Administración deniega la entrada invoca el art. 13.1 ante el juez
contencioso-administrativo sin que exista ley que «desarrolle» un principio rector: el modelo lo tiene
por alegable, y en cambio no podría acudir en amparo por ese precepto, porque el art. 41.1 de la LOTC
no lo incluye.
Fuente: CE 9.1; LOPJ, art. 5.1 (fuentes/es/BOE-A-1985-12666.md); LOTC, art. 41.1
(fuentes/es/BOE-A-1979-23709.md), que limita el amparo a los arts. 14 a 29 y al 30.2. -/
def Alegable (p : Precepto) (hayLeyQueDesarrolla : Bool) : Prop :=
  enCapituloPrimero p = true ∨ enCapituloSegundo p = true ∨
    (enCapituloTercero p = true ∧ hayLeyQueDesarrolla = true)

instance (p : Precepto) (d : Bool) : Decidable (Alegable p d) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Un derecho del Capítulo segundo se alega sin necesidad de ley de desarrollo. -/
example : Alegable { articulo := 24, apartado := some 1 } false := by decide

/-- [CE 53.3] Y un precepto del Capítulo primero, como la exigencia de ley del art. 11.1, también: no
es un principio rector. -/
example : Alegable { articulo := 11, apartado := some 1 } false := by decide

/-- [CE 53.3] El art. 13.1 se alega sin ley que lo desarrolle, aunque el amparo no lo alcance. -/
example : Alegable { articulo := 13, apartado := some 1 } false := by decide

/-- Un principio rector sin ley que lo desarrolle no puede alegarse ante la jurisdicción ordinaria. -/
example : ¬ Alegable { articulo := 45, apartado := some 1 } false := by decide

/-- Con ley que lo desarrolle, el principio rector sí se alega. -/
example : Alegable { articulo := 45, apartado := some 1 } true := by decide

/-- Los principios rectores informan la legislación y la actuación de los poderes públicos aunque no
sean alegables sin ley que los desarrolle: las dos reglas del art. 53.3 son distintas. -/
theorem informa_sin_ser_alegable :
    informa { articulo := 52 } = true ∧ ¬ Alegable { articulo := 52 } false := by
  decide

/-- Ningún precepto del Capítulo tercero se alega ante la jurisdicción ordinaria sin ley que lo
desarrolle. -/
theorem capitulo3_solo_con_ley :
    ((List.range 14).flatMap (fun i => preceptosDe (i + 39))).all
      (fun p => decide (¬ Alegable p false)) = true := by
  decide

/-- Todos los derechos del Capítulo segundo se alegan sin ley de desarrollo. -/
theorem capitulo2_alegable_sin_ley :
    ((List.range 25).flatMap (fun i => preceptosDe (i + 14))).all
      (fun p => decide (Alegable p false)) = true := by
  decide

/-- Los preceptos del Capítulo primero (arts. 11 a 13) se alegan sin ley de desarrollo: el art. 53.3
solo somete a esa ley los principios rectores del Capítulo tercero. El art. 10 queda fuera porque la
estructura de la Constitución no lo sitúa en ningún capítulo del Título I. -/
theorem capitulo1_alegable_sin_ley :
    ((List.range 3).flatMap (fun i => preceptosDe (i + 11))).all
      (fun p => decide (Alegable p false)) = true := by
  decide

/-! ## Garantías que corresponden a cada precepto (arts. 53.1 a 53.3) -/

/-- Las garantías que el art. 53 atribuye a un precepto del Título I. -/
structure Garantias where
  /-- Art. 53.1: vincula a los poderes públicos. -/
  vincula : Bool
  /-- Art. 53.1: reserva de ley y contenido esencial. -/
  reservaDeLey : Bool
  /-- Art. 53.2: procedimiento basado en los principios de preferencia y sumariedad. -/
  preferenteYSumario : Bool
  /-- Art. 53.2: recurso de amparo ante el Tribunal Constitucional. -/
  amparo : Bool
  /-- Art. 53.3: informa la legislación, la práctica judicial y la actuación de los poderes
  públicos. -/
  informa : Bool
  /-- Art. 53.3: alegable sin ley que lo desarrolle. -/
  alegableSinLeyDeDesarrollo : Bool
  deriving Repr, DecidableEq

/-- [CE 53.1] [CE 53.2] [CE 53.3] Garantías de un precepto del Título I, según dónde esté. -/
def garantias (p : Precepto) : Garantias :=
  { vincula := enCapituloSegundo p
    reservaDeLey := enCapituloSegundo p
    preferenteYSumario := preferenteYSumario p
    amparo := amparo p
    informa := enCapituloTercero p
    alegableSinLeyDeDesarrollo := enCapituloPrimero p || enCapituloSegundo p }

/-- El art. 15, de la Sección 1.ª, tiene todas las garantías del art. 53 menos la de informar. -/
example : garantias { articulo := 15 } =
    { vincula := true, reservaDeLey := true, preferenteYSumario := true, amparo := true,
      informa := false, alegableSinLeyDeDesarrollo := true } := by decide

/-- [CE 53.3] El art. 13.1, del Capítulo primero, no vincula ni tiene reserva de ley o amparo por el
art. 53, pero se alega sin ley de desarrollo: la limitación del 53.3 es solo de los principios
rectores. -/
example : garantias { articulo := 13, apartado := some 1 } =
    { vincula := false, reservaDeLey := false, preferenteYSumario := false, amparo := false,
      informa := false, alegableSinLeyDeDesarrollo := true } := by decide

/-- El art. 43.1 (protección de la salud), del Capítulo tercero, no vincula ni tiene amparo: solo
informa y se alega con la ley que lo desarrolle. -/
example : garantias { articulo := 43, apartado := some 1 } =
    { vincula := false, reservaDeLey := false, preferenteYSumario := false, amparo := false,
      informa := true, alegableSinLeyDeDesarrollo := false } := by decide

/-- El art. 33 (propiedad), de la Sección 2.ª, vincula y tiene reserva de ley, pero no las tutelas
del art. 53.2. -/
example : garantias { articulo := 33 } =
    { vincula := true, reservaDeLey := true, preferenteYSumario := false, amparo := false,
      informa := false, alegableSinLeyDeDesarrollo := true } := by decide

/-! ## El Defensor del Pueblo (art. 54) -/

/-- [CE 54] La institución del Defensor del Pueblo. -/
structure Defensor where
  /-- Norma que regula la institución: «una ley orgánica». -/
  normaReguladora : TipoNorma
  /-- Designado por las Cortes Generales. -/
  designadoPorCortes : Bool
  /-- Alto comisionado de las Cortes Generales. -/
  altoComisionado : Bool
  /-- Puede supervisar la actividad de la Administración. -/
  supervisaAdministracion : Bool
  /-- Da cuenta a las Cortes Generales. -/
  daCuentaACortes : Bool
  deriving Repr, DecidableEq

/-- [CE 54] El Defensor del Pueblo es conforme con el art. 54 si lo regula una ley orgánica, lo
designan las Cortes Generales, es alto comisionado de ellas, puede supervisar la actividad de la
Administración y le da cuenta. -/
def Defensor.Conforme (d : Defensor) : Prop :=
  d.normaReguladora = .leyOrganica ∧ d.designadoPorCortes = true ∧ d.altoComisionado = true ∧
  d.supervisaAdministracion = true ∧ d.daCuentaACortes = true

instance (d : Defensor) : Decidable d.Conforme := inferInstanceAs (Decidable (_ ∧ _))

/-- Un Defensor del Pueblo conforme con el art. 54. -/
def defensorConforme : Defensor where
  normaReguladora := .leyOrganica
  designadoPorCortes := true
  altoComisionado := true
  supervisaAdministracion := true
  daCuentaACortes := true

/-- Un Defensor regulado por ley orgánica y designado por las Cortes es conforme. -/
example : defensorConforme.Conforme := by decide

/-- Un Defensor del Pueblo regulado por decreto-ley no es conforme: el art. 54 exige ley orgánica. -/
example : ¬ ({ defensorConforme with normaReguladora := .decretoLey }).Conforme := by decide

/-- Tampoco lo es si lo designa el Gobierno y no las Cortes, aunque lo regule una ley orgánica. -/
example : ¬ ({ defensorConforme with designadoPorCortes := false }).Conforme := by decide

/-- Sin ley orgánica no hay institución conforme al art. 54. -/
theorem sin_ley_organica_no_hay_defensor (d : Defensor) (h : d.normaReguladora ≠ .leyOrganica) :
    ¬ d.Conforme := by
  simp [Defensor.Conforme, h]

/-- [CE 54] Mayoría con la que las Cortes Generales designan al Defensor del Pueblo. El art. 54 no la
fija: la fija la ley orgánica que lo desarrolla, y aquí se recibe con su valor legal, tres quintos de
los miembros de cada Cámara (LO 3/1981, art. 2.4). Es un parámetro, porque otra ley podría cambiarla. -/
def mayoriaDeDesignacion : Mayoria := .tresQuintos

/-- [CE 54] Mayoría que la LO 3/1981 exige al Senado en la segunda vuelta: mayoría absoluta, una vez
alcanzados los tres quintos del Congreso (art. 2.5). Es un parámetro, como la de la primera. -/
def mayoriaDeSegundaVuelta : Mayoria := .absoluta

/-- [CE 54] La designación del Defensor del Pueblo por las dos Cámaras, con las mayorías que exige la
ley orgánica. -/
structure DesignacionDelDefensor where
  congreso : Votacion
  senado : Votacion
  /-- Mayoría que la ley orgánica exige en cada Cámara en la primera votación. -/
  mayoria : Mayoria := mayoriaDeDesignacion
  /-- Mayoría que la ley orgánica exige al Senado cuando la primera votación no prosperó. -/
  mayoriaSenadoSegundaVuelta : Mayoria := mayoriaDeSegundaVuelta
  deriving Repr, DecidableEq

/-- [CE 54] La designación es válida en la primera votación si cada Cámara alcanza la mayoría que fija
la ley orgánica (LO 3/1981, art. 2.4). -/
def DesignacionDelDefensor.valida (d : DesignacionDelDefensor) : Prop :=
  d.mayoria.Alcanza d.congreso ∧ d.mayoria.Alcanza d.senado

instance (d : DesignacionDelDefensor) : Decidable d.valida :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 54] La designación es válida en la segunda vuelta si el Congreso alcanza los tres quintos y el
Senado la mayoría absoluta (LO 3/1981, art. 2.5). -/
def DesignacionDelDefensor.validaSegundaVuelta (d : DesignacionDelDefensor) : Prop :=
  d.mayoria.Alcanza d.congreso ∧ d.mayoriaSenadoSegundaVuelta.Alcanza d.senado

instance (d : DesignacionDelDefensor) : Decidable d.validaSegundaVuelta :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Con tres quintos en las dos Cámaras, el Defensor queda designado. -/
example : DesignacionDelDefensor.valida
    { congreso := { miembros := 350, aFavor := 210, enContra := 100 },
      senado := { miembros := 260, aFavor := 156, enContra := 100 } } := by decide

/-- Con tres quintos en el Congreso y mayoría absoluta en el Senado no basta en primera votación, pero
sí en segunda vuelta (LO 3/1981, art. 2.5). -/
example : DesignacionDelDefensor.validaSegundaVuelta
    { congreso := { miembros := 350, aFavor := 210, enContra := 100 },
      senado := { miembros := 265, aFavor := 133, enContra := 100 } } := by decide

example : ¬ DesignacionDelDefensor.valida
    { congreso := { miembros := 350, aFavor := 210, enContra := 100 },
      senado := { miembros := 265, aFavor := 133, enContra := 100 } } := by decide

/-- La mayoría absoluta no basta en la primera votación: 190 diputados y 130 senadores no llegan a los
tres quintos de cada Cámara ([CE 54]). -/
theorem no_basta_la_mayoria_absoluta :
    ¬ DesignacionDelDefensor.valida
      { congreso := { miembros := 350, aFavor := 190, enContra := 100 },
        senado := { miembros := 260, aFavor := 130, enContra := 100 } } := by
  decide

/-- La segunda vuelta rebaja el umbral del Senado, pero no el del Congreso: sin tres quintos en el
Congreso tampoco prospera ([CE 54]). -/
theorem segunda_vuelta_no_rebaja_la_mayoria_del_congreso (d : DesignacionDelDefensor)
    (h : ¬ d.mayoria.Alcanza d.congreso) : ¬ d.validaSegundaVuelta := by
  simp [DesignacionDelDefensor.validaSegundaVuelta, h]

/-- Basta con que una Cámara no alcance la mayoría para que la designación no valga, aunque la otra la
supere: hacen falta las dos ([CE 54]). -/
theorem basta_que_una_camara_no_la_alcance (d : DesignacionDelDefensor)
    (h : ¬ d.mayoria.Alcanza d.senado) : ¬ d.valida := by
  simp [DesignacionDelDefensor.valida, h]

/-- La mayoría de designación es la de la ley orgánica, no la del texto constitucional: el modelo la
recibe de la LO 3/1981 ([CE 54]). -/
theorem la_mayoria_la_fija_la_ley_organica : mayoriaDeDesignacion = .tresQuintos := rfl

/-- [CE 54] El Defensor del Pueblo actúa en defensa de los derechos «comprendidos en este Título», es
decir, del Título I entero: los arts. 10 a 55, incluidos los principios rectores del Capítulo
tercero y los preceptos del Capítulo primero.
Interpretación: el art. 54 no dice «derechos fundamentales» ni se limita a los amparables; el modelo
lee «este Título» como el Título I completo, que es la única lectura que respeta el texto, y la ley
orgánica que lo desarrolla lo confirma al hablar de los derechos comprendidos en el Título I.
Caso: una queja por la falta de una política de vivienda (art. 47, principio rector): el Defensor
puede actuar según el modelo.
Fuente: texto del art. 54 y LO 3/1981, art. 1 (fuentes/es/BOE-A-1981-10325.md), que lo define como
alto comisionado de las Cortes para la defensa de los derechos comprendidos en el Título I de la
Constitución. -/
def AlcanceDelDefensor (p : Precepto) : Prop := p.articulo.enTitulo .i = true

instance (p : Precepto) : Decidable (AlcanceDelDefensor p) := inferInstanceAs (Decidable (_ = true))

/-- El Defensor del Pueblo alcanza el art. 45 (medio ambiente), principio rector del Capítulo
tercero: el art. 54 habla de los derechos de todo el Título I, y no solo de los amparables. -/
example : AlcanceDelDefensor { articulo := 45 } := by decide

/-- También alcanza el art. 10.1, que abre el Título I. -/
example : AlcanceDelDefensor { articulo := 10, apartado := some 1 } := by decide

/-- No alcanza el art. 56, que ya está en el Título II. -/
example : ¬ AlcanceDelDefensor { articulo := 56 } := by decide

/-- El ámbito del Defensor del Pueblo (todo el Título I) es más amplio que el del recurso de amparo
(art. 14, Sección 1.ª y art. 30.2). -/
theorem defensor_mas_amplio_que_amparo :
    AlcanceDelDefensor { articulo := 45 } ∧ amparo { articulo := 45 } = false := by
  decide

/-! ## Propuestas para el núcleo

Atendida:
* `preferenteYSumario` y `amparo` viven en `Nucleo/Derechos.lean`, y el Título IX delimita con ellos
  el recurso de amparo del art. 161.1.b.

Pendiente:
* `Garantias` (vinculación, reserva de ley, procedimiento preferente y amparo) sigue aquí: describe
  la posición de cada precepto del Título I y ningún otro título la compone.
* `esLeyEstatal_imp_rango` («toda ley estatal tiene rango de ley») debería vivir en
  `Nucleo/Fuentes.lean`, junto a `EsLeyEstatal`, porque es una propiedad de ese predicado y no del
  art. 53.1. Aquí se declara para cerrar `sin_rango_de_ley_no_hay_regulacion`.
-/
end LeyEspanola.CE.TituloI.Capitulo4
