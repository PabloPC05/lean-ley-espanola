import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.CE.Estructura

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
* El art. 53.1 remite al art. 161.1.a, que se formaliza con el Título IX: aquí solo se registra a qué
  preceptos alcanza ese enjuiciamiento, no la legitimación ni el procedimiento (`-- ENLACE`).
* El art. 54 se formaliza con los datos que el precepto nombra —norma reguladora, designación por las
  Cortes, condición de alto comisionado, supervisión de la Administración y deber de dar cuenta—; son
  datos del caso, no órganos del modelo, y `Defensor.Conforme` comprueba su conjunción.
* El art. 53.2 deja a la ley el procedimiento preferente y sumario y el recurso de amparo: se
  formaliza a qué preceptos alcanzan, no cómo se tramitan. Queda fuera la exigencia de agotar la vía
  ordinaria que expresa el «en su caso» del precepto.
* El art. 54 no fija la mayoría con la que las Cortes designan al Defensor del Pueblo: la fija la
  ley orgánica que lo desarrolla. Se modela la designación por las Cortes, sin mayoría.

Interpretación:
* «Sólo por ley» (art. 53.1) se entiende como norma con rango de ley (`TipoNorma.rangoDeLey`). Las
  exclusiones adicionales —decreto-ley en materias del Título I (art. 86.1), ley orgánica cuando la
  materia la exige (art. 81)— son reglas de esos artículos y el modelo no las duplica: aquí un
  decreto-ley cuenta como ley, y si puede regular la materia lo decide el art. 86.
* El art. 53.2 atribuye el procedimiento preferente y sumario al art. 14 y a la Sección 1.ª del
  Capítulo segundo. «Este último recurso» se lee como el recurso de amparo solo: la objeción de
  conciencia del art. 30.2 tiene amparo pero no el procedimiento preferente y sumario.
-/

namespace LeyEspanola.CE.TituloI.Capitulo4

open LeyEspanola

/-! ## Dónde está cada precepto

El art. 53 no enumera artículos: remite a partes del Título I, que se localizan con
`Estructura.ubicacion`, `Articulo.enCapitulo` y `Articulo.enSeccion`. -/

/-- El precepto está en el Capítulo segundo del Título I (arts. 14 a 38). -/
def enCapituloSegundo (p : Precepto) : Bool := p.articulo.enCapitulo .i 2

/-- El precepto está en el Capítulo tercero del Título I (arts. 39 a 52). -/
def enCapituloTercero (p : Precepto) : Bool := p.articulo.enCapitulo .i 3

/-- El precepto está en la Sección 1.ª del Capítulo segundo (arts. 15 a 29). -/
def enSeccionPrimera (p : Precepto) : Bool := p.articulo.enSeccion .i 2 1

/-- Los preceptos citables de un artículo: sus apartados o, si no tiene, el artículo entero. -/
def preceptosDe (a : Articulo) : List Precepto :=
  match numApartados a with
  | 0 => [{ articulo := a }]
  | n => (List.range n).map (fun i => { articulo := a, apartado := some (i + 1) })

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
  deriving Repr, DecidableEq

/-- [CE 53.1] El ejercicio de los derechos y libertades del Capítulo segundo solo puede regularse
por ley, que en todo caso deberá respetar su contenido esencial. -/
def Regulacion.Valida (r : Regulacion) : Prop :=
  r.norma.rangoDeLey = true ∧ r.contenidoEsencial = true

instance (r : Regulacion) : Decidable r.Valida := inferInstanceAs (Decidable (_ ∧ _))

