import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Listas

/-!
# Estatuto de los Trabajadores. Suspensión del contrato y excedencias (arts. 45 y 46)

Texto de partida: texto refundido de la Ley del Estatuto de los Trabajadores, aprobado por el Real
Decreto Legislativo 2/2015, de 23 de octubre, consolidado en `fuentes/es/BOE-A-2015-11430.md` (texto
consolidado del BOE a 4 de diciembre de 2026).

Se formaliza:
* el catálogo de las quince causas de suspensión del contrato, letra por letra de la a) a la o)
  ([ET 45.1]), con las condiciones que el texto añade a cuatro de ellas: la edad y las circunstancias
  del menor (d), la edad del lactante (e), la falta de sentencia condenatoria (g) y el abandono del
  puesto por violencia de género o sexual (n);
* el efecto de la suspensión: exoneración recíproca de trabajar y de remunerar ([ET 45.2]);
* la excedencia forzosa: cargo público que imposibilite la asistencia, conservación del puesto,
  cómputo de la antigüedad y solicitud de reingreso dentro del mes siguiente al cese ([ET 46.1]);
* la excedencia voluntaria: antigüedad de un año, duración de cuatro meses a cinco años, espera de
  cuatro años desde el final de la anterior y carácter forzoso de la antigüedad de un año
  ([ET 46.2]), con el derecho preferente al reingreso en vacantes de igual o similar categoría
  ([ET 46.5]);
* la excedencia por cuidado de hijo: hasta tres años desde el nacimiento o la resolución judicial o
  administrativa, con los títulos que el precepto admite ([ET 46.3]);
* la excedencia por cuidado de familiar hasta el segundo grado, con los requisitos de dependencia y
  de ausencia de actividad retribuida, y el máximo de dos años ampliable por negociación colectiva
  ([ET 46.3]);
* la reserva del puesto, su ampliación por familia numerosa y por el ejercicio de los dos
  progenitores con la misma duración y régimen, el cómputo a antigüedad y el derecho a la formación
  ([ET 46.3]);
* el fraccionamiento del periodo y la limitación del ejercicio simultáneo por la empresa
  ([ET 46.3]);
* la excedencia por funciones sindicales de ámbito provincial o superior, mientras dure el cargo
  ([ET 46.4]);
* la excedencia pactada colectivamente, con el régimen y los efectos del acuerdo ([ET 46.6]).

No formalizado (y por qué):
- [ET 46.3] no formalizado en parte: el último párrafo manda tener en cuenta «el fomento de la
  corresponsabilidad entre mujeres y hombres» y «evitar la perpetuación de roles y estereotipos de
  género», que es un criterio de actuación sin regla comprobable. La parte del mismo apartado que sí
  tiene regla —la reserva ampliada cuando el otro progenitor ejerce con la misma duración y
  régimen— está formalizada (`mesesDelMismoPuesto`).
- [ET 46.4] no formalizado en parte: el precepto permite pasar a la excedencia mientras dure el cargo
  representativo, pero no dice qué puesto se reserva ni si el tiempo computa a antigüedad; el modelo
  registra que el art. 46 no lo fija (`Reserva.noFijadaPorElArticulo`) y deja la decisión fuera.
- [ET 46.6] no formalizado en parte: la excedencia «podrá extenderse a otros supuestos colectivamente
  acordados, con el régimen y los efectos que allí se prevean»; el modelo comprueba que la extensión
  depende del acuerdo y que el régimen es el pactado, pero no puede comprobar un contenido que el
  propio precepto remite al convenio.

Simplificaciones:
* Los plazos del art. 46 se miden en meses: un año son doce meses de fecha a fecha, y el precepto no
  usa unidades menores. El modelo no reconstruye el calendario.
  Caso: una excedencia voluntaria de sesenta meses está en el máximo de cinco años y una de sesenta y
  uno se pasa.
  Fuente: art. 46.2, que fija la duración «por un plazo no menor a cuatro meses y no mayor a cinco
  años».
* El mes del art. 46.1 se cuenta en meses cruzándose, no en días: la solicitud llega a tiempo si no
  se ha pasado del mes siguiente al cese.
  Caso: cese el 1 de enero y solicitud el 10 de febrero: a tiempo (un mes); solicitud el 5 de marzo:
  fuera de plazo.
  Fuente: art. 46.1, «dentro del mes siguiente al cese en el cargo público», que no fija el cómputo
  en días.
* Las condiciones que el texto describe con palabras que no define —la validez de la causa pactada
  en el contrato ([ET 45.1] letra b), las «especiales dificultades de inserción social y familiar»
  ([ET 45.1] letra d) o las «razones fundadas y objetivas de funcionamiento» del [ET 46.3]— entran
  como datos del caso, y el modelo comprueba la conjunción de lo que el precepto exige.
  Caso: un contrato con una causa de suspensión pactada que el modelo recibe como válida suspende el
  contrato aunque un juez la declarara después inválida.
  Fuente: art. 45.1, letras b) y d), y art. 46.3, que remiten a una apreciación sin regla aritmética.
* La categoría profesional se modela como un número y la «categoría similar» del [ET 46.5] como una
  lista de categorías que el caso declara similares, porque el precepto no define la similitud.
  Caso: un trabajador de categoría 3 con las categorías 4 y 7 declaradas similares reclama una
  vacante de categoría 7; no reclama una de categoría 5.
  Fuente: art. 46.5, «vacantes de igual o similar categoría a la suya», sin definición.

Interpretaciones:
* El art. 46.1 impone solicitar el reingreso «dentro del mes siguiente al cese» sin decir qué ocurre
  si se pide después: el modelo recoge que la solicitud es tardía y deja en
  `Criterios.mesDeReingresoPerentorio` si eso hace perder la reserva del puesto.
  Caso: quien cesa el 1 de enero y pide el reingreso el 1 de abril: con el criterio por defecto la
  solicitud es tardía y el puesto no está reservado; con el otro, la reserva se mantiene.
  Fuente: art. 46.1, que fija el plazo y no la consecuencia de incumplirlo.
* El art. 46.3 amplía la reserva hasta quince o dieciocho meses «cuando la persona trabajadora forme
  parte de una familia que tenga reconocida la condición de familia numerosa», en un párrafo que
  habla de «la excedencia contemplada en el presente apartado»: el modelo la aplica también a la
  excedencia por cuidado de familiar y deja la lectura restringida al hijo en
  `Criterios.reservaAmpliadaAlFamiliar`.
  Caso: quien cuida de su madre con familia numerosa de categoría general está en el mes decimocuarto
  de excedencia: con la lectura adoptada conserva el mismo puesto; con la restringida, ya solo uno
  del mismo grupo profesional.
  Fuente: art. 46.3, párrafo cuarto («la excedencia contemplada en el presente apartado») y párrafo
  quinto, que no distingue entre las dos modalidades.
* El art. 46.3 hace computable a antigüedad el tiempo de excedencia «conforme a lo establecido en
  este artículo»: el modelo lo limita a la forzosa y a las dos del apartado 3, y deja en
  `Criterios.regimenDelApartado3EnTodas` la lectura que alcanza también a la voluntaria y a la
  sindical.
  Caso: dos años de excedencia voluntaria: con la lectura adoptada no computan a antigüedad; con la
  literal del párrafo cuarto, sí.
  Fuente: art. 46.3, párrafo cuarto («conforme a lo establecido en este artículo»), frente al art.
  46.2, que no menciona el cómputo.
* El art. 46.3 permite disfrutar el periodo «de forma fraccionada» y lo limita a tres años «a contar
  desde la fecha de nacimiento»: el modelo exige que cada tramo caiga dentro de esos tres años y deja
  en `Criterios.fraccionamientoDentroDelPlazoDelHecho` la lectura que solo limita la suma.
  Caso: dos tramos de seis meses, el segundo empezando en el mes treinta y seis: con la lectura
  adoptada el segundo tramo se sale del plazo; con la otra, cabe.
  Fuente: art. 46.3, párrafos primero y tercero.

Lagunas:
* La letra d) del art. 45.1 cubre a los menores «de seis años» y a los «mayores de seis años» con
  discapacidad o dificultades de inserción: la edad exacta de seis años no está en ninguno de los dos
  tramos.
  Caso: un menor que cumple seis años y no tiene discapacidad ni dificultades acreditadas: el modelo
  dice que la letra d) no da causa de suspensión.
  Fuente: art. 45.1, letra d), en la redacción de la disposición final 13 de la Ley Orgánica 1/2023.
* El art. 46.4 no dice qué reserva de puesto acompaña a la excedencia por funciones sindicales ni si
  su tiempo computa a antigüedad.
  Caso: un delegado provincial pide volver a los dos años; el art. 46 no fija qué puesto le
  corresponde.
  Fuente: art. 46.4, que solo regula el acceso a la situación.

Fricciones:
* El art. 45.1 solo incluye la excedencia forzosa entre las causas de suspensión (letra k), mientras
  el art. 46 regula cinco modalidades de excedencia con efectos propios sobre el puesto y la
  antigüedad: las demás no suspenden el contrato por la vía del art. 45.
  Caso: la excedencia voluntaria de un año no aparece en el catálogo del art. 45.1 y el modelo no la
  trata como suspensión, aunque su efecto práctico se le parezca.
  Fuente: art. 45.1, letra k), y arts. 46.2 a 46.4.
* El art. 46.1 dice que la excedencia «podrá ser voluntaria o forzosa» y los apartados 3 y 4 añaden
  modalidades que solicitan los propios trabajadores con régimen distinto del de la voluntaria.
  Caso: la excedencia por cuidado de hijo la pide el trabajador, pero conserva el puesto del art.
  46.3 y no la mera preferencia del art. 46.5.
  Fuente: art. 46.1 frente a los arts. 46.3 y 46.4.
* El art. 45.1, letra d), se suspende por «acogimiento» sin más, y el art. 46.3 exige «acogimiento
  permanente» para la excedencia: el mismo menor puede dar lugar a la suspensión y no a la
  excedencia.
  Caso: un acogimiento temporal suspende el contrato por la letra d) y no da derecho a la excedencia
  del art. 46.3.
  Fuente: art. 45.1, letra d), y art. 46.3, párrafo primero.
-/

namespace LeyEspanola.ET.SuspensionYExcedencias

open LeyEspanola

/-! ## Unidades del módulo -/

/-- Duración en meses. El art. 46 fija todos sus plazos en meses o en años, y un año son doce meses
de fecha a fecha, de modo que el módulo mide en meses y no necesita el calendario. -/
abbrev Mes := Nat

