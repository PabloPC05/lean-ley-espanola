import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.ET.SuspensionYExcedencias

/-!
# Estatuto de los Trabajadores. Suspensión con reserva de puesto y permiso parental (arts. 48 y 48 bis)

Texto de partida: texto refundido de la Ley del Estatuto de los Trabajadores, aprobado por el Real
Decreto Legislativo 2/2015, de 23 de octubre, en el texto consolidado del BOE a 4 de diciembre de
2026 (`fuentes/es/BOE-A-2015-11430.md`), obtenido con
`python3 scripts/norma.py articulo 48 48bis --norma fuentes/es/BOE-A-2015-11430.md --sigla ET`.

Se formaliza:
* la reincorporación al puesto reservado al cesar la causa legal, que vale para todos los supuestos
  del art. 45.1 salvo las letras a) y b), en que se está a lo pactado ([ET 48.1]);
* la subsistencia de la suspensión con reserva durante dos años desde la resolución que declara la
  incapacidad permanente revisable por mejoría y mientras se resuelven los ajustes razonables o el
  cambio de puesto del art. 49.1.n) ([ET 48.2]);
* la reincorporación en el plazo máximo de treinta días naturales desde la cesación en el cargo
  público representativo o en las funciones sindicales de ámbito provincial o superior ([ET 48.3]);
* el nacimiento: veinte semanas para la madre biológica y para el progenitor distinto, treinta y
  cuatro en monoparentalidad, repartidas en seis obligatorias inmediatas al parto y a jornada
  completa, once (veintidós) hasta los doce meses y tres (seis) hasta los ocho años, con la
  anticipación de hasta cuatro semanas de la madre biológica, el preaviso de quince días, el régimen
  de jornada parcial por acuerdo, el límite a la simultaneidad de los dos progenitores, el cómputo
  desde el alta hospitalaria con exclusión de las seis semanas, la ampliación por hospitalización de
  más de siete días con máximo de trece semanas, el fallecimiento del hijo y el de un progenitor y la
  inclusión de las personas trans gestantes ([ET 48.4]);
* la adopción, la guarda con fines de adopción y el acogimiento, con las mismas veinte o treinta y
  cuatro semanas, los mismos tres bloques, la prohibición de que un mismo menor dé varios periodos a
  la misma persona y el inicio hasta cuatro semanas antes de la resolución en la adopción
  internacional ([ET 48.5]);
* las ampliaciones por discapacidad del hijo y por nacimiento, adopción, guarda o acogimiento
  múltiple: dos semanas, una por persona progenitora, por cada hijo distinto del primero, con las dos
  completas para la persona que es única progenitora ([ET 48.6]);
* el final de la suspensión por riesgo durante el embarazo y por riesgo durante la lactancia natural
  ([ET 48.7]);
* la suspensión por decisión de la trabajadora víctima de violencia de género o sexual: seis meses
  iniciales, prórrogas judiciales de tres meses y máximo de dieciocho ([ET 48.8]);
* las mejoras de las condiciones de trabajo durante la suspensión de los apartados 4 a 8 ([ET 48.9]);
* el permiso parental por cuidado de hijo, hija o menor acogido durante más de un año hasta los ocho
  años: ocho semanas continuas o discontinuas, a tiempo completo o parcial, derecho individual no
  transferible, comunicación con diez días o los del convenio salvo fuerza mayor y aplazamiento
  empresarial motivado por escrito y con alternativa igual de flexible ([ET 48bis.1], [ET 48bis.2]).

Nota de redacción: el texto consolidado ya no es el de 2015. Los apartados 4 y 5 los han modificado
el art. 1 del Real Decreto-ley 9/2025, de 29 de julio (que llevó la suspensión a veinte semanas y
añadió el supuesto de monoparentalidad con treinta y cuatro) y el art. 1.3 del Real Decreto-ley
42/2026, de 24 de noviembre; el apartado 2, el art. 1.1 de la Ley 2/2025, de 29 de abril; el apartado
6, el art. 127.6 del Real Decreto-ley 5/2023, de 28 de junio, que también añadió el art. 48 bis
(art. 127.7); el párrafo final del apartado 4, la disposición final 14.8 de la Ley 4/2023, de 28 de
febrero. La Sentencia del Tribunal Constitucional 140/2024, de 6 de noviembre, declaró
inconstitucional el apartado 4 en su redacción anterior sin nulidad, de modo que la formalización
sigue el texto consolidado vigente. El apartado 10 que el Real Decreto-ley 6/2019 suprimió no existe:
el artículo tiene nueve apartados.