/-- Una ley orgánica que respeta el contenido esencial regula válidamente el ejercicio. -/
example : ({ norma := .leyOrganica, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- Un reglamento no puede regular el ejercicio de esos derechos, aunque no restrinja nada: la
reserva de ley del art. 53.1 es de materia y no admite desarrollo reglamentario «en defecto» de
ley. -/
example : ¬ ({ norma := .reglamento, contenidoEsencial := true } : Regulacion).Valida := by decide

/-- Una ley que vacía el contenido esencial del derecho tampoco vale. -/
example : ¬ ({ norma := .leyOrdinaria, contenidoEsencial := false } : Regulacion).Valida := by decide

/-- Sin rango de ley no hay regulación válida del ejercicio, sea cual sea el contenido. -/
theorem sin_rango_de_ley_no_hay_regulacion (r : Regulacion) (h : r.norma.rangoDeLey = false) :
    ¬ r.Valida := by
  simp [Regulacion.Valida, h]

/-- [CE 53.1] Los derechos del Capítulo segundo se tutelan de acuerdo con lo previsto en el art.
161.1.a: una norma con rango de ley que los regule sin respetar el contenido esencial queda sujeta
a ese enjuiciamiento.
-- ENLACE: CE art. 161.1.a (TituloIX) -/
def TuteladoPorRecurso (p : Precepto) (r : Regulacion) : Prop :=
  Vincula p ∧ ¬ r.Valida

instance (p : Precepto) (r : Regulacion) : Decidable (TuteladoPorRecurso p r) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una ley que no respeta el contenido esencial del art. 15 queda sujeta al recurso de
inconstitucionalidad del art. 161.1.a. -/
example : TuteladoPorRecurso { articulo := 15 }
    { norma := .leyOrdinaria, contenidoEsencial := false } := by decide

/-- Un principio rector del Capítulo tercero no entra por esa vía, porque no vincula según el art.
53.1. -/
example : ¬ TuteladoPorRecurso { articulo := 45 }
    { norma := .leyOrdinaria, contenidoEsencial := false } := by decide

/-! ## Procedimiento preferente y sumario y recurso de amparo (art. 53.2) -/

/-- [CE 53.2] Tutela ante los tribunales ordinarios por un procedimiento basado en los principios de
preferencia y sumariedad: el art. 14 y la Sección 1.ª del Capítulo segundo. -/
def preferenteYSumario (p : Precepto) : Bool :=
  (p.articulo == 14) || enSeccionPrimera p

/-- [CE 53.2] Recurso de amparo ante el Tribunal Constitucional: el art. 14, la Sección 1.ª del
Capítulo segundo y la objeción de conciencia reconocida en el art. 30.2. -/
def amparo (p : Precepto) : Bool :=
  preferenteYSumario p || (p == { articulo := 30, apartado := some 2 })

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

/-! ## Alegación de los principios rectores (art. 53.3) -/

/-- [CE 53.3] El reconocimiento, el respeto y la protección de los principios del Capítulo tercero
informan la legislación positiva, la práctica judicial y la actuación de los poderes públicos. -/
def informa (p : Precepto) : Bool := enCapituloTercero p

/-- [CE 53.3] Los principios del Capítulo tercero solo pueden alegarse ante la jurisdicción ordinaria
de acuerdo con lo que dispongan las leyes que los desarrollen. Los derechos del Capítulo segundo se
alegan sin ley de desarrollo. `hayLeyQueDesarrolla` registra si concurre esa ley. -/
def Alegable (p : Precepto) (hayLeyQueDesarrolla : Bool) : Prop :=
  enCapituloSegundo p = true ∨ (enCapituloTercero p = true ∧ hayLeyQueDesarrolla = true)

instance (p : Precepto) (d : Bool) : Decidable (Alegable p d) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Un derecho del Capítulo segundo se alega sin necesidad de ley de desarrollo. -/
example : Alegable { articulo := 24, apartado := some 1 } false := by decide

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
    alegableSinLeyDeDesarrollo := enCapituloSegundo p }

/-- El art. 15, de la Sección 1.ª, tiene todas las garantías del art. 53 menos la de informar. -/
example : garantias { articulo := 15 } =
    { vincula := true, reservaDeLey := true, preferenteYSumario := true, amparo := true,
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

/-- [CE 54] El Defensor del Pueblo actúa en defensa de los derechos «comprendidos en este Título», es
decir, del Título I entero: los arts. 10 a 55, incluidos los principios rectores del Capítulo
tercero y los preceptos del Capítulo primero.
Interpretación: el art. 54 no dice «derechos fundamentales» ni se limita a los amparables; el modelo
lee «este Título» como el Título I completo, que es la lectura de la ley orgánica que lo desarrolla
(LO 3/1981) y la única que respeta el texto. -/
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

`amparo` y `preferenteYSumario` los usan también el Título IX (art. 161.1.b regula el recurso de
amparo ante el Tribunal Constitucional) y los títulos que citan el art. 53.2 al hablar de tutela de
derechos. Convendría un vocabulario común `LeyEspanola.Tutela` con la clasificación de los
preceptos del Título I y el tipo `Garantias`. -/

end LeyEspanola.CE.TituloI.Capitulo4
