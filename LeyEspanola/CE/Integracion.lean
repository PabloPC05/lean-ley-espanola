import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Organos
import LeyEspanola.Nucleo.Normas
import LeyEspanola.Nucleo.Excepcion
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.Nucleo.Fuentes
import LeyEspanola.Nucleo.TribunalConstitucional
import LeyEspanola.CE.Estructura
import LeyEspanola.CE.TituloI.Capitulo4
import LeyEspanola.CE.TituloI.Capitulo5
import LeyEspanola.CE.TituloII
import LeyEspanola.CE.TituloIII.Leyes
import LeyEspanola.CE.TituloIV
import LeyEspanola.CE.TituloV
import LeyEspanola.CE.TituloVIII
import LeyEspanola.CE.TituloIX
import LeyEspanola.CE.TituloX

/-!
# Integración: los teoremas que cruzan títulos

Cada módulo formaliza su título por separado y demuestra lo que se sigue de él. Este módulo reúne las
consecuencias que solo se pueden enunciar juntando definiciones de varios títulos y que ninguno puede
demostrar por su cuenta:

* decreto-ley, derechos y ley orgánica ([CE 53.1], [CE 81.1], [CE 86.1]);
* estados excepcionales y suspensión de derechos ([CE 55.1], [CE 116.5]);
* recurso de amparo ([CE 53.2], [CE 161.1], [CE 162.1]);
* reforma constitucional y Corona ([CE 57.5], [CE 168.1], [CE 169]);
* las fricciones de alcance entre los términos parecidos de los arts. 53.2, 81.1, 86.1 y 168.1;
* las lagunas del procedimiento propio que el texto no resuelve (arts. 90.2, 99.5, 116.2, 155.1 y
  168.1).

No se repite ningún teorema de un solo título: lo que ya está demostrado en su módulo se usa desde
aquí, no se vuelve a enunciar. Las remisiones son dependencias reales de importación: este módulo
importa los títulos y el núcleo, y por eso puede cerrar el círculo entre el art. 53 (Título I), el 81 y
el 86 (Título III), el 116 (Título V), el 155 (Título VIII), el 161 y el 162 (Título IX) y el 168 y el
169 (Título X) sin que ninguno de ellos dependa de los demás.