/-- `n` años expresados en meses. -/
def enMeses (n : Nat) : Mes := n * 12

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 46.1: ¿el mes para solicitar el reingreso es perentorio, de modo que la solicitud tardía
  hace perder la reserva del puesto? `false` = no, porque el precepto fija el plazo y no la
  consecuencia (lectura adoptada); `true` = sí, el plazo es de caducidad.
  Caso: cese el 1 de enero y solicitud el 1 de abril: con `false` el puesto sigue reservado; con
  `true`, no.
  Fuente: art. 46.1, «El reingreso deberá ser solicitado dentro del mes siguiente al cese en el
  cargo público», que no dice qué ocurre si se pide después. -/
  mesDeReingresoPerentorio : Bool := false
  /-- Art. 46.3: ¿la ampliación de la reserva por familia numerosa alcanza también a la excedencia
  por cuidado de familiar y de cónyuge? `true` = sí, porque el párrafo habla de «la excedencia
  contemplada en el presente apartado» (lectura adoptada); `false` = solo a la del hijo.
  Caso: cuidado de la madre, familia numerosa general, mes decimocuarto: con `true` se conserva el
  mismo puesto hasta el mes quince; con `false`, ya solo uno del mismo grupo profesional.
  Fuente: art. 46.3, párrafos cuarto y quinto. -/
  reservaAmpliadaAlFamiliar : Bool := true
  /-- Art. 46.3: ¿el cómputo a antigüedad y el derecho a la formación alcanzan a todas las
  excedencias del artículo, como parece decir «conforme a lo establecido en este artículo», o solo a
  las del apartado 3? `false` = solo las del apartado 3 (lectura adoptada); `true` = todas.
  Caso: dos años de excedencia voluntaria: con `false` no computan a antigüedad; con `true`, sí.
  Fuente: art. 46.3, párrafo cuarto, frente al art. 46.2, que no menciona el cómputo. -/
  regimenDelApartado3EnTodas : Bool := false
  /-- Art. 46.3: el periodo, que se puede disfrutar «de forma fraccionada», ¿ha de caber entero
  dentro de los tres años contados desde el nacimiento o la resolución, o basta con que la suma no
  pase de tres años? `true` = ha de caber entero (lectura adoptada); `false` = basta la suma.
  Caso: segundo tramo de seis meses que empieza en el mes treinta y seis: con `true` no cabe; con
  `false`, sí.
  Fuente: art. 46.3, párrafos primero y tercero. -/
  fraccionamientoDentroDelPlazoDelHecho : Bool := true

/-! ## Art. 45.1. Causas de suspensión del contrato -/

/-- Las quince causas de suspensión del contrato de trabajo, una por letra del art. 45.1 desde la a)
hasta la o). La letra e) reúne el riesgo durante el embarazo y el riesgo durante la lactancia natural,
que el modelo separa por su condición (`Riesgo`). -/
inductive CausaSuspension where
  /-- [ET 45.1] Letra a): mutuo acuerdo de las partes. -/
  | mutuoAcuerdo
  /-- [ET 45.1] Letra b): las consignadas válidamente en el contrato. -/
  | consignadaEnElContrato
  /-- [ET 45.1] Letra c): incapacidad temporal de los trabajadores. -/
  | incapacidadTemporal
  /-- [ET 45.1] Letra d): nacimiento, adopción, guarda con fines de adopción o acogimiento. -/
  | nacimientoAdopcionGuardaOAcogimiento
  /-- [ET 45.1] Letra e): riesgo durante el embarazo y riesgo durante la lactancia natural. -/
  | riesgoDuranteElEmbarazoOLaLactancia
  /-- [ET 45.1] Letra f): ejercicio de cargo público representativo. -/
  | cargoPublicoRepresentativo
  /-- [ET 45.1] Letra g): privación de libertad mientras no exista sentencia condenatoria. -/
  | privacionDeLibertad
  /-- [ET 45.1] Letra h): suspensión de empleo y sueldo por razones disciplinarias. -/
  | suspensionDeEmpleoYSueldo
  /-- [ET 45.1] Letra i): fuerza mayor temporal. -/
  | fuerzaMayorTemporal
  /-- [ET 45.1] Letra j): causas económicas, técnicas, organizativas o de producción. -/
  | causasEconomicasTecnicasOrganizativasODeProduccion
  /-- [ET 45.1] Letra k): excedencia forzosa. -/
  | excedenciaForzosa
  /-- [ET 45.1] Letra l): ejercicio del derecho de huelga. -/
  | huelga
  /-- [ET 45.1] Letra m): cierre legal de la empresa. -/
  | cierreLegalDeLaEmpresa
  /-- [ET 45.1] Letra n): decisión de la trabajadora víctima de violencia de género o sexual. -/
  | violenciaDeGeneroOSexual
  /-- [ET 45.1] Letra o): disfrute del permiso parental. -/
  | permisoParental
  deriving Repr, DecidableEq

/-- [ET 45.1] El catálogo de causas, en el orden de las letras a) a o). -/
def causasDeSuspension : List CausaSuspension :=
  [.mutuoAcuerdo, .consignadaEnElContrato, .incapacidadTemporal,
   .nacimientoAdopcionGuardaOAcogimiento, .riesgoDuranteElEmbarazoOLaLactancia,
   .cargoPublicoRepresentativo, .privacionDeLibertad, .suspensionDeEmpleoYSueldo,
   .fuerzaMayorTemporal, .causasEconomicasTecnicasOrganizativasODeProduccion, .excedenciaForzosa,
   .huelga, .cierreLegalDeLaEmpresa, .violenciaDeGeneroOSexual, .permisoParental]

/-- [ET 45.1] Las letras vigentes en el texto consolidado son quince: de la a) a la o). -/
theorem quince_letras : causasDeSuspension.length = 15 := by decide

/-- [ET 45.1] El catálogo no deja fuera ninguna causa: toda causa de suspensión está en la lista. -/
theorem el_catalogo_es_completo (c : CausaSuspension) : c ∈ causasDeSuspension := by
  cases c <;> simp [causasDeSuspension]

/-- [ET 45.1] La letra o) es la última y existe: el permiso parental es causa de suspensión desde el
Real Decreto-ley 5/2023. -/
theorem el_permiso_parental_es_causa :
    CausaSuspension.permisoParental ∈ causasDeSuspension := by decide

/-- [ET 45.1] La violencia sexual es causa de suspensión desde la Ley Orgánica 2/2024, junto a la de
género. -/
theorem la_violencia_sexual_es_causa :
    CausaSuspension.violenciaDeGeneroOSexual ∈ causasDeSuspension := by decide

/-- [ET 45.1] La huelga suspende el contrato y sigue en el catálogo. -/
theorem la_huelga_suspende : CausaSuspension.huelga ∈ causasDeSuspension := by decide

/-! ### Letra d): el menor por el que se suspende -/

/-- Vía por la que el menor entra en la familia en la letra d) del art. 45.1. -/
inductive ViaDeEntrada where
  /-- [ET 45.1] Nacimiento. -/
  | nacimiento
  /-- [ET 45.1] Adopción, conforme al Código Civil o a las leyes civiles de las comunidades
  autónomas que la regulen. -/
  | adopcion
  /-- [ET 45.1] Guarda con fines de adopción. -/
  | guardaConFinesDeAdopcion
  /-- [ET 45.1] Acogimiento; a diferencia del art. 46.3, la letra d) no exige que sea permanente. -/
  | acogimiento
  deriving Repr, DecidableEq

/-- Datos del menor por el que se suspende el contrato ([ET 45.1] letra d). -/
structure Menor where
  /-- Vía por la que entra en la familia. -/
  via : ViaDeEntrada
  /-- Edad, en años. -/
  edad : Nat
  /-- Tiene una discapacidad. -/
  discapacidad : Bool
  /-- Tiene especiales dificultades de inserción social y familiar acreditadas por los servicios
  sociales competentes, también por provenir del extranjero. -/
  dificultadesDeInsercionAcreditadas : Bool
  deriving Repr, DecidableEq

/-- [ET 45.1] La letra d) cubre a los menores de seis años y a los mayores de seis con discapacidad o
con dificultades de inserción acreditadas. La edad exacta de seis años no está en ninguno de los dos
tramos; ver la laguna del docstring del módulo.
Caso: un menor de cinco años da causa por sí solo; uno de siete solo si tiene discapacidad o
dificultades acreditadas.
Fuente: art. 45.1, letra d), en la redacción de la disposición final 13 de la Ley Orgánica 1/2023. -/
def Menor.DaCausaDeSuspension (m : Menor) : Prop :=
  m.edad < 6 ∨
    (6 < m.edad ∧ (m.discapacidad = true ∨ m.dificultadesDeInsercionAcreditadas = true))

instance (m : Menor) : Decidable m.DaCausaDeSuspension := by
  unfold Menor.DaCausaDeSuspension
  infer_instance

/-- [ET 45.1] Un nacimiento de un menor de dos años suspende el contrato. -/
example : Menor.DaCausaDeSuspension
    { via := .nacimiento, edad := 2, discapacidad := false
      dificultadesDeInsercionAcreditadas := false } := by decide

/-- [ET 45.1] Un menor de ocho años sin discapacidad ni dificultades acreditadas no da causa. -/
example : ¬ Menor.DaCausaDeSuspension
    { via := .adopcion, edad := 8, discapacidad := false
      dificultadesDeInsercionAcreditadas := false } := by decide

/-- [ET 45.1] A los siete años basta la discapacidad, aunque no haya dificultades acreditadas. -/
example : Menor.DaCausaDeSuspension
    { via := .acogimiento, edad := 7, discapacidad := true
      dificultadesDeInsercionAcreditadas := false } := by decide

/-- [ET 45.1] A los siete años basta la acreditación de los servicios sociales, aunque no haya
discapacidad. -/
example : Menor.DaCausaDeSuspension
    { via := .guardaConFinesDeAdopcion, edad := 7, discapacidad := false
      dificultadesDeInsercionAcreditadas := true } := by decide

/-- [ET 45.1] Un menor que cumple exactamente seis años no está en ninguno de los dos tramos de la
letra d): ni es menor de seis ni es mayor de seis. -/
example : ¬ Menor.DaCausaDeSuspension
    { via := .nacimiento, edad := 6, discapacidad := true
      dificultadesDeInsercionAcreditadas := true } := by decide

/-- [ET 45.1] La letra d) es una laguna en la edad exacta: con seis años recién cumplidos no hay
causa de suspensión ni siquiera con discapacidad acreditada. -/
theorem a_los_seis_anios_no_hay_causa (m : Menor) (h : m.edad = 6) :
    ¬ m.DaCausaDeSuspension := by
  rintro (hMenor | ⟨hMayor, _⟩)
  · omega
  · omega