No formalizado (y por qué):
- [ET 48.4] no formalizado en parte: el párrafo cuarto remite la ampliación por hospitalización a «los
  términos en que reglamentariamente se desarrolle» y los párrafos sobre jornada parcial, a «lo que
  se determine reglamentariamente»; el modelo comprueba el máximo legal de trece semanas y la
  exigencia de acuerdo, no el contenido de ese desarrollo reglamentario, que el texto no fija.
- [ET 48.5] no formalizado en parte: la misma remisión reglamentaria para la jornada parcial de los
  bloques b) y c); lo que el precepto fija —duración, bloques, individualidad y cómputo— sí se
  formaliza.
- [ET 48bis.1] no formalizado en parte: el disfrute a tiempo parcial se remite a «lo establecido
  reglamentariamente»; el modelo toma el régimen reglamentario como dato y comprueba el máximo de
  ocho semanas, la edad y el vínculo.
- [ET 48bis.2] no formalizado en parte: el «período razonable» de aplazamiento y las «necesidades
  organizativas de la empresa» no tienen cifra ni criterio en el texto; el modelo recibe el plazo
  como parámetro y comprueba los extremos que sí fija (justificación escrita y alternativa igual de
  flexible).

Simplificaciones:
* Las semanas se convierten en días con el factor siete cuando hay que comparar fechas (seis semanas
  son cuarenta y dos días y trece semanas, noventa y uno).
  Caso: una hospitalización de cien días amplía la suspensión noventa y un días, no cien.
  Fuente: art. 48.4, párrafos tercero y cuarto, que cuenta en semanas y en días a la vez.
* El preaviso de quince días del art. 48.4 y el de diez días del art. 48 bis se cuentan como días
  naturales, que es la unidad que usan ambos preceptos al no distinguir.
  Caso: comunicación el 1 de junio: habilita el disfrute desde el 16 de junio con quince días y desde
  el 11 con diez.
  Fuente: arts. 48.4, párrafo undécimo, y 48bis.2, párrafo segundo, que dicen «días» y no «días
  hábiles», a diferencia del art. 48.3, que dice «días naturales».
* El catálogo de causas de suspensión no se repite aquí: se toma el del art. 45.1 formalizado en
  `LeyEspanola.ET.SuspensionYExcedencias` (`CausaSuspension`).
  Caso: una excedencia forzosa (letra k) da derecho a la reincorporación sin necesidad de pacto.
  Fuente: arts. 45.1 y 48.1, que remite al primero letra por letra.
* El art. 48.4 no dice qué ocurre con los hechos causantes anteriores a la entrada en vigor del Real
  Decreto-ley 9/2025: el modelo aplica el texto consolidado a todo hecho causante, y la disposición
  transitoria única de ese real decreto-ley, que el BOE advierte, no se reproduce.
  Caso: un nacimiento de 2024 se mide con veinte semanas en el modelo, aunque su régimen transitorio
  sea el anterior.
  Fuente: nota editorial del BOE al art. 48: «Téngase en cuenta la disposición transitoria única del
  citado Real Decreto-ley en cuanto a la aplicación a hechos causantes anteriores a la entrada en
  vigor».

Interpretaciones:
* El art. 48.4, párrafo cuarto, amplía la suspensión «en tantos días como el nacido se encuentre
  hospitalizado»: ¿todos los días o solo los que exceden de los siete que abren la ampliación? Se
  adopta la lectura literal, todos los días, y la otra queda en
  `Criterios.laAmpliacionDescuentaLosPrimerosSieteDias`.
  Caso: neonato hospitalizado treinta días: la suspensión se amplía treinta días, no veintitrés.
  Fuente: art. 48.4, párrafo cuarto, que condiciona la ampliación a una hospitalización «por un
  periodo superior a siete días» y luego la mide por «tantos días como el nacido se encuentre
  hospitalizado».
* El art. 48.4.b) y el art. 48.5.b) sitúan el bloque voluntario «hasta que el hijo o la hija cumpla
  doce meses» y «dentro de los doce meses siguientes»: ¿la semana ha de caber entera en la ventana o
  basta con que empiece dentro? Se adopta lo primero, y lo segundo queda en
  `Criterios.laSemanaEnteraDentroDeLaVentana`.
  Caso: el hijo cumple doce meses el 20 de junio y la última semana empieza el 15: no cabe entera.
  Fuente: arts. 48.4.b) y 48.5.b), que fijan el término del periodo y no el de cada semana.