Simplificaciones:
* Los conjuntos de artículos que el texto nombra con palabras —«derechos fundamentales y libertades
  públicas», «derechos, deberes y libertades ... del Título I», los amparables del art. 53.2 y la parte
  protegida del art. 168.1— se declaran aquí una vez (`fundamentales`, `delTituloI`) o se toman del
  módulo que ya los formaliza (`Nucleo.Derechos.amparo`, `TituloX.Protegido`), y los teoremas los
  comparan entre sí. No se duplica la definición de ninguno.
  Caso: el art. 35 (derecho al trabajo) está dentro del límite del art. 86.1 y fuera de la reserva del
  art. 81.1; el art. 14 tiene amparo y no está en ninguna de las dos.
  Fuente: texto de los arts. 53.2, 81.1, 86.1 y 168.1; Sinopsis del art. 86
  (https://constitucion.congreso.es/detalle-articulo?numero=86), que declara el límite del decreto-ley
  «un ámbito más amplio que el vedado en el artículo 81» (STC 111/1983).
* El estado del art. 116 en vigor se toma del `Coyuntura` del núcleo, no de las estructuras de
  declaración del Título V: los dos módulos describen el mismo hecho desde lados distintos y aquí se
  enlazan solo donde el texto lo exige (qué estados suspenden derechos y cuáles no).
  Caso: declarado el estado de alarma, ningún derecho del art. 55.1 queda suspendido aunque la
  declaración sea conforme con el art. 116.2.
  Fuente: texto de los arts. 55.1 y 116.2; LO 4/1981, arts. 13 y 32.1
  (fuentes/es/BOE-A-1981-12774.md), y Sinopsis del art. 55
  (https://constitucion.congreso.es/detalle-articulo?numero=55).
-/

namespace LeyEspanola.CE.Integracion

open LeyEspanola
open LeyEspanola.CE

/-! ## Los conjuntos de artículos que el texto nombra con palabras

Cuatro preceptos de títulos distintos nombran con palabras parecidas partes del Título I, y no
coinciden. Se declaran una sola vez y los teoremas de la sección siguiente los comparan. -/

/-- [CE 81.1] «Derechos fundamentales y libertades públicas», la expresión con la que el art. 81.1
reserva materia a la ley orgánica: la Sección 1.ª del Capítulo segundo del Título I (arts. 15 a 29).
Interpretación: el art. 81.1 no numera artículos; la Sinopsis del art. 53 dice que la ley ha de ser
orgánica para el desarrollo de los derechos fundamentales y libertades públicas y lo limita a la Sección
1.ª, que es la lectura que sigue el Título I al aplicar el art. 53.2.
Caso: el art. 20.1 (libertad de expresión) está en la Sección 1.ª y su desarrollo exige ley orgánica; el
art. 33 (propiedad), en la Sección 2.ª, no.
Fuente: Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53) y texto de
los arts. 81.1 y 53.2. -/
def fundamentales (a : Articulo) : Bool := a.enSeccion .i 2 1

/-- [CE 86.1] «Derechos, deberes y libertades de los ciudadanos regulados en el Título I», el límite
material del decreto-ley: el Título I entero (arts. 10 a 55), con los principios rectores del Capítulo
tercero.
Interpretación: se declara el conjunto de artículos del Título I, sin decidir la lectura del art. 86.1,
que es el criterio `TituloIII.Leyes.Criterios.tituloIEnteroEnElDecretoLey` del módulo que lo aplica; por
eso el teorema que compara este conjunto con la reserva de ley orgánica no depende de ese criterio y el
que compara con el decreto-ley sí lo recorre.
Caso: el art. 43.1 (protección de la salud) cuenta en este conjunto y el art. 56 (el Rey) no.
Fuente: texto del art. 86.1 y Sinopsis del art. 86
(https://constitucion.congreso.es/detalle-articulo?numero=86): el límite alcanza «un ámbito más amplio
que el vedado en el artículo 81» (STC 111/1983). -/
def delTituloI (a : Articulo) : Bool := a.enTitulo .i

/-! ## Fricciones de alcance -/

/-- Fricción: [CE 81.1] [CE 86.1] «Derechos fundamentales y libertades públicas» y «derechos, deberes y
libertades de los ciudadanos regulados en el Título I» no cubren los mismos artículos: el primero se
queda en la Sección 1.ª (arts. 15 a 29) y el segundo alcanza el Título I entero. El art. 35 (derecho al
trabajo) está dentro del límite del decreto-ley y fuera de la reserva de ley orgánica, de modo que una
disposición del Gobierno que lo regule está vedada por el art. 86.1 y, a la vez, no invade el art. 81.1.
Caso: un real decreto-ley sobre el derecho al trabajo del art. 35: vedado por el 86.1 y no reservado a
ley orgánica por el 81.1.
Fuente: Sinopsis del art. 86 (https://constitucion.congreso.es/detalle-articulo?numero=86), que declara
el límite del decreto-ley «un ámbito más amplio que el vedado en el artículo 81» (STC 111/1983), y
Sinopsis del art. 53 (https://constitucion.congreso.es/detalle-articulo?numero=53), que limita la
reserva orgánica a la Sección 1.ª. -/
theorem el_35_separa_el_limite_del_81_del_del_86 :
    fundamentales 35 = false ∧ delTituloI 35 = true := by
  decide

/-- Fricción: [CE 53.2] [CE 86.1] Lo que el art. 86.1 llama derechos del Título I es más amplio que lo
que el art. 53.2 declara amparable: los principios rectores del Capítulo tercero están en el Título I y
no tienen amparo. El art. 43.1 (protección de la salud) está dentro del límite del decreto-ley y fuera
del recurso de amparo, así que la norma que lo regula puede impugnarse por la vía del art. 161.1.a pero
la lesión del derecho no da amparo.
Caso: una ley que reduce la protección de la salud del art. 43.1: no hay amparo contra ella, y el
decreto-ley que la sustituya está vedado por el art. 86.1 con la lectura por defecto del Título III.
Fuente: LOTC, art. 41.1 (fuentes/es/BOE-A-1979-23709.md), que limita el amparo a los arts. 14 a 29 y a
la objeción de conciencia del art. 30, y Sinopsis del art. 86
(https://constitucion.congreso.es/detalle-articulo?numero=86). -/
theorem el_43_esta_en_el_86_y_no_en_el_53 :
    delTituloI 43 = true ∧ amparo { articulo := 43, apartado := some 1 } = false := by
  decide

/-- Fricción: [CE 53.2] [CE 81.1] [CE 168.1] El art. 14 está en el amparo del art. 53.2 —el precepto lo
nombra expresamente, fuera de la Sección 1.ª— y no está ni en la reserva de ley orgánica del art. 81.1
ni entre las partes protegidas por el procedimiento agravado del art. 168.1: tres listas que se leen a
menudo como la misma y que el texto separa.
Caso: reformar el art. 14 va por el procedimiento ordinario del art. 167 y sin referéndum obligatorio,
mientras que la lesión del derecho a la igualdad sí tiene amparo ante el Tribunal Constitucional.
Fuente: texto de los arts. 14, 53.2, 81.1 y 168.1; Sinopsis del art. 168
(https://constitucion.congreso.es/detalle-articulo?numero=168) y Sinopsis del art. 53
(https://constitucion.congreso.es/detalle-articulo?numero=53). -/
theorem el_14_esta_en_el_amparo_y_fuera_de_las_otras_dos_listas :
    amparo { articulo := 14 } = true ∧ fundamentales 14 = false ∧ TituloX.Protegido 14 = false := by
  decide

/-- [CE 53.2] [CE 161.1] El art. 161.1.b remite a «los derechos y libertades referidos en el artículo
53, 2», y ese apartado solo hace amparable del art. 30 la objeción de conciencia del apartado 2: la
competencia del Tribunal y lo amparable coinciden apartado a apartado, de modo que el art. 30.2 entra y
el art. 30.1 —el servicio militar— no. (Una versión anterior del modelo del Título IX trabajaba con el
artículo entero y metía el art. 30.1; no era una fricción del texto sino un desajuste del modelo,
corregido.) -/
theorem el_amparo_del_161_es_el_del_53_2 :
    TituloIX.AmparoProtege { articulo := 30, apartado := some 2 } = true ∧
      TituloIX.AmparoProtege { articulo := 30, apartado := some 1 } = false := by
  decide

/-! ## Decreto-ley, derechos y ley orgánica (arts. 53.1, 81.1 y 86.1) -/

/-- Un artículo de la Sección 1.ª del Capítulo segundo está en ese capítulo. -/
theorem enCapitulo_si_enSeccion (a : Articulo) (t : Titulo) (c s : Nat)
    (h : a.enSeccion t c s = true) : a.enCapitulo t c = true := by
  cases hl : ubicacion a <;> simp_all [Articulo.enSeccion, Articulo.enCapitulo]

/-- Un artículo de una sección de un título está en ese título. -/
theorem enTitulo_si_enSeccion (a : Articulo) (t : Titulo) (c s : Nat)
    (h : a.enSeccion t c s = true) : a.enTitulo t = true := by
  cases hl : ubicacion a <;> simp_all [Articulo.enSeccion, Articulo.enTitulo]

/-- [CE 81.1] [CE 86.1] Una disposición que toca un artículo de la Sección 1.ª afecta a los derechos del
Título I con cualquiera de las dos lecturas del art. 86.1: el desarrollo de un derecho fundamental o de
una libertad pública está vedado al decreto-ley. -/
theorem seccion1_afecta_al_titulo_i (ca : TituloIII.Leyes.Criterios) (am : TituloIII.Leyes.Ambito)
    (h : am.articulos.any (fun a => a.enSeccion .i 2 1) = true) :
    am.AfectaDerechosDelTituloI ca := by
  obtain ⟨a, ha, hsec⟩ := List.any_eq_true.mp h
  unfold TituloIII.Leyes.Ambito.AfectaDerechosDelTituloI
  cases ca.tituloIEnteroEnElDecretoLey
  · exact List.any_eq_true.mpr ⟨a, ha, by simp [enCapitulo_si_enSeccion a .i 2 1 hsec]⟩
  · exact List.any_eq_true.mpr ⟨a, ha, enTitulo_si_enSeccion a .i 2 1 hsec⟩

/-- [CE 81.1] [CE 86.1] Una materia que el art. 81.1 reserva a ley orgánica por ser desarrollo de los
derechos fundamentales y de las libertades públicas no puede regularse por decreto-ley, y son dos razones
independientes: el art. 86.1 veda al decreto-ley afectar a los derechos del Título I y el decreto-ley no
es ley orgánica, de modo que no satisface la reserva del art. 81.1 aunque se convalidara. -/
theorem materia_organica_no_por_decreto_ley (d : TituloIII.Leyes.DecretoLey)
    (ca : TituloIII.Leyes.Criterios)
    (h : d.ambito.articulos.any (fun a => a.enSeccion .i 2 1) = true)
    (hg : d.ambito.regimenGeneralDeUnDerechoDelTituloI = true) :
    ¬ d.Permitido ca ∧ ¬ ReservaOrganica .decretoLey :=
  ⟨TituloIII.Leyes.decreto_ley_no_regula_el_titulo_i d ca
      (seccion1_afecta_al_titulo_i ca d.ambito h) hg,
   by decide⟩

/-- [CE 53.1] [CE 86.1] Lo que el art. 53.1 admite el art. 86.1 lo prohíbe: el decreto-ley tiene rango
de ley —que es lo que el art. 53.1 pide— y puede respetar el contenido esencial, y aun así no puede
regular el ejercicio de un derecho del Título I. -/
theorem lo_que_el_53_1_admite_el_86_1_lo_prohibe (d : TituloIII.Leyes.DecretoLey)
    (ca : TituloIII.Leyes.Criterios) (h : d.ambito.AfectaDerechosDelTituloI ca)
    (hg : d.ambito.regimenGeneralDeUnDerechoDelTituloI = true) :
    TieneRangoDeLey .decretoLey ∧ ¬ d.Permitido ca :=
  ⟨by decide, TituloIII.Leyes.decreto_ley_no_regula_el_titulo_i d ca h hg⟩

/-- Las dos reservas que pesan sobre la regulación del ejercicio de un derecho del Título I: la ley del
art. 53.1, que en todo caso ha de respetar el contenido esencial, y —si el derecho es de la Sección
1.ª— la ley orgánica del art. 81.1. -/
def RegulacionConforme (a : Articulo) (r : TituloI.Capitulo4.Regulacion) : Prop :=
  r.Valida ∧ (a.enSeccion .i 2 1 = true → r.norma = .leyOrganica)

instance (a : Articulo) (r : TituloI.Capitulo4.Regulacion) : Decidable (RegulacionConforme a r) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 53.1] [CE 81.1] Una ley ordinaria que respete el contenido esencial no regula el ejercicio de un
derecho de la Sección 1.ª: el art. 81.1 exige ley orgánica para su desarrollo, y el art. 53.1 no lo
suple. -/
theorem la_ley_ordinaria_no_desarrolla_la_seccion_1 (r : TituloI.Capitulo4.Regulacion)
    (a : Articulo) (ha : a.enSeccion .i 2 1 = true) (hn : r.norma ≠ .leyOrganica) :
    ¬ RegulacionConforme a r := by
  rintro ⟨-, h⟩
  exact hn (h ha)

/-- [CE 53.1] [CE 81.1] Y la ley orgánica tampoco basta si vacía el contenido esencial del derecho: las
dos reservas se cumplen a la vez o no se cumple ninguna. -/
theorem la_ley_organica_sin_contenido_esencial_tampoco (r : TituloI.Capitulo4.Regulacion)
    (a : Articulo) (hv : r.contenidoEsencial = false) : ¬ RegulacionConforme a r := by
  rintro ⟨h, -⟩
  have hc : r.contenidoEsencial = true := h.1
  rw [hv] at hc
  exact Bool.noConfusion hc

/-! ## Estados excepcionales y suspensión de derechos (arts. 55.1 y 116) -/

/-- [CE 55.1] [CE 116.2] En estado de alarma ningún derecho del art. 55.1 queda siquiera habilitado para
la suspensión: el precepto solo la permite cuando se acuerda el estado de excepción o de sitio, de modo
que declarar la alarma —el estado más leve y el único que el Gobierno declara sin autorización previa
del Congreso— no suspende nada, diga lo que diga el decreto. -/
theorem en_alarma_no_se_suspende_ningun_derecho (c : Coyuntura) (h : c.estado = some .alarma)
    (d : Derecho) : TituloI.Capitulo5.suspendibleEnCoyuntura c d = false := by
  simp [TituloI.Capitulo5.suspendibleEnCoyuntura, h]

/-- [CE 55.1] [CE 116.4] El art. 17.3 —información al detenido y asistencia de abogado— solo se suspende
en estado de sitio: la excepción que el art. 55.1 abre para el estado de excepción lo deja fuera, y las
garantías del detenido son el único derecho de la lista que solo cede en el estado que declara el
Congreso por mayoría absoluta. -/
theorem el_17_3_solo_se_suspende_en_el_estado_de_sitio (c : Coyuntura)
    (hd : TituloI.Capitulo5.suspendibleEnCoyuntura c { articulo := 17, apartado := some 3 } = true) :
    c.estado = some .sitio := by
  cases hc : c.estado with
  | none => simp [TituloI.Capitulo5.suspendibleEnCoyuntura, hc] at hd
  | some e =>
    cases e <;>
      simp_all [TituloI.Capitulo5.suspendibleEnCoyuntura, TituloI.Capitulo5.suspendibleEn,
        TituloI.Capitulo5.es17_3]

/-- [CE 55.1] [CE 116.5] Mientras un derecho es suspendible —lo que solo ocurre bajo los estados de
excepción o de sitio, que son los que habilitan la suspensión— no puede procederse a la disolución del
Congreso ni, con él, a la de las Cortes Generales: la prohibición del art. 116.5 dura todo el estado
bajo el que se suspende, y solo se salva la disolución que afecte únicamente al Senado. -/
theorem la_suspension_impide_disolver_el_congreso (c : Coyuntura) (d : Derecho)
    (hd : TituloI.Capitulo5.suspendibleEnCoyuntura c d = true) (dis : TituloV.Disolucion)
    (ho : dis.objeto ≠ .senado) : ¬ dis.PermitidaPorEstado c := by
  intro hP
  rcases hP with hsen | hnone
  · exact ho hsen
  · cases hc : c.estado with
    | none => simp [TituloI.Capitulo5.suspendibleEnCoyuntura, hc] at hd
    | some e => simp [hc] at hnone

/-- [CE 55.1] [CE 116.5] Bajo la suspensión de un derecho las Cámaras no solo no se disuelven: su
funcionamiento no puede interrumpirse, de modo que el Congreso que autorizó el estado de excepción o
declaró el de sitio sigue reunido mientras rige la suspensión. -/
theorem la_suspension_no_interrumpe_el_funcionamiento_de_las_camaras (c : Coyuntura) (d : Derecho)
    (hd : TituloI.Capitulo5.suspendibleEnCoyuntura c d = true) (cb : TituloV.CongresoBajoEstado)
    (hc : cb.estado = c.estado) (hi : cb.interrumpido = true) : ¬ cb.Conforme := by
  intro hconf
  have hne : c.estado ≠ none := by
    intro h0
    simp [TituloI.Capitulo5.suspendibleEnCoyuntura, h0] at hd
  rcases hconf.2.2 with h3 | h3
  · exact hne (by rw [← hc]; exact h3)
  · rw [hi] at h3
    exact Bool.noConfusion h3

/-! ## El recurso de amparo (arts. 53.2, 161.1 y 162.1) -/

/-- [CE 53.2] [CE 161.1] Todo precepto amparable por el art. 53.2 entra en la competencia que el art.
161.1.b atribuye al Tribunal Constitucional: el art. 14, los de la Sección 1.ª del Capítulo segundo y la
objeción de conciencia del art. 30.2. La competencia se mide por el derecho invocado y no por los casos
y formas con que la ley regula la admisión. -/
theorem lo_amparable_es_lo_que_conoce_el_tribunal (p : Precepto) (h : amparo p = true) :
    TituloIX.AmparoProtege p = true := h

/-- Solicitud de amparo con lo que exigen los tres preceptos que la regulan: el derecho invocado (art.
53.2), la legitimación (art. 162.1.b) y los casos y formas que la ley establece para la admisión (art.
161.1.b), junto con el agotamiento de la vía judicial previa que el art. 53.2 deja a la ley. -/
structure SolicitudDeAmparo where
  /-- [CE 53.2] Precepto que reconoce el derecho o libertad cuya violación se invoca. -/
  precepto : Precepto
  /-- [CE 162.1.b] Quien la interpone. -/
  sujeto : TituloIX.SujetoDelAmparo
  /-- [CE 161.1.b] ¿Concurren los casos y formas que la ley establece para la admisión? -/
  cumpleLosCasosYFormas : Bool := true
  /-- [CE 53.2] ¿Se ha agotado la vía judicial procedente? -/
  agotadaViaJudicial : Bool := true
  deriving Repr

/-- [CE 53.2] [CE 161.1.b] [CE 162.1.b] La solicitud de amparo procede si el derecho es amparable, el
sujeto está legitimado, concurren los casos y formas de la ley y se ha agotado la vía judicial. Las
cuatro condiciones son de preceptos distintos y ninguna suple a las otras. -/
def SolicitudDeAmparo.Procede (s : SolicitudDeAmparo) : Prop :=
  amparo s.precepto = true ∧ s.sujeto.PuedeInterponer ∧
    TituloIX.RecursoDeAmparo.Admisible ⟨s.precepto, s.cumpleLosCasosYFormas⟩ ∧
      s.agotadaViaJudicial = true

instance (s : SolicitudDeAmparo) : Decidable s.Procede :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [CE 53.2] [CE 161.1.b] [CE 162.1.b] Lo que procede no puede ser de una materia ajena al Tribunal: la
competencia del art. 161.1.b cubre todo lo que el art. 53.2 declara amparable, de modo que la
legitimación del art. 162.1.b y los casos y formas de la ley no amplían ni reducen el objeto. -/
theorem lo_que_procede_es_de_la_competencia_del_tribunal (s : SolicitudDeAmparo) (h : s.Procede) :
    TituloIX.RecursoDeAmparo.EsDeLaCompetenciaDelTribunal
      ⟨s.precepto, s.cumpleLosCasosYFormas⟩ :=
  lo_amparable_es_lo_que_conoce_el_tribunal s.precepto h.1

/-- [CE 53.2] [CE 162.1.b] Sin agotar la vía judicial no hay amparo, aunque el derecho sea amparable y el
sujeto esté legitimado: la subsidiariedad del art. 53.2 no la suple la legitimación del art. 162.1.b. -/
theorem sin_agotar_la_via_no_procede (s : SolicitudDeAmparo) (h : s.agotadaViaJudicial = false) :
    ¬ s.Procede := by
  rintro ⟨-, -, -, h4⟩
  rw [h] at h4
  exact Bool.noConfusion h4

/-- [CE 53.2] [CE 162.1.b] El Defensor del Pueblo pide amparo por la objeción de conciencia sin invocar
interés propio: la legitimación de su clase y la amparabilidad del art. 30.2 son de preceptos distintos y
concurren las dos. -/
theorem el_defensor_pide_amparo_por_la_objecion_de_conciencia :
    SolicitudDeAmparo.Procede
      { precepto := { articulo := 30, apartado := some 2 }, sujeto := ⟨.defensorDelPueblo, false⟩ } := by
  decide

/-- [CE 53.2] [CE 162.1.b] Ni el particular más legitimado tiene amparo por un principio rector: el art.
43.1 no está entre los derechos del art. 53.2, y la legitimación del art. 162.1.b no crea derechos
amparables. -/
theorem no_hay_amparo_por_un_principio_rector :
    ¬ SolicitudDeAmparo.Procede
      { precepto := { articulo := 43, apartado := some 1 },
        sujeto := ⟨.personaNatural, true⟩ } := by
  decide

/-- [CE 162.1] La legitimación del amparo no es la del recurso de inconstitucionalidad: el Defensor del
Pueblo está en las dos, el particular está en el amparo —con interés legítimo— y no en el recurso, y hay
sujetos que no están en ninguna. Los dos apartados del art. 162 no se leen uno por otro. -/
theorem la_legitimacion_del_amparo_no_es_la_del_recurso :
    PuedeInterponerRecurso .defensorDelPueblo ∧ ¬ PuedeInterponerRecurso .particular ∧
      TituloIX.SujetoDelAmparo.PuedeInterponer ⟨.defensorDelPueblo, false⟩ ∧
        ¬ TituloIX.SujetoDelAmparo.PuedeInterponer ⟨.otro, false⟩ := by
  decide

/-! ## Reforma constitucional y Corona (arts. 57, 168 y 169) -/

/-- [CE 168.1] Toda reforma que toque un artículo del Título II va por el procedimiento agravado: el
precepto protege el título entero, no solo el artículo del orden de sucesión, de modo que también la
Regencia (arts. 59 y 60) y el estatuto del Rey (arts. 56 y 61 a 65) exigen el art. 168. -/
theorem la_corona_va_por_el_procedimiento_agravado (p : TituloX.Propuesta)
    (h : p.articulos.any (fun a => a.enTitulo .ii) = true) : TituloX.procedimiento p = .agravado := by
  obtain ⟨a, ha, ht⟩ := List.any_eq_true.mp h
  have hprot : p.articulos.any TituloX.Protegido = true :=
    List.any_eq_true.mpr ⟨a, ha, by simp [TituloX.Protegido, ht]⟩
  simp [TituloX.procedimiento, hprot]

/-- [CE 57.5] [CE 168.1] La ley orgánica del art. 57.5 resuelve las abdicaciones, las renuncias y las
dudas del orden de sucesión, pero no puede cambiar el orden del art. 57.1: alterarlo es revisar el Título
II y exige el procedimiento agravado del art. 168, con el referéndum obligatorio del 168.3. -/
theorem la_ley_organica_del_57_5_no_cambia_el_orden (c : TituloII.CuestionSucesoria)
    (p : TituloX.Propuesta) (h : p.articulos = [57]) :
    TituloII.NormaResolutoria c = .leyOrganica ∧ TituloX.procedimiento p = .agravado := by
  refine ⟨rfl, la_corona_va_por_el_procedimiento_agravado p ?_⟩
  rw [h]
  decide

/-- [CE 169] [CE 116] No puede iniciarse una reforma constitucional bajo ninguno de los estados del art.
116 ni en tiempo de guerra: ni siquiera la alarma, el más leve y el único que el Gobierno declara sin
autorización previa del Congreso, deja abierta la iniciativa. -/
theorem no_se_inicia_una_reforma_bajo_ningun_estado (c : Coyuntura) (e : EstadoExcepcional)
    (h : c.estado = some e) : ¬ TituloX.PuedeIniciarseEn c := by
  unfold TituloX.PuedeIniciarseEn
  rw [h]
  simp

/-! ## Lagunas procedimentales -/

/-- Laguna: [CE 90.2] El precepto fija el plazo del Senado y los efectos del veto y de las enmiendas,
pero no dice qué ocurre si el Senado se pronuncia una vez vencido: ni la caducidad del acuerdo
extemporáneo ni la reapertura del plazo del Congreso tienen regla en el texto, que solo describe lo que
el Senado «puede» hacer «en el plazo de dos meses». El modelo no decide si el acuerdo tardío cuenta —lo
recibe como parámetro, y el valor que rige hoy lo pone el Reglamento del Senado, no la Constitución—,
pero sí fija cómo se lee cuando cuenta: el acuerdo conserva su contenido y se evalúa como si hubiera
llegado en plazo, de modo que un veto tardío con mayoría absoluta sigue siendo veto que hay que levantar
y no la nada que `Supera` ve en el acuerdo extemporáneo.
Caso: el Senado veta el día 62 de un plazo que vencía el 61: con `false` el texto se entendía
definitivamente aprobado el día 61, el veto llega tarde y el proyecto va al Rey; con `true` el veto vale
y, como lo apoya la mayoría absoluta y el Congreso no lo levantó, el proyecto no va al Rey.
Fuente: Reglamento del Senado, arts. 106.1 y 126 ter.4
(fuentes/es/BOE-A-1994-10830.md): «Si, en el plazo de dos meses, o el que resulte de aplicación, el
Senado no ha realizado ninguna de las anteriores actuaciones, el texto se entenderá definitivamente
aprobado»; STC 97/2002, FJ 5, que no priva de efectos al acuerdo del Senado por el solo hecho de llegar
vencido el plazo; Sinopsis del art. 90
(https://constitucion.congreso.es/detalle-articulo?numero=90), que no trata el acuerdo tardío. -/
def llegaAlReyConAcuerdoTardio (valeElAcuerdoTardio : Bool)
    (i : TituloIII.Leyes.IntervencionSenado) (dosMeses : Nat) : Prop :=
  if valeElAcuerdoTardio then { i with dias := dosMeses }.Supera dosMeses else i.Supera dosMeses

instance (b : Bool) (i : TituloIII.Leyes.IntervencionSenado) (n : Nat) :
    Decidable (llegaAlReyConAcuerdoTardio b i n) := by
  unfold llegaAlReyConAcuerdoTardio
  cases b <;> infer_instance

/-- El veto del Senado del día 62 de un plazo de 61 días: aprobado por mayoría absoluta, llega cuando el
plazo ha vencido. -/
def vetoTardioDelSenado : TituloIII.Leyes.IntervencionSenado :=
  { dias := 62, acuerdo := .veto, votacionVeto := { miembros := 265, aFavor := 140, enContra := 125 } }

/-- Con la regla de que el acuerdo tardío no vale, el proyecto va al Rey ([CE 90.2]): el texto estaba
definitivamente aprobado el día 61 y el veto del 62 ya no cuenta. -/
example : llegaAlReyConAcuerdoTardio false vetoTardioDelSenado 61 := by decide

/-- Contado el acuerdo tardío como llegado en plazo, el mismo veto impide la sanción: tiene la mayoría
absoluta del Senado y el Congreso no lo ha levantado, así que el proyecto no va al Rey ([CE 90.2]). -/
example : ¬ llegaAlReyConAcuerdoTardio true vetoTardioDelSenado 61 := by decide

/-- Un veto tardío que no alcanza la mayoría absoluta no detiene nada con ninguna de las dos lecturas:
lo que la regla del acuerdo tardío cambia es el destino del veto que sí la alcanza ([CE 90.2]). -/
example : llegaAlReyConAcuerdoTardio true
    { dias := 62, acuerdo := .veto
      votacionVeto := { miembros := 265, aFavor := 130, enContra := 135 } } 61 := by
  decide

/-- Laguna: [CE 168.1] [CE 167.1] El art. 168.1 protege el Título preliminar, la Sección 1.ª del
Capítulo segundo y el Título II, y no el Título X: reformar el propio art. 168 para sacar de la lista una
de esas partes va, según el texto, por el art. 167, y el art. 168 no dice nada de sí mismo. La
Constitución no cierra esa «doble reforma»: el modelo no tiene texto reformado, porque
`TituloX.procedimiento` se evalúa siempre sobre la Constitución vigente, de modo que el hueco se muestra
pasando como parámetro la protección que quedaría tras la primera reforma.
Caso: reformado el art. 168 para desproteger el Título II, la reforma de la Corona (art. 57) se aprueba
por tres quintos y sin referéndum obligatorio, y en dos pasos se elude la protección que el art. 168.1
quería para el Título II.
Fuente: Sinopsis del art. 168 (https://constitucion.congreso.es/detalle-articulo?numero=168): la lectura
literal lleva al art. 167 y parte de la doctrina lo ha tildado de «fraude legal por ir contra el espíritu
de la Constitución», sin que la Sinopsis cite ninguna STC ni dictamen del Consejo de Estado. -/
def procedimientoTrasReformarEl168 (tituloIIProtegido : Bool) (p : TituloX.Propuesta) :
    TituloX.Procedimiento :=
  if tituloIIProtegido then TituloX.procedimiento p
  else if p.total || p.articulos.any (fun a => a.enTitulo .preliminar || a.enSeccion .i 2 1) then
    .agravado
  else .ordinario

/-- Con el Título II todavía protegido, reformar el art. 57 exige el art. 168 ([CE 168.1]). -/
example : procedimientoTrasReformarEl168 true { articulos := [57] } = .agravado := by decide

/-- Desprotegido el Título II por una primera reforma del art. 168, la misma reforma del art. 57 cabe por
el art. 167: el hueco cambia el resultado ([CE 167.1], [CE 168.1]). -/
example : procedimientoTrasReformarEl168 false { articulos := [57] } = .ordinario := by decide

/-- Laguna: [CE 155.1] El precepto exige «previo requerimiento al Presidente de la Comunidad Autónoma y,
en el caso de no ser atendido», la aprobación del Senado por mayoría absoluta, pero no fija plazo al
requerimiento ni exige esperar un tiempo a la respuesta: nada impide, según el texto, adoptar las medidas
el mismo día del requerimiento. El modelo recibe el plazo como parámetro, porque la Constitución no lo da,
y lo lee como el plazo que tiene la Comunidad para atender: habilitado el supuesto, la coacción procede
una vez transcurrido, no antes.
Caso: con plazo cero, el Gobierno requiere el día 100, adopta las medidas ese mismo día y la coacción es
habilitada; con un plazo de tres días, las medidas del día 102 no proceden y las del 104, sí.
Fuente: texto del art. 155.1 y Sinopsis del art. 155
(https://constitucion.congreso.es/detalle-articulo?numero=155), que no fija plazo al requerimiento. -/
def CoaccionEnPlazo (plazoParaAtender : Nat) (r : TituloVIII.Coaccion) (requerido medidas : Dia) :
    Prop :=
  r.Habilitada ∧ AlMenosDias requerido medidas plazoParaAtender

instance (n : Nat) (r : TituloVIII.Coaccion) (a b : Dia) : Decidable (CoaccionEnPlazo n r a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Requerimiento del día 100 y medidas del mismo día, con plazo cero: el art. 155.1 no lo impide
([CE 155.1]). -/
example : CoaccionEnPlazo 0 TituloVIII.coaccionDePrueba 100 100 := by decide

/-- Con un plazo de tres días, las medidas del día 102 son prematuras: el requerimiento no ha vencido
([CE 155.1]). -/
example : ¬ CoaccionEnPlazo 3 TituloVIII.coaccionDePrueba 100 102 := by decide

/-- Vencido el plazo de tres días, las medidas del día 104 sí proceden ([CE 155.1]). -/
example : CoaccionEnPlazo 3 TituloVIII.coaccionDePrueba 100 104 := by decide

/-- Laguna: [CE 116.2] El precepto fija un plazo máximo de quince días a la declaración del estado de
alarma y exige autorización del Congreso para prorrogar «dicho plazo», pero no fija plazo máximo a la
prórroga, y la ley orgánica que lo desarrolla tampoco: deja al Congreso «el alcance y las condiciones
vigentes durante la prórroga», sin cifra. El modelo no inventa un tope y recibe los días de la prórroga
como parámetro.
Caso: una alarma declarada por quince días y prorrogada noventa más dura ciento cinco días y no
incumple ninguna cifra del art. 116.2, porque el texto no da ninguna para la prórroga.
Fuente: texto del art. 116.2 y LO 4/1981, art. 6.2 (fuentes/es/BOE-A-1981-12774.md): «Sólo se podrá
prorrogar con autorización expresa del Congreso de los Diputados, que en este caso podrá establecer el
alcance y las condiciones vigentes durante la prórroga»; Sinopsis del art. 116
(https://constitucion.congreso.es/detalle-articulo?numero=116). -/
def duracionDeLaAlarmaConProrroga (diasDeLaProrroga : Nat) (a : TituloV.Alarma) : Nat :=
  a.duracion + diasDeLaProrroga

/-- Declaración de quince días y prórroga de otros quince: treinta ([CE 116.2]). -/
example : duracionDeLaAlarmaConProrroga 15 ⟨true, 15, true, true⟩ = 30 := by decide

/-- La misma declaración, prorrogada noventa días, dura ciento cinco y sigue siendo conforme con el art.
116.2, que no pone tope a la prórroga ([CE 116.2]). -/
example : (⟨true, 15, true, true⟩ : TituloV.Alarma).Conforme ∧
    duracionDeLaAlarmaConProrroga 90 ⟨true, 15, true, true⟩ = 105 := by
  decide

/-- Laguna: [CE 99.5] El precepto manda disolver cuando «transcurrido el plazo de dos meses ... ningún
candidato hubiere obtenido la confianza», pero no dice qué pasa con la investidura que llega después: ni
si vale, ni si deja sin efecto la disolución ya acordada. El modelo tiene que recibir la regla, porque el
texto no la da.
Caso: primera votación el día 0, plazo de dos meses vencido el día 59 y confianza obtenida el día 61: con
`true` hay Presidente y no procede disolver; con `false` no lo hay al vencer el plazo y el art. 99.5 manda
disolver.
Fuente: texto del art. 99.5 y Sinopsis del art. 99
(https://constitucion.congreso.es/detalle-articulo?numero=99), que no resuelve el caso de la investidura
posterior al vencimiento; Reglamento del Congreso, art. 172.2
(fuentes/es/BOE-A-1982-5196.md), que fija los dos meses desde la primera votación de investidura. -/
def hayPresidenteAlVencerElPlazo (laInvestiduraTardiaVale : Bool) (pr : TituloIV.Proceso)
    (cal : Calendario) (hoy : Dia) : Prop :=
  if laInvestiduraTardiaVale then
    pr.propuestas.any (fun p => decide (p.ConfianzaHasta {} hoy)) = true
  else
    pr.propuestas.any (fun p => decide (p.ConfianzaHasta {} (pr.finDelPlazoDeInvestidura cal))) = true

instance (b : Bool) (pr : TituloIV.Proceso) (cal : Calendario) (hoy : Dia) :
    Decidable (hayPresidenteAlVencerElPlazo b pr cal hoy) := by
  unfold hayPresidenteAlVencerElPlazo
  cases b <;> infer_instance

/-- Con la investidura tardía por válida, el candidato investido el día 61 es Presidente aunque el plazo
de dos meses venciera el 59 ([CE 99.5]). -/
example : hayPresidenteAlVencerElPlazo true TituloIV.procesoConConfianzaFueraDePlazo
    TituloIV.deFechaAFecha 61 := by decide

/-- Sin contarla, al vencer el plazo no había Presidente: el mismo proceso da el resultado contrario ([CE
99.5]). -/
example : ¬ hayPresidenteAlVencerElPlazo false TituloIV.procesoConConfianzaFueraDePlazo
    TituloIV.deFechaAFecha 61 := by decide

/-! ## Propuestas para el núcleo

Atendida:
* `Nucleo/Derechos.lean` ya tiene `amparo` y `preferenteYSumario`, que es lo que permite que el Título IX
  y el Título I coincidan en el objeto del amparo sin duplicar la lista.

Pendientes:
* `fundamentales` y `delTituloI` —los dos conjuntos de artículos del Título I que el texto nombra con
  palabras— los usan el Título III (arts. 81 y 86), el Título I (art. 53) y el Título X (art. 168), de
  modo que encajan en `Nucleo/`; hoy viven aquí porque solo este módulo los compara.
* `EstadoExcepcional` está en `Nucleo/Excepcion.lean` y las declaraciones de los estados en el Título V:
  un `Nucleo/Estados.lean` con la declaración y el estado que produce permitiría que la suspensión del
  art. 55.1 se calculara desde la declaración del art. 116 y no solo desde el `Coyuntura`, que es la
  simplificación que este módulo declara.
* `SolicitudDeAmparo` reúne el derecho (art. 53.2), la legitimación (art. 162.1.b) y la admisión (art.
  161.1.b): si el Título IX llega a necesitar la solicitud completa, el tipo debería subir al núcleo junto
  a `amparo`.
-/

end LeyEspanola.CE.Integracion