/-- [ET 45.1] Por debajo de seis años la letra d) no pide nada más: la discapacidad es indiferente. -/
theorem menor_de_seis_da_causa (m : Menor) (h : m.edad < 6) : m.DaCausaDeSuspension :=
  Or.inl h

/-! ### Letra e): riesgo durante el embarazo y durante la lactancia -/

/-- Modalidad del riesgo de la letra e) del art. 45.1. -/
inductive ModalidadDeRiesgo where
  /-- [ET 45.1] Riesgo durante el embarazo. -/
  | embarazo
  /-- [ET 45.1] Riesgo durante la lactancia natural de un menor de nueve meses. -/
  | lactanciaNatural
  deriving Repr, DecidableEq

/-- Datos del riesgo de la letra e) del art. 45.1. -/
structure Riesgo where
  modalidad : ModalidadDeRiesgo
  /-- Edad del lactante, en meses. -/
  edadDelLactante : Mes
  deriving Repr, DecidableEq

/-- [ET 45.1] El riesgo durante el embarazo da causa de suspensión sin límite de edad; el riesgo
durante la lactancia natural solo hasta que el menor cumple nueve meses.
Caso: lactancia de un menor de ocho meses: hay causa; la misma lactancia a los diez meses, no.
Fuente: art. 45.1, letra e). -/
def Riesgo.DaCausaDeSuspension (r : Riesgo) : Prop :=
  r.modalidad = .embarazo ∨ (r.modalidad = .lactanciaNatural ∧ r.edadDelLactante < 9)

instance (r : Riesgo) : Decidable r.DaCausaDeSuspension := by
  unfold Riesgo.DaCausaDeSuspension
  infer_instance

/-- [ET 45.1] El riesgo durante la lactancia de un menor de nueve meses suspende el contrato. -/
example : Riesgo.DaCausaDeSuspension
    { modalidad := .lactanciaNatural, edadDelLactante := 8 } := by decide

/-- [ET 45.1] Cumplidos los nueve meses, el riesgo de lactancia ya no es causa. -/
example : ¬ Riesgo.DaCausaDeSuspension
    { modalidad := .lactanciaNatural, edadDelLactante := 9 } := by decide

/-- [ET 45.1] El riesgo durante el embarazo no tiene límite de edad del lactante. -/
example : Riesgo.DaCausaDeSuspension
    { modalidad := .embarazo, edadDelLactante := 99 } := by decide

/-- [ET 45.1] El riesgo durante la lactancia natural deja de ser causa a partir de los nueve meses del
menor; el riesgo durante el embarazo no tiene límite de edad. -/
theorem la_lactancia_cesa_a_los_nueve_meses (r : Riesgo)
    (hm : r.modalidad = .lactanciaNatural) (h : 9 ≤ r.edadDelLactante) :
    ¬ r.DaCausaDeSuspension := by
  rintro (hEmbarazo | ⟨_, hEdad⟩)
  · rw [hm] at hEmbarazo
    exact absurd hEmbarazo (by decide)
  · omega

/-! ### Letras g) y n): privación de libertad y violencia de género o sexual -/

/-- Datos de la privación de libertad de la letra g) del art. 45.1. -/
structure PrivacionDeLibertad where
  /-- El trabajador está privado de libertad. -/
  privadoDeLibertad : Bool
  /-- Existe ya sentencia condenatoria. -/
  sentenciaCondenatoria : Bool
  deriving Repr, DecidableEq

/-- [ET 45.1] La privación de libertad suspende el contrato «mientras no exista sentencia
condenatoria», de modo que cesa con la condena.
Caso: un trabajador en prisión preventiva: hay causa; condenado por sentencia firme, deja de haberla
por esta letra.
Fuente: art. 45.1, letra g). -/
def PrivacionDeLibertad.DaCausaDeSuspension (p : PrivacionDeLibertad) : Prop :=
  p.privadoDeLibertad = true ∧ p.sentenciaCondenatoria = false

instance (p : PrivacionDeLibertad) : Decidable p.DaCausaDeSuspension :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 45.1] La prisión preventiva suspende el contrato. -/
example : PrivacionDeLibertad.DaCausaDeSuspension
    { privadoDeLibertad := true, sentenciaCondenatoria := false } := by decide

/-- [ET 45.1] Con sentencia condenatoria la letra g) no ampara la suspensión. -/
example : ¬ PrivacionDeLibertad.DaCausaDeSuspension
    { privadoDeLibertad := true, sentenciaCondenatoria := true } := by decide

/-- [ET 45.1] Sin privación de libertad no hay causa, aunque no haya condena. -/
example : ¬ PrivacionDeLibertad.DaCausaDeSuspension
    { privadoDeLibertad := false, sentenciaCondenatoria := false } := by decide

/-- [ET 45.1] La condena deja sin efecto la causa de la letra g). -/
theorem la_condena_excluye_la_letra_g (p : PrivacionDeLibertad)
    (h : p.sentenciaCondenatoria = true) : ¬ p.DaCausaDeSuspension := by
  unfold PrivacionDeLibertad.DaCausaDeSuspension
  simp [h]

/-- Clases de violencia que la letra n) del art. 45.1 recoge: de género y sexual. -/
inductive ClaseDeViolencia where
  /-- [ET 45.1] Violencia de género. -/
  | deGenero
  /-- [ET 45.1] Violencia sexual, añadida por la disposición final 9.3 de la Ley Orgánica 2/2024. -/
  | sexual
  deriving Repr, DecidableEq

/-- Datos de la letra n) del art. 45.1. -/
structure SituacionDeViolencia where
  clase : ClaseDeViolencia
  /-- La trabajadora se ve obligada a abandonar su puesto de trabajo como consecuencia de la
  violencia. -/
  obligadaAAbandonarElPuesto : Bool
  deriving Repr, DecidableEq

/-- [ET 45.1] La letra n) no exige un resultado lesivo ni un procedimiento: exige que la trabajadora
se vea obligada a abandonar el puesto como consecuencia de la violencia, de género o sexual.
Caso: una trabajadora que denuncia violencia sexual y cesa en el puesto por indicación de los
servicios de asistencia: hay causa; otra que sigue en el puesto, no.
Fuente: art. 45.1, letra n), en la redacción de la disposición final 9.3 de la Ley Orgánica 2/2024. -/
def SituacionDeViolencia.DaCausaDeSuspension (v : SituacionDeViolencia) : Prop :=
  v.obligadaAAbandonarElPuesto = true

instance (v : SituacionDeViolencia) : Decidable v.DaCausaDeSuspension :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 45.1] La violencia sexual obliga a abandonar el puesto y suspende el contrato. -/
example : SituacionDeViolencia.DaCausaDeSuspension
    { clase := .sexual, obligadaAAbandonarElPuesto := true } := by decide

/-- [ET 45.1] La violencia de género sin abandono del puesto no suspende. -/
example : ¬ SituacionDeViolencia.DaCausaDeSuspension
    { clase := .deGenero, obligadaAAbandonarElPuesto := false } := by decide

/-- [ET 45.1] Las dos clases de violencia de la letra n) producen el mismo efecto cuando concurre el
abandono del puesto. -/
theorem las_dos_violencias_suspenden :
    SituacionDeViolencia.DaCausaDeSuspension
        { clase := .deGenero, obligadaAAbandonarElPuesto := true } ∧
      SituacionDeViolencia.DaCausaDeSuspension
        { clase := .sexual, obligadaAAbandonarElPuesto := true } := by decide

/-! ## Art. 45.2. Efecto de la suspensión -/

/-- Situación de las dos obligaciones recíprocas del contrato: si se debe trabajar y si se debe
remunerar el trabajo. -/
structure Obligaciones where
  /-- Se debe trabajar. -/
  trabajarExigible : Bool
  /-- Se debe remunerar el trabajo. -/
  remunerarExigible : Bool
  deriving Repr, DecidableEq

/-- [ET 45.1] El contrato de trabajo, según la causa de suspensión que tenga en vigor. -/
structure Contrato where
  /-- Causa de suspensión en vigor, si la hay. -/
  causa : Option CausaSuspension := none
  deriving Repr, DecidableEq

/-- [ET 45.1] El contrato está suspendido si tiene en vigor alguna de las causas del catálogo. -/
def Contrato.Suspendido (c : Contrato) : Prop := c.causa.isSome = true

instance (c : Contrato) : Decidable c.Suspendido := by
  unfold Contrato.Suspendido
  infer_instance

/-- [ET 45.2] La suspensión exonera de las obligaciones recíprocas de trabajar y de remunerar el
trabajo: o no hay causa en vigor, o las dos obligaciones quedan sin exigibilidad.
Caso: un contrato suspendido por huelga con el salario exigible no cumple el art. 45.2; uno con las
dos obligaciones extinguidas, sí.
Fuente: art. 45.2. -/
def SuspensionExonera (c : Contrato) (o : Obligaciones) : Prop :=
  c.causa = none ∨ (o.trabajarExigible = false ∧ o.remunerarExigible = false)

instance (c : Contrato) (o : Obligaciones) : Decidable (SuspensionExonera c o) := by
  unfold SuspensionExonera
  infer_instance

/-- [ET 45.2] Un contrato suspendido con las dos obligaciones extinguidas cumple el precepto. -/
example : SuspensionExonera { causa := some .huelga }
    { trabajarExigible := false, remunerarExigible := false } := by decide

/-- [ET 45.2] Trabajar sigue siendo exigible durante la suspensión: no cumple. -/
example : ¬ SuspensionExonera { causa := some .huelga }
    { trabajarExigible := true, remunerarExigible := false } := by decide

/-- [ET 45.2] Cobrar sin trabajar durante la suspensión tampoco cumple el precepto. -/
example : ¬ SuspensionExonera { causa := some .incapacidadTemporal }
    { trabajarExigible := false, remunerarExigible := true } := by decide

/-- [ET 45.2] Sin causa de suspensión, el precepto no impone nada sobre las obligaciones. -/
example : SuspensionExonera {} { trabajarExigible := true, remunerarExigible := true } := by decide

/-- [ET 45.2] La exoneración alcanza a las dos obligaciones a la vez: con el contrato suspendido,
ninguna de las dos puede quedar exigible. -/
theorem la_exoneracion_es_reciproca (c : Contrato) (h : c.Suspendido) (o : Obligaciones)
    (ho : SuspensionExonera c o) : o.trabajarExigible = false ∧ o.remunerarExigible = false := by
  rcases ho with hnone | ⟨ht, hr⟩
  · rw [hnone] at h
    exact absurd h (by decide)
  · exact ⟨ht, hr⟩