* El art. 48.4, párrafo quinto, mantiene el periodo de suspensión tras el fallecimiento del hijo
  «salvo que, una vez finalizadas las seis semanas de descanso obligatorio, se solicite la
  reincorporación»: ¿las seis semanas siguen siendo obligatorias después del fallecimiento? Se adopta
  que sí, y la otra lectura queda en
  `Criterios.trasElFallecimientoLasSeisSemanasSiguenSiendoObligatorias`.
  Caso: fallece el hijo a los diez días: la madre biológica no puede reincorporarse antes de la sexta
  semana.
  Fuente: art. 48.4, párrafos quinto y séptimo, letra a), que declara las seis semanas obligatorias y
  solo permite la reincorporación «una vez finalizadas».

Dudas:
* El art. 48bis.1 sitúa el final del permiso en «el momento en que el menor cumpla ocho años»: el
  modelo mide años cumplidos y exige que no los haya cumplido, de modo que el mismo día del octavo
  cumpleaños queda fuera. El texto no dice si ese día se incluye.
  Caso: permiso de dos semanas que empieza siete días antes del octavo cumpleaños: el modelo lo
  rechaza.
  Fuente: art. 48bis.1, párrafo primero.
* El art. 48bis.2 permite a la empresa aplazar el permiso por «un período razonable» sin cifra: el
  modelo lo recibe como parámetro (`periodoRazonable`) y comprueba solo que exista motivación escrita
  y alternativa igual de flexible.
  Caso: aplazamiento de tres meses con escrito y alternativa: conforme en el modelo; de un año sin
  escrito, no.
  Fuente: art. 48bis.2, párrafo tercero.

Fricciones:
* El art. 48.4, párrafo tercero, excluye del cómputo desde el alta «las seis semanas posteriores al
  parto, de suspensión obligatoria del contrato de la madre biológica», pero la misma regla se ofrece
  «a instancia de la madre biológica o del otro progenitor» y la letra a) del apartado 4 declara
  obligatorias esas seis semanas para el contrato de cada progenitor: el modelo aplica la exclusión a
  los dos contratos y no solo al de la madre biológica.
  Caso: alta hospitalaria en la semana dos: en ambos contratos el cómputo arranca en la semana seis.
  Fuente: art. 48.4, párrafos tercero y séptimo, letra a).
* El art. 48.4.c) y el art. 48.5.c) agotan su bloque «hasta que el hijo o la hija cumpla los ocho
  años» y el art. 48bis.1 sitúa el permiso parental en el mismo límite de edad: son derechos
  distintos y acumulables sobre el mismo menor, de modo que a los ocho años coinciden el final de
  tres semanas de suspensión y el de ocho semanas de permiso.
  Caso: hijo de siete años: caben tres semanas del bloque c) y ocho del permiso parental.
  Fuente: arts. 48.4.c), 48.5.c) y 48bis.1.

Lagunas:
* El art. 48.4 no dice qué ocurre si el neonato fallece antes de las seis semanas: el párrafo quinto
  mantiene el periodo y exige esperar a las seis semanas para reincorporarse, pero no aclara si el
  periodo se extingue con el fallecimiento ni qué pasa con las semanas de los bloques b) y c).
  Caso: fallecimiento en la semana dos: el modelo mantiene las seis semanas y no se pronuncia sobre
  el resto.
  Fuente: art. 48.4, párrafo quinto.
* El art. 48.4 exige «previo acuerdo entre la empresa y la persona trabajadora» para el disfrute a
  jornada parcial de los bloques b) y c) y no dice qué ocurre si no hay acuerdo; el modelo lo trata
  como requisito de conformidad y no fija consecuencia.
  Caso: solicitud a jornada parcial sin acuerdo: incumple el precepto.
  Fuente: art. 48.4, párrafo undécimo.