/-- [ET 45.2] Durante la suspensión no cabe trabajar sin remuneración ni remunerar sin trabajo. -/
theorem no_cabe_una_sola_obligacion (c : Contrato) (h : c.Suspendido) :
    ¬ SuspensionExonera c { trabajarExigible := true, remunerarExigible := true } := by
  intro ho
  have := (la_exoneracion_es_reciproca c h _ ho).1
  exact absurd this (by decide)

/-- [ET 45.2] La exoneración es efecto de la causa, no del acuerdo de las partes: cualquier causa del
catálogo, con el contrato suspendido, deja las dos obligaciones sin exigibilidad. -/
theorem cualquier_causa_exonera (k : CausaSuspension) :
    SuspensionExonera { causa := some k } { trabajarExigible := false, remunerarExigible := false } :=
  Or.inr ⟨rfl, rfl⟩

/-- [ET 45.2] El efecto no depende de cuál sea la causa: si una exonera, todas exoneran. -/
theorem el_efecto_no_depende_de_la_causa (k₁ k₂ : CausaSuspension) :
    (SuspensionExonera { causa := some k₁ } { trabajarExigible := false, remunerarExigible := false } ↔
      SuspensionExonera { causa := some k₂ }
        { trabajarExigible := false, remunerarExigible := false }) := by
  constructor <;> intro _ <;> exact Or.inr ⟨rfl, rfl⟩

/-! ## Art. 46. Clases de excedencia -/

/-- Modalidades de excedencia que regula el art. 46. -/
inductive Clase where
  /-- [ET 46.1] Excedencia forzosa: la concede la designación o elección para un cargo público. -/
  | forzosa
  /-- [ET 46.2] Excedencia voluntaria. -/
  | voluntaria
  /-- [ET 46.3] Excedencia por cuidado de hijo. -/
  | porCuidadoDeHijo
  /-- [ET 46.3] Excedencia por cuidado de cónyuge, pareja de hecho o familiar. -/
  | porCuidadoDeFamiliar
  /-- [ET 46.4] Excedencia por funciones sindicales de ámbito provincial o superior. -/
  | porFuncionSindical
  /-- [ET 46.6] Excedencia pactada colectivamente. -/
  | pactadaColectivamente
  deriving Repr, DecidableEq

/-- [ET 46.1] La excedencia es voluntaria cuando la solicita el trabajador y forzosa cuando la impone
la designación o elección para un cargo público. Las modalidades de los apartados 3, 4 y 6 se
solicitan, así que pertenecen al género voluntario aunque tengan régimen propio.
Caso: la excedencia por cuidado de hijo la pide el trabajador; la forzosa no se pide.
Fuente: art. 46.1, «La excedencia podrá ser voluntaria o forzosa». -/
def Clase.EsVoluntaria (c : Clase) : Prop := c ≠ .forzosa

instance (c : Clase) : Decidable c.EsVoluntaria := inferInstanceAs (Decidable (_ ≠ _))

/-- [ET 46.1] Solo la forzosa es involuntaria; las demás se solicitan. -/
theorem solo_la_forzosa_es_involuntaria (c : Clase) :
    ¬ c.EsVoluntaria ↔ c = .forzosa := by
  cases c <;> simp [Clase.EsVoluntaria]

/-- [ET 46.3] [ET 46.4] La excedencia por cuidado de hijo y la sindical se solicitan, pero no son la
voluntaria del apartado 2: tienen régimen propio. -/
theorem cuidado_y_sindical_no_son_la_voluntaria :
    Clase.porCuidadoDeHijo ≠ Clase.voluntaria ∧ Clase.porFuncionSindical ≠ Clase.voluntaria := by
  decide

/-- Los datos del trabajador que el art. 46 usa. -/
structure Trabajador where
  /-- Antigüedad en la empresa, en meses. -/
  antiguedad : Mes
  /-- Categoría profesional, como número que identifica el puesto. -/
  categoria : Nat
  /-- Categorías que el caso declara similares a la suya, para el art. 46.5. -/
  categoriasSimilares : List Nat := []
  deriving Repr, DecidableEq

/-- [ET 46.2] El precepto pide al menos un año de antigüedad en la empresa. -/
def Trabajador.TieneUnAnioDeAntiguedad (t : Trabajador) : Prop := enMeses 1 ≤ t.antiguedad

instance (t : Trabajador) : Decidable t.TieneUnAnioDeAntiguedad :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Qué se reserva al trabajador mientras está en excedencia. -/
inductive Reserva where
  /-- El mismo puesto de trabajo ([ET 46.1], [ET 46.3]). -/
  | mismoPuesto
  /-- Un puesto del mismo grupo profesional o categoría equivalente ([ET 46.3]). -/
  | mismoGrupoProfesional
  /-- Solo el derecho preferente al reingreso en vacantes de igual o similar categoría ([ET 46.5]). -/
  | soloPreferenciaEnVacantes
  /-- El art. 46 no lo fija. -/
  | noFijadaPorElArticulo
  deriving Repr, DecidableEq

/-- Condición de familia numerosa reconocida ([ET 46.3], párrafo quinto). -/
inductive FamiliaNumerosa where
  /-- No tiene la condición. -/
  | ninguna
  /-- Categoría general. -/
  | general
  /-- Categoría especial. -/
  | especial
  deriving Repr, DecidableEq

/-- Datos de conciliación que el art. 46.3 usa para ampliar la reserva del mismo puesto. -/
structure DatosDeConciliacion where
  familiaNumerosa : FamiliaNumerosa := .ninguna
  /-- El otro progenitor ejerce el derecho con la misma duración y régimen. -/
  mismoRegimenQueElOtroProgenitor : Bool := false
  deriving Repr, DecidableEq

/-- [ET 46.3] Meses que la familia numerosa y la corresponsabilidad de los dos progenitores añaden al
primer año de reserva: quince con familia numerosa general, dieciocho con la especial, cero en los
demás casos. -/
def ampliacionPorFamiliaYCorresponsabilidad (d : DatosDeConciliacion) : Mes :=
  let porFamilia : Mes :=
    match d.familiaNumerosa with
    | .ninguna => 0
    | .general => 15
    | .especial => 18
  let porCorresponsabilidad : Mes := if d.mismoRegimenQueElOtroProgenitor = true then 18 else 0
  Nat.max porFamilia porCorresponsabilidad

/-- [ET 46.3] Meses durante los que se reserva el mismo puesto: el primer año, ampliado a quince con
familia numerosa general y a dieciocho con la especial o cuando los dos progenitores ejercen con la
misma duración y régimen. El art. 46.3 lo fija para la excedencia por cuidado de hijo; para la de
familiar depende del criterio `reservaAmpliadaAlFamiliar`.
Caso: familia numerosa especial: mismo puesto hasta el mes dieciocho; sin ella, hasta el doce.
Fuente: art. 46.3, párrafos cuarto y quinto. -/
def mesesDelMismoPuesto (c : Criterios) (d : DatosDeConciliacion) (porHijo : Bool) : Mes :=
  if porHijo || c.reservaAmpliadaAlFamiliar then Nat.max 12 (ampliacionPorFamiliaYCorresponsabilidad d)
  else 12

/-- [ET 46.3] Qué se reserva en el mes `mes` de la excedencia, contado desde su inicio. -/
def ReservaEnMes (c : Criterios) (d : DatosDeConciliacion) (clase : Clase) (mes : Mes) : Reserva :=
  match clase with
  | .forzosa => .mismoPuesto
  | .voluntaria => .soloPreferenciaEnVacantes
  | .porCuidadoDeHijo =>
      if mes ≤ mesesDelMismoPuesto c d true then .mismoPuesto else .mismoGrupoProfesional
  | .porCuidadoDeFamiliar =>
      if mes ≤ mesesDelMismoPuesto c d false then .mismoPuesto else .mismoGrupoProfesional
  | .porFuncionSindical => .noFijadaPorElArticulo
  | .pactadaColectivamente => .noFijadaPorElArticulo

/-- [ET 46.3] Transcurrido el primer tramo, la reserva queda referida a un puesto del mismo grupo
profesional o categoría equivalente, no al mismo puesto. -/
theorem tras_el_primer_anio_es_otro_puesto :
    ReservaEnMes {} {} .porCuidadoDeHijo 13 = .mismoGrupoProfesional := by decide

/-- [ET 46.3] En el mes duodécimo todavía se reserva el mismo puesto. -/
theorem el_primer_anio_es_el_mismo_puesto :
    ReservaEnMes {} {} .porCuidadoDeHijo 12 = .mismoPuesto := by decide

/-- [ET 46.3] La familia numerosa de categoría general lleva la reserva del mismo puesto hasta el mes
quince. -/
theorem familia_numerosa_general_llega_al_mes_quince :
    ReservaEnMes {} { familiaNumerosa := .general } .porCuidadoDeHijo 15 = .mismoPuesto ∧
      ReservaEnMes {} { familiaNumerosa := .general } .porCuidadoDeHijo 16 = .mismoGrupoProfesional :=
  by decide

/-- [ET 46.3] La categoría especial la lleva hasta el mes dieciocho. -/
theorem familia_numerosa_especial_llega_al_mes_dieciocho :
    ReservaEnMes {} { familiaNumerosa := .especial } .porCuidadoDeHijo 18 = .mismoPuesto ∧
      ReservaEnMes {} { familiaNumerosa := .especial } .porCuidadoDeHijo 19 =
        .mismoGrupoProfesional := by decide

/-- [ET 46.3] Cuando los dos progenitores ejercen con la misma duración y régimen, la reserva del
mismo puesto llega también al mes dieciocho, sin necesidad de familia numerosa. -/
theorem la_corresponsabilidad_llega_al_mes_dieciocho :
    ReservaEnMes {} { mismoRegimenQueElOtroProgenitor := true } .porCuidadoDeHijo 18 = .mismoPuesto :=
  by decide

/-- [ET 46.3] La ampliación por corresponsabilidad no se suma a la de familia numerosa: el máximo es
de dieciocho meses, no de treinta y tres. -/
theorem las_ampliaciones_no_se_suman :
    mesesDelMismoPuesto {} { familiaNumerosa := .general, mismoRegimenQueElOtroProgenitor := true }
        true = 18 := by decide

/-- [ET 46.3] El cómputo a antigüedad y el derecho a la formación alcanzan a las dos excedencias del
apartado 3 y, por el apartado 1, a la forzosa; el criterio extiende el régimen al resto.
Caso: dos años de excedencia por cuidado de hijo computan a antigüedad; dos de voluntaria, no.
Fuente: art. 46.1 y art. 46.3, párrafo cuarto. -/
def ComputaAntiguedad (c : Criterios) (clase : Clase) : Bool :=
  match clase with
  | .forzosa => true
  | .porCuidadoDeHijo => true
  | .porCuidadoDeFamiliar => true
  | _ => c.regimenDelApartado3EnTodas

/-- [ET 46.3] El trabajador en excedencia tiene derecho a la asistencia a cursos de formación
profesional y la empresa debe convocarlo, «especialmente con ocasión de su reincorporación».
Caso: un trabajador en excedencia por cuidado de familiar debe ser convocado; uno en excedencia
voluntaria, solo si el criterio extiende el párrafo cuarto.
Fuente: art. 46.3, párrafo cuarto. -/
def DerechoAFormacion (c : Criterios) (clase : Clase) : Bool :=
  match clase with
  | .porCuidadoDeHijo => true
  | .porCuidadoDeFamiliar => true
  | _ => c.regimenDelApartado3EnTodas

/-- [ET 46.3] La excedencia por cuidado de hijo computa a antigüedad y da derecho a formación. -/
theorem cuidado_de_hijo_computa_y_forma (c : Criterios) :
    ComputaAntiguedad c .porCuidadoDeHijo = true ∧ DerechoAFormacion c .porCuidadoDeHijo = true :=
  ⟨rfl, rfl⟩

/-- [ET 46.2] La excedencia voluntaria no computa a antigüedad ni da derecho a formación, salvo que
se adopte la lectura que extiende el párrafo cuarto del apartado 3. -/
theorem la_voluntaria_no_computa (c : Criterios) (h : c.regimenDelApartado3EnTodas = false) :
    ComputaAntiguedad c .voluntaria = false ∧ DerechoAFormacion c .voluntaria = false := by
  constructor <;> simp [ComputaAntiguedad, DerechoAFormacion, h]

/-! ## Art. 46.1. Excedencia forzosa -/

/-- Cargo público por cuya designación o elección se concede la excedencia forzosa ([ET 46.1]). -/
structure CargoPublico where
  /-- Se accede por designación o por elección. -/
  porDesignacionOEleccion : Bool
  /-- El cargo imposibilita la asistencia al trabajo. -/
  imposibilitaLaAsistencia : Bool
  deriving Repr, DecidableEq

/-- [ET 46.1] La excedencia forzosa se concede por la designación o elección para un cargo público
que imposibilite la asistencia al trabajo: hacen falta los dos extremos.
Caso: un cargo electo que deja la jornada intacta no da excedencia forzosa; uno que la hace
imposible, sí.
Fuente: art. 46.1. -/
def CargoPublico.ConcedeExcedenciaForzosa (k : CargoPublico) : Prop :=
  k.porDesignacionOEleccion = true ∧ k.imposibilitaLaAsistencia = true

instance (k : CargoPublico) : Decidable k.ConcedeExcedenciaForzosa :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 46.1] El cargo electo que imposibilita la asistencia da excedencia forzosa. -/
example : CargoPublico.ConcedeExcedenciaForzosa
    { porDesignacionOEleccion := true, imposibilitaLaAsistencia := true } := by decide

/-- [ET 46.1] Un cargo que no impide asistir al trabajo no da excedencia forzosa. -/
example : ¬ CargoPublico.ConcedeExcedenciaForzosa
    { porDesignacionOEleccion := true, imposibilitaLaAsistencia := false } := by decide

/-- [ET 46.1] Tampoco la da un puesto al que no se llega por designación ni por elección. -/
example : ¬ CargoPublico.ConcedeExcedenciaForzosa
    { porDesignacionOEleccion := false, imposibilitaLaAsistencia := true } := by decide

/-- [ET 46.1] La forzosa reserva el mismo puesto mientras dura, sin límite de meses. -/
theorem la_forzosa_conserva_el_puesto (c : Criterios) (d : DatosDeConciliacion) (mes : Mes) :
    ReservaEnMes c d .forzosa mes = .mismoPuesto := rfl

/-- [ET 46.1] La forzosa da derecho al cómputo de la antigüedad de su vigencia. -/
theorem la_forzosa_computa_antiguedad (c : Criterios) : ComputaAntiguedad c .forzosa = true := rfl

/-- [ET 46.1] Y no da derecho a la formación del apartado 3: ese derecho tiene otro fundamento. -/
theorem la_forzosa_no_trae_la_formacion_del_apartado3 (c : Criterios)
    (h : c.regimenDelApartado3EnTodas = false) : DerechoAFormacion c .forzosa = false := by
  simp [DerechoAFormacion, h]

/-- Solicitud de reingreso tras el cese en el cargo público ([ET 46.1]). -/
structure SolicitudDeReingreso where
  /-- Meses transcurridos desde el cese: `0` es el mes del cese y `1` el mes siguiente. -/
  mesesDesdeElCese : Mes
  deriving Repr, DecidableEq

/-- [ET 46.1] La solicitud está en plazo si no se ha pasado del mes siguiente al cese.
Simplificación: el modelo cuenta meses cruzándose y no días, porque el precepto no fija el cómputo
en días.
Caso: cese el 1 de enero y solicitud el 10 de febrero: a tiempo; el 5 de marzo, fuera.
Fuente: art. 46.1, «dentro del mes siguiente al cese en el cargo público». -/
def SolicitudDeReingreso.EnPlazo (s : SolicitudDeReingreso) : Prop := s.mesesDesdeElCese ≤ 1

instance (s : SolicitudDeReingreso) : Decidable s.EnPlazo := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 46.1] La solicitud el mismo mes del cese está en plazo. -/
example : SolicitudDeReingreso.EnPlazo { mesesDesdeElCese := 0 } := by decide

/-- [ET 46.1] La solicitud en el mes siguiente está en plazo. -/
example : SolicitudDeReingreso.EnPlazo { mesesDesdeElCese := 1 } := by decide

/-- [ET 46.1] La solicitud dos meses después ya no está en plazo. -/
example : ¬ SolicitudDeReingreso.EnPlazo { mesesDesdeElCese := 2 } := by decide

/-- [ET 46.1] Qué ocurre con la reserva cuando la solicitud es tardía: lo decide el criterio.
Caso: solicitud presentada en el tercer mes: con `mesDeReingresoPerentorio` se pierde la reserva;
sin él, no.
Fuente: art. 46.1, que fija el plazo y no la consecuencia. -/
def SolicitudDeReingreso.PierdeLaReserva (c : Criterios) (s : SolicitudDeReingreso) : Prop :=
  c.mesDeReingresoPerentorio = true ∧ ¬ s.EnPlazo

instance (c : Criterios) (s : SolicitudDeReingreso) : Decidable (s.PierdeLaReserva c) := by
  unfold SolicitudDeReingreso.PierdeLaReserva
  infer_instance

/-- [ET 46.1] El criterio decide el resultado de la solicitud tardía. -/
theorem la_solicitud_tardia_depende_del_criterio :
    SolicitudDeReingreso.PierdeLaReserva { mesDeReingresoPerentorio := true }
        { mesesDesdeElCese := 2 } ∧
      ¬ SolicitudDeReingreso.PierdeLaReserva { mesDeReingresoPerentorio := false }
        { mesesDesdeElCese := 2 } := by decide

/-- [ET 46.1] La solicitud en plazo nunca hace perder la reserva, sea cual sea el criterio. -/
theorem en_plazo_no_se_pierde_la_reserva (c : Criterios) (s : SolicitudDeReingreso)
    (h : s.EnPlazo) : ¬ s.PierdeLaReserva c := by
  rintro ⟨_, hno⟩
  exact hno h

/-! ## Art. 46.2. Excedencia voluntaria -/

/-- Excedencia voluntaria que se solicita ([ET 46.2]). -/
structure Voluntaria where
  /-- Duración solicitada, en meses. -/
  duracion : Mes
  /-- Meses transcurridos desde el final de la anterior excedencia voluntaria, si la hubo. -/
  desdeElFinalDeLaAnterior : Option Mes := none
  deriving Repr, DecidableEq

/-- [ET 46.2] La duración ha de ser «no menor a cuatro meses y no mayor a cinco años». -/
def Voluntaria.DuracionAdmitida (v : Voluntaria) : Prop :=
  4 ≤ v.duracion ∧ v.duracion ≤ enMeses 5

instance (v : Voluntaria) : Decidable v.DuracionAdmitida := inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 46.2] El derecho solo puede ejercitarse otra vez si han transcurrido cuatro años desde el
final de la anterior excedencia voluntaria; sin anterior, no hay espera que cumplir. -/
def Voluntaria.EsperaCumplida (v : Voluntaria) : Bool :=
  match v.desdeElFinalDeLaAnterior with
  | none => true
  | some meses => decide (enMeses 4 ≤ meses)

/-- [ET 46.2] La excedencia voluntaria se reconoce con un año de antigüedad, con una duración entre
cuatro meses y cinco años y, si hubo otra, con cuatro años transcurridos desde su final.
Caso: once meses de antigüedad: no hay derecho; doce, sí.
Fuente: art. 46.2. -/
def Reconocible (t : Trabajador) (v : Voluntaria) : Prop :=
  t.TieneUnAnioDeAntiguedad ∧ v.DuracionAdmitida ∧ v.EsperaCumplida = true

instance (t : Trabajador) (v : Voluntaria) : Decidable (Reconocible t v) := by
  unfold Reconocible
  infer_instance

/-- [ET 46.2] Doce meses de antigüedad y una excedencia de seis meses: se reconoce. -/
example : Reconocible { antiguedad := 12, categoria := 3 } { duracion := 6 } := by decide

/-- [ET 46.2] Con once meses de antigüedad no se reconoce, aunque la duración sea correcta. -/
example : ¬ Reconocible { antiguedad := 11, categoria := 3 } { duracion := 6 } := by decide

/-- [ET 46.2] Cuatro meses es la duración mínima admitida. -/
example : Reconocible { antiguedad := 12, categoria := 3 } { duracion := 4 } := by decide

/-- [ET 46.2] Tres meses no llegan al mínimo. -/
example : ¬ Reconocible { antiguedad := 12, categoria := 3 } { duracion := 3 } := by decide

/-- [ET 46.2] Sesenta meses son los cinco años del máximo. -/
example : Reconocible { antiguedad := 12, categoria := 3 } { duracion := 60 } := by decide

/-- [ET 46.2] Sesenta y un meses superan el máximo. -/
example : ¬ Reconocible { antiguedad := 12, categoria := 3 } { duracion := 61 } := by decide

/-- [ET 46.2] Con una excedencia anterior terminada hace cuarenta y siete meses no cabe otro
ejercicio. -/
example : ¬ Reconocible { antiguedad := 12, categoria := 3 }
    { duracion := 6, desdeElFinalDeLaAnterior := some 47 } := by decide