-/
namespace LeyEspanola.ET.NacimientoYPermisoParental

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 48.4, párrafo cuarto: la ampliación es de «tantos días como el nacido se encuentre
  hospitalizado». `false` = todos los días de hospitalización (lectura adoptada, la literal); `true`
  = solo los que exceden de los siete que abren la ampliación.
  Caso: neonato hospitalizado treinta días: con `false` se amplía treinta días; con `true`,
  veintitrés.
  Fuente: art. 48.4, párrafo cuarto, que no distingue. -/
  laAmpliacionDescuentaLosPrimerosSieteDias : Bool := false
  /-- Arts. 48.4.b) y 48.5.b): la semana del bloque voluntario, ¿ha de caber entera en los doce meses
  o basta con que empiece dentro? `true` = entera (lectura adoptada); `false` = basta el inicio.
  Caso: el hijo cumple doce meses el 20 de junio y la última semana empieza el 15: con `true` no
  cabe; con `false`, sí.
  Fuente: arts. 48.4.b) y 48.5.b), que fijan el término del periodo y no el de cada semana. -/
  laSemanaEnteraDentroDeLaVentana : Bool := true
  /-- Art. 48.4, párrafo quinto: tras el fallecimiento del hijo, ¿siguen siendo obligatorias las seis
  semanas? `true` = sí, y la reincorporación solo cabe una vez finalizadas (lectura adoptada);
  `false` = el fallecimiento libera antes.
  Caso: fallecimiento a los diez días: con `true` la madre biológica espera a la sexta semana; con
  `false`, puede reincorporarse de inmediato.
  Fuente: art. 48.4, párrafos quinto y séptimo, letra a). -/
  trasElFallecimientoLasSeisSemanasSiguenSiendoObligatorias : Bool := true

/-! ## Art. 48.1. Reincorporación al puesto reservado -/

/-- [ET 48.1] Los dos supuestos del art. 45.1 en que la reincorporación se rige por lo pactado: el
mutuo acuerdo (letra a) y las causas consignadas válidamente en el contrato (letra b). -/
def EstaraALoPactado (c : CausaSuspension) : Prop :=
  c = .mutuoAcuerdo ∨ c = .consignadaEnElContrato

instance (c : CausaSuspension) : Decidable (EstaraALoPactado c) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 48.1] El cese de la causa legal de suspensión y lo que se pactó sobre la vuelta al puesto. -/
structure FinDeLaSuspension where
  causa : CausaSuspension
  /-- Lo pactado sobre la reincorporación; solo cuenta en los supuestos de las letras a) y b) del
  art. 45.1. -/
  pactoDeVuelta : Bool := false
  deriving Repr, DecidableEq

/-- [ET 48.1] Al cesar la causa legal, la persona trabajadora tiene derecho a la reincorporación al
puesto reservado en todos los supuestos del art. 45.1 salvo los de las letras a) y b), en que se está
a lo pactado. -/
def FinDeLaSuspension.ReincorporacionDebida (f : FinDeLaSuspension) : Prop :=
  f.pactoDeVuelta = true ∨ ¬ EstaraALoPactado f.causa

instance (f : FinDeLaSuspension) : Decidable f.ReincorporacionDebida :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 48.1] Quien cesa por excedencia forzosa vuelve al puesto reservado sin necesidad de pacto. -/
example : ({ causa := .excedenciaForzosa, pactoDeVuelta := false } : FinDeLaSuspension).ReincorporacionDebida := by
  decide

/-- [ET 48.1] Quien cesa por nacimiento vuelve al puesto reservado aunque nada se haya pactado. -/
example : ({ causa := .nacimientoAdopcionGuardaOAcogimiento, pactoDeVuelta := false } :
    FinDeLaSuspension).ReincorporacionDebida := by decide

/-- [ET 48.1] En el mutuo acuerdo, sin pacto de vuelta, no hay derecho a la reincorporación. -/
example : ¬ ({ causa := .mutuoAcuerdo, pactoDeVuelta := false } : FinDeLaSuspension).ReincorporacionDebida := by
  decide

/-- [ET 48.1] En el mutuo acuerdo con pacto de vuelta, sí lo hay. -/
example : ({ causa := .mutuoAcuerdo, pactoDeVuelta := true } : FinDeLaSuspension).ReincorporacionDebida := by
  decide

/-- [ET 48.1] En las causas consignadas en el contrato, sin pacto de vuelta, tampoco. -/
example : ¬ ({ causa := .consignadaEnElContrato, pactoDeVuelta := false } :
    FinDeLaSuspension).ReincorporacionDebida := by decide