/-- [ET 46.2] Con cuarenta y ocho meses transcurridos, sí. -/
example : Reconocible { antiguedad := 12, categoria := 3 }
    { duracion := 6, desdeElFinalDeLaAnterior := some 48 } := by decide

/-- [ET 46.2] Un año de antigüedad es el umbral: doce meses sí y once no, con la misma petición. -/
theorem el_anio_de_antiguedad_es_el_umbral :
    Reconocible { antiguedad := 12, categoria := 3 } { duracion := 6 } ∧
      ¬ Reconocible { antiguedad := 11, categoria := 3 } { duracion := 6 } := by decide

/-- [ET 46.2] Quien ya disfrutó una excedencia voluntaria necesita cuatro años desde su final: el
mismo trabajador pasa de no poder a poder según el tiempo transcurrido. -/
theorem la_segunda_excedencia_necesita_cuatro_anios :
    ¬ Reconocible { antiguedad := 12, categoria := 3 }
        { duracion := 6, desdeElFinalDeLaAnterior := some 47 } ∧
      Reconocible { antiguedad := 12, categoria := 3 }
        { duracion := 6, desdeElFinalDeLaAnterior := some 48 } := by decide

/-- [ET 46.2] Sin excedencia anterior no hay espera que cumplir. -/
theorem sin_anterior_no_hay_espera (v : Voluntaria)
    (h : v.desdeElFinalDeLaAnterior = none) : v.EsperaCumplida = true := by
  simp [Voluntaria.EsperaCumplida, h]

/-- [ET 46.2] Si el reconocimiento exige la espera, no se reconoce antes de los cuatro años. -/
theorem antes_de_cuatro_anios_no_se_reconoce (t : Trabajador) (v : Voluntaria)
    (h : v.EsperaCumplida = false) : ¬ Reconocible t v := by
  rintro ⟨_, _, hesp⟩
  rw [h] at hesp
  exact absurd hesp (by decide)

/-- [ET 46.2] La duración de la voluntaria nunca pasa de cinco años. -/
theorem la_voluntaria_no_pasa_de_cinco_anios (t : Trabajador) (v : Voluntaria)
    (h : Reconocible t v) : v.duracion ≤ enMeses 5 := h.2.1.2

/-! ## Art. 46.5. Derecho preferente al reingreso -/

/-- Vacante de la empresa ([ET 46.5]). -/
structure Vacante where
  /-- Categoría de la vacante. -/
  categoria : Nat
  deriving Repr, DecidableEq

/-- [ET 46.5] La vacante es de igual o similar categoría a la del trabajador. «Similar» no lo define
el texto: se recibe como lista de categorías declaradas similares.
Caso: categoría propia 3 y similares [4, 7]: la vacante de 7 vale y la de 5 no.
Fuente: art. 46.5, «de igual o similar categoría a la suya». -/
def Trabajador.Admite (t : Trabajador) (v : Vacante) : Bool :=
  decide (v.categoria = t.categoria) || estaEn v.categoria t.categoriasSimilares

/-- [ET 46.5] La vacante que el trabajador en excedencia voluntaria puede reclamar. -/
def Trabajador.AdmiteProp (t : Trabajador) (v : Vacante) : Prop := t.Admite v = true

instance (t : Trabajador) (v : Vacante) : Decidable (t.AdmiteProp v) :=
  inferInstanceAs (Decidable (_ = true))

/-- [ET 46.5] Vacantes de igual o similar categoría que el trabajador en excedencia voluntaria tiene
derecho a reclamar. -/
def vacantesPreferentes (t : Trabajador) (vs : List Vacante) : List Vacante :=
  vs.filter (fun v => t.Admite v)

/-- [ET 46.5] La vacante de la misma categoría se reclama. -/
example : Trabajador.AdmiteProp { antiguedad := 12, categoria := 3 } { categoria := 3 } := by decide

/-- [ET 46.5] La de una categoría declarada similar, también. -/
example : Trabajador.AdmiteProp { antiguedad := 12, categoria := 3, categoriasSimilares := [4, 7] }
    { categoria := 7 } := by decide

/-- [ET 46.5] La de otra categoría no declarada similar, no. -/
example : ¬ Trabajador.AdmiteProp
    { antiguedad := 12, categoria := 3, categoriasSimilares := [4, 7] } { categoria := 5 } :=
  by decide

/-- [ET 46.5] De cinco vacantes se reclaman las de la misma categoría y las declaradas similares. -/
theorem se_reclaman_las_de_igual_o_similar_categoria :
    (vacantesPreferentes { antiguedad := 12, categoria := 3, categoriasSimilares := [4, 7] }
        [{ categoria := 5 }, { categoria := 3 }, { categoria := 7 }, { categoria := 9 }]).length =
      2 := by decide

/-- [ET 46.5] La preferencia no crea puestos: sin vacantes en la empresa no hay a qué reingresar. -/
theorem sin_vacantes_no_hay_a_que_reingresar (t : Trabajador) :
    vacantesPreferentes t [] = [] := rfl

/-- [ET 46.5] La categoría propia del trabajador siempre se admite, declare las similares que declare. -/
theorem la_categoria_propia_se_admite (t : Trabajador) :
    t.Admite { categoria := t.categoria } = true := by
  simp [Trabajador.Admite]

/-- [ET 46.2] [ET 46.5] La excedencia voluntaria no reserva el puesto: solo da preferencia en las
vacantes. -/
theorem la_voluntaria_no_conserva_el_puesto (c : Criterios) (d : DatosDeConciliacion) (mes : Mes) :
    ReservaEnMes c d .voluntaria mes = .soloPreferenciaEnVacantes := rfl

/-- [ET 46.1] [ET 46.5] El régimen de la forzosa y el de la voluntaria no coinciden: la primera
reserva el mismo puesto y la segunda solo la preferencia en vacantes. -/
theorem la_forzosa_reserva_mas_que_la_voluntaria :
    ReservaEnMes {} {} .forzosa 1 ≠ ReservaEnMes {} {} .voluntaria 1 := by decide

/-! ## Art. 46.3. Excedencia por cuidado de hijo -/

/-- Título por el que se atiende al hijo ([ET 46.3], párrafo primero). -/
inductive Titulo where
  /-- Por naturaleza. -/
  | porNaturaleza
  /-- Por adopción. -/
  | porAdopcion
  /-- En un supuesto de guarda con fines de adopción. -/
  | porGuardaConFinesDeAdopcion
  /-- En un supuesto de acogimiento; el apartado 3 exige que sea permanente. -/
  | porAcogimiento
  deriving Repr, DecidableEq

/-- Hijo por el que se pide la excedencia ([ET 46.3]). -/
structure Hijo where
  titulo : Titulo
  /-- El acogimiento es permanente, como exige el art. 46.3 y no exige la letra d) del art. 45.1. -/
  acogimientoPermanente : Bool := false
  deriving Repr, DecidableEq

/-- [ET 46.3] Da derecho a la excedencia el hijo por naturaleza, por adopción, en guarda con fines de
adopción o en acogimiento permanente; el acogimiento no permanente no da derecho.
Caso: acogimiento permanente: sí; acogimiento temporal: no, aunque suspenda el contrato por la letra
d) del art. 45.1.
Fuente: art. 46.3, párrafo primero. -/
def Hijo.DaDerechoAExcedencia (h : Hijo) : Prop :=
  h.titulo ≠ .porAcogimiento ∨ h.acogimientoPermanente = true

instance (h : Hijo) : Decidable h.DaDerechoAExcedencia :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 46.3] El hijo por naturaleza da derecho. -/
example : Hijo.DaDerechoAExcedencia { titulo := .porNaturaleza } := by decide

/-- [ET 46.3] El acogimiento permanente da derecho. -/
example : Hijo.DaDerechoAExcedencia
    { titulo := .porAcogimiento, acogimientoPermanente := true } := by decide

/-- [ET 46.3] El acogimiento no permanente no da derecho a la excedencia. -/
example : ¬ Hijo.DaDerechoAExcedencia
    { titulo := .porAcogimiento, acogimientoPermanente := false } := by decide

/-- [ET 46.3] El título por naturaleza o adopción da derecho sin necesidad de declarar el carácter
permanente del acogimiento. -/
theorem la_adopcion_no_pide_la_permanencia (h : Hijo) (t : h.titulo ≠ .porAcogimiento) :
    h.DaDerechoAExcedencia := Or.inl t

/-- [ET 46.3] Duración máxima por cada hijo: tres años desde el nacimiento o la resolución judicial o
administrativa. -/
def maximoPorHijo : Mes := enMeses 3

/-- Hecho desde el que se cuenta el plazo de la excedencia por cuidado de hijo ([ET 46.3]). -/
inductive DiesAQuo where
  /-- La fecha de nacimiento. -/
  | nacimiento
  /-- La resolución judicial o administrativa, en los supuestos de adopción, guarda o acogimiento. -/
  | resolucionJudicialOAdministrativa
  deriving Repr, DecidableEq

/-- Tramo de disfrute de una excedencia fraccionada ([ET 46.3], párrafo tercero). -/
structure Tramo where
  /-- Mes, contado desde el hecho del `DiesAQuo`, en que empieza el tramo. -/
  inicio : Mes
  /-- Meses que dura. -/
  duracion : Mes
  deriving Repr, DecidableEq

/-- [ET 46.3] Cada tramo ha de caber en el máximo legal y, con la lectura adoptada, también dentro de
los tres años contados desde el hecho. -/
def Tramo.Cabe (c : Criterios) (t : Tramo) : Prop :=
  t.duracion ≤ maximoPorHijo ∧
    (c.fraccionamientoDentroDelPlazoDelHecho = false ∨ t.inicio + t.duracion ≤ maximoPorHijo)

instance (c : Criterios) (t : Tramo) : Decidable (t.Cabe c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Suma de las duraciones de los tramos, en meses. -/
def sumaDeTramos (ts : List Tramo) : Mes := ts.foldr (fun t n => t.duracion + n) 0

/-- [ET 46.3] El periodo fraccionado cabe si cada tramo cabe y la suma no pasa del máximo: el
fraccionamiento no multiplica la duración del periodo. -/
def FraccionadoCabe (c : Criterios) (ts : List Tramo) : Prop :=
  ts.all (fun t => decide (t.Cabe c)) = true ∧ sumaDeTramos ts ≤ maximoPorHijo

instance (c : Criterios) (ts : List Tramo) : Decidable (FraccionadoCabe c ts) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 46.3] Dos tramos de un año caben en los tres años del periodo. -/
example : FraccionadoCabe {} [{ inicio := 0, duracion := 12 }, { inicio := 12, duracion := 12 }] :=
  by decide

/-- [ET 46.3] Dos tramos de dos años suman cuatro y no caben: el máximo es de tres. -/
example : ¬ FraccionadoCabe {}
    [{ inicio := 0, duracion := 24 }, { inicio := 24, duracion := 24 }] := by decide

/-- [ET 46.3] Un segundo tramo que empieza a los tres años justos se sale del plazo: el criterio lo
rechaza y la otra lectura lo admite. -/
theorem el_tramo_tardio_depende_del_criterio :
    ¬ FraccionadoCabe { fraccionamientoDentroDelPlazoDelHecho := true }
        [{ inicio := 0, duracion := 6 }, { inicio := 36, duracion := 6 }] ∧
      FraccionadoCabe { fraccionamientoDentroDelPlazoDelHecho := false }
        [{ inicio := 0, duracion := 6 }, { inicio := 36, duracion := 6 }] := by decide

/-! ## Art. 46.3. Excedencia por cuidado de familiar -/

/-- Vínculo con el familiar cuidado ([ET 46.3], párrafo segundo). -/
inductive Vinculo where
  /-- Cónyuge. -/
  | conyuge
  /-- Pareja de hecho. -/
  | parejaDeHecho
  /-- Consanguinidad. -/
  | consanguinidad
  /-- Afinidad. -/
  | afinidad
  /-- Familiar consanguíneo de la pareja de hecho. -/
  | consanguinidadDeLaParejaDeHecho
  deriving Repr, DecidableEq

/-- Motivo por el que el familiar no puede valerse por sí mismo ([ET 46.3]). -/
inductive Motivo where
  /-- La edad. -/
  | edad
  /-- Un accidente. -/
  | accidente
  /-- Una enfermedad. -/
  | enfermedad
  /-- Una discapacidad. -/
  | discapacidad
  /-- Ninguno de los anteriores. -/
  | ninguno
  deriving Repr, DecidableEq

/-- Familiar por cuyo cuidado se pide la excedencia ([ET 46.3], párrafo segundo). -/
structure Familiar where
  vinculo : Vinculo
  /-- Grado de parentesco: `1` es padre, madre, hijo o hija; `2`, abuelo, abuela, nieto, nieta,
  hermano o hermana. -/
  grado : Nat := 0
  motivo : Motivo
  /-- No puede valerse por sí mismo. -/
  noPuedeValersePorSiMismo : Bool
  /-- Desempeña una actividad retribuida. -/
  desempeniaActividadRetribuida : Bool
  deriving Repr, DecidableEq

/-- [ET 46.3] Da derecho a la excedencia el cuidado del cónyuge o de la pareja de hecho y el de un
familiar hasta el segundo grado de consanguinidad o afinidad —incluido el consanguíneo de la pareja de
hecho— que por edad, accidente, enfermedad o discapacidad no pueda valerse por sí mismo y no
desempeñe actividad retribuida.
Caso: la madre dependiente y sin trabajo, sí; el tío, que es de tercer grado, no.
Fuente: art. 46.3, párrafo segundo. -/
def Familiar.DaDerechoAExcedencia (f : Familiar) : Prop :=
  (f.vinculo = .conyuge ∨ f.vinculo = .parejaDeHecho ∨ (1 ≤ f.grado ∧ f.grado ≤ 2)) ∧
    f.motivo ≠ .ninguno ∧ f.noPuedeValersePorSiMismo = true ∧
      f.desempeniaActividadRetribuida = false

instance (f : Familiar) : Decidable f.DaDerechoAExcedencia := by
  unfold Familiar.DaDerechoAExcedencia
  infer_instance

/-- [ET 46.3] La madre dependiente y sin actividad retribuida da derecho. -/
example : Familiar.DaDerechoAExcedencia
    { vinculo := .consanguinidad, grado := 1, motivo := .enfermedad
      noPuedeValersePorSiMismo := true, desempeniaActividadRetribuida := false } := by decide

/-- [ET 46.3] El tío, tercer grado, no está en el precepto. -/
example : ¬ Familiar.DaDerechoAExcedencia
    { vinculo := .consanguinidad, grado := 3, motivo := .enfermedad
      noPuedeValersePorSiMismo := true, desempeniaActividadRetribuida := false } := by decide

/-- [ET 46.3] El familiar que desempeña una actividad retribuida no da derecho. -/
example : ¬ Familiar.DaDerechoAExcedencia
    { vinculo := .consanguinidad, grado := 1, motivo := .enfermedad
      noPuedeValersePorSiMismo := true, desempeniaActividadRetribuida := true } := by decide

/-- [ET 46.3] El familiar que puede valerse por sí mismo no da derecho. -/
example : ¬ Familiar.DaDerechoAExcedencia
    { vinculo := .afinidad, grado := 2, motivo := .edad
      noPuedeValersePorSiMismo := false, desempeniaActividadRetribuida := false } := by decide

/-- [ET 46.3] El cónyuge da derecho sin necesidad de grado. -/
example : Familiar.DaDerechoAExcedencia
    { vinculo := .conyuge, motivo := .accidente, noPuedeValersePorSiMismo := true
      desempeniaActividadRetribuida := false } := by decide

/-- [ET 46.3] La pareja de hecho da derecho. -/
example : Familiar.DaDerechoAExcedencia
    { vinculo := .parejaDeHecho, motivo := .discapacidad, noPuedeValersePorSiMismo := true
      desempeniaActividadRetribuida := false } := by decide

/-- [ET 46.3] El familiar consanguíneo de la pareja de hecho está incluido, aunque no haya afinidad
formal. -/
example : Familiar.DaDerechoAExcedencia
    { vinculo := .consanguinidadDeLaParejaDeHecho, grado := 2, motivo := .enfermedad
      noPuedeValersePorSiMismo := true, desempeniaActividadRetribuida := false } := by decide

/-- [ET 46.3] El parentesco se detiene en el segundo grado: el tercero no da derecho. -/
theorem el_tercer_grado_no_da_derecho (f : Familiar) (h : 3 ≤ f.grado)
    (hv : f.vinculo ≠ .conyuge) (hp : f.vinculo ≠ .parejaDeHecho) :
    ¬ f.DaDerechoAExcedencia := by
  rintro ⟨hvinculo, _⟩
  rcases hvinculo with hn | hp' | ⟨_, hle⟩
  · exact hv hn
  · exact hp hp'
  · omega

/-- [ET 46.3] Sin motivo —ni edad, ni accidente, ni enfermedad, ni discapacidad— no hay derecho. -/
theorem sin_motivo_no_hay_derecho (f : Familiar) (h : f.motivo = .ninguno) :
    ¬ f.DaDerechoAExcedencia := by
  rintro ⟨_, hm, _⟩
  exact hm h

/-- [ET 46.3] Duración máxima por cuidado de familiar: dos años, salvo que la negociación colectiva
establezca una mayor.
Caso: convenio que fija dieciocho meses: el máximo sigue siendo veinticuatro; convenio que fija
treinta: el máximo pasa a treinta.
Fuente: art. 46.3, párrafo segundo. -/
def maximoPorFamiliar (convenio : Option Mes := none) : Mes :=
  match convenio with
  | none => enMeses 2
  | some m => if enMeses 2 ≤ m then m else enMeses 2

/-- [ET 46.3] Sin convenio, el máximo es de dos años. -/
example : maximoPorFamiliar = 24 := by decide

/-- [ET 46.3] Un convenio de dieciocho meses no reduce el máximo legal. -/
example : maximoPorFamiliar (some 18) = 24 := by decide

/-- [ET 46.3] Un convenio de treinta meses lo amplía. -/
example : maximoPorFamiliar (some 30) = 30 := by decide

/-- [ET 46.3] La negociación colectiva no puede reducir el máximo legal de dos años. -/
theorem el_convenio_no_reduce_el_maximo (m : Mes) : enMeses 2 ≤ maximoPorFamiliar (some m) := by
  simp only [maximoPorFamiliar]
  split <;> omega

/-- [ET 46.3] La negociación colectiva sí puede ampliarlo, y lo que fije por encima de dos años es el
nuevo máximo. -/
theorem el_convenio_mayor_amplia_el_maximo (m : Mes) (h : enMeses 2 ≤ m) :
    maximoPorFamiliar (some m) = m := by
  simp only [maximoPorFamiliar]
  rw [if_pos h]

/-- [ET 46.3] La excedencia por cuidado de familiar computa a antigüedad. -/
theorem el_familiar_computa_antiguedad (c : Criterios) :
    ComputaAntiguedad c .porCuidadoDeFamiliar = true := rfl

/-! ## Art. 46.3. Fraccionamiento, simultaneidad y nuevo sujeto causante -/

/-- Presupuestos de la limitación del ejercicio simultáneo de la excedencia ([ET 46.3], párrafo
tercero). -/
structure LimitacionDeLaSimultaneidad where
  /-- Las personas que generan el derecho trabajan en la misma empresa. -/
  mismaEmpresa : Bool
  /-- Generan el derecho por el mismo sujeto causante. -/
  mismoSujetoCausante : Bool
  /-- La empresa alega razones fundadas y objetivas de funcionamiento. -/
  razonesFundadasYObjetivas : Bool
  /-- Las motiva por escrito. -/
  motivadaPorEscrito : Bool
  /-- Ofrece un plan alternativo que asegure el disfrute de ambas personas. -/
  planAlternativo : Bool
  deriving Repr, DecidableEq

/-- [ET 46.3] La empresa solo puede limitar el disfrute simultáneo si concurren los cinco extremos:
misma empresa, mismo sujeto causante, razones fundadas y objetivas, motivación por escrito y plan
alternativo.
Caso: dos progenitores de la misma empresa y del mismo hijo, con razones objetivas pero sin motivación
escrita: no puede limitarse.
Fuente: art. 46.3, párrafo tercero. -/
def LimitacionDeLaSimultaneidad.Procede (l : LimitacionDeLaSimultaneidad) : Prop :=
  l.mismaEmpresa = true ∧ l.mismoSujetoCausante = true ∧ l.razonesFundadasYObjetivas = true ∧
    l.motivadaPorEscrito = true ∧ l.planAlternativo = true

instance (l : LimitacionDeLaSimultaneidad) : Decidable l.Procede := by
  unfold LimitacionDeLaSimultaneidad.Procede
  infer_instance

/-- [ET 46.3] Con los cinco extremos, la empresa puede limitar el ejercicio simultáneo. -/
example : LimitacionDeLaSimultaneidad.Procede
    { mismaEmpresa := true, mismoSujetoCausante := true, razonesFundadasYObjetivas := true
      motivadaPorEscrito := true, planAlternativo := true } := by decide