/-- [ET 48.1] La reserva legal no depende de lo pactado: fuera de las letras a) y b) del art. 45.1 el
derecho existe aunque nada se haya pactado. -/
theorem la_reserva_legal_no_depende_del_pacto (f : FinDeLaSuspension)
    (h : ¬ EstaraALoPactado f.causa) : f.ReincorporacionDebida := Or.inr h

/-- [ET 48.1] Y en las letras a) y b) el pacto es la única fuente del derecho: sin él no hay
reincorporación. -/
theorem sin_pacto_no_hay_reincorporacion (f : FinDeLaSuspension) (h : EstaraALoPactado f.causa)
    (hp : f.pactoDeVuelta = false) : ¬ f.ReincorporacionDebida := by
  intro hd
  rcases hd with hd | hd
  · rw [hp] at hd
    exact Bool.noConfusion hd
  · exact hd h

/-- [ET 48.1] Solo dos de las quince causas del art. 45.1 quedan a lo pactado: la reserva del puesto
es legal en las trece restantes. -/
theorem sólo_dos_causas_quedan_al_pacto (c : CausaSuspension) (h1 : c ≠ .mutuoAcuerdo)
    (h2 : c ≠ .consignadaEnElContrato) : ¬ EstaraALoPactado c := by
  intro h
  rcases h with h | h
  · exact h1 h
  · exact h2 h

/-! ## Art. 48.2. Incapacidad permanente revisable y ajustes razonables -/

/-- Grados de incapacidad permanente que el art. 48.2 toma en cuenta. -/
inductive GradoDeIncapacidad where
  /-- Incapacidad permanente total para la profesión habitual. -/
  | totalParaLaProfesionHabitual
  /-- Incapacidad permanente absoluta para todo trabajo. -/
  | absolutaParaTodoTrabajo
  /-- Gran incapacidad. -/
  | granIncapacidad
  /-- Cualquier otro grado: no abre el art. 48.2. -/
  | otro
  deriving Repr, DecidableEq

/-- Vía por la que subsiste la suspensión con reserva de puesto ([ET 48.2]). -/
inductive ViaDeSubsistencia where
  /-- Párrafo primero: la incapacidad permanente es previsiblemente revisable por mejoría. -/
  | revisionPorMejoria
  /-- Párrafo segundo: se están resolviendo los ajustes razonables o el cambio a un puesto vacante y
  disponible del art. 49.1.n). -/
  | ajustesDel49punto1n
  deriving Repr, DecidableEq

/-- [ET 48.2] Situación de quien ha visto extinguirse la incapacidad temporal con declaración de
incapacidad permanente. -/
structure SituacionDeIncapacidad where
  grado : GradoDeIncapacidad
  via : ViaDeSubsistencia
  /-- A juicio del órgano de calificación, la situación será previsiblemente objeto de revisión por
  mejoría que permita la reincorporación al puesto de trabajo. -/
  revisablePorMejoria : Bool := false
  /-- Meses transcurridos desde la resolución que declara la incapacidad permanente. -/
  mesesDesdeLaResolucion : Nat := 0
  deriving Repr, DecidableEq

/-- [ET 48.2] Duración de la reserva del párrafo primero, en años, desde la fecha de la resolución
por la que se declara la incapacidad permanente. -/
def aniosDeReservaPorRevision : Nat := 2

/-- [ET 48.2] Meses equivalentes a los dos años del párrafo primero, para comparar con
`mesesDesdeLaResolucion`. -/
def mesesDeReservaPorRevision : Nat := aniosDeReservaPorRevision * 12

/-- [ET 48.2] La suspensión subsiste con reserva de puesto cuando la incapacidad es de los grados
enumerados y, por la vía de la revisión, es previsiblemente revisable por mejoría; por la vía de los
ajustes del art. 49.1.n) no se exige la revisión, porque lo que la sostiene es que el ajuste o el
cambio de puesto están por resolver. -/
def SituacionDeIncapacidad.SubsisteLaSuspension (s : SituacionDeIncapacidad) : Prop :=
  s.grado ≠ .otro ∧
    match s.via with
    | .revisionPorMejoria => s.revisablePorMejoria = true
    | .ajustesDel49punto1n => True

instance (s : SituacionDeIncapacidad) : Decidable s.SubsisteLaSuspension := by
  unfold SituacionDeIncapacidad.SubsisteLaSuspension
  cases s.via <;> infer_instance