/-- [ET 46.3] Sin motivación por escrito no puede limitarse. -/
example : ¬ LimitacionDeLaSimultaneidad.Procede
    { mismaEmpresa := true, mismoSujetoCausante := true, razonesFundadasYObjetivas := true
      motivadaPorEscrito := false, planAlternativo := true } := by decide

/-- [ET 46.3] Sin plan alternativo tampoco: la limitación no puede dejar a nadie sin disfrutar. -/
example : ¬ LimitacionDeLaSimultaneidad.Procede
    { mismaEmpresa := true, mismoSujetoCausante := true, razonesFundadasYObjetivas := true
      motivadaPorEscrito := true, planAlternativo := false } := by decide

/-- [ET 46.3] La limitación no es una denegación: exige que el plan alternativo asegure el disfrute de
las dos personas. -/
theorem la_limitacion_no_es_una_denegacion (l : LimitacionDeLaSimultaneidad) (h : l.Procede) :
    l.planAlternativo = true := h.2.2.2.2

/-- [ET 46.3] Sin el mismo sujeto causante no hay límite al ejercicio simultáneo. -/
theorem sin_el_mismo_sujeto_causante_no_hay_limite (l : LimitacionDeLaSimultaneidad)
    (h : l.mismoSujetoCausante = false) : ¬ l.Procede := by
  unfold LimitacionDeLaSimultaneidad.Procede
  simp [h]

/-- Excedencia por cuidado de hijo en curso ([ET 46.3]). -/
structure Disfrute where
  /-- Sujeto causante que se atiende. -/
  sujetoCausante : Nat
  /-- Meses disfrutados. -/
  meses : Mes
  deriving Repr, DecidableEq

/-- [ET 46.3] Situación tras el inicio de un nuevo periodo por un sujeto causante distinto: se cierra
el anterior y queda en curso solo el nuevo.
Caso: dos años por el primer hijo y uno por el segundo: en curso queda un periodo de un año.
Fuente: art. 46.3, párrafo tercero, última frase. -/
def periodosEnCursoTrasNuevoSujeto (_anterior : Disfrute) (nuevo : Disfrute) : List Disfrute :=
  [nuevo]

/-- [ET 46.3] El inicio del nuevo periodo da fin al que se viniera disfrutando: no quedan dos periodos
en curso a la vez. -/
theorem un_solo_periodo_en_curso (anterior nuevo : Disfrute) :
    (periodosEnCursoTrasNuevoSujeto anterior nuevo).length = 1 := rfl

/-- [ET 46.3] Los dos periodos no se suman: el que se venía disfrutando no sigue corriendo. -/
theorem los_periodos_no_se_suman (anterior nuevo : Disfrute) (h : 0 < anterior.meses) :
    (periodosEnCursoTrasNuevoSujeto anterior nuevo).foldr (fun d n => d.meses + n) 0 <
      anterior.meses + nuevo.meses := by
  simp [periodosEnCursoTrasNuevoSujeto]
  omega

/-- [ET 46.3] El máximo de tres años se aplica a cada periodo: lo que no se acumula es el disfrute
simultáneo. -/
theorem el_maximo_es_por_periodo (anterior nuevo : Disfrute) (h : nuevo.meses ≤ maximoPorHijo) :
    (periodosEnCursoTrasNuevoSujeto anterior nuevo).all
        (fun d => decide (d.meses ≤ maximoPorHijo)) =
      true := by
  simpa [periodosEnCursoTrasNuevoSujeto] using h

/-! ## Art. 46.4. Excedencia por funciones sindicales -/

/-- Ámbito de la función sindical ([ET 46.4]). -/
inductive Ambito where
  /-- Ámbito local. -/
  | local
  /-- Ámbito provincial. -/
  | provincial
  /-- Ámbito de comunidad autónoma. -/
  | autonomico
  /-- Ámbito estatal. -/
  | estatal
  deriving Repr, DecidableEq

/-- Nivel del ámbito: `1` local, `2` provincial, `3` autonómico y `4` estatal. -/
def Ambito.nivel : Ambito → Nat
  | .local => 1
  | .provincial => 2
  | .autonomico => 3
  | .estatal => 4

/-- [ET 46.4] El precepto alcanza a las funciones sindicales de ámbito provincial o superior. -/
def Ambito.EsProvincialOSuperior (a : Ambito) : Prop := 2 ≤ a.nivel

instance (a : Ambito) : Decidable a.EsProvincialOSuperior := inferInstanceAs (Decidable (_ ≤ _))

/-- [ET 46.4] El ámbito local no llega al precepto. -/
example : ¬ Ambito.local.EsProvincialOSuperior := by decide

/-- [ET 46.4] El provincial, el autonómico y el estatal sí. -/
theorem los_ambitos_superiores_entran :
    Ambito.provincial.EsProvincialOSuperior ∧ Ambito.autonomico.EsProvincialOSuperior ∧
      Ambito.estatal.EsProvincialOSuperior := by decide

/-- Funciones sindicales que dan acceso a la excedencia ([ET 46.4]). -/
structure FuncionSindical where
  ambito : Ambito
  /-- Duración del cargo representativo, en meses. -/
  duracionDelCargo : Mes
  deriving Repr, DecidableEq

/-- [ET 46.4] La excedencia se pide mientras dure el ejercicio del cargo representativo: no cabe por
más tiempo del que el cargo dure.
Caso: un cargo provincial de cuatro años admite una excedencia de hasta cuatro años; pedir cinco no
cabe.
Fuente: art. 46.4. -/
def FuncionSindical.AdmiteExcedencia (f : FuncionSindical) (meses : Mes) : Prop :=
  f.ambito.EsProvincialOSuperior ∧ meses ≤ f.duracionDelCargo

instance (f : FuncionSindical) (meses : Mes) : Decidable (f.AdmiteExcedencia meses) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [ET 46.4] Un cargo provincial de cuatro años admite la excedencia de cuatro años. -/
example : FuncionSindical.AdmiteExcedencia
    { ambito := .provincial, duracionDelCargo := 48 } 48 := by decide

/-- [ET 46.4] Pedir cinco años para un cargo de cuatro no cabe. -/
example : ¬ FuncionSindical.AdmiteExcedencia
    { ambito := .provincial, duracionDelCargo := 48 } 60 := by decide

/-- [ET 46.4] El cargo de ámbito local no da acceso a la excedencia. -/
example : ¬ FuncionSindical.AdmiteExcedencia
    { ambito := .local, duracionDelCargo := 48 } 12 := by decide

/-- [ET 46.4] La excedencia sindical dura como máximo lo que dure el cargo representativo. -/
theorem la_sindical_dura_lo_que_el_cargo (f : FuncionSindical) (meses : Mes)
    (h : f.AdmiteExcedencia meses) : meses ≤ f.duracionDelCargo := h.2

/-! ## Art. 46.6. Excedencia pactada colectivamente -/

/-- Acuerdo colectivo que extiende la excedencia a otros supuestos ([ET 46.6]). -/
structure AcuerdoColectivo where
  /-- Supuesto acordado, como número que lo identifica. -/
  supuesto : Nat
  /-- Régimen de reserva que el acuerdo prevé. -/
  regimen : Reserva
  deriving Repr, DecidableEq

/-- [ET 46.6] La excedencia se extiende a los supuestos colectivamente acordados, con el régimen y los
efectos que el acuerdo prevea: el artículo no fija ni el supuesto ni el régimen.
Caso: un convenio que reserva el mismo puesto durante dos años por cuidado de un hermano: vale, porque
el art. 46.6 remite al acuerdo.
Fuente: art. 46.6. -/
def AcuerdoColectivo.ReservaPactada (a : AcuerdoColectivo) : Reserva := a.regimen

/-- [ET 46.6] Lo pactado puede reservar el mismo puesto durante más de un año. -/
example : AcuerdoColectivo.ReservaPactada { supuesto := 1, regimen := .mismoPuesto } = .mismoPuesto :=
  rfl

/-- [ET 46.6] El art. 46 no fija el régimen de la excedencia pactada: lo pone el acuerdo. -/
theorem lo_pactado_no_lo_fija_el_articulo (_a : AcuerdoColectivo) :
    ReservaEnMes {} {} .pactadaColectivamente 1 = .noFijadaPorElArticulo := rfl

/-- [ET 46.6] La excedencia pactada puede tener un régimen distinto del de la voluntaria. -/
theorem lo_pactado_puede_mejorar_la_voluntaria :
    ReservaEnMes {} {} .pactadaColectivamente 1 ≠ ReservaEnMes {} {} .voluntaria 1 := by decide

/-! ## La excedencia forzosa como causa de suspensión -/

/-- [ET 45.1] [ET 46.1] De las modalidades del art. 46, solo la excedencia forzosa figura en el
catálogo de causas de suspensión del art. 45.1, letra k).
Caso: la excedencia voluntaria no suspende el contrato por la letra k) del art. 45.1.
Fuente: art. 45.1, letra k), y art. 46. -/
def causaDeSuspension : Clase → Option CausaSuspension
  | .forzosa => some .excedenciaForzosa
  | .voluntaria => none
  | .porCuidadoDeHijo => none
  | .porCuidadoDeFamiliar => none
  | .porFuncionSindical => none
  | .pactadaColectivamente => none

/-- [ET 45.1] [ET 46.1] Solo la excedencia forzosa está en el catálogo de causas de suspensión. -/
theorem solo_la_forzosa_suspende_el_contrato (c : Clase) :
    (causaDeSuspension c).isSome = true ↔ c = .forzosa := by
  cases c <;> simp [causaDeSuspension]

/-- [ET 45.1] [ET 45.2] [ET 46.1] La excedencia forzosa suspende el contrato y por eso exonera de
trabajar y de remunerar mientras dura. -/
theorem la_forzosa_suspende_y_exonera :
    SuspensionExonera { causa := causaDeSuspension .forzosa }
      { trabajarExigible := false, remunerarExigible := false } :=
  Or.inr ⟨rfl, rfl⟩

/-! ## Propuestas para el núcleo -/

/-!
`Mes`, `enMeses` y `Plazo` conviven con `Nucleo/Tiempo.lean`, que ya tiene `Dia` y `DiasPorAnio`. Si
otros títulos del Estatuto miden plazos en meses (el período de prueba del art. 14, los tres meses del
art. 49.1.c), conviene subir `Mes` y `enMeses` a `Nucleo/Tiempo.lean` para que todos usen la misma
unidad; aquí se definen porque ningún otro módulo los tiene todavía.
-/