/-- [ET 48.2] Duración de la reserva: dos años desde la resolución en la vía de la revisión; en la
del art. 49.1.n), el tiempo en que se resuelven los ajustes o el cambio de puesto, que el texto no
cifra y el modelo recibe como parámetro. -/
def SituacionDeIncapacidad.DentroDeLaReserva (s : SituacionDeIncapacidad)
    (mesesDel49punto1n : Nat) : Prop :=
  match s.via with
  | .revisionPorMejoria => s.mesesDesdeLaResolucion ≤ mesesDeReservaPorRevision
  | .ajustesDel49punto1n => s.mesesDesdeLaResolucion ≤ mesesDel49punto1n

instance (s : SituacionDeIncapacidad) (meses : Nat) : Decidable (s.DentroDeLaReserva meses) := by
  unfold SituacionDeIncapacidad.DentroDeLaReserva
  cases s.via <;> infer_instance

/-- [ET 48.2] Dos años son veinticuatro meses: la reserva del párrafo primero. -/
example : mesesDeReservaPorRevision = 24 := by decide

/-- [ET 48.2] Una incapacidad permanente total revisable por mejoría mantiene la reserva a los veinte
meses de la resolución. -/
example : ({ grado := .totalParaLaProfesionHabitual, via := .revisionPorMejoria
             revisablePorMejoria := true, mesesDesdeLaResolucion := 20 } :
    SituacionDeIncapacidad).SubsisteLaSuspension := by decide

/-- [ET 48.2] La misma situación a los treinta meses ya no está dentro de la reserva. -/
example : ¬ ({ grado := .totalParaLaProfesionHabitual, via := .revisionPorMejoria
               revisablePorMejoria := true, mesesDesdeLaResolucion := 30 } :
    SituacionDeIncapacidad).DentroDeLaReserva 3 := by decide

/-- [ET 48.2] Sin revisión por mejoría, la suspensión no subsiste por el párrafo primero. -/
example : ¬ ({ grado := .granIncapacidad, via := .revisionPorMejoria
               revisablePorMejoria := false } : SituacionDeIncapacidad).SubsisteLaSuspension := by
  decide

/-- [ET 48.2] En la vía del art. 49.1.n) no se exige revisión por mejoría: basta con que el grado sea
de los enumerados. -/
example : ({ grado := .absolutaParaTodoTrabajo, via := .ajustesDel49punto1n
             revisablePorMejoria := false } : SituacionDeIncapacidad).SubsisteLaSuspension := by
  decide

/-- [ET 48.2] La vía de los ajustes razonables no exige que la incapacidad sea revisable por mejoría:
lo que la sostiene es que el ajuste o el cambio de puesto estén sin resolver. -/
theorem los_ajustes_no_exigen_revision (s : SituacionDeIncapacidad)
    (hvia : s.via = .ajustesDel49punto1n) (hgrado : s.grado ≠ .otro) :
    s.SubsisteLaSuspension := by
  refine ⟨hgrado, ?_⟩
  rw [hvia]

/-- [ET 48.2] Sin revisión por mejoría no hay reserva por el párrafo primero, por muchos meses que
hayan pasado. -/
theorem sin_revision_no_subsiste (s : SituacionDeIncapacidad) (hvia : s.via = .revisionPorMejoria)
    (h : s.revisablePorMejoria = false) : ¬ s.SubsisteLaSuspension := by
  intro hs
  have hr : s.revisablePorMejoria = true := hs.2
  rw [h] at hr
  exact Bool.noConfusion hr

/-- [ET 48.2] Los dos años se cuentan desde la resolución y no admiten más: a los veinticinco meses
la reserva del párrafo primero se ha agotado. -/
theorem la_reserva_se_agota_a_los_dos_anios (s : SituacionDeIncapacidad)
    (hvia : s.via = .revisionPorMejoria) (h : mesesDeReservaPorRevision < s.mesesDesdeLaResolucion) :
    ¬ s.DentroDeLaReserva meses := by
  intro hd
  rw [hvia] at hd
  simp only [mesesDeReservaPorRevision] at h
  omega

/-- [ET 48.2] Un grado distinto de los tres del precepto no abre la reserva por ninguna vía. -/
theorem otro_grado_no_abre_la_reserva (s : SituacionDeIncapacidad) (h : s.grado = .otro) :
    ¬ s.SubsisteLaSuspension := by
  intro hs
  exact hs.1 (by rw [h])

/-! ## Art. 48.3. Reincorporación tras el cargo público o la función sindical -/

/-- Ámbito territorial de las funciones sindicales ([ET 48.3]). -/
inductive Ambito where
  | local
  | provincial
  | autonomico
  | estatal
  deriving Repr, DecidableEq

/-- [ET 48.3] El precepto alcanza a las funciones sindicales «de ámbito provincial o superior». -/
def Ambito.EsProvincialOSuperior : Ambito → Bool
  | .local => false
  | .provincial => true
  | .autonomico => true
  | .estatal => true

/-- [ET 48.3] Causas de suspensión que abren el plazo de reincorporación. -/
inductive CausaDel48punto3 where
  /-- Ejercicio de cargo público representativo, sin más condiciones. -/
  | cargoPublicoRepresentativo
  /-- Funciones sindicales, cuyo ámbito decide si el precepto se aplica. -/
  | funcionesSindicales (ambito : Ambito)
  /-- Cualquier otra causa de suspensión: el art. 48.3 no le fija plazo. -/
  | otra
  deriving Repr, DecidableEq

/-- [ET 48.3] El plazo de treinta días naturales se aplica al cargo público representativo y a las
funciones sindicales de ámbito provincial o superior. -/
def CausaDel48punto3.ExigeReincorporacionEnPlazo : CausaDel48punto3 → Prop
  | .cargoPublicoRepresentativo => True
  | .funcionesSindicales a => a.EsProvincialOSuperior = true
  | .otra => False

instance (c : CausaDel48punto3) : Decidable c.ExigeReincorporacionEnPlazo := by
  cases c with
  | cargoPublicoRepresentativo => exact inferInstanceAs (Decidable True)
  | funcionesSindicales a =>
      exact inferInstanceAs (Decidable (a.EsProvincialOSuperior = true))
  | otra => exact inferInstanceAs (Decidable False)

/-- [ET 48.3] Plazo máximo de reincorporación, en días naturales, desde la cesación en el cargo o la
función. -/
def plazoDeReincorporacion : Nat := 30

/-- [ET 48.3] La reincorporación se produce dentro de plazo si la causa lo exige y no pasan de treinta
días naturales desde la cesación. -/
def ReincorporacionEnPlazo (c : CausaDel48punto3) (diasDesdeLaCesacion : Nat) : Prop :=
  c.ExigeReincorporacionEnPlazo ∧ diasDesdeLaCesacion ≤ plazoDeReincorporacion

instance (c : CausaDel48punto3) (dias : Nat) : Decidable (ReincorporacionEnPlazo c dias) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 48.3] El plazo son treinta días naturales. -/
example : plazoDeReincorporacion = 30 := by decide

/-- [ET 48.3] Vuelta a los treinta días de cesar en el cargo público: en plazo. -/
example : ReincorporacionEnPlazo .cargoPublicoRepresentativo 30 := by decide

/-- [ET 48.3] Vuelta a los treinta y un días: fuera de plazo. -/
example : ¬ ReincorporacionEnPlazo .cargoPublicoRepresentativo 31 := by decide

/-- [ET 48.3] Unas funciones sindicales de ámbito provincial abren el plazo. -/
example : ReincorporacionEnPlazo (.funcionesSindicales .provincial) 10 := by decide

/-- [ET 48.3] Las de ámbito local no lo abren: el precepto habla de ámbito provincial o superior. -/
example : ¬ ReincorporacionEnPlazo (.funcionesSindicales .local) 10 := by decide

/-- [ET 48.3] Ni lo abre cualquier otra causa de suspensión. -/
example : ¬ ReincorporacionEnPlazo .otra 1 := by decide

/-- [ET 48.3] Fuera de plazo, el plazo se incumple aunque la causa lo exija. -/
theorem incumple_si_pasa_de_treinta_dias (c : CausaDel48punto3) (dias : Nat)
    (hc : c.ExigeReincorporacionEnPlazo) (h : plazoDeReincorporacion < dias) :
    ¬ ReincorporacionEnPlazo c dias := by
  intro hr
  have := hr.2
  simp only [plazoDeReincorporacion] at h
  omega

/-- [ET 48.3] El ámbito local deja la causa fuera del precepto: no hay plazo que incumplir. -/
theorem la_funcion_sindical_local_no_tiene_plazo (dias : Nat) :
    ¬ ReincorporacionEnPlazo (.funcionesSindicales .local) dias := by
  intro hr
  exact Bool.noConfusion hr.1
